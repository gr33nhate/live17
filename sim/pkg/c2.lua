return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local bv,y,bg=a.W,a.Town,a.hash
local I={big=false}a.Map=I
local a6,P,M,lz=math.floor,math.max,math.min,math.abs
local function aW(w)return a6(w+0.5)end
local V=a.clamp
local eE,ge,C7=82,575,319
local ix,iy={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local ac,gd,cm={},0,0 zZz.gd0=gd;zZz.cm1=cm;zZz.ac2=ac;
local lq,jX={fill=true},{fill=true,color=0}local aT={}local wN=2400
local fF,gs,g5,g6=0,eE,479,ge zZz.g63=g6;zZz.fF4=fF;zZz.gs5=gs;zZz.g56=g5;
local tc={0,0}local ey,ed=tc,nil zZz.ey7=ey;zZz.ed8=ed;
local function is(a1,bi,aY,az,O,t)zZz.fF4,zZz.gs5,zZz.g56,zZz.g63,zZz.ey7,zZz.ed8=a1 or 0,bi or eE,aY or 479,az or ge,O or tc,t
end
local function sj(h,m,r,b,ll,t)local ao,qX=P(zZz.gs5,m),M(zZz.g63+1,m+b)if ao>=qX then return end
if t then return t:rect(h,ao,r,qX-ao,ll==0 and jX or lq)end
if not zZz.ed8 then zZz.ac2[#zZz.ac2+1]={h+zZz.ey7[1],ao+zZz.ey7[2],r,qX-ao,ll};return end
if ll~=3 then
local L,n=P(zZz.fF4,h),M(zZz.g56+1,h+r)if L>=n then return end
h,r=L,n-L
end
for g=1,#zZz.ey7,2 do
zZz.ed8:rect(h+zZz.ey7[g],ao+zZz.ey7[g+1],r,qX-ao,ll==0 and jX or ll==1 and lq or nil)end
end
function aT.cut(h,m,r,b)sj(h,m,r,b,0)end
function aT.ink(h,m,r,b)sj(h,m,r,b,1)end
function aT.box(h,m,r,b)sj(h,m,r,b,3)end
local aX=zCc(4373);
local function fb(j,l,k)return bg(zZz.cm1,j,l)%k+1 end
local function J(j)local o=bv.raw(j);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(j)local o=bv.raw(j);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aC(j)local o=bv.raw(j);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function dv(j)local B,m=bv.xy(j);return m<bv.h//3 and 1 or 2 end
local function FR()return false end
local cb,pi=bv.side,bv.ekey
local C5,qB=560,56
local e3=C5 zZz.e39=e3;
local function qi(t,ap)local B,be=t:polyline(ap)if be=='limit_exceeded'then error(be,0)end
end
local function oz(ap,t)if#ap<4 then return end
if t then return qi(t,ap)end
local ay,w=0,0
for p=1,#zZz.ey7,2 do
local i,e=zZz.ey7[p]-ay,zZz.ey7[p+1]-w
if i~=0 or e~=0 then for g=1,#ap,2 do ap[g],ap[g+1]=ap[g]+i,ap[g+1]+e end end
ay,w=zZz.ey7[p],zZz.ey7[p+1]if zZz.ed8 then qi(zZz.ed8,ap)end
end
if zZz.ed8 then return end
zZz.gd0=zZz.gd0+1
zZz.ac2[#zZz.ac2+1]=a.Iso.pack(ap)end
local function d7(h,m,r,b)zZz.gd0=zZz.gd0+1;aT.ink(h,m,r,b)end
local function ye(aY,az,dk,dl)if aY>=zZz.fF4 and dk>=zZz.fF4 and aY<=zZz.g56 and dk<=zZz.g56 and az>=zZz.gs5 and dl>=zZz.gs5 and az<=zZz.g63 and dl<=zZz.g63 then
return a6(aY+0.5),a6(az+0.5),a6(dk+0.5),a6(dl+0.5)end
local en,jG,bW,b2=0,1,dk-aY,dl-az
for l=1,4 do
local f=l==1 and-bW or l==2 and bW or l==3 and-b2 or b2
local p=l==1 and aY-zZz.fF4 or l==2 and zZz.g56-aY or l==3 and az-zZz.gs5 or zZz.g63-az
if f==0 then if p<0 then return nil end
else
local n=p/f
if f<0 then if n>jG then return nil elseif n>en then en=n end
else if n<en then return nil elseif n<jG then jG=n end end
end
end
return aW(aY+en*bW),aW(az+en*b2),aW(aY+jG*bW),aW(az+jG*b2)
end
local function bX(ap,t)for j=2,#ap,2 do
if ap[j]<zZz.gs5 or ap[j]>zZz.g63 or ap[j-1]<zZz.fF4 or ap[j-1]>zZz.g56 then
local dt={}for C=1,#ap-3,2 do
local h,m,ay,w=ye(ap[C],ap[C+1],ap[C+2],ap[C+3])if h then
if#dt==0 or h~=dt[#dt-1]or m~=dt[#dt]then
oz(dt,t)
dt={h,m}end
dt[#dt+1],dt[#dt+2]=ay,w
end
end
oz(dt,t)return
end
end
oz(ap,t)end
local qa,lk,sd={},nil,false zZz.lk10=lk;zZz.sd11=sd;zZz.qa12=qa;
local function ij(aa,h,m,a_,...)local l=zZz.ed8 and not zZz.sd11 and zZz.qa12[aa]if not l then return a_(...)end
local L,c=h-l[5],m-l[6]
local n,e=L+l[3],c+l[4]if L>zZz.g56 or c>zZz.g63 or n<=zZz.fF4 or e<=zZz.gs5 then return end
local D=l[7]if L<zZz.fF4 or c<zZz.gs5 or n>zZz.g56+1 or e>zZz.g63+1 then
local lT,oA=P(L,zZz.fF4),P(c,zZz.gs5)D={src={x=l[1]+lT-L,y=l[2]+oA-c,w=M(n,zZz.g56+1)-lT,h=M(e,zZz.g63+1)-oA}}L,c=lT,oA
end
for g=1,#zZz.ey7,2 do zZz.ed8:image(l[8],L+zZz.ey7[g],c+zZz.ey7[g+1],D)end
end
local function lY()return{id={},pos={},head={},dest={},prev={}}end
local function hG(dj,i,e)local g=#dj.dest+1
dj.dest[g],dj.prev[g],dj.head[i]=e,dj.head[i],g
end
local function Cg(dj,h,m)local K=(h+64)*4096+m+64
local w=dj.id[K]if not w then w=#dj.pos+1;dj.id[K],dj.pos[w],dj.head[w]=w,K,0 end
return w
end
local function hW(dj,aY,az,dk,dl)aY,az,dk,dl=ye(aY,az,dk,dl)if not aY or(aY==dk and az==dl)then return end
local i,e=Cg(dj,aY,az),Cg(dj,dk,dl)local g=dj.head[i]while g~=0 do
if dj.dest[g]==e then return end
g=dj.prev[g]end
hG(dj,i,e);hG(dj,e,i)
end
local function Az(dj,ap)for g=1,#ap-3,2 do hW(dj,ap[g],ap[g+1],ap[g+2],ap[g+3])end end
local function lJ(dj)local F,dp,kV,ew={},dj.head,dj.dest,dj.prev
local function cQ(w)if#F>=qB*2 then
local h,m=F[#F-1],F[#F]
oz(F);F={h,m}end
local iu=dj.pos[w]F[#F+1]=iu//4096-64;F[#F+1]=iu%4096-64
end
local function eo(w)local g=dp[w]if g==0 then return end
local r=kV[g]dp[w]=ew[g]local ao=dp[r]g=ao
while kV[g]~=w do g=ew[g]end
kV[g],dp[r]=kV[ao],ew[ao]
return r
end
local function qm(l)local q={l}F={};cQ(l)while#q>0 do
local w=q[#q]local r=eo(w)if r then q[#q+1]=r;cQ(r)else
local g=#q-1
while g>0 and dp[q[g]]==0 do g=g-1 end
if g==0 then break end
if#q-g<=24 then for C=#q-1,g,-1 do cQ(q[C])end
else oz(F);F={};cQ(q[g])end
for C=#q,g+1,-1 do q[C]=nil end
end
end
oz(F);F={}end
for w=1,#dj.pos do if dp[w]~=0 and ew[dp[w]]==0 then qm(w)end end
for w=1,#dj.pos do while dp[w]~=0 do qm(w)end end
end
local function pQ()return{id={},x={},y={},nb={},n=0}end
local function AU(n,h,m)
h,m=aW(h),aW(m)local K=(h+2048)*8192+m+2048
local w=n.id[K]if not w then w=n.n+1;n.n=w;n.id[K]=w;n.x[w],n.y[w],n.nb[w]=h,m,{}end
return w
end
local function sh(n,aY,az,dk,dl)local i,e=AU(n,aY,az),AU(n,dk,dl)if i==e then return end
local gC=n.nb[i]for g=1,#gC do if gC[g]==e then return end end
gC[#gC+1]=e;n.nb[e][#n.nb[e]+1]=i
end
local function sn(n,cQ,wt,hq)hq=hq or 3
for w=1,n.n do
local b9,h,m=n.nb[w],n.x[w],n.y[w]if#b9==2 then
local cc,cd=(h+n.x[b9[1]])/2,(m+n.y[b9[1]])/2
local ba,a2=(h+n.x[b9[2]])/2,(m+n.y[b9[2]])/2
local hk,gA=cc,cd
for g=1,hq do
local c=g/hq
local ct=(1-c)*(1-c)*cc+2*c*(1-c)*h+c*c*ba
local bJ=(1-c)*(1-c)*cd+2*c*(1-c)*m+c*c*a2
if g<hq and wt>0 then
local b=(h*31+m*17+g*53)%7-3
ct,bJ=ct+b*wt/3,bJ+((b*5)%7-3)*wt/3
end
cQ(hk,gA,ct,bJ);hk,gA=ct,bJ
end
else
for g=1,#b9 do cQ((h+n.x[b9[g]])/2,(m+n.y[b9[g]])/2,h,m)end
end
end
end
local qW=zCc(5957);
local function yT(ap,h,m,b)local r=aW(b*0.42)local k=#ap
local function f(i,e)ap[k+1],ap[k+2]=i,e;k=k+2 end
f(h-r,m-3);f(h-aW(r*0.35),m-3-a6(b/3));f(h-aW(r*0.72),m-3-a6(b/3))f(h-aW(r*0.2),m-3-a6(b*0.66));f(h-aW(r*0.45),m-3-a6(b*0.66));f(h,m-3-b)
local co=false
for bq=2,b,2 do
local bS=bq<=b/3 and bq/(b/3)*0.45 or bq<=b*0.67 and 0.2+(bq-b/3)/(b/3)*0.52 or 0.35+(bq-b*0.67)/(b/3)*0.65
local i,e=h,h+aW(r*bS)if co then i,e=e,i end
co=not co
f(i,m-3-b+bq);f(e,m-3-b+bq)end
f(h,m-3);f(h,m)end
local function Af(ap,h,m,l)
local k=#ap
local function f(i,e)ap[k+1],ap[k+2]=h+aW(i*l),m+aW(e*l);k=k+2 end
f(-1,0);f(-1,-5);f(-5,-5);f(-7,-8);f(-5,-11);f(-5,-14);f(-1,-16);f(3,-15);f(6,-12);f(7,-8);f(5,-5);f(1,-5)f(5,-6);f(6,-8);f(1,-7);f(6,-10);f(5,-12);f(1,-10);f(1,0)
end
local lm zZz.lm13=lm;
local vY=zCc(2852);
local function bu(h,m,b,pS,FV)if zZz.ed8 and zZz.lk10 and not zZz.sd11 then return ij((pS and'o'or'f')..b,h,m,vY,h,m,b,pS)end
if pS then Af(zZz.lm13,h,m,b/15)else yT(zZz.lm13,h,m,b)end
if not FV then
bX(zZz.lm13)for j=#zZz.lm13,1,-1 do zZz.lm13[j]=nil end
end
end
local function oG(O)local n3=false
if zZz.ed8 and zZz.lk10 then
local c9
for B,c in ipairs(O)do
bu(c[1],c[2],c[3],c[4])
n3=c9 and not n3 and not(c[4]and c9[4])and lz(c[1]-c9[1])<=24 and lz(c[2]-c9[2])<=5
if n3 then bX({c9[1],c9[2],c[1]-(c[4]and 1 or aW(c[3]*0.42)),c[2]-(c[4]and 0 or 3)})end
c9=c
end
return
end
for g,c in ipairs(O)do
local k=O[g+1]
n3=not n3 and k and not(c[4]and k[4])and lz(k[1]-c[1])<=24 and lz(k[2]-c[2])<=5
bu(c[1],c[2],c[3],c[4],n3)end
end
local k2=zCc(2853);
local function Z(h,m,ap)local F={}for g=1,#ap,2 do F[g]=h+ap[g];F[g+1]=m+ap[g+1]end
bX(F)end
local z7=zCc(2854);
local function ke(h,m,r,b)ij('h'..r..'_'..b,h,m,z7,h,m,r,b)end
local cw={}cw.house=zCc(2855);
local xk=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function v9(t,v,h,m)local function hO(e)return e-(e>92 and 41 or 40)end
for g=1,#v[4],4 do
local f,p,r,b=v[4]:byte(g,g+3)local L=h+hO(f)-v[1]local n=M(zZz.g56+1,L+hO(r));L=P(zZz.fF4,L)if n>L then sj(L,m+hO(p)-v[2],n-L,hO(b),0,t)end
end
for r in v[3]:gmatch('%S+')do
local c={r:byte(1,-1)}for g=1,#c,2 do c[g],c[g+1]=hO(c[g])-v[1]+h,hO(c[g+1])-v[2]+m end
bX(c,t)end
end
local xU=zCc(2856);
local function ps(h,m)if zZz.ed8 then return bX(xU(h,m))end
if m>=zZz.gs5+5 and m<=zZz.g63-2 then
zZz.ac2[#zZz.ac2+1]=(h+zZz.ey7[1])*1024+m+zZz.ey7[2]zZz.gd0=zZz.gd0+1
end
end
local E1=zCc(4374);
local pY=zCc(2857);
local lL=zCc(2858);
local function yP(h,m)cw.house(h,m,10,6,5)end
local E2=zCc(2859);
local zm=zCc(2860);
local function mS(ap,D)local F={}for g=1,#ap do
local i,e=ap[P(1,g-1)],ap[M(#ap,g+1)]local na,nb=e[1]-i[1],e[2]-i[2]local ej=P(0.1,(na*na+nb*nb)^0.5)F[#F+1]=ap[g][1]-nb/ej*D;F[#F+1]=ap[g][2]+na/ej*D
end
return F
end
local IH=zCc(2861);
local Di=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function I.pic(t,aa,h,m)local v=Di:get(aa)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local ll=r:byte(1)local c={r:byte(ll<40 and 2 or 1,-1)}for p=1,#c,2 do
local i,e=c[p],c[p+1]c[p],c[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if ll<40 then t:polygon(c,ll==33 and lq or jX)else t:polyline(c)end
end
end
local function IF(c,j,pa)local bK,n=y.pop(c),fb(j,77,6)local sc=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
if not pa then return bK>=1500 and't'..(n%2+1)or'v'..(n%3+1)end
if bK<200 then return'v'..(n%3+1)end
if bK<1200 then return sc and't3'or't'..(n%2+1)end
if c.id==1 then return'c4'end
return sc and n>2 and'c3'or'c'..(n%2+1)end
local zV=zCc(4375);
local function ue(t,f)
local h,m=f[1]+14,f[2]+12
t:circle(h,m,12,jX)t:circle(h,m,10,lq)t:polygon({h-8,m+5,h+8,m+5,h,m+17},lq)t:circle(h,m-3,3,jX)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},jX)end
local v6=zCc(4376);
local function v7(c,j,f7,fJ)local pa=c.cells[1]==j
if f7==0 or f7==1 and pa or j==fJ then return IF(c,j,pa)end
return pa and'mc'or'mt'
end
local function E4(h,m,hE,aa)if zZz.ed8 then return ij('t_'..aa,h,m,function()v9(nil,v6(hE,aa)[1],h,m)end)end
local v=v6(hE,aa)zZz.ac2[#zZz.ac2+1]={h+zZz.ey7[1],m+zZz.ey7[2],v[1],0,5}zZz.gd0=zZz.gd0+v[2]end
local dm zZz.dm14=dm;
local function Ft(cV)
local bl,bA=bv.xy(cV)return V(bl*80+bA%2*40,200,bv.w*80-240),V(bA,3,bv.h-4)end
local function mt(cV)local fq,bA=Ft(cV)return fq-240,bA*69-(C7-eE)end
local function zn(j)local i,e=bv.xy(j)return i*80+e%2*40,e*69
end
local jE,kx={},{} zZz.jE15=jE;zZz.kx16=kx;
local X=setmetatable({},{__mode='v'})local function vV(j)local w,dx,gC=0,J(j)==nil,bv.nat(j)for v=1,6 do
local C=cb(j,v)if C then
if dx~=(J(C)==nil)then w=w|1<<v-1 end
if bv.river(j,C)then w=w|1<<v+5 end
local b9=bv.nat(C)if gC~=b9 and gC>0 and b9>0 then w=w|1<<v+11 end
end
end
zZz.jE15[j]=w
return w
end
local function wn(j,ek)local w=0
for v=1,6 do
local C=cb(j,v)local K=C and pi(j,C)if K then
if ek.road[K]then w=w|1<<v-1 end
if ek.rail[K]then w=w|1<<v+5 end
end
end
zZz.kx16[j]=w
return w
end
local yB=zCc(2862);
local function pU(j,dz,dF)
local i,e=bv.xy(j)return 10.001+(i+0.25+e%2*0.5)*dz,110.001+(e+0.5)*dF
end
function I.spot(j,br,cV)if br then local h,m=pU(j,460/bv.w,452/bv.h);return aW(h),aW(m)end
local fq,fY=mt(cV)local h,m=zn(j)return h-fq,m-fY+eE
end
local la=zCc(2863);
local yC=zCc(2864);
local vL=zCc(4377);
local mH zZz.mH17=mH;
I.quick=false
I.on={true,true,true,true}
local function jK()local dU=0
for g=1,4 do if not I.on[g]then dU=dU|(1<<(g-1))end end
return I.plain and dU|32 or dU
end
local A9=zCc(4368);
I.toggle=zCc(4369);
a.on('load',zCc(5958))a.on('begin',A9)local function ki()local p=I.shot
if p then return p.big,p.center,p.sel end
return I.big,I.center,I.sel,I.pin,I.trace
end
local function hK()local q=a.st
I.center=I.center or q.towns[q.hero.town].cells[1]I.pin=I.pin or q.towns[q.hero.town].cells[1]local jA=a.Raster.able()and not I.quick and not I.layered()local br,cV,B,fJ=ki()
return table.concat({jA and'r'or zZz.e39,jK(),br and 1 or 0,cV,fJ or I.shot.from,I.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':'),jA
end
local cs
local cn zZz.cn18=cn;
local function fw()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local ee=zCc(4378);
local o5=zCc(4379);
local hQ=zCc(4380);
local oU={{24,24,12,21,'f%d',{11,12,13,14,15,16,17},function(b,h,m)vY(h,m,b)end},{24,24,12,21,'o%d',{11,12,13,14,15,16,17},function(b,h,m)vY(h,m,b,true)end},{48,28,24,18,'h%s',{'22_13','19_12','18_12','18_11','15_10','13_9','13_8'},zCc(2865)},{100,76,48,36,'p%d',{1,2},function(g,h,m)lL(g==1,h,m)end},{32,24,6,20,'%s',{'farm'},function(B,h,m)yP(h,m)end},{100,92,50,46,'m%s',{'01','02','03','04','11','12','13','14','21','22','23','24','b1','b2','b3','b4'},zCc(2866)},{100,96,50,50,'t_%s',{'v1','v2','v3','t1','t2','t3','c1','c2','c3','c4'},function(g,h,m)v9(nil,xk:get(g,true),h,m)end}}local to,DD,oP=494,765,397
do
local sb={{1,400,oP,3},{1,400,oP+72,3},{1,400,oP+144,1},{2,200,to+192,2},{1,400,oP+340,1},{1,0,oP,4},{2,0,to,4}}for k,p in ipairs(oU)do
local Z=sb[k]p.at,p.layer={},Z[1]for g=1,#p[6]do p.at[g]=(Z[3]+(g-1)//Z[4]*p[2])*1024+Z[2]+(g-1)%Z[4]*p[1]end
end
end
local kA,jN,iv,h5=40,23,20,33
local jO=iv//2
local iz,mk=-40,-30
local fB,dZ,vg zZz.dZ19=dZ;zZz.fB20=fB;
local ub,uc=0,0
function I.layered()if vg or I.plain or not(ctx and ctx.layers and ctx.layers.create)then return false end
if(ctx.api and ctx.api.minor or 0)<13 then return false end
if zZz.fB20 then return true end
local Y,i,be=pcall(function()return ctx.layers:create(jO*kA,h5*jN)end)local nC
if Y and i then Y,nC,be=pcall(function()return ctx.layers:create(jO*kA,h5*jN)end)end
local e
if Y and i and nC then Y,e,be=pcall(function()return ctx.layers:create(480,to+288)end)end
if Y and i and nC and e then
zZz.fB20,zZz.dZ19={i,nC,have={},whole={}},{img=e}local d5,o=pcall(function()return ctx.layers:create(480,DD)end)zZz.lk10=d5 and o or nil
return true
end
if i then pcall(function()i:release()end)end
if nC then pcall(function()nC:release()end)end
vg=true
if a.Log and a.Log.note then a.Log.note('map: no layers: '..tostring(Y and be or i))end
return false
end
local Bm,Bl
local function F4()local q=a.st
if X.sig~=q or Bm~=q.day then
local w=0
for B,c in ipairs(q.towns)do
local bK=y.pop(c)
local sc=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
w=(w*31+(bK>=1500 and 4 or bK>=1200 and 3 or bK>=200 and 2 or 1)*512+(sc and 256 or 0)+#c.cells*8+bv.natOf(c))%1000003
end
Bm,X.sig,Bl=q.day,q,w
end
return q.seed..':'..(q.sz or 0)..':'..(jK()&14)..':'..Bl
end
local om,dd
local function gu(aa,...)local n,be=om[aa](om,...)if be=='limit_exceeded'and dd>0 then coroutine.yield();n,be=om[aa](om,...)end
if be then error('layer '..aa..': '..tostring(be),0)end
dd=dd+1
return n
end
local ym={}
for B,aa in ipairs({'rect','polyline','polygon','image'})do ym[aa]=function(B,...)return gu(aa,...)end end
local function r1(fI,a_,...)fw()local b1,eF=zZz.ac2,{...}local o8=coroutine.create(function()zZz.cm1=a.st.seed;a_(ym,table.unpack(eF))end)
local Y,be,aP
repeat
Y,be,aP=pcall(function()return fI:draw(function(t)om,dd=t,0
local d5,u=coroutine.resume(o8)if not d5 then error(u,0)end
end)end)until not Y or aP or coroutine.status(o8)=='dead'om=nil
is()zZz.ac2,zZz.dm14,zZz.lm13,zZz.gd0=b1,nil,nil,0
if not Y then error(be,0)end
if aP then error('layer: '..tostring(aP),0)end
end
local ca zZz.ca21=ca;
local mW=zCc(2867);
local function jn()local K,ek=F4(),bv.net()if zZz.fB20.key~=K or X.net~=ek then zZz.fB20.key,X.net,zZz.fB20.have,zZz.fB20.whole,zZz.dZ19.key,zZz.dZ19.done=K,ek,{},{},nil,nil end
end
local ck
ck=zCc(2868);
local function dV(a1,bi,aY,az,r,b)local cK,ff=zZz.fB20.have,zZz.fB20.whole
local aa=(bi*256+a1)*256+(aY-a1)if ff[aa]==cK then return end
for m=bi,az do
local aN,z=m%h5*iv+1,m*256
for h=a1,aY do if cK[aN+h%iv]~=z+h then
local n,e=h,m
while n<aY and n-h+1<r and cK[aN+(n+1)%iv]~=z+n+1 do n=n+1 end
while e<az and e-m+1<b do
local IO,Ej=(e+1)%h5*iv+1,(e+1)*256
for g=h,n do if cK[IO+g%iv]==Ej+g then return h,m,n,e end end
e=e+1
end
return h,m,n,e
end end
end
ff[aa]=cK
end
local function bt(cV)local fq,fY=mt(cV)local h,m=(fq-iz)//kA,(fY-mk)//jN
return h,m,h+11,m+(ge-eE)//jN
end
local yD=zCc(2869);
local function F6(mp)jn()local br,cV=ki()if br then
if zZz.dZ19.key~=zZz.fB20.key then return function()yD(not mp)end,'now'end
if I.shot then return end
end
local a1,bi,aY,az=bt(cV)if not br and dV(a1,bi,aY,az,iv,h5)then
return function()if mp then return ck(dV(a1,bi,aY,az,6,6))end
for B=1,9 do
local i,e,o,v=dV(a1,bi,aY,az,iv,h5)if not i then return end
ck(i,e,o,v)end
end,'now'
end
if I.shot then return end
local ay=ub<0 and a1-7 or ub>0 and a1-1 or a1-4
local w=uc<0 and bi-9 or uc>0 and bi-2 or bi-5
ay=V(ay,0,P(0,bv.w*2+1-iv))w=V(w,0,P(0,bv.h*3+1-h5))local i,e,o,v=dV(ay,w,M(ay+iv-1,bv.w*2),M(w+h5-1,bv.h*3),8,6)if i then return function()ck(i,e,o,v)end,'spare'end
if zZz.dZ19.key~=zZz.fB20.key then return function()yD()end,'spare'end
end
local kj=zCc(2870);
local function ov(t)local br,cV,B,fJ,f0=ki()local b=ge-eE+1
if br then
if zZz.dZ19.key~=zZz.fB20.key then return false end
t:image(zZz.dZ19.img,0,eE,{src={x=0,y=0,w=480,h=ge-eE+1}})else
if dV(bt(cV))then return false end
local fq,fY=mt(cV)local h,m,eB,kd=0,0,jO*kA,h5*jN
while m<b do
local gA=(fY-mk+m)%kd
local fo=M(kd-gA,b-m)
h=0
while h<480 do
local f6,hk=(fq-iz+h)//eB,(fq-iz+h)%eB
local r=M(eB-hk,480-h)t:image(zZz.fB20[f6%2+1],h,eE+m,{src={x=hk,y=gA,w=r,h=fo}})h=h+r
end
m=m+fo
end
end
kj(t,br,cV,fJ,f0)return true
end
function I.try(dT,...)local Y,be=pcall(dT,...)
if Y then return true end
if a.short(be)then error(be,0)end
if a.Log and a.Log.note then a.Log.note('map: layers are off: '..tostring(be))end
I.drop();vg=true
end
function I.board()if I.layered()then return zZz.lk10 end end
function I.paint(a_)return I.try(r1,zZz.lk10,a_)end
function I.next(mp)local q=a.st
if not(q and q.hero)then return end
if not I.quick and I.layered()then
hK()local dT,hg=F6(mp)if not dT then return end
return function()I.try(dT)end,hg
end
local K,jA=hK()if K==zZz.mH17 then return end
if zZz.cn18 and zZz.cn18[1]==K then return zZz.cn18[7]and hQ or o5 end
zZz.cn18=nil
return function()ee(K,jA)end
end
function I.ready()for B=1,5 do local x,hg=I.next();if not x or hg=='spare'then return end;x()end
end
function I.forget()zZz.lm13,zZz.cn18,cs=nil,nil,nil
if I.img then a.Raster.drop(I.img)end
zZz.mH17,I.rec,I.cells,I.img,I.view,zZz.ac2,zZz.dm14=nil,nil,nil,nil,nil,{},nil
end
I.drop=zCc(5959);
function I.leave()if I.img then zZz.cn18=nil else I.forget()end
end
local z8=zCc(4381);
function I.held()return z8()~=nil end
function I.redo()if zZz.fB20 then zZz.fB20.key=nil end end
function I.able()return I.layered()or a.Raster.able()end
local mQ,mR=0,0
local function Be(t)local br,B,dO=ki()if not dO then return end
if br then
local h,m=I.spot(dO,true)t:rect(h-8,m-8,17,17)local z=bv.owner(dO)if z and I.on[1]then
local aa=y.name(a.st.towns[z])
local r=a.U.width(aa,14)+6
local ba,a2=V(h-r//2,2,478-r),M(m+8,ge-16)t:rect(ba,a2,r,17,jX);t:text(ba+3,a2,aa,{font=a.U.font(14)})end
return
end
local h,m=I.spot(dO,false,cs)if h<0 or h>480 or m<107 or m>600 then return end
for Ho=94,84,-5 do
local p,ap=Ho/100,{}
for v=1,7 do local u=(v-1)%6+1;ap[#ap+1]=aW(h+ix[u]*p);ap[#ap+1]=aW(m+iy[u]*p)end
bX(ap,t)end
end
local function r5(t)mQ,mR=0,0
local K,jA=hK()local B,cV=ki()if not I.quick and I.layered()then
cs=cV
jn()if ov(t)then Be(t)end
return
end
if not jA then I.ready()end
cs=cV
if not jA then
elseif K~=zZz.mH17 then
local bW,b2=z8()if not bW then return end
mQ,mR=bW,b2
if bW==0 and b2==0 then cs=I.view[2]end
end
if mQ==0 and mR==0 then
if I.img then t:image(I.img,0,eE)end
vL(t,I.rec)
else
local r,b=480-lz(mQ),ge-eE+1-lz(mR)t:image(I.img,P(0,mQ),eE+P(0,mR),{src={x=P(0,-mQ),y=P(0,-mR),w=r,h=b}})for B,f in ipairs(I.rec)do
local h,m=f[1]+mQ,f[2]+mR
local eB=f[5]==4 and f[3]or a.U.width(f[3],f[4])if h>=0 and h+eB<=480 and m>=eE and m<=ge-30 then
if f[5]==4 then ue(t,{h,m})else t:text(h,m,f[3],{font=a.U.font(f[4])})end
end
end
end
Be(t)end
local sk=false
I.limits=0
I.budget=zCc(5960);
function I.draw(t)local Y,be=pcall(r5,t)if Y then sk=false;return end
if be=='limit_exceeded'then
I.limits=I.limits+1
local b1=zZz.e39
zZz.e39=P(200,zZz.e39*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..b1..' -> '..zZz.e39)end
if zZz.e39<b1 then a.U.redraw()end
return
end
local Iq=I.rec~=nil
I.forget()a.collect()local GZ=type(be)=='string'and(be:find('not enough memory',1,true)or be:find('out of memory',1,true))if sk or not GZ then sk=false;error(be,0)end
if Iq then sk=true;a.U.redraw()else r5(t)end
end
function I.hexAt(h,m)
local al,c6
if I.big and(zZz.mH17 or zZz.dZ19)then
local dz,dF=460/bv.w,452/bv.h
for j=1,bv.w*bv.h do
local ct,bJ=pU(j,dz,dF)local v=(aW(ct)-h)^2+(aW(bJ)-m)^2
if not c6 or v<c6 then al,c6=j,v end
end
if c6 and c6<=20*20 then return al end
return
end
if not cs then return end
for j=1,bv.w*bv.h do
local ct,bJ=I.spot(j,false,cs)local v=(ct-h)^2+(bJ-m)^2
if not c6 or v<c6 then al,c6=j,v end
end
if al and c6<=48*48 then return al end
end
function I.swipe(ay,w)if I.big then return end
if math.abs(ay)>=math.abs(w)and math.abs(ay)<40 then ay=ay<0 and-80 or 80 end
I.move(-aW(ay/80),-aW(w/69))end
function I.move(bW,b2)local h,m=bv.xy(I.center)ub,uc=bW,b2
I.center=bv.idx(V(h+bW,2,bv.w-3),V(m+b2,3,bv.h-4))end

Sim.coldEnv[2835]=function()return Af,Az,E2,E4,FR,G,I,IH,J,M,P,V,X,Z,a,a6,aC,aT,aW,aX,bX,bg,bu,bv,cb,ck,d7,dv,eE,fb,ge,h5,hW,ij,is,iv,ix,iy,iz,jN,jO,jX,k2,kA,ke,lJ,lL,lY,la,lq,mS,mW,mk,oG,oU,pQ,pU,pY,pi,ps,qB,qW,r1,sh,sn,tc,ue,v6,v7,vV,wN,wn,y,yB,yC,yP,yT,z7,zV,zm,zn,zZz end
Sim.coldEnv[4371]=function()return A9,E1,I,V,a,eE,fw,ge,is,jK,jX,ki,lq,lz,mt,qi,ue,v9,vL,wN,xU,xk,yB,yC,zZz end
Sim.coldEnv[5907]=function()return I,aW,bX,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aM={}a.Raster=aM
local J,hA=480,15
local mi=1<<31
local nn='>'..string.rep('I4',hA)local tg=0xFFFFFFFF
function aM.able()return ctx and not aM.broken and ctx.image and ctx.image.decode and true or false
end
aM.new=zCc(4382);
local iS=zCc(4383);
local zG=zCc(4384);
aM.bmp=zCc(4385);
aM.show=zCc(4386);
aM.drop=zCc(4387);
aM.decode=zCc(4388);

Sim.coldEnv[4372]=function()return J,a,aM,hA,iS,mi,nn,tg,zG end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,W,s,ab=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local at=s.screens
local function jI(i,j,h,aF,an)local F={}aF=aF or i.mins
an=an or W.costOf(i,E.town(),j or 0)if W.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(W.start(i))end
if aF>0 then F[#F+1]=a.span(aF)end
if an>0 then F[#F+1]=a.money(an)end
return#F>0 and table.concat(F,' · ')or nil
end
local function e4(i,j,h,aX,ft,eT)if type(i)=='string'then i=W.by[i]end
local am=W.can(i,j,h)local function dt()local Y=W.run(i,j,h)
if Y and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif Y then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif eT then eT()end
end
end
local cW=i.sure and function()s.ask(a.T(i.name)..'?',ft or jI(i,j,h)or'',d(-792),dt)end or dt
return{'b',aX or a.T(i.name),cW,ft or jI(i,j,h),am}end
s.action=e4
s.moneyRow=zCc(3331);
local Ah=zCc(5187);
local F1=zCc(3379);
local hQ=zCc(5394);
local Iu=zCc(5961);
at.start=zCc(5395)
at.gen=zCc(3850)
at.cat=zCc(3380)
at.ask=zCc(3134)
at.home=zCc(4102)
local I,cw=a.Map,a.TownArt
local ns={s={'0D7','0D7'},l={'0D8','0D8'},p={'0D9','0D9'},a={'0DA','0DA'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}local function gf(t,m,b)s.round(8,m,464,b,10,2)end
local function aQ(t,h,m,r,b,aX,a_,hf)s.btn(h,m,r,b,aX,a_,hf)end
at.layers=zCc(4366)
s.mapAt=zCc(5962);
at.spots=zCc(5392)
at.map=zCc(2871)
local dO,hw,pW zZz.hw0=hw;zZz.pW1=pW;zZz.dO2=dO;
local function A0()zZz.dO2,zZz.hw0,zZz.pW1=nil,1,nil end
a.on('begin',A0)a.on('load',A0)local function BF(c)if zZz.pW1~=c.id or not c.cells[zZz.hw0]then zZz.dO2,zZz.hw0,zZz.pW1=nil,1,c.id end
end
s.openWard=zCc(3073);
local Da={townhall=1,station=1,hospital=1,market=1,church=1}local CD={[0]={'0Dh','0Dh'},{'0Di','0Di'},{'0Dj','0Dj'},{'0Dj','0Dj'},{'0Dk','0Dk'},{'0Dk','0Dk'},
{'0Dl','0Dl'},{'0Dl','0Dl'},{'0Dm','0Dm'},{'0Dm','0Dm'},{'0Dn','0Dn'}}local tY=zCc(5188);
local Dq=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local HL=zCc(5383);
local Ax=zCc(5189);
at.place=zCc(3074)
local mp=zCc(2872);
s.heavy.start=zCc(5963)
s.heavy.hero=zCc(5964)
s.heavy.map=function()
if not I.able()then return end
local bL,hg=I.next()if bL then return bL,d(-942),hg or I.held()end
return mp()end
s.heavy.place=function()local c=E.town()BF(c)if cw.stale(c,zZz.hw0)then
return function()while not cw.step(c,zZz.hw0)and cw.quick()do end end,d(-941),cw.quick()and'now'or nil
end
end
local t6=zCc(5190);
at.spot=zCc(5191)
local wG={{'home',{'0Ee','0Ee'}},{'prod',{'0F0','0F0'}},{'trade',{'043','043'}},{'fun',{'0F1','0F1'}},{'care',{'0F2','0F2'}},{'civic',{'0F3','0F3'}},{'idle',{'0F4','0F4'}},{'land',{'0F5','0F5'}}}
local function x8(c,j)local g,f=y.at(c,j)if not g then return'land'end
if y.stageOf(f)==2 then return'idle'end
return g.cat
end
at.city=zCc(3385)
at.list=zCc(4389)
local mC=1
a.on('begin',function()mC=1 end)a.on('load',function()mC=1 end)at.hero=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(b)..', '..E.age(),24)local qb=not b.home and d(-977)or b.home.town~=b.town and d(-978)
or b.home.own and d(-979)or b.home.kin and d(-980)or b.home.flat and d(-981)or d(-982)if b.job then qb=qb..' · '..a.money(a.Work.weekPay(b,b.job))..d(-983)
elseif b.mayor and q.civ and q.civ.of then qb=qb..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-983)end
s.text(h,m+38,s.wrap(qb,18,380)[1]or'',18)if b.look and a.Face then
a.Face.draw(t,404,m-2,0.62,b.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local b_={d(-984),d(-985),d(-986),d(-987)}for g=1,4 do
local ba=8+(g-1)*117
s.btn(ba,m,113,40,b_[g],function()mC=g;s.page=1 end,false,mC==g)
end
end}}if mC==2 then
e[#e+1]={'r',d(-988),a.cap(a.T(ag.edu[b.edu+1]))}e[#e+1]={'bar',d(-989),b.skill}e[#e+1]={'gap',8}for j=1,6 do
e[#e+1]={'bar',a.T(E.STATS[j][1]),(b.stats and b.stats[j]or 4)*10,b.stats and b.stats[j]or 4}
e[#e+1]={'s',a.T(E.STATS[j][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-990),s.link('rpg')}e[#e+1]={'b',d(-991),s.link('face')}return e
elseif mC==3 and at.family then
local x=at.family()for g=2,#x do e[#e+1]=x[g]end
return e
elseif mC==4 then
local x=at.fate()e[#e+1]={'b',d(-992),s.link('deeds')}for g=3,#x do e[#e+1]=x[g]end
if#x<3 then e[#e+1]={'t',d(-993)}end
return e
end
a.Dashboard.rows(e,b,c)return e
end
local CE={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local s5={{'0FY','0FY'},{'0FZ','0FZ'},{'0Fa','0Fa'},{'0Fb','0Fb'},{'0Fc','0Fc'}}
at.deals=function(cJ)local e={{'h',d(-770)}}local nY={{'g',{d(-932),s.link('work')}},{'g',{d(-812),s.link('home')},{d(-999),s.link('people')}},{'g'},{'g',{d(-963),s.link('city')}},{'g'}}
for B,o in ipairs(W.CATS)do local t=nY[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for B,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=nY[CE[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cv=type(cJ)=='number'and nY[cJ]
if cv then e[1]={'h',a.T(s5[cJ])};e[#e+1]=cv
else
e[#e+1]={'s',a.T(s5[1])};e[#e+1]=nY[1]local aN={'g'}for k=2,#nY do if#nY[k]>1 then aN[#aN+1]={a.T(s5[k]),function()s.go('deals',k)end}end end
e[#e+1]={'s',d(-1000)};e[#e+1]=aN
end
local b=a.st.hero
local bB=E.rumour(E.town())if not cJ and not E.post(b)and bB then e[#e+1]={'s',a.F(d(-1001),y.name(bB))}end
return e
end
at.dead=zCc(5965)
at.flat=zCc(3646)

Sim.coldEnv[2837]=function()return E,I,J,a,aQ,cw,d,gf,ns,s,y,zZz end
Sim.coldEnv[3093]=function()return Ax,BF,Da,E,J,a,aQ,cw,d,gf,s,y,zZz end
Sim.coldEnv[3349]=function()return E,F1,J,W,a,d,e4,s,wG,x8,y end
Sim.coldEnv[3605]=function()return W,a,d,s,y end
Sim.coldEnv[3861]=function()return a,d end
Sim.coldEnv[4117]=function()return E,W,a,ab,ag,at,d,e4,s,y end
Sim.coldEnv[4373]=function()return E,I,a,d,s,wG,x8,y end
Sim.coldEnv[5141]=function()return Ah,Ax,CD,E,HL,W,a,ag,d,e4,s,t6,tY,y end
Sim.coldEnv[5397]=function()return Dq,E,Iu,a,ab,at,d,hQ,s,y end
Sim.coldEnv[5909]=function()return E,I,a,ag,d,mp,s,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,dH,ab=a.L,a.U,a.Hero,a.Face,a.People
local at=s.screens
local V=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for B,k in ipairs{'creator','letter','face','world','code','origin'}do s.bare[k]=true;s.plain[k]=true end
local t zZz.t0=t;
local function dp(l)s.bold(16,12,l,24);zZz.t0:line(0,50,480,50);zZz.t0:line(0,51,480,51)end
local function cr(h,m,r,b,aX,a_,hf)s.btn(h,m,r-2,b-3,aX,a_,hf)end
local gf=zCc(3603);
local function a7(a_)return{{'img',10,function(o5)zZz.t0=o5;a_()end}}end
local function hu(h,m,r,b,bm,a_)s.round(h,m,r-2,b-3);s.foot(h,m,r-2,b-3);s.chevron(h+r//2,m+b//2-1,bm);s.hit(h,m,r,b,a_)end
local function jC(...)s.scale(...)end
local A3=zCc(3610);
U.reroll=zCc(5966);
local di=zCc(3611);
local du=zCc(3612);
a.years=du
at.creator=zCc(3613)
at.letter=zCc(4372)
at.face=zCc(3638)
local CM={
{1925,{'0GE','0GE'}},{1945,{'0GF','0GF'}},{1970,{'0GG','0GG'}},
{9999,{'0GH','0GH'}},}local lt,np=1900,1960
local s1={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local H9=zCc(5686);
at.world=zCc(5687)
at.code=zCc(3604)

Sim.coldEnv[3606]=function()return A3,E,U,V,a,a7,cr,d,dH,di,dp,du,gf,hu,s,zZz end
Sim.coldEnv[4374]=function()return U,a7,cr,d,dp,gf,s end
Sim.coldEnv[5654]=function()return CM,H9,U,V,a,a7,cr,d,dp,gf,jC,lt,np,s,s1,zZz end
Sim.coldEnv[5910]=function()return A3,E,U,dH end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s=a.L,a.U
local at=s.screens
local aj={defs={}}a.Scene=aj
function aj.def(z,v)if aj.defs[z]then error('duplicate id '..z)end aj.defs[z]=v end
local nc=zCc(4676);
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
local ao=s.stack[#s.stack]if p[1]and ao and not s.bare[ao[1]]and ao[1]~='scene'and ao[1]~='story'then s.go('scene')end
end
local bQ=zCc(4882);
at.scene=zCc(4677)

Sim.coldEnv[4631]=function()return a,aj,bQ,d,nc,s end
Sim.coldEnv[4887]=function()return a,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local hB=a.data(204,0,44,"|hc_field:01|hc_lathe:02|hc_order:03|hc_till:04|hc_quiz:05|hc_seek:06|hc_cut:07|hc_dx:08|hc_scale:09|hc_pipes:0A|hc_ledger:0B|hc_truth:0C|hc_tune:0D|care_4:0E|care_3:0F|care_2:0G|care_1:0H|wk_e1:0I|wk_e2:0J|wk_e3:0K|wk_e4:0L|wk_e5:0M|wk_e6:0N|wk_e7:0O|wk_e8:0P|wk_e9:0Q|wk_tof:0R|wk_j1:0S|wk_j2:0T|wk_j3:0U|wk_j4:0V|wev_flood:0W|wev_harvest:0X|wev_epidemic:0Y|wev_strike:0Z|wev_building:0a|wev_fair:0b|wev_crisis:0c|wev_boom:0d|f_kin_parcel:0e|f_kin_help:0f|war_old:0g|sw_6:0h|sw_7:0i")a.WORDS=hB
function a.gap(k)return k*(1+(a.st.day-a.st.hero.day0)//3360)end
function a.fresh(K,du,dM)local q=a.st
local t=q.pgs or{}local w=t[K]if dM then q.pgs=t;t[K]=((w or 0)>>17)+1<<17|q.day;return true end
return not w or q.day-(w&0x1FFFF)>=du*336*(w>>17)
end
a.vary=zCc(5967);

Sim.coldEnv[5912]=function()return a,hB end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag=a.L,a.U,a.Hero,a.Town,a.W,a.K
local at=s.screens
local P,M,V=math.max,math.min,a.clamp
local bM={}a.Story=bM
local R=40
bM.RATE=R
local function G(w)return w and d(w[1],w[2])or''end
local function S()return a.st.hero end
local cG=zCc(5968);
local n2=zCc(5969);
local xa={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local f=setmetatable({},{__index=zCc(5970),__newindex=zCc(5971)})bM.alone=zCc(5972);
bM.homeless=zCc(5973);
local function Z(aR)return S().town==aR end
local aB=zCc(5974);
local uE=zCc(5975);
local pV=zCc(5976);
local xL=zCc(5977);
local ey=zCc(5978);
local function eD(B,l,d9)return ey(l)>=d9*6 end
bM.shift=zCc(5979);
bM.court=zCc(5980);
a.on('night',function()
local l=a.st.story
if l and l.ch==2 and not l.pend and(l.id=='rebuild'or l.id=='exile'or l.id=='air')and Z(l.home or l.cid)and not a.st.way then
l.localDays=(l.localDays or 0)+1
end
end)local function aw(B,k)cG({mood=k})end
local function bf(aR,k)cG({fame=k},aR)end
local rp=zCc(5981);
local EV=zCc(5982);
local iV=zCc(5983);
local cT=zCc(5984);
local FZ=zCc(5985);
local function aJ(c0,fd,e8)a.news({fd,e8},0)end
local vJ=zCc(5986);
local function d2(k)cG({skill=(k+1)//2})end
local AR=zCc(5987);
local Ch=zCc(5988);
local function vM()return 1 end
local Hi=zCc(5989);
local Gz=zCc(5990);
local f2={{id='plain',story='letter',t={'0J5','0J5'},d={'0J6','0J6'}},
{id='village',story='road',native=true,pick=Ch,t={'0J7','0J7'},d={'0J8','0J8'},go=zCc(5991)},{id='ruins',story='rebuild',native=true,pick=Hi,t={'0J9','0J9'},
d={'0JA','0JA'},go=zCc(5992)},{id='lame',story='own_way',pick=vM,t={'0JB','0JB'},
d={'0JC','0JC'},go=zCc(5993)},{id='face',story='face',pick=vM,t={'0JD','0JD'},
d={'0JE','0JE'},go=zCc(5994)},{id='lungs',story='air',pick=Gz,t={'0JF','0JF'},d={'0JG','0JG'},
go=zCc(5995)},{id='deaf',story='silence',native=true,t={'0JH','0JH'},d={'0JI','0JI'},go=zCc(5996)},{id='debt',story='debt',native=true,t={'0JK','0JK'},d={'0JL','0JL'},
go=zCc(5997)},{id='prison',story='second',t={'0JM','0JM'},d={'0JN','0JN'},
go=zCc(5998)},{id='heir',story='house',t={'0JP','0JP'},
d={'0JQ','0JQ'},go=zCc(5999)},{id='refugee',story='stranger',foreign=true,t={'0JR','0JR'},d={'0JS','0JS'},
go=zCc(6000)},{id='orphan',story='sibling',t={'0JT','0JT'},d={'0JU','0JU'},
go=zCc(6001)},{id='soldier',story='comrade',t={'0JV','0JV'},d={'0JW','0JW'},go=zCc(6002)},{id='sailor',story='shore',t={'0JX','0JX'},d={'0JY','0JY'},
go=zCc(6003)},{id='outcast',story='will',native=true,pick=vM,t={'0Ja','0Ja'},
d={'0Jb','0Jb'},go=zCc(6004)},{id='artist',story='canvas',t={'0Jc','0Jc'},
d={'0Jd','0Jd'},go=zCc(6005)},{id='exile',story='exile',foreign=true,t={'0Je','0Je'},
d={'0Jf','0Jf'},go=zCc(6006)},
{id='farmer',story='land',native=true,pick=Ch,t={'0Jg','0Jg'},d={'0Jh','0Jh'},go=zCc(6007)},}bM.ORIGINS=f2
local kI={lame={{'0Ji','0Ji'},{'0Jj','0Jj'}},
scar={{'0Jk','0Jk'},{'0Jl','0Jl'}},lungs={{'0JF','0JF'},{'0Jm','0Jm'}},
deaf={{'0JH','0JH'},{'0Jn','0Jn'}},shell={{'0Jo','0Jo'},{'0Jp','0Jp'}},
record={{'0Jq','0Jq'},{'0Jr','0Jr'}},foreign={{'0Js','0Js'},{'0Jt','0Jt'}},
}bM.TRAITS=kI
local jQ={{{'0Gk','0Gk'}}}local oW={letter=zCc(6008),road=zCc(6009),rebuild=zCc(6010),own_way=zCc(6011),
face=zCc(6012),
air=zCc(6013),silence=zCc(6014),
debt=zCc(6015),
comrade=zCc(6016),shore=zCc(6017),
will=zCc(6018),
canvas=zCc(6019),exile=zCc(6145),land=zCc(6146),
legacy=zCc(6147),
line=zCc(6148),widowed=zCc(6149),distant=zCc(6150),
second=zCc(6151),house=zCc(6152),
stranger=zCc(6153),sibling=zCc(6154),
}local wQ,gQ='fates.txt',nil zZz.gQ0=gQ;
bM.lived=zCc(6155);
bM.close=zCc(6156);
local xx,xy zZz.xy1=xy;zZz.xx2=xx;
local BD=zCc(6157);
bM.STORIES=oW
bM.kit={NEXT=jQ,p=f,at=Z,pay=aB,calm=aw,fame=bf,train=d2,effect=cG,befriend=cT,near=iV,worked=eD}
local function cE(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
bM.sums=cE
local gp=zCc(6158);
local ck=zCc(6159);
local nD=zCc(6160);
function bM.def()local l=a.st.story;return l and BD(l.id)end
function bM.chapter()local v=bM.def();return v and v[a.st.story.ch]end
function bM.originTitle()local D=f2[a.st.hero.origin or 0];return D and G(D.t)end
bM.start=zCc(6161);
function bM.check()local l,b=a.st and a.st.story,a.st and a.st.hero
if not l or not b or b.dead or l.ended or l.off or l.pend then return false end
local o=bM.chapter()if not o or not o.done or not o.done(f,l)then return false end
l.ch=l.ch+1;l.pend=true
return true
end
function bM.tick()local l=a.st and a.st.story
if not l or not a.st.hero or a.st.hero.dead then return end
bM.check()local ao=s.stack[#s.stack]
if l.pend and not l.off and ao and not s.bare[ao[1]]and ao[1]~='story'then s.go('story')end
end
bM.choose=zCc(6162);
bM.aimText=zCc(5412);
bM.traitLines=zCc(3644);
bM.pickTown=zCc(6163);
bM.begin=zCc(6164);
bM.repay=zCc(6165);
local U=a.Create
s.bare.origin,s.plain.origin=true,true
at.origin=zCc(4406)
at.story=zCc(5413)
at.fate=zCc(3645)

Sim.coldEnv[3609]=function()return G,M,R,S,a,bM,cE,ck,d,gp,kI,nD,oW,s end
Sim.coldEnv[4377]=function()return G,M,U,V,a,bM,cE,d,f2,s end
Sim.coldEnv[5401]=function()return G,R,S,a,bM,ck,d,ey,gp,nD,s end
Sim.coldEnv[5913]=function()return AR,E,EV,J,M,P,R,S,V,Z,a,aB,aJ,ag,aw,bM,bf,cG,cT,d,d2,eD,iV,jQ,n2,pV,rp,uE,vJ,xa,y end
Sim.coldEnv[6169]=function()return BD,E,FZ,G,J,M,P,R,S,V,Z,a,aB,aw,bM,bf,cE,cG,cT,d,d2,eD,f,f2,iV,jQ,n2,oW,rp,vJ,wQ,xL,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,W,s,aq,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local at=s.screens
local a6,M,P,V=math.floor,math.min,math.max,a.clamp
local R=40
local aZ={}a.House=aZ
local cE=zCc(6166);
local xd={{'b',{'0Ov','0Ov'},14,{'0Ow','0Ow'}},{'k',{'0Ox','0Ox'},20,{'0Oy','0Oy'}},
{'l',{'0Oz','0Oz'},18,{'0O+','0O+'}},{'o',{'00j','00j'},28,{'0O-','0O-'}},{'w',{'00T','00T'},48,{'0P0','0P0'}},
{'n',{'0P1','0P1'},30,{'0P2','0P2'}},{'g',{'0P3','0P3'},30,{'0P4','0P4'}},{'f',{'0P5','0P5'},36,{'0P6','0P6'}},
{'r',{'0P7','0P7'},26,{'0P8','0P8'}},{'d',{'0P9','0P9'},34,{'0PA','0PA'}},
{'s',{'0PB','0PB'},70,{'0PC','0PC'},true},{'p',{'0PD','0PD'},95,{'0PE','0PE'},true},
{'a',{'00e','00e'},36,{'0PF','0PF'},true,nil,true},{'c',{'0PG','0PG'},55,{'0PH','0PH'},true,1905,true},
}local je={}for B,v in ipairs(xd)do je[v[1]]=v end
local xo={{'s',{'0PI','0PI'},24,{'0PJ','0PJ'},nil,{'0PK','0PK'}},{'o',{'0PL','0PL'},30,{'0PM','0PM'},nil,{'0PN','0PN'}},
{'f',{'0PO','0PO'},22,{'0PP','0PP'},nil,{'0PQ','0PQ'}},{'y',{'0PR','0PR'},18,{'0PS','0PS'},1925,{'0PT','0PT'}},
}local xc={{'0PU','0PU'},{'0PV','0PV'},{'0PW','0PW'}}local qH={0,60,210}local lw={}for B,ay in ipairs(xo)do lw[ay[1]]=ay end
local C6,ti,th=12,5,5
local jd=a.data(248,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local xu=a.data(292,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local qL=a.data(318,4,4,nil)local function hK(c,j)return c.id*1000+j end
local fN=zCc(4123);
local bU=zCc(6167);
local function zK(n)return bU(n,'[rdsp]')end
local cx=zCc(4124);
local vB=zCc(4125);
local Fk=zCc(6168);
local function AI(cM)local v=je[cM];return v and v[3]*R or 0 end
local lr,wU=14000,140
local wI={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local Fl=zCc(5678);
local dm=zCc(3353);
local tX=zCc(3354);
local xt={}function ag.worth(g)local w=xt[g.id]if not w then local O=jd:get(g.id);w=O and dm(O[1],g)+tX(O[1].up)or false;xt[g.id]=w end
return w or nil
end
local w_=setmetatable({},{__mode="k"})function y.loc(c)local _=a.st and a.st.day or 0
local o=w_[c]if not o or o[1]~=_ then o={_,a.px(V(70+y.pop(c)//60,70,170)*100)//100};w_[c]=o end
return o[2]end
local function q1(w,c)local L=y.loc(c);return w//100*L+w%100*L//100 end
aZ.byLoc=q1
function y.cost(c,g)return q1(ag.cost(g),c)end
local Fc=zCc(4116);
aZ.drawn=zCc(5192);
local dZ=zCc(4117);
local function dW(c,j)local h9=a.st.houses
local ac=h9 and h9[hK(c,j)]if ac and ac.k==c.plots[j]&63 then return ac end
end
local jK=zCc(4118);
local iT=zCc(6169);
local iJ=zCc(6170);
aZ.ensure=iJ
local st=zCc(6171);
local dG=zCc(6172);
local l5=zCc(6173);
local zL=zCc(6174);
local iP=zCc(6175);
aZ.income=iP
local function rF()
local q=a.st
local ae=q and q.hero and q.hero.home
if not(ae and ae.own)then return end
local c=q.towns[ae.town]if not y.isOpen(c,ae.plot)then return end
local g=y.at(c,ae.plot)if not g or g.cap==0 then return end
return jK(c,ae.plot),c,ae.plot
end
local lu={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local xp={stove='s',garden='g',furn='f',power='p',pipes='w'}aZ.has=zCc(6176);
local pX,Jh,kz,vI=y.price,y.fix,y.yield,y.rent
local function wj(c,j)local w=a.st.wall and a.st.wall[hK(c,j)]
return w and w//8==c.plots[j]&63 and w%8 or nil
end
aZ.wallOf=wj
function aZ.walls()return qL end
aZ.setWall=zCc(6177);
y.wear=zCc(6178);
aZ.cost=zCc(4647);
aZ.plan=zCc(4648);
local function nf(c,j)local g=y.at(c,j)
local ac=dW(c,j)local r=wj(c,j)return q1(ac and dm(ac.r,g,r and qL:get(r)[2])+tX(ac.up)or ag.cost(g),c)end
y.price=zCc(3127);
y.fix=zCc(4616);
y.yield=zCc(6179);
function y.rent(c,g,j)local w=vI(c,g,j)local ac=j and dW(c,j)if ac and ac.inv>0 then w=w+w*#ac.up*3//100 end
return w
end
local ww=zCc(4126);
local l3=zCc(6180);
local An=zCc(6181);
local HY=zCc(6182);
local q4=zCc(6183);
local tx=zCc(6184);
local xA=zCc(6185);
local function u7(c)return y.pop(c)>=600 end
local B9=zCc(6186);
local HX=zCc(6187);
local EK=zCc(6188);
local Fb=zCc(6189);
local IQ=zCc(6190);
local Cb=zCc(6191);
local function eT(z,a_)local i=W.by[z]if not i then return end
local dt=i.run
i.run=function(b,c,j,h)local bw=(z=='sell_home'or z=='move_in')and(z=='sell_home'and b.home.plot or h or(W.ownHome(c)))or h
local F=dt(b,c,j,h)a_(c,bw)return F
end
end
local tO=zCc(6192);
local Bs=zCc(6193);
eT('buy',tO);eT('buy_home',tO);eT('move_in',tO)eT('sell',Bs);eT('sell_home',Bs)local function ci()local h9,O=a.st.houses,{}if h9 then for K in pairs(h9)do O[#O+1]=K end end
table.sort(O)return O
end
local ar=zCc(6194);
if aj then
aj.def('house_lodger',{t={'0Qn','0Qn'},x={'0Qo','0Qo'},
o={{{'0Qp','0Qp'},zCc(6195)},{function()return cE(d(-1717))end,zCc(6196)},{{'0Qt','0Qt'},function()ar({mood=-4});return d(-1720)end}}})
end
a.on('week',zCc(2314))a.on('night',function(ca)local b=a.st.hero
if ca~='home'or not b or b.dead then return end
local ac,c=rF()if not ac or c.id~=b.town then return end
local n=ac.r
if bU(n,'b')==0 and b.energy>85 then b.energy=85 end
local ds=(bU(n,'l')>0 and 2 or 0)+(cx(ac,'p')and 2 or 0)+(cx(ac,'o')and 1 or 0)+math.min(3,Fk(ac)//2)+(bU(n,'g')>0 and 1 or 0)+(bU(n,'a')>0 and 3 or 0)-(bU(n,'p')>0 and 2 or 0)if ds~=0 then E.fx({mood=ds})end
if bU(n,'k')>0 then E.fx({food=5})end
if bU(n,'a')>0 or cx(ac,'w')then b.clean=100 end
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
local rO=zCc(4134);
local da=1900 zZz.da0=da;
local cq={}cq.b=zCc(4146);
cq.k=zCc(4147);
cq.l=zCc(4148);
cq.o=zCc(4149);
cq.w=zCc(4150);
cq.n=zCc(6197);
cq.g=zCc(6198);
cq.f=zCc(4151);
cq.r=zCc(4152);
cq.d=zCc(4153);
cq.s=zCc(4154);
cq.p=zCc(4155);
cq.a=zCc(4156);
cq.c=zCc(4157);
cq.A=zCc(4158);
cq.T=zCc(4159);
cq.U=zCc(4160);
cq.J=zCc(4161);
cq.H=zCc(4162);
cq.I=zCc(4163);
cq.K=zCc(4164);
cq.N=zCc(4165);
cq.F=zCc(4166);
cq.O=zCc(4167);
cq.V=zCc(4168);
cq.Z=zCc(4169);
cq.B=zCc(4170);
cq.W=zCc(4171);
cq.M=zCc(4172);
cq.Y=zCc(4173);
cq.R=zCc(4174);
cq.X=zCc(4175);
cq.G=zCc(4176);
cq.Q=zCc(4177);
cq.S=zCc(4178);
cq.E=zCc(4179);
cq.L=zCc(4180);
cq.C=zCc(4181);
cq.D=zCc(4182);
cq.P=zCc(4183);
cq.e=zCc(4184);
local dg,qG=430,136
local er zZz.er1=er;
local zE=zCc(4135);
local ld=zCc(4136);
local Fm=zCc(6199);
local lD=zCc(4137);
local ij=zCc(4138);
local nR=zCc(4139);
function aZ.forget()zZz.er1=nil end
local oY=zCc(4140);
local function HJ(cM)return(oY(cM))end
local BC=zCc(6200);
local Cw=zCc(6201);
local function uL()
local q,a2,g1=a.st,{},{}for B,c in ipairs(q.towns)do
for j=1,#c.plots do
if y.ownerOf(c.plots[j])==2 then
if not a2[c.id]then a2[c.id]={};g1[#g1+1]=c end
local L=a2[c.id];L[#L+1]=j
end
end
end
local ae=q.hero.home
if ae and ae.flat and not a2[ae.town]then a2[ae.town]={};g1[#g1+1]=q.towns[ae.town]end
return a2,g1
end
aZ.holdings=uL
at.estates=zCc(3632)
s.dealsMore[#s.dealsMore+1]={{'0RG','0RG'},'estates',function()local B,g1=uL();return#g1>0 end}s.spotMore[#s.spotMore+1]=zCc(5193)
local bE={} zZz.bE2=bE;local dC=zCc(4185);
local ce=zCc(4141);
local a7=zCc(4142);
at.house=zCc(4143)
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
Sim.coldEnv[2330]=function()return E,M,R,a,ag,bU,ci,cx,dG,dW,iJ,iP,iT,rF,st,y end
Sim.coldEnv[3098]=function()return nf,pX,y end
Sim.coldEnv[3354]=function()return Fl,R,lr,lw,wI,wU end
Sim.coldEnv[3610]=function()return BC,a,d,iJ,jK,jd,s,uL,y end
Sim.coldEnv[4122]=function()return B9,BC,Cb,Cw,E,EK,Fb,Fc,Fm,HJ,HX,HY,IQ,M,P,R,V,W,a,a6,a7,aZ,af,ag,aq,bD,bO,bz,cI,ce,cq,cx,d,dC,dM,dW,dZ,dg,ex,fN,gZ,h6,hK,hQ,iJ,iP,iT,ij,is,jK,jd,je,lD,ld,lw,nR,oY,q4,qG,qH,rO,s,tx,u7,vB,ww,xA,xc,xd,xo,xu,y,zE,zK,zZz end
Sim.coldEnv[4634]=function()return dm,jd,nf,q1,qL,tX,y end
Sim.coldEnv[5146]=function()return d,iJ,jd,s,y end
Sim.coldEnv[5658]=function()return AI,a,je,xu end
Sim.coldEnv[6170]=function()return AI,An,B9,C6,E,M,P,R,a,a6,aZ,af,ag,ar,bD,bU,bz,cI,cx,d,dG,dW,dZ,fN,gZ,h6,hK,iJ,iP,iT,jK,je,kz,l3,l5,lr,lu,lw,q4,qH,qL,rF,st,th,ti,tx,u7,vB,wI,wU,wj,ww,xp,y,zK,zL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag,W,aj,ab=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local at=s.screens
local V,P,M=a.clamp,math.max,math.min
local c1={}a.Press=c1
local R=a.Story and a.Story.RATE or 40
local function G(w)return w and d(w[1],w[2])or''end
local cE=zCc(4628);
local function dE()local q=a.st
local a0=q.press
if not a0 then
a0={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=a0
end
return a0
end
local function e7(k)local a0=dE()a0.rng=(a0.rng*16807+11)%100003
return 1+a0.rng//7%k
end
local wD=200
local hB=a.data(322,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function gp(g)return hB:get(g)end
local CU='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function us(av,h)if not h then return av end
return(av:gsub('{(%a)}',function(o)
local w=h[o]if not w then return nil end
local D={}for j,f in ipairs(w)do D[j]=a.T(f)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local ko,mU,mO={},nil,nil zZz.mO0=mO;zZz.mU1=mU;zZz.ko2=ko;
local function ux()local q=a.st
if zZz.mU1~=q then zZz.ko2,zZz.mU1={},q end
if not q or#zZz.ko2==0 then return end
local O=zZz.ko2
zZz.ko2={}local v=q.diary
if not v then v={};q.diary=v end
for B,f in ipairs(O)do
local u,c0,yG=f[1],f[2],nil
local l=a.newsText(u)local h=u.x
if h and not l:find('{%a}')then u.x=nil end
if not c0 then
l=us(l,h)c0=u[2]~=0 and'town'or'life'for i3,eC,GM in CU:gmatch('(%a+)=([^=;]+)=?(1?);')do
if l:find(eC,1,true)then c0,yG=i3,GM~=''and 1 or nil;break end
end
end
v[#v+1]={u[1],c0,a.dump(u),yG}end
if#v>wD then
local F,BQ,gk={},#v//3,#v-wD+20
for j=1,BQ do if v[j][4]then gk=gk-1 end end
for j=1,#v do
if j<=BQ and v[j][4]then
elseif gk>0 then gk=gk-1
else F[#F+1]=v[j]end
end
q.diary=F
end
end
function c1.line(u,fd)local b1=a.ru
if(b1 and true or false)~=fd and a.bankMode~='line'then return''end
a.ru=fd
local Y,l=pcall(function()local w=a.parse(u[3],1);return us(a.newsText(w),w.x)end)a.ru=b1
return Y and l or''
end
a.on('begin',zCc(3871))a.on('clear',function()zZz.ko2,zZz.mU1,zZz.mO0={},nil,nil end)a.on('beforeSave',ux)local GQ=a.news
function a.news(bN,aH,...)local q=a.st
if not q then zZz.mO0=nil;return end
local k=q.news
local ao=k and k[1]GQ(bN,aH,...)local u=q.news and q.news[1]if u and u~=ao and q.hero then
if zZz.mU1~=q then zZz.ko2,zZz.mU1={},q end
zZz.ko2[#zZz.ko2+1]={u,zZz.mO0 or false}if#zZz.ko2>=40 then pcall(ux)end
end
zZz.mO0=nil
end
function c1.note(c0,bN,aH,...)
zZz.mO0=c0
a.news(bN,aH,...)end
local function cS(c0,aH,sG,a4,h)local yX,eF={},{}for j,f in ipairs(sG)do eF[j]=f;yX[j]='{'..j..'}'end
local l=table.concat(yX,' ')if a4 and#a4>0 then
local F={}for B,f in ipairs(a4)do
if type(f)~='table'then F[#F+1]=f
elseif#eF<9 then eF[#eF+1]=f[1];F[#F+1]='{'..#eF..'}'..f[2]end
end
l=l..' ('..table.concat(F,', ')..')'end
local ao=a.st.news[1]zZz.mO0=c0
a.news({l,l},aH,table.unpack(eF))local u=a.st.news[1]if h and u and u~=ao then u.x=h end
local i5={}
for j,i in ipairs(eF)do i5[j]=a.T(i)end
return us(a.F(l,table.unpack(i5)),h)end
c1.tell=cS
local function uB(z)local al
for B,f in ipairs(a.st.hero.pp)do if f.town==z and(not al or f.rel>al.rel)then al=f end end
return al
end
local function tD(ar,c,a4)
if not ar then return a4 or{}end
local b=a.st.hero
a4=a.Self.apply(ar,{as={satiety='food',craft='_',town='_'},town=c,parts=a4,who=ar.trust and uB(c.id)or nil,pay='luck'})if ar.craft and b.skill<40 then b.skill=b.skill+1;a4[#a4+1]={gp('name').skill,' +1'}end
if ar.town then for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=V(f.rel+ar.town,0,100)end end end
return a4
end
local ob=zCc(3633);
local r2=zCc(6202);
local ns=zCc(4638);
local function S()return a.st.hero end
local zx=zCc(4617);
local yN=zCc(2315);
local jP=a.data(327,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")c1.KINDS=jP
c1.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local Cn={'grid','motors','air','television','research','influx','revolt','panic'}c1.wave=zCc(2316);
local CQ={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local td={epidemic=10,flood=4}local DP={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local CR={harvest={150,125},war={125,125}}local wK={influx=4,crisis=3,war=4}local function kf(bb,z)if bb.town~=0 then return bb.town==z end
local c=a.st.towns[z]return not bb.nat or not c or a.W.natOf(c)==bb.nat
end
local function j4()local a0=a.st and a.st.press;return a0 and a0.ev end
function c1.active(Q,z)local L=j4()if not L then return end
for B,bb in ipairs(L)do if bb.k==Q and kf(bb,z)then return bb end end
end
local function wq(bb)return bb.town==0 and ob(bb.nat or r2())or y.pair(a.st.towns[bb.town])end
c1.spawn=zCc(2317);
local Ai=zCc(3637);
local Aj=zCc(4883);
do
local gU=zCc(4884);
local aH=zCc(4885);
local jc={}for k=1,3 do
jc[k]={function(i)return cE(G(gU(i,k)[1]))end,function(i)return Aj(gU(i,k),S(),aH(i),c1.active(i.k,i.town))end,can=function(i)return Ai(gU(i,k),S(),aH(i))end}
end
local b0=zCc(4886);
local av=zCc(4887);
for k=1,3 do
local D={}for p=1,k do D[p]=jc[p]end
aj.def('wev'..k,{t=b0,x=av,o=D})end
end
local HI=zCc(4618);
local function dY(O,z,nP)local L,w=j4(),100
if not L or not L[1]then return w end
for B,bb in ipairs(L)do
local A=O[bb.k]if A and kf(bb,z)then w=w*(nP and A[nP]or A)//100 end
end
return w
end
for B,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=W.by[z]local aL=i and i.cost
if i and(type(aL)=='number'and aL>0 or type(aL)=='function')then
local nP=z=='buy_food'and 1 or 2
i.cost=function(c,j)local w=type(aL)=='function'and aL(c,j)or aL
if not j4()or not a.st.press.ev[1]then return w end
if z~='clothes'then w=w*dY(CR,c.id,nP)//100 end
if c1.active('fair',c.id)then w=w*85//100 end
return w
end
end
end
local GV=y.wage
function y.wage(c,aL)local w=GV(c,aL)local L=j4()if L and L[1]then w=w*dY(DP,c.id)//100 end
return w
end
local GW=y.yield
y.yield=zCc(6203);
local GU=E.vacancies
function E.vacancies(c)local F=GU(c)local L=j4()if L and L[1]then
local o=y.scan(c)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local mP
for B,bb in ipairs(L)do if wK[bb.k]and kf(bb,c.id)then mP=M(mP or 9,wK[bb.k])end end
if mP then for k=#F,1,-1 do if k%mP==0 then table.remove(F,k)end end end
end
end
return F
end
if W.by.apply then
local r0=W.by.apply.test
W.by.apply.test=function(b,c,j,h)
if j4()and c1.active('strike',c.id)then return d(-1931)end
return r0 and r0(b,c,j,h)end
end
local I2=zCc(2318);
local ea=a.data(344,39,39,nil)local s7=a.data(383,44,44,nil)local nB='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local Cx=zCc(4629);
local te=6
local function pI(k)return a.cap(G(gp('months')[(k-1)%12+1]))..' '..(k-1)//12 end
local function oa(_)return(a.st.y0+_//336)*12+_%336//28+1 end
local As=zCc(4630);
local DJ=a.data(427,52,52,nil)local w8,wJ={0,0,18,32},{18,0,14,20}local DB={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local oO=a.data(479,8,8,nil)local CJ={'0XS','0XS'}local t1=zCc(4631);
local zu=zCc(4632);
local zW=zCc(4639);
local bI=zCc(4633);
local ra=zCc(4634);
local D0=zCc(6204);
for z,c0 in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=c0,mins=10,cost=R,tire=0,from=0,to=a.DAY+1,name=c0=='ads'and{'0XT','0XT'}or{'0XU','0XU'},
test=zCc(4635),run=zCc(6205)}W.list[#W.list+1]=i;W.by[z]=i
end
local kL=zCc(4636);
local wL=a.data(487,72,72,nil)local qC='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'c1.DAILY,c1.ADS=wL,oO
local fO={'0Ea','0Ea'}local F9=zCc(2319);
function c1.happen(ca,Fr)local a0,b,c=dE(),S(),E.town()local fC=F9(b,c,ca,a0)local j=Fr
if not j then
local c2,g={},0
for bV in qC:gmatch('([^;]*);')do
g=g+1
local Y,aU=true,false
for r in bV:gmatch('%w+')do
if not fC[r]then Y=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aU=true end
end
for B,n in ipairs(a0.recent)do if n==g then Y=false end end
if Y then
c2[#c2+1]=g
if aU then c2[#c2+1]=g end
end
end
if#c2==0 then return end
j=c2[e7(#c2)]end
local v=wL:get(j)if not v then return end
a0.recent[#a0.recent+1]=j
if#a0.recent>16 then table.remove(a0.recent,1)end
local x,C=uB(c.id),b.job
local zw=C and y.at(a.st.towns[C.town],C.plot)local h={c={y.pair(c)},f=x and{ab.pairs(x)}or{{'0Z3','0Z3'}},w={zw and zw.name or fO}}
return cS('case',b.town,{v[2]},tD(v[3],c),h)end
local function gT(ca)local q,b=a.st,S()if not b or b.dead then return end
local a0=dE()local k=oa(q.day)if k~=a0.mon then
a0.mon=k
if not a0.plan and e7(2)==1 then
local k0={'fair','building','fair','flood','epidemic'}
local z=e7(3)>1 and b.town or e7(#q.towns)local Q=k0[e7(#k0)]if Q=='flood'and J.around(q.towns[z],'w')==0 then Q='fair'end
a0.plan={k=Q,town=z,day=q.day+12+e7(14)}end
end
local m=a.year()if not a0.y then a0.y=m
elseif a0.y~=m and a.month()>=3 then
a0.y=m
local j=Cx(m)if j then c1.note('world',ea:get(j)[2],0)end
end
if a0.ev[1]and not b.ill then
local a9=0
for B,bb in ipairs(a0.ev)do
if td[bb.k]and kf(bb,b.town)then a9=a9+(bb.guard and td[bb.k]//2 or td[bb.k])end
end
if a9>0 then
if b.food<30 then a9=a9*2 end
if b.clean<20 then a9=a9*2 end
a9=a9*(8-E.q(6))//8
if e7(1000)<=a9 then
yN(b)c1.note('body',{'0Z4','0Z4'},b.town)
end
end
end
local C=b.job
if C and C.out then if q.day<C.out then C.due=0 else C.out=nil end end
a0.gap=a0.gap-1
if a0.gap<=0 and e7(4)==1 then a0.gap=3;c1.happen(ca)end
a0.town=b.town
end
a.on('night',gT)a.on('week',function()local b=a.st and S()if not b or b.dead then return end
I2()local lS=dE().iss
if lS[1]and lS[#lS].n>=oa(a.st.day)-1 then b.paper=a.st.day//7 end
end)if W.by.paper then
for k=#W.list,1,-1 do if W.list[k].id=='paper'then table.remove(W.list,k)end end
W.by.paper=nil
end
local BI=s.tabs
local dp=zCc(3634);
local gE=zCc(3635);
local pA,uR=1,nil zZz.uR3=uR;
s.journalTabs=s.journalTabs or{}
local EE=zCc(3123);
local vp=zCc(3124);
at.journal=function()
ux()local b_,i7={d(-2248),d(-2249)},{EE,vp}for B,u in ipairs(s.journalTabs)do b_[#b_+1]=a.T(u[1]);i7[#i7+1]=u[2]end
if pA>#i7 then pA=1 end
local e={{'h',d(-771)},BI(b_,pA,function(v)pA=v end)}
i7[pA](e)return e
end
at.events=zCc(3636)
s.dealsMore[#s.dealsMore+1]={{'0ZA','0ZA'},'events',function()local L=j4();return L and L[1]~=nil end}
local mX=1 zZz.mX4=mX;
local fQ={} zZz.fQ5=fQ;a.on('begin',function()zZz.fQ5={}end);a.on('clear',function()zZz.fQ5={}end)at.press=zCc(4637)
s.dealsMore[#s.dealsMore+1]={{'0Z7','0Z7'},'press'}s.spotMore[#s.spotMore+1]=zCc(5194)

Sim.coldEnv[2331]=function()return CQ,HI,R,S,a,ag,aj,c1,dE,e7,jP,kf,uB,wq,y end
Sim.coldEnv[3099]=function()return G,a,c1,d,dE,gp,kL,oa,pI,s,zZz end
Sim.coldEnv[3611]=function()return Ai,Aj,E,G,R,S,a,cE,d,dE,dp,gE,jP,kf,s,wq end
Sim.coldEnv[3867]=function()return a,zZz end
Sim.coldEnv[4635]=function()return As,BI,CJ,Cn,Cx,DB,DJ,E,G,J,P,R,S,V,W,a,ab,ag,bI,c1,cE,cS,d,dE,dp,e7,ea,gE,gp,jP,kL,kf,nB,ns,oO,oa,ob,pI,r2,ra,s,s7,t1,tD,w8,wJ,y,zW,zu,zx,zZz end
Sim.coldEnv[4891]=function()return E,G,P,R,a,aj,cE,d,e7,jP,ob,tD,y,yN,zx end
Sim.coldEnv[5147]=function()return c1,d,s,y end
Sim.coldEnv[6171]=function()return D0,E,GW,J,a,ag,c1,d,dE,j4,oO,oa,ra,t1,te,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,W,s,ab,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at=s.screens
local V,P,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local g8={}a.Talk=g8
local function G(w)return d(w[1],w[2])end
local cE=zCc(4888);
local U={}local function kl()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(559,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local Cz={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local C_={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local ts={0,18,32,46,60}local wY={work=2,town=3,gossip=4,complain=5,praise=6,life=7}g8.tier=zCc(4614);
local oB=zCc(6206);
local u8=zCc(6207);
g8.temper,g8.moodOf=oB,u8
local yU=zCc(6208);
local m_=zCc(5170);
local ec=zCc(4889);
local G9=zCc(6209);
local jw=zCc(4890);
local bh=zCc(6210);
local gI=zCc(6211);
local xI=zCc(6212);
local rT=zCc(6213);
local ck=zCc(6214);
g8.fill=ck
local bI=zCc(6215);
local D2=zCc(6216);
local BO=zCc(6217);
local y5=zCc(5384);
local function qe(z)return function(b,c,j,f)if not f or not f.rel then return d(-2767)end
local am=bh(f)if am then return am end
if z=='lesson'then
if f.work==0 or not y.isOpen(c,f.work)then return d(-739)end
if f.rel<12 then return d(-736)end
if b.learnDay==a.st.day then return d(-2768)end
if b.skill>=BO(f)then return d(-2769)end
elseif z=='present'and a.st.day-(f.giftDay or-99)<7 then return d(-2770)end
end
end
local function dt(z)return function(b,c,j,f)local _=a.st.day
if z=='lesson'then
b.learnDay=_
a.School.lesson(b,f)b.skill=M(BO(f),b.skill+(f.rel>=55 and 2 or 1))if f.last~=_ then f.rel=V(f.rel+5,0,100);f.last=_ end
return a.F(d(-2771),b.skill)..ck(ak:get('lesson')[_%4+1],f)
elseif z=='present'then
local t,cF=y5(),oB(f)local eX=t[3]:find(tostring(cF),1,true)and 2 or((U.gift or 1)+cF)%5==0 and 0 or 1
local k=eX==0 and-2 or t[eX==2 and 4 or 5]f.giftDay=_
f.rel=V(f.rel+k,0,100)if f.mate and f.love and k>0 then f.love=V(f.love+k//2,0,100)end
return ck(ak:get('gave')[eX+1],f)..' '..a.F(d(-2772),(k>0 and'+'or'')..k)end
return a.F(d(-731),ab.name(f))end
end
local function aI(z,aa,c)c.id,c.cat,c.name,c.test,c.run=z,'people',aa,qe(z),dt(z)
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,a.DAY+1
W.list[#W.list+1]=c;W.by[z]=c
end
aI('chat',{'0hL','0hL'},{mins=30,tire=3})aI('lesson',{'0hM','0hM'},{mins=60,tire=7})aI('present',{'0hN','0hN'},{tag='goods',mins=30,cost=function()return y5()[2]*R end})
g8.open=zCc(6218);
local uh=zCc(6219);
local Hp=zCc(6220);
g8.say=zCc(6221);
g8.answer=zCc(6222);
local kU=zCc(6223);
local gf=zCc(6224);
local jI=zCc(6225);
local gN=zCc(4625);
local Ae=zCc(6226);
at.people=zCc(4615)
at.person=zCc(4626)
at.talk=zCc(5421)
local no={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}local gt={4,-2,8,-3,-4,5}local f6=zCc(4891);
local A_=zCc(3901);
local iX=zCc(6227);
local HA=zCc(4892);
local Hz=zCc(4893);
local vo=zCc(4894);
local Ab=zCc(4895);
local vE=zCc(6228);
local Ha=zCc(4896);
local function BR(aX,ax,cW)local D={}for j=1,3 do D[j]={function(i)return aX(i,j)end,function(i)return cW(i,j)end,can=ax and function(i)return ax(i,j)end}end
return D
end
aj.def('tk_req',{t={'0hu','0hu'},who=ec,
x=zCc(4897),o=BR(zCc(3902),Hz,HA)})aj.def('tk_pal',{who=ec,t=zCc(4898),
x=zCc(4899),o=BR(zCc(4900),nil,Ha)})local Hb=zCc(5171);
local DH={money=1215,bet=1540,blood=625}a.on('week',zCc(2320))a.on('night',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
for B,f in ipairs(b.pp)do
if f.rel>=55 and not f.fr then
f.fr=true
if not f.kin then a.news({'0hx','0hx'},0,ab.pairs(f))end
elseif f.fr and f.rel<45 then f.fr=nil end
end
local A=q.talk
if not A then return end
for j=#A.owed,1,-1 do
local D=A.owed[j]if q.day>=D.due then
local f=ec(D)if not f then table.remove(A.owed,j)
elseif D.k==2 then
if aj.push('tk_pal',m_(f,{k=a.rnd(100)<=61+f.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,j)end
else
local h,m=ab.pairs(f)local k=vE(D.town,D.amt)if k<D.full then a.news({'0hy','0hy'},0,h,m,a.money(k),a.money(D.full))
else a.news({'0hz','0hz'},0,h,m,a.money(k))end
table.remove(A.owed,j)end
end
end
end)
Sim.coldEnv[2332]=function()return DH,E,Hb,M,P,R,a,aj,ak,kl,m_ end
Sim.coldEnv[3868]=function()return A_,E,G,a,ak,d,f6 end
Sim.coldEnv[4636]=function()return E,W,a,ab,bh,d,g8,gN,gf,jI,jw,s,y end
Sim.coldEnv[4892]=function()return A_,Ab,E,G,G9,M,P,R,V,a,ab,ak,cE,d,ec,f6,g8,gt,iX,jw,no,vE,vo end
Sim.coldEnv[5148]=function()return E,R,a,ec end
Sim.coldEnv[5404]=function()return Ae,E,G,R,U,W,a,ab,ak,cE,d,g8,gN,gf,jI,kU,y end
Sim.coldEnv[6172]=function()return C_,Cz,D2,E,G,Hp,J,M,P,R,U,V,W,a,ab,ag,ak,bI,cE,ck,d,ec,g8,gI,kl,m_,oB,rT,s,ts,u8,uh,wY,xI,y,yU end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,y,ag,aj,ab=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local V,P,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local kB={}a.Days=kB
local function S()return a.st.hero end
local dY=zCc(6229);
local o6=a.People.cases
local aJ=zCc(3903);
local bD=zCc(4678);
local o9=zCc(6230);
local d4=E.boss
local qV=zCc(6231);
local d5=zCc(6232);
local xK=false zZz.xK0=xK;
local uD=zCc(4901);
local cS=zCc(4902);
local dP=zCc(4903);
local jS=a.data(621,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local DO=a.data(710,10,10,nil)local Do=a.data(720,7,7,nil)local DC={zCc(6233),zCc(6234),zCc(6235),}local G3=zCc(4904);
kB.spec=zCc(3904);
local r4=zCc(3905);
local dt=zCc(4905);
local cg=zCc(3906);
local function Aq(nX)return setmetatable({t=function(i)local v=r4(nX or i.id);return v and a.T(v.t)or''end,x=function(i)local v=r4(nX or i.id)if not v then return''end
local l=aJ(v.x,i)local A=v.more
if A then l=l..'\n'..aJ(A[(a.year()+#(nX or i.id))%#A+1],i)end
return l
end,who=function(i)return bD(i)end,},{__index=function(B,g)if g~='o'then return end
local i=cg()local z=nX or i and i.id
local v=z and r4(z)if not v then return end
local F={}for j,D in ipairs(v.o)do
local bV=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and kB.spec(D[2])F[j]={mark=D.mark,function(h)local L=aJ(D[1],h);return o and L..' · '..a.Check.word((a.Check.odds(o)))or L end,function(h)return dt(v,D,nX and{id=nX}or h)end,can=bV and function()return dP(bV)end or nil}
end
return F
end})end
aj.def('day',Aq())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
aj.def(z,Aq(z))end
local tn,xf,s3,wW,xj={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local xl={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=tn,plant=tn,sawmill=tn,mine={'d_press','q_find'},market=xf,shop=xf,store={'d_change','d_queue','d_penny'},tavern=s3,cafe=s3,restaurant=s3,bank={'d_penny'},hospital=wW,clinic=wW,
school=xj,college=xj,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local lt={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local np={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fO={'d_strike','d_invent'}local xg={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local wX={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
kB.TRADE,kB.STREET,kB.WORK,kB.HOLIDAYS=xl,xg,fO,wX
local qD=10
kB.page=r4
local function yf(q)q=q or a.st
local v=q.days
if not v then
local _=q.day
v={n=_+12,v=_+20,h=_+30,r=_+3,last=_-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
local a5=1 zZz.a51=a5;
local function gx(z,dV,bS)local Z=a.st.seen[z]if Z and a.st.day-Z<=dV*zZz.a51 then return false end
if bS and(bS<(lt[z]or 1)or bS>(np[z]or 4))then return false end
if z=='q_frost'or z=='s_night'then return a.winter()end
if z=='q_heat'then local A=a.month();return A>=6 and A<=8 end
if z=='d_night'then return a.winter()and a.year()<1960 end
if z=='d_road'then return a.year()<1960 end
if z=='d_hail'then local A=a.month();return A>=6 and A<=8 end
if z=='d_class'then return a.Hero.age()>=28 end
if z=='s_seat'then return y.pop(a.Hero.town())>=1500 end
if z=='s_woman'then return a.year()<1965 end
if z=='s_kids'then
for B,g in ipairs(a.st.fam and a.st.fam.kids or{})do if not g.away and a.Family.age(g)<=10 then return true end end
return false
end
return z~='q_film'or a.year()>=1910
end
local qm=zCc(2321);
local aQ=zCc(2322);
local oh=zCc(5156);
local Ed=zCc(2323);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.health<=0 then return end
local v=yf()local _=q.day
local A,EW=a.month(),_%28+1
for FL,u in ipairs(wX)do
if u[1]==A and u[2]==EW then
if not(b.jail or b.army)and aj.waiting()==0 and(a.year()+FL)%2==0 and a.fresh(u[3],q.detail==3 and 3 or 5)and aQ(u[3],{},v)then a.fresh(u[3],0,true)end
return
end
end
if b.ill and b.ill.sev==2 or b.health<20 or b.jail or b.army or aj.waiting()>0 or _-v.last<3 then return end
if _-b.day0<12 then return end
if _%7==0 then
if _>=v.v and oh(v)then return end
if _>=v.h and Ed(v)then return end
end
if _<v.n or b.inc and _-(b.inc.day or-10)<3 then return end
local N=qm()if N>0 then
local z,dT=qm(a.rnd(N))if z then aQ(z,{w=dT or nil},v)end
end
v.n=_+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local cW=a.A and a.A.by.go
if cW then
local aG=cW.run
cW.run=function(b,c,j,h)local av=aG(b,c,j,h)local bZ=h and h.mode and h.mode.id
if(bZ=='foot'or bZ=='cart')and not b.dead and not(b.jail or b.army)and aj.waiting()==0 then
local v=yf()local _=a.st.day
if _>=v.r and _-v.last>=2 and _-b.day0>=12 then
local z=bZ=='foot'and a.rnd(4)or 4+a.rnd(3)if z==v.rl then z=bZ=='foot'and z%4+1 or 5+(z-4)%3 end
local A=a.month()if z==2 and(A<6 or A>8)then z=4 elseif z==3 and a.winter()then z=1 end
if aQ('r'..z,{},v)then v.rl=z end
v.r=_+28+a.rnd(28)end
end
return av
end
end

Sim.coldEnv[2333]=function()return R,S,a,aj,fO,gx,xg,xl,y,zZz end
Sim.coldEnv[3869]=function()return DO,Do,R,S,a,ab,d,jS,o6,y end
Sim.coldEnv[4637]=function()return S end
Sim.coldEnv[4893]=function()return DC,E,G3,M,P,R,S,a,aJ,ag,bD,cS,d,d5,kB,o9,qV,uD,zZz end
Sim.coldEnv[5149]=function()return S,a,aQ,qD end
Sim.coldEnv[6173]=function()return E,M,P,R,S,V,a,aJ,bD,cS,d,d4,dY,uD end
end

end}
