local R=L17
do
local d=R.V
local ai,al=d.Iso,d.Home
local z,F,x,ah,ay=R.math.fl,R.math.min,R.math.max,R.math.round,R.math.clamp
local j,am=d.L,d.roll
local B,bV=d.World,d.Items
local function P(O)return j(O[1],O[2])end
local G={f=1,c=1,up=nil,pick=false}
d.House=G
local m,aO,bt=ai.path,ai.mark,ai.tree
local function A(a,c,f,v)m({a,c,a+f,c,a+f,c+v,a,c+v,a,c});aO({a,c,a+f,c,a+f,c+v,a,c+v})end
local function y(a,c,f,v)local e,an={},false
if f>=v then for h=0,v-1 do local i,l=a,a+f-1;if an then i,l=l,i end;an=not an;e[#e+1]=i;e[#e+1]=c+h;e[#e+1]=l;e[#e+1]=c+h end
else for h=0,f-1 do local i,l=c,c+v-1;if an then i,l=l,i end;an=not an;e[#e+1]=a+h;e[#e+1]=i;e[#e+1]=a+h;e[#e+1]=l end end
m(e);aO({a,c,a+f-1,c,a+f-1,c+v-1,a,c+v-1})end
local function aB(a,c,f,v,bi)ai.hatch(a,c,a+f,c,a+f,c+v,a,c+v,bi or 3)end
local function ak(a,c,f,v,bi)ai.hatch(a,c,a,c+v,a+f,c+v,a+f,c,bi or 3)end
local function ax(a,c,q)local e,an={},false
for h=-q,q do local k=z((q*q-h*h)^0.5+0.5);local i,l=a-k,a+k;if an then i,l=l,i end;an=not an;e[#e+1]=i;e[#e+1]=c+h;e[#e+1]=l;e[#e+1]=c+h end
m(e);aO({a-q,c-q,a+q,c-q,a+q,c+q,a-q,c+q})end
local function ab(a,c,q)local e={};for h=0,10 do local i=h*math.pi/5;e[#e+1]=a+q*math.cos(i);e[#e+1]=c+q*math.sin(i)end;m(e)end
local function af(a,b,cY)ax(a,b-(cY and 15 or 20),2)if cY then y(a-2,b-12,5,7);m({a+2,b-6,a+7,b-6,a+7,b,a+8,b,a+8,b-7,a+2,b-7})
else y(a-2,b-17,5,9);m({a-2,b-8,a-2,b,a-1,b,a-1,b-8,a+2,b-8,a+2,b,a+1,b,a+1,b-8})end
end
local function cQ(a,c,f,v)m({a+2,c+v-3,a+f*0.4,c+4,a+f*0.6,c+v-5,a+f*0.75,c+5,a+f-2,c+v-3});A(a,c,f,v)end
local function bC(a,c,f,v)m({a+f/2,c,a+f/2,c+v,a+f/2,c+v*0.4,a,c+v*0.4,a+f,c+v*0.4})
m({a+1,c,a+4,c+v*0.5,a+1,c+v,a+2,c,a+1,c+v});m({a+f-1,c,a+f-4,c+v*0.5,a+f-1,c+v,a+f-2,c,a+f-1,c+v})A(a,c,f,v);m({a-2,c+v+1,a+f+2,c+v+1})end
local function ds(a,c,t)m({a,c,a,c+t,a-5,c+t+5,a+5,c+t+5,a,c+t,a-3,c+t+4,a+3,c+t+4})end
local aq={}function aq.bed(a,f,o,b,p)local l=F(f-4,46)y(a+2,b-20,3,20);A(a+5,b-15,9,5);aB(a+15,b-14,l-18,8,3);A(a+5,b-14,l-6,9);y(a+l-2,b-12,2,12);m({a+5,b-4,a+l-2,b-4})if f>58 then A(a+f-12,b-11,10,11);m({a+f-7,b-11,a+f-7,b-16,a+f-11,b-16,a+f-9,b-22,a+f-5,b-22,a+f-3,b-16,a+f-7,b-16})end
bC(a+z(f/2)-7,o+6,15,17)end
function aq.kitchen(a,f,o,b,p,ce)m({a+9,b-27,a+7,b-31,a+10,b-34,a+8,b-38})y(a+6,b-25,9,4);A(a+2,b-20,17,20);y(a+6,b-12,9,7);m({a+4,b-16,a+17,b-16})if ce and f>50 then A(a+21,b-33,13,33);m({a+21,b-22,a+34,b-22});y(a+23,b-19,2,6);a,f=a+14,f-14 end
local k=a+24
if f>44 then m({k,b,k,b-13,k-2,b-13,a+f-3,b-13,a+f-3,b-14,k-2,b-14,k-2,b-13});m({a+f-6,b-13,a+f-6,b});ab(k+7,b-17,2);A(k+13,b-19,4,5)end
local c=o+15
for h=0,2 do A(a+f-8-h*7,c-6-h%2*2,4,6+h%2*2)end
m({a+f-26,c,a+f-2,c,a+f-2,c+1,a+f-26,c+1})
end
function aq.living(a,f,o,b,p)if f>60 then
if d.year>=1955 then A(a+f-17,b-20,15,12);A(a+f-15,b-18,9,8);m({a+f-10,b-20,a+f-14,b-28,a+f-10,b-20,a+f-5,b-27})else A(a+f-16,b-20,14,12);ak(a+f-14,b-18,10,8,2)end
m({a+f-15,b-8,a+f-15,b,a+f-15,b-8,a+f-4,b-8,a+f-4,b})
end
af(a+16,b-2,true)local l=F(f-8,42)A(a+2,b-14,5,12);A(a+l-2,b-14,5,12);A(a+7,b-9,l-9,6);aB(a+8,b-19,l-11,9,5);A(a+7,b-20,l-9,12)m({a+4,b-2,a+4,b});m({a+l,b-2,a+l,b})cQ(a+z(f/2)-10,o+8,20,13)end
function aq.books(a,f,o,b,p)
local l=f>52 and f-22 or f-4
if f>52 then af(a+f-11,b-1,true);A(a+f-17,b-10,12,9);m({a+f-18,b-10,a+f-18,b-22,a+f-15,b-22,a+f-15,b-10})end
local t=x(3,z((b-o-10)/13))for h=0,t-1 do
local c=b-2-h*13
local e,an,k={},false,a+4
while k<a+l-2 do
local v=7+(k*7+h*5+p)%4
if(k+h)%11~=0 then for C=0,1 do local i,r=c,c-v;if an then i,r=r,i end;an=not an;e[#e+1]=k+C;e[#e+1]=i;e[#e+1]=k+C;e[#e+1]=r end end
k=k+3
end
m(e);m({a+2,c+1,a+l,c+1})end
m({a+2,b,a+2,b-t*13,a+l,b-t*13,a+l,b,a+l-1,b,a+l-1,b-t*13})end
function aq.work(a,f,o,b,p)
local l=F(f-4,48)y(a+8,b-22,10,5);m({a+13,b-22,a+13,b-27,a+9,b-27,a+17,b-27});A(a+l-16,b-23,11,6)y(a+2,b-17,l,3);y(a+5,b-14,3,14);y(a+l-4,b-14,3,14);m({a+8,b-5,a+l-4,b-5})local c=o+10
m({a+6,c,a+20,c+4,a+20,c+9,a+18,c+7,a+16,c+8,a+14,c+6,a+12,c+7,a+10,c+5,a+8,c+5,a+6,c})
y(a+25,c,8,4);m({a+28,c+4,a+28,c+14,a+29,c+14,a+29,c+4});m({a+38,c,a+38,c+8,a+36,c+13,a+40,c+13,a+39,c+8,a+39,c})end
function aq.nursery(a,f,o,b,p)local l=F(f-16,36)for h=0,5 do local k=a+3+h*l/5;m({k,b-4,k,b-20})end
m({a+2,b-20,a+3+l,b-20,a+3+l,b,a+3+l,b-4,a+2,b-4,a+2,b,a+2,b-20});y(a+5,b-9,l-4,4)
A(a+f-9,b-7,7,7);A(a+f-8,b-14,6,6);ax(a+f-14,b-3,3)local n=a+z(l/2)m({n,o,n,o+8,n-12,o+10,n-12,o+15,n-14,o+18,n-10,o+18,n-12,o+15,n-12,o+10,n,o+8,n,o+17,n-2,o+20,n+2,o+20,n,o+17,n,o+8,n+12,o+10,n+12,o+15,n+10,o+18,n+14,o+18,n+12,o+15})
end
function aq.gym(a,f,o,b,p)local n=a+13
m({n,o,n,o+12});A(n-6,o+12,12,26);aB(n,o+13,6,24,2);af(a+29,b)if f>46 then local k=a+f-13;y(k-2,b-6,3,6);y(k+8,b-6,3,6);m({k,b-3,k+9,b-3})end
m({a+f-12,o+8,a+f-12,b-12,a+f-4,b-12,a+f-4,o+8,a+f-4,o+14,a+f-12,o+14,a+f-12,o+20,a+f-4,o+20,a+f-4,o+26,a+f-12,o+26})
end
function aq.office(a,f,o,b,p)local l=F(f-6,44)af(a+12,b-1,true);A(a+23,b-22,12,6);m({a+25,b-22,a+25,b-28,a+33,b-28,a+33,b-22})y(a+16,b-16,l-14,3);A(a+l-10,b-13,11,12);m({a+l-10,b-7,a+l+1,b-7});m({a+18,b-13,a+18,b})
cQ(a+z(f/2)-13,o+7,26,15)end
function aq.rent(a,f,o,b,p)local l=F(f-14,36)y(a+2,b-16,2,16);A(a+4,b-13,7,4);A(a+4,b-11,l-4,6);aB(a+12,b-11,l-13,5,4);m({a+l,b-5,a+l,b})A(a+f-11,b-9,10,9);m({a+f-8,b-9,a+f-8,b-12,a+f-4,b-12,a+f-4,b-9})
if p%2==0 then af(a+f-6,b-10)end
bC(a+z(f/2)-8,o+6,15,16)end
function aq.dorm(a,f,o,b,p)local t=f>62 and 2 or 1
local l=t==2 and z((f-8)/2)or F(f-4,46)for h=0,t-1 do
local k=a+2+h*(l+4)for C=0,1 do
local c=b-6-C*20
A(k+3,c-7,7,4);A(k+2,c-4,l-4,5)
if(p+h+C)%3~=0 then ax(k+8,c-8,2);aB(k+12,c-9,l-17,6,2);m({k+11,c-4,k+12,c-9,k+l-5,c-8,k+l-3,c-4})end
end
y(k,b-36,2,36);y(k+l-2,b-36,2,36)end
end
function aq.shop(a,f,o,b,p)local l=F(f-6,40)af(a+l-8,b-10);A(a+8,b-24,10,3);m({a+13,b-21,a+13,b-17})
y(a+3,b-17,l,2);ak(a+4,b-14,l-2,14,5);A(a+4,b-15,l-2,15)for h=0,1 do
local c=o+13+h*12
for k=0,z((f-8)/8)-1 do local v=4+(k*3+h+p)%4;if(k+h)%3==0 then y(a+4+k*8,c-v,5,v)else A(a+4+k*8,c-v,5,v)end end
m({a+2,c,a+f-3,c,a+f-3,c+1,a+2,c+1})
end
end
function aq.plant(a,f,o,b,p)local n=a+16
ab(n,b-22,10);ab(n,b-22,4);for h=0,3 do local i=h*math.pi/4;m({n-10*math.cos(i),b-22-10*math.sin(i),n+10*math.cos(i),b-22+10*math.sin(i)})end
m({n-4,b-32,a+f-14,o+9,a+f-12,o+13,n+8,b-14});ab(a+f-12,o+10,4)
A(a+4,b-12,24,12);aB(a+5,b-11,22,10,3)if f>42 then af(a+f-12,b)end
if f>60 then A(a+f-32,b-8,9,8);A(a+f-30,b-15,8,7)end
end
function aq.bath(a,f,o,b,p)m({a+9,b-25,a+9,o});m({a+11,b-25,a+11,o})for h=0,2 do ax(a+6+h*4,b-24-h%2*2,2)end
y(a+5,b-11,9,6);A(a+2,b-21,16,21)for h=0,2 do local k=a+22+h*7;m({k,b-32,k+3,b-36,k,b-40,k+3,b-44,k,b-48})end
local l=F(f-24,44)local k=a+f-l
af(k+l-12,b-23,true)y(k+z(l/2),b-23,l-z(l/2),3);y(k,b-11,l,3)m({k+l-2,b-20,k+l-2,b});m({k+z(l/2)+1,b-20,k+z(l/2)+1,b-11});m({k+2,b-8,k+2,b})
if f>52 then A(k+5,b-18,9,7);m({k+5,b-15,k+14,b-15});m({k+9,b-18,k+6,b-25,k+9,b-18,k+9,b-27,k+9,b-18,k+13,b-25})end
end
function aq.garage(a,f,o,b,p)local l=F(f-4,66)local i=a+2
ax(i+z(l*0.22),b-5,5);ax(i+z(l*0.78),b-5,5)m({i+l*0.34,b-17,i+l*0.4,b-25,i+l*0.68,b-25,i+l*0.76,b-17});m({i+l*0.54,b-25,i+l*0.54,b-8})
y(i+l-3,b-14,3,3);m({i+l*0.46,b-13,i+l*0.5,b-13})m({i,b-7,i,b-15,i+4,b-17,i+l*0.3,b-18,i+l*0.38,b-27,i+l*0.7,b-27,i+l*0.8,b-18,i+l,b-16,i+l,b-7,i,b-7})aO({i,b-7,i,b-16,i+l*0.3,b-18,i+l*0.38,b-27,i+l*0.7,b-27,i+l*0.8,b-18,i+l,b-16,i+l,b-7})
ab(a+8,o+11,6);ab(a+8,o+11,3)local c=o+16
for h=0,2 do A(a+f-9-h*8,c-8,6,8)end
m({a+f-28,c,a+f-2,c,a+f-2,c+1,a+f-28,c+1})end
function aq.empty(a,f,o,b,p)m({a+f-14,b,a+f-9,b-34,a+f-8,b-34,a+f-3,b,a+f-8,b-34,a+f-6,b-14,a+f-12,b-14,a+f-10,b-24,a+f-7,b-24,a+f-5,b-6,a+f-13,b-6})
A(a+8,b-8,9,8);m({a+8,b-8,a+12,b-14,a+17,b-8})m({a,o+8,a+8,o,a,o+4,a+4,o,a,o+12,a+12,o})end
local E,bZ=404,88
local at
local function bz(v)local q=al.rooms(v)local _=0
for H,g in ipairs(q)do _=x(_,#g)end
local aK=d.Market.hasYard(v)
local D=F(90,z(330/_))local K=F(76,z((E-bZ-(aK and 62 or 52))/#q))local V=240-z(_*D/2)return q,_,D,K,V,aK
end
local function dy(a,f,c,v,bq,df)local aJ=34
local i,l=a-9,a+f+9
local a4=F(z(f/2)-4,34)if df>=3 and d.Home.lit then local e={};for k=0,3 do local dh,di,q=a+f-18+k*8,c-aJ-14-k*5,2+k;for h=0,5 do e[#e+1]=dh-q*math.cos(h*1.05);e[#e+1]=di-q*math.sin(h*1.05)end end;m(e)end
A(a+f-27,c-aJ-10,12,4);aB(a+f-21,c-aJ-6,5,22,2);A(a+f-25,c-aJ-6,8,24)ab(a+z(f/2),c-15,6);m({a+z(f/2)-6,c-15,a+z(f/2)+6,c-15,a+z(f/2),c-15,a+z(f/2),c-21,a+z(f/2),c-9});aO({a+z(f/2)-7,c-22,a+z(f/2)+7,c-22,a+z(f/2)+7,c-8,a+z(f/2)-7,c-8})
for h=0,4 do
local aT=c-3-h*7
local aW,cU=i+a4*(c-aT)/aJ,l-a4*(c-aT)/aJ
local e,k={aW,aT},aW+(h%2)*5
while k<cU-4 do e[#e+1]=k;e[#e+1]=aT;e[#e+1]=k;e[#e+1]=aT-4;e[#e+1]=k;e[#e+1]=aT;k=k+9 end
e[#e+1]=cU;e[#e+1]=aT
m(e)end
y(i-2,c-2,l-i+5,3)m({i,c,i+a4,c-aJ,l-a4,c-aJ,l,c});m({i+a4,c-aJ-1,l-a4,c-aJ-1})
aO({i,c,i+a4,c-aJ,l-a4,c-aJ,l,c})end
local function b2(v,I)local q,_,D,K,V,aK=bz(v)local aZ=v.up or{}local ce=d.modernTown(I)and d.year>=1950
ai.begin(0,84,479,424,1,0,0,E)ai.at(0,0)local bq=z((v.rentRate or 7)*13+(v.tp or 0)*7)
for g=#q,1,-1 do
local Z=E-(g-1)*K
local Q=Z-K
for n,h in ipairs(q[g])do
local a=V+(n-1)*D
local p=bq+g*5+n*3
if aZ.power then if h~='nursery'and h~='shop'and h~='books'then ds(a+z(D/2)+(h=='living'and 24 or h=='office'and 22 or 0),Q+4,3)end end
if v.cond<5 then local k=a+8+p*7%(D-24);m({k,Q+4,k+5,Q+12,k+1,Q+18,k+7,Q+27,k+4,Q+34});m({k+5,Q+12,k+11,Q+15})end
aq[h](a+5,D-9,Q+4,Z-5,p,ce)if aZ.stove and h~='kitchen'and h~='plant'and d.modernTown(I)and D>70 then aB(a+D-17,Z-14,11,8,2);m({a+D-17,Z-14,a+D-6,Z-14,a+D-6,Z-6,a+D-17,Z-6,a+D-17,Z-14})end
local e={}for k=0,z((D-8)/7)do local i=a+4+k*7;for H,O in ipairs({i,Z-4,i+3,Z-1,i+3,Z-4})do e[#e+1]=O end end
m(e)y(a-(n==1 and 2 or 1),Q,n==1 and 5 or 3,K)if n==#q[g]then y(a+D-2,Q,5,K)end
y(a-2,Z-1,D+5,3)if g==#q or n>#q[g+1]then y(a-2,Q-1,D+5,4)end
aO({a,Q,a+D,Q,a+D,Z,a,Z})end
local aH=q[g+1]and#q[g+1]or 0
if g<#q and#q[g]>aH then
local i,l=V+aH*D+4,V+#q[g]*D
local e={}for k=0,z((l-i)/8)do local O=i+k*8;for H,f in ipairs({O,Q-2,O,Q-13,F(l,O+8),Q-13,O,Q-13,O,Q-11,F(l,O+8),Q-11,O,Q-11,O,Q-2})do e[#e+1]=f end end
m(e)end
end
local dG=E-#q*K
if aK then
al.lit=true
dy(V,#q[#q]*D,dG,0,bq,v.cond)if aZ.garden then for h=0,11 do local a=70+h*31;m({a,E+14,a,E+9,a-4,E+6,a,E+9,a+4,E+6,a,E+9,a,E+5})end;m({60,E+15,420,E+15})end
if aZ.garden then bt(60,0,46);bt(24,0,58)else bt(30,0,60);bt(54,0,40,true)end
bt(452,0,64,true);bt(430,0,44,true)if aZ.power then m({400,E,400,E-150,402,E-150,402,E,402,E-142,390,E-142,413,E-142});m({413,E-142,440,E-132,479,E-136})end
m({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});m({396,108,401,104,406,108,411,104,416,108});m({424,118,428,115,432,118,436,115,440,118})
else
local c=E-K
for cL=0,4 do
local b=E-cL*K
for h=0,9 do
local a=8+h*47
if b-K>60 then
if(h*3+cL+bq)%4==0 then aB(a+12,b-K+14,24,K-34,3)end
m({a+24,b-20,a+24,b-K+14,a+24,b-K+26,a+12,b-K+26,a+36,b-K+26});m({a+12,b-K+14,a+36,b-K+14,a+36,b-20,a+12,b-20,a+12,b-K+14});m({a+9,b-19,a+39,b-19})
end
end
m({2,b,477,b});m({2,b-3,477,b-3})end
m({2,E,2,84});m({477,E,477,84})end
m({0,E+1,479,E+1});m({0,E+2,479,E+2})ai.hatch(0,E+4,479,E+4,470,E+18,-9,E+18,9)return ai.tidy(16)end
local function bm(v,I)
local o={I,v.cond,d.year,v.tp or 0,v.tenant and 1 or 0}for H,g in ipairs(al.rooms(v))do o[#o+1]=table.concat(g,',')end
for H,ap in ipairs(al.UP)do o[#o+1]=v.up and v.up[ap[1]]and'1'or'0'end
return table.concat(o,';')end
function G.facade(a,c,bB,aK)local bd=d.oy
c=c+bd;d.oy=0
local _=0
for H,t in ipairs(bB)do _=x(_,t)end
local D,ba=F(20,z(80/_)),F(18,z(46/#bB))if not aK then
d.box(a+8,c-62,68,62);for q=0,3 do for n=0,3 do if not(q==1 and n<#bB+_-1)then d.box(a+15+n*15,c-56+q*15,8,9)else d.ink(a+15+n*15,c-56+q*15,8,9)end end end
d.oy=bd;return
end
local V=a+42-z(_*D/2)for g,t in ipairs(bB)do
d.box(V,c-g*ba,t*D,ba+1)for n=1,t do if g==1 and n==1 then d.ink(V+z(D/2)-3,c-ba+5,6,ba-5)else d.ink(V+(n-1)*D+z(D/2)-3,c-g*ba+5,6,x(4,ba-10))end end
local aH=bB[g+1]or 0
if t>aH then
local i,l,aT=V+aH*D-3,V+t*D+3,c-g*ba
local e,an={},false
for h=0,aH==0 and 12 or 2 do local aW,q=i+h,l-h;if aW>q then break end;if an then aW,q=q,aW end;an=not an;e[#e+1]=aW;e[#e+1]=aT-h;e[#e+1]=q;e[#e+1]=aT-h end
if d.g.polyline then d.g:polyline(e)end
end
end
d.line(a,c,a+84,c)d.oy=bd
end
local function bM(a,c,b9)d.cut(a,c,36,36);d.box(a,c,36,36);d.box(a+1,c+1,34,34);d.ink(a+9,c+16,18,4);d.ink(a+16,c+9,4,18)d.hit(a,c,36,36,b9,'+')end
function G.screen(v,I)local q,_,D,K,V,aK=bz(v)local e,o=d.person,B.Cities()[I]
if G.h~=v then G.h,G.f,G.c,G.up,G.pick,G.add=v,1,1,nil,false,nil end
G.f=ay(G.f,1,#q);G.c=ay(G.c,1,#q[G.f])d.header(d.Market.homeName(v),B.title(o)..j(false,' · condition ')..v.cond..j(false,'/10 · rooms ')..al.total(v)..(aK and j(false,' of 12')or''))
local h=bm(v,I)if not at or at.k~=h then at={k=h,out=b2(v,I)}end
local bd=d.oy
d.oy=0
ai.show(at.out)for g,ac in ipairs(q)do for n in ipairs(ac)do
local a,c=V+(n-1)*D,E-g*K
if not G.up and not G.add and g==G.f and n==G.c then for k=3,5 do d.box(a+k,c+k,D-2*k,K-2*k)end end
d.hit(a,c,D,K,function()G.f,G.c,G.up,G.add,G.pick=g,n,nil,nil,false end,'room '..g..':'..n)end end
if aK then for g=1,#q+1 do if al.canAdd(v,g)then
local t=q[g]and#q[g]or 0
local a,c=V+t*D+(g==1 and 8 or z(D/2)-18),E-g*K+z(K/2)-18
if g==#q+1 then a,c=V-46>4 and V-46 or 6,x(88,E-#q*K-38)elseif g==1 then a=F(438,a)end
bM(a,c,function()G.add,G.up,G.pick=g,nil,false end)end end end
d.oy=bd
if G.pick then
local C=0
for H,J in ipairs(al.ROOMS)do if aK or not J[7]then
C=C+1
local a,c=8+(C-1)%2*234,412+z((C-1)/2)*39
d.btn(a,c,230,37,P(J[2])..' · $'..J[3],function()if al.setRoom(v,G.f,G.c,J[1])then G.pick=false end end)end end
d.bottom(d.go('estate'));return
end
local t=0
for H,ap in ipairs(al.UP)do
if aK or ap[1]~='garden'then
local a,c=8+t%4*117,412+z(t/4)*40
local dp=v.up and v.up[ap[1]]local cP=({stove=j(false,'Heat'),garden=j(false,'Garden'),furn=j(false,'Furniture'),power=j(false,'Light'),pipes=j(false,'Water')})[ap[1]]d.box(a,c,113,37);if G.up==ap[1]then d.box(a+1,c+1,111,35);d.box(a+2,c+2,109,33)end
d.text(a+4,c+8,cP..(dp and' ●'or' $'..ap[3]),105,17,true)d.hit(a,c,113,37,function()G.up,G.add=ap[1],nil end,cP)t=t+1
end
end
local c=t>4 and 498 or 460
if G.add and al.canAdd(v,G.add)then
local n=al.addCost(I,G.add)d.bold(16,c,G.add==#q+1 and j(false,'A new floor')or G.add==1 and j(false,'An extension at the side')or j(false,'A room on floor ')..G.add,448,21)
d.wrap(j(false,'The house grows by a room, up to 12. You decide later what it will be.'),c+27,444,21,2)d.btn(8,c+76,464,56,j(false,'Build the room · ')..d.dollars(n),function()
local g=G.add
if al.addRoom(v,I,g)then G.f,G.c,G.add=g,#v.r[g],nil end
end)elseif G.up then
local ap
for H,r in ipairs(al.UP)do if r[1]==G.up then ap=r end end
d.bold(16,c,al.upName(ap,I),448,21)d.wrap(d.upper(P(ap[4]))..(ap[5]and d.year<ap[5]and j(false,'. Available from ')..ap[5]..j(false,'')or'')..'.',c+27,444,21,2)
if v.up and v.up[ap[1]]then d.text(16,c+90,j(false,'Already there.'),448,19)else d.btn(8,c+76,464,56,j(false,'Install · $')..ap[3],function()al.buildKey(ap[1])end)end
else
local Y=q[G.f][G.c]local J
for H,r in ipairs(al.ROOMS)do if r[1]==Y then J=r end end
d.bold(16,c,al.roomName(Y)..(#q>1 and j(false,' · floor ')..G.f or''),448,21)d.wrap(J and d.upper(P(J[4]))..'.'or j(false,'Bare walls and a bucket of paint. Decide what it will be.'),c+27,444,21,2)
local cJ=Y=='work'and not v.tenant and v==bV.ownedHome[I]d.btn(8,c+76,cJ and 228 or 464,56,J and j(false,'Change purpose')or j(false,'What will it be?'),function()G.pick=true end)if cJ then d.btn(244,c+76,228,56,j(false,'An evening · 3 h'),al.evening)end
local cM=al.roomIncome(v,o)d.text(16,c+142,cM>0 and j(false,'Rooms let bring in $')..cM..j(false,' a week.')or aK and j(false,'The + sign on the picture adds a room.')or j(false,'A flat cannot grow: there are neighbours.'),448,17)
end
d.bottom(d.go('estate'))end
G.pen={frame=A,solid=y,shade=aB,rows=ak,ball=ax,ring=ab,person=af,window=bC,plus=bM,DRAW=aq}R.reg('house',{reset=function()at=nil;G.h=nil end})
end
do
local d=R.V
local G,aa,aU,ai=d.House,d.Biz,d.Works,d.Iso
if not(G and aa and aU)then return end
local z,F,x,ah,ay=R.math.fl,R.math.min,R.math.max,R.math.round,R.math.clamp
local bv=math.ceil
local j=d.L
local B,dd=d.World,d.Town
local function P(O)return j(O[1],O[2])end
local s={f=1,c=1}d.Plant=s
local aI=G.pen
local A,y,aB,ak,ax,ab,af,bC,bM=aI.frame,aI.solid,aI.shade,aI.rows,aI.ball,aI.ring,aI.person,aI.window,aI.plus
local m,aO=ai.path,ai.mark
local cz,ct=6,4
local cx={2,12,6,12,12,[9]=12}function s.limit(g)return cx[g.fmt]or 0 end
function s.has(g)return g~=nil and not g.illegal and cx[g.fmt]~=nil end
local c2={{'store',{false,'Storeroom'},{false,'supplies -5%'},{false,'supplies cost 5% less, up to two count'},0.10},
{'office',{false,'Office'},{false,'keeps order'},{false,'two more workshops or six more departments run without losses, up to two count'},0.12},{'canteen',{false,'Canteen'},{false,'work +6%, calm'},{false,'people work 6% better, a third fewer accidents and strikes'},0.10},
{'fix',{false,'Repair shop'},{false,'half the wear'},{false,'equipment wears out half as fast'},0.12},{'power',{false,'Engine house'},{false,'own power'},{false,'the plant runs on when the town has no power'},0.16},
{'lab',{false,'Drawing office'},{false,'price +$1'},{false,'goods sell for $1 more, up to two count'},0.18},{'dock',{false,'Loading bay'},{false,'delivery -50%'},{false,'delivery at half price, 5% more buyers'},0.12},
{'show',{false,'Show window'},{false,'buyers +8%'},{false,'8% more buyers, up to two count'},0.10},}local c5,c7={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local bF={{'bread',{false,'Bread and grocery'},'loaf',0.10,0,1.15,1},{'meat',{false,'Meat and fish'},'sausage',0.14,1,1.05,1},{'fruit',{false,'Fruit and greens'},'apple',0.08,0,1.05,1},{'wear',{false,'Clothes'},'coat',0.16,2,0.9,1},
{'shoes',{false,'Shoes and bags'},'boot',0.16,2,0.85,1},{'ware',{false,'Household goods'},'pot',0.12,1,0.95,1},{'toys',{false,'Toys and books'},'ball',0.12,1,0.85,2},{'beauty',{false,'Perfume and haberdashery'},'bottle',0.16,3,0.75,2},
{'furn',{false,'Furniture'},'chair',0.22,4,0.65,2},{'tech',{false,'Radio and appliances'},'radio',0.28,5,0.7,2,1925},{'jewel',{false,'Watches and gold'},'watch',0.34,7,0.5,3},{'cafe',{false,'Cafe'},'cup',0.14,1,1,1},
}local c6={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local as,a5={},{}for H,J in ipairs(bF)do as[J[1]]=J end
for H,J in ipairs(c2)do a5[J[1]]=J end
local a7={a=1,b=2,c=3}
local c4={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local c8={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local cv={{{false,'Forge and anvil'},{false,'Lathes'},{false,'Precision machines'},{false,'Stamping line'}},
{{false,'Hand looms'},{false,'Power looms'},{false,'Jacquard looms'},{false,'Automatic line'}},{{false,'Benches and saws'},{false,'Frame saw'},{false,'Joinery machines'},{false,'Cutting line'}},
{{false,'Ovens and vats'},{false,'Steam boilers'},{false,'Copper vats'},{false,'Bottling line'}},{{false,'Assembly tables'},{false,'Winding machines'},{false,'Precision benches'},{false,'Assembly line'}},
}local c9={{false,'Counter'},{false,'Glass cases and a till'},{false,'Self-service'}}function s.gears(g)return aa.retail(g)and c8 or c4 end
function s.gearName(g,t)return P((aa.retail(g)and c9 or cv[g.prof or 1]or cv[1])[t])end
local function aP(p)local h,b=p:match('^(%a+)(%d*)$');return h,tonumber(b)or 1 end
s.split=aP
function s.works(h)return a7[h]~=nil or as[h]~=nil end
function s.name(g,h)if h=='empty'then return j(false,'Empty space')end
if a7[h]then local l=aa.branchDef(g.prof or 1);return(d.ru and l[6]or l[7])[a7[h]]end
return P((as[h]or a5[h])[2])end
local da={'ware','wear','furn','bread','tech'}local function ch(g)return aa.FORMATS[g.fmt][4]end
function s.rooms(g)if g.r then return g.r end
local t,q=ay(g.level or 1,1,5),{{}}if g.fmt==9 then q={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif aa.retail(g)then
local bw=da[g.prof or 1]if bw=='tech'and d.year<1925 or g.fmt==1 and bw=='furn'then bw='ware'end
q[1][1]=bw.. 1
for H,J in ipairs(bF)do if#q[1]<t and J[1]~=bw and J[7]==1 then q[1][#q[1]+1]=J[1].. 1 end end
else for h=1,t do q[1][h]=({'a','b','c','a','b'})[h].. 1 end end
g.r=q
if not aa.retail(g)then g.ext=g.ext or t-1 end
s.sync(g)return q
end
function s.total(g)local t=0;for H,q in ipairs(s.rooms(g))do t=t+#q end;return t end
function s.sync(g)local t=0
for H,q in ipairs(g.r)do for H,p in ipairs(q)do if s.works(aP(p))then t=t+1 end end end
g.level=x(1,t);g.st=nil
end
function s.stats(g)local q=s.rooms(g)local o=B.Cities()[g.cid]local b4=o and o.class or 1
if g.st and g.st.y==d.year and g.st.cl==b4 then return g.st end
local J,cu=aa.FORMATS[g.fmt],s.gears(g)local p={y=d.year,cl=b4,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bg,b1={},{}for H,ac in ipairs(q)do for H,r in ipairs(ac)do
local h,b=aP(r)p.total=p.total+1
if s.works(h)then
local k,bk=cu[b]or cu[1],as[h]p.n=p.n+1
bg[h]=(bg[h]or 0)+1
if bg[h]==1 then p.kinds=p.kinds+1 end
local b3=J[5]*J[6]*k[2]p.slots=p.slots+x(1,bv(J[5]*k[1]))
p.cap=p.cap+b3
local cn=b3*k[4]*x(0.35,1-0.09*(p.n-1))*(bg[h]>1 and(bk and 0.6 or 0.9)or 1)if bk then cn=cn*bk[6]*(b4<bk[7]and 0.5 or 1)end
p.dem=p.dem+cn
p.val=p.val+b3*(k[3]+(bk and bk[5]or 0))p.wear=p.wear+k[5]else b1[h]=(b1[h]or 0)+1 end
end end
local function i(h,av)return F(b1[h]or 0,av)end
p.val=ah(p.val/x(1,p.cap))+(aa.retail(g)and 0 or(p.kinds-1))+i('lab',2)p.dem=p.dem*(1+0.08*i('show',2)+0.05*i('dock',1))p.work=1+0.06*i('canteen',1)p.calm=1-0.33*i('canteen',1)p.wear=p.wear/x(1,p.n)*(i('fix',1)>0 and 0.5 or 1)
p.raw=1-0.05*i('store',2)p.del=i('dock',1)>0 and 0.5 or 1
p.power=i('power',1)>0
p.order=2*i('office',2)p.teams=aa.retail(g)and bv(p.n/3)or p.n
p.keep=x(0,p.total-1)*x(1,ah(J[11]*0.25))g.st=p
return p
end
function s.line(g)local L,bg={},{}for H,ac in ipairs(s.rooms(g))do for H,r in ipairs(ac)do local h=aP(r);if s.works(h)and not bg[h]then bg[h]=true;L[#L+1]=s.name(g,h)end end end
return table.concat(L,', ')end
local function bf(g)return d.person.cash+x(0,g.cash)end
local function cZ(g,t,b9)if bf(g)<t then d.err=j(false,'You need ')..d.dollars(t)..j(false,' in the cash box and wallet together.');return false end
return R.tx(function()aa.payFrom(g,t);b9();s.sync(g);return true end)end
local function dB(g,h)if a7[h]then return 0.10+0.05*a7[h]end
return as[h]and as[h][4]or a5[h][5]end
function s.roomCost(g,h)return x(6,ah(ch(g)*dB(g,h)))end
function s.gearCost(g,b)return x(5,ah(ch(g)*s.gears(g)[b][6]))end
function s.setRoom(g,i,n,h)local ac=s.rooms(g)[i]if not ac or not ac[n]or not(s.works(h)or a5[h])then return false end
local bP=aP(ac[n])if bP==h then return false end
if as[h]and as[h][8]and d.year<as[h][8]then d.err=j(false,'Nobody sells that yet. Wait until ')..as[h][8]..j(false,'.');return false end
if s.works(bP)and not s.works(h)and s.stats(g).n<=1 then d.err=j(false,'This is the last place where the business earns.');return false end
return cZ(g,s.roomCost(g,h),function()ac[n]=s.works(h)and h.. 1 or h end)
end
function s.setGear(g,i,n,b)local ac=s.rooms(g)[i]local h,bP=aP(ac and ac[n]or'empty')local k=s.gears(g)[b]if not s.works(h)or not k or bP==b then return false end
if d.year<k[7]then d.err=j(false,'No such equipment yet. Wait until ')..k[7]..j(false,'.');return false end
return cZ(g,s.gearCost(g,b),function()ac[n]=h..b;g.cond=F(10,g.cond+1)d.log(j(false,'Business'),g.name..': '..d.lower(s.gearName(g,b))..', '..d.lower(s.name(g,h))..'.')end)end
function s.canAdd(g,i)local q=s.rooms(g)if s.total(g)>=s.limit(g)or g.b then return false end
if i==#q+1 then return i<=ct and s.limit(g)>2 end
return q[i]~=nil and#q[i]<(i==1 and cz or#q[i-1])end
function s.job(g,i)local t=s.total(g)local n=ah(ch(g)*0.36*(1+0.12*(t-1))*(i>1 and 1.15 or 1))local l=g.b
if l then return{cid=g.cid,i=2000+g.id,a='sec',fid=g.id,fl=l.fl,mw=x(1,bv(l.mw)),mat=0}end
return{cid=g.cid,i=2000+g.id,a='sec',fid=g.id,fl=i,mw=x(3,ah(n*0.5/aU.wage(g.cid))),mat=ah(n*0.3)}end
function s.begin(au,ar)local g=aU.firm(au.fid)if not g or not g.b and not s.canAdd(g,au.fl)then return false end
local a2=ar.crew and au.mat or ar.first
if bf(g)<a2 then return false,j(false,'You need ')..d.dollars(a2)..'.'end
if ar.crew and ar.crew>(g.workers or 0)-aU.away(g)then return false,j(false,'There are no free workers.')end
return R.tx(function()aa.payFrom(g,a2)
local U={k='shop',f=g.id,fl=au.fl,mw=au.mw}if ar.crew then U.cw={f=g.id,n=ar.crew};U.w=aU.crewWeeks(au.mw,ar.crew)else local cT=ar.price-ar.first;U.w=ar.weeks;U.ct={n=P(ar.name),p=ar.n,r=cT,q=bv(cT/ar.weeks),d=ar.late,s=ar.scam,e=ar.early,t=ar.weeks}end
g.b=U
d.log(j(false,'Building'),g.name..j(false,': the extension has begun, weeks: ')..U.w..'.')return true
end)end
local function cR(g,i,cq)local q=s.rooms(g)if i>1 and(not q[i-1]or#(q[i]or{})>=#q[i-1])then i=1 end
q[i]=q[i]or{}
q[i][#q[i]+1]=cq
s.sync(g)end
function s.grow(g)local q=s.rooms(g)if s.total(g)>=s.limit(g)then return false end
local by={}for H,ac in ipairs(q)do for H,r in ipairs(ac)do by[aP(r)]=true end end
local h=not by.a and'a'or not by.b and'b'or not by.c and'c'or'a'
if aa.retail(g)then h='bread';for H,J in ipairs(bF)do if not by[J[1]]and J[7]==1 then h=J[1];break end end end
for i=1,ct do if i==#q+1 or q[i]and#q[i]<(i==1 and cz or#q[i-1])then cR(g,i,h.. 1);return true end end
end
function s.shrink(g)local q=s.rooms(g)if s.total(g)<2 then return end
local bs=q[#q]local h=aP(bs[#bs])if s.works(h)and s.stats(g).n<=1 then return end
table.remove(bs);if#bs==0 then q[#q]=nil end
s.sync(g)end
local function cp(H,aN)for H,g in ipairs(aa.firms)do
if g.b and g.cond>0 and aU.tick(g.cid,g.b,aN)then
cR(g,g.b.fl,'empty');g.b=nil
g.lastEvent=j(false,'The extension is ready. Decide what it will be.')d.log(j(false,'Building'),g.name..j(false,': the extension is ready.'))if aN and not aN.stopReason then aN.stopReason=g.name..j(false,': the extension is ready.')end
end
end
end
local T={}function T.loaf(a,c)m({a,c,a,c-4,a+2,c-7,a+8,c-7,a+10,c-4,a+10,c,a,c});m({a+3,c-6,a+4,c-3});m({a+6,c-6,a+7,c-3})end
function T.sausage(a,c)for h=0,1 do y(a+1+h*5,c-9,3,8)end;m({a,c-11,a+10,c-11})end
function T.apple(a,c)ax(a+4,c-3,3);m({a+4,c-6,a+6,c-9})end
function T.coat(a,c)m({a+3,c-10,a+7,c-10,a+10,c-6,a+8,c-5,a+8,c,a+2,c,a+2,c-5,a,c-6,a+3,c-10});m({a+5,c-10,a+5,c})end
function T.boot(a,c)y(a+1,c-9,4,7);y(a+1,c-3,9,3)end
function T.pot(a,c)y(a+1,c-6,8,6);m({a-1,c-5,a+11,c-5});m({a+1,c-8,a+8,c-8,a+5,c-8,a+5,c-10})end
function T.ball(a,c)ab(a+5,c-5,4);m({a+1,c-5,a+9,c-5})end
function T.bottle(a,c)for h=0,1 do A(a+h*6,c-6,4,6);m({a+2+h*6,c-6,a+2+h*6,c-10})end end
function T.chair(a,c)m({a+1,c,a+1,c-10,a+2,c-10,a+2,c-5,a+8,c-5,a+8,c,a+7,c,a+7,c-4,a+2,c-4,a+2,c})end
function T.radio(a,c)A(a,c-8,11,8);ab(a+4,c-4,2);m({a+8,c-6,a+8,c-2})end
function T.watch(a,c)ab(a+5,c-5,5);m({a+5,c-8,a+5,c-5,a+7,c-4})end
function T.cup(a,c)A(a+1,c-5,6,5);m({a+7,c-4,a+9,c-4,a+9,c-1,a+7,c-1});m({a+3,c-7,a+4,c-10})end
function T.radiator(a,c)for h=0,3 do m({a+h*3,c,a+h*3,c-9,a+h*3+1,c-9,a+h*3+1,c})end;m({a,c-8,a+10,c-8});m({a,c-2,a+10,c-2})end
function T.tool(a,c)y(a,c-10,9,4);y(a+3,c-6,2,6)end
function T.roll(a,c)ab(a+3,c-4,4);m({a+3,c-8,a+10,c-8,a+10,c,a+3,c})end
function T.crate(a,c)A(a,c-9,10,9);m({a,c-9,a+10,c});m({a,c,a+10,c-9})end
function T.can(a,c)for h=0,1 do A(a+h*6,c-8,5,8);y(a+h*6,c-6,5,3)end end
function T.battery(a,c)A(a,c-7,10,7);y(a+1,c-9,3,2);y(a+7,c-9,3,2);m({a,c-4,a+10,c-4})end
function T.wheel(a,c)ab(a+5,c-5,5);ax(a+5,c-5,1)end
local function cj(a,f,c,aM,t,dC)local bi=14
t=F(t or 9,z((f-6)/bi))local i=a+f-t*bi
for h=0,t-1 do if(h+(dC or 1))%4~=0 then T[aM](i+h*bi,c-1)end end
m({i-2,c,a+f-2,c});m({i-2,c+1,a+f-2,c+1})
end
local a8={}a8[1]={function(a,f,o,b)m({a+6,b-28,a+10,o,a+18,o,a+22,b-28,a+6,b-28});A(a+4,b-14,20,14);ak(a+5,b-13,18,12,4)m({a+8,b-14,a+11,b-21,a+13,b-16,a+16,b-23,a+20,b-14})local k=a+F(f-18,44);y(k-2,b-14,16,3);y(k+2,b-11,7,5);y(k-1,b-6,13,6);af(k-10,b)
end,function(a,f,o,b)local l=F(f-18,40)A(a+3,b-34,l,34);for h=1,z(l/5)-1 do m({a+3+h*5,b-32,a+3+h*5,b-13})end
y(a+1,b-35,l+4,3);y(a+1,b-14,l+4,4);aB(a+4,b-24,l-2,10,2);af(a+l+11,b-1,true)end,function(a,f,o,b)local l=F(f-14,44)
y(a+2,b-16,l,3);m({a+5,b-13,a+5,b,a+8,b-13});m({a+l-2,b-13,a+l-2,b,a+l-5,b-13})A(a-1+6,b-21,l-2,4);m({a+22,b-21,a+32,b-33,a+37,b-30,a+28,b-21,a+26,b-23});af(a+l+7,b)end,function(a,f,o,b)m({a+2,b,a+2,b-22,a+6,b-29,a+15,b-32,a+24,b-29,a+28,b-22,a+28,b,a+2,b});m({a+9,b-6,a+9,b-15,a+15,b-19,a+21,b-15,a+21,b-6,a+9,b-6});aB(a+10,b-14,10,7,2)
m({a+13,b-32,a+13,o});m({a+17,b-32,a+17,o})if f>56 then local k=a+f-20;m({k,b,k-2,b-8,k,b-17,k+14,b-17,k+16,b-8,k+14,b,k,b});m({k-1,b-5,k+15,b-5});m({k-1,b-12,k+15,b-12})end
af(a+35,b)end,function(a,f,o,b)local l=F(f-6,54)y(a+3,b-15,l,3);m({a+6,b-12,a+6,b});m({a+l,b-12,a+l,b})
for h=0,2 do ab(a+22+h*5,b-20,4)end
m({a+l-6,b-15,a+l-6,b-28,a+l-14,b-32,a+l-18,b-26,a+l-11,b-26,a+l-14,b-32});af(a+12,b-1,true)end,}a8[2]=function(a,f,o,b,l)local k=a+F(f-12,46)y(a+2,o+5,f-6,2);ab(a+14,o+6,6);ab(a+14,b-20,6)m({a+8,o+6,a+8,b-20});m({a+20,o+6,a+20,b-20})
y(a+5,b-13,40,4);y(a+7,b-9,5,9);y(a+37,b-9,5,9)A(a+8,b-26,13,13)if l==2 then for h=0,4 do m({a+24+h*4,b-13,a+24+h*4,b-25})end;m({a+22,b-25,a+42,b-25})elseif l==3 then ab(a+32,b-15,8);for h=0,5 do local i=h*1.05;m({a+32+8*math.cos(i),b-15+8*math.sin(i),a+32+10*math.cos(i+0.3),b-15+10*math.sin(i+0.3)})end
elseif l==4 then m({a+24,b-13,a+24,b-25,a+28,b-30,a+38,b-30,a+42,b-25,a+42,b-13});ab(a+33,b-21,3);m({a+33,b-30,a+33,b-36,a+37,b-36})else y(a+21,b-21,12,2);A(a+33,b-24,8,11)end
if f>58 then af(a+f-9,b)end
end
a8[3]=function(a,f,o,b,l)
local n=a+10
y(n-3,b-38,6,34);y(n-7,b-4,26,4);A(n+3,b-37,15,10);y(n+9,b-27,3,7);y(n+2,b-15,18,3);ab(n+22,b-32,4)if l==2 then ak(n+4,b-36,13,8,2)elseif l==4 then ab(n+11,b-18,5)else y(n+7,b-19,8,4)end
if f>50 then af(n+32,b-1,true)end
if f>70 then A(a+f-14,b-22,12,22);m({a+f-14,b-15,a+f-2,b-15});m({a+f-14,b-8,a+f-2,b-8})end
end
a8[4]=function(a,f,o,b,l,aM)y(a+2,b-14,f-5,2);y(a+2,b-7,f-5,2)for h=0,z((f-8)/9)-1 do ab(a+7+h*9,b-9,2)end
m({a+6,b-5,a+6,b});m({a+f-8,b-5,a+f-8,b})
for h=0,z((f-26)/17)do T[aM](a+4+h*17,b-15)end
local k=a+f-12
A(k-4,o+6,12,8);m({k+2,o+14,k+2,o+22,k-5,b-26,k-8,b-22,k-5,b-26,k-1,b-23})end
local bH={}bH[1]=function(a,f,o,b,aM)local l=F(f-6,46)af(a+l-8,b-10);A(a+7,b-23,9,3);m({a+12,b-20,a+12,b-17})
y(a+3,b-17,l,2);ak(a+4,b-14,l-2,14,5);A(a+4,b-15,l-2,15)end
bH[2]=function(a,f,o,b,aM)local l=F(f-5,62)af(a+l-5,b-10);A(a+l-22,b-25,10,8);m({a+l-22,b-25,a+l-19,b-29,a+l-12,b-29,a+l-12,b-25})A(a+3,b-17,l,17);m({a+3,b-4,a+3+l,b-4})
for h=0,z((l-6)/15)-1 do T[aM](a+7+h*15,b-5)end
end
bH[3]=function(a,f,o,b,aM)local l=f-22
for C=0,1 do for h=0,z(l/14)-1 do T[aM](a+5+h*14,b-4-C*15)end;m({a+3,b-3-C*15,a+3+l,b-3-C*15})end
m({a+2,b,a+2,b-32,a+4+l,b-32,a+4+l,b})af(a+f-7,b);m({a+f-17,b-11,a+f-15,b-4,a+f-11,b-4,a+f-10,b-11,a+f-17,b-11})
end
local aQ={}function aQ.store(a,f,o,b,p)for C=0,2 do for h=0,z((f-6)/13)-1 do if(h*2+C+p)%5~=0 and not(C==2 and h%2==1)then A(a+3+h*13,b-12-C*13,12,12);m({a+3+h*13,b-7-C*13,a+15+h*13,b-7-C*13})end end end
end
aQ.office=aI.DRAW.office
function aQ.canteen(a,f,o,b,p)
for h=0,f>60 and 1 or 0 do local k=a+6+h*34;af(k,b-1,true);y(k+9,b-13,14,2);m({k+16,b-11,k+16,b});T.cup(k+11,b-14)end
m({a+f-12,b-20,a+f-3,b-20});bC(a+z(f/2)-8,o+6,16,14)end
function aQ.fix(a,f,o,b,p)aI.DRAW.work(a,f,o,b,p);if f>58 then af(a+f-7,b)end
end
function aQ.power(a,f,o,b,p)local n=a+18
ab(n,b-18,15);ab(n,b-18,12);ax(n,b-18,2)for h=0,2 do local i=h*1.05;m({n-12*math.cos(i),b-18-12*math.sin(i),n+12*math.cos(i),b-18+12*math.sin(i)})end
m({n,b-18,a+f-22,b-16});A(a+f-24,b-23,20,14);y(a+f-26,b-9,24,9);m({a+f-8,b-23,a+f-8,o});m({a+f-12,b-23,a+f-12,o})
end
function aQ.lab(a,f,o,b,p)for h=0,f>62 and 1 or 0 do local k=a+4+h*36;m({k+12,b,k+17,b-14,k+22,b});m({k+8,b-12,k+24,b-32,k+28,b-28,k+12,b-8,k+8,b-12});m({k+14,b-16,k+22,b-26,k+23,b-21});af(k+3,b)end
end
function aQ.dock(a,f,o,b,p)A(a+f-34,b-40,32,40);ak(a+f-33,b-39,30,13,4)
T.crate(a+f-29,b-1);T.crate(a+f-17,b-1);T.crate(a+f-23,b-11);af(a+f-44,b)if f>62 then T.crate(a+4,b-1);T.crate(a+4,b-11)end
end
function aQ.show(a,f,o,b,p)A(a+3,o+8,f-8,b-o-16);m({a+8,o+30,a+22,o+12});m({a+13,o+32,a+27,o+14})
T.coat(a+14,b-12);ax(a+19,b-25,2);m({a+19,b-12,a+19,b-9});T.chair(a+f-26,b-9);m({a+3,b-9,a+f-5,b-9})m({a+f-12,o+8,a+f-12,o+14,a+f-16,o+18,a+f-8,o+18,a+f-12,o+14})end
aQ.empty=aI.DRAW.empty
local E,bZ=404,88
local at
local function bz(g)
local q=s.rooms(g)local _=0
for H,ac in ipairs(q)do _=x(_,#ac)end
local D=F(90,z(336/_))local K=F(76,z((E-bZ-54)/#q))return q,_,D,K,240-z(_*D/2)end
local function bs(g,a,f,c,dx)if dx then
local t=x(1,ah(f/45))
local p=f/t
local v=a+f-20
y(v,c-60,11,60);y(v-2,c-62,15,3)if g.cond>0 and not g.conserved then for h=0,2 do ab(v+10+h*9,c-66-h*5,4+h)end end
aO({v-2,c-62,v+13,c-62,v+13,c,v-2,c})for h=0,t-1 do
local i=a+h*p
m({i,c,i,c-22,i+p,c,i,c});for k=1,3 do m({i+3,c-3-k*4,i+p*(1-(3+k*4)/22)-3,c-3-k*4})end
m({i+1,c-22,i+1,c});aO({i,c,i,c-22,i+p,c})end
y(a-4,c-2,f+8,4)else
local l=F(f+6,150)local i=a+z((f-l)/2)A(i,c-30,l,20);A(i+2,c-28,l-4,16);m({i+10,c-10,i+10,c-4});m({i+l-10,c-10,i+l-10,c-4})y(a-5,c-4,f+10,5);m({a-2,c-7,a+f+2,c-7})
end
end
local function b2(g)local q,_,D,K,V=bz(g)local bh=aa.retail(g)ai.begin(0,84,479,424,1,0,0,E)ai.at(0,0)for i=#q,1,-1 do
local Z=E-(i-1)*K
local Q=Z-K
for n,r in ipairs(q[i])do
local a,h,t=V+(n-1)*D,aP(r)local p=g.id*3+i*5+n*3
local a1,f,o,b=a+5,D-9,Q+4,Z-5
if g.cond<5 then local k=a+8+p*7%(D-24);m({k,Q+4,k+5,Q+12,k+1,Q+18,k+7,Q+27})end
if a7[h]then
local aM=c6[g.prof or 1][a7[h]]if t==1 then a8[1][g.prof or 1](a1,f,o,b)elseif t==4 then a8[4](a1,f,o,b,g.prof,aM)else a8[t](a1,f,o,b,g.prof)end
if K>60 then cj(a1+f-(t==4 and 30 or 44),t==4 and 14 or 44,o+18,aM,t==4 and 0 or 3,0)end
elseif as[h]then
bH[t](a1,f,o,b,as[h][3])if t<3 then if K>58 then cj(a1,f,o+14,as[h][3],9,p);end;cj(a1,f,o+(K>58 and 29 or 14),as[h][3],9,p+2)end
else aQ[h](a1,f,o,b,p)end
if not bh then m({a+4,Z-4,a+D-4,Z-4})else local e={};for k=0,z((D-8)/8)do local O=a+4+k*8;for H,dM in ipairs({O,Z-4,O,Z-1,O,Z-4})do e[#e+1]=dM end end;m(e)end
y(a-(n==1 and 2 or 1),Q,n==1 and 5 or 3,K)if n==#q[i]then y(a+D-2,Q,5,K)end
y(a-2,Z-1,D+5,3)if i==#q or n>#q[i+1]then y(a-2,Q-1,D+5,4)end
aO({a,Q,a+D,Q,a+D,Z,a,Z})end
local aH=q[i+1]and#q[i+1]or 0
if i<#q and#q[i]>aH then local e,l=V+aH*D+4,V+#q[i]*D;m({e,Q-9,l,Q-9,l,Q-2});m({e,Q-5,l,Q-5})end
end
bs(g,V,#q[#q]*D,E-#q*K,not bh)if g.b then
local t=g.b.fl
local a=V+#(q[t]or{})*D+6
local c=E-(t-1)*K
if a+46<478 then m({a,c,a,c-56});m({a+40,c,a+40,c-56});for h=1,3 do m({a-3,c-h*17,a+43,c-h*17})end;m({a,c,a+40,c-17,a,c-34,a+40,c-51});y(a+8,c-22,16,4)end
end
m({14,E,14,E-62,24,E-66,24,E-62})ai.tree(466,0,52)if V>70 then if bh then ai.tree(44,0,46,true)else local b=E;ax(28,b-4,4);ax(58,b-4,4);A(38,b-26,28,18);ak(39,b-25,26,16,6);m({20,b-5,20,b-14,25,b-22,37,b-22,37,b-5,20,b-5})end end
m({0,E+1,479,E+1});m({0,E+2,479,E+2})ai.hatch(0,E+4,479,E+4,470,E+18,-9,E+18,9)return ai.tidy(16)end
local function bm(g)local o={g.id,g.cond<5 and 1 or 0,g.conserved and 1 or 0,d.year,g.b and g.b.fl or 0}for H,ac in ipairs(s.rooms(g))do o[#o+1]=table.concat(ac,',')end
return table.concat(o,';')end
function s.open(g)s.h=nil;for t,r in ipairs(aa.firms)do if r==g then aa.selIdx=t end end;d.err=nil;d.screen='plant'end
local function cX()local g=aa.firms[aa.selIdx];return s.has(g)and g or nil end
local function ci()local g=cX()
if not g then d.screen='business';return end
local q,_,D,K,V=bz(g)if s.h~=g.id then s.h,s.f,s.c,s.add=g.id,1,1,nil end
s.f=ay(s.f,1,#q);s.c=ay(s.c,1,#q[s.f])local bh=aa.retail(g)d.header(g.name,B.title(B.Cities()[g.cid])..j(false,' · rooms ')..s.total(g)..j(false,' of ')..s.limit(g)..j(false,' · equipment ')..g.cond..'/10')
local h=bm(g)if not at or at.k~=h then at={k=h,out=b2(g)}end
local bd=d.oy
d.oy=0
ai.show(at.out)if bh then d.bold(V+z(#q[#q]*D/2)-73,E-#q*K-29,g.fmt==9 and j(false,'STORE')or j(false,'SHOP'),146,15,true)end
for i,ac in ipairs(q)do for n in ipairs(ac)do
local a,c=V+(n-1)*D,E-i*K
if not s.add and i==s.f and n==s.c then for k=3,5 do d.box(a+k,c+k,D-2*k,K-2*k)end end
d.hit(a,c,D,K,function()s.f,s.c,s.add=i,n,nil end,'section '..i..':'..n)end end
if g.cond>0 then for i=1,#q+1 do if s.canAdd(g,i)then
local t=q[i]and#q[i]or 0
local a,c=V+t*D+(i==1 and 8 or z(D/2)-18),E-i*K+z(K/2)-18
if i==#q+1 then a,c=V-46>4 and V-46 or 6,x(88,E-#q*K-38)elseif i==1 then a=F(438,a)end
bM(a,c,function()s.add=i end)end end end
d.oy=bd
local c=412
local p=s.stats(g)local Y,b=aP(q[s.f][s.c])
if s.add and s.canAdd(g,s.add)then
local au=s.job(g,s.add)d.bold(16,c,s.add==#q+1 and j(false,'A new floor')or s.add==1 and j(false,'An extension at the side')or j(false,'An extension on floor ')..s.add,448,21)d.wrap(j(false,'Contractors or your own workers build it. You decide what goes in when it is done.'),c+28,444,21,2)
d.btn(8,c+80,464,54,j(false,'Choose builders · about ')..d.dollars(aU.usual(g.cid,au)),function()aU.tender(au)end)else
d.bold(16,c,s.name(g,Y)..(#q>1 and j(false,' · floor ')..s.f or''),448,21)local cm
if s.works(Y)then
local k,J=s.gears(g)[b],aa.FORMATS[g.fmt]cm=s.gearName(g,b)..j(false,'. Places: ')..x(1,bv(J[5]*k[1]))..j(false,', output up to ')..ah(J[5]*J[6]*k[2])..j(false,' a week.')..(as[Y]and(B.Cities()[g.cid].class or 1)<as[Y][7]and j(false,' The town is small, few buy.')or'')
else cm=a5[Y]and d.upper(P(a5[Y][4]))..'.'or j(false,'Bare walls and an echo. Decide what it will be.')end
d.wrap(cm,c+28,444,21,2)local c0=s.works(Y)d.btn(8,c+80,c0 and 228 or 464,54,Y=='empty'and j(false,'What will it be?')or j(false,'Purpose'),function()s.mode='room';d.screen='plant_pick'end)
if c0 then d.btn(244,c+80,228,54,j(false,'Equipment'),function()s.mode='gear';d.screen='plant_pick'end)end
end
if g.b then
local c_=g.b.st or g.b.cw and g.b.cw.n<1
d.text(16,c+146,c_ and j(false,'The building has stopped.')or j(false,'Being built. Weeks left: ')..g.b.w..(g.b.ct and g.b.ct.r>0 and j(false,', still to pay ')..d.dollars(g.b.ct.r)or'')..'.',448,18)
if c_ then d.btn(268,c+138,204,42,j(false,'Find people'),function()aU.tender(s.job(g,g.b.fl))end)end
else d.text(16,c+146,j(false,'Places for workers ')..p.slots..j(false,', price bonus $')..p.val..'.',448,18)end
local dv=(g.hasManager and({2,3,12})[g.mgrTier]or 1)+p.order
d.wrap(p.teams>dv and j(false,'Too much for one: a third of the income is lost. Get a manager or an office.')or bh and j(false,'Different departments sell more than equal ones.')or j(false,'Different goods raise the price; the town buys less of the same.'),c+172,444,20,2)
d.btn(8,c+218,228,52,j(false,'To a trade fair'),function()if d.Trip then d.Trip.owner(g)end end)if bh then d.btn(244,c+218,228,52,j(false,'Cash and staff'),function()d.open('business',1)end)else d.btn(244,c+218,228,52,j(false,'Land around'),function()dd.showFirm(g)end)end
d.bottom(function()d.open('business',1)end)end
local function bp()local g=cX()if not g then d.screen='business';return end
local ac=s.rooms(g)[s.f]local r=ac and ac[s.c]if not r then d.screen='plant';return end
local Y,b=aP(r)local cC=d.go('plant')if s.mode=='gear'and s.works(Y)then
d.header(j(false,'Equipment'),s.name(g,Y))local c=78
for t,k in ipairs(s.gears(g))do
local dt=d.year<k[7]d.card(8,c,464,116)d.bold(18,c+8,s.gearName(g,t),440,20)local L=ah((k[2]-1)*100)local o={}if L~=0 then o[#o+1]=j(false,'output ')..(L>0 and'+'or'')..L..'%'end
if k[1]<1 then o[#o+1]=j(false,'half the people')end
if k[3]>0 then o[#o+1]=j(false,'price +$')..k[3]end
if k[4]>1 then o[#o+1]=j(false,'buyers +')..ah((k[4]-1)*100)..'%'end
if k[5]>1 and#o<3 then o[#o+1]=j(false,'faster wear')end
d.wrap(#o>0 and d.upper(table.concat(o,', '))..'.'or j(false,'Cheap and simple. Nothing to break.'),c+34,440,18,2)if t==b then d.text(18,c+84,j(false,'Installed now'),440,18)elseif dt then d.text(18,c+84,j(false,'Available from ')..k[7]..j(false,''),440,18)
else d.btn(264,c+70,200,42,j(false,'Buy · ')..d.dollars(s.gearCost(g,t)),function()if s.setGear(g,s.f,s.c,t)then d.screen='plant'end end)end
c=c+124
end
d.wrap(j(false,'Old equipment goes for scrap. The firm pays first, then your wallet.'),c+4,444,21,2)
d.bottom(cC);return
end
d.header(j(false,'What will it be?'),j(false,'cash and wallet: ')..d.dollars(bf(g)))local aj={}if aa.retail(g)then for H,J in ipairs(bF)do aj[#aj+1]={J[1],J[8]and d.year<J[8]and j(false,'from ')..J[8]..j(false,'')or(B.Cities()[g.cid].class or 1)<J[7]and j(false,'town too small')or J[5]>0 and j(false,'dearer by $')..J[5]or j(false,'bought daily')}end
else for H,h in ipairs({'a','b','c'})do aj[#aj+1]={h,j(false,'workshop')}end end
for H,h in ipairs(aa.retail(g)and c7 or c5)do aj[#aj+1]={h,P(a5[h][3])}end
for C,J in ipairs(aj)do
local a,c=8+(C-1)%2*234,76+z((C-1)/2)*67
d.card(a,c,230,61,function()if J[1]==Y or s.setRoom(g,s.f,s.c,J[1])then d.screen='plant'end end)
d.bold(a+10,c+7,s.name(g,J[1]),212,18)d.text(a+10,c+34,(J[1]==Y and j(false,'now')or d.dollars(s.roomCost(g,J[1])))..' · '..J[2],212,16)end
d.bottom(cC)end
R.reg('plant',{reset=function()at=nil;s.h=nil end,week_end=cp,extra=function()
local L={}for H,g in ipairs(aa.firms)do if g.r then L[g.id]={r=g.r,b=g.b,x=g.ext,d=g.deal}end end
return{f=L}end,setExtra=function(a)for H,g in ipairs(aa.firms)do local i=a.f and a.f[g.id];if i then g.r,g.b,g.ext,g.deal=i.r,i.b,i.x,i.d;s.sync(g)end end
end,
screens={plant=ci,plant_pick=bp},})
end
do
local d=R.V
local ad,aD,bI,de=d.Scene,d.Jobs,d.Transit,d.Week
if not(ad and aD and bI)then return end
local z,F,x,ah,ay=R.math.fl,R.math.min,R.math.max,R.math.round,R.math.clamp
local j=d.L
local B,bE,bX,ag=d.World,d.Civic,d.Know,d.Hero
local W=ad.dice
local function P(O)return j(O[1],O[2])end
local function X()return d.elapsed or 0 end
local w={cur=nil,next=21,no=0,road=0,work=14,count=0}d.Trip=w
function w.away()local n=w.cur;return n~=nil and B.S(d.hero)==n.c end
function w.hotel(I)local n=w.cur;if d.Runs and d.Runs.cur and d.Runs.cur.at and I==d.Runs.cur.to then return true end;return n~=nil and I~=nil and I==n.c and X()<=n.e+1 end
local function bA()local n=w.cur;return n and x(0,n.e-X())or 0 end
local a0={work={{false,'to another plant'},{false,'They are starting a new shop and need someone who has seen one run.'},5},
study={{false,'on a course'},{false,'They teach new methods, feed you in a canteen and give a mark at the end.'},8},fair={{false,'to a trade fair'},{false,'Pavilions, a band and people with cards. Show the goods and look at what others have.'},4},
audit={{false,'on an inspection'},{false,'The papers there do not add up. Sort it out quietly.'},5},aid={{false,'to help out'},{false,'They are short of hands: many sick and few doctors.'},6},
}w.KIND=a0
local db={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local bT={{{false,'Take their machine apart'},4,22,3,4,{craft=2},{false,'One part was left over. The machine runs faster.'},{stress=6},{false,'Seven parts were left over. The whole shop put it back by evening.'},'work'},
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
}w.ACT=bT
local cy={{false,'engineer'},{false,'foreman'},{false,'bookkeeper'},{false,'buyer'},{false,'laboratory assistant'}}local function b5(i,l)local dI,Z=B.xy(B.Cities()[i].cells[1]);local dJ,dK=B.xy(B.Cities()[l].cells[1])
return x(1,math.abs(dI-dJ)+math.abs(Z-dK))end
local function cc(i,l)local a9
for H,bO in ipairs(bI.listTickets(i,l))do if bO.hours>0 and bO.seats>=0 and(not a9 or bO.hours<a9)then a9=bO.hours end end
return ay(a9 or ah(b5(i,l)*0.6),2,30)
end
w.hours=cc
function w.place(aA,Y)local dq=B.Cities()[aA]local aj={}for I,o in ipairs(B.Cities())do
if I~=aA and not o.ghost and o.country==dq.country then
local ae=Y=='work'and(o.now or 0)>0 or Y=='study'and o.services and o.services[2]and o.services[2].open>0
or Y=='fair'and o.class>=2 or Y=='audit'or Y=='aid'if ae then aj[#aj+1]={I,b5(aA,I)-o.class*(Y=='fair'and 14 or 3)+W(16)}end
end
end
if#aj==0 then return nil end
table.sort(aj,function(i,l)return i[2]<l[2]end)return aj[W(F(3,#aj))][1]
end
local function dw()local C,e=aD.current,d.person
if not C or w.cur or X()<w.next or(C.weeksWorked or 0)<3 or(e.illness or 0)>0 or B.S(d.hero)~=C.cid then return false end
if(d.Politics and d.Politics.mayorCid>0)or(C.tier or 1)<2 and W(4)>1 then return false end
local cd=db[aD.role(C.roleId)[2]]if not cd then return false end
local h=cd[W(#cd)]local I=w.place(C.cid,h)if not I then return false end
w.next=X()+75+W(60)return ad.push('trip_offer',{c=I,k=h,m=x(2,ah(C.weeklyPay*0.06)),n=a0[h][3]+W(3)})
end
local function bJ(I,Y,bj,dj,b7)local aA=B.S(d.hero)local v=cc(aA,I)w.cur={c=I,h=aA,k=Y,s=X(),e=X()+bj+z(v/20),p=0,n=5+z(bj/2),d=-1,u={},f=b7,m=dj}local C=aD.current
if C and not b7 then C.leaveUntil=w.cur.e+4 end
w.quiet=true
local ae=bI.ride(v,'ride',B.Cities()[I].cells[1])w.quiet=nil
if not ae then w.cur=nil;return false end
w.cur.e=X()+bj
if C and not b7 then C.leaveUntil=w.cur.e+4 end
d.Items.syncHousing()d.log(j(false,'Business trip'),B.title(B.Cities()[I])..', '..P(a0[Y][1])..j(false,', days: ')..bj..'.')
return true
end
w.go=bJ
function w.shift()local n,C,e=w.cur,aD.current,d.person
if not n or X()>n.e then return 0 end
if C and not n.f then C.lastShiftDay=X();C.shiftsDone=(C.shiftsDone or 0)+1 end
if n.d~=X()then n.p=n.p+1;e.energy=x(0,e.energy-14)end
e.cash=e.cash+(n.m or 0)return 1
end
function w.act(ao)local n,i,e=w.cur,bT[ao],d.person
if not n or not w.away()or n.u[ao]then return false end
if X()>n.e then d.err=j(false,'Time is up, go home.');return false end
if e.energy<i[3]+4 then d.err=j(false,'Not enough energy. Sleep on it.');return false end
if i[6]=='gift'and e.cash<4 then d.err=j(false,'You need $4.');return false end
if not de.spend(i[2]*60)then return false end
return R.tx(function()n.u[ao]=1
e.energy=x(0,e.energy-i[3])local ae=i[5]==0 or W(12)<=(e.stats[i[5]]or 5)+2
local bx,cl,be=ae and i[6]or i[8],ae and i[7]or i[9],ae and i[4]or 0
local p=P(cl)local dg=aD.current and aD.current.craftId or 11
if bx=='pal'then
local t=bE.mayor({originId=n.c*31+ao*7+X()})bX.addContact(t,P(cy[W(#cy)]),n.c,14)p=p..j(false,' A new acquaintance: ')..t..'.'elseif bx=='bribe'then
local t=8+W(10);e.cash=e.cash+t;e.mood=x(0,(e.mood or 60)-8);p=p..' +$'..t..'.'if W(100)<=25 and d.EduLaw then d.EduLaw.openCase(n.c,j(false,'A bribe at an inspection'),90,14,3);p=p..j(false,' You were seen.')end
elseif bx=='gift'then e.cash=e.cash-4;n.g=1
elseif bx then
local r={}for h,O in pairs(bx)do if h=='p'then be=O elseif h=='craft'then r.craft={dg,O}else r[h]=O end end
p=p..' '..ad.fx(e,r,{})end
if be~=0 then n.p=x(0,n.p+be);if be>0 then n.d=X()end end
w.msg=p..(be~=0 and j(false,' Task: ')..(be>0 and'+'or'')..be..'.'or'')
return true
end)end
function w.grade()local n=w.cur;local k=n.p/n.n;return k<0.6 and 1 or k<1 and 2 or k<1.5 and 3 or 4 end
local function dn()local n,C,e=w.cur,aD.current,d.person
local b=w.grade()w.cur,w.msg=nil,nil
w.count=w.count+1
local p=''
if n.g then
for H,h in ipairs(bX.contacts)do if h.cid==n.h then h.trust=ay((h.trust or 20)+3,0,100)end end
if d.Family and d.Family.p then d.Family.p.love=F(100,(d.Family.p.love or 50)+6)end
e.mood=ay((e.mood or 60)+4,0,100)p=j(false,' The presents were welcome.')
end
if n.f then
for H,g in ipairs(d.Biz.firms)do if g.id==n.f then
local av=({1,1.12,1.25,1.4})[b]if av>1 then g.deal={m=av,w=8};p=p..j(false,' Orders: sales +')..ah((av-1)*100)..j(false,'% for eight weeks.')end
end end
elseif C then
local cg=ah(C.weeklyPay*({0,0.1,0.25,0.45})[b])if cg>0 then e.cash=e.cash+cg;p=p..j(false,' Bonus $')..cg..'.'end
local aZ=({0,1,3,6})[b]+(n.k=='study'and b>1 and 3 or 0)if aZ>0 then ag.gainCraft(e,C.craftId or 3,aZ);p=p..' '..ag.craftName(C.craftId or 3)..' +'..aZ..'.'end
if b==4 or b==3 and n.k=='study'then
e.hasRec=true
if(C.raises or 0)<6 then C.basePay=(C.basePay or C.weeklyPay)+(b==4 and 3 or 2);C.raises=(C.raises or 0)+1;C.weeklyPay=aD.effectivePay(e,C.basePay,C.craftId or 3);p=p..j(false,' Your pay is now $')..C.weeklyPay..j(false,' a week.')end
elseif b==1 then e.stress=F(100,(e.stress or 0)+10);w.next=X()+90 end
C.leaveUntil=0
end
d.log(j(false,'Business trip'),({j(false,'Back with nothing.'),j(false,'It went as usual.'),j(false,'The job is done.'),j(false,'A brilliant trip.')})[b])
ad.push('trip_end',{c=n.c,g=b,m=p})end
function w.back()local n=w.cur
if not n then return false end
return R.tx(function()local I=B.S(d.hero)w.quiet=true
local ae=I==n.h or bI.ride(cc(I or n.c,n.h),'ride',B.Cities()[n.h].cells[1])w.quiet=nil
if not ae then return true end
dn();d.Items.syncHousing()d.screen=ad.q[1]and'scene'or'place'return true
end)end
function w.owner(g)local aA,e=B.S(d.hero),d.person
if w.cur then d.err=j(false,'You are on a trip already.');return false end
if not aA or aA~=g.cid then d.err=j(false,'The samples are in the firm\'s store: go there first.');return false end
if g.deal then d.err=j(false,'Orders from the last fair are not done yet.');return false end
local I=w.place(aA,'fair')if not I then d.err=j(false,'No fairs nearby: it takes a bigger town in your country.');return false end
local a2=14+ah(b5(aA,I)*1.2)+4*a0.fair[3]
d.confirm(j(false,'Take the goods to a trade fair?'),B.title(B.Cities()[I])..j(false,', days: ')..a0.fair[3]..j(false,'. Tickets, a stall and a hotel: ')..d.dollars(a2)..j(false,'. The better it goes, the more orders you get for eight weeks.'),function()
if e.cash+x(0,g.cash)<a2 then d.err=j(false,'You need ')..d.dollars(a2)..'.';return end
aD.guardLeaveTown(B.Cities()[I].cells[1],function()R.tx(function()d.Biz.payFrom(g,a2);if bJ(I,'fair',a0.fair[3],0,g.id)then d.screen='mission'end;return true end)end)
end,j(false,'Go'))end
ad.add({trip_offer={must=true,t={false,'A business trip'},x={false,'You are called to the office. "Pack your things. The town is {c}. We pay the ticket and the hotel, plus a daily allowance, and your room at home will wait."'},
o=function(H,i)local h=a0[i.k]return{{{'Ехать '..P(h[1])..' · дней '..i.n..', по $'..i.m,'Go '..(h[1][2]or'')..' · '..i.n..' days, $'..i.m..' each'},function()w.no=0;if not bJ(i.c,i.k,i.n,i.m)then return false end;if d.person.alive then d.screen='scene'end;return P(h[2])end,{false,'You have arrived. Your tasks are under "Place".'}},
{{false,'Ask for a bigger allowance'},function(e)if W(12)<=(e.stats[5]or 5)+1 then i.m=i.m+x(1,ah(i.m*0.6))else e.stress=F(100,(e.stress or 0)+4)end
if not bJ(i.c,i.k,i.n,i.m)then return false end;if e.alive then d.screen='scene'end;return j(false,'The allowance: $')..i.m..'. '..P(h[2])end,{false,'You bargained and went.'}},
{{false,'Refuse'},function(e)w.no=w.no+1;w.next=X()+45*w.no;e.stress=F(100,(e.stress or 0)+3);return w.no>1 and j(false,'They wrote it down. You will be asked less often.')or''end,{false,'The director\'s nephew went. They lost both him and the suitcase.'}},
}end},trip_end={must=true,quiet=true,t={false,'Home again'},x={false,'The town of {c} is behind the carriage window. {m}'},more=nil,o=function(H,i)return{{({{false,'Say nothing about it'},{false,'Tell it in two words'},{false,'Tell it over supper'},{false,'Tell it for a week'}})[i.g],{mood=i.g*3,stress=-4},({{false,'They only asked about the weather. It was good.'},{false,'"Fine," you said. They understood.'},{false,'Everyone listened. Even the kettle.'},{false,'By Friday the story had grown a bear.'}})[i.g]}}end},
road_chess={t={false,'A fellow traveller with chess'},x={false,'The old man opposite sets up his chessmen. A salt cellar stands for a rook and a thimble for the queen.'},
o={{{false,'Play'},function(e,i)local ae=W(12)<=(e.stats[4]or 5)+1;return ad.fx(e,{mood=ae and 10 or 5,stress=-8},i)..(ae and j(false,' You took the thimble. The old man raised his hat.')or j(false,' Checkmated by a salt cellar.'))end},{{false,'Ask about his life'},{trust=3,mood=6},{false,'He has travelled this road forty times and never once looked out of the window.'}},{{false,'Sleep'},{energy=10},{false,'You dreamt you were a knight.'}}}},
road_cards={t={false,'Merry company'},x={false,'Three men in caps offer a game, "just for fun, a dollar a go". They have their own pack, and it is warm.'},
o={{{false,'Play · $6'},function(e,i)if e.cash<6 then d.err=j(false,'You need $6.');return false end;local ae=W(10)<=2;return ad.fx(e,{cash=ae and 14 or-6},i)..(ae and j(false,' They did not expect it. You got off early.')or j(false,' Five aces. You saw all five.'))end},{{false,'Call the conductor'},{fame=2,stress=3},{false,'The conductor sat down as the fourth.'}},{{false,'Turn to the window'},{mood=2},{false,'In the window there are a field, a cow and no tricks.'}}}},
road_child={t={false,'Somebody\'s child'},x={false,'A boy of about five sat down and said his mother "will be right back". That was two stops ago.'},
o={{{false,'Look for the mother'},{energy=-12,trust=5,fame=3,mood=8},{false,'You found her in the dining car. She was looking for him there.'}},{{false,'Feed him a pie and wait · $1'},{cash=-1,mood=10},{false,'The mother came. The boy introduced you as an old friend.'}},{{false,'Hand him to the guard'},{stress=3},{false,'The guard sighed and took out a second mug.'}}}},
road_stop={t={false,'Not moving'},x={false,'Snow on the line ahead, or a fallen tree, or a sleeping signalman. Opinions differ. Two hours already.'},
o={{{false,'Go and clear the way'},{energy=-20,fame=3,mood=6},{false,'It was the sleeping signalman. You cleared him too.'}},{{false,'Make tea for everybody'},{trust=4,mood=6,stress=-5},{false,'By the time you left, the carriage was one family. A rather loud one.'}},{{false,'Quarrel with the train master'},{stress=6},{false,'He agreed with everything. The train stayed where it was.'}}}},
road_case={t={false,'The wrong suitcase'},x={false,'You open the suitcase and the things are not yours: sheet music, a tailcoat and a live tortoise.'},o={{{false,'Take it back to the station'},{mood=8,fame=3,energy=-6},{false,'The violinist wept and hugged the tortoise. You got tickets and your own case.'}},{{false,'Sell the tailcoat'},{cash=11,mood=-6},{false,'You let the tortoise go. It left without looking back, by evening.'}}}},
road_song={t={false,'A song to the bend'},x={false,'Your companion sings. Loudly, and always the same song. The town is still far.'},o={{{false,'Sing along'},{mood=10,stress=-10},{false,'By the end of the road there were two voices and one sore throat.'}},{{false,'Suggest another song'},function(e,i)return ad.fx(e,W(2)==1 and{mood=8,trust=3}or{stress=4},i)..j(false,' He knew that one too. The tune was the same.')end},{{false,'Bear it'},{stress=5},{false,'At night you caught yourself on the second verse.'}}}},
road_buffet={t={false,'A five-minute stop'},x={false,'Boiled potatoes with dill are sold on the platform. You can smell them from the last carriage. The whistle has gone once.'},
o={{{false,'Run for the potatoes · $1'},function(e,i)if e.cash<1 then d.err=j(false,'You need $1.');return false end;local ae=W(12)<=(e.stats[3]or 5)+3;return ad.fx(e,ae and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},i)..(ae and j(false,' You made it. The whole carriage envies you.')or j(false,' You caught the train at a run, potatoes in your cap.'))end},{{false,'Buy from the window · $2'},{cash=-2,satiety=20,rations=1},{false,'You got a pickled cucumber and some advice.'}},{{false,'Just smell it'},{mood=2,satiety=-3},{false,'That is a little like eating.'}}}},
road_talk={t={false,'Talk in the dark'},x={false,'The light went out. A voice from above suddenly asked: "Would you change your life if they let you?"'},
o={{{false,'"I would"'},{mood=-3,stress=-8},{false,'"So would I," came the answer. It helped you both.'}},{{false,'"No"'},{mood=10},{false,'You were surprised how fast you said it.'}},{{false,'Pretend to be asleep'},{stress=2},{false,'In the morning everybody pretended they had slept.'}}}},
job_boss={t={false,'In charge'},x={false,'The boss is ill and left you the keys, the stamp and a note: "Just don\'t touch anything."'},o={{{false,'Put things in order'},function(e,i)local ae=W(12)<=(e.stats[4]or 5)+2;return ad.fx(e,ae and{fame=3,cash=6,energy=-14}or{stress=10},i)..(ae and j(false,' The boss came back and could find nothing for a week. Then he saw that everything was in its place.')or j(false,' You touched something.'))end},{{false,'Touch nothing'},{stress=-4,mood=3},{false,'The stamp lay there for a week. The world did not end.'}},{{false,'Send everyone home early'},{trust=8,stress=-6},{false,'They will remember you at every anniversary.'}}}},
job_new={t={false,'The new one'},x={false,'A newcomer has been put next to you. They write down every word you say, including "oops".'},o={{{false,'Teach properly'},function(e,i)local C=aD.current;return ad.fx(e,{energy=-10,trust=5,craft={C and C.craftId or 3,2}},i)end,{false,'While explaining you found your own mistake, ten years old.'}},{{false,'Send for a square drill'},{mood=10},{false,'Back by evening. With a square drill.'}},{{false,'Let them just watch'},{stress=-3},{false,'A month later they worked with your gestures.'}}}},
job_idea={t={false,'A mistake in the drawing'},x={false,'According to the drawing the pipe goes through the chief accountant. Three people have signed it.'},o={{{false,'Say it aloud'},{fame=4,stress=5,mood=6},{false,'Silence. Then the accountant shook your hand.'}},{{false,'Correct it quietly'},{energy=-8,craft={6,2}},{false,'The pipe went round. Nobody ever knew the risk.'}},{{false,'Sign as the fourth'},{stress=8},{false,'The pipe was laid. The accountant was moved.'}}}},
job_feast={t={false,'The firm\'s anniversary'},x={false,'Tables are laid and the wall newspaper is up. It has your portrait. The nose is clearly not yours.'},o={{{false,'Propose a toast'},function(e,i)local ae=W(12)<=(e.stats[5]or 5)+2;return ad.fx(e,ae and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},i)..(ae and j(false,' Even the accounts office laughed.')or j(false,' The toast was longer than the patience.'))end},{{false,'Dance'},{mood=14,energy=-10,stress=-10},{false,'You did not know you could. Now everybody knows.'}},{{false,'Eat and watch'},{satiety=35,mood=4},{false,'The salad was the best speaker of the night.'}}}},
})local bG={'chess','cards','child','stop','case','song','buffet','talk'}function w.met(v)if w.quiet or d.Runs and d.Runs.quiet or v<3 or X()<w.road or W(100)>55 or not d.person.alive then return end
local h=bG[W(#bG)]if h==w.last then h=bG[W(#bG)]end
if ad.push('road_'..h,{c=B.S(d.hero)})then w.last=h;w.road=X()+6;d.screen='scene'end
end
local cA={'job_boss','job_new','job_idea','job_feast'}local function cp()if dw()then return end
local C=aD.current
if C and not w.cur and X()>=w.work and(C.weeksWorked or 0)>=2 and W(3)==1 then
local h=cA[W(#cA)]if h~=w.lastw and ad.push(h,{f=W(2)==1})then w.lastw=h;w.work=X()+40+W(30)end
end
end
local function dk(H,aN)local n=w.cur
if not n then return end
local aF=B.S(d.hero)if X()==n.e and aF==n.c and aN and not aN.stopReason then aN.stopReason=j(false,'The business trip is over. Time to go home.')end
if X()>n.e+4 then
w.cur=nil
d.log(j(false,'Business trip'),j(false,'You did not come back in time.'))if aF~=n.h then d.Items.onHexEnter(d.hero)end
end
end
local function ci()local n=w.cur
if not n then d.screen=B.S(d.hero)and'place'or'map';return end
local aH=X()>=n.e
d.header(j(false,'Business trip'),B.title(B.Cities()[n.c])..j(false,' · days left ')..bA())d.bold(16,76,j(false,'Done'),100,19)for h=1,n.n do local f=z(300/n.n);local a=120+(h-1)*f;if h<=n.p then d.ink(a,80,f-5,14)else d.box(a,80,f-5,14)end end
d.bold(424,76,n.p..'/'..n.n,50,19)local c=d.wrap(w.msg or P(a0[n.k][2])..j(false,' A working day without extra tasks still gives one point.'),106,444,22,5)+8
if w.away()then
for ao,i in ipairs(bT)do
if(not i[10]or i[10]==n.k)and c<560 then
local cI=n.u[ao]d.card(8,c,464,58,not cI and not aH and function()w.act(ao)end or nil)d.bold(18,c+6,P(i[1]),440,18)d.text(18,c+31,cI and j(false,'done')or i[2]..j(false,' h · energy -')..i[3]..(i[4]>0 and j(false,' · task +')..i[4]or i[4]<0 and j(false,' · task ')..i[4]or'')..(i[5]>0 and j(false,' · with luck')or''),440,16)
c=c+64
end
end
else d.wrap(j(false,'You are not in the town you were sent to. You can go home from here, the fare is paid.'),c,444,24);c=c+80 end
local b=w.grade()d.btn(8,622,464,58,j(false,'Go home · ')..({j(false,'failed'),j(false,'so-so'),j(false,'good'),j(false,'brilliant')})[b],function()
if aH or b>=3 then w.back()else d.confirm(j(false,'Go home early?'),j(false,'The job is not done: there will be hardly any bonus.'),w.back,j(false,'Go home'))end
end)d.bottom(d.go('place'))
end
R.reg('trips',{reset=function()w.cur,w.msg,w.next,w.no,w.road,w.work,w.count=nil,nil,21,0,0,14,0 end,week_end=cp,day_step=dk,extra=function()return{c=w.cur,n=w.next,o=w.no,r=w.road,w=w.work,k=w.count}end,
setExtra=function(a)w.msg=nil;w.cur,w.next,w.no,w.road,w.work,w.count=a.c,a.n or X()+21,a.o or 0,a.r or 0,a.w or X()+14,a.k or 0;if w.cur then d.Items.syncHousing()end end,deal_cards=function(cE)local n=w.cur
if n then cE[#cE+1]={j(false,'Business trip, ')..B.title(B.Cities()[n.c])..': '..n.p..'/'..n.n..j(false,', days ')..bA(),d.go('mission')}end
end,screens={mission=ci},})
end
do
local d=R.V
local z,F,x,ah,ay=R.math.fl,R.math.min,R.math.max,R.math.round,R.math.clamp
local j,am=d.L,d.roll
local B,bE,bX,ag,bV,ad,bY=d.World,d.Civic,d.Know,d.Hero,d.Items,d.Scene,d.Story
local W=ad.dice
local function P(O)return j(O[1],O[2])end
local u={own={},before={},life={},seen={},ruin=nil}d.Past=u
local at,cF
local function X()return d.elapsed or 0 end
local function aX(t)local n=B.Countries()[t];return n and B.title(n)or'?'end
local function ca(e,av,g)return e.sex==2 and g or av end
local b_={{false,'over a disputed border'},{false,'over the mines'},{false,'over a strait and its duties'},{false,'after a shot at a parade'},{false,'over the grain lands'}}
local aC={{false,'Grey fever'},{false,'Port influenza'},{false,'Red rash'},{false,'Winter plague'}}function u.world()local bm=d.seed..':'..d.base..':'..d.nations..':'..(d.totalHex or 0)if at and cF==bm then return at end
local L,a_={},B.Countries()local t=#a_
for h=1,4 do
local c=d.base-84+(h-1)*20+am(h,901,13)if am(h,902,100)<=(h==4 and 85 or 72)and t>0 then
local i,l=am(h,903,t),nil
for C=0,t-1 do local a=(i+C+am(h,904,t))%t+1;if a~=i and(not l or a_[i].adj and a_[i].adj[a])then l=a;if a_[i].adj and a_[i].adj[a]then break end end end
local r=F(d.base-1,c+1+am(h,905,5))if c<d.base-1 then L[#L+1]={k='war',y=c,e=r,a=i,b=l,w=l and(am(h,906,2)==1 and i or l)or i,why=am(h,907,#b_)}end
end
end
for h=1,3 do
if am(h,911,100)<=80 then local c=d.base-76+(h-1)*25+am(h,912,18);if c<d.base then L[#L+1]={k='flu',y=c,e=F(d.base-1,c+am(h,913,2)-1),nm=am(h,914,#aC)}end end
if am(h,915,100)<=70 then local c=d.base-70+(h-1)*24+am(h,916,16);if c<d.base then L[#L+1]={k='slump',y=c,e=F(d.base-1,c+1+am(h,917,3))}end end
end
for n=1,t do
for h=1,2 do if am(n*10+h,921,100)<=45 then local c=d.base-66+(h-1)*32+am(n*10+h,922,26);if c<d.base then L[#L+1]={k='hunger',y=c,e=c,a=n}end end end
end
table.sort(L,function(a,c)if a.y==c.y then return a.k<c.k end;return a.y<c.y end)at,cF=L,bm
return L
end
local function dE(r)return r.y==r.e and tostring(r.y)or r.y..'-'..r.e end
function u.eventText(r)if r.k=='war'then
if not r.b then return j(false,'Civil war, ')..aX(r.a)end
return j(false,'War: ')..aX(r.a)..j(false,' against ')..aX(r.b)..', '..P(b_[r.why or 1])..j(false,'. Winner: ')..aX(r.w)elseif r.k=='flu'then return P(aC[r.nm])..j(false,', an epidemic in every country')
elseif r.k=='slump'then return j(false,'World crisis, the factories stand idle')end
return j(false,'Crop failure and hunger, ')..aX(r.a)end
local function aF(r,n)return r.k=='war'and(r.a==n or r.b==n)or r.k=='hunger'and r.a==n or r.k=='flu'or r.k=='slump'end
function u.recentWar(n,dL)local a9
for H,aj in ipairs({u.world(),u.own})do for H,r in ipairs(aj)do if r.k=='war'and aF(r,n)and d.year-r.e<=dL then a9=r end end end
return a9
end
local cr={war={false,'The front crossed the town twice. Hardly a roof is whole, and half of the people never came back.'},
quake={false,'The earthquake lasted forty seconds. The town hall stood, some walls, and those who were out in the fields.'},fire={false,'The fire went from warehouse to warehouse for three days. Two thirds of the houses burned.'},
flood={false,'The dam broke at night. The water left in a week and took the lower streets and bridges with it.'},}local c3={war={false,'war'},quake={false,'earthquake'},fire={false,'the great fire'},flood={false,'a dam burst'}}
function u.makeRuin(I)local o=B.Cities()[I]local co=u.recentWar(o.country,9)local h=co and'war'or({'quake','fire','flood'})[am(I,931,3)]u.ruin={cid=I,k=h,y=co and co.e or d.base-1,n=o.pop}local aF=#u.before+1;while aF>1 and u.before[aF-1][1]>u.ruin.y do aF=aF-1 end
table.insert(u.before,aF,{u.ruin.y,B.title(o)..': '..P(cr[h])})o.basePop=o.basePop or o.pop
o.live=x(60,z(o.pop*0.42));o.children,o.seniors=nil,nil
end
function u.ruinText(I)local q=u.ruin
if not q or q.cid~=I or u.ruinLevel(I)<=0 then return nil end
return P(c3[q.k])..', '..q.y,P(cr[q.k])..j(false,' Before that ')..d.num(q.n)..j(false,' people lived here.')end
function u.ruinLevel(I)for H,av in ipairs(bY.mods)do if av.cid==I and av.ruin and av.left>0 then return z(100*av.left/av.total)end end
return 0
end
local function dA(o,J)local aG=u.ruinLevel(o.id or 0)if aG<=0 or o.ghost then return end
for h,b in pairs(o.services)do
local dr=h==1 and aG<85 or h==10 or h==4 and aG<70 or h==3 and aG<55 or h==16 or aG<25
bE.setOpen(o,h,dr and x(1,b.open-z(b.open*aG/130))or 0)
end
end
local dc={{1,{false,'as a tanner'},1},{2,{false,'in a tailor\'s shop'},1},{3,{false,'as a fitter in a workshop'},1},{4,{false,'as a joiner'},1},{5,{false,'at a potter\'s'},1},{5,{false,'as a glazier'},1},{6,{false,'as a mechanic'},1,1905},{7,{false,'at a jeweller\'s'},1},{7,{false,'at a watchmaker\'s'},1},
{8,{false,'in the fields and the cattle yard'},1},{9,{false,'behind a counter'},1},{9,{false,'as a pedlar'},1},{10,{false,'as a yard keeper and lamplighter'},1},{11,{false,'as a bookkeeper'},2},{12,{false,'as a hospital orderly'},1},{12,{false,'as a paramedic'},3},{13,{false,'as a village teacher'},2},{14,{false,'as a notary\'s clerk'},2},
{15,{false,'at a town paper'},2},{16,{false,'in the town council, papers and stamps'},2},{17,{false,'as a lineman'},1,1910,1},{18,{false,'as a plumber'},1,1900,1},{19,{false,'as a driver'},1,1925,1},{20,{false,'in a canteen kitchen'},1},{20,{false,'in a bakery, from three in the morning'},1},{21,{false,'on a building site'},1},{23,{false,'at a photographer\'s'},1,1895},
{25,{false,'as a pianist at weddings'},1},{26,{false,'on a fishing boat'},1,1800,1},{22,{false,'at a computing centre'},3,1965},}local bU={village={fam=1,only=1,who={false,'farmers'},jobs={{8,{false,'in the fields and the cattle yard'}},{4,{false,'as a carpenter for the neighbours'}}}},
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
}local cw={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function u.noDad(a3)return bU[a3]and bU[a3].noDad~=nil end
function u.compose(e,I,a3)local aS,ck,S=a3=='plain',a3=='soldier',bU[a3]or{}
if S.fam then e.familyTier=S.fam end
if S.only then e.edu=S.only elseif S.edu or e.familyTier==3 then e.edu=x(S.edu or 2,e.edu or 1)end
u.before,e.vet,e.noDad={},nil,nil
local L=u.before
local cb=B.Cities()[e.home]local a_=cb.country
local N=e.birthY
local bq=N*13+(e.day or 1)*31+(e.m or 7)*7+e.stats[1]*3+e.stats[4]+(d.hr or 1)%997
local h=0
local function q(t)h=h+1;return am(bq+h*17,940+h%37,t)end
local function M(c,dz,dm)L[#L+1]={c,j(dz,dm)}end
local f=ca(e,'','а')local function b(av,g)return ca(e,av,g)end
local cK=e.familyTier or 2
local bQ=cK==1 and({{false,'a farm hand'},{false,'a docker and a laundress'},{false,'a miner'}})[q(3)]or cK==2 and({{false,'a fitter'},{false,'a schoolteacher'},{false,'a postman'},{false,'an engine driver'}})[q(4)]or({{false,'a doctor'},{false,'a shop owner'},{false,'an engineer'}})[q(3)]
bQ=S.who or bQ
M(N,'Родил'..b('ся','ась')..' в г. '..B.title(cb)..', в семье '..P(bQ)..'.','Born in '..B.title(cb)..', the child of '..tostring(bQ[2])..'.')local bc,bb,aR,bl=S.orphan~=nil,false,nil,nil
local br=0
local function bL(O)local p=P(O);if d.ru then p=p:gsub('{a}',f):gsub('{им}',b('им','ей'))end;return p end
if S.child then L[#L+1]={N+S.child[1],bL(S.child[2])}end
if bc then M(N+7,'Родителей не стало. С сестрой развели по разным приютам.','The parents were gone. The sister was sent to another orphanage.')end
local aj={}for H,r in ipairs(u.world())do if aF(r,a_)and r.e>=N and r.y<d.year then aj[#aj+1]=r end end
local function du(r)return r.k=='war'and r.b~=nil and r.w~=a_ end
local cW=false
local function cV(c)if cW then return end
cW=true
if(e.edu or 1)>=2 then M(F(c,N+16),'Окончил'..f..' школу.','Finished school.')else M(F(c,N+12),'Школу приш'..'лось бросить: надо было работать.','Had to leave school and work.')end
end
local function dF(r,aE)bb=true
local p,g=x(r.y,N+18),r.e
aR,bl=p,g
local aV=q(5)if e.sex==2 and aV<=2 then aV=3 end
local au=({{false,'in the infantry'},{false,'as a scout'},{false,'as a medic'},{false,'with lorries and engines'},{false,'in the signals'}})[aV]
if e.sex==2 and aV==3 then au={false,'as a nurse'}end
if(e.edu or 1)>=3 and not S.edu and p<=N+22 and q(100)<=70 then
e.edu=2
M(p,'Учил'..b('ся','ась')..' в колледже, но война не дала закончить: фронт, '..P(au)..'.','Was at college, but the war cut it short: the front, '..tostring(au[2])..'.')
else M(p,'Война: '..aX(r.a)..(r.b and' и '..aX(r.b)or'')..'. Уш'..b('ёл','ла')..' на фронт, '..P(au)..'.','War: '..aX(r.a)..(r.b and' and '..aX(r.b)or'')..'. Went to the front, '..tostring(au[2])..'.')end
local bD=x(1,g-p+1)ag.gainCraft(e,24,F(46,16+bD*6+(aV==2 and 8 or 0)))
if aV==3 then ag.gainCraft(e,12,14)elseif aV==4 then ag.gainCraft(e,6,12);ag.gainCraft(e,19,12)elseif aV==5 then ag.gainCraft(e,17,14)end
e.stats[2]=F(10,e.stats[2]+1)local b6=ck and 60 or q(100)if b6<=28 then
M(F(g,p+1),'Ранение. Четыре месяца в госпитале, потом снова строй.','Wounded. Four months in hospital, then back to the ranks.');if aS then e.health=84 end
elseif b6<=38 and aS then
M(F(g,p+1),'Контузия под обстрелом. С тех пор плохо спит'..b('ся','ся')..'.','Shell shock under fire. Sleep has been poor since.');e.traits.shell=true;e.stress=26
elseif b6<=44 and aS then
M(F(g,p+1),'Осколок в колене. Комиссовали, хромота осталась.','A splinter in the knee. Discharged with a limp.');e.traits.lame=true
end
local c1=not du(r)local bo=q(100)<=24+(aV==2 and 14 or 0)e.vet={y=g,w=c1 and 1 or 0,m=bo and 1 or 0}if c1 then M(g,'Победа. Вернул'..b('ся','ась')..(bo and' с медалью: в городе здороваются первыми.'or' домой: ветеранов здесь уважают.'),'Victory. Came home'..(bo and' with a medal: people greet you first.'or': veterans are respected here.'))
else M(g,'Война проиграна. Вернул'..b('ся','ась')..' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч'..b('ился','илась')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for H,r in ipairs(aj)do
local aE=r.y-N
local cB=r.e-N
if r.k=='war'then
local bN=e.familyTier==3
if cB<16 then
local k=q(100)if bN and(k>40 or not aS)then M(x(N+1,r.y),'Война. Рояль заколотили досками и год жили на даче.','War. The piano was boarded up and the family spent a year in the country.')
elseif aS and k<=12 and not bc then
bc=true;M(x(N,r.y),'В войну погибли родители. Дальше детский дом.','Both parents were killed in the war. Then came the orphanage.')elseif aS and k<=40 then M(x(N,r.y),'Отец ушёл на войну и не вернулся. Мать работала в две смены.','Father went to war and never returned. Mother worked two shifts.');e.noDad=true;e.familyTier=x(1,e.familyTier-1)
elseif k<=70 then M(x(N+1,r.y),'Война. Эвакуация, чужой двор, хлеб по карточкам.','War. Evacuation, a strange yard, bread on coupons.');e.stats[2]=F(10,e.stats[2]+1)else M(x(N+1,r.y),'Война прошла стороной, но игрушки были из гильз.','The war passed at a distance, but the toys were shell cases.')end
elseif not bb and cB>=18 and aE<=42 and e.age>r.e-N-1 then
cV(r.y)local k=ck and(r.e>=d.year-3 and 1 or 75)or q(100)if S.unfit then M(x(r.y,N+18),'Война. Комиссия посмотрела, вздохнула и на фронт не взяла.','War. The medical board looked, sighed and did not send you to the front.')
elseif k<=(e.sex==2 and 38 or 62)then dF(r,aE)elseif bN and k<=88 then M(x(r.y,N+16),'Войну прове'..b('л','ла')..' в отделе снабжения: бумаги, печати и чужие сапоги.','Spent the war in the supply office: papers, stamps and other people\'s boots.');ag.gainCraft(e,11,14)
elseif bN then M(x(r.y,N+18),'На фронт не попал'..f..': семейный врач нашёл плоскостопие сразу трёх степеней.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif k<=88 and S.jobs then M(x(r.y,N+16),'Война. Работы прибавилось, людей убавилось.','War. More work and fewer people to do it.')
elseif k<=88 then M(x(r.y,N+16),'Войну проработал'..f..' на заводе: двенадцать часов у станка.','Spent the war in a factory: twelve hours a day at the machine.');ag.gainCraft(e,3,16);e.stress=18
else M(x(r.y,N+18),'От призыва скрыл'..b('ся','ась')..' у лесорубов. Об этом не рассказывает.','Hid from the draft with lumberjacks. Does not talk about it.');ag.gainCraft(e,4,14)end
elseif not bb and aE>17 then M(r.y,'Война. Дежурства на крышах, письма и очереди.','War. Night watches on the roofs, letters and queues.')elseif not bb and bN then M(x(r.y,N+14),'Война. Уроки перенесли в подвал, диктанты писали под сирену.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not bb then M(x(r.y,N+14),'Военный завод, норма взрослого и паёк подростка.','A war plant: an adult quota and a teenager\'s ration.');ag.gainCraft(e,3,8)end
elseif r.k=='flu'then
local k=q(100)if aE<=15 and aS and k<=26 and not bc then bc=true;M(x(N+1,r.y),P(aC[r.nm])..' унесла родителей. Детский дом, койка у окна.',P(aC[r.nm])..' took both parents. An orphanage, a bed by the window.')
elseif k<=50 and aS and k>42 then M(x(N+1,r.y),P(aC[r.nm])..': болел'..f..' тяжело, лёгкие остались слабыми.',P(aC[r.nm])..': a hard illness that left weak lungs.');e.traits.lungs=true
elseif k<=75 and aE>17 then M(x(N+1,r.y),P(aC[r.nm])..'. Повязки, пустые улицы, работа через день.',P(aC[r.nm])..'. Masks, empty streets, work every other day.')
elseif k<=75 then M(x(N+1,r.y),P(aC[r.nm])..'. Полгода без школы и гостей.',P(aC[r.nm])..'. Half a year without school or visitors.')elseif aE>=16 then M(r.y,P(aC[r.nm])..': помогал'..f..' в больнице, носил'..f..' вёдра и письма.',P(aC[r.nm])..': helped in the hospital, carrying buckets and letters.');ag.gainCraft(e,12,10)end
elseif r.k=='slump'then
if aE<=16 and aS and q(100)<=55 then M(x(N+1,r.y),'Кризис: отец потерял место, мебель продали.','The crisis: father lost his job and the furniture was sold.');e.familyTier=x(1,e.familyTier-1)elseif aE>16 and br>=1 then br=br+1;if br==2 then M(r.y,'Опять кризис. Сбережения сгорели за месяц, руки остались.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif aE>16 and e.familyTier==3 then br=1;M(r.y,'Кризис. Отец продал '..(r.y<1920 and'второй экипаж'or'вторую машину')..' и неделю ни с кем не разговаривал.','The crisis. Father sold the second '..(r.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif aE>16 then br=1;M(r.y,'Кризис. Брал'..b('ся','ась')..' за любую работу: разгрузка, газеты, двор.','The crisis. Took any work: unloading, newspapers, yards.');ag.gainCraft(e,10,8)end
elseif r.k=='hunger'and q(100)<=70 then
if e.familyTier==3 then M(x(N+1,r.y),'Неурожай. К обеду подавали серый хлеб и делали вид, что так модно.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif e.familyTier==2 then M(x(N+1,r.y),'Голодный год. Хлеб резали ниткой, чтобы не было крошек.','A hungry year. Bread was cut with a thread to save the crumbs.')else M(x(N+1,r.y),'Голодный год. Варили лебеду и берегли соль.','A hungry year. Goosefoot soup, and salt was precious.')end
if aE<=14 and e.familyTier<3 then e.stats[1]=x(2,e.stats[1]-1);e.stats[2]=F(10,e.stats[2]+1)end
end
end
if N+16<d.year then cV(N+16)end
if ck and not bb then
aR,bl=d.year-2,d.year-1
M(d.year-2,'Пограничная война. В газетах о ней три строки, вам хватило на всю жизнь.','A border war. Three lines in the papers, enough for a lifetime.');ag.gainCraft(e,24,24)
elseif e.age>=20 and not bb and not S.unfit and not bc and e.sex~=2 and q(100)<=45 then M(N+19,'Отслужил срочную: караулы, картошка, стрельбы.','Served his term: guard duty, potatoes, target practice.');ag.gainCraft(e,24,10)end
local bn=N+((e.edu or 1)>=4 and 22 or 19)
if aR and aR<=bn and bl>=N+17 then bn=F(d.year-1,x(bn,bl+2))end
if(e.edu or 1)>=4 then M(bn,'Диплом университета.','A university degree.')elseif e.edu==3 then M(bn,'Окончил'..f..' колледж.','Finished college.')end
if bc then
e.noKin,e.familyTier=true,1
e.edu=F(e.edu or 1,2)e.stats[2]=F(10,e.stats[2]+1)if q(100)<=45 then M(N+15,'Уличная компания: научили открывать чужие замки и держать язык за зубами.','A street gang taught how to open locks and keep quiet.');ag.gainCraft(e,24,6);ag.gainCraft(e,3,6)end
e.cash=12+q(14)if e.housing=='relatives'then e.housing,e.homeCid='none',0 end
elseif aS and e.familyTier==1 and e.cash>24 then e.cash=14+q(10)end
local c=e.edu>=3 and bn+1 or N+16
local aw,bK={},d.year-(S.stop or 0)for H,k in ipairs(S.jobs or{})do aw[#aw+1]=k end
if not S.jobs then for H,k in ipairs(dc)do if not(e.familyTier==3 and cw[k[1]])and(e.edu or 1)>=k[3]and(k[4]or 0)<=d.year-4 and not(k[5]==1 and e.sex==2 and N<1935)then aw[#aw+1]=k end end end
if e.edu>=3 and not S.jobs then for cN=#aw,1,-1 do if aw[cN][3]<2 and q(3)~=1 then table.remove(aw,cN)end end end
local aA=c
while c<bK-1 and#aw>0 and#L<15 do
if aR and c>=aR and c<=bl then c=bl+1;if c>=bK-1 then break end end
local bp=S.jobs and 1 or q(#aw);for H=1,6 do if not S.jobs and(aw[bp][4]or 0)>c then bp=bp%#aw+1 end end
local k=table.remove(aw,bp);if not S.jobs and(k[4]or 0)>c then break end
local t=F(bK-c,(c==aA and 1 or 2)+q(e.edu>=3 and 11 or 8))if S.jobs and#aw==0 then t=bK-c end
local cD=aR and c<aR and c+t>aR
if cD then t=aR-c;if S.jobs and#aw==0 then aw[1]=k end end
local aG=ay(ah(t*4+q(7)-x(0,d.year-c-t)*0.5),4,62)ag.gainCraft(e,k[1],aG)
local bA=not S.jobs and not cD and c+t<d.year-1
local bR=bA and({{false,'The place was closed.'},{false,'The owner went bankrupt.'},{'Надоело, уш'..b('ёл','ла')..'.','Grew tired of it and left.'},{false,'Was laid off.'},cw[k[1]]and{false,'The tools are still kept at home.'}or{false,'Remembers it seldom and without a grudge.'}})[q(5)]or nil
local bD=t==1 and j(false,'a year')or d.years(t)if S.jobs and k[4]then L[#L+1]={c,bL(k[2])..', '..bD..'.'}else M(c,'Работал'..f..' '..bL(k[2])..', '..bD..'.'..(bR and' '..P(bR)or''),'Worked '..tostring(k[2][2])..', '..bD..'.'..(bR and' '..tostring(bR[2])or''))end
e.lastCraft=not bA and k[1]or e.lastCraft
c=c+t+(q(3)==1 and 1 or 0)end
e.weeksExp=x(e.weeksExp or 0,F(10,x(0,e.age-18)))if S.last then L[#L+1]={x(N+17,d.year-S.last[1]),bL(S.last[2])}end
if e.startCid~=e.home and a3~='refugee'and a3~='exile'then M(d.year,'Переезд в г. '..B.title(B.Cities()[I])..'.','Moved to '..B.title(B.Cities()[I])..'.')end
local b0={};for ao,r in ipairs(L)do b0[r]=ao end
table.sort(L,function(i,l)if i[1]==l[1]then return b0[i]<b0[l]end;return i[1]<l[1]end)for ao=2,#L do if L[ao][1]==N and L[ao][2]:find(j(false,'Born'),1,true)then table.insert(L,1,table.remove(L,ao))end end
u.add(j(false,'Independent life begins: ')..B.title(B.Cities()[I])..'.',true)end
function u.hero(e)local O=e and e.vet;return O and O.w==1 and(O.m==1 and 14 or 8)or 0 end
function u.vetText(e)local O=e and e.vet
if not O then return nil end
return O.w==1 and(O.m==1 and j(false,'War hero, a medal')or j(false,'Veteran of the winning side'))or j(false,'Veteran of a lost war')end
function u.add(cl,aL)u.life[#u.life+1]={X(),d.year,cl,aL and 1 or nil}
if#u.life>60 then for ao=2,#u.life do if not u.life[ao][4]then table.remove(u.life,ao);return end end;table.remove(u.life,2)end
d.dirty=true
end
function u.standing(dN)local e=d.person
local cs,s,S,bW=d.EduLaw,d.Politics,d.Biz,d.Jobs
if cs and(cs.prisonDays or 0)>0 then return j(false,'Prisoner')end
if s and s.mayorCid>0 then return j(false,'Mayor of ')..B.title(B.Cities()[s.mayorCid])end
local aL,t,cG
for H,g in ipairs(S and S.firms or{})do if g.illegal then cG=true else t=(t or 0)+1;if not aL or g.fmt*10+(g.level or 1)>aL.fmt*10+(aL.level or 1)then aL=g end end end
if aL then
local cq=aL.fmt==9 and j(false,'Department store owner')or aL.fmt>=5 and((aL.level or 1)>=3 and j(false,'Plant owner')or j(false,'Factory owner'))or aL.fmt>=3 and j(false,'Workshop owner')or j(false,'Business owner')
return cq..(t>1 and j(false,', firms: ')..t or'')end
if cG then return j(false,'Shadow dealer')end
if bW and bW.current then return bW.current.posTitle or e.jobTitle or''end
if e.traits and e.traits.record and u.freed then return j(false,'Former prisoner')end
return u.vetText(e)or bY.originTitle()end
local function dD()local e=d.person
local b8,aG=0,0
for H,g in ipairs(d.Biz and d.Biz.firms or{})do if not g.illegal then b8=b8+1;aG=x(aG,not d.Biz.retail(g)and(g.level or 1)or 0)end end
local a6=d.Family
local cO=0
for n,O in pairs(e.crafts or{})do if O>=75 then cO=n end end
return{m=d.Politics and d.Politics.mayorCid or 0,f=b8,l=aG,h=#bV.allProps(),e=e.edu or 1,j=(d.EduLaw and(d.EduLaw.prisonDays or 0)>0)and 1 or 0,s=a6 and a6.p and a6.p.st or 0,k=a6 and#a6.kids or 0,n=a6 and#a6.kin or 0,r=e.cash>=2000 and 1 or 0,w=cO,v=d.Jobs and d.Jobs.current and d.Jobs.current.tier>=3 and 1 or 0,u=d.Under and d.Under.rank or 0}
end
local function dH(e)local p,U=dD(),u.seen
local bu=d.Family
if U.m then
if p.m~=U.m then
if p.m>0 then u.add(j(false,'Elected mayor of ')..B.title(B.Cities()[p.m])..'.',true);ad.push('fate_mayor',{c=p.m})else u.add(j(false,'No longer mayor of ')..B.title(B.Cities()[U.m])..'.',true)end
end
if p.f>U.f and not U.f1 then p.f1=1;u.add(j(false,'A business of my own: became')..(d.ru and ca(e,'','а')or'')..j(false,' an entrepreneur.'),true);ad.push('fate_firm',{c=B.S(d.hero)})elseif p.f>U.f then u.add(j(false,'One more business, total: ')..p.f..'.')end
if p.f==0 and U.f>0 then u.add(j(false,'The last business is closed.'),true)end
if p.l>=3 and(U.l or 0)<3 and not U.l3 then p.l3=1;u.add(j(false,'The plant grew to three workshops.'),true);ad.push('fate_plant',{c=B.S(d.hero)})end
if p.h>U.h then u.add(p.h==1 and j(false,'Bought a home.')or j(false,'More property: ')..p.h..'.',p.h==1)end
if p.e>U.e then u.add(p.e==4 and j(false,'A university degree.')or p.e==3 and j(false,'Finished college.')or j(false,'A school certificate.'),true)end
if p.j>U.j then u.add(j(false,'Sentenced to prison: ')..d.EduLaw.prisonDays..j(false,' days.'),true)elseif p.j<U.j then u.freed=X();u.add(j(false,'Free again.'),true);if not d.Prison or d.Prison.terms<=1 or d.Prison.terms%4==0 then ad.push('fate_free',{c=B.S(d.hero)})end end
if p.s>U.s and bu.p then u.add(p.s==3 and j(false,'Wedding: ')..bu.p.n..'.'or p.s==2 and j(false,'Living together: ')..bu.p.n..'.'or j(false,'In love: ')..bu.p.n..'.',p.s==3)elseif p.s<U.s then u.add(j(false,'On your own again.'),true)end
if p.k>U.k then u.add(j(false,'A child was born: ')..bu.kids[p.k].n..'.',true)end
if p.n<U.n then u.add(j(false,'Someone close has died.'),true)end
if p.r>U.r and not U.r1 then p.r1=1;u.add(j(false,'The first $2000 in hand.'),true);ad.push('fate_rich',{c=B.S(d.hero)})end
if p.w>0 and U.w==0 then u.add(j(false,'Master of the trade: ')..ag.craftName(p.w)..'.',true)end
if p.v>U.v and not U.v1 then p.v1=1;u.add(j(false,'A senior post: ')..(d.Jobs.current.posTitle or'')..'.',true)end
if p.u>U.u then u.add(j(false,'Promoted in the shadows: ')..d.Under.rankTitle()..'.',true)end
end
for H,h in ipairs({'f1','l3','r1','v1'})do p[h]=p[h]or U[h]end
u.seen=p
end
ad.add({fate_mayor={t={false,'The keys to the town'},x={false,'You were handed a key as long as your forearm. It opens nothing. But there is already a queue at the office and a folder marked "Urgent" lying on another one, also "Urgent". How do you begin?'},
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
o={{{false,'Go to the front (two months)'},function(e)return u.serve(e,60)end},{{false,'Buy your way out · $80'},{cash=-80,stress=8,mood=-8},{false,'The doctor found you had a disease whose name he did not know himself.'}},
{{false,'A war plant instead'},{craft={3,6},energy=-20,stress=10,cash=8},{false,'Twelve hours a day you turn the same part. Better not to think where it flies.'}}}},
})function u.serve(e,bj)if(d.Politics and d.Politics.mayorCid or 0)>0 then d.err=j(false,'A mayor is not called up.');return false end
local aY,bf,cH=d.Jobs and d.Jobs.current,e.cash,e.rentDebt
if aY then d.Jobs.quit();aY.shiftsDone,aY.owed,bf=0,0,e.cash end
local az=d.noEvents;d.noEvents=true
local aN=d.Week.newLedger(e)for H=1,bj do
e.satiety=x(e.satiety,60);e.energy=x(e.energy,60);e.illness=0;e.health=x(e.health,45)aN.stopReason=nil;e.cash,e.rentDebt=x(e.cash,bf),cH
if d.Week.passNight(aN,'dorm')=='dead'then break end
end
d.noEvents=az
if not e.alive then return''end
ag.gainCraft(e,24,18);e.cash=x(e.cash,bf)+45;e.rentDebt=cH
e.stress=ay((e.stress or 0)+28,0,100)local L,k='',W(100)local bo=W(100)<=25+ag.craftLevel(e,24)/4
if k<=5 then e.alive=false;e.health=0;e.deathCause='violence';d.EduLaw.checkDeathBio();return j(false,'You did not come back.')
elseif k<=30 then e.health=x(20,e.health-30);L=j(false,'Wounded: a month in hospital. ')end
if aY and B.S(d.hero)==aY.cid then d.Jobs.current=aY;e.job,e.jobTitle=aY.roleId,aY.posTitle..' · '..(aY.employer or'');L=L..j(false,'Your post was kept for you. ')end
e.vet={y=d.year,w=1,m=bo and 1 or 0,live=1}u.add(j(false,'The front. ')..L,true)return j(false,'Two months of mud, tobacco and a silence that rings in the ears. ')..L..(bo and j(false,'A medal on your chest. ')or'')..j(false,'How the war ends will be decided without you.')
end
function u.warStart(az)local n=az.co
local t=#B.Countries()az.foe=t>1 and(n+W(t-1)-1)%t+1 or nil
az.y0=d.year
end
function u.warEnd(az)local bS=W(100)<=55
local r={k='war',y=az.y0 or d.year,e=d.year,a=az.co,b=az.foe,w=(bS or not az.foe)and az.co or az.foe,why=1+(az.y0 or 0)%#b_}
u.own[#u.own+1]=r
local e=d.person
if e and e.vet and e.vet.live then
e.vet.live=nil;e.vet.w=bS and 1 or 0
u.add(bS and j(false,'The war is won: the town greets you as a hero.')or j(false,'The war is lost. People avoid the subject.'),true)
if bS and B.S(d.hero)then d.Politics.addFame(B.S(d.hero),e.vet.m==1 and 25 or 14)end
end
d.log(j(false,'Peace'),u.eventText(r)..'.')end
local function dl()local e=d.person
d.header(j(false,'Fate'),u.standing())d.tabs({j(false,'My life'),j(false,'Before'),j(false,'The world')})
local ak={}if d.filter==1 then for ao=#u.life,1,-1 do local r=u.life[ao];ak[#ak+1]={r[2],r[3],r[4]}end
elseif d.filter==2 then for H,r in ipairs(u.before)do ak[#ak+1]={r[1],r[2]}end
else
for H,aW in ipairs({u.world(),u.own})do for H,r in ipairs(aW)do ak[#ak+1]={dE(r),u.eventText(r)..'.',aF(r,B.C(d.hero))and r.k~='slump'and r.k~='flu'and 1 or nil}end end
table.sort(ak,function(i,l)return tostring(i[1])>tostring(l[1])end)end
if#ak==0 then d.wrap(d.filter==2 and j(false,'No old papers have survived about this hero.')or j(false,'Empty so far.'),216,444,26)end
local cf=X()==0 and bY.pending
local i,l=d.pager(cf and 640 or 716,#ak,cf and 6 or 7)if cf then d.btn(8,700,464,64,j(false,'Go on: the first day'),d.go('story'))end
for h=i,l do
local c,r=208+(h-i)*71,ak[h]local _=#tostring(r[1])>4
d.bold(16,c+2,tostring(r[1]),_ and 96 or 56,_ and 17 or 20)d.ink(_ and 116 or 78,c+2,r[3]and 6 or 2,60)local a=_ and 130 or 94
d.wrapAt(r[2],a,c,470-a,21,3)end
d.bottom(d.go('hero'))end
local function cS()u.own,u.before,u.life,u.seen,u.ruin,u.freed={},{},{},{},nil,nil end
R.reg('past',{reset=cS,city_mod=dA,day_step=function(e)if e.alive then dH(e)end end,extra=function()return{w=u.own,b=u.before,l=u.life,s=u.seen,r=u.ruin,f=u.freed,v=d.person and d.person.vet}end,setExtra=function(a)cS()
u.own,u.before,u.life,u.seen,u.ruin,u.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if d.person then d.person.vet=a.v end
if u.ruin and#B.Cities()>0 then bE.refresh()end
end,screens={life=dl},})
end
