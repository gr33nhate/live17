local C=L17
do
local a=C.V
local aa,B,v,M,Q=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b,am=a.L,a.roll
local t,au,L,x,aI,ay,b8,ax=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local w=x.dice
local function K(U)return b(U[1],U[2])end
local function u()return a.elapsed or 0 end
local i={}a.Owner=i
local function bq()return{o={},j={},v={},gone={}}end
local m=bq()function i.get()return m end
local ck={{false,'greedy: loves figures'},{false,'stubborn: it was his grandfather\'s'},{false,'kind: listens to people'},{false,'timid: afraid of the dark'}}
local cc={{false,'Zachary'},{false,'Simon'},{false,'Ignatius'},{false,'Matthew'},{false,'Gleb'},{false,'Timur'},{false,'Stephen'},{false,'Macarius'}}local ca={{false,'Barbara'},{false,'Lydia'},{false,'Tamara'},{false,'Agatha'},{false,'Pauline'},{false,'Raisa'},{false,'Zinaida'},{false,'Glafira'}}
local function bH(g,b4,aw)local h=am(g*97+b4,951+aw,960)local aA=h%5<2
local aM=au.mayor({originId=h}):match('%S+$')or''local ae=K((aA and ca or cc)[h%8+1])..' '..a.Family.surname(aM,aA)return{cid=g,name=ae,trust=ay.findTrust(g,ae),role='',fem=aA,age=30+h%41,slot=6+b4%50,tr=h%6+1,tm=aa(h/8)%4+1,craftId=9}
end
local function cG(l,o)return l.t=='obj'and l.k..':'..l.u or'h'..o end
local function cO(l)return l.t=='hall'or l.t=='obj'and(l.k>=5 and l.k<=8 or l.k==14)end
local function c8(g,o,l)if l.t=='own'then return(l.o.k=='m'or l.o.k=='clear')and not l.o.w and'm'or nil end
if l.t=='obj'then return au.private(l.k)and'p'or'm'end
if l.t=='hall'or l.t=='park'then return'm'end
if l.t=='house'or l.t=='bank'or l.t=='club'or l.t=='church'then return'p'end
if l.t=='free'then return am(g*31+o,955,2)==1 and'm'or'p'end
if L.LAND[l.t]then return am(g*31+o,955,3)==1 and'm'or'p'end
end
function i.vacant(g)return v(0,(m.v[g]or 0)-u())end
function i.gone(ae)return v(0,(m.gone[ae]or 0)-u())end
function i.bury(ae)m.gone[ae]=u()+7 end
local bL={bank={false,'the bank manager'},club={false,'runs the club'},church={false,'the dean'},field={false,'owns the allotments'},wood={false,'owns the grove'},ruin={false,'heir to the ruins'},free={false,'owns the plot'},house={false,'owns the house'}}
function i.mayor(g)local E=t.Cities()[g]if not E or E.ghost or a.Politics.mayorCid==g then return nil end
local e=a.Power.epoch(g);local ag=g..':mayor';local s=m.o[ag]or{}local d=bH(g,4000,e)local ae=au.mayor(E,true)d.name,d.fem,d.trust,d.craftId,d.slot=ae,false,ay.findTrust(g,ae),16,61
d.key,d.s,d.town,d.gone=ag,s,true,i.vacant(g)d.role,d.place,d.trait=b(false,'mayor of the town'),b(false,'Town Hall'),a.Power.known(g)==nil and b(false,'takes bribes or not: unknown')or a.Power.known(g)and b(false,'takes bribes')or b(false,'takes no bribes')
return d
end
function i.of(g,o)local l=L.plan(g)[o];local as=l and c8(g,o,l)if not as or t.Cities()[g].ghost then return nil end
local d
if as=='m'then
d=i.mayor(g);if not d then return nil end
local ag=g..':t'..o;d.deal=m.o[ag]or{};d.dealKey=ag
else
local ag=g..':'..cG(l,o);local s=m.o[ag]or{}
d=bH(g,l.t=='obj'and l.k*40+l.u or 2000+o,s.g or 0)d.key,d.s,d.deal,d.dealKey,d.gone=ag,s,s,ag,v(0,(s.v or 0)-u())d.role=bL[l.t]and K(bL[l.t])or b(false,'owner: ')..a.lower(au.placeName(l.k))d.place,d.trait=b(false,'At home'),K(ck[d.tm]);if l.t~='obj'then d.craftId=am(g+o,952,8)end
end
d.i,d.o,d.never=o,l,cO(l)return d
end
local function a1(d)m.o[d.key]=d.s;if d.dealKey then m.o[d.dealKey]=d.deal end;return d.s end
local cq=a.Market.homes
function i.notice(g)local af,ar,W={},{},L.plan(g)for j,h in ipairs(cq(g))do
local s=am(g*7+h.tp,953+aa(u()/28),W.n)for r=0,W.n-1 do local o=(s+r*5-1)%W.n+1;if not ar[o]and W[o].t=='house'and not(L.own[g]or{})[o]then ar[o]=h;h.at=o;break end end
end
for o=1,W.n do local l=W[o];if l.t=='obj'and au.private(l.k)and am(g*19+o,954+aa(u()/56),5)==1 then ar[o]=true;af[#af+1]=o end end
return ar,af
end
function a.Market.homes(g)local af={}for _,h in pairs(i.notice(g))do if h~=true then af[#af+1]=h end end
table.sort(af,function(k,A)return k.price<A.price or k.price==A.price and k.tp<A.tp end)return af
end
function i.ad(d)return d.o and not d.never and(d.o.t=='free'or d.o.t=='own'and d.o.o.k=='clear'or i.notice(d.cid)[d.i]~=nil)or false end
function i.sells(d)return d.o~=nil and d.gone==0 and(d.deal.a~=nil or i.ad(d))end
function i.worth(d)local l,g,o=d.o,d.cid,d.i
local h=i.notice(g)[o]if type(h)=='table'then return h.price end
if l.t=='obj'then return a.Power.buyPrice(g,o)end
local f=L.landPrice(g,o)
if f then return v(10,M(f*(l.t=='house'and 1.6 or 1)))end
local bB=a.Items.homePrice(t.Cities()[g])or 400
return v(10,M(L.land(g,o)+bB*(l.t=='bank'and 3 or l.t=='club'and 1.6 or l.t=='church'and 1.4 or l.t=='own'and(l.o.k=='clear'and 0 or 0.7)or 0.3)))
end
function i.price(d)return d.deal.a or i.worth(d)end
function i.least(d)local j=i.ad(d)and 1 or d.town and 1.5 or({1.35,1.8,1.1,1.15})[d.tm]j=j*(1-(a.Odds.s(5)-5)*0.03)*(1-Q(a.Odds.fame(d.cid),-60,60)/600)*(1-ay.findTrust(d.cid,d.name)/450)*(1-(d.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return v(3,M(i.worth(d)*j*(({0.55,0.3})[d.deal.f or 0]or 1)))end
local function cp(d,f)a1(d);d.deal.a=f;d.s.no=nil end
local function bh(d,aY)if d.key then a1(d).no=u()+aY end end
local function a7(d)if(d.gone or 0)>0 then a.err=b(false,'Nobody is here yet. A new person comes in days: ')..d.gone..'.';return true end
if(d.s.no or 0)>u()then a.err=b(false,'The door is closed. Try again in days: ')..d.s.no-u()..'.';return true end
if d.never then i.line=d.o.t=='hall'and b(false,'"The Town Hall? And where shall I sit? At the station? That is not for sale either."')or b(false,'"That is not the town and not me. It is the state, and the state never sells, it only loses."');return true end
end
function i.bid(d,f)if a7(d)then return false end
if a.person.cash<f then a.err=b(false,'You do not have that much.');return false end
if not aI.spend(20)then return false end
return C.tx(function()local T=i.least(d);local ac=f/T
if ac>=1 then
cp(d,f);a.Odds.xp(8);i.line=ac>=1.6 and b(false,'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
or d.town and b(false,'"The council will not mind. I am the council." Will sell for ')..a.dollars(f)..'.'or b(false,'A long silence, a sigh. "All right. I will sell for ')..a.dollars(f)..b(false,'."')
return true
end
d.deal.t=(d.deal.t or 0)+1;a1(d)local bf=(a.Odds.s(5)>=7 and 4 or 3)-d.deal.t
if ac<0.4 then bf=bf-1;d.deal.t=d.deal.t+1 end
i.line=ac<0.4 and b(false,'Loud laughter. "For that I will sell you the door handle. One."')or ac<0.75 and b(false,'"Too little. Are you bargaining or saying hello?"')or b(false,'The hand reached for the pen and stopped. "Almost. A little more."')
if bf<=0 then d.deal.t=0;bh(d,10);i.line=i.line..b(false,' The talk is over for ten days.')else i.line=i.line..b(false,' You may name another sum, times: ')..bf..'.'end
return true
end)end
function i.coaxOdds(d)return a.Odds.talk(d.cid,({35,18,55,45})[d.tm]-(d.town and 5 or 0),ay.findTrust(d.cid,d.name))end
function i.coax(d)if a7(d)then return false end
if d.deal.day==u()then a.err=b(false,'You have already tried today. Tomorrow.');return false end
if(d.deal.m or 0)>=45 then a.err=b(false,'There is nothing more to give. Name a sum.');return false end
if not aI.spend(60)then return false end
return C.tx(function()d.deal.day=u();a1(d)if a.Odds.hit(i.coaxOdds(d))then d.deal.m=B(45,(d.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);i.line=d.town and b(false,'"The town does need an owner who sweeps the yard." The price will be looked at more kindly.')or b(false,'"You know, it is hard for me here alone." Now a smaller sum will do.')
else i.line=({b(false,'"You speak well. I can hear the price going up."'),b(false,'"My grandfather died here, my father was born here and I am having dinner. No."'),b(false,'"Forgive me. I am used to these walls more than to people."'),b(false,'"I must ask my mother." Mother said no.')})[d.tm];if w(4)==1 then bh(d,5)end end
return true
end)end
local function br(d,ae,bu,aY,R)a.Politics.addFame(d.cid,-3)if a.Odds.hit((a.Odds.caught(d.cid,R)))then b8.openCase(d.cid,ae,bu,aY,4);return true end
end
local function bY(d,f)local s=a.Street.get();local a2=t.Cities()[d.cid].country;s.heat[a2]=Q((s.heat[a2]or 0)+f,0,100)end
function i.pressOdds(d,aB)return a.Odds.scare(d.cid,22+(aB==2 and 25 or 0)+({0,-18,5,30})[d.tm]-(d.town and 12 or 0))end
function i.press(d,aB)local ao=a.Street.get()if a7(d)then return false end
if aB==2 and#ao.gang==0 then a.err=b(false,'Nobody to send: you have no gang.');return false end
if(d.deal.f or 0)>=aB then a.err=b(false,'You are already feared here. Name a sum.');return false end
if not aI.spend(60)then return false end
return C.tx(function()bY(d,aB*6+(d.town and 10 or 0));ay.bond(d,-40)
if a.Odds.hit((i.pressOdds(d,aB)))then d.deal.a=nil;d.deal.f=aB;a1(d);a.Odds.xp(5);ao.rep=B(100,ao.rep+1);a.Politics.addFame(d.cid,-2)i.line=aB==2 and b(false,'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."')or b(false,'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
else bh(d,30);local bb=br(d,b(false,'Threats and extortion'),60,12+aB*6,26+(d.town and 15 or 0))i.line=a.Odds.fame(d.cid)>=25 and b(false,'"You? The whole street knows you, you take cats down from roofs. Go home."')or d.tm==2 and b(false,'A gun was taken from the wall and you were asked to say it louder.')or b(false,'"Out." The door closed, and behind it a telephone clicked.')
if bb then i.line=i.line..b(false,' There will be a trial.')end end
return true
end)end
function i.kill(d,aO)local ao,c=a.Street.get(),a.person
if(d.gone or 0)>0 then return a7(d)and false end
if c.energy<30 then a.err=b(false,'No strength for such a job.');return false end
if not aI.spend(180)then return false end
return C.tx(function()c.energy=c.energy-26;bY(d,d.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(d.town and 68 or 80)))then c.health=v(4,c.health-30);i.line=b(false,'The house was awake. You left through the window, and not an open one.');bh(d,60);br(d,b(false,'Attempted murder'),120,50,45);return true end
ao.kills=ao.kills+1;ao.rep=B(100,ao.rep+8);ao.ghost=u()+8+w(20)c.stress=Q(c.stress+35,0,100);c.mood=Q((c.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[d.name]=true end;i.bury(d.name)for j=#ax.contacts,1,-1 do if ax.contacts[j].name==d.name and ax.contacts[j].cid==d.cid then table.remove(ax.contacts,j)end end
local bb=br(d,b(false,'Murder'),200,100,d.town and 42 or 30)a.Politics.addFame(d.cid,bb and-35 or-8)if aO=='j'then local r=m.j[d.cid]or{};m.j[d.cid]={g=(r.g or 0)+1,r=-30,v=u()+7}elseif d.town then a.Power.unseat(d.cid);m.v[d.cid]=u()+7;for j in pairs(m.o)do if j:find('^'..d.cid..':t')or j==d.key then m.o[j]=nil end end
else m.o[d.key]={g=(d.s.g or 0)+1,v=u()+7}end
if a.Past then a.Past.add(d.name..b(false,': a death you know more about than anybody.'),true)end
a.log(b(false,'The paper'),b(false,'A death in the town: ')..d.name..'.')
i.line=(aO=='j'and b(false,'The paper came out with an empty column. Another journalist comes in a week, and he has read it.')or d.town and b(false,'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.')or b(false,'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.'))..(bb and b(false,' You were seen. There will be a trial.')or'')
return true
end)end
function i.buy(d,bj)local c,f,g=a.person,i.price(d),d.cid
if c.cash<f then a.err=b(false,'You are short of ')..a.dollars(f-c.cash)..'.';return false end
return C.tx(function()local O
if bj then O=a.Biz.acquireExisting(g,d.o.k,d.o.u,f)else c.cash=c.cash-f;O=a.Power.take(g,d.i,f)end
if not O then return false end
if d.town then local _,c6=a.Politics.ensureCityGov(g);a.Politics.treasury[g]=(c6 or 0)+f;if d.o.t~='free'and d.o.t~='own'and not L.LAND[d.o.t]then a.Politics.addFame(g,-6)end end
m.o[d.dealKey]=nil;a.Town.touch();L.settle(g)
a.log(b(false,'Purchase'),d.name..b(false,': sold to you for ')..a.dollars(f)..'.');a.screen='town';return true
end)end
function i.go(g,o)i.at,i.line,i.sum={g,o},nil,nil;a.screen='owner'end
local cb={{false,'"Another buyer? Sit down. We shall count aloud."'},{false,'"If it is about selling, goodbye. If it is about tea, good day."'},{false,'"Come in. Mind the cat."'},{false,'"Who sent you? Nobody? That is even worse."'}}
local function bS(I)for j,A in ipairs(I)do if A then a.btn(8+(j-1)%2*236,420+aa((j-1)/2)*62,228,56,A[1],A[2])end end end
local function bx(d,c0,c3)a.header(d.name,c0)a.card(8,72,116,132);a.Face.who(11,79,1.1,d,d.s and d.s.f and 2 or nil)a.bold(136,80,d.age..b(false,' years old'),330,19);a.text(136,108,d.trait,330,17)
a.text(136,134,b(false,'Trust ')..(d.r or ay.findTrust(d.cid,d.name))..b(false,' of 100'),330,17)a.wrap(i.line or c3,220,444,26,5)end
local function b_(d,aO)return function()a.confirm(b(false,'Go for a killing?'),d.name..b(false,'. The police will search, and at night there will be dreams.'),function()i.kill(d,aO)end,b(false,'Go'))end end
local function be(d)local k,A=a.Odds.guess(i.worth(d),d.cid*41+d.i)return k and b(false,'You would say it is worth ')..a.dollars(k)..b(false,' to ')..a.dollars(A)..'.'or b(false,'You do not know the real price: too few books read.')
end
local function bU()local d=i.at and i.of(i.at[1],i.at[2])if not d or t.S(a.hero)~=d.cid then a.screen=t.S(a.hero)and'town'or'map';return end
return d
end
local function aJ()local d=bU();if not d then return end
local aO=L.nameOf(d.cid,d.i)if d.gone>0 then
a.header(aO,d.role)a.wrap(i.line or(d.town and b(false,'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ')or b(false,'The shutters are closed and a wreath hangs on the door. The heir comes in days: '))..d.gone..'.',90,444,28)
a.btn(8,560,464,68,b(false,'Back to the plan'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bx(d,d.role..' · '..aO,d.town and b(false,'"A plot? One may ask the town for anything. Politely, in writing or with an envelope."')or K(cb[d.tm]))
local bQ,aD=i.ad(d),d.deal.a
a.bold(16,340,aD and b(false,'Agreed: will sell to you for ')..a.dollars(aD)or bQ and b(false,'Advertised for sale: ')..a.dollars(i.price(d))or d.deal.f and b(false,'Frightened, waits for your price')or(d.deal.m or 0)>0 and b(false,'Ready to hear a price')or b(false,'No notice was put up, but you may ask'),448,19)
a.text(16,394,a.Odds.fameWord(d.cid)..b(false,': persuading ')..i.coaxOdds(d)..b(false,' of 100, a threat ')..i.pressOdds(d,1),448,16)local bj=d.o.t=='obj'and(d.o.k==13 or d.o.k==19)and d.o.open
local I={}local function X(k,A,aK)I[#I+1]={b(k,A),aK}end
if aD or bQ then
if bj then X('Купить и вести дело','Buy and run it',function()i.buy(d,bj)end);X('Купить только стены','Buy the walls only',function()i.buy(d)end)else X('Купить за эту цену','Buy at this price',function()i.buy(d)end)end
end
if not aD then X('Назвать свою цену','Name your price',function()i.sum,i.line=i.sum or v(5,aa(B(a.person.cash,(a.Odds.guess(i.worth(d),d.cid*41+d.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not aD then X('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()i.coax(d)end)end
X('Просто поговорить','Just talk',function()ay.openTalk(d)end)if d.town and not aD then X('Дать взятку мэру','Bribe the mayor',function()if not a7(d)then a.Power.go({k='plot',i=d.i})end end)end
if not aD and#I<7 then X('Угрожать, чтобы продал','Threaten: sell it to me',function()i.press(d,1)end)end
if not aD and#I<7 then X('Прислать банду','Send the gang',function()i.press(d,2)end)end
a.wrap(be(d),362,444,17,1)I[#I+1]={b(false,'Kill...'),b_(d)}
bS(I)a.bottom(function()a.screen='town'end)end
local function cy()local d=bU();if not d then return end
if d.gone>0 or d.deal.a then a.screen='owner';return end
local c=a.person
bx(d,b(false,'Buying: ')..L.nameOf(d.cid,d.i),b(false,'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
a.wrap(be(d),332,444,22,2)i.sum=Q(i.sum or 50,1,v(1,c.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(i.sum),448,30,true)local j=c.cash>=15000 and 100 or c.cash>=1500 and 10 or 1
for r=0,2 do local f=j*10^r//1
f=aa(f)a.btn(8+r*156,452,152,56,'+'..f,function()i.sum=i.sum+f end)
a.btn(8+r*156,512,152,56,'-'..f,function()i.sum=v(1,i.sum-f)end)end
a.text(16,574,b(false,'You have ')..a.dollars(c.cash),448,17,true)a.btn(8,600,464,68,b(false,'Offer ')..a.dollars(i.sum)..b(false,' for this place'),function()if i.bid(d,i.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function cx()local g=t.S(a.hero);local E=g and t.Cities()[g]if not E or E.ghost then a.screen='map';return end
a.header(b(false,'Notices'),t.title(E)..b(false,' · the plan shows the same'))
local I,W={},L.plan(g)local ar,cs=i.notice(g)for o,h in pairs(ar)do if h~=true then I[#I+1]={o,K(h.h[1]),a.dollars(h.price)}end end
for _,o in ipairs(cs)do local d=i.of(g,o);I[#I+1]={o,L.nameOf(g,o),d and a.dollars(i.price(d))or''}end
for o=1,W.n do if W[o].t=='free'then local d=i.of(g,o);I[#I+1]={o,b(false,'A plot to build on'),a.dollars(d and i.price(d)or L.landPrice(g,o)or 0)}end end
table.sort(I,function(k,A)return k[1]<A[1]end)if#I==0 then a.wrap(b(false,'Nobody sells today. Talk to the owners on the town plan.'),90,444,26)end
local k,A=a.pager(628,#I,9)for j=k,A do local e=I[j];local z=76+(j-k)*60
a.card(8,z,464,55,function()L.show(g,e[1])end);a.bold(20,z+7,e[2],330,18);a.text(20,z+31,b(false,'district ')..a.Ward.name(g,a.Ward.of(e[1])),300,15);a.bold(356,z+16,e[3],106,19)end
a.bottom(a.back)end
function i.reporter(g)local E=t.Cities()[g]if not E or E.ghost or E.class<2 then return nil end
local r=m.j[g]or{g=0,r=0}if(r.v or 0)>u()then return nil end
local d=bH(g,3000,r.g or 0);d.s,d.j,d.craftId,d.slot={},r,15,60
d.r=Q(50+aa(r.r/2),0,100);d.honest=d.tm==2 or d.tm==3
d.role,d.place,d.trait=b(false,'journalist'),b(false,'The editors'),d.honest and b(false,'writes what is seen')or b(false,'writes what is ordered')return d
end
local ch={{false,'"{n}: the one who returned the umbrella"'},{false,'"The town rests on people like {n}"'},{false,'"{n} feeds the pigeons and, it seems, all of us"'},{false,'"{n} on bread, conscience and the weather"'}}
local b7={{false,'"Where is the money from, {n}?"'},{false,'"{n} and the shadow on the fence"'},{false,'"Seven questions {n} will not answer"'},{false,'"{n} did not greet the monument yesterday"'}}
local function aX(g,r,a0)local c=a.person
local s=K((a0 and ch or b7)[w(4)]):gsub('{n}',c.name)a.Politics.addFame(g,a0 and 4 or-4)if not a0 then
if a.Politics.mayorCid==g then a.Politics.changeApproval(g,-3)end
if a.Street.get().rep>=20 then local h=a.Street.get().heat;local a2=t.Cities()[g].country;h[a2]=B(100,(h[a2]or 0)+8)end
end
for _,h in ipairs(a.Serv.list())do if h.c==g then h.r=Q(h.r+(a0 and 4 or-4),5,100)end end
a.log(b(false,'The paper'),s..(a0 and b(false,'. Fame +4.')or b(false,'. Fame -4.')))m.last={d=u(),s=s}return s
end
local function cA()
local g,c=t.S(a.hero),a.person;local d=g and i.reporter(g)if not d then a.screen=g and'place'or'map';return end
local r=d.j
local function cV()m.j[g]=r end
bx(d,b(false,'journalist of the town paper'),r.r>=25 and b(false,'"Ah, the hero of my column! The tea is hot, so is the news."')or r.r<=-25 and b(false,'"You? Here by yourself? Wait, let me take my notebook."')or b(false,'"Sit down on that pile of papers. No, on yesterday\'s."'))
a.text(16,364,(r.hush or 0)>u()and b(false,'Silent: writes nothing about you.')or(r.paid or 0)>u()and b(false,'Bought: writes good things.')or r.r>=25 and b(false,'Writes of you warmly.')or r.r<=-25 and b(false,'Digs for dirt on you.')or b(false,'Is watching you.'),448,18)
a.text(16,390,b(false,'A word in the paper changes fame, income and police attention.'),448,15)local function a8(cL,aK)return function()if r.day==u()then a.err=b(false,'Enough talk for today.');return end;if aI.spend(cL)then C.tx(function()r.day=u();aK();cV();return true end)end end end
local bF=25+t.Cities()[g].class*20
bS({{b(false,'Have tea · 1 h'),a8(60,function()local f=5+w(5);r.r=B(100,r.r+f);i.line=b(false,'You talked of commas and parted almost friends.')end)},
{b(false,'Talk'),function()ay.openTalk(d)end},{b(false,'Give an interview'),function()if u()-(r.int or-99)<30 then a.err=b(false,'One interview a month.');return end;a8(90,function()r.int=u();i.line=b(false,'Tomorrow in print: ')..aX(g,r,r.r>-25)end)()end},
{b(false,'Bribe · ')..a.dollars(bF),function()if c.cash<bF then a.err=b(false,'Not enough money.');return end;a8(60,function()if d.honest then r.r=v(-100,r.r-35);i.line=b(false,'The envelope was photographed and returned. ')..aX(g,r,false)else c.cash=c.cash-bF;r.paid=u()+120;r.r=v(r.r,20);i.line=b(false,'The envelope went into the drawer with manuscripts. The drawer closed by itself.')end end)()end},
{b(false,'Frighten'),a8(60,function()if a.Odds.hit((a.Odds.scare(g,20+(d.tm==4 and 30 or 0))))then r.hush=u()+180;r.r=B(r.r,-20);i.line=b(false,'For half a year the column will be about the weather.')else r.r=v(-100,r.r-40);i.line=b(false,'The threat was printed. With your name misspelt, on purpose. ')..aX(g,r,false)end end)},
{b(false,'Remove...'),function()m.j[g]=r;b_(d,'j')()end}})a.bottom(a.back)end
local function aN(c)for j,s in pairs(m.o)do if not s.g and not s.a and not s.f and not s.m and(s.no or 0)<u()then m.o[j]=nil end end
for j,p in pairs(m.gone)do if p<u()-1 then m.gone[j]=nil end end
for j,p in pairs(m.v)do if p<=u()then m.v[j]=nil;if j==t.S(a.hero)then a.log(b(false,'Town Hall'),b(false,'The Town Hall has a new mayor: ')..au.mayor(t.Cities()[j])..'.')end end end
local g=t.S(a.hero);local d=g and c.alive and i.reporter(g)
if not d then return end
local r=d.j
if ay.findTrust(g,d.name)>=55 and r.r<25 then r.r=25;m.j[g]=r end
if a.Street.get().rep>=25 and w(3)==1 then r.r=v(-100,r.r-3);m.j[g]=r end
if r.r~=0 and(r.hush or 0)<u()and w(6)==1 then
if(r.paid or 0)>u()or r.r>=25 then aX(g,r,true)elseif r.r<=-25 then aX(g,r,false)end end
end
function i.news()if m.last and u()-m.last.d<7 then return b(false,'The paper: ')..m.last.s end end
C.reg('owner',{reset=function()m=bq();i.at,i.sum,i.line=nil,nil,nil end,week_end=aN,extra=function()return m end,setExtra=function(G)m=bq();for j,U in pairs(G or{})do m[j]=U end end,
deal_cards=function(an)local g=t.S(a.hero);local E=g and t.Cities()[g];if not E or E.ghost then return end
an[#an+1]={b(false,'Notices: houses, firms, land'),a.go('ads')}local d=i.reporter(g);if d then an[#an+1]={b(false,'Journalist: ')..d.name,function()i.line=nil;a.screen='press_man'end}end
end,screens={owner=aJ,bid=cy,ads=cx,press_man=cA},})
end
do
local a=C.V
local aa,B,v,M,Q=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b,am=a.L,a.roll
local t,au,da,L,at=a.World,a.Civic,a.Items,a.Town,a.Biz
local function K(U)return b(U[1],U[2])end
local aW=36
local D={pick=nil}a.Ward=D
local bN={{false,'the centre'},{false,'a suburb'},{false,'over the river'},{false,'the outskirts'}}local ci={{false,'Riverside'},{false,'The Limes'},{false,'The Hill'},{false,'Gardens'},{false,'Belleview'},{false,'The Oaks'}}
local cg={{false,'Old Row'},{false,'Backwater'},{false,'Far End'},{false,'Brickyard'},{false,'The Sands'},{false,'Gullies'}}local b9={{false,'Cherry Row'},{false,'Newgate'},{false,'The Mills'},{false,'Northside'},{false,'Southside'},{false,'Coachway'}}
function D.count(g)return L.districts(t.Cities()[g])end
local function a6(g,p)local f=D.count(g)if f<2 then return 0 end
local ac=am(g*37,981,100)<=45 and 1 or 1+am(g*41,982,f-1)local s=am(g*43,983,f-1)local c=(ac+s-1)%f+1
return p==ac and 1 or p==c and-1 or 0
end
function D.name(g,p)local f=D.count(g)if f<2 then return b(false,'Village')end
if p==1 then return b(false,'Centre')end
local ac=a6(g,p)local cR=ac>0 and ci or ac<0 and cg or b9
return K(cR[(am(g*47,984,6)+p)%6+1])end
function D.kind(p)return K(bN[p]or bN[4])end
function D.of(o)return aa((o-1)/aW)+1 end
function D.base(g,p)local E=t.Cities()[g]local cS=E.d and E.d.poor and E.d.poor/v(1,E.d.pop or 1)or 0.3
local U=4.2+(E.class or 1)*0.6-cS*3+a6(g,p)*3+am(g*53+p,985,3)-2
return Q(M(U),1,10)end
function D.shift(g,p)return a6(g,p)*3 end
local bC={}function D.info(g,p)local W=L.plan(g)local F=bC[g..':'..p]if F and F.plan==W then return F end
F={plan=W,houses=0,works=0,land=0,police=false,smoke=0,green=0}bC[g..':'..p]=F
local Y,f,bi=0,0,0
for o=(p-1)*aW+1,B(W.n,p*aW)do
local l=W[o]local d=l.t=='own'and l.o
local j=l.t=='obj'and l.open and l.k or d and d.k=='m'and not d.w and(tonumber(d.s)or d.s)or l.t
if l.t=='house'then F.houses=F.houses+1;Y=Y+(l.c or 5);f=f+1
elseif l.t=='obj'then F.works=F.works+1;Y=Y+(l.open and L.grade(g,l.k,l.u)or 2);f=f+1
elseif l.t=='ruin'then bi=bi+1;F.land=F.land+1;Y=Y+1.5;f=f+0.5
elseif l.t=='free'or l.t=='wood'or l.t=='field'or d and(d.k=='lot'and(not d.b or d.b~='house'and d.b~='bld')or d.k=='clear')then F.land=F.land+1
else F.works=F.works+1 end
if j==4 then F.police=true elseif j==13 or j==15 or j==18 then F.smoke=F.smoke+1 elseif j=='park'or j=='sq'or j==12 or j==9 then F.green=F.green+1 end
if d and d.k=='shop'then F.smoke=F.smoke+1 end
end
F.cond=Q(M(Y/v(1,f)),1,10)F.wealth=Q(D.base(g,p)+B(1,F.green)-(F.smoke>=3 and 1 or 0)-(bi>=12 and 2 or bi>=8 and 1 or 0),1,10)local E=t.Cities()[g]F.safe=Q(M((E.d and E.d.safe or 5)+(F.wealth-5)*0.5+(F.police and 1 or 0)),1,10)
return F
end
function D.word(as)return as>=9 and b(false,'very rich')or as>=7 and b(false,'rich')or as>=5 and b(false,'of modest means')or as>=3 and b(false,'poor')or b(false,'destitute')end
function D.land(g,o)local p=D.of(o);return(0.7+0.06*D.base(g,p))*(p==1 and D.count(g)>1 and 1.1 or 1)end
local function bc(n)for o,l in pairs(L.own[n.cid]or{})do if l.f==n.id and l.k=='firm'then return o end end
end
function D.firm(n)if not n.id then return n.d or 1 end
local o=bc(n)if not o then L.settle(n.cid);o=bc(n)end
return Q(o and D.of(o)or 1,1,D.count(n.cid))
end
function D.trade(n)local p=D.firm(n);local o=n.id and bc(n)return(0.8+0.04*D.info(n.cid,p).wealth)*(o and 1+(L.address(n.cid,o)-1)/3 or 1)end
function D.raid(n,p)local g=n.cid
local E=t.Cities()[g]local F=D.info(g,p or D.firm(n))local ao=a.Street and a.Street.get()or{cop={},turf={}}
local ap=a.Power
return a.Odds.calc(8,{{(F.wealth-5)*3,F.wealth>5 and{false,'a rich district'}or{false,'a poor district'}},{((E.d and E.d.safe or 5)-5)*2,{false,'order in the town'}},{(ap.law(g)-5)*0.8,ap.law(g)>5 and{false,'a strict country'}or{false,'weak laws'}},
{F.police and 6 or 0,{false,'a station nearby'}},{a.Street and a.Street.heat(g)/6 or 0,{false,'you are wanted'}},{ap.paid(g)and-12 or 0,{false,'the police chief is bought'}},{ap.roofed(g)and-9 or 0,{false,'the mayor covers you'}},
{-(ao.turf[g]or 0)/12,{false,'the streets are yours'}},{((n.level or 1)-1)*2,{false,'a large scale'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
function D.open(g,a_,p)local O,n
if a_==6 and a.Under then O,n=a.Under.openBookie(g,false,at.start(6))else O,n=at.openNew(g,a_,at.start(a_))end
if not O then return false,n end
a.Power.settle(at.firms[#at.firms],{d=p})return true
end
function D.moveCost(n)return v(20,M(at.FORMATS[n.fmt][4]*0.25))end
function D.move(n,p)local c,f=a.person,D.moveCost(n)if c.cash<f then return false,b(false,'You are short of ')..a.dollars(f-c.cash)..'.'end
local bm=bc(n)return C.tx(function()if bm then L.own[n.cid][bm]=nil;L.touch()end
if not a.Power.settle(n,{d=p})then if bm then L.own[n.cid][bm]={k='firm',f=n.id};L.touch()end;a.err=b(false,'No room there.');return false end
c.cash=c.cash-f
a.log(b(false,'Business'),n.name..b(false,': moved by night, ')..D.name(n.cid,p)..'.')return true
end)end
local function aq()for f,n in ipairs(at.firms)do if D.pick and n.id==D.pick.id then return n,f end end end
local function cB()
local d=D.pick
local n=d and d.id and aq()local by=t.S(a.hero)local g=n and n.cid or by
local E=g and t.Cities()[g]if not d or d.id and not n or not E or E.ghost then a.screen='business';return end
local av=at.FORMATS[n and n.fmt or d.fmt]local bn=n and D.firm(n)a.header(n and b(false,'The risk of a raid')or b(false,'In which district?'),(n and n.name or b(av[2],av[3])..' · '..a.dollars(av[4]+at.start(av[1])))..' · '..t.title(E))
local f,z=D.count(g),76
for p=1,f do
local F=D.info(g,p)local bG,aU=D.raid(n or{cid=g,level=1},p)a.card(8,z,464,88,function()if not n then
a.confirm(b(false,'Open an illegal business?'),b(av[2],av[3])..', '..D.name(g,p)..'. '..b(false,'Weekly raid risk ')..bG..b(false,'%. Price ')..a.dollars(av[4]+at.start(av[1]))..'.',function()
local O,e=D.open(g,d.fmt,p)if O then a.open('business',1)else a.err=e end
end,b(false,'Open'))elseif p==bn then a.err=b(false,'The business is already here.')elseif by~=g then a.err=b(false,'You must be in the town to move it.')
else a.confirm(b(false,'Move the business?'),D.name(g,p)..b(false,', raid risk ')..bG..b(false,'% a week. A cart, a night and silence: ')..a.dollars(D.moveCost(n))..'.',function()local O,e=D.move(n,p);if not O then a.err=a.err or e end end,b(false,'Move'))end
end)if p==bn then a.ink(8,z+6,6,76)end
a.bold(22,z+7,D.name(g,p)..(f>1 and p>1 and' · '..D.kind(p)or'')..(p==bn and b(false,' · here')or''),330,20)a.bold(360,z+5,bG..'%',102,26,true)a.text(22,z+35,b(false,'Wealth ')..F.wealth..b(false,' · houses ')..F.cond..b(false,' · order ')..F.safe,440,17)
a.text(22,z+60,#aU>0 and a.Odds.why(aU,3)or'',440,16)z=z+94
end
z=z+6
local ap=a.Power
local cJ=a.Politics.mayorCid==g
if by==g then
a.btn(8,z,464,54,b(false,'Police chief: ')..(ap.paid(g)and b(false,'on your side')or ap.knownChief(g)==false and b(false,'honest')or b(false,'have a talk')),function()ap.go({k='chief',back='shady'})end)
if not cJ then a.btn(8,z+60,464,54,b(false,'Mayor: ')..(ap.roofed(g)and b(false,'covers you, days left ')..ap.roofed(g)or ap.known(g)==false and b(false,'honest')or b(false,'have a talk')),function()ap.go({k='roof',back='shady'})end)end
z=z+124
end
if z<620 then a.wrap(b(false,'In a rich district people pay more, and complain more. In a poor one nobody has seen anything.'),z,444,22,3)end
a.bottom(function()if n then a.open('business',1)else a.open('business',3)end end)
end
function D.choose(a_)D.pick={fmt=a_};a.screen='shady'end
function D.risk(n)D.pick={id=n.id};a.screen='shady'end
local function cP(l)if l.t=='own'then return l.o.k=='m'and 3 or(l.o.k=='lot'or l.o.k=='clear')and 99 or 1 end
if l.t=='obj'then return au.private(l.k)and 4 or 2 end
if l.t=='house'then return 5 end
if l.t=='free'or l.t=='wood'or l.t=='field'or l.t=='ruin'then return 99 end
return 2
end
function D.list(g,p)local W,I=L.plan(g),{}for o=(p-1)*aW+1,B(W.n,p*aW)do
local s=cP(W[o])if s<99 then I[#I+1]={i=o,s=s,c=W[o].c or 0,k=W[o].k or 0}end
end
table.sort(I,function(k,A)if k.s~=A.s then return k.s<A.s end;if k.k~=A.k then return k.k<A.k end;if k.c~=A.c then return k.c>A.c end;return k.i<A.i end)return I
end
local function cI(g,o,l,a9)local s
if l.t=='obj'then
if not l.open then s=b(false,'closed')else local aw=L.grade(g,l.k,l.u);s=b(false,'condition ')..L.word(aw)..', '..aw..'/10'end
elseif l.t=='house'then s=b(false,'condition ')..L.word(l.c or 5)..', '..(l.c or 5)..'/10'elseif l.t=='own'then s=l.o.w and b(false,'works, weeks ')..l.o.w or l.o.k=='m'and b(false,'built by the town')or b(false,'yours')
else s=l.t~='hall'and l.t~='park'and l.t~='church'and b(false,'private')or b(false,'of the town')end
if a9[o]then s=s..b(false,' · for sale')end
local d=l.t~='own'and a.Owner.of(g,o)if d and not d.town then s=s..' · '..d.name end
return s
end
local function cC()local g=L.cid or t.S(a.hero)local E=g and t.Cities()[g]if not E then a.screen='map';return end
L.settle(g)local f=D.count(g)a.header(t.title(E)..b(false,': buildings'),b(false,'by district, tap to see it on the plan'))
local b2={}for p=1,f do b2[p]=D.name(g,p)end
a.tabs(b2)local p=a.filter
L.d=p
if E.ghost then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
local F=D.info(g,p)a.bold(16,212,b(false,'District: ')..D.word(F.wealth)..(f>1 and', '..D.kind(p)or''),290,19)
a.btn(312,206,160,42,b(false,'Figures ›'),function()a.open('town_sum',1)end)a.bar(246,b(false,'Wealth'),F.wealth);a.bar(272,b(false,'Houses'),F.cond);a.bar(298,b(false,'Order'),F.safe)a.text(16,327,b(false,'Dwellings ')..F.houses..b(false,' · other buildings ')..F.works..b(false,' · empty plots ')..F.land,448,16)
local I=D.list(g,p)local W,a9=L.plan(g),{}if g==t.S(a.hero)then a9=a.Owner.notice(g)end
local k,A=a.pager(718,#I,6)for j=k,A do
local o=I[j].i
local z=352+(j-k)*60
a.card(8,z,464,55,function()L.show(g,o);L.back=nil end)a.bold(18,z+6,L.nameOf(g,o),420,19)
a.text(18,z+31,cI(g,o,W[o],a9),420,16)a.bold(446,z+12,'›',22,26)end
a.bottom(a.go('town'))end
function D.show(g,p)L.cid=g;a.open('wards',p or 1)end
C.reg('ward',{reset=function()D.pick,bC=nil,{}end,screens={wards=cC,shady=cB}})
end
do
local a=C.V
local aa,B,v,M,Q=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b,am=a.L,a.roll
local t,ai,x,aI=a.World,a.Hero,a.Scene,a.Week
local w=x.dice
local function K(U)return b(U[1],U[2])end
local function u()return a.elapsed or 0 end
local Z={{{false,'A café'},160,26,1,0,{{false,'Pies and tea'},{false,'Workers\' lunches'},{false,'Coffee and cakes'},{false,'A fish day'}},9},{{false,'A barber\'s shop'},90,15,1,0,{{false,'Short cuts'},{false,'Curls'},{false,'A shave and the news'},{false,'As in the magazine'}},2},
{{false,'A hotel'},700,92,2,0,{{false,'Cheap and clean'},{false,'Family rooms'},{false,'Rooms with a view'},{false,'For business guests'}},9},{{false,'A cinema'},900,120,2,1908,{{false,'A comedy'},{false,'A tearful drama'},{false,'Spies'},{false,'A fairy tale'}},23},
{{false,'Your own newspaper'},520,70,2,0,{{false,'Town news'},{false,'A serial novel'},{false,'Prices and notices'},{false,'Satire'}},15},{{false,'Haulage'},600,80,1,0,{{false,'Furniture and moving'},{false,'Morning milk'},{false,'Timber and brick'},{false,'Mail and parcels'}},19},
{{false,'A farm'},350,48,1,0,{{false,'Potatoes and onions'},{false,'Milk and cheese'},{false,'Apples and honey'},{false,'Flowers'}},8},{{false,'A restaurant'},1100,142,3,0,{{false,'Sea menu'},{false,'Old cooking'},{false,'Music and dancing'},{false,'Business lunches'}},20},
{{false,'A bakery'},140,23,1,0,{{false,'Black bread'},{false,'Buns'},{false,'Cakes to order'},{false,'Meat pie'}},20},{{false,'A coffee house'},240,37,2,0,{{false,'Strong and fast'},{false,'With milk and a paper'},{false,'Coffee and chess'},{false,'Hot chocolate'}},20},
{{false,'A shop'},320,45,1,0,{{false,'Bread, salt, matches'},{false,'Clothes and shoes'},{false,'Everything for the home'},{false,'Gifts and sweets'}},9},{{false,'A business centre'},1900,225,3,1925,{{false,'Lawyers and notaries'},{false,'Insurance societies'},{false,'Engineers and draughtsmen'},{false,'Small firms, a room each'}},11},
}local m={l={}}local i={}a.Serv=i
i.KIND=Z
function i.list()return m.l end
local function aT(h,l)return(am(h.c*13+h.k*7,861+a.year*12+a.current(),4)+l*(h.c%2==0 and 1 or 3))%4 end
local function b3(h)local f=0;for _,G in ipairs(m.l)do if G~=h and G.k==h.k and G.c~=h.c then f=f+1 end end;return f end
function i.cost(h)return M(Z[h.k][2]*0.6*h.v)end
function i.week(h,c1)local p,E=Z[h.k],t.Cities()[h.c]local a4=B(1.5,0.55+E.class*0.17+((E.d and E.d.care or 5)-5)*0.03)local cM=a.Civic.econState(E).id
if cM=='decline'then a4=a4*0.7 end
if a.Past and a.Past.ruinLevel(h.c)>20 then a4=a4*0.45 end
local cH=({0.6,0.9,1.15,1.4})[aT(h,h.o)+1]*(1-B(5,h.same or 0)*0.07)local cX=h.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local bw=p[3]*0.85*(0.75+h.v*0.25)*a4*cH*cX*(0.4+h.r/100)*(1+B(4,b3(h))*0.12)*(1+ai.craftLevel(a.person,p[7])/400)
if not c1 then bw=bw*(80+w(40))/100 end
local af=p[3]*0.7*(0.8+h.v*0.2)+(h.m and 6+p[3]*0.1 or 0)if a.Block.has(h.c)then af=af*0.85 end
return M(bw),M(af)end
function i.open(j,bW)local c,g=a.person,bW or t.S(a.hero);local p=Z[j];local E=t.Cities()[g]
if E.class<p[4]then a.err=b(false,'Too few people here. A bigger town is needed.');return false end
for _,h in ipairs(m.l)do if h.c==g and h.k==j then a.err=b(false,'You already have one here.');return false end end
if#m.l>=30 then a.err=b(false,'Thirty houses are an empire already.');return false end
if c.cash<p[2]then a.err=b(false,'You are short of ')..a.dollars(p[2]-c.cash)..'.';return false end
return C.tx(function()c.cash=c.cash-p[2];m.l[#m.l+1]={k=j,c=g,v=1,r=40,o=1,same=0,y=a.year,m=bW and true or nil}
a.log(b(false,'Business'),K(p[1])..', '..t.title(E)..b(false,': the doors are open.'));if a.Past then a.Past.add(K(p[1])..b(false,': your own business in ')..t.title(E)..'.')end
m.i=#m.l;return true
end)end
function i.stand(h)
local c=a.person
if t.S(a.hero)~=h.c then a.err=b(false,'The house is in ')..t.title(t.Cities()[h.c])..'.';return false end
if h.day==u()then a.err=b(false,'You have been here today.');return false end
if c.energy<20 then a.err=b(false,'No strength to smile.');return false end
if not aI.spend(120)then return false end
return C.tx(function()h.day=u();c.energy=c.energy-12;h.r=B(100,h.r+3)local A=1;for l=2,4 do if aT(h,l)>aT(h,A)then A=l end end
h.hint={m=a.year*12+a.current(),o=A}a.err=b(false,'You talked to people. This month they all want one thing: ')..a.lower(K(Z[h.k][6][A]))..'.'
return true
end)end
local function cw()return m.l[m.who or 1]end
local function cT(f)local h=cw();if h then h.r=Q(h.r+f,5,100)end end
x.ext.hrep=function(_,U)cT(U);return b(false,'The good name of the house ')..(U>0 and'+'or'')..U..'.'end
x.add({sv_rat={t={false,'A guest with a tail'},x={false,'A mouse sits in the middle of the room washing its paws. The public pretends it was your idea.'},o={
{{false,'Give it a name and a place'},{hrep=6,mood=8},{false,'Her name is Clara. People come to see her.'}},{{false,'Send for a cat · $3'},{cash=-3,hrep=3},{false,'The cat sat down by the mouse. Now there are two of them.'}}}},
sv_debt={t={false,'On credit'},x={false,'An old teacher has paid "tomorrow" for three months. He writes it all down and has never been wrong.'},o={{{false,'Tear up the bill'},{hrep=8,cash=-6,honor=1},{false,'Next morning his whole old class came to you. The class of thirty years ago.'}},{{false,'Ask him to pay'},{cash=6,hrep=-5},{false,'He paid in coins, in a neat pile, exactly.'}}}},
sv_insp={t={false,'An inspection'},x={false,'The inspector ran a finger along the shelf, looked at the finger, then at you. The finger is clean. The inspector is upset.'},o={
{{false,'Treat the inspector on the house'},{hrep=2,dirt=2},{false,'The word "exemplary" appeared in the report.'}},{{false,'Wait till the end'},{stress=6,hrep=5},{false,'One wrong comma was found on the sign. It was corrected before witnesses.'}}}},
sv_star={t={false,'A celebrity'},x={false,'A famous singer came in, sat in the corner and asked to let nobody in. Forty people stand at the door.'},o={
{{false,'Close the doors'},{hrep=10,mood=6},{false,'She signed the wall. The wall is no longer washed.'}},{{false,'Let them in for a dollar each'},{cash=40,hrep=-10},{false,'She left through the kitchen and sang a song about it.'}}}},
sv_flood={t={false,'The pipe'},x={false,'A pipe burst. Water to the ankles, the guests lifted their feet and carry on.'},o={{{false,'Call a plumber · $12'},{cash=-12,hrep=3},{false,'The plumber fixed it and stayed till closing.'}},{{false,'Fix it yourself'},{energy=-18,skl=1,hrep=-2},{false,'The leak was found. Then a second one.'}}}},
sv_rival={t={false,'A rival'},x={false,'Exactly the same house opened across the street. Even the curtains match. The owner waves to you.'},o={{{false,'Wave back and be better'},{energy=-12,hrep=7},{false,'In a month he came to you as a guest and liked it.'}},{{false,'Cut the price'},{cash=-15,hrep=3},{false,'So did he. The town had a splendid month.'}}}},
sv_wed={t={false,'A wedding'},x={false,'They ask you to host a wedding for a hundred. Tomorrow. The bride has chosen where to cry.'},o={{{false,'Take it on'},{cash=32,energy=-25,hrep=6},{false,'Everybody cried, the cook too. The onions were praised.'}},{{false,'Decline with good wishes'},{hrep=-1,stress=-2},{false,'They hung your card where all could see it.'}}}},
})local bM={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function aN(c,a3)if not c.alive then return end
local Y=0
for j=#m.l,1,-1 do local h=m.l[j]local k,A=i.week(h);h.last=k-A;Y=Y+k-A
h.same=(h.was==h.o)and B(5,(h.same or 0)+0.5)or 0;h.was=h.o
local cF=aT(h,h.o)h.r=Q(h.r+({-2,0,1,2})[cF+1],5,(t.S(a.hero)==h.c or h.m)and 100 or v(45,h.r-2))if h.m and h.r<80 and w(3)==1 then local bp=1;for l=2,4 do if aT(h,l)>aT(h,bp)then bp=l end end;if w(3)>1 then h.o=bp end end
end
if Y>250 then Y=Y-M((Y-250)*0.35)end
m.sum=Y
if Y>=0 then c.cash=c.cash+Y;if a3 and Y>0 then a3.earned=(a3.earned or 0)+Y end
else
local T=-Y
if c.cash>=T then c.cash=c.cash-T
else c.cash=0;local as=1;for j,h in ipairs(m.l)do if(h.last or 0)<(m.l[as].last or 0)then as=j end end
local h=table.remove(m.l,as);local s=K(Z[h.k][1])..', '..t.title(t.Cities()[h.c])..b(false,': nothing to pay with, the house has closed.');a.log(b(false,'Business'),s);if a3 then a3.stopReason=s end end
end
if a.noEvents or x.q[1]or u()<(m.next or 0)then return end
for j,h in ipairs(m.l)do if h.c==t.S(a.hero)and w(4)==1 then m.who=j;m.next=u()+28;x.push(bM[w(#bM)],{c=h.c});return end end
end
local function cz()local c,aE=a.person,m.net
a.header(K(Z[aE][1])..b(false,': the chain'),b(false,'branches all over the country'))
a.btn(8,76,464,50,b(false,'Another kind of house'),function()local f={};for _,G in ipairs(m.l)do f[G.k]=(f[G.k]or 0)+1 end;for r=1,#Z do local j=(aE+r-1)%#Z+1;if(f[j]or 0)>=2 then m.net=j;a.page=1;return end end end)a.text(16,136,b(false,'A manager runs it from the first day.'),448,17)
local I,bB={},t.C(a.hero)for R,E in ipairs(t.Cities())do if not E.ghost and E.country==bB and E.class>=Z[aE][4]then local bX;for _,G in ipairs(m.l)do if G.c==R and G.k==aE then bX=true end end;if not bX then I[#I+1]=R end end end
local k,A=a.pager(628,#I,7)
if#I==0 then a.wrap(b(false,'You are everywhere in this country. Abroad is left.'),180,444,26)end
for d=k,A do local R=I[d];local E=t.Cities()[R];local z=166+(d-k)*64
a.btn(8,z,464,58,t.title(E)..' · '..a.Civic.econState(E).tag..' · '..a.dollars(Z[aE][2]),function()a.confirm(b(false,'Open a branch?'),K(Z[aE][1])..', '..t.title(E)..'. '..a.dollars(Z[aE][2])..'.',function()i.open(aE,R);m.i=nil end,b(false,'Open'))end)end
a.bottom(function()m.far=nil end)end
local function aJ()if m.far and m.net then return cz()end
local c,g=a.person,t.S(a.hero);local E=g and t.Cities()[g]if E and E.ghost then g=nil end
a.header(b(false,'Houses for people'),b(false,'restaurants, shops, cinemas, offices'))
a.bold(16,84,b(false,'A week gives: ')..a.dollars(m.sum or 0),448,20)a.text(16,114,b(false,'Every month the town wants something else. Ask.'),448,18)a.tabs({b(false,'Mine'),b(false,'Open')})
local h=m.i and m.l[m.i]if a.filter==1 and h then
local p=Z[h.k];local k,A=i.week(h,true)a.bold(16,210,K(p[1])..', '..t.title(t.Cities()[h.c]),448,21)a.bar(240,b(false,'Good name'),h.r,100)a.text(16,268,b(false,'Expected this week ')..a.dollars(k)..b(false,', costs ')..a.dollars(A)..(h.last and b(false,', last ')..a.dollars(h.last)or''),448,17)
a.bold(16,298,b(false,'What to offer people:'),448,18)for l=1,4 do local be=h.hint and h.hint.m==a.year*12+a.current()and h.hint.o==l
a.btn(8,324+(l-1)*52,464,47,(h.o==l and'● 'or'○ ')..K(p[6][l])..(be and b(false,' · wanted now')or''),function()C.tx(function()h.o=l;return true end)end)end
a.btn(8,536,464,50,b(false,'Spend time with people · 2 h'),function()i.stand(h)end)a.btn(8,591,228,46,h.v>=4 and b(false,'No room to grow')or b(false,'Expand · ')..a.dollars(i.cost(h)),function()if h.v>=4 then return end;if c.cash<i.cost(h)then a.err=b(false,'Not enough money.');return end
C.tx(function()c.cash=c.cash-i.cost(h);h.v=h.v+1;return true end)end)a.btn(244,591,228,46,h.m and b(false,'Dismiss the manager')or b(false,'Hire a manager'),function()C.tx(function()h.m=not h.m or nil;return true end)end)local bJ=M(Z[h.k][2]*(0.35+h.v*0.2)*(0.5+h.r/150))
a.btn(8,641,464,42,b(false,'Sell · ')..a.dollars(bJ),function()a.confirm(b(false,'Sell the house?'),K(p[1])..'. '..b(false,'They offer ')..a.dollars(bJ)..'.',function()C.tx(function()c.cash=c.cash+bJ;table.remove(m.l,m.i);m.i=nil;return true end)end,b(false,'Sell'))end)
a.bottom(function()m.i=nil end);return
end
if a.filter==1 then
if#m.l==0 then a.wrap(b(false,'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'),220,444,26)end
local f={};for _,G in ipairs(m.l)do f[G.k]=(f[G.k]or 0)+1;if f[G.k]==2 then m.net=m.net and f[m.net]and f[m.net]>=2 and m.net or G.k end end
local k,A=a.pager(628,#m.l,6)if next(f)and m.net and(f[m.net]or 0)>=2 then a.btn(8,562,464,54,b(false,'Chain: open in another town'),function()m.far=true;a.page=1 end)end
for j=k,A do local G=m.l[j];local z=208+(j-k)*58
a.card(8,z,464,53,function()m.i=j end)a.bold(20,z+5,K(Z[G.k][1])..', '..t.title(t.Cities()[G.c]),440,18);a.text(20,z+29,b(false,'name ')..G.r..b(false,' · week ')..a.dollars(G.last or 0)..(b3(G)>0 and b(false,' · chain')or''),440,16)end
elseif not g then a.wrap(b(false,'Open where there are people.'),220,444,26)else
local z,I=208,{}for j,p in ipairs(Z)do if a.year>=p[5]then I[#I+1]=j end end
local k,A=a.pager(628,#I,6)for d=k,A do local j=I[d];local p=Z[j];do
a.btn(8,z,464,56,K(p[1])..' · '..a.dollars(p[2])..(E.class<p[4]and b(false,' · needs a bigger town')or b(false,' · up to ')..a.dollars(p[3])..b(false,'/wk')),function()if E.class<p[4]then i.open(j);return end
a.confirm(b(false,'Open: ')..K(p[1])..'?',t.title(E)..'. '..b(false,'Price ')..a.dollars(p[2])..b(false,'. Without the owner or a manager the good name melts.'),function()if i.open(j)then a.filter=1 end end,b(false,'Open'))
end);z=z+62 end end
end
a.bottom(a.back)end
C.reg('serv',{reset=function()m={l={}}end,week_end=aN,extra=function()return m end,setExtra=function(G)m=G or{};m.l=m.l or{}end,deal_cards=function(an)an[#an+1]={#m.l>0 and b(false,'Houses: ')..#m.l..b(false,' · week ')..a.dollars(m.sum or 0)or b(false,'Open a café, a hotel, a cinema, a farm'),function()m.i,m.far=nil,nil;a.open('serv',#m.l>0 and 1 or 2)end}end,
screens={serv=aJ},})
end
do
local a=C.V
local aa,B,v,M,Q=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b=a.L
local t,ad,x,aV,aC,ai,au,ax=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local w=x.dice
local function K(U)return b(U[1],U[2])end
local function u()return a.elapsed or 0 end
local q={next=120};a.Foe=q
local ce={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function m()return q.e or ce end
local cf={law={{false,'constable'},{false,'detective'},{false,'chief of police'},{false,'judge'}},
trade={{false,'shop assistant'},{false,'shopkeeper'},{false,'owner of three stores'},{false,'owner of factories'}},power={{false,'town hall clerk'},{false,'head of a town hall department'},{false,'deputy mayor'},{false,'deputy in the capital'}},
street={{false,'pickpocket'},{false,'bouncer'},{false,'gang leader'},{false,'night master of the town'}},}local cd={{false,'Arkady'},{false,'Victor'},{false,'Herman'},{false,'Zakhar'},{false,'Mark'},{false,'Roman'},{false,'Simon'},{false,'Edward'}}
local cm={{false,'Alla'},{false,'Victoria'},{false,'Zinaida'},{false,'Inga'},{false,'Margaret'},{false,'Raisa'},{false,'Stella'},{false,'Eleonora'}}local function bk(aM,aA)if aA==nil then aA=w(3)==1 end
aM=aM or au.mayor({originId=400+w(900)}):match('%S+$')or'Орлов'
return K((aA and cm or cd)[w(8)])..' '..(aA and a.Family and a.Family.surname(aM,true)or aM),aA
end
q.somebody=bk
function q.title(e)e=e or m();return K(cf[e.p][e.r])end
function q.age(e)return a.year-(e or m()).by end
function q.alive()return q.e and not q.e.st end
local function ct(s)return(s:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function bE(s)local e=q.e;if not e then return end;e.hist[#e.hist+1]={a.year,s};if#e.hist>6 then table.remove(e.hist,1)end end
local function J(f)local e=m();e.h=Q(e.h+f,0,100);return f<0 and b(false,'The feud is cooling.')or b(false,'The feud grows.')end
x.ext.hate=function(_,U)return J(U)end
local function T(c,f)if c.cash<f then a.err=b(false,'Not enough money: ')..a.dollars(f);return true end end
local function az(c,ak,a5)return v(a5,B(M(c.cash*ak),50000))end
local function S(o,bo)return w(100)<=Q(bo+((a.person.stats or{})[o]or 5)*6,8,92)end
local function aq()for _,n in ipairs(a.Biz and a.Biz.firms or{})do if not n.illegal and not n.conserved then return n end end end
local function P(f)local R=t.S(a.hero);if R then aC.addFame(R,f)end end
local bP={post={false,'You got the post {he|she} had waited years for.'},till={false,'You saw {him|her} take money from a till and did not keep silent.'},
share={false,'You demanded a share of the stolen money. {He|She} remembered that.'},cards={false,'You took everything {he|she} had at a card table.'},
truth={false,'Your evidence sent {him|her} behind bars.'},lie={false,'You lied in court, and nobody answered for the brother\'s death.'},shop={false,'Your business ruined {his|her} shop.'},
love={false,'You are with the person {he|she} loved.'},blood={false,'The feud was inherited.'},}local function ah(k,c,h,aU,aM,a6)local R=t.S(a.hero)or a.person.home
q.e={n=k.n,f=k.f and true or false,by=a.year-Q(ai.age(a.person)-4+w(9),17,60),p=c,r=a6 or 1,h=h,why=aU,b=u(),d=0,c=R,hist={}}q.next=u()+150+w(120)a.Past.add(b(false,'An enemy made: ')..k.n..'.',true)return b(false,'You have made an enemy who will grow along with you: Affairs, Enemy.')
end
q.make=ah
local function aQ(k)local R=ax.addContact(k.n,b(false,'an old acquaintance'),t.S(a.hero)or 1,35);q.next=u()+300+w(200);return R.name..b(false,' is now among your contacts.')end
x.add({
fo_post={t={false,'One post'},x={false,'The boss puts you in charge of a big order. {n} has waited six years for this. {He|She} shakes your hand and holds it too long.'},
o={{{false,'The post is mine, I earned it'},function(c,k)local f=v(10,a.Jobs.current and a.Jobs.current.weeklyPay or 10);c.cash=c.cash+f;P(2);return b(false,'A bonus of ')..a.dollars(f)..'. '..ah(k,w(2)==1 and'power'or'trade',60,'post')end},
{{false,'Say you cannot do it without {n}'},function(c,k)if S(5,30)then c.mood=B(100,(c.mood or 60)+6);return b(false,'You did the order together and split the bonus.')..' '..aQ(k)end;return b(false,'You were appointed anyway, and your words were passed on with a sneer.')..' '..ah(k,'power',45,'post')end},
{{false,'Give up the post'},function(c,k)c.mood=v(0,(c.mood or 60)-8);return aQ(k)end,{false,'At home it took you long to explain why this was right.'}}}},fo_till={t={false,'Somebody else\'s till'},x={false,'You walked into the shop at the wrong moment. {n} is moving money from the till into a boot. {He|She} looks up and waits to see what you will do.'},
o={{{false,'Tell the owner'},function(c,k)c.cash=c.cash+10;P(3);return b(false,'The owner gave you $10 and told everybody who had helped.')..' '..ah(k,'street',65,'till')end},{{false,'Demand half of it'},function(c,k)local f=az(c,0.05,20);c.cash=c.cash+f;return b(false,'You were handed ')..a.dollars(f)..'. '..ah(k,'trade',50,'share')end},
{{false,'Pretend you saw nothing'},function(c,k)c.stress=B(100,(c.stress or 0)+5);q.next=u()+200+w(150);return b(false,'You bought matches and left. A month later the shop closed.')end}}},
fo_cards={t={false,'The last stake'},x={false,'Night, a smoky room. {n} has lost everything to you and puts a mother\'s ring on the table. You hold the winning card.'},
o={{{false,'Show the card'},function(c,k)local f=az(c,0.06,25);c.cash=c.cash+f;return b(false,'The ring went for ')..a.dollars(f)..'. '..ah(k,w(2)==1 and'street'or'law',65,'cards')end},{{false,'Fold and give the ring back'},function(c,k)c.mood=B(100,(c.mood or 60)+8);return aQ(k)end,{false,'{n} put the ring on and never played again. Not with you, at least.'}}}},
fo_court={t={false,'You saw it all'},x={false,'A lorry killed a man, and a rich man\'s nephew was driving. You are the only witness. Two people wait at the court door: the rich man\'s son with an envelope and {n}, the dead man\'s {brother|sister}.'},
o={{{false,'Tell the truth'},function(c,k)P(5);local f,n=bk(nil,false);return b(false,'The nephew was jailed. His name is ')..f..b(false,', and he remembered you. ')..ah({n=f,f=n},'street',65,'truth')end},
{{false,'Take the envelope and remember nothing'},function(c,k)local f=az(c,0.15,40);c.cash=c.cash+f;c.stress=B(100,(c.stress or 0)+12);return b(false,'The envelope held ')..a.dollars(f)..'. '..ah(k,'law',75,'lie')end},
{{false,'Stay away from court'},function(c,k)c.mood=v(0,(c.mood or 60)-10);return ah(k,'law',45,'lie')end,{false,'The case was dropped. {n} stood outside your house until evening.'}}}},
fo_shop={t={false,'Across the street'},x={false,'{n} had a shop across the street. The customers come to you now, and {he|she} stands in the doorway counting them.'},
o={{{false,'Cut prices and finish it'},function(c,k)local n=aq();if n then n.deal={m=1.25,w=12}end;return b(false,'Sales are a quarter higher for twelve weeks.')..' '..ah(k,'trade',65,'shop')end},
{{false,'Agree on who sells what'},function(c,k)if S(5,35)then return aQ(k)end;return ah(k,'trade',40,'shop')end,{false,'It was a long tea.'}},{{false,'Offer {him|her} a job'},function(c,k)if S(5,10)then return aQ(k)end;return b(false,'"For you? Behind a counter?" You were never greeted again.')..' '..ah(k,'trade',55,'shop')end}}},
fo_love={t={false,'A letter under the door'},x={false,'The letter is not for you but for the one you live with. {n} writes that {he|she} has waited three years and will wait longer. Good handwriting, no mistakes.'},
o={{{false,'Read it aloud to your guests'},function(c,k)c.mood=B(100,(c.mood or 60)+4);return b(false,'Everybody laughed except one person at the table.')..' '..ah(k,'power',75,'love')end},
{{false,'Return the letter and talk'},function(c,k)if S(5,25)then return b(false,'It was an honest talk.')..' '..aQ(k)end;return ah(k,w(2)==1 and'law'or'power',45,'love')end},{{false,'Burn it and say nothing'},function(c,k)c.stress=B(100,(c.stress or 0)+8);return ah(k,'law',35,'love')end,{false,'No answer came, and {he|she} decided {he|she} knew why.'}}}},
})local function aR(c,f)f=B(v(0,c.cash),f);c.cash=c.cash-f;return b(false,'You lost ')..a.dollars(f)..'.'end
x.add({fo_news={t={false,'A familiar name'},x={false,'A portrait in the paper: {n}. The new post: {m}. You would have known the face without the caption.'},
o={{{false,'Send congratulations'},function()return J(S(5,25)and-10 or 4)end,{false,'The card was held up to the light.'}},{{false,'Cut it out and pin it to the wall'},function()local e=m();e.d=B(100,e.d+8);return b(false,'Know your enemy. Dirt +8.')end},
{{false,'Wrap fish in it'},{mood=6},{false,'The fish looked reproachful.'}}}},fo_rumor={t={false,'They talk about you'},x={false,'The shop went quiet when you came in. The rumour comes from someone with a good memory: {n}. They say you live on other people\'s money and beat dogs.'},
o={{{false,'Answer in public'},function(c)if S(5,20)then P(6);return b(false,'You asked which dog exactly. The whole square laughed.')..' '..J(4)end;P(-6);c.stress=B(100,(c.stress or 0)+8);return b(false,'The longer you explained, the less they believed.')end},
{{false,'Take no notice'},{fame=-4,stress=3},{false,'In a month they talked of something else. Not all of them.'}},{{false,'Spread a nastier one'},function()if S(6,30)then local e=m();e.d=B(100,e.d+10);return b(false,'Now they discuss the other one.')..' '..J(10)end;P(-8);return b(false,'They found out where it came from.')..' '..J(8)end}}},
fo_boss={t={false,'An anonymous letter'},x={false,'The boss lays an unsigned letter before you: you come late, drink and carry off nails. You know the hand: {n}.'},
o={{{false,'Show the time sheet and the workshop'},function(c)local r=a.Jobs.current;if S(4,25)then c.hasRec=true;return b(false,'The nails were counted: there were even some extra. You got a recommendation.')end;if r then r.weeklyPay=v(4,M(r.weeklyPay*0.92));r.basePay=v(4,M((r.basePay or r.weeklyPay)*0.92))end;return b(false,'The doubt stayed: your pay was cut by 8%.')end},
{{false,'Say who wrote it and why'},function(c)if S(5,30)then return b(false,'The boss sighed: he has such a person too.')..' '..J(3)end;c.stress=B(100,(c.stress or 0)+10);return b(false,'"Settle it at home," said the boss.')end},
{{false,'Walk out and slam the door'},function(c)if a.Jobs.current then a.Jobs.quit()end;c.mood=B(100,(c.mood or 60)+5);return J(-6)end,{false,'It was a heavy door and it slammed beautifully.'}}}},
fo_search={t={false,'A search'},x={false,'Six in the morning. Three men in uniform at the door, and {n} with a paper. "We are looking for stolen goods. Keep your boots on, we shall."'},
o={{{false,'Open everything yourself'},function(c)local bs=(a.Street and a.Street.get and(a.Street.get().rep or 0)or 0)>=15 or(c.traits and c.traits.record and w(3)==1);for _,n in ipairs(a.Biz.firms)do bs=bs or n.illegal end
if bs and w(100)<=55 then ad.openCase(t.S(a.hero)or 1,b(false,'Keeping stolen goods'),80,60,10);return b(false,'They found something you had forgotten yourself. There will be a trial.')end
c.mood=v(0,(c.mood or 60)-4);return b(false,'They turned everything over and found a sock lost three years ago.')..' '..J(-4)end},{{false,'Call a lawyer'},function(c)local f=az(c,0.04,20);if T(c,f)then return false end;c.cash=c.cash-f;local e=m();e.d=B(100,e.d+12);return b(false,'The lawyer found two mistakes in the paper and took ')..a.dollars(f)..b(false,'. The mistakes will be useful: dirt +12.')end},
{{false,'Leave by the window'},function(c)if w(100)<=aV.run(55)then c.energy=v(0,c.energy-15);return b(false,'You came back by lunch. Your things were tidier than before.')end;ad.openCase(t.S(a.hero)or 1,b(false,'Resisting the police'),30,10,7);return b(false,'A fourth one stood under the window. There will be a trial.')end}}},
fo_fine={t={false,'The small print'},x={false,'You crossed the street, and {n} counted three offences in it. The ticket is already written, for {m}. {He|She} came prepared.'},
o={{{false,'Pay and say thank you'},function(c,k)local s=aR(c,k.v or 10);return s..' '..J(-5)end},{{false,'Go to court over the crossing'},function(c,k)if S(4,15)then P(5);return b(false,'The judge laughed to tears and cancelled it all. The crossing is now jokingly named after you.')..' '..J(6)end;return aR(c,(k.v or 10)*2)..b(false,' Double, with costs.')end}}},
fo_price={t={false,'A penny cheaper'},x={false,'A new sign opposite your business: {n}. The same goods, only cheaper. {He|She} sells at a loss and smiles at you through the glass.'},
o={{{false,'Sell cheaper still'},function(c)local n,e=aq(),m();local f=n and v(20,M((n.lastSales or 40)*2))or 20;if n then n.cash=n.cash-f end;if(n and n.cash or 0)>=0 then e.r=v(1,e.r-1);return b(false,'It cost ')..a.dollars(f)..b(false,' from the till. They gave up first and closed.')..' '..J(12)end;return b(false,'Your till is empty and they are still smiling opposite.')end},
{{false,'Keep your price and quality'},function()local n=aq();if n then local O=(n.cond or 5)>=7;n.deal={m=O and 0.92 or 0.75,w=14};return O and b(false,'Not all left: sales down 8% for 14 weeks.')or b(false,'The place is run-down and customers left: sales down a quarter for 14 weeks.')end;return b(false,'The customers split evenly.')end},
{{false,'Go over and divide the street'},function()local n=aq();if S(5,15)then if n then n.deal={m=1.12,w=20}end;return b(false,'You both raised prices. Customers sighed; sales are up 12%.')..' '..J(-18)end;if n then n.deal={m=0.8,w=12}end;return b(false,'You were led out in front of the customers. Sales are down a fifth.')..' '..J(5)end}}},
fo_master={t={false,'An empty bench'},x={false,'Your best hand laid the apron on the table: {n} pays double. He apologises and looks at the floor.'},
o={{{false,'Pay more · {m}'},function(c,k)local f=k.v or 20;if T(c,f)then return false end;c.cash=c.cash-f;return b(false,'He put the apron on again. The others suddenly wanted a talk too.')end},
{{false,'Let him go and shake hands'},function()local n=aq();if n then n.deal={m=0.85,w=8}end;local e=m();e.d=B(100,e.d+15);return b(false,'Eight weeks of poor trade. But he tells you what he sees there: dirt +15.')end}}},
fo_owner={t={false,'The new owner'},x={false,'Your firm has been bought. The new owner walks along the desks shaking hands with everybody. Not with you: it is {n}.'},
o={{{false,'Work so that no fault can be found'},function(c)c.energy=v(0,c.energy-20);c.stress=B(100,(c.stress or 0)+12);local r=a.Jobs.current;if r then ai.gainCraft(c,r.craftId or 3,4)end;return b(false,'No fault was found. Your skill grew, and so did your nerves.')..' '..J(-8)end},
{{false,'Say it all aloud and leave'},function(c)if a.Jobs.current then a.Jobs.quit()end;P(4);c.mood=B(100,(c.mood or 60)+10);return b(false,'The office gave you a standing ovation, then sat down to work while you left to look for a job.')end},
{{false,'Ask to forget the past'},function(c)if S(5,15)then return b(false,'A long pause. "Sit down and work."')..' '..J(-22)end;local r=a.Jobs.current;if r then r.weeklyPay=v(4,M(r.weeklyPay*0.85));r.basePay=v(4,M((r.basePay or r.weeklyPay)*0.85))end;return b(false,'"I shall forget. So will the cashier." Your pay is down 15%.')end}}},
fo_permit={t={false,'One paper short'},x={false,'At the town hall your papers lie on the desk of {n}. One certificate is missing. It is issued at the next window, which has been shut since the war.'},
o={{{false,'Pay the "duty" · {m}'},function(c,k)local f=k.v or 15;if T(c,f)then return false end;c.cash=c.cash-f;local e=m();e.d=B(100,e.d+16);return b(false,'No receipt. But you remember the day and the hour: dirt +16.')end},
{{false,'Sit in the corridor until they see you'},function(c)c.energy=v(0,c.energy-18);c.stress=B(100,(c.stress or 0)+8);return S(2,35)and b(false,'On the third day they saw you just to be rid of you. The cleaner was on your side.')or b(false,'A week later you got the papers back with a tea stain.')..' '..aR(c,az(c,0.03,8))end},
{{false,'Complain to the capital'},function()if S(4,10)then local e=m();e.r=v(1,e.r-1);return b(false,'An inspection came. The window opened, and your enemy now has a lower desk.')..' '..J(14)end;return b(false,'The complaint was forwarded to the person you complained about.')..' '..J(6)end}}},
fo_vote={t={false,'A rival at the polls'},x={false,'Next to your portrait on the post hangs that of {n}, who runs for mayor too and tells the town all {he|she} remembers about you. {He|She} remembers a lot.'},
o={{{false,'Admit it all and tell it yourself'},function(c)if S(5,28)then x.ext.votes(c,9);return b(false,'Honesty surprised the square. Votes +9.')end;x.ext.votes(c,-5);return b(false,'The square listened too carefully. Votes -5.')end},
{{false,'Show people the papers on {n}'},function(c)local e=m();if e.d>=30 then e.d=e.d-30;e.r=v(1,e.r-1);x.ext.votes(c,14);return b(false,'The dirt came in useful. Votes +14.')..' '..J(15)end;x.ext.votes(c,-6);return b(false,'There was nothing to show, and people noticed. Votes -6.')end},
{{false,'Speak only of the town'},{votes=3,energy=-8},{false,'Dull, but to the point.'}}}},fo_audit={t={false,'A born auditor'},x={false,'{n} sits in your reception with a briefcase and a warrant. "Just having a look. Show me last year\'s books."'},
o={{{false,'Show everything to the last paper clip'},function(c)local i=a.Mayor;if i and i.took>0 then i.susp=B(100,i.susp+22);return b(false,'One page was glued. It was held over steam with care. Suspicion grows.')end;if aC.mayorCid>0 then aC.changeApproval(aC.mayorCid,6)end;return b(false,'The clips added up. The town learned that its mayor is clean: approval +6.')..' '..J(-6)end},
{{false,'Offer lunch and a walk in the park'},function(c)if S(5,25)then return b(false,'The park was a success. The books can wait.')..' '..J(-4)end;local i=a.Mayor;if i then i.susp=B(100,i.susp+10)end;return b(false,'The lunch went into the report, with the price of the soup.')end}}},
fo_night={t={false,'The lamp is out'},x={false,'A lane, two shapes and a voice you would know among a thousand. {n}: "Long time no see. The purse can wait; let us talk first."'},
o={{{false,'Fight'},function(c)local O=w(100)<=Q(18+(c.stats[1]+c.stats[2])*4+aa(ai.craftLevel(c,24)/3)-m().r*6,8,85);if O then a.Street.name(4);c.health=v(8,c.health-6);return b(false,'The second ran at once. The first left limping and remembering.')..' '..J(6)end;a.Body.hurt(c,({'ribs','arm','head'})[w(3)],b(false,'A talk at night.'));return b(false,'The talk was short. ')..aR(c,az(c,0.12,10))end},
{{false,'Run'},function(c)if w(100)<=aV.run(58)then c.energy=v(0,c.energy-20);return b(false,'You ran so fast you overtook a tram.')end;c.health=v(8,c.health-12);return b(false,'They caught you at the bridge. ')..aR(c,az(c,0.1,8))end},
{{false,'Hand over the purse and listen'},function(c)return aR(c,az(c,0.15,10))..' '..J(-12)end,{false,'You listened for a long time. About some things {he|she} is right.'}}}},
fo_burn={t={false,'A smell of paraffin'},x={false,'Your property burned at night. The neighbours passed buckets and avoided your eyes. {n} was seen at the corner.'},
o={{{false,'Look for evidence'},function(c)q.burn();c.energy=v(0,c.energy-15);if S(4,12)then local e=m();e.d=B(100,e.d+40);return b(false,'A can with a thumbprint on it. Dirt +40.')end;return b(false,'The firemen washed away everything of value.')end},
{{false,'Answer in kind'},function(c)q.burn();if aV.hit((aV.sneak(48)))then local e=m();e.r=v(1,e.r-1);return b(false,'The second night was brighter than the first. Your enemy lost more than you.')..' '..J(22)end;ad.openCase(t.S(a.hero)or 1,b(false,'Arson'),150,400,7);return b(false,'They were waiting with lanterns. There will be a trial.')..' '..J(10)end},
{{false,'Repair it in silence'},function(c)q.burn();P(5);return b(false,'The town watched you carry the planks. Nine people came to help.')end}}},fo_down={t={false,'On a bench'},x={false,'Rain, a bench by the station. {n} sits without a hat and without everything {he|she} had made. {His|Her} own people robbed {him|her}. {He|She} saw you and did not turn away.'},
o={{{false,'Sit down and help · {m}'},function(c,k)local f=k.v or 20;if T(c,f)then return false end;c.cash=c.cash-f;c.mood=B(100,(c.mood or 60)+8);return J(-45)end,{false,'You were silent for a long time. Then {he|she} asked: "Why?" You did not know yourself.'}},
{{false,'Walk past'},function()return J(-6)end,{false,'Still, you left your umbrella on the next bench.'}},{{false,'Tell the whole town'},function()local e=m();e.r=v(1,e.r-1);P(-3);return J(25)end,{false,'They laughed willingly. Somebody looked at you differently than before.'}}}},
fo_peace={t={false,'Two glasses'},x={false,'{n} stands at your door with a bottle and no escort. "So many years. I cannot recall how it began. Can you?"'},
o={{{false,'"No. Come in"'},function(c,k)return q.peace(c)end},{{false,'"I remember everything" and shut the door'},function(c)return J(40)end,{false,'The bottle was left on the step. It stood there until spring.'}}}},
fo_kin={t={false,'The children have decided'},x={false,'{m} is beaming and holds somebody\'s grown child by the hand. You knew the surname before it was spoken. {n} sits opposite and is not happy either.'},
o={{{false,'Bless them both'},function(c,k)local j=a.Family.kids[k.k or 0];if j then j.bond=B(100,(j.bond or 50)+25)end;return b(false,'You were seated together at the wedding. By the third toast you spoke of grandchildren.')..' '..q.peace(c,true)end},
{{false,'"Anyone but them"'},function(c,k)local j=a.Family.kids[k.k or 0];if j then j.bond=v(0,(j.bond or 50)-35)end;c.stress=B(100,(c.stress or 0)+12);return J(18)end,{false,'The door slammed so hard that a photograph fell.'}}}},
fo_ally={t={false,'An old enemy drops in for tea'},x={false,'{n} sits in your kitchen and scolds the weather. Then the cup is put down: "You need something. Speak while I am in the mood."'},
o={{{false,'Ask for help'},function(c)local e=m();local ab=ad.legalCase
if e.p=='law'and ab then ab.prisonDays=v(3,M(ab.prisonDays*0.5));ab.fine=M(ab.fine*0.5);return b(false,'Two pages of your case were lost. Term and fine are halved.')end
local n=aq();if e.p=='trade'and n then n.deal={m=1.3,w=12};return b(false,'Customers were sent your way: sales up by a third for twelve weeks.')end
if e.p=='power'then P(14);c.hasRec=true;return b(false,'One word in the right office. Fame +14 and a recommendation.')end
local f=15*e.r+w(20);c.cash=c.cash+f;return b(false,'An envelope was left on the table: ')..a.dollars(f)..'.'end},{{false,'Nothing, drink your tea'},{mood=12,stress=-12},{false,'You recalled how you hated each other. Those were good times.'}}}},
fo_end={t={false,'The last score'},x={false,'So many years. A bridge, fog, and {n} has come alone, as you have. "Let us finish this. One of us should have a rest."'},
o={{{false,'Throw your weapon into the water'},function(c)if S(5,35)then return b(false,'A second splash came a minute later.')..' '..q.peace(c)end;a.Body.hurt(c,'ribs',b(false,'A bridge in the fog.'));return b(false,'There was no second splash. Fishermen found you in the morning.')..' '..J(-20)end},
{{false,'Shoot'},function(c)local O=w(100)<=Q(30+(c.stats[3]+c.stats[6])*3,20,80)if O then local e=m();a.Past.add(b(false,'A bridge in the fog. Only one came back: you. ')..e.n..'.',true);q.gone('shot');if w(100)<=45 then ad.openCase(t.S(a.hero)or 1,b(false,'Murder'),300,90,14);return b(false,'It became very quiet. A fisherman on the bank saw it all. There will be a trial.')end;return b(false,'It became very quiet. The fog told nobody anything.')end
if w(100)<=35 then a.Body.die('duel',b(false,'A bridge in the fog. There was one shot, and it was not yours.'));return b(false,'There was one shot.')end
a.Body.hurt(c,'ribs',b(false,'A shot on the bridge.'));return b(false,'Both missed what mattered. The feud ended there, on the bridge.')..' '..J(-60)end},
{{false,'Step into the light: you have it all in writing'},function(c)local e=m();if e.d>=50 then e.d=0;e.r=1;e.away=u()+1460;a.Past.add(b(false,'The old enemy got four years: ')..e.n..'.',true);return b(false,'It was a thick folder. The court gave four years.')end;return b(false,'It was a thin folder. It was laughed at.')..' '..J(8)end}}},
fo_dead={must=true,t={false,'An obituary'},x={false,'{n}. A black border, a good photograph, {m}. You read it twice and found you did not know what to be glad about.'},
o={{{false,'Go to the funeral'},function(c)P(5);c.stress=v(0,(c.stress or 0)-15);q.heir=nil;return b(false,'The family looked at you. Then they made room on the bench.')end},
{{false,'Send a wreath with no name'},{mood=-4,stress=-8},{false,'Everybody knew who it was from.'}},{{false,'Open a bottle'},function(c)c.mood=v(0,(c.mood or 60)-6);q.heir={q.e and q.e.n or'?',q.e and q.e.p or'law',u()+500+w(900)};return b(false,'It did not go down well. A young person with the same surname stopped under your window, stood there and left.')end}}},
})function q.burn()local n=aq();if n then n.cond=v(1,n.cond-3);return end
local h=a.Items.ownedHome[t.S(a.hero)or 0];if h then h.cond=v(1,(h.cond or 8)-3)end
end
function q.gone(ao)local e=q.e;if not e then return end;e.st=ao;e.end_=u();q.next=u()+1500+w(1200)end
function q.peace(c,bz)local e=q.e;if not e then return b(false,'Peace.')end
e.h=0;q.gone(bz and'kin'or'peace');q.ally=u()+200
ax.addContact(e.n,bz and b(false,'a relative')or q.title(e),t.S(a.hero)or e.c,50)c.stress=v(0,(c.stress or 0)-20)a.Past.add((bz and b(false,'An enemy became a relative: ')or b(false,'Reconciled after a long feud: '))..e.n..'.',true)
return b(false,'The feud is over. Now you have someone who owes you and someone to talk to.')end
local function al(j,k)local e=m();k=k or{};k.n,k.f,k.c=k.n or e.n,k.f==nil and e.f or k.f,t.S(a.hero);return x.push(j,k)end
local function bD(ak,a5)local f=az(a.person,ak,a5);return{m=a.dollars(f),v=f}end
function q.meet()local N={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then N[#N+1]='fo_post';N[#N+1]='fo_post'end
if aq()then N[#N+1]='fo_shop';N[#N+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then N[#N+1]='fo_love'end
local f,n=bk()if x.push(N[w(#N)],{n=f,f=n,c=t.S(a.hero)})then q.next=u()+260+w(200)end
end
function q.options()
local e,c,N=m(),a.person,{'fo_rumor'}local function X(j,f)if j~=e.last then for _=1,f or 1 do N[#N+1]=j end end end
local r,n,bZ=a.Jobs.current,aq(),a.Items.ownedHome[t.S(a.hero)or 0]if aC.mayorCid>0 then X('fo_audit',3)end
if r and aC.mayorCid==0 then X('fo_boss')end
if e.p=='law'then X('fo_fine',2);if e.r>=2 then X('fo_search',3)end
elseif e.p=='trade'then if n then if a.Biz.retail(n)then X('fo_price',3)end;X('fo_master',2)elseif r and e.r>=3 then X('fo_owner',3)end
elseif e.p=='power'then if n or bZ then X('fo_permit',3)end
else X('fo_night',3);if(n or bZ)and e.h>=55 then X('fo_burn',2)end end
return N
end
function q.act()local e,c=q.e,a.person
q.next=u()+280+w(220)-e.h
local bd;for o,j in ipairs(a.Family and a.Family.kids or{})do if not e.kin and a.Family.kidAge(j)>=19 and not j.away then bd=o end end
if bd and w(3)==1 then e.kin=1;return al('fo_kin',{m=a.Family.kids[bd].n,k=bd})end
if e.h<=18 then return al('fo_peace')end
if e.r==4 and e.h>=60 and u()-e.b>=4000 and not e.fin then e.fin=1;e.used={};return al('fo_end')end
if e.weak then e.weak=nil;return al('fo_down',bD(0.08,12))end
local N,ar={},e.used or{};e.used=ar
for _,j in ipairs(q.options())do if(ar[j]or 0)<3 then N[#N+1]=j end end
if not N[1]then e.used={};q.next=u()+700+w(400);return al(e.h>=50 and'fo_end'or'fo_peace')end
local j=N[w(#N)]ar[j]=(ar[j]or 0)+1;e.last=j;bE(K(x.defs[j].t))
local G=(j=='fo_fine'or j=='fo_permit')and bD(0.03,8)or j=='fo_master'and bD(0.05,20)or nil
return al(j,G)end
local function aN(c)local g=t.S(a.hero)if not c.alive or a.noEvents or not g or x.q[1]or(ad.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local e=q.e
if q.heir and u()>=q.heir[3]and not q.alive()then
local h=q.heir;q.heir=nil;local f,n=bk(h[1]:match('%S+$'),false)ah({n=f,f=n},h[2],45,'blood',nil,2);q.e.by=a.year-26
al('fo_news',{m=q.title()});return
end
if not e or e.st then
if e and(e.st=='peace'or e.st=='kin')and u()>=(q.ally or 0)and w(4)==1 then q.ally=u()+700+w(500);al('fo_ally');return end
if u()>=q.next and ai.age(c)>=18 and ai.age(c)<68 then q.meet()end
return
end
if(e.away or 0)>u()or(e.quiet or 0)>u()then return end
local R=a.Mayor and a.Mayor.camp
if R and R.cid==g and e.p=='power'and e.voted~=R.day then e.voted=R.day;al('fo_vote');return end
if e.news then e.news=nil;if al('fo_news',{m=q.title()})then return end end
if u()>=q.next and t.C(a.hero)==(t.Cities()[e.c]or{}).country then q.act()end
end
local function c9()local e=q.e
if not e or e.st=='dead'or e.st=='shot'then return end
local k=q.age(e)if k>58 and w(100)<=(k-57)*1.3 then local cE=not e.st;q.gone('dead');a.Past.add(b(false,'The old enemy has died: ')..e.n..'.',true);if cE then al('fo_dead',{m=q.title(e)})end;return end
if e.st or(e.away or 0)>u()then return end
if e.r<4 and w(100)<=30 then e.r=e.r+1;if e.r>(e.top or 1)then e.top=e.r;e.news=1 end;a.log(b(false,'Enemy'),e.n..b(false,': now ')..q.title(e)..'.');bE(b(false,'A new post: ')..q.title(e))
elseif w(100)<=12 then e.weak=1;e.r=v(1,e.r-1)end
e.h=v(0,e.h-1)end
local cK=ad.mercy
function ad.mercy(ab)local f,aU=cK(ab);local e=q.e
if e and e.p=='law'and e.r>=3 and e.st~='dead'and e.st~='shot'and(t.Cities()[e.c]or{}).country==ab.country then f=e.st and f+12 or(e.away or 0)<=u()and M(f*0.6)or f end
return f,aU
end
local function bT()return v(12,M(a.person.cash*0.02))*m().r end
q.DO={{{false,'Invite to a talk'},function(e)return Q(38+a.person.stats[5]*5-aa(e.h/2),5,90)end,nil,function(c,e,O)return O and b(false,'You talked until closing time. Nobody shouted.')..' '..J(-16)or b(false,'The first ten minutes went well.')..' '..J(5)end},
{{false,'Dig for dirt'},function()return Q(40+a.person.stats[4]*5,20,92)end,bT,function(c,e,O)local f=O and 18+w(14)or 4;e.d=B(100,e.d+f);return(O and b(false,'A person with a memory and an account book was found.')or b(false,'Nothing but gossip.'))..b(false,' Dirt +')..f..'.'end},
{{false,'Give the dirt to the papers'},function()return 100 end,nil,function(c,e)e.d=e.d-40;e.r=v(1,e.r-1);P(4);return b(false,'The whole town read it aloud. Your enemy lost the post.')..' '..J(14)end,40},
{{false,'Show the dirt and demand quiet'},function(e)return Q(50+e.d/3,20,90)end,nil,function(c,e,O)if O then e.quiet=u()+730;return b(false,'You will be left alone for two years.')end;e.d=e.d-20;return b(false,'The folder was torn from your hands.')..' '..J(10)end,40},
{{false,'Take the folder to the prosecutor'},function(e)return Q(30+aa(e.d/2),20,85)end,nil,function(c,e,O)e.d=0;if O then e.away=u()+1095;e.r=v(1,e.r-2);a.Past.add(b(false,'The enemy got three years: ')..e.n..'.',true);return b(false,'Three years in prison, to come out angrier.')..' '..J(20)end;return b(false,'The folder was lost between two desks.')..' '..J(15)end,80},
{{false,'Hire some thugs'},function(e)return Q((aV.sneak(52))-e.r*4,10,85)end,bT,function(c,e,O)if O then e.r=v(1,e.r-1);return b(false,'Windows, teeth and reputation. Repairs will take long.')..' '..J(20)end;ad.openCase(t.S(a.hero)or 1,b(false,'Threats and extortion'),80,60,7);return b(false,'The thugs gave your name before they were asked. There will be a trial.')..' '..J(12)end},
}function q.ready()return q.alive()and u()-(m().did or-99)>=28 end
function q.doit(o)local p,e,c=q.DO[o],q.e,a.person
if not q.alive()or not q.ready()or(e.away or 0)>u()or e.d<(p[5]or 0)then return false end
if not t.S(a.hero)then a.err=b(false,'This is done in a town.');return false end
local f=p[3]and p[3]()or 0
if T(c,f)or not a.Week.spend(120)then return false end
return C.tx(function()c.cash=c.cash-f;e.did=u()local s=p[4](c,e,w(100)<=p[2](e));a.log(b(false,'Enemy'),K(p[1])..'. '..s);bE(K(p[1]));q.say=s
return true
end)end
local function b1(e)return e.st=='dead'and b(false,'in the grave')or e.st=='shot'and b(false,'stayed on the bridge')or e.st=='kin'and b(false,'a relative now')or e.st and b(false,'a friend now')
or(e.away or 0)>u()and b(false,'in prison')or(e.quiet or 0)>u()and b(false,'lying low')or e.h>=75 and b(false,'hates you')or e.h>=45 and b(false,'has not forgiven')or e.h>=20 and b(false,'looks askance')or b(false,'has almost cooled')end
local function aJ()local e=q.e;if not e then a.screen='deals';return end
a.header(b(false,'Enemy'),b1(e))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=e.n,cid=e.c,fem=e.f,age=q.age(e)})a.bold(136,74,e.n,330,22);a.wrapAt(ct(q.title(e))..', '..q.age(e)..b(false,' y'),136,102,330,21,2)
a.text(136,148,b(false,'Feud ')..e.h..'/100',160,18);a.text(300,148,b(false,'Dirt ')..e.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,aa(e.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,aa(e.d*1.5),12)local z=a.wrap(x.say(bP[e.why]or bP.blood,{f=e.f,n=e.n}),202,444,22,2)+4
if q.say then z=a.wrap(q.say,z,444,22,4)+6
else for j=#e.hist,v(1,#e.hist-2),-1 do a.bold(16,z,tostring(e.hist[j][1]),56,17);a.text(78,z,e.hist[j][2],384,17);z=z+23 end end
if e.st then a.bottom(a.go('deals'));return end
z=v(z+6,330)if(e.away or 0)>u()then a.wrap(b(false,'Your enemy is behind bars and will be back in ')..(a.year+aa((e.away-u())/365))..b(false,' or a bit later.'),z,444,24);a.bottom(a.go('deals'));return end
if not q.ready()then a.text(16,z,b(false,'Your next move in days: ').. 28-u()+e.did,448,18);a.bottom(function()q.say=nil;a.screen='deals'end);return end
a.text(16,z,b(false,'Your move, once in four weeks:'),448,18);z=z+26
for o,p in ipairs(q.DO)do
local b0=e.d<(p[5]or 0)local s=b0 and b(false,'dirt needed ')..p[5]or(p[3]and a.dollars(p[3]())..' · 'or'')..(p[2](e)<100 and b(false,'odds ')..M(p[2](e))..'%'or b(false,'for sure'))if b0 then a.card(8,z,464,48)else a.btn(8,z,464,48,'',function()q.doit(o)end)end
a.bold(18,z+4,K(p[1]),444,18);a.text(18,z+25,s,444,16);z=z+53
end
a.bottom(function()q.say=nil;a.screen='deals'end)end
C.reg('foe',{reset=function()q.e,q.next,q.heir,q.ally,q.say=nil,90+w(160),nil,nil,nil end,week_end=aN,year_end=c9,extra=function()return{e=q.e,n=q.next,h=q.heir,a=q.ally}end,
setExtra=function(G)q.e,q.next,q.heir,q.ally,q.say=G.e,G.n or u()+120,G.h,G.a,nil;if q.e then q.e.hist=q.e.hist or{}end end,deal_cards=function(an)local e=q.e;if e then an[#an+1]={b(false,'Enemy: ')..e.n..' · '..b1(e),function()q.say=nil;a.screen='foe'end}end end,
screens={foe=aJ},})
end
do
local a=C.V
local aa,B,v,M,Q=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b=a.L
local t,ad,x,aC,ai,ax=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local w=x.dice
local function u()return a.elapsed or 0 end
local H={due={},next=150,sown={},n=0};a.Echo=H
local function S(o,bo)return w(100)<=Q(bo+((a.person.stats or{})[o]or 5)*6,8,92)end
local function T(c,f)if c.cash<f then a.err=b(false,'Not enough money: ')..a.dollars(f);return true end end
local function ak(c,cQ,a5)return v(a5,B(M(c.cash*cQ),60000))end
local function aj(c,f)c.cash=c.cash+f;return a.dollars(f)end
local function P(f)local R=t.S(a.hero);if R then aC.addFame(R,f)end end
local function aS(j)local r=a.Jobs.current;if not r then return''end
r.basePay=v(4,M((r.basePay or r.weeklyPay)*j));r.weeklyPay=v(4,a.Jobs.effectivePay(a.person,r.basePay,r.craftId or 3))return b(false,'Your pay is now ')..a.dollars(r.weeklyPay)..b(false,' a week.')end
local function bg(k,bI,bt,c7)ax.addContact(k.n,b(bI,bt),t.S(a.hero)or 1,c7 or 40);return k.n..b(false,' is now among your contacts.')end
local function aP(bI,bt,bu,aY,cD)ad.openCase(t.S(a.hero)or 1,b(bI,bt),bu,aY,cD or 14);return b(false,'There will be a trial.')end
local bK={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}H.BACK=bK
function H.remember(ag,ae,n)local A=bK[ag]if not A or#H.due>=24 then return false end
for _,e in ipairs(H.due)do if e.k==A[1]then return false end end
if H.sown[A[1]]then return false end
if A[4]~=nil then n=A[4]end
if not ae or n==nil or A[4]~=nil then ae,n=a.Foe.somebody(nil,n)end
local z=A[2]+w(A[3]-A[2]+1)-1
H.due[#H.due+1]={k=A[1],d=u()+z*365+w(300),y=a.year,n=ae,f=n and true or false,j=A.job and 1 or nil}return true
end
local cv=x.choose
function x.choose(o)local e=x.q[1]local O=cv(o)if O and e then
e.i=o;H.remember(e.k..o,type(e.a.n)=='string'and e.a.n~=''and e.a.f~=nil and e.a.n or nil,e.a.f)
if a.Habit then a.Habit.scene(e,o)end
end
return O
end
x.add({sd_share={t={false,'A lorry for two'},x={false,'You and {n} pooled money and resold an old lorry. It brought twice what you expected, but only you know that yet. {n} waits at the gate warming {his|her} hands.'},
o={{{false,'Split it evenly'},function(c)return b(false,'Your half: ')..aj(c,14+w(8))..'.'end,{false,'{n} counted twice, decided you had made a mistake, and then understood you had not.'}},
{{false,'Say you barely broke even'},function(c)return b(false,'You kept ')..aj(c,34+w(12))..'.'end,{false,'{n} shrugged: "It happens." A week later {he|she} met the buyer.'}}}},
sd_key={t={false,'For one night'},x={false,'{n} stands at the door with a suitcase and looks back. "Keep it until tomorrow. Do not open it. If I do not come, give it to whoever asks about the pigeon."'},
o={{{false,'Take it and not open it'},{stress=6},{false,'Nine days later somebody asked about the pigeon. They took it without even weighing it.'}},{{false,'Open it at night'},function(c)return b(false,'Letters and money inside. You took ')..aj(c,30+w(20))..b(false,' and burned the letters.')end},
{{false,'Shut the door'},{mood=-4},{false,'The steps went down. Then somebody else\'s did.'}}}},sd_exam={t={false,'A one-way ticket'},x={false,'{n} from the next yard got into the university in the capital and cannot go: $14 short for a ticket and a coat. {He|She} does not ask, just tells you, looking at your shoes.'},
o={{{false,'Give the money'},function(c)local f=14;if T(c,f)then return false end;c.cash=c.cash-f;c.mood=B(100,(c.mood or 60)+8);return'-'..a.dollars(f)..'.'end,{false,'A postcard came from the station: "I shall get there. I shall pay back."'}},
{{false,'"One can study here too"'},{stress=2},{false,'{He|She} nodded and went to look for a job at the warehouse.'}}}},})x.add({ec_doctor={t={false,'The boy from the river'},x={false,'The doctor reads your card, takes off the glasses and looks at you for a long time. "{m}. The jetty. You pulled me out." {n} is a surgeon now, and his hands do not shake.'},
o={{{false,'Let him examine you'},function(c,k)c.illness=0;c.inj=nil;ai.heal(c,35);H.doc=k.n;return b(false,'Everything they found was cured. From now on he calls you in himself once a year, free of charge. ')..bg(k,'врач, которого вы спасли','the doctor you saved',80)end},
{{false,'Say it was not you'},{mood=10,stress=-15},{false,'"You have a rope scar on your palm," he said, and wrote out the medicine anyway.'}}}},
ec_bank={t={false,'A voice from the bank'},x={false,'A young man at the next table knew your voice. "{m}. I was drowning and you were calling for grown-ups. I heard it all." {n} is not angry, just curious.'},
o={{{false,'"I was afraid. Forgive me"'},{mood=6,stress=-14},{false,'"So was I," he said and passed you the bread.'}},{{false,'Eat up and leave'},{stress=10,mood=-8},{false,'The soup was hot. You still remember it.'}}}},
ec_pupil={t={false,'That very newcomer'},x={false,'The new manager walks the shops and stops at your place. {n}. In {m} he wrote down every word you said, including "oops". He still has the notebook.'},
o={{{false,'Ask for a raise'},function()return aS(1.3)end,{false,'He signed without looking at the sum. "You taught me that: count first, argue later."'}},
{{false,'Ask for new machines for all'},function(c)P(10);c.hasRec=true;return aS(1.08)end,{false,'The machines came in May. One has a plate with your name.'}}}},
ec_drill={t={false,'The square drill'},x={false,'The new manager called in only you. {n}. In {m} you sent him for a square drill. "Sit down. I have an errand to the warehouse for you."'},
o={{{false,'Go and bring the drill'},function(c)if S(4,15)then return b(false,'You made it yourself overnight. The manager had it framed. ')..aS(1.2)end;c.energy=v(0,c.energy-20);return b(false,'You searched till evening while the whole warehouse watched. By night you were both laughing.')end},
{{false,'Apologise'},{stress=-6,mood=4},{false,'"Never mind. I have since sent ten others for it."'}},{{false,'Take offence'},function()return aS(0.88)end,{false,'A pity. The drill he would have forgiven.'}}}},
ec_bridge={t={false,'The bridge fell'},x={false,'The bridge for which an envelope was left on your desk in {m} has lain down in the river. There was nobody under it but a duck. {n} of the newspaper has already dug out the old estimate.'},
o={{{false,'Build a new one at your own cost'},function(c)local f=ak(c,0.3,120);if T(c,f)then return false end;c.cash=c.cash-f;P(15);return'-'..a.dollars(f)..'. '..b(false,'At the opening nobody asked why you.')end},
{{false,'Blame the contractor'},function()if S(5,10)then return b(false,'The contractor was taken away. He shouted your name, but the train was louder.')end;return b(false,'The contractor had kept a copy of the envelope. ')..aP('Взятка за мост','A bribe for the bridge',300,700)end},
{{false,'Confess'},function(c)P(6);c.stress=v(0,(c.stress or 0)-20);local s=aP('Взятка за мост','A bribe for the bridge',150,200);local ab=ad.legalCase;if ab then ab.prisonDays=v(3,M(ab.prisonDays*0.5))end;return b(false,'The hall did not expect it. A confession shortens the term. ')..s end}}},
ec_geranium={t={false,'A geranium in the window'},x={false,'There is a geranium on the prosecutor\'s window sill. "My grandmother\'s," says {n}. "{m}, a house to be pulled down. She lived one winter after that."'},
o={{{false,'Name the street after her'},function(c)local f=ak(c,0.05,25);if T(c,f)then return false end;c.cash=c.cash-f;P(6);return b(false,'Signs and a bench: ')..a.dollars(f)..'.'end,{false,'People walk that street more slowly now.'}},
{{false,'"There was a plan, there were rules"'},function(c)c.stress=B(100,(c.stress or 0)+8);if ad.legalCase then ad.legalCase.prisonDays=M(ad.legalCase.prisonDays*1.5);return b(false,'Your case is handled in this very office. Its term grows by half.')end;return aP('Нарушения при сносе','Offences during a demolition',120,20)end}}},
ec_pot={t={false,'A pot and a key'},x={false,'The old woman with the geranium has died and left a will on a page from a school notebook: "To the one who in {m} did not pull me down with the house." It was brought by {n} from the notary\'s.'},
o={{{false,'Take the pot and the envelope'},function(c)return b(false,'The envelope held ')..aj(c,120+w(160))..b(false,': she had saved for her funeral, and the town paid for it.')end},{{false,'Take only the pot'},{mood=14,fame=8,stress=-10},{false,'The money went on benches. The geranium flowers when it likes.'}}}},
ec_driver={t={false,'The engine driver'},x={false,'The train stops a minute longer than it should. The driver waves from the cab: "The pie! {m}! My mother in the dining car!" {n} drives express trains and has looked for you at every station for ten years.'},
o={{{false,'Ride with him in the cab'},function(c,k)c.mood=B(100,(c.mood or 60)+18);c.stress=v(0,(c.stress or 0)-20);return b(false,'You sounded the whistle. Twice. ')..bg(k,'машинист','engine driver',60)end},{{false,'Ask him to carry your parcels'},function(c)return b(false,'It went on for half a year and brought ')..aj(c,60+w(80))..'.'end}}},
ec_will={t={false,'A dog and a legacy'},x={false,'{n} from the notary\'s reads aloud: "To the person who in {m} brought back a purse and stroked the dog." The owner was richer than he looked.'},
o={{{false,'Accept the legacy'},function(c)return b(false,'You were left ')..aj(c,200+w(300))..b(false,' and a portrait of the dog. It hangs straight.')end},{{false,'Give the money to a dogs\' home'},{fame=16,mood=12},{false,'The home took your name. You have got used to dogs answering to it.'}}}},
ec_pigeon={t={false,'The pigeon saw it all'},x={false,'You are introduced to someone useful: {n}, who gives out loans and contracts. There is a photograph of a dog on the desk. You have seen it before, in {m}, in somebody else\'s purse.'},
o={{{false,'Return the $24 with interest'},function(c)local f=v(48,ak(c,0.02,48));if T(c,f)then return false end;c.cash=c.cash-f;c.hasRec=true;return'-'..a.dollars(f)..'. '..b(false,'You laughed for a long time and got a reference: "a person with a slow conscience".')end},{{false,'Praise the dog'},{stress=12,mood=-4},{false,'"Her name was Honesty," you were told, with a look at the window. A pigeon sat there.'}}}},
ec_film={t={false,'The second round'},x={false,'{n} holds a tin of film. {m}, the second round, and you go down before the punch lands. "Good camera work. Will you buy it as a keepsake, or shall I give it to the papers?"'},
o={{{false,'Buy the film'},function(c)local f=ak(c,0.1,40);if T(c,f)then return false end;c.cash=c.cash-f;return'-'..a.dollars(f)..'. '..b(false,'The film burned beautifully. Let us hope it was the only one.')end},{{false,'Show it in the cinema yourself'},function(c)if S(5,20)then P(10);return b(false,'You commented from the stage. The house roared and forgave you.')end;P(-15);return b(false,'The house was silent. Then somebody asked about that old bet.')end}}},
ec_school={t={false,'The stolen tram'},x={false,'The new head of the tram depot opens a line and calls you up onto the step. {n}. In {m} he asked to join your gang and got school instead, by the ear.'},
o={{{false,'Ride to the terminus'},{mood=16,stress=-14,fame=6},{false,'He showed his ear: "The left one is still longer."'}},{{false,'Ask for work or an order'},function(c)c.hasRec=true;return aj(c,50+w(70))..b(false,' in advance and a reference. It was number six he stole, by the way.')end}}},
ec_boss={t={false,'The boy with the notes'},x={false,'A black car pulls up. {n} carried your notes in {m}; now notes are carried to him. "You brought me into the business. What would you like?"'},
o={{{false,'Money'},function(c)local s=aj(c,150+w(200));if w(100)<=30 then return s..b(false,'. The numbers of the notes had been written down. ')..aP('Деньги банды','A gang\'s money',120,120)end;return s..b(false,'. You both counted in silence.')end},
{{false,'For him to get out of it'},function(c)if S(5,12)then c.mood=B(100,(c.mood or 60)+15);P(6);return b(false,'A year later he opened a bakery. The bread is good, the receipts are still in code.')end;return b(false,'He laughed and wound up the window. In spring he was found by that very tram.')end}}},
ec_violin={t={false,'Concerto for a tortoise'},x={false,'A poster the length of the fence: {n}, violin. In small print: "Dedicated to the person at the station, {m}." A seat for you in the front row, and next to it, on a cushion, the tortoise.'},
o={{{false,'Go to the concert'},{mood=22,stress=-25,fame=6},{false,'The tortoise woke up in the slow movement. For the first time, they say.'}},{{false,'Sell the seat'},function(c)return aj(c,25+w(15))..'.'end,{false,'The tortoise stared at the stranger all evening.'}}}},
ec_books={t={false,'Four thousand books'},x={false,'Three carts drew up at the house. The old lady with the bag, {m}: she left you her books, and a jar of jam. {n}, her {grandson|granddaughter}, helps carry them in.'},
o={{{false,'Read them'},function(c)local r=a.Jobs.current;local R=r and r.craftId or 11;ai.gainCraft(c,R,8);c.stats[4]=B(10,(c.stats[4]or 5)+1);c.stress=v(0,(c.stress or 0)-10);return b(false,'By spring you had reached the letter K. Wits +1, ')..ai.craftName(R)..' +8.'end},{{false,'Open a library in the yard'},{fame=18,mood=12,trust=8},{false,'Children read on the porch. Jam is given out for finished books.'}}}},
ec_union={t={false,'The one who spoke for all'},x={false,'They remember the strike of {m} and the one who went out into the yard first. {n} came from the plants: "We need our own person at the town hall. Sign here, and we shall do the rest."'},
o={{{false,'Speak to them'},function(c)P(22);if a.Mayor and a.Mayor.camp then x.ext.votes(c,12);return b(false,'Fame +22, votes +12.')end;return b(false,'Fame +22. The plants will stand for you at the polls.')end},{{false,'Ask for a better post instead'},function(c)c.hasRec=true;return aS(1.15)end,{false,'They gave it, with a shorter handshake than planned.'}}}},
ec_method={t={false,'The director\'s method'},x={false,'The "director\'s method" has won a prize. The paper prints the drawing, and in the corner you can see it was made on an electricity bill of {m}. Your bill. {n} of the committee is looking for the author.'},
o={{{false,'Come with the other half of the bill'},function(c)if S(4,20)then P(14);return b(false,'The halves matched. Your share is ')..aj(c,250+w(350))..'.'end;return b(false,'The half was lost. The director sent apples again.')end},{{false,'Ask the director to share quietly'},function(c)return aj(c,80+w(60))..b(false,' and two crates of apples.')end}}},
ec_bench={t={false,'The old man with the newspaper'},x={false,'The square you called waste land in {m} is wanted again: {n} collects signatures to bring it back. First in line stands the old man with the newspaper. He is still standing.'},
o={{{false,'Sign and plant the first tree'},function(c)local f=ak(c,0.04,20);if T(c,f)then return false end;c.cash=c.cash-f;P(8);return'-'..a.dollars(f)..'. '..b(false,'A bench was put under the tree. The old man sat down and finished his paper at last.')end},{{false,'Walk by with your collar up'},function()P(-8);return''end,{false,'"That is who put the dot," said the old man. His memory is better than the map.'}}}},
ec_grid={t={false,'The neighbour behind bars'},x={false,'A man with a bundle stands at your door. {n}, from the next desk. The list, the prosecutor, {m}. "I have not come to quarrel. I just wanted to see how an honest person lives."'},
o={{{false,'Ask him in to supper'},function(c,k)c.stress=v(0,(c.stress or 0)-8);return bg(k,'бывший сослуживец','a former colleague',45)end,{false,'He ate slowly, down to the last crumb, out of habit.'}},{{false,'Keep the door shut'},function(c,k)if not a.Foe.alive()then return a.Foe.make(k,'power',55,'truth')end;c.stress=B(100,(c.stress or 0)+8);return b(false,'The bundle stood by the door until morning.')end}}},
ec_dunce={t={false,'Wrong, but beautiful'},x={false,'A thick book came from the capital. On the first page: "To the teacher who in {m} did not cross it out." The author is {n}. Everybody learns his formula now, and everybody goes wrong at the same place.'},
o={{{false,'Go to his lecture'},{mood=18,fame=12,stress=-10},{false,'He called you to the board. You solved it. Wrong, but beautifully.'}},{{false,'Ask for money for the school'},function()P(20);return aS(1.15)end,{false,'The school got a roof and you got a raise.'}}}},
ec_born={t={false,'A name handed down'},x={false,'{n} at the door: "The farm, the snow, one horse. {m}. I was named after you, with changes. May I learn from you?"'},
o={{{false,'Take {him|her} on'},function(c,k)P(8);c.mood=B(100,(c.mood or 60)+12);return bg(k,'ваш ученик','your pupil',75)end,{false,'A year later {he|she} rode out to the same farm. It was another horse by then.'}},{{false,'Send {him|her} to the capital to study'},function(c)local f=ak(c,0.04,20);if T(c,f)then return false end;c.cash=c.cash-f;P(14);return'-'..a.dollars(f)..'.'end,{false,'A letter comes every month, already in a doctor\'s handwriting.'}}}},
ec_honest={t={false,'The honest one'},x={false,'In {m} you lost a case because you handed a letter to the court. {n} was on the other side. Now {he|she} is a minister and needs somebody who loses honestly.'},
o={{{false,'Agree to give advice once a year'},function(c)P(16);c.hasRec=true;return b(false,'The first fee: ')..aj(c,150+w(150))..'.'end},{{false,'Refuse, but have tea'},{mood=12,stress=-10},{false,'The tea left no stains.'}}}},
ec_fair={t={false,'Half a lorry'},x={false,'The new judge of {c} bows to you across the street. {n}, {m}, a lorry for two. "That was the first time I believed people split things evenly. If anything happens, you know the door."'},
o={{{false,'Ask to have an old record cleared'},function(c)local ab=ad.legalCase;if ab then ab.prisonDays=v(3,M(ab.prisonDays*0.4));ab.fine=M(ab.fine*0.4);return b(false,'No old one was found, but there was a fresh case. Term and fine are cut by more than half.')end
if c.traits and c.traits.record then c.traits.record=nil;return b(false,'The folder was written off as worn out. You have no record any more.')end;c.hasRec=true;return b(false,'There was nothing to clear. You got a reference with a crest.')end},
{{false,'Sell another lorry together'},function(c)return b(false,'Your half is ')..aj(c,120+w(120))..'.'end,{false,'You counted in turn and aloud.'}}}},ec_judge={t={false,'All rise'},x={false,'You were called to court over a trifle. The judge enters. {n}. {m}, a lorry, "barely broke even". The judge leafs through the file, in no hurry. "I did meet that buyer, you know."'},
o={{{false,'Pay the debt with interest'},function(c)local f=ak(c,0.12,60);if T(c,f)then return false end;c.cash=c.cash-f;return'-'..a.dollars(f)..'.'end,{false,'The judge counted it and shrugged: "It happens."'}},
{{false,'Say aloud: "I cheated you"'},function(c)P(-4);c.stress=v(0,(c.stress or 0)-15);if S(5,25)then return b(false,'Silence. Then the file was closed: "I have waited years to hear that aloud. You may go."')end;return b(false,'"Put it on record." ')..aP('Мошенничество','Fraud',120,60)end},
{{false,'Not recognise the judge'},function()return b(false,'The trifling case suddenly grew thick. ')..aP('Мошенничество','Fraud',180,180)end}}},ec_key={t={false,'About the pigeon'},x={false,'"Do you remember the pigeon?" {n} from the capital, with a medal. The suitcase, {m}. It held letters over which the government later changed. You did not open it. That is known.'},
o={{{false,'Accept the thanks'},function(c)P(12);c.hasRec=true;return b(false,'An envelope: ')..aj(c,200+w(200))..b(false,' and a front-row ticket to any parade.')end},{{false,'Ask what was in the letters'},{stress=4,mood=12},{false,'You were told. Now you too are keeping a suitcase.'}}}},
ec_keybad={t={false,'Ashes'},x={false,'{n} sits down opposite and lays a burnt corner of paper on the table. "The suitcase, {m}. Without those letters a man spent nine years in prison. I have not come for money. I want you to know his name."'},
o={{{false,'Listen and ask how to help'},function(c)local f=ak(c,0.12,40);if T(c,f)then return false end;c.cash=c.cash-f;c.stress=v(0,(c.stress or 0)-10);return'-'..a.dollars(f)..'. '..b(false,'He bought a boat. He fishes and speaks to nobody but the fish.')end},{{false,'"I know of no suitcase"'},function(c,k)c.stress=B(100,(c.stress or 0)+15);c.mood=v(0,(c.mood or 60)-12);if not a.Foe.alive()then return a.Foe.make(k,'law',70,'lie')end;return b(false,'The corner of paper stayed on the table.')end}}},
ec_prof={t={false,'A coat repaid'},x={false,'The postcard of {m} did not lie. {n} is back: a professor, a hat, a case of books. {He|She} came to you first of all. "I promised to pay back."'},
o={{{false,'Take the money'},function(c)return aj(c,180+w(220))..b(false,', with interest, to the penny.')end},{{false,'"Pay it back to somebody else"'},{fame=14,mood=16},{false,'Five went to the capital that autumn. In coats.'}}}},
ec_noexam={t={false,'A warehouse sheet'},x={false,'{n} fills in your invoice at the warehouse. In {m} there was no money for the ticket. The margins of the sheet are full of formulas, small and neat. "One can study here too," {he|she} says without a smile.'},
o={{{false,'Pay for the studies now'},function(c)local f=ak(c,0.08,40);if T(c,f)then return false end;c.cash=c.cash-f;c.mood=B(100,(c.mood or 60)+12);P(8);return'-'..a.dollars(f)..'.'end,{false,'The oldest student of the year. {He|She} bought the coat {himself|herself}.'}},{{false,'Take the invoice and go'},{mood=-10,stress=6},{false,'At home you saw that a mistake in the invoice had been corrected. In your favour.'}}}},
ec_theft={t={false,'An old affair'},x={false,'The campaign is on, and {n} of the newspaper lays a yellowed police record before you. Old night affairs, your name, somebody else\'s purse. "It runs tomorrow. What will you tell the voters?"'},
o={{{false,'"Yes, I stole. Let me tell you why I stopped"'},function(c)if S(5,25)then x.ext.votes(c,8);return b(false,'The square listened with hats off. Votes +8.')end;x.ext.votes(c,-7);return b(false,'They remembered only the first word. Votes -7.')end},
{{false,'Buy the record'},function(c)local f=ak(c,0.12,50);if T(c,f)then return false end;c.cash=c.cash-f;return'-'..a.dollars(f)..'. '..b(false,'An article about cabbage ran instead.')end},{{false,'"A namesake"'},function(c)if S(6,10)then return b(false,'They believed it. The namesake is said to be hurt.')end;x.ext.votes(c,-14);return b(false,'The record bears your signature and a drawing of a tram. Votes -14.')end}}},
ec_ledger={t={false,'The second ledger'},x={false,'In the heat of the campaign {n} from accounts comes with a sack. In it is the second ledger, the one that shows what you took from the town purse. "I kept it, just in case. The case seems to have come."'},
o={{{false,'Return what was taken'},function(c)local i=a.Mayor;local f=B(i.took,v(60,M(c.cash*0.4)));if T(c,f)then return false end;c.cash=c.cash-f;i.took=v(0,i.took-f);i.susp=v(0,i.susp-25);x.ext.votes(c,4);return'-'..a.dollars(f)..'. '..b(false,'A gift to the town from an unknown person. Everybody knew which. Votes +4.')end},
{{false,'Buy silence'},function(c)local f=ak(c,0.15,60);if T(c,f)then return false end;c.cash=c.cash-f;return'-'..a.dollars(f)..'. '..b(false,'The sack was burned. Accounts left for the seaside.')end},
{{false,'Call it a forgery'},function(c)local i=a.Mayor;if w(100)<=45 then return b(false,'The handwriting was found illegible. The handwriting was hurt.')end;i.susp=B(100,i.susp+25);x.ext.votes(c,-15);return b(false,'The ledger smelled of your cologne. Votes -15, and more suspicion.')end}}},
})local cj={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function aN(c)local g=t.S(a.hero)if not c.alive or a.noEvents or not g or x.q[1]or(ad.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local R=a.Mayor and a.Mayor.camp
if R and H.voted~=R.day then
H.voted=R.day
local m=a.Street and a.Street.get and a.Street.get()local N={}if(a.Mayor.took or 0)>0 then N[#N+1]='ec_ledger'end
if m and(m.rep or 0)>=6 or c.traits and c.traits.record then N[#N+1]='ec_theft'end
if N[1]then local f,n=a.Foe.somebody();if x.push(N[w(#N)],{n=f,f=n,c=g})then return end end
end
for o,e in ipairs(H.due)do
if u()>=e.d then
if e.j and not a.Jobs.current then e.d=u()+180;e.w=(e.w or 0)+1;if e.w>12 then table.remove(H.due,o)end;return end
H.f=e.f
if x.push(e.k,{n=e.n,f=e.f,c=g,m=tostring(e.y)})then
table.remove(H.due,o);H.sown[e.k]=1;H.n=H.n+1
a.Past.add(x.say(x.defs[e.k].t,{})..b(false,': back came the year ')..e.y..b(false,'.'),true)end
return
end
end
if H.doc and u()>=(H.docDay or 0)then
H.docDay=u()+365
if c.health<85 or(c.illness or 0)>0 then c.illness=0;ai.heal(c,20);a.log(b(false,'Health'),H.doc..b(false,' called you in, examined and cured you. Free of charge.'))end
end
if u()>=H.next then
H.next=u()+260+w(300)local bR,N=ai.age(c),{}for _,s in ipairs(cj)do if not H.sown[s[1]]and bR>=s[2]and bR<=s[3]then N[#N+1]=s[1]end end
local j=N[1]and N[w(#N)]if j then local f,n=a.Foe.somebody();if x.push(j,{n=f,f=n,c=g})then H.sown[j]=1 end end
end
end
C.reg('echo',{reset=function()H.due,H.next,H.sown,H.n,H.doc,H.docDay,H.voted={},80+w(200),{},0,nil,nil,nil end,week_end=aN,extra=function()return{d=H.due,n=H.next,s=H.sown,k=H.n,o=H.doc,p=H.docDay,v=H.voted}end,setExtra=function(G)H.due,H.next,H.sown,H.n,H.doc,H.docDay,H.voted=G.d or{},G.n or u()+100,G.s or{},G.k or 0,G.o,G.p,G.v end,
})
end
do
local a=C.V
local B,v,M,Q=C.math.min,C.math.max,C.math.round,C.math.clamp
local b=a.L
local t,x,ai,aG=a.World,a.Scene,a.Hero,a.Jobs
local w=x.dice
local function K(U)return b(U[1],U[2])end
local function u()return a.elapsed or 0 end
local y={on={},seen={},no={},lines={}};a.Habit=y
local cl=3
local aH={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for j=2,13 do aH['fc_'..j]=2 end
for j in pairs(x.defs)do if j:match('^q_')or j:match('^d_')then aH[j]=aH[j]or 2 end end
y.ROUTINE=aH
local cn={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function ag(e)return e.k=='trip_offer'and'trip_offer:'..e.a.k or e.k=='trip_end'and'trip_end:'..(e.a.g or 1)or e.k end
local function aF(s)y.lines[#y.lines+1]={u(),s};if#y.lines>8 then table.remove(y.lines,1)end end
local function bV(s)return(s:gsub(' · .*$',''))end
function y.did(j,o,c5,bA,c4)if y.off or y.no[j]or y.on[j]then return false end
local s=y.seen[j]if s and s[1]==o then s[2]=s[2]+1 else s={o,1};y.seen[j]=s end
if s[2]<(c4 or cl)then return false end
y.on[j]={o,c5,bV(bA)};y.seen[j]=nil;a.dirty=true
return true
end
local bO={false,'From now on this settles itself, in one line of the weekly report. To cancel: Affairs, Habits.'}local function b6(e,o)return aH[e.k]and not(e.k=='hand_call'and o==1)and not(e.k:match('^care_')and o==#x.options(e))end
function y.scene(e,o)if y.busy or not b6(e,o)then return end
local l=x.options(e)[o]if y.did(ag(e),o,x.say(x.defs[e.k].t,e.a),l and x.say(l[1],e.a)or'',aH[e.k])then e.r=e.r..'\n'..K(bO)end
end
function y.button(e,z)if y.off or not e.i or not b6(e,e.i)or y.on[ag(e)]then return end
local j,s=ag(e),x.options(e)[e.i]if not s then return end
a.btn(8,B(z,640),464,54,b(false,'Always decide this way, do not ask'),function()C.tx(function()y.no[j]=nil;y.on[j]={e.i,x.say(x.defs[e.k].t,e.a),bV(x.say(s[1],e.a))};y.seen[j]=nil;e.r=e.r..'\n'..K(bO);return true end)
end)end
function y.trip(k,cr)local r,c=aG.current,a.person
if not r then return nil end
local F=k.m
if cr and w(12)<=(c.stats[5]or 5)+1 then F=F+v(1,M(F*0.6))end
local aw=w(12)<=((c.stats[4]or 5)+(c.stats[3]or 5))/2+1 and 3 or w(6)==1 and 1 or 2
local f=F*k.n+M(r.weeklyPay*({0,0.1,0.25})[aw])
local bl=({0,1,3})[aw]+(k.k=='study'and aw>1 and 3 or 0)c.cash=c.cash+f;c.energy=v(0,c.energy-12);c.mood=Q((c.mood or 60)+aw,0,100)if bl>0 then ai.gainCraft(c,r.craftId or 3,bl)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b(false,'a trip to ')..t.title(t.Cities()[k.c])..', '..k.n..b(false,' d: ')..'+'..a.dollars(f)..(bl>0 and b(false,', skill +')..bl or'')..(aw==1 and b(false,', nothing special')or'')
end
local al=x.push
local function cY(e,h)local av=x.defs[e.k]local l=x.options(e)[h[1]]if not l then return false end
local bv,c=l[2],a.person
if type(bv)=='table'and(bv.cash or 0)<0 and-bv.cash>c.cash*0.25 then return false end
local d,cW,aZ,co=x.q,a.screen,a.err,x.after
local cu=c.cash
x.q,y.busy={e},true
local O,ac=pcall(x.choose,h[1])local cN=x.q;x.q,y.busy=d,nil
for _,G in ipairs(cN)do if G~=e then d[#d+1]=G end end
a.screen,a.err,x.after=cW,aZ,co
if not O or not ac or not e.r then return false end
local p=c.cash-cu
aF(x.say(av.t,e.a)..': '..a.lower(h[3])..(p~=0 and not h[3]:find('$',1,true)and' ('..(p>0 and'+'or'-')..a.dollars(math.abs(p))..')'or''))return true
end
function x.push(j,k)local h=not y.off and aH[j]and y.on[ag({k=j,a=k or{}})]if not h or y.busy then return al(j,k)end
local f=#x.q
if not al(j,k)then return false end
local e=x.q[f+1]if not e then return true end
if j=='trip_offer'and h[1]<=2 then local s=y.trip(e.a,h[1]==2);if s then table.remove(x.q,f+1);aF(s);a.log(b(false,'Business trip'),s)end
else table.remove(x.q,f+1);if not cY(e,h)then table.insert(x.q,f+1,e)end end
return true
end
local cZ=aG.workShift
function aG.workShift(c2)local k,A=cZ(c2)local V=aG.pendingEvent
if V then
V.key='shift:'..(aG.lastEventIdx or 0)local h=not y.off and y.on[V.key];local l=h and V.opts[h[1]]if l then
local aZ=a.err
if l[2]then l[2]()end
aG.pendingEvent=nil;a.err=aZ;aF(V.title..': '..a.lower(h[3]))end
end
return k,A
end
local cU=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(aK)local V=aG.pendingEvent
if V and V.key then for o,l in ipairs(V.opts)do if l[2]==aK and aK then
if y.did(V.key,o,V.title,l[1]:gsub(' %(.*$',''))then aF(V.title..b(false,': settles itself from now on'))end
end end end
return cU(aK)end
local c_=a.Events.spawn
function a.Events.spawn(aL,g)local V=c_(aL,g)local h=not y.off and y.on['world:'..aL]
if h and a.Events.pending==V and V then
local j=a.Events.KINDS[aL];local l=j.o[h[1]];local aZ=a.err
if l and l[2]and l[2](a.person,{cid=V.cid or V.seen or t.S(a.hero)or 1,left=V.left})==false then l=j.o[#j.o];if l[2]then l=nil end;h={0,'',l and K(l[1])or''}elseif l then l={l[1]}end
if l and(not l[2]or l[2](a.person,{cid=V.cid or V.seen or t.S(a.hero)or 1,left=V.left})~=false)then a.Events.pending=nil;aF(K(j.t)..': '..a.lower(h[3]))end
a.err=aZ
end
return V
end
function y.world(aL,o)if not cn[aL]then return end
local j=a.Events.KINDS[aL]
if y.did('world:'..aL,o,K(j.t),(K(j.o[o][1]):gsub(' %(.*$','')))then aF(K(j.t)..b(false,': settles itself from now on'))end
end
function y.friend(b5,o,bA)local s=b(false,'A friend asks')..': '..K(a.Social.ASKS[b5])
if y.did('friend:'..b5,o,s,(bA:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then aF(s..b(false,': settles itself from now on'))end
end
function y.settleFriend()local ac=a.Social.pendingReq;local h=not y.off and ac and y.on['friend:'..ac.tpl]
if not h then return false end
local ae=ac.name
if not a.Social.settle(h[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
aF(ae..', '..K(a.Social.ASKS[ac.tpl])..': '..a.lower(h[3]));return true
end
function y.line()local s={}for _,G in ipairs(y.lines)do if u()-G[1]<=8 then s[#s+1]=G[2]end end
y.lines={}return s[1]and b(false,'As usual. ')..table.concat(s,'; ')..'.'or nil
end
local function I()local af={};for j,h in pairs(y.on)do af[#af+1]={j,h}end;table.sort(af,function(k,A)return k[1]<A[1]end);return af end
local function aJ()a.header(b(false,'Habits'))
local z=a.wrap(b(false,'These settle themselves, in one line of the weekly report. Tap a line to be asked again.'),74,444,22,3)+8
local ba=I()if not ba[1]then a.wrap(b(false,'Nothing yet. Answer a familiar page the same way three times and it will stop taking the screen.'),z,444,24)end
local k,A=a.pager(528,#ba,6)for o=k,A do
local j,h=ba[o][1],ba[o][2]a.btn(8,z,464,56,'',function()C.tx(function()y.on[j]=nil;y.no[j]=1;return true end)end)a.bold(18,z+6,h[2],440,18);a.text(18,z+29,h[3],440,17);z=z+61
end
a.btn(8,600,464,54,y.off and b(false,'Habits are off: ask about everything')or b(false,'Habits are on'),function()C.tx(function()y.off=not y.off or nil;return true end)end)
a.bottom(a.go('deals'))end
C.reg('habit',{reset=function()y.on,y.seen,y.no,y.lines,y.busy,y.off={},{},{},{},nil,nil end,extra=function()return{o=y.on,s=y.seen,n=y.no,x=y.off and 1 or nil}end,setExtra=function(G)y.on,y.seen,y.no,y.lines=G.o or{},G.s or{},G.n or{},{};y.off=G.x==1 or nil end,
deal_cards=function(an)local f=#I();if f>0 or y.off then an[#an+1]={y.off and b(false,'Habits are off')or b(false,'Habits: settled for you · ')..f,a.go('habits')}end end,screens={habits=aJ},})
end
