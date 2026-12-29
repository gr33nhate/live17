return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local bz,y,bi=a.W,a.Town,a.hash
local I={big=false}a.Map=I
local a7,N,M,lG=math.floor,math.max,math.min,math.abs
local function aW(w)return a7(w+0.5)end
local X=a.clamp
local eJ,gf,Do=82,575,319
local iB,iC={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local ac,ge,co={},0,0 zZz.ge0=ge;zZz.co1=co;zZz.ac2=ac;
local lx,h9={fill=true},{fill=true,color=0}local aU={}local wS=2400
local fH,gu,g7,g8=0,eJ,479,gf zZz.fH3=fH;zZz.gu4=gu;zZz.g75=g7;zZz.g86=g8;
local oZ={0,0}local eE,el=oZ,nil zZz.eE7=eE;zZz.el8=el;
local function iw(a2,bd,aZ,az,P,t)zZz.fH3,zZz.gu4,zZz.g75,zZz.g86,zZz.eE7,zZz.el8=a2 or 0,bd or eJ,aZ or 479,az or gf,P or oZ,t
end
local function so(h,m,r,b,lr,t)local al,q5=N(zZz.gu4,m),M(zZz.g86+1,m+b)if al>=q5 then return end
if t then return t:rect(h,al,r,q5-al,lr==0 and h9 or lx)end
if not zZz.el8 then zZz.ac2[#zZz.ac2+1]={h+zZz.eE7[1],al+zZz.eE7[2],r,q5-al,lr};return end
if lr~=3 then
local L,n=N(zZz.fH3,h),M(zZz.g75+1,h+r)if L>=n then return end
h,r=L,n-L
end
for g=1,#zZz.eE7,2 do
zZz.el8:rect(h+zZz.eE7[g],al+zZz.eE7[g+1],r,q5-al,lr==0 and h9 or lr==1 and lx or nil)end
end
function aU.cut(h,m,r,b)so(h,m,r,b,0)end
function aU.ink(h,m,r,b)so(h,m,r,b,1)end
function aU.box(h,m,r,b)so(h,m,r,b,3)end
local aY=zCc(4373);
local function fg(j,l,k)return bi(zZz.co1,j,l)%k+1 end
local function J(j)local o=bz.raw(j);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(j)local o=bz.raw(j);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aC(j)local o=bz.raw(j);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function dA(j)local B,m=bz.xy(j);return m<bz.h//3 and 1 or 2 end
local function Ga()return false end
local bT,pr=bz.side,bz.ekey
local Dm,qL=560,56
local e9=Dm zZz.e99=e9;
local function qs(t,ao)local B,a6=t:polyline(ao)if a6=='limit_exceeded'then error(a6,0)end
end
local function oF(ao,t)if#ao<4 then return end
if t then return qs(t,ao)end
local ay,w=0,0
for p=1,#zZz.eE7,2 do
local i,e=zZz.eE7[p]-ay,zZz.eE7[p+1]-w
if i~=0 or e~=0 then for g=1,#ao,2 do ao[g],ao[g+1]=ao[g]+i,ao[g+1]+e end end
ay,w=zZz.eE7[p],zZz.eE7[p+1]if zZz.el8 then qs(zZz.el8,ao)end
end
if zZz.el8 then return end
zZz.ge0=zZz.ge0+1
zZz.ac2[#zZz.ac2+1]=a.Iso.pack(ao)end
local function ef(h,m,r,b)zZz.ge0=zZz.ge0+1;aU.ink(h,m,r,b)end
local function yk(aZ,az,dp,dq)if aZ>=zZz.fH3 and dp>=zZz.fH3 and aZ<=zZz.g75 and dp<=zZz.g75 and az>=zZz.gu4 and dq>=zZz.gu4 and az<=zZz.g86 and dq<=zZz.g86 then
return a7(aZ+0.5),a7(az+0.5),a7(dp+0.5),a7(dq+0.5)end
local et,jO,bY,b5=0,1,dp-aZ,dq-az
for l=1,4 do
local f=l==1 and-bY or l==2 and bY or l==3 and-b5 or b5
local p=l==1 and aZ-zZz.fH3 or l==2 and zZz.g75-aZ or l==3 and az-zZz.gu4 or zZz.g86-az
if f==0 then if p<0 then return nil end
else
local n=p/f
if f<0 then if n>jO then return nil elseif n>et then et=n end
else if n<et then return nil elseif n<jO then jO=n end end
end
end
return aW(aZ+et*bY),aW(az+et*b5),aW(aZ+jO*bY),aW(az+jO*b5)
end
local function b_(ao,t)for j=2,#ao,2 do
if ao[j]<zZz.gu4 or ao[j]>zZz.g86 or ao[j-1]<zZz.fH3 or ao[j-1]>zZz.g75 then
local dy={}for C=1,#ao-3,2 do
local h,m,ay,w=yk(ao[C],ao[C+1],ao[C+2],ao[C+3])if h then
if#dy==0 or h~=dy[#dy-1]or m~=dy[#dy]then
oF(dy,t)
dy={h,m}end
dy[#dy+1],dy[#dy+2]=ay,w
end
end
oF(dy,t)return
end
end
oF(ao,t)end
local qk,lq,si={},nil,false zZz.qk10=qk;zZz.lq11=lq;zZz.si12=si;
local function ip(ab,h,m,a0,...)local l=zZz.el8 and not zZz.si12 and zZz.qk10[ab]if not l then return a0(...)end
local L,c=h-l[5],m-l[6]
local n,e=L+l[3],c+l[4]if L>zZz.g75 or c>zZz.g86 or n<=zZz.fH3 or e<=zZz.gu4 then return end
local D=l[7]if L<zZz.fH3 or c<zZz.gu4 or n>zZz.g75+1 or e>zZz.g86+1 then
local lZ,oG=N(L,zZz.fH3),N(c,zZz.gu4)D={src={x=l[1]+lZ-L,y=l[2]+oG-c,w=M(n,zZz.g75+1)-lZ,h=M(e,zZz.g86+1)-oG}}L,c=lZ,oG
end
for g=1,#zZz.eE7,2 do zZz.el8:image(l[8],L+zZz.eE7[g],c+zZz.eE7[g+1],D)end
end
local function l3()return{id={},pos={},head={},dest={},prev={}}end
local function hJ(c_,i,e)local g=#c_.dest+1
c_.dest[g],c_.prev[g],c_.head[i]=e,c_.head[i],g
end
local function Cw(c_,h,m)local K=(h+64)*4096+m+64
local w=c_.id[K]if not w then w=#c_.pos+1;c_.id[K],c_.pos[w],c_.head[w]=w,K,0 end
return w
end
local function hZ(c_,aZ,az,dp,dq)aZ,az,dp,dq=yk(aZ,az,dp,dq)if not aZ or(aZ==dp and az==dq)then return end
local i,e=Cw(c_,aZ,az),Cw(c_,dp,dq)local g=c_.head[i]while g~=0 do
if c_.dest[g]==e then return end
g=c_.prev[g]end
hJ(c_,i,e);hJ(c_,e,i)
end
local function AO(c_,ao)for g=1,#ao-3,2 do hZ(c_,ao[g],ao[g+1],ao[g+2],ao[g+3])end end
local function lP(c_)local F,dt,k2,eC={},c_.head,c_.dest,c_.prev
local function cR(w)if#F>=qL*2 then
local h,m=F[#F-1],F[#F]
oF(F);F={h,m}end
local iy=c_.pos[w]F[#F+1]=iy//4096-64;F[#F+1]=iy%4096-64
end
local function eu(w)local g=dt[w]if g==0 then return end
local r=k2[g]dt[w]=eC[g]local al=dt[r]g=al
while k2[g]~=w do g=eC[g]end
k2[g],dt[r]=k2[al],eC[al]
return r
end
local function qw(l)local q={l}F={};cR(l)while#q>0 do
local w=q[#q]local r=eu(w)if r then q[#q+1]=r;cR(r)else
local g=#q-1
while g>0 and dt[q[g]]==0 do g=g-1 end
if g==0 then break end
if#q-g<=24 then for C=#q-1,g,-1 do cR(q[C])end
else oF(F);F={};cR(q[g])end
for C=#q,g+1,-1 do q[C]=nil end
end
end
oF(F);F={}end
for w=1,#c_.pos do if dt[w]~=0 and eC[dt[w]]==0 then qw(w)end end
for w=1,#c_.pos do while dt[w]~=0 do qw(w)end end
end
local function p_()return{id={},x={},y={},nb={},n=0}end
local function A8(n,h,m)
h,m=aW(h),aW(m)local K=(h+2048)*8192+m+2048
local w=n.id[K]if not w then w=n.n+1;n.n=w;n.id[K]=w;n.x[w],n.y[w],n.nb[w]=h,m,{}end
return w
end
local function sm(n,aZ,az,dp,dq)local i,e=A8(n,aZ,az),A8(n,dp,dq)if i==e then return end
local gF=n.nb[i]for g=1,#gF do if gF[g]==e then return end end
gF[#gF+1]=e;n.nb[e][#n.nb[e]+1]=i
end
local function ss(n,cR,wy,ht)ht=ht or 3
for w=1,n.n do
local cc,h,m=n.nb[w],n.x[w],n.y[w]if#cc==2 then
local ce,cf=(h+n.x[cc[1]])/2,(m+n.y[cc[1]])/2
local bb,a_=(h+n.x[cc[2]])/2,(m+n.y[cc[2]])/2
local hm,gD=ce,cf
for g=1,ht do
local c=g/ht
local bF=(1-c)*(1-c)*ce+2*c*(1-c)*h+c*c*bb
local bg=(1-c)*(1-c)*cf+2*c*(1-c)*m+c*c*a_
if g<ht and wy>0 then
local b=(h*31+m*17+g*53)%7-3
bF,bg=bF+b*wy/3,bg+((b*5)%7-3)*wy/3
end
cR(hm,gD,bF,bg);hm,gD=bF,bg
end
else
for g=1,#cc do cR((h+n.x[cc[g]])/2,(m+n.y[cc[g]])/2,h,m)end
end
end
end
local q4=zCc(5971);
local function y0(ao,h,m,b)local r=aW(b*0.42)local k=#ao
local function f(i,e)ao[k+1],ao[k+2]=i,e;k=k+2 end
f(h-r,m-3);f(h-aW(r*0.35),m-3-a7(b/3));f(h-aW(r*0.72),m-3-a7(b/3))f(h-aW(r*0.2),m-3-a7(b*0.66));f(h-aW(r*0.45),m-3-a7(b*0.66));f(h,m-3-b)
local cq=false
for bu=2,b,2 do
local bU=bu<=b/3 and bu/(b/3)*0.45 or bu<=b*0.67 and 0.2+(bu-b/3)/(b/3)*0.52 or 0.35+(bu-b*0.67)/(b/3)*0.65
local i,e=h,h+aW(r*bU)if cq then i,e=e,i end
cq=not cq
f(i,m-3-b+bu);f(e,m-3-b+bu)end
f(h,m-3);f(h,m)end
local function Au(ao,h,m,l)
local k=#ao
local function f(i,e)ao[k+1],ao[k+2]=h+aW(i*l),m+aW(e*l);k=k+2 end
f(-1,0);f(-1,-5);f(-5,-5);f(-7,-8);f(-5,-11);f(-5,-14);f(-1,-16);f(3,-15);f(6,-12);f(7,-8);f(5,-5);f(1,-5)f(5,-6);f(6,-8);f(1,-7);f(6,-10);f(5,-12);f(1,-10);f(1,0)
end
local lt zZz.lt13=lt;
local v2=zCc(2852);
local function by(h,m,b,p1,Ge)if zZz.el8 and zZz.lq11 and not zZz.si12 then return ip((p1 and'o'or'f')..b,h,m,v2,h,m,b,p1)end
if p1 then Au(zZz.lt13,h,m,b/15)else y0(zZz.lt13,h,m,b)end
if not Ge then
b_(zZz.lt13)for j=#zZz.lt13,1,-1 do zZz.lt13[j]=nil end
end
end
local function oM(P)local n9=false
if zZz.el8 and zZz.lq11 then
local db
for B,c in ipairs(P)do
by(c[1],c[2],c[3],c[4])
n9=db and not n9 and not(c[4]and db[4])and lG(c[1]-db[1])<=24 and lG(c[2]-db[2])<=5
if n9 then b_({db[1],db[2],c[1]-(c[4]and 1 or aW(c[3]*0.42)),c[2]-(c[4]and 0 or 3)})end
db=c
end
return
end
for g,c in ipairs(P)do
local k=P[g+1]
n9=not n9 and k and not(c[4]and k[4])and lG(k[1]-c[1])<=24 and lG(k[2]-c[2])<=5
by(c[1],c[2],c[3],c[4],n9)end
end
local k9=zCc(2853);
local function Z(h,m,ao)local F={}for g=1,#ao,2 do F[g]=h+ao[g];F[g+1]=m+ao[g+1]end
b_(F)end
local Am=zCc(2854);
local function kk(h,m,r,b)ip('h'..r..'_'..b,h,m,Am,h,m,r,b)end
local cx={}cx.house=zCc(2855);
local xp=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function we(t,v,h,m)local function hR(e)return e-(e>92 and 41 or 40)end
for g=1,#v[4],4 do
local f,p,r,b=v[4]:byte(g,g+3)local L=h+hR(f)-v[1]local n=M(zZz.g75+1,L+hR(r));L=N(zZz.fH3,L)if n>L then so(L,m+hR(p)-v[2],n-L,hR(b),0,t)end
end
for r in v[3]:gmatch('%S+')do
local c={r:byte(1,-1)}for g=1,#c,2 do c[g],c[g+1]=hR(c[g])-v[1]+h,hR(c[g+1])-v[2]+m end
b_(c,t)end
end
local xZ=zCc(2856);
local function pC(h,m)if zZz.el8 then return b_(xZ(h,m))end
if m>=zZz.gu4+5 and m<=zZz.g86-2 then
zZz.ac2[#zZz.ac2+1]=(h+zZz.eE7[1])*1024+m+zZz.eE7[2]zZz.ge0=zZz.ge0+1
end
end
local Fm=zCc(4374);
local p7=zCc(2857);
local lR=zCc(2858);
local function yX(h,m)cx.house(h,m,10,6,5)end
local Fn=zCc(2859);
local zw=zCc(2860);
local function mX(ao,D)local F={}for g=1,#ao do
local i,e=ao[N(1,g-1)],ao[M(#ao,g+1)]local nf,ng=e[1]-i[1],e[2]-i[2]local dn=N(0.1,(nf*nf+ng*ng)^0.5)F[#F+1]=ao[g][1]-ng/dn*D;F[#F+1]=ao[g][2]+nf/dn*D
end
return F
end
local I1=zCc(2861);
local DA=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function I.pic(t,ab,h,m)local v=DA:get(ab)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local lr=r:byte(1)local c={r:byte(lr<40 and 2 or 1,-1)}for p=1,#c,2 do
local i,e=c[p],c[p+1]c[p],c[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if lr<40 then t:polygon(c,lr==33 and lx or h9)else t:polyline(c)end
end
end
local function I_(c,j,pi)local bL,n=y.pop(c),fg(j,77,6)local sh=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
if not pi then return bL>=1500 and't'..(n%2+1)or'v'..(n%3+1)end
if bL<200 then return'v'..(n%3+1)end
if bL<1200 then return sh and't3'or't'..(n%2+1)end
if c.id==1 then return'c4'end
return sh and n>2 and'c3'or'c'..(n%2+1)end
local z8=zCc(4375);
local function uj(t,f)
local h,m=f[1]+14,f[2]+12
t:circle(h,m,12,h9)t:circle(h,m,10,lx)t:polygon({h-8,m+5,h+8,m+5,h,m+17},lx)t:circle(h,m-3,3,h9)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},h9)end
local wb=zCc(4376);
local function wc(c,j,ga,fK)local pi=c.cells[1]==j
if ga==0 or ga==1 and pi or j==fK then return I_(c,j,pi)end
return pi and'mc'or'mt'
end
local function Fp(h,m,hH,ab)if zZz.el8 then return ip('t_'..ab,h,m,function()we(nil,wb(hH,ab)[1],h,m)end)end
local v=wb(hH,ab)zZz.ac2[#zZz.ac2+1]={h+zZz.eE7[1],m+zZz.eE7[2],v[1],0,5}zZz.ge0=zZz.ge0+v[2]end
local dr zZz.dr14=dr;
local function FN(cV)
local bo,bC=bz.xy(cV)return X(bo*80+bC%2*40,200,bz.w*80-240),X(bC,3,bz.h-4)end
local function mz(cV)local dc,bC=FN(cV)return dc-240,bC*69-(Do-eJ)end
local function zx(j)local i,e=bz.xy(j)return i*80+e%2*40,e*69
end
local jM,kD={},{} zZz.jM15=jM;zZz.kD16=kD;
local Y=setmetatable({},{__mode='v'})local function v_(j)local w,dC,gF=0,J(j)==nil,bz.nat(j)for v=1,6 do
local C=bT(j,v)if C then
if dC~=(J(C)==nil)then w=w|1<<v-1 end
if bz.river(j,C)then w=w|1<<v+5 end
local cc=bz.nat(C)if gF~=cc and gF>0 and cc>0 then w=w|1<<v+11 end
end
end
zZz.jM15[j]=w
return w
end
local function ws(j,eq)local w=0
for v=1,6 do
local C=bT(j,v)local K=C and pr(j,C)if K then
if eq.road[K]then w=w|1<<v-1 end
if eq.rail[K]then w=w|1<<v+5 end
end
end
zZz.kD16[j]=w
return w
end
local yI=zCc(2862);
local function p3(j,dE,dJ)
local i,e=bz.xy(j)return 10.001+(i+0.25+e%2*0.5)*dE,110.001+(e+0.5)*dJ
end
function I.spot(j,bv,cV)if bv then local h,m=p3(j,460/bz.w,452/bz.h);return aW(h),aW(m)end
local dc,dx=mz(cV)local h,m=zx(j)return h-dc,m-dx+eJ
end
local lh=zCc(2863);
local yJ=zCc(2864);
local vP=zCc(4377);
local mM zZz.mM17=mM;
I.quick=false
I.on={true,true,true,true}
local function jS()local d0=0
for g=1,4 do if not I.on[g]then d0=d0|(1<<(g-1))end end
return I.plain and d0|32 or d0
end
local Bp=zCc(4368);
I.toggle=zCc(4369);
a.on('load',zCc(5972))a.on('begin',Bp)local function kp()local p=I.shot
if p then return p.big,p.center,p.sel end
return I.big,I.center,I.sel,I.pin,I.trace
end
local function hN()local q=a.st
I.center=I.center or q.towns[q.hero.town].cells[1]I.pin=I.pin or q.towns[q.hero.town].cells[1]local jH=a.Raster.able()and not I.quick and not I.layered()local bv,cV,B,fK=kp()
return table.concat({jH and'r'or zZz.e99,jS(),bv and 1 or 0,cV,fK or I.shot.from,I.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':'),jH
end
local cu
local cp zZz.cp18=cp;
local function fy()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local em=zCc(4378);
local pd=zCc(4379);
local hT=zCc(4380);
local o1={{24,24,12,21,'f%d',{11,12,13,14,15,16,17},function(b,h,m)v2(h,m,b)end},{24,24,12,21,'o%d',{11,12,13,14,15,16,17},function(b,h,m)v2(h,m,b,true)end},{48,28,24,18,'h%s',{'22_13','19_12','18_12','18_11','15_10','13_9','13_8'},zCc(2865)},{100,76,48,36,'p%d',{1,2},function(g,h,m)lR(g==1,h,m)end},{32,24,6,20,'%s',{'farm'},function(B,h,m)yX(h,m)end},{100,92,50,46,'m%s',{'01','02','03','04','11','12','13','14','21','22','23','24','b1','b2','b3','b4'},zCc(2866)},{100,96,50,50,'t_%s',{'v1','v2','v3','t1','t2','t3','c1','c2','c3','c4'},function(g,h,m)we(nil,xp:get(g,true),h,m)end}}local ts,DW,oV=494,765,397
do
local sg={{1,400,oV,3},{1,400,oV+72,3},{1,400,oV+144,1},{2,200,ts+192,2},{1,400,oV+340,1},{1,0,oV,4},{2,0,ts,4}}for k,p in ipairs(o1)do
local Z=sg[k]p.at,p.layer={},Z[1]for g=1,#p[6]do p.at[g]=(Z[3]+(g-1)//Z[4]*p[2])*1024+Z[2]+(g-1)%Z[4]*p[1]end
end
end
local kG,jV,iz,h8=40,23,20,33
local jW=iz//2
local iD,mq=-40,-30
local fD,d5,vk zZz.d519=d5;zZz.fD20=fD;
local ug,uh=0,0
function I.layered()if vk or I.plain or not(ctx and ctx.layers and ctx.layers.create)then return false end
if(ctx.api and ctx.api.minor or 0)<13 then return false end
if zZz.fD20 then return true end
local W,i,a6=pcall(function()return a.Fit.layer(jW*kG,h8*jV)end)local nH
if W and i then W,nH,a6=pcall(function()return a.Fit.layer(jW*kG,h8*jV)end)end
local e
if W and i and nH then W,e,a6=pcall(function()return a.Fit.layer(480,ts+288)end)end
if W and i and nH and e then
zZz.fD20,zZz.d519={i,nH,have={},whole={}},{img=e}local ec,o=pcall(function()return a.Fit.layer(480,DW)end)zZz.lq11=ec and o or nil
return true
end
if i then pcall(function()i:release()end)end
if nH then pcall(function()nH:release()end)end
vk=true
if a.Log and a.Log.note then a.Log.note('map: no layers: '..tostring(W and a6 or i))end
return false
end
local BC,BB
local function Go()local q=a.st
if Y.sig~=q or BC~=q.day then
local w=0
for B,c in ipairs(q.towns)do
local bL=y.pop(c)
local sh=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
w=(w*31+(bL>=1500 and 4 or bL>=1200 and 3 or bL>=200 and 2 or 1)*512+(sh and 256 or 0)+#c.cells*8+bz.natOf(c))%1000003
end
BC,Y.sig,BB=q.day,q,w
end
return q.seed..':'..(q.sz or 0)..':'..(jS()&14)..':'..BB
end
local fL,dg
local function gw(ab,...)local n,a6=fL[ab](fL,...)if a6=='limit_exceeded'and dg>0 then coroutine.yield();n,a6=fL[ab](fL,...)end
if a6 then error('layer '..ab..': '..tostring(a6),0)end
dg=dg+1
return n
end
local ys={}
for B,ab in ipairs({'rect','polyline','polygon','image'})do ys[ab]=function(B,...)return gw(ab,...)end end
local function r6(ee,a0,...)fy()local b4,eK=zZz.ac2,{...}local pg=coroutine.create(function()zZz.co1=a.st.seed;a0(ys,table.unpack(eK))end)
local W,a6,aR
repeat
W,a6,aR=pcall(function()return ee:draw(function(t)fL,dg=t,0
local ec,u=coroutine.resume(pg)if not ec then error(u,0)end
end)end)until not W or aR or coroutine.status(pg)=='dead'fL=nil
iw()zZz.ac2,zZz.dr14,zZz.lt13,zZz.ge0=b4,nil,nil,0
if not W then error(a6,0)end
if aR then error('layer: '..tostring(aR),0)end
end
local b9 zZz.b921=b9;
local m0=zCc(2867);
local function ju()local K,eq=Go(),bz.net()if zZz.fD20.key~=K or Y.net~=eq then zZz.fD20.key,Y.net,zZz.fD20.have,zZz.fD20.whole,zZz.d519.key,zZz.d519.done=K,eq,{},{},nil,nil end
end
local ck
ck=zCc(2868);
local function d1(a2,bd,aZ,az,r,b)local cL,fj=zZz.fD20.have,zZz.fD20.whole
local ab=(bd*256+a2)*256+(aZ-a2)if fj[ab]==cL then return end
for m=bd,az do
local aO,z=m%h8*iz+1,m*256
for h=a2,aZ do if cL[aO+h%iz]~=z+h then
local n,e=h,m
while n<aZ and n-h+1<r and cL[aO+(n+1)%iz]~=z+n+1 do n=n+1 end
while e<az and e-m+1<b do
local I8,EC=(e+1)%h8*iz+1,(e+1)*256
for g=h,n do if cL[I8+g%iz]==EC+g then return h,m,n,e end end
e=e+1
end
return h,m,n,e
end end
end
fj[ab]=cL
end
local function bx(cV)local dc,dx=mz(cV)local h,m=(dc-iD)//kG,(dx-mq)//jV
return h,m,h+11,m+(gf-eJ)//jV
end
local yK=zCc(2869);
local function Gq(mv)ju()local bv,cV=kp()if bv then
if zZz.d519.key~=zZz.fD20.key then return function()yK(not mv)end,'now'end
if I.shot then return end
end
local a2,bd,aZ,az=bx(cV)if not bv and d1(a2,bd,aZ,az,iz,h8)then
return function()if mv then return ck(d1(a2,bd,aZ,az,6,6))end
for B=1,9 do
local i,e,o,v=d1(a2,bd,aZ,az,iz,h8)if not i then return end
ck(i,e,o,v)end
end,'now'
end
if I.shot then return end
local ay=ug<0 and a2-7 or ug>0 and a2-1 or a2-4
local w=uh<0 and bd-9 or uh>0 and bd-2 or bd-5
ay=X(ay,0,N(0,bz.w*2+1-iz))w=X(w,0,N(0,bz.h*3+1-h8))local i,e,o,v=d1(ay,w,M(ay+iz-1,bz.w*2),M(w+h8-1,bz.h*3),8,6)if i then return function()ck(i,e,o,v)end,'spare'end
if zZz.d519.key~=zZz.fD20.key then return function()yK()end,'spare'end
end
local kq=zCc(2870);
local function oB(t)local bv,cV,B,fK,f3=kp()local b=gf-eJ+1
if bv then
if zZz.d519.key~=zZz.fD20.key then return false end
t:image(zZz.d519.img,0,eJ,{src={x=0,y=0,w=480,h=gf-eJ+1}})else
if d1(bx(cV))then return false end
local dc,dx=mz(cV)local h,m,dV,gA=0,0,jW*kG,h8*jV
while m<b do
local gD=(dx-mq+m)%gA
local fr=M(gA-gD,b-m)
h=0
while h<480 do
local f9,hm=(dc-iD+h)//dV,(dc-iD+h)%dV
local r=M(dV-hm,480-h)t:image(zZz.fD20[f9%2+1],h,eJ+m,{src={x=hm,y=gD,w=r,h=fr}})h=h+r
end
m=m+fr
end
end
kq(t,bv,cV,fK,f3)return true
end
function I.try(d_,...)local W,a6=pcall(d_,...)
if W then return true end
if a.short(a6)then error(a6,0)end
if a.Log and a.Log.note then a.Log.note('map: layers are off: '..tostring(a6))end
I.drop();vk=true
end
function I.board()if I.layered()then return zZz.lq11 end end
function I.paint(a0)return I.try(r6,zZz.lq11,a0)end
function I.next(mv)local q=a.st
if not(q and q.hero)then return end
if not I.quick and I.layered()then
hN()local d_,hi=Gq(mv)if not d_ then return end
return function()I.try(d_)end,hi
end
local K,jH=hN()if K==zZz.mM17 then return end
if zZz.cp18 and zZz.cp18[1]==K then return zZz.cp18[7]and hT or pd end
zZz.cp18=nil
return function()em(K,jH)end
end
function I.ready()for B=1,5 do local x,hi=I.next();if not x or hi=='spare'then return end;x()end
end
function I.forget()zZz.lt13,zZz.cp18,cu=nil,nil,nil
if I.img then a.Raster.drop(I.img)end
zZz.mM17,I.rec,I.cells,I.img,I.view,zZz.ac2,zZz.dr14=nil,nil,nil,nil,nil,{},nil
end
I.drop=zCc(5973);
function I.leave()if I.img then zZz.cp18=nil else I.forget()end
end
local An=zCc(4381);
function I.held()return An()~=nil end
function I.redo()if zZz.fD20 then zZz.fD20.key=nil end end
function I.able()return I.layered()or a.Raster.able()end
local mV,mW=0,0
local function Bu(t)local bv,B,dS=kp()if not dS then return end
if bv then
local h,m=I.spot(dS,true)t:rect(h-8,m-8,17,17)local z=bz.owner(dS)if z and I.on[1]then
local ab=y.name(a.st.towns[z])
local r=a.U.width(ab,14)+6
local bb,a_=X(h-r//2,2,478-r),M(m+8,gf-16)t:rect(bb,a_,r,17,h9);t:text(bb+3,a_,ab,{font=a.U.font(14)})end
return
end
local h,m=I.spot(dS,false,cu)if h<0 or h>480 or m<107 or m>600 then return end
for HJ=94,84,-5 do
local p,ao=HJ/100,{}
for v=1,7 do local u=(v-1)%6+1;ao[#ao+1]=aW(h+iB[u]*p);ao[#ao+1]=aW(m+iC[u]*p)end
b_(ao,t)end
end
local function sa(t)mV,mW=0,0
local K,jH=hN()local B,cV=kp()if not I.quick and I.layered()then
cu=cV
ju()if oB(t)then Bu(t)end
return
end
if not jH then I.ready()end
cu=cV
if not jH then
elseif K~=zZz.mM17 then
local bY,b5=An()if not bY then return end
mV,mW=bY,b5
if bY==0 and b5==0 then cu=I.view[2]end
end
if mV==0 and mW==0 then
if I.img then t:image(I.img,0,eJ)end
vP(t,I.rec)
else
local r,b=480-lG(mV),gf-eJ+1-lG(mW)t:image(I.img,N(0,mV),eJ+N(0,mW),{src={x=N(0,-mV),y=N(0,-mW),w=r,h=b}})for B,f in ipairs(I.rec)do
local h,m=f[1]+mV,f[2]+mW
local dV=f[5]==4 and f[3]or a.U.width(f[3],f[4])if h>=0 and h+dV<=480 and m>=eJ and m<=gf-30 then
if f[5]==4 then uj(t,{h,m})else t:text(h,m,f[3],{font=a.U.font(f[4])})end
end
end
end
Bu(t)end
local sp=false
I.limits=0
I.budget=zCc(5974);
function I.draw(t)local W,a6=pcall(sa,t)if W then sp=false;return end
if a6=='limit_exceeded'then
I.limits=I.limits+1
local b4=zZz.e99
zZz.e99=N(200,zZz.e99*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..b4..' -> '..zZz.e99)end
if zZz.e99<b4 then a.U.redraw()end
return
end
local IL=I.rec~=nil
I.forget()a.collect()local Hj=type(a6)=='string'and(a6:find('not enough memory',1,true)or a6:find('out of memory',1,true))if sp or not Hj then sp=false;error(a6,0)end
if IL then sp=true;a.U.redraw()else sa(t)end
end
function I.hexAt(h,m)
local am,c8
if I.big and(zZz.mM17 or zZz.d519)then
local dE,dJ=460/bz.w,452/bz.h
for j=1,bz.w*bz.h do
local bF,bg=p3(j,dE,dJ)local v=(aW(bF)-h)^2+(aW(bg)-m)^2
if not c8 or v<c8 then am,c8=j,v end
end
if c8 and c8<=20*20 then return am end
return
end
if not cu then return end
for j=1,bz.w*bz.h do
local bF,bg=I.spot(j,false,cu)local v=(bF-h)^2+(bg-m)^2
if not c8 or v<c8 then am,c8=j,v end
end
if am and c8<=48*48 then return am end
end
function I.swipe(ay,w)if I.big then return end
if math.abs(ay)>=math.abs(w)and math.abs(ay)<40 then ay=ay<0 and-80 or 80 end
I.move(-aW(ay/80),-aW(w/69))end
function I.move(bY,b5)local h,m=bz.xy(I.center)ug,uh=bY,b5
I.center=bz.idx(X(h+bY,2,bz.w-3),X(m+b5,3,bz.h-4))end

Sim.coldEnv[2836]=function()return AO,Am,Au,Fn,Fp,G,Ga,I,I1,J,M,N,X,Y,Z,a,a7,aC,aU,aW,aY,bT,b_,bi,by,bz,ck,dA,eJ,ef,fg,gf,h8,h9,hZ,iB,iC,iD,ip,iw,iz,jV,jW,k9,kG,kk,l3,lP,lR,lh,lx,m0,mX,mq,o1,oM,oZ,p3,p7,pC,p_,pr,q4,qL,r6,sm,ss,uj,v_,wS,wb,wc,ws,y,y0,yI,yJ,yX,z8,zw,zx,zZz end
Sim.coldEnv[4372]=function()return Bp,Fm,I,X,a,eJ,fy,gf,h9,iw,jS,kp,lG,lx,mz,qs,uj,vP,wS,we,xZ,xp,yI,yJ,zZz end
Sim.coldEnv[5908]=function()return I,aW,b_,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aN={}a.Raster=aN
local J,hD=480,15
local mo=1<<31
local ns='>'..string.rep('I4',hD)local tj=0xFFFFFFFF
function aN.able()return ctx and not aN.broken and ctx.image and ctx.image.decode and true or false
end
aN.new=zCc(4382);
local iW=zCc(4383);
local zS=zCc(4384);
aN.bmp=zCc(4385);
aN.show=zCc(4386);
aN.drop=zCc(4387);
aN.decode=zCc(4388);

Sim.coldEnv[4373]=function()return J,a,aN,hD,iW,mo,ns,tj,zS end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aa=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local au=s.screens
local function jQ(i,j,h,aF,ap)local F={}aF=aF or i.mins
ap=ap or V.costOf(i,E.town(),j or 0)if V.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(V.start(i))end
if aF>0 then F[#F+1]=a.span(aF)end
if ap>0 then F[#F+1]=a.money(ap)end
return#F>0 and table.concat(F,' · ')or nil
end
local function fa(i,j,h,aY,fv,eW)if type(i)=='string'then i=V.by[i]end
local an=V.can(i,j,h)local function dy()local W=V.run(i,j,h)
if W and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif W then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif eW then eW()end
end
end
local cW=i.sure and function()s.ask(a.T(i.name)..'?',fv or jQ(i,j,h)or'',d(-792),dy)end or dy
return{'b',aY or a.T(i.name),cW,fv or jQ(i,j,h),an}end
s.action=fa
s.moneyRow=zCc(3331);
local Aw=zCc(5187);
local Gl=zCc(3379);
local hT=zCc(5394);
local IP=zCc(5975);
au.start=zCc(5395)
au.gen=zCc(3850)
au.cat=zCc(3380)
au.ask=zCc(3134)
au.home=zCc(4102)
local I,cx=a.Map,a.TownArt
local nx={s={'0D7','0D7'},l={'0D8','0D8'},p={'0D9','0D9'},a={'0DA','0DA'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}local function gg(t,m,b)s.round(8,m,464,b,10,2)end
local function aS(t,h,m,r,b,aY,a0,hh)s.btn(h,m,r,b,aY,a0,hh)end
au.layers=zCc(4366)
s.mapAt=zCc(5976);
au.spots=zCc(5392)
au.map=zCc(2871)
local dS,hz,p5 zZz.hz0=hz;zZz.p51=p5;zZz.dS2=dS;
local function Bg()zZz.dS2,zZz.hz0,zZz.p51=nil,1,nil end
a.on('begin',Bg)a.on('load',Bg)local function BV(c)if zZz.p51~=c.id or not c.cells[zZz.hz0]then zZz.dS2,zZz.hz0,zZz.p51=nil,1,c.id end
end
s.openWard=zCc(3073);
local Dr={townhall=1,station=1,hospital=1,market=1,church=1}local CU={[0]={'0Dh','0Dh'},{'0Di','0Di'},{'0Dj','0Dj'},{'0Dj','0Dj'},{'0Dk','0Dk'},{'0Dk','0Dk'},
{'0Dl','0Dl'},{'0Dl','0Dl'},{'0Dm','0Dm'},{'0Dm','0Dm'},{'0Dn','0Dn'}}local t1=zCc(5188);
local DI=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local H5=zCc(5383);
local AM=zCc(5189);
au.place=zCc(3074)
local mv=zCc(2872);
s.heavy.start=zCc(5977)
s.heavy.hero=zCc(5978)
s.heavy.map=function()
if not I.able()then return end
local bM,hi=I.next()if bM then return bM,d(-942),hi or I.held()end
return mv()end
s.heavy.place=function()local c=E.town()BV(c)if cx.stale(c,zZz.hz0)then
return function()while not cx.step(c,zZz.hz0)and cx.quick()do end end,d(-941),cx.quick()and'now'or nil
end
end
local ua=zCc(5190);
au.spot=zCc(5191)
local wL={{'home',{'0Ee','0Ee'}},{'prod',{'0F0','0F0'}},{'trade',{'043','043'}},{'fun',{'0F1','0F1'}},{'care',{'0F2','0F2'}},{'civic',{'0F3','0F3'}},{'idle',{'0F4','0F4'}},{'land',{'0F5','0F5'}}}
local function ye(c,j)local g,f=y.at(c,j)if not g then return'land'end
if y.stageOf(f)==2 then return'idle'end
return g.cat
end
au.city=zCc(3385)
au.list=zCc(4389)
local mH=1
a.on('begin',function()mH=1 end)a.on('load',function()mH=1 end)au.hero=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(b)..', '..E.age(),24)local ql=not b.home and d(-977)or b.home.town~=b.town and d(-978)
or b.home.own and d(-979)or b.home.kin and(a.People.withSister()and d(-16493)or d(-980))or b.home.flat and d(-981)or d(-982)if b.job then ql=ql..' · '..a.money(a.Work.weekPay(b,b.job))..d(-983)
elseif b.mayor and q.civ and q.civ.of then ql=ql..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-983)end
s.text(h,m+38,s.wrap(ql,18,380)[1]or'',18)if b.look and a.Face then
a.Face.draw(t,404,m-2,0.62,b.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local b2={d(-984),d(-985),d(-986),d(-987)}for g=1,4 do
local bb=8+(g-1)*117
s.btn(bb,m,113,40,b2[g],function()mH=g;s.page=1 end,false,mH==g)
end
end}}if mH==2 then
e[#e+1]={'r',d(-988),a.cap(a.T(ag.edu[b.edu+1]))}e[#e+1]={'bar',d(-989),b.skill}e[#e+1]={'gap',8}for j=1,6 do
e[#e+1]={'bar',a.T(E.STATS[j][1]),(b.stats and b.stats[j]or 4)*10,b.stats and b.stats[j]or 4}
e[#e+1]={'s',a.T(E.STATS[j][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-990),s.link('rpg')}e[#e+1]={'b',d(-991),s.link('face')}return e
elseif mH==3 and au.family then
local x=au.family()for g=2,#x do e[#e+1]=x[g]end
return e
elseif mH==4 then
local x=au.fate()e[#e+1]={'b',d(-992),s.link('deeds')}for g=3,#x do e[#e+1]=x[g]end
if#x<3 then e[#e+1]={'t',d(-993)}end
return e
end
a.Dashboard.rows(e,b,c)return e
end
local CV={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local ta={{'0FY','0FY'},{'0FZ','0FZ'},{'0Fa','0Fa'},{'0Fb','0Fb'},{'0Fc','0Fc'}}
au.deals=function(cJ)local e={{'h',d(-770)}}local n3={{'g',{d(-932),s.link('work')}},{'g',{d(-812),s.link('home')},{d(-999),s.link('people')}},{'g'},{'g',{d(-963),s.link('city')}},{'g'}}
for B,o in ipairs(V.CATS)do local t=n3[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for B,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=n3[CV[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cw=type(cJ)=='number'and n3[cJ]
if cw then e[1]={'h',a.T(ta[cJ])};e[#e+1]=cw
else
e[#e+1]={'s',a.T(ta[1])};e[#e+1]=n3[1]local aO={'g'}for k=2,#n3 do if#n3[k]>1 then aO[#aO+1]={a.T(ta[k]),function()s.go('deals',k)end}end end
e[#e+1]={'s',d(-1000)};e[#e+1]=aO
end
local b=a.st.hero
local bm=E.rumour(E.town())if not cJ and not E.post(b)and bm then e[#e+1]={'s',a.F(d(-1001),y.name(bm))}end
return e
end
au.dead=zCc(5979)
au.flat=zCc(3646)

Sim.coldEnv[2838]=function()return E,I,J,a,aS,cx,d,gg,nx,s,y,zZz end
Sim.coldEnv[3094]=function()return AM,BV,Dr,E,J,a,aS,cx,d,gg,s,y,zZz end
Sim.coldEnv[3350]=function()return E,Gl,J,V,a,d,fa,s,wL,y,ye end
Sim.coldEnv[3606]=function()return V,a,d,s,y end
Sim.coldEnv[3862]=function()return a,d end
Sim.coldEnv[4118]=function()return E,V,a,aa,ag,au,d,fa,s,y end
Sim.coldEnv[4374]=function()return E,I,a,d,s,wL,y,ye end
Sim.coldEnv[5142]=function()return AM,Aw,CU,E,H5,V,a,ag,d,fa,s,t1,ua,y end
Sim.coldEnv[5398]=function()return DI,E,IP,a,aa,au,d,hT,s,y end
Sim.coldEnv[5910]=function()return E,I,a,ag,d,mv,s,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,dL,aa=a.L,a.U,a.Hero,a.Face,a.People
local au=s.screens
local X=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for B,k in ipairs{'creator','letter','face','world','code','origin'}do s.bare[k]=true;s.plain[k]=true end
local t zZz.t0=t;
local function dt(l)s.bold(16,12,l,24);zZz.t0:line(0,50,480,50);zZz.t0:line(0,51,480,51)end
local function ct(h,m,r,b,aY,a0,hh)s.btn(h,m,r-2,b-3,aY,a0,hh)end
local gg=zCc(3603);
local function a8(a0)return{{'img',10,function(pd)zZz.t0=pd;a0()end}}end
local function hx(h,m,r,b,bp,a0)s.round(h,m,r-2,b-3);s.foot(h,m,r-2,b-3);s.chevron(h+r//2,m+b//2-1,bp);s.hit(h,m,r,b,a0)end
local function jK(...)s.scale(...)end
local Bj=zCc(3610);
U.reroll=zCc(5980);
local dm=zCc(3611);
local dz=zCc(3612);
a.years=dz
au.creator=zCc(3613)
au.letter=zCc(4372)
au.face=zCc(3638)
local C2={
{1925,{'0GE','0GE'}},{1945,{'0GF','0GF'}},{1970,{'0GG','0GG'}},
{9999,{'0GH','0GH'}},}local lA,nu=1900,1960
local s6={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local Iu=zCc(5685);
au.world=zCc(5686)
au.code=zCc(3604)

Sim.coldEnv[3607]=function()return Bj,E,U,X,a,a8,ct,d,dL,dm,dt,dz,gg,hx,s,zZz end
Sim.coldEnv[4375]=function()return U,a8,ct,d,dt,gg,s end
Sim.coldEnv[5655]=function()return C2,Iu,U,X,a,a8,ct,d,dt,gg,jK,lA,nu,s,s6,zZz end
Sim.coldEnv[5911]=function()return Bj,E,U,dL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s=a.L,a.U
local au=s.screens
local aj={defs={}}a.Scene=aj
function aj.def(z,v)if aj.defs[z]then error('duplicate id '..z)end aj.defs[z]=v end
local nh=zCc(4676);
function aj.push(z,i)local q=a.st
if not aj.defs[z]or not q or not q.hero or q.hero.dead then return false end
if z=='incident'and a.Plan.running and i and i.id and(i.id<=60 or i.id>=221 and i.id<=240)and not a.Incidents.deck:get(i.id)[5]then
local n=a.Plan.running
n.minor=(n.minor or 0)+1
return true
end
q.scenes=q.scenes or{}if#q.scenes>=6 then return false end
q.scenes[#q.scenes+1]={id=z,a=i or{}}return true
end
function aj.waiting()local p=a.st and a.st.scenes;return p and#p or 0 end
function aj.tick()if aj.onward then aj.onward()end
local q=a.st
local p=q and q.scenes
if not p or not p[1]or not q.hero or q.hero.dead then return end
while p[1]and not aj.defs[p[1].id]do table.remove(p,1)end
local al=s.stack[#s.stack]if p[1]and al and not s.bare[al[1]]and al[1]~='scene'and al[1]~='story'then s.go('scene')end
end
local bR=zCc(4882);
au.scene=zCc(4677)

Sim.coldEnv[4632]=function()return a,aj,bR,d,nh,s end
Sim.coldEnv[4888]=function()return a,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local hE=a.data(204,0,44,"|hc_field:01|hc_lathe:02|hc_order:03|hc_till:04|hc_quiz:05|hc_seek:06|hc_cut:07|hc_dx:08|hc_scale:09|hc_pipes:0A|hc_ledger:0B|hc_truth:0C|hc_tune:0D|care_4:0E|care_3:0F|care_2:0G|care_1:0H|wk_e1:0I|wk_e2:0J|wk_e3:0K|wk_e4:0L|wk_e5:0M|wk_e6:0N|wk_e7:0O|wk_e8:0P|wk_e9:0Q|wk_tof:0R|wk_j1:0S|wk_j2:0T|wk_j3:0U|wk_j4:0V|wev_flood:0W|wev_harvest:0X|wev_epidemic:0Y|wev_strike:0Z|wev_building:0a|wev_fair:0b|wev_crisis:0c|wev_boom:0d|f_kin_parcel:0e|f_kin_help:0f|war_old:0g|sw_6:0h|sw_7:0i")a.WORDS=hE
function a.gap(k)return k*(1+(a.st.day-a.st.hero.day0)//3360)end
function a.fresh(K,dz,dQ)local q=a.st
local t=q.pgs or{}local w=t[K]if dQ then q.pgs=t;t[K]=((w or 0)>>17)+1<<17|q.day;return true end
return not w or q.day-(w&0x1FFFF)>=dz*336*(w>>17)
end
a.vary=zCc(5981);

Sim.coldEnv[5913]=function()return a,hE end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag=a.L,a.U,a.Hero,a.Town,a.W,a.K
local au=s.screens
local N,M,X=math.max,math.min,a.clamp
local bN={}a.Story=bN
local R=40
bN.RATE=R
local function G(w)return w and d(w[1],w[2])or''end
local function S()return a.st.hero end
local cy=zCc(5982);
local n8=zCc(5983);
local xf={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local f=setmetatable({},{__index=zCc(5984),__newindex=zCc(5985)})bN.alone=zCc(5986);
bN.homeless=zCc(5987);
local function Z(aP)return S().town==aP end
local aB=zCc(5988);
local uJ=zCc(5989);
local p4=zCc(5990);
local xQ=zCc(5991);
local eE=zCc(5992);
local function eI(B,l,eh)return eE(l)>=eh*6 end
bN.shift=zCc(5993);
bN.court=zCc(5994);
a.on('night',function()
local l=a.st.story
if l and l.ch==2 and not l.pend and(l.id=='rebuild'or l.id=='exile'or l.id=='air')and Z(l.home or l.cid)and not a.st.way then
l.localDays=(l.localDays or 0)+1
end
end)local function aw(B,k)cy({mood=k})end
local function bh(aP,k)cy({fame=k},aP)end
local pu=zCc(5995);
local Ff=zCc(5996);
local iZ=zCc(5997);
local yd=zCc(5998);
local cK=zCc(5999);
local ue=zCc(6000);
local Gi=zCc(6001);
local function aJ(c1,go,fA)a.news({go,fA},0)end
local vN=zCc(6002);
local function d9(k)cy({skill=(k+1)//2})end
local A5=zCc(6003);
local Cx=zCc(6004);
local EZ=zCc(6005);
local function vQ()return 1 end
local HD=zCc(6006);
local GU=zCc(6007);
local fQ={{id='plain',story='letter',t={'0J5','0J5'},d={'0J6','0J6'}},{id='village',story='road',native=true,pick=Cx,t={'0J7','0J7'},
d={'41+','41+'},go=zCc(6008)},{id='ruins',story='rebuild',native=true,pick=HD,t={'0J9','0J9'},
d={'0JA','0JA'},go=zCc(6009)},{id='lame',story='own_way',pick=vQ,t={'0JB','0JB'},
d={'0JC','0JC'},go=zCc(6010)},{id='face',story='face',pick=vQ,t={'0JD','0JD'},
d={'0JE','0JE'},go=zCc(6011)},{id='lungs',story='air',pick=GU,t={'0JF','0JF'},d={'0JG','0JG'},
go=zCc(6012)},{id='deaf',story='silence',native=true,t={'0JH','0JH'},d={'0JI','0JI'},go=zCc(6013)},{id='debt',story='debt',native=true,t={'0JK','0JK'},d={'0JL','0JL'},go=zCc(6014)},{id='prison',story='second',t={'0JM','0JM'},d={'0JN','0JN'},go=zCc(6015)},{id='heir',story='house',t={'0JP','0JP'},d={'0JQ','0JQ'},go=zCc(6016)},
{id='refugee',story='stranger',foreign=true,t={'0JR','0JR'},d={'0JS','0JS'},go=zCc(6017)},{id='orphan',story='sibling',t={'0JT','0JT'},d={'0JU','0JU'},go=zCc(6018)},{id='soldier',story='comrade',t={'0JV','0JV'},
d={'0JW','0JW'},go=zCc(6019)},{id='sailor',story='shore',t={'0JX','0JX'},d={'0JY','0JY'},go=zCc(6020)},{id='outcast',story='will',native=true,pick=vQ,t={'0Ja','0Ja'},d={'0Jb','0Jb'},go=zCc(6021)},
{id='artist',story='canvas',t={'0Jc','0Jc'},d={'0Jd','0Jd'},go=zCc(6022)},
{id='exile',story='exile',foreign=true,t={'0Je','0Je'},d={'0Jf','0Jf'},go=zCc(6023)},{id='farmer',story='land',native=true,pick=Cx,t={'0Jg','0Jg'},d={'41-','41-'},go=zCc(6024)},}bN.ORIGINS=fQ
local kP={lame={{'0Ji','0Ji'},{'0Jj','0Jj'}},
scar={{'0Jk','0Jk'},{'0Jl','0Jl'}},lungs={{'0JF','0JF'},{'0Jm','0Jm'}},
deaf={{'0JH','0JH'},{'0Jn','0Jn'}},shell={{'0Jo','0Jo'},{'0Jp','0Jp'}},
record={{'0Jq','0Jq'},{'0Jr','0Jr'}},foreign={{'0Js','0Js'},{'0Jt','0Jt'}},
}bN.TRAITS=kP
local jY={{{'0Gk','0Gk'}}}local o3={letter=zCc(6025),road=zCc(6026),rebuild=zCc(6027),own_way=zCc(6028),face=zCc(6029),air=zCc(6030),silence=zCc(6031),
debt=zCc(6145),
comrade=zCc(6146),shore=zCc(6147),
will=zCc(6148),
canvas=zCc(6149),exile=zCc(6150),land=zCc(6151),legacy=zCc(6152),line=zCc(6153),widowed=zCc(6154),distant=zCc(6155),
second=zCc(6156),house=zCc(6157),stranger=zCc(6158),
sibling=zCc(6159),
}local wV,gS='fates.txt',nil zZz.gS0=gS;
bN.lived=zCc(6160);
bN.close=zCc(6161);
local xC,xD zZz.xC1=xC;zZz.xD2=xD;
local BT=zCc(6162);
bN.STORIES=o3
bN.kit={NEXT=jY,p=f,at=Z,pay=aB,calm=aw,fame=bh,train=d9,effect=cy,befriend=cK,depart=ue,near=iZ,worked=eI}
local function cG(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
bN.sums=cG
local gr=zCc(6163);
local ck=zCc(6164);
local nI=zCc(6165);
function bN.def()local l=a.st.story;return l and BT(l.id)end
function bN.chapter()local v=bN.def();return v and v[a.st.story.ch]end
function bN.originTitle()local D=fQ[a.st.hero.origin or 0];return D and G(D.t)end
bN.start=zCc(6166);
function bN.check()local l,b=a.st and a.st.story,a.st and a.st.hero
if not l or not b or b.dead or l.ended or l.off or l.pend then return false end
if b.jail or b.army then return false end
local o=bN.chapter()if not o or not o.done or not o.done(f,l)then return false end
l.ch=l.ch+1;l.pend=true
return true
end
function bN.tick()local l=a.st and a.st.story
local b=a.st and a.st.hero
if not l or not b or b.dead or b.jail or b.army then return end
bN.check()local al=s.stack[#s.stack]if l.pend and not l.off and al and not s.bare[al[1]]and al[1]~='story'then s.go('story')end
end
bN.choose=zCc(6167);
bN.aimText=zCc(5412);
bN.traitLines=zCc(3644);
bN.pickTown=zCc(6168);
bN.begin=zCc(6169);
bN.repay=zCc(6170);
local U=a.Create
s.bare.origin,s.plain.origin=true,true
au.origin=zCc(4406)
au.story=zCc(5413)
au.fate=zCc(3645)

Sim.coldEnv[3610]=function()return G,M,R,S,a,bN,cG,ck,d,gr,kP,nI,o3,s end
Sim.coldEnv[4378]=function()return G,M,U,X,a,bN,cG,d,fQ,s end
Sim.coldEnv[5402]=function()return G,R,S,a,bN,ck,d,eE,gr,nI,s end
Sim.coldEnv[5914]=function()return A5,E,EZ,Ff,G,J,M,N,R,S,X,Z,a,aB,aJ,ag,aw,bN,bh,cK,cy,d,d9,eI,iZ,jY,n8,p4,uJ,vN,xf,y,yd end
Sim.coldEnv[6170]=function()return BT,E,G,Gi,J,M,N,R,S,X,Z,a,aB,aw,bN,bh,cG,cK,ck,cy,d,d9,eI,f,fQ,iZ,jY,n8,o3,pu,vN,wV,xQ,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,V,s,aq,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local au=s.screens
local a7,M,N,X=math.floor,math.min,math.max,a.clamp
local R=40
local aX={}a.House=aX
local cG=zCc(6171);
local xi={{'b',{'0Ov','0Ov'},14,{'0Ow','0Ow'}},{'k',{'0Ox','0Ox'},20,{'0Oy','0Oy'}},
{'l',{'0Oz','0Oz'},18,{'0O+','0O+'}},{'o',{'00j','00j'},28,{'0O-','0O-'}},{'w',{'00T','00T'},48,{'0P0','0P0'}},
{'n',{'0P1','0P1'},30,{'0P2','0P2'}},{'g',{'0P3','0P3'},30,{'0P4','0P4'}},{'f',{'0P5','0P5'},36,{'0P6','0P6'}},
{'r',{'0P7','0P7'},26,{'0P8','0P8'}},{'d',{'0P9','0P9'},34,{'0PA','0PA'}},
{'s',{'0PB','0PB'},70,{'0PC','0PC'},true},{'p',{'0PD','0PD'},95,{'0PE','0PE'},true},
{'a',{'00e','00e'},36,{'0PF','0PF'},true,nil,true},{'c',{'0PG','0PG'},55,{'0PH','0PH'},true,1905,true},
}local jj={}for B,v in ipairs(xi)do jj[v[1]]=v end
local xt={{'s',{'0PI','0PI'},24,{'0PJ','0PJ'},nil,{'0PK','0PK'}},{'o',{'0PL','0PL'},30,{'0PM','0PM'},nil,{'0PN','0PN'}},
{'f',{'0PO','0PO'},22,{'0PP','0PP'},nil,{'0PQ','0PQ'}},{'y',{'0PR','0PR'},18,{'0PS','0PS'},1925,{'0PT','0PT'}},
}local xh={{'0PU','0PU'},{'0PV','0PV'},{'0PW','0PW'}}local qQ={0,60,210}local lD={}for B,ay in ipairs(xt)do lD[ay[1]]=ay end
local Dn,tl,tk=12,5,5
local ji=a.data(248,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local xz=a.data(292,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local qU=a.data(318,4,4,nil)local function hN(c,j)return c.id*1000+j end
local fP=zCc(4123);
local bW=zCc(6172);
local function zX(n)return bW(n,'[rdsp]')end
local cz=zCc(4124);
local vF=zCc(4125);
local FF=zCc(6173);
local function AX(cN)local v=jj[cN];return v and v[3]*R or 0 end
local ly,wZ=14000,140
local wN={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local FG=zCc(5677);
local dr=zCc(3353);
local t0=zCc(3354);
local xy={}function ag.worth(g)local w=xy[g.id]if not w then local P=ji:get(g.id);w=P and dr(P[1],g)+t0(P[1].up)or false;xy[g.id]=w end
return w or nil
end
local w4=setmetatable({},{__mode="k"})function y.loc(c)local _=a.st and a.st.day or 0
local o=w4[c]if not o or o[1]~=_ then o={_,a.px(X(70+y.pop(c)//60,70,170)*100)//100};w4[c]=o end
return o[2]end
local function ra(w,c)local L=y.loc(c);return w//100*L+w%100*L//100 end
aX.byLoc=ra
function y.cost(c,g)return ra(ag.cost(g),c)end
local Fx=zCc(4116);
aX.drawn=zCc(5192);
local d5=zCc(4117);
local function d2(c,j)local id=a.st.houses
local ac=id and id[hN(c,j)]if ac and ac.k==c.plots[j]&63 then return ac end
end
local jS=zCc(4118);
local iX=zCc(6174);
local iM=zCc(6175);
aX.ensure=iM
local sy=zCc(6176);
local dK=zCc(6177);
local mc=zCc(6178);
local zZ=zCc(6179);
local iT=zCc(6180);
aX.income=iT
local function rK()
local q=a.st
local ae=q and q.hero and q.hero.home
if not(ae and ae.own)then return end
local c=q.towns[ae.town]if not y.isOpen(c,ae.plot)then return end
local g=y.at(c,ae.plot)if not g or g.cap==0 then return end
return jS(c,ae.plot),c,ae.plot
end
local lB={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local xu={stove='s',garden='g',furn='f',power='p',pipes='w'}aX.has=zCc(6181);
local p6,JC,kF,vM=y.price,y.fix,y.yield,y.rent
local function wo(c,j)local w=a.st.wall and a.st.wall[hN(c,j)]
return w and w//8==c.plots[j]&63 and w%8 or nil
end
aX.wallOf=wo
function aX.walls()return qU end
aX.setWall=zCc(6182);
y.wear=zCc(6183);
aX.cost=zCc(4647);
aX.plan=zCc(4648);
local function nk(c,j)local g=y.at(c,j)
local ac=d2(c,j)local r=wo(c,j)return ra(ac and dr(ac.r,g,r and qU:get(r)[2])+t0(ac.up)or ag.cost(g),c)end
y.price=zCc(3127);
y.fix=zCc(4616);
y.yield=zCc(6184);
function y.rent(c,g,j)local w=vM(c,g,j)local ac=j and d2(c,j)if ac and ac.inv>0 then w=w+w*#ac.up*3//100 end
return w
end
local wB=zCc(4126);
local l9=zCc(6185);
local AC=zCc(6186);
local Ij=zCc(6187);
local rd=zCc(6188);
local tB=zCc(6189);
local xF=zCc(6190);
local function vb(c)return y.pop(c)>=600 end
local Cp=zCc(6191);
local Ii=zCc(6192);
local E4=zCc(6193);
local Fw=zCc(6194);
local Ja=zCc(6195);
local Cr=zCc(6196);
local function eW(z,a0)local i=V.by[z]if not i then return end
local dy=i.run
i.run=function(b,c,j,h)local bt=(z=='sell_home'or z=='move_in')and(z=='sell_home'and b.home.plot or h or(V.ownHome(c)))or h
local F=dy(b,c,j,h)a0(c,bt)return F
end
end
local tS=zCc(6197);
local BI=zCc(6198);
eW('buy',tS);eW('buy_home',tS);eW('move_in',tS)eW('sell',BI);eW('sell_home',BI)local function cl()local id,P=a.st.houses,{}if id then for K in pairs(id)do P[#P+1]=K end end
table.sort(P)return P
end
local ar=zCc(6199);
if aj then
aj.def('house_lodger',{t={'0Qn','0Qn'},x={'0Qo','0Qo'},
o={{{'0Qp','0Qp'},zCc(6200)},{function()return cG(d(-1717))end,zCc(6201)},{{'0Qt','0Qt'},function()ar({mood=-4});return d(-1720)end}}})
end
a.on('week',zCc(2314))a.on('night',function(b9)local b=a.st.hero
if b9~='home'or not b or b.dead then return end
local ac,c=rK()if not ac or c.id~=b.town then return end
local n=ac.r
if bW(n,'b')==0 and b.energy>85 then b.energy=85 end
local dw=(bW(n,'l')>0 and 2 or 0)+(cz(ac,'p')and 2 or 0)+(cz(ac,'o')and 1 or 0)+math.min(3,FF(ac)//2)+(bW(n,'g')>0 and 1 or 0)+(bW(n,'a')>0 and 3 or 0)-(bW(n,'p')>0 and 2 or 0)if dw~=0 then E.fx({mood=dw})end
if bW(n,'k')>0 then E.fx({food=5})end
if bW(n,'a')>0 or cz(ac,'w')then b.clean=100 end
end)local af,dQ=aq.path,aq.mark
local bB=zCc(4127);
local cD=zCc(4128);
local g0=zCc(4129);
local bP=zCc(4144);
local ia=zCc(4130);
local eD=zCc(4131);
local bE=zCc(4132);
local hT=zCc(4145);
local iw=zCc(4133);
local rT=zCc(4134);
local dd=1900 zZz.dd0=dd;
local cs={}cs.b=zCc(4146);
cs.k=zCc(4147);
cs.l=zCc(4148);
cs.o=zCc(4149);
cs.w=zCc(4150);
cs.n=zCc(6202);
cs.g=zCc(6203);
cs.f=zCc(4151);
cs.r=zCc(4152);
cs.d=zCc(4153);
cs.s=zCc(4154);
cs.p=zCc(4155);
cs.a=zCc(4156);
cs.c=zCc(4157);
cs.A=zCc(4158);
cs.T=zCc(4159);
cs.U=zCc(4160);
cs.J=zCc(4161);
cs.H=zCc(4162);
cs.I=zCc(4163);
cs.K=zCc(4164);
cs.N=zCc(4165);
cs.F=zCc(4166);
cs.O=zCc(4167);
cs.V=zCc(4168);
cs.Z=zCc(4169);
cs.B=zCc(4170);
cs.W=zCc(4171);
cs.M=zCc(4172);
cs.Y=zCc(4173);
cs.R=zCc(4174);
cs.X=zCc(4175);
cs.G=zCc(4176);
cs.Q=zCc(4177);
cs.S=zCc(4178);
cs.E=zCc(4179);
cs.L=zCc(4180);
cs.C=zCc(4181);
cs.D=zCc(4182);
cs.P=zCc(4183);
cs.e=zCc(4184);
local dj,qP=430,136
local ex zZz.ex1=ex;
local zQ=zCc(4135);
local lj=zCc(4136);
local FH=zCc(6204);
local j8=zCc(4137);
local ip=zCc(4138);
local nX=zCc(4139);
function aX.forget()zZz.ex1=nil end
local o5=zCc(4140);
local function H3(cN)return(o5(cN))end
local BS=zCc(6205);
local CM=zCc(6206);
local function uQ()
local q,a_,g3=a.st,{},{}for B,c in ipairs(q.towns)do
for j=1,#c.plots do
if y.ownerOf(c.plots[j])==2 then
if not a_[c.id]then a_[c.id]={};g3[#g3+1]=c end
local L=a_[c.id];L[#L+1]=j
end
end
end
local ae=q.hero.home
if ae and ae.flat and not a_[ae.town]then a_[ae.town]={};g3[#g3+1]=q.towns[ae.town]end
return a_,g3
end
aX.holdings=uQ
au.estates=zCc(3632)
s.dealsMore[#s.dealsMore+1]={{'0RG','0RG'},'estates',function()local B,g3=uQ();return#g3>0 end}s.spotMore[#s.spotMore+1]=zCc(5193)
local bG={} zZz.bG2=bG;local dG=zCc(4185);
local cg=zCc(4141);
local a8=zCc(4142);
au.house=zCc(4143)
s.heavy.house=zCc(4119)
a.on('begin',function()zZz.ex1=nil;zZz.bG2={}end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local A=a.month()if b.dacha==a.year()and A>=6 and A<=8 then E.fx({mood=5,health=1})end
local x=b.staff
if not(x and(x.c or x.m))then return end
local ae=b.home
local c=ae and q.towns[ae.town]if not c or not ae.own then b.staff=nil;return a.note(d(-1798))end
for g,r in pairs{c=60,m=50}do
if x[g]then
local aB=E.pay(c,1)*r//100
if b.cash<aB then x[g]=nil;a.note(d(-1799))else a.pay('hero',{c.id,'folk'},aB,'staff')end
end
end
end)a.on('night',function()
local b=a.st and a.st.hero
local x=b and b.staff
if not x or b.dead or not b.home or b.town~=b.home.town then return end
if x.c and b.food<75 then E.fx({food=75-b.food,mood=1})end
if x.m then E.fx({clean=100-b.clean,energy=5})end
end)
Sim.coldEnv[2331]=function()return E,M,R,a,ag,bW,cl,cz,d2,dK,iM,iT,iX,rK,sy,y end
Sim.coldEnv[3099]=function()return nk,p6,y end
Sim.coldEnv[3355]=function()return FG,R,lD,ly,wN,wZ end
Sim.coldEnv[3611]=function()return BS,a,d,iM,jS,ji,s,uQ,y end
Sim.coldEnv[4123]=function()return BS,CM,Cp,Cr,E,E4,FH,Fw,Fx,H3,Ii,Ij,Ja,M,N,R,V,X,a,a7,a8,aX,af,ag,aq,bB,bE,bP,cD,cg,cs,cz,d,d2,d5,dG,dQ,dj,eD,fP,g0,hN,hT,iM,iT,iX,ia,ip,iw,j8,jS,ji,jj,lD,lj,nX,o5,qP,qQ,rT,rd,s,tB,vF,vb,wB,xF,xh,xi,xt,xz,y,zQ,zX,zZz end
Sim.coldEnv[4635]=function()return dr,ji,nk,qU,ra,t0,y end
Sim.coldEnv[5147]=function()return d,iM,ji,s,y end
Sim.coldEnv[5659]=function()return AX,a,jj,xz end
Sim.coldEnv[6171]=function()return AC,AX,Cp,Dn,E,M,N,R,a,a7,aX,af,ag,ar,bB,bE,bW,cD,cz,d,d2,d5,dK,fP,g0,hN,iM,iT,iX,ia,jS,jj,kF,l9,lB,lD,ly,mc,qQ,qU,rK,rd,sy,tB,tk,tl,vF,vb,wB,wN,wZ,wo,xu,y,zX,zZ end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag,V,aj,aa=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local au=s.screens
local X,N,M=a.clamp,math.max,math.min
local c2={}a.Press=c2
local R=a.Story and a.Story.RATE or 40
local function G(w)return w and d(w[1],w[2])or''end
local cG=zCc(4628);
local function dI()local q=a.st
local a1=q.press
if not a1 then
a1={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=a1
end
return a1
end
local function fd(k)local a1=dI()a1.rng=(a1.rng*16807+11)%100003
return 1+a1.rng//7%k
end
local wI=200
local hE=a.data(322,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function gr(g)return hE:get(g)end
local Da='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function ux(av,h)if not h then return av end
return(av:gsub('{(%a)}',function(o)
local w=h[o]if not w then return nil end
local D={}for j,f in ipairs(w)do D[j]=a.T(f)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local kv,mZ,mT={},nil,nil zZz.mZ0=mZ;zZz.kv1=kv;zZz.mT2=mT;
local function uC()local q=a.st
if zZz.mZ0~=q then zZz.kv1,zZz.mZ0={},q end
if not q or#zZz.kv1==0 then return end
local P=zZz.kv1
zZz.kv1={}local v=q.diary
if not v then v={};q.diary=v end
for B,f in ipairs(P)do
local u,c1,yN=f[1],f[2],nil
local l=a.newsText(u)local h=u.x
if h and not l:find('{%a}')then u.x=nil end
if not c1 then
l=ux(l,h)c1=u[2]~=0 and'town'or'life'for i7,eH,G6 in Da:gmatch('(%a+)=([^=;]+)=?(1?);')do
if l:find(eH,1,true)then c1,yN=i7,G6~=''and 1 or nil;break end
end
end
v[#v+1]={u[1],c1,a.dump(u),yN}end
if#v>wI then
local F,B5,gl={},#v//3,#v-wI+20
for j=1,B5 do if v[j][4]then gl=gl-1 end end
for j=1,#v do
if j<=B5 and v[j][4]then
elseif gl>0 then gl=gl-1
else F[#F+1]=v[j]end
end
q.diary=F
end
end
function c2.line(u,go)local b4=a.ru
if(b4 and true or false)~=go and a.bankMode~='line'then return''end
a.ru=go
local W,l=pcall(function()local w=a.parse(u[3],1);return ux(a.newsText(w),w.x)end)a.ru=b4
return W and l or''
end
a.on('begin',zCc(3871))a.on('clear',function()zZz.kv1,zZz.mZ0,zZz.mT2={},nil,nil end)a.on('beforeSave',uC)local Ha=a.news
function a.news(bO,aH,...)local q=a.st
if not q then zZz.mT2=nil;return end
local k=q.news
local al=k and k[1]Ha(bO,aH,...)local u=q.news and q.news[1]if u and u~=al and q.hero then
if zZz.mZ0~=q then zZz.kv1,zZz.mZ0={},q end
zZz.kv1[#zZz.kv1+1]={u,zZz.mT2 or false}if#zZz.kv1>=40 then pcall(uC)end
end
zZz.mT2=nil
end
function c2.note(c1,bO,aH,...)
zZz.mT2=c1
a.news(bO,aH,...)end
local function cT(c1,aH,sL,a4,h)local y4,eK={},{}for j,f in ipairs(sL)do eK[j]=f;y4[j]='{'..j..'}'end
local l=table.concat(y4,' ')if a4 and#a4>0 then
local F={}for B,f in ipairs(a4)do
if type(f)~='table'then F[#F+1]=f
elseif#eK<9 then eK[#eK+1]=f[1];F[#F+1]='{'..#eK..'}'..f[2]end
end
l=l..' ('..table.concat(F,', ')..')'end
local al=a.st.news[1]zZz.mT2=c1
a.news({l,l},aH,table.unpack(eK))local u=a.st.news[1]if h and u and u~=al then u.x=h end
local i9={}
for j,i in ipairs(eK)do i9[j]=a.T(i)end
return ux(a.F(l,table.unpack(i9)),h)end
c2.tell=cT
local function uG(z)local am
for B,f in ipairs(a.st.hero.pp)do if f.town==z and(not am or f.rel>am.rel)then am=f end end
return am
end
local function tH(ar,c,a4)
if not ar then return a4 or{}end
local b=a.st.hero
a4=a.Self.apply(ar,{as={satiety='food',craft='_',town='_'},town=c,parts=a4,who=ar.trust and uG(c.id)or nil,pay='luck'})if ar.craft and b.skill<40 then b.skill=b.skill+1;a4[#a4+1]={gr('name').skill,' +1'}end
if ar.town then for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=X(f.rel+ar.town,0,100)end end end
return a4
end
local oh=zCc(3633);
local r7=zCc(6207);
local nx=zCc(4638);
local function S()return a.st.hero end
local zI=zCc(4617);
local yV=zCc(2315);
local jX=a.data(327,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")c2.KINDS=jX
c2.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local CD={'grid','motors','air','television','research','influx','revolt','panic'}c2.wave=zCc(2316);
local C6={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local tg={epidemic=10,flood=4}local D7={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local C7={harvest={150,125},war={125,125}}local wP={influx=4,crisis=3,war=4}local function kl(bc,z)if bc.town~=0 then return bc.town==z end
local c=a.st.towns[z]return not bc.nat or not c or a.W.natOf(c)==bc.nat
end
local function kc()local a1=a.st and a.st.press;return a1 and a1.ev end
function c2.active(Q,z)local L=kc()if not L then return end
for B,bc in ipairs(L)do if bc.k==Q and kl(bc,z)then return bc end end
end
local function wv(bc)return bc.town==0 and oh(bc.nat or r7())or y.pair(a.st.towns[bc.town])end
c2.spawn=zCc(2317);
local Ax=zCc(3637);
local Ay=zCc(4883);
do
local gW=zCc(4884);
local aH=zCc(4885);
local jh={}for k=1,3 do
jh[k]={function(i)return cG(G(gW(i,k)[1]))end,function(i)return Ay(gW(i,k),S(),aH(i),c2.active(i.k,i.town))end,can=function(i)return Ax(gW(i,k),S(),aH(i))end}
end
local b3=zCc(4886);
local av=zCc(4887);
for k=1,3 do
local D={}for p=1,k do D[p]=jh[p]end
aj.def('wev'..k,{t=b3,x=av,o=D})end
end
local H2=zCc(4618);
local function d4(P,z,nU)local L,w=kc(),100
if not L or not L[1]then return w end
for B,bc in ipairs(L)do
local A=P[bc.k]if A and kl(bc,z)then w=w*(nU and A[nU]or A)//100 end
end
return w
end
for B,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=V.by[z]local aM=i and i.cost
if i and(type(aM)=='number'and aM>0 or type(aM)=='function')then
local nU=z=='buy_food'and 1 or 2
i.cost=function(c,j)local w=type(aM)=='function'and aM(c,j)or aM
if not kc()or not a.st.press.ev[1]then return w end
if z~='clothes'then w=w*d4(C7,c.id,nU)//100 end
if c2.active('fair',c.id)then w=w*85//100 end
return w
end
end
end
local Hf=y.wage
function y.wage(c,aM)local w=Hf(c,aM)local L=kc()if L and L[1]then w=w*d4(D7,c.id)//100 end
return w
end
local Hg=y.yield
y.yield=zCc(6208);
local He=E.vacancies
function E.vacancies(c)local F=He(c)local L=kc()if L and L[1]then
local o=y.scan(c)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local mU
for B,bc in ipairs(L)do if wP[bc.k]and kl(bc,c.id)then mU=M(mU or 9,wP[bc.k])end end
if mU then for k=#F,1,-1 do if k%mU==0 then table.remove(F,k)end end end
end
end
return F
end
if V.by.apply then
local r5=V.by.apply.test
V.by.apply.test=function(b,c,j,h)
if kc()and c2.active('strike',c.id)then return d(-1931)end
return r5 and r5(b,c,j,h)end
end
local Jn=zCc(2318);
local ei=a.data(344,39,39,nil)local tc=a.data(383,44,44,nil)local nG='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local CN=zCc(4629);
local th=6
local function pS(k)return a.cap(G(gr('months')[(k-1)%12+1]))..' '..(k-1)//12 end
local function og(_)return(a.st.y0+_//336)*12+_%336//28+1 end
local AH=zCc(4630);
local D1=a.data(427,52,52,nil)local xd,wO={0,0,18,32},{18,0,14,20}local DU={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local oU=a.data(479,8,8,nil)local C_={'0XS','0XS'}local t5=zCc(4631);
local zF=zCc(4632);
local z9=zCc(4639);
local bK=zCc(4633);
local ri=zCc(4634);
local Ej=zCc(6209);
for z,c1 in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=c1,mins=10,cost=R,tire=0,from=0,to=a.DAY+1,name=c1=='ads'and{'0XT','0XT'}or{'0XU','0XU'},
test=zCc(4635),run=zCc(6210)}V.list[#V.list+1]=i;V.by[z]=i
end
local kS=zCc(4636);
local wQ=a.data(487,72,72,nil)local qM='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'c2.DAILY,c2.ADS=wQ,oU
local fR={'0Ea','0Ea'}local Gt=zCc(2319);
function c2.happen(b9,y6)local a1,b,c=dI(),S(),E.town()if b.army and not y6 then return end
local fE=Gt(b,c,b9,a1)local j=y6
if not j then
local c3,g={},0
for bX in qM:gmatch('([^;]*);')do
g=g+1
local W,aK=true,false
for r in bX:gmatch('%w+')do
if not fE[r]then W=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aK=true end
end
for B,n in ipairs(a1.recent)do if n==g then W=false end end
if W then
c3[#c3+1]=g
if aK then c3[#c3+1]=g end
end
end
if#c3==0 then return end
j=c3[fd(#c3)]
end
local v=wQ:get(j)if not v then return end
a1.recent[#a1.recent+1]=j
if#a1.recent>16 then table.remove(a1.recent,1)end
local x,C=uG(c.id),b.job
local zH=C and y.at(a.st.towns[C.town],C.plot)local h={c={y.pair(c)},f=x and{aa.pairs(x)}or{{'0Z3','0Z3'}},w={zH and zH.name or fR}}
return cT('case',b.town,{v[2]},tH(v[3],c),h)end
local function gV(b9)local q,b=a.st,S()if not b or b.dead then return end
local a1=dI()local k=og(q.day)if k~=a1.mon then
a1.mon=k
if not a1.plan and fd(2)==1 then
local jz={'fair','building','fair','flood','epidemic'}
local z=fd(3)>1 and b.town or fd(#q.towns)local Q=jz[fd(#jz)]if Q=='flood'and J.around(q.towns[z],'w')==0 then Q='fair'end
a1.plan={k=Q,town=z,day=q.day+12+fd(14)}end
end
local m=a.year()if not a1.y then a1.y=m
elseif a1.y~=m and a.month()>=3 then
a1.y=m
local j=CN(m)if j then c2.note('world',ei:get(j)[2],0)end
end
if a1.ev[1]and not b.ill then
local ba=0
for B,bc in ipairs(a1.ev)do
if tg[bc.k]and kl(bc,b.town)then ba=ba+(bc.guard and tg[bc.k]//2 or tg[bc.k])end
end
if ba>0 then
if b.food<30 then ba=ba*2 end
if b.clean<20 then ba=ba*2 end
ba=ba*(8-E.q(6))//8
if fd(1000)<=ba then
yV(b)c2.note('body',{'0Z4','0Z4'},b.town)
end
end
end
local C=b.job
if C and C.out then if q.day<C.out then C.due=0 else C.out=nil end end
a1.gap=a1.gap-1
if a1.gap<=0 and fd(4)==1 then a1.gap=3;c2.happen(b9)end
a1.town=b.town
end
a.on('night',gV)a.on('week',function()local b=a.st and S()if not b or b.dead then return end
Jn()local lY=dI().iss
if lY[1]and lY[#lY].n>=og(a.st.day)-1 then b.paper=a.st.day//7 end
end)if V.by.paper then
for k=#V.list,1,-1 do if V.list[k].id=='paper'then table.remove(V.list,k)end end
V.by.paper=nil
end
local BY=s.tabs
local dt=zCc(3634);
local gH=zCc(3635);
local pK,uW=1,nil zZz.uW3=uW;
s.journalTabs=s.journalTabs or{}
local EX=zCc(3123);
local vu=zCc(3124);
au.journal=function()
uC()local b2,jc={d(-2248),d(-2249)},{EX,vu}for B,u in ipairs(s.journalTabs)do b2[#b2+1]=a.T(u[1]);jc[#jc+1]=u[2]end
if pK>#jc then pK=1 end
local e={{'h',d(-771)},BY(b2,pK,function(v)pK=v end)}
jc[pK](e)return e
end
au.events=zCc(3636)
s.dealsMore[#s.dealsMore+1]={{'0ZA','0ZA'},'events',function()local L=kc();return L and L[1]~=nil end}
local m1=1 zZz.m14=m1;
local fS={} zZz.fS5=fS;a.on('begin',function()zZz.fS5={}end);a.on('clear',function()zZz.fS5={}end)au.press=zCc(4637)
s.dealsMore[#s.dealsMore+1]={{'0Z7','0Z7'},'press'}s.spotMore[#s.spotMore+1]=zCc(5194)

Sim.coldEnv[2332]=function()return C6,H2,R,S,a,ag,aj,c2,dI,fd,jX,kl,uG,wv,y end
Sim.coldEnv[3100]=function()return G,a,c2,d,dI,gr,kS,og,pS,s,zZz end
Sim.coldEnv[3612]=function()return Ax,Ay,E,G,R,S,a,cG,d,dI,dt,gH,jX,kl,s,wv end
Sim.coldEnv[3868]=function()return a,zZz end
Sim.coldEnv[4636]=function()return AH,BY,CD,CN,C_,D1,DU,E,G,J,N,R,S,V,X,a,aa,ag,bK,c2,cG,cT,d,dI,dt,ei,fd,gH,gr,jX,kS,kl,nG,nx,oU,og,oh,pS,r7,ri,s,t5,tH,tc,wO,xd,y,z9,zF,zI,zZz end
Sim.coldEnv[4892]=function()return E,G,N,R,a,aj,cG,d,fd,jX,oh,tH,y,yV,zI end
Sim.coldEnv[5148]=function()return c2,d,s,y end
Sim.coldEnv[6172]=function()return E,Ej,Hg,J,a,ag,c2,d,dI,kc,oU,og,ri,t5,th,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aa,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local au=s.screens
local X,N,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local ha={}a.Talk=ha
local function G(w)return d(w[1],w[2])end
local cG=zCc(4888);
local U={}local function ks()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(559,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local CQ={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local Dg={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local tw={0,18,32,46,60}local w2={work=2,town=3,gossip=4,complain=5,praise=6,life=7}ha.tier=zCc(4614);
local oH=zCc(6211);
local vc=zCc(6212);
ha.temper,ha.moodOf=oH,vc
local y1=zCc(6213);
local m4=zCc(5170);
local ek=zCc(4889);
local Hu=zCc(6214);
local jD=zCc(4890);
local bj=zCc(6215);
local gL=zCc(6216);
local xN=zCc(6217);
local rY=zCc(6218);
local ck=zCc(6219);
ha.fill=ck
local bK=zCc(6220);
local El=zCc(6221);
local B3=zCc(6222);
local ze=zCc(5384);
local function qo(z)return function(b,c,j,f)if not f or not f.rel then return d(-2767)end
local an=bj(f)if an then return an end
if z=='lesson'then
if not f.trade and(f.work==0 or not y.isOpen(c,f.work))then return d(-739)end
if f.rel<12 then return d(-736)end
if b.learnDay==a.st.day then return d(-2768)end
if b.skill>=B3(f)then return d(-2769)end
elseif z=='present'and a.st.day-(f.giftDay or-99)<7 then return d(-2770)end
end
end
local function dy(z)return function(b,c,j,f)local _=a.st.day
if z=='lesson'then
b.learnDay=_
a.School.lesson(b,f)b.skill=M(B3(f),b.skill+(f.rel>=55 and 2 or 1))if f.last~=_ then f.rel=X(f.rel+5,0,100);f.last=_ end
return a.F(d(-2771),b.skill)..ck(ak:get('lesson')[_%4+1],f)
elseif z=='present'then
local t,cH=ze(),oH(f)local e0=t[3]:find(tostring(cH),1,true)and 2 or((U.gift or 1)+cH)%5==0 and 0 or 1
local k=e0==0 and-2 or t[e0==2 and 4 or 5]f.giftDay=_
f.rel=X(f.rel+k,0,100)if f.mate and f.love and k>0 then f.love=X(f.love+k//2,0,100)end
return ck(ak:get('gave')[e0+1],f)..' '..a.F(d(-2772),(k>0 and'+'or'')..k)end
return a.F(d(-731),aa.name(f))end
end
local function aI(z,ab,c)c.id,c.cat,c.name,c.test,c.run=z,'people',ab,qo(z),dy(z)
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,a.DAY+1
V.list[#V.list+1]=c;V.by[z]=c
end
aI('chat',{'0hL','0hL'},{mins=30,tire=3})aI('lesson',{'0hM','0hM'},{mins=60,tire=7})aI('present',{'0hN','0hN'},{tag='goods',mins=30,cost=function()return ze()[2]*R end})
ha.open=zCc(6223);
local um=zCc(6224);
local HK=zCc(6225);
ha.say=zCc(6226);
ha.answer=zCc(6227);
local k1=zCc(6228);
local gg=zCc(6229);
local jQ=zCc(6230);
local f8=zCc(4625);
local At=zCc(6231);
au.people=zCc(4615)
au.person=zCc(4626)
au.talk=zCc(5421)
local nt={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}local gv={4,-2,8,-3,-4,5}local f9=zCc(4891);
local Bf=zCc(3901);
local i0=zCc(6232);
local HV=zCc(4892);
local HU=zCc(4893);
local vt=zCc(4894);
local Aq=zCc(4895);
local vI=zCc(6233);
local Hv=zCc(4896);
local function B6(aY,ax,cW)local D={}for j=1,3 do D[j]={function(i)return aY(i,j)end,function(i)return cW(i,j)end,can=ax and function(i)return ax(i,j)end}end
return D
end
aj.def('tk_req',{t={'0hu','0hu'},who=ek,
x=zCc(4897),o=B6(zCc(3902),HU,HV)})aj.def('tk_pal',{who=ek,t=zCc(4898),
x=zCc(4899),o=B6(zCc(4900),nil,Hv)})local Hw=zCc(5171);
local D_={money=1215,bet=1540,blood=625}a.on('week',zCc(2320))a.on('night',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
for B,f in ipairs(b.pp)do
if f.rel>=55 and not f.fr then
f.fr=true
if not f.kin then a.news({'0hx','0hx'},0,aa.pairs(f))end
elseif f.fr and f.rel<45 then f.fr=nil end
end
local A=q.talk
if not A then return end
for j=#A.owed,1,-1 do
local D=A.owed[j]if q.day>=D.due then
local f=ek(D)if not f then table.remove(A.owed,j)
elseif D.k==2 then
if aj.push('tk_pal',m4(f,{k=a.rnd(100)<=61+f.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,j)end
else
local h,m=aa.pairs(f)local k=vI(D.town,D.amt)if k<D.full then a.news({'0hy','0hy'},0,h,m,a.money(k),a.money(D.full))
else a.news({'0hz','0hz'},0,h,m,a.money(k))end
table.remove(A.owed,j)end
end
end
end)
Sim.coldEnv[2333]=function()return D_,E,Hw,M,N,R,a,aj,ak,ks,m4 end
Sim.coldEnv[3869]=function()return Bf,E,G,a,ak,d,f9 end
Sim.coldEnv[4637]=function()return E,V,a,aa,bj,d,f8,gg,ha,jD,jQ,s,y end
Sim.coldEnv[4893]=function()return Aq,Bf,E,G,Hu,M,N,R,X,a,aa,ak,cG,d,ek,f9,gv,ha,i0,jD,nt,vI,vt end
Sim.coldEnv[5149]=function()return E,R,a,ek end
Sim.coldEnv[5405]=function()return At,E,G,R,U,V,a,aa,ak,cG,d,f8,gg,ha,jQ,k1,y end
Sim.coldEnv[6173]=function()return CQ,Dg,E,El,G,HK,J,M,N,R,U,V,X,a,aa,ag,ak,bK,cG,ck,d,ek,gL,ha,ks,m4,oH,rY,s,tw,um,vc,w2,xN,y,y1 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,y,ag,aj,aa=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local X,N,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local kH={}a.Days=kH
local function S()return a.st.hero end
local d4=zCc(6234);
local pe=a.People.cases
local aJ=zCc(3903);
local bE=zCc(4678);
local ph=zCc(6235);
local eb=E.boss
local q3=zCc(6236);
local ec=zCc(6237);
local xP=false zZz.xP0=xP;
local uI=zCc(4901);
local cT=zCc(4902);
local dT=zCc(4903);
local j_=a.data(621,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local D6=a.data(710,10,10,nil)local DG=a.data(720,7,7,nil)local DV={zCc(6238),zCc(6401),zCc(6402),}local Ho=zCc(4904);
kH.spec=zCc(3904);
local r9=zCc(3905);
local dy=zCc(4905);
local ci=zCc(3906);
local function AF(n2)return setmetatable({t=function(i)local v=r9(n2 or i.id);return v and a.T(v.t)or''end,x=function(i)local v=r9(n2 or i.id)if not v then return''end
local l=aJ(v.x,i)local A=v.more
if A then l=l..'\n'..aJ(A[(a.year()+#(n2 or i.id))%#A+1],i)end
return l
end,who=function(i)return bE(i)end,},{__index=function(B,g)if g~='o'then return end
local i=ci()local z=n2 or i and i.id
local v=z and r9(z)if not v then return end
local F={}for j,D in ipairs(v.o)do
local bX=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and kH.spec(D[2])F[j]={mark=D.mark,function(h)local L=aJ(D[1],h);return o and L..' · '..a.Check.word((a.Check.odds(o)))or L end,function(h)return dy(v,D,n2 and{id=n2}or h)end,can=bX and function()return dT(bX)end or nil}
end
return F
end})end
aj.def('day',AF())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
aj.def(z,AF(z))end
local tr,xk,s8,w0,xo={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local xq={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=tr,plant=tr,sawmill=tr,mine={'d_press','q_find'},market=xk,shop=xk,store={'d_change','d_queue','d_penny'},tavern=s8,cafe=s8,restaurant=s8,bank={'d_penny'},hospital=w0,clinic=w0,
school=xo,college=xo,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local lA={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local nu={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fR={'d_strike','d_invent'}local xl={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local w1={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
kH.TRADE,kH.STREET,kH.WORK,kH.HOLIDAYS=xq,xl,fR,w1
local to=10
kH.page=r9
local function yl(q)q=q or a.st
local v=q.days
if not v then
local _=q.day
v={n=_+12,v=_+20,h=_+30,r=_+3,last=_-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
local a5=1 zZz.a51=a5;
local function gz(z,d1,bU)local Z=a.st.seen[z]if Z and a.st.day-Z<=d1*zZz.a51 then return false end
if bU and(bU<(lA[z]or 1)or bU>(nu[z]or 4))then return false end
if z=='q_frost'or z=='s_night'then return a.winter()end
if z=='q_heat'then local A=a.month();return A>=6 and A<=8 end
if z=='d_night'then return a.winter()and a.year()<1960 end
if z=='d_road'then return a.year()<1960 end
if z=='d_hail'then local A=a.month();return A>=6 and A<=8 end
if z=='d_class'then return a.Hero.age()>=28 end
if z=='s_seat'then return y.pop(a.Hero.town())>=1500 end
if z=='s_spouse'then
for B,f in ipairs(S().pp)do if(f.mate or 0)>=2 and f.town==S().town then return true end end
return false
end
if z=='s_woman'then return a.year()<1965 end
if z=='s_kids'then
for B,g in ipairs(a.st.fam and a.st.fam.kids or{})do if not g.away and a.Family.age(g)<=10 then return true end end
return false
end
return z~='q_film'or a.year()>=1910
end
local qw=zCc(2321);
local aS=zCc(2322);
local oX={45,30,40,30,18,35,18,18,25,25}local on=zCc(5156);
local Ew=zCc(2323);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.health<=0 then return end
local v=yl()local _=q.day
local A,Fg=a.month(),_%28+1
for F4,u in ipairs(w1)do
if u[1]==A and u[2]==Fg then
if not(b.jail or b.army)and aj.waiting()==0 and(a.year()+F4)%2==0 and a.fresh(u[3],q.detail==3 and 3 or 5)and aS(u[3],{},v)then a.fresh(u[3],0,true)end
return
end
end
if b.ill and b.ill.sev==2 or b.health<20 or b.jail or b.army or aj.waiting()>0 or _-v.last<3 then return end
if _-b.day0<12 then return end
if _%7==0 then
if _>=v.v and on(v)then return end
if _>=v.h and Ew(v)then return end
end
if _<v.n or b.inc and _-(b.inc.day or-10)<3 then return end
local O=qw()if O>0 then
local z,d_=qw(a.rnd(O))if z then aS(z,{w=d_ or nil},v)end
end
v.n=_+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local cW=a.A and a.A.by.go
if cW then
local aG=cW.run
cW.run=function(b,c,j,h)local av=aG(b,c,j,h)
local b1=h and h.mode and h.mode.id
if(b1=='foot'or b1=='cart')and not b.dead and not(b.jail or b.army)and aj.waiting()==0 then
local v=yl()local _=a.st.day
if _>=v.r and _-v.last>=2 and _-b.day0>=12 then
local z=b1=='foot'and a.rnd(4)or 4+a.rnd(3)
if z==v.rl then z=b1=='foot'and z%4+1 or 5+(z-4)%3 end
local A=a.month()if z==2 and(A<6 or A>8)then z=4 elseif z==3 and a.winter()then z=1 end
if aS('r'..z,{},v)then v.rl=z end
v.r=_+28+a.rnd(28)end
end
return av
end
end

Sim.coldEnv[2334]=function()return R,S,a,aj,fR,gz,xl,xq,y,zZz end
Sim.coldEnv[3870]=function()return D6,DG,R,S,a,aa,d,j_,pe,y end
Sim.coldEnv[4638]=function()return S end
Sim.coldEnv[4894]=function()return DV,E,Ho,M,N,R,S,a,aJ,ag,bE,cT,d,ec,kH,ph,q3,uI,zZz end
Sim.coldEnv[5150]=function()return S,a,aS,oX,to end
Sim.coldEnv[6174]=function()return E,M,N,R,S,X,a,aJ,bE,d,d4,eb,uI end
Sim.coldEnv[6430]=function()return R,S,a,cT,d end
end

end}
