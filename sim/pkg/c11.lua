local zOo={}
do
local DY,De,I8,M,P,a6,aF,aW,ab,af,ap,d9,fQ,kb,mY,zZz=Sim.coldEnv[2833]()
zOo[1]=function(r,b,bl,bA)zZz.eM6,zZz.jr9,zZz.fo8,zZz.fX7=r,b,bl,bA end
zOo[2]=function(bz)zZz.ko11,zZz.uu10=bz and{}or nil,{}end
zOo[3]=function(f,k,cY,fP)local p={}local cd,ce=f[1],f[2]if fP then cd,ce=f[k-1],f[k]end
local cf=fP and{p}or{}
if not fP and ce<=cY then p[1],p[2]=cd,ce;cf[1]=p end
for g=fP and 1 or 3,k-1,2 do
local a9,a2=f[g],f[g+1]if(ce<=cY)~=(a2<=cY)then
local h=aW(cd+(a9-cd)*(cY-ce)/(a2-ce))if not fP and ce>cY then p={};cf[#cf+1]=p end
p[#p+1]=h;p[#p+1]=cY
end
if a2<=cY then p[#p+1]=a9;p[#p+1]=a2 end
cd,ce=a9,a2
end
return cf
end
zOo[4]=function(u,cY)local O,ck=zZz.ko11,zZz.uu10
for g=#O,1,-1 do
local f=O[g]O[g]=nil
local k,p=#f,{}local ej,ft,eR,fC=1e9,-1e9,1e9,-1e9
for C=1,k,2 do
local h,m=(f[C]+0.5)//1|0,(f[C+1]+0.5)//1|0
if h<ej then ej=h end;if h>ft then ft=h end;if m<eR then eR=m end;if m>fC then fC=m end
p[C],p[C+1]=h,m
end
if ft>=0 and ej<480 and fC>=0 and eR<=cY then
for B,a3 in ipairs(fC>cY and DY(p,k,cY,ck[g])or{p})do
local A=#a3
if ck[g]then if A>=6 then u:polygon(a3,De)end
elseif A<=256 then if A>=4 then u:polyline(a3)end
else for i=1,A-3,254 do u:polyline(table.move(a3,i,M(i+255,A),1,{}))end end
end
end
ck[g]=nil
end
end
zOo[5]=function(cd,ce,a9,a2,H,b,k,r)
local f={}local el=a9-cd
for g=1,k do
local o=cd+el*g/(k+1)-r/2
for p=0,r-1 do
local h=o+p
local m=ce+(a2-ce)*(h-cd)/el-H
local i,e=m,m-b
if p%2==1 then i,e=e,i end
f[#f+1]=h;f[#f+1]=i;f[#f+1]=h;f[#f+1]=e
end
if r%2==1 then local h=o+r-1;f[#f+1]=h;f[#f+1]=ce+(a2-ce)*(h-cd)/el-H end
end
if#f>=4 then af(f)end
end
zOo[6]=function(bd,b4,aS,be,go,er,D)D=D or{}local hk,gz=ab(bd,be,go);local jw,da=ab(aS,be,go);local hn,oq=ab(aS,b4,go)local b=er-go
local x=D.fl or 1
local us=b/x
local I4=P(2,M(D.wh or 5,a6(us*0.5)))if(D.nl or 0)>0 then for g=0,x-1 do I8(hk,gz,jw,da,g*us+us*0.32,I4,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then kb(jw,da,hn,oq,hn,oq-b,jw,da-b,D.dark or 3)end
aF({bd,be,go,aS,be,go,aS,b4,go,aS,b4,er,aS,be,er,aS,be,go,aS,be,er,bd,be,er,bd,be,go})fQ({bd,be,go,aS,be,go,aS,b4,go,aS,b4,er,aS,be,er,bd,be,er})end
zOo[7]=function(bd,b4,aS,be,H,gi)
gi=gi or 0.06
aF({bd,be,H,bd,b4,H,aS,b4,H,aS,be,H,bd,be,H})if gi>0 then aF({bd+gi,be-gi,H,bd+gi,b4+gi,H,aS-gi,b4+gi,H,aS-gi,be-gi,H,bd+gi,be-gi,H})end
fQ({bd,be,H,bd,b4,H,aS,b4,H,aS,be,H})end
zOo[8]=function(bd,b4,aS,be,H,n,tE,bM)
local t=0.035
bd,b4,aS,be=bd-t,b4-t,aS+t,be+t
bM=bM or 3
if tE=='v'then
local A=(bd+aS)/2
mY({aS,be,H},{aS,b4,H},{A,b4,H+n},{A,be,H+n},P(2,bM-1))aF({bd,be,H,aS,be,H,A,be,H+n,bd,be,H,A,be,H+n,A,b4,H+n,aS,b4,H,aS,be,H})fQ({bd,be,H,aS,be,H,aS,b4,H,A,b4,H+n,A,be,H+n})
else
local A=(b4+be)/2
mY({bd,be,H},{aS,be,H},{aS,A,H+n},{bd,A,H+n},bM+2)mY({aS,be,H},{aS,b4,H},{aS,A,H+n},{aS,A,H+n},2)aF({aS,b4,H,aS,be,H,aS,A,H+n,aS,b4,H,aS,be,H,bd,be,H,bd,A,H+n,aS,A,H+n})fQ({bd,be,H,aS,be,H,aS,b4,H,aS,A,H+n,bd,A,H+n})
end
end
zOo[9]=function(bd,b4,aS,be,H,n,bM)local t=0.035
bd,b4,aS,be=bd-t,b4-t,aS+t,be+t
local nQ,nR=aS-bd,be-b4
local i,e,o,v
if nQ>=nR then i,e,o,v=bd+nR/2,b4+nR/2,aS-nR/2,b4+nR/2 else i,e,o,v=bd+nQ/2,be-nQ/2,bd+nQ/2,b4+nQ/2 end
bM=bM or 3
local r0,k6={i,e,H+n},{o,v,H+n}if nQ>=nR then
mY({bd,be,H},{aS,be,H},k6,r0,bM+2);mY({aS,be,H},{aS,b4,H},k6,k6,2)aF({bd,be,H,aS,be,H,aS,b4,H,o,v,H+n,aS,be,H,o,v,H+n,i,e,H+n,bd,be,H})fQ({bd,be,H,aS,be,H,aS,b4,H,o,v,H+n,i,e,H+n})else
mY({bd,be,H},{aS,be,H},r0,r0,bM+2);mY({aS,be,H},{aS,b4,H},k6,r0,2)
aF({bd,be,H,aS,be,H,aS,b4,H,o,v,H+n,i,e,H+n,aS,be,H,i,e,H+n,bd,be,H})fQ({bd,be,H,aS,be,H,aS,b4,H,o,v,H+n,i,e,H+n})end
end
zOo[10]=function(az,w,n,gj,go,er,bY,rb)local h,m=ab(az,w,0)local g=zZz.jr9/zZz.eM6
local f={}local function xJ(bl,bA,ku,aO,ar,k)for p=0,k do local i=aO+(ar-aO)*p/k;f[#f+1]=bl+ku*math.cos(i);f[#f+1]=bA+ku*g*math.sin(i)end end
local k=n>=7 and 8 or 4
if bY=='dome'or bY=='cone'then
local p={}local b=bY=='dome'and gj or gj*2
if bY=='dome'then for C=0,8 do local i=math.pi*(1-C/8);p[#p+1]=h+gj*math.cos(i);p[#p+1]=m-er-b*math.sin(i)end
else p={h-gj-1,m-er,h,m-er-b,h+gj+1,m-er}end
for C=1,M(4,a6(gj/2))do local i=C/(a6(gj/2)+1);local c=bY=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+gj*i;p[#p+1]=m-er+1;p[#p+1]=h+gj*i;p[#p+1]=m-er-b*c;p[#p+1]=h+gj*i;p[#p+1]=m-er+1 end
af(p)local A={}if bY=='dome'then for C=0,8 do local i=math.pi*(1-C/8);A[#A+1]=h+gj*math.cos(i);A[#A+1]=m-er-b*math.sin(i)end else A={h-gj-1,m-er,h,m-er-b,h+gj+1,m-er}end
d9(A)else
xJ(h,m-er,gj,0,2*math.pi,2*k);af(f);d9(f);f={}end
if(rb or 2)>0 and n>=2 then
local p,co={},false
local i=n*0.25
while i<n do
local c=i/n
local bq=(1-c*c)^0.5*g
local aY,aA,dk,dl=h+i,m-go+n*bq,h+gj*c,m-er+gj*bq
if co then aY,aA,dk,dl=dk,dl,aY,aA end
co=not co
p[#p+1]=aY;p[#p+1]=aA;p[#p+1]=dk;p[#p+1]=dl
i=i+(rb or 2)+ap.lod
end
if#p>=4 then af(p)end
end
f={h-gj,m-er}xJ(h,m-go,n,math.pi,0,k)f[#f+1]=h+gj;f[#f+1]=m-er
af(f);d9(f)end
zOo[11]=function(az,w,H,b)
local h,m=ab(az,w,H)af({h,m,h,m-b,h+8,m-b+1,h+8,m-b+5,h,m-b+5,h,m-b+2,h+8,m-b+3})end
zOo[12]=function(az,w,H,l)local h,m=ab(az,w,H)af({h,m,h,m-l,h,m-l*0.65,h-l*0.3,m-l*0.65,h+l*0.3,m-l*0.65})end
zOo[13]=function(az,w,H,l)local h,m=ab(az,w,H)local i=l/2
local f={}for p=-1,1 do f[#f+1]=h-i+2;f[#f+1]=m+p;f[#f+1]=h+i-2;f[#f+1]=m+p end
af(f);f={}for p=-1,1 do f[#f+1]=h+p;f[#f+1]=m-i+2;f[#f+1]=h+p;f[#f+1]=m+i-2 end
af(f)f={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}af(f);d9(f)end
zOo[14]=function(az,w,D6)local h,m=ab(az,w,0)local g=zZz.jr9/zZz.eM6*(D6 and 1 or-1)local f={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;f[#f+1]=h+i;f[#f+1]=m+i*g-p;f[#f+1]=h+e;f[#f+1]=m+e*g-p end
af(f)af({h-3,m-3*g-4,h-2,m-2*g-6,h+2,m+2*g-6,h+3,m+3*g-4})d9({h-5,m-5*g-4,h+5,m+5*g-4,h+5,m+5*g,h-5,m-5*g})end
end
do
local Ck,DF,E1,E8,G3,M,P,a,aF,ab,ap,bh,bu,bv,cq,cw,cz,dd,eJ,eS,e_,fP,fQ,fj,fk,gH,gN,hy,iN,ic,ij,jW,jc,jn,l9,lD,lp,mG,nh,op,pe,qs,qt,qy,s6,tD,y,zZz=Sim.coldEnv[2834]()
zOo[15]=function(az,w,r,v,b,n,tE,vg)iN(az,w,az+r,w+v,b,n,tE);dd(az,w,az+r,w+v,0,b,{nl=vg or 2,wh=4})end
zOo[16]=function(bd,b4,aS,be,b,Fm,vg,r)jn(bd,b4,aS,be,b);dd(bd,b4,aS,be,0,b,{nl=vg,fl=Fm,w=r or 2})end
zOo[17]=function(bd,aS,w,H)local c={}for g=0,6 do local az=bd+(aS-bd)*g/6;for B,r in ipairs(g%2==0 and{az,w,H,az,w+0.1,H-4}or{az,w+0.1,H-4,az,w,H})do c[#c+1]=r end end
for B,r in ipairs({aS,w+0.1,H-4,bd,w+0.1,H-4,bd,w,H,aS,w,H})do c[#c+1]=r end
aF(c);fQ({bd,w,H,aS,w,H,aS,w+0.1,H-4,bd,w+0.1,H-4})
end
zOo[18]=function(az,w,b)local h,m=ab(az,w,0)local c={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-b;if p%2==1 then i,e=e,i end;c[#c+1]=h+p;c[#c+1]=i;c[#c+1]=h+p;c[#c+1]=e end
ap.path(c)end
zOo[19]=function()local i,e={ab(0.1,0.9,4)},{ab(0.9,0.9,20)}for p=0,1 do ap.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={ab(0.1,0.9,22)},{ab(0.9,0.9,2)};ap.path({o[1],o[2]-p,v[1],v[2]-p})end
end
zOo[20]=function(l)bu(0.86,0.86,13);bu(0.62,0.92,12)ap.flag(0.5,0.4,24,14);gN(0.14,0.2,0.86,0.58,17,8);pe(0.5,0.58,7);dd(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
zOo[21]=function()ap.car(0.5,0.88,true);ap.flag(0.36,0.36,24,13)jn(0.16,0.18,0.76,0.66,22);pe(0.46,0.66,8)dd(0.16,0.18,0.76,0.66,18,22,{dark=1});dd(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
zOo[22]=function()for B,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do iN(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);aF({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});aF({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});e_(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
zOo[23]=function(l)bu(0.86,0.86,14);bu(0.9,0.5,13)if l%2==0 then ap.cross(0.3,0.66,56,11);fj(0.3,0.66,8,8,34,46,'dome')else ap.cross(0.3,0.66,66,10);gN(0.2,0.56,0.4,0.76,38,28,2)end
dd(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});iN(0.34,0.2,0.7,0.72,17,14,'v',3);dd(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
zOo[24]=function(l,Iz)local O={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,o in ipairs(O)do if not(Iz and(g+l)%2==0 or ap.lod>0 and g%3==2)then bu(o[1],o[2],15+(l*7+g*5)%7,(l+g*3)%5<3)end end
return 26
end
zOo[25]=function(l)local function sM(bd,b4,aS,be,k,rb)local c,A={bd,b4,0},{}for g=0,k do local p=g/k;local H=g%2==0 and 15-(l+g)%3*3 or 5+(l+g)%4*2;for B,r in ipairs({bd+(aS-bd)*p,b4+(be-b4)*p,H})do c[#c+1]=r end end
for B,r in ipairs({aS,be,0,bd,b4,0})do c[#c+1]=r end
aF(c)if rb then local i,e,o,v={ab(bd,b4,0)},{ab(aS,be,0)},{ab(aS,be,8)},{ab(bd,b4,8)};ap.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fQ(c)end
for g=0,3 do local h,m=ab(0.2+g*0.2,0.84+(g%2)*0.06,0);ap.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
sM(0.2,0.66,0.72,0.66,4);sM(0.72,0.66,0.72,0.2,3,true)aF({0.3,0.3,0,0.6,0.5,16});sM(0.2,0.2,0.2,0.62,3);sM(0.2,0.2,0.72,0.2,4)return 24
end
zOo[26]=function(l)for g=0,3 do local h,m=ab(0.25+(g*37+l*13)%50/100,0.25+(g*23+l*29)%55/100,0);ap.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
zOo[27]=function(l,B,B,B,w)if w==2 then
iN(0.08,0.3,0.92,0.6,9,7,'u',6);dd(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});aF({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif w==3 then e_(0.16,0.24,0.8,0.6,20,2,5);dd(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});bu(0.3,0.84,12);bu(0.7,0.86,11);return 26
elseif w==4 then
iN(0.2,0.22,0.74,0.62,20,10,'v');dd(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})aF({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});bu(0.88,0.8,11);return 32 end
for g=2,0,-1 do eJ(0.12+g*0.25,0.22,0.23,0.4,16,10,'v',2)end;bu(0.36,0.84,10);bu(0.74,0.86,11);return 30
end
zOo[28]=function(l,B,B,B,w)if w==2 then e_(0.14,0.2,0.84,0.5,34,4,8);dd(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});fj(0.3,0.3,2,2,34,42);fj(0.7,0.3,2,2,34,42);bu(0.5,0.8,13);return 44
elseif w==3 then
e_(0.12,0.14,0.4,0.86,30,4,3);e_(0.4,0.14,0.88,0.4,30,4,6);bu(0.66,0.66,14);bu(0.8,0.84,11);return 34
elseif w==4 then
iN(0.16,0.22,0.82,0.52,30,9,'u',5);dd(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});bu(0.3,0.8,12);return 42 end
e_(0.14,0.2,0.84,0.5,32,4,8);bu(0.3,0.76,13);bu(0.62,0.8,14);return 36
end
zOo[29]=function(l)tD(0.2,0.62,0.62,10);gN(0.16,0.2,0.7,0.6,14,9);dd(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=ab(0.8,0.8,0);ap.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});bu(0.86,0.36,13);return 26 end
zOo[30]=function(l)ap.redcross(0.44,0.42,22,8);gN(0.2,0.24,0.68,0.6,14,8);dd(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});bu(0.86,0.6,13);bu(0.3,0.88,11);return 32 end
zOo[31]=function(c,v,l)local o=bv.raw(c.cells[v])if o=='f'or o=='H'then if l%3>0 then return lp(l,l%2==0)end
elseif o=='a'then if l%3==0 then return fk(l)end
elseif l%5==0 then return lp(l,true)end
return Ck(l)end
zOo[32]=function(c,v,k)local l=bh(a.st.seed,c.id*43+k,841)%1000
local g,f=y.at(c,k)if not g then return E8(c,v,l)end
local cn=y.stageOf(f)
if cn==1 then return gH()end
if y.condOf(f)==0 then return op(l)end
if cn==2 then fP()end
local x=cq[g.id]return x and x(l,a.year(),1,cn==2,g.v)or 20
end
zOo[33]=function(c,v,mI,e0,aO,ar)if not mI then ap.begin(0,jW,479,nh,hy,jc,qs,qt)end
e0=e0 or{}local dC=c.cells[v]local oL,sS=false,false
for p=1,6 do
local ca=bv.side(dC,p)if ca and(bv.land(ca)=='w'or bv.river(dC,ca))then oL=true end
if ca and bv.land(ca)=='f'then sS=true end
end
local function bw(j,C)local h,m=qs+(j-C)*hy,qt+(j+C+1)*jc
if h>-hy and h<480+hy and m>jW-jc and m<nh+jc+30 then
ap.at(j,C)if j>=0 and j<eS and C>=0 and C<eS then
local k=(v-1)*eS*eS+C*eS+j+1
e0[C*eS+j+1]=E1(c,v,k)or 10
aF({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ap.lod>1 and(j+C)%2==0)then G3(c,v,j,C,oL,sS)end
if mI then ap.play(mI,qy)end
end
end
local function gY()ap.at(0,0)for g=0,3 do ap.car(0.6+(c.id*7+g*31)%50/10,({3,1,5,2})[g+1],true)end
for B,i in ipairs({2.96,3.04})do aF({i,6,0,i,11,0});aF({i,0,0,i,-6,0});aF({6,i,0,11,i,0});aF({0,i,0,-6,i,0})end
if mI then ap.play(mI,qy)end
end
if mI then
if aO==l9 then
mI:rect(0,0,480,qy+1,{fill=true,color=0})gY()end
for N=aO,ar do for j=M(11,N+5),P(-5,N-11),-1 do bw(j,N-j)end end
return e0
end
for N=s6,l9,-1 do for j=P(-5,N-11),M(11,N+5)do bw(j,N-j)end end
gY()return ap.tidy(),e0
end
zOo[34]=function(c,v,K)local I=a.Map
local fG=I and I.board()if not fG then zZz.jv0=nil;return end
if not(zZz.jv0 and zZz.jv0[1]==K and zZz.jv0[2]==fG)then zZz.jv0={K,fG,{},l9}end
local e0,aO=zZz.jv0[3],zZz.jv0[4]local ar=aO==l9 and 1 or M(s6,aO+2)local U=I.paint(function(u)ap.lod=0
ap.canvas(hy,jc,qs,qt-jW)ap.record(true)lD(c,v,u,e0,aO,ar)end)ap.record()if not U then zZz.jv0=nil;return end
zZz.jv0[4]=ar+1
if ar<s6 then return false end
zZz.jv0=nil
for k=1,36 do e0[k]=(e0[k]or 10)//1 end
return{key=K,img=fG,tall=e0}end
zOo[35]=function(c,v)local K=ij(c,v)if not cw.stale(c,v)then return true end
if not(zZz.lV1 and zZz.lV1[1]==K)then
cw.cache,zZz.lV1=nil,nil
local o=ic(c,v,K)
if o==false then return end
cw.cache=o or mG(c,v,K)if cw.cache then return true end
zZz.lV1={K,coroutine.create(function()local F,e0
for Gd=0,3 do ap.lod=Gd;F,e0=lD(c,v);if#F<=800 then break end end
ap.lod=0
ap.out={}for k=1,36 do e0[k]=(e0[k]or 10)//1 end
return{key=K,out=F,tall=e0}end)}return
end
local o7=zZz.lV1[2]ap.co=o7
for B=1,DF do
local U,o=coroutine.resume(o7)if not U then zZz.lV1=nil;ap.lod=0;error(o,0)end
if o then
zZz.lV1=nil
cz(c,v,o)cw.cache=o
return true
end
end
end
end
do
local Af,Az,E0,E2,FP,G,I,IG,J,M,P,W,Y,_,a,a6,aD,aT,aW,aX,bX,bh,bu,bv,cc,ck,d8,dv,eF,fb,gc,h5,hW,ij,is,iv,ix,iy,iz,jO,jP,jY,k3,kB,kf,lJ,lL,lY,la,lq,mS,mW,mk,oG,oU,pP,pS,pW,ph,pr,qU,qz,rZ,s9,se,sk,ue,v6,v7,vV,wO,wo,y,yB,yC,yP,yT,z7,zV,zm,zn,zZz=Sim.coldEnv[2835]()
zOo[36]=function(h,m,b,pQ)local ao={}if pQ then Af(ao,h,m,b/15)else yT(ao,h,m,b)end
bX(ao)end
zOo[37]=function(j,h,m,n,nd,ww,dL)local function C(g,k)return bh(7,j,930+g+n)%k end
local ao={h-nd,m+n}for g=3,1,-1 do ao[#ao+1]=h-aW(nd*g/4)+C(g,5)-2;ao[#ao+1]=m+aW(n*g/4)-C(g+4,4)end
ao[#ao+1]=h;ao[#ao+1]=m
local function hG(bq)return h+(bq-m)*ww/n end
for g=1,4 do
local bq=m+aW(n*g/4)-(g<4 and C(g+8,4)or 0)local qp=aW(hG(bq))+(g<4 and C(g+12,4)-1 or 0)if dL and qp>dL(bq)then break end
ao[#ao+1]=qp;ao[#ao+1]=bq
end
for g=#ao-3,9,-2 do
ao[#ao+1],ao[#ao+2]=ao[g],ao[g+1]end
local co=false
local hn=h
for g=0,n-5,3 do
if g%9==6 then hn=hn-2 elseif g>0 then hn=hn+(g%2==0 and 1 or 2)end
hn=P(h-2,M(hn,hG(m+g)-1))local el=g<n*0.35 and n*0.62 or(n-g)*(0.55+C(g,5)/10)local ev,bR=hn,m+g
while bR-m-g<el and bR<m+n and not(dL and ev+ww/n*2>dL(bR+2))do bR=bR+2;ev=ev+ww/n*1.7 end
local i,e,o,v=hn,m+g,ev,bR
if co then i,e,o,v=o,v,i,e end
co=not co
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aW(i),aW(e),aW(o),aW(v)end
if#ao>qz*2 then for g=#ao,qz*2+1,-1 do ao[g]=nil end end
bX(ao)if n>26 then
local dz,dF=h-aW(nd*0.45),m+aW(n*0.55)
bX({h-3,m+aW(n*0.2),h-5,m+aW(n*0.38),dz+3,dF-2,dz+2,dF+aW(n*0.2),dz-3,m+aW(n*0.9),dz+2,dF+aW(n*0.2),dz+5,m+aW(n*0.86),dz+3,dF-2})end
end
zOo[38]=function(h,m,r,b)local ao={}for g=0,8 do
local c=g/8
ao[#ao+1]=h-r+aW(2*r*c);ao[#ao+1]=m-aW(b*math.sin(3.14*c)*(1.12-0.24*c))end
for g=7,3,-1 do
local c=g/8
local bl,bA=h-r+2*r*c,m-b*math.sin(3.14*c)*(1.12-0.24*c)local L=b*(0.25+0.09*(g%3)+0.05*g)
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4],ao[k+5],ao[k+6]=aW(bl),aW(bA),aW(bl+3),aW(bA+L),aW(bl),aW(bA)end
bX(ao)end
zOo[39]=function(h,m,r,b,n,gG)
zZz.gb0=zZz.gb0+1;aT.cut(h,m-b,r,b)local ao,co={},false
for g=0,n do
local js=aW(g*0.8)local i,e=h-2+js,h+r+1-js
if co then i,e=e,i end
co=not co
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=i,m-b-g,e,m-b-g
end
bX(ao)local sV=m-a6(b*0.55)bX({h,m-b,h,m,h+r-1,m,h+r-1,m-b})
for g=1,gG or 1 do d8(h+aW(r*g/((gG or 1)+1))-1,sV-1,2,3)end
end
zOo[40]=function(h,m)local f5=h%4-2
return{h-5,m-3,h-2,m+2,h-2+f5,m-5,h,m+2,h+2+f5,m-4,h+2,m+2,h+5,m-3}end
zOo[41]=function(x,w,h,m)if x=='b'then k3(w,h-20,m-30,20,13,13);k3(w,h+21,m+4,19,13,13)
elseif x==0 then
local jw,da=h+18,m-8
k3(w,h-9,m-38,48,24,25,function(bq)return bq<da and 999 or jw-(bq-da)*15/30 end)k3(w,jw,da,30,15,17)elseif x==1 then
local jw,da=h-14,m-14
k3(w,jw,da,36,20,20)k3(w,h+14,m-34,30,13,18)bX({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})
else
k3(w,h,m-40,34,18,20)k3(w,h-19,m-2,26,15,14);k3(w,h+18,m,25,14,15)end
end
zOo[42]=function(x,h,m)local function r3(fo,fX,r,b,pd,bM)local ao,co={},false
local function p(az,w)return aW(h+fo+az+w*0.45),aW(m+fX+w-az*0.22)end
local function f(az,w)local i,e=p(az,w);ao[#ao+1]=i;ao[#ao+1]=e end
f(0,0);f(r,0);f(r,b);f(0,b);f(0,0)for g=bM,(pd and r or b)-1,bM do
local i,e=pd and g or 0,pd and 0 or g
local o,v=pd and g or r,pd and b or g
if co then i,e,o,v=o,v,i,e end
co=not co
f(i,e);f(o,v)
end
bX(ao)end
r3(-34,-12,26,17,x,4);r3(-4,-20,30,18,not x,3);r3(-24,10,22,17,not x,99);r3(3,3,25,18,x,5)end
zOo[43]=function(j,h,m,mq)local qm=J(j)local function n(g,k)return fb(j,900+g,k)-1 end
if qm==0 then
local i,e=n(1,24)-12,n(2,16)-8
_(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});_(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})if fb(j,71,30)==1 then
_(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})_(h,m-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif qm then
for g=-2,2 do local L=24-math.abs(g)*5+n(g+5,6);_(h+n(g+9,8)-4,m+g*8,{-L,0,L,0})end
if FP(j)then _(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local la,j0=G(j),aD(j)local o8=dv(j)==1
if mq then
if la==3 then local w=fb(j,899,4);ij('mb'..w,h,m,pW,'b',w,h,m)elseif j0==1 then
oG({{h-27,m-8,14,not o8 and n(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not o8 and n(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})elseif la==2 then kf(h-18,m-12,13,9);kf(h+18,m+20,13,8)
elseif j0==2 then _(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});_(h,m,{10,22,26,13,30,16,14,25,10,22})elseif j0==3 then oG({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if la==3 then
local x,w=n(3,3),fb(j,899,4)ij('m'..x..w,h,m,pW,x,w,h,m)
if j0==1 then oG({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif j0==1 then
local O={}local bO=la==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if la==2 then kf(h-12,m-20,18,12);kf(h+17,m-16,15,10)end
for p,sm in ipairs(bO)do
for g=1,sm[2]do
local sH=h+(g-(sm[2]+1)/2)*sm[3]+(p%2==0 and 4 or-4)+n(p*7+g,5)-2
O[#O+1]={aW(sH),m+sm[1]+n(p*5+g,5)-2,13+n(p*3+g,4),not o8 and n(p*11+g,4)==0}end
end
oG(O)elseif la==2 then
kf(h+4,m-12,22,13);kf(h-16,m+8,19,12)
kf(h+18,m+12,18,11)if j0==3 then oG({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif j0==2 then _(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif j0==2 then
local x=n(4,2)==0
ij(x and'p1'or'p2',h,m,lL,x,h,m)if n(5,3)==0 then ij('farm',h-18,m+20,yP,h-18,m+20)else oG({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif j0==3 then
pr(h-24+n(0,7)-3,m-10+n(6,6)-3)pr(h+24+n(2,7)-3,m-6+n(8,6)-3)pr(h+15+n(4,7)-3,m+18+n(10,6)-3)pr(h+4+n(1,7)-3,m-20+n(7,6)-3)pr(h-10+n(3,7)-3,m+12+n(9,6)-3)if n(8,3)>0 then
bu(h-18,m+26,13,true)bu(h+3,m+2,14,true)
end
elseif j0==4 then
for g=0,2 do
local bW,b1=h+({-8,8,-10})[g+1],m+({-16,2,20})[g+1]_(bW,b1,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for g=0,3 do
local bW,b1,l=h+({-18,12,-6,22})[g+1],m+({-6,-14,20,14})[g+1],1+n(g+3,2)*0.3
local ao={}for B,w in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ao[#ao+1]=aW(w*l)end
_(bW,b1,ao)end
end
end
zOo[44]=function(O,h,m,aH)local F={}if aH then
for g=1,#O do local i,e=O[g][1],O[g][2];F[g]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function Ej(f,p)local ao={}for g=0,4 do
local c=g/4
ao[g+1]={(1-c)^2*f[1]+2*c*(1-c)*h+c*c*p[1],(1-c)^2*f[2]+2*c*(1-c)*m+c*c*p[2]}end
return ao
end
if#O==1 then return{{O[1],{h,m}}}end
F[1]=Ej(O[1],O[2])local cs=F[1][3]
for g=3,#O do F[g-1]={O[g],cs}end
return F
end
zOo[45]=function(ao)local F,bm={aW(ao[1]),aW(ao[2])},3
for g=1,#ao-3,2 do
local cd,ce,bW,b1=ao[g],ao[g+1],ao[g+2]-ao[g],ao[g+3]-ao[g+1]local el=(bW*bW+b1*b1)^0.5
while bm<el do
local i,e=cd+bW*bm/el,ce+b1*bm/el
local eP,c_=-b1*3/el,bW*3/el
local k=#F
F[k+1],F[k+2]=aW(i),aW(e)F[k+3],F[k+4]=aW(i+eP),aW(e+c_)F[k+5],F[k+6]=aW(i-eP),aW(e-c_)F[k+7],F[k+8]=aW(i),aW(e)if#F>(qz-4)*2 then bX(F);F={aW(i),aW(e)}end
bm=bm+6
end
bm=bm-el
end
F[#F+1],F[#F+2]=aW(ao[#ao-1]),aW(ao[#ao])bX(F)end
zOo[46]=function(cW,fH,f_)
local m0,bF,aF=lY(),lY(),lY()local pY,pX,ho=pP(),pP(),{}local bt,mq={},{}local em=bv.net()local function ar(di)return function(i,e,o,v)hW(di,i,e,o,v)end end
local fM=zZz.ef8 or zZz.e49==wO
local a1,aY=zZz.fD3+(fM and 0 or 26),zZz.fD3+(fM and 480 or 453)
zZz.dm14={}if zZz.ef8 then
for e=P(0,(zZz.gq4-112)//69),M(bv.h-1,(zZz.g66+112)//69)do
for i=P(0,(zZz.fD3-152)//80),M(bv.w-1,(zZz.g55+112)//80+1)do
local h,m=i*80+e%2*40,e*69
if h>=zZz.fD3-112 and h<=zZz.g55+112 and m>=zZz.gq4-112 and m<=zZz.g66+112 then
zZz.dm14[#zZz.dm14+1]={h,m,bv.idx(i,e),h<zZz.fD3-52 or h>zZz.g55+52 or m<zZz.gq4-52 or m>zZz.g66+52}
end
end
end
else
for j=1,bv.w*bv.h do
local h,m=zn(j)local az,w=h-zZz.fD3,m-zZz.gq4+eF
if az>=0 and az<(fM and 481 or 480)and w>=107 and w<=(fM and 600 or 530)then zZz.dm14[#zZz.dm14+1]={h,m,j}end
end
end
if Y.sides~=a.st then zZz.jF15,Y.sides={},a.st end
if Y.ways~=em then zZz.ky16,Y.ways={},em end
for g=1,#zZz.dm14 do
local h,m,j,bB=zZz.dm14[g][1],zZz.dm14[g][2],zZz.dm14[g][3],zZz.dm14[g][4]local dP=zZz.jF15[j]or vV(j)if bB then dP=dP&63 end
if dP~=0 then
for v=1,6 do
local Bk,m0,lN=dP>>v-1&1==1,dP>>v+5&1==1,dP>>v+11&1==1
local C=(Bk or m0 or lN)and cc(j,v)
local K=C and ph(j,C)if K and not bt[K]then
bt[K]=true
local t=v%6+1
local aY,aA,dk,dl=h+ix[v],m+iy[v],h+ix[t],m+iy[t]if m0 then se(pY,aY,aA,dk,dl)end
if lN and not bB then
qU(aY+(dk-aY)/5,aA+(dl-aA)/5,dk-(dk-aY)/5,dl-(dl-aA)/5,true)
end
if Bk then
se(pX,aY,aA,dk,dl)local hx,sV=h,m
if J(j)==nil then hx,sV=h+ix[v]+ix[t],m+iy[v]+iy[t]end
for p=1,2 do
local ct,bJ=p==1 and aY or dk,p==1 and aA or dl
local iS=(ct+2048)*8192+bJ+2048
local l=ho[iS]or{0,0,ct,bJ};ho[iS]=l
l[1],l[2]=l[1]+(hx-ct)/46,l[2]+(sV-bJ)/46
end
ho[#ho+1]={aY,aA,dk,dl}end
end
end
end
local jM=bB and 0 or zZz.ky16[j]or wo(j,em)if jM~=0 then
local ig,sj={},{}for v=1,6 do
if jM>>v-1&65~=0 then
local t=v%6+1
local _={h+(ix[v]+ix[t])/2,m+(iy[v]+iy[t])/2}if jM>>v-1&1==1 then ig[#ig+1]=_;mq[j]=true end
if jM>>v+5&1==1 then sj[#sj+1]=_ end
end
end
local aH=bv.owner(j)if#ig>0 and I.on[2]then
for B,f in ipairs(zm(ig,h,m,aH))do
Az(bF,mS(f,2.5));Az(bF,mS(f,-2.5))end
end
if#sj>0 and I.on[3]then
for B,f in ipairs(zm(sj,h,m,aH))do
IG(mS(f,8))
end
end
end
end
lJ(bF)bF,bt,pY.id,pX.id=nil,nil,nil,nil
if not zZz.ef8 and pY.n+pX.n>24 then a.collect()end
sk(pY,function(i,e,o,v)hW(m0,i-1,e-1,o-1,v-1);hW(m0,i+1,e+1,o+1,v+1)end,3)sk(pX,function(i,e,o,v)hW(aF,i,e,o,v);hW(aF,i,e+1,o,v+1)end,2.5)
lJ(aF);lJ(m0)aF,m0,pY,pX=nil,nil,nil,nil
if not zZz.ef8 and#ho>0 then a.collect()end
for p=5,15,5 do
if#ho==0 then break end
local n,ja=pP(),lY()for B,l in ipairs(ho)do
local i,e=ho[(l[1]+2048)*8192+l[2]+2048],ho[(l[3]+2048)*8192+l[4]+2048]
local zB,mJ=P(0.3,(i[1]^2+i[2]^2)^0.5),P(0.3,(e[1]^2+e[2]^2)^0.5)se(n,i[3]+i[1]/zB*p,i[4]+i[2]/zB*p,e[3]+e[1]/mJ*p,e[4]+e[2]/mJ*p)end
sk(n,p==15 and function(i,e,o,v)if a6(i+e)%3>0 then hW(ja,i,e,o,v)end end or ar(ja),1)lJ(ja)
end
ho=nil
if not zZz.ef8 then a.collect()end
local hE={}local f5=0
while f5<2 and not zZz.ef8 do
local bU=0
for g=1,#zZz.dm14 do
local h,j=zZz.dm14[g][1],zZz.dm14[g][3]local z=bv.owner(j)if z and h>=a1 and h<=aY then bU=bU+v6(hE,v7(a.st.towns[z],j,f5,fH))[2]end
end
if zZz.gb0+bU<=zZz.e49-40 then break end
f5=f5+1
end
local eM,jr,ia
for g=1,#zZz.dm14 do
local h,m,j=zZz.dm14[g][1],zZz.dm14[g][2],zZz.dm14[g][3]local z=bv.owner(j)if z and(zZz.ef8 and not zZz.dm14[g][4]or not zZz.ef8 and h>=a1 and h<=aY)then E2(h,m,hE,v7(a.st.towns[z],j,f5,fH))end
if j==fH then eM,jr,ia=h,m,z end
if f_ then
for v=1,3 do
local C=cc(j,v)if C and f_[ph(j,C)]then
local m9,na=ix[v]+ix[v%6+1],iy[v]+iy[v%6+1]for b=0,3 do
local ct,bJ=aW(h+m9*b/4),aW(m+na*b/4)if ct>zZz.fD3+3 and ct<zZz.g55-3 and bJ>zZz.gq4+3 and bJ<zZz.g66-3 then d8(ct-2,bJ-2,5,5)end
end
end
end
end
end
hE=nil
zZz.lm13={}local k=#zZz.dm14
local zy=1
if not zZz.ef8 then for B,p in ipairs({17,19,23})do if k%p~=0 then zy=p;break end end end
local d9=a.memKB()for A=1,k do
if zZz.gb0>=zZz.e49 and not zZz.ef8 then break end
if A%4==0 and a.memKB()>d9+96 then a.collect();d9=a.memKB()end
local o=zZz.dm14[(A*zy)%k+1]local h,m,j=o[1],o[2],o[3]if not o[4]and(fM or h-zZz.fD3>=34 and h-zZz.fD3<=445)and not bv.owner(j)and(I.on[4]or J(j)~=nil)then
E0(j,h,m,mq[j])end
end
zZz.lm13=nil
if zZz.ef8 then return end
local az,w=zZz.eA7[1],zZz.eA7[2]is()for g=1,#zZz.dm14 do local o=zZz.dm14[g];o[1],o[2]=o[1]+az,o[2]+w end
a1,aY=a1+az,aY+az
if eM then eM,jr=eM+az,jr+w end
if eM and eM>16 and eM<463 then zV(eM,jr-(ia and 16 or 0))end
for g=1,#zZz.dm14 do
local h,m,j=zZz.dm14[g][1],zZz.dm14[g][2],zZz.dm14[g][3]local z=bv.owner(j)if I.on[1]and z and a.st.towns[z].cells[1]==j and m>=107 and m<=530 and h>=a1 and h<=aY then
local aa=y.name(a.st.towns[z])local r=M(150,a.U.width(aa,17)+14)local a2=m+18;local a9=W(h-r//2,6,(a2>298 and 416 or 474)-r)aT.cut(a9-1,a2-1,r+2,26);aT.box(a9,a2,r,24);aT.box(a9+1,a2+1,r-2,22)aX(a9+7,a2+2,aa,17)end
end
end
zOo[47]=function(cW)
local fv=bv.w*bv.h
for k=1,fv do
if zZz.gb0>=zZz.e49 and not zZz.ef8 then break end
local j=(k*37)%fv+1
if I.on[4]and J(j)==nil and not bv.owner(j)then
local h,m=cW(j)if G(j)==3 then bX({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aD(j)==1 then
if j%2==0 then bX({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(j)==2 then if j%2==0 then bX({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
end
zOo[48]=function(fH,f_,a3)local dz,dF=460/bv.w,452/bv.h
local bF,mZ=lY(),lY()local l2,ku=pP(),pP()local em=bv.net()if Y.sides~=a.st then zZz.jF15,Y.sides={},a.st end
if Y.ways~=em then zZz.ky16,Y.ways={},em end
local ev,bR={},{}for v=1,6 do ev[v],bR[v]=ix[v]*dz/80,iy[v]*dF/69 end
local function cW(j)local h,m=pS(j,dz,dF)return aW(h),aW(m)end
if a3==4 then return la(cW)end
for j=1,bv.w*bv.h do
local h,m=pS(j,dz,dF)
local dP,jM=zZz.jF15[j]or vV(j),zZz.ky16[j]or wo(j,em)if dP&29127~=0 or jM&455~=0 then for v=1,3 do
local t,l,w=v+1,dP>>v-1,jM>>v-1
if a3==3 and l&65==64 or a3~=3 and l&(a3==1 and 4096 or a3==2 and 1 or 4161)~=0 then
local aY,aA,dk,dl=h+ev[v],m+bR[v],h+ev[t],m+bR[t]
if a3~=1 and l&65~=0 then se(l&1==1 and l2 or ku,aY,aA,dk,dl)end
if(a3 or 1)==1 and l&4096~=0 then qU(aY+(dk-aY)/4,aA+(dl-aA)/4,dk-(dk-aY)/4,dl-(dl-aA)/4,false)end
end
if(a3 or 1)==1 and w&65~=0 then
local i0,hS=h+ev[v]+ev[t],m+bR[v]+bR[t]if I.on[2]and w&1==1 then
hW(bF,h,m,i0,hS)hW(bF,h,m,h,m+1);hW(bF,h,m+1,i0,hS+1)end
if I.on[3]and w&64~=0 then
hW(mZ,h+2,m+3,i0+2,hS+3)local jw,da=(h+i0)/2+2,(m+hS)/2+3
hW(mZ,jw,da,jw-(hS-m)*0.2,da+(i0-h)*0.2)end
end
end end
if(a3 or 1)==1 and J(j)==1 then bX({aW(h-dz/3),aW(m),aW(h+dz/3),aW(m)})end
end
lJ(bF);lJ(mZ)bF,mZ,l2.id,ku.id=nil,nil,nil,nil
if not zZz.ef8 then a.collect()end
local function Cl(l0,EX)local di=lY()sk(l0,function(i,e,o,v)hW(di,i,e,o,v)if EX then hW(di,i,e+1,o,v+1)end
if#di.pos>=240 then
lJ(di);di=lY()if not zZz.ef8 then a.collect()end
end
end,1,3)lJ(di)end
Cl(l2,true)l2=nil
if not zZz.ef8 then a.collect()end
Cl(ku,false)ku=nil
if a3==2 or a3==3 then return end
if not zZz.ef8 then a.collect()end
for z,c in ipairs(a.st.towns)do
local h,m=cW(c.cells[1])local bK=y.pop(c)local br=bK>=1200
d8(h-(br and 3 or 2),m-(br and 3 or 2),br and 7 or 5,br and 7 or 5)if z==1 then zZz.gb0=zZz.gb0+1;aT.box(h-6,m-6,13,13)end
end
for j=1,bv.w*bv.h do
local h,m=cW(j)if f_ then for v=1,3 do local C=cc(j,v);if C and f_[ph(j,C)]then d8(h-1,m-1,4,4)end end end
end
for e=1,bv.h-1,2 do
local ao={}for i=0,bv.w do
local j=i<bv.w and bv.idx(i,e)if j and J(j)==0 then
local h,m=pS(j,dz,dF)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aW(h-dz*0.25),aW(m+1),aW(h+dz*0.25),aW(m-1)else bX(ao);ao={}end
end
end
if a3==1 then return end
la(cW)if zZz.ef8 then return end
if fH then local h,m=cW(fH);zV(h,m)end
for z,c in ipairs(a.st.towns)do
if I.on[1]and(y.pop(c)>=1200 or c.cells[1]==fH or I.shot and c.cells[1]==I.shot.from)then
local h,m=cW(c.cells[1])
local aa=y.name(c)local r=a.U.width(aa,14)+6
local a9,a2=W(h-r//2,2,478-r),M(m+8,gc-16)aT.cut(a9,a2,r,17);aX(a9+3,a2,aa,14)end
end
end
zOo[49]=function(g,h,m)
local r,b=g:match('(%d+)_(%d+)');z7(h,m,math.tointeger(tonumber(r)),math.tointeger(tonumber(b)))end
zOo[50]=function(g,h,m)
local x=g:sub(1,1);pW(math.tointeger(tonumber(x))or x,math.tointeger(tonumber(g:sub(2))),h,m)end
zOo[51]=function(a1,bi,aY,aA)if not zZz.lk11 then return end
if not zZz.cb21 then
zZz.cb21={}for k,p in ipairs(oU)do for g,w in ipairs(p[6])do zZz.cb21[p[5]:format(w)]=k*64+g end end
end
local O,xL={},{}local function dG(aa)if not xL[aa]and not zZz.p810[aa]and zZz.cb21[aa]then xL[aa]=true;O[#O+1]=aa end end
if not next(zZz.p810)then
for aa,_ in pairs(zZz.cb21)do if _<6*64 then O[#O+1]=aa end end
table.sort(O)end
local em=bv.net()for e=P(0,(bi-52)//69),M(bv.h-1,(aA+52)//69+1)do
for i=P(0,(a1-92)//80),M(bv.w-1,(aY+52)//80+1)do
local j=bv.idx(i,e)local z=bv.owner(j)if z then dG('t_'..v7(a.st.towns[z],j,0))elseif J(j)==nil and G(j)==3 then
dG('m'..((zZz.ky16[j]or wo(j,em))&63~=0 and'b'or fb(j,903,3)-1)..fb(j,899,4))
end
end
end
if#O==0 then return end
for L,fG in ipairs({zZz.lk11,zZz.dY19.img})do
local a3={}for B,aa in ipairs(O)do if oU[zZz.cb21[aa]//64].layer==L then a3[#a3+1]=aa end end
if#a3>0 then
zZz.sa12=true
local U,bf=pcall(rZ,fG,function(u)for B,aa in ipairs(a3)do
local k,g=zZz.cb21[aa]//64,zZz.cb21[aa]%64
local p=oU[k]local h,m=p.at[g]%1024,p.at[g]//1024
is(h,m,h+p[1]-1,m+p[2]-1,s9,u)p[7](p[6][g],h+p[3],m+p[4])end
end)zZz.sa12=false
if not U then error(bf,0)end
for B,aa in ipairs(a3)do
local p=oU[zZz.cb21[aa]//64]
local _=p.at[zZz.cb21[aa]%64]local h,m=_%1024,_//1024
zZz.p810[aa]={h,m,p[1],p[2],p[3],p[4],{src={x=h,y=m,w=p[1],h=p[2]}},fG}end
end
end
end
zOo[52]=function(a1,bi,aY,aA)local f4=a1//jP
if aY//jP>f4 then
ck(a1,bi,f4*jP+jP-1,aA)return ck(f4*jP+jP,bi,aY,aA)end
if Y.ways~=bv.net()then zZz.ky16,Y.ways={},bv.net()end
zZz.cm1=a.st.seed
mW(iz+a1*kB,mk+bi*jO,iz+(aY+1)*kB-1,mk+(aA+1)*jO-1)
rZ(zZz.fz20[f4%2+1],function(u)local O={}for C=bi//h5,aA//h5 do O[#O+1]=-iz-jP*kB*f4;O[#O+1]=-mk-h5*jO*C end
is(iz+a1*kB,mk+bi*jO,iz+(aY+1)*kB-1,mk+(aA+1)*jO-1,O,u)aT.cut(zZz.fD3,zZz.gq4,zZz.g55-zZz.fD3+1,zZz.g66-zZz.gq4+1)yB()end)zZz.fz20.whole={}
for m=bi,aA do for h=a1,aY do zZz.fz20.have[m%h5*iv+h%iv+1]=m*256+h end end
end
zOo[53]=function(fv)if Y.sides~=a.st then zZz.jF15,Y.sides={},a.st end
if not zZz.dY19.done then
local k,e7=0,bv.w*bv.h
for j=1,e7 do
if not zZz.jF15[j]then vV(j);k=k+1;if k>=200 and not fv then return end end
end
zZz.dY19.done=0
if not fv then return end
end
for a3=zZz.dY19.done+1,fv and 4 or zZz.dY19.done+1 do
rZ(zZz.dY19.img,function(u)is(0,eF,479,gc,{0,-eF},u)if a3==1 then aT.cut(0,eF,480,gc-eF+1)end
yC(nil,nil,a3)end)zZz.dY19.done=a3
end
if zZz.dY19.done==4 then zZz.dY19.done,zZz.dY19.key=nil,zZz.fz20.key end
end
zOo[54]=function(u,br,cW,fH,f_)if f_ then
for j=1,bv.w*bv.h do
for v=1,3 do
local C=cc(j,v)if C and f_[ph(j,C)]then
local h,m=I.spot(j,br,cW)if br then u:rect(h-1,m-1,4,4,lq)
else
local m9,na=ix[v]+ix[v%6+1],iy[v]+iy[v%6+1]for b=0,3 do
local ct,bJ=aW(h+m9*b/4),aW(m+na*b/4)if ct>3 and ct<476 and bJ>eF+3 and bJ<gc-3 then u:rect(ct-2,bJ-2,5,5,lq)end
end
end
end
end
end
end
if fH then
local h,m=I.spot(fH,br,cW)if not br and bv.owner(fH)then m=m-16 end
if h>16 and h<463 and m>eF and m<gc then ue(u,{h-14,W(m-27,eF,gc-29)})end
end
if not I.on[1]then return end
for B,c in ipairs(a.st.towns)do
local o=c.cells[1]local h,m=I.spot(o,br,cW)if br then
if y.pop(c)>=1200 or o==fH or I.shot and o==I.shot.from then
local aa=y.name(c)
local r=a.U.width(aa,14)+6
local a9,a2=W(h-r//2,2,478-r),M(m+8,gc-16)u:rect(a9,a2,r,17,jY);u:text(a9+3,a2,aa,{font=a.U.font(14)})end
elseif h>=0 and h<=480 and m>=107 and m<=530 then
local aa=y.name(c)local r=M(150,a.U.width(aa,17)+14)
local a2=m+18;local a9=W(h-r//2,6,(a2>298 and 416 or 474)-r)u:rect(a9-1,a2-1,r+2,26,jY);u:rect(a9,a2,r,24);u:rect(a9+1,a2+1,r-2,22)u:text(a9+7,a2+2,aa,{font=a.U.font(17)})end
end
end
end
do
local E,I,J,a,aQ,cw,d,iF,nr,s,y,zZz=Sim.coldEnv[2837]()
zOo[55]=function()local q,b=a.st,a.st.hero
local bc=E.town()I.pin=bc.cells[1]I.center=I.center or I.pin
local x7
local function hQ(u)x7(u)
I.draw(u)s.hit(0,82,480,494,function(h,m)local j=I.hexAt(h,m)if not j then return end
I.sel=j
if I.big then I.big=false;I.center=j end
end)local dP={{function(h,m)I.pic(u,'flag',h,m)end,s.link('spots')},{function(h,m)I.pic(u,'layers',h,m)end,s.link('layers')},
{function(h,m)u:rect(h-10,m-1,21,3,{fill=true});u:rect(h-1,m-10,3,21,{fill=true})end,function()if I.big then I.big=false;I.center=I.sel or I.pin;return end
local z=J.owner(I.sel or I.pin)if z==bc.id then s.openWard(y.wardAt(bc,I.sel or I.pin))elseif z then a.note(d(-860))
else a.note(d(-861))end
end},{function(h,m)u:rect(h-10,m-1,21,3,{fill=true})end,function()I.big=true end},{function(h,m)I.pic(u,'aim',h,m)end,function()I.big=false;I.center=I.pin;I.sel=nil end}}
for g,e in ipairs(dP)do
local a2=327+49*(g-1)s.paper(422,a2,52,45);s.round(422,a2,51,44)e[1](448,a2+22)s.hit(422,a2,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for j=1,3 do s.fill(427+j*9,313-j*8,6,j*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function x7(u)local dN=I.sel or I.pin
local z=J.owner(dN)s.paper(0,577,480,128)iF(u,582,118)if a.said then
local cf=s.wrap(a.said,17,440)for g=1,math.min(#cf,5)do s.text(20,588+(g-1)*21,cf[g],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local c=q.towns[z]local bK=y.pop(c)I.pic(u,bK<200 and'hut'or'place',42,640)u:rect(76,592,1,98,{fill=true})s.bold(88,590,y.name(c),22)s.text(88,620,a.F(d(-862),y.class(c),bK),17)if z==bc.id then
local v=y.wardAt(c,dN)s.text(88,644,d(-863),17)s.text(88,666,a.Civic.ward(c,v),16)aQ(u,316,596,146,90,d(-864),function()s.openWard(v)end,true)else
local aG=J.reach(bc.id)[z]s.text(88,644,aG and a.F(d(-865),a.span(aG))or d(-866),17)
local aX=a.Civic.ward(c,y.wardAt(c,dN))s.text(88,666,aX..(y.rail(c)and d(-867)or''),16)aQ(u,316,596,146,90,d(-868),function()s.go('trip',z)end,true)end
else
local o=J.raw(dN)I.pic(u,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
u:rect(76,592,1,98,{fill=true})local aT=a.Wild
local m2=aT.found(dN)s.bold(88,590,s.clip(m2 and aT.spotName(m2)or a.T(nr[o]),22,o~='s'and o~='l'and 220 or 370),22)if o~='s'and o~='l'then
s.text(88,620,s.pick(222,16,d(-869),d(-870)),16)
s.text(88,644,a.F(d(-871),aT.far(dN)*J.KM),16)aQ(u,316,596,146,90,d(-872),function()aT.start(dN)end,true)return
end
s.text(88,620,d(-869),17)s.text(88,644,s.pick(384,16,d(-873),d(-874)),16)
end
end
return{{'img',0,hQ}}end
zOo[56]=function()if I.shot or I.quick or not cw.quick()then return end
local c=E.town()local v=c and(zZz.pU1==c.id and c.cells[zZz.hw0]and zZz.hw0 or 1)if c and cw.stale(c,v)then return function()cw.step(c,v)end,d(-941),'spare'end
end
end
Sim.ov=zOo error('',0)
