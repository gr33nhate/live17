return{[1]=function(b,s,S,a,v)
return function(g)local f=a.person
local aW=a.Past and a.Past.hero(f)or 0
local ak=aW>0 and 35 or 45
local d8=not(f.traits and f.traits.record)or v()-(a.Past and a.Past.freed or 0)>=1095
return{{b(false,'school certificate'),(f.edu or 1)>=2},{b(false,'fame ')..S.getFame(g)..b(false,' of ')..ak,S.getFame(g)>=ak},{b(false,'half a year of work')..(aW>0 and b(false,' (not for a war hero)')or''),aW>0 or(f.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b(false,'you live in this town'),f.housing~='none'and f.homeCid==g},{b(false,'no record in the last 3 years'),d8},{b(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(false,'deposit ')..a.dollars(s.deposit(g)),f.cash>=s.deposit(g)},}end
end,
[2]=function(H,aG,b,s,S,a,n,v)
return function(g)for X,c in ipairs(s.checks(g))do if not c[2]then return false,b(false,'Condition not met: ')..c[1]..'.'end end
if S.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if v()-S.lastRunDay<182 then return false,b(false,'Next election in ')..(182-v()+S.lastRunDay)..b(false,' days')end
return H.tx(function()local f=a.person
f.cash=f.cash-s.deposit(g)S.lastRunDay=v()s.camp={cid=g,day=v()+28,pts=0,deb=v()+12}
a.log(b(false,'Election'),b(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..aG.mayor(n.Cities()[g])..'.')return true
end)end
end,
[3]=function(b,s,S,a)
return function(c6,d9)if s.camp then
s.camp=nil
a.log(b(false,'Election'),b(false,'You were struck off the ballot because of the criminal case.'))end
local g=S.mayorCid
if g<=0 then return end
S.changeApproval(g,-25)a.log(b(false,'Scandal'),b(false,'The papers: a case against the mayor, ')..a.lower(c6)..b(false,'. Approval -25%.'))if d9>=21 or S.approval[g]<35 then s.fall(b(false,'The council dismissed you pending trial: ')..a.lower(c6)..'.')end
end
end,
[4]=function(b,s,S,a,P,q,E)
return function(f,g)local X,X,bV=S.ensureCityGov(g)local b9=P(E(bV*0.82+8-s.susp/4)+q(9)-5,5,92)s.terms=s.terms+1
if s.terms>=3 then s.fall(b(false,'Three terms are the legal limit. The town thanks you.'));return end
if b9>=51 then
S.termWeeksLeft=52
a.log(b(false,'Election'),b(false,'Re-elected with ')..b9..'%.')if a.Past then a.Past.add(b(false,'Re-elected mayor: ')..b9..'%.')end
else s.fall(b(false,'The term is over and the election lost: ')..b9..'%.')end
end
end,
[5]=function(b,s,c1,S,aL,a,n,q,J,x,N,v)
return function(f,g,dd)local p=s.mood(g)if S.approval[g]>65 then p=p-1 end
if n.S(a.hero)~=g then s.away=s.away+1;if s.away>=2 then p=p-4 end else s.away=0 end
if s.debt>0 then s.debt=x(0,s.debt-(s.debtWk or 1));if s.debt==0 then s.debtWk=nil end end
s.susp=x(0,s.susp-1)if s.susp>8 and q(100)<=s.susp/3+N(10,s.took/S.base(g)*20)then
local bM=s.took
a.Purse.owe(g,bM)local et=a.EduLaw.openCase(g,bM>0 and b(false,'Embezzlement')or b(false,'Corruption'),120+J(N(bM,4000000)/4),a.Purse.term(g,bM),7);if a.Code.grand(g,bM)then et.grand=1 end
if dd then dd.stopReason=b(false,'Auditors found traces of bribes. A trial is set.')end
s.susp=0
return 0
end
if v()>=s.next and n.S(a.hero)==g and S.mayorCid==g then
local e=c1[q(#c1)]if e~=s.last and aL.push(e,{c=g})then s.last=e;s.next=v()+12+q(12)end
end
return p
end
end,
[6]=function(H,W,b,dQ,s,S,w,a,n,q,ef,J,x,N,v)
return function()local g=S.mayorCid
local f=a.person
if g<=0 or n.S(a.hero)~=g then a.screen='politics';return end
local r=n.Cities()[g]local eU,cT,bV=S.ensureCityGov(g)local eG,eM,dk=S.cityBudgetNumbers(g)
local function ar(aU)return function()local Y,j=aU();if not Y then a.err=j or b(false,'Not now.')end end end
a.header(b(false,'Town Hall: ')..n.title(r),b(false,'treasury ')..a.Purse.short(cT)..b(false,' · approval ')..bV..'%')
a.tabs({b(false,'Budget'),b(false,'Works'),b(false,'Affairs'),b(false,'The town')})if a.filter==1 then
local d=206
for X,a4 in ipairs(dQ)do
local b3,ee=s.level(g,a4[1]),ef(r,a4)a.bold(14,d+4,w(a4[2]),226,19)if ee then
for e=1,6 do local l=14+(e-1)*26;if b3>=e*25 then a.ink(l,d+33,22,12)else a.box(l,d+33,22,12)end end
a.text(176,d+29,b3..'%',50,18)a.bold(222,d+28,a.Purse.short(s.cost(g,a4)),92,18,true)a.hit(8,d,306,56,function()a.Purse.go('line',a4[1])end,w(a4[2]))a.btn(318,d+4,74,48,'-',ar(function()return s.change(g,a4[1],-25)end))a.btn(398,d+4,74,48,'+',ar(function()return s.change(g,a4[1],25)end))
else
a.text(14,d+30,b(false,'none in town, people travel'),296,16)a.btn(318,d+4,154,48,b(false,'Build'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,b(false,'Tax ')..eU..'%',226,20)
a.btn(244,d+4,110,48,'-2%',ar(function()return S.adjustTax(g,-2)end))a.btn(362,d+4,110,48,'+2%',ar(function()return S.adjustTax(g,2)end))d=d+60
a.text(14,d,b(false,'taxes ')..a.Purse.short(eG)..b(false,' · spending ')..a.Purse.short(eM)..b(false,' · result ')..(dk>=0 and'+'or'')..a.Purse.short(dk)..b(false,'/wk'),452,18)
local aC=s.mood(g)a.wrap(b(false,'Mood from the budget: ')..(aC==0 and'0'or(aC>0 and'+'or'')..string.format('%.1f',aC))..b(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local at,k,C=a.Town.menu(g,0,7,606)local dz=a.Town.site(g)for i=k,C do
local j=at[i]local h=j[1]local m=type(h)=='number'and(r.services[h]or r.business[h])local bX,ce=0,nil
for X,F in pairs(a.Town.own[g]or{})do if F.k=='m'and F.s==tostring(h)then if F.w then ce=N(ce or 99,F.w)else bX=bX+1 end end end
local bD=h=='park'and bX+((r.class or 1)>=2 and not(a.Works.gone[g]or{})['park:1']and 1 or 0)or x(m and m.open or 0,bX)a.bold(14,d+3,w(j[2]),300,19)a.text(14,d+28,(ce and(b(false,'building, weeks: ')..ce)or(bD>0 and b(false,'have: ')..bD or b(false,'none')))..' · '..a.Town.effect(g,j),316,16)
local b2=dz and a.Works.plan(g,dz,'build',tostring(h),'city')a.btn(336,d+2,136,48,b2 and a.Purse.short(a.Works.usual(g,b2))or b(false,'no land'),function()if b2 then a.Works.tender(b2)else a.err=b(false,'There is no free land left: something must go.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,b(false,'Plan: raze, repair'),function()a.Town.show(g)end)a.btn(244,664,228,56,b(false,'All buildings'),function()a.Town.cid=g;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b(false,'Approval'),bV,100)a.text(16,246,b(false,'Weeks to the election: ')..S.termWeeksLeft..b(false,' · salary $')..S.mayorSalary()..b(false,'/wk · term ')..(s.terms+1)..b(false,' of 3'),448,17)
local d=276
local function C(er,aU)a.btn(8,d,464,54,er,aU);d=d+60 end
C(b(false,'Receive citizens · 3 h · approval +4'),ar(function()if v()-s.meet<7 then return false,b(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return H.tx(function()s.meet=v();S.changeApproval(g,4);W.gainCraft(f,16,2);f.stress=N(100,(f.stress or 0)+5);a.err=b(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))C(b(false,'Ask the capital for money · 2 h'),ar(function()if v()-s.grant<90 then return false,b(false,'Once in three months. Wait ')..(90-v()+s.grant)..b(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()s.grant=v()local Y=q(100)<=35+J(W.craftLevel(f,16)/2)+f.stats[5]*2
local p=S.big(g,120+(r.class or 1)*110)if Y then S.treasury[g]=cT+p;a.err=b(false,'The capital gave ')..a.dollars(p)..'.'else a.err=b(false,'The capital replied: "Hold on."')end
return true
end)end))C(s.debt>0 and b(false,'Town loan: left ')..a.dollars(s.debt)or b(false,'Take a town loan of ')..a.dollars(S.big(g,600)),ar(function()if s.debt>0 then return false,b(false,'Repaid at ')..a.dollars(s.debtWk or 1)..b(false,' a week.')end
return H.tx(function()s.debt,s.debtWk=S.big(g,690),S.big(g,24);S.treasury[g]=cT+S.big(g,600);a.err=b(false,'The treasury is refilled. Repay ')..a.dollars(s.debtWk)..b(false,' a week, with interest.');return true end)
end))a.btn(8,d,228,54,b(false,'Take from the treasury'),function()a.Purse.go('steal')end)a.btn(244,d,228,54,b(false,'Flee abroad'),function()a.Purse.go('flee')end);d=d+60
a.btn(8,d,228,54,b(false,'Give to the town'),function()a.Purse.go('gift')end)
a.btn(244,d,228,54,b(false,'Resign'),function()a.confirm(b(false,'Resign as mayor?'),b(false,'No election for half a year.'),function()H.tx(function()s.fall(b(false,'You resigned.'));a.screen='politics';return true end)end,b(false,'Resign'))
end);d=d+60
if S.lastActionMsg then d=a.wrap(S.lastActionMsg,d+6,444,22,3)end
a.wrap(b(false,'Below 22% approval or a treasury a week of taxes in the red the council removes you. Two weeks out of town cost votes too.'),x(d+6,660),444,21,3)
else
local u=r.d
local d=212
local function b8(p,Z)a.bold(16,d,p,170,19);for e=1,10 do local l=190+(e-1)*22;if e<=Z then a.ink(l,d+4,18,14)else a.box(l,d+4,18,14)end end;a.bold(416,d,tostring(Z),50,20,true);d=d+36 end
b8(b(false,'Health care'),u.care);b8(b(false,'Cleanliness'),u.clean);b8(b(false,'Safety'),u.safe);b8(b(false,'Roads'),u.road)
d=d+6
local function aK(k,C)a.text(16,d,k,270,18);a.bold(280,d,tostring(C),186,19,true);d=d+30 end
aK(b(false,'People'),a.num(u.pop));aK(b(false,'Looking for work'),a.num(u.seek));aK(b(false,'Poor'),a.num(u.poor));aK(b(false,'Firms'),a.num(r.firms))
aK(b(false,'Born and died a year'),a.num(u.births)..' / '..a.num(u.deaths))local M,ac=a.Past.ruinText(g)if M then d=a.wrap(b(false,'The town is recovering: ')..M..'.',d+4,444,22,2)end
a.btn(8,648,228,60,b(false,'Town plan'),function()a.Town.show(g)end)
a.btn(244,648,228,60,b(false,'All figures'),function()a.Town.cid=g;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
end,
[7]=function(aG,ah,bU)
return function(g,I,eD)local F=ah.plan(g)[I]local M={k='lot',c=eD}if F.t=='obj'then M.b,M.bk='bld',F.k
elseif F.t=='park'or F.t=='church'or F.t=='bank'or F.t=='club'then M.b,M.bk='bld',F.t
elseif F.t=='own'and F.o.k=='m'then M.b,M.bk='bld',tonumber(F.o.s)or F.o.s
elseif F.t=='own'and F.o.k=='clear'then M.b=nil
elseif F.t=='free'then M.b=nil
elseif ah.LAND[F.t]then M.b=F.t
else return false end
bU.drop(g,F)ah.own[g]=ah.own[g]or{}ah.own[g][I]=M
ah.touch();aG.refresh()return true
end
end,
[8]=function(H,an,ah,a,n,bU,x,E)
return function(g,I)local F=ah.plan(g)[I]local i=F.t=='own'and F.o
if not i or i.k~='firm'then return false end
local V,p=bU.firm(i.f)if not V then return false end
return H.tx(function()if(V.acqK or 0)>0 then bU.drop(g,{t='obj',k=V.acqK,u=V.acqU})end
local eK=an.retail(V)an.closeAndSellFirm(p)ah.own[g][I]={k='lot',b='bld',bk=eK and 19 or 13,c=x((ah.own[g][I]or{}).c or 0,E(ah.land(g,I)+(a.Items.homePrice(n.Cities()[g])or 400)*0.3))}for K,B in pairs(ah.own[g])do if B.f==V.id and B.k~='lot'then ah.own[g][K]={k='lot',b='bld',bk=13,c=x(B.c or 0,20)}end end
ah.touch()return true
end)end
end,
[9]=function(H,b,A,S,a,n,q,eb,ej,ax,bF,x,N,v,E,be,dy,eT)
return function(g,i,p)local f=a.person
if f.cash<p then return false,b(false,'You are short of ')..a.dollars(p-f.cash)..'.'end
if v()-eb(g,i)<60 then return false,b(false,'You have been shown the door. Wait a couple of months.')end
if(i.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return H.tx(function()local af,ak=be(g,i),A.need(g,i)
i.n=(i.n or 0)+1
if not eT(g,i)then
bF(g,i,0);dy(g,i)S.addFame(g,-5)if q(100)<=20+A.law(g)*5 then
a.EduLaw.openCase(g,b(false,'Attempted bribery'),E(N(p,400)/2),15,7)A.msg=ax(i)and af..b(false,' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
or af..b(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else A.msg=af..b(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
a.log(ax(i)and b(false,'Police')or b(false,'Town Hall'),b(false,'The bribe was refused.'))return true
end
if p<ak then
bF(g,i,1)if i.n>=4 or p<ak*0.2 and i.n>=2 then
dy(g,i)A.msg=af..b(false,' stands up: "We are wasting public time." Better stay away for a couple of months.')
else
i.say=p<ak*0.35 and b(false,'"Is this for tea? I do not drink tea." The sum offended him.')or p<ak*0.7 and b(false,'"I am hard of hearing. Speak louder, much louder."')
or b(false,'"I almost heard you. Just a little louder."')end
return true
end
f.cash=f.cash-p
bF(g,i,1)if i.k=='plot'then A.take(g,i.i,p)elseif i.k=='permit'then A.perm[A.key(g,i.f,i.b)]={t=v()+180,d=i.d};if A.app and A.app.c==g then A.app=nil end
elseif i.k=='case'then a.EduLaw.legalCase=nil
elseif i.k=='roof'then A.roof[g]={e=A.epoch(g),t=v()+180}elseif ax(i)then local aa=a.Street.get();aa.cop[g]=A.chiefEra(g);local T=n.Cities()[g].country;aa.heat[T]=x(0,(aa.heat[T]or 0)-20)end
A.trail[#A.trail+1]={c=g,s=p,r=ej(g,i,p),w=12,h=ax(i)and 1 or nil}A.msg=af..(i.k=='plot'and b(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or i.k=='permit'and b(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or i.k=='roof'and b(false,' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
or ax(i)and b(false,' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ')..a.dollars(A.chiefFee(g))..'.'
or b(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))a.log(ax(i)and b(false,'Police')or b(false,'Town Hall'),(ax(i)and b(false,'You came to terms with the police chief: ')or b(false,'You came to terms with the mayor: '))..a.dollars(p)..'.')
return true
end)end
end,
[10]=function(H,b,A,S,ah,a,n,P,ax,eq,x,be)
return function()local g,i,f=n.S(a.hero),A.deal,a.person
if not g or not i or S.mayorCid==g and not ax(i)or i.k=='case'and not a.EduLaw.legalCase and not A.msg then a.screen=g and'place'or'map';return end
local r=n.Cities()[g]local bW=i.back or i.k=='plot'and'town'or i.k=='permit'and'permit'or'place'a.header(b(false,'A talk without witnesses'),n.title(r))local af,e=be(g,i),eq(g,i)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=af,cid=g,craftId=ax(i)and 24 or 16,slot=ax(i)and 71 or 70},nil)
a.bold(136,78,(ax(i)and b(false,'Police chief ')or b(false,'Mayor '))..af,334,20)a.text(136,108,e==nil and b(false,'Takes money or not: unknown')or e and b(false,'They say: takes. And is building a villa')or b(false,'They say: honest. A pity'),334,17)
a.text(136,134,b(false,'Order in the country: ')..A.lawWord(g),334,17)a.text(136,160,b(false,'In the town ')..r.d.safe..'/10 · '..b(false,'you have ')..a.dollars(f.cash),334,17)if A.msg then
local d=a.wrap(A.msg,216,444,27)
a.btn(8,x(380,d+24),464,68,b(false,'Go on'),function()A.msg,A.deal=nil,nil;a.screen=i.k=='permit'and not i.back and'business'or bW end)a.bottom(function()A.msg,A.deal=nil,nil;a.screen=bW end)return
end
if ax(i)and A.paid(g)then
a.wrap(b(false,'"All quiet, the town is asleep. And you go along." Every week it costs ')..a.dollars(A.chiefFee(g))..'.',216,444,27)
a.btn(8,400,464,62,b(false,'Stop paying'),function()H.tx(function()a.Street.get().cop[g]=nil;return true end)end)a.bottom(a.go(bW));return
end
local bn=i.k=='plot'and b(false,'You need the whole plot, to be cleared: ')..ah.nameOf(g,i.i)or i.k=='case'and b(false,'You need the case closed: ')..a.lower(a.EduLaw.legalCase.charge)
or i.k=='permit'and b(false,'You need a permit: ')..A.title(i.f,i.b)or i.k=='roof'and(A.roofed(g)and b(false,'Already covers you, days left: ')..A.roofed(g)..b(false,'. You may extend it')or b(false,'Let him not notice your illegal business for half a year'))
or b(false,'Let the police look the other way: fewer raids, less searching')local d=a.wrap(i.say or bn..'.',208,444,24,3)local k,C=a.Odds.guess(A.need(g,i),g*83+(ax(i)and 1 or 2))
d=a.wrap(k and e~=false and b(false,'You would say such a person wants ')..a.dollars(k)..b(false,' to ')..a.dollars(C)..'.'or b(false,'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'),x(d+4,262),444,21,2)
local function ar(aU)return function()local Y,j=aU();if not Y then a.err=j or b(false,'Not now.')end end end
d=x(d+6,312)if e==nil then a.btn(8,d,464,52,b(false,'Ask around first · 2 h, $5'),ar(function()return A.ask(g,i)end))end
i.sum=P(i.sum or 50,5,x(5,f.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(i.sum),448,30,true)local ab=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 5
for K=0,2 do local p=ab*({1,5,20})[K+1]a.btn(8+K*156,428,152,50,'+'..p,function()i.sum=i.sum+p end)
a.btn(8+K*156,482,152,50,'-'..p,function()i.sum=x(5,i.sum-p)end)end
a.btn(8,540,464,64,b(false,'Put into the envelope ')..a.dollars(i.sum),function()if(i.n or 0)>0 then ar(function()return A.offer(g,i,i.sum)end)();return end
a.confirm(b(false,'Offer a bribe?'),a.dollars(i.sum)..b(false,'. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'),ar(function()return A.offer(g,i,i.sum)end),b(false,'Offer'))
end)a.wrap(b(false,'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'),612,444,21,4)
a.bottom(a.go(bW))end
end,
[11]=function(S,d_,ah,a,n,P,x,N,E)
return function(g,V,C,u,ct)local r=n.Cities()[g]local c,p=r.class or 1,ah.districts(r)local bu,db=u==1 and p>1,u==p and p>1 or p==1
local by=r.d or{}local eF=(by.poor or 0)/x(1,by.pop or 1)
local eo=(by.seek or 0)/x(1,(by.seek or 0)+(by.work or 0))local ac={}local function z(Z,bI,bA)Z=E(Z);if Z~=0 then ac[#ac+1]={Z,bI,bA}end;return Z end
local h=62
h=h+z(-d_[C]*(V==3 and 6 or 11)*(bu and 1.7 or db and 0.6 or 1)*(ct and 0.4 or 1),'дым и грохот','smoke and noise')
h=h+z(-(c-1)*(bu and 13 or db and 2 or 6),bu and'центр богатого города'or'город небедный',bu and'the centre of a rich town'or'the town is not poor')h=h+z(N(26,eF*45),'городу нужны деньги','the town needs money')h=h+z(N(24,eo*170),'людям нужна работа','people need jobs')
local cM=a.Ward.info(g,u).wealth
if p>1 then h=h+z((5-cM)*2,cM>5 and'район богатый'or'район бедный',cM>5 and'a rich district'or'a poor district')end
if bu and c>=2 then h=h+z(-10,'жители центра напишут жалобу','the centre will complain')end
h=h+z(N(8,S.getFame(g)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then h=h+z(-12,'у вас судимость','you have a record')end
table.sort(ac,function(l,d)return math.abs(l[1])>math.abs(d[1])end)return P(h,2,97),ac
end
end,
[12]=function(H,b,A,a,q,v)
return function(g,V,C,u,ct)local f,p=a.person,A.fee(g)if A.app then return false,b(false,'One paper is already being considered.')end
local e=A.key(g,V,C)if(A.deny[e..':'..u]or 0)>v()then return false,b(false,'Refused here. Again in ')..(A.deny[e..':'..u]-v())..b(false,' days, or another district.')end
if f.cash<p then return false,b(false,'You need ')..a.dollars(p)..'.'end
if not a.Week.spend(60)then return false,a.err end
return H.tx(function()f.cash=f.cash-p
A.app={c=g,f=V,b=C,d=u,k=ct and 1 or nil,t=v()+6+q(9)}a.log(b(false,'Papers'),b(false,'Application filed: ')..A.title(V,C)..'.')return true
end)end
end,
[13]=function(b,A,a,q,v)
return function()local k=A.app
if not k then return end
A.app=nil
local e=A.key(k.c,k.f,k.b)local c,ac=A.chance(k.c,k.f,k.b,k.d,k.k)local h
if q(100)<=c then A.perm[e]={t=v()+180,d=k.d,k=k.k};h=b(false,'Permit granted: ')..A.title(k.f,k.b)..b(false,'. Valid for half a year.')
else
A.deny[e..':'..k.d]=v()+60
local M;for X,l in ipairs(ac)do if l[1]<0 then M=b(l[2],l[3]);break end end
h=b(false,'Refused: ')..A.title(k.f,k.b)..(M and b(false,'. Reason: ')..M or'')..'.'end
a.log(b(false,'Papers'),h)return h
end
end,
[14]=function(an,b,A,a)
return function(g,V,C)local l=A.granted(g,V,C)if not l then return false,b(false,'A town permit is needed.')end
local cw=l.k and A.filterCost(V)or 0
if a.person.cash<an.FORMATS[V][4]+an.start(V)+cw then return false,b(false,'You need ')..a.dollars(an.FORMATS[V][4]+an.start(V)+cw)..'.'end
local Y,B=an.openNew(g,V,an.start(V),nil,false,C)if not Y then return false,B end
a.person.cash=a.person.cash-cw
A.perm[A.key(g,V,C)]=nil
A.settle(an.firms[#an.firms],l)return true
end
end,
[15]=function(H,an,b,A,S,ah,a,n,P,J,x,N,v)
return function()local g,i=n.S(a.hero),A.pick
local r=g and n.Cities()[g]if not r or r.ghost or not i then a.screen='business';return end
local p=ah.districts(r)i.d=P(i.d or p,1,p)local aT=an.chosenBranch or 1
a.header(b(false,'A permit for production'),A.title(i.f,aT))local k=A.app
if k then
a.wrap(b(false,'The committee is considering: ')..A.title(k.f,k.b)..', '..n.title(n.Cities()[k.c])..b(false,'. The answer in days: ')..x(1,k.t-v())..'.',90,444,28)
if k.c==g and S.mayorCid~=g then a.btn(8,230,464,62,b(false,'Talk to the mayor'),function()A.go({k='permit',f=k.f,b=k.b,d=k.d})end)end
a.btn(8,304,464,62,b(false,'Withdraw the application'),function()H.tx(function()A.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local l=A.granted(g,i.f,aT)if l then
a.wrap(b(false,'The permit is here: ')..a.Ward.name(g,l.d or 1)..b(false,', days left ')..l.t-v()..b(false,'. The business will open in this district, the plot is set aside.')..(l.k and b(false,' The paper demands filters: another ')..a.dollars(A.filterCost(i.f))..'.'or''),90,444,27)
local dc=an.FORMATS[i.f][4]+an.start(i.f)+(l.k and A.filterCost(i.f)or 0)a.btn(8,260,464,70,b(false,'Open · ')..a.dollars(an.FORMATS[i.f][4]+an.start(i.f)+(l.k and A.filterCost(i.f)or 0)),function()if a.person.cash<dc then an.credit(dc,a.upper(A.title(i.f,aT)),function()return A.open(g,i.f,aT)end);return end
local Y,j=A.open(g,i.f,aT)if Y then a.screen='business';a.filter=1;a.navFilter=true else a.err=j end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b(false,'Where to put it'),448,20)local z=J(464/p)for e=1,p do
a.btn(8+(e-1)*z,102,z-4,54,p==1 and b(false,'By the village')or a.Ward.name(g,e),function()i.d=e end)
if e==i.d then a.ink(14+(e-1)*z,148,z-16,5)end
end
a.btn(8,166,464,54,(i.k and'● 'or'○ ')..b(false,'Fit filters · ')..a.dollars(A.filterCost(i.f)),function()i.k=not i.k end)local c,ac=A.chance(g,i.f,aT,i.d,i.k)a.bar(236,b(false,'Chance'),c,100)
local d=280
for e=1,N(5,#ac)do a.bold(16,d,(ac[e][1]>0 and'+'or'')..ac[e][1],60,19);a.text(80,d,b(ac[e][2],ac[e][3]),384,19);d=d+28 end
d=432
local function ar(aU)return function()local Y,j=aU();if not Y then a.err=j or b(false,'Not now.')end end end
a.btn(8,d,464,62,b(false,'File the application · 1 h, ')..a.dollars(A.fee(g)),ar(function()return A.file(g,i.f,aT,i.d,i.k)end))if S.mayorCid==g then
a.btn(8,d+72,464,62,b(false,'Sign it yourself'),function()
a.confirm(b(false,'Sign it yourself?'),b(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()A.sign(g,i.f,aT,i.d)end,b(false,'Sign'))
end)else a.btn(8,d+72,464,62,b(false,'Talk to the mayor'),function()A.go({k='permit',f=i.f,b=aT,d=i.d})end)end
a.wrap(b(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),d+148,444,23,4)
a.bottom(a.go('business'))end
end,
[16]=function(H,b,s,A,S,d2,w,a,x)
return function()local F=A.office()if not F then a.screen='deals';return end
local g=F=='mayor'and S.mayorCid or A.clerk().cid
a.header(b(false,'How you serve'),F=='mayor'and b(false,'you are the mayor')or A.clerk().posTitle)local d=78
for X,h in ipairs(d2)do
a.card(8,d,464,124,function()H.tx(function()A.st=h[1];return true end)end)if A.st==h[1]then a.box(11,d+3,458,118)end
a.bold(20,d+10,(A.st==h[1]and'● 'or'○ ')..w(h[2])..(h[1]=='take'and' · +'..a.dollars(A.income(g))..b(false,'/wk')or''),430,21)a.wrap(w(h[3]),d+42,432,23,3)d=d+134
end
local u=F=='mayor'and s.susp or A.dirt
a.bar(d+6,b(false,'Traces'),u,100)a.wrap((A.st=='honest'and F=='clerk'and b(false,'Weeks to the rise: ')..x(1,12-A.honor)..'. 'or'')
..b(false,'Order in the country: ')..A.lawWord(g)..b(false,'. The stricter it is, the sooner traces are found.'),d+46,444,24,3)a.bottom(a.go('deals'))end
end,
[17]=function(aF,H,o,a6,b,w,a,n,q,bk,x,v)
return function(e)local f,g=a.person,n.S(a.hero)local B,I=o.find(f,e)if not B or not g then return false end
if bk(B)then return false,b(false,'The treatment still holds.')end
local aa,aJ=a6.localClinicState(g)if aa~='open'then return false,aJ end
local p=o.price(e,B.s)if f.cash<p then return false,b(false,'You need ')..a.dollars(p)..'.'end
if not a.Week.spend(240)then return false,a.err end
return H.tx(function()f.cash=f.cash-p
local c8,em,ea=o.odds(e,B.s)local M=q(100)if M<=ea then o.die(e,b(false,'The operation took three hours. The surgeon did all he could.'));return true end
if aF[e][5]then f.energy=x(5,f.energy-40)end
local i=q(100)if i<=c8 then table.remove(f.ail,I);o.msg=w(aF[e][1])..b(false,': cured.')elseif i<=c8+em then B.h=v()+182;B.s=x(1,B.s-1);o.msg=w(aF[e][1])..b(false,': it has gone quiet. Repeat the treatment in half a year.')
else B.f=v();o.msg=w(aF[e][1])..b(false,': it did not help. You may try again.')end
a.log(b(false,'Hospital'),o.msg)return true
end)end
end,
[18]=function(H,o,a6,b,a,n,v)
return function()
local f,g=a.person,n.S(a.hero)if not g then return false,b(false,'Doctors are found in towns.')end
local aa,aJ=a6.localClinicState(g)if aa~='open'then return false,aJ end
if f.cash<8 then return false,b(false,'The check-up costs $8.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()f.cash=f.cash-8;f.exam=v()local p=0
for X,B in ipairs(f.ail or{})do if not B.v then p=p+1;B.v=1 end end
o.msg=p>0 and b(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or b(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
end,
[19]=function(H,o,a6,b,a,n,x)
return function()
local f,g=a.person,n.S(a.hero)local i=f.inj
if not i or i.c then return false,b(false,'The injury is being treated.')end
if not g then return false,b(false,'Doctors are found in towns.')end
local aa,aJ=a6.localClinicState(g)
if aa~='open'then return false,aJ end
if f.cash<12 then return false,b(false,'You need $12.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()f.cash=f.cash-12;i.c=1;i.w=x(1,math.ceil(i.w*0.6));o.msg=b(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
end,
[20]=function(o,b,a,q,eu)
return function(en)local f=a.person
if not f or not f.alive or a.noEvents then return end
if eu(en*0.012*(a.year<1960 and 1.3 or 1))then
if q(100)<=14 then o.die('crash',b(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
a.err=o.hurt(f,({'ribs','head','leg','arm'})[q(4)],b(false,'An accident on the way.'))if a.Maim and q(100)<=7 then a.err=a.Maim.give(f,({'leg','lame','eye','arm'})[q(4)],b(false,'An accident on the way.'))or a.err end
end
end
end,
[21]=function(aF,o,b,w,a,n,bk,N)
return function(f)local ac,h={},0
local function z(p,bI,bA)if p>=0.1 then h=h+p;ac[#ac+1]={p,b(bI,bA)}end end
z(o.ageRisk(f),'возраст','age')
for X,B in ipairs(f.ail or{})do
if B.v or B.s>=2 then local u=aF[B.k];if u[3]>0 and not bk(B)then z(B.s==3 and N(90,u[3]*40)or B.s==2 and u[3]*9 or u[3]*2.5,a.lower(w(u[1])),a.lower(w(u[1])))end end
end
local K,r=a.Jobs and a.Jobs.current,n.city(a.hero)if K and(K.load or 1)>=2 then z((K.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(f.health or 80)<40 then z((40-f.health)*0.8,'слабое здоровье','poor health')end
if(f.illness or 0)>=2 then z(f.illness*12,'тяжёлая болезнь','a serious illness')end
if(f.satiety or 60)<20 then z(15,'голод','hunger')end
if f.housing=='none'and not f.tent then z(4,'ночёвки на улице','nights in the open')end
if r and r.d and r.d.safe and r.d.safe<=4 then z((5-r.d.safe)*0.22,'опасный город','a dangerous town')end
z(0.6,'случай','chance')table.sort(ac,function(l,d)return l[1]>d[1]end)return N(99,h),ac
end
end,
[22]=function(aF,o,W,dL,b,d1,w,a,n,bk,N,v,E)
return function()local f=a.person
local M,ac=o.risk(f)a.header(b(false,'Health'),a.years(W.age(f))..b(false,' · the most health ')..W.healthCap(f))a.bar(76,b(false,'Health'),f.health,100)a.bold(16,108,b(false,'Risk to die within a year: ')..(M<1 and'<1'or tostring(E(M)))..'%',448,22)
local h=''for e=1,N(4,#ac)do h=h..(e>1 and', 'or'')..ac[e][2]..' '..(ac[e][1]<1 and'<1'or tostring(E(ac[e][1])))end
local d=a.wrap(b(false,'It is made of: ')..h..'.',138,444,22,2)+6
a.line(14,d,466,d);d=d+8
local function ar(aU)return function()local Y,j=aU();if not Y then a.err=j or b(false,'Not now.')else a.err=o.msg end;o.msg=nil end end
if(f.illness or 0)>0 then
a.card(8,d,464,58,a.go('clinic'));a.bold(18,d+6,W.illName(f.illness),420,19);a.text(18,d+32,b(false,'a chill or fever: a doctor or medicine'),420,16);a.bold(446,d+12,'›',22,26);d=d+64
end
if f.inj then
a.card(8,d,464,58);a.bold(18,d+6,w(dL[f.inj.k][1]),300,19);a.text(18,d+32,b(false,'heals in weeks: ')..f.inj.w..(f.inj.c and b(false,' · treated')or''),310,16)if not f.inj.c then a.btn(344,d+6,122,46,b(false,'Treat · $12'),ar(o.heal))end
d=d+64
end
if a.Maim and n.S(a.hero)then local bP=a.Maim.rows(f,d);if o.msg then a.err=o.msg;o.msg=nil end;d=bP end
local be=0
for X,B in ipairs(f.ail or{})do
if(B.v or B.s>=2)and d<540 then
be=be+1
a.card(8,d,464,58);a.bold(18,d+6,w(aF[B.k][1])..' · '..w(d1[B.s]),320,18)
a.text(18,d+32,bk(B)and b(false,'quiet, days left: ')..B.h-v()or w(aF[B.k][2]),320,16)if not bk(B)then
a.btn(344,d+6,122,46,b(false,'Treat'),function()local c,O,u=o.odds(B.k,B.s)a.confirm(w(aF[B.k][1]),a.upper(w(aF[B.k][6]))..', '..a.dollars(o.price(B.k,B.s))..b(false,'. Cures it: ')..c..b(false,'%, quiet for half a year: ')..N(100-c,O)..'%'..(u>0 and b(false,'. Risk to die on the table: ')..u..'%'or'')..'.',ar(function()return o.treat(B.k)end),b(false,'Treat it'))
end)end
d=d+64
end
end
if be==0 and not f.inj and(f.illness or 0)==0 then d=a.wrap(b(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),d+6,444,24)+8 end
a.btn(8,610,228,62,b(false,'Check-up · 2 h, $8'),ar(o.exam))a.btn(244,610,228,62,b(false,'Hospitals'),a.go('clinic'))if f.exam then a.text(16,582,b(false,'Last check-up, days ago: ')..v()-f.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
end,
[23]=function(a,n,aM,x,E)
return function(g,j)
local r,at=n.Cities()[g],{}if j=='plane'then
local cX,bP=n.xy(r.cells[1])for U,c in ipairs(n.Cities())do if U~=g and not c.ghost and(c.air or c.class>=3)then
local dE,dF=n.xy(c.cells[1]);local u=x(aM(cX-dE),aM(bP-dF));local ag={}for e=0,u do ag[e+1]=1+E(cX+(dE-cX)*e/u)+E(bP+(dF-bP)*e/u)*a.cols end
if u>=4 then at[#at+1]={U,u,ag}end
end end
else
local aV,i,e,bz={},{},1,{}for X,c in ipairs(r.cells)do aV[c]=0;bz[c]=0;i[#i+1]=c end
if r.stop and not aV[r.stop]then aV[r.stop]=0;bz[r.stop]=0;i[#i+1]=r.stop end
local dw={[g]=true}while e<=#i do
local I=i[e];e=e+1
local h=n.S(I)if h and not dw[h]and not n.Cities()[h].ghost and(j~='train'or n.Cities()[h].station)then
dw[h]=true
local ag,k={},I
while k and k~=0 do table.insert(ag,1,k);k=aV[k]end
if#ag>=3 then at[#at+1]={h,#ag-1,ag}end
end
if bz[I]<60 then for u=1,6 do
local K=n.near(I,u)if K and not aV[K]and(j=='train'and n.railed(I,K)or j~='train'and n.road(I,K))then aV[K]=I;bz[K]=bz[I]+1;i[#i+1]=K end
end end
end
end
table.sort(at,function(k,C)if k[2]~=C[2]then return k[2]<C[2]end;return k[1]<C[1]end)
return at
end
end,
[24]=function(bp,ao,D,a,J,x,N,v,eC,E,eY)
return function()local K,j=ao.current,D.mode()if not j then return{}end
local aB=K.cid..':'..v()..':'..j..D.n
if D.day and D.day.k==aB then return D.day.l end
local aw,aP=eY(K.cid,j),{}local eg=j=='call'and 9 or({14,22,34,99})[D.grade()]*(j=='plane'and 2 or 1)while#aw>2 and aw[#aw][2]>eg do aw[#aw]=nil end
for e=1,N(3,#aw)do
local k,C=J((e-1)*#aw/N(3,#aw))+1,J(e*#aw/N(3,#aw))
local z=aw[k+a.roll(K.cid*7+e,v()+D.n,C-k+1)-1]local O=x(1,E(z[2]*eC(j)))aP[e]={to=z[1],d=z[2],path=z[3],h=O,pay=x(3,E(K.weeklyPay*((j=='call'and 0.06 or 0.1)+O*0.016))),g=a.roll(K.cid+e,v()+5,#bp)}end
D.day={k=aB,l=aP}return aP
end
end,
[25]=function(a,n,J)
return function(c)local k,C=c.path,c.n
local aV,dB=J((c.i-1)*(#k-1)/C)+1,J(c.i*(#k-1)/C)+1
local h={a=aV,b=dB,hill=0,wood=0,water=0}for e=aV+1,dB do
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
[26]=function(H,ao,b,D,a,n,P,q,N,v,E,cR,bO)
return function(F)local K,f=ao.current,a.person
if D.cur then return false end
if D.mode()=='call'and v()<(D.rest or 0)then a.err=b(false,'The next call comes in days: ')..D.rest-v()..'.';return false end
if n.S(a.hero)~=K.cid then a.err=b(false,'A run begins in the town of your job.');return false end
if f.energy<45 then a.err=b(false,'The tired are not let drive: you need 45 energy.');return false end
if(f.illness or 0)>0 or f.inj then a.err=b(false,'The doctor did not let you go.');return false end
if K.lastShiftDay==v()or(a.hour or 8)>12 then a.err=b(false,'Too late today. Runs leave in the morning.');return false end
return H.tx(function()local c={m=D.mode(),h=K.cid,to=F.to,path=F.path,d=F.d,hrs=F.h,pay=F.pay,g=F.g,n=#F.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local df=c.m=='call'and P(E(F.d/2),2,4)or P(E(F.d/3),3,6)if c.m=='plane'then c.n=df else c.q=N(1,df/c.n)end
if c.m=='call'then D.rest=v()+10;c.todo=1 end
if c.m=='bus'then c.pax=8+q(14)elseif c.m=='plane'then c.pax=4+q(a.year<1950 and 8 or 40)end
D.cur=c;K.lastShiftDay=v();cR(c);bO(c);a.screen='run'return true
end)end
end,
[27]=function(W,ao,D,a,P,q,x)
return function(c,ai)local f=a.person
c.late=c.late+(ai.t or 0);c.load=P(c.load+(ai.l or 0),0,100);c.z=c.z+(ai.z or 0);c.fuel=P(c.fuel+(ai.fu or 0),0,100)c.used=c.used+x(0,ai.t or 0);c.clock=c.clock+(ai.t or 0)/60
f.cash=f.cash+(ai.c or 0);f.mood=P((f.mood or 60)+(ai.m or 0),0,100)
if ai.f and a.Politics then a.Politics.addFame(c.h,ai.f)end
if ai.k then W.gainCraft(f,ao.current and ao.current.craftId or 19,ai.k)end
if ai.r and q(100)<=ai.r then D.crash(c)end
end
end,
[28]=function(b,D,a,q,x)
return function(c)local f=a.person
c.load=x(0,c.load-35);c.late=c.late+50;c.used=c.used+50
if q(100)<=(c.m=='plane'and 12 or 5)then
a.Body.die('crash',c.m=='plane'and b(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or b(false,'It was not far to the town. Others delivered the load.'))
D.cur=nil;return
end
c.msg=(c.msg or'')..' '..(a.Body.hurt(f,({'ribs','arm','head','cut'})[q(4)],b(false,'An accident on the run.'))or'')end
end,
[29]=function(W,ao,bh,a,P,x,E,bK)
return function(c,e)local h,K=bK(c),ao.current
local M
if c.m=='plane'then M=e==1 and 3+h.hill*5+(c.wx==3 and 10 or 0)or e==2 and(c.wx==1 and 4 or c.wx==4 and 20 or 12)or 4+(c.wx==2 and 5 or 0)
else
local du=c.m=='train'and 0.5 or 1
M=5+h.hill*4+(h.river and 2 or 0)+(h.night and 5 or 0)+(bh.ADD[c.wx]+(c.wx==5 and(h.hill>0 or h.river)and 8 or 0))*du
M=M*({0.35,1,1.4+(bh.FAST[c.wx]-1.4)*du})[e]end
M=M*(1+x(0,c.z-40)/50)*(1.15-W.craftLevel(a.person,K and K.craftId or 19)/160)
return P(E(M*(c.q or 1)),1,85)end
end,
[30]=function(H,ch,b,D,w,d6,a,n,P,q,a9,x,N,E,bK,bO)
return function(e)local c=D.cur
if not c or c.ev or c.fin then return false end
if c.broken then a.err=b(false,'First mend the vehicle.');return false end
return H.tx(function()local h,f=bK(c),a.person
local i=c.q or 1;c.sp=e
local j,cN=D.minutes(c,e),D.risk(c,e)c.msg=nil
c.late=c.late+j-(c.q and c.hrs*60/c.n*1.04 or E(c.hrs*60/c.n*1.04));c.used=c.used+j;c.clock=c.clock+j/60
c.z=c.z+(c.m=='plane'and 5 or({6,7,10})[e]*i)+(h.night and 5*i or 0)if c.m=='plane'then c.fuel=c.fuel-E(86/c.n*(1-c.wind[e]*0.1)*(e==3 and 1.12 or 1))
elseif c.m=='train'and a.year<1956 then
c.st=c.st-({10,18,30})[e]*i-N(12,h.hill*5*i)if c.st<=0 then c.st=35;c.late=c.late+30;c.used=c.used+30;c.msg=b(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else c.fuel=c.fuel-(c.q and 92/c.n*({0.8,0.95,1.15})[e]or E(80/c.n*({0.85,1,1.4})[e]))end
if c.fuel<=0 then
c.fuel=25
if c.m=='plane'then c.late=c.late+90;c.load=x(0,c.load-40);c.used=c.used+90;c.msg=b(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else c.late=c.late+40;c.used=c.used+40;c.msg=b(false,'Out of petrol. Forty minutes on foot with a can to a village and back.')end
end
if q(100)<=cN then
local bc=q(3)if c.q and c.m~='train'and a.Fix and c.i<c.n and q(100)<=55 then a.Fix.breakdown(c)else
c.msg=(c.msg and c.msg..' 'or'')..w(d6[c.m][bc])a9(c,12+q(18));c.load=x(0,c.load-5-q(14))if q(100)<=7 then D.crash(c)end
end
end
if not f.alive then return true end
if c.m=='bus'and h.town and not c.q then local p=q(9)-4;c.pax=P(c.pax+p,2,40)end
if c.q and c.m=='bus'and D.here(c)and c.stop~=c.i and not(c.i>1 and n.S(c.path[c.i+1])==n.S(c.path[c.i]))then
c.load=x(0,c.load-12);c.msg=(c.msg and c.msg..' 'or'')..b(false,'You passed the stop. Three wanted to get off and now tell everyone so.')
end
c.i=c.i+1
if c.i>c.n then
c.i=c.n;c.over=1
if c.m=='train'then c.fin={w=q(3),s=q(3),wx=c.wx}elseif c.m=='plane'then c.fin={w=q(4),g=1}else D.arrive()end
return true
end
bO(c)local r=c.q and D.here(c)if r and r~=c.seen then c.seen=r;c.msg=(c.msg and c.msg..' 'or'')..b(false,'You drove into ')..n.title(n.Cities()[r])..(c.m=='train'and'.'or b(false,'. There is a filling station here.'))end
if not c.broken and q(100)<=55*i then
local aw=#ch[c.m];local B=q(aw);if B==c.last then B=B%aw+1 end
c.ev=B;c.last=B
end
return true
end)end
end,
[31]=function(H,b,D,a,P,q,cz,x,N)
return function()local c=D.cur
if not c or c.ev or c.fin then return false end
local r=c.q and D.here(c)if c.z<10 and not(r and c.m=='bus'and c.stop~=c.i)then a.err=b(false,'You are not tired yet, and nobody gets off here.');return false end
return H.tx(function()c.z=x(0,c.z-22);cz(c,{t=r and c.m=='bus'and 8 or 15})c.msg=b(false,'You stood a while. Your legs remembered what they are for.')if r and c.m=='bus'and c.stop~=c.i then local aP,dl=q(5),q(6);c.stop=c.i;c.pax=P(c.pax-aP+dl,2,40);c.load=N(100,c.load+6);c.msg=b(false,'A stop. Got off: ')..aP..b(false,', got on: ')..dl..'.'end
return true
end)end
end,
[32]=function(H,b,D,a,cz)
return function()local c=D.cur
if not D.here(c)then a.err=b(false,'Petrol is sold only in towns. Drive on to the next one.');return false end
if c.fuel>92 then a.err=b(false,'The tank is full.');return false end
if a.person.cash<2 then a.err=b(false,'You need $2.');return false end
return H.tx(function()a.person.cash=a.person.cash-2;c.fuel=100;cz(c,{t=8});c.msg=b(false,'A full tank. The man wiped the windscreen and asked how things are where you come from.');return true end)
end
end,
[33]=function(H,b,D,a,P,q,a9,x,N,E)
return function(e)local c=D.cur;local V=c.fin
local ak=P(4-E((V.w+V.s+(V.wx>1 and 2 or 0))/2.4),1,3)return H.tx(function()c.fin=nil
if e==ak then c.load=N(100,c.load+6);c.msg=b(false,'You stopped door to door. The stationmaster saluted.')elseif e<ak then a9(c,8);c.msg=b(false,'You braked early and crept to the platform before the band.')
else c.load=x(0,c.load-22);c.msg=b(false,'You overshot the platform by two carriages. The suitcases went on foot.');if e-ak>1 and q(12)==1 then D.crash(c)end end
if a.person.alive then D.arrive()end
return true
end)end
end,
[34]=function(H,b,D,a,q,x,N)
return function(e)local c=D.cur;local V=c.fin
return H.tx(function()if e==5 then
if c.fuel<12 then a.err=b(false,'Not enough petrol for another circle.');return false end
c.fuel=c.fuel-10;c.late=c.late+8;V.w=q(4);return true
end
c.fin=nil
local dp=(e-V.w)%4
if dp==0 then c.load=N(100,c.load+8);c.msg=b(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif dp==2 then c.load=x(0,c.load-25);c.msg=b(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if q(100)<=5 then D.crash(c)end
else c.load=x(0,c.load-10);c.msg=b(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if a.person.alive then D.arrive()end
return true
end)end
end,
[35]=function(W,ao,b,dV,D,w,cl,a,n,P,J,x,N,v,E)
return function()local c,K,f=D.cur,ao.current,a.person
local cu=c.back and c.h or c.to
local cE=x(1,E(c.used/60))if c.q and c.plan then c.late=E(c.used-c.plan)end
if K then K.leaveUntil=v()+J(cE/12)+6 end
f.energy=x(8,f.energy-E(c.z*0.7))
c.at=1;c.over=nil;c.used=0;c.late=E(c.late);c.load=E(c.load)if c.q and c.m~='train'then c.fuel=100;if not c.back then c.msg=(c.msg and c.msg..' 'or'')..b(false,'They filled the tank at the terminus.')end end
D.quiet=true
local Y=cl.ride(cE,'ride',n.Cities()[cu].cells[1])D.quiet=nil
if not Y or not f.alive then D.cur=nil;return end
D.km=D.km+c.d*10
if not c.back then
c.z=0;a.Items.syncHousing()a.screen='run'return
end
local bE,m=c.late+(c.out or 0),3
if bE>10 then m=m-1 end;if bE>45 then m=m-1 end;if bE>120 then m=m-1 end;if c.load<75 then m=m-1 end;if c.load<45 then m=m-1 end
if c.m=='call'then m=c.stars and x(0,c.stars-(m<2 and 1 or 0))or 0 end
m=x(0,m)local ay=E(c.pay*({0.2,0.6,1,1.35})[m+1])D.n=D.n+1;D.best=x(D.best,c.d*10)f.cash=f.cash+ay
local h=({b(false,'The run went badly.'),b(false,'You got there, and that will do.'),b(false,'A good run.'),b(false,'A run like clockwork.')})[m+1]
h=h..' '..(bE>5 and b(false,'Minutes late: ')..bE or b(false,'On time'))..'. '..w(dV[c.m])..': '..c.load..'%. '..b(false,'Run money ')..a.dollars(ay)..'.'if K then
K.leaveUntil=0;K.shiftsDone=N(6,(K.shiftsDone or 0)+P(E(cE*2/8),1,4));K.lastShiftDay=v()
local aE=1+m;W.gainCraft(f,K.craftId or 19,aE);h=h..' '..W.craftName(K.craftId or 19)..' +'..aE..'.'end
if D.n%6==0 and D.n<=18 then h=h..b(false,' You are trusted with longer runs.')end
a.log(b(false,'Run'),n.title(n.Cities()[c.to])..'. '..h)
D.cur=nil;D.last=(c.msg and c.msg..' 'or'')..h
a.Items.syncHousing();a.screen='run'end
end,
[36]=function(H,b,D,a,q,x,cR,bO)
return function()local c,f=D.cur,a.person
if not c or not c.at then return false end
if f.energy<30 then a.err=b(false,'Sleep first: you need 30 energy.');return false end
if(a.hour or 8)>16 then a.err=b(false,'They will not let you out at night. In the morning.');return false end
return H.tx(function()local i={};for e=#c.path,1,-1 do i[#i+1]=c.path[e]end
c.path,c.back,c.at,c.i,c.clock,c.fuel,c.z,c.st,c.msg,c.ev,c.seen,c.stop=i,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
c.out=c.q and x(0,c.late)or nil;cR(c)if c.pax then c.pax=5+q(16)end
bO(c);a.screen='run'return true
end)end
end,
[37]=function(bh,a,n,J,x,N)
return function(c)local ez=a.oy;a.oy=0
local ap=c.at and#c.path or N(#c.path,J((c.i-(c.over and 0 or 1))*(#c.path-1)/c.n)+1)
local dt=n.travel(c.path,ap,c.m=='plane')local l,d=dt(c.path[ap])if c.m=='plane'then
local ab,Z=dt(c.path[#c.path]);local u=x(1,((ab-l)^2+(Z-d)^2)^0.5)for e=34,N(u,420),22 do local k,C=l+(ab-l)*e/u,d+(Z-d)*e/u;local B,V=k+(ab-l)*12/u,C+(Z-d)*12/u
if k>2 and k<478 and B>2 and B<478 and C>90 and C<425 then for i=-1,1 do a.line(k,C+i,B,V+i)end end end
end
if c.wx and not c.at then bh.paint(c.q and c.wx or c.wx,86,428)end
a.cut(l-30,d-21,60,36);a.box(l-30,d-21,60,36);a.box(l-29,d-20,58,34);a.pic(c.m,l,d-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=ez
end
end,
[38]=function(H,dH,bp,ch,dK,ao,b,D,dY,d0,bh,w,a,n,d7,aM,c7,J,cA,a9,x,E,eI,bK)
return function()local c,K=D.cur,ao.current
if not c then
local j=D.mode()if not j then a.screen='jobs';return end
a.header(j=='call'and b(false,'Calls to the villages')or b(false,'Runs'),b(false,'leave in the morning · runs ')..D.n..b(false,', km ')..D.km)local d=80
if D.last then d=a.wrap(D.last,d,444,24,7)+12 end
local at=D.offers()if#at==0 then a.wrap(j=='plane'and b(false,'There are no other airfields yet.')or b(false,'Nowhere to go: no town is linked with this one.'),d,444,26)end
for e,F in ipairs(at)do
a.card(8,d,464,96,function()D.last=nil;D.start(F)end)a.bold(18,d+8,n.title(n.Cities()[F.to]),290,22);a.bold(330,d+8,a.dollars(F.pay),110,22)a.text(18,d+40,F.d*10 ..b(false,' km · hours one way ')..F.h,430,18)
a.text(18,d+66,j=='call'and w(dH[K.craftId])or j=='lorry'and b(false,'load: ')..w(bp[F.g])or j=='train'and b(false,'a passenger train')or j=='bus'and b(false,'with stops on the way')or b(false,'passengers and mail'),430,17)
a.text(446,d+34,'›',20,24)d=d+104
end
if d<560 then a.wrap(j=='call'and b(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or b(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),d+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not c.at and not c.ev and not c.fin and a.Rules.gate('run')then return end
local cu=c.back and c.h or c.to
eI(c)a.header(n.title(n.Cities()[c.back and c.to or c.h])..' - '..n.title(n.Cities()[cu]),c.at and b(false,'arrived')or c7(c)..' · '..w(d7[c.wx])..b(false,' · km left ')..c.d*10-J(c.d*10*(c.i-1)/c.n))
if c.at then
a.wrap((c.msg and c.msg..' 'or'')..b(false,'You are in ')..n.title(n.Cities()[c.to])..(c.late>5 and b(false,', minutes late: ')..c.late or b(false,', on time'))..'. '..b(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if c.todo and a.Hands then a.btn(8,548,464,60,b(false,'Get to work'),function()if a.person.energy<15 then a.err=b(false,'Rest first: you need 15 energy.')else H.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,b(false,'The run home'),c.todo and function()a.confirm(b(false,'Leave without doing the work?'),b(false,'They waited for you. Such a trip is hardly paid.'),D.home,b(false,'Leave'))end or D.home)
a.btn(244,616,228,62,b(false,'Look round the town'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if c.q then
local p,da=D.spare(c),c.t0+c.plan/60
a.text(16,418,b(false,'Due ')..c7({clock=da})..(da>=24 and b(false,' tomorrow')or'')..(p>=0 and b(false,' · to spare: ')or b(false,' · late by: '))..aM(p),300,17)
else a.text(16,418,c.late>5 and b(false,'Late, min: ')..E(c.late)or c.late<-5 and b(false,'Early, min: ')..-E(c.late)or b(false,'On schedule'),220,17)end
if c.pax then a.text(c.q and 324 or 246,418,b(false,'On board: ')..c.pax,c.q and 142 or 220,17)elseif c.m=='lorry'then a.text(324,418,w(bp[c.back and c.g%#bp+1 or c.g]),142,17)end
local cQ=c.m=='train'and a.year<1956
cA(16,440,c.m=='lorry'and b(false,'Load is whole')or c.m=='train'and b(false,'Order')or b(false,'Content'),c.load)cA(246,440,cQ and b(false,'Steam')or b(false,'Fuel'),cQ and c.st or c.fuel)
cA(16,460,b(false,'Tiredness'),c.z)a.line(14,482,466,482)local d=488
if c.msg and not c.fin then d=a.wrap(c.msg,d,444,19,3)+4 end
if c.broken and a.Fix then return a.Fix.panel(c,d,'run')end
if c.ev then
local B=ch[c.m][c.ev]d=a.wrap(w(B[1]),d,444,22,4)+8
for e=1,2 do a.btn(8,652+(e-1)*62,464,58,w(B[e+1][1]),function()D.answer(e)end)end
return
end
if c.fin then
local V=c.fin
if c.m=='train'then
d=a.wrap(b(false,'The platform is ahead. The train is ')..w(({{false,'light'},{false,'usual'},{false,'heavy'}})[V.w])..b(false,', the speed is ')..w(({{false,'low'},{false,'middling'},{false,'full'}})[V.s])..b(false,', the rails are ')..(V.wx>1 and b(false,'wet')or b(false,'dry'))..b(false,'. The heavier, faster and wetter, the earlier one brakes.'),d,444,24,5)+10
for e,p in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do a.btn(8,594+(e-1)*60,464,56,w(p),function()D.brake(e)end)end
else
d=a.wrap(b(false,'The strip is below. The wind blows ')..w(dY[V.w])..b(false,'. One lands into the wind: point the nose where it comes from.'),d,444,24,4)+10
d=586
for e,p in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do a.btn(8+(e-1)%2*236,d+J((e-1)/2)*62,228,56,w(p),function()D.land(e)end)end
a.btn(8,d+124,464,54,b(false,'Circle again · fuel -10'),function()D.land(5)end)
end
return
end
local h=bK(c)local k={}if h.hill>0 then k[#k+1]=b(false,'hills')end
if h.wood>0 then k[#k+1]=b(false,'forest')end
if h.water>0 then k[#k+1]=b(false,'water')end
if h.river and c.m~='plane'then k[#k+1]=b(false,'a bridge')end
if h.night then k[#k+1]=b(false,'night')end
if h.town and h.town~=D.here(c)then k[#k+1]=b(false,'the town of ')..n.title(n.Cities()[h.town])end
if c.q then d=a.wrap(b(false,'Weather: ')..bh.ahead(c.sky,c.i)..'.',d,410,21,2)end
if d<570 then d=a.wrap(b(false,'Ahead: ')..(k[1]and table.concat(k,', ')or b(false,'an even road'))..'.',d,410,21,1)+4 end
d=606
for e=1,3 do
local l=8+(e-1)*156
a.card(l,d,152,96,function()D.go(e)end)a.bold(l+4,d+8,w((c.m=='plane'and dK or d0)[e]),144,20,true)a.text(l+4,d+38,c.m=='plane'and(c.wind[e]>0 and b(false,'tail wind ')..c.wind[e]or c.wind[e]<0 and b(false,'head wind ')..-c.wind[e]or b(false,'calm'))or x(1,E(D.minutes(c,e)))..b(false,' min'),144,16,true)
a.text(l+4,d+66,b(false,'risk ')..D.risk(c,e)..'%',144,17,true)end
d=d+104
local z=c.q and 152 or 228
a.btn(8,d,z,56,b(false,'Stop'),D.halt)if cQ then a.btn(c.q and 164 or 244,d,z,56,b(false,'Coal'),function()H.tx(function()c.st=c.st+26;c.z=c.z+4*(c.q or 1);if c.st>100 then c.st=70;a9(c,10);c.load=x(0,c.load-6);c.msg=b(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif c.m~='plane'then a.btn(c.q and 164 or 244,d,z,56,D.here(c)and b(false,'Petrol · $2')or b(false,'Petrol'),D.fill)end
if c.q then a.btn(320,d,152,56,b(false,'Drive on'),D.onward)end
a.Rules.mark('run',440,566)end
end,
[39]=function(aq,aR,W,ao,b,w,a,q,x,N,v,E)
return function(au,eW)local c,f,K=aR.cur,a.person,ao.current
c.stars,c.text=au,eW
a.Odds.xp(2+au*3)if c.gig then c.gain=a.Gigs.done(c,au);return end
local bd=a.Runs and a.Runs.cur
if bd and bd.at and bd.todo then bd.todo,bd.stars=nil,au end
if#aR.log<4 and(au==3 and q(2)==1 or au==0 and q(3)==1)then aR.log[#aR.log+1]={k=c.k,s=au,d=v()+15+q(40)}end
local h=''aR.n=aR.n+1;if au==3 then aR.three=aR.three+1 end
if K then
local ay=au>0 and x(1,E(K.weeklyPay*({0.04,0.09,0.16})[au]))or 0
if ay>0 then f.cash=f.cash+ay;h=b(false,'Extra pay ')..a.dollars(ay)..'. 'end
local aE=({1,1,2,4})[au+1];W.gainCraft(f,K.craftId or 3,aE);h=h..W.craftName(K.craftId or 3)..' +'..aE..'. 'if au==0 then f.stress=N(100,(f.stress or 0)+8);h=h..b(false,'Stress +8. ')end
if au==3 then
f.mood=N(100,(f.mood or 60)+8)if a.Politics then a.Politics.addFame(K.cid,2)end
h=h..b(false,'People talk of you. ')if aR.three%5==0 then f.hasRec=true;h=h..b(false,'The boss wrote you a reference. ')end
end
end
c.gain=h
a.log(b(false,'Work'),w(aq[c.k].name)..': '..({b(false,'a failure'),b(false,'it will do'),b(false,'well done'),b(false,'brilliant')})[au+1]..'.')end
end,
[40]=function(bR,bS,aM,q,J,ca)
return function(c,bb)c.w,c.h=bb==1 and 4 or 5,bb==3 and 5 or 4
local z,O=c.w,c.h
local ad
for X=1,60 do
local ap,bm,ag=1,{[1]=true},{1}
while ap~=z*O do
local F={}for u=1,4 do local l,d=(ap-1)%z+bR[u],J((ap-1)/z)+bS[u];if l>=0 and l<z and d>=0 and d<O and not bm[1+l+d*z]then F[#F+1]=1+l+d*z end end
if#F==0 then break end
ap=F[q(#F)];bm[ap]=true;ag[#ag+1]=ap
end
if ap==z*O and(not ad or aM(#ag-(z+O+1))<aM(#ad-(z+O+1)))then ad=ag end
end
ad=ad or(function()local i={};for l=1,z do i[l]=l end;for d=2,O do i[#i+1]=d*z end;return i end)()local j={}for I=1,z*O do j[I]=({5,3,3,7,5})[q(5)]end
local function b_(k,C)local B=C-k;return B==1 and 2 or B==-1 and 4 or B==z and 3 or 1 end
for e,I in ipairs(ad)do
local k=e==1 and 4 or b_(I,ad[e-1]);local C=e==#ad and 2 or b_(I,ad[e+1])
j[I]=(1<<(k-1))|(1<<(C-1))end
local ak=0
for I=1,z*O do local p=q(4)-1;local eX=j[I];j[I]=ca(eX,p)end
for X,I in ipairs(ad)do for p=0,3 do local k=j[I];local e=X;local eA=e==1 and 4 or b_(I,ad[e-1]);local eB=e==#ad and 2 or b_(I,ad[e+1]);if ca(k,p)==(1<<(eA-1))|(1<<(eB-1))then ak=ak+p;break end end end
c.m,c.need,c.n=j,ak,0
end
end,
[41]=function(aq,b,a,aS,as,J,N,ca)
return function(c,d)local dg=aq.pipes.lit(c)local h=J(N(420/c.w,440/c.h));local cW=J(240-h*c.w/2)a.text(16,d,b(false,'Turns: ')..c.n..b(false,' · a master needs ')..c.need,448,18);d=d+32
a.ink(cW-16,d+h/2-5,16,11);a.ink(cW+h*c.w,d+h*(c.h-0.5)-5,16,11)for I=1,c.w*c.h do
local l,cf=cW+(I-1)%c.w*h,d+J((I-1)/c.w)*h
a.box(l,cf,h,h)local bw,bx,r=l+h/2,cf+h/2,7
for u=1,4 do if c.m[I]&(1<<(u-1))~=0 then
local cr,a0=u==4 and l or u==2 and bw or bw-r,u==1 and cf or u==3 and bx or bx-r
local cq,cp=u%2==0 and h/2 or r*2,u%2==1 and h/2 or r*2
a.ink(cr,a0,cq,cp);if not dg[I]then if u%2==0 then a.cut(cr,a0+3,cq,cp-6)else a.cut(cr+3,a0,cq-6,cp)end end
end end
if dg[I]then a.ink(bw-10,bx-10,20,20)else a.ink(bw-10,bx-10,20,20);a.cut(bw-7,bx-7,14,14)end
a.hit(l,cf,h,h,aS(function()c.m[I]=ca(c.m[I],1);c.n=c.n+1
local X,Y=aq.pipes.lit(c)if Y then as(c.n<=c.need+3 and 3 or c.n<=c.need*2+4 and 2 or 1,b(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
end,
[42]=function(ao,b,dX,w,d4,a,aS,q,as,J,x)
return function(c,d)local K=ao.current;local r=d4[dX[K and K.craftId or 3]or 3]a.bold(16,d,b(false,'Wanted ')..c.size..b(false,' mm, now ')..c.size+c.over,448,22)
a.text(16,d+30,b(false,'Passes left: ')..c.max-c.n,448,18);d=d+66
local F,z=a.oy,40+c.over*1.7
a.ink(20,d+20,34,170);a.cut(26,d+30,8,150);a.ink(54,d+78,14,54)a.box(68,d+105-z,300,z*2);a.box(69,d+106-z,298,z*2-2)for e=0,7 do a.line(80+e*36,d+105-z,72+e*36,d+105+z)end
for e=0,18 do a.ink(68+e*16,d+64,9,2);a.ink(68+e*16,d+145,9,2)end
a.g:polyline({368,d+105-J(z)+F,386,d+85-J(z)+F,440,d+85-J(z)+F,440,d+105-J(z)+F,368,d+105-J(z)+F})a.text(372,d+52,b(false,'to'),60,16)d=d+226
if c.msg then a.text(16,d,c.msg,448,19,true)end
d=d+34
local cO=({3,2,1})[c.a]local a7={{9,3+cO},{4,cO-1>0 and cO-1 or 1},{1,0}}for e=1,3 do
local l=8+(e-1)*156
a.btn(l,d,152,92,'',aS(function()local k,C=a7[e][1],a7[e][2];local c9=x(1,k-C+q(C*2+1)-1)c.over=c.over-c9;c.n=c.n+1;c.msg=b(false,'Taken off ')..c9..b(false,' mm')
if c.over<0 then
if c.over==-1 then as(1,b(false,'A millimetre too thin. They took the part, but made a face.'))else as(0,b(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif c.over==0 then as(3,b(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif c.n>=c.max then as(c.over<=2 and 2 or c.over<=6 and 1 or 0,b(false,'The tool is blunt. Millimetres over: ')..c.over..'.')end
end))a.text(l+4,d+12,w(r[e]),144,16,true);a.bold(l+4,d+50,a7[e][2]==0 and'1'or x(1,a7[e][1]-a7[e][2])..'-'..a7[e][1]+a7[e][2],144,22,true)end
a.btn(8,d+106,464,58,b(false,'Hand it in as it is'),aS(function()as(c.over<=1 and 3 or c.over<=3 and 2 or c.over<=8 and 1 or 0,b(false,'Handed in. Millimetres over: ')..c.over..'.')end))
end
end,
[43]=function(b,ei,as,ew)
return function(c,eQ,p)local i=c.q[c.i];local ak=i[2]-i[1]if eQ~=ak then c.bad=c.bad+1;c.note=b(false,'Last buyer: wrong, it should be ')..ew(ak)..'.'else c.more=c.more+p-ei(ak);c.note=b(false,'The last buyer is content.')end
c.put={};c.i=c.i+1
if c.i>3 then c.i=3;as(c.bad==0 and(c.more<=1 and 3 or 2)or c.bad==1 and 1 or 0,c.bad==0 and b(false,'The queue melted away. Even the lapdog bowed.')or b(false,'You counted it together, aloud, with the whole shop.'))end
end
end,
[44]=function(ao,b,dT,ck,w,a,aS,as,J)
return function(c,d)local K=ao.current;local s=not c.gig and K and K.craftId==23 and ck or dT
if not c.go then
d=a.wrap(s==ck and b(false,'The film tore. Join the pieces like this:')or b(false,'The waiter said it in one breath:'),d,444,26)+12
for e,I in ipairs(c.s)do a.bold(60,d+(e-1)*46,e..'. '..w(s[I]),380,26)end
a.btn(8,600,464,70,b(false,'Got it'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',aS(function()c.go=1 end));return
end
a.text(16,d,b(false,'What was number ')..#c.put+1 ..'?',448,21);d=d+36
for e=1,#c.s do a.box(8+(e-1)*77,d,72,40);if c.put[e]then a.text(10+(e-1)*77,d+12,w(s[c.put[e]]),68,14,true)end end
d=d+60
for I=1,9 do a.btn(8+(I-1)%3*156,d+J((I-1)/3)*92,152,84,w(s[I]),aS(function()c.put[#c.put+1]=I
if#c.put==#c.s then
local Y=0;for e=1,#c.s do if c.s[e]==c.put[e]then Y=Y+1 end end
local ba=#c.s-Y
as(ba==0 and 3 or ba<=2 and 1 or 0,ba==0 and b(false,'Word for word. Somebody at the third table wept with pleasure.')or s==ck and b(false,'The wedding came before they met. The hall decided it was art.')or b(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
end,
[45]=function(q,dC)
return function(c,bb)for X=1,400 do
c.s={}for e=1,4 do local r=q(bb==1 and 2 or 3);local k=q(4);local C=k%4+1;if r==2 and q(2)==1 then k=e end;c.s[e]={r,k,C}end
c.n=q(2)==1 and 1 or bb==1 and 3 or q(3)local a3,dD=0,0
for m=1,4 do if dC(c,m)==c.n then a3=a3+1;dD=m end end
if a3==1 then c.who=dD;break end
end
if not c.who then c.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};c.n=2;c.who=1;for m=1,4 do if dC(c,m)==2 then c.who=m end end end
c.lives=2;c.loot=q(4)end
end,
[46]=function(b,dR,w,a,cm,aS,as)
return function(c,d)d=a.wrap(b(false,'Missing: ')..w(dR[c.loot])..b(false,'. Told the truth: ')..c.n..b(false,' of 4.'),d,444,26,3)+14
for e=1,4 do
local h=c.s[e]a.card(8,d,464,92,aS(function()if e==c.who then as(c.lives==2 and 3 or 2,b(false,'It all fits. The guilty one sighed and asked where you had been before.'))
else c.lives=c.lives-1;if c.lives==0 then as(0,b(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else a.err=b(false,'It does not fit. One answer is left.')end end
end))a.bold(20,d+12,w(cm[e]),430,20)local k,C=w(cm[h[2]]),w(cm[h[3]])a.text(20,d+48,h[1]==1 and b(false,'"Guilty: ')..a.lower(k)..b(false,'"')or h[1]==2 and(h[2]==e and b(false,'"It was not me"')or b(false,'"Certainly not: ')..a.lower(k)..b(false,'"'))or b(false,'"Either ')..a.lower(k)..b(false,' or ')..a.lower(C)..b(false,'"'),440,19)
d=d+100
end
a.text(16,d+4,b(false,'Tap the guilty one.'),448,18,true)end
end,
[47]=function(bR,bS,a,q,J)
return function(c,bb)local z,O=5,bb==1 and 4 or 5
local ad
for e=1,80 do
if e%10==0 then a.pause(3)end
local ap=q(z*O);local bm,ag={[ap]=true},{ap}
while true do
local F,cx={},9
for u=1,4 do
local l,d=(ap-1)%z+bR[u],J((ap-1)/z)+bS[u];local K=1+l+d*z
if l>=0 and l<z and d>=0 and d<O and not bm[K]then
local p=0;for B=1,4 do local k,C=l+bR[B],d+bS[B];if k>=0 and k<z and C>=0 and C<O and not bm[1+k+C*z]then p=p+1 end end
if p<cx then cx,F=p,{K}elseif p==cx then F[#F+1]=K end
end
end
if#F==0 then break end
ap=F[q(#F)];bm[ap]=true;ag[#ag+1]=ap
end
if#ag>=z*O-5 and#ag<=z*O-1 and(not ad or#ag<#ad)then ad=ag elseif not ad and#ag==z*O then c.full=ag end
end
ad=ad or c.full or{1,2,3,4,5,10,9,8,7,6};c.full=nil
c.w,c.h,c.p,c.all,c.back=z,O,{ad[1]},#ad,0
c.free={};for I=1,z*O do c.free[I]=0 end;for X,I in ipairs(ad)do c.free[I]=1 end
c.best=ad
end
end,
[48]=function(b,a,aM,as,J)
return function(c,I,eP,eh)local cF=c.p[#c.p]if#c.p>1 and(I==c.p[#c.p-1]or I==cF)then c.p[#c.p]=nil;c.back=c.back+1;return end
if eP[I]then return end
local ec,ed=aM((I-1)%c.w-(cF-1)%c.w),aM(J((I-1)/c.w)-J((cF-1)/c.w))
if ec+ed~=1 then a.err=b(false,'Only to the next square.');return end
c.p[#c.p+1]=I
if#c.p==c.all then as(c.back<=1 and 3 or c.back<=8 and 2 or 1,eh and b(false,'The field lies as if combed. The rooks came to check and approved.')or b(false,'The block is done, and no dog was met twice.'))end
end
end,
[49]=function(aG,W,b,aL,av,w,G,a,n,q,bj,cI)
return function(Z,y)local h,r=w(Z),n.Cities()[y.cid]if h:find('{o}',1,true)then
local F
for X,i in ipairs(av.townPeople(y.cid))do if i.name~=y.name and(not F or q(2)==1)then F=i end end
G.other=F and F.name
h=h:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(k,C)return'{o} '..(F and F.fem and C or k)end):gsub('{o}',(F and bj(F.name)or b(false,'A neighbour')))
end
if h:find('{w}',1,true)then local F=cI(r);h=h:gsub('{w}',F and n.title(F)or b(false,'Faraway'))end
h=h:gsub('{h}',bj(a.person.name)):gsub('{m}',(aG.mayor(r):gsub('%%',''))):gsub('{r}',W.craftName(y.craftId)):gsub('{p}',r.items and r.items[1]and n.product(r,1)or'')
return aL.say({h,h},{f=y.fem,c=y.cid})end
end,
[50]=function(ci,G,co,q)
return function(eE,y,eV)local l,a1,cn=co(y),{},{}for X,i in ipairs(eE)do
local Z=type(i[1])=='table'and i[1]or i
local c=Z~=i and i[2]if not(c and not ci[c](l))and not(Z~=i and i[3]and i[3]~=eV)then
local z=Z[1]or Z[2]local O=#z*131+(z:byte(8)or 0)*7+(z:byte(-9)or 0)+(z:byte(14)or 0)local b5=false
for X,h in ipairs(G.seen)do if h==O then b5=true;break end end
cn[#cn+1]={Z,O}if not b5 then a1[#a1+1]={Z,O};if c or(Z~=i and i[3])then a1[#a1+1]=a1[#a1]end end
end
end
local T=#a1>0 and a1 or cn
if#T==0 then return''end
local m=T[q(#T)]G.seen[#G.seen+1]=m[2]if#G.seen>60 then table.remove(G.seen,1)end
return G.fill(m[1],y)end
end,
[51]=function(aG,ci,az,b,G,a,n,co,cI,v,al,E)
return function(y)local f,l,r=a.person,co(y),n.Cities()[y.cid]
local T={}local function aN(bI,bA)T[#T+1]={bI,bA}end
if(f.illness or 0)>0 then aN('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(f.stress or 0)>60 then aN('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if f.energy<30 then aN('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not l.job then aN('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if l.m>=9 and a.Items and not a.Items.hasItem(17)and l.heat<12 then aN('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if f.housing=='none'then aN('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if f.cash>600 and not ci.boss(l)then aN('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if l.job and(f.tenure or 0)>=0 and not f.hasRec then aN('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local m=a.Goods.tip(y.cid);if m then aN(m,m)end end
local z=cI(r)if z then
local ay=E((aG.meanWeeklyWage(z)or 20)*(aG.econState(z).mult or 1))aN('«В городе '..z.ru..' платят около $'..ay..' в неделю. '..(z.now>0 and'Делают там: '..a.lower(n.product(z,1))..'».'or'Заводов нет, зато тихо».'),'"In '..z.en..' they pay about $'..ay..' a week."')
if al(y.slot,v(),2)==1 then az.record(z.id,'jobs',b(false,'about $')..ay..b(false,' a week'),y.name,false)end
end
local i=T[(v()+y.slot+#G.seen)%#T+1]G.seen[#G.seen+1]=-v()if#G.seen>60 then table.remove(G.seen,1)end
return b(i[1],i[2])end
end,
[52]=function(bQ,dM,az,b,dN,dO,dP,dW,dZ,d3,av,G,a,q,bi,bj,aB,a9,x,v,bc,al,E)
return function(y,aD)
local f=a.person
if f.energy<4 then a.err=b(false,'You are too tired to talk.');return false end
if not a.Week.spend(30)then return false end
f.energy=x(0,f.energy-3)local bN,aC=y.tr,G.moodOf(y)local ae=dP[aD][bN]
local e=aB(y)if G.last[e]==aD and ae>0 then ae=ae-1 end
G.last[e]=aD
if aD=='complain'and aC==4 then ae=3 elseif aC==4 and ae>1 then ae=ae-1 elseif aC==1 and ae==1 then ae=2 end
local aZ=({[0]=-2,4,7,10})[ae]G.said=nil
if aD=='joke'then
local Y=q(100)<=30+(f.stats[5]or 5)*4+ae*9+(a.Goods and a.Goods.bonus('joke')or 0)G.said=bc(dM,y)G.line=bc(Y and dN or dZ,y)aZ=Y and 6+ae*2 or(aC==4 or ae==1)and-2 or 1
bi(f,Y and 7 or-2,Y and-6 or 2)elseif aD=='life'then
local p=G.known[e]or 0
if p<5 and y.trust>=d3[p+1]and(ae>0 or y.trust>=25)then
local dx=dO[p+1]G.known[e]=p+1
G.line=G.fill(dx[(al(y.cid*7+y.slot,40+p,#dx))],y)aZ=9
elseif p>=5 then G.line=b(false,'You know this life almost by heart. It is still pleasant to listen.');aZ=4
else G.line=bc(bQ.life,y);aZ=p==0 and 1 or 2 end
bi(f,3,-3)elseif aD=='advice'then G.line=G.advice(y);bi(f,2,-2)elseif ae==0 then G.line=bc(bQ[aD],y);bi(f,-1,1)else
local dm=aD=='gossip'and a.Events and a.Events.news
if dm and q(4)==1 then G.line=b(false,'"Heard? ')..dm..b(false,'"')else G.line=bc(dW[aD],y,bN)end
if aD=='complain'then bi(f,2,-9)else bi(f,4,-3)end
end
if aZ<0 then a9(y,-aZ)else
local X,bB=av.bond(y,E(aZ*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not bB then a.err=b(false,'You have already grown closer today: the rest is just a pleasant talk.')end
end
if aD=='gossip'and ae>0 and G.other and q(8)==1 then
for X,c in ipairs(az.contacts)do if c.name==G.other and c.cid==y.cid then c.trust=x(0,(c.trust or 14)-3);G.said=b(false,'Word reached the person you discussed: ')..bj(c.name)..b(false,' -3 trust.')end end
end
G.other=nil
if q(5)<=2 and G.askDay[e]~=v()then G.askDay[e]=v();G.question(y)end
return aZ
end
end,
[53]=function(cg,H,az,b,aL,G,a,P)
return function(y,e)local i=cg[G.ask or 0];local k=i and i[2][e]
if not k then return false end
local f,ai=a.person,k[4]if ai and(ai.cash or 0)<0 and f.cash<-ai.cash then a.err=b(false,'Not enough money.');return false end
return H.tx(function()local p,bN=k[2],tostring(y.tr)if k[5]and k[5]:find(bN,1,true)then p=p+3 end
if k[6]and k[6]:find(bN,1,true)then p=p-4 end
local c=az.addContact(y.name,y.role,y.cid,0)c.trust=P((c.trust or 14)+p,0,100)local eS=ai and aL.fx(f,ai,{n=y.name,f=y.fem,c=y.cid})or''G.said=nil
G.line=G.fill(k[3],y)..' '..b(false,'Trust ')..(p>0 and'+'or'')..p..'. '..eS
G.ask=nil
return true
end)end
end,
[54]=function(W,b,av,G,a,x,v)
return function(y)local f=a.person
if f.energy<10 then a.err=b(false,'You need at least 10 energy.');return end
if f.learnDay==a.elapsed then a.err=b(false,'Enough lessons for today.');return end
if not a.Week.spend(60)then return end
f.learnDay=a.elapsed;f.energy=x(0,f.energy-7)local b3=W.gainCraft(f,y.craftId,y.trust>=55 and 3 or 2)local K=a.Jobs and a.Jobs.current
if K and K.craftId==y.craftId then K.weeklyPay=a.Jobs.effectivePay(f,K.basePay,y.craftId)end
av.bond(y,5)G.said=nil
G.line=W.craftName(y.craftId)..': '..(b3 or W.craftLevel(f,y.craftId))..'/100. '..({b(false,'"Remember it with your hands, not your head."'),b(false,'"Again. And again. Now it is almost not a shame."'),b(false,'"Who taught you that? Oh, I did, yesterday."'),b(false,'"Spoiled it? Good. It is educational damage."')})[v()%4+1]
end
end,
[55]=function(az,b,av,G,a,n,P,v)
return function(y)local f=a.person
if f.cash<4 then a.err=b(false,'You need $4.');return end
if not a.Week.spend(60)then return end
f.cash=f.cash-4;f.satiety=P((f.satiety or 50)+32,0,100);f.mood=P((f.mood or 60)+7,0,100)local X,bB=av.bond(y,13)
local dv=a.Items and a.Items.weeklyRoomRent(n.Cities()[y.cid])if dv then az.record(y.cid,'rent','$'..dv..b(false,'/wk'),y.name,false)end
G.said=nil
G.line=not bB and b(false,'Another lunch. Nice, but friendship does not grow twice a day.')
or({b(false,'You ate the soup in silence and argued about the compote.'),b(false,'You shared lunch and talked about how the town lives.'),b(false,'The cutlets were of different sizes. You got the bigger one.'),b(false,'"You pay? Then a pie as well."')})[v()%3+1]
end
end,
[56]=function(H,b,av,G,a,v)
return function(y)local f=a.person
if v()-(av.helpedDay[y.name]or-99)<14 then a.err=b(false,'This friend helped you recently. Wait a couple of weeks.');return end
H.tx(function()av.helpedDay[y.name]=v();f.hasRec=true
if f.cash<15 then f.cash=f.cash+12 end
a.log(b(false,'Friends'),y.name..b(false,' gave a recommendation.'))G.said=nil;G.line=b(false,'"Anything for a friend. I will put in a word for you." You have a recommendation.')
end)end
end,
[57]=function(H,az,b,G,a,P,J,aB,N,v,E)
return function(y,U)local aq,f=a.Goods,a.person
local e=aB(y)if v()-(G.gift[e]or-99)<7 then a.err=b(false,'One present a week, or it looks like a bribe.');return false end
local ae,cL=aq.liking(U,y.tr)
return H.tx(function()if not aq.take(U)then return false end
G.gift[e]=v()local p=ae==0 and-2 or N(18,E((5+cL^0.5*2)*(ae==2 and 1.4 or 0.8)))local c=az.addContact(y.name,y.role,y.cid,0)c.trust=P((c.trust or 14)+p,0,100)G.list,G.said=nil,nil
G.line=G.fill(ae==2 and{false,'"For me? How did you know!" The present goes to the best place, facing the guests.'}or ae==1 and{false,'"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
or{false,'"Oh... thank you." The present goes into a cupboard where others like it live.'},y)..' '..b(false,'Trust ')..(p>0 and'+'or'')..p..'.'if a.Family and a.Family.p and a.Family.p.n==y.name and p>0 then a.Family.p.love=P(a.Family.p.love+J(p/2),0,100)end
return true
end)end
end,
[58]=function(cg,b,dU,av,w,d5,G,a,P,J,el,aB,bF,ev,x,N)
return function()local y,f=av.selectedNpc,a.person
if not y or not f then a.screen='place';return end
y.trust=av.findTrust(y.cid,y.name);y.tr=y.tr or 1
local aC=G.moodOf(y)a.header(y.name,y.age..b(false,' y · ')..y.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,y,aC==1 and 1 or aC==4 and 2 or nil)a.bold(134,72,av.friendTier(y.trust),220,20);a.text(360,75,y.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,J(328*P(y.trust,0,100)/100),8)a.text(134,120,y.trait,332,18);a.text(134,145,b(false,'Today ')..w(dU[aC]),332,17)
a.text(134,170,y.place..b(false,' · known of their life: ')..(G.known[aB(y)]or 0)..'/5',332,16)local d=210
if G.said then d=a.wrap(G.said,d,448,22,3)+4 end
if G.line then d=a.wrap(G.line,d,448,25,G.said and 4 or 6)+4 end
if G.ask then
d=a.wrap(G.askText,x(d+4,300),448,26,5)+10
for e,k in ipairs(cg[G.ask][2])do a.btn(8,d,464,58,w(k[1]),function()G.answer(y,e)end);d=d+64 end
a.bottom(function()G.ask=nil end);return
end
if G.list then
local T=a.Goods.gifts()
a.bold(16,366,b(false,'What to give?'),448,20)if#T==0 then a.wrap(b(false,'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'),396,448,25)end
for e=1,N(8,#T)do local u=a.Items.def(T[e]);a.btn(8+(e-1)%2*236,396+J((e-1)/2)*58,228,52,b(u[2],u[3]),function()G.give(y,T[e])end)end
a.bottom(function()G.list=nil end);return
end
d=366
a.text(16,d-2,b(false,'Talk, half an hour:'),448,16)
for e,i in ipairs(d5)do a.btn(8+(e-1)%2*236,d+19+J((e-1)/2)*49,228,44,w(i[2]),function()G.say(y,i[1])end)end
d=d+219
local aI={{b(false,'Learn the trade'),bF},{b(false,'Lunch · $4, 1 h'),ev}}if a.Goods then aI[#aI+1]={b(false,'Give a present...'),function()G.list=true end}end
if y.trust>=55 then aI[#aI+1]={b(false,'Ask for help'),el}end
local bf=a.Family
if bf and bf.p and bf.p.n==y.name then aI[#aI+1]={b(false,'Family'),a.go('family')}elseif bf and bf.canCourt(y)then aI[#aI+1]={b(false,'Date · 2 h, $4'),function()bf.court(y)end}end
local z=#aI>4 and 152 or 228
local cJ=#aI>4 and 3 or 2
for e,k in ipairs(aI)do a.btn(8+(e-1)%cJ*(z+4+(cJ==2 and 4 or 0)),d+J((e-1)/cJ)*49,z,44,k[1],function()k[2](y)end)end
a.bottom(function()a.open('place',3)end)end
end,
[59]=function(aq,a,n,dh,x,cL,al,E)
return function(r,u)local m=aq[u[1]]if not m or not r then return cL(r,u)end
local j=1
if m.here then j=r.id and r.id%10==m.here and 0.8 or 1.45
else
j=dh(r,m)and 0.65 or 1+(al((r.id or 1)*53+u[1],8,31)-16)/100
if r.class==1 and not dh(r,m)then j=j*1.12 end
if m.south then j=j*(n.Z(r.cells[1])==3 and 0.6 or n.Z(r.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then j=j*a.Events.priceMult(r,u[1])end
return x(1,E(u[6]*j))end
end,
[60]=function(H,aA,_,aj,b,br,a,n)
return function(g,U)local f,u,r=a.person,aA[U],n.Cities()[g]
if not f or not u or not r or r.ghost or not aj.hasItem(U)then return false end
local aa=br.swapActiveTown(g)local ay=_.payout(r,U)if(aa.cash or 0)<ay then return false,b(false,'Shop out of cash')end
return H.tx(function()if U==1 then f.rations=f.rations-1 elseif U==2 then f.meds=f.meds-1 elseif U==7 then f.tent=false
else _.take(U)end
f.cash=f.cash+ay;aa.cash=aa.cash-ay;aa.stock[U]=(aa.stock[U]or 0)+1;aa.dirty=true
return true
end)end
end,
[61]=function(H,aA,aG,aq,_,aj,az,b,aL,w,a,n,P,q,N,E)
return function(U)local f,m,u=a.person,aq[U],aA[U]if not m or m.k~='now'or(aj.bag[U]or 0)<=0 then return false end
if m.fx.satiety and f.satiety>=96 and not m.fx.mood then a.err=b(false,'You are full.');return false end
return H.tx(function()
_.take(U)local r=''if m.lottery then
local M=q(1000)local cV=M<=2 and 250 or M<=12 and 40 or M<=50 and 10 or M<=143 and 3 or 0
r=cV>0 and aL.fx(f,{cash=cV,mood=cV>=10 and 12 or 5},{})..b(false,' The number matched!')or aL.fx(f,{mood=-1},{})..' '..({b(false,'No luck. But the paper is good.'),b(false,'One digit short. As for everybody.'),b(false,'The ticket next to yours won.')})[q(3)]
else
r=aL.fx(f,m.fx,{})if m.risk and q(100)<=m.risk[1]then r=r..' '..aL.fx(f,m.risk[2],{})..' '..w(m.risk[3])end
if m.kids and a.Family then local p=0;for X,e in ipairs(a.Family.atHome())do e.bond=P(e.bond+m.kids,0,100);p=p+1 end;if p>0 then r=r..b(false,' The children are delighted.')end end
if m.guide then
local T,l,d={},n.xy(a.hero)for I,c in ipairs(n.Cities())do if not c.ghost and c.cells[1]and c.cells[1]~=a.hero and not az.visited[I]then local k,C=n.xy(c.cells[1]);T[#T+1]={math.abs(k-l)+math.abs(C-d),I}end end
table.sort(T,function(k,C)return k[1]==C[1]and k[2]<C[2]or k[1]<C[1]end)
for e=1,N(2,#T)do
local c=n.Cities()[T[e][2]]az.record(T[e][2],'jobs',b(false,'about $')..E((aG.meanWeeklyWage(c)or 20)*(aG.econState(c).mult or 1))..b(false,' a week'),b(false,'guidebook'),false)az.record(T[e][2],'rent','$'..aj.weeklyRoomRent(c)..b(false,'/wk'),b(false,'guidebook'),false)
r=r..(e==1 and b(false,' Noted: ')or', ')..n.title(c)end
if#T>0 then r=r..'.'end
end
end
_.line=b(u[2],u[3])..'. '..r
a.err=_.line
return true
end)end
end,
[62]=function(aA,cY,c_,aq,_,a,n,x,ex,al,E)
return function(g)local T,r,b4={},n.Cities()[g],ex()if not r or r.ghost then return T end
for e=1,r.class+1 do
local U=c_-1+al(g*41+e*17,b4+3,cY)for X=1,cY do local m,u=aq[U],aA[U];if m.k=='keep'and m.n>=30 and not m.here and u[6]>=5 and a.year>=u[7]and not(u[10]and a.year>u[10]+25)then break end;U=U>=#aA and c_ or U+1 end
local aB=g..':'..b4..':'..U
if not _.sold[aB]then _.sold[aB]=nil;local cv;for X,F in ipairs(T)do cv=cv or F.id==U end;if not cv then T[#T+1]={id=U,key=aB,pr=x(1,E(aA[U][6]*(0.3+al(U+g,b4,20)/100))),dud=al(U*3+g,b4+1,100)<=22}end end
end
return T
end
end,
[63]=function(H,aA,aq,_,W,aj,b,br,a,J,x)
return function(g,ab)local f,u,m=a.person,aA[ab.id],aq[ab.id]if f.cash<ab.pr then return false,b(false,'Not enough money')end
if(aj.bag[ab.id]or 0)>0 then return false,b(false,'You already have one.')end
if not m.home and not aj.canWear(ab.id)and(W.curWeight(f)+u[4]>W.maxWeight(f)or W.curVolume(f)+u[5]>W.maxVolume(f))then return false,b(false,'Does not fit in your bag.')end
return H.tx(function()f.cash=f.cash-ab.pr;_.sold[ab.key]=1
if m.home then local aa=br.swapActiveTown(g);aa.locker[ab.id]=(aa.locker[ab.id]or 0)+(ab.dud and 0 or 1);aa.dirty=true
elseif not ab.dud then aj.bag[ab.id]=1;_.w[ab.id]=x(4,J(m.n/2))end
a.err=ab.dud and b(false,'At home it fell into parts, some of them spare. The seller is gone.')or m.home and b(false,'Bought and put in storage (Housing).')or b(false,'Lucky: it will serve a while.')
return true
end)end
end,
[64]=function(aA,dI,aq,_,W,aj,b,br,w,a,n,J)
return function()local g,r,f=n.S(a.hero),n.city(a.hero),a.person
if not g or not r then a.screen='place';return end
local aa=_.restock(br.swapActiveTown(g))a.header(b(false,'Shops'),b(false,'Bag ')..W.curWeight(f)..'/'..W.maxWeight(f)..b(false,' kg, ')..W.curVolume(f)..'/'..W.maxVolume(f)..b(false,' L · till $')..(aa.cash or 0))
local a0={{},{},{},{},{},{},{},{}}for X,u in ipairs(aA)do
if a.year>=u[7]and((aa.stock[u[1]]or 0)>0 or aj.hasItem(u[1]))then local T=a0[_.dep(u[1])];T[#T+1]=u end
end
local eJ=_.used(g)a0[8]=eJ
_.d=_.d or 1
for e=1,8 do
local l,d=8+(e-1)%4*117,68+J((e-1)/4)*45
a.btn(l,d,113,41,w(dI[e])..' '..#a0[e],function()_.d=e;a.page=1 end)if e==_.d then a.ink(l+5,d+35,103,4)end
end
local at=a0[_.d]if#at==0 then
a.wrap(r.ghost and b(false,'Empty shelves: nothing gets delivered here.')or b(false,'Nothing here this month. New goods come on the first, and another town has other shelves.'),190,444,26)
end
local k,C=a.pager(634,#at,5)for e=k,C do
local d=162+(e-k)*93
a.card(8,d,464,88)if _.d==8 then
local ab=at[e];local u=aA[ab.id]a.bold(16,d+5,b(u[2],u[3]),300,19);a.text(318,d+7,b(false,'new $')..aj.localPrice(r,u),146,16,true)a.text(16,d+28,aj.note(ab.id),446,16)
a.text(16,d+58,b(false,'used, no promises'),320,16)a.btn(344,d+46,126,40,b(false,'Buy $')..ab.pr,function()local Y,j=_.buyUsed(g,ab);if not Y then a.err=j end end)else
local u=at[e];local U=u[1]local cK,b7,b0,m=aj.localPrice(r,u),aa.stock[U]or 0,aj.hasItem(U),aq[U]
local eR=m and(cK<=u[6]*0.8 and b(false,' · cheap')or cK>=u[6]*1.25 and b(false,' · dear'))or''a.bold(16,d+5,b(u[2],u[3]),270,19)a.text(288,d+7,u[4]..b(false,' kg · ')..u[5]..b(false,' L')..eR,178,16,true)a.text(16,d+28,aj.note(U),446,16)
local de=b0 and m and m.n and _.w[U]a.text(16,d+58,(b7>0 and b7..b(false,' left')or'')..(de and b(false,' wk ')..de or b0 and(aj.worn(U)and b(false,' worn')or b(false,' owned'))or''),120,16)local dn=m and m.k=='now'if b0 and dn then a.btn(138,d+46,100,40,b(false,'Use'),function()_.use(U)end)
elseif b7>0 and not u[9]and not dn then
a.btn(138,d+46,100,40,b(false,'Store it'),function()local Y,aJ=aj.buy(g,U,true);a.err=Y and b(false,'Bought and put in storage (Housing).')or aJ
end)end
if b0 and not u[9]then a.btn(241,d+46,114,40,b(false,'Sell $').._.payout(r,U),function()local Y,aJ=aj.sell(g,U);a.err=not Y and(aJ or b(false,'Not bought here.'))or nil end)end
if b7>0 then a.btn(358,d+46,112,40,b(false,'Buy $')..cK,function()local Y,aJ=aj.buy(g,U,false);if not Y then a.err=aJ end end)end
end
end
a.bottom(a.go('place'))end
end,
[65]=function(H,o,aY,W,b,a,bs,bY,q,cH,v,bJ,bL)
return function()if o.reh==v()then a.err=b(false,'Enough for today: the neighbours are knocking.');return false end
if bL(14)then return false end
if not bs.spend(120)then return false end
return H.tx(function()local f=a.person
o.reh=v();f.energy=f.energy-14
W.gainCraft(f,aY,bJ()<50 and 2 or 1)o.tie=bY(o.tie+5+q(4));cH(1)for X,j in ipairs(o.m)do if q(3)==1 then j.s=bY(j.s+1)end end
a.err=#o.m==0 and b(false,'You played for two hours. The cat stayed to the end.')or b(false,'Harmony ')..o.tie..'.'return true
end)end
end,
[66]=function(H,o,aY,W,b,w,c2,c3,a,bs,P,q,v,E,bJ,bL)
return function(e)if bL(18)then return false end
if o.wr and v()-o.wr<6 then a.err=b(false,'No words come. A new song in days: ').. 6-(v()-o.wr)..'.';return false end
if not bs.spend(180)then return false end
return H.tx(function()local f=a.person
f.energy=f.energy-18;o.wr=v()local r=w(c2[q(#c2)])..' '..w(c3[q(#c3)])local eL=math.abs((f.mood or 60)-55)/15+(f.stress or 0)/40
local i=P(E(1+bJ()/16+(f.stats[4]+f.stats[6])/6+eL+q(4)-3),1,10)
if#o.songs>=8 then local z=1;for I,h in ipairs(o.songs)do if h.q<o.songs[z].q then z=I end end;table.remove(o.songs,z)end
o.songs[#o.songs+1]={t=r,k=e,q=i,h=0}W.gainCraft(f,aY,1)a.err='«'..r..'»: '..(i>=9 and b(false,'everyone fell silent, then asked to hear it again.')or i>=6 and b(false,'a good song.')or i>=4 and b(false,'it can be sung.')or b(false,'only mother will understand it.'))
a.log(b(false,'Music'),b(false,'A new song ')..'«'..r..'».')return true
end)end
end,
[67]=function(o,bT,w,a,al)
return function(g)local aP,bG={},a.year*12+a.current()for e=1,3 do
local h=g*71+e*13
local V=al(h,bG,2)==1
local p=w((V and{{false,'Olga'},{false,'Nina'},{false,'Rita'},{false,'Vera'}}or{{false,'Gleb'},{false,'Anton'},{false,'Mark'},{false,'Boris'}})[al(h,bG+3,4)])..' '..w(({{false,'Strauss'},{false,'Grom'},{false,'Lind'},{false,'Volt'},{false,'Bach'},{false,'Sokolik'}})[al(h,bG+4,6)])
local bD;for X,j in ipairs(o.m)do if j.n==p then bD=true end end
if not bD then aP[#aP+1]={n=p,f=V,i=al(h,bG+1,#bT),s=15+al(h,bG+2,60),h=70,c=g}end
end
return aP
end
end,
[68]=function(H,o,a5,aH,b,s,a,n,q,J,cG,v,E,bL)
return function(e)local f,g=a.person,n.S(a.hero)if not g or n.Cities()[g].ghost then return false end
local O=aH[e]if#o.songs<2 then a.err=b(false,'You need at least two songs of your own.');return false end
if o.last[g]and v()-o.last[g]<3 then a.err=b(false,'The posters are still wet. Give the town a couple of days or go to another.');return false end
if(o.pop[g]or 0)<O[6]then a.err=b(false,'This hall wants a name people know: you need ')..O[6]..b(false,', you have ')..J(o.pop[g]or 0)..'.';return false end
if f.cash<O[3]then a.err=b(false,'The rent is ')..a.dollars(O[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b(false,'Too late: the public is asleep.');return false end
if bL(26)then return false end
return H.tx(function()
f.cash=f.cash-O[3]local i={};for I=1,5 do i[I]=q(#a5);for K=1,I-1 do if i[K]==i[I]then i[I]=i[I]%#a5+1 end end end
o.gig={c=g,k=e,i=1,q=i,p=0,n=s.crowd(g,e),hall=12+E(cG()),air=70}a.screen='gig';return true
end)end
end,
[69]=function(H,o,bQ,aY,dJ,aH,W,b,s,w,a,n,bs,c4,bY,P,q,J,x,cH,v,E,eN)
return function(k)local m,f=o.gig,a.person
if not m or m.done then return end
H.tx(function()if k==5 then if m.big then a.err=b(false,'The big song has been played tonight.');return false end;m.big=true end
local O,bt,bn=s.effect(k)if m.air+bt<0 then m.say=b(false,'No strength left: you lost it halfway and finished on your feet.')elseif bn then m.say=w(dJ[k])elseif O>4 then m.say=b(false,'Polite applause.')else m.say=w(bQ[k])end
O=O+q(5)-3
m.hall=P(m.hall+O,0,100);m.air=P(m.air+bt,0,100);m.prev=k;m.p=m.p+(bn and 3 or 0)m.i=m.i+1
if m.i>5 then
local O=aH[m.k]local a2=P(m.hall/100,0,1)local b5=o.last[m.c]and v()-o.last[m.c]<28
local ek=E(m.n*O[4]/100*(m.k==1 and a2*1.6 or 1))
local bl=E(ek/(1+#o.m*0.2))local aE=E(a2*(6+m.k*4)*(b5 and 0.3 or 1)*(1-(o.pop[m.c]or 0)/160)-(a2<0.3 and 4 or 0))f.cash=f.cash+bl;f.energy=x(3,f.energy-26);f.mood=P((f.mood or 60)+E(a2*16-4),0,100);f.stress=P((f.stress or 0)+E(6-a2*14),0,100)
c4(m.c,aE);if aE>0 then eN(m.c,aE)end
o.last[m.c]=v();o.n=o.n+1;o.best=x(o.best,m.n);cH(a2>0.5 and 6 or-4)W.gainCraft(f,aY,2);for X,h in ipairs(o.songs)do h.h=bY(h.h+E(h.q*a2*O[2]^0.3/2))end
if a.Politics and aE>2 then a.Politics.addFame(m.c,J(aE/3))end
m.done,m.got,m.up,m.gr=true,bl,aE,a2
o.tour[m.c]=v()local p=0;for c,u in pairs(o.tour)do if v()-u>70 then o.tour[c]=nil else p=p+1 end end
if p>=5 then
o.tour={};o.tours=(o.tours or 0)+1
local ds=20+s.fame()*4;f.cash=f.cash+ds;m.tour=ds
for c in pairs(o.pop)do c4(c,5)end
if a.Past then a.Past.add(b(false,'A tour: five towns in one go.'))end
end
a.log(b(false,'Concert'),n.title(n.Cities()[m.c])..', '..a.lower(w(O[1]))..b(false,': public ')..m.n..', +'..a.dollars(bl)..'.')
bs.spend(180)end
return true
end)end
end,
[70]=function(H,o,b,a,n,a3,cG,v,E)
return function()local h,f=a3(),a.person
if a.year<1900 then a.err=b(false,'Records are not invented yet. But songs are sung in the streets.');return false end
if#o.songs<4 then a.err=b(false,'A record needs four songs.');return false end
if o.rd and v()-o.rd<120 then a.err=b(false,'The last record is still warm. Days to the next: ').. 120-(v()-o.rd)..'.';return false end
if f.cash<60 then a.err=b(false,'The studio costs $60.');return false end
if n.city(a.hero).class<2 then a.err=b(false,'Only towns have a studio.');return false end
return H.tx(function()f.cash=f.cash-60;o.rd=v()local i=0;for X,l in ipairs(o.songs)do i=i+l.q end;i=i/#o.songs*0.5+cG()*0.5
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
[72]=function(o,a,P,J,ep,N,E)
return function(d,m)local t=a.Pen
local p=1+#o.m;local di=m and J((m.hall or 0)/25)or 1
d=d+a.oy
local bZ=P(E((m and m.n or 8)^0.5*1.3),4,17)t.show('stage'..p..di..bZ..(m and m.i or 0),8,d,471,d+200,function()for aK=0,1 do for e=1,bZ-aK do
local l=240+(e-(bZ-aK+1)/2)*448/bZ;local am=d+186-aK*13
if e*7%5<di then local B=e%2==0 and 1 or-1;t.limb(l+B*8,am+12,3,l+B*13,am-17,2.5,1);t.ball(l+B*13,am-20,3,2)end
local cB=(e*5+aK)%4
if cB==0 then t.shape({l-14,am-3,l+14,am-3,l+14,am-5,l+8,am-5,l+7,am-12,l-7,am-12,l-8,am-5,l-14,am-5},1)elseif cB==1 then t.ball(l,am-9,4,1)end
t.ball(l,am,8,cB==3 and 2 or 1);t.shape({l-14,am+26,l-13,am+13,l-5,am+8,l+5,am+8,l+13,am+13,l+14,am+26},aK==0 and 1 or 4)end end
t.lines(34,d+148,412,12,3);t.box(34,d+146,412,16);t.solid(30,d+143,420,4)for e=0,8 do local l=60+e*45;t.ball(l,d+141,6,2,4)end
for e=1,p do
local l=240+(e-(p+1)/2)*N(86,330/p);local j=o.m[e-(e>(p+1)/2 and 1 or 0)];local aW=e==J((p+1)/2)local r=aW and a.person or j or o.m[1];if aW then j=nil else j=o.m[e<J((p+1)/2)and e or e-1]end
t.man(l,d+141,92,{coat=aW and 1 or e%2==0 and 3 or 2,legs=1,fem=aW and a.person.female or j and j.f,hat=aW and'bowler'or nil,arms=j and j.i==6 and{12,46,-14,46}or j and j.i==4 and{16,80,10,80}or{17,62,-4,54},hold=ep(j and j.i or 8),step=e%2==1})
end
for e=0,10 do t.path({90+e*30,d+122,46+e*39,d+143})end;t.path({80,d+122,400,d+122});t.mark({80,d+122,400,d+122,450,d+143,30,d+143})for B=-1,1 do for i=0,1 do t.ball(240+B*30,d+32+i+(B==0 and 5 or 0),4,2,6)end end
t.shape({196,d+40,284,d+40,264,d+50,216,d+50},3);for e=0,6 do t.path({208+e*11,d+50,208+e*11,d+56})end;t.path({240,d+20,240,d+40});t.path({200,d+40,240,d+20,280,d+40})
for B=-1,1,2 do local l=240+B*232
local f={l,d+6,l-B*96,d+6,l-B*88,d+50,l-B*62,d+92,l-B*34,d+108,l-B*52,d+143,l,d+143}for e=1,8 do t.path({l-B*e*11,d+20,l-B*e*9,d+56,l-B*e*4.4,d+106});t.path({l-B*e*4.4,d+110,l-B*e*6,d+143})end
t.shape({l,d+103,l-B*37,d+104,l-B*35,d+111,l,d+110},1);t.shape(f,2)
end
for e=0,7 do local l=8+e*58;t.shape({l,d+5,l+58,d+5,l+50,d+18,l+29,d+25,l+8,d+18},3,1)end
t.solid(8,d,464,5)t.path({120,d+122,120,d+90,170,d+78,210,d+92,262,d+72,310,d+90,360,d+80,360,d+122})t.ball(318,d+66,12,4);t.box(8,d,463,200)end)
end
end,
[73]=function(H,o,a5,cZ,aH,b,s,w,a,n,a3,E,cP)
return function()local m=o.gig
if not m then a.screen='band';return end
if not m.done and a.Rules.gate('gig')then return end
if not m.done then s.effect(1)end
a.header(n.title(n.Cities()[m.c])..', '..a.lower(w(aH[m.k][1])),b(false,'public ')..m.n..(m.done and''or b(false,' · number ')..m.i..b(false,' of 5')))
cP(70,m)if a.dry then return end
if m.done then
a.bold(16,290,m.gr>0.75 and b(false,'They would not let you go')or m.gr>0.5 and b(false,'A good night')or m.gr>0.3 and b(false,'It went off')or b(false,'A flop'),448,28,true)local d=a.wrap((m.say or'')..' '..b(false,'Your share is ')..a.dollars(m.got)..b(false,'. Fame in town ')..(m.up>=0 and'+'or'')..m.up..b(false,', now ')..E(o.pop[m.c]or 0)..'.',340,444,28)
if m.tour then a.wrap(b(false,'Five towns in one go: the tour is a success. A bonus of ')..a.dollars(m.tour)..b(false,', people talk of you everywhere.'),d+8,444,28)end
a.btn(8,600,464,70,b(false,'Backstage'),function()H.tx(function()o.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b(false,'Hall'),m.hall,100);a.bar(304,b(false,'Strength'),m.air,100)a.Rules.mark('gig',440,332)a.wrap(m.say or b(false,'The curtain is up. Five numbers, all yours.'),332,414,20,2)
a.wrap(w(a5[m.q[m.i]][1]),378,444,23,2)local dA=m.i<5 and a5[m.q[m.i+1]][2]if dA then a.text(16,428,b(false,'After that they seem to want: ')..a.lower(w(cZ[dA]))..'.',448,16)end
for e,u in ipairs(cZ)do
local es=e==5 and a3()and'«'..a3().t..'»'or w(u);local d=452+(e-1)*46
local O,bt,bn=s.effect(e)a.card(8,d,464,43,function()s.number(e)end)if bn then a.ink(16,d+15,12,12)end
a.bold(36,d+10,es,236,18)a.text(272,d+11,e==5 and m.big and b(false,'already played')or b(false,'hall ')..(O>=0 and'+'or'')..O..b(false,', strength ')..(bt>0 and'+'or'')..bt,190,16)
end
end
end,
[74]=function(o,b,s,cj,bg,w,a,cP)
return function()a.header(b(false,'Music'),b(false,'your name on the poster'))o.pick=o.pick or{n=1,s=1}cP(72)local d=a.wrap(b(false,'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.'),278,444,24)+8
local aa=bg[o.pick.s]a.btn(8,d,464,60,b(false,'Name: ')..w(cj[o.pick.n])..' ›',function()o.pick.n=o.pick.n%#cj+1 end)a.btn(8,d+68,464,60,b(false,'Play: ')..a.lower(w(aa[1]))..' ›',function()repeat o.pick.s=o.pick.s%#bg+1 until a.year>=bg[o.pick.s][2]and a.year<=bg[o.pick.s][3]end)
a.btn(8,d+136,464,70,b(false,'Face the public'),function()s.start(w(cj[o.pick.n]),o.pick.s);o.pick=nil end)a.bottom(a.back)end
end,
[75]=function(o,aH,s,cl,n,v,E)
return function(g)local T={}for e,r in ipairs(n.Cities())do if e~=g and not r.ghost then
local C;for X,cS in ipairs(cl.listTickets(g,e))do if cS.seats>0 and(not C or cS.fare<C.fare)then C=cS end end
if C then
local bB=not o.last[e]or v()-o.last[e]>=28
local b1=1;for X,O in ipairs(s.halls(e))do if(o.pop[e]or 0)>=aH[O][6]then b1=O end end
T[#T+1]={c=e,tk=C,cost=E(C.fare*(1+#o.m*0.2)),fresh=bB,gain=E(s.crowd(e,b1)*aH[b1][4]/100/(1+#o.m*0.2))-aH[b1][3]}
end
end end
table.sort(T,function(k,C)if k.fresh~=C.fresh then return k.fresh end;local l,d=k.gain-k.cost,C.gain-C.cost;if l~=d then return l>d end;return k.c<C.c end)return T
end
end,
[76]=function(o,aY,aH,bT,c0,b,s,bg,w,a,n,x,v,E,eH,bJ,eO)
return function()if not o.on then return eO()end
if o.gig then a.screen='gig';return end
local g,f=n.S(a.hero),a.person
if g and n.Cities()[g].ghost then g=nil end
a.header('«'..o.name..'»',s.rank()..b(false,' · concerts ')..o.n)
a.text(16,78,w(bg[o.st][1])..b(false,' · mastery ')..bJ()..(#o.m>0 and b(false,' · harmony ')..o.tie or''),448,18)a.bar(106,b(false,'Fame'),s.fame(),100)a.text(16,132,(o.roy or 0)>0 and b(false,'Records bring ')..a.dollars(o.roy)..b(false,' a week')or b(false,'A tour: five different towns in 70 days'),448,17)
a.tabs({b(false,'Concert'),b(false,'The road'),b(false,'Songs'),b(false,'Group')})if a.filter==1 then
if not g then a.wrap(b(false,'Only birds sing here. Get to a town.'),220,444,26)else
local d=a.wrap(b(false,'In this town you are known at ')..E(o.pop[g]or 0)..b(false,' of 100. ')..(o.last[g]and v()-o.last[g]<28 and b(false,'You have just played here: few will come.')or b(false,'You have not been heard here for a while.')),214,444,24,3)+8
for X,e in ipairs(s.halls(g))do local O=aH[e]a.btn(8,d,464,62,w(O[1])..((o.pop[g]or 0)<O[6]and b(false,' · fame needed ')..O[6]or b(false,' · public ')..s.crowd(g,e)..(O[3]>0 and b(false,' · rent ')..a.dollars(O[3])or'')),function()s.play(e)end);d=d+69 end
a.btn(8,620,464,60,b(false,'Rehearsal · 2 h'),s.rehearse)end
elseif a.filter==2 then
local T=g and eH(g)or{}if#T==0 then a.wrap(b(false,'No tickets from here. You can walk by the map or catch a lift.'),220,444,26)end
local k,C=a.pager(618,#T,5)for e=k,C do local M=T[e];local d=208+(e-k)*80
a.card(8,d,464,74,function()s.go(M)end)a.bold(20,d+11,n.title(n.Cities()[M.c]),250,20)a.text(20,d+42,b(false,'fame ')..E(o.pop[M.c]or 0)..(M.fresh and b(false,' · takings about ')..a.dollars(x(1,M.gain))or b(false,' · played lately')),300,17)
a.bold(330,d+25,b(false,'Go · ')..a.dollars(M.cost),130,18)end
elseif a.filter==3 then
for e,h in ipairs(o.songs)do local d=206+(e-1)*37
a.text(16,d+6,'«'..h.t..'», '..w(c0[h.k]),290,18)for i=1,10 do if i<=h.q then a.ink(316+i*14,d+9,10,12)else a.box(316+i*14,d+9,10,12)end end end
if#o.songs==0 then a.wrap(b(false,'No songs yet. They come best in great joy and in great sorrow.'),220,444,26)end
for e=1,3 do a.btn(8+(e-1)*157,512,150,60,b(false,'New ')..a.lower(w(c0[e])),function()s.compose(e)end)end
a.btn(8,582,464,60,b(false,'Make a record · $60'),s.record)a.text(16,650,b(false,'A song takes 3 hours. Nobody keeps more than eight in mind.'),448,17)else
local d=206
for e,j in ipairs(o.m)do
a.card(8,d,464,66);a.Face.who(13,d+3,0.54,{name=j.n,cid=j.c or 1,fem=j.f,craftId=aY},j.h>70 and 1 or j.h<30 and 2 or nil)a.bold(80,d+8,j.n,240,19);a.text(80,d+36,w(bT[j.i])..' '..j.s..b(false,' · spirits ')..j.h,260,17)a.btn(352,d+10,112,46,b(false,'Part'),function()a.confirm(b(false,'Part ways?'),j.n..b(false,' will leave and the others will not like it.'),function()s.fire(e)end)end)
d=d+71
end
if g and#o.m<4 then
local T=s.people(g)a.bold(16,d+2,#T>0 and b(false,'Ready to play in this town:')or b(false,'No more musicians here until next month.'),448,18);d=d+28
for X,j in ipairs(T)do if d<620 then
a.card(8,d,464,60);a.Face.who(13,d+2,0.48,{name=j.n,cid=j.c,fem=j.f,craftId=aY})a.bold(80,d+7,j.n,240,19);a.text(80,d+33,w(bT[j.i])..b(false,', plays at ')..j.s..b(false,' of 100'),260,17)a.btn(352,d+8,112,44,b(false,'Invite'),function()s.hire(j)end);d=d+65 end end
elseif not g then a.text(16,d+8,b(false,'Musicians are found in towns.'),448,18)end
end
a.bottom(a.back)end
end,
[77]=function(L,w,n,al)
return function(g)local r=n.Cities()[g]local p=(L.dead[g]or 0)local bj=w(({{false,'Sava'},{false,'Foma'},{false,'Arkady'},{false,'Miron'},{false,'Luka'},{false,'Klim'}})[al(g*7,731+p,6)])local ey=w(({{false,'the Tailor'},{false,'Crosseye'},{false,'the Bookkeeper'},{false,'the Quiet'},{false,'the Butcher'},{false,'the Fiddler'},{false,'the Nail'}})[al(g*11,733+p,7)])
return bj..' '..ey,12+r.class*14+(10-(r.d and r.d.safe or 5))*3+al(g,735+p,15)end
end,
[78]=function(H,b,s,dS,L,a,n,a8,aO,P,q,J,x,N,bH,af,aX,v,E,cc,aQ)
return function(k)
local j,f,g=L.m,a.person,n.S(a.hero)or 1
if not j or j.over then return false end
return H.tx(function()local cd=dS[j.k][2]j.left=j.left-1
if k==5 then j.knife=true;j.fear=j.fear+45;j.rage=j.rage+8+cd//6;j.say=b(false,'The blade caught the light of the lamp.')
elseif k==j.cue then
if q(100)<=s.mugOdds()then j.fear=j.fear+30;j.say=({b(false,'He began to speak more quietly.'),b(false,'There is no way out, and he knows it.'),b(false,'He opened his fists.'),b(false,'It was a whistle. Now you have it.')})[k]
else j.fear=j.fear+10;j.rage=j.rage+10;j.say=b(false,'You read him right, but it came out shaky.')end
else j.rage=j.rage+22+cd//5;j.say=({b(false,'Shouting only made him angry.'),b(false,'You stood in the wrong place and he pushed you away.'),b(false,'He took politeness for weakness.'),b(false,'You grabbed the air.')})[k]end
j.fear,j.rage=N(100,j.fear),N(100,j.rage)local bC=j.knife and 2 or 1
if j.rage>=100 then
aQ(g,8+bC*6)if j.knife and q(100)<=22 then
L.kills=L.kills+1;af(8);cc(f,j.n);aQ(g,30);f.stress=P(f.stress+35,0,100);f.mood=P((f.mood or 60)-30,0,100);L.ghost=v()+10+q(20)
local c=aO(g,b(false,'Murder'),200,90,25)if a.Past then a.Past.add(b(false,'A night after which you no longer sleep well.'),true)end
return bH(j,true,b(false,'He threw himself at the knife, fell and did not get up. You have ')..a.dollars(j.n)..b(false,' and his watch. It is still ticking.')..(c and b(false,' You were seen.')or''))
end
af(-1)if q(100)<=P(40+cd-aX(f)-a8(),10,90)then
local ba=N(f.cash,E(f.cash*0.15)+q(6));f.cash=f.cash-ba;f.health=x(6,f.health-12-J(cd/4));f.stress=P(f.stress+12,0,100)local c=aO(g,b(false,'Attempted robbery'),30,7,10)
return bH(j,false,b(false,'He was the stronger one. You lie in a puddle')..(ba>0 and b(false,', and your ')..a.dollars(ba)..b(false,' walk away with him.')or'.')..(c and b(false,' Then came the police station.')or''))
end
f.health=x(6,f.health-5)return bH(j,false,b(false,'He pushed you against the wall and ran for the light. The purse ran with him.')..(aO(g,b(false,'Attempted robbery'),30,7,0)and b(false,' A block away he found a policeman.')or''))
elseif j.fear>=100 then
aQ(g,8+bC*8);cc(f,j.n);af(2+bC);f.stress=P(f.stress+6+bC*5,0,100)local c=aO(g,b(false,'Robbery'),40+j.n,10+bC*9)return bH(j,true,b(false,'He handed the purse over himself. You took ')..a.dollars(j.n)..'. '..(c and b(false,'A policeman stood at the corner.')or b(false,'The steps died away.')))
elseif j.left<=0 then
aQ(g,8);local bd=q(100)<=a.Odds.run(60)local c=not bd and aO(g,b(false,'Attempted robbery'),30,7,40)return bH(j,false,b(false,'A patrol with lanterns turned the corner. ')..(c and b(false,'You did not get away. A trial follows.')or b(false,'You left through the yards, empty-handed.')))
end
j.cue,j.v=q(4),q(2)return true
end)end
end,
[79]=function()
return function(t,l,d,h)t.path({l+4*h,d+5*h,l+9*h,d+9*h});t.limb(l-18*h,d+13*h,7*h,l+8*h,d+8*h,6*h,2)
for e=0,3 do t.path({l+(-19+e*12)*h,d-2*h,l+(-14+e*12)*h,d-2*h});t.shape(t.soft({l+(-25+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,l+(-13+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,l+(-13+e*12)*h,d+8*h,l+(-25+e*12)*h,d+8*h}),2)end
t.lines(l-16*h,d+24*h,34*h,26*h,3);t.box(l-17*h,d+24*h,35*h,26*h)
t.shape(t.soft({l-27*h,d-20*h,l+25*h,d-20*h,l+25*h,d+18*h,l+14*h,d+27*h,l-14*h,d+27*h,l-27*h,d+18*h},2),2)end
end,
[80]=function(cy,dr)
return function(t,c,dq)if dq and c==1 then
t.ball(393,262,4);t.ball(401,262,4);t.solid(378,268,38,4);t.shape(t.soft({380,272,414,272,426,306,368,306},2),4)
for e=0,3 do t.limb(352+e*4,318-e*4,6,420+e*6,316-e*5,5,2)end
t.shape(t.soft({340,312,430,310,440,322,412,342,366,344},2),3);t.lines(356,344,44,22,3);t.box(354,344,48,22)elseif dq then cy(t,392,300,1.25);for e=0,9 do local k=e*0.6283;t.path({396+math.cos(k)*50,292+math.sin(k)*46,396+math.cos(k)*(60+e%2*8),292+math.sin(k)*(56+e%2*8)})end
elseif c==1 then dr(t,366,296,1);dr(t,428,302,-1)for B=0,1 do for e=0,2 do local k,C=340+B*114,276+e*16;t.path({k,C,k+(B==0 and-5 or 5),C+4,k,C+8})end end
elseif c==2 then
t.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});t.lamp(396,350,104)
for e=0,8 do local k=e*0.7;t.path({396+math.cos(k)*18,254+math.sin(k)*16,396+math.cos(k)*27,254+math.sin(k)*24})end
for M=0,8 do t.path({330,236+M*15,366,246+M*12})end;for M=0,8 do t.path({336+M%2*14,238+M*15,336+M%2*14,252+M*14})end;t.path({366,232,366,352})
for M=0,2 do for e=0,4 do t.path({336+e*27+M%2*12,354+M*6,350+e*27+M%2*12,354+M*6})end end
elseif c==3 then cy(t,364,292,0.98);cy(t,430,298,0.98)else
t.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for e=0,2 do t.path({386+e*5,296+e*6,396+e*3,290+e*7})end
t.limb(352,352,17,398,304,13,3);t.ball(404,344,4);t.ball(404,360,4)t.path({396,232,392,366});t.lines(332,234,62,132,4);t.slope(396,236,66,128,7)end
end
end,
[81]=function(dG,H,a5,b,s,L,w,a,J,cD)
return function()local j,t=L.m,a.Pen
if not j then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(b(false,'The lane'),j.over and(j.win and b(false,'it worked')or b(false,'it failed'))or b(false,'moves until the patrol: ')..j.left)local c=j.over and(j.win and 1 or 3)or j.cue
t.show('lane',8,92,471,372,function()
t.mark(t.oval(198,264,82,108,24));t.mark({92,376,112,342,160,328,236,328,286,342,304,376})t.lamp(62,346,214)t.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for B=-1,1,2 do local l=240+B*232
for M=0,12 do local k,C=92+M*20,150+M*12;t.path({l,k,l-B*150,C});for i=0,3 do local r=(i+(M%2)*0.5)/4;if r<1 then t.path({l-B*150*r,k+(C-k)*r,l-B*150*r,k+20+(C+12-k-20)*r})end end end
t.mark({l,92,l-B*150,150,l-B*150,300,l,352})end
for e=0,2 do t.house(206+e*36,300,26+e%2*6,true)end
for M=0,5 do local d=306+M*M*2.6;for e=0,11 do local h=20+M*9;local l=240+(e-5.5+M%2*0.5)*h;t.path({l-h*0.4,d+2,l-h*0.2,d,l+h*0.2,d,l+h*0.4,d+2})end end
end)a.rest()local F=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..j.k..j.n,fem=j.k==4,age=({34,52,41,74,61})[j.k],craftId=({11,16,21,12,14})[j.k]},(c==3 or j.rage>j.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
t.show('hands'..c..(j.over and'x'or''),330,232,464,366,function()a.pause(3);s.hands(t,c,j.over)end)a.oy=F
if a.dry then return end
if j.over then
a.wrap(j.say,372,444,28,8)a.btn(8,610,464,68,b(false,'Leave'),function()H.tx(function()L.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,b(false,'Fear'),j.fear,100);a.bar(388,b(false,'Anger'),j.rage,100)local d=a.wrap(j.say and cD(j.say)or'',420,404,21,2)a.bold(16,464,cD(w(a5[j.cue][j.v])),448,21)for e,u in ipairs(dG)do a.btn(8+(e-1)%2*236,498+J((e-1)/2)*60,228,55,cD(w(u)),function()s.answer(e)end)end
a.btn(8,620,228,54,j.knife and b(false,'The knife is out')or b(false,'Draw a knife'),function()if j.knife then a.err=b(false,'You have no second knife.')else s.answer(5)end end)a.btn(244,620,228,54,b(false,'Step back'),function()H.tx(function()L.m=nil;return true end);a.err=b(false,'You apologised and asked the time.');a.screen='street'end)
a.Rules.mark('mug',440,420)end
end,
[82]=function(H,bo,b,bq,L,a,n,cs,v)
return function(e,b6)local g,f=n.S(a.hero),a.person
local C,i=bo[e],bq[b6]
if#L.gang<e then a.err=b(false,'People needed: ')..e..'.';return false end
if L.bigDay and v()-L.bigDay<30 then a.err=b(false,'After the last job wait days: ').. 30-(v()-L.bigDay)..'.';return false end
if not cs(35,240)then return false end
return H.tx(function()L.last,L.bigDay=v(),v();L.jobs=L.jobs+1;f.energy=f.energy-35;L.pick=nil
return a.Hands.gig('safe',{id='big',c=g,k=e,p=b6,lv=e,dark=1,back='street'})end)end
end,
[83]=function(H,bo,b,bq,L,w,a,n,aO,P,bv,q,J,cC,x,N,af,aX,E,cc,aQ)
return function(e,b6,au,c)local g,f=n.S(a.hero)or 1,a.person
local C,i=bo[e],bq[b6]local c5=c and c.bags or 3
return H.tx(function()if c and not c.alarm and c5==0 then aQ(g,6);return c.quit and b(false,'You left one by one, as you came.')or aO(g,b(false,'An attempted raid'),60,20,10)and b(false,'The watchman remembered your faces. A trial follows.')or b(false,'You left by the roof with nothing.')end
local Y=q(100)<=P(58+bv()-C[4]+aX(f)/2-i[2]-J(cC(g)/4)-(c and c.alarm and 34 or 0)+(a.Odds.s(4)-5)*3,6,94)aQ(g,25+e*10)local h=w(C[1])..'. 'if Y then
local p=E(C[3]*i[3]*(0.35+c5*0.25)*(80+q(40))/100);local bl=E(p/(1+#L.gang*0.5));cc(f,bl);af(6+e*4)
for X,j in ipairs(L.gang)do j.l=N(100,j.l+10);j.s=N(60,j.s+2)end
h=h..b(false,'Clean. In all ')..a.dollars(p)..b(false,', your share ')..a.dollars(bl)..'.'else
f.health=x(5,f.health-10-q(15));local j=L.gang[q(#L.gang)]
h=h..b(false,'The bell rang. It was a fight to the corner. ')if j and q(2)==1 then for I,l in ipairs(L.gang)do if l==j then table.remove(L.gang,I);break end end;h=h..j.n..b(false,' did not come back.')end
end
if aO(g,b(false,'Armed raid'),150,45,Y and 0 or 30)then h=h..b(false,' You were identified, a trial follows.')end
a.log(b(false,'Raid'),h)return h
end)end
end,
[84]=function(H,a6,b,s,L,a,n,a8,cs,aO,P,bv,q,J,x,N,af,aX,v,aQ)
return function(cU)local g,f=n.S(a.hero),a.person
local a_,cb=s.boss(g)if#L.gang<1 and cU~=3 then a.err=b(false,'Nobody takes the streets alone. Gather people.');return false end
if not cs(28,180)then return false end
return H.tx(function()L.last=v();f.energy=f.energy-28
local dj=bv()+aX(f)/2+a8()+(L.turf[g]or 0)/4
local h
if cU==2 then
if q(100)<=a.Odds.calc(34+J(L.rep/3),{{k=5,w=5},{k=4,w=2}})then local p=12+q(10);L.turf[g]=N(90,(L.turf[g]or 0)+p);h=a_..b(false,' gave up the market. The tea was strong and all hands were on the table.')
else af(-2);h=a_..b(false,' listened, laughed and poured your tea into the ficus.')end
elseif cU==1 then
aQ(g,12)if q(100)<=P(50+dj-cb,8,92)then local p=18+q(14);L.turf[g]=N(100,(L.turf[g]or 0)+p);af(4);h=b(false,'Two streets are yours. The lamps there are lit at your word now.')
else f.health=x(5,f.health-10-q(12));L.turf[g]=x(0,(L.turf[g]or 0)-10);for X,j in ipairs(L.gang)do j.l=j.l-8 end;h=b(false,'You fell back through the yards. ')..a_..b(false,' did not even leave his house.')end
else
aQ(g,35)if q(100)<=P(22+dj-cb/2,5,80)then
L.kills=L.kills+1;L.dead[g]=(L.dead[g]or 0)+1;L.turf[g]=N(100,(L.turf[g]or 0)+45);af(14);f.stress=P(f.stress+30,0,100);L.ghost=v()+8+q(20)h=a_..b(false,' no longer rules these streets. There were many flowers at the funeral and everyone watched you.')
if a.Past then a.Past.add(n.title(n.Cities()[g])..b(false,': the old street boss is gone.'),true)end
if aO(g,b(false,'Murder'),200,100,15)then h=h..b(false,' So did the police.')end
elseif q(100)<=22 then f.health,f.alive,f.deathCause=0,false,'violence';f.deathNote=a_..b(false,' was waiting. The chair opposite had been drawn back.');a6.checkDeathBio();return true
else f.health=x(4,f.health-35);af(-3);L.vend=v()+5+q(12);h=a_..b(false,' survived and remembers. You had to be stitched up too.')end
end
if(L.turf[g]or 0)>=100 and not L.crown then L.crown=true;if a.Past then a.Past.add(b(false,'The streets of ')..n.title(n.Cities()[g])..b(false,' are yours now.'))end end
a.log(b(false,'Street'),h);a.err=h
return true
end)end
end,
[85]=function(b,a,a8,q,x,af,aX)
return function(f,k)if q(100)<=22+aX(f)+a8()then af(2);local p=q(9);f.cash=f.cash+p;return b(false,'Two are down, the third apologises. They had ')..a.dollars(p)..'.'end
if q(100)<=4 then a.Body.die('crime',b(false,'The wallet should have been given up. It held ')..a.dollars(k.m)..'.');return''end
f.cash=x(0,f.cash-k.m);return a.Body.hurt(f,q(2)==1 and'ribs'or'head',b(false,'There were three. They took ')..a.dollars(k.m)..'.')or b(false,'There were three.')end
end,
[86]=function(H,bo,b,s,bq,L,w,a,n,a8,bv,J,cC,aX,E)
return function()local f,g=a.person,n.S(a.hero)local r=g and n.Cities()[g];if r and r.ghost then g=nil end
a.header(b(false,'The street'),s.title()..(L.kills>0 and b(false,' · on your conscience ')..L.kills or''))
a.bar(80,b(false,'Street name'),L.rep,100);a.bar(108,b(false,'Police attention'),cC(g),100)a.text(16,134,b(false,'Abroad you are wanted less: every country searches for itself.'),448,16)
a.tabs({b(false,'Jobs'),b(false,'Gang'),b(false,'Districts')})if not g then a.wrap(b(false,'Nobody to rob in the woods. Squirrels are poor.'),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,b(false,'Pockets'),s.pocket)
a.btn(164,206,152,50,b(false,'A shop'),s.shoplift)a.btn(320,206,152,50,b(false,'A lane'),s.mug)local cN,ac=a.Odds.caught(g,14)a.text(16,259,b(false,'Caught: ')..cN..b(false,' of 100 · ')..a.Odds.why(ac,2),448,15)a.bold(16,277,b(false,'Break into a house · 2.5 h'),448,17)
for e,u in ipairs(s.DWELL)do a.btn(8+(e-1)%2*236,298+J((e-1)/2)*60,228,54,w(u[1]),function()s.scout(e)end)end
a.bold(16,424,b(false,'A big job with the gang'),448,18)if L.pick then
for e,i in ipairs(bq)do a.btn(8,450+(e-1)*58,464,52,w(i[1]),function()s.big(L.pick,e)end)end
a.btn(8,626,464,52,b(false,'Change your mind'),function()L.pick=nil end)else
for e,C in ipairs(bo)do a.btn(8,450+(e-1)*58,464,52,w(C[1])..b(false,' · people ')..e..b(false,' · up to ')..a.dollars(E(C[3]*1.4)),function()L.pick=e end)end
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
local a_,cb=s.boss(g);local Z=L.turf[g]or 0
a.bar(214,n.title(r),Z,100)local d=a.wrap(Z>=100 and b(false,'The town is yours. While you are here with your people nobody argues.')or b(false,'The street boss: ')..a_..b(false,'. His strength ')..cb..b(false,', yours ')..E(bv()+aX(f)/2+a8())..'.',246,444,25,3)+8
if Z<100 then
a.btn(8,d,464,56,b(false,'Push his people out'),function()s.fight(1)end)a.btn(8,d+62,464,56,b(false,'Agree on a division'),function()s.fight(2)end)a.btn(8,d+124,464,56,b(false,'Remove the boss...'),function()a.confirm(b(false,'Go for a killing?'),b(false,'You may die yourself. The police will search, and at night there will be dreams.'),function()s.fight(3)end,b(false,'Go'))end)
end
d=d+(Z<100 and 190 or 6)a.btn(8,d,464,56,b(false,'Police chief: ')..(L.cop[g]and b(false,'on your side')or a.Power.knownChief(g)==false and b(false,'honest')or b(false,'have a talk')),s.bribe)d=d+70
for c,i in pairs(L.turf)do if d<650 then a.text(16,d,n.title(n.Cities()[c])..': '..i..b(false,' of 100 · income ')..a.dollars(s.income(c)),448,18);d=d+25 end end
if d<640 then a.wrap(b(false,'Three towns, and they will call you king of the streets.'),d+4,444,22)end
end
a.bottom(a.back)end
end}