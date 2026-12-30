return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local bz,y,bj=a.W,a.Town,a.hash
local I={big=false}a.Map=I
local a7,N,M,lL=math.floor,math.max,math.min,math.abs
local function aW(w)return a7(w+0.5)end
local Y=a.clamp
local eJ,gg,DB=82,575,319
local iE,iF={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local ac,ge,co={},0,0 zZz.ge0=ge;zZz.co1=co;zZz.ac2=ac;
local lC,ib={fill=true},{fill=true,color=0}local aU={}local w_=2400
local fG,gt,ha,hb=0,eJ,479,gg zZz.hb3=hb;zZz.fG4=fG;zZz.gt5=gt;zZz.ha6=ha;
local o3={0,0}local eF,en=o3,nil zZz.eF7=eF;zZz.en8=en;
local function iy(a2,a9,a_,az,P,t)zZz.fG4,zZz.gt5,zZz.ha6,zZz.hb3,zZz.eF7,zZz.en8=a2 or 0,a9 or eJ,a_ or 479,az or gg,P or o3,t
end
local function su(h,m,r,b,lw,t)local al,rb=N(zZz.gt5,m),M(zZz.hb3+1,m+b)if al>=rb then return end
if t then return t:rect(h,al,r,rb-al,lw==0 and ib or lC)end
if not zZz.en8 then zZz.ac2[#zZz.ac2+1]={h+zZz.eF7[1],al+zZz.eF7[2],r,rb-al,lw};return end
if lw~=3 then
local J,n=N(zZz.fG4,h),M(zZz.ha6+1,h+r)if J>=n then return end
h,r=J,n-J
end
for g=1,#zZz.eF7,2 do
zZz.en8:rect(h+zZz.eF7[g],al+zZz.eF7[g+1],r,rb-al,lw==0 and ib or lw==1 and lC or nil)end
end
function aU.cut(h,m,r,b)su(h,m,r,b,0)end
function aU.ink(h,m,r,b)su(h,m,r,b,1)end
function aU.box(h,m,r,b)su(h,m,r,b,3)end
local aY=zCc(4373);
local function fg(k,l,j)return bj(zZz.co1,k,l)%j+1 end
local function K(k)local o=bz.raw(k);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(k)local o=bz.raw(k);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aC(k)local o=bz.raw(k);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function dA(k)local B,m=bz.xy(k);return m<bz.h//3 and 1 or 2 end
local function Gn()return false end
local bU,pv=bz.side,bz.ekey
local Dz,qQ=560,56
local e9=Dz zZz.e99=e9;
local function qy(t,ao)local B,a3=t:polyline(ao)if a3=='limit_exceeded'then error(a3,0)end
end
local function oL(ao,t)if#ao<4 then return end
if t then return qy(t,ao)end
local ay,w=0,0
for p=1,#zZz.eF7,2 do
local i,e=zZz.eF7[p]-ay,zZz.eF7[p+1]-w
if i~=0 or e~=0 then for g=1,#ao,2 do ao[g],ao[g+1]=ao[g]+i,ao[g+1]+e end end
ay,w=zZz.eF7[p],zZz.eF7[p+1]if zZz.en8 then qy(zZz.en8,ao)end
end
if zZz.en8 then return end
zZz.ge0=zZz.ge0+1
zZz.ac2[#zZz.ac2+1]=a.Iso.pack(ao)end
local function eh(h,m,r,b)zZz.ge0=zZz.ge0+1;aU.ink(h,m,r,b)end
local function yu(a_,az,dp,dq)if a_>=zZz.fG4 and dp>=zZz.fG4 and a_<=zZz.ha6 and dp<=zZz.ha6 and az>=zZz.gt5 and dq>=zZz.gt5 and az<=zZz.hb3 and dq<=zZz.hb3 then
return a7(a_+0.5),a7(az+0.5),a7(dp+0.5),a7(dq+0.5)end
local ev,jQ,bZ,b4=0,1,dp-a_,dq-az
for l=1,4 do
local f=l==1 and-bZ or l==2 and bZ or l==3 and-b4 or b4
local p=l==1 and a_-zZz.fG4 or l==2 and zZz.ha6-a_ or l==3 and az-zZz.gt5 or zZz.hb3-az
if f==0 then if p<0 then return nil end
else
local n=p/f
if f<0 then if n>jQ then return nil elseif n>ev then ev=n end
else if n<ev then return nil elseif n<jQ then jQ=n end end
end
end
return aW(a_+ev*bZ),aW(az+ev*b4),aW(a_+jQ*bZ),aW(az+jQ*b4)
end
local function b_(ao,t)for k=2,#ao,2 do
if ao[k]<zZz.gt5 or ao[k]>zZz.hb3 or ao[k-1]<zZz.fG4 or ao[k-1]>zZz.ha6 then
local dy={}for C=1,#ao-3,2 do
local h,m,ay,w=yu(ao[C],ao[C+1],ao[C+2],ao[C+3])if h then
if#dy==0 or h~=dy[#dy-1]or m~=dy[#dy]then
oL(dy,t)
dy={h,m}end
dy[#dy+1],dy[#dy+2]=ay,w
end
end
oL(dy,t)return
end
end
oL(ao,t)end
local qq,lv,so={},nil,false zZz.lv10=lv;zZz.so11=so;zZz.qq12=qq;
local function ir(ab,h,m,aZ,...)local l=zZz.en8 and not zZz.so11 and zZz.qq12[ab]if not l then return aZ(...)end
local J,c=h-l[5],m-l[6]
local n,e=J+l[3],c+l[4]if J>zZz.ha6 or c>zZz.hb3 or n<=zZz.fG4 or e<=zZz.gt5 then return end
local D=l[7]if J<zZz.fG4 or c<zZz.gt5 or n>zZz.ha6+1 or e>zZz.hb3+1 then
local l3,oM=N(J,zZz.fG4),N(c,zZz.gt5)D={src={x=l[1]+l3-J,y=l[2]+oM-c,w=M(n,zZz.ha6+1)-l3,h=M(e,zZz.hb3+1)-oM}}J,c=l3,oM
end
for g=1,#zZz.eF7,2 do zZz.en8:image(l[8],J+zZz.eF7[g],c+zZz.eF7[g+1],D)end
end
local function l8()return{id={},pos={},head={},dest={},prev={}}end
local function hL(c_,i,e)local g=#c_.dest+1
c_.dest[g],c_.prev[g],c_.head[i]=e,c_.head[i],g
end
local function CI(c_,h,m)local L=(h+64)*4096+m+64
local w=c_.id[L]if not w then w=#c_.pos+1;c_.id[L],c_.pos[w],c_.head[w]=w,L,0 end
return w
end
local function h0(c_,a_,az,dp,dq)a_,az,dp,dq=yu(a_,az,dp,dq)if not a_ or(a_==dp and az==dq)then return end
local i,e=CI(c_,a_,az),CI(c_,dp,dq)local g=c_.head[i]while g~=0 do
if c_.dest[g]==e then return end
g=c_.prev[g]end
hL(c_,i,e);hL(c_,e,i)
end
local function AZ(c_,ao)for g=1,#ao-3,2 do h0(c_,ao[g],ao[g+1],ao[g+2],ao[g+3])end end
local function lU(c_)local F,dt,k7,eD={},c_.head,c_.dest,c_.prev
local function cT(w)if#F>=qQ*2 then
local h,m=F[#F-1],F[#F]
oL(F);F={h,m}end
local iB=c_.pos[w]F[#F+1]=iB//4096-64;F[#F+1]=iB%4096-64
end
local function ew(w)local g=dt[w]if g==0 then return end
local r=k7[g]dt[w]=eD[g]local al=dt[r]g=al
while k7[g]~=w do g=eD[g]end
k7[g],dt[r]=k7[al],eD[al]
return r
end
local function qC(l)local q={l}F={};cT(l)while#q>0 do
local w=q[#q]local r=ew(w)if r then q[#q+1]=r;cT(r)else
local g=#q-1
while g>0 and dt[q[g]]==0 do g=g-1 end
if g==0 then break end
if#q-g<=24 then for C=#q-1,g,-1 do cT(q[C])end
else oL(F);F={};cT(q[g])end
for C=#q,g+1,-1 do q[C]=nil end
end
end
oL(F);F={}end
for w=1,#c_.pos do if dt[w]~=0 and eD[dt[w]]==0 then qC(w)end end
for w=1,#c_.pos do while dt[w]~=0 do qC(w)end end
end
local function p4()return{id={},x={},y={},nb={},n=0}end
local function Bj(n,h,m)
h,m=aW(h),aW(m)local L=(h+2048)*8192+m+2048
local w=n.id[L]if not w then w=n.n+1;n.n=w;n.id[L]=w;n.x[w],n.y[w],n.nb[w]=h,m,{}end
return w
end
local function ss(n,a_,az,dp,dq)local i,e=Bj(n,a_,az),Bj(n,dp,dq)if i==e then return end
local gE=n.nb[i]for g=1,#gE do if gE[g]==e then return end end
gE[#gE+1]=e;n.nb[e][#n.nb[e]+1]=i
end
local function sy(n,cT,wG,hv)hv=hv or 3
for w=1,n.n do
local cb,h,m=n.nb[w],n.x[w],n.y[w]if#cb==2 then
local ce,cf=(h+n.x[cb[1]])/2,(m+n.y[cb[1]])/2
local bd,a0=(h+n.x[cb[2]])/2,(m+n.y[cb[2]])/2
local ho,gC=ce,cf
for g=1,hv do
local c=g/hv
local bF=(1-c)*(1-c)*ce+2*c*(1-c)*h+c*c*bd
local bh=(1-c)*(1-c)*cf+2*c*(1-c)*m+c*c*a0
if g<hv and wG>0 then
local b=(h*31+m*17+g*53)%7-3
bF,bh=bF+b*wG/3,bh+((b*5)%7-3)*wG/3
end
cT(ho,gC,bF,bh);ho,gC=bF,bh
end
else
for g=1,#cb do cT((h+n.x[cb[g]])/2,(m+n.y[cb[g]])/2,h,m)end
end
end
end
local ra=zCc(5965);
local function za(ao,h,m,b)local r=aW(b*0.42)local j=#ao
local function f(i,e)ao[j+1],ao[j+2]=i,e;j=j+2 end
f(h-r,m-3);f(h-aW(r*0.35),m-3-a7(b/3));f(h-aW(r*0.72),m-3-a7(b/3))f(h-aW(r*0.2),m-3-a7(b*0.66));f(h-aW(r*0.45),m-3-a7(b*0.66));f(h,m-3-b)
local cr=false
for bu=2,b,2 do
local bV=bu<=b/3 and bu/(b/3)*0.45 or bu<=b*0.67 and 0.2+(bu-b/3)/(b/3)*0.52 or 0.35+(bu-b*0.67)/(b/3)*0.65
local i,e=h,h+aW(r*bV)if cr then i,e=e,i end
cr=not cr
f(i,m-3-b+bu);f(e,m-3-b+bu)end
f(h,m-3);f(h,m)end
local function AE(ao,h,m,l)
local j=#ao
local function f(i,e)ao[j+1],ao[j+2]=h+aW(i*l),m+aW(e*l);j=j+2 end
f(-1,0);f(-1,-5);f(-5,-5);f(-7,-8);f(-5,-11);f(-5,-14);f(-1,-16);f(3,-15);f(6,-12);f(7,-8);f(5,-5);f(1,-5)f(5,-6);f(6,-8);f(1,-7);f(6,-10);f(5,-12);f(1,-10);f(1,0)
end
local ly zZz.ly13=ly;
local v9=zCc(2852);
local function by(h,m,b,p6,Gr)if zZz.en8 and zZz.lv10 and not zZz.so11 then return ir((p6 and'o'or'f')..b,h,m,v9,h,m,b,p6)end
if p6 then AE(zZz.ly13,h,m,b/15)else za(zZz.ly13,h,m,b)end
if not Gr then
b_(zZz.ly13)for k=#zZz.ly13,1,-1 do zZz.ly13[k]=nil end
end
end
local function oS(P)local of=false
if zZz.en8 and zZz.lv10 then
local db
for B,c in ipairs(P)do
by(c[1],c[2],c[3],c[4])
of=db and not of and not(c[4]and db[4])and lL(c[1]-db[1])<=24 and lL(c[2]-db[2])<=5
if of then b_({db[1],db[2],c[1]-(c[4]and 1 or aW(c[3]*0.42)),c[2]-(c[4]and 0 or 3)})end
db=c
end
return
end
for g,c in ipairs(P)do
local j=P[g+1]
of=not of and j and not(c[4]and j[4])and lL(j[1]-c[1])<=24 and lL(j[2]-c[2])<=5
by(c[1],c[2],c[3],c[4],of)end
end
local le=zCc(2853);
local function V(h,m,ao)local F={}for g=1,#ao,2 do F[g]=h+ao[g];F[g+1]=m+ao[g+1]end
b_(F)end
local Aw=zCc(2854);
local function kn(h,m,r,b)ir('h'..r..'_'..b,h,m,Aw,h,m,r,b)end
local cx={}cx.house=zCc(2855);
local xA=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function wl(t,v,h,m)local function hT(e)return e-(e>92 and 41 or 40)end
for g=1,#v[4],4 do
local f,p,r,b=v[4]:byte(g,g+3)local J=h+hT(f)-v[1]local n=M(zZz.ha6+1,J+hT(r));J=N(zZz.fG4,J)if n>J then su(J,m+hT(p)-v[2],n-J,hT(b),0,t)end
end
for r in v[3]:gmatch('%S+')do
local c={r:byte(1,-1)}for g=1,#c,2 do c[g],c[g+1]=hT(c[g])-v[1]+h,hT(c[g+1])-v[2]+m end
b_(c,t)end
end
local x8=zCc(2856);
local function pH(h,m)if zZz.en8 then return b_(x8(h,m))end
if m>=zZz.gt5+5 and m<=zZz.hb3-2 then
zZz.ac2[#zZz.ac2+1]=(h+zZz.eF7[1])*1024+m+zZz.eF7[2]zZz.ge0=zZz.ge0+1
end
end
local Fz=zCc(4374);
local qc=zCc(2857);
local lW=zCc(2858);
local function y6(h,m)cx.house(h,m,10,6,5)end
local FA=zCc(2859);
local zG=zCc(2860);
local function m_(ao,D)local F={}for g=1,#ao do
local i,e=ao[N(1,g-1)],ao[M(#ao,g+1)]local ni,nj=e[1]-i[1],e[2]-i[2]local dn=N(0.1,(ni*ni+nj*nj)^0.5)F[#F+1]=ao[g][1]-nj/dn*D;F[#F+1]=ao[g][2]+ni/dn*D
end
return F
end
local Jh=zCc(2861);
local DM=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function I.pic(t,ab,h,m)local v=DM:get(ab)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local lw=r:byte(1)local c={r:byte(lw<40 and 2 or 1,-1)}for p=1,#c,2 do
local i,e=c[p],c[p+1]c[p],c[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if lw<40 then t:polygon(c,lw==33 and lC or ib)else t:polyline(c)end
end
end
local function Jf(c,k,pm)local bM,n=y.pop(c),fg(k,77,6)local sn=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
if not pm then return bM>=1500 and't'..(n%2+1)or'v'..(n%3+1)end
if bM<200 then return'v'..(n%3+1)end
if bM<1200 then return sn and't3'or't'..(n%2+1)end
if c.id==1 then return'c4'end
return sn and n>2 and'c3'or'c'..(n%2+1)end
local Ai=zCc(4375);
local function uq(t,f)
local h,m=f[1]+14,f[2]+12
t:circle(h,m,12,ib)t:circle(h,m,10,lC)t:polygon({h-8,m+5,h+8,m+5,h,m+17},lC)t:circle(h,m-3,3,ib)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},ib)end
local wi=zCc(4376);
local function wj(c,k,ga,fJ)local pm=c.cells[1]==k
if ga==0 or ga==1 and pm or k==fJ then return Jf(c,k,pm)end
return pm and'mc'or'mt'
end
local function FC(h,m,hJ,ab)if zZz.en8 then return ir('t_'..ab,h,m,function()wl(nil,wi(hJ,ab)[1],h,m)end)end
local v=wi(hJ,ab)zZz.ac2[#zZz.ac2+1]={h+zZz.eF7[1],m+zZz.eF7[2],v[1],0,5}zZz.ge0=zZz.ge0+v[2]end
local dr zZz.dr14=dr;
local function F_(cX)
local bo,bC=bz.xy(cX)return Y(bo*80+bC%2*40,200,bz.w*80-240),Y(bC,3,bz.h-4)end
local function mD(cX)local dc,bC=F_(cX)return dc-240,bC*69-(DB-eJ)end
local function zH(k)local i,e=bz.xy(k)return i*80+e%2*40,e*69
end
local jN,kH={},{} zZz.jN15=jN;zZz.kH16=kH;
local Z=setmetatable({},{__mode='v'})local function v5(k)local w,dC,gE=0,K(k)==nil,bz.nat(k)for v=1,6 do
local C=bU(k,v)if C then
if dC~=(K(C)==nil)then w=w|1<<v-1 end
if bz.river(k,C)then w=w|1<<v+5 end
local cb=bz.nat(C)if gE~=cb and gE>0 and cb>0 then w=w|1<<v+11 end
end
end
zZz.jN15[k]=w
return w
end
local function wA(k,es)local w=0
for v=1,6 do
local C=bU(k,v)local L=C and pv(k,C)if L then
if es.road[L]then w=w|1<<v-1 end
if es.rail[L]then w=w|1<<v+5 end
end
end
zZz.kH16[k]=w
return w
end
local yS=zCc(2862);
local function p8(k,dE,dJ)
local i,e=bz.xy(k)return 10.001+(i+0.25+e%2*0.5)*dE,110.001+(e+0.5)*dJ
end
function I.spot(k,bv,cX)if bv then local h,m=p8(k,460/bz.w,452/bz.h);return aW(h),aW(m)end
local dc,dx=mD(cX)local h,m=zH(k)return h-dc,m-dx+eJ
end
local lm=zCc(2863);
local yT=zCc(2864);
local vV=zCc(4377);
local mP zZz.mP17=mP;
I.quick=false
I.on={true,true,true,true}
local function jU()local d1=0
for g=1,4 do if not I.on[g]then d1=d1|(1<<(g-1))end end
return I.plain and d1|32 or d1
end
local BA=zCc(4368);
I.toggle=zCc(4369);
a.on('load',zCc(5966))a.on('begin',BA)local function kt()local p=I.shot
if p then return p.big,p.center,p.sel end
return I.big,I.center,I.sel,I.pin,I.trace
end
local function hP()local q=a.st
I.center=I.center or q.towns[q.hero.town].cells[1]I.pin=I.pin or q.towns[q.hero.town].cells[1]local jI=a.Raster.able()and not I.quick and not I.layered()local bv,cX,B,fJ=kt()
return table.concat({jI and'r'or zZz.e99,jU(),bv and 1 or 0,cX,fJ or I.shot.from,I.traceId or 0,q.day//28,a.tongueNo,q.seed},':'),jI
end
local cu
local cp zZz.cp18=cp;
local function fy()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local eo=zCc(4378);
local ph=zCc(4379);
local hV=zCc(4380);
local o6={{24,24,12,21,'f%d',{11,12,13,14,15,16,17},function(b,h,m)v9(h,m,b)end},{24,24,12,21,'o%d',{11,12,13,14,15,16,17},function(b,h,m)v9(h,m,b,true)end},{48,28,24,18,'h%s',{'22_13','19_12','18_12','18_11','15_10','13_9','13_8'},zCc(2865)},{100,76,48,36,'p%d',{1,2},function(g,h,m)lW(g==1,h,m)end},{32,24,6,20,'%s',{'farm'},function(B,h,m)y6(h,m)end},{100,92,50,46,'m%s',{'01','02','03','04','11','12','13','14','21','22','23','24','b1','b2','b3','b4'},zCc(2866)},{100,96,50,50,'t_%s',{'v1','v2','v3','t1','t2','t3','c1','c2','c3','c4'},function(g,h,m)wl(nil,xA:get(g,true),h,m)end}}local tx,D7,o_=494,765,397
do
local sm={{1,400,o_,3},{1,400,o_+72,3},{1,400,o_+144,1},{2,200,tx+192,2},{1,400,o_+340,1},{1,0,o_,4},{2,0,tx,4}}for j,p in ipairs(o6)do
local V=sm[j]p.at,p.layer={},V[1]for g=1,#p[6]do p.at[g]=(V[3]+(g-1)//V[4]*p[2])*1024+V[2]+(g-1)%V[4]*p[1]end
end
end
local kK,jY,iC,ia=40,23,20,33
local jZ=iC//2
local iG,mu=-40,-30
local fC,d6,vq zZz.d619=d6;zZz.fC20=fC;
local un,uo=0,0
function I.layered()if vq or I.plain or not(ctx and ctx.layers and ctx.layers.create)then return false end
if(ctx.api and ctx.api.minor or 0)<13 then return false end
if zZz.fC20 then return true end
local W,i,a3=pcall(function()return a.Fit.layer(jZ*kK,ia*jY)end)local nM
if W and i then W,nM,a3=pcall(function()return a.Fit.layer(jZ*kK,ia*jY)end)end
local e
if W and i and nM then W,e,a3=pcall(function()return a.Fit.layer(480,tx+288)end)end
if W and i and nM and e then
zZz.fC20,zZz.d619={i,nM,have={},whole={}},{img=e}local ee,o=pcall(function()return a.Fit.layer(480,D7)end)zZz.lv10=ee and o or nil
return true
end
if i then pcall(function()i:release()end)end
if nM then pcall(function()nM:release()end)end
vq=true
if a.Log and a.Log.note then a.Log.note('map: no layers: '..tostring(W and a3 or i))end
return false
end
local BN,BM
local function GB()local q=a.st
if Z.sig~=q or BN~=q.day then
local w=0
for B,c in ipairs(q.towns)do
local bM=y.pop(c)
local sn=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
w=(w*31+(bM>=1500 and 4 or bM>=1200 and 3 or bM>=200 and 2 or 1)*512+(sn and 256 or 0)+#c.cells*8+bz.natOf(c))%1000003
end
BN,Z.sig,BM=q.day,q,w
end
return q.seed..':'..(q.sz or 0)..':'..(jU()&14)..':'..BM
end
local fK,dg
local function gv(ab,...)local n,a3=fK[ab](fK,...)if a3=='limit_exceeded'and dg>0 then coroutine.yield();n,a3=fK[ab](fK,...)end
if a3 then error('layer '..ab..': '..tostring(a3),0)end
dg=dg+1
return n
end
local yC={}
for B,ab in ipairs({'rect','polyline','polygon','image'})do yC[ab]=function(B,...)return gv(ab,...)end end
local function sc(eg,aZ,...)fy()local cd,eK=zZz.ac2,{...}local pk=coroutine.create(function()zZz.co1=a.st.seed;aZ(yC,table.unpack(eK))end)
local W,a3,aP
repeat
W,a3,aP=pcall(function()return eg:draw(function(t)fK,dg=t,0
local ee,u=coroutine.resume(pk)if not ee then error(u,0)end
end)end)until not W or aP or coroutine.status(pk)=='dead'fK=nil
iy()zZz.ac2,zZz.dr14,zZz.ly13,zZz.ge0=cd,nil,nil,0
if not W then error(a3,0)end
if aP then error('layer: '..tostring(aP),0)end
end
local b8 zZz.b821=b8;
local m3=zCc(2867);
local function jv()local L,es=GB(),bz.net()if zZz.fC20.key~=L or Z.net~=es then zZz.fC20.key,Z.net,zZz.fC20.have,zZz.fC20.whole,zZz.d619.key,zZz.d619.done=L,es,{},{},nil,nil end
end
local ck
ck=zCc(2868);
local function d2(a2,a9,a_,az,r,b)local cN,fj=zZz.fC20.have,zZz.fC20.whole
local ab=(a9*256+a2)*256+(a_-a2)if fj[ab]==cN then return end
for m=a9,az do
local aO,z=m%ia*iC+1,m*256
for h=a2,a_ do if cN[aO+h%iC]~=z+h then
local n,e=h,m
while n<a_ and n-h+1<r and cN[aO+(n+1)%iC]~=z+n+1 do n=n+1 end
while e<az and e-m+1<b do
local Jo,EP=(e+1)%ia*iC+1,(e+1)*256
for g=h,n do if cN[Jo+g%iC]==EP+g then return h,m,n,e end end
e=e+1
end
return h,m,n,e
end end
end
fj[ab]=cN
end
local function bx(cX)local dc,dx=mD(cX)local h,m=(dc-iG)//kK,(dx-mu)//jY
return h,m,h+11,m+(gg-eJ)//jY
end
local yU=zCc(2869);
local function GD(mz)jv()local bv,cX=kt()if bv then
if zZz.d619.key~=zZz.fC20.key then return function()yU(not mz)end,'now'end
if I.shot then return end
end
local a2,a9,a_,az=bx(cX)if not bv and d2(a2,a9,a_,az,iC,ia)then
return function()if mz then return ck(d2(a2,a9,a_,az,6,6))end
for B=1,9 do
local i,e,o,v=d2(a2,a9,a_,az,iC,ia)if not i then return end
ck(i,e,o,v)end
end,'now'
end
if I.shot then return end
local ay=un<0 and a2-7 or un>0 and a2-1 or a2-4
local w=uo<0 and a9-9 or uo>0 and a9-2 or a9-5
ay=Y(ay,0,N(0,bz.w*2+1-iC))w=Y(w,0,N(0,bz.h*3+1-ia))local i,e,o,v=d2(ay,w,M(ay+iC-1,bz.w*2),M(w+ia-1,bz.h*3),8,6)if i then return function()ck(i,e,o,v)end,'spare'end
if zZz.d619.key~=zZz.fC20.key then return function()yU()end,'spare'end
end
local ku=zCc(2870);
local function oH(t)local bv,cX,B,fJ,f3=kt()local b=gg-eJ+1
if bv then
if zZz.d619.key~=zZz.fC20.key then return false end
t:image(zZz.d619.img,0,eJ,{src={x=0,y=0,w=480,h=gg-eJ+1}})else
if d2(bx(cX))then return false end
local dc,dx=mD(cX)local h,m,dV,gz=0,0,jZ*kK,ia*jY
while m<b do
local gC=(dx-mu+m)%gz
local fr=M(gz-gC,b-m)
h=0
while h<480 do
local f9,ho=(dc-iG+h)//dV,(dc-iG+h)%dV
local r=M(dV-ho,480-h)t:image(zZz.fC20[f9%2+1],h,eJ+m,{src={x=ho,y=gC,w=r,h=fr}})h=h+r
end
m=m+fr
end
end
ku(t,bv,cX,fJ,f3)return true
end
function I.try(d0,...)local W,a3=pcall(d0,...)
if W then return true end
if a.short(a3)then error(a3,0)end
if a.Log and a.Log.note then a.Log.note('map: layers are off: '..tostring(a3))end
I.drop();vq=true
end
function I.board()if I.layered()then return zZz.lv10 end end
function I.paint(aZ)return I.try(sc,zZz.lv10,aZ)end
function I.next(mz)local q=a.st
if not(q and q.hero)then return end
if not I.quick and I.layered()then
hP()local d0,fV=GD(mz)if not d0 then return end
return function()I.try(d0)end,fV
end
local L,jI=hP()if L==zZz.mP17 then return end
if zZz.cp18 and zZz.cp18[1]==L then return zZz.cp18[7]and hV or ph end
zZz.cp18=nil
return function()eo(L,jI)end
end
function I.ready()for B=1,5 do local x,fV=I.next();if not x or fV=='spare'then return end;x()end
end
function I.forget()zZz.ly13,zZz.cp18,cu=nil,nil,nil
if I.img then a.Raster.drop(I.img)end
zZz.mP17,I.rec,I.cells,I.img,I.view,zZz.ac2,zZz.dr14=nil,nil,nil,nil,nil,{},nil
end
I.drop=zCc(5967);
function I.leave()if I.img then zZz.cp18=nil else I.forget()end
end
local Ax=zCc(4381);
function I.held()return Ax()~=nil end
function I.redo()if zZz.fC20 then zZz.fC20.key=nil end end
function I.able()return I.layered()or a.Raster.able()end
local mY,mZ=0,0
local function BF(t)local bv,B,dS=kt()if not dS then return end
if bv then
local h,m=I.spot(dS,true)t:rect(h-8,m-8,17,17)local z=bz.owner(dS)if z and I.on[1]then
local ab=y.name(a.st.towns[z])
local r=a.U.width(ab,14)+6
local bd,a0=Y(h-r//2,2,478-r),M(m+8,gg-16)t:rect(bd,a0,r,17,ib);t:text(bd+3,a0,ab,{font=a.U.font(14)})end
return
end
local h,m=I.spot(dS,false,cu)if h<0 or h>480 or m<107 or m>600 then return end
for HX=94,84,-5 do
local p,ao=HX/100,{}
for v=1,7 do local u=(v-1)%6+1;ao[#ao+1]=aW(h+iE[u]*p);ao[#ao+1]=aW(m+iF[u]*p)end
b_(ao,t)end
end
local function sg(t)mY,mZ=0,0
local L,jI=hP()local B,cX=kt()if not I.quick and I.layered()then
cu=cX
jv()if oH(t)then BF(t)end
return
end
if not jI then I.ready()end
cu=cX
if not jI then
elseif L~=zZz.mP17 then
local bZ,b4=Ax()if not bZ then return end
mY,mZ=bZ,b4
if bZ==0 and b4==0 then cu=I.view[2]end
end
if mY==0 and mZ==0 then
if I.img then t:image(I.img,0,eJ)end
vV(t,I.rec)
else
local r,b=480-lL(mY),gg-eJ+1-lL(mZ)t:image(I.img,N(0,mY),eJ+N(0,mZ),{src={x=N(0,-mY),y=N(0,-mZ),w=r,h=b}})for B,f in ipairs(I.rec)do
local h,m=f[1]+mY,f[2]+mZ
local dV=f[5]==4 and f[3]or a.U.width(f[3],f[4])if h>=0 and h+dV<=480 and m>=eJ and m<=gg-30 then
if f[5]==4 then uq(t,{h,m})else t:text(h,m,f[3],{font=a.U.font(f[4])})end
end
end
end
BF(t)end
local sv=false
I.limits=0
I.budget=zCc(5968);
function I.draw(t)local W,a3=pcall(sg,t)if W then sv=false;return end
if a3=='limit_exceeded'then
I.limits=I.limits+1
local cd=zZz.e99
zZz.e99=N(200,zZz.e99*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..cd..' -> '..zZz.e99)end
if zZz.e99<cd then a.U.redraw()end
return
end
local I_=I.rec~=nil
I.forget()a.collect()local Hx=type(a3)=='string'and(a3:find('not enough memory',1,true)or a3:find('out of memory',1,true))if sv or not Hx then sv=false;error(a3,0)end
if I_ then sv=true;a.U.redraw()else sg(t)end
end
function I.hexAt(h,m)
local an,c8
if I.big and(zZz.mP17 or zZz.d619)then
local dE,dJ=460/bz.w,452/bz.h
for k=1,bz.w*bz.h do
local bF,bh=p8(k,dE,dJ)local v=(aW(bF)-h)^2+(aW(bh)-m)^2
if not c8 or v<c8 then an,c8=k,v end
end
if c8 and c8<=20*20 then return an end
return
end
if not cu then return end
for k=1,bz.w*bz.h do
local bF,bh=I.spot(k,false,cu)local v=(bF-h)^2+(bh-m)^2
if not c8 or v<c8 then an,c8=k,v end
end
if an and c8<=48*48 then return an end
end
function I.swipe(ay,w)if I.big then return end
if math.abs(ay)>=math.abs(w)and math.abs(ay)<40 then ay=ay<0 and-80 or 80 end
I.move(-aW(ay/80),-aW(w/69))end
function I.move(bZ,b4)local h,m=bz.xy(I.center)un,uo=bZ,b4
I.center=bz.idx(Y(h+bZ,2,bz.w-3),Y(m+b4,3,bz.h-4))end

Sim.coldEnv[2836]=function()return AE,AZ,Ai,Aw,FA,FC,G,Gn,I,Jh,K,M,N,V,Y,Z,a,a7,aC,aU,aW,aY,bU,b_,bj,by,bz,ck,dA,eJ,eh,fg,gg,h0,iC,iE,iF,iG,ia,ib,ir,iy,jY,jZ,kK,kn,l8,lC,lU,lW,le,lm,m3,m_,mu,o3,o6,oS,p4,p8,pH,pv,qQ,qc,ra,sc,ss,sy,uq,v5,wA,w_,wi,wj,y,y6,yS,yT,zG,zH,za,zZz end
Sim.coldEnv[4372]=function()return BA,Fz,I,Y,a,eJ,fy,gg,ib,iy,jU,kt,lC,lL,mD,qy,uq,vV,w_,wl,x8,xA,yS,yT,zZz end
Sim.coldEnv[5908]=function()return I,aW,b_,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aN={}a.Raster=aN
local K,hF=480,15
local ms=1<<31
local nx='>'..string.rep('I4',hF)local to=0xFFFFFFFF
function aN.able()return ctx and not aN.broken and ctx.image and ctx.image.decode and true or false
end
aN.new=zCc(4382);
local iZ=zCc(4383);
local z1=zCc(4384);
aN.bmp=zCc(4385);
aN.show=zCc(4386);
aN.drop=zCc(4387);
aN.decode=zCc(4388);

Sim.coldEnv[4373]=function()return K,a,aN,hF,iZ,ms,nx,to,z1 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,_=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local at=s.screens
local function jS(i,k,h,aG,ap)local F={}aG=aG or i.mins
ap=ap or X.costOf(i,E.town(),k or 0)if X.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(X.start(i))end
if aG>0 then F[#F+1]=a.span(aG)end
if ap>0 then F[#F+1]=a.money(ap)end
return#F>0 and table.concat(F,' · ')or nil
end
local function fa(i,k,h,aY,fv,eW)if type(i)=='string'then i=X.by[i]end
local am=X.can(i,k,h)local function dy()local W=X.run(i,k,h)
if W and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif W then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif eW then eW()end
end
end
local cM=i.sure and function()s.ask(a.T(i.name)..'?',fv or jS(i,k,h)or'',d(-792),dy)end or dy
return{'b',aY or a.T(i.name),cM,fv or jS(i,k,h),am}end
s.action=fa
s.moneyRow=zCc(3331);
local AG=zCc(5179);
local Gy=zCc(3379);
local hV=zCc(5379);
local I3=zCc(5969);
at.start=zCc(5380)
at.gen=zCc(3850)
at.cat=zCc(3380)
at.ask=zCc(3134)
at.home=zCc(4102)
local I,cx=a.Map,a.TownArt
local nC={s={'0D7','0D7'},l={'0D8','0D8'},p={'0D9','0D9'},a={'0DA','0DA'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}local function gh(t,m,b)s.round(8,m,464,b,10,2)end
local function aS(t,h,m,r,b,aY,aZ,hk)s.btn(h,m,r,b,aY,aZ,hk)end
at.layers=zCc(4366)
s.mapAt=zCc(5970);
at.spots=zCc(5377)
at.map=zCc(2871)
local dS,hB,qa zZz.hB0=hB;zZz.qa1=qa;zZz.dS2=dS;
local function Br()zZz.dS2,zZz.hB0,zZz.qa1=nil,1,nil end
a.on('begin',Br)a.on('load',Br)local function B6(c)if zZz.qa1~=c.id or not c.cells[zZz.hB0]then zZz.dS2,zZz.hB0,zZz.qa1=nil,1,c.id end
end
s.openWard=zCc(3073);
local DD={townhall=1,station=1,hospital=1,market=1,church=1}local C6={[0]={'0Dh','0Dh'},{'0Di','0Di'},{'0Dj','0Dj'},{'0Dj','0Dj'},{'0Dk','0Dk'},{'0Dk','0Dk'},
{'0Dl','0Dl'},{'0Dl','0Dl'},{'0Dm','0Dm'},{'0Dm','0Dm'},{'0Dn','0Dn'}}local t8=zCc(5180);
local DU=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local Ij=zCc(5210);
local AX=zCc(5181);
at.place=zCc(3074)
local mz=zCc(2872);
s.heavy.start=zCc(5971)
s.heavy.hero=zCc(5972)
s.heavy.map=function()if not I.able()then return end
local bR,fV=I.next()if bR then return bR,d(-942),fV or I.held()end
return mz()end
s.heavy.place=function()
local c=E.town()B6(c)if cx.stale(c,zZz.hB0)then
return function()while not cx.step(c,zZz.hB0)and cx.quick()do end end,d(-941),cx.quick()and'now'or nil
end
end
local uh=zCc(5182);
at.spot=zCc(5183)
local wT={{'home',{'0Ee','0Ee'}},{'prod',{'0F0','0F0'}},{'trade',{'043','043'}},{'fun',{'0F1','0F1'}},{'care',{'0F2','0F2'}},{'civic',{'0F3','0F3'}},{'idle',{'0F4','0F4'}},{'land',{'0F5','0F5'}}}
local function yo(c,k)local g,f=y.at(c,k)if not g then return'land'end
if y.stageOf(f)==2 then return'idle'end
return g.cat
end
at.city=zCc(3385)
at.list=zCc(4389)
local mL=1
a.on('begin',function()mL=1 end)a.on('load',function()mL=1 end)at.hero=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(b)..', '..E.age(),24)local qr=not b.home and d(-977)or b.home.town~=b.town and d(-978)
or b.home.own and d(-979)or b.home.kin and(a.People.withSister()and d(-16493)or d(-980))or b.home.flat and d(-981)or d(-982)if b.job then qr=qr..' · '..a.money(a.Work.weekPay(b,b.job))..d(-983)
elseif b.mayor and q.civ and q.civ.of then qr=qr..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-983)end
s.text(h,m+38,s.wrap(qr,18,380)[1]or'',18)if b.look and a.Face then
a.Face.draw(t,404,m-2,0.62,b.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local b2={d(-984),d(-985),d(-986),d(-987)}for g=1,4 do
local bd=8+(g-1)*117
s.btn(bd,m,113,40,b2[g],function()mL=g;s.page=1 end,false,mL==g)
end
end}}if mL==2 then
e[#e+1]={'r',d(-988),a.cap(a.T(ag.edu[b.edu+1]))}e[#e+1]={'bar',d(-989),b.skill}e[#e+1]={'gap',8}for k=1,6 do
e[#e+1]={'bar',a.T(E.STATS[k][1]),(b.stats and b.stats[k]or 4)*10,b.stats and b.stats[k]or 4}
e[#e+1]={'s',a.T(E.STATS[k][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-990),s.link('rpg')}e[#e+1]={'b',d(-991),s.link('face')}return e
elseif mL==3 and at.family then
local x=at.family()for g=2,#x do e[#e+1]=x[g]end
return e
elseif mL==4 then
local x=at.fate()e[#e+1]={'b',d(-992),s.link('deeds')}for g=3,#x do e[#e+1]=x[g]end
if#x<3 then e[#e+1]={'t',d(-993)}end
return e
end
a.Dashboard.rows(e,b,c)return e
end
local C7={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local tf={{'0FY','0FY'},{'0FZ','0FZ'},{'0Fa','0Fa'},{'0Fb','0Fb'},{'0Fc','0Fc'}}
at.deals=function(cK)local e={{'h',d(-770)}}local n8={{'g',{d(-932),s.link('work')}},{'g',{d(-812),s.link('home')},{d(-999),s.link('people')}},{'g'},{'g',{d(-963),s.link('city')}},{'g'}}
for B,o in ipairs(X.CATS)do local t=n8[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for B,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=n8[C7[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cs=type(cK)=='number'and n8[cK]
if cs then e[1]={'h',a.T(tf[cK])};e[#e+1]=cs
else
e[#e+1]={'s',a.T(tf[1])};e[#e+1]=n8[1]local aO={'g'}for j=2,#n8 do if#n8[j]>1 then aO[#aO+1]={a.T(tf[j]),function()s.go('deals',j)end}end end
e[#e+1]={'s',d(-1000)};e[#e+1]=aO
end
local b=a.st.hero
local bm=E.rumour(E.town())if not cK and not E.post(b)and bm then e[#e+1]={'s',a.F(d(-1001),y.name(bm))}end
return e
end
at.dead=zCc(5973)
at.flat=zCc(3646)

Sim.coldEnv[2838]=function()return E,I,K,a,aS,cx,d,gh,nC,s,y,zZz end
Sim.coldEnv[3094]=function()return AX,B6,DD,E,K,a,aS,cx,d,gh,s,y,zZz end
Sim.coldEnv[3350]=function()return E,Gy,K,X,a,d,fa,s,wT,y,yo end
Sim.coldEnv[3606]=function()return X,a,d,s,y end
Sim.coldEnv[3862]=function()return a,d end
Sim.coldEnv[4118]=function()return E,X,_,a,ag,at,d,fa,s,y end
Sim.coldEnv[4374]=function()return E,I,a,d,s,wT,y,yo end
Sim.coldEnv[5142]=function()return AG,AX,C6,DU,E,Ij,X,_,a,ag,d,fa,s,t8,uh,y end
Sim.coldEnv[5398]=function()return E,I3,a,at,d,hV,s,y end
Sim.coldEnv[5910]=function()return E,I,a,ag,d,mz,s,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,dL,_=a.L,a.U,a.Hero,a.Face,a.People
local at=s.screens
local Y=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for B,j in ipairs{'creator','letter','face','world','code','origin'}do s.bare[j]=true;s.plain[j]=true end
local t zZz.t0=t;
local function dt(l)s.bold(16,12,l,24);zZz.t0:line(0,50,480,50);zZz.t0:line(0,51,480,51)end
local function cq(h,m,r,b,aY,aZ,hk)s.btn(h,m,r-2,b-3,aY,aZ,hk)end
local gh=zCc(3603);
local function a8(aZ)return{{'img',10,function(ph)zZz.t0=ph;aZ()end}}end
local function hz(h,m,r,b,bp,aZ)s.round(h,m,r-2,b-3);s.foot(h,m,r-2,b-3);s.chevron(h+r//2,m+b//2-1,bp);s.hit(h,m,r,b,aZ)end
local function jL(...)s.scale(...)end
local Bu=zCc(3610);
U.reroll=zCc(5974);
local dm=zCc(3611);
local dz=zCc(3612);
a.years=dz
at.creator=zCc(3613)
at.letter=zCc(4372)
at.face=zCc(3638)
local Df={
{1925,{'0GE','0GE'}},{1945,{'0GF','0GF'}},{1970,{'0GG','0GG'}},
{9999,{'0GH','0GH'}},}local lF,nz=1900,1960
local tb={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local IJ=zCc(5680);
at.world=zCc(5681)
at.code=zCc(3604)

Sim.coldEnv[3607]=function()return Bu,E,U,Y,a,a8,cq,d,dL,dm,dt,dz,gh,hz,s,zZz end
Sim.coldEnv[4375]=function()return U,a,a8,cq,d,dt,gh,s end
Sim.coldEnv[5655]=function()return Df,IJ,U,Y,a,a8,cq,d,dt,gh,jL,lF,nz,s,tb,zZz end
Sim.coldEnv[5911]=function()return Bu,E,U,dL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s=a.L,a.U
local at=s.screens
local aj={defs={}}a.Scene=aj
function aj.def(z,v)if aj.defs[z]then error('duplicate id '..z)end aj.defs[z]=v end
local nk=zCc(4676);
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

Sim.coldEnv[4632]=function()return a,aj,bQ,d,nk,s end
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
local oe=zCc(5977);
local xq={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local f=setmetatable({},{__index=zCc(5978),__newindex=zCc(5979)})bN.alone=zCc(5980);
bN.homeless=zCc(5981);
local function V(aQ)return S().town==aQ end
local aB=zCc(5982);
local uP=zCc(5983);
local p9=zCc(5984);
local x_=zCc(5985);
local eF=zCc(5986);
local function eI(B,l,ej)return eF(l)>=ej*6 end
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
local Fs=zCc(5990);
local i1=zCc(5991);
local yn=zCc(5992);
local cL=zCc(5993);
local ul=zCc(5994);
local Gv=zCc(5995);
local function aK(c1,qi,gO)a.news({qi,gO},0)end
local vT=zCc(5996);
local function ea(j)cy({skill=(j+1)//2})end
local Bg=zCc(5997);
local CJ=zCc(5998);
local Fb=zCc(5999);
local function vW()return 1 end
local HR=zCc(6000);
local G6=zCc(6001);
local fP={{id='plain',story='letter',t={'0J5','0J5'},d={'0J6','0J6'}},{id='village',story='road',native=true,pick=CJ,t={'0J7','0J7'},
d={'41+','41+'},go=zCc(6002)},{id='ruins',story='rebuild',native=true,pick=HR,t={'0J9','0J9'},
d={'0JA','0JA'},go=zCc(6003)},{id='lame',story='own_way',pick=vW,t={'0JB','0JB'},
d={'0JC','0JC'},go=zCc(6004)},{id='face',story='face',pick=vW,t={'0JD','0JD'},
d={'0JE','0JE'},go=zCc(6005)},{id='lungs',story='air',pick=G6,t={'0JF','0JF'},d={'0JG','0JG'},
go=zCc(6006)},{id='deaf',story='silence',native=true,t={'0JH','0JH'},d={'0JI','0JI'},go=zCc(6007)},{id='debt',story='debt',native=true,t={'0JK','0JK'},d={'0JL','0JL'},go=zCc(6008)},{id='prison',story='second',t={'0JM','0JM'},d={'0JN','0JN'},go=zCc(6009)},{id='heir',story='house',t={'0JP','0JP'},d={'0JQ','0JQ'},go=zCc(6010)},
{id='refugee',story='stranger',foreign=true,t={'0JR','0JR'},d={'0JS','0JS'},go=zCc(6011)},{id='orphan',story='sibling',t={'0JT','0JT'},d={'0JU','0JU'},go=zCc(6012)},{id='soldier',story='comrade',t={'0JV','0JV'},
d={'0JW','0JW'},go=zCc(6013)},{id='sailor',story='shore',t={'0JX','0JX'},d={'0JY','0JY'},go=zCc(6014)},{id='outcast',story='will',native=true,pick=vW,t={'0Ja','0Ja'},d={'0Jb','0Jb'},go=zCc(6015)},
{id='artist',story='canvas',t={'0Jc','0Jc'},d={'0Jd','0Jd'},go=zCc(6016)},
{id='exile',story='exile',foreign=true,t={'0Je','0Je'},d={'0Jf','0Jf'},go=zCc(6017)},{id='farmer',story='land',native=true,pick=CJ,t={'0Jg','0Jg'},d={'41-','41-'},go=zCc(6018)},}bN.ORIGINS=fP
local kT={lame={{'0Ji','0Ji'},{'0Jj','0Jj'}},
scar={{'0Jk','0Jk'},{'0Jl','0Jl'}},lungs={{'0JF','0JF'},{'0Jm','0Jm'}},
deaf={{'0JH','0JH'},{'0Jn','0Jn'}},shell={{'0Jo','0Jo'},{'0Jp','0Jp'}},
record={{'0Jq','0Jq'},{'0Jr','0Jr'}},foreign={{'0Js','0Js'},{'0Jt','0Jt'}},
}bN.TRAITS=kT
local j0={{{'0Gk','0Gk'}}}local o8={letter=zCc(6019),road=zCc(6020),rebuild=zCc(6021),own_way=zCc(6022),face=zCc(6023),air=zCc(6024),silence=zCc(6025),
debt=zCc(6145),
comrade=zCc(6146),shore=zCc(6147),
will=zCc(6148),
canvas=zCc(6149),exile=zCc(6150),land=zCc(6151),legacy=zCc(6152),line=zCc(6153),widowed=zCc(6154),distant=zCc(6155),
second=zCc(6156),house=zCc(6157),stranger=zCc(6158),
sibling=zCc(6159),
}local w2,gU='fates.txt',nil zZz.gU0=gU;
bN.lived=zCc(6160);
bN.close=zCc(6161);
local xN,xO zZz.xO1=xO;zZz.xN2=xN;
local B4=zCc(6162);
bN.STORIES=o8
bN.kit={NEXT=j0,p=f,at=V,pay=aB,calm=aw,fame=bi,train=ea,effect=cy,befriend=cL,depart=ul,near=i1,worked=eI}
local function cG(l)return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
bN.sums=cG
local gf=zCc(6163);
local ck=zCc(6164);
local nN=zCc(6165);
function bN.def()local l=a.st.story;return l and B4(l.id)end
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
local U=a.Create
s.bare.origin,s.plain.origin=true,true
at.origin=zCc(4406)
at.story=zCc(5398)
at.fate=zCc(3645)

Sim.coldEnv[3610]=function()return G,M,R,S,a,bN,cG,ck,d,gf,kT,nN,o8,s end
Sim.coldEnv[4378]=function()return G,M,U,Y,a,bN,cG,d,fP,s end
Sim.coldEnv[5402]=function()return G,R,S,a,bN,ck,d,eF,gf,nN,s end
Sim.coldEnv[5914]=function()return Bg,E,Fb,Fs,G,K,M,N,R,S,V,Y,a,aB,ag,aw,bN,bi,cL,cy,d,eI,ea,i1,j0,oe,p9,uP,vT,xq,y,yn end
Sim.coldEnv[6170]=function()return B4,E,G,Gv,K,M,N,R,S,V,Y,a,aB,aw,bN,bi,cG,cL,ck,cy,d,eI,ea,f,fP,i1,j0,o8,oe,py,vT,w2,x_,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,X,s,aq,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local at=s.screens
local a7,M,N,Y=math.floor,math.min,math.max,a.clamp
local R=40
local aX={}a.House=aX
local cG=zCc(6171);
local xt={{'b',{'0Ov','0Ov'},14,{'0Ow','0Ow'}},{'k',{'0Ox','0Ox'},20,{'0Oy','0Oy'}},
{'l',{'0Oz','0Oz'},18,{'0O+','0O+'}},{'o',{'00j','00j'},28,{'0O-','0O-'}},{'w',{'00T','00T'},48,{'0P0','0P0'}},
{'n',{'0P1','0P1'},30,{'0P2','0P2'}},{'g',{'0P3','0P3'},30,{'0P4','0P4'}},{'f',{'0P5','0P5'},36,{'0P6','0P6'}},
{'r',{'0P7','0P7'},26,{'0P8','0P8'}},{'d',{'0P9','0P9'},34,{'0PA','0PA'}},
{'s',{'0PB','0PB'},70,{'0PC','0PC'},true},{'p',{'0PD','0PD'},95,{'0PE','0PE'},true},
{'a',{'00e','00e'},36,{'0PF','0PF'},true,nil,true},{'c',{'0PG','0PG'},55,{'0PH','0PH'},true,1905,true},
}local jk={}for B,v in ipairs(xt)do jk[v[1]]=v end
local xE={{'s',{'0PI','0PI'},24,{'0PJ','0PJ'},nil,{'0PK','0PK'}},{'o',{'0PL','0PL'},30,{'0PM','0PM'},nil,{'0PN','0PN'}},
{'f',{'0PO','0PO'},22,{'0PP','0PP'},nil,{'0PQ','0PQ'}},{'y',{'0PR','0PR'},18,{'0PS','0PS'},1925,{'0PT','0PT'}},
}local xs={{'0PU','0PU'},{'0PV','0PV'},{'0PW','0PW'}}local qV={0,60,210}local lI={}for B,ay in ipairs(xE)do lI[ay[1]]=ay end
local DA,tq,tp=12,5,5
local jj=a.data(248,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local xK=a.data(292,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local qZ=a.data(318,4,4,nil)local function hP(c,k)return c.id*1000+k end
local fO=zCc(4123);
local bX=zCc(6172);
local function z6(n)return bX(n,'[rdsp]')end
local cz=zCc(4124);
local vL=zCc(4125);
local FS=zCc(6173);
local function A7(cP)local v=jk[cP];return v and v[3]*R or 0 end
local lD,w6=14000,140
local wV={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local FT=zCc(5672);
local dr=zCc(3353);
local t7=zCc(3354);
local xJ={}function ag.worth(g)local w=xJ[g.id]if not w then local P=jj:get(g.id);w=P and dr(P[1],g)+t7(P[1].up)or false;xJ[g.id]=w end
return w or nil
end
local xc=setmetatable({},{__mode="k"})function y.loc(c)local aa=a.st and a.st.day or 0
local o=xc[c]if not o or o[1]~=aa then o={aa,a.px(Y(70+y.pop(c)//60,70,170)*100)//100};xc[c]=o end
return o[2]end
local function rg(w,c)local J=y.loc(c);return w//100*J+w%100*J//100 end
aX.byLoc=rg
function y.cost(c,g)return rg(ag.cost(g),c)end
local FK=zCc(4116);
aX.drawn=zCc(5184);
local d6=zCc(4117);
local function d3(c,k)local ig=a.st.houses
local ac=ig and ig[hP(c,k)]if ac and ac.k==c.plots[k]&63 then return ac end
end
local jU=zCc(4118);
local i_=zCc(6174);
local iP=zCc(6175);
aX.ensure=iP
local sE=zCc(6176);
local dK=zCc(6177);
local mg=zCc(6178);
local z8=zCc(6179);
local iW=zCc(6180);
aX.income=iW
local function rQ()
local q=a.st
local ae=q and q.hero and q.hero.home
if not(ae and ae.own)then return end
local c=q.towns[ae.town]if not y.isOpen(c,ae.plot)then return end
local g=y.at(c,ae.plot)if not g or g.cap==0 then return end
return jU(c,ae.plot),c,ae.plot
end
local lG={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local xF={stove='s',garden='g',furn='f',power='p',pipes='w'}aX.has=zCc(6181);
local qb,JT,kJ,vS=y.price,y.fix,y.yield,y.rent
local function ww(c,k)local w=a.st.wall and a.st.wall[hP(c,k)]
return w and w//8==c.plots[k]&63 and w%8 or nil
end
aX.wallOf=ww
function aX.walls()return qZ end
aX.setWall=zCc(6182);
y.wear=zCc(6183);
aX.cost=zCc(4647);
aX.plan=zCc(4648);
local function no(c,k)local g=y.at(c,k)
local ac=d3(c,k)local r=ww(c,k)return rg(ac and dr(ac.r,g,r and qZ:get(r)[2])+t7(ac.up)or ag.cost(g),c)end
y.price=zCc(3127);
y.fix=zCc(4616);
y.yield=zCc(6184);
function y.rent(c,g,k)local w=vS(c,g,k)local ac=k and d3(c,k)if ac and ac.inv>0 then w=w+w*#ac.up*3//100 end
return w
end
local wJ=zCc(4126);
local md=zCc(6185);
local AM=zCc(6186);
local Iy=zCc(6187);
local rj=zCc(6188);
local tJ=zCc(6189);
local xQ=zCc(6190);
local function vh(c)return y.pop(c)>=600 end
local CB=zCc(6191);
local Ix=zCc(6192);
local Fh=zCc(6193);
local FJ=zCc(6194);
local Jq=zCc(6195);
local CD=zCc(6196);
local function eW(z,aZ)local i=X.by[z]if not i then return end
local dy=i.run
i.run=function(b,c,k,h)local bt=(z=='sell_home'or z=='move_in')and(z=='sell_home'and b.home.plot or h or(X.ownHome(c)))or h
local F=dy(b,c,k,h)aZ(c,bt)return F
end
end
local tZ=zCc(6197);
local BU=zCc(6198);
eW('buy',tZ);eW('buy_home',tZ);eW('move_in',tZ)eW('sell',BU);eW('sell_home',BU)local function cl()local ig,P=a.st.houses,{}if ig then for L in pairs(ig)do P[#P+1]=L end end
table.sort(P)return P
end
local ar=zCc(6199);
if aj then
aj.def('house_lodger',{t={'0Qn','0Qn'},x={'0Qo','0Qo'},
o={{{'0Qp','0Qp'},zCc(6200)},{function()return cG(d(-1717))end,zCc(6201)},{{'0Qt','0Qt'},function()ar({mood=-4});return d(-1720)end}}})
end
a.on('week',zCc(2314))a.on('night',function(b8)local b=a.st.hero
if b8~='home'or not b or b.dead then return end
local ac,c=rQ()if not ac or c.id~=b.town then return end
local n=ac.r
if bX(n,'b')==0 and b.energy>85 then b.energy=85 end
local dw=(bX(n,'l')>0 and 2 or 0)+(cz(ac,'p')and 2 or 0)+(cz(ac,'o')and 1 or 0)+math.min(3,FS(ac)//2)+(bX(n,'g')>0 and 1 or 0)+(bX(n,'a')>0 and 3 or 0)-(bX(n,'p')>0 and 2 or 0)if dw~=0 then E.fx({mood=dw})end
if bX(n,'k')>0 then E.fx({food=5})end
if bX(n,'a')>0 or cz(ac,'w')then b.clean=100 end
end)local af,dQ=aq.path,aq.mark
local bB=zCc(4127);
local cD=zCc(4128);
local g3=zCc(4129);
local bP=zCc(4144);
local ic=zCc(4130);
local eE=zCc(4131);
local bE=zCc(4132);
local hV=zCc(4145);
local iy=zCc(4133);
local rZ=zCc(4134);
local dd=1900 zZz.dd0=dd;
local ct={}ct.b=zCc(4146);
ct.k=zCc(4147);
ct.l=zCc(4148);
ct.o=zCc(4149);
ct.w=zCc(4150);
ct.n=zCc(6202);
ct.g=zCc(6203);
ct.f=zCc(4151);
ct.r=zCc(4152);
ct.d=zCc(4153);
ct.s=zCc(4154);
ct.p=zCc(4155);
ct.a=zCc(4156);
ct.c=zCc(4157);
ct.A=zCc(4158);
ct.T=zCc(4159);
ct.U=zCc(4160);
ct.J=zCc(4161);
ct.H=zCc(4162);
ct.I=zCc(4163);
ct.K=zCc(4164);
ct.N=zCc(4165);
ct.F=zCc(4166);
ct.O=zCc(4167);
ct.V=zCc(4168);
ct.Z=zCc(4169);
ct.B=zCc(4170);
ct.W=zCc(4171);
ct.M=zCc(4172);
ct.Y=zCc(4173);
ct.R=zCc(4174);
ct.X=zCc(4175);
ct.G=zCc(4176);
ct.Q=zCc(4177);
ct.S=zCc(4178);
ct.E=zCc(4179);
ct.L=zCc(4180);
ct.C=zCc(4181);
ct.D=zCc(4182);
ct.P=zCc(4183);
ct.e=zCc(4184);
local dj,qU=430,136
local ez zZz.ez1=ez;
local z_=zCc(4135);
local lo=zCc(4136);
local FU=zCc(6204);
local kb=zCc(4137);
local ir=zCc(4138);
local n1=zCc(4139);
function aX.forget()zZz.ez1=nil end
local pa=zCc(4140);
local function Ih(cP)return(pa(cP))end
local B3=zCc(6205);
local CY=zCc(6206);
local function uW()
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
aX.holdings=uW
at.estates=zCc(3632)
s.dealsMore[#s.dealsMore+1]={{'0RG','0RG'},'estates',function()local B,g6=uW();return#g6>0 end}s.spotMore[#s.spotMore+1]=zCc(5185)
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
Sim.coldEnv[2331]=function()return E,M,R,a,ag,bX,cl,cz,d3,dK,iP,iW,i_,rQ,sE,y end
Sim.coldEnv[3099]=function()return no,qb,y end
Sim.coldEnv[3355]=function()return FT,R,lD,lI,w6,wV end
Sim.coldEnv[3611]=function()return B3,a,d,iP,jU,jj,s,uW,y end
Sim.coldEnv[4123]=function()return B3,CB,CD,CY,E,FJ,FK,FU,Fh,Ih,Ix,Iy,Jq,M,N,R,X,Y,a,a7,a8,aX,af,ag,aq,bB,bE,bP,cD,cg,ct,cz,d,d3,d6,dG,dQ,dj,eE,fO,g3,hP,hV,iP,iW,i_,ic,ir,iy,jU,jj,jk,kb,lI,lo,n1,pa,qU,qV,rZ,rj,s,tJ,vL,vh,wJ,xE,xK,xQ,xs,xt,y,z6,z_,zZz end
Sim.coldEnv[4635]=function()return dr,jj,no,qZ,rg,t7,y end
Sim.coldEnv[5147]=function()return d,iP,jj,s,y end
Sim.coldEnv[5659]=function()return A7,a,jk,xK end
Sim.coldEnv[6171]=function()return A7,AM,CB,DA,E,M,N,R,a,a7,aX,af,ag,ar,bB,bE,bX,cD,cz,d,d3,d6,dK,fO,g3,hP,iP,iW,i_,ic,jU,jk,kJ,lD,lG,lI,md,mg,qV,qZ,rQ,rj,sE,tJ,tp,tq,vL,vh,w6,wJ,wV,ww,xF,y,z6,z8 end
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
local wQ=200
local hG=a.data(322,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function gf(g)return hG:get(g)end
local function uE(av,h)if not h then return av end
return(av:gsub('{(%a)}',function(o)local w=h[o]if not w then return nil end
local D={}for k,f in ipairs(w)do D[k]=a.T(f)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local kz,m1,mW={},nil,nil zZz.m10=m1;zZz.kz1=kz;zZz.mW2=mW;
local function uJ()local q=a.st
if zZz.m10~=q then zZz.kz1,zZz.m10={},q end
if not q or#zZz.kz1==0 then return end
local P=zZz.kz1
zZz.kz1={}local v=q.diary
if not v then v={};q.diary=v end
for B,f in ipairs(P)do
local u,c1,yX=f[1],f[2],nil
local l=a.newsText(u)local h=u.x
if h and not l:find('{%a}')then u.x=nil end
if not c1 then
l=uE(l,h)c1=u[2]~=0 and'town'or'life'for ja,eq,Hk in d(-16592):gmatch('(%a+)=([^=;]+)=?(1?);')do
if l:find(eq,1,true)then c1,yX=ja,Hk~=''and 1 or nil;break end
end
end
v[#v+1]={u[1],c1,a.dump(u),yX}end
if#v>wQ then
local F,Ch,gm={},#v//3,#v-wQ+20
for k=1,Ch do if v[k][4]then gm=gm-1 end end
for k=1,#v do
if k<=Ch and v[k][4]then
elseif gm>0 then gm=gm-1
else F[#F+1]=v[k]end
end
q.diary=F
end
end
local JM=zCc(6207);
function c2.line(u,gT)gT=gT or a.lang
if gT~=a.lang and a.bankMode~='line'then return''end
return a.within(gT,JM,u)or''end
a.on('begin',zCc(3871))
a.on('clear',function()zZz.kz1,zZz.m10,zZz.mW2={},nil,nil end)a.on('beforeSave',uJ)local Ho=a.news
function a.news(bO,aI,...)local q=a.st
if not q then zZz.mW2=nil;return end
local j=q.news
local al=j and j[1]Ho(bO,aI,...)local u=q.news and q.news[1]
if u and u~=al and q.hero then
if zZz.m10~=q then zZz.kz1,zZz.m10={},q end
zZz.kz1[#zZz.kz1+1]={u,zZz.mW2 or false}if#zZz.kz1>=40 then pcall(uJ)end
end
zZz.mW2=nil
end
function c2.note(c1,bO,aI,...)zZz.mW2=c1
a.news(bO,aI,...)end
local function cV(c1,aI,sQ,a5,h)
local ze,eK={},{}for k,f in ipairs(sQ)do eK[k]=f;ze[k]='{'..k..'}'end
local l=table.concat(ze,' ')if a5 and#a5>0 then
local F={}for B,f in ipairs(a5)do
if type(f)~='table'then F[#F+1]=f
elseif#eK<9 then eK[#eK+1]=f[1];F[#F+1]='{'..#eK..'}'..f[2]end
end
l=l..' ('..table.concat(F,', ')..')'end
local al=a.st.news[1]zZz.mW2=c1
a.news({l,l},aI,table.unpack(eK))local u=a.st.news[1]if h and u and u~=al then u.x=h end
local jc={}for k,i in ipairs(eK)do jc[k]=a.T(i)end
return uE(a.F(l,table.unpack(jc)),h)
end
c2.tell=cV
local function uM(z)local an
for B,f in ipairs(a.st.hero.pp)do if f.town==z and(not an or f.rel>an.rel)then an=f end end
return an
end
local function tP(ar,c,a5)if not ar then return a5 or{}end
local b=a.st.hero
a5=a.Self.apply(ar,{as={satiety='food',craft='_',town='_'},town=c,parts=a5,who=ar.trust and uM(c.id)or nil,pay='luck'})
if ar.craft and b.skill<40 then b.skill=b.skill+1;a5[#a5+1]={gf('name').skill,' +1'}end
if ar.town then for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=Y(f.rel+ar.town,0,100)end end end
return a5
end
local on=zCc(3633);
local sd=zCc(6208);
local nC=zCc(4638);
local function S()return a.st.hero end
local zS=zCc(4617);
local y4=zCc(2315);
local j_=a.data(327,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")c2.KINDS=j_
c2.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local CP={'grid','motors','air','television','research','influx','revolt','panic'}c2.wave=zCc(2316);
local Dj={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local tl={epidemic=10,flood=4}local Ej={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local Dk={harvest={150,125},war={125,125}}local wX={influx=4,crisis=3,war=4}local function ko(be,z)if be.town~=0 then return be.town==z end
local c=a.st.towns[z]return not be.nat or not c or a.W.natOf(c)==be.nat
end
local function kf()local a1=a.st and a.st.press;return a1 and a1.ev end
function c2.active(Q,z)local J=kf()if not J then return end
for B,be in ipairs(J)do if be.k==Q and ko(be,z)then return be end end
end
local function wD(be)return be.town==0 and on(be.nat or sd())or y.pair(a.st.towns[be.town])end
c2.spawn=zCc(2317);
local AH=zCc(3637);
local AI=zCc(4883);
do
local gY=zCc(4884);
local aI=zCc(4885);
local ji={}for j=1,3 do
ji[j]={function(i)return cG(G(gY(i,j)[1]))end,function(i)return AI(gY(i,j),S(),aI(i),c2.active(i.k,i.town))end,can=function(i)return AH(gY(i,j),S(),aI(i))end}
end
local b3=zCc(4886);
local av=zCc(4887);
for j=1,3 do
local D={}for p=1,j do D[p]=ji[p]end
aj.def('wev'..j,{t=b3,x=av,o=D})end
end
local Ig=zCc(4618);
local function d5(P,z,nZ)local J,w=kf(),100
if not J or not J[1]then return w end
for B,be in ipairs(J)do
local A=P[be.k]if A and ko(be,z)then w=w*(nZ and A[nZ]or A)//100 end
end
return w
end
for B,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=X.by[z]local aM=i and i.cost
if i and(type(aM)=='number'and aM>0 or type(aM)=='function')then
local nZ=z=='buy_food'and 1 or 2
i.cost=function(c,k)local w=type(aM)=='function'and aM(c,k)or aM
if not kf()or not a.st.press.ev[1]then return w end
if z~='clothes'then w=w*d5(Dk,c.id,nZ)//100 end
if c2.active('fair',c.id)then w=w*85//100 end
return w
end
end
end
local Ht=y.wage
function y.wage(c,aM)local w=Ht(c,aM)local J=kf()if J and J[1]then w=w*d5(Ej,c.id)//100 end
return w
end
local Hu=y.yield
y.yield=zCc(6209);
local Hs=E.vacancies
function E.vacancies(c)local F=Hs(c)local J=kf()if J and J[1]then
local o=y.scan(c)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local mX
for B,be in ipairs(J)do if wX[be.k]and ko(be,c.id)then mX=M(mX or 9,wX[be.k])end end
if mX then for j=#F,1,-1 do if j%mX==0 then table.remove(F,j)end end end
end
end
return F
end
if X.by.apply then
local sb=X.by.apply.test
X.by.apply.test=function(b,c,k,h)
if kf()and c2.active('strike',c.id)then return d(-1931)end
return sb and sb(b,c,k,h)end
end
local JD=zCc(2318);
local ek=a.data(344,39,39,nil)local th=a.data(383,44,44,nil)local nL='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local CZ=zCc(4629);
local tm=6
local function pX(j)if a.zh then return(j-1)//12 ..'年'..G(gf('months')[(j-1)%12+1])end
return a.cap(G(gf('months')[(j-1)%12+1]))..' '..(j-1)//12 end
local function om(aa)return(a.st.y0+aa//336)*12+aa%336//28+1 end
local AR=zCc(4630);
local Ed=a.data(427,52,52,nil)local xo,wW={0,0,18,32},{18,0,14,20}local D5={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local oZ=a.data(479,8,8,nil)local Dc={'0XS','0XS'}local uc=zCc(4631);
local zP=zCc(4632);
local Aj=zCc(4639);
local bK=zCc(4633);
local ro=zCc(4634);
local Ev=zCc(6210);
for z,c1 in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=c1,mins=10,cost=R,tire=0,from=0,to=a.DAY+1,name=c1=='ads'and{'0XT','0XT'}or{'0XU','0XU'},
test=zCc(4635),run=zCc(6211)}X.list[#X.list+1]=i;X.by[z]=i
end
local kW=zCc(4636);
local wY=a.data(487,72,72,nil)local qR='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'c2.DAILY,c2.ADS=wY,oZ
local fQ={'0Ea','0Ea'}local GG=zCc(2319);
function c2.happen(b8,zg)local a1,b,c=dI(),S(),E.town()if b.army and not zg then return end
local fD=GG(b,c,b8,a1)local k=zg
if not k then
local c3,g={},0
for bY in qR:gmatch('([^;]*);')do
g=g+1
local W,aE=true,false
for r in bY:gmatch('%w+')do
if not fD[r]then W=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aE=true end
end
for B,n in ipairs(a1.recent)do if n==g then W=false end end
if W then
c3[#c3+1]=g
if aE then c3[#c3+1]=g end
end
end
if#c3==0 then return end
k=c3[fd(#c3)]
end
local v=wY:get(k)if not v then return end
a1.recent[#a1.recent+1]=k
if#a1.recent>16 then table.remove(a1.recent,1)end
local x,C=uM(c.id),b.job
local zR=C and y.at(a.st.towns[C.town],C.plot)local h={c={y.pair(c)},f=x and{_.pairs(x)}or{{'0Z3','0Z3'}},w={zR and zR.name or fQ}}
return cV('case',b.town,{v[2]},tP(v[3],c),h)end
local function gX(b8)local q,b=a.st,S()if not b or b.dead then return end
local a1=dI()local j=om(q.day)if j~=a1.mon then
a1.mon=j
if not a1.plan and fd(2)==1 then
local jA={'fair','building','fair','flood','epidemic'}
local z=fd(3)>1 and b.town or fd(#q.towns)local Q=jA[fd(#jA)]if Q=='flood'and K.around(q.towns[z],'w')==0 then Q='fair'end
a1.plan={k=Q,town=z,day=q.day+12+fd(14)}end
end
local m=a.year()if not a1.y then a1.y=m
elseif a1.y~=m and a.month()>=3 then
a1.y=m
local k=CZ(m)if k then c2.note('world',ek:get(k)[2],0)end
end
if a1.ev[1]and not b.ill then
local bc=0
for B,be in ipairs(a1.ev)do
if tl[be.k]and ko(be,b.town)then bc=bc+(be.guard and tl[be.k]//2 or tl[be.k])end
end
if bc>0 then
if b.food<30 then bc=bc*2 end
if b.clean<20 then bc=bc*2 end
bc=bc*(8-E.q(6))//8
if fd(1000)<=bc then
y4(b)c2.note('body',{'0Z4','0Z4'},b.town)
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
JD()local l2=dI().iss
if l2[1]and l2[#l2].n>=om(a.st.day)-1 then b.paper=a.st.day//7 end
end)if X.by.paper then
for j=#X.list,1,-1 do if X.list[j].id=='paper'then table.remove(X.list,j)end end
X.by.paper=nil
end
local B9=s.tabs
local dt=zCc(3634);
local gG=zCc(3635);
local pP,u1=1,nil zZz.u13=u1;
s.journalTabs=s.journalTabs or{}
local E9=zCc(3123);
local vA=zCc(3124);
at.journal=function()uJ()local b2,je={d(-2248),d(-2249)},{E9,vA}
for B,u in ipairs(s.journalTabs)do b2[#b2+1]=a.T(u[1]);je[#je+1]=u[2]end
if pP>#je then pP=1 end
local e={{'h',d(-771)},B9(b2,pP,function(v)pP=v end)}je[pP](e)return e
end
at.events=zCc(3636)
s.dealsMore[#s.dealsMore+1]={{'0ZA','0ZA'},'events',function()local J=kf();return J and J[1]~=nil end}local m4=1 zZz.m44=m4;
local fR={} zZz.fR5=fR;a.on('begin',function()zZz.fR5={}end);a.on('clear',function()zZz.fR5={}end)
at.press=zCc(4637)
s.dealsMore[#s.dealsMore+1]={{'0Z7','0Z7'},'press'}s.spotMore[#s.spotMore+1]=zCc(5186)

Sim.coldEnv[2332]=function()return Dj,Ig,R,S,a,ag,aj,c2,dI,fd,j_,ko,uM,wD,y end
Sim.coldEnv[3100]=function()return G,a,c2,d,dI,gf,kW,om,pX,s,zZz end
Sim.coldEnv[3612]=function()return AH,AI,E,G,R,S,a,cG,d,dI,dt,gG,j_,ko,s,wD end
Sim.coldEnv[3868]=function()return a,zZz end
Sim.coldEnv[4636]=function()return AR,Aj,B9,CP,CZ,D5,Dc,E,Ed,G,K,N,R,S,X,Y,_,a,ag,bK,c2,cG,cV,d,dI,dt,ek,fd,gG,gf,j_,kW,ko,nC,nL,oZ,om,on,pX,ro,s,sd,tP,th,uc,wW,xo,y,zP,zS,zZz end
Sim.coldEnv[4892]=function()return E,G,N,R,a,aj,cG,d,fd,j_,on,tP,y,y4,zS end
Sim.coldEnv[5148]=function()return c2,d,s,y end
Sim.coldEnv[6172]=function()return E,Ev,Hu,K,a,ag,c2,d,dI,kf,oZ,om,ro,tm,uE,uc,y end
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
local U={}local function kw()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(559,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local C2={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local Ds={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local tC={0,18,32,46,60}local xa={work=2,town=3,gossip=4,complain=5,praise=6,life=7}hd.tier=zCc(4614);
local oN=zCc(6212);
local vi=zCc(6213);
hd.temper,hd.moodOf=oN,vi
local zb=zCc(6214);
local m7=zCc(5163);
local em=zCc(4889);
local HI=zCc(6215);
local jE=zCc(4890);
local ba=zCc(6216);
local gL=zCc(6217);
local xX=zCc(6218);
local r3=zCc(6219);
local ck=zCc(6220);
hd.fill=ck
local bK=zCc(6221);
local Ex=zCc(6222);
local Cf=zCc(6223);
local zo=zCc(5211);
local function qu(z)return function(b,c,k,f)if not f or not f.rel then return d(-2767)end
local am=ba(f)if am then return am end
if z=='lesson'then
if not f.trade and(f.work==0 or not y.isOpen(c,f.work))then return d(-739)end
if f.rel<12 then return d(-736)end
if b.learnDay==a.st.day then return d(-2768)end
if b.skill>=Cf(f)then return d(-2769)end
elseif z=='present'and a.st.day-(f.giftDay or-99)<7 then return d(-2770)end
end
end
local function dy(z)return function(b,c,k,f)local aa=a.st.day
if z=='lesson'then
b.learnDay=aa
a.School.lesson(b,f)b.skill=M(Cf(f),b.skill+(f.rel>=55 and 2 or 1))if f.last~=aa then f.rel=Y(f.rel+5,0,100);f.last=aa end
return a.F(d(-2771),b.skill)..ck(ak:get('lesson')[aa%4+1],f)
elseif z=='present'then
local t,cH=zo(),oN(f)local e0=t[3]:find(tostring(cH),1,true)and 2 or((U.gift or 1)+cH)%5==0 and 0 or 1
local j=e0==0 and-2 or t[e0==2 and 4 or 5]f.giftDay=aa
f.rel=Y(f.rel+j,0,100)if f.mate and f.love and j>0 then f.love=Y(f.love+j//2,0,100)end
return ck(ak:get('gave')[e0+1],f)..' '..a.F(d(-2772),(j>0 and'+'or'')..j)end
return a.F(d(-731),_.name(f))end
end
local function aJ(z,ab,c)c.id,c.cat,c.name,c.test,c.run=z,'people',ab,qu(z),dy(z)
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,a.DAY+1
X.list[#X.list+1]=c;X.by[z]=c
end
aJ('chat',{'0hL','0hL'},{mins=30,tire=3})aJ('lesson',{'0hM','0hM'},{mins=60,tire=7})aJ('present',{'0hN','0hN'},{tag='goods',mins=30,cost=function()return zo()[2]*R end})
hd.open=zCc(6224);
local ut=zCc(6225);
local HY=zCc(6226);
hd.say=zCc(6227);
hd.answer=zCc(6228);
local k6=zCc(6229);
local gh=zCc(6230);
local jS=zCc(6231);
local f8=zCc(4625);
local AD=zCc(6232);
at.people=zCc(4615)
at.person=zCc(4626)
at.talk=zCc(5406)
local ny={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}local gu={4,-2,8,-3,-4,5}local f9=zCc(4891);
local Bq=zCc(3901);
local i3=zCc(6233);
local H8=zCc(4892);
local H7=zCc(4893);
local vz=zCc(4894);
local AA=zCc(4895);
local vO=zCc(6234);
local HJ=zCc(4896);
local function Ci(aY,ax,cM)local D={}for k=1,3 do D[k]={function(i)return aY(i,k)end,function(i)return cM(i,k)end,can=ax and function(i)return ax(i,k)end}end
return D
end
aj.def('tk_req',{t={'0hu','0hu'},who=em,
x=zCc(4897),o=Ci(zCc(3902),H7,H8)})aj.def('tk_pal',{who=em,t=zCc(4898),
x=zCc(4899),o=Ci(zCc(4900),nil,HJ)})local HK=zCc(5164);
local Eb={money=1215,bet=1540,blood=625}a.on('week',zCc(2320))a.on('night',function()local q,b=a.st,a.st.hero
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
if aj.push('tk_pal',m7(f,{k=a.rnd(100)<=61+f.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,k)end
else
local h,m=_.pairs(f)local j=vO(D.town,D.amt)if j<D.full then a.news({'0hy','0hy'},0,h,m,a.money(j),a.money(D.full))
else a.news({'0hz','0hz'},0,h,m,a.money(j))end
table.remove(A.owed,k)end
end
end
end)
Sim.coldEnv[2333]=function()return E,Eb,HK,M,N,R,a,aj,ak,kw,m7 end
Sim.coldEnv[3869]=function()return Bq,E,G,_,a,ak,d,f9 end
Sim.coldEnv[4637]=function()return E,X,_,a,ba,d,f8,gh,hd,jE,jS,s,y end
Sim.coldEnv[4893]=function()return AA,Bq,E,G,HI,M,N,R,Y,_,a,ak,cG,d,em,f9,gu,hd,i3,jE,ny,vO,vz end
Sim.coldEnv[5149]=function()return E,R,U,a,ak,em end
Sim.coldEnv[5405]=function()return AD,E,G,R,U,X,_,a,ak,cG,d,f8,gh,hd,jS,k6,y end
Sim.coldEnv[6173]=function()return C2,Ds,E,Ex,G,HY,K,M,N,R,U,X,Y,_,a,ag,ak,bK,cG,ck,d,em,gL,hd,kw,m7,oN,r3,s,tC,ut,vi,xX,xa,y,zb end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,y,ag,aj,_=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local Y,N,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local kL={}a.Days=kL
local function S()return a.st.hero end
local d5=zCc(6235);
local pi=a.People.cases
local aK=zCc(3903);
local bE=zCc(4678);
local pl=zCc(6236);
local ed=E.boss
local q9=zCc(6237);
local ee=zCc(6238);
local xZ=false zZz.xZ0=xZ;
local uO=zCc(4901);
local cV=zCc(4902);
local dT=zCc(4903);
local j2=a.data(621,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local Ei=a.data(710,10,10,nil)local DS=a.data(720,7,7,nil)local D6={zCc(6239),zCc(6401),zCc(6402),}local HC=zCc(4904);
kL.spec=zCc(3904);
local sf=zCc(3905);
local dy=zCc(4905);
local ci=zCc(3906);
local function AP(n7)return setmetatable({t=function(i)local v=sf(n7 or i.id);return v and a.T(v.t)or''end,x=function(i)local v=sf(n7 or i.id)if not v then return''end
local l=aK(v.x,i)local A=v.more
if A then l=l..'\n'..aK(A[(a.year()+#(n7 or i.id))%#A+1],i)end
return l
end,who=function(i)return bE(i)end,},{__index=function(B,g)if g~='o'then return end
local i=ci()local z=n7 or i and i.id
local v=z and sf(z)if not v then return end
local F={}for k,D in ipairs(v.o)do
local bY=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and kL.spec(D[2])F[k]={mark=D.mark,function(h)local J=aK(D[1],h);return o and J..' · '..a.Check.word((a.Check.odds(o)))or J end,function(h)return dy(v,D,n7 and{id=n7}or h)end,can=bY and function()return dT(bY)end or nil}
end
return F
end})end
aj.def('day',AP())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
aj.def(z,AP(z))end
local tw,xv,td,w8,xz={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local xB={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=tw,plant=tw,sawmill=tw,mine={'d_press','q_find'},market=xv,shop=xv,store={'d_change','d_queue','d_penny'},tavern=td,cafe=td,restaurant=td,bank={'d_penny'},hospital=w8,clinic=w8,
school=xz,college=xz,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local lF={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local nz={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fQ={'d_strike','d_invent'}local xw={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local w9={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
kL.TRADE,kL.STREET,kL.WORK,kL.HOLIDAYS=xB,xw,fQ,w9
local tt=10
kL.page=sf
local function yv(q)q=q or a.st
local v=q.days
if not v then
local aa=q.day
v={n=aa+12,v=aa+20,h=aa+30,r=aa+3,last=aa-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
local a6=1 zZz.a61=a6;
local function gy(z,d2,bV)local V=a.st.seen[z]if V and a.st.day-V<=d2*zZz.a61 then return false end
if bV and(bV<(lF[z]or 1)or bV>(nz[z]or 4))then return false end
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
local qC=zCc(2321);
local aS=zCc(2322);
local o1={45,30,40,30,18,35,18,18,25,25}local ov=zCc(5149);
local EJ=zCc(2323);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.health<=0 then return end
local v=yv()local aa=q.day
local A,Ft=a.month(),aa%28+1
for Gh,u in ipairs(w9)do
if u[1]==A and u[2]==Ft then
if not(b.jail or b.army)and aj.waiting()==0 and(a.year()+Gh)%2==0 and a.fresh(u[3],q.detail==3 and 3 or 5)and aS(u[3],{},v)then a.fresh(u[3],0,true)end
return
end
end
if b.ill and b.ill.sev==2 or b.health<20 or b.jail or b.army or aj.waiting()>0 or aa-v.last<3 then return end
if aa-b.day0<12 then return end
if aa%7==0 then
if aa>=v.v and ov(v)then return end
if aa>=v.h and EJ(v)then return end
end
if aa<v.n or b.inc and aa-(b.inc.day or-10)<3 then return end
local O=qC()if O>0 then
local z,d0=qC(a.rnd(O))if z then aS(z,{w=d0 or nil},v)end
end
v.n=aa+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local cM=a.A and a.A.by.go
if cM then
local aH=cM.run
cM.run=function(b,c,k,h)local av=aH(b,c,k,h)
local b1=h and h.mode and h.mode.id
if(b1=='foot'or b1=='cart')and not b.dead and not(b.jail or b.army)and aj.waiting()==0 then
local v=yv()local aa=a.st.day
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

Sim.coldEnv[2334]=function()return R,S,a,aj,fQ,gy,xB,xw,y,zZz end
Sim.coldEnv[3870]=function()return DS,Ei,R,S,_,a,d,j2,pi,y end
Sim.coldEnv[4638]=function()return S end
Sim.coldEnv[4894]=function()return D6,E,HC,M,N,R,S,a,aK,ag,bE,cV,d,ee,kL,pl,q9,uO,zZz end
Sim.coldEnv[5150]=function()return S,a,aS,o1,tt end
Sim.coldEnv[6174]=function()return E,M,N,R,S,Y,a,aK,bE,d,d5,ed,uO end
Sim.coldEnv[6430]=function()return R,S,a,cV,d end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,X,s,_,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at=s.screens
local Y,M,N=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local cG=a.Story and a.Story.sums or function(l)return l end
local f4={}a.Family=f4
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local function ah()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function gl()for B,f in ipairs(S().pp)do if f.mate then return f end end end
local function lc(j)for B,f in ipairs(S().pp)do if f.kin==j then return f end end end
local eR=zCc(6403);
f4.kidAge=eR
local iV=zCc(3639);
local function sS(p)local b=S();return not E.held(b)and p and p.mate>=2 and b.home and b.home.town==p.town or false end
local bL=zCc(6404);
local fN={s=1}local gS=zCc(6405);
local rW=zCc(6406);
local oI=zCc(6407);
local s5=zCc(6408);
local vo=zCc(6409);
local yZ=zCc(6410);
local u4=zCc(6411);
local dT=zCc(6412);
local gI=zCc(6413);
local iS=zCc(6414);
local sL=zCc(6415);
local vb=zCc(6416);
local pT=zCc(6417);
local ve=zCc(6418);
local wU={{'0uC','0uC'},{'0uD','0uD'},{'0uE','0uE'},
{'0uF','0uF'},{'0uG','0uG'},{'0uH','0uH'}}local c3=zCc(6419);
local hn=zCc(6420);
f4.kidName,f4.age,f4.lift,f4.mate=gS,eR,hn,gl
local fZ=zCc(6421);
local bU=zCc(6422);
local gJ=zCc(6423);
local pi=a.People.cases
local jE=zCc(6424);
local ma=zCc(6425);
local aK=zCc(6426);
local dM=zCc(6427);
local lT=zCc(6428);
local rl=zCc(6429);
local yH,yB zZz.yH0=yH;zZz.yB1=yB;
local HH={__index=zCc(6430)}local function a8(z,GQ)aj.def('f_'..z,setmetatable({GQ,z},HH))end
local Jw=zCc(6431);
local aS=zCc(6432);
local function dm()return aj.waiting()==0 end
local function wE()return gl()end
local JI=zCc(6433);
local function JJ(i)return lc(i.kin)end
local hQ=zCc(6434);
local yD=zCc(6435);
f4.canCourt=zCc(6436);
local Fi=zCc(6437);
s.personMore[#s.personMore+1]=zCc(6438)
local pD=zCc(6439);
local q_
function f4.kid(dX,dz,j)return q_(dX,dz,j)end
q_=zCc(6440)
local hg=zCc(6441);
local AC=zCc(6442);
local mp={who=wE}a8('love_first',zCc(6443))local CQ=zCc(6444);
a8('wedding',zCc(6445))a8('quarrel_money',zCc(6446))a8('quarrel_time',zCc(6447))a8('partner_ill',zCc(6448))a8('partner_offer',zCc(6449))
a8('partner_day',zCc(6450))a8('leaving',zCc(6451))a8('expecting',zCc(6452))local ya=zCc(6453);
a8('born',zCc(6454))a8('adopt',zCc(6455))
local e6={who=JI}a8('k1',zCc(6456))
a8('k3',zCc(6457))
a8('k5',zCc(6458))a8('k7',zCc(6459))
a8('k9',zCc(6460))a8('k11',zCc(6461))a8('k13',zCc(6462))a8('k15',zCc(6463))
local Cm=zCc(6464);
a8('k18',zCc(6465))
a8('k_letter',zCc(6466))a8('k_wed',zCc(6467))
local zt=zCc(6468);
a8('gk_born',zCc(6469))
a8('gk_first',zCc(6470))
a8('gk_why',zCc(6471))
a8('gk_summer',zCc(6472))a8('gk_glass',zCc(6473))
a8('gk_ask',zCc(6474))a8('gk_grown',zCc(6475))
a8('gk_tea',zCc(6476))
local zk=zCc(6477);
a8('k_help',zCc(6478))
local tn={who=JJ}a8('kin_ill',zCc(6479))
a8('kin_parcel',zCc(6480))
a8('kin_help',zCc(6481))
a8('kin_dead',zCc(6482))a8('kin_house',zCc(6483))local j3={priv=14*R,board=24*R,tut=8*R}local function c4(i)return i.v end
a8('kn_snob',zCc(6484))
a8('kn_night',zCc(6485))
a8('kn_gift',zCc(6486))a8('kn_fight',zCc(6487))
a8('kn_talk',zCc(6488))a8('kn_widow',zCc(6489))
a8('kn_far',zCc(6490))
local function rp(b,x,p)local hA,fH,kl,x0=0,0,0,false
local oR=sS(p)if oR then hA,kl=7,1 end
for B,g in ipairs(x.kids)do
if not g.away then
local i=eR(g)if g.sch~=3 then
kl=kl+1
if i<7 then hA,fH=hA+3,fH+20 elseif i<16 then hA,fH=hA+5,fH+30 else hA,fH=hA+3,fH+10 end
end
if i<3 then x0=true end
if i<=18 then fH=fH+(g.sch==2 and j3.priv or g.sch==3 and j3.board or 0)+(g.tut and j3.tut or 0)end
end
end
local ae=b.home
if ae and ae.rent and kl>0 then
local c=a.st.towns[ae.town]if y.isOpen(c,ae.plot)then fH=fH+y.rentAt(c,ae.plot)*M(kl,4)//5 end
end
local aB=0
if oR and not x0 and p.work>0 then
local c=a.st.towns[p.town]if y.isOpen(c,p.work)then aB=y.wage(c,ag.tier[tonumber(y.at(c,p.work).tiers:sub(1,1))].pay)end
end
local oh=0
for B,g in ipairs(x.kids)do oh=oh+u4(b,g)end
return hA,fH,aB,oh
end
f4.costs=rp
local Gj=zCc(2324);
local w5={{'first',1,3},{'why',4,6},{'summer',7,11},{'glass',8,12},{'ask',14,17},{'grown',18,24},{'tea',2,16}}
local oi=zCc(2325);
local j2={1,3,5,7,9,11,13,15,18}local gu={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local g7=zCc(2326);
a.on('week',g7)a.on('year',zCc(6491))local wK=_.year
_.year=zCc(6492)
f4.heirs=zCc(5413);
local yN=zCc(6493);
local I1=zCc(6494);
local r2=zCc(6495);
f4.continueAs=zCc(6496);
local nI={{'0zH','0zH'},{'0zI','0zI'},{'0zJ','0zJ'}}local De={{'0zK','0zK'},{'0zL','0zL'},{'016','016'},{'017','017'}}
local o1={{'0zM','0zM'},{'015','015'},{'016','016'},{'017','017'}}local r_=zCc(6497);
local kX=zCc(6498);
local function dz(j)return a.F(d(-3929),j)end
local s2=zCc(6499);
local G1=zCc(6500);
at.family=zCc(3640)
s.dealsMore[#s.dealsMore+1]={{'0FQ','0FQ'},'family'}at.kid=zCc(4356)
at.upbring=zCc(5437)
local dG=zCc(3641);
at.tree=zCc(3642)
s.bare.heir=true
at.heir=zCc(3919)
local pn=at.dead
at.dead=zCc(6501)

Sim.coldEnv[2335]=function()return E,Gj,M,N,R,S,a,aS,ah,dm,eR,gl,gu,iV,j2,lc,oi,rp,sS,u4,w5,yZ end
Sim.coldEnv[3615]=function()return E,G,G1,M,R,S,_,a,aS,ah,at,bL,d,dG,dz,eR,gS,gl,iV,lc,nI,pD,rW,r_,rp,s,u4,vo,y end
Sim.coldEnv[3871]=function()return E,G,S,_,a,ah,bL,c3,d,eR,f4,fN,gS,gl,r_,s,ve,wU,yN end
Sim.coldEnv[4383]=function()return E,G,M,N,R,S,Y,a,ah,c3,d,dT,eR,gS,hn,iV,kX,pT,r_,s,sL,wU,y end
Sim.coldEnv[5407]=function()return E,N,S,a,ah,d,dT,eR,gS,gl,j3,r_,rp,s2,y end
Sim.coldEnv[6431]=function()return AC,CQ,Cm,De,E,Fi,G,I1,Jw,M,N,R,S,X,Y,_,a,aK,aS,ag,ah,aj,bL,bU,c3,c4,cG,d,dM,dT,e6,eR,f4,fN,fZ,gI,gJ,gS,gl,hQ,hg,hn,iS,iV,jE,lT,lc,ma,mp,o1,oI,pD,pT,pi,pn,q_,r2,rW,rl,s,s5,sL,tn,vb,ve,vo,wE,wK,y,yD,yN,ya,zk,zt,zZz end
end

end}
