local zOo={}
do
local DT,EC,JS,M,N,_,a7,aF,aX,af,ar,dT,fV,kl,nb,zZz=Sim.coldEnv[2834]()
zOo[1]=function(r,b,bo,bC)zZz.eT6,zZz.jy9,zZz.dd8,zZz.dz7=r,b,bo,bC end
zOo[2]=function(bn)zZz.kz11,zZz.uH10=bn and{}or nil,{}end
zOo[3]=function(f,j,cJ,fE)local p={}local cg,ch=f[1],f[2]if fE then cg,ch=f[j-1],f[j]end
local cc=fE and{p}or{}
if not fE and ch<=cJ then p[1],p[2]=cg,ch;cc[1]=p end
for g=fE and 1 or 3,j-1,2 do
local bd,a_=f[g],f[g+1]if(ch<=cJ)~=(a_<=cJ)then
local h=aX(cg+(bd-cg)*(cJ-ch)/(a_-ch))if not fE and ch>cJ then p={};cc[#cc+1]=p end
p[#p+1]=h;p[#p+1]=cJ
end
if a_<=cJ then p[#p+1]=bd;p[#p+1]=a_ end
cg,ch=bd,a_
end
return cc
end
zOo[4]=function(t,cJ)local P,cl=zZz.kz11,zZz.uH10
for g=#P,1,-1 do
local f=P[g]P[g]=nil
local j,p=#f,{}local er,fB,eZ,fK=1e9,-1e9,1e9,-1e9
for C=1,j,2 do
local h,m=(f[C]+0.5)//1|0,(f[C+1]+0.5)//1|0
if h<er then er=h end;if h>fB then fB=h end;if m<eZ then eZ=m end;if m>fK then fK=m end
p[C],p[C+1]=h,m
end
if fB>=0 and er<480 and fK>=0 and eZ<=cJ then
for B,a4 in ipairs(fK>cJ and EC(p,j,cJ,cl[g])or{p})do
local A=#a4
if cl[g]then if A>=6 then t:polygon(a4,DT)end
elseif A<=256 then if A>=4 then t:polyline(a4)end
else for i=1,A-3,254 do t:polyline(table.move(a4,i,M(i+255,A),1,{}))end end
end
end
cl[g]=nil
end
end
zOo[5]=function(cg,ch,bd,a_,H,b,j,r)
local f={}local dp=bd-cg
for g=1,j do
local o=cg+dp*g/(j+1)-r/2
for p=0,r-1 do
local h=o+p
local m=ch+(a_-ch)*(h-cg)/dp-H
local i,e=m,m-b
if p%2==1 then i,e=e,i end
f[#f+1]=h;f[#f+1]=i;f[#f+1]=h;f[#f+1]=e
end
if r%2==1 then local h=o+r-1;f[#f+1]=h;f[#f+1]=ch+(a_-ch)*(h-cg)/dp-H end
end
if#f>=4 then af(f)end
end
zOo[6]=function(bf,b7,aT,bg,gv,ey,D)D=D or{}local go,e6=_(bf,bg,gv);local jE,df=_(aT,bg,gv);local ht,oJ=_(aT,b7,gv)local b=ey-gv
local x=D.fl or 1
local uF=b/x
local JO=N(2,M(D.wh or 5,a7(uF*0.5)))if(D.nl or 0)>0 then for g=0,x-1 do JS(go,e6,jE,df,g*uF+uF*0.32,JO,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then kl(jE,df,ht,oJ,ht,oJ-b,jE,df-b,D.dark or 3)end
aF({bf,bg,gv,aT,bg,gv,aT,b7,gv,aT,b7,ey,aT,bg,ey,aT,bg,gv,aT,bg,ey,bf,bg,ey,bf,bg,gv})fV({bf,bg,gv,aT,bg,gv,aT,b7,gv,aT,b7,ey,aT,bg,ey,bf,bg,ey})end
zOo[7]=function(bf,b7,aT,bg,H,gr)
gr=gr or 0.06
aF({bf,bg,H,bf,b7,H,aT,b7,H,aT,bg,H,bf,bg,H})if gr>0 then aF({bf+gr,bg-gr,H,bf+gr,b7+gr,H,aT-gr,b7+gr,H,aT-gr,bg-gr,H,bf+gr,bg-gr,H})end
fV({bf,bg,H,bf,b7,H,aT,b7,H,aT,bg,H})end
zOo[8]=function(bf,b7,aT,bg,H,n,tV,bN)
local u=0.035
bf,b7,aT,bg=bf-u,b7-u,aT+u,bg+u
bN=bN or 3
if tV=='v'then
local A=(bf+aT)/2
nb({aT,bg,H},{aT,b7,H},{A,b7,H+n},{A,bg,H+n},N(2,bN-1))aF({bf,bg,H,aT,bg,H,A,bg,H+n,bf,bg,H,A,bg,H+n,A,b7,H+n,aT,b7,H,aT,bg,H})fV({bf,bg,H,aT,bg,H,aT,b7,H,A,b7,H+n,A,bg,H+n})
else
local A=(b7+bg)/2
nb({bf,bg,H},{aT,bg,H},{aT,A,H+n},{bf,A,H+n},bN+2)nb({aT,bg,H},{aT,b7,H},{aT,A,H+n},{aT,A,H+n},2)aF({aT,b7,H,aT,bg,H,aT,A,H+n,aT,b7,H,aT,bg,H,bf,bg,H,bf,A,H+n,aT,A,H+n})fV({bf,bg,H,aT,bg,H,aT,b7,H,aT,A,H+n,bf,A,H+n})
end
end
zOo[9]=function(bf,b7,aT,bg,H,n,bN)local u=0.035
bf,b7,aT,bg=bf-u,b7-u,aT+u,bg+u
local n7,n8=aT-bf,bg-b7
local i,e,o,v
if n7>=n8 then i,e,o,v=bf+n8/2,b7+n8/2,aT-n8/2,b7+n8/2 else i,e,o,v=bf+n7/2,bg-n7/2,bf+n7/2,b7+n7/2 end
bN=bN or 3
local sg,lk={i,e,H+n},{o,v,H+n}if n7>=n8 then
nb({bf,bg,H},{aT,bg,H},lk,sg,bN+2);nb({aT,bg,H},{aT,b7,H},lk,lk,2)aF({bf,bg,H,aT,bg,H,aT,b7,H,o,v,H+n,aT,bg,H,o,v,H+n,i,e,H+n,bf,bg,H})fV({bf,bg,H,aT,bg,H,aT,b7,H,o,v,H+n,i,e,H+n})else
nb({bf,bg,H},{aT,bg,H},sg,sg,bN+2);nb({aT,bg,H},{aT,b7,H},lk,sg,2)
aF({bf,bg,H,aT,bg,H,aT,b7,H,o,v,H+n,i,e,H+n,aT,bg,H,i,e,H+n,bf,bg,H})fV({bf,bg,H,aT,bg,H,aT,b7,H,o,v,H+n,i,e,H+n})end
end
zOo[10]=function(ay,w,n,gs,gv,ey,b1,rv)local h,m=_(ay,w,0)local g=zZz.jy9/zZz.eT6
local f={}local function x1(bo,bC,kF,aR,aq,j)for p=0,j do local i=aR+(aq-aR)*p/j;f[#f+1]=bo+kF*math.cos(i);f[#f+1]=bC+kF*g*math.sin(i)end end
local j=n>=7 and 8 or 4
if b1=='dome'or b1=='cone'then
local p={}local b=b1=='dome'and gs or gs*2
if b1=='dome'then for C=0,8 do local i=math.pi*(1-C/8);p[#p+1]=h+gs*math.cos(i);p[#p+1]=m-ey-b*math.sin(i)end
else p={h-gs-1,m-ey,h,m-ey-b,h+gs+1,m-ey}end
for C=1,M(4,a7(gs/2))do local i=C/(a7(gs/2)+1);local c=b1=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+gs*i;p[#p+1]=m-ey+1;p[#p+1]=h+gs*i;p[#p+1]=m-ey-b*c;p[#p+1]=h+gs*i;p[#p+1]=m-ey+1 end
af(p)local A={}if b1=='dome'then for C=0,8 do local i=math.pi*(1-C/8);A[#A+1]=h+gs*math.cos(i);A[#A+1]=m-ey-b*math.sin(i)end else A={h-gs-1,m-ey,h,m-ey-b,h+gs+1,m-ey}end
dT(A)else
x1(h,m-ey,gs,0,2*math.pi,2*j);af(f);dT(f);f={}end
if(rv or 2)>0 and n>=2 then
local p,cr={},false
local i=n*0.25
while i<n do
local c=i/n
local bu=(1-c*c)^0.5*g
local a0,aA,dq,dr=h+i,m-gv+n*bu,h+gs*c,m-ey+gs*bu
if cr then a0,aA,dq,dr=dq,dr,a0,aA end
cr=not cr
p[#p+1]=a0;p[#p+1]=aA;p[#p+1]=dq;p[#p+1]=dr
i=i+(rv or 2)+ar.lod
end
if#p>=4 then af(p)end
end
f={h-gs,m-ey}x1(h,m-gv,n,math.pi,0,j)f[#f+1]=h+gs;f[#f+1]=m-ey
af(f);dT(f)end
zOo[11]=function(ay,w,H,b)
local h,m=_(ay,w,H)af({h,m,h,m-b,h+8,m-b+1,h+8,m-b+5,h,m-b+5,h,m-b+2,h+8,m-b+3})end
zOo[12]=function(ay,w,H,l)local h,m=_(ay,w,H)af({h,m,h,m-l,h,m-l*0.65,h-l*0.3,m-l*0.65,h+l*0.3,m-l*0.65})end
zOo[13]=function(ay,w,H,l)local h,m=_(ay,w,H)local i=l/2
local f={}for p=-1,1 do f[#f+1]=h-i+2;f[#f+1]=m+p;f[#f+1]=h+i-2;f[#f+1]=m+p end
af(f);f={}for p=-1,1 do f[#f+1]=h+p;f[#f+1]=m-i+2;f[#f+1]=h+p;f[#f+1]=m+i-2 end
af(f)f={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}af(f);dT(f)end
zOo[14]=function(ay,w,EL)local h,m=_(ay,w,0)local g=zZz.jy9/zZz.eT6*(EL and 1 or-1)local f={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;f[#f+1]=h+i;f[#f+1]=m+i*g-p;f[#f+1]=h+e;f[#f+1]=m+e*g-p end
af(f)af({h-3,m-3*g-4,h-2,m-2*g-6,h+2,m+2*g-6,h+3,m+3*g-4})dT({h-5,m-5*g-4,h+5,m+5*g-4,h+5,m+5*g,h-5,m-5*g})end
end
do
local CX,Ek,FK,FR,HL,M,N,_,a,aF,ar,bA,bj,by,cA,ct,cw,di,dm,e8,eQ,fE,fV,fs,ft,gM,gT,hE,iT,ik,it,jh,jm,ju,kc,lC,mT,mm,mn,oI,px,qO,qP,qU,tU,tl,y,zZz=Sim.coldEnv[2835]()
zOo[15]=function(ay,w,r,v,b,n,tV,vv)iT(ay,w,ay+r,w+v,b,n,tV);di(ay,w,ay+r,w+v,0,b,{nl=vv or 2,wh=4})end
zOo[16]=function(bf,b7,aT,bg,b,F4,vv,r)ju(bf,b7,aT,bg,b);di(bf,b7,aT,bg,0,b,{nl=vv,fl=F4,w=r or 2})end
zOo[17]=function(bf,aT,w,H)local c={}for g=0,6 do local ay=bf+(aT-bf)*g/6;for B,r in ipairs(g%2==0 and{ay,w,H,ay,w+0.1,H-4}or{ay,w+0.1,H-4,ay,w,H})do c[#c+1]=r end end
for B,r in ipairs({aT,w+0.1,H-4,bf,w+0.1,H-4,bf,w,H,aT,w,H})do c[#c+1]=r end
aF(c);fV({bf,w,H,aT,w,H,aT,w+0.1,H-4,bf,w+0.1,H-4})
end
zOo[18]=function(ay,w,b)local h,m=_(ay,w,0)local c={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-b;if p%2==1 then i,e=e,i end;c[#c+1]=h+p;c[#c+1]=i;c[#c+1]=h+p;c[#c+1]=e end
ar.path(c)end
zOo[19]=function()local i,e={_(0.1,0.9,4)},{_(0.9,0.9,20)}for p=0,1 do ar.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={_(0.1,0.9,22)},{_(0.9,0.9,2)};ar.path({o[1],o[2]-p,v[1],v[2]-p})end
end
zOo[20]=function(l)by(0.86,0.86,13);by(0.62,0.92,12)ar.flag(0.5,0.4,24,14);gT(0.14,0.2,0.86,0.58,17,8);px(0.5,0.58,7);di(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
zOo[21]=function()ar.car(0.5,0.88,true);ar.flag(0.36,0.36,24,13)ju(0.16,0.18,0.76,0.66,22);px(0.46,0.66,8)di(0.16,0.18,0.76,0.66,18,22,{dark=1});di(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
zOo[22]=function()for B,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do iT(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);aF({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});aF({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});e8(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
zOo[23]=function(l)by(0.86,0.86,14);by(0.9,0.5,13)if l%2==0 then ar.cross(0.3,0.66,56,11);fs(0.3,0.66,8,8,34,46,'dome')else ar.cross(0.3,0.66,66,10);gT(0.2,0.56,0.4,0.76,38,28,2)end
di(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});iT(0.34,0.2,0.7,0.72,17,14,'v',3);di(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
zOo[24]=function(l,Ji)local P={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,o in ipairs(P)do if not(Ji and(g+l)%2==0 or ar.lod>0 and g%3==2)then by(o[1],o[2],15+(l*7+g*5)%7,(l+g*3)%5<3)end end
return 26
end
zOo[25]=function(l)local function s0(bf,b7,aT,bg,j,rv)local c,A={bf,b7,0},{}for g=0,j do local p=g/j;local H=g%2==0 and 15-(l+g)%3*3 or 5+(l+g)%4*2;for B,r in ipairs({bf+(aT-bf)*p,b7+(bg-b7)*p,H})do c[#c+1]=r end end
for B,r in ipairs({aT,bg,0,bf,b7,0})do c[#c+1]=r end
aF(c)if rv then local i,e,o,v={_(bf,b7,0)},{_(aT,bg,0)},{_(aT,bg,8)},{_(bf,b7,8)};ar.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fV(c)end
for g=0,3 do local h,m=_(0.2+g*0.2,0.84+(g%2)*0.06,0);ar.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
s0(0.2,0.66,0.72,0.66,4);s0(0.72,0.66,0.72,0.2,3,true)aF({0.3,0.3,0,0.6,0.5,16});s0(0.2,0.2,0.2,0.62,3);s0(0.2,0.2,0.72,0.2,4)return 24
end
zOo[26]=function(l)for g=0,3 do local h,m=_(0.25+(g*37+l*13)%50/100,0.25+(g*23+l*29)%55/100,0);ar.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
zOo[27]=function(l,B,B,B,w)if w==2 then
iT(0.08,0.3,0.92,0.6,9,7,'u',6);di(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});aF({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif w==3 then e8(0.16,0.24,0.8,0.6,20,2,5);di(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});by(0.3,0.84,12);by(0.7,0.86,11);return 26
elseif w==4 then
iT(0.2,0.22,0.74,0.62,20,10,'v');di(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})aF({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});by(0.88,0.8,11);return 32 end
for g=2,0,-1 do eQ(0.12+g*0.25,0.22,0.23,0.4,16,10,'v',2)end;by(0.36,0.84,10);by(0.74,0.86,11);return 30
end
zOo[28]=function(l,B,B,B,w)if w==2 then e8(0.14,0.2,0.84,0.5,34,4,8);di(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});fs(0.3,0.3,2,2,34,42);fs(0.7,0.3,2,2,34,42);by(0.5,0.8,13);return 44
elseif w==3 then
e8(0.12,0.14,0.4,0.86,30,4,3);e8(0.4,0.14,0.88,0.4,30,4,6);by(0.66,0.66,14);by(0.8,0.84,11);return 34
elseif w==4 then
iT(0.16,0.22,0.82,0.52,30,9,'u',5);di(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});by(0.3,0.8,12);return 42 end
e8(0.14,0.2,0.84,0.5,32,4,8);by(0.3,0.76,13);by(0.62,0.8,14);return 36
end
zOo[29]=function(l)tU(0.2,0.62,0.62,10);gT(0.16,0.2,0.7,0.6,14,9);di(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=_(0.8,0.8,0);ar.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});by(0.86,0.36,13);return 26 end
zOo[30]=function(l)ar.redcross(0.44,0.42,22,8);gT(0.2,0.24,0.68,0.6,14,8);di(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});by(0.86,0.6,13);by(0.3,0.88,11);return 32 end
zOo[31]=function(c,v,l)local o=bA.raw(c.cells[v])if o=='f'or o=='H'then if l%3>0 then return lC(l,l%2==0)end
elseif o=='a'then if l%3==0 then return ft(l)end
elseif l%5==0 then return lC(l,true)end
return CX(l)end
zOo[32]=function(c,v,j)local l=bj(a.st.seed,c.id*43+j,841)%1000
local g,f=y.at(c,j)if not g then return FR(c,v,l)end
local cp=y.stageOf(f)
if cp==1 then return gM()end
if y.condOf(f)==0 then return oI(l)end
if cp==2 then fE()end
local x=ct[g.id]return x and x(l,a.year(),1,cp==2,g.v)or 20
end
zOo[33]=function(c,v,kt,e9,aR,aq)if not kt then ar.begin(0,jm,479,mn,hE,jh,qO,qP)end
e9=e9 or{}local dI=c.cells[v]local o2,s6=false,false
for p=1,6 do
local cb=bA.side(dI,p)if cb and(bA.land(cb)=='w'or bA.river(dI,cb))then o2=true end
if cb and bA.land(cb)=='f'then s6=true end
end
local function bt(k,C)local h,m=qO+(k-C)*hE,qP+(k+C+1)*jh
if h>-hE and h<480+hE and m>jm-jh and m<mn+jh+30 then
ar.at(k,C)if k>=0 and k<dm and C>=0 and C<dm then
local j=(v-1)*dm*dm+C*dm+k+1
e9[C*dm+k+1]=FK(c,v,j)or 10
aF({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ar.lod>1 and(k+C)%2==0)then HL(c,v,k,C,o2,s6)end
if kt then ar.play(kt,qU)end
end
end
local function g4()ar.at(0,0)for g=0,3 do ar.car(0.6+(c.id*7+g*31)%50/10,({3,1,5,2})[g+1],true)end
for B,i in ipairs({2.96,3.04})do aF({i,6,0,i,11,0});aF({i,0,0,i,-6,0});aF({6,i,0,11,i,0});aF({0,i,0,-6,i,0})end
if kt then ar.play(kt,qU)end
end
if kt then
if aR==mm then
kt:rect(0,0,480,qU+1,{fill=true,color=0})g4()end
for O=aR,aq do for k=M(11,O+5),N(-5,O-11),-1 do bt(k,O-k)end end
return e9
end
for O=tl,mm,-1 do for k=N(-5,O-11),M(11,O+5)do bt(k,O-k)end end
g4()return ar.tidy(),e9
end
zOo[34]=function(c,v,L)local I=a.Map
local eg=I and I.board()if not eg then zZz.jD0=nil;return end
if not(zZz.jD0 and zZz.jD0[1]==L and zZz.jD0[2]==eg)then zZz.jD0={L,eg,{},mm}end
local e9,aR=zZz.jD0[3],zZz.jD0[4]local aq=aR==mm and 1 or M(tl,aR+2)local W=I.paint(function(t)ar.lod=0
ar.canvas(hE,jh,qO,qP-jm)ar.record(true)kc(c,v,t,e9,aR,aq)end)ar.record()if not W then zZz.jD0=nil;return end
zZz.jD0[4]=aq+1
if aq<tl then return false end
zZz.jD0=nil
for j=1,36 do e9[j]=(e9[j]or 10)//1 end
return{key=L,img=eg,tall=e9}end
zOo[35]=function(c,v)local L=it(c,v)if not cw.stale(c,v)then return true end
if not(zZz.l81 and zZz.l81[1]==L)then
cw.cache,zZz.l81=nil,nil
local o=ik(c,v,L)
if o==false then return end
cw.cache=o or mT(c,v,L)if cw.cache then return true end
zZz.l81={L,coroutine.create(function()local F,e9
for GT=0,3 do ar.lod=GT;F,e9=kc(c,v);if#F<=800 then break end end
ar.lod=0
ar.out={}for j=1,36 do e9[j]=(e9[j]or 10)//1 end
return{key=L,out=F,tall=e9}end)}return
end
local pq=zZz.l81[2]ar.co=pq
for B=1,Ek do
local W,o=coroutine.resume(pq)if not W then zZz.l81=nil;ar.lod=0;error(o,0)end
if o then
zZz.l81=nil
cA(c,v,o)cw.cache=o
return true
end
end
end
end
do
local A8,AE,AI,AN,Aq,FJ,FL,G,Gw,I,Jp,K,M,N,V,Y,Z,a,a7,aC,aU,aW,aX,b0,bA,bW,bj,by,cl,dC,eM,eh,fn,gO,h2,iA,iE,iG,iH,iI,ic,id,it,j0,jZ,kM,ko,lD,lW,lY,lg,ln,m5,m9,mb,my,o9,oY,pB,pN,pc,qV,qa,qe,qi,re,sA,se,su,us,vq,w4,wF,wb,wn,wo,y,yY,yZ,zM,zN,zc,zg,zZz=Sim.coldEnv[2836]()
zOo[36]=function(h,m,b,qc)local ao={}if qc then AN(ao,h,m,b/15)else zg(ao,h,m,b)end
b0(ao)end
zOo[37]=function(k,h,m,n,nt,wN,dS)local function C(g,j)return bj(7,k,930+g+n)%j end
local ao={h-nt,m+n}for g=3,1,-1 do ao[#ao+1]=h-aX(nt*g/4)+C(g,5)-2;ao[#ao+1]=m+aX(n*g/4)-C(g+4,4)end
ao[#ao+1]=h;ao[#ao+1]=m
local function hN(bu)return h+(bu-m)*wN/n end
for g=1,4 do
local bu=m+aX(n*g/4)-(g<4 and C(g+8,4)or 0)local qL=aX(hN(bu))+(g<4 and C(g+12,4)-1 or 0)if dS and qL>dS(bu)then break end
ao[#ao+1]=qL;ao[#ao+1]=bu
end
for g=#ao-3,9,-2 do
ao[#ao+1],ao[#ao+2]=ao[g],ao[g+1]end
local cr=false
local ht=h
for g=0,n-5,3 do
if g%9==6 then ht=ht-2 elseif g>0 then ht=ht+(g%2==0 and 1 or 2)end
ht=N(h-2,M(ht,hN(m+g)-1))local dp=g<n*0.35 and n*0.62 or(n-g)*(0.55+C(g,5)/10)local eC,bV=ht,m+g
while bV-m-g<dp and bV<m+n and not(dS and eC+wN/n*2>dS(bV+2))do bV=bV+2;eC=eC+wN/n*1.7 end
local i,e,o,v=ht,m+g,eC,bV
if cr then i,e,o,v=o,v,i,e end
cr=not cr
local j=#ao
ao[j+1],ao[j+2],ao[j+3],ao[j+4]=aX(i),aX(e),aX(o),aX(v)end
if#ao>qV*2 then for g=#ao,qV*2+1,-1 do ao[g]=nil end end
b0(ao)if n>26 then
local dG,dM=h-aX(nt*0.45),m+aX(n*0.55)
b0({h-3,m+aX(n*0.2),h-5,m+aX(n*0.38),dG+3,dM-2,dG+2,dM+aX(n*0.2),dG-3,m+aX(n*0.9),dG+2,dM+aX(n*0.2),dG+5,m+aX(n*0.86),dG+3,dM-2})end
end
zOo[38]=function(h,m,r,b)local ao={}for g=0,8 do
local c=g/8
ao[#ao+1]=h-r+aX(2*r*c);ao[#ao+1]=m-aX(b*math.sin(3.14*c)*(1.12-0.24*c))end
for g=7,3,-1 do
local c=g/8
local bo,bC=h-r+2*r*c,m-b*math.sin(3.14*c)*(1.12-0.24*c)local J=b*(0.25+0.09*(g%3)+0.05*g)
local j=#ao
ao[j+1],ao[j+2],ao[j+3],ao[j+4],ao[j+5],ao[j+6]=aX(bo),aX(bC),aX(bo+3),aX(bC+J),aX(bo),aX(bC)end
b0(ao)end
zOo[39]=function(h,m,r,b,n,gL)
zZz.gi0=zZz.gi0+1;aU.cut(h,m-b,r,b)local ao,cr={},false
for g=0,n do
local jz=aX(g*0.8)local i,e=h-2+jz,h+r+1-jz
if cr then i,e=e,i end
cr=not cr
local j=#ao
ao[j+1],ao[j+2],ao[j+3],ao[j+4]=i,m-b-g,e,m-b-g
end
b0(ao)local s9=m-a7(b*0.55)b0({h,m-b,h,m,h+r-1,m,h+r-1,m-b})
for g=1,gL or 1 do eh(h+aX(r*g/((gL or 1)+1))-1,s9-1,2,3)end
end
zOo[40]=function(h,m)local ge=h%4-2
return{h-5,m-3,h-2,m+2,h-2+ge,m-5,h,m+2,h+2+ge,m-4,h+2,m+2,h+5,m-3}end
zOo[41]=function(x,w,h,m)if x=='b'then lg(w,h-20,m-30,20,13,13);lg(w,h+21,m+4,19,13,13)
elseif x==0 then
local jE,df=h+18,m-8
lg(w,h-9,m-38,48,24,25,function(bu)return bu<df and 999 or jE-(bu-df)*15/30 end)lg(w,jE,df,30,15,17)elseif x==1 then
local jE,df=h-14,m-14
lg(w,jE,df,36,20,20)lg(w,h+14,m-34,30,13,18)b0({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})
else
lg(w,h,m-40,34,18,20)lg(w,h-19,m-2,26,15,14);lg(w,h+18,m,25,14,15)end
end
zOo[42]=function(x,h,m)local function sj(dd,dz,r,b,pw,bN)local ao,cr={},false
local function p(ay,w)return aX(h+dd+ay+w*0.45),aX(m+dz+w-ay*0.22)end
local function f(ay,w)local i,e=p(ay,w);ao[#ao+1]=i;ao[#ao+1]=e end
f(0,0);f(r,0);f(r,b);f(0,b);f(0,0)for g=bN,(pw and r or b)-1,bN do
local i,e=pw and g or 0,pw and 0 or g
local o,v=pw and g or r,pw and b or g
if cr then i,e,o,v=o,v,i,e end
cr=not cr
f(i,e);f(o,v)
end
b0(ao)end
sj(-34,-12,26,17,x,4);sj(-4,-20,30,18,not x,3);sj(-24,10,22,17,not x,99);sj(3,3,25,18,x,5)end
zOo[43]=function(k,h,m,mF)local qJ=K(k)local function n(g,j)return fn(k,900+g,j)-1 end
if qJ==0 then
local i,e=n(1,24)-12,n(2,16)-8
V(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});V(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})if fn(k,71,30)==1 then
V(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})V(h,m-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif qJ then
for g=-2,2 do local J=24-math.abs(g)*5+n(g+5,6);V(h+n(g+9,8)-4,m+g*8,{-J,0,J,0})end
if Gw(k)then V(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local ln,ka=G(k),aC(k)local pr=dC(k)==1
if mF then
if ln==3 then local w=fn(k,899,4);it('mb'..w,h,m,qi,'b',w,h,m)elseif ka==1 then
oY({{h-27,m-8,14,not pr and n(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not pr and n(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})elseif ln==2 then ko(h-18,m-12,13,9);ko(h+18,m+20,13,8)
elseif ka==2 then V(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});V(h,m,{10,22,26,13,30,16,14,25,10,22})elseif ka==3 then oY({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if ln==3 then
local x,w=n(3,3),fn(k,899,4)it('m'..x..w,h,m,qi,x,w,h,m)
if ka==1 then oY({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif ka==1 then
local P={}local bR=ln==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if ln==2 then ko(h-12,m-20,18,12);ko(h+17,m-16,15,10)end
for p,sC in ipairs(bR)do
for g=1,sC[2]do
local sW=h+(g-(sC[2]+1)/2)*sC[3]+(p%2==0 and 4 or-4)+n(p*7+g,5)-2
P[#P+1]={aX(sW),m+sC[1]+n(p*5+g,5)-2,13+n(p*3+g,4),not pr and n(p*11+g,4)==0}end
end
oY(P)elseif ln==2 then
ko(h+4,m-12,22,13);ko(h-16,m+8,19,12)
ko(h+18,m+12,18,11)if ka==3 then oY({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif ka==2 then V(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif ka==2 then
local x=n(4,2)==0
it(x and'p1'or'p2',h,m,lY,x,h,m)if n(5,3)==0 then it('farm',h-18,m+20,zc,h-18,m+20)else oY({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif ka==3 then
pN(h-24+n(0,7)-3,m-10+n(6,6)-3)pN(h+24+n(2,7)-3,m-6+n(8,6)-3)pN(h+15+n(4,7)-3,m+18+n(10,6)-3)pN(h+4+n(1,7)-3,m-20+n(7,6)-3)pN(h-10+n(3,7)-3,m+12+n(9,6)-3)if n(8,3)>0 then
by(h-18,m+26,13,true)by(h+3,m+2,14,true)
end
elseif ka==4 then
for g=0,2 do
local b_,b5=h+({-8,8,-10})[g+1],m+({-16,2,20})[g+1]V(b_,b5,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for g=0,3 do
local b_,b5,l=h+({-18,12,-6,22})[g+1],m+({-6,-14,20,14})[g+1],1+n(g+3,2)*0.3
local ao={}for B,w in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ao[#ao+1]=aX(w*l)end
V(b_,b5,ao)end
end
end
zOo[44]=function(P,h,m,aI)local F={}if aI then
for g=1,#P do local i,e=P[g][1],P[g][2];F[g]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function EZ(f,p)local ao={}for g=0,4 do
local c=g/4
ao[g+1]={(1-c)^2*f[1]+2*c*(1-c)*h+c*c*p[1],(1-c)^2*f[2]+2*c*(1-c)*m+c*c*p[2]}end
return ao
end
if#P==1 then return{{P[1],{h,m}}}end
F[1]=EZ(P[1],P[2])local cu=F[1][3]
for g=3,#P do F[g-1]={P[g],cu}end
return F
end
zOo[45]=function(ao)local F,bp={aX(ao[1]),aX(ao[2])},3
for g=1,#ao-3,2 do
local cg,ch,b_,b5=ao[g],ao[g+1],ao[g+2]-ao[g],ao[g+3]-ao[g+1]local dp=(b_*b_+b5*b5)^0.5
while bp<dp do
local i,e=cg+b_*bp/dp,ch+b5*bp/dp
local eW,c_=-b5*3/dp,b_*3/dp
local j=#F
F[j+1],F[j+2]=aX(i),aX(e)F[j+3],F[j+4]=aX(i+eW),aX(e+c_)F[j+5],F[j+6]=aX(i-eW),aX(e-c_)F[j+7],F[j+8]=aX(i),aX(e)if#F>(qV-4)*2 then b0(F);F={aX(i),aX(e)}end
bp=bp+6
end
bp=bp-dp
end
F[#F+1],F[#F+2]=aX(ao[#ao-1]),aX(ao[#ao])b0(F)end
zOo[46]=function(cX,fx,f7)
local ne,bH,aF=mb(),mb(),mb()local qk,qj,hu=qa(),qa(),{}local bx,mF={},{}local es=bA.net()local function aq(c0)return function(i,e,o,v)h2(c0,i,e,o,v)end end
local eK=zZz.en8 or zZz.ff9==w4
local a2,a0=zZz.fL3+(eK and 0 or 26),zZz.fL3+(eK and 480 or 453)
zZz.ds14={}if zZz.en8 then
for e=N(0,(zZz.gx4-112)//69),M(bA.h-1,(zZz.hd6+112)//69)do
for i=N(0,(zZz.fL3-152)//80),M(bA.w-1,(zZz.hc5+112)//80+1)do
local h,m=i*80+e%2*40,e*69
if h>=zZz.fL3-112 and h<=zZz.hc5+112 and m>=zZz.gx4-112 and m<=zZz.hd6+112 then
zZz.ds14[#zZz.ds14+1]={h,m,bA.idx(i,e),h<zZz.fL3-52 or h>zZz.hc5+52 or m<zZz.gx4-52 or m>zZz.hd6+52}
end
end
end
else
for k=1,bA.w*bA.h do
local h,m=zN(k)local ay,w=h-zZz.fL3,m-zZz.gx4+eM
if ay>=0 and ay<(eK and 481 or 480)and w>=107 and w<=(eK and 600 or 530)then zZz.ds14[#zZz.ds14+1]={h,m,k}end
end
end
if Y.sides~=a.st then zZz.jO15,Y.sides={},a.st end
if Y.ways~=es then zZz.kJ16,Y.ways={},es end
for g=1,#zZz.ds14 do
local h,m,k,bm=zZz.ds14[g][1],zZz.ds14[g][2],zZz.ds14[g][3],zZz.ds14[g][4]local dX=zZz.jO15[k]or wb(k)if bm then dX=dX&63 end
if dX~=0 then
for v=1,6 do
local BV,ne,l_=dX>>v-1&1==1,dX>>v+5&1==1,dX>>v+11&1==1
local C=(BV or ne or l_)and bW(k,v)
local L=C and pB(k,C)if L and not bx[L]then
bx[L]=true
local u=v%6+1
local a0,aA,dq,dr=h+iG[v],m+iH[v],h+iG[u],m+iH[u]if ne then su(qk,a0,aA,dq,dr)end
if l_ and not bm then
re(a0+(dq-a0)/5,aA+(dr-aA)/5,dq-(dq-a0)/5,dr-(dr-aA)/5,true)
end
if BV then
su(qj,a0,aA,dq,dr)local hD,s9=h,m
if K(k)==nil then hD,s9=h+iG[v]+iG[u],m+iH[v]+iH[u]end
for p=1,2 do
local bF,bh=p==1 and a0 or dq,p==1 and aA or dr
local i_=(bF+2048)*8192+bh+2048
local l=hu[i_]or{0,0,bF,bh};hu[i_]=l
l[1],l[2]=l[1]+(hD-bF)/46,l[2]+(s9-bh)/46
end
hu[#hu+1]={a0,aA,dq,dr}end
end
end
end
local jW=bm and 0 or zZz.kJ16[k]or wF(k,es)if jW~=0 then
local iq,sz={},{}for v=1,6 do
if jW>>v-1&65~=0 then
local u=v%6+1
local V={h+(iG[v]+iG[u])/2,m+(iH[v]+iH[u])/2}if jW>>v-1&1==1 then iq[#iq+1]=V;mF[k]=true end
if jW>>v+5&1==1 then sz[#sz+1]=V end
end
end
local aI=bA.owner(k)if#iq>0 and I.on[2]then
for B,f in ipairs(zM(iq,h,m,aI))do
A8(bH,m5(f,2.5));A8(bH,m5(f,-2.5))end
end
if#sz>0 and I.on[3]then
for B,f in ipairs(zM(sz,h,m,aI))do
Jp(m5(f,8))
end
end
end
end
lW(bH)bH,bx,qk.id,qj.id=nil,nil,nil,nil
if not zZz.en8 and qk.n+qj.n>24 then a.collect()end
sA(qk,function(i,e,o,v)h2(ne,i-1,e-1,o-1,v-1);h2(ne,i+1,e+1,o+1,v+1)end,3)sA(qj,function(i,e,o,v)h2(aF,i,e,o,v);h2(aF,i,e+1,o,v+1)end,2.5)
lW(aF);lW(ne)aF,ne,qk,qj=nil,nil,nil,nil
if not zZz.en8 and#hu>0 then a.collect()end
for p=5,15,5 do
if#hu==0 then break end
local n,jg=qa(),mb()for B,l in ipairs(hu)do
local i,e=hu[(l[1]+2048)*8192+l[2]+2048],hu[(l[3]+2048)*8192+l[4]+2048]
local z2,mV=N(0.3,(i[1]^2+i[2]^2)^0.5),N(0.3,(e[1]^2+e[2]^2)^0.5)su(n,i[3]+i[1]/z2*p,i[4]+i[2]/z2*p,e[3]+e[1]/mV*p,e[4]+e[2]/mV*p)end
sA(n,p==15 and function(i,e,o,v)if a7(i+e)%3>0 then h2(jg,i,e,o,v)end end or aq(jg),1)lW(jg)
end
hu=nil
if not zZz.en8 then a.collect()end
local hK={}local ge=0
while ge<2 and not zZz.en8 do
local bZ=0
for g=1,#zZz.ds14 do
local h,k=zZz.ds14[g][1],zZz.ds14[g][3]local z=bA.owner(k)if z and h>=a2 and h<=a0 then bZ=bZ+wn(hK,wo(a.st.towns[z],k,ge,fx))[2]end
end
if zZz.gi0+bZ<=zZz.ff9-40 then break end
ge=ge+1
end
local eT,jy,ii
for g=1,#zZz.ds14 do
local h,m,k=zZz.ds14[g][1],zZz.ds14[g][2],zZz.ds14[g][3]local z=bA.owner(k)if z and(zZz.en8 and not zZz.ds14[g][4]or not zZz.en8 and h>=a2 and h<=a0)then FL(h,m,hK,wo(a.st.towns[z],k,ge,fx))end
if k==fx then eT,jy,ii=h,m,z end
if f7 then
for v=1,3 do
local C=bW(k,v)if C and f7[pB(k,C)]then
local no,np=iG[v]+iG[v%6+1],iH[v]+iH[v%6+1]for b=0,3 do
local bF,bh=aX(h+no*b/4),aX(m+np*b/4)if bF>zZz.fL3+3 and bF<zZz.hc5-3 and bh>zZz.gx4+3 and bh<zZz.hd6-3 then eh(bF-2,bh-2,5,5)end
end
end
end
end
end
hK=nil
zZz.lz13={}local j=#zZz.ds14
local z_=1
if not zZz.en8 then for B,p in ipairs({17,19,23})do if j%p~=0 then z_=p;break end end end
local dT=a.memKB()for A=1,j do
if zZz.gi0>=zZz.ff9 and not zZz.en8 then break end
if A%4==0 and a.memKB()>dT+96 then a.collect();dT=a.memKB()end
local o=zZz.ds14[(A*z_)%j+1]local h,m,k=o[1],o[2],o[3]if not o[4]and(eK or h-zZz.fL3>=34 and h-zZz.fL3<=445)and not bA.owner(k)and(I.on[4]or K(k)~=nil)then
FJ(k,h,m,mF[k])end
end
zZz.lz13=nil
if zZz.en8 then return end
local ay,w=zZz.eH7[1],zZz.eH7[2]iA()for g=1,#zZz.ds14 do local o=zZz.ds14[g];o[1],o[2]=o[1]+ay,o[2]+w end
a2,a0=a2+ay,a0+ay
if eT then eT,jy=eT+ay,jy+w end
if eT and eT>16 and eT<463 then Aq(eT,jy-(ii and 16 or 0))end
for g=1,#zZz.ds14 do
local h,m,k=zZz.ds14[g][1],zZz.ds14[g][2],zZz.ds14[g][3]local z=bA.owner(k)if I.on[1]and z and a.st.towns[z].cells[1]==k and m>=107 and m<=(I.low or 574)-44 and h>=a2 and h<=a0 then
local ab=y.name(a.st.towns[z])local bd,a_,r=AI(ab,h,m)aU.cut(bd-1,a_-1,r+2,26);aU.box(bd,a_,r,24);aU.box(bd+1,a_+1,r-2,22)aW(bd+7,a_+2,ab,17)end
end
end
zOo[47]=function(cX)local ec=bA.w*bA.h
for j=1,ec do
if zZz.gi0>=zZz.ff9 and not zZz.en8 then break end
local k=(j*37)%ec+1
if I.on[4]and K(k)==nil and not bA.owner(k)then
local h,m=cX(k)if G(k)==3 then b0({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aC(k)==1 then
if k%2==0 then b0({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(k)==2 then if k%2==0 then b0({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
end
zOo[48]=function(fx,f7,a4)local dG,dM=460/bA.w,452/bA.h
local bH,nc=mb(),mb()local mf,kF=qa(),qa()local es=bA.net()if Y.sides~=a.st then zZz.jO15,Y.sides={},a.st end
if Y.ways~=es then zZz.kJ16,Y.ways={},es end
local eC,bV={},{}for v=1,6 do eC[v],bV[v]=iG[v]*dG/80,iH[v]*dM/69 end
local function cX(k)local h,m=qe(k,dG,dM)return aX(h),aX(m)end
if a4==4 then return ln(cX)end
for k=1,bA.w*bA.h do
local h,m=qe(k,dG,dM)
local dX,jW=zZz.jO15[k]or wb(k),zZz.kJ16[k]or wF(k,es)if dX&29127~=0 or jW&455~=0 then for v=1,3 do
local u,l,w=v+1,dX>>v-1,jW>>v-1
if a4==3 and l&65==64 or a4~=3 and l&(a4==1 and 4096 or a4==2 and 1 or 4161)~=0 then
local a0,aA,dq,dr=h+eC[v],m+bV[v],h+eC[u],m+bV[u]
if a4~=1 and l&65~=0 then su(l&1==1 and mf or kF,a0,aA,dq,dr)end
if(a4 or 1)==1 and l&4096~=0 then re(a0+(dq-a0)/4,aA+(dr-aA)/4,dq-(dq-a0)/4,dr-(dr-aA)/4,false)end
end
if(a4 or 1)==1 and w&65~=0 then
local i7,hZ=h+eC[v]+eC[u],m+bV[v]+bV[u]if I.on[2]and w&1==1 then
h2(bH,h,m,i7,hZ)h2(bH,h,m,h,m+1);h2(bH,h,m+1,i7,hZ+1)end
if I.on[3]and w&64~=0 then
h2(nc,h+2,m+3,i7+2,hZ+3)local jE,df=(h+i7)/2+2,(m+hZ)/2+3
h2(nc,jE,df,jE-(hZ-m)*0.2,df+(i7-h)*0.2)end
end
end end
if(a4 or 1)==1 and K(k)==1 then b0({aX(h-dG/3),aX(m),aX(h+dG/3),aX(m)})end
end
lW(bH);lW(nc)bH,nc,mf.id,kF.id=nil,nil,nil,nil
if not zZz.en8 then a.collect()end
local function CY(md,FF)local c0=mb()sA(md,function(i,e,o,v)h2(c0,i,e,o,v)if FF then h2(c0,i,e+1,o,v+1)end
if#c0.pos>=240 then
lW(c0);c0=mb()if not zZz.en8 then a.collect()end
end
end,1,3)lW(c0)end
CY(mf,true)mf=nil
if not zZz.en8 then a.collect()end
CY(kF,false)kF=nil
if a4==2 or a4==3 then return end
if not zZz.en8 then a.collect()end
for z,c in ipairs(a.st.towns)do
local h,m=cX(c.cells[1])local bL=y.pop(c)local bv=bL>=1200
eh(h-(bv and 3 or 2),m-(bv and 3 or 2),bv and 7 or 5,bv and 7 or 5)if z==1 then zZz.gi0=zZz.gi0+1;aU.box(h-6,m-6,13,13)end
end
for k=1,bA.w*bA.h do
local h,m=cX(k)if f7 then for v=1,3 do local C=bW(k,v);if C and f7[pB(k,C)]then eh(h-1,m-1,4,4)end end end
end
for e=1,bA.h-1,2 do
local ao={}for i=0,bA.w do
local k=i<bA.w and bA.idx(i,e)if k and K(k)==0 then
local h,m=qe(k,dG,dM)local j=#ao
ao[j+1],ao[j+2],ao[j+3],ao[j+4]=aX(h-dG*0.25),aX(m+1),aX(h+dG*0.25),aX(m-1)else b0(ao);ao={}end
end
end
if a4==1 then return end
ln(cX)if zZz.en8 then return end
if fx then local h,m=cX(fx);Aq(h,m)end
for z,c in ipairs(a.st.towns)do
if I.on[1]and(y.pop(c)>=1200 or c.cells[1]==fx or I.shot and c.cells[1]==I.shot.from)then
local h,m=cX(c.cells[1])
local ab=y.name(c)local bd,a_,r=vq(ab,h,m)aU.cut(bd,a_,r,17);aW(bd+3,a_,ab,14)end
end
end
zOo[49]=function(g,h,m)local r,b=g:match('(%d+)_(%d+)');AE(h,m,math.tointeger(tonumber(r)),math.tointeger(tonumber(b)))end
zOo[50]=function(g,h,m)local x=g:sub(1,1);qi(math.tointeger(tonumber(x))or x,math.tointeger(tonumber(g:sub(2))),h,m)end
zOo[51]=function(a2,a9,a0,aA)if not zZz.lw11 then return end
if not zZz.b821 then
zZz.b821={}for j,p in ipairs(pc)do for g,w in ipairs(p[6])do zZz.b821[p[5]:format(w)]=j*64+g end end
end
local P,x3={},{}local function dN(ab)if not x3[ab]and not zZz.qv10[ab]and zZz.b821[ab]then x3[ab]=true;P[#P+1]=ab end end
if not next(zZz.qv10)then
for ab,V in pairs(zZz.b821)do if V<6*64 then P[#P+1]=ab end end
table.sort(P)end
local es=bA.net()for e=N(0,(a9-52)//69),M(bA.h-1,(aA+52)//69+1)do
for i=N(0,(a2-92)//80),M(bA.w-1,(a0+52)//80+1)do
local k=bA.idx(i,e)local z=bA.owner(k)if z then dN('t_'..wo(a.st.towns[z],k,0))elseif K(k)==nil and G(k)==3 then
dN('m'..((zZz.kJ16[k]or wF(k,es))&63~=0 and'b'or fn(k,903,3)-1)..fn(k,899,4))
end
end
end
if#P==0 then return end
for J,eg in ipairs({zZz.lw11,zZz.d619.img})do
local a4={}for B,ab in ipairs(P)do if pc[zZz.b821[ab]//64].layer==J then a4[#a4+1]=ab end end
if#a4>0 then
zZz.sq12=true
local W,a3=pcall(se,eg,function(t)for B,ab in ipairs(a4)do
local j,g=zZz.b821[ab]//64,zZz.b821[ab]%64
local p=pc[j]local h,m=p.at[g]%1024,p.at[g]//1024
iA(h,m,h+p[1]-1,m+p[2]-1,o9,t)p[7](p[6][g],h+p[3],m+p[4])end
end)zZz.sq12=false
if not W then error(a3,0)end
for B,ab in ipairs(a4)do
local p=pc[zZz.b821[ab]//64]
local V=p.at[zZz.b821[ab]%64]local h,m=V%1024,V//1024
zZz.qv10[ab]={h,m,p[1],p[2],p[3],p[4],{src={x=h,y=m,w=p[1],h=p[2]}},eg}end
end
end
end
zOo[52]=function(a2,a9,a0,aA)local gd=a2//j0
if a0//j0>gd then
cl(a2,a9,gd*j0+j0-1,aA)return cl(gd*j0+j0,a9,a0,aA)end
if Y.ways~=bA.net()then zZz.kJ16,Y.ways={},bA.net()end
zZz.co1=a.st.seed
m9(iI+a2*kM,my+a9*jZ,iI+(a0+1)*kM-1,my+(aA+1)*jZ-1)
se(zZz.fH20[gd%2+1],function(t)local P={}for C=a9//ic,aA//ic do P[#P+1]=-iI-j0*kM*gd;P[#P+1]=-my-ic*jZ*C end
iA(iI+a2*kM,my+a9*jZ,iI+(a0+1)*kM-1,my+(aA+1)*jZ-1,P,t)aU.cut(zZz.fL3,zZz.gx4,zZz.hc5-zZz.fL3+1,zZz.hd6-zZz.gx4+1)yY()end)zZz.fH20.whole={}
for m=a9,aA do for h=a2,a0 do zZz.fH20.have[m%ic*iE+h%iE+1]=m*256+h end end
end
zOo[53]=function(ec)if Y.sides~=a.st then zZz.jO15,Y.sides={},a.st end
if not zZz.d619.done then
local j,fi=0,bA.w*bA.h
for k=1,fi do
if not zZz.jO15[k]then wb(k);j=j+1;if j>=200 and not ec then return end end
end
zZz.d619.done=0
if not ec then return end
end
for a4=zZz.d619.done+1,ec and 4 or zZz.d619.done+1 do
se(zZz.d619.img,function(t)iA(0,eM,479,gO,{0,-eM},t)if a4==1 then aU.cut(0,eM,480,gO-eM+1)end
yZ(nil,nil,a4)end)zZz.d619.done=a4
end
if zZz.d619.done==4 then zZz.d619.done,zZz.d619.key=nil,zZz.fH20.key end
end
zOo[54]=function(t,bv,cX,fx,f7)if f7 then
for k=1,bA.w*bA.h do
for v=1,3 do
local C=bW(k,v)if C and f7[pB(k,C)]then
local h,m=I.spot(k,bv,cX)if bv then t:rect(h-1,m-1,4,4,lD)
else
local no,np=iG[v]+iG[v%6+1],iH[v]+iH[v%6+1]for b=0,3 do
local bF,bh=aX(h+no*b/4),aX(m+np*b/4)if bF>3 and bF<476 and bh>eM+3 and bh<gO-3 then t:rect(bF-2,bh-2,5,5,lD)end
end
end
end
end
end
end
if fx then
local h,m=I.spot(fx,bv,cX)if not bv and bA.owner(fx)then m=m-16 end
if h>16 and h<463 and m>eM and m<gO then us(t,{h-14,Z(m-27,eM,gO-29)})end
end
if not I.on[1]then return end
for B,c in ipairs(a.st.towns)do
local o=c.cells[1]local h,m=I.spot(o,bv,cX)if bv then
if y.pop(c)>=1200 or o==fx or I.shot and o==I.shot.from then
local ab=y.name(c)
local bd,a_,r=vq(ab,h,m)t:rect(bd,a_,r,17,id);t:text(bd+3,a_,ab,{font=a.U.font(14)})end
elseif h>=0 and h<=480 and m>=107 and m<=(I.low or 574)-44 then
local ab=y.name(c)local bd,a_,r=AI(ab,h,m)t:rect(bd-1,a_-1,r+2,26,id);t:rect(bd,a_,r,24);t:rect(bd+1,a_+1,r-2,22)
t:text(bd+7,a_+2,ab,{font=a.U.font(17)})end
end
end
end
do
local E,I,K,a,aS,cw,d,gk,nH,s,y,zZz=Sim.coldEnv[2838]()
zOo[55]=function()local q,b=a.st,a.st.hero
local ba=E.town()I.pin=ba.cells[1]I.center=I.center or I.pin
local yq
local function hX(t)yq(t)
I.draw(t)s.hit(0,82,480,494,function(h,m)local k=I.hexAt(h,m)if not k then return end
I.sel=k
if I.big then I.big=false;I.center=k end
end)local dX={{function(h,m)I.pic(t,'flag',h,m)end,s.link('spots')},{function(h,m)I.pic(t,'layers',h,m)end,s.link('layers')},
{function(h,m)t:rect(h-10,m-1,21,3,{fill=true});t:rect(h-1,m-10,3,21,{fill=true})end,function()if I.big then I.big=false;I.center=I.sel or I.pin;return end
local z=K.owner(I.sel or I.pin)if z==ba.id then s.openWard(y.wardAt(ba,I.sel or I.pin))elseif z then a.note(d(-860))
else a.note(d(-861))end
end},{function(h,m)t:rect(h-10,m-1,21,3,{fill=true})end,function()I.big=true end},{function(h,m)I.pic(t,'aim',h,m)end,function()I.big=false;I.center=I.pin;I.sel=nil end}}
for g,e in ipairs(dX)do
local a_=327+49*(g-1)s.paper(422,a_,52,45);s.round(422,a_,51,44)e[1](448,a_+22)s.hit(422,a_,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for k=1,3 do s.fill(427+k*9,313-k*8,6,k*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function yq(t)local dV=I.sel or I.pin
local z=K.owner(dV)s.paper(0,577,480,128)gk(t,582,118)if a.said then
local cc=s.wrap(a.said,17,440)for g=1,math.min(#cc,5)do s.text(20,588+(g-1)*s.step(21,math.min(#cc,5),110),cc[g],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local c=q.towns[z]local bL=y.pop(c)I.pic(t,bL<200 and'hut'or'place',42,640)t:rect(76,592,1,98,{fill=true})s.bold(88,590,s.clip(y.name(c),22,222),22)s.text(88,620,s.pick(222,17,a.F(d(-862),y.class(c),bL),y.class(c)..' · '..bL),17)
if z==ba.id then
local v=y.wardAt(c,dV)s.text(88,644,d(-863),17)s.text(88,666,a.Civic.ward(c,v),16)aS(t,316,596,146,90,d(-864),function()s.openWard(v)end,true)else
local aG=K.reach(ba.id)[z]s.text(88,644,s.clip(aG and a.F(d(-865),a.span(aG))or d(-866),17,222),17)
local aW=a.Civic.ward(c,y.wardAt(c,dV))s.text(88,666,s.pick(222,16,aW..(y.rail(c)and d(-867)or''),aW),16)aS(t,316,596,146,90,d(-868),function()s.go('trip',z)end,true)end
else
local o=K.raw(dV)I.pic(t,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
t:rect(76,592,1,98,{fill=true})local aU=a.Wild
local nh=aU.found(dV)s.bold(88,590,s.clip(nh and aU.spotName(nh)or a.T(nH[o]),22,o~='s'and o~='l'and 220 or 370),22)if o~='s'and o~='l'then
s.text(88,620,s.pick(222,16,d(-869),d(-870)),16)
s.text(88,644,a.F(d(-871),aU.far(dV)*K.KM),16)aS(t,316,596,146,90,d(-872),function()aU.start(dV)end,true)return
end
s.text(88,620,d(-869),17)s.text(88,644,s.pick(384,16,d(-873),d(-874)),16)
end
end
return{{'img',0,hX}}end
zOo[56]=function()if I.shot or I.quick or not cw.quick()then return end
local c=E.town()local v=c and(zZz.qg1==c.id and c.cells[zZz.hC0]and zZz.hC0 or 1)if c and cw.stale(c,v)then return function()cw.step(c,v)end,d(-941),'spare'end
end
end
Sim.ov=zOo error('',0)
