return{[1]=function(I,a0,aw,a4,ae,O)
return function(k,x,S,ci)if S>=3 and ci>=1958 and k%5==0 then ae(0.2,0.24,0.8,0.56,54,8,7);O(0.84,0.8,12);O(0.5,0.86,13);return 56
elseif S>=3 and k%5<=1 or S==2 and k%6==0 then
ae(0.14,0.2,0.84,0.5,32,4,8);O(0.3,0.76,13);O(0.62,0.8,14);I.car(0.5,0.95,true);return 36
elseif S>=2 and k%5==2 then
for h=2,0,-1 do aw(0.12+h*0.25,0.22,0.23,0.4,16,10,'v',2)end
O(0.36,0.84,10);O(0.74,0.86,11);return 30
elseif k%5==3 then
O(0.84,0.72,15);aw(0.16,0.2,0.5,0.42,13,11,k%2==0 and'u'or'v',3);a0(0.14,0.72,0.56,0.9,7);return 30
elseif k%5==4 then
aw(0.52,0.5,0.34,0.32,9,9,'u',2);aw(0.14,0.16,0.34,0.34,10,9,'v',1);O(0.8,0.26,14);O(0.24,0.78,12);return 28
end
O(0.18,0.8,13);aw(0.28,0.24,0.5,0.4,12,11,'u',3);a4(0.1,0.12,0.92,0.92);return 28
end
end,
[2]=function(I,aj,bV,V)
return function(k)local function aY(Z,as,aU,aW,n,bX)local p,K={Z,as,0},{}for h=0,n do local o=h/n;local cj=h%2==0 and 15-(k+h)%3*3 or 5+(k+h)%4*2;for P,y in ipairs({Z+(aU-Z)*o,as+(aW-as)*o,cj})do p[#p+1]=y end end
for P,y in ipairs({aU,aW,0,Z,as,0})do p[#p+1]=y end
V(p)if bX then local q,v,x,X={aj(Z,as,0)},{aj(aU,aW,0)},{aj(aU,aW,8)},{aj(Z,as,8)};I.hatch(q[1],q[2],v[1],v[2],x[1],x[2],X[1],X[2],3)end
bV(p)end
for h=0,3 do local c,b=aj(0.2+h*0.2,0.84+(h%2)*0.06,0);I.path({c-4,b,c-1,b-4,c+3,b-3,c+5,b,c-4,b})end
aY(0.2,0.66,0.72,0.66,4);aY(0.72,0.66,0.72,0.2,3,true)V({0.3,0.3,0,0.6,0.5,16});aY(0.2,0.2,0.2,0.62,3);aY(0.2,0.2,0.72,0.2,4)return 24
end
end,
[3]=function(a,a0,bZ,u,R,ae,O,aH)
return function(i)local bD=i and a.Home and a.Home.shape and a.Home.shape(i)or{2}local s,y=#bD,0
for P,n in ipairs(bD)do y=u(y,n)end
local X=0.16+y*0.11
local a9=4+s*9
local Z=0.5-X/2
if i and a.Market and not a.Market.hasYard(i)then ae(0.18,0.2,0.8,0.56,36,4,7);O(0.4,0.8,12)
return 40 end
O(0.88,0.78,14);bZ(Z,0.24,Z+X,0.62,a9,10);aH(Z,0.24,Z+X,0.62,0,a9,{nl=R(8,y+1),fl=s,wh=5});a0(0.16,0.74,0.6,0.9,7)return a9+14
end
end,
[4]=function(I,af,aj,a,bR,br,bW,bs,a4,bt,a6,V,u,b5,N,bg,ae,O,aH,bI,bK,ch)
return function(f,p,m,e)local k=N(f*43+m,841,1000)local S=p.class or 1
if e.t=='obj'then local s=af[e.k];local i=20;if not e.open then br()end;if s then i=s(k,a.year,S,not e.open)end;return i end
if e.t=='own'then
local o=e.o
if o.w and o.k=='raze'then V({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});V({0.4,0.26,47,0.4,0.26,26});return u(52,bg(k))end
if o.w then return ch()end
if o.k=='m'then local h=tonumber(o.s)or o.s;if h=='homes'or h=='social'then ae(0.12,0.5,0.86,0.74,26,3,8);ae(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(af[h]or af[20])(k,a.year,S)end
if o.k=='firm'then
for P,s in ipairs(a.Biz.firms)do if s.id==o.f then local h=not a.Biz.retail(s)and 13 or s.fmt==1 and 21 or 19;return af[h](k,a.year,S,s.cond<=0 or s.conserved)end end
return bI(k)elseif o.k=='shop'then I.smoke(0.8,0.3,40,7);bW(0.8,0.3,3,2,0,40);a6(0.1,0.16,0.4,0.84,13,9,'v');aH(0.1,0.16,0.4,0.84,0,13,{nl=2});a6(0.42,0.4,0.72,0.84,13,9,'v');aH(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif o.k=='store'then a6(0.1,0.16,0.88,0.7,15,10,'u',4);V({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});aH(0.1,0.16,0.88,0.7,0,15,{});I.car(0.5,0.88,true);return 30
elseif o.k=='block'then local n=#o.g;ae(0.14,0.2,0.84,0.6,n*10+4,n,7,3);if math.abs(o.g[1][1])>=2 and math.abs(o.g[1][1])<=4 then bR(0.2,0.78,0.6,9)end;I.car(0.5,0.92,true);return n*10+8
elseif o.k=='rent'then ae(0.14,0.2,0.84,0.6,38,4,8,3);O(0.4,0.86,12);return 42
elseif o.k=='home'then
return b5(a.Works.homeAt(f,m))end
local c,b=aj(0.5,0.78,0);I.path({c,b,c,b-12,c-9,b-12,c-9,b-20,c+9,b-20,c+9,b-12,c,b-12});I.mark({c-9,b-20,c+9,b-20,c+9,b-12,c-9,b-12})a4(0.08,0.08,0.93,0.93)if o.b=='house'then return bs(k,4,S,a.year)elseif o.b=='wood'then return bK(k)elseif o.b=='ruin'then return bg(k)elseif o.b=='field'then return bt(k)
elseif o.b=='bld'and af[o.bk]then br();return af[o.bk](k,a.year,S,true)or 20 end
return 20
end
if af[e.t]then return af[e.t](k,a.year,S)end
if e.t=='wood'then return bK(k)elseif e.t=='field'then return bt(k)elseif e.t=='ruin'then return bg(k)elseif e.t=='house'then return bs(k,e.c or 5,S,a.year)end
return bI(k)end
end,
[5]=function(bm,bn,bo,ab,ai,I,am,aJ,bY,V,u,R,b9)
return function(f,p,X,cb)
I.begin(0,aJ,479,bm,ab,ai,bn,bo)local bF={}for bk=18,-8,-1 do
for m=u(-5,bk-11),R(11,bk+5)do
local U=bk-m
local c,b=bn+(m-U)*ab,bo+(m+U+1)*ai
if c>-ab and c<480+ab and b>aJ-ai and b<bm+ai+30 then
I.at(m,U)if m>=0 and m<am and U>=0 and U<am then
local n=(X-1)*am*am+U*am+m+1
bF[U*am+m+1]=bY(f,p,n,cb[n])or 10
V({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(I.lod>1 and(m+U)%2==0)then b9(f,p,X,m,U)end
end
end
end
I.at(0,0)if not p.ghost then
for h=0,3 do I.car(0.6+(f*7+h*31)%50/10,({3,1,5,2})[h+1],true)end
for P,q in ipairs({2.96,3.04})do V({q,6,0,q,11,0});V({q,0,0,q,-6,0});V({6,q,0,11,q,0});V({0,q,0,-6,q,0})end
end
return I.tidy(),bF
end
end,
[6]=function(aZ,ab,ai,aJ,a,E,u)
return function(n)local c,b=aZ.spot(n)local i=aZ.cache and aZ.cache.tall[n]or 20
a.g:polyline({c-ab+3,b,c,b-ai+3,c+ab-3,b})for o=0,3 do a.g:polyline({c-ab+1+o,b,c,b+ai-1-o,c+ab-1-o,b})end
local ap=u(aJ+24,b-i-4)local t,a5={},false
for h=0,16 do
local y=h<=7 and h or E((7.5*7.5-(h-9)*(h-9))^0.5+0.5)if h>7 then y=u(0,y)end
local q,v=c-y,c+y
if a5 then q,v=v,q end;a5=not a5
t[#t+1]=q;t[#t+1]=ap-h;t[#t+1]=v;t[#t+1]=ap-h
end
a.cut(c-9,ap-18,19,13);a.g:polyline(t);a.cut(c-2,ap-12,5,5)end
end,
[7]=function(bO,l,r,a,ac,u,D)
return function(f,m,q,F,aC)local e=r.plan(f)[m]local aI=l.wage(f)local g={cid=f,i=m,a=q,key=F,pay=aC,mw=0,mat=0}if q=='raze'or q=='move'then
local M=l.razeMan(e)if q=='raze'then g.mw,g.mat=M,l.razeMat(f,M)else g.mat=D(M*aI*1.35);g.rmw=M end
if e.t=='house'and aC=='city'then g.mat=g.mat+l.comp(f,m)end
end
if q=='build'or q=='move'then
local M
if aC=='city'then M=bO[tonumber(F)or F]or 20;g.mat=g.mat+l.buildMat(f,M)if q=='build'then local j=l.razeMan(e);M=M+j;if e.t=='house'then g.mat=g.mat+l.comp(f,m)end end
else
local x=r.buildCost(f,F,r.firmNear(f,m))M=u(4,D(x*0.52/aI));g.mat=D(x*0.35)end
g.mw=g.mw+M
end
if q=='floor'then
local v=e.o
if v.add then g.mw=u(1,ac(v.add.mw or 1))else local x=a.Block.floorCost(f,v.g,v);g.mw,g.mat,g.c=u(4,D(x*0.52/aI)),D(x*0.35),x end
end
if q=='go'then g.mw=u(1,ac(e.o.mw or 1));g.mat=0 end
return g
end
end,
[8]=function(bN,l,ac,E,u,R,b7,ad,N,D)
return function(g)local Y,aI,v={},l.wage(g.cid),E(ad()/14)local k,aK=g.cid*1000+g.i,l.k(g)local be=l.big(g)or 1
local M,b1=g.mw/be,g.mat/be
for h=1,3 do
local function j(o,n)return N(k+h*7,v*5+861+o,n)end
local n=h==1 and 1+j(1,3)or h==2 and 4+j(1,3)or 9+j(1,5)
n=R(n,u(h+1,ac(M/(h==3 and 1.2 or 2))))if g.a=='floor'then n=R(n,u(h,ac(M/(h==3 and 5 or 7))))end
local bJ=u(1,ac(M/n))local b0=h==1 and 7+j(2,8)or h==2 and 20+j(2,10)or 38+j(2,17)local ag=D(n*bJ*aI*(h==1 and 0.9 or h==3 and 1.15 or 1)*(1+b0/100)+b1)
if aK>1 then ag=b7(ag*aK)end
Y[h]={name=bN[h][j(3,5)],n=n,pace=n*be,men=g.pay=='city'and D(n*u(1,aK/12))or D(n*u(1,aK/2)),weeks=bJ,price=ag,first=ac(ag*0.4),k=h,late=h==1 and 48+j(4,17)or h==2 and 22+j(4,13)or 5+j(4,8),
scam=h==1 and 1+j(5,2)or h==2 and 1 or 0,early=h==1 and 0 or h==2 and 8+j(6,7)or 32+j(6,16)}end
return Y
end
end,
[9]=function(bL,W,l,r,z,E,u,D)
return function(f,m,bU)local e=r.plan(f)[m]local p=z.Cities()[f]local h=e.t=='obj'and e.k or e.t=='own'and e.o.k=='m'and(tonumber(e.o.s)or e.o.s)or e.t
if e.t=='house'then return 3+E((e.c or 5)*0.7)end
if h=='park'or h=='sq'then return 5+(p.class or 1)elseif h=='church'then return 14 elseif h=='homes'or h=='flat'or h=='social'then return 9 end
local q=bL[h]if not q then return e.t=='obj'and W.private(h)and 10 or 0 end
if e.t=='obj'and not e.open then return 1 end
local P,b_,bu,a7=l.loss(f,h)local aP=a7-b_+bu-1
if e.t=='own'and a7==0 then aP=bu-1 end
local n=aP>=u(1,a7)and 1 or aP>=1 and u(2,D(q[1]/(aP+1)))or q[1]
return bU and u(1,D(n*0.6))or n
end
end,
[10]=function(L,W,d,l,r,a,az,ad,aT)
return function(f,m)local J,K=l.can(f,m,'close');if not J then return false,K end
local e=r.plan(f)[m]if e.t~='obj'then return false end
local F=az(e)local aq=(l.gone[f]or{})[F]if not aq and not e.open then return false,d(-3037)end
if aq and r.grade(f,e.k,e.u)<=1 then return false,d(-3038)end
local n=l.anger(f,m,true)return L.tx(function()if aq then aT(f,F,nil);a.Politics.changeApproval(f,2)else aT(f,F,ad());a.Politics.changeApproval(f,-n)end
W.refresh();r.touch()a.log(d(-882),W.placeName(e.k)..(aq and d(-3039)or d(-3040)..n..'%.'))return true
end)end
end,
[11]=function(L,W,H,d,l,C,r,a,ac,E,az,u,R,aR,aC,aS,aT)
return function(g,A)local f,m=g.cid,g.i
local e=r.plan(f)[m]local j
local x=aR(f)[m]local Q=g.pay=='city'local s=not Q and(g.key=='shop'or g.key=='store')and r.firmNear(f,m)or nil
local an=0
if g.a=='raze'then
if Q then local J,K=l.can(f,m,'raze');if not J then return false,K end;an=(e.t=='ruin'or e.t=='wood'or e.t=='field')and 0 or l.anger(f,m)end
j={k='raze',to=Q and'clear'or'lot',c=x and x.c or nil,b=x and x.b or nil,bk=x and x.bk or nil}elseif g.a=='build'then
if Q then j={k='m',s=g.key};if e.t=='house'then an=l.anger(f,m)end else j={k=g.key,f=s and s.id or nil,c=(x and x.c or 0)+l.usual(f,g)}end
elseif g.a=='move'then
local J,K=l.can(f,m,'move');if not J then return false,K end
local U=r.site(f)if not U then return false,d(-2831)end
j={k='m',s=g.key,mv=m,rw=g.rmw}
m=U
elseif g.a=='floor'then j=x and(x.add or{k='floor',c=g.c})else j=x end
if not j or g.a=='floor'and A.crew then return false end
local ap=Q and'c'or nil
local au={py=j.py or ap,f=j.f or s and s.id}local a3=A.crew and g.mat or A.first
if aS(au,f)<a3 then return false,(au.py=='c'and d(-2814)..a.dollars(aS(au,f))..d(-3041)or d(-1073))..a.dollars(a3)..'.'end
local a8
if A.crew then
local ak
a8,ak=l.hands(f)if Q or not a8 or A.crew>ak then return false,d(-3033)end
end
return L.tx(function()aC(au,f,a3)j.py=au.py
j.mw=g.mw;j.st=nil
if A.crew then j.cw={f=a8.id,n=A.crew};j.ct=nil;j.w=l.crewWeeks(g.mw,A.crew)
else
local bB=A.price-A.first
j.cw=nil;j.w=A.weeks
j.ct={n=C(A.name),p=A.pace or A.n,r=bB,q=ac(bB/A.weeks),d=A.late,s=A.scam,e=A.early,t=A.weeks}end
if g.a=='raze'then
local F=az(e)if F then aT(f,F,'x')end
if not Q and e.t=='own'then
local o=e.o
if o.k=='home'then local i=l.homeAt(f,m);if i then H.removeProp(f,i)end
elseif o.k=='shop'then local ax=l.firm(o.f);if ax then a.Plant.rooms(ax);ax.ext=u(0,(ax.ext or 1)-1);a.Plant.shrink(ax);j.b=nil end end
end
end
if g.a=='floor'then x.add=j else aR(f)[m]=j end
if an>0 then a.Politics.changeApproval(f,-an)end
if Q and e.t=='obj'and W.private(e.k)then a.Mayor.susp=R(100,a.Mayor.susp+14)end
r.touch();W.refresh()local cf=j.k=='raze'and d(-3042)or j.mv and d(-3043)..a.lower(r.ownName(j))or r.ownName(j)
a.log(Q and d(-882)or d(-2846),d(-3044)..cf..', '..(j.ct and j.ct.n or d(-3045))..d(-3046)..j.w..(an>0 and d(-3047)..an..'%'or'')..'.')
r.sel=m;r.d=E((m-1)/36)+1
return true
end)end
end,
[12]=function(d,C,r,a)
return function(g)
if g.a=='sec'then return d(-3053)end
local e=r.plan(g.cid)[g.i]if g.a=='build'then return d(-3054)..(g.pay=='city'and C(r.MKEY[g.key][2])or({shop=d(-3055),store=d(-3056),home=d(-378),rent=d(-3057)})[g.key]or a.Block.label(g.key))end
if g.a=='move'then return d(-3058)..r.nameOf(g.cid,g.i)end
if g.a=='floor'then return d(-3059)end
if g.a=='go'then return d(-3060)end
if e.t=='own'and e.o.k=='lot'and e.o.b and e.o.b~='wood'then return(e.o.b=='house'and d(-3061)or d(-3062))..a.lower(C(r.LAND[e.o.b]))end
return(e.t=='own'and e.o.b=='wood'or e.t=='wood')and d(-3063)or d(-3061)..r.nameOf(g.cid,g.i)end
end,
[13]=function(d,l,C,r,a,aR,aS,bG)
return function()local g=l.job
if not g then a.screen='town';return end
local f=g.cid
local Q=g.pay=='city'
local bz=aR(f)[g.i]local b4=aS({py=Q and'c'or nil,f=g.fid or bz and bz.f or(g.key=='shop'or g.key=='store')and(r.firmNear(f,g.i)or{}).id or nil},f)a.header(bG(g),(Q and d(-3064)or d(-3065))..a.dollars(b4)..d(-3066)..a.dollars(l.wage(f))..d(-369))
local function aN(A)if g.a=='sec'then
local J,K=a.Plant.begin(g,A)if J then l.job=nil;a.screen='plant'else a.err=K or d(-2829)end
return
end
local J,K=l.start(g,A)if J then l.job=nil;a.screen=g.a=='floor'and'block'or'town';r.cid=f;r.mode=nil else a.err=K or d(-2829)end
end
local b=74
local aD=(g.a=='raze'or g.a=='build'and r.plan(f)[g.i].t=='house')and Q and l.anger(f,g.i)or 0
local bb=(r.plan(f)[g.i]or{}).t
if bb=='ruin'or bb=='wood'or bb=='field'then aD=0 end
for P,s in ipairs(l.offers(g))do
a.card(8,b,464,130)a.bold(18,b+7,C(s.name),440,20)a.text(18,b+35,d(-3067)..s.men..d(-3068)..s.weeks..d(-3069)..a.dollars(s.price),440,19)a.text(18,b+61,d(-3070)..s.late..'%'..(s.early>0 and s.weeks>1 and d(-3071)..s.early..'%'or''),440,17)
a.text(18,b+85,s.scam>0 and d(-3072)or d(-3073),270,17)a.text(18,b+106,s.scam>0 and d(-3074)..s.scam..'%'or d(-3075),270,17)a.btn(266,b+82,198,42,d(-3076)..a.dollars(s.first),function()
a.confirm(bG(g)..'?',C(s.name)..d(-3077)..a.dollars(s.first)..d(-3078)..a.dollars(s.price-s.first)..d(-3079)..(aD>0 and d(-3080)..aD..'%.'or''),function()aN(s)end,d(-1234))
end)b=b+136
end
if g.a=='floor'then
a.wrap(d(-3081),b+6,444,23,4)
elseif not Q then
local s,ak=l.hands(f)a.bold(16,b+4,d(-3082),448,19)if s then
a.text(16,b+30,s.name..d(-3083)..ak..d(-3084)..a.dollars(g.mat),448,17)local c=8
for P,n in ipairs(ak>=100 and{20,60,100}or ak>=20 and{5,10,20}or{1,3,6})do
if n==1 or n<=ak then
a.btn(c,b+54,150,50,n..d(-3085)..l.crewWeeks(g.mw,n)..d(-3086),function()aN({crew=n})end)c=c+157
end
end
a.wrap(d(-3087),b+112,444,20,3)
else a.wrap(d(-3088),b+30,444,21,2)end
else
a.wrap((aD>0 and d(-3089)..aD..'%. 'or'')
..(g.a=='move'and d(-3090)or g.key=='social'and(function()local q,v=l.social(f,g.i);return d(-3091)..q..d(-3092)..v..'%.'end)()
or d(-3093)),b+6,444,22,5)end
a.bottom(a.go(g.a=='sec'and'plant'or g.a=='floor'and'block'or'town'))
end
end,
[14]=function(W,d,l,r,a,z,az,b2)
return function()local f,m=r.cid or z.S(a.hero),r.sel
if not f or not m or not b2(f)then a.screen='town';return end
local e=r.plan(f)[m]local b6=r.nameOf(f,m)local P,ce,bQ=a.Politics.ensureCityGov(f)a.header(b6,d(-3094)..a.dollars(ce)..d(-3095)..bQ..'%')
local b=76
local function aB(bc,bj,ay)a.card(8,b,464,92,ay)a.bold(18,b+8,bc,436,21)a.wrap(bj,b+37,436,22,2)b=b+100
end
local function bl(ay)return function()local J,K=ay();if not J then a.err=K or d(-2829)end end end
local J,cg=l.can(f,m,'raze')
if not J then a.wrap(cg or d(-3096),84,444,25);a.bottom(a.go('town'));return end
local q=l.anger(f,m)local ca=e.t=='ruin'or e.t=='wood'or e.t=='field'local by=l.plan(f,m,'raze',nil,'city')
local F=e.t=='obj'and tostring(e.k)or e.t=='own'and e.o.s or e.t
local aq=e.t=='obj'and l.gone[f]and l.gone[f][az(e)]local bh=e.t=='obj'and W.private(e.k)if r.MKEY[F]and not bh then
local bw=l.plan(f,m,'move',F,'city')aB(d(-3097)..a.dollars(l.usual(f,bw)),d(-3098),function()l.tender(bw)end)
end
if e.t=='obj'and not bh then
local w=r.grade(f,e.k,e.u)if e.open and w<9 then aB(d(-3099)..a.dollars(r.fixCost(f,e.k,w)),d(-416)..w..d(-3100),bl(function()return r.repair(f,e.k,e.u)end))end
if aq then aB(d(-3101),d(-416)..w..d(-3102),bl(function()return l.close(f,m)end))elseif e.open then aB(d(-3103)..l.anger(f,m,true)..'%',d(-3104),bl(function()return l.close(f,m)end))end
end
local cd=ca and d(-3105)or d(-3106)..q..'%'local bS=bh and d(-3107)or e.t=='obj'and q>=5 and d(-3108)or e.t=='house'and d(-3109)or''
aB(d(-3110)..a.dollars(l.usual(f,by)),cd..bS,function()l.tender(by)end)a.wrap(d(-3111),b+6,444,23,3)
a.bottom(a.go('town'))end
end,
[15]=function(bM,B,a,z,bp,a1,u,R,N,D)
return function(f)local p=z.Cities()[f]if not p or p.ghost then return{}end
local v,Y=a1(14),{}local aL={}local bE=false
for P,x in ipairs(p.cells)do for X=1,6 do local n=z.near(x,X);if n and z.W(n)~=nil then bE=true end end end
for P,k in ipairs(bM)do
if a.year>=k[4]and a.year<=k[5]+22 and(k[2]~='boat'or bE)then aL[#aL+1]=k end
end
local n=3+R(3,p.class)local aF={}for h=1,n do
local k=aL[N(f*71+h,v+91,#aL)]if k and not aF[k[1]]then
aF[k[1]]=true
local aa=a.year<=k[5]and N(f*73+h,v+92,3)==1 and(k[2]~='car'or p.class>=2)
local av=aa and 10 or 1+N(f*79+h,v+93,8)local bC=aa and 10 or R(9,av+N(f*83+h,v+94,3)-1)local b8=a.year>k[5]and 0.8 or 1
local ag=u(4,D(k[6]*(aa and 1 or(0.16+0.065*bC))*b8*(88+N(f*89+h,v+95,27))/100))local F=f..':'..v..':'..k[1]
if not B.sold[F]then Y[#Y+1]={s=k,new=aa,cond=av,said=bC,price=ag,key=F,who=bp[N(f+h*7,v+96,#bp)]}end
end
end
return Y
end
end,
[16]=function(L,d,B,C,at,a,E,u,ad)
return function(e)
local t=a.person
if t.cash<e.price then return false,d(-1273)..a.dollars(e.price-t.cash)..'.'end
return L.tx(function()t.cash=t.cash-e.price
B.sold[e.key]=ad()local aX=1
for P,aG in ipairs(at.vehicles)do aX=u(aX,aG.id+1)end
at.vehicles[#at.vehicles+1]={id=aX,kind=e.s[2],hex=a.hero,cond=e.cond,fuel=e.s[2]=='car'and E(e.s[10]/(e.new and 1 or 3))or 0,m=e.s[1]}at.activeVid=aX;at.syncHere()a.log(d(-3157),C(e.s[3])..', '..a.dollars(e.price)..'.')
if e.said>e.cond then a.err=d(-3158)..e.said..d(-3159)..e.cond..'/10.'end
return true
end)end
end,
[17]=function(a,z,E)
return function(c,b,k)
local G,bx=z.Art,a.oy
b=b+bx;a.oy=0
local T,h=k[1],k[2]local function ah(_,j)G.stroke({_-j,b,_-E(j*0.7),b-E(j*0.7),_,b-j,_+E(j*0.7),b-E(j*0.7),_+j,b,_+E(j*0.7),b+E(j*0.7),_,b+j,_-E(j*0.7),b+E(j*0.7),_-j,b});G.ink(_-1,b-1,3,3)end
if T==1 or T==9 then
ah(c+12,10);ah(c+46,10)G.stroke({c+12,b,c+22,b-16,c+40,b-16,c+28,b,c+12,b,c+22,b-16,c+20,b-20,c+26,b-20,c+22,b-16,c+28,b,c+40,b-16,c+46,b,c+39,b-22,c+45,b-24})if T==9 then G.ink(c+24,b-12,14,9);G.ink(c+18,b-22,18,4)end
elseif h=='cart'then
ah(c+14,9);ah(c+46,9)G.stroke({c+4,b-10,c+58,b-10,c+62,b-22,c+2,b-22,c+4,b-10,c+4,b-16,c+60,b-16})if T==4 then G.stroke({c+4,b-22,c+6,b-38,c+20,b-43,c+44,b-43,c+58,b-38,c+60,b-22,c+44,b-22,c+44,b-43,c+20,b-43,c+20,b-22})elseif T==3 then G.stroke({c+4,b-22,c+8,b-36,c+30,b-38,c+34,b-30,c+14,b-22})end
G.stroke({c+60,b-14,c+74,b-12})elseif h=='boat'then
G.stroke({c+2,b-8,c+70,b-8,c+60,b+4,c+12,b+4,c+2,b-8,c+12,b-4,c+66,b-4})if T==16 then G.stroke({c+34,b-8,c+34,b-44,c+60,b-12,c+34,b-12,c+34,b-40,c+14,b-12,c+34,b-12})elseif T==17 then G.stroke({c+24,b-8,c+28,b-20,c+46,b-20,c+50,b-8,c+37,b-8,c+37,b-20})end
G.stroke({c-2,b+8,c+8,b+6,c+18,b+8,c+28,b+6,c+38,b+8,c+48,b+6,c+58,b+8,c+70,b+6})elseif T==8 or T==14 then
ah(c+14,8);ah(c+58,8)G.stroke({c+2,b-5,c+2,b-30,c+42,b-30,c+42,b-5,c+2,b-5,c+2,b-22,c+42,b-22,c+42,b-14,c+2,b-14})G.stroke({c+44,b-5,c+44,b-28,c+58,b-28,c+63,b-16,c+72,b-14,c+72,b-5,c+44,b-5});G.stroke({c+48,b-17,c+48,b-24,c+56,b-24,c+59,b-17,c+48,b-17})
else
local aQ=T==13 or T==10 or T==12
ah(c+15,8);ah(c+56,8)G.stroke({c+2,b-4,c+2,b-15,c+14,b-18,c+20,b-(aQ and 29 or 33),c+(aQ and 42 or 46),b-(aQ and 29 or 33),c+(aQ and 52 or 48),b-18,c+70,b-14,c+72,b-4,c+2,b-4,c+2,b-10,c+72,b-10})G.stroke({c+19,b-18,c+23,b-27,c+32,b-27,c+32,b-18,c+19,b-18});G.stroke({c+35,b-18,c+35,b-27,c+42,b-27,c+46,b-18,c+35,b-18})
end
a.oy=bx
end
end,
[18]=function(L,d,B,C,a,z,bT,E,ad)
return function()local f,t=z.S(a.hero),a.person
local p=f and z.Cities()[f]if not p or p.ghost then a.screen='map';return end
a.header(d(-3160),d(-1214)..a.dollars(t.cash)..d(-3161))
local al=B.vehicles(f)if#al==0 then a.wrap(d(-3162),84,444,26)end
local q,v=a.pager(632,#al,4)for h=q,v do
local e=al[h]
local k,b=e.s,70+(h-q)*138
local aO=e.new or B.sharp(t)or B.seen[e.key]a.card(8,b,464,132)bT(20,b+56,k)a.bold(108,b+8,C(k[3]),240,20)a.bold(352,b+8,a.dollars(e.price),112,20,true)a.text(108,b+34,e.new and d(-3163)or aO and(d(-3164)..e.cond..'/10')or(d(-3165)..e.said..'/10'),250,17)
a.text(108,b+56,C(k[13])..(e.new and''or' · '..C(e.who)),356,16)a.text(18,b+80,d(-3166)..k[11]..d(-841)..(k[10]>0 and d(-3167)..k[10]or''),216,16)a.text(18,b+102,d(-3168)..E(5/k[8]+0.5)..d(-3169),216,16)
if not aO then
a.btn(236,b+80,112,46,d(-3170),function()if t.cash<3 then a.err=d(-2609);return end
L.tx(function()t.cash=t.cash-3;B.seen[e.key]=ad()end)a.err=e.cond<e.said and d(-3171)..e.cond..'/10.'or d(-3172)
end)end
a.btn(352,b+80,112,46,d(-837),function()a.confirm(d(-2948)..C(k[3])..'?',d(-1265)..a.dollars(e.price)..d(-2866)..(aO and e.cond or e.said)..'/10'..(aO and''or d(-3173))..d(-3174)..a.dollars(t.cash)..'.',function()
local J,K=B.buyVehicle(e);if J then a.open('transit',2)else a.err=K end
end,d(-837))end)end
a.bottom(a.go('transit'))end
end,
[19]=function(a_,H,B,z,a1,u,R,N,D)
return function(f)local p=z.Cities()[f]local bq=p and not p.ghost and H.homePrice(p)if not bq then return{}end
local v,Y,aF=a1(28),{},{}for h=1,3+R(3,p.class)do
local ar=N(f*61+h,v+71,#a_)local bH=N(f*71+h,v+74,#a_[ar][8])local i=a_[ar]if p.class>=i[6]and not aF[ar]then
aF[ar]=true
local av=1+N(f*67+h,v+72,9)local F='h'..f..':'..v..':'..ar
if not B.sold[F]then
local bf=0
for P,o in ipairs(i[8][bH])do bf=bf+o end
Y[#Y+1]={tp=ar,h=i,shape=i[8][bH],rooms=bf,cond=av,key=F,price=u(20,D(bq*i[2]*(0.34+0.07*av)*(90+N(f+h,v+73,21))/100))}end
end
end
table.sort(Y,function(c,b)return c.price<b.price end)
return Y
end
end,
[20]=function(L,W,H,d,B,C,a,z,u,ad,D)
return function(f,e)local t,p=a.person,z.Cities()[f]if t.cash<e.price then return false,d(-1273)..a.dollars(e.price-t.cash)..'.'end
return L.tx(function()t.cash=t.cash-e.price
local bA=D((W.monthlyRoomRent(p)or 40)*e.h[2])
local aV={}for h in pairs(e.h[5])do aV[h]=1 end
local aa={cond=e.cond,upkeep=u(4,D(bA*0.18)),tenant=false,rentRate=bA,tp=e.tp,f=e.h[2],up=aV}a.Home.rooms(aa,e.shape)for m,i in pairs(a.Owner.notice(f))do if i~=true and i.key==e.key then aa.at=m end end
a.estate=H.addProp(f,aa)if aa.at then a.Town.own[f]=a.Town.own[f]or{};a.Town.own[f][aa.at]={k='home'};a.Town.touch()end
B.sold[e.key]=ad()a.log(d(-374),C(e.h[1])..', '..z.title(p)..d(-3198)..a.dollars(e.price)..'.')
return true
end)end
end,
[21]=function(d,B,C,a,z,ba)
return function()local f,t=z.S(a.hero),a.person
local p=f and z.Cities()[f]if not p or p.ghost then a.screen='map';return end
a.header(d(-3199),z.title(p)..d(-3200)..a.dollars(t.cash)..d(-3201))
local al=B.homes(f)if#al==0 then a.wrap(d(-3202),84,444,26)end
local q,v=a.pager(632,#al,4)for h=q,v do
local e=al[h]local b=70+(h-q)*138
a.card(8,b,464,132)
ba(14,b+84,e.shape,e.h[4])a.bold(104,b+8,C(e.h[1]),250,20)a.bold(356,b+8,a.dollars(e.price),108,20,true)a.text(104,b+34,d(-3203)..e.rooms..(#e.shape>1 and d(-3204)..#e.shape or'')..d(-3205)..e.cond..'/10'..(e.h[4]and d(-3206)or''),356,17)
a.text(104,b+56,C(e.h[7]),356,16)local c={}for P,aE in ipairs(a.Home and a.Home.UP or{})do if e.h[5][aE[1]]then c[#c+1]=a.lower(a.Home.upName(aE,f))end end
for P,aE in ipairs(a.Home and a.Home.ROOMS or{})do if e.h[5][aE[1]]then c[#c+1]=a.lower(C(aE[2]))end end
a.text(18,b+94,#c>0 and d(-3207)..table.concat(c,', ')or e.cond<4 and d(-3208)or'',326,16)
a.btn(352,b+80,112,46,d(-837),function()a.confirm(d(-2948)..C(e.h[1])..'?',d(-1265)..a.dollars(e.price)..d(-2866)..e.cond..d(-3209)..a.dollars(t.cash)..'.',function()
local J,K=B.buyHome(f,e);if J then a.screen='estate'else a.err=K end
end,d(-837))end)end
a.bottom(a.go('housing'))end
end,
[22]=function(L,H,d,B,bP,a,z,ba,u,D)
return function()local i,f=a.Home.target()if not i then a.screen=z.S(a.hero)and'housing'or'map';return end
local t,p=a.person,z.Cities()[f]
local aV=i.up or{}local bv=i==H.ownedHome[f]and t.housing=='own'a.header(B.homeName(i),z.title(p)..d(-3210)..i.cond..'/10 · '..bP(i.cond))a.card(8,72,464,96)ba(14,160,a.Home.shape(i),B.hasYard(i))
a.text(116,82,d(-3211)..u(1,D(i.upkeep/4))..d(-151),348,18)a.text(116,108,d(-3212)..a.dollars(H.homeValue(f,i)),348,18)a.bold(116,134,i.tenant and(i.cond>=3 and d(-3213)..H.rentIncome(i,p)..d(-151)or d(-3214))or bv and d(-3215)or d(-3216),348,19)
a.bold(16,182,d(-3217),448,19)local function bd(b,aA,bc,bj,ay)a.card(8,b,464,58,ay)if aA then a.box(11,b+3,458,52);a.box(12,b+4,456,50)end
a.bold(20,b+6,(aA and'● 'or'')..bc,440,19)a.text(20,b+32,bj,440,16)end
bd(210,bv,d(-3218),d(-3219),function()if a.Home.ownRooms(i)==0 then a.err=d(-3220);return end
L.tx(function()H.moveInto(f,i)end)end)bd(274,i.tenant and i.mode==nil,d(-3221),'$'..H.rentIncome(i,p,'family')..d(-3222),function()if i.cond<3 then a.err=d(-3223);return end
L.tx(function()i.tenant,i.mode=true,nil;H.syncHousing()end)if t.housing=='none'then a.err=d(-3224)end
end)local a2=a.Home.roomIncome(i,p)bd(338,i.tenant and i.mode~=nil,d(-3225),a2>0 and('$'..a2..d(-3226)..a.Home.count(i,'rent')+a.Home.count(i,'dorm')+a.Home.count(i,'shop')+a.Home.count(i,'plant'))or d(-3227),function()
if i.cond<3 then a.err=d(-3223);return end
local function aA()L.tx(function()i.tenant,i.mode=true,'rooms';H.syncHousing()end)end
if a2>0 then aA()else
local n,ag,aN=a.Home.allLet(i,'rent')
a.confirm(d(-3228),d(-3229)..n..d(-3230)..a.dollars(ag)..d(-3231),function()if aN()then aA()end end,d(-3232))
end
end)a.btn(8,408,228,56,d(-3233)..H.repairCost(f,i)..' (+1)',function()local x=H.repairCost(f,i)if i.cond>=10 then a.err=d(-3234);return end
if t.cash<x then a.err=d(-1071);return end
L.tx(function()t.cash=t.cash-x;i.cond=i.cond+1;i.wear=0 end)end)a.btn(244,408,228,56,d(-2911)..': '..a.Home.total(i),a.go('home_up'))if not aV.furn then a.btn(8,470,464,52,d(-3235),function()a.Home.buildKey('furn')end)
else a.text(16,484,d(-3236),448,18)end
a.btn(8,530,464,52,d(-3237)..a.dollars(H.homeValue(f,i)),function()local aG=H.homeValue(f,i)a.confirm(d(-3238),B.homeName(i)..d(-3239)..a.dollars(aG)..d(-3240),function()
L.tx(function()t.cash=t.cash+aG;H.removeProp(f,i);a.estate=nil;a.log(d(-374),B.homeName(i)..', '..z.title(p)..d(-3241)..a.dollars(aG)..'.')end)a.open('housing',2)end,d(-849))end)a.wrap(d(-3242),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
end,
[23]=function(aM,ao,cc,bi)
return function(c,y,p,w,k,b3)ao({c+9,w-27,c+7,w-31,c+10,w-34,c+8,w-38})bi(c+6,w-25,9,4);aM(c+2,w-20,17,20);bi(c+6,w-12,9,7);ao({c+4,w-16,c+17,w-16})if b3 and y>50 then aM(c+21,w-33,13,33);ao({c+21,w-22,c+34,w-22});bi(c+23,w-19,2,6);c,y=c+14,y-14 end
local o=c+24
if y>44 then ao({o,w,o,w-13,o-2,w-13,c+y-3,w-13,c+y-3,w-14,o-2,w-14,o-2,w-13});ao({c+y-6,w-13,c+y-6,w});cc(o+7,w-17,2);aM(o+13,w-19,4,5)end
local b=p+15
for h=0,2 do aM(c+y-8-h*7,b-6-h%2*2,4,6+h%2*2)end
ao({c+y-26,b,c+y-2,b,c+y-2,b+1,c+y-26,b+1})
end
end}