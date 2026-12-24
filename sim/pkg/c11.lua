local zOo={}
do
local G,T,a,c9,d,s=Sim.coldEnv[2872]()
zOo[1]=function(e,c,b)local q,ac,hG=a.st,c.home,a.st.story
local bo=ac and ac.town==b.id
local a2=bo and ac.own and G.condOf(b.plots[ac.plot])local g=a.Plan.get()if hG and not hG.off and not hG.ended and a.Story.def()then
local iA,bQ=a.Story.aimText(),a.T(a.Story.def().t)if hG.id=='rebuild'and hG.ch==1 and not hG.pend then
local k=ac and ac.own and ac.town==hG.home and G.condOf(q.towns[hG.home].plots[ac.plot])or 0
bQ=d(-11329)iA=a.F(d(-11330),hG.localSh or 0,k)end
if hG.id=='rebuild'and hG.ch==1 and not hG.pend then
e[#e+1]={'b',bQ,s.link('fate'),iA}else
e[#e+1]={'b',iA and iA~=''and iA or bQ,function()s.go(hG.pend and'story'or'fate')end}end
elseif g.target>0 then
e[#e+1]={'b',d(-11331),s.link('budget'),a.money(c.cash+c.bank)..' / '..a.money(g.target)}
else
e[#e+1]={'b',d(-11332),s.link('legacy'),d(-11333)}end
local fV={c.job and d(-919)or d(-5103),function()a.Work.resetTab();s.go('work')end}local nf=c9(bo and d(-11334)or d(-11335),'home')
local c5,hg=fV,nf
if c.ill or c.inj or c.health<40 then c5=c9(d(-4367),'clinic')elseif a.Law.case(a.W.natOf(b))then c5=c9(d(-11336),'law')elseif c.cash<20 and(not c.job or T.can(T.by.shift))then c5=c9(d(-11337),'gigs')
elseif not bo then c5,hg=nf,fV
elseif c.job and not T.can(T.by.shift)then c5={d(-11338),s.action('shift')[3]}elseif c.stock<3 then c5=c9(d(-11339),'cat','food')elseif c.clean<20 then c5=c9(d(-11340),'cat','rest')end
if a2 and a2>0 and a2<10 then hg=c9(d(-11341),'repair',{t=b.id,i=ac.plot})end
e[#e+1]={'g',c5,hg}e[#e+1]={'g',c9(d(-11342),'overview'),c9(d(-11343),'shortcuts')}for C,z in ipairs(c.favs or{})do e[#e+1]=s.action(z)end
e[#e+1]={'bar',d(-457),c.health}e[#e+1]={'bar',d(-11344),c.energy}e[#e+1]={'bar',d(-11345),c.food}e[#e+1]={'bar',d(-11346),c.mood}e[#e+1]={'bar',d(-6474),c.clean}e[#e+1]={'t',a.F(d(-11347),c.stock//2,c.stock,a.money(c.bank))}
e[#e+1]={'g',c9(d(-5059),'week_plan'),c9(d(-6548),'budget')}local F8=bo and not T.can(T.by.sleep_home)and{d(-11348),s.action('sleep_home')[3]}or c9(d(-11349),'home')local k_=c9(d(-11339),'cat','food')
if c5[1]==k_[1]then k_=c9(d(-457),'body')end
e[#e+1]={'g',k_,F8}local DL=c5==nf or hg==nf
local o4=c5==fV or hg==fV
e[#e+1]={'g',DL and c9(d(-3639),'legacy')or c9(d(-11334),'home'),
o4 and c9(d(-845),'compare')or c9(d(-919),'work')}end
end
do
local a=Sim.coldEnv[2877]()
zOo[2]=function(...)a.Press.note('life',...)end
end
do
local Aa,Ab,Bj,C0,C4,DO,G,GD,J,L,N,O,V,a,aB,aS,aU,aV,ad,bY,bZ,bh,cP,dK,db,dc,di,fd,hh,i6,iz,jm,k1,kB,kC,kN,kb,lR,nv,of,oz,pT,pc,pw,qN,qU,qz,w,xF,yP,yd,zZz=Sim.coldEnv[2835]()
zOo[3]=function(j,h,m,l,mb,u1,dt)local function B(f,k)return fd(j,930+f+l,k)-1 end
local ao={h-mb,m+l}for f=3,1,-1 do ao[#ao+1]=h-aS(mb*f/4)+B(f,5)-2;ao[#ao+1]=m+aS(l*f/4)-B(f+4,4)end
ao[#ao+1]=h;ao[#ao+1]=m
local function g0(bf)return h+(bf-m)*u1/l end
for f=1,4 do
local bf=m+aS(l*f/4)-(f<4 and B(f+8,4)or 0)local o6=aS(g0(bf))+(f<4 and B(f+12,4)-1 or 0)
if dt and o6>dt(bf)then break end
ao[#ao+1]=o6;ao[#ao+1]=bf
end
for f=#ao-3,9,-2 do
ao[#ao+1],ao[#ao+2]=ao[f],ao[f+1]end
local b9=false
local gM=h
for f=0,l-5,3 do
if f%9==6 then gM=gM-2 elseif f>0 then gM=gM+(f%2==0 and 1 or 2)end
gM=N(h-2,L(gM,g0(m+f)-1))
local d_=f<l*0.35 and l*0.62 or(l-f)*(0.55+B(f,5)/10)local dS,bC=gM,m+f
while bC-m-f<d_ and bC<m+l and not(dt and dS+u1/l*2>dt(bC+2))do bC=bC+2;dS=dS+u1/l*1.7 end
local i,e,o,v=gM,m+f,dS,bC
if b9 then i,e,o,v=o,v,i,e end
b9=not b9
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aS(i),aS(e),aS(o),aS(v)
end
if#ao>pc*2 then for f=#ao,pc*2+1,-1 do ao[f]=nil end end
bY(ao)if l>26 then
local dh,dp=h-aS(mb*0.45),m+aS(l*0.55)bY({h-3,m+aS(l*0.2),h-5,m+aS(l*0.38),dh+3,dp-2,dh+2,dp+aS(l*0.2),dh-3,m+aS(l*0.9),dh+2,dp+aS(l*0.2),dh+5,m+aS(l*0.86),dh+3,dp-2})
end
end
zOo[4]=function(h,m,r,c)local ao={}for f=0,8 do
local b=f/8
ao[#ao+1]=h-r+aS(2*r*b);ao[#ao+1]=m-aS(c*math.sin(3.14*b)*(1.12-0.24*b))
end
for f=7,3,-1 do
local b=f/8
local bb,bp=h-r+2*r*b,m-c*math.sin(3.14*b)*(1.12-0.24*b)local P=c*(0.25+0.09*(f%3)+0.05*f)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4],ao[k+5],ao[k+6]=aS(bb),aS(bp),aS(bb+3),aS(bp+P),aS(bb),aS(bp)
end
bY(ao)end
zOo[5]=function(h,m,r,c,l,f8)zZz.fs0=zZz.fs0+1;db.cut(h,m-c,r,c)local ao,b9={},false
for f=0,l do
local iK=aS(f*0.8)local i,e=h-2+iK,h+r+1-iK
if b9 then i,e=e,i end
b9=not b9
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=i,m-c-f,e,m-c-f
end
bY(ao)local rv=m-aV(c*0.55)bY({h,m-c,h,m,h+r-1,m,h+r-1,m-c})for f=1,f8 or 1 do dK(h+aS(r*f/((f8 or 1)+1))-1,rv-1,2,3)end
end
zOo[6]=function(j,h,m,lt)local o3=J(j)local function l(f,k)return fd(j,900+f,k)-1 end
if o3==0 then
local i,e=l(1,24)-12,l(2,16)-8
ad(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});ad(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})
if fd(j,71,30)==1 then
ad(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})ad(h,m-4,{-9,6,10,6,9,8,-8,8})end
return
elseif o3 then
for f=-2,2 do local P=24-math.abs(f)*5+l(f+5,6);ad(h+l(f+9,8)-4,m+f*8,{-P,0,P,0})end
if DO(j)then ad(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local ne,i9=G(j),aB(j)local nY=dc(j)==1
if lt then
if ne==3 then kb(j,h-20,m-30,20,13,13);kb(j,h+21,m+4,19,13,13)elseif i9==1 then
nv({{h-27,m-8,14,not nY and l(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not nY and l(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})
elseif ne==2 then jm(h-18,m-12,13,9);jm(h+18,m+20,13,8)elseif i9==2 then ad(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});ad(h,m,{10,22,26,13,30,16,14,25,10,22})elseif i9==3 then nv({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if ne==3 then
local x=l(3,3)if x==0 then
local ha,cJ=h+18,m-8
kb(j,h-9,m-38,48,24,25,function(bf)return bf<cJ and 999 or ha-(bf-cJ)*15/30 end)kb(j,ha,cJ,30,15,17)elseif x==1 then
local ha,cJ=h-14,m-14
kb(j,ha,cJ,36,20,20)kb(j,h+14,m-34,30,13,18)
bY({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})else
kb(j,h,m-40,34,18,20)kb(j,h-19,m-2,26,15,14);kb(j,h+18,m,25,14,15)end
if i9==1 then nv({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif i9==1 then
local R={}local ca=ne==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if ne==2 then jm(h-12,m-20,18,12);jm(h+17,m-16,15,10)end
for p,qW in ipairs(ca)do
for f=1,qW[2]do
local ri=h+(f-(qW[2]+1)/2)*qW[3]+(p%2==0 and 4 or-4)+l(p*7+f,5)-2
R[#R+1]={aS(ri),m+qW[1]+l(p*5+f,5)-2,13+l(p*3+f,4),not nY and l(p*11+f,4)==0}end
end
nv(R)elseif ne==2 then
jm(h+4,m-12,22,13);jm(h-16,m+8,19,12)jm(h+18,m+12,18,11)
if i9==3 then nv({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif i9==2 then ad(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif i9==2 then
local function qE(ke,kf,r,c,n2,b_)local ao,b9={},false
local function p(aC,y)return aS(h+ke+aC+y*0.45),aS(m+kf+y-aC*0.22)end
local function g(aC,y)local i,e=p(aC,y);ao[#ao+1]=i;ao[#ao+1]=e end
g(0,0);g(r,0);g(r,c);g(0,c);g(0,0)for f=b_,(n2 and r or c)-1,b_ do
local i,e=n2 and f or 0,n2 and 0 or f
local o,v=n2 and f or r,n2 and c or f
if b9 then i,e,o,v=o,v,i,e end
b9=not b9
g(i,e);g(o,v)
end
bY(ao)end
local x=l(4,2)==0
qE(-34,-12,26,17,x,4);qE(-4,-20,30,18,not x,3);qE(-24,10,22,17,not x,99);qE(3,3,25,18,x,5)if l(5,3)==0 then di.house(h-18,m+20,10,6,5)else nv({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif i9==3 then
of(h-24+l(0,7)-3,m-10+l(6,6)-3)of(h+24+l(2,7)-3,m-6+l(8,6)-3)of(h+15+l(4,7)-3,m+18+l(10,6)-3)of(h+4+l(1,7)-3,m-20+l(7,6)-3)of(h-10+l(3,7)-3,m+12+l(9,6)-3)if l(8,3)>0 then
bh(h-18,m+26,13,true)bh(h+3,m+2,14,true)end
elseif i9==4 then
for f=0,2 do
local b3,b7=h+({-8,8,-10})[f+1],m+({-16,2,20})[f+1]ad(b3,b7,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for f=0,3 do
local b3,b7,n=h+({-18,12,-6,22})[f+1],m+({-6,-14,20,14})[f+1],1+l(f+3,2)*0.3
local ao={}for C,y in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ao[#ao+1]=aS(y*n)end
ad(b3,b7,ao)end
end
end
zOo[7]=function(R,h,m,aN)local F={}if aN then
for f=1,#R do local i,e=R[f][1],R[f][2];F[f]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function Cj(g,p)local ao={}for f=0,4 do
local b=f/4
ao[f+1]={(1-b)^2*g[1]+2*b*(1-b)*h+b*b*p[1],(1-b)^2*g[2]+2*b*(1-b)*m+b*b*p[2]}end
return ao
end
if#R==1 then return{{R[1],{h,m}}}end
F[1]=Cj(R[1],R[2])local de=F[1][3]
for f=3,#R do F[f-1]={R[f],de}end
return F
end
zOo[8]=function(lv,dU,ki,ir)local qR,bs,az=k1(),k1(),k1()local oE,oD,gN=oz(),oz(),{}
local bI,lt={},{}local fB=bZ.net()local function at(c7)return function(i,e,o,v)hh(c7,i,e,o,v)end end
local bb,bp=bZ.xy(lv)local qy=V(bb*80+bp%2*40,200,bZ.w*80-240)bp=V(bp,3,bZ.h-4)zZz.d73={}for j=1,bZ.w*bZ.h do
local i,e=bZ.xy(j)local h,m=240+i*80+e%2*40-qy,Bj+(e-bp)*69
if h>=0 and h<480 and m>=107 and m<=530 then zZz.d73[#zZz.d73+1]={h,m,j}end
end
for f=1,#zZz.d73 do
local h,m,j=zZz.d73[f][1],zZz.d73[f][2],zZz.d73[f][3]local hC,qT={},{}for v=1,6 do
local B,u=cP(j,v),v%6+1
local I=B and pT(j,B)local bj,aE,cW,cX=h+kB[v],m+kC[v],h+kB[u],m+kC[u]
if B and not bI[I]then
bI[I]=true
if bZ.river(j,B)then qN(oE,bj,aE,cW,cX)end
local f3,bX=bZ.nat(j),bZ.nat(B)if f3~=bX and f3>0 and bX>0 then
local b6,ch,ba,a8=bj+(cW-bj)/5,aE+(cX-aE)/5,cW-(cW-bj)/5,cX-(cX-aE)/5
pw(b6,ch,ba,a8,true)end
if(J(j)==nil)~=(J(B)==nil)then
qN(oD,bj,aE,cW,cX)local iZ,rv=h,m
if J(j)==nil then iZ,rv=h+kB[v]+kB[u],m+kC[v]+kC[u]end
for p=1,2 do
local cC,bF=p==1 and bj or cW,p==1 and aE or cX
local h4=(cC+2048)*8192+bF+2048
local n=gN[h4]or{0,0,cC,bF};gN[h4]=n
n[1],n[2]=n[1]+(iZ-cC)/46,n[2]+(rv-bF)/46
end
gN[#gN+1]={bj,aE,cW,cX}end
end
if B then
local ha,cJ=(bj+cW)/2,(aE+cX)/2
if fB.road[I]then hC[#hC+1]={ha,cJ}end
if fB.rail[I]then qT[#qT+1]={ha,cJ}end
if fB.road[I]then lt[j]=true end
end
end
local aN=bZ.owner(j)if#hC>0 and O.on[2]then
for C,g in ipairs(xF(hC,h,m,aN))do
yP(bs,lR(g,2.5));yP(bs,lR(g,-2.5))end
end
if#qT>0 and O.on[3]then
for C,g in ipairs(xF(qT,h,m,aN))do
GD(lR(g,8))end
end
end
kN(bs)bs,bI,oE.id,oD.id=nil,nil,nil,nil
if oE.n+oD.n>24 then a.collect()end
qU(oE,function(i,e,o,v)hh(qR,i-1,e-1,o-1,v-1);hh(qR,i+1,e+1,o+1,v+1)end,3)qU(oD,function(i,e,o,v)hh(az,i,e,o,v);hh(az,i,e+1,o,v+1)end,2.5)kN(az);kN(qR)az,qR,oE,oD=nil,nil,nil,nil
if#gN>0 then a.collect()end
for p=5,15,5 do
if#gN==0 then break end
local l,lg=oz(),k1()for C,n in ipairs(gN)do
local i,e=gN[(n[1]+2048)*8192+n[2]+2048],gN[(n[3]+2048)*8192+n[4]+2048]local xU,lL=N(0.3,(i[1]^2+i[2]^2)^0.5),N(0.3,(e[1]^2+e[2]^2)^0.5)
qN(l,i[3]+i[1]/xU*p,i[4]+i[2]/xU*p,e[3]+e[1]/lL*p,e[4]+e[2]/lL*p)end
qU(l,p==15 and function(i,e,o,v)if aV(i+e)%3>0 then hh(lg,i,e,o,v)end end or at(lg),1)kN(lg)end
gN=nil
a.collect()local ht={}local fz=0
while fz<2 do
local bL=0
for f=1,#zZz.d73 do
local h,j=zZz.d73[f][1],zZz.d73[f][3]local z=bZ.owner(j)if z and h>=26 and h<=453 then bL=bL+Aa(ht,Ab(a.st.towns[z],j,fz,ki))[2]end
end
if zZz.fs0+bL<=zZz.eQ1-40 then break end
fz=fz+1
end
local e2,kW,hx
for f=1,#zZz.d73 do
local h,m,j=zZz.d73[f][1],zZz.d73[f][2],zZz.d73[f][3]
local z=bZ.owner(j)if z and h>=26 and h<=453 then C4(h,m,ht,Ab(a.st.towns[z],j,fz,ki))end
if j==ki then e2,kW,hx=h,m,z end
if ir then
for v=1,3 do
local B=cP(j,v)if B and ir[pT(j,B)]then
local oX,oY=kB[v]+kB[v%6+1],kC[v]+kC[v%6+1]for c=0,3 do
local cC,bF=aS(h+oX*c/4),aS(m+oY*c/4)if cC>3 and cC<476 and bF>iz+3 and bF<i6-3 then dK(cC-2,bF-2,5,5)end
end
end
end
end
end
ht=nil
zZz.le2={}local k=#zZz.d73
local xQ=1
for C,p in ipairs({17,19,23})do if k%p~=0 then xQ=p;break end end
local d0=a.memKB()for A=1,k do
if zZz.fs0>=zZz.eQ1 then break end
if A%4==0 and a.memKB()>d0+96 then a.collect();d0=a.memKB()end
local o=zZz.d73[(A*xQ)%k+1]local h,m,j=o[1],o[2],o[3]if h>=34 and h<=445 and not bZ.owner(j)and(O.on[4]or J(j)~=nil)then
C0(j,h,m,lt[j])end
end
zZz.le2=nil
if e2 and e2>16 and e2<463 then yd(e2,kW-(hx and 16 or 0))end
for f=1,#zZz.d73 do
local h,m,j=zZz.d73[f][1],zZz.d73[f][2],zZz.d73[f][3]local z=bZ.owner(j)if O.on[1]and z and a.st.towns[z].cells[1]==j and m>=118 and m<=524 then
local ah=w.name(a.st.towns[z])local r=L(150,a.U.width(ah,17)+14)
local a8=m+18;local ba=V(h-r//2,6,(a8>298 and 416 or 474)-r)db.cut(ba-1,a8-1,r+2,26);db.box(ba,a8,r,24);db.box(ba+1,a8+1,r-2,22)aU(ba+7,a8+2,ah,17)end
end
end
zOo[9]=function(dU,ki,ir)local dh,dp=460/bZ.w,452/bZ.h
local bs,lZ=k1(),k1()local k5,jD=oz(),oz()local fB=bZ.net()local dS,bC={},{}for v=1,6 do dS[v],bC[v]=kB[v]*dh/80,kC[v]*dp/69 end
local function lv(j)local h,m=qz(j,dh,dp)
return aS(h),aS(m)end
for j=1,bZ.w*bZ.h do
local h,m=qz(j,dh,dp)for v=1,3 do
local B,u=cP(j,v),v+1
if B then
local I=pT(j,B)local zz=(J(j)==nil)~=(J(B)==nil)if zz or bZ.river(j,B)then
local bj,aE,cW,cX=h+dS[v],m+bC[v],h+dS[u],m+bC[u]qN(zz and k5 or jD,bj,aE,cW,cX)
end
local f3,bX=bZ.nat(j),bZ.nat(B)if f3~=bX and f3>0 and bX>0 then
local bj,aE,cW,cX=h+dS[v],m+bC[v],h+dS[u],m+bC[u]local b6,ch,ba,a8=bj+(cW-bj)/4,aE+(cX-aE)/4,cW-(cW-bj)/4,cX-(cX-aE)/4
pw(b6,ch,ba,a8,false)end
local id,hd=h+dS[v]+dS[u],m+bC[v]+bC[u]
if O.on[2]and fB.road[I]then
hh(bs,h,m,id,hd)hh(bs,h,m,h,m+1);hh(bs,h,m+1,id,hd+1)end
if O.on[3]and fB.rail[I]then
hh(lZ,h+2,m+3,id+2,hd+3)local ha,cJ=(h+id)/2+2,(m+hd)/2+3
hh(lZ,ha,cJ,ha-(hd-m)*0.2,cJ+(id-h)*0.2)end
end
end
if J(j)==1 then bY({aS(h-dh/3),aS(m),aS(h+dh/3),aS(m)})end
end
kN(bs);kN(lZ)bs,lZ,k5.id,jD.id=nil,nil,nil,nil
a.collect()local function Az(l0,CW)local c7=k1()qU(l0,function(i,e,o,v)hh(c7,i,e,o,v)if CW then hh(c7,i,e+1,o,v+1)end
if#c7.pos>=240 then
kN(c7);c7=k1()
a.collect()end
end,1,3)kN(c7)end
Az(k5,true)k5=nil
a.collect()Az(jD,false)jD=nil
a.collect()for z,b in ipairs(a.st.towns)do
local h,m=lv(b.cells[1])local bE=w.pop(b)local cd=bE>=1200
dK(h-(cd and 3 or 2),m-(cd and 3 or 2),cd and 7 or 5,cd and 7 or 5)
if z==1 then zZz.fs0=zZz.fs0+1;db.box(h-6,m-6,13,13)end
end
for j=1,bZ.w*bZ.h do
local h,m=lv(j)if ir then for v=1,3 do local B=cP(j,v);if B and ir[pT(j,B)]then dK(h-1,m-1,4,4)end end end
if j==dU then zZz.fs0=zZz.fs0+1;db.box(h-8,m-8,17,17)end
end
for e=1,bZ.h-1,2 do
local ao={}for i=0,bZ.w do
local j=i<bZ.w and bZ.idx(i,e)if j and J(j)==0 then
local h,m=qz(j,dh,dp)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aS(h-dh*0.25),aS(m+1),aS(h+dh*0.25),aS(m-1)else bY(ao);ao={}end
end
end
local fK=bZ.w*bZ.h
for k=1,fK do
if zZz.fs0>=zZz.eQ1 then break end
local j=(k*37)%fK+1
if O.on[4]and J(j)==nil and not bZ.owner(j)then
local h,m=lv(j)if G(j)==3 then bY({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aB(j)==1 then
if j%2==0 then bY({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(j)==2 then if j%2==0 then bY({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
if ki then local h,m=lv(ki);yd(h,m)end
for z,b in ipairs(a.st.towns)do
if O.on[1]and(w.pop(b)>=1200 or b.cells[1]==dU or b.cells[1]==ki)then
local h,m=lv(b.cells[1])
local ah=w.name(b)local r=a.U.width(ah,14)+6
local ba,a8=V(h-r//2,2,478-r),L(m+8,i6-16)db.cut(ba,a8,r,17);aU(ba+3,a8,ah,14)end
end
end
zOo[10]=function(h,m)local ar,cT
if O.big and zZz.mV4 then
local dh,dp=460/bZ.w,452/bZ.h
for j=1,bZ.w*bZ.h do
local cC,bF=qz(j,dh,dp)local v=(aS(cC)-h)^2+(aS(bF)-m)^2
if not cT or v<cT then ar,cT=j,v end
end
if cT and cT<=20*20 then return ar end
return
end
for C,o in ipairs(O.cells or{})do
local v=(o[1]-h)^2+(o[2]-m)^2
if not cT or v<cT then ar,cT=o[3],v end
end
if ar and cT<=48*48 then return ar end
end
end
do
local J,gV,lo,rO=Sim.coldEnv[2836]()
zOo[11]=function(c,bG)local dQ={}for j=1,gV*c do dQ[j]=0 end
local o={bits=dQ,h=c,y0=bG}local function iE(h,m)if h<0 or h>=J or m<0 or m>=c then return end
local j=m*gV+(h>>5)+1
dQ[j]=dQ[j]|(lo>>(h&31))end
local function ei(m,i,e,e7)if m<0 or m>=c then return end
if i<0 then i=0 end
if e>J-1 then e=J-1 end
local aI=m*gV+1
while i<=e do
local o3=i>>5
local l8=(o3<<5)+31
if l8>e then l8=e end
local A=(1<<(32-(i&31)))-1
if(l8&31)<31 then A=A&~((1<<(31-(l8&31)))-1)end
A=A&rO
local j=aI+o3
if e7 then dQ[j]=dQ[j]&~A else dQ[j]=dQ[j]|A end
i=l8+1
end
end
local function az(bA,c2,bj,aE)
if c2==aE then
if bA>bj then bA,bj=bj,bA end
return ei(c2,bA,bj)end
if bA==bj then
if bA<0 or bA>=J then return end
if c2>aE then c2,aE=aE,c2 end
if c2<0 then c2=0 end
if aE>c-1 then aE=c-1 end
local d5,j=lo>>(bA&31),c2*gV+(bA>>5)+1
for C=c2,aE do dQ[j]=dQ[j]|d5;j=j+gV end
return
end
if bA<0 or bj<0 or bA>=J or bj>=J or c2<0 or aE<0 or c2>=c or aE>=c then
local b3,b7,hH,iV=bj-bA,aE-c2,0,1
for fr=1,4 do
local g,p
if fr==1 then g,p=-b3,bA elseif fr==2 then g,p=b3,J-1-bA
elseif fr==3 then g,p=-b7,c2 else g,p=b7,c-1-c2 end
if g==0 then
if p<0 then return end
else
local l=p/g
if g<0 then if l>iV then return elseif l>hH then hH=l end
else if l<hH then return elseif l<iV then iV=l end end
end
end
bA,c2,bj,aE=bA+b3*hH+0.5,c2+b7*hH+0.5,bA+b3*iV+0.5,c2+b7*iV+0.5
bA,c2,bj,aE=bA//1,c2//1,bj//1,aE//1
bA,c2,bj,aE=math.tointeger(bA)or 0,math.tointeger(c2)or 0,math.tointeger(bj)or 0,math.tointeger(aE)or 0
end
local hP,hQ=bj-bA,aE-c2
if hP<0 then hP=-hP end
if hQ<0 then hQ=-hQ end
if hP>=hQ then
if bA>bj then bA,c2,bj,aE=bj,aE,bA,c2 end
local b_=aE>c2 and gV or-gV
local j,d5=c2*gV+(bA>>5)+1,lo>>(bA&31)local bH,cq,j4=hQ+hQ-hP,hQ+hQ,hP+hP
for C=0,hP do
dQ[j]=dQ[j]|d5
if bH>0 then j=j+b_;bH=bH-j4 end
bH=bH+cq
d5=d5>>1
if d5==0 then d5=lo;j=j+1 end
end
else
if c2>aE then bA,c2,bj,aE=bj,aE,bA,c2 end
local oH=bj>bA
local j,d5=c2*gV+(bA>>5)+1,lo>>(bA&31)local bH,cq,j4=hP+hP-hQ,hP+hP,hQ+hQ
for C=0,hQ do
dQ[j]=dQ[j]|d5
if bH>0 then
if oH then
d5=d5>>1
if d5==0 then d5=lo;j=j+1 end
elseif d5==lo then d5=1;j=j-1
else d5=d5<<1 end
bH=bH-j4
end
bH=bH+cq
j=j+gV
end
end
end
local aV=math.floor
function o.rect(C,h,m,r,fm,q)h,m,r,fm=aV(h),aV(m)-o.y0,aV(r),aV(fm)
if r<=0 or fm<=0 then return end
if q and q.fill then
local e7=q.color==0
for bf=m,m+fm-1 do ei(bf,h,h+r-1,e7)end
else
ei(m,h,h+r-1);ei(m+fm-1,h,h+r-1)for bf=m+1,m+fm-2 do iE(h,bf);iE(h+r-1,bf)end
end
end
function o.polyline(C,g)local df=o.y0
local bA,c2=g[1],g[2]
if math.type(bA)~='integer'then bA=aV(bA)end
if math.type(c2)~='integer'then c2=aV(c2)end
c2=c2-df
for f=3,#g-1,2 do
local bj,aE=g[f],g[f+1]if math.type(bj)~='integer'then bj=aV(bj)end
if math.type(aE)~='integer'then aE=aV(aE)end
aE=aE-df
az(bA,c2,bj,aE)
bA,c2=bj,aE
end
end
function o.line(C,i,e,Cx,v)az(aV(i),aV(e)-o.y0,aV(Cx),aV(v)-o.y0)end
return o
end
end
do
local Bm,E,J,O,a,aM,d,di,hT,rN,s,w,yN,zR,zZz=Sim.coldEnv[2837]()
zOo[12]=function()local q,c=a.st,a.st.hero
local bo=E.town()O.pin=bo.cells[1]O.center=O.center or O.pin
local wx
local function ic(t)wx(t)
O.draw(t)s.hit(0,82,480,494,function(h,m)local j=O.hexAt(h,m)if not j then return end
O.sel=j
if O.big then O.big=false;O.center=j end
end)local fr={{function(h,m)O.pic(t,'flag',h,m)end,s.link('spots')},{function(h,m)O.pic(t,'layers',h,m)end,s.link('layers')},
{function(h,m)t:rect(h-10,m-1,21,3,{fill=true});t:rect(h-1,m-10,3,21,{fill=true})end,function()if O.big then O.big=false;O.center=O.sel or O.pin;return end
local z=J.owner(O.sel or O.pin)if z==bo.id then s.openWard(w.wardAt(bo,O.sel or O.pin))elseif z then a.note(d(-851))
else a.note(d(-852))end
end},{function(h,m)t:rect(h-10,m-1,21,3,{fill=true})end,function()O.big=true end},{function(h,m)O.pic(t,'aim',h,m)end,function()O.big=false;O.center=O.pin;O.sel=nil end}}
for f,e in ipairs(fr)do
local a8=327+49*(f-1)s.paper(422,a8,52,45);s.round(422,a8,51,44)e[1](448,a8+22)s.hit(422,a8,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for j=1,3 do s.fill(427+j*9,313-j*8,6,j*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function wx(t)local dU=O.sel or O.pin
local z=J.owner(dU)s.paper(0,577,480,128)hT(t,582,118)if a.said then
local cI=s.wrap(a.said,17,440)for f=1,math.min(#cI,5)do s.text(20,588+(f-1)*21,cI[f],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local b=q.towns[z]local bE=w.pop(b)O.pic(t,bE<200 and'hut'or'place',42,640)t:rect(76,592,1,98,{fill=true})s.bold(88,590,w.name(b),22)s.text(88,620,a.F(d(-853),w.class(b),bE),17)if z==bo.id then
local v=w.wardAt(b,dU)s.text(88,644,d(-854),17)s.text(88,666,a.Civic.ward(b,v),16)aM(t,316,596,146,90,d(-855),function()s.openWard(v)end,true)else
local aG=J.reach(bo.id)[z]s.text(88,644,aG and a.F(d(-856),a.span(aG))or d(-857),17)
local aU=a.Civic.ward(b,w.wardAt(b,dU))s.text(88,666,aU..(w.rail(b)and d(-858)or''),16)aM(t,316,596,146,90,d(-859),function()s.go('trip',z)end,true)end
else
local o=J.raw(dU)O.pic(t,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
t:rect(76,592,1,98,{fill=true})s.bold(88,590,a.T(rN[o]),22)s.text(88,620,d(-860),17)s.text(88,644,d(-861),16)end
end
return{{'img',0,ic}}
end
zOo[13]=function(v,bn)
local b=E.town()if not b.cells[v]then return end
zZz.dU2,zZz.hL0,zZz.qJ1=bn,v,b.id
s.home('place')end
zOo[14]=function()local q,c,b=a.st,a.st.hero,E.town()
local qu=#b.cells
zR(b)if zZz.dU2 and w.wardOf(zZz.dU2)~=zZz.hL0 then zZz.dU2=nil end
local function ic(t)local k,h=qu+1,8
for v=1,k do
local dY=(464-(k-1)*6)//k
if qu==4 then dY=v==1 and 68 or v==k and 78 or 98 end
local aU=v<=qu and a.Civic.ward(b,v)or d(-917)
s.btn(h,88,dY,33,aU,v<=qu and function()zZz.hL0=v;zZz.dU2=nil end or s.link('city'),false,v==zZz.hL0)h=h+dY+6
end
local o=di.draw(t,b,zZz.hL0)s.hit(0,126,480,404,function(h,m)local p=di.touch(h,m)zZz.dU2=p and(zZz.hL0-1)*36+p or nil
end)local bI={}for p=1,36 do
local j=(zZz.hL0-1)*36+p
local f=w.at(b,j)if f and w.isOpen(b,j)then
local b4=c.home and c.home.town==b.id and c.home.plot==j and d(-918)or c.job and c.job.town==b.id and c.job.plot==j and d(-919)if b4 then di.label(t,p,b4,true)elseif Bm[f.id]and not bI[f.id]and j~=zZz.dU2 then bI[f.id]=true;di.label(t,p,a.T(f.name))end
end
end
if zZz.dU2 then di.pick(t,zZz.dU2-(zZz.hL0-1)*36)end
s.paper(0,528,480,177)if a.said then
hT(t,534,166)local cI=s.wrap(a.said,17,440)for f=1,math.min(#cI,7)do s.text(20,542+(f-1)*21,cI[f],17)end
s.hit(8,534,464,166,function()end)return
end
if zZz.dU2 then
local ah,az=yN(b,zZz.dU2)s.bold(16,536,ah,22)local cI=s.wrap(az,17,448)for f=1,math.min(#cI,3)do s.text(16,566+(f-1)*21,cI[f],17)end
local f,g=w.at(b,zZz.dU2)local ad=zZz.dU2
local cs=f and w.isOpen(b,zZz.dU2)aM(t,12,644,224,52,cs and d(-920)or d(-921),function()s.go('spot',ad)end,true)
if cs and f.jobs>0 then aM(t,244,644,224,52,d(-922),s.link('work'))elseif cs and f.cap>0 then aM(t,244,644,224,52,d(-923),s.link('home'))elseif not f or w.condOf(g)==0 then aM(t,244,644,224,52,d(-924),function()s.go('spot',ad)end)end
else
s.bold(16,536,w.name(b)..', '..w.class(b),22)s.text(16,566,J.natName(J.natOf(b))..(b.cap and d(-925)or'')..a.F(d(-926),w.pop(b)),17)s.text(16,590,d(-927),16)
aM(t,12,644,224,52,d(-805),s.link('home'),true)aM(t,244,644,224,52,d(-919),s.link('work'))end
end
return{{'img',0,ic}}end
end
do
local G6,L,N,_,aV,ae,ap,az,d0,fj,jj,lY,zZz=Sim.coldEnv[2833]()
zOo[15]=function(b6,ch,ba,a8,H,c,k,r)
local g={}local d_=ba-b6
for f=1,k do
local o=b6+d_*f/(k+1)-r/2
for p=0,r-1 do
local h=o+p
local m=ch+(a8-ch)*(h-b6)/d_-H
local i,e=m,m-c
if p%2==1 then i,e=e,i end
g[#g+1]=h;g[#g+1]=i;g[#g+1]=h;g[#g+1]=e
end
if r%2==1 then local h=o+r-1;g[#g+1]=h;g[#g+1]=ch+(a8-ch)*(h-b6)/d_-H end
end
if#g>=4 then ae(g)end
end
zOo[16]=function(aZ,bT,aK,a_,fW,d4,D)D=D or{}local h7,g9=_(aZ,a_,fW);local ha,cJ=_(aK,a_,fW);local gM,ni=_(aK,bT,fW)local c=d4-fW
local x=D.fl or 1
local s2=c/x
local G2=N(2,L(D.wh or 5,aV(s2*0.5)))if(D.nl or 0)>0 then for f=0,x-1 do G6(h7,g9,ha,cJ,f*s2+s2*0.32,G2,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then jj(ha,cJ,gM,ni,gM,ni-c,ha,cJ-c,D.dark or 3)end
az({aZ,a_,fW,aK,a_,fW,aK,bT,fW,aK,bT,d4,aK,a_,d4,aK,a_,fW,aK,a_,d4,aZ,a_,d4,aZ,a_,fW})fj({aZ,a_,fW,aK,a_,fW,aK,bT,fW,aK,bT,d4,aK,a_,d4,aZ,a_,d4})end
zOo[17]=function(aZ,bT,aK,a_,H,fQ)
fQ=fQ or 0.06
az({aZ,a_,H,aZ,bT,H,aK,bT,H,aK,a_,H,aZ,a_,H})if fQ>0 then az({aZ+fQ,a_-fQ,H,aZ+fQ,bT+fQ,H,aK-fQ,bT+fQ,H,aK-fQ,a_-fQ,H,aZ+fQ,a_-fQ,H})end
fj({aZ,a_,H,aZ,bT,H,aK,bT,H,aK,a_,H})end
zOo[18]=function(aZ,bT,aK,a_,H,l,se,b_)
local u=0.035
aZ,bT,aK,a_=aZ-u,bT-u,aK+u,a_+u
b_=b_ or 3
if se=='v'then
local A=(aZ+aK)/2
lY({aK,a_,H},{aK,bT,H},{A,bT,H+l},{A,a_,H+l},N(2,b_-1))az({aZ,a_,H,aK,a_,H,A,a_,H+l,aZ,a_,H,A,a_,H+l,A,bT,H+l,aK,bT,H,aK,a_,H})fj({aZ,a_,H,aK,a_,H,aK,bT,H,A,bT,H+l,A,a_,H+l})
else
local A=(bT+a_)/2
lY({aZ,a_,H},{aK,a_,H},{aK,A,H+l},{aZ,A,H+l},b_+2)lY({aK,a_,H},{aK,bT,H},{aK,A,H+l},{aK,A,H+l},2)az({aK,bT,H,aK,a_,H,aK,A,H+l,aK,bT,H,aK,a_,H,aZ,a_,H,aZ,A,H+l,aK,A,H+l})fj({aZ,a_,H,aK,a_,H,aK,bT,H,aK,A,H+l,aZ,A,H+l})
end
end
zOo[19]=function(aZ,bT,aK,a_,H,l,b_)local u=0.035
aZ,bT,aK,a_=aZ-u,bT-u,aK+u,a_+u
local mH,mI=aK-aZ,a_-bT
local i,e,o,v
if mH>=mI then i,e,o,v=aZ+mI/2,bT+mI/2,aK-mI/2,bT+mI/2 else i,e,o,v=aZ+mH/2,a_-mH/2,aZ+mH/2,bT+mH/2 end
b_=b_ or 3
local qB,kg={i,e,H+l},{o,v,H+l}if mH>=mI then
lY({aZ,a_,H},{aK,a_,H},kg,qB,b_+2);lY({aK,a_,H},{aK,bT,H},kg,kg,2)az({aZ,a_,H,aK,a_,H,aK,bT,H,o,v,H+l,aK,a_,H,o,v,H+l,i,e,H+l,aZ,a_,H})fj({aZ,a_,H,aK,a_,H,aK,bT,H,o,v,H+l,i,e,H+l})else
lY({aZ,a_,H},{aK,a_,H},qB,qB,b_+2);lY({aK,a_,H},{aK,bT,H},kg,qB,2)
az({aZ,a_,H,aK,a_,H,aK,bT,H,o,v,H+l,i,e,H+l,aK,a_,H,i,e,H+l,aZ,a_,H})fj({aZ,a_,H,aK,a_,H,aK,bT,H,o,v,H+l,i,e,H+l})end
end
zOo[20]=function(aC,y,l,fR,fW,d4,bO,pN)local h,m=_(aC,y,0)local f=zZz.kW7/zZz.e26
local g={}local function wa(bb,bp,jD,aW,at,k)for p=0,k do local i=aW+(at-aW)*p/k;g[#g+1]=bb+jD*math.cos(i);g[#g+1]=bp+jD*f*math.sin(i)end end
local k=l>=7 and 8 or 4
if bO=='dome'or bO=='cone'then
local p={}local c=bO=='dome'and fR or fR*2
if bO=='dome'then for B=0,8 do local i=math.pi*(1-B/8);p[#p+1]=h+fR*math.cos(i);p[#p+1]=m-d4-c*math.sin(i)end
else p={h-fR-1,m-d4,h,m-d4-c,h+fR+1,m-d4}end
for B=1,L(4,aV(fR/2))do local i=B/(aV(fR/2)+1);local b=bO=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+fR*i;p[#p+1]=m-d4+1;p[#p+1]=h+fR*i;p[#p+1]=m-d4-c*b;p[#p+1]=h+fR*i;p[#p+1]=m-d4+1 end
ae(p)local A={}if bO=='dome'then for B=0,8 do local i=math.pi*(1-B/8);A[#A+1]=h+fR*math.cos(i);A[#A+1]=m-d4-c*math.sin(i)end else A={h-fR-1,m-d4,h,m-d4-c,h+fR+1,m-d4}end
d0(A)else
wa(h,m-d4,fR,0,2*math.pi,2*k);ae(g);d0(g);g={}end
if(pN or 2)>0 and l>=2 then
local p,b9={},false
local i=l*0.25
while i<l do
local b=i/l
local bf=(1-b*b)^0.5*f
local bj,aE,cW,cX=h+i,m-fW+l*bf,h+fR*b,m-d4+fR*bf
if b9 then bj,aE,cW,cX=cW,cX,bj,aE end
b9=not b9
p[#p+1]=bj;p[#p+1]=aE;p[#p+1]=cW;p[#p+1]=cX
i=i+(pN or 2)+ap.lod
end
if#p>=4 then ae(p)end
end
g={h-fR,m-d4}wa(h,m-fW,l,math.pi,0,k)g[#g+1]=h+fR;g[#g+1]=m-d4
ae(g);d0(g)end
zOo[21]=function(aC,y,l,En)local h,m=_(aC,y,0)
local g={}for p=0,12 do local i=math.pi*p/6;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*zZz.kW7/zZz.e26*math.sin(i)end
ae(g);if En then d0(g)end
end
zOo[22]=function(aC,y,H,c)
local h,m=_(aC,y,H)ae({h,m,h,m-c,h+8,m-c+1,h+8,m-c+5,h,m-c+5,h,m-c+2,h+8,m-c+3})end
zOo[23]=function(aC,y,H,n)local h,m=_(aC,y,H)ae({h,m,h,m-n,h,m-n*0.65,h-n*0.3,m-n*0.65,h+n*0.3,m-n*0.65})end
zOo[24]=function(aC,y,H,n)local h,m=_(aC,y,H)local i=n/2
local g={}for p=-1,1 do g[#g+1]=h-i+2;g[#g+1]=m+p;g[#g+1]=h+i-2;g[#g+1]=m+p end
ae(g);g={}for p=-1,1 do g[#g+1]=h+p;g[#g+1]=m-i+2;g[#g+1]=h+p;g[#g+1]=m+i-2 end
ae(g)g={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}ae(g);d0(g)end
zOo[25]=function(aC,y,H,n)
local h,m=_(aC,y,H)local g={}for p=0,3 do
local bb,bp,l=h+3+p*n*0.9,m-3-p*n*0.55,2+p*1.3
for i=0,5 do g[#g+1]=bb-l*math.cos(i*1.05);g[#g+1]=bp-l*math.sin(i*1.05)end
end
ae(g)end
zOo[26]=function(aC,y,B8)local h,m=_(aC,y,0)local f=zZz.kW7/zZz.e26*(B8 and 1 or-1)local g={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;g[#g+1]=h+i;g[#g+1]=m+i*f-p;g[#g+1]=h+e;g[#g+1]=m+e*f-p end
ae(g)ae({h-3,m-3*f-4,h-2,m-2*f-6,h+2,m+2*f-6,h+3,m+3*f-4})d0({h-5,m-5*f-4,h+5,m+5*f-4,h+5,m+5*f,h-5,m-5*f})end
end
do
local CG,L,_,ap,az,bh,c1,eA,eT,fj,gg,h0,iG,lZ,ma,n3,oS=Sim.coldEnv[2834]()
zOo[27]=function(aC,y,r,v,c,l,se,tW)h0(aC,y,aC+r,y+v,c,l,se);c1(aC,y,aC+r,y+v,0,c,{nl=tW or 2,wh=4})end
zOo[28]=function(aZ,bT,aK,a_,c,Do,tW,r)iG(aZ,bT,aK,a_,c);c1(aZ,bT,aK,a_,0,c,{nl=tW,fl=Do,w=r or 2})end
zOo[29]=function(aZ,a_,aK,fW,d4,k)local b={}for f=0,k-1 do
local aC=aZ+(aK-aZ)*(f+0.5)/k
local h,m=_(aC,a_,0)for p=0,2 do local i,e=m-fW,m-d4;if p%2==1 then i,e=e,i end;b[#b+1]=h-1+p;b[#b+1]=i;b[#b+1]=h-1+p;b[#b+1]=e end
if f<k-1 then local cW,cX=_(aZ+(aK-aZ)*(f+1.5)/k,a_,0);b[#b+1]=h+1;b[#b+1]=m-d4;b[#b+1]=cW-1;b[#b+1]=cX-d4;b[#b+1]=cW-1;b[#b+1]=cX-fW end
end
ap.path(b)end
zOo[30]=function(aZ,bT,aK,a_,c,l,k)h0(aZ,bT,aK,a_,c,l,'v',3)CG(aZ+0.02,a_,aK-0.02,1,c-1,k)c1(aZ,bT,aK,a_,0,c,{})az({aZ-0.04,a_+0.05,0,aK+0.04,a_+0.05,0,aK+0.04,bT,0})end
zOo[31]=function(aZ,bT,aK,a_)local b={}
local function fr(i,e,o,v,k)for f=0,k do local p=f/k;local aC,y=i+(o-i)*p,e+(v-e)*p;for C,H in ipairs({3,5,0,3})do b[#b+1]=aC;b[#b+1]=y;b[#b+1]=H end end end
fr(aZ,a_,aK,a_,7);fr(aK,a_,aK,bT,7)az(b)end
zOo[32]=function(aZ,bT,aK,a_,k)local b={}for f=0,k do local aC=aZ+(aK-aZ)*f/k;local i,e=bT,a_;if f%2==1 then i,e=e,i end;for C,r in ipairs({aC,i,0,aC,e,0})do b[#b+1]=r end end
az(b)end
zOo[33]=function(y)local b={}for f=0,10 do local aC=f/10;for C,r in ipairs({aC,y-0.03,0,aC,y+0.07,0,aC,y+0.04,0,L(1,aC+0.1),y+0.04,0,L(1,aC+0.1),y,0,aC,y,0,aC,y-0.03,0})do b[#b+1]=r end end
az(b)end
zOo[34]=function(aZ,aK,y,c,f8)iG(aZ,y-0.05,aK,y+0.05,c,0);c1(aZ,y-0.05,aK,y+0.05,1,c,{nl=f8,wh=3,dark=2})end
zOo[35]=function(aZ,aK,y,H)local b={}for f=0,6 do local aC=aZ+(aK-aZ)*f/6;for C,r in ipairs(f%2==0 and{aC,y,H,aC,y+0.1,H-4}or{aC,y+0.1,H-4,aC,y,H})do b[#b+1]=r end end
for C,r in ipairs({aK,y+0.1,H-4,aZ,y+0.1,H-4,aZ,y,H,aK,y,H})do b[#b+1]=r end
az(b);fj({aZ,y,H,aK,y,H,aK,y+0.1,H-4,aZ,y+0.1,H-4})
end
zOo[36]=function(aC,y,c)local h,m=_(aC,y,0)local b={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-c;if p%2==1 then i,e=e,i end;b[#b+1]=h+p;b[#b+1]=i;b[#b+1]=h+p;b[#b+1]=e end
ap.path(b)end
zOo[37]=function()local i,e={_(0.1,0.9,4)},{_(0.9,0.9,20)}for p=0,1 do ap.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={_(0.1,0.9,22)},{_(0.9,0.9,2)};ap.path({o[1],o[2]-p,v[1],v[2]-p})end
end
zOo[38]=function(n)bh(0.86,0.86,13);bh(0.62,0.92,12)ap.flag(0.5,0.4,24,14);gg(0.14,0.2,0.86,0.58,17,8);n3(0.5,0.58,7);c1(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
zOo[39]=function()ap.flag(0.42,0.42,40,10);eT(0.42,0.42,9,9,20,29,'dome')
oS(0.3,0.5,0.56,0.8,15,7,4)eA(0.1,0.16,0.88,0.6,18,2,8);bh(0.85,0.85,13);bh(0.1,0.9,12);return 46
end
zOo[40]=function()ap.redcross(0.42,0.34,46,13)eA(0.52,0.54,0.88,0.84,13,1,3);eA(0.14,0.16,0.74,0.54,36,4,6);ap.car(0.3,0.8,true);bh(0.12,0.78,11);return 56
end
zOo[41]=function()ap.redcross(0.4,0.4,30,11);eA(0.16,0.2,0.7,0.62,21,2,5);bh(0.84,0.7,15);bh(0.8,0.88,12);bh(0.4,0.86,10);return 40 end
zOo[42]=function()ap.car(0.5,0.88,true);ap.flag(0.36,0.36,24,13)iG(0.16,0.18,0.76,0.66,22);n3(0.46,0.66,8)c1(0.16,0.18,0.76,0.66,18,22,{dark=1});c1(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
zOo[43]=function()iG(0.14,0.56,0.86,0.8,11,0);ma(0.2,0.5,0.7,7,5);ma(0.55,0.85,0.7,7,5)
az({0.16,0.8,0,0.16,0.8,11});az({0.5,0.8,0,0.5,0.8,11});az({0.84,0.8,0,0.84,0.8,11})eA(0.14,0.16,0.6,0.4,14,1,5,3);bh(0.8,0.28,14);return 24
end
zOo[44]=function()ma(0.02,0.3,0.84,9,4);ma(0.34,0.62,0.84,9,4);ma(0.66,0.9,0.84,10,2);lZ(0.84)
local h,m=_(0.5,0.56,33)gg(0.4,0.36,0.6,0.56,40,12);ap.path({h-6,m-6,h-2,m-5,h-2,m,h-6,m-1,h-6,m-6,h-4,m-3,h-3,m-4});c1(0.4,0.36,0.6,0.56,14,40,{})gg(0.08,0.28,0.92,0.58,14,8);c1(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
zOo[45]=function()
local h,m=_(0.44,0.68,13);ap.path({h-7,m-4,h+5,m+3,h+5,m-5,h-7,m-12,h-7,m-4,h-7,m-12,h-1,m-3,h+5,m-5})gg(0.16,0.22,0.74,0.66,20,9);c1(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});bh(0.86,0.56,14);bh(0.6,0.88,11);return 36
end
end
Sim.ov=zOo error('',0)
