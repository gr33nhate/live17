return{[1]=function(b,s,S,a,v)
return function(g)local f=a.person
local aX=a.Past and a.Past.hero(f)or 0
local aj=aX>0 and 35 or 45
local ee=not(f.traits and f.traits.record)or v()-(a.Past and a.Past.freed or 0)>=1095
return{{b(false,'school certificate'),(f.edu or 1)>=2},{b(false,'fame ')..S.getFame(g)..b(false,' of ')..aj,S.getFame(g)>=aj},{b(false,'half a year of work')..(aX>0 and b(false,' (not for a war hero)')or''),aX>0 or(f.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b(false,'you live in this town'),f.housing~='none'and f.homeCid==g},{b(false,'no record in the last 3 years'),ee},{b(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(false,'deposit ')..a.dollars(s.deposit(g)),f.cash>=s.deposit(g)},}end
end,
[2]=function(H,ay,b,s,S,a,n,v)
return function(g)for X,c in ipairs(s.checks(g))do if not c[2]then return false,b(false,'Condition not met: ')..c[1]..'.'end end
if S.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if v()-S.lastRunDay<182 then return false,b(false,'Next election in ')..(182-v()+S.lastRunDay)..b(false,' days')end
return H.tx(function()local f=a.person
f.cash=f.cash-s.deposit(g)S.lastRunDay=v()s.camp={cid=g,day=v()+28,pts=0,deb=v()+12}
a.log(b(false,'Election'),b(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..ay.mayor(n.Cities()[g])..'.')return true
end)end
end,
[3]=function(b,s,S,a)
return function(da,ef)if s.camp then
s.camp=nil
a.log(b(false,'Election'),b(false,'You were struck off the ballot because of the criminal case.'))end
local g=S.mayorCid
if g<=0 then return end
S.changeApproval(g,-25)a.log(b(false,'Scandal'),b(false,'The papers: a case against the mayor, ')..a.lower(da)..b(false,'. Approval -25%.'))if ef>=21 or S.approval[g]<35 then s.fall(b(false,'The council dismissed you pending trial: ')..a.lower(da)..'.')end
end
end,
[4]=function(b,s,S,a,P,p,E)
return function(f,g)local X,X,bY=S.ensureCityGov(g)local cf=P(E(bY*0.82+8-s.susp/4)+p(9)-5,5,92)s.terms=s.terms+1
if s.terms>=3 then s.fall(b(false,'Three terms are the legal limit. The town thanks you.'));return end
if cf>=51 then
S.termWeeksLeft=52
a.log(b(false,'Election'),b(false,'Re-elected with ')..cf..'%.')if a.Past then a.Past.add(b(false,'Re-elected mayor: ')..cf..'%.')end
else s.fall(b(false,'The term is over and the election lost: ')..cf..'%.')end
end
end,
[5]=function(b,s,c5,S,aL,a,n,p,J,z,N,v)
return function(f,g,di)local q=s.mood(g)if S.approval[g]>65 then q=q-1 end
if n.S(a.hero)~=g then s.away=s.away+1;if s.away>=2 then q=q-4 end else s.away=0 end
if s.debt>0 then s.debt=z(0,s.debt-(s.debtWk or 1));if s.debt==0 then s.debtWk=nil end end
s.susp=z(0,s.susp-1)if s.susp>8 and p(100)<=s.susp/3+N(10,s.took/S.base(g)*20)then
local bO=s.took
a.Purse.owe(g,bO)local eA=a.EduLaw.openCase(g,bO>0 and b(false,'Embezzlement')or b(false,'Corruption'),120+J(N(bO,4000000)/4),a.Purse.term(g,bO),7);if a.Code.grand(g,bO)then eA.grand=1 end
if di then di.stopReason=b(false,'Auditors found traces of bribes. A trial is set.')end
s.susp=0
return 0
end
if v()>=s.next and n.S(a.hero)==g and S.mayorCid==g then
local e=c5[p(#c5)]if e~=s.last and aL.push(e,{c=g})then s.last=e;s.next=v()+12+p(12)end
end
return q
end
end,
[6]=function(H,W,b,dW,s,S,y,a,n,p,em,J,z,N,v)
return function()local g=S.mayorCid
local f=a.person
if g<=0 or n.S(a.hero)~=g then a.screen='politics';return end
local r=n.Cities()[g]local e1,cX,bY=S.ensureCityGov(g)local eO,eU,dq=S.cityBudgetNumbers(g)
local function aq(aU)return function()local Y,j=aU();if not Y then a.err=j or b(false,'Not now.')end end end
a.header(b(false,'Town Hall: ')..n.title(r),b(false,'treasury ')..a.Purse.short(cX)..b(false,' · approval ')..bY..'%')
a.tabs({b(false,'Budget'),b(false,'Works'),b(false,'Affairs'),b(false,'The town')})if a.filter==1 then
local d=206
for X,a5 in ipairs(dW)do
local b9,el=s.level(g,a5[1]),em(r,a5)a.bold(14,d+4,y(a5[2]),226,19)if el then
for e=1,6 do local l=14+(e-1)*26;if b9>=e*25 then a.ink(l,d+33,22,12)else a.box(l,d+33,22,12)end end
a.text(176,d+29,b9..'%',50,18)a.bold(222,d+28,a.Purse.short(s.cost(g,a5)),92,18,true)a.hit(8,d,306,56,function()a.Purse.go('line',a5[1])end,y(a5[2]))a.btn(318,d+4,74,48,'-',aq(function()return s.change(g,a5[1],-25)end))a.btn(398,d+4,74,48,'+',aq(function()return s.change(g,a5[1],25)end))
else
a.text(14,d+30,b(false,'none in town, people travel'),296,16)a.btn(318,d+4,154,48,b(false,'Build'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,b(false,'Tax ')..e1..'%',226,20)
a.btn(244,d+4,110,48,'-2%',aq(function()return S.adjustTax(g,-2)end))a.btn(362,d+4,110,48,'+2%',aq(function()return S.adjustTax(g,2)end))d=d+60
a.text(14,d,b(false,'taxes ')..a.Purse.short(eO)..b(false,' · spending ')..a.Purse.short(eU)..b(false,' · result ')..(dq>=0 and'+'or'')..a.Purse.short(dq)..b(false,'/wk'),452,18)
local aD=s.mood(g)a.wrap(b(false,'Mood from the budget: ')..(aD==0 and'0'or(aD>0 and'+'or'')..string.format('%.1f',aD))..b(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local as,k,C=a.Town.menu(g,0,7,606)local dE=a.Town.site(g)for i=k,C do
local j=as[i]local h=j[1]local m=type(h)=='number'and(r.services[h]or r.business[h])local b0,cj=0,nil
for X,F in pairs(a.Town.own[g]or{})do if F.k=='m'and F.s==tostring(h)then if F.w then cj=N(cj or 99,F.w)else b0=b0+1 end end end
local bF=h=='park'and b0+((r.class or 1)>=2 and not(a.Works.gone[g]or{})['park:1']and 1 or 0)or z(m and m.open or 0,b0)a.bold(14,d+3,y(j[2]),300,19)a.text(14,d+28,(cj and(b(false,'building, weeks: ')..cj)or(bF>0 and b(false,'have: ')..bF or b(false,'none')))..' · '..a.Town.effect(g,j),316,16)
local b8=dE and a.Works.plan(g,dE,'build',tostring(h),'city')a.btn(336,d+2,136,48,b8 and a.Purse.short(a.Works.usual(g,b8))or b(false,'no land'),function()if b8 then a.Works.tender(b8)else a.err=b(false,'There is no free land left: something must go.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,b(false,'Plan: raze, repair'),function()a.Town.show(g)end)a.btn(244,664,228,56,b(false,'All buildings'),function()a.Town.cid=g;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b(false,'Approval'),bY,100)a.text(16,246,b(false,'Weeks to the election: ')..S.termWeeksLeft..b(false,' · salary $')..S.mayorSalary()..b(false,'/wk · term ')..(s.terms+1)..b(false,' of 3'),448,17)
local d=276
local function C(ey,aU)a.btn(8,d,464,54,ey,aU);d=d+60 end
C(b(false,'Receive citizens · 3 h · approval +4'),aq(function()if v()-s.meet<7 then return false,b(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return H.tx(function()s.meet=v();S.changeApproval(g,4);W.gainCraft(f,16,2);f.stress=N(100,(f.stress or 0)+5);a.err=b(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))C(b(false,'Ask the capital for money · 2 h'),aq(function()if v()-s.grant<90 then return false,b(false,'Once in three months. Wait ')..(90-v()+s.grant)..b(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()s.grant=v()local Y=p(100)<=35+J(W.craftLevel(f,16)/2)+f.stats[5]*2
local q=S.big(g,120+(r.class or 1)*110)if Y then S.treasury[g]=cX+q;a.err=b(false,'The capital gave ')..a.dollars(q)..'.'else a.err=b(false,'The capital replied: "Hold on."')end
return true
end)end))C(s.debt>0 and b(false,'Town loan: left ')..a.dollars(s.debt)or b(false,'Take a town loan of ')..a.dollars(S.big(g,600)),aq(function()if s.debt>0 then return false,b(false,'Repaid at ')..a.dollars(s.debtWk or 1)..b(false,' a week.')end
return H.tx(function()s.debt,s.debtWk=S.big(g,690),S.big(g,24);S.treasury[g]=cX+S.big(g,600);a.err=b(false,'The treasury is refilled. Repay ')..a.dollars(s.debtWk)..b(false,' a week, with interest.');return true end)
end))a.btn(8,d,228,54,b(false,'Take from the treasury'),function()a.Purse.go('steal')end)a.btn(244,d,228,54,b(false,'Flee abroad'),function()a.Purse.go('flee')end);d=d+60
a.btn(8,d,228,54,b(false,'Give to the town'),function()a.Purse.go('gift')end)
a.btn(244,d,228,54,b(false,'Resign'),function()a.confirm(b(false,'Resign as mayor?'),b(false,'No election for half a year.'),function()H.tx(function()s.fall(b(false,'You resigned.'));a.screen='politics';return true end)end,b(false,'Resign'))
end);d=d+60
if S.lastActionMsg then d=a.wrap(S.lastActionMsg,d+6,444,22,3)end
a.wrap(b(false,'Below 22% approval or a treasury a week of taxes in the red the council removes you. Two weeks out of town cost votes too.'),z(d+6,660),444,21,3)
else
local u=r.d
local d=212
local function ce(q,Z)a.bold(16,d,q,170,19);for e=1,10 do local l=190+(e-1)*22;if e<=Z then a.ink(l,d+4,18,14)else a.box(l,d+4,18,14)end end;a.bold(416,d,tostring(Z),50,20,true);d=d+36 end
ce(b(false,'Health care'),u.care);ce(b(false,'Cleanliness'),u.clean);ce(b(false,'Safety'),u.safe);ce(b(false,'Roads'),u.road)
d=d+6
local function aK(k,C)a.text(16,d,k,270,18);a.bold(280,d,tostring(C),186,19,true);d=d+30 end
aK(b(false,'People'),a.num(u.pop));aK(b(false,'Looking for work'),a.num(u.seek));aK(b(false,'Poor'),a.num(u.poor));aK(b(false,'Firms'),a.num(r.firms))
aK(b(false,'Born and died a year'),a.num(u.births)..' / '..a.num(u.deaths))local M,ac=a.Past.ruinText(g)if M then d=a.wrap(b(false,'The town is recovering: ')..M..'.',d+4,444,22,2)end
a.btn(8,648,228,60,b(false,'Town plan'),function()a.Town.show(g)end)
a.btn(244,648,228,60,b(false,'All figures'),function()a.Town.cid=g;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
end,
[7]=function(ay,ah,bX)
return function(g,I,eL)local F=ah.plan(g)[I]local M={k='lot',c=eL}if F.t=='obj'then M.b,M.bk='bld',F.k
elseif F.t=='park'or F.t=='church'or F.t=='bank'or F.t=='club'then M.b,M.bk='bld',F.t
elseif F.t=='own'and F.o.k=='m'then M.b,M.bk='bld',tonumber(F.o.s)or F.o.s
elseif F.t=='own'and F.o.k=='clear'then M.b=nil
elseif F.t=='free'then M.b=nil
elseif ah.LAND[F.t]then M.b=F.t
else return false end
bX.drop(g,F)ah.own[g]=ah.own[g]or{}ah.own[g][I]=M
ah.touch();ay.refresh()return true
end
end,
[8]=function(H,an,ah,a,n,bX,z,E)
return function(g,I)local F=ah.plan(g)[I]local i=F.t=='own'and F.o
if not i or i.k~='firm'then return false end
local V,q=bX.firm(i.f)if not V then return false end
return H.tx(function()if(V.acqK or 0)>0 then bX.drop(g,{t='obj',k=V.acqK,u=V.acqU})end
local eS=an.retail(V)an.closeAndSellFirm(q)ah.own[g][I]={k='lot',b='bld',bk=eS and 19 or 13,c=z((ah.own[g][I]or{}).c or 0,E(ah.land(g,I)+(a.Items.homePrice(n.Cities()[g])or 400)*0.3))}for K,w in pairs(ah.own[g])do if w.f==V.id and w.k~='lot'then ah.own[g][K]={k='lot',b='bld',bk=13,c=z(w.c or 0,20)}end end
ah.touch()return true
end)end
end,
[9]=function(H,b,B,S,a,n,p,ei,eq,aw,bH,z,N,v,E,be,dD,e0)
return function(g,i,q)local f=a.person
if f.cash<q then return false,b(false,'You are short of ')..a.dollars(q-f.cash)..'.'end
if v()-ei(g,i)<60 then return false,b(false,'You have been shown the door. Wait a couple of months.')end
if(i.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return H.tx(function()local af,aj=be(g,i),B.need(g,i)
i.n=(i.n or 0)+1
if not e0(g,i)then
bH(g,i,0);dD(g,i)S.addFame(g,-5)if p(100)<=20+B.law(g)*5 then
a.EduLaw.openCase(g,b(false,'Attempted bribery'),E(N(q,400)/2),15,7)B.msg=aw(i)and af..b(false,' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
or af..b(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else B.msg=af..b(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
a.log(aw(i)and b(false,'Police')or b(false,'Town Hall'),b(false,'The bribe was refused.'))return true
end
if q<aj then
bH(g,i,1)if i.n>=4 or q<aj*0.2 and i.n>=2 then
dD(g,i)B.msg=af..b(false,' stands up: "We are wasting public time." Better stay away for a couple of months.')
else
i.say=q<aj*0.35 and b(false,'"Is this for tea? I do not drink tea." The sum offended him.')or q<aj*0.7 and b(false,'"I am hard of hearing. Speak louder, much louder."')
or b(false,'"I almost heard you. Just a little louder."')end
return true
end
f.cash=f.cash-q
bH(g,i,1)if i.k=='plot'then B.take(g,i.i,q)elseif i.k=='permit'then B.perm[B.key(g,i.f,i.b)]={t=v()+180,d=i.d};if B.app and B.app.c==g then B.app=nil end
elseif i.k=='case'then a.EduLaw.legalCase=nil
elseif i.k=='roof'then B.roof[g]={e=B.epoch(g),t=v()+180}elseif aw(i)then local aa=a.Street.get();aa.cop[g]=B.chiefEra(g);local T=n.Cities()[g].country;aa.heat[T]=z(0,(aa.heat[T]or 0)-20)end
B.trail[#B.trail+1]={c=g,s=q,r=eq(g,i,q),w=12,h=aw(i)and 1 or nil}B.msg=af..(i.k=='plot'and b(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or i.k=='permit'and b(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or i.k=='roof'and b(false,' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
or aw(i)and b(false,' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ')..a.dollars(B.chiefFee(g))..'.'
or b(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))a.log(aw(i)and b(false,'Police')or b(false,'Town Hall'),(aw(i)and b(false,'You came to terms with the police chief: ')or b(false,'You came to terms with the mayor: '))..a.dollars(q)..'.')
return true
end)end
end,
[10]=function(H,b,B,S,ah,a,n,P,aw,ex,z,be)
return function()local g,i,f=n.S(a.hero),B.deal,a.person
if not g or not i or S.mayorCid==g and not aw(i)or i.k=='case'and not a.EduLaw.legalCase and not B.msg then a.screen=g and'place'or'map';return end
local r=n.Cities()[g]local bZ=i.back or i.k=='plot'and'town'or i.k=='permit'and'permit'or'place'a.header(b(false,'A talk without witnesses'),n.title(r))local af,e=be(g,i),ex(g,i)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=af,cid=g,craftId=aw(i)and 24 or 16,slot=aw(i)and 71 or 70},nil)
a.bold(136,78,(aw(i)and b(false,'Police chief ')or b(false,'Mayor '))..af,334,20)a.text(136,108,e==nil and b(false,'Takes money or not: unknown')or e and b(false,'They say: takes. And is building a villa')or b(false,'They say: honest. A pity'),334,17)
a.text(136,134,b(false,'Order in the country: ')..B.lawWord(g),334,17)a.text(136,160,b(false,'In the town ')..r.d.safe..'/10 · '..b(false,'you have ')..a.dollars(f.cash),334,17)if B.msg then
local d=a.wrap(B.msg,216,444,27)
a.btn(8,z(380,d+24),464,68,b(false,'Go on'),function()B.msg,B.deal=nil,nil;a.screen=i.k=='permit'and not i.back and'business'or bZ end)a.bottom(function()B.msg,B.deal=nil,nil;a.screen=bZ end)return
end
if aw(i)and B.paid(g)then
a.wrap(b(false,'"All quiet, the town is asleep. And you go along." Every week it costs ')..a.dollars(B.chiefFee(g))..'.',216,444,27)
a.btn(8,400,464,62,b(false,'Stop paying'),function()H.tx(function()a.Street.get().cop[g]=nil;return true end)end)a.bottom(a.go(bZ));return
end
local bo=i.k=='plot'and b(false,'You need the whole plot, to be cleared: ')..ah.nameOf(g,i.i)or i.k=='case'and b(false,'You need the case closed: ')..a.lower(a.EduLaw.legalCase.charge)
or i.k=='permit'and b(false,'You need a permit: ')..B.title(i.f,i.b)or i.k=='roof'and(B.roofed(g)and b(false,'Already covers you, days left: ')..B.roofed(g)..b(false,'. You may extend it')or b(false,'Let him not notice your illegal business for half a year'))
or b(false,'Let the police look the other way: fewer raids, less searching')local d=a.wrap(i.say or bo..'.',208,444,24,3)local k,C=a.Odds.guess(B.need(g,i),g*83+(aw(i)and 1 or 2))
d=a.wrap(k and e~=false and b(false,'You would say such a person wants ')..a.dollars(k)..b(false,' to ')..a.dollars(C)..'.'or b(false,'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'),z(d+4,262),444,21,2)
local function aq(aU)return function()local Y,j=aU();if not Y then a.err=j or b(false,'Not now.')end end end
d=z(d+6,312)if e==nil then a.btn(8,d,464,52,b(false,'Ask around first · 2 h, $5'),aq(function()return B.ask(g,i)end))end
i.sum=P(i.sum or 50,5,z(5,f.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(i.sum),448,30,true)local ab=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 5
for K=0,2 do local q=ab*({1,5,20})[K+1]a.btn(8+K*156,428,152,50,'+'..q,function()i.sum=i.sum+q end)
a.btn(8+K*156,482,152,50,'-'..q,function()i.sum=z(5,i.sum-q)end)end
a.btn(8,540,464,64,b(false,'Put into the envelope ')..a.dollars(i.sum),function()if(i.n or 0)>0 then aq(function()return B.offer(g,i,i.sum)end)();return end
a.confirm(b(false,'Offer a bribe?'),a.dollars(i.sum)..b(false,'. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'),aq(function()return B.offer(g,i,i.sum)end),b(false,'Offer'))
end)a.wrap(b(false,'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'),612,444,21,4)
a.bottom(a.go(bZ))end
end,
[11]=function(S,d5,ah,a,n,P,z,N,E)
return function(g,V,C,u,cy)local r=n.Cities()[g]local c,q=r.class or 1,ah.districts(r)local bw,df=u==1 and q>1,u==q and q>1 or q==1
local bA=r.d or{}local eN=(bA.poor or 0)/z(1,bA.pop or 1)
local ev=(bA.seek or 0)/z(1,(bA.seek or 0)+(bA.work or 0))local ac={}local function x(Z,bK,bC)Z=E(Z);if Z~=0 then ac[#ac+1]={Z,bK,bC}end;return Z end
local h=62
h=h+x(-d5[C]*(V==3 and 6 or 11)*(bw and 1.7 or df and 0.6 or 1)*(cy and 0.4 or 1),'дым и грохот','smoke and noise')
h=h+x(-(c-1)*(bw and 13 or df and 2 or 6),bw and'центр богатого города'or'город небедный',bw and'the centre of a rich town'or'the town is not poor')h=h+x(N(26,eN*45),'городу нужны деньги','the town needs money')h=h+x(N(24,ev*170),'людям нужна работа','people need jobs')
local cQ=a.Ward.info(g,u).wealth
if q>1 then h=h+x((5-cQ)*2,cQ>5 and'район богатый'or'район бедный',cQ>5 and'a rich district'or'a poor district')end
if bw and c>=2 then h=h+x(-10,'жители центра напишут жалобу','the centre will complain')end
h=h+x(N(8,S.getFame(g)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then h=h+x(-12,'у вас судимость','you have a record')end
table.sort(ac,function(l,d)return math.abs(l[1])>math.abs(d[1])end)return P(h,2,97),ac
end
end,
[12]=function(H,b,B,a,p,v)
return function(g,V,C,u,cy)local f,q=a.person,B.fee(g)if B.app then return false,b(false,'One paper is already being considered.')end
local e=B.key(g,V,C)if(B.deny[e..':'..u]or 0)>v()then return false,b(false,'Refused here. Again in ')..(B.deny[e..':'..u]-v())..b(false,' days, or another district.')end
if f.cash<q then return false,b(false,'You need ')..a.dollars(q)..'.'end
if not a.Week.spend(60)then return false,a.err end
return H.tx(function()f.cash=f.cash-q
B.app={c=g,f=V,b=C,d=u,k=cy and 1 or nil,t=v()+6+p(9)}a.log(b(false,'Papers'),b(false,'Application filed: ')..B.title(V,C)..'.')return true
end)end
end,
[13]=function(b,B,a,p,v)
return function()local k=B.app
if not k then return end
B.app=nil
local e=B.key(k.c,k.f,k.b)local c,ac=B.chance(k.c,k.f,k.b,k.d,k.k)local h
if p(100)<=c then B.perm[e]={t=v()+180,d=k.d,k=k.k};h=b(false,'Permit granted: ')..B.title(k.f,k.b)..b(false,'. Valid for half a year.')
else
B.deny[e..':'..k.d]=v()+60
local M;for X,l in ipairs(ac)do if l[1]<0 then M=b(l[2],l[3]);break end end
h=b(false,'Refused: ')..B.title(k.f,k.b)..(M and b(false,'. Reason: ')..M or'')..'.'end
a.log(b(false,'Papers'),h)return h
end
end,
[14]=function(an,b,B,a)
return function(g,V,C)local l=B.granted(g,V,C)if not l then return false,b(false,'A town permit is needed.')end
local cB=l.k and B.filterCost(V)or 0
if a.person.cash<an.FORMATS[V][4]+an.start(V)+cB then return false,b(false,'You need ')..a.dollars(an.FORMATS[V][4]+an.start(V)+cB)..'.'end
local Y,w=an.openNew(g,V,an.start(V),nil,false,C)if not Y then return false,w end
a.person.cash=a.person.cash-cB
B.perm[B.key(g,V,C)]=nil
B.settle(an.firms[#an.firms],l)return true
end
end,
[15]=function(H,an,b,B,S,ah,a,n,P,J,z,N,v)
return function()local g,i=n.S(a.hero),B.pick
local r=g and n.Cities()[g]if not r or r.ghost or not i then a.screen='business';return end
local q=ah.districts(r)i.d=P(i.d or q,1,q)local aT=an.chosenBranch or 1
a.header(b(false,'A permit for production'),B.title(i.f,aT))local k=B.app
if k then
a.wrap(b(false,'The committee is considering: ')..B.title(k.f,k.b)..', '..n.title(n.Cities()[k.c])..b(false,'. The answer in days: ')..z(1,k.t-v())..'.',90,444,28)
if k.c==g and S.mayorCid~=g then a.btn(8,230,464,62,b(false,'Talk to the mayor'),function()B.go({k='permit',f=k.f,b=k.b,d=k.d})end)end
a.btn(8,304,464,62,b(false,'Withdraw the application'),function()H.tx(function()B.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local l=B.granted(g,i.f,aT)if l then
a.wrap(b(false,'The permit is here: ')..a.Ward.name(g,l.d or 1)..b(false,', days left ')..l.t-v()..b(false,'. The business will open in this district, the plot is set aside.')..(l.k and b(false,' The paper demands filters: another ')..a.dollars(B.filterCost(i.f))..'.'or''),90,444,27)
local dg=an.FORMATS[i.f][4]+an.start(i.f)+(l.k and B.filterCost(i.f)or 0)a.btn(8,260,464,70,b(false,'Open · ')..a.dollars(an.FORMATS[i.f][4]+an.start(i.f)+(l.k and B.filterCost(i.f)or 0)),function()if a.person.cash<dg then an.credit(dg,a.upper(B.title(i.f,aT)),function()return B.open(g,i.f,aT)end);return end
local Y,j=B.open(g,i.f,aT)if Y then a.screen='business';a.filter=1;a.navFilter=true else a.err=j end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b(false,'Where to put it'),448,20)local x=J(464/q)for e=1,q do
a.btn(8+(e-1)*x,102,x-4,54,q==1 and b(false,'By the village')or a.Ward.name(g,e),function()i.d=e end)
if e==i.d then a.ink(14+(e-1)*x,148,x-16,5)end
end
a.btn(8,166,464,54,(i.k and'● 'or'○ ')..b(false,'Fit filters · ')..a.dollars(B.filterCost(i.f)),function()i.k=not i.k end)local c,ac=B.chance(g,i.f,aT,i.d,i.k)a.bar(236,b(false,'Chance'),c,100)
local d=280
for e=1,N(5,#ac)do a.bold(16,d,(ac[e][1]>0 and'+'or'')..ac[e][1],60,19);a.text(80,d,b(ac[e][2],ac[e][3]),384,19);d=d+28 end
d=432
local function aq(aU)return function()local Y,j=aU();if not Y then a.err=j or b(false,'Not now.')end end end
a.btn(8,d,464,62,b(false,'File the application · 1 h, ')..a.dollars(B.fee(g)),aq(function()return B.file(g,i.f,aT,i.d,i.k)end))if S.mayorCid==g then
a.btn(8,d+72,464,62,b(false,'Sign it yourself'),function()
a.confirm(b(false,'Sign it yourself?'),b(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()B.sign(g,i.f,aT,i.d)end,b(false,'Sign'))
end)else a.btn(8,d+72,464,62,b(false,'Talk to the mayor'),function()B.go({k='permit',f=i.f,b=aT,d=i.d})end)end
a.wrap(b(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),d+148,444,23,4)
a.bottom(a.go('business'))end
end,
[16]=function(H,b,s,B,S,d8,y,a,z)
return function()local F=B.office()if not F then a.screen='deals';return end
local g=F=='mayor'and S.mayorCid or B.clerk().cid
a.header(b(false,'How you serve'),F=='mayor'and b(false,'you are the mayor')or B.clerk().posTitle)local d=78
for X,h in ipairs(d8)do
a.card(8,d,464,124,function()H.tx(function()B.st=h[1];return true end)end)if B.st==h[1]then a.box(11,d+3,458,118)end
a.bold(20,d+10,(B.st==h[1]and'● 'or'○ ')..y(h[2])..(h[1]=='take'and' · +'..a.dollars(B.income(g))..b(false,'/wk')or''),430,21)a.wrap(y(h[3]),d+42,432,23,3)d=d+134
end
local u=F=='mayor'and s.susp or B.dirt
a.bar(d+6,b(false,'Traces'),u,100)a.wrap((B.st=='honest'and F=='clerk'and b(false,'Weeks to the rise: ')..z(1,12-B.honor)..'. 'or'')
..b(false,'Order in the country: ')..B.lawWord(g)..b(false,'. The stricter it is, the sooner traces are found.'),d+46,444,24,3)a.bottom(a.go('deals'))end
end,
[17]=function(aG,H,o,a8,b,y,a,n,p,bm,z,v)
return function(e)local f,g=a.person,n.S(a.hero)local w,I=o.find(f,e)if not w or not g then return false end
if bm(w)then return false,b(false,'The treatment still holds.')end
local aa,aJ=a8.localClinicState(g)if aa~='open'then return false,aJ end
local q=o.price(e,w.s)if f.cash<q then return false,b(false,'You need ')..a.dollars(q)..'.'end
if not a.Week.spend(240)then return false,a.err end
return H.tx(function()f.cash=f.cash-q
local dc,et,eh=o.odds(e,w.s)local M=p(100)if M<=eh then o.die(e,b(false,'The operation took three hours. The surgeon did all he could.'));return true end
if aG[e][5]then f.energy=z(5,f.energy-40)end
local i=p(100)if i<=dc then table.remove(f.ail,I);o.msg=y(aG[e][1])..b(false,': cured.')elseif i<=dc+et then w.h=v()+182;w.s=z(1,w.s-1);o.msg=y(aG[e][1])..b(false,': it has gone quiet. Repeat the treatment in half a year.')
else w.f=v();o.msg=y(aG[e][1])..b(false,': it did not help. You may try again.')end
a.log(b(false,'Hospital'),o.msg)return true
end)end
end,
[18]=function(H,o,a8,b,a,n,v)
return function()
local f,g=a.person,n.S(a.hero)if not g then return false,b(false,'Doctors are found in towns.')end
local aa,aJ=a8.localClinicState(g)if aa~='open'then return false,aJ end
if f.cash<8 then return false,b(false,'The check-up costs $8.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()f.cash=f.cash-8;f.exam=v()local q=0
for X,w in ipairs(f.ail or{})do if not w.v then q=q+1;w.v=1 end end
o.msg=q>0 and b(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or b(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
end,
[19]=function(H,o,a8,b,a,n,z)
return function()
local f,g=a.person,n.S(a.hero)local i=f.inj
if not i or i.c then return false,b(false,'The injury is being treated.')end
if not g then return false,b(false,'Doctors are found in towns.')end
local aa,aJ=a8.localClinicState(g)
if aa~='open'then return false,aJ end
if f.cash<12 then return false,b(false,'You need $12.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()f.cash=f.cash-12;i.c=1;i.w=z(1,math.ceil(i.w*0.6));o.msg=b(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
end,
[20]=function(o,b,a,p,eB)
return function(eu)local f=a.person
if not f or not f.alive or a.noEvents then return end
if eB(eu*0.012*(a.year<1960 and 1.3 or 1))then
if p(100)<=14 then o.die('crash',b(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
a.err=o.hurt(f,({'ribs','head','leg','arm'})[p(4)],b(false,'An accident on the way.'))if a.Maim and p(100)<=7 then a.err=a.Maim.give(f,({'leg','lame','eye','arm'})[p(4)],b(false,'An accident on the way.'))or a.err end
end
end
end,
[21]=function(aG,o,b,y,a,n,bm,N)
return function(f)local ac,h={},0
local function x(q,bK,bC)if q>=0.1 then h=h+q;ac[#ac+1]={q,b(bK,bC)}end end
x(o.ageRisk(f),'возраст','age')
for X,w in ipairs(f.ail or{})do
if w.v or w.s>=2 then local u=aG[w.k];if u[3]>0 and not bm(w)then x(w.s==3 and N(90,u[3]*40)or w.s==2 and u[3]*9 or u[3]*2.5,a.lower(y(u[1])),a.lower(y(u[1])))end end
end
local K,r=a.Jobs and a.Jobs.current,n.city(a.hero)if K and(K.load or 1)>=2 then x((K.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(f.health or 80)<40 then x((40-f.health)*0.8,'слабое здоровье','poor health')end
if(f.illness or 0)>=2 then x(f.illness*12,'тяжёлая болезнь','a serious illness')end
if(f.satiety or 60)<20 then x(15,'голод','hunger')end
if f.housing=='none'and not f.tent then x(4,'ночёвки на улице','nights in the open')end
if r and r.d and r.d.safe and r.d.safe<=4 then x((5-r.d.safe)*0.22,'опасный город','a dangerous town')end
x(0.6,'случай','chance')table.sort(ac,function(l,d)return l[1]>d[1]end)return N(99,h),ac
end
end,
[22]=function(aG,o,W,dR,b,d7,y,a,n,bm,N,v,E)
return function()local f=a.person
local M,ac=o.risk(f)a.header(b(false,'Health'),a.years(W.age(f))..b(false,' · the most health ')..W.healthCap(f))a.bar(76,b(false,'Health'),f.health,100)a.bold(16,108,b(false,'Risk to die within a year: ')..(M<1 and'<1'or tostring(E(M)))..'%',448,22)
local h=''for e=1,N(4,#ac)do h=h..(e>1 and', 'or'')..ac[e][2]..' '..(ac[e][1]<1 and'<1'or tostring(E(ac[e][1])))end
local d=a.wrap(b(false,'It is made of: ')..h..'.',138,444,22,2)+6
a.line(14,d,466,d);d=d+8
local function aq(aU)return function()local Y,j=aU();if not Y then a.err=j or b(false,'Not now.')else a.err=o.msg end;o.msg=nil end end
if(f.illness or 0)>0 then
a.card(8,d,464,58,a.go('clinic'));a.bold(18,d+6,W.illName(f.illness),420,19);a.text(18,d+32,b(false,'a chill or fever: a doctor or medicine'),420,16);a.bold(446,d+12,'›',22,26);d=d+64
end
if f.inj then
a.card(8,d,464,58);a.bold(18,d+6,y(dR[f.inj.k][1]),300,19);a.text(18,d+32,b(false,'heals in weeks: ')..f.inj.w..(f.inj.c and b(false,' · treated')or''),310,16)if not f.inj.c then a.btn(344,d+6,122,46,b(false,'Treat · $12'),aq(o.heal))end
d=d+64
end
if a.Maim and n.S(a.hero)then local bS=a.Maim.rows(f,d);if o.msg then a.err=o.msg;o.msg=nil end;d=bS end
local be=0
for X,w in ipairs(f.ail or{})do
if(w.v or w.s>=2)and d<540 then
be=be+1
a.card(8,d,464,58);a.bold(18,d+6,y(aG[w.k][1])..' · '..y(d7[w.s]),320,18)
a.text(18,d+32,bm(w)and b(false,'quiet, days left: ')..w.h-v()or y(aG[w.k][2]),320,16)if not bm(w)then
a.btn(344,d+6,122,46,b(false,'Treat'),function()local c,O,u=o.odds(w.k,w.s)a.confirm(y(aG[w.k][1]),a.upper(y(aG[w.k][6]))..', '..a.dollars(o.price(w.k,w.s))..b(false,'. Cures it: ')..c..b(false,'%, quiet for half a year: ')..N(100-c,O)..'%'..(u>0 and b(false,'. Risk to die on the table: ')..u..'%'or'')..'.',aq(function()return o.treat(w.k)end),b(false,'Treat it'))
end)end
d=d+64
end
end
if be==0 and not f.inj and(f.illness or 0)==0 then d=a.wrap(b(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),d+6,444,24)+8 end
a.btn(8,610,228,62,b(false,'Check-up · 2 h, $8'),aq(o.exam))a.btn(244,610,228,62,b(false,'Hospitals'),a.go('clinic'))if f.exam then a.text(16,582,b(false,'Last check-up, days ago: ')..v()-f.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
end,
[23]=function(a,n,aM,z,E)
return function(g,j)
local r,as=n.Cities()[g],{}if j=='plane'then
local c0,bS=n.xy(r.cells[1])for U,c in ipairs(n.Cities())do if U~=g and not c.ghost and(c.air or c.class>=3)then
local dK,dL=n.xy(c.cells[1]);local u=z(aM(c0-dK),aM(bS-dL));local ak={}for e=0,u do ak[e+1]=1+E(c0+(dK-c0)*e/u)+E(bS+(dL-bS)*e/u)*a.cols end
if u>=4 then as[#as+1]={U,u,ak}end
end end
else
local aV,i,e,bB={},{},1,{}for X,c in ipairs(r.cells)do aV[c]=0;bB[c]=0;i[#i+1]=c end
if r.stop and not aV[r.stop]then aV[r.stop]=0;bB[r.stop]=0;i[#i+1]=r.stop end
local dB={[g]=true}while e<=#i do
local I=i[e];e=e+1
local h=n.S(I)if h and not dB[h]and not n.Cities()[h].ghost and(j~='train'or n.Cities()[h].station)then
dB[h]=true
local ak,k={},I
while k and k~=0 do table.insert(ak,1,k);k=aV[k]end
if#ak>=3 then as[#as+1]={h,#ak-1,ak}end
end
if bB[I]<60 then for u=1,6 do
local K=n.near(I,u)if K and not aV[K]and(j=='train'and n.railed(I,K)or j~='train'and n.road(I,K))then aV[K]=I;bB[K]=bB[I]+1;i[#i+1]=K end
end end
end
end
table.sort(as,function(k,C)if k[2]~=C[2]then return k[2]<C[2]end;return k[1]<C[1]end)
return as
end
end,
[24]=function(bq,ao,D,a,J,z,N,v,eK,E,e5)
return function()local K,j=ao.current,D.mode()if not j then return{}end
local aC=K.cid..':'..v()..':'..j..D.n
if D.day and D.day.k==aC then return D.day.l end
local av,aP=e5(K.cid,j),{}local en=j=='call'and 9 or({14,22,34,99})[D.grade()]*(j=='plane'and 2 or 1)while#av>2 and av[#av][2]>en do av[#av]=nil end
for e=1,N(3,#av)do
local k,C=J((e-1)*#av/N(3,#av))+1,J(e*#av/N(3,#av))
local x=av[k+a.roll(K.cid*7+e,v()+D.n,C-k+1)-1]local O=z(1,E(x[2]*eK(j)))aP[e]={to=x[1],d=x[2],path=x[3],h=O,pay=z(3,E(K.weeklyPay*((j=='call'and 0.06 or 0.1)+O*0.016))),g=a.roll(K.cid+e,v()+5,#bq)}end
D.day={k=aC,l=aP}return aP
end
end,
[25]=function(a,n,J)
return function(c)local k,C=c.path,c.n
local aV,dG=J((c.i-1)*(#k-1)/C)+1,J(c.i*(#k-1)/C)+1
local h={a=aV,b=dG,hill=0,wood=0,water=0}for e=aV+1,dG do
local O=k[e]if O<=a.totalHex and O>=1 then
if n.W(O)then h.water=h.water+1 elseif n.T(O)==3 then h.hill=h.hill+1 elseif n.B(O)==1 then h.wood=h.wood+1 end
if e>1 and n.stream(k[e-1],O)then h.river=true end
local r=n.S(O);if r and e<#k and r~=c.h and r~=c.to and not n.Cities()[r].ghost then h.town=r end
end
end
h.night=(c.clock%24)>=21 or c.clock%24<5
return h
end
end,
[26]=function(H,ao,b,D,a,n,P,p,N,v,E,cV,bR)
return function(F)local K,f=ao.current,a.person
if D.cur then return false end
if D.mode()=='call'and v()<(D.rest or 0)then a.err=b(false,'The next call comes in days: ')..D.rest-v()..'.';return false end
if n.S(a.hero)~=K.cid then a.err=b(false,'A run begins in the town of your job.');return false end
if f.energy<45 then a.err=b(false,'The tired are not let drive: you need 45 energy.');return false end
if(f.illness or 0)>0 or f.inj then a.err=b(false,'The doctor did not let you go.');return false end
if K.lastShiftDay==v()or(a.hour or 8)>12 then a.err=b(false,'Too late today. Runs leave in the morning.');return false end
return H.tx(function()local c={m=D.mode(),h=K.cid,to=F.to,path=F.path,d=F.d,hrs=F.h,pay=F.pay,g=F.g,n=#F.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local dk=c.m=='call'and P(E(F.d/2),2,4)or P(E(F.d/3),3,6)if c.m=='plane'then c.n=dk else c.q=N(1,dk/c.n)end
if c.m=='call'then D.rest=v()+10;c.todo=1 end
if c.m=='bus'then c.pax=8+p(14)elseif c.m=='plane'then c.pax=4+p(a.year<1950 and 8 or 40)end
D.cur=c;K.lastShiftDay=v();cV(c);bR(c);a.screen='run'return true
end)end
end,
[27]=function(W,ao,D,a,P,p,z)
return function(c,ai)local f=a.person
c.late=c.late+(ai.t or 0);c.load=P(c.load+(ai.l or 0),0,100);c.z=c.z+(ai.z or 0);c.fuel=P(c.fuel+(ai.fu or 0),0,100)c.used=c.used+z(0,ai.t or 0);c.clock=c.clock+(ai.t or 0)/60
f.cash=f.cash+(ai.c or 0);f.mood=P((f.mood or 60)+(ai.m or 0),0,100)
if ai.f and a.Politics then a.Politics.addFame(c.h,ai.f)end
if ai.k then W.gainCraft(f,ao.current and ao.current.craftId or 19,ai.k)end
if ai.r and p(100)<=ai.r then D.crash(c)end
end
end,
[28]=function(b,D,a,p,z)
return function(c)local f=a.person
c.load=z(0,c.load-35);c.late=c.late+50;c.used=c.used+50
if p(100)<=(c.m=='plane'and 12 or 5)then
a.Body.die('crash',c.m=='plane'and b(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or b(false,'It was not far to the town. Others delivered the load.'))
D.cur=nil;return
end
c.msg=(c.msg or'')..' '..(a.Body.hurt(f,({'ribs','arm','head','cut'})[p(4)],b(false,'An accident on the run.'))or'')end
end,
[29]=function(W,ao,bj,a,P,z,E,bM)
return function(c,e)local h,K=bM(c),ao.current
local M
if c.m=='plane'then M=e==1 and 3+h.hill*5+(c.wx==3 and 10 or 0)or e==2 and(c.wx==1 and 4 or c.wx==4 and 20 or 12)or 4+(c.wx==2 and 5 or 0)
else
local dz=c.m=='train'and 0.5 or 1
M=5+h.hill*4+(h.river and 2 or 0)+(h.night and 5 or 0)+(bj.ADD[c.wx]+(c.wx==5 and(h.hill>0 or h.river)and 8 or 0))*dz
M=M*({0.35,1,1.4+(bj.FAST[c.wx]-1.4)*dz})[e]end
M=M*(1+z(0,c.z-40)/50)*(1.15-W.craftLevel(a.person,K and K.craftId or 19)/160)
return P(E(M*(c.q or 1)),1,85)end
end,
[30]=function(H,cm,b,D,y,ec,a,n,P,p,bb,z,N,E,bM,bR)
return function(e)local c=D.cur
if not c or c.ev or c.fin then return false end
if c.broken then a.err=b(false,'First mend the vehicle.');return false end
return H.tx(function()local h,f=bM(c),a.person
local i=c.q or 1;c.sp=e
local j,cR=D.minutes(c,e),D.risk(c,e)c.msg=nil
c.late=c.late+j-(c.q and c.hrs*60/c.n*1.04 or E(c.hrs*60/c.n*1.04));c.used=c.used+j;c.clock=c.clock+j/60
c.z=c.z+(c.m=='plane'and 5 or({6,7,10})[e]*i)+(h.night and 5*i or 0)if c.m=='plane'then c.fuel=c.fuel-E(86/c.n*(1-c.wind[e]*0.1)*(e==3 and 1.12 or 1))
elseif c.m=='train'and a.year<1956 then
c.st=c.st-({10,18,30})[e]*i-N(12,h.hill*5*i)if c.st<=0 then c.st=35;c.late=c.late+30;c.used=c.used+30;c.msg=b(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else c.fuel=c.fuel-(c.q and 92/c.n*({0.8,0.95,1.15})[e]or E(80/c.n*({0.85,1,1.4})[e]))end
if c.fuel<=0 then
c.fuel=25
if c.m=='plane'then c.late=c.late+90;c.load=z(0,c.load-40);c.used=c.used+90;c.msg=b(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else c.late=c.late+40;c.used=c.used+40;c.msg=b(false,'Out of petrol. Forty minutes on foot with a can to a village and back.')end
end
if p(100)<=cR then
local bc=p(3)if c.q and c.m~='train'and a.Fix and c.i<c.n and p(100)<=55 then a.Fix.breakdown(c)else
c.msg=(c.msg and c.msg..' 'or'')..y(ec[c.m][bc])bb(c,12+p(18));c.load=z(0,c.load-5-p(14))if p(100)<=7 then D.crash(c)end
end
end
if not f.alive then return true end
if c.m=='bus'and h.town and not c.q then local q=p(9)-4;c.pax=P(c.pax+q,2,40)end
if c.q and c.m=='bus'and D.here(c)and c.stop~=c.i and not(c.i>1 and n.S(c.path[c.i+1])==n.S(c.path[c.i]))then
c.load=z(0,c.load-12);c.msg=(c.msg and c.msg..' 'or'')..b(false,'You passed the stop. Three wanted to get off and now tell everyone so.')
end
c.i=c.i+1
if c.i>c.n then
c.i=c.n;c.over=1
if c.m=='train'then c.fin={w=p(3),s=p(3),wx=c.wx}elseif c.m=='plane'then c.fin={w=p(4),g=1}else D.arrive()end
return true
end
bR(c)local r=c.q and D.here(c)if r and r~=c.seen then c.seen=r;c.msg=(c.msg and c.msg..' 'or'')..b(false,'You drove into ')..n.title(n.Cities()[r])..(c.m=='train'and'.'or b(false,'. There is a filling station here.'))end
if not c.broken and p(100)<=55*i then
local av=#cm[c.m];local w=p(av);if w==c.last then w=w%av+1 end
c.ev=w;c.last=w
end
return true
end)end
end,
[31]=function(H,b,D,a,P,p,cD,z,N)
return function()local c=D.cur
if not c or c.ev or c.fin then return false end
local r=c.q and D.here(c)if c.z<10 and not(r and c.m=='bus'and c.stop~=c.i)then a.err=b(false,'You are not tired yet, and nobody gets off here.');return false end
return H.tx(function()c.z=z(0,c.z-22);cD(c,{t=r and c.m=='bus'and 8 or 15})c.msg=b(false,'You stood a while. Your legs remembered what they are for.')if r and c.m=='bus'and c.stop~=c.i then local aP,dr=p(5),p(6);c.stop=c.i;c.pax=P(c.pax-aP+dr,2,40);c.load=N(100,c.load+6);c.msg=b(false,'A stop. Got off: ')..aP..b(false,', got on: ')..dr..'.'end
return true
end)end
end,
[32]=function(H,b,D,a,cD)
return function()local c=D.cur
if not D.here(c)then a.err=b(false,'Petrol is sold only in towns. Drive on to the next one.');return false end
if c.fuel>92 then a.err=b(false,'The tank is full.');return false end
if a.person.cash<2 then a.err=b(false,'You need $2.');return false end
return H.tx(function()a.person.cash=a.person.cash-2;c.fuel=100;cD(c,{t=8});c.msg=b(false,'A full tank. The man wiped the windscreen and asked how things are where you come from.');return true end)
end
end,
[33]=function(H,b,D,a,P,p,bb,z,N,E)
return function(e)local c=D.cur;local V=c.fin
local aj=P(4-E((V.w+V.s+(V.wx>1 and 2 or 0))/2.4),1,3)return H.tx(function()c.fin=nil
if e==aj then c.load=N(100,c.load+6);c.msg=b(false,'You stopped door to door. The stationmaster saluted.')elseif e<aj then bb(c,8);c.msg=b(false,'You braked early and crept to the platform before the band.')
else c.load=z(0,c.load-22);c.msg=b(false,'You overshot the platform by two carriages. The suitcases went on foot.');if e-aj>1 and p(12)==1 then D.crash(c)end end
if a.person.alive then D.arrive()end
return true
end)end
end,
[34]=function(H,b,D,a,p,z,N)
return function(e)local c=D.cur;local V=c.fin
return H.tx(function()if e==5 then
if c.fuel<12 then a.err=b(false,'Not enough petrol for another circle.');return false end
c.fuel=c.fuel-10;c.late=c.late+8;V.w=p(4);return true
end
c.fin=nil
local du=(e-V.w)%4
if du==0 then c.load=N(100,c.load+8);c.msg=b(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif du==2 then c.load=z(0,c.load-25);c.msg=b(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if p(100)<=5 then D.crash(c)end
else c.load=z(0,c.load-10);c.msg=b(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if a.person.alive then D.arrive()end
return true
end)end
end,
[35]=function(W,ao,b,d0,D,y,cq,a,n,P,J,z,N,v,E)
return function()local c,K,f=D.cur,ao.current,a.person
local cz=c.back and c.h or c.to
local cI=z(1,E(c.used/60))if c.q and c.plan then c.late=E(c.used-c.plan)end
if K then K.leaveUntil=v()+J(cI/12)+6 end
f.energy=z(8,f.energy-E(c.z*0.7))
c.at=1;c.over=nil;c.used=0;c.late=E(c.late);c.load=E(c.load)if c.q and c.m~='train'then c.fuel=100;if not c.back then c.msg=(c.msg and c.msg..' 'or'')..b(false,'They filled the tank at the terminus.')end end
D.quiet=true
local Y=cq.ride(cI,'ride',n.Cities()[cz].cells[1])D.quiet=nil
if not Y or not f.alive then D.cur=nil;return end
D.km=D.km+c.d*10
if not c.back then
c.z=0;a.Items.syncHousing()a.screen='run'return
end
local bG,m=c.late+(c.out or 0),3
if bG>10 then m=m-1 end;if bG>45 then m=m-1 end;if bG>120 then m=m-1 end;if c.load<75 then m=m-1 end;if c.load<45 then m=m-1 end
if c.m=='call'then m=c.stars and z(0,c.stars-(m<2 and 1 or 0))or 0 end
m=z(0,m)local ax=E(c.pay*({0.2,0.6,1,1.35})[m+1])D.n=D.n+1;D.best=z(D.best,c.d*10)f.cash=f.cash+ax
local h=({b(false,'The run went badly.'),b(false,'You got there, and that will do.'),b(false,'A good run.'),b(false,'A run like clockwork.')})[m+1]
h=h..' '..(bG>5 and b(false,'Minutes late: ')..bG or b(false,'On time'))..'. '..y(d0[c.m])..': '..c.load..'%. '..b(false,'Run money ')..a.dollars(ax)..'.'if K then
K.leaveUntil=0;K.shiftsDone=N(6,(K.shiftsDone or 0)+P(E(cI*2/8),1,4));K.lastShiftDay=v()
local aF=1+m;W.gainCraft(f,K.craftId or 19,aF);h=h..' '..W.craftName(K.craftId or 19)..' +'..aF..'.'end
if D.n%6==0 and D.n<=18 then h=h..b(false,' You are trusted with longer runs.')end
a.log(b(false,'Run'),n.title(n.Cities()[c.to])..'. '..h)
D.cur=nil;D.last=(c.msg and c.msg..' 'or'')..h
a.Items.syncHousing();a.screen='run'end
end,
[36]=function(H,b,D,a,p,z,cV,bR)
return function()local c,f=D.cur,a.person
if not c or not c.at then return false end
if f.energy<30 then a.err=b(false,'Sleep first: you need 30 energy.');return false end
if(a.hour or 8)>16 then a.err=b(false,'They will not let you out at night. In the morning.');return false end
return H.tx(function()local i={};for e=#c.path,1,-1 do i[#i+1]=c.path[e]end
c.path,c.back,c.at,c.i,c.clock,c.fuel,c.z,c.st,c.msg,c.ev,c.seen,c.stop=i,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
c.out=c.q and z(0,c.late)or nil;cV(c)if c.pax then c.pax=5+p(16)end
bR(c);a.screen='run'return true
end)end
end,
[37]=function(bj,a,n,J,z,N)
return function(c)local eH=a.oy;a.oy=0
local aA=c.at and#c.path or N(#c.path,J((c.i-(c.over and 0 or 1))*(#c.path-1)/c.n)+1)
local dy=n.travel(c.path,aA,c.m=='plane')local l,d=dy(c.path[aA])if c.m=='plane'then
local ab,Z=dy(c.path[#c.path]);local u=z(1,((ab-l)^2+(Z-d)^2)^0.5)for e=34,N(u,420),22 do local k,C=l+(ab-l)*e/u,d+(Z-d)*e/u;local w,V=k+(ab-l)*12/u,C+(Z-d)*12/u
if k>2 and k<478 and w>2 and w<478 and C>90 and C<425 then for i=-1,1 do a.line(k,C+i,w,V+i)end end end
end
if c.wx and not c.at then bj.paint(c.q and c.wx or c.wx,86,428)end
a.cut(l-30,d-21,60,36);a.box(l-30,d-21,60,36);a.box(l-29,d-20,58,34);a.pic(c.m,l,d-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=eH
end
end,
[38]=function(H,dN,bq,cm,dQ,ao,b,D,d3,d6,bj,y,a,n,ed,aM,db,J,cE,bb,z,E,eQ,bM)
return function()local c,K=D.cur,ao.current
if not c then
local j=D.mode()if not j then a.screen='jobs';return end
a.header(j=='call'and b(false,'Calls to the villages')or b(false,'Runs'),b(false,'leave in the morning · runs ')..D.n..b(false,', km ')..D.km)local d=80
if D.last then d=a.wrap(D.last,d,444,24,7)+12 end
local as=D.offers()if#as==0 then a.wrap(j=='plane'and b(false,'There are no other airfields yet.')or b(false,'Nowhere to go: no town is linked with this one.'),d,444,26)end
for e,F in ipairs(as)do
a.card(8,d,464,96,function()D.last=nil;D.start(F)end)a.bold(18,d+8,n.title(n.Cities()[F.to]),290,22);a.bold(330,d+8,a.dollars(F.pay),110,22)a.text(18,d+40,F.d*10 ..b(false,' km · hours one way ')..F.h,430,18)
a.text(18,d+66,j=='call'and y(dN[K.craftId])or j=='lorry'and b(false,'load: ')..y(bq[F.g])or j=='train'and b(false,'a passenger train')or j=='bus'and b(false,'with stops on the way')or b(false,'passengers and mail'),430,17)
a.text(446,d+34,'›',20,24)d=d+104
end
if d<560 then a.wrap(j=='call'and b(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or b(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),d+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not c.at and not c.ev and not c.fin and a.Rules.gate('run')then return end
local cz=c.back and c.h or c.to
eQ(c)a.header(n.title(n.Cities()[c.back and c.to or c.h])..' - '..n.title(n.Cities()[cz]),c.at and b(false,'arrived')or db(c)..' · '..y(ed[c.wx])..b(false,' · km left ')..c.d*10-J(c.d*10*(c.i-1)/c.n))
if c.at then
a.wrap((c.msg and c.msg..' 'or'')..b(false,'You are in ')..n.title(n.Cities()[c.to])..(c.late>5 and b(false,', minutes late: ')..c.late or b(false,', on time'))..'. '..b(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if c.todo and a.Hands then a.btn(8,548,464,60,b(false,'Get to work'),function()if a.person.energy<15 then a.err=b(false,'Rest first: you need 15 energy.')else H.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,b(false,'The run home'),c.todo and function()a.confirm(b(false,'Leave without doing the work?'),b(false,'They waited for you. Such a trip is hardly paid.'),D.home,b(false,'Leave'))end or D.home)
a.btn(244,616,228,62,b(false,'Look round the town'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if c.q then
local q,de=D.spare(c),c.t0+c.plan/60
a.text(16,418,b(false,'Due ')..db({clock=de})..(de>=24 and b(false,' tomorrow')or'')..(q>=0 and b(false,' · to spare: ')or b(false,' · late by: '))..aM(q),300,17)
else a.text(16,418,c.late>5 and b(false,'Late, min: ')..E(c.late)or c.late<-5 and b(false,'Early, min: ')..-E(c.late)or b(false,'On schedule'),220,17)end
if c.pax then a.text(c.q and 324 or 246,418,b(false,'On board: ')..c.pax,c.q and 142 or 220,17)elseif c.m=='lorry'then a.text(324,418,y(bq[c.back and c.g%#bq+1 or c.g]),142,17)end
local cU=c.m=='train'and a.year<1956
cE(16,440,c.m=='lorry'and b(false,'Load is whole')or c.m=='train'and b(false,'Order')or b(false,'Content'),c.load)cE(246,440,cU and b(false,'Steam')or b(false,'Fuel'),cU and c.st or c.fuel)
cE(16,460,b(false,'Tiredness'),c.z)a.line(14,482,466,482)local d=488
if c.msg and not c.fin then d=a.wrap(c.msg,d,444,19,3)+4 end
if c.broken and a.Fix then return a.Fix.panel(c,d,'run')end
if c.ev then
local w=cm[c.m][c.ev]d=a.wrap(y(w[1]),d,444,22,4)+8
for e=1,2 do a.btn(8,652+(e-1)*62,464,58,y(w[e+1][1]),function()D.answer(e)end)end
return
end
if c.fin then
local V=c.fin
if c.m=='train'then
d=a.wrap(b(false,'The platform is ahead. The train is ')..y(({{false,'light'},{false,'usual'},{false,'heavy'}})[V.w])..b(false,', the speed is ')..y(({{false,'low'},{false,'middling'},{false,'full'}})[V.s])..b(false,', the rails are ')..(V.wx>1 and b(false,'wet')or b(false,'dry'))..b(false,'. The heavier, faster and wetter, the earlier one brakes.'),d,444,24,5)+10
for e,q in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do a.btn(8,594+(e-1)*60,464,56,y(q),function()D.brake(e)end)end
else
d=a.wrap(b(false,'The strip is below. The wind blows ')..y(d3[V.w])..b(false,'. One lands into the wind: point the nose where it comes from.'),d,444,24,4)+10
d=586
for e,q in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do a.btn(8+(e-1)%2*236,d+J((e-1)/2)*62,228,56,y(q),function()D.land(e)end)end
a.btn(8,d+124,464,54,b(false,'Circle again · fuel -10'),function()D.land(5)end)
end
return
end
local h=bM(c)local k={}if h.hill>0 then k[#k+1]=b(false,'hills')end
if h.wood>0 then k[#k+1]=b(false,'forest')end
if h.water>0 then k[#k+1]=b(false,'water')end
if h.river and c.m~='plane'then k[#k+1]=b(false,'a bridge')end
if h.night then k[#k+1]=b(false,'night')end
if h.town and h.town~=D.here(c)then k[#k+1]=b(false,'the town of ')..n.title(n.Cities()[h.town])end
if c.q then d=a.wrap(b(false,'Weather: ')..bj.ahead(c.sky,c.i)..'.',d,410,21,2)end
if d<570 then d=a.wrap(b(false,'Ahead: ')..(k[1]and table.concat(k,', ')or b(false,'an even road'))..'.',d,410,21,1)+4 end
d=606
for e=1,3 do
local l=8+(e-1)*156
a.card(l,d,152,96,function()D.go(e)end)a.bold(l+4,d+8,y((c.m=='plane'and dQ or d6)[e]),144,20,true)a.text(l+4,d+38,c.m=='plane'and(c.wind[e]>0 and b(false,'tail wind ')..c.wind[e]or c.wind[e]<0 and b(false,'head wind ')..-c.wind[e]or b(false,'calm'))or z(1,E(D.minutes(c,e)))..b(false,' min'),144,16,true)
a.text(l+4,d+66,b(false,'risk ')..D.risk(c,e)..'%',144,17,true)end
d=d+104
local x=c.q and 152 or 228
a.btn(8,d,x,56,b(false,'Stop'),D.halt)if cU then a.btn(c.q and 164 or 244,d,x,56,b(false,'Coal'),function()H.tx(function()c.st=c.st+26;c.z=c.z+4*(c.q or 1);if c.st>100 then c.st=70;bb(c,10);c.load=z(0,c.load-6);c.msg=b(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif c.m~='plane'then a.btn(c.q and 164 or 244,d,x,56,D.here(c)and b(false,'Petrol · $2')or b(false,'Petrol'),D.fill)end
if c.q then a.btn(320,d,152,56,b(false,'Drive on'),D.onward)end
a.Rules.mark('run',440,566)end
end,
[39]=function(ap,aR,W,ao,b,y,a,p,z,N,v,E)
return function(at,e3)local c,f,K=aR.cur,a.person,ao.current
c.stars,c.text=at,e3
a.Odds.xp(2+at*3)if c.gig then c.gain=a.Gigs.done(c,at);return end
local bd=a.Runs and a.Runs.cur
if bd and bd.at and bd.todo then bd.todo,bd.stars=nil,at end
if#aR.log<4 and(at==3 and p(2)==1 or at==0 and p(3)==1)then aR.log[#aR.log+1]={k=c.k,s=at,d=v()+15+p(40)}end
local h=''aR.n=aR.n+1;if at==3 then aR.three=aR.three+1 end
if K then
local ax=at>0 and z(1,E(K.weeklyPay*({0.04,0.09,0.16})[at]))or 0
if ax>0 then f.cash=f.cash+ax;h=b(false,'Extra pay ')..a.dollars(ax)..'. 'end
local aF=({1,1,2,4})[at+1];W.gainCraft(f,K.craftId or 3,aF);h=h..W.craftName(K.craftId or 3)..' +'..aF..'. 'if at==0 then f.stress=N(100,(f.stress or 0)+8);h=h..b(false,'Stress +8. ')end
if at==3 then
f.mood=N(100,(f.mood or 60)+8)if a.Politics then a.Politics.addFame(K.cid,2)end
h=h..b(false,'People talk of you. ')if aR.three%5==0 then f.hasRec=true;h=h..b(false,'The boss wrote you a reference. ')end
end
end
c.gain=h
a.log(b(false,'Work'),y(ap[c.k].name)..': '..({b(false,'a failure'),b(false,'it will do'),b(false,'well done'),b(false,'brilliant')})[at+1]..'.')end
end,
[40]=function(bU,bV,aM,p,J,cg)
return function(c,aY)c.w,c.h=aY==1 and 4 or 5,aY==3 and 5 or 4
local x,O=c.w,c.h
local ad
for X=1,60 do
local aA,bg,ak=1,{[1]=true},{1}
while aA~=x*O do
local F={}for u=1,4 do local l,d=(aA-1)%x+bU[u],J((aA-1)/x)+bV[u];if l>=0 and l<x and d>=0 and d<O and not bg[1+l+d*x]then F[#F+1]=1+l+d*x end end
if#F==0 then break end
aA=F[p(#F)];bg[aA]=true;ak[#ak+1]=aA
end
if aA==x*O and(not ad or aM(#ak-(x+O+1))<aM(#ad-(x+O+1)))then ad=ak end
end
ad=ad or(function()local i={};for l=1,x do i[l]=l end;for d=2,O do i[#i+1]=d*x end;return i end)()local j={}for I=1,x*O do j[I]=({5,3,3,7,5})[p(5)]end
local function b4(k,C)local w=C-k;return w==1 and 2 or w==-1 and 4 or w==x and 3 or 1 end
for e,I in ipairs(ad)do
local k=e==1 and 4 or b4(I,ad[e-1]);local C=e==#ad and 2 or b4(I,ad[e+1])
j[I]=(1<<(k-1))|(1<<(C-1))end
local aj=0
for I=1,x*O do local q=p(4)-1;local e4=j[I];j[I]=cg(e4,q)end
for X,I in ipairs(ad)do for q=0,3 do local k=j[I];local e=X;local eI=e==1 and 4 or b4(I,ad[e-1]);local eJ=e==#ad and 2 or b4(I,ad[e+1]);if cg(k,q)==(1<<(eI-1))|(1<<(eJ-1))then aj=aj+q;break end end end
c.m,c.need,c.n=j,aj,0
end
end,
[41]=function(ap,b,a,aS,ar,J,N,cg)
return function(c,d)local dl=ap.pipes.lit(c)local h=J(N(420/c.w,440/c.h));local c_=J(240-h*c.w/2)a.text(16,d,b(false,'Turns: ')..c.n..b(false,' · a master needs ')..c.need,448,18);d=d+32
a.ink(c_-16,d+h/2-5,16,11);a.ink(c_+h*c.w,d+h*(c.h-0.5)-5,16,11)for I=1,c.w*c.h do
local l,ck=c_+(I-1)%c.w*h,d+J((I-1)/c.w)*h
a.box(l,ck,h,h)local by,bz,r=l+h/2,ck+h/2,7
for u=1,4 do if c.m[I]&(1<<(u-1))~=0 then
local cw,a2=u==4 and l or u==2 and by or by-r,u==1 and ck or u==3 and bz or bz-r
local cv,cu=u%2==0 and h/2 or r*2,u%2==1 and h/2 or r*2
a.ink(cw,a2,cv,cu);if not dl[I]then if u%2==0 then a.cut(cw,a2+3,cv,cu-6)else a.cut(cw+3,a2,cv-6,cu)end end
end end
if dl[I]then a.ink(by-10,bz-10,20,20)else a.ink(by-10,bz-10,20,20);a.cut(by-7,bz-7,14,14)end
a.hit(l,ck,h,h,aS(function()c.m[I]=cg(c.m[I],1);c.n=c.n+1
local X,Y=ap.pipes.lit(c)if Y then ar(c.n<=c.need+3 and 3 or c.n<=c.need*2+4 and 2 or 1,b(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
end,
[42]=function(ao,b,d2,y,ea,a,aS,p,ar,J,z)
return function(c,d)local K=ao.current;local r=ea[d2[K and K.craftId or 3]or 3]a.bold(16,d,b(false,'Wanted ')..c.size..b(false,' mm, now ')..c.size+c.over,448,22)
a.text(16,d+30,b(false,'Passes left: ')..c.max-c.n,448,18);d=d+66
local F,x=a.oy,40+c.over*1.7
a.ink(20,d+20,34,170);a.cut(26,d+30,8,150);a.ink(54,d+78,14,54)a.box(68,d+105-x,300,x*2);a.box(69,d+106-x,298,x*2-2)for e=0,7 do a.line(80+e*36,d+105-x,72+e*36,d+105+x)end
for e=0,18 do a.ink(68+e*16,d+64,9,2);a.ink(68+e*16,d+145,9,2)end
a.g:polyline({368,d+105-J(x)+F,386,d+85-J(x)+F,440,d+85-J(x)+F,440,d+105-J(x)+F,368,d+105-J(x)+F})a.text(372,d+52,b(false,'to'),60,16)d=d+226
if c.msg then a.text(16,d,c.msg,448,19,true)end
d=d+34
local cS=({3,2,1})[c.a]local a9={{9,3+cS},{4,cS-1>0 and cS-1 or 1},{1,0}}for e=1,3 do
local l=8+(e-1)*156
a.btn(l,d,152,92,'',aS(function()local k,C=a9[e][1],a9[e][2];local dd=z(1,k-C+p(C*2+1)-1)c.over=c.over-dd;c.n=c.n+1;c.msg=b(false,'Taken off ')..dd..b(false,' mm')
if c.over<0 then
if c.over==-1 then ar(1,b(false,'A millimetre too thin. They took the part, but made a face.'))else ar(0,b(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif c.over==0 then ar(3,b(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif c.n>=c.max then ar(c.over<=2 and 2 or c.over<=6 and 1 or 0,b(false,'The tool is blunt. Millimetres over: ')..c.over..'.')end
end))a.text(l+4,d+12,y(r[e]),144,16,true);a.bold(l+4,d+50,a9[e][2]==0 and'1'or z(1,a9[e][1]-a9[e][2])..'-'..a9[e][1]+a9[e][2],144,22,true)end
a.btn(8,d+106,464,58,b(false,'Hand it in as it is'),aS(function()ar(c.over<=1 and 3 or c.over<=3 and 2 or c.over<=8 and 1 or 0,b(false,'Handed in. Millimetres over: ')..c.over..'.')end))
end
end,
[43]=function(b,ep,ar,eD)
return function(c,eY,q)local i=c.q[c.i];local aj=i[2]-i[1]if eY~=aj then c.bad=c.bad+1;c.note=b(false,'Last buyer: wrong, it should be ')..eD(aj)..'.'else c.more=c.more+q-ep(aj);c.note=b(false,'The last buyer is content.')end
c.put={};c.i=c.i+1
if c.i>3 then c.i=3;ar(c.bad==0 and(c.more<=1 and 3 or 2)or c.bad==1 and 1 or 0,c.bad==0 and b(false,'The queue melted away. Even the lapdog bowed.')or b(false,'You counted it together, aloud, with the whole shop.'))end
end
end,
[44]=function(ao,b,dZ,cp,y,a,aS,ar,J)
return function(c,d)local K=ao.current;local s=not c.gig and K and K.craftId==23 and cp or dZ
if not c.go then
d=a.wrap(s==cp and b(false,'The film tore. Join the pieces like this:')or b(false,'The waiter said it in one breath:'),d,444,26)+12
for e,I in ipairs(c.s)do a.bold(60,d+(e-1)*46,e..'. '..y(s[I]),380,26)end
a.btn(8,600,464,70,b(false,'Got it'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',aS(function()c.go=1 end));return
end
a.text(16,d,b(false,'What was number ')..#c.put+1 ..'?',448,21);d=d+36
for e=1,#c.s do a.box(8+(e-1)*77,d,72,40);if c.put[e]then a.text(10+(e-1)*77,d+12,y(s[c.put[e]]),68,14,true)end end
d=d+60
for I=1,9 do a.btn(8+(I-1)%3*156,d+J((I-1)/3)*92,152,84,y(s[I]),aS(function()c.put[#c.put+1]=I
if#c.put==#c.s then
local Y=0;for e=1,#c.s do if c.s[e]==c.put[e]then Y=Y+1 end end
local a6=#c.s-Y
ar(a6==0 and 3 or a6==1 and 2 or a6==2 and 1 or 0,a6==0 and b(false,'Word for word. Somebody at the third table wept with pleasure.')or s==cp and b(false,'The wedding came before they met. The hall decided it was art.')or b(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
end,
[45]=function(p,dH)
return function(c,aY)for X=1,400 do
c.s={}for e=1,4 do local r=p(aY==1 and 2 or 3);local k=p(4);local C=k%4+1;if r==2 and p(2)==1 then k=e end;c.s[e]={r,k,C}end
c.n=p(2)==1 and 1 or aY==1 and 3 or p(3)local a4,dJ=0,0
for m=1,4 do if dH(c,m)==c.n then a4=a4+1;dJ=m end end
if a4==1 then c.who=dJ;break end
end
if not c.who then c.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};c.n=2;c.who=1;for m=1,4 do if dH(c,m)==2 then c.who=m end end end
c.lives=2;c.loot=p(4)end
end,
[46]=function(b,dX,y,a,cr,aS,ar)
return function(c,d)d=a.wrap(b(false,'Missing: ')..y(dX[c.loot])..b(false,'. Told the truth: ')..c.n..b(false,' of 4.'),d,444,26,3)+14
for e=1,4 do
local h=c.s[e]a.card(8,d,464,92,aS(function()if e==c.who then ar(c.lives==2 and 3 or 1,b(false,'It all fits. The guilty one sighed and asked where you had been before.'))
else c.lives=c.lives-1;if c.lives==0 then ar(0,b(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else a.err=b(false,'It does not fit. One answer is left.')end end
end))a.bold(20,d+12,y(cr[e]),430,20)local k,C=y(cr[h[2]]),y(cr[h[3]])a.text(20,d+48,h[1]==1 and b(false,'"Guilty: ')..a.lower(k)..b(false,'"')or h[1]==2 and(h[2]==e and b(false,'"It was not me"')or b(false,'"Certainly not: ')..a.lower(k)..b(false,'"'))or b(false,'"Either ')..a.lower(k)..b(false,' or ')..a.lower(C)..b(false,'"'),440,19)
d=d+100
end
a.text(16,d+4,b(false,'Tap the guilty one.'),448,18,true)end
end,
[47]=function(bU,bV,a,p,J)
return function(c,aY)local x,O=5,aY==1 and 4 or 5
local ad
for e=1,60 do
a.pause(2)local bv,q={},(aY==1 and 2 or 3)+p(2)-1
for i=1,q do local l,d
if i<=(aY==1 and 1 or 2)then l,d=p(x-2),p(O-2)else l,d=p(x)-1,p(O)-1 end
bv[1+l+d*x]=true end
local b5,cM=0,0;for K=1,x*O do if not bv[K]then b5=b5+1;if((K-1)%x+J((K-1)/x))%2==1 then cM=cM+1 end end end
local b3=b5-cM*2
if b3>1 or b3<-1 then goto again end
local bf;repeat bf=p(x*O)until not bv[bf]and(b3==0 or((bf-1)%x+J((bf-1)/x))%2==(b3>0 and 0 or 1))local ak,bg,b_={bf},{[bf]=true},2500
local function eg(K)local j=0;local l,d=(K-1)%x,J((K-1)/x)
for u=1,4 do local k,C=l+bU[u],d+bV[u];local w=1+k+C*x;if k>=0 and k<x and C>=0 and C<O and not bv[w]and not bg[w]then j=j+1 end end;return j end
local function dI(aA)if#ak==b5 then return true end
b_=b_-1;if b_<=0 then return false end
if b_%150==0 then a.pause(1)end
local l,d,F=(aA-1)%x,J((aA-1)/x),{}for u=1,4 do local k,C=l+bU[u],d+bV[u];local w=1+k+C*x
if k>=0 and k<x and C>=0 and C<O and not bv[w]and not bg[w]then F[#F+1]={w,eg(w)*10+p(9)}end end
table.sort(F,function(f,i)return f[2]<i[2]end)for X,w in ipairs(F)do bg[w[1]]=true;ak[#ak+1]=w[1]
if dI(w[1])then return true end
bg[w[1]]=nil;ak[#ak]=nil end
return false
end
if dI(bf)then ad=ak;break end::again::end
ad=ad or{1,2,3,4,5,10,9,8,7,6}c.w,c.h,c.p,c.all,c.back=x,O,{ad[1]},#ad,0
c.free={};for I=1,x*O do c.free[I]=0 end;for X,I in ipairs(ad)do c.free[I]=1 end
c.best=ad
end
end,
[48]=function(b,a,aM,ar,J)
return function(c,I,eX,eo)local dh=c.p[#c.p]if#c.p>1 and I==c.p[#c.p-1]then c.p[#c.p]=nil;c.back=c.back+1;return end
if eX[I]then return end
if I==c.best[#c.best]and#c.p<c.all-1 then a.err=b(false,'This square only with the last step.');return end
local ej,ek=aM((I-1)%c.w-(dh-1)%c.w),aM(J((I-1)/c.w)-J((dh-1)/c.w))if ej+ek~=1 then a.err=b(false,'Only to the next square.');return end
c.p[#c.p+1]=I
if#c.p==c.all then ar(c.back<=2 and 3 or c.back<=10 and 2 or 1,eo and b(false,'The field lies as if combed. The rooks came to check and approved.')or b(false,'The block is done, and no dog was met twice.'))end
end
end,
[49]=function(ay,W,b,aL,au,y,G,a,n,p,bl,cL)
return function(Z,A)local h,r=y(Z),n.Cities()[A.cid]if h:find('{o}',1,true)then
local F
for X,i in ipairs(au.townPeople(A.cid))do if i.name~=A.name and(not F or p(2)==1)then F=i end end
G.other=F and F.name
h=h:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(k,C)return'{o} '..(F and F.fem and C or k)end):gsub('{o}',(F and bl(F.name)or b(false,'A neighbour')))
end
if h:find('{w}',1,true)then local F=cL(r);h=h:gsub('{w}',F and n.title(F)or b(false,'Faraway'))end
h=h:gsub('{h}',bl(a.person.name)):gsub('{m}',(ay.mayor(r):gsub('%%',''))):gsub('{r}',W.craftName(A.craftId)):gsub('{p}',r.items and r.items[1]and n.product(r,1)or'')
return aL.say({h,h},{f=A.fem,c=A.cid})end
end,
[50]=function(cn,G,ct,p)
return function(eM,A,e2)local l,a3,cs=ct(A),{},{}for X,i in ipairs(eM)do
local Z=type(i[1])=='table'and i[1]or i
local c=Z~=i and i[2]if not(c and not cn[c](l))and not(Z~=i and i[3]and i[3]~=e2)then
local x=Z[1]or Z[2]local O=#x*131+(x:byte(8)or 0)*7+(x:byte(-9)or 0)+(x:byte(14)or 0)local cb=false
for X,h in ipairs(G.seen)do if h==O then cb=true;break end end
cs[#cs+1]={Z,O}if not cb then a3[#a3+1]={Z,O};if c or(Z~=i and i[3])then a3[#a3+1]=a3[#a3]end end
end
end
local T=#a3>0 and a3 or cs
if#T==0 then return''end
local m=T[p(#T)]G.seen[#G.seen+1]=m[2]if#G.seen>60 then table.remove(G.seen,1)end
return G.fill(m[1],A)end
end,
[51]=function(ay,cn,az,b,G,a,n,ct,cL,v,al,E)
return function(A)local f,l,r=a.person,ct(A),n.Cities()[A.cid]
local T={}local function aN(bK,bC)T[#T+1]={bK,bC}end
if(f.illness or 0)>0 then aN('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(f.stress or 0)>60 then aN('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if f.energy<30 then aN('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not l.job then aN('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if l.m>=9 and a.Items and not a.Items.hasItem(17)and l.heat<12 then aN('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if f.housing=='none'then aN('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if f.cash>600 and not cn.boss(l)then aN('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if l.job and(f.tenure or 0)>=0 and not f.hasRec then aN('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local m=a.Goods.tip(A.cid);if m then aN(m,m)end end
local x=cL(r)if x then
local ax=E((ay.meanWeeklyWage(x)or 20)*(ay.econState(x).mult or 1))aN('«В городе '..x.ru..' платят около $'..ax..' в неделю. '..(x.now>0 and'Делают там: '..a.lower(n.product(x,1))..'».'or'Заводов нет, зато тихо».'),'"In '..x.en..' they pay about $'..ax..' a week."')
if al(A.slot,v(),2)==1 then az.record(x.id,'jobs',b(false,'about $')..ax..b(false,' a week'),A.name,false)end
end
local i=T[(v()+A.slot+#G.seen)%#T+1]G.seen[#G.seen+1]=-v()if#G.seen>60 then table.remove(G.seen,1)end
return b(i[1],i[2])end
end,
[52]=function(bT,dS,az,b,dT,dU,dV,d1,d4,d9,au,G,a,p,bk,bl,aC,bb,z,v,bc,al,E)
return function(A,aE)
local f=a.person
if f.energy<4 then a.err=b(false,'You are too tired to talk.');return false end
if not a.Week.spend(30)then return false end
f.energy=z(0,f.energy-3)local bQ,aD=A.tr,G.moodOf(A)local ae=dV[aE][bQ]
local e=aC(A)if G.last[e]==aE and ae>0 then ae=ae-1 end
G.last[e]=aE
if aE=='complain'and aD==4 then ae=3 elseif aD==4 and ae>1 then ae=ae-1 elseif aD==1 and ae==1 then ae=2 end
local a0=({[0]=-2,4,7,10})[ae]G.said=nil
if aE=='joke'then
local Y=p(100)<=30+(f.stats[5]or 5)*4+ae*9+(a.Goods and a.Goods.bonus('joke')or 0)G.said=bc(dS,A)G.line=bc(Y and dT or d4,A)a0=Y and 6+ae*2 or(aD==4 or ae==1)and-2 or 1
bk(f,Y and 7 or-2,Y and-6 or 2)elseif aE=='life'then
local q=G.known[e]or 0
if q<5 and A.trust>=d9[q+1]and(ae>0 or A.trust>=25)then
local dC=dU[q+1]G.known[e]=q+1
G.line=G.fill(dC[(al(A.cid*7+A.slot,40+q,#dC))],A)a0=9
elseif q>=5 then G.line=b(false,'You know this life almost by heart. It is still pleasant to listen.');a0=4
else G.line=bc(bT.life,A);a0=q==0 and 1 or 2 end
bk(f,3,-3)elseif aE=='advice'then G.line=G.advice(A);bk(f,2,-2)elseif ae==0 then G.line=bc(bT[aE],A);bk(f,-1,1)else
local ds=aE=='gossip'and a.Events and a.Events.news
if ds and p(4)==1 then G.line=b(false,'"Heard? ')..ds..b(false,'"')else G.line=bc(d1[aE],A,bQ)end
if aE=='complain'then bk(f,2,-9)else bk(f,4,-3)end
end
if a0<0 then bb(A,-a0)else
local X,bD=au.bond(A,E(a0*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not bD then a.err=b(false,'You have already grown closer today: the rest is just a pleasant talk.')end
end
if aE=='gossip'and ae>0 and G.other and p(8)==1 then
for X,c in ipairs(az.contacts)do if c.name==G.other and c.cid==A.cid then c.trust=z(0,(c.trust or 14)-3);G.said=b(false,'Word reached the person you discussed: ')..bl(c.name)..b(false,' -3 trust.')end end
end
G.other=nil
if p(5)<=2 and G.askDay[e]~=v()then G.askDay[e]=v();G.question(A)end
return a0
end
end,
[53]=function(cl,H,az,b,aL,G,a,P)
return function(A,e)local i=cl[G.ask or 0];local k=i and i[2][e]
if not k then return false end
local f,ai=a.person,k[4]if ai and(ai.cash or 0)<0 and f.cash<-ai.cash then a.err=b(false,'Not enough money.');return false end
return H.tx(function()local q,bQ=k[2],tostring(A.tr)if k[5]and k[5]:find(bQ,1,true)then q=q+3 end
if k[6]and k[6]:find(bQ,1,true)then q=q-4 end
local c=az.addContact(A.name,A.role,A.cid,0)c.trust=P((c.trust or 14)+q,0,100)local e_=ai and aL.fx(f,ai,{n=A.name,f=A.fem,c=A.cid})or''G.said=nil
G.line=G.fill(k[3],A)..' '..b(false,'Trust ')..(q>0 and'+'or'')..q..'. '..e_
G.ask=nil
return true
end)end
end,
[54]=function(W,b,au,G,a,z,v)
return function(A)local f=a.person
if f.energy<10 then a.err=b(false,'You need at least 10 energy.');return end
if f.learnDay==a.elapsed then a.err=b(false,'Enough lessons for today.');return end
if not a.Week.spend(60)then return end
f.learnDay=a.elapsed;f.energy=z(0,f.energy-7)local b9=W.gainCraft(f,A.craftId,A.trust>=55 and 3 or 2)local K=a.Jobs and a.Jobs.current
if K and K.craftId==A.craftId then K.weeklyPay=a.Jobs.effectivePay(f,K.basePay,A.craftId)end
au.bond(A,5)G.said=nil
G.line=W.craftName(A.craftId)..': '..(b9 or W.craftLevel(f,A.craftId))..'/100. '..({b(false,'"Remember it with your hands, not your head."'),b(false,'"Again. And again. Now it is almost not a shame."'),b(false,'"Who taught you that? Oh, I did, yesterday."'),b(false,'"Spoiled it? Good. It is educational damage."')})[v()%4+1]
end
end,
[55]=function(az,b,au,G,a,n,P,v)
return function(A)local f=a.person
if f.cash<4 then a.err=b(false,'You need $4.');return end
if not a.Week.spend(60)then return end
f.cash=f.cash-4;f.satiety=P((f.satiety or 50)+32,0,100);f.mood=P((f.mood or 60)+7,0,100)local X,bD=au.bond(A,13)
local dA=a.Items and a.Items.weeklyRoomRent(n.Cities()[A.cid])if dA then az.record(A.cid,'rent','$'..dA..b(false,'/wk'),A.name,false)end
G.said=nil
G.line=not bD and b(false,'Another lunch. Nice, but friendship does not grow twice a day.')
or({b(false,'You ate the soup in silence and argued about the compote.'),b(false,'You shared lunch and talked about how the town lives.'),b(false,'The cutlets were of different sizes. You got the bigger one.'),b(false,'"You pay? Then a pie as well."')})[v()%3+1]
end
end,
[56]=function(H,b,au,G,a,v)
return function(A)local f=a.person
if v()-(au.helpedDay[A.name]or-99)<14 then a.err=b(false,'This friend helped you recently. Wait a couple of weeks.');return end
H.tx(function()au.helpedDay[A.name]=v();f.hasRec=true
if f.cash<15 then f.cash=f.cash+12 end
a.log(b(false,'Friends'),A.name..b(false,' gave a recommendation.'))G.said=nil;G.line=b(false,'"Anything for a friend. I will put in a word for you." You have a recommendation.')
end)end
end,
[57]=function(H,az,b,G,a,P,J,aC,N,v,E)
return function(A,U)local ap,f=a.Goods,a.person
local e=aC(A)if v()-(G.gift[e]or-99)<7 then a.err=b(false,'One present a week, or it looks like a bribe.');return false end
local ae,cP=ap.liking(U,A.tr)
return H.tx(function()if not ap.take(U)then return false end
G.gift[e]=v()local q=ae==0 and-2 or N(18,E((5+cP^0.5*2)*(ae==2 and 1.4 or 0.8)))local c=az.addContact(A.name,A.role,A.cid,0)c.trust=P((c.trust or 14)+q,0,100)G.list,G.said=nil,nil
G.line=G.fill(ae==2 and{false,'"For me? How did you know!" The present goes to the best place, facing the guests.'}or ae==1 and{false,'"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
or{false,'"Oh... thank you." The present goes into a cupboard where others like it live.'},A)..' '..b(false,'Trust ')..(q>0 and'+'or'')..q..'.'if a.Family and a.Family.p and a.Family.p.n==A.name and q>0 then a.Family.p.love=P(a.Family.p.love+J(q/2),0,100)end
return true
end)end
end,
[58]=function(cl,b,d_,au,y,eb,G,a,P,J,es,aC,bH,eC,z,N)
return function()local A,f=au.selectedNpc,a.person
if not A or not f then a.screen='place';return end
A.trust=au.findTrust(A.cid,A.name);A.tr=A.tr or 1
local aD=G.moodOf(A)a.header(A.name,A.age..b(false,' y · ')..A.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,A,aD==1 and 1 or aD==4 and 2 or nil)a.bold(134,72,au.friendTier(A.trust),220,20);a.text(360,75,A.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,J(328*P(A.trust,0,100)/100),8)a.text(134,120,A.trait,332,18);a.text(134,145,b(false,'Today ')..y(d_[aD]),332,17)
a.text(134,170,A.place..b(false,' · known of their life: ')..(G.known[aC(A)]or 0)..'/5',332,16)local d=210
if G.said then d=a.wrap(G.said,d,448,22,3)+4 end
if G.line then d=a.wrap(G.line,d,448,25,G.said and 4 or 6)+4 end
if G.ask then
d=a.wrap(G.askText,z(d+4,300),448,26,5)+10
for e,k in ipairs(cl[G.ask][2])do a.btn(8,d,464,58,y(k[1]),function()G.answer(A,e)end);d=d+64 end
a.bottom(function()G.ask=nil end);return
end
if G.list then
local T=a.Goods.gifts()
a.bold(16,366,b(false,'What to give?'),448,20)if#T==0 then a.wrap(b(false,'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'),396,448,25)end
for e=1,N(8,#T)do local u=a.Items.def(T[e]);a.btn(8+(e-1)%2*236,396+J((e-1)/2)*58,228,52,b(u[2],u[3]),function()G.give(A,T[e])end)end
a.bottom(function()G.list=nil end);return
end
d=366
a.text(16,d-2,b(false,'Talk, half an hour:'),448,16)
for e,i in ipairs(eb)do a.btn(8+(e-1)%2*236,d+19+J((e-1)/2)*49,228,44,y(i[2]),function()G.say(A,i[1])end)end
d=d+219
local aI={{b(false,'Learn the trade'),bH},{b(false,'Lunch · $4, 1 h'),eC}}if a.Goods then aI[#aI+1]={b(false,'Give a present...'),function()G.list=true end}end
if A.trust>=55 then aI[#aI+1]={b(false,'Ask for help'),es}end
local bh=a.Family
if bh and bh.p and bh.p.n==A.name then aI[#aI+1]={b(false,'Family'),a.go('family')}elseif bh and bh.canCourt(A)then aI[#aI+1]={b(false,'Date · 2 h, $4'),function()bh.court(A)end}end
local x=#aI>4 and 152 or 228
local cN=#aI>4 and 3 or 2
for e,k in ipairs(aI)do a.btn(8+(e-1)%cN*(x+4+(cN==2 and 4 or 0)),d+J((e-1)/cN)*49,x,44,k[1],function()k[2](A)end)end
a.bottom(function()a.open('place',3)end)end
end,
[59]=function(ap,a,n,dm,z,cP,al,E)
return function(r,u)local m=ap[u[1]]if not m or not r then return cP(r,u)end
local j=1
if m.here then j=r.id and r.id%10==m.here and 0.8 or 1.45
else
j=dm(r,m)and 0.65 or 1+(al((r.id or 1)*53+u[1],8,31)-16)/100
if r.class==1 and not dm(r,m)then j=j*1.12 end
if m.south then j=j*(n.Z(r.cells[1])==3 and 0.6 or n.Z(r.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then j=j*a.Events.priceMult(r,u[1])end
return z(1,E(u[6]*j))end
end,
[60]=function(H,aB,_,ag,b,bs,a,n)
return function(g,U)local f,u,r=a.person,aB[U],n.Cities()[g]if not f or not u or not r or r.ghost or not ag.hasItem(U)then return false end
local aa=bs.swapActiveTown(g)local ax=_.payout(r,U)if(aa.cash or 0)<ax then return false,b(false,'Shop out of cash')end
return H.tx(function()if U==1 then f.rations=f.rations-1 elseif U==2 then f.meds=f.meds-1 elseif U==7 then f.tent=false
else _.take(U)end
f.cash=f.cash+ax;aa.cash=aa.cash-ax;aa.stock[U]=(aa.stock[U]or 0)+1;aa.dirty=true
return true
end)end
end,
[61]=function(H,aB,ay,ap,_,ag,az,b,aL,y,a,n,P,p,N,E)
return function(U)local f,m,u=a.person,ap[U],aB[U]if not m or m.k~='now'or(ag.bag[U]or 0)<=0 then return false end
if m.fx.satiety and f.satiety>=96 and not m.fx.mood then a.err=b(false,'You are full.');return false end
return H.tx(function()
_.take(U)local r=''if m.lottery then
local M=p(1000)local cZ=M<=2 and 250 or M<=12 and 40 or M<=50 and 10 or M<=143 and 3 or 0
r=cZ>0 and aL.fx(f,{cash=cZ,mood=cZ>=10 and 12 or 5},{})..b(false,' The number matched!')or aL.fx(f,{mood=-1},{})..' '..({b(false,'No luck. But the paper is good.'),b(false,'One digit short. As for everybody.'),b(false,'The ticket next to yours won.')})[p(3)]
else
r=aL.fx(f,m.fx,{})if m.risk and p(100)<=m.risk[1]then r=r..' '..aL.fx(f,m.risk[2],{})..' '..y(m.risk[3])end
if m.kids and a.Family then local q=0;for X,e in ipairs(a.Family.atHome())do e.bond=P(e.bond+m.kids,0,100);q=q+1 end;if q>0 then r=r..b(false,' The children are delighted.')end end
if m.guide then
local T,l,d={},n.xy(a.hero)for I,c in ipairs(n.Cities())do if not c.ghost and c.cells[1]and c.cells[1]~=a.hero and not az.visited[I]then local k,C=n.xy(c.cells[1]);T[#T+1]={math.abs(k-l)+math.abs(C-d),I}end end
table.sort(T,function(k,C)return k[1]==C[1]and k[2]<C[2]or k[1]<C[1]end)
for e=1,N(2,#T)do
local c=n.Cities()[T[e][2]]az.record(T[e][2],'jobs',b(false,'about $')..E((ay.meanWeeklyWage(c)or 20)*(ay.econState(c).mult or 1))..b(false,' a week'),b(false,'guidebook'),false)az.record(T[e][2],'rent','$'..ag.weeklyRoomRent(c)..b(false,'/wk'),b(false,'guidebook'),false)
r=r..(e==1 and b(false,' Noted: ')or', ')..n.title(c)end
if#T>0 then r=r..'.'end
end
end
_.line=b(u[2],u[3])..'. '..r
a.err=_.line
return true
end)end
end,
[62]=function(aB,c1,c3,ap,_,a,n,z,eE,al,E)
return function(g)local T,r,ca={},n.Cities()[g],eE()if not r or r.ghost then return T end
for e=1,r.class+1 do
local U=c3-1+al(g*41+e*17,ca+3,c1)for X=1,c1 do local m,u=ap[U],aB[U];if m.k=='keep'and m.n>=30 and not m.here and u[6]>=5 and a.year>=u[7]and not(u[10]and a.year>u[10]+25)then break end;U=U>=#aB and c3 or U+1 end
local aC=g..':'..ca..':'..U
if not _.sold[aC]then _.sold[aC]=nil;local cA;for X,F in ipairs(T)do cA=cA or F.id==U end;if not cA then T[#T+1]={id=U,key=aC,pr=z(1,E(aB[U][6]*(0.3+al(U+g,ca,20)/100))),dud=al(U*3+g,ca+1,100)<=22}end end
end
return T
end
end,
[63]=function(H,aB,ap,_,W,ag,b,bs,a,J,z)
return function(g,ab)local f,u,m=a.person,aB[ab.id],ap[ab.id]if f.cash<ab.pr then return false,b(false,'Not enough money')end
if(ag.bag[ab.id]or 0)>0 then return false,b(false,'You already have one.')end
if not m.home and not ag.canWear(ab.id)and(W.curWeight(f)+u[4]>W.maxWeight(f)or W.curVolume(f)+u[5]>W.maxVolume(f))then return false,b(false,'Does not fit in your bag.')end
return H.tx(function()f.cash=f.cash-ab.pr;_.sold[ab.key]=1
if m.home then local aa=bs.swapActiveTown(g);aa.locker[ab.id]=(aa.locker[ab.id]or 0)+(ab.dud and 0 or 1);aa.dirty=true
elseif not ab.dud then ag.bag[ab.id]=1;_.w[ab.id]=z(4,J(m.n/2))end
a.err=ab.dud and b(false,'At home it fell into parts, some of them spare. The seller is gone.')or m.home and b(false,'Bought and put in storage (Housing).')or b(false,'Lucky: it will serve a while.')
return true
end)end
end,
[64]=function(aB,ay,dO,ap,_,W,ag,b,bs,y,a,n,J)
return function()local g,r,f=n.S(a.hero),n.city(a.hero),a.person
if not g or not r then a.screen='place';return end
local aa=_.restock(bs.swapActiveTown(g))local eG=r.class==1 and not ay.has(r,19)a.header(eG and b(false,'From the neighbours')or b(false,'Shops'),b(false,'Bag ')..W.curWeight(f)..'/'..W.maxWeight(f)..b(false,' kg, ')..W.curVolume(f)..'/'..W.maxVolume(f)..b(false,' L · till $')..(aa.cash or 0))
local a2={{},{},{},{},{},{},{},{}}for X,u in ipairs(aB)do
if a.year>=u[7]and((aa.stock[u[1]]or 0)>0 and ag.sold(r,u[1])or ag.hasItem(u[1]))then local T=a2[_.dep(u[1])];T[#T+1]=u end
end
local eR=_.used(g)a2[8]=eR
_.d=_.d or 1
for e=1,8 do
local l,d=8+(e-1)%4*117,68+J((e-1)/4)*45
a.btn(l,d,113,41,y(dO[e])..' '..#a2[e],function()_.d=e;a.page=1 end)if e==_.d then a.ink(l+5,d+35,103,4)end
end
local as=a2[_.d]if#as==0 then
a.wrap(r.ghost and b(false,'Empty shelves: nothing gets delivered here.')or b(false,'Nothing here this month. New goods come on the first, and another town has other shelves.'),190,444,26)
end
local k,C=a.pager(634,#as,5)for e=k,C do
local d=162+(e-k)*93
a.card(8,d,464,88)if _.d==8 then
local ab=as[e];local u=aB[ab.id]a.bold(16,d+5,b(u[2],u[3]),300,19);a.text(318,d+7,b(false,'new $')..ag.localPrice(r,u),146,16,true)a.text(16,d+28,ag.note(ab.id),446,16)
a.text(16,d+58,b(false,'used, no promises'),320,16)a.btn(344,d+46,126,40,b(false,'Buy $')..ab.pr,function()local Y,j=_.buyUsed(g,ab);if not Y then a.err=j end end)else
local u=as[e];local U=u[1]local cO,cd,b6,m=ag.localPrice(r,u),aa.stock[U]or 0,ag.hasItem(U),ap[U]
local eZ=m and(cO<=u[6]*0.8 and b(false,' · cheap')or cO>=u[6]*1.25 and b(false,' · dear'))or''a.bold(16,d+5,b(u[2],u[3]),270,19)a.text(288,d+7,u[4]..b(false,' kg · ')..u[5]..b(false,' L')..eZ,178,16,true)a.text(16,d+28,ag.note(U),446,16)
local dj=b6 and m and m.n and _.w[U]a.text(16,d+58,(cd>0 and cd..b(false,' left')or'')..(dj and b(false,' wk ')..dj or b6 and(ag.worn(U)and b(false,' worn')or b(false,' owned'))or''),120,16)local dt=m and m.k=='now'if b6 and dt then a.btn(138,d+46,100,40,b(false,'Use'),function()_.use(U)end)
elseif cd>0 and not u[9]and not dt then
a.btn(138,d+46,100,40,b(false,'Store it'),function()local Y,aJ=ag.buy(g,U,true);a.err=Y and b(false,'Bought and put in storage (Housing).')or aJ
end)end
if b6 and not u[9]then a.btn(241,d+46,114,40,b(false,'Sell $').._.payout(r,U),function()local Y,aJ=ag.sell(g,U);a.err=not Y and(aJ or b(false,'Not bought here.'))or nil end)end
if cd>0 then a.btn(358,d+46,112,40,b(false,'Buy $')..cO,function()local Y,aJ=ag.buy(g,U,false);if not Y then a.err=aJ end end)end
end
end
a.bottom(a.go('place'))end
end,
[65]=function(H,o,a_,W,b,a,bt,b1,p,cK,v,bL,bN)
return function()if o.reh==v()then a.err=b(false,'Enough for today: the neighbours are knocking.');return false end
if bN(14)then return false end
if not bt.spend(120)then return false end
return H.tx(function()local f=a.person
o.reh=v();f.energy=f.energy-14
W.gainCraft(f,a_,bL()<50 and 2 or 1)o.tie=b1(o.tie+5+p(4));cK(1)for X,j in ipairs(o.m)do if p(3)==1 then j.s=b1(j.s+1)end end
a.err=#o.m==0 and b(false,'You played for two hours. The cat stayed to the end.')or b(false,'Harmony ')..o.tie..'.'return true
end)end
end,
[66]=function(H,o,a_,W,b,y,c6,c7,a,bt,P,p,v,E,bL,bN)
return function(e)if bN(18)then return false end
if o.wr and v()-o.wr<6 then a.err=b(false,'No words come. A new song in days: ').. 6-(v()-o.wr)..'.';return false end
if not bt.spend(180)then return false end
return H.tx(function()local f=a.person
f.energy=f.energy-18;o.wr=v()local r=y(c6[p(#c6)])..' '..y(c7[p(#c7)])local eT=math.abs((f.mood or 60)-55)/15+(f.stress or 0)/40
local i=P(E(1+bL()/16+(f.stats[4]+f.stats[6])/6+eT+p(4)-3),1,10)
if#o.songs>=8 then local x=1;for I,h in ipairs(o.songs)do if h.q<o.songs[x].q then x=I end end;table.remove(o.songs,x)end
o.songs[#o.songs+1]={t=r,k=e,q=i,h=0}W.gainCraft(f,a_,1)a.err='«'..r..'»: '..(i>=9 and b(false,'everyone fell silent, then asked to hear it again.')or i>=6 and b(false,'a good song.')or i>=4 and b(false,'it can be sung.')or b(false,'only mother will understand it.'))
a.log(b(false,'Music'),b(false,'A new song ')..'«'..r..'».')return true
end)end
end,
[67]=function(o,bW,y,a,al)
return function(g)local aP,bI={},a.year*12+a.current()for e=1,3 do
local h=g*71+e*13
local V=al(h,bI,2)==1
local q=y((V and{{false,'Olga'},{false,'Nina'},{false,'Rita'},{false,'Vera'}}or{{false,'Gleb'},{false,'Anton'},{false,'Mark'},{false,'Boris'}})[al(h,bI+3,4)])..' '..y(({{false,'Strauss'},{false,'Grom'},{false,'Lind'},{false,'Volt'},{false,'Bach'},{false,'Sokolik'}})[al(h,bI+4,6)])
local bF;for X,j in ipairs(o.m)do if j.n==q then bF=true end end
if not bF then aP[#aP+1]={n=q,f=V,i=al(h,bI+1,#bW),s=15+al(h,bI+2,60),h=70,c=g}end
end
return aP
end
end,
[68]=function(H,o,a7,aH,b,s,a,n,p,J,cJ,v,E,bN)
return function(e)local f,g=a.person,n.S(a.hero)if not g or n.Cities()[g].ghost then return false end
local O=aH[e]if#o.songs<2 then a.err=b(false,'You need at least two songs of your own.');return false end
if o.last[g]and v()-o.last[g]<3 then a.err=b(false,'The posters are still wet. Give the town a couple of days or go to another.');return false end
if(o.pop[g]or 0)<O[6]then a.err=b(false,'This hall wants a name people know: you need ')..O[6]..b(false,', you have ')..J(o.pop[g]or 0)..'.';return false end
if f.cash<O[3]then a.err=b(false,'The rent is ')..a.dollars(O[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b(false,'Too late: the public is asleep.');return false end
if bN(26)then return false end
return H.tx(function()
f.cash=f.cash-O[3]local i={};for I=1,5 do i[I]=p(#a7);for K=1,I-1 do if i[K]==i[I]then i[I]=i[I]%#a7+1 end end end
o.gig={c=g,k=e,i=1,q=i,p=0,n=s.crowd(g,e),hall=12+E(cJ()),air=70}a.screen='gig';return true
end)end
end,
[69]=function(H,o,bT,a_,dP,aH,W,b,s,y,a,n,bt,c8,b1,P,p,J,z,cK,v,E,eV)
return function(k)local m,f=o.gig,a.person
if not m or m.done then return end
H.tx(function()if k==5 then if m.big then a.err=b(false,'The big song has been played tonight.');return false end;m.big=true end
local O,bu,bo=s.effect(k)if m.air+bu<0 then m.say=b(false,'No strength left: you lost it halfway and finished on your feet.')elseif bo then m.say=y(dP[k])elseif O>4 then m.say=b(false,'Polite applause.')else m.say=y(bT[k])end
O=O+p(5)-3
m.hall=P(m.hall+O,0,100);m.air=P(m.air+bu,0,100);m.prev=k;m.p=m.p+(bo and 3 or 0)m.i=m.i+1
if m.i>5 then
local O=aH[m.k]local aW=P(m.hall/100,0,1)local cb=o.last[m.c]and v()-o.last[m.c]<28
local er=E(m.n*O[4]/100*(m.k==1 and aW*1.6 or 0.4+aW*0.8))
local bn=E(er/(1+#o.m*0.2))local aF=E(aW*(6+m.k*4)*(cb and 0.3 or 1)*(1-(o.pop[m.c]or 0)/160)-(aW<0.3 and 4 or 0))f.cash=f.cash+bn;f.energy=z(3,f.energy-26);f.mood=P((f.mood or 60)+E(aW*16-4),0,100);f.stress=P((f.stress or 0)+E(6-aW*14),0,100)
c8(m.c,aF);if aF>0 then eV(m.c,aF)end
o.last[m.c]=v();o.n=o.n+1;o.best=z(o.best,m.n);cK(aW>0.5 and 6 or-4)W.gainCraft(f,a_,2);for X,h in ipairs(o.songs)do h.h=b1(h.h+E(h.q*aW*O[2]^0.3/2))end
if a.Politics and aF>2 then a.Politics.addFame(m.c,J(aF/3))end
m.done,m.got,m.up,m.gr=true,bn,aF,aW
o.tour[m.c]=v()local q=0;for c,u in pairs(o.tour)do if v()-u>70 then o.tour[c]=nil else q=q+1 end end
if q>=5 then
o.tour={};o.tours=(o.tours or 0)+1
local dx=20+s.fame()*4;f.cash=f.cash+dx;m.tour=dx
for c in pairs(o.pop)do c8(c,5)end
if a.Past then a.Past.add(b(false,'A tour: five towns in one go.'))end
end
a.log(b(false,'Concert'),n.title(n.Cities()[m.c])..', '..a.lower(y(O[1]))..b(false,': public ')..m.n..', +'..a.dollars(bn)..'.')
bt.spend(180)end
return true
end)end
end,
[70]=function(H,o,b,a,n,a4,cJ,v,E)
return function()local h,f=a4(),a.person
if a.year<1900 then a.err=b(false,'Records are not invented yet. But songs are sung in the streets.');return false end
if#o.songs<4 then a.err=b(false,'A record needs four songs.');return false end
if o.rd and v()-o.rd<120 then a.err=b(false,'The last record is still warm. Days to the next: ').. 120-(v()-o.rd)..'.';return false end
if f.cash<60 then a.err=b(false,'The studio costs $60.');return false end
if n.city(a.hero).class<2 then a.err=b(false,'Only towns have a studio.');return false end
return H.tx(function()f.cash=f.cash-60;o.rd=v()local i=0;for X,l in ipairs(o.songs)do i=i+l.q end;i=i/#o.songs*0.5+cJ()*0.5
o.recs[#o.recs+1]={t=h.t,q=E(i*10),w=40}
if#o.recs>4 then table.remove(o.recs,1)end
a.err=b(false,'The record ')..h.t..b(false,' is out. It pays every week while people remember it.')a.log(b(false,'Music'),a.err);return true
end)
end
end,
[71]=function(a)
return function(I)local t=a.Pen
return function(Q,R,e)
if I==1 then t.limb(Q(4),R(70),0.8*e,Q(30),R(78),0.8*e,1);t.ball(Q(6),R(70),6*e,4,4*e);t.path({Q(0),R(84),Q(28),R(62)})elseif I==2 then t.ball(Q(-20),R(52),10*e,2,2.5*e);t.ball(Q(20),R(56),12*e,2,2*e);t.ball(Q(0),R(26),17*e,3);t.box(Q(-30),R(52),20*e,22*e);t.path({Q(20),R(56),Q(20),R(4)})
elseif I==3 then t.limb(Q(14),R(96),1.4*e,Q(14),R(54),1.6*e,1);t.shape({Q(4),R(58),Q(24),R(58),Q(22),R(42),Q(30),R(22),Q(22),R(4),Q(6),R(4),Q(-2),R(22),Q(6),R(42)},3,2)elseif I==4 then t.shape({Q(8),R(84),Q(30),R(84),Q(38),R(90),Q(38),R(76),Q(30),R(81),Q(8),R(81)},1);t.box(Q(14),R(82),10*e,6*e)
elseif I==5 then for i=-3,3 do t.path({Q(i*3),R(72),Q(i*3),R(50)})end;t.box(Q(-12),R(73),24*e,24*e);t.box(Q(-18),R(75),6*e,28*e);t.box(Q(12),R(75),6*e,28*e)elseif I==6 then t.box(Q(-26),R(44),52*e,5*e);for i=0,8 do t.path({Q(-24+i*6),R(44),Q(-24+i*6),R(39)})end;t.shape({Q(-28),R(39),Q(28),R(39),Q(28),R(4),Q(-28),R(4)},4)
elseif I==7 then t.ball(Q(12),R(80),2.6*e,1);t.path({Q(12),R(79),Q(12),R(2)});t.path({Q(13),R(79),Q(13),R(2)});t.path({Q(4),R(1),Q(20),R(1)})else t.limb(Q(6),R(54),1.2*e,Q(34),R(72),1.2*e,1);t.ball(Q(4),R(53),4*e,1);t.ball(Q(-3),R(50),9*e,3);t.ball(Q(8),R(56),7*e,3)end
end
end
end,
[72]=function(o,a,P,J,ew,N,E)
return function(d,m)local t=a.Pen
local q=1+#o.m;local dn=m and J((m.hall or 0)/25)or 1
d=d+a.oy
local b2=P(E((m and m.n or 8)^0.5*1.3),4,17)t.show('stage'..q..dn..b2..(m and m.i or 0),8,d,471,d+200,function()for aK=0,1 do for e=1,b2-aK do
local l=240+(e-(b2-aK+1)/2)*448/b2;local am=d+186-aK*13
if e*7%5<dn then local w=e%2==0 and 1 or-1;t.limb(l+w*8,am+12,3,l+w*13,am-17,2.5,1);t.ball(l+w*13,am-20,3,2)end
local cF=(e*5+aK)%4
if cF==0 then t.shape({l-14,am-3,l+14,am-3,l+14,am-5,l+8,am-5,l+7,am-12,l-7,am-12,l-8,am-5,l-14,am-5},1)elseif cF==1 then t.ball(l,am-9,4,1)end
t.ball(l,am,8,cF==3 and 2 or 1);t.shape({l-14,am+26,l-13,am+13,l-5,am+8,l+5,am+8,l+13,am+13,l+14,am+26},aK==0 and 1 or 4)end end
t.lines(34,d+148,412,12,3);t.box(34,d+146,412,16);t.solid(30,d+143,420,4)for e=0,8 do local l=60+e*45;t.ball(l,d+141,6,2,4)end
for e=1,q do
local l=240+(e-(q+1)/2)*N(86,330/q);local j=o.m[e-(e>(q+1)/2 and 1 or 0)];local aX=e==J((q+1)/2)local r=aX and a.person or j or o.m[1];if aX then j=nil else j=o.m[e<J((q+1)/2)and e or e-1]end
t.man(l,d+141,92,{coat=aX and 1 or e%2==0 and 3 or 2,legs=1,fem=aX and a.person.female or j and j.f,hat=aX and'bowler'or nil,arms=j and j.i==6 and{12,46,-14,46}or j and j.i==4 and{16,80,10,80}or{17,62,-4,54},hold=ew(j and j.i or 8),step=e%2==1})
end
for e=0,10 do t.path({90+e*30,d+122,46+e*39,d+143})end;t.path({80,d+122,400,d+122});t.mark({80,d+122,400,d+122,450,d+143,30,d+143})for w=-1,1 do for i=0,1 do t.ball(240+w*30,d+32+i+(w==0 and 5 or 0),4,2,6)end end
t.shape({196,d+40,284,d+40,264,d+50,216,d+50},3);for e=0,6 do t.path({208+e*11,d+50,208+e*11,d+56})end;t.path({240,d+20,240,d+40});t.path({200,d+40,240,d+20,280,d+40})
for w=-1,1,2 do local l=240+w*232
local f={l,d+6,l-w*96,d+6,l-w*88,d+50,l-w*62,d+92,l-w*34,d+108,l-w*52,d+143,l,d+143}for e=1,8 do t.path({l-w*e*11,d+20,l-w*e*9,d+56,l-w*e*4.4,d+106});t.path({l-w*e*4.4,d+110,l-w*e*6,d+143})end
t.shape({l,d+103,l-w*37,d+104,l-w*35,d+111,l,d+110},1);t.shape(f,2)
end
for e=0,7 do local l=8+e*58;t.shape({l,d+5,l+58,d+5,l+50,d+18,l+29,d+25,l+8,d+18},3,1)end
t.solid(8,d,464,5)t.path({120,d+122,120,d+90,170,d+78,210,d+92,262,d+72,310,d+90,360,d+80,360,d+122})t.ball(318,d+66,12,4);t.box(8,d,463,200)end)
end
end,
[73]=function(H,o,a7,c2,aH,b,s,y,a,n,a4,E,cT)
return function()local m=o.gig
if not m then a.screen='band';return end
if not m.done and a.Rules.gate('gig')then return end
if not m.done then s.effect(1)end
a.header(n.title(n.Cities()[m.c])..', '..a.lower(y(aH[m.k][1])),b(false,'public ')..m.n..(m.done and''or b(false,' · number ')..m.i..b(false,' of 5')))
cT(70,m)if a.dry then return end
if m.done then
a.bold(16,290,m.gr>0.75 and b(false,'They would not let you go')or m.gr>0.5 and b(false,'A good night')or m.gr>0.3 and b(false,'It went off')or b(false,'A flop'),448,28,true)local d=a.wrap((m.say or'')..' '..b(false,'Your share is ')..a.dollars(m.got)..b(false,'. Fame in town ')..(m.up>=0 and'+'or'')..m.up..b(false,', now ')..E(o.pop[m.c]or 0)..'.',340,444,28)
if m.tour then a.wrap(b(false,'Five towns in one go: the tour is a success. A bonus of ')..a.dollars(m.tour)..b(false,', people talk of you everywhere.'),d+8,444,28)end
a.btn(8,600,464,70,b(false,'Backstage'),function()H.tx(function()o.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b(false,'Hall'),m.hall,100);a.bar(304,b(false,'Strength'),m.air,100)a.Rules.mark('gig',440,332)a.wrap(m.say or b(false,'The curtain is up. Five numbers, all yours.'),332,414,20,2)
a.wrap(y(a7[m.q[m.i]][1]),378,444,23,2)local dF=m.i<5 and a7[m.q[m.i+1]][2]if dF then a.text(16,428,b(false,'After that they seem to want: ')..a.lower(y(c2[dF]))..'.',448,16)end
for e,u in ipairs(c2)do
local ez=e==5 and a4()and'«'..a4().t..'»'or y(u);local d=452+(e-1)*46
local O,bu,bo=s.effect(e)a.card(8,d,464,43,function()s.number(e)end)if bo then a.ink(16,d+15,12,12)end
a.bold(36,d+10,ez,236,18)a.text(272,d+11,e==5 and m.big and b(false,'already played')or b(false,'hall ')..(O>=0 and'+'or'')..O..b(false,', strength ')..(bu>0 and'+'or'')..bu,190,16)
end
end
end,
[74]=function(o,b,s,co,bi,y,a,cT)
return function()a.header(b(false,'Music'),b(false,'your name on the poster'))o.pick=o.pick or{n=1,s=1}cT(72)local d=a.wrap(b(false,'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.'),278,444,24)+8
local aa=bi[o.pick.s]a.btn(8,d,464,60,b(false,'Name: ')..y(co[o.pick.n])..' ›',function()o.pick.n=o.pick.n%#co+1 end)a.btn(8,d+68,464,60,b(false,'Play: ')..a.lower(y(aa[1]))..' ›',function()repeat o.pick.s=o.pick.s%#bi+1 until a.year>=bi[o.pick.s][2]and a.year<=bi[o.pick.s][3]end)
a.btn(8,d+136,464,70,b(false,'Face the public'),function()s.start(y(co[o.pick.n]),o.pick.s);o.pick=nil end)a.bottom(a.back)end
end,
[75]=function(o,aH,s,cq,n,v,E)
return function(g)local T={}for e,r in ipairs(n.Cities())do if e~=g and not r.ghost then
local C;for X,cW in ipairs(cq.listTickets(g,e))do if cW.seats>0 and(not C or cW.fare<C.fare)then C=cW end end
if C then
local bD=not o.last[e]or v()-o.last[e]>=28
local b7=1;for X,O in ipairs(s.halls(e))do if(o.pop[e]or 0)>=aH[O][6]then b7=O end end
T[#T+1]={c=e,tk=C,cost=E(C.fare*(1+#o.m*0.2)),fresh=bD,gain=E(s.crowd(e,b7)*aH[b7][4]/100/(1+#o.m*0.2))-aH[b7][3]}
end
end end
table.sort(T,function(k,C)if k.fresh~=C.fresh then return k.fresh end;local l,d=k.gain-k.cost,C.gain-C.cost;if l~=d then return l>d end;return k.c<C.c end)return T
end
end,
[76]=function(o,a_,aH,bW,c4,b,s,bi,y,a,n,z,v,E,eP,bL,eW)
return function()if not o.on then return eW()end
if o.gig then a.screen='gig';return end
local g,f=n.S(a.hero),a.person
if g and n.Cities()[g].ghost then g=nil end
a.header('«'..o.name..'»',s.rank()..b(false,' · concerts ')..o.n)
a.text(16,78,y(bi[o.st][1])..b(false,' · mastery ')..bL()..(#o.m>0 and b(false,' · harmony ')..o.tie or''),448,18)a.bar(106,b(false,'Fame'),s.fame(),100)a.text(16,132,(o.roy or 0)>0 and b(false,'Records bring ')..a.dollars(o.roy)..b(false,' a week')or b(false,'A tour: five different towns in 70 days'),448,17)
a.tabs({b(false,'Concert'),b(false,'The road'),b(false,'Songs'),b(false,'Group')})if a.filter==1 then
if not g then a.wrap(b(false,'Only birds sing here. Get to a town.'),220,444,26)else
local d=a.wrap(b(false,'In this town you are known at ')..E(o.pop[g]or 0)..b(false,' of 100. ')..(o.last[g]and v()-o.last[g]<28 and b(false,'You have just played here: few will come.')or b(false,'You have not been heard here for a while.')),214,444,24,3)+8
for X,e in ipairs(s.halls(g))do local O=aH[e]a.btn(8,d,464,62,y(O[1])..((o.pop[g]or 0)<O[6]and b(false,' · fame needed ')..O[6]or b(false,' · public ')..s.crowd(g,e)..(O[3]>0 and b(false,' · rent ')..a.dollars(O[3])or'')),function()s.play(e)end);d=d+69 end
a.btn(8,620,464,60,b(false,'Rehearsal · 2 h'),s.rehearse)end
elseif a.filter==2 then
local T=g and eP(g)or{}if#T==0 then a.wrap(b(false,'No tickets from here. You can walk by the map or catch a lift.'),220,444,26)end
local k,C=a.pager(618,#T,5)for e=k,C do local M=T[e];local d=208+(e-k)*80
a.card(8,d,464,74,function()s.go(M)end)a.bold(20,d+11,n.title(n.Cities()[M.c]),250,20)a.text(20,d+42,b(false,'fame ')..E(o.pop[M.c]or 0)..(M.fresh and b(false,' · takings about ')..a.dollars(z(1,M.gain))or b(false,' · played lately')),300,17)
a.bold(330,d+25,b(false,'Go · ')..a.dollars(M.cost),130,18)end
elseif a.filter==3 then
for e,h in ipairs(o.songs)do local d=206+(e-1)*37
a.text(16,d+6,'«'..h.t..'», '..y(c4[h.k]),290,18)for i=1,10 do if i<=h.q then a.ink(316+i*14,d+9,10,12)else a.box(316+i*14,d+9,10,12)end end end
if#o.songs==0 then a.wrap(b(false,'No songs yet. They come best in great joy and in great sorrow.'),220,444,26)end
for e=1,3 do a.btn(8+(e-1)*157,512,150,60,b(false,'New ')..a.lower(y(c4[e])),function()s.compose(e)end)end
a.btn(8,582,464,60,b(false,'Make a record · $60'),s.record)a.text(16,650,b(false,'A song takes 3 hours. Nobody keeps more than eight in mind.'),448,17)else
local d=206
for e,j in ipairs(o.m)do
a.card(8,d,464,66);a.Face.who(13,d+3,0.54,{name=j.n,cid=j.c or 1,fem=j.f,craftId=a_},j.h>70 and 1 or j.h<30 and 2 or nil)a.bold(80,d+8,j.n,240,19);a.text(80,d+36,y(bW[j.i])..' '..j.s..b(false,' · spirits ')..j.h,260,17)a.btn(352,d+10,112,46,b(false,'Part'),function()a.confirm(b(false,'Part ways?'),j.n..b(false,' will leave and the others will not like it.'),function()s.fire(e)end)end)
d=d+71
end
if g and#o.m<4 then
local T=s.people(g)a.bold(16,d+2,#T>0 and b(false,'Ready to play in this town:')or b(false,'No more musicians here until next month.'),448,18);d=d+28
for X,j in ipairs(T)do if d<620 then
a.card(8,d,464,60);a.Face.who(13,d+2,0.48,{name=j.n,cid=j.c,fem=j.f,craftId=a_})a.bold(80,d+7,j.n,240,19);a.text(80,d+33,y(bW[j.i])..b(false,', plays at ')..j.s..b(false,' of 100'),260,17)a.btn(352,d+8,112,44,b(false,'Invite'),function()s.hire(j)end);d=d+65 end end
elseif not g then a.text(16,d+8,b(false,'Musicians are found in towns.'),448,18)end
end
a.bottom(a.back)end
end,
[77]=function(L,y,n,al)
return function(g)local r=n.Cities()[g]local q=(L.dead[g]or 0)local bl=y(({{false,'Sava'},{false,'Foma'},{false,'Arkady'},{false,'Miron'},{false,'Luka'},{false,'Klim'}})[al(g*7,731+q,6)])local eF=y(({{false,'the Tailor'},{false,'Crosseye'},{false,'the Bookkeeper'},{false,'the Quiet'},{false,'the Butcher'},{false,'the Fiddler'},{false,'the Nail'}})[al(g*11,733+q,7)])
return bl..' '..eF,12+r.class*14+(10-(r.d and r.d.safe or 5))*3+al(g,735+q,15)end
end,
[78]=function(H,b,s,dY,L,a,n,ba,aO,P,p,J,z,N,bJ,af,aZ,v,E,ci,aQ)
return function(k)
local j,f,g=L.m,a.person,n.S(a.hero)or 1
if not j or j.over then return false end
return H.tx(function()local bP=dY[j.k][2]j.left=j.left-1
if k==5 then j.knife=true;j.fear=j.fear+45;j.rage=j.rage+10+bP*4//5;j.say=bP>=45 and b(false,'The blade caught the light of the lamp. He looked at it as at a challenge.')or b(false,'The blade caught the light of the lamp.')
elseif k==j.cue then
if p(100)<=s.mugOdds()then j.fear=j.fear+30;j.say=({b(false,'He began to speak more quietly.'),b(false,'There is no way out, and he knows it.'),b(false,'He opened his fists.'),b(false,'It was a whistle. Now you have it.')})[k]
else j.fear=j.fear+10;j.rage=j.rage+10;j.say=b(false,'You read him right, but it came out shaky.')end
else j.rage=j.rage+22+bP//5;j.say=({b(false,'Shouting only made him angry.'),b(false,'You stood in the wrong place and he pushed you away.'),b(false,'He took politeness for weakness.'),b(false,'You grabbed the air.')})[k]end
j.fear,j.rage=N(100,j.fear),N(100,j.rage)local bE=j.knife and 2 or 1
if j.rage>=100 then
aQ(g,8+bE*6)if j.knife and p(100)<=22 then
L.kills=L.kills+1;af(8);ci(f,j.n);aQ(g,30);f.stress=P(f.stress+35,0,100);f.mood=P((f.mood or 60)-30,0,100);L.ghost=v()+10+p(20)
local c=aO(g,b(false,'Murder'),200,90,25)if a.Past then a.Past.add(b(false,'A night after which you no longer sleep well.'),true)end
return bJ(j,true,b(false,'He threw himself at the knife, fell and did not get up. You have ')..a.dollars(j.n)..b(false,' and his watch. It is still ticking.')..(c and b(false,' You were seen.')or''))
end
af(-1)if p(100)<=P(40+bP-aZ(f)-ba(),10,90)then
local a6=N(f.cash,E(f.cash*0.15)+p(6));f.cash=f.cash-a6;f.health=z(6,f.health-12-J(bP/4));f.stress=P(f.stress+12,0,100)local c=aO(g,b(false,'Attempted robbery'),30,7,10)
return bJ(j,false,b(false,'He was the stronger one. You lie in a puddle')..(a6>0 and b(false,', and your ')..a.dollars(a6)..b(false,' walk away with him.')or'.')..(c and b(false,' Then came the police station.')or''))
end
f.health=z(6,f.health-5)return bJ(j,false,b(false,'He pushed you against the wall and ran for the light. The purse ran with him.')..(aO(g,b(false,'Attempted robbery'),30,7,0)and b(false,' A block away he found a policeman.')or''))
elseif j.fear>=100 then
aQ(g,8+bE*8);ci(f,j.n);af(2+bE);f.stress=P(f.stress+6+bE*5,0,100)local c=aO(g,b(false,'Robbery'),40+j.n,10+bE*9)return bJ(j,true,b(false,'He handed the purse over himself. You took ')..a.dollars(j.n)..'. '..(c and b(false,'A policeman stood at the corner.')or b(false,'The steps died away.')))
elseif j.left<=0 then
aQ(g,8);local bd=p(100)<=a.Odds.run(60)local c=not bd and aO(g,b(false,'Attempted robbery'),30,7,40)return bJ(j,false,b(false,'A patrol with lanterns turned the corner. ')..(c and b(false,'You did not get away. A trial follows.')or b(false,'You left through the yards, empty-handed.')))
end
j.cue,j.v=p(4),p(2)return true
end)end
end,
[79]=function()
return function(t,l,d,h)t.path({l+4*h,d+5*h,l+9*h,d+9*h});t.limb(l-18*h,d+13*h,7*h,l+8*h,d+8*h,6*h,2)
for e=0,3 do t.path({l+(-19+e*12)*h,d-2*h,l+(-14+e*12)*h,d-2*h});t.shape(t.soft({l+(-25+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,l+(-13+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,l+(-13+e*12)*h,d+8*h,l+(-25+e*12)*h,d+8*h}),2)end
t.lines(l-16*h,d+24*h,34*h,26*h,3);t.box(l-17*h,d+24*h,35*h,26*h)
t.shape(t.soft({l-27*h,d-20*h,l+25*h,d-20*h,l+25*h,d+18*h,l+14*h,d+27*h,l-14*h,d+27*h,l-27*h,d+18*h},2),2)end
end,
[80]=function(cC,dw)
return function(t,c,dv)if dv and c==1 then
t.ball(393,262,4);t.ball(401,262,4);t.solid(378,268,38,4);t.shape(t.soft({380,272,414,272,426,306,368,306},2),4)
for e=0,3 do t.limb(352+e*4,318-e*4,6,420+e*6,316-e*5,5,2)end
t.shape(t.soft({340,312,430,310,440,322,412,342,366,344},2),3);t.lines(356,344,44,22,3);t.box(354,344,48,22)elseif dv then cC(t,392,300,1.25);for e=0,9 do local k=e*0.6283;t.path({396+math.cos(k)*50,292+math.sin(k)*46,396+math.cos(k)*(60+e%2*8),292+math.sin(k)*(56+e%2*8)})end
elseif c==1 then dw(t,366,296,1);dw(t,428,302,-1)for w=0,1 do for e=0,2 do local k,C=340+w*114,276+e*16;t.path({k,C,k+(w==0 and-5 or 5),C+4,k,C+8})end end
elseif c==2 then
t.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});t.lamp(396,350,104)
for e=0,8 do local k=e*0.7;t.path({396+math.cos(k)*18,254+math.sin(k)*16,396+math.cos(k)*27,254+math.sin(k)*24})end
for M=0,8 do t.path({330,236+M*15,366,246+M*12})end;for M=0,8 do t.path({336+M%2*14,238+M*15,336+M%2*14,252+M*14})end;t.path({366,232,366,352})
for M=0,2 do for e=0,4 do t.path({336+e*27+M%2*12,354+M*6,350+e*27+M%2*12,354+M*6})end end
elseif c==3 then cC(t,364,292,0.98);cC(t,430,298,0.98)else
t.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for e=0,2 do t.path({386+e*5,296+e*6,396+e*3,290+e*7})end
t.limb(352,352,17,398,304,13,3);t.ball(404,344,4);t.ball(404,360,4)t.path({396,232,392,366});t.lines(332,234,62,132,4);t.slope(396,236,66,128,7)end
end
end,
[81]=function(dM,H,a7,b,s,L,y,a,J,cH)
return function()local j,t=L.m,a.Pen
if not j then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(b(false,'The lane'),j.over and(j.win and b(false,'it worked')or b(false,'it failed'))or b(false,'moves until the patrol: ')..j.left)local c=j.over and(j.win and 1 or 3)or j.cue
t.show('lane',8,92,471,372,function()
t.mark(t.oval(198,264,82,108,24));t.mark({92,376,112,342,160,328,236,328,286,342,304,376})t.lamp(62,346,214)t.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for w=-1,1,2 do local l=240+w*232
for M=0,12 do local k,C=92+M*20,150+M*12;t.path({l,k,l-w*150,C});for i=0,3 do local r=(i+(M%2)*0.5)/4;if r<1 then t.path({l-w*150*r,k+(C-k)*r,l-w*150*r,k+20+(C+12-k-20)*r})end end end
t.mark({l,92,l-w*150,150,l-w*150,300,l,352})end
for e=0,2 do t.house(206+e*36,300,26+e%2*6,true)end
for M=0,5 do local d=306+M*M*2.6;for e=0,11 do local h=20+M*9;local l=240+(e-5.5+M%2*0.5)*h;t.path({l-h*0.4,d+2,l-h*0.2,d,l+h*0.2,d,l+h*0.4,d+2})end end
end)a.rest()local F=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..j.k..j.n,fem=j.k==4,age=({34,52,41,74,61})[j.k],craftId=({11,16,21,12,14})[j.k]},(c==3 or j.rage>j.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
t.show('hands'..c..(j.over and'x'or''),330,232,464,366,function()a.pause(3);s.hands(t,c,j.over)end)a.oy=F
if a.dry then return end
if j.over then
a.wrap(j.say,372,444,28,8)a.btn(8,610,464,68,b(false,'Leave'),function()H.tx(function()L.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,b(false,'Fear'),j.fear,100);a.bar(388,b(false,'Anger'),j.rage,100)local d=a.wrap(j.say and cH(j.say)or'',420,404,21,2)a.bold(16,464,cH(y(a7[j.cue][j.v])),448,21)for e,u in ipairs(dM)do a.btn(8+(e-1)%2*236,498+J((e-1)/2)*60,228,55,cH(y(u)),function()s.answer(e)end)end
a.btn(8,620,228,54,j.knife and b(false,'The knife is out')or b(false,'Draw a knife'),function()if j.knife then a.err=b(false,'You have no second knife.')else s.answer(5)end end)a.btn(244,620,228,54,b(false,'Step back'),function()H.tx(function()L.m=nil;return true end);a.err=b(false,'You apologised and asked the time.');a.screen='street'end)
a.Rules.mark('mug',440,420)end
end,
[82]=function(H,bp,b,br,L,a,n,cx,v)
return function(e,cc)local g,f=n.S(a.hero),a.person
local C,i=bp[e],br[cc]
if#L.gang<e then a.err=b(false,'People needed: ')..e..'.';return false end
if L.bigDay and v()-L.bigDay<30 then a.err=b(false,'After the last job wait days: ').. 30-(v()-L.bigDay)..'.';return false end
if not cx(35,240)then return false end
return H.tx(function()L.last,L.bigDay=v(),v();L.jobs=L.jobs+1;f.energy=f.energy-35;L.pick=nil
return a.Hands.gig('safe',{id='big',c=g,k=e,p=cc,lv=e,dark=1,back='street'})end)end
end,
[83]=function(H,bp,b,br,L,y,a,n,aO,P,bx,p,J,cG,z,N,af,aZ,E,ci,aQ)
return function(e,cc,at,c)local g,f=n.S(a.hero)or 1,a.person
local C,i=bp[e],br[cc]local c9=c and c.bags or 3
return H.tx(function()if c and not c.alarm and c9==0 then aQ(g,6);return c.quit and b(false,'You left one by one, as you came.')or aO(g,b(false,'An attempted raid'),60,20,10)and b(false,'The watchman remembered your faces. A trial follows.')or b(false,'You left by the roof with nothing.')end
local Y=p(100)<=P(58+bx()-C[4]+aZ(f)/2-i[2]-J(cG(g)/4)-(c and c.alarm and 34 or 0)+(a.Odds.s(4)-5)*3,6,94)aQ(g,25+e*10)local h=y(C[1])..'. 'if Y then
local q=E(C[3]*i[3]*(0.35+c9*0.25)*(80+p(40))/100);local bn=E(q/(1+#L.gang*0.5));ci(f,bn);af(6+e*4)
for X,j in ipairs(L.gang)do j.l=N(100,j.l+10);j.s=N(60,j.s+2)end
h=h..b(false,'Clean. In all ')..a.dollars(q)..b(false,', your share ')..a.dollars(bn)..'.'else
f.health=z(5,f.health-10-p(15));local j=L.gang[p(#L.gang)]
h=h..b(false,'The bell rang. It was a fight to the corner. ')if j and p(2)==1 then for I,l in ipairs(L.gang)do if l==j then table.remove(L.gang,I);break end end;h=h..j.n..b(false,' did not come back.')end
end
if aO(g,b(false,'Armed raid'),150,45,Y and 0 or 30)then h=h..b(false,' You were identified, a trial follows.')end
a.log(b(false,'Raid'),h)return h
end)end
end,
[84]=function(H,a8,b,s,L,a,n,ba,cx,aO,P,bx,p,J,z,N,af,aZ,v,aQ)
return function(cY)local g,f=n.S(a.hero),a.person
local a1,ch=s.boss(g)if#L.gang<1 and cY~=3 then a.err=b(false,'Nobody takes the streets alone. Gather people.');return false end
if not cx(28,180)then return false end
return H.tx(function()L.last=v();f.energy=f.energy-28
local dp=bx()+aZ(f)/2+ba()+(L.turf[g]or 0)/4
local h
if cY==2 then
if p(100)<=a.Odds.calc(34+J(L.rep/3),{{k=5,w=5},{k=4,w=2}})then local q=12+p(10);L.turf[g]=N(90,(L.turf[g]or 0)+q);h=a1..b(false,' gave up the market. The tea was strong and all hands were on the table.')
else af(-2);h=a1..b(false,' listened, laughed and poured your tea into the ficus.')end
elseif cY==1 then
aQ(g,12)if p(100)<=P(50+dp-ch,8,92)then local q=18+p(14);L.turf[g]=N(100,(L.turf[g]or 0)+q);af(4);h=b(false,'Two streets are yours. The lamps there are lit at your word now.')
else f.health=z(5,f.health-10-p(12));L.turf[g]=z(0,(L.turf[g]or 0)-10);for X,j in ipairs(L.gang)do j.l=j.l-8 end;h=b(false,'You fell back through the yards. ')..a1..b(false,' did not even leave his house.')end
else
aQ(g,35)if p(100)<=P(22+dp-ch/2,5,80)then
L.kills=L.kills+1;L.dead[g]=(L.dead[g]or 0)+1;L.turf[g]=N(100,(L.turf[g]or 0)+45);af(14);f.stress=P(f.stress+30,0,100);L.ghost=v()+8+p(20)h=a1..b(false,' no longer rules these streets. There were many flowers at the funeral and everyone watched you.')
if a.Past then a.Past.add(n.title(n.Cities()[g])..b(false,': the old street boss is gone.'),true)end
if aO(g,b(false,'Murder'),200,100,15)then h=h..b(false,' So did the police.')end
elseif p(100)<=22 then f.health,f.alive,f.deathCause=0,false,'violence';f.deathNote=a1..b(false,' was waiting. The chair opposite had been drawn back.');a8.checkDeathBio();return true
else f.health=z(4,f.health-35);af(-3);L.vend=v()+5+p(12);h=a1..b(false,' survived and remembers. You had to be stitched up too.')end
end
if(L.turf[g]or 0)>=100 and not L.crown then L.crown=true;if a.Past then a.Past.add(b(false,'The streets of ')..n.title(n.Cities()[g])..b(false,' are yours now.'))end end
a.log(b(false,'Street'),h);a.err=h
return true
end)end
end,
[85]=function(b,a,ba,p,z,af,aZ)
return function(f,k)if p(100)<=22+aZ(f)+ba()then af(2);local q=p(9);f.cash=f.cash+q;return b(false,'Two are down, the third apologises. They had ')..a.dollars(q)..'.'end
if p(100)<=4 then a.Body.die('crime',b(false,'The wallet should have been given up. It held ')..a.dollars(k.m)..'.');return''end
f.cash=z(0,f.cash-k.m);return a.Body.hurt(f,p(2)==1 and'ribs'or'head',b(false,'There were three. They took ')..a.dollars(k.m)..'.')or b(false,'There were three.')end
end,
[86]=function(H,bp,b,s,br,L,y,a,n,ba,bx,J,cG,aZ,E)
return function()local f,g=a.person,n.S(a.hero)local r=g and n.Cities()[g];if r and r.ghost then g=nil end
a.header(b(false,'The street'),s.title()..(L.kills>0 and b(false,' · on your conscience ')..L.kills or''))
a.bar(80,b(false,'Street name'),L.rep,100);a.bar(108,b(false,'Police attention'),cG(g),100)a.text(16,134,b(false,'Abroad you are wanted less: every country searches for itself.'),448,16)
a.tabs({b(false,'Jobs'),b(false,'Gang'),b(false,'Districts')})if not g then a.wrap(b(false,'Nobody to rob in the woods. Squirrels are poor.'),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,b(false,'Pockets'),s.pocket)
a.btn(164,206,152,50,b(false,'A shop'),s.shoplift)a.btn(320,206,152,50,b(false,'A lane'),s.mug)local cR,ac=a.Odds.caught(g,14)a.text(16,259,b(false,'Caught: ')..cR..b(false,' of 100 · ')..a.Odds.why(ac,2),448,15)a.bold(16,277,b(false,'Break into a house · 2.5 h'),448,17)
for e,u in ipairs(s.DWELL)do a.btn(8+(e-1)%2*236,298+J((e-1)/2)*60,228,54,y(u[1]),function()s.scout(e)end)end
a.bold(16,424,b(false,'A big job with the gang'),448,18)if L.pick then
for e,i in ipairs(br)do a.btn(8,450+(e-1)*58,464,52,y(i[1]),function()s.big(L.pick,e)end)end
a.btn(8,626,464,52,b(false,'Change your mind'),function()L.pick=nil end)else
for e,C in ipairs(bp)do a.btn(8,450+(e-1)*58,464,52,y(C[1])..b(false,' · people ')..e..b(false,' · up to ')..a.dollars(E(C[3]*1.4)),function()L.pick=e end)end
a.text(16,634,b(false,'Murder costs up to a hundred days, and the dreams last longer.'),448,16)end
elseif a.filter==2 then
local d=206
for e,j in ipairs(L.gang)do
a.card(8,d,464,58);a.Face.who(13,d+2,0.46,{name=j.n,cid=j.c or 1,fem=j.f,craftId=1},j.l<35 and 2 or nil)
a.bold(72,d+6,j.n,200,19);a.text(72,d+32,b(false,'strength ')..j.s..b(false,' · loyalty ')..j.l,270,17)a.btn(352,d+7,112,44,b(false,'Dismiss'),function()H.tx(function()table.remove(L.gang,e)end)end);d=d+63
end
a.text(16,d+2,b(false,'A week gives: ')..a.dollars(L.inc or 0)..b(false,' after shares'),448,17);d=d+28
if#L.gang<5 then
for X,j in ipairs(s.recruits(g))do if d<620 then
a.card(8,d,464,58);a.Face.who(13,d+2,0.46,{name=j.n,cid=j.c,fem=j.f,craftId=1})a.bold(72,d+6,j.n,200,19);a.text(72,d+32,b(false,'strength ')..j.s..b(false,' · waits in the pub'),270,17)
a.btn(332,d+7,132,44,b(false,'Take · ')..a.dollars(j.s*2),function()s.hire(j)end);d=d+63 end end
end
else
local a1,ch=s.boss(g);local Z=L.turf[g]or 0
a.bar(214,n.title(r),Z,100)local d=a.wrap(Z>=100 and b(false,'The town is yours. While you are here with your people nobody argues.')or b(false,'The street boss: ')..a1..b(false,'. His strength ')..ch..b(false,', yours ')..E(bx()+aZ(f)/2+ba())..'.',246,444,25,3)+8
if Z<100 then
a.btn(8,d,464,56,b(false,'Push his people out'),function()s.fight(1)end)a.btn(8,d+62,464,56,b(false,'Agree on a division'),function()s.fight(2)end)a.btn(8,d+124,464,56,b(false,'Remove the boss...'),function()a.confirm(b(false,'Go for a killing?'),b(false,'You may die yourself. The police will search, and at night there will be dreams.'),function()s.fight(3)end,b(false,'Go'))end)
end
d=d+(Z<100 and 190 or 6)a.btn(8,d,464,56,b(false,'Police chief: ')..(L.cop[g]and b(false,'on your side')or a.Power.knownChief(g)==false and b(false,'honest')or b(false,'have a talk')),s.bribe)d=d+70
for c,i in pairs(L.turf)do if d<650 then a.text(16,d,n.title(n.Cities()[c])..': '..i..b(false,' of 100 · income ')..a.dollars(s.income(c)),448,18);d=d+25 end end
if d<640 then a.wrap(b(false,'Three towns, and they will call you king of the streets.'),d+4,444,22)end
end
a.bottom(a.back)end
end}