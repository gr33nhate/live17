return{[1]=function(g,w,I,F,m,aU,cc,bj,aN)
return function(a,j,t,b,n)if j>60 then
if g.year>=1955 then I(a+j-17,b-20,15,12);I(a+j-15,b-18,9,8);m({a+j-10,b-20,a+j-14,b-28,a+j-10,b-20,a+j-5,b-27})else I(a+j-16,b-20,14,12);bj(a+j-14,b-18,10,8,2)end
m({a+j-15,b-8,a+j-15,b,a+j-15,b-8,a+j-4,b-8,a+j-4,b})
end
aU(a+16,b-2,true)local f=F(j-8,42)I(a+2,b-14,5,12);I(a+f-2,b-14,5,12);I(a+7,b-9,f-9,6);aN(a+8,b-19,f-11,9,5);I(a+7,b-20,f-9,12)m({a+4,b-2,a+4,b});m({a+f,b-2,a+f,b})cc(a+w(j/2)-10,t+8,20,13)end
end,
[2]=function(w,I,J,m,aU)
return function(a,j,t,b,n)
local f=j>52 and j-22 or j-4
if j>52 then aU(a+j-11,b-1,true);I(a+j-17,b-10,12,9);m({a+j-18,b-10,a+j-18,b-22,a+j-15,b-22,a+j-15,b-10})end
local x=J(3,w((b-t-10)/13))for e=0,x-1 do
local c=b-2-e*13
local l,ah,p={},false,a+4
while p<a+f-2 do
local C=7+(p*7+e*5+n)%4
if(p+e)%11~=0 then for L=0,1 do local d,z=c,c-C;if ah then d,z=z,d end;ah=not ah;l[#l+1]=p+L;l[#l+1]=d;l[#l+1]=p+L;l[#l+1]=z end end
p=p+3
end
m(l);m({a+2,c+1,a+f,c+1})end
m({a+2,b,a+2,b-x*13,a+f,b-x*13,a+f,b,a+f-1,b,a+f-1,b-x*13})end
end,
[3]=function(I,F,m,D)
return function(a,j,t,b,n)
local f=F(j-4,48)D(a+8,b-22,10,5);m({a+13,b-22,a+13,b-27,a+9,b-27,a+17,b-27});I(a+f-16,b-23,11,6)D(a+2,b-17,f,3);D(a+5,b-14,3,14);D(a+f-4,b-14,3,14);m({a+8,b-5,a+f-4,b-5})local c=t+10
m({a+6,c,a+20,c+4,a+20,c+9,a+18,c+7,a+16,c+8,a+14,c+6,a+12,c+7,a+10,c+5,a+8,c+5,a+6,c})
D(a+25,c,8,4);m({a+28,c+4,a+28,c+14,a+29,c+14,a+29,c+4});m({a+38,c,a+38,c+8,a+36,c+13,a+40,c+13,a+39,c+8,a+39,c})end
end,
[4]=function(R,w,I,F,m,D)
return function(a,j,t,b,n)local f=F(j-16,36)for e=0,5 do local p=a+3+e*f/5;m({p,b-4,p,b-20})end
m({a+2,b-20,a+3+f,b-20,a+3+f,b,a+3+f,b-4,a+2,b-4,a+2,b,a+2,b-20});D(a+5,b-9,f-4,4)
I(a+j-9,b-7,7,7);I(a+j-8,b-14,6,6);R(a+j-14,b-3,3)local q=a+w(f/2)m({q,t,q,t+8,q-12,t+10,q-12,t+15,q-14,t+18,q-10,t+18,q-12,t+15,q-12,t+10,q,t+8,q,t+17,q-2,t+20,q+2,t+20,q,t+17,q,t+8,q+12,t+10,q+12,t+15,q+10,t+18,q+14,t+18,q+12,t+15})
end
end,
[5]=function(R,w,I,F,m,aU,D)
return function(a,j,t,b,n)m({a+9,b-25,a+9,t});m({a+11,b-25,a+11,t})for e=0,2 do R(a+6+e*4,b-24-e%2*2,2)end
D(a+5,b-11,9,6);I(a+2,b-21,16,21)for e=0,2 do local p=a+22+e*7;m({p,b-32,p+3,b-36,p,b-40,p+3,b-44,p,b-48})end
local f=F(j-24,44)local p=a+j-f
aU(p+f-12,b-23,true)D(p+w(f/2),b-23,f-w(f/2),3);D(p,b-11,f,3)m({p+f-2,b-20,p+f-2,b});m({p+w(f/2)+1,b-20,p+w(f/2)+1,b-11});m({p+2,b-8,p+2,b})
if j>52 then I(p+5,b-18,9,7);m({p+5,b-15,p+14,b-15});m({p+9,b-18,p+6,b-25,p+9,b-18,p+9,b-27,p+9,b-18,p+13,b-25})end
end
end,
[6]=function(R,w,I,V,F,m,aL,D)
return function(a,j,t,b,n)local f=F(j-4,66)local d=a+2
R(d+w(f*0.22),b-5,5);R(d+w(f*0.78),b-5,5)m({d+f*0.34,b-17,d+f*0.4,b-25,d+f*0.68,b-25,d+f*0.76,b-17});m({d+f*0.54,b-25,d+f*0.54,b-8})
D(d+f-3,b-14,3,3);m({d+f*0.46,b-13,d+f*0.5,b-13})m({d,b-7,d,b-15,d+4,b-17,d+f*0.3,b-18,d+f*0.38,b-27,d+f*0.7,b-27,d+f*0.8,b-18,d+f,b-16,d+f,b-7,d,b-7})V({d,b-7,d,b-16,d+f*0.3,b-18,d+f*0.38,b-27,d+f*0.7,b-27,d+f*0.8,b-18,d+f,b-16,d+f,b-7})
aL(a+8,t+11,6);aL(a+8,t+11,3)local c=t+16
for e=0,2 do I(a+j-9-e*8,c-8,6,8)end
m({a+j-28,c,a+j-2,c,a+j-2,c+1,a+j-28,c+1})end
end,
[7]=function(g,w,I,V,F,m,aL,aN,D)
return function(a,j,c,C,a_,b1)local ac=34
local d,f=a-9,a+j+9
local at=F(w(j/2)-4,34)if b1>=3 and g.Home.lit then local l={};for p=0,3 do local aj,ak,s=a+j-18+p*8,c-ac-14-p*5,2+p;for e=0,5 do l[#l+1]=aj-s*math.cos(e*1.05);l[#l+1]=ak-s*math.sin(e*1.05)end end;m(l)end
I(a+j-27,c-ac-10,12,4);aN(a+j-21,c-ac-6,5,22,2);I(a+j-25,c-ac-6,8,24)aL(a+w(j/2),c-15,6);m({a+w(j/2)-6,c-15,a+w(j/2)+6,c-15,a+w(j/2),c-15,a+w(j/2),c-21,a+w(j/2),c-9});V({a+w(j/2)-7,c-22,a+w(j/2)+7,c-22,a+w(j/2)+7,c-8,a+w(j/2)-7,c-8})
for e=0,4 do
local am=c-3-e*7
local aB,bL=d+at*(c-am)/ac,f-at*(c-am)/ac
local l,p={aB,am},aB+(e%2)*5
while p<bL-4 do l[#l+1]=p;l[#l+1]=am;l[#l+1]=p;l[#l+1]=am-4;l[#l+1]=p;l[#l+1]=am;p=p+9 end
l[#l+1]=bL;l[#l+1]=am
m(l)end
D(d-2,c-2,f-d+5,3)m({d,c,d+at,c-ac,f-at,c-ac,f,c});m({d+at,c-ac-1,f-at,c-ac-1})
V({d,c,d+at,c-ac,f-at,c-ac,f,c})end
end,
[8]=function(v,bO,bQ,_,g,w,b7,be,V,F,m,cf,aN,D,aO)
return function(C,S,bA,aR)local s,aG,y,H,Q,bo=be(C)local ap=C.up or{}local cb=g.modernTown(S)and g.year>=1950
_.begin(0,84,479,424,1,0,0,v)_.at(0,0)local a_=w((C.rentRate or 7)*13+(C.tp or 0)*7)
if bA then bA(s,y,H,Q)end
for i=#s,1,-1 do
local M=v-(i-1)*H
local A=M-H
for q,e in ipairs(s[i])do
local a=Q+(q-1)*y
local n=a_+i*5+q*3
if ap.power then if e~='nursery'and e~='shop'and e~='books'then b7(a+w(y/2)+(e=='living'and 24 or e=='office'and 22 or 0),A+4,3)end end
if C.cond<5 then local p=a+8+n*7%(y-24);m({p,A+4,p+5,A+12,p+1,A+18,p+7,A+27,p+4,A+34});m({p+5,A+12,p+11,A+15})end
bO[e](a+5,y-9,A+4,M-5,n,cb)if ap.stove and e~='kitchen'and e~='plant'and g.modernTown(S)and y>70 then aN(a+y-17,M-14,11,8,2);m({a+y-17,M-14,a+y-6,M-14,a+y-6,M-6,a+y-17,M-6,a+y-17,M-14})end
local l={}for p=0,w((y-8)/7)do local d=a+4+p*7;for X,O in ipairs({d,M-4,d+3,M-1,d+3,M-4})do l[#l+1]=O end end
m(l)if aR then aR(a,A,y,H,i,q)end
D(a-(q==1 and 2 or 1),A,q==1 and 5 or 3,H)if q==#s[i]then D(a+y-2,A,5,H)end
D(a-2,M-1,y+5,3)
if i==#s or q>#s[i+1]then D(a-2,A-1,y+5,4)end
V({a,A,a+y,A,a+y,M,a,M})end
local ab=s[i+1]and#s[i+1]or 0
if i<#s and#s[i]>ab then
local d,f=Q+ab*y+4,Q+#s[i]*y
local l={}for p=0,w((f-d)/8)do local O=d+p*8;for X,j in ipairs({O,A-2,O,A-13,F(f,O+8),A-13,O,A-13,O,A-11,F(f,O+8),A-11,O,A-11,O,A-2})do l[#l+1]=j end end
m(l)end
end
local cl=v-#s*H
if bo then
bQ.lit=true
cf(Q,#s[#s]*y,cl,0,a_,C.cond)if ap.garden then for e=0,11 do local a=70+e*31;m({a,v+14,a,v+9,a-4,v+6,a,v+9,a+4,v+6,a,v+9,a,v+5})end;m({60,v+15,420,v+15})end
if ap.garden then aO(60,0,46);aO(24,0,58)else aO(30,0,60);aO(54,0,40,true)end
aO(452,0,64,true);aO(430,0,44,true)if ap.power then m({400,v,400,v-150,402,v-150,402,v,402,v-142,390,v-142,413,v-142});m({413,v-142,440,v-132,479,v-136})end
m({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});m({396,108,401,104,406,108,411,104,416,108});m({424,118,428,115,432,118,436,115,440,118})else
local c=v-H
for bB=0,4 do
local b=v-bB*H
for e=0,9 do
local a=8+e*47
if b-H>60 then
if(e*3+bB+a_)%4==0 then aN(a+12,b-H+14,24,H-34,3)end
m({a+24,b-20,a+24,b-H+14,a+24,b-H+26,a+12,b-H+26,a+36,b-H+26});m({a+12,b-H+14,a+36,b-H+14,a+36,b-20,a+12,b-20,a+12,b-H+14});m({a+9,b-19,a+39,b-19})end
end
m({2,b,477,b});m({2,b-3,477,b-3})
end
m({2,v,2,84});m({477,v,477,84})end
m({0,v+1,479,v+1});m({0,v+2,479,v+2})_.hatch(0,v+4,479,v+4,470,v+18,-9,v+18,9)return _.tidy(16)end
end,
[9]=function(g,w,J,F)
return function(a,c,K,bo)local bg=g.oy
c=c+bg;g.oy=0
local aG=0
for X,x in ipairs(K)do aG=J(aG,x)end
local y,aw=F(20,w(80/aG)),F(18,w(46/#K))if not bo then
g.box(a+8,c-62,68,62);for s=0,3 do for q=0,3 do if not(s==1 and q<#K+aG-1)then g.box(a+15+q*15,c-56+s*15,8,9)else g.ink(a+15+q*15,c-56+s*15,8,9)end end end
g.oy=bg;return
end
local Q=a+42-w(aG*y/2)
for i,x in ipairs(K)do
g.box(Q,c-i*aw,x*y,aw+1)for q=1,x do if i==1 and q==1 then g.ink(Q+w(y/2)-3,c-aw+5,6,aw-5)else g.ink(Q+(q-1)*y+w(y/2)-3,c-i*aw+5,6,J(4,aw-10))end end
local ab=K[i+1]or 0
if x>ab then
local d,f,am=Q+ab*y-3,Q+x*y+3,c-i*aw
local l,ah={},false
for e=0,ab==0 and 12 or 2 do local aB,s=d+e,f-e;if aB>s then break end;if ah then aB,s=s,aB end;ah=not ah;l[#l+1]=aB;l[#l+1]=am-e;l[#l+1]=s;l[#l+1]=am-e end
if g.g.polyline then g.g:polyline(l)end
end
end
g.line(a,c,a+84,c)g.oy=bg
end
end,
[10]=function(W,aQ,B,bY,g,aX)
return function(i)if i.r then return i.r end
local x,s=aX(i.level or 1,1,5),{{}}if i.fmt==9 then s={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif W.retail(i)then
local aS=bY[i.prof or 1]if aS=='tech'and g.year<1925 or i.fmt==1 and aS=='furn'then aS='ware'end
s[1][1]=aS.. 1
for X,u in ipairs(aQ)do if#s[1]<x and u[1]~=aS and u[7]==1 then s[1][#s[1]+1]=u[1].. 1 end end
else for e=1,x do s[1][e]=({'a','b','c','a','b'})[e].. 1 end end
i.r=s
if not W.retail(i)then i.ext=i.ext or x-1 end
B.sync(i)return s
end
end,
[11]=function(W,aH,B,g,N,aW,J,F,ad,aE)
return function(i)local s=B.rooms(i)local t=N.Cities()[i.cid]local ba=t and t.class or 1
if i.st and i.st.y==g.year and i.st.cl==ba then return i.st end
local u,br=W.FORMATS[i.fmt],B.gears(i)local n={y=g.year,cl=ba,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local a0,a7={},{}for X,aM in ipairs(s)do for X,z in ipairs(aM)do
local e,b=aE(z)n.total=n.total+1
if B.works(e)then
local p,aI=br[b]or br[1],aH[e]n.n=n.n+1
a0[e]=(a0[e]or 0)+1
if a0[e]==1 then n.kinds=n.kinds+1 end
local a9=u[5]*u[6]*p[2]n.slots=n.slots+J(1,aW(u[5]*p[1]))
n.cap=n.cap+a9
local bn=a9*p[4]*J(0.35,1-0.09*(n.n-1))*(a0[e]>1 and(aI and 0.6 or 0.9)or 1)if aI then bn=bn*aI[6]*(ba<aI[7]and 0.5 or 1)end
n.dem=n.dem+bn
n.val=n.val+a9*(p[3]+(aI and aI[5]or 0))n.wear=n.wear+p[5]else a7[e]=(a7[e]or 0)+1 end
end end
local function d(e,al)return F(a7[e]or 0,al)end
n.val=ad(n.val/J(1,n.cap))+(W.retail(i)and 0 or(n.kinds-1))+d('lab',2)n.dem=n.dem*(1+0.08*d('show',2)+0.05*d('dock',1))n.work=1+0.06*d('canteen',1)n.calm=1-0.33*d('canteen',1)n.wear=n.wear/J(1,n.n)*(d('fix',1)>0 and 0.5 or 1)
n.raw=1-0.05*d('store',2)n.del=d('dock',1)>0 and 0.5 or 1
n.power=d('power',1)>0
n.order=2*d('office',2)n.teams=W.retail(i)and aW(n.n/3)or n.n
n.keep=J(0,n.total-1)*J(1,ad(u[11]*0.25))i.st=n
return n
end
end,
[12]=function(aP,W,o,B,ae,g,a6,aW,bi)
return function(aJ,P)local i=a6.firm(aJ.fid)if not i or not i.b and not B.canAdd(i,aJ.fl)then return false end
local as=P.crew and aJ.mat or P.first
if bi(i)<as then return false,o(-1073)..g.dollars(as)..'.'end
if P.crew and P.crew>(i.workers or 0)-a6.away(i)then return false,o(-3033)end
return aP.tx(function()W.payFrom(i,as)
local G={k='shop',f=i.id,fl=aJ.fl,mw=aJ.mw}if P.crew then G.cw={f=i.id,n=P.crew};G.w=a6.crewWeeks(aJ.mw,P.crew)else local bK=P.price-P.first;G.w=P.weeks;G.ct={n=ae(P.name),p=P.pace or P.n,r=bK,q=aW(bK/P.weeks),d=P.late,s=P.scam,e=P.early,t=P.weeks}end
i.b=G
g.log(o(-2846),i.name..o(-3327)..G.w..'.')return true
end)end
end,
[13]=function(W,aQ,bP,B,bW,ce,aE)
return function(i)local s=B.rooms(i)if B.total(i)>=B.limit(i)then return false end
local aT={}for X,aM in ipairs(s)do for X,z in ipairs(aM)do aT[aE(z)]=true end end
local e=not aT.a and'a'or not aT.b and'b'or not aT.c and'c'or'a'
if W.retail(i)then e='bread';for X,u in ipairs(aQ)do if not aT[u[1]]and u[7]==1 then e=u[1];break end end end
for d=1,bP do if d==#s+1 or s[d]and#s[d]<(d==1 and bW or#s[d-1])then ce(i,d,e.. 1);return true end end
end
end,
[14]=function(w,I,V,J,F,m,aL,ad,D)
return function(i,a,j,c,cd)if cd then
local x=J(1,ad(j/45))
local n=j/x
local C=a+j-20
D(C,c-60,11,60);D(C-2,c-62,15,3)if i.cond>0 and not i.conserved then for e=0,2 do aL(C+10+e*9,c-66-e*5,4+e)end end
V({C-2,c-62,C+13,c-62,C+13,c,C-2,c})for e=0,x-1 do
local d=a+e*n
m({d,c,d,c-22,d+n,c,d,c});for p=1,3 do m({d+3,c-3-p*4,d+n*(1-(3+p*4)/22)-3,c-3-p*4})end
m({d+1,c-22,d+1,c});V({d,c,d,c-22,d+n,c})end
D(a-4,c-2,j+8,4)else
local f=F(j+6,150)local d=a+w((j-f)/2)I(d,c-30,f,20);I(d+2,c-28,f-4,16);m({d+10,c-10,d+10,c-4});m({d+f-10,c-10,d+f-10,c-4})D(a-5,c-4,j+10,5);m({a-2,c-7,a+j+2,c-7})
end
end
end,
[15]=function(v,W,aH,_,bS,bt,a4,bU,bX,R,w,I,be,V,m,bj,bk,D,aE,ck)
return function(i)local s,aG,y,H,Q=be(i)local bl=W.retail(i)_.begin(0,84,479,424,1,0,0,v)_.at(0,0)for d=#s,1,-1 do
local M=v-(d-1)*H
local A=M-H
for q,z in ipairs(s[d])do
local a,e,x=Q+(q-1)*y,aE(z)local n=i.id*3+d*5+q*3
local h,j,t,b=a+5,y-9,A+4,M-5
if i.cond<5 then local p=a+8+n*7%(y-24);m({p,A+4,p+5,A+12,p+1,A+18,p+7,A+27})end
if bt[e]then
local bC=bS[i.prof or 1][bt[e]]if x==1 then a4[1][i.prof or 1](h,j,t,b)elseif x==4 then a4[4](h,j,t,b,i.prof,bC)else a4[x](h,j,t,b,i.prof)end
if H>60 then bk(h+j-(x==4 and 30 or 44),x==4 and 14 or 44,t+18,bC,x==4 and 0 or 3,0)end
elseif aH[e]then
bX[x](h,j,t,b,aH[e][3])if x<3 then if H>58 then bk(h,j,t+14,aH[e][3],9,n);end;bk(h,j,t+(H>58 and 29 or 14),aH[e][3],9,n+2)end
else bU[e](h,j,t,b,n)end
if not bl then m({a+4,M-4,a+y-4,M-4})else local l={};for p=0,w((y-8)/8)do local O=a+4+p*8;for X,cp in ipairs({O,M-4,O,M-1,O,M-4})do l[#l+1]=cp end end;m(l)end
D(a-(q==1 and 2 or 1),A,q==1 and 5 or 3,H)if q==#s[d]then D(a+y-2,A,5,H)end
D(a-2,M-1,y+5,3)if d==#s or q>#s[d+1]then D(a-2,A-1,y+5,4)end
V({a,A,a+y,A,a+y,M,a,M})end
local ab=s[d+1]and#s[d+1]or 0
if d<#s and#s[d]>ab then local l,f=Q+ab*y+4,Q+#s[d]*y;m({l,A-9,f,A-9,f,A-2});m({l,A-5,f,A-5})end
end
ck(i,Q,#s[#s]*y,v-#s*H,not bl)if i.b then
local x=i.b.fl
local a=Q+#(s[x]or{})*y+6
local c=v-(x-1)*H
if a+46<478 then m({a,c,a,c-56});m({a+40,c,a+40,c-56});for e=1,3 do m({a-3,c-e*17,a+43,c-e*17})end;m({a,c,a+40,c-17,a,c-34,a+40,c-51});D(a+8,c-22,16,4)end
end
m({14,v,14,v-62,24,v-66,24,v-62})_.tree(466,0,52)if Q>70 then if bl then _.tree(44,0,46,true)else local b=v;R(28,b-4,4);R(58,b-4,4);I(38,b-26,28,18);bj(39,b-25,26,16,6);m({20,b-5,20,b-14,25,b-22,37,b-22,37,b-5,20,b-5})end end
m({0,v+1,479,v+1});m({0,v+2,479,v+2})_.hatch(0,v+4,479,v+4,470,v+18,-9,v+18,9)return _.tidy(16)end
end,
[16]=function(bM,W,aQ,bR,o,B,bV,ae,g,N,w,bi,ad,cg,aE)
return function()local i=cg()if not i then g.screen='business';return end
local aM=B.rooms(i)[B.f]local z=aM and aM[B.c]if not z then g.screen='plant';return end
local T,b=aE(z)local aR=g.go('plant')if B.mode=='gear'and B.works(T)then
g.header(o(-3342),B.name(i,T))local c=78
for x,p in ipairs(B.gears(i))do
local b8=g.year<p[7]g.card(8,c,464,116)g.bold(18,c+8,B.gearName(i,x),440,20)local aK=ad((p[2]-1)*100)local t={}if aK~=0 then t[#t+1]=o(-3355)..(aK>0 and'+'or'')..aK..'%'end
if p[1]<1 then t[#t+1]=o(-3356)end
if p[3]>0 then t[#t+1]=o(-3357)..p[3]end
if p[4]>1 then t[#t+1]=o(-3358)..ad((p[4]-1)*100)..'%'end
if p[5]>1 and#t<3 then t[#t+1]=o(-3359)end
g.wrap(#t>0 and g.upper(table.concat(t,', '))..'.'or o(-3360),c+34,440,18,2)if x==b then g.text(18,c+84,o(-3361),440,18)elseif b8 then g.text(18,c+84,o(-3362)..p[7]..o(-3255),440,18)
else g.btn(264,c+70,200,42,o(-2947)..g.dollars(B.gearCost(i,x)),function()if B.setGear(i,B.f,B.c,x)then g.screen='plant'end end)end
c=c+124
end
g.wrap(o(-3363),c+4,444,21,2)
g.bottom(aR);return
end
g.header(o(-3261),o(-3364)..g.dollars(bi(i)))local Z={}if W.retail(i)then for X,u in ipairs(aQ)do Z[#Z+1]={u[1],u[8]and g.year<u[8]and o(-3365)..u[8]..o(-3366)or(N.Cities()[i.cid].class or 1)<u[7]and o(-3367)or u[5]>0 and o(-3368)..u[5]or o(-3369)}end
else for X,e in ipairs({'a','b','c'})do Z[#Z+1]={e,o(-3055)}end end
for X,e in ipairs(W.retail(i)and bV or bR)do Z[#Z+1]={e,ae(bM[e][3])}end
for L,u in ipairs(Z)do
local a,c=8+(L-1)%2*234,76+w((L-1)/2)*67
g.card(a,c,230,61,function()if u[1]==T or B.setRoom(i,B.f,B.c,u[1])then g.screen='plant'end end)
g.bold(a+10,c+7,B.name(i,u[1]),212,18)g.text(a+10,c+34,(u[1]==T and o(-3370)or g.dollars(B.roomCost(i,u[1])))..' · '..u[2],212,16)end
g.bottom(aR)end
end,
[17]=function(w,J,F,m)
return function(l,ci,bH,Y)
local bf,bd=1e9,-1e9
for e=2,#l,2 do bf=F(bf,l[e]);bd=J(bd,l[e])end
local au,ah,bx={},false,0
local function aK()if#au>=4 then m(au)end;au={}end
for c=w(bf)+1,w(bd),ci do
local aq,x={},#l
for e=1,x,2 do
local d,f,q,u=l[e],l[e+1],l[e+2]or l[1],l[e+3]or l[2]
if(f<=c)~=(u<=c)then aq[#aq+1]=d+(q-d)*(c-f)/(u-f)end
end
table.sort(aq)if#aq~=bx then aK()end
bx=#aq
for e=1,#aq-1,2 do
local d,f=aq[e],aq[e+1]if bH then d=d+(f-d)*(1-bH)*(1+(c*7%5-2)*0.12);if Y then f=f-(f-d)*Y end end
if f-d>=1 then
if ah then d,f=f,d end;ah=not ah
if#aq>2 then m({d,c,f,c})else local al=#au;au[al+1],au[al+2],au[al+3],au[al+4]=d,c,f,c end
end
end
end
aK()end
end,
[18]=function(R,bD,J,F,m,K)
return function(a,b,C,G)G=G or{}local e=C/100
local function h(d)return a+d*e end
local function k(f)return b-f*e end
local u,ax=G.face or 1,G.coat or 1
local aV=G.arms or{15,46,-15,46}local function bJ(bm,aZ,r,T)local bE,bF=(bm+aZ)/2+(aZ>=bm and 3 or-3),(74+r)/2-5
R(h(aZ),k(r),J(1,3.4*e),2);bD(h(bE),k(bF),3.8*e,h(aZ),k(r),3*e,T);bD(h(bm),k(73),4.8*e,h(bE),k(bF),4*e,T)end
if G.hold then G.hold(h,k,e)end
bJ(9*u,aV[1]*u,aV[2],ax)local r=89
if G.hat=='cap'then K({h(-8),k(r+3),h(-7),k(r+9),h(0),k(r+11),h(7),k(r+9),h(8),k(r+4),h(8+5*u),k(r+3),h(-8+5*F(0,u)),k(r+3)},1)elseif G.hat=='bowler'then K({h(-12),k(r+3),h(12),k(r+3),h(12),k(r+5),h(7),k(r+5),h(6),k(r+11),h(-6),k(r+11),h(-7),k(r+5),h(-12),k(r+5)},1)
elseif G.hat=='top'then K({h(-12),k(r+3),h(12),k(r+3),h(12),k(r+5),h(7),k(r+5),h(7),k(r+18),h(-7),k(r+18),h(-7),k(r+5),h(-12),k(r+5)},1)elseif G.hat=='helm'then K({h(-9),k(r+2),h(9),k(r+2),h(8),k(r+8),h(1),k(r+12),h(0),k(r+16),h(-1),k(r+12),h(-8),k(r+8)},3)
elseif G.hat=='scarf'then K({h(-8),k(r-8),h(-9),k(r+4),h(0),k(r+10),h(9),k(r+4),h(8),k(r-8),h(5),k(r-2),h(5),k(r+3),h(-5),k(r+3),h(-5),k(r-2)},4)elseif G.fem then K({h(-9),k(r-6),h(-9),k(r+5),h(-3),k(r+10),h(4),k(r+10),h(9),k(r+5),h(9),k(r-6),h(6),k(r-2),h(5),k(r+4),h(-5),k(r+4),h(-6),k(r-2)},1)
else K({h(-8),k(r),h(-7),k(r+7),h(0),k(r+10),h(7),k(r+7),h(8),k(r),h(5),k(r+4),h(-5),k(r+4)},1)end
if G.back then R(h(0),k(r),7.4*e,1)else
if C>=60 then m({h(2*u-3),k(r),h(2*u-1),k(r)});m({h(2*u+2),k(r),h(2*u+4),k(r)});m({h(2*u),k(r-4),h(2*u+3),k(r-4)})end
R(h(0),k(r),7.4*e,2,8*e)end
if ax~=2 and C>=56 and not G.back then K({h(-3),k(80),h(3),k(80),h(1),k(66),h(0),k(64)},2)end
if G.belt then K({h(-9),k(53),h(9),k(53),h(9),k(50),h(-9),k(50)},ax==1 and 2 or 1)end
if G.fem then K({h(-9),k(78),h(9),k(78),h(8),k(60),h(15),k(16),h(-15),k(16),h(-8),k(60)},ax)
else K({h(-10),k(78),h(10),k(78),h(11),k(60),h(11),k(44),h(-11),k(44),h(-11),k(60)},ax)end
local ca=G.legs or(ax==1 and 4 or 1)local ch=G.step and 7 or 0
for n=-1,1,2 do local aa=n*(5+ch)K({h(aa-3),k(3),h(aa+3+4*J(0,u)),k(3),h(aa+3+4*J(0,u)),k(0),h(aa-3-4*J(0,-u)),k(0),h(aa-3-4*J(0,-u)),k(3)},1)
K({h(n*5-4.4),k(G.fem and 17 or 45),h(n*5+4.4),k(G.fem and 17 or 45),h(aa+3.4),k(3),h(aa-3.4),k(3)},G.fem and 2 or ca)end
bJ(-9*u,aV[3]*u,aV[4],ax)end
end,
[19]=function(_,a8,V,m,K)
return function(a,b,n,U)local j,u,C,s=n,n*0.6,n*(U and 0.9 or 0.45),n*0.42
K({a-j*0.24,b-C*0.2-1,a-j*0.24,b,a-j*0.08,b,a-j*0.08,b-C*(U and 0.35 or 0.7),a-j*0.24,b-C*(U and 0.35 or 0.7)},1)
for i=0,U and 2 or 0 do for e=0,1 do local d,f=a-j*0.5+j*(0.12+e*0.5),b-C*(U and 0.42+i*0.2 or 0.75);if not(i==0 and e==0 and not U)then a8(d,f,j*0.16,n*0.13)end end end
a8(a+j*0.2,b-C-s-n*0.16,n*0.1,s*0.7)local d,f,q=a-j*0.56,a+j*0.5,b-C
K({d,q,d+u*0.35,q-s,f+u*0.1,q-s,f,q},4)
_.hatch(f,q,f+u*0.5,q-3,f+u*0.5,b-3,f,b,3);m({f,b,f+u*0.5,b-4,f+u*0.5,q-4,f+u*0.1,q-s});V({f,b,f+u*0.5,b-4,f+u*0.5,q-4,f+u*0.1,q-s,f,q})a8(a-j*0.5,q,j,C)end
end,
[20]=function(o,bT,g,bw,R,ar,V,m,bI,K,ao)
return function(aF,co)local a,c=240,190
bT.show('seal'..aF,60,92,420,290,function()if aF==0 then
for z=-1,1,2 do local d=a+z*40
for e=0,4 do m({d-24,c-46+e*20+z*3,d+24,c-46+e*20+z*3})end
local aA,bG=a+z*9,a+z*78
K({bG,c-72+z*4,aA+z*4,c-72-z*4,aA-4,c-50,aA+5,c-30,aA-5,c-8,aA+6,c+14,aA-4,c+36,aA+3,c+66,bG,c+70+z*4},z>0 and 3 or 2)
end
return
end
for p=0,5 do m({a-19,c-8+p,a-6,c+8+p,a+22,c-22+p})end
V({a-20,c-8,a-6,c+14,a+23,c-22,a+22,c-16});V({a-20,c-9,a-5,c+6,a-6,c+14})R(a,c-2,33,2);R(a,c-2,37,1)if aF==3 then R(a,c-2,43,2)end
if aF>=2 then for z=-1,1,2 do for e=0,8 do
local d=bI*(0.42-e*0.12);local aj,ak=a+z*ar(d)*60,c-2+ao(d)*60
local cm,O=-ao(d)*z,-ar(d)*-1
local af,ag=z*(ar(d)*0.55+ao(d)*0.85),ao(d)*0.55-ar(d)*0.85
K({aj,ak,aj+af*9-ag*5,ak+ag*9+af*5,aj+af*21,ak+ag*21,aj+af*9+ag*5,ak+ag*9-af*5},z*(cm+O)>0 and 1 or 3,1)
af,ag=z*(-ar(d)*0.5+ao(d)*0.8),-ao(d)*0.5-ar(d)*0.8
K({aj,ak,aj+af*7-ag*4,ak+ag*7+af*4,aj+af*15,ak+ag*15,aj+af*7+ag*4,ak+ag*7-af*4},1,1)end end end
for z=-1,1,2 do K({a+z*4,c+36,a+z*26,c+30,a+z*40,c+84,a+z*27,c+78,a+z*20,c+90},z>0 and 4 or 2)end
if aF==3 then for e=0,35 do local d=e*bI/18;local s,n=e%2==0 and 92 or 100,e%2==0 and 112 or 106;if ao(d)<0.75 then m({a+ar(d)*s,c+ao(d)*s*0.9,a+ar(d)*n,c+ao(d)*n*0.9})end end end
end)g.bold(10,296-g.oy,co or o(bw[aF+1][1],bw[aF+1][2]),460,30,true)
end
end,
[21]=function(N,ay,bb,F)
return function(Y,T)local b5=N.Cities()[Y]local Z={}for S,t in ipairs(N.Cities())do
if S~=Y and not t.ghost and t.country==b5.country then
local aC=T=='work'and(t.now or 0)>0 or T=='study'and t.services and t.services[2]and t.services[2].open>0
or T=='fair'and t.class>=2 or T=='audit'or T=='aid'if aC then Z[#Z+1]={S,bb(Y,S)-t.class*(T=='fair'and 14 or 3)+ay(16)}end
end
end
if#Z==0 then return nil end
table.sort(Z,function(d,f)return d[2]<f[2]end)return Z[ay(F(3,#Z))][1]
end
end,
[22]=function(an,av,o,ae,b_,E,g,N,w,b6,ai)
return function(S,T,aY,b3,bc)local Y=N.S(g.hero)local C=b6(Y,S)E.cur={c=S,h=Y,k=T,s=ai(),e=ai()+aY+w(C/20),p=0,n=5+w(aY/2),d=-1,u={},f=bc,m=b3}local L=an.current
if L and not bc then L.leaveUntil=E.cur.e+4 end
E.quiet=true
local aC=b_.ride(C,'ride',N.Cities()[S].cells[1])E.quiet=nil
if not aC then E.cur=nil;return false end
E.cur.e=ai()+aY
if L and not bc then L.leaveUntil=E.cur.e+4 end
g.Items.syncHousing()g.log(o(-3449),N.title(N.Cities()[S])..', '..ae(av[T][1])..o(-3450)..aY..'.')
return true
end
end,
[23]=function(a1,aP,bN,an,a3,o,bu,a5,ae,E,g,b0,ay,J,ai)
return function(az)local q,d,l=E.cur,a1[az],g.person
if not q or not E.away()or q.u[az]then return false end
if ai()>q.e then g.err=o(-3451);return false end
if l.energy<d[3]+4 then g.err=o(-3452);return false end
if d[6]=='gift'and l.cash<4 then g.err=o(-3453);return false end
if not b0.spend(d[2]*60)then return false end
return aP.tx(function()q.u[az]=1
l.energy=J(0,l.energy-d[3])local aC=d[5]==0 or ay(12)<=(l.stats[d[5]]or 5)+2
local aa,cj,aD=aC and d[6]or d[8],aC and d[7]or d[9],aC and d[4]or 0
local n=ae(cj)local b2=an.current and an.current.craftId or 11
if aa=='pal'then
local x=bN.mayor({originId=q.c*31+az*7+ai()})a3.addContact(x,ae(bu[ay(#bu)]),q.c,14)n=n..o(-3454)..x..'.'elseif aa=='bribe'then
local x=8+ay(10);l.cash=l.cash+x;l.mood=J(0,(l.mood or 60)-8);n=n..' +$'..x..'.'if ay(100)<=25 and g.EduLaw then g.EduLaw.openCase(q.c,o(-3455),90,14,3);n=n..o(-3456)end
elseif aa=='gift'then l.cash=l.cash-4;q.g=1
elseif aa then
local z={}for e,O in pairs(aa)do if e=='p'then aD=O elseif e=='craft'then z.craft={b2,O}else z[e]=O end end
n=n..' '..a5.fx(l,z,{})end
if aD~=0 then q.p=J(0,q.p+aD);if aD>0 then q.d=ai()end end
E.msg=n..(aD~=0 and o(-3457)..(aD>0 and'+'or'')..aD..'.'or'')
return true
end)end
end,
[24]=function(bs,an,a3,o,a5,E,g,aX,F,ai,ad)
return function()local q,L,l=E.cur,an.current,g.person
local b=E.grade()E.cur,E.msg=nil,nil
E.count=E.count+1
local n=''
if q.g then
for X,e in ipairs(a3.contacts)do if e.cid==q.h then e.trust=aX((e.trust or 20)+3,0,100)end end
if g.Family and g.Family.p then g.Family.p.love=F(100,(g.Family.p.love or 50)+6)end
l.mood=aX((l.mood or 60)+4,0,100)n=o(-3458)
end
if q.f then
for X,i in ipairs(g.Biz.firms)do if i.id==q.f then
local al=({1,1.12,1.25,1.4})[b]if al>1 then i.deal={m=al,w=8};n=n..o(-3459)..ad((al-1)*100)..o(-3460)end
end end
elseif L then
local bh=ad(L.weeklyPay*({0,0.1,0.25,0.45})[b])if bh>0 then l.cash=l.cash+bh;n=n..o(-3461)..bh..'.'end
local ap=({0,1,3,6})[b]+(q.k=='study'and b>1 and 3 or 0)if ap>0 then bs.gainCraft(l,L.craftId or 3,ap);n=n..' '..bs.craftName(L.craftId or 3)..' +'..ap..'.'end
if b==4 or b==3 and q.k=='study'then
l.hasRec=true
if(L.raises or 0)<6 then L.basePay=(L.basePay or L.weeklyPay)+(b==4 and 3 or 2);L.raises=(L.raises or 0)+1;L.weeklyPay=an.effectivePay(l,L.basePay,L.craftId or 3);n=n..o(-3462)..L.weeklyPay..o(-3264)end
elseif b==1 then l.stress=F(100,(l.stress or 0)+10);E.next=ai()+90 end
L.leaveUntil=0
end
g.log(o(-3449),({o(-3463),o(-3464),o(-3465),o(-3466)})[b])
a5.push('trip_end',{c=q.c,g=b,m=n})end
end,
[25]=function(aP,an,av,o,E,g,N,bb,b4,J,ad)
return function(i)local Y,l=N.S(g.hero),g.person
if E.cur then g.err=o(-3467);return false end
if not Y or Y~=i.cid then g.err=o(-3468);return false end
if i.deal then g.err=o(-3469);return false end
local S=E.place(Y,'fair')if not S then g.err=o(-3470);return false end
local as=14+ad(bb(Y,S)*1.2)+4*av.fair[3]
g.confirm(o(-3471),N.title(N.Cities()[S])..o(-3450)..av.fair[3]..o(-3472)..g.dollars(as)..o(-3473),function()
if l.cash+J(0,i.cash)<as then g.err=o(-1073)..g.dollars(as)..'.';return end
an.guardLeaveTown(N.Cities()[S].cells[1],function()aP.tx(function()g.Biz.payFrom(i,as);if b4(S,'fair',av.fair[3],0,i.id)then g.screen='mission'end;return true end)end)
end,o(-3474))end
end,
[26]=function(a1,av,o,ae,E,g,N,w,b9,ai)
return function()local q=E.cur
if not q then g.screen=N.S(g.hero)and'place'or'map';return end
local ab=ai()>=q.e
g.header(o(-3449),N.title(N.Cities()[q.c])..o(-3595)..b9())g.bold(16,76,o(-3596),100,19)for e=1,q.n do local j=w(300/q.n);local a=120+(e-1)*j;if e<=q.p then g.ink(a,80,j-5,14)else g.box(a,80,j-5,14)end end
g.bold(424,76,q.p..'/'..q.n,50,19)local c=g.wrap(E.msg or ae(av[q.k][2])..o(-3597),106,444,22,5)+8
if E.away()then
for az,d in ipairs(a1)do
if(not d[10]or d[10]==q.k)and c<560 then
local bz=q.u[az]g.card(8,c,464,58,not bz and not ab and function()E.act(az)end or nil)g.bold(18,c+6,ae(d[1]),440,18)g.text(18,c+31,bz and o(-3598)or d[2]..o(-2120)..d[3]..(d[4]>0 and o(-3599)..d[4]or d[4]<0 and o(-3600)..d[4]or'')..(d[5]>0 and o(-3601)or''),440,16)
c=c+64
end
end
else g.wrap(o(-3602),c,444,24);c=c+80 end
local b=E.grade()g.btn(8,622,464,58,o(-3603)..({o(-3604),o(-3605),o(-3606),o(-3607)})[b],function()
if ab or b>=3 then E.back()else g.confirm(o(-3608),o(-3609),E.back,o(-3610))end
end)g.bottom(g.go('place'))
end
end,
[27]=function(o,bv,bZ,g,N)
return function(cq)local l=g.person
local bq,B,bp,a2=g.EduLaw,g.Politics,g.Biz,g.Jobs
if bq and(bq.prisonDays or 0)>0 then return o(-3724)end
if B and B.mayorCid>0 then return o(-869)..N.title(N.Cities()[B.mayorCid])end
local U,x,by
for X,i in ipairs(bp and bp.firms or{})do if i.illegal then by=true else x=(x or 0)+1;if not U or i.fmt*10+(i.level or 1)>U.fmt*10+(U.level or 1)then U=i end end end
if U then
local cn=U.fmt==9 and o(-3725)or U.fmt>=5 and((U.level or 1)>=3 and o(-3726)or o(-3727))or U.fmt>=3 and o(-3728)or o(-3729)
return cn..(x>1 and o(-3730)..x or'')end
if by then return o(-3731)end
if a2 and a2.current then return a2.current.posTitle or l.jobTitle or''end
if l.traits and l.traits.record and bv.freed then return o(-3732)end
return bv.vetText(l)or bZ.originTitle()end
end}