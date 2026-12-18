return{[1]=function(ai,d,g,B,b,bQ,bg,at,N,T,J,v,V,bD)
return function(a,s)if not a.l then a.l,a.r={},{};for c=1,#a.w do a.l[c],a.r[c]=a.at and a.at[c]==-1 or false,a.at and a.at[c]==1 or false end;a.at=nil end
local aQ,P=a.need[a.i],0
for c,z in ipairs(a.w)do P=P+(a.r[c]and z or 0)-(a.l[c]and z or 0)end
b.bold(16,s-6,d(-6732)..a.i..d(-6733)..B(ai.DRUG[a.drug[a.i]])..', '..aQ..d(-6734),410,22)local E=P-aQ;local af=E==0 and 0 or T(E*2,-24,24);if E~=0 and at(af)<6 then af=E>0 and 6 or-6 end
local G=b.oy;b.oy=0
local aa,aS='scale'..af..':'..aQ,{}local function aR(h)return h<0 and 112 or 368,298+h*af end
for h=-1,1,2 do
local e,n=aR(h);local aI=h<0 and a.l or a.r;local _=e-(h<0 and 26 or 74)for c=1,#a.w do if aI[c]then aa=aa..(h<0 and'l'or'r')..c;aS[#aS+1]={_+bg[c]/2,n,c};_=_+bg[c]+3 end end
end
g.show(aa,8,122,471,432,function()for S,q in ipairs(aS)do bD(q[1],q[2],q[3],1)end
do local e,n=aR(-1);local y=14+V(aQ,40)*0.5;for j=0,6 do g.path({e-72+j*6,n-3-j%3*3,e-71+j*6,n-3-j%3*3})end;g.shape(g.soft({e-80,n,e-62,n-y*0.7,e-54,n-y,e-46,n-y*0.8,e-30,n}),2)end
for h=-1,1,2 do local e,n=aR(h)g.shape({e-88,n,e+88,n,e+88,n+4,e-88,n+4},2)g.shape(g.soft({e-84,n+4,e+84,n+4,e+50,n+24,e-50,n+24}),3)g.ball(e,n+25,5)end
g.path({240,168,240-af*1.1,246});g.ball(240,168,9,2);g.ball(240,168,14,3)for j=-4,4 do local u=j*0.1;g.path({240+math.sin(u)*82,168+math.cos(u)*82,240+math.sin(u)*(j==0 and 98 or 91),168+math.cos(u)*(j==0 and 98 or 91)})end
for h=-1,1,2 do local e,n=aR(h);local ak=168+h*af
g.ball(e,ak,6,2)g.shape({240,160,240+h*60,160+h*af*0.45,e,ak-4,e,ak+4,240+h*60,174+h*af*0.45,240,178},3)for j=-1,1 do local bk=e+j*80;local r=10;for u=0,r-1,2 do g.path({e+(bk-e)*u/r,ak+6+(n-ak-6)*u/r,e+(bk-e)*(u+1.2)/r,ak+6+(n-ak-6)*(u+1.2)/r})end end
end
g.ball(240,148,7);g.shape({234,160,246,160,249,372,231,372},3);g.box(224,366,32,8);g.box(216,374,48,8)g.ball(240,402,4);g.box(196,390,88,24);g.lines(168,382,144,40,4);g.box(166,382,148,40)g.limb(66,352,4,88,388,6,2);g.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for j=0,2 do local e=366+j*34;g.solid(e-5,360+j%2*8,10,6);g.box(e-9,392,18,14);g.shape({e-13,422,e-13,382+j%2*6,e-5,374+j%2*6,e-5,366+j%2*8,e+5,366+j%2*8,e+5,374+j%2*6,e+13,382+j%2*6,e+13,422},j==1 and 4 or 3)end
g.lines(8,422,463,8,3);g.path({8,422,471,422})
end)for S,q in ipairs(aS)do local c=q[3];b.bold(q[1]-20,q[2]-bQ[c]*0.32-8,tostring(a.w[c]),40,c==1 and 12 or 14,true)end
b.text(8,436,E==0 and d(-6735)or E<0 and d(-6736)or d(-6737),464,19,true)
local r=#a.w;local al=v(224/r)g.show('weights'..r,8,486,471,560,function()for h=0,1 do for c=1,r do bD(8+h*236+(c-0.5)*al,552,c,1.15)end end end)for h=0,1 do local aI=h==0 and a.l or a.r;local bG=8+h*236
b.text(bG,462,h==0 and d(-6738)or d(-6739),228,17,true)
for c,z in ipairs(a.w)do local e=bG+(c-1)*al+2
if aI[c]then b.cut(e,486,al-4,70);b.text(e,512,d(-6740),al-4,13,true)end
b.box(e,484,al-4,108);b.bold(e,562,z..d(-6734),al-4,19,true)b.hit(e,484,al-4,108,N(function()aI[c]=not aI[c]end),(h==0 and'left 'or'right ')..c)
end
end
b.btn(8,604,464,62,d(-6741),N(function()a.miss=a.miss+at(E);a.i=a.i+1;for c=1,r do a.l[c],a.r[c]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then J(3,d(-6742))
elseif a.miss<=2 then J(2,d(-6743))elseif a.miss<=7 then J(1,d(-6744))
else J(0,d(-6745))end
end
end))b.oy=G
end
end,
[2]=function(ai,Z,aj,R,d,g,b,at,N,J,v)
return function(a,s)local ad=b.Jobs.current and b.Jobs.current.craftId==8 or a.gig~=nil
b.text(16,s-4,d(-6749)..#a.p..d(-466)..a.all..d(-6750)..a.back,410,18)local aM,aN=240+(a.h-a.w)*v(Z/2),176
local aT={};for c,o in ipairs(a.p)do aT[o]=c end
local bm=a.p[#a.p]local aa=(ad and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function ah(o)return(o-1)%a.w,v((o-1)/a.w)end
g.show(aa,4,116,475,520,function()
local a_={};for o=1,a.w*a.h do a_[o]=o end
table.sort(a_,function(k,i)local x,f=ah(k);local h,q=ah(i);if x+f~=h+q then return x+f>h+q end;return k>i end)for S,o in ipairs(a_)do
local x,f=ah(o);local e,n=R.P(x+0.5,f+0.5,0);local A=(x*7+f*13+a.best[1])%11
if o==bm then g.man(e,n+8,56,{coat=1,hat=ad and'bowler'or'cap',legs=2})
elseif o==a.best[#a.best]then g.solid(e-2,n-46,4,46);g.shape({e+2,n-46,e+30,n-38,e+2,n-30,e+2,n-46},3);g.solid(e+2,n-44,20,10)elseif a.free[o]==1 and not aT[o]then
if ad then for k=1,0,-1 do for i=1,0,-1 do local h,q=R.P(x+0.3+k*0.4,f+0.3+i*0.4,0);g.wheat(h,q+4)end end
else g.path({e-4,n-23,e+4,n-23});g.shape({e-8,n-14,e-8,n-27,e-4,n-31,e+4,n-31,e+8,n-27,e+8,n-14},3);g.solid(e-1,n-14,3,14)end
elseif a.free[o]==0 then
if not ad and A%4~=3 then
local w=24+A%3*9
if A%2==0 then R.gable(x+0.14,f+0.14,x+0.86,f+0.86,w,18,A%4==0 and'v'or'u')else R.hip(x+0.14,f+0.14,x+0.86,f+0.86,w,16)end
R.walls(x+0.14,f+0.14,x+0.86,f+0.86,0,w,{nl=3,nr=0,fl=w>30 and 2 or 1,w=3,dark=3})elseif A%3==0 then
for j=0,2 do local h,q=R.P(x+0.2+j*0.1,f+0.86-j*0.04,0);g.path({h-2,q,h-3,q-10,h,q,h+2,q-12})end
g.water(e,n,Z*0.62,aj*0.6)else for S,j in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do R.tree(x+j[1],f+j[2],j[3]+A%3*3,(A+j[3])%4~=0)end end
end
end
for c,o in ipairs(a.p)do
local x,f=ah(o);x,f=x+0.5,f+0.5
local k,i=a.p[c-1],a.p[c+1];local am,aw,an,ax
if k then local h,q=ah(k);am,aw=x-0.5-h,f-0.5-q end
if i then local h,q=ah(i);an,ax=h-x+0.5,q-f+0.5 end
if not am then am,aw=an or 1,ax or 0 end;if not an then an,ax=am,aw end
for j=-2,2 do if ad or at(j)==2 then
local q=j*(ad and 0.18 or 0.12);local bu,br,bv,bs=-aw*q,am*q,-ax*q,an*q
local aV=am~=an or aw~=ax
R.line({x+bu-am*(k and 0.5 or 0.1),f+br-aw*(k and 0.5 or 0.1),0,x+bu+(aV and bv or 0),f+br+(aV and bs or 0),0,x+bv+an*(i and 0.5 or 0.1),f+bs+ax*(i and 0.5 or 0.1),0})
end end
if not ad then R.line({x-0.08,f,0,x+0.08,f,0})end
end
for c=0,a.w do for j=0,a.h*3-1 do R.line({c,j/3+0.08,0,c,j/3+0.25,0})end end
for c=0,a.h do for j=0,a.w*3-1 do R.line({j/3+0.08,c,0,j/3+0.25,c,0})end end
R.line({0,a.h,0,0,0,0,a.w,0,0})R.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{Z,aj,aM,aN})local G=b.oy;b.oy=0
local function bl(o)return N(function()ai.pass(a,o,aT,ad)end)end
b.hit(aM-a.h*Z,aN,(a.w+a.h)*Z,(a.w+a.h)*aj,function(e,w)if not e then return end
local l,j=(e-aM)/Z,(w-aN)/aj;local k,i=v((l+j)/2),v((j-l)/2)if k>=0 and k<a.w and i>=0 and i<a.h and a.free[1+k+i*a.w]==1 then bl(1+k+i*a.w)()end
end,'board')for o=1,a.w*a.h do if a.free[o]==1 then
local x,f=ah(o);local e,w=aM+(x-f)*Z,aN+(x+f+1)*aj
b.hit(e-v(Z/2),w-aj/2,Z,aj,bl(o),'cell')local k,i=ah(bm);if not aT[o]and at(k-x)+at(i-f)==1 then for j=0,2 do b.g:polyline({e-34+j,w,e,w-24+j,e+34-j,w,e,w+24-j,e-34+j,w})end;b.g:polyline({e-24,w,e,w-17,e+24,w,e,w+17,e-24,w})end
end end
b.oy=G
b.btn(8,560,464,60,d(-6751),N(function()J(a.all-#a.p<=2 and 1 or 0,d(-6752)..a.all-#a.p..'. '..d(-6753))end))
end
end,
[3]=function(d,g,b,N,bR,J,v,C,V,bE)
return function(a,s)local a4=v(C(0,b.Odds.s(1)-5)/2)+(b.Odds.has('pack')and 2 or 0);local bh=a.cap+a4
local P,ao,aq=0,0,{}for c=1,#a.w do if a.on[c]==1 then P=P+a.w[c]elseif a.on[c]==0 then ao=ao+1 end end
b.bold(16,s-6,a.trip>a.trips and d(-6757)or d(-6758)..a.trip..d(-466)..a.trips,190,22)b.bold(200,s-6,P..d(-466)..bh..d(-841),220,22)b.text(16,s+20,(ao>0 and d(-6759)..ao or d(-6760))..(a4>0 and d(-6761)..a4 or''),410,17)
local G=b.oy;b.oy=0
local function bA(z)return 34+v(z*0.72)end
local e,ap,a1=74,0,{}local aa='load'for c=1,#a.w do aa=aa..a.on[c]..a.w[c];if a.on[c]==1 then local h=bA(a.w[c])if ap==0 and e+h>410 then ap,e=1,74 end
local n=290
if ap==1 then for S,i in ipairs(a1)do if i[1]<e+h and i[1]+i[2]>e then n=V(n,290-i[2])end end else a1[#a1+1]={e,h}end
aq[#aq+1]={e+h/2,n,h,c};e=e+h+3
elseif a.on[c]==0 then aq[#aq+1]={8+((c-1)%6+0.5)*77,476+v((c-1)/6)*88,bA(a.w[c]),c}end end
g.show(aa,4,128,475,572,function()table.sort(aq,function(k,i)if k[2]~=i[2]then return k[2]<i[2]end;return k[4]<i[4]end)
for S,q in ipairs(aq)do bR(q[1],q[2],q[3])end
bE(196,341,34);bE(276,341,34)g.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for j=0,1 do g.box(62+j*354,240,8,50)end
g.solid(68,298,12,8);g.box(84,297,22,11)
g.solid(58,290,372,4);for c=1,5 do g.path({60+c*61,294,60+c*61,316})end;g.box(60,294,368,22)g.ball(466,312,6,1);g.shape({428,300,464,308,464,316,428,314},1)g.ball(446,367,8,1);g.solid(443,314,6,48);g.solid(74,316,6,59);g.solid(66,372,22,4)
g.lamp(34,374,150)g.path({180,376,180,190,300,190,300,376});for c=0,5 do g.lines(184,194+c*30,112,27,9)end;g.mark({180,376,180,190,300,190,300,376})for c=0,18 do g.path({6+c*26,166,6+c*26,376})end
g.lines(4,134,471,30,5);g.box(4,164,471,6)
g.path({4,376,475,376})for A=0,6 do for c=0,11 do local k,i=14+c*40+A%2*20,392+A*27;g.path({k-9,i+2,k-4,i,k+5,i,k+9,i+2})end end
end)for S,q in ipairs(aq)do local c,h=q[4],q[3]b.bold(q[1]-h/2,q[2]-h*0.5-(h>50 and 10 or 8),tostring(a.w[c]),h,h>50 and 18 or 14,true)
local z=a.on[c]==1 and h or 76;local y=a.on[c]==1 and h or 86
b.hit(q[1]-z/2,q[2]-y,z,y,N(function()if a.on[c]==1 then a.on[c]=0 elseif P+a.w[c]>bh then b.err=d(-6762)..P+a.w[c]..d(-6763)else a.on[c]=1 end
end),(a.on[c]==1 and'off 'or'crate ')..c)end
b.oy=G
b.btn(8,562,464,62,d(-6764),N(function()if P==0 then b.err=d(-6765);return end
for c=1,#a.w do if a.on[c]==1 then a.on[c]=2 end end
a.trip=a.trip+1
if ao==0 then J(a.trip-1<=a.trips and 3 or(a.lv or 1)>=2 and 2 or 1,a.trip-1<=a.trips and d(-6766)or d(-6767))
elseif a.trip>a.trips+1 then J(ao<=2 and 1 or 0,d(-6768)..ao..d(-6769))elseif a.trip>a.trips then b.err=d(-6770)end
end))end
end,
[4]=function(bc,ai,d,bK,bN,g,bO,bP,B,b,N,I,J,v,ae,C)
return function(a,s)
local bn=ai.ILL[a.ill];a.who=a.who or I(900)local bj={};for S,h in ipairs(a.seen)do bj[h]=true end
local a9=a.max-#a.seen
b.text(16,s-4,a9>0 and d(-6817)..a9 or d(-6818),410,19)
local G=b.oy;b.oy=0
g.show('office',8,116,471,322,function()g.mark(g.oval(113,226,76,94,24));g.mark({18,326,36,300,80,288,146,288,190,300,206,326})g.shape({206,168,190,184,206,186},2);g.shape(g.soft({204,124,464,124,464,232,204,232},2),2)
for c=0,2 do ae(4,336+c*27,300)end
g.path({226,296,262,288});for c=0,2 do g.path({232,292+c*3,270,284+c*3})end;g.shape({214,300,226,278,288,278,282,300},2)g.solid(298,290,14,10);g.path({306,290,318,264})g.lines(200,302,271,5,2);g.box(198,300,276,8);g.slope(206,308,264,14,8)
for A=0,4 do for c=0,A do local k=11-A*1.6;g.solid(440-(A*(k+4))/2+c*(k+4)-k/2,242+A*10,k,C(3,k*0.7))end end;g.box(410,236,58,62)g.path({8,320,200,320});g.path({18,320,18,124,190,124,190,320});g.path({104,124,104,320})for A=0,2 do local n=178+A*62;for c=0,4 do ae(c%3==1 and 5 or 4,36+c*33,n)end;g.box(18,n,172,4)end
end)b.rest()b.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)b.cut(0,322,480,26);b.ink(8,322,464,2)local aG=a.seen[#a.seen]local bq=a.name and d(-6819)or aG and B(bO[aG][bn[aG+1]])or B(bN[bP[a.ill]][a.who%2+1])
if aG and not a.name then b.text(220,132,B(bc[aG]),232,15);b.wrapAt(bq,220,154,238,24,3)else b.wrapAt(bq,220,140,238,25,4)end
local h='';for S,c in ipairs(a.seen)do h=h..(h~=''and', 'or'')..B(bK[c][bn[c+1]])end
b.oy=G
b.wrap(d(-6820)..(h==''and d(-6821)or h)..'.',312,444,22,2)
local aA=362
if not a.name then
for c,u in ipairs(bc)do local e,aK=8+(c-1)%2*236,aA+v((c-1)/2)*60
if bj[c]then b.box(e+6,aK+4,216,46);b.text(e+6,aK+18,d(-6822),216,16,true)else b.btn(e,aK,228,54,B(u),N(function()if a9>0 then a.seen[#a.seen+1]=c else b.err=d(-6823)end end))end
end
b.btn(8,548,300,66,d(-6824),N(function()a.name=1 end))else
for c,o in ipairs(a.o)do local e,aK=8+(c-1)%2*236,aA+v((c-1)/2)*60
b.btn(e,aK,c==5 and 464 or 228,54,B(ai.ILL[o][1]),N(function()if o==a.ill then J(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,d(-6825))
else J(0,d(-6826)..b.lower(B(ai.ILL[a.ill][1]))..d(-6827))end
end))end
b.btn(8,548,300,66,d(-6828),N(function()a.name=nil end))
end
b.btn(314,548,158,66,d(-6829),N(function()a.book=1 end))end
end,
[5]=function(d,F,b,T,I,v,C,V)
return function(a,e)local l=b.person
local f=a.v and F.getVehicle(a.v)if e.t then
a.road=(a.road or 0)+e.t
local K=(b.hour or 8)*60+(b.minute or 0)+e.t;K=T(K,0,23*60+59);b.hour,b.minute=v(K/60),v(K%60)end
l.energy=T(l.energy+(e.e or 0),0,100);l.health=T(l.health+(e.h or 0),3,100);l.satiety=T(l.satiety+(e.s or 0),0,100)
l.stress=T((l.stress or 0)+(e.st or 0),0,100);l.mood=T((l.mood or 60)+(e.m or 0),0,100)l.cash=C(0,l.cash+(e.c or 0));l.rations=C(0,(l.rations or 0)+(e.r or 0))local h=''if e.rob then local r=V(l.cash,v(l.cash*e.rob/100)+1);l.cash=l.cash-r;if r>0 then h=' '..d(-6932)..b.dollars(r)..'.'end end
if f and e.k then f.cond=C(0,f.cond+e.k)end
if e.hurt and b.Body then h=h..' '..(b.Body.hurt(l,({'ribs','leg','arm','cut'})[I(4)],d(-6933))or'')end
return h
end
end,
[6]=function(Q,d,U,F,b,m,t,I,C,M)
return function(K,aE)local l=b.person
if not l or t.cur or aE==b.hero then return false end
local f=K=='ride'and F.getVehicle(F.activeVid)or nil
if K=='ride'and(not f or f.hex~=b.hero or f.cond<=0)then return false,d(-6934)end
if f and b.Maim and b.Maim.noWheel(l)then return false,b.Maim.noWheel(l)end
if not m.routeSteps(aE)then return false,d(-6935)end
return Q.tx(function()local D,aD={},aE
while aD and aD~=b.hero do table.insert(D,1,aD);aD=m.routeParent(aD)end
table.insert(D,1,b.hero)local a={m=K,v=f and f.id or nil,path=D,i=1,to=aE,q=0,sp=1,road=0,sky=U.make(D)}t.cur=a
local k,i=m.S(b.hero),m.S(aE)if f and f.kind~='boat'and k and i and k~=i and not m.Cities()[i].ghost and#D>=4 then
local P=0;for c=1,#D-1 do a.i=c;P=P+(b.hero and t.plan(a,1))end;a.i=1
a.ask={pay=C(2,M((b.Civic.meanWeeklyWage(m.Cities()[k])or 20)*0.012*#D)+I(2)),t=M(P*1.04+10),k=I(5)}end
b.screen='way';return true
end)end
end,
[7]=function(bd,U,F,b,m,v,C,M,ag,aW)
return function(a,c)local l,O=b.person,a.path[a.i+1]if a.m=='foot'then
local bi=b.cost(b.hero,O,b.boat)or 8
local z=aW(a)local u,W=bd.stepEnergy(l,bi),C(10,bi*12)*U.SLOW[z]
if z==4 then u=C(1,M(u*1.25))end
if c==2 then return M(W*0.7),C(1,M(u*1.5)),3+(m.T(O)==3 and 4 or 0)+U.ADD[z]end
return M(W),u,z==5 and 3 or 0
end
local f=ag(a);local ae=F.roadClass(O)local bU=F.hexHours(f,ae>=2)
local u=C(1,v(bd.stepEnergy(l,4)*(f.kind=='car'and 0.35 or 0.6)))local ab=f.kind=='car'and(ae==0 and F.spec(f)[9]or 2)or f.kind=='cart'and 2 or 1
local z=aW(a);ab=ab+U.ADD[z]*0.5
return M(bU*60*({1,0.75,1.3})[c]*U.SLOW[z]),c==2 and u+1 or u,M(ab*({1,0.8+U.FAST[z],0.4})[c]+(f.cond<4 and 4 or 0)),f.kind=='car'and(c==2 and 2 or 1)or 0
end
end,
[8]=function(d,aY,B,F,b,m,t,v,M)
return function(a,aJ)t.cur=nil
if a.job and b.hero==a.to then
local a6=M(a.road-a.job.t);local r=a6<=0 and a.job.pay or a6<=60 and v(a.job.pay/2)or 0
b.person.cash=b.person.cash+r
local h=r==0 and d(-6941)or a6>0 and d(-6942)..b.dollars(r)..'.'or d(-6943)..b.dollars(r)..'.'
aJ=(aJ and aJ..' 'or'')..h;b.log(d(-6944),B(aY[a.job.k])..'. '..h)end
b.sel,b.center=b.hero,b.hero
F.syncHere();m.updateRoutes()local h=m.S(b.hero)if h then b.Know.onArrive(h);b.Store.swapActiveTown(h);b.screen='place'else b.screen='map'end
if b.Story then b.Story.check()end
if aJ then b.err=aJ end
if b.Story and b.Story.pending then b.screen='story'end
end
end,
[9]=function(Q,aB,d,F,b,m,t,a0,I,J,v,C,ag)
return function(c)local a,l=t.cur,b.person
if not a or a.ev then return false end
if a.broken then b.err=d(-4836);return false end
local f=ag(a);local O=a.path[a.i+1]if a.m=='ride'then
if not f or f.cond<=0 then return t.stop()end
if f.kind=='car'and(f.fuel or 0)<=0 then b.err=d(-6945);return false end
if f.kind=='boat'and not F.shore(O)then return Q.tx(function()J(a,d(-6946));return true end)end
end
local W,u,ab,bT=t.plan(a,c)local av=(b.hour or 8)*60+(b.minute or 0)
if av+W>t.limit(a)then b.err=d(-6947);return false end
if l.energy-u<Q.cfg.energyStop then b.err=d(-6948);return false end
return Q.tx(function()a.msg,a.sp,a.ask=nil,c,nil;a.road=(a.road or 0)+W
av=av+W;b.hour,b.minute=v(av/60),v(av%60)l.energy=C(0,l.energy-u)b.hero=O;a.i=a.i+1
if f then f.hex=O;if f.kind=='car'then f.fuel=C(0,f.fuel-bT)end end
b.Items.onHexEnter(O);if f then F.activeVid=f.id end;F.syncHere()if ab>0 and I(100)<=ab then
if f and f.kind=='car'and f.cond>2 and b.Fix and a.i<#a.path and I(100)<=60 then b.Fix.breakdown(a)elseif f then f.cond=C(0,f.cond-2);a.msg=f.kind=='car'and d(-6949)or d(-6950)
if f.cond==0 then a.msg=d(-6951)elseif c==2 and I(100)<=12 then a.msg=a.msg..a0(a,{h=-6,hurt=1})end
else l.health=C(3,l.health-3);a.msg=d(-6952)end
end
if a.i>=#a.path then J(a,a.msg);return true end
local h=t.town(a)if h and h~=a.seen then a.seen=h;a.msg=(a.msg and a.msg..' 'or'')..d(-6953)..m.title(m.Cities()[h])..'.'end
a.q=a.q+1
local bX=av>=20*60 and 8 or 0
if not b.noEvents and not a.broken and not h and I(100)<=a.q*9+bX then
local bo=aB[a.m=='foot'and'foot'or'wheels'];local r=I(#bo);if r==a.last then r=r%#bo+1 end
a.ev,a.last,a.q=r,r,0
end
return true
end)end
end,
[10]=function(Q,aB,d,bL,B,b,t,a0,T,a2,I,b7,ag)
return function(c)local a=t.cur;local u=a and a.ev and aB[a.m=='foot'and'foot'or'wheels'][a.ev]
if not u then return false end
local G=u[c+1]if(G[2].c or 0)<0 and b.person.cash<-G[2].c then b.err=d(-6954);return false end
if(G[2].r or 0)<0 and(b.person.rations or 0)<1 then b.err=d(-6955);return false end
return Q.tx(function()local ae=not G[4]or I(100)<=T(G[4][2]+(bL.s(G[4][1])-5)*6,8,95)local e=ae and G[2]or G[5]a.ev=nil;a.msg=B(ae and G[3]or G[6])..a0(a,e)..b7(e,a)if e.fix and b.Fix and a.m=='ride'and ag(a)and ag(a).kind=='car'then b.Fix.breakdown(a,e.fix)end
a2(b.person);return true
end)end
end,
[11]=function(Q,d,b,aZ,t,T,a2,V,b2)
return function()local a,l=t.cur,b.person
if not a or a.ev then return false end
return Q.tx(function()local bp=aZ.newLedger(l)if(l.rations or 0)>0 and l.satiety<60 then l.rations=l.rations-1;l.satiety=T(l.satiety+40,0,100)end
local au=b2(a)b.pause(4)aZ.passNight(bp,au)if a2(l)then b.screen='bio_end';return true end
b.hour,b.minute=8,0
a.q=V(a.q+2,6)a.msg=au=='open'and d(-6960)or au=='tent'and d(-6961)or au=='ride'and d(-6962)or d(-6963)
if(l.illness or 0)>=2 then a.msg=d(-6964)end
if(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)or b.Scene.q[1]or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)then aZ.afterTurn(bp,false)end
return true
end)end
end,
[12]=function(m)
return function(k,i)
local j,ay,c={},{},1
local a5={};for S,a in ipairs(m.Cities()[i].cells)do a5[a]=true end;if m.Cities()[i].stop then a5[m.Cities()[i].stop]=true end
for S,a in ipairs(m.Cities()[k].cells)do j[#j+1]=a;ay[a]=0 end
local Y=m.Cities()[k].stop;if Y and not ay[Y]then j[#j+1]=Y;ay[Y]=0 end
while j[c]do
local o=j[c];c=c+1
if a5[o]then local bx={};while o~=0 do table.insert(bx,1,o);o=ay[o]end;return bx end
for E=1,6 do local aF=m.near(o,E);if aF and not ay[aF]and m.railed(o,aF)then ay[aF]=o;j[#j+1]=aF end end
end
end
end,
[13]=function(b,m,t,b_,b4)
return function(X,aO,az,b6)t.film=nil
if not b.canFilm or not b.person.alive or aO==az then return end
local k,i=m.S(aO),m.S(az);local D
if X=='rail'or X==nil then D=k and i and b_(k,i)end
if not D and X~='air'then local q=i or-1;D=m.roadPath(aO,function(o)return o==az or m.S(o)==q end);if D and X==nil then X='bus'end end
if X=='air'or not D then D=b4(aO,az);if X~='air'then X=X or'bus'end end
if#D<3 then return end
local p={m=X or'rail',path=D,at=1,step=X=='air'and 2 or 1,from=k,to=i,err=b.err,t0=b6,t1=b.elapsed*24+(b.hour or 8),n=0}if#D>40*p.step then p.step=math.ceil(#D/40)end
p.ev=b.screen=='scene'and b.Scene.q[1]~=nil
t.film=p;b.err=nil
end
end,
[14]=function(U,b,m,C,V)
return function(D,_,aH,by,az,bC)local bZ=b.oy;b.oy=0
local bz=m.travel(D,_,aH);local e,s=bz(D[_])
if aH then local x,f=bz(az or D[#D]);local E=C(1,((x-e)^2+(f-s)^2)^0.5)for c=34,V(E,420),22 do local k,i=e+(x-e)*c/E,s+(f-s)*c/E;local u,p=k+(x-e)*12/E,i+(f-s)*12/E;if k>2 and k<478 and u>2 and u<478 and i>90 and i<425 then for j=-1,1 do b.line(k,i+j,u,p+j)end end end end
if bC then U.paint(bC,86,428)end
local bB=by=='hero'local z,y=bB and 23 or 30,bB and 27 or 18
b.cut(e-z,s-y-2,z*2,y*2);b.box(e-z,s-y-2,z*2,y*2);b.box(e-z+1,s-y-1,z*2-2,y*2-2);b.pic(by,e,s-2)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)
b.oy=bZ
end
end,
[15]=function(d,bM,B,b,m,t,v,C,V,aV,bb)
return function(p)local aH=p.m=='air'local _=V(p.at,#p.path)bb(p.path,_,aH,bM[p.m]or'bus')
local a8=(_-1)/C(1,#p.path-1)local y=v(p.t0+(p.t1-p.t0)*a8)%24
b.header((p.from and m.title(m.Cities()[p.from])or d(-5919))..' - '..(p.to and m.title(m.Cities()[p.to])or''),d(-6972)..(y<10 and'0'or'')..y..':00')
b.box(16,440,448,18);b.ink(19,443,v(442*a8),12)local bf=aH and{{'1iz','1iz'},{'1i+','1i+'},{'1i-','1i-'}}
or{{'1j0','1j0'},{'1j1','1j1'},{'1j2','1j2'},{'1j3','1j3'}}
b.wrap(B(bf[v(a8*#bf*0.999)+1]),474,444,26,3)if p.hand then b.btn(8,600,464,70,d(-6980),t.tick)end
b.btn(8,680,464,66,d(-6981),t.land)if not b.dry and not b.hostFilm and not p.hand then aV(p)elseif b.hostFilm then p.wait=true end
end
end,
[16]=function(Q,aB,d,aY,be,U,B,F,b,m,t,bS,v,aP,M,ag,bb,aW)
return function()if t.film then return bS(t.film)end
local a,l=t.cur,b.person
if not a then b.screen=m.S(b.hero)and'place'or'map';return end
if not a.ev and be.gate('way')then return end
local f=ag(a)if a.m=='ride'and not f then a.m,a.v='foot',nil end
bb(a.path,a.i,false,a.m=='foot'and'hero'or f.kind=='car'and'call'or'lorry',nil,aW(a))b.header((a.m=='foot'and d(-6982)or F.name(f)..': ')..m.shortPlace(a.to),d(-6983)..#a.path-a.i..' · '..(#a.path-a.i)*10 ..d(-772))
aP(16,418,d(-8),l.energy,100);aP(246,418,d(-9),l.satiety,100)if f and f.kind=='car'then aP(16,440,d(-4917),f.fuel,F.tank(f))else b.text(16,440,d(-6984)..(l.rations or 0),220,15)end
if f then aP(246,440,d(-6985),f.cond,10)else b.text(246,440,l.tent and d(-6986)or d(-6987),220,15)end
b.line(14,462,466,462)local s=468
if a.ev then
local u=aB[a.m=='foot'and'foot'or'wheels'][a.ev]
b.wrap(B(u[1]),s,444,26,5)for c=1,2 do b.btn(8,630+(c-1)*66,464,60,B(u[c+1][1]),function()t.answer(c)end)end
return
end
be.mark('way',440,470)if a.msg then s=b.wrap(a.msg,s,414,20,3)+2 end
if a.broken and b.Fix then return b.Fix.panel(a,s,'way')end
if a.job then local r=M(a.job.t-(a.road or 0));b.text(16,s,r>=0 and d(-6988)..(r>=60 and v(r/60)..d(-6989)or'')..r%60 ..d(-6990)or d(-6991)..-r,414,18);s=s+22 end
local O=a.path[a.i+1]local k={}if m.W(O)then k[#k+1]=d(-4943)elseif m.T(O)==3 then k[#k+1]=d(-4941)end
if m.B(O)==1 then k[#k+1]=d(-4942)end
if F.roadClass(O)>0 then k[#k+1]=d(-6992)else k[#k+1]=d(-6993)end
local h=m.S(O);if h and not m.Cities()[h].ghost then k[#k+1]=m.title(m.Cities()[h])end
if s<534 then b.text(16,s,d(-4947)..U.ahead(a.sky,a.i+1)..'.',414,18);s=s+22 end
if s<534 then b.text(16,s,d(-4948)..table.concat(k,', ')..'.',414,18)end
local bJ=a.m=='foot'and{{'1jI','1jI'},{'1C8','1C8'}}or{{'1C7','1C7'},{'1C8','1C8'},{'1C6','1C6'}}local bw=a.m=='foot'and{1,2}or{3,1,2}local z=#bw==2 and 230 or 152
for r,c in ipairs(bw)do
local e=8+(r-1)*(z+4);local W,u,ab=t.plan(a,c)
b.card(e,556,z,78,function()t.go(c)end)b.bold(e+4,561,B(bJ[c]),z-8,20,true)b.text(e+4,587,(W>=60 and v(W/60)..d(-6989)or'')..(W%60>0 and W%60 ..d(-4953)or'')..d(-6995)..u,z-8,15,true)b.text(e+4,608,ab>0 and d(-4954)..ab..'%'or d(-6996),z-8,15,true)
end
local bF=f and 113 or 152;local aL={{d(-6997),t.rest},{d(-6998),t.night}}if f then aL[3]={f.kind=='car'and f.fuel<F.tank(f)and d(-6999)or d(-7000),t.fuel}end
aL[#aL+1]={f and d(-7001)or d(-7002),t.onward}
for c,i in ipairs(aL)do b.btn(8+(c-1)*(bF+4),640,bF,52,i[1],i[2])end
local q=t.town(a)if a.ask then
if s<534 then b.text(16,s,d(-7003)..B(aY[a.ask.k])..'.',448,17)end
b.btn(244,698,228,50,d(-7004)..b.dollars(a.ask.pay),function()Q.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
b.btn(8,698,a.ask and 232 or 464,50,q and d(-7005)..m.title(m.Cities()[q])or a.m=='ride'and d(-7006)or d(-7007),t.stop)end
end,
[17]=function(aX,b,v,bY,b0)
return function(c,ac,r)local E,b1,j=aX[c],611+v(bY()/7)*4+r,0
local function L(K)j=j+1;return b0(ac*53+c*7+j,b1,K)end
local aU,H=E[2][L(#E[2])],E[3][L(#E[3])]
if aU==5 then H={3+L(2)}end
local A,ar={},{}local function bV(p)local a7=p==1 and E[4]or E[5]for S=1,12 do local w=a7[L(#a7)];if(not ar[w]or w=='empty'and L(3)==1)and not(w=='garage'and b.year<1905)and not(aU==5 and(w=='garage'or w=='bath'or w=='shop'))then ar[w]=true;return w end end
for S,w in ipairs(a7)do if not ar[w]and not(w=='garage'and b.year<1905)then ar[w]=true;return w end end
return'empty'end
for p,a in ipairs(H)do A[p]={};for o=1,a do A[p][o]='empty'end end
local b3=H[1]>(H[2]or 0)and 1 or L(2)local a3=b3==1 and 1 or H[1];A[1][a3]='hall'
local aA=#H==1 and 1 or#H==2 and 2 or 1+L(2)local au=aA==1 and(a3==1 and H[1]or 1)or L(H[aA]);A[aA][au]='bed';ar.bed=c<4
local bt=c==2 and aU~=5 and{'shop','kitchen'}or{'kitchen','living'}for p,ap in ipairs(A)do for o,w in ipairs(ap)do if w=='empty'then
local K=bt[1];if K and(p==1 or#H==1)and not ar[K]then A[p][o]=K;ar[K]=true;table.remove(bt,1)else A[p][o]=bV(p)end
end end end
local Y={}for p=1,#H-1 do local a=L(H[p+1]);Y[p]={a};if H[p+1]>=3 and c>=3 then Y[p][2]=(a+1+L(H[p+1]-2)-1)%H[p+1]+1;if Y[p][2]==a then Y[p][2]=nil end end end
local ba={};if b.year>=1905 and L(3)>1 then ba.power=1 end;if L(2)==1 then ba.garden=1 end
return{tp=aU,r=A,st=Y,door=a3,up=ba,cond=3+L(3)+c,rentRate=L(90),dog=c>=2 and L(5-c)==1 or nil,n=r}end
end,
[18]=function(aX,bI,d,as,B,b,m,aC)
return function()local ac,c=m.S(b.hero),as.look or 1
local q=ac and m.Cities()[ac]if not q or q.ghost then b.screen='map';return end
b.header(B(aX[c][1]),d(-7044))
local s=72
for r=1,3 do
local i=as.plan(c,ac,r);local bH=b.Market.HOMES[i.tp][4]b.card(8,s,464,162,function()as.burgle(c,r)end)local H={};for p,ap in ipairs(i.r)do H[p]=#ap end
bI.facade(30,s+128,H,bH)b.bold(150,s+12,B(({{'1k5','1k5'},{'1k6','1k6'},{'1k7','1k7'}})[r]),310,21)
b.text(150,s+44,d(-3203)..aC(i.r)..d(-7048)..#i.r..(bH and''or d(-7049)),310,17)local h=i.dog and d(-7050)or B(({
i.up.power and{'1kB','1kB'}or{'1kC','1kC'},
{'1kD','1kD'},i.up.garden and{'1kE','1kE'}or{'1kF','1kF'}})[r])
b.wrapAt(h,150,s+72,312,22,3)s=s+169
end
b.text(16,s+4,d(-7056),448,17)b.btn(8,614,464,60,d(-6181),b.go('street'))end
end,
[19]=function(Q,d,as,b,aC,I,bW,M)
return function(c,ac,b5,r)return Q.tx(function()
local i=as.plan(c,ac,r or 1)local y={k=c,c=ac,b=i,at=i.door,up=0,noise=0,wake=52-c*5+(b5 or 1)*7,left=8+M(aC(i.r)*1.75),got=0,n=0,seen={}}for o=1,aC(i.r)do if bW(y,o)=='bed'and not y.bed then y.bed=o end end
y.own,y.goal=y.bed,y.bed
if i.dog then repeat y.dog=I(aC(i.r))until y.dog~=y.at and y.dog~=y.bed end
y.note=d(-7057)as.get().h=y;b.screen='burgle';return true
end)end
end}