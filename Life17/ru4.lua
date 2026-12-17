return function()
local j=L17
do
local b=j.V
local H=b.Iso
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local ak=b.roll
local y=b.World
local aB,b7,cv,bt,aU,al,aq,dm,i=H.walls,H.flat,H.gable,H.hip,H.round,H.tree,H.line,H.cover,H.P
local bP=6
local bO,b1,dW,b4,c7,dX=40,30,240,130,526,165
local aT={tall={},cache=nil}b.TownArt=aT
local function bG(ab,s,l,G,t,z,fw,dy)cv(ab,s,ab+l,s+G,t,z,fw);aB(ab,s,ab+l,s+G,0,t,{nl=dy or 2,wh=4})end
local function aJ(ae,bx,ai,aS,t,fX,dy,l)b7(ae,bx,ai,aS,t);aB(ae,bx,ai,aS,0,t,{nl=dy,fl=fX,w=l or 2})end
local function fC(ae,aS,ai,eY,dR,p)local o={}for e=0,p-1 do
local ab=ae+(ai-ae)*(e+0.5)/p
local a,c=i(ab,aS,0)for r=0,2 do local m,q=c-eY,c-dR;if r%2==1 then m,q=q,m end;o[#o+1]=a-1+r;o[#o+1]=m;o[#o+1]=a-1+r;o[#o+1]=q end
if e<p-1 then local by,bA=i(ae+(ai-ae)*(e+1.5)/p,aS,0);o[#o+1]=a+1;o[#o+1]=c-dR;o[#o+1]=by-1;o[#o+1]=bA-dR;o[#o+1]=by-1;o[#o+1]=bA-eY end
end
H.path(o)end
local function dL(ae,bx,ai,aS,t,z,p)cv(ae,bx,ai,aS,t,z,'v',3)fC(ae+0.02,aS,ai-0.02,1,t-1,p)aB(ae,bx,ai,aS,0,t,{})aq({ae-0.04,aS+0.05,0,ai+0.04,aS+0.05,0,ai+0.04,bx,0})end
local function cO(ae,bx,ai,aS)local o={}
local function eK(m,q,g,G,p)for e=0,p do local r=e/p;local ab,s=m+(g-m)*r,q+(G-q)*r;for J,a0 in ipairs({3,5,0,3})do o[#o+1]=ab;o[#o+1]=s;o[#o+1]=a0 end end end
eK(ae,aS,ai,aS,7);eK(ai,aS,ai,bx,7)aq(o)end
local function dg(ae,bx,ai,aS,p)local o={}for e=0,p do local ab=ae+(ai-ae)*e/p;local m,q=bx,aS;if e%2==1 then m,q=q,m end;for J,l in ipairs({ab,m,0,ab,q,0})do o[#o+1]=l end end
aq(o)end
local function eD(s)local o={}for e=0,10 do local ab=e/10;for J,l in ipairs({ab,s-0.03,0,ab,s+0.07,0,ab,s+0.04,0,B(1,ab+0.1),s+0.04,0,B(1,ab+0.1),s,0,ab,s,0,ab,s-0.03,0})do o[#o+1]=l end end
aq(o)end
local function bY(ae,ai,s,t,ck)b7(ae,s-0.05,ai,s+0.05,t,0);aB(ae,s-0.05,ai,s+0.05,1,t,{nl=ck,wh=3,dark=2})end
local function ea(ae,ai,s,a0)local o={}for e=0,6 do local ab=ae+(ai-ae)*e/6;for J,l in ipairs(e%2==0 and{ab,s,a0,ab,s+0.1,a0-4}or{ab,s+0.1,a0-4,ab,s,a0})do o[#o+1]=l end end
for J,l in ipairs({ai,s+0.1,a0-4,ae,s+0.1,a0-4,ae,s,a0,ai,s,a0})do o[#o+1]=l end
aq(o);dm({ae,s,a0,ai,s,a0,ai,s+0.1,a0-4,ae,s+0.1,a0-4})
end
local function cq(ab,s,t)local a,c=i(ab,s,0)local o={}for r=0,3 do local m,q=c+r*0.6,c+r*0.6-t;if r%2==1 then m,q=q,m end;o[#o+1]=a+r;o[#o+1]=m;o[#o+1]=a+r;o[#o+1]=q end
H.path(o)end
local function dk()local m,q={i(0.1,0.9,4)},{i(0.9,0.9,20)}for r=0,1 do H.path({m[1],m[2]-r,q[1],q[2]-r});local g,G={i(0.1,0.9,22)},{i(0.9,0.9,2)};H.path({g[1],g[2]-r,G[1],G[2]-r})end
end
local ag={}ag[1]=function(w)al(0.86,0.86,13);al(0.62,0.92,12)H.flag(0.5,0.4,24,14);bt(0.14,0.2,0.86,0.58,17,8);cq(0.5,0.58,7);aB(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
ag[2]=function()H.flag(0.42,0.42,40,10);aU(0.42,0.42,9,9,20,29,'dome')
dL(0.3,0.5,0.56,0.8,15,7,4)aJ(0.1,0.16,0.88,0.6,18,2,8);al(0.85,0.85,13);al(0.1,0.9,12);return 46
end
ag[3]=function()H.redcross(0.42,0.34,46,13)aJ(0.52,0.54,0.88,0.84,13,1,3);aJ(0.14,0.16,0.74,0.54,36,4,6);H.car(0.3,0.8,true);al(0.12,0.78,11);return 56
end
ag[22]=function()H.redcross(0.4,0.4,30,11);aJ(0.16,0.2,0.7,0.62,21,2,5);al(0.84,0.7,15);al(0.8,0.88,12);al(0.4,0.86,10);return 40 end
ag[23]=function()bG(0.12,0.18,0.6,0.36,15,10,'u',5);al(0.84,0.36,15);al(0.86,0.66,14);aq({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});cO(0.08,0.1,0.94,0.92);return 34 end
ag[4]=function()H.car(0.5,0.88,true);H.flag(0.36,0.36,24,13)b7(0.16,0.18,0.76,0.66,22);cq(0.46,0.66,8)aB(0.16,0.18,0.76,0.66,18,22,{dark=1});aB(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
ag[5]=function()b7(0.14,0.56,0.86,0.8,11,0);bY(0.2,0.5,0.7,7,5);bY(0.55,0.85,0.7,7,5)
aq({0.16,0.8,0,0.16,0.8,11});aq({0.5,0.8,0,0.5,0.8,11});aq({0.84,0.8,0,0.84,0.8,11})aJ(0.14,0.16,0.6,0.4,14,1,5,3);al(0.8,0.28,14);return 24
end
ag[6]=function()bY(0.02,0.3,0.84,9,4);bY(0.34,0.62,0.84,9,4);bY(0.66,0.9,0.84,10,2);eD(0.84)
local a,c=i(0.5,0.56,33)bt(0.4,0.36,0.6,0.56,40,12);H.path({a-6,c-6,a-2,c-5,a-2,c,a-6,c-1,a-6,c-6,a-4,c-3,a-3,c-4});aB(0.4,0.36,0.6,0.56,14,40,{})bt(0.08,0.28,0.92,0.58,14,8);aB(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
ag[7]=function()bY(0.3,0.62,0.8,8,0);bY(0.64,0.86,0.8,12,1);eD(0.8);bG(0.12,0.14,0.34,0.46,13,8,'v',1);bG(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
ag[8]=function()for e=2,0,-1 do aJ(0.12+e*0.26,0.7,0.34+e*0.26,0.84,8+(e%2)*8,1+e%2,0)end
aq({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});aq({0.55,0.6,34,0.55,0.6,18})
bG(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
ag[9]=function(w)for e=0,5 do local m=e*1.05+0.5;if math.sin(m)+math.cos(m)>0 then al(0.5+0.38*math.cos(m),0.5+0.38*math.sin(m),8)end end
if w%2==0 then
local a,c=i(0.5,0.5,34);H.path({a,c-13,a-2,c-11,a-2,c-8,a+2,c-8,a+2,c-11,a,c-13,a,c-8,a-4,c-5,a+6,c-9,a-4,c-5,a-2,c,a+2,c,a+3,c-7});aU(0.5,0.5,3,3,8,34)
else aU(0.5,0.5,4,1,8,44)end
aJ(0.4,0.4,0.6,0.6,8,1,0);H.disc(0.5,0.5,17);H.disc(0.5,0.5,24)for e=0,5 do local m=e*1.05+0.5;if math.sin(m)+math.cos(m)<=0 then al(0.5+0.38*math.cos(m),0.5+0.38*math.sin(m),8)end end
return 46
end
ag[10]=function()
local a,c=i(0.44,0.68,13);H.path({a-7,c-4,a+5,c+3,a+5,c-5,a-7,c-12,a-7,c-4,a-7,c-12,a-1,c-3,a+5,c-5})bt(0.16,0.22,0.74,0.66,20,9);aB(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});al(0.86,0.56,14);al(0.6,0.88,11);return 36
end
ag[20]=function(w,gF)local t=gF>=1950 and 52 or 34;aJ(0.24,0.22,0.68,0.64,t,F(t/7),5);aJ(0.16,0.2,0.86,0.8,8,1,7);return t+6 end
ag[11]=function()bt(0.66,0.24,0.84,0.42,42,9);aB(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})b7(0.12,0.26,0.64,0.68,17);for e=0,2 do local ae,ai=0.16+e*0.16,0.27+e*0.16;aq({ae,0.68,0,ae,0.68,11,ai,0.68,11,ai,0.68,0,ae,0.68,4,ai,0.68,4,ai,0.68,8,ae,0.68,8})end
aB(0.12,0.26,0.64,0.68,0,17,{});H.car(0.46,0.88,true);return 54
end
ag[12]=function()dL(0.2,0.14,0.8,0.7,19,12,6);al(0.12,0.88,11);al(0.9,0.82,12);return 38 end
ag[13]=function(w,J,J,dH)if not dH then H.smoke(0.2,0.2,60,8);H.smoke(0.4,0.2,50,7)end
aU(0.86,0.72,6,6,0,12,'dome')for e=3,0,-1 do
local ae,ai=0.08+e*0.17,0.25+e*0.17
aq({ae,0.84,14,ae,0.84,23,ai,0.84,14,ai,0.38,14,ae,0.38,23,ae,0.84,23})local m,q={i(ae,0.84,23)},{i(ae,0.38,23)};local g,G={i(ai,0.38,14)},{i(ai,0.84,14)}H.hatch(m[1],m[2],q[1],q[2],g[1],g[2],G[1],G[2],4);dm({ae,0.84,14,ae,0.84,23,ae,0.38,23,ai,0.38,14,ai,0.84,14})
end
aB(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aU(0.2,0.2,4,3,0,60);aU(0.4,0.2,4,3,0,50);cO(0.04,0.04,0.96,0.95);return 62
end
ag[14]=function()local a,c=i(0.56,0.7,0)H.path({a-20,c-12,a-22,c-20,a-18,c-19,a-13,c-12,a+12,c+3,a+16,c+7,a+10,c+7,a-18,c-9,a-20,c-12})
H.path({a-2,c-5,a+12,c-15,a+17,c-14,a+6,c-1});H.path({a-5,c-2,a-16,c+8,a-11,c+9,a+4,c+3,a-6,c-2,a-15,c+8})H.mark({a-22,c-20,a-18,c-19,a-13,c-12,a+16,c+7,a+10,c+7,a-18,c-9});H.mark({a-2,c-5,a+12,c-15,a+17,c-14,a+6,c-1});H.mark({a-5,c-2,a-16,c+8,a-11,c+9,a+4,c+3})
aq({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for e=0,4 do aq({0.05+e*0.2,0.73,0,0.15+e*0.2,0.73,0})end
bG(0.14,0.1,0.42,0.34,10,10,'v',0);aU(0.78,0.26,3,3,0,22);return 30
end
ag[15]=function(J,J,J,dH)if not dH then H.smoke(0.74,0.6,38,9)end
aU(0.74,0.64,14,9,0,36);aU(0.3,0.72,14,9,0,34)aJ(0.16,0.14,0.7,0.4,20,2,6);aU(0.84,0.2,3,2,0,54);return 56
end
ag[16]=function()aU(0.48,0.48,11,13,26,40,'cone')aq({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aU(0.48,0.48,3,3,0,26)
bG(0.1,0.16,0.26,0.24,8,6,'u',1);al(0.84,0.82,12);al(0.14,0.82,13);return 68
end
ag[17]=function()for J,g in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local a,c=i(g[1],g[2],5);H.path({a-13,c,a+13,c,a,c-8,a,c+8});aU(g[1],g[2],15,15,0,5)end;bG(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
ag[18]=function(w)for J,g in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local a,c=i(g[1],g[2],0);local z=g[3]local o={a-z,c,a-z*0.6,c-z*0.5,a-z*0.3,c-z*0.45,a,c-z*0.8,a+z*0.3,c-z*0.55,a+z*0.7,c-z*0.4,a+z,c,a-z,c}H.path(o);for e=0,4 do local m=a-z*0.6+e*z*0.3;H.path({m,c-2-e%3*2,m+4,c-4-e%2*2,m+3,c-1})end
H.mark(o)end
return 18
end
ag[19]=function(w)local t=w%3==0 and 24 or 15
ea(0.18,0.68,0.64,11)if t>20 then b7(0.16,0.22,0.7,0.64,t)else bt(0.16,0.22,0.7,0.64,t,8)end
if t>20 then aB(0.16,0.22,0.7,0.64,12,t,{nl=5,wh=5})end
aB(0.16,0.22,0.7,0.64,0,B(t,12),{nl=3,w=5,wh=4});if t<=20 then aB(0.16,0.22,0.7,0.64,12,t,{})end
al(0.86,0.5,12);al(0.5,0.9,10);return t+10
end
ag[21]=function()for J,g in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do cv(g[1],g[2],g[1]+0.32,g[2]+0.24,8,6,'u',2);aq({g[1],g[2]+0.24,0,g[1],g[2]+0.24,8});aq({g[1]+0.32,g[2]+0.24,0,g[1]+0.32,g[2]+0.24,8});aJ(g[1]+0.03,g[2]+0.05,g[1]+0.29,g[2]+0.2,4,1,0)end
return 22
end
ag.hall=function(w)H.flag(0.46,0.5,70,12);bt(0.37,0.42,0.57,0.62,46,24,2)local a,c=i(0.47,0.62,38);H.path({a-3,c-3,a+3,c,a+3,c+5,a-3,c+2,a-3,c-3,a,c+1,a+1,c-2})aB(0.37,0.42,0.57,0.62,10,46,{});bt(0.1,0.2,0.88,0.6,20,9)aB(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});al(0.14,0.86,11);al(0.86,0.84,12);return 82
end
ag.flat=function(w)aJ(0.18,0.22,0.82,0.54,60,9,7);al(0.3,0.8,12);al(0.7,0.82,13);H.car(0.5,0.94,w%2==0);return 62 end
ag.bc=function(w)aJ(0.3,0.24,0.66,0.58,76,12,6,3);aJ(0.16,0.18,0.86,0.76,9,1,8);aq({0.48,0.4,76,0.48,0.4,92});H.car(0.5,0.94,w%2==0);return 92 end
ag.sq=function()for e=0,3 do local m=0.8+e*1.57;al(0.5+0.36*math.cos(m),0.5+0.36*math.sin(m),12)end;H.disc(0.5,0.5,9);H.disc(0.5,0.5,19);return 24 end
ag.bank=function()dL(0.22,0.2,0.78,0.72,22,10,5);H.car(0.5,0.92,true);return 40 end
ag.club=function(w)local m,q={i(0.2,0.62,22)},{i(0.66,0.62,22)}H.path({m[1],m[2],q[1],q[2],q[1],q[2]-9,m[1],m[2]-9,m[1],m[2],m[1]+3,m[2]-3,m[1]+6,m[2]-4,q[1]-5,q[2]-7,q[1]-3,q[2]-3});H.mark({m[1],m[2],q[1],q[2],q[1],q[2]-9,m[1],m[2]-9})
aJ(0.14,0.2,0.74,0.64,18,1,0);cq(0.42,0.64,9);al(0.88,0.7,13);return 34
end
ag.church=function(w)al(0.86,0.86,14);al(0.9,0.5,13)if w%2==0 then H.cross(0.3,0.66,56,11);aU(0.3,0.66,8,8,34,46,'dome')else H.cross(0.3,0.66,66,10);bt(0.2,0.56,0.4,0.76,38,28,2)end
aB(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});cv(0.34,0.2,0.7,0.72,17,14,'v',3);aB(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
ag.park=function(w)for J,g in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do al(g[1],g[2],g[3])end
local a,c=i(0.52,0.56,0);H.path({a-6,c-2,a-1,c-2,a+4,c,a+9,c});H.path({a-10,c+2,a-4,c+3})H.disc(0.52,0.56,15,true);H.disc(0.52,0.56,18)for J,g in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do al(g[1],g[2],g[3])end
return 26
end
local function fQ(...)return(j.F[4040]or j.cold(4040,function()return H,dg,bG,cO,aJ,al end))(...)end
local function gC(w,gt)
local a4={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for e,g in ipairs(a4)do if not(gt and(e+w)%2==0 or H.lod>0 and e%3==2)then al(g[1],g[2],15+(w*7+e*5)%7,(w+e*3)%5<3)end end
return 26
end
local function fS(w)local t=w%3
if t==0 then dg(0.1,0.1,0.9,0.9,9)elseif t==1 then local o={};for e=0,9 do local s=0.1+e*0.09;local m,q=0.1,0.9;if e%2==1 then m,q=q,m end;for J,l in ipairs({m,s,0,q,s,0})do o[#o+1]=l end end;aq(o)else for e=0,2 do for r=0,2 do if(e+r)%2==0 then aU(0.22+e*0.28,0.22+r*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function gh(...)return(j.F[4041]or j.cold(4041,function()return H,i,dm,aq end))(...)end
local function eU(w)for e=0,3 do local a,c=i(0.25+(e*37+w*13)%50/100,0.25+(e*23+w*29)%55/100,0);H.path({a-4,c-4,a-1,c,a-1,c-6,a,c,a+3,c-5})end;return 6 end
local function gA(w)for e=0,2 do local a,c=i(0.3+e*0.2,0.7-e*0.22+(w+e)%3*0.1,0);H.path({a-12,c,a-7,c-2,a-2,c,a+3,c-2,a+8,c})end;return 2 end
local function gD()aq({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});aq({0.3,0.3,55,0.3,0.3,34})
aB(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for e=0,4 do aq({0.2+e*0.12,0.66,16,0.2+e*0.12,0.66,30})end
aq({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});aq({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local a,c=i(0.46,0.86,0);H.path({a-9,c,a-3,c-5,a+3,c-5,a+9,c,a-9,c});return 60
end
local function ga(...)return(j.F[4042]or j.cold(4042,function()return b,dg,bt,x,B,aJ,al,aB end))(...)end
aT.KIND=ag
local function fP(...)return(j.F[4043]or j.cold(4043,function()return H,ag,i,b,ea,dk,aU,fQ,cO,fS,cv,aq,x,ga,ak,gh,aJ,al,aB,eU,gC,gD end))(...)end
local function gc(k,o,G,R,D)local w=ak(k*53+G*400+(R+9)*20+D+9,843,1000)if G==3 and D-R>=6 or G~=3 and(o.class or 1)<=2 and o.river and D-R>=8 then return gA(w)end
if w%3==0 then eU(w)end
end
local e6={[3]=1,[6]=1,hall=1}local function b5(...)return(j.F[4044]or j.cold(4044,function()return c7,dW,dX,bO,b1,H,bP,b4,fP,aq,x,B,gc end))(...)end
function aT.draw(k,G,cC)local g=aT.cache
if not g or g.plan~=cC or g.d~=G or g.cid~=k then
local o=y.Cities()[k]
local aa,c1
for dw=0,3 do H.lod=dw;aa,c1=b5(k,o,G,cC);if#aa<=800 then break end end
H.lod=0
g={plan=cC,d=G,cid=k,out=aa,tall=c1}aT.cache=g
end
H.show(g.out)return g
end
function aT.spot(p)local R,D=(p-1)%bP,F((p-1)/bP);return dW+(R-D)*bO,dX+(R+D+1)*b1 end
function aT.touch(a,c)local c1=aT.cache and aT.cache.tall or{}for bo=2*bP-2,0,-1 do
for R=x(0,bo-bP+1),B(bP-1,bo)do
local p=(bo-R)*bP+R+1
local fD,eg=aT.spot(p)local cN=math.abs(a-fD)if cN<=bO and c<=eg+b1*(1-cN/bO)and c>=eg-x((c1[p]or 0)*(cN<bO*0.62 and 1 or 0),b1*(1-cN/bO))then return p end
end
end
end
function aT.pick(...)return(j.F[4045]or j.cold(4045,function()return aT,bO,b1,b4,b,F,x end))(...)end
function aT.label(p,w,aQ)
local a,c=aT.spot(p)local l=15+F(utf8.len(w)*9.6)local cV,cc=Z(a-F(l/2),2,478-l),c+b1-15
if cc+20>c7 then cc=c7-20 end
b.cut(cV,cc,l,19);b.box(cV,cc,l,19)if aQ then b.ink(cV,cc,4,19)end
b.text(cV+(aQ and 5 or 2),cc,w,l-(aQ and 6 or 4),16,true)end
function aT.named(u,fW)return e6[u.t=='obj'and u.k or u.t]and fW end
j.reg('townart',{reset=function()aT.cache=nil end})
end
do
local b=j.V
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local h,ak=b.L,b.roll
local y,an,aL,af=b.World,b.Civic,b.Items,b.Town
local function Q(s)return h(s[1],s[2])end
local function L()return b.elapsed or 0 end
local function aZ(p)return-F(-p)end
local function K(p)return b.Scene.dice(p)end
local P={gone={},job=nil,dir=nil}b.Works=P
local function et(k)return b.Politics.mayorCid==k end
local function aQ(k)local z=af.own[k];if not z then z={};af.own[k]=z end;return z end
function P.wage(k)return Z(O((an.meanWeeklyWage(y.Cities()[k])or 30)*0.75),14,50)end
local c8={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}P.MAN=c8
function P.razeMan(u)local e=u.t=='obj'and u.k or u.t=='own'and(u.o.k=='m'and(tonumber(u.o.s)or u.o.s)or u.o.k=='lot'and(u.o.bk or u.o.b)or u.o.k)or u.t
if e=='house'then return 8+F((u.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[e]or x(4,aZ((c8[e]or 16)/2))
end
function P.buildMat(k,bV)return O(bV*P.wage(k)*0.4)end
function P.razeMat(k,bV)return O(bV*P.wage(k)*0.1)end
function P.big(ap)if ap.pay=='city'then return nil end
if b.Block.large(ap)then return 4 end
local n=ap.fid and P.firm(ap.fid)or not ap.fid and ap.a=='build'and(ap.key=='shop'or ap.key=='store')and af.firmNear(ap.cid,ap.i)
return n and b.Biz.size(n)or 1
end
function P.k(ap)return P.big(ap)or b.Politics.k(ap.cid)end
local function ev(p)local w=1;while p/w>=1000 do w=w*10 end;return O(p/w)*w end
function P.usual(k,ap)local p=ap.mw*P.wage(k)*1.25+ap.mat;return ap.pay=='city'and ev(p*b.Politics.k(k))or O(p)end
function P.plan(...)return(j.F[4046]or j.cold(4046,function()return c8,P,af,b,aZ,x,O end))(...)end
function P.comp(k,R)return O(B(af.landPrice(k,R)or 60,(aL.homePrice(y.Cities()[k])or 400)*2)*0.6)end
local e2={{{'–êSI˚–†dN¸'},{'–ë ˛'},{'–ê ˚–ê¸'},{'–ë  ¿'},{'˝ÿC ^^qˇ¡ ~o'}},
{{'˛uiB–õoL'},{'–¢Vzˇ√E˚–£HU¸'},{'˜HMSI–ìi'},{'˛ ˚˛¸'},{'–úDLBıL'}},{{'–¢√ ˚–úuYM¸'},{'˛^& ˚˛Y”¸'},{'˝ ı ˝'},{'˙ˇ√E˚¿HÃ¸'},{'–òUL]CˆE˙V'}},
}function P.offers(...)return(j.F[4047]or j.cold(4047,function()return e2,P,aZ,F,x,B,ev,L,ak,O end))(...)end
local function bJ(u,k)if u.py=='c'then local J,gx=b.Politics.ensureCityGov(k);return gx end
local n=P.firm(u.f)return b.person.cash+(n and x(0,n.cash)or 0)
end
local function dB(u,k,p)if u.py=='c'then b.Politics.treasury[k]=b.Politics.treasury[k]-p
else local n=P.firm(u.f);if n then b.Biz.payFrom(n,p)else b.person.cash=b.person.cash-p end end
end
function P.firm(bu)for p,n in ipairs(b.Biz and b.Biz.firms or{})do if n.id==bu then return n,p end end end
function P.away(n)local p=0
for J,u in pairs(af.own[n.cid]or{})do if u.w and u.cw and u.cw.f==n.id then p=p+u.cw.n end end
if n.b and n.b.cw then p=p+n.b.cw.n end
return B(p,n.workers or 0)end
function P.hands(k)local a3,bT
for J,n in ipairs(b.Biz and b.Biz.firms or{})do
if n.cid==k and not n.illegal and n.cond>0 then local p=(n.workers or 0)-P.away(n);if p>(bT or 0)then a3,bT=n,p end end
end
return a3,bT or 0
end
local d3=0.75
function P.crewWeeks(bV,p)return x(1,aZ(bV/(p*d3)))end
function P.crew(k,R,G)local u=aQ(k)[R]
if not u or not u.cw then return false end
local n=P.firm(u.cw.f)if not n or G>0 and(n.workers or 0)-P.away(n)<G then return false,h('˜y~Œ ORN.')end
if u.cw.n+G<0 then return false end
return j.tx(function()u.cw.n=u.cw.n+G;if u.cw.n>0 then u.w=P.crewWeeks(u.mw,u.cw.n)end;return true end)
end
function P.gains(k,e)local p=0
for J,u in pairs(af.own[k]or{})do if u.k=='m'and not u.w and u.s==tostring(e)then p=p+1 end end
local d=y.Cities()[k].services[e]return p,p*(d and not d.built and x(1,O(d.count/5))or 1)end
function P.loss(k,e)local o=y.Cities()[k]
local d=o.services and o.services[e]local bd,bs,dE=0,P.gains(k,e)for ah,s in pairs(P.gone[k]or{})do if s and tonumber(ah:match('^(%d+):'))==e then bd=bd+1 end end
local b8=d and not d.built and(bd>0 and af.plan(k).shown[e]or B(5,d.count))or 0
return bd>0 and Z((bd-bs)/x(1,b8),0,1)or 0,bd,bs,b8,dE
end
function P.lacks(k,e)return P.loss(k,e)>=1 end
local dS={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function P.anger(...)return(j.F[4048]or j.cold(4048,function()return dS,an,P,af,y,F,x,O end))(...)end
function P.mood(k)local p=0
for e,m in pairs(dS)do local w=P.loss(k,e);if w>0 then p=p-m[2]*w end end
return p
end
function P.social(k,R)local G=y.Cities()[k].d
local eB=x(1,G.pop)return 2+O(G.poor/eB*22),O((G.rich+G.middle*0.25)/eB*(R<=36 and 26 or 12))
end
function P.can(k,R,m)local u=af.plan(k)[R]if not et(k)then return false end
if u.t=='obj'then
if an.private(u.k)then if b.Power.dirty()and m~='close'and m~='move'then return true end;return false,h('–≠wD]CSG–ìe œE√A…ÊN.')end
if u.k>=5 and u.k<=8 or u.k==14 then return false,h('˜◊˘AA—çHH*z=Q DOFB…e.')end
return true
end
if m=='raze'and u.t=='house'then
local J,J,fu=b.Politics.ensureCityGov(k)
if(u.c or 5)>2 and fu<50 then return false,h('˜VNRCÍDW]÷CZ¡FKÌ~yUC&C50%.')end
return true
end
if u.t=='own'then return u.o.k=='m'and not u.o.w end
return m=='raze'and(u.t=='park'or u.t=='church'or u.t=='ruin'or u.t=='wood'or u.t=='field')
end
local function cy(u)return u.t=='obj'and u.k..':'..u.u or(u.t=='park'or u.t=='church')and u.t..':1'or nil end
local function cZ(k,ah,s)P.gone[k]=P.gone[k]or{};P.gone[k][ah]=s;if not next(P.gone[k])then P.gone[k]=nil end end
function P.drop(k,u)local e=cy(u);if e then cZ(k,e,'x')end end
function P.close(...)return(j.F[4049]or j.cold(4049,function()return j,an,h,P,af,b,cy,L,cZ end))(...)end
function P.start(...)return(j.F[4050]or j.cold(4050,function()return j,an,aL,h,P,Q,af,b,aZ,F,cy,x,B,aQ,dB,bJ,cZ end))(...)end
function P.homeAt(k,R)local bT,p={},0
for J,t in ipairs(aL.props(k))do if t.at==R then return t elseif not(t.at and aQ(k)[t.at]and aQ(k)[t.at].k=='home')then bT[#bT+1]=t end end
for D=1,R do local a=aQ(k)[D];if a and a.k=='home'and not a.w then local cR;for J,t in ipairs(aL.props(k))do if t.at==D then cR=true end end;if not cR then p=p+1 end end end
return bT[p]end
function P.tick(k,u,ac)if not u.mw then u.w=u.w-1;return u.w<=0 end
local eW=u.k=='raze'and h('˜')or af.ownName(u)local function _(w,aR)b.log(h('˜'),eW..': '..w);if aR and ac and not ac.stopReason then ac.stopReason=eW..': '..w end end
if u.cw then
local n=P.firm(u.cw.f)local p=n and B(u.cw.n,n.workers or 0)or 0
u.cw.n=p
if p<=0 then return false end
u.mw=x(0,u.mw-p*d3)if u.mw<=0 then return true end
u.w=P.crewWeeks(u.mw,p)return false
end
local g=u.ct
if not g then return false end
if not g.g then
g.g=1
if K(1000)<=g.s*10 then
_(g.n..h(' p’A√C  ^G–òˇMC≈.'),true)u.ct,u.st=nil,1
return false
end
end
local cM=B(g.q,g.r)if cM>0 then
if bJ(u,k)<cM then
if not g.w then g.w=1;_(h('Q÷tFOXBDM.'),true)end
return false
end
g.w=nil;dB(u,k,cM);g.r=g.r-cM
end
u.mw=x(0,u.mw-g.p)if u.mw>0 then
if not g.l and u.mw<=g.p and K(100)<=g.e then
if g.r>0 then dB(u,k,B(g.r,x(0,bJ(u,k))))end
_(g.n..h('fsuZA∆+Sˆ OCHT.'))
return true
end
u.w=x(1,aZ(u.mw/g.p))return false
end
if not g.l and K(100)<=g.d then
g.l=1
local p=K(x(1,aZ(g.t/2)))u.mw=p*g.p;u.w=p
_(g.n..h('RCSG–ïˇ¡R+Sf')..p..'.',true)return false
end
return true
end
function P.cleared(k,R,u)
if u.b=='wood'and u.to=='lot'then b.person.cash=b.person.cash+6 end
aQ(k)[R]=u.to=='clear'and{k='clear'}or{k='lot',c=u.c}end
function P.moved(k,u)local R=u.mv
local ey=af.plan(k)[R]local ah=ey and cy(ey)if ah then cZ(k,ah,'x')end
local p=x(4,B(8,u.rw or 8))
aQ(k)[R]={k='raze',to='clear',py='c',mw=u.rw or 8,w=aZ((u.rw or 8)/p),ct={n=h('–¢CCDHMS'),p=p,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}u.mv,u.rw=nil,nil
end
local function dj(o,G)local k=o.id
if o.ghost or not k then return end
local bj,a6,bk=0,0,0
local bI={}for ah,s in pairs(P.gone[k]or{})do local e=tonumber(ah:match('^(%d+):'));if e then if not an.private(e)then bI[e]=true end elseif ah=='park:1'and s then bk=bk-1 end end
for J,u in pairs(af.own[k]or{})do
if u.k=='m'and not u.w then
local e=tonumber(u.s)
if e and not an.private(e)then bI[e]=true elseif u.s=='park'then bk=bk+1 end
end
end
for e in pairs(bI)do
local au,bd,bs,b8,dE=P.loss(k,e)if bs>0 and not o.services[e]then an.newService(o,e)end
local d=o.services[e]if d then
if d.built then an.setOpen(o,e,bs)else an.setOpen(o,e,(bd>=b8 and 0 or aZ(d.open*(1-bd/b8)))+dE)end
end
local bv=x(0,bs-bd)if e==3 then bj=bj+bv*(b8==0 and 3 or 1)-au*4 elseif e==22 then bj=bj+bv-au
elseif e==4 or e==11 then a6=a6+bv-au*(e==4 and 3 or 2)elseif e==15 then bj=bj-au;a6=a6-au*2
elseif e==16 then bk=bk+bv-au*3;bj=bj-au
elseif e==17 or e==18 then bk=bk+bv-au*(e==17 and 4 or 3)end
end
for ah,bl in pairs(af.fix[k]or{})do
if L()-bl<360 then
local e=tonumber(ah:match('^%d+'))if e==3 or e==22 then bj=bj+0.5 elseif e==4 or e==11 then a6=a6+0.5 elseif e>=15 and e<=18 then bk=bk+0.5 end
end
end
if next(bI)then af.touch()end
local function bQ(n,p)if p~=0 then G[n]=Z((G[n]or 5)+F(B(3,p)+0.5),0,10)end end
bQ('care',bj);bQ('safe',a6);bQ('clean',bk)end
function P.tender(ap)P.job=ap;b.err=nil;b.screen='tender'end
local function gv(...)return(j.F[4051]or j.cold(4051,function()return h,Q,af,b end))(...)end
local function fO(...)return(j.F[4052]or j.cold(4052,function()return h,P,Q,af,b,aQ,bJ,gv end))(...)end
local function fL(...)return(j.F[4053]or j.cold(4053,function()return an,h,P,af,b,y,cy,et end))(...)end
j.reg('works',{reset=function()P.gone,P.job={},nil end,city_mod=dj,extra=function()return{g=P.gone}end,setExtra=function(a)P.gone,P.job=a.g or{},nil;if next(P.gone)and#y.Cities()>0 then an.refresh();af.touch()end end,
screens={tender=fO,orders=fL},})
end
do
local b=j.V
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local h,ak=b.L,b.roll
local y,an,Y,aL,as=b.World,b.Civic,b.Hero,b.Items,b.Transit
local function Q(s)return h(s[1],s[2])end
local function fo(d)return b.Town and b.Town.word(d)or''end
local ar={sold={},seen={}}b.Market=ar
local function L()return b.elapsed or 0 end
local cF={{1,'cart',{'ıS”+ ˚˜z¸'},1890,2100,22,1.5,1.1,0,0,10,15,{'œEA’WU'}},{2,'cart',{'–¢'},0,1960,38,2.0,1.7,0,0,60,90,{'ÿMË]F+NË+U]'}},
{3,'cart',{'–†Ãi=ÕzT'},0,1945,66,1.5,1.1,0,0,40,60,{'DOFr’È'}},{4,'cart',{'˛ —Ñ'},0,1945,88,2.1,1.8,0,0,120,190,{'KA^ÎY¡'}},
{5,'car',{'˚–§-–¢¸'},1910,1930,260,1.1,0.75,14,18,90,140,{'‰Dq'}},{6,'car',{'˚–õ¸'},1928,1952,340,1.0,0.6,18,20,110,170,{'t= œV'}},{7,'car',{'˚ı –õˆ¸'},1932,1960,620,0.9,0.5,24,24,120,190,{'DOqe'}},
{8,'car',{'¿Y‘iÌ˚–ëMˆ¸'},1924,1962,480,1.2,0.8,9,26,320,520,{'≈V@@S'}},{9,'car',{'–ú˘ ˚˛¸'},1920,2100,140,0.9,0.55,12,12,15,20,{'¡EAPNH'}},
{10,'car',{'˚–ó¸'},1954,1986,420,0.9,0.45,15,24,120,200,{'=¡=‹eT'}},{11,'car',{'˚˛ 4√ó4¸'},1947,2100,560,0.8,0.6,4,28,170,260,{'…M[Õ’e'}},
{12,'car',{'˚¿¸'},1958,1992,250,1.0,0.55,20,16,70,110,{'H=Fﬂÿ'}},{13,'car',{'˚–ú¸'},1978,2100,720,0.8,0.35,16,30,140,230,{'J@eB O·'}},{14,'car',{'–ì ˚–ê¸'},1960,2100,900,1.0,0.6,8,36,650,1100,{'ÿM ˘Sh˘'}},
{15,'boat',{'¿”~uT'},0,2100,30,2.2,2.2,0,0,40,60,{' ¡qÕLœV'}},{16,'boat',{'¿≈= ~T'},0,2100,74,1.4,1.4,0,0,70,110,{'~Mr*≈^'}},{17,'boat',{'˛ ˚–ß¸'},1918,2100,280,0.8,0.8,0,0,90,140,{'jhDÂÎ~'}},
}ar.CARS=cF
local fc={cart=2,car=6,boat=15}function as.spec(s)return cF[s.m or fc[s.kind]or 2]end
function as.name(s)local w=cF[s.m or 0]return w and Q(w[3])or s.kind=='car'and h('–ê')or s.kind=='cart'and h('¿')or h('–õ')
end
function as.hexHours(s,cw)local w=as.spec(s);return w[cw and 8 or 7]end
function as.tank(s)return x(1,as.spec(s)[10])end
function as.fixCost(s)local f_=aL.ownedHome[y.S(b.hero)or 0]return x(4,O(as.spec(s)[6]*0.045*(b.Home.has(f_,'garage')and 0.5 or 1)))
end
function as.value(s)return x(3,O(as.spec(s)[6]*(0.1+0.055*s.cond)))end
local function ec(G)return F(L()/G)+(b.year or 0)*3 end
local fp={{' '},{'XD]hTM◊'},{'OÎƒ’'},{'MSI—Ñ'},{'=+&'},{'—ÑLLW YV'},{' '},{'^puL'}}
function ar.vehicles(...)return(j.F[4054]or j.cold(4054,function()return cF,ar,b,y,fp,ec,x,B,ak,O end))(...)end
function ar.sharp(f)return Y.craftLevel(f,6)>=20 or Y.craftLevel(f,19)>=20 end
function ar.buyVehicle(...)return(j.F[4055]or j.cold(4055,function()return j,h,ar,Q,as,b,F,x,L end))(...)end
function ar.sellVehicle(s)local ek=as.value(s)return j.tx(function()b.person.cash=b.person.cash+ek
for e,v in ipairs(as.vehicles)do if v==s then table.remove(as.vehicles,e);break end end
as.activeVid=0;as.syncHere();y.updateRoutes()b.err=h('¿H◊EB')..b.dollars(ek)..'.'return true
end)end
local function fz(...)return(j.F[4056]or j.cold(4056,function()return b,y,F end))(...)end
local function fG(...)return(j.F[4057]or j.cold(4057,function()return j,h,ar,Q,b,y,fz,F,L end))(...)end
local b0={{{'˛^QBË◊'},0.30,1,false,{},1,{'&hKYÈqPP‹e'},{{1}}},
{{'˛'},0.62,2,false,{},2,{'C^QF”+AQP¡'},{{2}}},{{'˜ '},0.55,2,true,{garden=1},1,{'zMFQE u'},{{2},{1,1}}},
{{'˝'},1.0,3,true,{},1,{'CDUqi'},{{2,1},{3}}},{{'–ëÁ› O'},1.15,4,false,{books=1},3,{'ƒÈCÈ=FNFŸXT'},{{4}}},{{'˝^WËDL'},1.3,4,true,{work=1},1,{'&hoÕ DYH'},{{4},{2,2},{3,1}}},
{{'˙'},2.6,8,true,{stove=1,books=1,garden=1},2,{'&=Fq—çE›iO'},{{4,4},{3,3,2}}},{{'˝oŒhO'},0.95,6,true,{},1,{'~o —çF√IÒP '},{{6}}},
{{'˝oŒ@—çŒ@^'},2.4,10,true,{stove=1},2,{'B—çBE«I^QFXI·&˘ XÂ '},{{5,5}}},{{'˝~Œ@^'},3.0,12,true,{pipes=1},3,{'U˘»^QFNC—çBAŒWÿÎ√&˘'},{{3,3,3,3},{4,4,4}}},
{{'˝-'},0.9,3,true,{},1,{'E^QC∆—çfBt ~«PÒ'},{{1,1,1},{1,1,1,1}}},}ar.HOMES=b0
function ar.homeName(t)return t and t.tp and b0[t.tp]and Q(b0[t.tp][1])or h('˜yDUŒ@^')end
function ar.hasYard(t)return not t.tp or b0[t.tp]==nil or b0[t.tp][4]end
function ar.homes(...)return(j.F[4058]or j.cold(4058,function()return b0,aL,ar,y,ec,x,B,ak,O end))(...)end
function ar.buyHome(...)return(j.F[4059]or j.cold(4059,function()return j,an,aL,h,ar,Q,b,y,x,L,O end))(...)end
local function el(a,c,bh,bB)b.House.facade(a,c,bh,bB)end
local function fI(...)return(j.F[4060]or j.cold(4060,function()return h,ar,Q,b,y,el end))(...)end
local function fH(...)return(j.F[4061]or j.cold(4061,function()return j,aL,h,ar,fo,b,y,el,x,O end))(...)end
j.reg('market',{reset=function()ar.sold,ar.seen={},{}end,week_end=function()for J,o in ipairs({ar.sold,ar.seen})do for e,G in pairs(o)do if L()-G>60 then o[e]=nil end end end
for J,s in ipairs(as.vehicles)do
local t=aL.ownedHome[y.S(s.hex)or 0]if not b.Home.has(t,'garage')then
s.wear=(s.wear or 0)+1
if s.wear>=20 then s.wear=0;s.cond=x(1,s.cond-1)end
end
end
end,extra=function()local eT,em={},{}for J,s in ipairs(as.vehicles)do eT[s.id]={m=s.m,w=s.wear}end
for k,t in pairs(aL.ownedHome)do em[k]={t=t.tp,f=t.f,m=t.mode,r=t.r,a=t.at}end
return{v=eT,h=em,s=ar.sold,e=ar.seen}end,setExtra=function(a)ar.sold,ar.seen=a.s or{},a.e or{}for J,s in ipairs(as.vehicles)do local m=a.v and a.v[s.id];if m then s.m,s.wear=m.m,m.w end end
for k,m in pairs(a.h or{})do local t=aL.ownedHome[k];if t then t.tp,t.f,t.mode,t.r,t.at=m.t,m.f,m.m,m.r,m.a end end
end,screens={cars=fG,homes=fI,estate=fH},})
end
do
local b=j.V
local H,aF=b.Iso,b.Home
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local h,ak=b.L,b.roll
local y,aL=b.World,b.Items
local function Q(s)return h(s[1],s[2])end
local U={f=1,c=1,up=nil,pick=false}
b.House=U
local A,aV,al=H.path,H.mark,H.tree
local function V(a,c,l,t)A({a,c,a+l,c,a+l,c+t,a,c+t,a,c});aV({a,c,a+l,c,a+l,c+t,a,c+t})end
local function W(a,c,l,t)local f,bq={},false
if l>=t then for e=0,t-1 do local m,q=a,a+l-1;if bq then m,q=q,m end;bq=not bq;f[#f+1]=m;f[#f+1]=c+e;f[#f+1]=q;f[#f+1]=c+e end
else for e=0,l-1 do local m,q=c,c+t-1;if bq then m,q=q,m end;bq=not bq;f[#f+1]=a+e;f[#f+1]=m;f[#f+1]=a+e;f[#f+1]=q end end
A(f);aV({a,c,a+l-1,c,a+l-1,c+t-1,a,c+t-1})end
local function a7(a,c,l,t,bi)H.hatch(a,c,a+l,c,a+l,c+t,a,c+t,bi or 3)end
local function ay(a,c,l,t,bi)H.hatch(a,c,a,c+t,a+l,c+t,a+l,c,bi or 3)end
local function aN(a,c,z)local f,bq={},false
for e=-z,z do local r=F((z*z-e*e)^0.5+0.5);local m,q=a-r,a+r;if bq then m,q=q,m end;bq=not bq;f[#f+1]=m;f[#f+1]=c+e;f[#f+1]=q;f[#f+1]=c+e end
A(f);aV({a-z,c-z,a+z,c-z,a+z,c+z,a-z,c+z})end
local function ax(a,c,z)local f={};for e=0,10 do local m=e*math.pi/5;f[#f+1]=a+z*math.cos(m);f[#f+1]=c+z*math.sin(m)end;A(f)end
local function aw(a,d,eL)aN(a,d-(eL and 15 or 20),2)if eL then W(a-2,d-12,5,7);A({a+2,d-6,a+7,d-6,a+7,d,a+8,d,a+8,d-7,a+2,d-7})
else W(a-2,d-17,5,9);A({a-2,d-8,a-2,d,a-1,d,a-1,d-8,a+2,d-8,a+2,d,a+1,d,a+1,d-8})end
end
local function eA(a,c,l,t)A({a+2,c+t-3,a+l*0.4,c+4,a+l*0.6,c+t-5,a+l*0.75,c+5,a+l-2,c+t-3});V(a,c,l,t)end
local function cD(a,c,l,t)A({a+l/2,c,a+l/2,c+t,a+l/2,c+t*0.4,a,c+t*0.4,a+l,c+t*0.4})
A({a+1,c,a+4,c+t*0.5,a+1,c+t,a+2,c,a+1,c+t});A({a+l-1,c,a+l-4,c+t*0.5,a+l-1,c+t,a+l-2,c,a+l-1,c+t})V(a,c,l,t);A({a-2,c+t+1,a+l+2,c+t+1})end
local function f6(a,c,p)A({a,c,a,c+p,a-5,c+p+5,a+5,c+p+5,a,c+p,a-3,c+p+4,a+3,c+p+4})end
local aE={}U.DRAW=aE
function aE.bed(a,l,o,d,w)local q=B(l-4,46)W(a+2,d-20,3,20);V(a+5,d-15,9,5);a7(a+15,d-14,q-18,8,3);V(a+5,d-14,q-6,9);W(a+q-2,d-12,2,12);A({a+5,d-4,a+q-2,d-4})if l>58 then V(a+l-12,d-11,10,11);A({a+l-7,d-11,a+l-7,d-16,a+l-11,d-16,a+l-9,d-22,a+l-5,d-22,a+l-3,d-16,a+l-7,d-16})end
cD(a+F(l/2)-7,o+6,15,17)end
function aE.kitchen(...)return(j.F[4062]or j.cold(4062,function()return V,A,ax,W end))(...)end
function aE.living(...)return(j.F[4063]or j.cold(4063,function()return b,F,V,B,A,aw,eA,ay,a7 end))(...)end
function aE.books(...)return(j.F[4064]or j.cold(4064,function()return F,V,x,A,aw end))(...)end
function aE.work(...)return(j.F[4065]or j.cold(4065,function()return V,B,A,W end))(...)end
function aE.nursery(...)return(j.F[4066]or j.cold(4066,function()return aN,F,V,B,A,W end))(...)end
function aE.gym(a,l,o,d,w)local g=a+13
A({g,o,g,o+12});V(g-6,o+12,12,26);a7(g,o+13,6,24,2);aw(a+29,d)if l>46 then local r=a+l-13;W(r-2,d-6,3,6);W(r+8,d-6,3,6);A({r,d-3,r+9,d-3})end
A({a+l-12,o+8,a+l-12,d-12,a+l-4,d-12,a+l-4,o+8,a+l-4,o+14,a+l-12,o+14,a+l-12,o+20,a+l-4,o+20,a+l-4,o+26,a+l-12,o+26})
end
function aE.office(a,l,o,d,w)local q=B(l-6,44)aw(a+12,d-1,true);V(a+23,d-22,12,6);A({a+25,d-22,a+25,d-28,a+33,d-28,a+33,d-22})W(a+16,d-16,q-14,3);V(a+q-10,d-13,11,12);A({a+q-10,d-7,a+q+1,d-7});A({a+18,d-13,a+18,d})
eA(a+F(l/2)-13,o+7,26,15)end
function aE.rent(a,l,o,d,w)local q=B(l-14,36)W(a+2,d-16,2,16);V(a+4,d-13,7,4);V(a+4,d-11,q-4,6);a7(a+12,d-11,q-13,5,4);A({a+q,d-5,a+q,d})V(a+l-11,d-9,10,9);A({a+l-8,d-9,a+l-8,d-12,a+l-4,d-12,a+l-4,d-9})
if w%2==0 then aw(a+l-6,d-10)end
cD(a+F(l/2)-8,o+6,15,16)end
function aE.dorm(a,l,o,d,w)local p=l>62 and 2 or 1
local q=p==2 and F((l-8)/2)or B(l-4,46)for e=0,p-1 do
local r=a+2+e*(q+4)for D=0,1 do
local c=d-6-D*20
V(r+3,c-7,7,4);V(r+2,c-4,q-4,5)
if(w+e+D)%3~=0 then aN(r+8,c-8,2);a7(r+12,c-9,q-17,6,2);A({r+11,c-4,r+12,c-9,r+q-5,c-8,r+q-3,c-4})end
end
W(r,d-36,2,36);W(r+q-2,d-36,2,36)end
end
function aE.shop(a,l,o,d,w)local q=B(l-6,40)aw(a+q-8,d-10);V(a+8,d-24,10,3);A({a+13,d-21,a+13,d-17})
W(a+3,d-17,q,2);ay(a+4,d-14,q-2,14,5);V(a+4,d-15,q-2,15)for e=0,1 do
local c=o+13+e*12
for r=0,F((l-8)/8)-1 do local t=4+(r*3+e+w)%4;if(r+e)%3==0 then W(a+4+r*8,c-t,5,t)else V(a+4+r*8,c-t,5,t)end end
A({a+2,c,a+l-3,c,a+l-3,c+1,a+2,c+1})
end
end
function aE.plant(a,l,o,d,w)local g=a+16
ax(g,d-22,10);ax(g,d-22,4);for e=0,3 do local m=e*math.pi/4;A({g-10*math.cos(m),d-22-10*math.sin(m),g+10*math.cos(m),d-22+10*math.sin(m)})end
A({g-4,d-32,a+l-14,o+9,a+l-12,o+13,g+8,d-14});ax(a+l-12,o+10,4)
V(a+4,d-12,24,12);a7(a+5,d-11,22,10,3)if l>42 then aw(a+l-12,d)end
if l>60 then V(a+l-32,d-8,9,8);V(a+l-30,d-15,8,7)end
end
function aE.bath(...)return(j.F[4067]or j.cold(4067,function()return aN,F,V,B,A,aw,W end))(...)end
function aE.garage(...)return(j.F[4068]or j.cold(4068,function()return aN,F,V,aV,B,A,ax,W end))(...)end
function aE.hall(a,l,o,d,w)V(a+2,d-46,20,46);V(a+6,d-40,12,14);V(a+6,d-20,12,14);aN(a+19,d-22,1)if l>44 then
A({a+l-12,d,a+l-12,d-44,a+l-18,d-48,a+l-12,d-40,a+l-6,d-48});A({a+l-17,d,a+l-7,d})a7(a+l-22,d-40,8,22,2);A({a+l-22,d-40,a+l-18,d-46,a+l-14,d-40,a+l-14,d-18,a+l-22,d-18,a+l-22,d-40})end
if l>62 then V(a+28,d-44,11,22);A({a+30,d-30,a+37,d-40})end
end
function aE.empty(a,l,o,d,w)A({a+l-14,d,a+l-9,d-34,a+l-8,d-34,a+l-3,d,a+l-8,d-34,a+l-6,d-14,a+l-12,d-14,a+l-10,d-24,a+l-7,d-24,a+l-5,d-6,a+l-13,d-6})V(a+8,d-8,9,8);A({a+8,d-8,a+12,d-14,a+17,d-8})A({a,o+8,a+8,o,a,o+4,a+4,o,a,o+12,a+12,o})
end
local a1,b4=404,88
local aO
local function ca(t)local z=aF.rooms(t)local aK=0
for J,n in ipairs(z)do aK=x(aK,#n)end
local bB=b.Market.hasYard(t)local aH=B(90,F(330/aK))local aI=B(76,F((a1-b4-(bB and 62 or 52))/#z))local a_=240-F(aK*aH/2)
return z,aK,aH,aI,a_,bB
end
local function gf(...)return(j.F[4069]or j.cold(4069,function()return b,F,V,aV,B,A,ax,a7,W end))(...)end
local function b5(...)return(j.F[4070]or j.cold(4070,function()return a1,aE,aF,H,b,F,f6,ca,aV,B,A,gf,a7,W,al end))(...)end
local function ah(t,k)local o={k,t.cond,b.year,t.tp or 0,t.tenant and 1 or 0}
for J,n in ipairs(aF.rooms(t))do o[#o+1]=table.concat(n,',')end
for J,ab in ipairs(aF.UP)do o[#o+1]=t.up and t.up[ab[1]]and'1'or'0'end
return table.concat(o,';')end
function U.facade(...)return(j.F[4071]or j.cold(4071,function()return b,F,x,B end))(...)end
local function bv(a,c,bS)
b.cut(a,c,36,36);b.box(a,c,36,36);b.box(a+1,c+1,34,34);b.ink(a+9,c+16,18,4);b.ink(a+16,c+9,4,18)b.hit(a,c,36,36,bS,'+')end
function U.screen(t,k)local z,aK,aH,aI,a_,bB=ca(t)local f,o=b.person,y.Cities()[k]if U.h~=t then U.h,U.f,U.c,U.up,U.pick,U.add=t,1,1,nil,false,nil end
U.f=Z(U.f,1,#z);U.c=Z(U.c,1,#z[U.f])b.header(b.Market.homeName(t),y.title(o)..h('„W·&C')..t.cond..h('/10„›^Q ')..aF.total(t)..(bB and h('  12')or''))local e=ah(t,k)
if not aO or aO.k~=e then aO={k=e,out=b5(t,k)}end
local dA=b.oy
b.oy=0
H.show(aO.out)for n,a5 in ipairs(z)do for g in ipairs(a5)do
local a,c=a_+(g-1)*aH,a1-n*aI
if not U.up and not U.add and n==U.f and g==U.c then for r=3,5 do b.box(a+r,c+r,aH-2*r,aI-2*r)end end
b.hit(a,c,aH,aI,function()U.f,U.c,U.up,U.add,U.pick=n,g,nil,nil,false end,'room '..n..':'..g)end end
if bB then for n=1,#z+1 do if aF.canAdd(t,n)then
local p=z[n]and#z[n]or 0
local a,c=a_+p*aH+(n==1 and 8 or F(aH/2)-18),a1-n*aI+F(aI/2)-18
if n==#z+1 then a,c=a_-46>4 and a_-46 or 6,x(88,a1-#z*aI-38)elseif n==1 then a=B(438,a)end
bv(a,c,function()U.add,U.up,U.pick=n,nil,false end)end end end
b.oy=dA
if U.pick then
local D=0
for J,G in ipairs(aF.ROOMS)do if bB or not G[7]then
D=D+1
local a,c=8+(D-1)%2*234,412+F((D-1)/2)*39
b.btn(a,c,230,37,Q(G[2])..' ¬∑ $'..G[3],function()if aF.setRoom(t,U.f,U.c,G[1])then U.pick=false end end)end end
b.bottom(b.go('estate'));return
end
local p=0
for J,ab in ipairs(aF.UP)do
if bB or ab[1]~='garden'then
local a,c=8+p%4*117,412+F(p/4)*40
local f2=t.up and t.up[ab[1]]local cW=({stove=h('–¢'),garden=h('˜'),furn=h('–ú'),power=h('˜'),pipes=h('ı')})[ab[1]]b.box(a,c,113,37);if U.up==ab[1]then b.box(a+1,c+1,111,35);b.box(a+2,c+2,109,33)end
b.text(a+4,c+8,cW..(f2 and' ‚óè'or' $'..ab[3]),105,17,true)b.hit(a,c,113,37,function()U.up,U.add=ab[1],nil end,cW)p=p+1
end
end
local c=p>4 and 498 or 460
if U.add and aF.canAdd(t,U.add)then
local g=aF.addCost(k,U.add)b.bold(16,c,U.add==#z+1 and h('¯ —ç')or U.add==1 and h('¿zDHÌÀ')or h('˛^QB∆—çC')..U.add,448,21)
b.wrap(h('˝^ D◊NÎ~Ô›^QÕÁFE12G–ßwRhNFMCK^.'),c+27,444,21,2)b.btn(8,c+76,464,56,h('¿·H÷^Q„ ')..b.dollars(g),function()
local n=U.add
if aF.addRoom(t,k,n)then U.f,U.c,U.add=n,#t.r[n],nil end
end)elseif U.up then
local ab
for J,v in ipairs(aF.UP)do if v[1]==U.up then ab=v end end
b.bold(16,c,aF.upName(ab,k),448,21)b.wrap(b.upper(Q(ab[4]))..(ab[5]and b.year<ab[5]and h('G¿M[P ')..ab[5]..h(' ')or'')..'.',c+27,444,21,2)
if t.up and t.up[ab[1]]then b.text(16,c+90,h('–£ .'),448,19)else b.btn(8,c+76,464,56,h('¿H√A¬∑ $')..ab[3],function()aF.buildKey(ab[1])end)end
else
local aD=z[U.f][U.c]local G
for J,v in ipairs(aF.ROOMS)do if v[1]==aD then G=v end end
b.bold(16,c,aF.roomName(aD)..(#z>1 and h(' ¬∑ —ç ')..U.f or''),448,21)b.wrap(G and b.upper(Q(G[4]))..'.'or h('–ìYCDUq+E›OG–†MFwÃIN.'),c+27,444,21,2)
local ei=aD=='work'and not t.tenant and t==aL.ownedHome[k]b.btn(8,c+76,ei and 228 or 464,56,G and h('˜U÷==U')or h('–ßwÃIN?'),function()U.pick=true end)if ei then b.btn(244,c+76,228,56,h('ıL BOXh¬∑ 3Ù'),aF.evening)end
local en=aF.roomIncome(t,o)b.text(16,c+142,en>0 and h('˛^QrWÍ*z][ $')..en..h('PR+Sˆ.')or bB and h('–ó +  :  .')or h('˛ ≈ O÷SfBDUW”+.'),448,17)
end
b.bottom(b.go('estate'))end
U.pen={frame=V,solid=W,shade=a7,rows=ay,ball=aN,ring=ax,person=aw,window=cD,plus=bv,DRAW=aE}U.layout,U.build,U.BASE=ca,b5,a1
function U.forget()aO=nil end
j.reg('house',{reset=function()aO=nil;U.h=nil end})
end
do
local b=j.V
local U,am,a2,H=b.House,b.Biz,b.Works,b.Iso
if not(U and am and a2)then return end
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local aZ=math.ceil
local h=b.L
local y,af=b.World,b.Town
local function Q(s)return h(s[1],s[2])end
local i={f=1,c=1}b.Plant=i
local bf=U.pen
local V,W,a7,ay,aN,ax,aw,cD,bv=bf.frame,bf.solid,bf.shade,bf.rows,bf.ball,bf.ring,bf.person,bf.window,bf.plus
local A,aV=H.path,H.mark
local d4,dY=6,4
local d2={2,12,6,12,12,[9]=12}function i.limit(n)return d2[n.fmt]or 0 end
function i.has(n)return n~=nil and not n.illegal and d2[n.fmt]~=nil end
local e0={{'store',{'˜'},{'sÀÌ-5%'},{'sÀÌC∆5%FMˆ[@ '},0.10},
{'office',{'˛'},{'KÈP@S'},{'’rLIOXˆÎB˘BZA√IXSVÕÁFMˆ[@'},0.12},{'canteen',{'˜'},{' +6%, '},{'ˆAOXˆÎ6% F zhADÎNIU'},0.10},
{'fix',{'–†'},{']PÿC'},{'yiV&C= N[PÿC+U'},0.12},{'power',{'˜'},{' '},{'s~RCD¡F⁄B‹eCNWN'},0.16},
{'lab',{'˛uD≈i'},{'˘ +$1'},{'S@eC∆$1FMˆ[@ '},0.18},{'dock',{'˙'},{'·Ì-50%'},{'·ÌÿCFKÀQSÎ5%ÕÁ'},0.12},
{'show',{'ı'},{' +8%'},{'KÀQSÎ8%ÕÁFMˆ[@'},0.10},}local e5,fe={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local cG={{'bread',{'–•  '},'loaf',0.10,0,1.15,1},{'meat',{'–ú  '},'sausage',0.14,1,1.05,1},{'fruit',{'˙ÿˇAA—Ñ≈'},'apple',0.08,0,1.05,1},{'wear',{'˙'},'coat',0.16,2,0.9,1},
{'shoes',{'˙  '},'boot',0.16,2,0.85,1},{'ware',{'¿”ÍFVÂ'},'pot',0.12,1,0.95,1},{'toys',{'–ò≈AA&'},'ball',0.12,1,0.85,2},{'beauty',{'˝AAJ◊L'},'bottle',0.16,3,0.75,2},
{'furn',{'–ú'},'chair',0.22,4,0.65,2},{'tech',{'–†EA&T'},'radio',0.28,5,0.7,2,1925},{'jewel',{'–ßdqYX'},'watch',0.34,7,0.5,3},{'cafe',{'–ë—Ñ'},'cup',0.14,1,1,1},
}local e8={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local aj,bM={},{}for J,G in ipairs(cG)do aj[G[1]]=G end
for J,G in ipairs(e0)do bM[G[1]]=G end
local b3={a=1,b=2,c=3}
local e3={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local ff={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local dZ={{{'–ìiq=VJ'},{'–¢TŒCD◊'},{'–¢ŒCD◊'},{'–õ& jK'}},
{{'–†ŒCD◊'},{'–ú&ÃCD◊'},{'–£iŒCD◊'},{'–¢T˘huL'}},{{'ıLDAAZ'},{'¿'},{'˜YŒCD◊'},{'–õ '}},
{{'¿  '},{'¿HƒCX'},{'–ú+ŒCŒ'},{'–õ& HŸ '}},{{'˜YWi'},{'¯jXŒCD◊'},{'˜U“]Wi'},{'˜eŒhuL'}},
}local fi={{'¿'},{'ıMoqT'},{'˜jy &'}}function i.gears(n)return am.retail(n)and ff or e3 end
function i.gearName(n,p)return Q((am.retail(n)and fi or dZ[n.prof or 1]or dZ[1])[p])end
local function bn(w)local e,d=w:match('^(%a+)(%d*)$');return e,tonumber(d)or 1 end
i.split=bn
function i.works(e)return b3[e]~=nil or aj[e]~=nil end
function i.name(n,e)if e=='empty'then return h('¿DCKˇU')end
if b3[e]then local q=am.branchDef(n.prof or 1);return(b.ru and q[6]or q[7])[b3[e]]end
return Q((aj[e]or bM[e])[2])end
local fl={'ware','wear','furn','bread','tech'}local function dD(n)return am.FORMATS[n.fmt][4]end
function i.rooms(...)return(j.F[4072]or j.cold(4072,function()return am,cG,i,fl,b,Z end))(...)end
function i.total(n)local p=0;for J,z in ipairs(i.rooms(n))do p=p+#z end;return p end
function i.sync(n)local p=0
for J,z in ipairs(n.r)do for J,w in ipairs(z)do if i.works(bn(w))then p=p+1 end end end
n.level=x(1,p);n.st=nil
end
function i.stats(...)return(j.F[4073]or j.cold(4073,function()return am,aj,i,b,y,aZ,x,B,O,bn end))(...)end
function i.line(n)local aa,eH={},{}for J,a5 in ipairs(i.rooms(n))do for J,v in ipairs(a5)do local e=bn(v);if i.works(e)and not eH[e]then eH[e]=true;aa[#aa+1]=i.name(n,e)end end end
return table.concat(aa,', ')end
local function bJ(n)return b.person.cash+x(0,n.cash)end
local function eN(n,p,bS)if bJ(n)<p then b.err=h('¯ ')..b.dollars(p)..h('P TCASC√Û');return false end
return j.tx(function()am.payFrom(n,p);bS();i.sync(n);return true end)end
local function au(n,e)if b3[e]then return 0.10+0.05*b3[e]end
return aj[e]and aj[e][4]or bM[e][5]end
function i.roomCost(n,e)return x(6,O(dD(n)*au(n,e)))end
function i.gearCost(n,d)return x(5,O(dD(n)*i.gears(n)[d][6]))end
function i.setRoom(...)return(j.F[4074]or j.cold(4074,function()return bM,aj,h,i,b,eN,bn end))(...)end
function i.setGear(n,m,g,d)local a5=i.rooms(n)[m]local e,cj=bn(a5 and a5[g]or'empty')local r=i.gears(n)[d]if not i.works(e)or not r or cj==d then return false end
if b.year<r[7]then b.err=h('–¢⁄EyiV& ˇ¡RNG¿~ÊMCE')..r[7]..h(' .');return false end
return eN(n,i.gearCost(n,d),function()a5[g]=e..d;n.cond=B(10,n.cond+1)b.log(h('˝'),n.name..': '..b.lower(i.gearName(n,d))..', '..b.lower(i.name(n,e))..'.')end)end
function i.canAdd(n,m)local z=i.rooms(n)if i.total(n)>=i.limit(n)or n.b then return false end
if m==#z+1 then return m<=dY and i.limit(n)>2 end
return z[m]~=nil and#z[m]<(m==1 and d4 or#z[m-1])end
function i.job(n,m)local p=i.total(n)local g=O(dD(n)*0.36*(1+0.12*(p-1))*(m>1 and 1.15 or 1))local q=n.b
if q then return{cid=n.cid,i=2000+n.id,a='sec',fid=n.id,fl=q.fl,mw=x(1,aZ(q.mw)),mat=0}end
return{cid=n.cid,i=2000+n.id,a='sec',fid=n.id,fl=m,mw=x(3,O(g*0.5/a2.wage(n.cid))),mat=O(g*0.3)}end
function i.begin(...)return(j.F[4075]or j.cold(4075,function()return j,am,h,i,Q,b,a2,aZ,bJ end))(...)end
local function eC(n,m,gB)local z=i.rooms(n)if m>1 and(not z[m-1]or#(z[m]or{})>=#z[m-1])then m=1 end
z[m]=z[m]or{}
z[m][#z[m]+1]=gB
i.sync(n)end
function i.grow(...)return(j.F[4076]or j.cold(4076,function()return am,cG,dY,i,d4,eC,bn end))(...)end
function i.shrink(n)local z=i.rooms(n)if i.total(n)<2 then return end
local ch=z[#z]local e=bn(ch[#ch])if i.works(e)and i.stats(n).n<=1 then return end
table.remove(ch);if#ch==0 then z[#z]=nil end
i.sync(n)end
local function bE(J,ac)for J,n in ipairs(am.firms)do
if n.b and n.cond>0 and a2.tick(n.cid,n.b,ac)then
eC(n,n.b.fl,'empty');n.b=nil
n.lastEvent=h('¿zDHÌXVG–†MFwRhN.')b.log(h('˜'),n.name..h(':*zDHÌXV.'))if ac and not ac.stopReason then ac.stopReason=n.name..h(':*zDHÌXV.')end
end
end
end
local ao={}function ao.loaf(a,c)A({a,c,a,c-4,a+2,c-7,a+8,c-7,a+10,c-4,a+10,c,a,c});A({a+3,c-6,a+4,c-3});A({a+6,c-6,a+7,c-3})end
function ao.sausage(a,c)for e=0,1 do W(a+1+e*5,c-9,3,8)end;A({a,c-11,a+10,c-11})end
function ao.apple(a,c)aN(a+4,c-3,3);A({a+4,c-6,a+6,c-9})end
function ao.coat(a,c)A({a+3,c-10,a+7,c-10,a+10,c-6,a+8,c-5,a+8,c,a+2,c,a+2,c-5,a,c-6,a+3,c-10});A({a+5,c-10,a+5,c})end
function ao.boot(a,c)W(a+1,c-9,4,7);W(a+1,c-3,9,3)end
function ao.pot(a,c)W(a+1,c-6,8,6);A({a-1,c-5,a+11,c-5});A({a+1,c-8,a+8,c-8,a+5,c-8,a+5,c-10})end
function ao.ball(a,c)ax(a+5,c-5,4);A({a+1,c-5,a+9,c-5})end
function ao.bottle(a,c)for e=0,1 do V(a+e*6,c-6,4,6);A({a+2+e*6,c-6,a+2+e*6,c-10})end end
function ao.chair(a,c)A({a+1,c,a+1,c-10,a+2,c-10,a+2,c-5,a+8,c-5,a+8,c,a+7,c,a+7,c-4,a+2,c-4,a+2,c})end
function ao.radio(a,c)V(a,c-8,11,8);ax(a+4,c-4,2);A({a+8,c-6,a+8,c-2})end
function ao.watch(a,c)ax(a+5,c-5,5);A({a+5,c-8,a+5,c-5,a+7,c-4})end
function ao.cup(a,c)V(a+1,c-5,6,5);A({a+7,c-4,a+9,c-4,a+9,c-1,a+7,c-1});A({a+3,c-7,a+4,c-10})end
function ao.radiator(a,c)for e=0,3 do A({a+e*3,c,a+e*3,c-9,a+e*3+1,c-9,a+e*3+1,c})end;A({a,c-8,a+10,c-8});A({a,c-2,a+10,c-2})end
function ao.tool(a,c)W(a,c-10,9,4);W(a+3,c-6,2,6)end
function ao.roll(a,c)ax(a+3,c-4,4);A({a+3,c-8,a+10,c-8,a+10,c,a+3,c})end
function ao.crate(a,c)V(a,c-9,10,9);A({a,c-9,a+10,c});A({a,c,a+10,c-9})end
function ao.can(a,c)for e=0,1 do V(a+e*6,c-8,5,8);W(a+e*6,c-6,5,3)end end
function ao.battery(a,c)V(a,c-7,10,7);W(a+1,c-9,3,2);W(a+7,c-9,3,2);A({a,c-4,a+10,c-4})end
function ao.wheel(a,c)ax(a+5,c-5,5);aN(a+5,c-5,1)end
local function gl(a,l,c,bH,p,gn)local bi=14
p=B(p or 9,F((l-6)/bi))local m=a+l-p*bi
for e=0,p-1 do if(e+(gn or 1))%4~=0 then ao[bH](m+e*bi,c-1)end end
A({m-2,c,a+l-2,c});A({m-2,c+1,a+l-2,c+1})
end
local C={}C[1]={function(a,l,o,d)A({a+6,d-28,a+10,o,a+18,o,a+22,d-28,a+6,d-28});V(a+4,d-14,20,14);ay(a+5,d-13,18,12,4)A({a+8,d-14,a+11,d-21,a+13,d-16,a+16,d-23,a+20,d-14})local r=a+B(l-18,44);W(r-2,d-14,16,3);W(r+2,d-11,7,5);W(r-1,d-6,13,6);aw(r-10,d)
end,function(a,l,o,d)local q=B(l-18,40)V(a+3,d-34,q,34);for e=1,F(q/5)-1 do A({a+3+e*5,d-32,a+3+e*5,d-13})end
W(a+1,d-35,q+4,3);W(a+1,d-14,q+4,4);a7(a+4,d-24,q-2,10,2);aw(a+q+11,d-1,true)end,function(a,l,o,d)local q=B(l-14,44)
W(a+2,d-16,q,3);A({a+5,d-13,a+5,d,a+8,d-13});A({a+q-2,d-13,a+q-2,d,a+q-5,d-13})V(a-1+6,d-21,q-2,4);A({a+22,d-21,a+32,d-33,a+37,d-30,a+28,d-21,a+26,d-23});aw(a+q+7,d)end,function(a,l,o,d)A({a+2,d,a+2,d-22,a+6,d-29,a+15,d-32,a+24,d-29,a+28,d-22,a+28,d,a+2,d});A({a+9,d-6,a+9,d-15,a+15,d-19,a+21,d-15,a+21,d-6,a+9,d-6});a7(a+10,d-14,10,7,2)
A({a+13,d-32,a+13,o});A({a+17,d-32,a+17,o})if l>56 then local r=a+l-20;A({r,d,r-2,d-8,r,d-17,r+14,d-17,r+16,d-8,r+14,d,r,d});A({r-1,d-5,r+15,d-5});A({r-1,d-12,r+15,d-12})end
aw(a+35,d)end,function(a,l,o,d)local q=B(l-6,54)W(a+3,d-15,q,3);A({a+6,d-12,a+6,d});A({a+q,d-12,a+q,d})
for e=0,2 do ax(a+22+e*5,d-20,4)end
A({a+q-6,d-15,a+q-6,d-28,a+q-14,d-32,a+q-18,d-26,a+q-11,d-26,a+q-14,d-32});aw(a+12,d-1,true)end,}C[2]=function(a,l,o,d,q)local r=a+B(l-12,46)W(a+2,o+5,l-6,2);ax(a+14,o+6,6);ax(a+14,d-20,6)A({a+8,o+6,a+8,d-20});A({a+20,o+6,a+20,d-20})
W(a+5,d-13,40,4);W(a+7,d-9,5,9);W(a+37,d-9,5,9)V(a+8,d-26,13,13)if q==2 then for e=0,4 do A({a+24+e*4,d-13,a+24+e*4,d-25})end;A({a+22,d-25,a+42,d-25})elseif q==3 then ax(a+32,d-15,8);for e=0,5 do local m=e*1.05;A({a+32+8*math.cos(m),d-15+8*math.sin(m),a+32+10*math.cos(m+0.3),d-15+10*math.sin(m+0.3)})end
elseif q==4 then A({a+24,d-13,a+24,d-25,a+28,d-30,a+38,d-30,a+42,d-25,a+42,d-13});ax(a+33,d-21,3);A({a+33,d-30,a+33,d-36,a+37,d-36})else W(a+21,d-21,12,2);V(a+33,d-24,8,11)end
if l>58 then aw(a+l-9,d)end
end
C[3]=function(a,l,o,d,q)
local g=a+10
W(g-3,d-38,6,34);W(g-7,d-4,26,4);V(g+3,d-37,15,10);W(g+9,d-27,3,7);W(g+2,d-15,18,3);ax(g+22,d-32,4)if q==2 then ay(g+4,d-36,13,8,2)elseif q==4 then ax(g+11,d-18,5)else W(g+7,d-19,8,4)end
if l>50 then aw(g+32,d-1,true)end
if l>70 then V(a+l-14,d-22,12,22);A({a+l-14,d-15,a+l-2,d-15});A({a+l-14,d-8,a+l-2,d-8})end
end
C[4]=function(a,l,o,d,q,bH)W(a+2,d-14,l-5,2);W(a+2,d-7,l-5,2)for e=0,F((l-8)/9)-1 do ax(a+7+e*9,d-9,2)end
A({a+6,d-5,a+6,d});A({a+l-8,d-5,a+l-8,d})
for e=0,F((l-26)/17)do ao[bH](a+4+e*17,d-15)end
local r=a+l-12
V(r-4,o+6,12,8);A({r+2,o+14,r+2,o+22,r-5,d-26,r-8,d-22,r-5,d-26,r-1,d-23})end
local P={}P[1]=function(a,l,o,d,bH)local q=B(l-6,46)aw(a+q-8,d-10);V(a+7,d-23,9,3);A({a+12,d-20,a+12,d-17})
W(a+3,d-17,q,2);ay(a+4,d-14,q-2,14,5);V(a+4,d-15,q-2,15)end
P[2]=function(a,l,o,d,bH)local q=B(l-5,62)aw(a+q-5,d-10);V(a+q-22,d-25,10,8);A({a+q-22,d-25,a+q-19,d-29,a+q-12,d-29,a+q-12,d-25})V(a+3,d-17,q,17);A({a+3,d-4,a+3+q,d-4})
for e=0,F((q-6)/15)-1 do ao[bH](a+7+e*15,d-5)end
end
P[3]=function(a,l,o,d,bH)local q=l-22
for D=0,1 do for e=0,F(q/14)-1 do ao[bH](a+5+e*14,d-4-D*15)end;A({a+3,d-3-D*15,a+3+q,d-3-D*15})end
A({a+2,d,a+2,d-32,a+4+q,d-32,a+4+q,d})aw(a+l-7,d);A({a+l-17,d-11,a+l-15,d-4,a+l-11,d-4,a+l-10,d-11,a+l-17,d-11})
end
local N={}function N.store(a,l,o,d,w)for D=0,2 do for e=0,F((l-6)/13)-1 do if(e*2+D+w)%5~=0 and not(D==2 and e%2==1)then V(a+3+e*13,d-12-D*13,12,12);A({a+3+e*13,d-7-D*13,a+15+e*13,d-7-D*13})end end end
end
N.office=bf.DRAW.office
function N.canteen(a,l,o,d,w)
for e=0,l>60 and 1 or 0 do local r=a+6+e*34;aw(r,d-1,true);W(r+9,d-13,14,2);A({r+16,d-11,r+16,d});ao.cup(r+11,d-14)end
A({a+l-12,d-20,a+l-3,d-20});cD(a+F(l/2)-8,o+6,16,14)end
function N.fix(a,l,o,d,w)bf.DRAW.work(a,l,o,d,w);if l>58 then aw(a+l-7,d)end
end
function N.power(a,l,o,d,w)local g=a+18
ax(g,d-18,15);ax(g,d-18,12);aN(g,d-18,2)for e=0,2 do local m=e*1.05;A({g-12*math.cos(m),d-18-12*math.sin(m),g+12*math.cos(m),d-18+12*math.sin(m)})end
A({g,d-18,a+l-22,d-16});V(a+l-24,d-23,20,14);W(a+l-26,d-9,24,9);A({a+l-8,d-23,a+l-8,o});A({a+l-12,d-23,a+l-12,o})
end
function N.lab(a,l,o,d,w)for e=0,l>62 and 1 or 0 do local r=a+4+e*36;A({r+12,d,r+17,d-14,r+22,d});A({r+8,d-12,r+24,d-32,r+28,d-28,r+12,d-8,r+8,d-12});A({r+14,d-16,r+22,d-26,r+23,d-21});aw(r+3,d)end
end
function N.dock(a,l,o,d,w)V(a+l-34,d-40,32,40);ay(a+l-33,d-39,30,13,4)
ao.crate(a+l-29,d-1);ao.crate(a+l-17,d-1);ao.crate(a+l-23,d-11);aw(a+l-44,d)if l>62 then ao.crate(a+4,d-1);ao.crate(a+4,d-11)end
end
function N.show(a,l,o,d,w)V(a+3,o+8,l-8,d-o-16);A({a+8,o+30,a+22,o+12});A({a+13,o+32,a+27,o+14})
ao.coat(a+14,d-12);aN(a+19,d-25,2);A({a+19,d-12,a+19,d-9});ao.chair(a+l-26,d-9);A({a+3,d-9,a+l-5,d-9})A({a+l-12,o+8,a+l-12,o+14,a+l-16,o+18,a+l-8,o+18,a+l-12,o+14})end
N.empty=bf.DRAW.empty
local a1,b4=404,88
local aO
local function ca(n)
local z=i.rooms(n)local aK=0
for J,a5 in ipairs(z)do aK=x(aK,#a5)end
local aH=B(90,F(336/aK))local aI=B(76,F((a1-b4-54)/#z))return z,aK,aH,aI,240-F(aK*aH/2)end
local function ch(...)return(j.F[4077]or j.cold(4077,function()return F,V,aV,x,B,A,ax,O,W end))(...)end
local function b5(...)return(j.F[4078]or j.cold(4078,function()return a1,am,aj,H,e8,b3,C,N,P,aN,F,V,ca,aV,A,ay,gl,W,bn,ch end))(...)end
local function ah(n)local o={n.id,n.cond<5 and 1 or 0,n.conserved and 1 or 0,b.year,n.b and n.b.fl or 0}for J,a5 in ipairs(i.rooms(n))do o[#o+1]=table.concat(a5,',')end
return table.concat(o,';')end
function i.open(n)i.h=nil;for p,v in ipairs(am.firms)do if v==n then am.selIdx=p end end;b.err=nil;b.screen='plant'end
local function eI()local n=am.firms[am.selIdx];return i.has(n)and n or nil end
local function dF()local n=eI()
if not n then b.screen='business';return end
local z,aK,aH,aI,a_=ca(n)if i.h~=n.id then i.h,i.f,i.c,i.add=n.id,1,1,nil end
i.f=Z(i.f,1,#z);i.c=Z(i.c,1,#z[i.f])local dG=am.retail(n)b.header(n.name,y.title(y.Cities()[n.cid])..h('„rˇUh')..i.total(n)..h('  ')..i.limit(n)..h('„ yiV&C')..n.cond..'/10')
local e=ah(n)if not aO or aO.k~=e then aO={k=e,out=b5(n)}end
local dA=b.oy
b.oy=0
H.show(aO.out)if dG then b.bold(a_+F(#z[#z]*aH/2)-73,a1-#z*aI-29,n.fmt==9 and h('–£¯–òı–ï–†–ú–ê–ì')or h('–ú–ê–ì–ê–ó–ò¯'),146,15,true)end
for m,a5 in ipairs(z)do for g in ipairs(a5)do
local a,c=a_+(g-1)*aH,a1-m*aI
if not i.add and m==i.f and g==i.c then for r=3,5 do b.box(a+r,c+r,aH-2*r,aI-2*r)end end
b.hit(a,c,aH,aI,function()i.f,i.c,i.add=m,g,nil end,'section '..m..':'..g)end end
if n.cond>0 then for m=1,#z+1 do if i.canAdd(n,m)then
local p=z[m]and#z[m]or 0
local a,c=a_+p*aH+(m==1 and 8 or F(aH/2)-18),a1-m*aI+F(aI/2)-18
if m==#z+1 then a,c=a_-46>4 and a_-46 or 6,x(88,a1-#z*aI-38)elseif m==1 then a=B(438,a)end
bv(a,c,function()i.add=m end)end end end
b.oy=dA
local c=412
local w=i.stats(n)local aD,d=bn(z[i.f][i.c])
if i.add and i.canAdd(n,i.add)then
local ap=i.job(n,i.add)b.bold(16,c,i.add==#z+1 and h('¯ —ç')or i.add==1 and h('¿zDHÌÀ')or h('¿zDHÌ∆—çC')..i.add,448,21)b.wrap(h('¿·H«rAZA AOG–ßwjÕNFMF⁄BsuQ.'),c+28,444,21,2)
b.btn(8,c+80,464,54,h('€OIDHMSh¬∑ ÈYE')..b.dollars(a2.usual(n.cid,ap)),function()a2.tender(ap)end)else
b.bold(16,c,i.name(n,aD)..(#z>1 and h(' ¬∑ —ç ')..i.f or''),448,21)local dN
if i.works(aD)then
local r,G=i.gears(n)[d],am.FORMATS[n.fmt]dN=i.gearName(n,d)..h('G–ú√f')..x(1,aZ(G[5]*r[1]))..h('Fƒ@E')..O(G[5]*G[6]*r[2])..h('PR+Sˆ.')..(aj[aD]and(y.Cities()[n.cid].class or 1)<aj[aD][7]and h(' –ìeËJFL‘*.')or'')
else dN=bM[aD]and b.upper(Q(bM[aD][4]))..'.'or h('–ìYCDUq—çG–†MFwÃIN.')end
b.wrap(dN,c+28,444,21,2)local eS=i.works(aD)b.btn(8,c+80,eS and 228 or 464,54,aD=='empty'and h('–ßwÃIN?')or h('¯'),function()i.mode='room';b.screen='plant_pick'end)
if eS then b.btn(244,c+80,228,54,h('˙'),function()i.mode='gear';b.screen='plant_pick'end)end
end
if n.b then
local eO=n.b.st or n.b.cw and n.b.cw.n<1
b.text(16,c+146,eO and h('˜HÌDM.')or h('˜HM[G˙DJ”I+Sf')..n.b.w..(n.b.ct and n.b.ct.r>0 and h('Fˇ¡ sQ÷')..b.dollars(n.b.ct.r)or'')..'.',448,18)
if eO then b.btn(268,c+138,204,42,h('¯ ˆ'),function()a2.tender(i.job(n,n.b.fl))end)end
else b.text(16,c+146,h('ıœE√@ O ')..w.slots..h('F=Ì ˘UC$')..w.val..'.',448,18)end
local f9=(n.hasManager and({2,3,12})[n.mgrTier]or 1)+w.order
b.wrap(w.teams>f9 and h('˙^RC+MfLN[“NIƒ≈G¯UﬁOˆˇhZAuO.')or dG and h('–†ŒCXS*HÍˆÕÁFt ~=VÛ')or h('–†ŒCSr&ˆ ˘UF~=V‹eÕL¡ËUÛ'),c+172,444,20,2)
b.btn(8,c+218,228,52,h('¯BƒDÀ'),function()if b.Trip then b.Trip.owner(n)end end)if dG then b.btn(244,c+218,228,52,h('˛  ˆ'),function()b.open('business',1)end)else b.btn(244,c+218,228,52,h('–ótPÈ≈'),function()af.showFirm(n)end)end
b.bottom(function()b.open('business',1)end)end
local function cd(...)return(j.F[4079]or j.cold(4079,function()return bM,am,cG,e5,h,i,fe,Q,b,y,F,bJ,O,eI,bn end))(...)end
function i.forget()aO=nil end
j.reg('plant',{reset=function()aO=nil;i.h=nil end,
week_end=bE,extra=function()local aa={}for J,n in ipairs(am.firms)do if n.r then aa[n.id]={r=n.r,b=n.b,x=n.ext,d=n.deal}end end
return{f=aa}end,setExtra=function(a)for J,n in ipairs(am.firms)do local m=a.f and a.f[n.id];if m then n.r,n.b,n.ext,n.deal=m.r,m.b,m.x,m.d;i.sync(n)end end
end,screens={plant=dF,plant_pick=cd},})
end
do
local b=j.V
local H=b.Iso
local F,B,x,O,dc=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.abs
local h=b.L
local A,aV=H.path,H.mark
local at={}b.Pen=at
local ce,cL,cB=math.sin,math.cos,math.pi
local cQ,cA={},{}
function at.show(ah,a_,dQ,bL,bz,bS,ci)local aa=cQ[ah]if not aa then
ci=ci or{0.5,0.5,0,0}H.begin(a_,dQ,bL,bz,ci[1],ci[2],ci[3],ci[4]);H.at(0,0)local dw=H.lod;H.lod=0
bS()H.lod=dw
aa=H.tidy(14);H.out={}cQ[ah]=aa;cA[#cA+1]=ah
if#cA>4 then cQ[table.remove(cA,1)]=nil end
end
if b.dry then return end
H.show(aa)end
function at.forget()cQ,cA={},{}end
local function eb(a,c,l,t)A({a,c,a+l,c,a+l,c+t,a,c+t,a,c});aV({a,c,a+l,c,a+l,c+t,a,c+t})end
local function dJ(f,gu)
for J=1,gu or 2 do
local r,p={},#f
for e=1,p,2 do
local m,q=f[e],f[e+1];local g,G=f[e+2]or f[1],f[e+3]or f[2]local aA=#r;r[aA+1],r[aA+2],r[aA+3],r[aA+4]=m*0.75+g*0.25,q*0.75+G*0.25,m*0.25+g*0.75,q*0.25+G*0.75
end
f=r
end
return f
end
local function ay(...)return(j.F[4080]or j.cold(4080,function()return F,x,B,A end))(...)end
local function bh(f,aD,eM)if eM then f=dJ(f,eM)end
if aD==1 then ay(f,1)elseif aD==3 then ay(f,3,0.45)elseif aD==4 then ay(f,3)end
local r={};for e=1,#f do r[e]=f[e]end;r[#r+1]=f[1];r[#r+1]=f[2]A(r);aV(f)end
local function ez(a,c,m,q,p)local f={};p=p or 14;for e=0,p-1 do local v=e/p*2*cB;f[#f+1]=a+m*cL(v);f[#f+1]=c+(q or m)*ce(v)end;return f end
local function aN(a,c,z,aD,q)bh(ez(a,c,z,q,z>60 and 44 or z>12 and 20 or 12),aD or 1)end
local function er(bL,bz,bK,by,bA,bw,aD)local G=x(1,((by-bL)^2+(bA-bz)^2)^0.5);local m,q=(by-bL)/G,(bA-bz)/G
bh({bL-m*bK*0.6-q*bK,bz-q*bK*0.6+m*bK,by+m*bw*0.6-q*bw,bA+q*bw*0.6+m*bw,by+m*bw-0,bA+q*bw,by+m*bw*0.6+q*bw,bA+q*bw*0.6-m*bw,bL-m*bK*0.6+q*bK,bz-q*bK*0.6-m*bK},aD)
end
local function go(a,c,l,t,bi)for m=bi,l+t-1,bi do A({a+B(m,l),c+x(0,m-l),a+x(0,m-t),c+B(m,t)})end
end
local function f8(a,c,l,t,bi)H.hatch(a,c,a,c+t,a+l,c+t,a+l,c,bi or 3)end
at.box,at.shape,at.ball,at.limb,at.slope,at.lines,at.oval,at.soft,at.path,at.mark=eb,bh,aN,er,go,f8,ez,dJ,A,aV
function at.solid(a,c,l,t)bh({a,c,a+l,c,a+l,c+t,a,c+t},1)end
function at.tree(a,c,w,fV)H.tree(a+c,c-a,w,fV)end
function at.man(...)return(j.F[4081]or j.cold(4081,function()return aN,er,x,B,A,bh end))(...)end
function at.house(...)return(j.F[4082]or j.cold(4082,function()return H,eb,aV,A,bh end))(...)end
function at.water(a,c,m,q)for e=-1,1 do A({a-m*0.5+e*5,c+e*q*0.42,a+m*0.4+e*4,c+e*q*0.42})end;bh(dJ({a-m,c+2,a-m*0.5,c-q,a+m*0.4,c-q*0.8,a+m,c-2,a+m*0.6,c+q,a-m*0.5,c+q*0.8}),2)end
function at.wheat(a,c)local f={};for e=-1,1 do local m=a+e*8;for r,s in ipairs({m,c,m,c-15,m-3,c-19,m,c-12,m+3,c-18,m,c-9,m-4,c-14,m,c-7,m,c})do f[#f+1]=s end end;A(f)end
function at.hill(a,c,l,t)local f={};for e=0,8 do local o=e/8;f[#f+1]=a-l+2*l*o;f[#f+1]=c-t*ce(cB*o)end;for e=5,7 do local o=e/8;local m,q=a-l+2*l*o,c-t*ce(cB*o);A({m,q+2,m+4,q+t*0.55});A({m-5,q+1,m,q+t*0.6})end;A(f);aV(f)end
function at.lamp(a,d,t)bh({a-7,d-t,a+7,d-t,a+5,d-t+14,a-5,d-t+14},2);bh({a-9,d-t,a,d-t-7,a+9,d-t},1)for e=0,6 do local m=cB*(0.1+e*0.8/6);A({a+cL(m)*14,d-t+8+ce(m)*12,a+cL(m)*30,d-t+8+ce(m)*26})end
at.solid(a-1.5,d-t+14,3,t-14);at.solid(a-5,d-5,10,5)
end
local fq={{'¯ '},{'€Fﬂ’ÕÃT'},{'–•eES]'},{'–ëˇ!'}}function at.seal(...)return(j.F[4083]or j.cold(4083,function()return h,at,b,fq,aN,cL,aV,A,cB,bh,ce end))(...)end
local aM={over=nil,seen={}}b.Rules=aM
local cH={}aM.PAGE=cH
function aM.add(ah,cW,...)cH[ah]={cW,...}end
function aM.page(ah,c)local d0={{'–ßwÔ]'},{'˛ '},{'–ßt›uM['}}
local z=cH[ah]for e=2,#z do
b.bold(16,c,h(d0[e-1][1],d0[e-1][2]),448,22);b.ink(16,c+30,60,2)c=b.wrap(h(z[e][1],z[e][2]),c+36,444,24)+12
end
return c
end
function aM.gate(ah)local z=cH[ah]if aM.seen[ah]and aM.over~=ah then return false end
b.header(h(z[1][1],z[1][2]),h(''))aM.page(ah,84)b.btn(8,600,464,70,h('¿'),function()aM.seen[ah]=1;aM.over=nil;b.dirty=true end)return true
end
function aM.mark(ah,a,c,bS)a,c=a or 440,c or 67
b.cut(a,c,30,28);b.box(a,c,30,28);b.bold(a,c+3,'?',30,20,true)
b.hit(a,c,30,28,bS or function()aM.over=ah end,'?')end
j.reg('art',{reset=function()aM.over,aM.seen=nil,{}end,extra=function()return aM.seen end,setExtra=function(a)aM.over,aM.seen=nil,a or{}end,})
end
do
local b=j.V
local S,az,as,fs=b.Scene,b.Jobs,b.Transit,b.Week
if not(S and az and as)then return end
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local h=b.L
local y,an,b2,Y=b.World,b.Civic,b.Know,b.Hero
local K=S.dice
local function Q(s)return h(s[1],s[2])end
local function L()return b.elapsed or 0 end
local T={cur=nil,next=21,no=0,road=0,work=14,count=0}b.Trip=T
function T.away()local g=T.cur;return g~=nil and y.S(b.hero)==g.c end
function T.hotel(k)local g=T.cur;if b.Runs and b.Runs.cur and b.Runs.cur.at and k==b.Runs.cur.to then return true end;return g~=nil and k~=nil and k==g.c and L()<=g.e+1 end
local function aP()local g=T.cur;return g and x(0,g.e-L())or 0 end
local ag={work={{'∆≈hs~'},{'–¢j*TˆRVh˘FAÔUÙSVFXihCS“Cƒ.'},5},
study={{' '},{'–£QRV^@SFi«P DYVhA›u˘CD« XNÀ.'},8},fair={{'∆ƒDÀ'},{'¿ZuFi√qˆA TTG¯EKÓ»VqpXNIÛ'},4},
audit={{'*HÒ'},{'ı“j&Õ›u˘RC~«[W›u˘jG–†LMÃI.'},5},aid={{' ˇ'},{'–¢jRCQN ≈fÁŒË]FOhJ.'},6},
}T.KIND=ag
local fm={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local c5={{{'–†yOIhD]*EoÀ'},4,22,3,4,{craft=2},{'˙∆NJI·JdIŸG˜]r¡ÕDÛ'},{stress=6},{'–õ&@NJh·J”ItGıHWyÚt ˘^.'},'work'},
{{'–ßWË√ŒADLj'},2,6,2,5,'pal',{'˛“Nt DTÔPj OÓÚFœENPÙL.'},{mood=4},{'–ìViZAEÂJG–¢ÊCK’].'},'work'},
{{'˙DQ[Î]ÔˆWU'},6,34,3,0,{stress=8},{'¯ˆ s~Ù√G€RŸFCLN[*.'},nil,nil,'work'},{{'˜KW‹‡Œ oUH'},2,10,4,4,{fame=2,mood=6},{'˙W F‰¡F=SqÓJf˚˝S¸.'},{stress=10,p=-1},{'¿O ÓJ[ uG˙ —ç^ﬁÚCAU.'},'work'},
{{'Ïp»¡FwVi«'},5,14,2,0,{craft=2},{'–¢NOIuZdFJCpÚ∆◊NÛ'},nil,nil,'study'},{{'ıLPÙMJ^ J'},4,12,2,4,{craft=2},{'¯=›&BDB…jG–óQE^RdIÛ'},{energy=-4},{'€ﬁÔA∆⁄‡UG–ëŸXTIÂBd‹N.'},'study'},
{{'Ï»ÿ‰*H—ÑÃi'},1,6,3,4,{fame=1,mood=6},{'¿H—ÑÃirYJqÓJf˚ıX —çwA√It¸.'},{stress=6},{'˙NÕÎDO&˘CNGıCCA∆]D.'},'study'},
{{'¿^I”+*E'},3,8,2,5,'pal',{'€ y—äAA=u˘WjAKŸ.'},{mood=4},{'–¢LI…K&NCÿ¡.'},'study'},
{{'˙ACZu'},4,18,2,0,{mood=8},{'€PSAoFXOÙDM TÀFATÀFXO XR¡ﬁœJ.'},nil,nil,'fair'},
{{'ıD»WÿœEDUÍ'},5,20,3,5,{fame=2},{'˛ y+ﬁ DUBYG˛-wÀZ@CyO˘qD.'},{stress=5},{'¿~AÿG˜‰ZFCÃIÿ.'},'fair'},
{{'–†»T'},2,8,2,5,'pal',{'˙Ô TÀPjPLÔA Ã^ÎyeÛ'},{mood=-2},{'˛TAÚNG˜¡Õ›≈Œ.'},'fair'},
{{'¿~XNIVoÀﬁW”+'},2,8,4,6,{craft=3},{'–ßYWENH Hﬂ∆o‘Gıj QZ.'},{p=-2,stress=8},{'ıdr‰ZAƒG˙UIŸÿFÿ¡.'},'fair'},
{{'¿~«IC=‡Œ'},5,16,2,4,{craft=2},{'˙oqX CÈ ÀZA√IO.'},{stress=6},{'¿F&F&œG–óQELI‘rÈ.'},'audit'},
{{'¿LÃM»A∆‡'},4,22,2,0,{mood=2},{'¿Ej@√F∆‡CDEeq~∆¡=›T.'},nil,nil,'audit'},
{{'–†Vi÷‡VˇT'},2,6,3,5,'pal',{'˙ J —ç⁄Eÿ‰BNC~.'},{stress=4},{'˙‹G–òAUIŒ.'},'audit'},{{'¿o«IuÒq…jNM'},1,2,-4,0,'bribe',{'˛uÒ ¡F∆CS.'},nil,nil,'audit'},
{{'¿o«Iˆ L+'},6,28,3,0,{fame=3,craft=2},{'¿”+& s¡ DeG¿HDEKViM.'},nil,nil,'aid'},{{'˙—ä»J&Ci'},5,22,3,2,{trust=3,mood=6},{'ÏQZA˘jF¡^q√ŒWV^.'},{health=-4},{'˝e OG˙OﬂdPSAK ≈AÁŒÛ'},'aid'},
{{'¯÷√ŒW√¡'},3,12,2,5,'pal',{'–ßL’@UIuAKOACd.'},{mood=2},{'˙AAP¡ﬁSG¯CQJEoV.'},'aid'},
{{'¿⁄«IE^‹e'},2,6,0,0,{stress=-12,mood=8},{'€ sZpIHﬂ=DÁF=ÁEXS”.'},nil,nil},{{'˙ÂAA·o˘@^h¬∑ $4'},1,2,0,0,'gift',{'¿HÍ˘PJ BdGıÀﬁRœEÛ'},nil,nil},
}T.ACT=c5
local fb={{''},{' ˘'},{''},{'˘'},{''}}local function dn(m,q)local bL,bz=y.xy(y.Cities()[m].cells[1]);local by,bA=y.xy(y.Cities()[q].cells[1])
return x(1,math.abs(bL-by)+math.abs(bz-bA))end
local function cx(m,q)local a3
for J,c3 in ipairs(as.listTickets(m,q))do if c3.hours>0 and c3.seats>=0 and(not a3 or c3.hours<a3)then a3=c3.hours end end
return Z(a3 or O(dn(m,q)*0.6),2,30)
end
T.hours=cx
function T.place(...)return(j.F[4084]or j.cold(4084,function()return y,K,dn,B end))(...)end
local function gb()local D,f=az.current,b.person
if not D or T.cur or L()<T.next or(D.weeksWorked or 0)<3 or(f.illness or 0)>0 or y.S(b.hero)~=D.cid then return false end
if(b.Politics and b.Politics.mayorCid>0)or(D.tier or 1)<2 and K(4)>1 then return false end
local bI=fm[az.role(D.roleId)[2]]if not bI then return false end
local e=bI[K(#bI)]local k=T.place(D.cid,e)if not k then return false end
T.next=L()+75+K(60)return S.push('trip_offer',{c=k,k=e,m=x(2,O(D.weeklyPay*0.06)),n=ag[e][3]+K(3)})
end
local function ds(...)return(j.F[4085]or j.cold(4085,function()return az,ag,h,Q,as,T,b,y,F,cx,L end))(...)end
T.go=ds
function T.shift()local g,D,f=T.cur,az.current,b.person
if not g or L()>g.e then return 0 end
if D and not g.f then D.lastShiftDay=L();D.shiftsDone=(D.shiftsDone or 0)+1 end
if g.d~=L()then g.p=g.p+1;f.energy=x(0,f.energy-14)end
f.cash=f.cash+(g.m or 0)return 1
end
function T.act(...)return(j.F[4086]or j.cold(4086,function()return c5,j,an,az,b2,h,fb,S,Q,T,b,fs,K,x,L end))(...)end
function T.grade()local g=T.cur;local r=g.p/g.n;return r<0.6 and 1 or r<1 and 2 or r<1.5 and 3 or 4 end
local function fU(...)return(j.F[5001]or j.cold(5001,function()return Y,az,b2,h,S,T,b,Z,B,L,O end))(...)end
function T.back()local g=T.cur
if not g then return false end
return j.tx(function()local k=y.S(b.hero)T.quiet=true
local bW=k==g.h or as.ride(cx(k or g.c,g.h),'ride',y.Cities()[g.h].cells[1])T.quiet=nil
if not bW then return true end
fU();b.Items.syncHousing()b.screen=S.q[1]and'scene'or'place'return true
end)end
function T.owner(...)return(j.F[5002]or j.cold(5002,function()return j,az,ag,h,T,b,y,dn,ds,x,O end))(...)end
S.later('trip_offer:must trip_end:must:quiet road_chess road_cards road_child road_stop road_case road_song road_buffet road_talk job_boss job_new job_idea job_feast',105,function()return az,ag,h,S,Q,T,b,K,ds,x,B,L,O end)local cJ={'chess','cards','child','stop','case','song','buffet','talk'}function T.met(t)if T.quiet or b.Runs and b.Runs.quiet or t<3 or L()<T.road or K(100)>55 or not b.person.alive then return end
local e=cJ[K(#cJ)]if e==T.last then e=cJ[K(#cJ)]end
if S.push('road_'..e,{c=y.S(b.hero)})then T.last=e;T.road=L()+6;b.screen='scene'end
end
local d7={'job_boss','job_new','job_idea','job_feast'}local function bE()if gb()then return end
local D=az.current
if D and not T.cur and L()>=T.work and(D.weeksWorked or 0)>=2 and K(3)==1 then
local e=d7[K(#d7)]if e~=T.lastw and S.push(e,{f=K(2)==1})then T.lastw=e;T.work=L()+40+K(30)end
end
end
local function bl(J,ac)local g=T.cur
if not g then return end
local bb=y.S(b.hero)if L()==g.e and bb==g.c and ac and not ac.stopReason then ac.stopReason=h('˛^◊HÌsuUG¿iB^.')end
if L()>g.e+4 then
T.cur=nil
b.log(h('˛^◊HT'),h('€RCÒÔpIWH.'))if bb~=g.h then b.Items.onHexEnter(b.hero)end
end
end
local function dF(...)return(j.F[5003]or j.cold(5003,function()return c5,ag,h,Q,T,b,y,F,aP,L end))(...)end
j.reg('trips',{reset=function()T.cur,T.msg,T.next,T.no,T.road,T.work,T.count=nil,nil,21,0,0,14,0 end,week_end=bE,day_step=bl,extra=function()return{c=T.cur,n=T.next,o=T.no,r=T.road,w=T.work,k=T.count}end,
setExtra=function(a)T.msg=nil;T.cur,T.next,T.no,T.road,T.work,T.count=a.c,a.n or L()+21,a.o or 0,a.r or 0,a.w or L()+14,a.k or 0;if T.cur then b.Items.syncHousing()end end,deal_cards=function(aG)local g=T.cur
if g then aG[#aG+1]={h('˛^◊HTF')..y.title(y.Cities()[g.c])..': '..g.p..'/'..g.n..h(',  ')..aP(),b.go('mission')}end
end,screens={mission=dF},})
end
do
local b=j.V
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local h,ak=b.L,b.roll
local y,an,b2,Y,aL,S,c9=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene,b.Story
local K=S.dice
local function Q(s)return h(s[1],s[2])end
local I={own={},before={},life={},seen={},ruin=nil}b.Past=I
local aO,ef
local function L()return b.elapsed or 0 end
local function bm(p)local g=y.Countries()[p];return g and y.title(g)or'?'end
local function cP(f,aA,n)return f.sex==2 and n or aA end
local db={{'BKÔˆ‹O&˘'},{'B≈&'},{'B‰ŸqKo'},{'-BƒDSB∆O'},{'BŒCtŸ'}}
local a8={{'˜L ŸOT'},{'¿iVhz'},{'˛ '},{'–ó '}}function I.world()local ah=b.seed..':'..b.base..':'..b.nations..':'..(b.totalHex or 0)if aO and ef==ah then return aO end
local aa,bF={},y.Countries()local p=#bF
for e=1,4 do
local c=b.base-84+(e-1)*20+ak(e,901,13)if ak(e,902,100)<=(e==4 and 85 or 72)and p>0 then
local m,q=ak(e,903,p),nil
for D=0,p-1 do local a=(m+D+ak(e,904,p))%p+1;if a~=m and(not q or bF[m].adj and bF[m].adj[a])then q=a;if bF[m].adj and bF[m].adj[a]then break end end end
local v=B(b.base-1,c+1+ak(e,905,5))if c<b.base-1 then aa[#aa+1]={k='war',y=c,e=v,a=m,b=q,w=q and(ak(e,906,2)==1 and m or q)or m,why=ak(e,907,#db)}end
end
end
for e=1,3 do
if ak(e,911,100)<=80 then local c=b.base-76+(e-1)*25+ak(e,912,18);if c<b.base then aa[#aa+1]={k='flu',y=c,e=B(b.base-1,c+ak(e,913,2)-1),nm=ak(e,914,#a8)}end end
if ak(e,915,100)<=70 then local c=b.base-70+(e-1)*24+ak(e,916,16);if c<b.base then aa[#aa+1]={k='slump',y=c,e=B(b.base-1,c+1+ak(e,917,3))}end end
end
for g=1,p do
for e=1,2 do if ak(g*10+e,921,100)<=45 then local c=b.base-66+(e-1)*32+ak(g*10+e,922,26);if c<b.base then aa[#aa+1]={k='hunger',y=c,e=c,a=g}end end end
end
table.sort(aa,function(a,c)if a.y==c.y then return a.k<c.k end;return a.y<c.y end)aO,ef=aa,ah
return aa
end
local function gq(v)return v.y==v.e and tostring(v.y)or v.y..'-'..v.e end
function I.eventText(v)if v.k=='war'then
if not v.b then return h('–ìO◊TP=F')..bm(v.a)end
return h('ı: ')..bm(v.a)..h('  ')..bm(v.b)..', '..Q(db[v.why or 1])..h('G¿y+f')..bm(v.w)elseif v.k=='flu'then return Q(a8[v.nm])..h('F—çtPE DO=')
elseif v.k=='slump'then return h('–úHÿhzpFs~ D«')end
return h('¯HhAY~F')..bm(v.a)end
local function bb(v,g)return v.k=='war'and(v.a==g or v.b==g)or v.k=='hunger'and v.a==g or v.k=='flu'or v.k=='slump'end
function I.recentWar(g,gG)local a3
for J,a4 in ipairs({I.world(),I.own})do for J,v in ipairs(a4)do if v.k=='war'and bb(v,g)and b.year-v.e<=gG then a3=v end end end
return a3
end
local dV={war={'–§H*H¡ÙL’‹e@ G–¶S›ÂrA…·J”FKVoBMSRCÒÔd.'},
quake={'–ótNUCZ”IeWÀG–£DAOFÃÁEDUqFwPrÛ'},fire={'¿Ê ¡ XW‡BW‡“HC‘ÈFKÌ…¡[P ÀG˜iSECNA^V.'},
flood={'¿Xo*HJE]ˆGı~BBB+SˆqÃB&&CŸ˘P√CË·j.'},}local e1={war={''},quake={''},fire={'ÁhK'},flood={'‰Â*Xo'}}
function I.makeRuin(k)local o=y.Cities()[k]local dO=I.recentWar(o.country,9)local e=dO and'war'or({'quake','fire','flood'})[ak(k,931,3)]I.ruin={cid=k,k=e,y=dO and dO.e or b.base-1,n=o.pop}local bb=#I.before+1;while bb>1 and I.before[bb-1][1]>I.ruin.y do bb=bb-1 end
table.insert(I.before,bb,{I.ruin.y,y.title(o)..': '..Q(dV[e])})o.basePop=o.basePop or o.pop
o.live=x(60,F(o.pop*0.42));o.children,o.seniors=nil,nil
end
function I.ruinText(k)local z=I.ruin
if not z or z.cid~=k or I.ruinLevel(k)<=0 then return nil end
return Q(e1[z.k])..', '..z.y,Q(dV[z.k])..h(' ˝E+ ÃIZA')..b.num(z.n)..h(' .')end
function I.ruinLevel(k)for J,aA in ipairs(c9.mods)do if aA.cid==k and aA.ruin and aA.left>0 then return F(100*aA.left/aA.total)end end
return 0
end
local function gi(o,G)local av=I.ruinLevel(o.id or 0)if av<=0 or o.ghost then return end
for e,d in pairs(o.services)do
local f3=e==1 and av<85 or e==10 or e==4 and av<70 or e==3 and av<55 or e==16 or av<25
an.setOpen(o,e,f3 and x(1,d.open-F(d.open*av/130))or 0)
end
end
local cp={{1,{''},1},{2,{' ]hDL'},1},{3,{'ÃtPËDL'},1},{4,{''},1},{5,{' '},1},{5,{'DÁˇ^'},1},{6,{'&^*A='},1,1905},{7,{' ˆ'},1},{7,{'ÙdVˇT'},1},
{8,{'rCA∆X^@i'},1},{9,{' '},1},{9,{'O]^W X^'},1},{10,{'i&^q—Ñ=ˇ^'},1},{11,{'NV~^P›ui'},2},{12,{'◊MHPÕÁ&˘'},1},{12,{'—Ñ'},3},{13,{'MStP@L'},2},{14,{'ptﬁRXz'},2},
{15,{'‹ehN'},2},{16,{'ﬁOFAAQ'},2},{17,{'u¡HÎŸ&'},1,1910,1},{18,{'~‰~^'},1,1900,1},{19,{'—Ñ¡'},1,1925,1},{20,{'∆À…DYV'},1},{20,{'*TFUB“¡R'},1},{21,{'∆DH'},1},{23,{' —Ñ—Ñ'},1,1895},
{25,{'¡Hq∆ '},1},{26,{'∆Â˘h~'},1,1800,1},{22,{'∆ƒpMS^ ˘U'},3,1965},}local c6={village={fam=1,only=1,who={''},jobs={{8,{'rCA∆X^@i'}},{4,{'X&^*E”+'}}}},
lame={fam=3,unfit=1,child={9,{'–£J{a}W G¯⁄BHdFﬂK-ÿt.'}}},face={fam=3,last={2,{'¿ÊP@^G€ÃAK+{}FŸ˘EDA…S.'}}},
lungs={fam=2,unfit=1,jobs={{3,{'∆s~F*'}},{6,{'   ˘'}}},last={1,{'˛SIX s~⁄EGıORpJ ˚U÷ÿ¸qKLÔ@ .'}}},
deaf={unfit=1,jobs={{7,{'ÙdVˇT'}}},child={6,{'¿”CiA‰JWG–ú DJ“FJ˘ DÚÛ'}}},debt={fam=1,noDad=1,last={0,{'–£L X˘G˙DJpI—ÑjZF  BA$180@Y.'}}},
prison={stop=3,last={2,{'˜G˝B~BB¡FMJ{a}›f“j 4112.'}}},heir={last={0,{'¿pEXRXz:@ÿˆH=“¡Ì·ZB^G˙“¡COC…J{a}.'}}},
refugee={last={0,{'–ìO&˘B]ˆF~oﬁSÎÿWW”+^G˜”+rÒÔRs.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'˜pÚÙDG–®oSI·ZFKAsJ.'}}},
sailor={fam=2,jobs={{26,{'QH^Î˚–ß¸'}},{6,{'Ëo^ XSUA˚–ß¸'}}},last={0,{'˚–ßÀ¸WpÚ∆LœGı√C›^◊.'}}},
outcast={fam=3,edu=3,who={'—Ñ'},jobs={{16,{'K¡ŒWN¡Õ‡XiMS]Eyˇ√ '}},{11,{'›uiCX˘fKpFMFy+'}}},last={0,{'˜iB X˘^*A·GÏˇ&CLpÚEÃL.'}}},
artist={fam=1,jobs={{5,{'¿pJ{a}PÃAAO˘'},0,1},{5,{'–†dpJ{a}ÙAEC'},0,1}},last={1,{'˛+Mi sJ ˆ To BYP $12.'}}},
exile={fam=2,edu=3,jobs={{13,{'MStWVÃ]D'}},{15,{'‹NFYuÌEO '}}},last={0,{'˙∆DQF~oWF~oÙt~◊G€ÚBO&˘.'}}},
farmer={fam=1,who={''},jobs={{8,{'∆ÿhtC√C@+^'}}},last={1,{'–£L@+G˙DJpIKFeBAs‡=PÕ◊Û'}}},
}local d_={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function I.noDad(bu)return c6[bu]and c6[bu].noDad~=nil end
function I.compose(f,k,bu)local br,dK,M=bu=='plain',bu=='soldier',c6[bu]or{}
if M.fam then f.familyTier=M.fam end
if M.only then f.edu=M.only elseif M.edu or f.familyTier==3 then f.edu=x(M.edu or 2,f.edu or 1)end
I.before,f.vet,f.noDad={},nil,nil
local aa=I.before
local du=y.Cities()[f.home]local bF=du.country
local ad=f.birthY
local gk=ad*13+(f.day or 1)*31+(f.m or 7)*7+f.stats[1]*3+f.stats[4]+(b.hr or 1)%997
local e=0
local function z(p)e=e+1;return ak(gk+e*17,940+e%37,p)end
local function _(c,gg,fR)aa[#aa+1]={c,h(gg,fR)}end
local l=cP(f,'','–∞')local function d(aA,n)return cP(f,aA,n)end
local ej=f.familyTier or 2
local c4=ej==1 and({{''},{'≈ÌAO'},{'¡'}})[z(3)]or ej==2 and({{''},{'˘'},{''},{''}})[z(4)]or({{''},{'‡S˘B='},{''}})[z(3)]
c4=M.who or c4
_(ad,'–†–æ–¥–∏–ª'..d('—Å—è','–∞—Å—å')..' –≤ –≥. '..y.title(du)..', –≤ —Å–µ–º—å–µ '..Q(c4)..'.','Born in '..y.title(du)..', the child of '..tostring(c4[2])..'.')local bX,bU,bp,b6=M.orphan~=nil,false,nil,nil
local cf=0
local function aQ(s)local w=Q(s);if b.ru then w=w:gsub('{a}',l):gsub('{–∏–º}',d('–∏–º','–µ–π'))end;return w end
if M.child then aa[#aa+1]={ad+M.child[1],aQ(M.child[2])}end
if bX then _(ad+7,'–†–æ–¥–∏—Ç–µ–ª–µ–π –Ω–µ —Å—Ç–∞–ª–æ. –° —Å–µ—Å—Ç—Ä–æ–π —Ä–∞–∑–≤–µ–ª–∏ –ø–æ —Ä–∞–∑–Ω—ã–º –ø—Ä–∏—é—Ç–∞–º.','The parents were gone. The sister was sent to another orphanage.')end
local a4={}for J,v in ipairs(I.world())do if bb(v,bF)and v.e>=ad and v.y<b.year then a4[#a4+1]=v end end
local function bd(v)return v.k=='war'and v.b~=nil and v.w~=bF end
local eG=false
local function eF(c)if eG then return end
eG=true
if(f.edu or 1)>=2 then _(B(c,ad+16),'–û–∫–æ–Ω—á–∏–ª'..l..' —à–∫–æ–ª—É.','Finished school.')else _(B(c,ad+12),'–®–∫–æ–ª—É –ø—Ä–∏—à'..'–ª–æ—Å—å –±—Ä–æ—Å–∏—Ç—å: –Ω–∞–¥–æ –±—ã–ª–æ —Ä–∞–±–æ—Ç–∞—Ç—å.','Had to leave school and work.')end
end
local function gw(v,ba)bU=true
local w,n=x(v.y,ad+18),v.e
bp,b6=w,n
local bC=z(5)if f.sex==2 and bC<=2 then bC=3 end
local ap=({{' '},{''},{''},{'A=qXO'},{''}})[bC]
if f.sex==2 and bC==3 then ap={'+√H'}end
if(f.edu or 1)>=3 and not M.edu and w<=ad+22 and z(100)<=70 then
f.edu=2
_(w,'–£—á–∏–ª'..d('—Å—è','–∞—Å—å')..' –≤ –∫–æ–ª–ª–µ–¥–∂–µ, –Ω–æ –≤–æ–π–Ω–∞ –Ω–µ –¥–∞–ª–∞ –∑–∞–∫–æ–Ω—á–∏—Ç—å: —Ñ—Ä–æ–Ω—Ç, '..Q(ap)..'.','Was at college, but the war cut it short: the front, '..tostring(ap[2])..'.')
else _(w,'–í–æ–π–Ω–∞: '..bm(v.a)..(v.b and' –∏ '..bm(v.b)or'')..'. –£—à'..d('—ë–ª','–ª–∞')..' –Ω–∞ —Ñ—Ä–æ–Ω—Ç, '..Q(ap)..'.','War: '..bm(v.a)..(v.b and' and '..bm(v.b)or'')..'. Went to the front, '..tostring(ap[2])..'.')end
local cE=x(1,n-w+1)Y.gainCraft(f,24,B(46,16+cE*6+(bC==2 and 8 or 0)))
if bC==3 then Y.gainCraft(f,12,14)elseif bC==4 then Y.gainCraft(f,6,12);Y.gainCraft(f,19,12)elseif bC==5 then Y.gainCraft(f,17,14)end
f.stats[2]=B(10,f.stats[2]+1)local cs=dK and 60 or z(100)if cs<=28 then
_(B(n,w+1),'–†–∞–Ω–µ–Ω–∏–µ. –ß–µ—Ç—ã—Ä–µ –º–µ—Å—è—Ü–∞ –≤ –≥–æ—Å–ø–∏—Ç–∞–ª–µ, –ø–æ—Ç–æ–º —Å–Ω–æ–≤–∞ —Å—Ç—Ä–æ–π.','Wounded. Four months in hospital, then back to the ranks.');if br then f.health=84 end
elseif cs<=38 and br then
_(B(n,w+1),'–ö–æ–Ω—Ç—É–∑–∏—è –ø–æ–¥ –æ–±—Å—Ç—Ä–µ–ª–æ–º. –° —Ç–µ—Ö –ø–æ—Ä –ø–ª–æ—Ö–æ —Å–ø–∏—Ç'..d('—Å—è','—Å—è')..'.','Shell shock under fire. Sleep has been poor since.');f.traits.shell=true;f.stress=26
elseif cs<=44 and br then
_(B(n,w+1),'–û—Å–∫–æ–ª–æ–∫ –≤ –∫–æ–ª–µ–Ω–µ. –ö–æ–º–∏—Å—Å–æ–≤–∞–ª–∏, —Ö—Ä–æ–º–æ—Ç–∞ –æ—Å—Ç–∞–ª–∞—Å—å.','A splinter in the knee. Discharged with a limp.');f.traits.lame=true
end
local eX=not bd(v)local dx=z(100)<=24+(bC==2 and 14 or 0)f.vet={y=n,w=eX and 1 or 0,m=dx and 1 or 0}if eX then _(n,'–ü–æ–±–µ–¥–∞. –í–µ—Ä–Ω—É–ª'..d('—Å—è','–∞—Å—å')..(dx and' —Å –º–µ–¥–∞–ª—å—é: –≤ –≥–æ—Ä–æ–¥–µ –∑–¥–æ—Ä–æ–≤–∞—é—Ç—Å—è –ø–µ—Ä–≤—ã–º–∏.'or' –¥–æ–º–æ–π: –≤–µ—Ç–µ—Ä–∞–Ω–æ–≤ –∑–¥–µ—Å—å —É–≤–∞–∂–∞—é—Ç.'),'Victory. Came home'..(dx and' with a medal: people greet you first.'or': veterans are respected here.'))
else _(n,'–í–æ–π–Ω–∞ –ø—Ä–æ–∏–≥—Ä–∞–Ω–∞. –í–µ—Ä–Ω—É–ª'..d('—Å—è','–∞—Å—å')..' —Ç–∏—Ö–æ: –æ —Ñ—Ä–æ–Ω—Ç–µ –∑–¥–µ—Å—å –Ω–µ —Å–ø—Ä–∞—à–∏–≤–∞—é—Ç. –ù–æ —Å—Ç—Ä–µ–ª—è—Ç—å –∏ –º–æ–ª—á–∞—Ç—å –Ω–∞—É—á'..d('–∏–ª—Å—è','–∏–ª–∞—Å—å')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for J,v in ipairs(a4)do
local ba=v.y-ad
local d9=v.e-ad
if v.k=='war'then
local cY=f.familyTier==3
if d9<16 then
local r=z(100)if cY and(r>40 or not br)then _(x(ad+1,v.y),'–í–æ–π–Ω–∞. –†–æ—è–ª—å –∑–∞–∫–æ–ª–æ—Ç–∏–ª–∏ –¥–æ—Å–∫–∞–º–∏ –∏ –≥–æ–¥ –∂–∏–ª–∏ –Ω–∞ –¥–∞—á–µ.','War. The piano was boarded up and the family spent a year in the country.')
elseif br and r<=12 and not bX then
bX=true;_(x(ad,v.y),'–í –≤–æ–π–Ω—É –ø–æ–≥–∏–±–ª–∏ —Ä–æ–¥–∏—Ç–µ–ª–∏. –î–∞–ª—å—à–µ –¥–µ—Ç—Å–∫–∏–π –¥–æ–º.','Both parents were killed in the war. Then came the orphanage.')elseif br and r<=40 then _(x(ad,v.y),'–û—Ç–µ—Ü —É—à—ë–ª –Ω–∞ –≤–æ–π–Ω—É –∏ –Ω–µ –≤–µ—Ä–Ω—É–ª—Å—è. –ú–∞—Ç—å —Ä–∞–±–æ—Ç–∞–ª–∞ –≤ –¥–≤–µ —Å–º–µ–Ω—ã.','Father went to war and never returned. Mother worked two shifts.');f.noDad=true;f.familyTier=x(1,f.familyTier-1)
elseif r<=70 then _(x(ad+1,v.y),'–í–æ–π–Ω–∞. –≠–≤–∞–∫—É–∞—Ü–∏—è, —á—É–∂–æ–π –¥–≤–æ—Ä, —Ö–ª–µ–± –ø–æ –∫–∞—Ä—Ç–æ—á–∫–∞–º.','War. Evacuation, a strange yard, bread on coupons.');f.stats[2]=B(10,f.stats[2]+1)else _(x(ad+1,v.y),'–í–æ–π–Ω–∞ –ø—Ä–æ—à–ª–∞ —Å—Ç–æ—Ä–æ–Ω–æ–π, –Ω–æ –∏–≥—Ä—É—à–∫–∏ –±—ã–ª–∏ –∏–∑ –≥–∏–ª—å–∑.','The war passed at a distance, but the toys were shell cases.')end
elseif not bU and d9>=18 and ba<=42 and f.age>v.e-ad-1 then
eF(v.y)local r=dK and(v.e>=b.year-3 and 1 or 75)or z(100)if M.unfit then _(x(v.y,ad+18),'–í–æ–π–Ω–∞. –ö–æ–º–∏—Å—Å–∏—è –ø–æ—Å–º–æ—Ç—Ä–µ–ª–∞, –≤–∑–¥–æ—Ö–Ω—É–ª–∞ –∏ –Ω–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –≤–∑—è–ª–∞.','War. The medical board looked, sighed and did not send you to the front.')
elseif r<=(f.sex==2 and 38 or 62)then gw(v,ba)elseif cY and r<=88 then _(x(v.y,ad+16),'–í–æ–π–Ω—É –ø—Ä–æ–≤–µ'..d('–ª','–ª–∞')..' –≤ –æ—Ç–¥–µ–ª–µ —Å–Ω–∞–±–∂–µ–Ω–∏—è: –±—É–º–∞–≥–∏, –ø–µ—á–∞—Ç–∏ –∏ —á—É–∂–∏–µ —Å–∞–ø–æ–≥–∏.','Spent the war in the supply office: papers, stamps and other people\'s boots.');Y.gainCraft(f,11,14)
elseif cY then _(x(v.y,ad+18),'–ù–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –ø–æ–ø–∞–ª'..l..': —Å–µ–º–µ–π–Ω—ã–π –≤—Ä–∞—á –Ω–∞—à—ë–ª –ø–ª–æ—Å–∫–æ—Å—Ç–æ–ø–∏–µ —Å—Ä–∞–∑—É —Ç—Ä—ë—Ö —Å—Ç–µ–ø–µ–Ω–µ–π.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif r<=88 and M.jobs then _(x(v.y,ad+16),'–í–æ–π–Ω–∞. –†–∞–±–æ—Ç—ã –ø—Ä–∏–±–∞–≤–∏–ª–æ—Å—å, –ª—é–¥–µ–π —É–±–∞–≤–∏–ª–æ—Å—å.','War. More work and fewer people to do it.')
elseif r<=88 then _(x(v.y,ad+16),'–í–æ–π–Ω—É –ø—Ä–æ—Ä–∞–±–æ—Ç–∞–ª'..l..' –Ω–∞ –∑–∞–≤–æ–¥–µ: –¥–≤–µ–Ω–∞–¥—Ü–∞—Ç—å —á–∞—Å–æ–≤ —É —Å—Ç–∞–Ω–∫–∞.','Spent the war in a factory: twelve hours a day at the machine.');Y.gainCraft(f,3,16);f.stress=18
else _(x(v.y,ad+18),'–û—Ç –ø—Ä–∏–∑—ã–≤–∞ —Å–∫—Ä—ã–ª'..d('—Å—è','–∞—Å—å')..' —É –ª–µ—Å–æ—Ä—É–±–æ–≤. –û–± —ç—Ç–æ–º –Ω–µ —Ä–∞—Å—Å–∫–∞–∑—ã–≤–∞–µ—Ç.','Hid from the draft with lumberjacks. Does not talk about it.');Y.gainCraft(f,4,14)end
elseif not bU and ba>17 then _(v.y,'–í–æ–π–Ω–∞. –î–µ–∂—É—Ä—Å—Ç–≤–∞ –Ω–∞ –∫—Ä—ã—à–∞—Ö, –ø–∏—Å—å–º–∞ –∏ –æ—á–µ—Ä–µ–¥–∏.','War. Night watches on the roofs, letters and queues.')elseif not bU and cY then _(x(v.y,ad+14),'–í–æ–π–Ω–∞. –£—Ä–æ–∫–∏ –ø–µ—Ä–µ–Ω–µ—Å–ª–∏ –≤ –ø–æ–¥–≤–∞–ª, –¥–∏–∫—Ç–∞–Ω—Ç—ã –ø–∏—Å–∞–ª–∏ –ø–æ–¥ —Å–∏—Ä–µ–Ω—É.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not bU then _(x(v.y,ad+14),'–í–æ–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥, –Ω–æ—Ä–º–∞ –≤–∑—Ä–æ—Å–ª–æ–≥–æ –∏ –ø–∞—ë–∫ –ø–æ–¥—Ä–æ—Å—Ç–∫–∞.','A war plant: an adult quota and a teenager\'s ration.');Y.gainCraft(f,3,8)end
elseif v.k=='flu'then
local r=z(100)if ba<=15 and br and r<=26 and not bX then bX=true;_(x(ad+1,v.y),Q(a8[v.nm])..' —É–Ω–µ—Å–ª–∞ —Ä–æ–¥–∏—Ç–µ–ª–µ–π. –î–µ—Ç—Å–∫–∏–π –¥–æ–º, –∫–æ–π–∫–∞ —É –æ–∫–Ω–∞.',Q(a8[v.nm])..' took both parents. An orphanage, a bed by the window.')
elseif r<=50 and br and r>42 then _(x(ad+1,v.y),Q(a8[v.nm])..': –±–æ–ª–µ–ª'..l..' —Ç—è–∂–µ–ª–æ, –ª—ë–≥–∫–∏–µ –æ—Å—Ç–∞–ª–∏—Å—å —Å–ª–∞–±—ã–º–∏.',Q(a8[v.nm])..': a hard illness that left weak lungs.');f.traits.lungs=true
elseif r<=75 and ba>17 then _(x(ad+1,v.y),Q(a8[v.nm])..'. –ü–æ–≤—è–∑–∫–∏, –ø—É—Å—Ç—ã–µ —É–ª–∏—Ü—ã, —Ä–∞–±–æ—Ç–∞ —á–µ—Ä–µ–∑ –¥–µ–Ω—å.',Q(a8[v.nm])..'. Masks, empty streets, work every other day.')
elseif r<=75 then _(x(ad+1,v.y),Q(a8[v.nm])..'. –ü–æ–ª–≥–æ–¥–∞ –±–µ–∑ —à–∫–æ–ª—ã –∏ –≥–æ—Å—Ç–µ–π.',Q(a8[v.nm])..'. Half a year without school or visitors.')elseif ba>=16 then _(v.y,Q(a8[v.nm])..': –ø–æ–º–æ–≥–∞–ª'..l..' –≤ –±–æ–ª—å–Ω–∏—Ü–µ, –Ω–æ—Å–∏–ª'..l..' –≤—ë–¥—Ä–∞ –∏ –ø–∏—Å—å–º–∞.',Q(a8[v.nm])..': helped in the hospital, carrying buckets and letters.');Y.gainCraft(f,12,10)end
elseif v.k=='slump'then
if ba<=16 and br and z(100)<=55 then _(x(ad+1,v.y),'–ö—Ä–∏–∑–∏—Å: –æ—Ç–µ—Ü –ø–æ—Ç–µ—Ä—è–ª –º–µ—Å—Ç–æ, –º–µ–±–µ–ª—å –ø—Ä–æ–¥–∞–ª–∏.','The crisis: father lost his job and the furniture was sold.');f.familyTier=x(1,f.familyTier-1)elseif ba>16 and cf>=1 then cf=cf+1;if cf==2 then _(v.y,'–û–ø—è—Ç—å –∫—Ä–∏–∑–∏—Å. –°–±–µ—Ä–µ–∂–µ–Ω–∏—è —Å–≥–æ—Ä–µ–ª–∏ –∑–∞ –º–µ—Å—è—Ü, —Ä—É–∫–∏ –æ—Å—Ç–∞–ª–∏—Å—å.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif ba>16 and f.familyTier==3 then cf=1;_(v.y,'–ö—Ä–∏–∑–∏—Å. –û—Ç–µ—Ü –ø—Ä–æ–¥–∞–ª '..(v.y<1920 and'–≤—Ç–æ—Ä–æ–π —ç–∫–∏–ø–∞–∂'or'–≤—Ç–æ—Ä—É—é –º–∞—à–∏–Ω—É')..' –∏ –Ω–µ–¥–µ–ª—é –Ω–∏ —Å –∫–µ–º –Ω–µ —Ä–∞–∑–≥–æ–≤–∞—Ä–∏–≤–∞–ª.','The crisis. Father sold the second '..(v.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif ba>16 then cf=1;_(v.y,'–ö—Ä–∏–∑–∏—Å. –ë—Ä–∞–ª'..d('—Å—è','–∞—Å—å')..' –∑–∞ –ª—é–±—É—é —Ä–∞–±–æ—Ç—É: —Ä–∞–∑–≥—Ä—É–∑–∫–∞, –≥–∞–∑–µ—Ç—ã, –¥–≤–æ—Ä.','The crisis. Took any work: unloading, newspapers, yards.');Y.gainCraft(f,10,8)end
elseif v.k=='hunger'and z(100)<=70 then
if f.familyTier==3 then _(x(ad+1,v.y),'–ù–µ—É—Ä–æ–∂–∞–π. –ö –æ–±–µ–¥—É –ø–æ–¥–∞–≤–∞–ª–∏ —Å–µ—Ä—ã–π —Ö–ª–µ–± –∏ –¥–µ–ª–∞–ª–∏ –≤–∏–¥, —á—Ç–æ —Ç–∞–∫ –º–æ–¥–Ω–æ.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif f.familyTier==2 then _(x(ad+1,v.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –•–ª–µ–± —Ä–µ–∑–∞–ª–∏ –Ω–∏—Ç–∫–æ–π, —á—Ç–æ–±—ã –Ω–µ –±—ã–ª–æ –∫—Ä–æ—à–µ–∫.','A hungry year. Bread was cut with a thread to save the crumbs.')else _(x(ad+1,v.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –í–∞—Ä–∏–ª–∏ –ª–µ–±–µ–¥—É –∏ –±–µ—Ä–µ–≥–ª–∏ —Å–æ–ª—å.','A hungry year. Goosefoot soup, and salt was precious.')end
if ba<=14 and f.familyTier<3 then f.stats[1]=x(2,f.stats[1]-1);f.stats[2]=B(10,f.stats[2]+1)end
end
end
if ad+16<b.year then eF(ad+16)end
if dK and not bU then
bp,b6=b.year-2,b.year-1
_(b.year-2,'–ü–æ–≥—Ä–∞–Ω–∏—á–Ω–∞—è –≤–æ–π–Ω–∞. –í –≥–∞–∑–µ—Ç–∞—Ö –æ –Ω–µ–π —Ç—Ä–∏ —Å—Ç—Ä–æ–∫–∏, –≤–∞–º —Ö–≤–∞—Ç–∏–ª–æ –Ω–∞ –≤—Å—é –∂–∏–∑–Ω—å.','A border war. Three lines in the papers, enough for a lifetime.');Y.gainCraft(f,24,24)
elseif f.age>=20 and not bU and not M.unfit and not bX and f.sex~=2 and z(100)<=45 then _(ad+19,'–û—Ç—Å–ª—É–∂–∏–ª —Å—Ä–æ—á–Ω—É—é: –∫–∞—Ä–∞—É–ª—ã, –∫–∞—Ä—Ç–æ—à–∫–∞, —Å—Ç—Ä–µ–ª—å–±—ã.','Served his term: guard duty, potatoes, target practice.');Y.gainCraft(f,24,10)end
local cb=ad+((f.edu or 1)>=4 and 22 or 19)
if bp and bp<=cb and b6>=ad+17 then cb=B(b.year-1,x(cb,b6+2))end
if(f.edu or 1)>=4 then _(cb,'–î–∏–ø–ª–æ–º —É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç–∞.','A university degree.')elseif f.edu==3 then _(cb,'–û–∫–æ–Ω—á–∏–ª'..l..' –∫–æ–ª–ª–µ–¥–∂.','Finished college.')end
if bX then
f.noKin,f.familyTier=true,1
f.edu=B(f.edu or 1,2)f.stats[2]=B(10,f.stats[2]+1)if z(100)<=45 then _(ad+15,'–£–ª–∏—á–Ω–∞—è –∫–æ–º–ø–∞–Ω–∏—è: –Ω–∞—É—á–∏–ª–∏ –æ—Ç–∫—Ä—ã–≤–∞—Ç—å —á—É–∂–∏–µ –∑–∞–º–∫–∏ –∏ –¥–µ—Ä–∂–∞—Ç—å —è–∑—ã–∫ –∑–∞ –∑—É–±–∞–º–∏.','A street gang taught how to open locks and keep quiet.');Y.gainCraft(f,24,6);Y.gainCraft(f,3,6)end
f.cash=12+z(14)if f.housing=='relatives'then f.housing,f.homeCid='none',0 end
elseif br and f.familyTier==1 and f.cash>24 then f.cash=14+z(10)end
local c=f.edu>=3 and cb+1 or ad+16
local aY,cS={},b.year-(M.stop or 0)for J,r in ipairs(M.jobs or{})do aY[#aY+1]=r end
if not M.jobs then for J,r in ipairs(cp)do if not(f.familyTier==3 and d_[r[1]])and(f.edu or 1)>=r[3]and(r[4]or 0)<=b.year-4 and not(r[5]==1 and f.sex==2 and ad<1935)then aY[#aY+1]=r end end end
if f.edu>=3 and not M.jobs then for eo=#aY,1,-1 do if aY[eo][3]<2 and z(3)~=1 then table.remove(aY,eo)end end end
local cu=c
while c<cS-1 and#aY>0 and#aa<15 do
if bp and c>=bp and c<=b6 then c=b6+1;if c>=cS-1 then break end end
local cd=M.jobs and 1 or z(#aY);for J=1,6 do if not M.jobs and(aY[cd][4]or 0)>c then cd=cd%#aY+1 end end
local r=table.remove(aY,cd);if not M.jobs and(r[4]or 0)>c then break end
local p=B(cS-c,(c==cu and 1 or 2)+z(f.edu>=3 and 11 or 8))if M.jobs and#aY==0 then p=cS-c end
local ed=bp and c<bp and c+p>bp
if ed then p=bp-c;if M.jobs and#aY==0 then aY[1]=r end end
local av=Z(O(p*4+z(7)-x(0,b.year-c-p)*0.5),4,62)Y.gainCraft(f,r[1],av)
local aP=not M.jobs and not ed and c+p<b.year-1
local bZ=aP and({{'Ï+UCsÂŸ.'},{'–•o OiZ[.'},{'–ù–∞–¥–æ–µ–ª–æ, —É—à'..d('—ë–ª','–ª–∞')..'.','Grew tired of it and left.'},{'˜.'},d_[r[1]]and{'–òD≈U OM@Er.'}or{'ıK=N +EA’ y.'}})[z(5)]or nil
local cE=p==1 and h('')or b.years(p)if M.jobs and r[4]then aa[#aa+1]={c,aQ(r[2])..', '..cE..'.'}else _(c,'–†–∞–±–æ—Ç–∞–ª'..l..' '..aQ(r[2])..', '..cE..'.'..(bZ and' '..Q(bZ)or''),'Worked '..tostring(r[2][2])..', '..cE..'.'..(bZ and' '..tostring(bZ[2])or''))end
f.lastCraft=not aP and r[1]or f.lastCraft
c=c+p+(z(3)==1 and 1 or 0)end
f.weeksExp=x(f.weeksExp or 0,B(10,x(0,f.age-18)))if M.last then aa[#aa+1]={x(ad+17,b.year-M.last[1]),aQ(M.last[2])}end
if f.startCid~=f.home and bu~='refugee'and bu~='exile'then _(b.year,'–ü–µ—Ä–µ–µ–∑–¥ –≤ –≥. '..y.title(y.Cities()[k])..'.','Moved to '..y.title(y.Cities()[k])..'.')end
local dd={};for R,v in ipairs(aa)do dd[v]=R end
table.sort(aa,function(m,q)if m[1]==q[1]then return dd[m]<dd[q]end;return m[1]<q[1]end)for R=2,#aa do if aa[R][1]==ad and aa[R][2]:find(h('–†'),1,true)then table.insert(aa,1,table.remove(aa,R))end end
I.add(h('¯JEj·«S]h&f')..y.title(y.Cities()[k])..'.',true)end
function I.hero(f)local s=f and f.vet;return s and s.w==1 and(s.m==1 and 14 or 8)or 0 end
function I.vetText(f)local s=f and f.vet
if not s then return nil end
return s.w==1 and(s.m==1 and h('–ìHPŒF+J')or h('ıNL◊FK+MS'))or h('ıNL◊*HO]PŒ')end
function I.add(c2,dh)I.life[#I.life+1]={L(),b.year,c2,dh and 1 or nil}
if#I.life>60 then for R=2,#I.life do if not I.life[R][4]then table.remove(I.life,R);return end end;table.remove(I.life,2)end
b.dirty=true
end
function I.standing(...)return(j.F[5004]or j.cold(5004,function()return h,I,c9,b,y end))(...)end
local function gp()local f=b.person
local dq,av=0,0
for J,n in ipairs(b.Biz and b.Biz.firms or{})do if not n.illegal then dq=dq+1;av=x(av,not b.Biz.retail(n)and(n.level or 1)or 0)end end
local bN=b.Family
local es=0
for g,s in pairs(f.crafts or{})do if s>=75 then es=g end end
return{m=b.Politics and b.Politics.mayorCid or 0,f=dq,l=av,h=#aL.allProps(),e=f.edu or 1,j=(b.EduLaw and(b.EduLaw.prisonDays or 0)>0)and 1 or 0,s=bN and bN.p and bN.p.st or 0,k=bN and#bN.kids or 0,n=bN and#bN.kin or 0,r=f.cash>=2000 and 1 or 0,w=es,v=b.Jobs and b.Jobs.current and b.Jobs.current.tier>=3 and 1 or 0,u=b.Under and b.Under.rank or 0}
end
local function gz(f)local w,u=gp(),I.seen
local cm=b.Family
if u.m then
if w.m~=u.m then
if w.m>0 then I.add(h('–ò'..cP(f,'','–∞')..' —ç . ')..y.title(y.Cities()[w.m])..'.',true);S.push('fate_mayor',{c=w.m})else I.add(h('–ëÁC…—ç‹G')..y.title(y.Cities()[u.m])..'.',true)end
end
if w.f>u.f and not u.f1 then w.f1=1;I.add(h('˜ÿ¡@SfDJ')..(b.ru and cP(f,'','–∞')or'')..h('*+z&QSt.'),true);S.push('fate_firm',{c=y.S(b.hero)})elseif w.f>u.f then I.add(h('–ïˇ¡ ~ﬂSFœf')..w.f..'.')end
if w.f==0 and u.f>0 then I.add(h('¿”+CSEsÂ.'),true)end
if w.l>=3 and(u.l or 0)<3 and not u.l3 then w.l3=1;I.add(h('Ï~PH@E¡ ˘V.'),true);S.push('fate_plant',{c=y.S(b.hero)})end
if w.h>u.h then I.add(w.h==1 and h('˛UEÿ¡ Z¡.')or h('¯+·ADJEÁf')..w.h..'.',w.h==1)end
if w.e>u.e then I.add(w.e==4 and h('¿YU@^ﬁ&ÒMN.')or w.e==3 and h('˙uU›Y+.')or h('¿YU ÁŒhQ√Q.'),true)end
if w.j>u.j then I.add(h('¿zViqˆf')..(b.Prison.kind=='death'and h('L= Ó')or b.Code.span(b.EduLaw.prisonDays))..'.',true)elseif w.j<u.j then I.freed=L();I.add(h('˜VB∆y~Û'),true);if not b.Prison or b.Prison.terms<=1 or b.Prison.terms%4==0 then S.push('fate_free',{c=y.S(b.hero)})end end
if w.s>u.s and cm.p then I.add(w.s==3 and h('˜: ')..cm.p.n..'.'or w.s==2 and h('–ñ¡C√f')..cm.p.n..'.'or h('–†: ')..cm.p.n..'.',w.s==3)elseif w.s<u.s then I.add(h('€WVB~oÙSVP@^Û'),true)end
if w.k>u.k then I.add(h('–†~Z[ ¡]f')..cm.kids[w.k].n..'.',true)end
if w.n<u.n then I.add(h('¯CDJEŸ⁄ESVT.'),true)end
if w.r>u.r and not u.r1 then w.r1=1;I.add(h('¿LƒC$2000Î≈T.'),true);S.push('fate_rich',{c=y.S(b.hero)})end
if w.w>0 and u.w==0 then I.add(h('–úDLWÿœESf')..Y.craftName(w.w)..'.',true)end
if w.v>u.v and not u.v1 then w.v1=1;I.add(h('€T@Y]Df')..(b.Jobs.current.posTitle or'')..'.',true)end
if w.u>u.u then I.add(h('¿VUC“Uf')..b.Under.rankTitle()..'.',true)end
end
for J,e in ipairs({'f1','l3','r1','v1'})do w[e]=w[e]or u[e]end
I.seen=w
end
S.later('fate_mayor fate_firm fate_plant fate_free fate_rich draft',106,function()return I,S,b end)function I.serve(...)return(j.F[5005]or j.cold(5005,function()return Y,h,I,b,y,Z,K,x end))(...)end
function I.warStart(bc)local g=bc.co
local p=#y.Countries()bc.foe=p>1 and(g+K(p-1)-1)%p+1 or nil
bc.y0=b.year
end
function I.warEnd(bc)local ck=K(100)<=55+(bc.tilt or 0)local v={k='war',y=bc.y0 or b.year,e=b.year,a=bc.co,b=bc.foe,w=(ck or not bc.foe)and bc.co or bc.foe,why=1+(bc.y0 or 0)%#db}
I.own[#I.own+1]=v
local f=b.person
if f and f.vet and f.vet.live then
f.vet.live=nil;f.vet.w=ck and 1 or 0
I.add(ck and h('ı∆ƒO=:P‹eCdPDˆ T‹H.')or h('ı∆‰O=G˙RhDOˆ[RCViM.'),true)
if ck and y.S(b.hero)then b.Politics.addFame(y.S(b.hero),f.vet.m==1 and 25 or 14)end
end
b.log(h('–ú'),I.eventText(v)..'.')end
local function fJ()local f=b.person
b.header(h('˜'),I.standing())b.tabs({h('–ú '),h('˝ '),h('–òDiËO')})
local ay={}if b.filter==1 then for R=#I.life,1,-1 do local v=I.life[R];ay[#ay+1]={v[2],v[3],v[4]}end
elseif b.filter==2 then for J,v in ipairs(I.before)do ay[#ay+1]={v[1],v[2]}end
else
for J,f4 in ipairs({I.world(),I.own})do for J,v in ipairs(f4)do ay[#ay+1]={gq(v),I.eventText(v)..'.',bb(v,y.C(b.hero))and v.k~='slump'and v.k~='flu'and 1 or nil}end end
table.sort(ay,function(m,q)return tostring(m[1])>tostring(q[1])end)end
if#ay==0 then b.wrap(b.filter==2 and h('˙ —ç^‹HCDÂCA…OZp.')or h('¿ .'),216,444,26)end
local dz=L()==0 and c9.pending
local m,q=b.pager(dz and 640 or 716,#ay,dz and 6 or 7)if dz then b.btn(8,700,464,64,h('˝J:*Lƒ@U'),b.go('story'))end
for e=m,q do
local c,v=208+(e-m)*71,ay[e]local aK=#tostring(v[1])>4
b.bold(16,c+2,tostring(v[1]),aK and 96 or 56,aK and 17 or 20)b.ink(aK and 116 or 78,c+2,v[3]and 6 or 2,60)local a=aK and 130 or 94
b.wrapAt(v[2],a,c,470-a,21,3)end
b.bottom(b.go('hero'))end
local function bg()I.own,I.before,I.life,I.seen,I.ruin,I.freed={},{},{},{},nil,nil end
j.reg('past',{reset=bg,city_mod=gi,day_step=function(f)if f.alive then gz(f)end end,extra=function()return{w=I.own,b=I.before,l=I.life,s=I.seen,r=I.ruin,f=I.freed,v=b.person and b.person.vet}end,setExtra=function(a)bg()
I.own,I.before,I.life,I.seen,I.ruin,I.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if b.person then b.person.vet=a.v end
if I.ruin and#y.Cities()>0 then an.refresh()end
end,screens={life=fJ},})
end
do
local b=j.V
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local h=b.L
local y,b2,Y,S,aW=b.World,b.Know,b.Hero,b.Scene,b.EduLaw
local K=S.dice
local function Q(s)return h(s[1],s[2])end
local E={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}b.Prison=E
local function L()return b.elapsed or 0 end
function b.jailed()return(aW.prisonDays or 0)>0 end
local eZ={{'quiet',{'˜ '},{'Lƒ -4P@UFO∆VÁ='}},
{'work',{'–†X» ˘'},{'$1  ,  +,  '}},{'books',{'–ë'},{'OEA=ÌOD‘FLƒ -3P@U'}},
{'gym',{'˝iqz'},{'ZBAUCO[Fe'}},{'gang',{'˝LQ[ÕQŒ'},{' +,  -,  '}},
{'dig',{'–ìXV÷Kœ'},{' ¡,   :  +10%'}},}S.ext.resp=function(J,s)E.resp=Z(E.resp+s,0,100);return h('–£ ')..(s>0 and'+'or'')..s..'.'end
S.ext.guard=function(J,s)E.guard=Z(E.guard+s,0,100);return h('˙ ')..(s>0 and'+'or'')..s..'.'end
S.ext.days=function(J,s)if not b.jailed()then return end;aW.prisonDays=x(1,aW.prisonDays+s);return(s>0 and h('˜ +')or h('˜ '))..s..h(' .')end
local function fT(f,m,cw,de)local bW=K(100)<=30+f.stats[1]*4+Y.craftLevel(f,24)/2
return S.fx(f,bW and cw or de,m)..(bW and h(' €ﬁDŸ.')or h(' €EÁ].'))end
S.later('jail_first:jail jail_bread:jail jail_letter:jail jail_shiv:jail jail_chess:jail jail_card:jail jail_riot:jail jail_teach:jail jail_deal:jail jail_back:jail jail_rat:jail jail_tooth:jail jail_choir:jail jail_wall:jail jail_cook:jail jail_tailor:jail jail_snow:jail jail_judge:jail jail_boots:jail jail_doctor:jail jail_paint:jail jail_bird:jail',107,function()return h,E,S,b,K,fT,B end)local da={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function E.has(k)local o=y.Cities()[k]return o and not o.ghost and(y.Countries()[o.country].cap==k or o.class>=3 and b.roll(k,611,3)==1)or false
end
function E.town(k)if not k or E.has(k)then return k end
local a,c=y.xy(y.cityHex(k));local a3,df
for e,o in ipairs(y.Cities())do if o.country==y.Cities()[k].country and E.has(e)then local m,q=y.xy(y.cityHex(e));local G=(m-a)^2+(q-c)^2;if not df or G<df then a3,df=e,G end end end
return a3 or k
end
function E.enter(...)return(j.F[5006]or j.cold(5006,function()return b2,h,E,S,b,y,K,F,x,B,L end))(...)end
function E.parole(...)return(j.F[5007]or j.cold(5007,function()return j,aW,Y,h,E,b,Z,K,F,L end))(...)end
function E.late(p)return x(p,F(B(E.total,9000)/10))end
function E.escape()return j.tx(function()E.e=b.Escape.new();b.screen='escape';return true end)end
function E.escaped(...)return(j.F[5008]or j.cold(5008,function()return j,aW,h,E,b,y,F,x,B end))(...)end
local function bl(f)if not b.jailed()then
if E.from and E.total>0 then local p=8;f.cash=f.cash+p;b.err=h('€Wy~ŒG€P‹eC')..y.title(y.city(b.hero))..h('F∆e@^PÚ$8.');b.log(h('–¢ˆ'),b.err);E.from=nil end
return
end
E.served=E.served+1
local m=E.act
local function cg(p)f.stress=Z((f.stress or 0)+p,0,100)end
if m=='quiet'then cg(-4);if E.served%3==0 then E.guard=B(100,E.guard+1)end
elseif m=='work'then f.cash=f.cash+1;cg(-1);E.guard=B(100,E.guard+1);if E.served%4==0 then Y.gainCraft(f,3,1)end
elseif m=='books'then cg(-3);if E.served%3==0 then Y.gainCraft(f,E.served%2==0 and 14 or 13,1)end
elseif m=='gym'then cg(-2);Y.heal(f,1);if E.served%4==0 then Y.gainCraft(f,24,1)end;b.Odds.grow(1,3)elseif m=='gang'then
E.resp=B(100,E.resp+1);if E.served%2==0 then E.guard=x(0,E.guard-1)end
if E.served%5==0 then Y.gainCraft(f,24,1)end
elseif m=='dig'then
E.dig=B(100,E.dig+4+F(f.stats[1]/4));cg(1)if K(100)<=(E.guard<35 and 5 or 3)then
local bQ=E.late(20);aW.prisonDays=aW.prisonDays+bQ;E.total=E.total+bQ;E.dig,E.guard,E.act=0,x(0,E.guard-25),'quiet'
b.log(h('–¢ˆ'),h('–õ . ˜ +')..b.Code.span(bQ)..'.')end
end
if E.resp<12 and K(12)==1 then f.health=x(8,f.health-6);cg(6);b.log(h('–¢ˆ'),h('¯ˆ XyÚ~EAKÀ.'))end
if L()>=E.next and aW.prisonDays>2 and not S.q[1]then
E.told=E.told or{}local aP={};for R,r in ipairs(da)do if not E.told[R]then aP[#aP+1]=R end end
if#aP==0 then E.told={};for R=1,#da do aP[R]=R end end
local R=aP[K(#aP)];local e=da[R]
if S.push(e,{})then E.told[R]=1;E.last=e;E.next=L()+7+K(6)+F(B(E.total,9000)/60)end
end
end
local function cr(...)return(j.F[5009]or j.cold(5009,function()return eZ,j,aW,h,E,Q,b,y,B end))(...)end
local function bg()E.from,E.e=nil,nil;E.act,E.resp,E.guard,E.dig,E.total,E.served,E.terms,E.asked,E.next,E.last='quiet',15,50,0,0,0,0,-99,0,nil end
j.reg('prison',{reset=bg,day_step=bl,extra=function()return{a=E.act,r=E.resp,g=E.guard,d=E.dig,t=E.total,s=E.served,n=E.terms,k=E.asked,x=E.next,l=E.last,f=E.from,e=E.e}end,setExtra=function(a)bg();E.from,E.e=a.f,a.e;E.act,E.resp,E.guard,E.dig,E.total,E.served,E.terms,E.asked,E.next,E.last=a.a or'quiet',a.r or 15,a.g or 50,a.d or 0,a.t or 0,a.s or 0,a.n or 0,a.k or-99,a.x or 0,a.l end,
screens={prison=cr},})
end
do
local b=j.V
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local h,ak=b.L,b.roll
local y,an,b2,Y,S,X=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Politics
local K=S.dice
local function Q(s)return h(s[1],s[2])end
local function L()return b.elapsed or 0 end
local C={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}b.Mayor=C
local co={{'care',{'–ë˘'},0.24,{3,22},3,'care'},{'edu',{'–®  '},0.20,{1,2},2,nil},
{'safe',{'¿Y˘FKŒ'},0.18,{4,11},2,'safe'},{'clean',{'ı~BAiT'},0.16,{16,17,18},2,'clean'},{'road',{'˝'},0.10,nil,1,'road'},{'social',{'¿”yqzˆ'},0.12,{23},3,nil},
}C.LINES=co
function C.level(k,ah)local q=C.budget[k];return q and q[ah]or 100 end
local function dp(o,aC)if not aC[4]or aC[1]=='social'then return true end
for J,e in ipairs(aC[4])do local d=o.services[e];if d and d.count>0 then return true end end
return false
end
function C.cost(k,aC,av)local o=y.Cities()[k]if not dp(o,aC)then return 0 end
local au,p=0,0
for J,e in ipairs(aC[4]or{})do if o.services[e]then p=p+1;au=au+b.Works.loss(k,e)end end
return O(X.base(k)*0.92*aC[3]*(av or C.level(k,aC[1]))/100*(p>0 and 1-0.8*au/p or 1))
end
function C.spending(k)local p=0;for J,aC in ipairs(co)do p=p+C.cost(k,aC)end;return p+(C.debt>0 and X.mayorCid==k and C.debtWk or 0)end
function C.change(k,ah,G)if X.mayorCid~=k then return false end
local cj=C.level(k,ah)local av=Z(cj+G,0,150)
if av==cj then return false end
return j.tx(function()C.budget[k]=C.budget[k]or{}C.budget[k][ah]=av~=100 and av or nil
if G<0 then X.changeApproval(k,-2)end
an.refresh();b.Town.touch()if av==0 then b.log(h('–ú—ç'),h('–§=H &C·◊VUf')..ah..'.')end
return true
end)end
function C.mood(k)local p,o=0,y.Cities()[k]for J,aC in ipairs(co)do
if dp(o,aC)then p=p+aC[5]*(C.level(k,aC[1])-100)/100
elseif aC[1]=='care'or aC[1]=='edu'then p=p-0.5 end
end
return p+b.Works.mood(k)end
local function dj(o,G)
local q=C.budget[o.id or 0]if not q or o.ghost then return end
for J,aC in ipairs(co)do
local av=q[aC[1]]if av then
local n=aC[6]if n then G[n]=Z((G[n]or 5)+O((av-100)/25*(n=='care'and 0.9 or 0.7)),0,10)end
if av<50 and aC[4]then for J,e in ipairs(aC[4])do local d=o.services[e];if d then an.setOpen(o,e,av==0 and 0 or math.ceil(d.open/2))end end end
end
end
end
function C.deposit(k)return 50+(y.Cities()[k].class or 1)*35 end
function C.checks(...)return(j.F[5010]or j.cold(5010,function()return h,C,X,b,L end))(...)end
function C.nominate(...)return(j.F[5011]or j.cold(5011,function()return j,an,h,C,X,b,y,L end))(...)end
S.ext.appr=function(J,s)local g=X.mayorCid;if g>0 then X.changeApproval(g,s);return h('˙ ')..(s>0 and'+'or'')..s..'%.'end end
S.ext.treas=function(J,s)local g=X.mayorCid;if g>0 then X.ensureCityGov(g);s=X.big(g,s);X.treasury[g]=X.treasury[g]+s;return h('˛ ')..(s>0 and'+'or'')..b.dollars(s)..'.'end end
S.ext.kick=function(f,s)local p=X.big(x(1,X.mayorCid),s);f.cash=f.cash+p;C.took=C.took+p;return h('ı ')..b.dollars(p)..'.'end
S.ext.susp=function(J,s)C.susp=Z(C.susp+s,0,100);return s>0 and h('˙ —ç^Ë⁄‘ﬁQ.')or nil end
S.ext.votes=function(J,s)if C.camp then C.camp.pts=C.camp.pts+s;return h('–ì ')..(s>0 and'+'or'')..s..'.'end end
S.later('debate m_bribe m_nurse m_smoke m_dogs m_press m_evict m_party',108,function()return h,C,S,b,K end)local cI={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function C.fall(eu)C.camp=nil
if X.mayorCid<=0 then return end
X.mayorCid=0;X.lastRunDay=L()b.person.jobTitle=nil
X.lastActionMsg=eu
C.susp,C.took,C.terms,C.debt,C.debtWk=0,0,0,0,nil
b.log(h('˙'),eu)end
function C.onCase(ee,fE)if C.camp then
C.camp=nil
b.log(h('ı'),h('ıdWAPe -BYV]ES.'))end
local k=X.mayorCid
if k<=0 then return end
X.changeApproval(k,-25)b.log(h('˜'),h('–ìN:Î—çBsSASF')..b.lower(ee)..h('G˙yUC-25%.'))if fE>=21 or X.approval[k]<35 then C.fall(h('˜VNWPdW@Y]DAEÍf')..b.lower(ee)..'.')end
end
function C.reelect(f,k)local J,J,fv=X.ensureCityGov(k)local au=Z(O(fv*0.82+8-C.susp/4)+K(9)-5,5,92)C.terms=C.terms+1
if C.terms>=3 then C.fall(h('–¢AHÌKs:*EsuÕÁCSG–ìeÕ‡~MPd.'));return end
if au>=51 then
X.termWeeksLeft=52
b.log(h('ı'),h('ıd*LJf')..au..'%.')if b.Past then b.Past.add(h('¿LO&C—çHf')..au..'%.')end
else C.fall(h('˜H ÈuUFƒi*HOŒf')..au..'%.')end
end
local function bl(f,ac)local g=C.camp
if not g then return end
if L()>=g.deb and not g.done and y.S(b.hero)==g.cid then g.done=1;S.push('debate',{c=g.cid})end
if L()>=g.day then
C.camp=nil
X.campPts=g.pts
if y.S(b.hero)~=g.cid then X.lastActionMsg=h('ıdRCE‹eC@UIƒe:PdRCJ.');b.log(h('ı'),X.lastActionMsg)
else X.runForMayor(g.cid,true)end
X.campPts=nil
if ac then ac.stopReason=X.lastActionMsg end
end
end
function C.week(...)return(j.F[5012]or j.cold(5012,function()return h,C,cI,X,S,b,y,K,F,x,B,L end))(...)end
local function fK(...)return(j.F[5013]or j.cold(5013,function()return j,Y,h,co,C,X,Q,b,y,K,dp,F,x,B,L end))(...)end
local function bg()C.budget,C.camp,C.susp,C.took,C.terms,C.next,C.meet,C.grant,C.debt,C.away,C.last,C.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
j.reg('mayor',{reset=bg,day_step=bl,city_mod=dj,extra=function()return{b=C.budget,c=C.camp,s=C.susp,t=C.took,n=C.terms,x=C.next,m=C.meet,g=C.grant,d=C.debt,a=C.away,l=C.last,p=C.debtWk}end,setExtra=function(a)bg()C.budget,C.camp,C.susp,C.took,C.terms,C.next,C.meet,C.grant,C.debt,C.away,C.last=a.b or{},a.c,a.s or 0,a.t or 0,a.n or 0,a.x or 0,a.m or-99,a.g or-99,a.d or 0,a.a or 0,a.l
C.debtWk=a.p
if next(C.budget)and#y.Cities()>0 then an.refresh()end
end,deal_cards=function(aG)if C.camp then aG[#aG+1]={h('€iË—çBL’ ')..x(0,C.camp.day-L())..h('@G¬∑ Bd ')..X.pollSupport(C.camp.cid)..'%',b.go('politics')}end
end,screens={mayor_office=fK},})
end
do
local b=j.V
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local h,ak=b.L,b.roll
local y,an,aL,af,a2,X,C,am,S=b.World,b.Civic,b.Items,b.Town,b.Works,b.Politics,b.Mayor,b.Biz,b.Scene
local function Q(s)return h(s[1],s[2])end
local function L()return b.elapsed or 0 end
local K=S.dice
local i={}b.Power=i
local function bg()i.st,i.dirt,i.honor,i.next,i.know,i.fell,i.no,i.app,i.perm,i.deny,i.trail,i.deal,i.pick,i.ch,i.sack,i.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
bg()function i.epoch(k)return k and i.fell[k]or 0 end
function i.law(k)return ak(y.Cities()[k].country or 1,971,10)end
function i.takes(k)local o=y.Cities()[k]if not o or o.ghost or X.mayorCid==k then return false end
local cz,a6=i.law(k),o.d and o.d.safe or 5
if cz>=8 or a6>=9 then return false end
return ak(k*61+i.epoch(k),972,60)+(8-cz)*5+(8-a6)*3>=44
end
local e7={{''},{' '},{''}}function i.lawWord(k)local p=i.law(k);return Q(e7[p<=3 and 1 or p<=7 and 2 or 3])end
local function eE(k,dh)local p=5+i.law(k)*3+(y.Cities()[k].d.safe or 5);return Z(dh and F(p/2)or p,3,45)end
i.risk=eE
local function ge(k,R)local bV=a2.razeMan(af.plan(k)[R])return O((y.Cities()[k].class or 1)*18+bV*2*a2.wage(k)*0.35+a2.anger(k,R)*7)
end
function i.price(k,r)local o=y.Cities()[k]local g=o.class or 1
local p=r.k=='chief'and 30+g*25 or r.k=='roof'and 40+g*40 or r.k=='plot'and ge(k,r.i)or r.k=='case'and O(b.EduLaw.legalCase.fine*0.8+B(b.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(o.class or 1)*30)*(r.f==4 and 2 or 1)+x(0,60-i.chance(k,r.f,r.b,r.d))*2
return x(20,O(p/5)*5)end
function i.take(...)return(j.F[5014]or j.cold(5014,function()return an,af,a2 end))(...)end
function i.forSale(u)return u.t=='obj'and an.private(u.k)end
function i.unseat(k)i.fell[k]=(i.fell[k]or 0)+1;i.no[k]=nil;if i.app and i.app.c==k then i.app=nil end end
function i.canAsk(k,R)local u=af.plan(k)[R]
if X.mayorCid==k then return false end
return u.t=='obj'and not(u.k>=5 and u.k<=8 or u.k==14)or u.t=='park'or u.t=='church'or u.t=='own'and u.o.k=='m'and not u.o.w
end
function i.buyPrice(k,R)local u=af.plan(k)[R]local o=y.Cities()[k]local bm=af.land(k,R)*1.3
local d,dk=af.grade(k,u.k,u.u)local fx=(u.k==13 and am.FORMATS[5][4]or u.k==21 and 160000 or am.FORMATS[2][4])*(dk and 0.6 or 0.6+d*0.05)return O((bm+fx)/5)*5
end
function i.buy(k,R)local u,f=af.plan(k)[R],b.person
if not i.forSale(u)then return false,h('–≠wÍ&C…‰Í¡[.')end
local p=i.buyPrice(k,R)if f.cash<p then return false,h('¯  ')..b.dollars(p-f.cash)..'.'end
return j.tx(function()f.cash=f.cash-p
b.log(h('–ó'),h('€ÀUE√CﬁD^f')..an.placeName(u.k)..', '..b.dollars(p)..'.')
return i.take(k,R,p)end)end
function i.shut(...)return(j.F[5015]or j.cold(5015,function()return j,am,af,b,y,a2,x,O end))(...)end
local function dt(p)return p<=50 and 1 or p<=80 and 1.8 or 4 end
function i.chiefEra(k)return F((b.year+ak(k,975,4))/4)*100+i.epoch(k)*10+(i.sack[k]or 0)%10 end
function i.chief(k)return an.mayor({originId=k*23+i.chiefEra(k)%9973})end
function i.chiefTakes(k)local o=y.Cities()[k]if not o or o.ghost then return false end
local cz,a6=i.law(k),o.d and o.d.safe or 5
if cz>=9 or a6>=10 then return false end
return ak(k*67+i.chiefEra(k),976,60)+(8-cz)*4+(8-a6)*3>=36
end
function i.knownChief(k)local g=i.ch[k];if g and g.e==i.chiefEra(k)and g.k then return g.k==1 end end
function i.chiefFee(k)return O((4+(y.Cities()[k].class or 1)*4)*dt(ak(k*71+i.chiefEra(k),977,100)))end
function i.paid(k)return b.Street and b.Street.get().cop[k]and true or false end
function i.roofed(k)local z=i.roof[k];if z and z.e==i.epoch(k)and z.t>L()then return z.t-L()end end
local function bD(r)return r.k=='chief'end
local function eP(k,r)if bD(r)then return i.chiefTakes(k)end;return i.takes(k)end
local function cR(k,r)if bD(r)then return i.knownChief(k)end;return i.known(k)end
local function eq(k,r,s)
if bD(r)then i.ch[k]={e=i.chiefEra(k),k=s,no=i.ch[k]and i.ch[k].no}else i.know[k]={i.epoch(k),s}end
end
local function eJ(k,r)if bD(r)then return i.chief(k)end;return an.mayor(y.Cities()[k])end
local function cq(k,r)if bD(r)then local g=i.ch[k];return g and g.e==i.chiefEra(k)and g.no or-999 end;return i.no[k]or-999 end
local function gm(k,r)if bD(r)then local g=i.ch[k]or{};i.ch[k]={e=i.chiefEra(k),k=g.e==i.chiefEra(k)and g.k or nil,no=L()}else i.no[k]=L()end
end
function i.need(k,r)local d=bD(r)and dt(ak(k*71+i.chiefEra(k),977,100))or dt(ak(k*59+i.epoch(k),974,100))
return x(20,O(i.price(k,r)*d/5)*5)end
local function fY(k,r,p)return Z(O(eE(k)*i.need(k,r)/x(1,p)),3,45)end
function i.offer(...)return(j.F[5016]or j.cold(5016,function()return j,h,i,X,b,y,K,cq,fY,bD,eq,x,B,L,O,eJ,gm,eP end))(...)end
function i.ask(k,r)local f=b.person
if f.cash<5 then return false,h('¯ﬂ$5ÎˇUÛ')end
if not b.Week.spend(120)then return false,b.err end
return j.tx(function()f.cash=f.cash-5
eq(k,r or{},eP(k,r or{})and 1 or 0)
return true
end)end
function i.known(k)local e=i.know[k];if e and e[1]==i.epoch(k)then return e[2]==1 end end
function i.go(r)i.deal=r;i.msg=nil;b.screen='bribe'end
local function fF(...)return(j.F[5017]or j.cold(5017,function()return j,h,i,X,af,b,y,Z,bD,cR,x,eJ end))(...)end
local fh={3,1,1,1,2}function i.key(k,n,q)return k..':'..n..':'..q end
function i.needs(n)return n==3 or n==4 or n==5 end
function i.title(n,q)return b.lower(h(am.FORMATS[n][2],am.FORMATS[n][3]))..', '..b.lower(am.branchName(q))end
function i.granted(k,n,q)local a=i.perm[i.key(k,n,q)];return a and a.t>L()and a or nil end
function i.chance(...)return(j.F[5018]or j.cold(5018,function()return X,fh,af,b,y,Z,x,B,O end))(...)end
function i.fee(k)return 8+(y.Cities()[k].class or 1)*8 end
function i.filterCost(n)return O(am.FORMATS[n][4]*0.22)end
function i.file(...)return(j.F[5019]or j.cold(5019,function()return j,h,i,b,K,L end))(...)end
function i.answer(...)return(j.F[5020]or j.cold(5020,function()return h,i,b,K,L end))(...)end
function i.sign(k,n,q,G)
local g=i.chance(k,n,q,G)return j.tx(function()i.perm[i.key(k,n,q)]={t=L()+180,d=G}local p=4+F(x(0,70-g)/6)X.changeApproval(k,-p);C.susp=B(100,C.susp+12)b.err=h('¿~p]G–ìe —çwjNZf~yUC-')..p..'%.'
return true
end)end
function i.settle(n,a)local o=y.Cities()[n.cid]local G=Z(a and a.d or 1,1,af.districts(o))local cC=af.plan(n.cid)local w=ak(n.cid*7+n.id,973,36)for J,gy in ipairs({'free','field','wood','ruin','house'})do
for D=0,35 do
local R=(G-1)*36+(w+D-1)%36+1
if cC[R].t==gy then af.own[n.cid]=af.own[n.cid]or{};af.own[n.cid][R]={k='firm',f=n.id};af.touch();return R end
end
end
end
function i.open(...)return(j.F[5021]or j.cold(5021,function()return am,h,i,b end))(...)end
local function fM(...)return(j.F[5022]or j.cold(5022,function()return j,am,h,i,X,af,b,y,Z,F,x,B,L end))(...)end
function i.clerk()local D=b.Jobs and b.Jobs.current;return D and D.craftId==16 and D or nil end
function i.office()return X.mayorCid>0 and'mayor'or i.clerk()and'clerk'or nil end
function i.dirty()return i.st=='take'end
local function d8(s)if X.mayorCid>0 then C.susp=Z(C.susp+s,0,100)else i.dirt=Z(i.dirt+s,0,100)end end
S.ext.dirt=function(J,s)d8(s);return s>0 and h('˙ —ç^Ë⁄‘ﬁQ.')or nil end
S.ext.honor=function(J,s)i.honor=i.honor+s end
S.ext.pay=function(J,s)local D=i.clerk();if D then D.weeklyPay=O(D.weeklyPay*(1+s/100));return h('–ñ +')..s..'%.'end end
S.later('g_permit g_land g_nephew g_folder g_black g_pie',109,function()return h,i,X,S,b,y,d8,K end)local cI={'g_permit','g_land','g_nephew','g_folder'}function i.ousted(k)i.fell[k]=i.epoch(k)+1
b.log(h('˜'),h('–ú—çBAB«f')..y.title(y.Cities()[k])..h('G¯Vh—çf')..an.mayor(y.Cities()[k])..'.')
end
local d5={{'honest',{'–ß'},{'¯AiVFAuÒVG–†P“A[˘BzÌA√]DF—ç≈ OD¡ ~yUFDÂC+ s ˆ[.'}},
{'mid',{'˛rM['},{'˜jA…‰MFﬂNCThO*E√.'}},{'take',{'–ë'},{'˛ˆR+SˆRÃ‘@UFﬂOD¡ p FBAÁUG–ú—çËÊN X«IAD]CÍ&Û'}},
}function i.income(k)local g,D=y.Cities()[k].class or 1,i.clerk();return X.mayorCid==k and 20+g*15 or 4+g*3+(D and D.tier or 1)*4 end
local function fN(...)return(j.F[5023]or j.cold(5023,function()return j,h,C,i,X,d5,Q,b,x end))(...)end
local function bE(f,ac)local function aR(w)if ac and not ac.stopReason then ac.stopReason=w end end
for e=#i.trail,1,-1 do
local q=i.trail[e]q.w=q.w-1
if K(1000)<=q.r*10/12 then
table.remove(i.trail,e)if q.h then i.sack[q.c]=(i.sack[q.c]or 0)+1;b.Street.get().cop[q.c]=nil;b.log(h('˜'),h('¯J&ÌKŸ˘AAB«f')..y.title(y.Cities()[q.c])..'.')
elseif X.mayorCid~=q.c then i.ousted(q.c)end
b.EduLaw.openCase(q.c,h('˝ '),q.s,20,7)aR(q.h and h('ı«Ì‡:RJ&ÌKŸ˘AŸFd ¡W.')or h('ı«Ì‡f—çBŸFd ¡W.'))
elseif q.w<=0 then table.remove(i.trail,e)end
end
local dl=b.Street.get().cop
for g,v in pairs(dl)do
local ew=i.chiefEra(g)if v==true then dl[g]=ew elseif v~=ew then dl[g]=nil;b.log(h('¿˘'),y.title(y.Cities()[g])..h(':RVRJ&rŸ˘F')..i.chief(g)..h('G˙ DÂ›uÒ uRC=N.'))end
end
for g,z in pairs(i.roof)do if z.t<=L()or z.e~=i.epoch(g)then i.roof[g]=nil end end
for e,a in pairs(i.perm)do if a.t<=L()then i.perm[e]=nil end end
for e,G in pairs(i.deny)do if G<=L()then i.deny[e]=nil end end
local u=i.office()if not u then i.dirt=x(0,i.dirt-1);i.honor=0;return end
local k=u=='mayor'and X.mayorCid or i.clerk().cid
local gs=0.5+i.law(k)/10
if i.st=='take'then
local p=i.income(k)f.cash=f.cash+p;if ac then ac.earned=(ac.earned or 0)+p end
i.honor=0
if u=='mayor'then C.susp,C.took=B(100,C.susp+3),C.took+p else i.dirt=B(100,i.dirt+3)end
elseif i.st=='honest'then
i.honor=i.honor+1
if u=='mayor'then C.susp=x(0,C.susp-1);if i.honor%2==0 then X.changeApproval(k,1)end
else
i.dirt=x(0,i.dirt-2)if i.honor>=12 then
i.honor=0;local D=i.clerk();D.weeklyPay=O(D.weeklyPay*1.06);X.addFame(k,4)
b.log(h('˜'),h('–óB√ÔˆW*zZAJV◊f')..b.dollars(D.weeklyPay)..h('PR+Sˆ.'))end
end
else i.dirt=x(0,i.dirt-1)end
if u=='clerk'and i.dirt>8 and K(1000)<=i.dirt*2.2*gs then
b.EduLaw.openCase(k,h('ı'),60+i.dirt*2,30,7)b.Jobs.quit();i.dirt=0
aR(h('¿HÒÌ=B+P«È:PﬁYUF==UW.'))return
end
if L()>=i.next and y.S(b.hero)==k then
local G=u=='mayor'and C.susp or i.dirt
local e=G>=22 and K(2)==1 and'g_black'or i.st=='honest'and K(4)==1 and'g_pie'or cI[K(#cI)]if e~=i.last and S.push(e,{c=k})then i.last=e;i.next=L()+18+K(16)end
end
end
local function bl(f,ac)if i.app and L()>=i.app.t then local w=i.answer();if ac and w and not ac.stopReason then ac.stopReason=w end end
end
local d1={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}j.reg('power',{reset=function()bg();i.last=nil end,week_end=bE,day_step=bl,extra=function()local a={};for J,e in ipairs(d1)do a[e]=i[e]end;return a end,
setExtra=function(a)bg();for J,e in ipairs(d1)do if a[e]~=nil then i[e]=a[e]end end end,deal_cards=function(aG)if i.app then aG[#aG+1]={h('–†UfXN@hL’ ')..x(1,i.app.t-L()),function()i.pick={f=i.app.f,d=i.app.d};b.screen='permit'end}end
local u=i.office()if u then local w;for J,v in ipairs(d5)do if v[1]==i.st then w=Q(v[2])end end;aG[#aG+1]={h('˜: ')..b.lower(w),b.go('stance')}end
local dv=b.EduLaw.legalCase
if dv and y.S(b.hero)==dv.cid and X.mayorCid~=dv.cid then aG[#aG+1]={h('–ój«ISEL’Ë—çO'),function()i.go({k='case'})end}end
end,screens={bribe=fF,permit=fM,stance=fN},})
end
do
local b=j.V
local F,B,x,O,Z=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local h=b.L
local y,Y,S,aW=b.World,b.Hero,b.Scene,b.EduLaw
local function Q(s)return h(s[1],s[2])end
local function L()return b.elapsed or 0 end
local K=S.dice
local aX=12345
local function be(au)aX=aX%44488*48271-aX//44488*3399;if aX<=0 then aX=aX+2147483647 end;aX=aX-(b.hr or 1)%100003;if aX<=0 then aX=aX+2147483646 end;return aX/2147483647*100<au end
local M={next=40,seen={},msg=nil}
b.Body=M
M.lot=be
function M.die(di,cX)local f=b.person
if not f or not f.alive then return end
f.alive,f.health,f.deathCause,f.deathNote=false,0,di,cX
aW.checkDeathBio()end
local b_={heart={{'–ëÁ]CL˘'},{'~TFÍMP‹≈'},1.2,25,nil,{'  '}},
tb={{'–¢¡'},{'TSF*ELj'},2,40,nil,{' ¡'}},ulcer={{'–Ø '},{' ˇ'},1.6,45,true,{'˘'}},
tumor={{'˙'},{'NC’*zo'},4,80,true,{'˘'}},sugar={{'˝'},{'BA‡·'},2.6,22,nil,{'YqN'}},
back={{'–ëÁ=W='},{'‘HRCO⁄‘['},0,15,nil,{'  '}},}M.AIL=b_
local fd={'heart','tb','ulcer','tumor','sugar','back'}local fk={{''},{''},{'¡'}}
function M.yearly(f,e)local m,o=Y.age(f),y.city(b.hero)local G=o and o.d or{}local c_,D=f.stress or 0,b.Jobs and b.Jobs.current
if e=='heart'then return(m<40 and 0.1 or m<55 and 0.9 or m<70 and 2.8 or 5)*(1+c_/60)elseif e=='tb'then return(b.year<1950 and 1.1 or 0.25)*((G.clean or 5)<=4 and 1.6 or 1)*(f.housing=='none'and 3 or 1)*(Y.trait(f,'lungs')and 2 or 1)*((f.satiety or 60)<35 and 1.6 or 1)
elseif e=='ulcer'then return 0.9*(c_>50 and 2.5 or 1)*((f.satiety or 60)<40 and 2 or 1)elseif e=='tumor'then return(m<40 and 0.1 or m<60 and 0.9 or 2.6)*((G.clean or 5)<=3 and 1.5 or 1)elseif e=='sugar'then return m<40 and 0.12 or 1.1
else return(m>=50 and 3 or 0.4)+(D and D.load==3 and 2.5 or 0)end
end
function M.odds(e,w)local c=b.year
if e=='heart'then return 0,c<1950 and 65 or c<1980 and 80 or 93,0
elseif e=='tb'then if c<1946 then return 34-w*6,45,0 end;return 96-w*4,4,0
elseif e=='ulcer'then return c<1945 and 80 or 93,10,c<1930 and 6 or c<1945 and 3 or 1
elseif e=='tumor'then return Z(O(50+(c-1930)*0.5-w*14),8,85),12,(c<1945 and 6 or 2)+w
elseif e=='sugar'then return 0,c<1923 and 35 or 95,0
else return 10,80,0 end
end
function M.find(f,e)for R,v in ipairs(f.ail or{})do if v.k==e then return v,R end end end
local function b9(v)return(v.h or 0)>L()end
function M.catch(f,e)f.ail=f.ail or{};if not M.find(f,e)then f.ail[#f.ail+1]={k=e,s=1};b.dirty=true end end
function M.treat(...)return(j.F[5024]or j.cold(5024,function()return b_,j,M,aW,h,Q,b,y,K,b9,x,L end))(...)end
function M.price(e,w)return O(b_[e][4]*(0.7+w*0.3))end
function M.exam(...)return(j.F[5025]or j.cold(5025,function()return j,M,aW,h,b,y,L end))(...)end
local cn={leg={{'˜^◊=R⁄'},7,2},arm={{'˜^◊= ≈T'},6,2},head={{'˜'},2,2},burn={{'˙'},3,1},cut={{'–ì '},3,1},ribs={{'˜^◊ŒC¡O'},4,1},
}function M.hurt(f,e,bZ)local G=cn[e]if f.inj and f.inj.w>=G[2]then return end
f.inj={k=e,w=G[2]}f.health=x(8,f.health-8*G[3]);f.energy=x(5,f.energy-20)b.log(h('–¢'),Q(G[1])..'. '..(bZ or''))return Q(G[1])..'. '..(bZ or'')end
function M.heal(...)return(j.F[5026]or j.cold(5026,function()return j,M,aW,h,b,y,x end))(...)end
local function ft(f,ac)local aR
local cT=ac and ac.loadToday
local eQ=(f.energy or 50)<30 and 1.6 or 1
local D=b.Jobs and b.Jobs.current
if cT and cT>=2 and D and be((cT==3 and 0.1 or 0.035)*eQ*(b.Week.tempo=='hard'and 1.4 or 1)*(b.year<1950 and 1.2 or 0.8))then
if K(100)<=4 then return M.die('work',h('˜]RC·◊VZAVtG˜U XDZA^.'))end
aR=M.hurt(f,({'arm','cut','burn','leg','ribs'})[K(5)],h('˜Z”I∆UG–¶WyJPj ')..b.dollars(D.weeklyPay)..'.')
f.cash=f.cash+D.weeklyPay
if b.Maim and K(100)<=(cT==3 and 7 or 4)then aR=b.Maim.give(f,f.inj and f.inj.k=='burn'and'eye'or f.inj and f.inj.k=='leg'and'leg'or'arm',h('˜] ·◊VZA∆ÀrFtR.'))or aR end
end
local aA,o=b.current(),y.city(b.hero)if(aA==12 or aA<=2)and b.heat(b.hero)<=2 and be(0.03*eQ*(Y.age(f)>60 and 2.5 or 1))then
aR=M.hurt(f,K(2)==1 and'leg'or'arm',h('–ìYY¡FÂ˘FADU.'))end
if not b.Street and o and not o.ghost and o.d and o.d.safe<=4 and be(0.02*(5-o.d.safe)*(b.Goods and b.Goods.has('safe')and 0.5 or 1))then
if K(100)<=3 then return M.die('crime',h('–¢¡Œ*LÈFÿC√ŒG˜NSA&œE…S.'))end
local p=B(f.cash,10+F(f.cash*0.15));if p>120 then p=120 end
f.cash=f.cash-p
aR=M.hurt(f,K(2)==1 and'ribs'or'head',h('ıd ZAAsÚ')..b.dollars(p)..'.')
end
if be(0.0006)then
local w=({{'–úY&ﬁÍZB@LÿG¿~@L^ÕAƒ.'},{'˜›ÂAJW”hÀÈ ÍG–ú.'},{'–£ˆFJQF‰~G˜”+AK^*HÒZAÿ.'},{'¿IsÂAŸ^ O]F*z¡PEÛ'}})[K(4)]
return M.die('luck',Q(w))end
return aR
end
function M.road(cx)local f=b.person
if not f or not f.alive or b.noEvents then return end
if be(cx*0.012*(b.year<1960 and 1.3 or 1))then
if K(100)<=14 then M.die('crash',h('–úÈO@eFDŒh≈VG–ßd ·◊VZpI 16:40.'));return end
b.err=M.hurt(f,({'ribs','head','leg','arm'})[K(4)],h('–ê z*EeÛ'))if b.Maim and K(100)<=7 then b.err=b.Maim.give(f,({'leg','lame','eye','arm'})[K(4)],h('–ê z*EeÛ'))or b.err end
end
end
function M.ageRisk(f)local m=Y.age(f)return m<50 and 0 or B(60,1.5*1.1^(m-55)*(1.7-(f.health or 80)/130))end
function M.risk(...)return(j.F[5027]or j.cold(5027,function()return b_,M,h,Q,b,y,b9,B end))(...)end
local function bl(f,ac)if not f.alive then return end
if f.inj then f.energy=x(0,f.energy-5*cn[f.inj.k][3])end
for J,v in ipairs(f.ail or{})do if v.s>=2 and not b9(v)then f.energy=x(0,f.energy-(v.s==3 and 10 or 4))end end
if b.noEvents then return end
local w=ft(f,ac)if w and ac and not ac.stopReason then ac.stopReason=w end
end
local e_={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function bE(f,ac)if not f.alive then return end
local function aR(w)b.log(h('–ó'),w);if ac and not ac.stopReason then ac.stopReason=w end end
local r=f.inj
if r then
if not r.c and(r.k=='cut'or r.k=='burn')and be(b.year<1943 and 14 or 6)and(f.illness or 0)<2 then f.illness=2;aR(h('–†∆”JZdG¯UPO.'))
elseif b.Maim and not r.c and r.k=='cut'and(f.illness or 0)>=2 and be(b.year<1943 and 16 or 5)then aR(b.Maim.give(f,K(2)==1 and'arm'or'leg',h('–†◊ sDZG–•≈PJ .'))or'')end
r.w=r.w-1
if r.w<=0 then
f.inj=nil
if not r.c and(r.k=='leg'or r.k=='arm')and K(100)<=30 then
local p=r.k=='leg'and 2 or 3;f.stats[p]=x(1,f.stats[p]-1)aR(Q(cn[r.k][1])..h(':WH”IzÿG')..Y.statNames()[p]..' -1.')else aR(Q(cn[r.k][1])..h(': .'))end
end
end
if be(M.ageRisk(f)/52)then
return M.die(Y.age(f)>=65 and'age'or'heart',Y.age(f)>=65 and h('ıEFWÿhKDSG¯BDYC·J[R+Mh.')or h('˜L˘C·◊VZ”I∆~FK+Ay]E.'))
end
if b.noEvents then return end
for J,e in ipairs(fd)do if not M.find(f,e)and be(M.yearly(f,e)/52)then M.catch(f,e)end end
for J,v in ipairs(f.ail or{})do
local G=b_[v.k]if b9(v)then
elseif v.s==3 then
f.health=x(5,f.health-1)if G[3]>0 and be(G[3])then return M.die(v.k,h('–ëY’IBÁCdFﬂUj].'))end
elseif be(v.k=='tumor'and 4 or 1.3)then
v.s=v.s+1;v.v=1
aR(Q(G[1])..': '..Q(G[2])..'. '..(v.s==3 and h('–≠wCdﬂ &.')or h('˜MrÓQ[PO.')))end
end
if L()>=M.next and y.S(b.hero)then
local t=M.find(f,'heart')local ct={}for J,e in ipairs(e_)do if e=='b_side'and not M.seen[e]and K(4)==1 or e~='b_side'and(not M.seen[e]or L()-M.seen[e]>900)then ct[#ct+1]=e end end
local e=t and t.s>=2 and not b9(t)and K(3)==1 and'b_heart'or ct[1]and ct[K(#ct)]
if e=='b_heart'and not t and(Y.age(f)<48 or K(3)>1)then e=nil end
if not e then M.next=L()+60 elseif S.push(e,{c=y.S(b.hero)})then M.seen[e]=L();M.next=L()+80+K(110)end
end
end
local function fA(m)local c_=m.c and aW.localClinicState(m.c);return c_=='open'end
local function cs(dC,di,cX,dr,c2)return function(f,m)local p=type(dC)=='function'and dC(f,m)or dC
if K(100)<=p then M.die(di,Q(cX));return Q(cX)end
return S.fx(f,type(dr)=='function'and dr(f,m)or dr,m)..(c2 and' '..Q(c2)or'')end
end
local function gH(e)return function(f)return M.hurt(f,e)or''end end
S.ext.hurt=function(f,s)return M.hurt(f,s)end
S.later('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone',110,function()return M,h,S,b,fA,K,cs,F,x end)local function cr(...)return(j.F[5028]or j.cold(5028,function()return b_,M,Y,cn,h,fk,Q,b,y,b9,B,L,O end))(...)end
j.reg('body',{reset=function()M.next,M.seen,M.msg=40,{},nil end,day_step=bl,week_end=bE,extra=function()return{n=M.next,l=M.seen,r=aX}end,setExtra=function(a)M.next,M.seen,M.msg=a.n or L()+20,type(a.l)=='table'and a.l or{},nil;aX=a.r or aX end,
screens={body=cr},})
end
do
local b=j.V
local x,B,O,Z=j.math.max,j.math.min,j.math.round,j.math.clamp
local h=b.L
local y,Y,S=b.World,b.Hero,b.Scene
local K=S.dice
local function L()return b.elapsed or 0 end
local aj={next=12,seen={}}b.Days=aj
local function eR(p,cw,de,f1,fy)
return function(f,m)local D=b.Jobs and b.Jobs.current
local s=p==0 and 3+Y.craftLevel(f,D and D.craftId or 3)/12 or f.stats[p]local bW=K(11)<=s+1
local o=bW and f1 or fy
return h(o[1],o[2])..' '..S.fx(f,bW and cw or de,m)end
end
S.ext.skl=function(f,s)local D=b.Jobs and b.Jobs.current;if D then Y.gainCraft(f,D.craftId or 3,s);return h('¯ +')..s..'.'end end
S.ext.raise=function(f,s)local D=b.Jobs and b.Jobs.current
if D then D.basePay=(D.basePay or D.weeklyPay)+x(1,O(D.weeklyPay*s/100));D.weeklyPay=b.Jobs.effectivePay(f,D.basePay,D.craftId or 3);return h('–ñJV◊CLI')..b.dollars(D.weeklyPay)..h('PR+Sˆ.')end
end
S.ext.fine=function(f,s)local D=b.Jobs and b.Jobs.current;local p=B(f.cash,x(2,O((D and D.weeklyPay or 20)*s/100)));f.cash=f.cash-p;return h('ı ')..b.dollars(p)..'.'end
S.ext.bonus=function(f,s)local D=b.Jobs and b.Jobs.current;local p=x(2,O((D and D.weeklyPay or 20)*s/100));f.cash=f.cash+p;return h('¿ ')..b.dollars(p)..'.'end
S.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return h('€Õ’ OXG–óBXOX◊]CsQZ.')end end
S.later('d_cow d_hail d_change d_queue d_press d_plan d_night d_hen d_dunce d_mother d_case d_rumor d_penny d_rider d_road d_salt d_wall d_wire d_bug d_sweep d_cut d_strike d_invent d_cat d_wallet d_lot d_photo d_noise d_old d_class',111,function()return h,S,b,K,x,eR end)local cp={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for g=1,7 do cp[g]={'d_press','d_plan'}end
local fr={'d_cut','d_strike','d_invent'}local d6={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
aj.STREET,aj.TRADE,aj.try=d6,cp,eR
local function f7(f,ac)local D=b.Jobs and b.Jobs.current
if not f.alive or b.noEvents or not D or(D.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local eh=b.Civic.econState(y.Cities()[D.cid])
local au=({decline=25,stagnant=12,stable=5,boom=2})[eh.id]or 5
if(D.tier or 1)>=3 then au=au*0.6 end
if K(10000)>au*10 then return end
local p=D.weeklyPay
local w=h('ıdWÈOZf')..(D.employer or'')..h('G€Ú+SŒhO¡F')..b.dollars(p)..'.'
b.Jobs.quit();f.cash=f.cash+p;f.stress=B(100,(f.stress or 0)+10);aj.off={D.cid,L()+(({decline=42,stagnant=28})[eh.id]or 14)}w=w..h(' –•eC√B‹eCs«FKÌ√IÁE‰D OX.')
b.log(h('–†'),w)if ac and not ac.stopReason then ac.stopReason=w end
end
function aj.shut(k)return aj.off and aj.off[1]==k and L()<aj.off[2]and aj.off[2]-L()or nil end
local function bE(f,ac)f7(f,ac)local k=y.S(b.hero)if not f.alive or L()<aj.next or not k or(b.EduLaw.prisonDays or 0)>0 or S.q[1]or b.Trip and b.Trip.away()then return end
local D=b.Jobs and b.Jobs.current
local a4={}local function cu(gr,p,fZ)for J,e in ipairs(gr or{})do if(not aj.seen[e]or L()-aj.seen[e]>fZ)and(not aj.fits or aj.fits(e))then for J=1,p do a4[#a4+1]=e end end end end
if D then cu(cp[D.craftId or 3],5,400);if(D.weeksWorked or 0)>=8 then cu(fr,1,900)end end
cu(d6,1,900)local e=a4[1]and a4[K(#a4)]if e and S.push(e,{c=k})then aj.seen[e]=L()end
aj.next=L()+9+K(14)end
j.reg('days',{reset=function()aj.next,aj.seen,aj.off=12,{},nil end,week_end=bE,extra=function()return{n=aj.next,s=aj.seen,o=aj.off}end,setExtra=function(a)aj.next,aj.seen,aj.off=a.n or 0,a.s or{},a.o end})
end
do
local b=j.V
local F,B,x,O,Z,dc=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp,j.math.abs
local h=b.L
local y,Y,S,az,as=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local K=S.dice
local function Q(s)return h(s[1],s[2])end
local function L()return b.elapsed or 0 end
local N={cur=nil,km=0,n=0,best=0}b.Runs=N
local e9={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local dT={[12]={'Á]PWSFeAO'},[15]={'jPSAFwS—ÑuRCÒM'},[17]={'SEMÕ’WN'},[18]={'SEMÕ’P~'},[24]={'‰FACKÓ ˆ@≈Î≈'},[6]={'OiPDJr+AK'},[14]={'BOBS« ~Ô›e'}}
local fa={call={'–òD≈U ˘S'},lorry={'–ì'},bus={'¿dÂ@VÁŒ'},train={'˜ ˘'},plane={'¿dÂ@VÁŒ'}}local dU={{''},{''},{''},{''},{''},{''},{''},{''}}
local cK={{''},{''},{''},{''},{'¡'}}local a9={NAME=cK,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}b.Sky=a9
function a9.make(A)local aa,aP,l={},0,1
for R=1,#A do
if aP==0 then
local o,z,cj=b.heat(A[R]),K(10),l
if z<=4 then l=1 elseif o<=-4 then l=z<=8 and 4 or z==9 and 5 or 3 elseif o<=2 then l=z<=7 and 5 or z<=9 and 4 or 3 else l=z<=8 and 2 or 3 end
if l==cj and l>1 then l=1 end
aP=(l==1 and 2 or 1)+K(3)end
aa[R]=l;aP=aP-1
end
return aa
end
function a9.ahead(dI,R)local l,p=dI[R]or 1,0
while dI[R+p]==l do p=p+1 end
local ex=dI[R+p]return Q(cK[l])..h('FNÈf')..x(1,p)..(ex and h(',  ')..Q(cK[ex])or h('FAEj⁄Eu˘'))end
function a9.paint(l,dQ,bz)
if l==1 or b.dry then return end
local e=0
for c=dQ+14,bz-16,l==3 and 22 or 40 do
e=e+1
for a=14+e*23%46,466,l==3 and 116 or 58 do
if l==2 then b.line(a,c,a-6,c+13)elseif l==3 then b.line(a,c,B(474,a+70),c)elseif l==4 then b.line(a-4,c,a+4,c);b.line(a,c-4,a,c+4)else b.line(a-5,c+3,a,c-4);b.line(a,c-4,a+5,c+3);b.line(a+5,c+3,a-5,c+3)end
end
end
end
function N.mode()local D=az.current;return D and(e9[D.roleId]or dT[D.craftId]and(D.tier or 1)>=2 and'call')end
function N.away()return N.cur~=nil and N.cur.at~=nil and y.S(b.hero)==N.cur.to end
function N.grade()return 1+B(3,F(N.n/6))end
local function eV(...)return(j.F[5029]or j.cold(5029,function()return b,y,dc,x,O end))(...)end
N.ways=eV
local function gd(aA)local ep=b.year>=1955;return aA=='plane'and 0.14 or aA=='train'and(ep and 0.3 or 0.42)or ep and 0.42 or 0.65 end
function N.offers(...)return(j.F[5030]or j.cold(5030,function()return dU,az,N,b,F,x,B,L,gd,O,eV end))(...)end
local function c0(...)return(j.F[5031]or j.cold(5031,function()return b,y,F end))(...)end
local function dP(g)if g.q then g.sky=g.sky or a9.make(g.path);g.wx=g.sky[g.i]or 1;return end
local t=g.path[B(#g.path,F((g.i-0.5)*#g.path/g.n)+1)]local z=K(10)g.wx=z<=5 and 1 or b.heat(t)<=0 and 4 or z<=8 and 2 or 3
if g.m=='plane'then g.wind={K(5)-3,K(5)-3,K(5)-3}end
end
local function dM(g)if not g.q then return end
g.sky=a9.make(g.path)local bR,bo=g.hrs*60/g.n,0
for R=1,g.n do bo=bo+bR*a9.SLOW[g.sky[R]]end
g.plan,g.t0,g.used=O(bo*0.94+4),g.clock,0
end
function N.spare(g)local bR,bo=g.hrs*60/g.n,0
for R=g.i,g.over and 0 or g.n do bo=bo+bR*a9.SLOW[g.sky[R]or 1]end
return O(g.plan-g.used-bo)end
local function cU(g,o)g.late=g.late+o;g.used=g.used+o;g.clock=g.clock+o/60 end
N.lose=cU
function N.start(...)return(j.F[5032]or j.cold(5032,function()return j,az,h,N,b,y,Z,K,B,L,O,dM,dP end))(...)end
local cl={call={{{'–ú·WÃG¯B^ÕLœ DM@+qKÓ NFC…‘u‘.'},{{'–ï»HFCurÓJ'},{t=10,l=-8,m=5},{'¯C‘uŸG˝+W ÀfuÕRCÒU.'}},{{'ı —ä'},{t=45,z=5},{'˙—ä’RpVJ“XFwEtRC’Z.'}}},
{{'–£ ÈY˘Pd ¡P¡WSEAuG˛N[FdW›t-w‘ˆ.'},{{'˜Ó»'},{t=15,f=4,m=12},{'–•JG¯Dˇhoi*zJÙL’ÙdFAtﬁC…J.'}},{{'¿'},{m=3},{'˙iZpFﬂH@J.'}}},
{{'¯BOZCBÓQSFAyB ~Ô DeÔFﬂ OŒA= &.'},{{'–¢ÍFCDY'},{t=5},{'˜YRC≈FRst.'}},{{'˜‰÷*D'},{t=15,m=6},{'¿D OÓJ@eFK~qLˆ ˆV.'}}},
{{'¿‘˘B›i]*HMr’Gı›ioC-wM.'},{{'¿'},{c=1,m=8},{'–≠w‹G˙ JÎ qˇ¡RCJF T^ T√Û'}},{{'–ú√BN'},{m=-3},{'˛ioBKXSB+.'}}},
},lorry={{{'–£ yo‹Y”NÙSVW›G˛BXMÎ ‹≈W oLÃ^.'},{{'ı '},{c=2,l=-6,m=8},{'ÏQZËYÈ^q@Y‡OG˛BK‰VJB=‡Ôˆ.'}},{{'¿'},{},{'˛Bˇ¡@YEDB LJÛ'}}},
{{'–¢U N:PL¡ÌÔ‡G˝EÊ »o‘@[.'},{{'¿L»≈'},{t=25,z=4},{'–£SPS“Fw∆‡CœE’ÚZ.'}},{{'–£ˆ'},{l=-18},{'¯CSGıL&h“LI.'}}},
{{'ıL+AKe ˚–¢¡ˇo ¸G˜Âh—Ñ¡ÎDCVNN AK&FL’ .'},{{'¿ '},{t=-20,l=-8},{'˜’JG–õ J@Ò˘j.'}},{{'–ßL’reF·e]'},{t=15,z=5},{'¿HAE◊N≈FK ~pU*D.'}}},
{{'Ï“hC≈VG–•o MrRqK¡.'},{{'¿'},{t=35,z=6,f=4,m=8,k=1},{'ıÿ¡ sSG¿ÃˆP“LI=NCÊÛ'}},{{'¿”J÷A'},{m=-4},{'˙rJ›ˆ^G˝yHSQSﬂZANF].'}}},
},bus={{{'˛ ·◊VCMÙSVW“i^G˜JuWXMÎd.'},{{'¿'},{t=8,l=8,m=5},{'˝yJG–¢i OSZA∆ÃIy.'}},{{'ÏÂIÒ'},{l=-6},{'˙@JÎ+ˆˇtG–¢iﬁCN.'}}},
{{'˝ÿCK« -BÈ=f~^@NF≈^@]G–£CS«WJuÎ.'},{{'¿LÃ÷~]EL¡'},{l=8,z=2},{'–¢LIu y—äN ·◊VG–ìHCd.'}},{{'˜Ó»˚+F…¸'},{l=-12},{'˙ﬂXÂÚAsÂÚEu].'}}},
{{'–ñUˇoC∆stWUCfH»WXFB=J”Id.'},{{'˛ÕŸhÁ&˘F…E≈'},{t=35,f=10,l=12,m=14},{'–£SG–úJÌ=ÚE^LË≈FﬂK^*L+J.'}},{{'–ò»OB+AdH'},{t=12,l=4,z=6},{'¯¡[PNL=G˜ÓJFwo˘“X Û'}}},
{{'–úJ +NÕ’ÕZNBA’PHG˚–Ø›ÕFuB=N¸.'},{{'˝V’AA‰+M'},{t=10,f=3,m=8},{'–ëÌ…JG–óQE=iZ.'}},{{'˜»^'},{m=-3},{'˝ŒRZ œEOI@^].'}}},
},train={{{'¯BS›e G–ìÈ ¡RC+Z.'},{{'–¢'},{t=12,z=3},{'ıDÚ@ËNOG˛eBMJBŸÀq‡.'}},{{'–ïˇ¡‹ÈqP DeŒ'},{l=-7,m=3},{'˛eB‡FypGıPu-√O…JW.'}}},
{{'˜t—Ñi sÂFBEdj*‘Iy~UG–¢S—ÑuPÕCYM.'},{{'–ñ'},{t=25},{'–ßL’@ ˘»o‘ËE‰¡PDŒFXeE…E Op&.'}},{{'¿YA∆U'},{t=8,r=12,z=8},{'¿HJG˜S&WJFKÊr ˇ¡À —Ñ‡È.'}}},
{{'–ëBN[f-K“NœE uBÈqs &˘.'},{{'˙D◊VM[qJ÷d^'},{t=22,z=4,k=1},{'–Ø&˘BAOB‡f*H~&TG¯EABÊÛ'}},{{'˝X‘IED◊˘'},{l=-20,r=5},{'˝XÔA∆¡›Y¡q√^WVÛ'}}},
{{'¯BL’CN*Q^@T:P —ç^r’CUFu s›Á˘.'},{{'¿'},{t=6,m=12,f=3},{'˛Á˘EL+Ú∆~F∆LÛ'}},{{'¯CKÊU'},{m=-6},{'–ñUW¡Î+ˆˇhAK¡Rs*^.'}}},
},plane={{{'–õƒhXiÙÔqsJ[G˜SÌdBK¡P&.'},{{'–£÷qL'},{t=15,z=6},{'–úXi@¡Î√^WVCAŸ^ yOˇU.'}},{{'–¢‘IT √'},{r=10,fu=-8},{'˜SÌDJBOCXO.'}}},
{{'¿d*HMrÓ»Ò œE^G˚ıu“XF›O]hÂ¸G˛ÂWe.'},{{'˜S»≈'},{t=8,l=10,fu=-6,m=8},{'–ñUBJBQLˆG¯CœFﬂz«].'}},{{'˝L»À'},{l=-3},{'˙ËJPt›Âjr.'}}},
{{'˜‹ÎhCƒXCFTN[F“t COp&t.'},{{'–£ '},{fu=-7,z=3},{'ıÊ›ÔG–òAKÓJ”.'}},{{'¿H÷KR'},{r=8,t=-4},{'¿HŸG¯BDC·JdI~∆˘U.'}}},
{{'–†D*L+¡fKR=U sÂ N“◊FL’ÙdW‘“ÁE˘.'},{{'¿z÷AN'},{t=-15,fu=-12,z=5},{'–£SAB[Io‘@E˘.'}},{{'–òAEzO'},{z=12,k=2},{'¿ziWKZFƒ ÚÁoD^.'}}},
},}N.EV=cl
N.EV=cl
local fn={call={{'˜SA‹IE”G€ˇZBIEUA–ú&D.'},{'–ìMSIXJZ[G–¢LIEd =ˆ sOÛ'},{'˛YÃEDZE›‡ˇG¯d” ~YZ De.'}},
lorry={{'¿HYGÏdÌÊC≈D=FﬂLM.'},{'–ØBBFt ByˇJ.'},{'–ó◊ÃFOÒÔEAKDZEH]G–ì≈W —çRC⁄dU.'}},
bus={{'˛YÃEDZG¿dÂPAÍ»VN.'},{'–†’hiG–ê”Ì ˘jA‰JBÃIJu.'},{'–†Qi sSG–ñSˆˇ OÚ«È.'}},
train={{'˛Y¡BsVJG¿”ÚÃ^FKŸ.'},{'–† ÔE˘ÀGıePu“LI=NFwuPe.'},{'ıNÌ∆‘G¿ZZAhz.'}},
plane={{'ı= G–ßhK[F“ÊÛ'},{'–õ¡ÎHG–úoBDJBSCAYJÛ'},{'–ëY◊TG¿dÂW≈Zp.'}},
}local function bs(...)return(j.F[5033]or j.cold(5033,function()return Y,az,N,b,Z,K,x end))(...)end
function N.crash(g)local f=b.person
g.load=x(0,g.load-35);g.late=g.late+50;g.used=g.used+50
if K(100)<=(g.m=='plane'and 12 or 5)then
b.Body.die('crash',g.m=='plane'and h('¿”+FwspJ ODf˚ı tˆG˛O ¸.')or h('˝EeB·J”It]G–ì≈@V’A≈Û'))
N.cur=nil;return
end
g.msg=(g.msg or'')..' '..(b.Body.hurt(f,({'ribs','arm','head','cut'})[K(4)],h('–ê zP Û'))or'')end
function N.risk(...)return(j.F[5034]or j.cold(5034,function()return Y,az,a9,b,Z,x,O,c0 end))(...)end
function N.here(g)if not g.q then return c0(g).town end
local t=g.path[g.i];local o=t and t>=1 and t<=b.totalHex and y.S(t)return o and o~=g.h and o~=g.to and not y.Cities()[o].ghost and o or nil
end
function N.minutes(g,e)local bR=g.hrs*60/g.n
if g.q then return bR*({1.3,1,0.74})[e]*a9.SLOW[g.wx or 1]*(g.m=='train'and g.st<15 and 1.4 or 1)end
if g.m=='plane'then return O(bR*(1-g.wind[e]*0.1))end
return O(bR*({1.25,1,0.8})[e]*(g.m=='train'and g.st<15 and 1.4 or 1))end
function N.go(...)return(j.F[5035]or j.cold(5035,function()return j,cl,h,N,Q,fn,b,y,Z,K,cU,x,B,O,c0,dP end))(...)end
function N.halt(...)return(j.F[5036]or j.cold(5036,function()return j,h,N,b,Z,K,bs,x,B end))(...)end
function N.fill()local g=N.cur
if not N.here(g)then b.err=h('–ëUo √IÁE‹eÍG˝’CEŸœ.');return false end
if g.fuel>92 then b.err=h('–ëqru.');return false end
if b.person.cash<2 then b.err=h('¯ $2.');return false end
return j.tx(function()b.person.cash=b.person.cash-2;g.fuel=100;bs(g,{t=8});g.msg=h('¿YŒhGÏOˇ*H¡ DEA‰ZFT“jFXÀBƒ.');return true end)
end
function N.onward()local g=N.cur
if not g or not g.q or g.ev or g.fin then return false end
local gE=g.wx
for J=1,80 do
if not N.go(g.sp or 2)then break end
if N.cur~=g or g.broken or g.at or g.ev or g.fin or g.over or g.msg or g.wx~=gE or g.z>=60 or g.fuel<20 or g.m=='train'and b.year<1956 and g.st<25 or N.here(g)then break end
b.pause(1)end
return true
end
function N.answer(e)local g=N.cur
local v=g and g.ev and cl[g.m][g.ev]if not v then return false end
return j.tx(function()g.ev=nil;g.msg=Q(v[e+1][3]);bs(g,v[e+1][2]);return true end)end
function N.brake(...)return(j.F[5037]or j.cold(5037,function()return j,h,N,b,Z,K,cU,x,B,O end))(...)end
function N.land(...)return(j.F[5038]or j.cold(5038,function()return j,h,N,b,K,x,B end))(...)end
function N.arrive(...)return(j.F[5039]or j.cold(5039,function()return Y,az,h,fa,N,Q,as,b,y,Z,F,x,B,L,O end))(...)end
function N.home(...)return(j.F[5040]or j.cold(5040,function()return j,h,N,b,K,x,dM,dP end))(...)end
function N.locked()return N.cur~=nil and not N.cur.at end
local function gj(...)return(j.F[5041]or j.cold(5041,function()return a9,b,y,F,x,B end))(...)end
local function f0(a,c,f5,s)
b.text(a,c,f5,150,15);b.box(a+136,c+2,84,12);if s>0 then b.ink(a+138,c+4,F(80*B(100,s)/100),8)end
end
local function fB(g)local t=F(g.clock)%24;local aA=F(g.clock*60)%60;return(t<10 and'0'or'')..t..':'..(aA<10 and'0'or'')..aA end
local fj={{'–¢'},{'˙'},{'–ë'}}
local e4={{'¯'},{'ı '},{'¯ '}}local fg={{' '},{'P·T'},{' ˆ'},{' '}}local function cr(...)return(j.F[5042]or j.cold(5042,function()return j,dT,dU,cl,e4,az,h,N,fg,fj,a9,Q,b,y,cK,dc,fB,F,f0,cU,x,O,gj,c0 end))(...)end
b.Rules.add('run',{'–†'},
{'˝V√Ao@EeB˘ShAWHÀG€P+¡CTˆ›NÀ T.'},{'¯BThNCƒLMC~G¿⁄~B∆L¡:P Ôˆr”RuF‹YY¡q◊WFjWÌuN[ T=ÿG˚Ïd¸rÓ NFNCAWHÀ yŒ ~^G˚˙D◊VT¸W&NﬁDJ·F‹eC√IsOTFyËUN*dHG˜^JpfoMCjAZAQMCDL.'},
{'¿QBspM XWHÌAX“⁄F T^PCV’ŸG˙KÍ&C∆BdB—ä+NrA¡.'})j.reg('runs',{reset=function()N.cur,N.km,N.n,N.best,N.last,N.day,N.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=N.cur,km=N.km,n=N.n,b=N.best,r=N.rest}end,setExtra=function(a)N.cur,N.km,N.n,N.best,N.rest=a.c,a.km or 0,a.n or 0,a.b or 0,a.r or 0;local g=N.cur;if g and g.q and not g.plan then g.late=0;g.sky=nil;dM(g);g.i=1 end end,day_step=function()local g=N.cur;if g and g.at and(not az.current or az.current.cid~=g.h or az.current.leaveUntil and L()>az.current.leaveUntil)then N.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(aG)if N.cur then aG[#aG+1]={h('–†:PL‘[P‹e ')..y.title(y.Cities()[N.cur.h]),b.go('run')}elseif N.mode()and y.S(b.hero)==az.current.cid then if N.mode()~='call'then aG[#aG+1]={h('ı  '),b.go('run')}elseif L()>=(N.rest or 0)and#N.offers()>0 then aG[#aG+1]={h('ıd ‘PWS'),b.go('run')}end end
end,screens={run=cr},})
end

end