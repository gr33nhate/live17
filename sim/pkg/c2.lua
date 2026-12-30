return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local bA,y,bj=a.W,a.Town,a.hash
local I={big=false}a.Map=I
local a7,N,M,lN=math.floor,math.max,math.min,math.abs
local function aX(w)return a7(w+0.5)end
local Z=a.clamp
local eM,gO,DL=82,575,319
local iG,iH={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local ac,gi,co={},0,0 zZz.gi0=gi;zZz.co1=co;zZz.ac2=ac;
local lD,id={fill=true},{fill=true,color=0}local aU={}local w4=2400
local fL,gx,hc,hd=0,eM,479,gO zZz.fL3=fL;zZz.gx4=gx;zZz.hc5=hc;zZz.hd6=hd;
local o9={0,0}local eH,en=o9,nil zZz.eH7=eH;zZz.en8=en;
local function iA(a2,a9,a0,aA,P,t)zZz.fL3,zZz.gx4,zZz.hc5,zZz.hd6,zZz.eH7,zZz.en8=a2 or 0,a9 or eM,a0 or 479,aA or gO,P or o9,t
end
local function sw(h,m,r,b,lx,t)local ai,rf=N(zZz.gx4,m),M(zZz.hd6+1,m+b)if ai>=rf then return end
if t then return t:rect(h,ai,r,rf-ai,lx==0 and id or lD)end
if not zZz.en8 then zZz.ac2[#zZz.ac2+1]={h+zZz.eH7[1],ai+zZz.eH7[2],r,rf-ai,lx};return end
if lx~=3 then
local J,n=N(zZz.fL3,h),M(zZz.hc5+1,h+r)if J>=n then return end
h,r=J,n-J
end
for g=1,#zZz.eH7,2 do
zZz.en8:rect(h+zZz.eH7[g],ai+zZz.eH7[g+1],r,rf-ai,lx==0 and id or lx==1 and lD or nil)end
end
function aU.cut(h,m,r,b)sw(h,m,r,b,0)end
function aU.ink(h,m,r,b)sw(h,m,r,b,1)end
function aU.box(h,m,r,b)sw(h,m,r,b,3)end
local aW=zCc(4373);
local function fn(k,l,j)return bj(zZz.co1,k,l)%j+1 end
local function K(k)local o=bA.raw(k);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(k)local o=bA.raw(k);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aC(k)local o=bA.raw(k);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function dC(k)local B,m=bA.xy(k);return m<bA.h//3 and 1 or 2 end
local function Gw()return false end
local bW,pB=bA.side,bA.ekey
local DJ,qV=560,56
local ff=DJ zZz.ff9=ff;
local function qD(t,ao)local B,a3=t:polyline(ao)if a3=='limit_exceeded'then error(a3,0)end
end
local function oR(ao,t)if#ao<4 then return end
if t then return qD(t,ao)end
local ay,w=0,0
for p=1,#zZz.eH7,2 do
local i,e=zZz.eH7[p]-ay,zZz.eH7[p+1]-w
if i~=0 or e~=0 then for g=1,#ao,2 do ao[g],ao[g+1]=ao[g]+i,ao[g+1]+e end end
ay,w=zZz.eH7[p],zZz.eH7[p+1]if zZz.en8 then qD(zZz.en8,ao)end
end
if zZz.en8 then return end
zZz.gi0=zZz.gi0+1
zZz.ac2[#zZz.ac2+1]=a.Iso.pack(ao)end
local function eh(h,m,r,b)zZz.gi0=zZz.gi0+1;aU.ink(h,m,r,b)end
local function yA(a0,aA,dq,dr)if a0>=zZz.fL3 and dq>=zZz.fL3 and a0<=zZz.hc5 and dq<=zZz.hc5 and aA>=zZz.gx4 and dr>=zZz.gx4 and aA<=zZz.hd6 and dr<=zZz.hd6 then
return a7(a0+0.5),a7(aA+0.5),a7(dq+0.5),a7(dr+0.5)end
local ew,jR,b_,b5=0,1,dq-a0,dr-aA
for l=1,4 do
local f=l==1 and-b_ or l==2 and b_ or l==3 and-b5 or b5
local p=l==1 and a0-zZz.fL3 or l==2 and zZz.hc5-a0 or l==3 and aA-zZz.gx4 or zZz.hd6-aA
if f==0 then if p<0 then return nil end
else
local n=p/f
if f<0 then if n>jR then return nil elseif n>ew then ew=n end
else if n<ew then return nil elseif n<jR then jR=n end end
end
end
return aX(a0+ew*b_),aX(aA+ew*b5),aX(a0+jR*b_),aX(aA+jR*b5)
end
local function b0(ao,t)for k=2,#ao,2 do
if ao[k]<zZz.gx4 or ao[k]>zZz.hd6 or ao[k-1]<zZz.fL3 or ao[k-1]>zZz.hc5 then
local dA={}for C=1,#ao-3,2 do
local h,m,ay,w=yA(ao[C],ao[C+1],ao[C+2],ao[C+3])if h then
if#dA==0 or h~=dA[#dA-1]or m~=dA[#dA]then
oR(dA,t)
dA={h,m}end
dA[#dA+1],dA[#dA+2]=ay,w
end
end
oR(dA,t)return
end
end
oR(ao,t)end
local qv,lw,sq={},nil,false zZz.qv10=qv;zZz.lw11=lw;zZz.sq12=sq;
local function it(ab,h,m,aZ,...)local l=zZz.en8 and not zZz.sq12 and zZz.qv10[ab]if not l then return aZ(...)end
local J,c=h-l[5],m-l[6]
local n,e=J+l[3],c+l[4]if J>zZz.hc5 or c>zZz.hd6 or n<=zZz.fL3 or e<=zZz.gx4 then return end
local D=l[7]if J<zZz.fL3 or c<zZz.gx4 or n>zZz.hc5+1 or e>zZz.hd6+1 then
local l6,oS=N(J,zZz.fL3),N(c,zZz.gx4)D={src={x=l[1]+l6-J,y=l[2]+oS-c,w=M(n,zZz.hc5+1)-l6,h=M(e,zZz.hd6+1)-oS}}J,c=l6,oS
end
for g=1,#zZz.eH7,2 do zZz.en8:image(l[8],J+zZz.eH7[g],c+zZz.eH7[g+1],D)end
end
local function mb()return{id={},pos={},head={},dest={},prev={}}end
local function hN(c0,i,e)local g=#c0.dest+1
c0.dest[g],c0.prev[g],c0.head[i]=e,c0.head[i],g
end
local function CS(c0,h,m)local L=(h+64)*4096+m+64
local w=c0.id[L]if not w then w=#c0.pos+1;c0.id[L],c0.pos[w],c0.head[w]=w,L,0 end
return w
end
local function h2(c0,a0,aA,dq,dr)a0,aA,dq,dr=yA(a0,aA,dq,dr)if not a0 or(a0==dq and aA==dr)then return end
local i,e=CS(c0,a0,aA),CS(c0,dq,dr)local g=c0.head[i]while g~=0 do
if c0.dest[g]==e then return end
g=c0.prev[g]end
hN(c0,i,e);hN(c0,e,i)
end
local function A8(c0,ao)for g=1,#ao-3,2 do h2(c0,ao[g],ao[g+1],ao[g+2],ao[g+3])end end
local function lW(c0)local F,dv,k8,eF={},c0.head,c0.dest,c0.prev
local function cT(w)if#F>=qV*2 then
local h,m=F[#F-1],F[#F]
oR(F);F={h,m}end
local iD=c0.pos[w]F[#F+1]=iD//4096-64;F[#F+1]=iD%4096-64
end
local function ex(w)local g=dv[w]if g==0 then return end
local r=k8[g]dv[w]=eF[g]local ai=dv[r]g=ai
while k8[g]~=w do g=eF[g]end
k8[g],dv[r]=k8[ai],eF[ai]
return r
end
local function qH(l)local q={l}F={};cT(l)while#q>0 do
local w=q[#q]local r=ex(w)if r then q[#q+1]=r;cT(r)else
local g=#q-1
while g>0 and dv[q[g]]==0 do g=g-1 end
if g==0 then break end
if#q-g<=24 then for C=#q-1,g,-1 do cT(q[C])end
else oR(F);F={};cT(q[g])end
for C=#q,g+1,-1 do q[C]=nil end
end
end
oR(F);F={}end
for w=1,#c0.pos do if dv[w]~=0 and eF[dv[w]]==0 then qH(w)end end
for w=1,#c0.pos do while dv[w]~=0 do qH(w)end end
end
local function qa()return{id={},x={},y={},nb={},n=0}end
local function Bt(n,h,m)
h,m=aX(h),aX(m)local L=(h+2048)*8192+m+2048
local w=n.id[L]if not w then w=n.n+1;n.n=w;n.id[L]=w;n.x[w],n.y[w],n.nb[w]=h,m,{}end
return w
end
local function su(n,a0,aA,dq,dr)local i,e=Bt(n,a0,aA),Bt(n,dq,dr)if i==e then return end
local gE=n.nb[i]for g=1,#gE do if gE[g]==e then return end end
gE[#gE+1]=e;n.nb[e][#n.nb[e]+1]=i
end
local function sA(n,cT,wL,hw)hw=hw or 3
for w=1,n.n do
local cb,h,m=n.nb[w],n.x[w],n.y[w]if#cb==2 then
local cg,ch=(h+n.x[cb[1]])/2,(m+n.y[cb[1]])/2
local bd,a_=(h+n.x[cb[2]])/2,(m+n.y[cb[2]])/2
local go,e6=cg,ch
for g=1,hw do
local c=g/hw
local bF=(1-c)*(1-c)*cg+2*c*(1-c)*h+c*c*bd
local bh=(1-c)*(1-c)*ch+2*c*(1-c)*m+c*c*a_
if g<hw and wL>0 then
local b=(h*31+m*17+g*53)%7-3
bF,bh=bF+b*wL/3,bh+((b*5)%7-3)*wL/3
end
cT(go,e6,bF,bh);go,e6=bF,bh
end
else
for g=1,#cb do cT((h+n.x[cb[g]])/2,(m+n.y[cb[g]])/2,h,m)end
end
end
end
local re=zCc(5967);
local function zg(ao,h,m,b)local r=aX(b*0.42)local j=#ao
local function f(i,e)ao[j+1],ao[j+2]=i,e;j=j+2 end
f(h-r,m-3);f(h-aX(r*0.35),m-3-a7(b/3));f(h-aX(r*0.72),m-3-a7(b/3))f(h-aX(r*0.2),m-3-a7(b*0.66));f(h-aX(r*0.45),m-3-a7(b*0.66));f(h,m-3-b)
local cr=false
for bu=2,b,2 do
local bT=bu<=b/3 and bu/(b/3)*0.45 or bu<=b*0.67 and 0.2+(bu-b/3)/(b/3)*0.52 or 0.35+(bu-b*0.67)/(b/3)*0.65
local i,e=h,h+aX(r*bT)if cr then i,e=e,i end
cr=not cr
f(i,m-3-b+bu);f(e,m-3-b+bu)end
f(h,m-3);f(h,m)end
local function AN(ao,h,m,l)
local j=#ao
local function f(i,e)ao[j+1],ao[j+2]=h+aX(i*l),m+aX(e*l);j=j+2 end
f(-1,0);f(-1,-5);f(-5,-5);f(-7,-8);f(-5,-11);f(-5,-14);f(-1,-16);f(3,-15);f(6,-12);f(7,-8);f(5,-5);f(1,-5)f(5,-6);f(6,-8);f(1,-7);f(6,-10);f(5,-12);f(1,-10);f(1,0)
end
local lz zZz.lz13=lz;
local wf=zCc(2852);
local function by(h,m,b,qc,Gz)if zZz.en8 and zZz.lw11 and not zZz.sq12 then return it((qc and'o'or'f')..b,h,m,wf,h,m,b,qc)end
if qc then AN(zZz.lz13,h,m,b/15)else zg(zZz.lz13,h,m,b)end
if not Gz then
b0(zZz.lz13)for k=#zZz.lz13,1,-1 do zZz.lz13[k]=nil end
end
end
local function oY(P)local ok=false
if zZz.en8 and zZz.lw11 then
local dc
for B,c in ipairs(P)do
by(c[1],c[2],c[3],c[4])
ok=dc and not ok and not(c[4]and dc[4])and lN(c[1]-dc[1])<=24 and lN(c[2]-dc[2])<=5
if ok then b0({dc[1],dc[2],c[1]-(c[4]and 1 or aX(c[3]*0.42)),c[2]-(c[4]and 0 or 3)})end
dc=c
end
return
end
for g,c in ipairs(P)do
local j=P[g+1]
ok=not ok and j and not(c[4]and j[4])and lN(j[1]-c[1])<=24 and lN(j[2]-c[2])<=5
by(c[1],c[2],c[3],c[4],ok)end
end
local lg=zCc(2853);
local function V(h,m,ao)local F={}for g=1,#ao,2 do F[g]=h+ao[g];F[g+1]=m+ao[g+1]end
b0(F)end
local AE=zCc(2854);
local function ko(h,m,r,b)it('h'..r..'_'..b,h,m,AE,h,m,r,b)end
local cw={}cw.house=zCc(2855);
local xG=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function wq(t,v,h,m)local function hV(e)return e-(e>92 and 41 or 40)end
for g=1,#v[4],4 do
local f,p,r,b=v[4]:byte(g,g+3)local J=h+hV(f)-v[1]local n=M(zZz.hc5+1,J+hV(r));J=N(zZz.fL3,J)if n>J then sw(J,m+hV(p)-v[2],n-J,hV(b),0,t)end
end
for r in v[3]:gmatch('%S+')do
local c={r:byte(1,-1)}for g=1,#c,2 do c[g],c[g+1]=hV(c[g])-v[1]+h,hV(c[g+1])-v[2]+m end
b0(c,t)end
end
local ye=zCc(2856);
local function pN(h,m)if zZz.en8 then return b0(ye(h,m))end
if m>=zZz.gx4+5 and m<=zZz.hd6-2 then
zZz.ac2[#zZz.ac2+1]=(h+zZz.eH7[1])*1024+m+zZz.eH7[2]zZz.gi0=zZz.gi0+1
end
end
local FI=zCc(4374);
local qi=zCc(2857);
local lY=zCc(2858);
local function zc(h,m)cw.house(h,m,10,6,5)end
local FJ=zCc(2859);
local zM=zCc(2860);
local function m5(ao,D)local F={}for g=1,#ao do
local i,e=ao[N(1,g-1)],ao[M(#ao,g+1)]local no,np=e[1]-i[1],e[2]-i[2]local dp=N(0.1,(no*no+np*np)^0.5)F[#F+1]=ao[g][1]-np/dp*D;F[#F+1]=ao[g][2]+no/dp*D
end
return F
end
local Jp=zCc(2861);
local DW=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function I.pic(t,ab,h,m)local v=DW:get(ab)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local lx=r:byte(1)local c={r:byte(lx<40 and 2 or 1,-1)}for p=1,#c,2 do
local i,e=c[p],c[p+1]c[p],c[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if lx<40 then t:polygon(c,lx==33 and lD or id)else t:polyline(c)end
end
end
local AI=zCc(5968);
local vq=zCc(5969);
local function Jn(c,k,ps)local bL,n=y.pop(c),fn(k,77,6)local sp=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
if not ps then return bL>=1500 and't'..(n%2+1)or'v'..(n%3+1)end
if bL<200 then return'v'..(n%3+1)end
if bL<1200 then return sp and't3'or't'..(n%2+1)end
if c.id==1 then return'c4'end
return sp and n>2 and'c3'or'c'..(n%2+1)end
local Aq=zCc(4375);
local function us(t,f)
local h,m=f[1]+14,f[2]+12
t:circle(h,m,12,id)t:circle(h,m,10,lD)t:polygon({h-8,m+5,h+8,m+5,h,m+17},lD)t:circle(h,m-3,3,id)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},id)end
local wn=zCc(4376);
local function wo(c,k,ge,fx)local ps=c.cells[1]==k
if ge==0 or ge==1 and ps or k==fx then return Jn(c,k,ps)end
return ps and'mc'or'mt'
end
local function FL(h,m,hK,ab)if zZz.en8 then return it('t_'..ab,h,m,function()wq(nil,wn(hK,ab)[1],h,m)end)end
local v=wn(hK,ab)zZz.ac2[#zZz.ac2+1]={h+zZz.eH7[1],m+zZz.eH7[2],v[1],0,5}zZz.gi0=zZz.gi0+v[2]end
local ds zZz.ds14=ds;
local function F8(cX)
local bo,bC=bA.xy(cX)return Z(bo*80+bC%2*40,200,bA.w*80-240),Z(bC,3,bA.h-4)end
local function mI(cX)local dd,bC=F8(cX)return dd-240,bC*69-(DL-eM)end
local function zN(k)local i,e=bA.xy(k)return i*80+e%2*40,e*69
end
local jO,kJ={},{} zZz.jO15=jO;zZz.kJ16=kJ;
local Y=setmetatable({},{__mode='v'})local function wb(k)local w,dE,gE=0,K(k)==nil,bA.nat(k)for v=1,6 do
local C=bW(k,v)if C then
if dE~=(K(C)==nil)then w=w|1<<v-1 end
if bA.river(k,C)then w=w|1<<v+5 end
local cb=bA.nat(C)if gE~=cb and gE>0 and cb>0 then w=w|1<<v+11 end
end
end
zZz.jO15[k]=w
return w
end
local function wF(k,es)local w=0
for v=1,6 do
local C=bW(k,v)local L=C and pB(k,C)if L then
if es.road[L]then w=w|1<<v-1 end
if es.rail[L]then w=w|1<<v+5 end
end
end
zZz.kJ16[k]=w
return w
end
local yY=zCc(2862);
local function qe(k,dG,dM)local i,e=bA.xy(k)return 10.001+(i+0.25+e%2*0.5)*dG,110.001+(e+0.5)*dM
end
function I.spot(k,bv,cX)if bv then local h,m=qe(k,460/bA.w,452/bA.h);return aX(h),aX(m)end
local dd,dz=mI(cX)local h,m=zN(k)return h-dd,m-dz+eM
end
local ln=zCc(2863);
local yZ=zCc(2864);
local v0=zCc(4377);
local mU zZz.mU17=mU;
I.quick=false
I.on={true,true,true,true}local function jV()local d1=0
for g=1,4 do if not I.on[g]then d1=d1|(1<<(g-1))end end
return I.plain and d1|32 or d1
end
local BK=zCc(4368);
I.toggle=zCc(4369);
a.on('load',zCc(5970))a.on('begin',BK)local function ku()local p=I.shot
if p then return p.big,p.center,p.sel end
return I.big,I.center,I.sel,I.pin,I.trace
end
local function hR()
local q=a.st
I.center=I.center or q.towns[q.hero.town].cells[1]I.pin=I.pin or q.towns[q.hero.town].cells[1]local jJ=a.Raster.able()and not I.quick and not I.layered()local bv,cX,B,fx=ku()return table.concat({jJ and'r'or zZz.ff9,jV(),bv and 1 or 0,cX,fx or I.shot.from,I.traceId or 0,q.day//28,a.tongueNo,q.seed},':'),jJ
end
local cu
local cp zZz.cp18=cp;
local function fC()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local eo=zCc(4378);
local pn=zCc(4379);
local hX=zCc(4380);
local pc={{24,24,12,21,'f%d',{11,12,13,14,15,16,17},function(b,h,m)wf(h,m,b)end},{24,24,12,21,'o%d',{11,12,13,14,15,16,17},function(b,h,m)wf(h,m,b,true)end},
{48,28,24,18,'h%s',{'22_13','19_12','18_12','18_11','15_10','13_9','13_8'},zCc(2865)},{100,76,48,36,'p%d',{1,2},function(g,h,m)lY(g==1,h,m)end},
{32,24,6,20,'%s',{'farm'},function(B,h,m)zc(h,m)end},{100,92,50,46,'m%s',{'01','02','03','04','11','12','13','14','21','22','23','24','b1','b2','b3','b4'},zCc(2866)},
{100,96,50,50,'t_%s',{'v1','v2','v3','t1','t2','t3','c1','c2','c3','c4'},function(g,h,m)wq(nil,xG:get(g,true),h,m)end}}local tz,Eh,o5=494,765,397
do
local so={{1,400,o5,3},{1,400,o5+72,3},{1,400,o5+144,1},{2,200,tz+192,2},{1,400,o5+340,1},{1,0,o5,4},{2,0,tz,4}}
for j,p in ipairs(pc)do
local V=so[j]p.at,p.layer={},V[1]for g=1,#p[6]do p.at[g]=(V[3]+(g-1)//V[4]*p[2])*1024+V[2]+(g-1)%V[4]*p[1]end
end
end
local kM,jZ,iE,ic=40,23,20,33
local j0=iE//2
local iI,my=-40,-30
local fH,d6,vw zZz.d619=d6;zZz.fH20=fH;
local up,uq=0,0
function I.layered()if vw or I.plain or not(ctx and ctx.layers and ctx.layers.create)then return false end
if(ctx.api and ctx.api.minor or 0)<13 then return false end
if zZz.fH20 then return true end
local W,i,a3=pcall(function()return a.Fit.layer(j0*kM,ic*jZ)end)local nR
if W and i then W,nR,a3=pcall(function()return a.Fit.layer(j0*kM,ic*jZ)end)end
local e
if W and i and nR then W,e,a3=pcall(function()return a.Fit.layer(480,tz+288)end)end
if W and i and nR and e then
zZz.fH20,zZz.d619={i,nR,have={},whole={}},{img=e}local ee,o=pcall(function()return a.Fit.layer(480,Eh)end)
zZz.lw11=ee and o or nil
return true
end
if i then pcall(function()i:release()end)end
if nR then pcall(function()nR:release()end)end
vw=true
if a.Log and a.Log.note then a.Log.note('map: no layers: '..tostring(W and a3 or i))end
return false
end
local BX,BW
local function GJ()local q=a.st
if Y.sig~=q or BX~=q.day then
local w=0
for B,c in ipairs(q.towns)do
local bL=y.pop(c)local sp=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0
w=(w*31+(bL>=1500 and 4 or bL>=1200 and 3 or bL>=200 and 2 or 1)*512+(sp and 256 or 0)+#c.cells*8+bA.natOf(c))%1000003
end
BX,Y.sig,BW=q.day,q,w
end
return q.seed..':'..(q.sz or 0)..':'..(jV()&14)..':'..BW
end
local fO,dh
local function gz(ab,...)local n,a3=fO[ab](fO,...)if a3=='limit_exceeded'and dh>0 then coroutine.yield();n,a3=fO[ab](fO,...)end
if a3 then error('layer '..ab..': '..tostring(a3),0)end
dh=dh+1
return n
end
local yI={}for B,ab in ipairs({'rect','polyline','polygon','image'})do yI[ab]=function(B,...)return gz(ab,...)end end
local function se(eg,aZ,...)fC()local cf,eN=zZz.ac2,{...}
local pq=coroutine.create(function()zZz.co1=a.st.seed;aZ(yI,table.unpack(eN))end)local W,a3,aP
repeat
W,a3,aP=pcall(function()return eg:draw(function(t)fO,dh=t,0
local ee,u=coroutine.resume(pq)if not ee then error(u,0)end
end)end)until not W or aP or coroutine.status(pq)=='dead'
fO=nil
iA()zZz.ac2,zZz.ds14,zZz.lz13,zZz.gi0=cf,nil,nil,0
if not W then error(a3,0)end
if aP then error('layer: '..tostring(aP),0)end
end
local b8 zZz.b821=b8;
local m9=zCc(2867);
local function jw()local L,es=GJ(),bA.net()if zZz.fH20.key~=L or Y.net~=es then zZz.fH20.key,Y.net,zZz.fH20.have,zZz.fH20.whole,zZz.d619.key,zZz.d619.done=L,es,{},{},nil,nil end
end
local cl
cl=zCc(2868);
local function d2(a2,a9,a0,aA,r,b)local cz,eK=zZz.fH20.have,zZz.fH20.whole
local ab=(a9*256+a2)*256+(a0-a2)if eK[ab]==cz then return end
for m=a9,aA do
local aL,z=m%ic*iE+1,m*256
for h=a2,a0 do if cz[aL+h%iE]~=z+h then
local n,e=h,m
while n<a0 and n-h+1<r and cz[aL+(n+1)%iE]~=z+n+1 do n=n+1 end
while e<aA and e-m+1<b do
local Jw,EY=(e+1)%ic*iE+1,(e+1)*256
for g=h,n do if cz[Jw+g%iE]==EY+g then return h,m,n,e end end
e=e+1
end
return h,m,n,e
end end
end
eK[ab]=cz
end
local function bx(cX)local dd,dz=mI(cX)local h,m=(dd-iI)//kM,(dz-my)//jZ
return h,m,h+11,m+(gO-eM)//jZ
end
local y_=zCc(2869);
local function GL(mE)jw()local bv,cX=ku()if bv then
if zZz.d619.key~=zZz.fH20.key then return function()y_(not mE)end,'now'end
if I.shot then return end
end
local a2,a9,a0,aA=bx(cX)if not bv and d2(a2,a9,a0,aA,iE,ic)then
return function()if mE then return cl(d2(a2,a9,a0,aA,6,6))end
for B=1,9 do
local i,e,o,v=d2(a2,a9,a0,aA,iE,ic)if not i then return end
cl(i,e,o,v)end
end,'now'
end
if I.shot then return end
local ay=up<0 and a2-7 or up>0 and a2-1 or a2-4
local w=uq<0 and a9-9 or uq>0 and a9-2 or a9-5
ay=Z(ay,0,N(0,bA.w*2+1-iE))w=Z(w,0,N(0,bA.h*3+1-ic))local i,e,o,v=d2(ay,w,M(ay+iE-1,bA.w*2),M(w+ic-1,bA.h*3),8,6)if i then return function()cl(i,e,o,v)end,'spare'end
if zZz.d619.key~=zZz.fH20.key then return function()y_()end,'spare'end
end
local kv=zCc(2870);
local function oM(t)local bv,cX,B,fx,f7=ku()local b=gO-eM+1
if bv then
if zZz.d619.key~=zZz.fH20.key then return false end
t:image(zZz.d619.img,0,eM,{src={x=0,y=0,w=480,h=gO-eM+1}})else
if d2(bx(cX))then return false end
local dd,dz=mI(cX)local h,m,dY,fl=0,0,j0*kM,ic*jZ
while m<b do
local e6=(dz-my+m)%fl
local fv=M(fl-e6,b-m)h=0
while h<480 do
local gd,go=(dd-iI+h)//dY,(dd-iI+h)%dY
local r=M(dY-go,480-h)t:image(zZz.fH20[gd%2+1],h,eM+m,{src={x=go,y=e6,w=r,h=fv}})
h=h+r
end
m=m+fv
end
end
kv(t,bv,cX,fx,f7)return true
end
function I.try(d0,...)local W,a3=pcall(d0,...)if W then return true end
if a.short(a3)then error(a3,0)end
if a.Log and a.Log.note then a.Log.note('map: layers are off: '..tostring(a3))end
I.drop();vw=true
end
function I.board()if I.layered()then return zZz.lw11 end end
function I.paint(aZ)return I.try(se,zZz.lw11,aZ)end
function I.next(mE)local q=a.st
if not(q and q.hero)then return end
if not I.quick and I.layered()then
hR()local d0,fZ=GL(mE)
if not d0 then return end
return function()I.try(d0)end,fZ
end
local L,jJ=hR()if L==zZz.mU17 then return end
if zZz.cp18 and zZz.cp18[1]==L then return zZz.cp18[7]and hX or pn end
zZz.cp18=nil
return function()eo(L,jJ)end
end
function I.ready()for B=1,5 do local x,fZ=I.next();if not x or fZ=='spare'then return end;x()end
end
function I.forget()zZz.lz13,zZz.cp18,cu=nil,nil,nil
if I.img then a.Raster.drop(I.img)end
zZz.mU17,I.rec,I.cells,I.img,I.view,zZz.ac2,zZz.ds14=nil,nil,nil,nil,nil,{},nil
end
I.drop=zCc(5971);
function I.leave()if I.img then zZz.cp18=nil else I.forget()end
end
local AF=zCc(4381);
function I.held()return AF()~=nil end
function I.redo()if zZz.fH20 then zZz.fH20.key=nil end end
function I.able()return I.layered()or a.Raster.able()end
local m3,m4=0,0
local function BP(t)local bv,B,dV,fx=ku()if not dV then return end
if bv then
local h,m=I.spot(dV,true)t:rect(h-8,m-8,17,17)
local z=bA.owner(dV)local c=z and a.st.towns[z]if c and I.on[1]and y.pop(c)<1200 and c.cells[1]~=fx then
local ab=y.name(c)local bd,a_,r=vq(ab,h,m)t:rect(bd,a_,r,17,id);t:text(bd+3,a_,ab,{font=a.U.font(14)})end
return
end
local h,m=I.spot(dV,false,cu)
if h<0 or h>480 or m<107 or m>600 then return end
for H4=94,84,-5 do
local p,ao=H4/100,{}for v=1,7 do local u=(v-1)%6+1;ao[#ao+1]=aX(h+iG[u]*p);ao[#ao+1]=aX(m+iH[u]*p)end
b0(ao,t)end
end
local function si(t)m3,m4=0,0
local L,jJ=hR()local B,cX=ku()
if not I.quick and I.layered()then
cu=cX
jw()if oM(t)then BP(t)end
return
end
if not jJ then I.ready()end
cu=cX
if not jJ then
elseif L~=zZz.mU17 then
local b_,b5=AF()if not b_ then return end
m3,m4=b_,b5
if b_==0 and b5==0 then cu=I.view[2]end
end
if m3==0 and m4==0 then
if I.img then t:image(I.img,0,eM)end
v0(t,I.rec)else
local r,b=480-lN(m3),gO-eM+1-lN(m4)t:image(I.img,N(0,m3),eM+N(0,m4),{src={x=N(0,-m3),y=N(0,-m4),w=r,h=b}})for B,f in ipairs(I.rec)do
local h,m=f[1]+m3,f[2]+m4
local dY=f[5]==4 and f[3]or a.U.width(f[3],f[4])if h>=0 and h+dY<=480 and m>=eM and m<=gO-30 then
if f[5]==4 then us(t,{h,m})else t:text(h,m,f[3],{font=a.U.font(f[4])})end
end
end
end
BP(t)end
local sx=false
I.limits=0
I.budget=zCc(5972);
function I.draw(t)local W,a3=pcall(si,t)if W then sx=false;return end
if a3=='limit_exceeded'then
I.limits=I.limits+1
local cf=zZz.ff9
zZz.ff9=N(200,zZz.ff9*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..cf..' -> '..zZz.ff9)end
if zZz.ff9<cf then a.U.redraw()end
return
end
local I7=I.rec~=nil
I.forget()a.collect()local HE=type(a3)=='string'and(a3:find('not enough memory',1,true)or a3:find('out of memory',1,true))if sx or not HE then sx=false;error(a3,0)end
if I7 then sx=true;a.U.redraw()else si(t)end
end
function I.hexAt(h,m)local an,c9
if I.big and(zZz.mU17 or zZz.d619)then
local dG,dM=460/bA.w,452/bA.h
for k=1,bA.w*bA.h do
local bF,bh=qe(k,dG,dM)local v=(aX(bF)-h)^2+(aX(bh)-m)^2
if not c9 or v<c9 then an,c9=k,v end
end
if c9 and c9<=20*20 then return an end
return
end
if not cu then return end
for k=1,bA.w*bA.h do
local bF,bh=I.spot(k,false,cu)local v=(bF-h)^2+(bh-m)^2
if not c9 or v<c9 then an,c9=k,v end
end
if an and c9<=48*48 then return an end
end
function I.swipe(ay,w)if I.big then return end
if math.abs(ay)>=math.abs(w)and math.abs(ay)<40 then ay=ay<0 and-80 or 80 end
I.move(-aX(ay/80),-aX(w/69))end
function I.move(b_,b5)local h,m=bA.xy(I.center)up,uq=b_,b5
I.center=bA.idx(Z(h+b_,2,bA.w-3),Z(m+b5,3,bA.h-4))end

Sim.coldEnv[2836]=function()return A8,AE,AI,AN,Aq,FJ,FL,G,Gw,I,Jp,K,M,N,V,Y,Z,a,a7,aC,aU,aW,aX,b0,bA,bW,bj,by,cl,dC,eM,eh,fn,gO,h2,iA,iE,iG,iH,iI,ic,id,it,j0,jZ,kM,ko,lD,lW,lY,lg,ln,m5,m9,mb,my,o9,oY,pB,pN,pc,qV,qa,qe,qi,re,sA,se,su,us,vq,w4,wF,wb,wn,wo,y,yY,yZ,zM,zN,zc,zg,zZz end
Sim.coldEnv[4372]=function()return BK,FI,I,Z,a,eM,fC,gO,iA,id,jV,ku,lD,lN,mI,qD,us,v0,w4,wq,xG,yY,yZ,ye,zZz end
Sim.coldEnv[5908]=function()return I,M,Z,a,aX,b0,gO,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aO={}a.Raster=aO
local K,hG=480,15
local mw=1<<31
local nC='>'..string.rep('I4',hG)local tq=0xFFFFFFFF
function aO.able()return ctx and not aO.broken and ctx.image and ctx.image.decode and true or false
end
aO.new=zCc(4382);
local i0=zCc(4383);
local z8=zCc(4384);
aO.bmp=zCc(4385);
aO.show=zCc(4386);
aO.drop=zCc(4387);
aO.decode=zCc(4388);

Sim.coldEnv[4373]=function()return K,a,aO,hG,i0,mw,nC,tq,z8 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,_=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local at=s.screens
local function jT(i,k,h,aG,ap)local F={}aG=aG or i.mins
ap=ap or X.costOf(i,E.town(),k or 0)if X.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(X.start(i))end
if aG>0 then F[#F+1]=a.span(aG)end
if ap>0 then F[#F+1]=a.money(ap)end
return#F>0 and table.concat(F,' · ')or nil
end
local function fg(i,k,h,aW,ev,e_)if type(i)=='string'then i=X.by[i]end
local am=X.can(i,k,h)local function dA()local W=X.run(i,k,h)
if W and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif W then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif e_ then e_()end
end
end
local cN=i.sure and function()s.ask(a.T(i.name)..'?',ev or jT(i,k,h)or'',d(-792),dA)end or dA
return{'b',aW or a.T(i.name),cN,ev or jT(i,k,h),am}end
s.action=fg
s.moneyRow=zCc(3331);
local AP=zCc(5179);
local GG=zCc(3379);
local hX=zCc(5379);
local Jb=zCc(5973);
at.start=zCc(5380)
at.gen=zCc(3850)
at.cat=zCc(3380)
at.ask=zCc(3134)
at.home=zCc(4102)
local I,cw=a.Map,a.TownArt
local nH={s={'0D7','0D7'},l={'0D8','0D8'},p={'0D9','0D9'},a={'0DA','0DA'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}local function gk(t,m,b)s.round(8,m,464,b,10,2)end
local function aS(t,h,m,r,b,aW,aZ,hm)s.btn(h,m,r,b,aW,aZ,hm)end
at.layers=zCc(4366)
s.mapAt=zCc(5974);
at.spots=zCc(5377)
at.map=zCc(2871)
local dV,hC,qg zZz.hC0=hC;zZz.qg1=qg;zZz.dV2=dV;
local function BB()zZz.dV2,zZz.hC0,zZz.qg1=nil,1,nil end
a.on('begin',BB)a.on('load',BB)local function Cg(c)if zZz.qg1~=c.id or not c.cells[zZz.hC0]then zZz.dV2,zZz.hC0,zZz.qg1=nil,1,c.id end
end
s.openWard=zCc(3073);
local DN={townhall=1,station=1,hospital=1,market=1,church=1}local Dg={[0]={'0Dh','0Dh'},{'0Di','0Di'},{'0Dj','0Dj'},{'0Dj','0Dj'},{'0Dk','0Dk'},{'0Dk','0Dk'},
{'0Dl','0Dl'},{'0Dl','0Dl'},{'0Dm','0Dm'},{'0Dm','0Dm'},{'0Dn','0Dn'}}local ua=zCc(5180);
local D3=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local Ir=zCc(5210);
local A6=zCc(5181);
at.place=zCc(3074)
local mE=zCc(2872);
s.heavy.start=zCc(5975)
s.heavy.hero=zCc(5976)
s.heavy.map=function()if not I.able()then return end
local bN,fZ=I.next()if bN then return bN,d(-942),fZ or I.held()end
return mE()end
s.heavy.place=function()
local c=E.town()Cg(c)if cw.stale(c,zZz.hC0)then
return function()while not cw.step(c,zZz.hC0)and cw.quick()do end end,d(-941),cw.quick()and'now'or nil
end
end
local uj=zCc(5182);
at.spot=zCc(5183)
local wY={{'home',{'0Ee','0Ee'}},{'prod',{'0F0','0F0'}},{'trade',{'043','043'}},{'fun',{'0F1','0F1'}},{'care',{'0F2','0F2'}},{'civic',{'0F3','0F3'}},{'idle',{'0F4','0F4'}},{'land',{'0F5','0F5'}}}
local function yu(c,k)local g,f=y.at(c,k)if not g then return'land'end
if y.stageOf(f)==2 then return'idle'end
return g.cat
end
at.city=zCc(3385)
at.list=zCc(4389)
local mQ=1
a.on('begin',function()mQ=1 end)a.on('load',function()mQ=1 end)at.hero=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(b)..', '..E.age(),24)local qw=not b.home and d(-977)or b.home.town~=b.town and d(-978)
or b.home.own and d(-979)or b.home.kin and(a.People.withSister()and d(-16493)or d(-980))or b.home.flat and d(-981)or d(-982)if b.job then qw=qw..' · '..a.money(a.Work.weekPay(b,b.job))..d(-983)
elseif b.mayor and q.civ and q.civ.of then qw=qw..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-983)end
s.text(h,m+38,s.wrap(qw,18,380)[1]or'',18)if b.look and a.Face then
a.Face.draw(t,404,m-2,0.62,b.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local b3={d(-984),d(-985),d(-986),d(-987)}for g=1,4 do
local bd=8+(g-1)*117
s.btn(bd,m,113,40,b3[g],function()mQ=g;s.page=1 end,false,mQ==g)
end
end}}if mQ==2 then
e[#e+1]={'r',d(-988),a.cap(a.T(ag.edu[b.edu+1]))}e[#e+1]={'bar',d(-989),b.skill}e[#e+1]={'gap',8}for k=1,6 do
e[#e+1]={'bar',a.T(E.STATS[k][1]),(b.stats and b.stats[k]or 4)*10,b.stats and b.stats[k]or 4}
e[#e+1]={'s',a.T(E.STATS[k][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-990),s.link('rpg')}e[#e+1]={'b',d(-991),s.link('face')}return e
elseif mQ==3 and at.family then
local x=at.family()for g=2,#x do e[#e+1]=x[g]end
return e
elseif mQ==4 then
local x=at.fate()e[#e+1]={'b',d(-992),s.link('deeds')}for g=3,#x do e[#e+1]=x[g]end
if#x<3 then e[#e+1]={'t',d(-993)}end
return e
end
a.Dashboard.rows(e,b,c)return e
end
local Dh={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local th={{'0FY','0FY'},{'0FZ','0FZ'},{'0Fa','0Fa'},{'0Fb','0Fb'},{'0Fc','0Fc'}}
at.deals=function(cL)local e={{'h',d(-770)}}local od={{'g',{d(-932),s.link('work')}},{'g',{d(-812),s.link('home')},{d(-999),s.link('people')}},{'g'},{'g',{d(-963),s.link('city')}},{'g'}}
for B,o in ipairs(X.CATS)do local t=od[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for B,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=od[Dh[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cs=type(cL)=='number'and od[cL]
if cs then e[1]={'h',a.T(th[cL])};e[#e+1]=cs
else
e[#e+1]={'s',a.T(th[1])};e[#e+1]=od[1]local aL={'g'}for j=2,#od do if#od[j]>1 then aL[#aL+1]={a.T(th[j]),function()s.go('deals',j)end}end end
e[#e+1]={'s',d(-1000)};e[#e+1]=aL
end
local b=a.st.hero
local bm=E.rumour(E.town())if not cL and not E.post(b)and bm then e[#e+1]={'s',a.F(d(-1001),y.name(bm))}end
return e
end
at.dead=zCc(5977)
at.flat=zCc(3646)

Sim.coldEnv[2838]=function()return E,I,K,a,aS,cw,d,gk,nH,s,y,zZz end
Sim.coldEnv[3094]=function()return A6,Cg,DN,E,K,a,aS,cw,d,gk,s,y,zZz end
Sim.coldEnv[3350]=function()return E,GG,K,X,a,d,fg,s,wY,y,yu end
Sim.coldEnv[3606]=function()return X,a,d,s,y end
Sim.coldEnv[3862]=function()return a,d end
Sim.coldEnv[4118]=function()return E,X,_,a,ag,at,d,fg,s,y end
Sim.coldEnv[4374]=function()return E,I,a,d,s,wY,y,yu end
Sim.coldEnv[5142]=function()return A6,AP,D3,Dg,E,Ir,X,_,a,ag,d,fg,s,ua,uj,y end
Sim.coldEnv[5398]=function()return E,Jb,a,at,d,hX,s,y end
Sim.coldEnv[5910]=function()return E,I,a,ag,d,mE,s,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,dP,_=a.L,a.U,a.Hero,a.Face,a.People
local at=s.screens
local Z=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for B,j in ipairs{'creator','letter','face','world','code','origin'}do s.bare[j]=true;s.plain[j]=true end
local t zZz.t0=t;
local function dv(l)s.bold(16,12,l,24);zZz.t0:line(0,50,480,50);zZz.t0:line(0,51,480,51)end
local function cq(h,m,r,b,aW,aZ,hm)s.btn(h,m,r-2,b-3,aW,aZ,hm)end
local gk=zCc(3603);
local function a8(aZ)return{{'img',10,function(pn)zZz.t0=pn;aZ()end}}end
local function hA(h,m,r,b,bp,aZ)s.round(h,m,r-2,b-3);s.foot(h,m,r-2,b-3);s.chevron(h+r//2,m+b//2-1,bp);s.hit(h,m,r,b,aZ)end
local function jM(...)s.scale(...)end
local BE=zCc(3610);
U.reroll=zCc(5978);
local cY=zCc(3611);
local dB=zCc(3612);
a.years=dB
at.creator=zCc(3613)
at.letter=zCc(4372)
at.face=zCc(3638)
local Dp={
{1925,{'0GE','0GE'}},{1945,{'0GF','0GF'}},{1970,{'0GG','0GG'}},
{9999,{'0GH','0GH'}},}local lG,nE=1900,1960
local td={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local IR=zCc(5680);
at.world=zCc(5681)
at.code=zCc(3604)

Sim.coldEnv[3607]=function()return BE,E,U,Z,a,a8,cY,cq,d,dB,dP,dv,gk,hA,s,zZz end
Sim.coldEnv[4375]=function()return U,a,a8,cq,d,dv,gk,s end
Sim.coldEnv[5655]=function()return Dp,IR,U,Z,a,a8,cq,d,dv,gk,jM,lG,nE,s,td,zZz end
Sim.coldEnv[5911]=function()return BE,E,U,dP end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s=a.L,a.U
local at=s.screens
local ak={defs={}}a.Scene=ak
function ak.def(z,v)if ak.defs[z]then error('duplicate id '..z)end ak.defs[z]=v end
local nq=zCc(4676);
function ak.push(z,i)local q=a.st
if not ak.defs[z]or not q or not q.hero or q.hero.dead then return false end
if z=='incident'and a.Plan.running and i and i.id and(i.id<=60 or i.id>=221 and i.id<=240)and not a.Incidents.deck:get(i.id)[5]then
local n=a.Plan.running
n.minor=(n.minor or 0)+1
return true
end
q.scenes=q.scenes or{}if#q.scenes>=6 then return false end
q.scenes[#q.scenes+1]={id=z,a=i or{}}return true
end
function ak.waiting()local p=a.st and a.st.scenes;return p and#p or 0 end
function ak.tick()if ak.onward then ak.onward()end
local q=a.st
local p=q and q.scenes
if not p or not p[1]or not q.hero or q.hero.dead then return end
while p[1]and not ak.defs[p[1].id]do table.remove(p,1)end
local ai=s.stack[#s.stack]if p[1]and ai and not s.bare[ai[1]]and ai[1]~='scene'and ai[1]~='story'then s.go('scene')end
end
local bS=zCc(4882);
at.scene=zCc(4677)

Sim.coldEnv[4632]=function()return a,ak,bS,d,nq,s end
Sim.coldEnv[4888]=function()return a,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local hH=a.data(204,0,44,"|hc_field:01|hc_lathe:02|hc_order:03|hc_till:04|hc_quiz:05|hc_seek:06|hc_cut:07|hc_dx:08|hc_scale:09|hc_pipes:0A|hc_ledger:0B|hc_truth:0C|hc_tune:0D|care_4:0E|care_3:0F|care_2:0G|care_1:0H|wk_e1:0I|wk_e2:0J|wk_e3:0K|wk_e4:0L|wk_e5:0M|wk_e6:0N|wk_e7:0O|wk_e8:0P|wk_e9:0Q|wk_tof:0R|wk_j1:0S|wk_j2:0T|wk_j3:0U|wk_j4:0V|wev_flood:0W|wev_harvest:0X|wev_epidemic:0Y|wev_strike:0Z|wev_building:0a|wev_fair:0b|wev_crisis:0c|wev_boom:0d|f_kin_parcel:0e|f_kin_help:0f|war_old:0g|sw_6:0h|sw_7:0i")a.WORDS=hH
function a.gap(j)return j*(1+(a.st.day-a.st.hero.day0)//3360)end
function a.fresh(L,dB,dT)local q=a.st
local t=q.pgs or{}local w=t[L]if dT then q.pgs=t;t[L]=((w or 0)>>17)+1<<17|q.day;return true end
return not w or q.day-(w&0x1FFFF)>=dB*336*(w>>17)
end
a.vary=zCc(5979);

Sim.coldEnv[5913]=function()return a,hH end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,ag=a.L,a.U,a.Hero,a.Town,a.W,a.K
local at=s.screens
local N,M,Z=math.max,math.min,a.clamp
local bO={}a.Story=bO
local R=40
bO.RATE=R
local function G(w)return w and d(w[1],w[2])or''end
local function S()return a.st.hero end
local cx=zCc(5980);
local oj=zCc(5981);
local xv={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local f=setmetatable({},{__index=zCc(5982),__newindex=zCc(5983)})bO.alone=zCc(5984);
bO.homeless=zCc(5985);
local function V(aQ)return S().town==aQ end
local aB=zCc(5986);
local uR=zCc(5987);
local qf=zCc(5988);
local x5=zCc(5989);
local eH=zCc(5990);
local function eL(B,l,ej)return eH(l)>=ej*6 end
bO.shift=zCc(5991);
bO.court=zCc(5992);
a.on('night',function()
local l=a.st.story
if l and l.ch==2 and not l.pend and(l.id=='rebuild'or l.id=='exile'or l.id=='air')and V(l.home or l.cid)and not a.st.way then
l.localDays=(l.localDays or 0)+1
end
end)local function aw(B,j)cx({mood=j})end
local function bi(aQ,j)cx({fame=j},aQ)end
local pE=zCc(5993);
local FB=zCc(5994);
local i3=zCc(5995);
local yt=zCc(5996);
local cM=zCc(5997);
local un=zCc(5998);
local GD=zCc(5999);
local function aK(c2,qo,gQ)a.news({qo,gQ},0)end
local vZ=zCc(6000);
local function ea(j)cx({skill=(j+1)//2})end
local Bq=zCc(6001);
local CT=zCc(6002);
local Fk=zCc(6003);
local function v1()return 1 end
local HZ=zCc(6004);
local Hd=zCc(6005);
local fT={{id='plain',story='letter',t={'0J5','0J5'},d={'0J6','0J6'}},{id='village',story='road',native=true,pick=CT,t={'0J7','0J7'},
d={'41+','41+'},go=zCc(6006)},{id='ruins',story='rebuild',native=true,pick=HZ,t={'0J9','0J9'},
d={'0JA','0JA'},go=zCc(6007)},{id='lame',story='own_way',pick=v1,t={'0JB','0JB'},
d={'0JC','0JC'},go=zCc(6008)},{id='face',story='face',pick=v1,t={'0JD','0JD'},
d={'0JE','0JE'},go=zCc(6009)},{id='lungs',story='air',pick=Hd,t={'0JF','0JF'},d={'0JG','0JG'},
go=zCc(6010)},{id='deaf',story='silence',native=true,t={'0JH','0JH'},d={'0JI','0JI'},go=zCc(6011)},{id='debt',story='debt',native=true,t={'0JK','0JK'},d={'0JL','0JL'},go=zCc(6012)},{id='prison',story='second',t={'0JM','0JM'},d={'0JN','0JN'},go=zCc(6013)},{id='heir',story='house',t={'0JP','0JP'},d={'0JQ','0JQ'},go=zCc(6014)},
{id='refugee',story='stranger',foreign=true,t={'0JR','0JR'},d={'0JS','0JS'},go=zCc(6015)},{id='orphan',story='sibling',t={'0JT','0JT'},d={'0JU','0JU'},go=zCc(6016)},{id='soldier',story='comrade',t={'0JV','0JV'},
d={'0JW','0JW'},go=zCc(6017)},{id='sailor',story='shore',t={'0JX','0JX'},d={'0JY','0JY'},go=zCc(6018)},{id='outcast',story='will',native=true,pick=v1,t={'0Ja','0Ja'},d={'0Jb','0Jb'},go=zCc(6019)},
{id='artist',story='canvas',t={'0Jc','0Jc'},d={'0Jd','0Jd'},go=zCc(6020)},
{id='exile',story='exile',foreign=true,t={'0Je','0Je'},d={'0Jf','0Jf'},go=zCc(6021)},{id='farmer',story='land',native=true,pick=CT,t={'0Jg','0Jg'},d={'41-','41-'},go=zCc(6022)},}bO.ORIGINS=fT
local kU={lame={{'0Ji','0Ji'},{'0Jj','0Jj'}},
scar={{'0Jk','0Jk'},{'0Jl','0Jl'}},lungs={{'0JF','0JF'},{'0Jm','0Jm'}},
deaf={{'0JH','0JH'},{'0Jn','0Jn'}},shell={{'0Jo','0Jo'},{'0Jp','0Jp'}},
record={{'0Jq','0Jq'},{'0Jr','0Jr'}},foreign={{'0Js','0Js'},{'0Jt','0Jt'}},
}bO.TRAITS=kU
local j2={{{'0Gk','0Gk'}}}local pe={letter=zCc(6023),road=zCc(6024),rebuild=zCc(6025),own_way=zCc(6026),face=zCc(6027),air=zCc(6028),silence=zCc(6145),
debt=zCc(6146),
comrade=zCc(6147),shore=zCc(6148),
will=zCc(6149),
canvas=zCc(6150),exile=zCc(6151),land=zCc(6152),legacy=zCc(6153),line=zCc(6154),widowed=zCc(6155),distant=zCc(6156),
second=zCc(6157),house=zCc(6158),stranger=zCc(6159),
sibling=zCc(6160),
}local w7,gW='fates.txt',nil zZz.gW0=gW;
bO.lived=zCc(6161);
bO.close=zCc(6162);
local xU,xV zZz.xV1=xV;zZz.xU2=xU;
local Ce=zCc(6163);
bO.STORIES=pe
bO.kit={NEXT=j2,p=f,at=V,pay=aB,calm=aw,fame=bi,train=ea,effect=cx,befriend=cM,depart=un,near=i3,worked=eL}
local function cG(l)return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
bO.sums=cG
local gj=zCc(6164);
local cl=zCc(6165);
local nS=zCc(6166);
function bO.def()local l=a.st.story;return l and Ce(l.id)end
function bO.chapter()local v=bO.def();return v and v[a.st.story.ch]end
function bO.originTitle()local D=fT[a.st.hero.origin or 0];return D and G(D.t)end
bO.start=zCc(6167);
function bO.check()local l,b=a.st and a.st.story,a.st and a.st.hero
if not l or not b or b.dead or l.ended or l.off or l.pend then return false end
if b.jail or b.army then return false end
local o=bO.chapter()if not o or not o.done or not o.done(f,l)then return false end
l.ch=l.ch+1;l.pend=true
return true
end
function bO.tick()local l=a.st and a.st.story
local b=a.st and a.st.hero
if not l or not b or b.dead or b.jail or b.army then return end
bO.check()local ai=s.stack[#s.stack]if l.pend and not l.off and ai and not s.bare[ai[1]]and ai[1]~='story'then s.go('story')end
end
bO.choose=zCc(6168);
bO.aimText=zCc(5397);
bO.traitLines=zCc(3644);
bO.pickTown=zCc(6169);
bO.begin=zCc(6170);
bO.repay=zCc(6171);
local U=a.Create
s.bare.origin,s.plain.origin=true,true
at.origin=zCc(4406)
at.story=zCc(5398)
at.fate=zCc(3645)

Sim.coldEnv[3610]=function()return G,M,R,S,a,bO,cG,cl,d,gj,kU,nS,pe,s end
Sim.coldEnv[4378]=function()return G,M,U,Z,a,bO,cG,d,fT,s end
Sim.coldEnv[5402]=function()return G,R,S,a,bO,cl,d,eH,gj,nS,s end
Sim.coldEnv[5914]=function()return Bq,E,FB,Fk,G,K,M,N,R,S,V,Z,a,aB,ag,aw,bO,bi,cM,cx,d,eL,ea,i3,j2,oj,qf,uR,vZ,xv,y,yt end
Sim.coldEnv[6170]=function()return Ce,E,G,GD,K,M,N,R,S,V,Z,a,aB,aw,bO,bi,cG,cM,cl,cx,d,eL,ea,f,fT,i3,j2,oj,pE,pe,vZ,w7,x5,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,X,s,ar,ak=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local at=s.screens
local a7,M,N,Z=math.floor,math.min,math.max,a.clamp
local R=40
local aY={}a.House=aY
local cG=zCc(6172);
local xy={{'b',{'0Ov','0Ov'},14,{'0Ow','0Ow'}},{'k',{'0Ox','0Ox'},20,{'0Oy','0Oy'}},
{'l',{'0Oz','0Oz'},18,{'0O+','0O+'}},{'o',{'00j','00j'},28,{'0O-','0O-'}},{'w',{'00T','00T'},48,{'0P0','0P0'}},
{'n',{'0P1','0P1'},30,{'0P2','0P2'}},{'g',{'0P3','0P3'},30,{'0P4','0P4'}},{'f',{'0P5','0P5'},36,{'0P6','0P6'}},
{'r',{'0P7','0P7'},26,{'0P8','0P8'}},{'d',{'0P9','0P9'},34,{'0PA','0PA'}},
{'s',{'0PB','0PB'},70,{'0PC','0PC'},true},{'p',{'0PD','0PD'},95,{'0PE','0PE'},true},
{'a',{'00e','00e'},36,{'0PF','0PF'},true,nil,true},{'c',{'0PG','0PG'},55,{'0PH','0PH'},true,1905,true},
}local jl={}for B,v in ipairs(xy)do jl[v[1]]=v end
local xK={{'s',{'0PI','0PI'},24,{'0PJ','0PJ'},nil,{'0PK','0PK'}},{'o',{'0PL','0PL'},30,{'0PM','0PM'},nil,{'0PN','0PN'}},
{'f',{'0PO','0PO'},22,{'0PP','0PP'},nil,{'0PQ','0PQ'}},{'y',{'0PR','0PR'},18,{'0PS','0PS'},1925,{'0PT','0PT'}},
}local xx={{'0PU','0PU'},{'0PV','0PV'},{'0PW','0PW'}}local q_={0,60,210}local lJ={}for B,ay in ipairs(xK)do lJ[ay[1]]=ay end
local DK,ts,tr=12,5,5
local jk=a.data(248,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local xR=a.data(292,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local q3=a.data(318,4,4,nil)local function hR(c,k)return c.id*1000+k end
local fS=zCc(4123);
local bP=zCc(6173);
local function Ad(n)return bP(n,'[rdsp]')end
local cy=zCc(4124);
local vR=zCc(4125);
local F0=zCc(6174);
local function Bh(cP)local v=jl[cP];return v and v[3]*R or 0 end
local lE,xb=14000,140
local w_={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local F1=zCc(5672);
local ds=zCc(3353);
local t9=zCc(3354);
local xQ={}function ag.worth(g)local w=xQ[g.id]if not w then local P=jk:get(g.id);w=P and ds(P[1],g)+t9(P[1].up)or false;xQ[g.id]=w end
return w or nil
end
local xh=setmetatable({},{__mode="k"})function y.loc(c)local aa=a.st and a.st.day or 0
local o=xh[c]if not o or o[1]~=aa then o={aa,a.px(Z(70+y.pop(c)//60,70,170)*100)//100};xh[c]=o end
return o[2]end
local function rk(w,c)local J=y.loc(c);return w//100*J+w%100*J//100 end
aY.byLoc=rk
function y.cost(c,g)return rk(ag.cost(g),c)end
local FT=zCc(4116);
aY.drawn=zCc(5184);
local d6=zCc(4117);
local function d3(c,k)local ii=a.st.houses
local ac=ii and ii[hR(c,k)]if ac and ac.k==c.plots[k]&63 then return ac end
end
local jV=zCc(4118);
local i1=zCc(6175);
local iR=zCc(6176);
aY.ensure=iR
local sG=zCc(6177);
local dN=zCc(6178);
local mj=zCc(6179);
local Af=zCc(6180);
local iY=zCc(6181);
aY.income=iY
local function rT()
local q=a.st
local ae=q and q.hero and q.hero.home
if not(ae and ae.own)then return end
local c=q.towns[ae.town]if not y.isOpen(c,ae.plot)then return end
local g=y.at(c,ae.plot)if not g or g.cap==0 then return end
return jV(c,ae.plot),c,ae.plot
end
local lH={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local xL={stove='s',garden='g',furn='f',power='p',pipes='w'}aY.has=zCc(6182);
local qh,J0,kL,vY=y.price,y.fix,y.yield,y.rent
local function wB(c,k)local w=a.st.wall and a.st.wall[hR(c,k)]
return w and w//8==c.plots[k]&63 and w%8 or nil
end
aY.wallOf=wB
function aY.walls()return q3 end
aY.setWall=zCc(6183);
y.wear=zCc(6184);
aY.cost=zCc(4647);
aY.plan=zCc(4648);
local function nu(c,k)local g=y.at(c,k)
local ac=d3(c,k)local r=wB(c,k)return rk(ac and ds(ac.r,g,r and q3:get(r)[2])+t9(ac.up)or ag.cost(g),c)end
y.price=zCc(3127);
y.fix=zCc(4616);
y.yield=zCc(6185);
function y.rent(c,g,k)local w=vY(c,g,k)local ac=k and d3(c,k)if ac and ac.inv>0 then w=w+w*#ac.up*3//100 end
return w
end
local wO=zCc(4126);
local mg=zCc(6186);
local AV=zCc(6187);
local IG=zCc(6188);
local rn=zCc(6189);
local tL=zCc(6190);
local xX=zCc(6191);
local function vl(c)return y.pop(c)>=600 end
local CL=zCc(6192);
local IF=zCc(6193);
local Fq=zCc(6194);
local FS=zCc(6195);
local Jy=zCc(6196);
local CN=zCc(6197);
local function e_(z,aZ)local i=X.by[z]if not i then return end
local dA=i.run
i.run=function(b,c,k,h)local bt=(z=='sell_home'or z=='move_in')and(z=='sell_home'and b.home.plot or h or(X.ownHome(c)))or h
local F=dA(b,c,k,h)aZ(c,bt)return F
end
end
local t0=zCc(6198);
local B3=zCc(6199);
e_('buy',t0);e_('buy_home',t0);e_('move_in',t0)e_('sell',B3);e_('sell_home',B3)local function ce()local ii,P=a.st.houses,{}if ii then for L in pairs(ii)do P[#P+1]=L end end
table.sort(P)return P
end
local as=zCc(6200);
if ak then
ak.def('house_lodger',{t={'0Qn','0Qn'},x={'0Qo','0Qo'},
o={{{'0Qp','0Qp'},zCc(6201)},{function()return cG(d(-1717))end,zCc(6202)},{{'0Qt','0Qt'},function()as({mood=-4});return d(-1720)end}}})
end
a.on('week',zCc(2314))a.on('night',function(b8)local b=a.st.hero
if b8~='home'or not b or b.dead then return end
local ac,c=rT()if not ac or c.id~=b.town then return end
local n=ac.r
if bP(n,'b')==0 and b.energy>85 then b.energy=85 end
local dy=(bP(n,'l')>0 and 2 or 0)+(cy(ac,'p')and 2 or 0)+(cy(ac,'o')and 1 or 0)+math.min(3,F0(ac)//2)+(bP(n,'g')>0 and 1 or 0)+(bP(n,'a')>0 and 3 or 0)-(bP(n,'p')>0 and 2 or 0)if dy~=0 then E.fx({mood=dy})end
if bP(n,'k')>0 then E.fx({food=5})end
if bP(n,'a')>0 or cy(ac,'w')then b.clean=100 end
end)local af,dT=ar.path,ar.mark
local bB=zCc(4127);
local cD=zCc(4128);
local g5=zCc(4129);
local bR=zCc(4144);
local ie=zCc(4130);
local eG=zCc(4131);
local bE=zCc(4132);
local hX=zCc(4145);
local iA=zCc(4133);
local r1=zCc(4134);
local de=1900 zZz.de0=de;
local ct={}ct.b=zCc(4146);
ct.k=zCc(4147);
ct.l=zCc(4148);
ct.o=zCc(4149);
ct.w=zCc(4150);
ct.n=zCc(6203);
ct.g=zCc(6204);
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
local dk,qZ=430,136
local eA zZz.eA1=eA;
local z6=zCc(4135);
local lp=zCc(4136);
local F2=zCc(6205);
local kc=zCc(4137);
local it=zCc(4138);
local n6=zCc(4139);
function aY.forget()zZz.eA1=nil end
local lM=zCc(4140);
local function Ip(cP)return(lM(cP))end
local Cd=zCc(6206);
local C7=zCc(6207);
local function uY()
local q,a_,g8=a.st,{},{}for B,c in ipairs(q.towns)do
for k=1,#c.plots do
if y.ownerOf(c.plots[k])==2 then
if not a_[c.id]then a_[c.id]={};g8[#g8+1]=c end
local J=a_[c.id];J[#J+1]=k
end
end
end
local ae=q.hero.home
if ae and ae.flat and not a_[ae.town]then a_[ae.town]={};g8[#g8+1]=q.towns[ae.town]end
return a_,g8
end
aY.holdings=uY
at.estates=zCc(3632)
s.dealsMore[#s.dealsMore+1]={{'0RG','0RG'},'estates',function()local B,g8=uY();return#g8>0 end}s.spotMore[#s.spotMore+1]=zCc(5185)
local bG={} zZz.bG2=bG;local dI=zCc(4185);
local cc=zCc(4141);
local a8=zCc(4142);
at.house=zCc(4143)
s.heavy.house=zCc(4119)
a.on('begin',function()zZz.eA1=nil;zZz.bG2={}end)a.on('week',function()local q=a.st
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
Sim.coldEnv[2331]=function()return E,M,R,a,ag,bP,ce,cy,d3,dN,i1,iR,iY,rT,sG,y end
Sim.coldEnv[3099]=function()return nu,qh,y end
Sim.coldEnv[3355]=function()return F1,R,lE,lJ,w_,xb end
Sim.coldEnv[3611]=function()return Cd,a,d,iR,jV,jk,s,uY,y end
Sim.coldEnv[4123]=function()return Ad,C7,CL,CN,Cd,E,F2,FS,FT,Fq,IF,IG,Ip,Jy,M,N,R,X,Z,a,a7,a8,aY,af,ag,ar,bB,bE,bR,cD,cc,ct,cy,d,d3,d6,dI,dT,dk,eG,fS,g5,hR,hX,i1,iA,iR,iY,ie,it,jV,jk,jl,kc,lJ,lM,lp,n6,qZ,q_,r1,rn,s,tL,vR,vl,wO,xK,xR,xX,xx,xy,y,z6,zZz end
Sim.coldEnv[4635]=function()return ds,jk,nu,q3,rk,t9,y end
Sim.coldEnv[5147]=function()return d,iR,jk,s,y end
Sim.coldEnv[5659]=function()return Bh,a,jl,xR end
Sim.coldEnv[6171]=function()return AV,Ad,Af,Bh,CL,DK,E,M,N,R,a,a7,aY,af,ag,as,bB,bE,bP,cD,cy,d,d3,d6,dN,fS,g5,hR,i1,iR,iY,ie,jV,jl,kL,lE,lH,lJ,mg,mj,q3,q_,rT,rn,sG,tL,tr,ts,vR,vl,wB,wO,w_,xL,xb,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,ag,X,ak,_=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local at=s.screens
local Z,N,M=a.clamp,math.max,math.min
local c3={}a.Press=c3
local R=a.Story and a.Story.RATE or 40
local function G(w)return w and d(w[1],w[2])or''end
local cG=zCc(4628);
local function dL()local q=a.st
local a1=q.press
if not a1 then
a1={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=a1
end
return a1
end
local function fj(j)local a1=dL()a1.rng=(a1.rng*16807+11)%100003
return 1+a1.rng//7%j
end
local wV=200
local hH=a.data(322,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function gj(g)return hH:get(g)end
local function uG(av,h)if not h then return av end
return(av:gsub('{(%a)}',function(o)local w=h[o]if not w then return nil end
local D={}for k,f in ipairs(w)do D[k]=a.T(f)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local kA,m7,m1={},nil,nil zZz.m10=m1;zZz.m71=m7;zZz.kA2=kA;
local function uL()local q=a.st
if zZz.m71~=q then zZz.kA2,zZz.m71={},q end
if not q or#zZz.kA2==0 then return end
local P=zZz.kA2
zZz.kA2={}local v=q.diary
if not v then v={};q.diary=v end
for B,f in ipairs(P)do
local u,c2,y2=f[1],f[2],nil
local l=a.newsText(u)local h=u.x
if h and not l:find('{%a}')then u.x=nil end
if not c2 then
l=uG(l,h)c2=u[2]~=0 and'town'or'life'for jb,eq,Hr in d(-16592):gmatch('(%a+)=([^=;]+)=?(1?);')do
if l:find(eq,1,true)then c2,y2=jb,Hr~=''and 1 or nil;break end
end
end
v[#v+1]={u[1],c2,a.dump(u),y2}end
if#v>wV then
local F,Cr,gq={},#v//3,#v-wV+20
for k=1,Cr do if v[k][4]then gq=gq-1 end end
for k=1,#v do
if k<=Cr and v[k][4]then
elseif gq>0 then gq=gq-1
else F[#F+1]=v[k]end
end
q.diary=F
end
end
local JU=zCc(6208);
function c3.line(u,gV)gV=gV or a.lang
if gV~=a.lang and a.bankMode~='line'then return''end
return a.within(gV,JU,u)or''end
a.on('begin',zCc(3871))
a.on('clear',function()zZz.kA2,zZz.m71,zZz.m10={},nil,nil end)a.on('beforeSave',uL)local Hv=a.news
function a.news(bQ,aI,...)local q=a.st
if not q then zZz.m10=nil;return end
local j=q.news
local ai=j and j[1]Hv(bQ,aI,...)local u=q.news and q.news[1]
if u and u~=ai and q.hero then
if zZz.m71~=q then zZz.kA2,zZz.m71={},q end
zZz.kA2[#zZz.kA2+1]={u,zZz.m10 or false}if#zZz.kA2>=40 then pcall(uL)end
end
zZz.m10=nil
end
function c3.note(c2,bQ,aI,...)zZz.m10=c2
a.news(bQ,aI,...)end
local function cV(c2,aI,sS,a5,h)
local zk,eN={},{}for k,f in ipairs(sS)do eN[k]=f;zk[k]='{'..k..'}'end
local l=table.concat(zk,' ')if a5 and#a5>0 then
local F={}for B,f in ipairs(a5)do
if type(f)~='table'then F[#F+1]=f
elseif#eN<9 then eN[#eN+1]=f[1];F[#F+1]='{'..#eN..'}'..f[2]end
end
l=l..' ('..table.concat(F,', ')..')'end
local ai=a.st.news[1]zZz.m10=c2
a.news({l,l},aI,table.unpack(eN))local u=a.st.news[1]if h and u and u~=ai then u.x=h end
local jd={}for k,i in ipairs(eN)do jd[k]=a.T(i)end
return uG(a.F(l,table.unpack(jd)),h)
end
c3.tell=cV
local function uO(z)local an
for B,f in ipairs(a.st.hero.pp)do if f.town==z and(not an or f.rel>an.rel)then an=f end end
return an
end
local function tR(as,c,a5)if not as then return a5 or{}end
local b=a.st.hero
a5=a.Self.apply(as,{as={satiety='food',craft='_',town='_'},town=c,parts=a5,who=as.trust and uO(c.id)or nil,pay='luck'})
if as.craft and b.skill<40 then b.skill=b.skill+1;a5[#a5+1]={gj('name').skill,' +1'}end
if as.town then for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=Z(f.rel+as.town,0,100)end end end
return a5
end
local ot=zCc(3633);
local sf=zCc(6209);
local nH=zCc(4638);
local function S()return a.st.hero end
local zZ=zCc(4617);
local za=zCc(2315);
local j1=a.data(327,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")c3.KINDS=j1
c3.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local CZ={'grid','motors','air','television','research','influx','revolt','panic'}c3.wave=zCc(2316);
local Dt={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local tn={epidemic=10,flood=4}local Et={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local Du={harvest={150,125},war={125,125}}local w1={influx=4,crisis=3,war=4}local function kp(be,z)if be.town~=0 then return be.town==z end
local c=a.st.towns[z]return not be.nat or not c or a.W.natOf(c)==be.nat
end
local function kg()local a1=a.st and a.st.press;return a1 and a1.ev end
function c3.active(Q,z)local J=kg()if not J then return end
for B,be in ipairs(J)do if be.k==Q and kp(be,z)then return be end end
end
local function wI(be)return be.town==0 and ot(be.nat or sf())or y.pair(a.st.towns[be.town])end
c3.spawn=zCc(2317);
local AQ=zCc(3637);
local AR=zCc(4883);
do
local gG=zCc(4884);
local aI=zCc(4885);
local jj={}for j=1,3 do
jj[j]={function(i)return cG(G(gG(i,j)[1]))end,function(i)return AR(gG(i,j),S(),aI(i),c3.active(i.k,i.town))end,can=function(i)return AQ(gG(i,j),S(),aI(i))end}
end
local b4=zCc(4886);
local av=zCc(4887);
for j=1,3 do
local D={}for p=1,j do D[p]=jj[p]end
ak.def('wev'..j,{t=b4,x=av,o=D})end
end
local Io=zCc(4618);
local function d5(P,z,n3)local J,w=kg(),100
if not J or not J[1]then return w end
for B,be in ipairs(J)do
local A=P[be.k]if A and kp(be,z)then w=w*(n3 and A[n3]or A)//100 end
end
return w
end
for B,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=X.by[z]local aN=i and i.cost
if i and(type(aN)=='number'and aN>0 or type(aN)=='function')then
local n3=z=='buy_food'and 1 or 2
i.cost=function(c,k)local w=type(aN)=='function'and aN(c,k)or aN
if not kg()or not a.st.press.ev[1]then return w end
if z~='clothes'then w=w*d5(Du,c.id,n3)//100 end
if c3.active('fair',c.id)then w=w*85//100 end
return w
end
end
end
local HA=y.wage
function y.wage(c,aN)local w=HA(c,aN)local J=kg()if J and J[1]then w=w*d5(Et,c.id)//100 end
return w
end
local HB=y.yield
y.yield=zCc(6210);
local Hz=E.vacancies
function E.vacancies(c)local F=Hz(c)local J=kg()if J and J[1]then
local o=y.scan(c)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local m2
for B,be in ipairs(J)do if w1[be.k]and kp(be,c.id)then m2=M(m2 or 9,w1[be.k])end end
if m2 then for j=#F,1,-1 do if j%m2==0 then table.remove(F,j)end end end
end
end
return F
end
if X.by.apply then
local sd=X.by.apply.test
X.by.apply.test=function(b,c,k,h)
if kg()and c3.active('strike',c.id)then return d(-1931)end
return sd and sd(b,c,k,h)end
end
local JL=zCc(2318);
local ek=a.data(344,39,39,nil)local tj=a.data(383,44,44,nil)local nQ='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local C8=zCc(4629);
local to=6
local function p2(j)if a.zh then return(j-1)//12 ..'年'..G(gj('months')[(j-1)%12+1])end
return a.cap(G(gj('months')[(j-1)%12+1]))..' '..(j-1)//12 end
local function oq(aa)return(a.st.y0+aa//336)*12+aa%336//28+1 end
local A0=zCc(4630);
local En=a.data(427,52,52,nil)local xt,w0={0,0,18,32},{18,0,14,20}local Ef={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local o4=a.data(479,8,8,nil)local Dm={'0XS','0XS'}local ue=zCc(4631);
local zW=zCc(4632);
local Ar=zCc(4639);
local bK=zCc(4633);
local rs=zCc(4634);
local EE=zCc(6211);
for z,c2 in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=c2,mins=10,cost=R,tire=0,from=0,to=a.DAY+1,name=c2=='ads'and{'0XT','0XT'}or{'0XU','0XU'},
test=zCc(4635),run=zCc(6212)}X.list[#X.list+1]=i;X.by[z]=i
end
local kX=zCc(4636);
local w2=a.data(487,72,72,nil)local qW='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'c3.DAILY,c3.ADS=w2,o4
local fU={'0Ea','0Ea'}local GO=zCc(2319);
function c3.happen(b8,zm)local a1,b,c=dL(),S(),E.town()if b.army and not zm then return end
local fI=GO(b,c,b8,a1)local k=zm
if not k then
local c4,g={},0
for bZ in qW:gmatch('([^;]*);')do
g=g+1
local W,aD=true,false
for r in bZ:gmatch('%w+')do
if not fI[r]then W=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aD=true end
end
for B,n in ipairs(a1.recent)do if n==g then W=false end end
if W then
c4[#c4+1]=g
if aD then c4[#c4+1]=g end
end
end
if#c4==0 then return end
k=c4[fj(#c4)]
end
local v=w2:get(k)if not v then return end
a1.recent[#a1.recent+1]=k
if#a1.recent>16 then table.remove(a1.recent,1)end
local x,C=uO(c.id),b.job
local zY=C and y.at(a.st.towns[C.town],C.plot)local h={c={y.pair(c)},f=x and{_.pairs(x)}or{{'0Z3','0Z3'}},w={zY and zY.name or fU}}
return cV('case',b.town,{v[2]},tR(v[3],c),h)end
local function gZ(b8)local q,b=a.st,S()if not b or b.dead then return end
local a1=dL()local j=oq(q.day)if j~=a1.mon then
a1.mon=j
if not a1.plan and fj(2)==1 then
local jB={'fair','building','fair','flood','epidemic'}
local z=fj(3)>1 and b.town or fj(#q.towns)local Q=jB[fj(#jB)]if Q=='flood'and K.around(q.towns[z],'w')==0 then Q='fair'end
a1.plan={k=Q,town=z,day=q.day+12+fj(14)}end
end
local m=a.year()if not a1.y then a1.y=m
elseif a1.y~=m and a.month()>=3 then
a1.y=m
local k=C8(m)if k then c3.note('world',ek:get(k)[2],0)end
end
if a1.ev[1]and not b.ill then
local bc=0
for B,be in ipairs(a1.ev)do
if tn[be.k]and kp(be,b.town)then bc=bc+(be.guard and tn[be.k]//2 or tn[be.k])end
end
if bc>0 then
if b.food<30 then bc=bc*2 end
if b.clean<20 then bc=bc*2 end
bc=bc*(8-E.q(6))//8
if fj(1000)<=bc then
za(b)c3.note('body',{'0Z4','0Z4'},b.town)
end
end
end
local C=b.job
if C and C.out then if q.day<C.out then C.due=0 else C.out=nil end end
a1.gap=a1.gap-1
if a1.gap<=0 and fj(4)==1 then a1.gap=3;c3.happen(b8)end
a1.town=b.town
end
a.on('night',gZ)a.on('week',function()local b=a.st and S()if not b or b.dead then return end
JL()local l5=dL().iss
if l5[1]and l5[#l5].n>=oq(a.st.day)-1 then b.paper=a.st.day//7 end
end)if X.by.paper then
for j=#X.list,1,-1 do if X.list[j].id=='paper'then table.remove(X.list,j)end end
X.by.paper=nil
end
local Cj=s.tabs
local dv=zCc(3634);
local gH=zCc(3635);
local pV,u3=1,nil zZz.u33=u3;
s.journalTabs=s.journalTabs or{}
local Fi=zCc(3123);
local vG=zCc(3124);
at.journal=function()uL()local b3,jf={d(-2248),d(-2249)},{Fi,vG}
for B,u in ipairs(s.journalTabs)do b3[#b3+1]=a.T(u[1]);jf[#jf+1]=u[2]end
if pV>#jf then pV=1 end
local e={{'h',d(-771)},Cj(b3,pV,function(v)pV=v end)}jf[pV](e)return e
end
at.events=zCc(3636)
s.dealsMore[#s.dealsMore+1]={{'0ZA','0ZA'},'events',function()local J=kg();return J and J[1]~=nil end}local na=1 zZz.na4=na;
local fV={} zZz.fV5=fV;a.on('begin',function()zZz.fV5={}end);a.on('clear',function()zZz.fV5={}end)
at.press=zCc(4637)
s.dealsMore[#s.dealsMore+1]={{'0Z7','0Z7'},'press'}s.spotMore[#s.spotMore+1]=zCc(5186)

Sim.coldEnv[2332]=function()return Dt,Io,R,S,a,ag,ak,c3,dL,fj,j1,kp,uO,wI,y end
Sim.coldEnv[3100]=function()return G,a,c3,d,dL,gj,kX,oq,p2,s,zZz end
Sim.coldEnv[3612]=function()return AQ,AR,E,G,R,S,a,cG,d,dL,dv,gH,j1,kp,s,wI end
Sim.coldEnv[3868]=function()return a,zZz end
Sim.coldEnv[4636]=function()return A0,Ar,C8,CZ,Cj,Dm,E,Ef,En,G,K,N,R,S,X,Z,_,a,ag,bK,c3,cG,cV,d,dL,dv,ek,fj,gH,gj,j1,kX,kp,nH,nQ,o4,oq,ot,p2,rs,s,sf,tR,tj,ue,w0,xt,y,zW,zZ,zZz end
Sim.coldEnv[4892]=function()return E,G,N,R,a,ak,cG,d,fj,j1,ot,tR,y,zZ,za end
Sim.coldEnv[5148]=function()return c3,d,s,y end
Sim.coldEnv[6172]=function()return E,EE,HB,K,a,ag,c3,d,dL,kg,o4,oq,rs,to,uG,ue,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,_,ak=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at=s.screens
local Z,N,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local hf={}a.Talk=hf
local function G(w)return d(w[1],w[2])end
local cG=zCc(4888);
local U={}local function kx()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local al=a.data(559,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local Dc={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local DC={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local tE={0,18,32,46,60}local xf={work=2,town=3,gossip=4,complain=5,praise=6,life=7}hf.tier=zCc(4614);
local oT=zCc(6213);
local vm=zCc(6214);
hf.temper,hf.moodOf=oT,vm
local zh=zCc(6215);
local nd=zCc(5163);
local em=zCc(4889);
local HP=zCc(6216);
local jF=zCc(4890);
local ba=zCc(6217);
local gM=zCc(6218);
local x2=zCc(6219);
local r6=zCc(6220);
local cl=zCc(6221);
hf.fill=cl
local bK=zCc(6222);
local EG=zCc(6223);
local Cp=zCc(6224);
local zu=zCc(5211);
local function qz(z)return function(b,c,k,f)if not f or not f.rel then return d(-2767)end
local am=ba(f)if am then return am end
if z=='lesson'then
if not f.trade and(f.work==0 or not y.isOpen(c,f.work))then return d(-739)end
if f.rel<12 then return d(-736)end
if b.learnDay==a.st.day then return d(-2768)end
if b.skill>=Cp(f)then return d(-2769)end
elseif z=='present'and a.st.day-(f.giftDay or-99)<7 then return d(-2770)end
end
end
local function dA(z)return function(b,c,k,f)local aa=a.st.day
if z=='lesson'then
b.learnDay=aa
a.School.lesson(b,f)b.skill=M(Cp(f),b.skill+(f.rel>=55 and 2 or 1))if f.last~=aa then f.rel=Z(f.rel+5,0,100);f.last=aa end
return a.F(d(-2771),b.skill)..cl(al:get('lesson')[aa%4+1],f)
elseif z=='present'then
local t,cH=zu(),oT(f)local e4=t[3]:find(tostring(cH),1,true)and 2 or((U.gift or 1)+cH)%5==0 and 0 or 1
local j=e4==0 and-2 or t[e4==2 and 4 or 5]f.giftDay=aa
f.rel=Z(f.rel+j,0,100)if f.mate and f.love and j>0 then f.love=Z(f.love+j//2,0,100)end
return cl(al:get('gave')[e4+1],f)..' '..a.F(d(-2772),(j>0 and'+'or'')..j)end
return a.F(d(-731),_.name(f))end
end
local function aJ(z,ab,c)c.id,c.cat,c.name,c.test,c.run=z,'people',ab,qz(z),dA(z)
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,a.DAY+1
X.list[#X.list+1]=c;X.by[z]=c
end
aJ('chat',{'0hL','0hL'},{mins=30,tire=3})aJ('lesson',{'0hM','0hM'},{mins=60,tire=7})aJ('present',{'0hN','0hN'},{tag='goods',mins=30,cost=function()return zu()[2]*R end})
hf.open=zCc(6225);
local uv=zCc(6226);
local H5=zCc(6227);
hf.say=zCc(6228);
hf.answer=zCc(6229);
local k7=zCc(6230);
local gk=zCc(6231);
local jT=zCc(6232);
local gc=zCc(4625);
local AM=zCc(6233);
at.people=zCc(4615)
at.person=zCc(4626)
at.talk=zCc(5406)
local nD={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}local gy={4,-2,8,-3,-4,5}local gd=zCc(4891);
local BA=zCc(3901);
local i5=zCc(6234);
local Ig=zCc(4892);
local If=zCc(4893);
local vF=zCc(4894);
local AJ=zCc(4895);
local vU=zCc(6235);
local HQ=zCc(4896);
local function Cs(aW,ax,cN)local D={}for k=1,3 do D[k]={function(i)return aW(i,k)end,function(i)return cN(i,k)end,can=ax and function(i)return ax(i,k)end}end
return D
end
ak.def('tk_req',{t={'0hu','0hu'},who=em,
x=zCc(4897),o=Cs(zCc(3902),If,Ig)})ak.def('tk_pal',{who=em,t=zCc(4898),
x=zCc(4899),o=Cs(zCc(4900),nil,HQ)})local HR=zCc(5164);
local El={money=1215,bet=1540,blood=625}a.on('week',zCc(2320))a.on('night',function()local q,b=a.st,a.st.hero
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
if ak.push('tk_pal',nd(f,{k=a.rnd(100)<=61+f.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,k)end
else
local h,m=_.pairs(f)local j=vU(D.town,D.amt)if j<D.full then a.news({'0hy','0hy'},0,h,m,a.money(j),a.money(D.full))
else a.news({'0hz','0hz'},0,h,m,a.money(j))end
table.remove(A.owed,k)end
end
end
end)
Sim.coldEnv[2333]=function()return E,El,HR,M,N,R,a,ak,al,kx,nd end
Sim.coldEnv[3869]=function()return BA,E,G,_,a,al,d,gd end
Sim.coldEnv[4637]=function()return E,X,_,a,ba,d,gc,gk,hf,jF,jT,s,y end
Sim.coldEnv[4893]=function()return AJ,BA,E,G,HP,M,N,R,Z,_,a,al,cG,d,em,gd,gy,hf,i5,jF,nD,vF,vU end
Sim.coldEnv[5149]=function()return E,R,U,a,al,em end
Sim.coldEnv[5405]=function()return AM,E,G,R,U,X,_,a,al,cG,d,gc,gk,hf,jT,k7,y end
Sim.coldEnv[6173]=function()return DC,Dc,E,EG,G,H5,K,M,N,R,U,X,Z,_,a,ag,al,bK,cG,cl,d,em,gM,hf,kx,nd,oT,r6,s,tE,uv,vm,x2,xf,y,zh end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,y,ag,ak,_=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local Z,N,M=a.clamp,math.max,math.min
local R=a.Story and a.Story.RATE or 40
local kN={}a.Days=kN
local function S()return a.st.hero end
local d5=zCc(6236);
local po=a.People.cases
local aK=zCc(3903);
local bE=zCc(4678);
local pr=zCc(6237);
local ed=E.boss
local rd=zCc(6238);
local ee=zCc(6401);
local x4=false zZz.x40=x4;
local uQ=zCc(4901);
local cV=zCc(4902);
local dW=zCc(4903);
local j4=a.data(621,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local Es=a.data(710,10,10,nil)local D1=a.data(720,7,7,nil)local Eg={zCc(6402),zCc(6403),zCc(6404),}local HJ=zCc(4904);
kN.spec=zCc(3904);
local sh=zCc(3905);
local dA=zCc(4905);
local cj=zCc(3906);
local function AY(oc)return setmetatable({t=function(i)local v=sh(oc or i.id);return v and a.T(v.t)or''end,x=function(i)local v=sh(oc or i.id)if not v then return''end
local l=aK(v.x,i)local A=v.more
if A then l=l..'\n'..aK(A[(a.year()+#(oc or i.id))%#A+1],i)end
return l
end,who=function(i)return bE(i)end,},{__index=function(B,g)if g~='o'then return end
local i=cj()local z=oc or i and i.id
local v=z and sh(z)if not v then return end
local F={}for k,D in ipairs(v.o)do
local bZ=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and kN.spec(D[2])F[k]={mark=D.mark,function(h)local J=aK(D[1],h);return o and J..' · '..a.Check.word((a.Check.odds(o)))or J end,function(h)return dA(v,D,oc and{id=oc}or h)end,can=bZ and function()return dW(bZ)end or nil}
end
return F
end})end
ak.def('day',AY())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
ak.def(z,AY(z))end
local ty,xA,tf,xd,xF={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local xH={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=ty,plant=ty,sawmill=ty,mine={'d_press','q_find'},market=xA,shop=xA,store={'d_change','d_queue','d_penny'},tavern=tf,cafe=tf,restaurant=tf,bank={'d_penny'},hospital=xd,clinic=xd,
school=xF,college=xF,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local lG={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local nE={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fU={'d_strike','d_invent'}local xC={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local xe={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
kN.TRADE,kN.STREET,kN.WORK,kN.HOLIDAYS=xH,xC,fU,xe
local tv=10
kN.page=sh
local function yB(q)q=q or a.st
local v=q.days
if not v then
local aa=q.day
v={n=aa+12,v=aa+20,h=aa+30,r=aa+3,last=aa-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
local a6=1 zZz.a61=a6;
local function gB(z,d2,bT)local V=a.st.seen[z]if V and a.st.day-V<=d2*zZz.a61 then return false end
if bT and(bT<(lG[z]or 1)or bT>(nE[z]or 4))then return false end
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
local qH=zCc(2321);
local aS=zCc(2322);
local o7={45,30,40,30,18,35,18,18,25,25}local oz=zCc(5149);
local ES=zCc(2323);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.health<=0 then return end
local v=yB()local aa=q.day
local A,FC=a.month(),aa%28+1
for Gq,u in ipairs(xe)do
if u[1]==A and u[2]==FC then
if not(b.jail or b.army)and ak.waiting()==0 and(a.year()+Gq)%2==0 and a.fresh(u[3],q.detail==3 and 3 or 5)and aS(u[3],{},v)then a.fresh(u[3],0,true)end
return
end
end
if b.ill and b.ill.sev==2 or b.health<20 or b.jail or b.army or ak.waiting()>0 or aa-v.last<3 then return end
if aa-b.day0<12 then return end
if aa%7==0 then
if aa>=v.v and oz(v)then return end
if aa>=v.h and ES(v)then return end
end
if aa<v.n or b.inc and aa-(b.inc.day or-10)<3 then return end
local O=qH()if O>0 then
local z,d0=qH(a.rnd(O))if z then aS(z,{w=d0 or nil},v)end
end
v.n=aa+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local cN=a.A and a.A.by.go
if cN then
local aH=cN.run
cN.run=function(b,c,k,h)local av=aH(b,c,k,h)
local b2=h and h.mode and h.mode.id
if(b2=='foot'or b2=='cart')and not b.dead and not(b.jail or b.army)and ak.waiting()==0 then
local v=yB()local aa=a.st.day
if aa>=v.r and aa-v.last>=2 and aa-b.day0>=12 then
local z=b2=='foot'and a.rnd(4)or 4+a.rnd(3)
if z==v.rl then z=b2=='foot'and z%4+1 or 5+(z-4)%3 end
local A=a.month()if z==2 and(A<6 or A>8)then z=4 elseif z==3 and a.winter()then z=1 end
if aS('r'..z,{},v)then v.rl=z end
v.r=aa+28+a.rnd(28)end
end
return av
end
end

Sim.coldEnv[2334]=function()return R,S,a,ak,fU,gB,xC,xH,y,zZz end
Sim.coldEnv[3870]=function()return D1,Es,R,S,_,a,d,j4,po,y end
Sim.coldEnv[4638]=function()return S end
Sim.coldEnv[4894]=function()return E,Eg,HJ,M,N,R,S,a,aK,ag,bE,cV,d,ee,kN,pr,rd,uQ,zZz end
Sim.coldEnv[5150]=function()return S,a,aS,o7,tv end
Sim.coldEnv[6174]=function()return M,N,R,Z,a,bE,ed end
Sim.coldEnv[6430]=function()return E,M,N,R,S,a,aK,cV,d,d5,ed,uQ end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,X,s,_,ak=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at=s.screens
local Z,M,N=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local cG=a.Story and a.Story.sums or function(l)return l end
local f8={}a.Family=f8
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local function ah()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function gp()for B,f in ipairs(S().pp)do if f.mate then return f end end end
local function ld(j)for B,f in ipairs(S().pp)do if f.kin==j then return f end end end
local eU=zCc(6405);
f8.kidAge=eU
local iX=zCc(3639);
local function sU(p)local b=S();return not E.held(b)and p and p.mate>=2 and b.home and b.home.town==p.town or false end
local bM=zCc(6406);
local fR={s=1}local gU=zCc(6407);
local rZ=zCc(6408);
local oN=zCc(6409);
local s7=zCc(6410);
local vu=zCc(6411);
local y4=zCc(6412);
local u6=zCc(6413);
local dW=zCc(6414);
local gJ=zCc(6415);
local iU=zCc(6416);
local sN=zCc(6417);
local vf=zCc(6418);
local pZ=zCc(6419);
local vi=zCc(6420);
local wZ={{'0uC','0uC'},{'0uD','0uD'},{'0uE','0uE'},
{'0uF','0uF'},{'0uG','0uG'},{'0uH','0uH'}}local c4=zCc(6421);
local hp=zCc(6422);
f8.kidName,f8.age,f8.lift,f8.mate=gU,eU,hp,gp
local f2=zCc(6423);
local bW=zCc(6424);
local gK=zCc(6425);
local po=a.People.cases
local jF=zCc(6426);
local md=zCc(6427);
local aK=zCc(6428);
local dn=zCc(6429);
local lV=zCc(6430);
local rp=zCc(6431);
local yN,yH zZz.yH0=yH;zZz.yN1=yN;
local HO={__index=zCc(6432)}local function a8(z,GX)ak.def('f_'..z,setmetatable({GX,z},HO))end
local JE=zCc(6433);
local aS=zCc(6434);
local function cY()return ak.waiting()==0 end
local function wJ()return gp()end
local JQ=zCc(6435);
local function JR(i)return ld(i.kin)end
local hS=zCc(6436);
local yJ=zCc(6437);
f8.canCourt=zCc(6438);
local Fr=zCc(6439);
s.personMore[#s.personMore+1]=zCc(6440)
local pJ=zCc(6441);
local q4
function f8.kid(du,dB,j)return q4(du,dB,j)end
q4=zCc(6442)
local hi=zCc(6443);
local AL=zCc(6444);
local mt={who=wJ}a8('love_first',zCc(6445))local C_=zCc(6446);
a8('wedding',zCc(6447))a8('quarrel_money',zCc(6448))a8('quarrel_time',zCc(6449))a8('partner_ill',zCc(6450))a8('partner_offer',zCc(6451))
a8('partner_day',zCc(6452))a8('leaving',zCc(6453))a8('expecting',zCc(6454))local yg=zCc(6455);
a8('born',zCc(6456))a8('adopt',zCc(6457))
local fb={who=JQ}a8('k1',zCc(6458))
a8('k3',zCc(6459))
a8('k5',zCc(6460))a8('k7',zCc(6461))
a8('k9',zCc(6462))a8('k11',zCc(6463))a8('k13',zCc(6464))a8('k15',zCc(6465))
local Cw=zCc(6466);
a8('k18',zCc(6467))
a8('k_letter',zCc(6468))a8('k_wed',zCc(6469))
local zz=zCc(6470);
a8('gk_born',zCc(6471))
a8('gk_first',zCc(6472))
a8('gk_why',zCc(6473))
a8('gk_summer',zCc(6474))a8('gk_glass',zCc(6475))
a8('gk_ask',zCc(6476))a8('gk_grown',zCc(6477))
a8('gk_tea',zCc(6478))
local zq=zCc(6479);
a8('k_help',zCc(6480))
local tp={who=JR}a8('kin_ill',zCc(6481))
a8('kin_parcel',zCc(6482))
a8('kin_help',zCc(6483))
a8('kin_dead',zCc(6484))a8('kin_house',zCc(6485))local j5={priv=14*R,board=24*R,tut=8*R}local function c5(i)return i.v end
a8('kn_snob',zCc(6486))
a8('kn_night',zCc(6487))
a8('kn_gift',zCc(6488))a8('kn_fight',zCc(6489))
a8('kn_talk',zCc(6490))a8('kn_widow',zCc(6491))
a8('kn_far',zCc(6492))
local function rt(b,x,p)local hB,fN,km,x6=0,0,0,false
local oX=sU(p)if oX then hB,km=7,1 end
for B,g in ipairs(x.kids)do
if not g.away then
local i=eU(g)if g.sch~=3 then
km=km+1
if i<7 then hB,fN=hB+3,fN+20 elseif i<16 then hB,fN=hB+5,fN+30 else hB,fN=hB+3,fN+10 end
end
if i<3 then x6=true end
if i<=18 then fN=fN+(g.sch==2 and j5.priv or g.sch==3 and j5.board or 0)+(g.tut and j5.tut or 0)end
end
end
local ae=b.home
if ae and ae.rent and km>0 then
local c=a.st.towns[ae.town]if y.isOpen(c,ae.plot)then fN=fN+y.rentAt(c,ae.plot)*M(km,4)//5 end
end
local aB=0
if oX and not x6 and p.work>0 then
local c=a.st.towns[p.town]if y.isOpen(c,p.work)then aB=y.wage(c,ag.tier[tonumber(y.at(c,p.work).tiers:sub(1,1))].pay)end
end
local om=0
for B,g in ipairs(x.kids)do om=om+u6(b,g)end
return hB,fN,aB,om
end
f8.costs=rt
local Gs=zCc(2324);
local xa={{'first',1,3},{'why',4,6},{'summer',7,11},{'glass',8,12},{'ask',14,17},{'grown',18,24},{'tea',2,16}}
local on=zCc(2325);
local j4={1,3,5,7,9,11,13,15,18}local gy={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local g9=zCc(2326);
a.on('week',g9)a.on('year',zCc(6493))local wP=_.year
_.year=zCc(6494)
f8.heirs=zCc(5413);
local yT=zCc(6495);
local I9=zCc(6496);
local r5=zCc(6497);
f8.continueAs=zCc(6498);
local nN={{'0zH','0zH'},{'0zI','0zI'},{'0zJ','0zJ'}}local Do={{'0zK','0zK'},{'0zL','0zL'},{'016','016'},{'017','017'}}
local o7={{'0zM','0zM'},{'015','015'},{'016','016'},{'017','017'}}local r2=zCc(6499);
local kY=zCc(6500);
local function dB(j)return a.F(d(-3929),j)end
local s4=zCc(6501);
local G8=zCc(6502);
at.family=zCc(3640)
s.dealsMore[#s.dealsMore+1]={{'0FQ','0FQ'},'family'}at.kid=zCc(4356)
at.upbring=zCc(5437)
local dI=zCc(3641);
at.tree=zCc(3642)
s.bare.heir=true
at.heir=zCc(3919)
local pt=at.dead
at.dead=zCc(6503)

Sim.coldEnv[2335]=function()return E,Gs,M,N,R,S,a,aS,ah,cY,eU,gp,gy,iX,j4,ld,on,rt,sU,u6,xa,y4 end
Sim.coldEnv[3615]=function()return E,G,G8,M,R,S,_,a,aS,ah,at,bM,d,dB,dI,eU,gU,gp,iX,ld,nN,pJ,r2,rZ,rt,s,u6,vu,y end
Sim.coldEnv[3871]=function()return E,G,S,_,a,ah,bM,c4,d,eU,f8,fR,gU,gp,r2,s,vi,wZ,yT end
Sim.coldEnv[4383]=function()return E,G,M,N,R,S,Z,a,ah,c4,d,dW,eU,gU,hp,iX,kY,pZ,r2,s,sN,wZ,y end
Sim.coldEnv[5407]=function()return E,N,S,a,ah,d,dW,eU,gU,gp,j5,r2,rt,s4,y end
Sim.coldEnv[6431]=function()return AL,C_,Cw,Do,E,Fr,G,I9,JE,M,N,R,S,X,Z,_,a,aK,aS,ag,ah,ak,bM,bW,c4,c5,cG,d,dW,dn,eU,f2,f8,fR,fb,gJ,gK,gU,gp,hS,hi,hp,iU,iX,jF,lV,ld,md,mt,o7,oN,pJ,pZ,po,pt,q4,r5,rZ,rp,s,s7,sN,tp,vf,vi,vu,wJ,wP,y,yJ,yT,yg,zq,zz,zZz end
end

end}
