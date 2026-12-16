local t=L17
do
local a=t.V
local T,H,D,z,S=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local c,U=a.L,a.roll
local p,Z,a6,V,an=a.World,a.Civic,a.Hero,a.Scene,a.Week
local F=V.dice
local function G(K)return c(K[1],K[2])end
local function A()return a.elapsed or 0 end
local h
local function aw()return{own={},ipo={}}end
h=aw()local f={}a.Stock=f
function f.get()return h end
local cd={{false,'Dawn'},{false,'Progress'},{false,'Titan'},{false,'Lind Brothers'},{false,'North'},{false,'Phoenix'},{false,'Orion'},{false,'Hope'},{false,'Granite'},{false,'Mercury'},{false,'Atlas'},{false,'Sunrise'}}
local bM={{false,'crown'},{false,'lira'},{false,'thaler'},{false,'franc'},{false,'dinar'},{false,'peso'},{false,'ducat'},{false,'mark'}}local function bR(l)return'$'..T(l/100)..'.'..string.format('%02d',l%100)end
function f.name(g)
if g.k=='co'then return'«'..G(cd[g.b])..'»'end
if g.k=='fx'then return G(bM[(g.c-1)%#bM+1])..' · '..p.title(p.Countries()[g.c])end
return g.k=='bond'and c(false,'State loan')or g.k=='fund'and c(false,'Whole market fund')or c(false,'Digital coin')
end
local function bO(g)if g.k=='co'then return p.product(p.Cities()[g.c],g.u)..', '..p.title(p.Cities()[g.c])end
return g.k=='fx'and c(false,'currency')or g.k=='bond'and c(false,'4% a year, a steady price')or g.k=='fund'and c(false,'a little of every plant')or c(false,'rests on a word of honour')
end
local function bi()if not h.a then
h.a={{k='bond',p=2500,v=2500,h={2500}}}local b9,l={},#p.Cities()for b=1,l do local I=(U(b,901,l)+b*7)%l+1;local r=p.Cities()[I]if#h.a<11 and not b9[I]and not r.ghost and r.items and r.items[1]then
b9[I]=true;local K=800+U(I,902,40)*100
h.a[#h.a+1]={k='co',c=I,u=1,b=#h.a,p=z(K*(70+U(I,903,70))/100),v=K,h={}}end end
if#h.a>4 then h.a[4].x=A()+250+F(300)end
end
local function bm(o)for N,g in ipairs(h.a)do if g.k==o then return true end end end
local function ac(o,I,K)h.a[#h.a+1]={k=o,c=I,p=K,v=K,h={}}end
if a.year>=1971 and not bm('fx')then for I=1,H(6,#p.Countries())do ac('fx',I,40+U(I,905,30)*12)end end
if a.year>=1976 and not bm('fund')then ac('fund',nil,5000)end
if a.year>=2010 and not bm('coin')then ac('coin',nil,900)end
end
function f.fee()local r=p.city(a.hero)
if a.year>=1998 then return 3 elseif r and not r.ghost and r.class>=3 then return 10 elseif a.year>=1905 and r and not r.ghost then return 25 end end
local ci={{false,'won an order from the navy'},{false,'hired a night shift'},{false,'made a novelty, sold out before noon'},{false,'paid off its debts'}}
local cc={{false,'a fire in the warehouse'},{false,'the director left no address'},{false,'a whole batch was sent back'},{false,'the workers stopped the machines'}}
local function cV(k)bi()local bT=F(420)==1
local J,aD=0,0
for N,g in ipairs(h.a)do
local au=g.p
if g.k=='co'then
local r=p.Cities()[g.c];local aN=Z.econState(r).id
g.v=D(60,z(g.v*(10000+({boom=g.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aN]+F(131)-66)/10000))
if a.Doom and a.Doom.hits()[g.c]and A()-a.Doom.hits()[g.c].d<7 then g.v=z(g.v*0.5);g.p=z(g.p*0.6)end
if F(60)==1 then local bD=F(2)==1;g.v=z(g.v*(bD and 1.2 or 0.8));g.p=z(g.p*(bD and 1.1 or 0.88));h.news={d=A(),s=f.name(g)..': '..G((bD and ci or cc)[F(4)])}end
if g.x then g.p=z(g.p*1.008)+1
if A()>g.x then g.p,g.v,g.x,g.dead=4,60,nil,true;h.news={d=A(),s=f.name(g)..c(false,': there was no plant. Only a gate and a sign.')}end
else g.p=g.p+z((g.v-g.p)*0.05)end
g.p=D(4,z(g.p*(970+F(59))/1000));J=J+g.p;aD=aD+1
elseif g.k=='fx'then g.v=S(z(g.v*(995+F(9))/1000),10,4000);if F(220)==1 then g.v=z(g.v*0.6);h.news={d=A(),s=f.name(g)..c(false,': devalued by decree, on a Friday evening.')}end;g.p=D(5,g.p+z((g.v-g.p)*0.3)+F(5)-3)
elseif g.k=='coin'then g.p=S(z(g.p*(860+F(287))/1000),20,900000)end
if bT and g.k~='bond'and g.k~='fx'then g.p=D(4,z(g.p*0.62))end
g.h[#g.h+1]=au;if#g.h>24 then table.remove(g.h,1)end
end
for N,g in ipairs(h.a)do if g.k=='fund'and aD>0 then local B=J/aD;if h.mean then g.p=D(50,z(g.p*S(B/h.mean,0.5,1.5)))end end end
h.mean=aD>0 and z(J/aD)or nil
if bT then h.news={d=A(),s=c(false,'The exchange has crashed. Brokers are counting what a pencil costs.')}end
if h.news and h.news.d==A()and next(h.own)then a.log(c(false,'Exchange'),h.news.s)end
h.q=(h.q or 0)+1
if h.q>=13 then h.q=0;local Q=0
for i,e in pairs(h.own)do local g=h.a[i];if g and e.n>0 then if g.k=='bond'then Q=Q+e.n*25 elseif g.k=='co'and not g.dead and not g.x then Q=Q+e.n*g.v*0.009 elseif g.k=='fund'then Q=Q+e.n*g.p*0.007 end end end
Q=z(Q/100);if Q>0 then k.cash=k.cash+Q;a.log(c(false,'Exchange'),c(false,'Dividends and interest: ')..a.dollars(Q)..'.')end
end
end
function f.buy(i,cL)local g,k,aq=h.a[i],a.person,f.fee()if not aq then a.err=c(false,'No broker can be reached from here.');return false end
local b6=g.p*(1+aq/1000)local e=h.own[i]or{n=0,b=0}local l=H(T(H(cL,k.cash)*100/b6),T(800000/g.p)-e.n)
if l<1 then a.err=c(false,'Not enough for a single one, or no more are sold to you.');return false end
return t.tx(function()local I=H(k.cash,math.ceil(l*b6/100));k.cash=k.cash-I;e.n=e.n+l;e.b=e.b+I;h.own[i]=e
a.err=c(false,'Bought: ')..l..c(false,' for ')..a.dollars(I)..'.';a6.gainCraft(k,11,F(4)==1 and 1 or 0);return true
end)end
function f.sell(i,b5)local g,k,e,aq=h.a[i],a.person,h.own[i],f.fee()if not aq or not e or e.n<1 then a.err=c(false,'Cannot sell now.');return false end
return t.tx(function()local l=b5 and D(1,T(e.n*b5))or e.n;local Q=T(l*g.p*(1-aq/1000)/100);local bd=z(e.b*l/e.n)k.cash=k.cash+Q;e.n=e.n-l;e.b=e.b-bd;if e.n<1 then h.own[i]=nil end
a.err=c(false,'Sold for ')..a.dollars(Q)..(Q>=bd and c(false,', profit ')or c(false,', loss '))..a.dollars(math.abs(Q-bd))..'.';return true
end)end
function f.look(i)local g,k=h.a[i],a.person
if p.S(a.hero)~=g.c then a.err=c(false,'The plant is in ')..p.title(p.Cities()[g.c])..'.';return false end
if not an.spend(120)then return false end
return t.tx(function()g.s=A();g.r=g.x and 0 or z(g.v*100/g.p);k.energy=D(0,k.energy-8);return true end)
end
function f.seen(g)if not g.s or A()-g.s>120 then return c(false,'Shares in the paper are one thing, the plant is another. Go and see for yourself.')end
if g.r==0 then return c(false,'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.')end
return g.r>=115 and c(false,'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')or g.r<=87 and c(false,'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
or c(false,'You saw an ordinary plant and ordinary smoke. The price is fair.')end
function f.expose(i)local g,k=h.a[i],a.person
if not(g.x and g.s and A()-g.s<=120)then return false end
return t.tx(function()g.p,g.v,g.x,g.dead=4,60,nil,true;k.cash=k.cash+60;a.Politics.addFame(p.S(a.hero)or g.c,10);a.err=c(false,'The paper printed the photo of the fence. You get $60 and fame +10.');if a.Past then a.Past.add(c(false,'You exposed a plant that never was: ')..f.name(g)..'.')end;return true end)
end
function f.worth(m)return D(0,a.Biz.liquidationValue(m))+D(0,z((h.avg and h.avg[m.id]or m.lastProfit or 0)*45))end
function f.issue(m,a5)local P=f.worth(m)if m.illegal then a.err=c(false,'An illegal workshop is not listed.');return false end
if P<800 then a.err=c(false,'The exchange lists firms from $800. Yours makes ')..a.dollars(P)..'.';return false end
local b=h.ipo[m.id]or{s=0,m=60}if b.s+a5>80 then a.err=c(false,'No more than 80% can be sold.');return false end
return t.tx(function()local Q=z(P*a5/100*0.92);a.person.cash=a.person.cash+Q;b.s=b.s+a5;h.ipo[m.id]=b
a.err=c(false,'The issue is sold. You get ')..a.dollars(Q)..'.'a.log(c(false,'Exchange'),m.name..c(false,': shares sold ')..b.s..'%.');if a.Past and b.s==a5 then a.Past.add(m.name..c(false,' went public.'),true)end;return true
end)end
function f.buyback(m)local b,k=h.ipo[m.id],a.person;local I=z(f.worth(m)*b.s/100*1.1)if k.cash<I then a.err=c(false,'You need ')..a.dollars(I)..'.';return false end
return t.tx(function()k.cash=k.cash-I;h.ipo[m.id]=nil;return true end)end
local cU=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(b0)local m=a.Biz.firms[b0];local b=m and h.ipo[m.id];local P=b and a.Biz.liquidationValue(m)local aa,Q=cU(b0)if aa and b then a.person.cash=D(0,a.person.cash-z(P*b.s/100));h.ipo[m.id]=nil end
return aa,Q
end
local function cE(k,_)h.avg=h.avg or{}for o=#a.Biz.firms,1,-1 do local m=a.Biz.firms[o]h.avg[m.id]=z((h.avg[m.id]or m.lastProfit or 0)*0.85+(m.lastProfit or 0)*0.15)local b=h.ipo[m.id]if b then
local bV=z(D(0,m.lastProfit or 0)*b.s/100);local g=H(bV,D(0,m.cash));m.cash=m.cash-g;k.cash=D(0,k.cash-(bV-g))
b.m=S(b.m+((m.lastProfit or 0)>0 and 1 or-3),0,100)if b.s>50 and b.m<15 then
local w=m.name..c(false,': the shareholders removed you and paid you your part.');a.Biz.closeAndSellFirm(o);a.log(c(false,'Exchange'),w);if _ then _.stopReason=w end
elseif not a.noEvents and not V.q[1]and F(40)==1 and p.S(a.hero)then V.push('sx_meet',{f=m.id,n=m.name})end
end
end
end
local function bu(g,l)local b=h.ipo[g.f];if b then b.m=S(b.m+l,0,100)end end
V.add({sx_meet={t={false,'The shareholders meet'},x={false,'{n}. Forty people with five shares and ten questions each. The first: why are there no sandwiches.'},o={
{{false,'Serve sandwiches · $10'},function(k,g)if k.cash<10 then a.err=c(false,'You need $10.');return false end;k.cash=k.cash-10;bu(g,12);return c(false,'The other questions were dropped unanimously.')end},
{{false,'Show an honest report'},function(k,g)bu(g,F(2)==1 and 10 or-4);k.stress=H(100,k.stress+4);return c(false,'The figures were read aloud. One old lady found an error of one cent.')end},
{{false,'Promise mountains of gold'},function(k,g)bu(g,16);k.stress=H(100,k.stress+10);return c(false,'They applauded standing. Now you must find the mountains.')end}}},
sx_tip={t={false,'A whisper at the desk'},x={false,'The broker leans over: "{n}. Do not ask how I know. Tomorrow everybody will."'},o={{{false,'Buy for $30'},function(k,g)bi();local b=h.a[g.i or 2];if k.cash<30 then a.err=c(false,'You need $30.');return false end;if F(100)<=45 then b.p=z(b.p*1.25)else b.p=z(b.p*0.8)end;k.cash=k.cash-30;local e=h.own[g.i or 2]or{n=0,b=0};local l=D(1,T(3000/b.p));e.n,e.b=e.n+l,e.b+30;h.own[g.i or 2]=e;return c(false,'You bought. So did the broker: from you.')end},
{{false,'Thank him and leave'},{stress=-2},{false,'By evening he was whispering it to the whole hall.'}}}}})local function bS(g,v,q,P,j)local l=#g.h+1;local ay,aG=g.p,g.p
for N,b in ipairs(g.h)do ay,aG=H(ay,b),D(aG,b)end
if aG-ay<g.p*0.06 then ay,aG=ay-g.p*0.05,aG+g.p*0.05 end
local a1,bx
for o=1,l do local b=g.h[o]or g.p;local a9,ba=v+z((o-1)*P/D(1,l-1)),q+j-z((b-ay)*j/D(1,aG-ay));if a1 then a.line(a1,bx,a9,ba);a.line(a1,bx+1,a9,ba+1)end;a1,bx=a9,ba end
end
local function aH(g)local e=g.h[D(1,#g.h-3)]or g.p;local l=z((g.p-e)*100/D(1,e));return(l>0 and'+'or'')..l..'%'end
local function cx(i)local g,k,aq,e=h.a[i],a.person,f.fee(),h.own[i]a.header(f.name(g),bO(g))a.bold(16,82,bR(g.p),200,28);a.text(230,90,c(false,'in a month ')..aH(g),230,18)a.box(14,124,452,130);bS(g,20,132,440,114)a.text(16,264,e and(c(false,'You hold ')..e.n..c(false,' worth ')..a.dollars(T(e.n*g.p/100))..c(false,', paid ')..a.dollars(e.b))or c(false,'You hold none'),448,18)
a.text(16,290,aq and c(false,'Broker\'s fee ')..aq/10 ..'%'or c(false,'The exchange is in big towns. No trading from here.'),448,17)local q=318
if g.k=='co'then q=a.wrap(f.seen(g),q,444,24,3)+6
a.btn(8,406,228,50,c(false,'See the plant · 2 h'),function()f.look(i)end)if g.x and g.r==0 and g.s and A()-g.s<=120 then a.btn(244,406,228,50,c(false,'Tell the paper'),function()f.expose(i)end)else a.btn(244,406,228,50,c(false,'Where it is'),function()local I=p.cityHex(g.c);a.center,a.sel,a.layerKey=I,I,nil;a.screen='map'end)end
end
for o,B in ipairs({25,100,500})do a.btn(8+(o-1)*156,470,152,54,c(false,'For ')..a.dollars(B),function()f.buy(i,B)end)end
a.btn(8,530,464,50,c(false,'Buy for all: ')..a.dollars(k.cash),function()a.confirm(c(false,'Put in everything?'),c(false,'There will be nothing for food and rent until you sell.'),function()f.buy(i,k.cash)end,c(false,'Buy'))end)
if e then a.btn(8,590,228,54,c(false,'Sell half'),function()f.sell(i,0.5)end);a.btn(244,590,228,54,c(false,'Sell all'),function()f.sell(i)end)end
a.bottom(function()h.i=nil end)end
local function ax()bi()if h.i and h.a[h.i]then return cx(h.i)end
a.header(c(false,'The exchange'),c(false,'shares, loans, currencies'))local J=0;for i,e in pairs(h.own)do if h.a[i]then J=J+T(e.n*h.a[i].p/100)end end
a.bold(16,80,c(false,'Your papers are worth ')..a.dollars(J),448,20)
a.tabs({c(false,'Market'),c(false,'Mine'),c(false,'My issue')})if a.filter==3 then
local g,E=a.pager(628,#a.Biz.firms,3);local q=204
if#a.Biz.firms==0 then a.wrap(c(false,'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'),220,444,26)end
for o=g,E do local m=a.Biz.firms[o];local b=h.ipo[m.id]a.card(8,q,464,130);a.bold(20,q+8,m.name,440,19)a.text(20,q+36,c(false,'The firm is worth ')..a.dollars(f.worth(m))..(b and c(false,' · sold ')..b.s..c(false,'% · mood ')..b.m or''),440,17)
for s,w in ipairs({10,25,40})do a.btn(16+(s-1)*112,q+70,106,50,w..'%',function()a.confirm(c(false,'Sell shares: ')..w..'%?',c(false,'You get ')..a.dollars(z(f.worth(m)*w/100*0.92))..c(false,'. This part of the profit will go to people every week.'),function()f.issue(m,w)end,c(false,'Issue'))end)end
if b then a.btn(352,q+70,112,50,c(false,'Buy back'),function()a.confirm(c(false,'Buy the shares back?'),a.dollars(z(f.worth(m)*b.s/100*1.1))..'.',function()f.buyback(m)end,c(false,'Buy'))end)end
q=q+138 end
a.bottom(a.back);return
end
local C={}for i,g in ipairs(h.a)do if a.filter==1 or h.own[i]then C[#C+1]=i end end
if#C==0 then a.wrap(c(false,'No papers yet. The calmest is the state loan.'),220,444,26)end
local g,E=a.pager(628,#C,6)
for o=g,E do local i=C[o];local b=h.a[i];local q=200+(o-g)*66
a.card(8,q,464,61,function()h.i=i end)a.bold(18,q+7,f.name(b),250,18);a.text(18,q+34,h.own[i]and c(false,'you hold ')..h.own[i].n..' · '..a.dollars(T(h.own[i].n*b.p/100))or bO(b),262,15)
bS(b,286,q+10,76,40);a.bold(374,q+8,bR(b.p),94,17);a.text(374,q+34,aH(b),90,16)end
if h.news and A()-h.news.d<14 then a.text(16,602,h.news.s,448,16)end
a.bottom(a.back)end
t.reg('stock',{reset=function()h=aw()end,week_end=function(k,_)
if not k.alive then return end
cV(k);cE(k,_)if next(h.own)and not a.noEvents and not V.q[1]and F(30)==1 and f.fee()and p.S(a.hero)then local i=1+F(H(9,#h.a-1));if h.a[i].k=='co'and not h.a[i].dead then V.push('sx_tip',{i=i,n=f.name(h.a[i])})end end
end,extra=function()return h end,setExtra=function(v)h=aw();for o,K in pairs(v)do h[o]=K end end,deal_cards=function(ak)ak[#ak+1]={c(false,'The exchange: shares, loans, currencies'),function()h.i=nil;a.open('stock',1)end}end,
screens={stock=ax},})
end
do
local a=t.V
local H,D,S=t.math.min,t.math.max,t.math.clamp
local c,U=a.L,a.roll
local p,Z,u,aC,V=a.World,a.Civic,a.Town,a.Works,a.Scene
local F=V.dice
local function G(K)return c(K[1],K[2])end
local function A()return a.elapsed or 0 end
local al={log={}}local f={}a.Alive=f
local a8={{false,'A monument to the station cat'},{false,'A monument to the unknown street sweeper'},{false,'A bronze rider without a horse'},{false,'A monument to the first tram'},
{false,'A girl with an umbrella'},{false,'A monument to the letter Yo'},{false,'The granite loaf'},{false,'A monument to those who wait'}}function f.monument(l)return G(a8[(l-1)%#a8+1])end
local bN={flat={false,'a block of flats'},bc={false,'a business centre'},['13']={false,'a new plant'},sq={false,'a square'},['9']={false,'a monument'}}local aU={[13]={false,'a plant'},[19]={false,'a shop'},[20]={false,'an office'}}
local function aQ(d)local O=u.own[d];if not O then O={};u.own[d]=O end;return O end
local function at(d,aF)local M=u.plan(d);local C={}for i=1,M.n do if aF(M[i],i)then C[#C+1]=i end end
if#C>0 then local i=C[F(#C)];return i,M[i]end
end
local function bB(d,w)table.insert(al.log,1,{c=d,d=A(),s=w});al.log[13]=nil
if d==p.S(a.hero)then a.log(c(false,'The town'),w)end
end
local function be(d,i,R)local bt=R=='9'and F(#a8)or nil
aQ(d)[i]={k='m',s=R,w=({['9']=6,sq=5,flat=14,bc=20})[R]or 16,ci=1,mn=bt}
return bt and f.monument(bt)or G(bN[R])end
local function bX(e)return e.t=='park'or e.t=='own'and e.o.k=='m'and not e.o.w and(e.o.s=='park'or e.o.s=='sq'or e.o.s=='9')or e.t=='obj'and e.k==9 and e.u>1 end
local function bc(e)return e.t=='free'or e.t=='ruin'or e.t=='field'or e.t=='wood'or e.t=='own'and e.o.k=='clear'end
local function cb(d)local I=p.Cities()[d].class
local ad={'flat'}if I>=2 then ad[2]='13'end
if I>=3 and a.year>=1925 then ad[#ad+1]='bc';ad[#ad+1]='bc'end
return ad[F(#ad)]end
function f.replace(d,i,R)local e=u.plan(d)[i]if not e or not bX(e)then return end
local au=a.lower(u.nameOf(d,i))aC.drop(d,e);local w=be(d,i,R)bB(d,c(false,'Pulled down: ')..au..c(false,'. In its place comes ')..w..'.')u.touch();Z.refresh()end
local aj={}function aj.fix(d)
local i,e=at(d,function(e)return e.t=='house'and(e.c or 5)<=6 end);if not i then return end
aQ(d)[i]={k='alt',tt='house',cc=H(10,(e.c or 5)+3)}return c(false,'An old house was repaired. The tenants look for their windows.')
end
function aj.new(d)local i=at(d,bc);if i then return c(false,'Work began: ')..be(d,i,cb(d))..'.'end end
function aj.mon(d)local i=at(d,bc);if i then return c(false,'Soon to open: ')..be(d,i,F(2)==1 and'9'or'sq')..'.'end end
function aj.open(d)for o,n in pairs(aC.gone[d]or{})do local l=tonumber(o:match('^(%d+):'))if n~='x'and aU[l]then aC.gone[d][o]=nil;return c(false,'Open again: ')..G(aU[l])..'.'end end
end
function aj.green(d)local i,e=at(d,bX);if not i then return end
local R=cb(d)if d==p.S(a.hero)and not a.noEvents and not V.q[1]and not(a.jailed and a.jailed())then V.push('al_green',{c=d,i=i,k=R,m=G(bN[R]),n=u.nameOf(d,i)});return end
f.replace(d,i,R)end
function aj.void(d)local i=at(d,function(e)return e.t=='house'and(e.c or 5)<=7 end);if not i then return end
aQ(d)[i]={k='alt',tt='ruin'}return c(false,'One more house stands empty. Boards in the windows, a cat on the steps.')end
function aj.worn(d)local i,e=at(d,function(e)return e.t=='house'and(e.c or 5)>=4 end);if not i then return end
aQ(d)[i]={k='alt',tt='house',cc=D(1,(e.c or 5)-2)}end
function aj.shut(d)local i,e=at(d,function(e)return e.t=='obj'and e.open and aU[e.k]and e.u>1 end);if not i then return end
aC.gone[d]=aC.gone[d]or{};aC.gone[d][e.k..':'..e.u]=A()
return c(false,'Abandoned: ')..G(aU[e.k])..c(false,'. The watchman stayed, out of habit.')end
function aj.lose(d)local i,e=at(d,function(e)return e.t=='own'and e.o.k=='m'and e.o.ci and not e.o.w and(e.o.s=='9'or e.o.s=='sq')end);if not i then return end
local w=a.lower(u.nameOf(d,i));aQ(d)[i]={k='clear'}return c(false,'Taken apart for stone: ')..w..'.'end
local bH,bG={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function f.change(d,Y)
local r=p.Cities()[d]if not r or r.ghost then return end
local aN=Z.econState(r).id
local l=0;for N,e in pairs(u.own[d]or{})do if e.k=='alt'or e.ci then l=l+1 end end
local ar=aN=='boom'or aN=='stable'and F(3)>1 or aN=='stagnant'and F(4)==1
Y=Y or ar and bH[F(#bH)]or not ar and bG[F(#bG)]
if l>=16 and Y~='green'and Y~='lose'and Y~='open'then return end
if Y=='new'or Y=='mon'then
local bl,M=0,u.plan(d);for i=1,M.n do if bc(M[i])then bl=bl+1 end end
if bl<5 then return end
end
local w=aj[Y](d)if w then bB(d,w)end
u.touch();if Y=='shut'or Y=='open'then Z.refresh()end
return w
end
function f.news()local X=al.log[1];if X and A()-X.d<7 then return p.title(p.Cities()[X.c])..': '..X.s end end
function f.last(d)for N,X in ipairs(al.log)do if X.c==d then return X.s end end end
local function bz(g)f.replace(g.c,g.i,g.k)end
V.add({al_green={t={false,'Pegs in the grass'},x={false,'{n}. Men with a tape measure walk the grass. Instead there will be {m}. An old woman on the bench asks if she may finish sitting.'},o={
{{false,'Collect signatures'},function(k,g)k.energy=D(0,k.energy-16)if F(100)<=35+k.stats[5]*4+H(25,a.Politics.getFame(g.c)/3)then a.Politics.addFame(g.c,5);k.mood=H(100,(k.mood or 60)+10);bB(g.c,c(false,'The works were cancelled: people saved the green.'));return c(false,'Even the man with the tape signed. The pegs were pulled out, the bench was painted.')end
bz(g);return c(false,'The signatures were accepted, filed and built over.')end},{{false,'Sign on with the builders'},function(k,g)bz(g);k.cash=k.cash+14;k.energy=D(0,k.energy-20);return c(false,'Two days of work, $14. The old woman got a chair by the fence.')end},
{{false,'Walk past'},function(N,g)bz(g);return c(false,'In a week you could not recall what had grown there.')end}}}})t.reg('alive',{reset=function()al={log={}}end,week_end=function(k)
if not k.alive then return end
local d,l=p.S(a.hero),#p.Cities()if d and F(3)==1 then f.change(d)end
for N=1,2 do local I=F(l);if I~=d then f.change(I)end end
end,extra=function()return al end,setExtra=function(v)al=v or{};al.log=al.log or{}end,})
end
do
local a=t.V
local T,H,D,z=t.math.fl,t.math.min,t.math.max,t.math.round
local c=a.L
local p,Z,u,aK=a.World,a.Civic,a.Town,a.Items
local function G(K)return c(K[1],K[2])end
local f={}a.Block=f
local aB={{{false,'Flats'},1,0.9,1,0,1},{{false,'Shop'},1.9,1.2,0.6,0.06,1},{{false,'Restaurant'},1.6,1.1,0.85,0.12,2},{{false,'Café, bakery'},1.7,1.2,0.6,0.03,1},
{{false,'Offices'},1.5,0.9,1.1,0.07,2},{{false,'Workshop'},1.6,1.1,0.4,0.08,1},{{false,'Hotel'},1.2,0.8,1.1,0.1,2},{{false,'Empty'},0,1,1,0,1},}f.USE=aB
local aT=9
local function bE(x)return x==aT and c(false,'Your rooms')or G(aB[x][1])end
local a7={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function az(x)return{x,x,x}end
local function b7(d)return(aK.weeklyRoomRent(p.Cities()[d])or 6)/5 end
function f.fit(d,x)return(p.Cities()[d].class or 1)>=aB[x][6]end
function f.grid(d,i)
local e=u.own[d]and u.own[d][i]if not e or e.w then return nil end
if not e.g then
if e.k=='rent'then e.g={az(1),az(1),az(1)}elseif e.k=='home'then local j=a.Works.homeAt(d,i);local l=j and a.Home.shape and#a.Home.shape(j)or 1;e.g={};for m=1,D(1,H(5,l))do e.g[m]=az(aT)end
else return nil end
end
return e.g,e
end
function f.made(e)local x=a7[e.k:sub(3)]or 1
e.k='block';e.g={az(x)}e.g[2]=az(x==2 and 1 or x==4 and 1 or x==6 and 5 or x)if x==5 or x==7 then e.g[3]=az(x)end
end
function f.name(e)if e.k~='block'then return c(false,'Building: ')..a.lower(bE(a7[e.k:sub(3)]or 1))end
local l,av={},8
for N,O in ipairs(e.g)do for N,x in ipairs(O)do x=math.abs(x);l[x]=(l[x]or 0)+1;if x~=8 and l[x]>(l[av]or 0)then av=x end end end
return c(false,'Your building: ')..a.lower(bE(av))end
function f.income(d,e)local l,J,b2,r={},0,false,p.Cities()[d]
for N,O in ipairs(e.g)do for N,x in ipairs(O)do if x>0 then l[x]=(l[x]or 0)+1;if x==6 then b2=true end end end end
for m,O in ipairs(e.g)do for N,x in ipairs(O)do
local n=aB[x]if n and f.fit(d,x)then J=J+n[2]*(m==1 and n[3]or n[4])*(1+H(8,l[x]-1)*n[5])*((b2 and(x==1 or x==7))and 0.75 or 1)end
end end
local bq=0;for N,b in pairs(u.own[d]or{})do if b.g and not b.w then bq=bq+1 end end
return z(J*b7(d)*(Z.econState(r).mult or 1)/(1+D(0,bq-1)*0.12))end
function f.week(k,_)local ag=0
for d,cO in pairs(u.own)do for N,e in pairs(cO)do if e.g and not e.w then
ag=ag+f.income(d,e)for N,O in ipairs(e.g)do for o,x in ipairs(O)do if x<0 then O[o]=-x end end end
end end end
ag=z(ag-D(0,ag-250)*0.4);k.cash=k.cash+ag
if _ and ag>0 then _.earned=(_.earned or 0)+ag end
end
function f.fitCost(d,x)return D(4,z(b7(d)*(x==8 and 3 or 15)*D(1,aB[x][2])))end
function f.set(d,i,m,o,x,ag)local L,e=f.grid(d,i)if not L or not L[m]then return false end
if not f.fit(d,x)then a.err=c(false,'The town is too small for it.');return false end
if x==6 and m>1 then a.err=c(false,'Machines stand on the ground floor only.');return false end
local l,bs=0,0
for b,O in ipairs(L)do for s,v in ipairs(O)do local b_=b==m and(ag or s==o);if b_ and math.abs(v)~=x then l=l+1 end;if v==aT and not b_ then bs=bs+1 end end end
if l==0 then return false end
if e.k=='home'and bs==0 then a.err=c(false,'Keep one room: you live here.');return false end
local ab=l*f.fitCost(d,x)if a.person.cash<ab then a.err=c(false,'You need ')..a.dollars(ab)..'.';return false end
return t.tx(function()a.person.cash=a.person.cash-ab
for s=1,3 do if ag or s==o then if math.abs(L[m][s])~=x then L[m][s]=-x end end end
e.c=(e.c or 0)+z(ab/2);u.touch();return true
end)end
function f.floorCost(d,L)return z((aK.homePrice(p.Cities()[d])or 400)*(0.2+#L*0.03))end
function f.maxFloors(d)return H(5,2+(p.Cities()[d].class or 1))end
function f.addFloor(d,i)
local L,e=f.grid(d,i);local k=a.person
if#L>=f.maxFloors(d)then a.err=c(false,'Nothing higher is allowed here.');return false end
local ab=f.floorCost(d,L)if k.cash<ab then a.err=c(false,'You need ')..a.dollars(ab)..'.';return false end
return t.tx(function()k.cash=k.cash-ab;L[#L+1]={-8,-8,-8};e.c=(e.c or 0)+z(ab*0.6);u.touch();return true end)end
function f.takeCost(d)return z((aK.homePrice(p.Cities()[d])or 400)*0.3)end
function f.take(d,i)local e,k=u.own[d][i],a.person
if e.k~='lot'or e.b~='house'and e.b~='bld'then return false end
local ab=f.takeCost(d)if k.cash<ab then a.err=c(false,'You need ')..a.dollars(ab)..'.';return false end
return t.tx(function()k.cash=k.cash-ab
local L={};for m=1,H(f.maxFloors(d),e.b=='bld'and 3 or 2)do L[m]={-8,-8,-8}end
u.own[d][i]={k='block',g=L,c=(e.c or 0)+ab};u.touch();f.open(d,i);return true
end)end
function f.has(d)for N,e in pairs(u.own[d]or{})do if e.g and e.k~='home'and not e.w then return true end end return false end
function f.open(d,i)f.at={d,i};f.f,f.k,f.all=1,1,true;a.screen='block'end
local function cs(v,q,P,j,x,c1)a.box(v,q,P,j)local g=math.abs(x)if x<0 then for b=1,5 do a.line(v+b*22,q+j,v+b*22+18,q)end;a.cut(v+6,q+j/2-13,P-12,26)elseif g==1 or g==7 or g==aT then for b=0,2 do a.box(v+16+b*42,q+6,22,15);a.line(v+27+b*42,q+6,v+27+b*42,q+21)end
elseif g==5 then a.box(v+8,q+5,P-16,16);for b=1,7 do a.line(v+8+b*16,q+5,v+8+b*16,q+21)end
elseif g==6 then for b=0,3 do a.line(v+10+b*32,q+21,v+10+b*32,q+6);a.line(v+10+b*32,q+6,v+42+b*32,q+21)end
elseif g<8 then for b=0,7 do if b%2==0 then a.ink(v+8+b*16,q+5,16,8)else a.box(v+8+b*16,q+5,17,8)end end;a.line(v+8,q+21,v+P-8,q+21)end
a.text(v+3,q+j-25,bE(g),P-6,16,true)end
local function ax()local d,i=f.at and f.at[1],f.at and f.at[2]local L,e=nil,nil
if d then L,e=f.grid(d,i)end
if not L then a.screen='town';return end
f.f=H(f.f or 1,#L)a.header(e.k=='home'and c(false,'Your house by floors')or e.k=='rent'and c(false,'Tenement')or f.name(e),p.title(p.Cities()[d])..c(false,' · a week ')..a.dollars(f.income(d,e)))
local j=58;local bC=96+(5-#L)*j/2
a.ink(16,bC-8,448,5)for m=#L,1,-1 do local q=bC+(#L-m)*j
for o=1,3 do local v=20+(o-1)*147
cs(v,q,146,j,L[m][o],m==1)if f.f==m and(f.all or f.k==o)then a.box(v+2,q+2,142,j-4);a.box(v+3,q+3,140,j-6)end
a.hit(v,q,146,j,function()if f.f==m and f.k==o then f.all=not f.all end;f.f,f.k=m,o end,c(false,'Floor ')..m)
end
end
a.ink(6,bC+#L*j,468,4)a.text(16,398,(f.all and c(false,'Floor ')..f.f or c(false,'Floor ')..f.f..c(false,', room ')..f.k)..c(false,'. Tap again: whole floor or one room.'),448,16)for x=1,8 do local v,q=8+(x-1)%2*236,424+T((x-1)/2)*50
a.btn(v,q,228,45,G(aB[x][1])..' · '..a.dollars(f.fitCost(d,x)*(f.all and 3 or 1)),function()f.set(d,i,f.f,f.k,x,f.all)end)end
a.btn(8,628,464,50,#L>=f.maxFloors(d)and c(false,'No higher here')or c(false,'Add a floor · ')..a.dollars(f.floorCost(d,L)),function()f.addFloor(d,i)end)
a.bottom(function()a.screen='town'end)end
local bL={{'home',{false,'A house to live in'}},{'rent',{false,'Tenement'}},{'g:shop',{false,'Shop with flats above'}},{'g:rest',{false,'Restaurant on two floors'}},{'g:cafe',{false,'Café or bakery'}},
{'g:office',{false,'Office building'}},{'g:work',{false,'Workshop with an office'}},{'g:hotel',{false,'Hotel'}}}function f.label(R)for N,n in ipairs(bL)do if n[1]==R then return a.lower(G(n[2]))end end return R end
function f.price(d,R)local P=aK.homePrice(p.Cities()[d])or 400;return z(P*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[R]or 1.35))end
function f.raise(d,i)f.at={d,i};a.screen='raise'end
local function cz()local d,i=f.at and f.at[1],f.at and f.at[2]
local e=d and u.own[d]and u.own[d][i]if not e or e.k~='lot'then a.screen='town';return end
a.header(c(false,'What to build'),c(false,'every floor can be rebuilt later'))for b,n in ipairs(bL)do local aF=n[1]:sub(1,2)~='g:'or f.fit(d,a7[n[1]:sub(3)])
a.btn(8,76+(b-1)*60,464,54,G(n[2])..(aF and c(false,' · about ')..a.dollars(a.Works.usual(d,a.Works.plan(d,i,'build',n[1],'me')))or c(false,' · small town')),function()if not aF then a.err=c(false,'The town is too small for it.');return end
local aa,B=u.canBuild(d,i,n[1]);if aa then a.Works.tender(a.Works.plan(d,i,'build',n[1],'me'))else a.err=B end end)end
a.btn(8,562,464,54,c(false,'A plant or a stall: a business here'),function()f.want={d,i};a.open('business',2)end)
a.wrap(c(false,'A plant grows with workshops on the next plots.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
t.reg('block',{reset=function()f.at,f.want=nil,nil end,week_end=function(k,_)if k.alive then f.week(k,_)end end,screens={block=ax,raise=cz}})
end
do
local a=t.V
local T,H,D,z,S=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local c,U=a.L,a.roll
local p,Z,u,V,an,am,cf,aS=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local F=V.dice
local function G(K)return c(K[1],K[2])end
local function A()return a.elapsed or 0 end
local f={}a.Owner=f
local function aw()return{o={},j={},v={},gone={}}end
local h=aw()function f.get()return h end
local co={{false,'greedy: loves figures'},{false,'stubborn: it was his grandfather\'s'},{false,'kind: listens to people'},{false,'timid: afraid of the dark'}}
local ck={{false,'Zachary'},{false,'Simon'},{false,'Ignatius'},{false,'Matthew'},{false,'Gleb'},{false,'Timur'},{false,'Stephen'},{false,'Macarius'}}local ch={{false,'Barbara'},{false,'Lydia'},{false,'Tamara'},{false,'Agatha'},{false,'Pauline'},{false,'Raisa'},{false,'Zinaida'},{false,'Glafira'}}
local function bw(d,b8,L)local j=U(d*97+b8,951+L,960)local bh=j%5<2
local cX=Z.mayor({originId=j}):match('%S+$')or''local ah=G((bh and ch or ck)[j%8+1])..' '..a.Family.surname(cX,bh)return{cid=d,name=ah,trust=am.findTrust(d,ah),role='',fem=bh,age=30+j%41,slot=6+b8%50,tr=j%6+1,tm=T(j/8)%4+1,craftId=9}
end
local function cF(e,i)return e.t=='obj'and e.k..':'..e.u or'h'..i end
local function cM(e)return e.t=='hall'or e.t=='obj'and(e.k>=5 and e.k<=8 or e.k==14)end
local function c0(d,i,e)if e.t=='own'then return(e.o.k=='m'or e.o.k=='clear')and not e.o.w and'm'or nil end
if e.t=='obj'then return Z.private(e.k)and'p'or'm'end
if e.t=='hall'or e.t=='park'then return'm'end
if e.t=='house'or e.t=='bank'or e.t=='club'or e.t=='church'then return'p'end
if e.t=='free'then return U(d*31+i,955,2)==1 and'm'or'p'end
if u.LAND[e.t]then return U(d*31+i,955,3)==1 and'm'or'p'end
end
function f.vacant(d)return D(0,(h.v[d]or 0)-A())end
function f.gone(ah)return D(0,(h.gone[ah]or 0)-A())end
function f.bury(ah)h.gone[ah]=A()+7 end
local bI={bank={false,'the bank manager'},club={false,'runs the club'},church={false,'the dean'},field={false,'owns the allotments'},wood={false,'owns the grove'},ruin={false,'heir to the ruins'},free={false,'owns the plot'},house={false,'owns the house'}}
function f.mayor(d)local r=p.Cities()[d]if not r or r.ghost or a.Politics.mayorCid==d then return nil end
local X=a.Power.epoch(d);local R=d..':mayor';local w=h.o[R]or{}local b=bw(d,4000,X)local ah=Z.mayor(r,true)b.name,b.fem,b.trust,b.craftId,b.slot=ah,false,am.findTrust(d,ah),16,61
b.key,b.s,b.town,b.gone=R,w,true,f.vacant(d)b.role,b.place,b.trait=c(false,'mayor of the town'),c(false,'Town Hall'),a.Power.known(d)==nil and c(false,'takes bribes or not: unknown')or a.Power.known(d)and c(false,'takes bribes')or c(false,'takes no bribes')
return b
end
function f.of(d,i)local e=u.plan(d)[i];local P=e and c0(d,i,e)if not P or p.Cities()[d].ghost then return nil end
local b
if P=='m'then
b=f.mayor(d);if not b then return nil end
local R=d..':t'..i;b.deal=h.o[R]or{};b.dealKey=R
else
local R=d..':'..cF(e,i);local w=h.o[R]or{}
b=bw(d,e.t=='obj'and e.k*40+e.u or 2000+i,w.g or 0)b.key,b.s,b.deal,b.dealKey,b.gone=R,w,w,R,D(0,(w.v or 0)-A())b.role=bI[e.t]and G(bI[e.t])or c(false,'owner: ')..a.lower(Z.placeName(e.k))b.place,b.trait=c(false,'At home'),G(co[b.tm]);if e.t~='obj'then b.craftId=U(d+i,952,8)end
end
b.i,b.o,b.never=i,e,cM(e)return b
end
local function aO(b)h.o[b.key]=b.s;if b.dealKey then h.o[b.dealKey]=b.deal end;return b.s end
local cq=a.Market.homes
function f.notice(d)local af,aJ,M={},{},u.plan(d)for o,j in ipairs(cq(d))do
local w=U(d*7+j.tp,953+T(A()/28),M.n)for s=0,M.n-1 do local i=(w+s*5-1)%M.n+1;if not aJ[i]and M[i].t=='house'and not(u.own[d]or{})[i]then aJ[i]=j;j.at=i;break end end
end
for i=1,M.n do local e=M[i];if e.t=='obj'and Z.private(e.k)and U(d*19+i,954+T(A()/56),5)==1 then aJ[i]=true;af[#af+1]=i end end
return aJ,af
end
function a.Market.homes(d)local af={}for N,j in pairs(f.notice(d))do if j~=true then af[#af+1]=j end end
table.sort(af,function(g,E)return g.price<E.price or g.price==E.price and g.tp<E.tp end)return af
end
function f.ad(b)return b.o and not b.never and(b.o.t=='free'or b.o.t=='own'and b.o.o.k=='clear'or f.notice(b.cid)[b.i]~=nil)or false end
function f.sells(b)return b.o~=nil and b.gone==0 and(b.deal.a~=nil or f.ad(b))end
function f.worth(b)local e,d,i=b.o,b.cid,b.i
local j=f.notice(d)[i]if type(j)=='table'then return j.price end
if e.t=='obj'then return a.Power.buyPrice(d,i)end
local l=u.landPrice(d,i)
if l then return D(10,z(l*(e.t=='house'and 1.6 or 1)))end
local bp=(a.Items.homePrice(p.Cities()[d])or 400)*(i<=36 and 1.25 or 1)return D(10,z(bp*(e.t=='bank'and 3 or e.t=='club'and 1.6 or e.t=='church'and 1.4 or e.t=='own'and(e.o.k=='clear'and 0.045 or 0.7)or 0.3)))
end
function f.price(b)return b.deal.a or f.worth(b)end
function f.least(b)local o=f.ad(b)and 1 or b.town and 1.5 or({1.35,1.8,1.1,1.15})[b.tm]o=o*(1-(a.Odds.s(5)-5)*0.03)*(1-S(a.Odds.fame(b.cid),-60,60)/600)*(1-am.findTrust(b.cid,b.name)/450)*(1-(b.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return D(3,z(f.worth(b)*o*(({0.55,0.3})[b.deal.f or 0]or 1)))end
local function cp(b,l)aO(b);b.deal.a=l;b.s.no=nil end
local function a2(b,bg)if b.key then aO(b).no=A()+bg end end
local function aR(b)if(b.gone or 0)>0 then a.err=c(false,'Nobody is here yet. A new person comes in days: ')..b.gone..'.';return true end
if(b.s.no or 0)>A()then a.err=c(false,'The door is closed. Try again in days: ')..b.s.no-A()..'.';return true end
if b.never then f.line=b.o.t=='hall'and c(false,'"The Town Hall? And where shall I sit? At the station? That is not for sale either."')or c(false,'"That is not the town and not me. It is the state, and the state never sells, it only loses."');return true end
end
function f.bid(b,l)if aR(b)then return false end
if a.person.cash<l then a.err=c(false,'You do not have that much.');return false end
if not an.spend(20)then return false end
return t.tx(function()local a0=f.least(b);local O=l/a0
if O>=1 then
cp(b,l);a.Odds.xp(8);f.line=O>=1.6 and c(false,'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
or b.town and c(false,'"The council will not mind. I am the council." Will sell for ')..a.dollars(l)..'.'or c(false,'A long silence, a sigh. "All right. I will sell for ')..a.dollars(l)..c(false,'."')
return true
end
b.deal.t=(b.deal.t or 0)+1;aO(b)local a_=(a.Odds.s(5)>=7 and 4 or 3)-b.deal.t
if O<0.4 then a_=a_-1;b.deal.t=b.deal.t+1 end
f.line=O<0.4 and c(false,'Loud laughter. "For that I will sell you the door handle. One."')or O<0.75 and c(false,'"Too little. Are you bargaining or saying hello?"')or c(false,'The hand reached for the pen and stopped. "Almost. A little more."')
if a_<=0 then b.deal.t=0;a2(b,10);f.line=f.line..c(false,' The talk is over for ten days.')else f.line=f.line..c(false,' You may name another sum, times: ')..a_..'.'end
return true
end)end
function f.coaxOdds(b)return a.Odds.talk(b.cid,({35,18,55,45})[b.tm]-(b.town and 5 or 0),am.findTrust(b.cid,b.name))end
function f.coax(b)if aR(b)then return false end
if b.deal.day==A()then a.err=c(false,'You have already tried today. Tomorrow.');return false end
if(b.deal.m or 0)>=45 then a.err=c(false,'There is nothing more to give. Name a sum.');return false end
if not an.spend(60)then return false end
return t.tx(function()b.deal.day=A();aO(b)if a.Odds.hit(f.coaxOdds(b))then b.deal.m=H(45,(b.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);f.line=b.town and c(false,'"The town does need an owner who sweeps the yard." The price will be looked at more kindly.')or c(false,'"You know, it is hard for me here alone." Now a smaller sum will do.')
else f.line=({c(false,'"You speak well. I can hear the price going up."'),c(false,'"My grandfather died here, my father was born here and I am having dinner. No."'),c(false,'"Forgive me. I am used to these walls more than to people."'),c(false,'"I must ask my mother." Mother said no.')})[b.tm];if F(4)==1 then a2(b,5)end end
return true
end)end
local function bf(b,ah,cC,bg,I)a.Politics.addFame(b.cid,-3)if a.Odds.hit((a.Odds.caught(b.cid,I)))then cf.openCase(b.cid,ah,cC,bg,4);return true end
end
local function bZ(b,l)local w=a.Street.get();local ad=p.Cities()[b.cid].country;w.heat[ad]=S((w.heat[ad]or 0)+l,0,100)end
function f.pressOdds(b,ao)return a.Odds.scare(b.cid,22+(ao==2 and 25 or 0)+({0,-18,5,30})[b.tm]-(b.town and 12 or 0))end
function f.press(b,ao)local ai=a.Street.get()if aR(b)then return false end
if ao==2 and#ai.gang==0 then a.err=c(false,'Nobody to send: you have no gang.');return false end
if(b.deal.f or 0)>=ao then a.err=c(false,'You are already feared here. Name a sum.');return false end
if not an.spend(60)then return false end
return t.tx(function()bZ(b,ao*6+(b.town and 10 or 0));am.bond(b,-40)
if a.Odds.hit((f.pressOdds(b,ao)))then b.deal.a=nil;b.deal.f=ao;aO(b);a.Odds.xp(5);ai.rep=H(100,ai.rep+1);a.Politics.addFame(b.cid,-2)f.line=ao==2 and c(false,'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."')or c(false,'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
else a2(b,30);local aX=bf(b,c(false,'Threats and extortion'),60,12+ao*6,26+(b.town and 15 or 0))f.line=a.Odds.fame(b.cid)>=25 and c(false,'"You? The whole street knows you, you take cats down from roofs. Go home."')or b.tm==2 and c(false,'A gun was taken from the wall and you were asked to say it louder.')or c(false,'"Out." The door closed, and behind it a telephone clicked.')
if aX then f.line=f.line..c(false,' There will be a trial.')end end
return true
end)end
function f.kill(b,Y)local ai,k=a.Street.get(),a.person
if(b.gone or 0)>0 then return aR(b)and false end
if k.energy<30 then a.err=c(false,'No strength for such a job.');return false end
if not an.spend(180)then return false end
return t.tx(function()k.energy=k.energy-26;bZ(b,b.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(b.town and 68 or 80)))then k.health=D(4,k.health-30);f.line=c(false,'The house was awake. You left through the window, and not an open one.');a2(b,60);bf(b,c(false,'Attempted murder'),120,50,45);return true end
ai.kills=ai.kills+1;ai.rep=H(100,ai.rep+8);ai.ghost=A()+8+F(20)k.stress=S(k.stress+35,0,100);k.mood=S((k.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[b.name]=true end;f.bury(b.name)for o=#aS.contacts,1,-1 do if aS.contacts[o].name==b.name and aS.contacts[o].cid==b.cid then table.remove(aS.contacts,o)end end
local aX=bf(b,c(false,'Murder'),200,100,b.town and 42 or 30)a.Politics.addFame(b.cid,aX and-35 or-8)if Y=='j'then local s=h.j[b.cid]or{};h.j[b.cid]={g=(s.g or 0)+1,r=-30,v=A()+7}elseif b.town then a.Power.unseat(b.cid);h.v[b.cid]=A()+7;for o in pairs(h.o)do if o:find('^'..b.cid..':t')or o==b.key then h.o[o]=nil end end
else h.o[b.key]={g=(b.s.g or 0)+1,v=A()+7}end
if a.Past then a.Past.add(b.name..c(false,': a death you know more about than anybody.'),true)end
a.log(c(false,'The paper'),c(false,'A death in the town: ')..b.name..'.')
f.line=(Y=='j'and c(false,'The paper came out with an empty column. Another journalist comes in a week, and he has read it.')or b.town and c(false,'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.')or c(false,'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.'))..(aX and c(false,' You were seen. There will be a trial.')or'')
return true
end)end
function f.buy(b,a4)local k,l,d=a.person,f.price(b),b.cid
if k.cash<l then a.err=c(false,'You are short of ')..a.dollars(l-k.cash)..'.';return false end
return t.tx(function()local aa
if a4 then aa=a.Biz.acquireExisting(d,b.o.k,b.o.u,l)else k.cash=k.cash-l;aa=a.Power.take(d,b.i,l)end
if not aa then return false end
if b.town then local N,c_=a.Politics.ensureCityGov(d);a.Politics.treasury[d]=(c_ or 0)+l;if b.o.t~='free'and b.o.t~='own'and not u.LAND[b.o.t]then a.Politics.addFame(d,-6)end end
h.o[b.dealKey]=nil;a.Town.touch();u.settle(d)
a.log(c(false,'Purchase'),b.name..c(false,': sold to you for ')..a.dollars(l)..'.');a.screen='town';return true
end)end
function f.go(d,i)f.at,f.line,f.sum={d,i},nil,nil;a.screen='owner'end
local cj={{false,'"Another buyer? Sit down. We shall count aloud."'},{false,'"If it is about selling, goodbye. If it is about tea, good day."'},{false,'"Come in. Mind the cat."'},{false,'"Who sent you? Nobody? That is even worse."'}}
local function bQ(C)for o,E in ipairs(C)do if E then a.btn(8+(o-1)%2*236,420+T((o-1)/2)*62,228,56,E[1],E[2])end end end
local function bn(b,cW,cZ)a.header(b.name,cW)a.card(8,72,116,132);a.Face.who(11,79,1.1,b,b.s and b.s.f and 2 or nil)a.bold(136,80,b.age..c(false,' years old'),330,19);a.text(136,108,b.trait,330,17)
a.text(136,134,c(false,'Trust ')..(b.r or am.findTrust(b.cid,b.name))..c(false,' of 100'),330,17)a.wrap(f.line or cZ,220,444,26,5)end
local function b1(b,Y)return function()a.confirm(c(false,'Go for a killing?'),b.name..c(false,'. The police will search, and at night there will be dreams.'),function()f.kill(b,Y)end,c(false,'Go'))end end
local function aZ(b)local g,E=a.Odds.guess(f.worth(b),b.cid*41+b.i)return g and c(false,'You would say it is worth ')..a.dollars(g)..c(false,' to ')..a.dollars(E)..'.'or c(false,'You do not know the real price: too few books read.')
end
local function bU()local b=f.at and f.of(f.at[1],f.at[2])if not b or p.S(a.hero)~=b.cid then a.screen=p.S(a.hero)and'town'or'map';return end
return b
end
local function ax()local b=bU();if not b then return end
local Y=u.nameOf(b.cid,b.i)if b.gone>0 then
a.header(Y,b.role)a.wrap(f.line or(b.town and c(false,'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ')or c(false,'The shutters are closed and a wreath hangs on the door. The heir comes in days: '))..b.gone..'.',90,444,28)
a.btn(8,560,464,68,c(false,'Back to the plan'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bn(b,b.role..' · '..Y,b.town and c(false,'"A plot? One may ask the town for anything. Politely, in writing or with an envelope."')or G(cj[b.tm]))
local bP,ap=f.ad(b),b.deal.a
a.bold(16,340,ap and c(false,'Agreed: will sell to you for ')..a.dollars(ap)or bP and c(false,'Advertised for sale: ')..a.dollars(f.price(b))or b.deal.f and c(false,'Frightened, waits for your price')or(b.deal.m or 0)>0 and c(false,'Ready to hear a price')or c(false,'No notice was put up, but you may ask'),448,19)
a.text(16,394,a.Odds.fameWord(b.cid)..c(false,': persuading ')..f.coaxOdds(b)..c(false,' of 100, a threat ')..f.pressOdds(b,1),448,16)local a4=b.o.t=='obj'and(b.o.k==13 or b.o.k==19)and b.o.open
local C={}local function ac(g,E,bk)C[#C+1]={c(g,E),bk}end
if ap or bP then
if a4 then ac('Купить и вести дело','Buy and run it',function()f.buy(b,a4)end);ac('Купить только стены','Buy the walls only',function()f.buy(b)end)else ac('Купить за эту цену','Buy at this price',function()f.buy(b)end)end
end
if not ap then ac('Назвать свою цену','Name your price',function()f.sum,f.line=f.sum or D(5,T(H(a.person.cash,(a.Odds.guess(f.worth(b),b.cid*41+b.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not ap then ac('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()f.coax(b)end)end
ac('Просто поговорить','Just talk',function()am.openTalk(b)end)if b.town and not ap then ac('Дать взятку мэру','Bribe the mayor',function()if not aR(b)then a.Power.go({k='plot',i=b.i})end end)end
if not ap and#C<7 then ac('Угрожать, чтобы продал','Threaten: sell it to me',function()f.press(b,1)end)end
if not ap and#C<7 then ac('Прислать банду','Send the gang',function()f.press(b,2)end)end
a.wrap(aZ(b),362,444,17,1)C[#C+1]={c(false,'Kill...'),b1(b)}
bQ(C)a.bottom(function()a.screen='town'end)end
local function cv()local b=bU();if not b then return end
if b.gone>0 or b.deal.a then a.screen='owner';return end
local k=a.person
bn(b,c(false,'Buying: ')..u.nameOf(b.cid,b.i),c(false,'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
a.wrap(aZ(b),332,444,22,2)f.sum=S(f.sum or 50,1,D(1,k.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(f.sum),448,30,true)local o=k.cash>=15000 and 100 or k.cash>=1500 and 10 or 1
for s=0,2 do local l=o*10^s//1
l=T(l)a.btn(8+s*156,452,152,56,'+'..l,function()f.sum=f.sum+l end)
a.btn(8+s*156,512,152,56,'-'..l,function()f.sum=D(1,f.sum-l)end)end
a.text(16,574,c(false,'You have ')..a.dollars(k.cash),448,17,true)a.btn(8,600,464,68,c(false,'Offer ')..a.dollars(f.sum)..c(false,' for this place'),function()if f.bid(b,f.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function cu()local d=p.S(a.hero);local r=d and p.Cities()[d]if not r or r.ghost then a.screen='map';return end
a.header(c(false,'Notices'),p.title(r)..c(false,' · the plan shows the same'))
local C,M={},u.plan(d)local aJ,cr=f.notice(d)for i,j in pairs(aJ)do if j~=true then C[#C+1]={i,G(j.h[1]),a.dollars(j.price)}end end
for N,i in ipairs(cr)do local b=f.of(d,i);C[#C+1]={i,u.nameOf(d,i),b and a.dollars(f.price(b))or''}end
for i=1,M.n do if M[i].t=='free'then local b=f.of(d,i);C[#C+1]={i,c(false,'A plot to build on'),a.dollars(b and f.price(b)or u.landPrice(d,i)or 0)}end end
table.sort(C,function(g,E)return g[1]<E[1]end)if#C==0 then a.wrap(c(false,'Nobody sells today. Talk to the owners on the town plan.'),90,444,26)end
local g,E=a.pager(628,#C,9)for o=g,E do local X=C[o];local q=76+(o-g)*60
a.card(8,q,464,55,function()u.show(d,X[1])end);a.bold(20,q+7,X[2],330,18);a.text(20,q+31,c(false,'district ')..a.Ward.name(d,a.Ward.of(X[1])),300,15);a.bold(356,q+16,X[3],106,19)end
a.bottom(a.back)end
function f.reporter(d)local r=p.Cities()[d]if not r or r.ghost or r.class<2 then return nil end
local s=h.j[d]or{g=0,r=0}if(s.v or 0)>A()then return nil end
local b=bw(d,3000,s.g or 0);b.s,b.j,b.craftId,b.slot={},s,15,60
b.r=S(50+T(s.r/2),0,100);b.honest=b.tm==2 or b.tm==3
b.role,b.place,b.trait=c(false,'journalist'),c(false,'The editors'),b.honest and c(false,'writes what is seen')or c(false,'writes what is ordered')return b
end
local cm={{false,'"{n}: the one who returned the umbrella"'},{false,'"The town rests on people like {n}"'},{false,'"{n} feeds the pigeons and, it seems, all of us"'},{false,'"{n} on bread, conscience and the weather"'}}
local ce={{false,'"Where is the money from, {n}?"'},{false,'"{n} and the shadow on the fence"'},{false,'"Seven questions {n} will not answer"'},{false,'"{n} did not greet the monument yesterday"'}}
local function aM(d,s,ar)local k=a.person
local w=G((ar and cm or ce)[F(4)]):gsub('{n}',k.name)a.Politics.addFame(d,ar and 4 or-4)if not ar then
if a.Politics.mayorCid==d then a.Politics.changeApproval(d,-3)end
if a.Street.get().rep>=20 then local j=a.Street.get().heat;local ad=p.Cities()[d].country;j[ad]=H(100,(j[ad]or 0)+8)end
end
for N,j in ipairs(a.Serv.list())do if j.c==d then j.r=S(j.r+(ar and 4 or-4),5,100)end end
a.log(c(false,'The paper'),w..(ar and c(false,'. Fame +4.')or c(false,'. Fame -4.')))h.last={d=A(),s=w}return w
end
local function cy()
local d,k=p.S(a.hero),a.person;local b=d and f.reporter(d)if not b then a.screen=d and'place'or'map';return end
local s=b.j
local function cS()h.j[d]=s end
bn(b,c(false,'journalist of the town paper'),s.r>=25 and c(false,'"Ah, the hero of my column! The tea is hot, so is the news."')or s.r<=-25 and c(false,'"You? Here by yourself? Wait, let me take my notebook."')or c(false,'"Sit down on that pile of papers. No, on yesterday\'s."'))
a.text(16,364,(s.hush or 0)>A()and c(false,'Silent: writes nothing about you.')or(s.paid or 0)>A()and c(false,'Bought: writes good things.')or s.r>=25 and c(false,'Writes of you warmly.')or s.r<=-25 and c(false,'Digs for dirt on you.')or c(false,'Is watching you.'),448,18)
a.text(16,390,c(false,'A word in the paper changes fame, income and police attention.'),448,15)local function aV(cJ,bk)return function()if s.day==A()then a.err=c(false,'Enough talk for today.');return end;if an.spend(cJ)then t.tx(function()s.day=A();bk();cS();return true end)end end end
local bv=25+p.Cities()[d].class*20
bQ({{c(false,'Have tea · 1 h'),aV(60,function()local l=5+F(5);s.r=H(100,s.r+l);f.line=c(false,'You talked of commas and parted almost friends.')end)},
{c(false,'Talk'),function()am.openTalk(b)end},{c(false,'Give an interview'),function()if A()-(s.int or-99)<30 then a.err=c(false,'One interview a month.');return end;aV(90,function()s.int=A();f.line=c(false,'Tomorrow in print: ')..aM(d,s,s.r>-25)end)()end},
{c(false,'Bribe · ')..a.dollars(bv),function()if k.cash<bv then a.err=c(false,'Not enough money.');return end;aV(60,function()if b.honest then s.r=D(-100,s.r-35);f.line=c(false,'The envelope was photographed and returned. ')..aM(d,s,false)else k.cash=k.cash-bv;s.paid=A()+120;s.r=D(s.r,20);f.line=c(false,'The envelope went into the drawer with manuscripts. The drawer closed by itself.')end end)()end},
{c(false,'Frighten'),aV(60,function()if a.Odds.hit((a.Odds.scare(d,20+(b.tm==4 and 30 or 0))))then s.hush=A()+180;s.r=H(s.r,-20);f.line=c(false,'For half a year the column will be about the weather.')else s.r=D(-100,s.r-40);f.line=c(false,'The threat was printed. With your name misspelt, on purpose. ')..aM(d,s,false)end end)},
{c(false,'Remove...'),function()h.j[d]=s;b1(b,'j')()end}})a.bottom(a.back)end
local function bF(k)for o,w in pairs(h.o)do if not w.g and not w.a and not w.f and not w.m and(w.no or 0)<A()then h.o[o]=nil end end
for o,n in pairs(h.gone)do if n<A()-1 then h.gone[o]=nil end end
for o,n in pairs(h.v)do if n<=A()then h.v[o]=nil;if o==p.S(a.hero)then a.log(c(false,'Town Hall'),c(false,'The Town Hall has a new mayor: ')..Z.mayor(p.Cities()[o])..'.')end end end
local d=p.S(a.hero);local b=d and k.alive and f.reporter(d)
if not b then return end
local s=b.j
if am.findTrust(d,b.name)>=55 and s.r<25 then s.r=25;h.j[d]=s end
if a.Street.get().rep>=25 and F(3)==1 then s.r=D(-100,s.r-3);h.j[d]=s end
if s.r~=0 and(s.hush or 0)<A()and F(6)==1 then
if(s.paid or 0)>A()or s.r>=25 then aM(d,s,true)elseif s.r<=-25 then aM(d,s,false)end end
end
function f.news()if h.last and A()-h.last.d<7 then return c(false,'The paper: ')..h.last.s end end
t.reg('owner',{reset=function()h=aw();f.at,f.sum,f.line=nil,nil,nil end,week_end=bF,extra=function()return h end,setExtra=function(v)h=aw();for o,K in pairs(v or{})do h[o]=K end end,
deal_cards=function(ak)local d=p.S(a.hero);local r=d and p.Cities()[d];if not r or r.ghost then return end
ak[#ak+1]={c(false,'Notices: houses, firms, land'),a.go('ads')}local b=f.reporter(d);if b then ak[#ak+1]={c(false,'Journalist: ')..b.name,function()f.line=nil;a.screen='press_man'end}end
end,screens={owner=ax,bid=cv,ads=cu,press_man=cy},})
end
do
local a=t.V
local T,H,D,z,S=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local c,U=a.L,a.roll
local p,Z,aK,u,aA=a.World,a.Civic,a.Items,a.Town,a.Biz
local function G(K)return c(K[1],K[2])end
local aL=36
local y={pick=nil}a.Ward=y
local bK={{false,'the centre'},{false,'a suburb'},{false,'over the river'},{false,'the outskirts'}}local cn={{false,'Riverside'},{false,'The Limes'},{false,'The Hill'},{false,'Gardens'},{false,'Belleview'},{false,'The Oaks'}}
local cl={{false,'Old Row'},{false,'Backwater'},{false,'Far End'},{false,'Brickyard'},{false,'The Sands'},{false,'Gullies'}}local cg={{false,'Cherry Row'},{false,'Newgate'},{false,'The Mills'},{false,'Northside'},{false,'Southside'},{false,'Coachway'}}
function y.count(d)return u.districts(p.Cities()[d])end
local function by(d,n)local l=y.count(d)if l<2 then return 0 end
local O=U(d*37,981,100)<=45 and 1 or 1+U(d*41,982,l-1)local w=U(d*43,983,l-1)local k=(O+w-1)%l+1
return n==O and 1 or n==k and-1 or 0
end
function y.name(d,n)local l=y.count(d)if l<2 then return c(false,'Village')end
if n==1 then return c(false,'Centre')end
local O=by(d,n)local cP=O>0 and cn or O<0 and cl or cg
return G(cP[(U(d*47,984,6)+n)%6+1])end
function y.kind(n)return G(bK[n]or bK[4])end
function y.of(i)return T((i-1)/aL)+1 end
function y.base(d,n)local r=p.Cities()[d]local cQ=r.d and r.d.poor and r.d.poor/D(1,r.d.pop or 1)or 0.3
local K=4.2+(r.class or 1)*0.6-cQ*3+by(d,n)*3+U(d*53+n,985,3)-2
return S(z(K),1,10)end
function y.shift(d,n)return by(d,n)*3 end
local br={}function y.info(d,n)local M=u.plan(d)local B=br[d..':'..n]if B and B.plan==M then return B end
B={plan=M,houses=0,works=0,land=0,police=false,smoke=0,green=0}br[d..':'..n]=B
local J,l,a3=0,0,0
for i=(n-1)*aL+1,H(M.n,n*aL)do
local e=M[i]local b=e.t=='own'and e.o
local o=e.t=='obj'and e.open and e.k or b and b.k=='m'and not b.w and(tonumber(b.s)or b.s)or e.t
if e.t=='house'then B.houses=B.houses+1;J=J+(e.c or 5);l=l+1
elseif e.t=='obj'then B.works=B.works+1;J=J+(e.open and u.grade(d,e.k,e.u)or 2);l=l+1
elseif e.t=='ruin'then a3=a3+1;B.land=B.land+1;J=J+1.5;l=l+0.5
elseif e.t=='free'or e.t=='wood'or e.t=='field'or b and(b.k=='lot'and(not b.b or b.b~='house'and b.b~='bld')or b.k=='clear')then B.land=B.land+1
else B.works=B.works+1 end
if o==4 then B.police=true elseif o==13 or o==15 or o==18 then B.smoke=B.smoke+1 elseif o=='park'or o=='sq'or o==12 or o==9 then B.green=B.green+1 end
if b and b.k=='shop'then B.smoke=B.smoke+1 end
end
B.cond=S(z(J/D(1,l)),1,10)B.wealth=S(y.base(d,n)+H(1,B.green)-(B.smoke>=3 and 1 or 0)-(a3>=12 and 2 or a3>=8 and 1 or 0),1,10)local r=p.Cities()[d]B.safe=S(z((r.d and r.d.safe or 5)+(B.wealth-5)*0.5+(B.police and 1 or 0)),1,10)
return B
end
function y.word(P)return P>=9 and c(false,'very rich')or P>=7 and c(false,'rich')or P>=5 and c(false,'of modest means')or P>=3 and c(false,'poor')or c(false,'destitute')end
function y.land(d,i)local n=y.of(i);return(0.7+0.06*y.base(d,n))*(n==1 and y.count(d)>1 and 1.1 or 1)end
function y.trade(m)return 0.8+0.04*y.info(m.cid,y.firm(m)).wealth end
local function bj(m)for i,e in pairs(u.own[m.cid]or{})do if e.f==m.id and e.k=='firm'then return i end end
end
function y.firm(m)if not m.id then return m.d or 1 end
local i=bj(m)if not i then u.settle(m.cid);i=bj(m)end
return S(i and y.of(i)or 1,1,y.count(m.cid))end
function y.raid(m,n)local d=m.cid
local r=p.Cities()[d]local B=y.info(d,n or y.firm(m))local ai=a.Street and a.Street.get()or{cop={},turf={}}local ae=a.Power
return a.Odds.calc(8,{{(B.wealth-5)*3,B.wealth>5 and{false,'a rich district'}or{false,'a poor district'}},
{((r.d and r.d.safe or 5)-5)*2,{false,'order in the town'}},{(ae.law(d)-5)*0.8,ae.law(d)>5 and{false,'a strict country'}or{false,'weak laws'}},{B.police and 6 or 0,{false,'a station nearby'}},{a.Street and a.Street.heat(d)/6 or 0,{false,'you are wanted'}},
{ae.paid(d)and-12 or 0,{false,'the police chief is bought'}},{ae.roofed(d)and-9 or 0,{false,'the mayor covers you'}},{-(ai.turf[d]or 0)/12,{false,'the streets are yours'}},{((m.level or 1)-1)*2,{false,'a large scale'}},
{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
function y.open(d,aY,n)local aa,m
if aY==6 and a.Under then aa,m=a.Under.openBookie(d,false,60)else aa,m=aA.openNew(d,aY,60)end
if not aa then return false,m end
a.Power.settle(aA.firms[#aA.firms],{d=n})return true
end
function y.moveCost(m)return D(20,z(aA.FORMATS[m.fmt][4]*0.25))end
function y.move(m,n)local k,l=a.person,y.moveCost(m)if k.cash<l then return false,c(false,'You are short of ')..a.dollars(l-k.cash)..'.'end
local au=bj(m)return t.tx(function()
if au then u.own[m.cid][au]=nil;u.touch()end
if not a.Power.settle(m,{d=n})then if au then u.own[m.cid][au]={k='firm',f=m.id};u.touch()end;a.err=c(false,'No room there.');return false end
k.cash=k.cash-l
a.log(c(false,'Business'),m.name..c(false,': moved by night, ')..y.name(m.cid,n)..'.')
return true
end)end
local function cD()for l,m in ipairs(aA.firms)do if y.pick and m.id==y.pick.id then return m,l end end end
local function cA()local b=y.pick
local m=b and b.id and cD()local bo=p.S(a.hero)local d=m and m.cid or bo
local r=d and p.Cities()[d]
if not b or b.id and not m or not r or r.ghost then a.screen='business';return end
local aE=aA.FORMATS[m and m.fmt or b.fmt]local bb=m and y.firm(m)a.header(m and c(false,'The risk of a raid')or c(false,'In which district?'),(m and m.name or c(aE[2],aE[3])..' · '..a.dollars(aE[4]+60))..' · '..p.title(r))
local l,q=y.count(d),76
for n=1,l do
local B=y.info(d,n)local aH,ca=y.raid(m or{cid=d,level=1},n)a.card(8,q,464,88,function()if not m then
a.confirm(c(false,'Open an illegal business?'),c(aE[2],aE[3])..', '..y.name(d,n)..'. '..c(false,'Weekly raid risk ')..aH..c(false,'%. Price ')..a.dollars(aE[4]+60)..'.',function()
local aa,X=y.open(d,b.fmt,n)if aa then a.open('business',1)else a.err=X end
end,c(false,'Open'))elseif n==bb then a.err=c(false,'The business is already here.')elseif bo~=d then a.err=c(false,'You must be in the town to move it.')
else a.confirm(c(false,'Move the business?'),y.name(d,n)..c(false,', raid risk ')..aH..c(false,'% a week. A cart, a night and silence: ')..a.dollars(y.moveCost(m))..'.',function()local aa,X=y.move(m,n);if not aa then a.err=a.err or X end end,c(false,'Move'))end
end)if n==bb then a.ink(8,q+6,6,76)end
a.bold(22,q+7,y.name(d,n)..(l>1 and n>1 and' · '..y.kind(n)or'')..(n==bb and c(false,' · here')or''),330,20)a.bold(360,q+5,aH..'%',102,26,true)a.text(22,q+35,c(false,'Wealth ')..B.wealth..c(false,' · houses ')..B.cond..c(false,' · order ')..B.safe,440,17)
a.text(22,q+60,#ca>0 and a.Odds.why(ca,3)or'',440,16)q=q+94
end
q=q+6
local ae=a.Power
local cI=a.Politics.mayorCid==d
if bo==d then
a.btn(8,q,464,54,c(false,'Police chief: ')..(ae.paid(d)and c(false,'on your side')or ae.knownChief(d)==false and c(false,'honest')or c(false,'have a talk')),function()ae.go({k='chief',back='shady'})end)
if not cI then a.btn(8,q+60,464,54,c(false,'Mayor: ')..(ae.roofed(d)and c(false,'covers you, days left ')..ae.roofed(d)or ae.known(d)==false and c(false,'honest')or c(false,'have a talk')),function()ae.go({k='roof',back='shady'})end)end
q=q+124
end
if q<620 then a.wrap(c(false,'In a rich district people pay more, and complain more. In a poor one nobody has seen anything.'),q,444,22,3)end
a.bottom(function()if m then a.open('business',1)else a.open('business',3)end end)
end
function y.choose(aY)y.pick={fmt=aY};a.screen='shady'end
function y.risk(m)y.pick={id=m.id};a.screen='shady'end
local function cN(e)if e.t=='own'then return e.o.k=='m'and 3 or(e.o.k=='lot'or e.o.k=='clear')and 99 or 1 end
if e.t=='obj'then return Z.private(e.k)and 4 or 2 end
if e.t=='house'then return 5 end
if e.t=='free'or e.t=='wood'or e.t=='field'or e.t=='ruin'then return 99 end
return 2
end
function y.list(d,n)local M,C=u.plan(d),{}for i=(n-1)*aL+1,H(M.n,n*aL)do
local w=cN(M[i])if w<99 then C[#C+1]={i=i,s=w,c=M[i].c or 0,k=M[i].k or 0}end
end
table.sort(C,function(g,E)if g.s~=E.s then return g.s<E.s end;if g.k~=E.k then return g.k<E.k end;if g.c~=E.c then return g.c>E.c end;return g.i<E.i end)return C
end
local function cH(d,i,e,aW)local w
if e.t=='obj'then
if not e.open then w=c(false,'closed')else local L=u.grade(d,e.k,e.u);w=c(false,'condition ')..u.word(L)..', '..L..'/10'end
elseif e.t=='house'then w=c(false,'condition ')..u.word(e.c or 5)..', '..(e.c or 5)..'/10'elseif e.t=='own'then w=e.o.w and c(false,'works, weeks ')..e.o.w or e.o.k=='m'and c(false,'built by the town')or c(false,'yours')
else w=e.t~='hall'and e.t~='park'and e.t~='church'and c(false,'private')or c(false,'of the town')end
if aW[i]then w=w..c(false,' · for sale')end
local b=e.t~='own'and a.Owner.of(d,i)if b and not b.town then w=w..' · '..b.name end
return w
end
local function cB()local d=u.cid or p.S(a.hero)local r=d and p.Cities()[d]if not r then a.screen='map';return end
u.settle(d)local l=y.count(d)a.header(p.title(r)..c(false,': buildings'),c(false,'by district, tap to see it on the plan'))
local b3={}for n=1,l do b3[n]=y.name(d,n)end
a.tabs(b3)local n=a.filter
u.d=n
if r.ghost then a.wrap(c(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
local B=y.info(d,n)a.bold(16,212,c(false,'District: ')..y.word(B.wealth)..(l>1 and', '..y.kind(n)or''),290,19)
a.btn(312,206,160,42,c(false,'Figures ›'),function()a.open('town_sum',1)end)a.bar(246,c(false,'Wealth'),B.wealth);a.bar(272,c(false,'Houses'),B.cond);a.bar(298,c(false,'Order'),B.safe)a.text(16,327,c(false,'Dwellings ')..B.houses..c(false,' · other buildings ')..B.works..c(false,' · empty plots ')..B.land,448,16)
local C=y.list(d,n)local M,aW=u.plan(d),{}if d==p.S(a.hero)then aW=a.Owner.notice(d)end
local g,E=a.pager(718,#C,6)for o=g,E do
local i=C[o].i
local q=352+(o-g)*60
a.card(8,q,464,55,function()u.show(d,i);u.back=nil end)a.bold(18,q+6,u.nameOf(d,i),420,19)
a.text(18,q+31,cH(d,i,M[i],aW),420,16)a.bold(446,q+12,'›',22,26)end
a.bottom(a.go('town'))end
function y.show(d,n)u.cid=d;a.open('wards',n or 1)end
t.reg('ward',{reset=function()y.pick,br=nil,{}end,screens={wards=cB,shady=cA}})
end
do
local a=t.V
local T,H,D,z,S=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local c,U=a.L,a.roll
local p,a6,V,an=a.World,a.Hero,a.Scene,a.Week
local F=V.dice
local function G(K)return c(K[1],K[2])end
local function A()return a.elapsed or 0 end
local W={{{false,'A café'},160,26,1,0,{{false,'Pies and tea'},{false,'Workers\' lunches'},{false,'Coffee and cakes'},{false,'A fish day'}},9},{{false,'A barber\'s shop'},90,15,1,0,{{false,'Short cuts'},{false,'Curls'},{false,'A shave and the news'},{false,'As in the magazine'}},2},
{{false,'A hotel'},700,92,2,0,{{false,'Cheap and clean'},{false,'Family rooms'},{false,'Rooms with a view'},{false,'For business guests'}},9},{{false,'A cinema'},900,120,2,1908,{{false,'A comedy'},{false,'A tearful drama'},{false,'Spies'},{false,'A fairy tale'}},23},
{{false,'Your own newspaper'},520,70,2,0,{{false,'Town news'},{false,'A serial novel'},{false,'Prices and notices'},{false,'Satire'}},15},{{false,'Haulage'},600,80,1,0,{{false,'Furniture and moving'},{false,'Morning milk'},{false,'Timber and brick'},{false,'Mail and parcels'}},19},
{{false,'A farm'},350,48,1,0,{{false,'Potatoes and onions'},{false,'Milk and cheese'},{false,'Apples and honey'},{false,'Flowers'}},8},{{false,'A restaurant'},1100,142,3,0,{{false,'Sea menu'},{false,'Old cooking'},{false,'Music and dancing'},{false,'Business lunches'}},20},
{{false,'A bakery'},140,23,1,0,{{false,'Black bread'},{false,'Buns'},{false,'Cakes to order'},{false,'Meat pie'}},20},{{false,'A coffee house'},240,37,2,0,{{false,'Strong and fast'},{false,'With milk and a paper'},{false,'Coffee and chess'},{false,'Hot chocolate'}},20},
{{false,'A shop'},320,45,1,0,{{false,'Bread, salt, matches'},{false,'Clothes and shoes'},{false,'Everything for the home'},{false,'Gifts and sweets'}},9},{{false,'A business centre'},1900,225,3,1925,{{false,'Lawyers and notaries'},{false,'Insurance societies'},{false,'Engineers and draughtsmen'},{false,'Small firms, a room each'}},11},
}local h={l={}}local f={}a.Serv=f
f.KIND=W
function f.list()return h.l end
local function aI(j,e)return(U(j.c*13+j.k*7,861+a.year*12+a.current(),4)+e*(j.c%2==0 and 1 or 3))%4 end
local function b4(j)local l=0;for N,v in ipairs(h.l)do if v~=j and v.k==j.k and v.c~=j.c then l=l+1 end end;return l end
function f.cost(j)return z(W[j.k][2]*0.6*j.v)end
function f.week(j,cY)local n,r=W[j.k],p.Cities()[j.c]local aP=H(1.5,0.55+r.class*0.17+((r.d and r.d.care or 5)-5)*0.03)local cK=a.Civic.econState(r).id
if cK=='decline'then aP=aP*0.7 end
if a.Past and a.Past.ruinLevel(j.c)>20 then aP=aP*0.45 end
local cG=({0.6,0.9,1.15,1.4})[aI(j,j.o)+1]*(1-H(5,j.same or 0)*0.07)local cT=j.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local Q=n[3]*0.85*(0.75+j.v*0.25)*aP*cG*cT*(0.4+j.r/100)*(1+H(4,b4(j))*0.12)*(1+a6.craftLevel(a.person,n[7])/400)
if not cY then Q=Q*(80+F(40))/100 end
local af=n[3]*0.7*(0.8+j.v*0.2)+(j.m and 6+n[3]*0.1 or 0)if a.Block.has(j.c)then af=af*0.85 end
return z(Q),z(af)end
function f.open(o,bW)local k,d=a.person,bW or p.S(a.hero);local n=W[o];local r=p.Cities()[d]
if r.class<n[4]then a.err=c(false,'Too few people here. A bigger town is needed.');return false end
for N,j in ipairs(h.l)do if j.c==d and j.k==o then a.err=c(false,'You already have one here.');return false end end
if#h.l>=30 then a.err=c(false,'Thirty houses are an empire already.');return false end
if k.cash<n[2]then a.err=c(false,'You are short of ')..a.dollars(n[2]-k.cash)..'.';return false end
return t.tx(function()k.cash=k.cash-n[2];h.l[#h.l+1]={k=o,c=d,v=1,r=40,o=1,same=0,y=a.year,m=bW and true or nil}
a.log(c(false,'Business'),G(n[1])..', '..p.title(r)..c(false,': the doors are open.'));if a.Past then a.Past.add(G(n[1])..c(false,': your own business in ')..p.title(r)..'.')end
h.i=#h.l;return true
end)end
function f.stand(j)
local k=a.person
if p.S(a.hero)~=j.c then a.err=c(false,'The house is in ')..p.title(p.Cities()[j.c])..'.';return false end
if j.day==A()then a.err=c(false,'You have been here today.');return false end
if k.energy<20 then a.err=c(false,'No strength to smile.');return false end
if not an.spend(120)then return false end
return t.tx(function()j.day=A();k.energy=k.energy-12;j.r=H(100,j.r+3)local E=1;for e=2,4 do if aI(j,e)>aI(j,E)then E=e end end
j.hint={m=a.year*12+a.current(),o=E}a.err=c(false,'You talked to people. This month they all want one thing: ')..a.lower(G(W[j.k][6][E]))..'.'
return true
end)end
local function ct()return h.l[h.who or 1]end
local function cR(l)local j=ct();if j then j.r=S(j.r+l,5,100)end end
V.ext.hrep=function(N,K)cR(K);return c(false,'The good name of the house ')..(K>0 and'+'or'')..K..'.'end
V.add({sv_rat={t={false,'A guest with a tail'},x={false,'A mouse sits in the middle of the room washing its paws. The public pretends it was your idea.'},o={
{{false,'Give it a name and a place'},{hrep=6,mood=8},{false,'Her name is Clara. People come to see her.'}},{{false,'Send for a cat · $3'},{cash=-3,hrep=3},{false,'The cat sat down by the mouse. Now there are two of them.'}}}},
sv_debt={t={false,'On credit'},x={false,'An old teacher has paid "tomorrow" for three months. He writes it all down and has never been wrong.'},o={{{false,'Tear up the bill'},{hrep=8,cash=-6,honor=1},{false,'Next morning his whole old class came to you. The class of thirty years ago.'}},{{false,'Ask him to pay'},{cash=6,hrep=-5},{false,'He paid in coins, in a neat pile, exactly.'}}}},
sv_insp={t={false,'An inspection'},x={false,'The inspector ran a finger along the shelf, looked at the finger, then at you. The finger is clean. The inspector is upset.'},o={
{{false,'Treat the inspector on the house'},{hrep=2,dirt=2},{false,'The word "exemplary" appeared in the report.'}},{{false,'Wait till the end'},{stress=6,hrep=5},{false,'One wrong comma was found on the sign. It was corrected before witnesses.'}}}},
sv_star={t={false,'A celebrity'},x={false,'A famous singer came in, sat in the corner and asked to let nobody in. Forty people stand at the door.'},o={
{{false,'Close the doors'},{hrep=10,mood=6},{false,'She signed the wall. The wall is no longer washed.'}},{{false,'Let them in for a dollar each'},{cash=40,hrep=-10},{false,'She left through the kitchen and sang a song about it.'}}}},
sv_flood={t={false,'The pipe'},x={false,'A pipe burst. Water to the ankles, the guests lifted their feet and carry on.'},o={{{false,'Call a plumber · $12'},{cash=-12,hrep=3},{false,'The plumber fixed it and stayed till closing.'}},{{false,'Fix it yourself'},{energy=-18,skl=1,hrep=-2},{false,'The leak was found. Then a second one.'}}}},
sv_rival={t={false,'A rival'},x={false,'Exactly the same house opened across the street. Even the curtains match. The owner waves to you.'},o={{{false,'Wave back and be better'},{energy=-12,hrep=7},{false,'In a month he came to you as a guest and liked it.'}},{{false,'Cut the price'},{cash=-15,hrep=3},{false,'So did he. The town had a splendid month.'}}}},
sv_wed={t={false,'A wedding'},x={false,'They ask you to host a wedding for a hundred. Tomorrow. The bride has chosen where to cry.'},o={{{false,'Take it on'},{cash=32,energy=-25,hrep=6},{false,'Everybody cried, the cook too. The onions were praised.'}},{{false,'Decline with good wishes'},{hrep=-1,stress=-2},{false,'They hung your card where all could see it.'}}}},
})local bJ={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function bF(k,_)if not k.alive then return end
local J=0
for o=#h.l,1,-1 do local j=h.l[o]local g,E=f.week(j);j.last=g-E;J=J+g-E
j.same=(j.was==j.o)and H(5,(j.same or 0)+0.5)or 0;j.was=j.o
local aF=aI(j,j.o)j.r=S(j.r+({-2,0,1,2})[aF+1],5,(p.S(a.hero)==j.c or j.m)and 100 or D(45,j.r-2))if j.m and j.r<80 and F(3)==1 then local av=1;for e=2,4 do if aI(j,e)>aI(j,av)then av=e end end;if F(3)>1 then j.o=av end end
end
if J>250 then J=J-z((J-250)*0.35)end
h.sum=J
if J>=0 then k.cash=k.cash+J;if _ and J>0 then _.earned=(_.earned or 0)+J end
else
local a0=-J
if k.cash>=a0 then k.cash=k.cash-a0
else k.cash=0;local P=1;for o,j in ipairs(h.l)do if(j.last or 0)<(h.l[P].last or 0)then P=o end end
local j=table.remove(h.l,P);local w=G(W[j.k][1])..', '..p.title(p.Cities()[j.c])..c(false,': nothing to pay with, the house has closed.');a.log(c(false,'Business'),w);if _ then _.stopReason=w end end
end
if a.noEvents or V.q[1]or A()<(h.next or 0)then return end
for o,j in ipairs(h.l)do if j.c==p.S(a.hero)and F(4)==1 then h.who=o;h.next=A()+28;V.push(bJ[F(#bJ)],{c=j.c});return end end
end
local function cw()local k,as=a.person,h.net
a.header(G(W[as][1])..c(false,': the chain'),c(false,'branches all over the country'))
a.btn(8,76,464,50,c(false,'Another kind of house'),function()local l={};for N,v in ipairs(h.l)do l[v.k]=(l[v.k]or 0)+1 end;for s=1,#W do local o=(as+s-1)%#W+1;if(l[o]or 0)>=2 then h.net=o;a.page=1;return end end end)a.text(16,136,c(false,'A manager runs it from the first day.'),448,17)
local C,bp={},p.C(a.hero)for I,r in ipairs(p.Cities())do if not r.ghost and r.country==bp and r.class>=W[as][4]then local bY;for N,v in ipairs(h.l)do if v.c==I and v.k==as then bY=true end end;if not bY then C[#C+1]=I end end end
local g,E=a.pager(628,#C,7)
if#C==0 then a.wrap(c(false,'You are everywhere in this country. Abroad is left.'),180,444,26)end
for b=g,E do local I=C[b];local r=p.Cities()[I];local q=166+(b-g)*64
a.btn(8,q,464,58,p.title(r)..' · '..a.Civic.econState(r).tag..' · '..a.dollars(W[as][2]),function()a.confirm(c(false,'Open a branch?'),G(W[as][1])..', '..p.title(r)..'. '..a.dollars(W[as][2])..'.',function()f.open(as,I);h.i=nil end,c(false,'Open'))end)end
a.bottom(function()h.far=nil end)end
local function ax()if h.far and h.net then return cw()end
local k,d=a.person,p.S(a.hero);local r=d and p.Cities()[d]if r and r.ghost then d=nil end
a.header(c(false,'Houses for people'),c(false,'restaurants, shops, cinemas, offices'))
a.bold(16,84,c(false,'A week gives: ')..a.dollars(h.sum or 0),448,20)a.text(16,114,c(false,'Every month the town wants something else. Ask.'),448,18)a.tabs({c(false,'Mine'),c(false,'Open')})
local j=h.i and h.l[h.i]if a.filter==1 and j then
local n=W[j.k];local g,E=f.week(j,true)a.bold(16,210,G(n[1])..', '..p.title(p.Cities()[j.c]),448,21)a.bar(240,c(false,'Good name'),j.r,100)a.text(16,268,c(false,'Expected this week ')..a.dollars(g)..c(false,', costs ')..a.dollars(E)..(j.last and c(false,', last ')..a.dollars(j.last)or''),448,17)
a.bold(16,298,c(false,'What to offer people:'),448,18)for e=1,4 do local aZ=j.hint and j.hint.m==a.year*12+a.current()and j.hint.o==e
a.btn(8,324+(e-1)*52,464,47,(j.o==e and'● 'or'○ ')..G(n[6][e])..(aZ and c(false,' · wanted now')or''),function()t.tx(function()j.o=e;return true end)end)end
a.btn(8,536,464,50,c(false,'Spend time with people · 2 h'),function()f.stand(j)end)a.btn(8,591,228,46,j.v>=4 and c(false,'No room to grow')or c(false,'Expand · ')..a.dollars(f.cost(j)),function()if j.v>=4 then return end;if k.cash<f.cost(j)then a.err=c(false,'Not enough money.');return end
t.tx(function()k.cash=k.cash-f.cost(j);j.v=j.v+1;return true end)end)a.btn(244,591,228,46,j.m and c(false,'Dismiss the manager')or c(false,'Hire a manager'),function()t.tx(function()j.m=not j.m or nil;return true end)end)local bA=z(W[j.k][2]*(0.35+j.v*0.2)*(0.5+j.r/150))
a.btn(8,641,464,42,c(false,'Sell · ')..a.dollars(bA),function()a.confirm(c(false,'Sell the house?'),G(n[1])..'. '..c(false,'They offer ')..a.dollars(bA)..'.',function()t.tx(function()k.cash=k.cash+bA;table.remove(h.l,h.i);h.i=nil;return true end)end,c(false,'Sell'))end)
a.bottom(function()h.i=nil end);return
end
if a.filter==1 then
if#h.l==0 then a.wrap(c(false,'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'),220,444,26)end
local l={};for N,v in ipairs(h.l)do l[v.k]=(l[v.k]or 0)+1;if l[v.k]==2 then h.net=h.net and l[h.net]and l[h.net]>=2 and h.net or v.k end end
local g,E=a.pager(628,#h.l,6)if next(l)and h.net and(l[h.net]or 0)>=2 then a.btn(8,562,464,54,c(false,'Chain: open in another town'),function()h.far=true;a.page=1 end)end
for o=g,E do local v=h.l[o];local q=208+(o-g)*58
a.card(8,q,464,53,function()h.i=o end)a.bold(20,q+5,G(W[v.k][1])..', '..p.title(p.Cities()[v.c]),440,18);a.text(20,q+29,c(false,'name ')..v.r..c(false,' · week ')..a.dollars(v.last or 0)..(b4(v)>0 and c(false,' · chain')or''),440,16)end
elseif not d then a.wrap(c(false,'Open where there are people.'),220,444,26)else
local q,C=208,{}for o,n in ipairs(W)do if a.year>=n[5]then C[#C+1]=o end end
local g,E=a.pager(628,#C,6)for b=g,E do local o=C[b];local n=W[o];do
a.btn(8,q,464,56,G(n[1])..' · '..a.dollars(n[2])..(r.class<n[4]and c(false,' · needs a bigger town')or c(false,' · up to ')..a.dollars(n[3])..c(false,'/wk')),function()if r.class<n[4]then f.open(o);return end
a.confirm(c(false,'Open: ')..G(n[1])..'?',p.title(r)..'. '..c(false,'Price ')..a.dollars(n[2])..c(false,'. Without the owner or a manager the good name melts.'),function()if f.open(o)then a.filter=1 end end,c(false,'Open'))
end);q=q+62 end end
end
a.bottom(a.back)end
t.reg('serv',{reset=function()h={l={}}end,week_end=bF,extra=function()return h end,setExtra=function(v)h=v or{};h.l=h.l or{}end,deal_cards=function(ak)ak[#ak+1]={#h.l>0 and c(false,'Houses: ')..#h.l..c(false,' · week ')..a.dollars(h.sum or 0)or c(false,'Open a café, a hotel, a cinema, a farm'),function()h.i,h.far=nil,nil;a.open('serv',#h.l>0 and 1 or 2)end}end,
screens={serv=ax},})
end
