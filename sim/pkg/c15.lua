local zOo={}
do
local E,EA,Fd,Fr,G,I3,S,a,ae,ah,ak,d,de,fU,gY,iu,nR,p,s,tq,y,zZz=Sim.coldEnv[3881]()
zOo[1]=function(gw)local b,A=S(),de()local x=A.f
if not x then return{{'h',d(-8432)},{'t',d(-8433)}}end
if gw then
return{{'h',x.war and d(-8434)or d(-8435)},
{'t',x.war and d(-8436)
or d(-8437)},{'b',x.war and d(-8438)or d(-8439),Fd},{'b',d(-1537),function()s.back()end}}end
local e={{'h',x.war and d(-8440)or d(-8432)},
{'s',d(-8441)..G(gY(x.r))..(x.war and d(-8442)..x.n-1 ..d(-8443)or d(-8444)..a.money(y.wage(E.town(),tq[x.r]))..d(-825))},{'img',190,I3}}if not x.war then
e[#e+1]={'t',d(-8445)}e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}
e[#e+1]={'b',d(-8448),function()iu(180,20);b.did.drill=a.st.day
fU('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},Fr)end,nil,b.did.drill==a.st.day and d(-468)or b.town~=x.town and d(-8449)or nR(180,20)or nil}
e[#e+1]={'b',d(-8318),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-8450)
or d(-8451)}if x.med then e[#e+1]={'t',d(-8452)..G(ak:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-8453),ae}return e
end
local bp=x.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-8454)or d(-8455)}
e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}e[#e+1]={'b',d(-8456),EA,nil,bp>0 and ah(d(-8457),bp)or nil}
e[#e+1]={'b',d(-8458),function()s.go('front',true)end}return e
end
zOo[37]=function()a.st.mil,a.st.band=nil,nil;zZz.cm0,zZz.bK1,zZz.gw2=1,nil,nil end
end
do
local E,HW,Ia,Ie,J,M,a,aK,cd,d,da,eu,g6,hU,h_,k5,me,rz,s,y=Sim.coldEnv[3873]()
zOo[2]=function()local c,b=E.town(),a.st.hero
local t,ah=da(),k5(c)local e={{'h',d(-4345)}}if t.mech>0 then e[#e+1]={'r',d(-4365),t.mech}end
local bj
for j,w in ipairs(t.cars)do
local Z=w.t==c.id
bj=bj or Z
e[#e+1]={'img',Z and 168 or 70,function(B,B,m)local o=g6:get(w.m)hU(m,Z and 162 or 64)s.bold(16,m+7,a.T(o[1])..(j==t.car and d(-4366)or''),20)s.text(16,m+33,d(-4367)..w.c..'/10'..d(-4368)..o.kg..d(-4336)..(Z and''or' · '..y.name(a.st.towns[w.t])),17)
if not Z then return end
local h,bu=14,m+56
local function ct(aY,a0)s.btn(h,bu,148,46,aY,a0);h=h+152;if h>400 then h,bu=14,bu+52 end end
if w.c<9 then
if ah.made then ct(d(-4369)..a.money(rz(w)),function()cd(h_(w))end)end
if o.k~='boat'then ct(d(-4370),function()cd(Ia(w))end)
elseif aK(9)>0 then ct(d(-4371),function()eu(9);w.c=M(10,w.c+3)end)end
end
if j~=t.car then ct(d(-4372),function()t.car=j end)end
ct(d(-4325)..a.money(me(w)),function()s.ask(table.unpack({d(-4373)..a.T(o[1])..'?',a.F(d(-4374),a.money(me(w))),d(-830),function()return Ie(j)end}))
end)end}end
if not bj then e[#e+1]={'t',d(-4375)}end
if bj then
for B,n in ipairs(J.roadsOf(c.id))do
local as=n[1]==c.id and n[2]or n[1]
HW(e,n,as,y.name(a.st.towns[as])..': ')end
end
e[#e+1]={'b',d(-4348),s.link('cars'),nil,not ah.mart and d(-461)or nil}return e
end
end
do
local BQ,J,a,bi,fp,mz,tw,uP=Sim.coldEnv[3844]()
zOo[3]=function(j)local F={}for v=1,6 do local C=J.side(j,v);if C then F[#F+1]=C end end
return F
end
zOo[4]=function(j)local o=a.st.land:sub(j,j);return o~='s'and o~='l'and o~='m'end
zOo[5]=function(q,aQ,as,ig)local dC=q.land
local ap,eC,q9,al={[aQ]=0},as and{}or nil,{[0]={aQ}},0
local BU
if as then
local function Z(j)local h,m=J.xy(j);return h+m%2*0.5,m*0.866 end
local ce,cf=Z(aQ);local bb,a_=Z(as)local dn=((bb-ce)^2+(a_-cf)^2)^0.5
BU=function(j)local h,m=Z(j);local v=math.abs((bb-ce)*(cf-m)-(ce-h)*(a_-cf))/dn;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=al do
local e=q9[o]if e then
q9[o]=nil
for k=1,#e do
local j=e[k]if ap[j]==o then
if j==as then al=-1;break end
for v=1,6 do
local C=J.side(j,v)local r=C and tw[dC:sub(C,C)]if r then
if ig then
if ig[J.ekey(j,C)]then r=1 else r=r+BU(C)+bi(q.seed,51,j+C)%2+(J.river(j,C)and 3 or 0)end
end
local w=o+r
if not ap[C]or w<ap[C]then
ap[C]=w;if eC then eC[C]=j end
local p=q9[w];if not p then p={};q9[w]=p end
p[#p+1]=C
if w>al then al=w end
end
end
end
end
end
end
if al<0 then break end
o=o+1
end
return ap,eC
end
zOo[11]=function(co,m6,h,m,k)local lV,lW=h//k,m//k
local ar,iN=h%k,m%k
local function w(i,e)return bi(co,m6,i,e)%256 end
local al=w(lV,lW)*(k-ar)+w(lV+1,lW)*ar
local EH=w(lV,lW+1)*(k-ar)+w(lV+1,lW+1)*ar
return(al*(k-iN)+EH*iN)//(k*k)end
zOo[12]=function(q)local co,k=q.seed,J.w*J.h
local kj,F={},{}local jM,hJ={},{}for g=1,4 do jM[g]=bi(co,31,g)%3==0 and 1 or 0 end
jM[bi(co,32)%4+1]=2
for j=1,k do
local h,m=J.xy(j)local w=(fp(co,1,h,m,4)*2+fp(co,5,h,m,2))//3+14
hJ[1],hJ[2],hJ[3],hJ[4]=h,J.w-1-h,m,J.h-1-m
for g=1,4 do if hJ[g]<3 then w=w-jM[g]*(3-hJ[g])*26 end end
kj[j]=w
end
local hr,ot={},{}for j=1,k do
local h,m=J.xy(j)if kj[j]<92 and(h==0 or m==0 or h==J.w-1 or m==J.h-1)then hr[j]=true;ot[#ot+1]=j end
end
local Z=1
while ot[Z]do
for v=1,6 do local C=J.side(ot[Z],v);if C and not hr[C]and kj[C]<92 then hr[C]=true;ot[#ot+1]=C end end
Z=Z+1
end
for j=1,k do
local h,m=J.xy(j)local w,lw=kj[j],fp(co,2,h,m,3)F[j]=hr[j]and's'or w<80 and'l'or w>196 and'm'or w>168 and(lw>130 and'H'or'h')or lw>136 and'f'or'p'
end
local a3,am,d7={},0,0
for j=1,k do
if not a3[j]and F[j]~='s'and F[j]~='l'then
local p,g={j},1
a3[j]=j
while p[g]do
for v=1,6 do local C=J.side(p[g],v);if C and not a3[C]and F[C]~='s'and F[C]~='l'then a3[C]=j;p[#p+1]=C end end
g=g+1
end
if#p>d7 then am,d7=j,#p end
end
end
q.land=table.concat(F)return kj,a3,am
end
zOo[13]=function(bo,bC)if bC%3~=0 then return end
local m=bC//3
local qB=bo-m%2
if m<0 or m>=J.h or qB%2~=0 then return end
local h=qB//2
if h<0 or h>=J.w then return end
return m*J.w+h+1
end
zOo[14]=function(dW,hb,eQ,cc)
local v=hb%3==1 and 1 or-1
eQ[1],eQ[2],eQ[3]=uP(dW,hb+2*v)or 0,uP(dW-1,hb-v)or 0,uP(dW+1,hb-v)or 0
if cc then cc[1],cc[2],cc[3],cc[4],cc[5],cc[6]=dW,hb-2*v,dW-1,hb+v,dW+1,hb+v end
end
zOo[15]=function(q,kj)local co,dC=q.seed,q.land
local function oR(j)local o=dC:sub(j,j);return o=='s'or o=='l'end
local ki={}for j=1,J.w*J.h do
local o=dC:sub(j,j)if o=='m'or o=='h'or o=='H'then ki[#ki+1]={j,bi(co,41,j)%1000-(o=='m'and 400 or 0)}end
end
table.sort(ki,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local vR,hs,wu={},{},{}
local eQ,cc,zn={},{},{}local ih=0
for B,F0 in ipairs(ki)do
if ih>=6 then break end
local h,m=J.xy(F0[1])local dW,hb=2*h+m%2,3*m-2
local bx,iK,W={},{},false
for B=1,70 do
local K=(dW+8)*256+hb+8
bx[K]=true
mz(dW,hb,eQ,cc)if wu[K]and#iK>0 then W=true;break end
local bR=false
for g=1,3 do if eQ[g]>0 and oR(eQ[g])then bR=true end end
if bR then W=#iK>0;break end
local bb,a_,kV,o9
for g=1,5,2 do
local eT,cZ=cc[g],cc[g+1]if not bx[(eT+8)*256+cZ+8]then
mz(eT,cZ,zn)local O,fc,i,e=0,0,nil,nil
for p=1,3 do
local j=zn[p]
O=O+(j>0 and kj[j]or 300);fc=fc+1
if j>0 and(j==eQ[1]or j==eQ[2]or j==eQ[3])then if i then e=j else i=j end end
end
if i and e then
local w=O*4//fc+bi(co,43,eT,cZ)%40
if not kV or w<kV then bb,a_,kV,o9=eT,cZ,w,J.ekey(i,e)end
end
end
end
if not bb then break end
iK[#iK+1]=o9;iK[#iK+1]=K
dW,hb=bb,a_
end
if W and#iK>=8 then
ih=ih+1
for g=1,#iK,2 do
if not hs[iK[g]]then hs[iK[g]]=true;vR[#vR+1]=iK[g]end
wu[iK[g+1]]=true
end
wu[(dW+8)*256+hb+8]=true
end
end
q.riv=vR
J.riv=nil
end
zOo[16]=function(q,a3,u7)local P,dE,dJ={},0,0
for j=1,J.w*J.h do
if a3[j]==u7 and J.free(j)then
local h,m=J.xy(j)local hJ=(h==0 or m==0 or h==J.w-1 or m==J.h-1)and 1000000000 or 0
P[#P+1]={j,bi(q.seed,7,j)%1000000+hJ}dE,dJ=dE+h,dJ+m
end
end
table.sort(P,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local cu=J.idx(dE//#P,dJ//#P)local am,c8=P[1][1],9999
for B,u in ipairs(P)do
local v=J.dist(u[1],cu)*4+u[2]%4
if v<c8 and u[2]<1000000000 then am,c8=u[1],v end
end
local cb={am}for d1=6,2,-1 do
for B,u in ipairs(P)do
if#cb>=J.TOWNS then break end
local W=u[2]<1000000000 or d1==2
for B,t in ipairs(cb)do if J.dist(t,u[1])<d1 then W=false;break end end
if W then cb[#cb+1]=u[1]end
end
end
return cb
end
zOo[17]=function(q,bm)local G,g_,cz=q.towns,{},{}local function dv(i,e)if i>e then i,e=e,i end
local K=i*100+e
if cz[K]then return end
cz[K]=true
g_[#g_+1]={i,e,bm[i][e],0,{}}end
for i=1,#G do
local bZ,hY
for e=1,#G do
if e~=i then
if not bZ or bm[i][e]<bm[i][bZ]then hY,bZ=bZ,e
elseif not hY or bm[i][e]<bm[i][hY]then hY=e end
end
end
dv(i,bZ);dv(i,hY)end
local mG={}
local function ma(i)while mG[i]~=i do i=mG[i]end return i end
for i=1,#G do mG[i]=i end
for B,n in ipairs(g_)do mG[ma(n[1])]=ma(n[2])end
while true do
local qZ,tO,c8
for i=1,#G do
for e=i+1,#G do
if ma(i)~=ma(e)then
local v=bm[i][e]if not c8 or v<c8 then qZ,tO,c8=i,e,v end
end
end
end
if not qZ then break end
dv(qZ,tO);mG[ma(qZ)]=ma(tO)end
table.sort(g_,function(f,p)if f[3]~=p[3]then return f[3]<p[3]end if f[1]~=p[1]then return f[1]<p[1]end return f[2]<p[2]end)q.roads=g_
end
zOo[18]=function(q,n,ig)local aQ,as=q.towns[n[1]].cells[1],q.towns[n[2]].cells[1]
local B,eC=BQ(q,aQ,as,ig)local af,Z={},as
while Z do table.insert(af,1,Z);Z=eC[Z]end
if af[1]~=aQ then af={aQ,as}end
for g=1,#af-1 do ig[J.ekey(af[g],af[g+1])]=true end
n[5]=af
n[3]=(#af-1)*J.KM
end
zOo[19]=function(q)
J.graph=nil
for z=2,#q.towns do
if q.towns[z].rank>=3 then
local af=J.route(z,1,'foot')if af then for g=1,#af.legs do af.legs[g][4]=1 end end
end
end
J.graph,J.nets=nil,nil
end
zOo[20]=function(q,bm,k)local iH={1}while#iH<k do
local am,gb
for z,c in ipairs(q.towns)do
local bT=1000000
for B,o in ipairs(iH)do if bm[o][z]<bT then bT=bm[o][z]end end
if c.rank>=2 and bT<100000 and bT>(gb or 0)then am,gb=z,bT end
end
if not am then break end
iH[#iH+1]=am
end
for z,c in ipairs(q.towns)do
local bq,bT=1,1000000
for g,o in ipairs(iH)do if bm[o][z]<bT then bq,bT=g,bm[o][z]end end
c.nat=bq
end
for g,o in ipairs(iH)do q.towns[o].cap=true;q.towns[o].nat=g end
local F={}
for j=1,#q.land do
local o=q.land:sub(j,j)local bq=0
if o~='s'then
local bT=1000
for B,c in ipairs(q.towns)do local v=J.dist(j,c.cells[1]);if v<bT then bT,bq=v,c.nat end end
end
F[j]=tostring(bq)end
q.nat,q.nn=table.concat(F),#iH
end
zOo[69]=function(aQ,c1)local mC=J.reach(aQ)local j5
for z,c in ipairs(a.st.towns)do
if z~=aQ and mC[z]and a.Town.has(c,c1)and(not j5 or mC[z]<mC[j5])then j5=z end
end
if j5 then return j5,{mins=mC[j5]}end
end
end
do
local Bc,F5,GK,J,a,ag,bK,bi,bt,g9,hL,i_,jb,jm,lC,s5,sx,vO,y=Sim.coldEnv[3845]()
zOo[6]=function(c)if#c.cells>=4 then return false end
local am,tP
for B,o in ipairs(c.cells)do
for B,j in ipairs(J.near(o))do
if J.free(j)and not J.owner(j)then
local dm=true
for B,C in ipairs(J.near(j))do local D=J.owner(C);if D and D~=c.id then dm=false end end
local b=bi(a.st.seed,c.id,j)%1000
if dm and(not tP or b<tP)then am,tP=j,b end
end
end
end
if not am then return false end
if not c.rank and#c.cells>=2 and not c.wardBase then c.wardBase=#c.cells end
c.cells[#c.cells+1]=am
for B=1,36 do c.plots[#c.plots+1]=0 end
J.own=nil;y.touch(c)return true
end
zOo[7]=function(c,g)local dK=(g.cat=='prod')and 2 or(g.cat=='home')and 1 or 0
for B=1,2 do
local am,jl
for j=1,#c.plots do
local f=c.plots[j]local ox=f~=0 and jm(f)==0 and y.ownerOf(f)~=2
if f==0 or ox then
local C=(j-1)%36
local v=math.abs(2*(C//6)-5)+math.abs(2*(C%6)-5)+(j-1)//36*6
local l=(dK==0 and v or dK==2 and-v or math.abs(v-7))*4+bi(c.id,j,5)%7+(ox and 60 or 0)if not jl or l<jl then am,jl=j,l end
end
end
if am then return am end
if not hL(c)then return end
end
end
zOo[8]=function(c,k)local bp=k
for j=1,#c.plots do
if bp==0 then break end
local f=c.plots[j]local g=ag.list[f&63]if g and g.cap>0 and jb(f)==g9 and(y.ownerOf(f)~=2 or g.cap>8)then
local ad=g.cap-i_(f)if ad>bp then ad=bp end
if ad>0 then c.plots[j]=f+(ad<<8);bp=bp-ad end
end
end
a.st.outside=a.st.outside-(k-bp)y.touch(c)return k-bp
end
zOo[9]=function(c)
local co=a.st.seed
local function b(k)return bi(co,c.id,k,21)end
local gl,lw,kk,jd=J.around(c,'p'),J.around(c,'f'),J.around(c,'h'),J.around(c,'w')local function cR(z,k)for B=1,k do y.build(c,ag.by[z],true)end end
local n=c.rank
if n==4 then for B=1,3 do hL(c)end elseif n==3 then hL(c)end
if n==1 then
cR('farm',gl>0 and 1+b(1)%5 or 1)if jd>0 and b(2)%2==0 then cR('fishery',1+b(4)%2)end
if lw>0 and b(3)%2==0 then cR('sawmill',1)end
if b(5)%4==0 then cR('workshop',1)end
elseif n==2 then
cR('farm',1+b(3)%3);cR('workshop',2+b(1)%4)if lw>0 then cR('sawmill',1)end
if jd>0 then cR('fishery',1)end
if kk>0 and b(2)%2==0 then cR('mine',1)end
if y.rail(c)then cR('factory',1+b(4)%2)end
elseif n==3 then
cR('farm',b(3)%3);cR('workshop',3+b(4)%4);cR('factory',3+b(1)%4)if kk>0 and b(2)%2==0 then cR('mine',1)end
else
cR('workshop',6);cR('factory',15+b(1)%4)end
for B=1,200 do if not y.week(c,true)then break end end
for j=1,#c.plots do
if c.plots[j]==0 then
local n=bi(co,c.id,j,62)%100
if n<(#c.plots>72 and 30 or 9)then
local Q=n%3==0 and ag.by.workshop or 1+bi(co,c.id,j,63)%2
c.plots[j]=bt(Q,lC,bi(co,c.id,j,64)%11,0,n<4 and 0 or 1+n%4)end
end
end
y.touch(c)if y.scan(c).free<#c.plots//12 then
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]local n=bi(co,c.id,j,65)%100
if g and g.cap>0 and n<14 then
a.st.outside=a.st.outside+i_(f)
c.plots[j]=n<5 and 0 or bt(f&63,lC,0,0,n<10 and 0 or 1+n%4)end
end
y.touch(c)end
local o=y.scan(c)c.folk,c.biz,c.gov=o.res*300,o.jobs*500,o.res*100
a.st.world=0;a.st.worldBig=-1
c.rank=nil
end
zOo[21]=function(c)local b=a.st.hero
local am
for j=#c.plots,1,-1 do
local f=c.plots[j]local g=ag.list[f&63]if g and g.cap>0 and jb(f)==g9 and y.ownerOf(f)==0 and not(b and b.home and b.home.town==c.id and b.home.plot==j)and(not am or f&63<c.plots[am]&63)then am=j end
end
if not am then return end
a.st.outside=a.st.outside+i_(c.plots[am])c.plots[am]=0
y.touch(c)if a.People and b then a.People.closed(c,am)end
return am
end
zOo[22]=function(c,Q,bD,i1,Z)local g=ag.list[Q]local j=Z or bK(c,g)or g.cat~='home'and i1~=2 and GK(c)
if not j then return end
c.plots[j]=bD and bt(Q,g9,0,i1 or(g.pub and 1 or 0),4+bi(a.st.seed,c.id,j,61)%7)or bt(Q,s5,ag.weeks(g),i1 or(g.pub and 1 or 0))y.touch(c)return j
end
zOo[23]=function(c,k)local bp=k
for j=#c.plots,1,-1 do
if bp==0 then break end
local f=c.plots[j]
local g=ag.list[f&63]if g and g.cap>0 and jb(f)==g9 then
local F=i_(f)if F>bp then F=bp end
if F>0 then c.plots[j]=f-(F<<8);bp=bp-F end
end
end
a.st.outside=a.st.outside+(k-bp)y.touch(c)end
zOo[24]=function(c,bL)local al=bL<150 and 1 or bL<600 and 2 or bL<2000 and 3 or 4
if bL>=2500 and a.year()>=ag.list[ag.by.block].from then al=5 end
local n=bi(a.st.seed,c.id,y.scan(c).cap,33)%10
local Q=n<5 and al or n<8 and al-1 or al-2
return Q<1 and 1 or Q,al
end
zOo[25]=function(c,Q)for cX=1,Q-1 do
for j=#c.plots,1,-1 do
local f=c.plots[j]if f&63==cX and jb(f)==g9 and y.ownerOf(f)==0 then
c.plots[j]=sx(f-cX+Q,a.st.hero and 10 or 4+bi(a.st.seed,c.id,j,61)%7)y.touch(c)return true
end
end
end
end
zOo[26]=function(c,o,dY,fh)local Q,al=F5(c,o.res+fh)
if not dY then
for cX=al,1,-1 do if vO(c,cX)then return ag.list[cX].cap end end
if(o.up[Q]or 0)>0 then return end
end
local ap=y.cost(c,ag.list[Q])*3//5
if not dY and c.folk<ap then return end
local aG,ad=o.cap,0
local nb=o.free<=#c.plots//10 and#c.cells>=(c.id==1 and 4 or 2)
if nb and Bc(c,al)then ad=y.scan(c).cap-aG
elseif not y.build(c,Q,dY)then
if not Bc(c,al)then return end
ad=y.scan(c).cap-aG
elseif dY then ad=ag.list[Q].cap end
if not dY then a.pay({c.id,'folk'},'world',ap,'build')end
return ad
end
end
do
local a,d=Sim.coldEnv[3862]()
zOo[10]=function(bp)return{{'h',d(-805)},{'t',a.F(d(-806),bp or'')}}end
end
do
local E,a=Sim.coldEnv[3846]()
zOo[27]=function(aH,aA)local q=a.st
q.day=84
aA=aA or{}local b={town=aH,age0=aA.age or 17,day0=q.day,cash=300,bank=0,health=100,energy=100,food=80,
mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[aH]=true},shifts=0,hurt={},sex=aA.sex or 1,n=aA.n,s=aA.s,name=aA.name,look=aA.look,stats=aA.stats or{4,4,4,4,4,4},traits={}}q.hero=b
if b.health>E.top()then b.health=E.top()end
if a.People then a.People.family(b,q.towns[aH])end
return b
end
end
do
local ex,h3=Sim.coldEnv[3848]()
zOo[28]=function()ex.day,ex.h,ex.t=-1,nil,nil;h3.day,h3.h=-1,nil end
end
do
local a,jN,oW,y=Sim.coldEnv[3853]()
zOo[29]=function(c,n,ae)local P={}for j=1,#c.plots do
if y.isOpen(c,j)then
local g,f=y.at(c,j)if ae and g.cap>0 and y.numOf(f)>0 or not ae and g.jobs>0 then P[#P+1]=j end
end
end
return#P>0 and P[n%#P+1]or 0
end
zOo[30]=function(b,c)local n=a.hash(a.st.seed,c.id,77)local ae=jN(c,n,true)local kd=n//7%#oW+1
b.fam=kd
local aK=math.max(17,b.age0 or 17)
local i,e,db=aK+21+n%9,aK+24+n//13%9,72+n//29%14
if i<=db then b.pp[#b.pp+1]={f=true,n=n//3%12+1,s=kd,age=i,town=c.id,rel=80,met=a.st.day,lent=0,kin=1,home=ae,work=i<62 and jN(c,n//11,false)or 0}end
if e<=db then b.pp[#b.pp+1]={f=false,n=n//5%12+1,s=kd,age=e,town=c.id,rel=80,met=a.st.day,lent=0,kin=2,home=ae,work=e<62 and jN(c,n//17,false)or 0}end
if ae>0 then b.home=b.pp[1]and{town=c.id,plot=ae,kin=true}or{town=c.id,plot=ae,rent=true,owe=0}end
end
end
do
local a,zZz=Sim.coldEnv[3868]()
zOo[31]=function()if zZz.mZ0~=a.st then zZz.kv1,zZz.mZ0,zZz.mT2={},nil,nil end end
end
do
local DY,E,G,I,M,N,R,V,X,a,ah,at,b6,bQ,bh,bx,d,f2,fT,fU,jJ,jo,oB,od,qI,s,vm,wW,wX,y,zg,zh,zZz=Sim.coldEnv[3875]()
zOo[32]=function()zZz.cS1,zZz.eg2,zZz.rI3,zZz.cm0=nil,0,nil,1;a.Plan.running=nil end
zOo[46]=function(c,C)return N(2*R,E.pay(c,1)//6*C[6]//10)end
zOo[49]=function(c)local F,dg,hn,_={},{},a.month(),a.st.day
for g=1,24 do
local j=a.hash(a.st.seed,_,c.id*37+g,981)%#wW+1
if not dg[j]then
dg[j]=true
local l=wW[j]local A,bX=tonumber(l:match('^%d+'))or 0,l:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and hn>=i and hn<=e or i>e and(hn>=i or hn<=e))and(l:sub(1,1)=='d')==(#F==3)and(not bX or y.count(c,bX)>0)then
F[#F+1]=j
if#F==4 then break end
end
end
end
return F
end
zOo[50]=function(c,aM)return aM+(y.count(c,'police')>0 and 8 or 0)-E.q(6)*2-E.q(3)*2 end
zOo[51]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bQ()local e={{'h',d(-5671)},{'s',y.name(c)..d(-5672)},
{'t',r.gig==q.day and d(-5673)or d(-5674)}}
for B,j in ipairs(vm(c))do
local C=wX:get(j)local v=C[8]local fC=v and bx(c,v[2])e[#e+1]={'s',G(C[2])..' '..a.span(C[4])..d(-5675)..C[5]..' · '..G(qI:get(C[3])[4])..(v and d(-5676)..(fC<12 and d(-5677)or fC<22 and d(-5678)or d(-5679))or'')}
e[#e+1]={'b',G(C[1]),function()zg(j)end,d(-5680)..at(zh(c,C)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-5681),function()zg(j,true)end}end
end
local Av=y.find(c,'odd')
if#Av>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-5682)}for B,j in ipairs(Av)do
local an,r=V.can(V.by.odd,j),V.season(c,j)e[#e+1]={'b',G(r[3]),function()V.run(V.by.odd,j);jo()end,G(y.at(c,j).name)..' · '..at(V.ODD*r[5]//100)..((r[9]or 0)>0 and d(-5683)or''),an}
end
end
return e
end
zOo[52]=function(c6,k,aR)if k>0 then
if c6~='world'then k=M(k,N(0,a.st.towns[c6[1]][c6[2]]))end
if k>0 then a.pay(c6,'hero',k,aR)end
elseif k<0 then
k=-M(-k,N(0,a.st.hero.cash))if k<0 then a.pay('hero',c6,-k,aR)end
end
return k
end
zOo[53]=function(k)local b=a.st.hero
k=M(100,b.skill+k)-b.skill
if k<=0 then return''end
b.skill=b.skill+k
return' '..fT(b.job and jJ(a.st.towns[b.job.town],b.job.plot))..' +'..k..'.'end
zOo[54]=function(bI)return bI<35 and 0 or bI<60 and 1 or bI<85 and 2 or 3 end
zOo[55]=function(z,eK,bR)
local h6=a.Games
if h6 and h6[z]then return h6[z](eK,bR)end
local b=a.st.hero
bR(X(20+b.skill*2//5+E.q(tonumber(DY:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
zOo[56]=function(l,Q,av,b3)zZz.cS1={s=l,k=Q,g=av,t=b3}s.go('work_done')end
zOo[57]=function(j,gl)local q,b,c,r=a.st,a.st.hero,E.town(),bQ()local C=wX:get(j)if E.held(b)then return a.note(E.held(b))end
if r.gig==q.day then return a.note(d(-5663))end
if b.energy<C[5]+6 then return a.note(d(-5664))end
if q.min+C[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,b.energy=q.day,q.min+C[4],b.energy-C[5]
E.fx({food=-5})local function bR(bI)local l=gl and 1 or f2(bI)local v=C[8]local k=b6({c.id,'biz'},zh(c,C)*({25,75,100,135})[l+1]//100,'gig')local av=k>0 and ah(d(-5665),at(k))or d(-5666)
av=av..(l>0 and od(l)or'')if l==3 then
E.fx({mood=6})if not v then bh(2);av=av..d(-5661)end
end
if v then
if a.rnd(100)<=bx(c,v[2]+(l==0 and 14 or l==3 and-8 or 0))then av=av..d(-5667)..(I.caught(c,v[1],v[3],v[4])or'')
else av=av..d(-5668)end
end
a.news({'1Ob','1Ob'},c.id,C[1])oB(l,C[3],gl and d(-5670)..' '..av or av,G(C[1]))
end
if gl then return bR(0)end
fU(C[3],{lv=b.skill>=45 and 3 or b.skill>=15 and 2 or 1,dark=C[8]and true or nil},bR)end
end
do
local CK,Cs,E,EW,J,Jh,M,N,R,S,U,X,a,aS,aa,aj,au,bh,bv,bw,d,e6,fR,fU,fi,fm,fn,gI,gz,h1,hQ,jc,nE,oD,oN,pL,qh,rg,rm,s,vB,xe,y,zi,zZz=Sim.coldEnv[3878]()
zOo[33]=function()local o=a.st and a.st.civ
if not o then return end
if o.of then oN(a.st.towns[o.of.c])end
o.of,o.camp,o.app,o.hunt,o.trail,o.dirt,o.honor=nil,nil,nil,nil,{},0,0
end
zOo[58]=function(b2)return s.tabs(b2,zZz.cm1,function(g)zZz.cm1=g;nE[zZz.BX2]=g end)end
zOo[59]=function(t,g,h,m)local r=fR:get(g)for B,p in ipairs(r.sign)do
local f={}for j=1,#p,2 do f[j],f[j+1]=h+p[j],m+p[j+1]end
t:polyline(f)end
for B,p in ipairs(r.solid)do s.fill(h+p[1],m+p[2],p[3],p[4])end
end
zOo[60]=function()
Cs('great')local q,b,o=a.st,S(),fm()local c=E.town()local e={{'h',d(-7250)},{'s',d(-7386)},{'img',66,function(t,h,m,r)local g=0
for z in('dam light crane mast star stat park'):gmatch('%S+')do qh(t,z,h+34+g*64,m+36);g=g+1 end
s.fill(h,m+60,r,2)end}}local t=zZz.pD6 and o.gw[zZz.pD6]if t then
local r=fR:get(t.k)local n4=q.towns[t.c]e[#e+1]={'t',a.T(r[1])..(t.nm and' «'..E.name()..'»'or'')..' · '..y.name(n4)..(t.e and d(-7387)..t.e or d(-7388)..t.y)}
e[#e+1]={'bar',d(-7389),t.e and 100 or M(99,t.p*10//r[2])}e[#e+1]={'t',d(-7390)..zi(t.k)}e[#e+1]={'r',d(-7391),a.money(r[2]*bv(n4,100))}if t.e then
e[#e+1]={'r',d(-7392),a.money(pL(t))..d(-825)}
e[#e+1]={'bar',d(-6754),(t.q or 10)*10,t.q or 10}if(t.q or 10)<4 then e[#e+1]={'s',d(-7393)}end
end
e[#e+1]={'r',d(-7394),t.me..d(-1751)}
e[#e+1]={'s',t.me>=25 and d(-7395)or a.F(d(-7396),a.money(40*R))}
if not t.e then
local aB=(6+fn(n4))*R
e[#e+1]={'b',d(-537),function()gI(300,26);t.day=q.day;t.me=t.me+1
a.pay({n4.id,'gov'},'hero',M(aB,N(0,n4.gov)),'wages')if b.skill<40 then b.skill=b.skill+1 end
a.note(a.F(d(-7397),a.money(aB))..a.T(e6:get('shift')[a.rnd(3)]))
aS(t,15)if not t.e and a.rnd(5)==1 then aj.push('gw'..a.rnd(3),{c=t.c,w=t.k})end
end,d(-7398),b.town~=t.c and d(-7399)..y.name(n4)..'.'or t.day==q.day and d(-7400)or oD(300,30)}
e[#e+1]={'b',d(-7401),function()zZz.gX0,zZz.zf3=0,t;s.go('cvsum','great')end}end
e[#e+1]={'b',d(-7402),function()zZz.pD6=nil end}return e
end
e[#e+1]=jc({d(-7403),d(-7404),d(-7405)})
if zZz.cm1>3 then zZz.cm1=1 end
if zZz.cm1==3 then
local r=au.works and au.works()or{}for g=2,#r do e[#e+1]=r[g]end
return e
end
if zZz.cm1==1 then
e[#e+1]={'s',d(-7406)}
if#o.gw==0 then e[#e+1]={'t',d(-7407)}end
for g=#o.gw,1,-1 do
local p=o.gw[g]local r=fR:get(p.k)e[#e+1]={'b',a.T(r[1])..' · '..y.name(q.towns[p.c]),function()zZz.pD6=g end,p.e and d(-7408)..p.e or M(99,p.p*10//r[2])..'%'}end
else
local ap=600*R
e[#e+1]={'t',y.name(c)..a.F(d(-7409),a.money(ap))}
local an=CK(c.id)and d(-7410)or b.mayor~=c.id and bh(c.id)<25 and d(-7411)or oD(0,nil,ap)
for g in xe:gmatch('%S+')do
if gz(c,g)then
local r=fR:get(g)e[#e+1]={'b',a.T(r[1]),function()h1(a.T(r[1])..'?',a.F(d(-7412),zi(g),a.money(r[2]*bv(c,100)),a.money(ap)),d(-7404),function()
hQ(c,ap,'plans','biz')local p=fi(c,g)p.me=15;aS(p,120);bh(c.id,8)zZz.pD6=#o.gw
return d(-7413)end)end,nil,an or nil}end
end
end
return e
end
zOo[71]=function(z,k)if k and k~=0 then return a.Self.fame(z,k)end
local b=S()return b.fame and b.fame[z]or 0
end
zOo[72]=function(aF,fA,mx)local b=S()if a.st.min+aF>a.DAY then return d(-466)end
if fA and b.energy<fA then return d(-467)end
if mx and b.cash<mx then return a.F(d(-256),a.money(mx))end
end
zOo[73]=function(c)return a.Law and a.Law.wanted and a.Law.wanted(J.natOf(c))or false end
zOo[74]=function(c)local b=S()local bX=(b.vet or b.army)and 35 or 45
return{{d(-7213),b.edu>=1},{a.F(d(-7214),bh(c.id),bX),bh(c.id)>=bX},{d(-7215),b.shifts>=156},{d(-7216),b.home~=nil and b.home.town==c.id},
{d(-7217),not(b.traits and b.traits.record)},{d(-7218),not Jh(c)},{a.F(d(-7219),a.money(rm(c))),b.cash>=rm(c)}}end
zOo[75]=function(c)local b,o=S(),fm()local rE=0
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel>=50 and rE<5 then rE=rE+1 end end
local bI=X(bh(c.id)*2//5+b.edu*5+(E.q(5)+5)*2+b.skill//12+rE*3-((b.traits and b.traits.record)and 14 or 0)+(o.camp and o.camp.pts or 0),5,96)local n=o.t[c.id]
return bI*100//(bI+42+a.hash(a.st.seed,c.id+(n and n.e or 0),78)%33)end
zOo[76]=function()local q,b,o=a.st,S(),fm()local c=E.town()if b.mayor==c.id then return au.office()end
local e={{'h',d(-5759)..' · '..y.name(c)}}if not y.has(c,'office')then
local z=J.nearest(c.id,'office')e[2]={'t',d(-7224)
..(z and' '..y.name(q.towns[z])..'.'or'')}return e
end
local ab,aA=U.mayor(c)local x=bh(c.id)e[#e+1]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.8,aA)s.bold(h+100,m+12,d(-2157)..ab,20)s.text(h+100,m+44,d(-7225),16);s.text(h+100,m+64,d(-7226),16)
end}e[#e+1]={'bar',x<0 and d(-404)or d(-7227),x<0 and-x or x}e[#e+1]={'bar',d(-7228),vB(c)}e[#e+1]={'b',d(-7229),function()gI(120,10);o.sp=q.day
fU('speech',{town=c.id,q=5},function(bI)if b.skill<60 then b.skill=b.skill+1 end
a.note(a.F(d(-7230),bh(c.id,2+bI//12)))end)end,d(-7231),o.sp==q.day and d(-7232)or oD(120,10)}
local tC=(18+fn(c)*8)*R
e[#e+1]={'b',d(-7233),function()o.ad=q.day;hQ(c,tC,'ads','biz')a.note(a.F(d(-7234),bh(c.id,12)))
end,a.money(tC),o.ad and q.day-o.ad<3 and d(-7235)or oD(0,nil,tC)}local ey=o.camp
if ey and ey.c==c.id then
e[#e+1]={'t',a.F(d(-7236),N(0,ey.day-q.day))}
else
local P=EW(c)local an=ey and d(-7237)or b.mayor and d(-7238)or o.run and q.day-o.run<168 and a.F(d(-7239),168-q.day+o.run)
for B,g in ipairs(P)do if not an and not g[2]then an=d(-7240)..g[1]..'.'end end
e[#e+1]={'b',d(-7241),function()h1(d(-7242),a.F(d(-7243),vB(c)),d(-7244),function()hQ(c,rm(c),'deposit','gov')o.run,o.camp=q.day,{c=c.id,day=q.day+28,pts=0,deb=q.day+12}
bw({'1nD','1nD'},0,aa.pairs(aA))end)end,d(-7246)..a.money(rm(c)),an or nil}e[#e+1]={'s',d(-7247)}
for B,g in ipairs(P)do e[#e+1]={'s',(g[2]and'+ 'or'- ')..g[1]}end
end
local t={'g',{d(-7248),s.link('work')},{d(-7249),function()zZz.gX0=0;s.go('cvsum','gift')end},{d(-7250),s.link('great')}}
if rg()then t[#t+1]={d(-7251),s.link('stance')}end
e[#e+1]=t
return e
end
end
do
local EL,Gr,J,a,ag,bk,km,nw,pL,y=Sim.coldEnv[3880]()
zOo[34]=function(c,Q,...)
local g=ag.list[Q]if g and nw[g.id]and a.st and a.st.tl and bk.dry(c,g.id)then return end
local i1=select(2,...)if i1~=2 and not bk.allow and bk.gone(c)then return end
return EL(c,Q,...)end
zOo[35]=function(c,k)local n=a.st and a.st.tl and a.st.tl[c.id]
local o=y.scan(c)if n and not bk.forced and km(o)then
local ax=o.res-pL(c,n)if ax<=0 then return end
if k>ax then k=ax end
end
return Gr(c,k)end
zOo[36]=function()local k,bx={},{}for B,c in ipairs(a.st.towns)do local g=J.natOf(c);if not bx[g]then bx[g]=true;k[#k+1]=g end end
if#k<2 then k[#k+1]=k[1]%#J.NATIONS+1 end
return k
end
end
do
local a,zZz=Sim.coldEnv[3883]()
zOo[38]=function()zZz.f70=nil;if a.st then a.st.way=nil end end
end
do
local a,aa,ai,fy,g1,nM,qW=Sim.coldEnv[3885]()
zOo[39]=function()local q=a.st
local c,b=q and q.ties,q and q.hero
if not c or not b or c.d0==b.day0 then return end
local x,kf,lQ=fy(c.f),g1('f'),g1('e')if kf then kf.lt=nil end
if lQ then lQ.lt=nil end
if x and(x.cl or 0)>=35 then c.fl={f=x.f,n=x.n,s=x.s,age=qW(x),c=b.town,m=c.pm and c.pm:match('^%S+')or(aa.pairs({f=c.pf,n=c.pn or 1,s=1})),v=nM(5,60)}end
c.d0,c.f,c.e,c.eh,c.fn,c.en=b.day0,nil,nil,nil,q.day+120+ai(200),q.day+200+ai(300)end
end
do
local G,IF,M,a,ag,ak,c3,cG,d,dA,fw,gq,oa,pV,rH,s,y,zZz=Sim.coldEnv[3886]()
zOo[40]=function()local q=a.st
local b=q and q.hero
if not b then return end
local H,L,g=dA(),rH(),ag()H.tr={}for C=1,M(4,#L)do
local u=L[a.hash(q.seed,q.day,C)%#L+1]local kb=G(u.n)==G(pV(b))for B,p in ipairs(H.tr)do kb=kb or p.n==u.n end
if not kb then H.tr[#H.tr+1]={n=u.n,f=u.f,b=u.b,d=u.d,k=u.k,w=u.w}end
end
if zZz.uO1 then return end
for j=#g.worlds,1,-1 do if g.worlds[j].seed==q.seed or j<#g.worlds-6 then table.remove(g.worlds,j)end end
g.worlds[#g.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=y.pair(q.towns[1])}
oa()end
zOo[80]=function(b3,aE,a0,q)return{'img',62,function(t,h,m,r)s.round(h,m,r,56)if a0 then s.foot(h,m,r,56);s.hit(h,m,r,56,a0);s.chevron(h+r-14,m+28)end
if q~=nil then gq(t,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,c3(b3,18,r-36),18)
s.text(h+10,m+30,c3(aE,15,r-36),15)end}end
zOo[81]=function(g)local P=ak:get(21)if not g then
return{{'h',d(-10061)},{'img',560,function(B,h,m,r)local br=(r-8)//2
for j,v in ipairs(P)do
local bb,a_=h+(j-1)%2*(br+8),m+(j-1)//2*56
s.round(bb,a_,br,50);s.foot(bb,a_,br,50)s.bold(bb+8,a_+3,c3(G(v[1]),17,br-14),17)s.text(bb+8,a_+27,c3(G(v[2]),14,br-14),14)s.hit(bb,a_,br,50,fw(j))end
end}}end
local e,b={{'h',G(P[g][1])}},a.st and a.st.hero
local cQ,ls=b and not b.dead,0
for j,l in ipairs(ak:get(g))do
if g>1 then e[#e+1]={'t',cG(G(l))};e[#e+1]={'gap',8}else
local bR=cQ and IF(j,b)e[#e+1]={'img',30,function(t,h,m)t:rect(h,m+2,20,20)if bR then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,cG(G(l[1])),20)end}if not bR and ls<4 then e[#e+1]={'s',cG(G(l[2]))}end
if not bR then ls=ls+1 end
end
end
e[#e+1]={'g',{d(-10062),fw(nil)},{d(-10063),fw(g%#P+1)}}return e
end
end
do
local a,ai=Sim.coldEnv[3887]()
zOo[41]=function()local q=a.st
local H,b=q and q.dr,q and q.hero
if not H or not b or H.d0==b.day0 then return end
local v=H.d
if v and(v.st or v.k==2)then H.d,H.ask=nil,nil end
if H.d then H.d.did,H.d.since=-99,q.day end
H.d0,H.past,H.free=b.day0,{},nil
H.o={inc=H.o.inc,left=H.o.left}H.z={none=ai(2)==1 or nil,w=q.day+500}end
end
do
local a=Sim.coldEnv[3888]()
zOo[42]=function()local H=a.st and a.st.ech;if H then a.st.ech={e=H.e,ed=H.ed,done=H.done}end end
end
do
local G,a=Sim.coldEnv[3895]()
zOo[43]=function(b)local C=b.job
if not C then return end
b.posts=b.posts or{}local L=b.posts
local eC=L[#L]local g=G.at(a.st.towns[C.town],C.plot)if not g or eC and eC.k==g.id and eC.tier==C.tier and eC.town==C.town and eC.plot==C.plot then return end
if#L==10 then table.remove(L,1)end
L[#L+1]={town=C.town,k=g.id,plot=C.plot,tier=C.tier,day=a.st.day}end
zOo[44]=function(q)local b=q.hero
if not b then return end
b.sinceBio=b.sinceBio or q.day
b.startTown=b.startTown or b.town
b.settled=b.settled or(b.home and b.home.town or b.town)
end
end
do
zOo[45]=function(q)local b=q.hero
if not b.accounts then b.accounts,b.booksFrom={},q.day end
q.level=q.level or 2
end
end
do
local V,a,d,o0,xj,y=Sim.coldEnv[3852]()
zOo[47]=function(c,j)local g,A,m=y.at(c,j),a.month(),a.year()for k=1,#xj-1 do
local Aj,r,db=xj[k]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(Aj)//100,tonumber(Aj)%100
if(r=='any'or g.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and m<=tonumber(db)then return o0:get(k),k end
end
return o0:get(o0.n),o0.n
end
zOo[48]=function(b,c,j)local g=y.at(c,j)if g.season and a.winter()and select(2,V.season(c,j))==o0.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,c.id*1000+j,31)%100>=60 then return d(-579)end
end
end
do
local Bf,E,G,a,ak,d,f9=Sim.coldEnv[3869]()
zOo[61]=function(w,i)return(G(w):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(f9(i))end))end
zOo[62]=function(i,j)if j==3 then return a.F(d(-2810),i.tpl==6 and 20 or 18)end
return Bf(ak:get('req'..i.tpl)[j+1],i)end
end
do
local D6,DG,R,S,a,aa,d,j_,pe,y=Sim.coldEnv[3870]()
zOo[63]=function(w,i)local l=type(w)=='table'and a.T(w)or d(w)if not l:find('[{<$]')then return l end
if l:find('{',1,true)then
local ab=i and(i.n or i.name)and(aa.name(i):match('^%S+'))or''local dY,bA=pe(ab,i and i.f)local c=a.st.towns[S().town]
l=l:gsub('{([ngvc])}',function(g)return g=='n'and ab or g=='g'and dY or g=='v'and bA or y.name(c)end)local dX=i and i.f
l=l:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return dX and m or h end)end
if l:find('<',1,true)then
local dX=S().sex==2
l=l:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return dX and m or h end)
end
return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[64]=function(u)if u.luck then return{s={6},d=50-u.luck,dom='money'}elseif u.try==0 then return{sk='job',d=-10,dom='work'}elseif u.also then return{s={u.try,u.also},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}
elseif u.try then return{s={u.try},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}end
end
zOo[65]=function(z)local o,k=z:byte(1),tonumber(z:match('%d+'))if o==118 and k then
local w=D6:get(k)if not w then return end
local e=z:sub(-1)=='b'return{t=w[1],x=w[e and 4 or 2],o=w[e and 5 or 3]}
elseif o==114 and k then
local u=DG:get(k)return u and{t={'0uA','0uA'},x=u[1],o={u[2],u[3]}}end
return j_:get(z)end
zOo[66]=function()local p=a.st.scenes;local u=p and p[1];return u and u.a end
end
do
local a,aj,d,nh,zo=Sim.coldEnv[3874]()
zOo[67]=function()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
zOo[68]=function()local aX=zo()local e={{'h',d(-4707)},{'t',d(-4708)}}
local fX={}for g in pairs(aX.on)do fX[#fX+1]=g end
table.sort(fX)for B,g in ipairs(fX)do
local u=aX.on[g]local v=aj.defs[u.id]local W,b3=pcall(nh,v and v.t,u.a)local D=v and v.o and v.o[u.i]local G7,aY=pcall(nh,D and D[1]or'',u.a)e[#e+1]={'b',W and b3 or u.id,function()aX.on[g]=nil;aX.no[g]=true end,nil}
e[#e+1]={'s',G7 and aY or''}end
if#fX==0 then e[#e+1]={'t',d(-4709)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aX.off and d(-4710)or d(-4711),function()aX.off=not aX.off or nil end}return e
end
end
do
local aU,fg,tf,wT=Sim.coldEnv[3855]()
zOo[70]=function(Ik,l,fT)local function n(g,k)return l and fg(l,990+g,k)or aU.rollHero(k)end
local x=Ik==2
local function e1(g,c)return c[n(g,#c)]end
local fq=x and e1(1,{6,7,8,9,10,14,15,16,7,14})or e1(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local E0=wT[fT]and n(13,4)>1 and wT[fT]or x and e1(10,{1,4,3,6,4})or e1(10,{1,2,3,5,6,2})local IW=tf[fT]and n(14,5)<=(fT==24 and 4 or 2)and not(x and tf[fT]==4)and tf[fT]or n(11,3)==1 and(x and e1(12,{2,9,6,3,9})or e1(12,{2,3,4,5,2,12}))or 1
return table.concat({x and e1(2,{1,2,4,5,7,8})or n(2,8),fq,n(3,3),x and e1(4,{1,2,4,4,6,5})or e1(4,{1,2,3,5,6,1}),x and e1(5,{2,5,1,4,2})or n(5,6),x and e1(6,{1,2,5,1,4})or n(6,6),x and e1(7,{1,2,3,3,4,6})or e1(7,{1,2,4,5,1,6}),x and 1 or n(8,2)==1 and 1 or n(9,9),E0,IW,n(15,7),n(16,2)==1 and 1 or n(17,6)},'.')
end
end
do
local fk=Sim.coldEnv[3879]()
zOo[77]=function(bq)return fk.case(bq)~=nil end
end
do
local G,a,ca,d,f8,hG,qa,s,sn,vH,y,zZz=Sim.coldEnv[3892]()
zOo[78]=function(i)if not(i and i.t and a.st.towns[i.t])then return f8()end
local c=a.st.towns[i.t]local g,f=y.at(c,i.i)if not g then return f8()end
if ca.razing(c,i.i)then return{{'h',G(g.name)},{'t',a.F(d(-12673),c.rz[i.i][1])}}end
local cl=y.ownerOf(f)==2
local aA=cl and'hero'or'gov'local t7=not cl and y.condOf(f)>0 and(g.cat=='care'or g.id=='church'or g.id=='park')if zZz.oz1.key~=c.id*1000+i.i then zZz.oz1={key=c.id*1000+i.i,n=3}end
local o=hG(c)[zZz.oz1.n]local e={{'h',a.F(d(-12674),G(g.name))},
{'s',(cl and d(-12675)or d(-12676))
..(t7 and d(-12677)or'')},{'h',d(-12678)}}ca.crewRows(e,c,qa(c,g),zZz.oz1.n,function(k)zZz.oz1.n=k end,aA)e[#e+1]={'r',d(-12665),a.F(d(-12679),vH(g,o))}
e[#e+1]={'b',a.F(d(-12680),a.money(ca.price(o,qa(c,g),aA=='hero'))),function()s.back();sn(c,i.i,g,zZz.oz1.n)end}return e
end
end
do
local E,G,S,a,aa,ah,bZ,c3,d,eR,f4,fO,gR,gk,rU,s,u8,wM,yD=Sim.coldEnv[3871]()
zOo[79]=function()local q,b,x=a.st,S(),ah()local e={{'h',d(-4022)},{'t',d(-16523)},{'gap',6}}if not b.dead then return e end
local p=gk()for B,j in ipairs(f4.heirs())do
local g=type(j)=='number'and x.kids[j]or nil
local bm=j=='far'and yD()or nil
local m9=g and c3(g).st or bm and bm.st or u8(p)local a5=g and eR(g)or bm and bm.age or p.age
local ab
if g then ab=gR(g)elseif bm then fO.f,fO.n=bm.f,bm.n;ab=bZ(fO)else ab=aa.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if m9[h]==m9[H]then return h<H end return m9[h]>m9[H]end)if b.testament then
local a3,fP=a.Household.share(j)e[#e+1]={'r',d(-4024),a3..'/'..fP}end
local function v0(C)return G(E.STATS[C][1])end
e[#e+1]={'img',116,function(t,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()f4.continueAs(j)end)s.bold(h+12,m+7,ab..', '..a5,21)s.text(h+290,m+10,g and(g.f and d(-4025)or d(-4026))or bm and d(-4027)or p.f and d(-4014)or d(-4015),17)
s.text(h+12,m+35,g and(a5<7 and d(-3959)or rU(g))or bm and d(-4028)or d(-4029),17)s.text(h+12,m+58,v0(D[1])..' '..m9[D[1]]..' · '..v0(D[2])..' '..m9[D[2]]..' · '..d(-4030)..a.lower(v0(D[6]))..' '..m9[D[6]],16)
s.text(h+12,m+81,g and G(wM[g.ch])..((g.cash or 0)>0 and d(-4031)..a.money(g.cash)or'')or bm and d(-4032)or d(-4033),16)s.chevron(h+432,m+46)
end}end
return e
end
end
Sim.ov=zOo error('',0)
