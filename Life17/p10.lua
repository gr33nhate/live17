return{[1]=function(S,b,bb,a,h,V,I,p)
return function(f,aj)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(-3807);return false end
local X,aI,aS=a.Jobs and a.Jobs.current,f.cash,f.rentDebt
if X then a.Jobs.quit();X.shiftsDone,X.owed,aI=0,0,f.cash end
local bj=a.noEvents;a.noEvents=true
local am=a.Week.newLedger(f)for Y=1,aj do
f.satiety=p(f.satiety,60);f.energy=p(f.energy,60);f.illness=0;f.health=p(f.health,45)am.stopReason=nil;f.cash,f.rentDebt=p(f.cash,aI),aS
if a.Week.passNight(am,'dorm')=='dead'then break end
end
a.noEvents=bj
if not f.alive then return''end
S.gainCraft(f,24,18);f.cash=p(f.cash,aI)+45;f.rentDebt=aS
f.stress=V((f.stress or 0)+28,0,100)local an,d='',I(100)local a0=I(100)<=25+S.craftLevel(f,24)/4
if d<=5 then f.alive=false;f.health=0;f.deathCause='violence';a.EduLaw.checkDeathBio();return b(-3808)
elseif d<=30 then f.health=p(20,f.health-30);an=b(-3809)end
if X and h.S(a.hero)==X.cid then a.Jobs.current=X;f.job,f.jobTitle=X.roleId,X.posTitle..' · '..(X.employer or'');an=an..b(-3810)end
f.vet={y=a.year,w=1,m=a0 and 1 or 0,live=1}bb.add(b(-3811)..an,true)return b(-3812)..an..(a0 and b(-3813)or'')..b(-3814)
end
end,
[2]=function(aN,b,k,as,a,h,I,P,p,v,q)
return function(aj)local c=h.S(a.hero)local ah=aj>7 and k.town(c)or c
k.from=nil
if ah and ah~=c then
k.from=c
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=h.cityHex(ah);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();h.updateRoutes()aN.onArrive(ah);if a.Store.swapActiveTown then a.Store.swapActiveTown(ah)end
a.log(b(-1008),b(-3990)..h.title(h.Cities()[ah])..'.')end
if aj>7 and a.Purse then a.Purse.seize()end
k.act,k.resp,k.guard,k.dig,k.total,k.served='quiet',15+v(25,(a.Under and a.Under.rank or 0)*10),50,0,aj,0
k.terms,k.asked,k.next=k.terms+1,-99,q()+8+I(4)as.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local g=a.Politics
if g then
for c,y in pairs(g.fame)do g.fame[c]=y<0 and y or P(y*0.45)end
if a.Mayor then a.Mayor.fall(b(-3991))end
end
for Y,C in ipairs(aN.contacts)do C.trust=p(5,P((C.trust or 14)*0.75))end
if k.terms<=2 then as.push(k.terms==2 and'jail_back'or'jail_first',{})else k.next=q()+3 end
end
end,
[3]=function(w,R,S,b,k,a,V,I,P,q)
return function()local f=a.person
local x=a.Code.board()-k.served
if x>0 then return false,k.kind=='death'and b(-3992)or b(-3993)..a.Code.span(x)..'.'end
if q()-k.asked<14 then return false,b(-3994)end
return w.tx(function()k.asked=q()local bf=V(k.guard-10+f.stats[5]*2+P(S.craftLevel(f,14)/3)-k.terms*8-(k.kills or 0)*12,3,92)
if I(100)<=bf then
R.prisonDays=1;k.kind,k.kill=nil,nil
a.err=b(-3995)else a.err=b(-3996)end
return true
end)end
end,
[4]=function(w,R,b,k,a,h,P,p,v)
return function(M)local f=a.person
return w.tx(function()k.e=nil
if M then
local aZ=R.prisonDays
R.prisonDays=0
local c=h.S(a.hero)or 1
local aF=R.openCase(c,b(-3997),200,v(25*365,aZ)+40+v(365,P(aZ/4)),10)aF.kills=k.kills;k.kind,k.kill,k.kills=nil,nil,nil
if a.Past then a.Past.add(b(-3998),true)end
a.err=b(-3999)a.screen=h.S(a.hero)and'place'or'map'else
k.dig=20;k.guard=p(0,k.guard-30)local aA=k.late(25);R.prisonDays=R.prisonDays+aA;k.total=k.total+aA;f.health=p(8,f.health-10)
a.err=b(-4000)..a.Code.span(aA)..'.';a.screen='prison'end
return true
end)end
end,
[5]=function(a8,w,R,b,k,z,a,h,v)
return function()local f=a.person
if not a.jailed()then a.screen=h.S(a.hero)and'place'or'map';return end
if k.e then a.screen='escape';return end
local n=R.prisonDays
a.header(b(-4006)..h.title(h.city(a.hero)),a.Code.left()..(k.terms>1 and b(-4007)..k.terms or''))a.bar(70,b(-7),f.health,100)a.bar(102,b(-545),f.stress or 0,100)
a.bar(134,b(-4008),k.resp,100)a.bar(166,b(-4009),k.guard,100)a.bold(16,202,b(-4010),448,19)for F,t in ipairs(a8)do
local e=230+(F-1)*60
local a2=k.act==t[1]a.card(8,e,464,55,function()w.tx(function()k.act=t[1]end)end)
if a2 then a.box(11,e+3,458,49);a.box(12,e+4,456,47)end
a.bold(20,e+5,(a2 and'● 'or'')..z(t[2])..(t[1]=='dig'and k.dig>0 and' · '..k.dig..'%'or''),440,19)a.text(20,e+30,z(t[3]),440,16)end
a.btn(8,598,110,56,b(-4011),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,b(-4012),function()a.Week.advanceTurn(v(7,n))end)a.btn(244,598,110,56,b(-4013),function()a.Week.advanceTurn(v(30,n))end)a.btn(362,598,110,56,n<365 and b(-4014)or b(-4015),function()a.Week.advanceTurn(v(365,n))end)
if k.dig>=100 then a.btn(8,660,149,56,b(-4016),function()a.confirm(b(-4017),b(-4018),k.escape,b(-4019))end)
else a.btn(8,660,149,56,b(-4020),function()local M,G=k.parole();if not M then a.err=G end end)end
a.btn(165,660,150,56,b(-4021),a.go('plea'))a.btn(323,660,149,56,b(-4022),a.go('menu'))a.text(16,728,b(-4023),448,17)
a.text(16,750,b(-4024),448,17)end
end,
[6]=function(b,j,o,a,q)
return function(c)local f=a.person
local aE=a.Past and a.Past.hero(f)or 0
local ac=aE>0 and 35 or 45
local bg=not(f.traits and f.traits.record)or q()-(a.Past and a.Past.freed or 0)>=1095
return{{b(-4032),(f.edu or 1)>=2},{b(-4033)..o.getFame(c)..b(-466)..ac,o.getFame(c)>=ac},{b(-4034)..(aE>0 and b(-4035)or''),aE>0 or(f.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b(-4036),f.housing~='none'and f.homeCid==c},{b(-4037),bg},{b(-4038),not(a.EduLaw and a.EduLaw.legalCase)},
{b(-4039)..a.dollars(j.deposit(c)),f.cash>=j.deposit(c)},}end
end,
[7]=function(w,az,b,j,o,a,h,q)
return function(c)for Y,C in ipairs(j.checks(c))do if not C[2]then return false,b(-4040)..C[1]..'.'end end
if o.mayorCid>0 then return false,b(-865)end
if q()-o.lastRunDay<182 then return false,b(-866)..(182-q()+o.lastRunDay)..b(-867)end
return w.tx(function()local f=a.person
f.cash=f.cash-j.deposit(c)o.lastRunDay=q()j.camp={cid=c,day=q()+28,pts=0,deb=q()+12}
a.log(b(-873),b(-4041)..az.mayor(h.Cities()[c])..'.')return true
end)end
end,
[8]=function(b,j,aO,o,as,a,h,I,P,p,v,q)
return function(f,c,am)local i=j.mood(c)if o.approval[c]>65 then i=i-1 end
if h.S(a.hero)~=c then j.away=j.away+1;if j.away>=2 then i=i-4 end else j.away=0 end
if j.debt>0 then j.debt=p(0,j.debt-(j.debtWk or 1));if j.debt==0 then j.debtWk=nil end end
j.susp=p(0,j.susp-1)if j.susp>8 and I(100)<=j.susp/3+v(10,j.took/o.base(c)*20)then
local aq=j.took
a.Purse.owe(c,aq)local aF=a.EduLaw.openCase(c,aq>0 and b(-4126)or b(-4127),120+P(v(aq,4000000)/4),a.Purse.term(c,aq),7);if a.Code.grand(c,aq)then aF.grand=1 end
if am then am.stopReason=b(-4128)end
j.susp=0
return 0
end
if q()>=j.next and h.S(a.hero)==c and o.mayorCid==c then
local l=aO[I(#aO)]if l~=j.last and as.push(l,{c=c})then j.last=l;j.next=q()+12+I(12)end
end
return i
end
end,
[9]=function(w,S,b,ba,j,o,z,a,h,I,bl,P,p,v,q)
return function()local c=o.mayorCid
local f=a.person
if c<=0 or h.S(a.hero)~=c then a.screen='politics';return end
local s=h.Cities()[c]local bz,aL,aQ=o.ensureCityGov(c)local bv,bx,a1=o.cityBudgetNumbers(c)
local function N(W)return function()local M,G=W();if not M then a.err=G or b(-2829)end end end
a.header(b(-4129)..h.title(s),b(-3094)..a.Purse.short(aL)..b(-3095)..aQ..'%')
a.tabs({b(-4130),b(-4131),b(-4132),b(-4133)})if a.filter==1 then
local e=206
for Y,_ in ipairs(ba)do
local a_,bk=j.level(c,_[1]),bl(s,_)a.bold(14,e+4,z(_[2]),226,19)if bk then
for l=1,6 do local H=14+(l-1)*26;if a_>=l*25 then a.ink(H,e+33,22,12)else a.box(H,e+33,22,12)end end
a.text(176,e+29,a_..'%',50,18)a.bold(222,e+28,a.Purse.short(j.cost(c,_)),92,18,true)a.hit(8,e,306,56,function()a.Purse.go('line',_[1])end,z(_[2]))a.btn(318,e+4,74,48,'-',N(function()return j.change(c,_[1],-25)end))a.btn(398,e+4,74,48,'+',N(function()return j.change(c,_[1],25)end))
else
a.text(14,e+30,b(-4134),296,16)a.btn(318,e+4,154,48,b(-4135),function()a.filter=2 end)end
a.line(14,e+57,466,e+57)e=e+61
end
a.bold(14,e+12,b(-4136)..bz..'%',226,20)
a.btn(244,e+4,110,48,'-2%',N(function()return o.adjustTax(c,-2)end))a.btn(362,e+4,110,48,'+2%',N(function()return o.adjustTax(c,2)end))e=e+60
a.text(14,e,b(-905)..a.Purse.short(bv)..b(-906)..a.Purse.short(bx)..b(-4137)..(a1>=0 and'+'or'')..a.Purse.short(a1)..b(-369),452,18)
local aH=j.mood(c)a.wrap(b(-4138)..(aH==0 and'0'or(aH>0 and'+'or'')..string.format('%.1f',aH))..b(-4139),e+26,444,22,3)
elseif a.filter==2 then
local e=206
local Z,t,x=a.Town.menu(c,0,7,606)local a5=a.Town.site(c)for d=t,x do
local G=Z[d]local m=G[1]local aV=type(m)=='number'and(s.services[m]or s.business[m])local av,ay=0,nil
for Y,u in pairs(a.Town.own[c]or{})do if u.k=='m'and u.s==tostring(m)then if u.w then ay=v(ay or 99,u.w)else av=av+1 end end end
local aW=m=='park'and av+((s.class or 1)>=2 and not(a.Works.gone[c]or{})['park:1']and 1 or 0)or p(aV and aV.open or 0,av)a.bold(14,e+3,z(G[2]),300,19)a.text(14,e+28,(ay and(b(-4140)..ay)or(aW>0 and b(-4141)..aW or b(-4142)))..' · '..a.Town.effect(c,G),316,16)
local aw=a5 and a.Works.plan(c,a5,'build',tostring(m),'city')a.btn(336,e+2,136,48,aw and a.Purse.short(a.Works.usual(c,aw))or b(-4143),function()if aw then a.Works.tender(aw)else a.err=b(-4144)end
end)a.line(14,e+53,466,e+53)e=e+56
end
a.btn(8,664,228,56,b(-4145),function()a.Town.show(c)end)a.btn(244,664,228,56,b(-4146),function()a.Town.cid=c;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b(-908),aQ,100)a.text(16,246,b(-4147)..o.termWeeksLeft..b(-4148)..o.mayorSalary()..b(-4149)..(j.terms+1)..b(-1745),448,17)
local e=276
local function x(br,W)a.btn(8,e,464,54,br,W);e=e+60 end
x(b(-4150),N(function()if q()-j.meet<7 then return false,b(-4151)end
if not a.Week.spend(180)then return false,a.err end
return w.tx(function()j.meet=q();o.changeApproval(c,4);S.gainCraft(f,16,2);f.stress=v(100,(f.stress or 0)+5);a.err=b(-4152);return true end)
end))x(b(-4153),N(function()if q()-j.grant<90 then return false,b(-4154)..(90-q()+j.grant)..b(-3840)end
if not a.Week.spend(120)then return false,a.err end
return w.tx(function()j.grant=q()local M=I(100)<=35+P(S.craftLevel(f,16)/2)+f.stats[5]*2
local i=o.big(c,120+(s.class or 1)*110)if M then o.treasury[c]=aL+i;a.err=b(-4155)..a.dollars(i)..'.'else a.err=b(-4156)end
return true
end)end))x(j.debt>0 and b(-4157)..a.dollars(j.debt)or b(-4158)..a.dollars(o.big(c,600)),N(function()if j.debt>0 then return false,b(-4159)..a.dollars(j.debtWk or 1)..b(-3264)end
return w.tx(function()j.debt,j.debtWk=o.big(c,690),o.big(c,24);o.treasury[c]=aL+o.big(c,600);a.err=b(-4160)..a.dollars(j.debtWk)..b(-4161);return true end)
end))a.btn(8,e,228,54,b(-4162),function()a.Purse.go('steal')end)a.btn(244,e,228,54,b(-4163),function()a.Purse.go('flee')end);e=e+60
a.btn(8,e,228,54,b(-927),function()a.Purse.go('gift')end)
a.btn(244,e,228,54,b(-4164),function()a.confirm(b(-4165),b(-4166),function()w.tx(function()j.fall(b(-4167));a.screen='politics';return true end)end,b(-4168))
end);e=e+60
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+6,444,22,3)end
a.wrap(b(-4169),p(e+6,660),444,21,3)
else
local n=s.d
local e=212
local function ax(i,ab)a.bold(16,e,i,170,19);for l=1,10 do local H=190+(l-1)*22;if l<=ab then a.ink(H,e+4,18,14)else a.box(H,e+4,18,14)end end;a.bold(416,e,tostring(ab),50,20,true);e=e+36 end
ax(b(-4170),n.care);ax(b(-87),n.clean);ax(b(-4171),n.safe);ax(b(-4029),n.road)
e=e+6
local function ao(t,x)a.text(16,e,t,270,18);a.bold(280,e,tostring(x),186,19,true);e=e+30 end
ao(b(-2964),a.num(n.pop));ao(b(-2969),a.num(n.seek));ao(b(-4172),a.num(n.poor));ao(b(-2988),a.num(s.firms))
ao(b(-4173),a.num(n.births)..' / '..a.num(n.deaths))local K,D=a.Past.ruinText(c)if K then e=a.wrap(b(-4174)..K..'.',e+4,444,22,2)end
a.btn(8,648,228,60,b(-4175),function()a.Town.show(c)end)
a.btn(244,648,228,60,b(-4176),function()a.Town.cid=c;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
end,
[10]=function(az,E,at)
return function(c,F,bt)local u=E.plan(c)[F]local K={k='lot',c=bt}if u.t=='obj'then K.b,K.bk='bld',u.k
elseif u.t=='park'or u.t=='church'or u.t=='bank'or u.t=='club'then K.b,K.bk='bld',u.t
elseif u.t=='own'and u.o.k=='m'then K.b,K.bk='bld',tonumber(u.o.s)or u.o.s
elseif u.t=='own'and u.o.k=='clear'then K.b=nil
elseif u.t=='free'then K.b=nil
elseif E.LAND[u.t]then K.b=u.t
else return false end
at.drop(c,u)E.own[c]=E.own[c]or{}E.own[c][F]=K
E.touch();az.refresh()return true
end
end,
[11]=function(w,J,E,a,h,at,p,T)
return function(c,F)local u=E.plan(c)[F]local d=u.t=='own'and u.o
if not d or d.k~='firm'then return false end
local y,i=at.firm(d.f)if not y then return false end
return w.tx(function()if(y.acqK or 0)>0 then at.drop(c,{t='obj',k=y.acqK,u=y.acqU})end
local bw=J.retail(y)J.closeAndSellFirm(i)E.own[c][F]={k='lot',b='bld',bk=bw and 19 or 13,c=p((E.own[c][F]or{}).c or 0,T(E.land(c,F)+(a.Items.homePrice(h.Cities()[c])or 400)*0.3))}for L,r in pairs(E.own[c])do if r.f==y.id and r.k~='lot'then E.own[c][L]={k='lot',b='bld',bk=13,c=p(r.c or 0,20)}end end
E.touch()return true
end)end
end,
[12]=function(w,b,g,o,a,h,I,bi,bm,O,aG,p,v,q,T,ae,a4,by)
return function(c,d,i)local f=a.person
if f.cash<i then return false,b(-1273)..a.dollars(i-f.cash)..'.'end
if q()-bi(c,d)<60 then return false,b(-4183)end
if(d.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return w.tx(function()local aa,ac=ae(c,d),g.need(c,d)
d.n=(d.n or 0)+1
if not by(c,d)then
aG(c,d,0);a4(c,d)o.addFame(c,-5)if I(100)<=20+g.law(c)*5 then
a.EduLaw.openCase(c,b(-4184),T(v(i,400)/2),15,7)g.msg=O(d)and aa..b(-4185)
or aa..b(-4186)else g.msg=aa..b(-4187)end
a.log(O(d)and b(-2754)or b(-4188),b(-4189))return true
end
if i<ac then
aG(c,d,1)if d.n>=4 or i<ac*0.2 and d.n>=2 then
a4(c,d)g.msg=aa..b(-4190)
else
d.say=i<ac*0.35 and b(-4191)or i<ac*0.7 and b(-4192)
or b(-4193)end
return true
end
f.cash=f.cash-i
aG(c,d,1)if d.k=='plot'then g.take(c,d.i,i)elseif d.k=='permit'then g.perm[g.key(c,d.f,d.b)]={t=q()+180,d=d.d};if g.app and g.app.c==c then g.app=nil end
elseif d.k=='case'then a.EduLaw.legalCase=nil
elseif d.k=='roof'then g.roof[c]={e=g.epoch(c),t=q()+180}elseif O(d)then local ap=a.Street.get();ap.cop[c]=g.chiefEra(c);local aY=h.Cities()[c].country;ap.heat[aY]=p(0,(ap.heat[aY]or 0)-20)end
g.trail[#g.trail+1]={c=c,s=i,r=bm(c,d,i),w=12,h=O(d)and 1 or nil}g.msg=aa..(d.k=='plot'and b(-4194)
or d.k=='permit'and b(-4195)or d.k=='roof'and b(-4196)
or O(d)and b(-4197)..a.dollars(g.chiefFee(c))..'.'
or b(-4198))a.log(O(d)and b(-2754)or b(-4188),(O(d)and b(-4199)or b(-4200))..a.dollars(i)..'.')
return true
end)end
end,
[13]=function(w,b,g,o,E,a,h,V,O,bq,p,ae)
return function()local c,d,f=h.S(a.hero),g.deal,a.person
if not c or not d or o.mayorCid==c and not O(d)or d.k=='case'and not a.EduLaw.legalCase and not g.msg then a.screen=c and'place'or'map';return end
local s=h.Cities()[c]local au=d.back or d.k=='plot'and'town'or d.k=='permit'and'permit'or'place'a.header(b(-4202),h.title(s))local aa,l=ae(c,d),bq(c,d)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=aa,cid=c,craftId=O(d)and 24 or 16,slot=O(d)and 71 or 70},nil)
a.bold(136,78,(O(d)and b(-4203)or b(-4204))..aa,334,20)a.text(136,108,l==nil and b(-4205)or l and b(-4206)or b(-4207),334,17)
a.text(136,134,b(-4208)..g.lawWord(c),334,17)a.text(136,160,b(-4209)..s.d.safe..'/10 · '..b(-3065)..a.dollars(f.cash),334,17)if g.msg then
local e=a.wrap(g.msg,216,444,27)
a.btn(8,p(380,e+24),464,68,b(-1454),function()g.msg,g.deal=nil,nil;a.screen=d.k=='permit'and not d.back and'business'or au end)a.bottom(function()g.msg,g.deal=nil,nil;a.screen=au end)return
end
if O(d)and g.paid(c)then
a.wrap(b(-4210)..a.dollars(g.chiefFee(c))..'.',216,444,27)
a.btn(8,400,464,62,b(-4211),function()w.tx(function()a.Street.get().cop[c]=nil;return true end)end)a.bottom(a.go(au));return
end
local bB=d.k=='plot'and b(-4212)..E.nameOf(c,d.i)or d.k=='case'and b(-4213)..a.lower(a.EduLaw.legalCase.charge)
or d.k=='permit'and b(-4214)..g.title(d.f,d.b)or d.k=='roof'and(g.roofed(c)and b(-4215)..g.roofed(c)..b(-4216)or b(-4217))
or b(-4218)local e=a.wrap(d.say or bB..'.',208,444,24,3)local t,x=a.Odds.guess(g.need(c,d),c*83+(O(d)and 1 or 2))
e=a.wrap(t and l~=false and b(-4219)..a.dollars(t)..b(-4220)..a.dollars(x)..'.'or b(-4221),p(e+4,262),444,21,2)
local function N(W)return function()local M,G=W();if not M then a.err=G or b(-2829)end end end
e=p(e+6,312)if l==nil then a.btn(8,e,464,52,b(-4222),N(function()return g.ask(c,d)end))end
d.sum=V(d.sum or 50,5,p(5,f.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(d.sum),448,30,true)local bA=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 5
for L=0,2 do local i=bA*({1,5,20})[L+1]a.btn(8+L*156,428,152,50,'+'..i,function()d.sum=d.sum+i end)
a.btn(8+L*156,482,152,50,'-'..i,function()d.sum=p(5,d.sum-i)end)end
a.btn(8,540,464,64,b(-4223)..a.dollars(d.sum),function()if(d.n or 0)>0 then N(function()return g.offer(c,d,d.sum)end)();return end
a.confirm(b(-4224),a.dollars(d.sum)..b(-4225),N(function()return g.offer(c,d,d.sum)end),b(-4226))
end)a.wrap(b(-4227),612,444,21,4)
a.bottom(a.go(au))end
end,
[14]=function(o,bc,E,a,h,V,p,v,T)
return function(c,y,x,n,aB)local s=h.Cities()[c]local C,i=s.class or 1,E.districts(s)local ai,aT=n==1 and i>1,n==i and i>1 or i==1
local ak=s.d or{}local bu=(ak.poor or 0)/p(1,ak.pop or 1)
local bp=(ak.seek or 0)/p(1,(ak.seek or 0)+(ak.work or 0))local D={}local function A(ab,aK,aC)ab=T(ab);if ab~=0 then D[#D+1]={ab,aK,aC}end;return ab end
local m=62
m=m+A(-bc[x]*(y==3 and 6 or 11)*(ai and 1.7 or aT and 0.6 or 1)*(aB and 0.4 or 1),'дым и грохот','smoke and noise')
m=m+A(-(C-1)*(ai and 13 or aT and 2 or 6),ai and'центр богатого города'or'город небедный',ai and'the centre of a rich town'or'the town is not poor')m=m+A(v(26,bu*45),'городу нужны деньги','the town needs money')m=m+A(v(24,bp*170),'людям нужна работа','people need jobs')
local aJ=a.Ward.info(c,n).wealth
if i>1 then m=m+A((5-aJ)*2,aJ>5 and'район богатый'or'район бедный',aJ>5 and'a rich district'or'a poor district')end
if ai and C>=2 then m=m+A(-10,'жители центра напишут жалобу','the centre will complain')end
m=m+A(v(8,o.getFame(c)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then m=m+A(-12,'у вас судимость','you have a record')end
table.sort(D,function(H,e)return math.abs(H[1])>math.abs(e[1])end)return V(m,2,97),D
end
end,
[15]=function(w,b,g,a,I,q)
return function(c,y,x,n,aB)local f,i=a.person,g.fee(c)if g.app then return false,b(-4228)end
local l=g.key(c,y,x)if(g.deny[l..':'..n]or 0)>q()then return false,b(-4229)..(g.deny[l..':'..n]-q())..b(-4230)end
if f.cash<i then return false,b(-1073)..a.dollars(i)..'.'end
if not a.Week.spend(60)then return false,a.err end
return w.tx(function()f.cash=f.cash-i
g.app={c=c,f=y,b=x,d=n,k=aB and 1 or nil,t=q()+6+I(9)}a.log(b(-4231),b(-4232)..g.title(y,x)..'.')return true
end)end
end,
[16]=function(J,b,g,a)
return function(c,y,x)local H=g.granted(c,y,x)if not H then return false,b(-4237)end
local aD=H.k and g.filterCost(y)or 0
if a.person.cash<J.FORMATS[y][4]+J.start(y)+aD then return false,b(-1073)..a.dollars(J.FORMATS[y][4]+J.start(y)+aD)..'.'end
local M,r=J.openNew(c,y,J.start(y),nil,false,x)if not M then return false,r end
a.person.cash=a.person.cash-aD
g.perm[g.key(c,y,x)]=nil
g.settle(J.firms[#J.firms],H)return true
end
end,
[17]=function(w,J,b,g,o,E,a,h,V,P,p,v,q)
return function()local c,d=h.S(a.hero),g.pick
local s=c and h.Cities()[c]if not s or s.ghost or not d then a.screen='business';return end
local i=E.districts(s)d.d=V(d.d or i,1,i)local U=J.chosenBranch or 1
a.header(b(-4238),g.title(d.f,U))local t=g.app
if t then
a.wrap(b(-4239)..g.title(t.f,t.b)..', '..h.title(h.Cities()[t.c])..b(-4240)..p(1,t.t-q())..'.',90,444,28)
if t.c==c and o.mayorCid~=c then a.btn(8,230,464,62,b(-4241),function()g.go({k='permit',f=t.f,b=t.b,d=t.d})end)end
a.btn(8,304,464,62,b(-4242),function()w.tx(function()g.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local H=g.granted(c,d.f,U)if H then
a.wrap(b(-4243)..a.Ward.name(c,H.d or 1)..b(-4244)..H.t-q()..b(-4245)..(H.k and b(-4246)..a.dollars(g.filterCost(d.f))..'.'or''),90,444,27)
local aU=J.FORMATS[d.f][4]+J.start(d.f)+(H.k and g.filterCost(d.f)or 0)a.btn(8,260,464,70,b(-4247)..a.dollars(J.FORMATS[d.f][4]+J.start(d.f)+(H.k and g.filterCost(d.f)or 0)),function()if a.person.cash<aU then J.credit(aU,a.upper(g.title(d.f,U)),function()return g.open(c,d.f,U)end);return end
local M,G=g.open(c,d.f,U)if M then a.screen='business';a.filter=1;a.navFilter=true else a.err=G end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b(-4248),448,20)local A=P(464/i)for l=1,i do
a.btn(8+(l-1)*A,102,A-4,54,i==1 and b(-4249)or a.Ward.name(c,l),function()d.d=l end)
if l==d.d then a.ink(14+(l-1)*A,148,A-16,5)end
end
a.btn(8,166,464,54,(d.k and'● 'or'○ ')..b(-4250)..a.dollars(g.filterCost(d.f)),function()d.k=not d.k end)local C,D=g.chance(c,d.f,U,d.d,d.k)a.bar(236,b(-4251),C,100)
local e=280
for l=1,v(5,#D)do a.bold(16,e,(D[l][1]>0 and'+'or'')..D[l][1],60,19);a.text(80,e,b(D[l][2],D[l][3]),384,19);e=e+28 end
e=432
local function N(W)return function()local M,G=W();if not M then a.err=G or b(-2829)end end end
a.btn(8,e,464,62,b(-4252)..a.dollars(g.fee(c)),N(function()return g.file(c,d.f,U,d.d,d.k)end))if o.mayorCid==c then
a.btn(8,e+72,464,62,b(-4253),function()
a.confirm(b(-4254),b(-4255),function()g.sign(c,d.f,U,d.d)end,b(-4256))
end)else a.btn(8,e+72,464,62,b(-4241),function()g.go({k='permit',f=d.f,b=U,d=d.d})end)end
a.wrap(b(-4257),e+148,444,23,4)
a.bottom(a.go('business'))end
end,
[18]=function(w,b,j,g,o,be,z,a,p)
return function()local u=g.office()if not u then a.screen='deals';return end
local c=u=='mayor'and o.mayorCid or g.clerk().cid
a.header(b(-4311),u=='mayor'and b(-3001)or g.clerk().posTitle)local e=78
for Y,m in ipairs(be)do
a.card(8,e,464,124,function()w.tx(function()g.st=m[1];return true end)end)if g.st==m[1]then a.box(11,e+3,458,118)end
a.bold(20,e+10,(g.st==m[1]and'● 'or'○ ')..z(m[2])..(m[1]=='take'and' · +'..a.dollars(g.income(c))..b(-369)or''),430,21)a.wrap(z(m[3]),e+42,432,23,3)e=e+134
end
local n=u=='mayor'and j.susp or g.dirt
a.bar(e+6,b(-4312),n,100)a.wrap((g.st=='honest'and u=='clerk'and b(-4313)..p(1,12-g.honor)..'. 'or'')
..b(-4208)..g.lawWord(c)..b(-4314),e+46,444,24,3)a.bottom(a.go('deals'))end
end,
[19]=function(Q,w,B,R,b,z,a,h,I,ag,p,q)
return function(l)local f,c=a.person,h.S(a.hero)local r,F=B.find(f,l)if not r or not c then return false end
if ag(r)then return false,b(-4347)end
local ap,bs=R.localClinicState(c)if ap~='open'then return false,bs end
local i=B.price(l,r.s)if f.cash<i then return false,b(-1073)..a.dollars(i)..'.'end
if not a.Week.spend(240)then return false,a.err end
return w.tx(function()f.cash=f.cash-i
local aR,bo,bh=B.odds(l,r.s)local K=I(100)if K<=bh then B.die(l,b(-4348));return true end
if Q[l][5]then f.energy=p(5,f.energy-40)end
local d=I(100)if d<=aR then table.remove(f.ail,F);B.msg=z(Q[l][1])..b(-4349)elseif d<=aR+bo then r.h=q()+182;r.s=p(1,r.s-1);B.msg=z(Q[l][1])..b(-4350)
else r.f=q();B.msg=z(Q[l][1])..b(-4351)end
a.log(b(-615),B.msg)return true
end)end
end,
[20]=function(Q,B,b,z,a,h,ag,v)
return function(f)local D,m={},0
local function A(i,aK,aC)if i>=0.1 then m=m+i;D[#D+1]={i,b(aK,aC)}end end
A(B.ageRisk(f),'возраст','age')
for Y,r in ipairs(f.ail or{})do
if r.v or r.s>=2 then local n=Q[r.k];if n[3]>0 and not ag(r)then A(r.s==3 and v(90,n[3]*40)or r.s==2 and n[3]*9 or n[3]*2.5,a.lower(z(n[1])),a.lower(z(n[1])))end end
end
local L,s=a.Jobs and a.Jobs.current,h.city(a.hero)if L and(L.load or 1)>=2 then A((L.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(f.health or 80)<40 then A((40-f.health)*0.8,'слабое здоровье','poor health')end
if(f.illness or 0)>=2 then A(f.illness*12,'тяжёлая болезнь','a serious illness')end
if(f.satiety or 60)<20 then A(15,'голод','hunger')end
if f.housing=='none'and not f.tent then A(4,'ночёвки на улице','nights in the open')end
if s and s.d and s.d.safe and s.d.safe<=4 then A((5-s.d.safe)*0.22,'опасный город','a dangerous town')end
A(0.6,'случай','chance')table.sort(D,function(H,e)return H[1]>e[1]end)return v(99,m),D
end
end,
[21]=function(Q,B,S,a9,b,bd,z,a,h,ag,v,q,T)
return function()local f=a.person
local K,D=B.risk(f)a.header(b(-7),a.years(S.age(f))..b(-4448)..S.healthCap(f))a.bar(76,b(-7),f.health,100)a.bold(16,108,b(-4449)..(K<1 and'<1'or tostring(T(K)))..'%',448,22)
local m=''for l=1,v(4,#D)do m=m..(l>1 and', 'or'')..D[l][2]..' '..(D[l][1]<1 and'<1'or tostring(T(D[l][1])))end
local e=a.wrap(b(-4450)..m..'.',138,444,22,2)+6
a.line(14,e,466,e);e=e+8
local function N(W)return function()local M,G=W();if not M then a.err=G or b(-2829)else a.err=B.msg end;B.msg=nil end end
if(f.illness or 0)>0 then
a.card(8,e,464,58,a.go('clinic'));a.bold(18,e+6,S.illName(f.illness),420,19);a.text(18,e+32,b(-4451),420,16);a.bold(446,e+12,'›',22,26);e=e+64
end
if f.inj then
a.card(8,e,464,58);a.bold(18,e+6,z(a9[f.inj.k][1]),300,19);a.text(18,e+32,b(-4452)..f.inj.w..(f.inj.c and b(-4453)or''),310,16)if not f.inj.c then a.btn(344,e+6,122,46,b(-4454),N(B.heal))end
e=e+64
end
if a.Maim and h.S(a.hero)then local ar=a.Maim.rows(f,e);if B.msg then a.err=B.msg;B.msg=nil end;e=ar end
local ae=0
for Y,r in ipairs(f.ail or{})do
if(r.v or r.s>=2)and e<540 then
ae=ae+1
a.card(8,e,464,58);a.bold(18,e+6,z(Q[r.k][1])..' · '..z(bd[r.s]),320,18)
a.text(18,e+32,ag(r)and b(-4455)..r.h-q()or z(Q[r.k][2]),320,16)if not ag(r)then
a.btn(344,e+6,122,46,b(-4456),function()local C,bn,n=B.odds(r.k,r.s)a.confirm(z(Q[r.k][1]),a.upper(z(Q[r.k][6]))..', '..a.dollars(B.price(r.k,r.s))..b(-4457)..C..b(-4458)..v(100-C,bn)..'%'..(n>0 and b(-4459)..n..'%'or'')..'.',N(function()return B.treat(r.k)end),b(-4460))
end)end
e=e+64
end
end
if ae==0 and not f.inj and(f.illness or 0)==0 then e=a.wrap(b(-4461),e+6,444,24)+8 end
a.btn(8,610,228,62,b(-4462),N(B.exam))a.btn(244,610,228,62,b(-4025),a.go('clinic'))if f.exam then a.text(16,582,b(-4463)..q()-f.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
end,
[22]=function(a,h,aP,p,T)
return function(c,G)
local s,Z=h.Cities()[c],{}if G=='plane'then
local aM,ar=h.xy(s.cells[1])for aX,C in ipairs(h.Cities())do if aX~=c and not C.ghost and(C.air or C.class>=3)then
local a6,a7=h.xy(C.cells[1]);local n=p(aP(aM-a6),aP(ar-a7));local ad={}for l=0,n do ad[l+1]=1+T(aM+(a6-aM)*l/n)+T(ar+(a7-ar)*l/n)*a.cols end
if n>=4 then Z[#Z+1]={aX,n,ad}end
end end
else
local af,d,l,al={},{},1,{}for Y,C in ipairs(s.cells)do af[C]=0;al[C]=0;d[#d+1]=C end
if s.stop and not af[s.stop]then af[s.stop]=0;al[s.stop]=0;d[#d+1]=s.stop end
local a3={[c]=true}while l<=#d do
local F=d[l];l=l+1
local m=h.S(F)if m and not a3[m]and not h.Cities()[m].ghost and(G~='train'or h.Cities()[m].station)then
a3[m]=true
local ad,t={},F
while t and t~=0 do table.insert(ad,1,t);t=af[t]end
if#ad>=3 then Z[#Z+1]={m,#ad-1,ad}end
end
if al[F]<60 then for n=1,6 do
local L=h.near(F,n)if L and not af[L]and(G=='train'and h.railed(F,L)or G~='train'and h.road(F,L))then af[L]=F;al[L]=al[F]+1;d[#d+1]=L end
end end
end
end
table.sort(Z,function(t,x)if t[2]~=x[2]then return t[2]<x[2]end;return t[1]<x[1]end)
return Z
end
end}