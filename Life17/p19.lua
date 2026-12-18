return{[1]=function(b,g,F,a,O,a5,Q,av,ax,E)
return function()local i=a5();if not i then return end
if i.gone>0 or i.deal.a then a.screen='owner';return end
local j=a.person
av(i,b(-8765)..F.nameOf(i.cid,i.i),b(-8766))
a.wrap(ax(i),332,444,22,2)g.sum=O(g.sum or 50,1,E(1,j.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(g.sum),448,30,true)local v=j.cash>=15000 and 100 or j.cash>=1500 and 10 or 1
for x=0,2 do local l=v*10^x//1
l=Q(l)a.btn(8+x*156,452,152,56,'+'..l,function()g.sum=g.sum+l end)
a.btn(8+x*156,512,152,56,'-'..l,function()g.sum=E(1,g.sum-l)end)end
a.text(16,574,b(-8767)..a.dollars(j.cash),448,17,true)a.btn(8,600,464,68,b(-8768)..a.dollars(g.sum)..b(-8769),function()if g.bid(i,g.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
end,
[2]=function(b,g,y,F,a,k)
return function()local e=k.S(a.hero);local r=e and k.Cities()[e]if not r or r.ghost then a.screen='map';return end
a.header(b(-8770),k.title(r)..b(-8771))
local B,W={},F.plan(e)local bv,a1=g.notice(e)for w,h in pairs(bv)do if h~=true then B[#B+1]={w,y(h.h[1]),a.dollars(h.price)}end end
for V,w in ipairs(a1)do local i=g.of(e,w);B[#B+1]={w,F.nameOf(e,w),i and a.dollars(g.price(i))or''}end
for w=1,W.n do if W[w].t=='free'then local i=g.of(e,w);B[#B+1]={w,b(-8772),a.dollars(i and g.price(i)or F.landPrice(e,w)or 0)}end end
table.sort(B,function(z,G)return z[1]<G[1]end)if#B==0 then a.wrap(b(-8773),90,444,26)end
local z,G=a.pager(628,#B,9)for v=z,G do local t=B[v];local c=76+(v-z)*60
a.card(8,c,464,55,function()F.show(e,t[1])end);a.bold(20,c+7,t[2],330,18);a.text(20,c+31,b(-8774)..a.Ward.name(e,a.Ward.of(t[1])),300,15);a.bold(356,c+16,t[3],106,19)end
a.bottom(a.back)end
end,
[3]=function(aR,b,aX,o,y,a,k,O,J,K,u)
return function(e,x,af)local j=a.person
local f=y((af and aX or aR)[J(4)]):gsub('{n}',j.name)a.Politics.addFame(e,af and 4 or-4)if not af then
if a.Politics.mayorCid==e then a.Politics.changeApproval(e,-3)end
if a.Street.get().rep>=20 then local h=a.Street.get().heat;local D=k.Cities()[e].country;h[D]=K(100,(h[D]or 0)+8)end
end
for V,h in ipairs(a.Serv.list())do if h.c==e then h.r=O(h.r+(af and 4 or-4),5,100)end end
a.log(b(-8739),f..(af and b(-8787)or b(-8788)))o.last={d=u(),s=f}return f
end
end,
[4]=function(A,b,g,o,aY,a,k,ap,aq,a2,J,av,bc,E,K,u)
return function()
local e,j=k.S(a.hero),a.person;local i=e and g.reporter(e)if not i then a.screen=e and'place'or'map';return end
local x=i.j
local function bp()o.j[e]=x end
av(i,b(-8789),x.r>=25 and b(-8790)or x.r<=-25 and b(-8791)or b(-8792))
a.text(16,364,(x.hush or 0)>u()and b(-8793)or(x.paid or 0)>u()and b(-8794)or x.r>=25 and b(-8795)or x.r<=-25 and b(-8796)or b(-8797),448,18)
a.text(16,390,b(-8798),448,15)local function aj(bi,ba)return function()if x.day==u()then a.err=b(-8799);return end;if ap.spend(bi)then A.tx(function()x.day=u();ba();bp();return true end)end end end
local ah=25+k.Cities()[e].class*20
a2({{b(-8800),aj(60,function()local l=5+J(5);x.r=K(100,x.r+l);g.line=b(-8801)end)},
{b(-8802),function()aY.openTalk(i)end},{b(-8803),function()if u()-(x.int or-99)<30 then a.err=b(-8804);return end;aj(90,function()x.int=u();g.line=b(-8805)..aq(e,x,x.r>-25)end)()end},
{b(-8806)..a.dollars(ah),function()if j.cash<ah then a.err=b(-1071);return end;aj(60,function()if i.honest then x.r=E(-100,x.r-35);g.line=b(-8807)..aq(e,x,false)else j.cash=j.cash-ah;x.paid=u()+120;x.r=E(x.r,20);g.line=b(-8808)end end)()end},
{b(-8809),aj(60,function()if a.Odds.hit((a.Odds.scare(e,20+(i.tm==4 and 30 or 0))))then x.hush=u()+180;x.r=K(x.r,-20);g.line=b(-8810)else x.r=E(-100,x.r-40);g.line=b(-8811)..aq(e,x,false)end end)},
{b(-8812),function()o.j[e]=x;bc(i,'j')()end}})a.bottom(a.back)end
end,
[5]=function(m,aG,F,k,O,E,aM,K,N)
return function(e,d)local W=F.plan(e)local n=aM[e..':'..d]if n and n.plan==W then return n end
n={plan=W,houses=0,works=0,land=0,police=false,smoke=0,green=0}aM[e..':'..d]=n
local U,l,al=0,0,0
for w=(d-1)*aG+1,K(W.n,d*aG)do
local s=W[w]local i=s.t=='own'and s.o
local v=s.t=='obj'and s.open and s.k or i and i.k=='m'and not i.w and(tonumber(i.s)or i.s)or s.t
if s.t=='house'then n.houses=n.houses+1;U=U+(s.c or 5);l=l+1
elseif s.t=='obj'then n.works=n.works+1;U=U+(s.open and F.grade(e,s.k,s.u)or 2);l=l+1
elseif s.t=='ruin'then al=al+1;n.land=n.land+1;U=U+1.5;l=l+0.5
elseif s.t=='free'or s.t=='wood'or s.t=='field'or i and(i.k=='lot'and(not i.b or i.b~='house'and i.b~='bld')or i.k=='clear')then n.land=n.land+1
else n.works=n.works+1 end
if v==4 then n.police=true elseif v==13 or v==15 or v==18 then n.smoke=n.smoke+1 elseif v=='park'or v=='sq'or v==12 or v==9 then n.green=n.green+1 end
if i and i.k=='shop'then n.smoke=n.smoke+1 end
end
n.cond=O(N(U/E(1,l)),1,10)n.wealth=O(m.base(e,d)+K(1,n.green)-(n.smoke>=3 and 1 or 0)-(al>=12 and 2 or al>=8 and 1 or 0),1,10)local r=k.Cities()[e]n.safe=O(N((r.d and r.d.safe or 5)+(n.wealth-5)*0.5+(n.police and 1 or 0)),1,10)
return n
end
end,
[6]=function(m,a,k)
return function(p,d)local e=p.cid
local r=k.Cities()[e]local n=m.info(e,d or m.firm(p))local ad=a.Street and a.Street.get()or{cop={},turf={}}
local P=a.Power
return a.Odds.calc(8,{{(n.wealth-5)*3,n.wealth>5 and{'2AE','2AE'}or{'2AF','2AF'}},{((r.d and r.d.safe or 5)-5)*2,{'0aC','0aC'}},{(P.law(e)-5)*0.8,P.law(e)>5 and{'2AG','2AG'}or{'2AH','2AH'}},
{n.police and 6 or 0,{'2AI','2AI'}},{a.Street and a.Street.heat(e)/6 or 0,{'0aD','0aD'}},{P.paid(e)and-12 or 0,{'2AJ','2AJ'}},{P.roofed(e)and-9 or 0,{'2AK','2AK'}},
{-(ad.turf[e]or 0)/12,{'2AL','2AL'}},{((p.level or 1)-1)*2,{'2AM','2AM'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
end,
[7]=function(S,m,b,a,k,a9)
return function()
local i=m.pick
local p=i and i.id and a9()local aw=k.S(a.hero)local e=p and p.cid or aw
local r=e and k.Cities()[e]if not i or i.id and not p or not r or r.ghost then a.screen='business';return end
local L=S.FORMATS[p and p.fmt or i.fmt]local ar=p and m.firm(p)a.header(p and b(-8857)or b(-8858),(p and p.name or b(L[2],L[3])..' · '..a.dollars(L[4]+S.start(L[1])))..' · '..k.title(r))
local l,c=m.count(e),76
for d=1,l do
local n=m.info(e,d)local aC,aQ=m.raid(p or{cid=e,level=1},d)a.card(8,c,464,88,function()if not p then
a.confirm(b(-8859),b(L[2],L[3])..', '..m.name(e,d)..'. '..b(-8860)..aC..b(-8861)..a.dollars(L[4]+S.start(L[1]))..'.',function()
local R,t=m.open(e,i.fmt,d)if R then a.open('business',1)else a.err=t end
end,b(-1268))elseif d==ar then a.err=b(-8862)elseif aw~=e then a.err=b(-8863)
else a.confirm(b(-8864),m.name(e,d)..b(-8865)..aC..b(-8866)..a.dollars(m.moveCost(p))..'.',function()local R,t=m.move(p,d);if not R then a.err=a.err or t end end,b(-8867))end
end)if d==ar then a.ink(8,c+6,6,76)end
a.bold(22,c+7,m.name(e,d)..(l>1 and d>1 and' · '..m.kind(d)or'')..(d==ar and b(-8868)or''),330,20)a.bold(360,c+5,aC..'%',102,26,true)a.text(22,c+35,b(-8869)..n.wealth..b(-8870)..n.cond..b(-8871)..n.safe,440,17)
a.text(22,c+60,#aQ>0 and a.Odds.why(aQ,3)or'',440,16)c=c+94
end
c=c+6
local P=a.Power
local bh=a.Politics.mayorCid==e
if aw==e then
a.btn(8,c,464,54,b(-6202)..(P.paid(e)and b(-6203)or P.knownChief(e)==false and b(-6204)or b(-6205)),function()P.go({k='chief',back='shady'})end)
if not bh then a.btn(8,c+60,464,54,b(-912)..(P.roofed(e)and b(-8872)..P.roofed(e)or P.known(e)==false and b(-6204)or b(-6205)),function()P.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b(-8873),c,444,22,3)end
a.bottom(function()if p then a.open('business',1)else a.open('business',3)end end)
end
end,
[8]=function(b,F,a)
return function(e,w,s,ak)local f
if s.t=='obj'then
if not s.open then f=b(-2985)else local M=F.grade(e,s.k,s.u);f=b(-416)..F.word(M)..', '..M..'/10'end
elseif s.t=='house'then f=b(-416)..F.word(s.c or 5)..', '..(s.c or 5)..'/10'elseif s.t=='own'then f=s.o.w and b(-8874)..s.o.w or s.o.k=='m'and b(-8875)or b(-8876)
else f=s.t~='hall'and s.t~='park'and s.t~='church'and b(-8877)or b(-8878)end
if ak[w]then f=f..b(-8879)end
local i=s.t~='own'and a.Owner.of(e,w)if i and not i.town then f=f..' · '..i.name end
return f
end
end,
[9]=function(m,b,F,a,k,bf)
return function()local e=F.cid or k.S(a.hero)local r=e and k.Cities()[e]if not r then a.screen='map';return end
F.settle(e)local l=m.count(e)a.header(k.title(r)..b(-8880),b(-8881))
local aN={}for d=1,l do aN[d]=m.name(e,d)end
a.tabs(aN)local d=a.filter
F.d=d
if r.ghost then a.wrap(b(-2963),212,444,26);a.bottom(a.go('town'));return end
local n=m.info(e,d)a.bold(16,212,b(-8882)..m.word(n.wealth)..(l>1 and', '..m.kind(d)or''),290,19)
a.btn(312,206,160,42,b(-8883),function()a.open('town_sum',1)end)a.bar(246,b(-8884),n.wealth);a.bar(272,b(-8885),n.cond);a.bar(298,b(-4914),n.safe)a.text(16,327,b(-8886)..n.houses..b(-8887)..n.works..b(-8888)..n.land,448,16)
local B=m.list(e,d)local W,ak=F.plan(e),{}if e==k.S(a.hero)then ak=a.Owner.notice(e)end
local z,G=a.pager(718,#B,6)for v=z,G do
local w=B[v].i
local c=352+(v-z)*60
a.card(8,c,464,55,function()F.show(e,w);F.back=nil end)a.bold(18,c+6,F.nameOf(e,w),420,19)
a.text(18,c+31,bf(e,w,W[w],ak),420,16)a.bold(446,c+12,'›',22,26)end
a.bottom(a.go('town'))end
end,
[10]=function(ae,H,a,k,J,K,aA,N,am)
return function(h,bu)local d,r=H[h.k],k.Cities()[h.c]local ag=K(1.5,0.55+r.class*0.17+((r.d and r.d.care or 5)-5)*0.03)local bj=a.Civic.econState(r).id
if bj=='decline'then ag=ag*0.7 end
if a.Past and a.Past.ruinLevel(h.c)>20 then ag=ag*0.45 end
local be=({0.6,0.9,1.15,1.4})[am(h,h.o)+1]*(1-K(5,h.same or 0)*0.07)local bs=h.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local au=d[3]*0.85*(0.75+h.v*0.25)*ag*be*bs*(0.4+h.r/100)*(1+K(4,aA(h))*0.12)*(1+ae.craftLevel(a.person,d[7])/400)
if not bu then au=au*(80+J(40))/100 end
local aB=d[3]*0.7*(0.8+h.v*0.2)+(h.m and 6+d[3]*0.1 or 0)if a.Block.has(h.c)then aB=aB*0.85 end
return N(au),N(aB)end
end,
[11]=function(A,H,b,o,y,a,k)
return function(v,aI)local j,e=a.person,aI or k.S(a.hero);local d=H[v];local r=k.Cities()[e]
if r.class<d[4]then a.err=b(-8953);return false end
for V,h in ipairs(o.l)do if h.c==e and h.k==v then a.err=b(-8954);return false end end
if#o.l>=30 then a.err=b(-8955);return false end
if j.cash<d[2]then a.err=b(-1273)..a.dollars(d[2]-j.cash)..'.';return false end
return A.tx(function()j.cash=j.cash-d[2];o.l[#o.l+1]={k=v,c=e,v=1,r=40,o=1,same=0,y=a.year,m=aI and true or nil}
a.log(b(-8956),y(d[1])..', '..k.title(r)..b(-8957));if a.Past then a.Past.add(y(d[1])..b(-8958)..k.title(r)..'.')end
o.i=#o.l;return true
end)end
end,
[12]=function(A,H,b,y,a,k,ap,K,u,am)
return function(h)
local j=a.person
if k.S(a.hero)~=h.c then a.err=b(-8959)..k.title(k.Cities()[h.c])..'.';return false end
if h.day==u()then a.err=b(-8960);return false end
if j.energy<20 then a.err=b(-8961);return false end
if not ap.spend(120)then return false end
return A.tx(function()h.day=u();j.energy=j.energy-12;h.r=K(100,h.r+3)local G=1;for s=2,4 do if am(h,s)>am(h,G)then G=s end end
h.hint={m=a.year*12+a.current(),o=G}a.err=b(-8962)..a.lower(y(H[h.k][6][G]))..'.'
return true
end)end
end,
[13]=function(H,b,g,o,y,a,k)
return function()local j,_=a.person,o.net
a.header(y(H[_][1])..b(-9006),b(-9007))
a.btn(8,76,464,50,b(-9008),function()local l={};for V,I in ipairs(o.l)do l[I.k]=(l[I.k]or 0)+1 end;for x=1,#H do local v=(_+x-1)%#H+1;if(l[v]or 0)>=2 then o.net=v;a.page=1;return end end end)a.text(16,136,b(-9009),448,17)
local B,bd={},k.C(a.hero)for Y,r in ipairs(k.Cities())do if not r.ghost and r.country==bd and r.class>=H[_][4]then local aJ;for V,I in ipairs(o.l)do if I.c==Y and I.k==_ then aJ=true end end;if not aJ then B[#B+1]=Y end end end
local z,G=a.pager(628,#B,7)
if#B==0 then a.wrap(b(-9010),180,444,26)end
for i=z,G do local Y=B[i];local r=k.Cities()[Y];local c=166+(i-z)*64
a.btn(8,c,464,58,k.title(r)..' · '..a.Civic.econState(r).tag..' · '..a.dollars(H[_][2]),function()a.confirm(b(-9011),y(H[_][1])..', '..k.title(r)..'. '..a.dollars(H[_][2])..'.',function()g.open(_,Y);o.i=nil end,b(-1268))end)end
a.bottom(function()o.far=nil end)end
end,
[14]=function(A,H,b,g,o,y,a,k,a7,aA,N)
return function()if o.far and o.net then return a7()end
local j,e=a.person,k.S(a.hero);local r=e and k.Cities()[e]if r and r.ghost then e=nil end
a.header(b(-9012),b(-9013))
a.bold(16,84,b(-6188)..a.dollars(o.sum or 0),448,20)a.text(16,114,b(-9014),448,18)a.tabs({b(-8544),b(-1268)})
local h=o.i and o.l[o.i]if a.filter==1 and h then
local d=H[h.k];local z,G=g.week(h,true)a.bold(16,210,y(d[1])..', '..k.title(k.Cities()[h.c]),448,21)a.bar(240,b(-9015),h.r,100)a.text(16,268,b(-9016)..a.dollars(z)..b(-9017)..a.dollars(G)..(h.last and b(-9018)..a.dollars(h.last)or''),448,17)
a.bold(16,298,b(-9019),448,18)for s=1,4 do local ax=h.hint and h.hint.m==a.year*12+a.current()and h.hint.o==s
a.btn(8,324+(s-1)*52,464,47,(h.o==s and'● 'or'○ ')..y(d[6][s])..(ax and b(-9020)or''),function()A.tx(function()h.o=s;return true end)end)end
a.btn(8,536,464,50,b(-9021),function()g.stand(h)end)a.btn(8,591,228,46,h.v>=4 and b(-9022)or b(-9023)..a.dollars(g.cost(h)),function()if h.v>=4 then return end;if j.cash<g.cost(h)then a.err=b(-1071);return end
A.tx(function()j.cash=j.cash-g.cost(h);h.v=h.v+1;return true end)end)a.btn(244,591,228,46,h.m and b(-9024)or b(-9025),function()A.tx(function()h.m=not h.m or nil;return true end)end)local aD=N(H[h.k][2]*(0.35+h.v*0.2)*(0.5+h.r/150))
a.btn(8,641,464,42,b(-8659)..a.dollars(aD),function()a.confirm(b(-9026),y(d[1])..'. '..b(-9027)..a.dollars(aD)..'.',function()A.tx(function()j.cash=j.cash+aD;table.remove(o.l,o.i);o.i=nil;return true end)end,b(-849))end)
a.bottom(function()o.i=nil end);return
end
if a.filter==1 then
if#o.l==0 then a.wrap(b(-9028),220,444,26)end
local l={};for V,I in ipairs(o.l)do l[I.k]=(l[I.k]or 0)+1;if l[I.k]==2 then o.net=o.net and l[o.net]and l[o.net]>=2 and o.net or I.k end end
local z,G=a.pager(628,#o.l,6)if next(l)and o.net and(l[o.net]or 0)>=2 then a.btn(8,562,464,54,b(-9029),function()o.far=true;a.page=1 end)end
for v=z,G do local I=o.l[v];local c=208+(v-z)*58
a.card(8,c,464,53,function()o.i=v end)a.bold(20,c+5,y(H[I.k][1])..', '..k.title(k.Cities()[I.c]),440,18);a.text(20,c+29,b(-9030)..I.r..b(-9031)..a.dollars(I.last or 0)..(aA(I)>0 and b(-9032)or''),440,16)end
elseif not e then a.wrap(b(-9033),220,444,26)else
local c,B=208,{}for v,d in ipairs(H)do if a.year>=d[5]then B[#B+1]=v end end
local z,G=a.pager(628,#B,6)for i=z,G do local v=B[i];local d=H[v];do
a.btn(8,c,464,56,y(d[1])..' · '..a.dollars(d[2])..(r.class<d[4]and b(-9034)or b(-6183)..a.dollars(d[3])..b(-369)),function()if r.class<d[4]then g.open(v);return end
a.confirm(b(-1264)..y(d[1])..'?',k.title(r)..'. '..b(-1265)..a.dollars(d[2])..b(-9035),function()if g.open(v)then a.filter=1 end end,b(-1268))
end);c=c+62 end end
end
a.bottom(a.back)end
end,
[15]=function(T,b,C,y,a,aH,a3,Q,E,bk,u,N)
return function()local t=T.e;if not t then a.screen='deals';return end
a.header(b(-9311),bk(t))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=t.n,cid=t.c,fem=t.f,age=T.age(t)})a.bold(136,74,t.n,330,22);a.wrapAt(a3(T.title(t))..', '..T.age(t)..b(-994),136,102,330,21,2)
a.text(136,148,b(-9344)..t.h..'/100',160,18);a.text(300,148,b(-9345)..t.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,Q(t.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,Q(t.d*1.5),12)local c=a.wrap(C.say(aH[t.why]or aH.blood,{f=t.f,n=t.n}),202,444,22,2)+4
if T.say then c=a.wrap(T.say,c,444,22,4)+6
else for v=#t.hist,E(1,#t.hist-2),-1 do a.bold(16,c,tostring(t.hist[v][1]),56,17);a.text(78,c,t.hist[v][2],384,17);c=c+23 end end
if t.st then a.bottom(a.go('deals'));return end
c=E(c+6,330)if(t.away or 0)>u()then a.wrap(b(-9346)..(a.year+Q((t.away-u())/365))..b(-9347),c,444,24);a.bottom(a.go('deals'));return end
if not T.ready()then a.text(16,c,b(-9348).. 28-u()+t.did,448,18);a.bottom(function()T.say=nil;a.screen='deals'end);return end
a.text(16,c,b(-9349),448,18);c=c+26
for w,d in ipairs(T.DO)do
local aL=t.d<(d[5]or 0)local f=aL and b(-9350)..d[5]or(d[3]and a.dollars(d[3]())..' · 'or'')..(d[2](t)<100 and b(-9351)..N(d[2](t))..'%'or b(-9352))if aL then a.card(8,c,464,48)else a.btn(8,c,464,48,'',function()T.doit(w)end)end
a.bold(18,c+4,y(d[1]),444,18);a.text(18,c+25,f,444,16);c=c+53
end
a.bottom(function()T.say=nil;a.screen='deals'end)end
end,
[16]=function(ae,aV,b,a,k,O,J,E,N)
return function(z,a0)local x,j=aV.current,a.person
if not x then return nil end
local n=z.m
if a0 and J(12)<=(j.stats[5]or 5)+1 then n=n+E(1,N(n*0.6))end
local M=J(12)<=((j.stats[4]or 5)+(j.stats[3]or 5))/2+1 and 3 or J(6)==1 and 1 or 2
local l=n*z.n+N(x.weeklyPay*({0,0.1,0.25})[M])
local an=({0,1,3})[M]+(z.k=='study'and M>1 and 3 or 0)j.cash=j.cash+l;j.energy=E(0,j.energy-12);j.mood=O((j.mood or 60)+M,0,100)if an>0 then ae.gainCraft(j,x.craftId or 3,an)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b(-9590)..k.title(k.Cities()[z.c])..', '..z.n..b(-1102)..'+'..a.dollars(l)..(an>0 and b(-9591)..an or'')..(M==1 and b(-9592)or'')
end
end,
[17]=function(X,C,a,bq)
return function(t,h)local L=C.defs[t.k]local s=C.options(t)[h[1]]if not s then return false end
local at,j=s[2],a.person
if type(at)=='table'and(at.cash or 0)<0 and-at.cash>j.cash*0.25 then return false end
local i,br,a8,a_=C.q,a.screen,a.err,C.after
local a4=j.cash
C.q,X.busy={t},true
local R,q=pcall(C.choose,h[1])local bl=C.q;C.q,X.busy=i,nil
for V,I in ipairs(bl)do if I~=t then i[#i+1]=I end end
a.screen,a.err,C.after=br,a8,a_
if not R or not q or not t.r then return false end
local d=j.cash-a4
bq(C.say(L.t,t.a)..': '..a.lower(h[3])..(d~=0 and not h[3]:find('$',1,true)and' ('..(d>0 and'+'or'-')..a.dollars(math.abs(d))..')'or''))return true
end
end,
[18]=function(A,X,b,a,B)
return function()a.header(b(-9595))
local c=a.wrap(b(-9596),74,444,22,3)+8
local ac=B()if not ac[1]then a.wrap(b(-9597),c,444,24)end
local z,G=a.pager(528,#ac,6)for w=z,G do
local v,h=ac[w][1],ac[w][2]a.btn(8,c,464,56,'',function()A.tx(function()X.on[v]=nil;X.no[v]=1;return true end)end)a.bold(18,c+6,h[2],440,18);a.text(18,c+29,h[3],440,17);c=c+61
end
a.btn(8,600,464,54,X.off and b(-9598)or b(-9599),function()A.tx(function()X.off=not X.off or nil;return true end)end)
a.bottom(a.go('deals'))end
end,
[19]=function(m,aW,b,ab,o,C,a,L,u)
return function()local f,j=o(),a.person
local M=f.q>=75 and 3 or f.q>=42 and 2 or 1
f.st=M;f.end_=u();local aa=L(f).id
j.cash=j.cash+f.fund;f.fund=0
a.Past.add((M==3 and b(-9907)or M==2 and b(-9908)or b(-9909))..m.title()..'.',true)if M>1 then
local ao=M-1
if aa=='th'or aa=='ex'or aa=='fo'then ab.addFame(f.home,20*ao)end
if aa=='ch'then ab.addFame(f.home,15*ao);if M==3 then j.cash=j.cash+600;a.Ring.get().ch[1]=true end end
if aa=='br'then aW.addContact(f.n,b(-9910),f.c,45*ao)end
if aa=='ho'then local ai=a.Items;if not ai.ownedHome[f.home]then ai.ownedHome[f.home]={cond=6+ao*2,upkeep=5,tenant=false,rentRate=25}end;if ai.syncHousing then ai.syncHousing()end end
end
C.push('dr_'..aa..'_'..M,{n=f.n,f=f.f,c=f.home})end
end,
[20]=function(A,m,b,a,L,J,E,K,u)
return function(w,aO)local f,j=m.on(),a.person
if not f or u()<f.rest or u()-f.did<10 or f.pr>=100 then return false end
local t=w==1 and 10 or 18
if j.energy<t+6 then if not aO then a.err=b(-2699)end;return false end
if not aO and not a.Week.spend(w==1 and 120 or 180)then return false end
return A.tx(function()f.did=u();j.energy=j.energy-t
local d=L(f)
if w==1 then f.pr=K(100,f.pr+12);m.say=b(-9916)elseif J(100)<=m.odds()then f.pr=K(100,f.pr+30);f.q=K(100,f.q+1);m.say=b(-9917)else f.pr=E(0,f.pr-4);j.stress=K(100,(j.stress or 0)+6);m.say=b(-9918)end
return true
end)end
end,
[21]=function(A,m,aS,ae,b,y,a,u)
return function()a.header(b(-9934),b(-9935))local c=a.wrap(b(-9936),74,444,22,3)+6
if m.free and u()<m.free then a.wrap(b(-9937)..m.free-u()..'.',c,444,24);a.bottom(a.go('deals'));return end
for v,d in ipairs(aS)do
local aF;for V,i in ipairs(m.past)do if i[1]==v then aF=true end end
local aK=aF or d.last and ae.age(a.person)>d.last-8
if aK then a.card(8,c,464,88)else a.btn(8,c,464,88,'',function()a.confirm(y(d.t)..'?',y(d.x)..' '..b(-9938)..a.dollars(d.cost)..'.',function()A.tx(function()m.start(v);return true end);a.screen='dream'end,b(-9939))end)end
a.bold(18,c+6,y(d.t)..(aF and b(-9940)or aK and b(-9941)or''),330,19);a.text(350,c+7,b(-2864)..a.dollars(d.cost),114,16)a.wrapAt(y(d.x),18,c+28,446,18,3);c=c+93
end
a.bottom(a.go('deals'))end
end,
[22]=function(A,m,aT,aU,b,C,y,a,k,L,Q,E,u,bm)
return function()local f=m.s
if not f then return bm()end
local d=L(f)a.header(y(d.t),f.st and y(aT[f.st])or b(-1735)..f.ch..b(-6446))if f.st then a.wrap(C.say(aU[d.id][f.st],{n=f.n,f=f.f}),84,444,28)local Z=365-(u()-(f.end_ or 0))
if Z>0 then a.wrap(b(-9942)..Z..'.',560,444,22)else a.btn(8,596,464,54,b(-9943),function()A.tx(m.another)end)end
a.bottom(a.go('deals'));return end
local Y,z=d.ch[f.ch],{n=f.n,f=f.f,c=f.home}a.bold(16,74,y(Y[1]),448,22)local c=a.wrap(C.say(Y[2],z),104,444,23,4)+6
if u()<f.rest then
a.line(14,c,466,c);a.wrap(b(-9944)..f.rest-u()..b(-9945),c+10,444,23);c=c+84
else
a.text(16,c,b(-9946)..f.pr..b(-5946),200,18);a.box(220,c+3,244,15);a.ink(222,c+5,Q(240*f.pr/100),11);c=c+28
end
for V,i in ipairs((m.conds()))do
local R=i[2]>=i[3]a.box(16,c+4,14,14);if R then a.ink(19,c+7,8,8)end
a.text(40,c,i[1],290,18);a.text(336,c,i[3]==1 and(R and b(-9947)or b(-524))or(i[4]and a.dollars(i[2])..' / '..a.dollars(i[3])or a.num(Q(i[2]))..' / '..i[3]),130,18);c=c+26
end
if m.say then c=a.wrap(m.say,c+2,444,22,2)end
c=E(c+4,330)local bo=u()>=f.rest and f.pr<100
if bo then
local Z=10-(u()-f.did)if Z>0 then a.text(16,c+8,b(-9948)..Z,440,18);c=c+38
else
a.btn(8,c,464,48,'',function()m.work(1)end);a.bold(18,c+4,y(d.w),440,18);a.text(18,c+25,b(-9949),440,16);c=c+53
a.btn(8,c,464,48,'',function()m.work(2)end);a.bold(18,c+4,y(d.b[1]),440,18);a.text(18,c+25,b(-9950)..m.odds()..b(-9951),440,16);c=c+53
end
elseif f.pr>=100 and u()>=f.rest then
local V,ac=m.conds()if ac then a.btn(8,c,464,56,b(-9952),function()if m.ripe()then a.screen='scene'end end);c=c+62 else c=a.wrap(b(-9953),c,444,22)+6 end
end
a.text(16,c+4,b(-9954),440,17);c=c+27
for w,l in ipairs({10,100,1000})do a.btn(8+(w-1)*156,c,150,44,a.dollars(l),function()if not m.save(l)then a.err=b(-9955)end end)end
c=c+50
a.btn(8,c,464,44,f.auto and b(-9956)or b(-9957),function()A.tx(function()f.auto=not f.auto or nil;return true end)end);c=c+50
if c<=610 then
local as=d.id=='br'and k.S(a.hero)~=f.c
if as then a.btn(8,c,228,44,b(-1740),function()a.sel=k.cityHex(f.c);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(as and 244 or 8,c,as and 228 or 464,44,b(-9958),function()a.confirm(b(-9959),b(-9960),m.drop,b(-9961))end)
end
a.bottom(function()m.say=nil;a.screen='deals'end)end
end,
[23]=function(J,u)
return function(p,q)local D={}if q.m=='gone'then return end
if q.owe and u()>=q.due then return'rv_back'end
if q.s<=12 then return'rv_fall'end
if q.m~='war'then D[1]='rv_price';if q.t==4 then D[2]='rv_price'end end
D[#D+1]='rv_poach';D[#D+1]='rv_order'if(q.k or 0)<2 and q.t~=1 then D[#D+1]='rv_dirt'end
if not q.m and(q.t~=4)then D[#D+1]='rv_pact'end
if q.s>=60 and q.sh<45 and p.acqK==0 then D[#D+1]='rv_buy'end
if J(4)==1 then D[#D+1]='rv_fire'end
for w=#D,1,-1 do if D[w]==q.last then table.remove(D,w)end end
return D[J(#D)]end
end,
[24]=function(A,S,b,g,C,y,a,J,ay,u,az)
return function(p,w)
local q,d=g.of(p),g.DO[w]if not q or not d or q.m=='gone'or u()-(q.d or-99)<14 then return false end
local R=d[6]or d[5];if w==2 then R=d[5]end
if(w==2 or w==5)and R and not R(q)then a.err=b(-10036);return false end
local l=d[2](p)
if ay(p,l)or not a.Week.spend(90)then return false end
return A.tx(function()q.d=u();S.payFrom(p,l)local r,aE;if J(100)<=d[3](p,q)then r,aE=d[4](p,q)else r,aE=d[5](p,q)end
g.say=C.say(r,az(p))..(aE or'');a.log(b(-10029),y(d[1])..'. '..g.say)
return true
end)end
end,
[25]=function(A,S,b,g,ab,o,C,a,J,bb,ay,u,az)
return function(p,l)local q,j=g.of(p),a.person
if not q or q.m=='gone'or u()-(q.d or-99)<14 then return false end
if l<=0 or ay(p,l)or not a.Week.spend(60)then return false end
return A.tx(function()q.d=u();local i=l/g.ask(p);local z=az(p)if q.foe then g.say=C.say(o('«Вам? Лучше сожгу», {сказал|сказала} {n} и {достал|достала} спички. Спички отсырели.','"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'),z);return true end
if i>=1 then
S.payFrom(p,l);bb(p,q,130+J(80));ab.addFame(p.cid,4)g.say=C.say(o('{n} {поставил|поставила} подпись и {унёс|унесла} кота. Улица ваша: года на три, пока не придёт кто-то новый.','{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'),z)
a.Past.add(b(-10037)..q.n..', '..a.dollars(l)..'.')elseif i>=0.75 then g.say=C.say(o('{n} долго смотрит на цифру. «Ещё немного, и я начну собирать вещи».','{n} looks at the figure for a long time. "A little more and I shall start packing."'),z)
elseif i>=0.4 then g.say=C.say(o('«Это за витрину? Витрина продаётся отдельно».','"Is that for the window? The window is sold separately."'),z)else q.k=(q.k or 0)-1;g.say=C.say(o('{n} смеётся так, что приходит кот посмотреть.','{n} laughs so hard that the cat comes to see.'),z)end
a.log(b(-10029),a.dollars(l)..'. '..g.say)return true
end)end
end,
[26]=function(S,b,g,y,aZ,a,O,Q,E,u,N,U,bw)
return function()local p=S.firms[O(S.selIdx,1,E(1,#S.firms))];local q=g.of(p)if not p then a.screen='business';return end
a.header(b(-10029),p.name)
if not q or q.m=='gone'then a.wrap(q and b(-10038)or b(-10039),84,444,27);if g.say then a.wrap(g.say,200,444,24,6)end;a.bottom(function()g.say=nil;a.screen='business'end);return end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=q.n,cid=p.cid,fem=q.f})a.bold(136,74,q.n,330,22);a.text(136,102,(q.foe and b(-10040)or y(aZ[q.t]))..', '..bw(q),332,17)a.text(136,128,q.m=='war'and b(-10041)or q.m=='pact'and b(-10042)or b(-10043),332,17)
a.text(136,152,b(-10044)..N(q.sh)..'%',332,18)a.box(136,176,330,14);a.ink(138,178,Q(326*q.sh/100),10)local a6,bn=g.mult(p)local c=a.wrap(g.say or b(-10045)..N(a6*100)..b(-10046)..N(bn*100)..b(-10047),202,444,22,4)+6
c=E(c,296)local Z=14-(u()-(q.d or-99))if Z>0 then a.wrap(b(-9348)..Z,c,444,23);a.bottom(function()g.say=nil;a.screen='business'end);return end
for w,d in ipairs(g.DO)do
local l,s=d[2](p),d[3](p,q)
a.btn(8,c,464,48,'',function()g.act(p,w)end)a.bold(18,c+4,y(d[1]),440,18);a.text(18,c+25,(l>0 and a.dollars(l)or b(-10048))..' · '..(s>=100 and b(-9352)or b(-9351)..s..'%')..b(-10049),440,16);c=c+53
end
g.sum=g.sum or U(g.turn(p)*2)a.text(16,c+2,b(-10050)..a.dollars(g.sum),448,17);c=c+26
local ad=U(g.turn(p)*0.5)a.btn(8,c,110,44,'-'..a.money(ad),function()g.sum=E(5,g.sum-ad)end);a.btn(124,c,110,44,'+'..a.money(ad),function()g.sum=g.sum+ad end)
a.btn(240,c,232,44,b(-10051),function()g.bid(p,g.sum)end)a.bottom(function()g.say=nil;a.screen='business'end)end
end,
[27]=function(A,b,g,ab,a,k,O,Q,bg,ah,bt,aP)
return function()local j,e=a.person,k.S(a.hero);local r=e and k.Cities()[e]if not r or r.ghost or(r.class or 1)<3 then a.err=b(-10058);return false end
if j.traits and j.traits.record then a.err=b(-10059);return false end
if bt(g.BANK)then return false end
return A.tx(function()
ah(g.BANK);g.s.b={c=e,cap=g.BANK-g.CHARTER,dep=0,lv=2,tr=O(42+Q(ab.getFame(e)/4),20,65),own=0,w=0,y=a.year}bg(b(-6074),aP(e)..b(-10060))
if a.Past then a.Past.add(b(-10061)..aP(e)..'.')end
return true
end)end
end}