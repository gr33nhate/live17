local r=L17
do
local a=r.V
local H,ac,K,L,G=r.math.fl,r.math.min,r.math.max,r.math.round,r.math.clamp
local b,aC=a.L,a.roll
local k,aq,ep,M,aD=a.World,a.Civic,a.Items,a.Town,a.Biz
local function J(C)return b(C[1],C[2])end
local aT=36
local x={pick=nil}a.Ward=x
local b6={{false,'the centre'},{false,'a suburb'},{false,'over the river'},{false,'the outskirts'}}local c_={{false,'Riverside'},{false,'The Limes'},{false,'The Hill'},{false,'Gardens'},{false,'Belleview'},{false,'The Oaks'}}
local cZ={{false,'Old Row'},{false,'Backwater'},{false,'Far End'},{false,'Brickyard'},{false,'The Sands'},{false,'Gullies'}}local cT={{false,'Cherry Row'},{false,'Newgate'},{false,'The Mills'},{false,'Northside'},{false,'Southside'},{false,'Coachway'}}
function x.count(g)return M.districts(k.Cities()[g])end
local function bW(g,j)local s=x.count(g)if s<2 then return 0 end
local z=aC(g*37,981,100)<=45 and 1 or 1+aC(g*41,982,s-1)local q=aC(g*43,983,s-1)local d=(z+q-1)%s+1
return j==z and 1 or j==d and-1 or 0
end
function x.name(g,j)local s=x.count(g)if s<2 then return b(false,'Village')end
if j==1 then return b(false,'Centre')end
local z=bW(g,j)local dY=z>0 and c_ or z<0 and cZ or cT
return J(dY[(aC(g*47,984,6)+j)%6+1])end
function x.kind(j)return J(b6[j]or b6[4])end
function x.of(l)return H((l-1)/aT)+1 end
function x.base(g,j)local i=k.Cities()[g]local dZ=i.d and i.d.poor and i.d.poor/K(1,i.d.pop or 1)or 0.3
local C=4.2+(i.class or 1)*0.6-dZ*3+bW(g,j)*3+aC(g*53+j,985,3)-2
return G(L(C),1,10)end
function x.shift(g,j)return bW(g,j)*3 end
local bQ={}function x.info(g,j)local al=M.plan(g)local u=bQ[g..':'..j]if u and u.plan==al then return u end
u={plan=al,houses=0,works=0,land=0,police=false,smoke=0,green=0}bQ[g..':'..j]=u
local P,s,bm=0,0,0
for l=(j-1)*aT+1,ac(al.n,j*aT)do
local w=al[l]local B=w.t=='own'and w.o
local e=w.t=='obj'and w.open and w.k or B and B.k=='m'and not B.w and(tonumber(B.s)or B.s)or w.t
if w.t=='house'then u.houses=u.houses+1;P=P+(w.c or 5);s=s+1
elseif w.t=='obj'then u.works=u.works+1;P=P+(w.open and M.grade(g,w.k,w.u)or 2);s=s+1
elseif w.t=='ruin'then bm=bm+1;u.land=u.land+1;P=P+1.5;s=s+0.5
elseif w.t=='free'or w.t=='wood'or w.t=='field'or B and(B.k=='lot'and(not B.b or B.b~='house'and B.b~='bld')or B.k=='clear')then u.land=u.land+1
else u.works=u.works+1 end
if e==4 then u.police=true elseif e==13 or e==15 or e==18 then u.smoke=u.smoke+1 elseif e=='park'or e=='sq'or e==12 or e==9 then u.green=u.green+1 end
if B and B.k=='shop'then u.smoke=u.smoke+1 end
end
u.cond=G(L(P/K(1,s)),1,10)u.wealth=G(x.base(g,j)+ac(1,u.green)-(u.smoke>=3 and 1 or 0)-(bm>=12 and 2 or bm>=8 and 1 or 0),1,10)local i=k.Cities()[g]u.safe=G(L((i.d and i.d.safe or 5)+(u.wealth-5)*0.5+(u.police and 1 or 0)),1,10)
return u
end
function x.word(Z)return Z>=9 and b(false,'very rich')or Z>=7 and b(false,'rich')or Z>=5 and b(false,'of modest means')or Z>=3 and b(false,'poor')or b(false,'destitute')end
function x.land(g,l)local j=x.of(l);return(0.7+0.06*x.base(g,j))*(j==1 and x.count(g)>1 and 1.1 or 1)end
function x.trade(t)return 0.8+0.04*x.info(t.cid,x.firm(t)).wealth end
local function bJ(t)for l,w in pairs(M.own[t.cid]or{})do if w.f==t.id and w.k=='firm'then return l end end
end
function x.firm(t)if not t.id then return t.d or 1 end
local l=bJ(t)if not l then M.settle(t.cid);l=bJ(t)end
return G(l and x.of(l)or 1,1,x.count(t.cid))end
function x.raid(t,j)local g=t.cid
local i=k.Cities()[g]local u=x.info(g,j or x.firm(t))local d6=a.Street and a.Street.get()or{cop={},turf={}}local af=a.Power
return a.Odds.calc(8,{{(u.wealth-5)*3,u.wealth>5 and{false,'a rich district'}or{false,'a poor district'}},
{((i.d and i.d.safe or 5)-5)*2,{false,'order in the town'}},{(af.law(g)-5)*0.8,af.law(g)>5 and{false,'a strict country'}or{false,'weak laws'}},{u.police and 6 or 0,{false,'a station nearby'}},{a.Street and a.Street.heat(g)/6 or 0,{false,'you are wanted'}},
{af.paid(g)and-12 or 0,{false,'the police chief is bought'}},{af.roofed(g)and-9 or 0,{false,'the mayor covers you'}},{-(d6.turf[g]or 0)/12,{false,'the streets are yours'}},{((t.level or 1)-1)*2,{false,'a large scale'}},
{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
function x.open(g,ba,j)local R,t
if ba==6 and a.Under then R,t=a.Under.openBookie(g,false,60)else R,t=aD.openNew(g,ba,60)end
if not R then return false,t end
a.Power.settle(aD.firms[#aD.firms],{d=j})return true
end
function x.moveCost(t)return K(20,L(aD.FORMATS[t.fmt][4]*0.25))end
function x.move(t,j)local d,s=a.person,x.moveCost(t)if d.cash<s then return false,b(false,'You are short of ')..a.dollars(s-d.cash)..'.'end
local bq=bJ(t)return r.tx(function()
if bq then M.own[t.cid][bq]=nil;M.touch()end
if not a.Power.settle(t,{d=j})then if bq then M.own[t.cid][bq]={k='firm',f=t.id};M.touch()end;a.err=b(false,'No room there.');return false end
d.cash=d.cash-s
a.log(b(false,'Business'),t.name..b(false,': moved by night, ')..x.name(t.cid,j)..'.')
return true
end)end
local function dC()for s,t in ipairs(aD.firms)do if x.pick and t.id==x.pick.id then return t,s end end end
local function dv()local B=x.pick
local t=B and B.id and dC()local Q=k.S(a.hero)local g=t and t.cid or Q
local i=g and k.Cities()[g]
if not B or B.id and not t or not i or i.ghost then a.screen='business';return end
local aJ=aD.FORMATS[t and t.fmt or B.fmt]local by=t and x.firm(t)a.header(t and b(false,'The risk of a raid')or b(false,'In which district?'),(t and t.name or b(aJ[2],aJ[3])..' · '..a.dollars(aJ[4]+60))..' · '..k.title(i))
local s,c=x.count(g),76
for j=1,s do
local u=x.info(g,j)local bT,a3=x.raid(t or{cid=g,level=1},j)a.card(8,c,464,88,function()if not t then
a.confirm(b(false,'Open an illegal business?'),b(aJ[2],aJ[3])..', '..x.name(g,j)..'. '..b(false,'Weekly raid risk ')..bT..b(false,'%. Price ')..a.dollars(aJ[4]+60)..'.',function()
local R,n=x.open(g,B.fmt,j)if R then a.open('business',1)else a.err=n end
end,b(false,'Open'))elseif j==by then a.err=b(false,'The business is already here.')elseif Q~=g then a.err=b(false,'You must be in the town to move it.')
else a.confirm(b(false,'Move the business?'),x.name(g,j)..b(false,', raid risk ')..bT..b(false,'% a week. A cart, a night and silence: ')..a.dollars(x.moveCost(t))..'.',function()local R,n=x.move(t,j);if not R then a.err=a.err or n end end,b(false,'Move'))end
end)if j==by then a.ink(8,c+6,6,76)end
a.bold(22,c+7,x.name(g,j)..(s>1 and j>1 and' · '..x.kind(j)or'')..(j==by and b(false,' · here')or''),330,20)a.bold(360,c+5,bT..'%',102,26,true)a.text(22,c+35,b(false,'Wealth ')..u.wealth..b(false,' · houses ')..u.cond..b(false,' · order ')..u.safe,440,17)
a.text(22,c+60,#a3>0 and a.Odds.why(a3,3)or'',440,16)c=c+94
end
c=c+6
local af=a.Power
local a_=a.Politics.mayorCid==g
if Q==g then
a.btn(8,c,464,54,b(false,'Police chief: ')..(af.paid(g)and b(false,'on your side')or af.knownChief(g)==false and b(false,'honest')or b(false,'have a talk')),function()af.go({k='chief',back='shady'})end)
if not a_ then a.btn(8,c+60,464,54,b(false,'Mayor: ')..(af.roofed(g)and b(false,'covers you, days left ')..af.roofed(g)or af.known(g)==false and b(false,'honest')or b(false,'have a talk')),function()af.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b(false,'In a rich district people pay more, and complain more. In a poor one nobody has seen anything.'),c,444,22,3)end
a.bottom(function()if t then a.open('business',1)else a.open('business',3)end end)
end
function x.choose(ba)x.pick={fmt=ba};a.screen='shady'end
function x.risk(t)x.pick={id=t.id};a.screen='shady'end
local function dW(w)if w.t=='own'then return w.o.k=='m'and 3 or(w.o.k=='lot'or w.o.k=='clear')and 99 or 1 end
if w.t=='obj'then return aq.private(w.k)and 4 or 2 end
if w.t=='house'then return 5 end
if w.t=='free'or w.t=='wood'or w.t=='field'or w.t=='ruin'then return 99 end
return 2
end
function x.list(g,j)local al,y=M.plan(g),{}for l=(j-1)*aT+1,ac(al.n,j*aT)do
local q=dW(al[l])if q<99 then y[#y+1]={i=l,s=q,c=al[l].c or 0,k=al[l].k or 0}end
end
table.sort(y,function(p,A)if p.s~=A.s then return p.s<A.s end;if p.k~=A.k then return p.k<A.k end;if p.c~=A.c then return p.c>A.c end;return p.i<A.i end)return y
end
local function dO(g,l,w,a7)local q
if w.t=='obj'then
if not w.open then q=b(false,'closed')else local O=M.grade(g,w.k,w.u);q=b(false,'condition ')..M.word(O)..', '..O..'/10'end
elseif w.t=='house'then q=b(false,'condition ')..M.word(w.c or 5)..', '..(w.c or 5)..'/10'elseif w.t=='own'then q=w.o.w and b(false,'works, weeks ')..w.o.w or w.o.k=='m'and b(false,'built by the town')or b(false,'yours')
else q=w.t~='hall'and w.t~='park'and w.t~='church'and b(false,'private')or b(false,'of the town')end
if a7[l]then q=q..b(false,' · for sale')end
local B=w.t~='own'and a.Owner.of(g,l)if B and not B.town then q=q..' · '..B.name end
return q
end
local function dz()local g=M.cid or k.S(a.hero)local i=g and k.Cities()[g]if not i then a.screen='map';return end
M.settle(g)local s=x.count(g)a.header(k.title(i)..b(false,': buildings'),b(false,'by district, tap to see it on the plan'))
local au={}for j=1,s do au[j]=x.name(g,j)end
a.tabs(au)local j=a.filter
M.d=j
if i.ghost then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
local u=x.info(g,j)a.bold(16,212,b(false,'District: ')..x.word(u.wealth)..(s>1 and', '..x.kind(j)or''),290,19)
a.btn(312,206,160,42,b(false,'Figures ›'),function()a.open('town_sum',1)end)a.bar(246,b(false,'Wealth'),u.wealth);a.bar(272,b(false,'Houses'),u.cond);a.bar(298,b(false,'Order'),u.safe)a.text(16,327,b(false,'Dwellings ')..u.houses..b(false,' · other buildings ')..u.works..b(false,' · empty plots ')..u.land,448,16)
local y=x.list(g,j)local al,a7=M.plan(g),{}if g==k.S(a.hero)then a7=a.Owner.notice(g)end
local p,A=a.pager(718,#y,6)for e=p,A do
local l=y[e].i
local c=352+(e-p)*60
a.card(8,c,464,55,function()M.show(g,l);M.back=nil end)a.bold(18,c+6,M.nameOf(g,l),420,19)
a.text(18,c+31,dO(g,l,al[l],a7),420,16)a.bold(446,c+12,'›',22,26)end
a.bottom(a.go('town'))end
function x.show(g,j)M.cid=g;a.open('wards',j or 1)end
r.reg('ward',{reset=function()x.pick,bQ=nil,{}end,screens={wards=dz,shady=dv}})
end
do
local a=r.V
local H,ac,K,L,G=r.math.fl,r.math.min,r.math.max,r.math.round,r.math.clamp
local b,aC=a.L,a.roll
local k,D,aV,a6=a.World,a.Hero,a.Scene,a.Week
local aY=aV.dice
local function J(C)return b(C[1],C[2])end
local function T()return a.elapsed or 0 end
local S={{{false,'A café'},160,26,1,0,{{false,'Pies and tea'},{false,'Workers\' lunches'},{false,'Coffee and cakes'},{false,'A fish day'}},9},{{false,'A barber\'s shop'},90,15,1,0,{{false,'Short cuts'},{false,'Curls'},{false,'A shave and the news'},{false,'As in the magazine'}},2},
{{false,'A hotel'},700,92,2,0,{{false,'Cheap and clean'},{false,'Family rooms'},{false,'Rooms with a view'},{false,'For business guests'}},9},{{false,'A cinema'},900,120,2,1908,{{false,'A comedy'},{false,'A tearful drama'},{false,'Spies'},{false,'A fairy tale'}},23},
{{false,'Your own newspaper'},520,70,2,0,{{false,'Town news'},{false,'A serial novel'},{false,'Prices and notices'},{false,'Satire'}},15},{{false,'Haulage'},600,80,1,0,{{false,'Furniture and moving'},{false,'Morning milk'},{false,'Timber and brick'},{false,'Mail and parcels'}},19},
{{false,'A farm'},350,48,1,0,{{false,'Potatoes and onions'},{false,'Milk and cheese'},{false,'Apples and honey'},{false,'Flowers'}},8},{{false,'A restaurant'},1100,142,3,0,{{false,'Sea menu'},{false,'Old cooking'},{false,'Music and dancing'},{false,'Business lunches'}},20},
{{false,'A bakery'},140,23,1,0,{{false,'Black bread'},{false,'Buns'},{false,'Cakes to order'},{false,'Meat pie'}},20},{{false,'A coffee house'},240,37,2,0,{{false,'Strong and fast'},{false,'With milk and a paper'},{false,'Coffee and chess'},{false,'Hot chocolate'}},20},
{{false,'A shop'},320,45,1,0,{{false,'Bread, salt, matches'},{false,'Clothes and shoes'},{false,'Everything for the home'},{false,'Gifts and sweets'}},9},{{false,'A business centre'},1900,225,3,1925,{{false,'Lawyers and notaries'},{false,'Insurance societies'},{false,'Engineers and draughtsmen'},{false,'Small firms, a room each'}},11},
}local v={l={}}local _={}a.Serv=_
_.KIND=S
function _.list()return v.l end
local function aQ(f,w)return(aC(f.c*13+f.k*7,861+a.year*12+a.current(),4)+w*(f.c%2==0 and 1 or 3))%4 end
local function cG(f)local s=0;for W,h in ipairs(v.l)do if h~=f and h.k==f.k and h.c~=f.c then s=s+1 end end;return s end
function _.cost(f)return L(S[f.k][2]*0.6*f.v)end
function _.week(f,ea)local j,i=S[f.k],k.Cities()[f.c]local as=ac(1.5,0.55+i.class*0.17+((i.d and i.d.care or 5)-5)*0.03)local dS=a.Civic.econState(i).id
if dS=='decline'then as=as*0.7 end
if a.Past and a.Past.ruinLevel(f.c)>20 then as=as*0.45 end
local dN=({0.6,0.9,1.15,1.4})[aQ(f,f.o)+1]*(1-ac(5,f.same or 0)*0.07)local d2=f.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local bL=j[3]*0.85*(0.75+f.v*0.25)*as*dN*d2*(0.4+f.r/100)*(1+ac(4,cG(f))*0.12)*(1+D.craftLevel(a.person,j[7])/400)
if not ea then bL=bL*(80+aY(40))/100 end
local bS=j[3]*0.7*(0.8+f.v*0.2)+(f.m and 6+j[3]*0.1 or 0)if a.Block.has(f.c)then bS=bS*0.85 end
return L(bL),L(bS)end
function _.open(e,cp)local d,g=a.person,cp or k.S(a.hero);local j=S[e];local i=k.Cities()[g]
if i.class<j[4]then a.err=b(false,'Too few people here. A bigger town is needed.');return false end
for W,f in ipairs(v.l)do if f.c==g and f.k==e then a.err=b(false,'You already have one here.');return false end end
if#v.l>=30 then a.err=b(false,'Thirty houses are an empire already.');return false end
if d.cash<j[2]then a.err=b(false,'You are short of ')..a.dollars(j[2]-d.cash)..'.';return false end
return r.tx(function()d.cash=d.cash-j[2];v.l[#v.l+1]={k=e,c=g,v=1,r=40,o=1,same=0,y=a.year,m=cp and true or nil}
a.log(b(false,'Business'),J(j[1])..', '..k.title(i)..b(false,': the doors are open.'));if a.Past then a.Past.add(J(j[1])..b(false,': your own business in ')..k.title(i)..'.')end
v.i=#v.l;return true
end)end
function _.stand(f)
local d=a.person
if k.S(a.hero)~=f.c then a.err=b(false,'The house is in ')..k.title(k.Cities()[f.c])..'.';return false end
if f.day==T()then a.err=b(false,'You have been here today.');return false end
if d.energy<20 then a.err=b(false,'No strength to smile.');return false end
if not a6.spend(120)then return false end
return r.tx(function()f.day=T();d.energy=d.energy-12;f.r=ac(100,f.r+3)local A=1;for w=2,4 do if aQ(f,w)>aQ(f,A)then A=w end end
f.hint={m=a.year*12+a.current(),o=A}a.err=b(false,'You talked to people. This month they all want one thing: ')..a.lower(J(S[f.k][6][A]))..'.'
return true
end)end
local function aI()return v.l[v.who or 1]end
local function d_(s)local f=aI();if f then f.r=G(f.r+s,5,100)end end
aV.ext.hrep=function(W,C)d_(C);return b(false,'The good name of the house ')..(C>0 and'+'or'')..C..'.'end
aV.add({sv_rat={t={false,'A guest with a tail'},x={false,'A mouse sits in the middle of the room washing its paws. The public pretends it was your idea.'},o={
{{false,'Give it a name and a place'},{hrep=6,mood=8},{false,'Her name is Clara. People come to see her.'}},{{false,'Send for a cat · $3'},{cash=-3,hrep=3},{false,'The cat sat down by the mouse. Now there are two of them.'}}}},
sv_debt={t={false,'On credit'},x={false,'An old teacher has paid "tomorrow" for three months. He writes it all down and has never been wrong.'},o={{{false,'Tear up the bill'},{hrep=8,cash=-6,honor=1},{false,'Next morning his whole old class came to you. The class of thirty years ago.'}},{{false,'Ask him to pay'},{cash=6,hrep=-5},{false,'He paid in coins, in a neat pile, exactly.'}}}},
sv_insp={t={false,'An inspection'},x={false,'The inspector ran a finger along the shelf, looked at the finger, then at you. The finger is clean. The inspector is upset.'},o={
{{false,'Treat the inspector on the house'},{hrep=2,dirt=2},{false,'The word "exemplary" appeared in the report.'}},{{false,'Wait till the end'},{stress=6,hrep=5},{false,'One wrong comma was found on the sign. It was corrected before witnesses.'}}}},
sv_star={t={false,'A celebrity'},x={false,'A famous singer came in, sat in the corner and asked to let nobody in. Forty people stand at the door.'},o={
{{false,'Close the doors'},{hrep=10,mood=6},{false,'She signed the wall. The wall is no longer washed.'}},{{false,'Let them in for a dollar each'},{cash=40,hrep=-10},{false,'She left through the kitchen and sang a song about it.'}}}},
sv_flood={t={false,'The pipe'},x={false,'A pipe burst. Water to the ankles, the guests lifted their feet and carry on.'},o={{{false,'Call a plumber · $12'},{cash=-12,hrep=3},{false,'The plumber fixed it and stayed till closing.'}},{{false,'Fix it yourself'},{energy=-18,skl=1,hrep=-2},{false,'The leak was found. Then a second one.'}}}},
sv_rival={t={false,'A rival'},x={false,'Exactly the same house opened across the street. Even the curtains match. The owner waves to you.'},o={{{false,'Wave back and be better'},{energy=-12,hrep=7},{false,'In a month he came to you as a guest and liked it.'}},{{false,'Cut the price'},{cash=-15,hrep=3},{false,'So did he. The town had a splendid month.'}}}},
sv_wed={t={false,'A wedding'},x={false,'They ask you to host a wedding for a hundred. Tomorrow. The bride has chosen where to cry.'},o={{{false,'Take it on'},{cash=32,energy=-25,hrep=6},{false,'Everybody cried, the cook too. The onions were praised.'}},{{false,'Decline with good wishes'},{hrep=-1,stress=-2},{false,'They hung your card where all could see it.'}}}},
})local b5={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function em(d,aO)if not d.alive then return end
local P=0
for e=#v.l,1,-1 do local f=v.l[e]local p,A=_.week(f);f.last=p-A;P=P+p-A
f.same=(f.was==f.o)and ac(5,(f.same or 0)+0.5)or 0;f.was=f.o
local dE=aQ(f,f.o)f.r=G(f.r+({-2,0,1,2})[dE+1],5,(k.S(a.hero)==f.c or f.m)and 100 or K(45,f.r-2))if f.m and f.r<80 and aY(3)==1 then local aF=1;for w=2,4 do if aQ(f,w)>aQ(f,aF)then aF=w end end;if aY(3)>1 then f.o=aF end end
end
if P>250 then P=P-L((P-250)*0.35)end
v.sum=P
if P>=0 then d.cash=d.cash+P;if aO and P>0 then aO.earned=(aO.earned or 0)+P end
else
local cE=-P
if d.cash>=cE then d.cash=d.cash-cE
else d.cash=0;local Z=1;for e,f in ipairs(v.l)do if(f.last or 0)<(v.l[Z].last or 0)then Z=e end end
local f=table.remove(v.l,Z);local q=J(S[f.k][1])..', '..k.title(k.Cities()[f.c])..b(false,': nothing to pay with, the house has closed.');a.log(b(false,'Business'),q);if aO then aO.stopReason=q end end
end
if a.noEvents or aV.q[1]or T()<(v.next or 0)then return end
for e,f in ipairs(v.l)do if f.c==k.S(a.hero)and aY(4)==1 then v.who=e;v.next=T()+28;aV.push(b5[aY(#b5)],{c=f.c});return end end
end
local function dd()local d,av=a.person,v.net
a.header(J(S[av][1])..b(false,': the chain'),b(false,'branches all over the country'))
a.btn(8,76,464,50,b(false,'Another kind of house'),function()local s={};for W,h in ipairs(v.l)do s[h.k]=(s[h.k]or 0)+1 end;for m=1,#S do local e=(av+m-1)%#S+1;if(s[e]or 0)>=2 then v.net=e;a.page=1;return end end end)a.text(16,136,b(false,'A manager runs it from the first day.'),448,17)
local y,dL={},k.C(a.hero)for F,i in ipairs(k.Cities())do if not i.ghost and i.country==dL and i.class>=S[av][4]then local cw;for W,h in ipairs(v.l)do if h.c==F and h.k==av then cw=true end end;if not cw then y[#y+1]=F end end end
local p,A=a.pager(628,#y,7)
if#y==0 then a.wrap(b(false,'You are everywhere in this country. Abroad is left.'),180,444,26)end
for B=p,A do local F=y[B];local i=k.Cities()[F];local c=166+(B-p)*64
a.btn(8,c,464,58,k.title(i)..' · '..a.Civic.econState(i).tag..' · '..a.dollars(S[av][2]),function()a.confirm(b(false,'Open a branch?'),J(S[av][1])..', '..k.title(i)..'. '..a.dollars(S[av][2])..'.',function()_.open(av,F);v.i=nil end,b(false,'Open'))end)end
a.bottom(function()v.far=nil end)end
local function c6()if v.far and v.net then return dd()end
local d,g=a.person,k.S(a.hero);local i=g and k.Cities()[g]if i and i.ghost then g=nil end
a.header(b(false,'Houses for people'),b(false,'restaurants, shops, cinemas, offices'))
a.bold(16,84,b(false,'A week gives: ')..a.dollars(v.sum or 0),448,20)a.text(16,114,b(false,'Every month the town wants something else. Ask.'),448,18)a.tabs({b(false,'Mine'),b(false,'Open')})
local f=v.i and v.l[v.i]if a.filter==1 and f then
local j=S[f.k];local p,A=_.week(f,true)a.bold(16,210,J(j[1])..', '..k.title(k.Cities()[f.c]),448,21)a.bar(240,b(false,'Good name'),f.r,100)a.text(16,268,b(false,'Expected this week ')..a.dollars(p)..b(false,', costs ')..a.dollars(A)..(f.last and b(false,', last ')..a.dollars(f.last)or''),448,17)
a.bold(16,298,b(false,'What to offer people:'),448,18)for w=1,4 do local dH=f.hint and f.hint.m==a.year*12+a.current()and f.hint.o==w
a.btn(8,324+(w-1)*52,464,47,(f.o==w and'● 'or'○ ')..J(j[6][w])..(dH and b(false,' · wanted now')or''),function()r.tx(function()f.o=w;return true end)end)end
a.btn(8,536,464,50,b(false,'Spend time with people · 2 h'),function()_.stand(f)end)a.btn(8,591,228,46,f.v>=4 and b(false,'No room to grow')or b(false,'Expand · ')..a.dollars(_.cost(f)),function()if f.v>=4 then return end;if d.cash<_.cost(f)then a.err=b(false,'Not enough money.');return end
r.tx(function()d.cash=d.cash-_.cost(f);f.v=f.v+1;return true end)end)a.btn(244,591,228,46,f.m and b(false,'Dismiss the manager')or b(false,'Hire a manager'),function()r.tx(function()f.m=not f.m or nil;return true end)end)local bY=L(S[f.k][2]*(0.35+f.v*0.2)*(0.5+f.r/150))
a.btn(8,641,464,42,b(false,'Sell · ')..a.dollars(bY),function()a.confirm(b(false,'Sell the house?'),J(j[1])..'. '..b(false,'They offer ')..a.dollars(bY)..'.',function()r.tx(function()d.cash=d.cash+bY;table.remove(v.l,v.i);v.i=nil;return true end)end,b(false,'Sell'))end)
a.bottom(function()v.i=nil end);return
end
if a.filter==1 then
if#v.l==0 then a.wrap(b(false,'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'),220,444,26)end
local s={};for W,h in ipairs(v.l)do s[h.k]=(s[h.k]or 0)+1;if s[h.k]==2 then v.net=v.net and s[v.net]and s[v.net]>=2 and v.net or h.k end end
local p,A=a.pager(628,#v.l,6)if next(s)and v.net and(s[v.net]or 0)>=2 then a.btn(8,562,464,54,b(false,'Chain: open in another town'),function()v.far=true;a.page=1 end)end
for e=p,A do local h=v.l[e];local c=208+(e-p)*58
a.card(8,c,464,53,function()v.i=e end)a.bold(20,c+5,J(S[h.k][1])..', '..k.title(k.Cities()[h.c]),440,18);a.text(20,c+29,b(false,'name ')..h.r..b(false,' · week ')..a.dollars(h.last or 0)..(cG(h)>0 and b(false,' · chain')or''),440,16)end
elseif not g then a.wrap(b(false,'Open where there are people.'),220,444,26)else
local c,y=208,{}for e,j in ipairs(S)do if a.year>=j[5]then y[#y+1]=e end end
local p,A=a.pager(628,#y,6)for B=p,A do local e=y[B];local j=S[e];do
a.btn(8,c,464,56,J(j[1])..' · '..a.dollars(j[2])..(i.class<j[4]and b(false,' · needs a bigger town')or b(false,' · up to ')..a.dollars(j[3])..b(false,'/wk')),function()if i.class<j[4]then _.open(e);return end
a.confirm(b(false,'Open: ')..J(j[1])..'?',k.title(i)..'. '..b(false,'Price ')..a.dollars(j[2])..b(false,'. Without the owner or a manager the good name melts.'),function()if _.open(e)then a.filter=1 end end,b(false,'Open'))
end);c=c+62 end end
end
a.bottom(a.back)end
r.reg('serv',{reset=function()v={l={}}end,week_end=em,extra=function()return v end,setExtra=function(h)v=h or{};v.l=v.l or{}end,deal_cards=function(ao)ao[#ao+1]={#v.l>0 and b(false,'Houses: ')..#v.l..b(false,' · week ')..a.dollars(v.sum or 0)or b(false,'Open a café, a hotel, a cinema, a farm'),function()v.i,v.far=nil,nil;a.open('serv',#v.l>0 and 1 or 2)end}end,
screens={serv=c6},})
end
do
local a=r.V
local H,ag,ac,K,L,G=r.math.fl,r.math.abs,r.math.min,r.math.max,r.math.round,r.math.clamp
local b=a.L
local k,aq,aa,D,E=a.World,a.Civic,a.Know,a.Hero,a.Store
local o={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=o
local function Q()return k.S(a.hero)end
local function cx()a.screen=Q()and'place'or'map'end
function o.topBar(dV)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for l=0,2 do a.ink(15,46+l*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b(false,'Menu'))
local cQ=a.weekday()a.bold(68,39,a.weekdays()[cQ],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b(false,'Calendar'))if dV and a.sel~=a.hero and k.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b(false,'Set off'),138,19,true)
elseif a.Week then
local b4=a.Jobs and a.Jobs.current
local p,A=b(false,'Shift'),b(false,'ahead')if a.Trip and a.Trip.away()then p,A=b(false,'Away'),b(false,'week plan')elseif a.Runs and a.Runs.away()then p,A=b(false,'On a run'),b(false,'the way home')
elseif not b4 then p,A=b(false,'No job'),b(false,'week plan')elseif cQ>5 then p,A=b(false,'Day off'),b(false,'week plan')elseif b4.lastShiftDay==a.elapsed then A=b(false,'is over')end
a.line(200,36,200,77)a.bold(208,39,p,122,18);a.text(208,58,A,122,16);a.bold(333,43,'›',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b(false,'Week plan'))end
o.skips(77)end
function o.live(s)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then o.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(s)
end
function o.resume()local t=o.from
o.from=nil
if t and r.screens[t[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=t[1],t[2],t[3],true
else a.screen=Q()and'place'or'map'end
end
local cY={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
place={26,24,'A(A+B+B,@,@-B-B.C.?.?/@/@0?0C0A0A1>1>2A2A3=3=4A4A5=5=6<6A6A7<7<8F8F9G9;9<9<:F:F;<;<<><=<==<=<>=>=?<?<@=@=A<A<B>B>C<CFCFD FD<D<EFE+E+F*FFF>F>G+G+H,H,I+I+J,J,K+K+L,L,M+M+N,N,O+O+P,P,Q+Q+R,R,S+S+T(T[T[U(U(T5T5S8S8R5R5Q8Q8P5P5O8O8N5N5M8M8L5L5K8K 8K8T:T:SFSFR:R:QFQFP:P:OFOFN:N:MFM>M>L:L:K>K>J:J:I>I>H:H:M@M@LBLBK@K@JBJBI@I@HBHBG@G@MEMELFLFKEKEJFJFIEIEHFHFGEGETITISJS JSJRIRIQJQJPIPIOJOJNINIMJMJLILIKJKJJIJIIJIJHIHIGJGJFIFIEJEJDIDICJCJBIBIAJAJ@I@I?J?J>I>I=J=J<I<I;J;J:I:W:W;V;V<W<W=T=T>W> W>W?T?V?V@W@WAVAVBWBTBTCWCWDTDTEWEWFVFVGWGWHTHTIWIWJTJVJVKWKWLVLVMWMTMTNWNWOTOTPWPWQVQVRWRWSVSV9W9I9O9O8Q8Q7O7O6Q6Q5O5O4 O4Q4Q3O3O2Q2Q1O1O:J:JT,T,D-D-C9C9D:D9D9C/C/B.B/B/A7A7B8B7B7A6A6@0@1@1?5?4?4>2>3>3=3A/A/C-C-E<E<CDCDBFBFAEAE@F@F?E?E>F>F= F=E=E<F<D<E<EC>C>B=B=8C8C7F7F6C6C5E5E4C4C3E3D3D2C2C1D1D8A8A0B0B/C/ A=A?B? L=M=M>L>L?M? P=Q=Q>P>P?Q? LBMBMCLCLDMDMELE PBQBQCPCPDQDQEPE LHMHMILILJMJ PHQHQIPIPJQJ .J2J2K.K.L2L2M.M LMMMMNLNLOMOMPLP PMQMQNPNPOQOQPPP .P2P +W/W 2W6W =WAW DWHW OWSW VWZW'},
hero={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,<,<-;-;,B,B-D-D.E.E/D/G/G0H0H1I1E1I1I3J3E3J3J4K4K5F5K5K6L6L7F7L7L9M9M;K;M;M=H=M=M?J? 9.9/6/B/B05051C1C25253C38384445453@3@4C4@4@5959646D6464838D8D9J9191:J:D:D;7;7<4<D<C<C=4=4>B>:>:?4?5?5@:@:A5A5B9B9C;C6C6D 6DFDFE7E8E8FEFEGFG8G8HEHDHDI8I8J7J@J@K7K7L6LAL=L=M5M5N4N8N8O4O4P9P9Q4Q4R:R:S5S8S8TBTBSDS<S<RFR@R@Q;Q;P?P>P>O:O:N>N>RDRDQ DQGQGPEPEOFOEOEN@NANAOCOBOBPAPAMBM?M@M@NENERDRDSBSBT:T:R9R9P8P8D=D=CFCFBHB<B<AHAGAG@<@<?G?F?F>D>E>E=ED;D;C9C98B8B7C7C848 48469695@5@.>. 2131212313140405250506/6/727/7/9.9.;0;.;.=2= .?2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
lady={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,B-D-7-7.6.6/4/G/4/4030312191212313531314040535151323213130404/G/G0H0H1I1@1I1I3J3D3J3J4K4K5E5K5K6L6L7F7L7L9M9G9M9M;G; G;M;M=H=M=M?J?M?M9L9L6K6K4J4J3I3I1H1H0G0G/E/E.D. 93<393947475856566765657675759 >3@3@4=4=5:5:696<6;6;7878878:89899797:6:9:8:8;5;5<8<7<7=5=6=6>7>6>6@5@5A6A6B5B9B9C6C6D9D9E7EFEEEEF8F8GFGEGEH8H8IDI@I@J7J 7J7K@K@LAL6L6M5MBM6M6N4N4O8O8P9P4P4QGQFQFR4R5R5SDSBSBT8T8QCQCPGPFPFO:O:N9NENEQ9Q9P8P8O6O6L7L7J8J8E;E;DFDFC<C<B;BHBHA8A8@ 8@G@G?9?9>B>B=C=9=:=:<D<D;:;;;;:D:D9;9<9<8D8D7=7?7?6C6C5A5A?D?D>F>E>E= 073738/8/9.9393:.:.;3;3</</=3=3>4>0>2>2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
deals={26,24,';,H,H-I-:-:.9.J.;.;/9/90:0:19192:2:39394,4W4W5X5+5,5,626,6,8W8W9,9-9-:V:V;-;-<V<U<U=.=.>U>T>T?/?/@T@=@=A0A2A2B2A5A5B7B7A 7A:A:B=B=C:C:@F@FASAIAIBFBFCICIALALBNBNAQAQBQ818170708484787864648:8:7<7<6:6O6A6A7?7?6D6D7F7F6J6J7O7O6<6<8T8T7U7U6W6Q6T6 T6T8,8,4I4I3J3J2I2I1J1J0I0I/J/H/ *6*:+:+;*;*<+<+=,=*=*>,>,?-?*?*@-@-A.A*A*B/B/C1C*C*D2D2E*E*F2F2G*G*H2H2I*IYIYJ*J*K3K3L*LYLSLSM*M*NYNSNSO*O*P,P,Q*QYQXQXR XR+R,R,SWSWQ:Q:P3P3QIQIPYPYOXOXQ,Q,NXNXMYMYNSNSLJLJK9K9LPLPKSKSLXLXKYKYL3L3I5I5H7H7I:I:H=H=G:G:F=F<F<E:E:IFIFHIHIGFGFFIF IFIEFEFILILHNHNIQIQHYHYGQGQFYFYEQEQDYDYCRCTCTBYBYAUAVAV@Y@Y?V?W?W>Y>Y=W=X=X<Y<Y;X;X:Y:Y6 ?BDB@B@C?C?D@D@E?E?FDFDG?G?FCFCEDEDDCDCCDC 4D8D5D5E4E4F8F8E7E KDODLDLEKEKFOFOENE'},
journal={27,24,'X*X+W+W,X,V,V-U-X-W-W.T.T/S/S0R0R1S1R1R2Q2Q3P3P4Q4O4O5P5P6N6N7O7M7M8N8N9L9L:M:M;K;K<L<L=J=J>K>J>J?I?I@J@I@IBHBHCHBIBI?J? J?J=K=K;L;L9M9M7N7N6O6O4P4P3Q3Q2R2R0S0S/T/T.V.V/ W0W1U1U2T2W2T2T3S3T3T2V2V4U4U5V5R5R6U6U7Q7S7S8T8S8S9P9P:O:S:R:R;O;Q;Q< /3:30304+4+5*5*6+6+7)7)8+8+9)9):+:+;);)<+<+=)=)>+>+?)?)@+@+A)A)B+B+C)C)D+D+E)E)F+F+G)G)H+H+I)I)J+J+K)K)L+L+M)M)N0N.N.O)O )O)P6P6Q>Q)Q)R]R]S)SBSBTCTCUCQDQAQAP?P?O=O=N9N9M:M/M9M9N=N=O?O?PAPAQDQDPFPDPDKEKEJFJDJDIFIDID:DIFIFHHHGHGFHFGFGEGHFHFJEJ EJEKDKDPFPFOHOHNLNLMKMVMVNUN]N]OWOWP]POPOQGQ]Q]MZMZL]L]KZKZJ]J]IZIZH]H]GZGZF]F]EZEZD]D]CZCZB]B]AZAZ@]@]?Z?Z>]>]=Z=Z<]<]; ];Z;Z:]:]9Z9Z8]8]7Z7Z6[6[5Z5Z4X4Z4ZNVNVMLMLNHNHOFOFPDPDR>R>Q6Q6P.P.N+N+4/4/39394=4=5?5?6A6A7D7C7C8B8B7D7D6F6F5H5H4L4L3K3 K3N3 2878 99<9 0<:< N=P=O=O>M>M?L?O?N?N@L@LAMAKAKBLBKBKCJCJD 2?7? 9@<@ 0C:C MCUC 2F7F NFSF 9G<G IGLG 0J:J KJUJ'},
flag={13,13,',)-)-*,*,+5+5,7,,,,-/-/.,.3.3/5/,/,0=0<0<1,1,2<2<3=3,3,4=4=5,5,6.6-6-7,7,8-8-9,9,:-:-;,;,<-<-=,=,>->-?,?,@)@1@-@-55556>6 >6=6=777:7:8:/8/=/=.>.6.6-5->->.=.=0505/3/3././*4*'},layers={14,13,'4*7*7+9+2+2,4,0,0-2-.-..0.,.,/*////0,0?0=0=1.10102;29293234344747/:/1/3/3.8.6.6-5-50<0</A/?/?.;.;-=-9-9,;,7, -3.3.4+4+5-5-6/6/71718383999797:5:598988;8;7:7=7=6<6?6?5@5>5>4=4@4>4>3=3 ,9.9-9-:*:,:,;.;.<0<0=3=3>2>9>7>7?4?4>9>9=;=;<=<=;?;?:>:A:?:?9=9'},
aim={13,13,'5)6)6*4*4+6+6,7,3,3-1-9-9.;././/0/./.0/0.0.1-1-2.2.3,3,4.4*4*5)5.5.6)6,6,7.7.8-8-9.9.:/:/;0;.;/;/<3<3=1=9=7=7>3>5>5?6?6@ 6@5@5A6A5A5B5<;<;;<;:;;;;:<:<9=9=8<8<7>7>6<6A6A5B5<5=5=4>4>3<3<2=2=1<1<0;0;/</:/ 426263733334248485252686767737474868'},
peak={24,22,'8+9+9,:,8,:,:.;.;0<0<1 515343446444453536263637 =2=3:3:494>4>57576>6>78788?8?9@9898:@:@;A;8;8<7<A<A=B=7=7>B>B?C?6?6@C@CADA5A5BFBEBEC5C5DEDEESE6E6FFFFGTG6G6HUHUIVI6I6JVJ VJVKWK6K7K7LWLWM7M7NWNWO7O7P(PWPWQ(Q(M)M)L(L(K*K*J)J)I+I+H*H*G+G+F,F,E+E,E,D-D-C,C-C-B.B.A-A.A.@/@/?.?/?/>/@.@.B-B-D,D,F ,F+F+I*I*K)K)M(M(P7P7GHGHFTFTGFGFEGEGDGEIEIDSDRDRCJCJBRBQBQAKAK@Q@P@P?K?K>J>P>O>O=J=J<I<O<N<N;I;J;J:M:M9J9K9K8L8L7K7KEEE EEEBFBF@ 2?3?2?2@1@'},
pine={22,23,'=*>*>+?+<+<,<+>+>,@,@-=-=.<.A.A/B/;/;0<09091819190;0;1<1<0909/90;0;/?/?0B0B1C1 =2>2>3?3<3<4;4@4;4;5;4=4=5@5@6A6<6<797B79798888979<9;9;:7:79;9;8=8<8<99997?7?8C8C9D9?9@9@:D:D9C9C8B8B7:7:6 H2I2I3J3G3G5K5G5G6E6G6G5J5J6L6K6K4I4 2526361617474828383959 H7I7I8H8H9G9J9G9G:F:G:G9I9I:K:K;L;H;J;J<M<M=K= 2:2;3;1;1<0<4<0<0>1>0>0?.?0?0<2<2=5=5>3>4>4?6? =:>:>;?;<;<<;<@<;<;=:=:?9?9@8@8A7A7B8B6B6C5C:C7C7D5D5C:C:B;B;A<A:A;A;@C@CADA?A@A@BEBECFCACCCCDFDFCECEBDBDACAC@B@B?<?<>A> A>A=== H=I=I>J>G>G?K?K@I@IAHALALBMBJBKBKCNCNDODLD 2?2@3@1@1A0A4A0A0B/B0B0A2A2B4B3B3C =B>B>C?C<C<D;D@D;D;E:E:F9F9G:G9G9H8H8I7I7J8J6J6K7K5K5L4LGLBLBM3M3N3M<M<N?N?LDLDMHMHNINHNHMGMGLFLFK9K:K:JEJDJDI:I;I;HCHCG CG<G<FBFAFAE=E .C.D-D0D/D/E-E HCICIDJDJEKEIEIFHFLFLGMGGGGHFHMHMINIFIGIGJOJLJLKHKIKILIJNJNKPK 2D2E1E1F0F4F0F0G/G/H.H.I-I-J,J,K+K3K+K+L+K1K1L2L2J4J/J0J0I5I5H1H2H2G5G 1P3P3Q1Q =P>P>Q=Q=R>R>SQS*S*TQT HPIPIQHQ'},
sea={24,22,'B)BFSF-F-GSGRGRH.H/H/IRIQIQJ/J0J0KPKOKOL1L2L2MNM @,@.?.?/@/@0>0>1@1@2=2=3@3@5;5;6@6@7:7:89899@9@:8:8;7;@;@<6<6=7=7>5>@>@?4?4@3@@@@A2A2B1B@B@C0C1C1B2B2A3A3@4@4?5?5>@>@=@> @>7>7;8;8:9:99@9@8@9:9:7;7;5<5<4 D0D1E1E2F2D2D3G3G4H4D4D5I5I6J6D6D7E7E8D8D9E9E:D:D;E;E<D<D=E=E>D>D?E?E@D@DAEAEBDBPBPCDCDBNBNAOAO@N@N?O?N?N>M>M=N=M=M<L<L; L;M;K;K:L:J:J9I9L9K9K8H8H7G7J7 )O+O+P.P 5O7O7P:P AOCOCPFP MOOOOPRP -R.R.S3S3R4R 9R:R:S?S?R@R ERFRFSKSKRLR QRRRRSWSWR'},
hut={24,22,'H-L-L.H.H/N/4/4030O0O1212212P2P3131404Q42425/5/6R6R7S7.7.8-80809,9T9T:,:,;-;+;+<*<U<U=V=)=-=->R>.>.?-?-@.@.A-A-B.B.C-C-D -D.D.E-E-F2F.F.G-G-H.H.I-I@I.I.J-J-K.K.L-L-M@M.M.N-N-O(OWOWP(P(OBOBNHNHMBMBLHLHKBKBJHJHIBIBHFHFGHGBGHGHHHFBFBEHEHDBDBCHC HCHBBBBOQOQNRNRMJMQMQLRLRKQKQJRJRIJIQIQHRHRGQGQFRFJFQFQERERDQDQCRCRBQBQARAR@Q@Q?R?RO.O.I2I2H9H3H3G2G2H5H5G6G6F5F5E6E6D5D 5D5C6C6B9B2B2E2B9B9F@F9F9G8G9G9A2A2B5B5I.I.<S<S;U;U<-<-9R9R8S8S90906P6P5R5 *R.R 1R5R >RBR ERIR RRVR'},
lorry={20,12,')+?+?,),)-?-?.).)/?/?0)0)1?1?2)2)3?3?4)4)5?5)5)7-7+7+8)8)9+9*9*:):)5?5?7173738?8?9C939494:C:C8D8A8A7E7E6A6N6N7J7K7K8N8N9 N9L9L:M:M5N5A5A4N4K4K3A3A2B2B1A1A0B0B/A/H/H1I1I2I1H1H/G/G.A. .8080919-9-:.:,:,;-;-<1<1=-=-<1<1;2;2:0: F8I8I9J9E9E:F:F;E;E<J<I<I=F=F<I<I;J;J:I:'},
bus={20,12,'+*I*I+J+*+*,),K,+,+-)-).+.+/)/)0+0+1)1)2N2N3)3)4N4)4)6N6.6.7)7)8-8,8,9)9):,:,63637D7C7C8485859B9B:5:56I6I7N7N8J8K8K9N9N: N:K:K6N6N5N6)6)202011110000/1/1.0.0-1-1262617170606/7/7.6.6-7-72<2<1=1=0<0</=/=.<.<-=-=2B2B1C1C0B0B/C/C.B.B-C-C2H2H1I1I0 I0H0H/I/I.H.H-I-I2M2M1N1M1M/L/L.M.L.L-K- 08181939.9.:/:/;.;.<3<2<2=/=0=0>1>1<2<2;3;3:2: F8G8G9I9D9D:E:E;D;D<I<H<H=E=F=F>G>G<H<H;I;I:H:'},
train={23,13,'1+7+6+6,2,2-6-6.2.2/6/60202101H17172/2/3.37374.4.57576.6.77778.8/8/9797:.:.;-;2;1;1<,<,=+=0=0>*>+>+=,=,<-<-;.;.:6:6;8;7; 7;719192H2H39394R4R59596R6R79798R8:8:99998>8>9B9A9A:@:@;@8G8G9R9K9K:H:I:I;J;J9P9P:R:R;Q;R;R<R3P3P2R2R1P1P0R0R/O/O.R.G.G/ G/I/H/H0G0G-R-R,T,F,F+T+T,R,R4H4H1?1?0;0;/?/?.;.;1B1B0D0D/B/ ;:=:=;>;:;:<;<9<9=:=:>;>9>:>:?>?=?=@;@;?=?=>?>?=>=><?<=< C:F:F;G;B;B<C<C=B=B>C>C?B?G?E?E@D@D?F?F>G>G=F=F<G< L;O;O<P<K<K=L=L>K>L>L?P?N?N@M@M?O?O>P>P=O= 3<5<3<3=2=2>3>3?2?6?5?5@3@3?5?5>6>6=5='},
plane={23,12,'R*T*T+Q+Q,P,T,T-O-O.S.S/N/N0M0S0S1.1212252531314(4Q4)4)5(5(6)6)7(7(8)8)9(9(4,4,5B5B6C6.63637D7D8E8=8?8?9E9E:F:@:B:B;G;G< G<D<D7C7C6B6B4D4D5O5L5L6E6F6F7F4)4)3(3(2)2)1(1(0)0)/(/(4+4+3,3,2-2,2,4747383827274;4;3<3<2;2;4>4>3?3?2>2>4B4B3C3C2B2B4E4 E4E3G3G2F2F4I4I3R3R2S2I2I4545010;0 39494:3:3;4;4<5<2<2=5=4=4>3>'},
call={20,12,'3+A+A,B,2,2-4-3-3.1.1/2/0/0010/0/11112.2H2H3M3+3+4)4M4)4)6N6-6-7)7)8,8,9)9)64647C7B7B85859B9B6J6J7N7N8K8K9N9N6M6M5M6)6)4 )4+4+3.3.2:2:-;-9-:-:2D2D1F1E1E0C0C/D/C/C.B.B-C-A- /8282939.9.:/:/;.;.<3<2<2=/=/<2<2;3;3:2: E8H8H9I9D9D:E:E;D;D<I<H<H=E=E<H<H;I;I:H:'},
}function a.pic(aB,h,c,bd)local j=cY[aB]if not j then return end
h,c=L(h)-j[1],L(c+a.oy)-j[2]if bd and j.x==h and j.y==c then for e=1,#j.p do a.g:polyline(j.p[e])end;return end
if bd then j.x,j.y,j.p=h,c,{}end
for Z in j[3]:gmatch('%S+')do
local i={Z:byte(1,-1)}
for e=1,#i do i[e]=i[e]-(i[e]>92 and 41 or 40)+(e%2==1 and h or c)end
if bd then j.p[#j.p+1]=i end
if#i==4 and not bd then a.g:line(i[1],i[2],i[3],i[4])else a.g:polyline(i)end
end
end
function o.dock()local b_=a.ru and{'Карта','Место','Герой','Дела','Дневник'}or{'Map','Place','Hero','Affairs','Journal'}
local b0={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for l=1,5 do
local h=(l-1)*96
local b9=(a.screen==b0[l])or(l==1 and a.screen=='world')a.hit(h,706,96,94,function()a.open(b0[l],1);a.layerKey=nil end,b_[l])
if b9 then a.ink(h+8,706,80,6)end
a.pic(l==3 and a.person and a.person.sex==2 and'lady'or b0[l],h+48,743,a.g.polyline~=nil)if b9 then a.bold(h,774,b_[l],96,16,true)else a.text(h,774,b_[l],96,16,true)end
end
end
function o.skips(f)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,f-35)for l,s in ipairs({1,7})do
local h=352+(l-1)*64
a.ink(h,35,2,f-35)a.hit(h,35,64,f-35,function()o.live(s)end,l==1 and b(false,'Day')or b(false,'Week'))local u=H((35+f)/2)-9
for e=1,l do
local B,i=h+33-l*7+(e-1)*13,{}for z=0,10 do local Z=1+ac(z,10-z)*2;local bN,n=B,B+Z;if z%2==1 then bN,n=n,bN end;i[#i+1]=bN;i[#i+1]=u-6+z;i[#i+1]=n;i[#i+1]=u-6+z end
a.g:polyline(i)end
a.bold(h+2,u+8,l==1 and b(false,'Day')or b(false,'Week'),61,15,true)end
return true
end
local function cm()local N=E and E.loadIndex()a.header('LIFE 17   /   '..r.ver)a.icon(240,160,2)a.bold(8,258,b(false,'Life Simulator'),464,29,true)
local be=N and N.slots[N.lastSlot or 0]local c=308
if be then
a.btn(8,c,464,76,b(false,'Continue: ')..be.heroName..' · '..be.dateStr,function()E.loadSlot(be.sid)end)c=c+86
end
a.btn(8,c,464,70,b(false,'New life'),function()a.Guide.newGame()end)
a.btn(8,c+78,464,62,b(false,'Random fate'),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,r.cfg.defaultStartYear or 1932,''a.candidate=nil;D.reroll()local v=a.Story
a.originPick=v and(1+H(a.now()/7)%#v.ORIGINS)or 1
a.screen=v and'origin'or'creator'
end)a.btn(8,c+148,228,62,b(false,'Saves'),a.go('slots'))a.btn(244,c+148,228,62,b(false,'Worlds and lives'),function()a.open('roster',2)end)if N and N.hasLegacy11 then
a.btn(8,c+218,464,56,b(false,'Import 1.1 save (#')..tostring(N.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Русский',a.otherLang)a.btn(322,722,150,64,b(false,'Exit'),a.quit)a.btn(165,722,150,64,b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end)end
local function dg()a.header(b(false,'A world from 1.1'))
a.wrap(b(false,'A 1.1 save was found. The original file stays untouched. How to continue?'),84)a.btn(8,240,464,72,b(false,'Live in this world'),function()E.importLegacy11(true,1)end)
a.btn(8,328,464,72,b(false,'Open as an atlas'),function()E.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function dw()local N=E.loadIndex()a.header(b(false,'Saves'))local bx=a.playing()for ad=0,5 do
local c=70+ad*100
local q=N.slots[ad]a.card(8,c,464,94)a.bold(18,c+8,ad==0 and b(false,'Auto')or(b(false,'Slot ')..ad),130,18)if q then
a.bold(150,c+8,q.heroName..' · '..a.dollars(q.money),310,18)a.text(18,c+32,q.dateStr..' · '..q.placeName,440,17)
else
a.text(150,c+8,b(false,'empty'),310,18)end
if q then
a.btn(14,c+54,148,36,b(false,'Open'),function()if ad~=0 and N.slots[0]then
a.confirm(b(false,'Open slot ')..ad..'?',b(false,'The current autosaved life will be replaced. If you need it, save it to a free slot first.'),function()E.loadSlot(ad)end,b(false,'Open'))
else E.loadSlot(ad)end
end)end
if bx and ad>0 then
a.btn(q and 166 or 14,c+54,148,36,b(false,'Save'),function()local function bn()if E.saveSlot(ad,true)then a.err=b(false,'Saved to slot ')..ad..'.'end end
if q then a.confirm(b(false,'Overwrite slot ')..ad..'?',q.heroName..', '..q.dateStr..b(false,'. This save will be lost.'),bn,b(false,'Overwrite'))else bn()end
end)end
if q and(ad>0 or not bx)then
a.btn(318,c+54,148,36,b(false,'Delete'),function()a.confirm(b(false,'Delete this save?'),q.heroName..', '..q.dateStr..b(false,'. It cannot be restored.'),function()E.deleteSlot(ad)end,b(false,'Delete'))
end)end
end
a.bottom(a.go(bx and'menu'or'start'))end
local function ds()local N=E.loadIndex()a.header(b(false,'Library'))a.tabs({b(false,'Heroes'),b(false,'Worlds'),b(false,'Lives')})local y={}if a.filter==1 then for aM=1,N.nextHid do y[#y+1]=N.heroes[aM]end
elseif a.filter==2 then for eo=1,N.nextWid do y[#y+1]=N.worlds[eo]end
else for l=#N.bios,1,-1 do y[#y+1]=N.bios[l]end end
local p,A=a.pager(640,#y,5)if#y==0 then
a.wrap(a.filter==1 and b(false,'Heroes you save in the creator appear here.')
or a.filter==2 and b(false,'Worlds you have lived in appear here.')or b(false,'Finished lives stay here.'),240,444,28)end
for e=p,A do
local n=y[e]local c=212+(e-p)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,n.name..', '..n.age,250,20)a.text(18,c+42,table.concat(n.stats,' · '),250,18)a.btn(276,c+12,92,52,b(false,'Play'),function()a.candidate=E.loadHeroTemplate(n.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),n.name..b(false,' will leave the library. Lives already started are kept.'),function()E.deleteHeroTemplate(n.hid)end,b(false,'Remove'))
end)elseif a.filter==2 then
a.bold(18,c+10,n.label..'  ·  '..n.baseYear,300,20)a.text(18,c+42,b(false,'Countries: ')..n.nations..' · '..b(false,'size ')..n.sizeId,300,18)a.btn(326,c+12,138,52,b(false,'Use'),function()a.draft=tostring(n.seed);a.pending=n.sizeId;a.mode=n.profile
a.nn=n.nations;a.nd=n.density;a.pendingChance=n.chance;a.start=n.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,n.name..' ('..n.years..')',440,20)a.text(18,c+42,n.epitaph,440,18)a.hit(8,c,464,76,function()o.bio=n.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function c7()local eg=o.bio and E.readCompletedBio(o.bio)a.header(b(false,'A finished life'))a.wrap(eg or b(false,'No details are left.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local b8={2,3,5,7,9}local cS={{1925,{false,'Horses, steam and kerosene. A letter takes a week.'}},{1945,{false,'Motor cars, radio, the first aeroplanes.'}},
{1970,{false,'Highways, fridges, a television next door.'}},{1995,{false,'A television for all, a computer at the institute.'}},{9999,{false,'The internet, then a phone in every pocket.'}},
}local function d4(h,c,Z,f,aw,ak,ef)a.box(h,c,Z,f);a.box(h+3,c+3,Z-6,f-6)local c4,c5=h+Z/2,c+f/2
local cI,d1=(Z/2-14)*(0.46+aw*0.135),(f/2-12)*(0.46+aw*0.135)local bs={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function bl(p,e)local s=H(p)%20
local z=(bs[s+1]+(bs[(s+1)%20+1]-bs[s+1])*(p-H(p)))/100*e
local i=p*math.pi/10
return c4+cI*z*math.cos(i),c5+d1*z*math.sin(i)end
for n=1,3 do
local ab={}for p=0,20 do local Y,C=bl(p,1+(n-1)*4/cI);ab[#ab+1],ab[#ab+2]=L(Y),L(C+a.oy)end
if n==1 then a.g:polyline(ab)else for p=n,19,2 do a.line(ab[p*2-1],ab[p*2]-a.oy,ab[p*2+1],ab[p*2+2]-a.oy)end end
end
if ak>1 then
for s=0,ak-1 do
local p=20*s/ak+1
for e=1,9,2 do
local Y,C=bl(p+(e%4-1)*0.22,e/10);local B,z=bl(p+(e%4-1)*0.1,(e+1.1)/10)
a.line(Y,C,B,z)end
end
end
for s=0,ak-1 do
local p,dX=20*s/ak+1,20/ak
for i=1,ef do
local Y,C=bl(p+dX*(0.14+0.72*((i*0.618+s*0.21)%1)),0.3+0.56*((i*0.414+0.1+s*0.17)%1))if i==1 then a.ink(Y-3,C-3,7,7);a.cut(Y-1,C-1,3,3)else a.ink(Y-1,C-1,3,3)end
end
end
end
local function d9(h,c)for e=0,15 do
local p,z=e*math.pi/8,e%2==0 and 21 or 17
a.line(h+12*math.cos(p),c+12*math.sin(p),h+z*math.cos(p),c+z*math.sin(p))end
local ab={}for e=0,16 do local p=e*math.pi/8;ab[#ab+1],ab[#ab+2]=L(h+9*math.cos(p)),L(c+a.oy+9*math.sin(p))end
a.g:polyline(ab)for e=-2,6,2 do local B=math.sqrt(81-e*e);a.line(h+e*0.4,c+e,h+B,c+e)end
end
local function dn()a.draft=a.draft or''a.mode=a.mode or 1
local at,bb=r.cfg.minStartYear,r.cfg.maxStartYear
a.start=G(a.start or 1932,at,bb)a.header(b(false,'The world')..(a.candidate and' · '..a.candidate.name or''))
local aw,ak,bC=a.pending or 1,a.nn or 2,a.nd or 5
local cn=bC+H(bC*0.7)+1
local eq=({{30,20},{40,30},{50,40},{60,50}})[aw]d4(8,68,184,124,aw,ak,cn)local co;for W,n in ipairs(cS)do if a.start<n[1]then co=b(n[2][1],n[2][2]);break end end
a.wrapAt(co,204,74,264,24,3)a.text(204,150,b(false,'Up to ')..ak*cn..b(false,' towns and villages'),264,17)a.text(204,172,aw>=3 and b(false,'Takes longer to create')or b(false,'Quick to create'),264,17)
local function ae(c,aB,ej)a.text(14,c,aB,150,19);a.bold(168,c-1,ej,200,20)end
ae(206,b(false,'First year'),tostring(a.start))a.scale(92,236,296,a.start-at+1,bb-at+1,at,bb,function(e)a.start=at+e-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=K(at,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=ac(bb,a.start+1)end)ae(300,b(false,'Map size'),({b(false,'small'),b(false,'medium'),b(false,'large'),b(false,'huge')})[aw])a.scale(26,330,428,aw,4,b(false,'small, 30 × 20'),b(false,'huge, 60 × 50'),function(e)a.pending=e end)
ae(390,b(false,'Countries'),tostring(ak))a.scale(26,420,182,ak,6,'1','6',function(e)a.nn=e end)local bD=3;for e,C in ipairs(b8)do if C==bC then bD=e end end
a.text(258,390,b(false,'Towns'),84,19);a.bold(346,389,({b(false,'few'),b(false,'some'),b(false,'normal'),b(false,'many'),b(false,'crowded')})[bD],124,20)
a.scale(272,420,182,bD,5,b(false,'few'),b(false,'crowded'),function(e)a.nd=b8[e]end)a.text(14,482,b(false,'Climate'),150,19)for e,u in ipairs({2,3,4,1})do
local h=8+(e-1)*117
a.card(h,508,113,90,function()a.mode=u end)if u==2 then a.pic('pine',h+56,538)elseif u==3 then a.pic('hut',h+56,538)elseif u==4 then d9(h+56,538)else a.pic('peak',h+56,538)end
a.text(h+4,570,k.profiles()[u],105,17,true)if a.mode==u then a.box(h+3,511,107,84);a.box(h+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b(false,'World code'),130,19);a.bold(168,620,a.draft==''and b(false,'random')or a.draft,270,20)
a.text(22,646,b(false,'the same code always gives the same world'),420,16)a.bold(448,628,'›',20,26)a.btn(8,722,148,66,b(false,'Back'),a.go('pick'))a.btn(164,722,308,66,a.Story and b(false,'Next: fate')or b(false,'Start Life'),function()
if not a.candidate then D.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else o.startLife()end
end)end
local function c9()a.header(b(false,'World code'))a.wrap(b(false,'Write the code down or give it to a friend: with the same scales the map will be the same. An empty line means a random world.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b(false,'random')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for e=1,12 do
local q=({[10]=b(false,'Clear'),[11]='0',[12]='‹'})[e]or tostring(e)a.btn(8+(e-1)%3*157,292+H((e-1)/3)*88,150,80,q,function()
if e==10 then a.draft=''elseif e==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..q end
end)end
a.btn(8,722,464,66,b(false,'Done'),a.go('new'))end
local function da()local d=a.candidate or D.reroll()local ap=D.freePoints(d)
a.header(b(false,'Hero'))a.card(8,66,464,114)D.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b(false,'Male')or b(false,'Female'))..' · '..a.years(d.age),210,18)a.btn(130,132,165,44,b(false,'Name'),function()o.edit=d.name;o.lat=not a.ru;o.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b(false,'Looks'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b(false,'Random'),D.reroll)a.btn(160,186,148,48,b(false,'Sex'),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then D.rollName(d)end end)
a.btn(312,186,78,48,b(false,'-1 y'),function()d.age=G(d.age-1,18,65)end)a.btn(394,186,78,48,b(false,'+1 y'),function()d.age=G(d.age+1,18,65)end)local d5=D.statNames()local b3=a.ru and{'сколько можно унести','бодрость в пути и на смене','ремесло и вождение','учёба и конторы','люди, торговля, выборы','поиск и удача'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for l=1,6 do
local c=246+(l-1)*66
a.bold(14,c+6,d5[l],172,20)a.bold(186,c+5,tostring(d.stats[l]),34,22)
a.text(14,c+32,b3[l],208,16)a.btn(224,c,60,56,'-',function()d.stats[l]=K(1,d.stats[l]-1)end)for e=1,9 do local h=278+e*13;if e<=d.stats[l]then a.ink(h,c+18,9,20)else a.box(h,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if ap<=0 then a.err=b(false,'No free points: lower something first.')
elseif d.stats[l]<9 then d.stats[l]=d.stats[l]+1 end
end)end
a.bold(12,650,b(false,'Free points: ')..ap,456,21,true)a.text(12,680,b(false,'from 1 to 9, 33 points for six abilities'),456,16,true)
a.btn(8,722,148,66,b(false,'Back'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b(false,'Keep the hero'),function()if ap>0 and not d.warned then d.warned=true;a.err=b(false,'Free points are left. Press again if you mean it.');return end
local aM=E.saveHeroTemplate(d,a.Face.of(d))if aM then a.Guide.hid=aM;a.candidate=nil;a.screen='pick'end
end)end
function o.createLife()local d=a.candidate or D.reroll()local T=H(a.now())r.resetState()a.seed=tonumber(a.draft)or(1+(T*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+T)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
o.arch,o.walkMsg={},nil
E.newGame()a.inGame=true
k.resize(a.pending or 1)k.gen()D.spawn(d)a.candidate=nil
k.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)E.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function cd()o.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function o.startLife()local N=E.loadIndex()local q=N.slots[0]if q then
a.confirm(b(false,'Start a new life?'),q.heroName..', '..q.dateStr..b(false,': this life is in the autosave and will be replaced. To keep it, copy it to a slot in Saves.'),cd,b(false,'Start the new one'))
else cd()end
end
local function dj()a.header(b(false,'Character Name'))a.card(10,74,460,66)a.bold(18,94,o.edit..'_',444,24,true)local at=o.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'local ei=o.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
local cb=o.cap and ei or at
local bZ=o.lat and 1 or 2
local function bw(aH)local W,bP=o.edit:gsub('[^\128-\191]','')if bP<24 then o.edit=o.edit..aH;o.cap=(aH==' 'or aH=='-')end
end
for m=1,#cb/bZ do
local aH=cb:sub(1+(m-1)*bZ,m*bZ)a.btn(6+((m-1)%7)*67,156+H((m-1)/7)*68,66,66,aH,function()bw(aH)end)
end
a.btn(8,510,102,60,o.lat and'АБВ'or'ABC',function()o.lat=not o.lat end)a.btn(114,510,96,60,o.cap and'abc'or'ABC',function()o.cap=not o.cap end)a.btn(214,510,168,60,b(false,'Space'),function()bw(' ')end)a.btn(386,510,86,60,'-',function()bw('-')end)
a.btn(8,576,224,60,b(false,'Clear'),function()o.edit='';o.cap=true end)a.btn(238,576,234,60,b(false,'Del'),function()o.edit=o.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b(false,'Cancel'),a.go('creator'))a.btn(182,646,290,68,b(false,'Done'),function()
local q=o.edit:match('^%s*(.-)%s*$')if q~=''and a.candidate then a.candidate.name=q;a.candidate.custom=true end
a.screen='creator'end)end
local function cl()local aW=(a.screen=='world')k.prepare()k.showmap(aW)o.topBar(true)local bu=a.ink
local d3={
{function(h,c)a.pic('flag',h,c)end,a.go('spots'),b(false,'My places')},{function(h,c)a.pic('layers',h,c)end,a.go('layers'),b(false,'Map layers')},{function(h,c)bu(h-10,c-1,21,3);bu(h-1,c-10,3,21)end,function()if aW then a.screen='map';return end
local g=k.S(a.sel)if g and not k.Cities()[g].ghost and a.Town then a.Town.show(g);a.Town.back='map'else a.err=b(false,'Only towns can be seen closer: tap one of them first.')end
end,b(false,'Closer')},
{function(h,c)bu(h-10,c-1,21,3)end,a.go('world'),b(false,'Farther')},{function(h,c)a.pic('aim',h,c)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b(false,'To me')}}for e,A in ipairs(d3)do
local c=327+49*(e-1)a.cut(422,c,52,45);a.card(422,c,51,44);a.hit(422,c,51,44,A[2],A[3])
A[1](448,c+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if k.drawMiniIcon then k.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local i=k.city(a.sel)local g=k.S(a.sel)a.bold(78,588,i and k.title(i)or k.name(a.sel),222,22)local U=i and g and aa.publicSummary(g)or nil
a.text(78,620,U and(U.popStr..' · '..U.econTag)or k.temp(a.sel),222,17)local a1=k.routeSteps(a.sel)local bA=(U and U.badge and U.badge~='')and(' · '..(U.badge:match('^[^·]+ ·[^·]+')or U.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b(false,'You are here')..bA)
or(a1 and a1>0)and(b(false,'on foot ')..math.ceil((k.routeCost(a.sel)or 5)/5)..b(false,' h')..bA)or(b(false,'no way on foot')..bA),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,Q()and b(false,'Enter')or b(false,'Camp'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,i and b(false,'About')or b(false,'Inspect'),a.go('inspect'))a.btn(306,640,160,50,b(false,'Route'),a.go('trip'))end
o.dock()end
local function cK(g,c,f)local V=aa.cityScale(k.Cities()[g])for l,z in ipairs(V)do
a.bold(14,c+5,z[2],170,19)for e=1,10 do
local h=188+(e-1)*20
if e<=z[3]then a.ink(h,c+8,16,14)else a.box(h,c+8,16,14)end
end
a.bold(394,c+4,tostring(z[3]),40,21,true)a.bold(446,c+12,'›',22,26)a.text(14,c+31,z[4],424,17)a.line(14,c+f-1,466,c+f-1)a.hit(0,c,480,f,function()o.scaleCid,o.scaleIdx=g,l;a.screen='city_item'end,z[2])
c=c+f
end
return c
end
local function c8()local g=o.scaleCid or Q()or 1
local i=k.Cities()[g]local V=aa.cityScale(i)local z=V[G(o.scaleIdx or 1,1,K(1,#V))]if not z then cx();return end
a.header(z[2],k.title(i))for e=1,10 do
local h=16+(e-1)*37
if e<=z[3]then a.ink(h,84,31,30)else a.box(h,84,31,30)end
end
a.bold(390,84,z[3]..'/10',80,26,true)local c=a.wrap(z[4],134,444,30)+10
a.bold(16,c,b(false,'Why'),448,19)c=a.wrap(z[5],c+28,444,27)+14
a.bold(16,c,b(false,'What it means for you'),448,19)
c=a.wrap(z[6],c+28,444,27)+14
local bf=Q()and i.cells[1]and k.city(a.hero)if bf and Q()~=g and bf.d then
local u=aa.cityScale(bf)[o.scaleIdx]if u then
a.text(16,c,b(false,'For comparison, ')..k.title(bf)..': '..u[3]..'/10',448,19)
c=c+36
end
end
if Q()==g then
for W,p in ipairs(z[7]or{})do
if r.screens[p[2]]then
a.btn(8,c,464,62,p[1],function()a.open(p[2],p[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‹ '..(V[(o.scaleIdx-2)%#V+1][2]),function()o.scaleIdx=(o.scaleIdx-2)%#V+1 end)
a.btn(244,620,228,58,V[o.scaleIdx%#V+1][2]..' ›',function()o.scaleIdx=o.scaleIdx%#V+1 end)a.bottom(function()if Q()==g then a.open('place',2)else a.screen='inspect'end end)end
local function dh()local l=a.sel;local i=k.city(l);local g=k.S(l)
a.header(i and k.title(i)or k.name(l),k.title(k.country(l))..' · '..k.temp(l))if i and g then
local U=aa.publicSummary(g)if i.ghost then
a.wrap(table.concat(U.lines,' '),84,444,27)elseif U.lvl>=1 then
cK(g,68,59)a.text(16,546,(U.lvl>=2 and''or b(false,'From papers and rumours. '))..U.popStr..' · '..((i.now or 0)>0 and k.product(i,1)or b(false,'shops and farms')),448,17)
else
a.wrap(b(false,'Hardly anything is known: it is far away and the papers do not write about it.'),84,444,28)a.wrap(U.lines[2]..' '..U.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b(false,'On foot'),a.go('trip'))a.btn(244,590,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
else
local a2=k.W(l)local c=a.wrap((a2==0 and b(false,'Open sea')or a2 and b(false,'A lake')or(k.terrain(l)..', '..k.cover(l)))..'. '..k.climate(l)..'.',84,444,28)+14
local aW=a.Great and a.Great.note(l);if aW then c=a.wrap(aW,c,444,27)+10 end
if a2 and k.routeSteps(l)then a.wrap(b(false,'There is a way here: over the ice, a bridge or in your own boat. Ice holds only in hard frost, and nobody sleeps on it: reach the shore by daylight.'),c,444,27)
elseif a2==0 then a.wrap(b(false,'Salt water to the horizon. You can neither walk nor camp here. Cross it by boat, by steamer from a port or by plane, if the town is big enough.'),c,444,27)
elseif a2 then a.wrap(b(false,'Fresh water. You cannot walk it: go round by the shore, look for a bridge or a boat. In hard frost the lake freezes and the way gets shorter.'),c,444,27)
else a.wrap(b(false,'Nobody lives here. You can pass through or camp.'),c,444,27)end
if a.sel~=a.hero and k.routeSteps(a.sel)then a.btn(8,590,464,62,k.W(l)and b(false,'Set off here')or b(false,'Walk here'),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function dy()local d=a.person;local g=Q();local i=k.city(a.hero)if not g or not i or i.ghost then cx();return end
local ap=a.Week.minutesLeft()a.header(b(false,'Going out'),k.title(i)..b(false,' · free ')..H(ap/60)..b(false,' h ')..ap%60 ..b(false,' min'))
a.wrap(o.walkMsg or b(false,'Where to go? Everything takes time: when it runs out, all you can do is sleep.'),76,444,26,4)local function ah(dQ,bB,bI,aj)return function()
if bI>0 and d.energy<bI+5 then a.err=b(false,'Not enough energy. Get some sleep.');return end
if d.cash<bB then a.err=b(false,'You need ')..a.dollars(bB)..'.';return end
if not a.Week.spend(dQ)then return end
r.tx(function()d.cash=d.cash-bB;d.energy=K(0,d.energy-bI);aj()end)
end
end
local function az(dF,dT,d7)d.satiety=G(d.satiety+dF,0,100);d.mood=G((d.mood or 60)+dT,0,100);d.stress=G((d.stress or 0)+d7,0,100)end
local V={}local function ae(ed,d8,aj)V[#V+1]={ed,d8,aj}end
ae(b(false,'Look around and read signs'),b(false,'1 h · learn rent and job prices'),ah(60,0,4,function()
az(0,3,0)local bk=a.Items and a.Items.weeklyRoomRent(i)or 8
aa.record(g,'rent','$'..bk..b(false,'/wk'),b(false,'street sign'),true)local ek=L((aq.meanWeeklyWage(i)or 20)*(aq.econState(i).mult or 1))local cz=(i.now>0 and(k.product(i,1)..', ')or'')..b(false,'about $')..ek..b(false,' a week')
aa.record(g,'jobs',cz,b(false,'notice board'),true)o.walkMsg=b(false,'Rooms rent for $')..bk..b(false,' a week. The notice board: ')..cz..b(false,'. Noted in your journal.')
end))ae(b(false,'Ask passers-by'),b(false,'30 min · an acquaintance and news'),ah(30,0,2,function()local bj=a.Social and a.Social.townPeople(g)or{}local X=bj[(H((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%K(1,#bj)+1]
local aB=X and X.name or aq.mayor({originId=g*7+a.day%5})if X then a.Social.bond(X,5)else aa.addContact(aB,b(false,'resident'),g,0)end
local aK=a.Events and a.Events.here(g)[1]local cj=i.services and i.services[3]and i.services[3].open>0 and b(false,'the clinic is open, from $6')or b(false,'no clinic here, people go to other towns')
aa.record(g,'clinic',cj,aB,false)local cF=a.Events and a.Events.news
o.walkMsg=aB..': «'..(aK and(a.Events.title(aK)..b(false,' for about ')..aK.left..b(false,' weeks. '))or cF and(b(false,'Heard? ')..cF..'. ')or'')..b(false,'Our mayor is ')..aq.mayor(i)..b(false,'; ')..cj..'».'
end))ae(b(false,'Canteen'),b(false,'45 min, $2 · food +42'),ah(45,2,0,function()az(42,5,0);o.walkMsg=b(false,'Hot soup and bread. Warmer now.')end))ae(b(false,'Park or riverside'),b(false,'1 h · stress -10'),ah(60,0,0,function()az(-2,6,-10);o.walkMsg=b(false,'An hour without hurry. Your head is clear.')end))
ae(b(false,'Bar'),b(false,'1 h 30 min, $4 · stress -18, people'),ah(90,4,0,function()az(12,10,-18)local X=a.Social and a.Social.townPeople(g)[4]if X then a.Social.bond(X,4)end
o.walkMsg=X and(b(false,'You got talking at the bar: ')..X.name..'.')or b(false,'Noisy and warm, and nobody is in a hurry.')
end))if i.class>=2 then
ae(b(false,'Restaurant'),b(false,'1 h 30 min, $9 · food +65, fame'),ah(90,9,0,function()az(65,16,-14)if a.Politics and d.dineDay~=a.elapsed then a.Politics.addFame(g,2);d.dineDay=a.elapsed end
o.walkMsg=b(false,'White tablecloth, quiet music. People noticed you.')end))end
if not(a.Jobs and a.Jobs.current)then
ae(b(false,'Day labour: load, carry, dig'),b(false,'4 h, energy -24 · $3, once a day'),function()
if d.oddDay==a.elapsed then a.err=b(false,'You have already done odd jobs today.');return end
ah(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;az(-12,-2,3);D.gainCraft(d,4,1)o.walkMsg=b(false,'Four hours on your feet. Paid at once: $3.')
end)()end)elseif i.services and i.services[1]and i.services[1].open>0 then
ae(b(false,'Reading room'),b(false,'2 h · stress -6, accounting +1'),ah(120,0,4,function()az(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;D.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
o.walkMsg=b(false,'Silence, a lamp, a thick book.')end))end
if a.Scene then ae(b(false,'Odd jobs'),b(false,'today\'s board, fairs, seasonal work'),a.go('gigs'))end
for e,z in ipairs(V)do
local c=184+(e-1)*63
a.card(8,c,464,58,z[3])a.bold(18,c+6,z[1],440,20)a.text(18,c+32,z[2],440,17)end
a.bottom(a.go('place'))end
local function c3(d)a.bold(16,88,k.name(a.hero),448,24)local a6=a.Week
a.text(16,122,b(false,'Outside town · ')..k.temp(a.hero),448,18)
local i=k.city(a.hero)if i and i.ghost then a.text(16,148,b(false,'The town is abandoned. No shops, no people.'),448,17)end
a.btn(8,184,464,68,b(false,'Rest: 2 hours, energy +')..(r.cfg.napEnergy or 12),function()
if d.napDay==a.elapsed then a.err=b(false,'A second rest today will not help. Time to sleep.');return end
if not a6.spend(120)then return end
d.napDay=a.elapsed;d.energy=G(d.energy+(r.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,d.tent and b(false,'Sleep in the tent')or b(false,'Sleep in the open'),function()a6.advanceTurn(1)end)a.btn(8,336,464,68,b(false,'Hitch a lift'),function()a.open('transit',3)end)
if(d.rations or 0)>0 then
a.btn(8,412,464,68,b(false,'Eat a ration, left: ')..d.rations,function()o.eatRation()end)end
local z,a3=D.illnessRisk(d,d.tent and'tent'or'open')a.wrap(b(false,'Risk of illness tonight: ')..H(z/10)..','..z%10 ..'%'..(#a3>0 and(' ('..table.concat(a3,', ')..')')or'')..'.',500,444,25)
end
function o.eatRation()local d=a.person
if(d.rations or 0)<1 then a.err=b(false,'No rations left.');return end
if d.satiety>=95 then a.err=b(false,'You are full.');return end
r.tx(function()d.rations=d.rations-1;d.satiety=G(d.satiety+40,0,100)end)
end
function o.takeMeds()local d=a.person
if(d.meds or 0)<1 then a.err=b(false,'No medicine left.');return end
if(d.illness or 0)==0 then a.err=b(false,'You are healthy. Keep it for later.');return end
r.tx(function()d.meds=d.meds-1;d.illness=d.illness-1;D.heal(d,8)end)
a.err=d.illness==0 and b(false,'You are healthy.')or b(false,'You feel better.')end
local function dr()o.topBar(false)local d=a.person
local g=Q()local i=k.city(a.hero)if not i or i.ghost then c3(d);o.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
aa.onArrive(g)local U=aa.publicSummary(g)local aK=a.Events and a.Events.here(g)[1]a.bold(16,84,k.title(i),448,24)a.text(16,118,U.popStr..' · '..U.econTag..' · '..k.temp(a.hero)..(aK and(' · '..a.Events.title(aK))or''),448,18)
a.tabs({b(false,'Places'),b(false,'The town'),b(false,'People'),b(false,'Plan')},{[4]=function()a.Town.show(g)end})if a.filter==1 then
local m,an,aS=a.Jobs and a.Jobs.current,a.Items,a.Biz
local bk=an and an.weeklyRoomRent(i)or 8
local dJ=d.housing=='hotel'and b(false,'a hotel')or d.housing=='relatives'and b(false,'you live with relatives')or d.housing=='own'and b(false,'your own house')
or an and an.lease and('$'..an.lease.weekly..b(false,' a week'))or(b(false,'no roof! from $')..K(3,L(bk*0.65)))local aE=a.EduLaw
local dG={{b(false,'Every day'),{b(false,'Going out'),b(false,'food, rest, people'),'go_walk'},
{b(false,'Shops'),b(false,'food, clothes, presents'),'shop'},{b(false,'Housing'),dJ,'housing'},{b(false,'Clinic'),(d.illness or 0)>0 and b(false,'you are ill: go')or b(false,'from $6'),'clinic'}},
{b(false,'Work and money'),a.Trip and a.Trip.cur and{b(false,'Business trip'),b(false,'done ')..a.Trip.cur.p..b(false,' of ')..a.Trip.cur.n,'mission'}or{b(false,'Work'),m and('$'..m.weeklyPay..b(false,' a week'))or b(false,'vacancies'),'jobs'},
{b(false,'Odd jobs'),b(false,'for a few hours'),'gigs'},{b(false,'Business'),aS and#aS.firms>0 and(b(false,'cash ')..a.dollars(aS.firms[1].cash))or b(false,'from a stall to a plant'),'business',aS and#aS.firms>0 and 1 or 2},
{b(false,'Bank'),aE and#aE.loans>0 and b(false,'you have a loan')or b(false,'borrow or pay back'),'bank'}},{b(false,'The town'),{b(false,'Study'),aE and aE.course and b(false,'course in progress')or b(false,'courses, diplomas'),'edu_law'},
{b(false,'Court and law'),aE and aE.legalCase and b(false,'a case against you!')or b(false,'what is allowed here'),'law'},{b(false,'Town Hall'),a.Politics and a.Politics.mayorCid==g and b(false,'your office')or b(false,'mayor, elections'),'politics'},
{b(false,'Station'),b(false,'tickets, lifts, cars'),'transit',1},{b(false,'Newspaper'),a.Press.fresh()and b(false,'new issue, $1')or b(false,'issue bought'),function()a.Press.view=nil;a.open('press',1)end},
{b(false,'Club'),b(false,'bets, loans, risk'),'underworld',1}},}local c=204
for W,O in ipairs(dG)do
a.bold(12,c,O[1],300,16);a.line(12+(O[1]and#O[1]>0 and 150 or 0),c+11,470,c+11);c=c+22
local e=0
for B=2,#O do
local bp=O[B];local am=bp[3]
if type(am)=='function'or r.screens[am]then
local h=8+e%2*234;local C=c+H(e/2)*60
e=e+1
a.card(h,C,230,56,type(am)=='function'and am or function()a.open(am,bp[4]or 1)end)a.bold(h+12,C+5,bp[1],208,20)a.text(h+12,C+31,bp[2],210,16)
end
end
c=c+H((e+1)/2)*60+4
end
elseif a.filter==2 then
cK(g,207,61)else
local bj=a.Social and a.Social.townPeople(g)or{}for l,X in ipairs(bj)do
local c=208+(l-1)*82
a.card(8,c,464,76,function()a.Social.openTalk(X)end)a.Face.who(13,c+4,0.62,X)
a.bold(84,c+8,X.name,238,20)a.text(84,c+34,X.role..' · '..a.lower(X.place),356,17)a.box(330,c+14,90,12);a.ink(332,c+16,H(86*G(X.trust,0,100)/100),8)a.text(84,c+54,a.Social.friendTier(X.trust),290,16)a.bold(446,c+22,'›',22,28)end
a.btn(8,624,464,62,b(false,'Mayor: ')..aq.mayor(i),function()aa.record(g,'mayor',aq.mayor(i),b(false,'town hall'),true)if r.screens.politics then a.screen='politics'end
end)end
o.dock()end
local function df()o.topBar(false)
local d=a.person
D.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..D.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and D.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b(false,'Now'),b(false,'Skills'),b(false,'Bag'),b(false,'Fate')})
if a.filter==1 then
local m=a.Jobs and a.Jobs.current
local a_=a.Politics and a.Politics.mayorCid>0
local dU=a_ and k.Cities()[a.Politics.mayorCid]local dI=d.housing=='hotel'and b(false,'a hotel, paid for')or d.housing=='relatives'and b(false,'with relatives, free')
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b(false,'dormitory, $')or b(false,'room, $'))..a.Items.lease.weekly..b(false,' a week'))or d.housing=='own'and b(false,'own house')or d.tent and b(false,'a tent')or b(false,'no roof')
a.card(8,208,464,60,a_ and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b(false,'Work'),100,17)a.bold(18,238,a_ and(b(false,'Mayor, ')..k.title(dU)..', $'..a.Politics.mayorSalary())or m and((m.posTitle or d.jobTitle or'')..', $'..m.weeklyPay..b(false,' a week'))or b(false,'unemployed'),420,19)
a.bold(446,222,'›',22,28)a.card(8,276,464,60,function()if Q()then a.screen='housing'else a.err=b(false,'Housing is found in towns.')end end)a.text(18,284,b(false,'Home'),100,17)a.bold(18,306,dI,420,19)a.bold(446,290,'›',22,28)
a.bar(352,b(false,'Health  ›'),d.health,100)for e=1,4 do a.hit(8,346+(e-1)*34,464,34,function()a.open('care',e)end,'care '..e)end
a.bar(386,b(false,'Energy  ›'),d.energy,100)a.bar(420,b(false,'Food  ›'),d.satiety,100)a.bar(454,b(false,'Stress  ›'),d.stress or 0,100)
a.bar(488,b(false,'Mood'),d.mood or 60,100)local j=a.Week and a.Week.diagnose(d)if j and j.btn then
a.wrap(j.body,524,444,22,4)a.btn(8,622,464,62,j.btn,j.act)else
a.wrap(b(false,'All is well: your bed and food cover the load.'),530,444,25)
a.btn(8,622,464,62,b(false,'Week plan: pace and food'),a.go('week_plan'))end
elseif a.filter==2 then
local aA={}for F=1,D.craftCount()do local C=D.craftLevel(d,F);if C>0 then aA[#aA+1]={F,C}end end
table.sort(aA,function(h,c)if h[2]==c[2]then return h[1]<c[1]end;return h[2]>c[2]end)
local dA=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,b(false,'Education: ')..dA[d.edu or 1]..b(false,' · worked ')..(d.weeksExp or 0)..b(false,' wk'),448,18)
local c=240
if#aA==0 then c=a.wrap(b(false,'No crafts yet. They grow at work, with masters (Place → People) and on courses.'),244,444,26)+6 end
local p,A=a.pager(398,#aA,3)for e=p,A do
local F,C=aA[e][1],aA[e][2]a.bold(16,c,D.craftName(F),250,19)a.text(270,c,D.craftRankTitle(C),110,17)a.bold(384,c,'+'..D.craftWageBonusPct(d,F)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,H(444*G(C,0,100)/100),8)c=c+50
end
local au=D.statNames()
a.line(14,456,466,456)for l=1,6 do
local br=462+(l-1)*32
a.text(16,br,au[l],176,19)for e=1,10 do local h=198+(e-1)*20;if e<=d.stats[l]then a.ink(h,br+4,16,14)else a.box(h,br+4,16,14)end end
a.bold(404,br,tostring(d.stats[l]),60,20,true)end
a.btn(8,656,464,44,b(false,'Development: level ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local au=a.ru and{[0]='Карманы','Сумка через плечо','Городской ранец','Походный рюкзак','Экспедиционный рюкзак'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,au[d.bagType or 0],448,21)
a.bar(240,b(false,'Weight of ')..D.maxWeight(d)..b(false,' kg'),D.curWeight(d),K(1,D.maxWeight(d)))a.bar(270,b(false,'Volume of ')..D.maxVolume(d)..b(false,' l'),D.curVolume(d),K(1,D.maxVolume(d)))local y={}if(d.rations or 0)>0 then y[#y+1]={b(false,'Ration × ')..d.rations,b(false,'food +40'),b(false,'Eat'),o.eatRation}end
if(d.meds or 0)>0 then y[#y+1]={b(false,'Medicine × ')..d.meds,b(false,'removes one degree of illness'),b(false,'Take'),o.takeMeds}end
if d.tent then y[#y+1]={b(false,'Tent'),b(false,'sleep on the road +48, not +24')}end
local bc={}for ai,B in pairs(a.Items and a.Items.bag or{})do if B>0 and a.Items.def(ai)then bc[#bc+1]=ai end end
table.sort(bc)for W,ai in ipairs(bc)do
local j,B=a.Items.def(ai),a.Items.bag[ai]local O,ap=a.Goods and a.Goods.G[ai],a.Goods and a.Goods.w[ai]y[#y+1]={b(j[2],j[3])..(B>1 and(' × '..B)or'')..(O and O.k~='now'and ap and b(false,' · weeks: ')..ap or''),a.Items.note(ai),O and O.k=='now'and b(false,'Use')or nil,function()a.Goods.use(ai)end}
end
local p,A=a.pager(644,#y,5)if#y==0 then a.text(16,316,b(false,'Empty. Useful things are sold in shops.'),448,19)end
for e=p,A do
local n=y[e];local c=306+(e-p)*66
a.card(8,c,464,60)a.bold(18,c+7,n[1],n[3]and 310 or 440,19)
a.text(18,c+33,n[2],n[3]and 310 or 440,16)if n[3]then a.btn(338,c+6,128,48,n[3],n[4])end
end
else
local bv=a.Past
local c=a.wrap(D.bioLines(d)[1]..'. '..D.bioLines(d)[3]..'.',208,444,22,2)+4
local cO=bv.vetText(d)if cO then a.bold(16,c,cO,448,18);c=c+26 end
for W,cM in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,cM[1],448,18);c=a.wrap(cM[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for l=#bv.life,1,-1 do
local n=bv.life[l]if c>500 then break end
a.bold(16,c,tostring(n[2]),56,18)c=a.wrapAt(n[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b(false,'The whole fate and the years before'),function()a.open('life',1)end)a.btn(8,612,228,54,b(false,'Story and goal'),a.go('fate'))a.btn(244,612,228,54,b(false,'Chronicle'),function()a.open('journal',1)end)
end
o.dock()end
local function db()o.topBar(false)local d=a.person
a.bold(16,84,b(false,'Affairs'),220,24)a.bold(240,84,a.dollars(d.cash),224,24)local ao={}r.emit('deal_cards',ao)local p,A=a.pager(644,#ao,7)for e=p,A do
local c=124+(e-p)*73
a.card(8,c,464,67,ao[e][2])local W,bP=ao[e][1]:gsub('[^\128-\191]','')if bP>40 then a.wrap(ao[e][1],c+10,416,22,2)else a.text(20,c+21,ao[e][1],416,20)end
a.bold(446,c+18,'›',22,28)end
o.dock()end
local bt={rent={false,'Room'},jobs={false,'Work'},clinic={false,'Clinic'},edu={false,'Study'},mayor={false,'Mayor'},price={false,'Prices'}}
local function dB(e)if bt[e]then return b(bt[e][1],bt[e][2])end
local ai=tonumber(tostring(e):match('^item_(%d+)$'))local j=ai and a.Items and a.Items.def(ai)return j and b(j[2],j[3])or tostring(e)end
local function dP(s)local ce,bU=a.logbook or{},E.pageSize
local bR=(a.logPages or 0)*bU
local O=bR+#ce-s+1
if O>bR then return ce[O-bR]end
local bh=H((O-1)/bU)+1
if o.arch.n~=bh or o.arch.g~=a.gid then o.arch={n=bh,g=a.gid,e=E.readArchivePage('lg',bh)}end
return o.arch.e[O-(bh-1)*bU]or'—'end
local function di()
o.topBar(false)a.bold(16,84,b(false,'Journal'),448,24)a.tabs({b(false,'Chronicle'),b(false,'Town notes'),b(false,'Contacts'),b(false,'Papers')})if a.filter==1 then
local cL=(a.logPages or 0)*E.pageSize+#(a.logbook or{})
local p,A=a.pager(646,cL,4)if cL==0 then a.text(16,230,b(false,'Nothing has happened yet.'),448,20)end
for e=p,A do
local c=210+(e-p)*108
local n=dP(e)local en,b3=n:match('^(.-) · (.*)$')a.text(16,c,en or'',440,16)
a.wrap(b3 or n,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local g=k.S(a.sel)or Q()local cf=g and aa.ensureCity(g)or{}a.bold(16,210,g and k.title(k.Cities()[g])or k.shortPlace(a.sel),448,21)local ar={}for e in pairs(cf)do ar[#ar+1]=tostring(e)end
table.sort(ar)local p,A=a.pager(646,#ar,5)for e=p,A do
local t=cf[ar[e]]local c=242+(e-p)*80
local ca=(a.elapsed or 0)-(t.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,dB(ar[e])..': '..t.val,440,19)a.text(18,c+42,t.src..' · '..(ca<=0 and b(false,'today')or ca..b(false,' d ago'))..(aa.isStale(t,ar[e]=='jobs'and'vacancy'or'price')and b(false,', may have changed')or''),440,17)
end
if#ar==0 then a.wrap(b(false,'No exact facts. Take a walk and read the signs, ask people or buy a newspaper.'),250,444,26)end
elseif a.filter==4 then
local aN=a.Press.issues
if#aN==0 then a.wrap(b(false,'No papers yet. A new issue comes out every month: Place → Newspaper.'),230,444,26)end
for l=#aN,1,-1 do
local c=210+(#aN-l)*72
a.card(8,c,464,66,function()a.Press.view=aN[l].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(aN[l].n),440,19)a.text(18,c+37,a.Press.headline(aN[l]),440,17)end
else
local y={}for W,F in ipairs(aa.contacts)do y[#y+1]=F end
table.sort(y,function(h,c)if h.trust==c.trust then return h.id<c.id end;return h.trust>c.trust end)
local p,A=a.pager(646,#y,5)if#y==0 then a.wrap(b(false,'No contacts yet. See Place → People.'),230,444,26)end
for e=p,A do
local F=y[e];local c=210+(e-p)*86
local i=k.Cities()[F.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,F)a.bold(84,c+8,F.name,240,20)a.text(84,c+34,F.role..' · '..(i and k.title(i)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(F.trust)or'')..' · '..F.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,H(126*G(F.trust,0,100)/100),8)
end
end
o.dock()end
function o.walkTo(am)local R,u=a.Way.start('foot',am);if not R and u then a.err=u end;return R end
local function dx()local d=a.person
a.header(k.shortPlace(a.hero)..' → '..k.shortPlace(a.sel))local a1,ch=k.routeSteps(a.sel),k.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b(false,'You are already here.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if a1 then
local cy=math.ceil(ch/5)local bH=D.stepEnergy(d,ch)local cr=K(0,d.energy-r.cfg.energyStop)local bg=K(H(K(0,(a.hour or 8)+cy-22)/14+0.99),bH>cr and 1+H((bH-cr)/60)or 0)
a.bold(16,c,b(false,'On foot ')..cy..b(false,' h')..(bg>0 and(b(false,' · nights: ')..bg)or''),448,24)a.text(16,c+36,b(false,'Energy needed: ')..bH..b(false,' of ')..d.energy..b(false,' · rations: ')..(d.rations or 0),448,18)
c=c+70
if bg>0 then
c=a.wrap(d.tent and b(false,'You will sleep in your tent.')or b(false,'You will sleep in the open: cold, and easy to fall ill. A tent or a lift is safer.'),c,444,25)+6
if(d.rations or 0)<bg then c=a.wrap(b(false,'Fewer rations than nights.'),c,444,25)+6 end
end
else
c=a.wrap(b(false,'You cannot walk here: water is in the way. You need a boat, a bridge, a train or a plane.'),c,444,27)+10
end
local an=a.Items
if an and an.lease and k.S(a.sel)~=an.lease.cid then
c=a.wrap(b(false,'You will move out: rent for the days lived is settled when you leave.'),c,444,25)+6
end
c=K(c+8,330)if a1 then
a.btn(8,c,464,72,b(false,'Walk'),function()local am=a.sel
local ct=function()o.walkTo(am)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(am,ct)else ct()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if r.screens.transit then
if Q()and k.S(a.sel)then a.btn(8,c,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
a.btn(Q()and k.S(a.sel)and 244 or 8,c,Q()and k.S(a.sel)and 228 or 464,62,b(false,'Hitch a lift'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function dl()a.header(b(false,'What the map shows'))local au=a.ru and{'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Рельеф и лес','Температура','Номера дорог'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'●  'or'○  ')..au[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'●  'or'○  ')..b(false,'Plain map (draws faster)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;E.saveIndex()end)
a.bottom(a.go('map'))end
local function dt()a.header(a.debug and b(false,'Calendar (debug)')or b(false,'Weather by month'),k.shortPlace(a.sel)..' · '..a.stamp(0))local ci=a.current()local cR=(k.Z(a.sel)==3 and k.O(a.sel)>=55)and 4 or k.Z(a.sel)
for m,dR in ipairs(a.calendar())do
local h=8+(m-1)%3*155;local c=80+H((m-1)/3)*118
local f=a.heat(a.sel)-a.temps[cR][ci]+a.temps[cR][m]a.btn(h,c,152,110,nil,a.debug and function()a.date(m);k.updateRoutes();a.screen='map'end or nil)a.text(h+4,c+18,dR,144,19,true)
a.bold(h+4,c+52,(f>0 and'+'or'')..f..'°',144,25,true)if m==ci then a.ink(h+16,c+94,120,7)end
end
a.wrap(b(false,'Frost and heat make the road harder and a night outside more dangerous.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b(false,'Live a month'),function()o.live(30)end);a.btn(244,630,228,54,b(false,'Week plan'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function dm()a.header(b(false,'Menu'))
local V={{b(false,'Saves'),a.go('slots')},{b(false,'Worlds and finished lives'),function()a.open('roster',2)end},{b(false,'Side buttons'),a.go('keys')},{b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end},
{b(false,'Settings'),a.go('settings')},{b(false,'New life'),function()a.Guide.newGame()end},{b(false,'Exit to the start screen'),function()if a.playing()then E.saveSlot(0,true)end;a.home()end},{b(false,'Leave the game'),a.quit},
}for l,z in ipairs(V)do a.btn(8,72+(l-1)*66,464,59,z[1],z[2])end
a.text(16,606,'Life17 '..r.ver..b(false,' · world #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function du()a.header(b(false,'Settings'))local function bn()E.saveIndex()end
a.btn(8,80,464,70,b(false,'Language: English'),a.otherLang)a.btn(8,160,464,70,b(false,'Side buttons: what they do'),a.go('keys'))a.btn(8,240,464,70,b(false,'Map: ')..(a.mapLite and b(false,'plain, fast')or b(false,'detailed')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bn()end)
a.btn(8,320,464,70,b(false,'World events: ')..(a.noEvents and b(false,'off')or b(false,'on')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b(false,'Program status'),a.go('diagnostics'))a.btn(8,490,464,60,b(false,'Debug: ')..(a.debug and b(false,'on')or b(false,'off')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function dc()a.header(b(false,'Program status'))local a0=a.mem()local V={{'Lua',tostring(_VERSION)},{b(false,'Version'),r.ver},{b(false,'Memory'),a0 and(H(a0)..' KB')or'—'},
{b(false,'Memory peak'),a.highGC and(H(a.highGC)..' KB')or'—'},{b(false,'Reads and writes'),E.ioReads..' / '..E.ioWrites},{b(false,'Save size'),E.lastSaveBytes..' B'},{b(false,'World'),'#'..a.seed..', '..(a.totalHex or 0)},
}for l,z in ipairs(V)do
local c=80+(l-1)*52
a.text(16,c,z[1],260,20);a.bold(280,c,z[2],184,20)a.line(14,c+40,466,c+40)end
a.btn(8,470,464,62,b(false,'Free memory'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
r.reg('ui_shell',{drawFallback=cm,dock=o.dock,startLife=o.startLife,createLife=o.createLife,screens={start=cm,import11=dg,slots=dw,roster=ds,bio=c7,
new=dn,code=c9,creator=da,letter=dj,map=cl,world=cl,place=dr,go_walk=dy,city_item=c8,hero=df,deals=db,journal=di,
trip=dx,inspect=dh,layers=dl,season=dt,menu=dm,settings=du,diagnostics=dc,}})
end
do
local a=r.V
local H,ac,K,G=r.math.fl,r.math.min,r.math.max,r.math.clamp
local b=a.L
local k,D,E=a.World,a.Hero,a.Store
local function J(C)return b(C[1],C[2])end
local I={topic=nil}a.Guide=I
local b7={{{false,'Find a place to sleep'},{false,'Without a roof a night gives 24 energy and a shift takes 40. A room or a dormitory: Place, Housing.'},function(d)return d.housing~='none'end,'housing'},
{{false,'Find a job'},{false,'Place, Work. Take any that fits: experience and skill open the next one.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{false,'Live until payday'},{false,'Press Week at the bottom. You are paid on Mondays; food and rent are charged by themselves.'},function(d)return(d.weeksExp or 0)>=1 end,nil},
{{false,'Save $50'},{false,'A reserve for illness. A doctor costs from $6, a lost week costs more.'},function(d)return d.cash>=50 end,nil},{{false,'Study or grow in a trade'},{false,'Evening school: Place, Study. Skill also grows by itself with every shift.'},function(d)return(d.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{false,'Meet people'},{false,'Place, People. Friends find you work, help with money and vote for you.'},function()return#a.Know.contacts>=2 end,'place'},
{{false,'Choose what to live for'},{false,'A house, a factory, a family, the mayor\'s chair, the road. Goals are in Affairs.'},function(d)return d.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function I.nextStep()for e,q in ipairs(b7)do if not q[3](a.person)then return e,q end end end
local a5={{{false,'Where to begin'},{false,'the steps and what is done'}},{{false,'What is on the screen'},{false,'the top line and the bar below'},{
{false,'Top line: time, money, health (HP), energy (En), food (Fd), stress (St). The more the better, except stress.'},
{false,'Five tabs below. Map: where to go. Place: all you can do in town. Hero: health, skills, bag. Affairs: everything begun. Journal: what has happened.'},
{false,'Next to them are two buttons of time: Day and Week. They are on almost every screen.'},{false,'A row with a bracket on the right opens. The arrow at the top left goes back.'}}},
{{false,'How time passes'},{false,'day, week, shift, sleep'},{{false,'Everything takes hours: a walk, a doctor, study. When they run out, press Day: the hero works the shift, eats, sleeps and wakes at eight tomorrow.'},
{false,'Week lives seven days at once. If something important happens, time stops by itself and asks you.'},{false,'The pace of work and the food are set in the Week plan: tap the line to the right of the date.'},
{false,'A whole month can be lived from the calendar: tap the date.'}}},{{false,'Strength, illness, death'},{false,'what kills and what saves'},{
{false,'Only sleep restores energy: 75 under a roof, 60 in a dormitory, 24 outside. A shift takes 32 to 56.'},{false,'Tap any figure in the top line to see what to do about it. The bar, the bath house, the park and rest calm the nerves. At the very edge the game offers by itself.'},
{false,'You can die: of age, illness, an injury at work, a crash, hunger or foolishness. The risk for a year is shown in Hero, Health.'},
{false,'Have a check-up once a year: serious illnesses are silent at first. After death you may go on as your child.'}}},{{false,'Work and study'},{false,'how pay grows'},{
{false,'There is simple work for hands and there are posts for a diploma. Each vacancy says what you lack. A town in decline lays people off more often.'},
{false,'Pay grows with skill. After a couple of months a Promotion button appears on the Jobs screen.'},{false,'Once a week you may take a hard task and do it by hand: an operation, a diagnosis, a powder, a part, wiring, the till, a report. Three stars give money, skill and fame. People remember the work later, not always kindly.'},
{false,'Drivers, engine drivers and pilots make runs over the map: choose the speed, watch tiredness and fuel. Doctors, craftsmen, reporters and detectives drive out to villages.'},
{false,'Heavy work is more dangerous. Engineers, buyers and managers are sent on trips: a bonus and new people.'},{false,'At the Town Hall you may be honest or take money. Choose in Affairs, Service.'}}},
{{false,'House and land'},{false,'rooms, plots, demolition'},{{false,'Buy a ready house or build on your own plot. Inside you decide where the kitchen and the bath are, and let spare rooms.'},
{false,'The town plan: Place, Plan. Tap any building or plot and everything you can do with it appears below.'},{false,'Another man\'s shop or plant can be bought and run, or bought to be pulled down for something of your own.'},
{false,'Contractors build: cheap ones are late and vanish, dear ones are on time.'}}},{{false,'Your own business'},{false,'a stall, a shop, a factory'},{
{false,'Begin with a stall for $200: it needs no workers. Look in once a week: stock, cash, price.'},{false,'A workshop and a factory need a town permit. A rich centre hates smoke, a poor town is glad of jobs. The outskirts and filters help.'},
{false,'The building consists of workshops or departments. Choose the purpose and equipment of each and add new ones.'},{false,'With more than two workshops you need a manager. He also works while you are away. Of a profit above $250 a week the town takes a quarter or more.'}}},
{{false,'The road'},{false,'the map, tickets, trips'},{{false,'Tap a town on the map, then Route. Walking takes hours and energy, nights are spent in a tent. Tickets and lifts are faster.'},
{false,'Before a long way take two or three rations and medicine.'},{false,'Away for long: the room goes to others and the job is lost. Leave is taken in Work.'}}},
{{false,'Growth and games'},{false,'level, skills, fights, odd jobs'},{{false,'Hero, Growth. Work, games, deals and fights give experience. Each level opens one skill of eighteen.'},
{false,'A trait is raised by training once a day, by three at most. Strength and endurance go with age and illness.'},
{false,'Chances are counted for you: wits and agility save you from the police, charm from refusals and attacks; fame in a town may be bad too.'},
{false,'Affairs: the board of odd jobs, boxing, wrestling and cellar fights. The better you play, the better the pay.'}}},{{false,'Stage and tours'},{false,'songs, a band, fame'},{
{false,'Affairs, Music. Write, rehearse and play. At first you play in a yard for coins, so keep your job.'},{false,'A second concert in the same town within a month gives little. Five towns in 70 days make a tour with a bonus.'}}},
{{false,'Trade and shares'},{false,'cafés, chains, shares, currency'},{{false,'Shares are bought in big towns, later by telephone. Go and see the plant first: sometimes there is only a sign. Your own plant can be listed too.'},
{false,'A café, a barber, a hotel, a cinema, a paper, haulage and a farm. Choose each week what to offer. Guess the taste of the town and people come.'},
{false,'The taste changes every month. A day behind the counter will tell you.'}}},{{false,'Owners and buildings'},{false,'notices, floors, the paper'},{
{false,'The notices and the plan show the same. The rest is up to the owner: tap a building, See the owner.'},{false,'You name the sum to the owner yourself. A clever, well-read hero sees a rough price, others bargain blindly. Words and fear make a person softer.'},
{false,'Empty and public land belongs to the town: talk to the mayor. Stations and the Town Hall are not for sale. A week after a killing a new person comes.'},
{false,'Build anything on your plot. Any building of yours has floors and rooms: a restaurant below, offices above, flats under the roof.'},
{false,'The journalist writes well or ill of you. An honest one cannot be bought: the whole town will read of the bribe.'}}},{{false,'The street and the law'},{false,'robbers, a gang, prison'},{
{false,'In a dangerous town you may be robbed. Giving up the wallet is cheaper than mending ribs. Town info shows how safe it is.'},
{false,'You may do it yourself: pockets, houses, raids, districts. Three towns make you king of the streets. Each country searches for itself.'},
{false,'Prisons are few. You are taken to the nearest one and released there.'}}},{{false,'Disasters and great works'},{false,'ruins, roads, dams'},{
{false,'The paper writes of disasters. Come at once and you will see ruins: hands are needed, prices and jobs differ. Rebuilding takes months.'},
{false,'Great works change the map: rails, a highway, a dam, a lighthouse, a mast, an airfield, a monument, a reserve, an observatory. A known person proposes them; money and shifts build them.'}}},
{{false,'People and family'},{false,'friends, love, children'},{{false,'Trust grows with meetings and help and fades if a person is forgotten.'},{false,'You may live with somebody close and marry. Children need time and money, but one of them will carry on your story.'}}},
{{false,'The town and the mayor'},{false,'elections, treasury, bribes'},{{false,'To become mayor you need a certificate, fame and half a year of work. Then you have the budget, building and approval: below 22% you are out.'},
{false,'A mayor can pull down, move and build almost anything. People remember what they lost.'},{false,'The mayor and the police chief do not always take, and you name the sum: an envelope is enough for one, a pack is too little for another. An honest one calls witnesses. Ask around first.'}}},
{{false,'Districts'},{false,'rich, poor, raids'},{{false,'Districts have names, wealth and order of their own. The centre is not always the best: a suburb may be richer. Plan, A list shows all buildings by district.'},
{false,'In a rich district land costs more, and shops and illegal firms sell more.'},{false,'An illegal workshop or betting office is caught less often in a poor district. The risk is shown when you choose the place. A business can be moved.'},
{false,'For a weekly envelope the police chief makes raids rarer, the mayor covers you for half a year. After four years a new chief comes.'}}},
{{false,'Buttons and saves'},{false,'side buttons, slots'},{{false,'Side buttons can do what you like: day, week, month, a meal, a tab. Menu, Side buttons.'},
{false,'The game saves itself after every day. Six slots keep several lives.'},{false,'Heroes are made once and kept in New life. One hero can live many different lives.'}}},
}local function de()local i=I.topic and a5[I.topic]if not i then
a.header(b(false,'How to play'))local s=#a5
for e,j in ipairs(a5)do
local h,c=8+(e-1)%2*234,72+H((e-1)/2)*68
a.card(h,c,e==s and s%2==1 and 464 or 230,64,function()I.topic=e end)
a.bold(h+12,c+7,J(j[1]),e==s and 440 or 210,19);a.text(h+12,c+35,J(j[2]),e==s and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(J(i[1]))local c=80
if i[3]then for W,q in ipairs(i[3])do c=a.wrap(J(q),c,444,26)+16 end
else
local as=a.playing()and a.person.alive
local T=as and I.nextStep()local b1=0
for e,q in ipairs(b7)do
local ck=as and q[3](a.person)a.box(14,c+2,20,20);if ck then a.ink(18,c+6,12,12)end
a.bold(46,c,J(q[1]),420,20)if not ck and b1<4 then b1=b1+1;c=a.wrapAt(J(q[2]),46,c+27,418,22,3)+8 else c=c+36 end
if e==T and q[4]and r.screens[q[4]]then a.btn(46,c,240,42,b(false,'Go there'),function()I.topic=nil;if q[4]=='place'then a.open('place',3)else a.open(q[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b(false,'All topics'),function()I.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b(false,'Next'),function()I.topic=I.topic%#a5+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function I.newGame()a.draft='';a.candidate=nil;a.originPick=1;I.hid=nil;a.screen='pick'end
local function dq()
local N=E.loadIndex()a.header(b(false,'Who will you be?'))local y={}for aM=1,N.nextHid do y[#y+1]=N.heroes[aM]end
if#y==0 then a.wrap(b(false,'Your heroes live here. Make the first one: name, face, abilities. The hero is kept and can begin as many lives as you like.'),90,444,28)end
local aP
a.Face.coarse=#y>5
for e,f in ipairs(y)do
if e>8 then break end
local h,c=8+(e-1)%2*234,68+H((e-1)/2)*116
if I.hid==f.hid then aP=f end
a.card(h,c,230,110,function()I.hid=f.hid end)if I.hid==f.hid then a.box(h+3,c+3,224,104);a.box(h+4,c+4,222,102)end
a.Face.draw(h+8,c+18,0.76,f.note and f.note:find('%.')and f.note or a.Face.of(f),f.age)local dD,dM=f.name:match('^(%S+)%s*(.*)$')a.bold(h+92,c+14,dD or f.name,132,19);a.text(h+92,c+38,dM or'',132,18)a.text(h+92,c+64,a.years(f.age),132,17)local aF,s=1,0;for B=1,6 do if f.stats[B]>s then aF,s=B,f.stats[B]end end
a.text(h+92,c+85,D.statNames()[aF]..' '..s,134,15)end
a.Face.coarse=nil
local function cB()a.candidate=E.loadHeroTemplate(aP.hid);return a.candidate end
if aP then
a.btn(8,540,464,66,b(false,'Play: ')..aP.name,function()cB();a.screen='new'end)
a.btn(8,612,228,52,b(false,'Edit'),function()cB();a.screen='creator'end)a.btn(244,612,228,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),aP.name..b(false,' will leave the list. Lives already started are kept.'),function()E.deleteHeroTemplate(aP.hid);I.hid=nil end,b(false,'Remove'))
end)elseif#y>0 then a.text(16,560,b(false,'Tap a hero.'),448,20,true)end
a.btn(8,670,228,50,b(false,'Make a hero'),function()if#y>=E.maxHeroes then a.err=b(false,'No room left: remove somebody.');return end
D.reroll();a.screen='creator'end)a.btn(244,670,228,50,b(false,'Somebody at random'),function()D.reroll();a.screen='new'end)a.btn(8,728,464,62,b(false,'Back'),a.go(a.playing()and'menu'or'start'))end
local function bo(s)return function()a.UI.live(s)end end
local aR={{'page',{false,'Turn pages'}},{'day',{false,'Live a day'},bo(1)},{'week',{false,'Live a week'},bo(7)},{'month',{false,'Live a month'},bo(30)},{'rest',{false,'A day off without a shift'},function()if a.Week.pendingAny()then return bo(1)()end;local aO;r.tx(function()a.Week.restDay()end);a.err=b(false,'A day off: you slept well.')end},
{'eat',{false,'Eat lunch · $2'},function()local d=a.person
if k.S(a.hero)and d.cash>=2 then if d.satiety>=92 then a.err=b(false,'You are full.')elseif a.Week.spend(45)then r.tx(function()d.cash=d.cash-2;d.satiety=ac(100,d.satiety+42)end);a.err=b(false,'You ate. Food ')..d.satiety..'.'end
elseif(d.rations or 0)>0 then a.UI.eatRation()else a.err=b(false,'No canteen and no ration here.')end
end},{'back',{false,'Back'},function()a.back()end},{'save',{false,'Save the game'},function()if E.saveSlot(0,true)then a.err=b(false,'Saved.')end end},
{'map',{false,'Map'},function()a.open('map',1)end},{'place',{false,'Place'},function()a.open('place',1)end},{'hero',{false,'Hero'},function()a.open('hero',1)end},{'deals',{false,'Affairs'},function()a.open('deals',1)end},{'body',{false,'Health and risk'},function()a.screen='body'end},
{'plan',{false,'The town plan'},function()local F=k.S(a.hero);if F then a.Town.show(F)else a.err=b(false,'You are not in a town.')end end},{'none',{false,'Nothing'},function()end},}a.keys={up=1,down=1,page=true}I.ACT=aR
function I.press(e)
local p=aR[a.keys[e]or 1]if not p or p[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
p[3]()return true
end
local function dk()a.header(b(false,'Side buttons'),b(false,'choose a button, then an action'))
I.key=I.key or'up'for l,e in ipairs({'up','down'})do
local h=8+(l-1)*236
a.btn(h,74,228,70,'',function()I.key=e end)a.bold(h+8,82,e=='up'and b(false,'Upper')or b(false,'Lower'),212,19,true)a.text(h+8,110,J(aR[a.keys[e]][2]),212,16,true)if I.key==e then a.ink(h+8,134,212,5)end
end
local cu=math.ceil(#aR/2)for l,p in ipairs(aR)do
local h,c=8+(l>cu and 236 or 0),154+(l-1)%cu*52
a.btn(h,c,228,46,'',function()a.keys[I.key]=l;a.sideOff=false;E.saveIndex()end)a.text(h+8,c+14,(a.keys[I.key]==l and'● 'or'')..J(p[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'● 'or'○ ')..b(false,'Turn pages first, if there are any'),function()a.keys.page=not a.keys.page;E.saveIndex()end)a.wrap(b(false,'In questions the lower one is yes, the upper one no.'),642,444,21,1)
a.bottom(a.go('menu'))end
r.reg('guide',{screens={help=de,pick=dq,keys=dk}})
end
local a=r.V
local H,ag,K,L,G=r.math.fl,r.math.abs,r.math.max,r.math.round,r.math.clamp
local b=a.L
function a.stop()local m=a.task
a.task=nil
if m and m.building then
a.report={peak=m.peak,slow=m.slow,auto=m.auto,taps=m.taps,code=a.seed}
end
if m and m.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(a8)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(a8 and 3 or 1)if a.paints>=12 or(a8 and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(a8)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if a8 or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
pcall(a.Store.saveSlot,0,false)end
end
function a.schedule(m)if m.pending or m.ticking then return end
if ctx and ctx.after and not m.tryTick then
m.pending=true
local R,bX,n=pcall(function()return ctx:after(m.hush and 1 or 25,function()if a.task==m and m.pending then m.pending=false;m.auto=m.auto+1;a.step()end
end)end)if R and bX~=false and not n then return end
m.pending=false
end
if ctx and ctx.set_tick then
local R,bX,n=pcall(ctx.set_tick,ctx,50)m.ticking=R and bX~=false and not n
end
end
function a.tidy()local u=a.mem()if not u or u<(a.gcBase or 0)*1.35 then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or u else a.gcBase=1e9 end
end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=b(false,'All saved. If the game is still open, press the pad under the screen.')a.leaving=true
end
local function cg()if not a.leaving or a.task then return end
a.leaving=nil
local function cN(i)return i and(pcall(function()i:quit()end)or pcall(function()i.quit()end))end
local W=cN(ctx)or cN(ctx and ctx.system)end
function a.step(cD)local m=a.task
if not m then return end
m.started=a.now();m.left=cD and 220 or 110
local R,cH=coroutine.resume(m.co)local T=a.now()m.slow=K(m.slow,T-m.started)local a0=a.mem()if a0 then m.peak=K(a0,m.peak or 0);a.tidy()end
if not R or coroutine.status(m.co)=='dead'then
a.stop()if not R then
a.failure=tostring(cH);a.resetHits()elseif not m.loading then
a.autosave(m.from~=a.screen)end
a.repaint(m.from~=a.screen)cg()return cH
end
a.schedule(m)if cD and not m.hush or(not m.pending and not m.ticking)or(T-m.paint>=(m.hush and 1500 or 350))then
m.paint=T
a.repaint()end
return true
end
function a.run(aj,cC)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local cs=a.screen
local z=aj()if not cC then a.autosave(cs~=a.screen)end
a.repaint(cs~=a.screen)cg()return z
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(aj),phase=1,loading=cC,auto=0,taps=0,slow=0}return a.step()end
function a.busy(aL)a.g=aL;aL:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local m=a.task
if a.failure then
a.header(b(false,'Runtime error'))
a.wrap(tostring(a.failure),110)a.text(16,620,b(false,'Tap screen to return to start'),448,20,true)return
end
local c1={'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}
local c0={'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}if not m.building and not m.hush and a.person then
local d=a.person
a.bold(16,150,a.cancel and b(false,'Stopping…')or b(false,'Time passes'),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  ·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,b(false,'Money'),150,21);a.bold(198,262,a.dollars(d.cash or 0),240,22)a.bar(304,b(false,'Health'),d.health or 0,100)a.bar(346,b(false,'Energy'),d.energy or 0,100)
a.bar(388,b(false,'Food'),d.satiety or 0,100)a.bar(430,b(false,'Peace'),100-(d.stress or 0),100)a.btn(40,560,400,76,b(false,'Stop'))a.text(16,650,b(false,'or any side button'),448,17,true)return
end
a.header('Life17  '..r.ver)
if m.hush then a.text(10,340,b(false,'Drawing…'),460,30,true);return end
a.text(10,200,m.building and b(false,'Building world')or b(false,'Calculating'),460,30,true)a.text(12,285,(a.ru and c1 or c0)[m.phase]or'...',456,23,true)
for e=1,10 do
local h=35+41*(e-1)if e<=(m.phase or 1)then a.ink(h,350,36,18)else a.box(h,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b(false,'Cancel'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local cX={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,map=1,world=1,place=1,hero=1,deals=1,journal=1}
local a4={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local aU={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local c2={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
r.screens.confirm=function()local j=a.dlg
if not j then a.screen=a.playing()and'place'or'start';return end
a.header(j.title)local c=a.wrap(j.text,120,444,28)c=K(c+30,320)a.btn(8,c,464,76,j.yes or b(false,'Yes'),function()a.dialogAnswer(true)end)a.btn(8,c+92,464,76,b(false,'Cancel'),function()a.dialogAnswer(false)end)
a.text(16,c+186,b(false,'Side buttons: ▼ yes, ▲ cancel'),448,17,true)end
local cU={prison=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function cq(q)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local t=a.Way.force(q);if t then return t end end
if cU[q]or not a.inGame or not a.person then return nil end
if not a.person.alive then return r.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return q~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(q=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(q)end
end
local function dp()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=cq(a.screen)or a.screen
local q=a.screen
a.frameOn=(not cX[q]and a.playing())or nil
a.frameModal=a4[q]~=nil or q=='run'and a.Runs.locked()a.frameTabs=c2[q]~=nil
local aj=r.screens[q]if aj then
aj()elseif r.mods.ui_shell and r.mods.ui_shell.drawFallback then
r.mods.ui_shell.drawFallback()else
a.header('Life17  '..r.ver)a.info(2,b(false,'Screen not loaded: ')..tostring(q))
a.bottom(a.go('start'))end
if a.screen~=q then return false end
a.oy=0
if a.frameOn and not a.frameModal and r.mods.ui_shell then r.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local c=aU[q]and q~='start'and 79 or 4
a.cut(6,c,468,46);a.toast(c,46)end
a.frameOn=nil
return true
end
local function bE()for W=1,4 do if dp()then return end end
end
a.redraw=bE
function a.back()local n=a.nav[#a.nav]if n then a.screen=n[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function eb(ax,aG,aX)local q=a.screen
local cP=a.navFilter
a.navFilter=nil
if q==ax or q=='confirm'then return end
for e=#a.nav,1,-1 do
local n=a.nav[e]if n[1]==q then
for m=#a.nav,e,-1 do a.nav[m]=nil end
if not cP and a.filter==aG then a.filter,a.page=n[2],n[3]end
if aU[q]then a.nav={}end
return
end
end
if aU[q]then a.nav={}elseif not a4[ax]then a.nav[#a.nav+1]={ax,aG,aX}end
if not cP and a.filter==aG then a.filter=1 end
if a.page==aX then a.page=1 end
end
local function ah(aj)local ax,aG,aX=a.screen,a.filter,a.page
if ax=='confirm'and a.dlg then ax,aG,aX=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local z=aj()eb(ax,aG,aX)return z
end
a.act=ah
local function cv(e)local ay=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
a.err=nil
if e=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if a4[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if aU[a.screen]then return false end
a.back()return true
end
if ay==0 then
if e=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(ay==1);return true end
if not a4[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(ay==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=G((a.page or 1)+ay,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local s=(a.filter-1+ay)%a.tabCount+1
if a.tabActions and a.tabActions[s]then a.tabActions[s]()else a.filter=s;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local a9=a.World.Cities()local aI=a.World.S(a.sel)or(ay==1 and 0 or#a9+1)for W=1,#a9 do
aI=(aI-1+ay)%#a9+1
local l=a9[aI]and a.World.cityHex and a.World.cityHex(aI)if l then a.sel,a.center,a.layerKey=l,l,nil;return true end
end
return true
end
return false
end
local bF,bG
local function bM(n)local h,c=n.x or 0,n.y or 0
if n.phase=='down'then bF,bG=h,c;return true end
if n.phase~='up'then return true end
a.err=nil
local Y,C=h-(bF or n.down_x or h),c-(bG or n.down_y or c)bF,bG=nil,nil
if ag(Y)+ag(C)>30 and a.screen=='map'and a.World then
local p,A=a.World.xy(a.center)if ag(Y)>=ag(C)and ag(Y)<40 then Y=Y<0 and-80 or 80 end
a.center=1+G(G(p,2,a.cols-3)-L(Y/80),2,a.cols-3)+a.cols*G(G(A,3,a.rows-4)-L(C/69),3,a.rows-4)a.layerKey=nil
return true
end
if ag(Y)+ag(C)>90 and(a.pageMax or 1)>1 then
local j=(ag(Y)>ag(C)and Y or C)<0 and 1 or-1
a.page=G((a.page or 1)+j,1,a.pageMax)return true
end
for l=1,a.hitCount do
local f=a.hits[l]if h>=f[1]and c>=f[2]and h<f[1]+f[3]and c<f[2]+f[4]then
f[5](h,c)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local bV=a.tiles[e]local b2,eh,ec=bV&0x1FF,(bV>>9)&0x3FF,(bV>>19)&0xFFF
local bz,cc=ag(h-b2),ag(c-eh)if(a.screen=='world'and bz<=230/a.cols and cc<=226/a.rows)or(a.screen=='map'and bz<=40 and cc<=46-bz*23/40)then
a.sel=ec
if a.screen=='world'or b2<36 or b2>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local cJ,cA,bO={},nil,-1000
local function dK(n)local bi=n.phase or n.state
if bi==nil or bi=='down'or bi=='press'then cJ[n.key or'']=true
elseif bi~='up'or cJ[n.key or'']then return false end
local T=a.now()if T>0 and n.key==cA and T-bO<250 and T>=bO then return false end
cA,bO=n.key,T
return true
end
function on_load(F)ctx=F or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(F)ctx=F or ctx;local m=a.task;if m and m.ticking then m.auto=m.auto+1;a.step()end end
function on_resume(F)ctx=F or ctx;if a.task then a.step()end end
function on_draw(F,aL)ctx=F or ctx
if a.task or a.failure then a.busy(aL);return end
a.g=aL
local R,n=pcall(bE)a.oy,a.frameOn=0,nil
a.mem()if not R then
a.resetHits();aL:clear(0)a.text(14,12,b(false,'Screen error: ')..tostring(a.screen),450,22)
a.wrap(tostring(n),80,440,24)a.btn(8,500,464,70,b(false,'To the map'),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local cW=setmetatable({},{__index=function()return function()end end})local cV={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}
local function el()local m=a.task
if not m then return end
local t=cq(a.screen);if t then a.screen=t end
if not cV[a.screen]then return end
local q,O=a.screen,a.g
m.hush,a.dry,a.g=true,true,cW
pcall(bE)a.g,a.dry,m.hush=O,nil,nil
a.oy,a.frameOn=0,nil
a.screen=q
end
local function bK(z)if a.swapTo then local ee=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(ee);return z end
if z and a.World and a.playing()then
local m=a.task;if m then m.hush=true end
a.World.prepare()if m then m.hush=nil end
if a.inGame then el()end
end
return z
end
a.ready=bK
function on_input(F,n)ctx=F or ctx
local aZ=n.type=='key'if aZ and not dK(n)then return true end
if a.failure then
if aZ or n.phase=='up'then a.home()end
return true
end
if a.task then
if aZ or(n.type=='pointer'and n.phase=='up')then
local m=a.task
local c=n.y or 0
if m.hush then a.step(true);return true end
if aZ or(m.building and c>=706)or(not m.building and c>=545 and c<700)then
if m.building then a.home()else a.cancel=true;a.step(true)end
else
m.taps=m.taps+1;a.step(true)end
end
return true
end
if aZ then
local d0=aU[a.screen]and a.screen~='world'
if n.key=='back'and d0 then a.err=nil;return false end
return a.run(function()return bK(ah(function()return cv(n.key)end))end,false)end
if n.type~='pointer'then return false end
if n.phase~='up'then return bM(n)end
return a.run(function()return bK(ah(function()return bM(n)end))end,false)
end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=r;r.handlePointer=bM;r.handleKey=cv end
