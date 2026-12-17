return function()
local h=L17
do
local b=h.V
local H=b.Iso
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local ak=b.roll
local y=b.World
local aA,b7,cu,bs,aU,al,aq,dk,i=H.walls,H.flat,H.gable,H.hip,H.round,H.tree,H.line,H.cover,H.P
local bP=6
local bO,b1,dW,b4,c5,dX=40,30,240,130,526,165
local aT={tall={},cache=nil}b.TownArt=aT
local function bG(ab,s,l,G,t,z,fu,dy)cu(ab,s,ab+l,s+G,t,z,fu);aA(ab,s,ab+l,s+G,0,t,{nl=dy or 2,wh=4})end
local function aJ(ae,bw,ai,aS,t,fU,dy,l)b7(ae,bw,ai,aS,t);aA(ae,bw,ai,aS,0,t,{nl=dy,fl=fU,w=l or 2})end
local function fA(ae,aS,ai,eX,dR,p)local n={}for e=0,p-1 do
local ab=ae+(ai-ae)*(e+0.5)/p
local a,c=i(ab,aS,0)for r=0,2 do local m,q=c-eX,c-dR;if r%2==1 then m,q=q,m end;n[#n+1]=a-1+r;n[#n+1]=m;n[#n+1]=a-1+r;n[#n+1]=q end
if e<p-1 then local bx,bz=i(ae+(ai-ae)*(e+1.5)/p,aS,0);n[#n+1]=a+1;n[#n+1]=c-dR;n[#n+1]=bx-1;n[#n+1]=bz-dR;n[#n+1]=bx-1;n[#n+1]=bz-eX end
end
H.path(n)end
local function dL(ae,bw,ai,aS,t,z,p)cu(ae,bw,ai,aS,t,z,'v',3)fA(ae+0.02,aS,ai-0.02,1,t-1,p)aA(ae,bw,ai,aS,0,t,{})aq({ae-0.04,aS+0.05,0,ai+0.04,aS+0.05,0,ai+0.04,bw,0})end
local function cM(ae,bw,ai,aS)local n={}
local function eJ(m,q,g,G,p)for e=0,p do local r=e/p;local ab,s=m+(g-m)*r,q+(G-q)*r;for J,a0 in ipairs({3,5,0,3})do n[#n+1]=ab;n[#n+1]=s;n[#n+1]=a0 end end end
eJ(ae,aS,ai,aS,7);eJ(ai,aS,ai,bw,7)aq(n)end
local function de(ae,bw,ai,aS,p)local n={}for e=0,p do local ab=ae+(ai-ae)*e/p;local m,q=bw,aS;if e%2==1 then m,q=q,m end;for J,l in ipairs({ab,m,0,ab,q,0})do n[#n+1]=l end end
aq(n)end
local function eC(s)local n={}for e=0,10 do local ab=e/10;for J,l in ipairs({ab,s-0.03,0,ab,s+0.07,0,ab,s+0.04,0,B(1,ab+0.1),s+0.04,0,B(1,ab+0.1),s,0,ab,s,0,ab,s-0.03,0})do n[#n+1]=l end end
aq(n)end
local function bY(ae,ai,s,t,cj)b7(ae,s-0.05,ai,s+0.05,t,0);aA(ae,s-0.05,ai,s+0.05,1,t,{nl=cj,wh=3,dark=2})end
local function ea(ae,ai,s,a0)local n={}for e=0,6 do local ab=ae+(ai-ae)*e/6;for J,l in ipairs(e%2==0 and{ab,s,a0,ab,s+0.1,a0-4}or{ab,s+0.1,a0-4,ab,s,a0})do n[#n+1]=l end end
for J,l in ipairs({ai,s+0.1,a0-4,ae,s+0.1,a0-4,ae,s,a0,ai,s,a0})do n[#n+1]=l end
aq(n);dk({ae,s,a0,ai,s,a0,ai,s+0.1,a0-4,ae,s+0.1,a0-4})
end
local function cp(ab,s,t)local a,c=i(ab,s,0)local n={}for r=0,3 do local m,q=c+r*0.6,c+r*0.6-t;if r%2==1 then m,q=q,m end;n[#n+1]=a+r;n[#n+1]=m;n[#n+1]=a+r;n[#n+1]=q end
H.path(n)end
local function di()local m,q={i(0.1,0.9,4)},{i(0.9,0.9,20)}for r=0,1 do H.path({m[1],m[2]-r,q[1],q[2]-r});local g,G={i(0.1,0.9,22)},{i(0.9,0.9,2)};H.path({g[1],g[2]-r,G[1],G[2]-r})end
end
local ag={}ag[1]=function(w)al(0.86,0.86,13);al(0.62,0.92,12)H.flag(0.5,0.4,24,14);bs(0.14,0.2,0.86,0.58,17,8);cp(0.5,0.58,7);aA(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
ag[2]=function()H.flag(0.42,0.42,40,10);aU(0.42,0.42,9,9,20,29,'dome')
dL(0.3,0.5,0.56,0.8,15,7,4)aJ(0.1,0.16,0.88,0.6,18,2,8);al(0.85,0.85,13);al(0.1,0.9,12);return 46
end
ag[3]=function()H.redcross(0.42,0.34,46,13)aJ(0.52,0.54,0.88,0.84,13,1,3);aJ(0.14,0.16,0.74,0.54,36,4,6);H.car(0.3,0.8,true);al(0.12,0.78,11);return 56
end
ag[22]=function()H.redcross(0.4,0.4,30,11);aJ(0.16,0.2,0.7,0.62,21,2,5);al(0.84,0.7,15);al(0.8,0.88,12);al(0.4,0.86,10);return 40 end
ag[23]=function()bG(0.12,0.18,0.6,0.36,15,10,'u',5);al(0.84,0.36,15);al(0.86,0.66,14);aq({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});cM(0.08,0.1,0.94,0.92);return 34 end
ag[4]=function()H.car(0.5,0.88,true);H.flag(0.36,0.36,24,13)b7(0.16,0.18,0.76,0.66,22);cp(0.46,0.66,8)aA(0.16,0.18,0.76,0.66,18,22,{dark=1});aA(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
ag[5]=function()b7(0.14,0.56,0.86,0.8,11,0);bY(0.2,0.5,0.7,7,5);bY(0.55,0.85,0.7,7,5)
aq({0.16,0.8,0,0.16,0.8,11});aq({0.5,0.8,0,0.5,0.8,11});aq({0.84,0.8,0,0.84,0.8,11})aJ(0.14,0.16,0.6,0.4,14,1,5,3);al(0.8,0.28,14);return 24
end
ag[6]=function()bY(0.02,0.3,0.84,9,4);bY(0.34,0.62,0.84,9,4);bY(0.66,0.9,0.84,10,2);eC(0.84)
local a,c=i(0.5,0.56,33)bs(0.4,0.36,0.6,0.56,40,12);H.path({a-6,c-6,a-2,c-5,a-2,c,a-6,c-1,a-6,c-6,a-4,c-3,a-3,c-4});aA(0.4,0.36,0.6,0.56,14,40,{})bs(0.08,0.28,0.92,0.58,14,8);aA(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
ag[7]=function()bY(0.3,0.62,0.8,8,0);bY(0.64,0.86,0.8,12,1);eC(0.8);bG(0.12,0.14,0.34,0.46,13,8,'v',1);bG(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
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
local a,c=i(0.44,0.68,13);H.path({a-7,c-4,a+5,c+3,a+5,c-5,a-7,c-12,a-7,c-4,a-7,c-12,a-1,c-3,a+5,c-5})bs(0.16,0.22,0.74,0.66,20,9);aA(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});al(0.86,0.56,14);al(0.6,0.88,11);return 36
end
ag[20]=function(w,gC)local t=gC>=1950 and 52 or 34;aJ(0.24,0.22,0.68,0.64,t,F(t/7),5);aJ(0.16,0.2,0.86,0.8,8,1,7);return t+6 end
ag[11]=function()bs(0.66,0.24,0.84,0.42,42,9);aA(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})b7(0.12,0.26,0.64,0.68,17);for e=0,2 do local ae,ai=0.16+e*0.16,0.27+e*0.16;aq({ae,0.68,0,ae,0.68,11,ai,0.68,11,ai,0.68,0,ae,0.68,4,ai,0.68,4,ai,0.68,8,ae,0.68,8})end
aA(0.12,0.26,0.64,0.68,0,17,{});H.car(0.46,0.88,true);return 54
end
ag[12]=function()dL(0.2,0.14,0.8,0.7,19,12,6);al(0.12,0.88,11);al(0.9,0.82,12);return 38 end
ag[13]=function(w,J,J,dH)if not dH then H.smoke(0.2,0.2,60,8);H.smoke(0.4,0.2,50,7)end
aU(0.86,0.72,6,6,0,12,'dome')for e=3,0,-1 do
local ae,ai=0.08+e*0.17,0.25+e*0.17
aq({ae,0.84,14,ae,0.84,23,ai,0.84,14,ai,0.38,14,ae,0.38,23,ae,0.84,23})local m,q={i(ae,0.84,23)},{i(ae,0.38,23)};local g,G={i(ai,0.38,14)},{i(ai,0.84,14)}H.hatch(m[1],m[2],q[1],q[2],g[1],g[2],G[1],G[2],4);dk({ae,0.84,14,ae,0.84,23,ae,0.38,23,ai,0.38,14,ai,0.84,14})
end
aA(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aU(0.2,0.2,4,3,0,60);aU(0.4,0.2,4,3,0,50);cM(0.04,0.04,0.96,0.95);return 62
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
local a,c=i(g[1],g[2],0);local z=g[3]local n={a-z,c,a-z*0.6,c-z*0.5,a-z*0.3,c-z*0.45,a,c-z*0.8,a+z*0.3,c-z*0.55,a+z*0.7,c-z*0.4,a+z,c,a-z,c}H.path(n);for e=0,4 do local m=a-z*0.6+e*z*0.3;H.path({m,c-2-e%3*2,m+4,c-4-e%2*2,m+3,c-1})end
H.mark(n)end
return 18
end
ag[19]=function(w)local t=w%3==0 and 24 or 15
ea(0.18,0.68,0.64,11)if t>20 then b7(0.16,0.22,0.7,0.64,t)else bs(0.16,0.22,0.7,0.64,t,8)end
if t>20 then aA(0.16,0.22,0.7,0.64,12,t,{nl=5,wh=5})end
aA(0.16,0.22,0.7,0.64,0,B(t,12),{nl=3,w=5,wh=4});if t<=20 then aA(0.16,0.22,0.7,0.64,12,t,{})end
al(0.86,0.5,12);al(0.5,0.9,10);return t+10
end
ag[21]=function()for J,g in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do cu(g[1],g[2],g[1]+0.32,g[2]+0.24,8,6,'u',2);aq({g[1],g[2]+0.24,0,g[1],g[2]+0.24,8});aq({g[1]+0.32,g[2]+0.24,0,g[1]+0.32,g[2]+0.24,8});aJ(g[1]+0.03,g[2]+0.05,g[1]+0.29,g[2]+0.2,4,1,0)end
return 22
end
ag.hall=function(w)H.flag(0.46,0.5,70,12);bs(0.37,0.42,0.57,0.62,46,24,2)local a,c=i(0.47,0.62,38);H.path({a-3,c-3,a+3,c,a+3,c+5,a-3,c+2,a-3,c-3,a,c+1,a+1,c-2})aA(0.37,0.42,0.57,0.62,10,46,{});bs(0.1,0.2,0.88,0.6,20,9)aA(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});al(0.14,0.86,11);al(0.86,0.84,12);return 82
end
ag.flat=function(w)aJ(0.18,0.22,0.82,0.54,60,9,7);al(0.3,0.8,12);al(0.7,0.82,13);H.car(0.5,0.94,w%2==0);return 62 end
ag.bc=function(w)aJ(0.3,0.24,0.66,0.58,76,12,6,3);aJ(0.16,0.18,0.86,0.76,9,1,8);aq({0.48,0.4,76,0.48,0.4,92});H.car(0.5,0.94,w%2==0);return 92 end
ag.sq=function()for e=0,3 do local m=0.8+e*1.57;al(0.5+0.36*math.cos(m),0.5+0.36*math.sin(m),12)end;H.disc(0.5,0.5,9);H.disc(0.5,0.5,19);return 24 end
ag.bank=function()dL(0.22,0.2,0.78,0.72,22,10,5);H.car(0.5,0.92,true);return 40 end
ag.club=function(w)local m,q={i(0.2,0.62,22)},{i(0.66,0.62,22)}H.path({m[1],m[2],q[1],q[2],q[1],q[2]-9,m[1],m[2]-9,m[1],m[2],m[1]+3,m[2]-3,m[1]+6,m[2]-4,q[1]-5,q[2]-7,q[1]-3,q[2]-3});H.mark({m[1],m[2],q[1],q[2],q[1],q[2]-9,m[1],m[2]-9})
aJ(0.14,0.2,0.74,0.64,18,1,0);cp(0.42,0.64,9);al(0.88,0.7,13);return 34
end
ag.church=function(w)al(0.86,0.86,14);al(0.9,0.5,13)if w%2==0 then H.cross(0.3,0.66,56,11);aU(0.3,0.66,8,8,34,46,'dome')else H.cross(0.3,0.66,66,10);bs(0.2,0.56,0.4,0.76,38,28,2)end
aA(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});cu(0.34,0.2,0.7,0.72,17,14,'v',3);aA(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
ag.park=function(w)for J,g in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do al(g[1],g[2],g[3])end
local a,c=i(0.52,0.56,0);H.path({a-6,c-2,a-1,c-2,a+4,c,a+9,c});H.path({a-10,c+2,a-4,c+3})H.disc(0.52,0.56,15,true);H.disc(0.52,0.56,18)for J,g in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do al(g[1],g[2],g[3])end
return 26
end
local function fN(...)return(h.F[4042]or h.cold(4042,function()return H,de,bG,cM,aJ,al end))(...)end
local function gz(w,gq)
local a4={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for e,g in ipairs(a4)do if not(gq and(e+w)%2==0 or H.lod>0 and e%3==2)then al(g[1],g[2],15+(w*7+e*5)%7,(w+e*3)%5<3)end end
return 26
end
local function fP(w)local t=w%3
if t==0 then de(0.1,0.1,0.9,0.9,9)elseif t==1 then local n={};for e=0,9 do local s=0.1+e*0.09;local m,q=0.1,0.9;if e%2==1 then m,q=q,m end;for J,l in ipairs({m,s,0,q,s,0})do n[#n+1]=l end end;aq(n)else for e=0,2 do for r=0,2 do if(e+r)%2==0 then aU(0.22+e*0.28,0.22+r*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function ge(...)return(h.F[4043]or h.cold(4043,function()return H,i,dk,aq end))(...)end
local function eT(w)for e=0,3 do local a,c=i(0.25+(e*37+w*13)%50/100,0.25+(e*23+w*29)%55/100,0);H.path({a-4,c-4,a-1,c,a-1,c-6,a,c,a+3,c-5})end;return 6 end
local function gx(w)for e=0,2 do local a,c=i(0.3+e*0.2,0.7-e*0.22+(w+e)%3*0.1,0);H.path({a-12,c,a-7,c-2,a-2,c,a+3,c-2,a+8,c})end;return 2 end
local function gA()aq({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});aq({0.3,0.3,55,0.3,0.3,34})
aA(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for e=0,4 do aq({0.2+e*0.12,0.66,16,0.2+e*0.12,0.66,30})end
aq({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});aq({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local a,c=i(0.46,0.86,0);H.path({a-9,c,a-3,c-5,a+3,c-5,a+9,c,a-9,c});return 60
end
local function f7(...)return(h.F[4044]or h.cold(4044,function()return b,de,bs,x,B,aJ,al,aA end))(...)end
aT.KIND=ag
local function fM(...)return(h.F[4045]or h.cold(4045,function()return H,ag,i,b,ea,di,aU,fN,cM,fP,cu,aq,x,f7,ak,ge,aJ,al,aA,eT,gz,gA end))(...)end
local function f9(k,n,G,R,C)local w=ak(k*53+G*400+(R+9)*20+C+9,843,1000)if G==3 and C-R>=6 or G~=3 and(n.class or 1)<=2 and n.river and C-R>=8 then return gx(w)end
if w%3==0 then eT(w)end
end
local e5={[3]=1,[6]=1,hall=1}local function b5(...)return(h.F[4046]or h.cold(4046,function()return c5,dW,dX,bO,b1,H,bP,b4,fM,aq,x,B,f9 end))(...)end
function aT.draw(k,G,cA)local g=aT.cache
if not g or g.plan~=cA or g.d~=G or g.cid~=k then
local n=y.Cities()[k]
local aa,cZ
for dw=0,3 do H.lod=dw;aa,cZ=b5(k,n,G,cA);if#aa<=800 then break end end
H.lod=0
g={plan=cA,d=G,cid=k,out=aa,tall=cZ}aT.cache=g
end
H.show(g.out)return g
end
function aT.spot(p)local R,C=(p-1)%bP,F((p-1)/bP);return dW+(R-C)*bO,dX+(R+C+1)*b1 end
function aT.touch(a,c)local cZ=aT.cache and aT.cache.tall or{}for bn=2*bP-2,0,-1 do
for R=x(0,bn-bP+1),B(bP-1,bn)do
local p=(bn-R)*bP+R+1
local fB,ef=aT.spot(p)local cL=math.abs(a-fB)if cL<=bO and c<=ef+b1*(1-cL/bO)and c>=ef-x((cZ[p]or 0)*(cL<bO*0.62 and 1 or 0),b1*(1-cL/bO))then return p end
end
end
end
function aT.pick(...)return(h.F[4047]or h.cold(4047,function()return aT,bO,b1,b4,b,F,x end))(...)end
function aT.label(p,w,aQ)
local a,c=aT.spot(p)local l=15+F(utf8.len(w)*9.6)local cS,cc=Y(a-F(l/2),2,478-l),c+b1-15
if cc+20>c5 then cc=c5-20 end
b.cut(cS,cc,l,19);b.box(cS,cc,l,19)if aQ then b.ink(cS,cc,4,19)end
b.text(cS+(aQ and 5 or 2),cc,w,l-(aQ and 6 or 4),16,true)end
function aT.named(u,fT)return e5[u.t=='obj'and u.k or u.t]and fT end
h.reg('townart',{reset=function()aT.cache=nil end})
end
do
local b=h.V
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local j,ak=b.L,b.roll
local y,an,aL,af=b.World,b.Civic,b.Items,b.Town
local function Q(s)return j(s[1],s[2])end
local function K()return b.elapsed or 0 end
local function aZ(p)return-F(-p)end
local function L(p)return b.Scene.dice(p)end
local P={gone={},job=nil,dir=nil}b.Works=P
local function es(k)return b.Politics.mayorCid==k end
local function aQ(k)local z=af.own[k];if not z then z={};af.own[k]=z end;return z end
function P.wage(k)return Y(O((an.meanWeeklyWage(y.Cities()[k])or 30)*0.75),14,50)end
local c6={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}P.MAN=c6
function P.razeMan(u)local e=u.t=='obj'and u.k or u.t=='own'and(u.o.k=='m'and(tonumber(u.o.s)or u.o.s)or u.o.k=='lot'and(u.o.bk or u.o.b)or u.o.k)or u.t
if e=='house'then return 8+F((u.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[e]or x(4,aZ((c6[e]or 16)/2))
end
function P.buildMat(k,bV)return O(bV*P.wage(k)*0.4)end
function P.razeMat(k,bV)return O(bV*P.wage(k)*0.1)end
function P.big(ap)if ap.pay=='city'then return nil end
if b.Block.large(ap)then return 4 end
local o=ap.fid and P.firm(ap.fid)or not ap.fid and ap.a=='build'and(ap.key=='shop'or ap.key=='store')and af.firmNear(ap.cid,ap.i)
return o and b.Biz.size(o)or 1
end
function P.k(ap)return P.big(ap)or b.Politics.k(ap.cid)end
local function eu(p)local w=1;while p/w>=1000 do w=w*10 end;return O(p/w)*w end
function P.usual(k,ap)local p=ap.mw*P.wage(k)*1.25+ap.mat;return ap.pay=='city'and eu(p*b.Politics.k(k))or O(p)end
function P.plan(...)return(h.F[4048]or h.cold(4048,function()return c6,P,af,b,aZ,x,O end))(...)end
function P.comp(k,R)return O(B(af.landPrice(k,R)or 60,(aL.homePrice(y.Cities()[k])or 400)*2)*0.6)end
local e1={{{false,'The Dawn crew'},{false,'Kuzin brothers'},{false,'Good Luck & Co'},{false,'Uncle Pasha\'s crew'},{false,'Two with a crowbar and one more'}},
{{false,'Lindberg Builders'},{false,'Plumb Line Ltd'},{false,'Gordeyev Builders'},{false,'Brick Office'},{false,'Weber\'s men'}},{{false,'Monolith Trust'},{false,'Colossus Company'},{false,'House of Van Dyck'},{false,'Progress Society'},{false,'Orlov Engineers'}},
}function P.offers(...)return(h.F[4049]or h.cold(4049,function()return e1,P,aZ,F,x,B,eu,K,ak,O end))(...)end
local function bJ(u,k)if u.py=='c'then local J,gu=b.Politics.ensureCityGov(k);return gu end
local o=P.firm(u.f)return b.person.cash+(o and x(0,o.cash)or 0)
end
local function dB(u,k,p)if u.py=='c'then b.Politics.treasury[k]=b.Politics.treasury[k]-p
else local o=P.firm(u.f);if o then b.Biz.payFrom(o,p)else b.person.cash=b.person.cash-p end end
end
function P.firm(bt)for p,o in ipairs(b.Biz and b.Biz.firms or{})do if o.id==bt then return o,p end end end
function P.away(o)local p=0
for J,u in pairs(af.own[o.cid]or{})do if u.w and u.cw and u.cw.f==o.id then p=p+u.cw.n end end
if o.b and o.b.cw then p=p+o.b.cw.n end
return B(p,o.workers or 0)end
function P.hands(k)local a3,bT
for J,o in ipairs(b.Biz and b.Biz.firms or{})do
if o.cid==k and not o.illegal and o.cond>0 then local p=(o.workers or 0)-P.away(o);if p>(bT or 0)then a3,bT=o,p end end
end
return a3,bT or 0
end
local d3=0.75
function P.crewWeeks(bV,p)return x(1,aZ(bV/(p*d3)))end
function P.crew(k,R,G)local u=aQ(k)[R]
if not u or not u.cw then return false end
local o=P.firm(u.cw.f)if not o or G>0 and(o.workers or 0)-P.away(o)<G then return false,j(false,'There are no free workers.')end
if u.cw.n+G<0 then return false end
return h.tx(function()u.cw.n=u.cw.n+G;if u.cw.n>0 then u.w=P.crewWeeks(u.mw,u.cw.n)end;return true end)
end
function P.gains(k,e)local p=0
for J,u in pairs(af.own[k]or{})do if u.k=='m'and not u.w and u.s==tostring(e)then p=p+1 end end
local d=y.Cities()[k].services[e]return p,p*(d and not d.built and x(1,O(d.count/5))or 1)end
function P.loss(k,e)local n=y.Cities()[k]
local d=n.services and n.services[e]local bc,br,dE=0,P.gains(k,e)for ah,s in pairs(P.gone[k]or{})do if s and tonumber(ah:match('^(%d+):'))==e then bc=bc+1 end end
local b8=d and not d.built and(bc>0 and af.plan(k).shown[e]or B(5,d.count))or 0
return bc>0 and Y((bc-br)/x(1,b8),0,1)or 0,bc,br,b8,dE
end
function P.lacks(k,e)return P.loss(k,e)>=1 end
local dS={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function P.anger(...)return(h.F[4050]or h.cold(4050,function()return dS,an,P,af,y,F,x,O end))(...)end
function P.mood(k)local p=0
for e,m in pairs(dS)do local w=P.loss(k,e);if w>0 then p=p-m[2]*w end end
return p
end
function P.social(k,R)local G=y.Cities()[k].d
local eA=x(1,G.pop)return 2+O(G.poor/eA*22),O((G.rich+G.middle*0.25)/eA*(R<=36 and 26 or 12))
end
function P.can(k,R,m)local u=af.plan(k)[R]if not es(k)then return false end
if u.t=='obj'then
if an.private(u.k)then if b.Power.dirty()and m~='close'and m~='move'then return true end;return false,j(false,'It is a private business. The town cannot pull it down.')end
if u.k>=5 and u.k<=8 or u.k==14 then return false,j(false,'Stations and the airfield belong to the country, not the town.')end
return true
end
if m=='raze'and u.t=='house'then
local J,J,ft=b.Politics.ensureCityGov(k)
if(u.c or 5)>2 and ft<50 then return false,j(false,'The council protects sound houses while approval is below 50%.')end
return true
end
if u.t=='own'then return u.o.k=='m'and not u.o.w end
return m=='raze'and(u.t=='park'or u.t=='church'or u.t=='ruin'or u.t=='wood'or u.t=='field')
end
local function cw(u)return u.t=='obj'and u.k..':'..u.u or(u.t=='park'or u.t=='church')and u.t..':1'or nil end
local function cW(k,ah,s)P.gone[k]=P.gone[k]or{};P.gone[k][ah]=s;if not next(P.gone[k])then P.gone[k]=nil end end
function P.drop(k,u)local e=cw(u);if e then cW(k,e,'x')end end
function P.close(...)return(h.F[4051]or h.cold(4051,function()return h,an,j,P,af,b,cw,K,cW end))(...)end
function P.start(...)return(h.F[4052]or h.cold(4052,function()return h,an,aL,j,P,Q,af,b,aZ,F,cw,x,B,aQ,dB,bJ,cW end))(...)end
function P.homeAt(k,R)local bT,p={},0
for J,t in ipairs(aL.props(k))do if t.at==R then return t elseif not(t.at and aQ(k)[t.at]and aQ(k)[t.at].k=='home')then bT[#bT+1]=t end end
for C=1,R do local a=aQ(k)[C];if a and a.k=='home'and not a.w then local cO;for J,t in ipairs(aL.props(k))do if t.at==C then cO=true end end;if not cO then p=p+1 end end end
return bT[p]end
function P.tick(k,u,ac)if not u.mw then u.w=u.w-1;return u.w<=0 end
local eV=u.k=='raze'and j(false,'Demolition')or af.ownName(u)local function Z(w,aR)b.log(j(false,'Building'),eV..': '..w);if aR and ac and not ac.stopReason then ac.stopReason=eV..': '..w end end
if u.cw then
local o=P.firm(u.cw.f)local p=o and B(u.cw.n,o.workers or 0)or 0
u.cw.n=p
if p<=0 then return false end
u.mw=x(0,u.mw-p*d3)if u.mw<=0 then return true end
u.w=P.crewWeeks(u.mw,p)return false
end
local g=u.ct
if not g then return false end
if not g.g then
g.g=1
if L(1000)<=g.s*10 then
Z(g.n..j(false,' vanished with the advance. Find somebody else.'),true)u.ct,u.st=nil,1
return false
end
end
local cK=B(g.q,g.r)if cK>0 then
if bJ(u,k)<cK then
if not g.w then g.w=1;Z(j(false,'there is nothing to pay with, the work has stopped.'),true)end
return false
end
g.w=nil;dB(u,k,cK);g.r=g.r-cK
end
u.mw=x(0,u.mw-g.p)if u.mw>0 then
if not g.l and u.mw<=g.p and L(100)<=g.e then
if g.r>0 then dB(u,k,B(g.r,x(0,bJ(u,k))))end
Z(g.n..j(false,': finished a week early.'))
return true
end
u.w=x(1,aZ(u.mw/g.p))return false
end
if not g.l and L(100)<=g.d then
g.l=1
local p=L(x(1,aZ(g.t/2)))u.mw=p*g.p;u.w=p
Z(g.n..j(false,' are late. More weeks: ')..p..'.',true)return false
end
return true
end
function P.cleared(k,R,u)
if u.b=='wood'and u.to=='lot'then b.person.cash=b.person.cash+6 end
aQ(k)[R]=u.to=='clear'and{k='clear'}or{k='lot',c=u.c}end
function P.moved(k,u)local R=u.mv
local ex=af.plan(k)[R]local ah=ex and cw(ex)if ah then cW(k,ah,'x')end
local p=x(4,B(8,u.rw or 8))
aQ(k)[R]={k='raze',to='clear',py='c',mw=u.rw or 8,w=aZ((u.rw or 8)/p),ct={n=j(false,'The same builders'),p=p,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}u.mv,u.rw=nil,nil
end
local function dh(n,G)local k=n.id
if n.ghost or not k then return end
local bi,a5,bj=0,0,0
local bI={}for ah,s in pairs(P.gone[k]or{})do local e=tonumber(ah:match('^(%d+):'));if e then if not an.private(e)then bI[e]=true end elseif ah=='park:1'and s then bj=bj-1 end end
for J,u in pairs(af.own[k]or{})do
if u.k=='m'and not u.w then
local e=tonumber(u.s)
if e and not an.private(e)then bI[e]=true elseif u.s=='park'then bj=bj+1 end
end
end
for e in pairs(bI)do
local aD,bc,br,b8,dE=P.loss(k,e)if br>0 and not n.services[e]then an.newService(n,e)end
local d=n.services[e]if d then
if d.built then an.setOpen(n,e,br)else an.setOpen(n,e,(bc>=b8 and 0 or aZ(d.open*(1-bc/b8)))+dE)end
end
local bu=x(0,br-bc)if e==3 then bi=bi+bu*(b8==0 and 3 or 1)-aD*4 elseif e==22 then bi=bi+bu-aD
elseif e==4 or e==11 then a5=a5+bu-aD*(e==4 and 3 or 2)elseif e==15 then bi=bi-aD;a5=a5-aD*2
elseif e==16 then bj=bj+bu-aD*3;bi=bi-aD
elseif e==17 or e==18 then bj=bj+bu-aD*(e==17 and 4 or 3)end
end
for ah,bk in pairs(af.fix[k]or{})do
if K()-bk<360 then
local e=tonumber(ah:match('^%d+'))if e==3 or e==22 then bi=bi+0.5 elseif e==4 or e==11 then a5=a5+0.5 elseif e>=15 and e<=18 then bj=bj+0.5 end
end
end
if next(bI)then af.touch()end
local function bQ(o,p)if p~=0 then G[o]=Y((G[o]or 5)+F(B(3,p)+0.5),0,10)end end
bQ('care',bi);bQ('safe',a5);bQ('clean',bj)end
function P.tender(ap)P.job=ap;b.err=nil;b.screen='tender'end
local function gs(...)return(h.F[4053]or h.cold(4053,function()return j,Q,af,b end))(...)end
local function fL(...)return(h.F[4054]or h.cold(4054,function()return j,P,Q,af,b,aQ,bJ,gs end))(...)end
local function fI(...)return(h.F[4055]or h.cold(4055,function()return an,j,P,af,b,y,cw,es end))(...)end
h.reg('works',{reset=function()P.gone,P.job={},nil end,city_mod=dh,extra=function()return{g=P.gone}end,setExtra=function(a)P.gone,P.job=a.g or{},nil;if next(P.gone)and#y.Cities()>0 then an.refresh();af.touch()end end,
screens={tender=fL,orders=fI},})
end
do
local b=h.V
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local j,ak=b.L,b.roll
local y,an,X,aL,as=b.World,b.Civic,b.Hero,b.Items,b.Transit
local function Q(s)return j(s[1],s[2])end
local function fn(d)return b.Town and b.Town.word(d)or''end
local ar={sold={},seen={}}b.Market=ar
local function K()return b.elapsed or 0 end
local cD={{1,'cart',{false,'"Swift" bicycle'},1890,2100,22,1.5,1.1,0,0,10,15,{false,'light, needs no hay'}},{2,'cart',{false,'Farm cart'},0,1960,38,2.0,1.7,0,0,60,90,{false,'carries a lot, moves slowly'}},
{3,'cart',{false,'Sprung chaise'},0,1945,66,1.5,1.1,0,0,40,60,{false,'quick, made for travel'}},{4,'cart',{false,'Covered wagon'},0,1945,88,2.1,1.8,0,0,120,190,{false,'almost a house on wheels'}},
{5,'car',{false,'Forward T'},1910,1930,260,1.1,0.75,14,18,90,140,{false,'simple and tough'}},{6,'car',{false,'Fallow'},1928,1952,340,1.0,0.6,18,20,110,170,{false,'a family car'}},{7,'car',{false,'Volant Luxe'},1932,1960,620,0.9,0.5,24,24,120,190,{false,'fast and expensive'}},
{8,'car',{false,'Percheron lorry'},1924,1962,480,1.2,0.8,9,26,320,520,{false,'a lorry for business'}},{9,'car',{false,'Grasshopper motorcycle'},1920,2100,140,0.9,0.55,12,12,15,20,{false,'cheap and breezy'}},
{10,'car',{false,'Dawn'},1954,1986,420,0.9,0.45,15,24,120,200,{false,'a reliable town car'}},{11,'car',{false,'Boar off-roader'},1947,2100,560,0.8,0.6,4,28,170,260,{false,'not afraid of bad roads'}},
{12,'car',{false,'Pony'},1958,1992,250,1.0,0.55,20,16,70,110,{false,'tiny, but your own'}},{13,'car',{false,'Meridian'},1978,2100,720,0.8,0.35,16,30,140,230,{false,'made for long roads'}},{14,'car',{false,'Atlas truck'},1960,2100,900,1.0,0.6,8,36,650,1100,{false,'carries a whole workshop'}},
{15,'boat',{false,'Punt'},0,2100,30,2.2,2.2,0,0,40,60,{false,'for lakes and quiet shores'}},{16,'boat',{false,'Sailing boat'},0,2100,74,1.4,1.4,0,0,70,110,{false,'goes under sail'}},{17,'boat',{false,'Seagull launch'},1918,2100,280,0.8,0.8,0,0,90,140,{false,'the fastest on water'}},
}ar.CARS=cD
local fb={cart=2,car=6,boat=15}function as.spec(s)return cD[s.m or fb[s.kind]or 2]end
function as.name(s)local w=cD[s.m or 0]return w and Q(w[3])or s.kind=='car'and j(false,'Automobile')or s.kind=='cart'and j(false,'Cart')or j(false,'Boat')
end
function as.hexHours(s,cv)local w=as.spec(s);return w[cv and 8 or 7]end
function as.tank(s)return x(1,as.spec(s)[10])end
function as.fixCost(s)local fX=aL.ownedHome[y.S(b.hero)or 0]return x(4,O(as.spec(s)[6]*0.045*(b.Home.has(fX,'garage')and 0.5 or 1)))
end
function as.value(s)return x(3,O(as.spec(s)[6]*(0.1+0.055*s.cond)))end
local function ec(G)return F(K()/G)+(b.year or 0)*3 end
local fo={{false,'the pharmacist\'s widow'},{false,'a retired captain'},{false,'a garage at the edge of town'},{false,'a physics teacher'},{false,'the heirs'},{false,'a hill farmer'},{false,'a former cabman'},{false,'a dealer'}}
function ar.vehicles(...)return(h.F[4056]or h.cold(4056,function()return cD,ar,b,y,fo,ec,x,B,ak,O end))(...)end
function ar.sharp(f)return X.craftLevel(f,6)>=20 or X.craftLevel(f,19)>=20 end
function ar.buyVehicle(...)return(h.F[4057]or h.cold(4057,function()return h,j,ar,Q,as,b,F,x,K end))(...)end
function ar.sellVehicle(s)local ej=as.value(s)return h.tx(function()b.person.cash=b.person.cash+ej
for e,v in ipairs(as.vehicles)do if v==s then table.remove(as.vehicles,e);break end end
as.activeVid=0;as.syncHere();y.updateRoutes()b.err=j(false,'Sold for ')..b.dollars(ej)..'.'return true
end)end
local function fx(...)return(h.F[4058]or h.cold(4058,function()return b,y,F end))(...)end
local function fD(...)return(h.F[4059]or h.cold(4059,function()return h,j,ar,Q,b,y,fx,F,K end))(...)end
local b0={{{false,'Attic room'},0.30,1,false,{},1,{false,'a low ceiling and the best view in town'},{{1}}},
{{false,'Flat'},0.62,2,false,{},2,{false,'two rooms, the neighbours hear everything'},{{2}}},{{false,'Old cottage'},0.55,2,true,{garden=1},1,{false,'it creaks, but has an apple tree'},{{2},{1,1}}},
{{false,'House'},1.0,3,true,{},1,{false,'solid walls and a yard'},{{2,1},{3}}},{{false,'Large flat'},1.15,4,false,{books=1},3,{false,'tall windows, parquet, a library'},{{4}}},{{false,'House with a workshop'},1.3,4,true,{work=1},1,{false,'the former owner was a joiner'},{{4},{2,2},{3,1}}},
{{false,'Mansion'},2.6,8,true,{stove=1,books=1,garden=1},2,{false,'stucco, a garden and echoing halls'},{{4,4},{3,3,2}}},{{false,'Long barrack'},0.95,6,true,{},1,{false,'one floor, six doors in a row'},{{6}}},
{{false,'Long two-storey house'},2.4,10,true,{stove=1},2,{false,'two floors of five rooms, fit for an inn'},{{5,5}}},{{false,'Tenement house'},3.0,12,true,{pipes=1},3,{false,'twelve rooms, four floors and an eternal draught on the stairs'},{{3,3,3,3},{4,4,4}}},
{{false,'Tower house'},0.9,3,true,{},1,{false,'one room per floor: tea is upstairs'},{{1,1,1},{1,1,1,1}}},}ar.HOMES=b0
function ar.homeName(t)return t and t.tp and b0[t.tp]and Q(b0[t.tp][1])or j(false,'Own house')end
function ar.hasYard(t)return not t.tp or b0[t.tp]==nil or b0[t.tp][4]end
function ar.homes(...)return(h.F[4060]or h.cold(4060,function()return b0,aL,ar,y,ec,x,B,ak,O end))(...)end
function ar.buyHome(...)return(h.F[4061]or h.cold(4061,function()return h,an,aL,j,ar,Q,b,y,x,K,O end))(...)end
local function ek(a,c,bg,bA)b.House.facade(a,c,bg,bA)end
local function fF(...)return(h.F[4062]or h.cold(4062,function()return j,ar,Q,b,y,ek end))(...)end
local function fE(...)return(h.F[4063]or h.cold(4063,function()return h,aL,j,ar,fn,b,y,ek,x,O end))(...)end
h.reg('market',{reset=function()ar.sold,ar.seen={},{}end,week_end=function()for J,n in ipairs({ar.sold,ar.seen})do for e,G in pairs(n)do if K()-G>60 then n[e]=nil end end end
for J,s in ipairs(as.vehicles)do
local t=aL.ownedHome[y.S(s.hex)or 0]if not b.Home.has(t,'garage')then
s.wear=(s.wear or 0)+1
if s.wear>=20 then s.wear=0;s.cond=x(1,s.cond-1)end
end
end
end,extra=function()local eS,el={},{}for J,s in ipairs(as.vehicles)do eS[s.id]={m=s.m,w=s.wear}end
for k,t in pairs(aL.ownedHome)do el[k]={t=t.tp,f=t.f,m=t.mode,r=t.r,a=t.at}end
return{v=eS,h=el,s=ar.sold,e=ar.seen}end,setExtra=function(a)ar.sold,ar.seen=a.s or{},a.e or{}for J,s in ipairs(as.vehicles)do local m=a.v and a.v[s.id];if m then s.m,s.wear=m.m,m.w end end
for k,m in pairs(a.h or{})do local t=aL.ownedHome[k];if t then t.tp,t.f,t.mode,t.r,t.at=m.t,m.f,m.m,m.r,m.a end end
end,screens={cars=fD,homes=fF,estate=fE},})
end
do
local b=h.V
local H,aF=b.Iso,b.Home
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local j,ak=b.L,b.roll
local y,aL=b.World,b.Items
local function Q(s)return j(s[1],s[2])end
local U={f=1,c=1,up=nil,pick=false}
b.House=U
local A,aV,al=H.path,H.mark,H.tree
local function V(a,c,l,t)A({a,c,a+l,c,a+l,c+t,a,c+t,a,c});aV({a,c,a+l,c,a+l,c+t,a,c+t})end
local function W(a,c,l,t)local f,bp={},false
if l>=t then for e=0,t-1 do local m,q=a,a+l-1;if bp then m,q=q,m end;bp=not bp;f[#f+1]=m;f[#f+1]=c+e;f[#f+1]=q;f[#f+1]=c+e end
else for e=0,l-1 do local m,q=c,c+t-1;if bp then m,q=q,m end;bp=not bp;f[#f+1]=a+e;f[#f+1]=m;f[#f+1]=a+e;f[#f+1]=q end end
A(f);aV({a,c,a+l-1,c,a+l-1,c+t-1,a,c+t-1})end
local function a6(a,c,l,t,bh)H.hatch(a,c,a+l,c,a+l,c+t,a,c+t,bh or 3)end
local function ax(a,c,l,t,bh)H.hatch(a,c,a,c+t,a+l,c+t,a+l,c,bh or 3)end
local function aN(a,c,z)local f,bp={},false
for e=-z,z do local r=F((z*z-e*e)^0.5+0.5);local m,q=a-r,a+r;if bp then m,q=q,m end;bp=not bp;f[#f+1]=m;f[#f+1]=c+e;f[#f+1]=q;f[#f+1]=c+e end
A(f);aV({a-z,c-z,a+z,c-z,a+z,c+z,a-z,c+z})end
local function aw(a,c,z)local f={};for e=0,10 do local m=e*math.pi/5;f[#f+1]=a+z*math.cos(m);f[#f+1]=c+z*math.sin(m)end;A(f)end
local function av(a,d,eK)aN(a,d-(eK and 15 or 20),2)if eK then W(a-2,d-12,5,7);A({a+2,d-6,a+7,d-6,a+7,d,a+8,d,a+8,d-7,a+2,d-7})
else W(a-2,d-17,5,9);A({a-2,d-8,a-2,d,a-1,d,a-1,d-8,a+2,d-8,a+2,d,a+1,d,a+1,d-8})end
end
local function ez(a,c,l,t)A({a+2,c+t-3,a+l*0.4,c+4,a+l*0.6,c+t-5,a+l*0.75,c+5,a+l-2,c+t-3});V(a,c,l,t)end
local function cB(a,c,l,t)A({a+l/2,c,a+l/2,c+t,a+l/2,c+t*0.4,a,c+t*0.4,a+l,c+t*0.4})
A({a+1,c,a+4,c+t*0.5,a+1,c+t,a+2,c,a+1,c+t});A({a+l-1,c,a+l-4,c+t*0.5,a+l-1,c+t,a+l-2,c,a+l-1,c+t})V(a,c,l,t);A({a-2,c+t+1,a+l+2,c+t+1})end
local function f3(a,c,p)A({a,c,a,c+p,a-5,c+p+5,a+5,c+p+5,a,c+p,a-3,c+p+4,a+3,c+p+4})end
local aE={}U.DRAW=aE
function aE.bed(a,l,n,d,w)local q=B(l-4,46)W(a+2,d-20,3,20);V(a+5,d-15,9,5);a6(a+15,d-14,q-18,8,3);V(a+5,d-14,q-6,9);W(a+q-2,d-12,2,12);A({a+5,d-4,a+q-2,d-4})if l>58 then V(a+l-12,d-11,10,11);A({a+l-7,d-11,a+l-7,d-16,a+l-11,d-16,a+l-9,d-22,a+l-5,d-22,a+l-3,d-16,a+l-7,d-16})end
cB(a+F(l/2)-7,n+6,15,17)end
function aE.kitchen(...)return(h.F[4064]or h.cold(4064,function()return V,A,aw,W end))(...)end
function aE.living(...)return(h.F[4065]or h.cold(4065,function()return b,F,V,B,A,av,ez,ax,a6 end))(...)end
function aE.books(...)return(h.F[4066]or h.cold(4066,function()return F,V,x,A,av end))(...)end
function aE.work(...)return(h.F[4067]or h.cold(4067,function()return V,B,A,W end))(...)end
function aE.nursery(...)return(h.F[4068]or h.cold(4068,function()return aN,F,V,B,A,W end))(...)end
function aE.gym(a,l,n,d,w)local g=a+13
A({g,n,g,n+12});V(g-6,n+12,12,26);a6(g,n+13,6,24,2);av(a+29,d)if l>46 then local r=a+l-13;W(r-2,d-6,3,6);W(r+8,d-6,3,6);A({r,d-3,r+9,d-3})end
A({a+l-12,n+8,a+l-12,d-12,a+l-4,d-12,a+l-4,n+8,a+l-4,n+14,a+l-12,n+14,a+l-12,n+20,a+l-4,n+20,a+l-4,n+26,a+l-12,n+26})
end
function aE.office(a,l,n,d,w)local q=B(l-6,44)av(a+12,d-1,true);V(a+23,d-22,12,6);A({a+25,d-22,a+25,d-28,a+33,d-28,a+33,d-22})W(a+16,d-16,q-14,3);V(a+q-10,d-13,11,12);A({a+q-10,d-7,a+q+1,d-7});A({a+18,d-13,a+18,d})
ez(a+F(l/2)-13,n+7,26,15)end
function aE.rent(a,l,n,d,w)local q=B(l-14,36)W(a+2,d-16,2,16);V(a+4,d-13,7,4);V(a+4,d-11,q-4,6);a6(a+12,d-11,q-13,5,4);A({a+q,d-5,a+q,d})V(a+l-11,d-9,10,9);A({a+l-8,d-9,a+l-8,d-12,a+l-4,d-12,a+l-4,d-9})
if w%2==0 then av(a+l-6,d-10)end
cB(a+F(l/2)-8,n+6,15,16)end
function aE.dorm(a,l,n,d,w)local p=l>62 and 2 or 1
local q=p==2 and F((l-8)/2)or B(l-4,46)for e=0,p-1 do
local r=a+2+e*(q+4)for C=0,1 do
local c=d-6-C*20
V(r+3,c-7,7,4);V(r+2,c-4,q-4,5)
if(w+e+C)%3~=0 then aN(r+8,c-8,2);a6(r+12,c-9,q-17,6,2);A({r+11,c-4,r+12,c-9,r+q-5,c-8,r+q-3,c-4})end
end
W(r,d-36,2,36);W(r+q-2,d-36,2,36)end
end
function aE.shop(a,l,n,d,w)local q=B(l-6,40)av(a+q-8,d-10);V(a+8,d-24,10,3);A({a+13,d-21,a+13,d-17})
W(a+3,d-17,q,2);ax(a+4,d-14,q-2,14,5);V(a+4,d-15,q-2,15)for e=0,1 do
local c=n+13+e*12
for r=0,F((l-8)/8)-1 do local t=4+(r*3+e+w)%4;if(r+e)%3==0 then W(a+4+r*8,c-t,5,t)else V(a+4+r*8,c-t,5,t)end end
A({a+2,c,a+l-3,c,a+l-3,c+1,a+2,c+1})
end
end
function aE.plant(a,l,n,d,w)local g=a+16
aw(g,d-22,10);aw(g,d-22,4);for e=0,3 do local m=e*math.pi/4;A({g-10*math.cos(m),d-22-10*math.sin(m),g+10*math.cos(m),d-22+10*math.sin(m)})end
A({g-4,d-32,a+l-14,n+9,a+l-12,n+13,g+8,d-14});aw(a+l-12,n+10,4)
V(a+4,d-12,24,12);a6(a+5,d-11,22,10,3)if l>42 then av(a+l-12,d)end
if l>60 then V(a+l-32,d-8,9,8);V(a+l-30,d-15,8,7)end
end
function aE.bath(...)return(h.F[4069]or h.cold(4069,function()return aN,F,V,B,A,av,W end))(...)end
function aE.garage(...)return(h.F[4070]or h.cold(4070,function()return aN,F,V,aV,B,A,aw,W end))(...)end
function aE.hall(a,l,n,d,w)V(a+2,d-46,20,46);V(a+6,d-40,12,14);V(a+6,d-20,12,14);aN(a+19,d-22,1)if l>44 then
A({a+l-12,d,a+l-12,d-44,a+l-18,d-48,a+l-12,d-40,a+l-6,d-48});A({a+l-17,d,a+l-7,d})a6(a+l-22,d-40,8,22,2);A({a+l-22,d-40,a+l-18,d-46,a+l-14,d-40,a+l-14,d-18,a+l-22,d-18,a+l-22,d-40})end
if l>62 then V(a+28,d-44,11,22);A({a+30,d-30,a+37,d-40})end
end
function aE.empty(a,l,n,d,w)A({a+l-14,d,a+l-9,d-34,a+l-8,d-34,a+l-3,d,a+l-8,d-34,a+l-6,d-14,a+l-12,d-14,a+l-10,d-24,a+l-7,d-24,a+l-5,d-6,a+l-13,d-6})V(a+8,d-8,9,8);A({a+8,d-8,a+12,d-14,a+17,d-8})A({a,n+8,a+8,n,a,n+4,a+4,n,a,n+12,a+12,n})
end
local a1,b4=404,88
local aO
local function ca(t)local z=aF.rooms(t)local aK=0
for J,o in ipairs(z)do aK=x(aK,#o)end
local bA=b.Market.hasYard(t)local aH=B(90,F(330/aK))local aI=B(76,F((a1-b4-(bA and 62 or 52))/#z))local a_=240-F(aK*aH/2)
return z,aK,aH,aI,a_,bA
end
local function gc(...)return(h.F[4071]or h.cold(4071,function()return b,F,V,aV,B,A,aw,a6,W end))(...)end
local function b5(...)return(h.F[4072]or h.cold(4072,function()return a1,aE,aF,H,b,F,f3,ca,aV,B,A,gc,a6,W,al end))(...)end
local function ah(t,k)local n={k,t.cond,b.year,t.tp or 0,t.tenant and 1 or 0}
for J,o in ipairs(aF.rooms(t))do n[#n+1]=table.concat(o,',')end
for J,ab in ipairs(aF.UP)do n[#n+1]=t.up and t.up[ab[1]]and'1'or'0'end
return table.concat(n,';')end
function U.facade(...)return(h.F[4073]or h.cold(4073,function()return b,F,x,B end))(...)end
local function bu(a,c,bS)
b.cut(a,c,36,36);b.box(a,c,36,36);b.box(a+1,c+1,34,34);b.ink(a+9,c+16,18,4);b.ink(a+16,c+9,4,18)b.hit(a,c,36,36,bS,'+')end
function U.screen(t,k)local z,aK,aH,aI,a_,bA=ca(t)local f,n=b.person,y.Cities()[k]if U.h~=t then U.h,U.f,U.c,U.up,U.pick,U.add=t,1,1,nil,false,nil end
U.f=Y(U.f,1,#z);U.c=Y(U.c,1,#z[U.f])b.header(b.Market.homeName(t),y.title(n)..j(false,' · condition ')..t.cond..j(false,'/10 · rooms ')..aF.total(t)..(bA and j(false,' of 12')or''))local e=ah(t,k)
if not aO or aO.k~=e then aO={k=e,out=b5(t,k)}end
local dA=b.oy
b.oy=0
H.show(aO.out)for o,bD in ipairs(z)do for g in ipairs(bD)do
local a,c=a_+(g-1)*aH,a1-o*aI
if not U.up and not U.add and o==U.f and g==U.c then for r=3,5 do b.box(a+r,c+r,aH-2*r,aI-2*r)end end
b.hit(a,c,aH,aI,function()U.f,U.c,U.up,U.add,U.pick=o,g,nil,nil,false end,'room '..o..':'..g)end end
if bA then for o=1,#z+1 do if aF.canAdd(t,o)then
local p=z[o]and#z[o]or 0
local a,c=a_+p*aH+(o==1 and 8 or F(aH/2)-18),a1-o*aI+F(aI/2)-18
if o==#z+1 then a,c=a_-46>4 and a_-46 or 6,x(88,a1-#z*aI-38)elseif o==1 then a=B(438,a)end
bu(a,c,function()U.add,U.up,U.pick=o,nil,false end)end end end
b.oy=dA
if U.pick then
local C=0
for J,G in ipairs(aF.ROOMS)do if bA or not G[7]then
C=C+1
local a,c=8+(C-1)%2*234,412+F((C-1)/2)*39
b.btn(a,c,230,37,Q(G[2])..' · $'..G[3],function()if aF.setRoom(t,U.f,U.c,G[1])then U.pick=false end end)end end
b.bottom(b.go('estate'));return
end
local p=0
for J,ab in ipairs(aF.UP)do
if bA or ab[1]~='garden'then
local a,c=8+p%4*117,412+F(p/4)*40
local f_=t.up and t.up[ab[1]]local cT=({stove=j(false,'Heat'),garden=j(false,'Garden'),furn=j(false,'Furniture'),power=j(false,'Light'),pipes=j(false,'Water')})[ab[1]]b.box(a,c,113,37);if U.up==ab[1]then b.box(a+1,c+1,111,35);b.box(a+2,c+2,109,33)end
b.text(a+4,c+8,cT..(f_ and' ●'or' $'..ab[3]),105,17,true)b.hit(a,c,113,37,function()U.up,U.add=ab[1],nil end,cT)p=p+1
end
end
local c=p>4 and 498 or 460
if U.add and aF.canAdd(t,U.add)then
local g=aF.addCost(k,U.add)b.bold(16,c,U.add==#z+1 and j(false,'A new floor')or U.add==1 and j(false,'An extension at the side')or j(false,'A room on floor ')..U.add,448,21)
b.wrap(j(false,'The house grows by a room, up to 12. You decide later what it will be.'),c+27,444,21,2)b.btn(8,c+76,464,56,j(false,'Build the room · ')..b.dollars(g),function()
local o=U.add
if aF.addRoom(t,k,o)then U.f,U.c,U.add=o,#t.r[o],nil end
end)elseif U.up then
local ab
for J,v in ipairs(aF.UP)do if v[1]==U.up then ab=v end end
b.bold(16,c,aF.upName(ab,k),448,21)b.wrap(b.upper(Q(ab[4]))..(ab[5]and b.year<ab[5]and j(false,'. Available from ')..ab[5]..j(false,'')or'')..'.',c+27,444,21,2)
if t.up and t.up[ab[1]]then b.text(16,c+90,j(false,'Already there.'),448,19)else b.btn(8,c+76,464,56,j(false,'Install · $')..ab[3],function()aF.buildKey(ab[1])end)end
else
local aC=z[U.f][U.c]local G
for J,v in ipairs(aF.ROOMS)do if v[1]==aC then G=v end end
b.bold(16,c,aF.roomName(aC)..(#z>1 and j(false,' · floor ')..U.f or''),448,21)b.wrap(G and b.upper(Q(G[4]))..'.'or j(false,'Bare walls and a bucket of paint. Decide what it will be.'),c+27,444,21,2)
local eh=aC=='work'and not t.tenant and t==aL.ownedHome[k]b.btn(8,c+76,eh and 228 or 464,56,G and j(false,'Change purpose')or j(false,'What will it be?'),function()U.pick=true end)if eh then b.btn(244,c+76,228,56,j(false,'An evening · 3 h'),aF.evening)end
local em=aF.roomIncome(t,n)b.text(16,c+142,em>0 and j(false,'Rooms let bring in $')..em..j(false,' a week.')or bA and j(false,'The + sign on the picture adds a room.')or j(false,'A flat cannot grow: there are neighbours.'),448,17)
end
b.bottom(b.go('estate'))end
U.pen={frame=V,solid=W,shade=a6,rows=ax,ball=aN,ring=aw,person=av,window=cB,plus=bu,DRAW=aE}U.layout,U.build,U.BASE=ca,b5,a1
function U.forget()aO=nil end
h.reg('house',{reset=function()aO=nil;U.h=nil end})
end
do
local b=h.V
local U,am,a2,H=b.House,b.Biz,b.Works,b.Iso
if not(U and am and a2)then return end
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local aZ=math.ceil
local j=b.L
local y,af=b.World,b.Town
local function Q(s)return j(s[1],s[2])end
local i={f=1,c=1}b.Plant=i
local be=U.pen
local V,W,a6,ax,aN,aw,av,cB,bu=be.frame,be.solid,be.shade,be.rows,be.ball,be.ring,be.person,be.window,be.plus
local A,aV=H.path,H.mark
local d4,dY=6,4
local d2={2,12,6,12,12,[9]=12}function i.limit(o)return d2[o.fmt]or 0 end
function i.has(o)return o~=nil and not o.illegal and d2[o.fmt]~=nil end
local e_={{'store',{false,'Storeroom'},{false,'supplies -5%'},{false,'supplies cost 5% less, up to two count'},0.10},
{'office',{false,'Office'},{false,'keeps order'},{false,'two more workshops or six more departments run without losses, up to two count'},0.12},{'canteen',{false,'Canteen'},{false,'work +6%, calm'},{false,'people work 6% better, a third fewer accidents and strikes'},0.10},
{'fix',{false,'Repair shop'},{false,'half the wear'},{false,'equipment wears out half as fast'},0.12},{'power',{false,'Engine house'},{false,'own power'},{false,'the plant runs on when the town has no power'},0.16},
{'lab',{false,'Drawing office'},{false,'price +$1'},{false,'goods sell for $1 more, up to two count'},0.18},{'dock',{false,'Loading bay'},{false,'delivery -50%'},{false,'delivery at half price, 5% more buyers'},0.12},
{'show',{false,'Show window'},{false,'buyers +8%'},{false,'8% more buyers, up to two count'},0.10},}local e4,fd={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local cE={{'bread',{false,'Bread and grocery'},'loaf',0.10,0,1.15,1},{'meat',{false,'Meat and fish'},'sausage',0.14,1,1.05,1},{'fruit',{false,'Fruit and greens'},'apple',0.08,0,1.05,1},{'wear',{false,'Clothes'},'coat',0.16,2,0.9,1},
{'shoes',{false,'Shoes and bags'},'boot',0.16,2,0.85,1},{'ware',{false,'Household goods'},'pot',0.12,1,0.95,1},{'toys',{false,'Toys and books'},'ball',0.12,1,0.85,2},{'beauty',{false,'Perfume and haberdashery'},'bottle',0.16,3,0.75,2},
{'furn',{false,'Furniture'},'chair',0.22,4,0.65,2},{'tech',{false,'Radio and appliances'},'radio',0.28,5,0.7,2,1925},{'jewel',{false,'Watches and gold'},'watch',0.34,7,0.5,3},{'cafe',{false,'Cafe'},'cup',0.14,1,1,1},
}local e7={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local aj,bM={},{}for J,G in ipairs(cE)do aj[G[1]]=G end
for J,G in ipairs(e_)do bM[G[1]]=G end
local b3={a=1,b=2,c=3}
local e2={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local fe={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local dZ={{{false,'Forge and anvil'},{false,'Lathes'},{false,'Precision machines'},{false,'Stamping line'}},
{{false,'Hand looms'},{false,'Power looms'},{false,'Jacquard looms'},{false,'Automatic line'}},{{false,'Benches and saws'},{false,'Frame saw'},{false,'Joinery machines'},{false,'Cutting line'}},
{{false,'Ovens and vats'},{false,'Steam boilers'},{false,'Copper vats'},{false,'Bottling line'}},{{false,'Assembly tables'},{false,'Winding machines'},{false,'Precision benches'},{false,'Assembly line'}},
}local fh={{false,'Counter'},{false,'Glass cases and a till'},{false,'Self-service'}}function i.gears(o)return am.retail(o)and fe or e2 end
function i.gearName(o,p)return Q((am.retail(o)and fh or dZ[o.prof or 1]or dZ[1])[p])end
local function bm(w)local e,d=w:match('^(%a+)(%d*)$');return e,tonumber(d)or 1 end
i.split=bm
function i.works(e)return b3[e]~=nil or aj[e]~=nil end
function i.name(o,e)if e=='empty'then return j(false,'Empty space')end
if b3[e]then local q=am.branchDef(o.prof or 1);return(b.ru and q[6]or q[7])[b3[e]]end
return Q((aj[e]or bM[e])[2])end
local fk={'ware','wear','furn','bread','tech'}local function dD(o)return am.FORMATS[o.fmt][4]end
function i.rooms(...)return(h.F[4074]or h.cold(4074,function()return am,cE,i,fk,b,Y end))(...)end
function i.total(o)local p=0;for J,z in ipairs(i.rooms(o))do p=p+#z end;return p end
function i.sync(o)local p=0
for J,z in ipairs(o.r)do for J,w in ipairs(z)do if i.works(bm(w))then p=p+1 end end end
o.level=x(1,p);o.st=nil
end
function i.stats(...)return(h.F[4075]or h.cold(4075,function()return am,aj,i,b,y,aZ,x,B,O,bm end))(...)end
function i.line(o)local aa,eG={},{}for J,bD in ipairs(i.rooms(o))do for J,v in ipairs(bD)do local e=bm(v);if i.works(e)and not eG[e]then eG[e]=true;aa[#aa+1]=i.name(o,e)end end end
return table.concat(aa,', ')end
local function bJ(o)return b.person.cash+x(0,o.cash)end
local function eM(o,p,bS)if bJ(o)<p then b.err=j(false,'You need ')..b.dollars(p)..j(false,' in the cash box and wallet together.');return false end
return h.tx(function()am.payFrom(o,p);bS();i.sync(o);return true end)end
local function aD(o,e)if b3[e]then return 0.10+0.05*b3[e]end
return aj[e]and aj[e][4]or bM[e][5]end
function i.roomCost(o,e)return x(6,O(dD(o)*aD(o,e)))end
function i.gearCost(o,d)return x(5,O(dD(o)*i.gears(o)[d][6]))end
function i.setRoom(...)return(h.F[4076]or h.cold(4076,function()return bM,aj,j,i,b,eM,bm end))(...)end
function i.setGear(...)return(h.F[4077]or h.cold(4077,function()return j,i,b,B,eM,bm end))(...)end
function i.canAdd(o,m)local z=i.rooms(o)if i.total(o)>=i.limit(o)or o.b then return false end
if m==#z+1 then return m<=dY and i.limit(o)>2 end
return z[m]~=nil and#z[m]<(m==1 and d4 or#z[m-1])end
function i.job(o,m)local p=i.total(o)local g=O(dD(o)*0.36*(1+0.12*(p-1))*(m>1 and 1.15 or 1))local q=o.b
if q then return{cid=o.cid,i=2000+o.id,a='sec',fid=o.id,fl=q.fl,mw=x(1,aZ(q.mw)),mat=0}end
return{cid=o.cid,i=2000+o.id,a='sec',fid=o.id,fl=m,mw=x(3,O(g*0.5/a2.wage(o.cid))),mat=O(g*0.3)}end
function i.begin(...)return(h.F[4078]or h.cold(4078,function()return h,am,j,i,Q,b,a2,aZ,bJ end))(...)end
local function eB(o,m,gy)local z=i.rooms(o)if m>1 and(not z[m-1]or#(z[m]or{})>=#z[m-1])then m=1 end
z[m]=z[m]or{}
z[m][#z[m]+1]=gy
i.sync(o)end
function i.grow(...)return(h.F[4079]or h.cold(4079,function()return am,cE,dY,i,d4,eB,bm end))(...)end
function i.shrink(o)local z=i.rooms(o)if i.total(o)<2 then return end
local ch=z[#z]local e=bm(ch[#ch])if i.works(e)and i.stats(o).n<=1 then return end
table.remove(ch);if#ch==0 then z[#z]=nil end
i.sync(o)end
local function bE(J,ac)for J,o in ipairs(am.firms)do
if o.b and o.cond>0 and a2.tick(o.cid,o.b,ac)then
eB(o,o.b.fl,'empty');o.b=nil
o.lastEvent=j(false,'The extension is ready. Decide what it will be.')b.log(j(false,'Building'),o.name..j(false,': the extension is ready.'))if ac and not ac.stopReason then ac.stopReason=o.name..j(false,': the extension is ready.')end
end
end
end
local ao={}function ao.loaf(a,c)A({a,c,a,c-4,a+2,c-7,a+8,c-7,a+10,c-4,a+10,c,a,c});A({a+3,c-6,a+4,c-3});A({a+6,c-6,a+7,c-3})end
function ao.sausage(a,c)for e=0,1 do W(a+1+e*5,c-9,3,8)end;A({a,c-11,a+10,c-11})end
function ao.apple(a,c)aN(a+4,c-3,3);A({a+4,c-6,a+6,c-9})end
function ao.coat(a,c)A({a+3,c-10,a+7,c-10,a+10,c-6,a+8,c-5,a+8,c,a+2,c,a+2,c-5,a,c-6,a+3,c-10});A({a+5,c-10,a+5,c})end
function ao.boot(a,c)W(a+1,c-9,4,7);W(a+1,c-3,9,3)end
function ao.pot(a,c)W(a+1,c-6,8,6);A({a-1,c-5,a+11,c-5});A({a+1,c-8,a+8,c-8,a+5,c-8,a+5,c-10})end
function ao.ball(a,c)aw(a+5,c-5,4);A({a+1,c-5,a+9,c-5})end
function ao.bottle(a,c)for e=0,1 do V(a+e*6,c-6,4,6);A({a+2+e*6,c-6,a+2+e*6,c-10})end end
function ao.chair(a,c)A({a+1,c,a+1,c-10,a+2,c-10,a+2,c-5,a+8,c-5,a+8,c,a+7,c,a+7,c-4,a+2,c-4,a+2,c})end
function ao.radio(a,c)V(a,c-8,11,8);aw(a+4,c-4,2);A({a+8,c-6,a+8,c-2})end
function ao.watch(a,c)aw(a+5,c-5,5);A({a+5,c-8,a+5,c-5,a+7,c-4})end
function ao.cup(a,c)V(a+1,c-5,6,5);A({a+7,c-4,a+9,c-4,a+9,c-1,a+7,c-1});A({a+3,c-7,a+4,c-10})end
function ao.radiator(a,c)for e=0,3 do A({a+e*3,c,a+e*3,c-9,a+e*3+1,c-9,a+e*3+1,c})end;A({a,c-8,a+10,c-8});A({a,c-2,a+10,c-2})end
function ao.tool(a,c)W(a,c-10,9,4);W(a+3,c-6,2,6)end
function ao.roll(a,c)aw(a+3,c-4,4);A({a+3,c-8,a+10,c-8,a+10,c,a+3,c})end
function ao.crate(a,c)V(a,c-9,10,9);A({a,c-9,a+10,c});A({a,c,a+10,c-9})end
function ao.can(a,c)for e=0,1 do V(a+e*6,c-8,5,8);W(a+e*6,c-6,5,3)end end
function ao.battery(a,c)V(a,c-7,10,7);W(a+1,c-9,3,2);W(a+7,c-9,3,2);A({a,c-4,a+10,c-4})end
function ao.wheel(a,c)aw(a+5,c-5,5);aN(a+5,c-5,1)end
local function gi(a,l,c,bH,p,gk)local bh=14
p=B(p or 9,F((l-6)/bh))local m=a+l-p*bh
for e=0,p-1 do if(e+(gk or 1))%4~=0 then ao[bH](m+e*bh,c-1)end end
A({m-2,c,a+l-2,c});A({m-2,c+1,a+l-2,c+1})
end
local D={}D[1]={function(a,l,n,d)A({a+6,d-28,a+10,n,a+18,n,a+22,d-28,a+6,d-28});V(a+4,d-14,20,14);ax(a+5,d-13,18,12,4)A({a+8,d-14,a+11,d-21,a+13,d-16,a+16,d-23,a+20,d-14})local r=a+B(l-18,44);W(r-2,d-14,16,3);W(r+2,d-11,7,5);W(r-1,d-6,13,6);av(r-10,d)
end,function(a,l,n,d)local q=B(l-18,40)V(a+3,d-34,q,34);for e=1,F(q/5)-1 do A({a+3+e*5,d-32,a+3+e*5,d-13})end
W(a+1,d-35,q+4,3);W(a+1,d-14,q+4,4);a6(a+4,d-24,q-2,10,2);av(a+q+11,d-1,true)end,function(a,l,n,d)local q=B(l-14,44)
W(a+2,d-16,q,3);A({a+5,d-13,a+5,d,a+8,d-13});A({a+q-2,d-13,a+q-2,d,a+q-5,d-13})V(a-1+6,d-21,q-2,4);A({a+22,d-21,a+32,d-33,a+37,d-30,a+28,d-21,a+26,d-23});av(a+q+7,d)end,function(a,l,n,d)A({a+2,d,a+2,d-22,a+6,d-29,a+15,d-32,a+24,d-29,a+28,d-22,a+28,d,a+2,d});A({a+9,d-6,a+9,d-15,a+15,d-19,a+21,d-15,a+21,d-6,a+9,d-6});a6(a+10,d-14,10,7,2)
A({a+13,d-32,a+13,n});A({a+17,d-32,a+17,n})if l>56 then local r=a+l-20;A({r,d,r-2,d-8,r,d-17,r+14,d-17,r+16,d-8,r+14,d,r,d});A({r-1,d-5,r+15,d-5});A({r-1,d-12,r+15,d-12})end
av(a+35,d)end,function(a,l,n,d)local q=B(l-6,54)W(a+3,d-15,q,3);A({a+6,d-12,a+6,d});A({a+q,d-12,a+q,d})
for e=0,2 do aw(a+22+e*5,d-20,4)end
A({a+q-6,d-15,a+q-6,d-28,a+q-14,d-32,a+q-18,d-26,a+q-11,d-26,a+q-14,d-32});av(a+12,d-1,true)end,}D[2]=function(a,l,n,d,q)local r=a+B(l-12,46)W(a+2,n+5,l-6,2);aw(a+14,n+6,6);aw(a+14,d-20,6)A({a+8,n+6,a+8,d-20});A({a+20,n+6,a+20,d-20})
W(a+5,d-13,40,4);W(a+7,d-9,5,9);W(a+37,d-9,5,9)V(a+8,d-26,13,13)if q==2 then for e=0,4 do A({a+24+e*4,d-13,a+24+e*4,d-25})end;A({a+22,d-25,a+42,d-25})elseif q==3 then aw(a+32,d-15,8);for e=0,5 do local m=e*1.05;A({a+32+8*math.cos(m),d-15+8*math.sin(m),a+32+10*math.cos(m+0.3),d-15+10*math.sin(m+0.3)})end
elseif q==4 then A({a+24,d-13,a+24,d-25,a+28,d-30,a+38,d-30,a+42,d-25,a+42,d-13});aw(a+33,d-21,3);A({a+33,d-30,a+33,d-36,a+37,d-36})else W(a+21,d-21,12,2);V(a+33,d-24,8,11)end
if l>58 then av(a+l-9,d)end
end
D[3]=function(a,l,n,d,q)
local g=a+10
W(g-3,d-38,6,34);W(g-7,d-4,26,4);V(g+3,d-37,15,10);W(g+9,d-27,3,7);W(g+2,d-15,18,3);aw(g+22,d-32,4)if q==2 then ax(g+4,d-36,13,8,2)elseif q==4 then aw(g+11,d-18,5)else W(g+7,d-19,8,4)end
if l>50 then av(g+32,d-1,true)end
if l>70 then V(a+l-14,d-22,12,22);A({a+l-14,d-15,a+l-2,d-15});A({a+l-14,d-8,a+l-2,d-8})end
end
D[4]=function(a,l,n,d,q,bH)W(a+2,d-14,l-5,2);W(a+2,d-7,l-5,2)for e=0,F((l-8)/9)-1 do aw(a+7+e*9,d-9,2)end
A({a+6,d-5,a+6,d});A({a+l-8,d-5,a+l-8,d})
for e=0,F((l-26)/17)do ao[bH](a+4+e*17,d-15)end
local r=a+l-12
V(r-4,n+6,12,8);A({r+2,n+14,r+2,n+22,r-5,d-26,r-8,d-22,r-5,d-26,r-1,d-23})end
local P={}P[1]=function(a,l,n,d,bH)local q=B(l-6,46)av(a+q-8,d-10);V(a+7,d-23,9,3);A({a+12,d-20,a+12,d-17})
W(a+3,d-17,q,2);ax(a+4,d-14,q-2,14,5);V(a+4,d-15,q-2,15)end
P[2]=function(a,l,n,d,bH)local q=B(l-5,62)av(a+q-5,d-10);V(a+q-22,d-25,10,8);A({a+q-22,d-25,a+q-19,d-29,a+q-12,d-29,a+q-12,d-25})V(a+3,d-17,q,17);A({a+3,d-4,a+3+q,d-4})
for e=0,F((q-6)/15)-1 do ao[bH](a+7+e*15,d-5)end
end
P[3]=function(a,l,n,d,bH)local q=l-22
for C=0,1 do for e=0,F(q/14)-1 do ao[bH](a+5+e*14,d-4-C*15)end;A({a+3,d-3-C*15,a+3+q,d-3-C*15})end
A({a+2,d,a+2,d-32,a+4+q,d-32,a+4+q,d})av(a+l-7,d);A({a+l-17,d-11,a+l-15,d-4,a+l-11,d-4,a+l-10,d-11,a+l-17,d-11})
end
local N={}function N.store(a,l,n,d,w)for C=0,2 do for e=0,F((l-6)/13)-1 do if(e*2+C+w)%5~=0 and not(C==2 and e%2==1)then V(a+3+e*13,d-12-C*13,12,12);A({a+3+e*13,d-7-C*13,a+15+e*13,d-7-C*13})end end end
end
N.office=be.DRAW.office
function N.canteen(a,l,n,d,w)
for e=0,l>60 and 1 or 0 do local r=a+6+e*34;av(r,d-1,true);W(r+9,d-13,14,2);A({r+16,d-11,r+16,d});ao.cup(r+11,d-14)end
A({a+l-12,d-20,a+l-3,d-20});cB(a+F(l/2)-8,n+6,16,14)end
function N.fix(a,l,n,d,w)be.DRAW.work(a,l,n,d,w);if l>58 then av(a+l-7,d)end
end
function N.power(a,l,n,d,w)local g=a+18
aw(g,d-18,15);aw(g,d-18,12);aN(g,d-18,2)for e=0,2 do local m=e*1.05;A({g-12*math.cos(m),d-18-12*math.sin(m),g+12*math.cos(m),d-18+12*math.sin(m)})end
A({g,d-18,a+l-22,d-16});V(a+l-24,d-23,20,14);W(a+l-26,d-9,24,9);A({a+l-8,d-23,a+l-8,n});A({a+l-12,d-23,a+l-12,n})
end
function N.lab(a,l,n,d,w)for e=0,l>62 and 1 or 0 do local r=a+4+e*36;A({r+12,d,r+17,d-14,r+22,d});A({r+8,d-12,r+24,d-32,r+28,d-28,r+12,d-8,r+8,d-12});A({r+14,d-16,r+22,d-26,r+23,d-21});av(r+3,d)end
end
function N.dock(a,l,n,d,w)V(a+l-34,d-40,32,40);ax(a+l-33,d-39,30,13,4)
ao.crate(a+l-29,d-1);ao.crate(a+l-17,d-1);ao.crate(a+l-23,d-11);av(a+l-44,d)if l>62 then ao.crate(a+4,d-1);ao.crate(a+4,d-11)end
end
function N.show(a,l,n,d,w)V(a+3,n+8,l-8,d-n-16);A({a+8,n+30,a+22,n+12});A({a+13,n+32,a+27,n+14})
ao.coat(a+14,d-12);aN(a+19,d-25,2);A({a+19,d-12,a+19,d-9});ao.chair(a+l-26,d-9);A({a+3,d-9,a+l-5,d-9})A({a+l-12,n+8,a+l-12,n+14,a+l-16,n+18,a+l-8,n+18,a+l-12,n+14})end
N.empty=be.DRAW.empty
local a1,b4=404,88
local aO
local function ca(o)
local z=i.rooms(o)local aK=0
for J,bD in ipairs(z)do aK=x(aK,#bD)end
local aH=B(90,F(336/aK))local aI=B(76,F((a1-b4-54)/#z))return z,aK,aH,aI,240-F(aK*aH/2)end
local function ch(...)return(h.F[4080]or h.cold(4080,function()return F,V,aV,x,B,A,aw,O,W end))(...)end
local function b5(...)return(h.F[4081]or h.cold(4081,function()return a1,am,aj,H,e7,b3,D,N,P,aN,F,V,ca,aV,A,ax,gi,W,bm,ch end))(...)end
local function ah(o)local n={o.id,o.cond<5 and 1 or 0,o.conserved and 1 or 0,b.year,o.b and o.b.fl or 0}for J,bD in ipairs(i.rooms(o))do n[#n+1]=table.concat(bD,',')end
return table.concat(n,';')end
function i.open(o)i.h=nil;for p,v in ipairs(am.firms)do if v==o then am.selIdx=p end end;b.err=nil;b.screen='plant'end
local function eH()local o=am.firms[am.selIdx];return i.has(o)and o or nil end
local function dF()local o=eH()
if not o then b.screen='business';return end
local z,aK,aH,aI,a_=ca(o)if i.h~=o.id then i.h,i.f,i.c,i.add=o.id,1,1,nil end
i.f=Y(i.f,1,#z);i.c=Y(i.c,1,#z[i.f])local dG=am.retail(o)b.header(o.name,y.title(y.Cities()[o.cid])..j(false,' · rooms ')..i.total(o)..j(false,' of ')..i.limit(o)..j(false,' · equipment ')..o.cond..'/10')
local e=ah(o)if not aO or aO.k~=e then aO={k=e,out=b5(o)}end
local dA=b.oy
b.oy=0
H.show(aO.out)if dG then b.bold(a_+F(#z[#z]*aH/2)-73,a1-#z*aI-29,o.fmt==9 and j(false,'STORE')or j(false,'SHOP'),146,15,true)end
for m,bD in ipairs(z)do for g in ipairs(bD)do
local a,c=a_+(g-1)*aH,a1-m*aI
if not i.add and m==i.f and g==i.c then for r=3,5 do b.box(a+r,c+r,aH-2*r,aI-2*r)end end
b.hit(a,c,aH,aI,function()i.f,i.c,i.add=m,g,nil end,'section '..m..':'..g)end end
if o.cond>0 then for m=1,#z+1 do if i.canAdd(o,m)then
local p=z[m]and#z[m]or 0
local a,c=a_+p*aH+(m==1 and 8 or F(aH/2)-18),a1-m*aI+F(aI/2)-18
if m==#z+1 then a,c=a_-46>4 and a_-46 or 6,x(88,a1-#z*aI-38)elseif m==1 then a=B(438,a)end
bu(a,c,function()i.add=m end)end end end
b.oy=dA
local c=412
local w=i.stats(o)local aC,d=bm(z[i.f][i.c])
if i.add and i.canAdd(o,i.add)then
local ap=i.job(o,i.add)b.bold(16,c,i.add==#z+1 and j(false,'A new floor')or i.add==1 and j(false,'An extension at the side')or j(false,'An extension on floor ')..i.add,448,21)b.wrap(j(false,'Contractors or your own workers build it. You decide what goes in when it is done.'),c+28,444,21,2)
b.btn(8,c+80,464,54,j(false,'Choose builders · about ')..b.dollars(a2.usual(o.cid,ap)),function()a2.tender(ap)end)else
b.bold(16,c,i.name(o,aC)..(#z>1 and j(false,' · floor ')..i.f or''),448,21)local dN
if i.works(aC)then
local r,G=i.gears(o)[d],am.FORMATS[o.fmt]dN=i.gearName(o,d)..j(false,'. Places: ')..x(1,aZ(G[5]*r[1]))..j(false,', output up to ')..O(G[5]*G[6]*r[2])..j(false,' a week.')..(aj[aC]and(y.Cities()[o.cid].class or 1)<aj[aC][7]and j(false,' The town is small, few buy.')or'')
else dN=bM[aC]and b.upper(Q(bM[aC][4]))..'.'or j(false,'Bare walls and an echo. Decide what it will be.')end
b.wrap(dN,c+28,444,21,2)local eR=i.works(aC)b.btn(8,c+80,eR and 228 or 464,54,aC=='empty'and j(false,'What will it be?')or j(false,'Purpose'),function()i.mode='room';b.screen='plant_pick'end)
if eR then b.btn(244,c+80,228,54,j(false,'Equipment'),function()i.mode='gear';b.screen='plant_pick'end)end
end
if o.b then
local eN=o.b.st or o.b.cw and o.b.cw.n<1
b.text(16,c+146,eN and j(false,'The building has stopped.')or j(false,'Being built. Weeks left: ')..o.b.w..(o.b.ct and o.b.ct.r>0 and j(false,', still to pay ')..b.dollars(o.b.ct.r)or'')..'.',448,18)
if eN then b.btn(268,c+138,204,42,j(false,'Find people'),function()a2.tender(i.job(o,o.b.fl))end)end
else b.text(16,c+146,j(false,'Places for workers ')..w.slots..j(false,', price bonus $')..w.val..'.',448,18)end
local f6=(o.hasManager and({2,3,12})[o.mgrTier]or 1)+w.order
b.wrap(w.teams>f6 and j(false,'Too much for one: a third of the income is lost. Get a manager or an office.')or dG and j(false,'Different departments sell more than equal ones.')or j(false,'Different goods raise the price; the town buys less of the same.'),c+172,444,20,2)
b.btn(8,c+218,228,52,j(false,'To a trade fair'),function()if b.Trip then b.Trip.owner(o)end end)if dG then b.btn(244,c+218,228,52,j(false,'Cash and staff'),function()b.open('business',1)end)else b.btn(244,c+218,228,52,j(false,'Land around'),function()af.showFirm(o)end)end
b.bottom(function()b.open('business',1)end)end
local function cd(...)return(h.F[4082]or h.cold(4082,function()return bM,am,cE,e4,j,i,fd,Q,b,y,F,bJ,O,eH,bm end))(...)end
function i.forget()aO=nil end
h.reg('plant',{reset=function()aO=nil;i.h=nil end,
week_end=bE,extra=function()local aa={}for J,o in ipairs(am.firms)do if o.r then aa[o.id]={r=o.r,b=o.b,x=o.ext,d=o.deal}end end
return{f=aa}end,setExtra=function(a)for J,o in ipairs(am.firms)do local m=a.f and a.f[o.id];if m then o.r,o.b,o.ext,o.deal=m.r,m.b,m.x,m.d;i.sync(o)end end
end,screens={plant=dF,plant_pick=cd},})
end
do
local b=h.V
local H=b.Iso
local F,B,x,O,da=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.abs
local j=b.L
local A,aV=H.path,H.mark
local at={}b.Pen=at
local ce,cJ,cz=math.sin,math.cos,math.pi
local cN,cy={},{}
function at.show(ah,a_,dQ,bL,by,bS,ci)local aa=cN[ah]if not aa then
ci=ci or{0.5,0.5,0,0}H.begin(a_,dQ,bL,by,ci[1],ci[2],ci[3],ci[4]);H.at(0,0)local dw=H.lod;H.lod=0
bS()H.lod=dw
aa=H.tidy(14);H.out={}cN[ah]=aa;cy[#cy+1]=ah
if#cy>4 then cN[table.remove(cy,1)]=nil end
end
if b.dry then return end
H.show(aa)end
function at.forget()cN,cy={},{}end
local function eb(a,c,l,t)A({a,c,a+l,c,a+l,c+t,a,c+t,a,c});aV({a,c,a+l,c,a+l,c+t,a,c+t})end
local function dJ(f,gr)
for J=1,gr or 2 do
local r,p={},#f
for e=1,p,2 do
local m,q=f[e],f[e+1];local g,G=f[e+2]or f[1],f[e+3]or f[2]local az=#r;r[az+1],r[az+2],r[az+3],r[az+4]=m*0.75+g*0.25,q*0.75+G*0.25,m*0.25+g*0.75,q*0.25+G*0.75
end
f=r
end
return f
end
local function ax(...)return(h.F[4083]or h.cold(4083,function()return F,x,B,A end))(...)end
local function bg(f,aC,eL)if eL then f=dJ(f,eL)end
if aC==1 then ax(f,1)elseif aC==3 then ax(f,3,0.45)elseif aC==4 then ax(f,3)end
local r={};for e=1,#f do r[e]=f[e]end;r[#r+1]=f[1];r[#r+1]=f[2]A(r);aV(f)end
local function ey(a,c,m,q,p)local f={};p=p or 14;for e=0,p-1 do local v=e/p*2*cz;f[#f+1]=a+m*cJ(v);f[#f+1]=c+(q or m)*ce(v)end;return f end
local function aN(a,c,z,aC,q)bg(ey(a,c,z,q,z>60 and 44 or z>12 and 20 or 12),aC or 1)end
local function eq(bL,by,bK,bx,bz,bv,aC)local G=x(1,((bx-bL)^2+(bz-by)^2)^0.5);local m,q=(bx-bL)/G,(bz-by)/G
bg({bL-m*bK*0.6-q*bK,by-q*bK*0.6+m*bK,bx+m*bv*0.6-q*bv,bz+q*bv*0.6+m*bv,bx+m*bv-0,bz+q*bv,bx+m*bv*0.6+q*bv,bz+q*bv*0.6-m*bv,bL-m*bK*0.6+q*bK,by-q*bK*0.6-m*bK},aC)
end
local function gl(a,c,l,t,bh)for m=bh,l+t-1,bh do A({a+B(m,l),c+x(0,m-l),a+x(0,m-t),c+B(m,t)})end
end
local function f5(a,c,l,t,bh)H.hatch(a,c,a,c+t,a+l,c+t,a+l,c,bh or 3)end
at.box,at.shape,at.ball,at.limb,at.slope,at.lines,at.oval,at.soft,at.path,at.mark=eb,bg,aN,eq,gl,f5,ey,dJ,A,aV
function at.solid(a,c,l,t)bg({a,c,a+l,c,a+l,c+t,a,c+t},1)end
function at.tree(a,c,w,fS)H.tree(a+c,c-a,w,fS)end
function at.man(...)return(h.F[4084]or h.cold(4084,function()return aN,eq,x,B,A,bg end))(...)end
function at.house(...)return(h.F[4085]or h.cold(4085,function()return H,eb,aV,A,bg end))(...)end
function at.water(a,c,m,q)for e=-1,1 do A({a-m*0.5+e*5,c+e*q*0.42,a+m*0.4+e*4,c+e*q*0.42})end;bg(dJ({a-m,c+2,a-m*0.5,c-q,a+m*0.4,c-q*0.8,a+m,c-2,a+m*0.6,c+q,a-m*0.5,c+q*0.8}),2)end
function at.wheat(a,c)local f={};for e=-1,1 do local m=a+e*8;for r,s in ipairs({m,c,m,c-15,m-3,c-19,m,c-12,m+3,c-18,m,c-9,m-4,c-14,m,c-7,m,c})do f[#f+1]=s end end;A(f)end
function at.hill(a,c,l,t)local f={};for e=0,8 do local n=e/8;f[#f+1]=a-l+2*l*n;f[#f+1]=c-t*ce(cz*n)end;for e=5,7 do local n=e/8;local m,q=a-l+2*l*n,c-t*ce(cz*n);A({m,q+2,m+4,q+t*0.55});A({m-5,q+1,m,q+t*0.6})end;A(f);aV(f)end
function at.lamp(a,d,t)bg({a-7,d-t,a+7,d-t,a+5,d-t+14,a-5,d-t+14},2);bg({a-9,d-t,a,d-t-7,a+9,d-t},1)for e=0,6 do local m=cz*(0.1+e*0.8/6);A({a+cJ(m)*14,d-t+8+ce(m)*12,a+cJ(m)*30,d-t+8+ce(m)*26})end
at.solid(a-1.5,d-t+14,3,t-14);at.solid(a-5,d-5,10,5)
end
local fp={{false,'It failed'},{false,'Done, without shine'},{false,'Well done'},{false,'Brilliant!'}}function at.seal(...)return(h.F[4086]or h.cold(4086,function()return j,at,b,fp,aN,cJ,aV,A,cz,bg,ce end))(...)end
local aM={over=nil,seen={}}b.Rules=aM
local cF={}aM.PAGE=cF
function aM.add(ah,cT,...)cF[ah]={cT,...}end
function aM.page(ah,c)local d0={{false,'The aim'},{false,'How to play'},{false,'How it ends'}}
local z=cF[ah]for e=2,#z do
b.bold(16,c,j(d0[e-1][1],d0[e-1][2]),448,22);b.ink(16,c+30,60,2)c=b.wrap(j(z[e][1],z[e][2]),c+36,444,24)+12
end
return c
end
function aM.gate(ah)local z=cF[ah]if aM.seen[ah]and aM.over~=ah then return false end
b.header(j(z[1][1],z[1][2]),j(false,'the rules'))aM.page(ah,84)b.btn(8,600,464,70,j(false,'I see'),function()aM.seen[ah]=1;aM.over=nil;b.dirty=true end)return true
end
function aM.mark(ah,a,c,bS)a,c=a or 440,c or 67
b.cut(a,c,30,28);b.box(a,c,30,28);b.bold(a,c+3,'?',30,20,true)
b.hit(a,c,30,28,bS or function()aM.over=ah end,'?')end
h.reg('art',{reset=function()aM.over,aM.seen=nil,{}end,extra=function()return aM.seen end,setExtra=function(a)aM.over,aM.seen=nil,a or{}end,})
end
do
local b=h.V
local S,ay,as,fr=b.Scene,b.Jobs,b.Transit,b.Week
if not(S and ay and as)then return end
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local j=b.L
local y,an,b2,X=b.World,b.Civic,b.Know,b.Hero
local L=S.dice
local function Q(s)return j(s[1],s[2])end
local function K()return b.elapsed or 0 end
local T={cur=nil,next=21,no=0,road=0,work=14,count=0}b.Trip=T
function T.away()local g=T.cur;return g~=nil and y.S(b.hero)==g.c end
function T.hotel(k)local g=T.cur;if b.Runs and b.Runs.cur and b.Runs.cur.at and k==b.Runs.cur.to then return true end;return g~=nil and k~=nil and k==g.c and K()<=g.e+1 end
local function aP()local g=T.cur;return g and x(0,g.e-K())or 0 end
local ag={work={{false,'to another plant'},{false,'They are starting a new shop and need someone who has seen one run.'},5},
study={{false,'on a course'},{false,'They teach new methods, feed you in a canteen and give a mark at the end.'},8},fair={{false,'to a trade fair'},{false,'Pavilions, a band and people with cards. Show the goods and look at what others have.'},4},
audit={{false,'on an inspection'},{false,'The papers there do not add up. Sort it out quietly.'},5},aid={{false,'to help out'},{false,'They are short of hands: many sick and few doctors.'},6},
}T.KIND=ag
local fl={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local c3={{{false,'Take their machine apart'},4,22,3,4,{craft=2},{false,'One part was left over. The machine runs faster.'},{stress=6},{false,'Seven parts were left over. The whole shop put it back by evening.'},'work'},
{{false,'Tea with the local foremen'},2,6,2,5,'pal',{false,'By the third glass they told you what the drawings leave out.'},{mood=4},{false,'They talked about fishing. Useful too.'},'work'},
{{false,'Stay for the night shift'},6,34,3,0,{stress=8},{false,'A plant is more honest at night. You found where the steam escapes.'},nil,nil,'work'},{{false,'Argue with the chief engineer'},2,10,4,4,{fame=2,mood=6},{false,'He took off his glasses, wiped them and said: "Do it."'},{stress=10,p=-1},{false,'He was right. All three shifts heard about it.'},'work'},
{{false,'Write everything down'},5,14,2,0,{craft=2},{false,'The notebook ran out, so you went on writing on your cuff.'},nil,nil,'study'},{{false,'An evening in the reading room'},4,12,2,4,{craft=2},{false,'The right book was in the wrong place. A better one stood next to it.'},{energy=-4},{false,'You fell asleep on the contents page. The librarian covered you with a newspaper.'},'study'},
{{false,'Ask the professor a question'},1,6,3,4,{fame=1,mood=6},{false,'The professor paused and said: "Now that is the subject."'},{stress=6},{false,'The answer was on page four. Everybody else was on page ninety.'},'study'},
{{false,'Help the one at the next desk'},3,8,2,5,'pal',{false,'You explained it and finally understood it yourself.'},{mood=4},{false,'Now you both do not understand.'},'study'},
{{false,'Walk round every pavilion'},4,18,2,0,{mood=8},{false,'You saw a machine that peels potatoes, and potatoes running away from it.'},nil,nil,'fair'},
{{false,'Stand at your own stall'},5,20,3,5,{fame=2},{false,'By noon there is a crowd. Somebody even bought the sample and the chair.'},{stress=5},{false,'Two people came up. They asked where the beer was.'},'fair'},
{{false,'Hand out cards'},2,8,2,5,'pal',{false,'One card came back with an address on the other side.'},{mood=-2},{false,'Children played a game with your cards. It was a high-scoring one.'},'fair'},
{{false,'Peek at the neighbours\' novelty'},2,8,4,6,{craft=3},{false,'The wind lifted the cover for exactly a minute. It was enough.'},{p=-2,stress=8},{false,'You were asked to leave. Very politely, by two men.'},'fair'},
{{false,'Go through every invoice'},5,16,2,4,{craft=2},{false,'The same sack was bought six times.'},{stress=6},{false,'Dust, sneezing, nothing. At least the shelf is tidy now.'},'audit'},
{{false,'Count the sacks in the store'},4,22,2,0,{mood=2},{false,'Two hundred on paper, a hundred and forty in the store and one surprised cat.'},nil,nil,'audit'},
{{false,'Get the storekeeper talking'},2,6,3,5,'pal',{false,'He had waited four years for that question.'},{stress=4},{false,'He is deaf. Or very clever.'},'audit'},{{false,'Take the envelope and see nothing'},1,2,-4,0,'bribe',{false,'The envelope is light, the heart is heavy.'},nil,nil,'audit'},
{{false,'See the whole queue'},6,28,3,0,{fame=3,craft=2},{false,'The last one in was the watchman. Just to talk.'},nil,nil,'aid'},{{false,'Visit the far farms'},5,22,3,2,{trust=3,mood=6},{false,'They paid in eggs, honey and their word.'},{health=-4},{false,'The road was washed out. The patients helped you back.'},'aid'},
{{false,'Teach the local nurses'},3,12,2,5,'pal',{false,'A day later they were correcting you.'},{mood=2},{false,'They knew it all. What they lacked was bandages.'},'aid'},
{{false,'Wander about the strange town'},2,6,0,0,{stress=-12,mood=8},{false,'You got lost exactly as much as you wanted to.'},nil,nil},{{false,'Postcards and presents for home · $4'},1,2,0,0,'gift',{false,'The shopkeeper chose for you. His taste is better.'},nil,nil},
}T.ACT=c3
local fa={{false,'engineer'},{false,'foreman'},{false,'bookkeeper'},{false,'buyer'},{false,'laboratory assistant'}}local function dl(m,q)local bL,by=y.xy(y.Cities()[m].cells[1]);local bx,bz=y.xy(y.Cities()[q].cells[1])
return x(1,math.abs(bL-bx)+math.abs(by-bz))end
local function du(m,q)local a3
for J,c0 in ipairs(as.listTickets(m,q))do if c0.hours>0 and c0.seats>=0 and(not a3 or c0.hours<a3)then a3=c0.hours end end
return Y(a3 or O(dl(m,q)*0.6),2,30)
end
T.hours=du
function T.place(...)return(h.F[4087]or h.cold(4087,function()return y,L,dl,B end))(...)end
local function f8()local C,f=ay.current,b.person
if not C or T.cur or K()<T.next or(C.weeksWorked or 0)<3 or(f.illness or 0)>0 or y.S(b.hero)~=C.cid then return false end
if(b.Politics and b.Politics.mayorCid>0)or(C.tier or 1)<2 and L(4)>1 then return false end
local bI=fl[ay.role(C.roleId)[2]]if not bI then return false end
local e=bI[L(#bI)]local k=T.place(C.cid,e)if not k then return false end
T.next=K()+75+L(60)return S.push('trip_offer',{c=k,k=e,m=x(2,O(C.weeklyPay*0.06)),n=ag[e][3]+L(3)})
end
local function dq(...)return(h.F[4088]or h.cold(4088,function()return ay,ag,j,Q,as,T,b,y,F,du,K end))(...)end
T.go=dq
function T.shift()local g,C,f=T.cur,ay.current,b.person
if not g or K()>g.e then return 0 end
if C and not g.f then C.lastShiftDay=K();C.shiftsDone=(C.shiftsDone or 0)+1 end
if g.d~=K()then g.p=g.p+1;f.energy=x(0,f.energy-14)end
f.cash=f.cash+(g.m or 0)return 1
end
function T.act(...)return(h.F[4089]or h.cold(4089,function()return c3,h,an,ay,b2,j,fa,S,Q,T,b,fr,L,x,K end))(...)end
function T.grade()local g=T.cur;local r=g.p/g.n;return r<0.6 and 1 or r<1 and 2 or r<1.5 and 3 or 4 end
local function fR(...)return(h.F[5001]or h.cold(5001,function()return X,ay,b2,j,S,T,b,Y,B,K,O end))(...)end
function T.back()local g=T.cur
if not g then return false end
return h.tx(function()local k=y.S(b.hero)T.quiet=true
local bW=k==g.h or as.ride(du(k or g.c,g.h),'ride',y.Cities()[g.h].cells[1])T.quiet=nil
if not bW then return true end
fR();b.Items.syncHousing()b.screen=S.q[1]and'scene'or'place'return true
end)end
function T.owner(...)return(h.F[5002]or h.cold(5002,function()return h,ay,ag,j,T,b,y,dl,dq,x,O end))(...)end
S.later('trip_offer:must trip_end:must:quiet road_chess road_cards road_child road_stop road_case road_song road_buffet road_talk job_boss job_new job_idea job_feast',105,function()return ay,ag,j,S,Q,T,b,L,dq,x,B,K,O end)local cH={'chess','cards','child','stop','case','song','buffet','talk'}function T.met(t)if T.quiet or b.Runs and b.Runs.quiet or t<3 or K()<T.road or L(100)>55 or not b.person.alive then return end
local e=cH[L(#cH)]if e==T.last then e=cH[L(#cH)]end
if S.push('road_'..e,{c=y.S(b.hero)})then T.last=e;T.road=K()+6;b.screen='scene'end
end
local d7={'job_boss','job_new','job_idea','job_feast'}local function bE()if f8()then return end
local C=ay.current
if C and not T.cur and K()>=T.work and(C.weeksWorked or 0)>=2 and L(3)==1 then
local e=d7[L(#d7)]if e~=T.lastw and S.push(e,{f=L(2)==1})then T.lastw=e;T.work=K()+40+L(30)end
end
end
local function bk(J,ac)local g=T.cur
if not g then return end
local ba=y.S(b.hero)if K()==g.e and ba==g.c and ac and not ac.stopReason then ac.stopReason=j(false,'The business trip is over. Time to go home.')end
if K()>g.e+4 then
T.cur=nil
b.log(j(false,'Business trip'),j(false,'You did not come back in time.'))if ba~=g.h then b.Items.onHexEnter(b.hero)end
end
end
local function dF(...)return(h.F[5003]or h.cold(5003,function()return c3,ag,j,Q,T,b,y,F,aP,K end))(...)end
h.reg('trips',{reset=function()T.cur,T.msg,T.next,T.no,T.road,T.work,T.count=nil,nil,21,0,0,14,0 end,week_end=bE,day_step=bk,extra=function()return{c=T.cur,n=T.next,o=T.no,r=T.road,w=T.work,k=T.count}end,
setExtra=function(a)T.msg=nil;T.cur,T.next,T.no,T.road,T.work,T.count=a.c,a.n or K()+21,a.o or 0,a.r or 0,a.w or K()+14,a.k or 0;if T.cur then b.Items.syncHousing()end end,deal_cards=function(aG)local g=T.cur
if g then aG[#aG+1]={j(false,'Business trip, ')..y.title(y.Cities()[g.c])..': '..g.p..'/'..g.n..j(false,', days ')..aP(),b.go('mission')}end
end,screens={mission=dF},})
end
do
local b=h.V
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local j,ak=b.L,b.roll
local y,an,b2,X,aL,S,c7=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene,b.Story
local L=S.dice
local function Q(s)return j(s[1],s[2])end
local I={own={},before={},life={},seen={},ruin=nil}b.Past=I
local aO,ee
local function K()return b.elapsed or 0 end
local function bl(p)local g=y.Countries()[p];return g and y.title(g)or'?'end
local function ds(f,az,o)return f.sex==2 and o or az end
local c9={{false,'over a disputed border'},{false,'over the mines'},{false,'over a strait and its duties'},{false,'after a shot at a parade'},{false,'over the grain lands'}}
local a7={{false,'Grey fever'},{false,'Port influenza'},{false,'Red rash'},{false,'Winter plague'}}function I.world()local ah=b.seed..':'..b.base..':'..b.nations..':'..(b.totalHex or 0)if aO and ee==ah then return aO end
local aa,bF={},y.Countries()local p=#bF
for e=1,4 do
local c=b.base-84+(e-1)*20+ak(e,901,13)if ak(e,902,100)<=(e==4 and 85 or 72)and p>0 then
local m,q=ak(e,903,p),nil
for C=0,p-1 do local a=(m+C+ak(e,904,p))%p+1;if a~=m and(not q or bF[m].adj and bF[m].adj[a])then q=a;if bF[m].adj and bF[m].adj[a]then break end end end
local v=B(b.base-1,c+1+ak(e,905,5))if c<b.base-1 then aa[#aa+1]={k='war',y=c,e=v,a=m,b=q,w=q and(ak(e,906,2)==1 and m or q)or m,why=ak(e,907,#c9)}end
end
end
for e=1,3 do
if ak(e,911,100)<=80 then local c=b.base-76+(e-1)*25+ak(e,912,18);if c<b.base then aa[#aa+1]={k='flu',y=c,e=B(b.base-1,c+ak(e,913,2)-1),nm=ak(e,914,#a7)}end end
if ak(e,915,100)<=70 then local c=b.base-70+(e-1)*24+ak(e,916,16);if c<b.base then aa[#aa+1]={k='slump',y=c,e=B(b.base-1,c+1+ak(e,917,3))}end end
end
for g=1,p do
for e=1,2 do if ak(g*10+e,921,100)<=45 then local c=b.base-66+(e-1)*32+ak(g*10+e,922,26);if c<b.base then aa[#aa+1]={k='hunger',y=c,e=c,a=g}end end end
end
table.sort(aa,function(a,c)if a.y==c.y then return a.k<c.k end;return a.y<c.y end)aO,ee=aa,ah
return aa
end
local function gn(v)return v.y==v.e and tostring(v.y)or v.y..'-'..v.e end
function I.eventText(v)if v.k=='war'then
if not v.b then return j(false,'Civil war, ')..bl(v.a)end
return j(false,'War: ')..bl(v.a)..j(false,' against ')..bl(v.b)..', '..Q(c9[v.why or 1])..j(false,'. Winner: ')..bl(v.w)elseif v.k=='flu'then return Q(a7[v.nm])..j(false,', an epidemic in every country')
elseif v.k=='slump'then return j(false,'World crisis, the factories stand idle')end
return j(false,'Crop failure and hunger, ')..bl(v.a)end
local function ba(v,g)return v.k=='war'and(v.a==g or v.b==g)or v.k=='hunger'and v.a==g or v.k=='flu'or v.k=='slump'end
function I.recentWar(g,gD)local a3
for J,a4 in ipairs({I.world(),I.own})do for J,v in ipairs(a4)do if v.k=='war'and ba(v,g)and b.year-v.e<=gD then a3=v end end end
return a3
end
local dV={war={false,'The front crossed the town twice. Hardly a roof is whole, and half of the people never came back.'},
quake={false,'The earthquake lasted forty seconds. The town hall stood, some walls, and those who were out in the fields.'},fire={false,'The fire went from warehouse to warehouse for three days. Two thirds of the houses burned.'},
flood={false,'The dam broke at night. The water left in a week and took the lower streets and bridges with it.'},}local e0={war={false,'war'},quake={false,'earthquake'},fire={false,'the great fire'},flood={false,'a dam burst'}}
function I.makeRuin(k)local n=y.Cities()[k]local dO=I.recentWar(n.country,9)local e=dO and'war'or({'quake','fire','flood'})[ak(k,931,3)]I.ruin={cid=k,k=e,y=dO and dO.e or b.base-1,n=n.pop}local ba=#I.before+1;while ba>1 and I.before[ba-1][1]>I.ruin.y do ba=ba-1 end
table.insert(I.before,ba,{I.ruin.y,y.title(n)..': '..Q(dV[e])})n.basePop=n.basePop or n.pop
n.live=x(60,F(n.pop*0.42));n.children,n.seniors=nil,nil
end
function I.ruinText(k)local z=I.ruin
if not z or z.cid~=k or I.ruinLevel(k)<=0 then return nil end
return Q(e0[z.k])..', '..z.y,Q(dV[z.k])..j(false,' Before that ')..b.num(z.n)..j(false,' people lived here.')end
function I.ruinLevel(k)for J,az in ipairs(c7.mods)do if az.cid==k and az.ruin and az.left>0 then return F(100*az.left/az.total)end end
return 0
end
local function gf(n,G)local au=I.ruinLevel(n.id or 0)if au<=0 or n.ghost then return end
for e,d in pairs(n.services)do
local f0=e==1 and au<85 or e==10 or e==4 and au<70 or e==3 and au<55 or e==16 or au<25
an.setOpen(n,e,f0 and x(1,d.open-F(d.open*au/130))or 0)
end
end
local co={{1,{false,'as a tanner'},1},{2,{false,'in a tailor\'s shop'},1},{3,{false,'as a fitter in a workshop'},1},{4,{false,'as a joiner'},1},{5,{false,'at a potter\'s'},1},{5,{false,'as a glazier'},1},{6,{false,'as a mechanic'},1,1905},{7,{false,'at a jeweller\'s'},1},{7,{false,'at a watchmaker\'s'},1},
{8,{false,'in the fields and the cattle yard'},1},{9,{false,'behind a counter'},1},{9,{false,'as a pedlar'},1},{10,{false,'as a yard keeper and lamplighter'},1},{11,{false,'as a bookkeeper'},2},{12,{false,'as a hospital orderly'},1},{12,{false,'as a paramedic'},3},{13,{false,'as a village teacher'},2},{14,{false,'as a notary\'s clerk'},2},
{15,{false,'at a town paper'},2},{16,{false,'in the town council, papers and stamps'},2},{17,{false,'as a lineman'},1,1910,1},{18,{false,'as a plumber'},1,1900,1},{19,{false,'as a driver'},1,1925,1},{20,{false,'in a canteen kitchen'},1},{20,{false,'in a bakery, from three in the morning'},1},{21,{false,'on a building site'},1},{23,{false,'at a photographer\'s'},1,1895},
{25,{false,'as a pianist at weddings'},1},{26,{false,'on a fishing boat'},1,1800,1},{22,{false,'at a computing centre'},3,1965},}local c4={village={fam=1,only=1,who={false,'farmers'},jobs={{8,{false,'in the fields and the cattle yard'}},{4,{false,'as a carpenter for the neighbours'}}}},
lame={fam=3,unfit=1,child={9,{false,'Fell off a horse. The leg healed in its own way.'}}},face={fam=3,last={2,{false,'A fire in the house. Carried out last, too late for the face.'}}},
lungs={fam=2,unfit=1,jobs={{3,{false,'at the mill, by the furnaces'}},{6,{false,'with the machines in the workshop'}}},last={1,{false,'A cough from the mill smoke. The doctor wrote "change of air" and underlined it twice.'}}},
deaf={unfit=1,jobs={{7,{false,'at a watchmaker\'s'}}},child={6,{false,'A fever took the hearing. The world grew quiet and the fingers grew clever.'}}},debt={fam=1,noDad=1,last={0,{false,'Father died. He left a name, a hat with a hole and a $180 debt.'}}},
prison={stop=3,last={2,{false,'The trial. Two years behind bars counting bricks: there are 4112.'}}},heir={last={0,{false,'A letter from a notary: a distant aunt has left a house. Never heard of the aunt before.'}}},
refugee={last={0,{false,'The border at night, one bundle shared with a neighbour. The neighbour turned back.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{false,'Discharged. They let you keep the coat and took the boots.'}}},
sailor={fam=2,jobs={{26,{false,'as a deckhand on the Seagull'}},{6,{false,'in the engine room of the Seagull'}}},last={0,{false,'The Seagull was laid up. So was the crew.'}}},
outcast={fam=3,edu=3,who={false,'a factory owner'},jobs={{16,{false,'as honorary secretary of a charity'}},{11,{false,'in father\'s office: signatures, visits, dinners'}}},last={0,{false,'A quarrel with father before guests. The will was changed by dessert.'}}},
artist={fam=1,jobs={{5,{false,'Painted signs and stage sets'},0,1},{5,{false,'Painted cups at a penny a piece'},0,1}},last={1,{false,'A creditor took the best picture for a $12 debt.'}}},
exile={fam=2,edu=3,jobs={{13,{false,'as a teacher of literature'}},{15,{false,'at a newspaper, a column on manners'}}},last={0,{false,'One article, one hearing, one suitcase. Deported.'}}},
farmer={fam=1,who={false,'farmers'},jobs={{8,{false,'on the family land with grandfather'}}},last={1,{false,'Grandfather died. He left a field, a cow and a mortgage.'}}},
}local d_={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function I.noDad(bt)return c4[bt]and c4[bt].noDad~=nil end
function I.compose(f,k,bt)local bq,dK,M=bt=='plain',bt=='soldier',c4[bt]or{}
if M.fam then f.familyTier=M.fam end
if M.only then f.edu=M.only elseif M.edu or f.familyTier==3 then f.edu=x(M.edu or 2,f.edu or 1)end
I.before,f.vet,f.noDad={},nil,nil
local aa=I.before
local dt=y.Cities()[f.home]local bF=dt.country
local ad=f.birthY
local gh=ad*13+(f.day or 1)*31+(f.m or 7)*7+f.stats[1]*3+f.stats[4]+(b.hr or 1)%997
local e=0
local function z(p)e=e+1;return ak(gh+e*17,940+e%37,p)end
local function Z(c,gd,fO)aa[#aa+1]={c,j(gd,fO)}end
local l=ds(f,'','а')local function d(az,o)return ds(f,az,o)end
local ei=f.familyTier or 2
local c2=ei==1 and({{false,'a farm hand'},{false,'a docker and a laundress'},{false,'a miner'}})[z(3)]or ei==2 and({{false,'a fitter'},{false,'a schoolteacher'},{false,'a postman'},{false,'an engine driver'}})[z(4)]or({{false,'a doctor'},{false,'a shop owner'},{false,'an engineer'}})[z(3)]
c2=M.who or c2
Z(ad,'Родил'..d('ся','ась')..' в г. '..y.title(dt)..', в семье '..Q(c2)..'.','Born in '..y.title(dt)..', the child of '..tostring(c2[2])..'.')local bX,bU,bo,b6=M.orphan~=nil,false,nil,nil
local cf=0
local function aQ(s)local w=Q(s);if b.ru then w=w:gsub('{a}',l):gsub('{им}',d('им','ей'))end;return w end
if M.child then aa[#aa+1]={ad+M.child[1],aQ(M.child[2])}end
if bX then Z(ad+7,'Родителей не стало. С сестрой развели по разным приютам.','The parents were gone. The sister was sent to another orphanage.')end
local a4={}for J,v in ipairs(I.world())do if ba(v,bF)and v.e>=ad and v.y<b.year then a4[#a4+1]=v end end
local function bc(v)return v.k=='war'and v.b~=nil and v.w~=bF end
local eF=false
local function eE(c)if eF then return end
eF=true
if(f.edu or 1)>=2 then Z(B(c,ad+16),'Окончил'..l..' школу.','Finished school.')else Z(B(c,ad+12),'Школу приш'..'лось бросить: надо было работать.','Had to leave school and work.')end
end
local function gt(v,a9)bU=true
local w,o=x(v.y,ad+18),v.e
bo,b6=w,o
local bB=z(5)if f.sex==2 and bB<=2 then bB=3 end
local ap=({{false,'in the infantry'},{false,'as a scout'},{false,'as a medic'},{false,'with lorries and engines'},{false,'in the signals'}})[bB]
if f.sex==2 and bB==3 then ap={false,'as a nurse'}end
if(f.edu or 1)>=3 and not M.edu and w<=ad+22 and z(100)<=70 then
f.edu=2
Z(w,'Учил'..d('ся','ась')..' в колледже, но война не дала закончить: фронт, '..Q(ap)..'.','Was at college, but the war cut it short: the front, '..tostring(ap[2])..'.')
else Z(w,'Война: '..bl(v.a)..(v.b and' и '..bl(v.b)or'')..'. Уш'..d('ёл','ла')..' на фронт, '..Q(ap)..'.','War: '..bl(v.a)..(v.b and' and '..bl(v.b)or'')..'. Went to the front, '..tostring(ap[2])..'.')end
local cC=x(1,o-w+1)X.gainCraft(f,24,B(46,16+cC*6+(bB==2 and 8 or 0)))
if bB==3 then X.gainCraft(f,12,14)elseif bB==4 then X.gainCraft(f,6,12);X.gainCraft(f,19,12)elseif bB==5 then X.gainCraft(f,17,14)end
f.stats[2]=B(10,f.stats[2]+1)local cr=dK and 60 or z(100)if cr<=28 then
Z(B(o,w+1),'Ранение. Четыре месяца в госпитале, потом снова строй.','Wounded. Four months in hospital, then back to the ranks.');if bq then f.health=84 end
elseif cr<=38 and bq then
Z(B(o,w+1),'Контузия под обстрелом. С тех пор плохо спит'..d('ся','ся')..'.','Shell shock under fire. Sleep has been poor since.');f.traits.shell=true;f.stress=26
elseif cr<=44 and bq then
Z(B(o,w+1),'Осколок в колене. Комиссовали, хромота осталась.','A splinter in the knee. Discharged with a limp.');f.traits.lame=true
end
local eW=not bc(v)local dx=z(100)<=24+(bB==2 and 14 or 0)f.vet={y=o,w=eW and 1 or 0,m=dx and 1 or 0}if eW then Z(o,'Победа. Вернул'..d('ся','ась')..(dx and' с медалью: в городе здороваются первыми.'or' домой: ветеранов здесь уважают.'),'Victory. Came home'..(dx and' with a medal: people greet you first.'or': veterans are respected here.'))
else Z(o,'Война проиграна. Вернул'..d('ся','ась')..' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч'..d('ился','илась')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for J,v in ipairs(a4)do
local a9=v.y-ad
local d9=v.e-ad
if v.k=='war'then
local cV=f.familyTier==3
if d9<16 then
local r=z(100)if cV and(r>40 or not bq)then Z(x(ad+1,v.y),'Война. Рояль заколотили досками и год жили на даче.','War. The piano was boarded up and the family spent a year in the country.')
elseif bq and r<=12 and not bX then
bX=true;Z(x(ad,v.y),'В войну погибли родители. Дальше детский дом.','Both parents were killed in the war. Then came the orphanage.')elseif bq and r<=40 then Z(x(ad,v.y),'Отец ушёл на войну и не вернулся. Мать работала в две смены.','Father went to war and never returned. Mother worked two shifts.');f.noDad=true;f.familyTier=x(1,f.familyTier-1)
elseif r<=70 then Z(x(ad+1,v.y),'Война. Эвакуация, чужой двор, хлеб по карточкам.','War. Evacuation, a strange yard, bread on coupons.');f.stats[2]=B(10,f.stats[2]+1)else Z(x(ad+1,v.y),'Война прошла стороной, но игрушки были из гильз.','The war passed at a distance, but the toys were shell cases.')end
elseif not bU and d9>=18 and a9<=42 and f.age>v.e-ad-1 then
eE(v.y)local r=dK and(v.e>=b.year-3 and 1 or 75)or z(100)if M.unfit then Z(x(v.y,ad+18),'Война. Комиссия посмотрела, вздохнула и на фронт не взяла.','War. The medical board looked, sighed and did not send you to the front.')
elseif r<=(f.sex==2 and 38 or 62)then gt(v,a9)elseif cV and r<=88 then Z(x(v.y,ad+16),'Войну прове'..d('л','ла')..' в отделе снабжения: бумаги, печати и чужие сапоги.','Spent the war in the supply office: papers, stamps and other people\'s boots.');X.gainCraft(f,11,14)
elseif cV then Z(x(v.y,ad+18),'На фронт не попал'..l..': семейный врач нашёл плоскостопие сразу трёх степеней.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif r<=88 and M.jobs then Z(x(v.y,ad+16),'Война. Работы прибавилось, людей убавилось.','War. More work and fewer people to do it.')
elseif r<=88 then Z(x(v.y,ad+16),'Войну проработал'..l..' на заводе: двенадцать часов у станка.','Spent the war in a factory: twelve hours a day at the machine.');X.gainCraft(f,3,16);f.stress=18
else Z(x(v.y,ad+18),'От призыва скрыл'..d('ся','ась')..' у лесорубов. Об этом не рассказывает.','Hid from the draft with lumberjacks. Does not talk about it.');X.gainCraft(f,4,14)end
elseif not bU and a9>17 then Z(v.y,'Война. Дежурства на крышах, письма и очереди.','War. Night watches on the roofs, letters and queues.')elseif not bU and cV then Z(x(v.y,ad+14),'Война. Уроки перенесли в подвал, диктанты писали под сирену.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not bU then Z(x(v.y,ad+14),'Военный завод, норма взрослого и паёк подростка.','A war plant: an adult quota and a teenager\'s ration.');X.gainCraft(f,3,8)end
elseif v.k=='flu'then
local r=z(100)if a9<=15 and bq and r<=26 and not bX then bX=true;Z(x(ad+1,v.y),Q(a7[v.nm])..' унесла родителей. Детский дом, койка у окна.',Q(a7[v.nm])..' took both parents. An orphanage, a bed by the window.')
elseif r<=50 and bq and r>42 then Z(x(ad+1,v.y),Q(a7[v.nm])..': болел'..l..' тяжело, лёгкие остались слабыми.',Q(a7[v.nm])..': a hard illness that left weak lungs.');f.traits.lungs=true
elseif r<=75 and a9>17 then Z(x(ad+1,v.y),Q(a7[v.nm])..'. Повязки, пустые улицы, работа через день.',Q(a7[v.nm])..'. Masks, empty streets, work every other day.')
elseif r<=75 then Z(x(ad+1,v.y),Q(a7[v.nm])..'. Полгода без школы и гостей.',Q(a7[v.nm])..'. Half a year without school or visitors.')elseif a9>=16 then Z(v.y,Q(a7[v.nm])..': помогал'..l..' в больнице, носил'..l..' вёдра и письма.',Q(a7[v.nm])..': helped in the hospital, carrying buckets and letters.');X.gainCraft(f,12,10)end
elseif v.k=='slump'then
if a9<=16 and bq and z(100)<=55 then Z(x(ad+1,v.y),'Кризис: отец потерял место, мебель продали.','The crisis: father lost his job and the furniture was sold.');f.familyTier=x(1,f.familyTier-1)elseif a9>16 and cf>=1 then cf=cf+1;if cf==2 then Z(v.y,'Опять кризис. Сбережения сгорели за месяц, руки остались.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif a9>16 and f.familyTier==3 then cf=1;Z(v.y,'Кризис. Отец продал '..(v.y<1920 and'второй экипаж'or'вторую машину')..' и неделю ни с кем не разговаривал.','The crisis. Father sold the second '..(v.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif a9>16 then cf=1;Z(v.y,'Кризис. Брал'..d('ся','ась')..' за любую работу: разгрузка, газеты, двор.','The crisis. Took any work: unloading, newspapers, yards.');X.gainCraft(f,10,8)end
elseif v.k=='hunger'and z(100)<=70 then
if f.familyTier==3 then Z(x(ad+1,v.y),'Неурожай. К обеду подавали серый хлеб и делали вид, что так модно.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif f.familyTier==2 then Z(x(ad+1,v.y),'Голодный год. Хлеб резали ниткой, чтобы не было крошек.','A hungry year. Bread was cut with a thread to save the crumbs.')else Z(x(ad+1,v.y),'Голодный год. Варили лебеду и берегли соль.','A hungry year. Goosefoot soup, and salt was precious.')end
if a9<=14 and f.familyTier<3 then f.stats[1]=x(2,f.stats[1]-1);f.stats[2]=B(10,f.stats[2]+1)end
end
end
if ad+16<b.year then eE(ad+16)end
if dK and not bU then
bo,b6=b.year-2,b.year-1
Z(b.year-2,'Пограничная война. В газетах о ней три строки, вам хватило на всю жизнь.','A border war. Three lines in the papers, enough for a lifetime.');X.gainCraft(f,24,24)
elseif f.age>=20 and not bU and not M.unfit and not bX and f.sex~=2 and z(100)<=45 then Z(ad+19,'Отслужил срочную: караулы, картошка, стрельбы.','Served his term: guard duty, potatoes, target practice.');X.gainCraft(f,24,10)end
local cb=ad+((f.edu or 1)>=4 and 22 or 19)
if bo and bo<=cb and b6>=ad+17 then cb=B(b.year-1,x(cb,b6+2))end
if(f.edu or 1)>=4 then Z(cb,'Диплом университета.','A university degree.')elseif f.edu==3 then Z(cb,'Окончил'..l..' колледж.','Finished college.')end
if bX then
f.noKin,f.familyTier=true,1
f.edu=B(f.edu or 1,2)f.stats[2]=B(10,f.stats[2]+1)if z(100)<=45 then Z(ad+15,'Уличная компания: научили открывать чужие замки и держать язык за зубами.','A street gang taught how to open locks and keep quiet.');X.gainCraft(f,24,6);X.gainCraft(f,3,6)end
f.cash=12+z(14)if f.housing=='relatives'then f.housing,f.homeCid='none',0 end
elseif bq and f.familyTier==1 and f.cash>24 then f.cash=14+z(10)end
local c=f.edu>=3 and cb+1 or ad+16
local aY,cP={},b.year-(M.stop or 0)for J,r in ipairs(M.jobs or{})do aY[#aY+1]=r end
if not M.jobs then for J,r in ipairs(co)do if not(f.familyTier==3 and d_[r[1]])and(f.edu or 1)>=r[3]and(r[4]or 0)<=b.year-4 and not(r[5]==1 and f.sex==2 and ad<1935)then aY[#aY+1]=r end end end
if f.edu>=3 and not M.jobs then for en=#aY,1,-1 do if aY[en][3]<2 and z(3)~=1 then table.remove(aY,en)end end end
local ct=c
while c<cP-1 and#aY>0 and#aa<15 do
if bo and c>=bo and c<=b6 then c=b6+1;if c>=cP-1 then break end end
local cd=M.jobs and 1 or z(#aY);for J=1,6 do if not M.jobs and(aY[cd][4]or 0)>c then cd=cd%#aY+1 end end
local r=table.remove(aY,cd);if not M.jobs and(r[4]or 0)>c then break end
local p=B(cP-c,(c==ct and 1 or 2)+z(f.edu>=3 and 11 or 8))if M.jobs and#aY==0 then p=cP-c end
local ed=bo and c<bo and c+p>bo
if ed then p=bo-c;if M.jobs and#aY==0 then aY[1]=r end end
local au=Y(O(p*4+z(7)-x(0,b.year-c-p)*0.5),4,62)X.gainCraft(f,r[1],au)
local aP=not M.jobs and not ed and c+p<b.year-1
local bZ=aP and({{false,'The place was closed.'},{false,'The owner went bankrupt.'},{'Надоело, уш'..d('ёл','ла')..'.','Grew tired of it and left.'},{false,'Was laid off.'},d_[r[1]]and{false,'The tools are still kept at home.'}or{false,'Remembers it seldom and without a grudge.'}})[z(5)]or nil
local cC=p==1 and j(false,'a year')or b.years(p)if M.jobs and r[4]then aa[#aa+1]={c,aQ(r[2])..', '..cC..'.'}else Z(c,'Работал'..l..' '..aQ(r[2])..', '..cC..'.'..(bZ and' '..Q(bZ)or''),'Worked '..tostring(r[2][2])..', '..cC..'.'..(bZ and' '..tostring(bZ[2])or''))end
f.lastCraft=not aP and r[1]or f.lastCraft
c=c+p+(z(3)==1 and 1 or 0)end
f.weeksExp=x(f.weeksExp or 0,B(10,x(0,f.age-18)))if M.last then aa[#aa+1]={x(ad+17,b.year-M.last[1]),aQ(M.last[2])}end
if f.startCid~=f.home and bt~='refugee'and bt~='exile'then Z(b.year,'Переезд в г. '..y.title(y.Cities()[k])..'.','Moved to '..y.title(y.Cities()[k])..'.')end
local db={};for R,v in ipairs(aa)do db[v]=R end
table.sort(aa,function(m,q)if m[1]==q[1]then return db[m]<db[q]end;return m[1]<q[1]end)for R=2,#aa do if aa[R][1]==ad and aa[R][2]:find(j(false,'Born'),1,true)then table.insert(aa,1,table.remove(aa,R))end end
I.add(j(false,'Independent life begins: ')..y.title(y.Cities()[k])..'.',true)end
function I.hero(f)local s=f and f.vet;return s and s.w==1 and(s.m==1 and 14 or 8)or 0 end
function I.vetText(f)local s=f and f.vet
if not s then return nil end
return s.w==1 and(s.m==1 and j(false,'War hero, a medal')or j(false,'Veteran of the winning side'))or j(false,'Veteran of a lost war')end
function I.add(c_,df)I.life[#I.life+1]={K(),b.year,c_,df and 1 or nil}
if#I.life>60 then for R=2,#I.life do if not I.life[R][4]then table.remove(I.life,R);return end end;table.remove(I.life,2)end
b.dirty=true
end
function I.standing(...)return(h.F[5004]or h.cold(5004,function()return j,I,c7,b,y end))(...)end
local function gm()local f=b.person
local dn,au=0,0
for J,o in ipairs(b.Biz and b.Biz.firms or{})do if not o.illegal then dn=dn+1;au=x(au,not b.Biz.retail(o)and(o.level or 1)or 0)end end
local bN=b.Family
local er=0
for g,s in pairs(f.crafts or{})do if s>=75 then er=g end end
return{m=b.Politics and b.Politics.mayorCid or 0,f=dn,l=au,h=#aL.allProps(),e=f.edu or 1,j=(b.EduLaw and(b.EduLaw.prisonDays or 0)>0)and 1 or 0,s=bN and bN.p and bN.p.st or 0,k=bN and#bN.kids or 0,n=bN and#bN.kin or 0,r=f.cash>=2000 and 1 or 0,w=er,v=b.Jobs and b.Jobs.current and b.Jobs.current.tier>=3 and 1 or 0,u=b.Under and b.Under.rank or 0}
end
local function gw(f)local w,u=gm(),I.seen
local cl=b.Family
if u.m then
if w.m~=u.m then
if w.m>0 then I.add(j(false,'Elected mayor of ')..y.title(y.Cities()[w.m])..'.',true);S.push('fate_mayor',{c=w.m})else I.add(j(false,'No longer mayor of ')..y.title(y.Cities()[u.m])..'.',true)end
end
if w.f>u.f and not u.f1 then w.f1=1;I.add(j(false,'A business of my own: became')..(b.ru and ds(f,'','а')or'')..j(false,' an entrepreneur.'),true);S.push('fate_firm',{c=y.S(b.hero)})elseif w.f>u.f then I.add(j(false,'One more business, total: ')..w.f..'.')end
if w.f==0 and u.f>0 then I.add(j(false,'The last business is closed.'),true)end
if w.l>=3 and(u.l or 0)<3 and not u.l3 then w.l3=1;I.add(j(false,'The plant grew to three workshops.'),true);S.push('fate_plant',{c=y.S(b.hero)})end
if w.h>u.h then I.add(w.h==1 and j(false,'Bought a home.')or j(false,'More property: ')..w.h..'.',w.h==1)end
if w.e>u.e then I.add(w.e==4 and j(false,'A university degree.')or w.e==3 and j(false,'Finished college.')or j(false,'A school certificate.'),true)end
if w.j>u.j then I.add(j(false,'Sentenced to prison: ')..(b.Prison.kind=='death'and j(false,'death')or b.Code.span(b.EduLaw.prisonDays))..'.',true)elseif w.j<u.j then I.freed=K();I.add(j(false,'Free again.'),true);if not b.Prison or b.Prison.terms<=1 or b.Prison.terms%4==0 then S.push('fate_free',{c=y.S(b.hero)})end end
if w.s>u.s and cl.p then I.add(w.s==3 and j(false,'Wedding: ')..cl.p.n..'.'or w.s==2 and j(false,'Living together: ')..cl.p.n..'.'or j(false,'In love: ')..cl.p.n..'.',w.s==3)elseif w.s<u.s then I.add(j(false,'On your own again.'),true)end
if w.k>u.k then I.add(j(false,'A child was born: ')..cl.kids[w.k].n..'.',true)end
if w.n<u.n then I.add(j(false,'Someone close has died.'),true)end
if w.r>u.r and not u.r1 then w.r1=1;I.add(j(false,'The first $2000 in hand.'),true);S.push('fate_rich',{c=y.S(b.hero)})end
if w.w>0 and u.w==0 then I.add(j(false,'Master of the trade: ')..X.craftName(w.w)..'.',true)end
if w.v>u.v and not u.v1 then w.v1=1;I.add(j(false,'A senior post: ')..(b.Jobs.current.posTitle or'')..'.',true)end
if w.u>u.u then I.add(j(false,'Promoted in the shadows: ')..b.Under.rankTitle()..'.',true)end
end
for J,e in ipairs({'f1','l3','r1','v1'})do w[e]=w[e]or u[e]end
I.seen=w
end
S.later('fate_mayor fate_firm fate_plant fate_free fate_rich draft',106,function()return I,S,b end)function I.serve(...)return(h.F[5005]or h.cold(5005,function()return X,j,I,b,y,Y,L,x end))(...)end
function I.warStart(bb)local g=bb.co
local p=#y.Countries()bb.foe=p>1 and(g+L(p-1)-1)%p+1 or nil
bb.y0=b.year
end
function I.warEnd(bb)local cj=L(100)<=55+(bb.tilt or 0)local v={k='war',y=bb.y0 or b.year,e=b.year,a=bb.co,b=bb.foe,w=(cj or not bb.foe)and bb.co or bb.foe,why=1+(bb.y0 or 0)%#c9}
I.own[#I.own+1]=v
local f=b.person
if f and f.vet and f.vet.live then
f.vet.live=nil;f.vet.w=cj and 1 or 0
I.add(cj and j(false,'The war is won: the town greets you as a hero.')or j(false,'The war is lost. People avoid the subject.'),true)
if cj and y.S(b.hero)then b.Politics.addFame(y.S(b.hero),f.vet.m==1 and 25 or 14)end
end
b.log(j(false,'Peace'),I.eventText(v)..'.')end
local function fG()local f=b.person
b.header(j(false,'Fate'),I.standing())b.tabs({j(false,'My life'),j(false,'Before'),j(false,'The world')})
local ax={}if b.filter==1 then for R=#I.life,1,-1 do local v=I.life[R];ax[#ax+1]={v[2],v[3],v[4]}end
elseif b.filter==2 then for J,v in ipairs(I.before)do ax[#ax+1]={v[1],v[2]}end
else
for J,f1 in ipairs({I.world(),I.own})do for J,v in ipairs(f1)do ax[#ax+1]={gn(v),I.eventText(v)..'.',ba(v,y.C(b.hero))and v.k~='slump'and v.k~='flu'and 1 or nil}end end
table.sort(ax,function(m,q)return tostring(m[1])>tostring(q[1])end)end
if#ax==0 then b.wrap(b.filter==2 and j(false,'No old papers have survived about this hero.')or j(false,'Empty so far.'),216,444,26)end
local dz=K()==0 and c7.pending
local m,q=b.pager(dz and 640 or 716,#ax,dz and 6 or 7)if dz then b.btn(8,700,464,64,j(false,'Go on: the first day'),b.go('story'))end
for e=m,q do
local c,v=208+(e-m)*71,ax[e]local aK=#tostring(v[1])>4
b.bold(16,c+2,tostring(v[1]),aK and 96 or 56,aK and 17 or 20)b.ink(aK and 116 or 78,c+2,v[3]and 6 or 2,60)local a=aK and 130 or 94
b.wrapAt(v[2],a,c,470-a,21,3)end
b.bottom(b.go('hero'))end
local function bf()I.own,I.before,I.life,I.seen,I.ruin,I.freed={},{},{},{},nil,nil end
h.reg('past',{reset=bf,city_mod=gf,day_step=function(f)if f.alive then gw(f)end end,extra=function()return{w=I.own,b=I.before,l=I.life,s=I.seen,r=I.ruin,f=I.freed,v=b.person and b.person.vet}end,setExtra=function(a)bf()
I.own,I.before,I.life,I.seen,I.ruin,I.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if b.person then b.person.vet=a.v end
if I.ruin and#y.Cities()>0 then an.refresh()end
end,screens={life=fG},})
end
do
local b=h.V
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local j=b.L
local y,b2,X,S,aW=b.World,b.Know,b.Hero,b.Scene,b.EduLaw
local L=S.dice
local function Q(s)return j(s[1],s[2])end
local E={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}b.Prison=E
local function K()return b.elapsed or 0 end
function b.jailed()return(aW.prisonDays or 0)>0 end
local eY={{'quiet',{false,'Keep quiet'},{false,'stress -4 a day, the guards are pleased'}},
{'work',{false,'Work in the shop'},{false,'$1 a day, guards +, metalwork'}},{'books',{false,'The library'},{false,'law and science grow, stress -3 a day'}},
{'gym',{false,'The yard and weights'},{false,'strength and fighting, health'}},{'gang',{false,'Stay with the gang'},{false,'respect +, guards -, useful contacts'}},
{'dig',{false,'Prepare an escape'},{false,'the tunnel grows, but if caught: term +10%'}},}S.ext.resp=function(J,s)E.resp=Y(E.resp+s,0,100);return j(false,'Respect ')..(s>0 and'+'or'')..s..'.'end
S.ext.guard=function(J,s)E.guard=Y(E.guard+s,0,100);return j(false,'Guards ')..(s>0 and'+'or'')..s..'.'end
S.ext.days=function(J,s)if not b.jailed()then return end;aW.prisonDays=x(1,aW.prisonDays+s);return(s>0 and j(false,'Term +')or j(false,'Term '))..s..j(false,' days.')end
local function fQ(f,m,cv,dc)local bW=L(100)<=30+f.stats[1]*4+X.craftLevel(f,24)/2
return S.fx(f,bW and cv or dc,m)..(bW and j(false,' You held your ground.')or j(false,' It went badly.'))end
S.later('jail_first:jail jail_bread:jail jail_letter:jail jail_shiv:jail jail_chess:jail jail_card:jail jail_riot:jail jail_teach:jail jail_deal:jail jail_back:jail jail_rat:jail jail_tooth:jail jail_choir:jail jail_wall:jail jail_cook:jail jail_tailor:jail jail_snow:jail jail_judge:jail jail_boots:jail jail_doctor:jail jail_paint:jail jail_bird:jail',107,function()return j,E,S,b,L,fQ,B end)local c8={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function E.has(k)local n=y.Cities()[k]return n and not n.ghost and(y.Countries()[n.country].cap==k or n.class>=3 and b.roll(k,611,3)==1)or false
end
function E.town(k)if not k or E.has(k)then return k end
local a,c=y.xy(y.cityHex(k));local a3,dd
for e,n in ipairs(y.Cities())do if n.country==y.Cities()[k].country and E.has(e)then local m,q=y.xy(y.cityHex(e));local G=(m-a)^2+(q-c)^2;if not dd or G<dd then a3,dd=e,G end end end
return a3 or k
end
function E.enter(...)return(h.F[5006]or h.cold(5006,function()return b2,j,E,S,b,y,L,F,x,B,K end))(...)end
function E.parole(...)return(h.F[5007]or h.cold(5007,function()return h,aW,X,j,E,b,Y,L,F,K end))(...)end
function E.late(p)return x(p,F(B(E.total,9000)/10))end
function E.escape()return h.tx(function()E.e=b.Escape.new();b.screen='escape';return true end)end
function E.escaped(...)return(h.F[5008]or h.cold(5008,function()return h,aW,j,E,b,y,F,x,B end))(...)end
local function bk(f)if not b.jailed()then
if E.from and E.total>0 then local p=8;f.cash=f.cash+p;b.err=j(false,'You are free. This is ')..y.title(y.city(b.hero))..j(false,'; you were given $8 for the way home.');b.log(j(false,'Prison'),b.err);E.from=nil end
return
end
E.served=E.served+1
local m=E.act
local function cg(p)f.stress=Y((f.stress or 0)+p,0,100)end
if m=='quiet'then cg(-4);if E.served%3==0 then E.guard=B(100,E.guard+1)end
elseif m=='work'then f.cash=f.cash+1;cg(-1);E.guard=B(100,E.guard+1);if E.served%4==0 then X.gainCraft(f,3,1)end
elseif m=='books'then cg(-3);if E.served%3==0 then X.gainCraft(f,E.served%2==0 and 14 or 13,1)end
elseif m=='gym'then cg(-2);X.heal(f,1);if E.served%4==0 then X.gainCraft(f,24,1)end;b.Odds.grow(1,3)elseif m=='gang'then
E.resp=B(100,E.resp+1);if E.served%2==0 then E.guard=x(0,E.guard-1)end
if E.served%5==0 then X.gainCraft(f,24,1)end
elseif m=='dig'then
E.dig=B(100,E.dig+4+F(f.stats[1]/4));cg(1)if L(100)<=(E.guard<35 and 5 or 3)then
local bQ=E.late(20);aW.prisonDays=aW.prisonDays+bQ;E.total=E.total+bQ;E.dig,E.guard,E.act=0,x(0,E.guard-25),'quiet'
b.log(j(false,'Prison'),j(false,'The tunnel was found. Term +')..b.Code.span(bQ)..'.')end
end
if E.resp<12 and L(12)==1 then f.health=x(8,f.health-6);cg(6);b.log(j(false,'Prison'),j(false,'At night they took your blanket and parcel.'))end
if K()>=E.next and aW.prisonDays>2 and not S.q[1]then
E.told=E.told or{}local aP={};for R,r in ipairs(c8)do if not E.told[R]then aP[#aP+1]=R end end
if#aP==0 then E.told={};for R=1,#c8 do aP[R]=R end end
local R=aP[L(#aP)];local e=c8[R]
if S.push(e,{})then E.told[R]=1;E.last=e;E.next=K()+7+L(6)+F(B(E.total,9000)/60)end
end
end
local function cq(...)return(h.F[5009]or h.cold(5009,function()return eY,h,aW,j,E,Q,b,y,B end))(...)end
local function bf()E.from,E.e=nil,nil;E.act,E.resp,E.guard,E.dig,E.total,E.served,E.terms,E.asked,E.next,E.last='quiet',15,50,0,0,0,0,-99,0,nil end
h.reg('prison',{reset=bf,day_step=bk,extra=function()return{a=E.act,r=E.resp,g=E.guard,d=E.dig,t=E.total,s=E.served,n=E.terms,k=E.asked,x=E.next,l=E.last,f=E.from,e=E.e}end,setExtra=function(a)bf();E.from,E.e=a.f,a.e;E.act,E.resp,E.guard,E.dig,E.total,E.served,E.terms,E.asked,E.next,E.last=a.a or'quiet',a.r or 15,a.g or 50,a.d or 0,a.t or 0,a.s or 0,a.n or 0,a.k or-99,a.x or 0,a.l end,
screens={prison=cq},})
end
do
local b=h.V
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local j,ak=b.L,b.roll
local y,an,b2,X,S,_=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Politics
local L=S.dice
local function Q(s)return j(s[1],s[2])end
local function K()return b.elapsed or 0 end
local D={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}b.Mayor=D
local cn={{'care',{false,'Hospitals'},0.24,{3,22},3,'care'},{'edu',{false,'Schools'},0.20,{1,2},2,nil},
{'safe',{false,'Police and fire'},0.18,{4,11},2,'safe'},{'clean',{false,'Water and streets'},0.16,{16,17,18},2,'clean'},{'road',{false,'Roads'},0.10,nil,1,'road'},{'social',{false,'Benefits and shelters'},0.12,{23},3,nil},
}D.LINES=cn
function D.level(k,ah)local q=D.budget[k];return q and q[ah]or 100 end
local function dm(n,aB)if not aB[4]or aB[1]=='social'then return true end
for J,e in ipairs(aB[4])do local d=n.services[e];if d and d.count>0 then return true end end
return false
end
function D.cost(k,aB,au)local n=y.Cities()[k]if not dm(n,aB)then return 0 end
local aD,p=0,0
for J,e in ipairs(aB[4]or{})do if n.services[e]then p=p+1;aD=aD+b.Works.loss(k,e)end end
return O(_.base(k)*0.92*aB[3]*(au or D.level(k,aB[1]))/100*(p>0 and 1-0.8*aD/p or 1))
end
function D.spending(k)local p=0;for J,aB in ipairs(cn)do p=p+D.cost(k,aB)end;return p+(D.debt>0 and _.mayorCid==k and D.debtWk or 0)end
function D.change(k,ah,G)if _.mayorCid~=k then return false end
local c1=D.level(k,ah)local au=Y(c1+G,0,150)
if au==c1 then return false end
return h.tx(function()D.budget[k]=D.budget[k]or{}D.budget[k][ah]=au~=100 and au or nil
if G<0 then _.changeApproval(k,-2)end
an.refresh();b.Town.touch()if au==0 then b.log(j(false,'Mayor'),j(false,'Funding stopped: ')..ah..'.')end
return true
end)end
function D.mood(k)local p,n=0,y.Cities()[k]for J,aB in ipairs(cn)do
if dm(n,aB)then p=p+aB[5]*(D.level(k,aB[1])-100)/100
elseif aB[1]=='care'or aB[1]=='edu'then p=p-0.5 end
end
return p+b.Works.mood(k)end
local function dh(n,G)
local q=D.budget[n.id or 0]if not q or n.ghost then return end
for J,aB in ipairs(cn)do
local au=q[aB[1]]if au then
local o=aB[6]if o then G[o]=Y((G[o]or 5)+O((au-100)/25*(o=='care'and 0.9 or 0.7)),0,10)end
if au<50 and aB[4]then for J,e in ipairs(aB[4])do local d=n.services[e];if d then an.setOpen(n,e,au==0 and 0 or math.ceil(d.open/2))end end end
end
end
end
function D.deposit(k)return 50+(y.Cities()[k].class or 1)*35 end
function D.checks(...)return(h.F[5010]or h.cold(5010,function()return j,D,_,b,K end))(...)end
function D.nominate(...)return(h.F[5011]or h.cold(5011,function()return h,an,j,D,_,b,y,K end))(...)end
S.ext.appr=function(J,s)local g=_.mayorCid;if g>0 then _.changeApproval(g,s);return j(false,'Approval ')..(s>0 and'+'or'')..s..'%.'end end
S.ext.treas=function(J,s)local g=_.mayorCid;if g>0 then _.ensureCityGov(g);s=_.big(g,s);_.treasury[g]=_.treasury[g]+s;return j(false,'Treasury ')..(s>0 and'+'or'')..b.dollars(s)..'.'end end
S.ext.kick=function(f,s)local p=_.big(x(1,_.mayorCid),s);f.cash=f.cash+p;D.took=D.took+p;return j(false,'You get ')..b.dollars(p)..'.'end
S.ext.susp=function(J,s)D.susp=Y(D.susp+s,0,100);return s>0 and j(false,'People may find out.')or nil end
S.ext.votes=function(J,s)if D.camp then D.camp.pts=D.camp.pts+s;return j(false,'Votes ')..(s>0 and'+'or'')..s..'.'end end
S.later('debate m_bribe m_nurse m_smoke m_dogs m_press m_evict m_party',108,function()return j,D,S,b,L end)local cG={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function D.fall(et)D.camp=nil
if _.mayorCid<=0 then return end
_.mayorCid=0;_.lastRunDay=K()b.person.jobTitle=nil
_.lastActionMsg=et
D.susp,D.took,D.terms,D.debt,D.debtWk=0,0,0,0,nil
b.log(j(false,'Dismissed'),et)end
function D.onCase(...)return(h.F[5012]or h.cold(5012,function()return j,D,_,b end))(...)end
function D.reelect(...)return(h.F[5013]or h.cold(5013,function()return j,D,_,b,Y,L,O end))(...)end
local function bk(f,ac)local g=D.camp
if not g then return end
if K()>=g.deb and not g.done and y.S(b.hero)==g.cid then g.done=1;S.push('debate',{c=g.cid})end
if K()>=g.day then
D.camp=nil
_.campPts=g.pts
if y.S(b.hero)~=g.cid then _.lastActionMsg=j(false,'You were not in town on election day and lost.');b.log(j(false,'Election'),_.lastActionMsg)
else _.runForMayor(g.cid,true)end
_.campPts=nil
if ac then ac.stopReason=_.lastActionMsg end
end
end
function D.week(...)return(h.F[5014]or h.cold(5014,function()return j,D,cG,_,S,b,y,L,F,x,B,K end))(...)end
local function fH(...)return(h.F[5015]or h.cold(5015,function()return h,X,j,cn,D,_,Q,b,y,L,dm,F,x,B,K end))(...)end
local function bf()D.budget,D.camp,D.susp,D.took,D.terms,D.next,D.meet,D.grant,D.debt,D.away,D.last,D.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
h.reg('mayor',{reset=bf,day_step=bk,city_mod=dh,extra=function()return{b=D.budget,c=D.camp,s=D.susp,t=D.took,n=D.terms,x=D.next,m=D.meet,g=D.grant,d=D.debt,a=D.away,l=D.last,p=D.debtWk}end,setExtra=function(a)bf()D.budget,D.camp,D.susp,D.took,D.terms,D.next,D.meet,D.grant,D.debt,D.away,D.last=a.b or{},a.c,a.s or 0,a.t or 0,a.n or 0,a.x or 0,a.m or-99,a.g or-99,a.d or 0,a.a or 0,a.l
D.debtWk=a.p
if next(D.budget)and#y.Cities()>0 then an.refresh()end
end,deal_cards=function(aG)if D.camp then aG[#aG+1]={j(false,'Mayoral election in ')..x(0,D.camp.day-K())..j(false,' days · for you ').._.pollSupport(D.camp.cid)..'%',b.go('politics')}end
end,screens={mayor_office=fH},})
end
do
local b=h.V
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local j,ak=b.L,b.roll
local y,an,aL,af,a2,_,D,am,S=b.World,b.Civic,b.Items,b.Town,b.Works,b.Politics,b.Mayor,b.Biz,b.Scene
local function Q(s)return j(s[1],s[2])end
local function K()return b.elapsed or 0 end
local L=S.dice
local i={}b.Power=i
local function bf()i.st,i.dirt,i.honor,i.next,i.know,i.fell,i.no,i.app,i.perm,i.deny,i.trail,i.deal,i.pick,i.ch,i.sack,i.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
bf()function i.epoch(k)return k and i.fell[k]or 0 end
function i.law(k)return ak(y.Cities()[k].country or 1,971,10)end
function i.takes(k)local n=y.Cities()[k]if not n or n.ghost or _.mayorCid==k then return false end
local cx,a5=i.law(k),n.d and n.d.safe or 5
if cx>=8 or a5>=9 then return false end
return ak(k*61+i.epoch(k),972,60)+(8-cx)*5+(8-a5)*3>=44
end
local e6={{false,'weak'},{false,'so-so'},{false,'strict'}}function i.lawWord(k)local p=i.law(k);return Q(e6[p<=3 and 1 or p<=7 and 2 or 3])end
local function eD(k,df)local p=5+i.law(k)*3+(y.Cities()[k].d.safe or 5);return Y(df and F(p/2)or p,3,45)end
i.risk=eD
local function gb(k,R)local bV=a2.razeMan(af.plan(k)[R])return O((y.Cities()[k].class or 1)*18+bV*2*a2.wage(k)*0.35+a2.anger(k,R)*7)
end
function i.price(k,r)local n=y.Cities()[k]local g=n.class or 1
local p=r.k=='chief'and 30+g*25 or r.k=='roof'and 40+g*40 or r.k=='plot'and gb(k,r.i)or r.k=='case'and O(b.EduLaw.legalCase.fine*0.8+B(b.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(n.class or 1)*30)*(r.f==4 and 2 or 1)+x(0,60-i.chance(k,r.f,r.b,r.d))*2
return x(20,O(p/5)*5)end
function i.take(...)return(h.F[5016]or h.cold(5016,function()return an,af,a2 end))(...)end
function i.forSale(u)return u.t=='obj'and an.private(u.k)end
function i.unseat(k)i.fell[k]=(i.fell[k]or 0)+1;i.no[k]=nil;if i.app and i.app.c==k then i.app=nil end end
function i.canAsk(k,R)local u=af.plan(k)[R]
if _.mayorCid==k then return false end
return u.t=='obj'and not(u.k>=5 and u.k<=8 or u.k==14)or u.t=='park'or u.t=='church'or u.t=='own'and u.o.k=='m'and not u.o.w
end
function i.buyPrice(k,R)local u=af.plan(k)[R]local n=y.Cities()[k]local bl=af.land(k,R)*1.3
local d,di=af.grade(k,u.k,u.u)local fv=(u.k==13 and am.FORMATS[5][4]or u.k==21 and 160000 or am.FORMATS[2][4])*(di and 0.6 or 0.6+d*0.05)return O((bl+fv)/5)*5
end
function i.buy(k,R)local u,f=af.plan(k)[R],b.person
if not i.forSale(u)then return false,j(false,'This building is not for sale.')end
local p=i.buyPrice(k,R)if f.cash<p then return false,j(false,'You are short of ')..b.dollars(p-f.cash)..'.'end
return h.tx(function()f.cash=f.cash-p
b.log(j(false,'Land'),j(false,'Bought together with the plot: ')..an.placeName(u.k)..', '..b.dollars(p)..'.')
return i.take(k,R,p)end)end
function i.shut(...)return(h.F[5017]or h.cold(5017,function()return h,am,af,b,y,a2,x,O end))(...)end
local function dr(p)return p<=50 and 1 or p<=80 and 1.8 or 4 end
function i.chiefEra(k)return F((b.year+ak(k,975,4))/4)*100+i.epoch(k)*10+(i.sack[k]or 0)%10 end
function i.chief(k)return an.mayor({originId=k*23+i.chiefEra(k)%9973})end
function i.chiefTakes(k)local n=y.Cities()[k]if not n or n.ghost then return false end
local cx,a5=i.law(k),n.d and n.d.safe or 5
if cx>=9 or a5>=10 then return false end
return ak(k*67+i.chiefEra(k),976,60)+(8-cx)*4+(8-a5)*3>=36
end
function i.knownChief(k)local g=i.ch[k];if g and g.e==i.chiefEra(k)and g.k then return g.k==1 end end
function i.chiefFee(k)return O((4+(y.Cities()[k].class or 1)*4)*dr(ak(k*71+i.chiefEra(k),977,100)))end
function i.paid(k)return b.Street and b.Street.get().cop[k]and true or false end
function i.roofed(k)local z=i.roof[k];if z and z.e==i.epoch(k)and z.t>K()then return z.t-K()end end
local function bC(r)return r.k=='chief'end
local function eO(k,r)if bC(r)then return i.chiefTakes(k)end;return i.takes(k)end
local function cO(k,r)if bC(r)then return i.knownChief(k)end;return i.known(k)end
local function ep(k,r,s)
if bC(r)then i.ch[k]={e=i.chiefEra(k),k=s,no=i.ch[k]and i.ch[k].no}else i.know[k]={i.epoch(k),s}end
end
local function eI(k,r)if bC(r)then return i.chief(k)end;return an.mayor(y.Cities()[k])end
local function cp(k,r)if bC(r)then local g=i.ch[k];return g and g.e==i.chiefEra(k)and g.no or-999 end;return i.no[k]or-999 end
local function gj(k,r)if bC(r)then local g=i.ch[k]or{};i.ch[k]={e=i.chiefEra(k),k=g.e==i.chiefEra(k)and g.k or nil,no=K()}else i.no[k]=K()end
end
function i.need(k,r)local d=bC(r)and dr(ak(k*71+i.chiefEra(k),977,100))or dr(ak(k*59+i.epoch(k),974,100))
return x(20,O(i.price(k,r)*d/5)*5)end
local function fV(k,r,p)return Y(O(eD(k)*i.need(k,r)/x(1,p)),3,45)end
function i.offer(...)return(h.F[5018]or h.cold(5018,function()return h,j,i,_,b,y,L,cp,fV,bC,ep,x,B,K,O,eI,gj,eO end))(...)end
function i.ask(k,r)local f=b.person
if f.cash<5 then return false,j(false,'You need $5 for drinks.')end
if not b.Week.spend(120)then return false,b.err end
return h.tx(function()f.cash=f.cash-5
ep(k,r or{},eO(k,r or{})and 1 or 0)
return true
end)end
function i.known(k)local e=i.know[k];if e and e[1]==i.epoch(k)then return e[2]==1 end end
function i.go(r)i.deal=r;i.msg=nil;b.screen='bribe'end
local function fC(...)return(h.F[5019]or h.cold(5019,function()return h,j,i,_,af,b,y,Y,bC,cO,x,eI end))(...)end
local fg={3,1,1,1,2}function i.key(k,o,q)return k..':'..o..':'..q end
function i.needs(o)return o==3 or o==4 or o==5 end
function i.title(o,q)return b.lower(j(am.FORMATS[o][2],am.FORMATS[o][3]))..', '..b.lower(am.branchName(q))end
function i.granted(k,o,q)local a=i.perm[i.key(k,o,q)];return a and a.t>K()and a or nil end
function i.chance(...)return(h.F[5020]or h.cold(5020,function()return _,fg,af,b,y,Y,x,B,O end))(...)end
function i.fee(k)return 8+(y.Cities()[k].class or 1)*8 end
function i.filterCost(o)return O(am.FORMATS[o][4]*0.22)end
function i.file(...)return(h.F[5021]or h.cold(5021,function()return h,j,i,b,L,K end))(...)end
function i.answer(...)return(h.F[5022]or h.cold(5022,function()return j,i,b,L,K end))(...)end
function i.sign(k,o,q,G)
local g=i.chance(k,o,q,G)return h.tx(function()i.perm[i.key(k,o,q)]={t=K()+180,d=G}local p=4+F(x(0,70-g)/6)_.changeApproval(k,-p);D.susp=B(100,D.susp+12)b.err=j(false,'Signed. The town noticed: approval -')..p..'%.'
return true
end)end
function i.settle(o,a)local n=y.Cities()[o.cid]local G=Y(a and a.d or 1,1,af.districts(n))local cA=af.plan(o.cid)local w=ak(o.cid*7+o.id,973,36)for J,gv in ipairs({'free','field','wood','ruin','house'})do
for C=0,35 do
local R=(G-1)*36+(w+C-1)%36+1
if cA[R].t==gv then af.own[o.cid]=af.own[o.cid]or{};af.own[o.cid][R]={k='firm',f=o.id};af.touch();return R end
end
end
end
function i.open(...)return(h.F[5023]or h.cold(5023,function()return am,j,i,b end))(...)end
local function fJ(...)return(h.F[5024]or h.cold(5024,function()return h,am,j,i,_,af,b,y,Y,F,x,B,K end))(...)end
function i.clerk()local C=b.Jobs and b.Jobs.current;return C and C.craftId==16 and C or nil end
function i.office()return _.mayorCid>0 and'mayor'or i.clerk()and'clerk'or nil end
function i.dirty()return i.st=='take'end
local function d8(s)if _.mayorCid>0 then D.susp=Y(D.susp+s,0,100)else i.dirt=Y(i.dirt+s,0,100)end end
S.ext.dirt=function(J,s)d8(s);return s>0 and j(false,'People may find out.')or nil end
S.ext.honor=function(J,s)i.honor=i.honor+s end
S.ext.pay=function(J,s)local C=i.clerk();if C then C.weeklyPay=O(C.weeklyPay*(1+s/100));return j(false,'Pay +')..s..'%.'end end
S.later('g_permit g_land g_nephew g_folder g_black g_pie',109,function()return j,i,_,S,b,y,d8,L end)local cG={'g_permit','g_land','g_nephew','g_folder'}function i.ousted(k)i.fell[k]=i.epoch(k)+1
b.log(j(false,'Scandal'),j(false,'The mayor was dismissed for bribery: ')..y.title(y.Cities()[k])..j(false,'. The new mayor: ')..an.mayor(y.Cities()[k])..'.')
end
local d5={{'honest',{false,'Honestly'},{false,'No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'}},
{'mid',{false,'As it goes'},{false,'You do not ask, but decide every time anew.'}},{'take',{false,'I take'},{false,'Money comes in every week, but so does the risk of audit, trial and dismissal. A mayor may even seize a private building.'}},
}function i.income(k)local g,C=y.Cities()[k].class or 1,i.clerk();return _.mayorCid==k and 20+g*15 or 4+g*3+(C and C.tier or 1)*4 end
local function fK(...)return(h.F[5025]or h.cold(5025,function()return h,j,D,i,_,d5,Q,b,x end))(...)end
local function bE(f,ac)local function aR(w)if ac and not ac.stopReason then ac.stopReason=w end end
for e=#i.trail,1,-1 do
local q=i.trail[e]q.w=q.w-1
if L(1000)<=q.r*10/12 then
table.remove(i.trail,e)if q.h then i.sack[q.c]=(i.sack[q.c]or 0)+1;b.Street.get().cop[q.c]=nil;b.log(j(false,'Scandal'),j(false,'The police chief was dismissed for bribery: ')..y.title(y.Cities()[q.c])..'.')
elseif _.mayorCid~=q.c then i.ousted(q.c)end
b.EduLaw.openCase(q.c,j(false,'Bribery'),q.s,20,7)aR(q.h and j(false,'The bribe came to light: the police chief is out and you face a trial.')or j(false,'The bribe came to light: the mayor is out and you face a trial.'))
elseif q.w<=0 then table.remove(i.trail,e)end
end
local dj=b.Street.get().cop
for g,v in pairs(dj)do
local ev=i.chiefEra(g)if v==true then dj[g]=ev elseif v~=ev then dj[g]=nil;b.log(j(false,'Police'),y.title(y.Cities()[g])..j(false,': a new police chief, ')..i.chief(g)..j(false,', who knows nothing of the old envelopes.'))end
end
for g,z in pairs(i.roof)do if z.t<=K()or z.e~=i.epoch(g)then i.roof[g]=nil end end
for e,a in pairs(i.perm)do if a.t<=K()then i.perm[e]=nil end end
for e,G in pairs(i.deny)do if G<=K()then i.deny[e]=nil end end
local u=i.office()if not u then i.dirt=x(0,i.dirt-1);i.honor=0;return end
local k=u=='mayor'and _.mayorCid or i.clerk().cid
local gp=0.5+i.law(k)/10
if i.st=='take'then
local p=i.income(k)f.cash=f.cash+p;if ac then ac.earned=(ac.earned or 0)+p end
i.honor=0
if u=='mayor'then D.susp,D.took=B(100,D.susp+3),D.took+p else i.dirt=B(100,i.dirt+3)end
elseif i.st=='honest'then
i.honor=i.honor+1
if u=='mayor'then D.susp=x(0,D.susp-1);if i.honor%2==0 then _.changeApproval(k,1)end
else
i.dirt=x(0,i.dirt-2)if i.honor>=12 then
i.honor=0;local C=i.clerk();C.weeklyPay=O(C.weeklyPay*1.06);_.addFame(k,4)
b.log(j(false,'Service'),j(false,'A rise for honest service: ')..b.dollars(C.weeklyPay)..j(false,' a week.'))end
end
else i.dirt=x(0,i.dirt-1)end
if u=='clerk'and i.dirt>8 and L(1000)<=i.dirt*2.2*gp then
b.EduLaw.openCase(k,j(false,'Corruption'),60+i.dirt*2,30,7)b.Jobs.quit();i.dirt=0
aR(j(false,'An inspection found traces of bribes: you are dismissed and face a trial.'))return
end
if K()>=i.next and y.S(b.hero)==k then
local G=u=='mayor'and D.susp or i.dirt
local e=G>=22 and L(2)==1 and'g_black'or i.st=='honest'and L(4)==1 and'g_pie'or cG[L(#cG)]if e~=i.last and S.push(e,{c=k})then i.last=e;i.next=K()+18+L(16)end
end
end
local function bk(f,ac)if i.app and K()>=i.app.t then local w=i.answer();if ac and w and not ac.stopReason then ac.stopReason=w end end
end
local d1={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}h.reg('power',{reset=function()bf();i.last=nil end,week_end=bE,day_step=bk,extra=function()local a={};for J,e in ipairs(d1)do a[e]=i[e]end;return a end,
setExtra=function(a)bf();for J,e in ipairs(d1)do if a[e]~=nil then i[e]=a[e]end end end,deal_cards=function(aG)if i.app then aG[#aG+1]={j(false,'Permit: an answer in days: ')..x(1,i.app.t-K()),function()i.pick={f=i.app.f,d=i.app.d};b.screen='permit'end}end
local u=i.office()if u then local w;for J,v in ipairs(d5)do if v[1]==i.st then w=Q(v[2])end end;aG[#aG+1]={j(false,'Service: ')..b.lower(w),b.go('stance')}end
local dv=b.EduLaw.legalCase
if dv and y.S(b.hero)==dv.cid and _.mayorCid~=dv.cid then aG[#aG+1]={j(false,'Hush up the case through the mayor'),function()i.go({k='case'})end}end
end,screens={bribe=fC,permit=fJ,stance=fK},})
end
do
local b=h.V
local F,B,x,O,Y=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local j=b.L
local y,X,S,aW=b.World,b.Hero,b.Scene,b.EduLaw
local function Q(s)return j(s[1],s[2])end
local function K()return b.elapsed or 0 end
local L=S.dice
local aX=12345
local function bd(aD)aX=aX%44488*48271-aX//44488*3399;if aX<=0 then aX=aX+2147483647 end;aX=aX-(b.hr or 1)%100003;if aX<=0 then aX=aX+2147483646 end;return aX/2147483647*100<aD end
local M={next=40,seen={},msg=nil}
b.Body=M
M.lot=bd
function M.die(dg,cU)local f=b.person
if not f or not f.alive then return end
f.alive,f.health,f.deathCause,f.deathNote=false,0,dg,cU
aW.checkDeathBio()end
local b_={heart={{false,'A weak heart'},{false,'short breath, a heavy chest'},1.2,25,nil,{false,'drops and rest'}},
tb={{false,'Tuberculosis'},{false,'a cough, fever in the evenings'},2,40,nil,{false,'treatment of the lungs'}},ulcer={{false,'A stomach ulcer'},{false,'pain on an empty stomach'},1.6,45,true,{false,'an operation'}},
tumor={{false,'A tumour'},{false,'losing weight for no reason'},4,80,true,{false,'an operation'}},sugar={{false,'Diabetes'},{false,'thirst and weakness'},2.6,22,nil,{false,'injections and a diet'}},
back={{false,'A bad back'},{false,'hard to straighten up in the morning'},0,15,nil,{false,'massage and mud baths'}},}M.AIL=b_
local fc={'heart','tb','ulcer','tumor','sugar','back'}local fj={{false,'early'},{false,'middle'},{false,'severe'}}
function M.yearly(f,e)local m,n=X.age(f),y.city(b.hero)local G=n and n.d or{}local cX,C=f.stress or 0,b.Jobs and b.Jobs.current
if e=='heart'then return(m<40 and 0.1 or m<55 and 0.9 or m<70 and 2.8 or 5)*(1+cX/60)elseif e=='tb'then return(b.year<1950 and 1.1 or 0.25)*((G.clean or 5)<=4 and 1.6 or 1)*(f.housing=='none'and 3 or 1)*(X.trait(f,'lungs')and 2 or 1)*((f.satiety or 60)<35 and 1.6 or 1)
elseif e=='ulcer'then return 0.9*(cX>50 and 2.5 or 1)*((f.satiety or 60)<40 and 2 or 1)elseif e=='tumor'then return(m<40 and 0.1 or m<60 and 0.9 or 2.6)*((G.clean or 5)<=3 and 1.5 or 1)elseif e=='sugar'then return m<40 and 0.12 or 1.1
else return(m>=50 and 3 or 0.4)+(C and C.load==3 and 2.5 or 0)end
end
function M.odds(e,w)local c=b.year
if e=='heart'then return 0,c<1950 and 65 or c<1980 and 80 or 93,0
elseif e=='tb'then if c<1946 then return 34-w*6,45,0 end;return 96-w*4,4,0
elseif e=='ulcer'then return c<1945 and 80 or 93,10,c<1930 and 6 or c<1945 and 3 or 1
elseif e=='tumor'then return Y(O(50+(c-1930)*0.5-w*14),8,85),12,(c<1945 and 6 or 2)+w
elseif e=='sugar'then return 0,c<1923 and 35 or 95,0
else return 10,80,0 end
end
function M.find(f,e)for R,v in ipairs(f.ail or{})do if v.k==e then return v,R end end end
local function b9(v)return(v.h or 0)>K()end
function M.catch(f,e)f.ail=f.ail or{};if not M.find(f,e)then f.ail[#f.ail+1]={k=e,s=1};b.dirty=true end end
function M.treat(...)return(h.F[5026]or h.cold(5026,function()return b_,h,M,aW,j,Q,b,y,L,b9,x,K end))(...)end
function M.price(e,w)return O(b_[e][4]*(0.7+w*0.3))end
function M.exam(...)return(h.F[5027]or h.cold(5027,function()return h,M,aW,j,b,y,K end))(...)end
local cm={leg={{false,'A broken leg'},7,2},arm={{false,'A broken arm'},6,2},head={{false,'Concussion'},2,2},burn={{false,'A burn'},3,1},cut={{false,'A deep wound'},3,1},ribs={{false,'Broken ribs'},4,1},
}function M.hurt(f,e,bZ)local G=cm[e]if f.inj and f.inj.w>=G[2]then return end
f.inj={k=e,w=G[2]}f.health=x(8,f.health-8*G[3]);f.energy=x(5,f.energy-20)b.log(j(false,'Injury'),Q(G[1])..'. '..(bZ or''))return Q(G[1])..'. '..(bZ or'')end
function M.heal(...)return(h.F[5028]or h.cold(5028,function()return h,M,aW,j,b,y,x end))(...)end
local function fs(f,ac)local aR
local cQ=ac and ac.loadToday
local eP=(f.energy or 50)<30 and 1.6 or 1
local C=b.Jobs and b.Jobs.current
if cQ and cQ>=2 and C and bd((cQ==3 and 0.1 or 0.035)*eP*(b.Week.tempo=='hard'and 1.4 or 1)*(b.year<1950 and 1.2 or 0.8))then
if L(100)<=4 then return M.die('work',j(false,'The machine was not stopped in time. The shift was sent home.'))end
aR=M.hurt(f,({'arm','cut','burn','leg','ribs'})[L(5)],j(false,'It happened at work. The shop collected ')..b.dollars(C.weeklyPay)..'.')
f.cash=f.cash+C.weeklyPay
if b.Maim and L(100)<=(cQ==3 and 7 or 4)then aR=b.Maim.give(f,f.inj and f.inj.k=='burn'and'eye'or f.inj and f.inj.k=='leg'and'leg'or'arm',j(false,'The machine was stopped a second too late.'))or aR end
end
local az,n=b.current(),y.city(b.hero)if(az==12 or az<=2)and b.heat(b.hero)<=2 and bd(0.03*eP*(X.age(f)>60 and 2.5 or 1))then
aR=M.hurt(f,L(2)==1 and'leg'or'arm',j(false,'Ice, a porch, three steps.'))end
if not b.Street and n and not n.ghost and n.d and n.d.safe<=4 and bd(0.02*(5-n.d.safe)*(b.Goods and b.Goods.has('safe')and 0.5 or 1))then
if L(100)<=3 then return M.die('crime',j(false,'A dark lane, two strangers. The witnesses saw nothing.'))end
local p=B(f.cash,10+F(f.cash*0.15));if p>120 then p=120 end
f.cash=f.cash-p
aR=M.hurt(f,L(2)==1 and'ribs'or'head',j(false,'You were beaten and robbed of ')..b.dollars(p)..'.')
end
if bd(0.0006)then
local w=({{false,'Lightning struck a tree. You were under it.'},{false,'A piece of ice fell off a roof. March.'},{false,'An iron, a gown, a wire. The neighbours checked theirs afterwards.'},{false,'The stove was shut too early, the fumes came in your sleep.'}})[L(4)]
return M.die('luck',Q(w))end
return aR
end
function M.road(...)return(h.F[5029]or h.cold(5029,function()return M,j,b,L,bd end))(...)end
function M.ageRisk(f)local m=X.age(f)return m<50 and 0 or B(60,1.5*1.1^(m-55)*(1.7-(f.health or 80)/130))end
function M.risk(...)return(h.F[5030]or h.cold(5030,function()return b_,M,j,Q,b,y,b9,B end))(...)end
local function bk(f,ac)if not f.alive then return end
if f.inj then f.energy=x(0,f.energy-5*cm[f.inj.k][3])end
for J,v in ipairs(f.ail or{})do if v.s>=2 and not b9(v)then f.energy=x(0,f.energy-(v.s==3 and 10 or 4))end end
if b.noEvents then return end
local w=fs(f,ac)if w and ac and not ac.stopReason then ac.stopReason=w end
end
local eZ={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function bE(f,ac)if not f.alive then return end
local function aR(w)b.log(j(false,'Health'),w);if ac and not ac.stopReason then ac.stopReason=w end end
local r=f.inj
if r then
if not r.c and(r.k=='cut'or r.k=='burn')and bd(b.year<1943 and 14 or 6)and(f.illness or 0)<2 then f.illness=2;aR(j(false,'The wound is infected. You need a doctor.'))
elseif b.Maim and not r.c and r.k=='cut'and(f.illness or 0)>=2 and bd(b.year<1943 and 16 or 5)then aR(b.Maim.give(f,L(2)==1 and'arm'or'leg',j(false,'The wound was neglected. The surgeon chose life.'))or'')end
r.w=r.w-1
if r.w<=0 then
f.inj=nil
if not r.c and(r.k=='leg'or r.k=='arm')and L(100)<=30 then
local p=r.k=='leg'and 2 or 3;f.stats[p]=x(1,f.stats[p]-1)aR(Q(cm[r.k][1])..j(false,': it healed badly. ')..X.statNames()[p]..' -1.')else aR(Q(cm[r.k][1])..j(false,': healed.'))end
end
end
if bd(M.ageRisk(f)/52)then
return M.die(X.age(f)>=65 and'age'or'heart',X.age(f)>=65 and j(false,'In your sleep, in your own bed. A cup of tea was left unfinished.')or j(false,'The heart stopped in the middle of an ordinary day.'))
end
if b.noEvents then return end
for J,e in ipairs(fc)do if not M.find(f,e)and bd(M.yearly(f,e)/52)then M.catch(f,e)end end
for J,v in ipairs(f.ail or{})do
local G=b_[v.k]if b9(v)then
elseif v.s==3 then
f.health=x(5,f.health-1)if G[3]>0 and bd(G[3])then return M.die(v.k,j(false,'The illness outlived you, but not by much.'))end
elseif bd(v.k=='tumor'and 4 or 1.3)then
v.s=v.s+1;v.v=1
aR(Q(G[1])..': '..Q(G[2])..'. '..(v.s==3 and j(false,'This is now dangerous.')or j(false,'You should see a doctor.')))end
end
if K()>=M.next and y.S(b.hero)then
local t=M.find(f,'heart')local cs={}for J,e in ipairs(eZ)do if e=='b_side'and not M.seen[e]and L(4)==1 or e~='b_side'and(not M.seen[e]or K()-M.seen[e]>900)then cs[#cs+1]=e end end
local e=t and t.s>=2 and not b9(t)and L(3)==1 and'b_heart'or cs[1]and cs[L(#cs)]
if e=='b_heart'and not t and(X.age(f)<48 or L(3)>1)then e=nil end
if not e then M.next=K()+60 elseif S.push(e,{c=y.S(b.hero)})then M.seen[e]=K();M.next=K()+80+L(110)end
end
end
local function fy(m)local cX=m.c and aW.localClinicState(m.c);return cX=='open'end
local function cr(dC,dg,cU,dp,c_)return function(f,m)local p=type(dC)=='function'and dC(f,m)or dC
if L(100)<=p then M.die(dg,Q(cU));return Q(cU)end
return S.fx(f,type(dp)=='function'and dp(f,m)or dp,m)..(c_ and' '..Q(c_)or'')end
end
local function gE(e)return function(f)return M.hurt(f,e)or''end end
S.ext.hurt=function(f,s)return M.hurt(f,s)end
S.later('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone',110,function()return M,j,S,b,fy,L,cr,F,x end)local function cq(...)return(h.F[5031]or h.cold(5031,function()return b_,M,X,cm,j,fj,Q,b,y,b9,B,K,O end))(...)end
h.reg('body',{reset=function()M.next,M.seen,M.msg=40,{},nil end,day_step=bk,week_end=bE,extra=function()return{n=M.next,l=M.seen,r=aX}end,setExtra=function(a)M.next,M.seen,M.msg=a.n or K()+20,type(a.l)=='table'and a.l or{},nil;aX=a.r or aX end,
screens={body=cq},})
end
do
local b=h.V
local x,B,O,Y=h.math.max,h.math.min,h.math.round,h.math.clamp
local j=b.L
local y,X,S=b.World,b.Hero,b.Scene
local L=S.dice
local function K()return b.elapsed or 0 end
local aj={next=12,seen={}}b.Days=aj
local function eQ(p,cv,dc,fZ,fw)
return function(f,m)local C=b.Jobs and b.Jobs.current
local s=p==0 and 3+X.craftLevel(f,C and C.craftId or 3)/12 or f.stats[p]local bW=L(11)<=s+1
local n=bW and fZ or fw
return j(n[1],n[2])..' '..S.fx(f,bW and cv or dc,m)end
end
S.ext.skl=function(f,s)local C=b.Jobs and b.Jobs.current;if C then X.gainCraft(f,C.craftId or 3,s);return j(false,'Skill +')..s..'.'end end
S.ext.raise=function(f,s)local C=b.Jobs and b.Jobs.current
if C then C.basePay=(C.basePay or C.weeklyPay)+x(1,O(C.weeklyPay*s/100));C.weeklyPay=b.Jobs.effectivePay(f,C.basePay,C.craftId or 3);return j(false,'Pay is now ')..b.dollars(C.weeklyPay)..j(false,' a week.')end
end
S.ext.fine=function(f,s)local C=b.Jobs and b.Jobs.current;local p=B(f.cash,x(2,O((C and C.weeklyPay or 20)*s/100)));f.cash=f.cash-p;return j(false,'Docked ')..b.dollars(p)..'.'end
S.ext.bonus=function(f,s)local C=b.Jobs and b.Jobs.current;local p=x(2,O((C and C.weeklyPay or 20)*s/100));f.cash=f.cash+p;return j(false,'A bonus of ')..b.dollars(p)..'.'end
S.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return j(false,'You are out of work. The days worked were paid.')end end
S.later('d_cow d_hail d_change d_queue d_press d_plan d_night d_hen d_dunce d_mother d_case d_rumor d_penny d_rider d_road d_salt d_wall d_wire d_bug d_sweep d_cut d_strike d_invent d_cat d_wallet d_lot d_photo d_noise d_old d_class',111,function()return j,S,b,L,x,eQ end)local co={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for g=1,7 do co[g]={'d_press','d_plan'}end
local fq={'d_cut','d_strike','d_invent'}local d6={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
aj.STREET,aj.TRADE,aj.try=d6,co,eQ
local function f4(f,ac)local C=b.Jobs and b.Jobs.current
if not f.alive or b.noEvents or not C or(C.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local eg=b.Civic.econState(y.Cities()[C.cid])
local aD=({decline=25,stagnant=12,stable=5,boom=2})[eg.id]or 5
if(C.tier or 1)>=3 then aD=aD*0.6 end
if L(10000)>aD*10 then return end
local p=C.weeklyPay
local w=j(false,'You were laid off: ')..(C.employer or'')..j(false,'. You got a week of pay, ')..b.dollars(p)..'.'
b.Jobs.quit();f.cash=f.cash+p;f.stress=B(100,(f.stress or 0)+10);aj.off={C.cid,K()+(({decline=42,stagnant=28})[eg.id]or 14)}w=w..j(false,' Good posts in town are taken; for now there is only simple work.')
b.log(j(false,'Job'),w)if ac and not ac.stopReason then ac.stopReason=w end
end
function aj.shut(k)return aj.off and aj.off[1]==k and K()<aj.off[2]and aj.off[2]-K()or nil end
local function bE(f,ac)f4(f,ac)local k=y.S(b.hero)if not f.alive or K()<aj.next or not k or(b.EduLaw.prisonDays or 0)>0 or S.q[1]or b.Trip and b.Trip.away()then return end
local C=b.Jobs and b.Jobs.current
local a4={}local function ct(go,p,fW)for J,e in ipairs(go or{})do if(not aj.seen[e]or K()-aj.seen[e]>fW)and(not aj.fits or aj.fits(e))then for J=1,p do a4[#a4+1]=e end end end end
if C then ct(co[C.craftId or 3],5,400);if(C.weeksWorked or 0)>=8 then ct(fq,1,900)end end
ct(d6,1,900)local e=a4[1]and a4[L(#a4)]if e and S.push(e,{c=k})then aj.seen[e]=K()end
aj.next=K()+9+L(14)end
h.reg('days',{reset=function()aj.next,aj.seen,aj.off=12,{},nil end,week_end=bE,extra=function()return{n=aj.next,s=aj.seen,o=aj.off}end,setExtra=function(a)aj.next,aj.seen,aj.off=a.n or 0,a.s or{},a.o end})
end
do
local b=h.V
local F,B,x,O,Y,da=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp,h.math.abs
local j=b.L
local y,X,S,ay,as=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local L=S.dice
local function Q(s)return j(s[1],s[2])end
local function K()return b.elapsed or 0 end
local N={cur=nil,km=0,n=0,best=0}b.Runs=N
local e8={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local dT={[12]={false,'a patient in a village, the roads are washed out'},[15]={false,'they saw something the telephone does not believe'},[17]={false,'a village sits without light'},[18]={false,'a village sits without water'},[24]={false,'something is missing and all point at each other'},[6]={false,'a tractor stopped in mid-field'},[14]={false,'two brothers divide one cow'}}
local e9={call={false,'The tools are whole'},lorry={false,'Load'},bus={false,'Happy riders'},train={false,'The train is whole'},plane={false,'Happy riders'}}local dU={{false,'flour'},{false,'bricks'},{false,'crockery'},{false,'apples'},{false,'a grand piano'},{false,'glass'},{false,'mail'},{false,'furniture'}}
local cI={{false,'clear'},{false,'rain'},{false,'fog'},{false,'snow'},{false,'ice'}}local a8={NAME=cI,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}b.Sky=a8
function a8.make(A)local aa,aP,l={},0,1
for R=1,#A do
if aP==0 then
local n,z,c1=b.heat(A[R]),L(10),l
if z<=4 then l=1 elseif n<=-4 then l=z<=8 and 4 or z==9 and 5 or 3 elseif n<=2 then l=z<=7 and 5 or z<=9 and 4 or 3 else l=z<=8 and 2 or 3 end
if l==c1 and l>1 then l=1 end
aP=(l==1 and 2 or 1)+L(3)end
aa[R]=l;aP=aP-1
end
return aa
end
function a8.ahead(dI,R)local l,p=dI[R]or 1,0
while dI[R+p]==l do p=p+1 end
local ew=dI[R+p]return Q(cI[l])..j(false,', squares: ')..x(1,p)..(ew and j(false,', then ')..Q(cI[ew])or j(false,', to the very end'))end
function a8.paint(l,dQ,by)
if l==1 or b.dry then return end
local e=0
for c=dQ+14,by-16,l==3 and 22 or 40 do
e=e+1
for a=14+e*23%46,466,l==3 and 116 or 58 do
if l==2 then b.line(a,c,a-6,c+13)elseif l==3 then b.line(a,c,B(474,a+70),c)elseif l==4 then b.line(a-4,c,a+4,c);b.line(a,c-4,a,c+4)else b.line(a-5,c+3,a,c-4);b.line(a,c-4,a+5,c+3);b.line(a+5,c+3,a-5,c+3)end
end
end
end
function N.mode()local C=ay.current;return C and(e8[C.roleId]or dT[C.craftId]and(C.tier or 1)>=2 and'call')end
function N.away()return N.cur~=nil and N.cur.at~=nil and y.S(b.hero)==N.cur.to end
function N.grade()return 1+B(3,F(N.n/6))end
local function eU(...)return(h.F[5032]or h.cold(5032,function()return b,y,da,x,O end))(...)end
N.ways=eU
local function ga(az)local eo=b.year>=1955;return az=='plane'and 0.14 or az=='train'and(eo and 0.3 or 0.42)or eo and 0.42 or 0.65 end
function N.offers(...)return(h.F[5033]or h.cold(5033,function()return dU,ay,N,b,F,x,B,K,ga,O,eU end))(...)end
local function cY(...)return(h.F[5034]or h.cold(5034,function()return b,y,F end))(...)end
local function dP(g)if g.q then g.sky=g.sky or a8.make(g.path);g.wx=g.sky[g.i]or 1;return end
local t=g.path[B(#g.path,F((g.i-0.5)*#g.path/g.n)+1)]local z=L(10)g.wx=z<=5 and 1 or b.heat(t)<=0 and 4 or z<=8 and 2 or 3
if g.m=='plane'then g.wind={L(5)-3,L(5)-3,L(5)-3}end
end
local function dM(g)if not g.q then return end
g.sky=a8.make(g.path)local bR,bn=g.hrs*60/g.n,0
for R=1,g.n do bn=bn+bR*a8.SLOW[g.sky[R]]end
g.plan,g.t0,g.used=O(bn*0.94+4),g.clock,0
end
function N.spare(g)local bR,bn=g.hrs*60/g.n,0
for R=g.i,g.over and 0 or g.n do bn=bn+bR*a8.SLOW[g.sky[R]or 1]end
return O(g.plan-g.used-bn)end
local function cR(g,n)g.late=g.late+n;g.used=g.used+n;g.clock=g.clock+n/60 end
N.lose=cR
function N.start(...)return(h.F[5035]or h.cold(5035,function()return h,ay,j,N,b,y,Y,L,B,K,O,dM,dP end))(...)end
local ck={call={{{false,'The footbridge is gone. An old man on the far bank shows where not to drown.'},{{false,'Ford it where he points'},{t=10,l=-8,m=5},{false,'You did not drown. The old man took off his cap: he had not been sure.'}},{{false,'Go round'},{t=45,z=5},{false,'The detour was drawn by someone who never drove it.'}}},
{{false,'The whole village waits at the gate with an accordion. They seem to take you for someone else.'},{{false,'Make a speech'},{t=15,f=4,m=12},{false,'They clapped. The real inspector came an hour later and got no music.'}},{{false,'Own up'},{m=3},{false,'They were sorry but gave you the pie.'}}},
{{false,'Two signs at the fork, both point one way but name different villages.'},{{false,'Follow the poles'},{t=5},{false,'Poles do not lie, they have no reason to.'}},{{false,'Ask the shepherd'},{t=15,m=6},{false,'The shepherd told you the road, the weather and his first love.'}}},
{{false,'A woman with a basket asks for a lift. Somebody is breathing in the basket.'},{{false,'Give a lift'},{c=1,m=8},{false,'It was a goose. It was going to a wedding and did not yet know as what.'}},{{false,'No room'},{m=-3},{false,'The basket looked after you.'}}},
},lorry={{{false,'A man with a goat is thumbing a lift. The goat eyes your load with interest.'},{{false,'Take both'},{c=2,l=-6,m=8},{false,'He paid in milk and two dollars. The goat tried the invoice.'}},{{false,'Drive on'},{},{false,'The goat stood in the mirror for a long time.'}}},
{{false,'The canvas is flapping: a rope has snapped. Ten minutes to the rain.'},{{false,'Tie the load again'},{t=25,z=4},{false,'The knot was such that they sawed it off at the store.'}},{{false,'I will make it'},{l=-18},{false,'You did not. The upper row is washed now.'}}},
{{false,'The hairpin bend is ahead. An old driver advises the low way, through the meadow.'},{{false,'Through the meadow'},{t=-20,l=-8},{false,'A short cut. The meadow rattled the doors.'}},{{false,'The bend, carefully'},{t=15,z=5},{false,'You took it inch by inch, and a shepherd clapped.'}}},
{{false,'A lorry like yours has stalled. Its owner lies under it and sings.'},{{false,'Help'},{t=35,z=6,f=4,m=8,k=1},{false,'You got it going together. You know the song now too.'}},{{false,'Honk and pass'},{m=-4},{false,'He waved a spanner. Kindly or not is unclear.'}}},
},bus={{{false,'A man with a cake is running to the stop. The riders look at the clock.'},{{false,'Wait'},{t=8,l=8,m=5},{false,'He made it. The cake was shared by the whole bus.'}},{{false,'Close the doors'},{l=-6},{false,'He took the next one. The cake did not.'}}},
{{false,'Two riders quarrel over a window: one is cold, one is stuffy. Parties are forming.'},{{false,'Move one to the front'},{l=8,z=2},{false,'Now he calls the stops. Louder than you.'}},{{false,'"I am driving, do not disturb"'},{l=-12},{false,'The window went up and down to the terminus.'}}},
{{false,'A woman at the back is unwell: the baby was due on Saturday and has begun now.'},{{false,'Off the route, to the nearest hospital'},{t=35,f=10,l=12,m=14},{false,'You made it. They named the boy after the route number, then thought better.'}},{{false,'Ask for a doctor on board'},{t=12,l=4,z=6},{false,'There was a vet. He said the principle is the same.'}}},
{{false,'A boy rides with no ticket and no grown-ups. "To my granny, she knows."'},{{false,'Take him and see to it'},{t=10,f=3,m=8},{false,'Granny did not know. But she fed you.'}},{{false,'Hand him to the stationmaster'},{m=-3},{false,'The stationmaster taught him dominoes.'}}},
},train={{{false,'A cow on the rails. The whistle did not convince her.'},{{false,'Brake'},{t=12,z=3},{false,'You stopped two yards away. The cow finished reading the sign and left.'}},{{false,'Another whistle and steam'},{l=-7,m=3},{false,'The cow left, offended. The soup fell in the dining car.'}}},
{{false,'The signal is at danger, but by the clock the line is clear. The telephone in the box is silent.'},{{false,'Wait'},{t=25},{false,'Twenty minutes later a train that was not in the timetable went by.'}},{{false,'Creep on sight'},{t=8,r=12,z=8},{false,'You passed. The signalman slept with a flag under his cheek.'}}},
{{false,'A hot axle box: smoke under the third carriage and a smell of fried eggs.'},{{false,'Stop and oil it'},{t=22,z=4,k=1},{false,'There really were eggs, the guard was frying them. But the box was hot too.'}},{{false,'Make it to the station'},{l=-20,r=5},{false,'You made it on three wheels and a word of honour.'}}},
{{false,'A girl waves at the crossing: her groom is on the train and he forgot the ring.'},{{false,'Slow down'},{t=6,m=12,f=3},{false,'The ring was handed over on the move, on a poker.'}},{{false,'Against the rules'},{m=-6},{false,'The groom got off at the next stop and walked back.'}}},
},plane={{{false,'The left engine sneezed and fell to thinking. The oil needle creeps down.'},{{false,'Throttle back and spare it'},{t=15,z=6},{false,'The engine got there on its honour and kind words.'}},{{false,'Keep going'},{r=10,fu=-8},{false,'The needle tired before the engine.'}}},
{{false,'A passenger asks to see his house from above. "That one, with the red roof." There are forty.'},{{false,'Circle once'},{t=8,l=10,fu=-6,m=8},{false,'A wife waved a tablecloth. Not his wife, but nice.'}},{{false,'Keep the course'},{l=-3},{false,'He waved at every roof in turn.'}}},
{{false,'A flock of geese at the same height and, it seems, on the same timetable.'},{{false,'Go above'},{fu=-7,z=3},{false,'The leader nodded. Or so it seemed.'}},{{false,'Slip under them'},{r=8,t=-4},{false,'You passed. One review was left on the windscreen.'}}},
{{false,'The radio says: fog is closing the airfield, in an hour only birds will land.'},{{false,'Speed up to be in time'},{t=-15,fu=-12,z=5},{false,'Ten minutes ahead of the birds.'}},{{false,'Fly on instruments'},{z=12,k=2},{false,'The instruments argued, you went by majority.'}}},
},}N.EV=ck
N.EV=ck
local fm={call={{false,'You sank to the axles. A horse named Minister pulled you out.'},{false,'The silencer fell off. Now they hear you coming.'},{false,'A flat tyre by the graveyard. The keeper lent a pump.'}},
lorry={{false,'A puncture. The spare is sad too, but it holds.'},{false,'The pit was deeper than the puddle promised.'},{false,'You skidded, spun and stopped straight. The load disagrees.'}},
bus={{false,'A flat tyre. The riders got out to give advice.'},{false,'A sharp stop. A bag of eggs travelled the whole bus.'},{false,'The radiator boiled. Hot water was offered to all.'}},
train={{false,'The wheels slipped. You put down sand and went on.'},{false,'The coupling jerked. The second carriage now knows it is second.'},{false,'A branch on the line. The whole crew sawed it.'}},
plane={{false,'An air pocket. The tea went up, and so did the hats.'},{false,'Ice on the edge of the wing. The plane grew heavy and silent.'},{false,'Rough air. The passengers made friends.'}},
}local function br(...)return(h.F[5036]or h.cold(5036,function()return X,ay,N,b,Y,L,x end))(...)end
function N.crash(...)return(h.F[5037]or h.cold(5037,function()return j,N,b,L,x end))(...)end
function N.risk(...)return(h.F[5038]or h.cold(5038,function()return X,ay,a8,b,Y,x,O,cY end))(...)end
function N.here(g)if not g.q then return cY(g).town end
local t=g.path[g.i];local n=t and t>=1 and t<=b.totalHex and y.S(t)return n and n~=g.h and n~=g.to and not y.Cities()[n].ghost and n or nil
end
function N.minutes(g,e)local bR=g.hrs*60/g.n
if g.q then return bR*({1.3,1,0.74})[e]*a8.SLOW[g.wx or 1]*(g.m=='train'and g.st<15 and 1.4 or 1)end
if g.m=='plane'then return O(bR*(1-g.wind[e]*0.1))end
return O(bR*({1.25,1,0.8})[e]*(g.m=='train'and g.st<15 and 1.4 or 1))end
function N.go(...)return(h.F[5039]or h.cold(5039,function()return h,ck,j,N,Q,fm,b,y,Y,L,cR,x,B,O,cY,dP end))(...)end
function N.halt(...)return(h.F[5040]or h.cold(5040,function()return h,j,N,b,Y,L,br,x,B end))(...)end
function N.fill(...)return(h.F[5041]or h.cold(5041,function()return h,j,N,b,br end))(...)end
function N.onward()local g=N.cur
if not g or not g.q or g.ev or g.fin then return false end
local gB=g.wx
for J=1,80 do
if not N.go(g.sp or 2)then break end
if N.cur~=g or g.broken or g.at or g.ev or g.fin or g.over or g.msg or g.wx~=gB or g.z>=60 or g.fuel<20 or g.m=='train'and b.year<1956 and g.st<25 or N.here(g)then break end
b.pause(1)end
return true
end
function N.answer(e)local g=N.cur
local v=g and g.ev and ck[g.m][g.ev]if not v then return false end
return h.tx(function()g.ev=nil;g.msg=Q(v[e+1][3]);br(g,v[e+1][2]);return true end)end
function N.brake(...)return(h.F[5042]or h.cold(5042,function()return h,j,N,b,Y,L,cR,x,B,O end))(...)end
function N.land(...)return(h.F[5043]or h.cold(5043,function()return h,j,N,b,L,x,B end))(...)end
function N.arrive(...)return(h.F[5044]or h.cold(5044,function()return X,ay,j,e9,N,Q,as,b,y,Y,F,x,B,K,O end))(...)end
function N.home(...)return(h.F[5045]or h.cold(5045,function()return h,j,N,b,L,x,dM,dP end))(...)end
function N.locked()return N.cur~=nil and not N.cur.at end
local function gg(...)return(h.F[5046]or h.cold(5046,function()return a8,b,y,F,x,B end))(...)end
local function fY(a,c,f2,s)
b.text(a,c,f2,150,15);b.box(a+136,c+2,84,12);if s>0 then b.ink(a+138,c+4,F(80*B(100,s)/100),8)end
end
local function fz(g)local t=F(g.clock)%24;local az=F(g.clock*60)%60;return(t<10 and'0'or'')..t..':'..(az<10 and'0'or'')..az end
local fi={{false,'Slow'},{false,'Steady'},{false,'Fast'}}
local e3={{false,'Low'},{false,'In cloud'},{false,'Above'}}local ff={{false,'from the north'},{false,'from the east'},{false,'from the south'},{false,'from the west'}}local function cq(...)return(h.F[5047]or h.cold(5047,function()return h,dT,dU,ck,e3,ay,j,N,ff,fi,a8,Q,b,y,cI,da,fz,F,fY,cR,x,O,gg,cY end))(...)end
b.Rules.add('run',{false,'A run'},
{false,'Bring the vehicle to the town whole and by the hour set. You drive every square of the map.'},{false,'Choose a speed on every square. The weather is seen ahead: make up time on clear stretches, slow down on ice and in fog, where haste ends in a ditch. "To spare" tells whether a steady pace is enough. "Stop" takes off tiredness, towns sell petrol, a bus changes its riders. If you break down, mend it or pay a mechanic.'},
{false,'The pay depends on the hour and on the state of what you bring. Two hours late eats nearly all of it.'})h.reg('runs',{reset=function()N.cur,N.km,N.n,N.best,N.last,N.day,N.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=N.cur,km=N.km,n=N.n,b=N.best,r=N.rest}end,setExtra=function(a)N.cur,N.km,N.n,N.best,N.rest=a.c,a.km or 0,a.n or 0,a.b or 0,a.r or 0;local g=N.cur;if g and g.q and not g.plan then g.late=0;g.sky=nil;dM(g);g.i=1 end end,day_step=function()local g=N.cur;if g and g.at and(not ay.current or ay.current.cid~=g.h or ay.current.leaveUntil and K()>ay.current.leaveUntil)then N.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(aG)if N.cur then aG[#aG+1]={j(false,'A run: go back to ')..y.title(y.Cities()[N.cur.h]),b.go('run')}elseif N.mode()and y.S(b.hero)==ay.current.cid then if N.mode()~='call'then aG[#aG+1]={j(false,'Take a run'),b.go('run')}elseif K()>=(N.rest or 0)and#N.offers()>0 then aG[#aG+1]={j(false,'A village is waiting for you'),b.go('run')}end end
end,screens={run=cq},})
end

end