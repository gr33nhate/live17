local L=L17
do
local c=L.V
local x=c.Iso
local A,N,I,_,aV=L.math.fl,L.math.min,L.math.max,L.math.round,L.math.clamp
local at=c.roll
local U=c.World
local Y,bm,ba,aP,ar,F,Q,b5,W=x.walls,x.flat,x.gable,x.hip,x.round,x.tree,x.line,x.cover,x.P
local aF=6
local aB,aN,bX,bs,bD,bY=40,30,240,130,526,165
local aj={tall={},cache=nil}c.TownArt=aj
local function aH(G,u,i,B,j,q,db,cd)ba(G,u,G+i,u+B,j,q,db);Y(G,u,G+i,u+B,0,j,{nl=cd or 2,wh=4})end
local function ad(C,ao,J,ae,j,dr,cd,i)bm(C,ao,J,ae,j);Y(C,ao,J,ae,0,j,{nl=cd,fl=dr,w=i or 2})end
local function dg(C,ae,J,c6,cq,p)local k={}for f=0,p-1 do
local G=C+(J-C)*(f+0.5)/p
local a,b=W(G,ae,0)for o=0,2 do local l,m=b-c6,b-cq;if o%2==1 then l,m=m,l end;k[#k+1]=a-1+o;k[#k+1]=l;k[#k+1]=a-1+o;k[#k+1]=m end
if f<p-1 then local c4,c5=W(C+(J-C)*(f+1.5)/p,ae,0);k[#k+1]=a+1;k[#k+1]=b-cq;k[#k+1]=c4-1;k[#k+1]=c5-cq;k[#k+1]=c4-1;k[#k+1]=c5-c6 end
end
x.path(k)end
local function cl(C,ao,J,ae,j,q,p)ba(C,ao,J,ae,j,q,'v',3)dg(C+0.02,ae,J-0.02,1,j-1,p)Y(C,ao,J,ae,0,j,{})Q({C-0.04,ae+0.05,0,J+0.04,ae+0.05,0,J+0.04,ao,0})end
local function bK(C,ao,J,ae)local k={}
local function cX(l,m,n,B,p)for f=0,p do local o=f/p;local G,u=l+(n-l)*o,m+(B-m)*o;for D,au in ipairs({3,5,0,3})do k[#k+1]=G;k[#k+1]=u;k[#k+1]=au end end end
cX(C,ae,J,ae,7);cX(J,ae,J,ao,7)Q(k)end
local function b1(C,ao,J,ae,p)local k={}for f=0,p do local G=C+(J-C)*f/p;local l,m=ao,ae;if f%2==1 then l,m=m,l end;for D,i in ipairs({G,l,0,G,m,0})do k[#k+1]=i end end
Q(k)end
local function cO(u)local k={}for f=0,10 do local G=f/10;for D,i in ipairs({G,u-0.03,0,G,u+0.07,0,G,u+0.04,0,N(1,G+0.1),u+0.04,0,N(1,G+0.1),u,0,G,u,0,G,u-0.03,0})do k[#k+1]=i end end
Q(k)end
local function bk(C,J,u,j,dN)bm(C,u-0.05,J,u+0.05,j,0);Y(C,u-0.05,J,u+0.05,1,j,{nl=dN,wh=3,dark=2})end
local function cv(C,J,u,au)local k={}for f=0,6 do local G=C+(J-C)*f/6;for D,i in ipairs(f%2==0 and{G,u,au,G,u+0.1,au-4}or{G,u+0.1,au-4,G,u,au})do k[#k+1]=i end end
for D,i in ipairs({J,u+0.1,au-4,C,u+0.1,au-4,C,u,au,J,u,au})do k[#k+1]=i end
Q(k);b5({C,u,au,J,u,au,J,u+0.1,au-4,C,u+0.1,au-4})
end
local function b6(G,u,j)local a,b=W(G,u,0)local k={}for o=0,3 do local l,m=b+o*0.6,b+o*0.6-j;if o%2==1 then l,m=m,l end;k[#k+1]=a+o;k[#k+1]=l;k[#k+1]=a+o;k[#k+1]=m end
x.path(k)end
local function cz()local l,m={W(0.1,0.9,4)},{W(0.9,0.9,20)}for o=0,1 do x.path({l[1],l[2]-o,m[1],m[2]-o});local n,B={W(0.1,0.9,22)},{W(0.9,0.9,2)};x.path({n[1],n[2]-o,B[1],B[2]-o})end
end
local M={}M[1]=function(s)F(0.86,0.86,13);F(0.62,0.92,12)x.flag(0.5,0.4,24,14);aP(0.14,0.2,0.86,0.58,17,8);b6(0.5,0.58,7);Y(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
M[2]=function()x.flag(0.42,0.42,40,10);ar(0.42,0.42,9,9,20,29,'dome')
cl(0.3,0.5,0.56,0.8,15,7,4)ad(0.1,0.16,0.88,0.6,18,2,8);F(0.85,0.85,13);F(0.1,0.9,12);return 46
end
M[3]=function()x.redcross(0.42,0.34,46,13)ad(0.52,0.54,0.88,0.84,13,1,3);ad(0.14,0.16,0.74,0.54,36,4,6);x.car(0.3,0.8,true);F(0.12,0.78,11);return 56
end
M[22]=function()x.redcross(0.4,0.4,30,11);ad(0.16,0.2,0.7,0.62,21,2,5);F(0.84,0.7,15);F(0.8,0.88,12);F(0.4,0.86,10);return 40 end
M[23]=function()aH(0.12,0.18,0.6,0.36,15,10,'u',5);F(0.84,0.36,15);F(0.86,0.66,14);Q({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});bK(0.08,0.1,0.94,0.92);return 34 end
M[4]=function()x.car(0.5,0.88,true);x.flag(0.36,0.36,24,13)bm(0.16,0.18,0.76,0.66,22);b6(0.46,0.66,8)Y(0.16,0.18,0.76,0.66,18,22,{dark=1});Y(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
M[5]=function()bm(0.14,0.56,0.86,0.8,11,0);bk(0.2,0.5,0.7,7,5);bk(0.55,0.85,0.7,7,5)
Q({0.16,0.8,0,0.16,0.8,11});Q({0.5,0.8,0,0.5,0.8,11});Q({0.84,0.8,0,0.84,0.8,11})ad(0.14,0.16,0.6,0.4,14,1,5,3);F(0.8,0.28,14);return 24
end
M[6]=function()bk(0.02,0.3,0.84,9,4);bk(0.34,0.62,0.84,9,4);bk(0.66,0.9,0.84,10,2);cO(0.84)
local a,b=W(0.5,0.56,33)aP(0.4,0.36,0.6,0.56,40,12);x.path({a-6,b-6,a-2,b-5,a-2,b,a-6,b-1,a-6,b-6,a-4,b-3,a-3,b-4});Y(0.4,0.36,0.6,0.56,14,40,{})aP(0.08,0.28,0.92,0.58,14,8);Y(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
M[7]=function()bk(0.3,0.62,0.8,8,0);bk(0.64,0.86,0.8,12,1);cO(0.8);aH(0.12,0.14,0.34,0.46,13,8,'v',1);aH(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
M[8]=function()for f=2,0,-1 do ad(0.12+f*0.26,0.7,0.34+f*0.26,0.84,8+(f%2)*8,1+f%2,0)end
Q({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});Q({0.55,0.6,34,0.55,0.6,18})
aH(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
M[9]=function(s)for f=0,5 do local l=f*1.05+0.5;if math.sin(l)+math.cos(l)>0 then F(0.5+0.38*math.cos(l),0.5+0.38*math.sin(l),8)end end
if s%2==0 then
local a,b=W(0.5,0.5,34);x.path({a,b-13,a-2,b-11,a-2,b-8,a+2,b-8,a+2,b-11,a,b-13,a,b-8,a-4,b-5,a+6,b-9,a-4,b-5,a-2,b,a+2,b,a+3,b-7});ar(0.5,0.5,3,3,8,34)
else ar(0.5,0.5,4,1,8,44)end
ad(0.4,0.4,0.6,0.6,8,1,0);x.disc(0.5,0.5,17);x.disc(0.5,0.5,24)for f=0,5 do local l=f*1.05+0.5;if math.sin(l)+math.cos(l)<=0 then F(0.5+0.38*math.cos(l),0.5+0.38*math.sin(l),8)end end
return 46
end
M[10]=function()
local a,b=W(0.44,0.68,13);x.path({a-7,b-4,a+5,b+3,a+5,b-5,a-7,b-12,a-7,b-4,a-7,b-12,a-1,b-3,a+5,b-5})aP(0.16,0.22,0.74,0.66,20,9);Y(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});F(0.86,0.56,14);F(0.6,0.88,11);return 36
end
M[20]=function(s,cp)local j=cp>=1950 and 52 or 34;ad(0.24,0.22,0.68,0.64,j,A(j/7),5);ad(0.16,0.2,0.86,0.8,8,1,7);return j+6 end
M[11]=function()aP(0.66,0.24,0.84,0.42,42,9);Y(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})bm(0.12,0.26,0.64,0.68,17);for f=0,2 do local C,J=0.16+f*0.16,0.27+f*0.16;Q({C,0.68,0,C,0.68,11,J,0.68,11,J,0.68,0,C,0.68,4,J,0.68,4,J,0.68,8,C,0.68,8})end
Y(0.12,0.26,0.64,0.68,0,17,{});x.car(0.46,0.88,true);return 54
end
M[12]=function()cl(0.2,0.14,0.8,0.7,19,12,6);F(0.12,0.88,11);F(0.9,0.82,12);return 38 end
M[13]=function(s,D,D,aS)if not aS then x.smoke(0.2,0.2,60,8);x.smoke(0.4,0.2,50,7)end
ar(0.86,0.72,6,6,0,12,'dome')for f=3,0,-1 do
local C,J=0.08+f*0.17,0.25+f*0.17
Q({C,0.84,14,C,0.84,23,J,0.84,14,J,0.38,14,C,0.38,23,C,0.84,23})local l,m={W(C,0.84,23)},{W(C,0.38,23)};local n,B={W(J,0.38,14)},{W(J,0.84,14)}x.hatch(l[1],l[2],m[1],m[2],n[1],n[2],B[1],B[2],4);b5({C,0.84,14,C,0.84,23,C,0.38,23,J,0.38,14,J,0.84,14})
end
Y(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});ar(0.2,0.2,4,3,0,60);ar(0.4,0.2,4,3,0,50);bK(0.04,0.04,0.96,0.95);return 62
end
M[14]=function()local a,b=W(0.56,0.7,0)x.path({a-20,b-12,a-22,b-20,a-18,b-19,a-13,b-12,a+12,b+3,a+16,b+7,a+10,b+7,a-18,b-9,a-20,b-12})
x.path({a-2,b-5,a+12,b-15,a+17,b-14,a+6,b-1});x.path({a-5,b-2,a-16,b+8,a-11,b+9,a+4,b+3,a-6,b-2,a-15,b+8})x.mark({a-22,b-20,a-18,b-19,a-13,b-12,a+16,b+7,a+10,b+7,a-18,b-9});x.mark({a-2,b-5,a+12,b-15,a+17,b-14,a+6,b-1});x.mark({a-5,b-2,a-16,b+8,a-11,b+9,a+4,b+3})
Q({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for f=0,4 do Q({0.05+f*0.2,0.73,0,0.15+f*0.2,0.73,0})end
aH(0.14,0.1,0.42,0.34,10,10,'v',0);ar(0.78,0.26,3,3,0,22);return 30
end
M[15]=function(D,D,D,aS)if not aS then x.smoke(0.74,0.6,38,9)end
ar(0.74,0.64,14,9,0,36);ar(0.3,0.72,14,9,0,34)ad(0.16,0.14,0.7,0.4,20,2,6);ar(0.84,0.2,3,2,0,54);return 56
end
M[16]=function()ar(0.48,0.48,11,13,26,40,'cone')Q({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});ar(0.48,0.48,3,3,0,26)
aH(0.1,0.16,0.26,0.24,8,6,'u',1);F(0.84,0.82,12);F(0.14,0.82,13);return 68
end
M[17]=function()for D,n in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local a,b=W(n[1],n[2],5);x.path({a-13,b,a+13,b,a,b-8,a,b+8});ar(n[1],n[2],15,15,0,5)end;aH(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
M[18]=function(s)for D,n in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local a,b=W(n[1],n[2],0);local q=n[3]local k={a-q,b,a-q*0.6,b-q*0.5,a-q*0.3,b-q*0.45,a,b-q*0.8,a+q*0.3,b-q*0.55,a+q*0.7,b-q*0.4,a+q,b,a-q,b}x.path(k);for f=0,4 do local l=a-q*0.6+f*q*0.3;x.path({l,b-2-f%3*2,l+4,b-4-f%2*2,l+3,b-1})end
x.mark(k)end
return 18
end
M[19]=function(s)local j=s%3==0 and 24 or 15
cv(0.18,0.68,0.64,11)if j>20 then bm(0.16,0.22,0.7,0.64,j)else aP(0.16,0.22,0.7,0.64,j,8)end
if j>20 then Y(0.16,0.22,0.7,0.64,12,j,{nl=5,wh=5})end
Y(0.16,0.22,0.7,0.64,0,N(j,12),{nl=3,w=5,wh=4});if j<=20 then Y(0.16,0.22,0.7,0.64,12,j,{})end
F(0.86,0.5,12);F(0.5,0.9,10);return j+10
end
M[21]=function()for D,n in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do ba(n[1],n[2],n[1]+0.32,n[2]+0.24,8,6,'u',2);Q({n[1],n[2]+0.24,0,n[1],n[2]+0.24,8});Q({n[1]+0.32,n[2]+0.24,0,n[1]+0.32,n[2]+0.24,8});ad(n[1]+0.03,n[2]+0.05,n[1]+0.29,n[2]+0.2,4,1,0)end
return 22
end
M.hall=function(s)x.flag(0.46,0.5,70,12);aP(0.37,0.42,0.57,0.62,46,24,2)local a,b=W(0.47,0.62,38);x.path({a-3,b-3,a+3,b,a+3,b+5,a-3,b+2,a-3,b-3,a,b+1,a+1,b-2})Y(0.37,0.42,0.57,0.62,10,46,{});aP(0.1,0.2,0.88,0.6,20,9)Y(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});F(0.14,0.86,11);F(0.86,0.84,12);return 82
end
M.flat=function(s)ad(0.18,0.22,0.82,0.54,60,9,7);F(0.3,0.8,12);F(0.7,0.82,13);x.car(0.5,0.94,s%2==0);return 62 end
M.bc=function(s)ad(0.3,0.24,0.66,0.58,76,12,6,3);ad(0.16,0.18,0.86,0.76,9,1,8);Q({0.48,0.4,76,0.48,0.4,92});x.car(0.5,0.94,s%2==0);return 92 end
M.sq=function()for f=0,3 do local l=0.8+f*1.57;F(0.5+0.36*math.cos(l),0.5+0.36*math.sin(l),12)end;x.disc(0.5,0.5,9);x.disc(0.5,0.5,19);return 24 end
M.bank=function()cl(0.22,0.2,0.78,0.72,22,10,5);x.car(0.5,0.92,true);return 40 end
M.club=function(s)local l,m={W(0.2,0.62,22)},{W(0.66,0.62,22)}x.path({l[1],l[2],m[1],m[2],m[1],m[2]-9,l[1],l[2]-9,l[1],l[2],l[1]+3,l[2]-3,l[1]+6,l[2]-4,m[1]-5,m[2]-7,m[1]-3,m[2]-3});x.mark({l[1],l[2],m[1],m[2],m[1],m[2]-9,l[1],l[2]-9})
ad(0.14,0.2,0.74,0.64,18,1,0);b6(0.42,0.64,9);F(0.88,0.7,13);return 34
end
M.church=function(s)F(0.86,0.86,14);F(0.9,0.5,13)if s%2==0 then x.cross(0.3,0.66,56,11);ar(0.3,0.66,8,8,34,46,'dome')else x.cross(0.3,0.66,66,10);aP(0.2,0.56,0.4,0.76,38,28,2)end
Y(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});ba(0.34,0.2,0.7,0.72,17,14,'v',3);Y(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
M.park=function(s)for D,n in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do F(n[1],n[2],n[3])end
local a,b=W(0.52,0.56,0);x.path({a-6,b-2,a-1,b-2,a+4,b,a+9,b});x.path({a-10,b+2,a-4,b+3})x.disc(0.52,0.56,15,true);x.disc(0.52,0.56,18)for D,n in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do F(n[1],n[2],n[3])end
return 26
end
local function cA(s,n,aG,cp)if aG>=3 and cp>=1958 and s%5==0 then ad(0.2,0.24,0.8,0.56,54,8,7);F(0.84,0.8,12);F(0.5,0.86,13);return 56
elseif aG>=3 and s%5<=1 or aG==2 and s%6==0 then
ad(0.14,0.2,0.84,0.5,32,4,8);F(0.3,0.76,13);F(0.62,0.8,14);x.car(0.5,0.95,true);return 36
elseif aG>=2 and s%5==2 then
for f=2,0,-1 do aH(0.12+f*0.25,0.22,0.23,0.4,16,10,'v',2)end
F(0.36,0.84,10);F(0.74,0.86,11);return 30
elseif s%5==3 then
F(0.84,0.72,15);aH(0.16,0.2,0.5,0.42,13,11,s%2==0 and'u'or'v',3);b1(0.14,0.72,0.56,0.9,7);return 30
elseif s%5==4 then
aH(0.52,0.5,0.34,0.32,9,9,'u',2);aH(0.14,0.16,0.34,0.34,10,9,'v',1);F(0.8,0.26,14);F(0.24,0.78,12);return 28
end
F(0.18,0.8,13);aH(0.28,0.24,0.5,0.4,12,11,'u',3);bK(0.1,0.12,0.92,0.92);return 28
end
local function c3(s,dG)
local aX={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for f,n in ipairs(aX)do if not(dG and(f+s)%2==0 or x.lod>0 and f%3==2)then F(n[1],n[2],15+(s*7+f*5)%7,(s+f*3)%5<3)end end
return 26
end
local function cC(s)local j=s%3
if j==0 then b1(0.1,0.1,0.9,0.9,9)elseif j==1 then local k={};for f=0,9 do local u=0.1+f*0.09;local l,m=0.1,0.9;if f%2==1 then l,m=m,l end;for D,i in ipairs({l,u,0,m,u,0})do k[#k+1]=i end end;Q(k)else for f=0,2 do for o=0,2 do if(f+o)%2==0 then ar(0.22+f*0.28,0.22+o*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function ch(s)local function bV(C,ao,J,ae,p,dh)local k,as={C,ao,0},{}for f=0,p do local o=f/p;local au=f%2==0 and 15-(s+f)%3*3 or 5+(s+f)%4*2;for D,i in ipairs({C+(J-C)*o,ao+(ae-ao)*o,au})do k[#k+1]=i end end
for D,i in ipairs({J,ae,0,C,ao,0})do k[#k+1]=i end
Q(k)if dh then local l,m,n,B={W(C,ao,0)},{W(J,ae,0)},{W(J,ae,8)},{W(C,ao,8)};x.hatch(l[1],l[2],m[1],m[2],n[1],n[2],B[1],B[2],3)end
b5(k)end
for f=0,3 do local a,b=W(0.2+f*0.2,0.84+(f%2)*0.06,0);x.path({a-4,b,a-1,b-4,a+3,b-3,a+5,b,a-4,b})end
bV(0.2,0.66,0.72,0.66,4);bV(0.72,0.66,0.72,0.2,3,true)Q({0.3,0.3,0,0.6,0.5,16});bV(0.2,0.2,0.2,0.62,3);bV(0.2,0.2,0.72,0.2,4)return 24
end
local function cn(s)for f=0,3 do local a,b=W(0.25+(f*37+s*13)%50/100,0.25+(f*23+s*29)%55/100,0);x.path({a-4,b-4,a-1,b,a-1,b-6,a,b,a+3,b-5})end;return 6 end
local function dK(s)for f=0,2 do local a,b=W(0.3+f*0.2,0.7-f*0.22+(s+f)%3*0.1,0);x.path({a-12,b,a-7,b-2,a-2,b,a+3,b-2,a+8,b})end;return 2 end
local function dO()Q({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});Q({0.3,0.3,55,0.3,0.3,34})
Y(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for f=0,4 do Q({0.2+f*0.12,0.66,16,0.2+f*0.12,0.66,30})end
Q({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});Q({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local a,b=W(0.46,0.86,0);x.path({a-9,b,a-3,b-5,a+3,b-5,a+9,b,a-9,b});return 60
end
local function dz(j)local cV=j and c.Home and c.Home.shape and c.Home.shape(j)or{2}local t,i=#cV,0
for D,p in ipairs(cV)do i=I(i,p)end
local B=0.16+i*0.11
local b8=4+t*9
local C=0.5-B/2
if j and c.Market and not c.Market.hasYard(j)then ad(0.18,0.2,0.8,0.56,36,4,7);F(0.4,0.8,12)
return 40 end
F(0.88,0.78,14);aP(C,0.24,C+B,0.62,b8,10);Y(C,0.24,C+B,0.62,0,b8,{nl=N(8,i+1),fl=t,wh=5});b1(0.16,0.74,0.6,0.9,7)return b8+14
end
aj.KIND=M
local function dp(g,k,z,e)local s=at(g*43+z,841,1000)local aG=k.class or 1
if e.t=='obj'then local t=M[e.k];local j=20;if not e.open then cz()end;if t then j=t(s,c.year,aG,not e.open)end;return j end
if e.t=='own'then
local o=e.o
if o.w and o.k=='raze'then Q({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});Q({0.4,0.26,47,0.4,0.26,26});return I(52,ch(s))end
if o.w then return dO()end
if o.k=='m'then local f=tonumber(o.s)or o.s;if f=='homes'or f=='social'then ad(0.12,0.5,0.86,0.74,26,3,8);ad(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(M[f]or M[20])(s,c.year,aG)end
if o.k=='firm'then
for D,t in ipairs(c.Biz.firms)do if t.id==o.f then local f=not c.Biz.retail(t)and 13 or t.fmt==1 and 21 or 19;return M[f](s,c.year,aG,t.cond<=0 or t.conserved)end end
return cn(s)elseif o.k=='shop'then x.smoke(0.8,0.3,40,7);ar(0.8,0.3,3,2,0,40);ba(0.1,0.16,0.4,0.84,13,9,'v');Y(0.1,0.16,0.4,0.84,0,13,{nl=2});ba(0.42,0.4,0.72,0.84,13,9,'v');Y(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif o.k=='store'then ba(0.1,0.16,0.88,0.7,15,10,'u',4);Q({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});Y(0.1,0.16,0.88,0.7,0,15,{});x.car(0.5,0.88,true);return 30
elseif o.k=='block'then local p=#o.g;ad(0.14,0.2,0.84,0.6,p*10+4,p,7,3);if math.abs(o.g[1][1])>=2 and math.abs(o.g[1][1])<=4 then cv(0.2,0.78,0.6,9)end;x.car(0.5,0.92,true);return p*10+8
elseif o.k=='rent'then ad(0.14,0.2,0.84,0.6,38,4,8,3);F(0.4,0.86,12);return 42
elseif o.k=='home'then
return dz(c.Works.homeAt(g,z))end
local a,b=W(0.5,0.78,0);x.path({a,b,a,b-12,a-9,b-12,a-9,b-20,a+9,b-20,a+9,b-12,a,b-12});x.mark({a-9,b-20,a+9,b-20,a+9,b-12,a-9,b-12})bK(0.08,0.08,0.93,0.93)if o.b=='house'then return cA(s,4,aG,c.year)elseif o.b=='wood'then return c3(s)elseif o.b=='ruin'then return ch(s)elseif o.b=='field'then return cC(s)
elseif o.b=='bld'and M[o.bk]then cz();return M[o.bk](s,c.year,aG,true)or 20 end
return 20
end
if M[e.t]then return M[e.t](s,c.year,aG)end
if e.t=='wood'then return c3(s)elseif e.t=='field'then return cC(s)elseif e.t=='ruin'then return ch(s)elseif e.t=='house'then return cA(s,e.c or 5,aG,c.year)end
return cn(s)end
local function dA(g,k,B,z,T)local s=at(g*53+B*400+(z+9)*20+T+9,843,1000)if B==3 and T-z>=6 or B~=3 and(k.class or 1)<=2 and k.river and T-z>=8 then return dK(s)end
if s%3==0 then cn(s)end
end
local c8={[3]=1,[6]=1,hall=1}local function b2(g,k,B,by)
x.begin(0,bs,479,bD,aB,aN,bX,bY)local bj={}for bi=18,-8,-1 do
for z=I(-5,bi-11),N(11,bi+5)do
local T=bi-z
local a,b=bX+(z-T)*aB,bY+(z+T+1)*aN
if a>-aB and a<480+aB and b>bs-aN and b<bD+aN+30 then
x.at(z,T)if z>=0 and z<aF and T>=0 and T<aF then
local p=(B-1)*aF*aF+T*aF+z+1
bj[T*aF+z+1]=dp(g,k,p,by[p])or 10
Q({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(x.lod>1 and(z+T)%2==0)then dA(g,k,B,z,T)end
end
end
end
x.at(0,0)if not k.ghost then
for f=0,3 do x.car(0.6+(g*7+f*31)%50/10,({3,1,5,2})[f+1],true)end
for D,l in ipairs({2.96,3.04})do Q({l,6,0,l,11,0});Q({l,0,0,l,-6,0});Q({6,l,0,11,l,0});Q({0,l,0,-6,l,0})end
end
return x.tidy(),bj
end
function aj.draw(g,B,by)local n=aj.cache
if not n or n.plan~=by or n.d~=B or n.cid~=g then
local k=U.Cities()[g]
local av,bj
for dw=0,3 do x.lod=dw;av,bj=b2(g,k,B,by);if#av<=800 then break end end
x.lod=0
n={plan=by,d=B,cid=g,out=av,tall=bj}aj.cache=n
end
x.show(n.out)return n
end
function aj.spot(p)local z,T=(p-1)%aF,A((p-1)/aF);return bX+(z-T)*aB,bY+(z+T+1)*aN end
function aj.touch(a,b)local bj=aj.cache and aj.cache.tall or{}for bi=2*aF-2,0,-1 do
for z=I(0,bi-aF+1),N(aF-1,bi)do
local p=(bi-z)*aF+z+1
local ax,bG=aj.spot(p)local bJ=math.abs(a-ax)if bJ<=aB and b<=bG+aN*(1-bJ/aB)and b>=bG-I((bj[p]or 0)*(bJ<aB*0.62 and 1 or 0),aN*(1-bJ/aB))then return p end
end
end
end
function aj.pick(p)local a,b=aj.spot(p)local j=aj.cache and aj.cache.tall[p]or 20
c.g:polyline({a-aB+3,b,a,b-aN+3,a+aB-3,b})for o=0,3 do c.g:polyline({a-aB+1+o,b,a,b+aN-1-o,a+aB-1-o,b})end
local bq=I(bs+24,b-j-4)local r,ac={},false
for f=0,16 do
local i=f<=7 and f or A((7.5*7.5-(f-9)*(f-9))^0.5+0.5)if f>7 then i=I(0,i)end
local l,m=a-i,a+i
if ac then l,m=m,l end;ac=not ac
r[#r+1]=l;r[#r+1]=bq-f;r[#r+1]=m;r[#r+1]=bq-f
end
c.cut(a-9,bq-18,19,13);c.g:polyline(r);c.cut(a-2,bq-12,5,5)end
function aj.label(p,s,aD)
local a,b=aj.spot(p)local i=15+A(utf8.len(s)*9.6)local bP,bn=aV(a-A(i/2),2,478-i),b+aN-15
if bn+20>bD then bn=bD-20 end
c.cut(bP,bn,i,19);c.box(bP,bn,i,19)if aD then c.ink(bP,bn,4,19)end
c.text(bP+(aD and 5 or 2),bn,s,i-(aD and 6 or 4),16,true)end
function aj.named(e,dq)return c8[e.t=='obj'and e.k or e.t]and dq end
L.reg('townart',{reset=function()aj.cache=nil end})
end
do
local c=L.V
local A,N,I,_,aV=L.math.fl,L.math.min,L.math.max,L.math.round,L.math.clamp
local h,at=c.L,c.roll
local U,aq,Z,H=c.World,c.Civic,c.Items,c.Town
local function ab(u)return h(u[1],u[2])end
local function aY()return c.elapsed or 0 end
local function aL(p)return-A(-p)end
local function bH(p)return c.Scene.dice(p)end
local v={gone={},job=nil,dir=nil}c.Works=v
local function cK(g)return c.Politics.mayorCid==g end
local function aD(g)local q=H.own[g];if not q then q={};H.own[g]=q end;return q end
function v.wage(g)return aV(_((aq.meanWeeklyWage(U.Cities()[g])or 30)*0.75),14,50)end
local bZ={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}v.MAN=bZ
function v.razeMan(e)local f=e.t=='obj'and e.k or e.t=='own'and(e.o.k=='m'and(tonumber(e.o.s)or e.o.s)or e.o.k=='lot'and(e.o.bk or e.o.b)or e.o.k)or e.t
if f=='house'then return 8+A((e.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[f]or I(4,aL((bZ[f]or 16)/2))
end
function v.buildMat(g,am)return _(am*v.wage(g)*0.4)end
function v.razeMat(g,am)return _(am*v.wage(g)*0.1)end
function v.usual(g,y)return _(y.mw*v.wage(g)*1.25+y.mat)end
function v.plan(g,z,l,S,bf)local e=H.plan(g)[z]
local bW=v.wage(g)local y={cid=g,i=z,a=l,key=S,pay=bf,mw=0,mat=0}if l=='raze'or l=='move'then
local am=v.razeMan(e)if l=='raze'then y.mw,y.mat=am,v.razeMat(g,am)else y.mat=_(am*bW*1.35);y.rmw=am end
if e.t=='house'and bf=='city'then y.mat=y.mat+v.comp(g,z)end
end
if l=='build'or l=='move'then
local am
if bf=='city'then am=bZ[tonumber(S)or S]or 20;y.mat=y.mat+v.buildMat(g,am)if l=='build'then local q=v.razeMan(e);am=am+q;if e.t=='house'then y.mat=y.mat+v.comp(g,z)end end
else
local n=H.buildCost(g,S,H.firmNear(g,z))
am=I(4,_(n*0.52/bW));y.mat=_(n*0.35)end
y.mw=y.mw+am
end
if l=='go'then y.mw=I(1,aL(e.o.mw or 1));y.mat=0 end
return y
end
function v.comp(g,z)return _((H.landPrice(g,z)or 60)*0.6)end
local c7={{{'–êo* ˚–†yO¸'},{'–ë ˝'},{'–êo* ˚–ê]u¸'},{'–ë+Ô[KÍ ¿'},{'˛]B XiL —â¡RÍ'}},
{{'˝HI –õPÔ'},{'–¢@+—âN] ˚–£Ee¸'},{'˜Eo* ÒÕ'},{'˝ ˚˝¸'},{'–ú ˆ'}},{{'–¢rN ˚–úTJ¸'},{'˝ ˚˝¸'},{'˛ ˆ ˛'},{'˙—âN] ˚¿Er¸'},{'–òePTVıE ˙X@'}},
}function v.offers(y)local av,bW,m={},v.wage(y.cid),A(aY()/14)local s=y.cid*1000+y.i
for f=1,3 do
local function q(o,p)return at(s+f*7,m*5+861+o,p)end
local p=f==1 and 1+q(1,3)or f==2 and 4+q(1,3)or 9+q(1,5)p=N(p,I(f+1,aL(y.mw/(f==3 and 1.2 or 2))))
local c1=I(1,aL(y.mw/p))local dx=f==1 and 7+q(2,8)or f==2 and 20+q(2,10)or 38+q(2,17)local bp=_(p*c1*bW*(f==1 and 0.9 or f==3 and 1.15 or 1)*(1+dx/100)+y.mat)av[f]={name=c7[f][q(3,5)],n=p,weeks=c1,price=bp,first=aL(bp*0.4),k=f,
late=f==1 and 48+q(4,17)or f==2 and 22+q(4,13)or 5+q(4,8),scam=f==1 and 1+q(5,2)or f==2 and 1 or 0,early=f==1 and 0 or f==2 and 8+q(6,7)or 32+q(6,16)}end
return av
end
local function bz(e,g)if e.py=='c'then local D,dI=c.Politics.ensureCityGov(g);return dI end
local t=v.firm(e.f)
return c.person.cash+(t and I(0,t.cash)or 0)end
local function bf(e,g,p)if e.py=='c'then c.Politics.treasury[g]=c.Politics.treasury[g]-p
else local t=v.firm(e.f);if t then c.Biz.payFrom(t,p)else c.person.cash=c.person.cash-p end end
end
function v.firm(ay)for p,t in ipairs(c.Biz and c.Biz.firms or{})do if t.id==ay then return t,p end end end
function v.away(t)local p=0
for D,e in pairs(H.own[t.cid]or{})do if e.w and e.cw and e.cw.f==t.id then p=p+e.cw.n end end
if t.b and t.b.cw then p=p+t.b.cw.n end
return N(p,t.workers or 0)end
function v.hands(g)local cx,aC
for D,t in ipairs(c.Biz and c.Biz.firms or{})do
if t.cid==g and not t.illegal and t.cond>0 then local p=(t.workers or 0)-v.away(t);if p>(aC or 0)then cx,aC=t,p end end
end
return cx,aC or 0
end
local ct=0.75
function v.crewWeeks(am,p)return I(1,aL(am/(p*ct)))end
function v.crew(g,z,B)local e=aD(g)[z]
if not e or not e.cw then return false end
local t=v.firm(e.cw.f)if not t or B>0 and(t.workers or 0)-v.away(t)<1 then return false,h('˜]√∆”√ﬁDO.')end
if e.cw.n+B<0 then return false end
return L.tx(function()e.cw.n=e.cw.n+B;if e.cw.n>0 then e.w=v.crewWeeks(e.mw,e.cw.n)end;return true end)
end
function v.gains(g,f)local p=0
for D,e in pairs(H.own[g]or{})do if e.k=='m'and not e.w and e.s==tostring(f)then p=p+1 end end
local d=U.Cities()[g].services[f]return p,p*(d and not d.built and I(1,_(d.count/5))or 1)end
function v.loss(g,f)local k=U.Cities()[g]
local d=k.services and k.services[f]local aI,aW,ce=0,v.gains(g,f)for S,u in pairs(v.gone[g]or{})do if u and tonumber(S:match('^(%d+):'))==f then aI=aI+1 end end
local aO=d and not d.built and(aI>0 and H.plan(g).shown[f]or N(5,d.count))or 0
return aI>0 and aV((aI-aW)/I(1,aO),0,1)or 0,aI,aW,aO,ce
end
function v.lacks(g,f)return v.loss(g,f)>=1 end
local cr={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function v.anger(g,z,df)local e=H.plan(g)[z]local k=U.Cities()[g]local f=e.t=='obj'and e.k or e.t=='own'and e.o.k=='m'and(tonumber(e.o.s)or e.o.s)or e.t
if e.t=='house'then return 3+A((e.c or 5)*0.7)end
if f=='park'or f=='sq'then return 5+(k.class or 1)elseif f=='church'then return 14 elseif f=='homes'or f=='flat'or f=='social'then return 9 end
local l=cr[f]if not l then return e.t=='obj'and aq.private(f)and 10 or 0 end
if e.t=='obj'and not e.open then return 1 end
local D,aI,aW,aO=v.loss(g,f)local bN=aO-aI+aW-1
if e.t=='own'and aO==0 then bN=aW-1 end
local p=bN>=I(1,aO)and 1 or bN>=1 and I(2,_(l[1]/(bN+1)))or l[1]
return df and I(1,_(p*0.6))or p
end
function v.mood(g)local p=0
for f,l in pairs(cr)do local s=v.loss(g,f);if s>0 then p=p-l[2]*s end end
return p
end
function v.social(g,z)local B=U.Cities()[g].d
local cN=I(1,B.pop)return 2+_(B.poor/cN*22),_((B.rich+B.middle*0.25)/cN*(z<=36 and 26 or 12))
end
function v.can(g,z,l)local e=H.plan(g)[z]if not cK(g)then return false end
if e.t=='obj'then
if aq.private(e.k)then if c.Power.dirty()and l~='close'and l~='move'then return true end;return false,h('–≠H…NTKXGÒE SB⁄NDViO.')end
if e.k>=5 and e.k<=8 or e.k==14 then return false,h('˜&¯L —çEEÈ=zBI⁄WDVSE.')end
return true
end
if l=='raze'and e.t=='house'then
local D,D,b0=c.Politics.ensureCityGov(g)
if(e.c or 5)>2 and b0<50 then return false,h('˜O«KNBTŒÁrYVÎ*¡,QMR’rUDV50%.')end
return true
end
if e.t=='own'then return e.o.k=='m'and not e.o.w end
return l=='raze'and(e.t=='park'or e.t=='church'or e.t=='ruin'or e.t=='wood'or e.t=='field')
end
local function bv(e)return e.t=='obj'and e.k..':'..e.u or(e.t=='park'or e.t=='church')and e.t..':1'or nil end
local function bB(g,S,u)v.gone[g]=v.gone[g]or{};v.gone[g][S]=u;if not next(v.gone[g])then v.gone[g]=nil end end
function v.drop(g,e)local f=bv(e);if f then bB(g,f,'x')end end
function v.close(g,z)local an,as=v.can(g,z,'close');if not an then return false,as end
local e=H.plan(g)[z]if e.t~='obj'then return false end
local S=bv(e)local aS=(v.gone[g]or{})[S]if not aS and not e.open then return false,h('ˇÕuL &pœH:DV@&OKe.')end
if aS and H.grade(g,e.k,e.u)<=1 then return false,h('ˇ[UVI@JXuG–¢P H*YBT.')end
local p=v.anger(g,z,true)return L.tx(function()if aS then bB(g,S,nil);c.Politics.changeApproval(g,2)else bB(g,S,aY());c.Politics.changeApproval(g,-p)end
aq.refresh();H.touch()c.log(h('–ú—ç'),aq.placeName(e.k)..(aS and h(':BT@‹œH.')or h(':pœH,R’rUV-')..p..'%.'))return true
end)end
function v.start(y,ag)local g,z=y.cid,y.i
local e=H.plan(g)[z]local q
local n=aD(g)[z]local aw=y.pay=='city'local t=not aw and(y.key=='shop'or y.key=='store')and H.firmNear(g,z)or nil
local bl=0
if y.a=='raze'then
if aw then local an,as=v.can(g,z,'raze');if not an then return false,as end;bl=(e.t=='ruin'or e.t=='wood'or e.t=='field')and 0 or v.anger(g,z)end
q={k='raze',to=aw and'clear'or'lot',c=n and n.c or nil,b=n and n.b or nil,bk=n and n.bk or nil}elseif y.a=='build'then
if aw then q={k='m',s=y.key};if e.t=='house'then bl=v.anger(g,z)end else q={k=y.key,f=t and t.id or nil,c=(n and n.c or 0)+v.usual(g,y)}end
elseif y.a=='move'then
local an,as=v.can(g,z,'move');if not an then return false,as end
local T=H.site(g)if not T then return false,h('˜]√T JAÃEÕ«R◊Xu.')end
q={k='m',s=y.key,mv=z,rw=y.rmw}
z=T
else q=n end
if not q then return false end
local bq=aw and'c'or nil
local bt={py=q.py or bq,f=q.f or t and t.id}local b4=ag.crew and y.mat or ag.first
if bz(bt,g)<b4 then return false,(bt.py=='c'and h('ˆ  ')..c.dollars(bz(bt,g))..h(',  ')or h('˘ '))..c.dollars(b4)..'.'end
local b7
if ag.crew then
local aC
b7,aC=v.hands(g)if aw or not b7 or ag.crew>aC then return false,h('˜]√∆”√ﬁDO.')end
end
return L.tx(function()bf(bt,g,b4)q.py=bt.py
q.mw=y.mw;q.st=nil
if ag.crew then q.cw={f=b7.id,n=ag.crew};q.ct=nil;q.w=v.crewWeeks(y.mw,ag.crew)
else
local cS=ag.price-ag.first
q.cw=nil;q.w=ag.weeks
q.ct={n=ab(ag.name),p=ag.n,r=cS,q=aL(cS/ag.weeks),d=ag.late,s=ag.scam,e=ag.early,t=ag.weeks}end
if y.a=='raze'then
local S=bv(e)if S then bB(g,S,'x')end
if not aw and e.t=='own'then
local o=e.o
if o.k=='home'then local j=v.homeAt(g,z);if j then Z.removeProp(g,j)end
elseif o.k=='shop'then local al=v.firm(o.f);if al then c.Plant.rooms(al);al.ext=I(0,(al.ext or 1)-1);c.Plant.shrink(al);q.b=nil end end
end
end
aD(g)[z]=q
if bl>0 then c.Politics.changeApproval(g,-bl)end
if aw and e.t=='obj'and aq.private(e.k)then c.Mayor.susp=N(100,c.Mayor.susp+14)end
H.touch();aq.refresh()local dL=q.k=='raze'and h('')or q.mv and h(': ')..c.lower(H.ownName(q))or H.ownName(q)c.log(aw and h('–ú—ç')or h('˜'),h('‰„Hs')..dL..', '..(q.ct and q.ct.n or h(']·”√ﬁ·'))..h(',Df*s')..q.w..(bl>0 and h('G˙’rUV-')..bl..'%'or'')..'.')
H.sel=z;H.d=A((z-1)/36)+1
return true
end)end
function v.homeAt(g,z)local aC,p={},0
for D,j in ipairs(Z.props(g))do if j.at==z then return j elseif not(j.at and aD(g)[j.at]and aD(g)[j.at].k=='home')then aC[#aC+1]=j end end
for T=1,z do local a=aD(g)[T];if a and a.k=='home'and not a.w then local bc;for D,j in ipairs(Z.props(g))do if j.at==T then bc=true end end;if not bc then p=p+1 end end end
return aC[p]end
function v.tick(g,e,ca)if not e.mw then e.w=e.w-1;return e.w<=0 end
local c2=e.k=='raze'and h('˜')or H.ownName(e)local function bS(s,dE)c.log(h('˜'),c2..': '..s);if dE and ca and not ca.stopReason then ca.stopReason=c2..': '..s end end
if e.cw then
local t=v.firm(e.cw.f)local p=t and N(e.cw.n,t.workers or 0)or 0
e.cw.n=p
if p<=0 then return false end
e.mw=I(0,e.mw-p*ct)if e.mw<=0 then return true end
e.w=v.crewWeeks(e.mw,p)return false
end
local n=e.ct
if not n then return false end
if not n.g then
n.g=1
if bH(1000)<=n.s*10 then
bS(n.n..h('L‡JANB @G–ò—âoKƒ.'),true)e.ct,e.st=nil,1
return false
end
end
local bI=N(n.q,n.r)if bI>0 then
if bz(e,g)<bI then
if not n.w then n.w=1;bS(h('~Œ«‡WI√&BHÀ.'),true)end
return false
end
n.w=nil;bf(e,g,bI);n.r=n.r-bI
end
e.mw=I(0,e.mw-n.p)if e.mw>0 then
if not n.l and e.mw<=n.p and bH(100)<=n.e then
if n.r>0 then bf(e,g,N(n.r,I(0,bz(e,g))))end
bS(n.n..h(':pYﬁJ^Dfı”“BEM.'))
return true
end
e.w=I(1,aL(e.mw/n.p))return false
end
if not n.l and bH(100)<=n.d then
n.l=1
local p=bH(I(1,aL(n.t/2)))e.mw=p*n.p;e.w=p
bS(n.n..h('DVJG–ï—â¡Df*s')..p..'.',true)return false
end
return true
end
function v.cleared(g,z,e)
if e.b=='wood'and e.to=='lot'then c.person.cash=c.person.cash+6 end
aD(g)[z]=e.to=='clear'and{k='clear'}or{k='lot',c=e.c}end
function v.moved(g,e)local z=e.mv
local bR=H.plan(g)[z]local S=bR and bv(bR)if S then bB(g,S,'x')end
local p=I(4,N(8,e.rw or 8))
aD(g)[z]={k='raze',to='clear',py='c',mw=e.rw or 8,w=aL((e.rw or 8)/p),ct={n=h('–¢VËBEoJ'),p=p,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}e.mv,e.rw=nil,nil
end
local function de(k,B)local g=k.id
if k.ghost or not g then return end
local aK,bg,aM=0,0,0
local bM={}for S,u in pairs(v.gone[g]or{})do local f=tonumber(S:match('^(%d+):'));if f then if not aq.private(f)then bM[f]=true end elseif S=='park:1'and u then aM=aM-1 end end
for D,e in pairs(H.own[g]or{})do
if e.k=='m'and not e.w then
local f=tonumber(e.s)
if f and not aq.private(f)then bM[f]=true elseif e.s=='park'then aM=aM+1 end
end
end
for f in pairs(bM)do
local a4,aI,aW,aO,ce=v.loss(g,f)if aW>0 and not k.services[f]then aq.newService(k,f)end
local d=k.services[f]if d then
if d.built then aq.setOpen(k,f,aW)else aq.setOpen(k,f,(aI>=aO and 0 or aL(d.open*(1-aI/aO)))+ce)end
end
local a2=I(0,aW-aI)if f==3 then aK=aK+a2*(aO==0 and 3 or 1)-a4*4 elseif f==22 then aK=aK+a2-a4
elseif f==4 or f==11 then bg=bg+a2-a4*(f==4 and 3 or 2)elseif f==15 then aK=aK-a4;bg=bg-a4*2
elseif f==16 then aM=aM+a2-a4*3;aK=aK-a4
elseif f==17 or f==18 then aM=aM+a2-a4*(f==17 and 4 or 3)end
end
for S,di in pairs(H.fix[g]or{})do
if aY()-di<360 then
local f=tonumber(S:match('^%d+'))if f==3 or f==22 then aK=aK+0.5 elseif f==4 or f==11 then bg=bg+0.5 elseif f>=15 and f<=18 then aM=aM+0.5 end
end
end
if next(bM)then H.touch()end
local function b_(t,p)if p~=0 then B[t]=aV((B[t]or 5)+A(N(3,p)+0.5),0,10)end end
b_('care',aK);b_('safe',bg);b_('clean',aM)end
function v.tender(y)v.job=y;c.err=nil;c.screen='tender'end
local function cZ(y)
if y.a=='sec'then return h('¿+NEM')end
local e=H.plan(y.cid)[y.i]if y.a=='build'then return h('tNEŒs')..(y.pay=='city'and ab(H.MKEY[y.key][2])or({shop=h('¯'),store=h(''),home=h(''),rent=h('’‘∆w')})[y.key]or c.Block.label(y.key))end
if y.a=='move'then return h('¿PeNs')..H.nameOf(y.cid,y.i)end
if y.a=='go'then return h('˛NEŒ^„H')end
if e.t=='own'and e.o.k=='lot'and e.o.b and e.o.b~='wood'then return(e.o.b=='house'and h('˜: ')or h('–†yﬁNŒs'))..c.lower(ab(H.LAND[e.o.b]))end
return(e.t=='own'and e.o.b=='wood'or e.t=='wood')and h('ÓƒŒ E—â')or h('˜: ')..H.nameOf(y.cid,y.i)end
local function dn()local y=v.job
if not y then c.screen='town';return end
local g=y.cid
local aw=y.pay=='city'
local cQ=aD(g)[y.i]local dy=bz({py=aw and'c'or nil,f=y.fid or cQ and cQ.f or(y.key=='shop'or y.key=='store')and(H.firmNear(g,y.i)or{}).id or nil},g)c.header(cZ(y),(aw and h('  ')or h('  '))..c.dollars(dy)..h('q”√ﬁQ„O ')..c.dollars(v.wage(g))..h('/'))
local function bL(ag)if y.a=='sec'then
local an,as=c.Plant.begin(y,ag)if an then v.job=nil;c.screen='plant'else c.err=as or h('˜y«*.')end
return
end
local an,as=v.start(y,ag)if an then v.job=nil;c.screen='town';H.cid=g;H.mode=nil else c.err=as or h('˜y«*.')end
end
local b=74
local bA=(y.a=='raze'or y.a=='build'and H.plan(g)[y.i].t=='house')and aw and v.anger(g,y.i)or 0
local bb=(H.plan(g)[y.i]or{}).t
if bb=='ruin'or bb=='wood'or bb=='field'then bA=0 end
for D,t in ipairs(v.offers(y))do
c.card(8,b,464,130)c.bold(18,b+7,ab(t.name),440,20)c.text(18,b+35,h('ı ')..t.n..h('qDf* ')..t.weeks..h(' ¬∑  ')..c.dollars(t.price),440,19)c.text(18,b+61,h('ipŸFs')..t.late..'%'..(t.early>0 and t.weeks>1 and h('q”“BEMs')..t.early..'%'or''),440,17)
c.text(18,b+85,t.scam>0 and h('i›yF')or h('⁄Q]ÍJ'),270,17)c.text(18,b+106,t.scam>0 and h(' : ')..t.scam..'%'or h(' '),270,17)c.btn(266,b+82,198,42,h('–ê ')..c.dollars(t.first),function()
c.confirm(cZ(y)..'?',ab(t.name)..h(':  ')..c.dollars(t.first)..h('By,R◊*TV')..c.dollars(t.price-t.first)..h('…N· MıDfı.')..(bA>0 and h(' ˙’rUV-')..bA..'%.'or''),function()bL(t)end,h('˘'))
end)b=b+136
end
if not aw then
local t,aC=v.hands(g)c.bold(16,b+4,h('˜]·”√ﬁ·'),448,19)if t then
c.text(16,b+30,t.name..h(':B]√T ')..aC..h(' ¬∑  ')..c.dollars(y.mat),448,17)
local a=8
for D,p in ipairs({1,3,6})do
if p==1 or p<=aC then
c.btn(a,b+54,150,50,p..h(' . ¬∑ ')..v.crewWeeks(y.mw,p)..h(' '),function()bL({crew=p})end)a=a+157
end
end
c.wrap(h('–ñX@L¡ MRT,ÚA ¯^ﬂ÷ ƒ≈B&O»e“G–õıÕQH iTwŒLJAPŸF.'),b+112,444,20,3)
else c.wrap(h('˛ﬂHSDTB]¡KXAﬂHÃEÕLB]√∆VI√ﬁ.'),b+30,444,21,2)end
else
c.wrap((bA>0 and h('ÒE⁄Df]*∆:R’rUV-')..bA..'%. 'or'')
..(y.a=='move'and h('˜=„~QNEÚ],QH VVıÍB⁄B&EGÒED‡S«QPO.')or y.key=='social'and(function()local l,m=v.social(g,y.i);return h('˝  ,   +')..l..h('%,BHo*∆Bf‹U -')..m..'%.'end)()
or h('˘ÛQﬁY iT [F MKDfJG–ïJA M⁄DVOKeWI√&A◊O.')),b+6,444,22,5)end
c.bottom(c.go(y.a=='sec'and'plant'or'town'))
end
local function dm()local g,z=H.cid or U.S(c.hero),H.sel
if not g or not z or not cK(g)then c.screen='town';return end
local e=H.plan(g)[z]local bQ=H.nameOf(g,z)local D,dJ,b0=c.Politics.ensureCityGov(g)c.header(bQ,h(' ')..c.dollars(dJ)..h('qR’rUV')..b0..'%')
local b=76
local function bx(b9,ck,a9)c.card(8,b,464,92,a9)c.bold(18,b+8,b9,436,21)c.wrap(ck,b+37,436,22,2)b=b+100
end
local function cm(a9)return function()local an,as=a9();if not an then c.err=as or h('˜y«*.')end end end
local an,dM=v.can(g,z,'raze')
if not an then c.wrap(dM or h('˜ﬂ÷j„NYÃED‡SBÕ~FDViO.'),84,444,25);c.bottom(c.go('town'));return end
local l=v.anger(g,z)local dB=e.t=='ruin'or e.t=='wood'or e.t=='field'local cP=v.plan(g,z,'raze',nil,'city')
local S=e.t=='obj'and tostring(e.k)or e.t=='own'and e.o.s or e.t
local aS=e.t=='obj'and v.gone[g]and v.gone[g][bv(e)]local ci=e.t=='obj'and aq.private(e.k)if H.MKEY[S]and not ci then
local cL=v.plan(g,z,'move',S,'city')bx(h('¿PeNqRYX ')..c.dollars(v.usual(g,cL)),h('NEŒÚ]^B]√T»N,QHB⁄NﬂH;DH«RÀh'),function()v.tender(cL)end)
end
if e.t=='obj'and not ci then
local d=H.grade(g,e.k,e.u)if e.open and d<9 then bx(h('˙ri÷E@Fq ')..c.dollars(H.fixCost(g,e.k,d)),h(' ')..d..h('/10,    4;  +2%'),cm(function()return H.repair(g,e.k,e.u)end))end
if aS then bx(h('˙œFBT@'),h(' ')..d..h('/10,  +2%;     '),cm(function()return v.close(g,z)end))elseif e.open then bx(h('ˇœFqR’rUV-')..v.anger(g,z,true)..'%',h('Â~TLﬂYTÀdıO,Ú [UÈ¡Aj’LÃ[pK@”@Jh'),cm(function()return v.close(g,z)end))end
end
local dF=dB and h('UH«›÷')or h('’rUV-')..l..'%'local dc=ci and h('; ‘dO X@FhWr iOpOŒ')or e.t=='obj'and l>=5 and h(';peAÃEÕDO')or e.t=='house'and h(';A ¯eA‘‹N∆VÎ*¯')or''
bx(h('˜⁄NqRYX ')..c.dollars(v.usual(g,cP)),dF..dc,function()v.tender(cP)end)c.wrap(h('Ù∆Q’:B=„~QNEŒpe,QHBTŒG˙]√ÍhjyH iTpNEŒ…jST.'),b+6,444,23,3)
c.bottom(c.go('town'))end
L.reg('works',{reset=function()v.gone,v.job={},nil end,city_mod=de,extra=function()return{g=v.gone}end,setExtra=function(a)v.gone,v.job=a.g or{},nil;if next(v.gone)and#U.Cities()>0 then aq.refresh();H.touch()end end,
screens={tender=dn,orders=dm},})
end
do
local c=L.V
local A,N,I,_,aV=L.math.fl,L.math.min,L.math.max,L.math.round,L.math.clamp
local h,at=c.L,c.roll
local U,aq,cs,Z,aa=c.World,c.Civic,c.Hero,c.Items,c.Transit
local function ab(u)return h(u[1],u[2])end
local function da(d)return c.Town and c.Town.word(d)or''end
local R={sold={},seen={}}c.Market=R
local function aY()return c.elapsed or 0 end
local bE={{1,'cart',{'ˆ ˚˜¸'},1890,2100,22,1.5,1.1,0,0,10,15,{'zYLdÊB='}},{2,'cart',{'–¢'},0,1960,38,2.0,1.7,0,0,60,90,{']À»TSWfO»feT'}},
{3,'cart',{'–†Â=d+M'},0,1945,66,1.5,1.1,0,0,40,60,{'NI,KQÊ’'}},{4,'cart',{'˝ —Ñ'},0,1945,88,2.1,1.8,0,0,120,190,{'÷w^Ï¡'}},
{5,'car',{'˚–§-–¢¸'},1910,1930,260,1.1,0.75,14,18,90,140,{'E◊L Î„'}},{6,'car',{'˚–õ¸'},1928,1952,340,1.0,0.6,18,20,110,170,{'= zY@'}},{7,'car',{'˚ˆ –õı¸'},1932,1960,620,0.9,0.5,24,24,120,190,{'NILwEÔ'}},
{8,'car',{'tHM ˚–ëÀı¸'},1924,1962,480,1.2,0.8,9,26,320,520,{'ƒKK~'}},{9,'car',{'–ú¯ ˚˝¸'},1920,2100,140,0.9,0.55,12,12,15,20,{'¡“]LBAOE'}},
{10,'car',{'˚ˇ¸'},1954,1986,420,0.9,0.45,15,24,120,200,{'=¡=ÃEM'}},{11,'car',{'˚˝ 4√ó4¸'},1947,2100,560,0.8,0.6,4,28,170,260,{'V√ÀhdÊ’E'}},
{12,'car',{'˚¿¸'},1958,1992,250,1.0,0.55,20,16,70,110,{'E“=,ÚB]'}},{13,'car',{'˚–ú¸'},1978,2100,720,0.8,0.35,16,30,140,230,{'[*wEÔA”’F'}},{14,'car',{'–ì ˚–ê¸'},1960,2100,900,1.0,0.6,8,36,650,1100,{' ¯ ¯'}},
{15,'boat',{'¿XY’M'},0,2100,30,2.2,2.2,0,0,40,60,{'R¡L ÷dPS'}},{16,'boat',{'¿ƒ= XM'},0,2100,74,1.4,1.4,0,0,70,110,{'‘ÀQCƒ'}},{17,'boat',{'˝ ˚–ß¸'},1918,2100,280,0.8,0.8,0,0,90,140,{'dNœ^AÕ'}},
}R.CARS=bE
local c9={cart=2,car=6,boat=15}function aa.spec(u)return bE[u.m or c9[u.kind]or 2]end
function aa.name(u)local s=bE[u.m or 0]return s and ab(s[3])or u.kind=='car'and h('–ê')or u.kind=='cart'and h('¿')or h('–õ')
end
function aa.hexHours(u,dt)local s=aa.spec(u);return s[dt and 8 or 7]end
function aa.tank(u)return I(1,aa.spec(u)[10])end
function aa.fixCost(u)local ds=Z.ownedHome[U.S(c.hero)or 0]return I(4,_(aa.spec(u)[6]*0.045*(c.Home.has(ds,'garage')and 0.5 or 1)))
end
function aa.value(u)return I(3,_(aa.spec(u)[6]*(0.1+0.055*u.cond)))end
local function cy(B)return A(aY()/B)+(c.year or 0)*3 end
local cu={{'’@ oM'},{'◊T M&'},{'ÔI^ ÊÕ'},{'ﬁo* —Ñ≈'},{'=fU≈'},{'—ÑPPB ‘i'},{' '},{''}}
function R.vehicles(g)local k=U.Cities()[g]if not k or k.ghost then return{}end
local m,av=cy(14),{}local bF={}local cW=false
for D,n in ipairs(k.cells)do for B=1,6 do local p=U.near(n,B);if p and U.W(p)~=nil then cW=true end end end
for D,s in ipairs(bE)do
if c.year>=s[4]and c.year<=s[5]+22 and(s[2]~='boat'or cW)then bF[#bF+1]=s end
end
local p=3+N(3,k.class)local bC={}for f=1,p do
local s=bF[at(g*71+f,m+91,#bF)]if s and not bC[s[1]]then
bC[s[1]]=true
local aQ=c.year<=s[5]and at(g*73+f,m+92,3)==1 and(s[2]~='car'or k.class>=2)
local a8=aQ and 10 or 1+at(g*79+f,m+93,8)local cU=aQ and 10 or N(9,a8+at(g*83+f,m+94,3)-1)local bR=c.year>s[5]and 0.8 or 1
local bp=I(4,_(s[6]*(aQ and 1 or(0.16+0.065*cU))*bR*(88+at(g*89+f,m+95,27))/100))local S=g..':'..m..':'..s[1]
if not R.sold[S]then av[#av+1]={s=s,new=aQ,cond=a8,said=cU,price=bp,key=S,who=cu[at(g+f*7,m+96,#cu)]}end
end
end
return av
end
function R.sharp(r)return cs.craftLevel(r,6)>=20 or cs.craftLevel(r,19)>=20 end
function R.buyVehicle(e)
local r=c.person
if r.cash<e.price then return false,h('˘V@&O ')..c.dollars(e.price-r.cash)..'.'end
return L.tx(function()r.cash=r.cash-e.price
R.sold[e.key]=aY()local bU=1
for D,u in ipairs(aa.vehicles)do bU=I(bU,u.id+1)end
aa.vehicles[#aa.vehicles+1]={id=bU,kind=e.s[2],hex=c.hero,cond=e.cond,fuel=e.s[2]=='car'and A(e.s[10]/(e.new and 1 or 3))or 0,m=e.s[1]}aa.activeVid=bU;aa.syncHere()c.log(h('¿'),ab(e.s[3])..', '..c.dollars(e.price)..'.')
if e.said>e.cond then c.err=h('˛€ UXu:BHUDV')..e.said..h(',  ')..e.cond..'/10.'end
return true
end)end
function R.sellVehicle(u)local cE=aa.value(u)return L.tx(function()c.person.cash=c.person.cash+cE
for f,al in ipairs(aa.vehicles)do if al==u then table.remove(aa.vehicles,f);break end end
aa.activeVid=0;aa.syncHere();U.updateRoutes()c.err=h('¿E[Tp ')..c.dollars(cE)..'.'return true
end)end
local function dd(a,b,s)
local ah,a1=U.Art,c.oy
b=b+a1;c.oy=0
local ay,f=s[1],s[2]local function a5(ax,q)ah.stroke({ax-q,b,ax-A(q*0.7),b-A(q*0.7),ax,b-q,ax+A(q*0.7),b-A(q*0.7),ax+q,b,ax+A(q*0.7),b+A(q*0.7),ax,b+q,ax-A(q*0.7),b+A(q*0.7),ax-q,b});ah.ink(ax-1,b-1,3,3)end
if ay==1 or ay==9 then
a5(a+12,10);a5(a+46,10)ah.stroke({a+12,b,a+22,b-16,a+40,b-16,a+28,b,a+12,b,a+22,b-16,a+20,b-20,a+26,b-20,a+22,b-16,a+28,b,a+40,b-16,a+46,b,a+39,b-22,a+45,b-24})if ay==9 then ah.ink(a+24,b-12,14,9);ah.ink(a+18,b-22,18,4)end
elseif f=='cart'then
a5(a+14,9);a5(a+46,9)ah.stroke({a+4,b-10,a+58,b-10,a+62,b-22,a+2,b-22,a+4,b-10,a+4,b-16,a+60,b-16})if ay==4 then ah.stroke({a+4,b-22,a+6,b-38,a+20,b-43,a+44,b-43,a+58,b-38,a+60,b-22,a+44,b-22,a+44,b-43,a+20,b-43,a+20,b-22})elseif ay==3 then ah.stroke({a+4,b-22,a+8,b-36,a+30,b-38,a+34,b-30,a+14,b-22})end
ah.stroke({a+60,b-14,a+74,b-12})elseif f=='boat'then
ah.stroke({a+2,b-8,a+70,b-8,a+60,b+4,a+12,b+4,a+2,b-8,a+12,b-4,a+66,b-4})if ay==16 then ah.stroke({a+34,b-8,a+34,b-44,a+60,b-12,a+34,b-12,a+34,b-40,a+14,b-12,a+34,b-12})elseif ay==17 then ah.stroke({a+24,b-8,a+28,b-20,a+46,b-20,a+50,b-8,a+37,b-8,a+37,b-20})end
ah.stroke({a-2,b+8,a+8,b+6,a+18,b+8,a+28,b+6,a+38,b+8,a+48,b+6,a+58,b+8,a+70,b+6})elseif ay==8 or ay==14 then
a5(a+14,8);a5(a+58,8)ah.stroke({a+2,b-5,a+2,b-30,a+42,b-30,a+42,b-5,a+2,b-5,a+2,b-22,a+42,b-22,a+42,b-14,a+2,b-14})ah.stroke({a+44,b-5,a+44,b-28,a+58,b-28,a+63,b-16,a+72,b-14,a+72,b-5,a+44,b-5});ah.stroke({a+48,b-17,a+48,b-24,a+56,b-24,a+59,b-17,a+48,b-17})
else
local bO=ay==13 or ay==10 or ay==12
a5(a+15,8);a5(a+56,8)ah.stroke({a+2,b-4,a+2,b-15,a+14,b-18,a+20,b-(bO and 29 or 33),a+(bO and 42 or 46),b-(bO and 29 or 33),a+(bO and 52 or 48),b-18,a+70,b-14,a+72,b-4,a+2,b-4,a+2,b-10,a+72,b-10})ah.stroke({a+19,b-18,a+23,b-27,a+32,b-27,a+32,b-18,a+19,b-18});ah.stroke({a+35,b-18,a+35,b-27,a+42,b-27,a+46,b-18,a+35,b-18})
end
c.oy=a1
end
local function dj()local g,r=U.S(c.hero),c.person
local k=g and U.Cities()[g]if not k or k.ghost then c.screen='map';return end
c.header(h('–† '),h('˝¡ ')..c.dollars(r.cash)..h('qR—äzU»eıh”AKDfJ'))
local aX=R.vehicles(g)if#aX==0 then c.wrap(h('˜yDHD‡S«›[¡GˇUVPÊCƒDf*.'),84,444,26)end
local l,m=c.pager(632,#aX,4)for f=l,m do
local e=aX[f]
local s,b=e.s,70+(f-l)*138
local bc=e.new or R.sharp(r)or R.seen[e.key]c.card(8,b,464,132)dd(20,b+56,s)c.bold(108,b+8,ab(s[3]),240,20)c.bold(352,b+8,c.dollars(e.price),112,20,true)c.text(108,b+34,e.new and h(', 10/10')or bc and(h('EPTs')..e.cond..'/10')or(h('BX ‘= ')..e.said..'/10'),250,17)
c.text(108,b+56,ab(s[13])..(e.new and''or' ¬∑ '..ab(e.who)),356,16)c.text(18,b+80,h(' +')..s[11]..h(' ')..(s[10]>0 and h(' ¬∑  ')..s[10]or''),216,16)c.text(18,b+102,h('yC÷s')..A(5/s[8]+0.5)..h('   '),216,16)
if not bc then
c.btn(236,b+80,112,46,h('˙ $3'),function()if r.cash<3 then c.err=h('˘ $3.');return end
L.tx(function()r.cash=r.cash-3;R.seen[e.key]=aY()end)c.err=e.cond<e.said and h('–úUQM„ÃX]:^KV')..e.cond..'/10.'or h('–úU ≈Ÿs‘«A¡.')
end)end
c.btn(352,b+80,112,46,h('˝'),function()c.confirm(h('˝: ')..ab(s[3])..'?',h('–¶ ')..c.dollars(e.price)..h(',BHUV')..(bc and e.cond or e.said)..'/10'..(bc and''or h('BBX ‘='))..h('. –£  ')..c.dollars(r.cash)..'.',function()
local an,as=R.buyVehicle(e);if an then c.open('transit',2)else c.err=as end
end,h('˝'))end)end
c.bottom(c.go('transit'))end
local a_={{{'˝=&A»Õ'},0.30,1,false,{},1,{'U≈QHXL AAÃEÕ'},{{1}}},
{{'˝'},0.62,2,false,{},2,{'VY=,BfBA¡'},{{2}}},{{'˜&œw·'},0.55,2,true,{garden=1},1,{'+ÀWZHB X⁄'},{{2},{1,1}}},
{{'˛'},1.0,3,true,{},1,{'r≈BeLK]'},{{2,1},{3}}},{{'–ë*Á@÷I'},1.15,4,false,{books=1},3,{'Û≈R=,COWJoM'},{{4}}},{{'˛B»NPY'},1.3,4,true,{work=1},1,{'rU ‘dBHE'},{{4},{2,2},{3,1}}},
{{'˙'},2.6,8,true,{stove=1,books=1,garden=1},2,{'zU=,BLﬂ‘AÏ+’I'},{{4,4},{3,3,2}}},{{'˛J∆dI'},0.95,6,true,{},1,{'Íﬂ&W“FKPA '},{{6}}},
{{'˛J∆K—ç&∆w'},2.4,10,true,{stove=1},2,{'@ﬂ&QCFÏ=W‘FÃNU¯‹œ@'},{{5,5}}},{{'˛‘∆w'},3.0,12,true,{pipes=1},3,{'=¯FÏ=WOV—ç&LA∆B]^ zNU¯'},{{3,3,3,3},{4,4,4}}},
{{'˛-'},0.9,3,true,{},1,{'Ï=o^ﬂ&:p… ‘AP'},{{1,1,1},{1,1,1,1}}},}R.HOMES=a_
function R.homeName(j)return j and j.tp and a_[j.tp]and ab(a_[j.tp][1])or h('˜Ne∆w')end
function R.hasYard(j)return not j.tp or a_[j.tp]==nil or a_[j.tp][4]end
function R.homes(g)local k=U.Cities()[g]local cw=k and not k.ghost and Z.homePrice(k)if not cw then return{}end
local m,av,bC=cy(28),{},{}for f=1,3+N(3,k.class)do
local br=at(g*61+f,m+71,#a_)local c_=at(g*71+f,m+74,#a_[br][8])local j=a_[br]if k.class>=j[6]and not bC[br]then
bC[br]=true
local a8=1+at(g*67+f,m+72,9)local S='h'..g..':'..m..':'..br
if not R.sold[S]then
local cf=0
for D,o in ipairs(j[8][c_])do cf=cf+o end
av[#av+1]={tp=br,h=j,shape=j[8][c_],rooms=cf,cond=a8,key=S,price=I(20,_(cw*j[2]*(0.34+0.07*a8)*(90+at(g+f,m+73,21))/100))}end
end
end
table.sort(av,function(a,b)return a.price<b.price end)
return av
end
function R.buyHome(g,e)local r,k=c.person,U.Cities()[g]if r.cash<e.price then return false,h('˘V@&O ')..c.dollars(e.price-r.cash)..'.'end
return L.tx(function()r.cash=r.cash-e.price
local cR=_((aq.monthlyRoomRent(k)or 40)*e.h[2])
local aT={}for f in pairs(e.h[5])do aT[f]=1 end
local aQ={cond=e.cond,upkeep=I(4,_(cR*0.18)),tenant=false,rentRate=cR,tp=e.tp,f=e.h[2],up=aT}c.Home.rooms(aQ,e.shape)for z,j in pairs(c.Owner.notice(g))do if j~=true and j.key==e.key then aQ.at=z end end
c.estate=Z.addProp(g,aQ)if aQ.at then c.Town.own[g]=c.Town.own[g]or{};c.Town.own[g][aQ.at]={k='home'};c.Town.touch()end
R.sold[e.key]=aY()c.log(h('˛'),ab(e.h[1])..', '..U.title(k)..h('sÿzTp ')..c.dollars(e.price)..'.')
return true
end)end
local function cF(a,b,bh,aA)c.House.facade(a,b,bh,aA)end
local function dl()local g,r=U.S(c.hero),c.person
local k=g and U.Cities()[g]if not k or k.ghost then c.screen='map';return end
c.header(h('–ñ*¡^›['),U.title(k)..h('qÏ“¡ ')..c.dollars(r.cash)..h('qÚ]VM»h¯'))
local aX=R.homes(g)if#aX==0 then c.wrap(h('˜yD‡S«›[ıGˇUVPÊ»h¯.'),84,444,26)end
local l,m=c.pager(632,#aX,4)for f=l,m do
local e=aX[f]local b=70+(f-l)*138
c.card(8,b,464,132)
cF(14,b+84,e.shape,e.h[4])c.bold(104,b+8,ab(e.h[1]),250,20)c.bold(356,b+8,c.dollars(e.price),108,20,true)c.text(104,b+34,h(' ')..e.rooms..(#e.shape>1 and h(', —ç ')..#e.shape or'')..h('qBNG')..e.cond..'/10'..(e.h[4]and h(' ¬∑ ')or''),356,17)
c.text(104,b+56,ab(e.h[7]),356,16)local a={}for D,G in ipairs(c.Home and c.Home.UP or{})do if e.h[5][G[1]]then a[#a+1]=c.lower(c.Home.upName(G,g))end end
for D,G in ipairs(c.Home and c.Home.ROOMS or{})do if e.h[5][G[1]]then a[#a+1]=c.lower(ab(G[2]))end end
c.text(18,b+94,#a>0 and h('VÂFs')..table.concat(a,', ')or e.cond<4 and h('Ÿed* ri')or'',326,16)
c.btn(352,b+80,112,46,h('˝'),function()c.confirm(h('˝: ')..ab(e.h[1])..'?',h('–¶ ')..c.dollars(e.price)..h(',BHUV')..e.cond..h('/10. –£  ')..c.dollars(r.cash)..'.',function()
local an,as=R.buyHome(g,e);if an then c.screen='estate'else c.err=as end
end,h('˝'))end)end
c.bottom(c.go('housing'))end
local function dk()local j,g=c.Home.target()if not j then c.screen=U.S(c.hero)and'housing'or'map';return end
local r,k=c.person,U.Cities()[g]
local aT=j.up or{}local cJ=j==Z.ownedHome[g]and r.housing=='own'c.header(R.homeName(j),U.title(k)..h('qBHUV')..j.cond..'/10 ¬∑ '..da(j.cond))c.card(8,72,464,96)cF(14,160,c.Home.shape(j),R.hasYard(j))
c.text(116,82,h('˜ $')..I(1,_(j.upkeep/4))..h('  ı'),348,18)c.text(116,108,h('¿E[F iTp ')..c.dollars(Z.homeValue(g,j)),348,18)c.bold(116,134,j.tenant and(j.cond>=3 and h('˛ $')..Z.rentIncome(j,k)..h('  ı')or h('–ñ*¯DO:De ri'))or cJ and h('ˇÕu  Î¡o')or h('¿'),348,19)
c.bold(16,182,h('˝L*Oh'),448,19)local function cb(b,bw,b9,ck,a9)c.card(8,b,464,58,a9)if bw then c.box(11,b+3,458,52);c.box(12,b+4,456,50)end
c.bold(20,b+6,(bw and'‚óè 'or'')..b9,440,19)c.text(20,b+32,ck,440,16)end
cb(210,cJ,h('–ñ  '),h(' : +75 ,  -8  '),function()if c.Home.ownRooms(j)==0 then c.err=h('ˆVY=B[∆,Bi z«ÕG˙]√ÀV‘dRŸ.');return end
L.tx(function()Z.moveInto(g,j)end)end)cb(274,j.tenant and j.mode==nil,h('˜ı '),'$'..Z.rentIncome(j,k,'family')..h('ADfı,LTBY∆'),function()if j.cond<3 then c.err=h('˜=„~ ris‘d 3/10.');return end
L.tx(function()j.tenant,j.mode=true,nil;Z.syncHousing()end)if r.housing=='none'then c.err=h('˜[TG–¢PABiDejSs˚–ìVÎÌ')end
end)local b3=c.Home.roomIncome(j,k)cb(338,j.tenant and j.mode~=nil,h('˜[ıQÏ=&'),b3>0 and('$'..b3..h('ADfıWY=QB[s')..c.Home.count(j,'rent')+c.Home.count(j,'dorm')+c.Home.count(j,'shop')+c.Home.count(j,'plant'))or h('=„~‹foQﬂHÏ='),function()
if j.cond<3 then c.err=h('˜=„~ ris‘d 3/10.');return end
local function bw()L.tx(function()j.tenant,j.mode=true,'rooms';Z.syncHousing()end)end
if b3>0 then bw()else
local p,bp,bL=c.Home.allLet(j,'rent')
c.confirm(h('¿Pf~FAVY=QB[?'),h('˝: ')..p..h(', ¯ ')..c.dollars(bp)..h('GtRTL iT»eFA ˚˝=&Ì'),function()if bL()then bw()end end,h('¿Pf~F'))
end
end)c.btn(8,408,228,56,h('–† $')..Z.repairCost(g,j)..' (+1)',function()local n=Z.repairCost(g,j)if j.cond>=10 then c.err=h('ˆ¡A‹JTBHU.');return end
if r.cash<n then c.err=h('˘V@&OKe.');return end
L.tx(function()r.cash=r.cash-n;j.cond=j.cond+1;j.wear=0 end)end)c.btn(244,408,228,56,h('˝')..': '..c.Home.total(j),c.go('home_up'))if not aT.furn then c.btn(8,470,464,52,h('–ú  ¯ ¬∑ $22 ( +20%)'),function()c.Home.buildKey('furn')end)
else c.text(16,484,h('–ú  ¯ :  +20%.'),448,18)end
c.btn(8,530,464,52,h('¿E[Fp ')..c.dollars(Z.homeValue(g,j)),function()local u=Z.homeValue(g,j)c.confirm(h('¿?'),R.homeName(j)..h('GÓQÀV')..c.dollars(u)..h('GˆPŸFBÕÿ«*.'),function()
L.tx(function()r.cash=r.cash+u;Z.removeProp(g,j);c.estate=nil;c.log(h('˛'),R.homeName(j)..', '..U.title(k)..h(':›[Tp ')..c.dollars(u)..'.')end)c.open('housing',2)end,h('¿'))end)c.wrap(h('ˇ M’VÎ*¡BPCP]SdP $4^XÔA»h¯G¿~&”N¡BBHU,RHzU,A’LBH.'),594,444,22,4)
c.bottom(function()c.open('housing',2)end)end
L.reg('market',{reset=function()R.sold,R.seen={},{}end,week_end=function()for D,k in ipairs({R.sold,R.seen})do for f,B in pairs(k)do if aY()-B>60 then k[f]=nil end end end
for D,u in ipairs(aa.vehicles)do
local j=Z.ownedHome[U.S(u.hex)or 0]if not c.Home.has(j,'garage')then
u.wear=(u.wear or 0)+1
if u.wear>=20 then u.wear=0;u.cond=I(1,u.cond-1)end
end
end
end,extra=function()local c0,cG={},{}for D,u in ipairs(aa.vehicles)do c0[u.id]={m=u.m,w=u.wear}end
for g,j in pairs(Z.ownedHome)do cG[g]={t=j.tp,f=j.f,m=j.mode,r=j.r,a=j.at}end
return{v=c0,h=cG,s=R.sold,e=R.seen}end,setExtra=function(a)R.sold,R.seen=a.s or{},a.e or{}for D,u in ipairs(aa.vehicles)do local l=a.v and a.v[u.id];if l then u.m,u.wear=l.m,l.w end end
for g,l in pairs(a.h or{})do local j=Z.ownedHome[g];if j then j.tp,j.f,j.mode,j.r,j.at=l.t,l.f,l.m,l.r,l.a end end
end,screens={cars=dj,homes=dl,estate=dk},})
end
do
local c=L.V
local x,ai=c.Iso,c.Home
local A,N,I,_,aV=L.math.fl,L.math.min,L.math.max,L.math.round,L.math.clamp
local h,at=c.L,c.roll
local U,Z=c.World,c.Items
local function ab(u)return h(u[1],u[2])end
local E={f=1,c=1,up=nil,pick=false}
c.House=E
local w,be,F=x.path,x.mark,x.tree
local function K(a,b,i,j)w({a,b,a+i,b,a+i,b+j,a,b+j,a,b});be({a,b,a+i,b,a+i,b+j,a,b+j})end
local function V(a,b,i,j)local r,ac={},false
if i>=j then for f=0,j-1 do local l,m=a,a+i-1;if ac then l,m=m,l end;ac=not ac;r[#r+1]=l;r[#r+1]=b+f;r[#r+1]=m;r[#r+1]=b+f end
else for f=0,i-1 do local l,m=b,b+j-1;if ac then l,m=m,l end;ac=not ac;r[#r+1]=a+f;r[#r+1]=l;r[#r+1]=a+f;r[#r+1]=m end end
w(r);be({a,b,a+i-1,b,a+i-1,b+j-1,a,b+j-1})end
local function aR(a,b,i,j,cj)x.hatch(a,b,a+i,b,a+i,b+j,a,b+j,cj or 3)end
local function cg(a,b,i,j,cj)x.hatch(a,b,a,b+j,a+i,b+j,a+i,b,cj or 3)end
local function a6(a,b,q)local r,ac={},false
for f=-q,q do local o=A((q*q-f*f)^0.5+0.5);local l,m=a-o,a+o;if ac then l,m=m,l end;ac=not ac;r[#r+1]=l;r[#r+1]=b+f;r[#r+1]=m;r[#r+1]=b+f end
w(r);be({a-q,b-q,a+q,b-q,a+q,b+q,a-q,b+q})end
local function a3(a,b,q)local r={};for f=0,10 do local l=f*math.pi/5;r[#r+1]=a+q*math.cos(l);r[#r+1]=b+q*math.sin(l)end;w(r)end
local function aZ(a,d,cY)a6(a,d-(cY and 15 or 20),2)if cY then V(a-2,d-12,5,7);w({a+2,d-6,a+7,d-6,a+7,d,a+8,d,a+8,d-7,a+2,d-7})
else V(a-2,d-17,5,9);w({a-2,d-8,a-2,d,a-1,d,a-1,d-8,a+2,d-8,a+2,d,a+1,d,a+1,d-8})end
end
local function cM(a,b,i,j)w({a+2,b+j-3,a+i*0.4,b+4,a+i*0.6,b+j-5,a+i*0.75,b+5,a+i-2,b+j-3});K(a,b,i,j)end
local function co(a,b,i,j)w({a+i/2,b,a+i/2,b+j,a+i/2,b+j*0.4,a,b+j*0.4,a+i,b+j*0.4})
w({a+1,b,a+4,b+j*0.5,a+1,b+j,a+2,b,a+1,b+j});w({a+i-1,b,a+i-4,b+j*0.5,a+i-1,b+j,a+i-2,b,a+i-1,b+j})K(a,b,i,j);w({a-2,b+j+1,a+i+2,b+j+1})end
local function dv(a,b,p)w({a,b,a,b+p,a-5,b+p+5,a+5,b+p+5,a,b+p,a-3,b+p+4,a+3,b+p+4})end
local ak={}function ak.bed(a,i,k,d,s)local m=N(i-4,46)V(a+2,d-20,3,20);K(a+5,d-15,9,5);aR(a+15,d-14,m-18,8,3);K(a+5,d-14,m-6,9);V(a+m-2,d-12,2,12);w({a+5,d-4,a+m-2,d-4})if i>58 then K(a+i-12,d-11,10,11);w({a+i-7,d-11,a+i-7,d-16,a+i-11,d-16,a+i-9,d-22,a+i-5,d-22,a+i-3,d-16,a+i-7,d-16})end
co(a+A(i/2)-7,k+6,15,17)end
function ak.kitchen(a,i,k,d,s,cc)w({a+9,d-27,a+7,d-31,a+10,d-34,a+8,d-38})V(a+6,d-25,9,4);K(a+2,d-20,17,20);V(a+6,d-12,9,7);w({a+4,d-16,a+17,d-16})if cc and i>50 then K(a+21,d-33,13,33);w({a+21,d-22,a+34,d-22});V(a+23,d-19,2,6);a,i=a+14,i-14 end
local o=a+24
if i>44 then w({o,d,o,d-13,o-2,d-13,a+i-3,d-13,a+i-3,d-14,o-2,d-14,o-2,d-13});w({a+i-6,d-13,a+i-6,d});a3(o+7,d-17,2);K(o+13,d-19,4,5)end
local b=k+15
for f=0,2 do K(a+i-8-f*7,b-6-f%2*2,4,6+f%2*2)end
w({a+i-26,b,a+i-2,b,a+i-2,b+1,a+i-26,b+1})
end
function ak.living(a,i,k,d,s)if i>60 then
if c.year>=1955 then K(a+i-17,d-20,15,12);K(a+i-15,d-18,9,8);w({a+i-10,d-20,a+i-14,d-28,a+i-10,d-20,a+i-5,d-27})else K(a+i-16,d-20,14,12);cg(a+i-14,d-18,10,8,2)end
w({a+i-15,d-8,a+i-15,d,a+i-15,d-8,a+i-4,d-8,a+i-4,d})
end
aZ(a+16,d-2,true)local m=N(i-8,42)K(a+2,d-14,5,12);K(a+m-2,d-14,5,12);K(a+7,d-9,m-9,6);aR(a+8,d-19,m-11,9,5);K(a+7,d-20,m-9,12)w({a+4,d-2,a+4,d});w({a+m,d-2,a+m,d})cM(a+A(i/2)-10,k+8,20,13)end
function ak.books(a,i,k,d,s)
local m=i>52 and i-22 or i-4
if i>52 then aZ(a+i-11,d-1,true);K(a+i-17,d-10,12,9);w({a+i-18,d-10,a+i-18,d-22,a+i-15,d-22,a+i-15,d-10})end
local p=I(3,A((d-k-10)/13))for f=0,p-1 do
local b=d-2-f*13
local r,ac,o={},false,a+4
while o<a+m-2 do
local j=7+(o*7+f*5+s)%4
if(o+f)%11~=0 then for T=0,1 do local l,al=b,b-j;if ac then l,al=al,l end;ac=not ac;r[#r+1]=o+T;r[#r+1]=l;r[#r+1]=o+T;r[#r+1]=al end end
o=o+3
end
w(r);w({a+2,b+1,a+m,b+1})end
w({a+2,d,a+2,d-p*13,a+m,d-p*13,a+m,d,a+m-1,d,a+m-1,d-p*13})end
function ak.work(a,i,k,d,s)
local m=N(i-4,48)V(a+8,d-22,10,5);w({a+13,d-22,a+13,d-27,a+9,d-27,a+17,d-27});K(a+m-16,d-23,11,6)V(a+2,d-17,m,3);V(a+5,d-14,3,14);V(a+m-4,d-14,3,14);w({a+8,d-5,a+m-4,d-5})local b=k+10
w({a+6,b,a+20,b+4,a+20,b+9,a+18,b+7,a+16,b+8,a+14,b+6,a+12,b+7,a+10,b+5,a+8,b+5,a+6,b})
V(a+25,b,8,4);w({a+28,b+4,a+28,b+14,a+29,b+14,a+29,b+4});w({a+38,b,a+38,b+8,a+36,b+13,a+40,b+13,a+39,b+8,a+39,b})end
function ak.nursery(a,i,k,d,s)local m=N(i-16,36)for f=0,5 do local o=a+3+f*m/5;w({o,d-4,o,d-20})end
w({a+2,d-20,a+3+m,d-20,a+3+m,d,a+3+m,d-4,a+2,d-4,a+2,d,a+2,d-20});V(a+5,d-9,m-4,4)
K(a+i-9,d-7,7,7);K(a+i-8,d-14,6,6);a6(a+i-14,d-3,3)local n=a+A(m/2)w({n,k,n,k+8,n-12,k+10,n-12,k+15,n-14,k+18,n-10,k+18,n-12,k+15,n-12,k+10,n,k+8,n,k+17,n-2,k+20,n+2,k+20,n,k+17,n,k+8,n+12,k+10,n+12,k+15,n+10,k+18,n+14,k+18,n+12,k+15})
end
function ak.gym(a,i,k,d,s)local n=a+13
w({n,k,n,k+12});K(n-6,k+12,12,26);aR(n,k+13,6,24,2);aZ(a+29,d)if i>46 then local o=a+i-13;V(o-2,d-6,3,6);V(o+8,d-6,3,6);w({o,d-3,o+9,d-3})end
w({a+i-12,k+8,a+i-12,d-12,a+i-4,d-12,a+i-4,k+8,a+i-4,k+14,a+i-12,k+14,a+i-12,k+20,a+i-4,k+20,a+i-4,k+26,a+i-12,k+26})
end
function ak.office(a,i,k,d,s)local m=N(i-6,44)aZ(a+12,d-1,true);K(a+23,d-22,12,6);w({a+25,d-22,a+25,d-28,a+33,d-28,a+33,d-22})V(a+16,d-16,m-14,3);K(a+m-10,d-13,11,12);w({a+m-10,d-7,a+m+1,d-7});w({a+18,d-13,a+18,d})
cM(a+A(i/2)-13,k+7,26,15)end
function ak.rent(a,i,k,d,s)local m=N(i-14,36)V(a+2,d-16,2,16);K(a+4,d-13,7,4);K(a+4,d-11,m-4,6);aR(a+12,d-11,m-13,5,4);w({a+m,d-5,a+m,d})K(a+i-11,d-9,10,9);w({a+i-8,d-9,a+i-8,d-12,a+i-4,d-12,a+i-4,d-9})
if s%2==0 then aZ(a+i-6,d-10)end
co(a+A(i/2)-8,k+6,15,16)end
function ak.dorm(a,i,k,d,s)local p=i>62 and 2 or 1
local m=p==2 and A((i-8)/2)or N(i-4,46)for f=0,p-1 do
local o=a+2+f*(m+4)for T=0,1 do
local b=d-6-T*20
K(o+3,b-7,7,4);K(o+2,b-4,m-4,5)
if(s+f+T)%3~=0 then a6(o+8,b-8,2);aR(o+12,b-9,m-17,6,2);w({o+11,b-4,o+12,b-9,o+m-5,b-8,o+m-3,b-4})end
end
V(o,d-36,2,36);V(o+m-2,d-36,2,36)end
end
function ak.shop(a,i,k,d,s)local m=N(i-6,40)aZ(a+m-8,d-10);K(a+8,d-24,10,3);w({a+13,d-21,a+13,d-17})
V(a+3,d-17,m,2);cg(a+4,d-14,m-2,14,5);K(a+4,d-15,m-2,15)for f=0,1 do
local b=k+13+f*12
for o=0,A((i-8)/8)-1 do local j=4+(o*3+f+s)%4;if(o+f)%3==0 then V(a+4+o*8,b-j,5,j)else K(a+4+o*8,b-j,5,j)end end
w({a+2,b,a+i-3,b,a+i-3,b+1,a+2,b+1})
end
end
function ak.plant(a,i,k,d,s)local n=a+16
a3(n,d-22,10);a3(n,d-22,4);for f=0,3 do local l=f*math.pi/4;w({n-10*math.cos(l),d-22-10*math.sin(l),n+10*math.cos(l),d-22+10*math.sin(l)})end
w({n-4,d-32,a+i-14,k+9,a+i-12,k+13,n+8,d-14});a3(a+i-12,k+10,4)
K(a+4,d-12,24,12);aR(a+5,d-11,22,10,3)if i>42 then aZ(a+i-12,d)end
if i>60 then K(a+i-32,d-8,9,8);K(a+i-30,d-15,8,7)end
end
function ak.bath(a,i,k,d,s)w({a+9,d-25,a+9,k});w({a+11,d-25,a+11,k})for f=0,2 do a6(a+6+f*4,d-24-f%2*2,2)end
V(a+5,d-11,9,6);K(a+2,d-21,16,21)for f=0,2 do local o=a+22+f*7;w({o,d-32,o+3,d-36,o,d-40,o+3,d-44,o,d-48})end
local m=N(i-24,44)local o=a+i-m
aZ(o+m-12,d-23,true)V(o+A(m/2),d-23,m-A(m/2),3);V(o,d-11,m,3)w({o+m-2,d-20,o+m-2,d});w({o+A(m/2)+1,d-20,o+A(m/2)+1,d-11});w({o+2,d-8,o+2,d})
if i>52 then K(o+5,d-18,9,7);w({o+5,d-15,o+14,d-15});w({o+9,d-18,o+6,d-25,o+9,d-18,o+9,d-27,o+9,d-18,o+13,d-25})end
end
function ak.garage(a,i,k,d,s)local m=N(i-4,66)local l=a+2
a6(l+A(m*0.22),d-5,5);a6(l+A(m*0.78),d-5,5)w({l+m*0.34,d-17,l+m*0.4,d-25,l+m*0.68,d-25,l+m*0.76,d-17});w({l+m*0.54,d-25,l+m*0.54,d-8})
V(l+m-3,d-14,3,3);w({l+m*0.46,d-13,l+m*0.5,d-13})w({l,d-7,l,d-15,l+4,d-17,l+m*0.3,d-18,l+m*0.38,d-27,l+m*0.7,d-27,l+m*0.8,d-18,l+m,d-16,l+m,d-7,l,d-7})be({l,d-7,l,d-16,l+m*0.3,d-18,l+m*0.38,d-27,l+m*0.7,d-27,l+m*0.8,d-18,l+m,d-16,l+m,d-7})
a3(a+8,k+11,6);a3(a+8,k+11,3)local b=k+16
for f=0,2 do K(a+i-9-f*8,b-8,6,8)end
w({a+i-28,b,a+i-2,b,a+i-2,b+1,a+i-28,b+1})end
function ak.empty(a,i,k,d,s)w({a+i-14,d,a+i-9,d-34,a+i-8,d-34,a+i-3,d,a+i-8,d-34,a+i-6,d-14,a+i-12,d-14,a+i-10,d-24,a+i-7,d-24,a+i-5,d-6,a+i-13,d-6})
K(a+8,d-8,9,8);w({a+8,d-8,a+12,d-14,a+17,d-8})w({a,k+8,a+8,k,a,k+4,a+4,k,a,k+12,a+12,k})end
local O,bs=404,88
local bu
local function cI(j)local q=ai.rooms(j)local aE=0
for D,t in ipairs(q)do aE=I(aE,#t)end
local aA=c.Market.hasYard(j)
local P=N(90,A(330/aE))local X=N(76,A((O-bs-(aA and 62 or 52))/#q))local ap=240-A(aE*P/2)return q,aE,P,X,ap,aA
end
local function dC(a,i,b,j,bT,a8)local aJ=34
local l,m=a-9,a+i+9
local a0=N(A(i/2)-4,34)if a8>=3 and c.Home.lit then local r={};for o=0,3 do local ax,bG,q=a+i-18+o*8,b-aJ-14-o*5,2+o;for f=0,5 do r[#r+1]=ax-q*math.cos(f*1.05);r[#r+1]=bG-q*math.sin(f*1.05)end end;w(r)end
K(a+i-27,b-aJ-10,12,4);aR(a+i-21,b-aJ-6,5,22,2);K(a+i-25,b-aJ-6,8,24)a3(a+A(i/2),b-15,6);w({a+A(i/2)-6,b-15,a+A(i/2)+6,b-15,a+A(i/2),b-15,a+A(i/2),b-21,a+A(i/2),b-9});be({a+A(i/2)-7,b-22,a+A(i/2)+7,b-22,a+A(i/2)+7,b-8,a+A(i/2)-7,b-8})
for f=0,4 do
local aU=b-3-f*7
local bd,cT=l+a0*(b-aU)/aJ,m-a0*(b-aU)/aJ
local r,o={bd,aU},bd+(f%2)*5
while o<cT-4 do r[#r+1]=o;r[#r+1]=aU;r[#r+1]=o;r[#r+1]=aU-4;r[#r+1]=o;r[#r+1]=aU;o=o+9 end
r[#r+1]=cT;r[#r+1]=aU
w(r)end
V(l-2,b-2,m-l+5,3)w({l,b,l+a0,b-aJ,m-a0,b-aJ,m,b});w({l+a0,b-aJ-1,m-a0,b-aJ-1})
be({l,b,l+a0,b-aJ,m-a0,b-aJ,m,b})end
local function b2(j,g)local q,aE,P,X,ap,aA=cI(j)local aT=j.up or{}local cc=c.modernTown(g)and c.year>=1950
x.begin(0,84,479,424,1,0,0,O)x.at(0,0)local bT=A((j.rentRate or 7)*13+(j.tp or 0)*7)
for t=#q,1,-1 do
local az=O-(t-1)*X
local af=az-X
for n,f in ipairs(q[t])do
local a=ap+(n-1)*P
local s=bT+t*5+n*3
if aT.power then if f~='nursery'and f~='shop'and f~='books'then dv(a+A(P/2)+(f=='living'and 24 or f=='office'and 22 or 0),af+4,3)end end
if j.cond<5 then local o=a+8+s*7%(P-24);w({o,af+4,o+5,af+12,o+1,af+18,o+7,af+27,o+4,af+34});w({o+5,af+12,o+11,af+15})end
ak[f](a+5,P-9,af+4,az-5,s,cc)if aT.stove and f~='kitchen'and f~='plant'and c.modernTown(g)and P>70 then aR(a+P-17,az-14,11,8,2);w({a+P-17,az-14,a+P-6,az-14,a+P-6,az-6,a+P-17,az-6,a+P-17,az-14})end
local r={}for o=0,A((P-8)/7)do local l=a+4+o*7;for D,u in ipairs({l,az-4,l+3,az-1,l+3,az-4})do r[#r+1]=u end end
w(r)V(a-(n==1 and 2 or 1),af,n==1 and 5 or 3,X)if n==#q[t]then V(a+P-2,af,5,X)end
V(a-2,az-1,P+5,3)if t==#q or n>#q[t+1]then V(a-2,af-1,P+5,4)end
be({a,af,a+P,af,a+P,az,a,az})end
local bo=q[t+1]and#q[t+1]or 0
if t<#q and#q[t]>bo then
local l,m=ap+bo*P+4,ap+#q[t]*P
local r={}for o=0,A((m-l)/8)do local u=l+o*8;for D,i in ipairs({u,af-2,u,af-13,N(m,u+8),af-13,u,af-13,u,af-11,N(m,u+8),af-11,u,af-11,u,af-2})do r[#r+1]=i end end
w(r)end
end
local dH=O-#q*X
if aA then
ai.lit=true
dC(ap,#q[#q]*P,dH,0,bT,j.cond)if aT.garden then for f=0,11 do local a=70+f*31;w({a,O+14,a,O+9,a-4,O+6,a,O+9,a+4,O+6,a,O+9,a,O+5})end;w({60,O+15,420,O+15})end
if aT.garden then F(60,0,46);F(24,0,58)else F(30,0,60);F(54,0,40,true)end
F(452,0,64,true);F(430,0,44,true)if aT.power then w({400,O,400,O-150,402,O-150,402,O,402,O-142,390,O-142,413,O-142});w({413,O-142,440,O-132,479,O-136})end
w({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});w({396,108,401,104,406,108,411,104,416,108});w({424,118,428,115,432,118,436,115,440,118})
else
local b=O-X
for cD=0,4 do
local d=O-cD*X
for f=0,9 do
local a=8+f*47
if d-X>60 then
if(f*3+cD+bT)%4==0 then aR(a+12,d-X+14,24,X-34,3)end
w({a+24,d-20,a+24,d-X+14,a+24,d-X+26,a+12,d-X+26,a+36,d-X+26});w({a+12,d-X+14,a+36,d-X+14,a+36,d-20,a+12,d-20,a+12,d-X+14});w({a+9,d-19,a+39,d-19})
end
end
w({2,d,477,d});w({2,d-3,477,d-3})end
w({2,O,2,84});w({477,O,477,84})end
w({0,O+1,479,O+1});w({0,O+2,479,O+2})x.hatch(0,O+4,479,O+4,470,O+18,-9,O+18,9)return x.tidy(16)end
local function S(j,g)
local k={g,j.cond,c.year,j.tp or 0,j.tenant and 1 or 0}for D,t in ipairs(ai.rooms(j))do k[#k+1]=table.concat(t,',')end
for D,G in ipairs(ai.UP)do k[#k+1]=j.up and j.up[G[1]]and'1'or'0'end
return table.concat(k,';')end
function E.facade(a,b,bh,aA)local a1=c.oy
b=b+a1;c.oy=0
local aE=0
for D,p in ipairs(bh)do aE=I(aE,p)end
local P,a7=N(20,A(80/aE)),N(18,A(46/#bh))if not aA then
c.box(a+8,b-62,68,62);for q=0,3 do for n=0,3 do if not(q==1 and n<#bh+aE-1)then c.box(a+15+n*15,b-56+q*15,8,9)else c.ink(a+15+n*15,b-56+q*15,8,9)end end end
c.oy=a1;return
end
local ap=a+42-A(aE*P/2)for t,p in ipairs(bh)do
c.box(ap,b-t*a7,p*P,a7+1)for n=1,p do if t==1 and n==1 then c.ink(ap+A(P/2)-3,b-a7+5,6,a7-5)else c.ink(ap+(n-1)*P+A(P/2)-3,b-t*a7+5,6,I(4,a7-10))end end
local bo=bh[t+1]or 0
if p>bo then
local l,m,aU=ap+bo*P-3,ap+p*P+3,b-t*a7
local r,ac={},false
for f=0,bo==0 and 12 or 2 do local bd,q=l+f,m-f;if bd>q then break end;if ac then bd,q=q,bd end;ac=not ac;r[#r+1]=bd;r[#r+1]=aU-f;r[#r+1]=q;r[#r+1]=aU-f end
if c.g.polyline then c.g:polyline(r)end
end
end
c.line(a,b,a+84,b)c.oy=a1
end
local function a2(a,b,a9)c.cut(a,b,36,36);c.box(a,b,36,36);c.box(a+1,b+1,34,34);c.ink(a+9,b+16,18,4);c.ink(a+16,b+9,4,18)c.hit(a,b,36,36,a9,'+')end
function E.screen(j,g)local q,aE,P,X,ap,aA=cI(j)local r,k=c.person,U.Cities()[g]
if E.h~=j then E.h,E.f,E.c,E.up,E.pick,E.add=j,1,1,nil,false,nil end
E.f=aV(E.f,1,#q);E.c=aV(E.c,1,#q[E.f])c.header(c.Market.homeName(j),U.title(k)..h('qBHUV')..j.cond..h('/10qÏ= ')..ai.total(j)..(aA and h('  12')or''))
local f=S(j,g)if not bu or bu.k~=f then bu={k=f,out=b2(j,g)}end
local a1=c.oy
c.oy=0
x.show(bu.out)for t,dD in ipairs(q)do for n in ipairs(dD)do
local a,b=ap+(n-1)*P,O-t*X
if not E.up and not E.add and t==E.f and n==E.c then for o=3,5 do c.box(a+o,b+o,P-2*o,X-2*o)end end
c.hit(a,b,P,X,function()E.f,E.c,E.up,E.add,E.pick=t,n,nil,nil,false end,'room '..t..':'..n)end end
if aA then for t=1,#q+1 do if ai.canAdd(j,t)then
local p=q[t]and#q[t]or 0
local a,b=ap+p*P+(t==1 and 8 or A(P/2)-18),O-t*X+A(X/2)-18
if t==#q+1 then a,b=ap-46>4 and ap-46 or 6,I(88,O-#q*X-38)elseif t==1 then a=N(438,a)end
a2(a,b,function()E.add,E.up,E.pick=t,nil,false end)end end end
c.oy=a1
if E.pick then
local T=0
for D,B in ipairs(ai.ROOMS)do if aA or not B[7]then
T=T+1
local a,b=8+(T-1)%2*234,412+A((T-1)/2)*39
c.btn(a,b,230,37,ab(B[2])..' ¬∑ $'..B[3],function()if ai.setRoom(j,E.f,E.c,B[1])then E.pick=false end end)end end
c.bottom(c.go('estate'));return
end
local p=0
for D,G in ipairs(ai.UP)do
if aA or G[1]~='garden'then
local a,b=8+p%4*117,412+A(p/4)*40
local du=j.up and j.up[G[1]]local bQ=({stove=h('–¢'),garden=h('˜'),furn=h('–ú'),power=h('˜'),pipes=h('ˆ')})[G[1]]c.box(a,b,113,37);if E.up==G[1]then c.box(a+1,b+1,111,35);c.box(a+2,b+2,109,33)end
c.text(a+4,b+8,bQ..(du and' ‚óè'or' $'..G[3]),105,17,true)c.hit(a,b,113,37,function()E.up,E.add=G[1],nil end,bQ)p=p+1
end
end
local b=p>4 and 498 or 460
if E.add and ai.canAdd(j,E.add)then
local n=ai.addCost(g,E.add)c.bold(16,b,E.add==#q+1 and h('˘ —ç')or E.add==1 and h('¿+NEMB√ÿ')or h('˝=&^ﬂ&V')..E.add,448,21)
c.wrap(h('˛B&O^RŸÏ=d*“,w 12G–ßHA«dOWroQH.'),b+27,444,21,2)c.btn(8,b+76,464,56,h('tNEŒÏ=q ')..c.dollars(n),function()
local t=E.add
if ai.addRoom(j,g,t)then E.f,E.c,E.add=t,#j.r[t],nil end
end)elseif E.up then
local G
for D,al in ipairs(ai.UP)do if al[1]==E.up then G=al end end
c.bold(16,b,ai.upName(G,g),448,21)c.wrap(c.upper(ab(G[4]))..(G[5]and c.year<G[5]and h('GtÀhA ')..G[5]..h(' ')or'')..'.',b+27,444,21,2)
if j.up and j.up[G[1]]then c.text(16,b+90,h('–£ .'),448,19)else c.btn(8,b+76,464,56,h('¿ ¬∑ $')..G[3],function()ai.buildKey(G[1])end)end
else
local bb=q[E.f][E.c]local B
for D,al in ipairs(ai.ROOMS)do if al[1]==bb then B=al end end
c.bold(16,b,ai.roomName(bb)..(#q>1 and h(' ¬∑ —ç ')..E.f or''),448,21)c.wrap(B and c.upper(ab(B[4]))..'.'or h('ÒBeLAfEBÁIYG–†oWH ÕudO.'),b+27,444,21,2)
local cB=bb=='work'and not j.tenant and j==Z.ownedHome[g]c.btn(8,b+76,cB and 228 or 464,56,B and h('˜UF^=‡U')or h('–ßH ÕudO?'),function()E.pick=true end)if cB then c.btn(244,b+76,228,56,h('ˆPp”√Hq 3…'),ai.evening)end
local cH=ai.roomIncome(j,k)c.text(16,b+142,cH>0 and h('˝=QB[‡ÈTh $')..cH..h('  ı.')or aA and h('ˇ +  :  .')or h('˝@÷ƒ”+F«*:pBoTBf.'),448,17)
end
c.bottom(c.go('estate'))end
E.pen={frame=K,solid=V,shade=aR,rows=cg,ball=a6,ring=a3,person=aZ,window=co,plus=a2,DRAW=ak}L.reg('house',{reset=function()bu=nil;E.h=nil end})
end
