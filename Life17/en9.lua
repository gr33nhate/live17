local P=L17
do
local d=P.V
local ah,ak=d.Iso,d.Home
local y,F,C,af,aw=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local j,al=d.L,d.roll
local A,bL=d.World,d.Items
local function M(L)return j(L[1],L[2])end
local G={f=1,c=1,up=nil,pick=false}
d.House=G
local m,aL,bl=ah.path,ah.mark,ah.tree
local function z(a,c,g,u)m({a,c,a+g,c,a+g,c+u,a,c+u,a,c});aL({a,c,a+g,c,a+g,c+u,a,c+u})end
local function x(a,c,g,u)local e,am={},false
if g>=u then for h=0,u-1 do local i,l=a,a+g-1;if am then i,l=l,i end;am=not am;e[#e+1]=i;e[#e+1]=c+h;e[#e+1]=l;e[#e+1]=c+h end
else for h=0,g-1 do local i,l=c,c+u-1;if am then i,l=l,i end;am=not am;e[#e+1]=a+h;e[#e+1]=i;e[#e+1]=a+h;e[#e+1]=l end end
m(e);aL({a,c,a+g-1,c,a+g-1,c+u-1,a,c+u-1})end
local function az(a,c,g,u,bc)ah.hatch(a,c,a+g,c,a+g,c+u,a,c+u,bc or 3)end
local function aj(a,c,g,u,bc)ah.hatch(a,c,a,c+u,a+g,c+u,a+g,c,bc or 3)end
local function av(a,c,p)local e,am={},false
for h=-p,p do local k=y((p*p-h*h)^0.5+0.5);local i,l=a-k,a+k;if am then i,l=l,i end;am=not am;e[#e+1]=i;e[#e+1]=c+h;e[#e+1]=l;e[#e+1]=c+h end
m(e);aL({a-p,c-p,a+p,c-p,a+p,c+p,a-p,c+p})end
local function aa(a,c,p)local e={};for h=0,10 do local i=h*math.pi/5;e[#e+1]=a+p*math.cos(i);e[#e+1]=c+p*math.sin(i)end;m(e)end
local function ae(a,b,cL)av(a,b-(cL and 15 or 20),2)if cL then x(a-2,b-12,5,7);m({a+2,b-6,a+7,b-6,a+7,b,a+8,b,a+8,b-7,a+2,b-7})
else x(a-2,b-17,5,9);m({a-2,b-8,a-2,b,a-1,b,a-1,b-8,a+2,b-8,a+2,b,a+1,b,a+1,b-8})end
end
local function cD(a,c,g,u)m({a+2,c+u-3,a+g*0.4,c+4,a+g*0.6,c+u-5,a+g*0.75,c+5,a+g-2,c+u-3});z(a,c,g,u)end
local function bx(a,c,g,u)m({a+g/2,c,a+g/2,c+u,a+g/2,c+u*0.4,a,c+u*0.4,a+g,c+u*0.4})
m({a+1,c,a+4,c+u*0.5,a+1,c+u,a+2,c,a+1,c+u});m({a+g-1,c,a+g-4,c+u*0.5,a+g-1,c+u,a+g-2,c,a+g-1,c+u})z(a,c,g,u);m({a-2,c+u+1,a+g+2,c+u+1})end
local function dg(a,c,t)m({a,c,a,c+t,a-5,c+t+5,a+5,c+t+5,a,c+t,a-3,c+t+4,a+3,c+t+4})end
local ao={}function ao.bed(a,g,o,b,q)local l=F(g-4,46)x(a+2,b-20,3,20);z(a+5,b-15,9,5);az(a+15,b-14,l-18,8,3);z(a+5,b-14,l-6,9);x(a+l-2,b-12,2,12);m({a+5,b-4,a+l-2,b-4})if g>58 then z(a+g-12,b-11,10,11);m({a+g-7,b-11,a+g-7,b-16,a+g-11,b-16,a+g-9,b-22,a+g-5,b-22,a+g-3,b-16,a+g-7,b-16})end
bx(a+y(g/2)-7,o+6,15,17)end
function ao.kitchen(a,g,o,b,q,b3)m({a+9,b-27,a+7,b-31,a+10,b-34,a+8,b-38})x(a+6,b-25,9,4);z(a+2,b-20,17,20);x(a+6,b-12,9,7);m({a+4,b-16,a+17,b-16})if b3 and g>50 then z(a+21,b-33,13,33);m({a+21,b-22,a+34,b-22});x(a+23,b-19,2,6);a,g=a+14,g-14 end
local k=a+24
if g>44 then m({k,b,k,b-13,k-2,b-13,a+g-3,b-13,a+g-3,b-14,k-2,b-14,k-2,b-13});m({a+g-6,b-13,a+g-6,b});aa(k+7,b-17,2);z(k+13,b-19,4,5)end
local c=o+15
for h=0,2 do z(a+g-8-h*7,c-6-h%2*2,4,6+h%2*2)end
m({a+g-26,c,a+g-2,c,a+g-2,c+1,a+g-26,c+1})
end
function ao.living(a,g,o,b,q)if g>60 then
if d.year>=1955 then z(a+g-17,b-20,15,12);z(a+g-15,b-18,9,8);m({a+g-10,b-20,a+g-14,b-28,a+g-10,b-20,a+g-5,b-27})else z(a+g-16,b-20,14,12);aj(a+g-14,b-18,10,8,2)end
m({a+g-15,b-8,a+g-15,b,a+g-15,b-8,a+g-4,b-8,a+g-4,b})
end
ae(a+16,b-2,true)local l=F(g-8,42)z(a+2,b-14,5,12);z(a+l-2,b-14,5,12);z(a+7,b-9,l-9,6);az(a+8,b-19,l-11,9,5);z(a+7,b-20,l-9,12)m({a+4,b-2,a+4,b});m({a+l,b-2,a+l,b})cD(a+y(g/2)-10,o+8,20,13)end
function ao.books(a,g,o,b,q)
local l=g>52 and g-22 or g-4
if g>52 then ae(a+g-11,b-1,true);z(a+g-17,b-10,12,9);m({a+g-18,b-10,a+g-18,b-22,a+g-15,b-22,a+g-15,b-10})end
local t=C(3,y((b-o-10)/13))for h=0,t-1 do
local c=b-2-h*13
local e,am,k={},false,a+4
while k<a+l-2 do
local u=7+(k*7+h*5+q)%4
if(k+h)%11~=0 then for B=0,1 do local i,r=c,c-u;if am then i,r=r,i end;am=not am;e[#e+1]=k+B;e[#e+1]=i;e[#e+1]=k+B;e[#e+1]=r end end
k=k+3
end
m(e);m({a+2,c+1,a+l,c+1})end
m({a+2,b,a+2,b-t*13,a+l,b-t*13,a+l,b,a+l-1,b,a+l-1,b-t*13})end
function ao.work(a,g,o,b,q)
local l=F(g-4,48)x(a+8,b-22,10,5);m({a+13,b-22,a+13,b-27,a+9,b-27,a+17,b-27});z(a+l-16,b-23,11,6)x(a+2,b-17,l,3);x(a+5,b-14,3,14);x(a+l-4,b-14,3,14);m({a+8,b-5,a+l-4,b-5})local c=o+10
m({a+6,c,a+20,c+4,a+20,c+9,a+18,c+7,a+16,c+8,a+14,c+6,a+12,c+7,a+10,c+5,a+8,c+5,a+6,c})
x(a+25,c,8,4);m({a+28,c+4,a+28,c+14,a+29,c+14,a+29,c+4});m({a+38,c,a+38,c+8,a+36,c+13,a+40,c+13,a+39,c+8,a+39,c})end
function ao.nursery(a,g,o,b,q)local l=F(g-16,36)for h=0,5 do local k=a+3+h*l/5;m({k,b-4,k,b-20})end
m({a+2,b-20,a+3+l,b-20,a+3+l,b,a+3+l,b-4,a+2,b-4,a+2,b,a+2,b-20});x(a+5,b-9,l-4,4)
z(a+g-9,b-7,7,7);z(a+g-8,b-14,6,6);av(a+g-14,b-3,3)local n=a+y(l/2)m({n,o,n,o+8,n-12,o+10,n-12,o+15,n-14,o+18,n-10,o+18,n-12,o+15,n-12,o+10,n,o+8,n,o+17,n-2,o+20,n+2,o+20,n,o+17,n,o+8,n+12,o+10,n+12,o+15,n+10,o+18,n+14,o+18,n+12,o+15})
end
function ao.gym(a,g,o,b,q)local n=a+13
m({n,o,n,o+12});z(n-6,o+12,12,26);az(n,o+13,6,24,2);ae(a+29,b)if g>46 then local k=a+g-13;x(k-2,b-6,3,6);x(k+8,b-6,3,6);m({k,b-3,k+9,b-3})end
m({a+g-12,o+8,a+g-12,b-12,a+g-4,b-12,a+g-4,o+8,a+g-4,o+14,a+g-12,o+14,a+g-12,o+20,a+g-4,o+20,a+g-4,o+26,a+g-12,o+26})
end
function ao.office(a,g,o,b,q)local l=F(g-6,44)ae(a+12,b-1,true);z(a+23,b-22,12,6);m({a+25,b-22,a+25,b-28,a+33,b-28,a+33,b-22})x(a+16,b-16,l-14,3);z(a+l-10,b-13,11,12);m({a+l-10,b-7,a+l+1,b-7});m({a+18,b-13,a+18,b})
cD(a+y(g/2)-13,o+7,26,15)end
function ao.rent(a,g,o,b,q)local l=F(g-14,36)x(a+2,b-16,2,16);z(a+4,b-13,7,4);z(a+4,b-11,l-4,6);az(a+12,b-11,l-13,5,4);m({a+l,b-5,a+l,b})z(a+g-11,b-9,10,9);m({a+g-8,b-9,a+g-8,b-12,a+g-4,b-12,a+g-4,b-9})
if q%2==0 then ae(a+g-6,b-10)end
bx(a+y(g/2)-8,o+6,15,16)end
function ao.dorm(a,g,o,b,q)local t=g>62 and 2 or 1
local l=t==2 and y((g-8)/2)or F(g-4,46)for h=0,t-1 do
local k=a+2+h*(l+4)for B=0,1 do
local c=b-6-B*20
z(k+3,c-7,7,4);z(k+2,c-4,l-4,5)
if(q+h+B)%3~=0 then av(k+8,c-8,2);az(k+12,c-9,l-17,6,2);m({k+11,c-4,k+12,c-9,k+l-5,c-8,k+l-3,c-4})end
end
x(k,b-36,2,36);x(k+l-2,b-36,2,36)end
end
function ao.shop(a,g,o,b,q)local l=F(g-6,40)ae(a+l-8,b-10);z(a+8,b-24,10,3);m({a+13,b-21,a+13,b-17})
x(a+3,b-17,l,2);aj(a+4,b-14,l-2,14,5);z(a+4,b-15,l-2,15)for h=0,1 do
local c=o+13+h*12
for k=0,y((g-8)/8)-1 do local u=4+(k*3+h+q)%4;if(k+h)%3==0 then x(a+4+k*8,c-u,5,u)else z(a+4+k*8,c-u,5,u)end end
m({a+2,c,a+g-3,c,a+g-3,c+1,a+2,c+1})
end
end
function ao.plant(a,g,o,b,q)local n=a+16
aa(n,b-22,10);aa(n,b-22,4);for h=0,3 do local i=h*math.pi/4;m({n-10*math.cos(i),b-22-10*math.sin(i),n+10*math.cos(i),b-22+10*math.sin(i)})end
m({n-4,b-32,a+g-14,o+9,a+g-12,o+13,n+8,b-14});aa(a+g-12,o+10,4)
z(a+4,b-12,24,12);az(a+5,b-11,22,10,3)if g>42 then ae(a+g-12,b)end
if g>60 then z(a+g-32,b-8,9,8);z(a+g-30,b-15,8,7)end
end
function ao.bath(a,g,o,b,q)m({a+9,b-25,a+9,o});m({a+11,b-25,a+11,o})for h=0,2 do av(a+6+h*4,b-24-h%2*2,2)end
x(a+5,b-11,9,6);z(a+2,b-21,16,21)for h=0,2 do local k=a+22+h*7;m({k,b-32,k+3,b-36,k,b-40,k+3,b-44,k,b-48})end
local l=F(g-24,44)local k=a+g-l
ae(k+l-12,b-23,true)x(k+y(l/2),b-23,l-y(l/2),3);x(k,b-11,l,3)m({k+l-2,b-20,k+l-2,b});m({k+y(l/2)+1,b-20,k+y(l/2)+1,b-11});m({k+2,b-8,k+2,b})
if g>52 then z(k+5,b-18,9,7);m({k+5,b-15,k+14,b-15});m({k+9,b-18,k+6,b-25,k+9,b-18,k+9,b-27,k+9,b-18,k+13,b-25})end
end
function ao.garage(a,g,o,b,q)local l=F(g-4,66)local i=a+2
av(i+y(l*0.22),b-5,5);av(i+y(l*0.78),b-5,5)m({i+l*0.34,b-17,i+l*0.4,b-25,i+l*0.68,b-25,i+l*0.76,b-17});m({i+l*0.54,b-25,i+l*0.54,b-8})
x(i+l-3,b-14,3,3);m({i+l*0.46,b-13,i+l*0.5,b-13})m({i,b-7,i,b-15,i+4,b-17,i+l*0.3,b-18,i+l*0.38,b-27,i+l*0.7,b-27,i+l*0.8,b-18,i+l,b-16,i+l,b-7,i,b-7})aL({i,b-7,i,b-16,i+l*0.3,b-18,i+l*0.38,b-27,i+l*0.7,b-27,i+l*0.8,b-18,i+l,b-16,i+l,b-7})
aa(a+8,o+11,6);aa(a+8,o+11,3)local c=o+16
for h=0,2 do z(a+g-9-h*8,c-8,6,8)end
m({a+g-28,c,a+g-2,c,a+g-2,c+1,a+g-28,c+1})end
function ao.empty(a,g,o,b,q)m({a+g-14,b,a+g-9,b-34,a+g-8,b-34,a+g-3,b,a+g-8,b-34,a+g-6,b-14,a+g-12,b-14,a+g-10,b-24,a+g-7,b-24,a+g-5,b-6,a+g-13,b-6})
z(a+8,b-8,9,8);m({a+8,b-8,a+12,b-14,a+17,b-8})m({a,o+8,a+8,o,a,o+4,a+4,o,a,o+12,a+12,o})end
local E,bP=404,88
local as
local function bs(u)local p=ak.rooms(u)local Z=0
for H,f in ipairs(p)do Z=C(Z,#f)end
local aG=d.Market.hasYard(u)
local D=F(90,y(330/Z))local K=F(76,y((E-bP-(aG and 62 or 52))/#p))local U=240-y(Z*D/2)return p,Z,D,K,U,aG
end
local function dm(a,g,c,u,bj,c4)local aF=34
local i,l=a-9,a+g+9
local a0=F(y(g/2)-4,34)if c4>=3 and d.Home.lit then local e={};for k=0,3 do local c6,c7,p=a+g-18+k*8,c-aF-14-k*5,2+k;for h=0,5 do e[#e+1]=c6-p*math.cos(h*1.05);e[#e+1]=c7-p*math.sin(h*1.05)end end;m(e)end
z(a+g-27,c-aF-10,12,4);az(a+g-21,c-aF-6,5,22,2);z(a+g-25,c-aF-6,8,24)aa(a+y(g/2),c-15,6);m({a+y(g/2)-6,c-15,a+y(g/2)+6,c-15,a+y(g/2),c-15,a+y(g/2),c-21,a+y(g/2),c-9});aL({a+y(g/2)-7,c-22,a+y(g/2)+7,c-22,a+y(g/2)+7,c-8,a+y(g/2)-7,c-8})
for h=0,4 do
local aP=c-3-h*7
local aT,cH=i+a0*(c-aP)/aF,l-a0*(c-aP)/aF
local e,k={aT,aP},aT+(h%2)*5
while k<cH-4 do e[#e+1]=k;e[#e+1]=aP;e[#e+1]=k;e[#e+1]=aP-4;e[#e+1]=k;e[#e+1]=aP;k=k+9 end
e[#e+1]=cH;e[#e+1]=aP
m(e)end
x(i-2,c-2,l-i+5,3)m({i,c,i+a0,c-aF,l-a0,c-aF,l,c});m({i+a0,c-aF-1,l-a0,c-aF-1})
aL({i,c,i+a0,c-aF,l-a0,c-aF,l,c})end
local function bS(u,I)local p,Z,D,K,U,aG=bs(u)local aW=u.up or{}local b3=d.modernTown(I)and d.year>=1950
ah.begin(0,84,479,424,1,0,0,E)ah.at(0,0)local bj=y((u.rentRate or 7)*13+(u.tp or 0)*7)
for f=#p,1,-1 do
local Y=E-(f-1)*K
local O=Y-K
for n,h in ipairs(p[f])do
local a=U+(n-1)*D
local q=bj+f*5+n*3
if aW.power then if h~='nursery'and h~='shop'and h~='books'then dg(a+y(D/2)+(h=='living'and 24 or h=='office'and 22 or 0),O+4,3)end end
if u.cond<5 then local k=a+8+q*7%(D-24);m({k,O+4,k+5,O+12,k+1,O+18,k+7,O+27,k+4,O+34});m({k+5,O+12,k+11,O+15})end
ao[h](a+5,D-9,O+4,Y-5,q,b3)if aW.stove and h~='kitchen'and h~='plant'and d.modernTown(I)and D>70 then az(a+D-17,Y-14,11,8,2);m({a+D-17,Y-14,a+D-6,Y-14,a+D-6,Y-6,a+D-17,Y-6,a+D-17,Y-14})end
local e={}for k=0,y((D-8)/7)do local i=a+4+k*7;for H,L in ipairs({i,Y-4,i+3,Y-1,i+3,Y-4})do e[#e+1]=L end end
m(e)x(a-(n==1 and 2 or 1),O,n==1 and 5 or 3,K)if n==#p[f]then x(a+D-2,O,5,K)end
x(a-2,Y-1,D+5,3)if f==#p or n>#p[f+1]then x(a-2,O-1,D+5,4)end
aL({a,O,a+D,O,a+D,Y,a,Y})end
local aD=p[f+1]and#p[f+1]or 0
if f<#p and#p[f]>aD then
local i,l=U+aD*D+4,U+#p[f]*D
local e={}for k=0,y((l-i)/8)do local L=i+k*8;for H,g in ipairs({L,O-2,L,O-13,F(l,L+8),O-13,L,O-13,L,O-11,F(l,L+8),O-11,L,O-11,L,O-2})do e[#e+1]=g end end
m(e)end
end
local dv=E-#p*K
if aG then
ak.lit=true
dm(U,#p[#p]*D,dv,0,bj,u.cond)if aW.garden then for h=0,11 do local a=70+h*31;m({a,E+14,a,E+9,a-4,E+6,a,E+9,a+4,E+6,a,E+9,a,E+5})end;m({60,E+15,420,E+15})end
if aW.garden then bl(60,0,46);bl(24,0,58)else bl(30,0,60);bl(54,0,40,true)end
bl(452,0,64,true);bl(430,0,44,true)if aW.power then m({400,E,400,E-150,402,E-150,402,E,402,E-142,390,E-142,413,E-142});m({413,E-142,440,E-132,479,E-136})end
m({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});m({396,108,401,104,406,108,411,104,416,108});m({424,118,428,115,432,118,436,115,440,118})
else
local c=E-K
for cy=0,4 do
local b=E-cy*K
for h=0,9 do
local a=8+h*47
if b-K>60 then
if(h*3+cy+bj)%4==0 then az(a+12,b-K+14,24,K-34,3)end
m({a+24,b-20,a+24,b-K+14,a+24,b-K+26,a+12,b-K+26,a+36,b-K+26});m({a+12,b-K+14,a+36,b-K+14,a+36,b-20,a+12,b-20,a+12,b-K+14});m({a+9,b-19,a+39,b-19})
end
end
m({2,b,477,b});m({2,b-3,477,b-3})end
m({2,E,2,84});m({477,E,477,84})end
m({0,E+1,479,E+1});m({0,E+2,479,E+2})ah.hatch(0,E+4,479,E+4,470,E+18,-9,E+18,9)return ah.tidy(16)end
local function bg(u,I)
local o={I,u.cond,d.year,u.tp or 0,u.tenant and 1 or 0}for H,f in ipairs(ak.rooms(u))do o[#o+1]=table.concat(f,',')end
for H,an in ipairs(ak.UP)do o[#o+1]=u.up and u.up[an[1]]and'1'or'0'end
return table.concat(o,';')end
function G.facade(a,c,bv,aG)local a7=d.oy
c=c+a7;d.oy=0
local Z=0
for H,t in ipairs(bv)do Z=C(Z,t)end
local D,a6=F(20,y(80/Z)),F(18,y(46/#bv))if not aG then
d.box(a+8,c-62,68,62);for p=0,3 do for n=0,3 do if not(p==1 and n<#bv+Z-1)then d.box(a+15+n*15,c-56+p*15,8,9)else d.ink(a+15+n*15,c-56+p*15,8,9)end end end
d.oy=a7;return
end
local U=a+42-y(Z*D/2)for f,t in ipairs(bv)do
d.box(U,c-f*a6,t*D,a6+1)for n=1,t do if f==1 and n==1 then d.ink(U+y(D/2)-3,c-a6+5,6,a6-5)else d.ink(U+(n-1)*D+y(D/2)-3,c-f*a6+5,6,C(4,a6-10))end end
local aD=bv[f+1]or 0
if t>aD then
local i,l,aP=U+aD*D-3,U+t*D+3,c-f*a6
local e,am={},false
for h=0,aD==0 and 12 or 2 do local aT,p=i+h,l-h;if aT>p then break end;if am then aT,p=p,aT end;am=not am;e[#e+1]=aT;e[#e+1]=aP-h;e[#e+1]=p;e[#e+1]=aP-h end
if d.g.polyline then d.g:polyline(e)end
end
end
d.line(a,c,a+84,c)d.oy=a7
end
local function bE(a,c,bZ)d.cut(a,c,36,36);d.box(a,c,36,36);d.box(a+1,c+1,34,34);d.ink(a+9,c+16,18,4);d.ink(a+16,c+9,4,18)d.hit(a,c,36,36,bZ,'+')end
function G.screen(u,I)local p,Z,D,K,U,aG=bs(u)local e,o=d.person,A.Cities()[I]
if G.h~=u then G.h,G.f,G.c,G.up,G.pick,G.add=u,1,1,nil,false,nil end
G.f=aw(G.f,1,#p);G.c=aw(G.c,1,#p[G.f])d.header(d.Market.homeName(u),A.title(o)..j(false,' · condition ')..u.cond..j(false,'/10 · rooms ')..ak.total(u)..(aG and j(false,' of 12')or''))
local h=bg(u,I)if not as or as.k~=h then as={k=h,out=bS(u,I)}end
local a7=d.oy
d.oy=0
ah.show(as.out)for f,ab in ipairs(p)do for n in ipairs(ab)do
local a,c=U+(n-1)*D,E-f*K
if not G.up and not G.add and f==G.f and n==G.c then for k=3,5 do d.box(a+k,c+k,D-2*k,K-2*k)end end
d.hit(a,c,D,K,function()G.f,G.c,G.up,G.add,G.pick=f,n,nil,nil,false end,'room '..f..':'..n)end end
if aG then for f=1,#p+1 do if ak.canAdd(u,f)then
local t=p[f]and#p[f]or 0
local a,c=U+t*D+(f==1 and 8 or y(D/2)-18),E-f*K+y(K/2)-18
if f==#p+1 then a,c=U-46>4 and U-46 or 6,C(88,E-#p*K-38)elseif f==1 then a=F(438,a)end
bE(a,c,function()G.add,G.up,G.pick=f,nil,false end)end end end
d.oy=a7
if G.pick then
local B=0
for H,J in ipairs(ak.ROOMS)do if aG or not J[7]then
B=B+1
local a,c=8+(B-1)%2*234,412+y((B-1)/2)*39
d.btn(a,c,230,37,M(J[2])..' · $'..J[3],function()if ak.setRoom(u,G.f,G.c,J[1])then G.pick=false end end)end end
d.bottom(d.go('estate'));return
end
local t=0
for H,an in ipairs(ak.UP)do
if aG or an[1]~='garden'then
local a,c=8+t%4*117,412+y(t/4)*40
local dd=u.up and u.up[an[1]]local cC=({stove=j(false,'Heat'),garden=j(false,'Garden'),furn=j(false,'Furniture'),power=j(false,'Light'),pipes=j(false,'Water')})[an[1]]d.box(a,c,113,37);if G.up==an[1]then d.box(a+1,c+1,111,35);d.box(a+2,c+2,109,33)end
d.text(a+4,c+8,cC..(dd and' ●'or' $'..an[3]),105,17,true)d.hit(a,c,113,37,function()G.up,G.add=an[1],nil end,cC)t=t+1
end
end
local c=t>4 and 498 or 460
if G.add and ak.canAdd(u,G.add)then
local n=ak.addCost(I,G.add)d.bold(16,c,G.add==#p+1 and j(false,'A new floor')or G.add==1 and j(false,'An extension at the side')or j(false,'A room on floor ')..G.add,448,21)
d.wrap(j(false,'The house grows by a room, up to 12. You decide later what it will be.'),c+27,444,21,2)d.btn(8,c+76,464,56,j(false,'Build the room · ')..d.dollars(n),function()
local f=G.add
if ak.addRoom(u,I,f)then G.f,G.c,G.add=f,#u.r[f],nil end
end)elseif G.up then
local an
for H,r in ipairs(ak.UP)do if r[1]==G.up then an=r end end
d.bold(16,c,ak.upName(an,I),448,21)d.wrap(d.upper(M(an[4]))..(an[5]and d.year<an[5]and j(false,'. Available from ')..an[5]..j(false,'')or'')..'.',c+27,444,21,2)
if u.up and u.up[an[1]]then d.text(16,c+90,j(false,'Already there.'),448,19)else d.btn(8,c+76,464,56,j(false,'Install · $')..an[3],function()ak.buildKey(an[1])end)end
else
local X=p[G.f][G.c]local J
for H,r in ipairs(ak.ROOMS)do if r[1]==X then J=r end end
d.bold(16,c,ak.roomName(X)..(#p>1 and j(false,' · floor ')..G.f or''),448,21)d.wrap(J and d.upper(M(J[4]))..'.'or j(false,'Bare walls and a bucket of paint. Decide what it will be.'),c+27,444,21,2)
local cw=X=='work'and not u.tenant and u==bL.ownedHome[I]d.btn(8,c+76,cw and 228 or 464,56,J and j(false,'Change purpose')or j(false,'What will it be?'),function()G.pick=true end)if cw then d.btn(244,c+76,228,56,j(false,'An evening · 3 h'),ak.evening)end
local cz=ak.roomIncome(u,o)d.text(16,c+142,cz>0 and j(false,'Rooms let bring in $')..cz..j(false,' a week.')or aG and j(false,'The + sign on the picture adds a room.')or j(false,'A flat cannot grow: there are neighbours.'),448,17)
end
d.bottom(d.go('estate'))end
G.pen={frame=z,solid=x,shade=az,rows=aj,ball=av,ring=aa,person=ae,window=bx,plus=bE,DRAW=ao}P.reg('house',{reset=function()as=nil;G.h=nil end})
end
do
local d=P.V
local G,_,aQ,ah=d.House,d.Biz,d.Works,d.Iso
if not(G and _ and aQ)then return end
local y,F,C,af,aw=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local bn=math.ceil
local j=d.L
local A,c2=d.World,d.Town
local function M(L)return j(L[1],L[2])end
local s={f=1,c=1}d.Plant=s
local aE=G.pen
local z,x,az,aj,av,aa,ae,bx,bE=aE.frame,aE.solid,aE.shade,aE.rows,aE.ball,aE.ring,aE.person,aE.window,aE.plus
local m,aL=ah.path,ah.mark
local cn,ci=6,4
local cl={2,12,6,12,12,[9]=12}function s.limit(f)return cl[f.fmt]or 0 end
function s.has(f)return f~=nil and not f.illegal and cl[f.fmt]~=nil end
local cS={{'store',{false,'Storeroom'},{false,'supplies -5%'},{false,'supplies cost 5% less, up to two count'},0.10},
{'office',{false,'Office'},{false,'keeps order'},{false,'two more workshops or six more departments run without losses, up to two count'},0.12},{'canteen',{false,'Canteen'},{false,'work +6%, calm'},{false,'people work 6% better, a third fewer accidents and strikes'},0.10},
{'fix',{false,'Repair shop'},{false,'half the wear'},{false,'equipment wears out half as fast'},0.12},{'power',{false,'Engine house'},{false,'own power'},{false,'the plant runs on when the town has no power'},0.16},
{'lab',{false,'Drawing office'},{false,'price +$1'},{false,'goods sell for $1 more, up to two count'},0.18},{'dock',{false,'Loading bay'},{false,'delivery -50%'},{false,'delivery at half price, 5% more buyers'},0.12},
{'show',{false,'Show window'},{false,'buyers +8%'},{false,'8% more buyers, up to two count'},0.10},}local cV,cX={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local bz={{'bread',{false,'Bread and grocery'},'loaf',0.10,0,1.15,1},{'meat',{false,'Meat and fish'},'sausage',0.14,1,1.05,1},{'fruit',{false,'Fruit and greens'},'apple',0.08,0,1.05,1},{'wear',{false,'Clothes'},'coat',0.16,2,0.9,1},
{'shoes',{false,'Shoes and bags'},'boot',0.16,2,0.85,1},{'ware',{false,'Household goods'},'pot',0.12,1,0.95,1},{'toys',{false,'Toys and books'},'ball',0.12,1,0.85,2},{'beauty',{false,'Perfume and haberdashery'},'bottle',0.16,3,0.75,2},
{'furn',{false,'Furniture'},'chair',0.22,4,0.65,2},{'tech',{false,'Radio and appliances'},'radio',0.28,5,0.7,2,1925},{'jewel',{false,'Watches and gold'},'watch',0.34,7,0.5,3},{'cafe',{false,'Cafe'},'cup',0.14,1,1,1},
}local cW={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local aq,a1={},{}for H,J in ipairs(bz)do aq[J[1]]=J end
for H,J in ipairs(cS)do a1[J[1]]=J end
local a3={a=1,b=2,c=3}
local cU={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local cY={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local ck={{{false,'Forge and anvil'},{false,'Lathes'},{false,'Precision machines'},{false,'Stamping line'}},
{{false,'Hand looms'},{false,'Power looms'},{false,'Jacquard looms'},{false,'Automatic line'}},{{false,'Benches and saws'},{false,'Frame saw'},{false,'Joinery machines'},{false,'Cutting line'}},
{{false,'Ovens and vats'},{false,'Steam boilers'},{false,'Copper vats'},{false,'Bottling line'}},{{false,'Assembly tables'},{false,'Winding machines'},{false,'Precision benches'},{false,'Assembly line'}},
}local cZ={{false,'Counter'},{false,'Glass cases and a till'},{false,'Self-service'}}function s.gears(f)return _.retail(f)and cY or cU end
function s.gearName(f,t)return M((_.retail(f)and cZ or ck[f.prof or 1]or ck[1])[t])end
local function aM(q)local h,b=q:match('^(%a+)(%d*)$');return h,tonumber(b)or 1 end
s.split=aM
function s.works(h)return a3[h]~=nil or aq[h]~=nil end
function s.name(f,h)if h=='empty'then return j(false,'Empty space')end
if a3[h]then local l=_.branchDef(f.prof or 1);return(d.ru and l[6]or l[7])[a3[h]]end
return M((aq[h]or a1[h])[2])end
local c_={'ware','wear','furn','bread','tech'}local function b6(f)return _.FORMATS[f.fmt][4]end
function s.rooms(f)if f.r then return f.r end
local t,p=aw(f.level or 1,1,5),{{}}if f.fmt==9 then p={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif _.retail(f)then
local bo=c_[f.prof or 1]if bo=='tech'and d.year<1925 or f.fmt==1 and bo=='furn'then bo='ware'end
p[1][1]=bo.. 1
for H,J in ipairs(bz)do if#p[1]<t and J[1]~=bo and J[7]==1 then p[1][#p[1]+1]=J[1].. 1 end end
else for h=1,t do p[1][h]=({'a','b','c','a','b'})[h].. 1 end end
f.r=p
if not _.retail(f)then f.ext=f.ext or t-1 end
s.sync(f)return p
end
function s.total(f)local t=0;for H,p in ipairs(s.rooms(f))do t=t+#p end;return t end
function s.sync(f)local t=0
for H,p in ipairs(f.r)do for H,q in ipairs(p)do if s.works(aM(q))then t=t+1 end end end
f.level=C(1,t);f.st=nil
end
function s.stats(f)local p=s.rooms(f)local o=A.Cities()[f.cid]local bU=o and o.class or 1
if f.st and f.st.y==d.year and f.st.cl==bU then return f.st end
local J,cj=_.FORMATS[f.fmt],s.gears(f)local q={y=d.year,cl=bU,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local ba,bR={},{}for H,ab in ipairs(p)do for H,r in ipairs(ab)do
local h,b=aM(r)q.total=q.total+1
if s.works(h)then
local k,bf=cj[b]or cj[1],aq[h]q.n=q.n+1
ba[h]=(ba[h]or 0)+1
if ba[h]==1 then q.kinds=q.kinds+1 end
local bT=J[5]*J[6]*k[2]q.slots=q.slots+C(1,bn(J[5]*k[1]))
q.cap=q.cap+bT
local cb=bT*k[4]*C(0.35,1-0.09*(q.n-1))*(ba[h]>1 and(bf and 0.6 or 0.9)or 1)if bf then cb=cb*bf[6]*(bU<bf[7]and 0.5 or 1)end
q.dem=q.dem+cb
q.val=q.val+bT*(k[3]+(bf and bf[5]or 0))q.wear=q.wear+k[5]else bR[h]=(bR[h]or 0)+1 end
end end
local function i(h,au)return F(bR[h]or 0,au)end
q.val=af(q.val/C(1,q.cap))+(_.retail(f)and 0 or(q.kinds-1))+i('lab',2)q.dem=q.dem*(1+0.08*i('show',2)+0.05*i('dock',1))q.work=1+0.06*i('canteen',1)q.calm=1-0.33*i('canteen',1)q.wear=q.wear/C(1,q.n)*(i('fix',1)>0 and 0.5 or 1)
q.raw=1-0.05*i('store',2)q.del=i('dock',1)>0 and 0.5 or 1
q.power=i('power',1)>0
q.order=2*i('office',2)q.teams=_.retail(f)and bn(q.n/3)or q.n
q.keep=C(0,q.total-1)*C(1,af(J[11]*0.25))f.st=q
return q
end
function s.line(f)local N,ba={},{}for H,ab in ipairs(s.rooms(f))do for H,r in ipairs(ab)do local h=aM(r);if s.works(h)and not ba[h]then ba[h]=true;N[#N+1]=s.name(f,h)end end end
return table.concat(N,', ')end
local function a9(f)return d.person.cash+C(0,f.cash)end
local function cN(f,t,bZ)if a9(f)<t then d.err=j(false,'You need ')..d.dollars(t)..j(false,' in the cash box and wallet together.');return false end
return P.tx(function()_.payFrom(f,t);bZ();s.sync(f);return true end)end
local function dq(f,h)if a3[h]then return 0.10+0.05*a3[h]end
return aq[h]and aq[h][4]or a1[h][5]end
function s.roomCost(f,h)return C(6,af(b6(f)*dq(f,h)))end
function s.gearCost(f,b)return C(5,af(b6(f)*s.gears(f)[b][6]))end
function s.setRoom(f,i,n,h)local ab=s.rooms(f)[i]if not ab or not ab[n]or not(s.works(h)or a1[h])then return false end
local bG=aM(ab[n])if bG==h then return false end
if aq[h]and aq[h][8]and d.year<aq[h][8]then d.err=j(false,'Nobody sells that yet. Wait until ')..aq[h][8]..j(false,'.');return false end
if s.works(bG)and not s.works(h)and s.stats(f).n<=1 then d.err=j(false,'This is the last place where the business earns.');return false end
return cN(f,s.roomCost(f,h),function()ab[n]=s.works(h)and h.. 1 or h end)
end
function s.setGear(f,i,n,b)local ab=s.rooms(f)[i]local h,bG=aM(ab and ab[n]or'empty')local k=s.gears(f)[b]if not s.works(h)or not k or bG==b then return false end
if d.year<k[7]then d.err=j(false,'No such equipment yet. Wait until ')..k[7]..j(false,'.');return false end
return cN(f,s.gearCost(f,b),function()ab[n]=h..b;f.cond=F(10,f.cond+1)d.log(j(false,'Business'),f.name..': '..d.lower(s.gearName(f,b))..', '..d.lower(s.name(f,h))..'.')end)end
function s.canAdd(f,i)local p=s.rooms(f)if s.total(f)>=s.limit(f)or f.b then return false end
if i==#p+1 then return i<=ci and s.limit(f)>2 end
return p[i]~=nil and#p[i]<(i==1 and cn or#p[i-1])end
function s.job(f,i)local t=s.total(f)local n=af(b6(f)*0.36*(1+0.12*(t-1))*(i>1 and 1.15 or 1))local l=f.b
if l then return{cid=f.cid,i=2000+f.id,a='sec',fid=f.id,fl=l.fl,mw=C(1,bn(l.mw)),mat=0}end
return{cid=f.cid,i=2000+f.id,a='sec',fid=f.id,fl=i,mw=C(3,af(n*0.5/aQ.wage(f.cid))),mat=af(n*0.3)}end
function s.begin(at,ap)local f=aQ.firm(at.fid)if not f or not f.b and not s.canAdd(f,at.fl)then return false end
local a_=ap.crew and at.mat or ap.first
if a9(f)<a_ then return false,j(false,'You need ')..d.dollars(a_)..'.'end
if ap.crew and ap.crew>(f.workers or 0)-aQ.away(f)then return false,j(false,'There are no free workers.')end
return P.tx(function()_.payFrom(f,a_)
local T={k='shop',f=f.id,fl=at.fl,mw=at.mw}if ap.crew then T.cw={f=f.id,n=ap.crew};T.w=aQ.crewWeeks(at.mw,ap.crew)else local cG=ap.price-ap.first;T.w=ap.weeks;T.ct={n=M(ap.name),p=ap.n,r=cG,q=bn(cG/ap.weeks),d=ap.late,s=ap.scam,e=ap.early,t=ap.weeks}end
f.b=T
d.log(j(false,'Building'),f.name..j(false,': the extension has begun, weeks: ')..T.w..'.')return true
end)end
local function cE(f,i,ce)local p=s.rooms(f)if i>1 and(not p[i-1]or#(p[i]or{})>=#p[i-1])then i=1 end
p[i]=p[i]or{}
p[i][#p[i]+1]=ce
s.sync(f)end
function s.grow(f)local p=s.rooms(f)if s.total(f)>=s.limit(f)then return false end
local br={}for H,ab in ipairs(p)do for H,r in ipairs(ab)do br[aM(r)]=true end end
local h=not br.a and'a'or not br.b and'b'or not br.c and'c'or'a'
if _.retail(f)then h='bread';for H,J in ipairs(bz)do if not br[J[1]]and J[7]==1 then h=J[1];break end end end
for i=1,ci do if i==#p+1 or p[i]and#p[i]<(i==1 and cn or#p[i-1])then cE(f,i,h.. 1);return true end end
end
function s.shrink(f)local p=s.rooms(f)if s.total(f)<2 then return end
local bk=p[#p]local h=aM(bk[#bk])if s.works(h)and s.stats(f).n<=1 then return end
table.remove(bk);if#bk==0 then p[#p]=nil end
s.sync(f)end
local function cd(H,aK)for H,f in ipairs(_.firms)do
if f.b and f.cond>0 and aQ.tick(f.cid,f.b,aK)then
cE(f,f.b.fl,'empty');f.b=nil
f.lastEvent=j(false,'The extension is ready. Decide what it will be.')d.log(j(false,'Building'),f.name..j(false,': the extension is ready.'))if aK and not aK.stopReason then aK.stopReason=f.name..j(false,': the extension is ready.')end
end
end
end
local S={}function S.loaf(a,c)m({a,c,a,c-4,a+2,c-7,a+8,c-7,a+10,c-4,a+10,c,a,c});m({a+3,c-6,a+4,c-3});m({a+6,c-6,a+7,c-3})end
function S.sausage(a,c)for h=0,1 do x(a+1+h*5,c-9,3,8)end;m({a,c-11,a+10,c-11})end
function S.apple(a,c)av(a+4,c-3,3);m({a+4,c-6,a+6,c-9})end
function S.coat(a,c)m({a+3,c-10,a+7,c-10,a+10,c-6,a+8,c-5,a+8,c,a+2,c,a+2,c-5,a,c-6,a+3,c-10});m({a+5,c-10,a+5,c})end
function S.boot(a,c)x(a+1,c-9,4,7);x(a+1,c-3,9,3)end
function S.pot(a,c)x(a+1,c-6,8,6);m({a-1,c-5,a+11,c-5});m({a+1,c-8,a+8,c-8,a+5,c-8,a+5,c-10})end
function S.ball(a,c)aa(a+5,c-5,4);m({a+1,c-5,a+9,c-5})end
function S.bottle(a,c)for h=0,1 do z(a+h*6,c-6,4,6);m({a+2+h*6,c-6,a+2+h*6,c-10})end end
function S.chair(a,c)m({a+1,c,a+1,c-10,a+2,c-10,a+2,c-5,a+8,c-5,a+8,c,a+7,c,a+7,c-4,a+2,c-4,a+2,c})end
function S.radio(a,c)z(a,c-8,11,8);aa(a+4,c-4,2);m({a+8,c-6,a+8,c-2})end
function S.watch(a,c)aa(a+5,c-5,5);m({a+5,c-8,a+5,c-5,a+7,c-4})end
function S.cup(a,c)z(a+1,c-5,6,5);m({a+7,c-4,a+9,c-4,a+9,c-1,a+7,c-1});m({a+3,c-7,a+4,c-10})end
function S.radiator(a,c)for h=0,3 do m({a+h*3,c,a+h*3,c-9,a+h*3+1,c-9,a+h*3+1,c})end;m({a,c-8,a+10,c-8});m({a,c-2,a+10,c-2})end
function S.tool(a,c)x(a,c-10,9,4);x(a+3,c-6,2,6)end
function S.roll(a,c)aa(a+3,c-4,4);m({a+3,c-8,a+10,c-8,a+10,c,a+3,c})end
function S.crate(a,c)z(a,c-9,10,9);m({a,c-9,a+10,c});m({a,c,a+10,c-9})end
function S.can(a,c)for h=0,1 do z(a+h*6,c-8,5,8);x(a+h*6,c-6,5,3)end end
function S.battery(a,c)z(a,c-7,10,7);x(a+1,c-9,3,2);x(a+7,c-9,3,2);m({a,c-4,a+10,c-4})end
function S.wheel(a,c)aa(a+5,c-5,5);av(a+5,c-5,1)end
local function b8(a,g,c,aJ,t,dr)local bc=14
t=F(t or 9,y((g-6)/bc))local i=a+g-t*bc
for h=0,t-1 do if(h+(dr or 1))%4~=0 then S[aJ](i+h*bc,c-1)end end
m({i-2,c,a+g-2,c});m({i-2,c+1,a+g-2,c+1})
end
local a4={}a4[1]={function(a,g,o,b)m({a+6,b-28,a+10,o,a+18,o,a+22,b-28,a+6,b-28});z(a+4,b-14,20,14);aj(a+5,b-13,18,12,4)m({a+8,b-14,a+11,b-21,a+13,b-16,a+16,b-23,a+20,b-14})local k=a+F(g-18,44);x(k-2,b-14,16,3);x(k+2,b-11,7,5);x(k-1,b-6,13,6);ae(k-10,b)
end,function(a,g,o,b)local l=F(g-18,40)z(a+3,b-34,l,34);for h=1,y(l/5)-1 do m({a+3+h*5,b-32,a+3+h*5,b-13})end
x(a+1,b-35,l+4,3);x(a+1,b-14,l+4,4);az(a+4,b-24,l-2,10,2);ae(a+l+11,b-1,true)end,function(a,g,o,b)local l=F(g-14,44)
x(a+2,b-16,l,3);m({a+5,b-13,a+5,b,a+8,b-13});m({a+l-2,b-13,a+l-2,b,a+l-5,b-13})z(a-1+6,b-21,l-2,4);m({a+22,b-21,a+32,b-33,a+37,b-30,a+28,b-21,a+26,b-23});ae(a+l+7,b)end,function(a,g,o,b)m({a+2,b,a+2,b-22,a+6,b-29,a+15,b-32,a+24,b-29,a+28,b-22,a+28,b,a+2,b});m({a+9,b-6,a+9,b-15,a+15,b-19,a+21,b-15,a+21,b-6,a+9,b-6});az(a+10,b-14,10,7,2)
m({a+13,b-32,a+13,o});m({a+17,b-32,a+17,o})if g>56 then local k=a+g-20;m({k,b,k-2,b-8,k,b-17,k+14,b-17,k+16,b-8,k+14,b,k,b});m({k-1,b-5,k+15,b-5});m({k-1,b-12,k+15,b-12})end
ae(a+35,b)end,function(a,g,o,b)local l=F(g-6,54)x(a+3,b-15,l,3);m({a+6,b-12,a+6,b});m({a+l,b-12,a+l,b})
for h=0,2 do aa(a+22+h*5,b-20,4)end
m({a+l-6,b-15,a+l-6,b-28,a+l-14,b-32,a+l-18,b-26,a+l-11,b-26,a+l-14,b-32});ae(a+12,b-1,true)end,}a4[2]=function(a,g,o,b,l)local k=a+F(g-12,46)x(a+2,o+5,g-6,2);aa(a+14,o+6,6);aa(a+14,b-20,6)m({a+8,o+6,a+8,b-20});m({a+20,o+6,a+20,b-20})
x(a+5,b-13,40,4);x(a+7,b-9,5,9);x(a+37,b-9,5,9)z(a+8,b-26,13,13)if l==2 then for h=0,4 do m({a+24+h*4,b-13,a+24+h*4,b-25})end;m({a+22,b-25,a+42,b-25})elseif l==3 then aa(a+32,b-15,8);for h=0,5 do local i=h*1.05;m({a+32+8*math.cos(i),b-15+8*math.sin(i),a+32+10*math.cos(i+0.3),b-15+10*math.sin(i+0.3)})end
elseif l==4 then m({a+24,b-13,a+24,b-25,a+28,b-30,a+38,b-30,a+42,b-25,a+42,b-13});aa(a+33,b-21,3);m({a+33,b-30,a+33,b-36,a+37,b-36})else x(a+21,b-21,12,2);z(a+33,b-24,8,11)end
if g>58 then ae(a+g-9,b)end
end
a4[3]=function(a,g,o,b,l)
local n=a+10
x(n-3,b-38,6,34);x(n-7,b-4,26,4);z(n+3,b-37,15,10);x(n+9,b-27,3,7);x(n+2,b-15,18,3);aa(n+22,b-32,4)if l==2 then aj(n+4,b-36,13,8,2)elseif l==4 then aa(n+11,b-18,5)else x(n+7,b-19,8,4)end
if g>50 then ae(n+32,b-1,true)end
if g>70 then z(a+g-14,b-22,12,22);m({a+g-14,b-15,a+g-2,b-15});m({a+g-14,b-8,a+g-2,b-8})end
end
a4[4]=function(a,g,o,b,l,aJ)x(a+2,b-14,g-5,2);x(a+2,b-7,g-5,2)for h=0,y((g-8)/9)-1 do aa(a+7+h*9,b-9,2)end
m({a+6,b-5,a+6,b});m({a+g-8,b-5,a+g-8,b})
for h=0,y((g-26)/17)do S[aJ](a+4+h*17,b-15)end
local k=a+g-12
z(k-4,o+6,12,8);m({k+2,o+14,k+2,o+22,k-5,b-26,k-8,b-22,k-5,b-26,k-1,b-23})end
local bB={}bB[1]=function(a,g,o,b,aJ)local l=F(g-6,46)ae(a+l-8,b-10);z(a+7,b-23,9,3);m({a+12,b-20,a+12,b-17})
x(a+3,b-17,l,2);aj(a+4,b-14,l-2,14,5);z(a+4,b-15,l-2,15)end
bB[2]=function(a,g,o,b,aJ)local l=F(g-5,62)ae(a+l-5,b-10);z(a+l-22,b-25,10,8);m({a+l-22,b-25,a+l-19,b-29,a+l-12,b-29,a+l-12,b-25})z(a+3,b-17,l,17);m({a+3,b-4,a+3+l,b-4})
for h=0,y((l-6)/15)-1 do S[aJ](a+7+h*15,b-5)end
end
bB[3]=function(a,g,o,b,aJ)local l=g-22
for B=0,1 do for h=0,y(l/14)-1 do S[aJ](a+5+h*14,b-4-B*15)end;m({a+3,b-3-B*15,a+3+l,b-3-B*15})end
m({a+2,b,a+2,b-32,a+4+l,b-32,a+4+l,b})ae(a+g-7,b);m({a+g-17,b-11,a+g-15,b-4,a+g-11,b-4,a+g-10,b-11,a+g-17,b-11})
end
local aN={}function aN.store(a,g,o,b,q)for B=0,2 do for h=0,y((g-6)/13)-1 do if(h*2+B+q)%5~=0 and not(B==2 and h%2==1)then z(a+3+h*13,b-12-B*13,12,12);m({a+3+h*13,b-7-B*13,a+15+h*13,b-7-B*13})end end end
end
aN.office=aE.DRAW.office
function aN.canteen(a,g,o,b,q)
for h=0,g>60 and 1 or 0 do local k=a+6+h*34;ae(k,b-1,true);x(k+9,b-13,14,2);m({k+16,b-11,k+16,b});S.cup(k+11,b-14)end
m({a+g-12,b-20,a+g-3,b-20});bx(a+y(g/2)-8,o+6,16,14)end
function aN.fix(a,g,o,b,q)aE.DRAW.work(a,g,o,b,q);if g>58 then ae(a+g-7,b)end
end
function aN.power(a,g,o,b,q)local n=a+18
aa(n,b-18,15);aa(n,b-18,12);av(n,b-18,2)for h=0,2 do local i=h*1.05;m({n-12*math.cos(i),b-18-12*math.sin(i),n+12*math.cos(i),b-18+12*math.sin(i)})end
m({n,b-18,a+g-22,b-16});z(a+g-24,b-23,20,14);x(a+g-26,b-9,24,9);m({a+g-8,b-23,a+g-8,o});m({a+g-12,b-23,a+g-12,o})
end
function aN.lab(a,g,o,b,q)for h=0,g>62 and 1 or 0 do local k=a+4+h*36;m({k+12,b,k+17,b-14,k+22,b});m({k+8,b-12,k+24,b-32,k+28,b-28,k+12,b-8,k+8,b-12});m({k+14,b-16,k+22,b-26,k+23,b-21});ae(k+3,b)end
end
function aN.dock(a,g,o,b,q)z(a+g-34,b-40,32,40);aj(a+g-33,b-39,30,13,4)
S.crate(a+g-29,b-1);S.crate(a+g-17,b-1);S.crate(a+g-23,b-11);ae(a+g-44,b)if g>62 then S.crate(a+4,b-1);S.crate(a+4,b-11)end
end
function aN.show(a,g,o,b,q)z(a+3,o+8,g-8,b-o-16);m({a+8,o+30,a+22,o+12});m({a+13,o+32,a+27,o+14})
S.coat(a+14,b-12);av(a+19,b-25,2);m({a+19,b-12,a+19,b-9});S.chair(a+g-26,b-9);m({a+3,b-9,a+g-5,b-9})m({a+g-12,o+8,a+g-12,o+14,a+g-16,o+18,a+g-8,o+18,a+g-12,o+14})end
aN.empty=aE.DRAW.empty
local E,bP=404,88
local as
local function bs(f)
local p=s.rooms(f)local Z=0
for H,ab in ipairs(p)do Z=C(Z,#ab)end
local D=F(90,y(336/Z))local K=F(76,y((E-bP-54)/#p))return p,Z,D,K,240-y(Z*D/2)end
local function bk(f,a,g,c,dl)if dl then
local t=C(1,af(g/45))
local q=g/t
local u=a+g-20
x(u,c-60,11,60);x(u-2,c-62,15,3)if f.cond>0 and not f.conserved then for h=0,2 do aa(u+10+h*9,c-66-h*5,4+h)end end
aL({u-2,c-62,u+13,c-62,u+13,c,u-2,c})for h=0,t-1 do
local i=a+h*q
m({i,c,i,c-22,i+q,c,i,c});for k=1,3 do m({i+3,c-3-k*4,i+q*(1-(3+k*4)/22)-3,c-3-k*4})end
m({i+1,c-22,i+1,c});aL({i,c,i,c-22,i+q,c})end
x(a-4,c-2,g+8,4)else
local l=F(g+6,150)local i=a+y((g-l)/2)z(i,c-30,l,20);z(i+2,c-28,l-4,16);m({i+10,c-10,i+10,c-4});m({i+l-10,c-10,i+l-10,c-4})x(a-5,c-4,g+10,5);m({a-2,c-7,a+g+2,c-7})
end
end
local function bS(f)local p,Z,D,K,U=bs(f)local bb=_.retail(f)ah.begin(0,84,479,424,1,0,0,E)ah.at(0,0)for i=#p,1,-1 do
local Y=E-(i-1)*K
local O=Y-K
for n,r in ipairs(p[i])do
local a,h,t=U+(n-1)*D,aM(r)local q=f.id*3+i*5+n*3
local aZ,g,o,b=a+5,D-9,O+4,Y-5
if f.cond<5 then local k=a+8+q*7%(D-24);m({k,O+4,k+5,O+12,k+1,O+18,k+7,O+27})end
if a3[h]then
local aJ=cW[f.prof or 1][a3[h]]if t==1 then a4[1][f.prof or 1](aZ,g,o,b)elseif t==4 then a4[4](aZ,g,o,b,f.prof,aJ)else a4[t](aZ,g,o,b,f.prof)end
if K>60 then b8(aZ+g-(t==4 and 30 or 44),t==4 and 14 or 44,o+18,aJ,t==4 and 0 or 3,0)end
elseif aq[h]then
bB[t](aZ,g,o,b,aq[h][3])if t<3 then if K>58 then b8(aZ,g,o+14,aq[h][3],9,q);end;b8(aZ,g,o+(K>58 and 29 or 14),aq[h][3],9,q+2)end
else aN[h](aZ,g,o,b,q)end
if not bb then m({a+4,Y-4,a+D-4,Y-4})else local e={};for k=0,y((D-8)/8)do local L=a+4+k*8;for H,dB in ipairs({L,Y-4,L,Y-1,L,Y-4})do e[#e+1]=dB end end;m(e)end
x(a-(n==1 and 2 or 1),O,n==1 and 5 or 3,K)if n==#p[i]then x(a+D-2,O,5,K)end
x(a-2,Y-1,D+5,3)if i==#p or n>#p[i+1]then x(a-2,O-1,D+5,4)end
aL({a,O,a+D,O,a+D,Y,a,Y})end
local aD=p[i+1]and#p[i+1]or 0
if i<#p and#p[i]>aD then local e,l=U+aD*D+4,U+#p[i]*D;m({e,O-9,l,O-9,l,O-2});m({e,O-5,l,O-5})end
end
bk(f,U,#p[#p]*D,E-#p*K,not bb)if f.b then
local t=f.b.fl
local a=U+#(p[t]or{})*D+6
local c=E-(t-1)*K
if a+46<478 then m({a,c,a,c-56});m({a+40,c,a+40,c-56});for h=1,3 do m({a-3,c-h*17,a+43,c-h*17})end;m({a,c,a+40,c-17,a,c-34,a+40,c-51});x(a+8,c-22,16,4)end
end
m({14,E,14,E-62,24,E-66,24,E-62})ah.tree(466,0,52)if U>70 then if bb then ah.tree(44,0,46,true)else local b=E;av(28,b-4,4);av(58,b-4,4);z(38,b-26,28,18);aj(39,b-25,26,16,6);m({20,b-5,20,b-14,25,b-22,37,b-22,37,b-5,20,b-5})end end
m({0,E+1,479,E+1});m({0,E+2,479,E+2})ah.hatch(0,E+4,479,E+4,470,E+18,-9,E+18,9)return ah.tidy(16)end
local function bg(f)local o={f.id,f.cond<5 and 1 or 0,f.conserved and 1 or 0,d.year,f.b and f.b.fl or 0}for H,ab in ipairs(s.rooms(f))do o[#o+1]=table.concat(ab,',')end
return table.concat(o,';')end
function s.open(f)s.h=nil;for t,r in ipairs(_.firms)do if r==f then _.selIdx=t end end;d.err=nil;d.screen='plant'end
local function cK()local f=_.firms[_.selIdx];return s.has(f)and f or nil end
local function b7()local f=cK()
if not f then d.screen='business';return end
local p,Z,D,K,U=bs(f)if s.h~=f.id then s.h,s.f,s.c,s.add=f.id,1,1,nil end
s.f=aw(s.f,1,#p);s.c=aw(s.c,1,#p[s.f])local bb=_.retail(f)d.header(f.name,A.title(A.Cities()[f.cid])..j(false,' · rooms ')..s.total(f)..j(false,' of ')..s.limit(f)..j(false,' · equipment ')..f.cond..'/10')
local h=bg(f)if not as or as.k~=h then as={k=h,out=bS(f)}end
local a7=d.oy
d.oy=0
ah.show(as.out)if bb then d.bold(U+y(#p[#p]*D/2)-73,E-#p*K-29,f.fmt==9 and j(false,'STORE')or j(false,'SHOP'),146,15,true)end
for i,ab in ipairs(p)do for n in ipairs(ab)do
local a,c=U+(n-1)*D,E-i*K
if not s.add and i==s.f and n==s.c then for k=3,5 do d.box(a+k,c+k,D-2*k,K-2*k)end end
d.hit(a,c,D,K,function()s.f,s.c,s.add=i,n,nil end,'section '..i..':'..n)end end
if f.cond>0 then for i=1,#p+1 do if s.canAdd(f,i)then
local t=p[i]and#p[i]or 0
local a,c=U+t*D+(i==1 and 8 or y(D/2)-18),E-i*K+y(K/2)-18
if i==#p+1 then a,c=U-46>4 and U-46 or 6,C(88,E-#p*K-38)elseif i==1 then a=F(438,a)end
bE(a,c,function()s.add=i end)end end end
d.oy=a7
local c=412
local q=s.stats(f)local X,b=aM(p[s.f][s.c])
if s.add and s.canAdd(f,s.add)then
local at=s.job(f,s.add)d.bold(16,c,s.add==#p+1 and j(false,'A new floor')or s.add==1 and j(false,'An extension at the side')or j(false,'An extension on floor ')..s.add,448,21)d.wrap(j(false,'Contractors or your own workers build it. You decide what goes in when it is done.'),c+28,444,21,2)
d.btn(8,c+80,464,54,j(false,'Choose builders · about ')..d.dollars(aQ.usual(f.cid,at)),function()aQ.tender(at)end)else
d.bold(16,c,s.name(f,X)..(#p>1 and j(false,' · floor ')..s.f or''),448,21)local ca
if s.works(X)then
local k,J=s.gears(f)[b],_.FORMATS[f.fmt]ca=s.gearName(f,b)..j(false,'. Places: ')..C(1,bn(J[5]*k[1]))..j(false,', output up to ')..af(J[5]*J[6]*k[2])..j(false,' a week.')..(aq[X]and(A.Cities()[f.cid].class or 1)<aq[X][7]and j(false,' The town is small, few buy.')or'')
else ca=a1[X]and d.upper(M(a1[X][4]))..'.'or j(false,'Bare walls and an echo. Decide what it will be.')end
d.wrap(ca,c+28,444,21,2)local cP=s.works(X)d.btn(8,c+80,cP and 228 or 464,54,X=='empty'and j(false,'What will it be?')or j(false,'Purpose'),function()s.mode='room';d.screen='plant_pick'end)
if cP then d.btn(244,c+80,228,54,j(false,'Equipment'),function()s.mode='gear';d.screen='plant_pick'end)end
end
if f.b then
local cO=f.b.st or f.b.cw and f.b.cw.n<1
d.text(16,c+146,cO and j(false,'The building has stopped.')or j(false,'Being built. Weeks left: ')..f.b.w..(f.b.ct and f.b.ct.r>0 and j(false,', still to pay ')..d.dollars(f.b.ct.r)or'')..'.',448,18)
if cO then d.btn(268,c+138,204,42,j(false,'Find people'),function()aQ.tender(s.job(f,f.b.fl))end)end
else d.text(16,c+146,j(false,'Places for workers ')..q.slots..j(false,', price bonus $')..q.val..'.',448,18)end
local dj=(f.hasManager and({2,3,12})[f.mgrTier]or 1)+q.order
d.wrap(q.teams>dj and j(false,'Too much for one: a third of the income is lost. Get a manager or an office.')or bb and j(false,'Different departments sell more than equal ones.')or j(false,'Different goods raise the price; the town buys less of the same.'),c+172,444,20,2)
d.btn(8,c+218,228,52,j(false,'To a trade fair'),function()if d.Trip then d.Trip.owner(f)end end)if bb then d.btn(244,c+218,228,52,j(false,'Cash and staff'),function()d.open('business',1)end)else d.btn(244,c+218,228,52,j(false,'Land around'),function()c2.showFirm(f)end)end
d.bottom(function()d.open('business',1)end)end
local function bi()local f=cK()if not f then d.screen='business';return end
local ab=s.rooms(f)[s.f]local r=ab and ab[s.c]if not r then d.screen='plant';return end
local X,b=aM(r)local cq=d.go('plant')if s.mode=='gear'and s.works(X)then
d.header(j(false,'Equipment'),s.name(f,X))local c=78
for t,k in ipairs(s.gears(f))do
local dh=d.year<k[7]d.card(8,c,464,116)d.bold(18,c+8,s.gearName(f,t),440,20)local N=af((k[2]-1)*100)local o={}if N~=0 then o[#o+1]=j(false,'output ')..(N>0 and'+'or'')..N..'%'end
if k[1]<1 then o[#o+1]=j(false,'half the people')end
if k[3]>0 then o[#o+1]=j(false,'price +$')..k[3]end
if k[4]>1 then o[#o+1]=j(false,'buyers +')..af((k[4]-1)*100)..'%'end
if k[5]>1 and#o<3 then o[#o+1]=j(false,'faster wear')end
d.wrap(#o>0 and d.upper(table.concat(o,', '))..'.'or j(false,'Cheap and simple. Nothing to break.'),c+34,440,18,2)if t==b then d.text(18,c+84,j(false,'Installed now'),440,18)elseif dh then d.text(18,c+84,j(false,'Available from ')..k[7]..j(false,''),440,18)
else d.btn(264,c+70,200,42,j(false,'Buy · ')..d.dollars(s.gearCost(f,t)),function()if s.setGear(f,s.f,s.c,t)then d.screen='plant'end end)end
c=c+124
end
d.wrap(j(false,'Old equipment goes for scrap. The firm pays first, then your wallet.'),c+4,444,21,2)
d.bottom(cq);return
end
d.header(j(false,'What will it be?'),j(false,'cash and wallet: ')..d.dollars(a9(f)))local ai={}if _.retail(f)then for H,J in ipairs(bz)do ai[#ai+1]={J[1],J[8]and d.year<J[8]and j(false,'from ')..J[8]..j(false,'')or(A.Cities()[f.cid].class or 1)<J[7]and j(false,'town too small')or J[5]>0 and j(false,'dearer by $')..J[5]or j(false,'bought daily')}end
else for H,h in ipairs({'a','b','c'})do ai[#ai+1]={h,j(false,'workshop')}end end
for H,h in ipairs(_.retail(f)and cX or cV)do ai[#ai+1]={h,M(a1[h][3])}end
for B,J in ipairs(ai)do
local a,c=8+(B-1)%2*234,76+y((B-1)/2)*67
d.card(a,c,230,61,function()if J[1]==X or s.setRoom(f,s.f,s.c,J[1])then d.screen='plant'end end)
d.bold(a+10,c+7,s.name(f,J[1]),212,18)d.text(a+10,c+34,(J[1]==X and j(false,'now')or d.dollars(s.roomCost(f,J[1])))..' · '..J[2],212,16)end
d.bottom(cq)end
P.reg('plant',{reset=function()as=nil;s.h=nil end,week_end=cd,extra=function()
local N={}for H,f in ipairs(_.firms)do if f.r then N[f.id]={r=f.r,b=f.b,x=f.ext,d=f.deal}end end
return{f=N}end,setExtra=function(a)for H,f in ipairs(_.firms)do local i=a.f and a.f[f.id];if i then f.r,f.b,f.ext,f.deal=i.r,i.b,i.x,i.d;s.sync(f)end end
end,
screens={plant=b7,plant_pick=bi},})
end
do
local d=P.V
local ac,aB,bC,c3=d.Scene,d.Jobs,d.Transit,d.Week
if not(ac and aB and bC)then return end
local y,F,C,af,aw=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local j=d.L
local A,by,bN,ag=d.World,d.Civic,d.Know,d.Hero
local V=ac.dice
local function M(L)return j(L[1],L[2])end
local function W()return d.elapsed or 0 end
local v={cur=nil,next=21,no=0,road=0,work=14,count=0}d.Trip=v
function v.away()local n=v.cur;return n~=nil and A.S(d.hero)==n.c end
function v.hotel(I)local n=v.cur;if d.Runs and d.Runs.cur and d.Runs.cur.at and I==d.Runs.cur.to then return true end;return n~=nil and I~=nil and I==n.c and W()<=n.e+1 end
local function bt()local n=v.cur;return n and C(0,n.e-W())or 0 end
local aY={work={{false,'to another plant'},{false,'They are starting a new shop and need someone who has seen one run.'},5},
study={{false,'on a course'},{false,'They teach new methods, feed you in a canteen and give a mark at the end.'},8},fair={{false,'to a trade fair'},{false,'Pavilions, a band and people with cards. Show the goods and look at what others have.'},4},
audit={{false,'on an inspection'},{false,'The papers there do not add up. Sort it out quietly.'},5},aid={{false,'to help out'},{false,'They are short of hands: many sick and few doctors.'},6},
}v.KIND=aY
local c0={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local bK={{{false,'Take their machine apart'},4,22,3,4,{craft=2},{false,'One part was left over. The machine runs faster.'},{stress=6},{false,'Seven parts were left over. The whole shop put it back by evening.'},'work'},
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
}v.ACT=bK
local cm={{false,'engineer'},{false,'foreman'},{false,'bookkeeper'},{false,'buyer'},{false,'laboratory assistant'}}local function bV(i,l)local dx,Y=A.xy(A.Cities()[i].cells[1]);local dy,dz=A.xy(A.Cities()[l].cells[1])
return C(1,math.abs(dx-dy)+math.abs(Y-dz))end
local function b1(i,l)local a5
for H,bF in ipairs(bC.listTickets(i,l))do if bF.hours>0 and bF.seats>=0 and(not a5 or bF.hours<a5)then a5=bF.hours end end
return aw(a5 or af(bV(i,l)*0.6),2,30)
end
v.hours=b1
function v.place(ay,X)local de=A.Cities()[ay]local ai={}for I,o in ipairs(A.Cities())do
if I~=ay and not o.ghost and o.country==de.country then
local ad=X=='work'and(o.now or 0)>0 or X=='study'and o.services and o.services[2]and o.services[2].open>0
or X=='fair'and o.class>=2 or X=='audit'or X=='aid'if ad then ai[#ai+1]={I,bV(ay,I)-o.class*(X=='fair'and 14 or 3)+V(16)}end
end
end
if#ai==0 then return nil end
table.sort(ai,function(i,l)return i[2]<l[2]end)return ai[V(F(3,#ai))][1]
end
local function dk()local B,e=aB.current,d.person
if not B or v.cur or W()<v.next or(B.weeksWorked or 0)<3 or(e.illness or 0)>0 or A.S(d.hero)~=B.cid then return false end
if(d.Politics and d.Politics.mayorCid>0)or(B.tier or 1)<2 and V(4)>1 then return false end
local b2=c0[aB.role(B.roleId)[2]]if not b2 then return false end
local h=b2[V(#b2)]local I=v.place(B.cid,h)if not I then return false end
v.next=W()+75+V(60)return ac.push('trip_offer',{c=I,k=h,m=C(2,af(B.weeklyPay*0.06)),n=aY[h][3]+V(3)})
end
local function bD(I,X,be,c8,bX)local ay=A.S(d.hero)local u=b1(ay,I)v.cur={c=I,h=ay,k=X,s=W(),e=W()+be+y(u/20),p=0,n=5+y(be/2),d=-1,u={},f=bX,m=c8}local B=aB.current
if B and not bX then B.leaveUntil=v.cur.e+4 end
v.quiet=true
local ad=bC.ride(u,'ride',A.Cities()[I].cells[1])v.quiet=nil
if not ad then v.cur=nil;return false end
v.cur.e=W()+be
if B and not bX then B.leaveUntil=v.cur.e+4 end
d.Items.syncHousing()d.log(j(false,'Business trip'),A.title(A.Cities()[I])..', '..M(aY[X][1])..j(false,', days: ')..be..'.')
return true
end
v.go=bD
function v.shift()local n,B,e=v.cur,aB.current,d.person
if not n or W()>n.e then return 0 end
if B and not n.f then B.lastShiftDay=W();B.shiftsDone=(B.shiftsDone or 0)+1 end
if n.d~=W()then n.p=n.p+1;e.energy=C(0,e.energy-14)end
e.cash=e.cash+(n.m or 0)return 1
end
function v.act(ar)local n,i,e=v.cur,bK[ar],d.person
if not n or not v.away()or n.u[ar]then return false end
if W()>n.e then d.err=j(false,'Time is up, go home.');return false end
if e.energy<i[3]+4 then d.err=j(false,'Not enough energy. Sleep on it.');return false end
if i[6]=='gift'and e.cash<4 then d.err=j(false,'You need $4.');return false end
if not c3.spend(i[2]*60)then return false end
return P.tx(function()n.u[ar]=1
e.energy=C(0,e.energy-i[3])local ad=i[5]==0 or V(12)<=(e.stats[i[5]]or 5)+2
local bq,b9,a8=ad and i[6]or i[8],ad and i[7]or i[9],ad and i[4]or 0
local q=M(b9)local c5=aB.current and aB.current.craftId or 11
if bq=='pal'then
local t=by.mayor({originId=n.c*31+ar*7+W()})bN.addContact(t,M(cm[V(#cm)]),n.c,14)q=q..j(false,' A new acquaintance: ')..t..'.'elseif bq=='bribe'then
local t=8+V(10);e.cash=e.cash+t;e.mood=C(0,(e.mood or 60)-8);q=q..' +$'..t..'.'if V(100)<=25 and d.EduLaw then d.EduLaw.openCase(n.c,j(false,'A bribe at an inspection'),90,14,3);q=q..j(false,' You were seen.')end
elseif bq=='gift'then e.cash=e.cash-4;n.g=1
elseif bq then
local r={}for h,L in pairs(bq)do if h=='p'then a8=L elseif h=='craft'then r.craft={c5,L}else r[h]=L end end
q=q..' '..ac.fx(e,r,{})end
if a8~=0 then n.p=C(0,n.p+a8);if a8>0 then n.d=W()end end
v.msg=q..(a8~=0 and j(false,' Task: ')..(a8>0 and'+'or'')..a8..'.'or'')
return true
end)end
function v.grade()local n=v.cur;local k=n.p/n.n;return k<0.6 and 1 or k<1 and 2 or k<1.5 and 3 or 4 end
local function dc()local n,B,e=v.cur,aB.current,d.person
local b=v.grade()v.cur,v.msg=nil,nil
v.count=v.count+1
local q=''
if n.g then
for H,h in ipairs(bN.contacts)do if h.cid==n.h then h.trust=aw((h.trust or 20)+3,0,100)end end
if d.Family and d.Family.p then d.Family.p.love=F(100,(d.Family.p.love or 50)+6)end
e.mood=aw((e.mood or 60)+4,0,100)q=j(false,' The presents were welcome.')
end
if n.f then
for H,f in ipairs(d.Biz.firms)do if f.id==n.f then
local au=({1,1.12,1.25,1.4})[b]if au>1 then f.deal={m=au,w=8};q=q..j(false,' Orders: sales +')..af((au-1)*100)..j(false,'% for eight weeks.')end
end end
elseif B then
local b5=af(B.weeklyPay*({0,0.1,0.25,0.45})[b])if b5>0 then e.cash=e.cash+b5;q=q..j(false,' Bonus $')..b5..'.'end
local aW=({0,1,3,6})[b]+(n.k=='study'and b>1 and 3 or 0)if aW>0 then ag.gainCraft(e,B.craftId or 3,aW);q=q..' '..ag.craftName(B.craftId or 3)..' +'..aW..'.'end
if b==4 or b==3 and n.k=='study'then
e.hasRec=true
if(B.raises or 0)<6 then B.basePay=(B.basePay or B.weeklyPay)+(b==4 and 3 or 2);B.raises=(B.raises or 0)+1;B.weeklyPay=aB.effectivePay(e,B.basePay,B.craftId or 3);q=q..j(false,' Your pay is now $')..B.weeklyPay..j(false,' a week.')end
elseif b==1 then e.stress=F(100,(e.stress or 0)+10);v.next=W()+90 end
B.leaveUntil=0
end
d.log(j(false,'Business trip'),({j(false,'Back with nothing.'),j(false,'It went as usual.'),j(false,'The job is done.'),j(false,'A brilliant trip.')})[b])
ac.push('trip_end',{c=n.c,g=b,m=q})end
function v.back()local n=v.cur
if not n then return false end
return P.tx(function()local I=A.S(d.hero)v.quiet=true
local ad=I==n.h or bC.ride(b1(I or n.c,n.h),'ride',A.Cities()[n.h].cells[1])v.quiet=nil
if not ad then return true end
dc();d.Items.syncHousing()d.screen=ac.q[1]and'scene'or'place'return true
end)end
function v.owner(f)local ay,e=A.S(d.hero),d.person
if v.cur then d.err=j(false,'You are on a trip already.');return false end
if not ay or ay~=f.cid then d.err=j(false,'The samples are in the firm\'s store: go there first.');return false end
if f.deal then d.err=j(false,'Orders from the last fair are not done yet.');return false end
local I=v.place(ay,'fair')if not I then d.err=j(false,'No fairs nearby: it takes a bigger town in your country.');return false end
local a_=14+af(bV(ay,I)*1.2)+4*aY.fair[3]
d.confirm(j(false,'Take the goods to a trade fair?'),A.title(A.Cities()[I])..j(false,', days: ')..aY.fair[3]..j(false,'. Tickets, a stall and a hotel: ')..d.dollars(a_)..j(false,'. The better it goes, the more orders you get for eight weeks.'),function()
if e.cash+C(0,f.cash)<a_ then d.err=j(false,'You need ')..d.dollars(a_)..'.';return end
aB.guardLeaveTown(A.Cities()[I].cells[1],function()P.tx(function()d.Biz.payFrom(f,a_);if bD(I,'fair',aY.fair[3],0,f.id)then d.screen='mission'end;return true end)end)
end,j(false,'Go'))end
ac.add({trip_offer={must=true,t={false,'A business trip'},x={false,'You are called to the office. "Pack your things. The town is {c}. We pay the ticket and the hotel, plus a daily allowance, and your room at home will wait."'},
o=function(H,i)local h=aY[i.k]return{{{'Ехать '..M(h[1])..' · дней '..i.n..', по $'..i.m,'Go '..(h[1][2]or'')..' · '..i.n..' days, $'..i.m..' each'},function()v.no=0;if not bD(i.c,i.k,i.n,i.m)then return false end;if d.person.alive then d.screen='scene'end;return M(h[2])end,{false,'You have arrived. Your tasks are under "Place".'}},
{{false,'Ask for a bigger allowance'},function(e)if V(12)<=(e.stats[5]or 5)+1 then i.m=i.m+C(1,af(i.m*0.6))else e.stress=F(100,(e.stress or 0)+4)end
if not bD(i.c,i.k,i.n,i.m)then return false end;if e.alive then d.screen='scene'end;return j(false,'The allowance: $')..i.m..'. '..M(h[2])end,{false,'You bargained and went.'}},
{{false,'Refuse'},function(e)v.no=v.no+1;v.next=W()+45*v.no;e.stress=F(100,(e.stress or 0)+3);return v.no>1 and j(false,'They wrote it down. You will be asked less often.')or''end,{false,'The director\'s nephew went. They lost both him and the suitcase.'}},
}end},trip_end={must=true,quiet=true,t={false,'Home again'},x={false,'The town of {c} is behind the carriage window. {m}'},more=nil,o=function(H,i)return{{({{false,'Say nothing about it'},{false,'Tell it in two words'},{false,'Tell it over supper'},{false,'Tell it for a week'}})[i.g],{mood=i.g*3,stress=-4},({{false,'They only asked about the weather. It was good.'},{false,'"Fine," you said. They understood.'},{false,'Everyone listened. Even the kettle.'},{false,'By Friday the story had grown a bear.'}})[i.g]}}end},
road_chess={t={false,'A fellow traveller with chess'},x={false,'The old man opposite sets up his chessmen. A salt cellar stands for a rook and a thimble for the queen.'},
o={{{false,'Play'},function(e,i)local ad=V(12)<=(e.stats[4]or 5)+1;return ac.fx(e,{mood=ad and 10 or 5,stress=-8},i)..(ad and j(false,' You took the thimble. The old man raised his hat.')or j(false,' Checkmated by a salt cellar.'))end},{{false,'Ask about his life'},{trust=3,mood=6},{false,'He has travelled this road forty times and never once looked out of the window.'}},{{false,'Sleep'},{energy=10},{false,'You dreamt you were a knight.'}}}},
road_cards={t={false,'Merry company'},x={false,'Three men in caps offer a game, "just for fun, a dollar a go". They have their own pack, and it is warm.'},
o={{{false,'Play · $6'},function(e,i)if e.cash<6 then d.err=j(false,'You need $6.');return false end;local ad=V(10)<=2;return ac.fx(e,{cash=ad and 14 or-6},i)..(ad and j(false,' They did not expect it. You got off early.')or j(false,' Five aces. You saw all five.'))end},{{false,'Call the conductor'},{fame=2,stress=3},{false,'The conductor sat down as the fourth.'}},{{false,'Turn to the window'},{mood=2},{false,'In the window there are a field, a cow and no tricks.'}}}},
road_child={t={false,'Somebody\'s child'},x={false,'A boy of about five sat down and said his mother "will be right back". That was two stops ago.'},
o={{{false,'Look for the mother'},{energy=-12,trust=5,fame=3,mood=8},{false,'You found her in the dining car. She was looking for him there.'}},{{false,'Feed him a pie and wait · $1'},{cash=-1,mood=10},{false,'The mother came. The boy introduced you as an old friend.'}},{{false,'Hand him to the guard'},{stress=3},{false,'The guard sighed and took out a second mug.'}}}},
road_stop={t={false,'Not moving'},x={false,'Snow on the line ahead, or a fallen tree, or a sleeping signalman. Opinions differ. Two hours already.'},
o={{{false,'Go and clear the way'},{energy=-20,fame=3,mood=6},{false,'It was the sleeping signalman. You cleared him too.'}},{{false,'Make tea for everybody'},{trust=4,mood=6,stress=-5},{false,'By the time you left, the carriage was one family. A rather loud one.'}},{{false,'Quarrel with the train master'},{stress=6},{false,'He agreed with everything. The train stayed where it was.'}}}},
road_case={t={false,'The wrong suitcase'},x={false,'You open the suitcase and the things are not yours: sheet music, a tailcoat and a live tortoise.'},o={{{false,'Take it back to the station'},{mood=8,fame=3,energy=-6},{false,'The violinist wept and hugged the tortoise. You got tickets and your own case.'}},{{false,'Sell the tailcoat'},{cash=11,mood=-6},{false,'You let the tortoise go. It left without looking back, by evening.'}}}},
road_song={t={false,'A song to the bend'},x={false,'Your companion sings. Loudly, and always the same song. The town is still far.'},o={{{false,'Sing along'},{mood=10,stress=-10},{false,'By the end of the road there were two voices and one sore throat.'}},{{false,'Suggest another song'},function(e,i)return ac.fx(e,V(2)==1 and{mood=8,trust=3}or{stress=4},i)..j(false,' He knew that one too. The tune was the same.')end},{{false,'Bear it'},{stress=5},{false,'At night you caught yourself on the second verse.'}}}},
road_buffet={t={false,'A five-minute stop'},x={false,'Boiled potatoes with dill are sold on the platform. You can smell them from the last carriage. The whistle has gone once.'},
o={{{false,'Run for the potatoes · $1'},function(e,i)if e.cash<1 then d.err=j(false,'You need $1.');return false end;local ad=V(12)<=(e.stats[3]or 5)+3;return ac.fx(e,ad and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},i)..(ad and j(false,' You made it. The whole carriage envies you.')or j(false,' You caught the train at a run, potatoes in your cap.'))end},{{false,'Buy from the window · $2'},{cash=-2,satiety=20,rations=1},{false,'You got a pickled cucumber and some advice.'}},{{false,'Just smell it'},{mood=2,satiety=-3},{false,'That is a little like eating.'}}}},
road_talk={t={false,'Talk in the dark'},x={false,'The light went out. A voice from above suddenly asked: "Would you change your life if they let you?"'},
o={{{false,'"I would"'},{mood=-3,stress=-8},{false,'"So would I," came the answer. It helped you both.'}},{{false,'"No"'},{mood=10},{false,'You were surprised how fast you said it.'}},{{false,'Pretend to be asleep'},{stress=2},{false,'In the morning everybody pretended they had slept.'}}}},
job_boss={t={false,'In charge'},x={false,'The boss is ill and left you the keys, the stamp and a note: "Just don\'t touch anything."'},o={{{false,'Put things in order'},function(e,i)local ad=V(12)<=(e.stats[4]or 5)+2;return ac.fx(e,ad and{fame=3,cash=6,energy=-14}or{stress=10},i)..(ad and j(false,' The boss came back and could find nothing for a week. Then he saw that everything was in its place.')or j(false,' You touched something.'))end},{{false,'Touch nothing'},{stress=-4,mood=3},{false,'The stamp lay there for a week. The world did not end.'}},{{false,'Send everyone home early'},{trust=8,stress=-6},{false,'They will remember you at every anniversary.'}}}},
job_new={t={false,'The new one'},x={false,'A newcomer has been put next to you. They write down every word you say, including "oops".'},o={{{false,'Teach properly'},function(e,i)local B=aB.current;return ac.fx(e,{energy=-10,trust=5,craft={B and B.craftId or 3,2}},i)end,{false,'While explaining you found your own mistake, ten years old.'}},{{false,'Send for a square drill'},{mood=10},{false,'Back by evening. With a square drill.'}},{{false,'Let them just watch'},{stress=-3},{false,'A month later they worked with your gestures.'}}}},
job_idea={t={false,'A mistake in the drawing'},x={false,'According to the drawing the pipe goes through the chief accountant. Three people have signed it.'},o={{{false,'Say it aloud'},{fame=4,stress=5,mood=6},{false,'Silence. Then the accountant shook your hand.'}},{{false,'Correct it quietly'},{energy=-8,craft={6,2}},{false,'The pipe went round. Nobody ever knew the risk.'}},{{false,'Sign as the fourth'},{stress=8},{false,'The pipe was laid. The accountant was moved.'}}}},
job_feast={t={false,'The firm\'s anniversary'},x={false,'Tables are laid and the wall newspaper is up. It has your portrait. The nose is clearly not yours.'},o={{{false,'Propose a toast'},function(e,i)local ad=V(12)<=(e.stats[5]or 5)+2;return ac.fx(e,ad and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},i)..(ad and j(false,' Even the accounts office laughed.')or j(false,' The toast was longer than the patience.'))end},{{false,'Dance'},{mood=14,energy=-10,stress=-10},{false,'You did not know you could. Now everybody knows.'}},{{false,'Eat and watch'},{satiety=35,mood=4},{false,'The salad was the best speaker of the night.'}}}},
})local bA={'chess','cards','child','stop','case','song','buffet','talk'}function v.met(u)if v.quiet or d.Runs and d.Runs.quiet or u<3 or W()<v.road or V(100)>55 or not d.person.alive then return end
local h=bA[V(#bA)]if h==v.last then h=bA[V(#bA)]end
if ac.push('road_'..h,{c=A.S(d.hero)})then v.last=h;v.road=W()+6;d.screen='scene'end
end
local co={'job_boss','job_new','job_idea','job_feast'}local function cd()if dk()then return end
local B=aB.current
if B and not v.cur and W()>=v.work and(B.weeksWorked or 0)>=2 and V(3)==1 then
local h=co[V(#co)]if h~=v.lastw and ac.push(h,{f=V(2)==1})then v.lastw=h;v.work=W()+40+V(30)end
end
end
local function c9(H,aK)local n=v.cur
if not n then return end
local bd=A.S(d.hero)if W()==n.e and bd==n.c and aK and not aK.stopReason then aK.stopReason=j(false,'The business trip is over. Time to go home.')end
if W()>n.e+4 then
v.cur=nil
d.log(j(false,'Business trip'),j(false,'You did not come back in time.'))if bd~=n.h then d.Items.onHexEnter(d.hero)end
end
end
local function b7()local n=v.cur
if not n then d.screen=A.S(d.hero)and'place'or'map';return end
local aD=W()>=n.e
d.header(j(false,'Business trip'),A.title(A.Cities()[n.c])..j(false,' · days left ')..bt())d.bold(16,76,j(false,'Done'),100,19)for h=1,n.n do local g=y(300/n.n);local a=120+(h-1)*g;if h<=n.p then d.ink(a,80,g-5,14)else d.box(a,80,g-5,14)end end
d.bold(424,76,n.p..'/'..n.n,50,19)local c=d.wrap(v.msg or M(aY[n.k][2])..j(false,' A working day without extra tasks still gives one point.'),106,444,22,5)+8
if v.away()then
for ar,i in ipairs(bK)do
if(not i[10]or i[10]==n.k)and c<560 then
local cv=n.u[ar]d.card(8,c,464,58,not cv and not aD and function()v.act(ar)end or nil)d.bold(18,c+6,M(i[1]),440,18)d.text(18,c+31,cv and j(false,'done')or i[2]..j(false,' h · energy -')..i[3]..(i[4]>0 and j(false,' · task +')..i[4]or i[4]<0 and j(false,' · task ')..i[4]or'')..(i[5]>0 and j(false,' · with luck')or''),440,16)
c=c+64
end
end
else d.wrap(j(false,'You are not in the town you were sent to. You can go home from here, the fare is paid.'),c,444,24);c=c+80 end
local b=v.grade()d.btn(8,622,464,58,j(false,'Go home · ')..({j(false,'failed'),j(false,'so-so'),j(false,'good'),j(false,'brilliant')})[b],function()
if aD or b>=3 then v.back()else d.confirm(j(false,'Go home early?'),j(false,'The job is not done: there will be hardly any bonus.'),v.back,j(false,'Go home'))end
end)d.bottom(d.go('place'))
end
P.reg('trips',{reset=function()v.cur,v.msg,v.next,v.no,v.road,v.work,v.count=nil,nil,21,0,0,14,0 end,week_end=cd,day_step=c9,extra=function()return{c=v.cur,n=v.next,o=v.no,r=v.road,w=v.work,k=v.count}end,
setExtra=function(a)v.msg=nil;v.cur,v.next,v.no,v.road,v.work,v.count=a.c,a.n or W()+21,a.o or 0,a.r or 0,a.w or W()+14,a.k or 0;if v.cur then d.Items.syncHousing()end end,deal_cards=function(cr)local n=v.cur
if n then cr[#cr+1]={j(false,'Business trip, ')..A.title(A.Cities()[n.c])..': '..n.p..'/'..n.n..j(false,', days ')..bt(),d.go('mission')}end
end,screens={mission=b7},})
end
do
local d=P.V
local y,F,C,af,aw=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local j,al=d.L,d.roll
local A,by,bN,ag,bL,ac,bO=d.World,d.Civic,d.Know,d.Hero,d.Items,d.Scene,d.Story
local V=ac.dice
local function M(L)return j(L[1],L[2])end
local w={own={},before={},life={},seen={},ruin=nil}d.Past=w
local as,cs
local function W()return d.elapsed or 0 end
local function aU(t)local n=A.Countries()[t];return n and A.title(n)or'?'end
local function b_(e,au,f)return e.sex==2 and f or au end
local bQ={{false,'over a disputed border'},{false,'over the mines'},{false,'over a strait and its duties'},{false,'after a shot at a parade'},{false,'over the grain lands'}}
local aA={{false,'Grey fever'},{false,'Port influenza'},{false,'Red rash'},{false,'Winter plague'}}function w.world()local bg=d.seed..':'..d.base..':'..d.nations..':'..(d.totalHex or 0)if as and cs==bg then return as end
local N,aX={},A.Countries()local t=#aX
for h=1,4 do
local c=d.base-84+(h-1)*20+al(h,901,13)if al(h,902,100)<=(h==4 and 85 or 72)and t>0 then
local i,l=al(h,903,t),nil
for B=0,t-1 do local a=(i+B+al(h,904,t))%t+1;if a~=i and(not l or aX[i].adj and aX[i].adj[a])then l=a;if aX[i].adj and aX[i].adj[a]then break end end end
local r=F(d.base-1,c+1+al(h,905,5))if c<d.base-1 then N[#N+1]={k='war',y=c,e=r,a=i,b=l,w=l and(al(h,906,2)==1 and i or l)or i,why=al(h,907,#bQ)}end
end
end
for h=1,3 do
if al(h,911,100)<=80 then local c=d.base-76+(h-1)*25+al(h,912,18);if c<d.base then N[#N+1]={k='flu',y=c,e=F(d.base-1,c+al(h,913,2)-1),nm=al(h,914,#aA)}end end
if al(h,915,100)<=70 then local c=d.base-70+(h-1)*24+al(h,916,16);if c<d.base then N[#N+1]={k='slump',y=c,e=F(d.base-1,c+1+al(h,917,3))}end end
end
for n=1,t do
for h=1,2 do if al(n*10+h,921,100)<=45 then local c=d.base-66+(h-1)*32+al(n*10+h,922,26);if c<d.base then N[#N+1]={k='hunger',y=c,e=c,a=n}end end end
end
table.sort(N,function(a,c)if a.y==c.y then return a.k<c.k end;return a.y<c.y end)as,cs=N,bg
return N
end
local function dt(r)return r.y==r.e and tostring(r.y)or r.y..'-'..r.e end
function w.eventText(r)if r.k=='war'then
if not r.b then return j(false,'Civil war, ')..aU(r.a)end
return j(false,'War: ')..aU(r.a)..j(false,' against ')..aU(r.b)..', '..M(bQ[r.why or 1])..j(false,'. Winner: ')..aU(r.w)elseif r.k=='flu'then return M(aA[r.nm])..j(false,', an epidemic in every country')
elseif r.k=='slump'then return j(false,'World crisis, the factories stand idle')end
return j(false,'Crop failure and hunger, ')..aU(r.a)end
local function bd(r,n)return r.k=='war'and(r.a==n or r.b==n)or r.k=='hunger'and r.a==n or r.k=='flu'or r.k=='slump'end
function w.recentWar(n,dA)local a5
for H,ai in ipairs({w.world(),w.own})do for H,r in ipairs(ai)do if r.k=='war'and bd(r,n)and d.year-r.e<=dA then a5=r end end end
return a5
end
local cg={war={false,'The front crossed the town twice. Hardly a roof is whole, and half of the people never came back.'},
quake={false,'The earthquake lasted forty seconds. The town hall stood, some walls, and those who were out in the fields.'},fire={false,'The fire went from warehouse to warehouse for three days. Two thirds of the houses burned.'},
flood={false,'The dam broke at night. The water left in a week and took the lower streets and bridges with it.'},}local cT={war={false,'war'},quake={false,'earthquake'},fire={false,'the great fire'},flood={false,'a dam burst'}}
function w.makeRuin(I)local o=A.Cities()[I]local cc=w.recentWar(o.country,9)local h=cc and'war'or({'quake','fire','flood'})[al(I,931,3)]w.ruin={cid=I,k=h,y=cc and cc.e or d.base-1,n=o.pop}w.before[#w.before+1]={w.ruin.y,A.title(o)..': '..M(cg[h])}
o.basePop=o.basePop or o.pop
o.live=C(60,y(o.pop*0.42));o.children,o.seniors=nil,nil
end
function w.ruinText(I)local p=w.ruin
if not p or p.cid~=I or w.ruinLevel(I)<=0 then return nil end
return M(cT[p.k])..', '..p.y,M(cg[p.k])..j(false,' Before that ')..d.num(p.n)..j(false,' people lived here.')
end
function w.ruinLevel(I)for H,au in ipairs(bO.mods)do if au.cid==I and au.ruin and au.left>0 then return y(100*au.left/au.total)end end
return 0
end
local function dp(o,J)local aC=w.ruinLevel(o.id or 0)if aC<=0 or o.ghost then return end
for h,b in pairs(o.services)do
local df=h==1 and aC<85 or h==10 or h==4 and aC<70 or h==3 and aC<55 or h==16 or aC<25
by.setOpen(o,h,df and C(1,b.open-y(b.open*aC/130))or 0)end
end
local c1={{1,{false,'as a tanner'},1},{2,{false,'in a tailor\'s shop'},1},{3,{false,'as a fitter in a workshop'},1},{4,{false,'as a joiner'},1},
{5,{false,'at a potter\'s'},1},{5,{false,'as a glazier'},1},{6,{false,'as a mechanic'},1,1905},{7,{false,'at a jeweller\'s'},1},{7,{false,'at a watchmaker\'s'},1},{8,{false,'in the fields and the cattle yard'},1},{9,{false,'behind a counter'},1},{9,{false,'as a pedlar'},1},{10,{false,'as a yard keeper and lamplighter'},1},
{11,{false,'as a bookkeeper'},2},{12,{false,'as a hospital orderly'},1},{12,{false,'as a paramedic'},3},{13,{false,'as a village teacher'},2},{14,{false,'as a notary\'s clerk'},2},
{15,{false,'at a town paper'},2},{16,{false,'in the town council, papers and stamps'},2},{17,{false,'as a lineman'},1,1910,1},{18,{false,'as a plumber'},1,1900,1},{19,{false,'as a driver'},1,1925,1},{20,{false,'in a canteen kitchen'},1},{20,{false,'in a bakery, from three in the morning'},1},{21,{false,'on a building site'},1},{23,{false,'at a photographer\'s'},1,1895},
{25,{false,'as a pianist at weddings'},1},{26,{false,'on a fishing boat'},1,1800,1},{22,{false,'at a computing centre'},3,1965},}function w.compose(e,I,aS,cM)w.before,e.vet={},nil
local N=w.before
local b0=A.Cities()[e.home]local aX=b0.country
local R=e.birthY
local bj=R*13+(e.day or 1)*31+(e.m or 7)*7+e.stats[1]*3+e.stats[4]+(d.hr or 1)%997
local h=0
local function p(t)h=h+1;return al(bj+h*17,940+h%37,t)end
local function Q(c,dn,db)N[#N+1]={c,j(dn,db)}end
local g=b_(e,'','а')local function b(au,f)return b_(e,au,f)end
local cx=e.familyTier or 2
local cQ=cx==1 and({{false,'a farm hand'},{false,'a docker and a laundress'},{false,'a miner'}})[p(3)]or cx==2 and({{false,'a fitter'},{false,'a schoolteacher'},{false,'a postman'},{false,'an engine driver'}})[p(4)]or({{false,'a doctor'},{false,'a shop owner'},{false,'an engineer'}})[p(3)]
Q(R,'Родил'..b('ся','ась')..' в г. '..A.title(b0)..', в семье '..M(cQ)..'.','Born in '..A.title(b0)..', the child of '..tostring(cQ[2])..'.')local bu,dC,bp=false,nil,false
local bw=0
local ai={}for H,r in ipairs(w.world())do if bd(r,aX)and r.e>=R and r.y<d.year then ai[#ai+1]=r end end
local function di(r)return r.k=='war'and r.b~=nil and r.w~=aX end
local cJ=false
local function cI(c)if cJ then return end
cJ=true
if(e.edu or 1)>=2 then Q(F(c,R+16),'Окончил'..g..' школу.','Finished school.')else Q(F(c,R+12),'Школу приш'..'лось бросить: надо было работать.','Had to leave school and work.')end
end
local function du(r,aH)bp=true
local q,f=C(r.y,R+18),r.e
local aR=p(5)if e.sex==2 and aR<=2 then aR=3 end
local at=({{false,'in the infantry'},{false,'as a scout'},{false,'as a medic'},{false,'with lorries and engines'},{false,'in the signals'}})[aR]
if e.sex==2 and aR==3 then at={false,'as a nurse'}end
if(e.edu or 1)>=3 and q<=R+22 and p(100)<=70 then
e.edu=2
Q(q,'Учил'..b('ся','ась')..' в колледже, но война не дала закончить: фронт, '..M(at)..'.','Was at college, but the war cut it short: the front, '..tostring(at[2])..'.')
else Q(q,'Война: '..aU(r.a)..(r.b and' и '..aU(r.b)or'')..'. Уш'..b('ёл','ла')..' на фронт, '..M(at)..'.','War: '..aU(r.a)..(r.b and' and '..aU(r.b)or'')..'. Went to the front, '..tostring(at[2])..'.')end
local bJ=C(1,f-q+1)ag.gainCraft(e,24,F(46,16+bJ*6+(aR==2 and 8 or 0)))
if aR==3 then ag.gainCraft(e,12,14)elseif aR==4 then ag.gainCraft(e,6,12);ag.gainCraft(e,19,12)elseif aR==5 then ag.gainCraft(e,17,14)end
e.stats[2]=F(10,e.stats[2]+1)local bW=cM and 60 or p(100)if bW<=28 then
Q(F(f,q+1),'Ранение. Четыре месяца в госпитале, потом снова строй.','Wounded. Four months in hospital, then back to the ranks.');if aS then e.health=84 end
elseif bW<=38 and aS then
Q(F(f,q+1),'Контузия под обстрелом. С тех пор плохо спит'..b('ся','ся')..'.','Shell shock under fire. Sleep has been poor since.');e.traits.shell=true;e.stress=26
elseif bW<=44 and aS then
Q(F(f,q+1),'Осколок в колене. Комиссовали, хромота осталась.','A splinter in the knee. Discharged with a limp.');e.traits.lame=true
end
local cR=not di(r)local bh=p(100)<=24+(aR==2 and 14 or 0)e.vet={y=f,w=cR and 1 or 0,m=bh and 1 or 0}if cR then Q(f,'Победа. Вернул'..b('ся','ась')..(bh and' с медалью: в городе здороваются первыми.'or' домой: ветеранов здесь уважают.'),'Victory. Came home'..(bh and' with a medal: people greet you first.'or': veterans are respected here.'))
else Q(f,'Война проиграна. Вернул'..b('ся','ась')..' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч'..b('ился','илась')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for H,r in ipairs(ai)do
local aH=r.y-R
local cp=r.e-R
if r.k=='war'then
if cp<16 then
local k=p(100)if aS and k<=12 and not bu then
bu=true;Q(C(R,r.y),'В войну погибли родители. Дальше детский дом.','Both parents were killed in the war. Then came the orphanage.')
elseif aS and k<=40 then Q(C(R,r.y),'Отец ушёл на войну и не вернулся. Мать работала в две смены.','Father went to war and never returned. Mother worked two shifts.');e.familyTier=C(1,e.familyTier-1)elseif k<=70 then Q(C(R+1,r.y),'Война. Эвакуация, чужой двор, хлеб по карточкам.','War. Evacuation, a strange yard, bread on coupons.');e.stats[2]=F(10,e.stats[2]+1)
else Q(C(R+1,r.y),'Война прошла стороной, но игрушки были из гильз.','The war passed at a distance, but the toys were shell cases.')end
elseif not bp and cp>=18 and aH<=42 and e.age>r.e-R-1 then
cI(r.y)local k=cM and 1 or p(100)if k<=(e.sex==2 and 38 or 62)then du(r,aH)
elseif k<=88 then Q(C(r.y,R+16),'Войну проработал'..g..' на заводе: двенадцать часов у станка.','Spent the war in a factory: twelve hours a day at the machine.');ag.gainCraft(e,3,16);e.stress=18
else Q(C(r.y,R+18),'От призыва скрыл'..b('ся','ась')..' у лесорубов. Об этом не рассказывает.','Hid from the draft with lumberjacks. Does not talk about it.');ag.gainCraft(e,4,14)end
elseif not bp and aH>17 then Q(r.y,'Война. Дежурства на крышах, письма и очереди.','War. Night watches on the roofs, letters and queues.')elseif not bp then Q(C(r.y,R+14),'Военный завод, норма взрослого и паёк подростка.','A war plant: an adult quota and a teenager\'s ration.');ag.gainCraft(e,3,8)end
elseif r.k=='flu'then
local k=p(100)if aH<=15 and aS and k<=26 and not bu then bu=true;Q(C(R+1,r.y),M(aA[r.nm])..' унесла родителей. Детский дом, койка у окна.',M(aA[r.nm])..' took both parents. An orphanage, a bed by the window.')elseif k<=50 and aS and k>42 then Q(C(R+1,r.y),M(aA[r.nm])..': болел'..g..' тяжело, лёгкие остались слабыми.',M(aA[r.nm])..': a hard illness that left weak lungs.');e.traits.lungs=true
elseif k<=75 and aH>17 then Q(C(R+1,r.y),M(aA[r.nm])..'. Повязки, пустые улицы, работа через день.',M(aA[r.nm])..'. Masks, empty streets, work every other day.')elseif k<=75 then Q(C(R+1,r.y),M(aA[r.nm])..'. Полгода без школы и гостей.',M(aA[r.nm])..'. Half a year without school or visitors.')
elseif aH>=16 then Q(r.y,M(aA[r.nm])..': помогал'..g..' в больнице, носил'..g..' вёдра и письма.',M(aA[r.nm])..': helped in the hospital, carrying buckets and letters.');ag.gainCraft(e,12,10)end
elseif r.k=='slump'then
if aH<=16 and aS and p(100)<=55 then Q(C(R+1,r.y),'Кризис: отец потерял место, мебель продали.','The crisis: father lost his job and the furniture was sold.');e.familyTier=C(1,e.familyTier-1)
elseif aH>16 and bw>=1 then bw=bw+1;if bw==2 then Q(r.y,'Опять кризис. Сбережения сгорели за месяц, руки остались.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif aH>16 then bw=1;Q(r.y,'Кризис. Брал'..b('ся','ась')..' за любую работу: разгрузка, газеты, двор.','The crisis. Took any work: unloading, newspapers, yards.');ag.gainCraft(e,10,8)end
elseif r.k=='hunger'and p(100)<=70 then
Q(C(R+1,r.y),'Голодный год. Варили лебеду и берегли соль.','A hungry year. Goosefoot soup, and salt was precious.')if aH<=14 then e.stats[1]=C(2,e.stats[1]-1);e.stats[2]=F(10,e.stats[2]+1)end
end
end
if R+16<d.year then cI(R+16)end
if e.age>=20 and not bp and e.sex~=2 and p(100)<=45 then Q(R+19,'Отслужил срочную: караулы, картошка, стрельбы.','Served his term: guard duty, potatoes, target practice.');ag.gainCraft(e,24,10)end
if(e.edu or 1)>=4 then Q(R+22,'Диплом университета.','A university degree.')elseif e.edu==3 then Q(R+19,'Окончил'..g..' колледж.','Finished college.')end
if bu then
e.noKin,e.familyTier=true,1
e.edu=F(e.edu or 1,2)e.stats[2]=F(10,e.stats[2]+1)if p(100)<=45 then Q(R+15,'Уличная компания: научили открывать чужие замки и держать язык за зубами.','A street gang taught how to open locks and keep quiet.');ag.gainCraft(e,24,6);ag.gainCraft(e,3,6)end
e.cash=12+p(14)if e.housing=='relatives'then e.housing,e.homeCid='none',0 end
elseif aS and e.familyTier==1 and e.cash>24 then e.cash=14+p(10)end
local c=R+(e.edu>=4 and 23 or e.edu==3 and 20 or 16)if e.vet and e.vet.y>=c and e.vet.y-c<8 then c=e.vet.y+1 end
local aO={}
for H,k in ipairs(c1)do if(e.edu or 1)>=k[3]and(k[4]or 0)<=d.year-4 and not(k[5]==1 and e.sex==2 and R<1935)then aO[#aO+1]=k end end
if e.edu>=3 then for cA=#aO,1,-1 do if aO[cA][3]<2 and p(3)~=1 then table.remove(aO,cA)end end end
local ay=c
while c<d.year-1 and#aO>0 and#N<15 do
local bi=p(#aO);for H=1,6 do if(aO[bi][4]or 0)>c then bi=bi%#aO+1 end end
local k=table.remove(aO,bi);if(k[4]or 0)>c then break end
local t=F(d.year-c,(c==ay and 1 or 2)+p(e.edu>=3 and 11 or 8))local aC=aw(af(t*4+p(7)-C(0,d.year-c-t)*0.5),4,62)
ag.gainCraft(e,k[1],aC)local bt=c+t<d.year-1
local bH=bt and({{false,'The place was closed.'},{false,'The owner went bankrupt.'},{'Надоело, уш'..b('ёл','ла')..'.','Grew tired of it and left.'},{false,'Was laid off.'},{false,'The tools are still kept at home.'}})[p(5)]or nil
local bJ=t==1 and j(false,'a year')or d.years(t)Q(c,'Работал'..g..' '..M(k[2])..', '..bJ..'.'..(bH and' '..M(bH)or''),'Worked '..tostring(k[2][2])..', '..bJ..'.'..(bH and' '..tostring(bH[2])or''))e.lastCraft=not bt and k[1]or e.lastCraft
c=c+t+(p(3)==1 and 1 or 0)
end
e.weeksExp=C(e.weeksExp or 0,F(10,C(0,e.age-18)))if e.startCid~=e.home then Q(d.year,'Переезд в г. '..A.title(A.Cities()[I])..'.','Moved to '..A.title(A.Cities()[I])..'.')end
table.sort(N,function(i,l)if i[1]==l[1]then return i[2]<l[2]end;return i[1]<l[1]end)
for ar=2,#N do if N[ar][1]==R and N[ar][2]:find(j(false,'Born'),1,true)then table.insert(N,1,table.remove(N,ar))end end
w.add(j(false,'Independent life begins: ')..A.title(A.Cities()[I])..'.',true)end
function w.hero(e)local L=e and e.vet;return L and L.w==1 and(L.m==1 and 14 or 8)or 0 end
function w.vetText(e)local L=e and e.vet
if not L then return nil end
return L.w==1 and(L.m==1 and j(false,'War hero, a medal')or j(false,'Veteran of the winning side'))or j(false,'Veteran of a lost war')
end
function w.add(b9,aI)w.life[#w.life+1]={W(),d.year,b9,aI and 1 or nil}if#w.life>60 then for ar=2,#w.life do if not w.life[ar][4]then table.remove(w.life,ar);return end end;table.remove(w.life,2)end
d.dirty=true
end
function w.standing(dD)
local e=d.person
local ch,s,cf,bM=d.EduLaw,d.Politics,d.Biz,d.Jobs
if ch and(ch.prisonDays or 0)>0 then return j(false,'Prisoner')end
if s and s.mayorCid>0 then return j(false,'Mayor of ')..A.title(A.Cities()[s.mayorCid])end
local aI,t,ct
for H,f in ipairs(cf and cf.firms or{})do if f.illegal then ct=true else t=(t or 0)+1;if not aI or f.fmt*10+(f.level or 1)>aI.fmt*10+(aI.level or 1)then aI=f end end end
if aI then
local ce=aI.fmt==9 and j(false,'Department store owner')or aI.fmt>=5 and((aI.level or 1)>=3 and j(false,'Plant owner')or j(false,'Factory owner'))or aI.fmt>=3 and j(false,'Workshop owner')or j(false,'Business owner')
return ce..(t>1 and j(false,', firms: ')..t or'')end
if ct then return j(false,'Shadow dealer')end
if bM and bM.current then return bM.current.posTitle or e.jobTitle or''end
if e.traits and e.traits.record and w.freed then return j(false,'Former prisoner')end
return w.vetText(e)or bO.originTitle()end
local function ds()local e=d.person
local bY,aC=0,0
for H,f in ipairs(d.Biz and d.Biz.firms or{})do if not f.illegal then bY=bY+1;aC=C(aC,not d.Biz.retail(f)and(f.level or 1)or 0)end end
local a2=d.Family
local cB=0
for n,L in pairs(e.crafts or{})do if L>=75 then cB=n end end
return{m=d.Politics and d.Politics.mayorCid or 0,f=bY,l=aC,h=#bL.allProps(),e=e.edu or 1,j=(d.EduLaw and(d.EduLaw.prisonDays or 0)>0)and 1 or 0,s=a2 and a2.p and a2.p.st or 0,k=a2 and#a2.kids or 0,n=a2 and#a2.kin or 0,r=e.cash>=2000 and 1 or 0,w=cB,v=d.Jobs and d.Jobs.current and d.Jobs.current.tier>=3 and 1 or 0,u=d.Under and d.Under.rank or 0}
end
local function dw(e)local q,T=ds(),w.seen
local bm=d.Family
if T.m then
if q.m~=T.m then
if q.m>0 then w.add(j(false,'Elected mayor of ')..A.title(A.Cities()[q.m])..'.',true);ac.push('fate_mayor',{c=q.m})else w.add(j(false,'No longer mayor of ')..A.title(A.Cities()[T.m])..'.',true)end
end
if q.f>T.f and not T.f1 then q.f1=1;w.add(j(false,'A business of my own: became')..(d.ru and b_(e,'','а')or'')..j(false,' an entrepreneur.'),true);ac.push('fate_firm',{c=A.S(d.hero)})elseif q.f>T.f then w.add(j(false,'One more business, total: ')..q.f..'.')end
if q.f==0 and T.f>0 then w.add(j(false,'The last business is closed.'),true)end
if q.l>=3 and(T.l or 0)<3 and not T.l3 then q.l3=1;w.add(j(false,'The plant grew to three workshops.'),true);ac.push('fate_plant',{c=A.S(d.hero)})end
if q.h>T.h then w.add(q.h==1 and j(false,'Bought a home.')or j(false,'More property: ')..q.h..'.',q.h==1)end
if q.e>T.e then w.add(q.e==4 and j(false,'A university degree.')or q.e==3 and j(false,'Finished college.')or j(false,'A school certificate.'),true)end
if q.j>T.j then w.add(j(false,'Sentenced to prison: ')..d.EduLaw.prisonDays..j(false,' days.'),true)elseif q.j<T.j then w.freed=W();w.add(j(false,'Free again.'),true);if not d.Prison or d.Prison.terms<=1 or d.Prison.terms%4==0 then ac.push('fate_free',{c=A.S(d.hero)})end end
if q.s>T.s and bm.p then w.add(q.s==3 and j(false,'Wedding: ')..bm.p.n..'.'or q.s==2 and j(false,'Living together: ')..bm.p.n..'.'or j(false,'In love: ')..bm.p.n..'.',q.s==3)elseif q.s<T.s then w.add(j(false,'On your own again.'),true)end
if q.k>T.k then w.add(j(false,'A child was born: ')..bm.kids[q.k].n..'.',true)end
if q.n<T.n then w.add(j(false,'Someone close has died.'),true)end
if q.r>T.r and not T.r1 then q.r1=1;w.add(j(false,'The first $2000 in hand.'),true);ac.push('fate_rich',{c=A.S(d.hero)})end
if q.w>0 and T.w==0 then w.add(j(false,'Master of the trade: ')..ag.craftName(q.w)..'.',true)end
if q.v>T.v and not T.v1 then q.v1=1;w.add(j(false,'A senior post: ')..(d.Jobs.current.posTitle or'')..'.',true)end
if q.u>T.u then w.add(j(false,'Promoted in the shadows: ')..d.Under.rankTitle()..'.',true)end
end
for H,h in ipairs({'f1','l3','r1','v1'})do q[h]=q[h]or T[h]end
w.seen=q
end
ac.add({fate_mayor={t={false,'The keys to the town'},x={false,'You were handed a key as long as your forearm. It opens nothing. But there is already a queue at the office and a folder marked "Urgent" lying on another one, also "Urgent". How do you begin?'},
o={{{false,'Walk round the town'},{mood=8,energy=-12,fame=8},{false,'By evening you knew every pothole by name.'}},{{false,'Call in all the chiefs'},{craft={16,5},stress=5},{false,'Everyone assured you all was well. In the same words.'}},{{false,'Open champagne'},{mood=16,stress=-10,cash=-5},{false,'The cork hit the portrait of the former mayor.'}}}},
fate_firm={t={false,'A sign of your own'},x={false,'The painter has finished the sign. Your surname, no mistakes, and that is slightly scary: whatever happens behind this door is now yours.'},
o={{{false,'Work the first day yourself'},{craft={9,5},energy=-14,mood=8},{false,'The first customer paid with such a note that you had to run to the neighbours for change.'}},{{false,'Invite the whole block'},{cash=-6,fame=8,mood=10},{false,'They ate everything and bought little. But now they know you.'}},{{false,'Keep the first coin'},{mood=12,stress=-6},{false,'It lies under glass. Sometimes you ask its advice.'}}}},
fate_plant={t={false,'The third chimney'},x={false,'The town now wakes to your whistle. Workers tip their caps and ladies shut their windows. A delegation asks: do something for us too.'},
o={{{false,'Build a canteen · $40'},{cash=-40,fame=14,mood=8},{false,'The soup was better than in the restaurant opposite. The restaurant took offence.'}},{{false,'A one-off bonus · $25'},{cash=-25,fame=8,stress=-5},{false,'For a week nobody was late.'}},{{false,'Politely refuse'},{stress=6,fame=1},{false,'The delegation left. A caricature appeared on the fence, quite a good likeness.'}}}},
fate_free={t={false,'Outside the gate'},x={false,'The gate shut behind you. There is a certificate in your pocket and it is an ordinary day: someone argues with a sweeper, there is a smell of bread. Nobody looks. Where now?'},
o={{{false,'Go straight'},{mood=10,stress=-12},{false,'The first refusal came in an hour, the second in two. The third gave you tea.'}},{{false,'Look up cellmates'},{cash=10,stress=6,craft={24,3}},{false,'They helped with money. The bill, they said, would come later.'}},{{false,'Just walk and look'},{mood=18,stress=-18,energy=-8},{false,'It turned out that the trees had grown meanwhile.'}}}},
fate_rich={t={false,'Two thousand'},x={false,'You counted it twice. Such sums used to exist only in other people\'s talk. The money lies on the table, silent, but meaningfully so.'},
o={{{false,'Put it away and say nothing'},{stress=-6,mood=6},{false,'Keeping quiet proved harder than saving.'}},{{false,'A suit, dinner, a taxi · $45'},{cash=-45,mood=26,stress=-16},{false,'The waiter took you for someone important. You did not argue.'}},{{false,'Help the orphanage · $60'},{cash=-60,fame=18,mood=14},{false,'The children drew you. With a crown and, for some reason, a tail.'}}}},
draft={t={false,'Call-up papers'},x={false,'War. On the table lies a stamped sheet: report tomorrow at eight with a spoon and a change of linen. Somebody is already singing outside.'},
o={{{false,'Go to the front (two months)'},function(e)return w.serve(e,60)end},{{false,'Buy your way out · $80'},{cash=-80,stress=8,mood=-8},{false,'The doctor found you had a disease whose name he did not know himself.'}},
{{false,'A war plant instead'},{craft={3,6},energy=-20,stress=10,cash=8},{false,'Twelve hours a day you turn the same part. Better not to think where it flies.'}}}},
})function w.serve(e,be)if(d.Politics and d.Politics.mayorCid or 0)>0 then d.err=j(false,'A mayor is not called up.');return false end
local aV,a9,cu=d.Jobs and d.Jobs.current,e.cash,e.rentDebt
if aV then d.Jobs.quit();aV.shiftsDone,aV.owed,a9=0,0,e.cash end
local ax=d.noEvents;d.noEvents=true
local aK=d.Week.newLedger(e)for H=1,be do
e.satiety=C(e.satiety,60);e.energy=C(e.energy,60);e.illness=0;e.health=C(e.health,45)aK.stopReason=nil;e.cash,e.rentDebt=C(e.cash,a9),cu
if d.Week.passNight(aK,'dorm')=='dead'then break end
end
d.noEvents=ax
if not e.alive then return''end
ag.gainCraft(e,24,18);e.cash=C(e.cash,a9)+45;e.rentDebt=cu
e.stress=aw((e.stress or 0)+28,0,100)local N,k='',V(100)local bh=V(100)<=25+ag.craftLevel(e,24)/4
if k<=5 then e.alive=false;e.health=0;e.deathCause='violence';d.EduLaw.checkDeathBio();return j(false,'You did not come back.')
elseif k<=30 then e.health=C(20,e.health-30);N=j(false,'Wounded: a month in hospital. ')end
if aV and A.S(d.hero)==aV.cid then d.Jobs.current=aV;e.job,e.jobTitle=aV.roleId,aV.posTitle..' · '..(aV.employer or'');N=N..j(false,'Your post was kept for you. ')end
e.vet={y=d.year,w=1,m=bh and 1 or 0,live=1}w.add(j(false,'The front. ')..N,true)return j(false,'Two months of mud, tobacco and a silence that rings in the ears. ')..N..(bh and j(false,'A medal on your chest. ')or'')..j(false,'How the war ends will be decided without you.')
end
function w.warStart(ax)local n=ax.co
local t=#A.Countries()ax.foe=t>1 and(n+V(t-1)-1)%t+1 or nil
ax.y0=d.year
end
function w.warEnd(ax)local bI=V(100)<=55
local r={k='war',y=ax.y0 or d.year,e=d.year,a=ax.co,b=ax.foe,w=(bI or not ax.foe)and ax.co or ax.foe,why=1+(ax.y0 or 0)%#bQ}
w.own[#w.own+1]=r
local e=d.person
if e and e.vet and e.vet.live then
e.vet.live=nil;e.vet.w=bI and 1 or 0
w.add(bI and j(false,'The war is won: the town greets you as a hero.')or j(false,'The war is lost. People avoid the subject.'),true)
if bI and A.S(d.hero)then d.Politics.addFame(A.S(d.hero),e.vet.m==1 and 25 or 14)end
end
d.log(j(false,'Peace'),w.eventText(r)..'.')end
local function da()local e=d.person
d.header(j(false,'Fate'),w.standing())d.tabs({j(false,'My life'),j(false,'Before'),j(false,'The world')})
local aj={}if d.filter==1 then for ar=#w.life,1,-1 do local r=w.life[ar];aj[#aj+1]={r[2],r[3],r[4]}end
elseif d.filter==2 then for H,r in ipairs(w.before)do aj[#aj+1]={r[1],r[2]}end
else
for H,aT in ipairs({w.world(),w.own})do for H,r in ipairs(aT)do aj[#aj+1]={dt(r),w.eventText(r)..'.',bd(r,A.C(d.hero))and r.k~='slump'and r.k~='flu'and 1 or nil}end end
table.sort(aj,function(i,l)return tostring(i[1])>tostring(l[1])end)end
if#aj==0 then d.wrap(d.filter==2 and j(false,'No old papers have survived about this hero.')or j(false,'Empty so far.'),216,444,26)end
local b4=W()==0 and bO.pending
local i,l=d.pager(b4 and 640 or 716,#aj,b4 and 6 or 7)if b4 then d.btn(8,700,464,64,j(false,'Go on: the first day'),d.go('story'))end
for h=i,l do
local c,r=208+(h-i)*71,aj[h]local Z=#tostring(r[1])>4
d.bold(16,c+2,tostring(r[1]),Z and 96 or 56,Z and 17 or 20)d.ink(Z and 116 or 78,c+2,r[3]and 6 or 2,60)local a=Z and 130 or 94
d.wrapAt(r[2],a,c,470-a,21,3)end
d.bottom(d.go('hero'))end
local function cF()w.own,w.before,w.life,w.seen,w.ruin,w.freed={},{},{},{},nil,nil end
P.reg('past',{reset=cF,city_mod=dp,day_step=function(e)if e.alive then dw(e)end end,extra=function()return{w=w.own,b=w.before,l=w.life,s=w.seen,r=w.ruin,f=w.freed,v=d.person and d.person.vet}end,setExtra=function(a)cF()
w.own,w.before,w.life,w.seen,w.ruin,w.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if d.person then d.person.vet=a.v end
if w.ruin and#A.Cities()>0 then by.refresh()end
end,screens={life=da},})
end
