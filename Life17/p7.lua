return{[1]=function(A,b,be,y,a)
return function()a.header(b(-1732))a.text(16,66,b(-1733),448,18)local j,E=a.pager(662,#be,7)for e=j,E do
local w=be[e]local c=96+(e-j)*80
local bq=(a.originPick or 1)==e
a.card(8,c,464,74,function()a.originPick=e end)if bq then a.box(11,c+3,458,68);a.box(12,c+4,456,66)end
a.bold(20,c+10,(bq and'● 'or'')..y(w.t),440,21)a.text(20,c+42,y(w.d),440,17)end
a.btn(8,722,148,66,b(-11),a.back)
a.btn(164,722,308,66,b(-1734),function()A.mods.ui_shell.startLife()end)end
end,
[2]=function(b,D,y,a,i,as)
return function()local p,u=D.s,D.chapter()if not p or not p.pend or not u then D.pending=false;a.screen=i.S(a.hero)and'place'or'map';return end
a.header(y(D.def().t),b(-1735)..p.ch..b(-466)..#D.def())local c=92
if p.ch==1 and a.Past then
local B,bA=a.Past.ruinText(p.home or p.cid)if bA then c=a.wrap(bA,c,444,28)+14 end
end
c=a.wrap(as(u.x),c,444,30)+24
for e,w in ipairs(u.o)do
a.btn(8,c,464,68,y(w[1]),function()if D.choose(e)then a.screen=i.S(a.hero)and'place'or'map'end
end)c=c+78
end
if not(p.ch==1 and#u.o==1)and u.done then
a.btn(8,c+10,464,54,b(-1736),function()p.off=true;D.pending=false;a.screen=i.S(a.hero)and'place'or'map'end)
elseif p.ch==1 then
a.btn(8,c+10,464,54,b(-1737),function()p.off=true;D.pending=false;p.pend=false;a.screen=i.S(a.hero)and'place'or'map'end)end
end
end,
[3]=function(b,D,y,a,i,t,F,as,N,ah)
return function()local f=a.person
local p,u=D.s,D.chapter()
a.header(b(-1738),D.originTitle())local c=76
if p and u then
a.bold(16,c,y(D.def().t),448,22)c=a.wrap(as(u.x),c+32,444,23,7)+6
if not p.pend then
a.line(14,c,466,c)c=a.wrap(b(-397)..D.aimText(),c+8,444,26)+8
end
if p.off then
a.btn(8,c,464,56,b(-1739),function()p.off=false;if p.pend then D.pending=true;a.screen='story'end end)c=c+64
elseif not p.ended then
local aS=p.cid and not t(p.cid)and u.aim and y(u.aim):find('{c}',1,true)
if aS then
a.btn(8,c,228,56,b(-1740),function()a.sel=i.cityHex(p.cid);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(aS and 244 or 8,c,aS and 228 or 464,56,b(-1741),function()p.off=true end)
c=c+64
end
end
for B,bx in ipairs(D.traitLines(f))do
if c<520 then
a.bold(16,c+4,bx[1],448,19)c=a.wrap(bx[2],c+30,444,22)+6
end
end
if D.goal>0 then
local j,E=D.goalProgress()a.bold(16,c+8,b(-1742)..D.goalTitle()..(D.goalDone and b(-1743)or''),448,20)
a.box(16,c+40,330,18)a.ink(18,c+42,N(326*F(j/E,0,1)),14)a.text(354,c+38,a.num(N(j))..' / '..a.num(E),110,18)c=c+68
end
a.btn(8,ah(620,c+6),464,56,b(-1744)..(a.Goal and a.Goal.chosen()or 0)..b(-1745),a.go('aims'))
a.bottom(a.go('deals'))end
end,
[4]=function(x,a,i,a4,_)
return function(n)local d=i.S(a.hero)or 1
local j={}local bd=a.Events
local al=0
if bd then
for B,aF in ipairs(bd.list)do
if al<2 then j[#j+1]={1,'E',aF.k,aF.cid or 0,aF.co or 0,aF.left};al=al+1 end
end
local aK=x.plan
if aK and aK.day>(a.elapsed or 0)and al<2 then j[#j+1]={1,'F',aK.k,aK.cid};al=al+1 end
end
a4(1,n,3-al,j)local ab=a.Politics
local am=3
if ab then
if ab.mayorCid>0 then j[#j+1]={3,'H',1,ab.mayorCid,_(ab.approval[ab.mayorCid]or 55)};am=am-1
elseif ab.getFame(d)>=40 then j[#j+1]={3,'H',2,d,ab.getFame(d)};am=am-1
else j[#j+1]={3,'M',d,_(ab.approval[d]or(i.Cities()[d].support)or 56)};am=am-1 end
end
a4(3,n,am,j)a4(4,n,2,j)return j
end
end,
[5]=function(U,X,b,a,i,ah)
return function(j,d,bk)local bw=b(-1896)local bm=a.Jobs and a.Jobs.findRegionalLeads(d,nil)or{}for q=1,ah(5,#bm)do
local ag=bm[q]j[#j+1]={2,'J',ag.cid,ag.sample.title,ag.sample.weeklyPay,ag.count,ag.distKm}
X.record(ag.cid,'jobs',ag.sample.title..' $'..ag.sample.weeklyPay..b(-369),bw,true,bk)end
local bY,bZ=i.xy(a.hero)local aT,aU
for av,l in ipairs(i.Cities())do
if not l.ghost and U.econState(l).id=='decline'then
local ak,c=i.xy(l.cells[1]);local r=math.abs(ak-bY)+math.abs(c-bZ)
if not aU or r<aU then aT,aU=av,r end
end
end
if aT then j[#j+1]={2,'D',aT}end
local ba=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if ba[1]then X.record(ba[1].cid,'edu',b(-1897)..ba[1].crs.fee..')',bw,true,bk)end
end
end,
[6]=function(aE,A,bB,b,x,a,i,bJ,aV,aX,a_,a5)
return function()local d,l,f=i.S(a.hero),i.city(a.hero),a.person
if not d or not l or l.ghost then return false,b(-1898)end
local n=aX()if a_(n)then x.view=n;return true end
if f.cash<1 then return false,b(-1899)end
return A.tx(function()f.cash=f.cash-1
local K={n=n,a=aV(n),ad=(a5(7,3,#aE)+n)%#aE+1,c=d}bJ(K.a,d,a.elapsed or 0)x.issues[#x.issues+1]=K
table.sort(x.issues,function(ak,c)return ak.n<c.n end)while#x.issues>bB do table.remove(x.issues,1)end
x.view=n
return true
end)end
end,
[7]=function(U,b,bF,y,a,i,F,_)
return function(h)local ar=i.Cities()local function ai(av)return ar[av]and i.title(ar[av])or'?'end
local function a0(av)return i.title(i.Countries()[av])end
local L=h[2]if L=='T'then
local K=bF[h[1]][h[3]]if not K then return'?',''end
local aL=ar[h[4]]local H=aL and aL.country or 1
local a3=ar[h[5]]and ar[h[5]].country or H
if a3==H and#i.Countries()>1 then a3=H%#i.Countries()+1 end
local cb={a=ai(h[4]),b=ai(h[5]),m=aL and U.mayor(aL)or'?',n=tostring(h[6]),l=a0(H),k=a0(a3)}
local function as(G)return(y(G):gsub('{(%a)}',cb))end
return as(K[1]),as(K[2])elseif L=='E'or L=='F'then
local e=a.Events.KINDS[h[3]]if not e then return'?',''end
local bz=(h[4]or 0)>0 and ai(h[4])or(h[5]or 0)>0 and a0(h[5])or'?'if L=='E'then return y(e.t)..' · '..bz,y(e.e)..b(-1900)..h[6]..'.',(h[4]or 0)>0 and h[4]or nil end
return b(-1901)..y(e.t)..' · '..bz,b(-1902)..y(e.e),h[4]elseif L=='J'then
return ai(h[3])..' · $'..h[5]..b(-369),h[4]..b(-1903)..h[6]..b(-1904)..h[7]..b(-1905),h[3]
elseif L=='D'then
return ai(h[3])..b(-1906),b(-1907)elseif L=='M'then
local l=ar[h[3]]local p=h[4]return b(-912)..(l and U.mayor(l)or'?'),ai(h[3])..b(-1908)..F(_(p/10),1,9)..b(-1909)..(p>=60 and b(-1910)or p>=45 and b(-1911)or b(-1912))
elseif L=='H'then
local f=a.person
if h[3]==1 then
return b(-1913),f.name..', '..ai(h[4])..b(-1914)..h[5]..b(-1915)..(h[5]>=55 and b(-1916)or b(-1917))
end
return b(-1918),f.name..b(-1919)..ai(h[4])..b(-1920)
end
return'?',''end
end,
[8]=function(aE,A,b,x,y,a,i,bL,bh,aV,aX,Y,a_,aJ,br)
return function()local d=i.S(a.hero)local n=aX()local K=a_(x.view or n)
local bi=a.go(d and'place'or'map')if not K then
x.view=nil
a.header(br(),b(-1994))a.tabCount=nil
a.bold(16,166,aJ(n),448,26)local c=210
if d then
c=a.wrap(b(-1995)..'«'..bh(aV(n)[1])..'».',c,444,26)+10
c=a.wrap(b(-1996),c,444,26)+16
a.btn(8,c,464,66,b(-1997),function()local aC,Z=x.buy();a.err=not aC and Z or nil;a.filter=1
end)c=c+80
else c=a.wrap(b(-1998),c,444,26)+10 end
if#x.issues>0 then
a.btn(8,c,464,58,b(-1999),function()x.view=x.issues[#x.issues].n;a.filter=1 end)end
a.bottom(bi)return
end
a.header(br(),aJ(K.n))a.tabs({b(-2000),b(-765),b(-859),b(-2001)})
local c=214
for B,h in ipairs(K.a)do
if h[1]==a.filter then
local cj,bP,at=bh(h)a.bold(16,c,cj,448,20)c=a.wrap(bP,c+28,at and at~=d and 310 or 444,23,4)if at and at~=d and i.Cities()[at]then
a.btn(340,c-48,132,46,b(-1023),function()a.sel=i.Cities()[at].cells[1];a.screen='trip'end)
end
c=c+8;a.line(14,c,466,c);c=c+10
end
end
if a.filter==4 then
local M=aE[K.ad]a.bold(16,c,b(-2002),448,18)c=a.wrap(y(M[1]),c+26,444,23)+6
if K.done then a.text(16,c,b(-2003),448,18)elseif K.n~=n or not d then a.text(16,c,b(-2004),448,18)
else
a.btn(8,c,464,58,y(M[2]),function()local f=a.person
if f.energy<M[4]+5 then a.err=b(-1687);return end
if(M[5].cash or 0)<0 and f.cash<-M[5].cash then a.err=b(-1071);return end
A.tx(function()
if not a.Week.spend(M[3])then return false end
f.energy=f.energy-M[4];K.done=true
local bo=not M[7]or Y(100)<=60
local bW=bo and M[5]or{cash=(M[5].cash or 0)<0 and M[5].cash or nil}local p=(M[6]and y(bo and M[6]or M[7])or b(-2005))..bL(f,bW,d)
a.log(b(-2002),y(M[1])..' '..p)a.err=p
end)end)end
elseif a.filter==2 and c<230 then a.wrap(b(-2006),c,444,26)end
local t
for q,ak in ipairs(x.issues)do if ak==K then t=q end end
if t>1 then a.btn(8,704,228,46,'‹ '..aJ(x.issues[t-1].n),function()x.view=x.issues[t-1].n end)end
if t<#x.issues then a.btn(244,704,228,46,aJ(x.issues[t+1].n)..' ›',function()x.view=x.issues[t+1].n end)elseif K.n<n and d then a.btn(244,704,228,46,b(-2007),function()x.view=n end)end
a.bottom(bi)
end
end,
[9]=function(aa,bE,a,i,bQ,bT)
return function(d,bN)local f,l=a.person,i.Cities()[d or 0]local a8=a.Street and a.Street.get()or{cop={},heat={},rep=0}local bX=a.Street and a.Street.heat(d)or 0
local m=bT(d)return bQ(bN,{{((l and l.d and l.d.safe or 5)-5)*4,{'0aC','0aC'}},
{bX/4,{'0aD','0aD'}},{a8.cop[d or 0]and-18 or 0,{'0aE','0aE'}},{m<0 and-m/6 or-m/10,m<0 and{'0aF','0aF'}or{'0aG','0aG'}},{-aa.craftLevel(f,24)/8,{'0aH','0aH'}},{-(a8.jobs or 0)/4>-8 and-(a8.jobs or 0)/4 or-8,{'0aI','0aI'}},
{bE.has('trace')and-10 or 0,{'0aJ','0aJ'}},{(aa.trait(f,'scar')and 5 or 0)+(aa.trait(f,'lame')and 4 or 0),{'0aK','0aK'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
end,
[10]=function(A,z,aa,b,ad,a,F,Y,O,cd)
return function(P)local f=a.person
if not z.canCourt(P)then return false end
if f.cash<4 then a.err=b(-2395);return false end
if not a.Week.spend(120)then return false end
return A.tx(function()f.cash=f.cash-4
local aC=Y(100)<=20+P.trust/2+(f.stats[5]or 5)*4-(aa.trait(f,'scar')and 8 or 0)if not aC then
ad.ext.tr(f,-4,{n=P.name})a.Social.lastLine=cd({'0bS','0bS'},{n=P.name})
f.mood=F((f.mood or 60)-6,0,100)return true
end
z.p={n=P.name,f=P.fem,cid=P.cid,by=a.year-P.age,role=P.role,craft=P.craftId,love=35,st=1,seen=O()}a.log(b(-2397),P.name..b(-2398))ad.push('love_first',{n=P.name:match('^%S+')or P.name,f=P.fem,c=P.cid})
a.screen='scene'return true
end)end
end,
[11]=function(z,X,b,ad,a,i,F)
return function()return{{{'0bW','0bW'},function(f,j)if f.cash<40 then a.err=b(-2401);return false end
z.p.st=3
for B,u in ipairs(X.contacts)do if u.cid==i.S(a.hero)then u.trust=F((u.trust or 14)+6,0,100)end end
return ad.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},j)end,{'0bY','0bY'}},
{{'0bZ','0bZ'},function(f,j)if f.cash<5 then a.err=b(-2064);return false end
z.p.st=3
return ad.fx(f,{cash=-5,mood=18,stress=-12,love=14},j)end,{'0ba','0ba'}},
{{'0bb','0bb'},{love=-8},{'0bc','0bc'}},}end
end,
[12]=function(A,z,ap,b,a,i,F,N,aG,b1,aw,O)
return function(f,g)local af=i.S(a.hero)==g.cid
local a6={}local function aq(l,bU)a6[#a6+1]={l,bU}end
aq(b(-2606),function()
if not af then a.err=g.n..b(-2607)..i.title(i.Cities()[g.cid])..'.';return end
if g.day==O()then a.err=b(-2608);return end
if f.cash<3 then a.err=b(-2609);return end
if not a.Week.spend(120)then return end
A.tx(function()f.cash=f.cash-3;g.day,g.seen=O(),O();g.love=F(g.love+5,0,100);f.mood=F((f.mood or 60)+8,0,100);f.stress=aw(0,(f.stress or 0)-10)end)a.err=b(-2610)
end)aq(af and b(-2611)or b(-2612),function()if(g.gift or-9)>O()-7 then a.err=b(-2613);return end
if f.cash<8 then a.err=b(-2614);return end
A.tx(function()f.cash=f.cash-8;g.gift,g.seen=O(),O();g.love=F(g.love+8,0,100)end)a.err=b(-2615)end)if g.st==1 then
aq(b(-2616),function()
if not af or not aG()then a.err=b(-2617);return end
if f.housing=='rent'and ap.lease and ap.lease.kind=='dorm'then a.err=b(-2618);return end
if g.love<60 then a.err=b(-2619);return end
A.tx(function()g.st=2;g.love=F(g.love+6,0,100);a.log(b(-2397),g.n..b(-2620))end)end)
else
if not af and aG()then
aq(b(-2621),function()if g.love<50 then a.err=b(-2622);return end
if f.cash<15 then a.err=b(-2623);return end
A.tx(function()f.cash=f.cash-15;g.cid=i.S(a.hero);g.love=g.love-5;g.seen=O();a.log(b(-2397),b(-2624)..i.title(i.Cities()[g.cid])..'.')end)end)end
if(g.f and true or false)~=(f.sex==2)then
aq(z.due and b(-2625)or z.want and b(-2626)or b(-2627),function()if z.due then a.err=b(-2628)..aw(1,N((z.due-O())/7));return end
A.tx(function()z.want=not z.want end)end)end
end
aq(b(-2629),function()a.confirm(b(-2630),b(-2631),function()A.tx(function()b1(b(-2632))end);a.screen='family'end,b(-2629))
end)return a6
end
end,
[13]=function(A,z,b,bH,ad,y,a,i,aQ,F,Y,N,bV,aG,aw,ah,O,b6)
return function()local f=a.person
a.header(b(-2397),z.gen>1 and b(-2633)..z.gen or nil)local c,g=72,z.p
if g then
a.card(8,c,88,94);a.Face.who(11,c+5,0.8,{name=g.n,fem=g.f or false,age=aQ(g),cid=g.cid},g.love>=70 and 1 or g.love<30 and 2 or nil)
a.bold(106,c+4,g.n..', '..aQ(g),360,22)a.text(106,c+34,y(bH[g.st]),360,17)a.text(106,c+60,b(-2393)..g.love,130,17);a.box(240,c+64,226,12);a.ink(242,c+66,N(222*F(g.love,0,100)/100),8)c=c+102
for B,C in ipairs(b6(f,g))do a.btn(8,c,464,48,C[1],C[2]);c=c+54 end
else
c=a.wrap(b(-2634),c,444,24)+8
end
a.line(14,c+2,466,c+2);c=c+10
local n=#z.kids
local b7=aw(1,N((570-c)/56))local j,E=a.pager(650,n,ah(b7,5))for q=j,E do
local e=z.kids[q]a.card(8,c,464,50,function()z.sel=q;a.screen='kid'end)a.Face.draw(12,c+2,0.41,a.Face.kid(e),z.kidAge(e))a.bold(62,c+13,e.n..', '..z.kidAge(e),146,20)
a.text(210,c+15,e.away and b(-2635)or b(-2636),130,16)a.box(346,c+18,90,12);a.ink(348,c+20,N(86*e.bond/100),8)a.bold(446,c+8,'›',22,28)c=c+56
end
local aI={}for B,e in ipairs(z.kin)do aI[#aI+1]=e.n..' ('..aQ(e)..')'end
if n==0 then c=a.wrap(#aI>0 and b(-2637)..table.concat(aI,', ')..'.'or b(-2638),c,444,22)+4 end
local l=i.city(a.hero)if l and(l.class or 1)>=2 and n<5 and(aG()and(f.housing=='own'or(g and g.st>=2)))then
a.btn(8,ah(c,592),464,50,b(-2639),function()if z.adoptDay and O()-z.adoptDay<30 then a.err=b(-2640);return end
local m=Y(2)==1
A.tx(function()z.adoptDay=O();ad.push('adopt',{n=bV(m,Y(8)),f=m,m=3+Y(6)})end)
if ad.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
end,
[14]=function(bC,bD)
return function(o)local C,R=o.r,o.up
for B,e in ipairs({'bath','garage'})do
if R[e]then
R[e]=nil
local n,t=0,nil
for B,m in ipairs(C)do n=n+#m end
for u,G in ipairs(C[1])do if G=='empty'then t=u end end
if not t and n<bC and#C[1]<bD then t=#C[1]+1 end
if not t then for B,b8 in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for u,G in ipairs(C[1])do if G==b8 then t=t or u end end end end
if t then C[1][t]=e end
end
end
end
end,
[15]=function(a,bu)
return function(o,a7)if o.r then if o.up and(o.up.bath or o.up.garage)then bu(o)end;return o.r end
local aP=a.Market
a7=a7 or o.tp and aP and aP.HOMES[o.tp]and aP.HOMES[o.tp][8][1]or{2,1}local V,C={},{}for m,n in ipairs(a7)do C[m]={};for u=1,n do C[m][u]='empty';V[#V+1]={m,u}end end
local R=o.up or{}local function aY(L)for B,bv in ipairs({'empty','living','kitchen','bed'})do
if bv=='bed'and L=='rent'then return end
for B,f in ipairs(V)do if C[f[1]][f[2]]==bv then C[f[1]][f[2]]=L;return end end
end
end
if#V>1 then C[#C][#C[#C]]='bed';aY('kitchen');if#V>2 then aY('living')end else C[1][1]='bed'end
for B,e in ipairs({'work','books','nursery','lodger'})do if R[e]then aY(e=='lodger'and'rent'or e);R[e]=nil end end
if R.beds then for B,f in ipairs(V)do C[f[1]][f[2]]='dorm'end;R.beds=nil end
if o.mode=='beds'then o.mode='rooms'end
o.r=C
if o.up and(o.up.bath or o.up.garage)then bu(o)end
return C
end
end,
[16]=function(S,ap,az,aw,_)
return function(o,l)if not l or l.ghost then return 0 end
local R,v=o.up or{},{}
for B,m in ipairs(S.rooms(o))do for B,e in ipairs(m)do
if az[e]then
local G=az[e]if e=='shop'then G=G*(0.6+0.2*(l.class or 1))elseif e=='plant'then G=G*(R.power and 1.2 or 0.8)else G=G*(R.furn and 1.2 or 1)end
v[#v+1]=G
end
end end
table.sort(v,function(j,E)return j>E end)
local aj=0
for e,G in ipairs(v)do aj=aj+G*(e>6 and 0.7 or 1)end
if aj==0 then return 0 end
return aw(1,_((ap.weeklyRoomRent(l)or 6)*aj*(0.5+0.06*o.cond)*(1+(R.pipes and 0.12 or 0)+(R.power and 0.08 or 0)+(R.stove and 0.05 or 0))))end
end,
[17]=function(A,S,b,az,bG,a,F,b9)
return function(o,m,u,L)local s,r=S.rooms(o)[m],bG[L]if not s or not s[u]or not r or s[u]==L then return false end
if r[7]and not a.Market.hasYard(o)then a.err=b(-2686);return false end
if r[6]and a.year<r[6]then a.err=b(-2687)..r[6]..b(-2688);return false end
if r[5]and m>1 then a.err=b(-2689);return false end
if az[L]and not az[s[u]]and not o.tenant and o==S.here()and S.ownRooms(o)<=1 then a.err=b(-2690);return false end
if not b9(o,r[3])then return false end
return A.tx(function()
local f=a.person
f.cash=f.cash-r[3];s[u]=L
f.mood=F((f.mood or 60)+3,0,100)return true
end)end
end,
[18]=function(A,S,b,bI,a,F,aZ)
return function(q)local Q,f=bI[q],a.person
local o,d=S.target()
if not o or aZ(o,Q[1])then return false end
if Q[5]and a.year<Q[5]then a.err=b(-2687)..Q[5]..b(-2688);return false end
if o.cond<4 then a.err=b(-2685);return false end
if f.cash<Q[3]then a.err=b(-1273)..a.dollars(Q[3]-f.cash);return false end
return A.tx(function()f.cash=f.cash-Q[3]o.up=o.up or{};o.up[Q[1]]=1
f.mood=F((f.mood or 60)+8,0,100)a.log(b(-374),S.upName(Q,d)..b(-2697))
return true
end)end
end,
[19]=function(A,aa,S,b,a,Y,N,aZ,ci)
return function()local f=a.person
local o=S.here()if not aZ(o,'work')then return false end
if S.workDay==a.elapsed then a.err=b(-2698);return false end
if f.energy<20 then a.err=b(-2699);return false end
if not a.Week.spend(180)then return false end
return A.tx(function()local u,b2=ci(f)local bs=2+N(b2/12)+Y(2)S.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+bs
aa.gainCraft(f,u,1)a.err=aa.craftName(u)..': +$'..bs..b(-2700)
return true
end)end
end,
[20]=function(ap,k,a,i,bp,ca,a5,cf,aN)
return function(d)local H,bg=ca(d),{}local l=i.Cities()[d]if not l or l.ghost then return end
for B,m in ipairs(a.Biz and a.Biz.firms or{})do
if m.cid==d and not m.at and(m.acqK or 0)>0 then
m.at=true
local q,a2=cf(d,m)if q and q~=a2 then if a2 then H[a2]=nil end;H[q]={k='firm',f=m.id};aN()end
end
end
local I=k.plan(d)local aB=false
local function aM(v,w)for B,aO in ipairs({'free','field','wood','ruin','house'})do
for B,q in ipairs(v)do
if I[q]and I[q].t==aO and not H[q]then H[q]=w;aB=true;I[q]={t='own',o=w};return q end
end
end
end
local V
local function aR()if not V then V={};local p=a5(d,815,I.n);for aH=0,I.n-1 do V[aH+1]=(p+aH*5-1)%I.n+1 end end
return V
end
for B,m in ipairs(a.Biz and a.Biz.firms or{})do
if m.cid==d then
bg[m.id]=true
local t,aD=nil,0
for q,w in pairs(H)do if w.f==m.id then if w.k=='firm'then t=q elseif w.k=='shop'and not w.w then aD=aD+1 end end end
local g=not t and a.Block.want;if g and g[1]==d and H[g[2]]and H[g[2]].k=='lot'and not H[g[2]].b then t=g[2];H[t]={k='firm',f=m.id,c=H[t].c};a.Block.want=nil;aB=true end
if not t then t=aM(aR(),{k='firm',f=m.id})end
if t and not a.Biz.retail(m)and not m.illegal then
while aD<(m.ext or m.level or 1)-(m.ext and 0 or 1)do
local v=bp(t)for q,w in pairs(H)do if w.f==m.id and w.k=='shop'then for B,aH in ipairs(bp(q))do v[#v+1]=aH end end end
if not(aM(v,{k='shop',f=m.id})or aM(aR(),{k='shop',f=m.id}))then break end
aD=aD+1
end
end
end
end
local au,aO=0,#ap.props(d)for q,w in pairs(H)do
if w.f and not bg[w.f]then H[q]=nil;aB=true
elseif w.k=='home'and not w.w then
if au<aO then au=au+1 else H[q]=nil;aB=true end
end
end
while au<aO and aM(aR(),{k='home'})do au=au+1 end
if aB then aN()end
end
end,
[21]=function(A,U,b,k,a,ax,O,aN)
return function(d,e,Q)local ac=a.Politics
local T,bR=k.grade(d,e,Q)if not ax(d)or bR or T>=9 then return false,b(-2813)end
local aW=k.fixCost(d,e,T)local B,ao=ac.ensureCityGov(d)if ao<aW then return false,b(-2814)..a.dollars(ao)..'.'end
return A.tx(function()ac.treasury[d]=ao-aW
k.fix[d]=k.fix[d]or{};k.fix[d][e..':'..Q]=O()ac.changeApproval(d,2)U.refresh();aN()a.log(b(-882),U.placeName(e)..b(-2815)..a.dollars(aW)..b(-2816))
return true
end)end
end,
[22]=function(bc,b,W,y,a,i)
return function(d,I,r)local ae,bt=a.TownArt,{}local bf,bO={},nil
if d==i.S(a.hero)and a.Owner then bf,bO=a.Owner.notice(d)end
for n=1,W do
local w=I[(r-1)*W+n]if w.t=='own'then
local g=w.o
local p=tonumber(g.s)or g.s
local bj=g.w and(g.k=='raze'and b(-2849)or b(-2850))..g.w or g.k=='m'and y(bc[p]or{'0iZ','0iZ'})or({lot=b(-2852),firm=b(-2853),shop=b(-2854),store=b(-2855),rent=b(-2856),block=b(-2857),home=b(-2858)})[g.k]
if bj then ae.label(n,bj,g.k~='m'and g.k~='clear')end
else
local e=w.t=='obj'and w.k or w.t
if bf[(r-1)*W+n]then ae.label(n,b(-2859),true)elseif ae.named(w,not bt[e])then bt[e]=true;ae.label(n,y(bc[e]))end
end
end
end
end,
[23]=function(b,W,y,k,a,i,F,bS,N,b_,ax,bb)
return function()local d,l,af=bb()if not d then a.screen='map';return end
k.settle(d)local n=k.districts(l)
k.d=F(k.d or 1,1,n)local I=k.plan(d)if not k.sel or N((k.sel-1)/W)+1~=k.d or not I[k.sel]then k.sel=(k.d-1)*W+1;for q=(k.d-1)*W+1,k.d*W do if I[q].t=='own'or I[q].t=='hall'then k.sel=q;break end end end
a.header(i.title(l)..': '..b(-2951),(a.Past and a.Past.ruinText(d)and b(-2952)..a.Past.ruinText(d)or b(-2953))..(af and''or b(-2954)))
local ay=N(464/(n+1))for e=1,n do
a.btn(8+(e-1)*ay,68,ay-4,42,a.Ward.name(d,e),function()k.d=e;k.sel=nil;k.mode=nil end)if e==k.d then a.ink(12+(e-1)*ay,103,ay-12,4)end
end
a.btn(8+n*ay,68,ay,42,b(-2955),function()a.Ward.show(d,k.d)end)
a.tabCount,a.tabActions=n,{}for e=1,n do a.tabActions[e]=function()k.d=e;k.sel=nil;k.mode=nil;a.filter=e end end
a.filter=k.d
local ae,b5=a.TownArt,a.oy
a.oy=0
ae.draw(d,k.d,I)ae.pick((k.sel-1)%W+1)b_(d,I,k.d)a.hit(0,130,480,396,function(ak,c)
local e=ak and ae.touch(ak,c)if e then k.sel=(k.d-1)*W+e;k.mode=nil end
end,'plan')a.oy=b5
if k.mode=='city'and ax(d)then
local B,ao=a.Politics.ensureCityGov(d)a.bold(16,511,b(-2956)..a.dollars(ao),448,19)
local v,j,E=k.menu(d,0,6,635)for e=j,E do
local Z=v[e]local bl=a.Works.plan(d,k.sel,'build',tostring(Z[1]),'city')a.btn(8+(e-j)%2*234,532+N((e-j)/2)*34,230,32,y(Z[2])..' '..a.Purse.short(a.Works.usual(d,bl)),function()local aC,h=k.canCity(d,k.sel)
if aC then a.Works.tender(bl)else a.err=h or b(-2957)end
end)end
a.bottom(a.go('place'));return
end
local b3,ch,aA=bS(d,k.sel,af)a.bold(16,511,b3,448,21)a.wrap(ch,536,448,21,#aA>2 and 2 or 3)for e,j in ipairs(aA)do
local by=#aA>2
local b0=#aA%2==1 and e==#aA
a.btn(8+(e-1)%2*234,(by and 584 or 614)+N((e-1)/2)*50,b0 and 464 or 230,by and 46 or 60,j[1],j[2])end
a.bottom(a.go(k.back or'place'))end
end,
[24]=function(U,b,k,a,i,ax,ah,_,bb)
return function()local d,l,af=bb()if not d then a.screen='map';return end
local r,ac=l.d,a.Politics
a.header(b(-2958)..i.title(l),ax(d)and b(-2959)or b(-2960)..U.mayor(l))a.tabs({b(-194),b(-2961),b(-2962)})local c=212
local function s(j,E)a.text(16,c,j,290,19);a.bold(300,c,tostring(E),168,19,true);c=c+31 end
local function J(n)n=_(n or 0);local p=tostring(n);while true do local e;p,e=p:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if e==0 then break end end;return p end
if l.ghost or not r then a.wrap(b(-2963),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
s(b(-2964),J(r.pop));s(b(-2965),J(r.kids));s(b(-2966),J(r.adults));s(b(-2967),J(r.old))a.line(16,c,464,c);c=c+8
s(b(-2968),J(r.work));s(b(-2969),J(r.seek));s(b(-2970),J(r.public));s(b(-2971),J(r.private))
a.line(16,c,464,c);c=c+8
s(b(-2972),J(r.poor));s(b(-2973),J(r.middle));s(b(-2974),J(r.rich))a.line(16,c,464,c);c=c+8
s(b(-2975),J(r.births)..' / '..J(r.deaths));s(b(-2976),J(a.Purse.doctors(d)));s(b(-2977),J(r.crimes))
a.text(16,c+2,b(-909)..r.care..b(-2978)..r.clean..b(-2979)..r.safe..b(-2980)..r.road,448,18)elseif a.filter==2 then
local v={}for e=1,23 do
local T=l.services and l.services[e]or l.business and l.business[e]
if T and T.count>0 then
local a1,bn,aj,Z=11,1,0,0
for Q=1,ah(T.open,5)do local g=k.grade(d,e,Q);aj=aj+g;Z=Z+1;if g<a1 then a1,bn=g,Q end end
v[#v+1]={k=e,n=T.count,o=T.open,low=a1,u=bn,avg=Z>0 and _(aj/Z)or 0}end
end
local j,E=a.pager(716,#v,8)
for g=j,E do
local h=v[g]a.card(8,c-4,464,58,function()local I=k.plan(d)for q=1,I.n do if I[q].t=='obj'and I[q].k==h.k and I[q].u==h.u then k.show(d,q);return end end
a.err=b(-2981)end)
a.bold(18,c+2,U.placeName(h.k),290,19)a.bold(316,c+2,h.o..(h.n>h.o and b(-466)..h.n or''),120,19,true)a.text(18,c+28,h.avg>0 and(b(-2982)..h.avg..'/10'..(h.low<5 and b(-2983)..h.low..b(-2984)or''))or b(-2985),440,16)
a.bold(446,c+8,'›',22,26)c=c+62
end
else
local m=ac.flow(d)local an=a.Purse.short
s(b(-2968),J(m.work));s(b(-2986),a.dollars(m.wage)..b(-369));s(b(-2987),an(m.pay))
s(b(-2988),J(l.firms));s(b(-2989),an(m.sales))for B,e in ipairs({19,20,21,13})do local T=l.business and l.business[e];if T then s('  '..U.placeName(e)..' · '..T.open,an(T.sales/ac.YEAR))end end
a.line(16,c,464,c);c=c+8
if ax(d)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==d and a.Jobs.current.craftId==16 then
local cg,ao,bM=ac.ensureCityGov(d)local cc,ce,b4=ac.cityBudgetNumbers(d)s(b(-2990),an(ao));s(b(-2991),cg..'%');s(b(-2992),an(cc));s(b(-2993),an(ce))
s(b(-2994),an(b4));s(b(-908),bM..'%')a.btn(8,c+4,464,48,b(-2995),function()a.Purse.go('flow')end)else a.wrap(b(-2996),c+4,444,24)end
end
a.bottom(a.go('town'))end
end,
[25]=function(X,b,k,a,i,bK)
return function()a.header(b(-3009),b(-3010))a.tabs({b(-3011),b(-3012)})local v={}for d,l in ipairs(i.Cities())do
if a.filter==1 then
local a9=k.tags(d)if#a9>0 then v[#v+1]={hex=l.cells[1],cid=d,name=i.title(l),sub=table.concat(a9,', '),key=-#a9}end
elseif X.seenDay[d]and X.visited[d]then
v[#v+1]={hex=l.cells[1],cid=d,name=i.title(l),sub=b(-3013)..bK(X.seenDay[d]),key=-X.seenDay[d]}
end
end
if a.filter==1 then
for B,G in ipairs(a.Transit and a.Transit.vehicles or{})do
if not i.S(G.hex)then v[#v+1]={hex=G.hex,name=a.Transit.name(G),sub=b(-3014)..i.name(G.hex),key=0}end
end
end
table.sort(v,function(j,E)if j.key==E.key then return j.hex<E.hex end;return j.key<E.key end)
if#v==0 then a.wrap(b(-3015),216,444,26)end
local j,E=a.pager(716,#v,6)for e=j,E do
local h=v[e]local c=208+(e-j)*83
local t=h.hex==a.hero or h.cid and h.cid==i.S(a.hero)a.card(8,c,464,77);a.hit(8,c,t and 464 or 334,77,function()a.sel,a.center,a.layerKey=h.hex,h.hex,nil;a.screen='map'end)a.bold(18,c+7,h.name,310,21)a.wrap(h.sub,c+34,310,19,2)
if t then a.text(344,c+26,b(-3016),120,18,true)else a.btn(344,c+10,122,56,b(-3017),function()a.sel,a.center,a.layerKey=h.hex,h.hex,nil
if h.cid and i.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
end}