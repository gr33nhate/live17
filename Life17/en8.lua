local O=L17
do
local d=O.V
local y=d.Iso
local B,K,H,Y,aP=O.math.fl,O.math.min,O.math.max,O.math.round,O.math.clamp
local aI=d.roll
local U=d.World
local aj,bL,bx,a5,aG,M,Z,cw,u=y.walls,y.flat,y.gable,y.hip,y.round,y.tree,y.line,y.cover,y.P
local aT=6
local aO,a3,cn,bs,b1,co=40,30,240,130,526,165
local au={tall={},cache=nil}d.TownArt=au
local function aU(N,w,g,A,n,p,dU,cD)bx(N,w,N+g,w+A,n,p,dU);aj(N,w,N+g,w+A,0,n,{nl=cD or 2,wh=4})end
local function ap(L,aC,S,aq,n,d7,cD,g)bL(L,aC,S,aq,n);aj(L,aC,S,aq,0,n,{nl=cD,fl=d7,w=g or 2})end
local function dZ(L,aq,S,dH,cR,s)local k={}for e=0,s-1 do
local N=L+(S-L)*(e+0.5)/s
local a,b=u(N,aq,0)for m=0,2 do local h,l=b-dH,b-cR;if m%2==1 then h,l=l,h end;k[#k+1]=a-1+m;k[#k+1]=h;k[#k+1]=a-1+m;k[#k+1]=l end
if e<s-1 then local dF,dG=u(L+(S-L)*(e+1.5)/s,aq,0);k[#k+1]=a+1;k[#k+1]=b-cR;k[#k+1]=dF-1;k[#k+1]=dG-cR;k[#k+1]=dF-1;k[#k+1]=dG-dH end
end
y.path(k)end
local function cK(L,aC,S,aq,n,p,s)bx(L,aC,S,aq,n,p,'v',3)dZ(L+0.02,aq,S-0.02,1,n-1,s)aj(L,aC,S,aq,0,n,{})Z({L-0.04,aq+0.05,0,S+0.04,aq+0.05,0,S+0.04,aC,0})end
local function b9(L,aC,S,aq)local k={}
local function du(h,l,q,A,s)for e=0,s do local m=e/s;local N,w=h+(q-h)*m,l+(A-l)*m;for D,ax in ipairs({3,5,0,3})do k[#k+1]=N;k[#k+1]=w;k[#k+1]=ax end end end
du(L,aq,S,aq,7);du(S,aq,S,aC,7)Z(k)end
local function ct(L,aC,S,aq,s)local k={}for e=0,s do local N=L+(S-L)*e/s;local h,l=aC,aq;if e%2==1 then h,l=l,h end;for D,g in ipairs({N,h,0,N,l,0})do k[#k+1]=g end end
Z(k)end
local function dk(w)local k={}for e=0,10 do local N=e/10;for D,g in ipairs({N,w-0.03,0,N,w+0.07,0,N,w+0.04,0,K(1,N+0.1),w+0.04,0,K(1,N+0.1),w,0,N,w,0,N,w-0.03,0})do k[#k+1]=g end end
Z(k)end
local function bI(L,S,w,n,ey)bL(L,w-0.05,S,w+0.05,n,0);aj(L,w-0.05,S,w+0.05,1,n,{nl=ey,wh=3,dark=2})end
local function c0(L,S,w,ax)local k={}for e=0,6 do local N=L+(S-L)*e/6;for D,g in ipairs(e%2==0 and{N,w,ax,N,w+0.1,ax-4}or{N,w+0.1,ax-4,N,w,ax})do k[#k+1]=g end end
for D,g in ipairs({S,w+0.1,ax-4,L,w+0.1,ax-4,L,w,ax,S,w,ax})do k[#k+1]=g end
Z(k);cw({L,w,ax,S,w,ax,S,w+0.1,ax-4,L,w+0.1,ax-4})
end
local function cx(N,w,n)local a,b=u(N,w,0)local k={}for m=0,3 do local h,l=b+m*0.6,b+m*0.6-n;if m%2==1 then h,l=l,h end;k[#k+1]=a+m;k[#k+1]=h;k[#k+1]=a+m;k[#k+1]=l end
y.path(k)end
local function c5()local h,l={u(0.1,0.9,4)},{u(0.9,0.9,20)}for m=0,1 do y.path({h[1],h[2]-m,l[1],l[2]-m});local q,A={u(0.1,0.9,22)},{u(0.9,0.9,2)};y.path({q[1],q[2]-m,A[1],A[2]-m})end
end
local T={}T[1]=function(r)M(0.86,0.86,13);M(0.62,0.92,12)y.flag(0.5,0.4,24,14);a5(0.14,0.2,0.86,0.58,17,8);cx(0.5,0.58,7);aj(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
T[2]=function()y.flag(0.42,0.42,40,10);aG(0.42,0.42,9,9,20,29,'dome')
cK(0.3,0.5,0.56,0.8,15,7,4)ap(0.1,0.16,0.88,0.6,18,2,8);M(0.85,0.85,13);M(0.1,0.9,12);return 46
end
T[3]=function()y.redcross(0.42,0.34,46,13)ap(0.52,0.54,0.88,0.84,13,1,3);ap(0.14,0.16,0.74,0.54,36,4,6);y.car(0.3,0.8,true);M(0.12,0.78,11);return 56
end
T[22]=function()y.redcross(0.4,0.4,30,11);ap(0.16,0.2,0.7,0.62,21,2,5);M(0.84,0.7,15);M(0.8,0.88,12);M(0.4,0.86,10);return 40 end
T[23]=function()aU(0.12,0.18,0.6,0.36,15,10,'u',5);M(0.84,0.36,15);M(0.86,0.66,14);Z({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});b9(0.08,0.1,0.94,0.92);return 34 end
T[4]=function()y.car(0.5,0.88,true);y.flag(0.36,0.36,24,13)bL(0.16,0.18,0.76,0.66,22);cx(0.46,0.66,8)aj(0.16,0.18,0.76,0.66,18,22,{dark=1});aj(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
T[5]=function()bL(0.14,0.56,0.86,0.8,11,0);bI(0.2,0.5,0.7,7,5);bI(0.55,0.85,0.7,7,5)
Z({0.16,0.8,0,0.16,0.8,11});Z({0.5,0.8,0,0.5,0.8,11});Z({0.84,0.8,0,0.84,0.8,11})ap(0.14,0.16,0.6,0.4,14,1,5,3);M(0.8,0.28,14);return 24
end
T[6]=function()bI(0.02,0.3,0.84,9,4);bI(0.34,0.62,0.84,9,4);bI(0.66,0.9,0.84,10,2);dk(0.84)
local a,b=u(0.5,0.56,33)a5(0.4,0.36,0.6,0.56,40,12);y.path({a-6,b-6,a-2,b-5,a-2,b,a-6,b-1,a-6,b-6,a-4,b-3,a-3,b-4});aj(0.4,0.36,0.6,0.56,14,40,{})a5(0.08,0.28,0.92,0.58,14,8);aj(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
T[7]=function()bI(0.3,0.62,0.8,8,0);bI(0.64,0.86,0.8,12,1);dk(0.8);aU(0.12,0.14,0.34,0.46,13,8,'v',1);aU(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
T[8]=function()for e=2,0,-1 do ap(0.12+e*0.26,0.7,0.34+e*0.26,0.84,8+(e%2)*8,1+e%2,0)end
Z({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});Z({0.55,0.6,34,0.55,0.6,18})
aU(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
T[9]=function(r)for e=0,5 do local h=e*1.05+0.5;if math.sin(h)+math.cos(h)>0 then M(0.5+0.38*math.cos(h),0.5+0.38*math.sin(h),8)end end
if r%2==0 then
local a,b=u(0.5,0.5,34);y.path({a,b-13,a-2,b-11,a-2,b-8,a+2,b-8,a+2,b-11,a,b-13,a,b-8,a-4,b-5,a+6,b-9,a-4,b-5,a-2,b,a+2,b,a+3,b-7});aG(0.5,0.5,3,3,8,34)
else aG(0.5,0.5,4,1,8,44)end
ap(0.4,0.4,0.6,0.6,8,1,0);y.disc(0.5,0.5,17);y.disc(0.5,0.5,24)for e=0,5 do local h=e*1.05+0.5;if math.sin(h)+math.cos(h)<=0 then M(0.5+0.38*math.cos(h),0.5+0.38*math.sin(h),8)end end
return 46
end
T[10]=function()
local a,b=u(0.44,0.68,13);y.path({a-7,b-4,a+5,b+3,a+5,b-5,a-7,b-12,a-7,b-4,a-7,b-12,a-1,b-3,a+5,b-5})a5(0.16,0.22,0.74,0.66,20,9);aj(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});M(0.86,0.56,14);M(0.6,0.88,11);return 36
end
T[20]=function(r,cQ)local n=cQ>=1950 and 52 or 34;ap(0.24,0.22,0.68,0.64,n,B(n/7),5);ap(0.16,0.2,0.86,0.8,8,1,7);return n+6 end
T[11]=function()a5(0.66,0.24,0.84,0.42,42,9);aj(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})bL(0.12,0.26,0.64,0.68,17);for e=0,2 do local L,S=0.16+e*0.16,0.27+e*0.16;Z({L,0.68,0,L,0.68,11,S,0.68,11,S,0.68,0,L,0.68,4,S,0.68,4,S,0.68,8,L,0.68,8})end
aj(0.12,0.26,0.64,0.68,0,17,{});y.car(0.46,0.88,true);return 54
end
T[12]=function()cK(0.2,0.14,0.8,0.7,19,12,6);M(0.12,0.88,11);M(0.9,0.82,12);return 38 end
T[13]=function(r,D,D,bb)if not bb then y.smoke(0.2,0.2,60,8);y.smoke(0.4,0.2,50,7)end
aG(0.86,0.72,6,6,0,12,'dome')for e=3,0,-1 do
local L,S=0.08+e*0.17,0.25+e*0.17
Z({L,0.84,14,L,0.84,23,S,0.84,14,S,0.38,14,L,0.38,23,L,0.84,23})local h,l={u(L,0.84,23)},{u(L,0.38,23)};local q,A={u(S,0.38,14)},{u(S,0.84,14)}y.hatch(h[1],h[2],l[1],l[2],q[1],q[2],A[1],A[2],4);cw({L,0.84,14,L,0.84,23,L,0.38,23,S,0.38,14,S,0.84,14})
end
aj(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aG(0.2,0.2,4,3,0,60);aG(0.4,0.2,4,3,0,50);b9(0.04,0.04,0.96,0.95);return 62
end
T[14]=function()local a,b=u(0.56,0.7,0)y.path({a-20,b-12,a-22,b-20,a-18,b-19,a-13,b-12,a+12,b+3,a+16,b+7,a+10,b+7,a-18,b-9,a-20,b-12})
y.path({a-2,b-5,a+12,b-15,a+17,b-14,a+6,b-1});y.path({a-5,b-2,a-16,b+8,a-11,b+9,a+4,b+3,a-6,b-2,a-15,b+8})y.mark({a-22,b-20,a-18,b-19,a-13,b-12,a+16,b+7,a+10,b+7,a-18,b-9});y.mark({a-2,b-5,a+12,b-15,a+17,b-14,a+6,b-1});y.mark({a-5,b-2,a-16,b+8,a-11,b+9,a+4,b+3})
Z({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for e=0,4 do Z({0.05+e*0.2,0.73,0,0.15+e*0.2,0.73,0})end
aU(0.14,0.1,0.42,0.34,10,10,'v',0);aG(0.78,0.26,3,3,0,22);return 30
end
T[15]=function(D,D,D,bb)if not bb then y.smoke(0.74,0.6,38,9)end
aG(0.74,0.64,14,9,0,36);aG(0.3,0.72,14,9,0,34)ap(0.16,0.14,0.7,0.4,20,2,6);aG(0.84,0.2,3,2,0,54);return 56
end
T[16]=function()aG(0.48,0.48,11,13,26,40,'cone')Z({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aG(0.48,0.48,3,3,0,26)
aU(0.1,0.16,0.26,0.24,8,6,'u',1);M(0.84,0.82,12);M(0.14,0.82,13);return 68
end
T[17]=function()for D,q in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local a,b=u(q[1],q[2],5);y.path({a-13,b,a+13,b,a,b-8,a,b+8});aG(q[1],q[2],15,15,0,5)end;aU(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
T[18]=function(r)for D,q in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local a,b=u(q[1],q[2],0);local p=q[3]local k={a-p,b,a-p*0.6,b-p*0.5,a-p*0.3,b-p*0.45,a,b-p*0.8,a+p*0.3,b-p*0.55,a+p*0.7,b-p*0.4,a+p,b,a-p,b}y.path(k);for e=0,4 do local h=a-p*0.6+e*p*0.3;y.path({h,b-2-e%3*2,h+4,b-4-e%2*2,h+3,b-1})end
y.mark(k)end
return 18
end
T[19]=function(r)local n=r%3==0 and 24 or 15
c0(0.18,0.68,0.64,11)if n>20 then bL(0.16,0.22,0.7,0.64,n)else a5(0.16,0.22,0.7,0.64,n,8)end
if n>20 then aj(0.16,0.22,0.7,0.64,12,n,{nl=5,wh=5})end
aj(0.16,0.22,0.7,0.64,0,K(n,12),{nl=3,w=5,wh=4});if n<=20 then aj(0.16,0.22,0.7,0.64,12,n,{})end
M(0.86,0.5,12);M(0.5,0.9,10);return n+10
end
T[21]=function()for D,q in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do bx(q[1],q[2],q[1]+0.32,q[2]+0.24,8,6,'u',2);Z({q[1],q[2]+0.24,0,q[1],q[2]+0.24,8});Z({q[1]+0.32,q[2]+0.24,0,q[1]+0.32,q[2]+0.24,8});ap(q[1]+0.03,q[2]+0.05,q[1]+0.29,q[2]+0.2,4,1,0)end
return 22
end
T.hall=function(r)y.flag(0.46,0.5,70,12);a5(0.37,0.42,0.57,0.62,46,24,2)local a,b=u(0.47,0.62,38);y.path({a-3,b-3,a+3,b,a+3,b+5,a-3,b+2,a-3,b-3,a,b+1,a+1,b-2})aj(0.37,0.42,0.57,0.62,10,46,{});a5(0.1,0.2,0.88,0.6,20,9)aj(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});M(0.14,0.86,11);M(0.86,0.84,12);return 82
end
T.flat=function(r)ap(0.18,0.22,0.82,0.54,60,9,7);M(0.3,0.8,12);M(0.7,0.82,13);y.car(0.5,0.94,r%2==0);return 62 end
T.bc=function(r)ap(0.3,0.24,0.66,0.58,76,12,6,3);ap(0.16,0.18,0.86,0.76,9,1,8);Z({0.48,0.4,76,0.48,0.4,92});y.car(0.5,0.94,r%2==0);return 92 end
T.sq=function()for e=0,3 do local h=0.8+e*1.57;M(0.5+0.36*math.cos(h),0.5+0.36*math.sin(h),12)end;y.disc(0.5,0.5,9);y.disc(0.5,0.5,19);return 24 end
T.bank=function()cK(0.22,0.2,0.78,0.72,22,10,5);y.car(0.5,0.92,true);return 40 end
T.club=function(r)local h,l={u(0.2,0.62,22)},{u(0.66,0.62,22)}y.path({h[1],h[2],l[1],l[2],l[1],l[2]-9,h[1],h[2]-9,h[1],h[2],h[1]+3,h[2]-3,h[1]+6,h[2]-4,l[1]-5,l[2]-7,l[1]-3,l[2]-3});y.mark({h[1],h[2],l[1],l[2],l[1],l[2]-9,h[1],h[2]-9})
ap(0.14,0.2,0.74,0.64,18,1,0);cx(0.42,0.64,9);M(0.88,0.7,13);return 34
end
T.church=function(r)M(0.86,0.86,14);M(0.9,0.5,13)if r%2==0 then y.cross(0.3,0.66,56,11);aG(0.3,0.66,8,8,34,46,'dome')else y.cross(0.3,0.66,66,10);a5(0.2,0.56,0.4,0.76,38,28,2)end
aj(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});bx(0.34,0.2,0.7,0.72,17,14,'v',3);aj(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
T.park=function(r)for D,q in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do M(q[1],q[2],q[3])end
local a,b=u(0.52,0.56,0);y.path({a-6,b-2,a-1,b-2,a+4,b,a+9,b});y.path({a-10,b+2,a-4,b+3})y.disc(0.52,0.56,15,true);y.disc(0.52,0.56,18)for D,q in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do M(q[1],q[2],q[3])end
return 26
end
local function c6(r,q,aF,cQ)if aF>=3 and cQ>=1958 and r%5==0 then ap(0.2,0.24,0.8,0.56,54,8,7);M(0.84,0.8,12);M(0.5,0.86,13);return 56
elseif aF>=3 and r%5<=1 or aF==2 and r%6==0 then
ap(0.14,0.2,0.84,0.5,32,4,8);M(0.3,0.76,13);M(0.62,0.8,14);y.car(0.5,0.95,true);return 36
elseif aF>=2 and r%5==2 then
for e=2,0,-1 do aU(0.12+e*0.25,0.22,0.23,0.4,16,10,'v',2)end
M(0.36,0.84,10);M(0.74,0.86,11);return 30
elseif r%5==3 then
M(0.84,0.72,15);aU(0.16,0.2,0.5,0.42,13,11,r%2==0 and'u'or'v',3);ct(0.14,0.72,0.56,0.9,7);return 30
elseif r%5==4 then
aU(0.52,0.5,0.34,0.32,9,9,'u',2);aU(0.14,0.16,0.34,0.34,10,9,'v',1);M(0.8,0.26,14);M(0.24,0.78,12);return 28
end
M(0.18,0.8,13);aU(0.28,0.24,0.5,0.4,12,11,'u',3);b9(0.1,0.12,0.92,0.92);return 28
end
local function dE(r,er)
local az={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for e,q in ipairs(az)do if not(er and(e+r)%2==0 or y.lod>0 and e%3==2)then M(q[1],q[2],15+(r*7+e*5)%7,(r+e*3)%5<3)end end
return 26
end
local function c8(r)local n=r%3
if n==0 then ct(0.1,0.1,0.9,0.9,9)elseif n==1 then local k={};for e=0,9 do local w=0.1+e*0.09;local h,l=0.1,0.9;if e%2==1 then h,l=l,h end;for D,g in ipairs({h,w,0,l,w,0})do k[#k+1]=g end end;Z(k)else for e=0,2 do for m=0,2 do if(e+m)%2==0 then aG(0.22+e*0.28,0.22+m*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function cG(r)local function ck(L,aC,S,aq,s,d_)local k,aw={L,aC,0},{}for e=0,s do local m=e/s;local ax=e%2==0 and 15-(r+e)%3*3 or 5+(r+e)%4*2;for D,g in ipairs({L+(S-L)*m,aC+(aq-aC)*m,ax})do k[#k+1]=g end end
for D,g in ipairs({S,aq,0,L,aC,0})do k[#k+1]=g end
Z(k)if d_ then local h,l,q,A={u(L,aC,0)},{u(S,aq,0)},{u(S,aq,8)},{u(L,aC,8)};y.hatch(h[1],h[2],l[1],l[2],q[1],q[2],A[1],A[2],3)end
cw(k)end
for e=0,3 do local a,b=u(0.2+e*0.2,0.84+(e%2)*0.06,0);y.path({a-4,b,a-1,b-4,a+3,b-3,a+5,b,a-4,b})end
ck(0.2,0.66,0.72,0.66,4);ck(0.72,0.66,0.72,0.2,3,true)Z({0.3,0.3,0,0.6,0.5,16});ck(0.2,0.2,0.2,0.62,3);ck(0.2,0.2,0.72,0.2,4)return 24
end
local function cO(r)for e=0,3 do local a,b=u(0.25+(e*37+r*13)%50/100,0.25+(e*23+r*29)%55/100,0);y.path({a-4,b-4,a-1,b,a-1,b-6,a,b,a+3,b-5})end;return 6 end
local function ev(r)for e=0,2 do local a,b=u(0.3+e*0.2,0.7-e*0.22+(r+e)%3*0.1,0);y.path({a-12,b,a-7,b-2,a-2,b,a+3,b-2,a+8,b})end;return 2 end
local function ez()Z({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});Z({0.3,0.3,55,0.3,0.3,34})
aj(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for e=0,4 do Z({0.2+e*0.12,0.66,16,0.2+e*0.12,0.66,30})end
Z({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});Z({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local a,b=u(0.46,0.86,0);y.path({a-9,b,a-3,b-5,a+3,b-5,a+9,b,a-9,b});return 60
end
local function eh(n)local ds=n and d.Home and d.Home.shape and d.Home.shape(n)or{2}local f,g=#ds,0
for D,s in ipairs(ds)do g=H(g,s)end
local A=0.16+g*0.11
local cz=4+f*9
local L=0.5-A/2
if n and d.Market and not d.Market.hasYard(n)then ap(0.18,0.2,0.8,0.56,36,4,7);M(0.4,0.8,12)
return 40 end
M(0.88,0.78,14);a5(L,0.24,L+A,0.62,cz,10);aj(L,0.24,L+A,0.62,0,cz,{nl=K(8,g+1),fl=f,wh=5});ct(0.16,0.74,0.6,0.9,7)return cz+14
end
au.KIND=T
local function d6(o,k,C,j)local r=aI(o*43+C,841,1000)local aF=k.class or 1
if j.t=='obj'then local f=T[j.k];local n=20;if not j.open then c5()end;if f then n=f(r,d.year,aF,not j.open)end;return n end
if j.t=='own'then
local m=j.o
if m.w and m.k=='raze'then Z({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});Z({0.4,0.26,47,0.4,0.26,26});return H(52,cG(r))end
if m.w then return ez()end
if m.k=='m'then local e=tonumber(m.s)or m.s;if e=='homes'or e=='social'then ap(0.12,0.5,0.86,0.74,26,3,8);ap(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(T[e]or T[20])(r,d.year,aF)end
if m.k=='firm'then
for D,f in ipairs(d.Biz.firms)do if f.id==m.f then local e=not d.Biz.retail(f)and 13 or f.fmt==1 and 21 or 19;return T[e](r,d.year,aF,f.cond<=0 or f.conserved)end end
return cO(r)elseif m.k=='shop'then y.smoke(0.8,0.3,40,7);aG(0.8,0.3,3,2,0,40);bx(0.1,0.16,0.4,0.84,13,9,'v');aj(0.1,0.16,0.4,0.84,0,13,{nl=2});bx(0.42,0.4,0.72,0.84,13,9,'v');aj(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif m.k=='store'then bx(0.1,0.16,0.88,0.7,15,10,'u',4);Z({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});aj(0.1,0.16,0.88,0.7,0,15,{});y.car(0.5,0.88,true);return 30
elseif m.k=='block'then local s=#m.g;ap(0.14,0.2,0.84,0.6,s*10+4,s,7,3);if math.abs(m.g[1][1])>=2 and math.abs(m.g[1][1])<=4 then c0(0.2,0.78,0.6,9)end;y.car(0.5,0.92,true);return s*10+8
elseif m.k=='rent'then ap(0.14,0.2,0.84,0.6,38,4,8,3);M(0.4,0.86,12);return 42
elseif m.k=='home'then
return eh(d.Works.homeAt(o,C))end
local a,b=u(0.5,0.78,0);y.path({a,b,a,b-12,a-9,b-12,a-9,b-20,a+9,b-20,a+9,b-12,a,b-12});y.mark({a-9,b-20,a+9,b-20,a+9,b-12,a-9,b-12})b9(0.08,0.08,0.93,0.93)if m.b=='house'then return c6(r,4,aF,d.year)elseif m.b=='wood'then return dE(r)elseif m.b=='ruin'then return cG(r)elseif m.b=='field'then return c8(r)
elseif m.b=='bld'and T[m.bk]then c5();return T[m.bk](r,d.year,aF,true)or 20 end
return 20
end
if T[j.t]then return T[j.t](r,d.year,aF)end
if j.t=='wood'then return dE(r)elseif j.t=='field'then return c8(r)elseif j.t=='ruin'then return cG(r)elseif j.t=='house'then return c6(r,j.c or 5,aF,d.year)end
return cO(r)end
local function ei(o,k,A,C,Q)local r=aI(o*53+A*400+(C+9)*20+Q+9,843,1000)if A==3 and Q-C>=6 or A~=3 and(k.class or 1)<=2 and k.river and Q-C>=8 then return ev(r)end
if r%3==0 then cO(r)end
end
local dM={[3]=1,[6]=1,hall=1}local function bR(o,k,A,bW)
y.begin(0,bs,479,b1,aO,a3,cn,co)local bH={}for bG=18,-8,-1 do
for C=H(-5,bG-11),K(11,bG+5)do
local Q=bG-C
local a,b=cn+(C-Q)*aO,co+(C+Q+1)*a3
if a>-aO and a<480+aO and b>bs-a3 and b<b1+a3+30 then
y.at(C,Q)if C>=0 and C<aT and Q>=0 and Q<aT then
local s=(A-1)*aT*aT+Q*aT+C+1
bH[Q*aT+C+1]=d6(o,k,s,bW[s])or 10
Z({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(y.lod>1 and(C+Q)%2==0)then ei(o,k,A,C,Q)end
end
end
end
y.at(0,0)if not k.ghost then
for e=0,3 do y.car(0.6+(o*7+e*31)%50/10,({3,1,5,2})[e+1],true)end
for D,h in ipairs({2.96,3.04})do Z({h,6,0,h,11,0});Z({h,0,0,h,-6,0});Z({6,h,0,11,h,0});Z({0,h,0,-6,h,0})end
end
return y.tidy(),bH
end
function au.draw(o,A,bW)local q=au.cache
if not q or q.plan~=bW or q.d~=A or q.cid~=o then
local k=U.Cities()[o]
local af,bH
for ed=0,3 do y.lod=ed;af,bH=bR(o,k,A,bW);if#af<=800 then break end end
y.lod=0
q={plan=bW,d=A,cid=o,out=af,tall=bH}au.cache=q
end
y.show(q.out)return q
end
function au.spot(s)local C,Q=(s-1)%aT,B((s-1)/aT);return cn+(C-Q)*aO,co+(C+Q+1)*a3 end
function au.touch(a,b)local bH=au.cache and au.cache.tall or{}for bG=2*aT-2,0,-1 do
for C=H(0,bG-aT+1),K(aT-1,bG)do
local s=(bG-C)*aT+C+1
local aL,b5=au.spot(s)local b8=math.abs(a-aL)if b8<=aO and b<=b5+a3*(1-b8/aO)and b>=b5-H((bH[s]or 0)*(b8<aO*0.62 and 1 or 0),a3*(1-b8/aO))then return s end
end
end
end
function au.pick(s)local a,b=au.spot(s)local n=au.cache and au.cache.tall[s]or 20
d.g:polyline({a-aO+3,b,a,b-a3+3,a+aO-3,b})for m=0,3 do d.g:polyline({a-aO+1+m,b,a,b+a3-1-m,a+aO-1-m,b})end
local bN=H(bs+24,b-n-4)local v,ao={},false
for e=0,16 do
local g=e<=7 and e or B((7.5*7.5-(e-9)*(e-9))^0.5+0.5)if e>7 then g=H(0,g)end
local h,l=a-g,a+g
if ao then h,l=l,h end;ao=not ao
v[#v+1]=h;v[#v+1]=bN-e;v[#v+1]=l;v[#v+1]=bN-e
end
d.cut(a-9,bN-18,19,13);d.g:polyline(v);d.cut(a-2,bN-12,5,5)end
function au.label(s,r,aR)
local a,b=au.spot(s)local g=15+B(utf8.len(r)*9.6)local ce,bM=aP(a-B(g/2),2,478-g),b+a3-15
if bM+20>b1 then bM=b1-20 end
d.cut(ce,bM,g,19);d.box(ce,bM,g,19)if aR then d.ink(ce,bM,4,19)end
d.text(ce+(aR and 5 or 2),bM,r,g-(aR and 6 or 4),16,true)end
function au.named(j,bw)return dM[j.t=='obj'and j.k or j.t]and bw end
O.reg('townart',{reset=function()au.cache=nil end})
end
do
local d=O.V
local B,K,H,Y,aP=O.math.fl,O.math.min,O.math.max,O.math.round,O.math.clamp
local i,aI=d.L,d.roll
local U,aD,al,P=d.World,d.Civic,d.Items,d.Town
local function ad(w)return i(w[1],w[2])end
local function bh()return d.elapsed or 0 end
local function ay(s)return-B(-s)end
local function b6(s)return d.Scene.dice(s)end
local x={gone={},job=nil,dir=nil}d.Works=x
local function df(o)return d.Politics.mayorCid==o end
local function aR(o)local p=P.own[o];if not p then p={};P.own[o]=p end;return p end
function x.wage(o)return aP(Y((aD.meanWeeklyWage(U.Cities()[o])or 30)*0.75),14,50)end
local cp={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}x.MAN=cp
function x.razeMan(j)local e=j.t=='obj'and j.k or j.t=='own'and(j.o.k=='m'and(tonumber(j.o.s)or j.o.s)or j.o.k=='lot'and(j.o.bk or j.o.b)or j.o.k)or j.t
if e=='house'then return 8+B((j.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[e]or H(4,ay((cp[e]or 16)/2))
end
function x.buildMat(o,aA)return Y(aA*x.wage(o)*0.4)end
function x.razeMat(o,aA)return Y(aA*x.wage(o)*0.1)end
function x.usual(o,z)return Y(z.mw*x.wage(o)*1.25+z.mat)end
function x.plan(o,C,h,X,bA)local j=P.plan(o)[C]
local cm=x.wage(o)local z={cid=o,i=C,a=h,key=X,pay=bA,mw=0,mat=0}if h=='raze'or h=='move'then
local aA=x.razeMan(j)if h=='raze'then z.mw,z.mat=aA,x.razeMat(o,aA)else z.mat=Y(aA*cm*1.35);z.rmw=aA end
if j.t=='house'and bA=='city'then z.mat=z.mat+x.comp(o,C)end
end
if h=='build'or h=='move'then
local aA
if bA=='city'then aA=cp[tonumber(X)or X]or 20;z.mat=z.mat+x.buildMat(o,aA)if h=='build'then local p=x.razeMan(j);aA=aA+p;if j.t=='house'then z.mat=z.mat+x.comp(o,C)end end
else
local q=P.buildCost(o,X,P.firmNear(o,C))
aA=H(4,Y(q*0.52/cm));z.mat=Y(q*0.35)end
z.mw=z.mw+aA
end
if h=='go'then z.mw=H(1,ay(j.o.mw or 1));z.mat=0 end
return z
end
function x.comp(o,C)return Y((P.landPrice(o,C)or 60)*0.6)end
local dJ={{{false,'The Dawn crew'},{false,'Kuzin brothers'},{false,'Good Luck & Co'},{false,'Uncle Pasha\'s crew'},{false,'Two with a crowbar and one more'}},
{{false,'Lindberg Builders'},{false,'Plumb Line Ltd'},{false,'Gordeyev Builders'},{false,'Brick Office'},{false,'Weber\'s men'}},{{false,'Monolith Trust'},{false,'Colossus Company'},{false,'House of Van Dyck'},{false,'Progress Society'},{false,'Orlov Engineers'}},
}function x.offers(z)local af,cm,l={},x.wage(z.cid),B(bh()/14)local r=z.cid*1000+z.i
for e=1,3 do
local function p(m,s)return aI(r+e*7,l*5+861+m,s)end
local s=e==1 and 1+p(1,3)or e==2 and 4+p(1,3)or 9+p(1,5)s=K(s,H(e+1,ay(z.mw/(e==3 and 1.2 or 2))))
local dC=H(1,ay(z.mw/s))local ee=e==1 and 7+p(2,8)or e==2 and 20+p(2,10)or 38+p(2,17)local a9=Y(s*dC*cm*(e==1 and 0.9 or e==3 and 1.15 or 1)*(1+ee/100)+z.mat)af[e]={name=dJ[e][p(3,5)],n=s,weeks=dC,price=a9,first=ay(a9*0.4),k=e,
late=e==1 and 48+p(4,17)or e==2 and 22+p(4,13)or 5+p(4,8),scam=e==1 and 1+p(5,2)or e==2 and 1 or 0,early=e==1 and 0 or e==2 and 8+p(6,7)or 32+p(6,16)}end
return af
end
local function bj(j,o)if j.py=='c'then local D,et=d.Politics.ensureCityGov(o);return et end
local f=x.firm(j.f)
return d.person.cash+(f and H(0,f.cash)or 0)end
local function bA(j,o,s)if j.py=='c'then d.Politics.treasury[o]=d.Politics.treasury[o]-s
else local f=x.firm(j.f);if f then d.Biz.payFrom(f,s)else d.person.cash=d.person.cash-s end end
end
function x.firm(aM)for s,f in ipairs(d.Biz and d.Biz.firms or{})do if f.id==aM then return f,s end end end
function x.away(f)local s=0
for D,j in pairs(P.own[f.cid]or{})do if j.w and j.cw and j.cw.f==f.id then s=s+j.cw.n end end
if f.b and f.b.cw then s=s+f.b.cw.n end
return K(s,f.workers or 0)end
function x.hands(o)local c3,aQ
for D,f in ipairs(d.Biz and d.Biz.firms or{})do
if f.cid==o and not f.illegal and f.cond>0 then local s=(f.workers or 0)-x.away(f);if s>(aQ or 0)then c3,aQ=f,s end end
end
return c3,aQ or 0
end
local cY=0.75
function x.crewWeeks(aA,s)return H(1,ay(aA/(s*cY)))end
function x.crew(o,C,A)local j=aR(o)[C]
if not j or not j.cw then return false end
local f=x.firm(j.cw.f)if not f or A>0 and(f.workers or 0)-x.away(f)<1 then return false,i(false,'There are no free workers.')end
if j.cw.n+A<0 then return false end
return O.tx(function()j.cw.n=j.cw.n+A;if j.cw.n>0 then j.w=x.crewWeeks(j.mw,j.cw.n)end;return true end)
end
function x.gains(o,e)local s=0
for D,j in pairs(P.own[o]or{})do if j.k=='m'and not j.w and j.s==tostring(e)then s=s+1 end end
local c=U.Cities()[o].services[e]return s,s*(c and not c.built and H(1,Y(c.count/5))or 1)end
function x.loss(o,e)local k=U.Cities()[o]
local c=k.services and k.services[e]local aV,bg,cE=0,x.gains(o,e)for X,w in pairs(x.gone[o]or{})do if w and tonumber(X:match('^(%d+):'))==e then aV=aV+1 end end
local aH=c and not c.built and(aV>0 and P.plan(o).shown[e]or K(5,c.count))or 0
return aV>0 and aP((aV-bg)/H(1,aH),0,1)or 0,aV,bg,aH,cE
end
function x.lacks(o,e)return x.loss(o,e)>=1 end
local cS={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function x.anger(o,C,dY)local j=P.plan(o)[C]local k=U.Cities()[o]local e=j.t=='obj'and j.k or j.t=='own'and j.o.k=='m'and(tonumber(j.o.s)or j.o.s)or j.t
if j.t=='house'then return 3+B((j.c or 5)*0.7)end
if e=='park'or e=='sq'then return 5+(k.class or 1)elseif e=='church'then return 14 elseif e=='homes'or e=='flat'or e=='social'then return 9 end
local h=cS[e]if not h then return j.t=='obj'and aD.private(e)and 10 or 0 end
if j.t=='obj'and not j.open then return 1 end
local D,aV,bg,aH=x.loss(o,e)local cc=aH-aV+bg-1
if j.t=='own'and aH==0 then cc=bg-1 end
local s=cc>=H(1,aH)and 1 or cc>=1 and H(2,Y(h[1]/(cc+1)))or h[1]
return dY and H(1,Y(s*0.6))or s
end
function x.mood(o)local s=0
for e,h in pairs(cS)do local r=x.loss(o,e);if r>0 then s=s-h[2]*r end end
return s
end
function x.social(o,C)local A=U.Cities()[o].d
local di=H(1,A.pop)return 2+Y(A.poor/di*22),Y((A.rich+A.middle*0.25)/di*(C<=36 and 26 or 12))
end
function x.can(o,C,h)local j=P.plan(o)[C]if not df(o)then return false end
if j.t=='obj'then
if aD.private(j.k)then if d.Power.dirty()and h~='close'and h~='move'then return true end;return false,i(false,'It is a private business. The town cannot pull it down.')end
if j.k>=5 and j.k<=8 or j.k==14 then return false,i(false,'Stations and the airfield belong to the country, not the town.')end
return true
end
if h=='raze'and j.t=='house'then
local D,D,cr=d.Politics.ensureCityGov(o)
if(j.c or 5)>2 and cr<50 then return false,i(false,'The council protects sound houses while approval is below 50%.')end
return true
end
if j.t=='own'then return j.o.k=='m'and not j.o.w end
return h=='raze'and(j.t=='park'or j.t=='church'or j.t=='ruin'or j.t=='wood'or j.t=='field')
end
local function bS(j)return j.t=='obj'and j.k..':'..j.u or(j.t=='park'or j.t=='church')and j.t..':1'or nil end
local function bZ(o,X,w)x.gone[o]=x.gone[o]or{};x.gone[o][X]=w;if not next(x.gone[o])then x.gone[o]=nil end end
function x.drop(o,j)local e=bS(j);if e then bZ(o,e,'x')end end
function x.close(o,C)local aB,aw=x.can(o,C,'close');if not aB then return false,aw end
local j=P.plan(o)[C]if j.t~='obj'then return false end
local X=bS(j)local bb=(x.gone[o]or{})[X]if not bb and not j.open then return false,i(false,'It is already closed for lack of money.')end
if bb and P.grade(o,j.k,j.u)<=1 then return false,i(false,'The building has fallen apart. It can only be pulled down.')end
local s=x.anger(o,C,true)return O.tx(function()if bb then bZ(o,X,nil);d.Politics.changeApproval(o,2)else bZ(o,X,bh());d.Politics.changeApproval(o,-s)end
aD.refresh();P.touch()d.log(i(false,'Mayor'),aD.placeName(j.k)..(bb and i(false,': open again.')or i(false,': closed, approval -')..s..'%.'))return true
end)end
function x.start(z,V)local o,C=z.cid,z.i
local j=P.plan(o)[C]local p
local q=aR(o)[C]local aK=z.pay=='city'local f=not aK and(z.key=='shop'or z.key=='store')and P.firmNear(o,C)or nil
local bJ=0
if z.a=='raze'then
if aK then local aB,aw=x.can(o,C,'raze');if not aB then return false,aw end;bJ=(j.t=='ruin'or j.t=='wood'or j.t=='field')and 0 or x.anger(o,C)end
p={k='raze',to=aK and'clear'or'lot',c=q and q.c or nil,b=q and q.b or nil,bk=q and q.bk or nil}elseif z.a=='build'then
if aK then p={k='m',s=z.key};if j.t=='house'then bJ=x.anger(o,C)end else p={k=z.key,f=f and f.id or nil,c=(q and q.c or 0)+x.usual(o,z)}end
elseif z.a=='move'then
local aB,aw=x.can(o,C,'move');if not aB then return false,aw end
local Q=P.site(o)if not Q then return false,i(false,'There is no free land left in the town.')end
p={k='m',s=z.key,mv=C,rw=z.rmw}
C=Q
else p=q end
if not p then return false end
local bN=aK and'c'or nil
local bQ={py=p.py or bN,f=p.f or f and f.id}local bv=V.crew and z.mat or V.first
if bj(bQ,o)<bv then return false,(bQ.py=='c'and i(false,'The treasury has ')..d.dollars(bj(bQ,o))..i(false,', you need ')or i(false,'You need '))..d.dollars(bv)..'.'end
local cy
if V.crew then
local aQ
cy,aQ=x.hands(o)if aK or not cy or V.crew>aQ then return false,i(false,'There are no free workers.')end
end
return O.tx(function()bA(bQ,o,bv)p.py=bQ.py
p.mw=z.mw;p.st=nil
if V.crew then p.cw={f=cy.id,n=V.crew};p.ct=nil;p.w=x.crewWeeks(z.mw,V.crew)
else
local bX=V.price-V.first
p.cw=nil;p.w=V.weeks
p.ct={n=ad(V.name),p=V.n,r=bX,q=ay(bX/V.weeks),d=V.late,s=V.scam,e=V.early,t=V.weeks}end
if z.a=='raze'then
local X=bS(j)if X then bZ(o,X,'x')end
if not aK and j.t=='own'then
local m=j.o
if m.k=='home'then local n=x.homeAt(o,C);if n then al.removeProp(o,n)end
elseif m.k=='shop'then local ab=x.firm(m.f);if ab then d.Plant.rooms(ab);ab.ext=H(0,(ab.ext or 1)-1);d.Plant.shrink(ab);p.b=nil end end
end
end
aR(o)[C]=p
if bJ>0 then d.Politics.changeApproval(o,-bJ)end
if aK and j.t=='obj'and aD.private(j.k)then d.Mayor.susp=K(100,d.Mayor.susp+14)end
P.touch();aD.refresh()local cP=p.k=='raze'and i(false,'demolition')or p.mv and i(false,'moving: ')..d.lower(P.ownName(p))or P.ownName(p)d.log(aK and i(false,'Mayor')or i(false,'Building'),i(false,'Started: ')..cP..', '..(p.ct and p.ct.n or i(false,'own workers'))..i(false,', weeks: ')..p.w..(bJ>0 and i(false,'. Approval -')..bJ..'%'or'')..'.')
P.sel=C;P.d=B((C-1)/36)+1
return true
end)end
function x.homeAt(o,C)local aQ,s={},0
for D,n in ipairs(al.props(o))do if n.at==C then return n elseif not(n.at and aR(o)[n.at]and aR(o)[n.at].k=='home')then aQ[#aQ+1]=n end end
for Q=1,C do local a=aR(o)[Q];if a and a.k=='home'and not a.w then local by;for D,n in ipairs(al.props(o))do if n.at==Q then by=true end end;if not by then s=s+1 end end end
return aQ[s]end
function x.tick(o,j,bo)if not j.mw then j.w=j.w-1;return j.w<=0 end
local dD=j.k=='raze'and i(false,'Demolition')or P.ownName(j)local function ch(r,ep)d.log(i(false,'Building'),dD..': '..r);if ep and bo and not bo.stopReason then bo.stopReason=dD..': '..r end end
if j.cw then
local f=x.firm(j.cw.f)local s=f and K(j.cw.n,f.workers or 0)or 0
j.cw.n=s
if s<=0 then return false end
j.mw=H(0,j.mw-s*cY)if j.mw<=0 then return true end
j.w=x.crewWeeks(j.mw,s)return false
end
local q=j.ct
if not q then return false end
if not q.g then
q.g=1
if b6(1000)<=q.s*10 then
ch(q.n..i(false,' vanished with the advance. Find somebody else.'),true)j.ct,j.st=nil,1
return false
end
end
local b7=K(q.q,q.r)if b7>0 then
if bj(j,o)<b7 then
if not q.w then q.w=1;ch(i(false,'there is nothing to pay with, the work has stopped.'),true)end
return false
end
q.w=nil;bA(j,o,b7);q.r=q.r-b7
end
j.mw=H(0,j.mw-q.p)if j.mw>0 then
if not q.l and j.mw<=q.p and b6(100)<=q.e then
if q.r>0 then bA(j,o,K(q.r,H(0,bj(j,o))))end
ch(q.n..i(false,': finished a week early.'))
return true
end
j.w=H(1,ay(j.mw/q.p))return false
end
if not q.l and b6(100)<=q.d then
q.l=1
local s=b6(H(1,ay(q.t/2)))j.mw=s*q.p;j.w=s
ch(q.n..i(false,' are late. More weeks: ')..s..'.',true)return false
end
return true
end
function x.cleared(o,C,j)
if j.b=='wood'and j.to=='lot'then d.person.cash=d.person.cash+6 end
aR(o)[C]=j.to=='clear'and{k='clear'}or{k='lot',c=j.c}end
function x.moved(o,j)local C=j.mv
local cg=P.plan(o)[C]local X=cg and bS(cg)if X then bZ(o,X,'x')end
local s=H(4,K(8,j.rw or 8))
aR(o)[C]={k='raze',to='clear',py='c',mw=j.rw or 8,w=ay((j.rw or 8)/s),ct={n=i(false,'The same builders'),p=s,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}j.mv,j.rw=nil,nil
end
local function dX(k,A)local o=k.id
if k.ghost or not o then return end
local aZ,bB,a_=0,0,0
local cb={}for X,w in pairs(x.gone[o]or{})do local e=tonumber(X:match('^(%d+):'));if e then if not aD.private(e)then cb[e]=true end elseif X=='park:1'and w then a_=a_-1 end end
for D,j in pairs(P.own[o]or{})do
if j.k=='m'and not j.w then
local e=tonumber(j.s)
if e and not aD.private(e)then cb[e]=true elseif j.s=='park'then a_=a_+1 end
end
end
for e in pairs(cb)do
local ba,aV,bg,aH,cE=x.loss(o,e)if bg>0 and not k.services[e]then aD.newService(k,e)end
local c=k.services[e]if c then
if c.built then aD.setOpen(k,e,bg)else aD.setOpen(k,e,(aV>=aH and 0 or ay(c.open*(1-aV/aH)))+cE)end
end
local a8=H(0,bg-aV)if e==3 then aZ=aZ+a8*(aH==0 and 3 or 1)-ba*4 elseif e==22 then aZ=aZ+a8-ba
elseif e==4 or e==11 then bB=bB+a8-ba*(e==4 and 3 or 2)elseif e==15 then aZ=aZ-ba;bB=bB-ba*2
elseif e==16 then a_=a_+a8-ba*3;aZ=aZ-ba
elseif e==17 or e==18 then a_=a_+a8-ba*(e==17 and 4 or 3)end
end
for X,d0 in pairs(P.fix[o]or{})do
if bh()-d0<360 then
local e=tonumber(X:match('^%d+'))if e==3 or e==22 then aZ=aZ+0.5 elseif e==4 or e==11 then bB=bB+0.5 elseif e>=15 and e<=18 then a_=a_+0.5 end
end
end
if next(cb)then P.touch()end
local function cq(f,s)if s~=0 then A[f]=aP((A[f]or 5)+B(K(3,s)+0.5),0,10)end end
cq('care',aZ);cq('safe',bB);cq('clean',a_)end
function x.tender(z)x.job=z;d.err=nil;d.screen='tender'end
local function dy(z)
if z.a=='sec'then return i(false,'Extension')end
local j=P.plan(z.cid)[z.i]if z.a=='build'then return i(false,'Build: ')..(z.pay=='city'and ad(P.MKEY[z.key][2])or({shop=i(false,'workshop'),store=i(false,'warehouse'),home=i(false,'house'),rent=i(false,'tenement')})[z.key]or d.Block.label(z.key))end
if z.a=='move'then return i(false,'Move: ')..P.nameOf(z.cid,z.i)end
if z.a=='go'then return i(false,'Finish what was begun')end
if j.t=='own'and j.o.k=='lot'and j.o.b and j.o.b~='wood'then return(j.o.b=='house'and i(false,'Pull down: ')or i(false,'Clear: '))..d.lower(ad(P.LAND[j.o.b]))end
return(j.t=='own'and j.o.b=='wood'or j.t=='wood')and i(false,'Fell the grove')or i(false,'Pull down: ')..P.nameOf(z.cid,z.i)end
local function d5()local z=x.job
if not z then d.screen='town';return end
local o=z.cid
local aK=z.pay=='city'
local dm=aR(o)[z.i]local ef=bj({py=aK and'c'or nil,f=z.fid or dm and dm.f or(z.key=='shop'or z.key=='store')and(P.firmNear(o,z.i)or{}).id or nil},o)d.header(dy(z),(aK and i(false,'treasury ')or i(false,'you have '))..d.dollars(ef)..i(false,' · a worker gets ')..d.dollars(x.wage(o))..i(false,'/wk'))
local function ca(V)if z.a=='sec'then
local aB,aw=d.Plant.begin(z,V)if aB then x.job=nil;d.screen='plant'else d.err=aw or i(false,'Not now.')end
return
end
local aB,aw=x.start(z,V)if aB then x.job=nil;d.screen='town';P.cid=o;P.mode=nil else d.err=aw or i(false,'Not now.')end
end
local b=74
local bY=(z.a=='raze'or z.a=='build'and P.plan(o)[z.i].t=='house')and aK and x.anger(o,z.i)or 0
local ar=(P.plan(o)[z.i]or{}).t
if ar=='ruin'or ar=='wood'or ar=='field'then bY=0 end
for D,f in ipairs(x.offers(z))do
d.card(8,b,464,130)d.bold(18,b+7,ad(f.name),440,20)d.text(18,b+35,i(false,'people ')..f.n..i(false,' · weeks ')..f.weeks..i(false,' · total ')..d.dollars(f.price),440,19)d.text(18,b+61,i(false,'may be late: ')..f.late..'%'..(f.early>0 and f.weeks>1 and i(false,' · early: ')..f.early..'%'or''),440,17)
d.text(18,b+85,f.scam>0 and i(false,'may vanish')or i(false,'never let down'),270,17)d.text(18,b+106,f.scam>0 and i(false,'with the advance: ')..f.scam..'%'or i(false,'anybody'),270,17)d.btn(266,b+82,198,42,i(false,'Advance ')..d.dollars(f.first),function()
d.confirm(dy(z)..'?',ad(f.name)..i(false,': advance ')..d.dollars(f.first)..i(false,' now, the rest ')..d.dollars(f.price-f.first)..i(false,' in weekly parts.')..(bY>0 and i(false,' Approval -')..bY..'%.'or''),function()ca(f)end,i(false,'Hire'))
end)b=b+136
end
if not aK then
local f,aQ=x.hands(o)d.bold(16,b+4,i(false,'With your own workers'),448,19)if f then
d.text(16,b+30,f.name..i(false,': free ')..aQ..i(false,' · materials ')..d.dollars(z.mat),448,17)
local a=8
for D,s in ipairs({1,3,6})do
if s==1 or s<=aQ then
d.btn(a,b+54,150,50,s..i(false,' ppl · ')..x.crewWeeks(z.mw,s)..i(false,' wk'),function()ca({crew=s})end)a=a+157
end
end
d.wrap(i(false,'Wages go on as usual, but the shop has fewer hands. You can add or recall people later.'),b+112,444,20,3)
else d.wrap(i(false,'You need a business in this town with workers to spare.'),b+30,444,21,2)end
else
d.wrap((bY>0 and i(false,'People will be angry: approval -')..bY..'%. 'or'')
..(z.a=='move'and i(false,'First the new one is built, then the same people pull down the old one. The town loses nothing.')or z.key=='social'and(function()local h,l=x.social(o,z.i);return i(false,'When it is finished, the poor add +')..h..i(false,'%, the well-off neighbours take -')..l..'%.'end)()
or i(false,'New bidders come every two weeks. If the treasury is empty, the work stops.')),b+6,444,22,5)end
d.bottom(d.go(z.a=='sec'and'plant'or'town'))
end
local function d4()local o,C=P.cid or U.S(d.hero),P.sel
if not o or not C or not df(o)then d.screen='town';return end
local j=P.plan(o)[C]local cf=P.nameOf(o,C)local D,eu,cr=d.Politics.ensureCityGov(o)d.header(cf,i(false,'treasury ')..d.dollars(eu)..i(false,' · approval ')..cr..'%')
local b=76
local function bV(cA,cJ,bf)d.card(8,b,464,92,bf)d.bold(18,b+8,cA,436,21)d.wrap(cJ,b+37,436,22,2)b=b+100
end
local function cL(bf)return function()local aB,aw=bf();if not aB then d.err=aw or i(false,'Not now.')end end end
local aB,ex=x.can(o,C,'raze')
if not aB then d.wrap(ex or i(false,'The town can do nothing with this plot.'),84,444,25);d.bottom(d.go('town'));return end
local h=x.anger(o,C)local ek=j.t=='ruin'or j.t=='wood'or j.t=='field'local dl=x.plan(o,C,'raze',nil,'city')
local X=j.t=='obj'and tostring(j.k)or j.t=='own'and j.o.s or j.t
local bb=j.t=='obj'and x.gone[o]and x.gone[o][bS(j)]local cH=j.t=='obj'and aD.private(j.k)if P.MKEY[X]and not cH then
local dg=x.plan(o,C,'move',X,'city')bV(i(false,'Move · about ')..d.dollars(x.usual(o,dg)),i(false,'build a new one on free land, then pull this down; nobody is hurt'),function()x.tender(dg)end)
end
if j.t=='obj'and not cH then
local c=P.grade(o,j.k,j.u)if j.open and c<9 then bV(i(false,'Repair · ')..d.dollars(P.fixCost(o,j.k,c)),i(false,'condition ')..c..i(false,'/10, will rise by 4; approval +2%'),cL(function()return P.repair(o,j.k,j.u)end))end
if bb then bV(i(false,'Open again'),i(false,'condition ')..c..i(false,'/10, approval +2%; the service will cost money again'),cL(function()return x.close(o,C)end))elseif j.open then bV(i(false,'Close · approval -')..x.anger(o,C,true)..'%',i(false,'free and saves the budget, but the building decays and falls apart in about two years'),cL(function()return x.close(o,C)end))end
end
local eq=ek and i(false,'nobody minds')or i(false,'approval -')..h..'%'local dV=cH and i(false,'; the owner will complain, auditors may notice')or j.t=='obj'and h>=5 and i(false,'; the town has no other')or j.t=='house'and i(false,'; the price includes paying off the tenants')or''
bV(i(false,'Pull down · about ')..d.dollars(x.usual(o,dl)),eq..dV,function()x.tender(dl)end)d.wrap(i(false,'The wise order: build a replacement first, then pull down. The freed plot can take any building.'),b+6,444,23,3)
d.bottom(d.go('town'))end
O.reg('works',{reset=function()x.gone,x.job={},nil end,city_mod=dX,extra=function()return{g=x.gone}end,setExtra=function(a)x.gone,x.job=a.g or{},nil;if next(x.gone)and#U.Cities()>0 then aD.refresh();P.touch()end end,
screens={tender=d5,orders=d4},})
end
do
local d=O.V
local B,K,H,Y,aP=O.math.fl,O.math.min,O.math.max,O.math.round,O.math.clamp
local i,aI=d.L,d.roll
local U,aD,cW,al,an=d.World,d.Civic,d.Hero,d.Items,d.Transit
local function ad(w)return i(w[1],w[2])end
local function dT(c)return d.Town and d.Town.word(c)or''end
local _={sold={},seen={}}d.Market=_
local function bh()return d.elapsed or 0 end
local b2={{1,'cart',{false,'"Swift" bicycle'},1890,2100,22,1.5,1.1,0,0,10,15,{false,'light, needs no hay'}},{2,'cart',{false,'Farm cart'},0,1960,38,2.0,1.7,0,0,60,90,{false,'carries a lot, moves slowly'}},
{3,'cart',{false,'Sprung chaise'},0,1945,66,1.5,1.1,0,0,40,60,{false,'quick, made for travel'}},{4,'cart',{false,'Covered wagon'},0,1945,88,2.1,1.8,0,0,120,190,{false,'almost a house on wheels'}},
{5,'car',{false,'Forward T'},1910,1930,260,1.1,0.75,14,18,90,140,{false,'simple and tough'}},{6,'car',{false,'Fallow'},1928,1952,340,1.0,0.6,18,20,110,170,{false,'a family car'}},{7,'car',{false,'Volant Luxe'},1932,1960,620,0.9,0.5,24,24,120,190,{false,'fast and expensive'}},
{8,'car',{false,'Percheron lorry'},1924,1962,480,1.2,0.8,9,26,320,520,{false,'a lorry for business'}},{9,'car',{false,'Grasshopper motorcycle'},1920,2100,140,0.9,0.55,12,12,15,20,{false,'cheap and breezy'}},
{10,'car',{false,'Dawn'},1954,1986,420,0.9,0.45,15,24,120,200,{false,'a reliable town car'}},{11,'car',{false,'Boar off-roader'},1947,2100,560,0.8,0.6,4,28,170,260,{false,'not afraid of bad roads'}},
{12,'car',{false,'Pony'},1958,1992,250,1.0,0.55,20,16,70,110,{false,'tiny, but your own'}},{13,'car',{false,'Meridian'},1978,2100,720,0.8,0.35,16,30,140,230,{false,'made for long roads'}},{14,'car',{false,'Atlas truck'},1960,2100,900,1.0,0.6,8,36,650,1100,{false,'carries a whole workshop'}},
{15,'boat',{false,'Punt'},0,2100,30,2.2,2.2,0,0,40,60,{false,'for lakes and quiet shores'}},{16,'boat',{false,'Sailing boat'},0,2100,74,1.4,1.4,0,0,70,110,{false,'goes under sail'}},{17,'boat',{false,'Seagull launch'},1918,2100,280,0.8,0.8,0,0,90,140,{false,'the fastest on water'}},
}_.CARS=b2
local dO={cart=2,car=6,boat=15}function an.spec(w)return b2[w.m or dO[w.kind]or 2]end
function an.name(w)local r=b2[w.m or 0]return r and ad(r[3])or w.kind=='car'and i(false,'Automobile')or w.kind=='cart'and i(false,'Cart')or i(false,'Boat')
end
function an.hexHours(w,d9)local r=an.spec(w);return r[d9 and 8 or 7]end
function an.tank(w)return H(1,an.spec(w)[10])end
function an.fixCost(w)local d8=al.ownedHome[U.S(d.hero)or 0]return H(4,Y(an.spec(w)[6]*0.045*(d.Home.has(d8,'garage')and 0.5 or 1)))
end
function an.value(w)return H(3,Y(an.spec(w)[6]*(0.1+0.055*w.cond)))end
local function c4(A)return B(bh()/A)+(d.year or 0)*3 end
local c_={{false,'the pharmacist\'s widow'},{false,'a retired captain'},{false,'a garage at the edge of town'},{false,'a physics teacher'},{false,'the heirs'},{false,'a hill farmer'},{false,'a former cabman'},{false,'a dealer'}}
function _.vehicles(o)local k=U.Cities()[o]if not k or k.ghost then return{}end
local l,af=c4(14),{}local b4={}local dt=false
for D,q in ipairs(k.cells)do for A=1,6 do local s=U.near(q,A);if s and U.W(s)~=nil then dt=true end end end
for D,r in ipairs(b2)do
if d.year>=r[4]and d.year<=r[5]+22 and(r[2]~='boat'or dt)then b4[#b4+1]=r end
end
local s=3+K(3,k.class)local b_={}for e=1,s do
local r=b4[aI(o*71+e,l+91,#b4)]if r and not b_[r[1]]then
b_[r[1]]=true
local a6=d.year<=r[5]and aI(o*73+e,l+92,3)==1 and(r[2]~='car'or k.class>=2)
local bu=a6 and 10 or 1+aI(o*79+e,l+93,8)local dq=a6 and 10 or K(9,bu+aI(o*83+e,l+94,3)-1)local cg=d.year>r[5]and 0.8 or 1
local a9=H(4,Y(r[6]*(a6 and 1 or(0.16+0.065*dq))*cg*(88+aI(o*89+e,l+95,27))/100))local X=o..':'..l..':'..r[1]
if not _.sold[X]then af[#af+1]={s=r,new=a6,cond=bu,said=dq,price=a9,key=X,who=c_[aI(o+e*7,l+96,#c_)]}end
end
end
return af
end
function _.sharp(v)return cW.craftLevel(v,6)>=20 or cW.craftLevel(v,19)>=20 end
function _.buyVehicle(j)
local v=d.person
if v.cash<j.price then return false,i(false,'You are short of ')..d.dollars(j.price-v.cash)..'.'end
return O.tx(function()v.cash=v.cash-j.price
_.sold[j.key]=bh()local cj=1
for D,w in ipairs(an.vehicles)do cj=H(cj,w.id+1)end
an.vehicles[#an.vehicles+1]={id=cj,kind=j.s[2],hex=d.hero,cond=j.cond,fuel=j.s[2]=='car'and B(j.s[10]/(j.new and 1 or 3))or 0,m=j.s[1]}an.activeVid=cj;an.syncHere()d.log(i(false,'Purchase'),ad(j.s[3])..', '..d.dollars(j.price)..'.')
if j.said>j.cond then d.err=i(false,'It turned out the condition is not ')..j.said..i(false,' but ')..j.cond..'/10.'end
return true
end)end
function _.sellVehicle(w)local da=an.value(w)return O.tx(function()d.person.cash=d.person.cash+da
for e,ab in ipairs(an.vehicles)do if ab==w then table.remove(an.vehicles,e);break end end
an.activeVid=0;an.syncHere();U.updateRoutes()d.err=i(false,'Sold for ')..d.dollars(da)..'.'return true
end)end
local function dW(a,b,r)
local ae,a7=U.Art,d.oy
b=b+a7;d.oy=0
local aM,e=r[1],r[2]local function bp(aL,p)ae.stroke({aL-p,b,aL-B(p*0.7),b-B(p*0.7),aL,b-p,aL+B(p*0.7),b-B(p*0.7),aL+p,b,aL+B(p*0.7),b+B(p*0.7),aL,b+p,aL-B(p*0.7),b+B(p*0.7),aL-p,b});ae.ink(aL-1,b-1,3,3)end
if aM==1 or aM==9 then
bp(a+12,10);bp(a+46,10)ae.stroke({a+12,b,a+22,b-16,a+40,b-16,a+28,b,a+12,b,a+22,b-16,a+20,b-20,a+26,b-20,a+22,b-16,a+28,b,a+40,b-16,a+46,b,a+39,b-22,a+45,b-24})if aM==9 then ae.ink(a+24,b-12,14,9);ae.ink(a+18,b-22,18,4)end
elseif e=='cart'then
bp(a+14,9);bp(a+46,9)ae.stroke({a+4,b-10,a+58,b-10,a+62,b-22,a+2,b-22,a+4,b-10,a+4,b-16,a+60,b-16})if aM==4 then ae.stroke({a+4,b-22,a+6,b-38,a+20,b-43,a+44,b-43,a+58,b-38,a+60,b-22,a+44,b-22,a+44,b-43,a+20,b-43,a+20,b-22})elseif aM==3 then ae.stroke({a+4,b-22,a+8,b-36,a+30,b-38,a+34,b-30,a+14,b-22})end
ae.stroke({a+60,b-14,a+74,b-12})elseif e=='boat'then
ae.stroke({a+2,b-8,a+70,b-8,a+60,b+4,a+12,b+4,a+2,b-8,a+12,b-4,a+66,b-4})if aM==16 then ae.stroke({a+34,b-8,a+34,b-44,a+60,b-12,a+34,b-12,a+34,b-40,a+14,b-12,a+34,b-12})elseif aM==17 then ae.stroke({a+24,b-8,a+28,b-20,a+46,b-20,a+50,b-8,a+37,b-8,a+37,b-20})end
ae.stroke({a-2,b+8,a+8,b+6,a+18,b+8,a+28,b+6,a+38,b+8,a+48,b+6,a+58,b+8,a+70,b+6})elseif aM==8 or aM==14 then
bp(a+14,8);bp(a+58,8)ae.stroke({a+2,b-5,a+2,b-30,a+42,b-30,a+42,b-5,a+2,b-5,a+2,b-22,a+42,b-22,a+42,b-14,a+2,b-14})ae.stroke({a+44,b-5,a+44,b-28,a+58,b-28,a+63,b-16,a+72,b-14,a+72,b-5,a+44,b-5});ae.stroke({a+48,b-17,a+48,b-24,a+56,b-24,a+59,b-17,a+48,b-17})
else
local cd=aM==13 or aM==10 or aM==12
bp(a+15,8);bp(a+56,8)ae.stroke({a+2,b-4,a+2,b-15,a+14,b-18,a+20,b-(cd and 29 or 33),a+(cd and 42 or 46),b-(cd and 29 or 33),a+(cd and 52 or 48),b-18,a+70,b-14,a+72,b-4,a+2,b-4,a+2,b-10,a+72,b-10})ae.stroke({a+19,b-18,a+23,b-27,a+32,b-27,a+32,b-18,a+19,b-18});ae.stroke({a+35,b-18,a+35,b-27,a+42,b-27,a+46,b-18,a+35,b-18})
end
d.oy=a7
end
local function d1()local o,v=U.S(d.hero),d.person
local k=o and U.Cities()[o]if not k or k.ghost then d.screen='map';return end
d.header(i(false,'Vehicle market'),i(false,'Wallet ')..d.dollars(v.cash)..i(false,' · offers change every two weeks'))
local az=_.vehicles(o)if#az==0 then d.wrap(i(false,'Nobody is selling anything now. Come back in a couple of weeks.'),84,444,26)end
local h,l=d.pager(632,#az,4)for e=h,l do
local j=az[e]
local r,b=j.s,70+(e-h)*138
local by=j.new or _.sharp(v)or _.seen[j.key]d.card(8,b,464,132)dW(20,b+56,r)d.bold(108,b+8,ad(r[3]),240,20)d.bold(352,b+8,d.dollars(j.price),112,20,true)d.text(108,b+34,j.new and i(false,'new, 10/10')or by and(i(false,'checked: ')..j.cond..'/10')or(i(false,'the owner says ')..j.said..'/10'),250,17)
d.text(108,b+56,ad(r[13])..(j.new and''or' · '..ad(j.who)),356,16)d.text(18,b+80,i(false,'cargo +')..r[11]..i(false,' kg')..(r[10]>0 and i(false,' · tank ')..r[10]or''),216,16)d.text(18,b+102,i(false,'an hour: ')..B(5/r[8]+0.5)..i(false,' km on a road'),216,16)
if not by then
d.btn(236,b+80,112,46,i(false,'Check $3'),function()if v.cash<3 then d.err=i(false,'You need $3.');return end
O.tx(function()v.cash=v.cash-3;_.seen[j.key]=bh()end)d.err=j.cond<j.said and i(false,'The mechanic shook his head: really ')..j.cond..'/10.'or i(false,'The mechanic nodded: the owner is honest.')
end)end
d.btn(352,b+80,112,46,i(false,'Buy'),function()d.confirm(i(false,'Buy: ')..ad(r[3])..'?',i(false,'Price ')..d.dollars(j.price)..i(false,', condition ')..(by and j.cond or j.said)..'/10'..(by and''or i(false,' by the owner\'s word'))..i(false,'. You have ')..d.dollars(v.cash)..'.',function()
local aB,aw=_.buyVehicle(j);if aB then d.open('transit',2)else d.err=aw end
end,i(false,'Buy'))end)end
d.bottom(d.go('transit'))end
local bl={{{false,'Attic room'},0.30,1,false,{},1,{false,'a low ceiling and the best view in town'},{{1}}},
{{false,'Flat'},0.62,2,false,{},2,{false,'two rooms, the neighbours hear everything'},{{2}}},{{false,'Old cottage'},0.55,2,true,{garden=1},1,{false,'it creaks, but has an apple tree'},{{2},{1,1}}},
{{false,'House'},1.0,3,true,{},1,{false,'solid walls and a yard'},{{2,1},{3}}},{{false,'Large flat'},1.15,4,false,{books=1},3,{false,'tall windows, parquet, a library'},{{4}}},{{false,'House with a workshop'},1.3,4,true,{work=1},1,{false,'the former owner was a joiner'},{{4},{2,2},{3,1}}},
{{false,'Mansion'},2.6,8,true,{stove=1,books=1,garden=1},2,{false,'stucco, a garden and echoing halls'},{{4,4},{3,3,2}}},{{false,'Long barrack'},0.95,6,true,{},1,{false,'one floor, six doors in a row'},{{6}}},
{{false,'Long two-storey house'},2.4,10,true,{stove=1},2,{false,'two floors of five rooms, fit for an inn'},{{5,5}}},{{false,'Tenement house'},3.0,12,true,{pipes=1},3,{false,'twelve rooms, four floors and an eternal draught on the stairs'},{{3,3,3,3},{4,4,4}}},
{{false,'Tower house'},0.9,3,true,{},1,{false,'one room per floor: tea is upstairs'},{{1,1,1},{1,1,1,1}}},}_.HOMES=bl
function _.homeName(n)return n and n.tp and bl[n.tp]and ad(bl[n.tp][1])or i(false,'Own house')end
function _.hasYard(n)return not n.tp or bl[n.tp]==nil or bl[n.tp][4]end
function _.homes(o)local k=U.Cities()[o]local c2=k and not k.ghost and al.homePrice(k)if not c2 then return{}end
local l,af,b_=c4(28),{},{}for e=1,3+K(3,k.class)do
local bP=aI(o*61+e,l+71,#bl)local dA=aI(o*71+e,l+74,#bl[bP][8])local n=bl[bP]if k.class>=n[6]and not b_[bP]then
b_[bP]=true
local bu=1+aI(o*67+e,l+72,9)local X='h'..o..':'..l..':'..bP
if not _.sold[X]then
local cF=0
for D,m in ipairs(n[8][dA])do cF=cF+m end
af[#af+1]={tp=bP,h=n,shape=n[8][dA],rooms=cF,cond=bu,key=X,price=H(20,Y(c2*n[2]*(0.34+0.07*bu)*(90+aI(o+e,l+73,21))/100))}end
end
end
table.sort(af,function(a,b)return a.price<b.price end)
return af
end
function _.buyHome(o,j)local v,k=d.person,U.Cities()[o]if v.cash<j.price then return false,i(false,'You are short of ')..d.dollars(j.price-v.cash)..'.'end
return O.tx(function()v.cash=v.cash-j.price
local dn=Y((aD.monthlyRoomRent(k)or 40)*j.h[2])
local bc={}for e in pairs(j.h[5])do bc[e]=1 end
local a6={cond=j.cond,upkeep=H(4,Y(dn*0.18)),tenant=false,rentRate=dn,tp=j.tp,f=j.h[2],up=bc}d.Home.rooms(a6,j.shape)for C,n in pairs(d.Owner.notice(o))do if n~=true and n.key==j.key then a6.at=C end end
d.estate=al.addProp(o,a6)if a6.at then d.Town.own[o]=d.Town.own[o]or{};d.Town.own[o][a6.at]={k='home'};d.Town.touch()end
_.sold[j.key]=bh()d.log(i(false,'Home'),ad(j.h[1])..', '..U.title(k)..i(false,': bought for ')..d.dollars(j.price)..'.')
return true
end)end
local function db(a,b,bD,aN)d.House.facade(a,b,bD,aN)end
local function d3()local o,v=U.S(d.hero),d.person
local k=o and U.Cities()[o]if not k or k.ghost then d.screen='map';return end
d.header(i(false,'Homes for sale'),U.title(k)..i(false,' · wallet ')..d.dollars(v.cash)..i(false,' · new every month'))
local az=_.homes(o)if#az==0 then d.wrap(i(false,'Nothing is for sale now. Come back in a month.'),84,444,26)end
local h,l=d.pager(632,#az,4)for e=h,l do
local j=az[e]local b=70+(e-h)*138
d.card(8,b,464,132)
db(14,b+84,j.shape,j.h[4])d.bold(104,b+8,ad(j.h[1]),250,20)d.bold(356,b+8,d.dollars(j.price),108,20,true)d.text(104,b+34,i(false,'rooms ')..j.rooms..(#j.shape>1 and i(false,', floors ')..#j.shape or'')..i(false,' · cond. ')..j.cond..'/10'..(j.h[4]and i(false,' · yard')or''),356,17)
d.text(104,b+56,ad(j.h[7]),356,16)local a={}for D,N in ipairs(d.Home and d.Home.UP or{})do if j.h[5][N[1]]then a[#a+1]=d.lower(d.Home.upName(N,o))end end
for D,N in ipairs(d.Home and d.Home.ROOMS or{})do if j.h[5][N[1]]then a[#a+1]=d.lower(ad(N[2]))end end
d.text(18,b+94,#a>0 and i(false,'included: ')..table.concat(a,', ')or j.cond<4 and i(false,'needs a lot of repair')or'',326,16)
d.btn(352,b+80,112,46,i(false,'Buy'),function()d.confirm(i(false,'Buy: ')..ad(j.h[1])..'?',i(false,'Price ')..d.dollars(j.price)..i(false,', condition ')..j.cond..i(false,'/10. You have ')..d.dollars(v.cash)..'.',function()
local aB,aw=_.buyHome(o,j);if aB then d.screen='estate'else d.err=aw end
end,i(false,'Buy'))end)end
d.bottom(d.go('housing'))end
local function d2()local n,o=d.Home.target()if not n then d.screen=U.S(d.hero)and'housing'or'map';return end
local v,k=d.person,U.Cities()[o]
local bc=n.up or{}local de=n==al.ownedHome[o]and v.housing=='own'd.header(_.homeName(n),U.title(k)..i(false,' · condition ')..n.cond..'/10 · '..dT(n.cond))d.card(8,72,464,96)db(14,160,d.Home.shape(n),_.hasYard(n))
d.text(116,82,i(false,'Upkeep $')..H(1,Y(n.upkeep/4))..i(false,' a week'),348,18)d.text(116,108,i(false,'Would sell for ')..d.dollars(al.homeValue(o,n)),348,18)d.bold(116,134,n.tenant and(n.cond>=3 and i(false,'Income $')..al.rentIncome(n,k)..i(false,' a week')or i(false,'No tenants: needs repair'))or de and i(false,'You live here')or i(false,'Empty'),348,19)
d.bold(16,182,i(false,'How it is used'),448,19)local function cB(b,bU,cA,cJ,bf)d.card(8,b,464,58,bf)if bU then d.box(11,b+3,458,52);d.box(12,b+4,456,50)end
d.bold(20,b+6,(bU and'● 'or'')..cA,440,19)d.text(20,b+32,cJ,440,16)end
cB(210,de,i(false,'I live here'),i(false,'your own home: +75 energy, stress -8 a night'),function()if d.Home.ownRooms(n)==0 then d.err=i(false,'Every room is let, there is nowhere to sleep. Keep at least one.');return end
O.tx(function()al.moveInto(o,n)end)end)cB(274,n.tenant and n.mode==nil,i(false,'Let to a family'),'$'..al.rentIncome(n,k,'family')..i(false,' a week, calm wear'),function()if n.cond<3 then d.err=i(false,'Repair first: at least 3/10.');return end
O.tx(function()n.tenant,n.mode=true,nil;al.syncHousing()end)if v.housing=='none'then d.err=i(false,'Let. Now you need a bed yourself: see Where I live.')end
end)local cu=d.Home.roomIncome(n,k)cB(338,n.tenant and n.mode~=nil,i(false,'Let room by room'),cu>0 and('$'..cu..i(false,' a week, rooms let: ')..d.Home.count(n,'rent')+d.Home.count(n,'dorm')+d.Home.count(n,'shop')+d.Home.count(n,'plant'))or i(false,'first set rooms aside for it'),function()
if n.cond<3 then d.err=i(false,'Repair first: at least 3/10.');return end
local function bU()O.tx(function()n.tenant,n.mode=true,'rooms';al.syncHousing()end)end
if cu>0 then bU()else
local s,a9,ca=d.Home.allLet(n,'rent')
d.confirm(i(false,'Turn every room into one to let?'),i(false,'Rooms: ')..s..i(false,', price ')..d.dollars(a9)..i(false,'. One by one they can be changed in Rooms.'),function()if ca()then bU()end end,i(false,'Do it'))
end
end)d.btn(8,408,228,56,i(false,'Repair $')..al.repairCost(o,n)..' (+1)',function()local q=al.repairCost(o,n)if n.cond>=10 then d.err=i(false,'It is in top condition.');return end
if v.cash<q then d.err=i(false,'Not enough money.');return end
O.tx(function()v.cash=v.cash-q;n.cond=n.cond+1;n.wear=0 end)end)d.btn(244,408,228,56,i(false,'Rooms')..': '..d.Home.total(n),d.go('home_up'))if not bc.furn then d.btn(8,470,464,52,i(false,'Furniture for tenants · $22 (+20% rent)'),function()d.Home.buildKey('furn')end)
else d.text(16,484,i(false,'Furnished for tenants: +20% rent.'),448,18)end
d.btn(8,530,464,52,i(false,'Sell for ')..d.dollars(al.homeValue(o,n)),function()local w=al.homeValue(o,n)d.confirm(i(false,'Sell it?'),_.homeName(n)..i(false,'. You will get ')..d.dollars(w)..i(false,'. The deal cannot be undone.'),function()
O.tx(function()v.cash=v.cash+w;al.removeProp(o,n);d.estate=nil;d.log(i(false,'Home'),_.homeName(n)..', '..U.title(k)..i(false,': sold for ')..d.dollars(w)..'.')end)d.open('housing',2)end,i(false,'Sell'))end)d.wrap(i(false,'Each home beyond the first is taxed $4 a month. Rent grows with condition, heating, water and light.'),594,444,22,4)
d.bottom(function()d.open('housing',2)end)end
O.reg('market',{reset=function()_.sold,_.seen={},{}end,week_end=function()for D,k in ipairs({_.sold,_.seen})do for e,A in pairs(k)do if bh()-A>60 then k[e]=nil end end end
for D,w in ipairs(an.vehicles)do
local n=al.ownedHome[U.S(w.hex)or 0]if not d.Home.has(n,'garage')then
w.wear=(w.wear or 0)+1
if w.wear>=20 then w.wear=0;w.cond=H(1,w.cond-1)end
end
end
end,extra=function()local dB,dc={},{}for D,w in ipairs(an.vehicles)do dB[w.id]={m=w.m,w=w.wear}end
for o,n in pairs(al.ownedHome)do dc[o]={t=n.tp,f=n.f,m=n.mode,r=n.r,a=n.at}end
return{v=dB,h=dc,s=_.sold,e=_.seen}end,setExtra=function(a)_.sold,_.seen=a.s or{},a.e or{}for D,w in ipairs(an.vehicles)do local h=a.v and a.v[w.id];if h then w.m,w.wear=h.m,h.w end end
for o,h in pairs(a.h or{})do local n=al.ownedHome[o];if n then n.tp,n.f,n.mode,n.r,n.at=h.t,h.f,h.m,h.r,h.a end end
end,screens={cars=d1,homes=d3,estate=d2},})
end
do
local d=O.V
local y,at=d.Iso,d.Home
local B,K,H,Y,aP=O.math.fl,O.math.min,O.math.max,O.math.round,O.math.clamp
local i,aI=d.L,d.roll
local U,al=d.World,d.Items
local function ad(w)return i(w[1],w[2])end
local J={f=1,c=1,up=nil,pick=false}
d.House=J
local t,a1,M=y.path,y.mark,y.tree
local function F(a,b,g,n)t({a,b,a+g,b,a+g,b+n,a,b+n,a,b});a1({a,b,a+g,b,a+g,b+n,a,b+n})end
local function E(a,b,g,n)local v,ao={},false
if g>=n then for e=0,n-1 do local h,l=a,a+g-1;if ao then h,l=l,h end;ao=not ao;v[#v+1]=h;v[#v+1]=b+e;v[#v+1]=l;v[#v+1]=b+e end
else for e=0,g-1 do local h,l=b,b+n-1;if ao then h,l=l,h end;ao=not ao;v[#v+1]=a+e;v[#v+1]=h;v[#v+1]=a+e;v[#v+1]=l end end
t(v);a1({a,b,a+g-1,b,a+g-1,b+n-1,a,b+n-1})end
local function aS(a,b,g,n,bF)y.hatch(a,b,a+g,b,a+g,b+n,a,b+n,bF or 3)end
local function bk(a,b,g,n,bF)y.hatch(a,b,a,b+n,a+g,b+n,a+g,b,bF or 3)end
local function aJ(a,b,p)local v,ao={},false
for e=-p,p do local m=B((p*p-e*e)^0.5+0.5);local h,l=a-m,a+m;if ao then h,l=l,h end;ao=not ao;v[#v+1]=h;v[#v+1]=b+e;v[#v+1]=l;v[#v+1]=b+e end
t(v);a1({a-p,b-p,a+p,b-p,a+p,b+p,a-p,b+p})end
local function ah(a,b,p)local v={};for e=0,10 do local h=e*math.pi/5;v[#v+1]=a+p*math.cos(h);v[#v+1]=b+p*math.sin(h)end;t(v)end
local function am(a,c,dv)aJ(a,c-(dv and 15 or 20),2)if dv then E(a-2,c-12,5,7);t({a+2,c-6,a+7,c-6,a+7,c,a+8,c,a+8,c-7,a+2,c-7})
else E(a-2,c-17,5,9);t({a-2,c-8,a-2,c,a-1,c,a-1,c-8,a+2,c-8,a+2,c,a+1,c,a+1,c-8})end
end
local function dh(a,b,g,n)t({a+2,b+n-3,a+g*0.4,b+4,a+g*0.6,b+n-5,a+g*0.75,b+5,a+g-2,b+n-3});F(a,b,g,n)end
local function b0(a,b,g,n)t({a+g/2,b,a+g/2,b+n,a+g/2,b+n*0.4,a,b+n*0.4,a+g,b+n*0.4})
t({a+1,b,a+4,b+n*0.5,a+1,b+n,a+2,b,a+1,b+n});t({a+g-1,b,a+g-4,b+n*0.5,a+g-1,b+n,a+g-2,b,a+g-1,b+n})F(a,b,g,n);t({a-2,b+n+1,a+g+2,b+n+1})end
local function eb(a,b,s)t({a,b,a,b+s,a-5,b+s+5,a+5,b+s+5,a,b+s,a-3,b+s+4,a+3,b+s+4})end
local av={}J.DRAW=av
function av.bed(a,g,k,c,r)local l=K(g-4,46)E(a+2,c-20,3,20);F(a+5,c-15,9,5);aS(a+15,c-14,l-18,8,3);F(a+5,c-14,l-6,9);E(a+l-2,c-12,2,12);t({a+5,c-4,a+l-2,c-4})if g>58 then F(a+g-12,c-11,10,11);t({a+g-7,c-11,a+g-7,c-16,a+g-11,c-16,a+g-9,c-22,a+g-5,c-22,a+g-3,c-16,a+g-7,c-16})end
b0(a+B(g/2)-7,k+6,15,17)end
function av.kitchen(a,g,k,c,r,cC)t({a+9,c-27,a+7,c-31,a+10,c-34,a+8,c-38})E(a+6,c-25,9,4);F(a+2,c-20,17,20);E(a+6,c-12,9,7);t({a+4,c-16,a+17,c-16})if cC and g>50 then F(a+21,c-33,13,33);t({a+21,c-22,a+34,c-22});E(a+23,c-19,2,6);a,g=a+14,g-14 end
local m=a+24
if g>44 then t({m,c,m,c-13,m-2,c-13,a+g-3,c-13,a+g-3,c-14,m-2,c-14,m-2,c-13});t({a+g-6,c-13,a+g-6,c});ah(m+7,c-17,2);F(m+13,c-19,4,5)end
local b=k+15
for e=0,2 do F(a+g-8-e*7,b-6-e%2*2,4,6+e%2*2)end
t({a+g-26,b,a+g-2,b,a+g-2,b+1,a+g-26,b+1})
end
function av.living(a,g,k,c,r)if g>60 then
if d.year>=1955 then F(a+g-17,c-20,15,12);F(a+g-15,c-18,9,8);t({a+g-10,c-20,a+g-14,c-28,a+g-10,c-20,a+g-5,c-27})else F(a+g-16,c-20,14,12);bk(a+g-14,c-18,10,8,2)end
t({a+g-15,c-8,a+g-15,c,a+g-15,c-8,a+g-4,c-8,a+g-4,c})
end
am(a+16,c-2,true)local l=K(g-8,42)F(a+2,c-14,5,12);F(a+l-2,c-14,5,12);F(a+7,c-9,l-9,6);aS(a+8,c-19,l-11,9,5);F(a+7,c-20,l-9,12)t({a+4,c-2,a+4,c});t({a+l,c-2,a+l,c})dh(a+B(g/2)-10,k+8,20,13)end
function av.books(a,g,k,c,r)
local l=g>52 and g-22 or g-4
if g>52 then am(a+g-11,c-1,true);F(a+g-17,c-10,12,9);t({a+g-18,c-10,a+g-18,c-22,a+g-15,c-22,a+g-15,c-10})end
local s=H(3,B((c-k-10)/13))for e=0,s-1 do
local b=c-2-e*13
local v,ao,m={},false,a+4
while m<a+l-2 do
local n=7+(m*7+e*5+r)%4
if(m+e)%11~=0 then for Q=0,1 do local h,ab=b,b-n;if ao then h,ab=ab,h end;ao=not ao;v[#v+1]=m+Q;v[#v+1]=h;v[#v+1]=m+Q;v[#v+1]=ab end end
m=m+3
end
t(v);t({a+2,b+1,a+l,b+1})end
t({a+2,c,a+2,c-s*13,a+l,c-s*13,a+l,c,a+l-1,c,a+l-1,c-s*13})end
function av.work(a,g,k,c,r)
local l=K(g-4,48)E(a+8,c-22,10,5);t({a+13,c-22,a+13,c-27,a+9,c-27,a+17,c-27});F(a+l-16,c-23,11,6)E(a+2,c-17,l,3);E(a+5,c-14,3,14);E(a+l-4,c-14,3,14);t({a+8,c-5,a+l-4,c-5})local b=k+10
t({a+6,b,a+20,b+4,a+20,b+9,a+18,b+7,a+16,b+8,a+14,b+6,a+12,b+7,a+10,b+5,a+8,b+5,a+6,b})
E(a+25,b,8,4);t({a+28,b+4,a+28,b+14,a+29,b+14,a+29,b+4});t({a+38,b,a+38,b+8,a+36,b+13,a+40,b+13,a+39,b+8,a+39,b})end
function av.nursery(a,g,k,c,r)local l=K(g-16,36)for e=0,5 do local m=a+3+e*l/5;t({m,c-4,m,c-20})end
t({a+2,c-20,a+3+l,c-20,a+3+l,c,a+3+l,c-4,a+2,c-4,a+2,c,a+2,c-20});E(a+5,c-9,l-4,4)
F(a+g-9,c-7,7,7);F(a+g-8,c-14,6,6);aJ(a+g-14,c-3,3)local q=a+B(l/2)t({q,k,q,k+8,q-12,k+10,q-12,k+15,q-14,k+18,q-10,k+18,q-12,k+15,q-12,k+10,q,k+8,q,k+17,q-2,k+20,q+2,k+20,q,k+17,q,k+8,q+12,k+10,q+12,k+15,q+10,k+18,q+14,k+18,q+12,k+15})
end
function av.gym(a,g,k,c,r)local q=a+13
t({q,k,q,k+12});F(q-6,k+12,12,26);aS(q,k+13,6,24,2);am(a+29,c)if g>46 then local m=a+g-13;E(m-2,c-6,3,6);E(m+8,c-6,3,6);t({m,c-3,m+9,c-3})end
t({a+g-12,k+8,a+g-12,c-12,a+g-4,c-12,a+g-4,k+8,a+g-4,k+14,a+g-12,k+14,a+g-12,k+20,a+g-4,k+20,a+g-4,k+26,a+g-12,k+26})
end
function av.office(a,g,k,c,r)local l=K(g-6,44)am(a+12,c-1,true);F(a+23,c-22,12,6);t({a+25,c-22,a+25,c-28,a+33,c-28,a+33,c-22})E(a+16,c-16,l-14,3);F(a+l-10,c-13,11,12);t({a+l-10,c-7,a+l+1,c-7});t({a+18,c-13,a+18,c})
dh(a+B(g/2)-13,k+7,26,15)end
function av.rent(a,g,k,c,r)local l=K(g-14,36)E(a+2,c-16,2,16);F(a+4,c-13,7,4);F(a+4,c-11,l-4,6);aS(a+12,c-11,l-13,5,4);t({a+l,c-5,a+l,c})F(a+g-11,c-9,10,9);t({a+g-8,c-9,a+g-8,c-12,a+g-4,c-12,a+g-4,c-9})
if r%2==0 then am(a+g-6,c-10)end
b0(a+B(g/2)-8,k+6,15,16)end
function av.dorm(a,g,k,c,r)local s=g>62 and 2 or 1
local l=s==2 and B((g-8)/2)or K(g-4,46)for e=0,s-1 do
local m=a+2+e*(l+4)for Q=0,1 do
local b=c-6-Q*20
F(m+3,b-7,7,4);F(m+2,b-4,l-4,5)
if(r+e+Q)%3~=0 then aJ(m+8,b-8,2);aS(m+12,b-9,l-17,6,2);t({m+11,b-4,m+12,b-9,m+l-5,b-8,m+l-3,b-4})end
end
E(m,c-36,2,36);E(m+l-2,c-36,2,36)end
end
function av.shop(a,g,k,c,r)local l=K(g-6,40)am(a+l-8,c-10);F(a+8,c-24,10,3);t({a+13,c-21,a+13,c-17})
E(a+3,c-17,l,2);bk(a+4,c-14,l-2,14,5);F(a+4,c-15,l-2,15)for e=0,1 do
local b=k+13+e*12
for m=0,B((g-8)/8)-1 do local n=4+(m*3+e+r)%4;if(m+e)%3==0 then E(a+4+m*8,b-n,5,n)else F(a+4+m*8,b-n,5,n)end end
t({a+2,b,a+g-3,b,a+g-3,b+1,a+2,b+1})
end
end
function av.plant(a,g,k,c,r)local q=a+16
ah(q,c-22,10);ah(q,c-22,4);for e=0,3 do local h=e*math.pi/4;t({q-10*math.cos(h),c-22-10*math.sin(h),q+10*math.cos(h),c-22+10*math.sin(h)})end
t({q-4,c-32,a+g-14,k+9,a+g-12,k+13,q+8,c-14});ah(a+g-12,k+10,4)
F(a+4,c-12,24,12);aS(a+5,c-11,22,10,3)if g>42 then am(a+g-12,c)end
if g>60 then F(a+g-32,c-8,9,8);F(a+g-30,c-15,8,7)end
end
function av.bath(a,g,k,c,r)t({a+9,c-25,a+9,k});t({a+11,c-25,a+11,k})for e=0,2 do aJ(a+6+e*4,c-24-e%2*2,2)end
E(a+5,c-11,9,6);F(a+2,c-21,16,21)for e=0,2 do local m=a+22+e*7;t({m,c-32,m+3,c-36,m,c-40,m+3,c-44,m,c-48})end
local l=K(g-24,44)local m=a+g-l
am(m+l-12,c-23,true)E(m+B(l/2),c-23,l-B(l/2),3);E(m,c-11,l,3)t({m+l-2,c-20,m+l-2,c});t({m+B(l/2)+1,c-20,m+B(l/2)+1,c-11});t({m+2,c-8,m+2,c})
if g>52 then F(m+5,c-18,9,7);t({m+5,c-15,m+14,c-15});t({m+9,c-18,m+6,c-25,m+9,c-18,m+9,c-27,m+9,c-18,m+13,c-25})end
end
function av.garage(a,g,k,c,r)local l=K(g-4,66)local h=a+2
aJ(h+B(l*0.22),c-5,5);aJ(h+B(l*0.78),c-5,5)t({h+l*0.34,c-17,h+l*0.4,c-25,h+l*0.68,c-25,h+l*0.76,c-17});t({h+l*0.54,c-25,h+l*0.54,c-8})
E(h+l-3,c-14,3,3);t({h+l*0.46,c-13,h+l*0.5,c-13})t({h,c-7,h,c-15,h+4,c-17,h+l*0.3,c-18,h+l*0.38,c-27,h+l*0.7,c-27,h+l*0.8,c-18,h+l,c-16,h+l,c-7,h,c-7})a1({h,c-7,h,c-16,h+l*0.3,c-18,h+l*0.38,c-27,h+l*0.7,c-27,h+l*0.8,c-18,h+l,c-16,h+l,c-7})
ah(a+8,k+11,6);ah(a+8,k+11,3)local b=k+16
for e=0,2 do F(a+g-9-e*8,b-8,6,8)end
t({a+g-28,b,a+g-2,b,a+g-2,b+1,a+g-28,b+1})end
function av.empty(a,g,k,c,r)t({a+g-14,c,a+g-9,c-34,a+g-8,c-34,a+g-3,c,a+g-8,c-34,a+g-6,c-14,a+g-12,c-14,a+g-10,c-24,a+g-7,c-24,a+g-5,c-6,a+g-13,c-6})
F(a+8,c-8,9,8);t({a+8,c-8,a+12,c-14,a+17,c-8})t({a,k+8,a+8,k,a,k+4,a+4,k,a,k+12,a+12,k})end
local I,bs=404,88
local aY
local function bT(n)local p=at.rooms(n)local as=0
for D,f in ipairs(p)do as=H(as,#f)end
local aN=d.Market.hasYard(n)
local G=K(90,B(330/as))local R=K(76,B((I-bs-(aN and 62 or 52))/#p))local ac=240-B(as*G/2)return p,as,G,R,ac,aN
end
local function em(a,g,b,n,ci,bu)local aX=34
local h,l=a-9,a+g+9
local bn=K(B(g/2)-4,34)if bu>=3 and d.Home.lit then local v={};for m=0,3 do local aL,b5,p=a+g-18+m*8,b-aX-14-m*5,2+m;for e=0,5 do v[#v+1]=aL-p*math.cos(e*1.05);v[#v+1]=b5-p*math.sin(e*1.05)end end;t(v)end
F(a+g-27,b-aX-10,12,4);aS(a+g-21,b-aX-6,5,22,2);F(a+g-25,b-aX-6,8,24)ah(a+B(g/2),b-15,6);t({a+B(g/2)-6,b-15,a+B(g/2)+6,b-15,a+B(g/2),b-15,a+B(g/2),b-21,a+B(g/2),b-9});a1({a+B(g/2)-7,b-22,a+B(g/2)+7,b-22,a+B(g/2)+7,b-8,a+B(g/2)-7,b-8})
for e=0,4 do
local bd=b-3-e*7
local bz,dp=h+bn*(b-bd)/aX,l-bn*(b-bd)/aX
local v,m={bz,bd},bz+(e%2)*5
while m<dp-4 do v[#v+1]=m;v[#v+1]=bd;v[#v+1]=m;v[#v+1]=bd-4;v[#v+1]=m;v[#v+1]=bd;m=m+9 end
v[#v+1]=dp;v[#v+1]=bd
t(v)end
E(h-2,b-2,l-h+5,3)t({h,b,h+bn,b-aX,l-bn,b-aX,l,b});t({h+bn,b-aX-1,l-bn,b-aX-1})
a1({h,b,h+bn,b-aX,l-bn,b-aX,l,b})end
local function bR(n,o)local p,as,G,R,ac,aN=bT(n)local bc=n.up or{}local cC=d.modernTown(o)and d.year>=1950
y.begin(0,84,479,424,1,0,0,I)y.at(0,0)local ci=B((n.rentRate or 7)*13+(n.tp or 0)*7)
for f=#p,1,-1 do
local ak=I-(f-1)*R
local W=ak-R
for q,e in ipairs(p[f])do
local a=ac+(q-1)*G
local r=ci+f*5+q*3
if bc.power then if e~='nursery'and e~='shop'and e~='books'then eb(a+B(G/2)+(e=='living'and 24 or e=='office'and 22 or 0),W+4,3)end end
if n.cond<5 then local m=a+8+r*7%(G-24);t({m,W+4,m+5,W+12,m+1,W+18,m+7,W+27,m+4,W+34});t({m+5,W+12,m+11,W+15})end
av[e](a+5,G-9,W+4,ak-5,r,cC)if bc.stove and e~='kitchen'and e~='plant'and d.modernTown(o)and G>70 then aS(a+G-17,ak-14,11,8,2);t({a+G-17,ak-14,a+G-6,ak-14,a+G-6,ak-6,a+G-17,ak-6,a+G-17,ak-14})end
local v={}for m=0,B((G-8)/7)do local h=a+4+m*7;for D,w in ipairs({h,ak-4,h+3,ak-1,h+3,ak-4})do v[#v+1]=w end end
t(v)E(a-(q==1 and 2 or 1),W,q==1 and 5 or 3,R)if q==#p[f]then E(a+G-2,W,5,R)end
E(a-2,ak-1,G+5,3)if f==#p or q>#p[f+1]then E(a-2,W-1,G+5,4)end
a1({a,W,a+G,W,a+G,ak,a,ak})end
local bi=p[f+1]and#p[f+1]or 0
if f<#p and#p[f]>bi then
local h,l=ac+bi*G+4,ac+#p[f]*G
local v={}for m=0,B((l-h)/8)do local w=h+m*8;for D,g in ipairs({w,W-2,w,W-13,K(l,w+8),W-13,w,W-13,w,W-11,K(l,w+8),W-11,w,W-11,w,W-2})do v[#v+1]=g end end
t(v)end
end
local es=I-#p*R
if aN then
at.lit=true
em(ac,#p[#p]*G,es,0,ci,n.cond)if bc.garden then for e=0,11 do local a=70+e*31;t({a,I+14,a,I+9,a-4,I+6,a,I+9,a+4,I+6,a,I+9,a,I+5})end;t({60,I+15,420,I+15})end
if bc.garden then M(60,0,46);M(24,0,58)else M(30,0,60);M(54,0,40,true)end
M(452,0,64,true);M(430,0,44,true)if bc.power then t({400,I,400,I-150,402,I-150,402,I,402,I-142,390,I-142,413,I-142});t({413,I-142,440,I-132,479,I-136})end
t({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});t({396,108,401,104,406,108,411,104,416,108});t({424,118,428,115,432,118,436,115,440,118})
else
local b=I-R
for c9=0,4 do
local c=I-c9*R
for e=0,9 do
local a=8+e*47
if c-R>60 then
if(e*3+c9+ci)%4==0 then aS(a+12,c-R+14,24,R-34,3)end
t({a+24,c-20,a+24,c-R+14,a+24,c-R+26,a+12,c-R+26,a+36,c-R+26});t({a+12,c-R+14,a+36,c-R+14,a+36,c-20,a+12,c-20,a+12,c-R+14});t({a+9,c-19,a+39,c-19})
end
end
t({2,c,477,c});t({2,c-3,477,c-3})end
t({2,I,2,84});t({477,I,477,84})end
t({0,I+1,479,I+1});t({0,I+2,479,I+2})y.hatch(0,I+4,479,I+4,470,I+18,-9,I+18,9)return y.tidy(16)end
local function X(n,o)
local k={o,n.cond,d.year,n.tp or 0,n.tenant and 1 or 0}for D,f in ipairs(at.rooms(n))do k[#k+1]=table.concat(f,',')end
for D,N in ipairs(at.UP)do k[#k+1]=n.up and n.up[N[1]]and'1'or'0'end
return table.concat(k,';')end
function J.facade(a,b,bD,aN)local a7=d.oy
b=b+a7;d.oy=0
local as=0
for D,s in ipairs(bD)do as=H(as,s)end
local G,bt=K(20,B(80/as)),K(18,B(46/#bD))if not aN then
d.box(a+8,b-62,68,62);for p=0,3 do for q=0,3 do if not(p==1 and q<#bD+as-1)then d.box(a+15+q*15,b-56+p*15,8,9)else d.ink(a+15+q*15,b-56+p*15,8,9)end end end
d.oy=a7;return
end
local ac=a+42-B(as*G/2)for f,s in ipairs(bD)do
d.box(ac,b-f*bt,s*G,bt+1)for q=1,s do if f==1 and q==1 then d.ink(ac+B(G/2)-3,b-bt+5,6,bt-5)else d.ink(ac+(q-1)*G+B(G/2)-3,b-f*bt+5,6,H(4,bt-10))end end
local bi=bD[f+1]or 0
if s>bi then
local h,l,bd=ac+bi*G-3,ac+s*G+3,b-f*bt
local v,ao={},false
for e=0,bi==0 and 12 or 2 do local bz,p=h+e,l-e;if bz>p then break end;if ao then bz,p=p,bz end;ao=not ao;v[#v+1]=bz;v[#v+1]=bd-e;v[#v+1]=p;v[#v+1]=bd-e end
if d.g.polyline then d.g:polyline(v)end
end
end
d.line(a,b,a+84,b)d.oy=a7
end
local function a8(a,b,bf)d.cut(a,b,36,36);d.box(a,b,36,36);d.box(a+1,b+1,34,34);d.ink(a+9,b+16,18,4);d.ink(a+16,b+9,4,18)d.hit(a,b,36,36,bf,'+')end
function J.screen(n,o)local p,as,G,R,ac,aN=bT(n)local v,k=d.person,U.Cities()[o]
if J.h~=n then J.h,J.f,J.c,J.up,J.pick,J.add=n,1,1,nil,false,nil end
J.f=aP(J.f,1,#p);J.c=aP(J.c,1,#p[J.f])d.header(d.Market.homeName(n),U.title(k)..i(false,' · condition ')..n.cond..i(false,'/10 · rooms ')..at.total(n)..(aN and i(false,' of 12')or''))
local e=X(n,o)if not aY or aY.k~=e then aY={k=e,out=bR(n,o)}end
local a7=d.oy
d.oy=0
y.show(aY.out)for f,ai in ipairs(p)do for q in ipairs(ai)do
local a,b=ac+(q-1)*G,I-f*R
if not J.up and not J.add and f==J.f and q==J.c then for m=3,5 do d.box(a+m,b+m,G-2*m,R-2*m)end end
d.hit(a,b,G,R,function()J.f,J.c,J.up,J.add,J.pick=f,q,nil,nil,false end,'room '..f..':'..q)end end
if aN then for f=1,#p+1 do if at.canAdd(n,f)then
local s=p[f]and#p[f]or 0
local a,b=ac+s*G+(f==1 and 8 or B(G/2)-18),I-f*R+B(R/2)-18
if f==#p+1 then a,b=ac-46>4 and ac-46 or 6,H(88,I-#p*R-38)elseif f==1 then a=K(438,a)end
a8(a,b,function()J.add,J.up,J.pick=f,nil,false end)end end end
d.oy=a7
if J.pick then
local Q=0
for D,A in ipairs(at.ROOMS)do if aN or not A[7]then
Q=Q+1
local a,b=8+(Q-1)%2*234,412+B((Q-1)/2)*39
d.btn(a,b,230,37,ad(A[2])..' · $'..A[3],function()if at.setRoom(n,J.f,J.c,A[1])then J.pick=false end end)end end
d.bottom(d.go('estate'));return
end
local s=0
for D,N in ipairs(at.UP)do
if aN or N[1]~='garden'then
local a,b=8+s%4*117,412+B(s/4)*40
local ea=n.up and n.up[N[1]]local cf=({stove=i(false,'Heat'),garden=i(false,'Garden'),furn=i(false,'Furniture'),power=i(false,'Light'),pipes=i(false,'Water')})[N[1]]d.box(a,b,113,37);if J.up==N[1]then d.box(a+1,b+1,111,35);d.box(a+2,b+2,109,33)end
d.text(a+4,b+8,cf..(ea and' ●'or' $'..N[3]),105,17,true)d.hit(a,b,113,37,function()J.up,J.add=N[1],nil end,cf)s=s+1
end
end
local b=s>4 and 498 or 460
if J.add and at.canAdd(n,J.add)then
local q=at.addCost(o,J.add)d.bold(16,b,J.add==#p+1 and i(false,'A new floor')or J.add==1 and i(false,'An extension at the side')or i(false,'A room on floor ')..J.add,448,21)
d.wrap(i(false,'The house grows by a room, up to 12. You decide later what it will be.'),b+27,444,21,2)d.btn(8,b+76,464,56,i(false,'Build the room · ')..d.dollars(q),function()
local f=J.add
if at.addRoom(n,o,f)then J.f,J.c,J.add=f,#n.r[f],nil end
end)elseif J.up then
local N
for D,ab in ipairs(at.UP)do if ab[1]==J.up then N=ab end end
d.bold(16,b,at.upName(N,o),448,21)d.wrap(d.upper(ad(N[4]))..(N[5]and d.year<N[5]and i(false,'. Available from ')..N[5]..i(false,'')or'')..'.',b+27,444,21,2)
if n.up and n.up[N[1]]then d.text(16,b+90,i(false,'Already there.'),448,19)else d.btn(8,b+76,464,56,i(false,'Install · $')..N[3],function()at.buildKey(N[1])end)end
else
local ar=p[J.f][J.c]local A
for D,ab in ipairs(at.ROOMS)do if ab[1]==ar then A=ab end end
d.bold(16,b,at.roomName(ar)..(#p>1 and i(false,' · floor ')..J.f or''),448,21)d.wrap(A and d.upper(ad(A[4]))..'.'or i(false,'Bare walls and a bucket of paint. Decide what it will be.'),b+27,444,21,2)
local c7=ar=='work'and not n.tenant and n==al.ownedHome[o]d.btn(8,b+76,c7 and 228 or 464,56,A and i(false,'Change purpose')or i(false,'What will it be?'),function()J.pick=true end)if c7 then d.btn(244,b+76,228,56,i(false,'An evening · 3 h'),at.evening)end
local dd=at.roomIncome(n,k)d.text(16,b+142,dd>0 and i(false,'Rooms let bring in $')..dd..i(false,' a week.')or aN and i(false,'The + sign on the picture adds a room.')or i(false,'A flat cannot grow: there are neighbours.'),448,17)
end
d.bottom(d.go('estate'))end
J.pen={frame=F,solid=E,shade=aS,rows=bk,ball=aJ,ring=ah,person=am,window=b0,plus=a8,DRAW=av}O.reg('house',{reset=function()aY=nil;J.h=nil end})
end
do
local d=O.V
local J,ag,be,y=d.House,d.Biz,d.Works,d.Iso
if not(J and ag and be)then return end
local B,K,H,Y,aP=O.math.fl,O.math.min,O.math.max,O.math.round,O.math.clamp
local ay=math.ceil
local i=d.L
local U,P=d.World,d.Town
local function ad(w)return i(w[1],w[2])end
local u={f=1,c=1}d.Plant=u
local aW=J.pen
local F,E,aS,bk,aJ,ah,am,b0,a8=aW.frame,aW.solid,aW.shade,aW.rows,aW.ball,aW.ring,aW.person,aW.window,aW.plus
local t,a1=y.path,y.mark
local cZ,cT=6,4
local cX={2,12,6,12,12,[9]=12}function u.limit(f)return cX[f.fmt]or 0 end
function u.has(f)return f~=nil and not f.illegal and cX[f.fmt]~=nil end
local dI={{'store',{false,'Storeroom'},{false,'supplies -5%'},{false,'supplies cost 5% less, up to two count'},0.10},
{'office',{false,'Office'},{false,'keeps order'},{false,'two more workshops or six more departments run without losses, up to two count'},0.12},{'canteen',{false,'Canteen'},{false,'work +6%, calm'},{false,'people work 6% better, a third fewer accidents and strikes'},0.10},
{'fix',{false,'Repair shop'},{false,'half the wear'},{false,'equipment wears out half as fast'},0.12},{'power',{false,'Engine house'},{false,'own power'},{false,'the plant runs on when the town has no power'},0.16},
{'lab',{false,'Drawing office'},{false,'price +$1'},{false,'goods sell for $1 more, up to two count'},0.18},{'dock',{false,'Loading bay'},{false,'delivery -50%'},{false,'delivery at half price, 5% more buyers'},0.12},
{'show',{false,'Show window'},{false,'buyers +8%'},{false,'8% more buyers, up to two count'},0.10},}local dL,dP={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local b3={{'bread',{false,'Bread and grocery'},'loaf',0.10,0,1.15,1},{'meat',{false,'Meat and fish'},'sausage',0.14,1,1.05,1},{'fruit',{false,'Fruit and greens'},'apple',0.08,0,1.05,1},{'wear',{false,'Clothes'},'coat',0.16,2,0.9,1},
{'shoes',{false,'Shoes and bags'},'boot',0.16,2,0.85,1},{'ware',{false,'Household goods'},'pot',0.12,1,0.95,1},{'toys',{false,'Toys and books'},'ball',0.12,1,0.85,2},{'beauty',{false,'Perfume and haberdashery'},'bottle',0.16,3,0.75,2},
{'furn',{false,'Furniture'},'chair',0.22,4,0.65,2},{'tech',{false,'Radio and appliances'},'radio',0.28,5,0.7,2,1925},{'jewel',{false,'Watches and gold'},'watch',0.34,7,0.5,3},{'cafe',{false,'Cafe'},'cup',0.14,1,1,1},
}local dN={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local aE,ae={},{}for D,A in ipairs(b3)do aE[A[1]]=A end
for D,A in ipairs(dI)do ae[A[1]]=A end
local bq={a=1,b=2,c=3}
local dK={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local dQ={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local cV={{{false,'Forge and anvil'},{false,'Lathes'},{false,'Precision machines'},{false,'Stamping line'}},
{{false,'Hand looms'},{false,'Power looms'},{false,'Jacquard looms'},{false,'Automatic line'}},{{false,'Benches and saws'},{false,'Frame saw'},{false,'Joinery machines'},{false,'Cutting line'}},
{{false,'Ovens and vats'},{false,'Steam boilers'},{false,'Copper vats'},{false,'Bottling line'}},{{false,'Assembly tables'},{false,'Winding machines'},{false,'Precision benches'},{false,'Assembly line'}},
}local dR={{false,'Counter'},{false,'Glass cases and a till'},{false,'Self-service'}}function u.gears(f)return ag.retail(f)and dQ or dK end
function u.gearName(f,s)return ad((ag.retail(f)and dR or cV[f.prof or 1]or cV[1])[s])end
local function a2(r)local e,c=r:match('^(%a+)(%d*)$');return e,tonumber(c)or 1 end
u.split=a2
function u.works(e)return bq[e]~=nil or aE[e]~=nil end
function u.name(f,e)if e=='empty'then return i(false,'Empty space')end
if bq[e]then local l=ag.branchDef(f.prof or 1);return(d.ru and l[6]or l[7])[bq[e]]end
return ad((aE[e]or ae[e])[2])end
local dS={'ware','wear','furn','bread','tech'}local function a9(f)return ag.FORMATS[f.fmt][4]end
function u.rooms(f)if f.r then return f.r end
local s,p=aP(f.level or 1,1,5),{{}}if f.fmt==9 then p={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif ag.retail(f)then
local bw=dS[f.prof or 1]if bw=='tech'and d.year<1925 or f.fmt==1 and bw=='furn'then bw='ware'end
p[1][1]=bw.. 1
for D,A in ipairs(b3)do if#p[1]<s and A[1]~=bw and A[7]==1 then p[1][#p[1]+1]=A[1].. 1 end end
else for e=1,s do p[1][e]=({'a','b','c','a','b'})[e].. 1 end end
f.r=p
if not ag.retail(f)then f.ext=f.ext or s-1 end
u.sync(f)return p
end
function u.total(f)local s=0;for D,p in ipairs(u.rooms(f))do s=s+#p end;return s end
function u.sync(f)local s=0
for D,p in ipairs(f.r)do for D,r in ipairs(p)do if u.works(a2(r))then s=s+1 end end end
f.level=H(1,s);f.st=nil
end
function u.stats(f)local p=u.rooms(f)local k=U.Cities()[f.cid]local aF=k and k.class or 1
if f.st and f.st.y==d.year and f.st.cl==aF then return f.st end
local A,cU=ag.FORMATS[f.fmt],u.gears(f)local r={y=d.year,cl=aF,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bC,cs={},{}for D,ai in ipairs(p)do for D,ab in ipairs(ai)do
local e,c=a2(ab)r.total=r.total+1
if u.works(e)then
local m,bK=cU[c]or cU[1],aE[e]r.n=r.n+1
bC[e]=(bC[e]or 0)+1
if bC[e]==1 then r.kinds=r.kinds+1 end
local cv=A[5]*A[6]*m[2]r.slots=r.slots+H(1,ay(A[5]*m[1]))
r.cap=r.cap+cv
local cN=cv*m[4]*H(0.35,1-0.09*(r.n-1))*(bC[e]>1 and(bK and 0.6 or 0.9)or 1)if bK then cN=cN*bK[6]*(aF<bK[7]and 0.5 or 1)end
r.dem=r.dem+cN
r.val=r.val+cv*(m[3]+(bK and bK[5]or 0))r.wear=r.wear+m[5]else cs[e]=(cs[e]or 0)+1 end
end end
local function h(e,aw)return K(cs[e]or 0,aw)end
r.val=Y(r.val/H(1,r.cap))+(ag.retail(f)and 0 or(r.kinds-1))+h('lab',2)r.dem=r.dem*(1+0.08*h('show',2)+0.05*h('dock',1))r.work=1+0.06*h('canteen',1)r.calm=1-0.33*h('canteen',1)r.wear=r.wear/H(1,r.n)*(h('fix',1)>0 and 0.5 or 1)
r.raw=1-0.05*h('store',2)r.del=h('dock',1)>0 and 0.5 or 1
r.power=h('power',1)>0
r.order=2*h('office',2)r.teams=ag.retail(f)and ay(r.n/3)or r.n
r.keep=H(0,r.total-1)*H(1,Y(A[11]*0.25))f.st=r
return r
end
function u.line(f)local af,bC={},{}for D,ai in ipairs(u.rooms(f))do for D,ab in ipairs(ai)do local e=a2(ab);if u.works(e)and not bC[e]then bC[e]=true;af[#af+1]=u.name(f,e)end end end
return table.concat(af,', ')end
local function bj(f)return d.person.cash+H(0,f.cash)end
local function dw(f,s,bf)if bj(f)<s then d.err=i(false,'You need ')..d.dollars(s)..i(false,' in the cash box and wallet together.');return false end
return O.tx(function()ag.payFrom(f,s);bf();u.sync(f);return true end)end
local function ba(f,e)if bq[e]then return 0.10+0.05*bq[e]end
return aE[e]and aE[e][4]or ae[e][5]end
function u.roomCost(f,e)return H(6,Y(a9(f)*ba(f,e)))end
function u.gearCost(f,c)return H(5,Y(a9(f)*u.gears(f)[c][6]))end
function u.setRoom(f,h,q,e)local ai=u.rooms(f)[h]if not ai or not ai[q]or not(u.works(e)or ae[e])then return false end
local cl=a2(ai[q])if cl==e then return false end
if aE[e]and aE[e][8]and d.year<aE[e][8]then d.err=i(false,'Nobody sells that yet. Wait until ')..aE[e][8]..i(false,'.');return false end
if u.works(cl)and not u.works(e)and u.stats(f).n<=1 then d.err=i(false,'This is the last place where the business earns.');return false end
return dw(f,u.roomCost(f,e),function()ai[q]=u.works(e)and e.. 1 or e end)
end
function u.setGear(f,h,q,c)local ai=u.rooms(f)[h]local e,cl=a2(ai and ai[q]or'empty')local m=u.gears(f)[c]if not u.works(e)or not m or cl==c then return false end
if d.year<m[7]then d.err=i(false,'No such equipment yet. Wait until ')..m[7]..i(false,'.');return false end
return dw(f,u.gearCost(f,c),function()ai[q]=e..c;f.cond=K(10,f.cond+1)d.log(i(false,'Business'),f.name..': '..d.lower(u.gearName(f,c))..', '..d.lower(u.name(f,e))..'.')end)end
function u.canAdd(f,h)local p=u.rooms(f)if u.total(f)>=u.limit(f)or f.b then return false end
if h==#p+1 then return h<=cT and u.limit(f)>2 end
return p[h]~=nil and#p[h]<(h==1 and cZ or#p[h-1])end
function u.job(f,h)local s=u.total(f)local q=Y(a9(f)*0.36*(1+0.12*(s-1))*(h>1 and 1.15 or 1))local l=f.b
if l then return{cid=f.cid,i=2000+f.id,a='sec',fid=f.id,fl=l.fl,mw=H(1,ay(l.mw)),mat=0}end
return{cid=f.cid,i=2000+f.id,a='sec',fid=f.id,fl=h,mw=H(3,Y(q*0.5/be.wage(f.cid))),mat=Y(q*0.3)}end
function u.begin(z,V)local f=be.firm(z.fid)if not f or not f.b and not u.canAdd(f,z.fl)then return false end
local bv=V.crew and z.mat or V.first
if bj(f)<bv then return false,i(false,'You need ')..d.dollars(bv)..'.'end
if V.crew and V.crew>(f.workers or 0)-be.away(f)then return false,i(false,'There are no free workers.')end
return O.tx(function()ag.payFrom(f,bv)
local j={k='shop',f=f.id,fl=z.fl,mw=z.mw}if V.crew then j.cw={f=f.id,n=V.crew};j.w=be.crewWeeks(z.mw,V.crew)else local bX=V.price-V.first;j.w=V.weeks;j.ct={n=ad(V.name),p=V.n,r=bX,q=ay(bX/V.weeks),d=V.late,s=V.scam,e=V.early,t=V.weeks}end
f.b=j
d.log(i(false,'Building'),f.name..i(false,': the extension has begun, weeks: ')..j.w..'.')return true
end)end
local function dj(f,h,cP)local p=u.rooms(f)if h>1 and(not p[h-1]or#(p[h]or{})>=#p[h-1])then h=1 end
p[h]=p[h]or{}
p[h][#p[h]+1]=cP
u.sync(f)end
function u.grow(f)local p=u.rooms(f)if u.total(f)>=u.limit(f)then return false end
local aH={}for D,ai in ipairs(p)do for D,ab in ipairs(ai)do aH[a2(ab)]=true end end
local e=not aH.a and'a'or not aH.b and'b'or not aH.c and'c'or'a'
if ag.retail(f)then e='bread';for D,A in ipairs(b3)do if not aH[A[1]]and A[7]==1 then e=A[1];break end end end
for h=1,cT do if h==#p+1 or p[h]and#p[h]<(h==1 and cZ or#p[h-1])then dj(f,h,e.. 1);return true end end
end
function u.shrink(f)local p=u.rooms(f)if u.total(f)<2 then return end
local bO=p[#p]local e=a2(bO[#bO])if u.works(e)and u.stats(f).n<=1 then return end
table.remove(bO);if#bO==0 then p[#p]=nil end
u.sync(f)end
local function ew(D,bo)for D,f in ipairs(ag.firms)do
if f.b and f.cond>0 and be.tick(f.cid,f.b,bo)then
dj(f,f.b.fl,'empty');f.b=nil
f.lastEvent=i(false,'The extension is ready. Decide what it will be.')d.log(i(false,'Building'),f.name..i(false,': the extension is ready.'))if bo and not bo.stopReason then bo.stopReason=f.name..i(false,': the extension is ready.')end
end
end
end
local aa={}function aa.loaf(a,b)t({a,b,a,b-4,a+2,b-7,a+8,b-7,a+10,b-4,a+10,b,a,b});t({a+3,b-6,a+4,b-3});t({a+6,b-6,a+7,b-3})end
function aa.sausage(a,b)for e=0,1 do E(a+1+e*5,b-9,3,8)end;t({a,b-11,a+10,b-11})end
function aa.apple(a,b)aJ(a+4,b-3,3);t({a+4,b-6,a+6,b-9})end
function aa.coat(a,b)t({a+3,b-10,a+7,b-10,a+10,b-6,a+8,b-5,a+8,b,a+2,b,a+2,b-5,a,b-6,a+3,b-10});t({a+5,b-10,a+5,b})end
function aa.boot(a,b)E(a+1,b-9,4,7);E(a+1,b-3,9,3)end
function aa.pot(a,b)E(a+1,b-6,8,6);t({a-1,b-5,a+11,b-5});t({a+1,b-8,a+8,b-8,a+5,b-8,a+5,b-10})end
function aa.ball(a,b)ah(a+5,b-5,4);t({a+1,b-5,a+9,b-5})end
function aa.bottle(a,b)for e=0,1 do F(a+e*6,b-6,4,6);t({a+2+e*6,b-6,a+2+e*6,b-10})end end
function aa.chair(a,b)t({a+1,b,a+1,b-10,a+2,b-10,a+2,b-5,a+8,b-5,a+8,b,a+7,b,a+7,b-4,a+2,b-4,a+2,b})end
function aa.radio(a,b)F(a,b-8,11,8);ah(a+4,b-4,2);t({a+8,b-6,a+8,b-2})end
function aa.watch(a,b)ah(a+5,b-5,5);t({a+5,b-8,a+5,b-5,a+7,b-4})end
function aa.cup(a,b)F(a+1,b-5,6,5);t({a+7,b-4,a+9,b-4,a+9,b-1,a+7,b-1});t({a+3,b-7,a+4,b-10})end
function aa.radiator(a,b)for e=0,3 do t({a+e*3,b,a+e*3,b-9,a+e*3+1,b-9,a+e*3+1,b})end;t({a,b-8,a+10,b-8});t({a,b-2,a+10,b-2})end
function aa.tool(a,b)E(a,b-10,9,4);E(a+3,b-6,2,6)end
function aa.roll(a,b)ah(a+3,b-4,4);t({a+3,b-8,a+10,b-8,a+10,b,a+3,b})end
function aa.crate(a,b)F(a,b-9,10,9);t({a,b-9,a+10,b});t({a,b,a+10,b-9})end
function aa.can(a,b)for e=0,1 do F(a+e*6,b-8,5,8);E(a+e*6,b-6,5,3)end end
function aa.battery(a,b)F(a,b-7,10,7);E(a+1,b-9,3,2);E(a+7,b-9,3,2);t({a,b-4,a+10,b-4})end
function aa.wheel(a,b)ah(a+5,b-5,5);aJ(a+5,b-5,1)end
local function cI(a,g,b,a0,s,eo)local bF=14
s=K(s or 9,B((g-6)/bF))local h=a+g-s*bF
for e=0,s-1 do if(e+(eo or 1))%4~=0 then aa[a0](h+e*bF,b-1)end end
t({h-2,b,a+g-2,b});t({h-2,b+1,a+g-2,b+1})
end
local br={}br[1]={function(a,g,k,c)t({a+6,c-28,a+10,k,a+18,k,a+22,c-28,a+6,c-28});F(a+4,c-14,20,14);bk(a+5,c-13,18,12,4)t({a+8,c-14,a+11,c-21,a+13,c-16,a+16,c-23,a+20,c-14})local m=a+K(g-18,44);E(m-2,c-14,16,3);E(m+2,c-11,7,5);E(m-1,c-6,13,6);am(m-10,c)
end,function(a,g,k,c)local l=K(g-18,40)F(a+3,c-34,l,34);for e=1,B(l/5)-1 do t({a+3+e*5,c-32,a+3+e*5,c-13})end
E(a+1,c-35,l+4,3);E(a+1,c-14,l+4,4);aS(a+4,c-24,l-2,10,2);am(a+l+11,c-1,true)end,function(a,g,k,c)local l=K(g-14,44)
E(a+2,c-16,l,3);t({a+5,c-13,a+5,c,a+8,c-13});t({a+l-2,c-13,a+l-2,c,a+l-5,c-13})F(a-1+6,c-21,l-2,4);t({a+22,c-21,a+32,c-33,a+37,c-30,a+28,c-21,a+26,c-23});am(a+l+7,c)end,function(a,g,k,c)t({a+2,c,a+2,c-22,a+6,c-29,a+15,c-32,a+24,c-29,a+28,c-22,a+28,c,a+2,c});t({a+9,c-6,a+9,c-15,a+15,c-19,a+21,c-15,a+21,c-6,a+9,c-6});aS(a+10,c-14,10,7,2)
t({a+13,c-32,a+13,k});t({a+17,c-32,a+17,k})if g>56 then local m=a+g-20;t({m,c,m-2,c-8,m,c-17,m+14,c-17,m+16,c-8,m+14,c,m,c});t({m-1,c-5,m+15,c-5});t({m-1,c-12,m+15,c-12})end
am(a+35,c)end,function(a,g,k,c)local l=K(g-6,54)E(a+3,c-15,l,3);t({a+6,c-12,a+6,c});t({a+l,c-12,a+l,c})
for e=0,2 do ah(a+22+e*5,c-20,4)end
t({a+l-6,c-15,a+l-6,c-28,a+l-14,c-32,a+l-18,c-26,a+l-11,c-26,a+l-14,c-32});am(a+12,c-1,true)end,}br[2]=function(a,g,k,c,l)local m=a+K(g-12,46)E(a+2,k+5,g-6,2);ah(a+14,k+6,6);ah(a+14,c-20,6)t({a+8,k+6,a+8,c-20});t({a+20,k+6,a+20,c-20})
E(a+5,c-13,40,4);E(a+7,c-9,5,9);E(a+37,c-9,5,9)F(a+8,c-26,13,13)if l==2 then for e=0,4 do t({a+24+e*4,c-13,a+24+e*4,c-25})end;t({a+22,c-25,a+42,c-25})elseif l==3 then ah(a+32,c-15,8);for e=0,5 do local h=e*1.05;t({a+32+8*math.cos(h),c-15+8*math.sin(h),a+32+10*math.cos(h+0.3),c-15+10*math.sin(h+0.3)})end
elseif l==4 then t({a+24,c-13,a+24,c-25,a+28,c-30,a+38,c-30,a+42,c-25,a+42,c-13});ah(a+33,c-21,3);t({a+33,c-30,a+33,c-36,a+37,c-36})else E(a+21,c-21,12,2);F(a+33,c-24,8,11)end
if g>58 then am(a+g-9,c)end
end
br[3]=function(a,g,k,c,l)
local q=a+10
E(q-3,c-38,6,34);E(q-7,c-4,26,4);F(q+3,c-37,15,10);E(q+9,c-27,3,7);E(q+2,c-15,18,3);ah(q+22,c-32,4)if l==2 then bk(q+4,c-36,13,8,2)elseif l==4 then ah(q+11,c-18,5)else E(q+7,c-19,8,4)end
if g>50 then am(q+32,c-1,true)end
if g>70 then F(a+g-14,c-22,12,22);t({a+g-14,c-15,a+g-2,c-15});t({a+g-14,c-8,a+g-2,c-8})end
end
br[4]=function(a,g,k,c,l,a0)E(a+2,c-14,g-5,2);E(a+2,c-7,g-5,2)for e=0,B((g-8)/9)-1 do ah(a+7+e*9,c-9,2)end
t({a+6,c-5,a+6,c});t({a+g-8,c-5,a+g-8,c})
for e=0,B((g-26)/17)do aa[a0](a+4+e*17,c-15)end
local m=a+g-12
F(m-4,k+6,12,8);t({m+2,k+14,m+2,k+22,m-5,c-26,m-8,c-22,m-5,c-26,m-1,c-23})end
local x={}x[1]=function(a,g,k,c,a0)local l=K(g-6,46)am(a+l-8,c-10);F(a+7,c-23,9,3);t({a+12,c-20,a+12,c-17})
E(a+3,c-17,l,2);bk(a+4,c-14,l-2,14,5);F(a+4,c-15,l-2,15)end
x[2]=function(a,g,k,c,a0)local l=K(g-5,62)am(a+l-5,c-10);F(a+l-22,c-25,10,8);t({a+l-22,c-25,a+l-19,c-29,a+l-12,c-29,a+l-12,c-25})F(a+3,c-17,l,17);t({a+3,c-4,a+3+l,c-4})
for e=0,B((l-6)/15)-1 do aa[a0](a+7+e*15,c-5)end
end
x[3]=function(a,g,k,c,a0)local l=g-22
for Q=0,1 do for e=0,B(l/14)-1 do aa[a0](a+5+e*14,c-4-Q*15)end;t({a+3,c-3-Q*15,a+3+l,c-3-Q*15})end
t({a+2,c,a+2,c-32,a+4+l,c-32,a+4+l,c})am(a+g-7,c);t({a+g-17,c-11,a+g-15,c-4,a+g-11,c-4,a+g-10,c-11,a+g-17,c-11})
end
local a4={}function a4.store(a,g,k,c,r)for Q=0,2 do for e=0,B((g-6)/13)-1 do if(e*2+Q+r)%5~=0 and not(Q==2 and e%2==1)then F(a+3+e*13,c-12-Q*13,12,12);t({a+3+e*13,c-7-Q*13,a+15+e*13,c-7-Q*13})end end end
end
a4.office=aW.DRAW.office
function a4.canteen(a,g,k,c,r)
for e=0,g>60 and 1 or 0 do local m=a+6+e*34;am(m,c-1,true);E(m+9,c-13,14,2);t({m+16,c-11,m+16,c});aa.cup(m+11,c-14)end
t({a+g-12,c-20,a+g-3,c-20});b0(a+B(g/2)-8,k+6,16,14)end
function a4.fix(a,g,k,c,r)aW.DRAW.work(a,g,k,c,r);if g>58 then am(a+g-7,c)end
end
function a4.power(a,g,k,c,r)local q=a+18
ah(q,c-18,15);ah(q,c-18,12);aJ(q,c-18,2)for e=0,2 do local h=e*1.05;t({q-12*math.cos(h),c-18-12*math.sin(h),q+12*math.cos(h),c-18+12*math.sin(h)})end
t({q,c-18,a+g-22,c-16});F(a+g-24,c-23,20,14);E(a+g-26,c-9,24,9);t({a+g-8,c-23,a+g-8,k});t({a+g-12,c-23,a+g-12,k})
end
function a4.lab(a,g,k,c,r)for e=0,g>62 and 1 or 0 do local m=a+4+e*36;t({m+12,c,m+17,c-14,m+22,c});t({m+8,c-12,m+24,c-32,m+28,c-28,m+12,c-8,m+8,c-12});t({m+14,c-16,m+22,c-26,m+23,c-21});am(m+3,c)end
end
function a4.dock(a,g,k,c,r)F(a+g-34,c-40,32,40);bk(a+g-33,c-39,30,13,4)
aa.crate(a+g-29,c-1);aa.crate(a+g-17,c-1);aa.crate(a+g-23,c-11);am(a+g-44,c)if g>62 then aa.crate(a+4,c-1);aa.crate(a+4,c-11)end
end
function a4.show(a,g,k,c,r)F(a+3,k+8,g-8,c-k-16);t({a+8,k+30,a+22,k+12});t({a+13,k+32,a+27,k+14})
aa.coat(a+14,c-12);aJ(a+19,c-25,2);t({a+19,c-12,a+19,c-9});aa.chair(a+g-26,c-9);t({a+3,c-9,a+g-5,c-9})t({a+g-12,k+8,a+g-12,k+14,a+g-16,k+18,a+g-8,k+18,a+g-12,k+14})end
a4.empty=aW.DRAW.empty
local I,bs=404,88
local aY
local function bT(f)
local p=u.rooms(f)local as=0
for D,ai in ipairs(p)do as=H(as,#ai)end
local G=K(90,B(336/as))local R=K(76,B((I-bs-54)/#p))return p,as,G,R,240-B(as*G/2)end
local function bO(f,a,g,b,el)if el then
local s=H(1,Y(g/45))
local r=g/s
local n=a+g-20
E(n,b-60,11,60);E(n-2,b-62,15,3)if f.cond>0 and not f.conserved then for e=0,2 do ah(n+10+e*9,b-66-e*5,4+e)end end
a1({n-2,b-62,n+13,b-62,n+13,b,n-2,b})for e=0,s-1 do
local h=a+e*r
t({h,b,h,b-22,h+r,b,h,b});for m=1,3 do t({h+3,b-3-m*4,h+r*(1-(3+m*4)/22)-3,b-3-m*4})end
t({h+1,b-22,h+1,b});a1({h,b,h,b-22,h+r,b})end
E(a-4,b-2,g+8,4)else
local l=K(g+6,150)local h=a+B((g-l)/2)F(h,b-30,l,20);F(h+2,b-28,l-4,16);t({h+10,b-10,h+10,b-4});t({h+l-10,b-10,h+l-10,b-4})E(a-5,b-4,g+10,5);t({a-2,b-7,a+g+2,b-7})
end
end
local function bR(f)local p,as,G,R,ac=bT(f)local bE=ag.retail(f)y.begin(0,84,479,424,1,0,0,I)y.at(0,0)for h=#p,1,-1 do
local ak=I-(h-1)*R
local W=ak-R
for q,ab in ipairs(p[h])do
local a,e,s=ac+(q-1)*G,a2(ab)local r=f.id*3+h*5+q*3
local bm,g,k,c=a+5,G-9,W+4,ak-5
if f.cond<5 then local m=a+8+r*7%(G-24);t({m,W+4,m+5,W+12,m+1,W+18,m+7,W+27})end
if bq[e]then
local a0=dN[f.prof or 1][bq[e]]if s==1 then br[1][f.prof or 1](bm,g,k,c)elseif s==4 then br[4](bm,g,k,c,f.prof,a0)else br[s](bm,g,k,c,f.prof)end
if R>60 then cI(bm+g-(s==4 and 30 or 44),s==4 and 14 or 44,k+18,a0,s==4 and 0 or 3,0)end
elseif aE[e]then
x[s](bm,g,k,c,aE[e][3])if s<3 then if R>58 then cI(bm,g,k+14,aE[e][3],9,r);end;cI(bm,g,k+(R>58 and 29 or 14),aE[e][3],9,r+2)end
else a4[e](bm,g,k,c,r)end
if not bE then t({a+4,ak-4,a+G-4,ak-4})else local v={};for m=0,B((G-8)/8)do local w=a+4+m*8;for D,ax in ipairs({w,ak-4,w,ak-1,w,ak-4})do v[#v+1]=ax end end;t(v)end
E(a-(q==1 and 2 or 1),W,q==1 and 5 or 3,R)if q==#p[h]then E(a+G-2,W,5,R)end
E(a-2,ak-1,G+5,3)if h==#p or q>#p[h+1]then E(a-2,W-1,G+5,4)end
a1({a,W,a+G,W,a+G,ak,a,ak})end
local bi=p[h+1]and#p[h+1]or 0
if h<#p and#p[h]>bi then local v,l=ac+bi*G+4,ac+#p[h]*G;t({v,W-9,l,W-9,l,W-2});t({v,W-5,l,W-5})end
end
bO(f,ac,#p[#p]*G,I-#p*R,not bE)if f.b then
local s=f.b.fl
local a=ac+#(p[s]or{})*G+6
local b=I-(s-1)*R
if a+46<478 then t({a,b,a,b-56});t({a+40,b,a+40,b-56});for e=1,3 do t({a-3,b-e*17,a+43,b-e*17})end;t({a,b,a+40,b-17,a,b-34,a+40,b-51});E(a+8,b-22,16,4)end
end
t({14,I,14,I-62,24,I-66,24,I-62})y.tree(466,0,52)if ac>70 then if bE then y.tree(44,0,46,true)else local c=I;aJ(28,c-4,4);aJ(58,c-4,4);F(38,c-26,28,18);bk(39,c-25,26,16,6);t({20,c-5,20,c-14,25,c-22,37,c-22,37,c-5,20,c-5})end end
t({0,I+1,479,I+1});t({0,I+2,479,I+2})y.hatch(0,I+4,479,I+4,470,I+18,-9,I+18,9)return y.tidy(16)end
local function X(f)local k={f.id,f.cond<5 and 1 or 0,f.conserved and 1 or 0,d.year,f.b and f.b.fl or 0}for D,ai in ipairs(u.rooms(f))do k[#k+1]=table.concat(ai,',')end
return table.concat(k,';')end
function u.open(f)u.h=nil;for s,ab in ipairs(ag.firms)do if ab==f then ag.selIdx=s end end;d.err=nil;d.screen='plant'end
local function dr()local f=ag.firms[ag.selIdx];return u.has(f)and f or nil end
local function en()local f=dr()
if not f then d.screen='business';return end
local p,as,G,R,ac=bT(f)if u.h~=f.id then u.h,u.f,u.c,u.add=f.id,1,1,nil end
u.f=aP(u.f,1,#p);u.c=aP(u.c,1,#p[u.f])local bE=ag.retail(f)d.header(f.name,U.title(U.Cities()[f.cid])..i(false,' · rooms ')..u.total(f)..i(false,' of ')..u.limit(f)..i(false,' · equipment ')..f.cond..'/10')
local e=X(f)if not aY or aY.k~=e then aY={k=e,out=bR(f)}end
local a7=d.oy
d.oy=0
y.show(aY.out)if bE then d.bold(ac+B(#p[#p]*G/2)-73,I-#p*R-29,f.fmt==9 and i(false,'STORE')or i(false,'SHOP'),146,15,true)end
for h,ai in ipairs(p)do for q in ipairs(ai)do
local a,b=ac+(q-1)*G,I-h*R
if not u.add and h==u.f and q==u.c then for m=3,5 do d.box(a+m,b+m,G-2*m,R-2*m)end end
d.hit(a,b,G,R,function()u.f,u.c,u.add=h,q,nil end,'section '..h..':'..q)end end
if f.cond>0 then for h=1,#p+1 do if u.canAdd(f,h)then
local s=p[h]and#p[h]or 0
local a,b=ac+s*G+(h==1 and 8 or B(G/2)-18),I-h*R+B(R/2)-18
if h==#p+1 then a,b=ac-46>4 and ac-46 or 6,H(88,I-#p*R-38)elseif h==1 then a=K(438,a)end
a8(a,b,function()u.add=h end)end end end
d.oy=a7
local b=412
local r=u.stats(f)local ar,c=a2(p[u.f][u.c])
if u.add and u.canAdd(f,u.add)then
local z=u.job(f,u.add)d.bold(16,b,u.add==#p+1 and i(false,'A new floor')or u.add==1 and i(false,'An extension at the side')or i(false,'An extension on floor ')..u.add,448,21)d.wrap(i(false,'Contractors or your own workers build it. You decide what goes in when it is done.'),b+28,444,21,2)
d.btn(8,b+80,464,54,i(false,'Choose builders · about ')..d.dollars(be.usual(f.cid,z)),function()be.tender(z)end)else
d.bold(16,b,u.name(f,ar)..(#p>1 and i(false,' · floor ')..u.f or''),448,21)local cM
if u.works(ar)then
local m,A=u.gears(f)[c],ag.FORMATS[f.fmt]cM=u.gearName(f,c)..i(false,'. Places: ')..H(1,ay(A[5]*m[1]))..i(false,', output up to ')..Y(A[5]*A[6]*m[2])..i(false,' a week.')..(aE[ar]and(U.Cities()[f.cid].class or 1)<aE[ar][7]and i(false,' The town is small, few buy.')or'')
else cM=ae[ar]and d.upper(ad(ae[ar][4]))..'.'or i(false,'Bare walls and an echo. Decide what it will be.')end
d.wrap(cM,b+28,444,21,2)local dz=u.works(ar)d.btn(8,b+80,dz and 228 or 464,54,ar=='empty'and i(false,'What will it be?')or i(false,'Purpose'),function()u.mode='room';d.screen='plant_pick'end)
if dz then d.btn(244,b+80,228,54,i(false,'Equipment'),function()u.mode='gear';d.screen='plant_pick'end)end
end
if f.b then
local dx=f.b.st or f.b.cw and f.b.cw.n<1
d.text(16,b+146,dx and i(false,'The building has stopped.')or i(false,'Being built. Weeks left: ')..f.b.w..(f.b.ct and f.b.ct.r>0 and i(false,', still to pay ')..d.dollars(f.b.ct.r)or'')..'.',448,18)
if dx then d.btn(268,b+138,204,42,i(false,'Find people'),function()be.tender(u.job(f,f.b.fl))end)end
else d.text(16,b+146,i(false,'Places for workers ')..r.slots..i(false,', price bonus $')..r.val..'.',448,18)end
local eg=(f.hasManager and({2,3,12})[f.mgrTier]or 1)+r.order
d.wrap(r.teams>eg and i(false,'Too much for one: a third of the income is lost. Get a manager or an office.')or bE and i(false,'Different departments sell more than equal ones.')or i(false,'Different goods raise the price; the town buys less of the same.'),b+172,444,20,2)
d.btn(8,b+218,228,52,i(false,'To a trade fair'),function()if d.Trip then d.Trip.owner(f)end end)if bE then d.btn(244,b+218,228,52,i(false,'Cash and staff'),function()d.open('business',1)end)else d.btn(244,b+218,228,52,i(false,'Land around'),function()P.showFirm(f)end)end
d.bottom(function()d.open('business',1)end)end
local function ej()local f=dr()if not f then d.screen='business';return end
local ai=u.rooms(f)[u.f]local ab=ai and ai[u.c]if not ab then d.screen='plant';return end
local ar,c=a2(ab)local c1=d.go('plant')if u.mode=='gear'and u.works(ar)then
d.header(i(false,'Equipment'),u.name(f,ar))local b=78
for s,m in ipairs(u.gears(f))do
local ec=d.year<m[7]d.card(8,b,464,116)d.bold(18,b+8,u.gearName(f,s),440,20)local af=Y((m[2]-1)*100)local k={}if af~=0 then k[#k+1]=i(false,'output ')..(af>0 and'+'or'')..af..'%'end
if m[1]<1 then k[#k+1]=i(false,'half the people')end
if m[3]>0 then k[#k+1]=i(false,'price +$')..m[3]end
if m[4]>1 then k[#k+1]=i(false,'buyers +')..Y((m[4]-1)*100)..'%'end
if m[5]>1 and#k<3 then k[#k+1]=i(false,'faster wear')end
d.wrap(#k>0 and d.upper(table.concat(k,', '))..'.'or i(false,'Cheap and simple. Nothing to break.'),b+34,440,18,2)if s==c then d.text(18,b+84,i(false,'Installed now'),440,18)elseif ec then d.text(18,b+84,i(false,'Available from ')..m[7]..i(false,''),440,18)
else d.btn(264,b+70,200,42,i(false,'Buy · ')..d.dollars(u.gearCost(f,s)),function()if u.setGear(f,u.f,u.c,s)then d.screen='plant'end end)end
b=b+124
end
d.wrap(i(false,'Old equipment goes for scrap. The firm pays first, then your wallet.'),b+4,444,21,2)
d.bottom(c1);return
end
d.header(i(false,'What will it be?'),i(false,'cash and wallet: ')..d.dollars(bj(f)))local az={}if ag.retail(f)then for D,A in ipairs(b3)do az[#az+1]={A[1],A[8]and d.year<A[8]and i(false,'from ')..A[8]..i(false,'')or(U.Cities()[f.cid].class or 1)<A[7]and i(false,'town too small')or A[5]>0 and i(false,'dearer by $')..A[5]or i(false,'bought daily')}end
else for D,e in ipairs({'a','b','c'})do az[#az+1]={e,i(false,'workshop')}end end
for D,e in ipairs(ag.retail(f)and dP or dL)do az[#az+1]={e,ad(ae[e][3])}end
for Q,A in ipairs(az)do
local a,b=8+(Q-1)%2*234,76+B((Q-1)/2)*67
d.card(a,b,230,61,function()if A[1]==ar or u.setRoom(f,u.f,u.c,A[1])then d.screen='plant'end end)
d.bold(a+10,b+7,u.name(f,A[1]),212,18)d.text(a+10,b+34,(A[1]==ar and i(false,'now')or d.dollars(u.roomCost(f,A[1])))..' · '..A[2],212,16)end
d.bottom(c1)end
O.reg('plant',{reset=function()aY=nil;u.h=nil end,week_end=ew,extra=function()
local af={}for D,f in ipairs(ag.firms)do if f.r then af[f.id]={r=f.r,b=f.b,x=f.ext,d=f.deal}end end
return{f=af}end,setExtra=function(a)for D,f in ipairs(ag.firms)do local h=a.f and a.f[f.id];if h then f.r,f.b,f.ext,f.deal=h.r,h.b,h.x,h.d;u.sync(f)end end
end,
screens={plant=en,plant_pick=ej},})
end
