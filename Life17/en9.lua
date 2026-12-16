local C=L17
do
local a=C.V
local W,L,A,G,T=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local c,av=a.L,a.roll
local r,ao,c9,Z,H,x=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local t=H.dice
local function I(y)return c(y[1],y[2])end
local function w()return a.elapsed or 0 end
local j={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=j
local aK={{'care',{false,'Hospitals'},0.24,{3,22},3,'care'},{'edu',{false,'Schools'},0.20,{1,2},2,nil},
{'safe',{false,'Police and fire'},0.18,{4,11},2,'safe'},{'clean',{false,'Water and streets'},0.16,{16,17,18},2,'clean'},{'road',{false,'Roads'},0.10,nil,1,'road'},{'social',{false,'Benefits and shelters'},0.12,{23},3,nil},
}j.LINES=aK
function j.level(d,aw)local D=j.budget[d];return D and D[aw]or 100 end
local function bm(p,R)if not R[4]or R[1]=='social'then return true end
for N,g in ipairs(R[4])do local P=p.services[g];if P and P.count>0 then return true end end
return false
end
function j.cost(d,R,ag)local p=r.Cities()[d]if not bm(p,R)then return 0 end
local ah,k=0,0
for N,g in ipairs(R[4]or{})do if p.services[g]then k=k+1;ah=ah+a.Works.loss(d,g)end end
return G(x.base(d)*0.92*R[3]*(ag or j.level(d,R[1]))/100*(k>0 and 1-0.8*ah/k or 1))
end
function j.spending(d)local k=0;for N,R in ipairs(aK)do k=k+j.cost(d,R)end;return k+(j.debt>0 and x.mayorCid==d and j.debtWk or 0)end
function j.change(d,aw,z)if x.mayorCid~=d then return false end
local bc=j.level(d,aw)local ag=T(bc+z,0,150)
if ag==bc then return false end
return C.tx(function()j.budget[d]=j.budget[d]or{}j.budget[d][aw]=ag~=100 and ag or nil
if z<0 then x.changeApproval(d,-2)end
ao.refresh();a.Town.touch()if ag==0 then a.log(c(false,'Mayor'),c(false,'Funding stopped: ')..aw..'.')end
return true
end)end
function j.mood(d)local k,p=0,r.Cities()[d]for N,R in ipairs(aK)do
if bm(p,R)then k=k+R[5]*(j.level(d,R[1])-100)/100
elseif R[1]=='care'or R[1]=='edu'then k=k-0.5 end
end
return k+a.Works.mood(d)end
local function cw(p,z)
local D=j.budget[p.id or 0]if not D or p.ghost then return end
for N,R in ipairs(aK)do
local ag=D[R[1]]if ag then
local B=R[6]if B then z[B]=T((z[B]or 5)+G((ag-100)/25*(B=='care'and 0.9 or 0.7)),0,10)end
if ag<50 and R[4]then for N,g in ipairs(R[4])do local P=p.services[g];if P then ao.setOpen(p,g,ag==0 and 0 or math.ceil(P.open/2))end end end
end
end
end
function j.deposit(d)return 50+(r.Cities()[d].class or 1)*35 end
function j.checks(d)local e=a.person
local br=a.Past and a.Past.hero(e)or 0
local ap=br>0 and 35 or 45
local cx=not(e.traits and e.traits.record)or w()-(a.Past and a.Past.freed or 0)>=1095
return{{c(false,'school certificate'),(e.edu or 1)>=2},{c(false,'fame ')..x.getFame(d)..c(false,' of ')..ap,x.getFame(d)>=ap},{c(false,'half a year of work')..(br>0 and c(false,' (not for a war hero)')or''),br>0 or(e.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{c(false,'you live in this town'),e.housing~='none'and e.homeCid==d},{c(false,'no record in the last 3 years'),cx},{c(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{c(false,'deposit ')..a.dollars(j.deposit(d)),e.cash>=j.deposit(d)},}end
function j.nominate(d)for N,b in ipairs(j.checks(d))do if not b[2]then return false,c(false,'Condition not met: ')..b[1]..'.'end end
if x.mayorCid>0 then return false,c(false,'You are already a mayor.')end
if w()-x.lastRunDay<182 then return false,c(false,'Next election in ')..(182-w()+x.lastRunDay)..c(false,' days')end
return C.tx(function()local e=a.person
e.cash=e.cash-j.deposit(d)x.lastRunDay=w()j.camp={cid=d,day=w()+28,pts=0,deb=w()+12}
a.log(c(false,'Election'),c(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..ao.mayor(r.Cities()[d])..'.')return true
end)end
H.ext.appr=function(N,y)local b=x.mayorCid;if b>0 then x.changeApproval(b,y);return c(false,'Approval ')..(y>0 and'+'or'')..y..'%.'end end
H.ext.treas=function(N,y)local b=x.mayorCid;if b>0 then x.ensureCityGov(b);y=x.big(b,y);x.treasury[b]=x.treasury[b]+y;return c(false,'Treasury ')..(y>0 and'+'or'')..a.dollars(y)..'.'end end
H.ext.kick=function(e,y)local k=x.big(A(1,x.mayorCid),y);e.cash=e.cash+k;j.took=j.took+k;return c(false,'You get ')..a.dollars(k)..'.'end
H.ext.susp=function(N,y)j.susp=T(j.susp+y,0,100);return y>0 and c(false,'People may find out.')or nil end
H.ext.votes=function(N,y)if j.camp then j.camp.pts=j.camp.pts+y;return c(false,'Votes ')..(y>0 and'+'or'')..y..'.'end end
H.add({debate={t={false,'The debate'},x={false,'The hall is full, knitters in the front row. Your rival smiles: "And what exactly have you done for the town?" The hall turns to you.'},
o={{{false,'Quote the figures'},function(e,m)local X=t(12)<=e.stats[4];return H.fx(e,{votes=X and 8 or-3,stress=5},m)..(X and c(false,' The knitters put down their needles.')or c(false,' At the third figure somebody yawned.'))end},
{{false,'Make a joke'},function(e,m)local X=t(12)<=e.stats[5];return H.fx(e,{votes=X and 9 or-4},m)..(X and c(false,' Even your rival laughed. Then regretted it.')or c(false,' The joke was taken literally.'))end},
{{false,'Dig up his past'},{votes=4,fame=-3,stress=8},{false,'He dug up yours in reply. The hall was pleased with both.'}},{{false,'Speak of the war'},function(e,m)local Q=a.Past and a.Past.hero(e)or 0;return H.fx(e,{votes=Q>0 and 11 or e.vet and-5 or-6},m)..(Q>0 and c(false,' The hall stood up.')or e.vet and c(false,' Nobody wants to hear about a lost war.')or c(false,' They asked where you served. It was awkward.'))end}}},
m_bribe={t={false,'An envelope'},x={false,'A contractor praises the view and forgets an envelope on the desk. Inside are {$15} and an estimate for a bridge priced as two.'},
o={{{false,'Take it'},{kick=15,susp=28,treas=-70},{false,'The bridge will be built. One. Probably.'}},{{false,'Return it before witnesses'},{appr=7,stress=4},{false,'The contractor said it was photographs. The witnesses wrote that down.'}},{{false,'Hand it to the treasury'},{treas=15,appr=3,susp=4},{false,'The accountant searched for a name for it. He chose "other".'}}}},
m_nurse={t={false,'White coats'},x={false,'The nurses came to your windows without shouting, with thermos flasks. That is worse than shouting. They want a raise and a new steriliser.'},
o={{{false,'Give {$60} from the treasury'},{treas=-60,appr=8},{false,'They left you a flask. The tea was excellent.'}},{{false,'Promise by spring'},{appr=-3,stress=4},{false,'They wrote your promise down. With the date.'}},{{false,'Dismiss the leaders'},{appr=-12,treas=15},{false,'A week later there was nobody to give injections.'}}}},
m_smoke={t={false,'Black snow'},x={false,'Laundry dries grey in the riverside quarter. The plant gives a third of the taxes and half of the smoke. Its director is already in the waiting room, looking at his watch.'},
o={{{false,'Make them fit filters'},{appr=9,treas=-30},{false,'The snow turned white. So did the director.'}},{{false,'Take {$80} for the treasury'},{treas=80,appr=-5},{false,'It is now called an "ecology fee".'}},{{false,'Buy everyone soap'},{treas=-12,appr=-1,mood=4},{false,'The soap ran out sooner than the smoke.'}}}},
m_dogs={t={false,'The dog question'},x={false,'A pack has taken over the market. Half the town demands its removal, the other half feeds it and has named every dog.'},
o={{{false,'Build a shelter · {$40}'},{treas=-40,appr=6},{false,'The woman who knows them all by name was made director.'}},{{false,'Give them to households'},{appr=4,energy=-8},{false,'You took one yourself. Temporarily. She disagrees.'}},{{false,'Do nothing'},{appr=-4},{false,'The leader of the pack now greets you at the hall as an equal.'}}}},
m_press={t={false,'The journalist'},x={false,'A young reporter asks how much the new fountain cost and why it looks like your father-in-law. The pencil is ready.'},
o={{{false,'Show him all the bills'},function(e,m)return H.fx(e,j.susp>20 and{appr=-10,susp=12}or{appr=8},m)..(j.susp>20 and c(false,' He found something extra in them.')or c(false,' The article was dull and honest. People believed you.'))end},{{false,'Throw him out'},{appr=-6,stress=4},{false,'The next day the fountain was on the front page.'}},{{false,'Offer him a post'},{susp=8,treas=-15},{false,'He accepted. And began to write noticeably worse.'}}}},
m_evict={t={false,'A house to be pulled down'},x={false,'A house where an old woman lives with her geraniums must go for a new street. The plan is signed, the tractor is warming up.'},
o={{{false,'Bend the street around it'},{treas=-35,appr=8},{false,'The street came out crooked and the prettiest in town.'}},{{false,'Move her somewhere better'},{treas=-20,appr=4},{false,'The geraniums rode in the front seat.'}},{{false,'Pull it down'},{appr=-10,treas=20},{false,'The street is straight. For some reason people walk it fast.'}}}},
m_party={t={false,'A guest from the capital'},x={false,'A minister is dropping in for an hour. They say he decides who gets money. They also say he loves fishing and hates speeches.'},
o={{{false,'Take him fishing'},{treas=90,energy=-10,mood=8},{false,'He caught a boot and was happy. The money came on Friday.'}},{{false,'Show him the hospital and the potholes'},{treas=50,appr=6},{false,'He honestly fell into a pothole. It helped.'}},{{false,'A parade and speeches'},{treas=-20,appr=2},{false,'He slept with his eyes open. A man of experience.'}}}},
})local aL={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function j.fall(ay)j.camp=nil
if x.mayorCid<=0 then return end
x.mayorCid=0;x.lastRunDay=w()a.person.jobTitle=nil
x.lastActionMsg=ay
j.susp,j.took,j.terms,j.debt,j.debtWk=0,0,0,0,nil
a.log(c(false,'Dismissed'),ay)end
function j.onCase(bL,cz)if j.camp then
j.camp=nil
a.log(c(false,'Election'),c(false,'You were struck off the ballot because of the criminal case.'))end
local d=x.mayorCid
if d<=0 then return end
x.changeApproval(d,-25)a.log(c(false,'Scandal'),c(false,'The papers: a case against the mayor, ')..a.lower(bL)..c(false,'. Approval -25%.'))if cz>=21 or x.approval[d]<35 then j.fall(c(false,'The council dismissed you pending trial: ')..a.lower(bL)..'.')end
end
function j.reelect(e,d)local N,N,a_=x.ensureCityGov(d)local ah=T(G(a_*0.82+8-j.susp/4)+t(9)-5,5,92)j.terms=j.terms+1
if j.terms>=3 then j.fall(c(false,'Three terms are the legal limit. The town thanks you.'));return end
if ah>=51 then
x.termWeeksLeft=52
a.log(c(false,'Election'),c(false,'Re-elected with ')..ah..'%.')if a.Past then a.Past.add(c(false,'Re-elected mayor: ')..ah..'%.')end
else j.fall(c(false,'The term is over and the election lost: ')..ah..'%.')end
end
local function aN(e,O)local b=j.camp
if not b then return end
if w()>=b.deb and not b.done and r.S(a.hero)==b.cid then b.done=1;H.push('debate',{c=b.cid})end
if w()>=b.day then
j.camp=nil
x.campPts=b.pts
if r.S(a.hero)~=b.cid then x.lastActionMsg=c(false,'You were not in town on election day and lost.');a.log(c(false,'Election'),x.lastActionMsg)
else x.runForMayor(b.cid,true)end
x.campPts=nil
if O then O.stopReason=x.lastActionMsg end
end
end
function j.week(e,d,O)local k=j.mood(d)if x.approval[d]>65 then k=k-1 end
if r.S(a.hero)~=d then j.away=j.away+1;if j.away>=2 then k=k-4 end else j.away=0 end
if j.debt>0 then j.debt=A(0,j.debt-(j.debtWk or 1));if j.debt==0 then j.debtWk=nil end end
j.susp=A(0,j.susp-1)if j.susp>8 and t(100)<=j.susp/3+L(10,j.took/x.base(d)*20)then
local aV=j.took
a.Purse.owe(d,aV)local aS=a.EduLaw.openCase(d,aV>0 and c(false,'Embezzlement')or c(false,'Corruption'),120+W(L(aV,4000000)/4),a.Purse.term(d,aV),7);if a.Code.grand(d,aV)then aS.grand=1 end
if O then O.stopReason=c(false,'Auditors found traces of bribes. A trial is set.')end
j.susp=0
return 0
end
if w()>=j.next and r.S(a.hero)==d and x.mayorCid==d then
local g=aL[t(#aL)]if g~=j.last and H.push(g,{c=d})then j.last=g;j.next=w()+12+t(12)end
end
return k
end
local function cD()local d=x.mayorCid
local e=a.person
if d<=0 or r.S(a.hero)~=d then a.screen='politics';return end
local p=r.Cities()[d]local c5,bB,a_=x.ensureCityGov(d)local c_,c2,bW=x.cityBudgetNumbers(d)
local function M(at)return function()local X,J=at();if not X then a.err=J or c(false,'Not now.')end end end
a.header(c(false,'Town Hall: ')..r.title(p),c(false,'treasury ')..a.Purse.short(bB)..c(false,' · approval ')..a_..'%')
a.tabs({c(false,'Budget'),c(false,'Works'),c(false,'Affairs'),c(false,'The town')})if a.filter==1 then
local h=206
for N,R in ipairs(aK)do
local ag,cG=j.level(d,R[1]),bm(p,R)a.bold(14,h+4,I(R[2]),226,19)if cG then
for g=1,6 do local q=14+(g-1)*26;if ag>=g*25 then a.ink(q,h+33,22,12)else a.box(q,h+33,22,12)end end
a.text(176,h+29,ag..'%',50,18)a.bold(222,h+28,a.Purse.short(j.cost(d,R)),92,18,true)a.hit(8,h,306,56,function()a.Purse.go('line',R[1])end,I(R[2]))a.btn(318,h+4,74,48,'-',M(function()return j.change(d,R[1],-25)end))a.btn(398,h+4,74,48,'+',M(function()return j.change(d,R[1],25)end))
else
a.text(14,h+30,c(false,'none in town, people travel'),296,16)a.btn(318,h+4,154,48,c(false,'Build'),function()a.filter=2 end)end
a.line(14,h+57,466,h+57)h=h+61
end
a.bold(14,h+12,c(false,'Tax ')..c5..'%',226,20)
a.btn(244,h+4,110,48,'-2%',M(function()return x.adjustTax(d,-2)end))a.btn(362,h+4,110,48,'+2%',M(function()return x.adjustTax(d,2)end))h=h+60
a.text(14,h,c(false,'taxes ')..a.Purse.short(c_)..c(false,' · spending ')..a.Purse.short(c2)..c(false,' · result ')..(bW>=0 and'+'or'')..a.Purse.short(bW)..c(false,'/wk'),452,18)
local bu=j.mood(d)a.wrap(c(false,'Mood from the budget: ')..(bu==0 and'0'or(bu>0 and'+'or'')..string.format('%.1f',bu))..c(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),h+26,444,22,3)
elseif a.filter==2 then
local h=206
local ab,m,D=a.Town.menu(d,0,7,606)local b5=a.Town.site(d)for i=m,D do
local J=ab[i]local n=J[1]local P=type(n)=='number'and(p.services[n]or p.business[n])local a1,bd=0,nil
for N,v in pairs(a.Town.own[d]or{})do if v.k=='m'and v.s==tostring(n)then if v.w then bd=L(bd or 99,v.w)else a1=a1+1 end end end
local bS=n=='park'and a1+((p.class or 1)>=2 and not(a.Works.gone[d]or{})['park:1']and 1 or 0)or A(P and P.open or 0,a1)a.bold(14,h+3,I(J[2]),300,19)a.text(14,h+28,(bd and(c(false,'building, weeks: ')..bd)or(bS>0 and c(false,'have: ')..bS or c(false,'none')))..' · '..a.Town.effect(d,J),316,16)
local a3=b5 and a.Works.plan(d,b5,'build',tostring(n),'city')a.btn(336,h+2,136,48,a3 and a.Purse.short(a.Works.usual(d,a3))or c(false,'no land'),function()if a3 then a.Works.tender(a3)else a.err=c(false,'There is no free land left: something must go.')end
end)a.line(14,h+53,466,h+53)h=h+56
end
a.btn(8,664,228,56,c(false,'Plan: raze, repair'),function()a.Town.show(d)end)a.btn(244,664,228,56,c(false,'All buildings'),function()a.Town.cid=d;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,c(false,'Approval'),a_,100)a.text(16,246,c(false,'Weeks to the election: ')..x.termWeeksLeft..c(false,' · salary $')..x.mayorSalary()..c(false,'/wk · term ')..(j.terms+1)..c(false,' of 3'),448,17)
local h=276
local function D(bt,at)a.btn(8,h,464,54,bt,at);h=h+60 end
D(c(false,'Receive citizens · 3 h · approval +4'),M(function()if w()-j.meet<7 then return false,c(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return C.tx(function()j.meet=w();x.changeApproval(d,4);Z.gainCraft(e,16,2);e.stress=L(100,(e.stress or 0)+5);a.err=c(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))D(c(false,'Ask the capital for money · 2 h'),M(function()if w()-j.grant<90 then return false,c(false,'Once in three months. Wait ')..(90-w()+j.grant)..c(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()j.grant=w()local X=t(100)<=35+W(Z.craftLevel(e,16)/2)+e.stats[5]*2
local k=x.big(d,120+(p.class or 1)*110)if X then x.treasury[d]=bB+k;a.err=c(false,'The capital gave ')..a.dollars(k)..'.'else a.err=c(false,'The capital replied: "Hold on."')end
return true
end)end))D(j.debt>0 and c(false,'Town loan: left ')..a.dollars(j.debt)or c(false,'Take a town loan of ')..a.dollars(x.big(d,600)),M(function()if j.debt>0 then return false,c(false,'Repaid at ')..a.dollars(j.debtWk or 1)..c(false,' a week.')end
return C.tx(function()j.debt,j.debtWk=x.big(d,690),x.big(d,24);x.treasury[d]=bB+x.big(d,600);a.err=c(false,'The treasury is refilled. Repay ')..a.dollars(j.debtWk)..c(false,' a week, with interest.');return true end)
end))a.btn(8,h,228,54,c(false,'Take from the treasury'),function()a.Purse.go('steal')end)a.btn(244,h,228,54,c(false,'Flee abroad'),function()a.Purse.go('flee')end);h=h+60
a.btn(8,h,228,54,c(false,'Give to the town'),function()a.Purse.go('gift')end)
a.btn(244,h,228,54,c(false,'Resign'),function()a.confirm(c(false,'Resign as mayor?'),c(false,'No election for half a year.'),function()C.tx(function()j.fall(c(false,'You resigned.'));a.screen='politics';return true end)end,c(false,'Resign'))
end);h=h+60
if x.lastActionMsg then h=a.wrap(x.lastActionMsg,h+6,444,22,3)end
a.wrap(c(false,'Below 22% approval or a treasury a week of taxes in the red the council removes you. Two weeks out of town cost votes too.'),A(h+6,660),444,21,3)
else
local z=p.d
local h=212
local function ba(k,y)a.bold(16,h,k,170,19);for g=1,10 do local q=190+(g-1)*22;if g<=y then a.ink(q,h+4,18,14)else a.box(q,h+4,18,14)end end;a.bold(416,h,tostring(y),50,20,true);h=h+36 end
ba(c(false,'Health care'),z.care);ba(c(false,'Cleanliness'),z.clean);ba(c(false,'Safety'),z.safe);ba(c(false,'Roads'),z.road)
h=h+6
local function aT(m,D)a.text(16,h,m,270,18);a.bold(280,h,tostring(D),186,19,true);h=h+30 end
aT(c(false,'People'),a.num(z.pop));aT(c(false,'Looking for work'),a.num(z.seek));aT(c(false,'Poor'),a.num(z.poor));aT(c(false,'Firms'),a.num(p.firms))
aT(c(false,'Born and died a year'),a.num(z.births)..' / '..a.num(z.deaths))local E,V=a.Past.ruinText(d)if E then h=a.wrap(c(false,'The town is recovering: ')..E..'.',h+4,444,22,2)end
a.btn(8,648,228,60,c(false,'Town plan'),function()a.Town.show(d)end)
a.btn(244,648,228,60,c(false,'All figures'),function()a.Town.cid=d;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function aF()j.budget,j.camp,j.susp,j.took,j.terms,j.next,j.meet,j.grant,j.debt,j.away,j.last,j.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
C.reg('mayor',{reset=aF,day_step=aN,city_mod=cw,extra=function()return{b=j.budget,c=j.camp,s=j.susp,t=j.took,n=j.terms,x=j.next,m=j.meet,g=j.grant,d=j.debt,a=j.away,l=j.last,p=j.debtWk}end,setExtra=function(q)aF()j.budget,j.camp,j.susp,j.took,j.terms,j.next,j.meet,j.grant,j.debt,j.away,j.last=q.b or{},q.c,q.s or 0,q.t or 0,q.n or 0,q.x or 0,q.m or-99,q.g or-99,q.d or 0,q.a or 0,q.l
j.debtWk=q.p
if next(j.budget)and#r.Cities()>0 then ao.refresh()end
end,deal_cards=function(ac)if j.camp then ac[#ac+1]={c(false,'Mayoral election in ')..A(0,j.camp.day-w())..c(false,' days · for you ')..x.pollSupport(j.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=cD},})
end
do
local a=C.V
local W,L,A,G,T=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local c,av=a.L,a.roll
local r,ao,c8,S,aE,x,j,Y,H=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function I(y)return c(y[1],y[2])end
local function w()return a.elapsed or 0 end
local t=H.dice
local f={}a.Power=f
local function aF()f.st,f.dirt,f.honor,f.next,f.know,f.fell,f.no,f.app,f.perm,f.deny,f.trail,f.deal,f.pick,f.ch,f.sack,f.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
aF()function f.epoch(d)return d and f.fell[d]or 0 end
function f.law(d)return av(r.Cities()[d].country or 1,971,10)end
function f.takes(d)local p=r.Cities()[d]if not p or p.ghost or x.mayorCid==d then return false end
local aR,aU=f.law(d),p.d and p.d.safe or 5
if aR>=8 or aU>=9 then return false end
return av(d*61+f.epoch(d),972,60)+(8-aR)*5+(8-aU)*3>=44
end
local cg={{false,'weak'},{false,'so-so'},{false,'strict'}}function f.lawWord(d)local k=f.law(d);return I(cg[k<=3 and 1 or k<=7 and 2 or 3])end
local function a9(d,ct)local k=5+f.law(d)*3+(r.Cities()[d].d.safe or 5);return T(ct and W(k/2)or k,3,45)end
f.risk=a9
local function cY(d,K)local cS=aE.razeMan(S.plan(d)[K])return G((r.Cities()[d].class or 1)*18+cS*2*aE.wage(d)*0.35+aE.anger(d,K)*7)
end
function f.price(d,i)local p=r.Cities()[d]local b=p.class or 1
local k=i.k=='chief'and 30+b*25 or i.k=='roof'and 40+b*40 or i.k=='plot'and cY(d,i.i)or i.k=='case'and G(a.EduLaw.legalCase.fine*0.8+L(a.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(p.class or 1)*30)*(i.f==4 and 2 or 1)+A(0,60-f.chance(d,i.f,i.b,i.d))*2
return A(20,G(k/5)*5)end
function f.take(d,K,cV)local v=S.plan(d)[K]local E={k='lot',c=cV}if v.t=='obj'then E.b,E.bk='bld',v.k
elseif v.t=='park'or v.t=='church'or v.t=='bank'or v.t=='club'then E.b,E.bk='bld',v.t
elseif v.t=='own'and v.o.k=='m'then E.b,E.bk='bld',tonumber(v.o.s)or v.o.s
elseif v.t=='own'and v.o.k=='clear'then E.b=nil
elseif v.t=='free'then E.b=nil
elseif S.LAND[v.t]then E.b=v.t
else return false end
aE.drop(d,v)S.own[d]=S.own[d]or{}S.own[d][K]=E
S.touch();ao.refresh()return true
end
function f.forSale(v)return v.t=='obj'and ao.private(v.k)end
function f.unseat(d)f.fell[d]=(f.fell[d]or 0)+1;f.no[d]=nil;if f.app and f.app.c==d then f.app=nil end end
function f.canAsk(d,K)local v=S.plan(d)[K]
if x.mayorCid==d then return false end
return v.t=='obj'and not(v.k>=5 and v.k<=8 or v.k==14)or v.t=='park'or v.t=='church'or v.t=='own'and v.o.k=='m'and not v.o.w
end
function f.buyPrice(d,K)local v=S.plan(d)[K]local p=r.Cities()[d]local cQ=S.land(d,K)*1.3
local P,cy=S.grade(d,v.k,v.u)local cu=(v.k==13 and Y.FORMATS[5][4]or v.k==21 and 160000 or Y.FORMATS[2][4])*(cy and 0.6 or 0.6+P*0.05)return G((cQ+cu)/5)*5
end
function f.buy(d,K)local v,e=S.plan(d)[K],a.person
if not f.forSale(v)then return false,c(false,'This building is not for sale.')end
local k=f.buyPrice(d,K)if e.cash<k then return false,c(false,'You are short of ')..a.dollars(k-e.cash)..'.'end
return C.tx(function()e.cash=e.cash-k
a.log(c(false,'Land'),c(false,'Bought together with the plot: ')..ao.placeName(v.k)..', '..a.dollars(k)..'.')
return f.take(d,K,k)end)end
function f.shut(d,K)local v=S.plan(d)[K]local i=v.t=='own'and v.o
if not i or i.k~='firm'then return false end
local B,k=aE.firm(i.f)if not B then return false end
return C.tx(function()if(B.acqK or 0)>0 then aE.drop(d,{t='obj',k=B.acqK,u=B.acqU})end
local c1=Y.retail(B)Y.closeAndSellFirm(k)S.own[d][K]={k='lot',b='bld',bk=c1 and 19 or 13,c=S.landPrice(d,K)or 20}for o,s in pairs(S.own[d])do if s.f==B.id and s.k~='lot'then S.own[d][o]={k='lot',b='bld',bk=13,c=20}end end
S.touch()
return true
end)end
local function bq(k)return k<=50 and 1 or k<=80 and 1.8 or 4 end
function f.chiefEra(d)return W((a.year+av(d,975,4))/4)*100+f.epoch(d)*10+(f.sack[d]or 0)%10 end
function f.chief(d)return ao.mayor({originId=d*23+f.chiefEra(d)%9973})end
function f.chiefTakes(d)local p=r.Cities()[d]if not p or p.ghost then return false end
local aR,aU=f.law(d),p.d and p.d.safe or 5
if aR>=9 or aU>=10 then return false end
return av(d*67+f.chiefEra(d),976,60)+(8-aR)*4+(8-aU)*3>=36
end
function f.knownChief(d)local b=f.ch[d];if b and b.e==f.chiefEra(d)and b.k then return b.k==1 end end
function f.chiefFee(d)return G((4+(r.Cities()[d].class or 1)*4)*bq(av(d*71+f.chiefEra(d),977,100)))end
function f.paid(d)return a.Street and a.Street.get().cop[d]and true or false end
function f.roofed(d)local E=f.roof[d];if E and E.e==f.epoch(d)and E.t>w()then return E.t-w()end end
local function _(i)return i.k=='chief'end
local function b6(d,i)if _(i)then return f.chiefTakes(d)end;return f.takes(d)end
local function cP(d,i)if _(i)then return f.knownChief(d)end;return f.known(d)end
local function a4(d,i,y)
if _(i)then f.ch[d]={e=f.chiefEra(d),k=y,no=f.ch[d]and f.ch[d].no}else f.know[d]={f.epoch(d),y}end
end
local function aG(d,i)if _(i)then return f.chief(d)end;return ao.mayor(r.Cities()[d])end
local function cB(d,i)if _(i)then local b=f.ch[d];return b and b.e==f.chiefEra(d)and b.no or-999 end;return f.no[d]or-999 end
local function b4(d,i)if _(i)then local b=f.ch[d]or{};f.ch[d]={e=f.chiefEra(d),k=b.e==f.chiefEra(d)and b.k or nil,no=w()}else f.no[d]=w()end
end
function f.need(d,i)local P=_(i)and bq(av(d*71+f.chiefEra(d),977,100))or bq(av(d*59+f.epoch(d),974,100))
return A(20,G(f.price(d,i)*P/5)*5)end
local function cI(d,i,k)return T(G(a9(d)*f.need(d,i)/A(1,k)),3,45)end
function f.offer(d,i,k)local e=a.person
if e.cash<k then return false,c(false,'You are short of ')..a.dollars(k-e.cash)..'.'end
if w()-cB(d,i)<60 then return false,c(false,'You have been shown the door. Wait a couple of months.')end
if(i.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return C.tx(function()local az,ap=aG(d,i),f.need(d,i)
i.n=(i.n or 0)+1
if not b6(d,i)then
a4(d,i,0);b4(d,i)x.addFame(d,-5)if t(100)<=20+f.law(d)*5 then
a.EduLaw.openCase(d,c(false,'Attempted bribery'),G(L(k,400)/2),15,7)f.msg=_(i)and az..c(false,' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
or az..c(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else f.msg=az..c(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
a.log(_(i)and c(false,'Police')or c(false,'Town Hall'),c(false,'The bribe was refused.'))return true
end
if k<ap then
a4(d,i,1)if i.n>=4 or k<ap*0.2 and i.n>=2 then
b4(d,i)f.msg=az..c(false,' stands up: "We are wasting public time." Better stay away for a couple of months.')
else
i.say=k<ap*0.35 and c(false,'"Is this for tea? I do not drink tea." The sum offended him.')or k<ap*0.7 and c(false,'"I am hard of hearing. Speak louder, much louder."')
or c(false,'"I almost heard you. Just a little louder."')end
return true
end
e.cash=e.cash-k
a4(d,i,1)if i.k=='plot'then f.take(d,i.i,k)elseif i.k=='permit'then f.perm[f.key(d,i.f,i.b)]={t=w()+180,d=i.d};if f.app and f.app.c==d then f.app=nil end
elseif i.k=='case'then a.EduLaw.legalCase=nil
elseif i.k=='roof'then f.roof[d]={e=f.epoch(d),t=w()+180}elseif _(i)then local ai=a.Street.get();ai.cop[d]=f.chiefEra(d);local bU=r.Cities()[d].country;ai.heat[bU]=A(0,(ai.heat[bU]or 0)-20)end
f.trail[#f.trail+1]={c=d,s=k,r=cI(d,i,k),w=12,h=_(i)and 1 or nil}f.msg=az..(i.k=='plot'and c(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or i.k=='permit'and c(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or i.k=='roof'and c(false,' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
or _(i)and c(false,' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ')..a.dollars(f.chiefFee(d))..'.'
or c(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))a.log(_(i)and c(false,'Police')or c(false,'Town Hall'),(_(i)and c(false,'You came to terms with the police chief: ')or c(false,'You came to terms with the mayor: '))..a.dollars(k)..'.')
return true
end)end
function f.ask(d,i)local e=a.person
if e.cash<5 then return false,c(false,'You need $5 for drinks.')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()e.cash=e.cash-5
a4(d,i or{},b6(d,i or{})and 1 or 0)
return true
end)end
function f.known(d)local g=f.know[d];if g and g[1]==f.epoch(d)then return g[2]==1 end end
function f.go(i)f.deal=i;f.msg=nil;a.screen='bribe'end
local function cC()local d,i,e=r.S(a.hero),f.deal,a.person
if not d or not i or x.mayorCid==d and not _(i)or i.k=='case'and not a.EduLaw.legalCase and not f.msg then a.screen=d and'place'or'map';return end
local p=r.Cities()[d]local a0=i.back or i.k=='plot'and'town'or i.k=='permit'and'permit'or'place'a.header(c(false,'A talk without witnesses'),r.title(p))local az,g=aG(d,i),cP(d,i)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=az,cid=d,craftId=_(i)and 24 or 16,slot=_(i)and 71 or 70},nil)
a.bold(136,78,(_(i)and c(false,'Police chief ')or c(false,'Mayor '))..az,334,20)a.text(136,108,g==nil and c(false,'Takes money or not: unknown')or g and c(false,'They say: takes. And is building a villa')or c(false,'They say: honest. A pity'),334,17)
a.text(136,134,c(false,'Order in the country: ')..f.lawWord(d),334,17)a.text(136,160,c(false,'In the town ')..p.d.safe..'/10 · '..c(false,'you have ')..a.dollars(e.cash),334,17)if f.msg then
local h=a.wrap(f.msg,216,444,27)
a.btn(8,A(380,h+24),464,68,c(false,'Go on'),function()f.msg,f.deal=nil,nil;a.screen=i.k=='permit'and not i.back and'business'or a0 end)a.bottom(function()f.msg,f.deal=nil,nil;a.screen=a0 end)return
end
if _(i)and f.paid(d)then
a.wrap(c(false,'"All quiet, the town is asleep. And you go along." Every week it costs ')..a.dollars(f.chiefFee(d))..'.',216,444,27)
a.btn(8,400,464,62,c(false,'Stop paying'),function()C.tx(function()a.Street.get().cop[d]=nil;return true end)end)a.bottom(a.go(a0));return
end
local bC=i.k=='plot'and c(false,'You need the whole plot, to be cleared: ')..S.nameOf(d,i.i)or i.k=='case'and c(false,'You need the case closed: ')..a.lower(a.EduLaw.legalCase.charge)
or i.k=='permit'and c(false,'You need a permit: ')..f.title(i.f,i.b)or i.k=='roof'and(f.roofed(d)and c(false,'Already covers you, days left: ')..f.roofed(d)..c(false,'. You may extend it')or c(false,'Let him not notice your illegal business for half a year'))
or c(false,'Let the police look the other way: fewer raids, less searching')local h=a.wrap(i.say or bC..'.',208,444,24,3)local m,D=a.Odds.guess(f.need(d,i),d*83+(_(i)and 1 or 2))
h=a.wrap(m and g~=false and c(false,'You would say such a person wants ')..a.dollars(m)..c(false,' to ')..a.dollars(D)..'.'or c(false,'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'),A(h+4,262),444,21,2)
local function M(at)return function()local X,J=at();if not X then a.err=J or c(false,'Not now.')end end end
h=A(h+6,312)if g==nil then a.btn(8,h,464,52,c(false,'Ask around first · 2 h, $5'),M(function()return f.ask(d,i)end))end
i.sum=T(i.sum or 50,5,A(5,e.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(i.sum),448,30,true)local aW=e.cash>=15000 and 100 or e.cash>=1500 and 10 or 5
for o=0,2 do local k=aW*({1,5,20})[o+1]a.btn(8+o*156,428,152,50,'+'..k,function()i.sum=i.sum+k end)
a.btn(8+o*156,482,152,50,'-'..k,function()i.sum=A(5,i.sum-k)end)end
a.btn(8,540,464,64,c(false,'Put into the envelope ')..a.dollars(i.sum),function()if(i.n or 0)>0 then M(function()return f.offer(d,i,i.sum)end)();return end
a.confirm(c(false,'Offer a bribe?'),a.dollars(i.sum)..c(false,'. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'),M(function()return f.offer(d,i,i.sum)end),c(false,'Offer'))
end)a.wrap(c(false,'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'),612,444,21,4)
a.bottom(a.go(a0))end
local cl={3,1,1,1,2}function f.key(d,B,D)return d..':'..B..':'..D end
function f.needs(B)return B==3 or B==4 or B==5 end
function f.title(B,D)return a.lower(c(Y.FORMATS[B][2],Y.FORMATS[B][3]))..', '..a.lower(Y.branchName(D))end
function f.granted(d,B,D)local q=f.perm[f.key(d,B,D)];return q and q.t>w()and q or nil end
function f.chance(d,B,D,z,bh)local p=r.Cities()[d]local b,k=p.class or 1,S.districts(p)local aM,bQ=z==1 and k>1,z==k and k>1 or k==1
local aO=p.d or{}local cZ=(aO.poor or 0)/A(1,aO.pop or 1)
local cO=(aO.seek or 0)/A(1,(aO.seek or 0)+(aO.work or 0))local V={}local function F(y,bx,bl)y=G(y);if y~=0 then V[#V+1]={y,bx,bl}end;return y end
local n=62
n=n+F(-cl[D]*(B==3 and 6 or 11)*(aM and 1.7 or bQ and 0.6 or 1)*(bh and 0.4 or 1),'дым и грохот','smoke and noise')
n=n+F(-(b-1)*(aM and 13 or bQ and 2 or 6),aM and'центр богатого города'or'город небедный',aM and'the centre of a rich town'or'the town is not poor')n=n+F(L(26,cZ*45),'городу нужны деньги','the town needs money')n=n+F(L(24,cO*170),'людям нужна работа','people need jobs')
local bw=a.Ward.info(d,z).wealth
if k>1 then n=n+F((5-bw)*2,bw>5 and'район богатый'or'район бедный',bw>5 and'a rich district'or'a poor district')end
if aM and b>=2 then n=n+F(-10,'жители центра напишут жалобу','the centre will complain')end
n=n+F(L(8,x.getFame(d)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then n=n+F(-12,'у вас судимость','you have a record')end
table.sort(V,function(q,h)return math.abs(q[1])>math.abs(h[1])end)return T(n,2,97),V
end
function f.fee(d)return 8+(r.Cities()[d].class or 1)*8 end
function f.filterCost(B)return G(Y.FORMATS[B][4]*0.22)end
function f.file(d,B,D,z,bh)local e,k=a.person,f.fee(d)if f.app then return false,c(false,'One paper is already being considered.')end
local g=f.key(d,B,D)if(f.deny[g..':'..z]or 0)>w()then return false,c(false,'Refused here. Again in ')..(f.deny[g..':'..z]-w())..c(false,' days, or another district.')end
if e.cash<k then return false,c(false,'You need ')..a.dollars(k)..'.'end
if not a.Week.spend(60)then return false,a.err end
return C.tx(function()e.cash=e.cash-k
f.app={c=d,f=B,b=D,d=z,k=bh and 1 or nil,t=w()+6+t(9)}a.log(c(false,'Papers'),c(false,'Application filed: ')..f.title(B,D)..'.')return true
end)end
function f.answer()local m=f.app
if not m then return end
f.app=nil
local g=f.key(m.c,m.f,m.b)local b,V=f.chance(m.c,m.f,m.b,m.d,m.k)local n
if t(100)<=b then f.perm[g]={t=w()+180,d=m.d,k=m.k};n=c(false,'Permit granted: ')..f.title(m.f,m.b)..c(false,'. Valid for half a year.')
else
f.deny[g..':'..m.d]=w()+60
local E;for N,q in ipairs(V)do if q[1]<0 then E=c(q[2],q[3]);break end end
n=c(false,'Refused: ')..f.title(m.f,m.b)..(E and c(false,'. Reason: ')..E or'')..'.'end
a.log(c(false,'Papers'),n)return n
end
function f.sign(d,B,D,z)
local b=f.chance(d,B,D,z)return C.tx(function()f.perm[f.key(d,B,D)]={t=w()+180,d=z}local k=4+W(A(0,70-b)/6)x.changeApproval(d,-k);j.susp=L(100,j.susp+12)a.err=c(false,'Signed. The town noticed: approval -')..k..'%.'
return true
end)end
function f.settle(B,q)local p=r.Cities()[B.cid]local z=T(q and q.d or 1,1,S.districts(p))local cX=S.plan(B.cid)local n=av(B.cid*7+B.id,973,36)for N,bC in ipairs({'free','field','wood','ruin','house'})do
for o=0,35 do
local K=(z-1)*36+(n+o-1)%36+1
if cX[K].t==bC then S.own[B.cid]=S.own[B.cid]or{};S.own[B.cid][K]={k='firm',f=B.id};S.touch();return K end
end
end
end
function f.open(d,B,D)local q=f.granted(d,B,D)if not q then return false,c(false,'A town permit is needed.')end
local bn=q.k and f.filterCost(B)or 0
if a.person.cash<Y.FORMATS[B][4]+Y.start(B)+bn then return false,c(false,'You need ')..a.dollars(Y.FORMATS[B][4]+Y.start(B)+bn)..'.'end
local X,s=Y.openNew(d,B,Y.start(B),nil,false,D)if not X then return false,s end
a.person.cash=a.person.cash-bn
f.perm[f.key(d,B,D)]=nil
f.settle(Y.firms[#Y.firms],q)return true
end
local function cE()local d,i=r.S(a.hero),f.pick
local p=d and r.Cities()[d]if not p or p.ghost or not i then a.screen='business';return end
local k=S.districts(p)i.d=T(i.d or k,1,k)local ar=Y.chosenBranch or 1
a.header(c(false,'A permit for production'),f.title(i.f,ar))local m=f.app
if m then
a.wrap(c(false,'The committee is considering: ')..f.title(m.f,m.b)..', '..r.title(r.Cities()[m.c])..c(false,'. The answer in days: ')..A(1,m.t-w())..'.',90,444,28)
if m.c==d and x.mayorCid~=d then a.btn(8,230,464,62,c(false,'Talk to the mayor'),function()f.go({k='permit',f=m.f,b=m.b,d=m.d})end)end
a.btn(8,304,464,62,c(false,'Withdraw the application'),function()C.tx(function()f.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local q=f.granted(d,i.f,ar)if q then
a.wrap(c(false,'The permit is here: ')..a.Ward.name(d,q.d or 1)..c(false,', days left ')..q.t-w()..c(false,'. The business will open in this district, the plot is set aside.')..(q.k and c(false,' The paper demands filters: another ')..a.dollars(f.filterCost(i.f))..'.'or''),90,444,27)
local bR=Y.FORMATS[i.f][4]+Y.start(i.f)+(q.k and f.filterCost(i.f)or 0)a.btn(8,260,464,70,c(false,'Open · ')..a.dollars(Y.FORMATS[i.f][4]+Y.start(i.f)+(q.k and f.filterCost(i.f)or 0)),function()if a.person.cash<bR then Y.credit(bR,a.upper(f.title(i.f,ar)),function()return f.open(d,i.f,ar)end);return end
local X,J=f.open(d,i.f,ar)if X then a.screen='business';a.filter=1;a.navFilter=true else a.err=J end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,c(false,'Where to put it'),448,20)local F=W(464/k)for g=1,k do
a.btn(8+(g-1)*F,102,F-4,54,k==1 and c(false,'By the village')or a.Ward.name(d,g),function()i.d=g end)
if g==i.d then a.ink(14+(g-1)*F,148,F-16,5)end
end
a.btn(8,166,464,54,(i.k and'● 'or'○ ')..c(false,'Fit filters · ')..a.dollars(f.filterCost(i.f)),function()i.k=not i.k end)local b,V=f.chance(d,i.f,ar,i.d,i.k)a.bar(236,c(false,'Chance'),b,100)
local h=280
for g=1,L(5,#V)do a.bold(16,h,(V[g][1]>0 and'+'or'')..V[g][1],60,19);a.text(80,h,c(V[g][2],V[g][3]),384,19);h=h+28 end
h=432
local function M(at)return function()local X,J=at();if not X then a.err=J or c(false,'Not now.')end end end
a.btn(8,h,464,62,c(false,'File the application · 1 h, ')..a.dollars(f.fee(d)),M(function()return f.file(d,i.f,ar,i.d,i.k)end))if x.mayorCid==d then
a.btn(8,h+72,464,62,c(false,'Sign it yourself'),function()
a.confirm(c(false,'Sign it yourself?'),c(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()f.sign(d,i.f,ar,i.d)end,c(false,'Sign'))
end)else a.btn(8,h+72,464,62,c(false,'Talk to the mayor'),function()f.go({k='permit',f=i.f,b=ar,d=i.d})end)end
a.wrap(c(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),h+148,444,23,4)
a.bottom(a.go('business'))end
function f.clerk()local o=a.Jobs and a.Jobs.current;return o and o.craftId==16 and o or nil end
function f.office()return x.mayorCid>0 and'mayor'or f.clerk()and'clerk'or nil end
function f.dirty()return f.st=='take'end
local function bJ(y)if x.mayorCid>0 then j.susp=T(j.susp+y,0,100)else f.dirt=T(f.dirt+y,0,100)end end
H.ext.dirt=function(N,y)bJ(y);return y>0 and c(false,'People may find out.')or nil end
H.ext.honor=function(N,y)f.honor=f.honor+y end
H.ext.pay=function(N,y)local o=f.clerk();if o then o.weeklyPay=G(o.weeklyPay*(1+y/100));return c(false,'Pay +')..y..'%.'end end
H.add({g_permit={t={false,'A queue in the corridor'},x={false,'A sawmill owner has waited three weeks for a paper. Today he brought a cake. The cake is heavy and rustles.'},
o={{{false,'Take the cake'},{cash=45,dirt=14,honor=-3},{false,'The paper was found at once. There was no cream in the cake at all.'}},{{false,'Give him the paper, no cake'},{fame=3,honor=2,energy=-5},{false,'He was so confused that he ate the cake himself, on the stairs.'}},
{{false,'Let him wait like everybody'},{honor=1,stress=2},{false,'The paper came out in a week. By then the cake had gone to another department.'}}}},g_land={t={false,'The red folder'},x={false,'A developer asks you to call a garden waste ground. One dot on the map will do. There are $90 in the folder.'},
o={{{false,'Put the dot'},{cash=90,dirt=24,fame=-3,honor=-4},{false,'In spring the benches were taken away. The old man with the newspaper now stands.'}},{{false,'Put it before a public meeting'},{fame=6,honor=3,stress=6},{false,'Everybody came, even the pigeons. The garden stayed a garden.'}}}},
g_nephew={t={false,'The nephew'},x={false,'Your superior asks you to hire his nephew. The nephew can whistle and hides nothing else.'},o={{{false,'Hire him'},{dirt=6,pay=4,stress=3},{false,'He whistles in the archive. The acoustics are splendid, he says.'}},
{{false,'Hold a fair exam'},{honor=2,fame=2,stress=5},{false,'A girl from Riverside won. The nephew whistled after her, but with respect.'}}}},g_folder={t={false,'Somebody else\'s desk'},x={false,'Looking for paper clips you found a list in your colleague\'s desk: names, sums, dates. Yours is there too, marked "does not take yet".'},
o={{{false,'Take it to the prosecutor'},function(e,m)f.honor=f.honor+4;local b=m.c or r.S(a.hero);if b and x.mayorCid~=b and f.takes(b)and t(2)==1 then f.ousted(b);return c(false,'They pulled a thread and out came the mayor. The town has a new one. ')..H.fx(e,{fame=10,stress=10},m)end;return H.fx(e,{fame=6,stress=10},m)end,{false,'Your colleague now sits in another room. It has bars.'}},
{{false,'Ask for a share'},{cash=70,dirt=20,honor=-4},{false,'The mark against your name was corrected. Lovely handwriting.'}},{{false,'Put it back'},{stress=7},{false,'You never found the paper clips.'}}}},
g_black={t={false,'A letter without a signature'},x={false,'"We know all about your money. $80 in the hollow tree by the pond, or others will know too." The typewriter has no letter Y.'},
o={{{false,'Put the money in the tree'},{cash=-80,stress=6},{false,'The next day there was a receipt in the hollow. Decent people.'}},{{false,'Do not pay'},{dirt=15,stress=10},{false,'The letter went higher. They are still reading it.'}},
{{false,'Confess and return some of it'},function(e,m)if e.cash<120 then a.err=c(false,'You need $120.');return false end;bJ(-60);f.honor=0;return H.fx(e,{cash=-120,fame=-6,stress=-8},m)end,{false,'You were scolded before everybody and forgiven. Sleep came easier.'}}}},
g_pie={t={false,'A pie on the windowsill'},x={false,'Somebody left a pie with a note: "You are the first who did not take." The whole street signed it.'},
o={{{false,'Share it with the office'},{mood=12,stress=-8,fame=4},{false,'Cabbage pie. The office fell silent for the first time in a year.'}},{{false,'Return it: gifts are forbidden'},{honor=3,fame=2,mood=-4},{false,'The street was offended, then respected you even more.'}}}},
})local aL={'g_permit','g_land','g_nephew','g_folder'}function f.ousted(d)f.fell[d]=f.epoch(d)+1
a.log(c(false,'Scandal'),c(false,'The mayor was dismissed for bribery: ')..r.title(r.Cities()[d])..c(false,'. The new mayor: ')..ao.mayor(r.Cities()[d])..'.')
end
local bH={{'honest',{false,'Honestly'},{false,'No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'}},
{'mid',{false,'As it goes'},{false,'You do not ask, but decide every time anew.'}},{'take',{false,'I take'},{false,'Money comes in every week, but so does the risk of audit, trial and dismissal. A mayor may even seize a private building.'}},
}function f.income(d)local b,o=r.Cities()[d].class or 1,f.clerk();return x.mayorCid==d and 20+b*15 or 4+b*3+(o and o.tier or 1)*4 end
local function cF()local v=f.office()if not v then a.screen='deals';return end
local d=v=='mayor'and x.mayorCid or f.clerk().cid
a.header(c(false,'How you serve'),v=='mayor'and c(false,'you are the mayor')or f.clerk().posTitle)local h=78
for N,n in ipairs(bH)do
a.card(8,h,464,124,function()C.tx(function()f.st=n[1];return true end)end)if f.st==n[1]then a.box(11,h+3,458,118)end
a.bold(20,h+10,(f.st==n[1]and'● 'or'○ ')..I(n[2])..(n[1]=='take'and' · +'..a.dollars(f.income(d))..c(false,'/wk')or''),430,21)a.wrap(I(n[3]),h+42,432,23,3)h=h+134
end
local z=v=='mayor'and j.susp or f.dirt
a.bar(h+6,c(false,'Traces'),z,100)a.wrap((f.st=='honest'and v=='clerk'and c(false,'Weeks to the rise: ')..A(1,12-f.honor)..'. 'or'')
..c(false,'Order in the country: ')..f.lawWord(d)..c(false,'. The stricter it is, the sooner traces are found.'),h+46,444,24,3)a.bottom(a.go('deals'))end
local function aX(e,O)local function ae(n)if O and not O.stopReason then O.stopReason=n end end
for g=#f.trail,1,-1 do
local D=f.trail[g]D.w=D.w-1
if t(1000)<=D.r*10/12 then
table.remove(f.trail,g)if D.h then f.sack[D.c]=(f.sack[D.c]or 0)+1;a.Street.get().cop[D.c]=nil;a.log(c(false,'Scandal'),c(false,'The police chief was dismissed for bribery: ')..r.title(r.Cities()[D.c])..'.')
elseif x.mayorCid~=D.c then f.ousted(D.c)end
a.EduLaw.openCase(D.c,c(false,'Bribery'),D.s,20,7)ae(D.h and c(false,'The bribe came to light: the police chief is out and you face a trial.')or c(false,'The bribe came to light: the mayor is out and you face a trial.'))
elseif D.w<=0 then table.remove(f.trail,g)end
end
local bi=a.Street.get().cop
for b,s in pairs(bi)do
local bY=f.chiefEra(b)if s==true then bi[b]=bY elseif s~=bY then bi[b]=nil;a.log(c(false,'Police'),r.title(r.Cities()[b])..c(false,': a new police chief, ')..f.chief(b)..c(false,', who knows nothing of the old envelopes.'))end
end
for b,E in pairs(f.roof)do if E.t<=w()or E.e~=f.epoch(b)then f.roof[b]=nil end end
for g,q in pairs(f.perm)do if q.t<=w()then f.perm[g]=nil end end
for g,z in pairs(f.deny)do if z<=w()then f.deny[g]=nil end end
local v=f.office()if not v then f.dirt=A(0,f.dirt-1);f.honor=0;return end
local d=v=='mayor'and x.mayorCid or f.clerk().cid
local c4=0.5+f.law(d)/10
if f.st=='take'then
local k=f.income(d)e.cash=e.cash+k;if O then O.earned=(O.earned or 0)+k end
f.honor=0
if v=='mayor'then j.susp,j.took=L(100,j.susp+3),j.took+k else f.dirt=L(100,f.dirt+3)end
elseif f.st=='honest'then
f.honor=f.honor+1
if v=='mayor'then j.susp=A(0,j.susp-1);if f.honor%2==0 then x.changeApproval(d,1)end
else
f.dirt=A(0,f.dirt-2)if f.honor>=12 then
f.honor=0;local o=f.clerk();o.weeklyPay=G(o.weeklyPay*1.06);x.addFame(d,4)
a.log(c(false,'Service'),c(false,'A rise for honest service: ')..a.dollars(o.weeklyPay)..c(false,' a week.'))end
end
else f.dirt=A(0,f.dirt-1)end
if v=='clerk'and f.dirt>8 and t(1000)<=f.dirt*2.2*c4 then
a.EduLaw.openCase(d,c(false,'Corruption'),60+f.dirt*2,30,7)a.Jobs.quit();f.dirt=0
ae(c(false,'An inspection found traces of bribes: you are dismissed and face a trial.'))return
end
if w()>=f.next and r.S(a.hero)==d then
local z=v=='mayor'and j.susp or f.dirt
local g=z>=22 and t(2)==1 and'g_black'or f.st=='honest'and t(4)==1 and'g_pie'or aL[t(#aL)]if g~=f.last and H.push(g,{c=d})then f.last=g;f.next=w()+18+t(16)end
end
end
local function aN(e,O)if f.app and w()>=f.app.t then local n=f.answer();if O and n and not O.stopReason then O.stopReason=n end end
end
local bG={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}C.reg('power',{reset=function()aF();f.last=nil end,week_end=aX,day_step=aN,extra=function()local q={};for N,g in ipairs(bG)do q[g]=f[g]end;return q end,
setExtra=function(q)aF();for N,g in ipairs(bG)do if q[g]~=nil then f[g]=q[g]end end end,deal_cards=function(ac)if f.app then ac[#ac+1]={c(false,'Permit: an answer in days: ')..A(1,f.app.t-w()),function()f.pick={f=f.app.f,d=f.app.d};a.screen='permit'end}end
local v=f.office()if v then local n;for N,s in ipairs(bH)do if s[1]==f.st then n=I(s[2])end end;ac[#ac+1]={c(false,'Service: ')..a.lower(n),a.go('stance')}end
local aS=a.EduLaw.legalCase
if aS and r.S(a.hero)==aS.cid and x.mayorCid~=aS.cid then ac[#ac+1]={c(false,'Hush up the case through the mayor'),function()f.go({k='case'})end}end
end,screens={bribe=cC,permit=cE,stance=cF},})
end
do
local a=C.V
local W,L,A,G,T=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local c=a.L
local r,Z,H,aI=a.World,a.Hero,a.Scene,a.EduLaw
local function I(y)return c(y[1],y[2])end
local function w()return a.elapsed or 0 end
local t=H.dice
local ad=12345
local function an(ah)ad=ad%44488*48271-ad//44488*3399;if ad<=0 then ad=ad+2147483647 end;ad=ad-(a.hr or 1)%100003;if ad<=0 then ad=ad+2147483646 end;return ad/2147483647*100<ah end
local u={next=40,seen={},msg=nil}
a.Body=u
u.lot=an
function u.die(bg,a8)local e=a.person
if not e or not e.alive then return end
e.alive,e.health,e.deathCause,e.deathNote=false,0,bg,a8
aI.checkDeathBio()end
local am={heart={{false,'A weak heart'},{false,'short breath, a heavy chest'},1.2,25,nil,{false,'drops and rest'}},
tb={{false,'Tuberculosis'},{false,'a cough, fever in the evenings'},2,40,nil,{false,'treatment of the lungs'}},ulcer={{false,'A stomach ulcer'},{false,'pain on an empty stomach'},1.6,45,true,{false,'an operation'}},
tumor={{false,'A tumour'},{false,'losing weight for no reason'},4,80,true,{false,'an operation'}},sugar={{false,'Diabetes'},{false,'thirst and weakness'},2.6,22,nil,{false,'injections and a diet'}},
back={{false,'A bad back'},{false,'hard to straighten up in the morning'},0,15,nil,{false,'massage and mud baths'}},}u.AIL=am
local cj={'heart','tb','ulcer','tumor','sugar','back'}local cn={{false,'early'},{false,'middle'},{false,'severe'}}
function u.yearly(e,g)local m,p=Z.age(e),r.city(a.hero)local z=p and p.d or{}local ai,o=e.stress or 0,a.Jobs and a.Jobs.current
if g=='heart'then return(m<40 and 0.1 or m<55 and 0.9 or m<70 and 2.8 or 5)*(1+ai/60)elseif g=='tb'then return(a.year<1950 and 1.1 or 0.25)*((z.clean or 5)<=4 and 1.6 or 1)*(e.housing=='none'and 3 or 1)*(Z.trait(e,'lungs')and 2 or 1)*((e.satiety or 60)<35 and 1.6 or 1)
elseif g=='ulcer'then return 0.9*(ai>50 and 2.5 or 1)*((e.satiety or 60)<40 and 2 or 1)elseif g=='tumor'then return(m<40 and 0.1 or m<60 and 0.9 or 2.6)*((z.clean or 5)<=3 and 1.5 or 1)elseif g=='sugar'then return m<40 and 0.12 or 1.1
else return(m>=50 and 3 or 0.4)+(o and o.load==3 and 2.5 or 0)end
end
function u.odds(g,n)local h=a.year
if g=='heart'then return 0,h<1950 and 65 or h<1980 and 80 or 93,0
elseif g=='tb'then if h<1946 then return 34-n*6,45,0 end;return 96-n*4,4,0
elseif g=='ulcer'then return h<1945 and 80 or 93,10,h<1930 and 6 or h<1945 and 3 or 1
elseif g=='tumor'then return T(G(50+(h-1930)*0.5-n*14),8,85),12,(h<1945 and 6 or 2)+n
elseif g=='sugar'then return 0,h<1923 and 35 or 95,0
else return 10,80,0 end
end
function u.find(e,g)for K,s in ipairs(e.ail or{})do if s.k==g then return s,K end end end
local function aB(s)return(s.h or 0)>w()end
function u.catch(e,g)e.ail=e.ail or{};if not u.find(e,g)then e.ail[#e.ail+1]={k=g,s=1};a.dirty=true end end
function u.treat(g)local e,d=a.person,r.S(a.hero)local s,K=u.find(e,g)if not s or not d then return false end
if aB(s)then return false,c(false,'The treatment still holds.')end
local ai,ay=aI.localClinicState(d)if ai~='open'then return false,ay end
local k=u.price(g,s.s)if e.cash<k then return false,c(false,'You need ')..a.dollars(k)..'.'end
if not a.Week.spend(240)then return false,a.err end
return C.tx(function()e.cash=e.cash-k
local bN,cM,cA=u.odds(g,s.s)local E=t(100)if E<=cA then u.die(g,c(false,'The operation took three hours. The surgeon did all he could.'));return true end
if am[g][5]then e.energy=A(5,e.energy-40)end
local i=t(100)if i<=bN then table.remove(e.ail,K);u.msg=I(am[g][1])..c(false,': cured.')elseif i<=bN+cM then s.h=w()+182;s.s=A(1,s.s-1);u.msg=I(am[g][1])..c(false,': it has gone quiet. Repeat the treatment in half a year.')
else s.f=w();u.msg=I(am[g][1])..c(false,': it did not help. You may try again.')end
a.log(c(false,'Hospital'),u.msg)return true
end)end
function u.price(g,n)return G(am[g][4]*(0.7+n*0.3))end
function u.exam()
local e,d=a.person,r.S(a.hero)if not d then return false,c(false,'Doctors are found in towns.')end
local ai,ay=aI.localClinicState(d)if ai~='open'then return false,ay end
if e.cash<8 then return false,c(false,'The check-up costs $8.')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()e.cash=e.cash-8;e.exam=w()local k=0
for N,s in ipairs(e.ail or{})do if not s.v then k=k+1;s.v=1 end end
u.msg=k>0 and c(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or c(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
local aJ={leg={{false,'A broken leg'},7,2},arm={{false,'A broken arm'},6,2},head={{false,'Concussion'},2,2},burn={{false,'A burn'},3,1},cut={{false,'A deep wound'},3,1},ribs={{false,'Broken ribs'},4,1},
}function u.hurt(e,g,V)local z=aJ[g]if e.inj and e.inj.w>=z[2]then return end
e.inj={k=g,w=z[2]}e.health=A(8,e.health-8*z[3]);e.energy=A(5,e.energy-20)a.log(c(false,'Injury'),I(z[1])..'. '..(V or''))return I(z[1])..'. '..(V or'')end
function u.heal()
local e,d=a.person,r.S(a.hero)local i=e.inj
if not i or i.c then return false,c(false,'The injury is being treated.')end
if not d then return false,c(false,'Doctors are found in towns.')end
local ai,ay=aI.localClinicState(d)
if ai~='open'then return false,ay end
if e.cash<12 then return false,c(false,'You need $12.')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()e.cash=e.cash-12;i.c=1;i.w=A(1,math.ceil(i.w*0.6));u.msg=c(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
local function cr(e,O)local ae
local a6=O and O.loadToday
local b8=(e.energy or 50)<30 and 1.6 or 1
local o=a.Jobs and a.Jobs.current
if a6 and a6>=2 and o and an((a6==3 and 0.1 or 0.035)*b8*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if t(100)<=4 then return u.die('work',c(false,'The machine was not stopped in time. The shift was sent home.'))end
ae=u.hurt(e,({'arm','cut','burn','leg','ribs'})[t(5)],c(false,'It happened at work. The shop collected ')..a.dollars(o.weeklyPay)..'.')
e.cash=e.cash+o.weeklyPay
if a.Maim and t(100)<=(a6==3 and 7 or 4)then ae=a.Maim.give(e,e.inj and e.inj.k=='burn'and'eye'or e.inj and e.inj.k=='leg'and'leg'or'arm',c(false,'The machine was stopped a second too late.'))or ae end
end
local J,p=a.current(),r.city(a.hero)if(J==12 or J<=2)and a.heat(a.hero)<=2 and an(0.03*b8*(Z.age(e)>60 and 2.5 or 1))then
ae=u.hurt(e,t(2)==1 and'leg'or'arm',c(false,'Ice, a porch, three steps.'))end
if not a.Street and p and not p.ghost and p.d and p.d.safe<=4 and an(0.02*(5-p.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if t(100)<=3 then return u.die('crime',c(false,'A dark lane, two strangers. The witnesses saw nothing.'))end
local k=L(e.cash,10+W(e.cash*0.15));if k>120 then k=120 end
e.cash=e.cash-k
ae=u.hurt(e,t(2)==1 and'ribs'or'head',c(false,'You were beaten and robbed of ')..a.dollars(k)..'.')
end
if an(0.0006)then
local n=({{false,'Lightning struck a tree. You were under it.'},{false,'A piece of ice fell off a roof. March.'},{false,'An iron, a gown, a wire. The neighbours checked theirs afterwards.'},{false,'The stove was shut too early, the fumes came in your sleep.'}})[t(4)]
return u.die('luck',I(n))end
return ae
end
function u.road(cN)local e=a.person
if not e or not e.alive or a.noEvents then return end
if an(cN*0.012*(a.year<1960 and 1.3 or 1))then
if t(100)<=14 then u.die('crash',c(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
a.err=u.hurt(e,({'ribs','head','leg','arm'})[t(4)],c(false,'An accident on the way.'))if a.Maim and t(100)<=7 then a.err=a.Maim.give(e,({'leg','lame','eye','arm'})[t(4)],c(false,'An accident on the way.'))or a.err end
end
end
function u.ageRisk(e)local m=Z.age(e)return m<50 and 0 or L(60,1.5*1.1^(m-55)*(1.7-(e.health or 80)/130))end
function u.risk(e)local V,n={},0
local function F(k,bx,bl)if k>=0.1 then n=n+k;V[#V+1]={k,c(bx,bl)}end end
F(u.ageRisk(e),'возраст','age')
for N,s in ipairs(e.ail or{})do
if s.v or s.s>=2 then local z=am[s.k];if z[3]>0 and not aB(s)then F(s.s==3 and L(90,z[3]*40)or s.s==2 and z[3]*9 or z[3]*2.5,a.lower(I(z[1])),a.lower(I(z[1])))end end
end
local o,p=a.Jobs and a.Jobs.current,r.city(a.hero)if o and(o.load or 1)>=2 then F((o.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(e.health or 80)<40 then F((40-e.health)*0.8,'слабое здоровье','poor health')end
if(e.illness or 0)>=2 then F(e.illness*12,'тяжёлая болезнь','a serious illness')end
if(e.satiety or 60)<20 then F(15,'голод','hunger')end
if e.housing=='none'and not e.tent then F(4,'ночёвки на улице','nights in the open')end
if p and p.d and p.d.safe and p.d.safe<=4 then F((5-p.d.safe)*0.22,'опасный город','a dangerous town')end
F(0.6,'случай','chance')table.sort(V,function(q,h)return q[1]>h[1]end)return L(99,n),V
end
local function aN(e,O)if not e.alive then return end
if e.inj then e.energy=A(0,e.energy-5*aJ[e.inj.k][3])end
for N,s in ipairs(e.ail or{})do if s.s>=2 and not aB(s)then e.energy=A(0,e.energy-(s.s==3 and 10 or 4))end end
if a.noEvents then return end
local n=cr(e,O)if n and O and not O.stopReason then O.stopReason=n end
end
local ce={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function aX(e,O)if not e.alive then return end
local function ae(n)a.log(c(false,'Health'),n);if O and not O.stopReason then O.stopReason=n end end
local i=e.inj
if i then
if not i.c and(i.k=='cut'or i.k=='burn')and an(a.year<1943 and 14 or 6)and(e.illness or 0)<2 then e.illness=2;ae(c(false,'The wound is infected. You need a doctor.'))
elseif a.Maim and not i.c and i.k=='cut'and(e.illness or 0)>=2 and an(a.year<1943 and 16 or 5)then ae(a.Maim.give(e,t(2)==1 and'arm'or'leg',c(false,'The wound was neglected. The surgeon chose life.'))or'')end
i.w=i.w-1
if i.w<=0 then
e.inj=nil
if not i.c and(i.k=='leg'or i.k=='arm')and t(100)<=30 then
local k=i.k=='leg'and 2 or 3;e.stats[k]=A(1,e.stats[k]-1)ae(I(aJ[i.k][1])..c(false,': it healed badly. ')..Z.statNames()[k]..' -1.')else ae(I(aJ[i.k][1])..c(false,': healed.'))end
end
end
if an(u.ageRisk(e)/52)then
return u.die(Z.age(e)>=65 and'age'or'heart',Z.age(e)>=65 and c(false,'In your sleep, in your own bed. A cup of tea was left unfinished.')or c(false,'The heart stopped in the middle of an ordinary day.'))
end
if a.noEvents then return end
for N,g in ipairs(cj)do if not u.find(e,g)and an(u.yearly(e,g)/52)then u.catch(e,g)end end
for N,s in ipairs(e.ail or{})do
local z=am[s.k]if aB(s)then
elseif s.s==3 then
e.health=A(5,e.health-1)if z[3]>0 and an(z[3])then return u.die(s.k,c(false,'The illness outlived you, but not by much.'))end
elseif an(s.k=='tumor'and 4 or 1.3)then
s.s=s.s+1;s.v=1
ae(I(z[1])..': '..I(z[2])..'. '..(s.s==3 and c(false,'This is now dangerous.')or c(false,'You should see a doctor.')))end
end
if w()>=u.next and r.S(a.hero)then
local Q=u.find(e,'heart')local aQ={}for N,g in ipairs(ce)do if g=='b_side'and not u.seen[g]and t(4)==1 or g~='b_side'and(not u.seen[g]or w()-u.seen[g]>900)then aQ[#aQ+1]=g end end
local g=Q and Q.s>=2 and not aB(Q)and t(3)==1 and'b_heart'or aQ[1]and aQ[t(#aQ)]
if g=='b_heart'and not Q and(Z.age(e)<48 or t(3)>1)then g=nil end
if not g then u.next=w()+60 elseif H.push(g,{c=r.S(a.hero)})then u.seen[g]=w();u.next=w()+80+t(110)end
end
end
local function a2(m)local ai=m.c and aI.localClinicState(m.c);return ai=='open'end
local function as(bv,bg,a8,aa,b7)return function(e,m)local k=type(bv)=='function'and bv(e,m)or bv
if t(100)<=k then u.die(bg,I(a8));return I(a8)end
return H.fx(e,type(aa)=='function'and aa(e,m)or aa,m)..(b7 and' '..I(b7)or'')end
end
local function da(g)return function(e)return u.hurt(e,g)or''end end
H.ext.hurt=function(e,y)return u.hurt(e,y)end
H.add({b_side={t={false,'A stitch in the side'},x={false,'You woke at night: low on the right it feels like a nail. By morning the nail is bigger.'},
o={{{false,'To hospital at once · $30'},function(e,m)if e.cash<30 and a2(m)then e.cash=0 elseif e.cash>=30 then e.cash=e.cash-30 end
local k=a2(m)and(a.year<1945 and 3 or 1)or 12
if t(100)<=k then u.die('side',c(false,'The operation was an hour too late.'));return''end
e.energy=20;return H.fx(e,{health=-6,stress=6},m)..(a2(m)and c(false,' Appendicitis. The surgeon showed it in a jar and offered it to you.')or c(false,' With no hospital near, a medic cut on a kitchen table. You were lucky.'))end},
{{false,'A hot-water bottle and patience'},as(30,'side',{false,'A hot-water bottle is no cure for appendicitis. Everybody who tried it knows, except those who tried.'},{health=-20,stress=8},{false,'It let go. Doctors later called it a miracle and asked you not to repeat it.'})}}},
b_heart={t={false,'A weight on the chest'},x={false,'On the stairs there is suddenly no air. Your left arm is not yours, the rail is sinking.'},o={{{false,'Sit down and call for help · $20'},function(e,m)e.cash=A(0,e.cash-20);if t(100)<=(a2(m)and(a.year<1960 and 8 or 4)or 18)then u.die('heart',c(false,'Help was running up the stairs. One floor short.'));return''end;u.catch(e,'heart');local s=u.find(e,'heart');s.v=1;return H.fx(e,{health=-18,stress=5},m)..c(false,' They brought you round. The heart now needs care and treatment.')end},
{{false,'Walk on to your room'},as(28,'heart',{false,'They found the key in the lock, already turned.'},function(e)u.catch(e,'heart');u.find(e,'heart').v=1;return{health=-25}end,{false,'You got there and lay down. In the morning everything was grey, but it was there.'})}}},
b_gas={t={false,'A strange smell'},x={false,'The kitchen smells of gas, or of the neighbour\'s soup. It is dark, the matches are at hand.'},o={{{false,'Strike a match'},as(14,'fire',{false,'It was not the soup.'},{hurt='burn',stress=8},{false,'It was not quite soup. No eyebrows for now.'})},
{{false,'Open the window and leave'},{stress=3,fame=2},{false,'It was soup. The neighbour took offence, but better so.'}}}},b_river={t={false,'A cry from the river'},x={false,'A boy has fallen through the jetty. People stand about and advise. The water is cold.'},
o={{{false,'Jump in'},as(function(e)return A(2,12-e.stats[2]-W(e.energy/20))end,'river',{false,'You pushed the boy onto the jetty but did not get out. Later his son was given your name.'},{fame=15,mood=14,energy=-25,health=-5},{false,'For a week the boy\'s mother brought you pies.'})},
{{false,'Throw a rope'},{fame=5,mood=5,energy=-8},{false,'The rope reached him at the third throw. It was enough.'}},{{false,'Call for grown-ups'},{fame=-3,mood=-8},{false,'You are the grown-up. A fisherman pulled him out.'}}}},
b_mush={t={false,'White and firm'},x={false,'A neighbour brought a basket of mushrooms. One is suspiciously pretty. "I have eaten these all my life," says the neighbour, aged twenty.'},
o={{{false,'Fry them all'},as(7,'food',{false,'The neighbour was saved: the pretty one was not his.'},function(e)if t(3)==1 then e.illness=A(e.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{false,'With potatoes it was splendid. Nearly all of it.'})},
{{false,'Throw the pretty one away'},{satiety=22,mood=5},{false,'The neighbour respectfully tapped his temple.'}}}},b_dog={t={false,'A strange dog'},x={false,'A dog with foam on its muzzle bit your leg and went about its business. The wound is small.'},
o={{{false,'The injections · $15'},function(e,m)if e.cash<15 then a.err=c(false,'You need $15.');return false end;return H.fx(e,{cash=-15,energy=-10,stress=5},m)end,{false,'Forty injections. Now you spot that dog from afar and cross the road first.'}},
{{false,'Wash it and forget'},as(9,'rabies',{false,'A month later a glass of water frightened you. It was too late.'},{hurt='cut'},{false,'The dog had simply been eating soap. It happens.'})}}},
b_roof={t={false,'The roof leaks'},x={false,'It drips right on the pillow. There is a ladder, the rain goes on, the roofer comes on Thursday.'},o={{{false,'Climb up yourself'},as(function(e)return A(1,5-W(e.stats[3]/2))end,'fall',{false,'You fixed the roof. The way down was shorter than the way up.'},function(e)return t(12)>e.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{false,'Put a basin under it'},{mood=-3},{false,'By morning the basin had played two symphonies.'}}}},b_bone={t={false,'A fish bone'},x={false,'Lunch, pike, and suddenly no breath and no words. The others go on arguing about the weather.'},
o={{{false,'Bang on the table'},as(1,'bone',{false,'They argued about the weather for another minute. Then they noticed.'},{health=-5,stress=6},{false,'The cook hugged you from behind so hard that the bone flew into the jug.'})},
{{false,'Swallow some bread'},as(5,'bone',{false,'The bread helped neither the bone nor you.'},{health=-9,satiety=5},{false,'It went down. You have had no respect for pike since.'})}}},
})local function bk()local e=a.person
local E,V=u.risk(e)a.header(c(false,'Health'),a.years(Z.age(e))..c(false,' · the most health ')..Z.healthCap(e))a.bar(76,c(false,'Health'),e.health,100)a.bold(16,108,c(false,'Risk to die within a year: ')..(E<1 and'<1'or tostring(G(E)))..'%',448,22)
local n=''for g=1,L(4,#V)do n=n..(g>1 and', 'or'')..V[g][2]..' '..(V[g][1]<1 and'<1'or tostring(G(V[g][1])))end
local h=a.wrap(c(false,'It is made of: ')..n..'.',138,444,22,2)+6
a.line(14,h,466,h);h=h+8
local function M(at)return function()local X,J=at();if not X then a.err=J or c(false,'Not now.')else a.err=u.msg end;u.msg=nil end end
if(e.illness or 0)>0 then
a.card(8,h,464,58,a.go('clinic'));a.bold(18,h+6,Z.illName(e.illness),420,19);a.text(18,h+32,c(false,'a chill or fever: a doctor or medicine'),420,16);a.bold(446,h+12,'›',22,26);h=h+64
end
if e.inj then
a.card(8,h,464,58);a.bold(18,h+6,I(aJ[e.inj.k][1]),300,19);a.text(18,h+32,c(false,'heals in weeks: ')..e.inj.w..(e.inj.c and c(false,' · treated')or''),310,16)if not e.inj.c then a.btn(344,h+6,122,46,c(false,'Treat · $12'),M(u.heal))end
h=h+64
end
if a.Maim and r.S(a.hero)then local aD=a.Maim.rows(e,h);if u.msg then a.err=u.msg;u.msg=nil end;h=aD end
local aG=0
for N,s in ipairs(e.ail or{})do
if(s.v or s.s>=2)and h<540 then
aG=aG+1
a.card(8,h,464,58);a.bold(18,h+6,I(am[s.k][1])..' · '..I(cn[s.s]),320,18)
a.text(18,h+32,aB(s)and c(false,'quiet, days left: ')..s.h-w()or I(am[s.k][2]),320,16)if not aB(s)then
a.btn(344,h+6,122,46,c(false,'Treat'),function()local b,Q,z=u.odds(s.k,s.s)a.confirm(I(am[s.k][1]),a.upper(I(am[s.k][6]))..', '..a.dollars(u.price(s.k,s.s))..c(false,'. Cures it: ')..b..c(false,'%, quiet for half a year: ')..L(100-b,Q)..'%'..(z>0 and c(false,'. Risk to die on the table: ')..z..'%'or'')..'.',M(function()return u.treat(s.k)end),c(false,'Treat it'))
end)end
h=h+64
end
end
if aG==0 and not e.inj and(e.illness or 0)==0 then h=a.wrap(c(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),h+6,444,24)+8 end
a.btn(8,610,228,62,c(false,'Check-up · 2 h, $8'),M(u.exam))a.btn(244,610,228,62,c(false,'Hospitals'),a.go('clinic'))if e.exam then a.text(16,582,c(false,'Last check-up, days ago: ')..w()-e.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
C.reg('body',{reset=function()u.next,u.seen,u.msg=40,{},nil end,day_step=aN,week_end=aX,extra=function()return{n=u.next,l=u.seen,r=ad}end,setExtra=function(q)u.next,u.seen,u.msg=q.n or w()+20,type(q.l)=='table'and q.l or{},nil;ad=q.r or ad end,
screens={body=bk},})
end
do
local a=C.V
local A,L,G,T=C.math.max,C.math.min,C.math.round,C.math.clamp
local c=a.L
local r,Z,H=a.World,a.Hero,a.Scene
local t=H.dice
local function w()return a.elapsed or 0 end
local U={next=12,seen={}}a.Days=U
local function M(k,cK,cs,cL,cv)
return function(e,m)local o=a.Jobs and a.Jobs.current
local y=k==0 and 3+Z.craftLevel(e,o and o.craftId or 3)/12 or e.stats[k]local X=t(11)<=y+1
local p=X and cL or cv
return c(p[1],p[2])..' '..H.fx(e,X and cK or cs,m)end
end
H.ext.skl=function(e,y)local o=a.Jobs and a.Jobs.current;if o then Z.gainCraft(e,o.craftId or 3,y);return c(false,'Skill +')..y..'.'end end
H.ext.raise=function(e,y)local o=a.Jobs and a.Jobs.current
if o then o.basePay=(o.basePay or o.weeklyPay)+A(1,G(o.weeklyPay*y/100));o.weeklyPay=a.Jobs.effectivePay(e,o.basePay,o.craftId or 3);return c(false,'Pay is now ')..a.dollars(o.weeklyPay)..c(false,' a week.')end
end
H.ext.fine=function(e,y)local o=a.Jobs and a.Jobs.current;local k=L(e.cash,A(2,G((o and o.weeklyPay or 20)*y/100)));e.cash=e.cash-k;return c(false,'Docked ')..a.dollars(k)..'.'end
H.ext.bonus=function(e,y)local o=a.Jobs and a.Jobs.current;local k=A(2,G((o and o.weeklyPay or 20)*y/100));e.cash=e.cash+k;return c(false,'A bonus of ')..a.dollars(k)..'.'end
H.ext.sack=function()if a.Jobs.current then a.Jobs.quit();return c(false,'You are out of work. The days worked were paid.')end end
H.add({d_cow={t={false,'The cow walked out'},x={false,'The gate was left open and Daisy has gone towards the post office. It is not her first attempt.'},
o={{{false,'Catch her and lead her back'},M(3,{skl=3,bonus=10},{energy=-18,mood=-4},{false,'Daisy followed a crust of bread like a banner.'},{false,'Three laps round the post office. Daisy won.'})},
{{false,'Tell the owner'},{stress=5,fame=1},{false,'The owner sighed and showed his key to the post office. They gave it to him long ago.'}}}},d_hail={t={false,'A cloud at the edge'},x={false,'A blue wall rises over the field. The hay is cut and lying. Half an hour to the rain.'},
o={{{false,'Save the hay to the last'},M(2,{bonus=35,energy=-25},{energy=-30,health=-4},{false,'The last cart rolled under the roof together with the first drop.'},{false,'Everybody got wet, including the hay.'})},
{{false,'Cover what is near and run'},{energy=-8,skl=1},{false,'Half was saved. The other half now smells of river.'}}}},d_change={t={false,'Too much change'},x={false,'In the evening the till has $9 too much. Somebody has come home today and is counting.'},
o={{{false,'Put up a notice'},{fame=5,skl=2,stress=-4},{false,'Four people came. The real one was an old lady: she knew the numbers of the notes.'}},{{false,'Keep it'},{cash=9,mood=-5},{false,'You bought an umbrella. You left it on the bus the same day.'}},
{{false,'Give it to the owner'},{rec=1,skl=1},{false,'The owner counted it twice and looked at you more closely.'}}}},d_queue={t={false,'The last pair'},x={false,'There is one pair of boots on the counter and two people hold one each.'},
o={{{false,'Make peace and sell galoshes to the second'},M(5,{bonus=20,skl=3},{stress=8},{false,'Both left happy: one in boots, the other sure that galoshes are better.'},{false,'Now each has one boot and one word about you.'})},
{{false,'Toss a coin'},{skl=1,mood=4},{false,'The coin landed on its edge. It was shown to customers for a week.'}}}},d_press={t={false,'The wrong sound'},x={false,'The machine does not sound like yesterday. The foreman says: "It runs, so be it." The plan is late.'},
o={{{false,'Stop it and look'},M(0,{raise=4,skl=3},{fine=15,stress=5},{false,'A crack in the shaft. One more hour and it would have gone for a walk.'},{false,'Nothing was found. The foreman\'s button was floating in the oil.'})},
{{false,'Work on'},M(6,{bonus=20},{hurt='arm',stress=8},{false,'It passed. By evening the sound was right again, or you got used to it.'},{false,'The shaft did go for a walk.'})}}},
d_plan={t={false,'The night before the deadline'},x={false,'A day to the end of the month, three hundred pieces to the plan. The kettle is already on the machine bed.'},
o={{{false,'Stay till morning'},{bonus=45,energy=-35,stress=8,skl=2},{false,'The three hundred and first piece came at five. Everybody signed it.'}},{{false,'Leave on time'},{mood=5,stress=3},{false,'The plan was met without you, and now the greetings are a little quieter.'}}}},
d_night={t={false,'A night call'},x={false,'A knock at three in the morning: a birth on a farm, snow, one horse and one road.'},o={{{false,'Go'},M(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{false,'A girl, seven pounds. They gave her your name, though it does not quite fit.'},{false,'It was hard and close. The mother said thank you, and you did not believe her.'})},
{{false,'Send the midwife'},{stress=4,fame=-2},{false,'The midwife came back with honey and no longer looks you in the eye.'}}}},d_hen={t={false,'A fee with feathers'},x={false,'The patient is well and poor. Instead of money he puts a live hen on the desk. The hen looks at you with hope.'},
o={{{false,'Take the hen'},{mood=10,satiety=15},{false,'She lives in your kitchen and pays again every morning.'}},{{false,'Let them both go'},{fame=6,stress=-5},{false,'People bow to you in the street. So does the hen.'}}}},
d_dunce={t={false,'The back row'},x={false,'Your worst pupil has solved the problem that took you an evening. Solved it wrong, but more beautifully.'},
o={{{false,'Teach him after classes'},{skl=4,energy=-14,fame=3},{false,'In spring he brought the right solution and asked for a thicker notebook.'}},{{false,'Give him a C and think'},{stress=3},{false,'He was used to C grades. You never got used to this one.'}}}},
d_mother={t={false,'A parent'},x={false,'The mother of a star pupil wants a B changed. She came with a bag, and something clinks in it.'},o={{{false,'Offer a fair retake'},M(5,{skl=3,rec=1},{stress=10},{false,'The girl got an A. It turned out she had simply hated that Thursday.'},{false,'Now you are called to the headmaster together with that bag.'})},
{{false,'Change it and take the bag'},{cash=12,mood=-6},{false,'It was jars of pickles. The girl stopped saying hello.'}}}},d_case={t={false,'An awkward witness'},x={false,'The case is nearly won, but you found a letter that changes everything. Only you and your tea have seen it.'},
o={{{false,'Hand the letter to the court'},{fame=8,skl=3,stress=8},{false,'The case was lost. Next week three people came asking for "the honest one".'}},
{{false,'Spill the tea on it'},{bonus=60,stress=14,mood=-8},{false,'You won. Tea has tasted bitter ever since.'}}}},d_rumor={t={false,'A hot story'},x={false,'A source whispers there is sand in the flour. The issue goes to print in an hour; the miller is having lunch with the editor.'},
o={{{false,'Check it in time and print'},M(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{false,'There was sand. The mill now has a new miller, and the sand sits in a jar.'},{false,'It was sugar. The miller brought you a cake and a lawyer.'})},
{{false,'Put it off'},{stress=4,skl=1},{false,'A week later a rival printed it. With a mistake in the word "sand".'}}}},d_penny={t={false,'It does not add up'},x={false,'The balance is off by eleven cents. The report is tomorrow. Everybody said: "Just put in your own."'},
o={{{false,'Search all night'},M(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{false,'Behind the eleven cents stood four hundred dollars and a deputy director.'},{false,'By morning everything added up except you.'})},
{{false,'Put in your own'},{cash=-1,stress=2},{false,'It added up. A month later it did not again, by the same eleven.'}}}},d_rider={t={false,'A rider without a ticket'},x={false,'An old man is riding his third round, looking out of the window. His ticket is for one.'},
o={{{false,'Let him ride'},{mood=8,stress=-6},{false,'On the fourth round he pointed at the house where he was born. It is your stop now.'}},{{false,'Put him off by the rules'},{skl=1,mood=-5},{false,'He thanked you and walked along your route.'}}}},
d_road={t={false,'A detour'},x={false,'The bridge is closed, the load is due by six. A local boy shows a ford and wants a sweet for it.'},o={{{false,'Take the ford'},M(3,{bonus=35,skl=3},{fine=30,energy=-15},{false,'Water to the hubs, the load dry, the boy fed.'},{false,'Halfway across the boy shouted that the ford was for horses.'})},
{{false,'Thirty miles round'},{energy=-12,skl=1},{false,'You came at nine. The load was in no hurry, unlike its owner.'}}}},d_salt={t={false,'Salt'},x={false,'A banquet for forty, and you have just salted the soup for the second time. The apprentice did it first.'},
o={{{false,'Save the soup'},M(0,{skl=5,bonus=25},{fine=20,stress=6},{false,'Potatoes, cream, a confident look. They asked for the recipe.'},{false,'The guests drank all the water and two jugs of juice. The soup stayed.'})},
{{false,'Call it seaman\'s soup'},M(5,{fame=5,mood=10},{fame=-3,mood=-4},{false,'A sailor at the third table wept and asked for more.'},{false,'A sailor at the third table objected.'})}}},
d_wall={t={false,'The wall has moved'},x={false,'The plumb line says the wall of the second floor is looking at the river. Inspection is tomorrow.'},o={{{false,'Take it down and build again'},{energy=-30,skl=5,rec=1},{false,'By morning the wall stood straight and you did not.'}},
{{false,'Prop a wardrobe against it'},M(5,{bonus=20},{fine=35,fame=-4},{false,'The committee praised the wardrobe.'},{false,'The committee opened the wardrobe.'})}}},d_wire={t={false,'While you are here'},x={false,'You came for five minutes. The lady opens a second door: that does not work either, nor that, nor that over there.'},
o={{{false,'Fix it all'},{energy=-18,skl=4,cash=10,satiety=15},{false,'By evening the house worked, hummed and fed you pies.'}},{{false,'Only what is on the order'},{skl=1,stress=-2},{false,'A week later they called again. The order had nine items and your name.'}}}},
d_bug={t={false,'Friday evening'},x={false,'The program has begun to count wages in degrees. Nobody changed anything, say all those who did.'},
o={{{false,'Stay and find it'},M(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{false,'One comma. You had it framed.'},{false,'By Monday wages were right, but holidays were counted per pound.'})},
{{false,'Restore yesterday\'s version'},{skl=2,stress=2},{false,'It helped. What it was nobody will ever know.'}}}},d_sweep={t={false,'A ring in the leaves'},x={false,'Something clinked under the broom. Gold, with the letters "N. and P., forever".'},
o={{{false,'Look for N. and P.'},M(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{false,'N. was found. So was P., but in another house. N. took the ring.'},{false,'The whole district searched and got acquainted. The ring is still with you.'})},
{{false,'Pawn it'},{cash=30,mood=-7},{false,'The pawnbroker read the letters aloud. He could have done it silently.'}}}},d_cut={t={false,'Layoffs'},x={false,'A list on the board: one person in your department will go. The name will be written in on Friday, in pencil.'},
o={{{false,'Work so that it is not you'},M(0,{energy=-15,skl=3},{sack=1,stress=15},{false,'They wrote in a post that nobody held. The accounts are happy.'},{false,'They wrote you in. A fine hand, a light touch.'})},
{{false,'Go and talk to the boss'},M(5,{raise=3,stress=4},{sack=1,stress=12},{false,'He feared that Friday himself. You tore up the list together.'},{false,'"How good that you came by yourself," he said.'})},
{{false,'Leave yourself, with a payoff'},{bonus=250,sack=1},{false,'You were seen off with a cake. Those who stayed looked at it with envy.'}}}},d_strike={t={false,'A strike'},x={false,'People have walked out into the yard and will not go back. They want ten per cent and hot water. They look at you.'},
o={{{false,'Go out and speak for everybody'},M(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{false,'They gave eight per cent, hot water and a kettle.'},{false,'They gave hot water. No tea with it.'})},
{{false,'Stand with the rest in silence'},{fine=20,mood=4},{false,'A week of standing. Even those who had not spoken for years made friends.'}},{{false,'Go back to work'},{bonus=30,fame=-8,mood=-8},{false,'The shop was empty and echoing. For a long time your soup came without the thick part.'}}}},
d_invent={t={false,'On the back of a receipt'},x={false,'At night you thought of a way to do your job twice as fast. The sketch fitted on an electricity bill.'},
o={{{false,'Patent it · $25'},function(e,m)if e.cash<25 then a.err=c(false,'You need $25.');return false end;e.cash=e.cash-25;if t(12)<=e.stats[4]then e.cash=e.cash+160;return c(false,'A plant abroad bought the patent. $160 and your name misspelt.')..' '..H.fx(e,{fame=5},m)end;return c(false,'It turned out to have been invented in 1871. Also on a bill.')end},
{{false,'Give it to the management'},{raise=5,rec=1},{false,'It was introduced as "the director\'s method". The director sent apples.'}},{{false,'Just work twice as fast'},{energy=15,stress=-10},{false,'Half the day you are free and very busy with your face.'}}}},
d_cat={t={false,'A cat on the stairs'},x={false,'A cat sits by your door and looks as if it were you who is late.'},o={{{false,'Let him in'},{mood=12,stress=-8,cash=-2},{false,'He walked round the room, chose your pillow and stayed till spring.'}},
{{false,'Feed him outside'},{mood=4,cash=-1},{false,'The next day there were three. He had brought witnesses.'}},{{false,'Apologise and walk past'},{stress=1},{false,'He accepted the apology. Not at once.'}}}},
d_wallet={t={false,'A wallet on a bench'},x={false,'It holds $24, a photo of a dog and an address. Nobody around but a pigeon.'},o={{{false,'Take it to the address'},{fame=4,mood=10,cash=5},{false,'The dog opened the door. Then came the owner and shook your hand for a long time.'}},
{{false,'Take the money'},{cash=24,mood=-8,stress=5},{false,'The pigeon saw everything.'}}}},d_lot={t={false,'A lottery ticket'},x={false,'They offer a ticket for your change. "The last one, a lucky one," says the cashier about each of them.'},
o={{{false,'Take it · $2'},function(e)e.cash=A(0,e.cash-2);local E=t(1000);local k=E<=2 and 1000 or E<=30 and 60 or E<=180 and 5 or 0;e.cash=e.cash+k;return k==0 and c(false,'Nothing. The cashier said she had known it.')or k>=1000 and c(false,'A thousand dollars! The cashier sat down.')or c(false,'You won ')..a.dollars(k)..'.'end},
{{false,'A pie instead'},{satiety=15,mood=4},{false,'The pie won at once.'}}}},d_photo={t={false,'The photographer in the square'},x={false,'He hides under the cloth and asks you not to breathe. A card costs $3; everybody looks cleverer on it.'},
o={{{false,'Have it taken'},function(e,m)if a.Past then a.Past.add(c(false,'A photograph in the square.'))end;return H.fx(e,{cash=-3,mood=12},m)end,{false,'You look surprised. The date is on the back, so that you can be surprised again.'}},
{{false,'Watch the others'},{mood=5,stress=-3},{false,'A family of eight held its breath for twenty seconds. The youngest won.'}}}},d_noise={t={false,'The neighbour\'s trumpet'},x={false,'The neighbour is learning a march. The third week, the first six notes. You get up early tomorrow.'},
o={{{false,'Knock and talk'},M(5,{mood=6,stress=-8},{stress=8},{false,'You agreed: he plays while you are at work. Now you miss the seventh note.'},{false,'He decided that you liked it and called a friend with a drum.'})},
{{false,'Knock to the beat'},{mood=10,energy=-8},{false,'By midnight the whole house was playing. The march came out well.'}}}},d_old={t={false,'A heavy bag'},x={false,'An old lady carries a bag bigger than herself. Asked whether she has far to go, she says: "Not any more."'},
o={{{false,'Carry it'},{energy=-8,mood=10,fame=2,satiety=12},{false,'The sixth floor. The bag held books; at home there were four thousand more, and jam.'}},{{false,'Walk past'},{mood=-5},{false,'A boy carried the bag. He did not nod to you.'}}}},
d_class={t={false,'The class reunion'},x={false,'Old classmates are meeting after many years. A note on the invitation: "Come, we will know you by your ears."'},
o={{{false,'Go · $6'},function(e,m)local E=t(3);return H.fx(e,{cash=-6,stress=-12,mood=E==1 and-2 or 14,rec=E==2 and 1 or nil},m)..' '..(E==1 and c(false,'Everybody has become a boss. You said so too.')or E==2 and c(false,'Dull Peters is a director now and remembers who let him copy.')or c(false,'You talked about the physics teacher till morning. He came too.'))end},
{{false,'Write that you are busy'},{mood=-3,energy=5},{false,'They sent a photograph. On the empty chair stands a card with your name.'}}}},})local be={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for b=1,7 do be[b]={'d_press','d_plan'}end
local cq={'d_cut','d_strike','d_invent'}local bI={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
U.STREET,U.TRADE,U.try=bI,be,M
local function cR(e,O)local o=a.Jobs and a.Jobs.current
if not e.alive or a.noEvents or not o or(o.weeksWorked or 0)<8 or a.Trip and a.Trip.away()or(a.EduLaw.prisonDays or 0)>0 then return end
local bP=a.Civic.econState(r.Cities()[o.cid])
local ah=({decline=25,stagnant=12,stable=5,boom=2})[bP.id]or 5
if(o.tier or 1)>=3 then ah=ah*0.6 end
if t(10000)>ah*10 then return end
local k=o.weeklyPay
local n=c(false,'You were laid off: ')..(o.employer or'')..c(false,'. You got a week of pay, ')..a.dollars(k)..'.'
a.Jobs.quit();e.cash=e.cash+k;e.stress=L(100,(e.stress or 0)+10);U.off={o.cid,w()+(({decline=42,stagnant=28})[bP.id]or 14)}n=n..c(false,' Good posts in town are taken; for now there is only simple work.')
a.log(c(false,'Job'),n)if O and not O.stopReason then O.stopReason=n end
end
function U.shut(d)return U.off and U.off[1]==d and w()<U.off[2]and U.off[2]-w()or nil end
local function aX(e,O)cR(e,O)local d=r.S(a.hero)if not e.alive or w()<U.next or not d or(a.EduLaw.prisonDays or 0)>0 or H.q[1]or a.Trip and a.Trip.away()then return end
local o=a.Jobs and a.Jobs.current
local ab={}local function al(c3,k,cJ)for N,g in ipairs(c3 or{})do if(not U.seen[g]or w()-U.seen[g]>cJ)and(not U.fits or U.fits(g))then for N=1,k do ab[#ab+1]=g end end end end
if o then al(be[o.craftId or 3],5,400);if(o.weeksWorked or 0)>=8 then al(cq,1,900)end end
al(bI,1,900)local g=ab[1]and ab[t(#ab)]if g and H.push(g,{c=d})then U.seen[g]=w()end
U.next=w()+9+t(14)end
C.reg('days',{reset=function()U.next,U.seen,U.off=12,{},nil end,week_end=aX,extra=function()return{n=U.next,s=U.seen,o=U.off}end,setExtra=function(q)U.next,U.seen,U.off=q.n or 0,q.s or{},q.o end})
end
do
local a=C.V
local W,L,A,G,T,bf=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp,C.math.abs
local c=a.L
local r,Z,H,aj,cp=a.World,a.Hero,a.Scene,a.Jobs,a.Transit
local t=H.dice
local function I(y)return c(y[1],y[2])end
local function w()return a.elapsed or 0 end
local l={cur=nil,km=0,n=0,best=0}a.Runs=l
local ch={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local bF={[12]={false,'a patient in a village, the roads are washed out'},[15]={false,'they saw something the telephone does not believe'},[17]={false,'a village sits without light'},[18]={false,'a village sits without water'},[24]={false,'something is missing and all point at each other'},[6]={false,'a tractor stopped in mid-field'},[14]={false,'two brothers divide one cow'}}
local ci={call={false,'The tools are whole'},lorry={false,'Load'},bus={false,'Happy riders'},train={false,'The train is whole'},plane={false,'Happy riders'}}local aY={{false,'flour'},{false,'bricks'},{false,'crockery'},{false,'apples'},{false,'a grand piano'},{false,'glass'},{false,'mail'},{false,'furniture'}}
local aZ={{false,'clear'},{false,'rain'},{false,'fog'},{false,'snow'},{false,'ice'}}local ak={NAME=aZ,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}a.Sky=ak
function ak.make(aq)local au,a5,F={},0,1
for K=1,#aq do
if a5==0 then
local p,E,bc=a.heat(aq[K]),t(10),F
if E<=4 then F=1 elseif p<=-4 then F=E<=8 and 4 or E==9 and 5 or 3 elseif p<=2 then F=E<=7 and 5 or E<=9 and 4 or 3 else F=E<=8 and 2 or 3 end
if F==bc and F>1 then F=1 end
a5=(F==1 and 2 or 1)+t(3)end
au[K]=F;a5=a5-1
end
return au
end
function ak.ahead(by,K)local F,k=by[K]or 1,0
while by[K+k]==F do k=k+1 end
local bZ=by[K+k]return I(aZ[F])..c(false,', squares: ')..A(1,k)..(bZ and c(false,', then ')..I(aZ[bZ])or c(false,', to the very end'))end
function ak.paint(F,c7,aD)
if F==1 or a.dry then return end
local g=0
for h=c7+14,aD-16,F==3 and 22 or 40 do
g=g+1
for q=14+g*23%46,466,F==3 and 116 or 58 do
if F==2 then a.line(q,h,q-6,h+13)elseif F==3 then a.line(q,h,L(474,q+70),h)elseif F==4 then a.line(q-4,h,q+4,h);a.line(q,h-4,q,h+4)else a.line(q-5,h+3,q,h-4);a.line(q,h-4,q+5,h+3);a.line(q+5,h+3,q-5,h+3)end
end
end
end
function l.mode()local o=aj.current;return o and(ch[o.roleId]or bF[o.craftId]and(o.tier or 1)>=2 and'call')end
function l.away()return l.cur~=nil and l.cur.at~=nil and r.S(a.hero)==l.cur.to end
function l.grade()return 1+L(3,W(l.n/6))end
local function cb(d,J)
local p,ab=r.Cities()[d],{}if J=='plane'then
local bE,aD=r.xy(p.cells[1])for bT,b in ipairs(r.Cities())do if bT~=d and not b.ghost and(b.air or b.class>=3)then
local cc,cd=r.xy(b.cells[1]);local z=A(bf(bE-cc),bf(aD-cd));local aq={}for g=0,z do aq[g+1]=1+G(bE+(cc-bE)*g/z)+G(aD+(cd-aD)*g/z)*a.cols end
if z>=4 then ab[#ab+1]={bT,z,aq}end
end end
else
local al,i,g,aP={},{},1,{}for N,b in ipairs(p.cells)do al[b]=0;aP[b]=0;i[#i+1]=b end
if p.stop and not al[p.stop]then al[p.stop]=0;aP[p.stop]=0;i[#i+1]=p.stop end
local b3={[d]=true}while g<=#i do
local K=i[g];g=g+1
local n=r.S(K)if n and not b3[n]and not r.Cities()[n].ghost and(J~='train'or r.Cities()[n].station)then
b3[n]=true
local aq,m={},K
while m and m~=0 do table.insert(aq,1,m);m=al[m]end
if#aq>=3 then ab[#ab+1]={n,#aq-1,aq}end
end
if aP[K]<60 then for z=1,6 do
local o=r.near(K,z)if o and not al[o]and(J=='train'and r.railed(K,o)or J~='train'and r.road(K,o))then al[o]=K;aP[o]=aP[K]+1;i[#i+1]=o end
end end
end
end
table.sort(ab,function(m,D)if m[2]~=D[2]then return m[2]<D[2]end;return m[1]<D[1]end)
return ab
end
l.ways=cb
local function cU(J)local ax=a.year>=1955;return J=='plane'and 0.14 or J=='train'and(ax and 0.3 or 0.42)or ax and 0.42 or 0.65 end
function l.offers()local o,J=aj.current,l.mode()if not J then return{}end
local aw=o.cid..':'..w()..':'..J..l.n
if l.day and l.day.k==aw then return l.day.l end
local af,au=cb(o.cid,J),{}local cH=J=='call'and 9 or({14,22,34,99})[l.grade()]*(J=='plane'and 2 or 1)while#af>2 and af[#af][2]>cH do af[#af]=nil end
for g=1,L(3,#af)do
local m,D=W((g-1)*#af/L(3,#af))+1,W(g*#af/L(3,#af))
local F=af[m+a.roll(o.cid*7+g,w()+l.n,D-m+1)-1]local Q=A(1,G(F[2]*cU(J)))au[g]={to=F[1],d=F[2],path=F[3],h=Q,pay=A(3,G(o.weeklyPay*((J=='call'and 0.06 or 0.1)+Q*0.016))),g=a.roll(o.cid+g,w()+5,#aY)}end
l.day={k=aw,l=au}return au
end
local function bb(b)local m,D=b.path,b.n
local al,b9=W((b.i-1)*(#m-1)/D)+1,W(b.i*(#m-1)/D)+1
local n={a=al,b=b9,hill=0,wood=0,water=0}for g=al+1,b9 do
local Q=m[g]if Q<=a.totalHex and Q>=1 then
if r.W(Q)then n.water=n.water+1 elseif r.T(Q)==3 then n.hill=n.hill+1 elseif r.B(Q)==1 then n.wood=n.wood+1 end
if g>1 and r.stream(m[g-1],Q)then n.river=true end
local p=r.S(Q);if p and g<#m and p~=b.h and p~=b.to and not r.Cities()[p].ghost then n.town=p end
end
end
n.night=(b.clock%24)>=21 or b.clock%24<5
return n
end
local function bD(b)if b.q then b.sky=b.sky or ak.make(b.path);b.wx=b.sky[b.i]or 1;return end
local Q=b.path[L(#b.path,W((b.i-0.5)*#b.path/b.n)+1)]local E=t(10)b.wx=E<=5 and 1 or a.heat(Q)<=0 and 4 or E<=8 and 2 or 3
if b.m=='plane'then b.wind={t(5)-3,t(5)-3,t(5)-3}end
end
local function bA(b)if not b.q then return end
b.sky=ak.make(b.path)local aA,aC=b.hrs*60/b.n,0
for K=1,b.n do aC=aC+aA*ak.SLOW[b.sky[K]]end
b.plan,b.t0,b.used=G(aC*0.94+4),b.clock,0
end
function l.spare(b)local aA,aC=b.hrs*60/b.n,0
for K=b.i,b.over and 0 or b.n do aC=aC+aA*ak.SLOW[b.sky[K]or 1]end
return G(b.plan-b.used-aC)end
local function a7(b,p)b.late=b.late+p;b.used=b.used+p;b.clock=b.clock+p/60 end
l.lose=a7
function l.start(v)local o,e=aj.current,a.person
if l.cur then return false end
if l.mode()=='call'and w()<(l.rest or 0)then a.err=c(false,'The next call comes in days: ')..l.rest-w()..'.';return false end
if r.S(a.hero)~=o.cid then a.err=c(false,'A run begins in the town of your job.');return false end
if e.energy<45 then a.err=c(false,'The tired are not let drive: you need 45 energy.');return false end
if(e.illness or 0)>0 or e.inj then a.err=c(false,'The doctor did not let you go.');return false end
if o.lastShiftDay==w()or(a.hour or 8)>12 then a.err=c(false,'Too late today. Runs leave in the morning.');return false end
return C.tx(function()local b={m=l.mode(),h=o.cid,to=v.to,path=v.path,d=v.d,hrs=v.h,pay=v.pay,g=v.g,n=#v.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local bV=b.m=='call'and T(G(v.d/2),2,4)or T(G(v.d/3),3,6)if b.m=='plane'then b.n=bV else b.q=L(1,bV/b.n)end
if b.m=='call'then l.rest=w()+10;b.todo=1 end
if b.m=='bus'then b.pax=8+t(14)elseif b.m=='plane'then b.pax=4+t(a.year<1950 and 8 or 40)end
l.cur=b;o.lastShiftDay=w();bA(b);bD(b);a.screen='run'return true
end)end
local aH={call={{{false,'The footbridge is gone. An old man on the far bank shows where not to drown.'},{{false,'Ford it where he points'},{t=10,l=-8,m=5},{false,'You did not drown. The old man took off his cap: he had not been sure.'}},{{false,'Go round'},{t=45,z=5},{false,'The detour was drawn by someone who never drove it.'}}},
{{false,'The whole village waits at the gate with an accordion. They seem to take you for someone else.'},{{false,'Make a speech'},{t=15,f=4,m=12},{false,'They clapped. The real inspector came an hour later and got no music.'}},{{false,'Own up'},{m=3},{false,'They were sorry but gave you the pie.'}}},
{{false,'Two signs at the fork, both point one way but name different villages.'},{{false,'Follow the poles'},{t=5},{false,'Poles do not lie, they have no reason to.'}},{{false,'Ask the shepherd'},{t=15,m=6},{false,'The shepherd told you the road, the weather and his first love.'}}},
{{false,'A woman with a basket asks for a lift. Somebody is breathing in the basket.'},{{false,'Give a lift'},{c=1,m=8},{false,'It was a goose. It was going to a wedding and did not yet know as what.'}},{{false,'No room'},{m=-3},{false,'The basket looked after you.'}}},
},lorry={{{false,'A man with a goat is thumbing a lift. The goat eyes your load with interest.'},{{false,'Take both'},{c=2,l=-6,m=8},{false,'He paid in milk and two dollars. The goat tried the invoice.'}},{{false,'Drive on'},{},{false,'The goat stood in the mirror for a long time.'}}},
{{false,'The canvas is flapping: a rope has snapped. Ten minutes to the rain.'},{{false,'Tie the load again'},{t=25,z=4},{false,'The knot was such that they sawed it off at the store.'}},{{false,'I will make it'},{l=-18},{false,'You did not. The upper row is washed now.'}}},
{{false,'The hairpin bend is ahead. An old driver advises the low way, through the meadow.'},{{false,'Through the meadow'},{t=-20,l=-8},{false,'A short cut. The meadow rattled the doors.'}},{{false,'The bend, carefully'},{t=15,z=5},{false,'You took it inch by inch, and a shepherd clapped.'}}},
{{false,'A lorry like yours has stalled. Its owner lies under it and sings.'},{{false,'Help'},{t=35,z=6,f=4,m=8,k=1},{false,'You got it going together. You know the song now too.'}},{{false,'Honk and pass'},{m=-4},{false,'He waved a spanner. Kindly or not is unclear.'}}},
},bus={{{false,'A man with a cake is running to the stop. The riders look at the clock.'},{{false,'Wait'},{t=8,l=8,m=5},{false,'He made it. The cake was shared by the whole bus.'}},{{false,'Close the doors'},{l=-6},{false,'He took the next one. The cake did not.'}}},
{{false,'Two riders quarrel over a window: one is cold, one is stuffy. Parties are forming.'},{{false,'Move one to the front'},{l=8,z=2},{false,'Now he calls the stops. Louder than you.'}},{{false,'"I am driving, do not disturb"'},{l=-12},{false,'The window went up and down to the terminus.'}}},
{{false,'A woman at the back is unwell: the baby was due on Saturday and has begun now.'},{{false,'Off the route, to the nearest hospital'},{t=35,f=10,l=12,m=14},{false,'You made it. They named the boy after the route number, then thought better.'}},{{false,'Ask for a doctor on board'},{t=12,l=4,z=6},{false,'There was a vet. He said the principle is the same.'}}},
{{false,'A boy rides with no ticket and no grown-ups. "To my granny, she knows."'},{{false,'Take him and see to it'},{t=10,f=3,m=8},{false,'Granny did not know. But she fed you.'}},{{false,'Hand him to the stationmaster'},{m=-3},{false,'The stationmaster taught him dominoes.'}}},
},train={{{false,'A cow on the rails. The whistle did not convince her.'},{{false,'Brake'},{t=12,z=3},{false,'You stopped two yards away. The cow finished reading the sign and left.'}},{{false,'Another whistle and steam'},{l=-7,m=3},{false,'The cow left, offended. The soup fell in the dining car.'}}},
{{false,'The signal is at danger, but by the clock the line is clear. The telephone in the box is silent.'},{{false,'Wait'},{t=25},{false,'Twenty minutes later a train that was not in the timetable went by.'}},{{false,'Creep on sight'},{t=8,r=12,z=8},{false,'You passed. The signalman slept with a flag under his cheek.'}}},
{{false,'A hot axle box: smoke under the third carriage and a smell of fried eggs.'},{{false,'Stop and oil it'},{t=22,z=4,k=1},{false,'There really were eggs, the guard was frying them. But the box was hot too.'}},{{false,'Make it to the station'},{l=-20,r=5},{false,'You made it on three wheels and a word of honour.'}}},
{{false,'A girl waves at the crossing: her groom is on the train and he forgot the ring.'},{{false,'Slow down'},{t=6,m=12,f=3},{false,'The ring was handed over on the move, on a poker.'}},{{false,'Against the rules'},{m=-6},{false,'The groom got off at the next stop and walked back.'}}},
},plane={{{false,'The left engine sneezed and fell to thinking. The oil needle creeps down.'},{{false,'Throttle back and spare it'},{t=15,z=6},{false,'The engine got there on its honour and kind words.'}},{{false,'Keep going'},{r=10,fu=-8},{false,'The needle tired before the engine.'}}},
{{false,'A passenger asks to see his house from above. "That one, with the red roof." There are forty.'},{{false,'Circle once'},{t=8,l=10,fu=-6,m=8},{false,'A wife waved a tablecloth. Not his wife, but nice.'}},{{false,'Keep the course'},{l=-3},{false,'He waved at every roof in turn.'}}},
{{false,'A flock of geese at the same height and, it seems, on the same timetable.'},{{false,'Go above'},{fu=-7,z=3},{false,'The leader nodded. Or so it seemed.'}},{{false,'Slip under them'},{r=8,t=-4},{false,'You passed. One review was left on the windscreen.'}}},
{{false,'The radio says: fog is closing the airfield, in an hour only birds will land.'},{{false,'Speed up to be in time'},{t=-15,fu=-12,z=5},{false,'Ten minutes ahead of the birds.'}},{{false,'Fly on instruments'},{z=12,k=2},{false,'The instruments argued, you went by majority.'}}},
},}l.EV=aH
l.EV=aH
local co={call={{false,'You sank to the axles. A horse named Minister pulled you out.'},{false,'The silencer fell off. Now they hear you coming.'},{false,'A flat tyre by the graveyard. The keeper lent a pump.'}},
lorry={{false,'A puncture. The spare is sad too, but it holds.'},{false,'The pit was deeper than the puddle promised.'},{false,'You skidded, spun and stopped straight. The load disagrees.'}},
bus={{false,'A flat tyre. The riders got out to give advice.'},{false,'A sharp stop. A bag of eggs travelled the whole bus.'},{false,'The radiator boiled. Hot water was offered to all.'}},
train={{false,'The wheels slipped. You put down sand and went on.'},{false,'The coupling jerked. The second carriage now knows it is second.'},{false,'A branch on the line. The whole crew sawed it.'}},
plane={{false,'An air pocket. The tea went up, and so did the hats.'},{false,'Ice on the edge of the wing. The plane grew heavy and silent.'},{false,'Rough air. The passengers made friends.'}},
}local function bo(b,aa)local e=a.person
b.late=b.late+(aa.t or 0);b.load=T(b.load+(aa.l or 0),0,100);b.z=b.z+(aa.z or 0);b.fuel=T(b.fuel+(aa.fu or 0),0,100)b.used=b.used+A(0,aa.t or 0);b.clock=b.clock+(aa.t or 0)/60
e.cash=e.cash+(aa.c or 0);e.mood=T((e.mood or 60)+(aa.m or 0),0,100)
if aa.f and a.Politics then a.Politics.addFame(b.h,aa.f)end
if aa.k then Z.gainCraft(e,aj.current and aj.current.craftId or 19,aa.k)end
if aa.r and t(100)<=aa.r then l.crash(b)end
end
function l.crash(b)local e=a.person
b.load=A(0,b.load-35);b.late=b.late+50;b.used=b.used+50
if t(100)<=(b.m=='plane'and 12 or 5)then
a.Body.die('crash',b.m=='plane'and c(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or c(false,'It was not far to the town. Others delivered the load.'))
l.cur=nil;return
end
b.msg=(b.msg or'')..' '..(a.Body.hurt(e,({'ribs','arm','head','cut'})[t(4)],c(false,'An accident on the run.'))or'')end
function l.risk(b,g)local n,o=bb(b),aj.current
local E
if b.m=='plane'then E=g==1 and 3+n.hill*5+(b.wx==3 and 10 or 0)or g==2 and(b.wx==1 and 4 or b.wx==4 and 20 or 12)or 4+(b.wx==2 and 5 or 0)
else
local b2=b.m=='train'and 0.5 or 1
E=5+n.hill*4+(n.river and 2 or 0)+(n.night and 5 or 0)+(ak.ADD[b.wx]+(b.wx==5 and(n.hill>0 or n.river)and 8 or 0))*b2
E=E*({0.35,1,1.4+(ak.FAST[b.wx]-1.4)*b2})[g]end
E=E*(1+A(0,b.z-40)/50)*(1.15-Z.craftLevel(a.person,o and o.craftId or 19)/160)
return T(G(E*(b.q or 1)),1,85)end
function l.here(b)if not b.q then return bb(b).town end
local Q=b.path[b.i];local p=Q and Q>=1 and Q<=a.totalHex and r.S(Q)return p and p~=b.h and p~=b.to and not r.Cities()[p].ghost and p or nil
end
function l.minutes(b,g)local aA=b.hrs*60/b.n
if b.q then return aA*({1.3,1,0.74})[g]*ak.SLOW[b.wx or 1]*(b.m=='train'and b.st<15 and 1.4 or 1)end
if b.m=='plane'then return G(aA*(1-b.wind[g]*0.1))end
return G(aA*({1.25,1,0.8})[g]*(b.m=='train'and b.st<15 and 1.4 or 1))end
function l.go(g)local b=l.cur
if not b or b.ev or b.fin then return false end
if b.broken then a.err=c(false,'First mend the vehicle.');return false end
return C.tx(function()local n,e=bb(b),a.person
local i=b.q or 1;b.sp=g
local J,a9=l.minutes(b,g),l.risk(b,g)b.msg=nil
b.late=b.late+J-(b.q and b.hrs*60/b.n*1.04 or G(b.hrs*60/b.n*1.04));b.used=b.used+J;b.clock=b.clock+J/60
b.z=b.z+(b.m=='plane'and 5 or({6,7,10})[g]*i)+(n.night and 5*i or 0)if b.m=='plane'then b.fuel=b.fuel-G(86/b.n*(1-b.wind[g]*0.1)*(g==3 and 1.12 or 1))
elseif b.m=='train'and a.year<1956 then
b.st=b.st-({10,18,30})[g]*i-L(12,n.hill*5*i)if b.st<=0 then b.st=35;b.late=b.late+30;b.used=b.used+30;b.msg=c(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else b.fuel=b.fuel-(b.q and 92/b.n*({0.8,0.95,1.15})[g]or G(80/b.n*({0.85,1,1.4})[g]))end
if b.fuel<=0 then
b.fuel=25
if b.m=='plane'then b.late=b.late+90;b.load=A(0,b.load-40);b.used=b.used+90;b.msg=c(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else b.late=b.late+40;b.used=b.used+40;b.msg=c(false,'Out of petrol. Forty minutes on foot with a can to a village and back.')end
end
if t(100)<=a9 then
local cW=t(3)if b.q and b.m~='train'and a.Fix and b.i<b.n and t(100)<=55 then a.Fix.breakdown(b)else
b.msg=(b.msg and b.msg..' 'or'')..I(co[b.m][cW])a7(b,12+t(18));b.load=A(0,b.load-5-t(14))if t(100)<=7 then l.crash(b)end
end
end
if not e.alive then return true end
if b.m=='bus'and n.town and not b.q then local k=t(9)-4;b.pax=T(b.pax+k,2,40)end
if b.q and b.m=='bus'and l.here(b)and b.stop~=b.i and not(b.i>1 and r.S(b.path[b.i+1])==r.S(b.path[b.i]))then
b.load=A(0,b.load-12);b.msg=(b.msg and b.msg..' 'or'')..c(false,'You passed the stop. Three wanted to get off and now tell everyone so.')
end
b.i=b.i+1
if b.i>b.n then
b.i=b.n;b.over=1
if b.m=='train'then b.fin={w=t(3),s=t(3),wx=b.wx}elseif b.m=='plane'then b.fin={w=t(4),g=1}else l.arrive()end
return true
end
bD(b)local p=b.q and l.here(b)if p and p~=b.seen then b.seen=p;b.msg=(b.msg and b.msg..' 'or'')..c(false,'You drove into ')..r.title(r.Cities()[p])..(b.m=='train'and'.'or c(false,'. There is a filling station here.'))end
if not b.broken and t(100)<=55*i then
local af=#aH[b.m];local s=t(af);if s==b.last then s=s%af+1 end
b.ev=s;b.last=s
end
return true
end)end
function l.halt()local b=l.cur
if not b or b.ev or b.fin then return false end
local p=b.q and l.here(b)if b.z<10 and not(p and b.m=='bus'and b.stop~=b.i)then a.err=c(false,'You are not tired yet, and nobody gets off here.');return false end
return C.tx(function()b.z=A(0,b.z-22);bo(b,{t=p and b.m=='bus'and 8 or 15})b.msg=c(false,'You stood a while. Your legs remembered what they are for.')if p and b.m=='bus'and b.stop~=b.i then local au,bX=t(5),t(6);b.stop=b.i;b.pax=T(b.pax-au+bX,2,40);b.load=L(100,b.load+6);b.msg=c(false,'A stop. Got off: ')..au..c(false,', got on: ')..bX..'.'end
return true
end)end
function l.fill()local b=l.cur
if not l.here(b)then a.err=c(false,'Petrol is sold only in towns. Drive on to the next one.');return false end
if b.fuel>92 then a.err=c(false,'The tank is full.');return false end
if a.person.cash<2 then a.err=c(false,'You need $2.');return false end
return C.tx(function()a.person.cash=a.person.cash-2;b.fuel=100;bo(b,{t=8});b.msg=c(false,'A full tank. The man wiped the windscreen and asked how things are where you come from.');return true end)
end
function l.onward()local b=l.cur
if not b or not b.q or b.ev or b.fin then return false end
local c6=b.wx
for N=1,80 do
if not l.go(b.sp or 2)then break end
if l.cur~=b or b.broken or b.at or b.ev or b.fin or b.over or b.msg or b.wx~=c6 or b.z>=60 or b.fuel<20 or b.m=='train'and a.year<1956 and b.st<25 or l.here(b)then break end
a.pause(1)end
return true
end
function l.answer(g)local b=l.cur
local s=b and b.ev and aH[b.m][b.ev]if not s then return false end
return C.tx(function()b.ev=nil;b.msg=I(s[g+1][3]);bo(b,s[g+1][2]);return true end)end
function l.brake(g)local b=l.cur;local B=b.fin
local ap=T(4-G((B.w+B.s+(B.wx>1 and 2 or 0))/2.4),1,3)return C.tx(function()b.fin=nil
if g==ap then b.load=L(100,b.load+6);b.msg=c(false,'You stopped door to door. The stationmaster saluted.')elseif g<ap then a7(b,8);b.msg=c(false,'You braked early and crept to the platform before the band.')
else b.load=A(0,b.load-22);b.msg=c(false,'You overshot the platform by two carriages. The suitcases went on foot.');if g-ap>1 and t(12)==1 then l.crash(b)end end
if a.person.alive then l.arrive()end
return true
end)end
function l.land(g)local b=l.cur;local B=b.fin
return C.tx(function()if g==5 then
if b.fuel<12 then a.err=c(false,'Not enough petrol for another circle.');return false end
b.fuel=b.fuel-10;b.late=b.late+8;B.w=t(4);return true
end
b.fin=nil
local b_=(g-B.w)%4
if b_==0 then b.load=L(100,b.load+8);b.msg=c(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif b_==2 then b.load=A(0,b.load-25);b.msg=c(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if t(100)<=5 then l.crash(b)end
else b.load=A(0,b.load-10);b.msg=c(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if a.person.alive then l.arrive()end
return true
end)end
function l.arrive()local b,o,e=l.cur,aj.current,a.person
local bj=b.back and b.h or b.to
local bs=A(1,G(b.used/60))if b.q and b.plan then b.late=G(b.used-b.plan)end
if o then o.leaveUntil=w()+W(bs/12)+6 end
e.energy=A(8,e.energy-G(b.z*0.7))
b.at=1;b.over=nil;b.used=0;b.late=G(b.late);b.load=G(b.load)if b.q and b.m~='train'then b.fuel=100;if not b.back then b.msg=(b.msg and b.msg..' 'or'')..c(false,'They filled the tank at the terminus.')end end
l.quiet=true
local X=cp.ride(bs,'ride',r.Cities()[bj].cells[1])l.quiet=nil
if not X or not e.alive then l.cur=nil;return end
l.km=l.km+b.d*10
if not b.back then
b.z=0;a.Items.syncHousing()a.screen='run'return
end
local ax,P=b.late+(b.out or 0),3
if ax>10 then P=P-1 end;if ax>45 then P=P-1 end;if ax>120 then P=P-1 end;if b.load<75 then P=P-1 end;if b.load<45 then P=P-1 end
if b.m=='call'then P=b.stars and A(0,b.stars-(P<2 and 1 or 0))or 0 end
P=A(0,P)local b0=G(b.pay*({0.2,0.6,1,1.35})[P+1])l.n=l.n+1;l.best=A(l.best,b.d*10)e.cash=e.cash+b0
local n=({c(false,'The run went badly.'),c(false,'You got there, and that will do.'),c(false,'A good run.'),c(false,'A run like clockwork.')})[P+1]
n=n..' '..(ax>5 and c(false,'Minutes late: ')..ax or c(false,'On time'))..'. '..I(ci[b.m])..': '..b.load..'%. '..c(false,'Run money ')..a.dollars(b0)..'.'if o then
o.leaveUntil=0;o.shiftsDone=L(6,(o.shiftsDone or 0)+T(G(bs*2/8),1,4));o.lastShiftDay=w()
local ca=1+P;Z.gainCraft(e,o.craftId or 19,ca);n=n..' '..Z.craftName(o.craftId or 19)..' +'..ca..'.'end
if l.n%6==0 and l.n<=18 then n=n..c(false,' You are trusted with longer runs.')end
a.log(c(false,'Run'),r.title(r.Cities()[b.to])..'. '..n)
l.cur=nil;l.last=(b.msg and b.msg..' 'or'')..n
a.Items.syncHousing();a.screen='run'end
function l.home()local b,e=l.cur,a.person
if not b or not b.at then return false end
if e.energy<30 then a.err=c(false,'Sleep first: you need 30 energy.');return false end
if(a.hour or 8)>16 then a.err=c(false,'They will not let you out at night. In the morning.');return false end
return C.tx(function()local i={};for g=#b.path,1,-1 do i[#i+1]=b.path[g]end
b.path,b.back,b.at,b.i,b.clock,b.fuel,b.z,b.st,b.msg,b.ev,b.seen,b.stop=i,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
b.out=b.q and A(0,b.late)or nil;bA(b)if b.pax then b.pax=5+t(16)end
bD(b);a.screen='run'return true
end)end
function l.locked()return l.cur~=nil and not l.cur.at end
local function c0(b)local cT=a.oy;a.oy=0
local bK=b.at and#b.path or L(#b.path,W((b.i-(b.over and 0 or 1))*(#b.path-1)/b.n)+1)
local b1=r.travel(b.path,bK,b.m=='plane')local q,h=b1(b.path[bK])if b.m=='plane'then
local aW,y=b1(b.path[#b.path]);local z=A(1,((aW-q)^2+(y-h)^2)^0.5)for g=34,L(z,420),22 do local m,D=q+(aW-q)*g/z,h+(y-h)*g/z;local s,B=m+(aW-q)*12/z,D+(y-h)*12/z
if m>2 and m<478 and s>2 and s<478 and D>90 and D<425 then for i=-1,1 do a.line(m,D+i,s,B+i)end end end
end
if b.wx and not b.at then ak.paint(b.q and b.wx or b.wx,86,428)end
a.cut(q-30,h-21,60,36);a.box(q-30,h-21,60,36);a.box(q-29,h-20,58,34);a.pic(b.m,q,h-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=cT
end
local function bp(q,h,bt,y)
a.text(q,h,bt,150,15);a.box(q+136,h+2,84,12);if y>0 then a.ink(q+138,h+4,W(80*L(100,y)/100),8)end
end
local function bM(b)local Q=W(b.clock)%24;local J=W(b.clock*60)%60;return(Q<10 and'0'or'')..Q..':'..(J<10 and'0'or'')..J end
local cm={{false,'Slow'},{false,'Steady'},{false,'Fast'}}
local cf={{false,'Low'},{false,'In cloud'},{false,'Above'}}local ck={{false,'from the north'},{false,'from the east'},{false,'from the south'},{false,'from the west'}}local function bk()local b,o=l.cur,aj.current
if not b then
local J=l.mode()if not J then a.screen='jobs';return end
a.header(J=='call'and c(false,'Calls to the villages')or c(false,'Runs'),c(false,'leave in the morning · runs ')..l.n..c(false,', km ')..l.km)local h=80
if l.last then h=a.wrap(l.last,h,444,24,7)+12 end
local ab=l.offers()if#ab==0 then a.wrap(J=='plane'and c(false,'There are no other airfields yet.')or c(false,'Nowhere to go: no town is linked with this one.'),h,444,26)end
for g,v in ipairs(ab)do
a.card(8,h,464,96,function()l.last=nil;l.start(v)end)a.bold(18,h+8,r.title(r.Cities()[v.to]),290,22);a.bold(330,h+8,a.dollars(v.pay),110,22)a.text(18,h+40,v.d*10 ..c(false,' km · hours one way ')..v.h,430,18)
a.text(18,h+66,J=='call'and I(bF[o.craftId])or J=='lorry'and c(false,'load: ')..I(aY[v.g])or J=='train'and c(false,'a passenger train')or J=='bus'and c(false,'with stops on the way')or c(false,'passengers and mail'),430,17)
a.text(446,h+34,'›',20,24)h=h+104
end
if h<560 then a.wrap(J=='call'and c(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or c(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),h+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not b.at and not b.ev and not b.fin and a.Rules.gate('run')then return end
local bj=b.back and b.h or b.to
c0(b)a.header(r.title(r.Cities()[b.back and b.to or b.h])..' - '..r.title(r.Cities()[bj]),b.at and c(false,'arrived')or bM(b)..' · '..I(aZ[b.wx])..c(false,' · km left ')..b.d*10-W(b.d*10*(b.i-1)/b.n))
if b.at then
a.wrap((b.msg and b.msg..' 'or'')..c(false,'You are in ')..r.title(r.Cities()[b.to])..(b.late>5 and c(false,', minutes late: ')..b.late or c(false,', on time'))..'. '..c(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if b.todo and a.Hands then a.btn(8,548,464,60,c(false,'Get to work'),function()if a.person.energy<15 then a.err=c(false,'Rest first: you need 15 energy.')else C.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,c(false,'The run home'),b.todo and function()a.confirm(c(false,'Leave without doing the work?'),c(false,'They waited for you. Such a trip is hardly paid.'),l.home,c(false,'Leave'))end or l.home)
a.btn(244,616,228,62,c(false,'Look round the town'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if b.q then
local k,bO=l.spare(b),b.t0+b.plan/60
a.text(16,418,c(false,'Due ')..bM({clock=bO})..(bO>=24 and c(false,' tomorrow')or'')..(k>=0 and c(false,' · to spare: ')or c(false,' · late by: '))..bf(k),300,17)
else a.text(16,418,b.late>5 and c(false,'Late, min: ')..G(b.late)or b.late<-5 and c(false,'Early, min: ')..-G(b.late)or c(false,'On schedule'),220,17)end
if b.pax then a.text(b.q and 324 or 246,418,c(false,'On board: ')..b.pax,b.q and 142 or 220,17)elseif b.m=='lorry'then a.text(324,418,I(aY[b.back and b.g%#aY+1 or b.g]),142,17)end
local bz=b.m=='train'and a.year<1956
bp(16,440,b.m=='lorry'and c(false,'Load is whole')or b.m=='train'and c(false,'Order')or c(false,'Content'),b.load)bp(246,440,bz and c(false,'Steam')or c(false,'Fuel'),bz and b.st or b.fuel)
bp(16,460,c(false,'Tiredness'),b.z)a.line(14,482,466,482)local h=488
if b.msg and not b.fin then h=a.wrap(b.msg,h,444,19,3)+4 end
if b.broken and a.Fix then return a.Fix.panel(b,h,'run')end
if b.ev then
local s=aH[b.m][b.ev]h=a.wrap(I(s[1]),h,444,22,4)+8
for g=1,2 do a.btn(8,652+(g-1)*62,464,58,I(s[g+1][1]),function()l.answer(g)end)end
return
end
if b.fin then
local B=b.fin
if b.m=='train'then
h=a.wrap(c(false,'The platform is ahead. The train is ')..I(({{false,'light'},{false,'usual'},{false,'heavy'}})[B.w])..c(false,', the speed is ')..I(({{false,'low'},{false,'middling'},{false,'full'}})[B.s])..c(false,', the rails are ')..(B.wx>1 and c(false,'wet')or c(false,'dry'))..c(false,'. The heavier, faster and wetter, the earlier one brakes.'),h,444,24,5)+10
for g,k in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do a.btn(8,594+(g-1)*60,464,56,I(k),function()l.brake(g)end)end
else
h=a.wrap(c(false,'The strip is below. The wind blows ')..I(ck[B.w])..c(false,'. One lands into the wind: point the nose where it comes from.'),h,444,24,4)+10
h=586
for g,k in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do a.btn(8+(g-1)%2*236,h+W((g-1)/2)*62,228,56,I(k),function()l.land(g)end)end
a.btn(8,h+124,464,54,c(false,'Circle again · fuel -10'),function()l.land(5)end)
end
return
end
local n=bb(b)local m={}if n.hill>0 then m[#m+1]=c(false,'hills')end
if n.wood>0 then m[#m+1]=c(false,'forest')end
if n.water>0 then m[#m+1]=c(false,'water')end
if n.river and b.m~='plane'then m[#m+1]=c(false,'a bridge')end
if n.night then m[#m+1]=c(false,'night')end
if n.town and n.town~=l.here(b)then m[#m+1]=c(false,'the town of ')..r.title(r.Cities()[n.town])end
if b.q then h=a.wrap(c(false,'Weather: ')..ak.ahead(b.sky,b.i)..'.',h,410,21,2)end
if h<570 then h=a.wrap(c(false,'Ahead: ')..(m[1]and table.concat(m,', ')or c(false,'an even road'))..'.',h,410,21,1)+4 end
h=606
for g=1,3 do
local q=8+(g-1)*156
a.card(q,h,152,96,function()l.go(g)end)a.bold(q+4,h+8,I((b.m=='plane'and cf or cm)[g]),144,20,true)a.text(q+4,h+38,b.m=='plane'and(b.wind[g]>0 and c(false,'tail wind ')..b.wind[g]or b.wind[g]<0 and c(false,'head wind ')..-b.wind[g]or c(false,'calm'))or A(1,G(l.minutes(b,g)))..c(false,' min'),144,16,true)
a.text(q+4,h+66,c(false,'risk ')..l.risk(b,g)..'%',144,17,true)end
h=h+104
local F=b.q and 152 or 228
a.btn(8,h,F,56,c(false,'Stop'),l.halt)if bz then a.btn(b.q and 164 or 244,h,F,56,c(false,'Coal'),function()C.tx(function()b.st=b.st+26;b.z=b.z+4*(b.q or 1);if b.st>100 then b.st=70;a7(b,10);b.load=A(0,b.load-6);b.msg=c(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif b.m~='plane'then a.btn(b.q and 164 or 244,h,F,56,l.here(b)and c(false,'Petrol · $2')or c(false,'Petrol'),l.fill)end
if b.q then a.btn(320,h,152,56,c(false,'Drive on'),l.onward)end
a.Rules.mark('run',440,566)end
a.Rules.add('run',{false,'A run'},
{false,'Bring the vehicle to the town whole and by the hour set. You drive every square of the map.'},{false,'Choose a speed on every square. The weather is seen ahead: make up time on clear stretches, slow down on ice and in fog, where haste ends in a ditch. "To spare" tells whether a steady pace is enough. "Stop" takes off tiredness, towns sell petrol, a bus changes its riders. If you break down, mend it or pay a mechanic.'},
{false,'The pay depends on the hour and on the state of what you bring. Two hours late eats nearly all of it.'})C.reg('runs',{reset=function()l.cur,l.km,l.n,l.best,l.last,l.day,l.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=l.cur,km=l.km,n=l.n,b=l.best,r=l.rest}end,setExtra=function(q)l.cur,l.km,l.n,l.best,l.rest=q.c,q.km or 0,q.n or 0,q.b or 0,q.r or 0;local b=l.cur;if b and b.q and not b.plan then b.late=0;b.sky=nil;bA(b);b.i=1 end end,day_step=function()local b=l.cur;if b and b.at and(not aj.current or aj.current.cid~=b.h or aj.current.leaveUntil and w()>aj.current.leaveUntil)then l.cur=nil;a.Items.onHexEnter(a.hero)end end,
deal_cards=function(ac)if l.cur then ac[#ac+1]={c(false,'A run: go back to ')..r.title(r.Cities()[l.cur.h]),a.go('run')}elseif l.mode()and r.S(a.hero)==aj.current.cid then if l.mode()~='call'then ac[#ac+1]={c(false,'Take a run'),a.go('run')}elseif w()>=(l.rest or 0)and#l.offers()>0 then ac[#ac+1]={c(false,'A village is waiting for you'),a.go('run')}end end
end,screens={run=bk},})
end
