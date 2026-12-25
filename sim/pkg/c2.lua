return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local bv,y,bh=a.W,a.Town,a.hash
local I={big=false}a.Map=I
local a6,P,M,lz=math.floor,math.max,math.min,math.abs
local function aW(w)return a6(w+0.5)end
local W=a.clamp
local eF,gc,C6=82,575,319
local ix,iy={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local ac,gb,cm={},0,0 zZz.gb0=gb;zZz.cm1=cm;zZz.ac2=ac;
local lq,jY={fill=true},{fill=true,color=0}local aT={}local wO=2400
local fD,gq,g5,g6=0,eF,479,gc zZz.fD3=fD;zZz.gq4=gq;zZz.g55=g5;zZz.g66=g6;
local s9={0,0}local eA,ef=s9,nil zZz.eA7=eA;zZz.ef8=ef;
local function is(a1,bi,aY,aA,O,u)zZz.fD3,zZz.gq4,zZz.g55,zZz.g66,zZz.eA7,zZz.ef8=a1 or 0,bi or eF,aY or 479,aA or gc,O or s9,u
end
local function sg(h,m,r,b,ll,u)local as,qV=P(zZz.gq4,m),M(zZz.g66+1,m+b)if as>=qV then return end
if u then return u:rect(h,as,r,qV-as,ll==0 and jY or lq)end
if not zZz.ef8 then zZz.ac2[#zZz.ac2+1]={h+zZz.eA7[1],as+zZz.eA7[2],r,qV-as,ll};return end
if ll~=3 then
local L,n=P(zZz.fD3,h),M(zZz.g55+1,h+r)if L>=n then return end
h,r=L,n-L
end
for g=1,#zZz.eA7,2 do
zZz.ef8:rect(h+zZz.eA7[g],as+zZz.eA7[g+1],r,qV-as,ll==0 and jY or ll==1 and lq or nil)end
end
function aT.cut(h,m,r,b)sg(h,m,r,b,0)end
function aT.ink(h,m,r,b)sg(h,m,r,b,1)end
function aT.box(h,m,r,b)sg(h,m,r,b,3)end
local aX=zCc(4373);
local function fb(j,l,k)return bh(zZz.cm1,j,l)%k+1 end
local function J(j)local o=bv.raw(j);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(j)local o=bv.raw(j);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aD(j)local o=bv.raw(j);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function dv(j)local B,m=bv.xy(j);return m<bv.h//3 and 1 or 2 end
local function FP()return false end
local cc,ph=bv.side,bv.ekey
local C4,qz=560,56
local e4=C4 zZz.e49=e4;
local function qg(u,ao)local B,bf=u:polyline(ao)if bf=='limit_exceeded'then error(bf,0)end
end
local function oz(ao,u)if#ao<4 then return end
if u then return qg(u,ao)end
local az,w=0,0
for p=1,#zZz.eA7,2 do
local i,e=zZz.eA7[p]-az,zZz.eA7[p+1]-w
if i~=0 or e~=0 then for g=1,#ao,2 do ao[g],ao[g+1]=ao[g]+i,ao[g+1]+e end end
az,w=zZz.eA7[p],zZz.eA7[p+1]if zZz.ef8 then qg(zZz.ef8,ao)end
end
if zZz.ef8 then return end
zZz.gb0=zZz.gb0+1
zZz.ac2[#zZz.ac2+1]=a.Iso.pack(ao)end
local function d8(h,m,r,b)zZz.gb0=zZz.gb0+1;aT.ink(h,m,r,b)end
local function yf(aY,aA,dk,dl)if aY>=zZz.fD3 and dk>=zZz.fD3 and aY<=zZz.g55 and dk<=zZz.g55 and aA>=zZz.gq4 and dl>=zZz.gq4 and aA<=zZz.g66 and dl<=zZz.g66 then
return a6(aY+0.5),a6(aA+0.5),a6(dk+0.5),a6(dl+0.5)end
local ep,jH,bW,b1=0,1,dk-aY,dl-aA
for l=1,4 do
local f=l==1 and-bW or l==2 and bW or l==3 and-b1 or b1
local p=l==1 and aY-zZz.fD3 or l==2 and zZz.g55-aY or l==3 and aA-zZz.gq4 or zZz.g66-aA
if f==0 then if p<0 then return nil end
else
local n=p/f
if f<0 then if n>jH then return nil elseif n>ep then ep=n end
else if n<ep then return nil elseif n<jH then jH=n end end
end
end
return aW(aY+ep*bW),aW(aA+ep*b1),aW(aY+jH*bW),aW(aA+jH*b1)
end
local function bX(ao,u)for j=2,#ao,2 do
if ao[j]<zZz.gq4 or ao[j]>zZz.g66 or ao[j-1]<zZz.fD3 or ao[j-1]>zZz.g55 then
local dt={}for C=1,#ao-3,2 do
local h,m,az,w=yf(ao[C],ao[C+1],ao[C+2],ao[C+3])if h then
if#dt==0 or h~=dt[#dt-1]or m~=dt[#dt]then
oz(dt,u)
dt={h,m}end
dt[#dt+1],dt[#dt+2]=az,w
end
end
oz(dt,u)return
end
end
oz(ao,u)end
local p8,lk,sa={},nil,false zZz.p810=p8;zZz.lk11=lk;zZz.sa12=sa;
local function ij(aa,h,m,a_,...)local l=zZz.ef8 and not zZz.sa12 and zZz.p810[aa]if not l then return a_(...)end
local L,c=h-l[5],m-l[6]
local n,e=L+l[3],c+l[4]if L>zZz.g55 or c>zZz.g66 or n<=zZz.fD3 or e<=zZz.gq4 then return end
local D=l[7]if L<zZz.fD3 or c<zZz.gq4 or n>zZz.g55+1 or e>zZz.g66+1 then
local lT,oA=P(L,zZz.fD3),P(c,zZz.gq4)D={src={x=l[1]+lT-L,y=l[2]+oA-c,w=M(n,zZz.g55+1)-lT,h=M(e,zZz.g66+1)-oA}}L,c=lT,oA
end
for g=1,#zZz.eA7,2 do zZz.ef8:image(l[8],L+zZz.eA7[g],c+zZz.eA7[g+1],D)end
end
local function lY()return{id={},pos={},head={},dest={},prev={}}end
local function hG(di,i,e)local g=#di.dest+1
di.dest[g],di.prev[g],di.head[i]=e,di.head[i],g
end
local function Cf(di,h,m)local K=(h+64)*4096+m+64
local w=di.id[K]if not w then w=#di.pos+1;di.id[K],di.pos[w],di.head[w]=w,K,0 end
return w
end
local function hW(di,aY,aA,dk,dl)aY,aA,dk,dl=yf(aY,aA,dk,dl)if not aY or(aY==dk and aA==dl)then return end
local i,e=Cf(di,aY,aA),Cf(di,dk,dl)local g=di.head[i]while g~=0 do
if di.dest[g]==e then return end
g=di.prev[g]end
hG(di,i,e);hG(di,e,i)
end
local function Az(di,ao)for g=1,#ao-3,2 do hW(di,ao[g],ao[g+1],ao[g+2],ao[g+3])end end
local function lJ(di)local F,dp,kW,ey={},di.head,di.dest,di.prev
local function cQ(w)if#F>=qz*2 then
local h,m=F[#F-1],F[#F]
oz(F);F={h,m}end
local iu=di.pos[w]F[#F+1]=iu//4096-64;F[#F+1]=iu%4096-64
end
local function eq(w)local g=dp[w]if g==0 then return end
local r=kW[g]dp[w]=ey[g]local as=dp[r]g=as
while kW[g]~=w do g=ey[g]end
kW[g],dp[r]=kW[as],ey[as]
return r
end
local function qk(l)local q={l}F={};cQ(l)while#q>0 do
local w=q[#q]local r=eq(w)if r then q[#q+1]=r;cQ(r)else
local g=#q-1
while g>0 and dp[q[g]]==0 do g=g-1 end
if g==0 then break end
if#q-g<=24 then for C=#q-1,g,-1 do cQ(q[C])end
else oz(F);F={};cQ(q[g])end
for C=#q,g+1,-1 do q[C]=nil end
end
end
oz(F);F={}end
for w=1,#di.pos do if dp[w]~=0 and ey[dp[w]]==0 then qk(w)end end
for w=1,#di.pos do while dp[w]~=0 do qk(w)end end
end
local function pP()return{id={},x={},y={},nb={},n=0}end
local function AU(n,h,m)
h,m=aW(h),aW(m)local K=(h+2048)*8192+m+2048
local w=n.id[K]if not w then w=n.n+1;n.n=w;n.id[K]=w;n.x[w],n.y[w],n.nb[w]=h,m,{}end
return w
end
local function se(n,aY,aA,dk,dl)local i,e=AU(n,aY,aA),AU(n,dk,dl)if i==e then return end
local gB=n.nb[i]for g=1,#gB do if gB[g]==e then return end end
gB[#gB+1]=e;n.nb[e][#n.nb[e]+1]=i
end
local function sk(n,cQ,wu,hq)hq=hq or 3
for w=1,n.n do
local ca,h,m=n.nb[w],n.x[w],n.y[w]if#ca==2 then
local cd,ce=(h+n.x[ca[1]])/2,(m+n.y[ca[1]])/2
local a9,a2=(h+n.x[ca[2]])/2,(m+n.y[ca[2]])/2
local hk,gz=cd,ce
for g=1,hq do
local c=g/hq
local ct=(1-c)*(1-c)*cd+2*c*(1-c)*h+c*c*a9
local bJ=(1-c)*(1-c)*ce+2*c*(1-c)*m+c*c*a2
if g<hq and wu>0 then
local b=(h*31+m*17+g*53)%7-3
ct,bJ=ct+b*wu/3,bJ+((b*5)%7-3)*wu/3
end
cQ(hk,gz,ct,bJ);hk,gz=ct,bJ
end
else
for g=1,#ca do cQ((h+n.x[ca[g]])/2,(m+n.y[ca[g]])/2,h,m)end
end
end
end
local qU=zCc(5959);
local function yT(ao,h,m,b)local r=aW(b*0.42)local k=#ao
local function f(i,e)ao[k+1],ao[k+2]=i,e;k=k+2 end
f(h-r,m-3);f(h-aW(r*0.35),m-3-a6(b/3));f(h-aW(r*0.72),m-3-a6(b/3))f(h-aW(r*0.2),m-3-a6(b*0.66));f(h-aW(r*0.45),m-3-a6(b*0.66));f(h,m-3-b)
local co=false
for bq=2,b,2 do
local bS=bq<=b/3 and bq/(b/3)*0.45 or bq<=b*0.67 and 0.2+(bq-b/3)/(b/3)*0.52 or 0.35+(bq-b*0.67)/(b/3)*0.65
local i,e=h,h+aW(r*bS)if co then i,e=e,i end
co=not co
f(i,m-3-b+bq);f(e,m-3-b+bq)end
f(h,m-3);f(h,m)end
local function Af(ao,h,m,l)
local k=#ao
local function f(i,e)ao[k+1],ao[k+2]=h+aW(i*l),m+aW(e*l);k=k+2 end
f(-1,0);f(-1,-5);f(-5,-5);f(-7,-8);f(-5,-11);f(-5,-14);f(-1,-16);f(3,-15);f(6,-12);f(7,-8);f(5,-5);f(1,-5)f(5,-6);f(6,-8);f(1,-7);f(6,-10);f(5,-12);f(1,-10);f(1,0)
end
local lm zZz.lm13=lm;
local vY=zCc(2852);
local function bu(h,m,b,pQ,FT)if zZz.ef8 and zZz.lk11 and not zZz.sa12 then return ij((pQ and'o'or'f')..b,h,m,vY,h,m,b,pQ)end
if pQ then Af(zZz.lm13,h,m,b/15)else yT(zZz.lm13,h,m,b)end
if not FT then
bX(zZz.lm13)for j=#zZz.lm13,1,-1 do zZz.lm13[j]=nil end
end
end
local function oG(O)local n2=false
if zZz.ef8 and zZz.lk11 then
local c8
for B,c in ipairs(O)do
bu(c[1],c[2],c[3],c[4])
n2=c8 and not n2 and not(c[4]and c8[4])and lz(c[1]-c8[1])<=24 and lz(c[2]-c8[2])<=5
if n2 then bX({c8[1],c8[2],c[1]-(c[4]and 1 or aW(c[3]*0.42)),c[2]-(c[4]and 0 or 3)})end
c8=c
end
return
end
for g,c in ipairs(O)do
local k=O[g+1]
n2=not n2 and k and not(c[4]and k[4])and lz(k[1]-c[1])<=24 and lz(k[2]-c[2])<=5
bu(c[1],c[2],c[3],c[4],n2)end
end
local k3=zCc(2853);
local function _(h,m,ao)local F={}for g=1,#ao,2 do F[g]=h+ao[g];F[g+1]=m+ao[g+1]end
bX(F)end
local z7=zCc(2854);
local function kf(h,m,r,b)ij('h'..r..'_'..b,h,m,z7,h,m,r,b)end
local cw={}cw.house=zCc(2855);
local xm=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function v9(u,v,h,m)local function hO(e)return e-(e>92 and 41 or 40)end
for g=1,#v[4],4 do
local f,p,r,b=v[4]:byte(g,g+3)local L=h+hO(f)-v[1]local n=M(zZz.g55+1,L+hO(r));L=P(zZz.fD3,L)if n>L then sg(L,m+hO(p)-v[2],n-L,hO(b),0,u)end
end
for r in v[3]:gmatch('%S+')do
local c={r:byte(1,-1)}for g=1,#c,2 do c[g],c[g+1]=hO(c[g])-v[1]+h,hO(c[g+1])-v[2]+m end
bX(c,u)end
end
local xW=zCc(2856);
local function pr(h,m)if zZz.ef8 then return bX(xW(h,m))end
if m>=zZz.gq4+5 and m<=zZz.g66-2 then
zZz.ac2[#zZz.ac2+1]=(h+zZz.eA7[1])*1024+m+zZz.eA7[2]zZz.gb0=zZz.gb0+1
end
end
local E_=zCc(4374);
local pW=zCc(2857);
local lL=zCc(2858);
local function yP(h,m)cw.house(h,m,10,6,5)end
local E0=zCc(2859);
local zm=zCc(2860);
local function mS(ao,D)local F={}for g=1,#ao do
local i,e=ao[P(1,g-1)],ao[M(#ao,g+1)]local m9,na=e[1]-i[1],e[2]-i[2]local el=P(0.1,(m9*m9+na*na)^0.5)F[#F+1]=ao[g][1]-na/el*D;F[#F+1]=ao[g][2]+m9/el*D
end
return F
end
local IG=zCc(2861);
local Dh=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function I.pic(u,aa,h,m)local v=Dh:get(aa)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local ll=r:byte(1)local c={r:byte(ll<40 and 2 or 1,-1)}for p=1,#c,2 do
local i,e=c[p],c[p+1]c[p],c[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if ll<40 then u:polygon(c,ll==33 and lq or jY)else u:polyline(c)end
end
end
local function IE(c,j,o9)local bK,n=y.pop(c),fb(j,77,6)local r9=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
if not o9 then return bK>=1500 and't'..(n%2+1)or'v'..(n%3+1)end
if bK<200 then return'v'..(n%3+1)end
if bK<1200 then return r9 and't3'or't'..(n%2+1)end
if c.id==1 then return'c4'end
return r9 and n>2 and'c3'or'c'..(n%2+1)end
local zV=zCc(4375);
local function ue(u,f)
local h,m=f[1]+14,f[2]+12
u:circle(h,m,12,jY)u:circle(h,m,10,lq)u:polygon({h-8,m+5,h+8,m+5,h,m+17},lq)u:circle(h,m-3,3,jY)u:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},jY)end
local v6=zCc(4376);
local function v7(c,j,f5,fH)local o9=c.cells[1]==j
if f5==0 or f5==1 and o9 or j==fH then return IE(c,j,o9)end
return o9 and'mc'or'mt'
end
local function E2(h,m,hE,aa)if zZz.ef8 then return ij('t_'..aa,h,m,function()v9(nil,v6(hE,aa)[1],h,m)end)end
local v=v6(hE,aa)zZz.ac2[#zZz.ac2+1]={h+zZz.eA7[1],m+zZz.eA7[2],v[1],0,5}zZz.gb0=zZz.gb0+v[2]end
local dm zZz.dm14=dm;
local function Fr(cW)
local bl,bA=bv.xy(cW)return W(bl*80+bA%2*40,200,bv.w*80-240),W(bA,3,bv.h-4)end
local function mt(cW)local fo,bA=Fr(cW)return fo-240,bA*69-(C6-eF)end
local function zn(j)local i,e=bv.xy(j)return i*80+e%2*40,e*69
end
local jF,ky={},{} zZz.jF15=jF;zZz.ky16=ky;
local Y=setmetatable({},{__mode='v'})local function vV(j)local w,dx,gB=0,J(j)==nil,bv.nat(j)for v=1,6 do
local C=cc(j,v)if C then
if dx~=(J(C)==nil)then w=w|1<<v-1 end
if bv.river(j,C)then w=w|1<<v+5 end
local ca=bv.nat(C)if gB~=ca and gB>0 and ca>0 then w=w|1<<v+11 end
end
end
zZz.jF15[j]=w
return w
end
local function wo(j,em)local w=0
for v=1,6 do
local C=cc(j,v)local K=C and ph(j,C)if K then
if em.road[K]then w=w|1<<v-1 end
if em.rail[K]then w=w|1<<v+5 end
end
end
zZz.ky16[j]=w
return w
end
local yB=zCc(2862);
local function pS(j,dz,dF)
local i,e=bv.xy(j)return 10.001+(i+0.25+e%2*0.5)*dz,110.001+(e+0.5)*dF
end
function I.spot(j,br,cW)if br then local h,m=pS(j,460/bv.w,452/bv.h);return aW(h),aW(m)end
local fo,fX=mt(cW)local h,m=zn(j)return h-fo,m-fX+eF
end
local la=zCc(2863);
local yC=zCc(2864);
local vL=zCc(4377);
local mH zZz.mH17=mH;
I.quick=false
I.on={true,true,true,true}
local function jL()local dS=0
for g=1,4 do if not I.on[g]then dS=dS|(1<<(g-1))end end
return I.plain and dS|32 or dS
end
local A9=zCc(4368);
I.toggle=zCc(4369);
a.on('load',zCc(5960))a.on('begin',A9)local function kj()local p=I.shot
if p then return p.big,p.center,p.sel end
return I.big,I.center,I.sel,I.pin,I.trace
end
local function hK()local q=a.st
I.center=I.center or q.towns[q.hero.town].cells[1]I.pin=I.pin or q.towns[q.hero.town].cells[1]local jB=a.Raster.able()and not I.quick and not I.layered()local br,cW,B,fH=kj()
return table.concat({jB and'r'or zZz.e49,jL(),br and 1 or 0,cW,fH or I.shot.from,I.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':'),jB
end
local cs
local cn zZz.cn18=cn;
local function fu()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local eg=zCc(4378);
local o4=zCc(4379);
local hQ=zCc(4380);
local oU={{24,24,12,21,'f%d',{11,12,13,14,15,16,17},function(b,h,m)vY(h,m,b)end},{24,24,12,21,'o%d',{11,12,13,14,15,16,17},function(b,h,m)vY(h,m,b,true)end},{48,28,24,18,'h%s',{'22_13','19_12','18_12','18_11','15_10','13_9','13_8'},zCc(2865)},{100,76,48,36,'p%d',{1,2},function(g,h,m)lL(g==1,h,m)end},{32,24,6,20,'%s',{'farm'},function(B,h,m)yP(h,m)end},{100,92,50,46,'m%s',{'01','02','03','04','11','12','13','14','21','22','23','24','b1','b2','b3','b4'},zCc(2866)},{100,96,50,50,'t_%s',{'v1','v2','v3','t1','t2','t3','c1','c2','c3','c4'},function(g,h,m)v9(nil,xm:get(g,true),h,m)end}}local tl,DC,oP=494,765,397
do
local r8={{1,400,oP,3},{1,400,oP+72,3},{1,400,oP+144,1},{2,200,tl+192,2},{1,400,oP+340,1},{1,0,oP,4},{2,0,tl,4}}for k,p in ipairs(oU)do
local _=r8[k]p.at,p.layer={},_[1]for g=1,#p[6]do p.at[g]=(_[3]+(g-1)//_[4]*p[2])*1024+_[2]+(g-1)%_[4]*p[1]end
end
end
local kB,jO,iv,h5=40,23,20,33
local jP=iv//2
local iz,mk=-40,-30
local fz,dY,vh zZz.dY19=dY;zZz.fz20=fz;
local ub,uc=0,0
function I.layered()if vh or I.plain or not(ctx and ctx.layers and ctx.layers.create)then return false end
if(ctx.api and ctx.api.minor or 0)<13 then return false end
if zZz.fz20 then return true end
local U,i,bf=pcall(function()return ctx.layers:create(jP*kB,h5*jO)end)local nB
if U and i then U,nB,bf=pcall(function()return ctx.layers:create(jP*kB,h5*jO)end)end
local e
if U and i and nB then U,e,bf=pcall(function()return ctx.layers:create(480,tl+288)end)end
if U and i and nB and e then
zZz.fz20,zZz.dY19={i,nB,have={},whole={}},{img=e}local d5,o=pcall(function()return ctx.layers:create(480,DC)end)zZz.lk11=d5 and o or nil
return true
end
if i then pcall(function()i:release()end)end
if nB then pcall(function()nB:release()end)end
vh=true
if a.Log and a.Log.note then a.Log.note('map: no layers: '..tostring(U and bf or i))end
return false
end
local Bm,Bl
local function F2()local q=a.st
if Y.sig~=q or Bm~=q.day then
local w=0
for B,c in ipairs(q.towns)do
local bK=y.pop(c)
local r9=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
w=(w*31+(bK>=1500 and 4 or bK>=1200 and 3 or bK>=200 and 2 or 1)*512+(r9 and 256 or 0)+#c.cells*8+bv.natOf(c))%1000003
end
Bm,Y.sig,Bl=q.day,q,w
end
return q.seed..':'..(q.sz or 0)..':'..(jL()&14)..':'..Bl
end
local om,dc
local function gs(aa,...)local n,bf=om[aa](om,...)if bf=='limit_exceeded'and dc>0 then coroutine.yield();n,bf=om[aa](om,...)end
if bf then error('layer '..aa..': '..tostring(bf),0)end
dc=dc+1
return n
end
local ym={}
for B,aa in ipairs({'rect','polyline','polygon','image'})do ym[aa]=function(B,...)return gs(aa,...)end end
local function rZ(fG,a_,...)fu()local bV,eG=zZz.ac2,{...}local o7=coroutine.create(function()zZz.cm1=a.st.seed;a_(ym,table.unpack(eG))end)
local U,bf,aP
repeat
U,bf,aP=pcall(function()return fG:draw(function(u)om,dc=u,0
local d5,t=coroutine.resume(o7)if not d5 then error(t,0)end
end)end)until not U or aP or coroutine.status(o7)=='dead'om=nil
is()zZz.ac2,zZz.dm14,zZz.lm13,zZz.gb0=bV,nil,nil,0
if not U then error(bf,0)end
if aP then error('layer: '..tostring(aP),0)end
end
local cb zZz.cb21=cb;
local mW=zCc(2867);
local function jo()local K,em=F2(),bv.net()if zZz.fz20.key~=K or Y.net~=em then zZz.fz20.key,Y.net,zZz.fz20.have,zZz.fz20.whole,zZz.dY19.key,zZz.dY19.done=K,em,{},{},nil,nil end
end
local ck
ck=zCc(2868);
local function dU(a1,bi,aY,aA,r,b)local cL,fM=zZz.fz20.have,zZz.fz20.whole
local aa=(bi*256+a1)*256+(aY-a1)if fM[aa]==cL then return end
for m=bi,aA do
local aN,z=m%h5*iv+1,m*256
for h=a1,aY do if cL[aN+h%iv]~=z+h then
local n,e=h,m
while n<aY and n-h+1<r and cL[aN+(n+1)%iv]~=z+n+1 do n=n+1 end
while e<aA and e-m+1<b do
local IN,Ei=(e+1)%h5*iv+1,(e+1)*256
for g=h,n do if cL[IN+g%iv]==Ei+g then return h,m,n,e end end
e=e+1
end
return h,m,n,e
end end
end
fM[aa]=cL
end
local function bt(cW)local fo,fX=mt(cW)local h,m=(fo-iz)//kB,(fX-mk)//jO
return h,m,h+11,m+(gc-eF)//jO
end
local yD=zCc(2869);
local function F4(mp)jo()local br,cW=kj()if br then
if zZz.dY19.key~=zZz.fz20.key then return function()yD(not mp)end,'now'end
if I.shot then return end
end
local a1,bi,aY,aA=bt(cW)if not br and dU(a1,bi,aY,aA,iv,h5)then
return function()if mp then return ck(dU(a1,bi,aY,aA,6,6))end
for B=1,9 do
local i,e,o,v=dU(a1,bi,aY,aA,iv,h5)if not i then return end
ck(i,e,o,v)end
end,'now'
end
if I.shot then return end
local az=ub<0 and a1-7 or ub>0 and a1-1 or a1-4
local w=uc<0 and bi-9 or uc>0 and bi-2 or bi-5
az=W(az,0,P(0,bv.w*2+1-iv))w=W(w,0,P(0,bv.h*3+1-h5))local i,e,o,v=dU(az,w,M(az+iv-1,bv.w*2),M(w+h5-1,bv.h*3),8,6)if i then return function()ck(i,e,o,v)end,'spare'end
if zZz.dY19.key~=zZz.fz20.key then return function()yD()end,'spare'end
end
local kk=zCc(2870);
local function ov(u)local br,cW,B,fH,f_=kj()local b=gc-eF+1
if br then
if zZz.dY19.key~=zZz.fz20.key then return false end
u:image(zZz.dY19.img,0,eF,{src={x=0,y=0,w=480,h=gc-eF+1}})else
if dU(bt(cW))then return false end
local fo,fX=mt(cW)local h,m,gm,ke=0,0,jP*kB,h5*jO
while m<b do
local gz=(fX-mk+m)%ke
local fm=M(ke-gz,b-m)
h=0
while h<480 do
local f4,hk=(fo-iz+h)//gm,(fo-iz+h)%gm
local r=M(gm-hk,480-h)u:image(zZz.fz20[f4%2+1],h,eF+m,{src={x=hk,y=gz,w=r,h=fm}})h=h+r
end
m=m+fm
end
end
kk(u,br,cW,fH,f_)return true
end
function I.try(dR,...)local U,bf=pcall(dR,...)
if U then return true end
if a.short(bf)then error(bf,0)end
if a.Log and a.Log.note then a.Log.note('map: layers are off: '..tostring(bf))end
I.drop();vh=true
end
function I.board()if I.layered()then return zZz.lk11 end end
function I.paint(a_)return I.try(rZ,zZz.lk11,a_)end
function I.next(mp)local q=a.st
if not(q and q.hero)then return end
if not I.quick and I.layered()then
hK()local dR,hg=F4(mp)if not dR then return end
return function()I.try(dR)end,hg
end
local K,jB=hK()if K==zZz.mH17 then return end
if zZz.cn18 and zZz.cn18[1]==K then return zZz.cn18[7]and hQ or o4 end
zZz.cn18=nil
return function()eg(K,jB)end
end
function I.ready()for B=1,5 do local x,hg=I.next();if not x or hg=='spare'then return end;x()end
end
function I.forget()zZz.lm13,zZz.cn18,cs=nil,nil,nil
if I.img then a.Raster.drop(I.img)end
zZz.mH17,I.rec,I.cells,I.img,I.view,zZz.ac2,zZz.dm14=nil,nil,nil,nil,nil,{},nil
end
I.drop=zCc(5961);
function I.leave()if I.img then zZz.cn18=nil else I.forget()end
end
local z8=zCc(4381);
function I.held()return z8()~=nil end
function I.redo()if zZz.fz20 then zZz.fz20.key=nil end end
function I.able()return I.layered()or a.Raster.able()end
local mQ,mR=0,0
local function Be(u)local br,B,dN=kj()if not dN then return end
if br then
local h,m=I.spot(dN,true)u:rect(h-8,m-8,17,17)local z=bv.owner(dN)if z and I.on[1]then
local aa=y.name(a.st.towns[z])
local r=a.U.width(aa,14)+6
local a9,a2=W(h-r//2,2,478-r),M(m+8,gc-16)u:rect(a9,a2,r,17,jY);u:text(a9+3,a2,aa,{font=a.U.font(14)})end
return
end
local h,m=I.spot(dN,false,cs)if h<0 or h>480 or m<107 or m>600 then return end
for Hn=94,84,-5 do
local p,ao=Hn/100,{}
for v=1,7 do local t=(v-1)%6+1;ao[#ao+1]=aW(h+ix[t]*p);ao[#ao+1]=aW(m+iy[t]*p)end
bX(ao,u)end
end
local function r2(u)mQ,mR=0,0
local K,jB=hK()local B,cW=kj()if not I.quick and I.layered()then
cs=cW
jo()if ov(u)then Be(u)end
return
end
if not jB then I.ready()end
cs=cW
if not jB then
elseif K~=zZz.mH17 then
local bW,b1=z8()if not bW then return end
mQ,mR=bW,b1
if bW==0 and b1==0 then cs=I.view[2]end
end
if mQ==0 and mR==0 then
if I.img then u:image(I.img,0,eF)end
vL(u,I.rec)
else
local r,b=480-lz(mQ),gc-eF+1-lz(mR)u:image(I.img,P(0,mQ),eF+P(0,mR),{src={x=P(0,-mQ),y=P(0,-mR),w=r,h=b}})for B,f in ipairs(I.rec)do
local h,m=f[1]+mQ,f[2]+mR
local gm=f[5]==4 and f[3]or a.U.width(f[3],f[4])if h>=0 and h+gm<=480 and m>=eF and m<=gc-30 then
if f[5]==4 then ue(u,{h,m})else u:text(h,m,f[3],{font=a.U.font(f[4])})end
end
end
end
Be(u)end
local sh=false
I.limits=0
I.budget=zCc(5962);
function I.draw(u)local U,bf=pcall(r2,u)if U then sh=false;return end
if bf=='limit_exceeded'then
I.limits=I.limits+1
local bV=zZz.e49
zZz.e49=P(200,zZz.e49*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..bV..' -> '..zZz.e49)end
if zZz.e49<bV then a.U.redraw()end
return
end
local Ip=I.rec~=nil
I.forget()a.collect()local GX=type(bf)=='string'and(bf:find('not enough memory',1,true)or bf:find('out of memory',1,true))if sh or not GX then sh=false;error(bf,0)end
if Ip then sh=true;a.U.redraw()else r2(u)end
end
function I.hexAt(h,m)
local al,c5
if I.big and(zZz.mH17 or zZz.dY19)then
local dz,dF=460/bv.w,452/bv.h
for j=1,bv.w*bv.h do
local ct,bJ=pS(j,dz,dF)local v=(aW(ct)-h)^2+(aW(bJ)-m)^2
if not c5 or v<c5 then al,c5=j,v end
end
if c5 and c5<=20*20 then return al end
return
end
if not cs then return end
for j=1,bv.w*bv.h do
local ct,bJ=I.spot(j,false,cs)local v=(ct-h)^2+(bJ-m)^2
if not c5 or v<c5 then al,c5=j,v end
end
if al and c5<=48*48 then return al end
end
function I.swipe(az,w)if I.big then return end
if math.abs(az)>=math.abs(w)and math.abs(az)<40 then az=az<0 and-80 or 80 end
I.move(-aW(az/80),-aW(w/69))end
function I.move(bW,b1)local h,m=bv.xy(I.center)ub,uc=bW,b1
I.center=bv.idx(W(h+bW,2,bv.w-3),W(m+b1,3,bv.h-4))end

Sim.coldEnv[2835]=function()return Af,Az,E0,E2,FP,G,I,IG,J,M,P,W,Y,_,a,a6,aD,aT,aW,aX,bX,bh,bu,bv,cc,ck,d8,dv,eF,fb,gc,h5,hW,ij,is,iv,ix,iy,iz,jO,jP,jY,k3,kB,kf,lJ,lL,lY,la,lq,mS,mW,mk,oG,oU,pP,pS,pW,ph,pr,qU,qz,rZ,s9,se,sk,ue,v6,v7,vV,wO,wo,y,yB,yC,yP,yT,z7,zV,zm,zn,zZz end
Sim.coldEnv[4371]=function()return A9,E_,I,W,a,eF,fu,gc,is,jL,jY,kj,lq,lz,mt,qg,ue,v9,vL,wO,xW,xm,yB,yC,zZz end
Sim.coldEnv[5907]=function()return I,aW,bX,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aM={}a.Raster=aM
local J,hA=480,15
local mi=1<<31
local nm='>'..string.rep('I4',hA)local td=0xFFFFFFFF
function aM.able()return ctx and not aM.broken and ctx.image and ctx.image.decode and true or false
end
aM.new=zCc(4382);
local iT=zCc(4383);
local zG=zCc(4384);
aM.bmp=zCc(4385);
aM.show=zCc(4386);
aM.drop=zCc(4387);
aM.decode=zCc(4388);

Sim.coldEnv[4372]=function()return J,a,aM,hA,iT,mi,nm,td,zG end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,X,s,ab=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local at=s.screens
local function jJ(i,j,h,aG,an)local F={}aG=aG or i.mins
an=an or X.costOf(i,E.town(),j or 0)if X.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(X.start(i))end
if aG>0 then F[#F+1]=a.span(aG)end
if an>0 then F[#F+1]=a.money(an)end
return#F>0 and table.concat(F,' · ')or nil
end
local function e5(i,j,h,aX,fr,eU)if type(i)=='string'then i=X.by[i]end
local am=X.can(i,j,h)local function dt()local U=X.run(i,j,h)
if U and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif U then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif eU then eU()end
end
end
local cX=i.sure and function()s.ask(a.T(i.name)..'?',fr or jJ(i,j,h)or'',d(-792),dt)end or dt
return{'b',aX or a.T(i.name),cX,fr or jJ(i,j,h),am}end
s.action=e5
s.moneyRow=zCc(3331);
local Ah=zCc(5187);
local F_=zCc(3379);
local hQ=zCc(5394);
local It=zCc(5963);
at.start=zCc(5395)
at.gen=zCc(3850)
at.cat=zCc(3380)
at.ask=zCc(3134)
at.home=zCc(4102)
local I,cw=a.Map,a.TownArt
local nr={s={'0D7','0D7'},l={'0D8','0D8'},p={'0D9','0D9'},a={'0DA','0DA'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}local function iF(u,m,b)s.round(8,m,464,b,10,2)end
local function aQ(u,h,m,r,b,aX,a_,hf)s.btn(h,m,r,b,aX,a_,hf)end
at.layers=zCc(4366)
s.mapAt=zCc(5964);
at.spots=zCc(5392)
at.map=zCc(2871)
local dN,hw,pU zZz.hw0=hw;zZz.pU1=pU;zZz.dN2=dN;
local function A0()zZz.dN2,zZz.hw0,zZz.pU1=nil,1,nil end
a.on('begin',A0)a.on('load',A0)local function BF(c)if zZz.pU1~=c.id or not c.cells[zZz.hw0]then zZz.dN2,zZz.hw0,zZz.pU1=nil,1,c.id end
end
s.openWard=zCc(3073);
local C9={townhall=1,station=1,hospital=1,market=1,church=1}local CC={[0]={'0Dh','0Dh'},{'0Di','0Di'},{'0Dj','0Dj'},{'0Dj','0Dj'},{'0Dk','0Dk'},{'0Dk','0Dk'},
{'0Dl','0Dl'},{'0Dl','0Dl'},{'0Dm','0Dm'},{'0Dm','0Dm'},{'0Dn','0Dn'}}local tY=zCc(5188);
local Dp=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local HK=zCc(5383);
local Ax=zCc(5189);
at.place=zCc(3074)
local mp=zCc(2872);
s.heavy.start=zCc(5965)
s.heavy.hero=zCc(5966)
s.heavy.map=function()
if not I.able()then return end
local bM,hg=I.next()if bM then return bM,d(-942),hg or I.held()end
return mp()end
s.heavy.place=function()local c=E.town()BF(c)if cw.stale(c,zZz.hw0)then
return function()while not cw.step(c,zZz.hw0)and cw.quick()do end end,d(-941),cw.quick()and'now'or nil
end
end
local t6=zCc(5190);
at.spot=zCc(5191)
local wH={{'home',{'0Ee','0Ee'}},{'prod',{'0F0','0F0'}},{'trade',{'043','043'}},{'fun',{'0F1','0F1'}},{'care',{'0F2','0F2'}},{'civic',{'0F3','0F3'}},{'idle',{'0F4','0F4'}},{'land',{'0F5','0F5'}}}
local function ya(c,j)local g,f=y.at(c,j)if not g then return'land'end
if y.stageOf(f)==2 then return'idle'end
return g.cat
end
at.city=zCc(3385)
at.list=zCc(4389)
local mC=1
a.on('begin',function()mC=1 end)a.on('load',function()mC=1 end)at.hero=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'img',74,function(u,h,m)s.bold(h,m+2,E.name(b)..', '..E.age(),24)local p9=not b.home and d(-977)or b.home.town~=b.town and d(-978)
or b.home.own and d(-979)or b.home.kin and d(-980)or b.home.flat and d(-981)or d(-982)if b.job then p9=p9..' · '..a.money(a.Work.weekPay(b,b.job))..d(-983)
elseif b.mayor and q.civ and q.civ.of then p9=p9..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-983)end
s.text(h,m+38,s.wrap(p9,18,380)[1]or'',18)if b.look and a.Face then
a.Face.draw(u,404,m-2,0.62,b.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(u,h,m)local b_={d(-984),d(-985),d(-986),d(-987)}for g=1,4 do
local a9=8+(g-1)*117
s.btn(a9,m,113,40,b_[g],function()mC=g;s.page=1 end,false,mC==g)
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
local CD={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local s2={{'0FY','0FY'},{'0FZ','0FZ'},{'0Fa','0Fa'},{'0Fb','0Fb'},{'0Fc','0Fc'}}
at.deals=function(cK)local e={{'h',d(-770)}}local nV={{'g',{d(-932),s.link('work')}},{'g',{d(-812),s.link('home')},{d(-999),s.link('people')}},{'g'},{'g',{d(-963),s.link('city')}},{'g'}}
for B,o in ipairs(X.CATS)do local u=nV[1];u[#u+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for B,t in ipairs(s.dealsMore)do
if not t[3]or t[3]()then local u=nV[CD[t[2]]or 4];u[#u+1]={a.T(t[1]),function()s.go(t[2])end}end
end
local cv=type(cK)=='number'and nV[cK]
if cv then e[1]={'h',a.T(s2[cK])};e[#e+1]=cv
else
e[#e+1]={'s',a.T(s2[1])};e[#e+1]=nV[1]local aN={'g'}for k=2,#nV do if#nV[k]>1 then aN[#aN+1]={a.T(s2[k]),function()s.go('deals',k)end}end end
e[#e+1]={'s',d(-1000)};e[#e+1]=aN
end
local b=a.st.hero
local bB=E.rumour(E.town())if not cK and not E.post(b)and bB then e[#e+1]={'s',a.F(d(-1001),y.name(bB))}end
return e
end
at.dead=zCc(5967)
at.flat=zCc(3646)

Sim.coldEnv[2837]=function()return E,I,J,a,aQ,cw,d,iF,nr,s,y,zZz end
Sim.coldEnv[3093]=function()return Ax,BF,C9,E,J,a,aQ,cw,d,iF,s,y,zZz end
Sim.coldEnv[3349]=function()return E,F_,J,X,a,d,e5,s,wH,y,ya end
Sim.coldEnv[3605]=function()return X,a,d,s,y end
Sim.coldEnv[3861]=function()return a,d end
Sim.coldEnv[4117]=function()return E,X,a,ab,ag,at,d,e5,s,y end
Sim.coldEnv[4373]=function()return E,I,a,d,s,wH,y,ya end
Sim.coldEnv[5141]=function()return Ah,Ax,CC,E,HK,X,a,ag,d,e5,s,t6,tY,y end
Sim.coldEnv[5397]=function()return Dp,E,It,a,ab,at,d,hQ,s,y end
Sim.coldEnv[5909]=function()return E,I,a,ag,d,mp,s,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,dH,ab=a.L,a.U,a.Hero,a.Face,a.People
local at=s.screens
local W=a.clamp
local V={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=V
for B,k in ipairs{'creator','letter','face','world','code','origin'}do s.bare[k]=true;s.plain[k]=true end
local u zZz.u0=u;
local function dp(l)s.bold(16,12,l,24);zZz.u0:line(0,50,480,50);zZz.u0:line(0,51,480,51)end
local function cr(h,m,r,b,aX,a_,hf)s.btn(h,m,r-2,b-3,aX,a_,hf)end
local iF=zCc(3603);
local function bb(a_)return{{'img',10,function(o4)zZz.u0=o4;a_()end}}end
local function hu(h,m,r,b,bm,a_)s.round(h,m,r-2,b-3);s.foot(h,m,r-2,b-3);s.chevron(h+r//2,m+b//2-1,bm);s.hit(h,m,r,b,a_)end
local function jD(...)s.scale(...)end
local A3=zCc(3610);
V.reroll=zCc(5968);
local dh=zCc(3611);
local du=zCc(3612);
a.years=du
at.creator=zCc(3613)
at.letter=zCc(4372)
at.face=zCc(3638)
local CL={
{1925,{'0GE','0GE'}},{1945,{'0GF','0GF'}},{1970,{'0GG','0GG'}},
{9999,{'0GH','0GH'}},}local lt,no=1900,1960
local sZ={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local H8=zCc(5686);
at.world=zCc(5687)
at.code=zCc(3604)

Sim.coldEnv[3606]=function()return A3,E,V,W,a,bb,cr,d,dH,dh,dp,du,hu,iF,s,zZz end
Sim.coldEnv[4374]=function()return V,bb,cr,d,dp,iF,s end
Sim.coldEnv[5654]=function()return CL,H8,V,W,a,bb,cr,d,dp,iF,jD,lt,no,s,sZ,zZz end
Sim.coldEnv[5910]=function()return A3,E,V,dH end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s=a.L,a.U
local at=s.screens
local aj={defs={}}a.Scene=aj
function aj.def(z,v)if aj.defs[z]then error('duplicate id '..z)end aj.defs[z]=v end
local nb=zCc(4676);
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
local as=s.stack[#s.stack]if p[1]and as and not s.bare[as[1]]and as[1]~='scene'and as[1]~='story'then s.go('scene')end
end
local bQ=zCc(4882);
at.scene=zCc(4677)

Sim.coldEnv[4631]=function()return a,aj,bQ,d,nb,s end
Sim.coldEnv[4887]=function()return a,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local hB=a.data(204,0,44,"|hc_field:01|hc_lathe:02|hc_order:03|hc_till:04|hc_quiz:05|hc_seek:06|hc_cut:07|hc_dx:08|hc_scale:09|hc_pipes:0A|hc_ledger:0B|hc_truth:0C|hc_tune:0D|care_4:0E|care_3:0F|care_2:0G|care_1:0H|wk_e1:0I|wk_e2:0J|wk_e3:0K|wk_e4:0L|wk_e5:0M|wk_e6:0N|wk_e7:0O|wk_e8:0P|wk_e9:0Q|wk_tof:0R|wk_j1:0S|wk_j2:0T|wk_j3:0U|wk_j4:0V|wev_flood:0W|wev_harvest:0X|wev_epidemic:0Y|wev_strike:0Z|wev_building:0a|wev_fair:0b|wev_crisis:0c|wev_boom:0d|f_kin_parcel:0e|f_kin_help:0f|war_old:0g|sw_6:0h|sw_7:0i")a.WORDS=hB
function a.gap(k)return k*(1+(a.st.day-a.st.hero.day0)//3360)end
function a.fresh(K,du,d9)local q=a.st
local u=q.pgs or{}local w=u[K]if d9 then q.pgs=u;u[K]=((w or 0)>>17)+1<<17|q.day;return true end
return not w or q.day-(w&0x1FFFF)>=du*336*(w>>17)
end
a.vary=zCc(5969);

Sim.coldEnv[5912]=function()return a,hB end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag=a.L,a.U,a.Hero,a.Town,a.W,a.K
local at=s.screens
local P,M,W=math.max,math.min,a.clamp
local bL={}a.Story=bL
local R=40
bL.RATE=R
local function G(w)return w and d(w[1],w[2])or''end
local function S()return a.st.hero end
local cH=zCc(5970);
local n0=zCc(5971);
local xb={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local f=setmetatable({},{__index=zCc(5972),__newindex=zCc(5973)})bL.alone=zCc(5974);
bL.homeless=zCc(5975);
local function _(aR)return S().town==aR end
local aC=zCc(5976);
local uF=zCc(5977);
local pT=zCc(5978);
local xN=zCc(5979);
local eA=zCc(5980);
local function eE(B,l,eb)return eA(l)>=eb*6 end
bL.shift=zCc(5981);
bL.court=zCc(5982);
a.on('night',function()
local l=a.st.story
if l and l.ch==2 and not l.pend and(l.id=='rebuild'or l.id=='exile'or l.id=='air')and _(l.home or l.cid)and not a.st.way then
l.localDays=(l.localDays or 0)+1
end
end)local function aw(B,k)cH({mood=k})end
local function bg(aR,k)cH({fame=k},aR)end
local rn=zCc(5983);
local ET=zCc(5984);
local iW=zCc(5985);
local cU=zCc(5986);
local FX=zCc(5987);
local function aJ(c0,d_,dT)a.news({d_,dT},0)end
local vJ=zCc(5988);
local function d2(k)cH({skill=(k+1)//2})end
local AR=zCc(5989);
local Cg=zCc(5990);
local function vM()return 1 end
local Hh=zCc(5991);
local Gx=zCc(5992);
local f1={{id='plain',story='letter',t={'0J5','0J5'},d={'0J6','0J6'}},
{id='village',story='road',native=true,pick=Cg,t={'0J7','0J7'},d={'0J8','0J8'},go=zCc(5993)},{id='ruins',story='rebuild',native=true,pick=Hh,t={'0J9','0J9'},
d={'0JA','0JA'},go=zCc(5994)},{id='lame',story='own_way',pick=vM,t={'0JB','0JB'},
d={'0JC','0JC'},go=zCc(5995)},{id='face',story='face',pick=vM,t={'0JD','0JD'},
d={'0JE','0JE'},go=zCc(5996)},{id='lungs',story='air',pick=Gx,t={'0JF','0JF'},d={'0JG','0JG'},
go=zCc(5997)},{id='deaf',story='silence',native=true,t={'0JH','0JH'},d={'0JI','0JI'},go=zCc(5998)},{id='debt',story='debt',native=true,t={'0JK','0JK'},d={'0JL','0JL'},
go=zCc(5999)},{id='prison',story='second',t={'0JM','0JM'},d={'0JN','0JN'},
go=zCc(6000)},{id='heir',story='house',t={'0JP','0JP'},
d={'0JQ','0JQ'},go=zCc(6001)},{id='refugee',story='stranger',foreign=true,t={'0JR','0JR'},d={'0JS','0JS'},
go=zCc(6002)},{id='orphan',story='sibling',t={'0JT','0JT'},d={'0JU','0JU'},
go=zCc(6003)},{id='soldier',story='comrade',t={'0JV','0JV'},d={'0JW','0JW'},go=zCc(6004)},{id='sailor',story='shore',t={'0JX','0JX'},d={'0JY','0JY'},
go=zCc(6005)},{id='outcast',story='will',native=true,pick=vM,t={'0Ja','0Ja'},
d={'0Jb','0Jb'},go=zCc(6006)},{id='artist',story='canvas',t={'0Jc','0Jc'},
d={'0Jd','0Jd'},go=zCc(6007)},{id='exile',story='exile',foreign=true,t={'0Je','0Je'},
d={'0Jf','0Jf'},go=zCc(6008)},
{id='farmer',story='land',native=true,pick=Cg,t={'0Jg','0Jg'},d={'0Jh','0Jh'},go=zCc(6009)},}bL.ORIGINS=f1
local kJ={lame={{'0Ji','0Ji'},{'0Jj','0Jj'}},
scar={{'0Jk','0Jk'},{'0Jl','0Jl'}},lungs={{'0JF','0JF'},{'0Jm','0Jm'}},
deaf={{'0JH','0JH'},{'0Jn','0Jn'}},shell={{'0Jo','0Jo'},{'0Jp','0Jp'}},
record={{'0Jq','0Jq'},{'0Jr','0Jr'}},foreign={{'0Js','0Js'},{'0Jt','0Jt'}},
}bL.TRAITS=kJ
local jR={{{'0Gk','0Gk'}}}local oV={letter=zCc(6010),road=zCc(6011),rebuild=zCc(6012),own_way=zCc(6013),
face=zCc(6014),
air=zCc(6015),silence=zCc(6016),
debt=zCc(6017),
comrade=zCc(6018),shore=zCc(6019),
will=zCc(6020),
canvas=zCc(6021),exile=zCc(6145),land=zCc(6146),
legacy=zCc(6147),
line=zCc(6148),widowed=zCc(6149),distant=zCc(6150),
second=zCc(6151),house=zCc(6152),
stranger=zCc(6153),sibling=zCc(6154),
}local wR,gP='fates.txt',nil zZz.gP0=gP;
bL.lived=zCc(6155);
bL.close=zCc(6156);
a.on('decode',zCc(6157))local xz,xA zZz.xA1=xA;zZz.xz2=xz;
local BD=zCc(6158);
bL.STORIES=oV
bL.kit={NEXT=jR,p=f,at=_,pay=aC,calm=aw,fame=bg,train=d2,effect=cH,befriend=cU,near=iW,worked=eE}local function cF(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
bL.sums=cF
local gn=zCc(6159);
local ck=zCc(6160);
local nC=zCc(6161);
function bL.def()local l=a.st.story;return l and BD(l.id)end
function bL.chapter()local v=bL.def();return v and v[a.st.story.ch]end
function bL.originTitle()local D=f1[a.st.hero.origin or 0];return D and G(D.t)end
bL.start=zCc(6162);
function bL.check()local l,b=a.st and a.st.story,a.st and a.st.hero
if not l or not b or b.dead or l.ended or l.off or l.pend then return false end
local o=bL.chapter()if not o or not o.done or not o.done(f,l)then return false end
l.ch=l.ch+1;l.pend=true
return true
end
function bL.tick()local l=a.st and a.st.story
if not l or not a.st.hero or a.st.hero.dead then return end
bL.check()local as=s.stack[#s.stack]if l.pend and not l.off and as and not s.bare[as[1]]and as[1]~='story'then s.go('story')end
end
bL.choose=zCc(6163);
bL.aimText=zCc(5412);
bL.traitLines=zCc(3644);
bL.pickTown=zCc(6164);
bL.begin=zCc(6165);
bL.repay=zCc(6166);
local V=a.Create
s.bare.origin,s.plain.origin=true,true
at.origin=zCc(4406)
at.story=zCc(5413)
at.fate=zCc(3645)

Sim.coldEnv[3609]=function()return G,M,R,S,a,bL,cF,ck,d,gn,kJ,nC,oV,s end
Sim.coldEnv[4377]=function()return G,M,V,W,a,bL,cF,d,f1,s end
Sim.coldEnv[5401]=function()return G,R,S,a,bL,ck,d,eA,gn,nC,s end
Sim.coldEnv[5913]=function()return AR,E,ET,J,M,P,R,S,W,_,a,aC,aJ,ag,aw,bL,bg,cH,cU,d,d2,eE,iW,jR,n0,pT,rn,uF,vJ,xb,y end
Sim.coldEnv[6169]=function()return BD,E,FX,G,J,M,P,R,S,W,_,a,aC,aw,bL,bg,cF,cH,cU,d,d2,eE,f,f1,iW,jR,n0,oV,rn,vJ,wR,xN,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,X,s,ap,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local at=s.screens
local a6,M,P,W=math.floor,math.min,math.max,a.clamp
local R=40
local aZ={}a.House=aZ
local cF=zCc(6167);
local xe={{'b',{'0Ov','0Ov'},14,{'0Ow','0Ow'}},{'k',{'0Ox','0Ox'},20,{'0Oy','0Oy'}},
{'l',{'0Oz','0Oz'},18,{'0O+','0O+'}},{'o',{'00j','00j'},28,{'0O-','0O-'}},{'w',{'00T','00T'},48,{'0P0','0P0'}},
{'n',{'0P1','0P1'},30,{'0P2','0P2'}},{'g',{'0P3','0P3'},30,{'0P4','0P4'}},{'f',{'0P5','0P5'},36,{'0P6','0P6'}},
{'r',{'0P7','0P7'},26,{'0P8','0P8'}},{'d',{'0P9','0P9'},34,{'0PA','0PA'}},
{'s',{'0PB','0PB'},70,{'0PC','0PC'},true},{'p',{'0PD','0PD'},95,{'0PE','0PE'},true},
{'a',{'00e','00e'},36,{'0PF','0PF'},true,nil,true},{'c',{'0PG','0PG'},55,{'0PH','0PH'},true,1905,true},
}local jg={}for B,v in ipairs(xe)do jg[v[1]]=v end
local xq={{'s',{'0PI','0PI'},24,{'0PJ','0PJ'},nil,{'0PK','0PK'}},{'o',{'0PL','0PL'},30,{'0PM','0PM'},nil,{'0PN','0PN'}},
{'f',{'0PO','0PO'},22,{'0PP','0PP'},nil,{'0PQ','0PQ'}},{'y',{'0PR','0PR'},18,{'0PS','0PS'},1925,{'0PT','0PT'}},
}local xd={{'0PU','0PU'},{'0PV','0PV'},{'0PW','0PW'}}local qF={0,60,210}local lw={}for B,az in ipairs(xq)do lw[az[1]]=az end
local C5,tf,te=12,5,5
local jf=a.data(248,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local xw=a.data(292,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local qJ=a.data(318,4,4,nil)local function hK(c,j)return c.id*1000+j end
local fL=zCc(4123);
local b6=zCc(6168);
local function zK(n)return b6(n,'[rdsp]')end
local cy=zCc(4124);
local vB=zCc(4125);
local Fi=zCc(6169);
local function AI(cN)local v=jg[cN];return v and v[3]*R or 0 end
local lr,wV=14000,140
local wJ={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local Fj=zCc(5678);
local dm=zCc(3353);
local tX=zCc(3354);
local xv={}function ag.worth(g)local w=xv[g.id]if not w then local O=jf:get(g.id);w=O and dm(O[1],g)+tX(O[1].up)or false;xv[g.id]=w end
return w or nil
end
local w0=setmetatable({},{__mode="k"})function y.loc(c)local Z=a.st and a.st.day or 0
local o=w0[c]if not o or o[1]~=Z then o={Z,a.px(W(70+y.pop(c)//60,70,170)*100)//100};w0[c]=o end
return o[2]end
local function q_(w,c)local L=y.loc(c);return w//100*L+w%100*L//100 end
aZ.byLoc=q_
function y.cost(c,g)return q_(ag.cost(g),c)end
local Fa=zCc(4116);
aZ.drawn=zCc(5192);
local dY=zCc(4117);
local function dV(c,j)local ia=a.st.houses
local ac=ia and ia[hK(c,j)]if ac and ac.k==c.plots[j]&63 then return ac end
end
local jL=zCc(4118);
local iU=zCc(6170);
local iL=zCc(6171);
aZ.ensure=iL
local sq=zCc(6172);
local dG=zCc(6173);
local l5=zCc(6174);
local zL=zCc(6175);
local iQ=zCc(6176);
aZ.income=iQ
local function rD()
local q=a.st
local ae=q and q.hero and q.hero.home
if not(ae and ae.own)then return end
local c=q.towns[ae.town]if not y.isOpen(c,ae.plot)then return end
local g=y.at(c,ae.plot)if not g or g.cap==0 then return end
return jL(c,ae.plot),c,ae.plot
end
local lu={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local xr={stove='s',garden='g',furn='f',power='p',pipes='w'}aZ.has=zCc(6177);
local pV,Jg,kA,vI=y.price,y.fix,y.yield,y.rent
local function wk(c,j)local w=a.st.wall and a.st.wall[hK(c,j)]
return w and w//8==c.plots[j]&63 and w%8 or nil
end
aZ.wallOf=wk
function aZ.walls()return qJ end
aZ.setWall=zCc(6178);
y.wear=zCc(6179);
aZ.cost=zCc(4647);
aZ.plan=zCc(4648);
local function ne(c,j)local g=y.at(c,j)
local ac=dV(c,j)local r=wk(c,j)return q_(ac and dm(ac.r,g,r and qJ:get(r)[2])+tX(ac.up)or ag.cost(g),c)end
y.price=zCc(3127);
y.fix=zCc(4616);
y.yield=zCc(6180);
function y.rent(c,g,j)local w=vI(c,g,j)local ac=j and dV(c,j)if ac and ac.inv>0 then w=w+w*#ac.up*3//100 end
return w
end
local wx=zCc(4126);
local l3=zCc(6181);
local An=zCc(6182);
local HX=zCc(6183);
local q2=zCc(6184);
local tu=zCc(6185);
local xC=zCc(6186);
local function u8(c)return y.pop(c)>=600 end
local B8=zCc(6187);
local HW=zCc(6188);
local EI=zCc(6189);
local E9=zCc(6190);
local IP=zCc(6191);
local Ca=zCc(6192);
local function eU(z,a_)local i=X.by[z]if not i then return end
local dt=i.run
i.run=function(b,c,j,h)local bw=(z=='sell_home'or z=='move_in')and(z=='sell_home'and b.home.plot or h or(X.ownHome(c)))or h
local F=dt(b,c,j,h)a_(c,bw)return F
end
end
local tL=zCc(6193);
local Bs=zCc(6194);
eU('buy',tL);eU('buy_home',tL);eU('move_in',tL)eU('sell',Bs);eU('sell_home',Bs)local function ci()local ia,O=a.st.houses,{}if ia then for K in pairs(ia)do O[#O+1]=K end end
table.sort(O)return O
end
local aq=zCc(6195);
if aj then
aj.def('house_lodger',{t={'0Qn','0Qn'},x={'0Qo','0Qo'},
o={{{'0Qp','0Qp'},zCc(6196)},{function()return cF(d(-1717))end,zCc(6197)},{{'0Qt','0Qt'},function()aq({mood=-4});return d(-1720)end}}})
end
a.on('week',zCc(2314))a.on('night',function(cb)local b=a.st.hero
if cb~='home'or not b or b.dead then return end
local ac,c=rD()if not ac or c.id~=b.town then return end
local n=ac.r
if b6(n,'b')==0 and b.energy>85 then b.energy=85 end
local ds=(b6(n,'l')>0 and 2 or 0)+(cy(ac,'p')and 2 or 0)+(cy(ac,'o')and 1 or 0)+math.min(3,Fi(ac)//2)+(b6(n,'g')>0 and 1 or 0)+(b6(n,'a')>0 and 3 or 0)-(b6(n,'p')>0 and 2 or 0)if ds~=0 then E.fx({mood=ds})end
if b6(n,'k')>0 then E.fx({food=5})end
if b6(n,'a')>0 or cy(ac,'w')then b.clean=100 end
end)local af,d9=ap.path,ap.mark
local by=zCc(4127);
local cJ=zCc(4128);
local gZ=zCc(4129);
local bO=zCc(4144);
local h6=zCc(4130);
local ez=zCc(4131);
local bD=zCc(4132);
local hQ=zCc(4145);
local is=zCc(4133);
local rL=zCc(4134);
local c9=1900 zZz.c90=c9;
local cq={}cq.b=zCc(4146);
cq.k=zCc(4147);
cq.l=zCc(4148);
cq.o=zCc(4149);
cq.w=zCc(4150);
cq.n=zCc(6198);
cq.g=zCc(6199);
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
local df,qE=430,136
local et zZz.et1=et;
local zE=zCc(4135);
local ld=zCc(4136);
local Fk=zCc(6200);
local lD=zCc(4137);
local ij=zCc(4138);
local nP=zCc(4139);
function aZ.forget()zZz.et1=nil end
local oX=zCc(4140);
local function HI(cN)return(oX(cN))end
local BC=zCc(6201);
local Cv=zCc(6202);
local function uM()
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
aZ.holdings=uM
at.estates=zCc(3632)
s.dealsMore[#s.dealsMore+1]={{'0RG','0RG'},'estates',function()local B,g1=uM();return#g1>0 end}s.spotMore[#s.spotMore+1]=zCc(5193)
local bE={} zZz.bE2=bE;local dC=zCc(4185);
local cf=zCc(4141);
local bb=zCc(4142);
at.house=zCc(4143)
s.heavy.house=zCc(4119)
a.on('begin',function()zZz.et1=nil;zZz.bE2={}end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local A=a.month()if b.dacha==a.year()and A>=6 and A<=8 then E.fx({mood=5,health=1})end
local x=b.staff
if not(x and(x.c or x.m))then return end
local ae=b.home
local c=ae and q.towns[ae.town]if not c or not ae.own then b.staff=nil;return a.note(d(-1798))end
for g,r in pairs{c=60,m=50}do
if x[g]then
local aC=E.pay(c,1)*r//100
if b.cash<aC then x[g]=nil;a.note(d(-1799))else a.pay('hero',{c.id,'folk'},aC,'staff')end
end
end
end)a.on('night',function()
local b=a.st and a.st.hero
local x=b and b.staff
if not x or b.dead or not b.home or b.town~=b.home.town then return end
if x.c and b.food<75 then E.fx({food=75-b.food,mood=1})end
if x.m then E.fx({clean=100-b.clean,energy=5})end
end)
Sim.coldEnv[2330]=function()return E,M,R,a,ag,b6,ci,cy,dG,dV,iL,iQ,iU,rD,sq,y end
Sim.coldEnv[3098]=function()return ne,pV,y end
Sim.coldEnv[3354]=function()return Fj,R,lr,lw,wJ,wV end
Sim.coldEnv[3610]=function()return BC,a,d,iL,jL,jf,s,uM,y end
Sim.coldEnv[4122]=function()return B8,BC,Ca,Cv,E,E9,EI,Fa,Fk,HI,HW,HX,IP,M,P,R,W,X,a,a6,aZ,af,ag,ap,bD,bO,bb,by,cJ,cf,cq,cy,d,d9,dC,dV,dY,df,ez,fL,gZ,h6,hK,hQ,iL,iQ,iU,ij,is,jL,jf,jg,lD,ld,lw,nP,oX,q2,qE,qF,rL,s,tu,u8,vB,wx,xC,xd,xe,xq,xw,y,zE,zK,zZz end
Sim.coldEnv[4634]=function()return dm,jf,ne,qJ,q_,tX,y end
Sim.coldEnv[5146]=function()return d,iL,jf,s,y end
Sim.coldEnv[5658]=function()return AI,a,jg,xw end
Sim.coldEnv[6170]=function()return AI,An,B8,C5,E,M,P,R,a,a6,aZ,af,ag,aq,b6,bD,by,cJ,cy,d,dG,dV,dY,fL,gZ,h6,hK,iL,iQ,iU,jL,jg,kA,l3,l5,lr,lu,lw,q2,qF,qJ,rD,sq,te,tf,tu,u8,vB,wJ,wV,wk,wx,xr,y,zK,zL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag,X,aj,ab=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local at=s.screens
local W,P,M=a.clamp,math.max,math.min
local cT={}a.Press=cT
local R=a.Story and a.Story.RATE or 40
local function G(w)return w and d(w[1],w[2])or''end
local cF=zCc(4628);
local function dE()local q=a.st
local a0=q.press
if not a0 then
a0={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=a0
end
return a0
end
local function e8(k)local a0=dE()a0.rng=(a0.rng*16807+11)%100003
return 1+a0.rng//7%k
end
local wE=200
local hB=a.data(322,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function gn(g)return hB:get(g)end
local CT='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function ut(av,h)if not h then return av end
return(av:gsub('{(%a)}',function(o)
local w=h[o]if not w then return nil end
local D={}for j,f in ipairs(w)do D[j]=a.T(f)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local w5='\1'local n1=zCc(6203);
cT.isNews=n1
local kq,mU,mO={},nil,nil zZz.kq0=kq;zZz.mO1=mO;zZz.mU2=mU;
local function uy()local q=a.st
if zZz.mU2~=q then zZz.kq0,zZz.mU2={},q end
if not q or#zZz.kq0==0 then return end
local O=zZz.kq0
zZz.kq0={}local v=q.diary
if not v then v={};q.diary=v end
local b7,kp={},{}for j,f in ipairs(O)do b7[j]=ut(a.newsText(f[1]),f[1].x)end
local bV=a.ru
for j,f in ipairs(O)do
local gS=w5..a.dump(f[1])local d_,dT=bV and b7[j]or gS,bV and gS or b7[j]local c0,yG=f[2],nil
if not c0 then
c0=f[1][2]~=0 and'town'or'life'for i5,eD,GK in CT:gmatch('(%a+)=([^=;]+)=?(1?);')do
if b7[j]:find(eD,1,true)then c0,yG=i5,GK~=''and 1 or nil;break end
end
end
v[#v+1]={f[1][1],c0,d_,dT,yG}end
if#v>wE then
local F,BQ,gh={},#v//3,#v-wE+20
for j=1,BQ do if v[j][5]then gh=gh-1 end end
for j=1,#v do
if j<=BQ and v[j][5]then
elseif gh>0 then gh=gh-1
else F[#F+1]=v[j]end
end
q.diary=F
end
end
function cT.line(t,d_)local g=d_ and 3 or 4
local w=t[g]if n1(w)then
local U,l=false,nil
local bc=(a.ru and true or false)==(d_ and true or false)if bc or a.bankMode=='line'then
local bV=a.ru
a.ru=d_
U,l=pcall(function()if type(w)=='string'then w=a.parse(w,2)end return ut(a.newsText(w),w.x)end)
a.ru=bV
end
w=U and l or t[7-g]end
return type(w)=='string'and not n1(w)and w or''end
a.on('load',zCc(6204))a.on('begin',zCc(3871))a.on('clear',function()zZz.kq0,zZz.mU2,zZz.mO1={},nil,nil end)a.on('beforeSave',uy)local GO=a.news
function a.news(bN,aH,...)local q=a.st
if not q then zZz.mO1=nil;return end
local k=q.news
local as=k and k[1]GO(bN,aH,...)local t=q.news and q.news[1]if t and t~=as and q.hero then
if zZz.mU2~=q then zZz.kq0,zZz.mU2={},q end
zZz.kq0[#zZz.kq0+1]={t,zZz.mO1 or false}if#zZz.kq0>=40 then pcall(uy)end
end
zZz.mO1=nil
end
function cT.note(c0,bN,aH,...)
zZz.mO1=c0
a.news(bN,aH,...)end
local function cS(c0,aH,sD,a4,h)local yX,eG={},{}for j,f in ipairs(sD)do eG[j]=f;yX[j]='{'..j..'}'end
local l=table.concat(yX,' ')if a4 and#a4>0 then
local F={}for B,f in ipairs(a4)do
if type(f)~='table'then F[#F+1]=f
elseif#eG<9 then eG[#eG+1]=f[1];F[#F+1]='{'..#eG..'}'..f[2]end
end
l=l..' ('..table.concat(F,', ')..')'end
local as=a.st.news[1]zZz.mO1=c0
a.news({l,l},aH,table.unpack(eG))local t=a.st.news[1]if h and t and t~=as then t.x=h end
local i7={}
for j,i in ipairs(eG)do i7[j]=a.T(i)end
return ut(a.F(l,table.unpack(i7)),h)end
cT.tell=cS
local function uC(z)local al
for B,f in ipairs(a.st.hero.pp)do if f.town==z and(not al or f.rel>al.rel)then al=f end end
return al
end
local function tA(aq,c,a4)
if not aq then return a4 or{}end
local b=a.st.hero
a4=a.Self.apply(aq,{as={satiety='food',craft='_',town='_'},town=c,parts=a4,who=aq.trust and uC(c.id)or nil,pay='luck'})if aq.craft and b.skill<40 then b.skill=b.skill+1;a4[#a4+1]={gn('name').skill,' +1'}end
if aq.town then for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=W(f.rel+aq.town,0,100)end end end
return a4
end
local oa=zCc(3633);
local r_=zCc(6205);
local nr=zCc(4638);
local function S()return a.st.hero end
local zx=zCc(4617);
local yN=zCc(2315);
local jQ=a.data(327,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")cT.KINDS=jQ
cT.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local Cm={'grid','motors','air','television','research','influx','revolt','panic'}cT.wave=zCc(2316);
local CP={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local ta={epidemic=10,flood=4}local DO={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local CQ={harvest={150,125},war={125,125}}local wL={influx=4,crisis=3,war=4}local function kg(ba,z)if ba.town~=0 then return ba.town==z end
local c=a.st.towns[z]return not ba.nat or not c or a.W.natOf(c)==ba.nat
end
local function j5()local a0=a.st and a.st.press;return a0 and a0.ev end
function cT.active(Q,z)local L=j5()if not L then return end
for B,ba in ipairs(L)do if ba.k==Q and kg(ba,z)then return ba end end
end
local function wr(ba)return ba.town==0 and oa(ba.nat or r_())or y.pair(a.st.towns[ba.town])end
cT.spawn=zCc(2317);
local Ai=zCc(3637);
local Aj=zCc(4883);
do
local gU=zCc(4884);
local aH=zCc(4885);
local je={}for k=1,3 do
je[k]={function(i)return cF(G(gU(i,k)[1]))end,function(i)return Aj(gU(i,k),S(),aH(i),cT.active(i.k,i.town))end,can=function(i)return Ai(gU(i,k),S(),aH(i))end}
end
local b0=zCc(4886);
local av=zCc(4887);
for k=1,3 do
local D={}for p=1,k do D[p]=je[p]end
aj.def('wev'..k,{t=b0,x=av,o=D})end
end
local HH=zCc(4618);
local function dX(O,z,nN)local L,w=j5(),100
if not L or not L[1]then return w end
for B,ba in ipairs(L)do
local A=O[ba.k]if A and kg(ba,z)then w=w*(nN and A[nN]or A)//100 end
end
return w
end
for B,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=X.by[z]local aL=i and i.cost
if i and(type(aL)=='number'and aL>0 or type(aL)=='function')then
local nN=z=='buy_food'and 1 or 2
i.cost=function(c,j)local w=type(aL)=='function'and aL(c,j)or aL
if not j5()or not a.st.press.ev[1]then return w end
if z~='clothes'then w=w*dX(CQ,c.id,nN)//100 end
if cT.active('fair',c.id)then w=w*85//100 end
return w
end
end
end
local GT=y.wage
function y.wage(c,aL)local w=GT(c,aL)local L=j5()if L and L[1]then w=w*dX(DO,c.id)//100 end
return w
end
local GU=y.yield
y.yield=zCc(6206);
local GS=E.vacancies
function E.vacancies(c)local F=GS(c)local L=j5()if L and L[1]then
local o=y.scan(c)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local mP
for B,ba in ipairs(L)do if wL[ba.k]and kg(ba,c.id)then mP=M(mP or 9,wL[ba.k])end end
if mP then for k=#F,1,-1 do if k%mP==0 then table.remove(F,k)end end end
end
end
return F
end
if X.by.apply then
local rY=X.by.apply.test
X.by.apply.test=function(b,c,j,h)
if j5()and cT.active('strike',c.id)then return d(-1931)end
return rY and rY(b,c,j,h)end
end
local I1=zCc(2318);
local ec=a.data(344,39,39,nil)local s4=a.data(383,44,44,nil)local nA='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local Cw=zCc(4629);
local tb=6
local function pH(k)return a.cap(G(gn('months')[(k-1)%12+1]))..' '..(k-1)//12 end
local function n9(Z)return(a.st.y0+Z//336)*12+Z%336//28+1 end
local As=zCc(4630);
local DI=a.data(427,52,52,nil)local w9,wK={0,0,18,32},{18,0,14,20}local DA={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local oO=a.data(479,8,8,nil)local CI={'0XS','0XS'}local t1=zCc(4631);
local zu=zCc(4632);
local zW=zCc(4639);
local bI=zCc(4633);
local q8=zCc(4634);
local D_=zCc(6207);
for z,c0 in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=c0,mins=10,cost=R,tire=0,from=0,to=a.DAY+1,name=c0=='ads'and{'0XT','0XT'}or{'0XU','0XU'},
test=zCc(4635),run=zCc(6208)}X.list[#X.list+1]=i;X.by[z]=i
end
local kM=zCc(4636);
local wM=a.data(487,72,72,nil)local qA='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'cT.DAILY,cT.ADS=wM,oO
local fN={'0Ea','0Ea'}local F7=zCc(2319);
function cT.happen(cb,Fp)local a0,b,c=dE(),S(),E.town()local fA=F7(b,c,cb,a0)local j=Fp
if not j then
local c1,g={},0
for bU in qA:gmatch('([^;]*);')do
g=g+1
local U,aU=true,false
for r in bU:gmatch('%w+')do
if not fA[r]then U=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aU=true end
end
for B,n in ipairs(a0.recent)do if n==g then U=false end end
if U then
c1[#c1+1]=g
if aU then c1[#c1+1]=g end
end
end
if#c1==0 then return end
j=c1[e8(#c1)]end
local v=wM:get(j)if not v then return end
a0.recent[#a0.recent+1]=j
if#a0.recent>16 then table.remove(a0.recent,1)end
local x,C=uC(c.id),b.job
local zw=C and y.at(a.st.towns[C.town],C.plot)local h={c={y.pair(c)},f=x and{ab.pairs(x)}or{{'0Z3','0Z3'}},w={zw and zw.name or fN}}
return cS('case',b.town,{v[2]},tA(v[3],c),h)end
local function gT(cb)local q,b=a.st,S()if not b or b.dead then return end
local a0=dE()local k=n9(q.day)if k~=a0.mon then
a0.mon=k
if not a0.plan and e8(2)==1 then
local k1={'fair','building','fair','flood','epidemic'}
local z=e8(3)>1 and b.town or e8(#q.towns)local Q=k1[e8(#k1)]if Q=='flood'and J.around(q.towns[z],'w')==0 then Q='fair'end
a0.plan={k=Q,town=z,day=q.day+12+e8(14)}end
end
local m=a.year()if not a0.y then a0.y=m
elseif a0.y~=m and a.month()>=3 then
a0.y=m
local j=Cw(m)if j then cT.note('world',ec:get(j)[2],0)end
end
if a0.ev[1]and not b.ill then
local a8=0
for B,ba in ipairs(a0.ev)do
if ta[ba.k]and kg(ba,b.town)then a8=a8+(ba.guard and ta[ba.k]//2 or ta[ba.k])end
end
if a8>0 then
if b.food<30 then a8=a8*2 end
if b.clean<20 then a8=a8*2 end
a8=a8*(8-E.q(6))//8
if e8(1000)<=a8 then
yN(b)cT.note('body',{'0Z4','0Z4'},b.town)
end
end
end
local C=b.job
if C and C.out then if q.day<C.out then C.due=0 else C.out=nil end end
a0.gap=a0.gap-1
if a0.gap<=0 and e8(4)==1 then a0.gap=3;cT.happen(cb)end
a0.town=b.town
end
a.on('night',gT)a.on('week',function()local b=a.st and S()if not b or b.dead then return end
I1()local lS=dE().iss
if lS[1]and lS[#lS].n>=n9(a.st.day)-1 then b.paper=a.st.day//7 end
end)if X.by.paper then
for k=#X.list,1,-1 do if X.list[k].id=='paper'then table.remove(X.list,k)end end
X.by.paper=nil
end
local BI=s.tabs
local dp=zCc(3634);
local gD=zCc(3635);
local pz,uS=1,nil zZz.uS3=uS;
s.journalTabs=s.journalTabs or{}
local EC=zCc(3123);
local vp=zCc(3124);
at.journal=function()
uy()local b_,i9={d(-2248),d(-2249)},{EC,vp}for B,t in ipairs(s.journalTabs)do b_[#b_+1]=a.T(t[1]);i9[#i9+1]=t[2]end
if pz>#i9 then pz=1 end
local e={{'h',d(-771)},BI(b_,pz,function(v)pz=v end)}
i9[pz](e)return e
end
at.events=zCc(3636)
s.dealsMore[#s.dealsMore+1]={{'0ZA','0ZA'},'events',function()local L=j5();return L and L[1]~=nil end}
local mX=1 zZz.mX4=mX;
local fQ={} zZz.fQ5=fQ;a.on('begin',function()zZz.fQ5={}end);a.on('clear',function()zZz.fQ5={}end)at.press=zCc(4637)
s.dealsMore[#s.dealsMore+1]={{'0Z7','0Z7'},'press'}s.spotMore[#s.spotMore+1]=zCc(5194)

Sim.coldEnv[2331]=function()return CP,HH,R,S,a,ag,aj,cT,dE,e8,jQ,kg,uC,wr,y end
Sim.coldEnv[3099]=function()return G,a,cT,d,dE,gn,kM,n9,pH,s,zZz end
Sim.coldEnv[3611]=function()return Ai,Aj,E,G,R,S,a,cF,d,dE,dp,gD,jQ,kg,s,wr end
Sim.coldEnv[3867]=function()return a,zZz end
Sim.coldEnv[4635]=function()return As,BI,CI,Cm,Cw,DA,DI,E,G,J,P,R,S,W,X,a,ab,ag,bI,cF,cS,cT,d,dE,dp,e8,ec,gD,gn,jQ,kM,kg,n9,nA,nr,oO,oa,pH,q8,r_,s,s4,t1,tA,w9,wK,y,zW,zu,zx,zZz end
Sim.coldEnv[4891]=function()return E,G,P,R,a,aj,cF,d,e8,jQ,oa,tA,y,yN,zx end
Sim.coldEnv[5147]=function()return cT,d,s,y end
Sim.coldEnv[6171]=function()return D_,E,GU,J,a,ag,cT,d,dE,j5,n1,n9,oO,q8,t1,tb,w5,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,X,s,ab,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at=s.screens
local W,P,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local g8={}a.Talk=g8
local function G(w)return d(w[1],w[2])end
local cF=zCc(4888);
local V={}local function km()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(559,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local Cy={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local CZ={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local tp={0,18,32,46,60}local wZ={work=2,town=3,gossip=4,complain=5,praise=6,life=7}g8.tier=zCc(4614);
local oB=zCc(6209);
local u9=zCc(6210);
g8.temper,g8.moodOf=oB,u9
local yU=zCc(6211);
local m_=zCc(5170);
local ee=zCc(4889);
local G8=zCc(6212);
local jx=zCc(4890);
local bc=zCc(6213);
local gH=zCc(6214);
local xK=zCc(6215);
local rQ=zCc(6216);
local ck=zCc(6217);
g8.fill=ck
local bI=zCc(6218);
local D1=zCc(6219);
local BO=zCc(6220);
local y5=zCc(5384);
local function qc(z)return function(b,c,j,f)if not f or not f.rel then return d(-2767)end
local am=bc(f)if am then return am end
if z=='lesson'then
if f.work==0 or not y.isOpen(c,f.work)then return d(-739)end
if f.rel<12 then return d(-736)end
if b.learnDay==a.st.day then return d(-2768)end
if b.skill>=BO(f)then return d(-2769)end
elseif z=='present'and a.st.day-(f.giftDay or-99)<7 then return d(-2770)end
end
end
local function dt(z)return function(b,c,j,f)local Z=a.st.day
if z=='lesson'then
b.learnDay=Z
a.School.lesson(b,f)b.skill=M(BO(f),b.skill+(f.rel>=55 and 2 or 1))if f.last~=Z then f.rel=W(f.rel+5,0,100);f.last=Z end
return a.F(d(-2771),b.skill)..ck(ak:get('lesson')[Z%4+1],f)
elseif z=='present'then
local u,cG=y5(),oB(f)local eY=u[3]:find(tostring(cG),1,true)and 2 or((V.gift or 1)+cG)%5==0 and 0 or 1
local k=eY==0 and-2 or u[eY==2 and 4 or 5]f.giftDay=Z
f.rel=W(f.rel+k,0,100)if f.mate and f.love and k>0 then f.love=W(f.love+k//2,0,100)end
return ck(ak:get('gave')[eY+1],f)..' '..a.F(d(-2772),(k>0 and'+'or'')..k)end
return a.F(d(-731),ab.name(f))end
end
local function aI(z,aa,c)c.id,c.cat,c.name,c.test,c.run=z,'people',aa,qc(z),dt(z)
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,a.DAY+1
X.list[#X.list+1]=c;X.by[z]=c
end
aI('chat',{'0hL','0hL'},{mins=30,tire=3})aI('lesson',{'0hM','0hM'},{mins=60,tire=7})aI('present',{'0hN','0hN'},{tag='goods',mins=30,cost=function()return y5()[2]*R end})
g8.open=zCc(6221);
local uh=zCc(6222);
local Ho=zCc(6223);
g8.say=zCc(6224);
g8.answer=zCc(6225);
local kV=zCc(6226);
local iF=zCc(6227);
local jJ=zCc(6228);
local gM=zCc(4625);
local Ae=zCc(6229);
at.people=zCc(4615)
at.person=zCc(4626)
at.talk=zCc(5421)
local nn={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}local gr={4,-2,8,-3,-4,5}local f4=zCc(4891);
local A_=zCc(3901);
local iY=zCc(6230);
local Hz=zCc(4892);
local Hy=zCc(4893);
local vo=zCc(4894);
local Ab=zCc(4895);
local vE=zCc(6231);
local G9=zCc(4896);
local function BR(aX,ax,cX)local D={}for j=1,3 do D[j]={function(i)return aX(i,j)end,function(i)return cX(i,j)end,can=ax and function(i)return ax(i,j)end}end
return D
end
aj.def('tk_req',{t={'0hu','0hu'},who=ee,
x=zCc(4897),o=BR(zCc(3902),Hy,Hz)})aj.def('tk_pal',{who=ee,t=zCc(4898),
x=zCc(4899),o=BR(zCc(4900),nil,G9)})local Ha=zCc(5171);
local DG={money=1215,bet=1540,blood=625}a.on('week',zCc(2320))a.on('night',function()local q,b=a.st,a.st.hero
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
local f=ee(D)if not f then table.remove(A.owed,j)
elseif D.k==2 then
if aj.push('tk_pal',m_(f,{k=a.rnd(100)<=61+f.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,j)end
else
local h,m=ab.pairs(f)local k=vE(D.town,D.amt)if k<D.full then a.news({'0hy','0hy'},0,h,m,a.money(k),a.money(D.full))
else a.news({'0hz','0hz'},0,h,m,a.money(k))end
table.remove(A.owed,j)end
end
end
end)
Sim.coldEnv[2332]=function()return DG,E,Ha,M,P,R,a,aj,ak,km,m_ end
Sim.coldEnv[3868]=function()return A_,E,G,a,ak,d,f4 end
Sim.coldEnv[4636]=function()return E,X,a,ab,bc,d,g8,gM,iF,jJ,jx,s,y end
Sim.coldEnv[4892]=function()return A_,Ab,E,G,G8,M,P,R,W,a,ab,ak,cF,d,ee,f4,g8,gr,iY,jx,nn,vE,vo end
Sim.coldEnv[5148]=function()return E,R,a,ee end
Sim.coldEnv[5404]=function()return Ae,E,G,R,V,X,a,ab,ak,cF,d,g8,gM,iF,jJ,kV,y end
Sim.coldEnv[6172]=function()return CZ,Cy,D1,E,G,Ho,J,M,P,R,V,W,X,a,ab,ag,ak,bI,cF,ck,d,ee,g8,gH,km,m_,oB,rQ,s,tp,u9,uh,wZ,xK,y,yU end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,y,ag,aj,ab=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local W,P,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local kC={}a.Days=kC
local function S()return a.st.hero end
local dX=zCc(6232);
local o5=a.People.cases
local aJ=zCc(3903);
local bD=zCc(4678);
local o8=zCc(6233);
local d4=E.boss
local qT=zCc(6234);
local d5=zCc(6235);
local xM=false zZz.xM0=xM;
local uE=zCc(4901);
local cS=zCc(4902);
local dO=zCc(4903);
local jT=a.data(621,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local DN=a.data(710,10,10,nil)local Dn=a.data(720,7,7,nil)local DB={zCc(6236),zCc(6237),zCc(6238),}local G1=zCc(4904);
kC.spec=zCc(3904);
local r1=zCc(3905);
local dt=zCc(4905);
local b7=zCc(3906);
local function Aq(nU)return setmetatable({t=function(i)local v=r1(nU or i.id);return v and a.T(v.t)or''end,x=function(i)local v=r1(nU or i.id)if not v then return''end
local l=aJ(v.x,i)local A=v.more
if A then l=l..'\n'..aJ(A[(a.year()+#(nU or i.id))%#A+1],i)end
return l
end,who=function(i)return bD(i)end,},{__index=function(B,g)if g~='o'then return end
local i=b7()local z=nU or i and i.id
local v=z and r1(z)if not v then return end
local F={}for j,D in ipairs(v.o)do
local bU=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and kC.spec(D[2])F[j]={mark=D.mark,function(h)local L=aJ(D[1],h);return o and L..' · '..a.Check.word((a.Check.odds(o)))or L end,function(h)return dt(v,D,nU and{id=nU}or h)end,can=bU and function()return dO(bU)end or nil}
end
return F
end})end
aj.def('day',Aq())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
aj.def(z,Aq(z))end
local tk,xg,s0,wX,xl={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local xn={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=tk,plant=tk,sawmill=tk,mine={'d_press','q_find'},market=xg,shop=xg,store={'d_change','d_queue','d_penny'},tavern=s0,cafe=s0,restaurant=s0,bank={'d_penny'},hospital=wX,clinic=wX,
school=xl,college=xl,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local lt={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local no={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fN={'d_strike','d_invent'}local xi={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local wY={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
kC.TRADE,kC.STREET,kC.WORK,kC.HOLIDAYS=xn,xi,fN,wY
local qB=10
kC.page=r1
local function tW(q)q=q or a.st
local v=q.days
if not v then
local Z=q.day
v={n=Z+12,v=Z+20,h=Z+30,r=Z+3,last=Z-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
a.on('load',zCc(6239))local a5=1 zZz.a51=a5;
local function gw(z,dU,bS)local _=a.st.seen[z]if _ and a.st.day-_<=dU*zZz.a51 then return false end
if bS and(bS<(lt[z]or 1)or bS>(no[z]or 4))then return false end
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
local qk=zCc(2321);
local aQ=zCc(2322);
local oh=zCc(5156);
local Ec=zCc(2323);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.health<=0 then return end
local v=tW()local Z=q.day
local A,EU=a.month(),Z%28+1
for FJ,t in ipairs(wY)do
if t[1]==A and t[2]==EU then
if not(b.jail or b.army)and aj.waiting()==0 and(a.year()+FJ)%2==0 and a.fresh(t[3],q.detail==3 and 3 or 5)and aQ(t[3],{},v)then a.fresh(t[3],0,true)end
return
end
end
if b.ill and b.ill.sev==2 or b.health<20 or b.jail or b.army or aj.waiting()>0 or Z-v.last<3 then return end
if Z-b.day0<12 then return end
if Z%7==0 then
if Z>=v.v and oh(v)then return end
if Z>=v.h and Ec(v)then return end
end
if Z<v.n or b.inc and Z-(b.inc.day or-10)<3 then return end
local N=qk()if N>0 then
local z,dR=qk(a.rnd(N))if z then aQ(z,{w=dR or nil},v)end
end
v.n=Z+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local cX=a.A and a.A.by.go
if cX then
local ay=cX.run
cX.run=function(b,c,j,h)local av=ay(b,c,j,h)local bZ=h and h.mode and h.mode.id
if(bZ=='foot'or bZ=='cart')and not b.dead and not(b.jail or b.army)and aj.waiting()==0 then
local v=tW()local Z=a.st.day
if Z>=v.r and Z-v.last>=2 and Z-b.day0>=12 then
local z=bZ=='foot'and a.rnd(4)or 4+a.rnd(3)if z==v.rl then z=bZ=='foot'and z%4+1 or 5+(z-4)%3 end
local A=a.month()if z==2 and(A<6 or A>8)then z=4 elseif z==3 and a.winter()then z=1 end
if aQ('r'..z,{},v)then v.rl=z end
v.r=Z+28+a.rnd(28)end
end
return av
end
end

Sim.coldEnv[2333]=function()return R,S,a,aj,fN,gw,xi,xn,y,zZz end
Sim.coldEnv[3869]=function()return DN,Dn,R,S,a,ab,d,jT,o5,y end
Sim.coldEnv[4637]=function()return S end
Sim.coldEnv[4893]=function()return DB,E,G1,M,P,R,S,a,aJ,ag,bD,cS,d,d5,kC,o8,qT,uE,zZz end
Sim.coldEnv[5149]=function()return S,a,aQ,qB end
Sim.coldEnv[6173]=function()return E,M,P,R,S,W,a,aJ,bD,cS,d,d4,dX,tW,uE end
end

end}
