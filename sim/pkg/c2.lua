return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local bz,y,bj=a.W,a.Town,a.hash
local I={big=false}a.Map=I
local a7,N,M,lJ=math.floor,math.max,math.min,math.abs
local function aW(w)return a7(w+0.5)end
local Y=a.clamp
local eK,gf,DD=82,575,319
local iE,iF={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local ac,gd,co={},0,0 zZz.gd0=gd;zZz.co1=co;zZz.ac2=ac;
local lA,ib={fill=true},{fill=true,color=0}local aU={}local wZ=2400
local fG,gs,ha,hb=0,eK,479,gf zZz.fG3=fG;zZz.gs4=gs;zZz.ha5=ha;zZz.hb6=hb;
local o2={0,0}local eG,en=o2,nil zZz.eG7=eG;zZz.en8=en;
local function iy(a2,a9,a_,az,P,t)zZz.fG3,zZz.gs4,zZz.ha5,zZz.hb6,zZz.eG7,zZz.en8=a2 or 0,a9 or eK,a_ or 479,az or gf,P or o2,t
end
local function st(h,m,r,b,lu,t)local al,ra=N(zZz.gs4,m),M(zZz.hb6+1,m+b)if al>=ra then return end
if t then return t:rect(h,al,r,ra-al,lu==0 and ib or lA)end
if not zZz.en8 then zZz.ac2[#zZz.ac2+1]={h+zZz.eG7[1],al+zZz.eG7[2],r,ra-al,lu};return end
if lu~=3 then
local J,n=N(zZz.fG3,h),M(zZz.ha5+1,h+r)if J>=n then return end
h,r=J,n-J
end
for g=1,#zZz.eG7,2 do
zZz.en8:rect(h+zZz.eG7[g],al+zZz.eG7[g+1],r,ra-al,lu==0 and ib or lu==1 and lA or nil)end
end
function aU.cut(h,m,r,b)st(h,m,r,b,0)end
function aU.ink(h,m,r,b)st(h,m,r,b,1)end
function aU.box(h,m,r,b)st(h,m,r,b,3)end
local aY=zCc(4373);
local function fg(k,l,j)return bj(zZz.co1,k,l)%j+1 end
local function K(k)local o=bz.raw(k);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(k)local o=bz.raw(k);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aC(k)local o=bz.raw(k);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function dA(k)local B,m=bz.xy(k);return m<bz.h//3 and 1 or 2 end
local function Go()return false end
local bT,pv=bz.side,bz.ekey
local DB,qP=560,56
local e9=DB zZz.e99=e9;
local function qx(t,ao)local B,a3=t:polyline(ao)if a3=='limit_exceeded'then error(a3,0)end
end
local function oK(ao,t)if#ao<4 then return end
if t then return qx(t,ao)end
local ay,w=0,0
for p=1,#zZz.eG7,2 do
local i,e=zZz.eG7[p]-ay,zZz.eG7[p+1]-w
if i~=0 or e~=0 then for g=1,#ao,2 do ao[g],ao[g+1]=ao[g]+i,ao[g+1]+e end end
ay,w=zZz.eG7[p],zZz.eG7[p+1]if zZz.en8 then qx(zZz.en8,ao)end
end
if zZz.en8 then return end
zZz.gd0=zZz.gd0+1
zZz.ac2[#zZz.ac2+1]=a.Iso.pack(ao)end
local function eh(h,m,r,b)zZz.gd0=zZz.gd0+1;aU.ink(h,m,r,b)end
local function yv(a_,az,dp,dq)if a_>=zZz.fG3 and dp>=zZz.fG3 and a_<=zZz.ha5 and dp<=zZz.ha5 and az>=zZz.gs4 and dq>=zZz.gs4 and az<=zZz.hb6 and dq<=zZz.hb6 then
return a7(a_+0.5),a7(az+0.5),a7(dp+0.5),a7(dq+0.5)end
local ev,jQ,bY,b4=0,1,dp-a_,dq-az
for l=1,4 do
local f=l==1 and-bY or l==2 and bY or l==3 and-b4 or b4
local p=l==1 and a_-zZz.fG3 or l==2 and zZz.ha5-a_ or l==3 and az-zZz.gs4 or zZz.hb6-az
if f==0 then if p<0 then return nil end
else
local n=p/f
if f<0 then if n>jQ then return nil elseif n>ev then ev=n end
else if n<ev then return nil elseif n<jQ then jQ=n end end
end
end
return aW(a_+ev*bY),aW(az+ev*b4),aW(a_+jQ*bY),aW(az+jQ*b4)
end
local function b_(ao,t)for k=2,#ao,2 do
if ao[k]<zZz.gs4 or ao[k]>zZz.hb6 or ao[k-1]<zZz.fG3 or ao[k-1]>zZz.ha5 then
local dy={}for C=1,#ao-3,2 do
local h,m,ay,w=yv(ao[C],ao[C+1],ao[C+2],ao[C+3])if h then
if#dy==0 or h~=dy[#dy-1]or m~=dy[#dy]then
oK(dy,t)
dy={h,m}end
dy[#dy+1],dy[#dy+2]=ay,w
end
end
oK(dy,t)return
end
end
oK(ao,t)end
local qp,lt,sn={},nil,false zZz.qp10=qp;zZz.lt11=lt;zZz.sn12=sn;
local function ir(ab,h,m,aZ,...)local l=zZz.en8 and not zZz.sn12 and zZz.qp10[ab]if not l then return aZ(...)end
local J,c=h-l[5],m-l[6]
local n,e=J+l[3],c+l[4]if J>zZz.ha5 or c>zZz.hb6 or n<=zZz.fG3 or e<=zZz.gs4 then return end
local D=l[7]if J<zZz.fG3 or c<zZz.gs4 or n>zZz.ha5+1 or e>zZz.hb6+1 then
local l1,oL=N(J,zZz.fG3),N(c,zZz.gs4)D={src={x=l[1]+l1-J,y=l[2]+oL-c,w=M(n,zZz.ha5+1)-l1,h=M(e,zZz.hb6+1)-oL}}J,c=l1,oL
end
for g=1,#zZz.eG7,2 do zZz.en8:image(l[8],J+zZz.eG7[g],c+zZz.eG7[g+1],D)end
end
local function l6()return{id={},pos={},head={},dest={},prev={}}end
local function hL(c_,i,e)local g=#c_.dest+1
c_.dest[g],c_.prev[g],c_.head[i]=e,c_.head[i],g
end
local function CJ(c_,h,m)local L=(h+64)*4096+m+64
local w=c_.id[L]if not w then w=#c_.pos+1;c_.id[L],c_.pos[w],c_.head[w]=w,L,0 end
return w
end
local function h0(c_,a_,az,dp,dq)a_,az,dp,dq=yv(a_,az,dp,dq)if not a_ or(a_==dp and az==dq)then return end
local i,e=CJ(c_,a_,az),CJ(c_,dp,dq)local g=c_.head[i]while g~=0 do
if c_.dest[g]==e then return end
g=c_.prev[g]end
hL(c_,i,e);hL(c_,e,i)
end
local function A_(c_,ao)for g=1,#ao-3,2 do h0(c_,ao[g],ao[g+1],ao[g+2],ao[g+3])end end
local function lS(c_)local F,dt,k5,eE={},c_.head,c_.dest,c_.prev
local function cS(w)if#F>=qP*2 then
local h,m=F[#F-1],F[#F]
oK(F);F={h,m}end
local iB=c_.pos[w]F[#F+1]=iB//4096-64;F[#F+1]=iB%4096-64
end
local function ew(w)local g=dt[w]if g==0 then return end
local r=k5[g]dt[w]=eE[g]local al=dt[r]g=al
while k5[g]~=w do g=eE[g]end
k5[g],dt[r]=k5[al],eE[al]
return r
end
local function qB(l)local q={l}F={};cS(l)while#q>0 do
local w=q[#q]local r=ew(w)if r then q[#q+1]=r;cS(r)else
local g=#q-1
while g>0 and dt[q[g]]==0 do g=g-1 end
if g==0 then break end
if#q-g<=24 then for C=#q-1,g,-1 do cS(q[C])end
else oK(F);F={};cS(q[g])end
for C=#q,g+1,-1 do q[C]=nil end
end
end
oK(F);F={}end
for w=1,#c_.pos do if dt[w]~=0 and eE[dt[w]]==0 then qB(w)end end
for w=1,#c_.pos do while dt[w]~=0 do qB(w)end end
end
local function p4()return{id={},x={},y={},nb={},n=0}end
local function Bk(n,h,m)
h,m=aW(h),aW(m)local L=(h+2048)*8192+m+2048
local w=n.id[L]if not w then w=n.n+1;n.n=w;n.id[L]=w;n.x[w],n.y[w],n.nb[w]=h,m,{}end
return w
end
local function sr(n,a_,az,dp,dq)local i,e=Bk(n,a_,az),Bk(n,dp,dq)if i==e then return end
local gE=n.nb[i]for g=1,#gE do if gE[g]==e then return end end
gE[#gE+1]=e;n.nb[e][#n.nb[e]+1]=i
end
local function sx(n,cS,wF,hv)hv=hv or 3
for w=1,n.n do
local cb,h,m=n.nb[w],n.x[w],n.y[w]if#cb==2 then
local ce,cf=(h+n.x[cb[1]])/2,(m+n.y[cb[1]])/2
local bc,a0=(h+n.x[cb[2]])/2,(m+n.y[cb[2]])/2
local ho,gC=ce,cf
for g=1,hv do
local c=g/hv
local bF=(1-c)*(1-c)*ce+2*c*(1-c)*h+c*c*bc
local bh=(1-c)*(1-c)*cf+2*c*(1-c)*m+c*c*a0
if g<hv and wF>0 then
local b=(h*31+m*17+g*53)%7-3
bF,bh=bF+b*wF/3,bh+((b*5)%7-3)*wF/3
end
cS(ho,gC,bF,bh);ho,gC=bF,bh
end
else
for g=1,#cb do cS((h+n.x[cb[g]])/2,(m+n.y[cb[g]])/2,h,m)end
end
end
end
local q9=zCc(5965);
local function zb(ao,h,m,b)local r=aW(b*0.42)local j=#ao
local function f(i,e)ao[j+1],ao[j+2]=i,e;j=j+2 end
f(h-r,m-3);f(h-aW(r*0.35),m-3-a7(b/3));f(h-aW(r*0.72),m-3-a7(b/3))f(h-aW(r*0.2),m-3-a7(b*0.66));f(h-aW(r*0.45),m-3-a7(b*0.66));f(h,m-3-b)
local cr=false
for bu=2,b,2 do
local bU=bu<=b/3 and bu/(b/3)*0.45 or bu<=b*0.67 and 0.2+(bu-b/3)/(b/3)*0.52 or 0.35+(bu-b*0.67)/(b/3)*0.65
local i,e=h,h+aW(r*bU)if cr then i,e=e,i end
cr=not cr
f(i,m-3-b+bu);f(e,m-3-b+bu)end
f(h,m-3);f(h,m)end
local function AF(ao,h,m,l)
local j=#ao
local function f(i,e)ao[j+1],ao[j+2]=h+aW(i*l),m+aW(e*l);j=j+2 end
f(-1,0);f(-1,-5);f(-5,-5);f(-7,-8);f(-5,-11);f(-5,-14);f(-1,-16);f(3,-15);f(6,-12);f(7,-8);f(5,-5);f(1,-5)f(5,-6);f(6,-8);f(1,-7);f(6,-10);f(5,-12);f(1,-10);f(1,0)
end
local lw zZz.lw13=lw;
local v8=zCc(2852);
local function by(h,m,b,p6,Gs)if zZz.en8 and zZz.lt11 and not zZz.sn12 then return ir((p6 and'o'or'f')..b,h,m,v8,h,m,b,p6)end
if p6 then AF(zZz.lw13,h,m,b/15)else zb(zZz.lw13,h,m,b)end
if not Gs then
b_(zZz.lw13)for k=#zZz.lw13,1,-1 do zZz.lw13[k]=nil end
end
end
local function oR(P)local oe=false
if zZz.en8 and zZz.lt11 then
local db
for B,c in ipairs(P)do
by(c[1],c[2],c[3],c[4])
oe=db and not oe and not(c[4]and db[4])and lJ(c[1]-db[1])<=24 and lJ(c[2]-db[2])<=5
if oe then b_({db[1],db[2],c[1]-(c[4]and 1 or aW(c[3]*0.42)),c[2]-(c[4]and 0 or 3)})end
db=c
end
return
end
for g,c in ipairs(P)do
local j=P[g+1]
oe=not oe and j and not(c[4]and j[4])and lJ(j[1]-c[1])<=24 and lJ(j[2]-c[2])<=5
by(c[1],c[2],c[3],c[4],oe)end
end
local lc=zCc(2853);
local function V(h,m,ao)local F={}for g=1,#ao,2 do F[g]=h+ao[g];F[g+1]=m+ao[g+1]end
b_(F)end
local Ax=zCc(2854);
local function kn(h,m,r,b)ir('h'..r..'_'..b,h,m,Ax,h,m,r,b)end
local cx={}cx.house=zCc(2855);
local xA=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function wk(t,v,h,m)local function hT(e)return e-(e>92 and 41 or 40)end
for g=1,#v[4],4 do
local f,p,r,b=v[4]:byte(g,g+3)local J=h+hT(f)-v[1]local n=M(zZz.ha5+1,J+hT(r));J=N(zZz.fG3,J)if n>J then st(J,m+hT(p)-v[2],n-J,hT(b),0,t)end
end
for r in v[3]:gmatch('%S+')do
local c={r:byte(1,-1)}for g=1,#c,2 do c[g],c[g+1]=hT(c[g])-v[1]+h,hT(c[g+1])-v[2]+m end
b_(c,t)end
end
local x9=zCc(2856);
local function pH(h,m)if zZz.en8 then return b_(x9(h,m))end
if m>=zZz.gs4+5 and m<=zZz.hb6-2 then
zZz.ac2[#zZz.ac2+1]=(h+zZz.eG7[1])*1024+m+zZz.eG7[2]zZz.gd0=zZz.gd0+1
end
end
local FA=zCc(4374);
local qc=zCc(2857);
local lU=zCc(2858);
local function y7(h,m)cx.house(h,m,10,6,5)end
local FB=zCc(2859);
local zH=zCc(2860);
local function mZ(ao,D)local F={}for g=1,#ao do
local i,e=ao[N(1,g-1)],ao[M(#ao,g+1)]local nh,ni=e[1]-i[1],e[2]-i[2]local dn=N(0.1,(nh*nh+ni*ni)^0.5)F[#F+1]=ao[g][1]-ni/dn*D;F[#F+1]=ao[g][2]+nh/dn*D
end
return F
end
local Jh=zCc(2861);
local DO=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function I.pic(t,ab,h,m)local v=DO:get(ab)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local lu=r:byte(1)local c={r:byte(lu<40 and 2 or 1,-1)}for p=1,#c,2 do
local i,e=c[p],c[p+1]c[p],c[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if lu<40 then t:polygon(c,lu==33 and lA or ib)else t:polyline(c)end
end
end
local function Jf(c,k,pm)local bL,n=y.pop(c),fg(k,77,6)local sm=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
if not pm then return bL>=1500 and't'..(n%2+1)or'v'..(n%3+1)end
if bL<200 then return'v'..(n%3+1)end
if bL<1200 then return sm and't3'or't'..(n%2+1)end
if c.id==1 then return'c4'end
return sm and n>2 and'c3'or'c'..(n%2+1)end
local Aj=zCc(4375);
local function up(t,f)
local h,m=f[1]+14,f[2]+12
t:circle(h,m,12,ib)t:circle(h,m,10,lA)t:polygon({h-8,m+5,h+8,m+5,h,m+17},lA)t:circle(h,m-3,3,ib)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},ib)end
local wh=zCc(4376);
local function wi(c,k,f9,fJ)local pm=c.cells[1]==k
if f9==0 or f9==1 and pm or k==fJ then return Jf(c,k,pm)end
return pm and'mc'or'mt'
end
local function FD(h,m,hJ,ab)if zZz.en8 then return ir('t_'..ab,h,m,function()wk(nil,wh(hJ,ab)[1],h,m)end)end
local v=wh(hJ,ab)zZz.ac2[#zZz.ac2+1]={h+zZz.eG7[1],m+zZz.eG7[2],v[1],0,5}zZz.gd0=zZz.gd0+v[2]end
local dr zZz.dr14=dr;
local function F0(cW)
local bo,bC=bz.xy(cW)return Y(bo*80+bC%2*40,200,bz.w*80-240),Y(bC,3,bz.h-4)end
local function mB(cW)local dc,bC=F0(cW)return dc-240,bC*69-(DD-eK)end
local function zI(k)local i,e=bz.xy(k)return i*80+e%2*40,e*69
end
local jN,kG={},{} zZz.jN15=jN;zZz.kG16=kG;
local Z=setmetatable({},{__mode='v'})local function v4(k)local w,dC,gE=0,K(k)==nil,bz.nat(k)for v=1,6 do
local C=bT(k,v)if C then
if dC~=(K(C)==nil)then w=w|1<<v-1 end
if bz.river(k,C)then w=w|1<<v+5 end
local cb=bz.nat(C)if gE~=cb and gE>0 and cb>0 then w=w|1<<v+11 end
end
end
zZz.jN15[k]=w
return w
end
local function wz(k,es)local w=0
for v=1,6 do
local C=bT(k,v)local L=C and pv(k,C)if L then
if es.road[L]then w=w|1<<v-1 end
if es.rail[L]then w=w|1<<v+5 end
end
end
zZz.kG16[k]=w
return w
end
local yT=zCc(2862);
local function p8(k,dE,dJ)
local i,e=bz.xy(k)return 10.001+(i+0.25+e%2*0.5)*dE,110.001+(e+0.5)*dJ
end
function I.spot(k,bv,cW)if bv then local h,m=p8(k,460/bz.w,452/bz.h);return aW(h),aW(m)end
local dc,dx=mB(cW)local h,m=zI(k)return h-dc,m-dx+eK
end
local lk=zCc(2863);
local yU=zCc(2864);
local vU=zCc(4377);
local mO zZz.mO17=mO;
I.quick=false
I.on={true,true,true,true}
local function jU()local d1=0
for g=1,4 do if not I.on[g]then d1=d1|(1<<(g-1))end end
return I.plain and d1|32 or d1
end
local BB=zCc(4368);
I.toggle=zCc(4369);
a.on('load',zCc(5966))a.on('begin',BB)local function ks()local p=I.shot
if p then return p.big,p.center,p.sel end
return I.big,I.center,I.sel,I.pin,I.trace
end
local function hP()local q=a.st
I.center=I.center or q.towns[q.hero.town].cells[1]I.pin=I.pin or q.towns[q.hero.town].cells[1]local jI=a.Raster.able()and not I.quick and not I.layered()local bv,cW,B,fJ=ks()
return table.concat({jI and'r'or zZz.e99,jU(),bv and 1 or 0,cW,fJ or I.shot.from,I.traceId or 0,q.day//28,a.tongueNo,q.seed},':'),jI
end
local cv
local cp zZz.cp18=cp;
local function fy()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local eo=zCc(4378);
local ph=zCc(4379);
local hV=zCc(4380);
local o5={{24,24,12,21,'f%d',{11,12,13,14,15,16,17},function(b,h,m)v8(h,m,b)end},{24,24,12,21,'o%d',{11,12,13,14,15,16,17},function(b,h,m)v8(h,m,b,true)end},{48,28,24,18,'h%s',{'22_13','19_12','18_12','18_11','15_10','13_9','13_8'},zCc(2865)},{100,76,48,36,'p%d',{1,2},function(g,h,m)lU(g==1,h,m)end},{32,24,6,20,'%s',{'farm'},function(B,h,m)y7(h,m)end},{100,92,50,46,'m%s',{'01','02','03','04','11','12','13','14','21','22','23','24','b1','b2','b3','b4'},zCc(2866)},{100,96,50,50,'t_%s',{'v1','v2','v3','t1','t2','t3','c1','c2','c3','c4'},function(g,h,m)wk(nil,xA:get(g,true),h,m)end}}local tx,D9,oZ=494,765,397
do
local sl={{1,400,oZ,3},{1,400,oZ+72,3},{1,400,oZ+144,1},{2,200,tx+192,2},{1,400,oZ+340,1},{1,0,oZ,4},{2,0,tx,4}}for j,p in ipairs(o5)do
local V=sl[j]p.at,p.layer={},V[1]for g=1,#p[6]do p.at[g]=(V[3]+(g-1)//V[4]*p[2])*1024+V[2]+(g-1)%V[4]*p[1]end
end
end
local kJ,jY,iC,ia=40,23,20,33
local jZ=iC//2
local iG,ms=-40,-30
local fC,d6,vp zZz.d619=d6;zZz.fC20=fC;
local um,un=0,0
function I.layered()if vp or I.plain or not(ctx and ctx.layers and ctx.layers.create)then return false end
if(ctx.api and ctx.api.minor or 0)<13 then return false end
if zZz.fC20 then return true end
local W,i,a3=pcall(function()return a.Fit.layer(jZ*kJ,ia*jY)end)local nL
if W and i then W,nL,a3=pcall(function()return a.Fit.layer(jZ*kJ,ia*jY)end)end
local e
if W and i and nL then W,e,a3=pcall(function()return a.Fit.layer(480,tx+288)end)end
if W and i and nL and e then
zZz.fC20,zZz.d619={i,nL,have={},whole={}},{img=e}local ee,o=pcall(function()return a.Fit.layer(480,D9)end)zZz.lt11=ee and o or nil
return true
end
if i then pcall(function()i:release()end)end
if nL then pcall(function()nL:release()end)end
vp=true
if a.Log and a.Log.note then a.Log.note('map: no layers: '..tostring(W and a3 or i))end
return false
end
local BO,BN
local function GC()local q=a.st
if Z.sig~=q or BO~=q.day then
local w=0
for B,c in ipairs(q.towns)do
local bL=y.pop(c)
local sm=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
w=(w*31+(bL>=1500 and 4 or bL>=1200 and 3 or bL>=200 and 2 or 1)*512+(sm and 256 or 0)+#c.cells*8+bz.natOf(c))%1000003
end
BO,Z.sig,BN=q.day,q,w
end
return q.seed..':'..(q.sz or 0)..':'..(jU()&14)..':'..BN
end
local fK,dg
local function gu(ab,...)local n,a3=fK[ab](fK,...)if a3=='limit_exceeded'and dg>0 then coroutine.yield();n,a3=fK[ab](fK,...)end
if a3 then error('layer '..ab..': '..tostring(a3),0)end
dg=dg+1
return n
end
local yD={}
for B,ab in ipairs({'rect','polyline','polygon','image'})do yD[ab]=function(B,...)return gu(ab,...)end end
local function sb(eg,aZ,...)fy()local cd,eL=zZz.ac2,{...}local pk=coroutine.create(function()zZz.co1=a.st.seed;aZ(yD,table.unpack(eL))end)
local W,a3,aP
repeat
W,a3,aP=pcall(function()return eg:draw(function(t)fK,dg=t,0
local ee,u=coroutine.resume(pk)if not ee then error(u,0)end
end)end)until not W or aP or coroutine.status(pk)=='dead'fK=nil
iy()zZz.ac2,zZz.dr14,zZz.lw13,zZz.gd0=cd,nil,nil,0
if not W then error(a3,0)end
if aP then error('layer: '..tostring(aP),0)end
end
local b8 zZz.b821=b8;
local m2=zCc(2867);
local function jv()local L,es=GC(),bz.net()if zZz.fC20.key~=L or Z.net~=es then zZz.fC20.key,Z.net,zZz.fC20.have,zZz.fC20.whole,zZz.d619.key,zZz.d619.done=L,es,{},{},nil,nil end
end
local ck
ck=zCc(2868);
local function d2(a2,a9,a_,az,r,b)local cM,fj=zZz.fC20.have,zZz.fC20.whole
local ab=(a9*256+a2)*256+(a_-a2)if fj[ab]==cM then return end
for m=a9,az do
local aO,z=m%ia*iC+1,m*256
for h=a2,a_ do if cM[aO+h%iC]~=z+h then
local n,e=h,m
while n<a_ and n-h+1<r and cM[aO+(n+1)%iC]~=z+n+1 do n=n+1 end
while e<az and e-m+1<b do
local Jo,EQ=(e+1)%ia*iC+1,(e+1)*256
for g=h,n do if cM[Jo+g%iC]==EQ+g then return h,m,n,e end end
e=e+1
end
return h,m,n,e
end end
end
fj[ab]=cM
end
local function bx(cW)local dc,dx=mB(cW)local h,m=(dc-iG)//kJ,(dx-ms)//jY
return h,m,h+11,m+(gf-eK)//jY
end
local yV=zCc(2869);
local function GE(mx)jv()local bv,cW=ks()if bv then
if zZz.d619.key~=zZz.fC20.key then return function()yV(not mx)end,'now'end
if I.shot then return end
end
local a2,a9,a_,az=bx(cW)if not bv and d2(a2,a9,a_,az,iC,ia)then
return function()if mx then return ck(d2(a2,a9,a_,az,6,6))end
for B=1,9 do
local i,e,o,v=d2(a2,a9,a_,az,iC,ia)if not i then return end
ck(i,e,o,v)end
end,'now'
end
if I.shot then return end
local ay=um<0 and a2-7 or um>0 and a2-1 or a2-4
local w=un<0 and a9-9 or un>0 and a9-2 or a9-5
ay=Y(ay,0,N(0,bz.w*2+1-iC))w=Y(w,0,N(0,bz.h*3+1-ia))local i,e,o,v=d2(ay,w,M(ay+iC-1,bz.w*2),M(w+ia-1,bz.h*3),8,6)if i then return function()ck(i,e,o,v)end,'spare'end
if zZz.d619.key~=zZz.fC20.key then return function()yV()end,'spare'end
end
local kt=zCc(2870);
local function oG(t)local bv,cW,B,fJ,f2=ks()local b=gf-eK+1
if bv then
if zZz.d619.key~=zZz.fC20.key then return false end
t:image(zZz.d619.img,0,eK,{src={x=0,y=0,w=480,h=gf-eK+1}})else
if d2(bx(cW))then return false end
local dc,dx=mB(cW)local h,m,dV,gy=0,0,jZ*kJ,ia*jY
while m<b do
local gC=(dx-ms+m)%gy
local fr=M(gy-gC,b-m)
h=0
while h<480 do
local f8,ho=(dc-iG+h)//dV,(dc-iG+h)%dV
local r=M(dV-ho,480-h)t:image(zZz.fC20[f8%2+1],h,eK+m,{src={x=ho,y=gC,w=r,h=fr}})h=h+r
end
m=m+fr
end
end
kt(t,bv,cW,fJ,f2)return true
end
function I.try(d0,...)local W,a3=pcall(d0,...)
if W then return true end
if a.short(a3)then error(a3,0)end
if a.Log and a.Log.note then a.Log.note('map: layers are off: '..tostring(a3))end
I.drop();vp=true
end
function I.board()if I.layered()then return zZz.lt11 end end
function I.paint(aZ)return I.try(sb,zZz.lt11,aZ)end
function I.next(mx)local q=a.st
if not(q and q.hero)then return end
if not I.quick and I.layered()then
hP()local d0,gz=GE(mx)if not d0 then return end
return function()I.try(d0)end,gz
end
local L,jI=hP()if L==zZz.mO17 then return end
if zZz.cp18 and zZz.cp18[1]==L then return zZz.cp18[7]and hV or ph end
zZz.cp18=nil
return function()eo(L,jI)end
end
function I.ready()for B=1,5 do local x,gz=I.next();if not x or gz=='spare'then return end;x()end
end
function I.forget()zZz.lw13,zZz.cp18,cv=nil,nil,nil
if I.img then a.Raster.drop(I.img)end
zZz.mO17,I.rec,I.cells,I.img,I.view,zZz.ac2,zZz.dr14=nil,nil,nil,nil,nil,{},nil
end
I.drop=zCc(5967);
function I.leave()if I.img then zZz.cp18=nil else I.forget()end
end
local Ay=zCc(4381);
function I.held()return Ay()~=nil end
function I.redo()if zZz.fC20 then zZz.fC20.key=nil end end
function I.able()return I.layered()or a.Raster.able()end
local mX,mY=0,0
local function BG(t)local bv,B,dS=ks()if not dS then return end
if bv then
local h,m=I.spot(dS,true)t:rect(h-8,m-8,17,17)local z=bz.owner(dS)if z and I.on[1]then
local ab=y.name(a.st.towns[z])
local r=a.U.width(ab,14)+6
local bc,a0=Y(h-r//2,2,478-r),M(m+8,gf-16)t:rect(bc,a0,r,17,ib);t:text(bc+3,a0,ab,{font=a.U.font(14)})end
return
end
local h,m=I.spot(dS,false,cv)if h<0 or h>480 or m<107 or m>600 then return end
for HX=94,84,-5 do
local p,ao=HX/100,{}
for v=1,7 do local u=(v-1)%6+1;ao[#ao+1]=aW(h+iE[u]*p);ao[#ao+1]=aW(m+iF[u]*p)end
b_(ao,t)end
end
local function sf(t)mX,mY=0,0
local L,jI=hP()local B,cW=ks()if not I.quick and I.layered()then
cv=cW
jv()if oG(t)then BG(t)end
return
end
if not jI then I.ready()end
cv=cW
if not jI then
elseif L~=zZz.mO17 then
local bY,b4=Ay()if not bY then return end
mX,mY=bY,b4
if bY==0 and b4==0 then cv=I.view[2]end
end
if mX==0 and mY==0 then
if I.img then t:image(I.img,0,eK)end
vU(t,I.rec)
else
local r,b=480-lJ(mX),gf-eK+1-lJ(mY)t:image(I.img,N(0,mX),eK+N(0,mY),{src={x=N(0,-mX),y=N(0,-mY),w=r,h=b}})for B,f in ipairs(I.rec)do
local h,m=f[1]+mX,f[2]+mY
local dV=f[5]==4 and f[3]or a.U.width(f[3],f[4])if h>=0 and h+dV<=480 and m>=eK and m<=gf-30 then
if f[5]==4 then up(t,{h,m})else t:text(h,m,f[3],{font=a.U.font(f[4])})end
end
end
end
BG(t)end
local su=false
I.limits=0
I.budget=zCc(5968);
function I.draw(t)local W,a3=pcall(sf,t)if W then su=false;return end
if a3=='limit_exceeded'then
I.limits=I.limits+1
local cd=zZz.e99
zZz.e99=N(200,zZz.e99*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..cd..' -> '..zZz.e99)end
if zZz.e99<cd then a.U.redraw()end
return
end
local I_=I.rec~=nil
I.forget()a.collect()local Hx=type(a3)=='string'and(a3:find('not enough memory',1,true)or a3:find('out of memory',1,true))if su or not Hx then su=false;error(a3,0)end
if I_ then su=true;a.U.redraw()else sf(t)end
end
function I.hexAt(h,m)
local an,c8
if I.big and(zZz.mO17 or zZz.d619)then
local dE,dJ=460/bz.w,452/bz.h
for k=1,bz.w*bz.h do
local bF,bh=p8(k,dE,dJ)local v=(aW(bF)-h)^2+(aW(bh)-m)^2
if not c8 or v<c8 then an,c8=k,v end
end
if c8 and c8<=20*20 then return an end
return
end
if not cv then return end
for k=1,bz.w*bz.h do
local bF,bh=I.spot(k,false,cv)local v=(bF-h)^2+(bh-m)^2
if not c8 or v<c8 then an,c8=k,v end
end
if an and c8<=48*48 then return an end
end
function I.swipe(ay,w)if I.big then return end
if math.abs(ay)>=math.abs(w)and math.abs(ay)<40 then ay=ay<0 and-80 or 80 end
I.move(-aW(ay/80),-aW(w/69))end
function I.move(bY,b4)local h,m=bz.xy(I.center)um,un=bY,b4
I.center=bz.idx(Y(h+bY,2,bz.w-3),Y(m+b4,3,bz.h-4))end

Sim.coldEnv[2836]=function()return AF,A_,Aj,Ax,FB,FD,G,Go,I,Jh,K,M,N,V,Y,Z,a,a7,aC,aU,aW,aY,bT,b_,bj,by,bz,ck,dA,eK,eh,fg,gf,h0,iC,iE,iF,iG,ia,ib,ir,iy,jY,jZ,kJ,kn,l6,lA,lS,lU,lc,lk,m2,mZ,ms,o2,o5,oR,p4,p8,pH,pv,q9,qP,qc,sb,sr,sx,up,v4,wZ,wh,wi,wz,y,y7,yT,yU,zH,zI,zb,zZz end
Sim.coldEnv[4372]=function()return BB,FA,I,Y,a,eK,fy,gf,ib,iy,jU,ks,lA,lJ,mB,qx,up,vU,wZ,wk,x9,xA,yT,yU,zZz end
Sim.coldEnv[5908]=function()return I,aW,b_,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aN={}a.Raster=aN
local K,hF=480,15
local mq=1<<31
local nw='>'..string.rep('I4',hF)local to=0xFFFFFFFF
function aN.able()return ctx and not aN.broken and ctx.image and ctx.image.decode and true or false
end
aN.new=zCc(4382);
local iZ=zCc(4383);
local z2=zCc(4384);
aN.bmp=zCc(4385);
aN.show=zCc(4386);
aN.drop=zCc(4387);
aN.decode=zCc(4388);

Sim.coldEnv[4373]=function()return K,a,aN,hF,iZ,mq,nw,to,z2 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,_=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local at=s.screens
local function jS(i,k,h,aF,ap)local F={}aF=aF or i.mins
ap=ap or X.costOf(i,E.town(),k or 0)if X.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(X.start(i))end
if aF>0 then F[#F+1]=a.span(aF)end
if ap>0 then F[#F+1]=a.money(ap)end
return#F>0 and table.concat(F,' · ')or nil
end
local function fa(i,k,h,aY,fv,eX)if type(i)=='string'then i=X.by[i]end
local am=X.can(i,k,h)local function dy()local W=X.run(i,k,h)
if W and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif W then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif eX then eX()end
end
end
local cL=i.sure and function()s.ask(a.T(i.name)..'?',fv or jS(i,k,h)or'',d(-792),dy)end or dy
return{'b',aY or a.T(i.name),cL,fv or jS(i,k,h),am}end
s.action=fa
s.moneyRow=zCc(3331);
local AH=zCc(5179);
local Gz=zCc(3379);
local hV=zCc(5379);
local I3=zCc(5969);
at.start=zCc(5380)
at.gen=zCc(3850)
at.cat=zCc(3380)
at.ask=zCc(3134)
at.home=zCc(4102)
local I,cx=a.Map,a.TownArt
local nB={s={'0D7','0D7'},l={'0D8','0D8'},p={'0D9','0D9'},a={'0DA','0DA'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}local function gg(t,m,b)s.round(8,m,464,b,10,2)end
local function aS(t,h,m,r,b,aY,aZ,hk)s.btn(h,m,r,b,aY,aZ,hk)end
at.layers=zCc(4366)
s.mapAt=zCc(5970);
at.spots=zCc(5377)
at.map=zCc(2871)
local dS,hB,qa zZz.hB0=hB;zZz.qa1=qa;zZz.dS2=dS;
local function Bs()zZz.dS2,zZz.hB0,zZz.qa1=nil,1,nil end
a.on('begin',Bs)a.on('load',Bs)local function B7(c)if zZz.qa1~=c.id or not c.cells[zZz.hB0]then zZz.dS2,zZz.hB0,zZz.qa1=nil,1,c.id end
end
s.openWard=zCc(3073);
local DF={townhall=1,station=1,hospital=1,market=1,church=1}local C7={[0]={'0Dh','0Dh'},{'0Di','0Di'},{'0Dj','0Dj'},{'0Dj','0Dj'},{'0Dk','0Dk'},{'0Dk','0Dk'},
{'0Dl','0Dl'},{'0Dl','0Dl'},{'0Dm','0Dm'},{'0Dm','0Dm'},{'0Dn','0Dn'}}local t7=zCc(5180);
local DW=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local Ij=zCc(5210);
local AY=zCc(5181);
at.place=zCc(3074)
local mx=zCc(2872);
s.heavy.start=zCc(5971)
s.heavy.hero=zCc(5972)
s.heavy.map=function()if not I.able()then return end
local bM,gz=I.next()if bM then return bM,d(-942),gz or I.held()end
return mx()end
s.heavy.place=function()
local c=E.town()B7(c)if cx.stale(c,zZz.hB0)then
return function()while not cx.step(c,zZz.hB0)and cx.quick()do end end,d(-941),cx.quick()and'now'or nil
end
end
local ug=zCc(5182);
at.spot=zCc(5183)
local wS={{'home',{'0Ee','0Ee'}},{'prod',{'0F0','0F0'}},{'trade',{'043','043'}},{'fun',{'0F1','0F1'}},{'care',{'0F2','0F2'}},{'civic',{'0F3','0F3'}},{'idle',{'0F4','0F4'}},{'land',{'0F5','0F5'}}}
local function yp(c,k)local g,f=y.at(c,k)if not g then return'land'end
if y.stageOf(f)==2 then return'idle'end
return g.cat
end
at.city=zCc(3385)
at.list=zCc(4389)
local mJ=1
a.on('begin',function()mJ=1 end)a.on('load',function()mJ=1 end)at.hero=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(b)..', '..E.age(),24)local qq=not b.home and d(-977)or b.home.town~=b.town and d(-978)
or b.home.own and d(-979)or b.home.kin and(a.People.withSister()and d(-16493)or d(-980))or b.home.flat and d(-981)or d(-982)if b.job then qq=qq..' · '..a.money(a.Work.weekPay(b,b.job))..d(-983)
elseif b.mayor and q.civ and q.civ.of then qq=qq..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-983)end
s.text(h,m+38,s.wrap(qq,18,380)[1]or'',18)if b.look and a.Face then
a.Face.draw(t,404,m-2,0.62,b.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local b2={d(-984),d(-985),d(-986),d(-987)}for g=1,4 do
local bc=8+(g-1)*117
s.btn(bc,m,113,40,b2[g],function()mJ=g;s.page=1 end,false,mJ==g)
end
end}}if mJ==2 then
e[#e+1]={'r',d(-988),a.cap(a.T(ag.edu[b.edu+1]))}e[#e+1]={'bar',d(-989),b.skill}e[#e+1]={'gap',8}for k=1,6 do
e[#e+1]={'bar',a.T(E.STATS[k][1]),(b.stats and b.stats[k]or 4)*10,b.stats and b.stats[k]or 4}
e[#e+1]={'s',a.T(E.STATS[k][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-990),s.link('rpg')}e[#e+1]={'b',d(-991),s.link('face')}return e
elseif mJ==3 and at.family then
local x=at.family()for g=2,#x do e[#e+1]=x[g]end
return e
elseif mJ==4 then
local x=at.fate()e[#e+1]={'b',d(-992),s.link('deeds')}for g=3,#x do e[#e+1]=x[g]end
if#x<3 then e[#e+1]={'t',d(-993)}end
return e
end
a.Dashboard.rows(e,b,c)return e
end
local C8={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local tf={{'0FY','0FY'},{'0FZ','0FZ'},{'0Fa','0Fa'},{'0Fb','0Fb'},{'0Fc','0Fc'}}
at.deals=function(cJ)local e={{'h',d(-770)}}local n7={{'g',{d(-932),s.link('work')}},{'g',{d(-812),s.link('home')},{d(-999),s.link('people')}},{'g'},{'g',{d(-963),s.link('city')}},{'g'}}
for B,o in ipairs(X.CATS)do local t=n7[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for B,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=n7[C8[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cs=type(cJ)=='number'and n7[cJ]
if cs then e[1]={'h',a.T(tf[cJ])};e[#e+1]=cs
else
e[#e+1]={'s',a.T(tf[1])};e[#e+1]=n7[1]local aO={'g'}for j=2,#n7 do if#n7[j]>1 then aO[#aO+1]={a.T(tf[j]),function()s.go('deals',j)end}end end
e[#e+1]={'s',d(-1000)};e[#e+1]=aO
end
local b=a.st.hero
local bm=E.rumour(E.town())if not cJ and not E.post(b)and bm then e[#e+1]={'s',a.F(d(-1001),y.name(bm))}end
return e
end
at.dead=zCc(5973)
at.flat=zCc(3646)

Sim.coldEnv[2838]=function()return E,I,K,a,aS,cx,d,gg,nB,s,y,zZz end
Sim.coldEnv[3094]=function()return AY,B7,DF,E,K,a,aS,cx,d,gg,s,y,zZz end
Sim.coldEnv[3350]=function()return E,Gz,K,X,a,d,fa,s,wS,y,yp end
Sim.coldEnv[3606]=function()return X,a,d,s,y end
Sim.coldEnv[3862]=function()return a,d end
Sim.coldEnv[4118]=function()return E,X,_,a,ag,at,d,fa,s,y end
Sim.coldEnv[4374]=function()return E,I,a,d,s,wS,y,yp end
Sim.coldEnv[5142]=function()return AH,AY,C7,DW,E,Ij,X,_,a,ag,d,fa,s,t7,ug,y end
Sim.coldEnv[5398]=function()return E,I3,a,at,d,hV,s,y end
Sim.coldEnv[5910]=function()return E,I,a,ag,d,mx,s,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,dL,_=a.L,a.U,a.Hero,a.Face,a.People
local at=s.screens
local Y=a.clamp
local T={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=T
for B,j in ipairs{'creator','letter','face','world','code','origin'}do s.bare[j]=true;s.plain[j]=true end
local t zZz.t0=t;
local function dt(l)s.bold(16,12,l,24);zZz.t0:line(0,50,480,50);zZz.t0:line(0,51,480,51)end
local function cq(h,m,r,b,aY,aZ,hk)s.btn(h,m,r-2,b-3,aY,aZ,hk)end
local gg=zCc(3603);
local function a8(aZ)return{{'img',10,function(ph)zZz.t0=ph;aZ()end}}end
local function hz(h,m,r,b,bp,aZ)s.round(h,m,r-2,b-3);s.foot(h,m,r-2,b-3);s.chevron(h+r//2,m+b//2-1,bp);s.hit(h,m,r,b,aZ)end
local function jL(...)s.scale(...)end
local Bv=zCc(3610);
T.reroll=zCc(5974);
local dm=zCc(3611);
local dz=zCc(3612);
a.years=dz
at.creator=zCc(3613)
at.letter=zCc(4372)
at.face=zCc(3638)
local Dg={{1925,{'0GE','0GE'}},
{1945,{'0GF','0GF'}},{1970,{'0GG','0GG'}},{9999,{'0GH','0GH'}},
}local lD,ny=1900,1960
local tb={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local IJ=zCc(5680);
at.world=zCc(5681)
at.code=zCc(3604)

Sim.coldEnv[3607]=function()return Bv,E,T,Y,a,a8,cq,d,dL,dm,dt,dz,gg,hz,s,zZz end
Sim.coldEnv[4375]=function()return T,a,a8,cq,d,dt,gg,s end
Sim.coldEnv[5655]=function()return Dg,IJ,T,Y,a,a8,cq,d,dt,gg,jL,lD,ny,s,tb,zZz end
Sim.coldEnv[5911]=function()return Bv,E,T,dL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s=a.L,a.U
local at=s.screens
local aj={defs={}}a.Scene=aj
function aj.def(z,v)if aj.defs[z]then error('duplicate id '..z)end aj.defs[z]=v end
local nj=zCc(4676);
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
local bQ=zCc(4882);
at.scene=zCc(4677)

Sim.coldEnv[4632]=function()return a,aj,bQ,d,nj,s end
Sim.coldEnv[4888]=function()return a,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local hG=a.data(204,0,44,"|hc_field:01|hc_lathe:02|hc_order:03|hc_till:04|hc_quiz:05|hc_seek:06|hc_cut:07|hc_dx:08|hc_scale:09|hc_pipes:0A|hc_ledger:0B|hc_truth:0C|hc_tune:0D|care_4:0E|care_3:0F|care_2:0G|care_1:0H|wk_e1:0I|wk_e2:0J|wk_e3:0K|wk_e4:0L|wk_e5:0M|wk_e6:0N|wk_e7:0O|wk_e8:0P|wk_e9:0Q|wk_tof:0R|wk_j1:0S|wk_j2:0T|wk_j3:0U|wk_j4:0V|wev_flood:0W|wev_harvest:0X|wev_epidemic:0Y|wev_strike:0Z|wev_building:0a|wev_fair:0b|wev_crisis:0c|wev_boom:0d|f_kin_parcel:0e|f_kin_help:0f|war_old:0g|sw_6:0h|sw_7:0i")a.WORDS=hG
function a.gap(j)return j*(1+(a.st.day-a.st.hero.day0)//3360)end
function a.fresh(L,dz,dQ)local q=a.st
local t=q.pgs or{}local w=t[L]if dQ then q.pgs=t;t[L]=((w or 0)>>17)+1<<17|q.day;return true end
return not w or q.day-(w&0x1FFFF)>=dz*336*(w>>17)
end
a.vary=zCc(5975);

Sim.coldEnv[5913]=function()return a,hG end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,ag=a.L,a.U,a.Hero,a.Town,a.W,a.K
local at=s.screens
local N,M,Y=math.max,math.min,a.clamp
local bN={}a.Story=bN
local R=40
bN.RATE=R
local function G(w)return w and d(w[1],w[2])or''end
local function S()return a.st.hero end
local cy=zCc(5976);
local od=zCc(5977);
local xp={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local f=setmetatable({},{__index=zCc(5978),__newindex=zCc(5979)})bN.alone=zCc(5980);
bN.homeless=zCc(5981);
local function V(aQ)return S().town==aQ end
local aB=zCc(5982);
local uO=zCc(5983);
local p9=zCc(5984);
local x0=zCc(5985);
local eG=zCc(5986);
local function eJ(B,l,ej)return eG(l)>=ej*6 end
bN.shift=zCc(5987);
bN.court=zCc(5988);
a.on('night',function()
local l=a.st.story
if l and l.ch==2 and not l.pend and(l.id=='rebuild'or l.id=='exile'or l.id=='air')and V(l.home or l.cid)and not a.st.way then
l.localDays=(l.localDays or 0)+1
end
end)local function aw(B,j)cy({mood=j})end
local function bi(aQ,j)cy({fame=j},aQ)end
local py=zCc(5989);
local Ft=zCc(5990);
local i1=zCc(5991);
local yo=zCc(5992);
local cK=zCc(5993);
local uk=zCc(5994);
local Gw=zCc(5995);
local function aJ(c1,qi,gO)a.news({qi,gO},0)end
local vS=zCc(5996);
local function ea(j)cy({skill=(j+1)//2})end
local Bh=zCc(5997);
local CK=zCc(5998);
local Fc=zCc(5999);
local function vV()return 1 end
local HR=zCc(6000);
local G7=zCc(6001);
local fP={{id='plain',story='letter',t={'0J5','0J5'},d={'0J6','0J6'}},{id='village',story='road',native=true,pick=CK,t={'0J7','0J7'},
d={'41+','41+'},go=zCc(6002)},{id='ruins',story='rebuild',native=true,pick=HR,t={'0J9','0J9'},
d={'0JA','0JA'},go=zCc(6003)},{id='lame',story='own_way',pick=vV,t={'0JB','0JB'},
d={'0JC','0JC'},go=zCc(6004)},{id='face',story='face',pick=vV,t={'0JD','0JD'},
d={'0JE','0JE'},go=zCc(6005)},{id='lungs',story='air',pick=G7,t={'0JF','0JF'},d={'0JG','0JG'},
go=zCc(6006)},{id='deaf',story='silence',native=true,t={'0JH','0JH'},d={'0JI','0JI'},go=zCc(6007)},{id='debt',story='debt',native=true,t={'0JK','0JK'},d={'0JL','0JL'},go=zCc(6008)},{id='prison',story='second',t={'0JM','0JM'},d={'0JN','0JN'},go=zCc(6009)},{id='heir',story='house',t={'0JP','0JP'},d={'0JQ','0JQ'},go=zCc(6010)},
{id='refugee',story='stranger',foreign=true,t={'0JR','0JR'},d={'0JS','0JS'},go=zCc(6011)},{id='orphan',story='sibling',t={'0JT','0JT'},d={'0JU','0JU'},go=zCc(6012)},{id='soldier',story='comrade',t={'0JV','0JV'},
d={'0JW','0JW'},go=zCc(6013)},{id='sailor',story='shore',t={'0JX','0JX'},d={'0JY','0JY'},go=zCc(6014)},{id='outcast',story='will',native=true,pick=vV,t={'0Ja','0Ja'},d={'0Jb','0Jb'},go=zCc(6015)},
{id='artist',story='canvas',t={'0Jc','0Jc'},d={'0Jd','0Jd'},go=zCc(6016)},
{id='exile',story='exile',foreign=true,t={'0Je','0Je'},d={'0Jf','0Jf'},go=zCc(6017)},{id='farmer',story='land',native=true,pick=CK,t={'0Jg','0Jg'},d={'41-','41-'},go=zCc(6018)},}bN.ORIGINS=fP
local kS={lame={{'0Ji','0Ji'},{'0Jj','0Jj'}},
scar={{'0Jk','0Jk'},{'0Jl','0Jl'}},lungs={{'0JF','0JF'},{'0Jm','0Jm'}},
deaf={{'0JH','0JH'},{'0Jn','0Jn'}},shell={{'0Jo','0Jo'},{'0Jp','0Jp'}},
record={{'0Jq','0Jq'},{'0Jr','0Jr'}},foreign={{'0Js','0Js'},{'0Jt','0Jt'}},
}bN.TRAITS=kS
local j0={{{'0Gk','0Gk'}}}local o7={letter=zCc(6019),road=zCc(6020),rebuild=zCc(6021),own_way=zCc(6022),face=zCc(6023),air=zCc(6024),silence=zCc(6025),
debt=zCc(6145),
comrade=zCc(6146),shore=zCc(6147),
will=zCc(6148),
canvas=zCc(6149),exile=zCc(6150),land=zCc(6151),legacy=zCc(6152),line=zCc(6153),widowed=zCc(6154),distant=zCc(6155),
second=zCc(6156),house=zCc(6157),stranger=zCc(6158),
sibling=zCc(6159),
}local w1,gU='fates.txt',nil zZz.gU0=gU;
bN.lived=zCc(6160);
bN.close=zCc(6161);
local xN,xO zZz.xO1=xO;zZz.xN2=xN;
local B5=zCc(6162);
bN.STORIES=o7
bN.kit={NEXT=j0,p=f,at=V,pay=aB,calm=aw,fame=bi,train=ea,effect=cy,befriend=cK,depart=uk,near=i1,worked=eJ}
local function cG(l)return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
bN.sums=cG
local ge=zCc(6163);
local ck=zCc(6164);
local nM=zCc(6165);
function bN.def()local l=a.st.story;return l and B5(l.id)end
function bN.chapter()local v=bN.def();return v and v[a.st.story.ch]end
function bN.originTitle()local D=fP[a.st.hero.origin or 0];return D and G(D.t)end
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
bN.aimText=zCc(5397);
bN.traitLines=zCc(3644);
bN.pickTown=zCc(6168);
bN.begin=zCc(6169);
bN.repay=zCc(6170);
local T=a.Create
s.bare.origin,s.plain.origin=true,true
at.origin=zCc(4406)
at.story=zCc(5398)
at.fate=zCc(3645)

Sim.coldEnv[3610]=function()return G,M,R,S,a,bN,cG,ck,d,ge,kS,nM,o7,s end
Sim.coldEnv[4378]=function()return G,M,T,Y,a,bN,cG,d,fP,s end
Sim.coldEnv[5402]=function()return G,R,S,a,bN,ck,d,eG,ge,nM,s end
Sim.coldEnv[5914]=function()return Bh,E,Fc,Ft,G,K,M,N,R,S,V,Y,a,aB,ag,aw,bN,bi,cK,cy,d,eJ,ea,i1,j0,od,p9,uO,vS,xp,y,yo end
Sim.coldEnv[6170]=function()return B5,E,G,Gw,K,M,N,R,S,V,Y,a,aB,aw,bN,bi,cG,cK,ck,cy,d,eJ,ea,f,fP,i1,j0,o7,od,py,vS,w1,x0,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,X,s,aq,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local at=s.screens
local a7,M,N,Y=math.floor,math.min,math.max,a.clamp
local R=40
local aX={}a.House=aX
local cG=zCc(6171);
local xs={{'b',{'0Ov','0Ov'},14,{'0Ow','0Ow'}},{'k',{'0Ox','0Ox'},20,{'0Oy','0Oy'}},
{'l',{'0Oz','0Oz'},18,{'0O+','0O+'}},{'o',{'00j','00j'},28,{'0O-','0O-'}},{'w',{'00T','00T'},48,{'0P0','0P0'}},
{'n',{'0P1','0P1'},30,{'0P2','0P2'}},{'g',{'0P3','0P3'},30,{'0P4','0P4'}},{'f',{'0P5','0P5'},36,{'0P6','0P6'}},
{'r',{'0P7','0P7'},26,{'0P8','0P8'}},{'d',{'0P9','0P9'},34,{'0PA','0PA'}},
{'s',{'0PB','0PB'},70,{'0PC','0PC'},true},{'p',{'0PD','0PD'},95,{'0PE','0PE'},true},
{'a',{'00e','00e'},36,{'0PF','0PF'},true,nil,true},{'c',{'0PG','0PG'},55,{'0PH','0PH'},true,1905,true},
}local jk={}for B,v in ipairs(xs)do jk[v[1]]=v end
local xE={{'s',{'0PI','0PI'},24,{'0PJ','0PJ'},nil,{'0PK','0PK'}},{'o',{'0PL','0PL'},30,{'0PM','0PM'},nil,{'0PN','0PN'}},
{'f',{'0PO','0PO'},22,{'0PP','0PP'},nil,{'0PQ','0PQ'}},{'y',{'0PR','0PR'},18,{'0PS','0PS'},1925,{'0PT','0PT'}},
}local xr={{'0PU','0PU'},{'0PV','0PV'},{'0PW','0PW'}}local qU={0,60,210}local lG={}for B,ay in ipairs(xE)do lG[ay[1]]=ay end
local DC,tq,tp=12,5,5
local jj=a.data(248,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local xK=a.data(292,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local qY=a.data(318,4,4,nil)local function hP(c,k)return c.id*1000+k end
local fO=zCc(4123);
local bW=zCc(6172);
local function z7(n)return bW(n,'[rdsp]')end
local cz=zCc(4124);
local vK=zCc(4125);
local FT=zCc(6173);
local function A8(cO)local v=jk[cO];return v and v[3]*R or 0 end
local lB,w5=14000,140
local wU={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local FU=zCc(5672);
local dr=zCc(3353);
local t6=zCc(3354);
local xJ={}function ag.worth(g)local w=xJ[g.id]if not w then local P=jj:get(g.id);w=P and dr(P[1],g)+t6(P[1].up)or false;xJ[g.id]=w end
return w or nil
end
local xb=setmetatable({},{__mode="k"})function y.loc(c)local aa=a.st and a.st.day or 0
local o=xb[c]if not o or o[1]~=aa then o={aa,a.px(Y(70+y.pop(c)//60,70,170)*100)//100};xb[c]=o end
return o[2]end
local function rf(w,c)local J=y.loc(c);return w//100*J+w%100*J//100 end
aX.byLoc=rf
function y.cost(c,g)return rf(ag.cost(g),c)end
local FL=zCc(4116);
aX.drawn=zCc(5184);
local d6=zCc(4117);
local function d3(c,k)local ig=a.st.houses
local ac=ig and ig[hP(c,k)]if ac and ac.k==c.plots[k]&63 then return ac end
end
local jU=zCc(4118);
local i_=zCc(6174);
local iP=zCc(6175);
aX.ensure=iP
local sD=zCc(6176);
local dK=zCc(6177);
local me=zCc(6178);
local z9=zCc(6179);
local iW=zCc(6180);
aX.income=iW
local function rP()
local q=a.st
local ae=q and q.hero and q.hero.home
if not(ae and ae.own)then return end
local c=q.towns[ae.town]if not y.isOpen(c,ae.plot)then return end
local g=y.at(c,ae.plot)if not g or g.cap==0 then return end
return jU(c,ae.plot),c,ae.plot
end
local lE={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local xF={stove='s',garden='g',furn='f',power='p',pipes='w'}aX.has=zCc(6181);
local qb,JT,kI,vR=y.price,y.fix,y.yield,y.rent
local function wv(c,k)local w=a.st.wall and a.st.wall[hP(c,k)]
return w and w//8==c.plots[k]&63 and w%8 or nil
end
aX.wallOf=wv
function aX.walls()return qY end
aX.setWall=zCc(6182);
y.wear=zCc(6183);
aX.cost=zCc(4647);
aX.plan=zCc(4648);
local function nn(c,k)local g=y.at(c,k)
local ac=d3(c,k)local r=wv(c,k)return rf(ac and dr(ac.r,g,r and qY:get(r)[2])+t6(ac.up)or ag.cost(g),c)end
y.price=zCc(3127);
y.fix=zCc(4616);
y.yield=zCc(6184);
function y.rent(c,g,k)local w=vR(c,g,k)local ac=k and d3(c,k)if ac and ac.inv>0 then w=w+w*#ac.up*3//100 end
return w
end
local wI=zCc(4126);
local mb=zCc(6185);
local AN=zCc(6186);
local Iy=zCc(6187);
local ri=zCc(6188);
local tI=zCc(6189);
local xQ=zCc(6190);
local function vg(c)return y.pop(c)>=600 end
local CC=zCc(6191);
local Ix=zCc(6192);
local Fi=zCc(6193);
local FK=zCc(6194);
local Jq=zCc(6195);
local CE=zCc(6196);
local function eX(z,aZ)local i=X.by[z]if not i then return end
local dy=i.run
i.run=function(b,c,k,h)local bt=(z=='sell_home'or z=='move_in')and(z=='sell_home'and b.home.plot or h or(X.ownHome(c)))or h
local F=dy(b,c,k,h)aZ(c,bt)return F
end
end
local tY=zCc(6197);
local BV=zCc(6198);
eX('buy',tY);eX('buy_home',tY);eX('move_in',tY)eX('sell',BV);eX('sell_home',BV)local function cl()local ig,P=a.st.houses,{}if ig then for L in pairs(ig)do P[#P+1]=L end end
table.sort(P)return P
end
local ar=zCc(6199);
if aj then
aj.def('house_lodger',{t={'0Qn','0Qn'},x={'0Qo','0Qo'},
o={{{'0Qp','0Qp'},zCc(6200)},{function()return cG(d(-1717))end,zCc(6201)},{{'0Qt','0Qt'},function()ar({mood=-4});return d(-1720)end}}})
end
a.on('week',zCc(2314))a.on('night',function(b8)local b=a.st.hero
if b8~='home'or not b or b.dead then return end
local ac,c=rP()if not ac or c.id~=b.town then return end
local n=ac.r
if bW(n,'b')==0 and b.energy>85 then b.energy=85 end
local dw=(bW(n,'l')>0 and 2 or 0)+(cz(ac,'p')and 2 or 0)+(cz(ac,'o')and 1 or 0)+math.min(3,FT(ac)//2)+(bW(n,'g')>0 and 1 or 0)+(bW(n,'a')>0 and 3 or 0)-(bW(n,'p')>0 and 2 or 0)if dw~=0 then E.fx({mood=dw})end
if bW(n,'k')>0 then E.fx({food=5})end
if bW(n,'a')>0 or cz(ac,'w')then b.clean=100 end
end)local af,dQ=aq.path,aq.mark
local bB=zCc(4127);
local cD=zCc(4128);
local g3=zCc(4129);
local bP=zCc(4144);
local ic=zCc(4130);
local eF=zCc(4131);
local bE=zCc(4132);
local hV=zCc(4145);
local iy=zCc(4133);
local rY=zCc(4134);
local dd=1900 zZz.dd0=dd;
local cu={}cu.b=zCc(4146);
cu.k=zCc(4147);
cu.l=zCc(4148);
cu.o=zCc(4149);
cu.w=zCc(4150);
cu.n=zCc(6202);
cu.g=zCc(6203);
cu.f=zCc(4151);
cu.r=zCc(4152);
cu.d=zCc(4153);
cu.s=zCc(4154);
cu.p=zCc(4155);
cu.a=zCc(4156);
cu.c=zCc(4157);
cu.A=zCc(4158);
cu.T=zCc(4159);
cu.U=zCc(4160);
cu.J=zCc(4161);
cu.H=zCc(4162);
cu.I=zCc(4163);
cu.K=zCc(4164);
cu.N=zCc(4165);
cu.F=zCc(4166);
cu.O=zCc(4167);
cu.V=zCc(4168);
cu.Z=zCc(4169);
cu.B=zCc(4170);
cu.W=zCc(4171);
cu.M=zCc(4172);
cu.Y=zCc(4173);
cu.R=zCc(4174);
cu.X=zCc(4175);
cu.G=zCc(4176);
cu.Q=zCc(4177);
cu.S=zCc(4178);
cu.E=zCc(4179);
cu.L=zCc(4180);
cu.C=zCc(4181);
cu.D=zCc(4182);
cu.P=zCc(4183);
cu.e=zCc(4184);
local dj,qT=430,136
local ez zZz.ez1=ez;
local z0=zCc(4135);
local lm=zCc(4136);
local FV=zCc(6204);
local kb=zCc(4137);
local ir=zCc(4138);
local n0=zCc(4139);
function aX.forget()zZz.ez1=nil end
local o9=zCc(4140);
local function Ih(cO)return(o9(cO))end
local B4=zCc(6205);
local CZ=zCc(6206);
local function uV()
local q,a0,g6=a.st,{},{}for B,c in ipairs(q.towns)do
for k=1,#c.plots do
if y.ownerOf(c.plots[k])==2 then
if not a0[c.id]then a0[c.id]={};g6[#g6+1]=c end
local J=a0[c.id];J[#J+1]=k
end
end
end
local ae=q.hero.home
if ae and ae.flat and not a0[ae.town]then a0[ae.town]={};g6[#g6+1]=q.towns[ae.town]end
return a0,g6
end
aX.holdings=uV
at.estates=zCc(3632)
s.dealsMore[#s.dealsMore+1]={{'0RG','0RG'},'estates',function()local B,g6=uV();return#g6>0 end}s.spotMore[#s.spotMore+1]=zCc(5185)
local bG={} zZz.bG2=bG;local dG=zCc(4185);
local cg=zCc(4141);
local a8=zCc(4142);
at.house=zCc(4143)
s.heavy.house=zCc(4119)
a.on('begin',function()zZz.ez1=nil;zZz.bG2={}end)a.on('week',function()local q=a.st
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
Sim.coldEnv[2331]=function()return E,M,R,a,ag,bW,cl,cz,d3,dK,iP,iW,i_,rP,sD,y end
Sim.coldEnv[3099]=function()return nn,qb,y end
Sim.coldEnv[3355]=function()return FU,R,lB,lG,w5,wU end
Sim.coldEnv[3611]=function()return B4,a,d,iP,jU,jj,s,uV,y end
Sim.coldEnv[4123]=function()return B4,CC,CE,CZ,E,FK,FL,FV,Fi,Ih,Ix,Iy,Jq,M,N,R,X,Y,a,a7,a8,aX,af,ag,aq,bB,bE,bP,cD,cg,cu,cz,d,d3,d6,dG,dQ,dj,eF,fO,g3,hP,hV,iP,iW,i_,ic,ir,iy,jU,jj,jk,kb,lG,lm,n0,o9,qT,qU,rY,ri,s,tI,vK,vg,wI,xE,xK,xQ,xr,xs,y,z0,z7,zZz end
Sim.coldEnv[4635]=function()return dr,jj,nn,qY,rf,t6,y end
Sim.coldEnv[5147]=function()return d,iP,jj,s,y end
Sim.coldEnv[5659]=function()return A8,a,jk,xK end
Sim.coldEnv[6171]=function()return A8,AN,CC,DC,E,M,N,R,a,a7,aX,af,ag,ar,bB,bE,bW,cD,cz,d,d3,d6,dK,fO,g3,hP,iP,iW,i_,ic,jU,jk,kI,lB,lE,lG,mb,me,qU,qY,rP,ri,sD,tI,tp,tq,vK,vg,w5,wI,wU,wv,xF,y,z7,z9 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,ag,X,aj,_=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local at=s.screens
local Y,N,M=a.clamp,math.max,math.min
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
local function fd(j)local a1=dI()a1.rng=(a1.rng*16807+11)%100003
return 1+a1.rng//7%j
end
local wP=200
local hG=a.data(322,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function ge(g)return hG:get(g)end
local Do='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local Dp='cash=发工钱=1;cash=这周进账=1;home=城里付着房租=1;body=快断粮了=1;body=露天=1;life=新年了;life=十七岁;life=学历;life=故事;'
..'life=父母;life=父亲;life=母亲;cash=债;body=病;body=你好了;body=挨饿;body=受伤;body=街头;work=工作;work=工伤;work=辞;home=房;home=赶;home=柴;home=肥皂;home=住;'local function uD(av,h)if not h then return av end
return(av:gsub('{(%a)}',function(o)local w=h[o]if not w then return nil end
local D={}for k,f in ipairs(w)do D[k]=a.T(f)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local ky,m0,mV={},nil,nil zZz.mV0=mV;zZz.m01=m0;zZz.ky2=ky;
local function uI()local q=a.st
if zZz.m01~=q then zZz.ky2,zZz.m01={},q end
if not q or#zZz.ky2==0 then return end
local P=zZz.ky2
zZz.ky2={}
local v=q.diary
if not v then v={};q.diary=v end
for B,f in ipairs(P)do
local u,c1,yY=f[1],f[2],nil
local l=a.newsText(u)local h=u.x
if h and not l:find('{%a}')then u.x=nil end
if not c1 then
l=uD(l,h)c1=u[2]~=0 and'town'or'life'for ja,eq,Hk in(a.zh and Dp or Do):gmatch('(%a+)=([^=;]+)=?(1?);')do
if l:find(eq,1,true)then c1,yY=ja,Hk~=''and 1 or nil;break end
end
end
v[#v+1]={u[1],c1,a.dump(u),yY}end
if#v>wP then
local F,Ci,gl={},#v//3,#v-wP+20
for k=1,Ci do if v[k][4]then gl=gl-1 end end
for k=1,#v do
if k<=Ci and v[k][4]then
elseif gl>0 then gl=gl-1
else F[#F+1]=v[k]end
end
q.diary=F
end
end
local JM=zCc(6207);
function c2.line(u,gT)gT=gT or a.lang
if gT~=a.lang and a.bankMode~='line'then return''end
return a.within(gT,JM,u)or''
end
a.on('begin',zCc(3871))a.on('clear',function()zZz.ky2,zZz.m01,zZz.mV0={},nil,nil end)a.on('beforeSave',uI)local Ho=a.news
function a.news(bO,aH,...)local q=a.st
if not q then zZz.mV0=nil;return end
local j=q.news
local al=j and j[1]Ho(bO,aH,...)local u=q.news and q.news[1]if u and u~=al and q.hero then
if zZz.m01~=q then zZz.ky2,zZz.m01={},q end
zZz.ky2[#zZz.ky2+1]={u,zZz.mV0 or false}if#zZz.ky2>=40 then pcall(uI)end
end
zZz.mV0=nil
end
function c2.note(c1,bO,aH,...)
zZz.mV0=c1
a.news(bO,aH,...)end
local function cU(c1,aH,sQ,a5,h)local zf,eL={},{}for k,f in ipairs(sQ)do eL[k]=f;zf[k]='{'..k..'}'end
local l=table.concat(zf,' ')if a5 and#a5>0 then
local F={}for B,f in ipairs(a5)do
if type(f)~='table'then F[#F+1]=f
elseif#eL<9 then eL[#eL+1]=f[1];F[#F+1]='{'..#eL..'}'..f[2]end
end
l=l..' ('..table.concat(F,', ')..')'end
local al=a.st.news[1]zZz.mV0=c1
a.news({l,l},aH,table.unpack(eL))local u=a.st.news[1]if h and u and u~=al then u.x=h end
local jc={}
for k,i in ipairs(eL)do jc[k]=a.T(i)end
return uD(a.F(l,table.unpack(jc)),h)end
c2.tell=cU
local function uL(z)local an
for B,f in ipairs(a.st.hero.pp)do if f.town==z and(not an or f.rel>an.rel)then an=f end end
return an
end
local function tO(ar,c,a5)
if not ar then return a5 or{}end
local b=a.st.hero
a5=a.Self.apply(ar,{as={satiety='food',craft='_',town='_'},town=c,parts=a5,who=ar.trust and uL(c.id)or nil,pay='luck'})if ar.craft and b.skill<40 then b.skill=b.skill+1;a5[#a5+1]={ge('name').skill,' +1'}end
if ar.town then for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=Y(f.rel+ar.town,0,100)end end end
return a5
end
local om=zCc(3633);
local sc=zCc(6208);
local nB=zCc(4638);
local function S()return a.st.hero end
local zT=zCc(4617);
local y5=zCc(2315);
local j_=a.data(327,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")c2.KINDS=j_
c2.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local CQ={'grid','motors','air','television','research','influx','revolt','panic'}c2.wave=zCc(2316);
local Dk={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local tl={epidemic=10,flood=4}local El={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local Dl={harvest={150,125},war={125,125}}local wW={influx=4,crisis=3,war=4}local function ko(bd,z)if bd.town~=0 then return bd.town==z end
local c=a.st.towns[z]return not bd.nat or not c or a.W.natOf(c)==bd.nat
end
local function kf()local a1=a.st and a.st.press;return a1 and a1.ev end
function c2.active(Q,z)local J=kf()if not J then return end
for B,bd in ipairs(J)do if bd.k==Q and ko(bd,z)then return bd end end
end
local function wC(bd)return bd.town==0 and om(bd.nat or sc())or y.pair(a.st.towns[bd.town])end
c2.spawn=zCc(2317);
local AI=zCc(3637);
local AJ=zCc(4883);
do
local gY=zCc(4884);
local aH=zCc(4885);
local ji={}for j=1,3 do
ji[j]={function(i)return cG(G(gY(i,j)[1]))end,function(i)return AJ(gY(i,j),S(),aH(i),c2.active(i.k,i.town))end,can=function(i)return AI(gY(i,j),S(),aH(i))end}
end
local b3=zCc(4886);
local av=zCc(4887);
for j=1,3 do
local D={}for p=1,j do D[p]=ji[p]end
aj.def('wev'..j,{t=b3,x=av,o=D})end
end
local Ig=zCc(4618);
local function d5(P,z,nY)local J,w=kf(),100
if not J or not J[1]then return w end
for B,bd in ipairs(J)do
local A=P[bd.k]if A and ko(bd,z)then w=w*(nY and A[nY]or A)//100 end
end
return w
end
for B,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=X.by[z]local aM=i and i.cost
if i and(type(aM)=='number'and aM>0 or type(aM)=='function')then
local nY=z=='buy_food'and 1 or 2
i.cost=function(c,k)local w=type(aM)=='function'and aM(c,k)or aM
if not kf()or not a.st.press.ev[1]then return w end
if z~='clothes'then w=w*d5(Dl,c.id,nY)//100 end
if c2.active('fair',c.id)then w=w*85//100 end
return w
end
end
end
local Ht=y.wage
function y.wage(c,aM)local w=Ht(c,aM)local J=kf()if J and J[1]then w=w*d5(El,c.id)//100 end
return w
end
local Hu=y.yield
y.yield=zCc(6209);
local Hs=E.vacancies
function E.vacancies(c)local F=Hs(c)local J=kf()if J and J[1]then
local o=y.scan(c)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local mW
for B,bd in ipairs(J)do if wW[bd.k]and ko(bd,c.id)then mW=M(mW or 9,wW[bd.k])end end
if mW then for j=#F,1,-1 do if j%mW==0 then table.remove(F,j)end end end
end
end
return F
end
if X.by.apply then
local sa=X.by.apply.test
X.by.apply.test=function(b,c,k,h)
if kf()and c2.active('strike',c.id)then return d(-1931)end
return sa and sa(b,c,k,h)end
end
local JD=zCc(2318);
local ek=a.data(344,39,39,nil)local th=a.data(383,44,44,nil)local nK='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local C_=zCc(4629);
local tm=6
local function pX(j)if a.zh then return(j-1)//12 ..'年'..G(ge('months')[(j-1)%12+1])end
return a.cap(G(ge('months')[(j-1)%12+1]))..' '..(j-1)//12 end
local function ol(aa)return(a.st.y0+aa//336)*12+aa%336//28+1 end
local AS=zCc(4630);
local Ef=a.data(427,52,52,nil)local xn,wV={0,0,18,32},{18,0,14,20}local D7={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local oY=a.data(479,8,8,nil)local Dd={'0XS','0XS'}local ub=zCc(4631);
local zQ=zCc(4632);
local Ak=zCc(4639);
local bK=zCc(4633);
local rn=zCc(4634);
local Ex=zCc(6210);
for z,c1 in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=c1,mins=10,cost=R,tire=0,from=0,to=a.DAY+1,name=c1=='ads'and{'0XT','0XT'}or{'0XU','0XU'},
test=zCc(4635),run=zCc(6211)}X.list[#X.list+1]=i;X.by[z]=i
end
local kV=zCc(4636);
local wX=a.data(487,72,72,nil)local qQ='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'c2.DAILY,c2.ADS=wX,oY
local fQ={'0Ea','0Ea'}local GH=zCc(2319);
function c2.happen(b8,zh)local a1,b,c=dI(),S(),E.town()if b.army and not zh then return end
local fD=GH(b,c,b8,a1)local k=zh
if not k then
local c3,g={},0
for bX in qQ:gmatch('([^;]*);')do
g=g+1
local W,aK=true,false
for r in bX:gmatch('%w+')do
if not fD[r]then W=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aK=true end
end
for B,n in ipairs(a1.recent)do if n==g then W=false end end
if W then
c3[#c3+1]=g
if aK then c3[#c3+1]=g end
end
end
if#c3==0 then return end
k=c3[fd(#c3)]
end
local v=wX:get(k)if not v then return end
a1.recent[#a1.recent+1]=k
if#a1.recent>16 then table.remove(a1.recent,1)end
local x,C=uL(c.id),b.job
local zS=C and y.at(a.st.towns[C.town],C.plot)local h={c={y.pair(c)},f=x and{_.pairs(x)}or{{'0Z3','0Z3'}},w={zS and zS.name or fQ}}
return cU('case',b.town,{v[2]},tO(v[3],c),h)end
local function gX(b8)local q,b=a.st,S()if not b or b.dead then return end
local a1=dI()local j=ol(q.day)if j~=a1.mon then
a1.mon=j
if not a1.plan and fd(2)==1 then
local jA={'fair','building','fair','flood','epidemic'}
local z=fd(3)>1 and b.town or fd(#q.towns)local Q=jA[fd(#jA)]if Q=='flood'and K.around(q.towns[z],'w')==0 then Q='fair'end
a1.plan={k=Q,town=z,day=q.day+12+fd(14)}end
end
local m=a.year()if not a1.y then a1.y=m
elseif a1.y~=m and a.month()>=3 then
a1.y=m
local k=C_(m)if k then c2.note('world',ek:get(k)[2],0)end
end
if a1.ev[1]and not b.ill then
local bb=0
for B,bd in ipairs(a1.ev)do
if tl[bd.k]and ko(bd,b.town)then bb=bb+(bd.guard and tl[bd.k]//2 or tl[bd.k])end
end
if bb>0 then
if b.food<30 then bb=bb*2 end
if b.clean<20 then bb=bb*2 end
bb=bb*(8-E.q(6))//8
if fd(1000)<=bb then
y5(b)c2.note('body',{'0Z4','0Z4'},b.town)
end
end
end
local C=b.job
if C and C.out then if q.day<C.out then C.due=0 else C.out=nil end end
a1.gap=a1.gap-1
if a1.gap<=0 and fd(4)==1 then a1.gap=3;c2.happen(b8)end
a1.town=b.town
end
a.on('night',gX)a.on('week',function()local b=a.st and S()if not b or b.dead then return end
JD()local l0=dI().iss
if l0[1]and l0[#l0].n>=ol(a.st.day)-1 then b.paper=a.st.day//7 end
end)if X.by.paper then
for j=#X.list,1,-1 do if X.list[j].id=='paper'then table.remove(X.list,j)end end
X.by.paper=nil
end
local Ca=s.tabs
local dt=zCc(3634);
local gG=zCc(3635);
local pP,u0=1,nil zZz.u03=u0;
s.journalTabs=s.journalTabs or{}
local Fa=zCc(3123);
local vz=zCc(3124);
at.journal=function()uI()local b2,je={d(-2248),d(-2249)},{Fa,vz}
for B,u in ipairs(s.journalTabs)do b2[#b2+1]=a.T(u[1]);je[#je+1]=u[2]end
if pP>#je then pP=1 end
local e={{'h',d(-771)},Ca(b2,pP,function(v)pP=v end)}je[pP](e)return e
end
at.events=zCc(3636)
s.dealsMore[#s.dealsMore+1]={{'0ZA','0ZA'},'events',function()local J=kf();return J and J[1]~=nil end}local m3=1 zZz.m34=m3;
local fR={} zZz.fR5=fR;a.on('begin',function()zZz.fR5={}end);a.on('clear',function()zZz.fR5={}end)
at.press=zCc(4637)
s.dealsMore[#s.dealsMore+1]={{'0Z7','0Z7'},'press'}s.spotMore[#s.spotMore+1]=zCc(5186)

Sim.coldEnv[2332]=function()return Dk,Ig,R,S,a,ag,aj,c2,dI,fd,j_,ko,uL,wC,y end
Sim.coldEnv[3100]=function()return G,a,c2,d,dI,ge,kV,ol,pX,s,zZz end
Sim.coldEnv[3612]=function()return AI,AJ,E,G,R,S,a,cG,d,dI,dt,gG,j_,ko,s,wC end
Sim.coldEnv[3868]=function()return a,zZz end
Sim.coldEnv[4636]=function()return AS,Ak,CQ,C_,Ca,D7,Dd,E,Ef,G,K,N,R,S,X,Y,_,a,ag,bK,c2,cG,cU,d,dI,dt,ek,fd,gG,ge,j_,kV,ko,nB,nK,oY,ol,om,pX,rn,s,sc,tO,th,ub,wV,xn,y,zQ,zT,zZz end
Sim.coldEnv[4892]=function()return E,G,N,R,a,aj,cG,d,fd,j_,om,tO,y,y5,zT end
Sim.coldEnv[5148]=function()return c2,d,s,y end
Sim.coldEnv[6172]=function()return E,Ex,Hu,K,a,ag,c2,d,dI,kf,oY,ol,rn,tm,uD,ub,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,_,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at=s.screens
local Y,N,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local hd={}a.Talk=hd
local function G(w)return d(w[1],w[2])end
local cG=zCc(4888);
local T={}local function kv()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(559,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local C3={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local Dv={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local tC={0,18,32,46,60}local w9={work=2,town=3,gossip=4,complain=5,praise=6,life=7}hd.tier=zCc(4614);
local oM=zCc(6212);
local vh=zCc(6213);
hd.temper,hd.moodOf=oM,vh
local zc=zCc(6214);
local m6=zCc(5163);
local em=zCc(4889);
local HI=zCc(6215);
local jE=zCc(4890);
local be=zCc(6216);
local gL=zCc(6217);
local xY=zCc(6218);
local r2=zCc(6219);
local ck=zCc(6220);
hd.fill=ck
local bK=zCc(6221);
local Ez=zCc(6222);
local Cg=zCc(6223);
local zp=zCc(5211);
local function qt(z)return function(b,c,k,f)if not f or not f.rel then return d(-2767)end
local am=be(f)if am then return am end
if z=='lesson'then
if not f.trade and(f.work==0 or not y.isOpen(c,f.work))then return d(-739)end
if f.rel<12 then return d(-736)end
if b.learnDay==a.st.day then return d(-2768)end
if b.skill>=Cg(f)then return d(-2769)end
elseif z=='present'and a.st.day-(f.giftDay or-99)<7 then return d(-2770)end
end
end
local function dy(z)return function(b,c,k,f)local aa=a.st.day
if z=='lesson'then
b.learnDay=aa
a.School.lesson(b,f)b.skill=M(Cg(f),b.skill+(f.rel>=55 and 2 or 1))if f.last~=aa then f.rel=Y(f.rel+5,0,100);f.last=aa end
return a.F(d(-2771),b.skill)..ck(ak:get('lesson')[aa%4+1],f)
elseif z=='present'then
local t,cH=zp(),oM(f)local e1=t[3]:find(tostring(cH),1,true)and 2 or((T.gift or 1)+cH)%5==0 and 0 or 1
local j=e1==0 and-2 or t[e1==2 and 4 or 5]f.giftDay=aa
f.rel=Y(f.rel+j,0,100)if f.mate and f.love and j>0 then f.love=Y(f.love+j//2,0,100)end
return ck(ak:get('gave')[e1+1],f)..' '..a.F(d(-2772),(j>0 and'+'or'')..j)end
return a.F(d(-731),_.name(f))end
end
local function aI(z,ab,c)c.id,c.cat,c.name,c.test,c.run=z,'people',ab,qt(z),dy(z)
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,a.DAY+1
X.list[#X.list+1]=c;X.by[z]=c
end
aI('chat',{'0hL','0hL'},{mins=30,tire=3})aI('lesson',{'0hM','0hM'},{mins=60,tire=7})aI('present',{'0hN','0hN'},{tag='goods',mins=30,cost=function()return zp()[2]*R end})
hd.open=zCc(6224);
local us=zCc(6225);
local HY=zCc(6226);
hd.say=zCc(6227);
hd.answer=zCc(6228);
local k4=zCc(6229);
local gg=zCc(6230);
local jS=zCc(6231);
local f7=zCc(4625);
local AE=zCc(6232);
at.people=zCc(4615)
at.person=zCc(4626)
at.talk=zCc(5406)
local nx={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}local gt={4,-2,8,-3,-4,5}local f8=zCc(4891);
local Br=zCc(3901);
local i3=zCc(6233);
local H8=zCc(4892);
local H7=zCc(4893);
local vy=zCc(4894);
local AB=zCc(4895);
local vN=zCc(6234);
local HJ=zCc(4896);
local function Cj(aY,ax,cL)local D={}for k=1,3 do D[k]={function(i)return aY(i,k)end,function(i)return cL(i,k)end,can=ax and function(i)return ax(i,k)end}end
return D
end
aj.def('tk_req',{t={'0hu','0hu'},who=em,
x=zCc(4897),o=Cj(zCc(3902),H7,H8)})aj.def('tk_pal',{who=em,t=zCc(4898),
x=zCc(4899),o=Cj(zCc(4900),nil,HJ)})local HK=zCc(5164);
local Ed={money=1215,bet=1540,blood=625}a.on('week',zCc(2320))a.on('night',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
for B,f in ipairs(b.pp)do
if f.rel>=55 and not f.fr then
f.fr=true
if not f.kin then a.news({'0hx','0hx'},0,_.pairs(f))end
elseif f.fr and f.rel<45 then f.fr=nil end
end
local A=q.talk
if not A then return end
for k=#A.owed,1,-1 do
local D=A.owed[k]if q.day>=D.due then
local f=em(D)if not f then table.remove(A.owed,k)
elseif D.k==2 then
if aj.push('tk_pal',m6(f,{k=a.rnd(100)<=61+f.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,k)end
else
local h,m=_.pairs(f)local j=vN(D.town,D.amt)if j<D.full then a.news({'0hy','0hy'},0,h,m,a.money(j),a.money(D.full))
else a.news({'0hz','0hz'},0,h,m,a.money(j))end
table.remove(A.owed,k)end
end
end
end)
Sim.coldEnv[2333]=function()return E,Ed,HK,M,N,R,a,aj,ak,kv,m6 end
Sim.coldEnv[3869]=function()return Br,E,G,_,a,ak,d,f8 end
Sim.coldEnv[4637]=function()return E,X,_,a,be,d,f7,gg,hd,jE,jS,s,y end
Sim.coldEnv[4893]=function()return AB,Br,E,G,HI,M,N,R,Y,_,a,ak,cG,d,em,f8,gt,hd,i3,jE,nx,vN,vy end
Sim.coldEnv[5149]=function()return E,R,T,a,ak,em end
Sim.coldEnv[5405]=function()return AE,E,G,R,T,X,_,a,ak,cG,d,f7,gg,hd,jS,k4,y end
Sim.coldEnv[6173]=function()return C3,Dv,E,Ez,G,HY,K,M,N,R,T,X,Y,_,a,ag,ak,bK,cG,ck,d,em,gL,hd,kv,m6,oM,r2,s,tC,us,vh,w9,xY,y,zc end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,y,ag,aj,_=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local Y,N,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local kK={}a.Days=kK
local function S()return a.st.hero end
local d5=zCc(6235);
local pi=a.People.cases
local aJ=zCc(3903);
local bE=zCc(4678);
local pl=zCc(6236);
local ed=E.boss
local q8=zCc(6237);
local ee=zCc(6238);
local x_=false zZz.x_0=x_;
local uN=zCc(4901);
local cU=zCc(4902);
local dT=zCc(4903);
local j2=a.data(621,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local Ek=a.data(710,10,10,nil)local DU=a.data(720,7,7,nil)local D8={zCc(6239),zCc(6401),zCc(6402),}local HC=zCc(4904);
kK.spec=zCc(3904);
local se=zCc(3905);
local dy=zCc(4905);
local ci=zCc(3906);
local function AQ(n6)return setmetatable({t=function(i)local v=se(n6 or i.id);return v and a.T(v.t)or''end,x=function(i)local v=se(n6 or i.id)if not v then return''end
local l=aJ(v.x,i)local A=v.more
if A then l=l..'\n'..aJ(A[(a.year()+#(n6 or i.id))%#A+1],i)end
return l
end,who=function(i)return bE(i)end,},{__index=function(B,g)if g~='o'then return end
local i=ci()local z=n6 or i and i.id
local v=z and se(z)if not v then return end
local F={}for k,D in ipairs(v.o)do
local bX=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and kK.spec(D[2])F[k]={mark=D.mark,function(h)local J=aJ(D[1],h);return o and J..' · '..a.Check.word((a.Check.odds(o)))or J end,function(h)return dy(v,D,n6 and{id=n6}or h)end,can=bX and function()return dT(bX)end or nil}
end
return F
end})end
aj.def('day',AQ())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
aj.def(z,AQ(z))end
local tw,xu,td,w7,xy={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local xB={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=tw,plant=tw,sawmill=tw,mine={'d_press','q_find'},market=xu,shop=xu,store={'d_change','d_queue','d_penny'},tavern=td,cafe=td,restaurant=td,bank={'d_penny'},hospital=w7,clinic=w7,
school=xy,college=xy,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local lD={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local ny={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fQ={'d_strike','d_invent'}local xv={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local w8={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
kK.TRADE,kK.STREET,kK.WORK,kK.HOLIDAYS=xB,xv,fQ,w8
local tt=10
kK.page=se
local function yw(q)q=q or a.st
local v=q.days
if not v then
local aa=q.day
v={n=aa+12,v=aa+20,h=aa+30,r=aa+3,last=aa-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
local a6=1 zZz.a61=a6;
local function gx(z,d2,bU)local V=a.st.seen[z]if V and a.st.day-V<=d2*zZz.a61 then return false end
if bU and(bU<(lD[z]or 1)or bU>(ny[z]or 4))then return false end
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
local qB=zCc(2321);
local aS=zCc(2322);
local o0={45,30,40,30,18,35,18,18,25,25}local ou=zCc(5149);
local EK=zCc(2323);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.health<=0 then return end
local v=yw()local aa=q.day
local A,Fu=a.month(),aa%28+1
for Gi,u in ipairs(w8)do
if u[1]==A and u[2]==Fu then
if not(b.jail or b.army)and aj.waiting()==0 and(a.year()+Gi)%2==0 and a.fresh(u[3],q.detail==3 and 3 or 5)and aS(u[3],{},v)then a.fresh(u[3],0,true)end
return
end
end
if b.ill and b.ill.sev==2 or b.health<20 or b.jail or b.army or aj.waiting()>0 or aa-v.last<3 then return end
if aa-b.day0<12 then return end
if aa%7==0 then
if aa>=v.v and ou(v)then return end
if aa>=v.h and EK(v)then return end
end
if aa<v.n or b.inc and aa-(b.inc.day or-10)<3 then return end
local O=qB()if O>0 then
local z,d0=qB(a.rnd(O))if z then aS(z,{w=d0 or nil},v)end
end
v.n=aa+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local cL=a.A and a.A.by.go
if cL then
local aG=cL.run
cL.run=function(b,c,k,h)local av=aG(b,c,k,h)
local b1=h and h.mode and h.mode.id
if(b1=='foot'or b1=='cart')and not b.dead and not(b.jail or b.army)and aj.waiting()==0 then
local v=yw()local aa=a.st.day
if aa>=v.r and aa-v.last>=2 and aa-b.day0>=12 then
local z=b1=='foot'and a.rnd(4)or 4+a.rnd(3)
if z==v.rl then z=b1=='foot'and z%4+1 or 5+(z-4)%3 end
local A=a.month()if z==2 and(A<6 or A>8)then z=4 elseif z==3 and a.winter()then z=1 end
if aS('r'..z,{},v)then v.rl=z end
v.r=aa+28+a.rnd(28)end
end
return av
end
end

Sim.coldEnv[2334]=function()return R,S,a,aj,fQ,gx,xB,xv,y,zZz end
Sim.coldEnv[3870]=function()return DU,Ek,R,S,_,a,d,j2,pi,y end
Sim.coldEnv[4638]=function()return S end
Sim.coldEnv[4894]=function()return D8,E,HC,M,N,R,S,a,aJ,ag,bE,cU,d,ee,kK,pl,q8,uN,zZz end
Sim.coldEnv[5150]=function()return S,a,aS,o0,tt end
Sim.coldEnv[6174]=function()return E,M,N,R,S,Y,a,aJ,bE,d,d5,ed,uN end
Sim.coldEnv[6430]=function()return R,S,a,cU,d end
end

end}
