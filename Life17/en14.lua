local v=L17
do
local a=v.V
local O,G,y,w,T=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp
local c,Z=a.L,a.roll
local n,W,aX,Q,ai=a.World,a.Civic,a.Hero,a.Scene,a.Week
local B=Q.dice
local function F(I)return c(I[1],I[2])end
local function u()return a.elapsed or 0 end
local h
local function as()return{own={},ipo={}}end
h=as()local d={}a.Stock=d
function d.get()return h end
local bY={{false,'Dawn'},{false,'Progress'},{false,'Titan'},{false,'Lind Brothers'},{false,'North'},{false,'Phoenix'},{false,'Orion'},{false,'Hope'},{false,'Granite'},{false,'Mercury'},{false,'Atlas'},{false,'Sunrise'}}
local bx={{false,'crown'},{false,'lira'},{false,'thaler'},{false,'franc'},{false,'dinar'},{false,'peso'},{false,'ducat'},{false,'mark'}}local function bC(l)return'$'..O(l/100)..'.'..string.format('%02d',l%100)end
function d.name(g)
if g.k=='co'then return'«'..F(bY[g.b])..'»'end
if g.k=='fx'then return F(bx[(g.c-1)%#bx+1])..' · '..n.title(n.Countries()[g.c])end
return g.k=='bond'and c(false,'State loan')or g.k=='fund'and c(false,'Whole market fund')or c(false,'Digital coin')
end
local function bz(g)if g.k=='co'then return n.product(n.Cities()[g.c],g.u)..', '..n.title(n.Cities()[g.c])end
return g.k=='fx'and c(false,'currency')or g.k=='bond'and c(false,'4% a year, a steady price')or g.k=='fund'and c(false,'a little of every plant')or c(false,'rests on a word of honour')
end
local function a7()if not h.a then
h.a={{k='bond',p=2500,v=2500,h={2500}}}local bV,l={},#n.Cities()for b=1,l do local D=(Z(b,901,l)+b*7)%l+1;local t=n.Cities()[D]if#h.a<11 and not bV[D]and not t.ghost and t.items and t.items[1]then
bV[D]=true;local I=800+Z(D,902,40)*100
h.a[#h.a+1]={k='co',c=D,u=1,b=#h.a,p=w(I*(70+Z(D,903,70))/100),v=I,h={}}end end
if#h.a>4 then h.a[4].x=u()+250+B(300)end
end
local function ba(m)for J,g in ipairs(h.a)do if g.k==m then return true end end end
local function _(m,D,I)h.a[#h.a+1]={k=m,c=D,p=I,v=I,h={}}end
if a.year>=1971 and not ba('fx')then for D=1,G(6,#n.Countries())do _('fx',D,40+Z(D,905,30)*12)end end
if a.year>=1976 and not ba('fund')then _('fund',nil,5000)end
if a.year>=2010 and not ba('coin')then _('coin',nil,900)end
end
function d.fee()local t=n.city(a.hero)
if a.year>=1998 then return 3 elseif t and not t.ghost and t.class>=3 then return 10 elseif a.year>=1905 and t and not t.ghost then return 25 end end
local b1={{false,'won an order from the navy'},{false,'hired a night shift'},{false,'made a novelty, sold out before noon'},{false,'paid off its debts'}}
local bX={{false,'a fire in the warehouse'},{false,'the director left no address'},{false,'a whole batch was sent back'},{false,'the workers stopped the machines'}}
local function cu(k)a7()local bE=B(420)==1
local M,ay=0,0
for J,g in ipairs(h.a)do
local bq=g.p
if g.k=='co'then
local t=n.Cities()[g.c];local aF=W.econState(t).id
g.v=y(60,w(g.v*(10000+({boom=g.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aF]+B(131)-66)/10000))
if a.Doom and a.Doom.hits()[g.c]and u()-a.Doom.hits()[g.c].d<7 then g.v=w(g.v*0.5);g.p=w(g.p*0.6)end
if B(60)==1 then local bo=B(2)==1;g.v=w(g.v*(bo and 1.2 or 0.8));g.p=w(g.p*(bo and 1.1 or 0.88));h.news={d=u(),s=d.name(g)..': '..F((bo and b1 or bX)[B(4)])}end
if g.x then g.p=w(g.p*1.008)+1
if u()>g.x then g.p,g.v,g.x,g.dead=4,60,nil,true;h.news={d=u(),s=d.name(g)..c(false,': there was no plant. Only a gate and a sign.')}end
else g.p=g.p+w((g.v-g.p)*0.05)end
g.p=y(4,w(g.p*(970+B(59))/1000));M=M+g.p;ay=ay+1
elseif g.k=='fx'then g.v=T(w(g.v*(995+B(9))/1000),10,4000);if B(220)==1 then g.v=w(g.v*0.6);h.news={d=u(),s=d.name(g)..c(false,': devalued by decree, on a Friday evening.')}end;g.p=y(5,g.p+w((g.v-g.p)*0.3)+B(5)-3)
elseif g.k=='coin'then g.p=T(w(g.p*(860+B(287))/1000),20,900000)end
if bE and g.k~='bond'and g.k~='fx'then g.p=y(4,w(g.p*0.62))end
g.h[#g.h+1]=bq;if#g.h>24 then table.remove(g.h,1)end
end
for J,g in ipairs(h.a)do if g.k=='fund'and ay>0 then local aB=M/ay;if h.mean then g.p=y(50,w(g.p*T(aB/h.mean,0.5,1.5)))end end end
h.mean=ay>0 and w(M/ay)or nil
if bE then h.news={d=u(),s=c(false,'The exchange has crashed. Brokers are counting what a pencil costs.')}end
if h.news and h.news.d==u()and next(h.own)then a.log(c(false,'Exchange'),h.news.s)end
h.q=(h.q or 0)+1
if h.q>=13 then h.q=0;local K=0
for i,f in pairs(h.own)do local g=h.a[i];if g and f.n>0 then if g.k=='bond'then K=K+f.n*25 elseif g.k=='co'and not g.dead and not g.x then K=K+f.n*g.v*0.009 elseif g.k=='fund'then K=K+f.n*g.p*0.007 end end end
K=w(K/100);if K>0 then k.cash=k.cash+K;a.log(c(false,'Exchange'),c(false,'Dividends and interest: ')..a.dollars(K)..'.')end
end
end
function d.buy(i,cn)local g,k,am=h.a[i],a.person,d.fee()if not am then a.err=c(false,'No broker can be reached from here.');return false end
local bS=g.p*(1+am/1000)local f=h.own[i]or{n=0,b=0}local l=G(O(G(cn,k.cash)*100/bS),O(800000/g.p)-f.n)
if l<1 then a.err=c(false,'Not enough for a single one, or no more are sold to you.');return false end
return v.tx(function()local D=G(k.cash,math.ceil(l*bS/100));k.cash=k.cash-D;f.n=f.n+l;f.b=f.b+D;h.own[i]=f
a.err=c(false,'Bought: ')..l..c(false,' for ')..a.dollars(D)..'.';aX.gainCraft(k,11,B(4)==1 and 1 or 0);return true
end)end
function d.sell(i,bQ)local g,k,f,am=h.a[i],a.person,h.own[i],d.fee()if not am or not f or f.n<1 then a.err=c(false,'Cannot sell now.');return false end
return v.tx(function()local l=bQ and y(1,O(f.n*bQ))or f.n;local K=O(l*g.p*(1-am/1000)/100);local a2=w(f.b*l/f.n)k.cash=k.cash+K;f.n=f.n-l;f.b=f.b-a2;if f.n<1 then h.own[i]=nil end
a.err=c(false,'Sold for ')..a.dollars(K)..(K>=a2 and c(false,', profit ')or c(false,', loss '))..a.dollars(math.abs(K-a2))..'.';return true
end)end
function d.look(i)local g,k=h.a[i],a.person
if n.S(a.hero)~=g.c then a.err=c(false,'The plant is in ')..n.title(n.Cities()[g.c])..'.';return false end
if not ai.spend(120)then return false end
return v.tx(function()g.s=u();g.r=g.x and 0 or w(g.v*100/g.p);k.energy=y(0,k.energy-8);return true end)
end
function d.seen(g)if not g.s or u()-g.s>120 then return c(false,'Shares in the paper are one thing, the plant is another. Go and see for yourself.')end
if g.r==0 then return c(false,'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.')end
return g.r>=115 and c(false,'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')or g.r<=87 and c(false,'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
or c(false,'You saw an ordinary plant and ordinary smoke. The price is fair.')end
function d.expose(i)local g,k=h.a[i],a.person
if not(g.x and g.s and u()-g.s<=120)then return false end
return v.tx(function()g.p,g.v,g.x,g.dead=4,60,nil,true;k.cash=k.cash+60;a.Politics.addFame(n.S(a.hero)or g.c,10);a.err=c(false,'The paper printed the photo of the fence. You get $60 and fame +10.');if a.Past then a.Past.add(c(false,'You exposed a plant that never was: ')..d.name(g)..'.')end;return true end)
end
function d.worth(p)return y(0,a.Biz.liquidationValue(p))+y(0,w((h.avg and h.avg[p.id]or p.lastProfit or 0)*45))end
function d.issue(p,aW)local N=d.worth(p)if p.illegal then a.err=c(false,'An illegal workshop is not listed.');return false end
if N<800 then a.err=c(false,'The exchange lists firms from $800. Yours makes ')..a.dollars(N)..'.';return false end
local b=h.ipo[p.id]or{s=0,m=60}if b.s+aW>80 then a.err=c(false,'No more than 80% can be sold.');return false end
return v.tx(function()local K=w(N*aW/100*0.92);a.person.cash=a.person.cash+K;b.s=b.s+aW;h.ipo[p.id]=b
a.err=c(false,'The issue is sold. You get ')..a.dollars(K)..'.'a.log(c(false,'Exchange'),p.name..c(false,': shares sold ')..b.s..'%.');if a.Past and b.s==aW then a.Past.add(p.name..c(false,' went public.'),true)end;return true
end)end
function d.buyback(p)local b,k=h.ipo[p.id],a.person;local D=w(d.worth(p)*b.s/100*1.1)if k.cash<D then a.err=c(false,'You need ')..a.dollars(D)..'.';return false end
return v.tx(function()k.cash=k.cash-D;h.ipo[p.id]=nil;return true end)end
local ct=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(bM)local p=a.Biz.firms[bM];local b=p and h.ipo[p.id];local N=b and a.Biz.liquidationValue(p)local ap,K=ct(bM)if ap and b then a.person.cash=y(0,a.person.cash-w(N*b.s/100));h.ipo[p.id]=nil end
return ap,K
end
local function ci(k,U)h.avg=h.avg or{}for m=#a.Biz.firms,1,-1 do local p=a.Biz.firms[m]h.avg[p.id]=w((h.avg[p.id]or p.lastProfit or 0)*0.85+(p.lastProfit or 0)*0.15)local b=h.ipo[p.id]if b then
local bG=w(y(0,p.lastProfit or 0)*b.s/100);local g=G(bG,y(0,p.cash));p.cash=p.cash-g;k.cash=y(0,k.cash-(bG-g))
b.m=T(b.m+((p.lastProfit or 0)>0 and 1 or-3),0,100)if b.s>50 and b.m<15 then
local A=p.name..c(false,': the shareholders removed you and paid you your part.');a.Biz.closeAndSellFirm(m);a.log(c(false,'Exchange'),A);if U then U.stopReason=A end
elseif not a.noEvents and not Q.q[1]and B(40)==1 and n.S(a.hero)then Q.push('sx_meet',{f=p.id,n=p.name})end
end
end
end
local function bg(g,l)local b=h.ipo[g.f];if b then b.m=T(b.m+l,0,100)end end
Q.add({sx_meet={t={false,'The shareholders meet'},x={false,'{n}. Forty people with five shares and ten questions each. The first: why are there no sandwiches.'},o={
{{false,'Serve sandwiches · $10'},function(k,g)if k.cash<10 then a.err=c(false,'You need $10.');return false end;k.cash=k.cash-10;bg(g,12);return c(false,'The other questions were dropped unanimously.')end},
{{false,'Show an honest report'},function(k,g)bg(g,B(2)==1 and 10 or-4);k.stress=G(100,k.stress+4);return c(false,'The figures were read aloud. One old lady found an error of one cent.')end},
{{false,'Promise mountains of gold'},function(k,g)bg(g,16);k.stress=G(100,k.stress+10);return c(false,'They applauded standing. Now you must find the mountains.')end}}},
sx_tip={t={false,'A whisper at the desk'},x={false,'The broker leans over: "{n}. Do not ask how I know. Tomorrow everybody will."'},o={{{false,'Buy for $30'},function(k,g)a7();local b=h.a[g.i or 2];if k.cash<30 then a.err=c(false,'You need $30.');return false end;if B(100)<=45 then b.p=w(b.p*1.25)else b.p=w(b.p*0.8)end;k.cash=k.cash-30;local f=h.own[g.i or 2]or{n=0,b=0};local l=y(1,O(3000/b.p));f.n,f.b=f.n+l,f.b+30;h.own[g.i or 2]=f;return c(false,'You bought. So did the broker: from you.')end},
{{false,'Thank him and leave'},{stress=-2},{false,'By evening he was whispering it to the whole hall.'}}}}})local function bD(g,r,q,N,j)local l=#g.h+1;local au,aA=g.p,g.p
for J,b in ipairs(g.h)do au,aA=G(au,b),y(aA,b)end
if aA-au<g.p*0.06 then au,aA=au-g.p*0.05,aA+g.p*0.05 end
local aT,bj
for m=1,l do local b=g.h[m]or g.p;local a_,a0=r+w((m-1)*N/y(1,l-1)),q+j-w((b-au)*j/y(1,aA-au));if aT then a.line(aT,bj,a_,a0);a.line(aT,bj+1,a_,a0+1)end;aT,bj=a_,a0 end
end
local function bR(g)local f=g.h[y(1,#g.h-3)]or g.p;local l=w((g.p-f)*100/y(1,f));return(l>0 and'+'or'')..l..'%'end
local function ce(i)local g,k,am,f=h.a[i],a.person,d.fee(),h.own[i]a.header(d.name(g),bz(g))a.bold(16,82,bC(g.p),200,28);a.text(230,90,c(false,'in a month ')..bR(g),230,18)a.box(14,124,452,130);bD(g,20,132,440,114)a.text(16,264,f and(c(false,'You hold ')..f.n..c(false,' worth ')..a.dollars(O(f.n*g.p/100))..c(false,', paid ')..a.dollars(f.b))or c(false,'You hold none'),448,18)
a.text(16,290,am and c(false,'Broker\'s fee ')..am/10 ..'%'or c(false,'The exchange is in big towns. No trading from here.'),448,17)local q=318
if g.k=='co'then q=a.wrap(d.seen(g),q,444,24,3)+6
a.btn(8,406,228,50,c(false,'See the plant · 2 h'),function()d.look(i)end)if g.x and g.r==0 and g.s and u()-g.s<=120 then a.btn(244,406,228,50,c(false,'Tell the paper'),function()d.expose(i)end)else a.btn(244,406,228,50,c(false,'Where it is'),function()local D=n.cityHex(g.c);a.center,a.sel,a.layerKey=D,D,nil;a.screen='map'end)end
end
for m,aB in ipairs({25,100,500})do a.btn(8+(m-1)*156,470,152,54,c(false,'For ')..a.dollars(aB),function()d.buy(i,aB)end)end
a.btn(8,530,464,50,c(false,'Buy for all: ')..a.dollars(k.cash),function()a.confirm(c(false,'Put in everything?'),c(false,'There will be nothing for food and rent until you sell.'),function()d.buy(i,k.cash)end,c(false,'Buy'))end)
if f then a.btn(8,590,228,54,c(false,'Sell half'),function()d.sell(i,0.5)end);a.btn(244,590,228,54,c(false,'Sell all'),function()d.sell(i)end)end
a.bottom(function()h.i=nil end)end
local function at()a7()if h.i and h.a[h.i]then return ce(h.i)end
a.header(c(false,'The exchange'),c(false,'shares, loans, currencies'))local M=0;for i,f in pairs(h.own)do if h.a[i]then M=M+O(f.n*h.a[i].p/100)end end
a.bold(16,80,c(false,'Your papers are worth ')..a.dollars(M),448,20)
a.tabs({c(false,'Market'),c(false,'Mine'),c(false,'My issue')})if a.filter==3 then
local g,E=a.pager(628,#a.Biz.firms,3);local q=204
if#a.Biz.firms==0 then a.wrap(c(false,'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'),220,444,26)end
for m=g,E do local p=a.Biz.firms[m];local b=h.ipo[p.id]a.card(8,q,464,130);a.bold(20,q+8,p.name,440,19)a.text(20,q+36,c(false,'The firm is worth ')..a.dollars(d.worth(p))..(b and c(false,' · sold ')..b.s..c(false,'% · mood ')..b.m or''),440,17)
for o,A in ipairs({10,25,40})do a.btn(16+(o-1)*112,q+70,106,50,A..'%',function()a.confirm(c(false,'Sell shares: ')..A..'%?',c(false,'You get ')..a.dollars(w(d.worth(p)*A/100*0.92))..c(false,'. This part of the profit will go to people every week.'),function()d.issue(p,A)end,c(false,'Issue'))end)end
if b then a.btn(352,q+70,112,50,c(false,'Buy back'),function()a.confirm(c(false,'Buy the shares back?'),a.dollars(w(d.worth(p)*b.s/100*1.1))..'.',function()d.buyback(p)end,c(false,'Buy'))end)end
q=q+138 end
a.bottom(a.back);return
end
local z={}for i,g in ipairs(h.a)do if a.filter==1 or h.own[i]then z[#z+1]=i end end
if#z==0 then a.wrap(c(false,'No papers yet. The calmest is the state loan.'),220,444,26)end
local g,E=a.pager(628,#z,6)
for m=g,E do local i=z[m];local b=h.a[i];local q=200+(m-g)*66
a.card(8,q,464,61,function()h.i=i end)a.bold(18,q+7,d.name(b),250,18);a.text(18,q+34,h.own[i]and c(false,'you hold ')..h.own[i].n..' · '..a.dollars(O(h.own[i].n*b.p/100))or bz(b),262,15)
bD(b,286,q+10,76,40);a.bold(374,q+8,bC(b.p),94,17);a.text(374,q+34,bR(b),90,16)end
if h.news and u()-h.news.d<14 then a.text(16,602,h.news.s,448,16)end
a.bottom(a.back)end
v.reg('stock',{reset=function()h=as()end,week_end=function(k,U)
if not k.alive then return end
cu(k);ci(k,U)if next(h.own)and not a.noEvents and not Q.q[1]and B(30)==1 and d.fee()and n.S(a.hero)then local i=1+B(G(9,#h.a-1));if h.a[i].k=='co'and not h.a[i].dead then Q.push('sx_tip',{i=i,n=d.name(h.a[i])})end end
end,extra=function()return h end,setExtra=function(r)h=as();for m,I in pairs(r)do h[m]=I end end,deal_cards=function(af)af[#af+1]={c(false,'The exchange: shares, loans, currencies'),function()h.i=nil;a.open('stock',1)end}end,
screens={stock=at},})
end
do
local a=v.V
local G,y,T=v.math.min,v.math.max,v.math.clamp
local c,Z=a.L,a.roll
local n,W,C,ax,Q=a.World,a.Civic,a.Town,a.Works,a.Scene
local B=Q.dice
local function F(I)return c(I[1],I[2])end
local function u()return a.elapsed or 0 end
local ag={log={}}local d={}a.Alive=d
local aZ={{false,'A monument to the station cat'},{false,'A monument to the unknown street sweeper'},{false,'A bronze rider without a horse'},{false,'A monument to the first tram'},
{false,'A girl with an umbrella'},{false,'A monument to the letter Yo'},{false,'The granite loaf'},{false,'A monument to those who wait'}}function d.monument(l)return F(aZ[(l-1)%#aZ+1])end
local by={flat={false,'a block of flats'},bc={false,'a business centre'},['13']={false,'a new plant'},sq={false,'a square'},['9']={false,'a monument'}}local aN={[13]={false,'a plant'},[19]={false,'a shop'},[20]={false,'an office'}}
local function aI(e)local P=C.own[e];if not P then P={};C.own[e]=P end;return P end
local function aq(e,az)local V=C.plan(e);local z={}for i=1,V.n do if az(V[i],i)then z[#z+1]=i end end
if#z>0 then local i=z[B(#z)];return i,V[i]end
end
local function bm(e,A)table.insert(ag.log,1,{c=e,d=u(),s=A});ag.log[13]=nil
if e==n.S(a.hero)then a.log(c(false,'The town'),A)end
end
local function a3(e,i,L)local bf=L=='9'and B(#aZ)or nil
aI(e)[i]={k='m',s=L,w=({['9']=6,sq=5,flat=14,bc=20})[L]or 16,ci=1,mn=bf}
return bf and d.monument(bf)or F(by[L])end
local function bI(f)return f.t=='park'or f.t=='own'and f.o.k=='m'and not f.o.w and(f.o.s=='park'or f.o.s=='sq'or f.o.s=='9')or f.t=='obj'and f.k==9 and f.u>1 end
local function a1(f)return f.t=='free'or f.t=='ruin'or f.t=='field'or f.t=='wood'or f.t=='own'and f.o.k=='clear'end
local function bW(e)local D=n.Cities()[e].class
local aa={'flat'}if D>=2 then aa[2]='13'end
if D>=3 and a.year>=1925 then aa[#aa+1]='bc';aa[#aa+1]='bc'end
return aa[B(#aa)]end
function d.replace(e,i,L)local f=C.plan(e)[i]if not f or not bI(f)then return end
local bq=a.lower(C.nameOf(e,i))ax.drop(e,f);local A=a3(e,i,L)bm(e,c(false,'Pulled down: ')..bq..c(false,'. In its place comes ')..A..'.')C.touch();W.refresh()end
local ae={}function ae.fix(e)
local i,f=aq(e,function(f)return f.t=='house'and(f.c or 5)<=6 end);if not i then return end
aI(e)[i]={k='alt',tt='house',cc=G(10,(f.c or 5)+3)}return c(false,'An old house was repaired. The tenants look for their windows.')
end
function ae.new(e)local i=aq(e,a1);if i then return c(false,'Work began: ')..a3(e,i,bW(e))..'.'end end
function ae.mon(e)local i=aq(e,a1);if i then return c(false,'Soon to open: ')..a3(e,i,B(2)==1 and'9'or'sq')..'.'end end
function ae.open(e)for m,x in pairs(ax.gone[e]or{})do local l=tonumber(m:match('^(%d+):'))if x~='x'and aN[l]then ax.gone[e][m]=nil;return c(false,'Open again: ')..F(aN[l])..'.'end end
end
function ae.green(e)local i,f=aq(e,bI);if not i then return end
local L=bW(e)if e==n.S(a.hero)and not a.noEvents and not Q.q[1]and not(a.jailed and a.jailed())then Q.push('al_green',{c=e,i=i,k=L,m=F(by[L]),n=C.nameOf(e,i)});return end
d.replace(e,i,L)end
function ae.void(e)local i=aq(e,function(f)return f.t=='house'and(f.c or 5)<=7 end);if not i then return end
aI(e)[i]={k='alt',tt='ruin'}return c(false,'One more house stands empty. Boards in the windows, a cat on the steps.')end
function ae.worn(e)local i,f=aq(e,function(f)return f.t=='house'and(f.c or 5)>=4 end);if not i then return end
aI(e)[i]={k='alt',tt='house',cc=y(1,(f.c or 5)-2)}end
function ae.shut(e)local i,f=aq(e,function(f)return f.t=='obj'and f.open and aN[f.k]and f.u>1 end);if not i then return end
ax.gone[e]=ax.gone[e]or{};ax.gone[e][f.k..':'..f.u]=u()
return c(false,'Abandoned: ')..F(aN[f.k])..c(false,'. The watchman stayed, out of habit.')end
function ae.lose(e)local i,f=aq(e,function(f)return f.t=='own'and f.o.k=='m'and f.o.ci and not f.o.w and(f.o.s=='9'or f.o.s=='sq')end);if not i then return end
local A=a.lower(C.nameOf(e,i));aI(e)[i]={k='clear'}return c(false,'Taken apart for stone: ')..A..'.'end
local bt,bs={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function d.change(e,S)
local t=n.Cities()[e]if not t or t.ghost then return end
local aF=W.econState(t).id
local l=0;for J,f in pairs(C.own[e]or{})do if f.k=='alt'or f.ci then l=l+1 end end
local an=aF=='boom'or aF=='stable'and B(3)>1 or aF=='stagnant'and B(4)==1
S=S or an and bt[B(#bt)]or not an and bs[B(#bs)]
if l>=16 and S~='green'and S~='lose'and S~='open'then return end
if S=='new'or S=='mon'then
local a9,V=0,C.plan(e);for i=1,V.n do if a1(V[i])then a9=a9+1 end end
if a9<5 then return end
end
local A=ae[S](e)if A then bm(e,A)end
C.touch();if S=='shut'or S=='open'then W.refresh()end
return A
end
function d.news()local Y=ag.log[1];if Y and u()-Y.d<7 then return n.title(n.Cities()[Y.c])..': '..Y.s end end
function d.last(e)for J,Y in ipairs(ag.log)do if Y.c==e then return Y.s end end end
local function bk(g)d.replace(g.c,g.i,g.k)end
Q.add({al_green={t={false,'Pegs in the grass'},x={false,'{n}. Men with a tape measure walk the grass. Instead there will be {m}. An old woman on the bench asks if she may finish sitting.'},o={
{{false,'Collect signatures'},function(k,g)k.energy=y(0,k.energy-16)if B(100)<=35+k.stats[5]*4+G(25,a.Politics.getFame(g.c)/3)then a.Politics.addFame(g.c,5);k.mood=G(100,(k.mood or 60)+10);bm(g.c,c(false,'The works were cancelled: people saved the green.'));return c(false,'Even the man with the tape signed. The pegs were pulled out, the bench was painted.')end
bk(g);return c(false,'The signatures were accepted, filed and built over.')end},{{false,'Sign on with the builders'},function(k,g)bk(g);k.cash=k.cash+14;k.energy=y(0,k.energy-20);return c(false,'Two days of work, $14. The old woman got a chair by the fence.')end},
{{false,'Walk past'},function(J,g)bk(g);return c(false,'In a week you could not recall what had grown there.')end}}}})v.reg('alive',{reset=function()ag={log={}}end,week_end=function(k)
if not k.alive then return end
local e,l=n.S(a.hero),#n.Cities()if e and B(3)==1 then d.change(e)end
for J=1,2 do local D=B(l);if D~=e then d.change(D)end end
end,extra=function()return ag end,setExtra=function(r)ag=r or{};ag.log=ag.log or{}end,})
end
do
local a=v.V
local O,G,y,w=v.math.fl,v.math.min,v.math.max,v.math.round
local c=a.L
local n,W,C,aK=a.World,a.Civic,a.Town,a.Items
local function F(I)return c(I[1],I[2])end
local d={}a.Block=d
local aw={{{false,'Flats'},1,0.9,1,0,1},{{false,'Shop'},1.9,1.2,0.6,0.06,1},{{false,'Restaurant'},1.6,1.1,0.85,0.12,2},{{false,'Café, bakery'},1.7,1.2,0.6,0.03,1},
{{false,'Offices'},1.5,0.9,1.1,0.07,2},{{false,'Workshop'},1.6,1.1,0.4,0.08,1},{{false,'Hotel'},1.2,0.8,1.1,0.1,2},{{false,'Empty'},0,1,1,0,1},}d.USE=aw
local aM=9
local function bp(s)return s==aM and c(false,'Your rooms')or F(aw[s][1])end
local aY={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function av(s)return{s,s,s}end
local function bT(e)return(aK.weeklyRoomRent(n.Cities()[e])or 6)/5 end
function d.fit(e,s)return(n.Cities()[e].class or 1)>=aw[s][6]end
function d.grid(e,i)
local f=C.own[e]and C.own[e][i]if not f or f.w then return nil end
if not f.g then
if f.k=='rent'then f.g={av(1),av(1),av(1)}elseif f.k=='home'then local j=a.Works.homeAt(e,i);local l=j and a.Home.shape and#a.Home.shape(j)or 1;f.g={};for p=1,y(1,G(5,l))do f.g[p]=av(aM)end
else return nil end
end
return f.g,f
end
function d.made(f)local s=aY[f.k:sub(3)]or 1
f.k='block';f.g={av(s)}f.g[2]=av(s==2 and 1 or s==4 and 1 or s==6 and 5 or s)if s==5 or s==7 then f.g[3]=av(s)end
end
function d.name(f)if f.k~='block'then return c(false,'Building: ')..a.lower(bp(aY[f.k:sub(3)]or 1))end
local l,ar={},8
for J,P in ipairs(f.g)do for J,s in ipairs(P)do s=math.abs(s);l[s]=(l[s]or 0)+1;if s~=8 and l[s]>(l[ar]or 0)then ar=s end end end
return c(false,'Your building: ')..a.lower(bp(ar))end
function d.income(e,f)local l,M,bO,t={},0,false,n.Cities()[e]
for J,P in ipairs(f.g)do for J,s in ipairs(P)do if s>0 then l[s]=(l[s]or 0)+1;if s==6 then bO=true end end end end
for p,P in ipairs(f.g)do for J,s in ipairs(P)do
local x=aw[s]if x and d.fit(e,s)then M=M+x[2]*(p==1 and x[3]or x[4])*(1+G(8,l[s]-1)*x[5])*((bO and(s==1 or s==7))and 0.75 or 1)end
end end
local bd=0;for J,b in pairs(C.own[e]or{})do if b.g and not b.w then bd=bd+1 end end
return w(M*bT(e)*(W.econState(t).mult or 1)/(1+y(0,bd-1)*0.12))end
function d.week(k,U)local ac=0
for e,cp in pairs(C.own)do for J,f in pairs(cp)do if f.g and not f.w then
ac=ac+d.income(e,f)for J,P in ipairs(f.g)do for m,s in ipairs(P)do if s<0 then P[m]=-s end end end
end end end
ac=w(ac-y(0,ac-250)*0.4);k.cash=k.cash+ac
if U and ac>0 then U.earned=(U.earned or 0)+ac end
end
function d.fitCost(e,s)return y(4,w(bT(e)*(s==8 and 3 or 15)*y(1,aw[s][2])))end
function d.set(e,i,p,m,s,ac)local H,f=d.grid(e,i)if not H or not H[p]then return false end
if not d.fit(e,s)then a.err=c(false,'The town is too small for it.');return false end
if s==6 and p>1 then a.err=c(false,'Machines stand on the ground floor only.');return false end
local l,be=0,0
for b,P in ipairs(H)do for o,r in ipairs(P)do local bL=b==p and(ac or o==m);if bL and math.abs(r)~=s then l=l+1 end;if r==aM and not bL then be=be+1 end end end
if l==0 then return false end
if f.k=='home'and be==0 then a.err=c(false,'Keep one room: you live here.');return false end
local X=l*d.fitCost(e,s)if a.person.cash<X then a.err=c(false,'You need ')..a.dollars(X)..'.';return false end
return v.tx(function()a.person.cash=a.person.cash-X
for o=1,3 do if ac or o==m then if math.abs(H[p][o])~=s then H[p][o]=-s end end end
f.c=(f.c or 0)+w(X/2);C.touch();return true
end)end
function d.floorCost(e,H)return w((aK.homePrice(n.Cities()[e])or 400)*(0.2+#H*0.03))end
function d.maxFloors(e)return G(5,2+(n.Cities()[e].class or 1))end
function d.addFloor(e,i)
local H,f=d.grid(e,i);local k=a.person
if#H>=d.maxFloors(e)then a.err=c(false,'Nothing higher is allowed here.');return false end
local X=d.floorCost(e,H)if k.cash<X then a.err=c(false,'You need ')..a.dollars(X)..'.';return false end
return v.tx(function()k.cash=k.cash-X;H[#H+1]={-8,-8,-8};f.c=(f.c or 0)+w(X*0.6);C.touch();return true end)end
function d.takeCost(e)return w((aK.homePrice(n.Cities()[e])or 400)*0.3)end
function d.take(e,i)local f,k=C.own[e][i],a.person
if f.k~='lot'or f.b~='house'and f.b~='bld'then return false end
local X=d.takeCost(e)if k.cash<X then a.err=c(false,'You need ')..a.dollars(X)..'.';return false end
return v.tx(function()k.cash=k.cash-X
local H={};for p=1,G(d.maxFloors(e),f.b=='bld'and 3 or 2)do H[p]={-8,-8,-8}end
C.own[e][i]={k='block',g=H,c=(f.c or 0)+X};C.touch();d.open(e,i);return true
end)end
function d.has(e)for J,f in pairs(C.own[e]or{})do if f.g and f.k~='home'and not f.w then return true end end return false end
function d.open(e,i)d.at={e,i};d.f,d.k,d.all=1,1,true;a.screen='block'end
local function b9(r,q,N,j,s,cB)a.box(r,q,N,j)local g=math.abs(s)if s<0 then for b=1,5 do a.line(r+b*22,q+j,r+b*22+18,q)end;a.cut(r+6,q+j/2-13,N-12,26)elseif g==1 or g==7 or g==aM then for b=0,2 do a.box(r+16+b*42,q+6,22,15);a.line(r+27+b*42,q+6,r+27+b*42,q+21)end
elseif g==5 then a.box(r+8,q+5,N-16,16);for b=1,7 do a.line(r+8+b*16,q+5,r+8+b*16,q+21)end
elseif g==6 then for b=0,3 do a.line(r+10+b*32,q+21,r+10+b*32,q+6);a.line(r+10+b*32,q+6,r+42+b*32,q+21)end
elseif g<8 then for b=0,7 do if b%2==0 then a.ink(r+8+b*16,q+5,16,8)else a.box(r+8+b*16,q+5,17,8)end end;a.line(r+8,q+21,r+N-8,q+21)end
a.text(r+3,q+j-25,bp(g),N-6,16,true)end
local function at()local e,i=d.at and d.at[1],d.at and d.at[2]local H,f=nil,nil
if e then H,f=d.grid(e,i)end
if not H then a.screen='town';return end
d.f=G(d.f or 1,#H)a.header(f.k=='home'and c(false,'Your house by floors')or f.k=='rent'and c(false,'Tenement')or d.name(f),n.title(n.Cities()[e])..c(false,' · a week ')..a.dollars(d.income(e,f)))
local j=58;local bn=96+(5-#H)*j/2
a.ink(16,bn-8,448,5)for p=#H,1,-1 do local q=bn+(#H-p)*j
for m=1,3 do local r=20+(m-1)*147
b9(r,q,146,j,H[p][m],p==1)if d.f==p and(d.all or d.k==m)then a.box(r+2,q+2,142,j-4);a.box(r+3,q+3,140,j-6)end
a.hit(r,q,146,j,function()if d.f==p and d.k==m then d.all=not d.all end;d.f,d.k=p,m end,c(false,'Floor ')..p)
end
end
a.ink(6,bn+#H*j,468,4)a.text(16,398,(d.all and c(false,'Floor ')..d.f or c(false,'Floor ')..d.f..c(false,', room ')..d.k)..c(false,'. Tap again: whole floor or one room.'),448,16)for s=1,8 do local r,q=8+(s-1)%2*236,424+O((s-1)/2)*50
a.btn(r,q,228,45,F(aw[s][1])..' · '..a.dollars(d.fitCost(e,s)*(d.all and 3 or 1)),function()d.set(e,i,d.f,d.k,s,d.all)end)end
a.btn(8,628,464,50,#H>=d.maxFloors(e)and c(false,'No higher here')or c(false,'Add a floor · ')..a.dollars(d.floorCost(e,H)),function()d.addFloor(e,i)end)
a.bottom(function()a.screen='town'end)end
local bw={{'home',{false,'A house to live in'}},{'rent',{false,'Tenement'}},{'g:shop',{false,'Shop with flats above'}},{'g:rest',{false,'Restaurant on two floors'}},{'g:cafe',{false,'Café or bakery'}},
{'g:office',{false,'Office building'}},{'g:work',{false,'Workshop with an office'}},{'g:hotel',{false,'Hotel'}}}function d.label(L)for J,x in ipairs(bw)do if x[1]==L then return a.lower(F(x[2]))end end return L end
function d.price(e,L)local N=aK.homePrice(n.Cities()[e])or 400;return w(N*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[L]or 1.35))end
function d.raise(e,i)d.at={e,i};a.screen='raise'end
local function cg()local e,i=d.at and d.at[1],d.at and d.at[2]
local f=e and C.own[e]and C.own[e][i]if not f or f.k~='lot'then a.screen='town';return end
a.header(c(false,'What to build'),c(false,'every floor can be rebuilt later'))for b,x in ipairs(bw)do local az=x[1]:sub(1,2)~='g:'or d.fit(e,aY[x[1]:sub(3)])
a.btn(8,76+(b-1)*60,464,54,F(x[2])..(az and c(false,' · about ')..a.dollars(a.Works.usual(e,a.Works.plan(e,i,'build',x[1],'me')))or c(false,' · small town')),function()if not az then a.err=c(false,'The town is too small for it.');return end
local ap,aB=C.canBuild(e,i,x[1]);if ap then a.Works.tender(a.Works.plan(e,i,'build',x[1],'me'))else a.err=aB end end)end
a.btn(8,562,464,54,c(false,'A plant or a stall: a business here'),function()d.want={e,i};a.open('business',2)end)
a.wrap(c(false,'A plant grows with workshops on the next plots.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
v.reg('block',{reset=function()d.at,d.want=nil,nil end,week_end=function(k,U)if k.alive then d.week(k,U)end end,screens={block=at,raise=cg}})
end
do
local a=v.V
local O,G,y,w,T=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp
local c,Z=a.L,a.roll
local n,W,C,Q,ai,ah,b_,aL=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local B=Q.dice
local function F(I)return c(I[1],I[2])end
local function u()return a.elapsed or 0 end
local d={}a.Owner=d
local function as()return{o={},j={},v={},gone={}}end
local h=as()function d.get()return h end
local b5={{false,'greedy: loves figures'},{false,'stubborn: it was his grandfather\'s'},{false,'kind: listens to people'},{false,'timid: afraid of the dark'}}
local b3={{false,'Zachary'},{false,'Simon'},{false,'Ignatius'},{false,'Matthew'},{false,'Gleb'},{false,'Timur'},{false,'Stephen'},{false,'Macarius'}}local b0={{false,'Barbara'},{false,'Lydia'},{false,'Tamara'},{false,'Agatha'},{false,'Pauline'},{false,'Raisa'},{false,'Zinaida'},{false,'Glafira'}}
local function bi(e,bU,H)local j=Z(e*97+bU,951+H,960)local a6=j%5<2
local cw=W.mayor({originId=j}):match('%S+$')or''local ad=F((a6 and b0 or b3)[j%8+1])..' '..a.Family.surname(cw,a6)return{cid=e,name=ad,trust=ah.findTrust(e,ad),role='',fem=a6,age=30+j%41,slot=6+bU%50,tr=j%6+1,tm=O(j/8)%4+1,craftId=9}
end
local function cj(f,i)return f.t=='obj'and f.k..':'..f.u or'h'..i end
local function co(f)return f.t=='hall'or f.t=='obj'and(f.k>=5 and f.k<=8 or f.k==14)end
local function cA(e,i,f)if f.t=='own'then return(f.o.k=='m'or f.o.k=='clear')and not f.o.w and'm'or nil end
if f.t=='obj'then return W.private(f.k)and'p'or'm'end
if f.t=='hall'or f.t=='park'then return'm'end
if f.t=='house'or f.t=='bank'or f.t=='club'or f.t=='church'then return'p'end
if f.t=='free'then return Z(e*31+i,955,2)==1 and'm'or'p'end
if C.LAND[f.t]then return Z(e*31+i,955,3)==1 and'm'or'p'end
end
function d.vacant(e)return y(0,(h.v[e]or 0)-u())end
function d.gone(ad)return y(0,(h.gone[ad]or 0)-u())end
function d.bury(ad)h.gone[ad]=u()+7 end
local bu={bank={false,'the bank manager'},club={false,'runs the club'},church={false,'the dean'},field={false,'owns the allotments'},wood={false,'owns the grove'},ruin={false,'heir to the ruins'},free={false,'owns the plot'},house={false,'owns the house'}}
function d.mayor(e)local t=n.Cities()[e]if not t or t.ghost or a.Politics.mayorCid==e then return nil end
local Y=a.Power.epoch(e);local L=e..':mayor';local A=h.o[L]or{}local b=bi(e,4000,Y)local ad=W.mayor(t,true)b.name,b.fem,b.trust,b.craftId,b.slot=ad,false,ah.findTrust(e,ad),16,61
b.key,b.s,b.town,b.gone=L,A,true,d.vacant(e)b.role,b.place,b.trait=c(false,'mayor of the town'),c(false,'Town Hall'),a.Power.known(e)==nil and c(false,'takes bribes or not: unknown')or a.Power.known(e)and c(false,'takes bribes')or c(false,'takes no bribes')
return b
end
function d.of(e,i)local f=C.plan(e)[i];local N=f and cA(e,i,f)if not N or n.Cities()[e].ghost then return nil end
local b
if N=='m'then
b=d.mayor(e);if not b then return nil end
local L=e..':t'..i;b.deal=h.o[L]or{};b.dealKey=L
else
local L=e..':'..cj(f,i);local A=h.o[L]or{}
b=bi(e,f.t=='obj'and f.k*40+f.u or 2000+i,A.g or 0)b.key,b.s,b.deal,b.dealKey,b.gone=L,A,A,L,y(0,(A.v or 0)-u())b.role=bu[f.t]and F(bu[f.t])or c(false,'owner: ')..a.lower(W.placeName(f.k))b.place,b.trait=c(false,'At home'),F(b5[b.tm]);if f.t~='obj'then b.craftId=Z(e+i,952,8)end
end
b.i,b.o,b.never=i,f,co(f)return b
end
local function aG(b)h.o[b.key]=b.s;if b.dealKey then h.o[b.dealKey]=b.deal end;return b.s end
local b7=a.Market.homes
function d.notice(e)local ab,aD,V={},{},C.plan(e)for m,j in ipairs(b7(e))do
local A=Z(e*7+j.tp,953+O(u()/28),V.n)for o=0,V.n-1 do local i=(A+o*5-1)%V.n+1;if not aD[i]and V[i].t=='house'and not(C.own[e]or{})[i]then aD[i]=j;j.at=i;break end end
end
for i=1,V.n do local f=V[i];if f.t=='obj'and W.private(f.k)and Z(e*19+i,954+O(u()/56),5)==1 then aD[i]=true;ab[#ab+1]=i end end
return aD,ab
end
function a.Market.homes(e)local ab={}for J,j in pairs(d.notice(e))do if j~=true then ab[#ab+1]=j end end
table.sort(ab,function(g,E)return g.price<E.price or g.price==E.price and g.tp<E.tp end)return ab
end
function d.ad(b)return b.o and not b.never and(b.o.t=='free'or b.o.t=='own'and b.o.o.k=='clear'or d.notice(b.cid)[b.i]~=nil)or false end
function d.sells(b)return b.o~=nil and b.gone==0 and(b.deal.a~=nil or d.ad(b))end
function d.worth(b)local f,e,i=b.o,b.cid,b.i
local j=d.notice(e)[i]if type(j)=='table'then return j.price end
if f.t=='obj'then return a.Power.buyPrice(e,i)end
local l=C.landPrice(e,i)
if l then return y(10,w(l*(f.t=='house'and 1.6 or 1)))end
local bc=(a.Items.homePrice(n.Cities()[e])or 400)*(i<=36 and 1.25 or 1)return y(10,w(bc*(f.t=='bank'and 3 or f.t=='club'and 1.6 or f.t=='church'and 1.4 or f.t=='own'and(f.o.k=='clear'and 0.045 or 0.7)or 0.3)))
end
function d.price(b)return b.deal.a or d.worth(b)end
function d.least(b)local m=d.ad(b)and 1 or b.town and 1.5 or({1.35,1.8,1.1,1.15})[b.tm]m=m*(1-(a.Odds.s(5)-5)*0.03)*(1-T(a.Odds.fame(b.cid),-60,60)/600)*(1-ah.findTrust(b.cid,b.name)/450)*(1-(b.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return y(3,w(d.worth(b)*m*(({0.55,0.3})[b.deal.f or 0]or 1)))end
local function b6(b,l)aG(b);b.deal.a=l;b.s.no=nil end
local function aU(b,a5)if b.key then aG(b).no=u()+a5 end end
local function aJ(b)if(b.gone or 0)>0 then a.err=c(false,'Nobody is here yet. A new person comes in days: ')..b.gone..'.';return true end
if(b.s.no or 0)>u()then a.err=c(false,'The door is closed. Try again in days: ')..b.s.no-u()..'.';return true end
if b.never then d.line=b.o.t=='hall'and c(false,'"The Town Hall? And where shall I sit? At the station? That is not for sale either."')or c(false,'"That is not the town and not me. It is the state, and the state never sells, it only loses."');return true end
end
function d.bid(b,l)if aJ(b)then return false end
if a.person.cash<l then a.err=c(false,'You do not have that much.');return false end
if not ai.spend(20)then return false end
return v.tx(function()local aS=d.least(b);local P=l/aS
if P>=1 then
b6(b,l);a.Odds.xp(8);d.line=P>=1.6 and c(false,'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
or b.town and c(false,'"The council will not mind. I am the council." Will sell for ')..a.dollars(l)..'.'or c(false,'A long silence, a sigh. "All right. I will sell for ')..a.dollars(l)..c(false,'."')
return true
end
b.deal.t=(b.deal.t or 0)+1;aG(b)local aR=(a.Odds.s(5)>=7 and 4 or 3)-b.deal.t
if P<0.4 then aR=aR-1;b.deal.t=b.deal.t+1 end
d.line=P<0.4 and c(false,'Loud laughter. "For that I will sell you the door handle. One."')or P<0.75 and c(false,'"Too little. Are you bargaining or saying hello?"')or c(false,'The hand reached for the pen and stopped. "Almost. A little more."')
if aR<=0 then b.deal.t=0;aU(b,10);d.line=d.line..c(false,' The talk is over for ten days.')else d.line=d.line..c(false,' You may name another sum, times: ')..aR..'.'end
return true
end)end
function d.coaxOdds(b)return a.Odds.talk(b.cid,({35,18,55,45})[b.tm]-(b.town and 5 or 0),ah.findTrust(b.cid,b.name))end
function d.coax(b)if aJ(b)then return false end
if b.deal.day==u()then a.err=c(false,'You have already tried today. Tomorrow.');return false end
if(b.deal.m or 0)>=45 then a.err=c(false,'There is nothing more to give. Name a sum.');return false end
if not ai.spend(60)then return false end
return v.tx(function()b.deal.day=u();aG(b)if a.Odds.hit(d.coaxOdds(b))then b.deal.m=G(45,(b.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);d.line=b.town and c(false,'"The town does need an owner who sweeps the yard." The price will be looked at more kindly.')or c(false,'"You know, it is hard for me here alone." Now a smaller sum will do.')
else d.line=({c(false,'"You speak well. I can hear the price going up."'),c(false,'"My grandfather died here, my father was born here and I am having dinner. No."'),c(false,'"Forgive me. I am used to these walls more than to people."'),c(false,'"I must ask my mother." Mother said no.')})[b.tm];if B(4)==1 then aU(b,5)end end
return true
end)end
local function a4(b,ad,ch,a5,D)a.Politics.addFame(b.cid,-3)if a.Odds.hit((a.Odds.caught(b.cid,D)))then b_.openCase(b.cid,ad,ch,a5,4);return true end
end
local function bK(b,l)local A=a.Street.get();local aa=n.Cities()[b.cid].country;A.heat[aa]=T((A.heat[aa]or 0)+l,0,100)end
function d.pressOdds(b,aj)return a.Odds.scare(b.cid,22+(aj==2 and 25 or 0)+({0,-18,5,30})[b.tm]-(b.town and 12 or 0))end
function d.press(b,aj)local ak=a.Street.get()if aJ(b)then return false end
if aj==2 and#ak.gang==0 then a.err=c(false,'Nobody to send: you have no gang.');return false end
if(b.deal.f or 0)>=aj then a.err=c(false,'You are already feared here. Name a sum.');return false end
if not ai.spend(60)then return false end
return v.tx(function()bK(b,aj*6+(b.town and 10 or 0));ah.bond(b,-40)
if a.Odds.hit((d.pressOdds(b,aj)))then b.deal.a=nil;b.deal.f=aj;aG(b);a.Odds.xp(5);ak.rep=G(100,ak.rep+1);a.Politics.addFame(b.cid,-2)d.line=aj==2 and c(false,'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."')or c(false,'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
else aU(b,30);local aP=a4(b,c(false,'Threats and extortion'),60,12+aj*6,26+(b.town and 15 or 0))d.line=a.Odds.fame(b.cid)>=25 and c(false,'"You? The whole street knows you, you take cats down from roofs. Go home."')or b.tm==2 and c(false,'A gun was taken from the wall and you were asked to say it louder.')or c(false,'"Out." The door closed, and behind it a telephone clicked.')
if aP then d.line=d.line..c(false,' There will be a trial.')end end
return true
end)end
function d.kill(b,S)local ak,k=a.Street.get(),a.person
if(b.gone or 0)>0 then return aJ(b)and false end
if k.energy<30 then a.err=c(false,'No strength for such a job.');return false end
if not ai.spend(180)then return false end
return v.tx(function()k.energy=k.energy-26;bK(b,b.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(b.town and 68 or 80)))then k.health=y(4,k.health-30);d.line=c(false,'The house was awake. You left through the window, and not an open one.');aU(b,60);a4(b,c(false,'Attempted murder'),120,50,45);return true end
ak.kills=ak.kills+1;ak.rep=G(100,ak.rep+8);ak.ghost=u()+8+B(20)k.stress=T(k.stress+35,0,100);k.mood=T((k.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[b.name]=true end;d.bury(b.name)for m=#aL.contacts,1,-1 do if aL.contacts[m].name==b.name and aL.contacts[m].cid==b.cid then table.remove(aL.contacts,m)end end
local aP=a4(b,c(false,'Murder'),200,100,b.town and 42 or 30)a.Politics.addFame(b.cid,aP and-35 or-8)if S=='j'then local o=h.j[b.cid]or{};h.j[b.cid]={g=(o.g or 0)+1,r=-30,v=u()+7}elseif b.town then a.Power.unseat(b.cid);h.v[b.cid]=u()+7;for m in pairs(h.o)do if m:find('^'..b.cid..':t')or m==b.key then h.o[m]=nil end end
else h.o[b.key]={g=(b.s.g or 0)+1,v=u()+7}end
if a.Past then a.Past.add(b.name..c(false,': a death you know more about than anybody.'),true)end
a.log(c(false,'The paper'),c(false,'A death in the town: ')..b.name..'.')
d.line=(S=='j'and c(false,'The paper came out with an empty column. Another journalist comes in a week, and he has read it.')or b.town and c(false,'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.')or c(false,'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.'))..(aP and c(false,' You were seen. There will be a trial.')or'')
return true
end)end
function d.buy(b,aV)local k,l,e=a.person,d.price(b),b.cid
if k.cash<l then a.err=c(false,'You are short of ')..a.dollars(l-k.cash)..'.';return false end
return v.tx(function()local ap
if aV then ap=a.Biz.acquireExisting(e,b.o.k,b.o.u,l)else k.cash=k.cash-l;ap=a.Power.take(e,b.i,l)end
if not ap then return false end
if b.town then local J,cz=a.Politics.ensureCityGov(e);a.Politics.treasury[e]=(cz or 0)+l;if b.o.t~='free'and b.o.t~='own'and not C.LAND[b.o.t]then a.Politics.addFame(e,-6)end end
h.o[b.dealKey]=nil;a.Town.touch();C.settle(e)
a.log(c(false,'Purchase'),b.name..c(false,': sold to you for ')..a.dollars(l)..'.');a.screen='town';return true
end)end
function d.go(e,i)d.at,d.line,d.sum={e,i},nil,nil;a.screen='owner'end
local b2={{false,'"Another buyer? Sit down. We shall count aloud."'},{false,'"If it is about selling, goodbye. If it is about tea, good day."'},{false,'"Come in. Mind the cat."'},{false,'"Who sent you? Nobody? That is even worse."'}}
local function bB(z)for m,E in ipairs(z)do if E then a.btn(8+(m-1)%2*236,420+O((m-1)/2)*62,228,56,E[1],E[2])end end end
local function bb(b,cv,cy)a.header(b.name,cv)a.card(8,72,116,132);a.Face.who(11,79,1.1,b,b.s and b.s.f and 2 or nil)a.bold(136,80,b.age..c(false,' years old'),330,19);a.text(136,108,b.trait,330,17)
a.text(136,134,c(false,'Trust ')..(b.r or ah.findTrust(b.cid,b.name))..c(false,' of 100'),330,17)a.wrap(d.line or cy,220,444,26,5)end
local function bN(b,S)return function()a.confirm(c(false,'Go for a killing?'),b.name..c(false,'. The police will search, and at night there will be dreams.'),function()d.kill(b,S)end,c(false,'Go'))end end
local function aQ(b)local g,E=a.Odds.guess(d.worth(b),b.cid*41+b.i)return g and c(false,'You would say it is worth ')..a.dollars(g)..c(false,' to ')..a.dollars(E)..'.'or c(false,'You do not know the real price: too few books read.')
end
local function bF()local b=d.at and d.of(d.at[1],d.at[2])if not b or n.S(a.hero)~=b.cid then a.screen=n.S(a.hero)and'town'or'map';return end
return b
end
local function at()local b=bF();if not b then return end
local S=C.nameOf(b.cid,b.i)if b.gone>0 then
a.header(S,b.role)a.wrap(d.line or(b.town and c(false,'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ')or c(false,'The shutters are closed and a wreath hangs on the door. The heir comes in days: '))..b.gone..'.',90,444,28)
a.btn(8,560,464,68,c(false,'Back to the plan'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bb(b,b.role..' · '..S,b.town and c(false,'"A plot? One may ask the town for anything. Politely, in writing or with an envelope."')or F(b2[b.tm]))
local bA,al=d.ad(b),b.deal.a
a.bold(16,340,al and c(false,'Agreed: will sell to you for ')..a.dollars(al)or bA and c(false,'Advertised for sale: ')..a.dollars(d.price(b))or b.deal.f and c(false,'Frightened, waits for your price')or(b.deal.m or 0)>0 and c(false,'Ready to hear a price')or c(false,'No notice was put up, but you may ask'),448,19)
a.text(16,394,a.Odds.fameWord(b.cid)..c(false,': persuading ')..d.coaxOdds(b)..c(false,' of 100, a threat ')..d.pressOdds(b,1),448,16)local aV=b.o.t=='obj'and(b.o.k==13 or b.o.k==19)and b.o.open
local z={}local function _(g,E,a8)z[#z+1]={c(g,E),a8}end
if al or bA then
if aV then _('Купить и вести дело','Buy and run it',function()d.buy(b,aV)end);_('Купить только стены','Buy the walls only',function()d.buy(b)end)else _('Купить за эту цену','Buy at this price',function()d.buy(b)end)end
end
if not al then _('Назвать свою цену','Name your price',function()d.sum,d.line=d.sum or y(5,O(G(a.person.cash,(a.Odds.guess(d.worth(b),b.cid*41+b.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not al then _('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()d.coax(b)end)end
_('Просто поговорить','Just talk',function()ah.openTalk(b)end)if b.town and not al then _('Дать взятку мэру','Bribe the mayor',function()if not aJ(b)then a.Power.go({k='plot',i=b.i})end end)end
if not al and#z<7 then _('Угрожать, чтобы продал','Threaten: sell it to me',function()d.press(b,1)end)end
if not al and#z<7 then _('Прислать банду','Send the gang',function()d.press(b,2)end)end
a.wrap(aQ(b),362,444,17,1)z[#z+1]={c(false,'Kill...'),bN(b)}
bB(z)a.bottom(function()a.screen='town'end)end
local function cc()local b=bF();if not b then return end
if b.gone>0 or b.deal.a then a.screen='owner';return end
local k=a.person
bb(b,c(false,'Buying: ')..C.nameOf(b.cid,b.i),c(false,'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
a.wrap(aQ(b),332,444,22,2)d.sum=T(d.sum or 50,1,y(1,k.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(d.sum),448,30,true)local m=k.cash>=15000 and 100 or k.cash>=1500 and 10 or 1
for o=0,2 do local l=m*10^o//1
l=O(l)a.btn(8+o*156,452,152,56,'+'..l,function()d.sum=d.sum+l end)
a.btn(8+o*156,512,152,56,'-'..l,function()d.sum=y(1,d.sum-l)end)end
a.text(16,574,c(false,'You have ')..a.dollars(k.cash),448,17,true)a.btn(8,600,464,68,c(false,'Offer ')..a.dollars(d.sum)..c(false,' for this place'),function()if d.bid(b,d.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function cb()local e=n.S(a.hero);local t=e and n.Cities()[e]if not t or t.ghost then a.screen='map';return end
a.header(c(false,'Notices'),n.title(t)..c(false,' · the plan shows the same'))
local z,V={},C.plan(e)local aD,b8=d.notice(e)for i,j in pairs(aD)do if j~=true then z[#z+1]={i,F(j.h[1]),a.dollars(j.price)}end end
for J,i in ipairs(b8)do local b=d.of(e,i);z[#z+1]={i,C.nameOf(e,i),b and a.dollars(d.price(b))or''}end
for i=1,V.n do if V[i].t=='free'then local b=d.of(e,i);z[#z+1]={i,c(false,'A plot to build on'),a.dollars(b and d.price(b)or C.landPrice(e,i)or 0)}end end
table.sort(z,function(g,E)return g[1]<E[1]end)if#z==0 then a.wrap(c(false,'Nobody sells today. Talk to the owners on the town plan.'),90,444,26)end
local g,E=a.pager(628,#z,9)for m=g,E do local Y=z[m];local q=76+(m-g)*60
a.card(8,q,464,55,function()C.show(e,Y[1])end);a.bold(20,q+7,Y[2],330,18);a.text(20,q+31,c(false,'plan, district ')..O((Y[1]-1)/36)+1,300,15);a.bold(356,q+16,Y[3],106,19)end
a.bottom(a.back)end
function d.reporter(e)local t=n.Cities()[e]if not t or t.ghost or t.class<2 then return nil end
local o=h.j[e]or{g=0,r=0}if(o.v or 0)>u()then return nil end
local b=bi(e,3000,o.g or 0);b.s,b.j,b.craftId,b.slot={},o,15,60
b.r=T(50+O(o.r/2),0,100);b.honest=b.tm==2 or b.tm==3
b.role,b.place,b.trait=c(false,'journalist'),c(false,'The editors'),b.honest and c(false,'writes what is seen')or c(false,'writes what is ordered')return b
end
local b4={{false,'"{n}: the one who returned the umbrella"'},{false,'"The town rests on people like {n}"'},{false,'"{n} feeds the pigeons and, it seems, all of us"'},{false,'"{n} on bread, conscience and the weather"'}}
local bZ={{false,'"Where is the money from, {n}?"'},{false,'"{n} and the shadow on the fence"'},{false,'"Seven questions {n} will not answer"'},{false,'"{n} did not greet the monument yesterday"'}}
local function aE(e,o,an)local k=a.person
local A=F((an and b4 or bZ)[B(4)]):gsub('{n}',k.name)a.Politics.addFame(e,an and 4 or-4)if not an then
if a.Politics.mayorCid==e then a.Politics.changeApproval(e,-3)end
if a.Street.get().rep>=20 then local j=a.Street.get().heat;local aa=n.Cities()[e].country;j[aa]=G(100,(j[aa]or 0)+8)end
end
for J,j in ipairs(a.Serv.list())do if j.c==e then j.r=T(j.r+(an and 4 or-4),5,100)end end
a.log(c(false,'The paper'),A..(an and c(false,'. Fame +4.')or c(false,'. Fame -4.')))h.last={d=u(),s=A}return A
end
local function cf()
local e,k=n.S(a.hero),a.person;local b=e and d.reporter(e)if not b then a.screen=e and'place'or'map';return end
local o=b.j
local function cr()h.j[e]=o end
bb(b,c(false,'journalist of the town paper'),o.r>=25 and c(false,'"Ah, the hero of my column! The tea is hot, so is the news."')or o.r<=-25 and c(false,'"You? Here by yourself? Wait, let me take my notebook."')or c(false,'"Sit down on that pile of papers. No, on yesterday\'s."'))
a.text(16,364,(o.hush or 0)>u()and c(false,'Silent: writes nothing about you.')or(o.paid or 0)>u()and c(false,'Bought: writes good things.')or o.r>=25 and c(false,'Writes of you warmly.')or o.r<=-25 and c(false,'Digs for dirt on you.')or c(false,'Is watching you.'),448,18)
a.text(16,390,c(false,'A word in the paper changes fame, income and police attention.'),448,15)local function aO(cl,a8)return function()if o.day==u()then a.err=c(false,'Enough talk for today.');return end;if ai.spend(cl)then v.tx(function()o.day=u();a8();cr();return true end)end end end
local bh=25+n.Cities()[e].class*20
bB({{c(false,'Have tea · 1 h'),aO(60,function()local l=5+B(5);o.r=G(100,o.r+l);d.line=c(false,'You talked of commas and parted almost friends.')end)},
{c(false,'Talk'),function()ah.openTalk(b)end},{c(false,'Give an interview'),function()if u()-(o.int or-99)<30 then a.err=c(false,'One interview a month.');return end;aO(90,function()o.int=u();d.line=c(false,'Tomorrow in print: ')..aE(e,o,o.r>-25)end)()end},
{c(false,'Bribe · ')..a.dollars(bh),function()if k.cash<bh then a.err=c(false,'Not enough money.');return end;aO(60,function()if b.honest then o.r=y(-100,o.r-35);d.line=c(false,'The envelope was photographed and returned. ')..aE(e,o,false)else k.cash=k.cash-bh;o.paid=u()+120;o.r=y(o.r,20);d.line=c(false,'The envelope went into the drawer with manuscripts. The drawer closed by itself.')end end)()end},
{c(false,'Frighten'),aO(60,function()if a.Odds.hit((a.Odds.scare(e,20+(b.tm==4 and 30 or 0))))then o.hush=u()+180;o.r=G(o.r,-20);d.line=c(false,'For half a year the column will be about the weather.')else o.r=y(-100,o.r-40);d.line=c(false,'The threat was printed. With your name misspelt, on purpose. ')..aE(e,o,false)end end)},
{c(false,'Remove...'),function()h.j[e]=o;bN(b,'j')()end}})a.bottom(a.back)end
local function br(k)for m,A in pairs(h.o)do if not A.g and not A.a and not A.f and not A.m and(A.no or 0)<u()then h.o[m]=nil end end
for m,x in pairs(h.gone)do if x<u()-1 then h.gone[m]=nil end end
for m,x in pairs(h.v)do if x<=u()then h.v[m]=nil;if m==n.S(a.hero)then a.log(c(false,'Town Hall'),c(false,'The Town Hall has a new mayor: ')..W.mayor(n.Cities()[m])..'.')end end end
local e=n.S(a.hero);local b=e and k.alive and d.reporter(e)
if not b then return end
local o=b.j
if ah.findTrust(e,b.name)>=55 and o.r<25 then o.r=25;h.j[e]=o end
if a.Street.get().rep>=25 and B(3)==1 then o.r=y(-100,o.r-3);h.j[e]=o end
if o.r~=0 and(o.hush or 0)<u()and B(6)==1 then
if(o.paid or 0)>u()or o.r>=25 then aE(e,o,true)elseif o.r<=-25 then aE(e,o,false)end end
end
function d.news()if h.last and u()-h.last.d<7 then return c(false,'The paper: ')..h.last.s end end
v.reg('owner',{reset=function()h=as();d.at,d.sum,d.line=nil,nil,nil end,week_end=br,extra=function()return h end,setExtra=function(r)h=as();for m,I in pairs(r or{})do h[m]=I end end,
deal_cards=function(af)local e=n.S(a.hero);local t=e and n.Cities()[e];if not t or t.ghost then return end
af[#af+1]={c(false,'Notices: houses, firms, land'),a.go('ads')}local b=d.reporter(e);if b then af[#af+1]={c(false,'Journalist: ')..b.name,function()d.line=nil;a.screen='press_man'end}end
end,screens={owner=at,bid=cc,ads=cb,press_man=cf},})
end
do
local a=v.V
local O,G,y,w,T=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp
local c,Z=a.L,a.roll
local n,aX,Q,ai=a.World,a.Hero,a.Scene,a.Week
local B=Q.dice
local function F(I)return c(I[1],I[2])end
local function u()return a.elapsed or 0 end
local R={{{false,'A café'},160,26,1,0,{{false,'Pies and tea'},{false,'Workers\' lunches'},{false,'Coffee and cakes'},{false,'A fish day'}},9},{{false,'A barber\'s shop'},90,15,1,0,{{false,'Short cuts'},{false,'Curls'},{false,'A shave and the news'},{false,'As in the magazine'}},2},
{{false,'A hotel'},700,92,2,0,{{false,'Cheap and clean'},{false,'Family rooms'},{false,'Rooms with a view'},{false,'For business guests'}},9},{{false,'A cinema'},900,120,2,1908,{{false,'A comedy'},{false,'A tearful drama'},{false,'Spies'},{false,'A fairy tale'}},23},
{{false,'Your own newspaper'},520,70,2,0,{{false,'Town news'},{false,'A serial novel'},{false,'Prices and notices'},{false,'Satire'}},15},{{false,'Haulage'},600,80,1,0,{{false,'Furniture and moving'},{false,'Morning milk'},{false,'Timber and brick'},{false,'Mail and parcels'}},19},
{{false,'A farm'},350,48,1,0,{{false,'Potatoes and onions'},{false,'Milk and cheese'},{false,'Apples and honey'},{false,'Flowers'}},8},{{false,'A restaurant'},1100,142,3,0,{{false,'Sea menu'},{false,'Old cooking'},{false,'Music and dancing'},{false,'Business lunches'}},20},
{{false,'A bakery'},140,23,1,0,{{false,'Black bread'},{false,'Buns'},{false,'Cakes to order'},{false,'Meat pie'}},20},{{false,'A coffee house'},240,37,2,0,{{false,'Strong and fast'},{false,'With milk and a paper'},{false,'Coffee and chess'},{false,'Hot chocolate'}},20},
{{false,'A shop'},320,45,1,0,{{false,'Bread, salt, matches'},{false,'Clothes and shoes'},{false,'Everything for the home'},{false,'Gifts and sweets'}},9},{{false,'A business centre'},1900,225,3,1925,{{false,'Lawyers and notaries'},{false,'Insurance societies'},{false,'Engineers and draughtsmen'},{false,'Small firms, a room each'}},11},
}local h={l={}}local d={}a.Serv=d
d.KIND=R
function d.list()return h.l end
local function aC(j,f)return(Z(j.c*13+j.k*7,861+a.year*12+a.current(),4)+f*(j.c%2==0 and 1 or 3))%4 end
local function bP(j)local l=0;for J,r in ipairs(h.l)do if r~=j and r.k==j.k and r.c~=j.c then l=l+1 end end;return l end
function d.cost(j)return w(R[j.k][2]*0.6*j.v)end
function d.week(j,cx)local x,t=R[j.k],n.Cities()[j.c]local aH=G(1.5,0.55+t.class*0.17+((t.d and t.d.care or 5)-5)*0.03)local cm=a.Civic.econState(t).id
if cm=='decline'then aH=aH*0.7 end
if a.Past and a.Past.ruinLevel(j.c)>20 then aH=aH*0.45 end
local ck=({0.6,0.9,1.15,1.4})[aC(j,j.o)+1]*(1-G(5,j.same or 0)*0.07)local cs=j.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local K=x[3]*0.85*(0.75+j.v*0.25)*aH*ck*cs*(0.4+j.r/100)*(1+G(4,bP(j))*0.12)*(1+aX.craftLevel(a.person,x[7])/400)
if not cx then K=K*(80+B(40))/100 end
local ab=x[3]*0.7*(0.8+j.v*0.2)+(j.m and 6+x[3]*0.1 or 0)if a.Block.has(j.c)then ab=ab*0.85 end
return w(K),w(ab)end
function d.open(m,bH)local k,e=a.person,bH or n.S(a.hero);local x=R[m];local t=n.Cities()[e]
if t.class<x[4]then a.err=c(false,'Too few people here. A bigger town is needed.');return false end
for J,j in ipairs(h.l)do if j.c==e and j.k==m then a.err=c(false,'You already have one here.');return false end end
if#h.l>=30 then a.err=c(false,'Thirty houses are an empire already.');return false end
if k.cash<x[2]then a.err=c(false,'You are short of ')..a.dollars(x[2]-k.cash)..'.';return false end
return v.tx(function()k.cash=k.cash-x[2];h.l[#h.l+1]={k=m,c=e,v=1,r=40,o=1,same=0,y=a.year,m=bH and true or nil}
a.log(c(false,'Business'),F(x[1])..', '..n.title(t)..c(false,': the doors are open.'));if a.Past then a.Past.add(F(x[1])..c(false,': your own business in ')..n.title(t)..'.')end
h.i=#h.l;return true
end)end
function d.stand(j)
local k=a.person
if n.S(a.hero)~=j.c then a.err=c(false,'The house is in ')..n.title(n.Cities()[j.c])..'.';return false end
if j.day==u()then a.err=c(false,'You have been here today.');return false end
if k.energy<20 then a.err=c(false,'No strength to smile.');return false end
if not ai.spend(120)then return false end
return v.tx(function()j.day=u();k.energy=k.energy-12;j.r=G(100,j.r+3)local E=1;for f=2,4 do if aC(j,f)>aC(j,E)then E=f end end
j.hint={m=a.year*12+a.current(),o=E}a.err=c(false,'You talked to people. This month they all want one thing: ')..a.lower(F(R[j.k][6][E]))..'.'
return true
end)end
local function ca()return h.l[h.who or 1]end
local function cq(l)local j=ca();if j then j.r=T(j.r+l,5,100)end end
Q.ext.hrep=function(J,I)cq(I);return c(false,'The good name of the house ')..(I>0 and'+'or'')..I..'.'end
Q.add({sv_rat={t={false,'A guest with a tail'},x={false,'A mouse sits in the middle of the room washing its paws. The public pretends it was your idea.'},o={
{{false,'Give it a name and a place'},{hrep=6,mood=8},{false,'Her name is Clara. People come to see her.'}},{{false,'Send for a cat · $3'},{cash=-3,hrep=3},{false,'The cat sat down by the mouse. Now there are two of them.'}}}},
sv_debt={t={false,'On credit'},x={false,'An old teacher has paid "tomorrow" for three months. He writes it all down and has never been wrong.'},o={{{false,'Tear up the bill'},{hrep=8,cash=-6,honor=1},{false,'Next morning his whole old class came to you. The class of thirty years ago.'}},{{false,'Ask him to pay'},{cash=6,hrep=-5},{false,'He paid in coins, in a neat pile, exactly.'}}}},
sv_insp={t={false,'An inspection'},x={false,'The inspector ran a finger along the shelf, looked at the finger, then at you. The finger is clean. The inspector is upset.'},o={
{{false,'Treat the inspector on the house'},{hrep=2,dirt=2},{false,'The word "exemplary" appeared in the report.'}},{{false,'Wait till the end'},{stress=6,hrep=5},{false,'One wrong comma was found on the sign. It was corrected before witnesses.'}}}},
sv_star={t={false,'A celebrity'},x={false,'A famous singer came in, sat in the corner and asked to let nobody in. Forty people stand at the door.'},o={
{{false,'Close the doors'},{hrep=10,mood=6},{false,'She signed the wall. The wall is no longer washed.'}},{{false,'Let them in for a dollar each'},{cash=40,hrep=-10},{false,'She left through the kitchen and sang a song about it.'}}}},
sv_flood={t={false,'The pipe'},x={false,'A pipe burst. Water to the ankles, the guests lifted their feet and carry on.'},o={{{false,'Call a plumber · $12'},{cash=-12,hrep=3},{false,'The plumber fixed it and stayed till closing.'}},{{false,'Fix it yourself'},{energy=-18,skl=1,hrep=-2},{false,'The leak was found. Then a second one.'}}}},
sv_rival={t={false,'A rival'},x={false,'Exactly the same house opened across the street. Even the curtains match. The owner waves to you.'},o={{{false,'Wave back and be better'},{energy=-12,hrep=7},{false,'In a month he came to you as a guest and liked it.'}},{{false,'Cut the price'},{cash=-15,hrep=3},{false,'So did he. The town had a splendid month.'}}}},
sv_wed={t={false,'A wedding'},x={false,'They ask you to host a wedding for a hundred. Tomorrow. The bride has chosen where to cry.'},o={{{false,'Take it on'},{cash=32,energy=-25,hrep=6},{false,'Everybody cried, the cook too. The onions were praised.'}},{{false,'Decline with good wishes'},{hrep=-1,stress=-2},{false,'They hung your card where all could see it.'}}}},
})local bv={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function br(k,U)if not k.alive then return end
local M=0
for m=#h.l,1,-1 do local j=h.l[m]local g,E=d.week(j);j.last=g-E;M=M+g-E
j.same=(j.was==j.o)and G(5,(j.same or 0)+0.5)or 0;j.was=j.o
local az=aC(j,j.o)j.r=T(j.r+({-2,0,1,2})[az+1],5,(n.S(a.hero)==j.c or j.m)and 100 or y(45,j.r-2))if j.m and j.r<80 and B(3)==1 then local ar=1;for f=2,4 do if aC(j,f)>aC(j,ar)then ar=f end end;if B(3)>1 then j.o=ar end end
end
if M>250 then M=M-w((M-250)*0.35)end
h.sum=M
if M>=0 then k.cash=k.cash+M;if U and M>0 then U.earned=(U.earned or 0)+M end
else
local aS=-M
if k.cash>=aS then k.cash=k.cash-aS
else k.cash=0;local N=1;for m,j in ipairs(h.l)do if(j.last or 0)<(h.l[N].last or 0)then N=m end end
local j=table.remove(h.l,N);local A=F(R[j.k][1])..', '..n.title(n.Cities()[j.c])..c(false,': nothing to pay with, the house has closed.');a.log(c(false,'Business'),A);if U then U.stopReason=A end end
end
if a.noEvents or Q.q[1]or u()<(h.next or 0)then return end
for m,j in ipairs(h.l)do if j.c==n.S(a.hero)and B(4)==1 then h.who=m;h.next=u()+28;Q.push(bv[B(#bv)],{c=j.c});return end end
end
local function cd()local k,ao=a.person,h.net
a.header(F(R[ao][1])..c(false,': the chain'),c(false,'branches all over the country'))
a.btn(8,76,464,50,c(false,'Another kind of house'),function()local l={};for J,r in ipairs(h.l)do l[r.k]=(l[r.k]or 0)+1 end;for o=1,#R do local m=(ao+o-1)%#R+1;if(l[m]or 0)>=2 then h.net=m;a.page=1;return end end end)a.text(16,136,c(false,'A manager runs it from the first day.'),448,17)
local z,bc={},n.C(a.hero)for D,t in ipairs(n.Cities())do if not t.ghost and t.country==bc and t.class>=R[ao][4]then local bJ;for J,r in ipairs(h.l)do if r.c==D and r.k==ao then bJ=true end end;if not bJ then z[#z+1]=D end end end
local g,E=a.pager(628,#z,7)
if#z==0 then a.wrap(c(false,'You are everywhere in this country. Abroad is left.'),180,444,26)end
for b=g,E do local D=z[b];local t=n.Cities()[D];local q=166+(b-g)*64
a.btn(8,q,464,58,n.title(t)..' · '..a.Civic.econState(t).tag..' · '..a.dollars(R[ao][2]),function()a.confirm(c(false,'Open a branch?'),F(R[ao][1])..', '..n.title(t)..'. '..a.dollars(R[ao][2])..'.',function()d.open(ao,D);h.i=nil end,c(false,'Open'))end)end
a.bottom(function()h.far=nil end)end
local function at()if h.far and h.net then return cd()end
local k,e=a.person,n.S(a.hero);local t=e and n.Cities()[e]if t and t.ghost then e=nil end
a.header(c(false,'Houses for people'),c(false,'restaurants, shops, cinemas, offices'))
a.bold(16,84,c(false,'A week gives: ')..a.dollars(h.sum or 0),448,20)a.text(16,114,c(false,'Every month the town wants something else. Ask.'),448,18)a.tabs({c(false,'Mine'),c(false,'Open')})
local j=h.i and h.l[h.i]if a.filter==1 and j then
local x=R[j.k];local g,E=d.week(j,true)a.bold(16,210,F(x[1])..', '..n.title(n.Cities()[j.c]),448,21)a.bar(240,c(false,'Good name'),j.r,100)a.text(16,268,c(false,'Expected this week ')..a.dollars(g)..c(false,', costs ')..a.dollars(E)..(j.last and c(false,', last ')..a.dollars(j.last)or''),448,17)
a.bold(16,298,c(false,'What to offer people:'),448,18)for f=1,4 do local aQ=j.hint and j.hint.m==a.year*12+a.current()and j.hint.o==f
a.btn(8,324+(f-1)*52,464,47,(j.o==f and'● 'or'○ ')..F(x[6][f])..(aQ and c(false,' · wanted now')or''),function()v.tx(function()j.o=f;return true end)end)end
a.btn(8,536,464,50,c(false,'Spend time with people · 2 h'),function()d.stand(j)end)a.btn(8,591,228,46,j.v>=4 and c(false,'No room to grow')or c(false,'Expand · ')..a.dollars(d.cost(j)),function()if j.v>=4 then return end;if k.cash<d.cost(j)then a.err=c(false,'Not enough money.');return end
v.tx(function()k.cash=k.cash-d.cost(j);j.v=j.v+1;return true end)end)a.btn(244,591,228,46,j.m and c(false,'Dismiss the manager')or c(false,'Hire a manager'),function()v.tx(function()j.m=not j.m or nil;return true end)end)local bl=w(R[j.k][2]*(0.35+j.v*0.2)*(0.5+j.r/150))
a.btn(8,641,464,42,c(false,'Sell · ')..a.dollars(bl),function()a.confirm(c(false,'Sell the house?'),F(x[1])..'. '..c(false,'They offer ')..a.dollars(bl)..'.',function()v.tx(function()k.cash=k.cash+bl;table.remove(h.l,h.i);h.i=nil;return true end)end,c(false,'Sell'))end)
a.bottom(function()h.i=nil end);return
end
if a.filter==1 then
if#h.l==0 then a.wrap(c(false,'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'),220,444,26)end
local l={};for J,r in ipairs(h.l)do l[r.k]=(l[r.k]or 0)+1;if l[r.k]==2 then h.net=h.net and l[h.net]and l[h.net]>=2 and h.net or r.k end end
local g,E=a.pager(628,#h.l,6)if next(l)and h.net and(l[h.net]or 0)>=2 then a.btn(8,562,464,54,c(false,'Chain: open in another town'),function()h.far=true;a.page=1 end)end
for m=g,E do local r=h.l[m];local q=208+(m-g)*58
a.card(8,q,464,53,function()h.i=m end)a.bold(20,q+5,F(R[r.k][1])..', '..n.title(n.Cities()[r.c]),440,18);a.text(20,q+29,c(false,'name ')..r.r..c(false,' · week ')..a.dollars(r.last or 0)..(bP(r)>0 and c(false,' · chain')or''),440,16)end
elseif not e then a.wrap(c(false,'Open where there are people.'),220,444,26)else
local q,z=208,{}for m,x in ipairs(R)do if a.year>=x[5]then z[#z+1]=m end end
local g,E=a.pager(628,#z,6)for b=g,E do local m=z[b];local x=R[m];do
a.btn(8,q,464,56,F(x[1])..' · '..a.dollars(x[2])..(t.class<x[4]and c(false,' · needs a bigger town')or c(false,' · up to ')..a.dollars(x[3])..c(false,'/wk')),function()if t.class<x[4]then d.open(m);return end
a.confirm(c(false,'Open: ')..F(x[1])..'?',n.title(t)..'. '..c(false,'Price ')..a.dollars(x[2])..c(false,'. Without the owner or a manager the good name melts.'),function()if d.open(m)then a.filter=1 end end,c(false,'Open'))
end);q=q+62 end end
end
a.bottom(a.back)end
v.reg('serv',{reset=function()h={l={}}end,week_end=br,extra=function()return h end,setExtra=function(r)h=r or{};h.l=h.l or{}end,deal_cards=function(af)af[#af+1]={#h.l>0 and c(false,'Houses: ')..#h.l..c(false,' · week ')..a.dollars(h.sum or 0)or c(false,'Open a café, a hotel, a cinema, a farm'),function()h.i,h.far=nil,nil;a.open('serv',#h.l>0 and 1 or 2)end}end,
screens={serv=at},})
end
