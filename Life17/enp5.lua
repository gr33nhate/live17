return{[1]=function(G,av,V,b,Y,a,O,r,K,u)
return function()local f=a.person
local C=a.Code.board()-Y.served
if C>0 then return false,Y.kind=='death'and b(false,'The board does not hear those sentenced to death.')or b(false,'You may ask in: ')..a.Code.span(C)..'.'end
if u()-Y.asked<14 then return false,b(false,'The board meets every two weeks.')end
return G.tx(function()Y.asked=u()local d7=O(Y.guard-10+f.stats[5]*2+K(V.craftLevel(f,14)/3)-Y.terms*8-(Y.kills or 0)*12,3,92)
if r(100)<=d7 then
av.prisonDays=1;Y.kind,Y.kill=nil,nil
a.err=b(false,'The board agreed: you are free tomorrow.')else a.err=b(false,'The board refused. Work and good terms with the guards help.')end
return true
end)end
end,
[2]=function(G,av,b,Y,a,o,K,y,L)
return function(U)local f=a.person
return G.tx(function()Y.e=nil
if U then
local bB=av.prisonDays
av.prisonDays=0
local g=o.S(a.hero)or 1
local cB=av.openCase(g,b(false,'Escape'),200,L(25*365,bB)+40+L(365,K(bB/4)),10)cB.kills=Y.kills;Y.kind,Y.kill,Y.kills=nil,nil,nil
if a.Past then a.Past.add(b(false,'Escaped from prison. This country is now looking for you.'),true)end
a.err=b(false,'You are out. Better cross the border within ten days.')a.screen=o.S(a.hero)and'place'or'map'else
Y.dig=20;Y.guard=y(0,Y.guard-30)local ay=Y.late(25);av.prisonDays=av.prisonDays+ay;Y.total=Y.total+ay;f.health=y(8,f.health-10)
a.err=b(false,'Caught in the yard. Term +')..a.Code.span(ay)..'.';a.screen='prison'end
return true
end)end
end,
[3]=function(dB,G,av,b,Y,w,a,o,L)
return function()local f=a.person
if not a.jailed()then a.screen=o.S(a.hero)and'place'or'map';return end
if Y.e then a.screen='escape';return end
local t=av.prisonDays
a.header(b(false,'Prison of ')..o.title(o.city(a.hero)),a.Code.left()..(Y.terms>1 and b(false,' · sentence number ')..Y.terms or''))a.bar(70,b(false,'Health'),f.health,100)a.bar(102,b(false,'Stress'),f.stress or 0,100)
a.bar(134,b(false,'Respect'),Y.resp,100)a.bar(166,b(false,'Guards'),Y.guard,100)a.bold(16,202,b(false,'How the days are spent'),448,19)for H,k in ipairs(dB)do
local d=230+(H-1)*60
local dj=Y.act==k[1]a.card(8,d,464,55,function()G.tx(function()Y.act=k[1]end)end)
if dj then a.box(11,d+3,458,49);a.box(12,d+4,456,47)end
a.bold(20,d+5,(dj and'● 'or'')..w(k[2])..(k[1]=='dig'and Y.dig>0 and' · '..Y.dig..'%'or''),440,19)a.text(20,d+30,w(k[3]),440,16)end
a.btn(8,598,110,56,b(false,'Day'),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,b(false,'Week'),function()a.Week.advanceTurn(L(7,t))end)a.btn(244,598,110,56,b(false,'Month'),function()a.Week.advanceTurn(L(30,t))end)a.btn(362,598,110,56,t<365 and b(false,'To the end')or b(false,'Year'),function()a.Week.advanceTurn(L(365,t))end)
if Y.dig>=100 then a.btn(8,660,149,56,b(false,'Escape!'),function()a.confirm(b(false,'Escape tonight?'),b(false,'If caught, the term grows by a tenth. If you get away, this country will look for you.'),Y.escape,b(false,'Escape'))end)
else a.btn(8,660,149,56,b(false,'Parole'),function()local U,j=Y.parole();if not U then a.err=j end end)end
a.btn(165,660,150,56,b(false,'Petitions'),a.go('plea'))a.btn(323,660,149,56,b(false,'Menu'),a.go('menu'))a.text(16,728,b(false,'Life goes on outside. A record closes the town hall'),448,17)
a.text(16,750,b(false,'and public service for three years.'),448,17)end
end,
[4]=function(b,v,R,a,u)
return function(g)local f=a.person
local aW=a.Past and a.Past.hero(f)or 0
local an=aW>0 and 35 or 45
local d8=not(f.traits and f.traits.record)or u()-(a.Past and a.Past.freed or 0)>=1095
return{{b(false,'school certificate'),(f.edu or 1)>=2},{b(false,'fame ')..R.getFame(g)..b(false,' of ')..an,R.getFame(g)>=an},{b(false,'half a year of work')..(aW>0 and b(false,' (not for a war hero)')or''),aW>0 or(f.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b(false,'you live in this town'),f.housing~='none'and f.homeCid==g},{b(false,'no record in the last 3 years'),d8},{b(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(false,'deposit ')..a.dollars(v.deposit(g)),f.cash>=v.deposit(g)},}end
end,
[5]=function(G,aM,b,v,R,a,o,u)
return function(g)for X,c in ipairs(v.checks(g))do if not c[2]then return false,b(false,'Condition not met: ')..c[1]..'.'end end
if R.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if u()-R.lastRunDay<182 then return false,b(false,'Next election in ')..(182-u()+R.lastRunDay)..b(false,' days')end
return G.tx(function()local f=a.person
f.cash=f.cash-v.deposit(g)R.lastRunDay=u()v.camp={cid=g,day=u()+28,pts=0,deb=u()+12}
a.log(b(false,'Election'),b(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..aM.mayor(o.Cities()[g])..'.')return true
end)end
end,
[6]=function(b,v,R,a)
return function(c1,ea)if v.camp then
v.camp=nil
a.log(b(false,'Election'),b(false,'You were struck off the ballot because of the criminal case.'))end
local g=R.mayorCid
if g<=0 then return end
R.changeApproval(g,-25)a.log(b(false,'Scandal'),b(false,'The papers: a case against the mayor, ')..a.lower(c1)..b(false,'. Approval -25%.'))if ea>=21 or R.approval[g]<35 then v.fall(b(false,'The council dismissed you pending trial: ')..a.lower(c1)..'.')end
end
end,
[7]=function(b,v,R,a,O,r,F)
return function(f,g)local X,X,bR=R.ensureCityGov(g)local b5=O(F(bR*0.82+8-v.susp/4)+r(9)-5,5,92)v.terms=v.terms+1
if v.terms>=3 then v.fall(b(false,'Three terms are the legal limit. The town thanks you.'));return end
if b5>=51 then
R.termWeeksLeft=52
a.log(b(false,'Election'),b(false,'Re-elected with ')..b5..'%.')if a.Past then a.Past.add(b(false,'Re-elected mayor: ')..b5..'%.')end
else v.fall(b(false,'The term is over and the election lost: ')..b5..'%.')end
end
end,
[8]=function(b,v,cX,R,aG,a,o,r,K,y,L,u)
return function(f,g,c9)local p=v.mood(g)if R.approval[g]>65 then p=p-1 end
if o.S(a.hero)~=g then v.away=v.away+1;if v.away>=2 then p=p-4 end else v.away=0 end
if v.debt>0 then v.debt=y(0,v.debt-(v.debtWk or 1));if v.debt==0 then v.debtWk=nil end end
v.susp=y(0,v.susp-1)if v.susp>8 and r(100)<=v.susp/3+L(10,v.took/R.base(g)*20)then
local bI=v.took
a.Purse.owe(g,bI)local cB=a.EduLaw.openCase(g,bI>0 and b(false,'Embezzlement')or b(false,'Corruption'),120+K(L(bI,4000000)/4),a.Purse.term(g,bI),7);if a.Code.grand(g,bI)then cB.grand=1 end
if c9 then c9.stopReason=b(false,'Auditors found traces of bribes. A trial is set.')end
v.susp=0
return 0
end
if u()>=v.next and o.S(a.hero)==g and R.mayorCid==g then
local e=cX[r(#cX)]if e~=v.last and aG.push(e,{c=g})then v.last=e;v.next=u()+12+r(12)end
end
return p
end
end,
[9]=function(G,V,b,dM,v,R,w,a,o,r,eg,K,y,L,u)
return function()local g=R.mayorCid
local f=a.person
if g<=0 or o.S(a.hero)~=g then a.screen='politics';return end
local q=o.Cities()[g]local eW,cP,bR=R.ensureCityGov(g)local eH,eO,de=R.cityBudgetNumbers(g)
local function at(aU)return function()local U,j=aU();if not U then a.err=j or b(false,'Not now.')end end end
a.header(b(false,'Town Hall: ')..o.title(q),b(false,'treasury ')..a.Purse.short(cP)..b(false,' · approval ')..bR..'%')
a.tabs({b(false,'Budget'),b(false,'Works'),b(false,'Affairs'),b(false,'The town')})if a.filter==1 then
local d=206
for X,a3 in ipairs(dM)do
local b_,ef=v.level(g,a3[1]),eg(q,a3)a.bold(14,d+4,w(a3[2]),226,19)if ef then
for e=1,6 do local l=14+(e-1)*26;if b_>=e*25 then a.ink(l,d+33,22,12)else a.box(l,d+33,22,12)end end
a.text(176,d+29,b_..'%',50,18)a.bold(222,d+28,a.Purse.short(v.cost(g,a3)),92,18,true)a.hit(8,d,306,56,function()a.Purse.go('line',a3[1])end,w(a3[2]))a.btn(318,d+4,74,48,'-',at(function()return v.change(g,a3[1],-25)end))a.btn(398,d+4,74,48,'+',at(function()return v.change(g,a3[1],25)end))
else
a.text(14,d+30,b(false,'none in town, people travel'),296,16)a.btn(318,d+4,154,48,b(false,'Build'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,b(false,'Tax ')..eW..'%',226,20)
a.btn(244,d+4,110,48,'-2%',at(function()return R.adjustTax(g,-2)end))a.btn(362,d+4,110,48,'+2%',at(function()return R.adjustTax(g,2)end))d=d+60
a.text(14,d,b(false,'taxes ')..a.Purse.short(eH)..b(false,' · spending ')..a.Purse.short(eO)..b(false,' · result ')..(de>=0 and'+'or'')..a.Purse.short(de)..b(false,'/wk'),452,18)
local aI=v.mood(g)a.wrap(b(false,'Mood from the budget: ')..(aI==0 and'0'or(aI>0 and'+'or'')..string.format('%.1f',aI))..b(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local au,k,C=a.Town.menu(g,0,7,606)local du=a.Town.site(g)for i=k,C do
local j=au[i]local h=j[1]local m=type(h)=='number'and(q.services[h]or q.business[h])local bT,b9=0,nil
for X,E in pairs(a.Town.own[g]or{})do if E.k=='m'and E.s==tostring(h)then if E.w then b9=L(b9 or 99,E.w)else bT=bT+1 end end end
local by=h=='park'and bT+((q.class or 1)>=2 and not(a.Works.gone[g]or{})['park:1']and 1 or 0)or y(m and m.open or 0,bT)a.bold(14,d+3,w(j[2]),300,19)a.text(14,d+28,(b9 and(b(false,'building, weeks: ')..b9)or(by>0 and b(false,'have: ')..by or b(false,'none')))..' · '..a.Town.effect(g,j),316,16)
local bZ=du and a.Works.plan(g,du,'build',tostring(h),'city')a.btn(336,d+2,136,48,bZ and a.Purse.short(a.Works.usual(g,bZ))or b(false,'no land'),function()if bZ then a.Works.tender(bZ)else a.err=b(false,'There is no free land left: something must go.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,b(false,'Plan: raze, repair'),function()a.Town.show(g)end)a.btn(244,664,228,56,b(false,'All buildings'),function()a.Town.cid=g;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b(false,'Approval'),bR,100)a.text(16,246,b(false,'Weeks to the election: ')..R.termWeeksLeft..b(false,' · salary $')..R.mayorSalary()..b(false,'/wk · term ')..(v.terms+1)..b(false,' of 3'),448,17)
local d=276
local function C(et,aU)a.btn(8,d,464,54,et,aU);d=d+60 end
C(b(false,'Receive citizens · 3 h · approval +4'),at(function()if u()-v.meet<7 then return false,b(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return G.tx(function()v.meet=u();R.changeApproval(g,4);V.gainCraft(f,16,2);f.stress=L(100,(f.stress or 0)+5);a.err=b(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))C(b(false,'Ask the capital for money · 2 h'),at(function()if u()-v.grant<90 then return false,b(false,'Once in three months. Wait ')..(90-u()+v.grant)..b(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return G.tx(function()v.grant=u()local U=r(100)<=35+K(V.craftLevel(f,16)/2)+f.stats[5]*2
local p=R.big(g,120+(q.class or 1)*110)if U then R.treasury[g]=cP+p;a.err=b(false,'The capital gave ')..a.dollars(p)..'.'else a.err=b(false,'The capital replied: "Hold on."')end
return true
end)end))C(v.debt>0 and b(false,'Town loan: left ')..a.dollars(v.debt)or b(false,'Take a town loan of ')..a.dollars(R.big(g,600)),at(function()if v.debt>0 then return false,b(false,'Repaid at ')..a.dollars(v.debtWk or 1)..b(false,' a week.')end
return G.tx(function()v.debt,v.debtWk=R.big(g,690),R.big(g,24);R.treasury[g]=cP+R.big(g,600);a.err=b(false,'The treasury is refilled. Repay ')..a.dollars(v.debtWk)..b(false,' a week, with interest.');return true end)
end))a.btn(8,d,228,54,b(false,'Take from the treasury'),function()a.Purse.go('steal')end)a.btn(244,d,228,54,b(false,'Flee abroad'),function()a.Purse.go('flee')end);d=d+60
a.btn(8,d,228,54,b(false,'Give to the town'),function()a.Purse.go('gift')end)
a.btn(244,d,228,54,b(false,'Resign'),function()a.confirm(b(false,'Resign as mayor?'),b(false,'No election for half a year.'),function()G.tx(function()v.fall(b(false,'You resigned.'));a.screen='politics';return true end)end,b(false,'Resign'))
end);d=d+60
if R.lastActionMsg then d=a.wrap(R.lastActionMsg,d+6,444,22,3)end
a.wrap(b(false,'Below 22% approval or a treasury a week of taxes in the red the council removes you. Two weeks out of town cost votes too.'),y(d+6,660),444,21,3)
else
local t=q.d
local d=212
local function b4(p,ae)a.bold(16,d,p,170,19);for e=1,10 do local l=190+(e-1)*22;if e<=ae then a.ink(l,d+4,18,14)else a.box(l,d+4,18,14)end end;a.bold(416,d,tostring(ae),50,20,true);d=d+36 end
b4(b(false,'Health care'),t.care);b4(b(false,'Cleanliness'),t.clean);b4(b(false,'Safety'),t.safe);b4(b(false,'Roads'),t.road)
d=d+6
local function aQ(k,C)a.text(16,d,k,270,18);a.bold(280,d,tostring(C),186,19,true);d=d+30 end
aQ(b(false,'People'),a.num(t.pop));aQ(b(false,'Looking for work'),a.num(t.seek));aQ(b(false,'Poor'),a.num(t.poor));aQ(b(false,'Firms'),a.num(q.firms))
aQ(b(false,'Born and died a year'),a.num(t.births)..' / '..a.num(t.deaths))local M,ad=a.Past.ruinText(g)if M then d=a.wrap(b(false,'The town is recovering: ')..M..'.',d+4,444,22,2)end
a.btn(8,648,228,60,b(false,'Town plan'),function()a.Town.show(g)end)
a.btn(244,648,228,60,b(false,'All figures'),function()a.Town.cid=g;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
end,
[10]=function(aM,aj,bQ)
return function(g,H,eE)local E=aj.plan(g)[H]local M={k='lot',c=eE}if E.t=='obj'then M.b,M.bk='bld',E.k
elseif E.t=='park'or E.t=='church'or E.t=='bank'or E.t=='club'then M.b,M.bk='bld',E.t
elseif E.t=='own'and E.o.k=='m'then M.b,M.bk='bld',tonumber(E.o.s)or E.o.s
elseif E.t=='own'and E.o.k=='clear'then M.b=nil
elseif E.t=='free'then M.b=nil
elseif aj.LAND[E.t]then M.b=E.t
else return false end
bQ.drop(g,E)aj.own[g]=aj.own[g]or{}aj.own[g][H]=M
aj.touch();aM.refresh()return true
end
end,
[11]=function(G,aq,aj,a,o,bQ,y,F)
return function(g,H)local E=aj.plan(g)[H]local i=E.t=='own'and E.o
if not i or i.k~='firm'then return false end
local W,p=bQ.firm(i.f)if not W then return false end
return G.tx(function()if(W.acqK or 0)>0 then bQ.drop(g,{t='obj',k=W.acqK,u=W.acqU})end
local eM=aq.retail(W)aq.closeAndSellFirm(p)aj.own[g][H]={k='lot',b='bld',bk=eM and 19 or 13,c=y((aj.own[g][H]or{}).c or 0,F(aj.land(g,H)+(a.Items.homePrice(o.Cities()[g])or 400)*0.3))}for J,B in pairs(aj.own[g])do if B.f==W.id and B.k~='lot'then aj.own[g][J]={k='lot',b='bld',bk=13,c=y(B.c or 0,20)}end end
aj.touch()return true
end)end
end,
[12]=function(G,b,A,R,a,o,r,ec,ek,aA,bA,y,L,u,F,bb,dt,eV)
return function(g,i,p)local f=a.person
if f.cash<p then return false,b(false,'You are short of ')..a.dollars(p-f.cash)..'.'end
if u()-ec(g,i)<60 then return false,b(false,'You have been shown the door. Wait a couple of months.')end
if(i.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return G.tx(function()local aB,an=bb(g,i),A.need(g,i)
i.n=(i.n or 0)+1
if not eV(g,i)then
bA(g,i,0);dt(g,i)R.addFame(g,-5)if r(100)<=20+A.law(g)*5 then
a.EduLaw.openCase(g,b(false,'Attempted bribery'),F(L(p,400)/2),15,7)A.msg=aA(i)and aB..b(false,' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
or aB..b(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else A.msg=aB..b(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
a.log(aA(i)and b(false,'Police')or b(false,'Town Hall'),b(false,'The bribe was refused.'))return true
end
if p<an then
bA(g,i,1)if i.n>=4 or p<an*0.2 and i.n>=2 then
dt(g,i)A.msg=aB..b(false,' stands up: "We are wasting public time." Better stay away for a couple of months.')
else
i.say=p<an*0.35 and b(false,'"Is this for tea? I do not drink tea." The sum offended him.')or p<an*0.7 and b(false,'"I am hard of hearing. Speak louder, much louder."')
or b(false,'"I almost heard you. Just a little louder."')end
return true
end
f.cash=f.cash-p
bA(g,i,1)if i.k=='plot'then A.take(g,i.i,p)elseif i.k=='permit'then A.perm[A.key(g,i.f,i.b)]={t=u()+180,d=i.d};if A.app and A.app.c==g then A.app=nil end
elseif i.k=='case'then a.EduLaw.legalCase=nil
elseif i.k=='roof'then A.roof[g]={e=A.epoch(g),t=u()+180}elseif aA(i)then local aa=a.Street.get();aa.cop[g]=A.chiefEra(g);local S=o.Cities()[g].country;aa.heat[S]=y(0,(aa.heat[S]or 0)-20)end
A.trail[#A.trail+1]={c=g,s=p,r=ek(g,i,p),w=12,h=aA(i)and 1 or nil}A.msg=aB..(i.k=='plot'and b(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or i.k=='permit'and b(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or i.k=='roof'and b(false,' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
or aA(i)and b(false,' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ')..a.dollars(A.chiefFee(g))..'.'
or b(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))a.log(aA(i)and b(false,'Police')or b(false,'Town Hall'),(aA(i)and b(false,'You came to terms with the police chief: ')or b(false,'You came to terms with the mayor: '))..a.dollars(p)..'.')
return true
end)end
end,
[13]=function(G,b,A,R,aj,a,o,O,aA,es,y,bb)
return function()local g,i,f=o.S(a.hero),A.deal,a.person
if not g or not i or R.mayorCid==g and not aA(i)or i.k=='case'and not a.EduLaw.legalCase and not A.msg then a.screen=g and'place'or'map';return end
local q=o.Cities()[g]local bS=i.back or i.k=='plot'and'town'or i.k=='permit'and'permit'or'place'a.header(b(false,'A talk without witnesses'),o.title(q))local aB,e=bb(g,i),es(g,i)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=aB,cid=g,craftId=aA(i)and 24 or 16,slot=aA(i)and 71 or 70},nil)
a.bold(136,78,(aA(i)and b(false,'Police chief ')or b(false,'Mayor '))..aB,334,20)a.text(136,108,e==nil and b(false,'Takes money or not: unknown')or e and b(false,'They say: takes. And is building a villa')or b(false,'They say: honest. A pity'),334,17)
a.text(136,134,b(false,'Order in the country: ')..A.lawWord(g),334,17)a.text(136,160,b(false,'In the town ')..q.d.safe..'/10 · '..b(false,'you have ')..a.dollars(f.cash),334,17)if A.msg then
local d=a.wrap(A.msg,216,444,27)
a.btn(8,y(380,d+24),464,68,b(false,'Go on'),function()A.msg,A.deal=nil,nil;a.screen=i.k=='permit'and not i.back and'business'or bS end)a.bottom(function()A.msg,A.deal=nil,nil;a.screen=bS end)return
end
if aA(i)and A.paid(g)then
a.wrap(b(false,'"All quiet, the town is asleep. And you go along." Every week it costs ')..a.dollars(A.chiefFee(g))..'.',216,444,27)
a.btn(8,400,464,62,b(false,'Stop paying'),function()G.tx(function()a.Street.get().cop[g]=nil;return true end)end)a.bottom(a.go(bS));return
end
local bl=i.k=='plot'and b(false,'You need the whole plot, to be cleared: ')..aj.nameOf(g,i.i)or i.k=='case'and b(false,'You need the case closed: ')..a.lower(a.EduLaw.legalCase.charge)
or i.k=='permit'and b(false,'You need a permit: ')..A.title(i.f,i.b)or i.k=='roof'and(A.roofed(g)and b(false,'Already covers you, days left: ')..A.roofed(g)..b(false,'. You may extend it')or b(false,'Let him not notice your illegal business for half a year'))
or b(false,'Let the police look the other way: fewer raids, less searching')local d=a.wrap(i.say or bl..'.',208,444,24,3)local k,C=a.Odds.guess(A.need(g,i),g*83+(aA(i)and 1 or 2))
d=a.wrap(k and e~=false and b(false,'You would say such a person wants ')..a.dollars(k)..b(false,' to ')..a.dollars(C)..'.'or b(false,'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'),y(d+4,262),444,21,2)
local function at(aU)return function()local U,j=aU();if not U then a.err=j or b(false,'Not now.')end end end
d=y(d+6,312)if e==nil then a.btn(8,d,464,52,b(false,'Ask around first · 2 h, $5'),at(function()return A.ask(g,i)end))end
i.sum=O(i.sum or 50,5,y(5,f.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(i.sum),448,30,true)local ab=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 5
for J=0,2 do local p=ab*({1,5,20})[J+1]a.btn(8+J*156,428,152,50,'+'..p,function()i.sum=i.sum+p end)
a.btn(8+J*156,482,152,50,'-'..p,function()i.sum=y(5,i.sum-p)end)end
a.btn(8,540,464,64,b(false,'Put into the envelope ')..a.dollars(i.sum),function()if(i.n or 0)>0 then at(function()return A.offer(g,i,i.sum)end)();return end
a.confirm(b(false,'Offer a bribe?'),a.dollars(i.sum)..b(false,'. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'),at(function()return A.offer(g,i,i.sum)end),b(false,'Offer'))
end)a.wrap(b(false,'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'),612,444,21,4)
a.bottom(a.go(bS))end
end,
[14]=function(R,dW,aj,a,o,O,y,L,F)
return function(g,W,C,t,cp)local q=o.Cities()[g]local c,p=q.class or 1,aj.districts(q)local bq,c6=t==1 and p>1,t==p and p>1 or p==1
local bt=q.d or{}local eG=(bt.poor or 0)/y(1,bt.pop or 1)
local eq=(bt.seek or 0)/y(1,(bt.seek or 0)+(bt.work or 0))local ad={}local function z(ae,bE,bv)ae=F(ae);if ae~=0 then ad[#ad+1]={ae,bE,bv}end;return ae end
local h=62
h=h+z(-dW[C]*(W==3 and 6 or 11)*(bq and 1.7 or c6 and 0.6 or 1)*(cp and 0.4 or 1),'дым и грохот','smoke and noise')
h=h+z(-(c-1)*(bq and 13 or c6 and 2 or 6),bq and'центр богатого города'or'город небедный',bq and'the centre of a rich town'or'the town is not poor')h=h+z(L(26,eG*45),'городу нужны деньги','the town needs money')h=h+z(L(24,eq*170),'людям нужна работа','people need jobs')
local cJ=a.Ward.info(g,t).wealth
if p>1 then h=h+z((5-cJ)*2,cJ>5 and'район богатый'or'район бедный',cJ>5 and'a rich district'or'a poor district')end
if bq and c>=2 then h=h+z(-10,'жители центра напишут жалобу','the centre will complain')end
h=h+z(L(8,R.getFame(g)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then h=h+z(-12,'у вас судимость','you have a record')end
table.sort(ad,function(l,d)return math.abs(l[1])>math.abs(d[1])end)return O(h,2,97),ad
end
end,
[15]=function(G,b,A,a,r,u)
return function(g,W,C,t,cp)local f,p=a.person,A.fee(g)if A.app then return false,b(false,'One paper is already being considered.')end
local e=A.key(g,W,C)if(A.deny[e..':'..t]or 0)>u()then return false,b(false,'Refused here. Again in ')..(A.deny[e..':'..t]-u())..b(false,' days, or another district.')end
if f.cash<p then return false,b(false,'You need ')..a.dollars(p)..'.'end
if not a.Week.spend(60)then return false,a.err end
return G.tx(function()f.cash=f.cash-p
A.app={c=g,f=W,b=C,d=t,k=cp and 1 or nil,t=u()+6+r(9)}a.log(b(false,'Papers'),b(false,'Application filed: ')..A.title(W,C)..'.')return true
end)end
end,
[16]=function(b,A,a,r,u)
return function()local k=A.app
if not k then return end
A.app=nil
local e=A.key(k.c,k.f,k.b)local c,ad=A.chance(k.c,k.f,k.b,k.d,k.k)local h
if r(100)<=c then A.perm[e]={t=u()+180,d=k.d,k=k.k};h=b(false,'Permit granted: ')..A.title(k.f,k.b)..b(false,'. Valid for half a year.')
else
A.deny[e..':'..k.d]=u()+60
local M;for X,l in ipairs(ad)do if l[1]<0 then M=b(l[2],l[3]);break end end
h=b(false,'Refused: ')..A.title(k.f,k.b)..(M and b(false,'. Reason: ')..M or'')..'.'end
a.log(b(false,'Papers'),h)return h
end
end,
[17]=function(aq,b,A,a)
return function(g,W,C)local l=A.granted(g,W,C)if not l then return false,b(false,'A town permit is needed.')end
local cs=l.k and A.filterCost(W)or 0
if a.person.cash<aq.FORMATS[W][4]+aq.start(W)+cs then return false,b(false,'You need ')..a.dollars(aq.FORMATS[W][4]+aq.start(W)+cs)..'.'end
local U,B=aq.openNew(g,W,aq.start(W),nil,false,C)if not U then return false,B end
a.person.cash=a.person.cash-cs
A.perm[A.key(g,W,C)]=nil
A.settle(aq.firms[#aq.firms],l)return true
end
end,
[18]=function(G,aq,b,A,R,aj,a,o,O,K,y,L,u)
return function()local g,i=o.S(a.hero),A.pick
local q=g and o.Cities()[g]if not q or q.ghost or not i then a.screen='business';return end
local p=aj.districts(q)i.d=O(i.d or p,1,p)local aT=aq.chosenBranch or 1
a.header(b(false,'A permit for production'),A.title(i.f,aT))local k=A.app
if k then
a.wrap(b(false,'The committee is considering: ')..A.title(k.f,k.b)..', '..o.title(o.Cities()[k.c])..b(false,'. The answer in days: ')..y(1,k.t-u())..'.',90,444,28)
if k.c==g and R.mayorCid~=g then a.btn(8,230,464,62,b(false,'Talk to the mayor'),function()A.go({k='permit',f=k.f,b=k.b,d=k.d})end)end
a.btn(8,304,464,62,b(false,'Withdraw the application'),function()G.tx(function()A.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local l=A.granted(g,i.f,aT)if l then
a.wrap(b(false,'The permit is here: ')..a.Ward.name(g,l.d or 1)..b(false,', days left ')..l.t-u()..b(false,'. The business will open in this district, the plot is set aside.')..(l.k and b(false,' The paper demands filters: another ')..a.dollars(A.filterCost(i.f))..'.'or''),90,444,27)
local c7=aq.FORMATS[i.f][4]+aq.start(i.f)+(l.k and A.filterCost(i.f)or 0)a.btn(8,260,464,70,b(false,'Open · ')..a.dollars(aq.FORMATS[i.f][4]+aq.start(i.f)+(l.k and A.filterCost(i.f)or 0)),function()if a.person.cash<c7 then aq.credit(c7,a.upper(A.title(i.f,aT)),function()return A.open(g,i.f,aT)end);return end
local U,j=A.open(g,i.f,aT)if U then a.screen='business';a.filter=1;a.navFilter=true else a.err=j end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b(false,'Where to put it'),448,20)local z=K(464/p)for e=1,p do
a.btn(8+(e-1)*z,102,z-4,54,p==1 and b(false,'By the village')or a.Ward.name(g,e),function()i.d=e end)
if e==i.d then a.ink(14+(e-1)*z,148,z-16,5)end
end
a.btn(8,166,464,54,(i.k and'● 'or'○ ')..b(false,'Fit filters · ')..a.dollars(A.filterCost(i.f)),function()i.k=not i.k end)local c,ad=A.chance(g,i.f,aT,i.d,i.k)a.bar(236,b(false,'Chance'),c,100)
local d=280
for e=1,L(5,#ad)do a.bold(16,d,(ad[e][1]>0 and'+'or'')..ad[e][1],60,19);a.text(80,d,b(ad[e][2],ad[e][3]),384,19);d=d+28 end
d=432
local function at(aU)return function()local U,j=aU();if not U then a.err=j or b(false,'Not now.')end end end
a.btn(8,d,464,62,b(false,'File the application · 1 h, ')..a.dollars(A.fee(g)),at(function()return A.file(g,i.f,aT,i.d,i.k)end))if R.mayorCid==g then
a.btn(8,d+72,464,62,b(false,'Sign it yourself'),function()
a.confirm(b(false,'Sign it yourself?'),b(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()A.sign(g,i.f,aT,i.d)end,b(false,'Sign'))
end)else a.btn(8,d+72,464,62,b(false,'Talk to the mayor'),function()A.go({k='permit',f=i.f,b=aT,d=i.d})end)end
a.wrap(b(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),d+148,444,23,4)
a.bottom(a.go('business'))end
end,
[19]=function(G,b,v,A,R,dZ,w,a,y)
return function()local E=A.office()if not E then a.screen='deals';return end
local g=E=='mayor'and R.mayorCid or A.clerk().cid
a.header(b(false,'How you serve'),E=='mayor'and b(false,'you are the mayor')or A.clerk().posTitle)local d=78
for X,h in ipairs(dZ)do
a.card(8,d,464,124,function()G.tx(function()A.st=h[1];return true end)end)if A.st==h[1]then a.box(11,d+3,458,118)end
a.bold(20,d+10,(A.st==h[1]and'● 'or'○ ')..w(h[2])..(h[1]=='take'and' · +'..a.dollars(A.income(g))..b(false,'/wk')or''),430,21)a.wrap(w(h[3]),d+42,432,23,3)d=d+134
end
local t=E=='mayor'and v.susp or A.dirt
a.bar(d+6,b(false,'Traces'),t,100)a.wrap((A.st=='honest'and E=='clerk'and b(false,'Weeks to the rise: ')..y(1,12-A.honor)..'. 'or'')
..b(false,'Order in the country: ')..A.lawWord(g)..b(false,'. The stricter it is, the sooner traces are found.'),d+46,444,24,3)a.bottom(a.go('deals'))end
end,
[20]=function(aL,G,n,av,b,w,a,o,r,bi,y,u)
return function(e)local f,g=a.person,o.S(a.hero)local B,H=n.find(f,e)if not B or not g then return false end
if bi(B)then return false,b(false,'The treatment still holds.')end
local aa,aP=av.localClinicState(g)if aa~='open'then return false,aP end
local p=n.price(e,B.s)if f.cash<p then return false,b(false,'You need ')..a.dollars(p)..'.'end
if not a.Week.spend(240)then return false,a.err end
return G.tx(function()f.cash=f.cash-p
local c3,eo,eb=n.odds(e,B.s)local M=r(100)if M<=eb then n.die(e,b(false,'The operation took three hours. The surgeon did all he could.'));return true end
if aL[e][5]then f.energy=y(5,f.energy-40)end
local i=r(100)if i<=c3 then table.remove(f.ail,H);n.msg=w(aL[e][1])..b(false,': cured.')elseif i<=c3+eo then B.h=u()+182;B.s=y(1,B.s-1);n.msg=w(aL[e][1])..b(false,': it has gone quiet. Repeat the treatment in half a year.')
else B.f=u();n.msg=w(aL[e][1])..b(false,': it did not help. You may try again.')end
a.log(b(false,'Hospital'),n.msg)return true
end)end
end,
[21]=function(G,n,av,b,a,o,u)
return function()
local f,g=a.person,o.S(a.hero)if not g then return false,b(false,'Doctors are found in towns.')end
local aa,aP=av.localClinicState(g)if aa~='open'then return false,aP end
if f.cash<8 then return false,b(false,'The check-up costs $8.')end
if not a.Week.spend(120)then return false,a.err end
return G.tx(function()f.cash=f.cash-8;f.exam=u()local p=0
for X,B in ipairs(f.ail or{})do if not B.v then p=p+1;B.v=1 end end
n.msg=p>0 and b(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or b(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
end,
[22]=function(G,n,av,b,a,o,y)
return function()
local f,g=a.person,o.S(a.hero)local i=f.inj
if not i or i.c then return false,b(false,'The injury is being treated.')end
if not g then return false,b(false,'Doctors are found in towns.')end
local aa,aP=av.localClinicState(g)
if aa~='open'then return false,aP end
if f.cash<12 then return false,b(false,'You need $12.')end
if not a.Week.spend(120)then return false,a.err end
return G.tx(function()f.cash=f.cash-12;i.c=1;i.w=y(1,math.ceil(i.w*0.6));n.msg=b(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
end,
[23]=function(n,b,a,r,ev)
return function(ep)local f=a.person
if not f or not f.alive or a.noEvents then return end
if ev(ep*0.012*(a.year<1960 and 1.3 or 1))then
if r(100)<=14 then n.die('crash',b(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
a.err=n.hurt(f,({'ribs','head','leg','arm'})[r(4)],b(false,'An accident on the way.'))if a.Maim and r(100)<=7 then a.err=a.Maim.give(f,({'leg','lame','eye','arm'})[r(4)],b(false,'An accident on the way.'))or a.err end
end
end
end,
[24]=function(aL,n,b,w,a,o,bi,L)
return function(f)local ad,h={},0
local function z(p,bE,bv)if p>=0.1 then h=h+p;ad[#ad+1]={p,b(bE,bv)}end end
z(n.ageRisk(f),'возраст','age')
for X,B in ipairs(f.ail or{})do
if B.v or B.s>=2 then local t=aL[B.k];if t[3]>0 and not bi(B)then z(B.s==3 and L(90,t[3]*40)or B.s==2 and t[3]*9 or t[3]*2.5,a.lower(w(t[1])),a.lower(w(t[1])))end end
end
local J,q=a.Jobs and a.Jobs.current,o.city(a.hero)if J and(J.load or 1)>=2 then z((J.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(f.health or 80)<40 then z((40-f.health)*0.8,'слабое здоровье','poor health')end
if(f.illness or 0)>=2 then z(f.illness*12,'тяжёлая болезнь','a serious illness')end
if(f.satiety or 60)<20 then z(15,'голод','hunger')end
if f.housing=='none'and not f.tent then z(4,'ночёвки на улице','nights in the open')end
if q and q.d and q.d.safe and q.d.safe<=4 then z((5-q.d.safe)*0.22,'опасный город','a dangerous town')end
z(0.6,'случай','chance')table.sort(ad,function(l,d)return l[1]>d[1]end)return L(99,h),ad
end
end,
[25]=function(aL,n,V,dH,b,dY,w,a,o,bi,L,u,F)
return function()local f=a.person
local M,ad=n.risk(f)a.header(b(false,'Health'),a.years(V.age(f))..b(false,' · the most health ')..V.healthCap(f))a.bar(76,b(false,'Health'),f.health,100)a.bold(16,108,b(false,'Risk to die within a year: ')..(M<1 and'<1'or tostring(F(M)))..'%',448,22)
local h=''for e=1,L(4,#ad)do h=h..(e>1 and', 'or'')..ad[e][2]..' '..(ad[e][1]<1 and'<1'or tostring(F(ad[e][1])))end
local d=a.wrap(b(false,'It is made of: ')..h..'.',138,444,22,2)+6
a.line(14,d,466,d);d=d+8
local function at(aU)return function()local U,j=aU();if not U then a.err=j or b(false,'Not now.')else a.err=n.msg end;n.msg=nil end end
if(f.illness or 0)>0 then
a.card(8,d,464,58,a.go('clinic'));a.bold(18,d+6,V.illName(f.illness),420,19);a.text(18,d+32,b(false,'a chill or fever: a doctor or medicine'),420,16);a.bold(446,d+12,'›',22,26);d=d+64
end
if f.inj then
a.card(8,d,464,58);a.bold(18,d+6,w(dH[f.inj.k][1]),300,19);a.text(18,d+32,b(false,'heals in weeks: ')..f.inj.w..(f.inj.c and b(false,' · treated')or''),310,16)if not f.inj.c then a.btn(344,d+6,122,46,b(false,'Treat · $12'),at(n.heal))end
d=d+64
end
if a.Maim and o.S(a.hero)then local bL=a.Maim.rows(f,d);if n.msg then a.err=n.msg;n.msg=nil end;d=bL end
local bb=0
for X,B in ipairs(f.ail or{})do
if(B.v or B.s>=2)and d<540 then
bb=bb+1
a.card(8,d,464,58);a.bold(18,d+6,w(aL[B.k][1])..' · '..w(dY[B.s]),320,18)
a.text(18,d+32,bi(B)and b(false,'quiet, days left: ')..B.h-u()or w(aL[B.k][2]),320,16)if not bi(B)then
a.btn(344,d+6,122,46,b(false,'Treat'),function()local c,N,t=n.odds(B.k,B.s)a.confirm(w(aL[B.k][1]),a.upper(w(aL[B.k][6]))..', '..a.dollars(n.price(B.k,B.s))..b(false,'. Cures it: ')..c..b(false,'%, quiet for half a year: ')..L(100-c,N)..'%'..(t>0 and b(false,'. Risk to die on the table: ')..t..'%'or'')..'.',at(function()return n.treat(B.k)end),b(false,'Treat it'))
end)end
d=d+64
end
end
if bb==0 and not f.inj and(f.illness or 0)==0 then d=a.wrap(b(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),d+6,444,24)+8 end
a.btn(8,610,228,62,b(false,'Check-up · 2 h, $8'),at(n.exam))a.btn(244,610,228,62,b(false,'Hospitals'),a.go('clinic'))if f.exam then a.text(16,582,b(false,'Last check-up, days ago: ')..u()-f.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
end,
[26]=function(a,o,aR,y,F)
return function(g,j)
local q,au=o.Cities()[g],{}if j=='plane'then
local cS,bL=o.xy(q.cells[1])for T,c in ipairs(o.Cities())do if T~=g and not c.ghost and(c.air or c.class>=3)then
local dz,dA=o.xy(c.cells[1]);local t=y(aR(cS-dz),aR(bL-dA));local ah={}for e=0,t do ah[e+1]=1+F(cS+(dz-cS)*e/t)+F(bL+(dA-bL)*e/t)*a.cols end
if t>=4 then au[#au+1]={T,t,ah}end
end end
else
local aV,i,e,bu={},{},1,{}for X,c in ipairs(q.cells)do aV[c]=0;bu[c]=0;i[#i+1]=c end
if q.stop and not aV[q.stop]then aV[q.stop]=0;bu[q.stop]=0;i[#i+1]=q.stop end
local dr={[g]=true}while e<=#i do
local H=i[e];e=e+1
local h=o.S(H)if h and not dr[h]and not o.Cities()[h].ghost and(j~='train'or o.Cities()[h].station)then
dr[h]=true
local ah,k={},H
while k and k~=0 do table.insert(ah,1,k);k=aV[k]end
if#ah>=3 then au[#au+1]={h,#ah-1,ah}end
end
if bu[H]<60 then for t=1,6 do
local J=o.near(H,t)if J and not aV[J]and(j=='train'and o.railed(H,J)or j~='train'and o.road(H,J))then aV[J]=H;bu[J]=bu[H]+1;i[#i+1]=J end
end end
end
end
table.sort(au,function(k,C)if k[2]~=C[2]then return k[2]<C[2]end;return k[1]<C[1]end)
return au
end
end,
[27]=function(bm,af,D,a,K,y,L,u,eD,F,e_)
return function()local J,j=af.current,D.mode()if not j then return{}end
local aH=J.cid..':'..u()..':'..j..D.n
if D.day and D.day.k==aH then return D.day.l end
local az,aS=e_(J.cid,j),{}local eh=j=='call'and 9 or({14,22,34,99})[D.grade()]*(j=='plane'and 2 or 1)while#az>2 and az[#az][2]>eh do az[#az]=nil end
for e=1,L(3,#az)do
local k,C=K((e-1)*#az/L(3,#az))+1,K(e*#az/L(3,#az))
local z=az[k+a.roll(J.cid*7+e,u()+D.n,C-k+1)-1]local N=y(1,F(z[2]*eD(j)))aS[e]={to=z[1],d=z[2],path=z[3],h=N,pay=y(3,F(J.weeklyPay*((j=='call'and 0.06 or 0.1)+N*0.016))),g=a.roll(J.cid+e,u()+5,#bm)}end
D.day={k=aH,l=aS}return aS
end
end,
[28]=function(a,o,K)
return function(c)local k,C=c.path,c.n
local aV,dw=K((c.i-1)*(#k-1)/C)+1,K(c.i*(#k-1)/C)+1
local h={a=aV,b=dw,hill=0,wood=0,water=0}for e=aV+1,dw do
local N=k[e]if N<=a.totalHex and N>=1 then
if o.W(N)then h.water=h.water+1 elseif o.T(N)==3 then h.hill=h.hill+1 elseif o.B(N)==1 then h.wood=h.wood+1 end
if e>1 and o.stream(k[e-1],N)then h.river=true end
local q=o.S(N);if q and e<#k and q~=c.h and q~=c.to and not o.Cities()[q].ghost then h.town=q end
end
end
h.night=(c.clock%24)>=21 or c.clock%24<5
return h
end
end,
[29]=function(G,af,b,D,a,o,O,r,L,u,F,cN,bK)
return function(E)local J,f=af.current,a.person
if D.cur then return false end
if D.mode()=='call'and u()<(D.rest or 0)then a.err=b(false,'The next call comes in days: ')..D.rest-u()..'.';return false end
if o.S(a.hero)~=J.cid then a.err=b(false,'A run begins in the town of your job.');return false end
if f.energy<45 then a.err=b(false,'The tired are not let drive: you need 45 energy.');return false end
if(f.illness or 0)>0 or f.inj then a.err=b(false,'The doctor did not let you go.');return false end
if J.lastShiftDay==u()or(a.hour or 8)>12 then a.err=b(false,'Too late today. Runs leave in the morning.');return false end
return G.tx(function()local c={m=D.mode(),h=J.cid,to=E.to,path=E.path,d=E.d,hrs=E.h,pay=E.pay,g=E.g,n=#E.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local da=c.m=='call'and O(F(E.d/2),2,4)or O(F(E.d/3),3,6)if c.m=='plane'then c.n=da else c.q=L(1,da/c.n)end
if c.m=='call'then D.rest=u()+10;c.todo=1 end
if c.m=='bus'then c.pax=8+r(14)elseif c.m=='plane'then c.pax=4+r(a.year<1950 and 8 or 40)end
D.cur=c;J.lastShiftDay=u();cN(c);bK(c);a.screen='run'return true
end)end
end,
[30]=function(V,af,D,a,O,r,y)
return function(c,ak)local f=a.person
c.late=c.late+(ak.t or 0);c.load=O(c.load+(ak.l or 0),0,100);c.z=c.z+(ak.z or 0);c.fuel=O(c.fuel+(ak.fu or 0),0,100)c.used=c.used+y(0,ak.t or 0);c.clock=c.clock+(ak.t or 0)/60
f.cash=f.cash+(ak.c or 0);f.mood=O((f.mood or 60)+(ak.m or 0),0,100)
if ak.f and a.Politics then a.Politics.addFame(c.h,ak.f)end
if ak.k then V.gainCraft(f,af.current and af.current.craftId or 19,ak.k)end
if ak.r and r(100)<=ak.r then D.crash(c)end
end
end,
[31]=function(b,D,a,r,y)
return function(c)local f=a.person
c.load=y(0,c.load-35);c.late=c.late+50;c.used=c.used+50
if r(100)<=(c.m=='plane'and 12 or 5)then
a.Body.die('crash',c.m=='plane'and b(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or b(false,'It was not far to the town. Others delivered the load.'))
D.cur=nil;return
end
c.msg=(c.msg or'')..' '..(a.Body.hurt(f,({'ribs','arm','head','cut'})[r(4)],b(false,'An accident on the run.'))or'')end
end,
[32]=function(V,af,bf,a,O,y,F,bG)
return function(c,e)local h,J=bG(c),af.current
local M
if c.m=='plane'then M=e==1 and 3+h.hill*5+(c.wx==3 and 10 or 0)or e==2 and(c.wx==1 and 4 or c.wx==4 and 20 or 12)or 4+(c.wx==2 and 5 or 0)
else
local dp=c.m=='train'and 0.5 or 1
M=5+h.hill*4+(h.river and 2 or 0)+(h.night and 5 or 0)+(bf.ADD[c.wx]+(c.wx==5 and(h.hill>0 or h.river)and 8 or 0))*dp
M=M*({0.35,1,1.4+(bf.FAST[c.wx]-1.4)*dp})[e]end
M=M*(1+y(0,c.z-40)/50)*(1.15-V.craftLevel(a.person,J and J.craftId or 19)/160)
return O(F(M*(c.q or 1)),1,85)end
end,
[33]=function(G,cd,b,D,w,d2,a,o,O,r,a6,y,L,F,bG,bK)
return function(e)local c=D.cur
if not c or c.ev or c.fin then return false end
if c.broken then a.err=b(false,'First mend the vehicle.');return false end
return G.tx(function()local h,f=bG(c),a.person
local i=c.q or 1;c.sp=e
local j,eI=D.minutes(c,e),D.risk(c,e)c.msg=nil
c.late=c.late+j-(c.q and c.hrs*60/c.n*1.04 or F(c.hrs*60/c.n*1.04));c.used=c.used+j;c.clock=c.clock+j/60
c.z=c.z+(c.m=='plane'and 5 or({6,7,10})[e]*i)+(h.night and 5*i or 0)if c.m=='plane'then c.fuel=c.fuel-F(86/c.n*(1-c.wind[e]*0.1)*(e==3 and 1.12 or 1))
elseif c.m=='train'and a.year<1956 then
c.st=c.st-({10,18,30})[e]*i-L(12,h.hill*5*i)if c.st<=0 then c.st=35;c.late=c.late+30;c.used=c.used+30;c.msg=b(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else c.fuel=c.fuel-(c.q and 92/c.n*({0.8,0.95,1.15})[e]or F(80/c.n*({0.85,1,1.4})[e]))end
if c.fuel<=0 then
c.fuel=25
if c.m=='plane'then c.late=c.late+90;c.load=y(0,c.load-40);c.used=c.used+90;c.msg=b(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else c.late=c.late+40;c.used=c.used+40;c.msg=b(false,'Out of petrol. Forty minutes on foot with a can to a village and back.')end
end
if r(100)<=eI then
local a9=r(3)if c.q and c.m~='train'and a.Fix and c.i<c.n and r(100)<=55 then a.Fix.breakdown(c)else
c.msg=(c.msg and c.msg..' 'or'')..w(d2[c.m][a9])a6(c,12+r(18));c.load=y(0,c.load-5-r(14))if r(100)<=7 then D.crash(c)end
end
end
if not f.alive then return true end
if c.m=='bus'and h.town and not c.q then local p=r(9)-4;c.pax=O(c.pax+p,2,40)end
if c.q and c.m=='bus'and D.here(c)and c.stop~=c.i and not(c.i>1 and o.S(c.path[c.i+1])==o.S(c.path[c.i]))then
c.load=y(0,c.load-12);c.msg=(c.msg and c.msg..' 'or'')..b(false,'You passed the stop. Three wanted to get off and now tell everyone so.')
end
c.i=c.i+1
if c.i>c.n then
c.i=c.n;c.over=1
if c.m=='train'then c.fin={w=r(3),s=r(3),wx=c.wx}elseif c.m=='plane'then c.fin={w=r(4),g=1}else D.arrive()end
return true
end
bK(c)local q=c.q and D.here(c)if q and q~=c.seen then c.seen=q;c.msg=(c.msg and c.msg..' 'or'')..b(false,'You drove into ')..o.title(o.Cities()[q])..(c.m=='train'and'.'or b(false,'. There is a filling station here.'))end
if not c.broken and r(100)<=55*i then
local az=#cd[c.m];local B=r(az);if B==c.last then B=B%az+1 end
c.ev=B;c.last=B
end
return true
end)end
end,
[34]=function(G,b,D,a,O,r,cv,y,L)
return function()local c=D.cur
if not c or c.ev or c.fin then return false end
local q=c.q and D.here(c)if c.z<10 and not(q and c.m=='bus'and c.stop~=c.i)then a.err=b(false,'You are not tired yet, and nobody gets off here.');return false end
return G.tx(function()c.z=y(0,c.z-22);cv(c,{t=q and c.m=='bus'and 8 or 15})c.msg=b(false,'You stood a while. Your legs remembered what they are for.')if q and c.m=='bus'and c.stop~=c.i then local aS,df=r(5),r(6);c.stop=c.i;c.pax=O(c.pax-aS+df,2,40);c.load=L(100,c.load+6);c.msg=b(false,'A stop. Got off: ')..aS..b(false,', got on: ')..df..'.'end
return true
end)end
end,
[35]=function(G,b,D,a,cv)
return function()local c=D.cur
if not D.here(c)then a.err=b(false,'Petrol is sold only in towns. Drive on to the next one.');return false end
if c.fuel>92 then a.err=b(false,'The tank is full.');return false end
if a.person.cash<2 then a.err=b(false,'You need $2.');return false end
return G.tx(function()a.person.cash=a.person.cash-2;c.fuel=100;cv(c,{t=8});c.msg=b(false,'A full tank. The man wiped the windscreen and asked how things are where you come from.');return true end)
end
end,
[36]=function(G,b,D,a,O,r,a6,y,L,F)
return function(e)local c=D.cur;local W=c.fin
local an=O(4-F((W.w+W.s+(W.wx>1 and 2 or 0))/2.4),1,3)return G.tx(function()c.fin=nil
if e==an then c.load=L(100,c.load+6);c.msg=b(false,'You stopped door to door. The stationmaster saluted.')elseif e<an then a6(c,8);c.msg=b(false,'You braked early and crept to the platform before the band.')
else c.load=y(0,c.load-22);c.msg=b(false,'You overshot the platform by two carriages. The suitcases went on foot.');if e-an>1 and r(12)==1 then D.crash(c)end end
if a.person.alive then D.arrive()end
return true
end)end
end,
[37]=function(G,b,D,a,r,y,L)
return function(e)local c=D.cur;local W=c.fin
return G.tx(function()if e==5 then
if c.fuel<12 then a.err=b(false,'Not enough petrol for another circle.');return false end
c.fuel=c.fuel-10;c.late=c.late+8;W.w=r(4);return true
end
c.fin=nil
local di=(e-W.w)%4
if di==0 then c.load=L(100,c.load+8);c.msg=b(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif di==2 then c.load=y(0,c.load-25);c.msg=b(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if r(100)<=5 then D.crash(c)end
else c.load=y(0,c.load-10);c.msg=b(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if a.person.alive then D.arrive()end
return true
end)end
end,
[38]=function(V,af,b,dR,D,w,ci,a,o,O,K,y,L,u,F)
return function()local c,J,f=D.cur,af.current,a.person
local cq=c.back and c.h or c.to
local cz=y(1,F(c.used/60))if c.q and c.plan then c.late=F(c.used-c.plan)end
if J then J.leaveUntil=u()+K(cz/12)+6 end
f.energy=y(8,f.energy-F(c.z*0.7))
c.at=1;c.over=nil;c.used=0;c.late=F(c.late);c.load=F(c.load)if c.q and c.m~='train'then c.fuel=100;if not c.back then c.msg=(c.msg and c.msg..' 'or'')..b(false,'They filled the tank at the terminus.')end end
D.quiet=true
local U=ci.ride(cz,'ride',o.Cities()[cq].cells[1])D.quiet=nil
if not U or not f.alive then D.cur=nil;return end
D.km=D.km+c.d*10
if not c.back then
c.z=0;a.Items.syncHousing()a.screen='run'return
end
local bz,m=c.late+(c.out or 0),3
if bz>10 then m=m-1 end;if bz>45 then m=m-1 end;if bz>120 then m=m-1 end;if c.load<75 then m=m-1 end;if c.load<45 then m=m-1 end
if c.m=='call'then m=c.stars and y(0,c.stars-(m<2 and 1 or 0))or 0 end
m=y(0,m)local aC=F(c.pay*({0.2,0.6,1,1.35})[m+1])D.n=D.n+1;D.best=y(D.best,c.d*10)f.cash=f.cash+aC
local h=({b(false,'The run went badly.'),b(false,'You got there, and that will do.'),b(false,'A good run.'),b(false,'A run like clockwork.')})[m+1]
h=h..' '..(bz>5 and b(false,'Minutes late: ')..bz or b(false,'On time'))..'. '..w(dR[c.m])..': '..c.load..'%. '..b(false,'Run money ')..a.dollars(aC)..'.'if J then
J.leaveUntil=0;J.shiftsDone=L(6,(J.shiftsDone or 0)+O(F(cz*2/8),1,4));J.lastShiftDay=u()
local aK=1+m;V.gainCraft(f,J.craftId or 19,aK);h=h..' '..V.craftName(J.craftId or 19)..' +'..aK..'.'end
if D.n%6==0 and D.n<=18 then h=h..b(false,' You are trusted with longer runs.')end
a.log(b(false,'Run'),o.title(o.Cities()[c.to])..'. '..h)
D.cur=nil;D.last=(c.msg and c.msg..' 'or'')..h
a.Items.syncHousing();a.screen='run'end
end,
[39]=function(G,b,D,a,r,y,cN,bK)
return function()local c,f=D.cur,a.person
if not c or not c.at then return false end
if f.energy<30 then a.err=b(false,'Sleep first: you need 30 energy.');return false end
if(a.hour or 8)>16 then a.err=b(false,'They will not let you out at night. In the morning.');return false end
return G.tx(function()local i={};for e=#c.path,1,-1 do i[#i+1]=c.path[e]end
c.path,c.back,c.at,c.i,c.clock,c.fuel,c.z,c.st,c.msg,c.ev,c.seen,c.stop=i,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
c.out=c.q and y(0,c.late)or nil;cN(c)if c.pax then c.pax=5+r(16)end
bK(c);a.screen='run'return true
end)end
end,
[40]=function(bf,a,o,K,y,L)
return function(c)local eA=a.oy;a.oy=0
local ar=c.at and#c.path or L(#c.path,K((c.i-(c.over and 0 or 1))*(#c.path-1)/c.n)+1)
local dn=o.travel(c.path,ar,c.m=='plane')local l,d=dn(c.path[ar])if c.m=='plane'then
local ab,ae=dn(c.path[#c.path]);local t=y(1,((ab-l)^2+(ae-d)^2)^0.5)for e=34,L(t,420),22 do local k,C=l+(ab-l)*e/t,d+(ae-d)*e/t;local B,W=k+(ab-l)*12/t,C+(ae-d)*12/t
if k>2 and k<478 and B>2 and B<478 and C>90 and C<425 then for i=-1,1 do a.line(k,C+i,B,W+i)end end end
end
if c.wx and not c.at then bf.paint(c.q and c.wx or c.wx,86,428)end
a.cut(l-30,d-21,60,36);a.box(l-30,d-21,60,36);a.box(l-29,d-20,58,34);a.pic(c.m,l,d-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=eA
end
end,
[41]=function(G,dD,bm,cd,dG,af,b,D,dU,dX,bf,w,a,o,d3,aR,c2,K,cw,a6,y,F,eK,bG)
return function()local c,J=D.cur,af.current
if not c then
local j=D.mode()if not j then a.screen='jobs';return end
a.header(j=='call'and b(false,'Calls to the villages')or b(false,'Runs'),b(false,'leave in the morning · runs ')..D.n..b(false,', km ')..D.km)local d=80
if D.last then d=a.wrap(D.last,d,444,24,7)+12 end
local au=D.offers()if#au==0 then a.wrap(j=='plane'and b(false,'There are no other airfields yet.')or b(false,'Nowhere to go: no town is linked with this one.'),d,444,26)end
for e,E in ipairs(au)do
a.card(8,d,464,96,function()D.last=nil;D.start(E)end)a.bold(18,d+8,o.title(o.Cities()[E.to]),290,22);a.bold(330,d+8,a.dollars(E.pay),110,22)a.text(18,d+40,E.d*10 ..b(false,' km · hours one way ')..E.h,430,18)
a.text(18,d+66,j=='call'and w(dD[J.craftId])or j=='lorry'and b(false,'load: ')..w(bm[E.g])or j=='train'and b(false,'a passenger train')or j=='bus'and b(false,'with stops on the way')or b(false,'passengers and mail'),430,17)
a.text(446,d+34,'›',20,24)d=d+104
end
if d<560 then a.wrap(j=='call'and b(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or b(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),d+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not c.at and not c.ev and not c.fin and a.Rules.gate('run')then return end
local cq=c.back and c.h or c.to
eK(c)a.header(o.title(o.Cities()[c.back and c.to or c.h])..' - '..o.title(o.Cities()[cq]),c.at and b(false,'arrived')or c2(c)..' · '..w(d3[c.wx])..b(false,' · km left ')..c.d*10-K(c.d*10*(c.i-1)/c.n))
if c.at then
a.wrap((c.msg and c.msg..' 'or'')..b(false,'You are in ')..o.title(o.Cities()[c.to])..(c.late>5 and b(false,', minutes late: ')..c.late or b(false,', on time'))..'. '..b(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if c.todo and a.Hands then a.btn(8,548,464,60,b(false,'Get to work'),function()if a.person.energy<15 then a.err=b(false,'Rest first: you need 15 energy.')else G.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,b(false,'The run home'),c.todo and function()a.confirm(b(false,'Leave without doing the work?'),b(false,'They waited for you. Such a trip is hardly paid.'),D.home,b(false,'Leave'))end or D.home)
a.btn(244,616,228,62,b(false,'Look round the town'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if c.q then
local p,c5=D.spare(c),c.t0+c.plan/60
a.text(16,418,b(false,'Due ')..c2({clock=c5})..(c5>=24 and b(false,' tomorrow')or'')..(p>=0 and b(false,' · to spare: ')or b(false,' · late by: '))..aR(p),300,17)
else a.text(16,418,c.late>5 and b(false,'Late, min: ')..F(c.late)or c.late<-5 and b(false,'Early, min: ')..-F(c.late)or b(false,'On schedule'),220,17)end
if c.pax then a.text(c.q and 324 or 246,418,b(false,'On board: ')..c.pax,c.q and 142 or 220,17)elseif c.m=='lorry'then a.text(324,418,w(bm[c.back and c.g%#bm+1 or c.g]),142,17)end
local cM=c.m=='train'and a.year<1956
cw(16,440,c.m=='lorry'and b(false,'Load is whole')or c.m=='train'and b(false,'Order')or b(false,'Content'),c.load)cw(246,440,cM and b(false,'Steam')or b(false,'Fuel'),cM and c.st or c.fuel)
cw(16,460,b(false,'Tiredness'),c.z)a.line(14,482,466,482)local d=488
if c.msg and not c.fin then d=a.wrap(c.msg,d,444,19,3)+4 end
if c.broken and a.Fix then return a.Fix.panel(c,d,'run')end
if c.ev then
local B=cd[c.m][c.ev]d=a.wrap(w(B[1]),d,444,22,4)+8
for e=1,2 do a.btn(8,652+(e-1)*62,464,58,w(B[e+1][1]),function()D.answer(e)end)end
return
end
if c.fin then
local W=c.fin
if c.m=='train'then
d=a.wrap(b(false,'The platform is ahead. The train is ')..w(({{false,'light'},{false,'usual'},{false,'heavy'}})[W.w])..b(false,', the speed is ')..w(({{false,'low'},{false,'middling'},{false,'full'}})[W.s])..b(false,', the rails are ')..(W.wx>1 and b(false,'wet')or b(false,'dry'))..b(false,'. The heavier, faster and wetter, the earlier one brakes.'),d,444,24,5)+10
for e,p in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do a.btn(8,594+(e-1)*60,464,56,w(p),function()D.brake(e)end)end
else
d=a.wrap(b(false,'The strip is below. The wind blows ')..w(dU[W.w])..b(false,'. One lands into the wind: point the nose where it comes from.'),d,444,24,4)+10
d=586
for e,p in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do a.btn(8+(e-1)%2*236,d+K((e-1)/2)*62,228,56,w(p),function()D.land(e)end)end
a.btn(8,d+124,464,54,b(false,'Circle again · fuel -10'),function()D.land(5)end)
end
return
end
local h=bG(c)local k={}if h.hill>0 then k[#k+1]=b(false,'hills')end
if h.wood>0 then k[#k+1]=b(false,'forest')end
if h.water>0 then k[#k+1]=b(false,'water')end
if h.river and c.m~='plane'then k[#k+1]=b(false,'a bridge')end
if h.night then k[#k+1]=b(false,'night')end
if h.town and h.town~=D.here(c)then k[#k+1]=b(false,'the town of ')..o.title(o.Cities()[h.town])end
if c.q then d=a.wrap(b(false,'Weather: ')..bf.ahead(c.sky,c.i)..'.',d,410,21,2)end
if d<570 then d=a.wrap(b(false,'Ahead: ')..(k[1]and table.concat(k,', ')or b(false,'an even road'))..'.',d,410,21,1)+4 end
d=606
for e=1,3 do
local l=8+(e-1)*156
a.card(l,d,152,96,function()D.go(e)end)a.bold(l+4,d+8,w((c.m=='plane'and dG or dX)[e]),144,20,true)a.text(l+4,d+38,c.m=='plane'and(c.wind[e]>0 and b(false,'tail wind ')..c.wind[e]or c.wind[e]<0 and b(false,'head wind ')..-c.wind[e]or b(false,'calm'))or y(1,F(D.minutes(c,e)))..b(false,' min'),144,16,true)
a.text(l+4,d+66,b(false,'risk ')..D.risk(c,e)..'%',144,17,true)end
d=d+104
local z=c.q and 152 or 228
a.btn(8,d,z,56,b(false,'Stop'),D.halt)if cM then a.btn(c.q and 164 or 244,d,z,56,b(false,'Coal'),function()G.tx(function()c.st=c.st+26;c.z=c.z+4*(c.q or 1);if c.st>100 then c.st=70;a6(c,10);c.load=y(0,c.load-6);c.msg=b(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif c.m~='plane'then a.btn(c.q and 164 or 244,d,z,56,D.here(c)and b(false,'Petrol · $2')or b(false,'Petrol'),D.fill)end
if c.q then a.btn(320,d,152,56,b(false,'Drive on'),D.onward)end
a.Rules.mark('run',440,566)end
end,
[42]=function(ai,a,r)
return function(J)local e=ai.kind(J)if e=='cut'then return({'cut','dx','cut','scale'})[r(4)]elseif e=='dx'then return r(2)==1 and'dx'or'scale'elseif e=='scale'and J.roleId==55 then return r(2)==1 and'dx'or'scale'end
if e=='motor'or e=='wheel'then if a.year<1912 then return'load'end;return r(3)==1 and(e=='motor'and'wheel'or'motor')or e end
if e=='wire'and a.year<1890 then return'pipes'end
if ai.more and ai.more[e]then return ai.more[e](J)end
return e
end
end,
[43]=function(al,ai,V,af,b,w,a,r,y,L,u,F)
return function(aw,eY)local c,f,J=ai.cur,a.person,af.current
c.stars,c.text=aw,eY
a.Odds.xp(2+aw*3)if c.gig then c.gain=a.Gigs.done(c,aw);return end
local ba=a.Runs and a.Runs.cur
if ba and ba.at and ba.todo then ba.todo,ba.stars=nil,aw end
if#ai.log<4 and(aw==3 and r(2)==1 or aw==0 and r(3)==1)then ai.log[#ai.log+1]={k=c.k,s=aw,d=u()+15+r(40)}end
local h=''ai.n=ai.n+1;if aw==3 then ai.three=ai.three+1 end
if J then
local aC=aw>0 and y(1,F(J.weeklyPay*({0.04,0.09,0.16})[aw]))or 0
if aC>0 then f.cash=f.cash+aC;h=b(false,'Extra pay ')..a.dollars(aC)..'. 'end
local aK=({1,1,2,4})[aw+1];V.gainCraft(f,J.craftId or 3,aK);h=h..V.craftName(J.craftId or 3)..' +'..aK..'. 'if aw==0 then f.stress=L(100,(f.stress or 0)+8);h=h..b(false,'Stress +8. ')end
if aw==3 then
f.mood=L(100,(f.mood or 60)+8)if a.Politics then a.Politics.addFame(J.cid,2)end
h=h..b(false,'People talk of you. ')if ai.three%5==0 then f.hasRec=true;h=h..b(false,'The boss wrote you a reference. ')end
end
end
c.gain=h
a.log(b(false,'Work'),w(al[c.k].name)..': '..({b(false,'a failure'),b(false,'it will do'),b(false,'well done'),b(false,'brilliant')})[aw+1]..'.')end
end,
[44]=function(bN,bO,aR,r,K,b6)
return function(c,a8)c.w,c.h=a8==1 and 4 or 5,a8==3 and 5 or 4
local z,N=c.w,c.h
local ac
for X=1,60 do
local ar,bk,ah=1,{[1]=true},{1}
while ar~=z*N do
local E={}for t=1,4 do local l,d=(ar-1)%z+bN[t],K((ar-1)/z)+bO[t];if l>=0 and l<z and d>=0 and d<N and not bk[1+l+d*z]then E[#E+1]=1+l+d*z end end
if#E==0 then break end
ar=E[r(#E)];bk[ar]=true;ah[#ah+1]=ar
end
if ar==z*N and(not ac or aR(#ah-(z+N+1))<aR(#ac-(z+N+1)))then ac=ah end
end
ac=ac or(function()local i={};for l=1,z do i[l]=l end;for d=2,N do i[#i+1]=d*z end;return i end)()local j={}for H=1,z*N do j[H]=({5,3,3,7,5})[r(5)]end
local function bW(k,C)local B=C-k;return B==1 and 2 or B==-1 and 4 or B==z and 3 or 1 end
for e,H in ipairs(ac)do
local k=e==1 and 4 or bW(H,ac[e-1]);local C=e==#ac and 2 or bW(H,ac[e+1])
j[H]=(1<<(k-1))|(1<<(C-1))end
local an=0
for H=1,z*N do local p=r(4)-1;local eZ=j[H];j[H]=b6(eZ,p)end
for X,H in ipairs(ac)do for p=0,3 do local k=j[H];local e=X;local eB=e==1 and 4 or bW(H,ac[e-1]);local eC=e==#ac and 2 or bW(H,ac[e+1]);if b6(k,p)==(1<<(eB-1))|(1<<(eC-1))then an=an+p;break end end end
c.m,c.need,c.n=j,an,0
end
end,
[45]=function(al,b,a,aE,as,K,L,b6)
return function(c,d)local db=al.pipes.lit(c)local h=K(L(420/c.w,440/c.h));local cR=K(240-h*c.w/2)a.text(16,d,b(false,'Turns: ')..c.n..b(false,' · a master needs ')..c.need,448,18);d=d+32
a.ink(cR-16,d+h/2-5,16,11);a.ink(cR+h*c.w,d+h*(c.h-0.5)-5,16,11)for H=1,c.w*c.h do
local l,ca=cR+(H-1)%c.w*h,d+K((H-1)/c.w)*h
a.box(l,ca,h,h)local br,bs,q=l+h/2,ca+h/2,7
for t=1,4 do if c.m[H]&(1<<(t-1))~=0 then
local co,aZ=t==4 and l or t==2 and br or br-q,t==1 and ca or t==3 and bs or bs-q
local cn,cm=t%2==0 and h/2 or q*2,t%2==1 and h/2 or q*2
a.ink(co,aZ,cn,cm);if not db[H]then if t%2==0 then a.cut(co,aZ+3,cn,cm-6)else a.cut(co+3,aZ,cn-6,cm)end end
end end
if db[H]then a.ink(br-10,bs-10,20,20)else a.ink(br-10,bs-10,20,20);a.cut(br-7,bs-7,14,14)end
a.hit(l,ca,h,h,aE(function()c.m[H]=b6(c.m[H],1);c.n=c.n+1
local X,U=al.pipes.lit(c)if U then as(c.n<=c.need+3 and 3 or c.n<=c.need*2+4 and 2 or 1,b(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
end,
[46]=function(af,b,dT,w,d0,a,aE,r,as,K,y)
return function(c,d)local J=af.current;local q=d0[dT[J and J.craftId or 3]or 3]a.bold(16,d,b(false,'Wanted ')..c.size..b(false,' mm, now ')..c.size+c.over,448,22)
a.text(16,d+30,b(false,'Passes left: ')..c.max-c.n,448,18);d=d+66
local E,z=a.oy,40+c.over*1.7
a.ink(20,d+20,34,170);a.cut(26,d+30,8,150);a.ink(54,d+78,14,54)a.box(68,d+105-z,300,z*2);a.box(69,d+106-z,298,z*2-2)for e=0,7 do a.line(80+e*36,d+105-z,72+e*36,d+105+z)end
for e=0,18 do a.ink(68+e*16,d+64,9,2);a.ink(68+e*16,d+145,9,2)end
a.g:polyline({368,d+105-K(z)+E,386,d+85-K(z)+E,440,d+85-K(z)+E,440,d+105-K(z)+E,368,d+105-K(z)+E})a.text(372,d+52,b(false,'to'),60,16)d=d+226
if c.msg then a.text(16,d,c.msg,448,19,true)end
d=d+34
local cK=({3,2,1})[c.a]local a5={{9,3+cK},{4,cK-1>0 and cK-1 or 1},{1,0}}for e=1,3 do
local l=8+(e-1)*156
a.btn(l,d,152,92,'',aE(function()local k,C=a5[e][1],a5[e][2];local c4=y(1,k-C+r(C*2+1)-1)c.over=c.over-c4;c.n=c.n+1;c.msg=b(false,'Taken off ')..c4..b(false,' mm')
if c.over<0 then
if c.over==-1 then as(1,b(false,'A millimetre too thin. They took the part, but made a face.'))else as(0,b(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif c.over==0 then as(3,b(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif c.n>=c.max then as(c.over<=2 and 2 or c.over<=6 and 1 or 0,b(false,'The tool is blunt. Millimetres over: ')..c.over..'.')end
end))a.text(l+4,d+12,w(q[e]),144,16,true);a.bold(l+4,d+50,a5[e][2]==0 and'1'or y(1,a5[e][1]-a5[e][2])..'-'..a5[e][1]+a5[e][2],144,22,true)end
a.btn(8,d+106,464,58,b(false,'Hand it in as it is'),aE(function()as(c.over<=1 and 3 or c.over<=3 and 2 or c.over<=8 and 1 or 0,b(false,'Handed in. Millimetres over: ')..c.over..'.')end))
end
end,
[47]=function(b,ej,as,ex)
return function(c,eS,p)local i=c.q[c.i];local an=i[2]-i[1]if eS~=an then c.bad=c.bad+1;c.note=b(false,'Last buyer: wrong, it should be ')..ex(an)..'.'else c.more=c.more+p-ej(an);c.note=b(false,'The last buyer is content.')end
c.put={};c.i=c.i+1
if c.i>3 then c.i=3;as(c.bad==0 and(c.more<=1 and 3 or 2)or c.bad==1 and 1 or 0,c.bad==0 and b(false,'The queue melted away. Even the lapdog bowed.')or b(false,'You counted it together, aloud, with the whole shop.'))end
end
end,
[48]=function(af,b,dP,ch,w,a,aE,as,K)
return function(c,d)local J=af.current;local v=not c.gig and J and J.craftId==23 and ch or dP
if not c.go then
d=a.wrap(v==ch and b(false,'The film tore. Join the pieces like this:')or b(false,'The waiter said it in one breath:'),d,444,26)+12
for e,H in ipairs(c.s)do a.bold(60,d+(e-1)*46,e..'. '..w(v[H]),380,26)end
a.btn(8,600,464,70,b(false,'Got it'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',aE(function()c.go=1 end));return
end
a.text(16,d,b(false,'What was number ')..#c.put+1 ..'?',448,21);d=d+36
for e=1,#c.s do a.box(8+(e-1)*77,d,72,40);if c.put[e]then a.text(10+(e-1)*77,d+12,w(v[c.put[e]]),68,14,true)end end
d=d+60
for H=1,9 do a.btn(8+(H-1)%3*156,d+K((H-1)/3)*92,152,84,w(v[H]),aE(function()c.put[#c.put+1]=H
if#c.put==#c.s then
local U=0;for e=1,#c.s do if c.s[e]==c.put[e]then U=U+1 end end
local a7=#c.s-U
as(a7==0 and 3 or a7<=2 and 1 or 0,a7==0 and b(false,'Word for word. Somebody at the third table wept with pleasure.')or v==ch and b(false,'The wedding came before they met. The hall decided it was art.')or b(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
end,
[49]=function(r,dx)
return function(c,a8)for X=1,400 do
c.s={}for e=1,4 do local q=r(a8==1 and 2 or 3);local k=r(4);local C=k%4+1;if q==2 and r(2)==1 then k=e end;c.s[e]={q,k,C}end
c.n=r(2)==1 and 1 or a8==1 and 3 or r(3)local a2,dy=0,0
for m=1,4 do if dx(c,m)==c.n then a2=a2+1;dy=m end end
if a2==1 then c.who=dy;break end
end
if not c.who then c.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};c.n=2;c.who=1;for m=1,4 do if dx(c,m)==2 then c.who=m end end end
c.lives=2;c.loot=r(4)end
end,
[50]=function(b,dN,w,a,cj,aE,as)
return function(c,d)d=a.wrap(b(false,'Missing: ')..w(dN[c.loot])..b(false,'. Told the truth: ')..c.n..b(false,' of 4.'),d,444,26,3)+14
for e=1,4 do
local h=c.s[e]a.card(8,d,464,92,aE(function()if e==c.who then as(c.lives==2 and 3 or 2,b(false,'It all fits. The guilty one sighed and asked where you had been before.'))
else c.lives=c.lives-1;if c.lives==0 then as(0,b(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else a.err=b(false,'It does not fit. One answer is left.')end end
end))a.bold(20,d+12,w(cj[e]),430,20)local k,C=w(cj[h[2]]),w(cj[h[3]])a.text(20,d+48,h[1]==1 and b(false,'"Guilty: ')..a.lower(k)..b(false,'"')or h[1]==2 and(h[2]==e and b(false,'"It was not me"')or b(false,'"Certainly not: ')..a.lower(k)..b(false,'"'))or b(false,'"Either ')..a.lower(k)..b(false,' or ')..a.lower(C)..b(false,'"'),440,19)
d=d+100
end
a.text(16,d+4,b(false,'Tap the guilty one.'),448,18,true)end
end,
[51]=function(bN,bO,a,r,K)
return function(c,a8)local z,N=5,a8==1 and 4 or 5
local ac
for e=1,80 do
if e%10==0 then a.pause(3)end
local ar=r(z*N);local bk,ah={[ar]=true},{ar}
while true do
local E,ct={},9
for t=1,4 do
local l,d=(ar-1)%z+bN[t],K((ar-1)/z)+bO[t];local J=1+l+d*z
if l>=0 and l<z and d>=0 and d<N and not bk[J]then
local p=0;for B=1,4 do local k,C=l+bN[B],d+bO[B];if k>=0 and k<z and C>=0 and C<N and not bk[1+k+C*z]then p=p+1 end end
if p<ct then ct,E=p,{J}elseif p==ct then E[#E+1]=J end
end
end
if#E==0 then break end
ar=E[r(#E)];bk[ar]=true;ah[#ah+1]=ar
end
if#ah>=z*N-5 and#ah<=z*N-1 and(not ac or#ah<#ac)then ac=ah elseif not ac and#ah==z*N then c.full=ah end
end
ac=ac or c.full or{1,2,3,4,5,10,9,8,7,6};c.full=nil
c.w,c.h,c.p,c.all,c.back=z,N,{ac[1]},#ac,0
c.free={};for H=1,z*N do c.free[H]=0 end;for X,H in ipairs(ac)do c.free[H]=1 end
c.best=ac
end
end,
[52]=function(b,a,aR,as,K)
return function(c,H,eR,ei)local cA=c.p[#c.p]if#c.p>1 and(H==c.p[#c.p-1]or H==cA)then c.p[#c.p]=nil;c.back=c.back+1;return end
if eR[H]then return end
local ed,ee=aR((H-1)%c.w-(cA-1)%c.w),aR(K((H-1)/c.w)-K((cA-1)/c.w))
if ed+ee~=1 then a.err=b(false,'Only to the next square.');return end
c.p[#c.p+1]=H
if#c.p==c.all then as(c.back<=1 and 3 or c.back<=8 and 2 or 1,ei and b(false,'The field lies as if combed. The rooks came to check and approved.')or b(false,'The block is done, and no dog was met twice.'))end
end
end,
[53]=function(al,ai,af,b,aG,w,a,o,aE,d5,as)
return function()local c=ai.cur
if not c then a.screen=o.S(a.hero)and'place'or'map';return end
local m=al[c.k]a.header(w(m.name),c.gig and a.Gigs.title(c)or af.current and af.current.posTitle or nil)if c.stars then
a.Pen.seal(c.stars,c.quit and b(false,'You stepped back')or nil)local d=a.wrap(c.text,330,444,28,5)+12
a.wrap(c.gain,d,444,24,4)a.btn(8,560,464,70,b(false,'Go on'),function()local c8=c.gig;ai.cur=nil;if c8 then a.Gigs.leave(c8)elseif a.Runs and a.Runs.cur and a.Runs.cur.at then a.screen='run'elseif ai.back=='week'then ai.back=nil;aG.close()else a.screen='jobs'end end)
return
end
if not c.seenHow then
a.Rules.page(c.k,78)a.btn(8,548,464,70,c.was and b(false,'Go on playing')or b(false,'Begin'),aE(function()c.seenHow,c.was=1,1 end))if c.gig and not c.gig.dark and not c.gig.hard and not c.was then a.btn(8,624,464,54,b(false,'Do it like everybody, no game'),aE(function()as(1,b(false,'Done without shine, but done. Your back confirms it.'))end))end
return
end
if c.book then return d5(c)end
m.draw(c,72)if ai.cur==c and not c.stars then a.Rules.mark(c.k,(m.at or{438,64})[1],(m.at or{438,64})[2],aE(function()c.seenHow=nil end))end
end
end,
[54]=function(aM,V,b,aG,ax,w,I,a,o,r,bh,cE)
return function(ae,x)local h,q=w(ae),o.Cities()[x.cid]if h:find('{o}',1,true)then
local E
for X,i in ipairs(ax.townPeople(x.cid))do if i.name~=x.name and(not E or r(2)==1)then E=i end end
I.other=E and E.name
h=h:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(k,C)return'{o} '..(E and E.fem and C or k)end):gsub('{o}',(E and bh(E.name)or b(false,'A neighbour')))
end
if h:find('{w}',1,true)then local E=cE(q);h=h:gsub('{w}',E and o.title(E)or b(false,'Faraway'))end
h=h:gsub('{h}',bh(a.person.name)):gsub('{m}',(aM.mayor(q):gsub('%%',''))):gsub('{r}',V.craftName(x.craftId)):gsub('{p}',q.items and q.items[1]and o.product(q,1)or'')
return aG.say({h,h},{f=x.fem,c=x.cid})end
end,
[55]=function(ce,I,cl,r)
return function(eF,x,eX)local l,a0,ck=cl(x),{},{}for X,i in ipairs(eF)do
local ae=type(i[1])=='table'and i[1]or i
local c=ae~=i and i[2]if not(c and not ce[c](l))and not(ae~=i and i[3]and i[3]~=eX)then
local z=ae[1]or ae[2]local N=#z*131+(z:byte(8)or 0)*7+(z:byte(-9)or 0)+(z:byte(14)or 0)local b1=false
for X,h in ipairs(I.seen)do if h==N then b1=true;break end end
ck[#ck+1]={ae,N}if not b1 then a0[#a0+1]={ae,N};if c or(ae~=i and i[3])then a0[#a0+1]=a0[#a0]end end
end
end
local S=#a0>0 and a0 or ck
if#S==0 then return''end
local m=S[r(#S)]I.seen[#I.seen+1]=m[2]if#I.seen>60 then table.remove(I.seen,1)end
return I.fill(m[1],x)end
end,
[56]=function(aM,ce,aD,b,I,a,o,cl,cE,u,ao,F)
return function(x)local f,l,q=a.person,cl(x),o.Cities()[x.cid]
local S={}local function ay(bE,bv)S[#S+1]={bE,bv}end
if(f.illness or 0)>0 then ay('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(f.stress or 0)>60 then ay('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if f.energy<30 then ay('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not l.job then ay('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if l.m>=9 and a.Items and not a.Items.hasItem(17)and l.heat<12 then ay('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if f.housing=='none'then ay('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if f.cash>600 and not ce.boss(l)then ay('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if l.job and(f.tenure or 0)>=0 and not f.hasRec then ay('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local m=a.Goods.tip(x.cid);if m then ay(m,m)end end
local z=cE(q)if z then
local aC=F((aM.meanWeeklyWage(z)or 20)*(aM.econState(z).mult or 1))ay('«В городе '..z.ru..' платят около $'..aC..' в неделю. '..(z.now>0 and'Делают там: '..a.lower(o.product(z,1))..'».'or'Заводов нет, зато тихо».'),'"In '..z.en..' they pay about $'..aC..' a week."')
if ao(x.slot,u(),2)==1 then aD.record(z.id,'jobs',b(false,'about $')..aC..b(false,' a week'),x.name,false)end
end
local i=S[(u()+x.slot+#I.seen)%#S+1]I.seen[#I.seen+1]=-u()if#I.seen>60 then table.remove(I.seen,1)end
return b(i[1],i[2])end
end,
[57]=function(bM,dI,aD,b,dJ,dK,dL,dS,dV,d_,ax,I,a,r,bg,bh,aH,a6,y,u,a9,ao,F)
return function(x,aJ)
local f=a.person
if f.energy<4 then a.err=b(false,'You are too tired to talk.');return false end
if not a.Week.spend(30)then return false end
f.energy=y(0,f.energy-3)local bJ,aI=x.tr,I.moodOf(x)local ag=dL[aJ][bJ]
local e=aH(x)if I.last[e]==aJ and ag>0 then ag=ag-1 end
I.last[e]=aJ
if aJ=='complain'and aI==4 then ag=3 elseif aI==4 and ag>1 then ag=ag-1 elseif aI==1 and ag==1 then ag=2 end
local aY=({[0]=-2,4,7,10})[ag]I.said=nil
if aJ=='joke'then
local U=r(100)<=30+(f.stats[5]or 5)*4+ag*9+(a.Goods and a.Goods.bonus('joke')or 0)I.said=a9(dI,x)I.line=a9(U and dJ or dV,x)aY=U and 6+ag*2 or(aI==4 or ag==1)and-2 or 1
bg(f,U and 7 or-2,U and-6 or 2)elseif aJ=='life'then
local p=I.known[e]or 0
if p<5 and x.trust>=d_[p+1]and(ag>0 or x.trust>=25)then
local ds=dK[p+1]I.known[e]=p+1
I.line=I.fill(ds[(ao(x.cid*7+x.slot,40+p,#ds))],x)aY=9
elseif p>=5 then I.line=b(false,'You know this life almost by heart. It is still pleasant to listen.');aY=4
else I.line=a9(bM.life,x);aY=p==0 and 1 or 2 end
bg(f,3,-3)elseif aJ=='advice'then I.line=I.advice(x);bg(f,2,-2)elseif ag==0 then I.line=a9(bM[aJ],x);bg(f,-1,1)else
local dg=aJ=='gossip'and a.Events and a.Events.news
if dg and r(4)==1 then I.line=b(false,'"Heard? ')..dg..b(false,'"')else I.line=a9(dS[aJ],x,bJ)end
if aJ=='complain'then bg(f,2,-9)else bg(f,4,-3)end
end
if aY<0 then a6(x,-aY)else
local X,bw=ax.bond(x,F(aY*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not bw then a.err=b(false,'You have already grown closer today: the rest is just a pleasant talk.')end
end
if aJ=='gossip'and ag>0 and I.other and r(8)==1 then
for X,c in ipairs(aD.contacts)do if c.name==I.other and c.cid==x.cid then c.trust=y(0,(c.trust or 14)-3);I.said=b(false,'Word reached the person you discussed: ')..bh(c.name)..b(false,' -3 trust.')end end
end
I.other=nil
if r(5)<=2 and I.askDay[e]~=u()then I.askDay[e]=u();I.question(x)end
return aY
end
end,
[58]=function(cb,G,aD,b,aG,I,a,O)
return function(x,e)local i=cb[I.ask or 0];local k=i and i[2][e]
if not k then return false end
local f,ak=a.person,k[4]if ak and(ak.cash or 0)<0 and f.cash<-ak.cash then a.err=b(false,'Not enough money.');return false end
return G.tx(function()local p,bJ=k[2],tostring(x.tr)if k[5]and k[5]:find(bJ,1,true)then p=p+3 end
if k[6]and k[6]:find(bJ,1,true)then p=p-4 end
local c=aD.addContact(x.name,x.role,x.cid,0)c.trust=O((c.trust or 14)+p,0,100)local eU=ak and aG.fx(f,ak,{n=x.name,f=x.fem,c=x.cid})or''I.said=nil
I.line=I.fill(k[3],x)..' '..b(false,'Trust ')..(p>0 and'+'or'')..p..'. '..eU
I.ask=nil
return true
end)end
end,
[59]=function(V,b,ax,I,a,y,u)
return function(x)local f=a.person
if f.energy<10 then a.err=b(false,'You need at least 10 energy.');return end
if f.learnDay==a.elapsed then a.err=b(false,'Enough lessons for today.');return end
if not a.Week.spend(60)then return end
f.learnDay=a.elapsed;f.energy=y(0,f.energy-7)local b_=V.gainCraft(f,x.craftId,x.trust>=55 and 3 or 2)local J=a.Jobs and a.Jobs.current
if J and J.craftId==x.craftId then J.weeklyPay=a.Jobs.effectivePay(f,J.basePay,x.craftId)end
ax.bond(x,5)I.said=nil
I.line=V.craftName(x.craftId)..': '..(b_ or V.craftLevel(f,x.craftId))..'/100. '..({b(false,'"Remember it with your hands, not your head."'),b(false,'"Again. And again. Now it is almost not a shame."'),b(false,'"Who taught you that? Oh, I did, yesterday."'),b(false,'"Spoiled it? Good. It is educational damage."')})[u()%4+1]
end
end,
[60]=function(aD,b,ax,I,a,o,O,u)
return function(x)local f=a.person
if f.cash<4 then a.err=b(false,'You need $4.');return end
if not a.Week.spend(60)then return end
f.cash=f.cash-4;f.satiety=O((f.satiety or 50)+32,0,100);f.mood=O((f.mood or 60)+7,0,100)local X,bw=ax.bond(x,13)
local dq=a.Items and a.Items.weeklyRoomRent(o.Cities()[x.cid])if dq then aD.record(x.cid,'rent','$'..dq..b(false,'/wk'),x.name,false)end
I.said=nil
I.line=not bw and b(false,'Another lunch. Nice, but friendship does not grow twice a day.')
or({b(false,'You ate the soup in silence and argued about the compote.'),b(false,'You shared lunch and talked about how the town lives.'),b(false,'The cutlets were of different sizes. You got the bigger one.'),b(false,'"You pay? Then a pie as well."')})[u()%3+1]
end
end,
[61]=function(G,b,ax,I,a,u)
return function(x)local f=a.person
if u()-(ax.helpedDay[x.name]or-99)<14 then a.err=b(false,'This friend helped you recently. Wait a couple of weeks.');return end
G.tx(function()ax.helpedDay[x.name]=u();f.hasRec=true
if f.cash<15 then f.cash=f.cash+12 end
a.log(b(false,'Friends'),x.name..b(false,' gave a recommendation.'))I.said=nil;I.line=b(false,'"Anything for a friend. I will put in a word for you." You have a recommendation.')
end)end
end,
[62]=function(G,aD,b,I,a,O,K,aH,L,u,F)
return function(x,T)local al,f=a.Goods,a.person
local e=aH(x)if u()-(I.gift[e]or-99)<7 then a.err=b(false,'One present a week, or it looks like a bribe.');return false end
local ag,cI=al.liking(T,x.tr)
return G.tx(function()if not al.take(T)then return false end
I.gift[e]=u()local p=ag==0 and-2 or L(18,F((5+cI^0.5*2)*(ag==2 and 1.4 or 0.8)))local c=aD.addContact(x.name,x.role,x.cid,0)c.trust=O((c.trust or 14)+p,0,100)I.list,I.said=nil,nil
I.line=I.fill(ag==2 and{false,'"For me? How did you know!" The present goes to the best place, facing the guests.'}or ag==1 and{false,'"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
or{false,'"Oh... thank you." The present goes into a cupboard where others like it live.'},x)..' '..b(false,'Trust ')..(p>0 and'+'or'')..p..'.'if a.Family and a.Family.p and a.Family.p.n==x.name and p>0 then a.Family.p.love=O(a.Family.p.love+K(p/2),0,100)end
return true
end)end
end,
[63]=function(cb,b,dQ,ax,w,d1,I,a,O,K,en,aH,bA,ew,y,L)
return function()local x,f=ax.selectedNpc,a.person
if not x or not f then a.screen='place';return end
x.trust=ax.findTrust(x.cid,x.name);x.tr=x.tr or 1
local aI=I.moodOf(x)a.header(x.name,x.age..b(false,' y · ')..x.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,x,aI==1 and 1 or aI==4 and 2 or nil)a.bold(134,72,ax.friendTier(x.trust),220,20);a.text(360,75,x.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,K(328*O(x.trust,0,100)/100),8)a.text(134,120,x.trait,332,18);a.text(134,145,b(false,'Today ')..w(dQ[aI]),332,17)
a.text(134,170,x.place..b(false,' · known of their life: ')..(I.known[aH(x)]or 0)..'/5',332,16)local d=210
if I.said then d=a.wrap(I.said,d,448,22,3)+4 end
if I.line then d=a.wrap(I.line,d,448,25,I.said and 4 or 6)+4 end
if I.ask then
d=a.wrap(I.askText,y(d+4,300),448,26,5)+10
for e,k in ipairs(cb[I.ask][2])do a.btn(8,d,464,58,w(k[1]),function()I.answer(x,e)end);d=d+64 end
a.bottom(function()I.ask=nil end);return
end
if I.list then
local S=a.Goods.gifts()
a.bold(16,366,b(false,'What to give?'),448,20)if#S==0 then a.wrap(b(false,'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'),396,448,25)end
for e=1,L(8,#S)do local t=a.Items.def(S[e]);a.btn(8+(e-1)%2*236,396+K((e-1)/2)*58,228,52,b(t[2],t[3]),function()I.give(x,S[e])end)end
a.bottom(function()I.list=nil end);return
end
d=366
a.text(16,d-2,b(false,'Talk, half an hour:'),448,16)
for e,i in ipairs(d1)do a.btn(8+(e-1)%2*236,d+19+K((e-1)/2)*49,228,44,w(i[2]),function()I.say(x,i[1])end)end
d=d+219
local aO={{b(false,'Learn the trade'),bA},{b(false,'Lunch · $4, 1 h'),ew}}if a.Goods then aO[#aO+1]={b(false,'Give a present...'),function()I.list=true end}end
if x.trust>=55 then aO[#aO+1]={b(false,'Ask for help'),en}end
local bd=a.Family
if bd and bd.p and bd.p.n==x.name then aO[#aO+1]={b(false,'Family'),a.go('family')}elseif bd and bd.canCourt(x)then aO[#aO+1]={b(false,'Date · 2 h, $4'),function()bd.court(x)end}end
local z=#aO>4 and 152 or 228
local cG=#aO>4 and 3 or 2
for e,k in ipairs(aO)do a.btn(8+(e-1)%cG*(z+4+(cG==2 and 4 or 0)),d+K((e-1)/cG)*49,z,44,k[1],function()k[2](x)end)end
a.bottom(function()a.open('place',3)end)end
end,
[64]=function(al,a,o,dc,y,cI,ao,F)
return function(q,t)local m=al[t[1]]if not m or not q then return cI(q,t)end
local j=1
if m.here then j=q.id and q.id%10==m.here and 0.8 or 1.45
else
j=dc(q,m)and 0.65 or 1+(ao((q.id or 1)*53+t[1],8,31)-16)/100
if q.class==1 and not dc(q,m)then j=j*1.12 end
if m.south then j=j*(o.Z(q.cells[1])==3 and 0.6 or o.Z(q.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then j=j*a.Events.priceMult(q,t[1])end
return y(1,F(t[6]*j))end
end,
[65]=function(G,aF,_,am,b,bn,a,o)
return function(g,T)local f,t,q=a.person,aF[T],o.Cities()[g]
if not f or not t or not q or q.ghost or not am.hasItem(T)then return false end
local aa=bn.swapActiveTown(g)local aC=_.payout(q,T)if(aa.cash or 0)<aC then return false,b(false,'Shop out of cash')end
return G.tx(function()if T==1 then f.rations=f.rations-1 elseif T==2 then f.meds=f.meds-1 elseif T==7 then f.tent=false
else _.take(T)end
f.cash=f.cash+aC;aa.cash=aa.cash-aC;aa.stock[T]=(aa.stock[T]or 0)+1;aa.dirty=true
return true
end)end
end,
[66]=function(G,aF,aM,al,_,am,aD,b,aG,w,a,o,O,r,L,F)
return function(T)local f,m,t=a.person,al[T],aF[T]if not m or m.k~='now'or(am.bag[T]or 0)<=0 then return false end
if m.fx.satiety and f.satiety>=96 and not m.fx.mood then a.err=b(false,'You are full.');return false end
return G.tx(function()
_.take(T)local q=''if m.lottery then
local M=r(1000)local cQ=M<=2 and 250 or M<=12 and 40 or M<=50 and 10 or M<=143 and 3 or 0
q=cQ>0 and aG.fx(f,{cash=cQ,mood=cQ>=10 and 12 or 5},{})..b(false,' The number matched!')or aG.fx(f,{mood=-1},{})..' '..({b(false,'No luck. But the paper is good.'),b(false,'One digit short. As for everybody.'),b(false,'The ticket next to yours won.')})[r(3)]
else
q=aG.fx(f,m.fx,{})if m.risk and r(100)<=m.risk[1]then q=q..' '..aG.fx(f,m.risk[2],{})..' '..w(m.risk[3])end
if m.kids and a.Family then local p=0;for X,e in ipairs(a.Family.atHome())do e.bond=O(e.bond+m.kids,0,100);p=p+1 end;if p>0 then q=q..b(false,' The children are delighted.')end end
if m.guide then
local S,l,d={},o.xy(a.hero)for H,c in ipairs(o.Cities())do if not c.ghost and c.cells[1]and c.cells[1]~=a.hero and not aD.visited[H]then local k,C=o.xy(c.cells[1]);S[#S+1]={math.abs(k-l)+math.abs(C-d),H}end end
table.sort(S,function(k,C)return k[1]==C[1]and k[2]<C[2]or k[1]<C[1]end)
for e=1,L(2,#S)do
local c=o.Cities()[S[e][2]]aD.record(S[e][2],'jobs',b(false,'about $')..F((aM.meanWeeklyWage(c)or 20)*(aM.econState(c).mult or 1))..b(false,' a week'),b(false,'guidebook'),false)aD.record(S[e][2],'rent','$'..am.weeklyRoomRent(c)..b(false,'/wk'),b(false,'guidebook'),false)
q=q..(e==1 and b(false,' Noted: ')or', ')..o.title(c)end
if#S>0 then q=q..'.'end
end
end
_.line=b(t[2],t[3])..'. '..q
a.err=_.line
return true
end)end
end,
[67]=function(aF,cT,cV,al,_,a,o,y,ey,ao,F)
return function(g)local S,q,b0={},o.Cities()[g],ey()if not q or q.ghost then return S end
for e=1,q.class+1 do
local T=cV-1+ao(g*41+e*17,b0+3,cT)for X=1,cT do local m,t=al[T],aF[T];if m.k=='keep'and m.n>=30 and not m.here and t[6]>=5 and a.year>=t[7]and not(t[10]and a.year>t[10]+25)then break end;T=T>=#aF and cV or T+1 end
local aH=g..':'..b0..':'..T
if not _.sold[aH]then _.sold[aH]=nil;local cr;for X,E in ipairs(S)do cr=cr or E.id==T end;if not cr then S[#S+1]={id=T,key=aH,pr=y(1,F(aF[T][6]*(0.3+ao(T+g,b0,20)/100))),dud=ao(T*3+g,b0+1,100)<=22}end end
end
return S
end
end,
[68]=function(G,aF,al,_,V,am,b,bn,a,K,y)
return function(g,ab)local f,t,m=a.person,aF[ab.id],al[ab.id]if f.cash<ab.pr then return false,b(false,'Not enough money')end
if(am.bag[ab.id]or 0)>0 then return false,b(false,'You already have one.')end
if not m.home and not am.canWear(ab.id)and(V.curWeight(f)+t[4]>V.maxWeight(f)or V.curVolume(f)+t[5]>V.maxVolume(f))then return false,b(false,'Does not fit in your bag.')end
return G.tx(function()f.cash=f.cash-ab.pr;_.sold[ab.key]=1
if m.home then local aa=bn.swapActiveTown(g);aa.locker[ab.id]=(aa.locker[ab.id]or 0)+(ab.dud and 0 or 1);aa.dirty=true
elseif not ab.dud then am.bag[ab.id]=1;_.w[ab.id]=y(4,K(m.n/2))end
a.err=ab.dud and b(false,'At home it fell into parts, some of them spare. The seller is gone.')or m.home and b(false,'Bought and put in storage (Housing).')or b(false,'Lucky: it will serve a while.')
return true
end)end
end,
[69]=function(aF,dE,al,_,V,am,b,bn,w,a,o,K)
return function()local g,q,f=o.S(a.hero),o.city(a.hero),a.person
if not g or not q then a.screen='place';return end
local aa=_.restock(bn.swapActiveTown(g))a.header(b(false,'Shops'),b(false,'Bag ')..V.curWeight(f)..'/'..V.maxWeight(f)..b(false,' kg, ')..V.curVolume(f)..'/'..V.maxVolume(f)..b(false,' L · till $')..(aa.cash or 0))
local aZ={{},{},{},{},{},{},{},{}}for X,t in ipairs(aF)do
if a.year>=t[7]and((aa.stock[t[1]]or 0)>0 or am.hasItem(t[1]))then local S=aZ[_.dep(t[1])];S[#S+1]=t end
end
local eL=_.used(g)aZ[8]=eL
_.d=_.d or 1
for e=1,8 do
local l,d=8+(e-1)%4*117,68+K((e-1)/4)*45
a.btn(l,d,113,41,w(dE[e])..' '..#aZ[e],function()_.d=e;a.page=1 end)if e==_.d then a.ink(l+5,d+35,103,4)end
end
local au=aZ[_.d]if#au==0 then
a.wrap(q.ghost and b(false,'Empty shelves: nothing gets delivered here.')or b(false,'Nothing here this month. New goods come on the first, and another town has other shelves.'),190,444,26)
end
local k,C=a.pager(634,#au,5)for e=k,C do
local d=162+(e-k)*93
a.card(8,d,464,88)if _.d==8 then
local ab=au[e];local t=aF[ab.id]a.bold(16,d+5,b(t[2],t[3]),300,19);a.text(318,d+7,b(false,'new $')..am.localPrice(q,t),146,16,true)a.text(16,d+28,am.note(ab.id),446,16)
a.text(16,d+58,b(false,'used, no promises'),320,16)a.btn(344,d+46,126,40,b(false,'Buy $')..ab.pr,function()local U,j=_.buyUsed(g,ab);if not U then a.err=j end end)else
local t=au[e];local T=t[1]local cH,b3,bX,m=am.localPrice(q,t),aa.stock[T]or 0,am.hasItem(T),al[T]
local eT=m and(cH<=t[6]*0.8 and b(false,' · cheap')or cH>=t[6]*1.25 and b(false,' · dear'))or''a.bold(16,d+5,b(t[2],t[3]),270,19)a.text(288,d+7,t[4]..b(false,' kg · ')..t[5]..b(false,' L')..eT,178,16,true)a.text(16,d+28,am.note(T),446,16)
local bB=bX and m and m.n and _.w[T]a.text(16,d+58,(b3>0 and b3..b(false,' left')or'')..(bB and b(false,' wk ')..bB or bX and(am.worn(T)and b(false,' worn')or b(false,' owned'))or''),120,16)local dh=m and m.k=='now'if bX and dh then a.btn(138,d+46,100,40,b(false,'Use'),function()_.use(T)end)
elseif b3>0 and not t[9]and not dh then
a.btn(138,d+46,100,40,b(false,'Store it'),function()local U,aP=am.buy(g,T,true);a.err=U and b(false,'Bought and put in storage (Housing).')or aP
end)end
if bX and not t[9]then a.btn(241,d+46,114,40,b(false,'Sell $').._.payout(q,T),function()local U,aP=am.sell(g,T);a.err=not U and(aP or b(false,'Not bought here.'))or nil end)end
if b3>0 then a.btn(358,d+46,112,40,b(false,'Buy $')..cH,function()local U,aP=am.buy(g,T,false);if not U then a.err=aP end end)end
end
end
a.bottom(a.go('place'))end
end,
[70]=function(G,n,aX,V,b,a,bo,bU,r,cD,u,bF,bH)
return function()if n.reh==u()then a.err=b(false,'Enough for today: the neighbours are knocking.');return false end
if bH(14)then return false end
if not bo.spend(120)then return false end
return G.tx(function()local f=a.person
n.reh=u();f.energy=f.energy-14
V.gainCraft(f,aX,bF()<50 and 2 or 1)n.tie=bU(n.tie+5+r(4));cD(1)for X,j in ipairs(n.m)do if r(3)==1 then j.s=bU(j.s+1)end end
a.err=#n.m==0 and b(false,'You played for two hours. The cat stayed to the end.')or b(false,'Harmony ')..n.tie..'.'return true
end)end
end,
[71]=function(G,n,aX,V,b,w,cY,cZ,a,bo,O,r,u,F,bF,bH)
return function(e)if bH(18)then return false end
if n.wr and u()-n.wr<6 then a.err=b(false,'No words come. A new song in days: ').. 6-(u()-n.wr)..'.';return false end
if not bo.spend(180)then return false end
return G.tx(function()local f=a.person
f.energy=f.energy-18;n.wr=u()local q=w(cY[r(#cY)])..' '..w(cZ[r(#cZ)])local eN=math.abs((f.mood or 60)-55)/15+(f.stress or 0)/40
local i=O(F(1+bF()/16+(f.stats[4]+f.stats[6])/6+eN+r(4)-3),1,10)
if#n.songs>=8 then local z=1;for H,h in ipairs(n.songs)do if h.q<n.songs[z].q then z=H end end;table.remove(n.songs,z)end
n.songs[#n.songs+1]={t=q,k=e,q=i,h=0}V.gainCraft(f,aX,1)a.err='«'..q..'»: '..(i>=9 and b(false,'everyone fell silent, then asked to hear it again.')or i>=6 and b(false,'a good song.')or i>=4 and b(false,'it can be sung.')or b(false,'only mother will understand it.'))
a.log(b(false,'Music'),b(false,'A new song ')..'«'..q..'».')return true
end)end
end,
[72]=function(n,bP,w,a,ao)
return function(g)local aS,bC={},a.year*12+a.current()for e=1,3 do
local h=g*71+e*13
local W=ao(h,bC,2)==1
local p=w((W and{{false,'Olga'},{false,'Nina'},{false,'Rita'},{false,'Vera'}}or{{false,'Gleb'},{false,'Anton'},{false,'Mark'},{false,'Boris'}})[ao(h,bC+3,4)])..' '..w(({{false,'Strauss'},{false,'Grom'},{false,'Lind'},{false,'Volt'},{false,'Bach'},{false,'Sokolik'}})[ao(h,bC+4,6)])
local by;for X,j in ipairs(n.m)do if j.n==p then by=true end end
if not by then aS[#aS+1]={n=p,f=W,i=ao(h,bC+1,#bP),s=15+ao(h,bC+2,60),h=70,c=g}end
end
return aS
end
end,
[73]=function(G,n,a4,aN,b,v,a,o,r,K,cC,u,F,bH)
return function(e)local f,g=a.person,o.S(a.hero)if not g or o.Cities()[g].ghost then return false end
local N=aN[e]if#n.songs<2 then a.err=b(false,'You need at least two songs of your own.');return false end
if n.last[g]and u()-n.last[g]<3 then a.err=b(false,'The posters are still wet. Give the town a couple of days or go to another.');return false end
if(n.pop[g]or 0)<N[6]then a.err=b(false,'This hall wants a name people know: you need ')..N[6]..b(false,', you have ')..K(n.pop[g]or 0)..'.';return false end
if f.cash<N[3]then a.err=b(false,'The rent is ')..a.dollars(N[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b(false,'Too late: the public is asleep.');return false end
if bH(26)then return false end
return G.tx(function()
f.cash=f.cash-N[3]local i={};for H=1,5 do i[H]=r(#a4);for J=1,H-1 do if i[J]==i[H]then i[H]=i[H]%#a4+1 end end end
n.gig={c=g,k=e,i=1,q=i,p=0,n=v.crowd(g,e),hall=12+F(cC()),air=70}a.screen='gig';return true
end)end
end,
[74]=function(G,n,bM,aX,dF,aN,V,b,v,w,a,o,bo,c_,bU,O,r,K,y,cD,u,F,eP)
return function(k)local m,f=n.gig,a.person
if not m or m.done then return end
G.tx(function()if k==5 then if m.big then a.err=b(false,'The big song has been played tonight.');return false end;m.big=true end
local N,bp,bl=v.effect(k)if m.air+bp<0 then m.say=b(false,'No strength left: you lost it halfway and finished on your feet.')elseif bl then m.say=w(dF[k])elseif N>4 then m.say=b(false,'Polite applause.')else m.say=w(bM[k])end
N=N+r(5)-3
m.hall=O(m.hall+N,0,100);m.air=O(m.air+bp,0,100);m.prev=k;m.p=m.p+(bl and 3 or 0)m.i=m.i+1
if m.i>5 then
local N=aN[m.k]local a1=O(m.hall/100,0,1)local b1=n.last[m.c]and u()-n.last[m.c]<28
local el=F(m.n*N[4]/100*(m.k==1 and a1*1.6 or 1))
local bj=F(el/(1+#n.m*0.2))local aK=F(a1*(6+m.k*4)*(b1 and 0.3 or 1)*(1-(n.pop[m.c]or 0)/160)-(a1<0.3 and 4 or 0))f.cash=f.cash+bj;f.energy=y(3,f.energy-26);f.mood=O((f.mood or 60)+F(a1*16-4),0,100);f.stress=O((f.stress or 0)+F(6-a1*14),0,100)
c_(m.c,aK);if aK>0 then eP(m.c,aK)end
n.last[m.c]=u();n.n=n.n+1;n.best=y(n.best,m.n);cD(a1>0.5 and 6 or-4)V.gainCraft(f,aX,2);for X,h in ipairs(n.songs)do h.h=bU(h.h+F(h.q*a1*N[2]^0.3/2))end
if a.Politics and aK>2 then a.Politics.addFame(m.c,K(aK/3))end
m.done,m.got,m.up,m.gr=true,bj,aK,a1
n.tour[m.c]=u()local p=0;for c,t in pairs(n.tour)do if u()-t>70 then n.tour[c]=nil else p=p+1 end end
if p>=5 then
n.tour={};n.tours=(n.tours or 0)+1
local dm=20+v.fame()*4;f.cash=f.cash+dm;m.tour=dm
for c in pairs(n.pop)do c_(c,5)end
if a.Past then a.Past.add(b(false,'A tour: five towns in one go.'))end
end
a.log(b(false,'Concert'),o.title(o.Cities()[m.c])..', '..a.lower(w(N[1]))..b(false,': public ')..m.n..', +'..a.dollars(bj)..'.')
bo.spend(180)end
return true
end)end
end,
[75]=function(G,n,b,a,o,a2,cC,u,F)
return function()local h,f=a2(),a.person
if a.year<1900 then a.err=b(false,'Records are not invented yet. But songs are sung in the streets.');return false end
if#n.songs<4 then a.err=b(false,'A record needs four songs.');return false end
if n.rd and u()-n.rd<120 then a.err=b(false,'The last record is still warm. Days to the next: ').. 120-(u()-n.rd)..'.';return false end
if f.cash<60 then a.err=b(false,'The studio costs $60.');return false end
if o.city(a.hero).class<2 then a.err=b(false,'Only towns have a studio.');return false end
return G.tx(function()f.cash=f.cash-60;n.rd=u()local i=0;for X,l in ipairs(n.songs)do i=i+l.q end;i=i/#n.songs*0.5+cC()*0.5
n.recs[#n.recs+1]={t=h.t,q=F(i*10),w=40}
if#n.recs>4 then table.remove(n.recs,1)end
a.err=b(false,'The record ')..h.t..b(false,' is out. It pays every week while people remember it.')a.log(b(false,'Music'),a.err);return true
end)
end
end,
[76]=function(a)
return function(H)local s=a.Pen
return function(P,Q,e)
if H==1 then s.limb(P(4),Q(70),0.8*e,P(30),Q(78),0.8*e,1);s.ball(P(6),Q(70),6*e,4,4*e);s.path({P(0),Q(84),P(28),Q(62)})elseif H==2 then s.ball(P(-20),Q(52),10*e,2,2.5*e);s.ball(P(20),Q(56),12*e,2,2*e);s.ball(P(0),Q(26),17*e,3);s.box(P(-30),Q(52),20*e,22*e);s.path({P(20),Q(56),P(20),Q(4)})
elseif H==3 then s.limb(P(14),Q(96),1.4*e,P(14),Q(54),1.6*e,1);s.shape({P(4),Q(58),P(24),Q(58),P(22),Q(42),P(30),Q(22),P(22),Q(4),P(6),Q(4),P(-2),Q(22),P(6),Q(42)},3,2)elseif H==4 then s.shape({P(8),Q(84),P(30),Q(84),P(38),Q(90),P(38),Q(76),P(30),Q(81),P(8),Q(81)},1);s.box(P(14),Q(82),10*e,6*e)
elseif H==5 then for i=-3,3 do s.path({P(i*3),Q(72),P(i*3),Q(50)})end;s.box(P(-12),Q(73),24*e,24*e);s.box(P(-18),Q(75),6*e,28*e);s.box(P(12),Q(75),6*e,28*e)elseif H==6 then s.box(P(-26),Q(44),52*e,5*e);for i=0,8 do s.path({P(-24+i*6),Q(44),P(-24+i*6),Q(39)})end;s.shape({P(-28),Q(39),P(28),Q(39),P(28),Q(4),P(-28),Q(4)},4)
elseif H==7 then s.ball(P(12),Q(80),2.6*e,1);s.path({P(12),Q(79),P(12),Q(2)});s.path({P(13),Q(79),P(13),Q(2)});s.path({P(4),Q(1),P(20),Q(1)})else s.limb(P(6),Q(54),1.2*e,P(34),Q(72),1.2*e,1);s.ball(P(4),Q(53),4*e,1);s.ball(P(-3),Q(50),9*e,3);s.ball(P(8),Q(56),7*e,3)end
end
end
end,
[77]=function(n,a,O,K,er,L,F)
return function(d,m)local s=a.Pen
local p=1+#n.m;local dd=m and K((m.hall or 0)/25)or 1
d=d+a.oy
local bV=O(F((m and m.n or 8)^0.5*1.3),4,17)s.show('stage'..p..dd..bV..(m and m.i or 0),8,d,471,d+200,function()for aQ=0,1 do for e=1,bV-aQ do
local l=240+(e-(bV-aQ+1)/2)*448/bV;local ap=d+186-aQ*13
if e*7%5<dd then local B=e%2==0 and 1 or-1;s.limb(l+B*8,ap+12,3,l+B*13,ap-17,2.5,1);s.ball(l+B*13,ap-20,3,2)end
local cx=(e*5+aQ)%4
if cx==0 then s.shape({l-14,ap-3,l+14,ap-3,l+14,ap-5,l+8,ap-5,l+7,ap-12,l-7,ap-12,l-8,ap-5,l-14,ap-5},1)elseif cx==1 then s.ball(l,ap-9,4,1)end
s.ball(l,ap,8,cx==3 and 2 or 1);s.shape({l-14,ap+26,l-13,ap+13,l-5,ap+8,l+5,ap+8,l+13,ap+13,l+14,ap+26},aQ==0 and 1 or 4)end end
s.lines(34,d+148,412,12,3);s.box(34,d+146,412,16);s.solid(30,d+143,420,4)for e=0,8 do local l=60+e*45;s.ball(l,d+141,6,2,4)end
for e=1,p do
local l=240+(e-(p+1)/2)*L(86,330/p);local j=n.m[e-(e>(p+1)/2 and 1 or 0)];local aW=e==K((p+1)/2)local q=aW and a.person or j or n.m[1];if aW then j=nil else j=n.m[e<K((p+1)/2)and e or e-1]end
s.man(l,d+141,92,{coat=aW and 1 or e%2==0 and 3 or 2,legs=1,fem=aW and a.person.female or j and j.f,hat=aW and'bowler'or nil,arms=j and j.i==6 and{12,46,-14,46}or j and j.i==4 and{16,80,10,80}or{17,62,-4,54},hold=er(j and j.i or 8),step=e%2==1})
end
for e=0,10 do s.path({90+e*30,d+122,46+e*39,d+143})end;s.path({80,d+122,400,d+122});s.mark({80,d+122,400,d+122,450,d+143,30,d+143})for B=-1,1 do for i=0,1 do s.ball(240+B*30,d+32+i+(B==0 and 5 or 0),4,2,6)end end
s.shape({196,d+40,284,d+40,264,d+50,216,d+50},3);for e=0,6 do s.path({208+e*11,d+50,208+e*11,d+56})end;s.path({240,d+20,240,d+40});s.path({200,d+40,240,d+20,280,d+40})
for B=-1,1,2 do local l=240+B*232
local f={l,d+6,l-B*96,d+6,l-B*88,d+50,l-B*62,d+92,l-B*34,d+108,l-B*52,d+143,l,d+143}for e=1,8 do s.path({l-B*e*11,d+20,l-B*e*9,d+56,l-B*e*4.4,d+106});s.path({l-B*e*4.4,d+110,l-B*e*6,d+143})end
s.shape({l,d+103,l-B*37,d+104,l-B*35,d+111,l,d+110},1);s.shape(f,2)
end
for e=0,7 do local l=8+e*58;s.shape({l,d+5,l+58,d+5,l+50,d+18,l+29,d+25,l+8,d+18},3,1)end
s.solid(8,d,464,5)s.path({120,d+122,120,d+90,170,d+78,210,d+92,262,d+72,310,d+90,360,d+80,360,d+122})s.ball(318,d+66,12,4);s.box(8,d,463,200)end)
end
end,
[78]=function(G,n,a4,cU,aN,b,v,w,a,o,a2,F,cL)
return function()local m=n.gig
if not m then a.screen='band';return end
if not m.done and a.Rules.gate('gig')then return end
if not m.done then v.effect(1)end
a.header(o.title(o.Cities()[m.c])..', '..a.lower(w(aN[m.k][1])),b(false,'public ')..m.n..(m.done and''or b(false,' · number ')..m.i..b(false,' of 5')))
cL(70,m)if a.dry then return end
if m.done then
a.bold(16,290,m.gr>0.75 and b(false,'They would not let you go')or m.gr>0.5 and b(false,'A good night')or m.gr>0.3 and b(false,'It went off')or b(false,'A flop'),448,28,true)local d=a.wrap((m.say or'')..' '..b(false,'Your share is ')..a.dollars(m.got)..b(false,'. Fame in town ')..(m.up>=0 and'+'or'')..m.up..b(false,', now ')..F(n.pop[m.c]or 0)..'.',340,444,28)
if m.tour then a.wrap(b(false,'Five towns in one go: the tour is a success. A bonus of ')..a.dollars(m.tour)..b(false,', people talk of you everywhere.'),d+8,444,28)end
a.btn(8,600,464,70,b(false,'Backstage'),function()G.tx(function()n.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b(false,'Hall'),m.hall,100);a.bar(304,b(false,'Strength'),m.air,100)a.Rules.mark('gig',440,332)a.wrap(m.say or b(false,'The curtain is up. Five numbers, all yours.'),332,414,20,2)
a.wrap(w(a4[m.q[m.i]][1]),378,444,23,2)local dv=m.i<5 and a4[m.q[m.i+1]][2]if dv then a.text(16,428,b(false,'After that they seem to want: ')..a.lower(w(cU[dv]))..'.',448,16)end
for e,t in ipairs(cU)do
local eu=e==5 and a2()and'«'..a2().t..'»'or w(t);local d=452+(e-1)*46
local N,bp,bl=v.effect(e)a.card(8,d,464,43,function()v.number(e)end)if bl then a.ink(16,d+15,12,12)end
a.bold(36,d+10,eu,236,18)a.text(272,d+11,e==5 and m.big and b(false,'already played')or b(false,'hall ')..(N>=0 and'+'or'')..N..b(false,', strength ')..(bp>0 and'+'or'')..bp,190,16)
end
end
end,
[79]=function(n,b,v,cf,be,w,a,cL)
return function()a.header(b(false,'Music'),b(false,'your name on the poster'))n.pick=n.pick or{n=1,s=1}cL(72)local d=a.wrap(b(false,'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.'),278,444,24)+8
local aa=be[n.pick.s]a.btn(8,d,464,60,b(false,'Name: ')..w(cf[n.pick.n])..' ›',function()n.pick.n=n.pick.n%#cf+1 end)a.btn(8,d+68,464,60,b(false,'Play: ')..a.lower(w(aa[1]))..' ›',function()repeat n.pick.s=n.pick.s%#be+1 until a.year>=be[n.pick.s][2]and a.year<=be[n.pick.s][3]end)
a.btn(8,d+136,464,70,b(false,'Face the public'),function()v.start(w(cf[n.pick.n]),n.pick.s);n.pick=nil end)a.bottom(a.back)end
end,
[80]=function(n,aN,v,ci,o,u,F)
return function(g)local S={}for e,q in ipairs(o.Cities())do if e~=g and not q.ghost then
local C;for X,cO in ipairs(ci.listTickets(g,e))do if cO.seats>0 and(not C or cO.fare<C.fare)then C=cO end end
if C then
local bw=not n.last[e]or u()-n.last[e]>=28
local bY=1;for X,N in ipairs(v.halls(e))do if(n.pop[e]or 0)>=aN[N][6]then bY=N end end
S[#S+1]={c=e,tk=C,cost=F(C.fare*(1+#n.m*0.2)),fresh=bw,gain=F(v.crowd(e,bY)*aN[bY][4]/100/(1+#n.m*0.2))-aN[bY][3]}
end
end end
table.sort(S,function(k,C)if k.fresh~=C.fresh then return k.fresh end;local l,d=k.gain-k.cost,C.gain-C.cost;if l~=d then return l>d end;return k.c<C.c end)return S
end
end,
[81]=function(n,aX,aN,bP,cW,b,v,be,w,a,o,y,u,F,eJ,bF,eQ)
return function()if not n.on then return eQ()end
if n.gig then a.screen='gig';return end
local g,f=o.S(a.hero),a.person
if g and o.Cities()[g].ghost then g=nil end
a.header('«'..n.name..'»',v.rank()..b(false,' · concerts ')..n.n)
a.text(16,78,w(be[n.st][1])..b(false,' · mastery ')..bF()..(#n.m>0 and b(false,' · harmony ')..n.tie or''),448,18)a.bar(106,b(false,'Fame'),v.fame(),100)a.text(16,132,(n.roy or 0)>0 and b(false,'Records bring ')..a.dollars(n.roy)..b(false,' a week')or b(false,'A tour: five different towns in 70 days'),448,17)
a.tabs({b(false,'Concert'),b(false,'The road'),b(false,'Songs'),b(false,'Group')})if a.filter==1 then
if not g then a.wrap(b(false,'Only birds sing here. Get to a town.'),220,444,26)else
local d=a.wrap(b(false,'In this town you are known at ')..F(n.pop[g]or 0)..b(false,' of 100. ')..(n.last[g]and u()-n.last[g]<28 and b(false,'You have just played here: few will come.')or b(false,'You have not been heard here for a while.')),214,444,24,3)+8
for X,e in ipairs(v.halls(g))do local N=aN[e]a.btn(8,d,464,62,w(N[1])..((n.pop[g]or 0)<N[6]and b(false,' · fame needed ')..N[6]or b(false,' · public ')..v.crowd(g,e)..(N[3]>0 and b(false,' · rent ')..a.dollars(N[3])or'')),function()v.play(e)end);d=d+69 end
a.btn(8,620,464,60,b(false,'Rehearsal · 2 h'),v.rehearse)end
elseif a.filter==2 then
local S=g and eJ(g)or{}if#S==0 then a.wrap(b(false,'No tickets from here. You can walk by the map or catch a lift.'),220,444,26)end
local k,C=a.pager(618,#S,5)for e=k,C do local M=S[e];local d=208+(e-k)*80
a.card(8,d,464,74,function()v.go(M)end)a.bold(20,d+11,o.title(o.Cities()[M.c]),250,20)a.text(20,d+42,b(false,'fame ')..F(n.pop[M.c]or 0)..(M.fresh and b(false,' · takings about ')..a.dollars(y(1,M.gain))or b(false,' · played lately')),300,17)
a.bold(330,d+25,b(false,'Go · ')..a.dollars(M.cost),130,18)end
elseif a.filter==3 then
for e,h in ipairs(n.songs)do local d=206+(e-1)*37
a.text(16,d+6,'«'..h.t..'», '..w(cW[h.k]),290,18)for i=1,10 do if i<=h.q then a.ink(316+i*14,d+9,10,12)else a.box(316+i*14,d+9,10,12)end end end
if#n.songs==0 then a.wrap(b(false,'No songs yet. They come best in great joy and in great sorrow.'),220,444,26)end
for e=1,3 do a.btn(8+(e-1)*157,512,150,60,b(false,'New ')..a.lower(w(cW[e])),function()v.compose(e)end)end
a.btn(8,582,464,60,b(false,'Make a record · $60'),v.record)a.text(16,650,b(false,'A song takes 3 hours. Nobody keeps more than eight in mind.'),448,17)else
local d=206
for e,j in ipairs(n.m)do
a.card(8,d,464,66);a.Face.who(13,d+3,0.54,{name=j.n,cid=j.c or 1,fem=j.f,craftId=aX},j.h>70 and 1 or j.h<30 and 2 or nil)a.bold(80,d+8,j.n,240,19);a.text(80,d+36,w(bP[j.i])..' '..j.s..b(false,' · spirits ')..j.h,260,17)a.btn(352,d+10,112,46,b(false,'Part'),function()a.confirm(b(false,'Part ways?'),j.n..b(false,' will leave and the others will not like it.'),function()v.fire(e)end)end)
d=d+71
end
if g and#n.m<4 then
local S=v.people(g)a.bold(16,d+2,#S>0 and b(false,'Ready to play in this town:')or b(false,'No more musicians here until next month.'),448,18);d=d+28
for X,j in ipairs(S)do if d<620 then
a.card(8,d,464,60);a.Face.who(13,d+2,0.48,{name=j.n,cid=j.c,fem=j.f,craftId=aX})a.bold(80,d+7,j.n,240,19);a.text(80,d+33,w(bP[j.i])..b(false,', plays at ')..j.s..b(false,' of 100'),260,17)a.btn(352,d+8,112,44,b(false,'Invite'),function()v.hire(j)end);d=d+65 end end
elseif not g then a.text(16,d+8,b(false,'Musicians are found in towns.'),448,18)end
end
a.bottom(a.back)end
end,
[82]=function(Z,w,o,ao)
return function(g)local q=o.Cities()[g]local p=(Z.dead[g]or 0)local bh=w(({{false,'Sava'},{false,'Foma'},{false,'Arkady'},{false,'Miron'},{false,'Luka'},{false,'Klim'}})[ao(g*7,731+p,6)])local ez=w(({{false,'the Tailor'},{false,'Crosseye'},{false,'the Bookkeeper'},{false,'the Quiet'},{false,'the Butcher'},{false,'the Fiddler'},{false,'the Nail'}})[ao(g*11,733+p,7)])
return bh..' '..ez,12+q.class*14+(10-(q.d and q.d.safe or 5))*3+ao(g,735+p,15)end
end,
[83]=function(G,b,v,dO,Z,a,o,d4,a_,O,r,K,y,L,bD,aB,cF,u,F,b7,bc)
return function(k)
local j,f,g=Z.m,a.person,o.S(a.hero)or 1
if not j or j.over then return false end
return G.tx(function()local b8=dO[j.k][2]j.left=j.left-1
if k==5 then j.knife=true;j.fear=j.fear+45;j.rage=j.rage+8+b8//6;j.say=b(false,'The blade caught the light of the lamp.')
elseif k==j.cue then
if r(100)<=v.mugOdds()then j.fear=j.fear+30;j.say=({b(false,'He began to speak more quietly.'),b(false,'There is no way out, and he knows it.'),b(false,'He opened his fists.'),b(false,'It was a whistle. Now you have it.')})[k]
else j.fear=j.fear+10;j.rage=j.rage+10;j.say=b(false,'You read him right, but it came out shaky.')end
else j.rage=j.rage+22+b8//5;j.say=({b(false,'Shouting only made him angry.'),b(false,'You stood in the wrong place and he pushed you away.'),b(false,'He took politeness for weakness.'),b(false,'You grabbed the air.')})[k]end
j.fear,j.rage=L(100,j.fear),L(100,j.rage)local bx=j.knife and 2 or 1
if j.rage>=100 then
bc(g,8+bx*6)if j.knife and r(100)<=22 then
Z.kills=Z.kills+1;aB(8);b7(f,j.n);bc(g,30);f.stress=O(f.stress+35,0,100);f.mood=O((f.mood or 60)-30,0,100);Z.ghost=u()+10+r(20)
local c=a_(g,b(false,'Murder'),200,90,25)if a.Past then a.Past.add(b(false,'A night after which you no longer sleep well.'),true)end
return bD(j,true,b(false,'He threw himself at the knife, fell and did not get up. You have ')..a.dollars(j.n)..b(false,' and his watch. It is still ticking.')..(c and b(false,' You were seen.')or''))
end
aB(-1)if r(100)<=O(40+b8-cF(f)-d4(),10,90)then
local a7=L(f.cash,F(f.cash*0.15)+r(6));f.cash=f.cash-a7;f.health=y(6,f.health-12-K(b8/4));f.stress=O(f.stress+12,0,100)local c=a_(g,b(false,'Attempted robbery'),30,7,10)
return bD(j,false,b(false,'He was the stronger one. You lie in a puddle')..(a7>0 and b(false,', and your ')..a.dollars(a7)..b(false,' walk away with him.')or'.')..(c and b(false,' Then came the police station.')or''))
end
f.health=y(6,f.health-5)return bD(j,false,b(false,'He pushed you against the wall and ran for the light. The purse ran with him.')..(a_(g,b(false,'Attempted robbery'),30,7,0)and b(false,' A block away he found a policeman.')or''))
elseif j.fear>=100 then
bc(g,8+bx*8);b7(f,j.n);aB(2+bx);f.stress=O(f.stress+6+bx*5,0,100)local c=a_(g,b(false,'Robbery'),40+j.n,10+bx*9)return bD(j,true,b(false,'He handed the purse over himself. You took ')..a.dollars(j.n)..'. '..(c and b(false,'A policeman stood at the corner.')or b(false,'The steps died away.')))
elseif j.left<=0 then
bc(g,8);local ba=r(100)<=a.Odds.run(60)local c=not ba and a_(g,b(false,'Attempted robbery'),30,7,40)return bD(j,false,b(false,'A patrol with lanterns turned the corner. ')..(c and b(false,'You did not get away. A trial follows.')or b(false,'You left through the yards, empty-handed.')))
end
j.cue,j.v=r(4),r(2)return true
end)end
end,
[84]=function()
return function(s,l,d,h)s.path({l+4*h,d+5*h,l+9*h,d+9*h});s.limb(l-18*h,d+13*h,7*h,l+8*h,d+8*h,6*h,2)
for e=0,3 do s.path({l+(-19+e*12)*h,d-2*h,l+(-14+e*12)*h,d-2*h});s.shape(s.soft({l+(-25+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,l+(-13+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,l+(-13+e*12)*h,d+8*h,l+(-25+e*12)*h,d+8*h}),2)end
s.lines(l-16*h,d+24*h,34*h,26*h,3);s.box(l-17*h,d+24*h,35*h,26*h)
s.shape(s.soft({l-27*h,d-20*h,l+25*h,d-20*h,l+25*h,d+18*h,l+14*h,d+27*h,l-14*h,d+27*h,l-27*h,d+18*h},2),2)end
end,
[85]=function(cu,dl)
return function(s,c,dk)if dk and c==1 then
s.ball(393,262,4);s.ball(401,262,4);s.solid(378,268,38,4);s.shape(s.soft({380,272,414,272,426,306,368,306},2),4)
for e=0,3 do s.limb(352+e*4,318-e*4,6,420+e*6,316-e*5,5,2)end
s.shape(s.soft({340,312,430,310,440,322,412,342,366,344},2),3);s.lines(356,344,44,22,3);s.box(354,344,48,22)elseif dk then cu(s,392,300,1.25);for e=0,9 do local k=e*0.6283;s.path({396+math.cos(k)*50,292+math.sin(k)*46,396+math.cos(k)*(60+e%2*8),292+math.sin(k)*(56+e%2*8)})end
elseif c==1 then dl(s,366,296,1);dl(s,428,302,-1)for B=0,1 do for e=0,2 do local k,C=340+B*114,276+e*16;s.path({k,C,k+(B==0 and-5 or 5),C+4,k,C+8})end end
elseif c==2 then
s.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});s.lamp(396,350,104)
for e=0,8 do local k=e*0.7;s.path({396+math.cos(k)*18,254+math.sin(k)*16,396+math.cos(k)*27,254+math.sin(k)*24})end
for M=0,8 do s.path({330,236+M*15,366,246+M*12})end;for M=0,8 do s.path({336+M%2*14,238+M*15,336+M%2*14,252+M*14})end;s.path({366,232,366,352})
for M=0,2 do for e=0,4 do s.path({336+e*27+M%2*12,354+M*6,350+e*27+M%2*12,354+M*6})end end
elseif c==3 then cu(s,364,292,0.98);cu(s,430,298,0.98)else
s.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for e=0,2 do s.path({386+e*5,296+e*6,396+e*3,290+e*7})end
s.limb(352,352,17,398,304,13,3);s.ball(404,344,4);s.ball(404,360,4)s.path({396,232,392,366});s.lines(332,234,62,132,4);s.slope(396,236,66,128,7)end
end
end,
[86]=function(dC,G,a4,b,v,Z,w,a,K,cy)
return function()local j,s=Z.m,a.Pen
if not j then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(b(false,'The lane'),j.over and(j.win and b(false,'it worked')or b(false,'it failed'))or b(false,'moves until the patrol: ')..j.left)local c=j.over and(j.win and 1 or 3)or j.cue
s.show('lane',8,92,471,372,function()
s.mark(s.oval(198,264,82,108,24));s.mark({92,376,112,342,160,328,236,328,286,342,304,376})s.lamp(62,346,214)s.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for B=-1,1,2 do local l=240+B*232
for M=0,12 do local k,C=92+M*20,150+M*12;s.path({l,k,l-B*150,C});for i=0,3 do local q=(i+(M%2)*0.5)/4;if q<1 then s.path({l-B*150*q,k+(C-k)*q,l-B*150*q,k+20+(C+12-k-20)*q})end end end
s.mark({l,92,l-B*150,150,l-B*150,300,l,352})end
for e=0,2 do s.house(206+e*36,300,26+e%2*6,true)end
for M=0,5 do local d=306+M*M*2.6;for e=0,11 do local h=20+M*9;local l=240+(e-5.5+M%2*0.5)*h;s.path({l-h*0.4,d+2,l-h*0.2,d,l+h*0.2,d,l+h*0.4,d+2})end end
end)a.rest()local E=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..j.k..j.n,fem=j.k==4,age=({34,52,41,74,61})[j.k],craftId=({11,16,21,12,14})[j.k]},(c==3 or j.rage>j.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
s.show('hands'..c..(j.over and'x'or''),330,232,464,366,function()a.pause(3);v.hands(s,c,j.over)end)a.oy=E
if a.dry then return end
if j.over then
a.wrap(j.say,372,444,28,8)a.btn(8,610,464,68,b(false,'Leave'),function()G.tx(function()Z.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,b(false,'Fear'),j.fear,100);a.bar(388,b(false,'Anger'),j.rage,100)local d=a.wrap(j.say and cy(j.say)or'',420,404,21,2)a.bold(16,464,cy(w(a4[j.cue][j.v])),448,21)for e,t in ipairs(dC)do a.btn(8+(e-1)%2*236,498+K((e-1)/2)*60,228,55,cy(w(t)),function()v.answer(e)end)end
a.btn(8,620,228,54,j.knife and b(false,'The knife is out')or b(false,'Draw a knife'),function()if j.knife then a.err=b(false,'You have no second knife.')else v.answer(5)end end)a.btn(244,620,228,54,b(false,'Step back'),function()G.tx(function()Z.m=nil;return true end);a.err=b(false,'You apologised and asked the time.');a.screen='street'end)
a.Rules.mark('mug',440,420)end
end,
[87]=function(G,cc,b,cg,Z,a,o,d6,u)
return function(e,b2)local g,f=o.S(a.hero),a.person
local C,i=cc[e],cg[b2]
if#Z.gang<e then a.err=b(false,'People needed: ')..e..'.';return false end
if Z.bigDay and u()-Z.bigDay<30 then a.err=b(false,'After the last job wait days: ').. 30-(u()-Z.bigDay)..'.';return false end
if not d6(35,240)then return false end
return G.tx(function()Z.last,Z.bigDay=u(),u();Z.jobs=Z.jobs+1;f.energy=f.energy-35;Z.pick=nil
return a.Hands.gig('safe',{id='big',c=g,k=e,p=b2,lv=e,dark=1,back='street'})end)end
end,
[88]=function(G,cc,b,cg,Z,w,a,o,a_,O,d9,r,K,em,y,L,aB,cF,F,b7,bc)
return function(e,b2,aw,c)local g,f=o.S(a.hero)or 1,a.person
local C,i=cc[e],cg[b2]local c0=c and c.bags or 3
return G.tx(function()if c and not c.alarm and c0==0 then bc(g,6);return c.quit and b(false,'You left one by one, as you came.')or a_(g,b(false,'An attempted raid'),60,20,10)and b(false,'The watchman remembered your faces. A trial follows.')or b(false,'You left by the roof with nothing.')end
local U=r(100)<=O(58+d9()-C[4]+cF(f)/2-i[2]-K(em(g)/4)-(c and c.alarm and 34 or 0)+(a.Odds.s(4)-5)*3,6,94)bc(g,25+e*10)local h=w(C[1])..'. 'if U then
local p=F(C[3]*i[3]*(0.35+c0*0.25)*(80+r(40))/100);local bj=F(p/(1+#Z.gang*0.5));b7(f,bj);aB(6+e*4)
for X,j in ipairs(Z.gang)do j.l=L(100,j.l+10);j.s=L(60,j.s+2)end
h=h..b(false,'Clean. In all ')..a.dollars(p)..b(false,', your share ')..a.dollars(bj)..'.'else
f.health=y(5,f.health-10-r(15));local j=Z.gang[r(#Z.gang)]
h=h..b(false,'The bell rang. It was a fight to the corner. ')if j and r(2)==1 then for H,l in ipairs(Z.gang)do if l==j then table.remove(Z.gang,H);break end end;h=h..j.n..b(false,' did not come back.')end
end
if a_(g,b(false,'Armed raid'),150,45,U and 0 or 30)then h=h..b(false,' You were identified, a trial follows.')end
a.log(b(false,'Raid'),h)return h
end)end
end}