local zOo={}
do
local Du,Ee,Jq,M,P,a6,aE,aW,aa,af,aq,dM,fQ,kd,m0,zZz=Sim.coldEnv[2833]()
zOo[1]=function(r,b,bl,bA)zZz.eL8,zZz.js7,zZz.fq6,zZz.f_9=r,b,bl,bA end
zOo[2]=function(by)zZz.kq11,zZz.uw10=by and{}or nil,{}end
zOo[3]=function(f,k,cX,fH)local p={}local cd,ce=f[1],f[2]if fH then cd,ce=f[k-1],f[k]end
local cf=fH and{p}or{}
if not fH and ce<=cX then p[1],p[2]=cd,ce;cf[1]=p end
for g=fH and 1 or 3,k-1,2 do
local ba,a_=f[g],f[g+1]if(ce<=cX)~=(a_<=cX)then
local h=aW(cd+(ba-cd)*(cX-ce)/(a_-ce))if not fH and ce>cX then p={};cf[#cf+1]=p end
p[#p+1]=h;p[#p+1]=cX
end
if a_<=cX then p[#p+1]=ba;p[#p+1]=a_ end
cd,ce=ba,a_
end
return cf
end
zOo[4]=function(t,cX)local O,cj=zZz.kq11,zZz.uw10
for g=#O,1,-1 do
local f=O[g]O[g]=nil
local k,p=#f,{}local ei,fv,eQ,fE=1e9,-1e9,1e9,-1e9
for C=1,k,2 do
local h,m=(f[C]+0.5)//1|0,(f[C+1]+0.5)//1|0
if h<ei then ei=h end;if h>fv then fv=h end;if m<eQ then eQ=m end;if m>fE then fE=m end
p[C],p[C+1]=h,m
end
if fv>=0 and ei<480 and fE>=0 and eQ<=cX then
for B,a3 in ipairs(fE>cX and Ee(p,k,cX,cj[g])or{p})do
local A=#a3
if cj[g]then if A>=6 then t:polygon(a3,Du)end
elseif A<=256 then if A>=4 then t:polyline(a3)end
else for i=1,A-3,254 do t:polyline(table.move(a3,i,M(i+255,A),1,{}))end end
end
end
cj[g]=nil
end
end
zOo[5]=function(cd,ce,ba,a_,H,b,k,r)
local f={}local ej=ba-cd
for g=1,k do
local o=cd+ej*g/(k+1)-r/2
for p=0,r-1 do
local h=o+p
local m=ce+(a_-ce)*(h-cd)/ej-H
local i,e=m,m-b
if p%2==1 then i,e=e,i end
f[#f+1]=h;f[#f+1]=i;f[#f+1]=h;f[#f+1]=e
end
if r%2==1 then local h=o+r-1;f[#f+1]=h;f[#f+1]=ce+(a_-ce)*(h-cd)/ej-H end
end
if#f>=4 then af(f)end
end
zOo[6]=function(bc,b7,aT,bd,gr,ep,D)D=D or{}local hj,gB=aa(bc,bd,gr);local jy,dc=aa(aT,bd,gr);local hn,ov=aa(aT,b7,gr)local b=ep-gr
local x=D.fl or 1
local uu=b/x
local Jm=P(2,M(D.wh or 5,a6(uu*0.5)))if(D.nl or 0)>0 then for g=0,x-1 do Jq(hj,gB,jy,dc,g*uu+uu*0.32,Jm,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then kd(jy,dc,hn,ov,hn,ov-b,jy,dc-b,D.dark or 3)end
aE({bc,bd,gr,aT,bd,gr,aT,b7,gr,aT,b7,ep,aT,bd,ep,aT,bd,gr,aT,bd,ep,bc,bd,ep,bc,bd,gr})fQ({bc,bd,gr,aT,bd,gr,aT,b7,gr,aT,b7,ep,aT,bd,ep,bc,bd,ep})end
zOo[7]=function(bc,b7,aT,bd,H,gl)
gl=gl or 0.06
aE({bc,bd,H,bc,b7,H,aT,b7,H,aT,bd,H,bc,bd,H})if gl>0 then aE({bc+gl,bd-gl,H,bc+gl,b7+gl,H,aT-gl,b7+gl,H,aT-gl,bd-gl,H,bc+gl,bd-gl,H})end
fQ({bc,bd,H,bc,b7,H,aT,b7,H,aT,bd,H})end
zOo[8]=function(bc,b7,aT,bd,H,n,tJ,bL)
local u=0.035
bc,b7,aT,bd=bc-u,b7-u,aT+u,bd+u
bL=bL or 3
if tJ=='v'then
local A=(bc+aT)/2
m0({aT,bd,H},{aT,b7,H},{A,b7,H+n},{A,bd,H+n},P(2,bL-1))aE({bc,bd,H,aT,bd,H,A,bd,H+n,bc,bd,H,A,bd,H+n,A,b7,H+n,aT,b7,H,aT,bd,H})fQ({bc,bd,H,aT,bd,H,aT,b7,H,A,b7,H+n,A,bd,H+n})
else
local A=(b7+bd)/2
m0({bc,bd,H},{aT,bd,H},{aT,A,H+n},{bc,A,H+n},bL+2)m0({aT,bd,H},{aT,b7,H},{aT,A,H+n},{aT,A,H+n},2)aE({aT,b7,H,aT,bd,H,aT,A,H+n,aT,b7,H,aT,bd,H,bc,bd,H,bc,A,H+n,aT,A,H+n})fQ({bc,bd,H,aT,bd,H,aT,b7,H,aT,A,H+n,bc,A,H+n})
end
end
zOo[9]=function(bc,b7,aT,bd,H,n,bL)local u=0.035
bc,b7,aT,bd=bc-u,b7-u,aT+u,bd+u
local nV,nW=aT-bc,bd-b7
local i,e,o,v
if nV>=nW then i,e,o,v=bc+nW/2,b7+nW/2,aT-nW/2,b7+nW/2 else i,e,o,v=bc+nV/2,bd-nV/2,bc+nV/2,b7+nV/2 end
bL=bL or 3
local r6,k8={i,e,H+n},{o,v,H+n}if nV>=nW then
m0({bc,bd,H},{aT,bd,H},k8,r6,bL+2);m0({aT,bd,H},{aT,b7,H},k8,k8,2)aE({bc,bd,H,aT,bd,H,aT,b7,H,o,v,H+n,aT,bd,H,o,v,H+n,i,e,H+n,bc,bd,H})fQ({bc,bd,H,aT,bd,H,aT,b7,H,o,v,H+n,i,e,H+n})else
m0({bc,bd,H},{aT,bd,H},r6,r6,bL+2);m0({aT,bd,H},{aT,b7,H},k8,r6,2)
aE({bc,bd,H,aT,bd,H,aT,b7,H,o,v,H+n,i,e,H+n,aT,bd,H,i,e,H+n,bc,bd,H})fQ({bc,bd,H,aT,bd,H,aT,b7,H,o,v,H+n,i,e,H+n})end
end
zOo[10]=function(ay,w,n,gm,gr,ep,b_,rh)local h,m=aa(ay,w,0)local g=zZz.js7/zZz.eL8
local f={}local function xL(bl,bA,kw,aQ,as,k)for p=0,k do local i=aQ+(as-aQ)*p/k;f[#f+1]=bl+kw*math.cos(i);f[#f+1]=bA+kw*g*math.sin(i)end end
local k=n>=7 and 8 or 4
if b_=='dome'or b_=='cone'then
local p={}local b=b_=='dome'and gm or gm*2
if b_=='dome'then for C=0,8 do local i=math.pi*(1-C/8);p[#p+1]=h+gm*math.cos(i);p[#p+1]=m-ep-b*math.sin(i)end
else p={h-gm-1,m-ep,h,m-ep-b,h+gm+1,m-ep}end
for C=1,M(4,a6(gm/2))do local i=C/(a6(gm/2)+1);local c=b_=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+gm*i;p[#p+1]=m-ep+1;p[#p+1]=h+gm*i;p[#p+1]=m-ep-b*c;p[#p+1]=h+gm*i;p[#p+1]=m-ep+1 end
af(p)local A={}if b_=='dome'then for C=0,8 do local i=math.pi*(1-C/8);A[#A+1]=h+gm*math.cos(i);A[#A+1]=m-ep-b*math.sin(i)end else A={h-gm-1,m-ep,h,m-ep-b,h+gm+1,m-ep}end
dM(A)else
xL(h,m-ep,gm,0,2*math.pi,2*k);af(f);dM(f);f={}end
if(rh or 2)>0 and n>=2 then
local p,cp={},false
local i=n*0.25
while i<n do
local c=i/n
local br=(1-c*c)^0.5*g
local aY,az,dl,dm=h+i,m-gr+n*br,h+gm*c,m-ep+gm*br
if cp then aY,az,dl,dm=dl,dm,aY,az end
cp=not cp
p[#p+1]=aY;p[#p+1]=az;p[#p+1]=dl;p[#p+1]=dm
i=i+(rh or 2)+aq.lod
end
if#p>=4 then af(p)end
end
f={h-gm,m-ep}xL(h,m-gr,n,math.pi,0,k)f[#f+1]=h+gm;f[#f+1]=m-ep
af(f);dM(f)end
zOo[11]=function(ay,w,H,b)
local h,m=aa(ay,w,H)af({h,m,h,m-b,h+8,m-b+1,h+8,m-b+5,h,m-b+5,h,m-b+2,h+8,m-b+3})end
zOo[12]=function(ay,w,H,l)local h,m=aa(ay,w,H)af({h,m,h,m-l,h,m-l*0.65,h-l*0.3,m-l*0.65,h+l*0.3,m-l*0.65})end
zOo[13]=function(ay,w,H,l)local h,m=aa(ay,w,H)local i=l/2
local f={}for p=-1,1 do f[#f+1]=h-i+2;f[#f+1]=m+p;f[#f+1]=h+i-2;f[#f+1]=m+p end
af(f);f={}for p=-1,1 do f[#f+1]=h+p;f[#f+1]=m-i+2;f[#f+1]=h+p;f[#f+1]=m+i-2 end
af(f)f={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}af(f);dM(f)end
zOo[14]=function(ay,w,En)local h,m=aa(ay,w,0)local g=zZz.js7/zZz.eL8*(En and 1 or-1)local f={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;f[#f+1]=h+i;f[#f+1]=m+i*g-p;f[#f+1]=h+e;f[#f+1]=m+e*g-p end
af(f)af({h-3,m-3*g-4,h-2,m-2*g-6,h+2,m+2*g-6,h+3,m+3*g-4})dM({h-5,m-5*g-4,h+5,m+5*g-4,h+5,m+5*g,h-5,m-5*g})end
end
do
local Cy,DW,Fk,Fr,Hm,M,P,a,aE,aa,aq,bg,bv,bw,cA,cr,cx,df,eI,eR,e_,fH,fQ,fl,fm,gJ,gO,hy,iL,ib,ij,jZ,jc,jp,lF,lr,mI,mb,nl,ou,pk,qA,qB,qG,tI,tc,y,zZz=Sim.coldEnv[2834]()
zOo[15]=function(ay,w,r,v,b,n,tJ,vh)iL(ay,w,ay+r,w+v,b,n,tJ);df(ay,w,ay+r,w+v,0,b,{nl=vh or 2,wh=4})end
zOo[16]=function(bc,b7,aT,bd,b,FF,vh,r)jp(bc,b7,aT,bd,b);df(bc,b7,aT,bd,0,b,{nl=vh,fl=FF,w=r or 2})end
zOo[17]=function(bc,aT,w,H)local c={}for g=0,6 do local ay=bc+(aT-bc)*g/6;for B,r in ipairs(g%2==0 and{ay,w,H,ay,w+0.1,H-4}or{ay,w+0.1,H-4,ay,w,H})do c[#c+1]=r end end
for B,r in ipairs({aT,w+0.1,H-4,bc,w+0.1,H-4,bc,w,H,aT,w,H})do c[#c+1]=r end
aE(c);fQ({bc,w,H,aT,w,H,aT,w+0.1,H-4,bc,w+0.1,H-4})
end
zOo[18]=function(ay,w,b)local h,m=aa(ay,w,0)local c={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-b;if p%2==1 then i,e=e,i end;c[#c+1]=h+p;c[#c+1]=i;c[#c+1]=h+p;c[#c+1]=e end
aq.path(c)end
zOo[19]=function()local i,e={aa(0.1,0.9,4)},{aa(0.9,0.9,20)}for p=0,1 do aq.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={aa(0.1,0.9,22)},{aa(0.9,0.9,2)};aq.path({o[1],o[2]-p,v[1],v[2]-p})end
end
zOo[20]=function(l)bv(0.86,0.86,13);bv(0.62,0.92,12)aq.flag(0.5,0.4,24,14);gO(0.14,0.2,0.86,0.58,17,8);pk(0.5,0.58,7);df(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
zOo[21]=function()aq.car(0.5,0.88,true);aq.flag(0.36,0.36,24,13)jp(0.16,0.18,0.76,0.66,22);pk(0.46,0.66,8)df(0.16,0.18,0.76,0.66,18,22,{dark=1});df(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
zOo[22]=function()for B,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do iL(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);aE({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});aE({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});e_(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
zOo[23]=function(l)bv(0.86,0.86,14);bv(0.9,0.5,13)if l%2==0 then aq.cross(0.3,0.66,56,11);fl(0.3,0.66,8,8,34,46,'dome')else aq.cross(0.3,0.66,66,10);gO(0.2,0.56,0.4,0.76,38,28,2)end
df(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});iL(0.34,0.2,0.7,0.72,17,14,'v',3);df(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
zOo[24]=function(l,IR)local O={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,o in ipairs(O)do if not(IR and(g+l)%2==0 or aq.lod>0 and g%3==2)then bv(o[1],o[2],15+(l*7+g*5)%7,(l+g*3)%5<3)end end
return 26
end
zOo[25]=function(l)local function sS(bc,b7,aT,bd,k,rh)local c,A={bc,b7,0},{}for g=0,k do local p=g/k;local H=g%2==0 and 15-(l+g)%3*3 or 5+(l+g)%4*2;for B,r in ipairs({bc+(aT-bc)*p,b7+(bd-b7)*p,H})do c[#c+1]=r end end
for B,r in ipairs({aT,bd,0,bc,b7,0})do c[#c+1]=r end
aE(c)if rh then local i,e,o,v={aa(bc,b7,0)},{aa(aT,bd,0)},{aa(aT,bd,8)},{aa(bc,b7,8)};aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fQ(c)end
for g=0,3 do local h,m=aa(0.2+g*0.2,0.84+(g%2)*0.06,0);aq.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
sS(0.2,0.66,0.72,0.66,4);sS(0.72,0.66,0.72,0.2,3,true)aE({0.3,0.3,0,0.6,0.5,16});sS(0.2,0.2,0.2,0.62,3);sS(0.2,0.2,0.72,0.2,4)return 24
end
zOo[26]=function(l)for g=0,3 do local h,m=aa(0.25+(g*37+l*13)%50/100,0.25+(g*23+l*29)%55/100,0);aq.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
zOo[27]=function(l,B,B,B,w)if w==2 then
iL(0.08,0.3,0.92,0.6,9,7,'u',6);df(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});aE({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif w==3 then e_(0.16,0.24,0.8,0.6,20,2,5);df(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});bv(0.3,0.84,12);bv(0.7,0.86,11);return 26
elseif w==4 then
iL(0.2,0.22,0.74,0.62,20,10,'v');df(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})aE({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});bv(0.88,0.8,11);return 32 end
for g=2,0,-1 do eI(0.12+g*0.25,0.22,0.23,0.4,16,10,'v',2)end;bv(0.36,0.84,10);bv(0.74,0.86,11);return 30
end
zOo[28]=function(l,B,B,B,w)if w==2 then e_(0.14,0.2,0.84,0.5,34,4,8);df(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});fl(0.3,0.3,2,2,34,42);fl(0.7,0.3,2,2,34,42);bv(0.5,0.8,13);return 44
elseif w==3 then
e_(0.12,0.14,0.4,0.86,30,4,3);e_(0.4,0.14,0.88,0.4,30,4,6);bv(0.66,0.66,14);bv(0.8,0.84,11);return 34
elseif w==4 then
iL(0.16,0.22,0.82,0.52,30,9,'u',5);df(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});bv(0.3,0.8,12);return 42 end
e_(0.14,0.2,0.84,0.5,32,4,8);bv(0.3,0.76,13);bv(0.62,0.8,14);return 36
end
zOo[29]=function(l)tI(0.2,0.62,0.62,10);gO(0.16,0.2,0.7,0.6,14,9);df(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=aa(0.8,0.8,0);aq.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});bv(0.86,0.36,13);return 26 end
zOo[30]=function(l)aq.redcross(0.44,0.42,22,8);gO(0.2,0.24,0.68,0.6,14,8);df(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});bv(0.86,0.6,13);bv(0.3,0.88,11);return 32 end
zOo[31]=function(c,v,l)local o=bw.raw(c.cells[v])if o=='f'or o=='H'then if l%3>0 then return lr(l,l%2==0)end
elseif o=='a'then if l%3==0 then return fm(l)end
elseif l%5==0 then return lr(l,true)end
return Cy(l)end
zOo[32]=function(c,v,k)local l=bg(a.st.seed,c.id*43+k,841)%1000
local g,f=y.at(c,k)if not g then return Fr(c,v,l)end
local co=y.stageOf(f)
if co==1 then return gJ()end
if y.condOf(f)==0 then return ou(l)end
if co==2 then fH()end
local x=cr[g.id]return x and x(l,a.year(),1,co==2,g.v)or 20
end
zOo[33]=function(c,v,mK,e0,aQ,as)if not mK then aq.begin(0,jZ,479,nl,hy,jc,qA,qB)end
e0=e0 or{}local dC=c.cells[v]local oO,sY=false,false
for p=1,6 do
local cb=bw.side(dC,p)if cb and(bw.land(cb)=='w'or bw.river(dC,cb))then oO=true end
if cb and bw.land(cb)=='f'then sY=true end
end
local function bq(j,C)local h,m=qA+(j-C)*hy,qB+(j+C+1)*jc
if h>-hy and h<480+hy and m>jZ-jc and m<nl+jc+30 then
aq.at(j,C)if j>=0 and j<eR and C>=0 and C<eR then
local k=(v-1)*eR*eR+C*eR+j+1
e0[C*eR+j+1]=Fk(c,v,k)or 10
aE({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(aq.lod>1 and(j+C)%2==0)then Hm(c,v,j,C,oO,sY)end
if mK then aq.play(mK,qG)end
end
end
local function gY()aq.at(0,0)for g=0,3 do aq.car(0.6+(c.id*7+g*31)%50/10,({3,1,5,2})[g+1],true)end
for B,i in ipairs({2.96,3.04})do aE({i,6,0,i,11,0});aE({i,0,0,i,-6,0});aE({6,i,0,11,i,0});aE({0,i,0,-6,i,0})end
if mK then aq.play(mK,qG)end
end
if mK then
if aQ==mb then
mK:rect(0,0,480,qG+1,{fill=true,color=0})gY()end
for N=aQ,as do for j=M(11,N+5),P(-5,N-11),-1 do bq(j,N-j)end end
return e0
end
for N=tc,mb,-1 do for j=P(-5,N-11),M(11,N+5)do bq(j,N-j)end end
gY()return aq.tidy(),e0
end
zOo[34]=function(c,v,K)local I=a.Map
local fI=I and I.board()if not fI then zZz.jx0=nil;return end
if not(zZz.jx0 and zZz.jx0[1]==K and zZz.jx0[2]==fI)then zZz.jx0={K,fI,{},mb}end
local e0,aQ=zZz.jx0[3],zZz.jx0[4]local as=aQ==mb and 1 or M(tc,aQ+2)local Y=I.paint(function(t)aq.lod=0
aq.canvas(hy,jc,qA,qB-jZ)aq.record(true)lF(c,v,t,e0,aQ,as)end)aq.record()if not Y then zZz.jx0=nil;return end
zZz.jx0[4]=as+1
if as<tc then return false end
zZz.jx0=nil
for k=1,36 do e0[k]=(e0[k]or 10)//1 end
return{key=K,img=fI,tall=e0}end
zOo[35]=function(c,v)local K=ij(c,v)if not cx.stale(c,v)then return true end
if not(zZz.lX1 and zZz.lX1[1]==K)then
cx.cache,zZz.lX1=nil,nil
local o=ib(c,v,K)
if o==false then return end
cx.cache=o or mI(c,v,K)if cx.cache then return true end
zZz.lX1={K,coroutine.create(function()local F,e0
for Gv=0,3 do aq.lod=Gv;F,e0=lF(c,v);if#F<=800 then break end end
aq.lod=0
aq.out={}for k=1,36 do e0[k]=(e0[k]or 10)//1 end
return{key=K,out=F,tall=e0}end)}return
end
local pd=zZz.lX1[2]aq.co=pd
for B=1,DW do
local Y,o=coroutine.resume(pd)if not Y then zZz.lX1=nil;aq.lod=0;error(o,0)end
if o then
zZz.lX1=nil
cA(c,v,o)cx.cache=o
return true
end
end
end
end
do
local AL,Aj,Ar,F6,Fj,Fl,G,I,IY,J,M,P,W,X,Z,a,a6,aC,aU,aW,aX,bS,bZ,bg,bv,bw,cj,d8,dw,eE,fd,ge,h5,hW,ij,is,iv,ix,iy,iz,j0,jR,jS,k4,kC,kh,lL,lN,l_,lc,ls,mV,mZ,mm,oJ,oW,oZ,p3,pW,p_,pn,py,q0,qH,r4,sk,sq,uh,vZ,wR,wa,wb,wr,y,yH,yI,yW,y_,z5,zu,zv,zZz=Sim.coldEnv[2835]()
zOo[36]=function(h,m,b,pY)local ao={}if pY then Ar(ao,h,m,b/15)else y_(ao,h,m,b)end
bZ(ao)end
zOo[37]=function(j,h,m,n,nh,wz,dL)local function C(g,k)return bg(7,j,930+g+n)%k end
local ao={h-nh,m+n}for g=3,1,-1 do ao[#ao+1]=h-aW(nh*g/4)+C(g,5)-2;ao[#ao+1]=m+aW(n*g/4)-C(g+4,4)end
ao[#ao+1]=h;ao[#ao+1]=m
local function hG(br)return h+(br-m)*wz/n end
for g=1,4 do
local br=m+aW(n*g/4)-(g<4 and C(g+8,4)or 0)local qx=aW(hG(br))+(g<4 and C(g+12,4)-1 or 0)if dL and qx>dL(br)then break end
ao[#ao+1]=qx;ao[#ao+1]=br
end
for g=#ao-3,9,-2 do
ao[#ao+1],ao[#ao+2]=ao[g],ao[g+1]end
local cp=false
local hn=h
for g=0,n-5,3 do
if g%9==6 then hn=hn-2 elseif g>0 then hn=hn+(g%2==0 and 1 or 2)end
hn=P(h-2,M(hn,hG(m+g)-1))local ej=g<n*0.35 and n*0.62 or(n-g)*(0.55+C(g,5)/10)local et,bR=hn,m+g
while bR-m-g<ej and bR<m+n and not(dL and et+wz/n*2>dL(bR+2))do bR=bR+2;et=et+wz/n*1.7 end
local i,e,o,v=hn,m+g,et,bR
if cp then i,e,o,v=o,v,i,e end
cp=not cp
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aW(i),aW(e),aW(o),aW(v)end
if#ao>qH*2 then for g=#ao,qH*2+1,-1 do ao[g]=nil end end
bZ(ao)if n>26 then
local dA,dF=h-aW(nh*0.45),m+aW(n*0.55)
bZ({h-3,m+aW(n*0.2),h-5,m+aW(n*0.38),dA+3,dF-2,dA+2,dF+aW(n*0.2),dA-3,m+aW(n*0.9),dA+2,dF+aW(n*0.2),dA+5,m+aW(n*0.86),dA+3,dF-2})end
end
zOo[38]=function(h,m,r,b)local ao={}for g=0,8 do
local c=g/8
ao[#ao+1]=h-r+aW(2*r*c);ao[#ao+1]=m-aW(b*math.sin(3.14*c)*(1.12-0.24*c))end
for g=7,3,-1 do
local c=g/8
local bl,bA=h-r+2*r*c,m-b*math.sin(3.14*c)*(1.12-0.24*c)local L=b*(0.25+0.09*(g%3)+0.05*g)
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4],ao[k+5],ao[k+6]=aW(bl),aW(bA),aW(bl+3),aW(bA+L),aW(bl),aW(bA)end
bZ(ao)end
zOo[39]=function(h,m,r,b,n,gI)
zZz.gd0=zZz.gd0+1;aU.cut(h,m-b,r,b)local ao,cp={},false
for g=0,n do
local jt=aW(g*0.8)local i,e=h-2+jt,h+r+1-jt
if cp then i,e=e,i end
cp=not cp
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=i,m-b-g,e,m-b-g
end
bZ(ao)local s0=m-a6(b*0.55)bZ({h,m-b,h,m,h+r-1,m,h+r-1,m-b})
for g=1,gI or 1 do d8(h+aW(r*g/((gI or 1)+1))-1,s0-1,2,3)end
end
zOo[40]=function(h,m)local f9=h%4-2
return{h-5,m-3,h-2,m+2,h-2+f9,m-5,h,m+2,h+2+f9,m-4,h+2,m+2,h+5,m-3}end
zOo[41]=function(x,w,h,m)if x=='b'then k4(w,h-20,m-30,20,13,13);k4(w,h+21,m+4,19,13,13)
elseif x==0 then
local jy,dc=h+18,m-8
k4(w,h-9,m-38,48,24,25,function(br)return br<dc and 999 or jy-(br-dc)*15/30 end)k4(w,jy,dc,30,15,17)elseif x==1 then
local jy,dc=h-14,m-14
k4(w,jy,dc,36,20,20)k4(w,h+14,m-34,30,13,18)bZ({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})
else
k4(w,h,m-40,34,18,20)k4(w,h-19,m-2,26,15,14);k4(w,h+18,m,25,14,15)end
end
zOo[42]=function(x,h,m)local function r9(fq,f_,r,b,pj,bL)local ao,cp={},false
local function p(ay,w)return aW(h+fq+ay+w*0.45),aW(m+f_+w-ay*0.22)end
local function f(ay,w)local i,e=p(ay,w);ao[#ao+1]=i;ao[#ao+1]=e end
f(0,0);f(r,0);f(r,b);f(0,b);f(0,0)for g=bL,(pj and r or b)-1,bL do
local i,e=pj and g or 0,pj and 0 or g
local o,v=pj and g or r,pj and b or g
if cp then i,e,o,v=o,v,i,e end
cp=not cp
f(i,e);f(o,v)
end
bZ(ao)end
r9(-34,-12,26,17,x,4);r9(-4,-20,30,18,not x,3);r9(-24,10,22,17,not x,99);r9(3,3,25,18,x,5)end
zOo[43]=function(j,h,m,ms)local qu=J(j)local function n(g,k)return fd(j,900+g,k)-1 end
if qu==0 then
local i,e=n(1,24)-12,n(2,16)-8
Z(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});Z(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})if fd(j,71,30)==1 then
Z(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})Z(h,m-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif qu then
for g=-2,2 do local L=24-math.abs(g)*5+n(g+5,6);Z(h+n(g+9,8)-4,m+g*8,{-L,0,L,0})end
if F6(j)then Z(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local lc,j3=G(j),aC(j)local pe=dw(j)==1
if ms then
if lc==3 then local w=fd(j,899,4);ij('mb'..w,h,m,p3,'b',w,h,m)elseif j3==1 then
oJ({{h-27,m-8,14,not pe and n(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not pe and n(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})elseif lc==2 then kh(h-18,m-12,13,9);kh(h+18,m+20,13,8)
elseif j3==2 then Z(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});Z(h,m,{10,22,26,13,30,16,14,25,10,22})elseif j3==3 then oJ({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if lc==3 then
local x,w=n(3,3),fd(j,899,4)ij('m'..x..w,h,m,p3,x,w,h,m)
if j3==1 then oJ({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif j3==1 then
local O={}local bO=lc==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if lc==2 then kh(h-12,m-20,18,12);kh(h+17,m-16,15,10)end
for p,ss in ipairs(bO)do
for g=1,ss[2]do
local sN=h+(g-(ss[2]+1)/2)*ss[3]+(p%2==0 and 4 or-4)+n(p*7+g,5)-2
O[#O+1]={aW(sN),m+ss[1]+n(p*5+g,5)-2,13+n(p*3+g,4),not pe and n(p*11+g,4)==0}end
end
oJ(O)elseif lc==2 then
kh(h+4,m-12,22,13);kh(h-16,m+8,19,12)
kh(h+18,m+12,18,11)if j3==3 then oJ({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif j3==2 then Z(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif j3==2 then
local x=n(4,2)==0
ij(x and'p1'or'p2',h,m,lN,x,h,m)if n(5,3)==0 then ij('farm',h-18,m+20,yW,h-18,m+20)else oJ({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif j3==3 then
py(h-24+n(0,7)-3,m-10+n(6,6)-3)py(h+24+n(2,7)-3,m-6+n(8,6)-3)py(h+15+n(4,7)-3,m+18+n(10,6)-3)py(h+4+n(1,7)-3,m-20+n(7,6)-3)py(h-10+n(3,7)-3,m+12+n(9,6)-3)if n(8,3)>0 then
bv(h-18,m+26,13,true)bv(h+3,m+2,14,true)
end
elseif j3==4 then
for g=0,2 do
local bX,b4=h+({-8,8,-10})[g+1],m+({-16,2,20})[g+1]Z(bX,b4,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for g=0,3 do
local bX,b4,l=h+({-18,12,-6,22})[g+1],m+({-6,-14,20,14})[g+1],1+n(g+3,2)*0.3
local ao={}for B,w in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ao[#ao+1]=aW(w*l)end
Z(bX,b4,ao)end
end
end
zOo[44]=function(O,h,m,aH)local F={}if aH then
for g=1,#O do local i,e=O[g][1],O[g][2];F[g]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function EA(f,p)local ao={}for g=0,4 do
local c=g/4
ao[g+1]={(1-c)^2*f[1]+2*c*(1-c)*h+c*c*p[1],(1-c)^2*f[2]+2*c*(1-c)*m+c*c*p[2]}end
return ao
end
if#O==1 then return{{O[1],{h,m}}}end
F[1]=EA(O[1],O[2])local ct=F[1][3]
for g=3,#O do F[g-1]={O[g],ct}end
return F
end
zOo[45]=function(ao)local F,bm={aW(ao[1]),aW(ao[2])},3
for g=1,#ao-3,2 do
local cd,ce,bX,b4=ao[g],ao[g+1],ao[g+2]-ao[g],ao[g+3]-ao[g+1]local ej=(bX*bX+b4*b4)^0.5
while bm<ej do
local i,e=cd+bX*bm/ej,ce+b4*bm/ej
local eO,cZ=-b4*3/ej,bX*3/ej
local k=#F
F[k+1],F[k+2]=aW(i),aW(e)F[k+3],F[k+4]=aW(i+eO),aW(e+cZ)F[k+5],F[k+6]=aW(i-eO),aW(e-cZ)F[k+7],F[k+8]=aW(i),aW(e)if#F>(qH-4)*2 then bZ(F);F={aW(i),aW(e)}end
bm=bm+6
end
bm=bm-ej
end
F[#F+1],F[#F+2]=aW(ao[#ao-1]),aW(ao[#ao])bZ(F)end
zOo[46]=function(cV,fJ,f2)
local m3,bF,aE=l_(),l_(),l_()local p5,p4,ho=pW(),pW(),{}local bu,ms={},{}local ek=bw.net()local function as(dk)return function(i,e,o,v)hW(dk,i,e,o,v)end end
local fg=zZz.ee8 or zZz.e69==wR
local a2,aY=zZz.fF3+(fg and 0 or 26),zZz.fF3+(fg and 480 or 453)
zZz.dn14={}if zZz.ee8 then
for e=P(0,(zZz.gt4-112)//69),M(bw.h-1,(zZz.g66+112)//69)do
for i=P(0,(zZz.fF3-152)//80),M(bw.w-1,(zZz.g55+112)//80+1)do
local h,m=i*80+e%2*40,e*69
if h>=zZz.fF3-112 and h<=zZz.g55+112 and m>=zZz.gt4-112 and m<=zZz.g66+112 then
zZz.dn14[#zZz.dn14+1]={h,m,bw.idx(i,e),h<zZz.fF3-52 or h>zZz.g55+52 or m<zZz.gt4-52 or m>zZz.g66+52}
end
end
end
else
for j=1,bw.w*bw.h do
local h,m=zv(j)local ay,w=h-zZz.fF3,m-zZz.gt4+eE
if ay>=0 and ay<(fg and 481 or 480)and w>=107 and w<=(fg and 600 or 530)then zZz.dn14[#zZz.dn14+1]={h,m,j}end
end
end
if X.sides~=a.st then zZz.jI15,X.sides={},a.st end
if X.ways~=ek then zZz.kz16,X.ways={},ek end
for g=1,#zZz.dn14 do
local h,m,j,bB=zZz.dn14[g][1],zZz.dn14[g][2],zZz.dn14[g][3],zZz.dn14[g][4]local dQ=zZz.jI15[j]or vZ(j)if bB then dQ=dQ&63 end
if dQ~=0 then
for v=1,6 do
local Bx,m3,lP=dQ>>v-1&1==1,dQ>>v+5&1==1,dQ>>v+11&1==1
local C=(Bx or m3 or lP)and bS(j,v)
local K=C and pn(j,C)if K and not bu[K]then
bu[K]=true
local u=v%6+1
local aY,az,dl,dm=h+ix[v],m+iy[v],h+ix[u],m+iy[u]if m3 then sk(p5,aY,az,dl,dm)end
if lP and not bB then
q0(aY+(dl-aY)/5,az+(dm-az)/5,dl-(dl-aY)/5,dm-(dm-az)/5,true)
end
if Bx then
sk(p4,aY,az,dl,dm)local hx,s0=h,m
if J(j)==nil then hx,s0=h+ix[v]+ix[u],m+iy[v]+iy[u]end
for p=1,2 do
local cu,bJ=p==1 and aY or dl,p==1 and az or dm
local iS=(cu+2048)*8192+bJ+2048
local l=ho[iS]or{0,0,cu,bJ};ho[iS]=l
l[1],l[2]=l[1]+(hx-cu)/46,l[2]+(s0-bJ)/46
end
ho[#ho+1]={aY,az,dl,dm}end
end
end
end
local jP=bB and 0 or zZz.kz16[j]or wr(j,ek)if jP~=0 then
local ig,sp={},{}for v=1,6 do
if jP>>v-1&65~=0 then
local u=v%6+1
local Z={h+(ix[v]+ix[u])/2,m+(iy[v]+iy[u])/2}if jP>>v-1&1==1 then ig[#ig+1]=Z;ms[j]=true end
if jP>>v+5&1==1 then sp[#sp+1]=Z end
end
end
local aH=bw.owner(j)if#ig>0 and I.on[2]then
for B,f in ipairs(zu(ig,h,m,aH))do
AL(bF,mV(f,2.5));AL(bF,mV(f,-2.5))end
end
if#sp>0 and I.on[3]then
for B,f in ipairs(zu(sp,h,m,aH))do
IY(mV(f,8))
end
end
end
end
lL(bF)bF,bu,p5.id,p4.id=nil,nil,nil,nil
if not zZz.ee8 and p5.n+p4.n>24 then a.collect()end
sq(p5,function(i,e,o,v)hW(m3,i-1,e-1,o-1,v-1);hW(m3,i+1,e+1,o+1,v+1)end,3)sq(p4,function(i,e,o,v)hW(aE,i,e,o,v);hW(aE,i,e+1,o,v+1)end,2.5)
lL(aE);lL(m3)aE,m3,p5,p4=nil,nil,nil,nil
if not zZz.ee8 and#ho>0 then a.collect()end
for p=5,15,5 do
if#ho==0 then break end
local n,ja=pW(),l_()for B,l in ipairs(ho)do
local i,e=ho[(l[1]+2048)*8192+l[2]+2048],ho[(l[3]+2048)*8192+l[4]+2048]
local zK,mL=P(0.3,(i[1]^2+i[2]^2)^0.5),P(0.3,(e[1]^2+e[2]^2)^0.5)sk(n,i[3]+i[1]/zK*p,i[4]+i[2]/zK*p,e[3]+e[1]/mL*p,e[4]+e[2]/mL*p)end
sq(n,p==15 and function(i,e,o,v)if a6(i+e)%3>0 then hW(ja,i,e,o,v)end end or as(ja),1)lL(ja)
end
ho=nil
if not zZz.ee8 then a.collect()end
local hE={}local f9=0
while f9<2 and not zZz.ee8 do
local bW=0
for g=1,#zZz.dn14 do
local h,j=zZz.dn14[g][1],zZz.dn14[g][3]local z=bw.owner(j)if z and h>=a2 and h<=aY then bW=bW+wa(hE,wb(a.st.towns[z],j,f9,fJ))[2]end
end
if zZz.gd0+bW<=zZz.e69-40 then break end
f9=f9+1
end
local eL,js,h9
for g=1,#zZz.dn14 do
local h,m,j=zZz.dn14[g][1],zZz.dn14[g][2],zZz.dn14[g][3]local z=bw.owner(j)if z and(zZz.ee8 and not zZz.dn14[g][4]or not zZz.ee8 and h>=a2 and h<=aY)then Fl(h,m,hE,wb(a.st.towns[z],j,f9,fJ))end
if j==fJ then eL,js,h9=h,m,z end
if f2 then
for v=1,3 do
local C=bS(j,v)if C and f2[pn(j,C)]then
local nd,ne=ix[v]+ix[v%6+1],iy[v]+iy[v%6+1]for b=0,3 do
local cu,bJ=aW(h+nd*b/4),aW(m+ne*b/4)if cu>zZz.fF3+3 and cu<zZz.g55-3 and bJ>zZz.gt4+3 and bJ<zZz.g66-3 then d8(cu-2,bJ-2,5,5)end
end
end
end
end
end
hE=nil
zZz.lo13={}local k=#zZz.dn14
local zH=1
if not zZz.ee8 then for B,p in ipairs({17,19,23})do if k%p~=0 then zH=p;break end end end
local dM=a.memKB()for A=1,k do
if zZz.gd0>=zZz.e69 and not zZz.ee8 then break end
if A%4==0 and a.memKB()>dM+96 then a.collect();dM=a.memKB()end
local o=zZz.dn14[(A*zH)%k+1]local h,m,j=o[1],o[2],o[3]if not o[4]and(fg or h-zZz.fF3>=34 and h-zZz.fF3<=445)and not bw.owner(j)and(I.on[4]or J(j)~=nil)then
Fj(j,h,m,ms[j])end
end
zZz.lo13=nil
if zZz.ee8 then return end
local ay,w=zZz.ey7[1],zZz.ey7[2]is()for g=1,#zZz.dn14 do local o=zZz.dn14[g];o[1],o[2]=o[1]+ay,o[2]+w end
a2,aY=a2+ay,aY+ay
if eL then eL,js=eL+ay,js+w end
if eL and eL>16 and eL<463 then z5(eL,js-(h9 and 16 or 0))end
for g=1,#zZz.dn14 do
local h,m,j=zZz.dn14[g][1],zZz.dn14[g][2],zZz.dn14[g][3]local z=bw.owner(j)if I.on[1]and z and a.st.towns[z].cells[1]==j and m>=107 and m<=530 and h>=a2 and h<=aY then
local ab=y.name(a.st.towns[z])local r=M(150,a.U.width(ab,17)+14)local a_=m+18;local ba=W(h-r//2,6,(a_>298 and 416 or 474)-r)aU.cut(ba-1,a_-1,r+2,26);aU.box(ba,a_,r,24);aU.box(ba+1,a_+1,r-2,22)aX(ba+7,a_+2,ab,17)end
end
end
zOo[47]=function(cV)
local e4=bw.w*bw.h
for k=1,e4 do
if zZz.gd0>=zZz.e69 and not zZz.ee8 then break end
local j=(k*37)%e4+1
if I.on[4]and J(j)==nil and not bw.owner(j)then
local h,m=cV(j)if G(j)==3 then bZ({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aC(j)==1 then
if j%2==0 then bZ({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(j)==2 then if j%2==0 then bZ({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
end
zOo[48]=function(fJ,f2,a3)local dA,dF=460/bw.w,452/bw.h
local bF,m1=l_(),l_()local l4,kw=pW(),pW()local ek=bw.net()if X.sides~=a.st then zZz.jI15,X.sides={},a.st end
if X.ways~=ek then zZz.kz16,X.ways={},ek end
local et,bR={},{}for v=1,6 do et[v],bR[v]=ix[v]*dA/80,iy[v]*dF/69 end
local function cV(j)local h,m=p_(j,dA,dF)return aW(h),aW(m)end
if a3==4 then return lc(cV)end
for j=1,bw.w*bw.h do
local h,m=p_(j,dA,dF)
local dQ,jP=zZz.jI15[j]or vZ(j),zZz.kz16[j]or wr(j,ek)if dQ&29127~=0 or jP&455~=0 then for v=1,3 do
local u,l,w=v+1,dQ>>v-1,jP>>v-1
if a3==3 and l&65==64 or a3~=3 and l&(a3==1 and 4096 or a3==2 and 1 or 4161)~=0 then
local aY,az,dl,dm=h+et[v],m+bR[v],h+et[u],m+bR[u]
if a3~=1 and l&65~=0 then sk(l&1==1 and l4 or kw,aY,az,dl,dm)end
if(a3 or 1)==1 and l&4096~=0 then q0(aY+(dl-aY)/4,az+(dm-az)/4,dl-(dl-aY)/4,dm-(dm-az)/4,false)end
end
if(a3 or 1)==1 and w&65~=0 then
local i_,hS=h+et[v]+et[u],m+bR[v]+bR[u]if I.on[2]and w&1==1 then
hW(bF,h,m,i_,hS)hW(bF,h,m,h,m+1);hW(bF,h,m+1,i_,hS+1)end
if I.on[3]and w&64~=0 then
hW(m1,h+2,m+3,i_+2,hS+3)local jy,dc=(h+i_)/2+2,(m+hS)/2+3
hW(m1,jy,dc,jy-(hS-m)*0.2,dc+(i_-h)*0.2)end
end
end end
if(a3 or 1)==1 and J(j)==1 then bZ({aW(h-dA/3),aW(m),aW(h+dA/3),aW(m)})end
end
lL(bF);lL(m1)bF,m1,l4.id,kw.id=nil,nil,nil,nil
if not zZz.ee8 then a.collect()end
local function Cz(l2,Ff)local dk=l_()sq(l2,function(i,e,o,v)hW(dk,i,e,o,v)if Ff then hW(dk,i,e+1,o,v+1)end
if#dk.pos>=240 then
lL(dk);dk=l_()if not zZz.ee8 then a.collect()end
end
end,1,3)lL(dk)end
Cz(l4,true)l4=nil
if not zZz.ee8 then a.collect()end
Cz(kw,false)kw=nil
if a3==2 or a3==3 then return end
if not zZz.ee8 then a.collect()end
for z,c in ipairs(a.st.towns)do
local h,m=cV(c.cells[1])local bK=y.pop(c)local bs=bK>=1200
d8(h-(bs and 3 or 2),m-(bs and 3 or 2),bs and 7 or 5,bs and 7 or 5)if z==1 then zZz.gd0=zZz.gd0+1;aU.box(h-6,m-6,13,13)end
end
for j=1,bw.w*bw.h do
local h,m=cV(j)if f2 then for v=1,3 do local C=bS(j,v);if C and f2[pn(j,C)]then d8(h-1,m-1,4,4)end end end
end
for e=1,bw.h-1,2 do
local ao={}for i=0,bw.w do
local j=i<bw.w and bw.idx(i,e)if j and J(j)==0 then
local h,m=p_(j,dA,dF)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aW(h-dA*0.25),aW(m+1),aW(h+dA*0.25),aW(m-1)else bZ(ao);ao={}end
end
end
if a3==1 then return end
lc(cV)if zZz.ee8 then return end
if fJ then local h,m=cV(fJ);z5(h,m)end
for z,c in ipairs(a.st.towns)do
if I.on[1]and(y.pop(c)>=1200 or c.cells[1]==fJ or I.shot and c.cells[1]==I.shot.from)then
local h,m=cV(c.cells[1])
local ab=y.name(c)local r=a.U.width(ab,14)+6
local ba,a_=W(h-r//2,2,478-r),M(m+8,ge-16)aU.cut(ba,a_,r,17);aX(ba+3,a_,ab,14)end
end
end
zOo[49]=function(g,h,m)
local r,b=g:match('(%d+)_(%d+)');Aj(h,m,math.tointeger(tonumber(r)),math.tointeger(tonumber(b)))end
zOo[50]=function(g,h,m)
local x=g:sub(1,1);p3(math.tointeger(tonumber(x))or x,math.tointeger(tonumber(g:sub(2))),h,m)end
zOo[51]=function(a2,bi,aY,az)if not zZz.ll11 then return end
if not zZz.b821 then
zZz.b821={}for k,p in ipairs(oZ)do for g,w in ipairs(p[6])do zZz.b821[p[5]:format(w)]=k*64+g end end
end
local O,xN={},{}local function dG(ab)if not xN[ab]and not zZz.qg10[ab]and zZz.b821[ab]then xN[ab]=true;O[#O+1]=ab end end
if not next(zZz.qg10)then
for ab,Z in pairs(zZz.b821)do if Z<6*64 then O[#O+1]=ab end end
table.sort(O)end
local ek=bw.net()for e=P(0,(bi-52)//69),M(bw.h-1,(az+52)//69+1)do
for i=P(0,(a2-92)//80),M(bw.w-1,(aY+52)//80+1)do
local j=bw.idx(i,e)local z=bw.owner(j)if z then dG('t_'..wb(a.st.towns[z],j,0))elseif J(j)==nil and G(j)==3 then
dG('m'..((zZz.kz16[j]or wr(j,ek))&63~=0 and'b'or fd(j,903,3)-1)..fd(j,899,4))
end
end
end
if#O==0 then return end
for L,fI in ipairs({zZz.ll11,zZz.d_19.img})do
local a3={}for B,ab in ipairs(O)do if oZ[zZz.b821[ab]//64].layer==L then a3[#a3+1]=ab end end
if#a3>0 then
zZz.sg12=true
local Y,be=pcall(r4,fI,function(t)for B,ab in ipairs(a3)do
local k,g=zZz.b821[ab]//64,zZz.b821[ab]%64
local p=oZ[k]local h,m=p.at[g]%1024,p.at[g]//1024
is(h,m,h+p[1]-1,m+p[2]-1,oW,t)p[7](p[6][g],h+p[3],m+p[4])end
end)zZz.sg12=false
if not Y then error(be,0)end
for B,ab in ipairs(a3)do
local p=oZ[zZz.b821[ab]//64]
local Z=p.at[zZz.b821[ab]%64]local h,m=Z%1024,Z//1024
zZz.qg10[ab]={h,m,p[1],p[2],p[3],p[4],{src={x=h,y=m,w=p[1],h=p[2]}},fI}end
end
end
end
zOo[52]=function(a2,bi,aY,az)local f8=a2//jS
if aY//jS>f8 then
cj(a2,bi,f8*jS+jS-1,az)return cj(f8*jS+jS,bi,aY,az)end
if X.ways~=bw.net()then zZz.kz16,X.ways={},bw.net()end
zZz.cn1=a.st.seed
mZ(iz+a2*kC,mm+bi*jR,iz+(aY+1)*kC-1,mm+(az+1)*jR-1)
r4(zZz.fB20[f8%2+1],function(t)local O={}for C=bi//h5,az//h5 do O[#O+1]=-iz-jS*kC*f8;O[#O+1]=-mm-h5*jR*C end
is(iz+a2*kC,mm+bi*jR,iz+(aY+1)*kC-1,mm+(az+1)*jR-1,O,t)aU.cut(zZz.fF3,zZz.gt4,zZz.g55-zZz.fF3+1,zZz.g66-zZz.gt4+1)yH()end)zZz.fB20.whole={}
for m=bi,az do for h=a2,aY do zZz.fB20.have[m%h5*iv+h%iv+1]=m*256+h end end
end
zOo[53]=function(e4)if X.sides~=a.st then zZz.jI15,X.sides={},a.st end
if not zZz.d_19.done then
local k,e9=0,bw.w*bw.h
for j=1,e9 do
if not zZz.jI15[j]then vZ(j);k=k+1;if k>=200 and not e4 then return end end
end
zZz.d_19.done=0
if not e4 then return end
end
for a3=zZz.d_19.done+1,e4 and 4 or zZz.d_19.done+1 do
r4(zZz.d_19.img,function(t)is(0,eE,479,ge,{0,-eE},t)if a3==1 then aU.cut(0,eE,480,ge-eE+1)end
yI(nil,nil,a3)end)zZz.d_19.done=a3
end
if zZz.d_19.done==4 then zZz.d_19.done,zZz.d_19.key=nil,zZz.fB20.key end
end
zOo[54]=function(t,bs,cV,fJ,f2)if f2 then
for j=1,bw.w*bw.h do
for v=1,3 do
local C=bS(j,v)if C and f2[pn(j,C)]then
local h,m=I.spot(j,bs,cV)if bs then t:rect(h-1,m-1,4,4,ls)
else
local nd,ne=ix[v]+ix[v%6+1],iy[v]+iy[v%6+1]for b=0,3 do
local cu,bJ=aW(h+nd*b/4),aW(m+ne*b/4)if cu>3 and cu<476 and bJ>eE+3 and bJ<ge-3 then t:rect(cu-2,bJ-2,5,5,ls)end
end
end
end
end
end
end
if fJ then
local h,m=I.spot(fJ,bs,cV)if not bs and bw.owner(fJ)then m=m-16 end
if h>16 and h<463 and m>eE and m<ge then uh(t,{h-14,W(m-27,eE,ge-29)})end
end
if not I.on[1]then return end
for B,c in ipairs(a.st.towns)do
local o=c.cells[1]local h,m=I.spot(o,bs,cV)if bs then
if y.pop(c)>=1200 or o==fJ or I.shot and o==I.shot.from then
local ab=y.name(c)
local r=a.U.width(ab,14)+6
local ba,a_=W(h-r//2,2,478-r),M(m+8,ge-16)t:rect(ba,a_,r,17,j0);t:text(ba+3,a_,ab,{font=a.U.font(14)})end
elseif h>=0 and h<=480 and m>=107 and m<=530 then
local ab=y.name(c)local r=M(150,a.U.width(ab,17)+14)
local a_=m+18;local ba=W(h-r//2,6,(a_>298 and 416 or 474)-r)t:rect(ba-1,a_-1,r+2,26,j0);t:rect(ba,a_,r,24);t:rect(ba+1,a_+1,r-2,22)t:text(ba+7,a_+2,ab,{font=a.U.font(17)})end
end
end
end
do
local E,I,J,a,aS,cx,d,gf,nv,s,y,zZz=Sim.coldEnv[2837]()
zOo[55]=function()local q,b=a.st,a.st.hero
local bh=E.town()I.pin=bh.cells[1]I.center=I.center or I.pin
local x9
local function hQ(t)x9(t)
I.draw(t)s.hit(0,82,480,494,function(h,m)local j=I.hexAt(h,m)if not j then return end
I.sel=j
if I.big then I.big=false;I.center=j end
end)local dQ={{function(h,m)I.pic(t,'flag',h,m)end,s.link('spots')},{function(h,m)I.pic(t,'layers',h,m)end,s.link('layers')},
{function(h,m)t:rect(h-10,m-1,21,3,{fill=true});t:rect(h-1,m-10,3,21,{fill=true})end,function()if I.big then I.big=false;I.center=I.sel or I.pin;return end
local z=J.owner(I.sel or I.pin)if z==bh.id then s.openWard(y.wardAt(bh,I.sel or I.pin))elseif z then a.note(d(-860))
else a.note(d(-861))end
end},{function(h,m)t:rect(h-10,m-1,21,3,{fill=true})end,function()I.big=true end},{function(h,m)I.pic(t,'aim',h,m)end,function()I.big=false;I.center=I.pin;I.sel=nil end}}
for g,e in ipairs(dQ)do
local a_=327+49*(g-1)s.paper(422,a_,52,45);s.round(422,a_,51,44)e[1](448,a_+22)s.hit(422,a_,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for j=1,3 do s.fill(427+j*9,313-j*8,6,j*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function x9(t)local dO=I.sel or I.pin
local z=J.owner(dO)s.paper(0,577,480,128)gf(t,582,118)if a.said then
local cf=s.wrap(a.said,17,440)for g=1,math.min(#cf,5)do s.text(20,588+(g-1)*21,cf[g],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local c=q.towns[z]local bK=y.pop(c)I.pic(t,bK<200 and'hut'or'place',42,640)t:rect(76,592,1,98,{fill=true})s.bold(88,590,y.name(c),22)s.text(88,620,a.F(d(-862),y.class(c),bK),17)if z==bh.id then
local v=y.wardAt(c,dO)s.text(88,644,d(-863),17)s.text(88,666,a.Civic.ward(c,v),16)aS(t,316,596,146,90,d(-864),function()s.openWard(v)end,true)else
local aF=J.reach(bh.id)[z]s.text(88,644,aF and a.F(d(-865),a.span(aF))or d(-866),17)
local aX=a.Civic.ward(c,y.wardAt(c,dO))s.text(88,666,aX..(y.rail(c)and d(-867)or''),16)aS(t,316,596,146,90,d(-868),function()s.go('trip',z)end,true)end
else
local o=J.raw(dO)I.pic(t,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
t:rect(76,592,1,98,{fill=true})local aU=a.Wild
local m6=aU.found(dO)s.bold(88,590,s.clip(m6 and aU.spotName(m6)or a.T(nv[o]),22,o~='s'and o~='l'and 220 or 370),22)if o~='s'and o~='l'then
s.text(88,620,s.pick(222,16,d(-869),d(-870)),16)
s.text(88,644,a.F(d(-871),aU.far(dO)*J.KM),16)aS(t,316,596,146,90,d(-872),function()aU.start(dO)end,true)return
end
s.text(88,620,d(-869),17)s.text(88,644,s.pick(384,16,d(-873),d(-874)),16)
end
end
return{{'img',0,hQ}}end
zOo[56]=function()if I.shot or I.quick or not cx.quick()then return end
local c=E.town()local v=c and(zZz.p11==c.id and c.cells[zZz.hw0]and zZz.hw0 or 1)if c and cx.stale(c,v)then return function()cx.step(c,v)end,d(-941),'spare'end
end
end
Sim.ov=zOo error('',0)
