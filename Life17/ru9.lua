local P=L17
do
local g=P.V
local Z,_=g.Iso,g.Home
local x,E,J,aa,aw=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local l,cC=g.L,g.roll
local I,b4=g.World,g.Items
local function ab(N)return l(N[1],N[2])end
local B={f=1,c=1,up=nil,pick=false}
g.House=B
local j,at,aW=Z.path,Z.mark,Z.tree
local function w(a,c,d,s)j({a,c,a+d,c,a+d,c+s,a,c+s,a,c});at({a,c,a+d,c,a+d,c+s,a,c+s})end
local function v(a,c,d,s)local o,ac={},false
if d>=s then for h=0,s-1 do local f,i=a,a+d-1;if ac then f,i=i,f end;ac=not ac;o[#o+1]=f;o[#o+1]=c+h;o[#o+1]=i;o[#o+1]=c+h end
else for h=0,d-1 do local f,i=c,c+s-1;if ac then f,i=i,f end;ac=not ac;o[#o+1]=a+h;o[#o+1]=f;o[#o+1]=a+h;o[#o+1]=i end end
j(o);at({a,c,a+d-1,c,a+d-1,c+s-1,a,c+s-1})end
local function ak(a,c,d,s,aS)Z.hatch(a,c,a+d,c,a+d,c+s,a,c+s,aS or 3)end
local function aB(a,c,d,s,aS)Z.hatch(a,c,a,c+s,a+d,c+s,a+d,c,aS or 3)end
local function ai(a,c,p)local o,ac={},false
for h=-p,p do local k=x((p*p-h*h)^0.5+0.5);local f,i=a-k,a+k;if ac then f,i=i,f end;ac=not ac;o[#o+1]=f;o[#o+1]=c+h;o[#o+1]=i;o[#o+1]=c+h end
j(o);at({a-p,c-p,a+p,c-p,a+p,c+p,a-p,c+p})end
local function S(a,c,p)local o={};for h=0,10 do local f=h*math.pi/5;o[#o+1]=a+p*math.cos(f);o[#o+1]=c+p*math.sin(f)end;j(o)end
local function X(a,b,bX)ai(a,b-(bX and 15 or 20),2)if bX then v(a-2,b-12,5,7);j({a+2,b-6,a+7,b-6,a+7,b,a+8,b,a+8,b-7,a+2,b-7})
else v(a-2,b-17,5,9);j({a-2,b-8,a-2,b,a-1,b,a-1,b-8,a+2,b-8,a+2,b,a+1,b,a+1,b-8})end
end
local function bS(a,c,d,s)j({a+2,c+s-3,a+d*0.4,c+4,a+d*0.6,c+s-5,a+d*0.75,c+5,a+d-2,c+s-3});w(a,c,d,s)end
local function a3(a,c,d,s)j({a+d/2,c,a+d/2,c+s,a+d/2,c+s*0.4,a,c+s*0.4,a+d,c+s*0.4})
j({a+1,c,a+4,c+s*0.5,a+1,c+s,a+2,c,a+1,c+s});j({a+d-1,c,a+d-4,c+s*0.5,a+d-1,c+s,a+d-2,c,a+d-1,c+s})w(a,c,d,s);j({a-2,c+s+1,a+d+2,c+s+1})end
local function cm(a,c,u)j({a,c,a,c+u,a-5,c+u+5,a+5,c+u+5,a,c+u,a-3,c+u+4,a+3,c+u+4})end
local ae={}function ae.bed(a,d,n,b,r)local i=E(d-4,46)v(a+2,b-20,3,20);w(a+5,b-15,9,5);ak(a+15,b-14,i-18,8,3);w(a+5,b-14,i-6,9);v(a+i-2,b-12,2,12);j({a+5,b-4,a+i-2,b-4})if d>58 then w(a+d-12,b-11,10,11);j({a+d-7,b-11,a+d-7,b-16,a+d-11,b-16,a+d-9,b-22,a+d-5,b-22,a+d-3,b-16,a+d-7,b-16})end
a3(a+x(d/2)-7,n+6,15,17)end
function ae.kitchen(a,d,n,b,r,br)j({a+9,b-27,a+7,b-31,a+10,b-34,a+8,b-38})v(a+6,b-25,9,4);w(a+2,b-20,17,20);v(a+6,b-12,9,7);j({a+4,b-16,a+17,b-16})if br and d>50 then w(a+21,b-33,13,33);j({a+21,b-22,a+34,b-22});v(a+23,b-19,2,6);a,d=a+14,d-14 end
local k=a+24
if d>44 then j({k,b,k,b-13,k-2,b-13,a+d-3,b-13,a+d-3,b-14,k-2,b-14,k-2,b-13});j({a+d-6,b-13,a+d-6,b});S(k+7,b-17,2);w(k+13,b-19,4,5)end
local c=n+15
for h=0,2 do w(a+d-8-h*7,c-6-h%2*2,4,6+h%2*2)end
j({a+d-26,c,a+d-2,c,a+d-2,c+1,a+d-26,c+1})
end
function ae.living(a,d,n,b,r)if d>60 then
if g.year>=1955 then w(a+d-17,b-20,15,12);w(a+d-15,b-18,9,8);j({a+d-10,b-20,a+d-14,b-28,a+d-10,b-20,a+d-5,b-27})else w(a+d-16,b-20,14,12);aB(a+d-14,b-18,10,8,2)end
j({a+d-15,b-8,a+d-15,b,a+d-15,b-8,a+d-4,b-8,a+d-4,b})
end
X(a+16,b-2,true)local i=E(d-8,42)w(a+2,b-14,5,12);w(a+i-2,b-14,5,12);w(a+7,b-9,i-9,6);ak(a+8,b-19,i-11,9,5);w(a+7,b-20,i-9,12)j({a+4,b-2,a+4,b});j({a+i,b-2,a+i,b})bS(a+x(d/2)-10,n+8,20,13)end
function ae.books(a,d,n,b,r)
local i=d>52 and d-22 or d-4
if d>52 then X(a+d-11,b-1,true);w(a+d-17,b-10,12,9);j({a+d-18,b-10,a+d-18,b-22,a+d-15,b-22,a+d-15,b-10})end
local u=J(3,x((b-n-10)/13))for h=0,u-1 do
local c=b-2-h*13
local o,ac,k={},false,a+4
while k<a+i-2 do
local s=7+(k*7+h*5+r)%4
if(k+h)%11~=0 then for y=0,1 do local f,Q=c,c-s;if ac then f,Q=Q,f end;ac=not ac;o[#o+1]=k+y;o[#o+1]=f;o[#o+1]=k+y;o[#o+1]=Q end end
k=k+3
end
j(o);j({a+2,c+1,a+i,c+1})end
j({a+2,b,a+2,b-u*13,a+i,b-u*13,a+i,b,a+i-1,b,a+i-1,b-u*13})end
function ae.work(a,d,n,b,r)
local i=E(d-4,48)v(a+8,b-22,10,5);j({a+13,b-22,a+13,b-27,a+9,b-27,a+17,b-27});w(a+i-16,b-23,11,6)v(a+2,b-17,i,3);v(a+5,b-14,3,14);v(a+i-4,b-14,3,14);j({a+8,b-5,a+i-4,b-5})local c=n+10
j({a+6,c,a+20,c+4,a+20,c+9,a+18,c+7,a+16,c+8,a+14,c+6,a+12,c+7,a+10,c+5,a+8,c+5,a+6,c})
v(a+25,c,8,4);j({a+28,c+4,a+28,c+14,a+29,c+14,a+29,c+4});j({a+38,c,a+38,c+8,a+36,c+13,a+40,c+13,a+39,c+8,a+39,c})end
function ae.nursery(a,d,n,b,r)local i=E(d-16,36)for h=0,5 do local k=a+3+h*i/5;j({k,b-4,k,b-20})end
j({a+2,b-20,a+3+i,b-20,a+3+i,b,a+3+i,b-4,a+2,b-4,a+2,b,a+2,b-20});v(a+5,b-9,i-4,4)
w(a+d-9,b-7,7,7);w(a+d-8,b-14,6,6);ai(a+d-14,b-3,3)local m=a+x(i/2)j({m,n,m,n+8,m-12,n+10,m-12,n+15,m-14,n+18,m-10,n+18,m-12,n+15,m-12,n+10,m,n+8,m,n+17,m-2,n+20,m+2,n+20,m,n+17,m,n+8,m+12,n+10,m+12,n+15,m+10,n+18,m+14,n+18,m+12,n+15})
end
function ae.gym(a,d,n,b,r)local m=a+13
j({m,n,m,n+12});w(m-6,n+12,12,26);ak(m,n+13,6,24,2);X(a+29,b)if d>46 then local k=a+d-13;v(k-2,b-6,3,6);v(k+8,b-6,3,6);j({k,b-3,k+9,b-3})end
j({a+d-12,n+8,a+d-12,b-12,a+d-4,b-12,a+d-4,n+8,a+d-4,n+14,a+d-12,n+14,a+d-12,n+20,a+d-4,n+20,a+d-4,n+26,a+d-12,n+26})
end
function ae.office(a,d,n,b,r)local i=E(d-6,44)X(a+12,b-1,true);w(a+23,b-22,12,6);j({a+25,b-22,a+25,b-28,a+33,b-28,a+33,b-22})v(a+16,b-16,i-14,3);w(a+i-10,b-13,11,12);j({a+i-10,b-7,a+i+1,b-7});j({a+18,b-13,a+18,b})
bS(a+x(d/2)-13,n+7,26,15)end
function ae.rent(a,d,n,b,r)local i=E(d-14,36)v(a+2,b-16,2,16);w(a+4,b-13,7,4);w(a+4,b-11,i-4,6);ak(a+12,b-11,i-13,5,4);j({a+i,b-5,a+i,b})w(a+d-11,b-9,10,9);j({a+d-8,b-9,a+d-8,b-12,a+d-4,b-12,a+d-4,b-9})
if r%2==0 then X(a+d-6,b-10)end
a3(a+x(d/2)-8,n+6,15,16)end
function ae.dorm(a,d,n,b,r)local u=d>62 and 2 or 1
local i=u==2 and x((d-8)/2)or E(d-4,46)for h=0,u-1 do
local k=a+2+h*(i+4)for y=0,1 do
local c=b-6-y*20
w(k+3,c-7,7,4);w(k+2,c-4,i-4,5)
if(r+h+y)%3~=0 then ai(k+8,c-8,2);ak(k+12,c-9,i-17,6,2);j({k+11,c-4,k+12,c-9,k+i-5,c-8,k+i-3,c-4})end
end
v(k,b-36,2,36);v(k+i-2,b-36,2,36)end
end
function ae.shop(a,d,n,b,r)local i=E(d-6,40)X(a+i-8,b-10);w(a+8,b-24,10,3);j({a+13,b-21,a+13,b-17})
v(a+3,b-17,i,2);aB(a+4,b-14,i-2,14,5);w(a+4,b-15,i-2,15)for h=0,1 do
local c=n+13+h*12
for k=0,x((d-8)/8)-1 do local s=4+(k*3+h+r)%4;if(k+h)%3==0 then v(a+4+k*8,c-s,5,s)else w(a+4+k*8,c-s,5,s)end end
j({a+2,c,a+d-3,c,a+d-3,c+1,a+2,c+1})
end
end
function ae.plant(a,d,n,b,r)local m=a+16
S(m,b-22,10);S(m,b-22,4);for h=0,3 do local f=h*math.pi/4;j({m-10*math.cos(f),b-22-10*math.sin(f),m+10*math.cos(f),b-22+10*math.sin(f)})end
j({m-4,b-32,a+d-14,n+9,a+d-12,n+13,m+8,b-14});S(a+d-12,n+10,4)
w(a+4,b-12,24,12);ak(a+5,b-11,22,10,3)if d>42 then X(a+d-12,b)end
if d>60 then w(a+d-32,b-8,9,8);w(a+d-30,b-15,8,7)end
end
function ae.bath(a,d,n,b,r)j({a+9,b-25,a+9,n});j({a+11,b-25,a+11,n})for h=0,2 do ai(a+6+h*4,b-24-h%2*2,2)end
v(a+5,b-11,9,6);w(a+2,b-21,16,21)for h=0,2 do local k=a+22+h*7;j({k,b-32,k+3,b-36,k,b-40,k+3,b-44,k,b-48})end
local i=E(d-24,44)local k=a+d-i
X(k+i-12,b-23,true)v(k+x(i/2),b-23,i-x(i/2),3);v(k,b-11,i,3)j({k+i-2,b-20,k+i-2,b});j({k+x(i/2)+1,b-20,k+x(i/2)+1,b-11});j({k+2,b-8,k+2,b})
if d>52 then w(k+5,b-18,9,7);j({k+5,b-15,k+14,b-15});j({k+9,b-18,k+6,b-25,k+9,b-18,k+9,b-27,k+9,b-18,k+13,b-25})end
end
function ae.garage(a,d,n,b,r)local i=E(d-4,66)local f=a+2
ai(f+x(i*0.22),b-5,5);ai(f+x(i*0.78),b-5,5)j({f+i*0.34,b-17,f+i*0.4,b-25,f+i*0.68,b-25,f+i*0.76,b-17});j({f+i*0.54,b-25,f+i*0.54,b-8})
v(f+i-3,b-14,3,3);j({f+i*0.46,b-13,f+i*0.5,b-13})j({f,b-7,f,b-15,f+4,b-17,f+i*0.3,b-18,f+i*0.38,b-27,f+i*0.7,b-27,f+i*0.8,b-18,f+i,b-16,f+i,b-7,f,b-7})at({f,b-7,f,b-16,f+i*0.3,b-18,f+i*0.38,b-27,f+i*0.7,b-27,f+i*0.8,b-18,f+i,b-16,f+i,b-7})
S(a+8,n+11,6);S(a+8,n+11,3)local c=n+16
for h=0,2 do w(a+d-9-h*8,c-8,6,8)end
j({a+d-28,c,a+d-2,c,a+d-2,c+1,a+d-28,c+1})end
function ae.empty(a,d,n,b,r)j({a+d-14,b,a+d-9,b-34,a+d-8,b-34,a+d-3,b,a+d-8,b-34,a+d-6,b-14,a+d-12,b-14,a+d-10,b-24,a+d-7,b-24,a+d-5,b-6,a+d-13,b-6})
w(a+8,b-8,9,8);j({a+8,b-8,a+12,b-14,a+17,b-8})j({a,n+8,a+8,n,a,n+4,a+4,n,a,n+12,a+12,n})end
local A,bg=404,88
local aq
local function a0(s)local p=_.rooms(s)local Y=0
for F,e in ipairs(p)do Y=J(Y,#e)end
local ap=g.Market.hasYard(s)
local z=E(90,x(330/Y))local D=E(76,x((A-bg-(ap and 62 or 52))/#p))local L=240-x(Y*z/2)return p,Y,z,D,L,ap
end
local function cs(a,d,c,s,bc,cd)local ao=34
local f,i=a-9,a+d+9
local aG=E(x(d/2)-4,34)if cd>=3 and g.Home.lit then local o={};for k=0,3 do local cf,cg,p=a+d-18+k*8,c-ao-14-k*5,2+k;for h=0,5 do o[#o+1]=cf-p*math.cos(h*1.05);o[#o+1]=cg-p*math.sin(h*1.05)end end;j(o)end
w(a+d-27,c-ao-10,12,4);ak(a+d-21,c-ao-6,5,22,2);w(a+d-25,c-ao-6,8,24)S(a+x(d/2),c-15,6);j({a+x(d/2)-6,c-15,a+x(d/2)+6,c-15,a+x(d/2),c-15,a+x(d/2),c-21,a+x(d/2),c-9});at({a+x(d/2)-7,c-22,a+x(d/2)+7,c-22,a+x(d/2)+7,c-8,a+x(d/2)-7,c-8})
for h=0,4 do
local ay=c-3-h*7
local aN,bV=f+aG*(c-ay)/ao,i-aG*(c-ay)/ao
local o,k={aN,ay},aN+(h%2)*5
while k<bV-4 do o[#o+1]=k;o[#o+1]=ay;o[#o+1]=k;o[#o+1]=ay-4;o[#o+1]=k;o[#o+1]=ay;k=k+9 end
o[#o+1]=bV;o[#o+1]=ay
j(o)end
v(f-2,c-2,i-f+5,3)j({f,c,f+aG,c-ao,i-aG,c-ao,i,c});j({f+aG,c-ao-1,i-aG,c-ao-1})
at({f,c,f+aG,c-ao,i-aG,c-ao,i,c})end
local function bi(s,H)local p,Y,z,D,L,ap=a0(s)local aC=s.up or{}local br=g.modernTown(H)and g.year>=1950
Z.begin(0,84,479,424,1,0,0,A)Z.at(0,0)local bc=x((s.rentRate or 7)*13+(s.tp or 0)*7)
for e=#p,1,-1 do
local O=A-(e-1)*D
local G=O-D
for m,h in ipairs(p[e])do
local a=L+(m-1)*z
local r=bc+e*5+m*3
if aC.power then if h~='nursery'and h~='shop'and h~='books'then cm(a+x(z/2)+(h=='living'and 24 or h=='office'and 22 or 0),G+4,3)end end
if s.cond<5 then local k=a+8+r*7%(z-24);j({k,G+4,k+5,G+12,k+1,G+18,k+7,G+27,k+4,G+34});j({k+5,G+12,k+11,G+15})end
ae[h](a+5,z-9,G+4,O-5,r,br)if aC.stove and h~='kitchen'and h~='plant'and g.modernTown(H)and z>70 then ak(a+z-17,O-14,11,8,2);j({a+z-17,O-14,a+z-6,O-14,a+z-6,O-6,a+z-17,O-6,a+z-17,O-14})end
local o={}for k=0,x((z-8)/7)do local f=a+4+k*7;for F,N in ipairs({f,O-4,f+3,O-1,f+3,O-4})do o[#o+1]=N end end
j(o)v(a-(m==1 and 2 or 1),G,m==1 and 5 or 3,D)if m==#p[e]then v(a+z-2,G,5,D)end
v(a-2,O-1,z+5,3)if e==#p or m>#p[e+1]then v(a-2,G-1,z+5,4)end
at({a,G,a+z,G,a+z,O,a,O})end
local am=p[e+1]and#p[e+1]or 0
if e<#p and#p[e]>am then
local f,i=L+am*z+4,L+#p[e]*z
local o={}for k=0,x((i-f)/8)do local N=f+k*8;for F,d in ipairs({N,G-2,N,G-13,E(i,N+8),G-13,N,G-13,N,G-11,E(i,N+8),G-11,N,G-11,N,G-2})do o[#o+1]=d end end
j(o)end
end
local cw=A-#p*D
if ap then
_.lit=true
cs(L,#p[#p]*z,cw,0,bc,s.cond)if aC.garden then for h=0,11 do local a=70+h*31;j({a,A+14,a,A+9,a-4,A+6,a,A+9,a+4,A+6,a,A+9,a,A+5})end;j({60,A+15,420,A+15})end
if aC.garden then aW(60,0,46);aW(24,0,58)else aW(30,0,60);aW(54,0,40,true)end
aW(452,0,64,true);aW(430,0,44,true)if aC.power then j({400,A,400,A-150,402,A-150,402,A,402,A-142,390,A-142,413,A-142});j({413,A-142,440,A-132,479,A-136})end
j({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});j({396,108,401,104,406,108,411,104,416,108});j({424,118,428,115,432,118,436,115,440,118})
else
local c=A-D
for bO=0,4 do
local b=A-bO*D
for h=0,9 do
local a=8+h*47
if b-D>60 then
if(h*3+bO+bc)%4==0 then ak(a+12,b-D+14,24,D-34,3)end
j({a+24,b-20,a+24,b-D+14,a+24,b-D+26,a+12,b-D+26,a+36,b-D+26});j({a+12,b-D+14,a+36,b-D+14,a+36,b-20,a+12,b-20,a+12,b-D+14});j({a+9,b-19,a+39,b-19})
end
end
j({2,b,477,b});j({2,b-3,477,b-3})end
j({2,A,2,84});j({477,A,477,84})end
j({0,A+1,479,A+1});j({0,A+2,479,A+2})Z.hatch(0,A+4,479,A+4,470,A+18,-9,A+18,9)return Z.tidy(16)end
local function bp(s,H)
local n={H,s.cond,g.year,s.tp or 0,s.tenant and 1 or 0}for F,e in ipairs(_.rooms(s))do n[#n+1]=table.concat(e,',')end
for F,ad in ipairs(_.UP)do n[#n+1]=s.up and s.up[ad[1]]and'1'or'0'end
return table.concat(n,';')end
function B.facade(a,c,a2,ap)local aO=g.oy
c=c+aO;g.oy=0
local Y=0
for F,u in ipairs(a2)do Y=J(Y,u)end
local z,aL=E(20,x(80/Y)),E(18,x(46/#a2))if not ap then
g.box(a+8,c-62,68,62);for p=0,3 do for m=0,3 do if not(p==1 and m<#a2+Y-1)then g.box(a+15+m*15,c-56+p*15,8,9)else g.ink(a+15+m*15,c-56+p*15,8,9)end end end
g.oy=aO;return
end
local L=a+42-x(Y*z/2)for e,u in ipairs(a2)do
g.box(L,c-e*aL,u*z,aL+1)for m=1,u do if e==1 and m==1 then g.ink(L+x(z/2)-3,c-aL+5,6,aL-5)else g.ink(L+(m-1)*z+x(z/2)-3,c-e*aL+5,6,J(4,aL-10))end end
local am=a2[e+1]or 0
if u>am then
local f,i,ay=L+am*z-3,L+u*z+3,c-e*aL
local o,ac={},false
for h=0,am==0 and 12 or 2 do local aN,p=f+h,i-h;if aN>p then break end;if ac then aN,p=p,aN end;ac=not ac;o[#o+1]=aN;o[#o+1]=ay-h;o[#o+1]=p;o[#o+1]=ay-h end
if g.g.polyline then g.g:polyline(o)end
end
end
g.line(a,c,a+84,c)g.oy=aO
end
local function bb(a,c,bn)g.cut(a,c,36,36);g.box(a,c,36,36);g.box(a+1,c+1,34,34);g.ink(a+9,c+16,18,4);g.ink(a+16,c+9,4,18)g.hit(a,c,36,36,bn,'+')end
function B.screen(s,H)local p,Y,z,D,L,ap=a0(s)local o,n=g.person,I.Cities()[H]
if B.h~=s then B.h,B.f,B.c,B.up,B.pick,B.add=s,1,1,nil,false,nil end
B.f=aw(B.f,1,#p);B.c=aw(B.c,1,#p[B.f])g.header(g.Market.homeName(s),I.title(n)..l(' jİOC')..s.cond..l('/10 j+XK').._.total(s)..(ap and l('  12')or''))
local h=bp(s,H)if not aq or aq.k~=h then aq={k=h,out=bi(s,H)}end
local aO=g.oy
g.oy=0
Z.show(aq.out)for e,T in ipairs(p)do for m in ipairs(T)do
local a,c=L+(m-1)*z,A-e*D
if not B.up and not B.add and e==B.f and m==B.c then for k=3,5 do g.box(a+k,c+k,z-2*k,D-2*k)end end
g.hit(a,c,z,D,function()B.f,B.c,B.up,B.add,B.pick=e,m,nil,nil,false end,'room '..e..':'..m)end end
if ap then for e=1,#p+1 do if _.canAdd(s,e)then
local u=p[e]and#p[e]or 0
local a,c=L+u*z+(e==1 and 8 or x(z/2)-18),A-e*D+x(D/2)-18
if e==#p+1 then a,c=L-46>4 and L-46 or 6,J(88,A-#p*D-38)elseif e==1 then a=E(438,a)end
bb(a,c,function()B.add,B.up,B.pick=e,nil,false end)end end end
g.oy=aO
if B.pick then
local y=0
for F,C in ipairs(_.ROOMS)do if ap or not C[7]then
y=y+1
local a,c=8+(y-1)%2*234,412+x((y-1)/2)*39
g.btn(a,c,230,37,ab(C[2])..' Â· $'..C[3],function()if _.setRoom(s,B.f,B.c,C[1])then B.pick=false end end)end end
g.bottom(g.go('estate'));return
end
local u=0
for F,ad in ipairs(_.UP)do
if ap or ad[1]~='garden'then
local a,c=8+u%4*117,412+x(u/4)*40
local ck=s.up and s.up[ad[1]]local bR=({stove=l('Ğ¢'),garden=l('÷'),furn=l('Ğœ'),power=l('÷'),pipes=l('ö')})[ad[1]]g.box(a,c,113,37);if B.up==ad[1]then g.box(a+1,c+1,111,35);g.box(a+2,c+2,109,33)end
g.text(a+4,c+8,bR..(ck and' â—'or' $'..ad[3]),105,17,true)g.hit(a,c,113,37,function()B.up,B.add=ad[1],nil end,bR)u=u+1
end
end
local c=u>4 and 498 or 460
if B.add and _.canAdd(s,B.add)then
local m=_.addCost(H,B.add)g.bold(16,c,B.add==#p+1 and l('ù Ñ')or B.add==1 and l('ÀiDFñç')or l('ı+PB[ÑëC')..B.add,448,21)
g.wrap(l('ş+ D=K[Yq+PqÛGE12HĞ§ÈÃ=~VGæSCM+.'),c+27,444,21,2)g.btn(8,c+76,464,56,l('ÀİFŞ+Pqj')..g.dollars(m),function()
local e=B.add
if _.addRoom(s,H,e)then B.f,B.c,B.add=e,#s.r[e],nil end
end)elseif B.up then
local ad
for F,Q in ipairs(_.UP)do if Q[1]==B.up then ad=Q end end
g.bold(16,c,_.upName(ad,H),448,21)g.wrap(g.upper(ab(ad[4]))..(ad[5]and g.year<ad[5]and l('HÀSáé')..ad[5]..l(' ')or'')..'.',c+27,444,21,2)
if s.up and s.up[ad[1]]then g.text(16,c+90,l('Ğ£ .'),448,19)else g.btn(8,c+76,464,56,l('ÀFzAj$')..ad[3],function()_.buildKey(ad[1])end)end
else
local M=p[B.f][B.c]local C
for F,Q in ipairs(_.ROOMS)do if Q[1]==M then C=Q end end
g.bold(16,c,_.roomName(M)..(#p>1 and l(' Â· Ñ ')..B.f or''),448,21)g.wrap(C and g.upper(ab(C[4]))..'.'or l('Ğ“WCDedAsErJyHĞ SGÈÊIV.'),c+27,444,21,2)
local bN=M=='work'and not s.tenant and s==b4.ownedHome[H]g.btn(8,c+76,bN and 228 or 464,56,C and l('÷OIXXO')or l('Ğ§ÈÊIV?'),function()B.pick=true end)if bN then g.btn(244,c+76,228,56,l('öN BJ@~j3 '),_.evening)end
local bP=_.roomIncome(s,n)g.text(16,c+142,bP>0 and l('ı+PdMãÎ~ìUáK$')..bP..l('é=Åõ.')or ap and l('Ğ— +  :  .')or l('ıhqJŞQ&BDU~Ùs.'),448,17)
end
g.bottom(g.go('estate'))end
B.pen={frame=w,solid=v,shade=ak,rows=aB,ball=ai,ring=S,person=X,window=a3,plus=bb,DRAW=ae}P.reg('house',{reset=function()aq=nil;B.h=nil end})
end
do
local g=P.V
local B,R,az,Z=g.House,g.Biz,g.Works,g.Iso
if not(B and R and az)then return end
local x,E,J,aa,aw=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local aX=math.ceil
local l=g.L
local I,cb=g.World,g.Town
local function ab(N)return l(N[1],N[2])end
local q={f=1,c=1}g.Plant=q
local an=B.pen
local w,v,ak,aB,ai,S,X,a3,bb=an.frame,an.solid,an.shade,an.rows,an.ball,an.ring,an.person,an.window,an.plus
local j,at=Z.path,Z.mark
local bH,bA=6,4
local bF={2,12,6,12,12,[9]=12}function q.limit(e)return bF[e.fmt]or 0 end
function q.has(e)return e~=nil and not e.illegal and bF[e.fmt]~=nil end
local b0={{'store',{'÷'},{'oçñ-5%'},{'oçñC[5%GSõïh'},0.10},
{'office',{'ı'},{'MéÅ'},{'× MNIJ@õK[BøB*AzI@ÅZ ÛGSõï'},0.12},{'canteen',{'÷'},{' +6%, '},{'õAJ@õK[6% Ghi~ADt[VIe'},0.10},
{'fix',{'Ğ '},{'URÏCæ'},{'upZOCXhVáRÏCse='},0.12},{'power',{'÷'},{' '},{'oY fDÁGyBÃêC=KV'},0.16},
{'lab',{'ı'},{'ø +$1'},{'Å^]C[$1GSõïh'},0.18},{'dock',{'ú'},{'İñ-50%'},{'İñÏCGMçPQ~[5% Û'},0.12},
{'show',{'ö'},{' +8%'},{'MçPQ~[8% ÛGSõï'},0.10},}local b3,b6={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local a4={{'bread',{'Ğ¥  '},'loaf',0.10,0,1.15,1},{'meat',{'Ğœ  '},'sausage',0.14,1,1.05,1},{'fruit',{'úÏÿAAÑ„É'},'apple',0.08,0,1.05,1},{'wear',{'ú'},'coat',0.16,2,0.9,1},
{'shoes',{'ú  '},'boot',0.16,2,0.85,1},{'ware',{'ÀÙÎGZÜ'},'pot',0.12,1,0.95,1},{'toys',{'Ğ˜ÉAAO'},'ball',0.12,1,0.85,2},{'beauty',{'şAALN'},'bottle',0.16,3,0.75,2},
{'furn',{'Ğœ'},'chair',0.22,4,0.65,2},{'tech',{'ßEAOT'},'radio',0.28,5,0.7,2,1925},{'jewel',{'Ğ§dAW@'},'watch',0.34,7,0.5,3},{'cafe',{'Ğ‘Ñ„'},'cup',0.14,1,1,1},
}local b5={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local ag,aI={},{}for F,C in ipairs(a4)do ag[C[1]]=C end
for F,C in ipairs(b0)do aI[C[1]]=C end
local aJ={a=1,b=2,c=3}
local b2={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local b7={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local bC={{{'Ğ“píAXZL'},{'Ğ¢TÄCDä'},{'Ğ¢ÄCDä'},{'Ğ›O^ÓMä'}},
{{'Ğ ÄCDä'},{'ĞœOÊäCDä'},{'Ğ£pÄCDä'},{'Ğ¢Tøä~yN'}},{{'öNDAA*'},{'À'},{'÷WÄCDä'},{'Ğ›O^JF'}},
{{'ÀAAèÄ'},{'ÀFÖC@'},{'ĞœsÄCèÄ'},{'Ğ›O^FÔh'}},{{'÷Wdpä'},{'ùÓ@ÄCDä'},{'÷edåU~pä'},{'÷]Ä~yN'}},
}local b8={{'À'},{'öSidAT'},{'÷ÓuîhO'}}function q.gears(e)return R.retail(e)and b7 or b2 end
function q.gearName(e,u)return ab((R.retail(e)and b8 or bC[e.prof or 1]or bC[1])[u])end
local function au(r)local h,b=r:match('^(%a+)(%d*)$');return h,tonumber(b)or 1 end
q.split=au
function q.works(h)return aJ[h]~=nil or ag[h]~=nil end
function q.name(e,h)if h=='empty'then return l('ÀDCMÿO')end
if aJ[h]then local i=R.branchDef(e.prof or 1);return(g.ru and i[6]or i[7])[aJ[h]]end
return ab((ag[h]or aI[h])[2])end
local b9={'ware','wear','furn','bread','tech'}local function bt(e)return R.FORMATS[e.fmt][4]end
function q.rooms(e)if e.r then return e.r end
local u,p=aw(e.level or 1,1,5),{{}}if e.fmt==9 then p={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif R.retail(e)then
local aY=b9[e.prof or 1]if aY=='tech'and g.year<1925 or e.fmt==1 and aY=='furn'then aY='ware'end
p[1][1]=aY.. 1
for F,C in ipairs(a4)do if#p[1]<u and C[1]~=aY and C[7]==1 then p[1][#p[1]+1]=C[1].. 1 end end
else for h=1,u do p[1][h]=({'a','b','c','a','b'})[h].. 1 end end
e.r=p
if not R.retail(e)then e.ext=e.ext or u-1 end
q.sync(e)return p
end
function q.total(e)local u=0;for F,p in ipairs(q.rooms(e))do u=u+#p end;return u end
function q.sync(e)local u=0
for F,p in ipairs(e.r)do for F,r in ipairs(p)do if q.works(au(r))then u=u+1 end end end
e.level=J(1,u);e.st=nil
end
function q.stats(e)local p=q.rooms(e)local n=I.Cities()[e.cid]local bk=n and n.class or 1
if e.st and e.st.y==g.year and e.st.cl==bk then return e.st end
local C,bB=R.FORMATS[e.fmt],q.gears(e)local r={y=g.year,cl=bk,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local aQ,bh={},{}for F,T in ipairs(p)do for F,Q in ipairs(T)do
local h,b=au(Q)r.total=r.total+1
if q.works(h)then
local k,aT=bB[b]or bB[1],ag[h]r.n=r.n+1
aQ[h]=(aQ[h]or 0)+1
if aQ[h]==1 then r.kinds=r.kinds+1 end
local bj=C[5]*C[6]*k[2]r.slots=r.slots+J(1,aX(C[5]*k[1]))
r.cap=r.cap+bj
local by=bj*k[4]*J(0.35,1-0.09*(r.n-1))*(aQ[h]>1 and(aT and 0.6 or 0.9)or 1)if aT then by=by*aT[6]*(bk<aT[7]and 0.5 or 1)end
r.dem=r.dem+by
r.val=r.val+bj*(k[3]+(aT and aT[5]or 0))r.wear=r.wear+k[5]else bh[h]=(bh[h]or 0)+1 end
end end
local function f(h,a1)return E(bh[h]or 0,a1)end
r.val=aa(r.val/J(1,r.cap))+(R.retail(e)and 0 or(r.kinds-1))+f('lab',2)r.dem=r.dem*(1+0.08*f('show',2)+0.05*f('dock',1))r.work=1+0.06*f('canteen',1)r.calm=1-0.33*f('canteen',1)r.wear=r.wear/J(1,r.n)*(f('fix',1)>0 and 0.5 or 1)
r.raw=1-0.05*f('store',2)r.del=f('dock',1)>0 and 0.5 or 1
r.power=f('power',1)>0
r.order=2*f('office',2)r.teams=R.retail(e)and aX(r.n/3)or r.n
r.keep=J(0,r.total-1)*J(1,aa(C[11]*0.25))e.st=r
return r
end
function q.line(e)local ax,aQ={},{}for F,T in ipairs(q.rooms(e))do for F,Q in ipairs(T)do local h=au(Q);if q.works(h)and not aQ[h]then aQ[h]=true;ax[#ax+1]=q.name(e,h)end end end
return table.concat(ax,', ')end
local function bu(e)return g.person.cash+J(0,e.cash)end
local function bY(e,u,bn)if bu(e)<u then g.err=l('ù ')..g.dollars(u)..l('éTCAyQCz.');return false end
return P.tx(function()R.payFrom(e,u);bn();q.sync(e);return true end)end
local function ct(e,h)if aJ[h]then return 0.10+0.05*aJ[h]end
return ag[h]and ag[h][4]or aI[h][5]end
function q.roomCost(e,h)return J(6,aa(bt(e)*ct(e,h)))end
function q.gearCost(e,b)return J(5,aa(bt(e)*q.gears(e)[b][6]))end
function q.setRoom(e,f,m,h)local T=q.rooms(e)[f]if not T or not T[m]or not(q.works(h)or aI[h])then return false end
local be=au(T[m])if be==h then return false end
if ag[h]and ag[h][8]and g.year<ag[h][8]then g.err=l('Ğ¢yEÿÁ fËÎõHÀYSCE')..ag[h][8]..l(' .');return false end
if q.works(be)and not q.works(h)and q.stats(e).n<=1 then g.err=l('Ğ­ÈMs=CzGCÅEoJPhV.');return false end
return bY(e,q.roomCost(e,h),function()T[m]=q.works(h)and h.. 1 or h end)
end
function q.setGear(e,f,m,b)local T=q.rooms(e)[f]local h,be=au(T and T[m]or'empty')local k=q.gears(e)[b]if not q.works(h)or not k or be==b then return false end
if g.year<k[7]then g.err=l('Ğ¢yEupZO^ÿÁ VHÀYSCE')..k[7]..l(' .');return false end
return bY(e,q.gearCost(e,b),function()T[m]=h..b;e.cond=E(10,e.cond+1)g.log(l('ş'),e.name..': '..g.lower(q.gearName(e,b))..', '..g.lower(q.name(e,h))..'.')end)end
function q.canAdd(e,f)local p=q.rooms(e)if q.total(e)>=q.limit(e)or e.b then return false end
if f==#p+1 then return f<=bA and q.limit(e)>2 end
return p[f]~=nil and#p[f]<(f==1 and bH or#p[f-1])end
function q.job(e,f)local u=q.total(e)local m=aa(bt(e)*0.36*(1+0.12*(u-1))*(f>1 and 1.15 or 1))local i=e.b
if i then return{cid=e.cid,i=2000+e.id,a='sec',fid=e.id,fl=i.fl,mw=J(1,aX(i.mw)),mat=0}end
return{cid=e.cid,i=2000+e.id,a='sec',fid=e.id,fl=f,mw=J(3,aa(m*0.5/az.wage(e.cid))),mat=aa(m*0.3)}end
function q.begin(aA,af)local e=az.firm(aA.fid)if not e or not e.b and not q.canAdd(e,aA.fl)then return false end
local aF=af.crew and aA.mat or af.first
if bu(e)<aF then return false,l('ù ')..g.dollars(aF)..'.'end
if af.crew and af.crew>(e.workers or 0)-az.away(e)then return false,l('÷uYÄ J V.')end
return P.tx(function()R.payFrom(e,aF)
local aU={k='shop',f=e.id,fl=aA.fl,mw=aA.mw}if af.crew then aU.cw={f=e.id,n=af.crew};aU.w=az.crewWeeks(aA.mw,af.crew)else local bU=af.price-af.first;aU.w=af.weeks;aU.ct={n=ab(af.name),p=af.n,r=bU,q=aX(bU/af.weeks),d=af.late,s=af.scam,e=af.early,t=af.weeks}end
e.b=aU
g.log(l('÷'),e.name..l('&XPBìDFTG=Å&')..aU.w..'.')return true
end)end
local function bT(e,f,cx)local p=q.rooms(e)if f>1 and(not p[f-1]or#(p[f]or{})>=#p[f-1])then f=1 end
p[f]=p[f]or{}
p[f][#p[f]+1]=cx
q.sync(e)end
function q.grow(e)local p=q.rooms(e)if q.total(e)>=q.limit(e)then return false end
local a_={}for F,T in ipairs(p)do for F,Q in ipairs(T)do a_[au(Q)]=true end end
local h=not a_.a and'a'or not a_.b and'b'or not a_.c and'c'or'a'
if R.retail(e)then h='bread';for F,C in ipairs(a4)do if not a_[C[1]]and C[7]==1 then h=C[1];break end end end
for f=1,bA do if f==#p+1 or p[f]and#p[f]<(f==1 and bH or#p[f-1])then bT(e,f,h.. 1);return true end end
end
function q.shrink(e)local p=q.rooms(e)if q.total(e)<2 then return end
local aV=p[#p]local h=au(aV[#aV])if q.works(h)and q.stats(e).n<=1 then return end
table.remove(aV);if#aV==0 then p[#p]=nil end
q.sync(e)end
local function bz(F,aH)for F,e in ipairs(R.firms)do
if e.b and e.cond>0 and az.tick(e.cid,e.b,aH)then
bT(e,e.b.fl,'empty');e.b=nil
e.lastEvent=l('ÀiDFñ@ZHĞ SGÈÃ=~V.')g.log(l('÷'),e.name..l('&ìDFñ@Z.'))if aH and not aH.stopReason then aH.stopReason=e.name..l('&ìDFñ@Z.')end
end
end
end
local K={}function K.loaf(a,c)j({a,c,a,c-4,a+2,c-7,a+8,c-7,a+10,c-4,a+10,c,a,c});j({a+3,c-6,a+4,c-3});j({a+6,c-6,a+7,c-3})end
function K.sausage(a,c)for h=0,1 do v(a+1+h*5,c-9,3,8)end;j({a,c-11,a+10,c-11})end
function K.apple(a,c)ai(a+4,c-3,3);j({a+4,c-6,a+6,c-9})end
function K.coat(a,c)j({a+3,c-10,a+7,c-10,a+10,c-6,a+8,c-5,a+8,c,a+2,c,a+2,c-5,a,c-6,a+3,c-10});j({a+5,c-10,a+5,c})end
function K.boot(a,c)v(a+1,c-9,4,7);v(a+1,c-3,9,3)end
function K.pot(a,c)v(a+1,c-6,8,6);j({a-1,c-5,a+11,c-5});j({a+1,c-8,a+8,c-8,a+5,c-8,a+5,c-10})end
function K.ball(a,c)S(a+5,c-5,4);j({a+1,c-5,a+9,c-5})end
function K.bottle(a,c)for h=0,1 do w(a+h*6,c-6,4,6);j({a+2+h*6,c-6,a+2+h*6,c-10})end end
function K.chair(a,c)j({a+1,c,a+1,c-10,a+2,c-10,a+2,c-5,a+8,c-5,a+8,c,a+7,c,a+7,c-4,a+2,c-4,a+2,c})end
function K.radio(a,c)w(a,c-8,11,8);S(a+4,c-4,2);j({a+8,c-6,a+8,c-2})end
function K.watch(a,c)S(a+5,c-5,5);j({a+5,c-8,a+5,c-5,a+7,c-4})end
function K.cup(a,c)w(a+1,c-5,6,5);j({a+7,c-4,a+9,c-4,a+9,c-1,a+7,c-1});j({a+3,c-7,a+4,c-10})end
function K.radiator(a,c)for h=0,3 do j({a+h*3,c,a+h*3,c-9,a+h*3+1,c-9,a+h*3+1,c})end;j({a,c-8,a+10,c-8});j({a,c-2,a+10,c-2})end
function K.tool(a,c)v(a,c-10,9,4);v(a+3,c-6,2,6)end
function K.roll(a,c)S(a+3,c-4,4);j({a+3,c-8,a+10,c-8,a+10,c,a+3,c})end
function K.crate(a,c)w(a,c-9,10,9);j({a,c-9,a+10,c});j({a,c,a+10,c-9})end
function K.can(a,c)for h=0,1 do w(a+h*6,c-8,5,8);v(a+h*6,c-6,5,3)end end
function K.battery(a,c)w(a,c-7,10,7);v(a+1,c-9,3,2);v(a+7,c-9,3,2);j({a,c-4,a+10,c-4})end
function K.wheel(a,c)S(a+5,c-5,5);ai(a+5,c-5,1)end
local function bw(a,d,c,as,u,cu)local aS=14
u=E(u or 9,x((d-6)/aS))local f=a+d-u*aS
for h=0,u-1 do if(h+(cu or 1))%4~=0 then K[as](f+h*aS,c-1)end end
j({f-2,c,a+d-2,c});j({f-2,c+1,a+d-2,c+1})
end
local aK={}aK[1]={function(a,d,n,b)j({a+6,b-28,a+10,n,a+18,n,a+22,b-28,a+6,b-28});w(a+4,b-14,20,14);aB(a+5,b-13,18,12,4)j({a+8,b-14,a+11,b-21,a+13,b-16,a+16,b-23,a+20,b-14})local k=a+E(d-18,44);v(k-2,b-14,16,3);v(k+2,b-11,7,5);v(k-1,b-6,13,6);X(k-10,b)
end,function(a,d,n,b)local i=E(d-18,40)w(a+3,b-34,i,34);for h=1,x(i/5)-1 do j({a+3+h*5,b-32,a+3+h*5,b-13})end
v(a+1,b-35,i+4,3);v(a+1,b-14,i+4,4);ak(a+4,b-24,i-2,10,2);X(a+i+11,b-1,true)end,function(a,d,n,b)local i=E(d-14,44)
v(a+2,b-16,i,3);j({a+5,b-13,a+5,b,a+8,b-13});j({a+i-2,b-13,a+i-2,b,a+i-5,b-13})w(a-1+6,b-21,i-2,4);j({a+22,b-21,a+32,b-33,a+37,b-30,a+28,b-21,a+26,b-23});X(a+i+7,b)end,function(a,d,n,b)j({a+2,b,a+2,b-22,a+6,b-29,a+15,b-32,a+24,b-29,a+28,b-22,a+28,b,a+2,b});j({a+9,b-6,a+9,b-15,a+15,b-19,a+21,b-15,a+21,b-6,a+9,b-6});ak(a+10,b-14,10,7,2)
j({a+13,b-32,a+13,n});j({a+17,b-32,a+17,n})if d>56 then local k=a+d-20;j({k,b,k-2,b-8,k,b-17,k+14,b-17,k+16,b-8,k+14,b,k,b});j({k-1,b-5,k+15,b-5});j({k-1,b-12,k+15,b-12})end
X(a+35,b)end,function(a,d,n,b)local i=E(d-6,54)v(a+3,b-15,i,3);j({a+6,b-12,a+6,b});j({a+i,b-12,a+i,b})
for h=0,2 do S(a+22+h*5,b-20,4)end
j({a+i-6,b-15,a+i-6,b-28,a+i-14,b-32,a+i-18,b-26,a+i-11,b-26,a+i-14,b-32});X(a+12,b-1,true)end,}aK[2]=function(a,d,n,b,i)local k=a+E(d-12,46)v(a+2,n+5,d-6,2);S(a+14,n+6,6);S(a+14,b-20,6)j({a+8,n+6,a+8,b-20});j({a+20,n+6,a+20,b-20})
v(a+5,b-13,40,4);v(a+7,b-9,5,9);v(a+37,b-9,5,9)w(a+8,b-26,13,13)if i==2 then for h=0,4 do j({a+24+h*4,b-13,a+24+h*4,b-25})end;j({a+22,b-25,a+42,b-25})elseif i==3 then S(a+32,b-15,8);for h=0,5 do local f=h*1.05;j({a+32+8*math.cos(f),b-15+8*math.sin(f),a+32+10*math.cos(f+0.3),b-15+10*math.sin(f+0.3)})end
elseif i==4 then j({a+24,b-13,a+24,b-25,a+28,b-30,a+38,b-30,a+42,b-25,a+42,b-13});S(a+33,b-21,3);j({a+33,b-30,a+33,b-36,a+37,b-36})else v(a+21,b-21,12,2);w(a+33,b-24,8,11)end
if d>58 then X(a+d-9,b)end
end
aK[3]=function(a,d,n,b,i)
local m=a+10
v(m-3,b-38,6,34);v(m-7,b-4,26,4);w(m+3,b-37,15,10);v(m+9,b-27,3,7);v(m+2,b-15,18,3);S(m+22,b-32,4)if i==2 then aB(m+4,b-36,13,8,2)elseif i==4 then S(m+11,b-18,5)else v(m+7,b-19,8,4)end
if d>50 then X(m+32,b-1,true)end
if d>70 then w(a+d-14,b-22,12,22);j({a+d-14,b-15,a+d-2,b-15});j({a+d-14,b-8,a+d-2,b-8})end
end
aK[4]=function(a,d,n,b,i,as)v(a+2,b-14,d-5,2);v(a+2,b-7,d-5,2)for h=0,x((d-8)/9)-1 do S(a+7+h*9,b-9,2)end
j({a+6,b-5,a+6,b});j({a+d-8,b-5,a+d-8,b})
for h=0,x((d-26)/17)do K[as](a+4+h*17,b-15)end
local k=a+d-12
w(k-4,n+6,12,8);j({k+2,n+14,k+2,n+22,k-5,b-26,k-8,b-22,k-5,b-26,k-1,b-23})end
local a6={}a6[1]=function(a,d,n,b,as)local i=E(d-6,46)X(a+i-8,b-10);w(a+7,b-23,9,3);j({a+12,b-20,a+12,b-17})
v(a+3,b-17,i,2);aB(a+4,b-14,i-2,14,5);w(a+4,b-15,i-2,15)end
a6[2]=function(a,d,n,b,as)local i=E(d-5,62)X(a+i-5,b-10);w(a+i-22,b-25,10,8);j({a+i-22,b-25,a+i-19,b-29,a+i-12,b-29,a+i-12,b-25})w(a+3,b-17,i,17);j({a+3,b-4,a+3+i,b-4})
for h=0,x((i-6)/15)-1 do K[as](a+7+h*15,b-5)end
end
a6[3]=function(a,d,n,b,as)local i=d-22
for y=0,1 do for h=0,x(i/14)-1 do K[as](a+5+h*14,b-4-y*15)end;j({a+3,b-3-y*15,a+3+i,b-3-y*15})end
j({a+2,b,a+2,b-32,a+4+i,b-32,a+4+i,b})X(a+d-7,b);j({a+d-17,b-11,a+d-15,b-4,a+d-11,b-4,a+d-10,b-11,a+d-17,b-11})
end
local av={}function av.store(a,d,n,b,r)for y=0,2 do for h=0,x((d-6)/13)-1 do if(h*2+y+r)%5~=0 and not(y==2 and h%2==1)then w(a+3+h*13,b-12-y*13,12,12);j({a+3+h*13,b-7-y*13,a+15+h*13,b-7-y*13})end end end
end
av.office=an.DRAW.office
function av.canteen(a,d,n,b,r)
for h=0,d>60 and 1 or 0 do local k=a+6+h*34;X(k,b-1,true);v(k+9,b-13,14,2);j({k+16,b-11,k+16,b});K.cup(k+11,b-14)end
j({a+d-12,b-20,a+d-3,b-20});a3(a+x(d/2)-8,n+6,16,14)end
function av.fix(a,d,n,b,r)an.DRAW.work(a,d,n,b,r);if d>58 then X(a+d-7,b)end
end
function av.power(a,d,n,b,r)local m=a+18
S(m,b-18,15);S(m,b-18,12);ai(m,b-18,2)for h=0,2 do local f=h*1.05;j({m-12*math.cos(f),b-18-12*math.sin(f),m+12*math.cos(f),b-18+12*math.sin(f)})end
j({m,b-18,a+d-22,b-16});w(a+d-24,b-23,20,14);v(a+d-26,b-9,24,9);j({a+d-8,b-23,a+d-8,n});j({a+d-12,b-23,a+d-12,n})
end
function av.lab(a,d,n,b,r)for h=0,d>62 and 1 or 0 do local k=a+4+h*36;j({k+12,b,k+17,b-14,k+22,b});j({k+8,b-12,k+24,b-32,k+28,b-28,k+12,b-8,k+8,b-12});j({k+14,b-16,k+22,b-26,k+23,b-21});X(k+3,b)end
end
function av.dock(a,d,n,b,r)w(a+d-34,b-40,32,40);aB(a+d-33,b-39,30,13,4)
K.crate(a+d-29,b-1);K.crate(a+d-17,b-1);K.crate(a+d-23,b-11);X(a+d-44,b)if d>62 then K.crate(a+4,b-1);K.crate(a+4,b-11)end
end
function av.show(a,d,n,b,r)w(a+3,n+8,d-8,b-n-16);j({a+8,n+30,a+22,n+12});j({a+13,n+32,a+27,n+14})
K.coat(a+14,b-12);ai(a+19,b-25,2);j({a+19,b-12,a+19,b-9});K.chair(a+d-26,b-9);j({a+3,b-9,a+d-5,b-9})j({a+d-12,n+8,a+d-12,n+14,a+d-16,n+18,a+d-8,n+18,a+d-12,n+14})end
av.empty=an.DRAW.empty
local A,bg=404,88
local aq
local function a0(e)
local p=q.rooms(e)local Y=0
for F,T in ipairs(p)do Y=J(Y,#T)end
local z=E(90,x(336/Y))local D=E(76,x((A-bg-54)/#p))return p,Y,z,D,240-x(Y*z/2)end
local function aV(e,a,d,c,cr)if cr then
local u=J(1,aa(d/45))
local r=d/u
local s=a+d-20
v(s,c-60,11,60);v(s-2,c-62,15,3)if e.cond>0 and not e.conserved then for h=0,2 do S(s+10+h*9,c-66-h*5,4+h)end end
at({s-2,c-62,s+13,c-62,s+13,c,s-2,c})for h=0,u-1 do
local f=a+h*r
j({f,c,f,c-22,f+r,c,f,c});for k=1,3 do j({f+3,c-3-k*4,f+r*(1-(3+k*4)/22)-3,c-3-k*4})end
j({f+1,c-22,f+1,c});at({f,c,f,c-22,f+r,c})end
v(a-4,c-2,d+8,4)else
local i=E(d+6,150)local f=a+x((d-i)/2)w(f,c-30,i,20);w(f+2,c-28,i-4,16);j({f+10,c-10,f+10,c-4});j({f+i-10,c-10,f+i-10,c-4})v(a-5,c-4,d+10,5);j({a-2,c-7,a+d+2,c-7})
end
end
local function bi(e)local p,Y,z,D,L=a0(e)local aR=R.retail(e)Z.begin(0,84,479,424,1,0,0,A)Z.at(0,0)for f=#p,1,-1 do
local O=A-(f-1)*D
local G=O-D
for m,Q in ipairs(p[f])do
local a,h,u=L+(m-1)*z,au(Q)local r=e.id*3+f*5+m*3
local aE,d,n,b=a+5,z-9,G+4,O-5
if e.cond<5 then local k=a+8+r*7%(z-24);j({k,G+4,k+5,G+12,k+1,G+18,k+7,G+27})end
if aJ[h]then
local as=b5[e.prof or 1][aJ[h]]if u==1 then aK[1][e.prof or 1](aE,d,n,b)elseif u==4 then aK[4](aE,d,n,b,e.prof,as)else aK[u](aE,d,n,b,e.prof)end
if D>60 then bw(aE+d-(u==4 and 30 or 44),u==4 and 14 or 44,n+18,as,u==4 and 0 or 3,0)end
elseif ag[h]then
a6[u](aE,d,n,b,ag[h][3])if u<3 then if D>58 then bw(aE,d,n+14,ag[h][3],9,r);end;bw(aE,d,n+(D>58 and 29 or 14),ag[h][3],9,r+2)end
else av[h](aE,d,n,b,r)end
if not aR then j({a+4,O-4,a+z-4,O-4})else local o={};for k=0,x((z-8)/8)do local N=a+4+k*8;for F,cB in ipairs({N,O-4,N,O-1,N,O-4})do o[#o+1]=cB end end;j(o)end
v(a-(m==1 and 2 or 1),G,m==1 and 5 or 3,D)if m==#p[f]then v(a+z-2,G,5,D)end
v(a-2,O-1,z+5,3)if f==#p or m>#p[f+1]then v(a-2,G-1,z+5,4)end
at({a,G,a+z,G,a+z,O,a,O})end
local am=p[f+1]and#p[f+1]or 0
if f<#p and#p[f]>am then local o,i=L+am*z+4,L+#p[f]*z;j({o,G-9,i,G-9,i,G-2});j({o,G-5,i,G-5})end
end
aV(e,L,#p[#p]*z,A-#p*D,not aR)if e.b then
local u=e.b.fl
local a=L+#(p[u]or{})*z+6
local c=A-(u-1)*D
if a+46<478 then j({a,c,a,c-56});j({a+40,c,a+40,c-56});for h=1,3 do j({a-3,c-h*17,a+43,c-h*17})end;j({a,c,a+40,c-17,a,c-34,a+40,c-51});v(a+8,c-22,16,4)end
end
j({14,A,14,A-62,24,A-66,24,A-62})Z.tree(466,0,52)if L>70 then if aR then Z.tree(44,0,46,true)else local b=A;ai(28,b-4,4);ai(58,b-4,4);w(38,b-26,28,18);aB(39,b-25,26,16,6);j({20,b-5,20,b-14,25,b-22,37,b-22,37,b-5,20,b-5})end end
j({0,A+1,479,A+1});j({0,A+2,479,A+2})Z.hatch(0,A+4,479,A+4,470,A+18,-9,A+18,9)return Z.tidy(16)end
local function bp(e)local n={e.id,e.cond<5 and 1 or 0,e.conserved and 1 or 0,g.year,e.b and e.b.fl or 0}for F,T in ipairs(q.rooms(e))do n[#n+1]=table.concat(T,',')end
return table.concat(n,';')end
function q.open(e)q.h=nil;for u,Q in ipairs(R.firms)do if Q==e then R.selIdx=u end end;g.err=nil;g.screen='plant'end
local function bW()local e=R.firms[R.selIdx];return q.has(e)and e or nil end
local function bv()local e=bW()
if not e then g.screen='business';return end
local p,Y,z,D,L=a0(e)if q.h~=e.id then q.h,q.f,q.c,q.add=e.id,1,1,nil end
q.f=aw(q.f,1,#p);q.c=aw(q.c,1,#p[q.f])local aR=R.retail(e)g.header(e.name,I.title(I.Cities()[e.cid])..l(' jMÿO~')..q.total(e)..l('  ')..q.limit(e)..l(' jupZOC')..e.cond..'/10')
local h=bp(e)if not aq or aq.k~=h then aq={k=h,out=bi(e)}end
local aO=g.oy
g.oy=0
Z.show(aq.out)if aR then g.bold(L+x(#p[#p]*z/2)-73,A-#p*D-29,e.fmt==9 and l('Ğ£ùĞ˜öĞ•Ğ ĞœĞĞ“')or l('ĞœĞĞ“ĞĞ—Ğ˜ù'),146,15,true)end
for f,T in ipairs(p)do for m in ipairs(T)do
local a,c=L+(m-1)*z,A-f*D
if not q.add and f==q.f and m==q.c then for k=3,5 do g.box(a+k,c+k,z-2*k,D-2*k)end end
g.hit(a,c,z,D,function()q.f,q.c,q.add=f,m,nil end,'section '..f..':'..m)end end
if e.cond>0 then for f=1,#p+1 do if q.canAdd(e,f)then
local u=p[f]and#p[f]or 0
local a,c=L+u*z+(f==1 and 8 or x(z/2)-18),A-f*D+x(D/2)-18
if f==#p+1 then a,c=L-46>4 and L-46 or 6,J(88,A-#p*D-38)elseif f==1 then a=E(438,a)end
bb(a,c,function()q.add=f end)end end end
g.oy=aO
local c=412
local r=q.stats(e)local M,b=au(p[q.f][q.c])
if q.add and q.canAdd(e,q.add)then
local aA=q.job(e,q.add)g.bold(16,c,q.add==#p+1 and l('ù Ñ')or q.add==1 and l('ÀiDFñç')or l('ÀiDFñ[ÑëC')..q.add,448,21)g.wrap(l('ÀİFKMA*AhAJHĞ§ÈÓ VGæSGyBoyP.'),c+28,444,21,2)
g.btn(8,c+80,464,54,l('öJIDFSQ~jWE')..g.dollars(az.usual(e.cid,aA)),function()az.tender(aA)end)else
g.bold(16,c,q.name(e,M)..(#p>1 and l(' Â· Ñ ')..q.f or''),448,21)local bx
if q.works(M)then
local k,C=q.gears(e)[b],R.FORMATS[e.fmt]bx=q.gearName(e,b)..l('HĞœz&')..J(1,aX(C[5]*k[1]))..l('GÖtE')..aa(C[5]*C[6]*k[2])..l('é=Åõ.')..(ag[M]and(I.Cities()[e.cid].class or 1)<ag[M][7]and l(' Ğ“ê LGNK.')or'')
else bx=aI[M]and g.upper(ab(aI[M][4]))..'.'or l('Ğ“WCDedAÑHĞ SGÈÊIV.')end
g.wrap(bx,c+28,444,21,2)local b_=q.works(M)g.btn(8,c+80,b_ and 228 or 464,54,M=='empty'and l('Ğ§ÈÊIV?')or l('ù'),function()q.mode='room';g.screen='plant_pick'end)
if b_ then g.btn(244,c+80,228,54,l('ú'),function()q.mode='gear';g.screen='plant_pick'end)end
end
if e.b then
local bZ=e.b.st or e.b.cw and e.b.cw.n<1
g.text(16,c+146,bZ and l('÷FñDS.')or l('÷FSáHúDLÙI=Å&')..e.b.w..(e.b.ct and e.b.ct.r>0 and l('GÿÁ oPŞ')..g.dollars(e.b.ct.r)or'')..'.',448,18)
if bZ then g.btn(268,c+138,204,42,l('ù õ'),function()az.tender(q.job(e,e.b.fl))end)end
else g.text(16,c+146,l('öàEz ^J ')..r.slots..l('GXñtøeC$')..r.val..'.',448,18)end
local co=(e.hasManager and({2,3,12})[e.mgrTier]or 1)+r.order
g.wrap(r.teams>co and l('úUqfsS&NVïVIÖÉäHùîe Jõÿ~*AyåJ.')or aR and l('ßÄC@ÅdËÎõKÛGw YXZ.')or l('ßÄCÅ^MOõKøeGYXZ ê NÁKe.'),c+172,444,20,2)
g.btn(8,c+218,228,52,l('ùBÖDç'),function()if g.Trip then g.Trip.owner(e)end end)if aR then g.btn(244,c+218,228,52,l('ı  õ'),function()g.open('business',1)end)else g.btn(244,c+218,228,52,l('Ğ— '),function()cb.showFirm(e)end)end
g.bottom(function()g.open('business',1)end)end
local function cq()local e=bW()if not e then g.screen='business';return end
local T=q.rooms(e)[q.f]local Q=T and T[q.c]if not Q then g.screen='plant';return end
local M,b=au(Q)local bK=g.go('plant')if q.mode=='gear'and q.works(M)then
g.header(l('ú'),q.name(e,M))local c=78
for u,k in ipairs(q.gears(e))do
local cn=g.year<k[7]g.card(8,c,464,116)g.bold(18,c+8,q.gearName(e,u),440,20)local ax=aa((k[2]-1)*100)local n={}if ax~=0 then n[#n+1]=l(' ')..(ax>0 and'+'or'')..ax..'%'end
if k[1]<1 then n[#n+1]=l('õRÏCe')end
if k[3]>0 then n[#n+1]=l('ø +$')..k[3]end
if k[4]>1 then n[#n+1]=l(' +')..aa((k[4]-1)*100)..'%'end
if k[5]>1 and#n<3 then n[#n+1]=l('UrDæ')end
g.wrap(#n>0 and g.upper(table.concat(n,', '))..'.'or l('şÁEAËDHĞ›+Pï=w.'),c+34,440,18,2)if u==b then g.text(18,c+84,l('÷ '),440,18)elseif cn then g.text(18,c+84,l('ÀSáé')..k[7]..l(' '),440,18)
else g.btn(264,c+70,200,42,l('ıŞj')..g.dollars(q.gearCost(e,u)),function()if q.setGear(e,q.f,q.c,u)then g.screen='plant'end end)end
c=c+124
end
g.wrap(l('÷ëFCupZOCÁK[+HÀPK TdÅGM+  yQT.'),c+4,444,21,2)
g.bottom(bK);return
end
g.header(l('Ğ§ÈÊIV?'),l('TBAyQÁ&')..g.dollars(bu(e)))local aj={}if R.retail(e)then for F,C in ipairs(a4)do aj[#aj+1]={C[1],C[8]and g.year<C[8]and l(' ')..C[8]..l(' ')or(I.Cities()[e.cid].class or 1)<C[7]and l('ê L')or C[5]>0 and l(']C[$')..C[5]or l('NKT~e')}end
else for F,h in ipairs({'a','b','c'})do aj[#aj+1]={h,l('ø')}end end
for F,h in ipairs(R.retail(e)and b6 or b3)do aj[#aj+1]={h,ab(aI[h][3])}end
for y,C in ipairs(aj)do
local a,c=8+(y-1)%2*234,76+x((y-1)/2)*67
g.card(a,c,230,61,function()if C[1]==M or q.setRoom(e,q.f,q.c,C[1])then g.screen='plant'end end)
g.bold(a+10,c+7,q.name(e,C[1]),212,18)g.text(a+10,c+34,(C[1]==M and l('')or g.dollars(q.roomCost(e,C[1])))..' Â· '..C[2],212,16)end
g.bottom(bK)end
P.reg('plant',{reset=function()aq=nil;q.h=nil end,week_end=bz,extra=function()
local ax={}for F,e in ipairs(R.firms)do if e.r then ax[e.id]={r=e.r,b=e.b,x=e.ext,d=e.deal}end end
return{f=ax}end,setExtra=function(a)for F,e in ipairs(R.firms)do local f=a.f and a.f[e.id];if f then e.r,e.b,e.ext,e.deal=f.r,f.b,f.x,f.d;q.sync(e)end end
end,
screens={plant=bv,plant_pick=cq},})
end
do
local g=P.V
local ah,al,a7,cc=g.Scene,g.Jobs,g.Transit,g.Week
if not(ah and al and a7)then return end
local x,E,J,aa,aw=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local l=g.L
local I,b1,bE,bD=g.World,g.Civic,g.Know,g.Hero
local U=ah.dice
local function ab(N)return l(N[1],N[2])end
local function V()return g.elapsed or 0 end
local t={cur=nil,next=21,no=0,road=0,work=14,count=0}g.Trip=t
function t.away()local m=t.cur;return m~=nil and I.S(g.hero)==m.c end
function t.hotel(H)local m=t.cur;if g.Runs and g.Runs.cur and g.Runs.cur.at and H==g.Runs.cur.to then return true end;return m~=nil and H~=nil and H==m.c and V()<=m.e+1 end
local function bQ()local m=t.cur;return m and J(0,m.e-V())or 0 end
local aD={work={{'[É~oY'},{'Ğ¢Ó TõKUÖ~øGAÕe QZG@p~îCÅ ëyCÖ.'},5},
study={{' '},{'Ğ£èKU+qÅGpKÃDWZ~AÃyøCDK@Vç.'},8},fair={{'[ÖDç'},{'À*ÄGpz AõArTåTHùEMTÇZ Aì@VIî.'},4},
audit={{'rËóy'},{'ö ÓO  yødfYÚïryøÓHßNSÊI.'},5},aid={{' ÿ'},{'Ğ¢Ó fPÍÉ&ÛÄ UGJ~L.'},6},
}t.KIND=aD
local ca={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local bf={{{'ßuJIî~DUtEç'},4,22,3,4,{craft=2},{'ú[VLIİLIÔ=H÷ëUtMÁ Dæ.'},{stress=6},{'Ğ›O VL~İLÙIwHöFãuJôw ø+.'},'work'},
{{'Ğ§~rzÄADJ'},2,6,2,5,'pal',{'ı VwqDTÕRÓ JTLAåGàE=KÃN.'},{mood=4},{'Ğ“Zp*AEÜLHĞ¢CM×U.'},'work'},
{{'úDPï[UÕõãe'},6,34,3,0,{stress=8},{'ùõ oY z=HödXÔGCNVï.'},nil,nil,'work'},{{'÷M rÌÄ =F'},2,10,4,4,{fame=2,mood=6},{'úã äGËÁGXÅ ATL&ûşQğ'},{stress=10,p=-1},{'ÀJÃTLïHú Ñ+ LACAe.'},'work'},
{{'ØÆÇÁGÈZpÚ'},5,14,2,0,{craft=2},{'Ğ¢VJIy*GLCÆLA[V.'},nil,nil,'study'},{{'öNéSLU L'},4,12,2,4,{craft=2},{'ùîX^OBDBfÓHĞ—PE+ XÌI.'},{energy=-4},{'ödÕô[ÌOHĞ‘Ô@TIÜBhrV.'},'study'},
{{'ØÇÏËrËÑ„Êp'},1,6,3,4,{fame=1,mood=6},{'ÀFÑ„Êp MWL ATL&ûöKÑÈAzIwğ'},{stress=6},{'úÍ [DJOøCVæHöCîCô[UD.'},'study'},
{{'À+IÙsqE'},3,8,2,5,'pal',{'öduÑŠôAXy=øãÓAMÔ.'},{mood=4},{'Ğ¢òIfMOVCÏÁ.'},'study'},
{{'úAC*Ä'},4,18,2,0,{mood=8},{'öRÅAÕG@J^DKTåçGATåçG@J^K=Á àL.'},nil,nil,'fair'},
{{'öDÇqÏàEDeÎ'},5,20,3,5,{fame=2},{'ı usqqDeBWHıå-Èç* ÎCuJø AD.'},{stress=5},{'ÀYôÏH÷Ë*GCÊIÏ.'},'fair'},
{{'ßÇTåä'},2,8,2,5,'pal',{'úqTåçRÓRNÕôrÊ+ [u].'},{mood=-2},{'ıåTAJôVH÷ÁK ÉÄ.'},'fair'},
{{'ÀY@VIUqqÙs'},2,8,4,6,{craft=3},{'Ğ§WãEVF FÒ[ÕHöÓ P*.'},{p=-2,stress=8},{'örMË*AÖHúeIÔÏGÏÁ.'},'fair'},
{{'ÀYÚICXÌÄ'},5,16,2,4,{craft=2},{'úíAåKCtç*AzIJ.'},{stress=6},{'ÀGOGOàHĞ—PEòIKM.'},'audit'},
{{'ÀNÊSÇA[Ì'},4,22,2,0,{mood=2},{'ÀEÓ zG[ÌCDE]tAY[ÁX^yT.'},nil,nil,'audit'},
{{'ßZpŞÌZÿT'},2,6,3,5,'pal',{'úíL ÑåEÏËBVCY.'},{stress=4},{'úíHĞ˜ôeIÄ.'},'audit'},{{'ÀiÚIyóKAfoVS'},1,2,-4,0,'bribe',{'ıóKÁäG[CQ.'},nil,nil,'audit'},
{{'ÀiÚIõ Ns'},6,28,3,0,{fame=3,craft=2},{'ÀÙsO oÁ D]HÀFDEMZpS.'},nil,nil,'aid'},{{'úÑŠÇLOCp'},5,22,3,2,{trust=3,mood=6},{'ØP*AøÓGÁ+ AzÄãZ+.'},{health=-4},{'ş]qJHúJÒhRQAM ÉAÛÄ.'},'aid'},
{{'ùŞzÄãzÁ'},3,12,2,5,'pal',{'Ğ§N× eIAMJôîCh.'},{mood=2},{'úAAëRÁ QHùCPLEZ.'},'aid'},
{{'ÀÚIEî+qê'},2,6,0,0,{stress=-12,mood=8},{'ödo*ÆIFÒXDÛyGXÛE@QÙ.'},nil,nil},{{'úÜAAİød+~j$4'},1,2,0,0,'gift',{'ÀFÎøRJ BhHöçrq=E.'},nil,nil},
}t.ACT=bf
local bG={{''},{' ø'},{''},{'ø'},{''}}local function bl(f,i)local cy,O=I.xy(I.Cities()[f].cells[1]);local cz,cA=I.xy(I.Cities()[i].cells[1])
return J(1,math.abs(cy-cz)+math.abs(O-cA))end
local function bo(f,i)local a8
for F,bd in ipairs(a7.listTickets(f,i))do if bd.hours>0 and bd.seats>=0 and(not a8 or bd.hours<a8)then a8=bd.hours end end
return aw(a8 or aa(bl(f,i)*0.6),2,30)
end
t.hours=bo
function t.place(ar,M)local cl=I.Cities()[ar]local aj={}for H,n in ipairs(I.Cities())do
if H~=ar and not n.ghost and n.country==cl.country then
local W=M=='work'and(n.now or 0)>0 or M=='study'and n.services and n.services[2]and n.services[2].open>0
or M=='fair'and n.class>=2 or M=='audit'or M=='aid'if W then aj[#aj+1]={H,bl(ar,H)-n.class*(M=='fair'and 14 or 3)+U(16)}end
end
end
if#aj==0 then return nil end
table.sort(aj,function(f,i)return f[2]<i[2]end)return aj[U(E(3,#aj))][1]
end
local function cp()local y,o=al.current,g.person
if not y or t.cur or V()<t.next or(y.weeksWorked or 0)<3 or(o.illness or 0)>0 or I.S(g.hero)~=y.cid then return false end
if(g.Politics and g.Politics.mayorCid>0)or(y.tier or 1)<2 and U(4)>1 then return false end
local bq=ca[al.role(y.roleId)[2]]if not bq then return false end
local h=bq[U(#bq)]local H=t.place(y.cid,h)if not H then return false end
t.next=V()+75+U(60)return ah.push('trip_offer',{c=H,k=h,m=J(2,aa(y.weeklyPay*0.06)),n=aD[h][3]+U(3)})
end
local function ba(H,M,a9,ch,bm)local ar=I.S(g.hero)local s=bo(ar,H)t.cur={c=H,h=ar,k=M,s=V(),e=V()+a9+x(s/20),p=0,n=5+x(a9/2),d=-1,u={},f=bm,m=ch}local y=al.current
if y and not bm then y.leaveUntil=t.cur.e+4 end
t.quiet=true
local W=a7.ride(s,'ride',I.Cities()[H].cells[1])t.quiet=nil
if not W then t.cur=nil;return false end
t.cur.e=V()+a9
if y and not bm then y.leaveUntil=t.cur.e+4 end
g.Items.syncHousing()g.log(l('ı'),I.title(I.Cities()[H])..', '..ab(aD[M][1])..l(', : ')..a9..'.')
return true
end
t.go=ba
function t.shift()local m,y,o=t.cur,al.current,g.person
if not m or V()>m.e then return 0 end
if y and not m.f then y.lastShiftDay=V();y.shiftsDone=(y.shiftsDone or 0)+1 end
if m.d~=V()then m.p=m.p+1;o.energy=J(0,o.energy-14)end
o.cash=o.cash+(m.m or 0)return 1
end
function t.act(aM)local m,f,o=t.cur,bf[aM],g.person
if not m or not t.away()or m.u[aM]then return false end
if V()>m.e then g.err=l('÷FRQGMB+.');return false end
if o.energy<f[3]+4 then g.err=l('ùCPÍYFDHÀNU.');return false end
if f[6]=='gift'and o.cash<4 then g.err=l('ù $4.');return false end
if not cc.spend(f[2]*60)then return false end
return P.tx(function()m.u[aM]=1
o.energy=J(0,o.energy-f[3])local W=f[5]==0 or U(12)<=(o.stats[f[5]]or 5)+2
local aZ,cv,aP=W and f[6]or f[8],W and f[7]or f[9],W and f[4]or 0
local r=ab(cv)local ce=al.current and al.current.craftId or 11
if aZ=='pal'then
local u=b1.mayor({originId=m.c*31+aM*7+V()})bE.addContact(u,ab(bG[U(#bG)]),m.c,14)r=r..l(' ùZ~X+&')..u..'.'elseif aZ=='bribe'then
local u=8+U(10);o.cash=o.cash+u;o.mood=J(0,(o.mood or 60)-8);r=r..' +$'..u..'.'if U(100)<=25 and g.EduLaw then g.EduLaw.openCase(m.c,l('öÚñAËó'),90,14,3);r=r..l(' ö .')end
elseif aZ=='gift'then o.cash=o.cash-4;m.g=1
elseif aZ then
local Q={}for h,N in pairs(aZ)do if h=='p'then aP=N elseif h=='craft'then Q.craft={ce,N}else Q[h]=N end end
r=r..' '..ah.fx(o,Q,{})end
if aP~=0 then m.p=J(0,m.p+aP);if aP>0 then m.d=V()end end
t.msg=r..(aP~=0 and l(' ş: ')..(aP>0 and'+'or'')..aP..'.'or'')
return true
end)end
function t.grade()local m=t.cur;local k=m.p/m.n;return k<0.6 and 1 or k<1 and 2 or k<1.5 and 3 or 4 end
local function cj()local m,y,o=t.cur,al.current,g.person
local b=t.grade()t.cur,t.msg=nil,nil
t.count=t.count+1
local r=''
if m.g then
for F,h in ipairs(bE.contacts)do if h.cid==m.h then h.trust=aw((h.trust or 20)+3,0,100)end end
if g.Family and g.Family.p then g.Family.p.love=E(100,(g.Family.p.love or 50)+6)end
o.mood=aw((o.mood or 60)+4,0,100)r=l(' Ğ“İøÓ uJZLÆ.')
end
if m.f then
for F,e in ipairs(g.Biz.firms)do if e.id==m.f then
local a1=({1,1.12,1.25,1.4})[b]if a1>1 then e.deal={m=a1,w=8};r=r..l(' Ğ—:  +')..aa((a1-1)*100)..l('% [ÏwI=Å.')end
end end
elseif y then
local bs=aa(y.weeklyPay*({0,0.1,0.25,0.45})[b])if bs>0 then o.cash=o.cash+bs;r=r..l(' À $')..bs..'.'end
local aC=({0,1,3,6})[b]+(m.k=='study'and b>1 and 3 or 0)if aC>0 then bD.gainCraft(o,y.craftId or 3,aC);r=r..' '..bD.craftName(y.craftId or 3)..' +'..aC..'.'end
if b==4 or b==3 and m.k=='study'then
o.hasRec=true
if(y.raises or 0)<6 then y.basePay=(y.basePay or y.weeklyPay)+(b==4 and 3 or 2);y.raises=(y.raises or 0)+1;y.weeklyPay=al.effectivePay(o,y.basePay,y.craftId or 3);r=r..l(' Ğ–LZCòI$')..y.weeklyPay..l('é=Åõ.')end
elseif b==1 then o.stress=E(100,(o.stress or 0)+10);t.next=V()+90 end
y.leaveUntil=0
end
g.log(l('ı'),({l('öNÕÆIArw.'),l('÷ÑŠ×*GTR.'),l('şQEÅU.'),l('÷ÑŠ×*Azÿ.')})[b])
ah.push('trip_end',{c=m.c,g=b,m=r})end
function t.back()local m=t.cur
if not m then return false end
return P.tx(function()local H=I.S(g.hero)t.quiet=true
local W=H==m.h or a7.ride(bo(H or m.c,m.h),'ride',I.Cities()[m.h].cells[1])t.quiet=nil
if not W then return true end
cj();g.Items.syncHousing()g.screen=ah.q[1]and'scene'or'place'return true
end)end
function t.owner(e)local ar,o=I.S(g.hero),g.person
if t.cur then g.err=l('ödîCÃM×.');return false end
if not ar or ar~=e.cid then g.err=l('úJødK[ÌCÅ&M×CÎ.');return false end
if e.deal then g.err=l('ØTdrËRDAÿÁ fÖM=Ä.');return false end
local H=t.place(ar,'fair')if not H then g.err=l('öDÏtMÔİAV&Õe ê MÛCR~DJ=.');return false end
local aF=14+aa(bl(ar,H)*1.2)+4*aD.fair[3]
g.confirm(l('ÀZ×AZ [ÖDç?'),I.title(I.Cities()[H])..l(', : ')..aD.fair[3]..l('HĞ‘*VGDe AİOø&')..g.dollars(aF)..l('HĞ§w Î=CÑŠ×SGw ÛCoTZ [ÏwI=Å.'),function()
if o.cash+J(0,e.cash)<aF then g.err=l('ù ')..g.dollars(aF)..'.';return end
al.guardLeaveTown(I.Cities()[H].cells[1],function()P.tx(function()g.Biz.payFrom(e,aF);if ba(H,'fair',aD.fair[3],0,e.id)then g.screen='mission'end;return true end)end)
end,l('Ğ•'))end
ah.add({trip_offer={must=true,t={'ı'},x={'öRhõKÃypHû÷uJÊHĞ“ê {c}HĞ‘*ÍAİOøBBXãÁGåÄCT~eG+PB+BMÁğ'},
o=function(F,f)local h=aD[f.k]return{{{'Ğ•Ñ…Ğ°Ñ‚ÑŒ '..ab(h[1])..' Â· Ğ´Ğ½ĞµĞ¹ '..f.n..', Ğ¿Ğ¾ $'..f.m,'Go '..(h[1][2]or'')..' Â· '..f.n..' days, $'..f.m..' each'},function()t.no=0;if not ba(f.c,f.k,f.n,f.m)then return false end;if g.person.alive then g.screen='scene'end;return ab(h[2])end,{'öd[zHşQBKEÌCûĞœzğ'}},
{{'ÀFŞåÄCMÛ'},function(o)if U(12)<=(o.stats[5]or 5)+1 then f.m=f.m+J(1,aa(f.m*0.6))else o.stress=E(100,(o.stress or 0)+4)end
if not ba(f.c,f.k,f.n,f.m)then return false end;if o.alive then g.screen='scene'end;return l('÷: $')..f.m..'. '..ab(h[2])end,{'À@pZLÆIAML.'}},
{{'ú'},function(o)t.no=t.no+1;t.next=V()+45*t.no;o.stress=E(100,(o.stress or 0)+3);return t.no>1 and l('ØÆLAÃVJHĞ—ÇKæ.')or''end,{'ÀL wOtæåJHÀ@Nôu&àEAwY.'}},
}end},trip_end={must=true,quiet=true,t={'ş'},x={'Ğ“ê {c} İLïBURXH{m}'},more=nil,o=function(F,f)return{{({{'ÀFWÇEM×'},{'ßTÇÃãZ'},{'ßTÇBîU'},{'ßTÇ=Åõ'}})[f.g],{mood=f.g*3,stress=-4},({{'÷Ë*AÛEEMYHÀYBB].'},{'ûùpLUüGTLAÖHörMÔ.'},{'÷LAOPQUHşCèO.'},{'ı ÚOøCDi^uFBssw.'}})[f.g]}}end},
road_chess={t={'ÀtrPÓ'},x={'÷ëitXËÃJD* Ñ„ÜHözEÌAq=EWTGzEÑ„N^XÁD.'},
o={{{'÷'},function(o,f)local W=U(12)<=(o.stats[4]or 5)+1;return ah.fx(o,{mood=W and 10 or 5,stress=-8},f)..(W and l(' öRôXÁDH÷ëit .')or l(' Ğœ .'))end},{{'ÀËŞJTÇE'},{trust=3,mood=6},{'úíËL Ñq]q]tJ AAJqf@QéU.'}},{{'÷'},{energy=10},{'öÓãOÙGÈdy.'}}}},
road_cards={t={'öÊÁÌ^+O'},x={'Ğ¢FCÃT sÌõKJIûËDEëGEWÌÉüHıWYBqOãÏGÁÌ.'},
o={{{'÷ Â· $6'},function(o,f)if o.cash<6 then g.err=l('ù $6.');return false end;local W=U(10)<=2;return ah.fx(o,{cash=W and 14 or-6},f)..(W and l(' úAfLHöRô[Døõ J.')or l(' ÀÚIZHöRÅACÚ.'))end},{{'ÀÇËYOT'},{fame=2,stress=3},{'ÀFYOtQ VÁ.'}},{{'úóÕïtÕ'},{mood=2},{'ö fMG]BAOTyEuX.'}}}},
road_child={t={'Ğ§î~æÁU'},x={'ĞœLtÍÚAQ + Auÿ*GÈàEÓBûèrìÁüHĞ­ÈECDøAXo.'},
o={{{'Ğ˜ÇÓqEhX'},{energy=-12,trust=5,fame=3,mood=8},{'ùôR=-zJ=Hú[ÆLBàEÓ .'}},{{'ıpŞF+ AÇj$1'},{cash=-1,mood=10},{'ĞœÓBìÌHĞœLtsD*RrTtDFEÉ.'}},{{'÷ÇU'},{stress=3},{'şÄRÕ AİLRpõ Éç.'}}}},
road_stop={t={'÷'},x={'öòsAoQE]G*ALENÏG*AÕ DQOHĞ“ZpKJUH÷å îCBè.'},
o={{{'Ğ˜ ÿ'},{energy=-20,fame=3,mood=6},{'Ğ­È Õ~DQOHßD*AAà.'}},{{'ßzAè~['},{trust=4,mood=6,stress=-5},{'ı @JOõRí YU~wÁHşZÛÒU.'}},{{'Ğ PïrXLO+ M×Î'},{stress=6},{'úãÌ*ïEwHÀ× D L.'}}}},
road_case={t={'Ğ§wYíf@'},x={'öd@ÜôwYGBÓ î&UGÑ„JtAh^N.'},o={{{'öNÕI[ÏL'},{mood=8,fame=3,energy=-6},{'÷i ÌL AuOL NHöÓRÉ*A*VdAh wY.'}},{{'ÀFÇÑ„J'},{cash=11,mood=-6},{'Ğ§NRd@D*Hú[ÌGfhGRN.'}}}},
road_song={t={'ÀÊ^EM]ë'},x={'ÀtMÁHĞ“FEAYqAqCÊõHşEêBÿÁ Ly.'},o={{{'À'},{mood=10,stress=-10},{'ı yøq]ARrEBWÙBAY[iMë.'}},{{'ÀsŞÉõ Êõ'},function(o,f)return ah.fx(o,U(2)==1 and{mood=8,trust=3}or{stress=4},f)..l(' úíL AÑHĞœ@ÃTLïåK.')end},{{'Ğ¢'},{stress=5},{'ùõRdMLA^[] çV.'}}}},
road_buffet={t={'÷åñÚIÕ'},x={'ùBòFfpõKhÁU~Tåy~rFMHØãe EMs=EhXHÀFÏ îCDÕ YíJ.'},
o={{{'Ğ‘ÇBTåy~j$1'},function(o,f)if o.cash<1 then g.err=l('ù $1.');return false end;local W=U(12)<=(o.stats[3]or 5)+3;return ah.fx(o,W and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},f)..(W and l(' Ğ£QHöÊIhRÓ oV.')or l(' À×RdLA[àGrTåyé.'))end},{{'ıŞÃUGÈÎKj$2'},{cash=-2,satiety=20,rations=1},{'şLAWÁÄ~æø AZV.'}},{{'ùõ'},{mood=2,satiety=-3},{'Ğ­ÈåC=UEs.'}}}},
road_talk={t={'ßZpéwU'},x={'÷ÍMHĞ“WróRÉãË*&ûĞRddMeôÏõ GÊôdL?ü'},
o={{{'ûÀ<|> ü'},{mood=-3,stress=-8},{'ûĞ˜ üG@V*AóH÷LEàCu.'}},{{'ûùü'},{mood=10},{'ödÓA*ÆGTtDE@V*.'}},{{'÷ÅÇGÈS'},{stress=2},{'Ğ£FRCÅLAGÈL.'}}}},
job_boss={t={'Ğ— '},x={'ùLOtoWQ Aİ*RÓ õGÇAoÆqûĞ¢ÛEOàEfFğ'},o={{{'ùzAM'},function(o,f)local W=U(12)<=(o.stats[4]or 5)+2;return ah.fx(o,W and{fame=3,cash=6,energy=-14}or{stress=10},f)..(W and l(' ùLORNÕïA=Åõ OàEf XHÀ@+ MGÈÁ [z.')or l(' ödFÕÔ.'))end},{{'ùàEfFP'},{stress=-4,mood=3},{'ÀÇËLB=ÅõHĞœ fÉÕ.'}},{{'úDŞ MJ'},{trust=8,stress=-6},{'örKMÇ[T+ õ*.'}}}},
job_new={t={'ù'},x={'ıRÓ ìD*AUTHúíoÆhÍTChCZGõè^ûğ'},o={{{'Ğ£ŞTtsV'},function(o,f)local y=al.current;return ah.fx(o,{energy=-10,trust=5,craft={y and y.craftId or 3,2}},f)end,{'úÑŠGdXôuDeÕõ qÊÚ*V=~ÎUD.'}},{{'úJŞBhJÄãó+'},{mood=10},{'öNÕïRNH÷ hJÄãó+.'}},{{'şÇMyÒ@V'},{stress=-3},{'Ğ§N× Êø íJ@LRAO.'}}}},
job_idea={t={'úñÃN'},x={'ÀENqÉBËYKÏIÌUELJHÀYÆLAîCF.'},o={{{'÷TÇ'},{fame=4,stress=5,mood=6},{'Ğ¢XHÀ@+ LN ML<|>RÓ Éç.'}},{{'ÀJŞ'},{energy=-8,craft={6,2}},{'Ğ¢ÉqËQAÃuYHùÈfLGw iZL.'}},{{'ÀYÆÇVÁ'},{stress=8},{'Ğ¢ÉqËQHĞ‘LNBòÊ*.'}}}},
job_feast={t={'Ğ®*~yp'},x={'ùÜôDWGÖÊ*ADeVHö =R MVHùrÒfh.'},o={{{'÷TÇİ'},function(o,f)local W=U(12)<=(o.stats[5]or 5)+2;return ah.fx(o,W and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},f)..(W and l(' ÷ÆIÎCÃLN.')or l(' Ğ¢İ  Ô=Gw NO.'))end},{{'Ğ¢ø'},{mood=14,energy=-10,stress=-10},{'ödAfLGÈVHĞ¢òIXõK.'}},{{'Ğ•DIAXõP'},{satiety=35,mood=4},{'÷LK  Ì+RJ.'}}}},
})local a5={'chess','cards','child','stop','case','song','buffet','talk'}function t.met(s)if t.quiet or g.Runs and g.Runs.quiet or s<3 or V()<t.road or U(100)>55 or not g.person.alive then return end
local h=a5[U(#a5)]if h==t.last then h=a5[U(#a5)]end
if ah.push('road_'..h,{c=I.S(g.hero)})then t.last=h;t.road=V()+6;g.screen='scene'end
end
local bI={'job_boss','job_new','job_idea','job_feast'}local function bz()if cp()then return end
local y=al.current
if y and not t.cur and V()>=t.work and(y.weeksWorked or 0)>=2 and U(3)==1 then
local h=bI[U(#bI)]if h~=t.lastw and ah.push(h,{f=U(2)==1})then t.lastw=h;t.work=V()+40+U(30)end
end
end
local function ci(F,aH)local m=t.cur
if not m then return end
local bJ=I.S(g.hero)if V()==m.e and bJ==m.c and aH and not aH.stopReason then aH.stopReason=l('ı+FñoyXHÀpB+.')end
if V()>m.e+4 then
t.cur=nil
g.log(l('ı'),l('ödfóÕÆIÃF.'))if bJ~=m.h then g.Items.onHexEnter(g.hero)end
end
end
local function bv()local m=t.cur
if not m then g.screen=I.S(g.hero)and'place'or'map';return end
local am=V()>=m.e
g.header(l('ı'),I.title(I.Cities()[m.c])..l(' jİLÙI=~')..bQ())g.bold(16,76,l('÷'),100,19)for h=1,m.n do local d=x(300/m.n);local a=120+(h-1)*d;if h<=m.p then g.ink(a,80,d-5,14)else g.box(a,80,d-5,14)end end
g.bold(424,76,m.p..'/'..m.n,50,19)local c=g.wrap(t.msg or ab(aD[m.k][2])..l(' ß~eI× Å åCÎÁKYÒy.'),106,444,22,5)+8
if t.away()then
for aM,f in ipairs(bf)do
if(not f[10]or f[10]==m.k)and c<560 then
local bM=m.u[aM]g.card(8,c,464,58,not bM and not am and function()t.act(aM)end or nil)g.bold(18,c+6,ab(f[1]),440,18)g.text(18,c+31,bM and l('îCÅU')or f[2]..l('  jYFDI-')..f[3]..(f[4]>0 and l(' Â·  +')..f[4]or f[4]<0 and l(' jÅE')..f[4]or'')..(f[5]>0 and l(' jTtM×Á')or''),440,16)
c=c+64
end
end
else g.wrap(l('ödfÃêC+FäHöNÕï+~Ò@õÎG]qPÚ.'),c,444,24);c=c+80 end
local b=t.grade()g.btn(8,622,464,58,l('öNÕï+~j')..({l(''),l(' '),l(''),l('ÿ')})[b],function()
if am or b>=3 then t.back()else g.confirm(l('öNÕïJCFT?'),l('şQEÿÁ fÅU&wAMAfV.'),t.back,l('ö'))end
end)g.bottom(g.go('place'))
end
P.reg('trips',{reset=function()t.cur,t.msg,t.next,t.no,t.road,t.work,t.count=nil,nil,21,0,0,14,0 end,week_end=bz,day_step=ci,extra=function()return{c=t.cur,n=t.next,o=t.no,r=t.road,w=t.work,k=t.count}end,
setExtra=function(a)t.msg=nil;t.cur,t.next,t.no,t.road,t.work,t.count=a.c,a.n or V()+21,a.o or 0,a.r or 0,a.w or V()+14,a.k or 0;if t.cur then g.Items.syncHousing()end end,deal_cards=function(bL)local m=t.cur
if m then bL[#bL+1]={l('ı+FTG')..I.title(I.Cities()[m.c])..': '..m.p..'/'..m.n..l(',  ')..bQ(),g.go('mission')}end
end,screens={mission=bv},})
end
