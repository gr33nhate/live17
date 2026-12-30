local zOo={}
do
local DJ,Et,JK,M,N,_,a7,aF,aW,af,aq,dQ,fR,kk,m5,zZz=Sim.coldEnv[2834]()
zOo[1]=function(r,b,bo,bC)zZz.eQ6,zZz.jx9,zZz.dc8,zZz.dx7=r,b,bo,bC end
zOo[2]=function(bn)zZz.ky11,zZz.uF10=bn and{}or nil,{}end
zOo[3]=function(f,j,cJ,fI)local p={}local ce,cf=f[1],f[2]if fI then ce,cf=f[j-1],f[j]end
local cg=fI and{p}or{}
if not fI and cf<=cJ then p[1],p[2]=ce,cf;cg[1]=p end
for g=fI and 1 or 3,j-1,2 do
local bd,a0=f[g],f[g+1]if(cf<=cJ)~=(a0<=cJ)then
local h=aW(ce+(bd-ce)*(cJ-cf)/(a0-cf))if not fI and cf>cJ then p={};cg[#cg+1]=p end
p[#p+1]=h;p[#p+1]=cJ
end
if a0<=cJ then p[#p+1]=bd;p[#p+1]=a0 end
ce,cf=bd,a0
end
return cg
end
zOo[4]=function(t,cJ)local P,ck=zZz.ky11,zZz.uF10
for g=#P,1,-1 do
local f=P[g]P[g]=nil
local j,p=#f,{}local er,fx,eV,fF=1e9,-1e9,1e9,-1e9
for C=1,j,2 do
local h,m=(f[C]+0.5)//1|0,(f[C+1]+0.5)//1|0
if h<er then er=h end;if h>fx then fx=h end;if m<eV then eV=m end;if m>fF then fF=m end
p[C],p[C+1]=h,m
end
if fx>=0 and er<480 and fF>=0 and eV<=cJ then
for B,a4 in ipairs(fF>cJ and Et(p,j,cJ,ck[g])or{p})do
local A=#a4
if ck[g]then if A>=6 then t:polygon(a4,DJ)end
elseif A<=256 then if A>=4 then t:polyline(a4)end
else for i=1,A-3,254 do t:polyline(table.move(a4,i,M(i+255,A),1,{}))end end
end
end
ck[g]=nil
end
end
zOo[5]=function(ce,cf,bd,a0,H,b,j,r)
local f={}local dn=bd-ce
for g=1,j do
local o=ce+dn*g/(j+1)-r/2
for p=0,r-1 do
local h=o+p
local m=cf+(a0-cf)*(h-ce)/dn-H
local i,e=m,m-b
if p%2==1 then i,e=e,i end
f[#f+1]=h;f[#f+1]=i;f[#f+1]=h;f[#f+1]=e
end
if r%2==1 then local h=o+r-1;f[#f+1]=h;f[#f+1]=cf+(a0-cf)*(h-ce)/dn-H end
end
if#f>=4 then af(f)end
end
zOo[6]=function(bf,b7,aT,bg,gr,ex,D)D=D or{}local ho,gC=_(bf,bg,gr);local jD,de=_(aT,bg,gr);local hs,oE=_(aT,b7,gr)local b=ex-gr
local x=D.fl or 1
local uD=b/x
local JG=N(2,M(D.wh or 5,a7(uD*0.5)))if(D.nl or 0)>0 then for g=0,x-1 do JK(ho,gC,jD,de,g*uD+uD*0.32,JG,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then kk(jD,de,hs,oE,hs,oE-b,jD,de-b,D.dark or 3)end
aF({bf,bg,gr,aT,bg,gr,aT,b7,gr,aT,b7,ex,aT,bg,ex,aT,bg,gr,aT,bg,ex,bf,bg,ex,bf,bg,gr})fR({bf,bg,gr,aT,bg,gr,aT,b7,gr,aT,b7,ex,aT,bg,ex,bf,bg,ex})end
zOo[7]=function(bf,b7,aT,bg,H,gn)
gn=gn or 0.06
aF({bf,bg,H,bf,b7,H,aT,b7,H,aT,bg,H,bf,bg,H})if gn>0 then aF({bf+gn,bg-gn,H,bf+gn,b7+gn,H,aT-gn,b7+gn,H,aT-gn,bg-gn,H,bf+gn,bg-gn,H})end
fR({bf,bg,H,bf,b7,H,aT,b7,H,aT,bg,H})end
zOo[8]=function(bf,b7,aT,bg,H,n,tT,bR)
local u=0.035
bf,b7,aT,bg=bf-u,b7-u,aT+u,bg+u
bR=bR or 3
if tT=='v'then
local A=(bf+aT)/2
m5({aT,bg,H},{aT,b7,H},{A,b7,H+n},{A,bg,H+n},N(2,bR-1))aF({bf,bg,H,aT,bg,H,A,bg,H+n,bf,bg,H,A,bg,H+n,A,b7,H+n,aT,b7,H,aT,bg,H})fR({bf,bg,H,aT,bg,H,aT,b7,H,A,b7,H+n,A,bg,H+n})
else
local A=(b7+bg)/2
m5({bf,bg,H},{aT,bg,H},{aT,A,H+n},{bf,A,H+n},bR+2)m5({aT,bg,H},{aT,b7,H},{aT,A,H+n},{aT,A,H+n},2)aF({aT,b7,H,aT,bg,H,aT,A,H+n,aT,b7,H,aT,bg,H,bf,bg,H,bf,A,H+n,aT,A,H+n})fR({bf,bg,H,aT,bg,H,aT,b7,H,aT,A,H+n,bf,A,H+n})
end
end
zOo[9]=function(bf,b7,aT,bg,H,n,bR)local u=0.035
bf,b7,aT,bg=bf-u,b7-u,aT+u,bg+u
local n2,n3=aT-bf,bg-b7
local i,e,o,v
if n2>=n3 then i,e,o,v=bf+n3/2,b7+n3/2,aT-n3/2,b7+n3/2 else i,e,o,v=bf+n2/2,bg-n2/2,bf+n2/2,b7+n2/2 end
bR=bR or 3
local se,li={i,e,H+n},{o,v,H+n}if n2>=n3 then
m5({bf,bg,H},{aT,bg,H},li,se,bR+2);m5({aT,bg,H},{aT,b7,H},li,li,2)aF({bf,bg,H,aT,bg,H,aT,b7,H,o,v,H+n,aT,bg,H,o,v,H+n,i,e,H+n,bf,bg,H})fR({bf,bg,H,aT,bg,H,aT,b7,H,o,v,H+n,i,e,H+n})else
m5({bf,bg,H},{aT,bg,H},se,se,bR+2);m5({aT,bg,H},{aT,b7,H},li,se,2)
aF({bf,bg,H,aT,bg,H,aT,b7,H,o,v,H+n,i,e,H+n,aT,bg,H,i,e,H+n,bf,bg,H})fR({bf,bg,H,aT,bg,H,aT,b7,H,o,v,H+n,i,e,H+n})end
end
zOo[10]=function(ay,w,n,go,gr,ex,b0,rr)local h,m=_(ay,w,0)local g=zZz.jx9/zZz.eQ6
local f={}local function xW(bo,bC,kE,aR,as,j)for p=0,j do local i=aR+(as-aR)*p/j;f[#f+1]=bo+kE*math.cos(i);f[#f+1]=bC+kE*g*math.sin(i)end end
local j=n>=7 and 8 or 4
if b0=='dome'or b0=='cone'then
local p={}local b=b0=='dome'and go or go*2
if b0=='dome'then for C=0,8 do local i=math.pi*(1-C/8);p[#p+1]=h+go*math.cos(i);p[#p+1]=m-ex-b*math.sin(i)end
else p={h-go-1,m-ex,h,m-ex-b,h+go+1,m-ex}end
for C=1,M(4,a7(go/2))do local i=C/(a7(go/2)+1);local c=b0=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+go*i;p[#p+1]=m-ex+1;p[#p+1]=h+go*i;p[#p+1]=m-ex-b*c;p[#p+1]=h+go*i;p[#p+1]=m-ex+1 end
af(p)local A={}if b0=='dome'then for C=0,8 do local i=math.pi*(1-C/8);A[#A+1]=h+go*math.cos(i);A[#A+1]=m-ex-b*math.sin(i)end else A={h-go-1,m-ex,h,m-ex-b,h+go+1,m-ex}end
dQ(A)else
xW(h,m-ex,go,0,2*math.pi,2*j);af(f);dQ(f);f={}end
if(rr or 2)>0 and n>=2 then
local p,cr={},false
local i=n*0.25
while i<n do
local c=i/n
local bu=(1-c*c)^0.5*g
local a_,az,dp,dq=h+i,m-gr+n*bu,h+go*c,m-ex+go*bu
if cr then a_,az,dp,dq=dp,dq,a_,az end
cr=not cr
p[#p+1]=a_;p[#p+1]=az;p[#p+1]=dp;p[#p+1]=dq
i=i+(rr or 2)+aq.lod
end
if#p>=4 then af(p)end
end
f={h-go,m-ex}xW(h,m-gr,n,math.pi,0,j)f[#f+1]=h+go;f[#f+1]=m-ex
af(f);dQ(f)end
zOo[11]=function(ay,w,H,b)
local h,m=_(ay,w,H)af({h,m,h,m-b,h+8,m-b+1,h+8,m-b+5,h,m-b+5,h,m-b+2,h+8,m-b+3})end
zOo[12]=function(ay,w,H,l)local h,m=_(ay,w,H)af({h,m,h,m-l,h,m-l*0.65,h-l*0.3,m-l*0.65,h+l*0.3,m-l*0.65})end
zOo[13]=function(ay,w,H,l)local h,m=_(ay,w,H)local i=l/2
local f={}for p=-1,1 do f[#f+1]=h-i+2;f[#f+1]=m+p;f[#f+1]=h+i-2;f[#f+1]=m+p end
af(f);f={}for p=-1,1 do f[#f+1]=h+p;f[#f+1]=m-i+2;f[#f+1]=h+p;f[#f+1]=m+i-2 end
af(f)f={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}af(f);dQ(f)end
zOo[14]=function(ay,w,EC)local h,m=_(ay,w,0)local g=zZz.jx9/zZz.eQ6*(EC and 1 or-1)local f={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;f[#f+1]=h+i;f[#f+1]=m+i*g-p;f[#f+1]=h+e;f[#f+1]=m+e*g-p end
af(f)af({h-3,m-3*g-4,h-2,m-2*g-6,h+2,m+2*g-6,h+3,m+3*g-4})dQ({h-5,m-5*g-4,h+5,m+5*g-4,h+5,m+5*g,h-5,m-5*g})end
end
do
local CN,Ea,FB,FI,HE,M,N,_,a,aF,aq,bj,by,bz,cA,ct,cx,dh,dl,e3,eN,fI,fR,fo,fp,gL,gR,hD,iR,ii,ir,j5,jg,jt,kb,lB,mO,mj,ns,oD,pr,qJ,qK,qP,tS,tj,y,zZz=Sim.coldEnv[2835]()
zOo[15]=function(ay,w,r,v,b,n,tT,vp)iR(ay,w,ay+r,w+v,b,n,tT);dh(ay,w,ay+r,w+v,0,b,{nl=vp or 2,wh=4})end
zOo[16]=function(bf,b7,aT,bg,b,FW,vp,r)jt(bf,b7,aT,bg,b);dh(bf,b7,aT,bg,0,b,{nl=vp,fl=FW,w=r or 2})end
zOo[17]=function(bf,aT,w,H)local c={}for g=0,6 do local ay=bf+(aT-bf)*g/6;for B,r in ipairs(g%2==0 and{ay,w,H,ay,w+0.1,H-4}or{ay,w+0.1,H-4,ay,w,H})do c[#c+1]=r end end
for B,r in ipairs({aT,w+0.1,H-4,bf,w+0.1,H-4,bf,w,H,aT,w,H})do c[#c+1]=r end
aF(c);fR({bf,w,H,aT,w,H,aT,w+0.1,H-4,bf,w+0.1,H-4})
end
zOo[18]=function(ay,w,b)local h,m=_(ay,w,0)local c={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-b;if p%2==1 then i,e=e,i end;c[#c+1]=h+p;c[#c+1]=i;c[#c+1]=h+p;c[#c+1]=e end
aq.path(c)end
zOo[19]=function()local i,e={_(0.1,0.9,4)},{_(0.9,0.9,20)}for p=0,1 do aq.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={_(0.1,0.9,22)},{_(0.9,0.9,2)};aq.path({o[1],o[2]-p,v[1],v[2]-p})end
end
zOo[20]=function(l)by(0.86,0.86,13);by(0.62,0.92,12)aq.flag(0.5,0.4,24,14);gR(0.14,0.2,0.86,0.58,17,8);pr(0.5,0.58,7);dh(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
zOo[21]=function()aq.car(0.5,0.88,true);aq.flag(0.36,0.36,24,13)jt(0.16,0.18,0.76,0.66,22);pr(0.46,0.66,8)dh(0.16,0.18,0.76,0.66,18,22,{dark=1});dh(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
zOo[22]=function()for B,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do iR(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);aF({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});aF({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});e3(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
zOo[23]=function(l)by(0.86,0.86,14);by(0.9,0.5,13)if l%2==0 then aq.cross(0.3,0.66,56,11);fo(0.3,0.66,8,8,34,46,'dome')else aq.cross(0.3,0.66,66,10);gR(0.2,0.56,0.4,0.76,38,28,2)end
dh(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});iR(0.34,0.2,0.7,0.72,17,14,'v',3);dh(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
zOo[24]=function(l,Ja)local P={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,o in ipairs(P)do if not(Ja and(g+l)%2==0 or aq.lod>0 and g%3==2)then by(o[1],o[2],15+(l*7+g*5)%7,(l+g*3)%5<3)end end
return 26
end
zOo[25]=function(l)local function sZ(bf,b7,aT,bg,j,rr)local c,A={bf,b7,0},{}for g=0,j do local p=g/j;local H=g%2==0 and 15-(l+g)%3*3 or 5+(l+g)%4*2;for B,r in ipairs({bf+(aT-bf)*p,b7+(bg-b7)*p,H})do c[#c+1]=r end end
for B,r in ipairs({aT,bg,0,bf,b7,0})do c[#c+1]=r end
aF(c)if rr then local i,e,o,v={_(bf,b7,0)},{_(aT,bg,0)},{_(aT,bg,8)},{_(bf,b7,8)};aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fR(c)end
for g=0,3 do local h,m=_(0.2+g*0.2,0.84+(g%2)*0.06,0);aq.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
sZ(0.2,0.66,0.72,0.66,4);sZ(0.72,0.66,0.72,0.2,3,true)aF({0.3,0.3,0,0.6,0.5,16});sZ(0.2,0.2,0.2,0.62,3);sZ(0.2,0.2,0.72,0.2,4)return 24
end
zOo[26]=function(l)for g=0,3 do local h,m=_(0.25+(g*37+l*13)%50/100,0.25+(g*23+l*29)%55/100,0);aq.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
zOo[27]=function(l,B,B,B,w)if w==2 then
iR(0.08,0.3,0.92,0.6,9,7,'u',6);dh(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});aF({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif w==3 then e3(0.16,0.24,0.8,0.6,20,2,5);dh(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});by(0.3,0.84,12);by(0.7,0.86,11);return 26
elseif w==4 then
iR(0.2,0.22,0.74,0.62,20,10,'v');dh(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})aF({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});by(0.88,0.8,11);return 32 end
for g=2,0,-1 do eN(0.12+g*0.25,0.22,0.23,0.4,16,10,'v',2)end;by(0.36,0.84,10);by(0.74,0.86,11);return 30
end
zOo[28]=function(l,B,B,B,w)if w==2 then e3(0.14,0.2,0.84,0.5,34,4,8);dh(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});fo(0.3,0.3,2,2,34,42);fo(0.7,0.3,2,2,34,42);by(0.5,0.8,13);return 44
elseif w==3 then
e3(0.12,0.14,0.4,0.86,30,4,3);e3(0.4,0.14,0.88,0.4,30,4,6);by(0.66,0.66,14);by(0.8,0.84,11);return 34
elseif w==4 then
iR(0.16,0.22,0.82,0.52,30,9,'u',5);dh(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});by(0.3,0.8,12);return 42 end
e3(0.14,0.2,0.84,0.5,32,4,8);by(0.3,0.76,13);by(0.62,0.8,14);return 36
end
zOo[29]=function(l)tS(0.2,0.62,0.62,10);gR(0.16,0.2,0.7,0.6,14,9);dh(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=_(0.8,0.8,0);aq.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});by(0.86,0.36,13);return 26 end
zOo[30]=function(l)aq.redcross(0.44,0.42,22,8);gR(0.2,0.24,0.68,0.6,14,8);dh(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});by(0.86,0.6,13);by(0.3,0.88,11);return 32 end
zOo[31]=function(c,v,l)local o=bz.raw(c.cells[v])if o=='f'or o=='H'then if l%3>0 then return lB(l,l%2==0)end
elseif o=='a'then if l%3==0 then return fp(l)end
elseif l%5==0 then return lB(l,true)end
return CN(l)end
zOo[32]=function(c,v,j)local l=bj(a.st.seed,c.id*43+j,841)%1000
local g,f=y.at(c,j)if not g then return FI(c,v,l)end
local cp=y.stageOf(f)
if cp==1 then return gL()end
if y.condOf(f)==0 then return oD(l)end
if cp==2 then fI()end
local x=ct[g.id]return x and x(l,a.year(),1,cp==2,g.v)or 20
end
zOo[33]=function(c,v,ks,e4,aR,as)if not ks then aq.begin(0,j5,479,ns,hD,jg,qJ,qK)end
e4=e4 or{}local dG=c.cells[v]local oX,s4=false,false
for p=1,6 do
local cb=bz.side(dG,p)if cb and(bz.land(cb)=='w'or bz.river(dG,cb))then oX=true end
if cb and bz.land(cb)=='f'then s4=true end
end
local function bt(k,C)local h,m=qJ+(k-C)*hD,qK+(k+C+1)*jg
if h>-hD and h<480+hD and m>j5-jg and m<ns+jg+30 then
aq.at(k,C)if k>=0 and k<dl and C>=0 and C<dl then
local j=(v-1)*dl*dl+C*dl+k+1
e4[C*dl+k+1]=FB(c,v,j)or 10
aF({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(aq.lod>1 and(k+C)%2==0)then HE(c,v,k,C,oX,s4)end
if ks then aq.play(ks,qP)end
end
end
local function g2()aq.at(0,0)for g=0,3 do aq.car(0.6+(c.id*7+g*31)%50/10,({3,1,5,2})[g+1],true)end
for B,i in ipairs({2.96,3.04})do aF({i,6,0,i,11,0});aF({i,0,0,i,-6,0});aF({6,i,0,11,i,0});aF({0,i,0,-6,i,0})end
if ks then aq.play(ks,qP)end
end
if ks then
if aR==mj then
ks:rect(0,0,480,qP+1,{fill=true,color=0})g2()end
for O=aR,as do for k=M(11,O+5),N(-5,O-11),-1 do bt(k,O-k)end end
return e4
end
for O=tj,mj,-1 do for k=N(-5,O-11),M(11,O+5)do bt(k,O-k)end end
g2()return aq.tidy(),e4
end
zOo[34]=function(c,v,L)local I=a.Map
local eg=I and I.board()if not eg then zZz.jC0=nil;return end
if not(zZz.jC0 and zZz.jC0[1]==L and zZz.jC0[2]==eg)then zZz.jC0={L,eg,{},mj}end
local e4,aR=zZz.jC0[3],zZz.jC0[4]local as=aR==mj and 1 or M(tj,aR+2)local W=I.paint(function(t)aq.lod=0
aq.canvas(hD,jg,qJ,qK-j5)aq.record(true)kb(c,v,t,e4,aR,as)end)aq.record()if not W then zZz.jC0=nil;return end
zZz.jC0[4]=as+1
if as<tj then return false end
zZz.jC0=nil
for j=1,36 do e4[j]=(e4[j]or 10)//1 end
return{key=L,img=eg,tall=e4}end
zOo[35]=function(c,v)local L=ir(c,v)if not cx.stale(c,v)then return true end
if not(zZz.l51 and zZz.l51[1]==L)then
cx.cache,zZz.l51=nil,nil
local o=ii(c,v,L)
if o==false then return end
cx.cache=o or mO(c,v,L)if cx.cache then return true end
zZz.l51={L,coroutine.create(function()local F,e4
for GM=0,3 do aq.lod=GM;F,e4=kb(c,v);if#F<=800 then break end end
aq.lod=0
aq.out={}for j=1,36 do e4[j]=(e4[j]or 10)//1 end
return{key=L,out=F,tall=e4}end)}return
end
local pk=zZz.l51[2]aq.co=pk
for B=1,Ea do
local W,o=coroutine.resume(pk)if not W then zZz.l51=nil;aq.lod=0;error(o,0)end
if o then
zZz.l51=nil
cA(c,v,o)cx.cache=o
return true
end
end
end
end
do
local AE,AZ,Ai,Aw,FA,FC,G,Gn,I,Jh,K,M,N,V,Y,Z,a,a7,aC,aU,aW,aY,bU,b_,bj,by,bz,ck,dA,eJ,eh,fg,gg,h0,iC,iE,iF,iG,ia,ib,ir,iy,jY,jZ,kK,kn,l8,lC,lU,lW,le,lm,m3,m_,mu,o3,o6,oS,p4,p8,pH,pv,qQ,qc,ra,sc,ss,sy,uq,v5,wA,w_,wi,wj,y,y6,yS,yT,zG,zH,za,zZz=Sim.coldEnv[2836]()
zOo[36]=function(h,m,b,p6)local ao={}if p6 then AE(ao,h,m,b/15)else za(ao,h,m,b)end
b_(ao)end
zOo[37]=function(k,h,m,n,nn,wI,dP)local function C(g,j)return bj(7,k,930+g+n)%j end
local ao={h-nn,m+n}for g=3,1,-1 do ao[#ao+1]=h-aW(nn*g/4)+C(g,5)-2;ao[#ao+1]=m+aW(n*g/4)-C(g+4,4)end
ao[#ao+1]=h;ao[#ao+1]=m
local function hL(bu)return h+(bu-m)*wI/n end
for g=1,4 do
local bu=m+aW(n*g/4)-(g<4 and C(g+8,4)or 0)local qG=aW(hL(bu))+(g<4 and C(g+12,4)-1 or 0)if dP and qG>dP(bu)then break end
ao[#ao+1]=qG;ao[#ao+1]=bu
end
for g=#ao-3,9,-2 do
ao[#ao+1],ao[#ao+2]=ao[g],ao[g+1]end
local cr=false
local hs=h
for g=0,n-5,3 do
if g%9==6 then hs=hs-2 elseif g>0 then hs=hs+(g%2==0 and 1 or 2)end
hs=N(h-2,M(hs,hL(m+g)-1))local dn=g<n*0.35 and n*0.62 or(n-g)*(0.55+C(g,5)/10)local eB,bT=hs,m+g
while bT-m-g<dn and bT<m+n and not(dP and eB+wI/n*2>dP(bT+2))do bT=bT+2;eB=eB+wI/n*1.7 end
local i,e,o,v=hs,m+g,eB,bT
if cr then i,e,o,v=o,v,i,e end
cr=not cr
local j=#ao
ao[j+1],ao[j+2],ao[j+3],ao[j+4]=aW(i),aW(e),aW(o),aW(v)end
if#ao>qQ*2 then for g=#ao,qQ*2+1,-1 do ao[g]=nil end end
b_(ao)if n>26 then
local dE,dJ=h-aW(nn*0.45),m+aW(n*0.55)
b_({h-3,m+aW(n*0.2),h-5,m+aW(n*0.38),dE+3,dJ-2,dE+2,dJ+aW(n*0.2),dE-3,m+aW(n*0.9),dE+2,dJ+aW(n*0.2),dE+5,m+aW(n*0.86),dE+3,dJ-2})end
end
zOo[38]=function(h,m,r,b)local ao={}for g=0,8 do
local c=g/8
ao[#ao+1]=h-r+aW(2*r*c);ao[#ao+1]=m-aW(b*math.sin(3.14*c)*(1.12-0.24*c))end
for g=7,3,-1 do
local c=g/8
local bo,bC=h-r+2*r*c,m-b*math.sin(3.14*c)*(1.12-0.24*c)local J=b*(0.25+0.09*(g%3)+0.05*g)
local j=#ao
ao[j+1],ao[j+2],ao[j+3],ao[j+4],ao[j+5],ao[j+6]=aW(bo),aW(bC),aW(bo+3),aW(bC+J),aW(bo),aW(bC)end
b_(ao)end
zOo[39]=function(h,m,r,b,n,gK)
zZz.ge0=zZz.ge0+1;aU.cut(h,m-b,r,b)local ao,cr={},false
for g=0,n do
local jy=aW(g*0.8)local i,e=h-2+jy,h+r+1-jy
if cr then i,e=e,i end
cr=not cr
local j=#ao
ao[j+1],ao[j+2],ao[j+3],ao[j+4]=i,m-b-g,e,m-b-g
end
b_(ao)local s7=m-a7(b*0.55)b_({h,m-b,h,m,h+r-1,m,h+r-1,m-b})
for g=1,gK or 1 do eh(h+aW(r*g/((gK or 1)+1))-1,s7-1,2,3)end
end
zOo[40]=function(h,m)local ga=h%4-2
return{h-5,m-3,h-2,m+2,h-2+ga,m-5,h,m+2,h+2+ga,m-4,h+2,m+2,h+5,m-3}end
zOo[41]=function(x,w,h,m)if x=='b'then le(w,h-20,m-30,20,13,13);le(w,h+21,m+4,19,13,13)
elseif x==0 then
local jD,de=h+18,m-8
le(w,h-9,m-38,48,24,25,function(bu)return bu<de and 999 or jD-(bu-de)*15/30 end)le(w,jD,de,30,15,17)elseif x==1 then
local jD,de=h-14,m-14
le(w,jD,de,36,20,20)le(w,h+14,m-34,30,13,18)b_({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})
else
le(w,h,m-40,34,18,20)le(w,h-19,m-2,26,15,14);le(w,h+18,m,25,14,15)end
end
zOo[42]=function(x,h,m)local function sh(dc,dx,r,b,pq,bR)local ao,cr={},false
local function p(ay,w)return aW(h+dc+ay+w*0.45),aW(m+dx+w-ay*0.22)end
local function f(ay,w)local i,e=p(ay,w);ao[#ao+1]=i;ao[#ao+1]=e end
f(0,0);f(r,0);f(r,b);f(0,b);f(0,0)for g=bR,(pq and r or b)-1,bR do
local i,e=pq and g or 0,pq and 0 or g
local o,v=pq and g or r,pq and b or g
if cr then i,e,o,v=o,v,i,e end
cr=not cr
f(i,e);f(o,v)
end
b_(ao)end
sh(-34,-12,26,17,x,4);sh(-4,-20,30,18,not x,3);sh(-24,10,22,17,not x,99);sh(3,3,25,18,x,5)end
zOo[43]=function(k,h,m,mA)local qE=K(k)local function n(g,j)return fg(k,900+g,j)-1 end
if qE==0 then
local i,e=n(1,24)-12,n(2,16)-8
V(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});V(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})if fg(k,71,30)==1 then
V(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})V(h,m-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif qE then
for g=-2,2 do local J=24-math.abs(g)*5+n(g+5,6);V(h+n(g+9,8)-4,m+g*8,{-J,0,J,0})end
if Gn(k)then V(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local lm,j9=G(k),aC(k)local pl=dA(k)==1
if mA then
if lm==3 then local w=fg(k,899,4);ir('mb'..w,h,m,qc,'b',w,h,m)elseif j9==1 then
oS({{h-27,m-8,14,not pl and n(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not pl and n(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})elseif lm==2 then kn(h-18,m-12,13,9);kn(h+18,m+20,13,8)
elseif j9==2 then V(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});V(h,m,{10,22,26,13,30,16,14,25,10,22})elseif j9==3 then oS({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if lm==3 then
local x,w=n(3,3),fg(k,899,4)ir('m'..x..w,h,m,qc,x,w,h,m)
if j9==1 then oS({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif j9==1 then
local P={}local bP=lm==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if lm==2 then kn(h-12,m-20,18,12);kn(h+17,m-16,15,10)end
for p,sA in ipairs(bP)do
for g=1,sA[2]do
local sU=h+(g-(sA[2]+1)/2)*sA[3]+(p%2==0 and 4 or-4)+n(p*7+g,5)-2
P[#P+1]={aW(sU),m+sA[1]+n(p*5+g,5)-2,13+n(p*3+g,4),not pl and n(p*11+g,4)==0}end
end
oS(P)elseif lm==2 then
kn(h+4,m-12,22,13);kn(h-16,m+8,19,12)
kn(h+18,m+12,18,11)if j9==3 then oS({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif j9==2 then V(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif j9==2 then
local x=n(4,2)==0
ir(x and'p1'or'p2',h,m,lW,x,h,m)if n(5,3)==0 then ir('farm',h-18,m+20,y6,h-18,m+20)else oS({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif j9==3 then
pH(h-24+n(0,7)-3,m-10+n(6,6)-3)pH(h+24+n(2,7)-3,m-6+n(8,6)-3)pH(h+15+n(4,7)-3,m+18+n(10,6)-3)pH(h+4+n(1,7)-3,m-20+n(7,6)-3)pH(h-10+n(3,7)-3,m+12+n(9,6)-3)if n(8,3)>0 then
by(h-18,m+26,13,true)by(h+3,m+2,14,true)
end
elseif j9==4 then
for g=0,2 do
local bZ,b4=h+({-8,8,-10})[g+1],m+({-16,2,20})[g+1]V(bZ,b4,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for g=0,3 do
local bZ,b4,l=h+({-18,12,-6,22})[g+1],m+({-6,-14,20,14})[g+1],1+n(g+3,2)*0.3
local ao={}for B,w in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ao[#ao+1]=aW(w*l)end
V(bZ,b4,ao)end
end
end
zOo[44]=function(P,h,m,aI)local F={}if aI then
for g=1,#P do local i,e=P[g][1],P[g][2];F[g]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function EQ(f,p)local ao={}for g=0,4 do
local c=g/4
ao[g+1]={(1-c)^2*f[1]+2*c*(1-c)*h+c*c*p[1],(1-c)^2*f[2]+2*c*(1-c)*m+c*c*p[2]}end
return ao
end
if#P==1 then return{{P[1],{h,m}}}end
F[1]=EQ(P[1],P[2])local cu=F[1][3]
for g=3,#P do F[g-1]={P[g],cu}end
return F
end
zOo[45]=function(ao)local F,bp={aW(ao[1]),aW(ao[2])},3
for g=1,#ao-3,2 do
local ce,cf,bZ,b4=ao[g],ao[g+1],ao[g+2]-ao[g],ao[g+3]-ao[g+1]local dn=(bZ*bZ+b4*b4)^0.5
while bp<dn do
local i,e=ce+bZ*bp/dn,cf+b4*bp/dn
local eT,cZ=-b4*3/dn,bZ*3/dn
local j=#F
F[j+1],F[j+2]=aW(i),aW(e)F[j+3],F[j+4]=aW(i+eT),aW(e+cZ)F[j+5],F[j+6]=aW(i-eT),aW(e-cZ)F[j+7],F[j+8]=aW(i),aW(e)if#F>(qQ-4)*2 then b_(F);F={aW(i),aW(e)}end
bp=bp+6
end
bp=bp-dn
end
F[#F+1],F[#F+2]=aW(ao[#ao-1]),aW(ao[#ao])b_(F)end
zOo[46]=function(cX,fJ,f3)
local m8,bH,aF=l8(),l8(),l8()local qe,qd,ht=p4(),p4(),{}local bx,mA={},{}local es=bz.net()local function as(c_)return function(i,e,o,v)h0(c_,i,e,o,v)end end
local fj=zZz.en8 or zZz.e99==w_
local a2,a_=zZz.fG4+(fj and 0 or 26),zZz.fG4+(fj and 480 or 453)
zZz.dr14={}if zZz.en8 then
for e=N(0,(zZz.gt5-112)//69),M(bz.h-1,(zZz.hb3+112)//69)do
for i=N(0,(zZz.fG4-152)//80),M(bz.w-1,(zZz.ha6+112)//80+1)do
local h,m=i*80+e%2*40,e*69
if h>=zZz.fG4-112 and h<=zZz.ha6+112 and m>=zZz.gt5-112 and m<=zZz.hb3+112 then
zZz.dr14[#zZz.dr14+1]={h,m,bz.idx(i,e),h<zZz.fG4-52 or h>zZz.ha6+52 or m<zZz.gt5-52 or m>zZz.hb3+52}
end
end
end
else
for k=1,bz.w*bz.h do
local h,m=zH(k)local ay,w=h-zZz.fG4,m-zZz.gt5+eJ
if ay>=0 and ay<(fj and 481 or 480)and w>=107 and w<=(fj and 600 or 530)then zZz.dr14[#zZz.dr14+1]={h,m,k}end
end
end
if Z.sides~=a.st then zZz.jN15,Z.sides={},a.st end
if Z.ways~=es then zZz.kH16,Z.ways={},es end
for g=1,#zZz.dr14 do
local h,m,k,bm=zZz.dr14[g][1],zZz.dr14[g][2],zZz.dr14[g][3],zZz.dr14[g][4]local dU=zZz.jN15[k]or v5(k)if bm then dU=dU&63 end
if dU~=0 then
for v=1,6 do
local BL,m8,lY=dU>>v-1&1==1,dU>>v+5&1==1,dU>>v+11&1==1
local C=(BL or m8 or lY)and bU(k,v)
local L=C and pv(k,C)if L and not bx[L]then
bx[L]=true
local u=v%6+1
local a_,az,dp,dq=h+iE[v],m+iF[v],h+iE[u],m+iF[u]if m8 then ss(qe,a_,az,dp,dq)end
if lY and not bm then
ra(a_+(dp-a_)/5,az+(dq-az)/5,dp-(dp-a_)/5,dq-(dq-az)/5,true)
end
if BL then
ss(qd,a_,az,dp,dq)local hC,s7=h,m
if K(k)==nil then hC,s7=h+iE[v]+iE[u],m+iF[v]+iF[u]end
for p=1,2 do
local bF,bh=p==1 and a_ or dp,p==1 and az or dq
local iY=(bF+2048)*8192+bh+2048
local l=ht[iY]or{0,0,bF,bh};ht[iY]=l
l[1],l[2]=l[1]+(hC-bF)/46,l[2]+(s7-bh)/46
end
ht[#ht+1]={a_,az,dp,dq}end
end
end
end
local jV=bm and 0 or zZz.kH16[k]or wA(k,es)if jV~=0 then
local im,sx={},{}for v=1,6 do
if jV>>v-1&65~=0 then
local u=v%6+1
local V={h+(iE[v]+iE[u])/2,m+(iF[v]+iF[u])/2}if jV>>v-1&1==1 then im[#im+1]=V;mA[k]=true end
if jV>>v+5&1==1 then sx[#sx+1]=V end
end
end
local aI=bz.owner(k)if#im>0 and I.on[2]then
for B,f in ipairs(zG(im,h,m,aI))do
AZ(bH,m_(f,2.5));AZ(bH,m_(f,-2.5))end
end
if#sx>0 and I.on[3]then
for B,f in ipairs(zG(sx,h,m,aI))do
Jh(m_(f,8))
end
end
end
end
lU(bH)bH,bx,qe.id,qd.id=nil,nil,nil,nil
if not zZz.en8 and qe.n+qd.n>24 then a.collect()end
sy(qe,function(i,e,o,v)h0(m8,i-1,e-1,o-1,v-1);h0(m8,i+1,e+1,o+1,v+1)end,3)sy(qd,function(i,e,o,v)h0(aF,i,e,o,v);h0(aF,i,e+1,o,v+1)end,2.5)
lU(aF);lU(m8)aF,m8,qe,qd=nil,nil,nil,nil
if not zZz.en8 and#ht>0 then a.collect()end
for p=5,15,5 do
if#ht==0 then break end
local n,jf=p4(),l8()for B,l in ipairs(ht)do
local i,e=ht[(l[1]+2048)*8192+l[2]+2048],ht[(l[3]+2048)*8192+l[4]+2048]
local zW,mQ=N(0.3,(i[1]^2+i[2]^2)^0.5),N(0.3,(e[1]^2+e[2]^2)^0.5)ss(n,i[3]+i[1]/zW*p,i[4]+i[2]/zW*p,e[3]+e[1]/mQ*p,e[4]+e[2]/mQ*p)end
sy(n,p==15 and function(i,e,o,v)if a7(i+e)%3>0 then h0(jf,i,e,o,v)end end or as(jf),1)lU(jf)
end
ht=nil
if not zZz.en8 then a.collect()end
local hJ={}local ga=0
while ga<2 and not zZz.en8 do
local bY=0
for g=1,#zZz.dr14 do
local h,k=zZz.dr14[g][1],zZz.dr14[g][3]local z=bz.owner(k)if z and h>=a2 and h<=a_ then bY=bY+wi(hJ,wj(a.st.towns[z],k,ga,fJ))[2]end
end
if zZz.ge0+bY<=zZz.e99-40 then break end
ga=ga+1
end
local eQ,jx,ig
for g=1,#zZz.dr14 do
local h,m,k=zZz.dr14[g][1],zZz.dr14[g][2],zZz.dr14[g][3]local z=bz.owner(k)if z and(zZz.en8 and not zZz.dr14[g][4]or not zZz.en8 and h>=a2 and h<=a_)then FC(h,m,hJ,wj(a.st.towns[z],k,ga,fJ))end
if k==fJ then eQ,jx,ig=h,m,z end
if f3 then
for v=1,3 do
local C=bU(k,v)if C and f3[pv(k,C)]then
local ni,nj=iE[v]+iE[v%6+1],iF[v]+iF[v%6+1]for b=0,3 do
local bF,bh=aW(h+ni*b/4),aW(m+nj*b/4)if bF>zZz.fG4+3 and bF<zZz.ha6-3 and bh>zZz.gt5+3 and bh<zZz.hb3-3 then eh(bF-2,bh-2,5,5)end
end
end
end
end
end
hJ=nil
zZz.ly13={}local j=#zZz.dr14
local zT=1
if not zZz.en8 then for B,p in ipairs({17,19,23})do if j%p~=0 then zT=p;break end end end
local dQ=a.memKB()for A=1,j do
if zZz.ge0>=zZz.e99 and not zZz.en8 then break end
if A%4==0 and a.memKB()>dQ+96 then a.collect();dQ=a.memKB()end
local o=zZz.dr14[(A*zT)%j+1]local h,m,k=o[1],o[2],o[3]if not o[4]and(fj or h-zZz.fG4>=34 and h-zZz.fG4<=445)and not bz.owner(k)and(I.on[4]or K(k)~=nil)then
FA(k,h,m,mA[k])end
end
zZz.ly13=nil
if zZz.en8 then return end
local ay,w=zZz.eF7[1],zZz.eF7[2]iy()for g=1,#zZz.dr14 do local o=zZz.dr14[g];o[1],o[2]=o[1]+ay,o[2]+w end
a2,a_=a2+ay,a_+ay
if eQ then eQ,jx=eQ+ay,jx+w end
if eQ and eQ>16 and eQ<463 then Ai(eQ,jx-(ig and 16 or 0))end
for g=1,#zZz.dr14 do
local h,m,k=zZz.dr14[g][1],zZz.dr14[g][2],zZz.dr14[g][3]local z=bz.owner(k)if I.on[1]and z and a.st.towns[z].cells[1]==k and m>=107 and m<=530 and h>=a2 and h<=a_ then
local ab=y.name(a.st.towns[z])local r=M(150,a.U.width(ab,17)+14)local a0=m+18;local bd=Y(h-r//2,6,(a0>298 and 416 or 474)-r)aU.cut(bd-1,a0-1,r+2,26);aU.box(bd,a0,r,24);aU.box(bd+1,a0+1,r-2,22)aY(bd+7,a0+2,ab,17)end
end
end
zOo[47]=function(cX)
local ec=bz.w*bz.h
for j=1,ec do
if zZz.ge0>=zZz.e99 and not zZz.en8 then break end
local k=(j*37)%ec+1
if I.on[4]and K(k)==nil and not bz.owner(k)then
local h,m=cX(k)if G(k)==3 then b_({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aC(k)==1 then
if k%2==0 then b_({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(k)==2 then if k%2==0 then b_({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
end
zOo[48]=function(fJ,f3,a4)local dE,dJ=460/bz.w,452/bz.h
local bH,m6=l8(),l8()local mc,kE=p4(),p4()local es=bz.net()if Z.sides~=a.st then zZz.jN15,Z.sides={},a.st end
if Z.ways~=es then zZz.kH16,Z.ways={},es end
local eB,bT={},{}for v=1,6 do eB[v],bT[v]=iE[v]*dE/80,iF[v]*dJ/69 end
local function cX(k)local h,m=p8(k,dE,dJ)return aW(h),aW(m)end
if a4==4 then return lm(cX)end
for k=1,bz.w*bz.h do
local h,m=p8(k,dE,dJ)
local dU,jV=zZz.jN15[k]or v5(k),zZz.kH16[k]or wA(k,es)if dU&29127~=0 or jV&455~=0 then for v=1,3 do
local u,l,w=v+1,dU>>v-1,jV>>v-1
if a4==3 and l&65==64 or a4~=3 and l&(a4==1 and 4096 or a4==2 and 1 or 4161)~=0 then
local a_,az,dp,dq=h+eB[v],m+bT[v],h+eB[u],m+bT[u]
if a4~=1 and l&65~=0 then ss(l&1==1 and mc or kE,a_,az,dp,dq)end
if(a4 or 1)==1 and l&4096~=0 then ra(a_+(dp-a_)/4,az+(dq-az)/4,dp-(dp-a_)/4,dq-(dq-az)/4,false)end
end
if(a4 or 1)==1 and w&65~=0 then
local i5,hX=h+eB[v]+eB[u],m+bT[v]+bT[u]if I.on[2]and w&1==1 then
h0(bH,h,m,i5,hX)h0(bH,h,m,h,m+1);h0(bH,h,m+1,i5,hX+1)end
if I.on[3]and w&64~=0 then
h0(m6,h+2,m+3,i5+2,hX+3)local jD,de=(h+i5)/2+2,(m+hX)/2+3
h0(m6,jD,de,jD-(hX-m)*0.2,de+(i5-h)*0.2)end
end
end end
if(a4 or 1)==1 and K(k)==1 then b_({aW(h-dE/3),aW(m),aW(h+dE/3),aW(m)})end
end
lU(bH);lU(m6)bH,m6,mc.id,kE.id=nil,nil,nil,nil
if not zZz.en8 then a.collect()end
local function CO(ma,Fw)local c_=l8()sy(ma,function(i,e,o,v)h0(c_,i,e,o,v)if Fw then h0(c_,i,e+1,o,v+1)end
if#c_.pos>=240 then
lU(c_);c_=l8()if not zZz.en8 then a.collect()end
end
end,1,3)lU(c_)end
CO(mc,true)mc=nil
if not zZz.en8 then a.collect()end
CO(kE,false)kE=nil
if a4==2 or a4==3 then return end
if not zZz.en8 then a.collect()end
for z,c in ipairs(a.st.towns)do
local h,m=cX(c.cells[1])local bM=y.pop(c)local bv=bM>=1200
eh(h-(bv and 3 or 2),m-(bv and 3 or 2),bv and 7 or 5,bv and 7 or 5)if z==1 then zZz.ge0=zZz.ge0+1;aU.box(h-6,m-6,13,13)end
end
for k=1,bz.w*bz.h do
local h,m=cX(k)if f3 then for v=1,3 do local C=bU(k,v);if C and f3[pv(k,C)]then eh(h-1,m-1,4,4)end end end
end
for e=1,bz.h-1,2 do
local ao={}for i=0,bz.w do
local k=i<bz.w and bz.idx(i,e)if k and K(k)==0 then
local h,m=p8(k,dE,dJ)local j=#ao
ao[j+1],ao[j+2],ao[j+3],ao[j+4]=aW(h-dE*0.25),aW(m+1),aW(h+dE*0.25),aW(m-1)else b_(ao);ao={}end
end
end
if a4==1 then return end
lm(cX)if zZz.en8 then return end
if fJ then local h,m=cX(fJ);Ai(h,m)end
for z,c in ipairs(a.st.towns)do
if I.on[1]and(y.pop(c)>=1200 or c.cells[1]==fJ or I.shot and c.cells[1]==I.shot.from)then
local h,m=cX(c.cells[1])
local ab=y.name(c)local r=a.U.width(ab,14)+6
local bd,a0=Y(h-r//2,2,478-r),M(m+8,gg-16)aU.cut(bd,a0,r,17);aY(bd+3,a0,ab,14)end
end
end
zOo[49]=function(g,h,m)
local r,b=g:match('(%d+)_(%d+)');Aw(h,m,math.tointeger(tonumber(r)),math.tointeger(tonumber(b)))end
zOo[50]=function(g,h,m)
local x=g:sub(1,1);qc(math.tointeger(tonumber(x))or x,math.tointeger(tonumber(g:sub(2))),h,m)end
zOo[51]=function(a2,a9,a_,az)if not zZz.lv10 then return end
if not zZz.b821 then
zZz.b821={}for j,p in ipairs(o6)do for g,w in ipairs(p[6])do zZz.b821[p[5]:format(w)]=j*64+g end end
end
local P,xY={},{}local function dK(ab)if not xY[ab]and not zZz.qq12[ab]and zZz.b821[ab]then xY[ab]=true;P[#P+1]=ab end end
if not next(zZz.qq12)then
for ab,V in pairs(zZz.b821)do if V<6*64 then P[#P+1]=ab end end
table.sort(P)end
local es=bz.net()for e=N(0,(a9-52)//69),M(bz.h-1,(az+52)//69+1)do
for i=N(0,(a2-92)//80),M(bz.w-1,(a_+52)//80+1)do
local k=bz.idx(i,e)local z=bz.owner(k)if z then dK('t_'..wj(a.st.towns[z],k,0))elseif K(k)==nil and G(k)==3 then
dK('m'..((zZz.kH16[k]or wA(k,es))&63~=0 and'b'or fg(k,903,3)-1)..fg(k,899,4))
end
end
end
if#P==0 then return end
for J,eg in ipairs({zZz.lv10,zZz.d619.img})do
local a4={}for B,ab in ipairs(P)do if o6[zZz.b821[ab]//64].layer==J then a4[#a4+1]=ab end end
if#a4>0 then
zZz.so11=true
local W,a3=pcall(sc,eg,function(t)for B,ab in ipairs(a4)do
local j,g=zZz.b821[ab]//64,zZz.b821[ab]%64
local p=o6[j]local h,m=p.at[g]%1024,p.at[g]//1024
iy(h,m,h+p[1]-1,m+p[2]-1,o3,t)p[7](p[6][g],h+p[3],m+p[4])end
end)zZz.so11=false
if not W then error(a3,0)end
for B,ab in ipairs(a4)do
local p=o6[zZz.b821[ab]//64]
local V=p.at[zZz.b821[ab]%64]local h,m=V%1024,V//1024
zZz.qq12[ab]={h,m,p[1],p[2],p[3],p[4],{src={x=h,y=m,w=p[1],h=p[2]}},eg}end
end
end
end
zOo[52]=function(a2,a9,a_,az)local f9=a2//jZ
if a_//jZ>f9 then
ck(a2,a9,f9*jZ+jZ-1,az)return ck(f9*jZ+jZ,a9,a_,az)end
if Z.ways~=bz.net()then zZz.kH16,Z.ways={},bz.net()end
zZz.co1=a.st.seed
m3(iG+a2*kK,mu+a9*jY,iG+(a_+1)*kK-1,mu+(az+1)*jY-1)
sc(zZz.fC20[f9%2+1],function(t)local P={}for C=a9//ia,az//ia do P[#P+1]=-iG-jZ*kK*f9;P[#P+1]=-mu-ia*jY*C end
iy(iG+a2*kK,mu+a9*jY,iG+(a_+1)*kK-1,mu+(az+1)*jY-1,P,t)aU.cut(zZz.fG4,zZz.gt5,zZz.ha6-zZz.fG4+1,zZz.hb3-zZz.gt5+1)yS()end)zZz.fC20.whole={}
for m=a9,az do for h=a2,a_ do zZz.fC20.have[m%ia*iC+h%iC+1]=m*256+h end end
end
zOo[53]=function(ec)if Z.sides~=a.st then zZz.jN15,Z.sides={},a.st end
if not zZz.d619.done then
local j,fc=0,bz.w*bz.h
for k=1,fc do
if not zZz.jN15[k]then v5(k);j=j+1;if j>=200 and not ec then return end end
end
zZz.d619.done=0
if not ec then return end
end
for a4=zZz.d619.done+1,ec and 4 or zZz.d619.done+1 do
sc(zZz.d619.img,function(t)iy(0,eJ,479,gg,{0,-eJ},t)if a4==1 then aU.cut(0,eJ,480,gg-eJ+1)end
yT(nil,nil,a4)end)zZz.d619.done=a4
end
if zZz.d619.done==4 then zZz.d619.done,zZz.d619.key=nil,zZz.fC20.key end
end
zOo[54]=function(t,bv,cX,fJ,f3)if f3 then
for k=1,bz.w*bz.h do
for v=1,3 do
local C=bU(k,v)if C and f3[pv(k,C)]then
local h,m=I.spot(k,bv,cX)if bv then t:rect(h-1,m-1,4,4,lC)
else
local ni,nj=iE[v]+iE[v%6+1],iF[v]+iF[v%6+1]for b=0,3 do
local bF,bh=aW(h+ni*b/4),aW(m+nj*b/4)if bF>3 and bF<476 and bh>eJ+3 and bh<gg-3 then t:rect(bF-2,bh-2,5,5,lC)end
end
end
end
end
end
end
if fJ then
local h,m=I.spot(fJ,bv,cX)if not bv and bz.owner(fJ)then m=m-16 end
if h>16 and h<463 and m>eJ and m<gg then uq(t,{h-14,Y(m-27,eJ,gg-29)})end
end
if not I.on[1]then return end
for B,c in ipairs(a.st.towns)do
local o=c.cells[1]local h,m=I.spot(o,bv,cX)if bv then
if y.pop(c)>=1200 or o==fJ or I.shot and o==I.shot.from then
local ab=y.name(c)
local r=a.U.width(ab,14)+6
local bd,a0=Y(h-r//2,2,478-r),M(m+8,gg-16)t:rect(bd,a0,r,17,ib);t:text(bd+3,a0,ab,{font=a.U.font(14)})end
elseif h>=0 and h<=480 and m>=107 and m<=530 then
local ab=y.name(c)local r=M(150,a.U.width(ab,17)+14)
local a0=m+18;local bd=Y(h-r//2,6,(a0>298 and 416 or 474)-r)t:rect(bd-1,a0-1,r+2,26,ib);t:rect(bd,a0,r,24);t:rect(bd+1,a0+1,r-2,22)t:text(bd+7,a0+2,ab,{font=a.U.font(17)})end
end
end
end
do
local E,I,K,a,aS,cx,d,gh,nC,s,y,zZz=Sim.coldEnv[2838]()
zOo[55]=function()local q,b=a.st,a.st.hero
local ba=E.town()I.pin=ba.cells[1]I.center=I.center or I.pin
local yk
local function hV(t)yk(t)
I.draw(t)s.hit(0,82,480,494,function(h,m)local k=I.hexAt(h,m)if not k then return end
I.sel=k
if I.big then I.big=false;I.center=k end
end)local dU={{function(h,m)I.pic(t,'flag',h,m)end,s.link('spots')},{function(h,m)I.pic(t,'layers',h,m)end,s.link('layers')},
{function(h,m)t:rect(h-10,m-1,21,3,{fill=true});t:rect(h-1,m-10,3,21,{fill=true})end,function()if I.big then I.big=false;I.center=I.sel or I.pin;return end
local z=K.owner(I.sel or I.pin)if z==ba.id then s.openWard(y.wardAt(ba,I.sel or I.pin))elseif z then a.note(d(-860))
else a.note(d(-861))end
end},{function(h,m)t:rect(h-10,m-1,21,3,{fill=true})end,function()I.big=true end},{function(h,m)I.pic(t,'aim',h,m)end,function()I.big=false;I.center=I.pin;I.sel=nil end}}
for g,e in ipairs(dU)do
local a0=327+49*(g-1)s.paper(422,a0,52,45);s.round(422,a0,51,44)e[1](448,a0+22)s.hit(422,a0,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for k=1,3 do s.fill(427+k*9,313-k*8,6,k*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function yk(t)local dS=I.sel or I.pin
local z=K.owner(dS)s.paper(0,577,480,128)gh(t,582,118)if a.said then
local cg=s.wrap(a.said,17,440)for g=1,math.min(#cg,5)do s.text(20,588+(g-1)*21,cg[g],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local c=q.towns[z]local bM=y.pop(c)I.pic(t,bM<200 and'hut'or'place',42,640)t:rect(76,592,1,98,{fill=true})s.bold(88,590,y.name(c),22)s.text(88,620,a.F(d(-862),y.class(c),bM),17)if z==ba.id then
local v=y.wardAt(c,dS)s.text(88,644,d(-863),17)s.text(88,666,a.Civic.ward(c,v),16)aS(t,316,596,146,90,d(-864),function()s.openWard(v)end,true)else
local aG=K.reach(ba.id)[z]s.text(88,644,aG and a.F(d(-865),a.span(aG))or d(-866),17)
local aY=a.Civic.ward(c,y.wardAt(c,dS))s.text(88,666,aY..(y.rail(c)and d(-867)or''),16)aS(t,316,596,146,90,d(-868),function()s.go('trip',z)end,true)end
else
local o=K.raw(dS)I.pic(t,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
t:rect(76,592,1,98,{fill=true})local aU=a.Wild
local nb=aU.found(dS)s.bold(88,590,s.clip(nb and aU.spotName(nb)or a.T(nC[o]),22,o~='s'and o~='l'and 220 or 370),22)if o~='s'and o~='l'then
s.text(88,620,s.pick(222,16,d(-869),d(-870)),16)
s.text(88,644,a.F(d(-871),aU.far(dS)*K.KM),16)aS(t,316,596,146,90,d(-872),function()aU.start(dS)end,true)return
end
s.text(88,620,d(-869),17)s.text(88,644,s.pick(384,16,d(-873),d(-874)),16)
end
end
return{{'img',0,hV}}end
zOo[56]=function()if I.shot or I.quick or not cx.quick()then return end
local c=E.town()local v=c and(zZz.qa1==c.id and c.cells[zZz.hB0]and zZz.hB0 or 1)if c and cx.stale(c,v)then return function()cx.step(c,v)end,d(-941),'spare'end
end
end
Sim.ov=zOo error('',0)
