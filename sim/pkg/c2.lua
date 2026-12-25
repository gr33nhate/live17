return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local bw,y,bg=a.W,a.Town,a.hash
local I={big=false}a.Map=I
local a6,P,M,lB=math.floor,math.max,math.min,math.abs
local function aW(w)return a6(w+0.5)end
local W=a.clamp
local eE,ge,Dl=82,575,319
local ix,iy={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local ac,gd,cn={},0,0 zZz.gd0=gd;zZz.cn1=cn;zZz.ac2=ac;
local ls,j0={fill=true},{fill=true,color=0}local aU={}local wR=2400
local fF,gt,g5,g6=0,eE,479,ge zZz.fF3=fF;zZz.gt4=gt;zZz.g55=g5;zZz.g66=g6;
local oW={0,0}local ey,ee=oW,nil zZz.ey7=ey;zZz.ee8=ee;
local function is(a2,bi,aY,az,O,t)zZz.fF3,zZz.gt4,zZz.g55,zZz.g66,zZz.ey7,zZz.ee8=a2 or 0,bi or eE,aY or 479,az or ge,O or oW,t
end
local function sm(h,m,r,b,lm,t)local an,q1=P(zZz.gt4,m),M(zZz.g66+1,m+b)if an>=q1 then return end
if t then return t:rect(h,an,r,q1-an,lm==0 and j0 or ls)end
if not zZz.ee8 then zZz.ac2[#zZz.ac2+1]={h+zZz.ey7[1],an+zZz.ey7[2],r,q1-an,lm};return end
if lm~=3 then
local L,n=P(zZz.fF3,h),M(zZz.g55+1,h+r)if L>=n then return end
h,r=L,n-L
end
for g=1,#zZz.ey7,2 do
zZz.ee8:rect(h+zZz.ey7[g],an+zZz.ey7[g+1],r,q1-an,lm==0 and j0 or lm==1 and ls or nil)end
end
function aU.cut(h,m,r,b)sm(h,m,r,b,0)end
function aU.ink(h,m,r,b)sm(h,m,r,b,1)end
function aU.box(h,m,r,b)sm(h,m,r,b,3)end
local aX=zCc(4373);
local function fd(j,l,k)return bg(zZz.cn1,j,l)%k+1 end
local function J(j)local o=bw.raw(j);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(j)local o=bw.raw(j);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aC(j)local o=bw.raw(j);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function dw(j)local B,m=bw.xy(j);return m<bw.h//3 and 1 or 2 end
local function F6()return false end
local bS,pn=bw.side,bw.ekey
local Dj,qH=560,56
local e6=Dj zZz.e69=e6;
local function qo(t,ao)local B,be=t:polyline(ao)if be=='limit_exceeded'then error(be,0)end
end
local function oC(ao,t)if#ao<4 then return end
if t then return qo(t,ao)end
local ay,w=0,0
for p=1,#zZz.ey7,2 do
local i,e=zZz.ey7[p]-ay,zZz.ey7[p+1]-w
if i~=0 or e~=0 then for g=1,#ao,2 do ao[g],ao[g+1]=ao[g]+i,ao[g+1]+e end end
ay,w=zZz.ey7[p],zZz.ey7[p+1]if zZz.ee8 then qo(zZz.ee8,ao)end
end
if zZz.ee8 then return end
zZz.gd0=zZz.gd0+1
zZz.ac2[#zZz.ac2+1]=a.Iso.pack(ao)end
local function d8(h,m,r,b)zZz.gd0=zZz.gd0+1;aU.ink(h,m,r,b)end
local function yj(aY,az,dl,dm)if aY>=zZz.fF3 and dl>=zZz.fF3 and aY<=zZz.g55 and dl<=zZz.g55 and az>=zZz.gt4 and dm>=zZz.gt4 and az<=zZz.g66 and dm<=zZz.g66 then
return a6(aY+0.5),a6(az+0.5),a6(dl+0.5),a6(dm+0.5)end
local en,jK,bX,b4=0,1,dl-aY,dm-az
for l=1,4 do
local f=l==1 and-bX or l==2 and bX or l==3 and-b4 or b4
local p=l==1 and aY-zZz.fF3 or l==2 and zZz.g55-aY or l==3 and az-zZz.gt4 or zZz.g66-az
if f==0 then if p<0 then return nil end
else
local n=p/f
if f<0 then if n>jK then return nil elseif n>en then en=n end
else if n<en then return nil elseif n<jK then jK=n end end
end
end
return aW(aY+en*bX),aW(az+en*b4),aW(aY+jK*bX),aW(az+jK*b4)
end
local function bZ(ao,t)for j=2,#ao,2 do
if ao[j]<zZz.gt4 or ao[j]>zZz.g66 or ao[j-1]<zZz.fF3 or ao[j-1]>zZz.g55 then
local du={}for C=1,#ao-3,2 do
local h,m,ay,w=yj(ao[C],ao[C+1],ao[C+2],ao[C+3])if h then
if#du==0 or h~=du[#du-1]or m~=du[#du]then
oC(du,t)
du={h,m}end
du[#du+1],du[#du+2]=ay,w
end
end
oC(du,t)return
end
end
oC(ao,t)end
local qg,ll,sg={},nil,false zZz.qg10=qg;zZz.ll11=ll;zZz.sg12=sg;
local function ij(ab,h,m,a0,...)local l=zZz.ee8 and not zZz.sg12 and zZz.qg10[ab]if not l then return a0(...)end
local L,c=h-l[5],m-l[6]
local n,e=L+l[3],c+l[4]if L>zZz.g55 or c>zZz.g66 or n<=zZz.fF3 or e<=zZz.gt4 then return end
local D=l[7]if L<zZz.fF3 or c<zZz.gt4 or n>zZz.g55+1 or e>zZz.g66+1 then
local lV,oD=P(L,zZz.fF3),P(c,zZz.gt4)D={src={x=l[1]+lV-L,y=l[2]+oD-c,w=M(n,zZz.g55+1)-lV,h=M(e,zZz.g66+1)-oD}}L,c=lV,oD
end
for g=1,#zZz.ey7,2 do zZz.ee8:image(l[8],L+zZz.ey7[g],c+zZz.ey7[g+1],D)end
end
local function l_()return{id={},pos={},head={},dest={},prev={}}end
local function hG(dk,i,e)local g=#dk.dest+1
dk.dest[g],dk.prev[g],dk.head[i]=e,dk.head[i],g
end
local function Ct(dk,h,m)local K=(h+64)*4096+m+64
local w=dk.id[K]if not w then w=#dk.pos+1;dk.id[K],dk.pos[w],dk.head[w]=w,K,0 end
return w
end
local function hW(dk,aY,az,dl,dm)aY,az,dl,dm=yj(aY,az,dl,dm)if not aY or(aY==dl and az==dm)then return end
local i,e=Ct(dk,aY,az),Ct(dk,dl,dm)local g=dk.head[i]while g~=0 do
if dk.dest[g]==e then return end
g=dk.prev[g]end
hG(dk,i,e);hG(dk,e,i)
end
local function AL(dk,ao)for g=1,#ao-3,2 do hW(dk,ao[g],ao[g+1],ao[g+2],ao[g+3])end end
local function lL(dk)local F,dq,kY,ew={},dk.head,dk.dest,dk.prev
local function cR(w)if#F>=qH*2 then
local h,m=F[#F-1],F[#F]
oC(F);F={h,m}end
local iu=dk.pos[w]F[#F+1]=iu//4096-64;F[#F+1]=iu%4096-64
end
local function eo(w)local g=dq[w]if g==0 then return end
local r=kY[g]dq[w]=ew[g]local an=dq[r]g=an
while kY[g]~=w do g=ew[g]end
kY[g],dq[r]=kY[an],ew[an]
return r
end
local function qs(l)local q={l}F={};cR(l)while#q>0 do
local w=q[#q]local r=eo(w)if r then q[#q+1]=r;cR(r)else
local g=#q-1
while g>0 and dq[q[g]]==0 do g=g-1 end
if g==0 then break end
if#q-g<=24 then for C=#q-1,g,-1 do cR(q[C])end
else oC(F);F={};cR(q[g])end
for C=#q,g+1,-1 do q[C]=nil end
end
end
oC(F);F={}end
for w=1,#dk.pos do if dq[w]~=0 and ew[dq[w]]==0 then qs(w)end end
for w=1,#dk.pos do while dq[w]~=0 do qs(w)end end
end
local function pW()return{id={},x={},y={},nb={},n=0}end
local function A5(n,h,m)
h,m=aW(h),aW(m)local K=(h+2048)*8192+m+2048
local w=n.id[K]if not w then w=n.n+1;n.n=w;n.id[K]=w;n.x[w],n.y[w],n.nb[w]=h,m,{}end
return w
end
local function sk(n,aY,az,dl,dm)local i,e=A5(n,aY,az),A5(n,dl,dm)if i==e then return end
local gD=n.nb[i]for g=1,#gD do if gD[g]==e then return end end
gD[#gD+1]=e;n.nb[e][#n.nb[e]+1]=i
end
local function sq(n,cR,wx,hq)hq=hq or 3
for w=1,n.n do
local cb,h,m=n.nb[w],n.x[w],n.y[w]if#cb==2 then
local cd,ce=(h+n.x[cb[1]])/2,(m+n.y[cb[1]])/2
local ba,a_=(h+n.x[cb[2]])/2,(m+n.y[cb[2]])/2
local hj,gB=cd,ce
for g=1,hq do
local c=g/hq
local cu=(1-c)*(1-c)*cd+2*c*(1-c)*h+c*c*ba
local bJ=(1-c)*(1-c)*ce+2*c*(1-c)*m+c*c*a_
if g<hq and wx>0 then
local b=(h*31+m*17+g*53)%7-3
cu,bJ=cu+b*wx/3,bJ+((b*5)%7-3)*wx/3
end
cR(hj,gB,cu,bJ);hj,gB=cu,bJ
end
else
for g=1,#cb do cR((h+n.x[cb[g]])/2,(m+n.y[cb[g]])/2,h,m)end
end
end
end
local q0=zCc(5955);
local function y_(ao,h,m,b)local r=aW(b*0.42)local k=#ao
local function f(i,e)ao[k+1],ao[k+2]=i,e;k=k+2 end
f(h-r,m-3);f(h-aW(r*0.35),m-3-a6(b/3));f(h-aW(r*0.72),m-3-a6(b/3))f(h-aW(r*0.2),m-3-a6(b*0.66));f(h-aW(r*0.45),m-3-a6(b*0.66));f(h,m-3-b)
local cp=false
for br=2,b,2 do
local bT=br<=b/3 and br/(b/3)*0.45 or br<=b*0.67 and 0.2+(br-b/3)/(b/3)*0.52 or 0.35+(br-b*0.67)/(b/3)*0.65
local i,e=h,h+aW(r*bT)if cp then i,e=e,i end
cp=not cp
f(i,m-3-b+br);f(e,m-3-b+br)end
f(h,m-3);f(h,m)end
local function Ar(ao,h,m,l)
local k=#ao
local function f(i,e)ao[k+1],ao[k+2]=h+aW(i*l),m+aW(e*l);k=k+2 end
f(-1,0);f(-1,-5);f(-5,-5);f(-7,-8);f(-5,-11);f(-5,-14);f(-1,-16);f(3,-15);f(6,-12);f(7,-8);f(5,-5);f(1,-5)f(5,-6);f(6,-8);f(1,-7);f(6,-10);f(5,-12);f(1,-10);f(1,0)
end
local lo zZz.lo13=lo;
local v1=zCc(2852);
local function bv(h,m,b,pY,Ga)if zZz.ee8 and zZz.ll11 and not zZz.sg12 then return ij((pY and'o'or'f')..b,h,m,v1,h,m,b,pY)end
if pY then Ar(zZz.lo13,h,m,b/15)else y_(zZz.lo13,h,m,b)end
if not Ga then
bZ(zZz.lo13)for j=#zZz.lo13,1,-1 do zZz.lo13[j]=nil end
end
end
local function oJ(O)local n6=false
if zZz.ee8 and zZz.ll11 then
local da
for B,c in ipairs(O)do
bv(c[1],c[2],c[3],c[4])
n6=da and not n6 and not(c[4]and da[4])and lB(c[1]-da[1])<=24 and lB(c[2]-da[2])<=5
if n6 then bZ({da[1],da[2],c[1]-(c[4]and 1 or aW(c[3]*0.42)),c[2]-(c[4]and 0 or 3)})end
da=c
end
return
end
for g,c in ipairs(O)do
local k=O[g+1]
n6=not n6 and k and not(c[4]and k[4])and lB(k[1]-c[1])<=24 and lB(k[2]-c[2])<=5
bv(c[1],c[2],c[3],c[4],n6)end
end
local k4=zCc(2853);
local function Z(h,m,ao)local F={}for g=1,#ao,2 do F[g]=h+ao[g];F[g+1]=m+ao[g+1]end
bZ(F)end
local Aj=zCc(2854);
local function kh(h,m,r,b)ij('h'..r..'_'..b,h,m,Aj,h,m,r,b)end
local cx={}cx.house=zCc(2855);
local xo=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function wd(t,v,h,m)local function hO(e)return e-(e>92 and 41 or 40)end
for g=1,#v[4],4 do
local f,p,r,b=v[4]:byte(g,g+3)local L=h+hO(f)-v[1]local n=M(zZz.g55+1,L+hO(r));L=P(zZz.fF3,L)if n>L then sm(L,m+hO(p)-v[2],n-L,hO(b),0,t)end
end
for r in v[3]:gmatch('%S+')do
local c={r:byte(1,-1)}for g=1,#c,2 do c[g],c[g+1]=hO(c[g])-v[1]+h,hO(c[g+1])-v[2]+m end
bZ(c,t)end
end
local xY=zCc(2856);
local function py(h,m)if zZz.ee8 then return bZ(xY(h,m))end
if m>=zZz.gt4+5 and m<=zZz.g66-2 then
zZz.ac2[#zZz.ac2+1]=(h+zZz.ey7[1])*1024+m+zZz.ey7[2]zZz.gd0=zZz.gd0+1
end
end
local Fi=zCc(4374);
local p3=zCc(2857);
local lN=zCc(2858);
local function yW(h,m)cx.house(h,m,10,6,5)end
local Fj=zCc(2859);
local zu=zCc(2860);
local function mV(ao,D)local F={}for g=1,#ao do
local i,e=ao[P(1,g-1)],ao[M(#ao,g+1)]local nd,ne=e[1]-i[1],e[2]-i[2]local ej=P(0.1,(nd*nd+ne*ne)^0.5)F[#F+1]=ao[g][1]-ne/ej*D;F[#F+1]=ao[g][2]+nd/ej*D
end
return F
end
local IY=zCc(2861);
local Dx=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function I.pic(t,ab,h,m)local v=Dx:get(ab)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local lm=r:byte(1)local c={r:byte(lm<40 and 2 or 1,-1)}for p=1,#c,2 do
local i,e=c[p],c[p+1]c[p],c[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if lm<40 then t:polygon(c,lm==33 and ls or j0)else t:polyline(c)end
end
end
local function IW(c,j,pf)local bK,n=y.pop(c),fd(j,77,6)local sf=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
if not pf then return bK>=1500 and't'..(n%2+1)or'v'..(n%3+1)end
if bK<200 then return'v'..(n%3+1)end
if bK<1200 then return sf and't3'or't'..(n%2+1)end
if c.id==1 then return'c4'end
return sf and n>2 and'c3'or'c'..(n%2+1)end
local z5=zCc(4375);
local function uh(t,f)
local h,m=f[1]+14,f[2]+12
t:circle(h,m,12,j0)t:circle(h,m,10,ls)t:polygon({h-8,m+5,h+8,m+5,h,m+17},ls)t:circle(h,m-3,3,j0)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},j0)end
local wa=zCc(4376);
local function wb(c,j,f9,fJ)local pf=c.cells[1]==j
if f9==0 or f9==1 and pf or j==fJ then return IW(c,j,pf)end
return pf and'mc'or'mt'
end
local function Fl(h,m,hE,ab)if zZz.ee8 then return ij('t_'..ab,h,m,function()wd(nil,wa(hE,ab)[1],h,m)end)end
local v=wa(hE,ab)zZz.ac2[#zZz.ac2+1]={h+zZz.ey7[1],m+zZz.ey7[2],v[1],0,5}zZz.gd0=zZz.gd0+v[2]end
local dn zZz.dn14=dn;
local function FJ(cV)
local bl,bA=bw.xy(cV)return W(bl*80+bA%2*40,200,bw.w*80-240),W(bA,3,bw.h-4)end
local function mv(cV)local fq,bA=FJ(cV)return fq-240,bA*69-(Dl-eE)end
local function zv(j)local i,e=bw.xy(j)return i*80+e%2*40,e*69
end
local jI,kz={},{} zZz.jI15=jI;zZz.kz16=kz;
local X=setmetatable({},{__mode='v'})local function vZ(j)local w,dy,gD=0,J(j)==nil,bw.nat(j)for v=1,6 do
local C=bS(j,v)if C then
if dy~=(J(C)==nil)then w=w|1<<v-1 end
if bw.river(j,C)then w=w|1<<v+5 end
local cb=bw.nat(C)if gD~=cb and gD>0 and cb>0 then w=w|1<<v+11 end
end
end
zZz.jI15[j]=w
return w
end
local function wr(j,ek)local w=0
for v=1,6 do
local C=bS(j,v)local K=C and pn(j,C)if K then
if ek.road[K]then w=w|1<<v-1 end
if ek.rail[K]then w=w|1<<v+5 end
end
end
zZz.kz16[j]=w
return w
end
local yH=zCc(2862);
local function p_(j,dA,dF)
local i,e=bw.xy(j)return 10.001+(i+0.25+e%2*0.5)*dA,110.001+(e+0.5)*dF
end
function I.spot(j,bs,cV)if bs then local h,m=p_(j,460/bw.w,452/bw.h);return aW(h),aW(m)end
local fq,f_=mv(cV)local h,m=zv(j)return h-fq,m-f_+eE
end
local lc=zCc(2863);
local yI=zCc(2864);
local vO=zCc(4377);
local mJ zZz.mJ17=mJ;
I.quick=false
I.on={true,true,true,true}
local function jO()local dV=0
for g=1,4 do if not I.on[g]then dV=dV|(1<<(g-1))end end
return I.plain and dV|32 or dV
end
local Bm=zCc(4368);
I.toggle=zCc(4369);
a.on('load',zCc(5956))a.on('begin',Bm)local function kl()local p=I.shot
if p then return p.big,p.center,p.sel end
return I.big,I.center,I.sel,I.pin,I.trace
end
local function hK()local q=a.st
I.center=I.center or q.towns[q.hero.town].cells[1]I.pin=I.pin or q.towns[q.hero.town].cells[1]local jD=a.Raster.able()and not I.quick and not I.layered()local bs,cV,B,fJ=kl()
return table.concat({jD and'r'or zZz.e69,jO(),bs and 1 or 0,cV,fJ or I.shot.from,I.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':'),jD
end
local ct
local co zZz.co18=co;
local function fw()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local ef=zCc(4378);
local pa=zCc(4379);
local hQ=zCc(4380);
local oZ={{24,24,12,21,'f%d',{11,12,13,14,15,16,17},function(b,h,m)v1(h,m,b)end},{24,24,12,21,'o%d',{11,12,13,14,15,16,17},function(b,h,m)v1(h,m,b,true)end},{48,28,24,18,'h%s',{'22_13','19_12','18_12','18_11','15_10','13_9','13_8'},zCc(2865)},{100,76,48,36,'p%d',{1,2},function(g,h,m)lN(g==1,h,m)end},{32,24,6,20,'%s',{'farm'},function(B,h,m)yW(h,m)end},{100,92,50,46,'m%s',{'01','02','03','04','11','12','13','14','21','22','23','24','b1','b2','b3','b4'},zCc(2866)},{100,96,50,50,'t_%s',{'v1','v2','v3','t1','t2','t3','c1','c2','c3','c4'},function(g,h,m)wd(nil,xo:get(g,true),h,m)end}}local tq,DT,oS=494,765,397
do
local se={{1,400,oS,3},{1,400,oS+72,3},{1,400,oS+144,1},{2,200,tq+192,2},{1,400,oS+340,1},{1,0,oS,4},{2,0,tq,4}}for k,p in ipairs(oZ)do
local Z=se[k]p.at,p.layer={},Z[1]for g=1,#p[6]do p.at[g]=(Z[3]+(g-1)//Z[4]*p[2])*1024+Z[2]+(g-1)%Z[4]*p[1]end
end
end
local kC,jR,iv,h5=40,23,20,33
local jS=iv//2
local iz,mm=-40,-30
local fB,d_,vi zZz.d_19=d_;zZz.fB20=fB;
local ue,uf=0,0
function I.layered()if vi or I.plain or not(ctx and ctx.layers and ctx.layers.create)then return false end
if(ctx.api and ctx.api.minor or 0)<13 then return false end
if zZz.fB20 then return true end
local Y,i,be=pcall(function()return ctx.layers:create(jS*kC,h5*jR)end)local nF
if Y and i then Y,nF,be=pcall(function()return ctx.layers:create(jS*kC,h5*jR)end)end
local e
if Y and i and nF then Y,e,be=pcall(function()return ctx.layers:create(480,tq+288)end)end
if Y and i and nF and e then
zZz.fB20,zZz.d_19={i,nF,have={},whole={}},{img=e}local d6,o=pcall(function()return ctx.layers:create(480,DT)end)zZz.ll11=d6 and o or nil
return true
end
if i then pcall(function()i:release()end)end
if nF then pcall(function()nF:release()end)end
vi=true
if a.Log and a.Log.note then a.Log.note('map: no layers: '..tostring(Y and be or i))end
return false
end
local Bz,By
local function Gk()local q=a.st
if X.sig~=q or Bz~=q.day then
local w=0
for B,c in ipairs(q.towns)do
local bK=y.pop(c)
local sf=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
w=(w*31+(bK>=1500 and 4 or bK>=1200 and 3 or bK>=200 and 2 or 1)*512+(sf and 256 or 0)+#c.cells*8+bw.natOf(c))%1000003
end
Bz,X.sig,By=q.day,q,w
end
return q.seed..':'..(q.sz or 0)..':'..(jO()&14)..':'..By
end
local op,de
local function gv(ab,...)local n,be=op[ab](op,...)if be=='limit_exceeded'and de>0 then coroutine.yield();n,be=op[ab](op,...)end
if be then error('layer '..ab..': '..tostring(be),0)end
de=de+1
return n
end
local yr={}
for B,ab in ipairs({'rect','polyline','polygon','image'})do yr[ab]=function(B,...)return gv(ab,...)end end
local function r4(fI,a0,...)fw()local b3,eF=zZz.ac2,{...}local pd=coroutine.create(function()zZz.cn1=a.st.seed;a0(yr,table.unpack(eF))end)
local Y,be,aR
repeat
Y,be,aR=pcall(function()return fI:draw(function(t)op,de=t,0
local d6,u=coroutine.resume(pd)if not d6 then error(u,0)end
end)end)until not Y or aR or coroutine.status(pd)=='dead'op=nil
is()zZz.ac2,zZz.dn14,zZz.lo13,zZz.gd0=b3,nil,nil,0
if not Y then error(be,0)end
if aR then error('layer: '..tostring(aR),0)end
end
local b8 zZz.b821=b8;
local mZ=zCc(2867);
local function jq()local K,ek=Gk(),bw.net()if zZz.fB20.key~=K or X.net~=ek then zZz.fB20.key,X.net,zZz.fB20.have,zZz.fB20.whole,zZz.d_19.key,zZz.d_19.done=K,ek,{},{},nil,nil end
end
local cj
cj=zCc(2868);
local function dW(a2,bi,aY,az,r,b)local cL,fg=zZz.fB20.have,zZz.fB20.whole
local ab=(bi*256+a2)*256+(aY-a2)if fg[ab]==cL then return end
for m=bi,az do
local aO,z=m%h5*iv+1,m*256
for h=a2,aY do if cL[aO+h%iv]~=z+h then
local n,e=h,m
while n<aY and n-h+1<r and cL[aO+(n+1)%iv]~=z+n+1 do n=n+1 end
while e<az and e-m+1<b do
local I4,Ez=(e+1)%h5*iv+1,(e+1)*256
for g=h,n do if cL[I4+g%iv]==Ez+g then return h,m,n,e end end
e=e+1
end
return h,m,n,e
end end
end
fg[ab]=cL
end
local function bu(cV)local fq,f_=mv(cV)local h,m=(fq-iz)//kC,(f_-mm)//jR
return h,m,h+11,m+(ge-eE)//jR
end
local yJ=zCc(2869);
local function Gm(mr)jq()local bs,cV=kl()if bs then
if zZz.d_19.key~=zZz.fB20.key then return function()yJ(not mr)end,'now'end
if I.shot then return end
end
local a2,bi,aY,az=bu(cV)if not bs and dW(a2,bi,aY,az,iv,h5)then
return function()if mr then return cj(dW(a2,bi,aY,az,6,6))end
for B=1,9 do
local i,e,o,v=dW(a2,bi,aY,az,iv,h5)if not i then return end
cj(i,e,o,v)end
end,'now'
end
if I.shot then return end
local ay=ue<0 and a2-7 or ue>0 and a2-1 or a2-4
local w=uf<0 and bi-9 or uf>0 and bi-2 or bi-5
ay=W(ay,0,P(0,bw.w*2+1-iv))w=W(w,0,P(0,bw.h*3+1-h5))local i,e,o,v=dW(ay,w,M(ay+iv-1,bw.w*2),M(w+h5-1,bw.h*3),8,6)if i then return function()cj(i,e,o,v)end,'spare'end
if zZz.d_19.key~=zZz.fB20.key then return function()yJ()end,'spare'end
end
local km=zCc(2870);
local function oy(t)local bs,cV,B,fJ,f2=kl()local b=ge-eE+1
if bs then
if zZz.d_19.key~=zZz.fB20.key then return false end
t:image(zZz.d_19.img,0,eE,{src={x=0,y=0,w=480,h=ge-eE+1}})else
if dW(bu(cV))then return false end
local fq,f_=mv(cV)local h,m,eB,kg=0,0,jS*kC,h5*jR
while m<b do
local gB=(f_-mm+m)%kg
local fo=M(kg-gB,b-m)
h=0
while h<480 do
local f8,hj=(fq-iz+h)//eB,(fq-iz+h)%eB
local r=M(eB-hj,480-h)t:image(zZz.fB20[f8%2+1],h,eE+m,{src={x=hj,y=gB,w=r,h=fo}})h=h+r
end
m=m+fo
end
end
km(t,bs,cV,fJ,f2)return true
end
function I.try(dU,...)local Y,be=pcall(dU,...)
if Y then return true end
if a.short(be)then error(be,0)end
if a.Log and a.Log.note then a.Log.note('map: layers are off: '..tostring(be))end
I.drop();vi=true
end
function I.board()if I.layered()then return zZz.ll11 end end
function I.paint(a0)return I.try(r4,zZz.ll11,a0)end
function I.next(mr)local q=a.st
if not(q and q.hero)then return end
if not I.quick and I.layered()then
hK()local dU,hf=Gm(mr)if not dU then return end
return function()I.try(dU)end,hf
end
local K,jD=hK()if K==zZz.mJ17 then return end
if zZz.co18 and zZz.co18[1]==K then return zZz.co18[7]and hQ or pa end
zZz.co18=nil
return function()ef(K,jD)end
end
function I.ready()for B=1,5 do local x,hf=I.next();if not x or hf=='spare'then return end;x()end
end
function I.forget()zZz.lo13,zZz.co18,ct=nil,nil,nil
if I.img then a.Raster.drop(I.img)end
zZz.mJ17,I.rec,I.cells,I.img,I.view,zZz.ac2,zZz.dn14=nil,nil,nil,nil,nil,{},nil
end
I.drop=zCc(5957);
function I.leave()if I.img then zZz.co18=nil else I.forget()end
end
local Ak=zCc(4381);
function I.held()return Ak()~=nil end
function I.redo()if zZz.fB20 then zZz.fB20.key=nil end end
function I.able()return I.layered()or a.Raster.able()end
local mT,mU=0,0
local function Br(t)local bs,B,dO=kl()if not dO then return end
if bs then
local h,m=I.spot(dO,true)t:rect(h-8,m-8,17,17)local z=bw.owner(dO)if z and I.on[1]then
local ab=y.name(a.st.towns[z])
local r=a.U.width(ab,14)+6
local ba,a_=W(h-r//2,2,478-r),M(m+8,ge-16)t:rect(ba,a_,r,17,j0);t:text(ba+3,a_,ab,{font=a.U.font(14)})end
return
end
local h,m=I.spot(dO,false,ct)if h<0 or h>480 or m<107 or m>600 then return end
for HF=94,84,-5 do
local p,ao=HF/100,{}
for v=1,7 do local u=(v-1)%6+1;ao[#ao+1]=aW(h+ix[u]*p);ao[#ao+1]=aW(m+iy[u]*p)end
bZ(ao,t)end
end
local function r8(t)mT,mU=0,0
local K,jD=hK()local B,cV=kl()if not I.quick and I.layered()then
ct=cV
jq()if oy(t)then Br(t)end
return
end
if not jD then I.ready()end
ct=cV
if not jD then
elseif K~=zZz.mJ17 then
local bX,b4=Ak()if not bX then return end
mT,mU=bX,b4
if bX==0 and b4==0 then ct=I.view[2]end
end
if mT==0 and mU==0 then
if I.img then t:image(I.img,0,eE)end
vO(t,I.rec)
else
local r,b=480-lB(mT),ge-eE+1-lB(mU)t:image(I.img,P(0,mT),eE+P(0,mU),{src={x=P(0,-mT),y=P(0,-mU),w=r,h=b}})for B,f in ipairs(I.rec)do
local h,m=f[1]+mT,f[2]+mU
local eB=f[5]==4 and f[3]or a.U.width(f[3],f[4])if h>=0 and h+eB<=480 and m>=eE and m<=ge-30 then
if f[5]==4 then uh(t,{h,m})else t:text(h,m,f[3],{font=a.U.font(f[4])})end
end
end
end
Br(t)end
local sn=false
I.limits=0
I.budget=zCc(5958);
function I.draw(t)local Y,be=pcall(r8,t)if Y then sn=false;return end
if be=='limit_exceeded'then
I.limits=I.limits+1
local b3=zZz.e69
zZz.e69=P(200,zZz.e69*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..b3..' -> '..zZz.e69)end
if zZz.e69<b3 then a.U.redraw()end
return
end
local IH=I.rec~=nil
I.forget()a.collect()local Hf=type(be)=='string'and(be:find('not enough memory',1,true)or be:find('out of memory',1,true))if sn or not Hf then sn=false;error(be,0)end
if IH then sn=true;a.U.redraw()else r8(t)end
end
function I.hexAt(h,m)
local al,c7
if I.big and(zZz.mJ17 or zZz.d_19)then
local dA,dF=460/bw.w,452/bw.h
for j=1,bw.w*bw.h do
local cu,bJ=p_(j,dA,dF)local v=(aW(cu)-h)^2+(aW(bJ)-m)^2
if not c7 or v<c7 then al,c7=j,v end
end
if c7 and c7<=20*20 then return al end
return
end
if not ct then return end
for j=1,bw.w*bw.h do
local cu,bJ=I.spot(j,false,ct)local v=(cu-h)^2+(bJ-m)^2
if not c7 or v<c7 then al,c7=j,v end
end
if al and c7<=48*48 then return al end
end
function I.swipe(ay,w)if I.big then return end
if math.abs(ay)>=math.abs(w)and math.abs(ay)<40 then ay=ay<0 and-80 or 80 end
I.move(-aW(ay/80),-aW(w/69))end
function I.move(bX,b4)local h,m=bw.xy(I.center)ue,uf=bX,b4
I.center=bw.idx(W(h+bX,2,bw.w-3),W(m+b4,3,bw.h-4))end

Sim.coldEnv[2835]=function()return AL,Aj,Ar,F6,Fj,Fl,G,I,IY,J,M,P,W,X,Z,a,a6,aC,aU,aW,aX,bS,bZ,bg,bv,bw,cj,d8,dw,eE,fd,ge,h5,hW,ij,is,iv,ix,iy,iz,j0,jR,jS,k4,kC,kh,lL,lN,l_,lc,ls,mV,mZ,mm,oJ,oW,oZ,p3,pW,p_,pn,py,q0,qH,r4,sk,sq,uh,vZ,wR,wa,wb,wr,y,yH,yI,yW,y_,z5,zu,zv,zZz end
Sim.coldEnv[4371]=function()return Bm,Fi,I,W,a,eE,fw,ge,is,j0,jO,kl,lB,ls,mv,qo,uh,vO,wR,wd,xY,xo,yH,yI,zZz end
Sim.coldEnv[5907]=function()return I,aW,bZ,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aM={}a.Raster=aM
local J,hA=480,15
local mk=1<<31
local nq='>'..string.rep('I4',hA)local th=0xFFFFFFFF
function aM.able()return ctx and not aM.broken and ctx.image and ctx.image.decode and true or false
end
aM.new=zCc(4382);
local iT=zCc(4383);
local zP=zCc(4384);
aM.bmp=zCc(4385);
aM.show=zCc(4386);
aM.drop=zCc(4387);
aM.decode=zCc(4388);

Sim.coldEnv[4372]=function()return J,a,aM,hA,iT,mk,nq,th,zP end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aa=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local au=s.screens
local function jM(i,j,h,aF,ap)local F={}aF=aF or i.mins
ap=ap or V.costOf(i,E.town(),j or 0)if V.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(V.start(i))end
if aF>0 then F[#F+1]=a.span(aF)end
if ap>0 then F[#F+1]=a.money(ap)end
return#F>0 and table.concat(F,' · ')or nil
end
local function e7(i,j,h,aX,ft,eT)if type(i)=='string'then i=V.by[i]end
local am=V.can(i,j,h)local function du()local Y=V.run(i,j,h)
if Y and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif Y then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif eT then eT()end
end
end
local cW=i.sure and function()s.ask(a.T(i.name)..'?',ft or jM(i,j,h)or'',d(-792),du)end or du
return{'b',aX or a.T(i.name),cW,ft or jM(i,j,h),am}end
s.action=e7
s.moneyRow=zCc(3331);
local At=zCc(5187);
local Gh=zCc(3379);
local hQ=zCc(5394);
local IL=zCc(5959);
au.start=zCc(5395)
au.gen=zCc(3850)
au.cat=zCc(3380)
au.ask=zCc(3134)
au.home=zCc(4102)
local I,cx=a.Map,a.TownArt
local nv={s={'0D7','0D7'},l={'0D8','0D8'},p={'0D9','0D9'},a={'0DA','0DA'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}local function gf(t,m,b)s.round(8,m,464,b,10,2)end
local function aS(t,h,m,r,b,aX,a0,he)s.btn(h,m,r,b,aX,a0,he)end
au.layers=zCc(4366)
s.mapAt=zCc(5960);
au.spots=zCc(5392)
au.map=zCc(2871)
local dO,hw,p1 zZz.hw0=hw;zZz.p11=p1;zZz.dO2=dO;
local function Bd()zZz.dO2,zZz.hw0,zZz.p11=nil,1,nil end
a.on('begin',Bd)a.on('load',Bd)local function BS(c)if zZz.p11~=c.id or not c.cells[zZz.hw0]then zZz.dO2,zZz.hw0,zZz.p11=nil,1,c.id end
end
s.openWard=zCc(3073);
local Do={townhall=1,station=1,hospital=1,market=1,church=1}local CR={[0]={'0Dh','0Dh'},{'0Di','0Di'},{'0Dj','0Dj'},{'0Dj','0Dj'},{'0Dk','0Dk'},{'0Dk','0Dk'},
{'0Dl','0Dl'},{'0Dl','0Dl'},{'0Dm','0Dm'},{'0Dm','0Dm'},{'0Dn','0Dn'}}local t_=zCc(5188);
local DF=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local H1=zCc(5383);
local AJ=zCc(5189);
au.place=zCc(3074)
local mr=zCc(2872);
s.heavy.start=zCc(5961)
s.heavy.hero=zCc(5962)
s.heavy.map=function()
if not I.able()then return end
local bL,hf=I.next()if bL then return bL,d(-942),hf or I.held()end
return mr()end
s.heavy.place=function()local c=E.town()BS(c)if cx.stale(c,zZz.hw0)then
return function()while not cx.step(c,zZz.hw0)and cx.quick()do end end,d(-941),cx.quick()and'now'or nil
end
end
local t8=zCc(5190);
au.spot=zCc(5191)
local wK={{'home',{'0Ee','0Ee'}},{'prod',{'0F0','0F0'}},{'trade',{'043','043'}},{'fun',{'0F1','0F1'}},{'care',{'0F2','0F2'}},{'civic',{'0F3','0F3'}},{'idle',{'0F4','0F4'}},{'land',{'0F5','0F5'}}}
local function yd(c,j)local g,f=y.at(c,j)if not g then return'land'end
if y.stageOf(f)==2 then return'idle'end
return g.cat
end
au.city=zCc(3385)
au.list=zCc(4389)
local mE=1
a.on('begin',function()mE=1 end)a.on('load',function()mE=1 end)au.hero=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(b)..', '..E.age(),24)local qh=not b.home and d(-977)or b.home.town~=b.town and d(-978)
or b.home.own and d(-979)or b.home.kin and(a.People.withSister()and d(-16493)or d(-980))or b.home.flat and d(-981)or d(-982)if b.job then qh=qh..' · '..a.money(a.Work.weekPay(b,b.job))..d(-983)
elseif b.mayor and q.civ and q.civ.of then qh=qh..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-983)end
s.text(h,m+38,s.wrap(qh,18,380)[1]or'',18)if b.look and a.Face then
a.Face.draw(t,404,m-2,0.62,b.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local b1={d(-984),d(-985),d(-986),d(-987)}for g=1,4 do
local ba=8+(g-1)*117
s.btn(ba,m,113,40,b1[g],function()mE=g;s.page=1 end,false,mE==g)
end
end}}if mE==2 then
e[#e+1]={'r',d(-988),a.cap(a.T(ag.edu[b.edu+1]))}e[#e+1]={'bar',d(-989),b.skill}e[#e+1]={'gap',8}for j=1,6 do
e[#e+1]={'bar',a.T(E.STATS[j][1]),(b.stats and b.stats[j]or 4)*10,b.stats and b.stats[j]or 4}
e[#e+1]={'s',a.T(E.STATS[j][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-990),s.link('rpg')}e[#e+1]={'b',d(-991),s.link('face')}return e
elseif mE==3 and au.family then
local x=au.family()for g=2,#x do e[#e+1]=x[g]end
return e
elseif mE==4 then
local x=au.fate()e[#e+1]={'b',d(-992),s.link('deeds')}for g=3,#x do e[#e+1]=x[g]end
if#x<3 then e[#e+1]={'t',d(-993)}end
return e
end
a.Dashboard.rows(e,b,c)return e
end
local CS={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local s8={{'0FY','0FY'},{'0FZ','0FZ'},{'0Fa','0Fa'},{'0Fb','0Fb'},{'0Fc','0Fc'}}
au.deals=function(cJ)local e={{'h',d(-770)}}local n0={{'g',{d(-932),s.link('work')}},{'g',{d(-812),s.link('home')},{d(-999),s.link('people')}},{'g'},{'g',{d(-963),s.link('city')}},{'g'}}
for B,o in ipairs(V.CATS)do local t=n0[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for B,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=n0[CS[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cw=type(cJ)=='number'and n0[cJ]
if cw then e[1]={'h',a.T(s8[cJ])};e[#e+1]=cw
else
e[#e+1]={'s',a.T(s8[1])};e[#e+1]=n0[1]local aO={'g'}for k=2,#n0 do if#n0[k]>1 then aO[#aO+1]={a.T(s8[k]),function()s.go('deals',k)end}end end
e[#e+1]={'s',d(-1000)};e[#e+1]=aO
end
local b=a.st.hero
local bB=E.rumour(E.town())if not cJ and not E.post(b)and bB then e[#e+1]={'s',a.F(d(-1001),y.name(bB))}end
return e
end
au.dead=zCc(5963)
au.flat=zCc(3646)

Sim.coldEnv[2837]=function()return E,I,J,a,aS,cx,d,gf,nv,s,y,zZz end
Sim.coldEnv[3093]=function()return AJ,BS,Do,E,J,a,aS,cx,d,gf,s,y,zZz end
Sim.coldEnv[3349]=function()return E,Gh,J,V,a,d,e7,s,wK,y,yd end
Sim.coldEnv[3605]=function()return V,a,d,s,y end
Sim.coldEnv[3861]=function()return a,d end
Sim.coldEnv[4117]=function()return E,V,a,aa,ag,au,d,e7,s,y end
Sim.coldEnv[4373]=function()return E,I,a,d,s,wK,y,yd end
Sim.coldEnv[5141]=function()return AJ,At,CR,E,H1,V,a,ag,d,e7,s,t8,t_,y end
Sim.coldEnv[5397]=function()return DF,E,IL,a,aa,au,d,hQ,s,y end
Sim.coldEnv[5909]=function()return E,I,a,ag,d,mr,s,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,dH,aa=a.L,a.U,a.Hero,a.Face,a.People
local au=s.screens
local W=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for B,k in ipairs{'creator','letter','face','world','code','origin'}do s.bare[k]=true;s.plain[k]=true end
local t zZz.t0=t;
local function dq(l)s.bold(16,12,l,24);zZz.t0:line(0,50,480,50);zZz.t0:line(0,51,480,51)end
local function cs(h,m,r,b,aX,a0,he)s.btn(h,m,r-2,b-3,aX,a0,he)end
local gf=zCc(3603);
local function a7(a0)return{{'img',10,function(pa)zZz.t0=pa;a0()end}}end
local function hu(h,m,r,b,bm,a0)s.round(h,m,r-2,b-3);s.foot(h,m,r-2,b-3);s.chevron(h+r//2,m+b//2-1,bm);s.hit(h,m,r,b,a0)end
local function jG(...)s.scale(...)end
local Bg=zCc(3610);
U.reroll=zCc(5964);
local dj=zCc(3611);
local dv=zCc(3612);
a.years=dv
au.creator=zCc(3613)
au.letter=zCc(4372)
au.face=zCc(3638)
local C_={
{1925,{'0GE','0GE'}},{1945,{'0GF','0GF'}},{1970,{'0GG','0GG'}},
{9999,{'0GH','0GH'}},}local lv,ns=1900,1960
local s4={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local Iq=zCc(5685);
au.world=zCc(5686)
au.code=zCc(3604)

Sim.coldEnv[3606]=function()return Bg,E,U,W,a,a7,cs,d,dH,dj,dq,dv,gf,hu,s,zZz end
Sim.coldEnv[4374]=function()return U,a7,cs,d,dq,gf,s end
Sim.coldEnv[5654]=function()return C_,Iq,U,W,a,a7,cs,d,dq,gf,jG,lv,ns,s,s4,zZz end
Sim.coldEnv[5910]=function()return Bg,E,U,dH end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s=a.L,a.U
local au=s.screens
local aj={defs={}}a.Scene=aj
function aj.def(z,v)if aj.defs[z]then error('duplicate id '..z)end aj.defs[z]=v end
local nf=zCc(4676);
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
local an=s.stack[#s.stack]if p[1]and an and not s.bare[an[1]]and an[1]~='scene'and an[1]~='story'then s.go('scene')end
end
local bQ=zCc(4882);
au.scene=zCc(4677)

Sim.coldEnv[4631]=function()return a,aj,bQ,d,nf,s end
Sim.coldEnv[4887]=function()return a,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local hB=a.data(204,0,44,"|hc_field:01|hc_lathe:02|hc_order:03|hc_till:04|hc_quiz:05|hc_seek:06|hc_cut:07|hc_dx:08|hc_scale:09|hc_pipes:0A|hc_ledger:0B|hc_truth:0C|hc_tune:0D|care_4:0E|care_3:0F|care_2:0G|care_1:0H|wk_e1:0I|wk_e2:0J|wk_e3:0K|wk_e4:0L|wk_e5:0M|wk_e6:0N|wk_e7:0O|wk_e8:0P|wk_e9:0Q|wk_tof:0R|wk_j1:0S|wk_j2:0T|wk_j3:0U|wk_j4:0V|wev_flood:0W|wev_harvest:0X|wev_epidemic:0Y|wev_strike:0Z|wev_building:0a|wev_fair:0b|wev_crisis:0c|wev_boom:0d|f_kin_parcel:0e|f_kin_help:0f|war_old:0g|sw_6:0h|sw_7:0i")a.WORDS=hB
function a.gap(k)return k*(1+(a.st.day-a.st.hero.day0)//3360)end
function a.fresh(K,dv,dM)local q=a.st
local t=q.pgs or{}local w=t[K]if dM then q.pgs=t;t[K]=((w or 0)>>17)+1<<17|q.day;return true end
return not w or q.day-(w&0x1FFFF)>=dv*336*(w>>17)
end
a.vary=zCc(5965);

Sim.coldEnv[5912]=function()return a,hB end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag=a.L,a.U,a.Hero,a.Town,a.W,a.K
local au=s.screens
local P,M,W=math.max,math.min,a.clamp
local bM={}a.Story=bM
local R=40
bM.RATE=R
local function G(w)return w and d(w[1],w[2])or''end
local function S()return a.st.hero end
local cy=zCc(5966);
local n5=zCc(5967);
local xe={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local f=setmetatable({},{__index=zCc(5968),__newindex=zCc(5969)})bM.alone=zCc(5970);
bM.homeless=zCc(5971);
local function Z(aP)return S().town==aP end
local aB=zCc(5972);
local uH=zCc(5973);
local p0=zCc(5974);
local xP=zCc(5975);
local ey=zCc(5976);
local function eD(B,l,ea)return ey(l)>=ea*6 end
bM.shift=zCc(5977);
bM.court=zCc(5978);
a.on('night',function()
local l=a.st.story
if l and l.ch==2 and not l.pend and(l.id=='rebuild'or l.id=='exile'or l.id=='air')and Z(l.home or l.cid)and not a.st.way then
l.localDays=(l.localDays or 0)+1
end
end)local function aw(B,k)cy({mood=k})end
local function bf(aP,k)cy({fame=k},aP)end
local pq=zCc(5979);
local Fb=zCc(5980);
local iW=zCc(5981);
local yc=zCc(5982);
local cK=zCc(5983);
local uc=zCc(5984);
local Ge=zCc(5985);
local function aJ(c0,gn,fy)a.news({gn,fy},0)end
local vM=zCc(5986);
local function d3(k)cy({skill=(k+1)//2})end
local A2=zCc(5987);
local Cu=zCc(5988);
local EW=zCc(5989);
local function vP()return 1 end
local Hz=zCc(5990);
local GQ=zCc(5991);
local fO={{id='plain',story='letter',t={'0J5','0J5'},d={'0J6','0J6'}},{id='village',story='road',native=true,pick=Cu,t={'0J7','0J7'},
d={'41+','41+'},go=zCc(5992)},{id='ruins',story='rebuild',native=true,pick=Hz,t={'0J9','0J9'},
d={'0JA','0JA'},go=zCc(5993)},{id='lame',story='own_way',pick=vP,t={'0JB','0JB'},
d={'0JC','0JC'},go=zCc(5994)},{id='face',story='face',pick=vP,t={'0JD','0JD'},
d={'0JE','0JE'},go=zCc(5995)},{id='lungs',story='air',pick=GQ,t={'0JF','0JF'},d={'0JG','0JG'},
go=zCc(5996)},{id='deaf',story='silence',native=true,t={'0JH','0JH'},d={'0JI','0JI'},go=zCc(5997)},{id='debt',story='debt',native=true,t={'0JK','0JK'},d={'0JL','0JL'},go=zCc(5998)},{id='prison',story='second',t={'0JM','0JM'},d={'0JN','0JN'},go=zCc(5999)},{id='heir',story='house',t={'0JP','0JP'},d={'0JQ','0JQ'},go=zCc(6000)},
{id='refugee',story='stranger',foreign=true,t={'0JR','0JR'},d={'0JS','0JS'},go=zCc(6001)},{id='orphan',story='sibling',t={'0JT','0JT'},d={'0JU','0JU'},go=zCc(6002)},{id='soldier',story='comrade',t={'0JV','0JV'},
d={'0JW','0JW'},go=zCc(6003)},{id='sailor',story='shore',t={'0JX','0JX'},d={'0JY','0JY'},go=zCc(6004)},{id='outcast',story='will',native=true,pick=vP,t={'0Ja','0Ja'},d={'0Jb','0Jb'},go=zCc(6005)},
{id='artist',story='canvas',t={'0Jc','0Jc'},d={'0Jd','0Jd'},go=zCc(6006)},
{id='exile',story='exile',foreign=true,t={'0Je','0Je'},d={'0Jf','0Jf'},go=zCc(6007)},{id='farmer',story='land',native=true,pick=Cu,t={'0Jg','0Jg'},d={'41-','41-'},go=zCc(6008)},}bM.ORIGINS=fO
local kK={lame={{'0Ji','0Ji'},{'0Jj','0Jj'}},
scar={{'0Jk','0Jk'},{'0Jl','0Jl'}},lungs={{'0JF','0JF'},{'0Jm','0Jm'}},
deaf={{'0JH','0JH'},{'0Jn','0Jn'}},shell={{'0Jo','0Jo'},{'0Jp','0Jp'}},
record={{'0Jq','0Jq'},{'0Jr','0Jr'}},foreign={{'0Js','0Js'},{'0Jt','0Jt'}},
}bM.TRAITS=kK
local jU={{{'0Gk','0Gk'}}}local o0={letter=zCc(6009),road=zCc(6010),rebuild=zCc(6011),own_way=zCc(6012),face=zCc(6013),air=zCc(6014),silence=zCc(6015),
debt=zCc(6016),
comrade=zCc(6017),shore=zCc(6018),
will=zCc(6019),
canvas=zCc(6145),exile=zCc(6146),land=zCc(6147),legacy=zCc(6148),line=zCc(6149),widowed=zCc(6150),distant=zCc(6151),
second=zCc(6152),house=zCc(6153),stranger=zCc(6154),
sibling=zCc(6155),
}local wU,gQ='fates.txt',nil zZz.gQ0=gQ;
bM.lived=zCc(6156);
bM.close=zCc(6157);
local xB,xC zZz.xC1=xC;zZz.xB2=xB;
local BQ=zCc(6158);
bM.STORIES=o0
bM.kit={NEXT=jU,p=f,at=Z,pay=aB,calm=aw,fame=bf,train=d3,effect=cy,befriend=cK,depart=uc,near=iW,worked=eD}
local function cF(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
bM.sums=cF
local gq=zCc(6159);
local cj=zCc(6160);
local nG=zCc(6161);
function bM.def()local l=a.st.story;return l and BQ(l.id)end
function bM.chapter()local v=bM.def();return v and v[a.st.story.ch]end
function bM.originTitle()local D=fO[a.st.hero.origin or 0];return D and G(D.t)end
bM.start=zCc(6162);
function bM.check()local l,b=a.st and a.st.story,a.st and a.st.hero
if not l or not b or b.dead or l.ended or l.off or l.pend then return false end
if b.jail or b.army then return false end
local o=bM.chapter()if not o or not o.done or not o.done(f,l)then return false end
l.ch=l.ch+1;l.pend=true
return true
end
function bM.tick()local l=a.st and a.st.story
local b=a.st and a.st.hero
if not l or not b or b.dead or b.jail or b.army then return end
bM.check()local an=s.stack[#s.stack]if l.pend and not l.off and an and not s.bare[an[1]]and an[1]~='story'then s.go('story')end
end
bM.choose=zCc(6163);
bM.aimText=zCc(5412);
bM.traitLines=zCc(3644);
bM.pickTown=zCc(6164);
bM.begin=zCc(6165);
bM.repay=zCc(6166);
local U=a.Create
s.bare.origin,s.plain.origin=true,true
au.origin=zCc(4406)
au.story=zCc(5413)
au.fate=zCc(3645)

Sim.coldEnv[3609]=function()return G,M,R,S,a,bM,cF,cj,d,gq,kK,nG,o0,s end
Sim.coldEnv[4377]=function()return G,M,U,W,a,bM,cF,d,fO,s end
Sim.coldEnv[5401]=function()return G,R,S,a,bM,cj,d,ey,gq,nG,s end
Sim.coldEnv[5913]=function()return A2,E,EW,Fb,G,J,M,P,R,S,W,Z,a,aB,aJ,ag,aw,bM,bf,cK,cy,d,d3,eD,iW,jU,n5,p0,pq,uH,vM,xe,y,yc end
Sim.coldEnv[6169]=function()return BQ,E,G,Ge,J,M,P,R,S,W,Z,a,aB,aw,bM,bf,cF,cK,cj,cy,d,d3,eD,f,fO,iW,jU,n5,o0,pq,vM,wU,xP,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,V,s,aq,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local au=s.screens
local a6,M,P,W=math.floor,math.min,math.max,a.clamp
local R=40
local aZ={}a.House=aZ
local cF=zCc(6167);
local xh={{'b',{'0Ov','0Ov'},14,{'0Ow','0Ow'}},{'k',{'0Ox','0Ox'},20,{'0Oy','0Oy'}},
{'l',{'0Oz','0Oz'},18,{'0O+','0O+'}},{'o',{'00j','00j'},28,{'0O-','0O-'}},{'w',{'00T','00T'},48,{'0P0','0P0'}},
{'n',{'0P1','0P1'},30,{'0P2','0P2'}},{'g',{'0P3','0P3'},30,{'0P4','0P4'}},{'f',{'0P5','0P5'},36,{'0P6','0P6'}},
{'r',{'0P7','0P7'},26,{'0P8','0P8'}},{'d',{'0P9','0P9'},34,{'0PA','0PA'}},
{'s',{'0PB','0PB'},70,{'0PC','0PC'},true},{'p',{'0PD','0PD'},95,{'0PE','0PE'},true},
{'a',{'00e','00e'},36,{'0PF','0PF'},true,nil,true},{'c',{'0PG','0PG'},55,{'0PH','0PH'},true,1905,true},
}local jg={}for B,v in ipairs(xh)do jg[v[1]]=v end
local xs={{'s',{'0PI','0PI'},24,{'0PJ','0PJ'},nil,{'0PK','0PK'}},{'o',{'0PL','0PL'},30,{'0PM','0PM'},nil,{'0PN','0PN'}},
{'f',{'0PO','0PO'},22,{'0PP','0PP'},nil,{'0PQ','0PQ'}},{'y',{'0PR','0PR'},18,{'0PS','0PS'},1925,{'0PT','0PT'}},
}local xg={{'0PU','0PU'},{'0PV','0PV'},{'0PW','0PW'}}local qM={0,60,210}local ly={}for B,ay in ipairs(xs)do ly[ay[1]]=ay end
local Dk,tj,ti=12,5,5
local jf=a.data(248,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local xy=a.data(292,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local qQ=a.data(318,4,4,nil)local function hK(c,j)return c.id*1000+j end
local fN=zCc(4123);
local bV=zCc(6168);
local function zU(n)return bV(n,'[rdsp]')end
local cz=zCc(4124);
local vE=zCc(4125);
local FB=zCc(6169);
local function AU(cN)local v=jg[cN];return v and v[3]*R or 0 end
local lt,wY=14000,140
local wM={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local FC=zCc(5677);
local dn=zCc(3353);
local tZ=zCc(3354);
local xx={}function ag.worth(g)local w=xx[g.id]if not w then local O=jf:get(g.id);w=O and dn(O[1],g)+tZ(O[1].up)or false;xx[g.id]=w end
return w or nil
end
local w3=setmetatable({},{__mode="k"})function y.loc(c)local _=a.st and a.st.day or 0
local o=w3[c]if not o or o[1]~=_ then o={_,a.px(W(70+y.pop(c)//60,70,170)*100)//100};w3[c]=o end
return o[2]end
local function q6(w,c)local L=y.loc(c);return w//100*L+w%100*L//100 end
aZ.byLoc=q6
function y.cost(c,g)return q6(ag.cost(g),c)end
local Ft=zCc(4116);
aZ.drawn=zCc(5192);
local d_=zCc(4117);
local function dX(c,j)local h9=a.st.houses
local ac=h9 and h9[hK(c,j)]if ac and ac.k==c.plots[j]&63 then return ac end
end
local jO=zCc(4118);
local iU=zCc(6170);
local iJ=zCc(6171);
aZ.ensure=iJ
local sw=zCc(6172);
local dG=zCc(6173);
local l8=zCc(6174);
local zW=zCc(6175);
local iQ=zCc(6176);
aZ.income=iQ
local function rI()
local q=a.st
local ae=q and q.hero and q.hero.home
if not(ae and ae.own)then return end
local c=q.towns[ae.town]if not y.isOpen(c,ae.plot)then return end
local g=y.at(c,ae.plot)if not g or g.cap==0 then return end
return jO(c,ae.plot),c,ae.plot
end
local lw={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local xt={stove='s',garden='g',furn='f',power='p',pipes='w'}aZ.has=zCc(6177);
local p2,Jy,kB,vL=y.price,y.fix,y.yield,y.rent
local function wn(c,j)local w=a.st.wall and a.st.wall[hK(c,j)]
return w and w//8==c.plots[j]&63 and w%8 or nil
end
aZ.wallOf=wn
function aZ.walls()return qQ end
aZ.setWall=zCc(6178);
y.wear=zCc(6179);
aZ.cost=zCc(4647);
aZ.plan=zCc(4648);
local function ni(c,j)local g=y.at(c,j)
local ac=dX(c,j)local r=wn(c,j)return q6(ac and dn(ac.r,g,r and qQ:get(r)[2])+tZ(ac.up)or ag.cost(g),c)end
y.price=zCc(3127);
y.fix=zCc(4616);
y.yield=zCc(6180);
function y.rent(c,g,j)local w=vL(c,g,j)local ac=j and dX(c,j)if ac and ac.inv>0 then w=w+w*#ac.up*3//100 end
return w
end
local wA=zCc(4126);
local l5=zCc(6181);
local Az=zCc(6182);
local If=zCc(6183);
local q9=zCc(6184);
local tz=zCc(6185);
local xE=zCc(6186);
local function u9(c)return y.pop(c)>=600 end
local Cm=zCc(6187);
local Ie=zCc(6188);
local E0=zCc(6189);
local Fs=zCc(6190);
local I6=zCc(6191);
local Co=zCc(6192);
local function eT(z,a0)local i=V.by[z]if not i then return end
local du=i.run
i.run=function(b,c,j,h)local bq=(z=='sell_home'or z=='move_in')and(z=='sell_home'and b.home.plot or h or(V.ownHome(c)))or h
local F=du(b,c,j,h)a0(c,bq)return F
end
end
local tQ=zCc(6193);
local BF=zCc(6194);
eT('buy',tQ);eT('buy_home',tQ);eT('move_in',tQ)eT('sell',BF);eT('sell_home',BF)local function ck()local h9,O=a.st.houses,{}if h9 then for K in pairs(h9)do O[#O+1]=K end end
table.sort(O)return O
end
local ar=zCc(6195);
if aj then
aj.def('house_lodger',{t={'0Qn','0Qn'},x={'0Qo','0Qo'},
o={{{'0Qp','0Qp'},zCc(6196)},{function()return cF(d(-1717))end,zCc(6197)},{{'0Qt','0Qt'},function()ar({mood=-4});return d(-1720)end}}})
end
a.on('week',zCc(2314))a.on('night',function(b8)local b=a.st.hero
if b8~='home'or not b or b.dead then return end
local ac,c=rI()if not ac or c.id~=b.town then return end
local n=ac.r
if bV(n,'b')==0 and b.energy>85 then b.energy=85 end
local dt=(bV(n,'l')>0 and 2 or 0)+(cz(ac,'p')and 2 or 0)+(cz(ac,'o')and 1 or 0)+math.min(3,FB(ac)//2)+(bV(n,'g')>0 and 1 or 0)+(bV(n,'a')>0 and 3 or 0)-(bV(n,'p')>0 and 2 or 0)if dt~=0 then E.fx({mood=dt})end
if bV(n,'k')>0 then E.fx({food=5})end
if bV(n,'a')>0 or cz(ac,'w')then b.clean=100 end
end)local af,dM=aq.path,aq.mark
local bz=zCc(4127);
local cI=zCc(4128);
local gZ=zCc(4129);
local bO=zCc(4144);
local h6=zCc(4130);
local ex=zCc(4131);
local bD=zCc(4132);
local hQ=zCc(4145);
local is=zCc(4133);
local rR=zCc(4134);
local db=1900 zZz.db0=db;
local cr={}cr.b=zCc(4146);
cr.k=zCc(4147);
cr.l=zCc(4148);
cr.o=zCc(4149);
cr.w=zCc(4150);
cr.n=zCc(6198);
cr.g=zCc(6199);
cr.f=zCc(4151);
cr.r=zCc(4152);
cr.d=zCc(4153);
cr.s=zCc(4154);
cr.p=zCc(4155);
cr.a=zCc(4156);
cr.c=zCc(4157);
cr.A=zCc(4158);
cr.T=zCc(4159);
cr.U=zCc(4160);
cr.J=zCc(4161);
cr.H=zCc(4162);
cr.I=zCc(4163);
cr.K=zCc(4164);
cr.N=zCc(4165);
cr.F=zCc(4166);
cr.O=zCc(4167);
cr.V=zCc(4168);
cr.Z=zCc(4169);
cr.B=zCc(4170);
cr.W=zCc(4171);
cr.M=zCc(4172);
cr.Y=zCc(4173);
cr.R=zCc(4174);
cr.X=zCc(4175);
cr.G=zCc(4176);
cr.Q=zCc(4177);
cr.S=zCc(4178);
cr.E=zCc(4179);
cr.L=zCc(4180);
cr.C=zCc(4181);
cr.D=zCc(4182);
cr.P=zCc(4183);
cr.e=zCc(4184);
local dh,qL=430,136
local er zZz.er1=er;
local zN=zCc(4135);
local le=zCc(4136);
local FD=zCc(6200);
local lF=zCc(4137);
local ij=zCc(4138);
local nU=zCc(4139);
function aZ.forget()zZz.er1=nil end
local o2=zCc(4140);
local function H_(cN)return(o2(cN))end
local BP=zCc(6201);
local CJ=zCc(6202);
local function uO()
local q,a_,g1=a.st,{},{}for B,c in ipairs(q.towns)do
for j=1,#c.plots do
if y.ownerOf(c.plots[j])==2 then
if not a_[c.id]then a_[c.id]={};g1[#g1+1]=c end
local L=a_[c.id];L[#L+1]=j
end
end
end
local ae=q.hero.home
if ae and ae.flat and not a_[ae.town]then a_[ae.town]={};g1[#g1+1]=q.towns[ae.town]end
return a_,g1
end
aZ.holdings=uO
au.estates=zCc(3632)
s.dealsMore[#s.dealsMore+1]={{'0RG','0RG'},'estates',function()local B,g1=uO();return#g1>0 end}s.spotMore[#s.spotMore+1]=zCc(5193)
local bE={} zZz.bE2=bE;local dC=zCc(4185);
local cf=zCc(4141);
local a7=zCc(4142);
au.house=zCc(4143)
s.heavy.house=zCc(4119)
a.on('begin',function()zZz.er1=nil;zZz.bE2={}end)a.on('week',function()local q=a.st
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
Sim.coldEnv[2330]=function()return E,M,R,a,ag,bV,ck,cz,dG,dX,iJ,iQ,iU,rI,sw,y end
Sim.coldEnv[3098]=function()return ni,p2,y end
Sim.coldEnv[3354]=function()return FC,R,lt,ly,wM,wY end
Sim.coldEnv[3610]=function()return BP,a,d,iJ,jO,jf,s,uO,y end
Sim.coldEnv[4122]=function()return BP,CJ,Cm,Co,E,E0,FD,Fs,Ft,H_,I6,Ie,If,M,P,R,V,W,a,a6,a7,aZ,af,ag,aq,bD,bO,bz,cI,cf,cr,cz,d,dC,dM,dX,d_,dh,ex,fN,gZ,h6,hK,hQ,iJ,iQ,iU,ij,is,jO,jf,jg,lF,le,ly,nU,o2,q9,qL,qM,rR,s,tz,u9,vE,wA,xE,xg,xh,xs,xy,y,zN,zU,zZz end
Sim.coldEnv[4634]=function()return dn,jf,ni,q6,qQ,tZ,y end
Sim.coldEnv[5146]=function()return d,iJ,jf,s,y end
Sim.coldEnv[5658]=function()return AU,a,jg,xy end
Sim.coldEnv[6170]=function()return AU,Az,Cm,Dk,E,M,P,R,a,a6,aZ,af,ag,ar,bD,bV,bz,cI,cz,d,dG,dX,d_,fN,gZ,h6,hK,iJ,iQ,iU,jO,jg,kB,l5,l8,lt,lw,ly,q9,qM,qQ,rI,sw,ti,tj,tz,u9,vE,wA,wM,wY,wn,xt,y,zU,zW end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag,V,aj,aa=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local au=s.screens
local W,P,M=a.clamp,math.max,math.min
local c1={}a.Press=c1
local R=a.Story and a.Story.RATE or 40
local function G(w)return w and d(w[1],w[2])or''end
local cF=zCc(4628);
local function dE()local q=a.st
local a1=q.press
if not a1 then
a1={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=a1
end
return a1
end
local function fa(k)local a1=dE()a1.rng=(a1.rng*16807+11)%100003
return 1+a1.rng//7%k
end
local wH=200
local hB=a.data(322,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function gq(g)return hB:get(g)end
local C7='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function uv(av,h)if not h then return av end
return(av:gsub('{(%a)}',function(o)
local w=h[o]if not w then return nil end
local D={}for j,f in ipairs(w)do D[j]=a.T(f)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local kr,mX,mR={},nil,nil zZz.kr0=kr;zZz.mR1=mR;zZz.mX2=mX;
local function uA()local q=a.st
if zZz.mX2~=q then zZz.kr0,zZz.mX2={},q end
if not q or#zZz.kr0==0 then return end
local O=zZz.kr0
zZz.kr0={}local v=q.diary
if not v then v={};q.diary=v end
for B,f in ipairs(O)do
local u,c0,yM=f[1],f[2],nil
local l=a.newsText(u)local h=u.x
if h and not l:find('{%a}')then u.x=nil end
if not c0 then
l=uv(l,h)c0=u[2]~=0 and'town'or'life'for i4,eC,G2 in C7:gmatch('(%a+)=([^=;]+)=?(1?);')do
if l:find(eC,1,true)then c0,yM=i4,G2~=''and 1 or nil;break end
end
end
v[#v+1]={u[1],c0,a.dump(u),yM}end
if#v>wH then
local F,B2,gk={},#v//3,#v-wH+20
for j=1,B2 do if v[j][4]then gk=gk-1 end end
for j=1,#v do
if j<=B2 and v[j][4]then
elseif gk>0 then gk=gk-1
else F[#F+1]=v[j]end
end
q.diary=F
end
end
function c1.line(u,gn)local b3=a.ru
if(b3 and true or false)~=gn and a.bankMode~='line'then return''end
a.ru=gn
local Y,l=pcall(function()local w=a.parse(u[3],1);return uv(a.newsText(w),w.x)end)a.ru=b3
return Y and l or''
end
a.on('begin',zCc(3871))a.on('clear',function()zZz.kr0,zZz.mX2,zZz.mR1={},nil,nil end)a.on('beforeSave',uA)local G6=a.news
function a.news(bN,aH,...)local q=a.st
if not q then zZz.mR1=nil;return end
local k=q.news
local an=k and k[1]G6(bN,aH,...)local u=q.news and q.news[1]if u and u~=an and q.hero then
if zZz.mX2~=q then zZz.kr0,zZz.mX2={},q end
zZz.kr0[#zZz.kr0+1]={u,zZz.mR1 or false}if#zZz.kr0>=40 then pcall(uA)end
end
zZz.mR1=nil
end
function c1.note(c0,bN,aH,...)
zZz.mR1=c0
a.news(bN,aH,...)end
local function cT(c0,aH,sJ,a4,h)local y3,eF={},{}for j,f in ipairs(sJ)do eF[j]=f;y3[j]='{'..j..'}'end
local l=table.concat(y3,' ')if a4 and#a4>0 then
local F={}for B,f in ipairs(a4)do
if type(f)~='table'then F[#F+1]=f
elseif#eF<9 then eF[#eF+1]=f[1];F[#F+1]='{'..#eF..'}'..f[2]end
end
l=l..' ('..table.concat(F,', ')..')'end
local an=a.st.news[1]zZz.mR1=c0
a.news({l,l},aH,table.unpack(eF))local u=a.st.news[1]if h and u and u~=an then u.x=h end
local i6={}
for j,i in ipairs(eF)do i6[j]=a.T(i)end
return uv(a.F(l,table.unpack(i6)),h)end
c1.tell=cT
local function uE(z)local al
for B,f in ipairs(a.st.hero.pp)do if f.town==z and(not al or f.rel>al.rel)then al=f end end
return al
end
local function tF(ar,c,a4)
if not ar then return a4 or{}end
local b=a.st.hero
a4=a.Self.apply(ar,{as={satiety='food',craft='_',town='_'},town=c,parts=a4,who=ar.trust and uE(c.id)or nil,pay='luck'})if ar.craft and b.skill<40 then b.skill=b.skill+1;a4[#a4+1]={gq('name').skill,' +1'}end
if ar.town then for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=W(f.rel+ar.town,0,100)end end end
return a4
end
local oe=zCc(3633);
local r5=zCc(6203);
local nv=zCc(4638);
local function S()return a.st.hero end
local zG=zCc(4617);
local yU=zCc(2315);
local jT=a.data(327,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")c1.KINDS=jT
c1.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local CA={'grid','motors','air','television','research','influx','revolt','panic'}c1.wave=zCc(2316);
local C3={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local te={epidemic=10,flood=4}local D4={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local C4={harvest={150,125},war={125,125}}local wO={influx=4,crisis=3,war=4}local function ki(bb,z)if bb.town~=0 then return bb.town==z end
local c=a.st.towns[z]return not bb.nat or not c or a.W.natOf(c)==bb.nat
end
local function j8()local a1=a.st and a.st.press;return a1 and a1.ev end
function c1.active(Q,z)local L=j8()if not L then return end
for B,bb in ipairs(L)do if bb.k==Q and ki(bb,z)then return bb end end
end
local function wu(bb)return bb.town==0 and oe(bb.nat or r5())or y.pair(a.st.towns[bb.town])end
c1.spawn=zCc(2317);
local Au=zCc(3637);
local Av=zCc(4883);
do
local gU=zCc(4884);
local aH=zCc(4885);
local je={}for k=1,3 do
je[k]={function(i)return cF(G(gU(i,k)[1]))end,function(i)return Av(gU(i,k),S(),aH(i),c1.active(i.k,i.town))end,can=function(i)return Au(gU(i,k),S(),aH(i))end}
end
local b2=zCc(4886);
local av=zCc(4887);
for k=1,3 do
local D={}for p=1,k do D[p]=je[p]end
aj.def('wev'..k,{t=b2,x=av,o=D})end
end
local HZ=zCc(4618);
local function dZ(O,z,nS)local L,w=j8(),100
if not L or not L[1]then return w end
for B,bb in ipairs(L)do
local A=O[bb.k]if A and ki(bb,z)then w=w*(nS and A[nS]or A)//100 end
end
return w
end
for B,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=V.by[z]local aL=i and i.cost
if i and(type(aL)=='number'and aL>0 or type(aL)=='function')then
local nS=z=='buy_food'and 1 or 2
i.cost=function(c,j)local w=type(aL)=='function'and aL(c,j)or aL
if not j8()or not a.st.press.ev[1]then return w end
if z~='clothes'then w=w*dZ(C4,c.id,nS)//100 end
if c1.active('fair',c.id)then w=w*85//100 end
return w
end
end
end
local Hb=y.wage
function y.wage(c,aL)local w=Hb(c,aL)local L=j8()if L and L[1]then w=w*dZ(D4,c.id)//100 end
return w
end
local Hc=y.yield
y.yield=zCc(6204);
local Ha=E.vacancies
function E.vacancies(c)local F=Ha(c)local L=j8()if L and L[1]then
local o=y.scan(c)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local mS
for B,bb in ipairs(L)do if wO[bb.k]and ki(bb,c.id)then mS=M(mS or 9,wO[bb.k])end end
if mS then for k=#F,1,-1 do if k%mS==0 then table.remove(F,k)end end end
end
end
return F
end
if V.by.apply then
local r3=V.by.apply.test
V.by.apply.test=function(b,c,j,h)
if j8()and c1.active('strike',c.id)then return d(-1931)end
return r3 and r3(b,c,j,h)end
end
local Jj=zCc(2318);
local eb=a.data(344,39,39,nil)local ta=a.data(383,44,44,nil)local nE='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local CK=zCc(4629);
local tf=6
local function pO(k)return a.cap(G(gq('months')[(k-1)%12+1]))..' '..(k-1)//12 end
local function od(_)return(a.st.y0+_//336)*12+_%336//28+1 end
local AE=zCc(4630);
local DZ=a.data(427,52,52,nil)local xc,wN={0,0,18,32},{18,0,14,20}local DR={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local oR=a.data(479,8,8,nil)local CX={'0XS','0XS'}local t3=zCc(4631);
local zD=zCc(4632);
local z6=zCc(4639);
local bI=zCc(4633);
local re=zCc(4634);
local Eg=zCc(6205);
for z,c0 in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=c0,mins=10,cost=R,tire=0,from=0,to=a.DAY+1,name=c0=='ads'and{'0XT','0XT'}or{'0XU','0XU'},
test=zCc(4635),run=zCc(6206)}V.list[#V.list+1]=i;V.by[z]=i
end
local kN=zCc(4636);
local wP=a.data(487,72,72,nil)local qI='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'c1.DAILY,c1.ADS=wP,oR
local fP={'0Ea','0Ea'}local Gp=zCc(2319);
function c1.happen(b8,y5)local a1,b,c=dE(),S(),E.town()if b.army and not y5 then return end
local fC=Gp(b,c,b8,a1)local j=y5
if not j then
local c2,g={},0
for bW in qI:gmatch('([^;]*);')do
g=g+1
local Y,aN=true,false
for r in bW:gmatch('%w+')do
if not fC[r]then Y=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aN=true end
end
for B,n in ipairs(a1.recent)do if n==g then Y=false end end
if Y then
c2[#c2+1]=g
if aN then c2[#c2+1]=g end
end
end
if#c2==0 then return end
j=c2[fa(#c2)]
end
local v=wP:get(j)if not v then return end
a1.recent[#a1.recent+1]=j
if#a1.recent>16 then table.remove(a1.recent,1)end
local x,C=uE(c.id),b.job
local zF=C and y.at(a.st.towns[C.town],C.plot)local h={c={y.pair(c)},f=x and{aa.pairs(x)}or{{'0Z3','0Z3'}},w={zF and zF.name or fP}}
return cT('case',b.town,{v[2]},tF(v[3],c),h)end
local function gT(b8)local q,b=a.st,S()if not b or b.dead then return end
local a1=dE()local k=od(q.day)if k~=a1.mon then
a1.mon=k
if not a1.plan and fa(2)==1 then
local jv={'fair','building','fair','flood','epidemic'}
local z=fa(3)>1 and b.town or fa(#q.towns)local Q=jv[fa(#jv)]if Q=='flood'and J.around(q.towns[z],'w')==0 then Q='fair'end
a1.plan={k=Q,town=z,day=q.day+12+fa(14)}end
end
local m=a.year()if not a1.y then a1.y=m
elseif a1.y~=m and a.month()>=3 then
a1.y=m
local j=CK(m)if j then c1.note('world',eb:get(j)[2],0)end
end
if a1.ev[1]and not b.ill then
local a9=0
for B,bb in ipairs(a1.ev)do
if te[bb.k]and ki(bb,b.town)then a9=a9+(bb.guard and te[bb.k]//2 or te[bb.k])end
end
if a9>0 then
if b.food<30 then a9=a9*2 end
if b.clean<20 then a9=a9*2 end
a9=a9*(8-E.q(6))//8
if fa(1000)<=a9 then
yU(b)c1.note('body',{'0Z4','0Z4'},b.town)
end
end
end
local C=b.job
if C and C.out then if q.day<C.out then C.due=0 else C.out=nil end end
a1.gap=a1.gap-1
if a1.gap<=0 and fa(4)==1 then a1.gap=3;c1.happen(b8)end
a1.town=b.town
end
a.on('night',gT)a.on('week',function()local b=a.st and S()if not b or b.dead then return end
Jj()local lU=dE().iss
if lU[1]and lU[#lU].n>=od(a.st.day)-1 then b.paper=a.st.day//7 end
end)if V.by.paper then
for k=#V.list,1,-1 do if V.list[k].id=='paper'then table.remove(V.list,k)end end
V.by.paper=nil
end
local BV=s.tabs
local dq=zCc(3634);
local gF=zCc(3635);
local pG,uU=1,nil zZz.uU3=uU;
s.journalTabs=s.journalTabs or{}
local EU=zCc(3123);
local vs=zCc(3124);
au.journal=function()
uA()local b1,i9={d(-2248),d(-2249)},{EU,vs}for B,u in ipairs(s.journalTabs)do b1[#b1+1]=a.T(u[1]);i9[#i9+1]=u[2]end
if pG>#i9 then pG=1 end
local e={{'h',d(-771)},BV(b1,pG,function(v)pG=v end)}
i9[pG](e)return e
end
au.events=zCc(3636)
s.dealsMore[#s.dealsMore+1]={{'0ZA','0ZA'},'events',function()local L=j8();return L and L[1]~=nil end}
local m_=1 zZz.m_4=m_;
local fQ={} zZz.fQ5=fQ;a.on('begin',function()zZz.fQ5={}end);a.on('clear',function()zZz.fQ5={}end)au.press=zCc(4637)
s.dealsMore[#s.dealsMore+1]={{'0Z7','0Z7'},'press'}s.spotMore[#s.spotMore+1]=zCc(5194)

Sim.coldEnv[2331]=function()return C3,HZ,R,S,a,ag,aj,c1,dE,fa,jT,ki,uE,wu,y end
Sim.coldEnv[3099]=function()return G,a,c1,d,dE,gq,kN,od,pO,s,zZz end
Sim.coldEnv[3611]=function()return Au,Av,E,G,R,S,a,cF,d,dE,dq,gF,jT,ki,s,wu end
Sim.coldEnv[3867]=function()return a,zZz end
Sim.coldEnv[4635]=function()return AE,BV,CA,CK,CX,DR,DZ,E,G,J,P,R,S,V,W,a,aa,ag,bI,c1,cF,cT,d,dE,dq,eb,fa,gF,gq,jT,kN,ki,nE,nv,oR,od,oe,pO,r5,re,s,t3,tF,ta,wN,xc,y,z6,zD,zG,zZz end
Sim.coldEnv[4891]=function()return E,G,P,R,a,aj,cF,d,fa,jT,oe,tF,y,yU,zG end
Sim.coldEnv[5147]=function()return c1,d,s,y end
Sim.coldEnv[6171]=function()return E,Eg,Hc,J,a,ag,c1,d,dE,j8,oR,od,re,t3,tf,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aa,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local au=s.screens
local W,P,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local g8={}a.Talk=g8
local function G(w)return d(w[1],w[2])end
local cF=zCc(4888);
local U={}local function ko()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(559,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local CN={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local Dd={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local tu={0,18,32,46,60}local w1={work=2,town=3,gossip=4,complain=5,praise=6,life=7}g8.tier=zCc(4614);
local oE=zCc(6207);
local va=zCc(6208);
g8.temper,g8.moodOf=oE,va
local y0=zCc(6209);
local m2=zCc(5170);
local ed=zCc(4889);
local Hq=zCc(6210);
local jz=zCc(4890);
local bh=zCc(6211);
local gJ=zCc(6212);
local xM=zCc(6213);
local rW=zCc(6214);
local cj=zCc(6215);
g8.fill=cj
local bI=zCc(6216);
local Ei=zCc(6217);
local B0=zCc(6218);
local zd=zCc(5384);
local function qk(z)return function(b,c,j,f)if not f or not f.rel then return d(-2767)end
local am=bh(f)if am then return am end
if z=='lesson'then
if not f.trade and(f.work==0 or not y.isOpen(c,f.work))then return d(-739)end
if f.rel<12 then return d(-736)end
if b.learnDay==a.st.day then return d(-2768)end
if b.skill>=B0(f)then return d(-2769)end
elseif z=='present'and a.st.day-(f.giftDay or-99)<7 then return d(-2770)end
end
end
local function du(z)return function(b,c,j,f)local _=a.st.day
if z=='lesson'then
b.learnDay=_
a.School.lesson(b,f)b.skill=M(B0(f),b.skill+(f.rel>=55 and 2 or 1))if f.last~=_ then f.rel=W(f.rel+5,0,100);f.last=_ end
return a.F(d(-2771),b.skill)..cj(ak:get('lesson')[_%4+1],f)
elseif z=='present'then
local t,cG=zd(),oE(f)local eY=t[3]:find(tostring(cG),1,true)and 2 or((U.gift or 1)+cG)%5==0 and 0 or 1
local k=eY==0 and-2 or t[eY==2 and 4 or 5]f.giftDay=_
f.rel=W(f.rel+k,0,100)if f.mate and f.love and k>0 then f.love=W(f.love+k//2,0,100)end
return cj(ak:get('gave')[eY+1],f)..' '..a.F(d(-2772),(k>0 and'+'or'')..k)end
return a.F(d(-731),aa.name(f))end
end
local function aI(z,ab,c)c.id,c.cat,c.name,c.test,c.run=z,'people',ab,qk(z),du(z)
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,a.DAY+1
V.list[#V.list+1]=c;V.by[z]=c
end
aI('chat',{'0hL','0hL'},{mins=30,tire=3})aI('lesson',{'0hM','0hM'},{mins=60,tire=7})aI('present',{'0hN','0hN'},{tag='goods',mins=30,cost=function()return zd()[2]*R end})
g8.open=zCc(6219);
local uk=zCc(6220);
local HG=zCc(6221);
g8.say=zCc(6222);
g8.answer=zCc(6223);
local kX=zCc(6224);
local gf=zCc(6225);
local jM=zCc(6226);
local f7=zCc(4625);
local Aq=zCc(6227);
au.people=zCc(4615)
au.person=zCc(4626)
au.talk=zCc(5421)
local nr={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}local gu={4,-2,8,-3,-4,5}local f8=zCc(4891);
local Bc=zCc(3901);
local iY=zCc(6228);
local HR=zCc(4892);
local HQ=zCc(4893);
local vr=zCc(4894);
local An=zCc(4895);
local vH=zCc(6229);
local Hr=zCc(4896);
local function B3(aX,ax,cW)local D={}for j=1,3 do D[j]={function(i)return aX(i,j)end,function(i)return cW(i,j)end,can=ax and function(i)return ax(i,j)end}end
return D
end
aj.def('tk_req',{t={'0hu','0hu'},who=ed,
x=zCc(4897),o=B3(zCc(3902),HQ,HR)})aj.def('tk_pal',{who=ed,t=zCc(4898),
x=zCc(4899),o=B3(zCc(4900),nil,Hr)})local Hs=zCc(5171);
local DX={money=1215,bet=1540,blood=625}a.on('week',zCc(2320))a.on('night',function()local q,b=a.st,a.st.hero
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
local f=ed(D)if not f then table.remove(A.owed,j)
elseif D.k==2 then
if aj.push('tk_pal',m2(f,{k=a.rnd(100)<=61+f.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,j)end
else
local h,m=aa.pairs(f)local k=vH(D.town,D.amt)if k<D.full then a.news({'0hy','0hy'},0,h,m,a.money(k),a.money(D.full))
else a.news({'0hz','0hz'},0,h,m,a.money(k))end
table.remove(A.owed,j)end
end
end
end)
Sim.coldEnv[2332]=function()return DX,E,Hs,M,P,R,a,aj,ak,ko,m2 end
Sim.coldEnv[3868]=function()return Bc,E,G,a,ak,d,f8 end
Sim.coldEnv[4636]=function()return E,V,a,aa,bh,d,f7,g8,gf,jM,jz,s,y end
Sim.coldEnv[4892]=function()return An,Bc,E,G,Hq,M,P,R,W,a,aa,ak,cF,d,ed,f8,g8,gu,iY,jz,nr,vH,vr end
Sim.coldEnv[5148]=function()return E,R,a,ed end
Sim.coldEnv[5404]=function()return Aq,E,G,R,U,V,a,aa,ak,cF,d,f7,g8,gf,jM,kX,y end
Sim.coldEnv[6172]=function()return CN,Dd,E,Ei,G,HG,J,M,P,R,U,V,W,a,aa,ag,ak,bI,cF,cj,d,ed,g8,gJ,ko,m2,oE,rW,s,tu,uk,va,w1,xM,y,y0 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,y,ag,aj,aa=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local W,P,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local kD={}a.Days=kD
local function S()return a.st.hero end
local dZ=zCc(6230);
local pb=a.People.cases
local aJ=zCc(3903);
local bD=zCc(4678);
local pe=zCc(6231);
local d5=E.boss
local q_=zCc(6232);
local d6=zCc(6233);
local xO=false zZz.xO0=xO;
local uG=zCc(4901);
local cT=zCc(4902);
local dP=zCc(4903);
local jW=a.data(621,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local D3=a.data(710,10,10,nil)local DD=a.data(720,7,7,nil)local DS={zCc(6234),zCc(6235),zCc(6236),}local Hk=zCc(4904);
kD.spec=zCc(3904);
local r7=zCc(3905);
local du=zCc(4905);
local ch=zCc(3906);
local function AC(n_)return setmetatable({t=function(i)local v=r7(n_ or i.id);return v and a.T(v.t)or''end,x=function(i)local v=r7(n_ or i.id)if not v then return''end
local l=aJ(v.x,i)local A=v.more
if A then l=l..'\n'..aJ(A[(a.year()+#(n_ or i.id))%#A+1],i)end
return l
end,who=function(i)return bD(i)end,},{__index=function(B,g)if g~='o'then return end
local i=ch()local z=n_ or i and i.id
local v=z and r7(z)if not v then return end
local F={}for j,D in ipairs(v.o)do
local bW=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and kD.spec(D[2])F[j]={mark=D.mark,function(h)local L=aJ(D[1],h);return o and L..' · '..a.Check.word((a.Check.odds(o)))or L end,function(h)return du(v,D,n_ and{id=n_}or h)end,can=bW and function()return dP(bW)end or nil}
end
return F
end})end
aj.def('day',AC())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
aj.def(z,AC(z))end
local tp,xj,s6,w_,xn={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local xp={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=tp,plant=tp,sawmill=tp,mine={'d_press','q_find'},market=xj,shop=xj,store={'d_change','d_queue','d_penny'},tavern=s6,cafe=s6,restaurant=s6,bank={'d_penny'},hospital=w_,clinic=w_,
school=xn,college=xn,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local lv={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local ns={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fP={'d_strike','d_invent'}local xk={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local w0={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
kD.TRADE,kD.STREET,kD.WORK,kD.HOLIDAYS=xp,xk,fP,w0
local tm=10
kD.page=r7
local function yk(q)q=q or a.st
local v=q.days
if not v then
local _=q.day
v={n=_+12,v=_+20,h=_+30,r=_+3,last=_-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
local a5=1 zZz.a51=a5;
local function gy(z,dW,bT)local Z=a.st.seen[z]if Z and a.st.day-Z<=dW*zZz.a51 then return false end
if bT and(bT<(lv[z]or 1)or bT>(ns[z]or 4))then return false end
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
local qs=zCc(2321);
local aS=zCc(2322);
local oU={45,30,40,30,18,35,18,18,25,25}local ok=zCc(5156);
local Et=zCc(2323);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.health<=0 then return end
local v=yk()local _=q.day
local A,Fc=a.month(),_%28+1
for F0,u in ipairs(w0)do
if u[1]==A and u[2]==Fc then
if not(b.jail or b.army)and aj.waiting()==0 and(a.year()+F0)%2==0 and a.fresh(u[3],q.detail==3 and 3 or 5)and aS(u[3],{},v)then a.fresh(u[3],0,true)end
return
end
end
if b.ill and b.ill.sev==2 or b.health<20 or b.jail or b.army or aj.waiting()>0 or _-v.last<3 then return end
if _-b.day0<12 then return end
if _%7==0 then
if _>=v.v and ok(v)then return end
if _>=v.h and Et(v)then return end
end
if _<v.n or b.inc and _-(b.inc.day or-10)<3 then return end
local N=qs()if N>0 then
local z,dU=qs(a.rnd(N))if z then aS(z,{w=dU or nil},v)end
end
v.n=_+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local cW=a.A and a.A.by.go
if cW then
local aG=cW.run
cW.run=function(b,c,j,h)local av=aG(b,c,j,h)
local b0=h and h.mode and h.mode.id
if(b0=='foot'or b0=='cart')and not b.dead and not(b.jail or b.army)and aj.waiting()==0 then
local v=yk()local _=a.st.day
if _>=v.r and _-v.last>=2 and _-b.day0>=12 then
local z=b0=='foot'and a.rnd(4)or 4+a.rnd(3)
if z==v.rl then z=b0=='foot'and z%4+1 or 5+(z-4)%3 end
local A=a.month()if z==2 and(A<6 or A>8)then z=4 elseif z==3 and a.winter()then z=1 end
if aS('r'..z,{},v)then v.rl=z end
v.r=_+28+a.rnd(28)end
end
return av
end
end

Sim.coldEnv[2333]=function()return R,S,a,aj,fP,gy,xk,xp,y,zZz end
Sim.coldEnv[3869]=function()return D3,DD,R,S,a,aa,d,jW,pb,y end
Sim.coldEnv[4637]=function()return S end
Sim.coldEnv[4893]=function()return DS,E,Hk,M,P,R,S,a,aJ,ag,bD,cT,d,d6,kD,pe,q_,uG,zZz end
Sim.coldEnv[5149]=function()return S,a,aS,oU,tm end
Sim.coldEnv[6173]=function()return E,M,P,R,S,W,a,aJ,bD,cT,d,d5,dZ,uG end
end

end}
