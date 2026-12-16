local U=L17
do
local d=U.V
local X,aw=d.Iso,d.Home
local C,J,A,as,aM=U.math.fl,U.math.min,U.math.max,U.math.round,U.math.clamp
local k,ay=d.L,d.roll
local F,cq=d.World,d.Items
local function V(Q)return k(Q[1],Q[2])end
local K={f=1,c=1,up=nil,pick=false}
d.House=K
local m,ax,bS=X.path,X.mark,X.tree
local function D(a,c,g,s)m({a,c,a+g,c,a+g,c+s,a,c+s,a,c});ax({a,c,a+g,c,a+g,c+s,a,c+s})end
local function B(a,c,g,s)local e,aq={},false
if g>=s then for h=0,s-1 do local f,j=a,a+g-1;if aq then f,j=j,f end;aq=not aq;e[#e+1]=f;e[#e+1]=c+h;e[#e+1]=j;e[#e+1]=c+h end
else for h=0,g-1 do local f,j=c,c+s-1;if aq then f,j=j,f end;aq=not aq;e[#e+1]=a+h;e[#e+1]=f;e[#e+1]=a+h;e[#e+1]=j end end
m(e);ax({a,c,a+g-1,c,a+g-1,c+s-1,a,c+s-1})end
local function aJ(a,c,g,s,aL)X.hatch(a,c,a+g,c,a+g,c+s,a,c+s,aL or 3)end
local function an(a,c,g,s,aL)X.hatch(a,c,a,c+s,a+g,c+s,a+g,c,aL or 3)end
local function ao(a,c,o)local e,aq={},false
for h=-o,o do local l=C((o*o-h*h)^0.5+0.5);local f,j=a-l,a+l;if aq then f,j=j,f end;aq=not aq;e[#e+1]=f;e[#e+1]=c+h;e[#e+1]=j;e[#e+1]=c+h end
m(e);ax({a-o,c-o,a+o,c-o,a+o,c+o,a-o,c+o})end
local function ai(a,c,o)local e={};for h=0,10 do local f=h*math.pi/5;e[#e+1]=a+o*math.cos(f);e[#e+1]=c+o*math.sin(f)end;m(e)end
local function am(a,b,dE)ao(a,b-(dE and 15 or 20),2)if dE then B(a-2,b-12,5,7);m({a+2,b-6,a+7,b-6,a+7,b,a+8,b,a+8,b-7,a+2,b-7})
else B(a-2,b-17,5,9);m({a-2,b-8,a-2,b,a-1,b,a-1,b-8,a+2,b-8,a+2,b,a+1,b,a+1,b-8})end
end
local function dv(a,c,g,s)m({a+2,c+s-3,a+g*0.4,c+4,a+g*0.6,c+s-5,a+g*0.75,c+5,a+g-2,c+s-3});D(a,c,g,s)end
local function b0(a,c,g,s)m({a+g/2,c,a+g/2,c+s,a+g/2,c+s*0.4,a,c+s*0.4,a+g,c+s*0.4})
m({a+1,c,a+4,c+s*0.5,a+1,c+s,a+2,c,a+1,c+s});m({a+g-1,c,a+g-4,c+s*0.5,a+g-1,c+s,a+g-2,c,a+g-1,c+s})D(a,c,g,s);m({a-2,c+s+1,a+g+2,c+s+1})end
local function d7(a,c,u)m({a,c,a,c+u,a-5,c+u+5,a+5,c+u+5,a,c+u,a-3,c+u+4,a+3,c+u+4})end
local av={}K.DRAW=av
function av.bed(a,g,p,b,q)local j=J(g-4,46)B(a+2,b-20,3,20);D(a+5,b-15,9,5);aJ(a+15,b-14,j-18,8,3);D(a+5,b-14,j-6,9);B(a+j-2,b-12,2,12);m({a+5,b-4,a+j-2,b-4})if g>58 then D(a+g-12,b-11,10,11);m({a+g-7,b-11,a+g-7,b-16,a+g-11,b-16,a+g-9,b-22,a+g-5,b-22,a+g-3,b-16,a+g-7,b-16})end
b0(a+C(g/2)-7,p+6,15,17)end
function av.kitchen(a,g,p,b,q,cL)m({a+9,b-27,a+7,b-31,a+10,b-34,a+8,b-38})B(a+6,b-25,9,4);D(a+2,b-20,17,20);B(a+6,b-12,9,7);m({a+4,b-16,a+17,b-16})if cL and g>50 then D(a+21,b-33,13,33);m({a+21,b-22,a+34,b-22});B(a+23,b-19,2,6);a,g=a+14,g-14 end
local l=a+24
if g>44 then m({l,b,l,b-13,l-2,b-13,a+g-3,b-13,a+g-3,b-14,l-2,b-14,l-2,b-13});m({a+g-6,b-13,a+g-6,b});ai(l+7,b-17,2);D(l+13,b-19,4,5)end
local c=p+15
for h=0,2 do D(a+g-8-h*7,c-6-h%2*2,4,6+h%2*2)end
m({a+g-26,c,a+g-2,c,a+g-2,c+1,a+g-26,c+1})
end
function av.living(a,g,p,b,q)if g>60 then
if d.year>=1955 then D(a+g-17,b-20,15,12);D(a+g-15,b-18,9,8);m({a+g-10,b-20,a+g-14,b-28,a+g-10,b-20,a+g-5,b-27})else D(a+g-16,b-20,14,12);an(a+g-14,b-18,10,8,2)end
m({a+g-15,b-8,a+g-15,b,a+g-15,b-8,a+g-4,b-8,a+g-4,b})
end
am(a+16,b-2,true)local j=J(g-8,42)D(a+2,b-14,5,12);D(a+j-2,b-14,5,12);D(a+7,b-9,j-9,6);aJ(a+8,b-19,j-11,9,5);D(a+7,b-20,j-9,12)m({a+4,b-2,a+4,b});m({a+j,b-2,a+j,b})dv(a+C(g/2)-10,p+8,20,13)end
function av.books(a,g,p,b,q)
local j=g>52 and g-22 or g-4
if g>52 then am(a+g-11,b-1,true);D(a+g-17,b-10,12,9);m({a+g-18,b-10,a+g-18,b-22,a+g-15,b-22,a+g-15,b-10})end
local u=A(3,C((b-p-10)/13))for h=0,u-1 do
local c=b-2-h*13
local e,aq,l={},false,a+4
while l<a+j-2 do
local s=7+(l*7+h*5+q)%4
if(l+h)%11~=0 then for G=0,1 do local f,r=c,c-s;if aq then f,r=r,f end;aq=not aq;e[#e+1]=l+G;e[#e+1]=f;e[#e+1]=l+G;e[#e+1]=r end end
l=l+3
end
m(e);m({a+2,c+1,a+j,c+1})end
m({a+2,b,a+2,b-u*13,a+j,b-u*13,a+j,b,a+j-1,b,a+j-1,b-u*13})end
function av.work(a,g,p,b,q)
local j=J(g-4,48)B(a+8,b-22,10,5);m({a+13,b-22,a+13,b-27,a+9,b-27,a+17,b-27});D(a+j-16,b-23,11,6)B(a+2,b-17,j,3);B(a+5,b-14,3,14);B(a+j-4,b-14,3,14);m({a+8,b-5,a+j-4,b-5})local c=p+10
m({a+6,c,a+20,c+4,a+20,c+9,a+18,c+7,a+16,c+8,a+14,c+6,a+12,c+7,a+10,c+5,a+8,c+5,a+6,c})
B(a+25,c,8,4);m({a+28,c+4,a+28,c+14,a+29,c+14,a+29,c+4});m({a+38,c,a+38,c+8,a+36,c+13,a+40,c+13,a+39,c+8,a+39,c})end
function av.nursery(a,g,p,b,q)local j=J(g-16,36)for h=0,5 do local l=a+3+h*j/5;m({l,b-4,l,b-20})end
m({a+2,b-20,a+3+j,b-20,a+3+j,b,a+3+j,b-4,a+2,b-4,a+2,b,a+2,b-20});B(a+5,b-9,j-4,4)
D(a+g-9,b-7,7,7);D(a+g-8,b-14,6,6);ao(a+g-14,b-3,3)local n=a+C(j/2)m({n,p,n,p+8,n-12,p+10,n-12,p+15,n-14,p+18,n-10,p+18,n-12,p+15,n-12,p+10,n,p+8,n,p+17,n-2,p+20,n+2,p+20,n,p+17,n,p+8,n+12,p+10,n+12,p+15,n+10,p+18,n+14,p+18,n+12,p+15})
end
function av.gym(a,g,p,b,q)local n=a+13
m({n,p,n,p+12});D(n-6,p+12,12,26);aJ(n,p+13,6,24,2);am(a+29,b)if g>46 then local l=a+g-13;B(l-2,b-6,3,6);B(l+8,b-6,3,6);m({l,b-3,l+9,b-3})end
m({a+g-12,p+8,a+g-12,b-12,a+g-4,b-12,a+g-4,p+8,a+g-4,p+14,a+g-12,p+14,a+g-12,p+20,a+g-4,p+20,a+g-4,p+26,a+g-12,p+26})
end
function av.office(a,g,p,b,q)local j=J(g-6,44)am(a+12,b-1,true);D(a+23,b-22,12,6);m({a+25,b-22,a+25,b-28,a+33,b-28,a+33,b-22})B(a+16,b-16,j-14,3);D(a+j-10,b-13,11,12);m({a+j-10,b-7,a+j+1,b-7});m({a+18,b-13,a+18,b})
dv(a+C(g/2)-13,p+7,26,15)end
function av.rent(a,g,p,b,q)local j=J(g-14,36)B(a+2,b-16,2,16);D(a+4,b-13,7,4);D(a+4,b-11,j-4,6);aJ(a+12,b-11,j-13,5,4);m({a+j,b-5,a+j,b})D(a+g-11,b-9,10,9);m({a+g-8,b-9,a+g-8,b-12,a+g-4,b-12,a+g-4,b-9})
if q%2==0 then am(a+g-6,b-10)end
b0(a+C(g/2)-8,p+6,15,16)end
function av.dorm(a,g,p,b,q)local u=g>62 and 2 or 1
local j=u==2 and C((g-8)/2)or J(g-4,46)for h=0,u-1 do
local l=a+2+h*(j+4)for G=0,1 do
local c=b-6-G*20
D(l+3,c-7,7,4);D(l+2,c-4,j-4,5)
if(q+h+G)%3~=0 then ao(l+8,c-8,2);aJ(l+12,c-9,j-17,6,2);m({l+11,c-4,l+12,c-9,l+j-5,c-8,l+j-3,c-4})end
end
B(l,b-36,2,36);B(l+j-2,b-36,2,36)end
end
function av.shop(a,g,p,b,q)local j=J(g-6,40)am(a+j-8,b-10);D(a+8,b-24,10,3);m({a+13,b-21,a+13,b-17})
B(a+3,b-17,j,2);an(a+4,b-14,j-2,14,5);D(a+4,b-15,j-2,15)for h=0,1 do
local c=p+13+h*12
for l=0,C((g-8)/8)-1 do local s=4+(l*3+h+q)%4;if(l+h)%3==0 then B(a+4+l*8,c-s,5,s)else D(a+4+l*8,c-s,5,s)end end
m({a+2,c,a+g-3,c,a+g-3,c+1,a+2,c+1})
end
end
function av.plant(a,g,p,b,q)local n=a+16
ai(n,b-22,10);ai(n,b-22,4);for h=0,3 do local f=h*math.pi/4;m({n-10*math.cos(f),b-22-10*math.sin(f),n+10*math.cos(f),b-22+10*math.sin(f)})end
m({n-4,b-32,a+g-14,p+9,a+g-12,p+13,n+8,b-14});ai(a+g-12,p+10,4)
D(a+4,b-12,24,12);aJ(a+5,b-11,22,10,3)if g>42 then am(a+g-12,b)end
if g>60 then D(a+g-32,b-8,9,8);D(a+g-30,b-15,8,7)end
end
function av.bath(a,g,p,b,q)m({a+9,b-25,a+9,p});m({a+11,b-25,a+11,p})for h=0,2 do ao(a+6+h*4,b-24-h%2*2,2)end
B(a+5,b-11,9,6);D(a+2,b-21,16,21)for h=0,2 do local l=a+22+h*7;m({l,b-32,l+3,b-36,l,b-40,l+3,b-44,l,b-48})end
local j=J(g-24,44)local l=a+g-j
am(l+j-12,b-23,true)B(l+C(j/2),b-23,j-C(j/2),3);B(l,b-11,j,3)m({l+j-2,b-20,l+j-2,b});m({l+C(j/2)+1,b-20,l+C(j/2)+1,b-11});m({l+2,b-8,l+2,b})
if g>52 then D(l+5,b-18,9,7);m({l+5,b-15,l+14,b-15});m({l+9,b-18,l+6,b-25,l+9,b-18,l+9,b-27,l+9,b-18,l+13,b-25})end
end
function av.garage(a,g,p,b,q)local j=J(g-4,66)local f=a+2
ao(f+C(j*0.22),b-5,5);ao(f+C(j*0.78),b-5,5)m({f+j*0.34,b-17,f+j*0.4,b-25,f+j*0.68,b-25,f+j*0.76,b-17});m({f+j*0.54,b-25,f+j*0.54,b-8})
B(f+j-3,b-14,3,3);m({f+j*0.46,b-13,f+j*0.5,b-13})m({f,b-7,f,b-15,f+4,b-17,f+j*0.3,b-18,f+j*0.38,b-27,f+j*0.7,b-27,f+j*0.8,b-18,f+j,b-16,f+j,b-7,f,b-7})ax({f,b-7,f,b-16,f+j*0.3,b-18,f+j*0.38,b-27,f+j*0.7,b-27,f+j*0.8,b-18,f+j,b-16,f+j,b-7})
ai(a+8,p+11,6);ai(a+8,p+11,3)local c=p+16
for h=0,2 do D(a+g-9-h*8,c-8,6,8)end
m({a+g-28,c,a+g-2,c,a+g-2,c+1,a+g-28,c+1})end
function av.hall(a,g,p,b,q)D(a+2,b-46,20,46);D(a+6,b-40,12,14);D(a+6,b-20,12,14);ao(a+19,b-22,1)if g>44 then
m({a+g-12,b,a+g-12,b-44,a+g-18,b-48,a+g-12,b-40,a+g-6,b-48});m({a+g-17,b,a+g-7,b})aJ(a+g-22,b-40,8,22,2);m({a+g-22,b-40,a+g-18,b-46,a+g-14,b-40,a+g-14,b-18,a+g-22,b-18,a+g-22,b-40})end
if g>62 then D(a+28,b-44,11,22);m({a+30,b-30,a+37,b-40})end
end
function av.empty(a,g,p,b,q)m({a+g-14,b,a+g-9,b-34,a+g-8,b-34,a+g-3,b,a+g-8,b-34,a+g-6,b-14,a+g-12,b-14,a+g-10,b-24,a+g-7,b-24,a+g-5,b-6,a+g-13,b-6})D(a+8,b-8,9,8);m({a+8,b-8,a+12,b-14,a+17,b-8})m({a,p+8,a+8,p,a,p+4,a+4,p,a,p+12,a+12,p})
end
local I,cu=404,88
local aF
local function bK(s)local o=aw.rooms(s)local ae=0
for L,i in ipairs(o)do ae=A(ae,#i)end
local aW=d.Market.hasYard(s)local H=J(90,C(330/ae))local P=J(76,C((I-cu-(aW and 62 or 52))/#o))local Z=240-C(ae*H/2)
return o,ae,H,P,Z,aW
end
local function eg(a,g,c,s,bP,dX)local aV=34
local f,j=a-9,a+g+9
local bl=J(C(g/2)-4,34)if dX>=3 and d.Home.lit then local e={};for l=0,3 do local a3,a4,o=a+g-18+l*8,c-aV-14-l*5,2+l;for h=0,5 do e[#e+1]=a3-o*math.cos(h*1.05);e[#e+1]=a4-o*math.sin(h*1.05)end end;m(e)end
D(a+g-27,c-aV-10,12,4);aJ(a+g-21,c-aV-6,5,22,2);D(a+g-25,c-aV-6,8,24)ai(a+C(g/2),c-15,6);m({a+C(g/2)-6,c-15,a+C(g/2)+6,c-15,a+C(g/2),c-15,a+C(g/2),c-21,a+C(g/2),c-9});ax({a+C(g/2)-7,c-22,a+C(g/2)+7,c-22,a+C(g/2)+7,c-8,a+C(g/2)-7,c-8})
for h=0,4 do
local a9=c-3-h*7
local bc,dA=f+bl*(c-a9)/aV,j-bl*(c-a9)/aV
local e,l={bc,a9},bc+(h%2)*5
while l<dA-4 do e[#e+1]=l;e[#e+1]=a9;e[#e+1]=l;e[#e+1]=a9-4;e[#e+1]=l;e[#e+1]=a9;l=l+9 end
e[#e+1]=dA;e[#e+1]=a9
m(e)end
B(f-2,c-2,j-f+5,3)m({f,c,f+bl,c-aV,j-bl,c-aV,j,c});m({f+bl,c-aV-1,j-bl,c-aV-1})
ax({f,c,f+bl,c-aV,j-bl,c-aV,j,c})end
local function ca(s,O,a6,bV)local o,ae,H,P,Z,aW=bK(s)local bf=s.up or{}local cL=d.modernTown(O)and d.year>=1950
X.begin(0,84,479,424,1,0,0,I)X.at(0,0)local bP=C((s.rentRate or 7)*13+(s.tp or 0)*7)
if a6 then a6(o,H,P,Z)end
for i=#o,1,-1 do
local Y=I-(i-1)*P
local T=Y-P
for n,h in ipairs(o[i])do
local a=Z+(n-1)*H
local q=bP+i*5+n*3
if bf.power then if h~='nursery'and h~='shop'and h~='books'then d7(a+C(H/2)+(h=='living'and 24 or h=='office'and 22 or 0),T+4,3)end end
if s.cond<5 then local l=a+8+q*7%(H-24);m({l,T+4,l+5,T+12,l+1,T+18,l+7,T+27,l+4,T+34});m({l+5,T+12,l+11,T+15})end
av[h](a+5,H-9,T+4,Y-5,q,cL)if bf.stove and h~='kitchen'and h~='plant'and d.modernTown(O)and H>70 then aJ(a+H-17,Y-14,11,8,2);m({a+H-17,Y-14,a+H-6,Y-14,a+H-6,Y-6,a+H-17,Y-6,a+H-17,Y-14})end
local e={}for l=0,C((H-8)/7)do local f=a+4+l*7;for L,Q in ipairs({f,Y-4,f+3,Y-1,f+3,Y-4})do e[#e+1]=Q end end
m(e)if bV then bV(a,T,H,P,i,n)end
B(a-(n==1 and 2 or 1),T,n==1 and 5 or 3,P)if n==#o[i]then B(a+H-2,T,5,P)end
B(a-2,Y-1,H+5,3)
if i==#o or n>#o[i+1]then B(a-2,T-1,H+5,4)end
ax({a,T,a+H,T,a+H,Y,a,Y})end
local aT=o[i+1]and#o[i+1]or 0
if i<#o and#o[i]>aT then
local f,j=Z+aT*H+4,Z+#o[i]*H
local e={}for l=0,C((j-f)/8)do local Q=f+l*8;for L,g in ipairs({Q,T-2,Q,T-13,J(j,Q+8),T-13,Q,T-13,Q,T-11,J(j,Q+8),T-11,Q,T-11,Q,T-2})do e[#e+1]=g end end
m(e)end
end
local er=I-#o*P
if aW then
aw.lit=true
eg(Z,#o[#o]*H,er,0,bP,s.cond)if bf.garden then for h=0,11 do local a=70+h*31;m({a,I+14,a,I+9,a-4,I+6,a,I+9,a+4,I+6,a,I+9,a,I+5})end;m({60,I+15,420,I+15})end
if bf.garden then bS(60,0,46);bS(24,0,58)else bS(30,0,60);bS(54,0,40,true)end
bS(452,0,64,true);bS(430,0,44,true)if bf.power then m({400,I,400,I-150,402,I-150,402,I,402,I-142,390,I-142,413,I-142});m({413,I-142,440,I-132,479,I-136})end
m({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});m({396,108,401,104,406,108,411,104,416,108});m({424,118,428,115,432,118,436,115,440,118})else
local c=I-P
for dl=0,4 do
local b=I-dl*P
for h=0,9 do
local a=8+h*47
if b-P>60 then
if(h*3+dl+bP)%4==0 then aJ(a+12,b-P+14,24,P-34,3)end
m({a+24,b-20,a+24,b-P+14,a+24,b-P+26,a+12,b-P+26,a+36,b-P+26});m({a+12,b-P+14,a+36,b-P+14,a+36,b-20,a+12,b-20,a+12,b-P+14});m({a+9,b-19,a+39,b-19})end
end
m({2,b,477,b});m({2,b-3,477,b-3})
end
m({2,I,2,84});m({477,I,477,84})end
m({0,I+1,479,I+1});m({0,I+2,479,I+2})X.hatch(0,I+4,479,I+4,470,I+18,-9,I+18,9)return X.tidy(16)end
local function ar(s,O)local p={O,s.cond,d.year,s.tp or 0,s.tenant and 1 or 0}
for L,i in ipairs(aw.rooms(s))do p[#p+1]=table.concat(i,',')end
for L,au in ipairs(aw.UP)do p[#p+1]=s.up and s.up[au[1]]and'1'or'0'end
return table.concat(p,';')end
function K.facade(a,c,aa,aW)local bz=d.oy
c=c+bz;d.oy=0
local ae=0
for L,u in ipairs(aa)do ae=A(ae,u)end
local H,bu=J(20,C(80/ae)),J(18,C(46/#aa))if not aW then
d.box(a+8,c-62,68,62);for o=0,3 do for n=0,3 do if not(o==1 and n<#aa+ae-1)then d.box(a+15+n*15,c-56+o*15,8,9)else d.ink(a+15+n*15,c-56+o*15,8,9)end end end
d.oy=bz;return
end
local Z=a+42-C(ae*H/2)
for i,u in ipairs(aa)do
d.box(Z,c-i*bu,u*H,bu+1)for n=1,u do if i==1 and n==1 then d.ink(Z+C(H/2)-3,c-bu+5,6,bu-5)else d.ink(Z+(n-1)*H+C(H/2)-3,c-i*bu+5,6,A(4,bu-10))end end
local aT=aa[i+1]or 0
if u>aT then
local f,j,a9=Z+aT*H-3,Z+u*H+3,c-i*bu
local e,aq={},false
for h=0,aT==0 and 12 or 2 do local bc,o=f+h,j-h;if bc>o then break end;if aq then bc,o=o,bc end;aq=not aq;e[#e+1]=bc;e[#e+1]=a9-h;e[#e+1]=o;e[#e+1]=a9-h end
if d.g.polyline then d.g:polyline(e)end
end
end
d.line(a,c,a+84,c)d.oy=bz
end
local function ch(a,c,bw)
d.cut(a,c,36,36);d.box(a,c,36,36);d.box(a+1,c+1,34,34);d.ink(a+9,c+16,18,4);d.ink(a+16,c+9,4,18)d.hit(a,c,36,36,bw,'+')end
function K.screen(s,O)local o,ae,H,P,Z,aW=bK(s)local e,p=d.person,F.Cities()[O]if K.h~=s then K.h,K.f,K.c,K.up,K.pick,K.add=s,1,1,nil,false,nil end
K.f=aM(K.f,1,#o);K.c=aM(K.c,1,#o[K.f])d.header(d.Market.homeName(s),F.title(p)..k(false,' · condition ')..s.cond..k(false,'/10 · rooms ')..aw.total(s)..(aW and k(false,' of 12')or''))local h=ar(s,O)
if not aF or aF.k~=h then aF={k=h,out=ca(s,O)}end
local bz=d.oy
d.oy=0
X.show(aF.out)for i,aj in ipairs(o)do for n in ipairs(aj)do
local a,c=Z+(n-1)*H,I-i*P
if not K.up and not K.add and i==K.f and n==K.c then for l=3,5 do d.box(a+l,c+l,H-2*l,P-2*l)end end
d.hit(a,c,H,P,function()K.f,K.c,K.up,K.add,K.pick=i,n,nil,nil,false end,'room '..i..':'..n)end end
if aW then for i=1,#o+1 do if aw.canAdd(s,i)then
local u=o[i]and#o[i]or 0
local a,c=Z+u*H+(i==1 and 8 or C(H/2)-18),I-i*P+C(P/2)-18
if i==#o+1 then a,c=Z-46>4 and Z-46 or 6,A(88,I-#o*P-38)elseif i==1 then a=J(438,a)end
ch(a,c,function()K.add,K.up,K.pick=i,nil,false end)end end end
d.oy=bz
if K.pick then
local G=0
for L,z in ipairs(aw.ROOMS)do if aW or not z[7]then
G=G+1
local a,c=8+(G-1)%2*234,412+C((G-1)/2)*39
d.btn(a,c,230,37,V(z[2])..' · $'..z[3],function()if aw.setRoom(s,K.f,K.c,z[1])then K.pick=false end end)end end
d.bottom(d.go('estate'));return
end
local u=0
for L,au in ipairs(aw.UP)do
if aW or au[1]~='garden'then
local a,c=8+u%4*117,412+C(u/4)*40
local d4=s.up and s.up[au[1]]local cf=({stove=k(false,'Heat'),garden=k(false,'Garden'),furn=k(false,'Furniture'),power=k(false,'Light'),pipes=k(false,'Water')})[au[1]]d.box(a,c,113,37);if K.up==au[1]then d.box(a+1,c+1,111,35);d.box(a+2,c+2,109,33)end
d.text(a+4,c+8,cf..(d4 and' ●'or' $'..au[3]),105,17,true)d.hit(a,c,113,37,function()K.up,K.add=au[1],nil end,cf)u=u+1
end
end
local c=u>4 and 498 or 460
if K.add and aw.canAdd(s,K.add)then
local n=aw.addCost(O,K.add)d.bold(16,c,K.add==#o+1 and k(false,'A new floor')or K.add==1 and k(false,'An extension at the side')or k(false,'A room on floor ')..K.add,448,21)
d.wrap(k(false,'The house grows by a room, up to 12. You decide later what it will be.'),c+27,444,21,2)d.btn(8,c+76,464,56,k(false,'Build the room · ')..d.dollars(n),function()
local i=K.add
if aw.addRoom(s,O,i)then K.f,K.c,K.add=i,#s.r[i],nil end
end)elseif K.up then
local au
for L,r in ipairs(aw.UP)do if r[1]==K.up then au=r end end
d.bold(16,c,aw.upName(au,O),448,21)d.wrap(d.upper(V(au[4]))..(au[5]and d.year<au[5]and k(false,'. Available from ')..au[5]..k(false,'')or'')..'.',c+27,444,21,2)
if s.up and s.up[au[1]]then d.text(16,c+90,k(false,'Already there.'),448,19)else d.btn(8,c+76,464,56,k(false,'Install · $')..au[3],function()aw.buildKey(au[1])end)end
else
local W=o[K.f][K.c]local z
for L,r in ipairs(aw.ROOMS)do if r[1]==W then z=r end end
d.bold(16,c,aw.roomName(W)..(#o>1 and k(false,' · floor ')..K.f or''),448,21)d.wrap(z and d.upper(V(z[4]))..'.'or k(false,'Bare walls and a bucket of paint. Decide what it will be.'),c+27,444,21,2)
local dj=W=='work'and not s.tenant and s==cq.ownedHome[O]d.btn(8,c+76,dj and 228 or 464,56,z and k(false,'Change purpose')or k(false,'What will it be?'),function()K.pick=true end)if dj then d.btn(244,c+76,228,56,k(false,'An evening · 3 h'),aw.evening)end
local dm=aw.roomIncome(s,p)d.text(16,c+142,dm>0 and k(false,'Rooms let bring in $')..dm..k(false,' a week.')or aW and k(false,'The + sign on the picture adds a room.')or k(false,'A flat cannot grow: there are neighbours.'),448,17)
end
d.bottom(d.go('estate'))end
K.pen={frame=D,solid=B,shade=aJ,rows=an,ball=ao,ring=ai,person=am,window=b0,plus=ch,DRAW=av}K.layout,K.build,K.BASE=bK,ca,I
U.reg('house',{reset=function()aF=nil;K.h=nil end})
end
do
local d=U.V
local K,af,ba,X=d.House,d.Biz,d.Works,d.Iso
if not(K and af and ba)then return end
local C,J,A,as,aM=U.math.fl,U.math.min,U.math.max,U.math.round,U.math.clamp
local bW=math.ceil
local k=d.L
local F,dV=d.World,d.Town
local function V(Q)return k(Q[1],Q[2])end
local t={f=1,c=1}d.Plant=t
local aU=K.pen
local D,B,aJ,an,ao,ai,am,b0,ch=aU.frame,aU.solid,aU.shade,aU.rows,aU.ball,aU.ring,aU.person,aU.window,aU.plus
local m,ax=X.path,X.mark
local c8,c1=6,4
local c6={2,12,6,12,12,[9]=12}function t.limit(i)return c6[i.fmt]or 0 end
function t.has(i)return i~=nil and not i.illegal and c6[i.fmt]~=nil end
local dK={{'store',{false,'Storeroom'},{false,'supplies -5%'},{false,'supplies cost 5% less, up to two count'},0.10},
{'office',{false,'Office'},{false,'keeps order'},{false,'two more workshops or six more departments run without losses, up to two count'},0.12},{'canteen',{false,'Canteen'},{false,'work +6%, calm'},{false,'people work 6% better, a third fewer accidents and strikes'},0.10},
{'fix',{false,'Repair shop'},{false,'half the wear'},{false,'equipment wears out half as fast'},0.12},{'power',{false,'Engine house'},{false,'own power'},{false,'the plant runs on when the town has no power'},0.16},
{'lab',{false,'Drawing office'},{false,'price +$1'},{false,'goods sell for $1 more, up to two count'},0.18},{'dock',{false,'Loading bay'},{false,'delivery -50%'},{false,'delivery at half price, 5% more buyers'},0.12},
{'show',{false,'Show window'},{false,'buyers +8%'},{false,'8% more buyers, up to two count'},0.10},}local dN,dP={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local b3={{'bread',{false,'Bread and grocery'},'loaf',0.10,0,1.15,1},{'meat',{false,'Meat and fish'},'sausage',0.14,1,1.05,1},{'fruit',{false,'Fruit and greens'},'apple',0.08,0,1.05,1},{'wear',{false,'Clothes'},'coat',0.16,2,0.9,1},
{'shoes',{false,'Shoes and bags'},'boot',0.16,2,0.85,1},{'ware',{false,'Household goods'},'pot',0.12,1,0.95,1},{'toys',{false,'Toys and books'},'ball',0.12,1,0.85,2},{'beauty',{false,'Perfume and haberdashery'},'bottle',0.16,3,0.75,2},
{'furn',{false,'Furniture'},'chair',0.22,4,0.65,2},{'tech',{false,'Radio and appliances'},'radio',0.28,5,0.7,2,1925},{'jewel',{false,'Watches and gold'},'watch',0.34,7,0.5,3},{'cafe',{false,'Cafe'},'cup',0.14,1,1,1},
}local dO={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local aD,bp={},{}for L,z in ipairs(b3)do aD[z[1]]=z end
for L,z in ipairs(dK)do bp[z[1]]=z end
local br={a=1,b=2,c=3}
local dM={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local dQ={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local c3={{{false,'Forge and anvil'},{false,'Lathes'},{false,'Precision machines'},{false,'Stamping line'}},
{{false,'Hand looms'},{false,'Power looms'},{false,'Jacquard looms'},{false,'Automatic line'}},{{false,'Benches and saws'},{false,'Frame saw'},{false,'Joinery machines'},{false,'Cutting line'}},
{{false,'Ovens and vats'},{false,'Steam boilers'},{false,'Copper vats'},{false,'Bottling line'}},{{false,'Assembly tables'},{false,'Winding machines'},{false,'Precision benches'},{false,'Assembly line'}},
}local dR={{false,'Counter'},{false,'Glass cases and a till'},{false,'Self-service'}}function t.gears(i)return af.retail(i)and dQ or dM end
function t.gearName(i,u)return V((af.retail(i)and dR or c3[i.prof or 1]or c3[1])[u])end
local function a1(q)local h,b=q:match('^(%a+)(%d*)$');return h,tonumber(b)or 1 end
t.split=a1
function t.works(h)return br[h]~=nil or aD[h]~=nil end
function t.name(i,h)if h=='empty'then return k(false,'Empty space')end
if br[h]then local j=af.branchDef(i.prof or 1);return(d.ru and j[6]or j[7])[br[h]]end
return V((aD[h]or bp[h])[2])end
local dS={'ware','wear','furn','bread','tech'}local function cO(i)return af.FORMATS[i.fmt][4]end
function t.rooms(i)if i.r then return i.r end
local u,o=aM(i.level or 1,1,5),{{}}if i.fmt==9 then o={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif af.retail(i)then
local bX=dS[i.prof or 1]if bX=='tech'and d.year<1925 or i.fmt==1 and bX=='furn'then bX='ware'end
o[1][1]=bX.. 1
for L,z in ipairs(b3)do if#o[1]<u and z[1]~=bX and z[7]==1 then o[1][#o[1]+1]=z[1].. 1 end end
else for h=1,u do o[1][h]=({'a','b','c','a','b'})[h].. 1 end end
i.r=o
if not af.retail(i)then i.ext=i.ext or u-1 end
t.sync(i)return o
end
function t.total(i)local u=0;for L,o in ipairs(t.rooms(i))do u=u+#o end;return u end
function t.sync(i)local u=0
for L,o in ipairs(i.r)do for L,q in ipairs(o)do if t.works(a1(q))then u=u+1 end end end
i.level=A(1,u);i.st=nil
end
function t.stats(i)local o=t.rooms(i)local p=F.Cities()[i.cid]local cz=p and p.class or 1
if i.st and i.st.y==d.year and i.st.cl==cz then return i.st end
local z,c2=af.FORMATS[i.fmt],t.gears(i)local q={y=d.year,cl=cz,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bC,cx={},{}for L,aj in ipairs(o)do for L,r in ipairs(aj)do
local h,b=a1(r)q.total=q.total+1
if t.works(h)then
local l,bI=c2[b]or c2[1],aD[h]q.n=q.n+1
bC[h]=(bC[h]or 0)+1
if bC[h]==1 then q.kinds=q.kinds+1 end
local cy=z[5]*z[6]*l[2]q.slots=q.slots+A(1,bW(z[5]*l[1]))
q.cap=q.cap+cy
local cW=cy*l[4]*A(0.35,1-0.09*(q.n-1))*(bC[h]>1 and(bI and 0.6 or 0.9)or 1)if bI then cW=cW*bI[6]*(cz<bI[7]and 0.5 or 1)end
q.dem=q.dem+cW
q.val=q.val+cy*(l[3]+(bI and bI[5]or 0))q.wear=q.wear+l[5]else cx[h]=(cx[h]or 0)+1 end
end end
local function f(h,ah)return J(cx[h]or 0,ah)end
q.val=as(q.val/A(1,q.cap))+(af.retail(i)and 0 or(q.kinds-1))+f('lab',2)q.dem=q.dem*(1+0.08*f('show',2)+0.05*f('dock',1))q.work=1+0.06*f('canteen',1)q.calm=1-0.33*f('canteen',1)q.wear=q.wear/A(1,q.n)*(f('fix',1)>0 and 0.5 or 1)
q.raw=1-0.05*f('store',2)q.del=f('dock',1)>0 and 0.5 or 1
q.power=f('power',1)>0
q.order=2*f('office',2)q.teams=af.retail(i)and bW(q.n/3)or q.n
q.keep=A(0,q.total-1)*A(1,as(z[11]*0.25))i.st=q
return q
end
function t.line(i)local N,bC={},{}for L,aj in ipairs(t.rooms(i))do for L,r in ipairs(aj)do local h=a1(r);if t.works(h)and not bC[h]then bC[h]=true;N[#N+1]=t.name(i,h)end end end
return table.concat(N,', ')end
local function bB(i)return d.person.cash+A(0,i.cash)end
local function dG(i,u,bw)if bB(i)<u then d.err=k(false,'You need ')..d.dollars(u)..k(false,' in the cash box and wallet together.');return false end
return U.tx(function()af.payFrom(i,u);bw();t.sync(i);return true end)end
local function ej(i,h)if br[h]then return 0.10+0.05*br[h]end
return aD[h]and aD[h][4]or bp[h][5]end
function t.roomCost(i,h)return A(6,as(cO(i)*ej(i,h)))end
function t.gearCost(i,b)return A(5,as(cO(i)*t.gears(i)[b][6]))end
function t.setRoom(i,f,n,h)local aj=t.rooms(i)[f]if not aj or not aj[n]or not(t.works(h)or bp[h])then return false end
local ck=a1(aj[n])if ck==h then return false end
if aD[h]and aD[h][8]and d.year<aD[h][8]then d.err=k(false,'Nobody sells that yet. Wait until ')..aD[h][8]..k(false,'.');return false end
if t.works(ck)and not t.works(h)and t.stats(i).n<=1 then d.err=k(false,'This is the last place where the business earns.');return false end
return dG(i,t.roomCost(i,h),function()aj[n]=t.works(h)and h.. 1 or h end)
end
function t.setGear(i,f,n,b)local aj=t.rooms(i)[f]local h,ck=a1(aj and aj[n]or'empty')local l=t.gears(i)[b]if not t.works(h)or not l or ck==b then return false end
if d.year<l[7]then d.err=k(false,'No such equipment yet. Wait until ')..l[7]..k(false,'.');return false end
return dG(i,t.gearCost(i,b),function()aj[n]=h..b;i.cond=J(10,i.cond+1)d.log(k(false,'Business'),i.name..': '..d.lower(t.gearName(i,b))..', '..d.lower(t.name(i,h))..'.')end)end
function t.canAdd(i,f)local o=t.rooms(i)if t.total(i)>=t.limit(i)or i.b then return false end
if f==#o+1 then return f<=c1 and t.limit(i)>2 end
return o[f]~=nil and#o[f]<(f==1 and c8 or#o[f-1])end
function t.job(i,f)local u=t.total(i)local n=as(cO(i)*0.36*(1+0.12*(u-1))*(f>1 and 1.15 or 1))local j=i.b
if j then return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=j.fl,mw=A(1,bW(j.mw)),mat=0}end
return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=f,mw=A(3,as(n*0.5/ba.wage(i.cid))),mat=as(n*0.3)}end
function t.begin(aG,aC)local i=ba.firm(aG.fid)if not i or not i.b and not t.canAdd(i,aG.fl)then return false end
local bj=aC.crew and aG.mat or aC.first
if bB(i)<bj then return false,k(false,'You need ')..d.dollars(bj)..'.'end
if aC.crew and aC.crew>(i.workers or 0)-ba.away(i)then return false,k(false,'There are no free workers.')end
return U.tx(function()af.payFrom(i,bj)
local M={k='shop',f=i.id,fl=aG.fl,mw=aG.mw}if aC.crew then M.cw={f=i.id,n=aC.crew};M.w=ba.crewWeeks(aG.mw,aC.crew)else local dz=aC.price-aC.first;M.w=aC.weeks;M.ct={n=V(aC.name),p=aC.n,r=dz,q=bW(dz/aC.weeks),d=aC.late,s=aC.scam,e=aC.early,t=aC.weeks}end
i.b=M
d.log(k(false,'Building'),i.name..k(false,': the extension has begun, weeks: ')..M.w..'.')return true
end)end
local function dw(i,f,cZ)local o=t.rooms(i)if f>1 and(not o[f-1]or#(o[f]or{})>=#o[f-1])then f=1 end
o[f]=o[f]or{}
o[f][#o[f]+1]=cZ
t.sync(i)end
function t.grow(i)local o=t.rooms(i)if t.total(i)>=t.limit(i)then return false end
local bY={}for L,aj in ipairs(o)do for L,r in ipairs(aj)do bY[a1(r)]=true end end
local h=not bY.a and'a'or not bY.b and'b'or not bY.c and'c'or'a'
if af.retail(i)then h='bread';for L,z in ipairs(b3)do if not bY[z[1]]and z[7]==1 then h=z[1];break end end end
for f=1,c1 do if f==#o+1 or o[f]and#o[f]<(f==1 and c8 or#o[f-1])then dw(i,f,h.. 1);return true end end
end
function t.shrink(i)local o=t.rooms(i)if t.total(i)<2 then return end
local bR=o[#o]local h=a1(bR[#bR])if t.works(h)and t.stats(i).n<=1 then return end
table.remove(bR);if#bR==0 then o[#o]=nil end
t.sync(i)end
local function cY(L,a0)for L,i in ipairs(af.firms)do
if i.b and i.cond>0 and ba.tick(i.cid,i.b,a0)then
dw(i,i.b.fl,'empty');i.b=nil
i.lastEvent=k(false,'The extension is ready. Decide what it will be.')d.log(k(false,'Building'),i.name..k(false,': the extension is ready.'))if a0 and not a0.stopReason then a0.stopReason=i.name..k(false,': the extension is ready.')end
end
end
end
local ab={}function ab.loaf(a,c)m({a,c,a,c-4,a+2,c-7,a+8,c-7,a+10,c-4,a+10,c,a,c});m({a+3,c-6,a+4,c-3});m({a+6,c-6,a+7,c-3})end
function ab.sausage(a,c)for h=0,1 do B(a+1+h*5,c-9,3,8)end;m({a,c-11,a+10,c-11})end
function ab.apple(a,c)ao(a+4,c-3,3);m({a+4,c-6,a+6,c-9})end
function ab.coat(a,c)m({a+3,c-10,a+7,c-10,a+10,c-6,a+8,c-5,a+8,c,a+2,c,a+2,c-5,a,c-6,a+3,c-10});m({a+5,c-10,a+5,c})end
function ab.boot(a,c)B(a+1,c-9,4,7);B(a+1,c-3,9,3)end
function ab.pot(a,c)B(a+1,c-6,8,6);m({a-1,c-5,a+11,c-5});m({a+1,c-8,a+8,c-8,a+5,c-8,a+5,c-10})end
function ab.ball(a,c)ai(a+5,c-5,4);m({a+1,c-5,a+9,c-5})end
function ab.bottle(a,c)for h=0,1 do D(a+h*6,c-6,4,6);m({a+2+h*6,c-6,a+2+h*6,c-10})end end
function ab.chair(a,c)m({a+1,c,a+1,c-10,a+2,c-10,a+2,c-5,a+8,c-5,a+8,c,a+7,c,a+7,c-4,a+2,c-4,a+2,c})end
function ab.radio(a,c)D(a,c-8,11,8);ai(a+4,c-4,2);m({a+8,c-6,a+8,c-2})end
function ab.watch(a,c)ai(a+5,c-5,5);m({a+5,c-8,a+5,c-5,a+7,c-4})end
function ab.cup(a,c)D(a+1,c-5,6,5);m({a+7,c-4,a+9,c-4,a+9,c-1,a+7,c-1});m({a+3,c-7,a+4,c-10})end
function ab.radiator(a,c)for h=0,3 do m({a+h*3,c,a+h*3,c-9,a+h*3+1,c-9,a+h*3+1,c})end;m({a,c-8,a+10,c-8});m({a,c-2,a+10,c-2})end
function ab.tool(a,c)B(a,c-10,9,4);B(a+3,c-6,2,6)end
function ab.roll(a,c)ai(a+3,c-4,4);m({a+3,c-8,a+10,c-8,a+10,c,a+3,c})end
function ab.crate(a,c)D(a,c-9,10,9);m({a,c-9,a+10,c});m({a,c,a+10,c-9})end
function ab.can(a,c)for h=0,1 do D(a+h*6,c-8,5,8);B(a+h*6,c-6,5,3)end end
function ab.battery(a,c)D(a,c-7,10,7);B(a+1,c-9,3,2);B(a+7,c-9,3,2);m({a,c-4,a+10,c-4})end
function ab.wheel(a,c)ai(a+5,c-5,5);ao(a+5,c-5,1)end
local function cQ(a,g,c,a_,u,ek)local aL=14
u=J(u or 9,C((g-6)/aL))local f=a+g-u*aL
for h=0,u-1 do if(h+(ek or 1))%4~=0 then ab[a_](f+h*aL,c-1)end end
m({f-2,c,a+g-2,c});m({f-2,c+1,a+g-2,c+1})
end
local bs={}bs[1]={function(a,g,p,b)m({a+6,b-28,a+10,p,a+18,p,a+22,b-28,a+6,b-28});D(a+4,b-14,20,14);an(a+5,b-13,18,12,4)m({a+8,b-14,a+11,b-21,a+13,b-16,a+16,b-23,a+20,b-14})local l=a+J(g-18,44);B(l-2,b-14,16,3);B(l+2,b-11,7,5);B(l-1,b-6,13,6);am(l-10,b)
end,function(a,g,p,b)local j=J(g-18,40)D(a+3,b-34,j,34);for h=1,C(j/5)-1 do m({a+3+h*5,b-32,a+3+h*5,b-13})end
B(a+1,b-35,j+4,3);B(a+1,b-14,j+4,4);aJ(a+4,b-24,j-2,10,2);am(a+j+11,b-1,true)end,function(a,g,p,b)local j=J(g-14,44)
B(a+2,b-16,j,3);m({a+5,b-13,a+5,b,a+8,b-13});m({a+j-2,b-13,a+j-2,b,a+j-5,b-13})D(a-1+6,b-21,j-2,4);m({a+22,b-21,a+32,b-33,a+37,b-30,a+28,b-21,a+26,b-23});am(a+j+7,b)end,function(a,g,p,b)m({a+2,b,a+2,b-22,a+6,b-29,a+15,b-32,a+24,b-29,a+28,b-22,a+28,b,a+2,b});m({a+9,b-6,a+9,b-15,a+15,b-19,a+21,b-15,a+21,b-6,a+9,b-6});aJ(a+10,b-14,10,7,2)
m({a+13,b-32,a+13,p});m({a+17,b-32,a+17,p})if g>56 then local l=a+g-20;m({l,b,l-2,b-8,l,b-17,l+14,b-17,l+16,b-8,l+14,b,l,b});m({l-1,b-5,l+15,b-5});m({l-1,b-12,l+15,b-12})end
am(a+35,b)end,function(a,g,p,b)local j=J(g-6,54)B(a+3,b-15,j,3);m({a+6,b-12,a+6,b});m({a+j,b-12,a+j,b})
for h=0,2 do ai(a+22+h*5,b-20,4)end
m({a+j-6,b-15,a+j-6,b-28,a+j-14,b-32,a+j-18,b-26,a+j-11,b-26,a+j-14,b-32});am(a+12,b-1,true)end,}bs[2]=function(a,g,p,b,j)local l=a+J(g-12,46)B(a+2,p+5,g-6,2);ai(a+14,p+6,6);ai(a+14,b-20,6)m({a+8,p+6,a+8,b-20});m({a+20,p+6,a+20,b-20})
B(a+5,b-13,40,4);B(a+7,b-9,5,9);B(a+37,b-9,5,9)D(a+8,b-26,13,13)if j==2 then for h=0,4 do m({a+24+h*4,b-13,a+24+h*4,b-25})end;m({a+22,b-25,a+42,b-25})elseif j==3 then ai(a+32,b-15,8);for h=0,5 do local f=h*1.05;m({a+32+8*math.cos(f),b-15+8*math.sin(f),a+32+10*math.cos(f+0.3),b-15+10*math.sin(f+0.3)})end
elseif j==4 then m({a+24,b-13,a+24,b-25,a+28,b-30,a+38,b-30,a+42,b-25,a+42,b-13});ai(a+33,b-21,3);m({a+33,b-30,a+33,b-36,a+37,b-36})else B(a+21,b-21,12,2);D(a+33,b-24,8,11)end
if g>58 then am(a+g-9,b)end
end
bs[3]=function(a,g,p,b,j)
local n=a+10
B(n-3,b-38,6,34);B(n-7,b-4,26,4);D(n+3,b-37,15,10);B(n+9,b-27,3,7);B(n+2,b-15,18,3);ai(n+22,b-32,4)if j==2 then an(n+4,b-36,13,8,2)elseif j==4 then ai(n+11,b-18,5)else B(n+7,b-19,8,4)end
if g>50 then am(n+32,b-1,true)end
if g>70 then D(a+g-14,b-22,12,22);m({a+g-14,b-15,a+g-2,b-15});m({a+g-14,b-8,a+g-2,b-8})end
end
bs[4]=function(a,g,p,b,j,a_)B(a+2,b-14,g-5,2);B(a+2,b-7,g-5,2)for h=0,C((g-8)/9)-1 do ai(a+7+h*9,b-9,2)end
m({a+6,b-5,a+6,b});m({a+g-8,b-5,a+g-8,b})
for h=0,C((g-26)/17)do ab[a_](a+4+h*17,b-15)end
local l=a+g-12
D(l-4,p+6,12,8);m({l+2,p+14,l+2,p+22,l-5,b-26,l-8,b-22,l-5,b-26,l-1,b-23})end
local b6={}b6[1]=function(a,g,p,b,a_)local j=J(g-6,46)am(a+j-8,b-10);D(a+7,b-23,9,3);m({a+12,b-20,a+12,b-17})
B(a+3,b-17,j,2);an(a+4,b-14,j-2,14,5);D(a+4,b-15,j-2,15)end
b6[2]=function(a,g,p,b,a_)local j=J(g-5,62)am(a+j-5,b-10);D(a+j-22,b-25,10,8);m({a+j-22,b-25,a+j-19,b-29,a+j-12,b-29,a+j-12,b-25})D(a+3,b-17,j,17);m({a+3,b-4,a+3+j,b-4})
for h=0,C((j-6)/15)-1 do ab[a_](a+7+h*15,b-5)end
end
b6[3]=function(a,g,p,b,a_)local j=g-22
for G=0,1 do for h=0,C(j/14)-1 do ab[a_](a+5+h*14,b-4-G*15)end;m({a+3,b-3-G*15,a+3+j,b-3-G*15})end
m({a+2,b,a+2,b-32,a+4+j,b-32,a+4+j,b})am(a+g-7,b);m({a+g-17,b-11,a+g-15,b-4,a+g-11,b-4,a+g-10,b-11,a+g-17,b-11})
end
local a2={}function a2.store(a,g,p,b,q)for G=0,2 do for h=0,C((g-6)/13)-1 do if(h*2+G+q)%5~=0 and not(G==2 and h%2==1)then D(a+3+h*13,b-12-G*13,12,12);m({a+3+h*13,b-7-G*13,a+15+h*13,b-7-G*13})end end end
end
a2.office=aU.DRAW.office
function a2.canteen(a,g,p,b,q)
for h=0,g>60 and 1 or 0 do local l=a+6+h*34;am(l,b-1,true);B(l+9,b-13,14,2);m({l+16,b-11,l+16,b});ab.cup(l+11,b-14)end
m({a+g-12,b-20,a+g-3,b-20});b0(a+C(g/2)-8,p+6,16,14)end
function a2.fix(a,g,p,b,q)aU.DRAW.work(a,g,p,b,q);if g>58 then am(a+g-7,b)end
end
function a2.power(a,g,p,b,q)local n=a+18
ai(n,b-18,15);ai(n,b-18,12);ao(n,b-18,2)for h=0,2 do local f=h*1.05;m({n-12*math.cos(f),b-18-12*math.sin(f),n+12*math.cos(f),b-18+12*math.sin(f)})end
m({n,b-18,a+g-22,b-16});D(a+g-24,b-23,20,14);B(a+g-26,b-9,24,9);m({a+g-8,b-23,a+g-8,p});m({a+g-12,b-23,a+g-12,p})
end
function a2.lab(a,g,p,b,q)for h=0,g>62 and 1 or 0 do local l=a+4+h*36;m({l+12,b,l+17,b-14,l+22,b});m({l+8,b-12,l+24,b-32,l+28,b-28,l+12,b-8,l+8,b-12});m({l+14,b-16,l+22,b-26,l+23,b-21});am(l+3,b)end
end
function a2.dock(a,g,p,b,q)D(a+g-34,b-40,32,40);an(a+g-33,b-39,30,13,4)
ab.crate(a+g-29,b-1);ab.crate(a+g-17,b-1);ab.crate(a+g-23,b-11);am(a+g-44,b)if g>62 then ab.crate(a+4,b-1);ab.crate(a+4,b-11)end
end
function a2.show(a,g,p,b,q)D(a+3,p+8,g-8,b-p-16);m({a+8,p+30,a+22,p+12});m({a+13,p+32,a+27,p+14})
ab.coat(a+14,b-12);ao(a+19,b-25,2);m({a+19,b-12,a+19,b-9});ab.chair(a+g-26,b-9);m({a+3,b-9,a+g-5,b-9})m({a+g-12,p+8,a+g-12,p+14,a+g-16,p+18,a+g-8,p+18,a+g-12,p+14})end
a2.empty=aU.DRAW.empty
local I,cu=404,88
local aF
local function bK(i)
local o=t.rooms(i)local ae=0
for L,aj in ipairs(o)do ae=A(ae,#aj)end
local H=J(90,C(336/ae))local P=J(76,C((I-cu-54)/#o))return o,ae,H,P,240-C(ae*H/2)end
local function bR(i,a,g,c,ef)if ef then
local u=A(1,as(g/45))
local q=g/u
local s=a+g-20
B(s,c-60,11,60);B(s-2,c-62,15,3)if i.cond>0 and not i.conserved then for h=0,2 do ai(s+10+h*9,c-66-h*5,4+h)end end
ax({s-2,c-62,s+13,c-62,s+13,c,s-2,c})for h=0,u-1 do
local f=a+h*q
m({f,c,f,c-22,f+q,c,f,c});for l=1,3 do m({f+3,c-3-l*4,f+q*(1-(3+l*4)/22)-3,c-3-l*4})end
m({f+1,c-22,f+1,c});ax({f,c,f,c-22,f+q,c})end
B(a-4,c-2,g+8,4)else
local j=J(g+6,150)local f=a+C((g-j)/2)D(f,c-30,j,20);D(f+2,c-28,j-4,16);m({f+10,c-10,f+10,c-4});m({f+j-10,c-10,f+j-10,c-4})B(a-5,c-4,g+10,5);m({a-2,c-7,a+g+2,c-7})
end
end
local function ca(i)local o,ae,H,P,Z=bK(i)local bD=af.retail(i)X.begin(0,84,479,424,1,0,0,I)X.at(0,0)for f=#o,1,-1 do
local Y=I-(f-1)*P
local T=Y-P
for n,r in ipairs(o[f])do
local a,h,u=Z+(n-1)*H,a1(r)local q=i.id*3+f*5+n*3
local v,g,p,b=a+5,H-9,T+4,Y-5
if i.cond<5 then local l=a+8+q*7%(H-24);m({l,T+4,l+5,T+12,l+1,T+18,l+7,T+27})end
if br[h]then
local a_=dO[i.prof or 1][br[h]]if u==1 then bs[1][i.prof or 1](v,g,p,b)elseif u==4 then bs[4](v,g,p,b,i.prof,a_)else bs[u](v,g,p,b,i.prof)end
if P>60 then cQ(v+g-(u==4 and 30 or 44),u==4 and 14 or 44,p+18,a_,u==4 and 0 or 3,0)end
elseif aD[h]then
b6[u](v,g,p,b,aD[h][3])if u<3 then if P>58 then cQ(v,g,p+14,aD[h][3],9,q);end;cQ(v,g,p+(P>58 and 29 or 14),aD[h][3],9,q+2)end
else a2[h](v,g,p,b,q)end
if not bD then m({a+4,Y-4,a+H-4,Y-4})else local e={};for l=0,C((H-8)/8)do local Q=a+4+l*8;for L,ev in ipairs({Q,Y-4,Q,Y-1,Q,Y-4})do e[#e+1]=ev end end;m(e)end
B(a-(n==1 and 2 or 1),T,n==1 and 5 or 3,P)if n==#o[f]then B(a+H-2,T,5,P)end
B(a-2,Y-1,H+5,3)if f==#o or n>#o[f+1]then B(a-2,T-1,H+5,4)end
ax({a,T,a+H,T,a+H,Y,a,Y})end
local aT=o[f+1]and#o[f+1]or 0
if f<#o and#o[f]>aT then local e,j=Z+aT*H+4,Z+#o[f]*H;m({e,T-9,j,T-9,j,T-2});m({e,T-5,j,T-5})end
end
bR(i,Z,#o[#o]*H,I-#o*P,not bD)if i.b then
local u=i.b.fl
local a=Z+#(o[u]or{})*H+6
local c=I-(u-1)*P
if a+46<478 then m({a,c,a,c-56});m({a+40,c,a+40,c-56});for h=1,3 do m({a-3,c-h*17,a+43,c-h*17})end;m({a,c,a+40,c-17,a,c-34,a+40,c-51});B(a+8,c-22,16,4)end
end
m({14,I,14,I-62,24,I-66,24,I-62})X.tree(466,0,52)if Z>70 then if bD then X.tree(44,0,46,true)else local b=I;ao(28,b-4,4);ao(58,b-4,4);D(38,b-26,28,18);an(39,b-25,26,16,6);m({20,b-5,20,b-14,25,b-22,37,b-22,37,b-5,20,b-5})end end
m({0,I+1,479,I+1});m({0,I+2,479,I+2})X.hatch(0,I+4,479,I+4,470,I+18,-9,I+18,9)return X.tidy(16)end
local function ar(i)local p={i.id,i.cond<5 and 1 or 0,i.conserved and 1 or 0,d.year,i.b and i.b.fl or 0}for L,aj in ipairs(t.rooms(i))do p[#p+1]=table.concat(aj,',')end
return table.concat(p,';')end
function t.open(i)t.h=nil;for u,r in ipairs(af.firms)do if r==i then af.selIdx=u end end;d.err=nil;d.screen='plant'end
local function dD()local i=af.firms[af.selIdx];return t.has(i)and i or nil end
local function cP()local i=dD()
if not i then d.screen='business';return end
local o,ae,H,P,Z=bK(i)if t.h~=i.id then t.h,t.f,t.c,t.add=i.id,1,1,nil end
t.f=aM(t.f,1,#o);t.c=aM(t.c,1,#o[t.f])local bD=af.retail(i)d.header(i.name,F.title(F.Cities()[i.cid])..k(false,' · rooms ')..t.total(i)..k(false,' of ')..t.limit(i)..k(false,' · equipment ')..i.cond..'/10')
local h=ar(i)if not aF or aF.k~=h then aF={k=h,out=ca(i)}end
local bz=d.oy
d.oy=0
X.show(aF.out)if bD then d.bold(Z+C(#o[#o]*H/2)-73,I-#o*P-29,i.fmt==9 and k(false,'STORE')or k(false,'SHOP'),146,15,true)end
for f,aj in ipairs(o)do for n in ipairs(aj)do
local a,c=Z+(n-1)*H,I-f*P
if not t.add and f==t.f and n==t.c then for l=3,5 do d.box(a+l,c+l,H-2*l,P-2*l)end end
d.hit(a,c,H,P,function()t.f,t.c,t.add=f,n,nil end,'section '..f..':'..n)end end
if i.cond>0 then for f=1,#o+1 do if t.canAdd(i,f)then
local u=o[f]and#o[f]or 0
local a,c=Z+u*H+(f==1 and 8 or C(H/2)-18),I-f*P+C(P/2)-18
if f==#o+1 then a,c=Z-46>4 and Z-46 or 6,A(88,I-#o*P-38)elseif f==1 then a=J(438,a)end
ch(a,c,function()t.add=f end)end end end
d.oy=bz
local c=412
local q=t.stats(i)local W,b=a1(o[t.f][t.c])
if t.add and t.canAdd(i,t.add)then
local aG=t.job(i,t.add)d.bold(16,c,t.add==#o+1 and k(false,'A new floor')or t.add==1 and k(false,'An extension at the side')or k(false,'An extension on floor ')..t.add,448,21)d.wrap(k(false,'Contractors or your own workers build it. You decide what goes in when it is done.'),c+28,444,21,2)
d.btn(8,c+80,464,54,k(false,'Choose builders · about ')..d.dollars(ba.usual(i.cid,aG)),function()ba.tender(aG)end)else
d.bold(16,c,t.name(i,W)..(#o>1 and k(false,' · floor ')..t.f or''),448,21)local cV
if t.works(W)then
local l,z=t.gears(i)[b],af.FORMATS[i.fmt]cV=t.gearName(i,b)..k(false,'. Places: ')..A(1,bW(z[5]*l[1]))..k(false,', output up to ')..as(z[5]*z[6]*l[2])..k(false,' a week.')..(aD[W]and(F.Cities()[i.cid].class or 1)<aD[W][7]and k(false,' The town is small, few buy.')or'')
else cV=bp[W]and d.upper(V(bp[W][4]))..'.'or k(false,'Bare walls and an echo. Decide what it will be.')end
d.wrap(cV,c+28,444,21,2)local dI=t.works(W)d.btn(8,c+80,dI and 228 or 464,54,W=='empty'and k(false,'What will it be?')or k(false,'Purpose'),function()t.mode='room';d.screen='plant_pick'end)
if dI then d.btn(244,c+80,228,54,k(false,'Equipment'),function()t.mode='gear';d.screen='plant_pick'end)end
end
if i.b then
local dH=i.b.st or i.b.cw and i.b.cw.n<1
d.text(16,c+146,dH and k(false,'The building has stopped.')or k(false,'Being built. Weeks left: ')..i.b.w..(i.b.ct and i.b.ct.r>0 and k(false,', still to pay ')..d.dollars(i.b.ct.r)or'')..'.',448,18)
if dH then d.btn(268,c+138,204,42,k(false,'Find people'),function()ba.tender(t.job(i,i.b.fl))end)end
else d.text(16,c+146,k(false,'Places for workers ')..q.slots..k(false,', price bonus $')..q.val..'.',448,18)end
local ed=(i.hasManager and({2,3,12})[i.mgrTier]or 1)+q.order
d.wrap(q.teams>ed and k(false,'Too much for one: a third of the income is lost. Get a manager or an office.')or bD and k(false,'Different departments sell more than equal ones.')or k(false,'Different goods raise the price; the town buys less of the same.'),c+172,444,20,2)
d.btn(8,c+218,228,52,k(false,'To a trade fair'),function()if d.Trip then d.Trip.owner(i)end end)if bD then d.btn(244,c+218,228,52,k(false,'Cash and staff'),function()d.open('business',1)end)else d.btn(244,c+218,228,52,k(false,'Land around'),function()dV.showFirm(i)end)end
d.bottom(function()d.open('business',1)end)end
local function bO()local i=dD()if not i then d.screen='business';return end
local aj=t.rooms(i)[t.f]local r=aj and aj[t.c]if not r then d.screen='plant';return end
local W,b=a1(r)local bV=d.go('plant')if t.mode=='gear'and t.works(W)then
d.header(k(false,'Equipment'),t.name(i,W))local c=78
for u,l in ipairs(t.gears(i))do
local d8=d.year<l[7]d.card(8,c,464,116)d.bold(18,c+8,t.gearName(i,u),440,20)local N=as((l[2]-1)*100)local p={}if N~=0 then p[#p+1]=k(false,'output ')..(N>0 and'+'or'')..N..'%'end
if l[1]<1 then p[#p+1]=k(false,'half the people')end
if l[3]>0 then p[#p+1]=k(false,'price +$')..l[3]end
if l[4]>1 then p[#p+1]=k(false,'buyers +')..as((l[4]-1)*100)..'%'end
if l[5]>1 and#p<3 then p[#p+1]=k(false,'faster wear')end
d.wrap(#p>0 and d.upper(table.concat(p,', '))..'.'or k(false,'Cheap and simple. Nothing to break.'),c+34,440,18,2)if u==b then d.text(18,c+84,k(false,'Installed now'),440,18)elseif d8 then d.text(18,c+84,k(false,'Available from ')..l[7]..k(false,''),440,18)
else d.btn(264,c+70,200,42,k(false,'Buy · ')..d.dollars(t.gearCost(i,u)),function()if t.setGear(i,t.f,t.c,u)then d.screen='plant'end end)end
c=c+124
end
d.wrap(k(false,'Old equipment goes for scrap. The firm pays first, then your wallet.'),c+4,444,21,2)
d.bottom(bV);return
end
d.header(k(false,'What will it be?'),k(false,'cash and wallet: ')..d.dollars(bB(i)))local at={}if af.retail(i)then for L,z in ipairs(b3)do at[#at+1]={z[1],z[8]and d.year<z[8]and k(false,'from ')..z[8]..k(false,'')or(F.Cities()[i.cid].class or 1)<z[7]and k(false,'town too small')or z[5]>0 and k(false,'dearer by $')..z[5]or k(false,'bought daily')}end
else for L,h in ipairs({'a','b','c'})do at[#at+1]={h,k(false,'workshop')}end end
for L,h in ipairs(af.retail(i)and dP or dN)do at[#at+1]={h,V(bp[h][3])}end
for G,z in ipairs(at)do
local a,c=8+(G-1)%2*234,76+C((G-1)/2)*67
d.card(a,c,230,61,function()if z[1]==W or t.setRoom(i,t.f,t.c,z[1])then d.screen='plant'end end)
d.bold(a+10,c+7,t.name(i,z[1]),212,18)d.text(a+10,c+34,(z[1]==W and k(false,'now')or d.dollars(t.roomCost(i,z[1])))..' · '..z[2],212,16)end
d.bottom(bV)end
U.reg('plant',{reset=function()aF=nil;t.h=nil end,week_end=cY,extra=function()
local N={}for L,i in ipairs(af.firms)do if i.r then N[i.id]={r=i.r,b=i.b,x=i.ext,d=i.deal}end end
return{f=N}end,setExtra=function(a)for L,i in ipairs(af.firms)do local f=a.f and a.f[i.id];if f then i.r,i.b,i.ext,i.deal=f.r,f.b,f.x,f.d;t.sync(i)end end
end,
screens={plant=cP,plant_pick=bO},})
end
do
local d=U.V
local X=d.Iso
local C,J,A,as,ew=U.math.fl,U.math.min,U.math.max,U.math.round,U.math.abs
local k=d.L
local m,ax=X.path,X.mark
local ag={}d.Pen=ag
local aK,aX,bN=math.sin,math.cos,math.pi
local cd,b_={},{}
function ag.show(ar,Z,T,bo,Y,bw,bT)local N=cd[ar]if not N then
bT=bT or{0.5,0.5,0,0}X.begin(Z,T,bo,Y,bT[1],bT[2],bT[3],bT[4]);X.at(0,0)local eb=X.lod;X.lod=0
bw()X.lod=eb
N=X.tidy(14);X.out={}cd[ar]=N;b_[#b_+1]=ar
if#b_>4 then cd[table.remove(b_,1)]=nil end
end
if d.dry then return end
X.show(N)end
function ag.forget()cd,b_={},{}end
local function b9(a,c,g,s)m({a,c,a+g,c,a+g,c+s,a,c+s,a,c});ax({a,c,a+g,c,a+g,c+s,a,c+s})end
local function cR(e,ep)
for L=1,ep or 2 do
local l,u={},#e
for h=1,u,2 do
local f,j=e[h],e[h+1];local n,z=e[h+2]or e[1],e[h+3]or e[2]local ah=#l;l[ah+1],l[ah+2],l[ah+3],l[ah+4]=f*0.75+n*0.25,j*0.75+z*0.25,f*0.25+n*0.75,j*0.25+z*0.75
end
e=l
end
return e
end
local function an(e,aL,du,aE)
local cK,cF=1e9,-1e9
for h=2,#e,2 do cK=J(cK,e[h]);cF=A(cF,e[h])end
local bm,aq,dc={},false,0
local function N()if#bm>=4 then m(bm)end;bm={}end
for c=C(cK)+1,C(cF),aL do
local bg,u={},#e
for h=1,u,2 do
local f,j,n,z=e[h],e[h+1],e[h+2]or e[1],e[h+3]or e[2]
if(j<=c)~=(z<=c)then bg[#bg+1]=f+(n-f)*(c-j)/(z-j)end
end
table.sort(bg)if#bg~=dc then N()end
dc=#bg
for h=1,#bg-1,2 do
local f,j=bg[h],bg[h+1]if du then f=f+(j-f)*(1-du)*(1+(c*7%5-2)*0.12);if aE then j=j-(j-f)*aE end end
if j-f>=1 then
if aq then f,j=j,f end;aq=not aq
if#bg>2 then m({f,c,j,c})else local ah=#bm;bm[ah+1],bm[ah+2],bm[ah+3],bm[ah+4]=f,c,j,c end
end
end
end
N()end
local function aa(e,W,dF)if dF then e=cR(e,dF)end
if W==1 then an(e,1)elseif W==3 then an(e,3,0.45)elseif W==4 then an(e,3)end
local l={};for h=1,#e do l[h]=e[h]end;l[#l+1]=e[1];l[#l+1]=e[2]m(l);ax(e)end
local function dt(a,c,f,j,u)local e={};u=u or 14;for h=0,u-1 do local r=h/u*2*bN;e[#e+1]=a+f*aX(r);e[#e+1]=c+(j or f)*aK(r)end;return e end
local function ao(a,c,o,W,j)aa(dt(a,c,o,j,o>60 and 44 or o>12 and 20 or 12),W or 1)end
local function cJ(bo,Y,bn,bF,bG,a8,W)local z=A(1,((bF-bo)^2+(bG-Y)^2)^0.5);local f,j=(bF-bo)/z,(bG-Y)/z
aa({bo-f*bn*0.6-j*bn,Y-j*bn*0.6+f*bn,bF+f*a8*0.6-j*a8,bG+j*a8*0.6+f*a8,bF+f*a8-0,bG+j*a8,bF+f*a8*0.6+j*a8,bG+j*a8*0.6-f*a8,bo-f*bn*0.6+j*bn,Y-j*bn*0.6-f*bn},W)
end
local function el(a,c,g,s,aL)for f=aL,g+s-1,aL do m({a+J(f,g),c+A(0,f-g),a+A(0,f-s),c+J(f,s)})end
end
local function d9(a,c,g,s,aL)X.hatch(a,c,a,c+s,a+g,c+s,a+g,c,aL or 3)end
ag.box,ag.shape,ag.ball,ag.limb,ag.slope,ag.lines,ag.oval,ag.soft,ag.path,ag.mark=b9,aa,ao,cJ,el,d9,dt,cR,m,ax
function ag.solid(a,c,g,s)aa({a,c,a+g,c,a+g,c+s,a,c+s},1)end
function ag.tree(a,c,q,d3)X.tree(a+c,c-a,q,d3)end
function ag.man(a,b,s,M)M=M or{}local h=s/100
local function v(f)return a+f*h end
local function w(j)return b-j*h end
local z,bv=M.face or 1,M.coat or 1
local b8=M.arms or{15,46,-15,46}local function dx(cT,cc,E,W)local dq,dr=(cT+cc)/2+(cc>=cT and 3 or-3),(74+E)/2-5
ao(v(cc),w(E),A(1,3.4*h),2);cJ(v(dq),w(dr),3.8*h,v(cc),w(E),3*h,W);cJ(v(cT),w(73),4.8*h,v(dq),w(dr),4*h,W)end
if M.hold then M.hold(v,w,h)end
dx(9*z,b8[1]*z,b8[2],bv)local E=89
if M.hat=='cap'then aa({v(-8),w(E+3),v(-7),w(E+9),v(0),w(E+11),v(7),w(E+9),v(8),w(E+4),v(8+5*z),w(E+3),v(-8+5*J(0,z)),w(E+3)},1)elseif M.hat=='bowler'then aa({v(-12),w(E+3),v(12),w(E+3),v(12),w(E+5),v(7),w(E+5),v(6),w(E+11),v(-6),w(E+11),v(-7),w(E+5),v(-12),w(E+5)},1)
elseif M.hat=='top'then aa({v(-12),w(E+3),v(12),w(E+3),v(12),w(E+5),v(7),w(E+5),v(7),w(E+18),v(-7),w(E+18),v(-7),w(E+5),v(-12),w(E+5)},1)elseif M.hat=='helm'then aa({v(-9),w(E+2),v(9),w(E+2),v(8),w(E+8),v(1),w(E+12),v(0),w(E+16),v(-1),w(E+12),v(-8),w(E+8)},3)
elseif M.hat=='scarf'then aa({v(-8),w(E-8),v(-9),w(E+4),v(0),w(E+10),v(9),w(E+4),v(8),w(E-8),v(5),w(E-2),v(5),w(E+3),v(-5),w(E+3),v(-5),w(E-2)},4)elseif M.fem then aa({v(-9),w(E-6),v(-9),w(E+5),v(-3),w(E+10),v(4),w(E+10),v(9),w(E+5),v(9),w(E-6),v(6),w(E-2),v(5),w(E+4),v(-5),w(E+4),v(-6),w(E-2)},1)
else aa({v(-8),w(E),v(-7),w(E+7),v(0),w(E+10),v(7),w(E+7),v(8),w(E),v(5),w(E+4),v(-5),w(E+4)},1)end
if M.back then ao(v(0),w(E),7.4*h,1)else
if s>=60 then m({v(2*z-3),w(E),v(2*z-1),w(E)});m({v(2*z+2),w(E),v(2*z+4),w(E)});m({v(2*z),w(E-4),v(2*z+3),w(E-4)})end
ao(v(0),w(E),7.4*h,2,8*h)end
if bv~=2 and s>=56 and not M.back then aa({v(-3),w(80),v(3),w(80),v(1),w(66),v(0),w(64)},2)end
if M.belt then aa({v(-9),w(53),v(9),w(53),v(9),w(50),v(-9),w(50)},bv==1 and 2 or 1)end
if M.fem then aa({v(-9),w(78),v(9),w(78),v(8),w(60),v(15),w(16),v(-15),w(16),v(-8),w(60)},bv)
else aa({v(-10),w(78),v(10),w(78),v(11),w(60),v(11),w(44),v(-11),w(44),v(-11),w(60)},bv)end
local ea=M.legs or(bv==1 and 4 or 1)local eo=M.step and 7 or 0
for q=-1,1,2 do local aN=q*(5+eo)aa({v(aN-3),w(3),v(aN+3+4*A(0,z)),w(3),v(aN+3+4*A(0,z)),w(0),v(aN-3-4*A(0,-z)),w(0),v(aN-3-4*A(0,-z)),w(3)},1)
aa({v(q*5-4.4),w(M.fem and 17 or 45),v(q*5+4.4),w(M.fem and 17 or 45),v(aN+3.4),w(3),v(aN-3.4),w(3)},M.fem and 2 or ea)end
dx(-9*z,b8[3]*z,b8[4],bv)end
function ag.house(a,b,q,az)local g,z,s,o=q,q*0.6,q*(az and 0.9 or 0.45),q*0.42
aa({a-g*0.24,b-s*0.2-1,a-g*0.24,b,a-g*0.08,b,a-g*0.08,b-s*(az and 0.35 or 0.7),a-g*0.24,b-s*(az and 0.35 or 0.7)},1)
for i=0,az and 2 or 0 do for h=0,1 do local f,j=a-g*0.5+g*(0.12+h*0.5),b-s*(az and 0.42+i*0.2 or 0.75);if not(i==0 and h==0 and not az)then b9(f,j,g*0.16,q*0.13)end end end
b9(a+g*0.2,b-s-o-q*0.16,q*0.1,o*0.7)local f,j,n=a-g*0.56,a+g*0.5,b-s
aa({f,n,f+z*0.35,n-o,j+z*0.1,n-o,j,n},4)
X.hatch(j,n,j+z*0.5,n-3,j+z*0.5,b-3,j,b,3);m({j,b,j+z*0.5,b-4,j+z*0.5,n-4,j+z*0.1,n-o});ax({j,b,j+z*0.5,b-4,j+z*0.5,n-4,j+z*0.1,n-o,j,n})b9(a-g*0.5,n,g,s)end
function ag.water(a,c,f,j)for h=-1,1 do m({a-f*0.5+h*5,c+h*j*0.42,a+f*0.4+h*4,c+h*j*0.42})end;aa(cR({a-f,c+2,a-f*0.5,c-j,a+f*0.4,c-j*0.8,a+f,c-2,a+f*0.6,c+j,a-f*0.5,c+j*0.8}),2)end
function ag.wheat(a,c)local e={};for h=-1,1 do local f=a+h*8;for l,Q in ipairs({f,c,f,c-15,f-3,c-19,f,c-12,f+3,c-18,f,c-9,f-4,c-14,f,c-7,f,c})do e[#e+1]=Q end end;m(e)end
function ag.hill(a,c,g,s)local e={};for h=0,8 do local p=h/8;e[#e+1]=a-g+2*g*p;e[#e+1]=c-s*aK(bN*p)end;for h=5,7 do local p=h/8;local f,j=a-g+2*g*p,c-s*aK(bN*p);m({f,j+2,f+4,j+s*0.55});m({f-5,j+1,f,j+s*0.6})end;m(e);ax(e)end
function ag.lamp(a,b,s)aa({a-7,b-s,a+7,b-s,a+5,b-s+14,a-5,b-s+14},2);aa({a-9,b-s,a,b-s-7,a+9,b-s},1)for h=0,6 do local f=bN*(0.1+h*0.8/6);m({a+aX(f)*14,b-s+8+aK(f)*12,a+aX(f)*30,b-s+8+aK(f)*26})end
ag.solid(a-1.5,b-s+14,3,s-14);ag.solid(a-5,b-5,10,5)
end
local c9={{false,'It failed'},{false,'Done, without shine'},{false,'Well done'},{false,'Brilliant!'}}function ag.seal(bE,et)local a,c=240,190
ag.show('seal'..bE,60,92,420,290,function()if bE==0 then
for r=-1,1,2 do local f=a+r*40
for h=0,4 do m({f-24,c-46+h*20+r*3,f+24,c-46+h*20+r*3})end
local bx,ds=a+r*9,a+r*78
aa({ds,c-72+r*4,bx+r*4,c-72-r*4,bx-4,c-50,bx+5,c-30,bx-5,c-8,bx+6,c+14,bx-4,c+36,bx+3,c+66,ds,c+70+r*4},r>0 and 3 or 2)
end
return
end
for l=0,5 do m({a-19,c-8+l,a-6,c+8+l,a+22,c-22+l})end
ax({a-20,c-8,a-6,c+14,a+23,c-22,a+22,c-16});ax({a-20,c-9,a-5,c+6,a-6,c+14})ao(a,c-2,33,2);ao(a,c-2,37,1)if bE==3 then ao(a,c-2,43,2)end
if bE>=2 then for r=-1,1,2 do for h=0,8 do
local f=bN*(0.42-h*0.12);local a3,a4=a+r*aX(f)*60,c-2+aK(f)*60
local au,Q=-aK(f)*r,-aX(f)*-1
local aY,aZ=r*(aX(f)*0.55+aK(f)*0.85),aK(f)*0.55-aX(f)*0.85
aa({a3,a4,a3+aY*9-aZ*5,a4+aZ*9+aY*5,a3+aY*21,a4+aZ*21,a3+aY*9+aZ*5,a4+aZ*9-aY*5},r*(au+Q)>0 and 1 or 3,1)
aY,aZ=r*(-aX(f)*0.5+aK(f)*0.8),-aK(f)*0.5-aX(f)*0.8
aa({a3,a4,a3+aY*7-aZ*4,a4+aZ*7+aY*4,a3+aY*15,a4+aZ*15,a3+aY*7+aZ*4,a4+aZ*7-aY*4},1,1)end end end
for r=-1,1,2 do aa({a+r*4,c+36,a+r*26,c+30,a+r*40,c+84,a+r*27,c+78,a+r*20,c+90},r>0 and 4 or 2)end
if bE==3 then for h=0,35 do local f=h*bN/18;local o,q=h%2==0 and 92 or 100,h%2==0 and 112 or 106;if aK(f)<0.75 then m({a+aX(f)*o,c+aK(f)*o*0.9,a+aX(f)*q,c+aK(f)*q*0.9})end end end
end)d.bold(10,296-d.oy,et or k(c9[bE+1][1],c9[bE+1][2]),460,30,true)
end
local aB={over=nil,seen={}}d.Rules=aB
local b4={}aB.PAGE=b4
function aB.add(ar,cf,...)b4[ar]={cf,...}end
function aB.page(ar,c)local c5={{false,'The aim'},{false,'How to play'},{false,'How it ends'}}
local o=b4[ar]for h=2,#o do
d.bold(16,c,k(c5[h-1][1],c5[h-1][2]),448,22);d.ink(16,c+30,60,2)c=d.wrap(k(o[h][1],o[h][2]),c+36,444,24)+12
end
return c
end
function aB.gate(ar)local o=b4[ar]if aB.seen[ar]and aB.over~=ar then return false end
d.header(k(o[1][1],o[1][2]),k(false,'the rules'))aB.page(ar,84)d.btn(8,600,464,70,k(false,'I see'),function()aB.seen[ar]=1;aB.over=nil;d.dirty=true end)return true
end
function aB.mark(ar,a,c,bw)a,c=a or 440,c or 67
d.cut(a,c,30,28);d.box(a,c,30,28);d.bold(a,c+3,'?',30,20,true)
d.hit(a,c,30,28,bw or function()aB.over=ar end,'?')end
U.reg('art',{reset=function()aB.over,aB.seen=nil,{}end,extra=function()return aB.seen end,setExtra=function(a)aB.over,aB.seen=nil,a or{}end,})
end
do
local d=U.V
local ak,aP,b7,dW=d.Scene,d.Jobs,d.Transit,d.Week
if not(ak and aP and b7)then return end
local C,J,A,as,aM=U.math.fl,U.math.min,U.math.max,U.math.round,U.math.clamp
local k=d.L
local F,b2,cs,ap=d.World,d.Civic,d.Know,d.Hero
local ac=ak.dice
local function V(Q)return k(Q[1],Q[2])end
local function ad()return d.elapsed or 0 end
local y={cur=nil,next=21,no=0,road=0,work=14,count=0}d.Trip=y
function y.away()local n=y.cur;return n~=nil and F.S(d.hero)==n.c end
function y.hotel(O)local n=y.cur;if d.Runs and d.Runs.cur and d.Runs.cur.at and O==d.Runs.cur.to then return true end;return n~=nil and O~=nil and O==n.c and ad()<=n.e+1 end
local function bZ()local n=y.cur;return n and A(0,n.e-ad())or 0 end
local bi={work={{false,'to another plant'},{false,'They are starting a new shop and need someone who has seen one run.'},5},
study={{false,'on a course'},{false,'They teach new methods, feed you in a canteen and give a mark at the end.'},8},fair={{false,'to a trade fair'},{false,'Pavilions, a band and people with cards. Show the goods and look at what others have.'},4},
audit={{false,'on an inspection'},{false,'The papers there do not add up. Sort it out quietly.'},5},aid={{false,'to help out'},{false,'They are short of hands: many sick and few doctors.'},6},
}y.KIND=bi
local dT={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local co={{{false,'Take their machine apart'},4,22,3,4,{craft=2},{false,'One part was left over. The machine runs faster.'},{stress=6},{false,'Seven parts were left over. The whole shop put it back by evening.'},'work'},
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
}y.ACT=co
local c7={{false,'engineer'},{false,'foreman'},{false,'bookkeeper'},{false,'buyer'},{false,'laboratory assistant'}}local function cA(f,j)local bo,Y=F.xy(F.Cities()[f].cells[1]);local bF,bG=F.xy(F.Cities()[j].cells[1])
return A(1,math.abs(bo-bF)+math.abs(Y-bG))end
local function cH(f,j)local bt
for L,cj in ipairs(b7.listTickets(f,j))do if cj.hours>0 and cj.seats>=0 and(not bt or cj.hours<bt)then bt=cj.hours end end
return aM(bt or as(cA(f,j)*0.6),2,30)
end
y.hours=cH
function y.place(aE,W)local d5=F.Cities()[aE]local at={}for O,p in ipairs(F.Cities())do
if O~=aE and not p.ghost and p.country==d5.country then
local al=W=='work'and(p.now or 0)>0 or W=='study'and p.services and p.services[2]and p.services[2].open>0
or W=='fair'and p.class>=2 or W=='audit'or W=='aid'if al then at[#at+1]={O,cA(aE,O)-p.class*(W=='fair'and 14 or 3)+ac(16)}end
end
end
if#at==0 then return nil end
table.sort(at,function(f,j)return f[2]<j[2]end)return at[ac(J(3,#at))][1]
end
local function ee()local G,e=aP.current,d.person
if not G or y.cur or ad()<y.next or(G.weeksWorked or 0)<3 or(e.illness or 0)>0 or F.S(d.hero)~=G.cid then return false end
if(d.Politics and d.Politics.mayorCid>0)or(G.tier or 1)<2 and ac(4)>1 then return false end
local cI=dT[aP.role(G.roleId)[2]]if not cI then return false end
local h=cI[ac(#cI)]local O=y.place(G.cid,h)if not O then return false end
y.next=ad()+75+ac(60)return ak.push('trip_offer',{c=O,k=h,m=A(2,as(G.weeklyPay*0.06)),n=bi[h][3]+ac(3)})
end
local function cb(O,W,bH,dZ,cC)local aE=F.S(d.hero)local s=cH(aE,O)y.cur={c=O,h=aE,k=W,s=ad(),e=ad()+bH+C(s/20),p=0,n=5+C(bH/2),d=-1,u={},f=cC,m=dZ}local G=aP.current
if G and not cC then G.leaveUntil=y.cur.e+4 end
y.quiet=true
local al=b7.ride(s,'ride',F.Cities()[O].cells[1])y.quiet=nil
if not al then y.cur=nil;return false end
y.cur.e=ad()+bH
if G and not cC then G.leaveUntil=y.cur.e+4 end
d.Items.syncHousing()d.log(k(false,'Business trip'),F.title(F.Cities()[O])..', '..V(bi[W][1])..k(false,', days: ')..bH..'.')
return true
end
y.go=cb
function y.shift()local n,G,e=y.cur,aP.current,d.person
if not n or ad()>n.e then return 0 end
if G and not n.f then G.lastShiftDay=ad();G.shiftsDone=(G.shiftsDone or 0)+1 end
if n.d~=ad()then n.p=n.p+1;e.energy=A(0,e.energy-14)end
e.cash=e.cash+(n.m or 0)return 1
end
function y.act(aA)local n,f,e=y.cur,co[aA],d.person
if not n or not y.away()or n.u[aA]then return false end
if ad()>n.e then d.err=k(false,'Time is up, go home.');return false end
if e.energy<f[3]+4 then d.err=k(false,'Not enough energy. Sleep on it.');return false end
if f[6]=='gift'and e.cash<4 then d.err=k(false,'You need $4.');return false end
if not dW.spend(f[2]*60)then return false end
return U.tx(function()n.u[aA]=1
e.energy=A(0,e.energy-f[3])local al=f[5]==0 or ac(12)<=(e.stats[f[5]]or 5)+2
local aN,cU,bA=al and f[6]or f[8],al and f[7]or f[9],al and f[4]or 0
local q=V(cU)local dY=aP.current and aP.current.craftId or 11
if aN=='pal'then
local u=b2.mayor({originId=n.c*31+aA*7+ad()})cs.addContact(u,V(c7[ac(#c7)]),n.c,14)q=q..k(false,' A new acquaintance: ')..u..'.'elseif aN=='bribe'then
local u=8+ac(10);e.cash=e.cash+u;e.mood=A(0,(e.mood or 60)-8);q=q..' +$'..u..'.'if ac(100)<=25 and d.EduLaw then d.EduLaw.openCase(n.c,k(false,'A bribe at an inspection'),90,14,3);q=q..k(false,' You were seen.')end
elseif aN=='gift'then e.cash=e.cash-4;n.g=1
elseif aN then
local r={}for h,Q in pairs(aN)do if h=='p'then bA=Q elseif h=='craft'then r.craft={dY,Q}else r[h]=Q end end
q=q..' '..ak.fx(e,r,{})end
if bA~=0 then n.p=A(0,n.p+bA);if bA>0 then n.d=ad()end end
y.msg=q..(bA~=0 and k(false,' Task: ')..(bA>0 and'+'or'')..bA..'.'or'')
return true
end)end
function y.grade()local n=y.cur;local l=n.p/n.n;return l<0.6 and 1 or l<1 and 2 or l<1.5 and 3 or 4 end
local function d2()local n,G,e=y.cur,aP.current,d.person
local b=y.grade()y.cur,y.msg=nil,nil
y.count=y.count+1
local q=''
if n.g then
for L,h in ipairs(cs.contacts)do if h.cid==n.h then h.trust=aM((h.trust or 20)+3,0,100)end end
if d.Family and d.Family.p then d.Family.p.love=J(100,(d.Family.p.love or 50)+6)end
e.mood=aM((e.mood or 60)+4,0,100)q=k(false,' The presents were welcome.')
end
if n.f then
for L,i in ipairs(d.Biz.firms)do if i.id==n.f then
local ah=({1,1.12,1.25,1.4})[b]if ah>1 then i.deal={m=ah,w=8};q=q..k(false,' Orders: sales +')..as((ah-1)*100)..k(false,'% for eight weeks.')end
end end
elseif G then
local cN=as(G.weeklyPay*({0,0.1,0.25,0.45})[b])if cN>0 then e.cash=e.cash+cN;q=q..k(false,' Bonus $')..cN..'.'end
local bf=({0,1,3,6})[b]+(n.k=='study'and b>1 and 3 or 0)if bf>0 then ap.gainCraft(e,G.craftId or 3,bf);q=q..' '..ap.craftName(G.craftId or 3)..' +'..bf..'.'end
if b==4 or b==3 and n.k=='study'then
e.hasRec=true
if(G.raises or 0)<6 then G.basePay=(G.basePay or G.weeklyPay)+(b==4 and 3 or 2);G.raises=(G.raises or 0)+1;G.weeklyPay=aP.effectivePay(e,G.basePay,G.craftId or 3);q=q..k(false,' Your pay is now $')..G.weeklyPay..k(false,' a week.')end
elseif b==1 then e.stress=J(100,(e.stress or 0)+10);y.next=ad()+90 end
G.leaveUntil=0
end
d.log(k(false,'Business trip'),({k(false,'Back with nothing.'),k(false,'It went as usual.'),k(false,'The job is done.'),k(false,'A brilliant trip.')})[b])
ak.push('trip_end',{c=n.c,g=b,m=q})end
function y.back()local n=y.cur
if not n then return false end
return U.tx(function()local O=F.S(d.hero)y.quiet=true
local al=O==n.h or b7.ride(cH(O or n.c,n.h),'ride',F.Cities()[n.h].cells[1])y.quiet=nil
if not al then return true end
d2();d.Items.syncHousing()d.screen=ak.q[1]and'scene'or'place'return true
end)end
function y.owner(i)local aE,e=F.S(d.hero),d.person
if y.cur then d.err=k(false,'You are on a trip already.');return false end
if not aE or aE~=i.cid then d.err=k(false,'The samples are in the firm\'s store: go there first.');return false end
if i.deal then d.err=k(false,'Orders from the last fair are not done yet.');return false end
local O=y.place(aE,'fair')if not O then d.err=k(false,'No fairs nearby: it takes a bigger town in your country.');return false end
local bj=14+as(cA(aE,O)*1.2)+4*bi.fair[3]
d.confirm(k(false,'Take the goods to a trade fair?'),F.title(F.Cities()[O])..k(false,', days: ')..bi.fair[3]..k(false,'. Tickets, a stall and a hotel: ')..d.dollars(bj)..k(false,'. The better it goes, the more orders you get for eight weeks.'),function()
if e.cash+A(0,i.cash)<bj then d.err=k(false,'You need ')..d.dollars(bj)..'.';return end
aP.guardLeaveTown(F.Cities()[O].cells[1],function()U.tx(function()d.Biz.payFrom(i,bj);if cb(O,'fair',bi.fair[3],0,i.id)then d.screen='mission'end;return true end)end)
end,k(false,'Go'))end
ak.add({trip_offer={must=true,t={false,'A business trip'},x={false,'You are called to the office. "Pack your things. The town is {c}. We pay the ticket and the hotel, plus a daily allowance, and your room at home will wait."'},
o=function(L,f)local h=bi[f.k]return{{{'Ехать '..V(h[1])..' · дней '..f.n..', по $'..f.m,'Go '..(h[1][2]or'')..' · '..f.n..' days, $'..f.m..' each'},function()y.no=0;if not cb(f.c,f.k,f.n,f.m)then return false end;if d.person.alive then d.screen='scene'end;return V(h[2])end,{false,'You have arrived. Your tasks are under "Place".'}},
{{false,'Ask for a bigger allowance'},function(e)if ac(12)<=(e.stats[5]or 5)+1 then f.m=f.m+A(1,as(f.m*0.6))else e.stress=J(100,(e.stress or 0)+4)end
if not cb(f.c,f.k,f.n,f.m)then return false end;if e.alive then d.screen='scene'end;return k(false,'The allowance: $')..f.m..'. '..V(h[2])end,{false,'You bargained and went.'}},
{{false,'Refuse'},function(e)y.no=y.no+1;y.next=ad()+45*y.no;e.stress=J(100,(e.stress or 0)+3);return y.no>1 and k(false,'They wrote it down. You will be asked less often.')or''end,{false,'The director\'s nephew went. They lost both him and the suitcase.'}},
}end},trip_end={must=true,quiet=true,t={false,'Home again'},x={false,'The town of {c} is behind the carriage window. {m}'},more=nil,o=function(L,f)return{{({{false,'Say nothing about it'},{false,'Tell it in two words'},{false,'Tell it over supper'},{false,'Tell it for a week'}})[f.g],{mood=f.g*3,stress=-4},({{false,'They only asked about the weather. It was good.'},{false,'"Fine," you said. They understood.'},{false,'Everyone listened. Even the kettle.'},{false,'By Friday the story had grown a bear.'}})[f.g]}}end},
road_chess={t={false,'A fellow traveller with chess'},x={false,'The old man opposite sets up his chessmen. A salt cellar stands for a rook and a thimble for the queen.'},
o={{{false,'Play'},function(e,f)local al=ac(12)<=(e.stats[4]or 5)+1;return ak.fx(e,{mood=al and 10 or 5,stress=-8},f)..(al and k(false,' You took the thimble. The old man raised his hat.')or k(false,' Checkmated by a salt cellar.'))end},{{false,'Ask about his life'},{trust=3,mood=6},{false,'He has travelled this road forty times and never once looked out of the window.'}},{{false,'Sleep'},{energy=10},{false,'You dreamt you were a knight.'}}}},
road_cards={t={false,'Merry company'},x={false,'Three men in caps offer a game, "just for fun, a dollar a go". They have their own pack, and it is warm.'},
o={{{false,'Play · $6'},function(e,f)if e.cash<6 then d.err=k(false,'You need $6.');return false end;local al=ac(10)<=2;return ak.fx(e,{cash=al and 14 or-6},f)..(al and k(false,' They did not expect it. You got off early.')or k(false,' Five aces. You saw all five.'))end},{{false,'Call the conductor'},{fame=2,stress=3},{false,'The conductor sat down as the fourth.'}},{{false,'Turn to the window'},{mood=2},{false,'In the window there are a field, a cow and no tricks.'}}}},
road_child={t={false,'Somebody\'s child'},x={false,'A boy of about five sat down and said his mother "will be right back". That was two stops ago.'},
o={{{false,'Look for the mother'},{energy=-12,trust=5,fame=3,mood=8},{false,'You found her in the dining car. She was looking for him there.'}},{{false,'Feed him a pie and wait · $1'},{cash=-1,mood=10},{false,'The mother came. The boy introduced you as an old friend.'}},{{false,'Hand him to the guard'},{stress=3},{false,'The guard sighed and took out a second mug.'}}}},
road_stop={t={false,'Not moving'},x={false,'Snow on the line ahead, or a fallen tree, or a sleeping signalman. Opinions differ. Two hours already.'},
o={{{false,'Go and clear the way'},{energy=-20,fame=3,mood=6},{false,'It was the sleeping signalman. You cleared him too.'}},{{false,'Make tea for everybody'},{trust=4,mood=6,stress=-5},{false,'By the time you left, the carriage was one family. A rather loud one.'}},{{false,'Quarrel with the train master'},{stress=6},{false,'He agreed with everything. The train stayed where it was.'}}}},
road_case={t={false,'The wrong suitcase'},x={false,'You open the suitcase and the things are not yours: sheet music, a tailcoat and a live tortoise.'},o={{{false,'Take it back to the station'},{mood=8,fame=3,energy=-6},{false,'The violinist wept and hugged the tortoise. You got tickets and your own case.'}},{{false,'Sell the tailcoat'},{cash=11,mood=-6},{false,'You let the tortoise go. It left without looking back, by evening.'}}}},
road_song={t={false,'A song to the bend'},x={false,'Your companion sings. Loudly, and always the same song. The town is still far.'},o={{{false,'Sing along'},{mood=10,stress=-10},{false,'By the end of the road there were two voices and one sore throat.'}},{{false,'Suggest another song'},function(e,f)return ak.fx(e,ac(2)==1 and{mood=8,trust=3}or{stress=4},f)..k(false,' He knew that one too. The tune was the same.')end},{{false,'Bear it'},{stress=5},{false,'At night you caught yourself on the second verse.'}}}},
road_buffet={t={false,'A five-minute stop'},x={false,'Boiled potatoes with dill are sold on the platform. You can smell them from the last carriage. The whistle has gone once.'},
o={{{false,'Run for the potatoes · $1'},function(e,f)if e.cash<1 then d.err=k(false,'You need $1.');return false end;local al=ac(12)<=(e.stats[3]or 5)+3;return ak.fx(e,al and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},f)..(al and k(false,' You made it. The whole carriage envies you.')or k(false,' You caught the train at a run, potatoes in your cap.'))end},{{false,'Buy from the window · $2'},{cash=-2,satiety=20,rations=1},{false,'You got a pickled cucumber and some advice.'}},{{false,'Just smell it'},{mood=2,satiety=-3},{false,'That is a little like eating.'}}}},
road_talk={t={false,'Talk in the dark'},x={false,'The light went out. A voice from above suddenly asked: "Would you change your life if they let you?"'},
o={{{false,'"I would"'},{mood=-3,stress=-8},{false,'"So would I," came the answer. It helped you both.'}},{{false,'"No"'},{mood=10},{false,'You were surprised how fast you said it.'}},{{false,'Pretend to be asleep'},{stress=2},{false,'In the morning everybody pretended they had slept.'}}}},
job_boss={t={false,'In charge'},x={false,'The boss is ill and left you the keys, the stamp and a note: "Just don\'t touch anything."'},o={{{false,'Put things in order'},function(e,f)local al=ac(12)<=(e.stats[4]or 5)+2;return ak.fx(e,al and{fame=3,cash=6,energy=-14}or{stress=10},f)..(al and k(false,' The boss came back and could find nothing for a week. Then he saw that everything was in its place.')or k(false,' You touched something.'))end},{{false,'Touch nothing'},{stress=-4,mood=3},{false,'The stamp lay there for a week. The world did not end.'}},{{false,'Send everyone home early'},{trust=8,stress=-6},{false,'They will remember you at every anniversary.'}}}},
job_new={t={false,'The new one'},x={false,'A newcomer has been put next to you. They write down every word you say, including "oops".'},o={{{false,'Teach properly'},function(e,f)local G=aP.current;return ak.fx(e,{energy=-10,trust=5,craft={G and G.craftId or 3,2}},f)end,{false,'While explaining you found your own mistake, ten years old.'}},{{false,'Send for a square drill'},{mood=10},{false,'Back by evening. With a square drill.'}},{{false,'Let them just watch'},{stress=-3},{false,'A month later they worked with your gestures.'}}}},
job_idea={t={false,'A mistake in the drawing'},x={false,'According to the drawing the pipe goes through the chief accountant. Three people have signed it.'},o={{{false,'Say it aloud'},{fame=4,stress=5,mood=6},{false,'Silence. Then the accountant shook your hand.'}},{{false,'Correct it quietly'},{energy=-8,craft={6,2}},{false,'The pipe went round. Nobody ever knew the risk.'}},{{false,'Sign as the fourth'},{stress=8},{false,'The pipe was laid. The accountant was moved.'}}}},
job_feast={t={false,'The firm\'s anniversary'},x={false,'Tables are laid and the wall newspaper is up. It has your portrait. The nose is clearly not yours.'},o={{{false,'Propose a toast'},function(e,f)local al=ac(12)<=(e.stats[5]or 5)+2;return ak.fx(e,al and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},f)..(al and k(false,' Even the accounts office laughed.')or k(false,' The toast was longer than the patience.'))end},{{false,'Dance'},{mood=14,energy=-10,stress=-10},{false,'You did not know you could. Now everybody knows.'}},{{false,'Eat and watch'},{satiety=35,mood=4},{false,'The salad was the best speaker of the night.'}}}},
})local b5={'chess','cards','child','stop','case','song','buffet','talk'}function y.met(s)if y.quiet or d.Runs and d.Runs.quiet or s<3 or ad()<y.road or ac(100)>55 or not d.person.alive then return end
local h=b5[ac(#b5)]if h==y.last then h=b5[ac(#b5)]end
if ak.push('road_'..h,{c=F.S(d.hero)})then y.last=h;y.road=ad()+6;d.screen='scene'end
end
local da={'job_boss','job_new','job_idea','job_feast'}local function cY()if ee()then return end
local G=aP.current
if G and not y.cur and ad()>=y.work and(G.weeksWorked or 0)>=2 and ac(3)==1 then
local h=da[ac(#da)]if h~=y.lastw and ak.push(h,{f=ac(2)==1})then y.lastw=h;y.work=ad()+40+ac(30)end
end
end
local function d_(L,a0)local n=y.cur
if not n then return end
local aR=F.S(d.hero)if ad()==n.e and aR==n.c and a0 and not a0.stopReason then a0.stopReason=k(false,'The business trip is over. Time to go home.')end
if ad()>n.e+4 then
y.cur=nil
d.log(k(false,'Business trip'),k(false,'You did not come back in time.'))if aR~=n.h then d.Items.onHexEnter(d.hero)end
end
end
local function cP()local n=y.cur
if not n then d.screen=F.S(d.hero)and'place'or'map';return end
local aT=ad()>=n.e
d.header(k(false,'Business trip'),F.title(F.Cities()[n.c])..k(false,' · days left ')..bZ())d.bold(16,76,k(false,'Done'),100,19)for h=1,n.n do local g=C(300/n.n);local a=120+(h-1)*g;if h<=n.p then d.ink(a,80,g-5,14)else d.box(a,80,g-5,14)end end
d.bold(424,76,n.p..'/'..n.n,50,19)local c=d.wrap(y.msg or V(bi[n.k][2])..k(false,' A working day without extra tasks still gives one point.'),106,444,22,5)+8
if y.away()then
for aA,f in ipairs(co)do
if(not f[10]or f[10]==n.k)and c<560 then
local di=n.u[aA]d.card(8,c,464,58,not di and not aT and function()y.act(aA)end or nil)d.bold(18,c+6,V(f[1]),440,18)d.text(18,c+31,di and k(false,'done')or f[2]..k(false,' h · energy -')..f[3]..(f[4]>0 and k(false,' · task +')..f[4]or f[4]<0 and k(false,' · task ')..f[4]or'')..(f[5]>0 and k(false,' · with luck')or''),440,16)
c=c+64
end
end
else d.wrap(k(false,'You are not in the town you were sent to. You can go home from here, the fare is paid.'),c,444,24);c=c+80 end
local b=y.grade()d.btn(8,622,464,58,k(false,'Go home · ')..({k(false,'failed'),k(false,'so-so'),k(false,'good'),k(false,'brilliant')})[b],function()
if aT or b>=3 then y.back()else d.confirm(k(false,'Go home early?'),k(false,'The job is not done: there will be hardly any bonus.'),y.back,k(false,'Go home'))end
end)d.bottom(d.go('place'))
end
U.reg('trips',{reset=function()y.cur,y.msg,y.next,y.no,y.road,y.work,y.count=nil,nil,21,0,0,14,0 end,week_end=cY,day_step=d_,extra=function()return{c=y.cur,n=y.next,o=y.no,r=y.road,w=y.work,k=y.count}end,
setExtra=function(a)y.msg=nil;y.cur,y.next,y.no,y.road,y.work,y.count=a.c,a.n or ad()+21,a.o or 0,a.r or 0,a.w or ad()+14,a.k or 0;if y.cur then d.Items.syncHousing()end end,deal_cards=function(de)local n=y.cur
if n then de[#de+1]={k(false,'Business trip, ')..F.title(F.Cities()[n.c])..': '..n.p..'/'..n.n..k(false,', days ')..bZ(),d.go('mission')}end
end,screens={mission=cP},})
end
do
local d=U.V
local C,J,A,as,aM=U.math.fl,U.math.min,U.math.max,U.math.round,U.math.clamp
local k,ay=d.L,d.roll
local F,b2,cs,ap,cq,ak,ct=d.World,d.Civic,d.Know,d.Hero,d.Items,d.Scene,d.Story
local ac=ak.dice
local function V(Q)return k(Q[1],Q[2])end
local x={own={},before={},life={},seen={},ruin=nil}d.Past=x
local aF,df
local function ad()return d.elapsed or 0 end
local function bd(u)local n=F.Countries()[u];return n and F.title(n)or'?'end
local function cE(e,ah,i)return e.sex==2 and i or ah end
local cv={{false,'over a disputed border'},{false,'over the mines'},{false,'over a strait and its duties'},{false,'after a shot at a parade'},{false,'over the grain lands'}}
local aO={{false,'Grey fever'},{false,'Port influenza'},{false,'Red rash'},{false,'Winter plague'}}function x.world()local ar=d.seed..':'..d.base..':'..d.nations..':'..(d.totalHex or 0)if aF and df==ar then return aF end
local N,bh={},F.Countries()local u=#bh
for h=1,4 do
local c=d.base-84+(h-1)*20+ay(h,901,13)if ay(h,902,100)<=(h==4 and 85 or 72)and u>0 then
local f,j=ay(h,903,u),nil
for G=0,u-1 do local a=(f+G+ay(h,904,u))%u+1;if a~=f and(not j or bh[f].adj and bh[f].adj[a])then j=a;if bh[f].adj and bh[f].adj[a]then break end end end
local r=J(d.base-1,c+1+ay(h,905,5))if c<d.base-1 then N[#N+1]={k='war',y=c,e=r,a=f,b=j,w=j and(ay(h,906,2)==1 and f or j)or f,why=ay(h,907,#cv)}end
end
end
for h=1,3 do
if ay(h,911,100)<=80 then local c=d.base-76+(h-1)*25+ay(h,912,18);if c<d.base then N[#N+1]={k='flu',y=c,e=J(d.base-1,c+ay(h,913,2)-1),nm=ay(h,914,#aO)}end end
if ay(h,915,100)<=70 then local c=d.base-70+(h-1)*24+ay(h,916,16);if c<d.base then N[#N+1]={k='slump',y=c,e=J(d.base-1,c+1+ay(h,917,3))}end end
end
for n=1,u do
for h=1,2 do if ay(n*10+h,921,100)<=45 then local c=d.base-66+(h-1)*32+ay(n*10+h,922,26);if c<d.base then N[#N+1]={k='hunger',y=c,e=c,a=n}end end end
end
table.sort(N,function(a,c)if a.y==c.y then return a.k<c.k end;return a.y<c.y end)aF,df=N,ar
return N
end
local function en(r)return r.y==r.e and tostring(r.y)or r.y..'-'..r.e end
function x.eventText(r)if r.k=='war'then
if not r.b then return k(false,'Civil war, ')..bd(r.a)end
return k(false,'War: ')..bd(r.a)..k(false,' against ')..bd(r.b)..', '..V(cv[r.why or 1])..k(false,'. Winner: ')..bd(r.w)elseif r.k=='flu'then return V(aO[r.nm])..k(false,', an epidemic in every country')
elseif r.k=='slump'then return k(false,'World crisis, the factories stand idle')end
return k(false,'Crop failure and hunger, ')..bd(r.a)end
local function aR(r,n)return r.k=='war'and(r.a==n or r.b==n)or r.k=='hunger'and r.a==n or r.k=='flu'or r.k=='slump'end
function x.recentWar(n,eu)local bt
for L,at in ipairs({x.world(),x.own})do for L,r in ipairs(at)do if r.k=='war'and aR(r,n)and d.year-r.e<=eu then bt=r end end end
return bt
end
local c_={war={false,'The front crossed the town twice. Hardly a roof is whole, and half of the people never came back.'},
quake={false,'The earthquake lasted forty seconds. The town hall stood, some walls, and those who were out in the fields.'},fire={false,'The fire went from warehouse to warehouse for three days. Two thirds of the houses burned.'},
flood={false,'The dam broke at night. The water left in a week and took the lower streets and bridges with it.'},}local dL={war={false,'war'},quake={false,'earthquake'},fire={false,'the great fire'},flood={false,'a dam burst'}}
function x.makeRuin(O)local p=F.Cities()[O]local cX=x.recentWar(p.country,9)local h=cX and'war'or({'quake','fire','flood'})[ay(O,931,3)]x.ruin={cid=O,k=h,y=cX and cX.e or d.base-1,n=p.pop}local aR=#x.before+1;while aR>1 and x.before[aR-1][1]>x.ruin.y do aR=aR-1 end
table.insert(x.before,aR,{x.ruin.y,F.title(p)..': '..V(c_[h])})p.basePop=p.basePop or p.pop
p.live=A(60,C(p.pop*0.42));p.children,p.seniors=nil,nil
end
function x.ruinText(O)local o=x.ruin
if not o or o.cid~=O or x.ruinLevel(O)<=0 then return nil end
return V(dL[o.k])..', '..o.y,V(c_[o.k])..k(false,' Before that ')..d.num(o.n)..k(false,' people lived here.')end
function x.ruinLevel(O)for L,ah in ipairs(ct.mods)do if ah.cid==O and ah.ruin and ah.left>0 then return C(100*ah.left/ah.total)end end
return 0
end
local function ei(p,z)local aS=x.ruinLevel(p.id or 0)if aS<=0 or p.ghost then return end
for h,b in pairs(p.services)do
local d6=h==1 and aS<85 or h==10 or h==4 and aS<70 or h==3 and aS<55 or h==16 or aS<25
b2.setOpen(p,h,d6 and A(1,b.open-C(b.open*aS/130))or 0)
end
end
local dU={{1,{false,'as a tanner'},1},{2,{false,'in a tailor\'s shop'},1},{3,{false,'as a fitter in a workshop'},1},{4,{false,'as a joiner'},1},{5,{false,'at a potter\'s'},1},{5,{false,'as a glazier'},1},{6,{false,'as a mechanic'},1,1905},{7,{false,'at a jeweller\'s'},1},{7,{false,'at a watchmaker\'s'},1},
{8,{false,'in the fields and the cattle yard'},1},{9,{false,'behind a counter'},1},{9,{false,'as a pedlar'},1},{10,{false,'as a yard keeper and lamplighter'},1},{11,{false,'as a bookkeeper'},2},{12,{false,'as a hospital orderly'},1},{12,{false,'as a paramedic'},3},{13,{false,'as a village teacher'},2},{14,{false,'as a notary\'s clerk'},2},
{15,{false,'at a town paper'},2},{16,{false,'in the town council, papers and stamps'},2},{17,{false,'as a lineman'},1,1910,1},{18,{false,'as a plumber'},1,1900,1},{19,{false,'as a driver'},1,1925,1},{20,{false,'in a canteen kitchen'},1},{20,{false,'in a bakery, from three in the morning'},1},{21,{false,'on a building site'},1},{23,{false,'at a photographer\'s'},1,1895},
{25,{false,'as a pianist at weddings'},1},{26,{false,'on a fishing boat'},1,1800,1},{22,{false,'at a computing centre'},3,1965},}local cp={village={fam=1,only=1,who={false,'farmers'},jobs={{8,{false,'in the fields and the cattle yard'}},{4,{false,'as a carpenter for the neighbours'}}}},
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
}local c4={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function x.noDad(bk)return cp[bk]and cp[bk].noDad~=nil end
function x.compose(e,O,bk)local a7,cS,_=bk=='plain',bk=='soldier',cp[bk]or{}
if _.fam then e.familyTier=_.fam end
if _.only then e.edu=_.only elseif _.edu or e.familyTier==3 then e.edu=A(_.edu or 2,e.edu or 1)end
x.before,e.vet,e.noDad={},nil,nil
local N=x.before
local cG=F.Cities()[e.home]local bh=cG.country
local S=e.birthY
local bP=S*13+(e.day or 1)*31+(e.m or 7)*7+e.stats[1]*3+e.stats[4]+(d.hr or 1)%997
local h=0
local function o(u)h=h+1;return ay(bP+h*17,940+h%37,u)end
local function R(c,eh,d1)N[#N+1]={c,k(eh,d1)}end
local g=cE(e,'','а')local function b(ah,i)return cE(e,ah,i)end
local dk=e.familyTier or 2
local cl=dk==1 and({{false,'a farm hand'},{false,'a docker and a laundress'},{false,'a miner'}})[o(3)]or dk==2 and({{false,'a fitter'},{false,'a schoolteacher'},{false,'a postman'},{false,'an engine driver'}})[o(4)]or({{false,'a doctor'},{false,'a shop owner'},{false,'an engineer'}})[o(3)]
cl=_.who or cl
R(S,'Родил'..b('ся','ась')..' в г. '..F.title(cG)..', в семье '..V(cl)..'.','Born in '..F.title(cG)..', the child of '..tostring(cl[2])..'.')local by,a6,a5,bJ=_.orphan~=nil,false,nil,nil
local bQ=0
local function cg(Q)local q=V(Q);if d.ru then q=q:gsub('{a}',g):gsub('{им}',b('им','ей'))end;return q end
if _.child then N[#N+1]={S+_.child[1],cg(_.child[2])}end
if by then R(S+7,'Родителей не стало. С сестрой развели по разным приютам.','The parents were gone. The sister was sent to another orphanage.')end
local at={}for L,r in ipairs(x.world())do if aR(r,bh)and r.e>=S and r.y<d.year then at[#at+1]=r end end
local function ec(r)return r.k=='war'and r.b~=nil and r.w~=bh end
local dC=false
local function dB(c)if dC then return end
dC=true
if(e.edu or 1)>=2 then R(J(c,S+16),'Окончил'..g..' школу.','Finished school.')else R(J(c,S+12),'Школу приш'..'лось бросить: надо было работать.','Had to leave school and work.')end
end
local function eq(r,aQ)a6=true
local q,i=A(r.y,S+18),r.e
a5,bJ=q,i
local bb=o(5)if e.sex==2 and bb<=2 then bb=3 end
local aG=({{false,'in the infantry'},{false,'as a scout'},{false,'as a medic'},{false,'with lorries and engines'},{false,'in the signals'}})[bb]
if e.sex==2 and bb==3 then aG={false,'as a nurse'}end
if(e.edu or 1)>=3 and not _.edu and q<=S+22 and o(100)<=70 then
e.edu=2
R(q,'Учил'..b('ся','ась')..' в колледже, но война не дала закончить: фронт, '..V(aG)..'.','Was at college, but the war cut it short: the front, '..tostring(aG[2])..'.')
else R(q,'Война: '..bd(r.a)..(r.b and' и '..bd(r.b)or'')..'. Уш'..b('ёл','ла')..' на фронт, '..V(aG)..'.','War: '..bd(r.a)..(r.b and' and '..bd(r.b)or'')..'. Went to the front, '..tostring(aG[2])..'.')end
local b1=A(1,i-q+1)ap.gainCraft(e,24,J(46,16+b1*6+(bb==2 and 8 or 0)))
if bb==3 then ap.gainCraft(e,12,14)elseif bb==4 then ap.gainCraft(e,6,12);ap.gainCraft(e,19,12)elseif bb==5 then ap.gainCraft(e,17,14)end
e.stats[2]=J(10,e.stats[2]+1)local cB=cS and 60 or o(100)if cB<=28 then
R(J(i,q+1),'Ранение. Четыре месяца в госпитале, потом снова строй.','Wounded. Four months in hospital, then back to the ranks.');if a7 then e.health=84 end
elseif cB<=38 and a7 then
R(J(i,q+1),'Контузия под обстрелом. С тех пор плохо спит'..b('ся','ся')..'.','Shell shock under fire. Sleep has been poor since.');e.traits.shell=true;e.stress=26
elseif cB<=44 and a7 then
R(J(i,q+1),'Осколок в колене. Комиссовали, хромота осталась.','A splinter in the knee. Discharged with a limp.');e.traits.lame=true
end
local dJ=not ec(r)local bM=o(100)<=24+(bb==2 and 14 or 0)e.vet={y=i,w=dJ and 1 or 0,m=bM and 1 or 0}if dJ then R(i,'Победа. Вернул'..b('ся','ась')..(bM and' с медалью: в городе здороваются первыми.'or' домой: ветеранов здесь уважают.'),'Victory. Came home'..(bM and' with a medal: people greet you first.'or': veterans are respected here.'))
else R(i,'Война проиграна. Вернул'..b('ся','ась')..' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч'..b('ился','илась')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for L,r in ipairs(at)do
local aQ=r.y-S
local db=r.e-S
if r.k=='war'then
local ci=e.familyTier==3
if db<16 then
local l=o(100)if ci and(l>40 or not a7)then R(A(S+1,r.y),'Война. Рояль заколотили досками и год жили на даче.','War. The piano was boarded up and the family spent a year in the country.')
elseif a7 and l<=12 and not by then
by=true;R(A(S,r.y),'В войну погибли родители. Дальше детский дом.','Both parents were killed in the war. Then came the orphanage.')elseif a7 and l<=40 then R(A(S,r.y),'Отец ушёл на войну и не вернулся. Мать работала в две смены.','Father went to war and never returned. Mother worked two shifts.');e.noDad=true;e.familyTier=A(1,e.familyTier-1)
elseif l<=70 then R(A(S+1,r.y),'Война. Эвакуация, чужой двор, хлеб по карточкам.','War. Evacuation, a strange yard, bread on coupons.');e.stats[2]=J(10,e.stats[2]+1)else R(A(S+1,r.y),'Война прошла стороной, но игрушки были из гильз.','The war passed at a distance, but the toys were shell cases.')end
elseif not a6 and db>=18 and aQ<=42 and e.age>r.e-S-1 then
dB(r.y)local l=cS and(r.e>=d.year-3 and 1 or 75)or o(100)if _.unfit then R(A(r.y,S+18),'Война. Комиссия посмотрела, вздохнула и на фронт не взяла.','War. The medical board looked, sighed and did not send you to the front.')
elseif l<=(e.sex==2 and 38 or 62)then eq(r,aQ)elseif ci and l<=88 then R(A(r.y,S+16),'Войну прове'..b('л','ла')..' в отделе снабжения: бумаги, печати и чужие сапоги.','Spent the war in the supply office: papers, stamps and other people\'s boots.');ap.gainCraft(e,11,14)
elseif ci then R(A(r.y,S+18),'На фронт не попал'..g..': семейный врач нашёл плоскостопие сразу трёх степеней.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif l<=88 and _.jobs then R(A(r.y,S+16),'Война. Работы прибавилось, людей убавилось.','War. More work and fewer people to do it.')
elseif l<=88 then R(A(r.y,S+16),'Войну проработал'..g..' на заводе: двенадцать часов у станка.','Spent the war in a factory: twelve hours a day at the machine.');ap.gainCraft(e,3,16);e.stress=18
else R(A(r.y,S+18),'От призыва скрыл'..b('ся','ась')..' у лесорубов. Об этом не рассказывает.','Hid from the draft with lumberjacks. Does not talk about it.');ap.gainCraft(e,4,14)end
elseif not a6 and aQ>17 then R(r.y,'Война. Дежурства на крышах, письма и очереди.','War. Night watches on the roofs, letters and queues.')elseif not a6 and ci then R(A(r.y,S+14),'Война. Уроки перенесли в подвал, диктанты писали под сирену.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not a6 then R(A(r.y,S+14),'Военный завод, норма взрослого и паёк подростка.','A war plant: an adult quota and a teenager\'s ration.');ap.gainCraft(e,3,8)end
elseif r.k=='flu'then
local l=o(100)if aQ<=15 and a7 and l<=26 and not by then by=true;R(A(S+1,r.y),V(aO[r.nm])..' унесла родителей. Детский дом, койка у окна.',V(aO[r.nm])..' took both parents. An orphanage, a bed by the window.')
elseif l<=50 and a7 and l>42 then R(A(S+1,r.y),V(aO[r.nm])..': болел'..g..' тяжело, лёгкие остались слабыми.',V(aO[r.nm])..': a hard illness that left weak lungs.');e.traits.lungs=true
elseif l<=75 and aQ>17 then R(A(S+1,r.y),V(aO[r.nm])..'. Повязки, пустые улицы, работа через день.',V(aO[r.nm])..'. Masks, empty streets, work every other day.')
elseif l<=75 then R(A(S+1,r.y),V(aO[r.nm])..'. Полгода без школы и гостей.',V(aO[r.nm])..'. Half a year without school or visitors.')elseif aQ>=16 then R(r.y,V(aO[r.nm])..': помогал'..g..' в больнице, носил'..g..' вёдра и письма.',V(aO[r.nm])..': helped in the hospital, carrying buckets and letters.');ap.gainCraft(e,12,10)end
elseif r.k=='slump'then
if aQ<=16 and a7 and o(100)<=55 then R(A(S+1,r.y),'Кризис: отец потерял место, мебель продали.','The crisis: father lost his job and the furniture was sold.');e.familyTier=A(1,e.familyTier-1)elseif aQ>16 and bQ>=1 then bQ=bQ+1;if bQ==2 then R(r.y,'Опять кризис. Сбережения сгорели за месяц, руки остались.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif aQ>16 and e.familyTier==3 then bQ=1;R(r.y,'Кризис. Отец продал '..(r.y<1920 and'второй экипаж'or'вторую машину')..' и неделю ни с кем не разговаривал.','The crisis. Father sold the second '..(r.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif aQ>16 then bQ=1;R(r.y,'Кризис. Брал'..b('ся','ась')..' за любую работу: разгрузка, газеты, двор.','The crisis. Took any work: unloading, newspapers, yards.');ap.gainCraft(e,10,8)end
elseif r.k=='hunger'and o(100)<=70 then
if e.familyTier==3 then R(A(S+1,r.y),'Неурожай. К обеду подавали серый хлеб и делали вид, что так модно.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif e.familyTier==2 then R(A(S+1,r.y),'Голодный год. Хлеб резали ниткой, чтобы не было крошек.','A hungry year. Bread was cut with a thread to save the crumbs.')else R(A(S+1,r.y),'Голодный год. Варили лебеду и берегли соль.','A hungry year. Goosefoot soup, and salt was precious.')end
if aQ<=14 and e.familyTier<3 then e.stats[1]=A(2,e.stats[1]-1);e.stats[2]=J(10,e.stats[2]+1)end
end
end
if S+16<d.year then dB(S+16)end
if cS and not a6 then
a5,bJ=d.year-2,d.year-1
R(d.year-2,'Пограничная война. В газетах о ней три строки, вам хватило на всю жизнь.','A border war. Three lines in the papers, enough for a lifetime.');ap.gainCraft(e,24,24)
elseif e.age>=20 and not a6 and not _.unfit and not by and e.sex~=2 and o(100)<=45 then R(S+19,'Отслужил срочную: караулы, картошка, стрельбы.','Served his term: guard duty, potatoes, target practice.');ap.gainCraft(e,24,10)end
local bL=S+((e.edu or 1)>=4 and 22 or 19)
if a5 and a5<=bL and bJ>=S+17 then bL=J(d.year-1,A(bL,bJ+2))end
if(e.edu or 1)>=4 then R(bL,'Диплом университета.','A university degree.')elseif e.edu==3 then R(bL,'Окончил'..g..' колледж.','Finished college.')end
if by then
e.noKin,e.familyTier=true,1
e.edu=J(e.edu or 1,2)e.stats[2]=J(10,e.stats[2]+1)if o(100)<=45 then R(S+15,'Уличная компания: научили открывать чужие замки и держать язык за зубами.','A street gang taught how to open locks and keep quiet.');ap.gainCraft(e,24,6);ap.gainCraft(e,3,6)end
e.cash=12+o(14)if e.housing=='relatives'then e.housing,e.homeCid='none',0 end
elseif a7 and e.familyTier==1 and e.cash>24 then e.cash=14+o(10)end
local c=e.edu>=3 and bL+1 or S+16
local aH,ce={},d.year-(_.stop or 0)for L,l in ipairs(_.jobs or{})do aH[#aH+1]=l end
if not _.jobs then for L,l in ipairs(dU)do if not(e.familyTier==3 and c4[l[1]])and(e.edu or 1)>=l[3]and(l[4]or 0)<=d.year-4 and not(l[5]==1 and e.sex==2 and S<1935)then aH[#aH+1]=l end end end
if e.edu>=3 and not _.jobs then for dn=#aH,1,-1 do if aH[dn][3]<2 and o(3)~=1 then table.remove(aH,dn)end end end
local aE=c
while c<ce-1 and#aH>0 and#N<15 do
if a5 and c>=a5 and c<=bJ then c=bJ+1;if c>=ce-1 then break end end
local bO=_.jobs and 1 or o(#aH);for L=1,6 do if not _.jobs and(aH[bO][4]or 0)>c then bO=bO%#aH+1 end end
local l=table.remove(aH,bO);if not _.jobs and(l[4]or 0)>c then break end
local u=J(ce-c,(c==aE and 1 or 2)+o(e.edu>=3 and 11 or 8))if _.jobs and#aH==0 then u=ce-c end
local dd=a5 and c<a5 and c+u>a5
if dd then u=a5-c;if _.jobs and#aH==0 then aH[1]=l end end
local aS=aM(as(u*4+o(7)-A(0,d.year-c-u)*0.5),4,62)ap.gainCraft(e,l[1],aS)
local bZ=not _.jobs and not dd and c+u<d.year-1
local cm=bZ and({{false,'The place was closed.'},{false,'The owner went bankrupt.'},{'Надоело, уш'..b('ёл','ла')..'.','Grew tired of it and left.'},{false,'Was laid off.'},c4[l[1]]and{false,'The tools are still kept at home.'}or{false,'Remembers it seldom and without a grudge.'}})[o(5)]or nil
local b1=u==1 and k(false,'a year')or d.years(u)if _.jobs and l[4]then N[#N+1]={c,cg(l[2])..', '..b1..'.'}else R(c,'Работал'..g..' '..cg(l[2])..', '..b1..'.'..(cm and' '..V(cm)or''),'Worked '..tostring(l[2][2])..', '..b1..'.'..(cm and' '..tostring(cm[2])or''))end
e.lastCraft=not bZ and l[1]or e.lastCraft
c=c+u+(o(3)==1 and 1 or 0)end
e.weeksExp=A(e.weeksExp or 0,J(10,A(0,e.age-18)))if _.last then N[#N+1]={A(S+17,d.year-_.last[1]),cg(_.last[2])}end
if e.startCid~=e.home and bk~='refugee'and bk~='exile'then R(d.year,'Переезд в г. '..F.title(F.Cities()[O])..'.','Moved to '..F.title(F.Cities()[O])..'.')end
local cw={};for aA,r in ipairs(N)do cw[r]=aA end
table.sort(N,function(f,j)if f[1]==j[1]then return cw[f]<cw[j]end;return f[1]<j[1]end)for aA=2,#N do if N[aA][1]==S and N[aA][2]:find(k(false,'Born'),1,true)then table.insert(N,1,table.remove(N,aA))end end
x.add(k(false,'Independent life begins: ')..F.title(F.Cities()[O])..'.',true)end
function x.hero(e)local Q=e and e.vet;return Q and Q.w==1 and(Q.m==1 and 14 or 8)or 0 end
function x.vetText(e)local Q=e and e.vet
if not Q then return nil end
return Q.w==1 and(Q.m==1 and k(false,'War hero, a medal')or k(false,'Veteran of the winning side'))or k(false,'Veteran of a lost war')end
function x.add(cU,az)x.life[#x.life+1]={ad(),d.year,cU,az and 1 or nil}
if#x.life>60 then for aA=2,#x.life do if not x.life[aA][4]then table.remove(x.life,aA);return end end;table.remove(x.life,2)end
d.dirty=true
end
function x.standing(ex)local e=d.person
local c0,t,_,cr=d.EduLaw,d.Politics,d.Biz,d.Jobs
if c0 and(c0.prisonDays or 0)>0 then return k(false,'Prisoner')end
if t and t.mayorCid>0 then return k(false,'Mayor of ')..F.title(F.Cities()[t.mayorCid])end
local az,u,dg
for L,i in ipairs(_ and _.firms or{})do if i.illegal then dg=true else u=(u or 0)+1;if not az or i.fmt*10+(i.level or 1)>az.fmt*10+(az.level or 1)then az=i end end end
if az then
local cZ=az.fmt==9 and k(false,'Department store owner')or az.fmt>=5 and((az.level or 1)>=3 and k(false,'Plant owner')or k(false,'Factory owner'))or az.fmt>=3 and k(false,'Workshop owner')or k(false,'Business owner')
return cZ..(u>1 and k(false,', firms: ')..u or'')end
if dg then return k(false,'Shadow dealer')end
if cr and cr.current then return cr.current.posTitle or e.jobTitle or''end
if e.traits and e.traits.record and x.freed then return k(false,'Former prisoner')end
return x.vetText(e)or ct.originTitle()end
local function em()local e=d.person
local cD,aS=0,0
for L,i in ipairs(d.Biz and d.Biz.firms or{})do if not i.illegal then cD=cD+1;aS=A(aS,not d.Biz.retail(i)and(i.level or 1)or 0)end end
local bq=d.Family
local dp=0
for n,Q in pairs(e.crafts or{})do if Q>=75 then dp=n end end
return{m=d.Politics and d.Politics.mayorCid or 0,f=cD,l=aS,h=#cq.allProps(),e=e.edu or 1,j=(d.EduLaw and(d.EduLaw.prisonDays or 0)>0)and 1 or 0,s=bq and bq.p and bq.p.st or 0,k=bq and#bq.kids or 0,n=bq and#bq.kin or 0,r=e.cash>=2000 and 1 or 0,w=dp,v=d.Jobs and d.Jobs.current and d.Jobs.current.tier>=3 and 1 or 0,u=d.Under and d.Under.rank or 0}
end
local function es(e)local q,M=em(),x.seen
local bU=d.Family
if M.m then
if q.m~=M.m then
if q.m>0 then x.add(k(false,'Elected mayor of ')..F.title(F.Cities()[q.m])..'.',true);ak.push('fate_mayor',{c=q.m})else x.add(k(false,'No longer mayor of ')..F.title(F.Cities()[M.m])..'.',true)end
end
if q.f>M.f and not M.f1 then q.f1=1;x.add(k(false,'A business of my own: became')..(d.ru and cE(e,'','а')or'')..k(false,' an entrepreneur.'),true);ak.push('fate_firm',{c=F.S(d.hero)})elseif q.f>M.f then x.add(k(false,'One more business, total: ')..q.f..'.')end
if q.f==0 and M.f>0 then x.add(k(false,'The last business is closed.'),true)end
if q.l>=3 and(M.l or 0)<3 and not M.l3 then q.l3=1;x.add(k(false,'The plant grew to three workshops.'),true);ak.push('fate_plant',{c=F.S(d.hero)})end
if q.h>M.h then x.add(q.h==1 and k(false,'Bought a home.')or k(false,'More property: ')..q.h..'.',q.h==1)end
if q.e>M.e then x.add(q.e==4 and k(false,'A university degree.')or q.e==3 and k(false,'Finished college.')or k(false,'A school certificate.'),true)end
if q.j>M.j then x.add(k(false,'Sentenced to prison: ')..d.EduLaw.prisonDays..k(false,' days.'),true)elseif q.j<M.j then x.freed=ad();x.add(k(false,'Free again.'),true);if not d.Prison or d.Prison.terms<=1 or d.Prison.terms%4==0 then ak.push('fate_free',{c=F.S(d.hero)})end end
if q.s>M.s and bU.p then x.add(q.s==3 and k(false,'Wedding: ')..bU.p.n..'.'or q.s==2 and k(false,'Living together: ')..bU.p.n..'.'or k(false,'In love: ')..bU.p.n..'.',q.s==3)elseif q.s<M.s then x.add(k(false,'On your own again.'),true)end
if q.k>M.k then x.add(k(false,'A child was born: ')..bU.kids[q.k].n..'.',true)end
if q.n<M.n then x.add(k(false,'Someone close has died.'),true)end
if q.r>M.r and not M.r1 then q.r1=1;x.add(k(false,'The first $2000 in hand.'),true);ak.push('fate_rich',{c=F.S(d.hero)})end
if q.w>0 and M.w==0 then x.add(k(false,'Master of the trade: ')..ap.craftName(q.w)..'.',true)end
if q.v>M.v and not M.v1 then q.v1=1;x.add(k(false,'A senior post: ')..(d.Jobs.current.posTitle or'')..'.',true)end
if q.u>M.u then x.add(k(false,'Promoted in the shadows: ')..d.Under.rankTitle()..'.',true)end
end
for L,h in ipairs({'f1','l3','r1','v1'})do q[h]=q[h]or M[h]end
x.seen=q
end
ak.add({fate_mayor={t={false,'The keys to the town'},x={false,'You were handed a key as long as your forearm. It opens nothing. But there is already a queue at the office and a folder marked "Urgent" lying on another one, also "Urgent". How do you begin?'},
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
o={{{false,'Go to the front (two months)'},function(e)if d.Army then return d.Army.start(e)end;return x.serve(e,60)end},{{false,'Buy your way out · $80'},{cash=-80,stress=8,mood=-8},{false,'The doctor found you had a disease whose name he did not know himself.'}},
{{false,'A war plant instead'},{craft={3,6},energy=-20,stress=10,cash=8},{false,'Twelve hours a day you turn the same part. Better not to think where it flies.'}}}},
})function x.serve(e,bH)if(d.Politics and d.Politics.mayorCid or 0)>0 then d.err=k(false,'A mayor is not called up.');return false end
local be,bB,dh=d.Jobs and d.Jobs.current,e.cash,e.rentDebt
if be then d.Jobs.quit();be.shiftsDone,be.owed,bB=0,0,e.cash end
local aI=d.noEvents;d.noEvents=true
local a0=d.Week.newLedger(e)for L=1,bH do
e.satiety=A(e.satiety,60);e.energy=A(e.energy,60);e.illness=0;e.health=A(e.health,45)a0.stopReason=nil;e.cash,e.rentDebt=A(e.cash,bB),dh
if d.Week.passNight(a0,'dorm')=='dead'then break end
end
d.noEvents=aI
if not e.alive then return''end
ap.gainCraft(e,24,18);e.cash=A(e.cash,bB)+45;e.rentDebt=dh
e.stress=aM((e.stress or 0)+28,0,100)local N,l='',ac(100)local bM=ac(100)<=25+ap.craftLevel(e,24)/4
if l<=5 then e.alive=false;e.health=0;e.deathCause='violence';d.EduLaw.checkDeathBio();return k(false,'You did not come back.')
elseif l<=30 then e.health=A(20,e.health-30);N=k(false,'Wounded: a month in hospital. ')end
if be and F.S(d.hero)==be.cid then d.Jobs.current=be;e.job,e.jobTitle=be.roleId,be.posTitle..' · '..(be.employer or'');N=N..k(false,'Your post was kept for you. ')end
e.vet={y=d.year,w=1,m=bM and 1 or 0,live=1}x.add(k(false,'The front. ')..N,true)return k(false,'Two months of mud, tobacco and a silence that rings in the ears. ')..N..(bM and k(false,'A medal on your chest. ')or'')..k(false,'How the war ends will be decided without you.')
end
function x.warStart(aI)local n=aI.co
local u=#F.Countries()aI.foe=u>1 and(n+ac(u-1)-1)%u+1 or nil
aI.y0=d.year
end
function x.warEnd(aI)local cn=ac(100)<=55+(aI.tilt or 0)local r={k='war',y=aI.y0 or d.year,e=d.year,a=aI.co,b=aI.foe,w=(cn or not aI.foe)and aI.co or aI.foe,why=1+(aI.y0 or 0)%#cv}
x.own[#x.own+1]=r
local e=d.person
if e and e.vet and e.vet.live then
e.vet.live=nil;e.vet.w=cn and 1 or 0
x.add(cn and k(false,'The war is won: the town greets you as a hero.')or k(false,'The war is lost. People avoid the subject.'),true)
if cn and F.S(d.hero)then d.Politics.addFame(F.S(d.hero),e.vet.m==1 and 25 or 14)end
end
d.log(k(false,'Peace'),x.eventText(r)..'.')end
local function d0()local e=d.person
d.header(k(false,'Fate'),x.standing())d.tabs({k(false,'My life'),k(false,'Before'),k(false,'The world')})
local an={}if d.filter==1 then for aA=#x.life,1,-1 do local r=x.life[aA];an[#an+1]={r[2],r[3],r[4]}end
elseif d.filter==2 then for L,r in ipairs(x.before)do an[#an+1]={r[1],r[2]}end
else
for L,bc in ipairs({x.world(),x.own})do for L,r in ipairs(bc)do an[#an+1]={en(r),x.eventText(r)..'.',aR(r,F.C(d.hero))and r.k~='slump'and r.k~='flu'and 1 or nil}end end
table.sort(an,function(f,j)return tostring(f[1])>tostring(j[1])end)end
if#an==0 then d.wrap(d.filter==2 and k(false,'No old papers have survived about this hero.')or k(false,'Empty so far.'),216,444,26)end
local cM=ad()==0 and ct.pending
local f,j=d.pager(cM and 640 or 716,#an,cM and 6 or 7)if cM then d.btn(8,700,464,64,k(false,'Go on: the first day'),d.go('story'))end
for h=f,j do
local c,r=208+(h-f)*71,an[h]local ae=#tostring(r[1])>4
d.bold(16,c+2,tostring(r[1]),ae and 96 or 56,ae and 17 or 20)d.ink(ae and 116 or 78,c+2,r[3]and 6 or 2,60)local a=ae and 130 or 94
d.wrapAt(r[2],a,c,470-a,21,3)end
d.bottom(d.go('hero'))end
local function dy()x.own,x.before,x.life,x.seen,x.ruin,x.freed={},{},{},{},nil,nil end
U.reg('past',{reset=dy,city_mod=ei,day_step=function(e)if e.alive then es(e)end end,extra=function()return{w=x.own,b=x.before,l=x.life,s=x.seen,r=x.ruin,f=x.freed,v=d.person and d.person.vet}end,setExtra=function(a)dy()
x.own,x.before,x.life,x.seen,x.ruin,x.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if d.person then d.person.vet=a.v end
if x.ruin and#F.Cities()>0 then b2.refresh()end
end,screens={life=d0},})
end
