return{[1]=function(a5,M,i,g,ba,bb,H,f,x,bg,N,z,bo,aX,aY,br,R,w,P)
return function(a,e)f.bar(e-4,i(-6423),a.blood,100);f.bar(e+26,i(-6424),a.sleep,20)local C=f.oy
g.show('cut'..a.st..a.case,8,152,471,418,function()br(a)end)f.oy=0
for d,l in ipairs(ba)do if a.v[d]>0 then
local b,m=240+l[1],284+l[2]for c=-20,20,2 do local p=w((1-(c/22)^2)^0.5*27);f.cut(b-p,m+c,p*2,2)end
for c=0,4 do f.g:polyline({b-25,m-7+c,b-8,m-3+c,b+6,m-1+c,b+25,m+5+c})end
for c=0,2 do f.g:polyline({b-4,m-2+c,b+4,m-11+c,b+12,m-15+c});f.g:polyline({b+4,m+2+c,b-3,m+10+c,b-10,m+13+c})end
if a.v[d]==1 then
for c=0,1 do local n={};for h=0,24 do n[#n+1]=w(b+N(h*R/12)*(29+c));n[#n+1]=w(m+P(h*R/12)*(22+c))end;f.g:polyline(n)end
for c=1,a.s[d]do local k=b+(c-(a.s[d]+1)/2)*15;f.cut(k-7,m+23,14,20);for t=0,7 do local p=t<5 and 2+t*2 or 14-t;f.ink(k-z(p/2),m+25+t*2,p,2)end end
elseif a.v[d]==2 then
for c=0,2 do f.line(b-12+c,m-26,b+5+c,m+10);f.line(b+12+c,m-26,b-5+c,m+10)end
for h=-1,1,2 do local n={};for t=0,8 do n[#n+1]=w(b+h*15+N(t*0.7854)*7);n[#n+1]=w(m-32+P(t*0.7854)*7)end;f.g:polyline(n)end
else for c=-2,2 do f.line(b+c*2-2,m-9,b+c*2+2,m+9)end end
if a.v[d]<3 then f.hit(b-34,m-30,68,62,x(function()M.cut.tap(a,d)end),'vessel '..d)end
end end
f.oy=C
e=408
local y=bo(a)f.wrap((a.msg and a.msg..' 'or'')..(y>0 and i(-6425)..y..'. 'or'')..i(-6426)..bg(a)..'.',e,412,22,2)
local l=bb[a.st+1]f.btn(8,462,464,66,a.st+1 ..i(-6427)..H(l)..(a.st==2 and H(a5[a.case])or''),x(function()M.cut.step(a)end))f.btn(8,536,228,60,i(-6428)..a.drip,x(function()if a.drip>0 then a.drip=a.drip-1;a.blood=aX(100,a.blood+20);a.msg=i(-6429);aY(a)else f.err=i(-6430)end end))
f.btn(244,536,228,60,i(-6431)..a.ether,x(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=aX(20,a.sleep+5);a.blood=a.blood-4;a.msg=i(-6432);aY(a)else f.err=i(-6433)end end))
f.text(16,604,i(-6434),448,17)end
end,
[2]=function(i,aK,g,H,f,x,J,z,U,bs,w)
return function(a,e)f.text(16,e-4,i(-6444)..a.n..i(-466)..a.last..i(-6445)..a.bad..i(-6446),400,19)
g.show('piano',8,114,471,380,bs)local C=f.oy;f.oy=0
local Y=a.look and a.q or a.put;local y=a.look and a.n or#a.put
local ac,aj
for d=1,y do
local b,m=54+(Y[d]-1)*93,152+z((d-1)*190/U(1,a.n-1))if ac then local q=U(1,((b-ac)^2+(m-aj)^2)^0.5);local k,o=(b-ac)/q,(m-aj)/q;for c=18,q-22,9 do f.line(ac+k*c,aj+o*c,ac+k*(c+4),aj+o*(c+4))end end
for c=-15,15 do local p=w((1-(c/16)^2)^0.5*16);f.ink(b-p,m+c,p*2,1)end
for c=-11,11 do local p=w((1-(c/12)^2)^0.5*12);f.cut(b-p,m+c,p*2,1)end
f.bold(b-15,m-12,tostring(d),30,20,true)ac,aj=b,m
end
f.oy=C
e=362
for d=1,5 do local b=8+(d-1)*93
f.box(b,e,92,178);f.box(b+1,e+1,90,176);if d>1 and d~=4 then f.ink(b-23,e,45,96)end
f.bold(b,e+140,H(aK[d]),92,21,true)if not a.look then f.hit(b,e,92,178,x(function()local O=#a.put+1
if a.q[O]~=d then
a.bad=a.bad+1;a.put,a.look={},1;a.note=i(-6447)..O-1 ..i(-6448)..H(aK[a.q[O]])..'.'
if a.bad>3 then J(0,i(-6449))end
return
end
a.put[O]=d;a.note=nil
if O==a.n then
if a.n==a.last then local h=a.bad+a.peek;J(h==0 and 3 or h<=2 and 2 or 1,h<=2 and i(-6450)or i(-6451))
else a.n,a.put,a.look,a.note=a.n+1,{},1,i(-6452)end
end
end),i(-6453)..d)end
end
f.text(16,546,a.note or a.look and i(-6454)or i(-6455)..#a.put..i(-466)..a.n,448,19)
if a.look then f.btn(8,578,464,70,i(-6456),x(function()a.look,a.note=nil,nil end))else f.btn(8,578,464,70,i(-6457),x(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
end,
[3]=function(aB,aC,E,as)
return function(a,bq)
local bu,Y=aC(),{}local bD=aC()for d=1,bq+3 do local n=bD[d]for X=1,30 do
local u=E(6);if u>2 and E(2)==1 then u=E(2)end
local p={n,u,u<=2 and(n+E(5)-1)%6+1 or nil}local aZ;for X,c in ipairs(Y)do if c[2]<=2 and c[3]==n and c[1]==p[3]then aZ=true end end
if not aZ and as(bu,p)then Y[#Y+1]=p;break end
end
end
a.w,a.n,a.seed=Y,0,E(900)for X=1,60 do a.at=aC();if aB(a.at,Y)<=#Y-3 then break end end
end
end,
[4]=function(M,ay,i,H,f,x,aB,J,z,as,U)
return function(a,e)f.text(16,e-4,i(-6467),90,18);f.text(110,e-4,i(-6468)..a.n..i(-6469),220,18,true);f.text(340,e-4,i(-6470),88,18,true)e=e+28
for d=1,6 do
f.pause(3)local n=a.at[d];local b,m=8+(d-1)%3*156,e+z((d-1)/3)*162
local a1,ab=false,true
for X,p in ipairs(a.w)do if p[1]==n then a1=true;if not as(a.at,p)then ab=false end end end
f.card(b,m,152,156);if a.pick==d then for c=2,5 do f.box(b+c,m+c,152-c*2,156-c*2)end end
f.Face.coarse=true;f.Face.who(b+30,m+12,0.951,{name='guest '..a.seed..' '..n,fem=n%2==0,age=20+(a.seed+n*37)%50,craftId=11},a1 and(ab and 1 or 2)or nil);f.Face.coarse=nil
f.cut(b+6,m+124,140,26);f.bold(b+6,m+125,H(ay[n]),140,19,true)f.hit(b,m,152,156,x(function()M.quiz.swap(a,d)end),'seat '..d)end
e=e+332
local bc={{'1b7','1b7'},{'1b8','1b8'},{'1b9','1b9'},{'1bA','1bA'},{'1bB','1bB'},{'1bC','1bC'}}
for d,p in ipairs(a.w)do
local m=e+(d-1)*27;f.box(18,m+3,16,16);if as(a.at,p)then f.ink(20,m+5,12,12)end
f.text(44,m,H(ay[p[1]])..': '..H(bc[p[2]])..(p[3]and H(ay[p[3]])or''),420,19)end
e=e+#a.w*27+8
f.btn(8,U(e,600),464,54,i(-6477),x(function()local aV=#a.w-aB(a.at,a.w);J(aV==1 and 1 or 0,aV==1 and i(-6478)or i(-6479))end))
end
end,
[5]=function(i,f,J)
return function(a,y)local d=a.on
if a.s[d]==a.a[d]then f.err=i(-6484);return end
a.s[d]=a.s[d]+y;a.left=a.left-1
local ag=true
if a.s[d]>a.a[d]then a.s[d]=0;a.left=a.left-1;a.msg=i(-6485)elseif a.s[d]==a.a[d]then a.msg=i(-6486)else a.msg=nil end
for c=1,#a.a do if a.s[c]~=a.a[c]then ag=false end end
if ag then J(a.left>=3 and 3 or a.left>=1 and 2 or 1,i(-6487));return end
if a.left<=0 then J(0,i(-6488));return end
if a.s[d]==a.a[d]then for c=1,#a.a do if a.s[c]~=a.a[c]then a.on=c;break end end end
end
end,
[6]=function(M,i,aL,g,H,f,x,be,J,z,U,w)
return function(a,e)local y=#a.a;local p=z(400/y)f.text(16,e-4,i(-6493)..a.left,400,20)g.show('lock'..y,8,114,471,404,function()be(y)end)
local C=f.oy;f.oy=0
for d=1,y do
local b=40+z((d-0.5)*p);local ab=a.s[d]==a.a[d]local bp=346-z(a.s[d]*110/(ab and a.a[d]or U(a.a[d]+1,10)))local I=bp-46
local n,aD={},false
for c=0,7 do local m=142+(I-144)*c/7;n[#n+1]=b+(aD and 13 or-13);n[#n+1]=w(m);aD=not aD end;f.g:polyline(n)
if ab then f.ink(b-15,I,30,360-I);f.cut(b-15,234,30,2)else f.cut(b-15,I,30,360-I);for c=0,1 do f.box(b-15+c,I+c,30-c*2,360-I-c*2)end;for c=I+8,352,8 do f.line(b+2,c,b+12,c)end end
if a.on==d and not ab then f.g:polyline({b-8,372,b,364,b+8,372,b-8,372});f.ink(b-2,370,4,12)end
f.hit(b-34,110,68,262,x(function()a.on=d end),'pin '..d)end
for c=0,1 do for b=24,452,12 do f.line(b,234+c,b+7,234+c)end end
f.oy=C
for d=1,y do local b=40+z((d-0.5)*p);if a.on==d then f.box(b-40,394,80,30)end;f.bold(b-42,398,M.lock.word(a,d),84,18,true)end
f.wrap(a.msg or(aL.has('eye')or aL.s(6)>=7)and a.a[a.on]>a.s[a.on]and i(-6494)..(a.a[a.on]-a.s[a.on])..'.'or i(-6495),434,444,22,2)
for d,u in ipairs({{'1bW','1bW'},{'1bX','1bX'},{'1bY','1bY'}})do f.btn(8+(d-1)*156,486,152,76,H(u),x(function()M.lock.push(a,d)end))end
f.btn(8,572,464,56,i(-6499),x(function()a.quit=1;J(0,i(-6500))end))
end
end,
[7]=function(i,W,bd,E,J,U)
return function(a,d)if a.t[d]then return end
local q=bd(d,a.a);a.left=a.left-1
if q==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and i(-6505)
if a.i>3 then a.open=1;a.left=U(1,a.left);a.msg=i(-6506)else a.a=(a.a+2+E(W-5))%W+1 end
if a.i<=3 and a.left<=0 then a.msg=nil;J(0,i(-6507))end
return
end
a.t[d]=q==1 and 3 or q<=3 and 2 or q<=5 and 1 or 4
a.msg=({i(-6508),i(-6509),i(-6510),i(-6511)})[a.t[d]]
if a.left<=0 then a.msg=nil;J(0,i(-6512))end
end
end,
[8]=function(g,W,N,z,R,P)
return function(aF)local b,e=240,294
if aF then
for d=6-aF,5 do local k,o=176+d%3*62,372-z(d/3)*66;g.path({k-8,o-14,k+8,o-14});g.shape({k-22,o+20,k-26,o,k-14,o-20,k-8,o-28,k+8,o-28,k+14,o-20,k+26,o,k+22,o+20},d%2==0 and 3 or 2,1)end
g.lines(128,396,220,24,3);g.box(124,150,228,272)
g.ball(420,284,10,1,26);g.shape({360,128,452,150,452,424,360,444},4);g.box(112,138,252,296)else
g.ball(b,e,12,1);for d=0,3 do local k=d*R/2+0.4;g.limb(b,e,5,b+N(k)*46,e+P(k)*46,4,2);end
g.ball(b,e,56,3);g.ball(b,e,62,2)for d=1,W do local k=(d-1)/W*2*R-R/2;g.path({b+N(k)*64,e+P(k)*64,b+N(k)*76,e+P(k)*76})end
g.ball(b,e,80,2);g.ball(b,e,148,2)for d=0,3 do g.ball(d%2==0 and 60 or 420,d<2 and 142 or 446,8,3)end
end
if not aF then g.slope(36,124,408,340,9)end
g.box(36,124,408,340);g.box(28,116,424,354)end
end,
[9]=function(aG,M,i,g,W,f,x,N,J,R,w,P,a_)
return function(a,e)local C=f.oy
if a.open then
f.bold(16,e-4,i(-6515)..a.bags..i(-466)..aG,400,20)
g.show('vault'..a.bags,8,114,471,472,function()a_(aG-a.bags)end)f.wrap(a.msg or i(-6516)..a.left..'.',462,444,24,2)f.btn(8,516,464,70,i(-6517)..a.left,x(M.safe.take))
f.btn(8,594,464,60,i(-6518),x(function()J(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and i(-6519)or i(-6520))end))
return
end
f.text(16,e-4,i(-6521)..a.i..i(-6522)..a.left,400,20)g.show('safe',8,114,471,472,function()a_()end)f.oy=0
for d=1,W do
local k=(d-1)/W*2*R-R/2;local b,m=w(240+N(k)*114),w(294+P(k)*114)
local u=a.t[d]if u then
f.cut(b-17,m-15,34,30)if u==4 then f.ink(b-3,m-3,6,6)else for c=1,u do for h=0,1 do local n={};for t=-3,3 do n[#n+1]=w(b-12+N(t*0.3)*(c*8+h));n[#n+1]=w(m+P(t*0.3)*(c*8+h))end;f.g:polyline(n)end end;f.ink(b-14,m-2,4,4)end
else f.text(b-18,m-10,tostring(d*5),36,18,true)end
f.hit(b-21,m-21,42,42,x(function()M.safe.listen(a,d)end),'mark '..d)end
f.oy=C
f.wrap(a.msg or i(-6523),462,444,24,2)f.btn(8,594,464,60,i(-6524),x(function()a.quit=1;J(0,i(-6525))end))
end
end,
[10]=function(v,g)
return function(d,s,r)local b,e=v.P(s,r,13)if d==1 then g.ball(b-2,e-4,1.4);g.ball(b+5,e-3,1.2);g.shape({b-11,e,b+10,e,b+10,e-8,b-11,e-1},2)elseif d==2 then g.lines(b-6,e-11,12,5,2);g.box(b-7,e-16,14,16);g.solid(b-8,e-18,16,2)
elseif d==3 then g.path({b,e-11,b,e-16,b,e-11,b+4,e-10});g.ball(b,e-11,7,2);g.shape({b-11,e,b-10,e-14,b,e-23,b+10,e-14,b+11,e},1)else g.ball(b,e-6,2);g.shape({b-12,e-9,b-9,e-16,b+9,e-16,b+12,e-9},4);g.box(b-12,e-9,24,9)end
v.flat(s-0.27,r-0.27,s+0.27,r+0.27,13,0);v.walls(s-0.27,r-0.27,s+0.27,r+0.27,0,13,{dark=3})
end
end,
[11]=function(M,v,i,aJ,g,a9,f,S,x,J,z,U,bw,bx,by,bA,bB,a0)
return function(a,e)local bv,at,ai,aR,aS=bw(a)
f.text(16,e-4,i(-6541)..a.bag..i(-6542)..a.seen..i(-6543),410,18)f.bold(16,e+20,a.blind>0 and i(-6544)..a.blind or i(-6545)..({i(-6546),i(-6547),i(-6548)})[a.nx],410,19)
local Q='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for d in pairs(a.g)do Q=Q..','..d end
g.show('shop'..a.n..':'..#Q..Q:sub(1,22),4,134,475,492,function()local F={}for o=1,6 do for k=1,6 do local bf=aJ[a.m][o]:sub(k,k)local aT=k*10+o
if k==a.x and o==a.y then F[#F+1]={k+o+0.2,1,k,o}end
if k==at and o==ai then F[#F+1]={k+o+0.1,2,k,o}end
if o<6 and bf=='#'then F[#F+1]={k+o,3,k,o}elseif a.g[aT]then F[#F+1]={k+o,4,k,o,a.g[aT]}end
end end
table.sort(F,function(n,c)if n[1]~=c[1]then return n[1]>c[1]end;return n[3]>c[3]end)
for X,u in ipairs(F)do
local s,r=u[3]-0.5,u[4]-0.5;local b,j=v.P(s,r,0)if u[2]==1 then g.man(b,j+5,50,{coat=1,hat='cap'})elseif u[2]==2 then g.man(b,j+5,54,{coat=2,legs=1,belt=true,face=(aR-aS)<0 and-1 or 1,back=aR+aS<0,arms={22,60,-14,46}})elseif u[2]==3 then
for c=0,2 do v.round(s-0.28+c*0.28,r-0.1+c%2*0.2,5,c%2==0 and 4 or 3,34,44+c%2*5)end
v.flat(s-0.44,r-0.4,s+0.44,r+0.4,34,0)for c=1,2 do v.line({s-0.44,r+0.4,c*11,s+0.44,r+0.4,c*11});for h=0,4 do local k,o=v.P(s-0.36+h*0.18,r+0.4,c*11);g.box(k-2,o-6-h%2*2,4,5+h%2*2)end end
v.walls(s-0.44,r-0.4,s+0.44,r+0.4,0,34,{dark=3})else bB(u[5],s,r)end
end
for d in pairs(bv)do bx(z(d/10)-1,d%10-1)end
local q=aJ[a.m][6]:find('D');v.line({q-0.85,5.15,0,q-0.15,5.15,0,q-0.15,5.85,0,q-0.85,5.85,0,q-0.85,5.15,0});for c=1,4 do v.line({q-0.85+c*0.14,5.2,0,q-0.85+c*0.14,5.8,0})end
v.line({q-1,5,0,q-1,6,0,q,6,0,q,5,0})for c=0,2 do local k,o=v.P(1+c*1.8,0,26);local h,L=v.P(2.2+c*1.8,0,26);for t=0,4 do local l,m=k+(h-k)*(t+0.5)/5,o+(L-o)*(t+0.5)/5;g.box(l-3,m-9-t%2*3,6,9+t%2*3)end;g.path({k,o,h,L});g.path({k,o+2,h,L+2})end
for c=0,1 do local k,o=v.P(0,1+c*2.2,20);local h,L=v.P(0,2.3+c*2.2,20);g.path({k,o,h,L,h,L-30,k,o-30,k,o,(k+h)/2,(o+L)/2,(k+h)/2,(o+L)/2-30});g.path({k,o-15,h,L-15})end
g.board(6,5,62)end,{38,23,240,206})local C=f.oy;f.oy=0
for d=1,4 do local k,o=a.x+({1,-1,0,0})[d],a.y+({0,0,1,-1})[d]
if not a0(a,k,o)then local b,m=240+(k-o)*38,206+(k+o-1)*23;f.hit(b-37,m-22,74,44,function(n,c)if n then local l,u=(n-240)/38,(c-206)/23;local h,L=z((l+u)/2)+1,z((u-l)/2)+1;if S(h-a.x)+S(L-a.y)==1 and not a0(a,h,L)then k,o=h,L end end
x(function()M.shelf.go(a,k,o)end)()
end,k..':'..o);if not(k==at and o==ai)then f.g:polyline({b-30,m,b,m-18,b+30,m,b,m+18,b-30,m})end end
end
f.oy=C
f.text(16,480,i(-6549)..U(0,a9-a.n),448,17)
f.btn(8,506,228,62,i(-4784),x(function()a.n=a.n+1;bA(a);by(a)end))f.btn(244,506,228,62,i(-6550)..a.coin,x(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;f.err=i(-6551)else f.err=i(-6552)end end))
f.btn(8,576,464,56,i(-6553),x(function()a.quit=1;J(0,i(-6554))end))end
end,
[12]=function(an,f,N,R,w,P)
return function(b,e,d,t)local C=f.oy
if d>=6 then local p,B=w(t*1.5),w(t*0.85);f.cut(b-p,e-B,p*2,B*2);f.box(b-p,e-B,p*2,B*2);f.box(b-p+4,e-B+4,p*2-8,B*2-8)
if t>16 then for h=-1,1,2 do for c=0,5 do f.line(b+h*(p-8)-3,e-B+10+c*4,b+h*(p-8)+3,e-B+8+c*4)end end end
f.bold(b-p,e-(t>16 and 13 or 9),an[d][1],p*2,t>16 and 22 or 15,true);return end
for c=0,1 do local n={};for k=0,20 do n[#n+1]=w(b+N(k*0.31416)*(t-c));n[#n+1]=w(e+P(k*0.31416)*(t-c)+C)end;f.g:polyline(n)end
if t>16 then
local n={};for k=0,35 do local h=k*R/18*1;local l=k%2==0 and t-4 or t-1;n[#n+1]=w(b+N(h)*l);n[#n+1]=w(e+P(h)*l+C)end;f.g:polyline(n)end
f.bold(b-t,e-(t>16 and 12 or 8),an[d][1],t*2,t>16 and 21 or 15,true)end
end,
[13]=function(an,ao,i,g,H,f,x,aQ,bh,z)
return function(a,e)local a6={1,5,10,25,50,100,200}local function aE(y)return'$'..y//100 ..'.'..(y%100<10 and'0'or'')..y%100 end
local c=a.q[a.i];local av,y=0,#a.put
for X,d in ipairs(a.put)do av=av+a6[d]end
g.show('till',8,92,471,362,bh)local C=f.oy;f.oy=0
f.Face.who(22,112,1.1,{name='buyer'..c[3],fem=c[3]==1 or c[3]==5,age=({45,12,33,74,38})[c[3]],craftId=9},a.bad>0 and 2 or nil)f.text(146,100,H(ao.BUYER[c[3]]),224,17)f.text(146,130,i(-1265)..aE(c[1]),220,21);f.text(146,158,i(-6558)..aE(c[2]),220,21)
f.text(16,254,i(-6559)..aE(av),330,19)for d,O in ipairs(a.put)do aQ(30+(d-1)%14*32,304,O,O>=6 and 11 or 10+O)end
f.oy=C
e=352
for d=1,7 do local b,m=8+(d-1)%4*117,e+z((d-1)/4)*88;aQ(b+56,m+40,d,d>=6 and 34 or 25+d*3);f.hit(b,m,112,82,x(function()if#a.put<14 then a.put[#a.put+1]=d end end),an[d][1]..(d<6 and i(-6560)or''))end
f.btn(359,e+92,113,74,i(-6561),x(function()a.put[#a.put]=nil end))f.btn(8,e+182,464,66,i(-6562),x(function()ao.change(a,av,y)end))if a.note then f.text(16,e+252,a.note,448,17,true)else f.text(16,e+252,i(-6563)..a.i..i(-1745),448,17,true)end
end
end,
[14]=function(g,z,w)
return function(b,e,l,d,t)local G=l/2;local aa,j=b+G,e+l-10
if d==1 then for c=0,4 do g.tree(w(aa+({-18,14,-2,-26,26})[c+1]*l/84),w(j-({0,3,14,22,26})[c+1]*l/84),w((34+(t+c)%3*4)*l/84),(t+c)%3>0)end
elseif d==2 then g.tree(w(b+l*0.82),w(e+l*0.62),w(l*0.3));g.water(aa,e+G+4,l*0.38,l*0.24)
elseif d==3 then g.house(aa-l*0.06,j,l*0.42);if t%2==0 then g.tree(w(b+l*0.86),w(j),w(l*0.34))end;if l>70 then g.house(aa+l*0.08,j-l*0.36,l*0.3)end
elseif d==4 then g.hill(aa-8,j,l*0.34,l*0.3);g.hill(aa+l*0.14,j-l*0.22,l*0.28,l*0.26)
elseif d==5 then for c=0,5 do g.wheat(b+l*(0.22+c%3*0.28),e+l*(0.46+z(c/3)*0.42))end
else for c=0,2 do local k,o=b+l*(0.25+c*0.24),e+l*(0.4+(c+t)%3*0.2);g.path({k-6,o,k-3,o-7,k,o,k+3,o-8,k+6,o})end end
end
end,
[15]=function(ao,ap,i,g,f,x,E,z,bk)
return function(a,e)local l=z(460/a.w);local ad,I=240-z(l*a.w/2),118
local bC=a.gig==nil and ap.current and(ap.current.roleId==61 or ap.current.roleId==62 or ap.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+E(50)f.text(16,e-4,i(-6567)..a.left,410,20)g.show('seek'..a.w..':'..a.seed,4,I-2,475,I+a.w*l+2,function()
for o=a.w,1,-1 do for k=1,a.w do local t=(k*11+o*17+k*o*5+a.seed)%12
local d=bC and(t<7 and 3 or t<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[t+1]bk(ad+(k-1)*l,I+(o-1)*l,l,d,t)end end
for d=0,a.w do for c=0,a.w*4-1 do g.path({ad+d*l,I+c*l/4+3,ad+d*l,I+c*l/4+11});g.path({ad+c*l/4+3,I+d*l,ad+c*l/4+11,I+d*l})end end
end)local C=f.oy;f.oy=0
for o=1,a.w do for k=1,a.w do
local b,m=ad+(k-1)*l,I+(o-1)*l;local d=k*10+o;local r=a.t[d]if r then local G=b+z(l/2);local B=m+z(l/2)-24;f.cut(G-22,B-4,44,52);f.box(G-20,B,40,34);f.box(G-18,B+2,36,30);f.ink(G-2,B+34,4,14);f.bold(G-20,B+5,r>=4 and'4+'or tostring(r),40,23,true)
else f.hit(b,m,l,l,x(function()ao.dig(a,k,o)end),k..':'..o)end
end end
f.oy=C
local aq=I-18+a.w*l+12
f.wrap(a.n==0 and i(-6568)or i(-6569),aq,444,22,2)
end
end,
[16]=function(K,D)
return function(h)local c,ag,d={{h.x,h.y,h.t,h.up or 0,0}},{},1
while c[d]do
local l=c[d];d=d+1
for q=1,6 do
local b,e,s=l[1]+({1,-1,0,0,0,0})[q],l[2]+({0,0,1,-1,0,0})[q],0
if q==6 then s=l[4]+1 end
if b>=1 and b<=D and e>=1 and e<=D and(q<6 or b==h.gx and e==1)and l[3]+1<=30 then
if s==2 then return l[5]+1 end
local Q=((l[3]+1)*100+b*10+e)*2+s
if not ag[Q]and not K.seen(h,b,e,l[3]+1)then ag[Q]=true;c[#c+1]={b,e,l[3]+1,s,l[5]+1}end
end
end
end
end
end,
[17]=function(a4,K,i,D,f,S)
return function(b,e,aA)local h=f.Prison.e
if not h or h.over then return false end
if not aA and(S(b-h.x)+S(e-h.y)>1 or b<1 or b>D or e<1 or e>D)then return false end
if aA and not(h.x==h.gx and h.y==1)then f.err=i(-6589);return false end
return a4.tx(function()local bm=K.guard(h,h.t)
local at,ai=h.x,h.y
h.t=h.t+1;h.x,h.y=b,e;h.say=nil
if aA then h.up=(h.up or 0)+1 else h.up=nil end
if h.up==2 then h.over,h.win=true,true;h.say=i(-6590);return true end
local l=K.seen(h,b,e,h.t)local j=K.guard(h,h.t)if ai==h.gr and e==ai and b==bm and j==at then l=3 end
if l then
if h.left>0 then h.left=h.left-1;h.up=nil;h.say=l==3 and i(-6591)or i(-6592)
else h.over=true;h.say=l==3 and i(-6593)or i(-6594)end
elseif h.t>=30 then h.over=true;h.say=i(-6595)end
return true
end)end
end,
[18]=function(K,v,D,g,S)
return function(h)local F={}local bl,bn,bi=K.guard(h,h.t)for e=1,D do for b=1,D do
if b==h.x and e==h.y and not(h.over and h.win)then F[#F+1]={b+e+0.2,1,b,e}end
if b==bl and e==bn then F[#F+1]={b+e+0.1,2,b,e}end
if h.box[b*10+e]then F[#F+1]={b+e+(0.3),3,b,e}end
end end
table.sort(F,function(n,c)if n[1]~=c[1]then return n[1]>c[1]end;return n[3]>c[3]end)for X,u in ipairs(F)do
local s,r=u[3]-0.5,u[4]-0.5;local b,j=v.P(s,r,0)if u[2]==1 then g.man(b,j-(h.up==1 and 26 or-4)-(h.box[u[3]*10+u[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=h.up and{8,100,-8,92}or nil})
elseif u[2]==2 then local q=bi;g.man(b,j+4,48,{coat=1,hat='helm',face=q,belt=true,arms={14,60,-14,46},hold=function(A,aP)g.limb(A(16*q),aP(48),1,A(20*q),aP(104),0.7,1)end})else v.line({s-0.1,r+0.42,0,s-0.1,r+0.42,15});v.flat(s-0.42,r+0.02,s+0.2,r+0.42,15,0);v.walls(s-0.42,r+0.02,s+0.2,r+0.42,0,15,{dark=3});v.flat(s+0.06,r-0.3,s+0.42,r+0.02,22,0);v.walls(s+0.06,r-0.3,s+0.42,r+0.02,0,22,{dark=3})end
end
local ah={}for d=1,2 do local k,o=K.light(h,d,h.t);ah[d]={k,o}end
local function af(b,e)for d=1,2 do if S(ah[d][1]-b)+S(ah[d][2]-e)<=1 then return true end end end
for e=1,D do for b=1,D do if af(b,e)then for c=0,1 do local q=0.03+c*0.04
if not af(b+1,e)then v.line({b-q,e-1,0,b-q,e,0})end;if not af(b-1,e)then v.line({b-1+q,e-1,0,b-1+q,e,0})end
if not af(b,e+1)then v.line({b-1,e-q,0,b,e-q,0})end;if not af(b,e-1)then v.line({b-1,e-1+q,0,b,e-1+q,0})end
end end end end
for e=1,D do for b=1,D do
local aW=false;for d=1,2 do if S(ah[d][1]-b)+S(ah[d][2]-e)<=1 then aW=true end end
if not aW then for c=0,3 do local u=c/4+0.1;v.line({b-1+u,e-1,0,b-1+u,e,0})end end
end end
local ak,al=v.P(h.gx-0.5,0,0);for c=-1,1 do g.path({ak+c,al,ak+c+2,al-30,ak+c,al-64})end;for c=1,5 do g.path({ak-3,al-c*10,ak+5,al-c*10-2})end
local Z,_=v.P(0,0,0)g.ball(Z,_-84,5,2);g.box(Z-16,_-92,32,20);g.shape({Z-24,_-92,Z,_-112,Z+24,_-92},4);g.lines(Z-12,_-72,24,80,4);g.box(Z-12,_-72,24,78)
for d=0,27 do for l=1,2 do local u=d/4;local b,e=v.P(l==1 and u or 0,l==1 and 0 or u,56);g.path({b-3,e-6,b+3,e-1});g.path({b+3,e-6,b-3,e-1})end end
for l=1,2 do for m=1,5 do v.line(l==1 and{0,0,m*9,D,0,m*9}or{0,0,m*9,0,D,m*9});for d=0,13 do local u=(d+m%2*0.5)/2;v.line(l==1 and{u,0,m*9-9,u,0,m*9}or{0,u,m*9-9,0,u,m*9})end end end
g.board(D,D,56)end
end,
[19]=function(K,aH,aI,i,D,aM,aN,g,aO,f,bE)
return function()local h=f.Prison.e
if not h then f.screen='prison';return end
if not h.over and aO.gate('escape')then return end
f.header(i(-6596),h.over and(h.win and i(-6597)or i(-6598))or i(-6599).. 30-h.t)
g.show('yard'..h.t..':'..h.x..h.y..h.o[1]..h.o[2]..h.gx..(h.up or 0)..(h.over and 1 or 0),8,88,471,486,function()bE(h)end,{aH,aI,aM,aN})if f.dry then return end
if not h.over then
local C=f.oy;f.oy=0
local function aq(b,e)return aM+(b-e)*aH,aN+(b+e-1)*aI end
for o=1,D do for k=1,D do if K.seen(h,k,o,h.t+1)then local b,e=aq(k,o);for c=0,1 do f.line(b-9,e-5+c,b+9,e+5+c);f.line(b+9,e-5+c,b-9,e+5+c)end end end end
for d=1,4 do local s,r=h.x+({1,-1,0,0})[d],h.y+({0,0,1,-1})[d]if s>=1 and s<=D and r>=1 and r<=D then local b,e=aq(s,r);for c=0,1 do f.g:polyline({b-24+c,e,b,e-14+c,b+24-c,e,b,e+14-c,b-24+c,e})end;f.hit(b-31,e-18,62,36,function()K.go(s,r)end,s..':'..r)end end
f.oy=C
end
if h.over then f.wrap(h.say,470,444,28,4);f.btn(8,620,464,70,h.win and i(-6600)or i(-6601),function()f.Prison.escaped(h.win)end);return end
f.wrap(h.say or h.x==h.gx and h.y==1 and i(-6602)or i(-6603),478,410,22,3)
aO.mark('escape',440,478)f.btn(8,560,464,64,i(-6604),function()K.go(h.x,h.y)end)f.btn(8,632,464,64,(h.up==1 and i(-6605)or i(-6606)),function()K.go(h.x,h.y,true)end)
end
end,
[20]=function(g)
return function(aU)g.show('hall'..aU,8,172,471,432,function()if aU~=2 then
for h=-1,1,2 do local b=240+h*222;g.solid(b-9,206,18,12);for d=0,2 do g.box(b-12,224+d*40,24,16)end;g.lines(b-6,218,12,190,3);g.box(b-6,216,12,194)end
for d=0,2 do local e=230+d*40;g.shape({24,e,240,e+3,456,e,456,e+4,240,e+7,24,e+4},d==1 and 2 or 1)end
end
g.solid(8,410,464,4);for d=0,15 do g.path({8+d*31,432,60+d*24,414})end
local a8={'cap','bowler',false,'scarf','cap',false,'top'}for au=0,1 do for d=0,8-au%2 do
local b,m=24+d*54+au%2*27,412-au*44;local y=d*5+au*3
g.man(b,m,128,{coat=y%3==0 and 4 or y%3==1 and 2 or 3,legs=2,hat=a8[y%7+1]or nil,fem=y%7==3,face=b<240 and 1 or-1,arms=y%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for h=-1,1 do local b=240+h*150;g.ball(b,194,6,2);g.shape({b-24,192,b-8,180,b+8,180,b+24,192},1);for d=-2,2 do g.path({b+d*10,200,b+d*17,216})end end
g.mark({8,172,471,172,471,180,8,180})end)end
end,
[21]=function(ae,E)
return function(a)local d=a.kind[a.i]a.tip=nil
if d==1 then
local q;repeat q=E(#ae)until q~=a.last;a.last=q
local p=2+E(#ae[q]-2);a.doc,a.wr,a.bad=q,p,ae[q][p][1]
elseif d==2 then
a.num,a.put={},{}local V={}for c=1,6 do local y=1+E(a.lv==1 and 3 or 4);a.num[c]=y;for X=1,y do V[#V+1]=c end end
while#V>24 do for O=#V,1,-1 do local c=V[O];if a.num[c]>1 then a.num[c]=a.num[c]-1;table.remove(V,O);break end end end
if a.lv==1 then a.put=V else while#V>0 do a.put[#a.put+1]=table.remove(V,E(#V))end end
a.bad=E(6);a.off=a.num[a.bad]<=1 and 1 or E(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=E(2),E(5),E(6)end
end
end,
[22]=function(g)
return function(d,b,j)
if d==1 then g.path({b-13,j-9,b+13,j-9});g.path({b-13,j-25,b+13,j-25});g.shape({b-10,j,b-14,j-10,b-14,j-24,b-10,j-34,b+10,j-34,b+14,j-24,b+14,j-10,b+10,j},3)elseif d==2 then g.path({b-15,j-15,b+15,j-15});g.path({b-15,j-2,b+15,j-28});g.box(b-16,j-30,32,30)
elseif d==3 then g.shape({b-5,j-27,b-9,j-35,b,j-31,b+9,j-35,b+5,j-27},2);g.path({b-6,j-26,b+6,j-26});g.shape({b-15,j,b-16,j-14,b-5,j-27,b+5,j-27,b+16,j-14,b+15,j},4,1)elseif d==4 then g.solid(b-3,j-39,6,5);g.box(b-6,j-17,12,10);g.shape({b-10,j,b-11,j-20,b-4,j-27,b-4,j-35,b+4,j-35,b+4,j-27,b+11,j-20,b+10,j},3)
elseif d==5 then g.path({b,j-18,b,j-26,b,j-18,b+6,j-16});g.ball(b,j-18,12,2);g.ball(b-8,j-33,4);g.ball(b+8,j-33,4);g.ball(b,j-18,15,3);g.shape({b-12,j,b-8,j-7,b+8,j-7,b+12,j},1)else g.solid(b-10,j-12,20,4);g.shape({b-10,j-4,b-9,j-25,b+9,j-25,b+10,j-4},3);g.ball(b,j-4,18,2,4)end
end
end,
[23]=function(g)
return function(b,e,p,B,bt,T)local j=e+B-22;local G=b+p/2
if bt==1 then
local A=G-4
if T~=1 then g.path({A-50,j-26,A-50,j-52,A-34,j-46,A-50,j-41})else g.path({A-50,j-26,A-50,j-52})end
for d=0,T==2 and 2 or 3 do g.ball(A-30+d*18,j-10,4,2)end
g.shape({A-60,j-22,A+58,j-22,A+46,j,A-46,j},4)
g.solid(A-4,j-56,14,5);if T==3 then g.solid(A+18,j-52,12,5);g.box(A+18,j-52,12,18)end
g.box(A-4,j-56,14,22)g.lines(A-30,j-34,62,12,4);g.box(A-32,j-34,66,12)local l=T==4 and-1 or 1
for d=0,2 do g.ball(A+4+l*(8+d*16),j-64-d*4,6+d*2,2,5+d)end
for d=0,T==5 and 1 or 2 do local n={};for c=0,14 do n[#n+1]=b+14+c*(p-28)/14;n[#n+1]=j+4+d*5+(c%2)*3 end;g.path(n)end
else
local A=G+10
if T~=1 then g.box(A+12,j-60,8,16)end
g.shape({A-34,j-38,A,j-62,A+34,j-38},4)for d=0,T==2 and 1 or 2 do g.solid(A-22+d*17,j-30,9,12)end
g.box(A-28,j-38,56,34)g.path({G-60,j-4,G-60,j-18});if T==3 then g.shape({G-74,j-16,G-60,j-48,G-46,j-16},3)else g.ball(G-60,j-30,15,3)end
g.shape(g.soft({b+8,e+B-12,b+30,j-6,G,j-10,b+p-30,j-4,b+p-8,e+B-12}),2)local k,o=b+p-36,e+30
g.ball(k,o,8,2);for d=0,T==4 and 6 or 7 do local h=d*math.pi/4;g.path({k+math.cos(h)*12,o+math.sin(h)*12,k+math.cos(h)*19,o+math.sin(h)*19})end
for d=0,T==5 and 0 or 1 do local s,r=b+30+d*26,e+26+d*10;g.path({s-8,r-4,s-4,r-7,s,r,s+4,r-7,s+8,r-4})end
end
g.path({b+7,e+7,b+p-7,e+7,b+p-7,e+B-7,b+7,e+B-7,b+7,e+7})local n={};local function ar(aw,ax,a2,a3,y)for d=0,y-1 do for c=0,1 do local u=(d+c/2)/y;local C=c==0 and 0 or 3;n[#n+1]=aw+(a2-aw)*u+(ax==a3 and 0 or(aw>G and-C or C));n[#n+1]=ax+(a3-ax)*u+(aw==a2 and 0 or(ax>e+B/2 and-C or C))end end end
ar(b,e,b+p,e,18);ar(b+p,e,b+p,e+B,11);g.path(n);local h={n[#n-1],n[#n]};n={}ar(b+p,e+B,b,e+B,18);ar(b,e+B,b,e,11);n[#n+1]=b;n[#n+1]=e;g.path(n)end
end,
[24]=function(ae,a7,i,g,H,f,az,z,bj,bz)
return function(a,e)local d=a.kind[a.i]f.text(16,e-4,i(-6725)..a.i..i(-6726)..a.miss..i(-6543),410,19)
local C=f.oy
if d==1 then
local q=ae[a.doc];f.oy=0
g.show('desk',8,122,471,640,function()g.shape({36,118,36,142,44,146,50,140,50,124},2)g.shape({440,126,440,158,468,158},4);g.shape({12,126,440,126,468,158,468,636,12,636},2)end)f.bold(60,134,H(q[1]),370,23);f.line(28,172,452,172)
for c=1,6 do local am=176+(c-1)*75
f.text(26,am+12,c..'.',30,20);f.wrapAt(H(c==a.bad and q[a.wr][2]or q[2][c]),60,am+12,392,26,2)if c<6 then f.line(28,am+74,452,am+74)end
f.hit(12,am,456,74,az(a,c),'line')end
elseif d==2 then
f.text(16,e+18,i(-6727),410,18)
f.oy=0
local Q='store';for X,r in ipairs(a.put)do Q=Q..r end
g.show(Q,8,134,471,400,function()for t=0,2 do local j=208+t*84
for c=1,8 do local r=a.put[t*8+c];if r then bj(r,54+(c-1)*53,j)end end
g.lines(20,j,440,7,3);g.box(20,j,440,7)end
for h=0,1 do g.box(12+h*446,140,10,256)end
g.slope(22,142,436,250,34)end)for c=1,6 do local b,m=8+(c-1)%2*236,412+z((c-1)/2)*76
f.box(b,m,228,70);f.text(b+12,m+24,H(a7[c]),130,21);f.bold(b+150,m+18,tostring(a.num[c]+(c==a.bad and a.off or 0)),66,30,true)f.hit(b,m,228,70,az(a,c),'line')
end
else
f.text(16,e+18,i(-6728),410,18)f.oy=0
g.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for c=1,6 do bz(12+(c-1)%2*232,142+z((c-1)/2)*160,222,146,a.pic,c==a.bad and a.dif or nil)end end)
for c=1,6 do f.hit(12+(c-1)%2*232,142+z((c-1)/2)*160,222,146,az(a,c),'line')end
end
f.oy=C
end
end}