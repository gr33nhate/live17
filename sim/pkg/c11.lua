local zOo={}
do
local Dx,Eh,Ju,M,N,a7,aE,aW,aa,af,aq,dQ,fS,kh,m2,zZz=Sim.coldEnv[2834]()
zOo[1]=function(r,b,bo,bC)zZz.eQ8,zZz.jw7,zZz.dc6,zZz.dx9=r,b,bo,bC end
zOo[2]=function(bn)zZz.ku11,zZz.uy10=bn and{}or nil,{}end
zOo[3]=function(f,k,cX,fJ)local p={}local ce,cf=f[1],f[2]if fJ then ce,cf=f[k-1],f[k]end
local cg=fJ and{p}or{}
if not fJ and cf<=cX then p[1],p[2]=ce,cf;cg[1]=p end
for g=fJ and 1 or 3,k-1,2 do
local bb,a_=f[g],f[g+1]if(cf<=cX)~=(a_<=cX)then
local h=aW(ce+(bb-ce)*(cX-cf)/(a_-cf))if not fJ and cf>cX then p={};cg[#cg+1]=p end
p[#p+1]=h;p[#p+1]=cX
end
if a_<=cX then p[#p+1]=bb;p[#p+1]=a_ end
ce,cf=bb,a_
end
return cg
end
zOo[4]=function(t,cX)local P,ck=zZz.ku11,zZz.uy10
for g=#P,1,-1 do
local f=P[g]P[g]=nil
local k,p=#f,{}local ep,fx,eV,fG=1e9,-1e9,1e9,-1e9
for C=1,k,2 do
local h,m=(f[C]+0.5)//1|0,(f[C+1]+0.5)//1|0
if h<ep then ep=h end;if h>fx then fx=h end;if m<eV then eV=m end;if m>fG then fG=m end
p[C],p[C+1]=h,m
end
if fx>=0 and ep<480 and fG>=0 and eV<=cX then
for B,a3 in ipairs(fG>cX and Eh(p,k,cX,ck[g])or{p})do
local A=#a3
if ck[g]then if A>=6 then t:polygon(a3,Dx)end
elseif A<=256 then if A>=4 then t:polyline(a3)end
else for i=1,A-3,254 do t:polyline(table.move(a3,i,M(i+255,A),1,{}))end end
end
end
ck[g]=nil
end
end
zOo[5]=function(ce,cf,bb,a_,H,b,k,r)
local f={}local dn=bb-ce
for g=1,k do
local o=ce+dn*g/(k+1)-r/2
for p=0,r-1 do
local h=o+p
local m=cf+(a_-cf)*(h-ce)/dn-H
local i,e=m,m-b
if p%2==1 then i,e=e,i end
f[#f+1]=h;f[#f+1]=i;f[#f+1]=h;f[#f+1]=e
end
if r%2==1 then local h=o+r-1;f[#f+1]=h;f[#f+1]=cf+(a_-cf)*(h-ce)/dn-H end
end
if#f>=4 then af(f)end
end
zOo[6]=function(be,b8,aT,bf,gs,ev,D)D=D or{}local hm,gD=aa(be,bf,gs);local jC,de=aa(aT,bf,gs);local hq,oy=aa(aT,b8,gs)local b=ev-gs
local x=D.fl or 1
local uw=b/x
local Jq=N(2,M(D.wh or 5,a7(uw*0.5)))if(D.nl or 0)>0 then for g=0,x-1 do Ju(hm,gD,jC,de,g*uw+uw*0.32,Jq,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then kh(jC,de,hq,oy,hq,oy-b,jC,de-b,D.dark or 3)end
aE({be,bf,gs,aT,bf,gs,aT,b8,gs,aT,b8,ev,aT,bf,ev,aT,bf,gs,aT,bf,ev,be,bf,ev,be,bf,gs})fS({be,bf,gs,aT,bf,gs,aT,b8,gs,aT,b8,ev,aT,bf,ev,be,bf,ev})end
zOo[7]=function(be,b8,aT,bf,H,gm)
gm=gm or 0.06
aE({be,bf,H,be,b8,H,aT,b8,H,aT,bf,H,be,bf,H})if gm>0 then aE({be+gm,bf-gm,H,be+gm,b8+gm,H,aT-gm,b8+gm,H,aT-gm,bf-gm,H,be+gm,bf-gm,H})end
fS({be,bf,H,be,b8,H,aT,b8,H,aT,bf,H})end
zOo[8]=function(be,b8,aT,bf,H,n,tL,bM)
local u=0.035
be,b8,aT,bf=be-u,b8-u,aT+u,bf+u
bM=bM or 3
if tL=='v'then
local A=(be+aT)/2
m2({aT,bf,H},{aT,b8,H},{A,b8,H+n},{A,bf,H+n},N(2,bM-1))aE({be,bf,H,aT,bf,H,A,bf,H+n,be,bf,H,A,bf,H+n,A,b8,H+n,aT,b8,H,aT,bf,H})fS({be,bf,H,aT,bf,H,aT,b8,H,A,b8,H+n,A,bf,H+n})
else
local A=(b8+bf)/2
m2({be,bf,H},{aT,bf,H},{aT,A,H+n},{be,A,H+n},bM+2)m2({aT,bf,H},{aT,b8,H},{aT,A,H+n},{aT,A,H+n},2)aE({aT,b8,H,aT,bf,H,aT,A,H+n,aT,b8,H,aT,bf,H,be,bf,H,be,A,H+n,aT,A,H+n})fS({be,bf,H,aT,bf,H,aT,b8,H,aT,A,H+n,be,A,H+n})
end
end
zOo[9]=function(be,b8,aT,bf,H,n,bM)local u=0.035
be,b8,aT,bf=be-u,b8-u,aT+u,bf+u
local nY,nZ=aT-be,bf-b8
local i,e,o,v
if nY>=nZ then i,e,o,v=be+nZ/2,b8+nZ/2,aT-nZ/2,b8+nZ/2 else i,e,o,v=be+nY/2,bf-nY/2,be+nY/2,b8+nY/2 end
bM=bM or 3
local r8,ld={i,e,H+n},{o,v,H+n}if nY>=nZ then
m2({be,bf,H},{aT,bf,H},ld,r8,bM+2);m2({aT,bf,H},{aT,b8,H},ld,ld,2)aE({be,bf,H,aT,bf,H,aT,b8,H,o,v,H+n,aT,bf,H,o,v,H+n,i,e,H+n,be,bf,H})fS({be,bf,H,aT,bf,H,aT,b8,H,o,v,H+n,i,e,H+n})else
m2({be,bf,H},{aT,bf,H},r8,r8,bM+2);m2({aT,bf,H},{aT,b8,H},ld,r8,2)
aE({be,bf,H,aT,bf,H,aT,b8,H,o,v,H+n,i,e,H+n,aT,bf,H,i,e,H+n,be,bf,H})fS({be,bf,H,aT,bf,H,aT,b8,H,o,v,H+n,i,e,H+n})end
end
zOo[10]=function(ay,w,n,gn,gs,ev,b0,rl)local h,m=aa(ay,w,0)local g=zZz.jw7/zZz.eQ8
local f={}local function xM(bo,bC,kA,aQ,as,k)for p=0,k do local i=aQ+(as-aQ)*p/k;f[#f+1]=bo+kA*math.cos(i);f[#f+1]=bC+kA*g*math.sin(i)end end
local k=n>=7 and 8 or 4
if b0=='dome'or b0=='cone'then
local p={}local b=b0=='dome'and gn or gn*2
if b0=='dome'then for C=0,8 do local i=math.pi*(1-C/8);p[#p+1]=h+gn*math.cos(i);p[#p+1]=m-ev-b*math.sin(i)end
else p={h-gn-1,m-ev,h,m-ev-b,h+gn+1,m-ev}end
for C=1,M(4,a7(gn/2))do local i=C/(a7(gn/2)+1);local c=b0=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+gn*i;p[#p+1]=m-ev+1;p[#p+1]=h+gn*i;p[#p+1]=m-ev-b*c;p[#p+1]=h+gn*i;p[#p+1]=m-ev+1 end
af(p)local A={}if b0=='dome'then for C=0,8 do local i=math.pi*(1-C/8);A[#A+1]=h+gn*math.cos(i);A[#A+1]=m-ev-b*math.sin(i)end else A={h-gn-1,m-ev,h,m-ev-b,h+gn+1,m-ev}end
dQ(A)else
xM(h,m-ev,gn,0,2*math.pi,2*k);af(f);dQ(f);f={}end
if(rl or 2)>0 and n>=2 then
local p,cq={},false
local i=n*0.25
while i<n do
local c=i/n
local bu=(1-c*c)^0.5*g
local aZ,az,dp,dq=h+i,m-gs+n*bu,h+gn*c,m-ev+gn*bu
if cq then aZ,az,dp,dq=dp,dq,aZ,az end
cq=not cq
p[#p+1]=aZ;p[#p+1]=az;p[#p+1]=dp;p[#p+1]=dq
i=i+(rl or 2)+aq.lod
end
if#p>=4 then af(p)end
end
f={h-gn,m-ev}xM(h,m-gs,n,math.pi,0,k)f[#f+1]=h+gn;f[#f+1]=m-ev
af(f);dQ(f)end
zOo[11]=function(ay,w,H,b)
local h,m=aa(ay,w,H)af({h,m,h,m-b,h+8,m-b+1,h+8,m-b+5,h,m-b+5,h,m-b+2,h+8,m-b+3})end
zOo[12]=function(ay,w,H,l)local h,m=aa(ay,w,H)af({h,m,h,m-l,h,m-l*0.65,h-l*0.3,m-l*0.65,h+l*0.3,m-l*0.65})end
zOo[13]=function(ay,w,H,l)local h,m=aa(ay,w,H)local i=l/2
local f={}for p=-1,1 do f[#f+1]=h-i+2;f[#f+1]=m+p;f[#f+1]=h+i-2;f[#f+1]=m+p end
af(f);f={}for p=-1,1 do f[#f+1]=h+p;f[#f+1]=m-i+2;f[#f+1]=h+p;f[#f+1]=m+i-2 end
af(f)f={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}af(f);dQ(f)end
zOo[14]=function(ay,w,Eq)local h,m=aa(ay,w,0)local g=zZz.jw7/zZz.eQ8*(Eq and 1 or-1)local f={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;f[#f+1]=h+i;f[#f+1]=m+i*g-p;f[#f+1]=h+e;f[#f+1]=m+e*g-p end
af(f)af({h-3,m-3*g-4,h-2,m-2*g-6,h+2,m+2*g-6,h+3,m+3*g-4})dQ({h-5,m-5*g-4,h+5,m+5*g-4,h+5,m+5*g,h-5,m-5*g})end
end
do
local CB,DZ,Fo,Fv,Hq,M,N,a,aE,aa,aq,bi,by,bz,cA,cs,cx,dh,dl,e2,eN,fJ,fS,fo,fp,gL,gQ,hB,iO,ig,ip,j2,j8,jf,js,lw,mL,mf,nn,ox,pn,qE,qF,qK,tK,te,y,zZz=Sim.coldEnv[2835]()
zOo[15]=function(ay,w,r,v,b,n,tL,vj)iO(ay,w,ay+r,w+v,b,n,tL);dh(ay,w,ay+r,w+v,0,b,{nl=vj or 2,wh=4})end
zOo[16]=function(be,b8,aT,bf,b,FJ,vj,r)js(be,b8,aT,bf,b);dh(be,b8,aT,bf,0,b,{nl=vj,fl=FJ,w=r or 2})end
zOo[17]=function(be,aT,w,H)local c={}for g=0,6 do local ay=be+(aT-be)*g/6;for B,r in ipairs(g%2==0 and{ay,w,H,ay,w+0.1,H-4}or{ay,w+0.1,H-4,ay,w,H})do c[#c+1]=r end end
for B,r in ipairs({aT,w+0.1,H-4,be,w+0.1,H-4,be,w,H,aT,w,H})do c[#c+1]=r end
aE(c);fS({be,w,H,aT,w,H,aT,w+0.1,H-4,be,w+0.1,H-4})
end
zOo[18]=function(ay,w,b)local h,m=aa(ay,w,0)local c={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-b;if p%2==1 then i,e=e,i end;c[#c+1]=h+p;c[#c+1]=i;c[#c+1]=h+p;c[#c+1]=e end
aq.path(c)end
zOo[19]=function()local i,e={aa(0.1,0.9,4)},{aa(0.9,0.9,20)}for p=0,1 do aq.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={aa(0.1,0.9,22)},{aa(0.9,0.9,2)};aq.path({o[1],o[2]-p,v[1],v[2]-p})end
end
zOo[20]=function(l)by(0.86,0.86,13);by(0.62,0.92,12)aq.flag(0.5,0.4,24,14);gQ(0.14,0.2,0.86,0.58,17,8);pn(0.5,0.58,7);dh(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
zOo[21]=function()aq.car(0.5,0.88,true);aq.flag(0.36,0.36,24,13)js(0.16,0.18,0.76,0.66,22);pn(0.46,0.66,8)dh(0.16,0.18,0.76,0.66,18,22,{dark=1});dh(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
zOo[22]=function()for B,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do iO(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);aE({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});aE({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});e2(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
zOo[23]=function(l)by(0.86,0.86,14);by(0.9,0.5,13)if l%2==0 then aq.cross(0.3,0.66,56,11);fo(0.3,0.66,8,8,34,46,'dome')else aq.cross(0.3,0.66,66,10);gQ(0.2,0.56,0.4,0.76,38,28,2)end
dh(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});iO(0.34,0.2,0.7,0.72,17,14,'v',3);dh(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
zOo[24]=function(l,IV)local P={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,o in ipairs(P)do if not(IV and(g+l)%2==0 or aq.lod>0 and g%3==2)then by(o[1],o[2],15+(l*7+g*5)%7,(l+g*3)%5<3)end end
return 26
end
zOo[25]=function(l)local function sU(be,b8,aT,bf,k,rl)local c,A={be,b8,0},{}for g=0,k do local p=g/k;local H=g%2==0 and 15-(l+g)%3*3 or 5+(l+g)%4*2;for B,r in ipairs({be+(aT-be)*p,b8+(bf-b8)*p,H})do c[#c+1]=r end end
for B,r in ipairs({aT,bf,0,be,b8,0})do c[#c+1]=r end
aE(c)if rl then local i,e,o,v={aa(be,b8,0)},{aa(aT,bf,0)},{aa(aT,bf,8)},{aa(be,b8,8)};aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fS(c)end
for g=0,3 do local h,m=aa(0.2+g*0.2,0.84+(g%2)*0.06,0);aq.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
sU(0.2,0.66,0.72,0.66,4);sU(0.72,0.66,0.72,0.2,3,true)aE({0.3,0.3,0,0.6,0.5,16});sU(0.2,0.2,0.2,0.62,3);sU(0.2,0.2,0.72,0.2,4)return 24
end
zOo[26]=function(l)for g=0,3 do local h,m=aa(0.25+(g*37+l*13)%50/100,0.25+(g*23+l*29)%55/100,0);aq.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
zOo[27]=function(l,B,B,B,w)if w==2 then
iO(0.08,0.3,0.92,0.6,9,7,'u',6);dh(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});aE({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif w==3 then e2(0.16,0.24,0.8,0.6,20,2,5);dh(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});by(0.3,0.84,12);by(0.7,0.86,11);return 26
elseif w==4 then
iO(0.2,0.22,0.74,0.62,20,10,'v');dh(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})aE({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});by(0.88,0.8,11);return 32 end
for g=2,0,-1 do eN(0.12+g*0.25,0.22,0.23,0.4,16,10,'v',2)end;by(0.36,0.84,10);by(0.74,0.86,11);return 30
end
zOo[28]=function(l,B,B,B,w)if w==2 then e2(0.14,0.2,0.84,0.5,34,4,8);dh(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});fo(0.3,0.3,2,2,34,42);fo(0.7,0.3,2,2,34,42);by(0.5,0.8,13);return 44
elseif w==3 then
e2(0.12,0.14,0.4,0.86,30,4,3);e2(0.4,0.14,0.88,0.4,30,4,6);by(0.66,0.66,14);by(0.8,0.84,11);return 34
elseif w==4 then
iO(0.16,0.22,0.82,0.52,30,9,'u',5);dh(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});by(0.3,0.8,12);return 42 end
e2(0.14,0.2,0.84,0.5,32,4,8);by(0.3,0.76,13);by(0.62,0.8,14);return 36
end
zOo[29]=function(l)tK(0.2,0.62,0.62,10);gQ(0.16,0.2,0.7,0.6,14,9);dh(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=aa(0.8,0.8,0);aq.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});by(0.86,0.36,13);return 26 end
zOo[30]=function(l)aq.redcross(0.44,0.42,22,8);gQ(0.2,0.24,0.68,0.6,14,8);dh(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});by(0.86,0.6,13);by(0.3,0.88,11);return 32 end
zOo[31]=function(c,v,l)local o=bz.raw(c.cells[v])if o=='f'or o=='H'then if l%3>0 then return lw(l,l%2==0)end
elseif o=='a'then if l%3==0 then return fp(l)end
elseif l%5==0 then return lw(l,true)end
return CB(l)end
zOo[32]=function(c,v,k)local l=bi(a.st.seed,c.id*43+k,841)%1000
local g,f=y.at(c,k)if not g then return Fv(c,v,l)end
local cp=y.stageOf(f)
if cp==1 then return gL()end
if y.condOf(f)==0 then return ox(l)end
if cp==2 then fJ()end
local x=cs[g.id]return x and x(l,a.year(),1,cp==2,g.v)or 20
end
zOo[33]=function(c,v,ko,e3,aQ,as)if not ko then aq.begin(0,j2,479,nn,hB,jf,qE,qF)end
e3=e3 or{}local dG=c.cells[v]local oR,s_=false,false
for p=1,6 do
local cc=bz.side(dG,p)if cc and(bz.land(cc)=='w'or bz.river(dG,cc))then oR=true end
if cc and bz.land(cc)=='f'then s_=true end
end
local function bt(j,C)local h,m=qE+(j-C)*hB,qF+(j+C+1)*jf
if h>-hB and h<480+hB and m>j2-jf and m<nn+jf+30 then
aq.at(j,C)if j>=0 and j<dl and C>=0 and C<dl then
local k=(v-1)*dl*dl+C*dl+j+1
e3[C*dl+j+1]=Fo(c,v,k)or 10
aE({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(aq.lod>1 and(j+C)%2==0)then Hq(c,v,j,C,oR,s_)end
if ko then aq.play(ko,qK)end
end
end
local function g_()aq.at(0,0)for g=0,3 do aq.car(0.6+(c.id*7+g*31)%50/10,({3,1,5,2})[g+1],true)end
for B,i in ipairs({2.96,3.04})do aE({i,6,0,i,11,0});aE({i,0,0,i,-6,0});aE({6,i,0,11,i,0});aE({0,i,0,-6,i,0})end
if ko then aq.play(ko,qK)end
end
if ko then
if aQ==mf then
ko:rect(0,0,480,qK+1,{fill=true,color=0})g_()end
for O=aQ,as do for j=M(11,O+5),N(-5,O-11),-1 do bt(j,O-j)end end
return e3
end
for O=te,mf,-1 do for j=N(-5,O-11),M(11,O+5)do bt(j,O-j)end end
g_()return aq.tidy(),e3
end
zOo[34]=function(c,v,K)local I=a.Map
local ee=I and I.board()if not ee then zZz.jB0=nil;return end
if not(zZz.jB0 and zZz.jB0[1]==K and zZz.jB0[2]==ee)then zZz.jB0={K,ee,{},mf}end
local e3,aQ=zZz.jB0[3],zZz.jB0[4]local as=aQ==mf and 1 or M(te,aQ+2)local W=I.paint(function(t)aq.lod=0
aq.canvas(hB,jf,qE,qF-j2)aq.record(true)j8(c,v,t,e3,aQ,as)end)aq.record()if not W then zZz.jB0=nil;return end
zZz.jB0[4]=as+1
if as<te then return false end
zZz.jB0=nil
for k=1,36 do e3[k]=(e3[k]or 10)//1 end
return{key=K,img=ee,tall=e3}end
zOo[35]=function(c,v)local K=ip(c,v)if not cx.stale(c,v)then return true end
if not(zZz.l01 and zZz.l01[1]==K)then
cx.cache,zZz.l01=nil,nil
local o=ig(c,v,K)
if o==false then return end
cx.cache=o or mL(c,v,K)if cx.cache then return true end
zZz.l01={K,coroutine.create(function()local F,e3
for Gz=0,3 do aq.lod=Gz;F,e3=j8(c,v);if#F<=800 then break end end
aq.lod=0
aq.out={}for k=1,36 do e3[k]=(e3[k]or 10)//1 end
return{key=K,out=F,tall=e3}end)}return
end
local pg=zZz.l01[2]aq.co=pg
for B=1,DZ do
local W,o=coroutine.resume(pg)if not W then zZz.l01=nil;aq.lod=0;error(o,0)end
if o then
zZz.l01=nil
cA(c,v,o)cx.cache=o
return true
end
end
end
end
do
local AO,Am,Au,Fn,Fp,G,Ga,I,I1,J,M,N,X,Y,Z,a,a7,aC,aU,aW,aY,bT,b_,bi,by,bz,ck,dA,eJ,ef,fg,gf,h8,h9,hZ,iB,iC,iD,ip,iw,iz,jV,jW,k9,kG,kk,l3,lP,lR,lh,lx,m0,mX,mq,o1,oM,oZ,p3,p7,pC,p_,pr,q4,qL,r6,sm,ss,uj,v_,wS,wb,wc,ws,y,y0,yI,yJ,yX,z8,zw,zx,zZz=Sim.coldEnv[2836]()
zOo[36]=function(h,m,b,p1)local ao={}if p1 then Au(ao,h,m,b/15)else y0(ao,h,m,b)end
b_(ao)end
zOo[37]=function(j,h,m,n,nj,wA,dP)local function C(g,k)return bi(7,j,930+g+n)%k end
local ao={h-nj,m+n}for g=3,1,-1 do ao[#ao+1]=h-aW(nj*g/4)+C(g,5)-2;ao[#ao+1]=m+aW(n*g/4)-C(g+4,4)end
ao[#ao+1]=h;ao[#ao+1]=m
local function hJ(bu)return h+(bu-m)*wA/n end
for g=1,4 do
local bu=m+aW(n*g/4)-(g<4 and C(g+8,4)or 0)local qB=aW(hJ(bu))+(g<4 and C(g+12,4)-1 or 0)if dP and qB>dP(bu)then break end
ao[#ao+1]=qB;ao[#ao+1]=bu
end
for g=#ao-3,9,-2 do
ao[#ao+1],ao[#ao+2]=ao[g],ao[g+1]end
local cq=false
local hq=h
for g=0,n-5,3 do
if g%9==6 then hq=hq-2 elseif g>0 then hq=hq+(g%2==0 and 1 or 2)end
hq=N(h-2,M(hq,hJ(m+g)-1))local dn=g<n*0.35 and n*0.62 or(n-g)*(0.55+C(g,5)/10)local ez,bS=hq,m+g
while bS-m-g<dn and bS<m+n and not(dP and ez+wA/n*2>dP(bS+2))do bS=bS+2;ez=ez+wA/n*1.7 end
local i,e,o,v=hq,m+g,ez,bS
if cq then i,e,o,v=o,v,i,e end
cq=not cq
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aW(i),aW(e),aW(o),aW(v)end
if#ao>qL*2 then for g=#ao,qL*2+1,-1 do ao[g]=nil end end
b_(ao)if n>26 then
local dE,dJ=h-aW(nj*0.45),m+aW(n*0.55)
b_({h-3,m+aW(n*0.2),h-5,m+aW(n*0.38),dE+3,dJ-2,dE+2,dJ+aW(n*0.2),dE-3,m+aW(n*0.9),dE+2,dJ+aW(n*0.2),dE+5,m+aW(n*0.86),dE+3,dJ-2})end
end
zOo[38]=function(h,m,r,b)local ao={}for g=0,8 do
local c=g/8
ao[#ao+1]=h-r+aW(2*r*c);ao[#ao+1]=m-aW(b*math.sin(3.14*c)*(1.12-0.24*c))end
for g=7,3,-1 do
local c=g/8
local bo,bC=h-r+2*r*c,m-b*math.sin(3.14*c)*(1.12-0.24*c)local L=b*(0.25+0.09*(g%3)+0.05*g)
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4],ao[k+5],ao[k+6]=aW(bo),aW(bC),aW(bo+3),aW(bC+L),aW(bo),aW(bC)end
b_(ao)end
zOo[39]=function(h,m,r,b,n,gK)
zZz.ge0=zZz.ge0+1;aU.cut(h,m-b,r,b)local ao,cq={},false
for g=0,n do
local jx=aW(g*0.8)local i,e=h-2+jx,h+r+1-jx
if cq then i,e=e,i end
cq=not cq
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=i,m-b-g,e,m-b-g
end
b_(ao)local s2=m-a7(b*0.55)b_({h,m-b,h,m,h+r-1,m,h+r-1,m-b})
for g=1,gK or 1 do ef(h+aW(r*g/((gK or 1)+1))-1,s2-1,2,3)end
end
zOo[40]=function(h,m)local ga=h%4-2
return{h-5,m-3,h-2,m+2,h-2+ga,m-5,h,m+2,h+2+ga,m-4,h+2,m+2,h+5,m-3}end
zOo[41]=function(x,w,h,m)if x=='b'then k9(w,h-20,m-30,20,13,13);k9(w,h+21,m+4,19,13,13)
elseif x==0 then
local jC,de=h+18,m-8
k9(w,h-9,m-38,48,24,25,function(bu)return bu<de and 999 or jC-(bu-de)*15/30 end)k9(w,jC,de,30,15,17)elseif x==1 then
local jC,de=h-14,m-14
k9(w,jC,de,36,20,20)k9(w,h+14,m-34,30,13,18)b_({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})
else
k9(w,h,m-40,34,18,20)k9(w,h-19,m-2,26,15,14);k9(w,h+18,m,25,14,15)end
end
zOo[42]=function(x,h,m)local function sb(dc,dx,r,b,pm,bM)local ao,cq={},false
local function p(ay,w)return aW(h+dc+ay+w*0.45),aW(m+dx+w-ay*0.22)end
local function f(ay,w)local i,e=p(ay,w);ao[#ao+1]=i;ao[#ao+1]=e end
f(0,0);f(r,0);f(r,b);f(0,b);f(0,0)for g=bM,(pm and r or b)-1,bM do
local i,e=pm and g or 0,pm and 0 or g
local o,v=pm and g or r,pm and b or g
if cq then i,e,o,v=o,v,i,e end
cq=not cq
f(i,e);f(o,v)
end
b_(ao)end
sb(-34,-12,26,17,x,4);sb(-4,-20,30,18,not x,3);sb(-24,10,22,17,not x,99);sb(3,3,25,18,x,5)end
zOo[43]=function(j,h,m,mw)local qy=J(j)local function n(g,k)return fg(j,900+g,k)-1 end
if qy==0 then
local i,e=n(1,24)-12,n(2,16)-8
Z(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});Z(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})if fg(j,71,30)==1 then
Z(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})Z(h,m-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif qy then
for g=-2,2 do local L=24-math.abs(g)*5+n(g+5,6);Z(h+n(g+9,8)-4,m+g*8,{-L,0,L,0})end
if Ga(j)then Z(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local lh,j6=G(j),aC(j)local ph=dA(j)==1
if mw then
if lh==3 then local w=fg(j,899,4);ip('mb'..w,h,m,p7,'b',w,h,m)elseif j6==1 then
oM({{h-27,m-8,14,not ph and n(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not ph and n(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})elseif lh==2 then kk(h-18,m-12,13,9);kk(h+18,m+20,13,8)
elseif j6==2 then Z(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});Z(h,m,{10,22,26,13,30,16,14,25,10,22})elseif j6==3 then oM({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if lh==3 then
local x,w=n(3,3),fg(j,899,4)ip('m'..x..w,h,m,p7,x,w,h,m)
if j6==1 then oM({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif j6==1 then
local P={}local bP=lh==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if lh==2 then kk(h-12,m-20,18,12);kk(h+17,m-16,15,10)end
for p,su in ipairs(bP)do
for g=1,su[2]do
local sP=h+(g-(su[2]+1)/2)*su[3]+(p%2==0 and 4 or-4)+n(p*7+g,5)-2
P[#P+1]={aW(sP),m+su[1]+n(p*5+g,5)-2,13+n(p*3+g,4),not ph and n(p*11+g,4)==0}end
end
oM(P)elseif lh==2 then
kk(h+4,m-12,22,13);kk(h-16,m+8,19,12)
kk(h+18,m+12,18,11)if j6==3 then oM({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif j6==2 then Z(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif j6==2 then
local x=n(4,2)==0
ip(x and'p1'or'p2',h,m,lR,x,h,m)if n(5,3)==0 then ip('farm',h-18,m+20,yX,h-18,m+20)else oM({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif j6==3 then
pC(h-24+n(0,7)-3,m-10+n(6,6)-3)pC(h+24+n(2,7)-3,m-6+n(8,6)-3)pC(h+15+n(4,7)-3,m+18+n(10,6)-3)pC(h+4+n(1,7)-3,m-20+n(7,6)-3)pC(h-10+n(3,7)-3,m+12+n(9,6)-3)if n(8,3)>0 then
by(h-18,m+26,13,true)by(h+3,m+2,14,true)
end
elseif j6==4 then
for g=0,2 do
local bY,b5=h+({-8,8,-10})[g+1],m+({-16,2,20})[g+1]Z(bY,b5,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for g=0,3 do
local bY,b5,l=h+({-18,12,-6,22})[g+1],m+({-6,-14,20,14})[g+1],1+n(g+3,2)*0.3
local ao={}for B,w in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ao[#ao+1]=aW(w*l)end
Z(bY,b5,ao)end
end
end
zOo[44]=function(P,h,m,aH)local F={}if aH then
for g=1,#P do local i,e=P[g][1],P[g][2];F[g]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function ED(f,p)local ao={}for g=0,4 do
local c=g/4
ao[g+1]={(1-c)^2*f[1]+2*c*(1-c)*h+c*c*p[1],(1-c)^2*f[2]+2*c*(1-c)*m+c*c*p[2]}end
return ao
end
if#P==1 then return{{P[1],{h,m}}}end
F[1]=ED(P[1],P[2])local cu=F[1][3]
for g=3,#P do F[g-1]={P[g],cu}end
return F
end
zOo[45]=function(ao)local F,bp={aW(ao[1]),aW(ao[2])},3
for g=1,#ao-3,2 do
local ce,cf,bY,b5=ao[g],ao[g+1],ao[g+2]-ao[g],ao[g+3]-ao[g+1]local dn=(bY*bY+b5*b5)^0.5
while bp<dn do
local i,e=ce+bY*bp/dn,cf+b5*bp/dn
local eT,cZ=-b5*3/dn,bY*3/dn
local k=#F
F[k+1],F[k+2]=aW(i),aW(e)F[k+3],F[k+4]=aW(i+eT),aW(e+cZ)F[k+5],F[k+6]=aW(i-eT),aW(e-cZ)F[k+7],F[k+8]=aW(i),aW(e)if#F>(qL-4)*2 then b_(F);F={aW(i),aW(e)}end
bp=bp+6
end
bp=bp-dn
end
F[#F+1],F[#F+2]=aW(ao[#ao-1]),aW(ao[#ao])b_(F)end
zOo[46]=function(cV,fK,f3)
local m5,bH,aE=l3(),l3(),l3()local p9,p8,hr=p_(),p_(),{}local bx,mw={},{}local eq=bz.net()local function as(c_)return function(i,e,o,v)hZ(c_,i,e,o,v)end end
local fj=zZz.el8 or zZz.e99==wS
local a2,aZ=zZz.fH3+(fj and 0 or 26),zZz.fH3+(fj and 480 or 453)
zZz.dr14={}if zZz.el8 then
for e=N(0,(zZz.gu4-112)//69),M(bz.h-1,(zZz.g86+112)//69)do
for i=N(0,(zZz.fH3-152)//80),M(bz.w-1,(zZz.g75+112)//80+1)do
local h,m=i*80+e%2*40,e*69
if h>=zZz.fH3-112 and h<=zZz.g75+112 and m>=zZz.gu4-112 and m<=zZz.g86+112 then
zZz.dr14[#zZz.dr14+1]={h,m,bz.idx(i,e),h<zZz.fH3-52 or h>zZz.g75+52 or m<zZz.gu4-52 or m>zZz.g86+52}
end
end
end
else
for j=1,bz.w*bz.h do
local h,m=zx(j)local ay,w=h-zZz.fH3,m-zZz.gu4+eJ
if ay>=0 and ay<(fj and 481 or 480)and w>=107 and w<=(fj and 600 or 530)then zZz.dr14[#zZz.dr14+1]={h,m,j}end
end
end
if Y.sides~=a.st then zZz.jM15,Y.sides={},a.st end
if Y.ways~=eq then zZz.kD16,Y.ways={},eq end
for g=1,#zZz.dr14 do
local h,m,j,bm=zZz.dr14[g][1],zZz.dr14[g][2],zZz.dr14[g][3],zZz.dr14[g][4]local dU=zZz.jM15[j]or v_(j)if bm then dU=dU&63 end
if dU~=0 then
for v=1,6 do
local BA,m5,lT=dU>>v-1&1==1,dU>>v+5&1==1,dU>>v+11&1==1
local C=(BA or m5 or lT)and bT(j,v)
local K=C and pr(j,C)if K and not bx[K]then
bx[K]=true
local u=v%6+1
local aZ,az,dp,dq=h+iB[v],m+iC[v],h+iB[u],m+iC[u]if m5 then sm(p9,aZ,az,dp,dq)end
if lT and not bm then
q4(aZ+(dp-aZ)/5,az+(dq-az)/5,dp-(dp-aZ)/5,dq-(dq-az)/5,true)
end
if BA then
sm(p8,aZ,az,dp,dq)local hA,s2=h,m
if J(j)==nil then hA,s2=h+iB[v]+iB[u],m+iC[v]+iC[u]end
for p=1,2 do
local bF,bg=p==1 and aZ or dp,p==1 and az or dq
local iV=(bF+2048)*8192+bg+2048
local l=hr[iV]or{0,0,bF,bg};hr[iV]=l
l[1],l[2]=l[1]+(hA-bF)/46,l[2]+(s2-bg)/46
end
hr[#hr+1]={aZ,az,dp,dq}end
end
end
end
local jT=bm and 0 or zZz.kD16[j]or ws(j,eq)if jT~=0 then
local ik,sr={},{}for v=1,6 do
if jT>>v-1&65~=0 then
local u=v%6+1
local Z={h+(iB[v]+iB[u])/2,m+(iC[v]+iC[u])/2}if jT>>v-1&1==1 then ik[#ik+1]=Z;mw[j]=true end
if jT>>v+5&1==1 then sr[#sr+1]=Z end
end
end
local aH=bz.owner(j)if#ik>0 and I.on[2]then
for B,f in ipairs(zw(ik,h,m,aH))do
AO(bH,mX(f,2.5));AO(bH,mX(f,-2.5))end
end
if#sr>0 and I.on[3]then
for B,f in ipairs(zw(sr,h,m,aH))do
I1(mX(f,8))
end
end
end
end
lP(bH)bH,bx,p9.id,p8.id=nil,nil,nil,nil
if not zZz.el8 and p9.n+p8.n>24 then a.collect()end
ss(p9,function(i,e,o,v)hZ(m5,i-1,e-1,o-1,v-1);hZ(m5,i+1,e+1,o+1,v+1)end,3)ss(p8,function(i,e,o,v)hZ(aE,i,e,o,v);hZ(aE,i,e+1,o,v+1)end,2.5)
lP(aE);lP(m5)aE,m5,p9,p8=nil,nil,nil,nil
if not zZz.el8 and#hr>0 then a.collect()end
for p=5,15,5 do
if#hr==0 then break end
local n,jd=p_(),l3()for B,l in ipairs(hr)do
local i,e=hr[(l[1]+2048)*8192+l[2]+2048],hr[(l[3]+2048)*8192+l[4]+2048]
local zM,mN=N(0.3,(i[1]^2+i[2]^2)^0.5),N(0.3,(e[1]^2+e[2]^2)^0.5)sm(n,i[3]+i[1]/zM*p,i[4]+i[2]/zM*p,e[3]+e[1]/mN*p,e[4]+e[2]/mN*p)end
ss(n,p==15 and function(i,e,o,v)if a7(i+e)%3>0 then hZ(jd,i,e,o,v)end end or as(jd),1)lP(jd)
end
hr=nil
if not zZz.el8 then a.collect()end
local hH={}local ga=0
while ga<2 and not zZz.el8 do
local bX=0
for g=1,#zZz.dr14 do
local h,j=zZz.dr14[g][1],zZz.dr14[g][3]local z=bz.owner(j)if z and h>=a2 and h<=aZ then bX=bX+wb(hH,wc(a.st.towns[z],j,ga,fK))[2]end
end
if zZz.ge0+bX<=zZz.e99-40 then break end
ga=ga+1
end
local eQ,jw,id
for g=1,#zZz.dr14 do
local h,m,j=zZz.dr14[g][1],zZz.dr14[g][2],zZz.dr14[g][3]local z=bz.owner(j)if z and(zZz.el8 and not zZz.dr14[g][4]or not zZz.el8 and h>=a2 and h<=aZ)then Fp(h,m,hH,wc(a.st.towns[z],j,ga,fK))end
if j==fK then eQ,jw,id=h,m,z end
if f3 then
for v=1,3 do
local C=bT(j,v)if C and f3[pr(j,C)]then
local nf,ng=iB[v]+iB[v%6+1],iC[v]+iC[v%6+1]for b=0,3 do
local bF,bg=aW(h+nf*b/4),aW(m+ng*b/4)if bF>zZz.fH3+3 and bF<zZz.g75-3 and bg>zZz.gu4+3 and bg<zZz.g86-3 then ef(bF-2,bg-2,5,5)end
end
end
end
end
end
hH=nil
zZz.lt13={}local k=#zZz.dr14
local zJ=1
if not zZz.el8 then for B,p in ipairs({17,19,23})do if k%p~=0 then zJ=p;break end end end
local dQ=a.memKB()for A=1,k do
if zZz.ge0>=zZz.e99 and not zZz.el8 then break end
if A%4==0 and a.memKB()>dQ+96 then a.collect();dQ=a.memKB()end
local o=zZz.dr14[(A*zJ)%k+1]local h,m,j=o[1],o[2],o[3]if not o[4]and(fj or h-zZz.fH3>=34 and h-zZz.fH3<=445)and not bz.owner(j)and(I.on[4]or J(j)~=nil)then
Fn(j,h,m,mw[j])end
end
zZz.lt13=nil
if zZz.el8 then return end
local ay,w=zZz.eE7[1],zZz.eE7[2]iw()for g=1,#zZz.dr14 do local o=zZz.dr14[g];o[1],o[2]=o[1]+ay,o[2]+w end
a2,aZ=a2+ay,aZ+ay
if eQ then eQ,jw=eQ+ay,jw+w end
if eQ and eQ>16 and eQ<463 then z8(eQ,jw-(id and 16 or 0))end
for g=1,#zZz.dr14 do
local h,m,j=zZz.dr14[g][1],zZz.dr14[g][2],zZz.dr14[g][3]local z=bz.owner(j)if I.on[1]and z and a.st.towns[z].cells[1]==j and m>=107 and m<=530 and h>=a2 and h<=aZ then
local ab=y.name(a.st.towns[z])local r=M(150,a.U.width(ab,17)+14)local a_=m+18;local bb=X(h-r//2,6,(a_>298 and 416 or 474)-r)aU.cut(bb-1,a_-1,r+2,26);aU.box(bb,a_,r,24);aU.box(bb+1,a_+1,r-2,22)aY(bb+7,a_+2,ab,17)end
end
end
zOo[47]=function(cV)
local e7=bz.w*bz.h
for k=1,e7 do
if zZz.ge0>=zZz.e99 and not zZz.el8 then break end
local j=(k*37)%e7+1
if I.on[4]and J(j)==nil and not bz.owner(j)then
local h,m=cV(j)if G(j)==3 then b_({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aC(j)==1 then
if j%2==0 then b_({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(j)==2 then if j%2==0 then b_({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
end
zOo[48]=function(fK,f3,a3)local dE,dJ=460/bz.w,452/bz.h
local bH,m3=l3(),l3()local l8,kA=p_(),p_()local eq=bz.net()if Y.sides~=a.st then zZz.jM15,Y.sides={},a.st end
if Y.ways~=eq then zZz.kD16,Y.ways={},eq end
local ez,bS={},{}for v=1,6 do ez[v],bS[v]=iB[v]*dE/80,iC[v]*dJ/69 end
local function cV(j)local h,m=p3(j,dE,dJ)return aW(h),aW(m)end
if a3==4 then return lh(cV)end
for j=1,bz.w*bz.h do
local h,m=p3(j,dE,dJ)
local dU,jT=zZz.jM15[j]or v_(j),zZz.kD16[j]or ws(j,eq)if dU&29127~=0 or jT&455~=0 then for v=1,3 do
local u,l,w=v+1,dU>>v-1,jT>>v-1
if a3==3 and l&65==64 or a3~=3 and l&(a3==1 and 4096 or a3==2 and 1 or 4161)~=0 then
local aZ,az,dp,dq=h+ez[v],m+bS[v],h+ez[u],m+bS[u]
if a3~=1 and l&65~=0 then sm(l&1==1 and l8 or kA,aZ,az,dp,dq)end
if(a3 or 1)==1 and l&4096~=0 then q4(aZ+(dp-aZ)/4,az+(dq-az)/4,dp-(dp-aZ)/4,dq-(dq-az)/4,false)end
end
if(a3 or 1)==1 and w&65~=0 then
local i2,hV=h+ez[v]+ez[u],m+bS[v]+bS[u]if I.on[2]and w&1==1 then
hZ(bH,h,m,i2,hV)hZ(bH,h,m,h,m+1);hZ(bH,h,m+1,i2,hV+1)end
if I.on[3]and w&64~=0 then
hZ(m3,h+2,m+3,i2+2,hV+3)local jC,de=(h+i2)/2+2,(m+hV)/2+3
hZ(m3,jC,de,jC-(hV-m)*0.2,de+(i2-h)*0.2)end
end
end end
if(a3 or 1)==1 and J(j)==1 then b_({aW(h-dE/3),aW(m),aW(h+dE/3),aW(m)})end
end
lP(bH);lP(m3)bH,m3,l8.id,kA.id=nil,nil,nil,nil
if not zZz.el8 then a.collect()end
local function CC(l6,Fj)local c_=l3()ss(l6,function(i,e,o,v)hZ(c_,i,e,o,v)if Fj then hZ(c_,i,e+1,o,v+1)end
if#c_.pos>=240 then
lP(c_);c_=l3()if not zZz.el8 then a.collect()end
end
end,1,3)lP(c_)end
CC(l8,true)l8=nil
if not zZz.el8 then a.collect()end
CC(kA,false)kA=nil
if a3==2 or a3==3 then return end
if not zZz.el8 then a.collect()end
for z,c in ipairs(a.st.towns)do
local h,m=cV(c.cells[1])local bL=y.pop(c)local bv=bL>=1200
ef(h-(bv and 3 or 2),m-(bv and 3 or 2),bv and 7 or 5,bv and 7 or 5)if z==1 then zZz.ge0=zZz.ge0+1;aU.box(h-6,m-6,13,13)end
end
for j=1,bz.w*bz.h do
local h,m=cV(j)if f3 then for v=1,3 do local C=bT(j,v);if C and f3[pr(j,C)]then ef(h-1,m-1,4,4)end end end
end
for e=1,bz.h-1,2 do
local ao={}for i=0,bz.w do
local j=i<bz.w and bz.idx(i,e)if j and J(j)==0 then
local h,m=p3(j,dE,dJ)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aW(h-dE*0.25),aW(m+1),aW(h+dE*0.25),aW(m-1)else b_(ao);ao={}end
end
end
if a3==1 then return end
lh(cV)if zZz.el8 then return end
if fK then local h,m=cV(fK);z8(h,m)end
for z,c in ipairs(a.st.towns)do
if I.on[1]and(y.pop(c)>=1200 or c.cells[1]==fK or I.shot and c.cells[1]==I.shot.from)then
local h,m=cV(c.cells[1])
local ab=y.name(c)local r=a.U.width(ab,14)+6
local bb,a_=X(h-r//2,2,478-r),M(m+8,gf-16)aU.cut(bb,a_,r,17);aY(bb+3,a_,ab,14)end
end
end
zOo[49]=function(g,h,m)
local r,b=g:match('(%d+)_(%d+)');Am(h,m,math.tointeger(tonumber(r)),math.tointeger(tonumber(b)))end
zOo[50]=function(g,h,m)
local x=g:sub(1,1);p7(math.tointeger(tonumber(x))or x,math.tointeger(tonumber(g:sub(2))),h,m)end
zOo[51]=function(a2,bd,aZ,az)if not zZz.lq11 then return end
if not zZz.b921 then
zZz.b921={}for k,p in ipairs(o1)do for g,w in ipairs(p[6])do zZz.b921[p[5]:format(w)]=k*64+g end end
end
local P,xO={},{}local function dK(ab)if not xO[ab]and not zZz.qk10[ab]and zZz.b921[ab]then xO[ab]=true;P[#P+1]=ab end end
if not next(zZz.qk10)then
for ab,Z in pairs(zZz.b921)do if Z<6*64 then P[#P+1]=ab end end
table.sort(P)end
local eq=bz.net()for e=N(0,(bd-52)//69),M(bz.h-1,(az+52)//69+1)do
for i=N(0,(a2-92)//80),M(bz.w-1,(aZ+52)//80+1)do
local j=bz.idx(i,e)local z=bz.owner(j)if z then dK('t_'..wc(a.st.towns[z],j,0))elseif J(j)==nil and G(j)==3 then
dK('m'..((zZz.kD16[j]or ws(j,eq))&63~=0 and'b'or fg(j,903,3)-1)..fg(j,899,4))
end
end
end
if#P==0 then return end
for L,ee in ipairs({zZz.lq11,zZz.d519.img})do
local a3={}for B,ab in ipairs(P)do if o1[zZz.b921[ab]//64].layer==L then a3[#a3+1]=ab end end
if#a3>0 then
zZz.si12=true
local W,a6=pcall(r6,ee,function(t)for B,ab in ipairs(a3)do
local k,g=zZz.b921[ab]//64,zZz.b921[ab]%64
local p=o1[k]local h,m=p.at[g]%1024,p.at[g]//1024
iw(h,m,h+p[1]-1,m+p[2]-1,oZ,t)p[7](p[6][g],h+p[3],m+p[4])end
end)zZz.si12=false
if not W then error(a6,0)end
for B,ab in ipairs(a3)do
local p=o1[zZz.b921[ab]//64]
local Z=p.at[zZz.b921[ab]%64]local h,m=Z%1024,Z//1024
zZz.qk10[ab]={h,m,p[1],p[2],p[3],p[4],{src={x=h,y=m,w=p[1],h=p[2]}},ee}end
end
end
end
zOo[52]=function(a2,bd,aZ,az)local f9=a2//jW
if aZ//jW>f9 then
ck(a2,bd,f9*jW+jW-1,az)return ck(f9*jW+jW,bd,aZ,az)end
if Y.ways~=bz.net()then zZz.kD16,Y.ways={},bz.net()end
zZz.co1=a.st.seed
m0(iD+a2*kG,mq+bd*jV,iD+(aZ+1)*kG-1,mq+(az+1)*jV-1)
r6(zZz.fD20[f9%2+1],function(t)local P={}for C=bd//h8,az//h8 do P[#P+1]=-iD-jW*kG*f9;P[#P+1]=-mq-h8*jV*C end
iw(iD+a2*kG,mq+bd*jV,iD+(aZ+1)*kG-1,mq+(az+1)*jV-1,P,t)aU.cut(zZz.fH3,zZz.gu4,zZz.g75-zZz.fH3+1,zZz.g86-zZz.gu4+1)yI()end)zZz.fD20.whole={}
for m=bd,az do for h=a2,aZ do zZz.fD20.have[m%h8*iz+h%iz+1]=m*256+h end end
end
zOo[53]=function(e7)if Y.sides~=a.st then zZz.jM15,Y.sides={},a.st end
if not zZz.d519.done then
local k,fc=0,bz.w*bz.h
for j=1,fc do
if not zZz.jM15[j]then v_(j);k=k+1;if k>=200 and not e7 then return end end
end
zZz.d519.done=0
if not e7 then return end
end
for a3=zZz.d519.done+1,e7 and 4 or zZz.d519.done+1 do
r6(zZz.d519.img,function(t)iw(0,eJ,479,gf,{0,-eJ},t)if a3==1 then aU.cut(0,eJ,480,gf-eJ+1)end
yJ(nil,nil,a3)end)zZz.d519.done=a3
end
if zZz.d519.done==4 then zZz.d519.done,zZz.d519.key=nil,zZz.fD20.key end
end
zOo[54]=function(t,bv,cV,fK,f3)if f3 then
for j=1,bz.w*bz.h do
for v=1,3 do
local C=bT(j,v)if C and f3[pr(j,C)]then
local h,m=I.spot(j,bv,cV)if bv then t:rect(h-1,m-1,4,4,lx)
else
local nf,ng=iB[v]+iB[v%6+1],iC[v]+iC[v%6+1]for b=0,3 do
local bF,bg=aW(h+nf*b/4),aW(m+ng*b/4)if bF>3 and bF<476 and bg>eJ+3 and bg<gf-3 then t:rect(bF-2,bg-2,5,5,lx)end
end
end
end
end
end
end
if fK then
local h,m=I.spot(fK,bv,cV)if not bv and bz.owner(fK)then m=m-16 end
if h>16 and h<463 and m>eJ and m<gf then uj(t,{h-14,X(m-27,eJ,gf-29)})end
end
if not I.on[1]then return end
for B,c in ipairs(a.st.towns)do
local o=c.cells[1]local h,m=I.spot(o,bv,cV)if bv then
if y.pop(c)>=1200 or o==fK or I.shot and o==I.shot.from then
local ab=y.name(c)
local r=a.U.width(ab,14)+6
local bb,a_=X(h-r//2,2,478-r),M(m+8,gf-16)t:rect(bb,a_,r,17,h9);t:text(bb+3,a_,ab,{font=a.U.font(14)})end
elseif h>=0 and h<=480 and m>=107 and m<=530 then
local ab=y.name(c)local r=M(150,a.U.width(ab,17)+14)
local a_=m+18;local bb=X(h-r//2,6,(a_>298 and 416 or 474)-r)t:rect(bb-1,a_-1,r+2,26,h9);t:rect(bb,a_,r,24);t:rect(bb+1,a_+1,r-2,22)t:text(bb+7,a_+2,ab,{font=a.U.font(17)})end
end
end
end
do
local E,I,J,a,aS,cx,d,gg,nx,s,y,zZz=Sim.coldEnv[2838]()
zOo[55]=function()local q,b=a.st,a.st.hero
local bj=E.town()I.pin=bj.cells[1]I.center=I.center or I.pin
local ya
local function hT(t)ya(t)
I.draw(t)s.hit(0,82,480,494,function(h,m)local j=I.hexAt(h,m)if not j then return end
I.sel=j
if I.big then I.big=false;I.center=j end
end)local dU={{function(h,m)I.pic(t,'flag',h,m)end,s.link('spots')},{function(h,m)I.pic(t,'layers',h,m)end,s.link('layers')},
{function(h,m)t:rect(h-10,m-1,21,3,{fill=true});t:rect(h-1,m-10,3,21,{fill=true})end,function()if I.big then I.big=false;I.center=I.sel or I.pin;return end
local z=J.owner(I.sel or I.pin)if z==bj.id then s.openWard(y.wardAt(bj,I.sel or I.pin))elseif z then a.note(d(-860))
else a.note(d(-861))end
end},{function(h,m)t:rect(h-10,m-1,21,3,{fill=true})end,function()I.big=true end},{function(h,m)I.pic(t,'aim',h,m)end,function()I.big=false;I.center=I.pin;I.sel=nil end}}
for g,e in ipairs(dU)do
local a_=327+49*(g-1)s.paper(422,a_,52,45);s.round(422,a_,51,44)e[1](448,a_+22)s.hit(422,a_,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for j=1,3 do s.fill(427+j*9,313-j*8,6,j*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function ya(t)local dS=I.sel or I.pin
local z=J.owner(dS)s.paper(0,577,480,128)gg(t,582,118)if a.said then
local cg=s.wrap(a.said,17,440)for g=1,math.min(#cg,5)do s.text(20,588+(g-1)*21,cg[g],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local c=q.towns[z]local bL=y.pop(c)I.pic(t,bL<200 and'hut'or'place',42,640)t:rect(76,592,1,98,{fill=true})s.bold(88,590,y.name(c),22)s.text(88,620,a.F(d(-862),y.class(c),bL),17)if z==bj.id then
local v=y.wardAt(c,dS)s.text(88,644,d(-863),17)s.text(88,666,a.Civic.ward(c,v),16)aS(t,316,596,146,90,d(-864),function()s.openWard(v)end,true)else
local aF=J.reach(bj.id)[z]s.text(88,644,aF and a.F(d(-865),a.span(aF))or d(-866),17)
local aY=a.Civic.ward(c,y.wardAt(c,dS))s.text(88,666,aY..(y.rail(c)and d(-867)or''),16)aS(t,316,596,146,90,d(-868),function()s.go('trip',z)end,true)end
else
local o=J.raw(dS)I.pic(t,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
t:rect(76,592,1,98,{fill=true})local aU=a.Wild
local m8=aU.found(dS)s.bold(88,590,s.clip(m8 and aU.spotName(m8)or a.T(nx[o]),22,o~='s'and o~='l'and 220 or 370),22)if o~='s'and o~='l'then
s.text(88,620,s.pick(222,16,d(-869),d(-870)),16)
s.text(88,644,a.F(d(-871),aU.far(dS)*J.KM),16)aS(t,316,596,146,90,d(-872),function()aU.start(dS)end,true)return
end
s.text(88,620,d(-869),17)s.text(88,644,s.pick(384,16,d(-873),d(-874)),16)
end
end
return{{'img',0,hT}}end
zOo[56]=function()if I.shot or I.quick or not cx.quick()then return end
local c=E.town()local v=c and(zZz.p51==c.id and c.cells[zZz.hz0]and zZz.hz0 or 1)if c and cx.stale(c,v)then return function()cx.step(c,v)end,d(-941),'spare'end
end
end
Sim.ov=zOo error('',0)
