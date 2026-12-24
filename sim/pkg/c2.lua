return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local bZ,w,a6=a.W,a.Town,a.hash
local O={big=false}a.Map=O
local aV,N,L,vZ=math.floor,math.max,math.min,math.abs
local function aS(y)return aV(y+0.5)end
local V=a.clamp
local iz,i6,Bj=82,575,319
local kB,kC={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local Z,fs,cf={},0,0 zZz.fs0=fs;
local nE,mv={fill=true},{fill=true,color=0}local db={}local function qP(h,m,r,c,nq,t)local av,sl=N(iz,m),L(i6+1,m+c)if av>=sl then return end
if t then t:rect(h,av,r,sl-av,nq==0 and mv or nE)else Z[#Z+1]={h,av,r,sl-av,nq}end
end
function db.cut(h,m,r,c)qP(h,m,r,c,0)end
function db.ink(h,m,r,c)qP(h,m,r,c,1)end
function db.box(h,m,r,c)qP(h,m,r,c,3)end
local function aU(h,m,n,dV)Z[#Z+1]={h,m,n,dV,2}end
local function fd(j,n,k)return a6(cf,j,n)%k+1 end
local function J(j)local o=bZ.raw(j);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(j)local o=bZ.raw(j);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aB(j)local o=bZ.raw(j);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function dc(j)local C,m=bZ.xy(j);return m<bZ.h//3 and 1 or 2 end
local function DO()return false end
local cP,pT=bZ.side,bZ.ekey
local Bh,pc=560,56
local eQ=Bh zZz.eQ1=eQ;
local function rg(t,ao)local C,bH=t:polyline(ao)if bH=='limit_exceeded'then error(bH,0)end
end
local function np(ao,t)if#ao<4 then return end
if t then return rg(t,ao)end
zZz.fs0=zZz.fs0+1
Z[#Z+1]=a.Iso.pack(ao)end
local function dK(h,m,r,c)zZz.fs0=zZz.fs0+1;db.ink(h,m,r,c)end
local function wF(bj,aE,cW,cX)if bj>=0 and cW>=0 and bj<=479 and cW<=479 and aE>=iz and cX>=iz and aE<=i6 and cX<=i6 then
return aV(bj+0.5),aV(aE+0.5),aV(cW+0.5),aV(cX+0.5)
end
local hH,iV,b3,b7=0,1,cW-bj,cX-aE
for n=1,4 do
local g=n==1 and-b3 or n==2 and b3 or n==3 and-b7 or b7
local p=n==1 and bj or n==2 and 479-bj or n==3 and aE-iz or i6-aE
if g==0 then if p<0 then return nil end
else
local l=p/g
if g<0 then if l>iV then return nil elseif l>hH then hH=l end
else if l<hH then return nil elseif l<iV then iV=l end end
end
end
return aS(bj+hH*b3),aS(aE+hH*b7),aS(bj+iV*b3),aS(aE+iV*b7)end
local function bY(ao,t)for j=2,#ao,2 do
if ao[j]<iz or ao[j]>i6 or ao[j-1]<0 or ao[j-1]>479 then
local dm={}for B=1,#ao-3,2 do
local h,m,aC,y=wF(ao[B],ao[B+1],ao[B+2],ao[B+3])
if h then
if#dm==0 or h~=dm[#dm-1]or m~=dm[#dm]then
np(dm,t)dm={h,m}end
dm[#dm+1],dm[#dm+2]=aC,y
end
end
np(dm,t)return
end
end
np(ao,t)end
local function k1()return{id={},pos={},head={},dest={},prev={}}end
local function g0(c7,i,e)
local f=#c7.dest+1
c7.dest[f],c7.prev[f],c7.head[i]=e,c7.head[i],f
end
local function At(c7,h,m)local I=h*1024+m
local y=c7.id[I]if not y then y=#c7.pos+1;c7.id[I],c7.pos[y],c7.head[y]=y,I,0 end
return y
end
local function hh(c7,bj,aE,cW,cX)
bj,aE,cW,cX=wF(bj,aE,cW,cX)if not bj or(bj==cW and aE==cX)then return end
local i,e=At(c7,bj,aE),At(c7,cW,cX)local f=c7.head[i]while f~=0 do
if c7.dest[f]==e then return end
f=c7.prev[f]end
g0(c7,i,e);g0(c7,e,i)end
local function yP(c7,ao)for f=1,#ao-3,2 do hh(c7,ao[f],ao[f+1],ao[f+2],ao[f+3])end end
local function kN(c7)local F,dx,j3,ef={},c7.head,c7.dest,c7.prev
local function cB(y)if#F>=pc*2 then
local h,m=F[#F-1],F[#F]np(F);F={h,m}end
local AK=c7.pos[y]F[#F+1]=AK//1024;F[#F+1]=AK%1024
end
local function d3(y)
local f=dx[y]if f==0 then return end
local r=j3[f]dx[y]=ef[f]local av=dx[r]f=av
while j3[f]~=y do f=ef[f]end
j3[f],dx[r]=j3[av],ef[av]return r
end
local function o0(n)local q={n}F={};cB(n)while#q>0 do
local y=q[#q]local r=d3(y)
if r then q[#q+1]=r;cB(r)else
local f=#q-1
while f>0 and dx[q[f]]==0 do f=f-1 end
if f==0 then break end
if#q-f<=24 then for B=#q-1,f,-1 do cB(q[B])end
else np(F);F={};cB(q[f])end
for B=#q,f+1,-1 do q[B]=nil end
end
end
np(F);F={}end
for y=1,#c7.pos do if dx[y]~=0 and ef[dx[y]]==0 then o0(y)end end
for y=1,#c7.pos do while dx[y]~=0 do o0(y)end end
end
local function oz()return{id={},x={},y={},nb={},n=0}end
local function y9(l,h,m)h,m=aS(h),aS(m)local I=(h+2048)*8192+m+2048
local y=l.id[I]if not y then y=l.n+1;l.n=y;l.id[I]=y;l.x[y],l.y[y],l.nb[y]=h,m,{}end
return y
end
local function qN(l,bj,aE,cW,cX)local i,e=y9(l,bj,aE),y9(l,cW,cX)if i==e then return end
local f3=l.nb[i]for f=1,#f3 do if f3[f]==e then return end end
f3[#f3+1]=e;l.nb[e][#l.nb[e]+1]=i
end
local function qU(l,cB,uZ,gP)gP=gP or 3
for y=1,l.n do
local bX,h,m=l.nb[y],l.x[y],l.y[y]if#bX==2 then
local b6,ch=(h+l.x[bX[1]])/2,(m+l.y[bX[1]])/2
local ba,a8=(h+l.x[bX[2]])/2,(m+l.y[bX[2]])/2
local h7,g9=b6,ch
for f=1,gP do
local b=f/gP
local cC=(1-b)*(1-b)*b6+2*b*(1-b)*h+b*b*ba
local bF=(1-b)*(1-b)*ch+2*b*(1-b)*m+b*b*a8
if f<gP and uZ>0 then
local c=(h*31+m*17+f*53)%7-3
cC,bF=cC+c*uZ/3,bF+((c*5)%7-3)*uZ/3
end
cB(h7,g9,cC,bF);h7,g9=cC,bF
end
else
for f=1,#bX do cB((h+l.x[bX[f]])/2,(m+l.y[bX[f]])/2,h,m)end
end
end
end
local pw=zCc(6173);
local function Dk(ao,h,m,c)local r=aS(c*0.42)
local k=#ao
local function g(i,e)ao[k+1],ao[k+2]=i,e;k=k+2 end
g(h-r,m-3);g(h-aS(r*0.35),m-3-aV(c/3));g(h-aS(r*0.72),m-3-aV(c/3))g(h-aS(r*0.2),m-3-aV(c*0.66));g(h-aS(r*0.45),m-3-aV(c*0.66));g(h,m-3-c)local b9=false
for bf=2,c,2 do
local bJ=bf<=c/3 and bf/(c/3)*0.45 or bf<=c*0.67 and 0.2+(bf-c/3)/(c/3)*0.52 or 0.35+(bf-c*0.67)/(c/3)*0.65
local i,e=h,h+aS(r*bJ)if b9 then i,e=e,i end
b9=not b9
g(i,m-3-c+bf);g(e,m-3-c+bf)end
g(h,m-3);g(h,m)end
local function EJ(ao,h,m,n)local k=#ao
local function g(i,e)ao[k+1],ao[k+2]=h+aS(i*n),m+aS(e*n);k=k+2 end
g(-1,0);g(-1,-5);g(-5,-5);g(-7,-8);g(-5,-11);g(-5,-14);g(-1,-16);g(3,-15);g(6,-12);g(7,-8);g(5,-5);g(1,-5)
g(5,-6);g(6,-8);g(1,-7);g(6,-10);g(5,-12);g(1,-10);g(1,0)end
local le zZz.le2=le;
local function bh(h,m,c,EI,DS)if EI then EJ(zZz.le2,h,m,c/15)else Dk(zZz.le2,h,m,c)end
if not DS then
bY(zZz.le2)for j=#zZz.le2,1,-1 do zZz.le2[j]=nil end
end
end
local function nv(R)
local tu=false
for f,b in ipairs(R)do
local k=R[f+1]tu=not tu and k and not(b[4]and k[4])and vZ(k[1]-b[1])<=24 and vZ(k[2]-b[2])<=5
bh(b[1],b[2],b[3],b[4],tu)end
end
local kb=zCc(2819);
local function ad(h,m,ao)local F={}for f=1,#ao,2 do F[f]=h+ao[f];F[f+1]=m+ao[f+1]end
bY(F)end
local jm=zCc(2820);
local di={}di.house=zCc(2821);
local BO=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function GB(t,v,h,m)local function hb(e)return e-(e>92 and 41 or 40)end
for f=1,#v[4],4 do
local g,p,r,c=v[4]:byte(f,f+3)local P=h+hb(g)-v[1]local l=L(480,P+hb(r));P=N(0,P)if l>P then qP(P,m+hb(p)-v[2],l-P,hb(c),0,t)end
end
for r in v[3]:gmatch('%S+')do
local b={r:byte(1,-1)}for f=1,#b,2 do b[f],b[f+1]=V(hb(b[f])-v[1]+h,0,479),hb(b[f+1])-v[2]+m end
bY(b,t)end
end
local function of(h,m)if m>=iz+5 and m<=i6-2 then
Z[#Z+1]=h*1024+m
zZz.fs0=zZz.fs0+1
end
end
local function CZ(t,iR)local h,m=iR//1024,iR%1024
local fz=h%4-2
rg(t,{h-5,m-3,h-2,m+2,h-2+fz,m-5,h,m+2,h+2+fz,m-4,h+2,m+2,h+5,m-3})end
local C0=zCc(2822);
local xF=zCc(2823);
local function lR(ao,D)local F={}for f=1,#ao do
local i,e=ao[N(1,f-1)],ao[L(#ao,f+1)]local oX,oY=e[1]-i[1],e[2]-i[2]local d_=N(0.1,(oX*oX+oY*oY)^0.5)F[#F+1]=ao[f][1]-oY/d_*D;F[#F+1]=ao[f][2]+oX/d_*D
end
return F
end
local GD=zCc(6174);
local Bs=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function O.pic(t,ah,h,m)local v=Bs:get(ah)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local nq=r:byte(1)local b={r:byte(nq<40 and 2 or 1,-1)}for p=1,#b,2 do
local i,e=b[p],b[p+1]b[p],b[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if nq<40 then t:polygon(b,nq==33 and nE or mv)else t:polyline(b)end
end
end
local function GA(b,j,nZ)local bE,l=w.pop(b),fd(j,77,6)local yM=w.count(b,'factory')+w.count(b,'plant')+w.count(b,'mine')>0
if not nZ then return bE>=1500 and't'..(l%2+1)or'v'..(l%3+1)end
if bE<200 then return'v'..(l%3+1)end
if bE<1200 then return yM and't3'or't'..(l%2+1)end
if b.id==1 then return'c4'end
return yM and l>2 and'c3'or'c'..(l%2+1)end
local function yd(h,m)Z[#Z+1]={h-14,V(m-27,iz,i6-29),29,30,4}zZz.fs0=zZz.fs0+5
end
local function C2(t,g)
local h,m=g[1]+14,g[2]+12
t:circle(h,m,12,mv)t:circle(h,m,10,nE)t:polygon({h-8,m+5,h+8,m+5,h,m+17},nE)t:circle(h,m-3,3,mv)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},mv)end
local function Aa(ht,ah)local v=ht[ah]if not v then
v=BO:get(ah,true)local k=#v[4]//4+1
for C in v[3]:gmatch(' ')do k=k+1 end
v={v,k}ht[ah]=v
end
return v
end
local function Ab(b,j,fz,ki)local nZ=b.cells[1]==j
if fz==0 or fz==1 and nZ or j==ki then return GA(b,j,nZ)end
return nZ and'mc'or'mt'
end
local function C4(h,m,ht,ah)local v=Aa(ht,ah)Z[#Z+1]={h,m,v[1],0,5}zZz.fs0=zZz.fs0+v[2]end
local d7 zZz.d73=d7;
local C_=zCc(2824);
local function qz(j,dh,dp)local i,e=bZ.xy(j)return 10.001+(i+0.25+e%2*0.5)*dh,110.001+(e+0.5)*dp
end
local C1=zCc(2825);
local AU=2400
local function um(t,R,m4,aW,l8)local x=a.U.font
for f=aW or 1,l8 or#R do
local g=R[f]if type(g)=='number'then CZ(t,g);goto next end
if type(g)=='string'then
rg(t,(a.Iso.unpack(g)))goto next
end
do
local l=g[5]if m4 and(l==4 or l==2)then m4[#m4+1]=g
elseif l==5 then GB(t,g[3],g[1],g[2])elseif l==4 then C2(t,g)
elseif not l then rg(t,g)elseif l==0 then t:rect(g[1],g[2],g[3],g[4],mv)elseif l==1 then t:rect(g[1],g[2],g[3],g[4],nE)elseif l==3 then t:rect(g[1],g[2],g[3],g[4])else t:text(g[1],g[2],g[3],{font=x(g[4])})end
end::next::end
end
local mV zZz.mV4=mV;
O.quick=false
O.on={true,true,true,true}local function jG()local dQ=0
for f=1,4 do if not O.on[f]then dQ=dQ|(1<<(f-1))end end
return dQ
end
local zp=zCc(4415);
function O.toggle(f)O.on[f]=not O.on[f]zp()
end
a.on('load',zCc(6175))a.on('begin',zp)local function h3()local q=a.st
O.center=O.center or q.towns[q.hero.town].cells[1]O.pin=O.pin or q.towns[q.hero.town].cells[1]
local l_=a.Raster.able()and not O.quick
return table.concat({l_ and'r'or zZz.eQ1,jG(),O.big and 1 or 0,O.center,O.big and O.sel or 0,O.pin,O.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':'),l_
end
local cb
local function fh()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e,20000)end end
local function dW(I,l_)if O.rec then O.forget();a.collect()end
Z,zZz.fs0,cf={},0,a.st.seed
fh()local cI=zZz.eQ1
if l_ then zZz.eQ1=AU end
local aa,bH=pcall(function()if O.big then C1(O.sel,O.pin,O.trace)else C_(O.center,O.sel,O.pin,O.trace)end
end)zZz.eQ1=cI
if not aa then error(bH,0)end
O.rec,O.cells=Z,zZz.d73
Z,zZz.d73={},nil
a.collect()if l_ then cb={I}else zZz.mV4=I end
end
local function nV()fh()local k=#O.rec
if not cb[2]then
cb[2],cb[3]=a.Raster.new(i6-iz+1,iz),{}um(cb[2],O.rec,cb[3],1,k//2)
else
um(cb[2],O.rec,cb[3],k//2+1,k)O.rec,cb[4]=cb[3],true
end
a.collect()end
local function ic()fh()local wl=a.Raster.bmp(cb[2])local I=cb[1]cb=nil
a.collect()O.img=a.Raster.decode(wl)wl=nil
if O.img then zZz.mV4=I;return end
O.forget()end
function O.next()local q=a.st
if not(q and q.hero)then return end
local I,l_=h3()if I==zZz.mV4 then return end
if cb and cb[1]==I then return cb[4]and ic or nV end
cb=nil
return function()dW(I,l_)end
end
function O.ready()
for C=1,5 do local x=O.next();if not x then return end;x()end
end
function O.forget()zZz.le2,cb=nil,nil
zZz.mV4,O.rec,O.cells,O.img,Z,zZz.d73=nil,nil,nil,nil,nil,nil
end
local function FM(t)if O.big or not O.sel then return end
for C,o in ipairs(O.cells or{})do
if o[3]==O.sel then
local h,m=o[1],o[2]for Fk=94,84,-5 do
local p,ao=Fk/100,{}for v=1,7 do local u=(v-1)%6+1;ao[#ao+1]=V(aS(h+kB[u]*p),0,479);ao[#ao+1]=aS(m+kC[u]*p)end
bY(ao,t)end
return
end
end
end
local function qD(t)O.ready()if O.img then t:image(O.img,0,iz)end
um(t,O.rec)FM(t)end
local qQ=false
O.limits=0
O.budget=zCc(6176);
function O.draw(t)local aa,bH=pcall(qD,t)if aa then qQ=false;return end
if bH=='limit_exceeded'then
O.limits=O.limits+1
local cg=zZz.eQ1
zZz.eQ1=N(200,zZz.eQ1*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..cg..' -> '..zZz.eQ1)end
if zZz.eQ1<cg then a.U.redraw()end
return
end
local Gl=O.rec~=nil
O.forget()a.collect()local EW=type(bH)=='string'and(bH:find('not enough memory',1,true)or bH:find('out of memory',1,true))
if qQ or not EW then qQ=false;error(bH,0)end
if Gl then qQ=true;a.U.redraw()else qD(t)end
end
O.hexAt=zCc(2826);
O.swipe=zCc(6177);
O.move=zCc(6178);

Sim.coldEnv[2835]=function()return Aa,Ab,Bj,C0,C4,DO,G,GD,J,L,N,O,V,a,aB,aS,aU,aV,ad,bY,bZ,bh,cP,dK,db,dc,di,fd,hh,i6,iz,jm,k1,kB,kC,kN,kb,lR,nv,of,oz,pT,pc,pw,qN,qU,qz,w,xF,yP,yd,zZz end
Sim.coldEnv[4371]=function()return a,jG end
Sim.coldEnv[6163]=function()return O,V,aS,bY,bZ,pc,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local a7={}a.Raster=a7
local J,gV=480,15
local lo=1<<31
local mj='>'..string.rep('I4',gV)local rO=0xFFFFFFFF
function a7.able()return ctx and ctx.image and ctx.image.decode and not a7.broken and true or false
end
a7.new=zCc(2827);
local function h5(y)return string.char(y&255,(y>>8)&255,(y>>16)&255,(y>>24)&255)end
local function xZ(y)return string.char(y&255,(y>>8)&255)end
function a7.bmp(o)
local dQ,c=o.bits,o.h
local ca,uO,E4={},table.unpack,string.pack
for m=c-1,0,-1 do
local i=m*gV+1
if rO~=-1 then for j=i,i+gV-1 do dQ[j]=dQ[j]&rO end end
ca[#ca+1]=E4(mj,uO(dQ,i,i+gV-1))end
a.room()local hW=table.concat(ca)
ca=nil
local dx=14+40+8
return'BM'..h5(dx+#hW)..h5(0)..h5(dx)..h5(40)..h5(J)..h5(c)..xZ(1)..xZ(1)..h5(0)..h5(#hW)..h5(2835)..h5(2835)..h5(2)..h5(2)..'\255\255\255\0'..'\0\0\0\0'..hW
end
function a7.decode(n)
local aa,to=pcall(function()return ctx.image:decode(n)end)if aa and to then return to end
a7.broken=true
if a.Log and a.Log.note then a.Log.note('map: no picture from ctx.image:decode: '..tostring(to))end
end

Sim.coldEnv[2836]=function()return J,gV,lo,rO end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,J,w,E,T,s,_=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local as=s.screens
local function lb(i,j,h,aG,al)local F={}aG=aG or i.mins
al=al or T.costOf(i,E.town(),j or 0)if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if aG>0 then F[#F+1]=a.span(aG)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function eF(i,j,h,aU,eY,et)if type(i)=='string'then i=T.by[i]end
local aj=T.can(i,j,h)local function dm()local aa=T.run(i,j,h)
if aa and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif aa then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif et then et()end
end
end
local dk=i.sure and function()s.ask(a.T(i.name)..'?',eY or lb(i,j,h)or'',d(-787),dm)end or dm
return{'b',aU or a.T(i.name),dk,eY or lb(i,j,h),aj}end
s.action=eF
s.moneyRow=zCc(3332);
local yw=zCc(5408);
local DZ=zCc(3380);
local ic=zCc(5451);
as.start=zCc(5452)
as.gen=zCc(3864)
as.cat=zCc(3381)
as.ask=zCc(3125)
as.home=zCc(4121)
local O,di=a.Map,a.TownArt
local rN={s={'0D0','0D0'},l={'0D1','0D1'},p={'0D2','0D2'},a={'0D3','0D3'},f={'0D4','0D4'},h={'0D5','0D5'},H={'0D6','0D6'},m={'0D7','0D7'}}local function hT(t,m,c)s.round(8,m,464,c,10,2)end
local function aM(t,h,m,r,c,aU,a3,g5)s.btn(h,m,r,c,aU,a3,g5)end
as.layers=zCc(4413)
s.mapAt=zCc(6179);
as.spots=zCc(5449)
as.map=zCc(2828)
local dU,hL,qJ zZz.hL0=hL;zZz.qJ1=qJ;zZz.dU2=dU;
local function zg()zZz.dU2,zZz.hL0,zZz.qJ1=nil,1,nil end
a.on('begin',zg)a.on('load',zg)local function zR(b)if zZz.qJ1~=b.id or not b.cells[zZz.hL0]then zZz.dU2,zZz.hL0,zZz.qJ1=nil,1,b.id end
end
s.openWard=zCc(2829);
local Bm={townhall=1,station=1,hospital=1,market=1,church=1}local AQ={[0]={'0DU','0DU'},{'0DV','0DV'},{'0DW','0DW'},{'0DW','0DW'},{'0DX','0DX'},{'0DX','0DX'},
{'0DY','0DY'},{'0DY','0DY'},{'0DZ','0DZ'},{'0DZ','0DZ'},{'0Da','0Da'}}local sz=zCc(5409);
local By=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local FH=zCc(5440);
local yN=zCc(5410);
as.place=zCc(2830)
s.heavy.map=function()local b_=a.Raster.able()and O.next()if b_ then return b_,d(-928)end
end
s.heavy.place=function()local b=E.town()zR(b)if di.stale(b,zZz.hL0)then return function()di.ready(b,zZz.hL0)end,d(-929)end
end
local sI=zCc(5411);
as.spot=zCc(5412)
local vd={{'home',{'0ER','0ER'}},{'prod',{'0Ep','0Ep'}},{'trade',{'043','043'}},{'fun',{'0Eq','0Eq'}},{'care',{'0Er','0Er'}},{'civic',{'0Es','0Es'}},{'idle',{'0Et','0Et'}},{'land',{'0Eu','0Eu'}}}
local function wA(b,j)local f,g=w.at(b,j)if not f then return'land'end
if w.stageOf(g)==2 then return'idle'end
return f.cat
end
as.city=zCc(3386)
as.list=zCc(4419)
local lF=1
a.on('begin',function()lF=1 end)a.on('load',function()lF=1 end)as.hero=function()local q,c,b=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(c)..', '..E.age(),24)local oQ=not c.home and d(-964)or c.home.town~=c.town and d(-965)
or c.home.own and d(-966)or c.home.kin and d(-967)or c.home.flat and d(-968)or d(-969)if c.job then oQ=oQ..' · '..a.money(a.Work.weekPay(c,c.job))..d(-970)
elseif c.mayor and q.civ and q.civ.of then oQ=oQ..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-970)end
s.text(h,m+38,s.wrap(oQ,18,380)[1]or'',18)if c.look and a.Face then
a.Face.draw(t,404,m-2,0.62,c.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local c_={d(-971),d(-972),d(-973),d(-974)}for f=1,4 do
local ba=8+(f-1)*117
s.btn(ba,m,113,40,c_[f],function()lF=f;s.page=1 end,false,lF==f)
end
end}}if lF==2 then
e[#e+1]={'r',d(-975),a.cap(a.T(af.edu[c.edu+1]))}e[#e+1]={'bar',d(-976),c.skill}e[#e+1]={'gap',8}for j=1,6 do
e[#e+1]={'bar',a.T(E.STATS[j][1]),(c.stats and c.stats[j]or 4)*10,c.stats and c.stats[j]or 4}
e[#e+1]={'s',a.T(E.STATS[j][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-977),s.link('rpg')}e[#e+1]={'b',d(-978),s.link('face')}return e
elseif lF==3 and as.family then
local x=as.family()for f=2,#x do e[#e+1]=x[f]end
return e
elseif lF==4 then
local x=as.fate()e[#e+1]={'b',d(-979),s.link('deeds')}for f=3,#x do e[#e+1]=x[f]end
if#x<3 then e[#e+1]={'t',d(-980)}end
return e
end
a.Dashboard.rows(e,c,b)return e
end
local AR={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local rE={{'0FL','0FL'},{'0FM','0FM'},{'0FN','0FN'},{'0FO','0FO'},{'0FP','0FP'}}
as.deals=function(cw)local e={{'h',d(-770)}}local mN={{'g',{d(-919),s.link('work')}},{'g',{d(-805),s.link('home')},{d(-986),s.link('people')}},{'g'},{'g',{d(-950),s.link('city')}},{'g'}}
for C,o in ipairs(T.CATS)do local t=mN[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for C,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=mN[AR[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cs=type(cw)=='number'and mN[cw]
if cs then e[1]={'h',a.T(rE[cw])};e[#e+1]=cs
else
e[#e+1]={'s',a.T(rE[1])};e[#e+1]=mN[1]local aJ={'g'}for k=2,#mN do if#mN[k]>1 then aJ[#aJ+1]={a.T(rE[k]),function()s.go('deals',k)end}end end
e[#e+1]={'s',d(-987)};e[#e+1]=aJ
end
local c=a.st.hero
local bx=E.rumour(E.town())if not cw and not E.post(c)and bx then e[#e+1]={'s',a.F(d(-988),w.name(bx))}end
return e
end
as.dead=zCc(6180)
as.flat=zCc(3842)

Sim.coldEnv[2837]=function()return Bm,E,J,O,a,aM,d,di,hT,rN,s,w,yN,zR,zZz end
Sim.coldEnv[3093]=function()return a,d,s end
Sim.coldEnv[3349]=function()return DZ,E,J,T,a,d,eF,s,vd,w,wA end
Sim.coldEnv[3861]=function()return T,a,d,s,w end
Sim.coldEnv[4117]=function()return E,T,_,a,af,as,d,eF,s,w end
Sim.coldEnv[4373]=function()return E,O,a,d,s,vd,w,wA end
Sim.coldEnv[5397]=function()return AQ,By,E,FH,T,_,a,af,as,d,eF,ic,s,sI,sz,w,yN,yw end
Sim.coldEnv[6165]=function()return E,O,a,af,d,s,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,dr,_=a.L,a.U,a.Hero,a.Face,a.People
local as=s.screens
local V=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for C,k in ipairs{'creator','letter','face','world','code','origin'}do s.bare[k]=true;s.plain[k]=true end
local t zZz.t0=t;
local function dx(n)s.bold(16,12,n,24);zZz.t0:line(0,50,480,50);zZz.t0:line(0,51,480,51)end
local function ce(h,m,r,c,aU,a3,g5)s.btn(h,m,r-2,c-3,aU,a3,g5)end
local hT=zCc(3612);
local function bc(a3)return{{'img',10,function(nV)zZz.t0=nV;a3()end}}end
local function is(h,m,r,c,bi,a3)s.round(h,m,r-2,c-3);s.foot(h,m,r-2,c-3);s.chevron(h+r//2,m+c//2-1,bi);s.hit(h,m,r,c,a3)end
local function iT(...)s.scale(...)end
local zj=zCc(3619);
U.reroll=zCc(6181);
local c6=zCc(3620);
local dq=zCc(3621);
a.years=dq
as.creator=zCc(3622)
as.letter=zCc(4418)
as.face=zCc(3647)
local AZ={
{1925,{'0G1','0G1'}},{1945,{'0G2','0G2'}},{1970,{'0G3','0G3'}},
{9999,{'0G4','0G4'}},}local kx,ml=1900,1960
local rz={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local F6=zCc(5920);
as.world=zCc(5921)
as.code=zCc(3613)

Sim.coldEnv[3606]=function()return E,U,V,a,bc,c6,ce,d,dq,dr,dx,hT,is,s,zj,zZz end
Sim.coldEnv[4374]=function()return U,bc,ce,d,dx,hT,s end
Sim.coldEnv[5910]=function()return AZ,F6,U,V,a,bc,ce,d,dx,hT,iT,kx,ml,rz,s,zZz end
Sim.coldEnv[6166]=function()return E,U,dr,zj end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s=a.L,a.U
local as=s.screens
local am={defs={}}a.Scene=am
function am.def(z,v)if am.defs[z]then error('duplicate id '..z)end am.defs[z]=v end
local l9=zCc(4896);
function am.push(z,i)local q=a.st
if not am.defs[z]or not q or not q.hero or q.hero.dead then return false end
if z=='incident'and a.Plan.running and i and i.id and(i.id<=60 or i.id>=221 and i.id<=240)and not a.Incidents.deck:get(i.id)[5]then
local l=a.Plan.running
l.minor=(l.minor or 0)+1
return true
end
q.scenes=q.scenes or{}if#q.scenes>=6 then return false end
q.scenes[#q.scenes+1]={id=z,a=i or{}}return true
end
function am.waiting()local p=a.st and a.st.scenes;return p and#p or 0 end
function am.tick()local q=a.st
local p=q and q.scenes
if not p or not p[1]or not q.hero or q.hero.dead then return end
while p[1]and not am.defs[p[1].id]do table.remove(p,1)end
local av=s.stack[#s.stack]if p[1]and av and not s.bare[av[1]]and av[1]~='scene'and av[1]~='story'then s.go('scene')end
end
local bN=zCc(4920);
as.scene=zCc(4897)

Sim.coldEnv[4887]=function()return a,am,bN,d,l9,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,w,J,af=a.L,a.U,a.Hero,a.Town,a.W,a.K
local as=s.screens
local N,L,V=math.max,math.min,a.clamp
local cv={}a.Story=cv
local Q=40
cv.RATE=Q
local function G(y)return y and d(y[1],y[2])or''end
local function W()return a.st.hero end
local d9=zCc(6182);
local mT=zCc(6183);
local vB={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local g=setmetatable({},{__index=zCc(6184),__newindex=zCc(6185)})cv.alone=zCc(6186);
cv.homeless=zCc(6187);
local function ad(a5)return W().town==a5 end
local aA=zCc(6188);
local te=zCc(6189);
local lS=zCc(6190);
local nl=zCc(6191);
local function fI(C,n,dN)return nl(n)>=dN*6 end
cv.shift=zCc(6192);
cv.court=zCc(6193);
a.on('night',function()
local n=a.st.story
if n and n.ch==2 and not n.pend and(n.id=='rebuild'or n.id=='exile')and ad(n.home or n.cid)and not a.st.way then
n.localDays=(n.localDays or 0)+1
end
end)local function cF(C,k)d9({mood=k})end
local function bw(a5,k)d9({fame=k},a5)end
local pY=zCc(6194);
local CS=zCc(6195);
local ju=zCc(6196);
local eu=zCc(6197);
local DW=zCc(6198);
local function aO(cL,du,dz)a.news({du,dz},0)end
local uk=zCc(6199);
local function f6(k)d9({skill=(k+1)//2})end
local y6=zCc(6200);
local Au=zCc(6201);
local function un()return 1 end
local Ff=zCc(6202);
local Eu=zCc(6203);
local jP={{id='plain',story='letter',t={'0GY','0GY'},d={'0GZ','0GZ'}},
{id='village',story='road',native=true,pick=Au,t={'0Ga','0Ga'},d={'0Gb','0Gb'},go=zCc(6204)},{id='ruins',story='rebuild',native=true,pick=Ff,t={'0Gc','0Gc'},
d={'0Gd','0Gd'},go=zCc(6205)},{id='lame',story='own_way',pick=un,t={'0Ge','0Ge'},
d={'0Gf','0Gf'},go=zCc(6206)},{id='face',story='own_way',pick=un,t={'0Gg','0Gg'},
d={'0Gh','0Gh'},go=zCc(6207)},{id='lungs',story='own_way',pick=Eu,t={'0Gi','0Gi'},
d={'0Gj','0Gj'},go=zCc(6208)},{id='deaf',story='own_way',native=true,t={'0Gk','0Gk'},d={'0Gl','0Gl'},
go=zCc(6209)},{id='debt',story='debt',native=true,t={'0Gn','0Gn'},d={'0Go','0Go'},
go=function(g,a5)g.cash=24
g.debt=180
end},{id='prison',story='second',t={'0Gp','0Gp'},d={'0Gq','0Gq'},go=zCc(6210)},{id='heir',story='house',t={'0Gs','0Gs'},d={'0Gt','0Gt'},
go=zCc(6211)},{id='refugee',story='stranger',foreign=true,t={'0Gu','0Gu'},d={'0Gv','0Gv'},go=zCc(6212)},{id='orphan',story='sibling',t={'0Gw','0Gw'},d={'0Gx','0Gx'},go=zCc(6213)},
{id='soldier',story='comrade',t={'0Gy','0Gy'},d={'0Gz','0Gz'},go=zCc(6214)},{id='sailor',story='shore',t={'0G+','0G+'},d={'0G-','0G-'},
go=zCc(6215)},{id='outcast',story='will',native=true,pick=un,t={'0H1','0H1'},
d={'0H2','0H2'},go=zCc(6216)},{id='artist',story='canvas',t={'0H3','0H3'},
d={'0H4','0H4'},go=zCc(6217)},{id='exile',story='exile',foreign=true,t={'0H5','0H5'},
d={'0H6','0H6'},go=zCc(6218)},
{id='farmer',story='land',native=true,pick=Au,t={'0H7','0H7'},d={'0H8','0H8'},go=zCc(6219)},}cv.ORIGINS=jP
local jS={lame={{'0H9','0H9'},{'0HA','0HA'}},
scar={{'0HB','0HB'},{'0HC','0HC'}},lungs={{'0Gi','0Gi'},{'0HD','0HD'}},
deaf={{'0Gk','0Gk'},{'0HE','0HE'}},shell={{'0HF','0HF'},{'0HG','0HG'}},
record={{'0HH','0HH'},{'0HI','0HI'}},foreign={{'0HJ','0HJ'},{'0HK','0HK'}},
}cv.TRAITS=jS
local jO={{{'0GW','0GW'}}}local vJ={letter=zCc(6220),road=zCc(6221),rebuild=zCc(6222),own_way=zCc(6223),
debt=zCc(6224),
comrade=zCc(6225),
shore=zCc(6226),
will=zCc(6227),
canvas=zCc(6228),exile=zCc(6229),land=zCc(6230),
legacy=zCc(6231),
second=zCc(6232),
house=zCc(6233),
stranger=zCc(6234),sibling=zCc(6235),
}local v0,v1 zZz.v10=v1;zZz.v01=v0;
local zP=zCc(6236);
local function cp(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
cv.sums=cp
local cZ=zCc(6237);
function cv.def()local n=a.st.story;return n and zP(n.id)end
function cv.chapter()local v=cv.def();return v and v[a.st.story.ch]end
function cv.originTitle()local D=jP[a.st.hero.origin or 0];return D and G(D.t)end
cv.start=zCc(6238);
function cv.check()local n,c=a.st and a.st.story,a.st and a.st.hero
if not n or not c or c.dead or n.ended or n.off or n.pend then return false end
local o=cv.chapter()if not o or not o.done or not o.done(g,n)then return false end
n.ch=n.ch+1;n.pend=true
return true
end
function cv.tick()local n=a.st and a.st.story
if not n or not a.st.hero or a.st.hero.dead then return end
cv.check()local av=s.stack[#s.stack]if n.pend and not n.off and av and not s.bare[av[1]]and av[1]~='story'then s.go('story')end
end
cv.choose=zCc(6239);
cv.aimText=zCc(5645);
cv.traitLines=zCc(3651);
cv.pickTown=zCc(6240);
cv.begin=zCc(6241);
cv.repay=zCc(6242);
local U=a.Create
s.bare.origin,s.plain.origin=true,true
as.origin=zCc(4623)
as.story=zCc(5646)
as.fate=zCc(3841)

Sim.coldEnv[3608]=function()return G,a,d,jS end
Sim.coldEnv[3864]=function()return G,L,Q,W,a,cZ,cp,cv,d,s end
Sim.coldEnv[4632]=function()return G,L,U,V,a,cp,d,jP,s end
Sim.coldEnv[5656]=function()return G,Q,W,a,cZ,cp,cv,d,nl,s end
Sim.coldEnv[6168]=function()return CS,DW,E,G,J,L,N,Q,V,W,a,aA,aO,ad,af,bw,cF,cp,cv,d,d9,eu,f6,fI,g,jO,jP,ju,lS,mT,pY,te,uk,vB,vJ,w,y6,zP,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,w,E,T,s,ap,am=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local as=s.screens
local aV,L,N,V=math.floor,math.min,math.max,a.clamp
local Q=40
local aP={}a.House=aP
local cp=zCc(6243);
local vE={{'b',{'0Kw','0Kw'},14,{'0Kx','0Kx'}},{'k',{'0Ky','0Ky'},20,{'0Kz','0Kz'}},
{'l',{'0K+','0K+'},18,{'0K-','0K-'}},{'o',{'00j','00j'},28,{'0L0','0L0'}},{'w',{'00T','00T'},48,{'0L1','0L1'}},
{'n',{'0L2','0L2'},30,{'0L3','0L3'}},{'g',{'0L4','0L4'},30,{'0L5','0L5'}},{'f',{'0L6','0L6'},36,{'0L7','0L7'}},
{'r',{'0L8','0L8'},26,{'0L9','0L9'}},{'d',{'0LA','0LA'},34,{'0LB','0LB'}},
{'s',{'0LC','0LC'},70,{'0LD','0LD'},true},{'p',{'0LE','0LE'},95,{'0LF','0LF'},true},
{'a',{'00e','00e'},36,{'0LG','0LG'},true,nil,true},{'c',{'0LH','0LH'},55,{'0LI','0LI'},true,1905,true},
}local iw={}for C,v in ipairs(vE)do iw[v[1]]=v end
local vR={{'s',{'0LJ','0LJ'},24,{'0LK','0LK'},nil,{'0LL','0LL'}},{'o',{'0LM','0LM'},30,{'0LN','0LN'},nil,{'0LO','0LO'}},
{'f',{'0LP','0LP'},22,{'0LQ','0LQ'},nil,{'0LR','0LR'}},{'y',{'0LS','0LS'},18,{'0LT','0LT'},1925,{'0LU','0LU'}},
}local vD={{'0LV','0LV'},{'0LW','0LW'},{'0LX','0LX'}}local pi={0,60,210}local kA={}for C,aC in ipairs(vR)do kA[aC[1]]=aC end
local Bi,rQ,rP=12,5,5
local iv=a.data(204,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local vX=a.data(248,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local pl=a.data(274,4,4,nil)local function h3(b,j)return b.id*1000+j end
local fe=zCc(4146);
local bV=zCc(6244);
local function x2(l)return bV(l,'[rdsp]')end
local ck=zCc(4147);
local ud=zCc(4148);
local Dj=zCc(6245);
local function yY(cy)local v=iw[cy];return v and v[3]*Q or 0 end
local kv,vp=14000,140
local vf={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local function Dl(cy,f)if iw[cy]then return yY(cy)end
local h=cy:find('%u')and vX:get(cy)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cy,f)or 0
end
local d7=zCc(3354);
local sy=zCc(3355);
local vV={}function af.worth(f)local y=vV[f.id]if not y then local R=iv:get(f.id);y=R and d7(R[1],f)+sy(R[1].up)or false;vV[f.id]=y end
return y or nil
end
local vv=setmetatable({},{__mode="k"})function w.loc(b)local Y=a.st and a.st.day or 0
local o=vv[b]if not o or o[1]~=Y then o={Y,a.px(V(70+w.pop(b)//60,70,170)*100)//100};vv[b]=o end
return o[2]end
local function pB(y,b)local P=w.loc(b);return y//100*P+y%100*P//100 end
aP.byLoc=pB
function w.cost(b,f)return pB(af.cost(f),b)end
local Dc=zCc(4135);
aP.drawn=zCc(5413);
local jy=zCc(4136);
local function dA(b,j)local hx=a.st.houses
local Z=hx and hx[h3(b,j)]if Z and Z.k==b.plots[j]&63 then return Z end
end
local jG=zCc(4137);
local h6=zCc(6246);
local hZ=zCc(6247);
aP.ensure=hZ
local q_=zCc(6248);
local dF=zCc(6249);
local la=zCc(6250);
local x3=zCc(6401);
local h1=zCc(6402);
aP.income=h1
local function qc()
local q=a.st
local ac=q and q.hero and q.hero.home
if not(ac and ac.own)then return end
local b=q.towns[ac.town]if not w.isOpen(b,ac.plot)then return end
local f=w.at(b,ac.plot)if not f or f.cap==0 then return end
return jG(b,ac.plot),b,ac.plot
end
local ky={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local vS={stove='s',garden='g',furn='f',power='p',pipes='w'}aP.has=zCc(6403);
local oC,Hd,jJ,uj=w.price,w.fix,w.yield,w.rent
local function uS(b,j)local y=a.st.wall and a.st.wall[h3(b,j)]
return y and y//8==b.plots[j]&63 and y%8 or nil
end
aP.wallOf=uS
function aP.walls()return pl end
aP.setWall=zCc(6404);
w.wear=zCc(6405);
aP.cost=zCc(4867);
aP.plan=zCc(4868);
local function md(b,j)local f=w.at(b,j)
local Z=dA(b,j)local r=uS(b,j)return pB(Z and d7(Z.r,f,r and pl:get(r)[2])+sy(Z.up)or af.cost(f),b)end
w.price=zCc(3118);
w.fix=zCc(4633);
w.yield=zCc(6406);
function w.rent(b,f,j)local y=uj(b,f,j)local Z=j and dA(b,j)if Z and Z.inv>0 then y=y+y*#Z.up*3//100 end
return y
end
local u2=zCc(4149);
local k6=zCc(6407);
local function yB(Z)return fe(Z.r)-x2(Z.r)end
local FV=zCc(6408);
local pE=zCc(6409);
local r2=zCc(6410);
local v3=zCc(6411);
local function tO(b)return w.pop(b)>=600 end
local Am=zCc(6412);
local FU=zCc(6413);
local CH=zCc(6414);
local Db=zCc(6415);
local GM=zCc(6416);
local Ao=zCc(6417);
local function et(z,a3)local i=T.by[z]if not i then return end
local dm=i.run
i.run=function(c,b,j,h)local bn=(z=='sell_home'or z=='move_in')and(z=='sell_home'and c.home.plot or h or(T.ownHome(b)))or h
local F=dm(c,b,j,h)a3(b,bn)return F
end
end
local sm=zCc(6418);
local zF=zCc(6419);
et('buy',sm);et('buy_home',sm);et('move_in',sm)et('sell',zF);et('sell_home',zF)local function b4()local hx,R=a.st.houses,{}if hx then for I in pairs(hx)do R[#R+1]=I end end
table.sort(R)return R
end
local an=zCc(6420);
if am then
am.def('house_lodger',{t={'0Mo','0Mo'},x={'0Mp','0Mp'},
o={{{'0Mq','0Mq'},zCc(6421)},{function()return cp(d(-1462))end,zCc(6422)},{{'0Mu','0Mu'},function()an({mood=-4});return d(-1465)end}}})
end
a.on('week',zCc(2314))a.on('night',function(cM)local c=a.st.hero
if cM~='home'or not c or c.dead then return end
local Z,b=qc()if not Z or b.id~=c.town then return end
local l=Z.r
if bV(l,'b')==0 and c.energy>85 then c.energy=85 end
local da=(bV(l,'l')>0 and 2 or 0)+(ck(Z,'p')and 2 or 0)+(ck(Z,'o')and 1 or 0)+math.min(3,Dj(Z)//2)+(bV(l,'g')>0 and 1 or 0)+(bV(l,'a')>0 and 3 or 0)-(bV(l,'p')>0 and 2 or 0)if da~=0 then E.fx({mood=da})end
if bV(l,'k')>0 then E.fx({food=5})end
if bV(l,'a')>0 or ck(Z,'w')then c.clean=100 end
end)local ae,d0=ap.path,ap.mark
local bm=zCc(4150);
local cu=zCc(4151);
local go=zCc(4152);
local ca=zCc(4355);
local hr=zCc(4153);
local eg=zCc(4154);
local bz=zCc(4155);
local ic=zCc(4356);
local rq=zCc(4156);
local qj=zCc(4157);
local cY=1900 zZz.cY0=cY;
local cc={}cc.b=zCc(4357);
cc.k=zCc(4358);
cc.l=zCc(4359);
cc.o=zCc(4360);
cc.w=zCc(4361);
cc.n=zCc(6423);
cc.g=zCc(6424);
cc.f=zCc(4362);
cc.r=zCc(4363);
cc.d=zCc(4364);
cc.s=zCc(4365);
cc.p=zCc(4366);
cc.a=zCc(4367);
cc.c=zCc(4368);
cc.A=zCc(4369);
cc.T=zCc(4370);
cc.U=zCc(4371);
cc.J=zCc(4372);
cc.H=zCc(4373);
cc.I=zCc(4374);
cc.K=zCc(4375);
cc.N=zCc(4376);
cc.F=zCc(4377);
cc.O=zCc(4378);
cc.V=zCc(4379);
cc.Z=zCc(4380);
cc.B=zCc(4381);
cc.W=zCc(4382);
cc.M=zCc(4383);
cc.Y=zCc(4384);
cc.R=zCc(4385);
cc.X=zCc(4386);
cc.G=zCc(4387);
cc.Q=zCc(4388);
cc.S=zCc(4389);
cc.E=zCc(4390);
cc.L=zCc(4391);
cc.C=zCc(4392);
cc.D=zCc(4393);
cc.P=zCc(4394);
cc.e=zCc(4395);
local c3,ph=430,136
local d6 zZz.d61=d6;
local xX=zCc(4158);
local nf=zCc(4159);
local Dm=zCc(6425);
local ls=zCc(4160);
local oP=zCc(4161);
local w_=zCc(4162);
function aP.forget()zZz.d61=nil end
local nN=zCc(4163);
local function FF(cy)return(nN(cy))end
local zO=zCc(6426);
local AJ=zCc(6427);
local function tl()
local q,a8,gs=a.st,{},{}for C,b in ipairs(q.towns)do
for j=1,#b.plots do
if w.ownerOf(b.plots[j])==2 then
if not a8[b.id]then a8[b.id]={};gs[#gs+1]=b end
local P=a8[b.id];P[#P+1]=j
end
end
end
local ac=q.hero.home
if ac and ac.flat and not a8[ac.town]then a8[ac.town]={};gs[#gs+1]=q.towns[ac.town]end
return a8,gs
end
aP.holdings=tl
as.estates=zCc(3641)
s.dealsMore[#s.dealsMore+1]={{'0NH','0NH'},'estates',function()local C,gs=tl();return#gs>0 end}s.spotMore[#s.spotMore+1]=zCc(5414)
local bq={} zZz.bq2=bq;local dv=zCc(4396);
local cI=zCc(4164);
local bc=zCc(4353);
as.house=zCc(4354)
s.heavy.house=zCc(4138)
a.on('begin',function()zZz.d61=nil;zZz.bq2={}end)a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
local A=a.month()if c.dacha==a.year()and A>=6 and A<=8 then E.fx({mood=5,health=1})end
local x=c.staff
if not(x and(x.c or x.m))then return end
local ac=c.home
local b=ac and q.towns[ac.town]if not b or not ac.own then c.staff=nil;return a.note(d(-1543))end
for f,r in pairs{c=60,m=50}do
if x[f]then
local aA=E.pay(b,1)*r//100
if c.cash<aA then x[f]=nil;a.note(d(-1544))else a.pay('hero',{b.id,'folk'},aA,'staff')end
end
end
end)a.on('night',function()
local c=a.st and a.st.hero
local x=c and c.staff
if not x or c.dead or not c.home or c.town~=c.home.town then return end
if x.c and c.food<75 then E.fx({food=75-c.food,mood=1})end
if x.m then E.fx({clean=100-c.clean,energy=5})end
end)
Sim.coldEnv[2329]=function()return E,L,Q,a,af,b4,bV,ck,dA,dF,h1,h6,hZ,q_,qc,w end
Sim.coldEnv[3097]=function()return md,oC,w end
Sim.coldEnv[3353]=function()return Dl,Q,kA,kv,vf,vp end
Sim.coldEnv[3609]=function()return a,d,hZ,iv,jG,s,tl,w,zO end
Sim.coldEnv[4121]=function()return Dc,Dm,L,N,a,aV,ae,af,ap,bm,c3,cc,ck,cu,d,d0,dA,eg,go,h3,hr,iv,iw,jG,jy,kA,ls,nf,oP,ph,qj,s,tO,vX,w,w_,xX,zZz end
Sim.coldEnv[4377]=function()return AJ,Am,Ao,CH,Db,E,FF,FU,FV,GM,L,N,Q,T,V,a,aP,aV,ae,ap,bc,bm,bz,c3,cI,ca,ck,cu,d,d0,dv,eg,fe,go,h1,h3,h6,hZ,hr,ic,iv,iw,jG,kA,nN,pE,ph,pi,qj,r2,rq,s,u2,ud,v3,vD,vE,vR,w,w_,x2,xX,zO,zZz end
Sim.coldEnv[4633]=function()return md,w end
Sim.coldEnv[4889]=function()return d7,iv,pB,pl,sy end
Sim.coldEnv[5401]=function()return d,hZ,iv,s,w end
Sim.coldEnv[6169]=function()return L,Q,a,bV,dA,dF,h3,h6,jy,q_,rP,rQ,ud,w end
Sim.coldEnv[6425]=function()return Am,Bi,E,L,N,Q,a,aP,aV,ae,af,an,bV,bm,bz,ck,cu,d,dA,dF,fe,go,h1,h3,h6,hZ,hr,iw,jG,jJ,jy,k6,kA,kv,ky,la,pE,pi,pl,qc,r2,rP,rQ,tO,u2,uS,ud,vS,vf,vp,w,x3,yB,yY end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,w,J,af,T,am,_=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local as=s.screens
local V,N,L=a.clamp,math.max,math.min
local cN={}a.Press=cN
local Q=a.Story and a.Story.RATE or 40
local function G(y)return y and d(y[1],y[2])or''end
local cp=zCc(4645);
local function dn()local q=a.st
local aT=q.press
if not aT then
aT={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=aT
end
return aT
end
local function eG(k)local aT=dn()aT.rng=(aT.rng*16807+11)%100003
return 1+aT.rng//7%k
end
local va=200
local iy=a.data(278,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function mc(f)return iy:get(f)end
local A6='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function s3(au,h)if not h then return au end
return(au:gsub('{(%a)}',function(o)
local y=h[o]if not y then return nil end
local D={}for j,g in ipairs(y)do D[j]=a.T(g)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local jx,lU,lP={},nil,nil zZz.lP0=lP;zZz.lU1=lU;zZz.jx2=jx;
local function s6()local q=a.st
if zZz.lU1~=q then zZz.jx2,zZz.lU1={},q end
if not q or#zZz.jx2==0 then return end
local R=zZz.jx2
zZz.jx2={}local v=q.diary
if not v then v={};q.diary=v end
local bW,jw={},{}for j,g in ipairs(R)do bW[j]=s3(a.newsText(g[1]),g[1].x)end
local cg=a.ru
for j,g in ipairs(R)do
local du,dz=cg and bW[j]or g[1],cg and g[1]or bW[j]local cL,w2=g[2],nil
if not cL then
cL=g[1][2]~=0 and'town'or'life'for ij,fH,EK in A6:gmatch('(%a+)=([^=;]+)=?(1?);')do
if bW[j]:find(fH,1,true)then cL,w2=ij,EK~=''and 1 or nil;break end
end
end
v[#v+1]={g[1][1],cL,du,dz,w2}end
if#v>va then
local F,z1,gL={},#v//3,#v-va+20
for j=1,z1 do if v[j][5]then gL=gL-1 end end
for j=1,#v do
if j<=z1 and v[j][5]then
elseif gL>0 then gL=gL-1
else F[#F+1]=v[j]end
end
q.diary=F
end
end
function cN.line(u,du)local f=du and 3 or 4
local y=u[f]if type(y)=='table'then
local aa,n=false,nil
local bo=(a.ru and true or false)==(du and true or false)if bo or a.bankMode=='line'then
local cg=a.ru
a.ru=du
aa,n=pcall(function()return s3(a.newsText(y),y.x)end)a.ru=cg
end
y=aa and n or u[7-f]end
return type(y)=='string'and y or''end
a.on('load',zCc(6428))a.on('begin',zCc(3882))
a.on('clear',function()zZz.jx2,zZz.lU1,zZz.lP0={},nil,nil end)a.on('beforeSave',s6)local EO=a.news
function a.news(bB,aN,...)local q=a.st
if not q then zZz.lP0=nil;return end
local k=q.news
local av=k and k[1]EO(bB,aN,...)local u=q.news and q.news[1]
if u and u~=av and q.hero then
if zZz.lU1~=q then zZz.jx2,zZz.lU1={},q end
zZz.jx2[#zZz.jx2+1]={u,zZz.lP0 or false}if#zZz.jx2>=40 then pcall(s6)end
end
zZz.lP0=nil
end
function cN.note(cL,bB,aN,...)zZz.lP0=cL
a.news(bB,aN,...)end
local function cE(cL,aN,Gt,a4,h)
local xg,eD={},{}for j,g in ipairs(Gt)do eD[j]=g;xg[j]='{'..j..'}'end
local n=table.concat(xg,' ')if a4 and#a4>0 then
local F={}for C,g in ipairs(a4)do
if type(g)~='table'then F[#F+1]=g
elseif#eD<9 then eD[#eD+1]=g[1];F[#F+1]='{'..#eD..'}'..g[2]end
end
n=n..' ('..table.concat(F,', ')..')'end
local av=a.st.news[1]zZz.lP0=cL
a.news({n,n},aN,table.unpack(eD))local u=a.st.news[1]if h and u and u~=av then u.x=h end
local im={}for j,i in ipairs(eD)do im[j]=a.T(i)end
return s3(a.F(n,table.unpack(im)),h)
end
cN.tell=cE
local function tb(z)local ar
for C,g in ipairs(a.st.hero.pp)do if g.town==z and(not ar or g.rel>ar.rel)then ar=g end end
return ar
end
local function r9(an,b,a4)if not an then return a4 or{}end
local c=a.st.hero
a4=a.Self.apply(an,{as={satiety='food',craft='_',town='_'},town=b,parts=a4,who=an.trust and tb(b.id)or nil,pay='luck'})
if an.craft and c.skill<40 then c.skill=c.skill+1;a4[#a4+1]={mc('name').skill,' +1'}end
if an.town then for C,g in ipairs(c.pp)do if g.town==b.id then g.rel=V(g.rel+an.town,0,100)end end end
return a4
end
local m0=zCc(3642);
local qA=zCc(6429);
local rN=zCc(4655);
local function W()return a.st.hero end
local xP=zCc(4634);
local w9=zCc(2315);
local i0=a.data(283,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")cN.KINDS=i0
cN.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local AA={'grid','motors','air','television','research','influx','revolt','panic'}cN.wave=zCc(2316);
local A3={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local rK={epidemic=10,flood=4}local BU={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local A4={harvest={150,125},war={125,125}}local vh={influx=4,crisis=3,war=4}local function jn(a0,z)if a0.town~=0 then return a0.town==z end
local b=a.st.towns[z]return not a0.nat or not b or a.W.natOf(b)==a0.nat
end
local function je()local aT=a.st and a.st.press;return aT and aT.ev end
function cN.active(M,z)local P=je()if not P then return end
for C,a0 in ipairs(P)do if a0.k==M and jn(a0,z)then return a0 end end
end
local function AE(a0)return a0.town==0 and m0(a0.nat or qA())or w.pair(a.st.towns[a0.town])end
cN.spawn=zCc(2317);
local yx=zCc(3646);
local yy=zCc(4921);
do
local gk=zCc(4922);
local aN=zCc(4923);
local iu={}for k=1,3 do
iu[k]={function(i)return cp(G(gk(i,k)[1]))end,function(i)return yy(gk(i,k),W(),aN(i),cN.active(i.k,i.town))end,
can=function(i)return yx(gk(i,k),W(),aN(i))end}end
local bQ=zCc(4924);
local au=zCc(4925);
for k=1,3 do
local D={}for p=1,k do D[p]=iu[p]end
am.def('wev'..k,{t=bQ,x=au,o=D})end
end
local FE=zCc(4635);
local function dC(R,z,mF)local P,y=je(),100
if not P or not P[1]then return y end
for C,a0 in ipairs(P)do
local A=R[a0.k]if A and jn(a0,z)then y=y*(mF and A[mF]or A)//100 end
end
return y
end
for C,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=T.by[z]local aI=i and i.cost
if i and(type(aI)=='number'and aI>0 or type(aI)=='function')then
local mF=z=='buy_food'and 1 or 2
i.cost=function(b,j)local y=type(aI)=='function'and aI(b,j)or aI
if not je()or not a.st.press.ev[1]then return y end
if z~='clothes'then y=y*dC(A4,b.id,mF)//100 end
if cN.active('fair',b.id)then y=y*85//100 end
return y
end
end
end
local ET=w.wage
function w.wage(b,aI)local y=ET(b,aI)local P=je()if P and P[1]then y=y*dC(BU,b.id)//100 end
return y
end
local EU=w.yield
w.yield=zCc(6430);
local ES=E.vacancies
function E.vacancies(b)local F=ES(b)local P=je()if P and P[1]then
local o=w.scan(b)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local lQ
for C,a0 in ipairs(P)do if vh[a0.k]and jn(a0,b.id)then lQ=L(lQ or 9,vh[a0.k])end end
if lQ then for k=#F,1,-1 do if k%lQ==0 then table.remove(F,k)end end end
end
end
return F
end
if T.by.apply then
local qx=T.by.apply.test
T.by.apply.test=function(c,b,j,h)
if je()and cN.active('strike',b.id)then return d(-1674)end
return qx and qx(c,b,j,h)end
end
local G_=zCc(2318);
local dO=a.data(300,39,39,nil)local rG=a.data(339,44,44,nil)local mw='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local AL=zCc(4646);
local rL=6
local function ou(k)return a.cap(G(mc('months')[(k-1)%12+1]))..' '..(k-1)//12 end
local function m_(Y)return(a.st.y0+Y//336)*12+Y%336//28+1 end
local yG=zCc(4647);
local BP=a.data(383,52,52,nil)local vz,vg={0,0,18,32},{18,0,14,20}local BI={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local nD=a.data(435,8,8,nil)local AW={'0TR','0TR'}local sD=zCc(4648);
local xM=zCc(4649);
local yf=zCc(4656);
local bD=zCc(4650);
local pK=zCc(4651);
local B2=zCc(6431);
for z,cL in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=cL,mins=10,cost=Q,tire=0,from=0,to=a.DAY+1,name=cL=='ads'and{'0TS','0TS'}or{'0TT','0TT'},
test=zCc(4652),run=zCc(6432)}T.list[#T.list+1]=i;T.by[z]=i
end
local jW=zCc(4653);
local vi=a.data(443,72,72,nil)local pd='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'cN.DAILY,cN.ADS=vi,nD
local fg={'0EN','0EN'}local D4=zCc(2319);
function cN.happen(cM,Dq)local aT,c,b=dn(),W(),E.town()local e6=D4(c,b,cM,aT)local j=Dq
if not j then
local cO,f={},0
for bL in pd:gmatch('([^;]*);')do
f=f+1
local aa,aQ=true,false
for r in bL:gmatch('%w+')do
if not e6[r]then aa=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aQ=true end
end
for C,l in ipairs(aT.recent)do if l==f then aa=false end end
if aa then
cO[#cO+1]=f
if aQ then cO[#cO+1]=f end
end
end
if#cO==0 then return end
j=cO[eG(#cO)]end
local v=vi:get(j)if not v then return end
aT.recent[#aT.recent+1]=j
if#aT.recent>16 then table.remove(aT.recent,1)end
local x,B=tb(b.id),c.job
local xO=B and w.at(a.st.towns[B.town],B.plot)local h={c={w.pair(b)},f=x and{_.pairs(x)}or{{'0V2','0V2'}},w={xO and xO.name or fg}}
return cE('case',c.town,{v[2]},r9(v[3],b),h)end
local function jv(cM)local q,c=a.st,W()if not c or c.dead then return end
local aT=dn()local k=m_(q.day)if k~=aT.mon then
aT.mon=k
if not aT.plan and eG(2)==1 then
local j9={'fair','building','fair','flood','epidemic'}
local z=eG(3)>1 and c.town or eG(#q.towns)local M=j9[eG(#j9)]if M=='flood'and J.around(q.towns[z],'w')==0 then M='fair'end
aT.plan={k=M,town=z,day=q.day+12+eG(14)}end
end
local m=a.year()if not aT.y then aT.y=m
elseif aT.y~=m and a.month()>=3 then
aT.y=m
local j=AL(m)if j then cN.note('world',dO:get(j)[2],0)end
end
if aT.ev[1]and not c.ill then
local aY=0
for C,a0 in ipairs(aT.ev)do
if rK[a0.k]and jn(a0,c.town)then aY=aY+(a0.guard and rK[a0.k]//2 or rK[a0.k])end
end
if aY>0 then
if c.food<30 then aY=aY*2 end
if c.clean<20 then aY=aY*2 end
aY=aY*(8-E.q(6))//8
if eG(1000)<=aY then
w9(c)cN.note('body',{'0V3','0V3'},c.town)
end
end
end
local B=c.job
if B and B.out then if q.day<B.out then B.due=0 else B.out=nil end end
aT.gap=aT.gap-1
if aT.gap<=0 and eG(4)==1 then aT.gap=3;cN.happen(cM)end
aT.town=c.town
end
a.on('night',jv)a.on('week',function()local c=a.st and W()if not c or c.dead then return end
G_()local kX=dn().iss
if kX[1]and kX[#kX].n>=m_(a.st.day)-1 then c.paper=a.st.day//7 end
end)if T.by.paper then
for k=#T.list,1,-1 do if T.list[k].id=='paper'then table.remove(T.list,k)end end
T.by.paper=nil
end
local zV=s.tabs
local dx=zCc(3643);
local ik=zCc(3644);
local on,tt=1,nil zZz.tt3=tt;
s.journalTabs=s.journalTabs or{}
local CB=zCc(3114);
local t3=zCc(3115);
as.journal=function()
s6()local c_,iq={d(-1991),d(-1992)},{CB,t3}for C,u in ipairs(s.journalTabs)do c_[#c_+1]=a.T(u[1]);iq[#iq+1]=u[2]end
if on>#iq then on=1 end
local e={{'h',d(-771)},zV(c_,on,function(v)on=v end)}
iq[on](e)return e
end
as.events=zCc(3645)
s.dealsMore[#s.dealsMore+1]={{'0V9','0V9'},'events',function()local P=je();return P and P[1]~=nil end}
local lX=1 zZz.lX4=lX;
local fj={} zZz.fj5=fj;a.on('begin',function()zZz.fj5={}end);a.on('clear',function()zZz.fj5={}end)as.press=zCc(4654)
s.dealsMore[#s.dealsMore+1]={{'0V6','0V6'},'press'}s.spotMore[#s.spotMore+1]=zCc(5415)

Sim.coldEnv[2330]=function()return A3,AE,FE,Q,W,a,af,am,cN,dn,eG,i0,jn,tb,w end
Sim.coldEnv[3098]=function()return G,a,cN,d,dn,jW,m_,mc,ou,s,zZz end
Sim.coldEnv[3610]=function()return AE,E,G,Q,W,a,cp,d,dn,dx,i0,ik,jn,s,yx,yy end
Sim.coldEnv[3866]=function()return a,zZz end
Sim.coldEnv[4634]=function()return AA,AL,AW,BI,BP,E,G,J,N,Q,T,V,W,_,a,af,bD,cE,cN,cp,d,dO,dn,dx,eG,i0,ik,jW,jn,m0,m_,mc,mw,nD,ou,pK,qA,r9,rG,rN,s,sD,vg,vz,w,xM,xP,yG,yf,zV,zZz end
Sim.coldEnv[4890]=function()return E,G,N,Q,a,am,cp,d,eG,i0,m0,r9,w,w9,xP end
Sim.coldEnv[5402]=function()return cN,d,s,w end
Sim.coldEnv[6426]=function()return B2,E,EU,J,a,af,cN,d,dn,je,m_,nD,pK,rL,sD,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as=s.screens
local V,N,L=a.clamp,math.max,math.min
local Q=a.Story and a.Story.RATE or 40
local gy={}a.Talk=gy
local function G(y)return d(y[1],y[2])end
local cp=zCc(4926);
local U={}local function js()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(515,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local AO={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local Bb={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local rY={0,18,32,46,60}local vt={work=2,town=3,gossip=4,complain=5,praise=6,life=7}gy.tier=zCc(4631);
local nr=zCc(6433);
local tP=zCc(6434);
gy.temper,gy.moodOf=nr,tP
local xd=zCc(6435);
local l1=zCc(5391);
local eb=zCc(4927);
local E6=zCc(6436);
local iO=zCc(4928);
local bo=zCc(6437);
local f9=zCc(6438);
local wb=zCc(6439);
local qo=zCc(6440);
local cZ=zCc(6441);
gy.fill=cZ
local bD=zCc(6442);
local B4=zCc(6443);
local z_=zCc(6444);
local xp=zCc(5441);
local function oT(z)return function(c,b,j,g)if not g or not g.rel then return d(-2510)end
local aj=bo(g)if aj then return aj end
if z=='lesson'then
if g.work==0 or not w.isOpen(b,g.work)then return d(-739)end
if g.rel<12 then return d(-736)end
if c.learnDay==a.st.day then return d(-2511)end
if c.skill>=z_(g)then return d(-2512)end
elseif z=='present'and a.st.day-(g.giftDay or-99)<7 then return d(-2513)end
end
end
local function dm(z)return function(c,b,j,g)local Y=a.st.day
if z=='lesson'then
c.learnDay=Y
a.School.lesson(c,g)c.skill=L(z_(g),c.skill+(g.rel>=55 and 2 or 1))if g.last~=Y then g.rel=V(g.rel+5,0,100);g.last=Y end
return a.F(d(-2514),c.skill)..cZ(ak:get('lesson')[Y%4+1],g)
elseif z=='present'then
local t,cV=xp(),nr(g)local ey=t[3]:find(tostring(cV),1,true)and 2 or((U.gift or 1)+cV)%5==0 and 0 or 1
local k=ey==0 and-2 or t[ey==2 and 4 or 5]g.giftDay=Y
g.rel=V(g.rel+k,0,100)if g.mate and g.love and k>0 then g.love=V(g.love+k//2,0,100)end
return cZ(ak:get('gave')[ey+1],g)..' '..a.F(d(-2515),(k>0 and'+'or'')..k)end
return a.F(d(-731),_.name(g))end
end
local function aD(z,ah,b)b.id,b.cat,b.name,b.test,b.run=z,'people',ah,oT(z),dm(z)
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,0,a.DAY+1
T.list[#T.list+1]=b;T.by[z]=b
end
aD('chat',{'0dK','0dK'},{mins=30,tire=3})aD('lesson',{'0dL','0dL'},{mins=60,tire=7})aD('present',{'0dM','0dM'},{tag='goods',mins=30,cost=function()return xp()[2]*Q end})
gy.open=zCc(6445);
local sS=zCc(6446);
local Fl=zCc(6447);
gy.say=zCc(6448);
gy.answer=zCc(6449);
local j2=zCc(6450);
local hT=zCc(6451);
local lb=zCc(6452);
local gf=zCc(4642);
local yu=zCc(6453);
as.people=zCc(4632)
as.person=zCc(4643)
as.talk=zCc(5654)
local mk={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}
local fY={4,-2,8,-3,-4,5}local iH=zCc(4929);
local zf=zCc(3911);
local ia=zCc(6454);
local Fw=zCc(4930);
local Fv=zCc(4931);
local t2=zCc(4932);
local yr=zCc(4933);
local uf=zCc(6455);
local E7=zCc(4934);
local function z2(aU,aF,dk)local D={}for j=1,3 do D[j]={function(i)return aU(i,j)end,function(i)return dk(i,j)end,can=aF and function(i)return aF(i,j)end}end
return D
end
am.def('tk_req',{t={'0du','0du'},who=eb,
x=zCc(4935),o=z2(zCc(4097),Fv,Fw)})am.def('tk_pal',{who=eb,t=zCc(4936),
x=zCc(4937),o=z2(zCc(4938),nil,E7)})local E8=zCc(5392);
local BM={money=1215,bet=1540,blood=625}a.on('week',zCc(2320))a.on('night',function()
local q,c=a.st,a.st.hero
if not c or c.dead then return end
for C,g in ipairs(c.pp)do
if g.rel>=55 and not g.fr then
g.fr=true
if not g.kin then a.news({'0dx','0dx'},0,_.pairs(g))end
elseif g.fr and g.rel<45 then g.fr=nil end
end
local A=q.talk
if not A then return end
for j=#A.owed,1,-1 do
local D=A.owed[j]if q.day>=D.due then
local g=eb(D)if not g then table.remove(A.owed,j)elseif D.k==2 then
if am.push('tk_pal',l1(g,{k=a.rnd(100)<=61+g.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,j)end
else
local h,m=_.pairs(g)local k=uf(D.town,D.amt)if k<D.full then a.news({'0dy','0dy'},0,h,m,a.money(k),a.money(D.full))else a.news({'0dz','0dz'},0,h,m,a.money(k))end
table.remove(A.owed,j)end
end
end
end)
Sim.coldEnv[2331]=function()return BM,E,E8,L,N,Q,a,ak,am,js,l1 end
Sim.coldEnv[3867]=function()return E,G,a,iH end
Sim.coldEnv[4123]=function()return a,ak,d,zf end
Sim.coldEnv[4635]=function()return E,T,_,a,bo,d,gf,gy,hT,iO,lb,s,w end
Sim.coldEnv[4891]=function()return E,E6,G,L,N,Q,V,_,a,ak,cp,d,eb,fY,gy,iH,iO,ia,mk,t2,uf,yr,zf end
Sim.coldEnv[5403]=function()return E,Q,U,a,ak,eb end
Sim.coldEnv[5659]=function()return E,G,Q,T,U,_,a,ak,cp,d,gf,gy,hT,j2,lb,w,yu end
Sim.coldEnv[6427]=function()return AO,B4,Bb,E,Fl,G,J,L,N,Q,T,U,V,_,a,af,ak,bD,cZ,cp,d,eb,f9,gy,js,l1,nr,qo,rY,s,sS,tP,vt,w,wb,xd end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,w,af,am,_=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local V,N,L=a.clamp,math.max,math.min
local Q=a.Story and a.Story.RATE or 40
local jK={}a.Days=jK
local function W()return a.st.hero end
local dC=zCc(6456);
local nW=a.People.cases
local aO=zCc(4098);
local bz=zCc(4898);
local nY=zCc(6457);
local dH=E.boss
local pv=zCc(6458);
local em=zCc(6459);
local wc=false zZz.wc0=wc;
local td=zCc(4939);
local cE=zCc(4940);
local dy=zCc(4941);
local i2=a.data(577,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local BT=a.data(666,10,10,nil)local Bx=a.data(676,7,7,nil)local BJ={zCc(6460),zCc(6461),zCc(6462),}local E0=zCc(4942);
jK.spec=zCc(4099);
local qC=zCc(4100);
local dm=zCc(4943);
local bW=zCc(4101);
local function yE(mM)return setmetatable({t=function(i)local v=qC(mM or i.id);return v and a.T(v.t)or''end,x=function(i)local v=qC(mM or i.id)if not v then return''end
local n=aO(v.x,i)local A=v.more
if A then n=n..'\n'..aO(A[(a.year()+#(mM or i.id))%#A+1],i)end
return n
end,who=function(i)return bz(i)end,},{__index=function(C,f)if f~='o'then return end
local i=bW()local z=mM or i and i.id
local v=z and qC(z)if not v then return end
local F={}for j,D in ipairs(v.o)do
local bL=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and jK.spec(D[2])F[j]={mark=D.mark,function(h)local P=aO(D[1],h);return o and P..' · '..a.Check.word((a.Check.odds(o)))or P end,function(h)return dm(v,D,mM and{id=mM}or h)end,can=bL and function()return dy(bL)end or nil}
end
return F
end})end
am.def('day',yE())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
am.def(z,yE(z))end
local rV,vG,rB,vr,vN={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local vO={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=rV,plant=rV,sawmill=rV,mine={'d_press','q_find'},market=vG,shop=vG,store={'d_change','d_queue','d_penny'},tavern=rB,cafe=rB,restaurant=rB,bank={'d_penny'},hospital=vr,clinic=vr,
school=vN,college=vN,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local kx={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local ml={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fg={'d_strike','d_invent'}local vK={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local vs={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
jK.TRADE,jK.STREET,jK.WORK,jK.HOLIDAYS=vO,vK,fg,vs
local pe=10
jK.page=qC
local function sx(q)q=q or a.st
local v=q.days
if not v then
local Y=q.day
v={n=Y+12,v=Y+20,h=Y+30,r=Y+3,last=Y-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
a.on('load',zCc(6463))local function gE(z,fx,bJ)local ad=a.st.seen[z]if ad and a.st.day-ad<=fx then return false end
if bJ and(bJ<(kx[z]or 1)or bJ>(ml[z]or 4))then return false end
if z=='q_frost'or z=='s_night'then return a.winter()end
if z=='q_heat'then local A=a.month();return A>=6 and A<=8 end
return z~='q_film'or a.year()>=1910
end
local o0=zCc(2321);
local aM=zCc(2322);
local m7=zCc(5377);
local Cd=zCc(2323);
a.on('night',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.health<=0 then return end
local v=sx()local Y=q.day
local A,CT=a.month(),Y%28+1
for DI,u in ipairs(vs)do
if u[1]==A and u[2]==CT then
local Fb=q.detail==1 and 6 or q.detail==3 and 1 or 2
if not(c.jail or c.army)and am.waiting()==0 and(a.year()+DI)%Fb==0 then aM(u[3],{},v)end
return
end
end
if c.ill and c.ill.sev==2 or c.health<20 or c.jail or c.army or am.waiting()>0 or Y-v.last<3 then return end
if Y-c.day0<12 then return end
if Y%7==0 then
if Y>=v.v and m7(v)then return end
if Y>=v.h and Cd(v)then return end
end
if Y<v.n or c.inc and Y-(c.inc.day or-10)<3 then return end
local K=o0()if K>0 then
local z,fV=o0(a.rnd(K))if z then aM(z,{w=fV or nil},v)end
end
v.n=Y+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local dk=a.A and a.A.by.go
if dk then
local ax=dk.run
dk.run=function(c,b,j,h)local au=ax(c,b,j,h)local bP=h and h.mode and h.mode.id
if(bP=='foot'or bP=='cart')and not c.dead and not(c.jail or c.army)and am.waiting()==0 then
local v=sx()local Y=a.st.day
if Y>=v.r and Y-v.last>=2 and Y-c.day0>=12 then
local z=bP=='foot'and a.rnd(4)or 4+a.rnd(3)if z==v.rl then z=bP=='foot'and z%4+1 or 5+(z-4)%3 end
if aM('r'..z,{},v)then v.rl=z end
v.r=Y+5+a.rnd(9)end
end
return au
end
end

Sim.coldEnv[2332]=function()return Q,W,a,am,fg,gE,vK,vO,w end
Sim.coldEnv[4124]=function()return BT,Bx,Q,W,_,a,d,i2,nW,w end
Sim.coldEnv[4892]=function()return BJ,E,E0,L,N,Q,W,a,aO,af,bz,cE,d,em,jK,nY,pv,td,zZz end
Sim.coldEnv[5404]=function()return W,a,aM,pe end
Sim.coldEnv[6428]=function()return E,L,N,Q,V,W,a,aO,bz,cE,d,dC,dH,sx,td end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,w,E,T,s,_,am=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as=s.screens
local V,L,N=a.clamp,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local cp=a.Story and a.Story.sums or function(n)return n end
local fu={}a.Family=fu
local function G(y)return d(y[1],y[2])end
local function W()return a.st.hero end
local function ag()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function fP()for C,g in ipairs(W().pp)do if g.mate then return g end end end
local function j8(k)for C,g in ipairs(W().pp)do if g.kin==k then return g end end end
local fc=zCc(6464);
fu.kidAge=fc
local iI=zCc(3648);
local function rf(p)local c=W();return p and p.mate>=2 and c.home and c.home.town==p.town or false end
local c5=zCc(6465);
local fU={s=1}local iM=zCc(6466);
local xR=zCc(6467);
local nm=zCc(6468);
local u_=zCc(6469);
local tV=zCc(6470);
local w4=zCc(6471);
local tx=zCc(6472);
local dy=zCc(6473);
local gp=zCc(6474);
local kR=zCc(6475);
local q8=zCc(6476);
local tH=zCc(6477);
local op=zCc(6478);
local tK=zCc(6479);
local ve={{'0qC','0qC'},{'0qD','0qD'},{'0qE','0qE'},
{'0qF','0qF'},{'0qG','0qG'},{'0qH','0qH'}}local cO=zCc(6480);
local gI=zCc(6481);
fu.kidName,fu.age,fu.lift,fu.mate=iM,fc,gI,fP
local gh=zCc(6482);
local cP=zCc(6483);
local f7=zCc(6484);
local nW=a.People.cases
local iO=zCc(6485);
local l0=zCc(6486);
local aO=zCc(6487);
local dP=zCc(6488);
local kM=zCc(6489);
local pG=zCc(6490);
local wR,wL zZz.wL0=wL;zZz.wR1=wR;
local E5={__index=zCc(6491)}local function bc(z,Ee)am.def('f_'..z,setmetatable({Ee},E5))end
local GS=zCc(6492);
local aM=zCc(6493);
local function c6()return am.waiting()==0 end
local function uX()return fP()end
local G4=zCc(6494);
local function G5(i)return j8(i.kin)end
local g6=zCc(6495);
local wN=zCc(6496);
fu.canCourt=zCc(6497);
local CJ=zCc(6498);
s.personMore[#s.personMore+1]=zCc(6499)
local s9=zCc(6500);
local pm
function fu.kid(ea,dq,k)return pm(ea,dq,k)end
pm=zCc(6501)
local gC=zCc(6502);
local yt=zCc(6503);
local ll={who=uX}
bc('love_first',zCc(6504))local AC=zCc(6505);
bc('wedding',zCc(6506))bc('quarrel_money',zCc(6507))bc('quarrel_time',zCc(6508))bc('partner_ill',zCc(6509))bc('partner_offer',zCc(6510))
bc('partner_day',zCc(6511))bc('leaving',zCc(6512))bc('expecting',zCc(6657))local wn=zCc(6658);
bc('born',zCc(6659))bc('adopt',zCc(6660))
local gb={who=G4}bc('k1',zCc(6661))
bc('k3',zCc(6662))
bc('k5',zCc(6663))bc('k7',zCc(6664))
bc('k9',zCc(6665))bc('k11',zCc(6666))bc('k13',zCc(6667))bc('k15',zCc(6668))
local z7=zCc(6669);
bc('k18',zCc(6670))
bc('k_letter',zCc(6671))local xl=zCc(6672);
bc('k_help',zCc(6673))
local rM={who=G5}bc('kin_ill',zCc(6674))
bc('kin_parcel',zCc(6675))
bc('kin_help',zCc(6676))
bc('kin_dead',zCc(6677))bc('kin_house',zCc(6678))local i3={priv=14*Q,board=24*Q,tut=8*Q}local function cQ(i)return i.v end
bc('kn_snob',zCc(6679))
bc('kn_night',zCc(6680))
bc('kn_gift',zCc(6681))bc('kn_fight',zCc(6682))
bc('kn_talk',zCc(6683))bc('kn_widow',zCc(6684))
bc('kn_far',zCc(6685))
local function pL(c,x,p)local gT,e9,jk,wd=0,0,0,false
local nu=rf(p)if nu then gT,jk=7,1 end
for C,f in ipairs(x.kids)do
if not f.away then
local i=fc(f)if f.sch~=3 then
jk=jk+1
if i<7 then gT,e9=gT+3,e9+20 elseif i<16 then gT,e9=gT+5,e9+30 else gT,e9=gT+3,e9+10 end
end
if i<3 then wd=true end
if i<=18 then e9=e9+(f.sch==2 and i3.priv or f.sch==3 and i3.board or 0)+(f.tut and i3.tut or 0)end
end
end
local ac=c.home
if ac and ac.rent and jk>0 then
local b=a.st.towns[ac.town]if w.isOpen(b,ac.plot)then e9=e9+w.rentAt(b,ac.plot)*L(jk,4)//5 end
end
local aA=0
if nu and not wd and p.work>0 then
local b=a.st.towns[p.town]if w.isOpen(b,p.work)then aA=w.wage(b,af.tier[tonumber(w.at(b,p.work).tiers:sub(1,1))].pay)end
end
local mW=0
for C,f in ipairs(x.kids)do mW=mW+tx(c,f)end
return gT,e9,aA,mW
end
fu.costs=pL
local DK=zCc(2324);
local i2={1,3,5,7,9,11,13,15,18}local fY={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}
local gt=zCc(2325);
a.on('week',gt)a.on('year',zCc(6686))local u3=_.year
_.year=zCc(6687)
fu.heirs=zCc(5661);
local wV=zCc(6688);
local Gn=zCc(6689);
fu.continueAs=zCc(6690);
local ms={{'0uN','0uN'},{'0uO','0uO'},{'0uP','0uP'}}local AY={{'0uQ','0uQ'},{'0uR','0uR'},{'016','016'},{'017','017'}}
local rH={{'0uS','0uS'},{'015','015'},{'016','016'},{'017','017'}}local qk=zCc(6691);
local jX=zCc(6692);
local function dq(k)return a.F(d(-3615),k)end
local rr=zCc(6693);
local Eq=zCc(6694);
as.family=zCc(3649)
s.dealsMore[#s.dealsMore+1]={{'0FD','0FD'},'family'}as.kid=zCc(4403)
as.upbring=zCc(5681)
local function dv(t,h,m,r,c,i,e,a3)if a3 then s.round(h,m,r,c);s.hit(h,m,r,c,a3)else t:rect(h,m,r,c)end
s.bold(h+5,m+3,i,17)if e then s.text(h+5,m+24,e,15)end
end
as.tree=zCc(3650)
s.bare.heir=true
as.heir=zCc(4114)
local n_=as.dead
as.dead=zCc(6695)

Sim.coldEnv[2333]=function()return DK,E,L,N,Q,W,a,aM,ag,c6,fP,fY,fc,i2,j8,pL,rf,tx,w4 end
Sim.coldEnv[3613]=function()return E,Eq,G,L,Q,W,_,a,aM,ag,as,c5,d,dq,dv,fP,fc,iI,iM,j8,ms,pL,qk,s,s9,tV,tx,w,xR end
Sim.coldEnv[4125]=function()return E,G,W,_,a,ag,c5,cO,d,fP,fU,fc,fu,iM,qk,s,tK,ve,wV end
Sim.coldEnv[4381]=function()return E,G,L,N,Q,V,W,a,ag,cO,d,dy,fc,gI,iI,iM,jX,op,q8,qk,s,ve,w end
Sim.coldEnv[5661]=function()return E,N,W,a,ag,d,dy,fP,fc,i3,iM,pL,qk,rr,w end
Sim.coldEnv[6429]=function()return AC,CJ,E,G,GS,L,N,Q,V,W,_,a,aM,aO,af,ag,am,c5,cO,cp,d,dP,dy,fP,fU,fc,fu,g6,gh,gp,iM,iO,j8,kM,kR,l0,ll,nW,nm,op,pG,q8,s,tH,tK,tV,uX,u_,w,wN,xR,zZz end
Sim.coldEnv[6685]=function()return AY,E,G,Gn,L,N,Q,T,V,W,_,a,aM,aO,ag,c5,cO,cP,cQ,d,dP,dy,f7,fP,fU,fc,g6,gC,gI,gb,gh,iI,iM,ll,n_,op,pm,q8,rH,rM,s,s9,tH,tK,u3,u_,w,wV,wn,xl,yt,z7 end
end

end}
