local zOo={}
do
local DZ,Df,I9,M,P,a6,aE,aW,ab,af,aq,dM,fQ,ka,mY,zZz=Sim.coldEnv[2833]()
zOo[1]=function(r,b,bl,bA)zZz.eL8,zZz.jq7,zZz.fq6,zZz.fY9=r,b,bl,bA end
zOo[2]=function(by)zZz.kn11,zZz.ut10=by and{}or nil,{}end
zOo[3]=function(f,k,cX,fP)local p={}local cc,cd=f[1],f[2]if fP then cc,cd=f[k-1],f[k]end
local ce=fP and{p}or{}
if not fP and cd<=cX then p[1],p[2]=cc,cd;ce[1]=p end
for g=fP and 1 or 3,k-1,2 do
local ba,a2=f[g],f[g+1]if(cd<=cX)~=(a2<=cX)then
local h=aW(cc+(ba-cc)*(cX-cd)/(a2-cd))if not fP and cd>cX then p={};ce[#ce+1]=p end
p[#p+1]=h;p[#p+1]=cX
end
if a2<=cX then p[#p+1]=ba;p[#p+1]=a2 end
cc,cd=ba,a2
end
return ce
end
zOo[4]=function(t,cX)local O,ck=zZz.kn11,zZz.ut10
for g=#O,1,-1 do
local f=O[g]O[g]=nil
local k,p=#f,{}local eh,fv,eQ,fE=1e9,-1e9,1e9,-1e9
for C=1,k,2 do
local h,m=(f[C]+0.5)//1|0,(f[C+1]+0.5)//1|0
if h<eh then eh=h end;if h>fv then fv=h end;if m<eQ then eQ=m end;if m>fE then fE=m end
p[C],p[C+1]=h,m
end
if fv>=0 and eh<480 and fE>=0 and eQ<=cX then
for B,a3 in ipairs(fE>cX and DZ(p,k,cX,ck[g])or{p})do
local A=#a3
if ck[g]then if A>=6 then t:polygon(a3,Df)end
elseif A<=256 then if A>=4 then t:polyline(a3)end
else for i=1,A-3,254 do t:polyline(table.move(a3,i,M(i+255,A),1,{}))end end
end
end
ck[g]=nil
end
end
zOo[5]=function(cc,cd,ba,a2,H,b,k,r)
local f={}local ej=ba-cc
for g=1,k do
local o=cc+ej*g/(k+1)-r/2
for p=0,r-1 do
local h=o+p
local m=cd+(a2-cd)*(h-cc)/ej-H
local i,e=m,m-b
if p%2==1 then i,e=e,i end
f[#f+1]=h;f[#f+1]=i;f[#f+1]=h;f[#f+1]=e
end
if r%2==1 then local h=o+r-1;f[#f+1]=h;f[#f+1]=cd+(a2-cd)*(h-cc)/ej-H end
end
if#f>=4 then af(f)end
end
zOo[6]=function(bc,b5,aS,bd,gq,ep,D)D=D or{}local hk,gA=ab(bc,bd,gq);local jv,db=ab(aS,bd,gq);local hn,oq=ab(aS,b5,gq)local b=ep-gq
local x=D.fl or 1
local ur=b/x
local I5=P(2,M(D.wh or 5,a6(ur*0.5)))if(D.nl or 0)>0 then for g=0,x-1 do I9(hk,gA,jv,db,g*ur+ur*0.32,I5,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then ka(jv,db,hn,oq,hn,oq-b,jv,db-b,D.dark or 3)end
aE({bc,bd,gq,aS,bd,gq,aS,b5,gq,aS,b5,ep,aS,bd,ep,aS,bd,gq,aS,bd,ep,bc,bd,ep,bc,bd,gq})fQ({bc,bd,gq,aS,bd,gq,aS,b5,gq,aS,b5,ep,aS,bd,ep,bc,bd,ep})end
zOo[7]=function(bc,b5,aS,bd,H,gl)
gl=gl or 0.06
aE({bc,bd,H,bc,b5,H,aS,b5,H,aS,bd,H,bc,bd,H})if gl>0 then aE({bc+gl,bd-gl,H,bc+gl,b5+gl,H,aS-gl,b5+gl,H,aS-gl,bd-gl,H,bc+gl,bd-gl,H})end
fQ({bc,bd,H,bc,b5,H,aS,b5,H,aS,bd,H})end
zOo[8]=function(bc,b5,aS,bd,H,n,tH,bL)
local u=0.035
bc,b5,aS,bd=bc-u,b5-u,aS+u,bd+u
bL=bL or 3
if tH=='v'then
local A=(bc+aS)/2
mY({aS,bd,H},{aS,b5,H},{A,b5,H+n},{A,bd,H+n},P(2,bL-1))aE({bc,bd,H,aS,bd,H,A,bd,H+n,bc,bd,H,A,bd,H+n,A,b5,H+n,aS,b5,H,aS,bd,H})fQ({bc,bd,H,aS,bd,H,aS,b5,H,A,b5,H+n,A,bd,H+n})
else
local A=(b5+bd)/2
mY({bc,bd,H},{aS,bd,H},{aS,A,H+n},{bc,A,H+n},bL+2)mY({aS,bd,H},{aS,b5,H},{aS,A,H+n},{aS,A,H+n},2)aE({aS,b5,H,aS,bd,H,aS,A,H+n,aS,b5,H,aS,bd,H,bc,bd,H,bc,A,H+n,aS,A,H+n})fQ({bc,bd,H,aS,bd,H,aS,b5,H,aS,A,H+n,bc,A,H+n})
end
end
zOo[9]=function(bc,b5,aS,bd,H,n,bL)local u=0.035
bc,b5,aS,bd=bc-u,b5-u,aS+u,bd+u
local nS,nT=aS-bc,bd-b5
local i,e,o,v
if nS>=nT then i,e,o,v=bc+nT/2,b5+nT/2,aS-nT/2,b5+nT/2 else i,e,o,v=bc+nS/2,bd-nS/2,bc+nS/2,b5+nS/2 end
bL=bL or 3
local r3,k6={i,e,H+n},{o,v,H+n}if nS>=nT then
mY({bc,bd,H},{aS,bd,H},k6,r3,bL+2);mY({aS,bd,H},{aS,b5,H},k6,k6,2)aE({bc,bd,H,aS,bd,H,aS,b5,H,o,v,H+n,aS,bd,H,o,v,H+n,i,e,H+n,bc,bd,H})fQ({bc,bd,H,aS,bd,H,aS,b5,H,o,v,H+n,i,e,H+n})else
mY({bc,bd,H},{aS,bd,H},r3,r3,bL+2);mY({aS,bd,H},{aS,b5,H},k6,r3,2)
aE({bc,bd,H,aS,bd,H,aS,b5,H,o,v,H+n,i,e,H+n,aS,bd,H,i,e,H+n,bc,bd,H})fQ({bc,bd,H,aS,bd,H,aS,b5,H,o,v,H+n,i,e,H+n})end
end
zOo[10]=function(ay,w,n,gm,gq,ep,bY,rd)local h,m=ab(ay,w,0)local g=zZz.jq7/zZz.eL8
local f={}local function xH(bl,bA,kt,aO,as,k)for p=0,k do local i=aO+(as-aO)*p/k;f[#f+1]=bl+kt*math.cos(i);f[#f+1]=bA+kt*g*math.sin(i)end end
local k=n>=7 and 8 or 4
if bY=='dome'or bY=='cone'then
local p={}local b=bY=='dome'and gm or gm*2
if bY=='dome'then for C=0,8 do local i=math.pi*(1-C/8);p[#p+1]=h+gm*math.cos(i);p[#p+1]=m-ep-b*math.sin(i)end
else p={h-gm-1,m-ep,h,m-ep-b,h+gm+1,m-ep}end
for C=1,M(4,a6(gm/2))do local i=C/(a6(gm/2)+1);local c=bY=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+gm*i;p[#p+1]=m-ep+1;p[#p+1]=h+gm*i;p[#p+1]=m-ep-b*c;p[#p+1]=h+gm*i;p[#p+1]=m-ep+1 end
af(p)local A={}if bY=='dome'then for C=0,8 do local i=math.pi*(1-C/8);A[#A+1]=h+gm*math.cos(i);A[#A+1]=m-ep-b*math.sin(i)end else A={h-gm-1,m-ep,h,m-ep-b,h+gm+1,m-ep}end
dM(A)else
xH(h,m-ep,gm,0,2*math.pi,2*k);af(f);dM(f);f={}end
if(rd or 2)>0 and n>=2 then
local p,co={},false
local i=n*0.25
while i<n do
local c=i/n
local bq=(1-c*c)^0.5*g
local aY,az,dk,dl=h+i,m-gq+n*bq,h+gm*c,m-ep+gm*bq
if co then aY,az,dk,dl=dk,dl,aY,az end
co=not co
p[#p+1]=aY;p[#p+1]=az;p[#p+1]=dk;p[#p+1]=dl
i=i+(rd or 2)+aq.lod
end
if#p>=4 then af(p)end
end
f={h-gm,m-ep}xH(h,m-gq,n,math.pi,0,k)f[#f+1]=h+gm;f[#f+1]=m-ep
af(f);dM(f)end
zOo[11]=function(ay,w,H,b)
local h,m=ab(ay,w,H)af({h,m,h,m-b,h+8,m-b+1,h+8,m-b+5,h,m-b+5,h,m-b+2,h+8,m-b+3})end
zOo[12]=function(ay,w,H,l)local h,m=ab(ay,w,H)af({h,m,h,m-l,h,m-l*0.65,h-l*0.3,m-l*0.65,h+l*0.3,m-l*0.65})end
zOo[13]=function(ay,w,H,l)local h,m=ab(ay,w,H)local i=l/2
local f={}for p=-1,1 do f[#f+1]=h-i+2;f[#f+1]=m+p;f[#f+1]=h+i-2;f[#f+1]=m+p end
af(f);f={}for p=-1,1 do f[#f+1]=h+p;f[#f+1]=m-i+2;f[#f+1]=h+p;f[#f+1]=m+i-2 end
af(f)f={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}af(f);dM(f)end
zOo[14]=function(ay,w,D7)local h,m=ab(ay,w,0)local g=zZz.jq7/zZz.eL8*(D7 and 1 or-1)local f={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;f[#f+1]=h+i;f[#f+1]=m+i*g-p;f[#f+1]=h+e;f[#f+1]=m+e*g-p end
af(f)af({h-3,m-3*g-4,h-2,m-2*g-6,h+2,m+2*g-6,h+3,m+3*g-4})dM({h-5,m-5*g-4,h+5,m+5*g-4,h+5,m+5*g,h-5,m-5*g})end
end
do
local Cl,DG,E3,Fa,G5,M,P,a,aE,ab,aq,bg,bu,bv,cq,cw,cy,de,eI,eR,eZ,fP,fQ,fl,fm,gI,gO,hy,iL,ib,ij,jV,ja,jm,l9,lD,lp,mG,ni,op,pf,qA,qu,qv,s9,tG,y,zZz=Sim.coldEnv[2834]()
zOo[15]=function(ay,w,r,v,b,n,tH,vf)iL(ay,w,ay+r,w+v,b,n,tH);de(ay,w,ay+r,w+v,0,b,{nl=vf or 2,wh=4})end
zOo[16]=function(bc,b5,aS,bd,b,Fo,vf,r)jm(bc,b5,aS,bd,b);de(bc,b5,aS,bd,0,b,{nl=vf,fl=Fo,w=r or 2})end
zOo[17]=function(bc,aS,w,H)local c={}for g=0,6 do local ay=bc+(aS-bc)*g/6;for B,r in ipairs(g%2==0 and{ay,w,H,ay,w+0.1,H-4}or{ay,w+0.1,H-4,ay,w,H})do c[#c+1]=r end end
for B,r in ipairs({aS,w+0.1,H-4,bc,w+0.1,H-4,bc,w,H,aS,w,H})do c[#c+1]=r end
aE(c);fQ({bc,w,H,aS,w,H,aS,w+0.1,H-4,bc,w+0.1,H-4})
end
zOo[18]=function(ay,w,b)local h,m=ab(ay,w,0)local c={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-b;if p%2==1 then i,e=e,i end;c[#c+1]=h+p;c[#c+1]=i;c[#c+1]=h+p;c[#c+1]=e end
aq.path(c)end
zOo[19]=function()local i,e={ab(0.1,0.9,4)},{ab(0.9,0.9,20)}for p=0,1 do aq.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={ab(0.1,0.9,22)},{ab(0.9,0.9,2)};aq.path({o[1],o[2]-p,v[1],v[2]-p})end
end
zOo[20]=function(l)bu(0.86,0.86,13);bu(0.62,0.92,12)aq.flag(0.5,0.4,24,14);gO(0.14,0.2,0.86,0.58,17,8);pf(0.5,0.58,7);de(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
zOo[21]=function()aq.car(0.5,0.88,true);aq.flag(0.36,0.36,24,13)jm(0.16,0.18,0.76,0.66,22);pf(0.46,0.66,8)de(0.16,0.18,0.76,0.66,18,22,{dark=1});de(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
zOo[22]=function()for B,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do iL(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);aE({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});aE({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});eZ(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
zOo[23]=function(l)bu(0.86,0.86,14);bu(0.9,0.5,13)if l%2==0 then aq.cross(0.3,0.66,56,11);fl(0.3,0.66,8,8,34,46,'dome')else aq.cross(0.3,0.66,66,10);gO(0.2,0.56,0.4,0.76,38,28,2)end
de(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});iL(0.34,0.2,0.7,0.72,17,14,'v',3);de(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
zOo[24]=function(l,IA)local O={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,o in ipairs(O)do if not(IA and(g+l)%2==0 or aq.lod>0 and g%3==2)then bu(o[1],o[2],15+(l*7+g*5)%7,(l+g*3)%5<3)end end
return 26
end
zOo[25]=function(l)local function sP(bc,b5,aS,bd,k,rd)local c,A={bc,b5,0},{}for g=0,k do local p=g/k;local H=g%2==0 and 15-(l+g)%3*3 or 5+(l+g)%4*2;for B,r in ipairs({bc+(aS-bc)*p,b5+(bd-b5)*p,H})do c[#c+1]=r end end
for B,r in ipairs({aS,bd,0,bc,b5,0})do c[#c+1]=r end
aE(c)if rd then local i,e,o,v={ab(bc,b5,0)},{ab(aS,bd,0)},{ab(aS,bd,8)},{ab(bc,b5,8)};aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fQ(c)end
for g=0,3 do local h,m=ab(0.2+g*0.2,0.84+(g%2)*0.06,0);aq.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
sP(0.2,0.66,0.72,0.66,4);sP(0.72,0.66,0.72,0.2,3,true)aE({0.3,0.3,0,0.6,0.5,16});sP(0.2,0.2,0.2,0.62,3);sP(0.2,0.2,0.72,0.2,4)return 24
end
zOo[26]=function(l)for g=0,3 do local h,m=ab(0.25+(g*37+l*13)%50/100,0.25+(g*23+l*29)%55/100,0);aq.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
zOo[27]=function(l,B,B,B,w)if w==2 then
iL(0.08,0.3,0.92,0.6,9,7,'u',6);de(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});aE({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif w==3 then eZ(0.16,0.24,0.8,0.6,20,2,5);de(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});bu(0.3,0.84,12);bu(0.7,0.86,11);return 26
elseif w==4 then
iL(0.2,0.22,0.74,0.62,20,10,'v');de(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})aE({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});bu(0.88,0.8,11);return 32 end
for g=2,0,-1 do eI(0.12+g*0.25,0.22,0.23,0.4,16,10,'v',2)end;bu(0.36,0.84,10);bu(0.74,0.86,11);return 30
end
zOo[28]=function(l,B,B,B,w)if w==2 then eZ(0.14,0.2,0.84,0.5,34,4,8);de(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});fl(0.3,0.3,2,2,34,42);fl(0.7,0.3,2,2,34,42);bu(0.5,0.8,13);return 44
elseif w==3 then
eZ(0.12,0.14,0.4,0.86,30,4,3);eZ(0.4,0.14,0.88,0.4,30,4,6);bu(0.66,0.66,14);bu(0.8,0.84,11);return 34
elseif w==4 then
iL(0.16,0.22,0.82,0.52,30,9,'u',5);de(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});bu(0.3,0.8,12);return 42 end
eZ(0.14,0.2,0.84,0.5,32,4,8);bu(0.3,0.76,13);bu(0.62,0.8,14);return 36
end
zOo[29]=function(l)tG(0.2,0.62,0.62,10);gO(0.16,0.2,0.7,0.6,14,9);de(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=ab(0.8,0.8,0);aq.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});bu(0.86,0.36,13);return 26 end
zOo[30]=function(l)aq.redcross(0.44,0.42,22,8);gO(0.2,0.24,0.68,0.6,14,8);de(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});bu(0.86,0.6,13);bu(0.3,0.88,11);return 32 end
zOo[31]=function(c,v,l)local o=bv.raw(c.cells[v])if o=='f'or o=='H'then if l%3>0 then return lp(l,l%2==0)end
elseif o=='a'then if l%3==0 then return fm(l)end
elseif l%5==0 then return lp(l,true)end
return Cl(l)end
zOo[32]=function(c,v,k)local l=bg(a.st.seed,c.id*43+k,841)%1000
local g,f=y.at(c,k)if not g then return Fa(c,v,l)end
local cn=y.stageOf(f)
if cn==1 then return gI()end
if y.condOf(f)==0 then return op(l)end
if cn==2 then fP()end
local x=cq[g.id]return x and x(l,a.year(),1,cn==2,g.v)or 20
end
zOo[33]=function(c,v,mI,e_,aO,as)if not mI then aq.begin(0,jV,479,ni,hy,ja,qu,qv)end
e_=e_ or{}local dC=c.cells[v]local oL,sV=false,false
for p=1,6 do
local b9=bv.side(dC,p)if b9 and(bv.land(b9)=='w'or bv.river(dC,b9))then oL=true end
if b9 and bv.land(b9)=='f'then sV=true end
end
local function bw(j,C)local h,m=qu+(j-C)*hy,qv+(j+C+1)*ja
if h>-hy and h<480+hy and m>jV-ja and m<ni+ja+30 then
aq.at(j,C)if j>=0 and j<eR and C>=0 and C<eR then
local k=(v-1)*eR*eR+C*eR+j+1
e_[C*eR+j+1]=E3(c,v,k)or 10
aE({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(aq.lod>1 and(j+C)%2==0)then G5(c,v,j,C,oL,sV)end
if mI then aq.play(mI,qA)end
end
end
local function gY()aq.at(0,0)for g=0,3 do aq.car(0.6+(c.id*7+g*31)%50/10,({3,1,5,2})[g+1],true)end
for B,i in ipairs({2.96,3.04})do aE({i,6,0,i,11,0});aE({i,0,0,i,-6,0});aE({6,i,0,11,i,0});aE({0,i,0,-6,i,0})end
if mI then aq.play(mI,qA)end
end
if mI then
if aO==l9 then
mI:rect(0,0,480,qA+1,{fill=true,color=0})gY()end
for N=aO,as do for j=M(11,N+5),P(-5,N-11),-1 do bw(j,N-j)end end
return e_
end
for N=s9,l9,-1 do for j=P(-5,N-11),M(11,N+5)do bw(j,N-j)end end
gY()return aq.tidy(),e_
end
zOo[34]=function(c,v,K)local I=a.Map
local fI=I and I.board()if not fI then zZz.ju0=nil;return end
if not(zZz.ju0 and zZz.ju0[1]==K and zZz.ju0[2]==fI)then zZz.ju0={K,fI,{},l9}end
local e_,aO=zZz.ju0[3],zZz.ju0[4]local as=aO==l9 and 1 or M(s9,aO+2)local Y=I.paint(function(t)aq.lod=0
aq.canvas(hy,ja,qu,qv-jV)aq.record(true)lD(c,v,t,e_,aO,as)end)aq.record()if not Y then zZz.ju0=nil;return end
zZz.ju0[4]=as+1
if as<s9 then return false end
zZz.ju0=nil
for k=1,36 do e_[k]=(e_[k]or 10)//1 end
return{key=K,img=fI,tall=e_}end
zOo[35]=function(c,v)local K=ij(c,v)if not cw.stale(c,v)then return true end
if not(zZz.lV1 and zZz.lV1[1]==K)then
cw.cache,zZz.lV1=nil,nil
local o=ib(c,v,K)
if o==false then return end
cw.cache=o or mG(c,v,K)if cw.cache then return true end
zZz.lV1={K,coroutine.create(function()local F,e_
for Gf=0,3 do aq.lod=Gf;F,e_=lD(c,v);if#F<=800 then break end end
aq.lod=0
aq.out={}for k=1,36 do e_[k]=(e_[k]or 10)//1 end
return{key=K,out=F,tall=e_}end)}return
end
local o8=zZz.lV1[2]aq.co=o8
for B=1,DG do
local Y,o=coroutine.resume(o8)if not Y then zZz.lV1=nil;aq.lod=0;error(o,0)end
if o then
zZz.lV1=nil
cy(c,v,o)cw.cache=o
return true
end
end
end
end
do
local Af,Az,E2,E4,FR,G,I,IH,J,M,P,V,X,Z,a,a6,aC,aT,aW,aX,bX,bg,bu,bv,cb,ck,d7,dv,eE,fb,ge,h5,hW,ij,is,iv,ix,iy,iz,jN,jO,jX,k2,kA,ke,lJ,lL,lY,la,lq,mS,mW,mk,oG,oU,pQ,pU,pY,pi,ps,qB,qW,r1,sh,sn,tc,ue,v6,v7,vV,wN,wn,y,yB,yC,yP,yT,z7,zV,zm,zn,zZz=Sim.coldEnv[2835]()
zOo[36]=function(h,m,b,pS)local ap={}if pS then Af(ap,h,m,b/15)else yT(ap,h,m,b)end
bX(ap)end
zOo[37]=function(j,h,m,n,ne,wv,dL)local function C(g,k)return bg(7,j,930+g+n)%k end
local ap={h-ne,m+n}for g=3,1,-1 do ap[#ap+1]=h-aW(ne*g/4)+C(g,5)-2;ap[#ap+1]=m+aW(n*g/4)-C(g+4,4)end
ap[#ap+1]=h;ap[#ap+1]=m
local function hG(bq)return h+(bq-m)*wv/n end
for g=1,4 do
local bq=m+aW(n*g/4)-(g<4 and C(g+8,4)or 0)local qr=aW(hG(bq))+(g<4 and C(g+12,4)-1 or 0)if dL and qr>dL(bq)then break end
ap[#ap+1]=qr;ap[#ap+1]=bq
end
for g=#ap-3,9,-2 do
ap[#ap+1],ap[#ap+2]=ap[g],ap[g+1]end
local co=false
local hn=h
for g=0,n-5,3 do
if g%9==6 then hn=hn-2 elseif g>0 then hn=hn+(g%2==0 and 1 or 2)end
hn=P(h-2,M(hn,hG(m+g)-1))local ej=g<n*0.35 and n*0.62 or(n-g)*(0.55+C(g,5)/10)local et,bR=hn,m+g
while bR-m-g<ej and bR<m+n and not(dL and et+wv/n*2>dL(bR+2))do bR=bR+2;et=et+wv/n*1.7 end
local i,e,o,v=hn,m+g,et,bR
if co then i,e,o,v=o,v,i,e end
co=not co
local k=#ap
ap[k+1],ap[k+2],ap[k+3],ap[k+4]=aW(i),aW(e),aW(o),aW(v)end
if#ap>qB*2 then for g=#ap,qB*2+1,-1 do ap[g]=nil end end
bX(ap)if n>26 then
local dz,dF=h-aW(ne*0.45),m+aW(n*0.55)
bX({h-3,m+aW(n*0.2),h-5,m+aW(n*0.38),dz+3,dF-2,dz+2,dF+aW(n*0.2),dz-3,m+aW(n*0.9),dz+2,dF+aW(n*0.2),dz+5,m+aW(n*0.86),dz+3,dF-2})end
end
zOo[38]=function(h,m,r,b)local ap={}for g=0,8 do
local c=g/8
ap[#ap+1]=h-r+aW(2*r*c);ap[#ap+1]=m-aW(b*math.sin(3.14*c)*(1.12-0.24*c))end
for g=7,3,-1 do
local c=g/8
local bl,bA=h-r+2*r*c,m-b*math.sin(3.14*c)*(1.12-0.24*c)local L=b*(0.25+0.09*(g%3)+0.05*g)
local k=#ap
ap[k+1],ap[k+2],ap[k+3],ap[k+4],ap[k+5],ap[k+6]=aW(bl),aW(bA),aW(bl+3),aW(bA+L),aW(bl),aW(bA)end
bX(ap)end
zOo[39]=function(h,m,r,b,n,gH)
zZz.gd0=zZz.gd0+1;aT.cut(h,m-b,r,b)local ap,co={},false
for g=0,n do
local jr=aW(g*0.8)local i,e=h-2+jr,h+r+1-jr
if co then i,e=e,i end
co=not co
local k=#ap
ap[k+1],ap[k+2],ap[k+3],ap[k+4]=i,m-b-g,e,m-b-g
end
bX(ap)local sY=m-a6(b*0.55)bX({h,m-b,h,m,h+r-1,m,h+r-1,m-b})
for g=1,gH or 1 do d7(h+aW(r*g/((gH or 1)+1))-1,sY-1,2,3)end
end
zOo[40]=function(h,m)local f7=h%4-2
return{h-5,m-3,h-2,m+2,h-2+f7,m-5,h,m+2,h+2+f7,m-4,h+2,m+2,h+5,m-3}end
zOo[41]=function(x,w,h,m)if x=='b'then k2(w,h-20,m-30,20,13,13);k2(w,h+21,m+4,19,13,13)
elseif x==0 then
local jv,db=h+18,m-8
k2(w,h-9,m-38,48,24,25,function(bq)return bq<db and 999 or jv-(bq-db)*15/30 end)k2(w,jv,db,30,15,17)elseif x==1 then
local jv,db=h-14,m-14
k2(w,jv,db,36,20,20)k2(w,h+14,m-34,30,13,18)bX({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})
else
k2(w,h,m-40,34,18,20)k2(w,h-19,m-2,26,15,14);k2(w,h+18,m,25,14,15)end
end
zOo[42]=function(x,h,m)local function r6(fq,fY,r,b,pe,bL)local ap,co={},false
local function p(ay,w)return aW(h+fq+ay+w*0.45),aW(m+fY+w-ay*0.22)end
local function f(ay,w)local i,e=p(ay,w);ap[#ap+1]=i;ap[#ap+1]=e end
f(0,0);f(r,0);f(r,b);f(0,b);f(0,0)for g=bL,(pe and r or b)-1,bL do
local i,e=pe and g or 0,pe and 0 or g
local o,v=pe and g or r,pe and b or g
if co then i,e,o,v=o,v,i,e end
co=not co
f(i,e);f(o,v)
end
bX(ap)end
r6(-34,-12,26,17,x,4);r6(-4,-20,30,18,not x,3);r6(-24,10,22,17,not x,99);r6(3,3,25,18,x,5)end
zOo[43]=function(j,h,m,mq)local qo=J(j)local function n(g,k)return fb(j,900+g,k)-1 end
if qo==0 then
local i,e=n(1,24)-12,n(2,16)-8
Z(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});Z(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})if fb(j,71,30)==1 then
Z(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})Z(h,m-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif qo then
for g=-2,2 do local L=24-math.abs(g)*5+n(g+5,6);Z(h+n(g+9,8)-4,m+g*8,{-L,0,L,0})end
if FR(j)then Z(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local la,j_=G(j),aC(j)local o9=dv(j)==1
if mq then
if la==3 then local w=fb(j,899,4);ij('mb'..w,h,m,pY,'b',w,h,m)elseif j_==1 then
oG({{h-27,m-8,14,not o9 and n(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not o9 and n(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})elseif la==2 then ke(h-18,m-12,13,9);ke(h+18,m+20,13,8)
elseif j_==2 then Z(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});Z(h,m,{10,22,26,13,30,16,14,25,10,22})elseif j_==3 then oG({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if la==3 then
local x,w=n(3,3),fb(j,899,4)ij('m'..x..w,h,m,pY,x,w,h,m)
if j_==1 then oG({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif j_==1 then
local O={}local bO=la==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if la==2 then ke(h-12,m-20,18,12);ke(h+17,m-16,15,10)end
for p,sp in ipairs(bO)do
for g=1,sp[2]do
local sK=h+(g-(sp[2]+1)/2)*sp[3]+(p%2==0 and 4 or-4)+n(p*7+g,5)-2
O[#O+1]={aW(sK),m+sp[1]+n(p*5+g,5)-2,13+n(p*3+g,4),not o9 and n(p*11+g,4)==0}end
end
oG(O)elseif la==2 then
ke(h+4,m-12,22,13);ke(h-16,m+8,19,12)
ke(h+18,m+12,18,11)if j_==3 then oG({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif j_==2 then Z(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif j_==2 then
local x=n(4,2)==0
ij(x and'p1'or'p2',h,m,lL,x,h,m)if n(5,3)==0 then ij('farm',h-18,m+20,yP,h-18,m+20)else oG({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif j_==3 then
ps(h-24+n(0,7)-3,m-10+n(6,6)-3)ps(h+24+n(2,7)-3,m-6+n(8,6)-3)ps(h+15+n(4,7)-3,m+18+n(10,6)-3)ps(h+4+n(1,7)-3,m-20+n(7,6)-3)ps(h-10+n(3,7)-3,m+12+n(9,6)-3)if n(8,3)>0 then
bu(h-18,m+26,13,true)bu(h+3,m+2,14,true)
end
elseif j_==4 then
for g=0,2 do
local bW,b2=h+({-8,8,-10})[g+1],m+({-16,2,20})[g+1]Z(bW,b2,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for g=0,3 do
local bW,b2,l=h+({-18,12,-6,22})[g+1],m+({-6,-14,20,14})[g+1],1+n(g+3,2)*0.3
local ap={}for B,w in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ap[#ap+1]=aW(w*l)end
Z(bW,b2,ap)end
end
end
zOo[44]=function(O,h,m,aH)local F={}if aH then
for g=1,#O do local i,e=O[g][1],O[g][2];F[g]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function Ek(f,p)local ap={}for g=0,4 do
local c=g/4
ap[g+1]={(1-c)^2*f[1]+2*c*(1-c)*h+c*c*p[1],(1-c)^2*f[2]+2*c*(1-c)*m+c*c*p[2]}end
return ap
end
if#O==1 then return{{O[1],{h,m}}}end
F[1]=Ek(O[1],O[2])local cs=F[1][3]
for g=3,#O do F[g-1]={O[g],cs}end
return F
end
zOo[45]=function(ap)local F,bm={aW(ap[1]),aW(ap[2])},3
for g=1,#ap-3,2 do
local cc,cd,bW,b2=ap[g],ap[g+1],ap[g+2]-ap[g],ap[g+3]-ap[g+1]local ej=(bW*bW+b2*b2)^0.5
while bm<ej do
local i,e=cc+bW*bm/ej,cd+b2*bm/ej
local eO,cZ=-b2*3/ej,bW*3/ej
local k=#F
F[k+1],F[k+2]=aW(i),aW(e)F[k+3],F[k+4]=aW(i+eO),aW(e+cZ)F[k+5],F[k+6]=aW(i-eO),aW(e-cZ)F[k+7],F[k+8]=aW(i),aW(e)if#F>(qB-4)*2 then bX(F);F={aW(i),aW(e)}end
bm=bm+6
end
bm=bm-ej
end
F[#F+1],F[#F+2]=aW(ap[#ap-1]),aW(ap[#ap])bX(F)end
zOo[46]=function(cV,fJ,f0)
local m0,bF,aE=lY(),lY(),lY()local p_,pZ,ho=pQ(),pQ(),{}local bt,mq={},{}local ek=bv.net()local function as(dj)return function(i,e,o,v)hW(dj,i,e,o,v)end end
local ff=zZz.ed8 or zZz.e39==wN
local a1,aY=zZz.fF4+(ff and 0 or 26),zZz.fF4+(ff and 480 or 453)
zZz.dm14={}if zZz.ed8 then
for e=P(0,(zZz.gs5-112)//69),M(bv.h-1,(zZz.g63+112)//69)do
for i=P(0,(zZz.fF4-152)//80),M(bv.w-1,(zZz.g56+112)//80+1)do
local h,m=i*80+e%2*40,e*69
if h>=zZz.fF4-112 and h<=zZz.g56+112 and m>=zZz.gs5-112 and m<=zZz.g63+112 then
zZz.dm14[#zZz.dm14+1]={h,m,bv.idx(i,e),h<zZz.fF4-52 or h>zZz.g56+52 or m<zZz.gs5-52 or m>zZz.g63+52}
end
end
end
else
for j=1,bv.w*bv.h do
local h,m=zn(j)local ay,w=h-zZz.fF4,m-zZz.gs5+eE
if ay>=0 and ay<(ff and 481 or 480)and w>=107 and w<=(ff and 600 or 530)then zZz.dm14[#zZz.dm14+1]={h,m,j}end
end
end
if X.sides~=a.st then zZz.jE15,X.sides={},a.st end
if X.ways~=ek then zZz.kx16,X.ways={},ek end
for g=1,#zZz.dm14 do
local h,m,j,bB=zZz.dm14[g][1],zZz.dm14[g][2],zZz.dm14[g][3],zZz.dm14[g][4]local dQ=zZz.jE15[j]or vV(j)if bB then dQ=dQ&63 end
if dQ~=0 then
for v=1,6 do
local Bk,m0,lN=dQ>>v-1&1==1,dQ>>v+5&1==1,dQ>>v+11&1==1
local C=(Bk or m0 or lN)and cb(j,v)
local K=C and pi(j,C)if K and not bt[K]then
bt[K]=true
local u=v%6+1
local aY,az,dk,dl=h+ix[v],m+iy[v],h+ix[u],m+iy[u]if m0 then sh(p_,aY,az,dk,dl)end
if lN and not bB then
qW(aY+(dk-aY)/5,az+(dl-az)/5,dk-(dk-aY)/5,dl-(dl-az)/5,true)
end
if Bk then
sh(pZ,aY,az,dk,dl)local hx,sY=h,m
if J(j)==nil then hx,sY=h+ix[v]+ix[u],m+iy[v]+iy[u]end
for p=1,2 do
local ct,bJ=p==1 and aY or dk,p==1 and az or dl
local iR=(ct+2048)*8192+bJ+2048
local l=ho[iR]or{0,0,ct,bJ};ho[iR]=l
l[1],l[2]=l[1]+(hx-ct)/46,l[2]+(sY-bJ)/46
end
ho[#ho+1]={aY,az,dk,dl}end
end
end
end
local jL=bB and 0 or zZz.kx16[j]or wn(j,ek)if jL~=0 then
local ig,sm={},{}for v=1,6 do
if jL>>v-1&65~=0 then
local u=v%6+1
local Z={h+(ix[v]+ix[u])/2,m+(iy[v]+iy[u])/2}if jL>>v-1&1==1 then ig[#ig+1]=Z;mq[j]=true end
if jL>>v+5&1==1 then sm[#sm+1]=Z end
end
end
local aH=bv.owner(j)if#ig>0 and I.on[2]then
for B,f in ipairs(zm(ig,h,m,aH))do
Az(bF,mS(f,2.5));Az(bF,mS(f,-2.5))end
end
if#sm>0 and I.on[3]then
for B,f in ipairs(zm(sm,h,m,aH))do
IH(mS(f,8))
end
end
end
end
lJ(bF)bF,bt,p_.id,pZ.id=nil,nil,nil,nil
if not zZz.ed8 and p_.n+pZ.n>24 then a.collect()end
sn(p_,function(i,e,o,v)hW(m0,i-1,e-1,o-1,v-1);hW(m0,i+1,e+1,o+1,v+1)end,3)sn(pZ,function(i,e,o,v)hW(aE,i,e,o,v);hW(aE,i,e+1,o,v+1)end,2.5)
lJ(aE);lJ(m0)aE,m0,p_,pZ=nil,nil,nil,nil
if not zZz.ed8 and#ho>0 then a.collect()end
for p=5,15,5 do
if#ho==0 then break end
local n,i8=pQ(),lY()for B,l in ipairs(ho)do
local i,e=ho[(l[1]+2048)*8192+l[2]+2048],ho[(l[3]+2048)*8192+l[4]+2048]
local zB,mJ=P(0.3,(i[1]^2+i[2]^2)^0.5),P(0.3,(e[1]^2+e[2]^2)^0.5)sh(n,i[3]+i[1]/zB*p,i[4]+i[2]/zB*p,e[3]+e[1]/mJ*p,e[4]+e[2]/mJ*p)end
sn(n,p==15 and function(i,e,o,v)if a6(i+e)%3>0 then hW(i8,i,e,o,v)end end or as(i8),1)lJ(i8)
end
ho=nil
if not zZz.ed8 then a.collect()end
local hE={}local f7=0
while f7<2 and not zZz.ed8 do
local bV=0
for g=1,#zZz.dm14 do
local h,j=zZz.dm14[g][1],zZz.dm14[g][3]local z=bv.owner(j)if z and h>=a1 and h<=aY then bV=bV+v6(hE,v7(a.st.towns[z],j,f7,fJ))[2]end
end
if zZz.gd0+bV<=zZz.e39-40 then break end
f7=f7+1
end
local eL,jq,h9
for g=1,#zZz.dm14 do
local h,m,j=zZz.dm14[g][1],zZz.dm14[g][2],zZz.dm14[g][3]local z=bv.owner(j)if z and(zZz.ed8 and not zZz.dm14[g][4]or not zZz.ed8 and h>=a1 and h<=aY)then E4(h,m,hE,v7(a.st.towns[z],j,f7,fJ))end
if j==fJ then eL,jq,h9=h,m,z end
if f0 then
for v=1,3 do
local C=cb(j,v)if C and f0[pi(j,C)]then
local na,nb=ix[v]+ix[v%6+1],iy[v]+iy[v%6+1]for b=0,3 do
local ct,bJ=aW(h+na*b/4),aW(m+nb*b/4)if ct>zZz.fF4+3 and ct<zZz.g56-3 and bJ>zZz.gs5+3 and bJ<zZz.g63-3 then d7(ct-2,bJ-2,5,5)end
end
end
end
end
end
hE=nil
zZz.lm13={}local k=#zZz.dm14
local zy=1
if not zZz.ed8 then for B,p in ipairs({17,19,23})do if k%p~=0 then zy=p;break end end end
local dM=a.memKB()for A=1,k do
if zZz.gd0>=zZz.e39 and not zZz.ed8 then break end
if A%4==0 and a.memKB()>dM+96 then a.collect();dM=a.memKB()end
local o=zZz.dm14[(A*zy)%k+1]local h,m,j=o[1],o[2],o[3]if not o[4]and(ff or h-zZz.fF4>=34 and h-zZz.fF4<=445)and not bv.owner(j)and(I.on[4]or J(j)~=nil)then
E2(j,h,m,mq[j])end
end
zZz.lm13=nil
if zZz.ed8 then return end
local ay,w=zZz.ey7[1],zZz.ey7[2]is()for g=1,#zZz.dm14 do local o=zZz.dm14[g];o[1],o[2]=o[1]+ay,o[2]+w end
a1,aY=a1+ay,aY+ay
if eL then eL,jq=eL+ay,jq+w end
if eL and eL>16 and eL<463 then zV(eL,jq-(h9 and 16 or 0))end
for g=1,#zZz.dm14 do
local h,m,j=zZz.dm14[g][1],zZz.dm14[g][2],zZz.dm14[g][3]local z=bv.owner(j)if I.on[1]and z and a.st.towns[z].cells[1]==j and m>=107 and m<=530 and h>=a1 and h<=aY then
local aa=y.name(a.st.towns[z])local r=M(150,a.U.width(aa,17)+14)local a2=m+18;local ba=V(h-r//2,6,(a2>298 and 416 or 474)-r)aT.cut(ba-1,a2-1,r+2,26);aT.box(ba,a2,r,24);aT.box(ba+1,a2+1,r-2,22)aX(ba+7,a2+2,aa,17)end
end
end
zOo[47]=function(cV)
local fx=bv.w*bv.h
for k=1,fx do
if zZz.gd0>=zZz.e39 and not zZz.ed8 then break end
local j=(k*37)%fx+1
if I.on[4]and J(j)==nil and not bv.owner(j)then
local h,m=cV(j)if G(j)==3 then bX({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aC(j)==1 then
if j%2==0 then bX({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(j)==2 then if j%2==0 then bX({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
end
zOo[48]=function(fJ,f0,a3)local dz,dF=460/bv.w,452/bv.h
local bF,mZ=lY(),lY()local l2,kt=pQ(),pQ()local ek=bv.net()if X.sides~=a.st then zZz.jE15,X.sides={},a.st end
if X.ways~=ek then zZz.kx16,X.ways={},ek end
local et,bR={},{}for v=1,6 do et[v],bR[v]=ix[v]*dz/80,iy[v]*dF/69 end
local function cV(j)local h,m=pU(j,dz,dF)return aW(h),aW(m)end
if a3==4 then return la(cV)end
for j=1,bv.w*bv.h do
local h,m=pU(j,dz,dF)
local dQ,jL=zZz.jE15[j]or vV(j),zZz.kx16[j]or wn(j,ek)if dQ&29127~=0 or jL&455~=0 then for v=1,3 do
local u,l,w=v+1,dQ>>v-1,jL>>v-1
if a3==3 and l&65==64 or a3~=3 and l&(a3==1 and 4096 or a3==2 and 1 or 4161)~=0 then
local aY,az,dk,dl=h+et[v],m+bR[v],h+et[u],m+bR[u]
if a3~=1 and l&65~=0 then sh(l&1==1 and l2 or kt,aY,az,dk,dl)end
if(a3 or 1)==1 and l&4096~=0 then qW(aY+(dk-aY)/4,az+(dl-az)/4,dk-(dk-aY)/4,dl-(dl-az)/4,false)end
end
if(a3 or 1)==1 and w&65~=0 then
local iZ,hS=h+et[v]+et[u],m+bR[v]+bR[u]if I.on[2]and w&1==1 then
hW(bF,h,m,iZ,hS)hW(bF,h,m,h,m+1);hW(bF,h,m+1,iZ,hS+1)end
if I.on[3]and w&64~=0 then
hW(mZ,h+2,m+3,iZ+2,hS+3)local jv,db=(h+iZ)/2+2,(m+hS)/2+3
hW(mZ,jv,db,jv-(hS-m)*0.2,db+(iZ-h)*0.2)end
end
end end
if(a3 or 1)==1 and J(j)==1 then bX({aW(h-dz/3),aW(m),aW(h+dz/3),aW(m)})end
end
lJ(bF);lJ(mZ)bF,mZ,l2.id,kt.id=nil,nil,nil,nil
if not zZz.ed8 then a.collect()end
local function Cm(l0,EZ)local dj=lY()sn(l0,function(i,e,o,v)hW(dj,i,e,o,v)if EZ then hW(dj,i,e+1,o,v+1)end
if#dj.pos>=240 then
lJ(dj);dj=lY()if not zZz.ed8 then a.collect()end
end
end,1,3)lJ(dj)end
Cm(l2,true)l2=nil
if not zZz.ed8 then a.collect()end
Cm(kt,false)kt=nil
if a3==2 or a3==3 then return end
if not zZz.ed8 then a.collect()end
for z,c in ipairs(a.st.towns)do
local h,m=cV(c.cells[1])local bK=y.pop(c)local br=bK>=1200
d7(h-(br and 3 or 2),m-(br and 3 or 2),br and 7 or 5,br and 7 or 5)if z==1 then zZz.gd0=zZz.gd0+1;aT.box(h-6,m-6,13,13)end
end
for j=1,bv.w*bv.h do
local h,m=cV(j)if f0 then for v=1,3 do local C=cb(j,v);if C and f0[pi(j,C)]then d7(h-1,m-1,4,4)end end end
end
for e=1,bv.h-1,2 do
local ap={}for i=0,bv.w do
local j=i<bv.w and bv.idx(i,e)if j and J(j)==0 then
local h,m=pU(j,dz,dF)local k=#ap
ap[k+1],ap[k+2],ap[k+3],ap[k+4]=aW(h-dz*0.25),aW(m+1),aW(h+dz*0.25),aW(m-1)else bX(ap);ap={}end
end
end
if a3==1 then return end
la(cV)if zZz.ed8 then return end
if fJ then local h,m=cV(fJ);zV(h,m)end
for z,c in ipairs(a.st.towns)do
if I.on[1]and(y.pop(c)>=1200 or c.cells[1]==fJ or I.shot and c.cells[1]==I.shot.from)then
local h,m=cV(c.cells[1])
local aa=y.name(c)local r=a.U.width(aa,14)+6
local ba,a2=V(h-r//2,2,478-r),M(m+8,ge-16)aT.cut(ba,a2,r,17);aX(ba+3,a2,aa,14)end
end
end
zOo[49]=function(g,h,m)
local r,b=g:match('(%d+)_(%d+)');z7(h,m,math.tointeger(tonumber(r)),math.tointeger(tonumber(b)))end
zOo[50]=function(g,h,m)
local x=g:sub(1,1);pY(math.tointeger(tonumber(x))or x,math.tointeger(tonumber(g:sub(2))),h,m)end
zOo[51]=function(a1,bi,aY,az)if not zZz.lk10 then return end
if not zZz.ca21 then
zZz.ca21={}for k,p in ipairs(oU)do for g,w in ipairs(p[6])do zZz.ca21[p[5]:format(w)]=k*64+g end end
end
local O,xJ={},{}local function dG(aa)if not xJ[aa]and not zZz.qa12[aa]and zZz.ca21[aa]then xJ[aa]=true;O[#O+1]=aa end end
if not next(zZz.qa12)then
for aa,Z in pairs(zZz.ca21)do if Z<6*64 then O[#O+1]=aa end end
table.sort(O)end
local ek=bv.net()for e=P(0,(bi-52)//69),M(bv.h-1,(az+52)//69+1)do
for i=P(0,(a1-92)//80),M(bv.w-1,(aY+52)//80+1)do
local j=bv.idx(i,e)local z=bv.owner(j)if z then dG('t_'..v7(a.st.towns[z],j,0))elseif J(j)==nil and G(j)==3 then
dG('m'..((zZz.kx16[j]or wn(j,ek))&63~=0 and'b'or fb(j,903,3)-1)..fb(j,899,4))
end
end
end
if#O==0 then return end
for L,fI in ipairs({zZz.lk10,zZz.dZ19.img})do
local a3={}for B,aa in ipairs(O)do if oU[zZz.ca21[aa]//64].layer==L then a3[#a3+1]=aa end end
if#a3>0 then
zZz.sd11=true
local Y,be=pcall(r1,fI,function(t)for B,aa in ipairs(a3)do
local k,g=zZz.ca21[aa]//64,zZz.ca21[aa]%64
local p=oU[k]local h,m=p.at[g]%1024,p.at[g]//1024
is(h,m,h+p[1]-1,m+p[2]-1,tc,t)p[7](p[6][g],h+p[3],m+p[4])end
end)zZz.sd11=false
if not Y then error(be,0)end
for B,aa in ipairs(a3)do
local p=oU[zZz.ca21[aa]//64]
local Z=p.at[zZz.ca21[aa]%64]local h,m=Z%1024,Z//1024
zZz.qa12[aa]={h,m,p[1],p[2],p[3],p[4],{src={x=h,y=m,w=p[1],h=p[2]}},fI}end
end
end
end
zOo[52]=function(a1,bi,aY,az)local f6=a1//jO
if aY//jO>f6 then
ck(a1,bi,f6*jO+jO-1,az)return ck(f6*jO+jO,bi,aY,az)end
if X.ways~=bv.net()then zZz.kx16,X.ways={},bv.net()end
zZz.cm1=a.st.seed
mW(iz+a1*kA,mk+bi*jN,iz+(aY+1)*kA-1,mk+(az+1)*jN-1)
r1(zZz.fB20[f6%2+1],function(t)local O={}for C=bi//h5,az//h5 do O[#O+1]=-iz-jO*kA*f6;O[#O+1]=-mk-h5*jN*C end
is(iz+a1*kA,mk+bi*jN,iz+(aY+1)*kA-1,mk+(az+1)*jN-1,O,t)aT.cut(zZz.fF4,zZz.gs5,zZz.g56-zZz.fF4+1,zZz.g63-zZz.gs5+1)yB()end)zZz.fB20.whole={}
for m=bi,az do for h=a1,aY do zZz.fB20.have[m%h5*iv+h%iv+1]=m*256+h end end
end
zOo[53]=function(fx)if X.sides~=a.st then zZz.jE15,X.sides={},a.st end
if not zZz.dZ19.done then
local k,e6=0,bv.w*bv.h
for j=1,e6 do
if not zZz.jE15[j]then vV(j);k=k+1;if k>=200 and not fx then return end end
end
zZz.dZ19.done=0
if not fx then return end
end
for a3=zZz.dZ19.done+1,fx and 4 or zZz.dZ19.done+1 do
r1(zZz.dZ19.img,function(t)is(0,eE,479,ge,{0,-eE},t)if a3==1 then aT.cut(0,eE,480,ge-eE+1)end
yC(nil,nil,a3)end)zZz.dZ19.done=a3
end
if zZz.dZ19.done==4 then zZz.dZ19.done,zZz.dZ19.key=nil,zZz.fB20.key end
end
zOo[54]=function(t,br,cV,fJ,f0)if f0 then
for j=1,bv.w*bv.h do
for v=1,3 do
local C=cb(j,v)if C and f0[pi(j,C)]then
local h,m=I.spot(j,br,cV)if br then t:rect(h-1,m-1,4,4,lq)
else
local na,nb=ix[v]+ix[v%6+1],iy[v]+iy[v%6+1]for b=0,3 do
local ct,bJ=aW(h+na*b/4),aW(m+nb*b/4)if ct>3 and ct<476 and bJ>eE+3 and bJ<ge-3 then t:rect(ct-2,bJ-2,5,5,lq)end
end
end
end
end
end
end
if fJ then
local h,m=I.spot(fJ,br,cV)if not br and bv.owner(fJ)then m=m-16 end
if h>16 and h<463 and m>eE and m<ge then ue(t,{h-14,V(m-27,eE,ge-29)})end
end
if not I.on[1]then return end
for B,c in ipairs(a.st.towns)do
local o=c.cells[1]local h,m=I.spot(o,br,cV)if br then
if y.pop(c)>=1200 or o==fJ or I.shot and o==I.shot.from then
local aa=y.name(c)
local r=a.U.width(aa,14)+6
local ba,a2=V(h-r//2,2,478-r),M(m+8,ge-16)t:rect(ba,a2,r,17,jX);t:text(ba+3,a2,aa,{font=a.U.font(14)})end
elseif h>=0 and h<=480 and m>=107 and m<=530 then
local aa=y.name(c)local r=M(150,a.U.width(aa,17)+14)
local a2=m+18;local ba=V(h-r//2,6,(a2>298 and 416 or 474)-r)t:rect(ba-1,a2-1,r+2,26,jX);t:rect(ba,a2,r,24);t:rect(ba+1,a2+1,r-2,22)t:text(ba+7,a2+2,aa,{font=a.U.font(17)})end
end
end
end
do
local E,I,J,a,aQ,cw,d,gf,ns,s,y,zZz=Sim.coldEnv[2837]()
zOo[55]=function()local q,b=a.st,a.st.hero
local bh=E.town()I.pin=bh.cells[1]I.center=I.center or I.pin
local x5
local function hQ(t)x5(t)
I.draw(t)s.hit(0,82,480,494,function(h,m)local j=I.hexAt(h,m)if not j then return end
I.sel=j
if I.big then I.big=false;I.center=j end
end)local dQ={{function(h,m)I.pic(t,'flag',h,m)end,s.link('spots')},{function(h,m)I.pic(t,'layers',h,m)end,s.link('layers')},
{function(h,m)t:rect(h-10,m-1,21,3,{fill=true});t:rect(h-1,m-10,3,21,{fill=true})end,function()if I.big then I.big=false;I.center=I.sel or I.pin;return end
local z=J.owner(I.sel or I.pin)if z==bh.id then s.openWard(y.wardAt(bh,I.sel or I.pin))elseif z then a.note(d(-860))
else a.note(d(-861))end
end},{function(h,m)t:rect(h-10,m-1,21,3,{fill=true})end,function()I.big=true end},{function(h,m)I.pic(t,'aim',h,m)end,function()I.big=false;I.center=I.pin;I.sel=nil end}}
for g,e in ipairs(dQ)do
local a2=327+49*(g-1)s.paper(422,a2,52,45);s.round(422,a2,51,44)e[1](448,a2+22)s.hit(422,a2,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for j=1,3 do s.fill(427+j*9,313-j*8,6,j*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function x5(t)local dO=I.sel or I.pin
local z=J.owner(dO)s.paper(0,577,480,128)gf(t,582,118)if a.said then
local ce=s.wrap(a.said,17,440)for g=1,math.min(#ce,5)do s.text(20,588+(g-1)*21,ce[g],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local c=q.towns[z]local bK=y.pop(c)I.pic(t,bK<200 and'hut'or'place',42,640)t:rect(76,592,1,98,{fill=true})s.bold(88,590,y.name(c),22)s.text(88,620,a.F(d(-862),y.class(c),bK),17)if z==bh.id then
local v=y.wardAt(c,dO)s.text(88,644,d(-863),17)s.text(88,666,a.Civic.ward(c,v),16)aQ(t,316,596,146,90,d(-864),function()s.openWard(v)end,true)else
local aF=J.reach(bh.id)[z]s.text(88,644,aF and a.F(d(-865),a.span(aF))or d(-866),17)
local aX=a.Civic.ward(c,y.wardAt(c,dO))s.text(88,666,aX..(y.rail(c)and d(-867)or''),16)aQ(t,316,596,146,90,d(-868),function()s.go('trip',z)end,true)end
else
local o=J.raw(dO)I.pic(t,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
t:rect(76,592,1,98,{fill=true})local aT=a.Wild
local m3=aT.found(dO)s.bold(88,590,s.clip(m3 and aT.spotName(m3)or a.T(ns[o]),22,o~='s'and o~='l'and 220 or 370),22)if o~='s'and o~='l'then
s.text(88,620,s.pick(222,16,d(-869),d(-870)),16)
s.text(88,644,a.F(d(-871),aT.far(dO)*J.KM),16)aQ(t,316,596,146,90,d(-872),function()aT.start(dO)end,true)return
end
s.text(88,620,d(-869),17)s.text(88,644,s.pick(384,16,d(-873),d(-874)),16)
end
end
return{{'img',0,hQ}}end
zOo[56]=function()if I.shot or I.quick or not cw.quick()then return end
local c=E.town()local v=c and(zZz.pW1==c.id and c.cells[zZz.hw0]and zZz.hw0 or 1)if c and cw.stale(c,v)then return function()cw.step(c,v)end,d(-941),'spare'end
end
end
Sim.ov=zOo error('',0)
