local zOo={}
do
local E,EN,FE,Fq,G,Jj,S,a,ae,ah,ak,d,de,fT,g0,iw,nW,p,s,tv,y,zZz=Sim.coldEnv[3881]()
zOo[1]=function(gv)local b,A=S(),de()local x=A.f
if not x then return{{'h',d(-8432)},{'t',d(-8433)}}end
if gv then
return{{'h',x.war and d(-8434)or d(-8435)},
{'t',x.war and d(-8436)
or d(-8437)},{'b',x.war and d(-8438)or d(-8439),Fq},{'b',d(-1537),function()s.back()end}}end
local e={{'h',x.war and d(-8440)or d(-8432)},
{'s',d(-8441)..G(g0(x.r))..(x.war and d(-8442)..x.n-1 ..d(-8443)or d(-8444)..a.money(y.wage(E.town(),tv[x.r]))..d(-825))},{'img',190,Jj}}if not x.war then
e[#e+1]={'t',d(-8445)}e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}
e[#e+1]={'b',d(-8448),function()iw(180,20);b.did.drill=a.st.day
fT('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},FE)end,nil,b.did.drill==a.st.day and d(-468)or b.town~=x.town and d(-8449)or nW(180,20)or nil}
e[#e+1]={'b',d(-8318),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-8450)
or d(-8451)}if x.med then e[#e+1]={'t',d(-8452)..G(ak:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-8453),ae}return e
end
local bp=x.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-8454)or d(-8455)}
e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}e[#e+1]={'b',d(-8456),EN,nil,bp>0 and ah(d(-8457),bp)or nil}
e[#e+1]={'b',d(-8458),function()s.go('front',true)end}return e
end
zOo[37]=function()a.st.mil,a.st.band=nil,nil;zZz.cm0,zZz.bK1,zZz.gv2=1,nil,nil end
end
do
local E,H9,Ip,It,K,M,a,aE,cc,d,da,ew,g9,h1,hW,la,mi,rF,s,y=Sim.coldEnv[3873]()
zOo[2]=function()local c,b=E.town(),a.st.hero
local t,ah=da(),la(c)local e={{'h',d(-4345)}}if t.mech>0 then e[#e+1]={'r',d(-4365),t.mech}end
local ba
for k,w in ipairs(t.cars)do
local V=w.t==c.id
ba=ba or V
e[#e+1]={'img',V and 168 or 70,function(B,B,m)local o=g9:get(w.m)hW(m,V and 162 or 64)s.bold(16,m+7,a.T(o[1])..(k==t.car and d(-4366)or''),20)s.text(16,m+33,d(-4367)..w.c..'/10'..d(-4368)..o.kg..d(-4336)..(V and''or' · '..y.name(a.st.towns[w.t])),17)
if not V then return end
local h,bu=14,m+56
local function cq(aY,aZ)s.btn(h,bu,148,46,aY,aZ);h=h+152;if h>400 then h,bu=14,bu+52 end end
if w.c<9 then
if ah.made then cq(d(-4369)..a.money(rF(w)),function()cc(h1(w))end)end
if o.k~='boat'then cq(d(-4370),function()cc(Ip(w))end)
elseif aE(9)>0 then cq(d(-4371),function()ew(9);w.c=M(10,w.c+3)end)end
end
if k~=t.car then cq(d(-4372),function()t.car=k end)end
cq(d(-4325)..a.money(mi(w)),function()s.ask(table.unpack({d(-4373)..a.T(o[1])..'?',a.F(d(-4374),a.money(mi(w))),d(-830),function()return It(k)end}))
end)end}end
if not ba then e[#e+1]={'t',d(-4375)}end
if ba then
for B,n in ipairs(K.roadsOf(c.id))do
local as=n[1]==c.id and n[2]or n[1]
H9(e,n,as,y.name(a.st.towns[as])..': ')end
end
e[#e+1]={'b',d(-4348),s.link('cars'),nil,not ah.mart and d(-461)or nil}return e
end
end
do
local B1,K,a,bj,fp,mD,tC,uV=Sim.coldEnv[3844]()
zOo[3]=function(k)local F={}for v=1,6 do local C=K.side(k,v);if C then F[#F+1]=C end end
return F
end
zOo[4]=function(k)local o=a.st.land:sub(k,k);return o~='s'and o~='l'and o~='m'end
zOo[5]=function(q,aR,as,ii)local dC=q.land
local ap,eD,rf,al={[aR]=0},as and{}or nil,{[0]={aR}},0
local B5
if as then
local function V(k)local h,m=K.xy(k);return h+m%2*0.5,m*0.866 end
local ce,cf=V(aR);local bd,a0=V(as)local dn=((bd-ce)^2+(a0-cf)^2)^0.5
B5=function(k)local h,m=V(k);local v=math.abs((bd-ce)*(cf-m)-(ce-h)*(a0-cf))/dn;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=al do
local e=rf[o]if e then
rf[o]=nil
for j=1,#e do
local k=e[j]if ap[k]==o then
if k==as then al=-1;break end
for v=1,6 do
local C=K.side(k,v)local r=C and tC[dC:sub(C,C)]if r then
if ii then
if ii[K.ekey(k,C)]then r=1 else r=r+B5(C)+bj(q.seed,51,k+C)%2+(K.river(k,C)and 3 or 0)end
end
local w=o+r
if not ap[C]or w<ap[C]then
ap[C]=w;if eD then eD[C]=k end
local p=rf[w];if not p then p={};rf[w]=p end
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
return ap,eD
end
zOo[11]=function(co,m9,h,m,j)local l_,l0=h//j,m//j
local ar,iQ=h%j,m%j
local function w(i,e)return bj(co,m9,i,e)%256 end
local al=w(l_,l0)*(j-ar)+w(l_+1,l0)*ar
local EU=w(l_,l0+1)*(j-ar)+w(l_+1,l0+1)*ar
return(al*(j-iQ)+EU*iQ)//(j*j)end
zOo[12]=function(q)local co,j=q.seed,K.w*K.h
local km,F={},{}local jN,hL={},{}for g=1,4 do jN[g]=bj(co,31,g)%3==0 and 1 or 0 end
jN[bj(co,32)%4+1]=2
for k=1,j do
local h,m=K.xy(k)local w=(fp(co,1,h,m,4)*2+fp(co,5,h,m,2))//3+14
hL[1],hL[2],hL[3],hL[4]=h,K.w-1-h,m,K.h-1-m
for g=1,4 do if hL[g]<3 then w=w-jN[g]*(3-hL[g])*26 end end
km[k]=w
end
local ht,oz={},{}for k=1,j do
local h,m=K.xy(k)if km[k]<92 and(h==0 or m==0 or h==K.w-1 or m==K.h-1)then ht[k]=true;oz[#oz+1]=k end
end
local V=1
while oz[V]do
for v=1,6 do local C=K.side(oz[V],v);if C and not ht[C]and km[C]<92 then ht[C]=true;oz[#oz+1]=C end end
V=V+1
end
for k=1,j do
local h,m=K.xy(k)local w,lB=km[k],fp(co,2,h,m,3)F[k]=ht[k]and's'or w<80 and'l'or w>196 and'm'or w>168 and(lB>130 and'H'or'h')or lB>136 and'f'or'p'
end
local a4,an,d8={},0,0
for k=1,j do
if not a4[k]and F[k]~='s'and F[k]~='l'then
local p,g={k},1
a4[k]=k
while p[g]do
for v=1,6 do local C=K.side(p[g],v);if C and not a4[C]and F[C]~='s'and F[C]~='l'then a4[C]=k;p[#p+1]=C end end
g=g+1
end
if#p>d8 then an,d8=k,#p end
end
end
q.land=table.concat(F)return km,a4,an
end
zOo[13]=function(bo,bC)if bC%3~=0 then return end
local m=bC//3
local qG=bo-m%2
if m<0 or m>=K.h or qG%2~=0 then return end
local h=qG//2
if h<0 or h>=K.w then return end
return m*K.w+h+1
end
zOo[14]=function(dW,he,eQ,cb)
local v=he%3==1 and 1 or-1
eQ[1],eQ[2],eQ[3]=uV(dW,he+2*v)or 0,uV(dW-1,he-v)or 0,uV(dW+1,he-v)or 0
if cb then cb[1],cb[2],cb[3],cb[4],cb[5],cb[6]=dW,he-2*v,dW-1,he+v,dW+1,he+v end
end
zOo[15]=function(q,km)local co,dC=q.seed,q.land
local function oX(k)local o=dC:sub(k,k);return o=='s'or o=='l'end
local kl={}for k=1,K.w*K.h do
local o=dC:sub(k,k)if o=='m'or o=='h'or o=='H'then kl[#kl+1]={k,bj(co,41,k)%1000-(o=='m'and 400 or 0)}end
end
table.sort(kl,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local vX,hu,wC={},{},{}
local eQ,cb,zx={},{},{}local ij=0
for B,Gd in ipairs(kl)do
if ij>=6 then break end
local h,m=K.xy(Gd[1])local dW,he=2*h+m%2,3*m-2
local bx,iN,W={},{},false
for B=1,70 do
local L=(dW+8)*256+he+8
bx[L]=true
mD(dW,he,eQ,cb)if wC[L]and#iN>0 then W=true;break end
local bQ=false
for g=1,3 do if eQ[g]>0 and oX(eQ[g])then bQ=true end end
if bQ then W=#iN>0;break end
local bd,a0,k_,pe
for g=1,5,2 do
local eT,cZ=cb[g],cb[g+1]if not bx[(eT+8)*256+cZ+8]then
mD(eT,cZ,zx)local O,fc,i,e=0,0,nil,nil
for p=1,3 do
local k=zx[p]
O=O+(k>0 and km[k]or 300);fc=fc+1
if k>0 and(k==eQ[1]or k==eQ[2]or k==eQ[3])then if i then e=k else i=k end end
end
if i and e then
local w=O*4//fc+bj(co,43,eT,cZ)%40
if not k_ or w<k_ then bd,a0,k_,pe=eT,cZ,w,K.ekey(i,e)end
end
end
end
if not bd then break end
iN[#iN+1]=pe;iN[#iN+1]=L
dW,he=bd,a0
end
if W and#iN>=8 then
ij=ij+1
for g=1,#iN,2 do
if not hu[iN[g]]then hu[iN[g]]=true;vX[#vX+1]=iN[g]end
wC[iN[g+1]]=true
end
wC[(dW+8)*256+he+8]=true
end
end
q.riv=vX
K.riv=nil
end
zOo[16]=function(q,a4,vd)local P,dE,dJ={},0,0
for k=1,K.w*K.h do
if a4[k]==vd and K.free(k)then
local h,m=K.xy(k)local hL=(h==0 or m==0 or h==K.w-1 or m==K.h-1)and 1000000000 or 0
P[#P+1]={k,bj(q.seed,7,k)%1000000+hL}dE,dJ=dE+h,dJ+m
end
end
table.sort(P,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local cu=K.idx(dE//#P,dJ//#P)local an,c8=P[1][1],9999
for B,u in ipairs(P)do
local v=K.dist(u[1],cu)*4+u[2]%4
if v<c8 and u[2]<1000000000 then an,c8=u[1],v end
end
local ca={an}for d2=6,2,-1 do
for B,u in ipairs(P)do
if#ca>=K.TOWNS then break end
local W=u[2]<1000000000 or d2==2
for B,t in ipairs(ca)do if K.dist(t,u[1])<d2 then W=false;break end end
if W then ca[#ca+1]=u[1]end
end
end
return ca
end
zOo[17]=function(q,bm)local G,g2,cz=q.towns,{},{}local function dv(i,e)if i>e then i,e=e,i end
local L=i*100+e
if cz[L]then return end
cz[L]=true
g2[#g2+1]={i,e,bm[i][e],0,{}}end
for i=1,#G do
local bL,h_
for e=1,#G do
if e~=i then
if not bL or bm[i][e]<bm[i][bL]then h_,bL=bL,e
elseif not h_ or bm[i][e]<bm[i][h_]then h_=e end
end
end
dv(i,bL);dv(i,h_)end
local mK={}
local function me(i)while mK[i]~=i do i=mK[i]end return i end
for i=1,#G do mK[i]=i end
for B,n in ipairs(g2)do mK[me(n[1])]=me(n[2])end
while true do
local q3,tV,c8
for i=1,#G do
for e=i+1,#G do
if me(i)~=me(e)then
local v=bm[i][e]if not c8 or v<c8 then q3,tV,c8=i,e,v end
end
end
end
if not q3 then break end
dv(q3,tV);mK[me(q3)]=me(tV)end
table.sort(g2,function(f,p)if f[3]~=p[3]then return f[3]<p[3]end if f[1]~=p[1]then return f[1]<p[1]end return f[2]<p[2]end)q.roads=g2
end
zOo[18]=function(q,n,ii)local aR,as=q.towns[n[1]].cells[1],q.towns[n[2]].cells[1]
local B,eD=B1(q,aR,as,ii)local af,V={},as
while V do table.insert(af,1,V);V=eD[V]end
if af[1]~=aR then af={aR,as}end
for g=1,#af-1 do ii[K.ekey(af[g],af[g+1])]=true end
n[5]=af
n[3]=(#af-1)*K.KM
end
zOo[19]=function(q)
K.graph=nil
for z=2,#q.towns do
if q.towns[z].rank>=3 then
local af=K.route(z,1,'foot')if af then for g=1,#af.legs do af.legs[g][4]=1 end end
end
end
K.graph,K.nets=nil,nil
end
zOo[20]=function(q,bm,j)local iK={1}while#iK<j do
local an,gb
for z,c in ipairs(q.towns)do
local bU=1000000
for B,o in ipairs(iK)do if bm[o][z]<bU then bU=bm[o][z]end end
if c.rank>=2 and bU<100000 and bU>(gb or 0)then an,gb=z,bU end
end
if not an then break end
iK[#iK+1]=an
end
for z,c in ipairs(q.towns)do
local bq,bU=1,1000000
for g,o in ipairs(iK)do if bm[o][z]<bU then bq,bU=g,bm[o][z]end end
c.nat=bq
end
for g,o in ipairs(iK)do q.towns[o].cap=true;q.towns[o].nat=g end
local F={}
for k=1,#q.land do
local o=q.land:sub(k,k)local bq=0
if o~='s'then
local bU=1000
for B,c in ipairs(q.towns)do local v=K.dist(k,c.cells[1]);if v<bU then bU,bq=v,c.nat end end
end
F[k]=tostring(bq)end
q.nat,q.nn=table.concat(F),#iK
end
zOo[69]=function(aR,c1)local mG=K.reach(aR)local j8
for z,c in ipairs(a.st.towns)do
if z~=aR and mG[z]and a.Town.has(c,c1)and(not j8 or mG[z]<mG[j8])then j8=z end
end
if j8 then return j8,{mins=mG[j8]}end
end
end
do
local Bn,GX,Gi,K,a,ag,bK,bj,bt,hN,hc,i2,jd,jn,lH,sD,ta,vU,y=Sim.coldEnv[3845]()
zOo[6]=function(c)if#c.cells>=4 then return false end
local an,tW
for B,o in ipairs(c.cells)do
for B,k in ipairs(K.near(o))do
if K.free(k)and not K.owner(k)then
local dm=true
for B,C in ipairs(K.near(k))do local D=K.owner(C);if D and D~=c.id then dm=false end end
local b=bj(a.st.seed,c.id,k)%1000
if dm and(not tW or b<tW)then an,tW=k,b end
end
end
end
if not an then return false end
if not c.rank and#c.cells>=2 and not c.wardBase then c.wardBase=#c.cells end
c.cells[#c.cells+1]=an
for B=1,36 do c.plots[#c.plots+1]=0 end
K.own=nil;y.touch(c)return true
end
zOo[7]=function(c,g)local dK=(g.cat=='prod')and 2 or(g.cat=='home')and 1 or 0
for B=1,2 do
local an,jm
for k=1,#c.plots do
local f=c.plots[k]local oD=f~=0 and jn(f)==0 and y.ownerOf(f)~=2
if f==0 or oD then
local C=(k-1)%36
local v=math.abs(2*(C//6)-5)+math.abs(2*(C%6)-5)+(k-1)//36*6
local l=(dK==0 and v or dK==2 and-v or math.abs(v-7))*4+bj(c.id,k,5)%7+(oD and 60 or 0)if not jm or l<jm then an,jm=k,l end
end
end
if an then return an end
if not hN(c)then return end
end
end
zOo[8]=function(c,j)local bp=j
for k=1,#c.plots do
if bp==0 then break end
local f=c.plots[k]local g=ag.list[f&63]if g and g.cap>0 and jd(f)==hc and(y.ownerOf(f)~=2 or g.cap>8)then
local ad=g.cap-i2(f)if ad>bp then ad=bp end
if ad>0 then c.plots[k]=f+(ad<<8);bp=bp-ad end
end
end
a.st.outside=a.st.outside-(j-bp)y.touch(c)return j-bp
end
zOo[9]=function(c)
local co=a.st.seed
local function b(j)return bj(co,c.id,j,21)end
local gm,lB,kn,jf=K.around(c,'p'),K.around(c,'f'),K.around(c,'h'),K.around(c,'w')local function cT(z,j)for B=1,j do y.build(c,ag.by[z],true)end end
local n=c.rank
if n==4 then for B=1,3 do hN(c)end elseif n==3 then hN(c)end
if n==1 then
cT('farm',gm>0 and 1+b(1)%5 or 1)if jf>0 and b(2)%2==0 then cT('fishery',1+b(4)%2)end
if lB>0 and b(3)%2==0 then cT('sawmill',1)end
if b(5)%4==0 then cT('workshop',1)end
elseif n==2 then
cT('farm',1+b(3)%3);cT('workshop',2+b(1)%4)if lB>0 then cT('sawmill',1)end
if jf>0 then cT('fishery',1)end
if kn>0 and b(2)%2==0 then cT('mine',1)end
if y.rail(c)then cT('factory',1+b(4)%2)end
elseif n==3 then
cT('farm',b(3)%3);cT('workshop',3+b(4)%4);cT('factory',3+b(1)%4)if kn>0 and b(2)%2==0 then cT('mine',1)end
else
cT('workshop',6);cT('factory',15+b(1)%4)end
for B=1,200 do if not y.week(c,true)then break end end
for k=1,#c.plots do
if c.plots[k]==0 then
local n=bj(co,c.id,k,62)%100
if n<(#c.plots>72 and 30 or 9)then
local Q=n%3==0 and ag.by.workshop or 1+bj(co,c.id,k,63)%2
c.plots[k]=bt(Q,lH,bj(co,c.id,k,64)%11,0,n<4 and 0 or 1+n%4)end
end
end
y.touch(c)if y.scan(c).free<#c.plots//12 then
for k=1,#c.plots do
local f=c.plots[k]local g=ag.list[f&63]local n=bj(co,c.id,k,65)%100
if g and g.cap>0 and n<14 then
a.st.outside=a.st.outside+i2(f)
c.plots[k]=n<5 and 0 or bt(f&63,lH,0,0,n<10 and 0 or 1+n%4)end
end
y.touch(c)end
local o=y.scan(c)c.folk,c.biz,c.gov=o.res*300,o.jobs*500,o.res*100
a.st.world=0;a.st.worldBig=-1
c.rank=nil
end
zOo[21]=function(c)local b=a.st.hero
local an
for k=#c.plots,1,-1 do
local f=c.plots[k]local g=ag.list[f&63]if g and g.cap>0 and jd(f)==hc and y.ownerOf(f)==0 and not(b and b.home and b.home.town==c.id and b.home.plot==k)and(not an or f&63<c.plots[an]&63)then an=k end
end
if not an then return end
a.st.outside=a.st.outside+i2(c.plots[an])c.plots[an]=0
y.touch(c)if a.People and b then a.People.closed(c,an)end
return an
end
zOo[22]=function(c,Q,bD,i4,V)local g=ag.list[Q]local k=V or bK(c,g)or g.cat~='home'and i4~=2 and GX(c)
if not k then return end
c.plots[k]=bD and bt(Q,hc,0,i4 or(g.pub and 1 or 0),4+bj(a.st.seed,c.id,k,61)%7)or bt(Q,ta,ag.weeks(g),i4 or(g.pub and 1 or 0))y.touch(c)return k
end
zOo[23]=function(c,j)local bp=j
for k=#c.plots,1,-1 do
if bp==0 then break end
local f=c.plots[k]
local g=ag.list[f&63]if g and g.cap>0 and jd(f)==hc then
local F=i2(f)if F>bp then F=bp end
if F>0 then c.plots[k]=f-(F<<8);bp=bp-F end
end
end
a.st.outside=a.st.outside+(j-bp)y.touch(c)end
zOo[24]=function(c,bM)local al=bM<150 and 1 or bM<600 and 2 or bM<2000 and 3 or 4
if bM>=2500 and a.year()>=ag.list[ag.by.block].from then al=5 end
local n=bj(a.st.seed,c.id,y.scan(c).cap,33)%10
local Q=n<5 and al or n<8 and al-1 or al-2
return Q<1 and 1 or Q,al
end
zOo[25]=function(c,Q)for cJ=1,Q-1 do
for k=#c.plots,1,-1 do
local f=c.plots[k]if f&63==cJ and jd(f)==hc and y.ownerOf(f)==0 then
c.plots[k]=sD(f-cJ+Q,a.st.hero and 10 or 4+bj(a.st.seed,c.id,k,61)%7)y.touch(c)return true
end
end
end
end
zOo[26]=function(c,o,dY,fh)local Q,al=Gi(c,o.res+fh)
if not dY then
for cJ=al,1,-1 do if vU(c,cJ)then return ag.list[cJ].cap end end
if(o.up[Q]or 0)>0 then return end
end
local ap=y.cost(c,ag.list[Q])*3//5
if not dY and c.folk<ap then return end
local aH,ad=o.cap,0
local ne=o.free<=#c.plots//10 and#c.cells>=(c.id==1 and 4 or 2)
if ne and Bn(c,al)then ad=y.scan(c).cap-aH
elseif not y.build(c,Q,dY)then
if not Bn(c,al)then return end
ad=y.scan(c).cap-aH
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
zOo[27]=function(aI,aA)local q=a.st
q.day=84
aA=aA or{}local b={town=aI,age0=aA.age or 17,day0=q.day,cash=300,bank=0,health=100,energy=100,food=80,
mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[aI]=true},shifts=0,hurt={},sex=aA.sex or 1,n=aA.n,s=aA.s,name=aA.name,look=aA.look,stats=aA.stats or{4,4,4,4,4,4},traits={}}q.hero=b
if b.health>E.top()then b.health=E.top()end
if a.People then a.People.family(b,q.towns[aI])end
return b
end
end
do
local ez,h5=Sim.coldEnv[3848]()
zOo[28]=function()ez.day,ez.h,ez.t=-1,nil,nil;h5.day,h5.h=-1,nil end
end
do
local a,jP,o0,y=Sim.coldEnv[3853]()
zOo[29]=function(c,n,ae)local P={}for k=1,#c.plots do
if y.isOpen(c,k)then
local g,f=y.at(c,k)if ae and g.cap>0 and y.numOf(f)>0 or not ae and g.jobs>0 then P[#P+1]=k end
end
end
return#P>0 and P[n%#P+1]or 0
end
zOo[30]=function(b,c)local n=a.hash(a.st.seed,c.id,77)local ae=jP(c,n,true)local kg=n//7%#o0+1
b.fam=kg
local aE=math.max(17,b.age0 or 17)
local i,e,db=aE+21+n%9,aE+24+n//13%9,72+n//29%14
if i<=db then b.pp[#b.pp+1]={f=true,n=n//3%12+1,s=kg,age=i,town=c.id,rel=80,met=a.st.day,lent=0,kin=1,home=ae,work=i<62 and jP(c,n//11,false)or 0}end
if e<=db then b.pp[#b.pp+1]={f=false,n=n//5%12+1,s=kg,age=e,town=c.id,rel=80,met=a.st.day,lent=0,kin=2,home=ae,work=e<62 and jP(c,n//17,false)or 0}end
if ae>0 then b.home=b.pp[1]and{town=c.id,plot=ae,kin=true}or{town=c.id,plot=ae,rent=true,owe=0}end
end
end
do
local a,zZz=Sim.coldEnv[3868]()
zOo[31]=function()if zZz.m10~=a.st then zZz.kz1,zZz.m10,zZz.mW2={},nil,nil end end
end
do
local D9,E,G,I,M,N,R,X,Y,a,ah,au,b5,bS,bi,bx,d,f2,fS,fT,jK,jp,oH,oj,qN,s,vs,w3,w4,y,zq,zr,zZz=Sim.coldEnv[3875]()
zOo[32]=function()zZz.cU1,zZz.ei2,zZz.rO3,zZz.cm0=nil,0,nil,1;a.Plan.running=nil end
zOo[46]=function(c,C)return N(2*R,E.pay(c,1)//6*C[6]//10)end
zOo[49]=function(c)local F,dg,hp,aa={},{},a.month(),a.st.day
for g=1,24 do
local k=a.hash(a.st.seed,aa,c.id*37+g,981)%#w3+1
if not dg[k]then
dg[k]=true
local l=w3[k]local A,bY=tonumber(l:match('^%d+'))or 0,l:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and hp>=i and hp<=e or i>e and(hp>=i or hp<=e))and(l:sub(1,1)=='d')==(#F==3)and(not bY or y.count(c,bY)>0)then
F[#F+1]=k
if#F==4 then break end
end
end
end
return F
end
zOo[50]=function(c,aM)return aM+(y.count(c,'police')>0 and 8 or 0)-E.q(6)*2-E.q(3)*2 end
zOo[51]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bS()local e={{'h',d(-5671)},{'s',y.name(c)..d(-5672)},
{'t',r.gig==q.day and d(-5673)or d(-5674)}}
for B,k in ipairs(vs(c))do
local C=w4:get(k)local v=C[8]local fB=v and bx(c,v[2])e[#e+1]={'s',G(C[2])..' '..a.span(C[4])..d(-5675)..C[5]..' · '..G(qN:get(C[3])[4])..(v and d(-5676)..(fB<12 and d(-5677)or fB<22 and d(-5678)or d(-5679))or'')}
e[#e+1]={'b',G(C[1]),function()zq(k)end,d(-5680)..au(zr(c,C)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-5681),function()zq(k,true)end}end
end
local AF=y.find(c,'odd')
if#AF>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-5682)}for B,k in ipairs(AF)do
local am,r=X.can(X.by.odd,k),X.season(c,k)e[#e+1]={'b',G(r[3]),function()X.run(X.by.odd,k);jp()end,G(y.at(c,k).name)..' · '..au(X.ODD*r[5]//100)..((r[9]or 0)>0 and d(-5683)or''),am}
end
end
return e
end
zOo[52]=function(c6,j,aP)if j>0 then
if c6~='world'then j=M(j,N(0,a.st.towns[c6[1]][c6[2]]))end
if j>0 then a.pay(c6,'hero',j,aP)end
elseif j<0 then
j=-M(-j,N(0,a.st.hero.cash))if j<0 then a.pay('hero',c6,-j,aP)end
end
return j
end
zOo[53]=function(j)local b=a.st.hero
j=M(100,b.skill+j)-b.skill
if j<=0 then return''end
b.skill=b.skill+j
return' '..fS(b.job and jK(a.st.towns[b.job.town],b.job.plot))..' +'..j..'.'end
zOo[54]=function(bI)return bI<35 and 0 or bI<60 and 1 or bI<85 and 2 or 3 end
zOo[55]=function(z,eK,bQ)
local h8=a.Games
if h8 and h8[z]then return h8[z](eK,bQ)end
local b=a.st.hero
bQ(Y(20+b.skill*2//5+E.q(tonumber(D9:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
zOo[56]=function(l,Q,av,b3)zZz.cU1={s=l,k=Q,g=av,t=b3}s.go('work_done')end
zOo[57]=function(k,gm)local q,b,c,r=a.st,a.st.hero,E.town(),bS()local C=w4:get(k)if E.held(b)then return a.note(E.held(b))end
if r.gig==q.day then return a.note(d(-5663))end
if b.energy<C[5]+6 then return a.note(d(-5664))end
if q.min+C[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,b.energy=q.day,q.min+C[4],b.energy-C[5]
E.fx({food=-5})local function bQ(bI)local l=gm and 1 or f2(bI)local v=C[8]local j=b5({c.id,'biz'},zr(c,C)*({25,75,100,135})[l+1]//100,'gig')local av=j>0 and ah(d(-5665),au(j))or d(-5666)
av=av..(l>0 and oj(l)or'')if l==3 then
E.fx({mood=6})if not v then bi(2);av=av..d(-5661)end
end
if v then
if a.rnd(100)<=bx(c,v[2]+(l==0 and 14 or l==3 and-8 or 0))then av=av..d(-5667)..(I.caught(c,v[1],v[3],v[4])or'')
else av=av..d(-5668)end
end
a.news({'1Ob','1Ob'},c.id,C[1])oH(l,C[3],gm and d(-5670)..' '..av or av,G(C[1]))
end
if gm then return bQ(0)end
fT(C[3],{lv=b.skill>=45 and 3 or b.skill>=15 and 2 or 1,dark=C[8]and true or nil},bQ)end
end
do
local CE,CW,E,E8,Jx,K,M,N,R,S,U,Y,_,a,aS,aj,at,bi,bv,bw,d,e7,fQ,fT,fi,fm,fn,gI,gy,h3,hS,jO,je,nJ,oJ,oT,pQ,rm,rs,s,vH,xp,y,zs,zZz=Sim.coldEnv[3878]()
zOo[33]=function()local o=a.st and a.st.civ
if not o then return end
if o.of then oT(a.st.towns[o.of.c])end
o.of,o.camp,o.app,o.hunt,o.trail,o.dirt,o.honor=nil,nil,nil,nil,{},0,0
end
zOo[58]=function(b2)return s.tabs(b2,zZz.cm2,function(g)zZz.cm2=g;nJ[zZz.B81]=g end)end
zOo[59]=function(t,g,h,m)local r=fQ:get(g)for B,p in ipairs(r.sign)do
local f={}for k=1,#p,2 do f[k],f[k+1]=h+p[k],m+p[k+1]end
t:polyline(f)end
for B,p in ipairs(r.solid)do s.fill(h+p[1],m+p[2],p[3],p[4])end
end
zOo[60]=function()
CE('great')local q,b,o=a.st,S(),fm()local c=E.town()local e={{'h',d(-7250)},{'s',d(-7386)},{'img',66,function(t,h,m,r)local g=0
for z in('dam light crane mast star stat park'):gmatch('%S+')do jO(t,z,h+34+g*64,m+36);g=g+1 end
s.fill(h,m+60,r,2)end}}local t=zZz.pI6 and o.gw[zZz.pI6]if t then
local r=fQ:get(t.k)local n9=q.towns[t.c]e[#e+1]={'t',a.T(r[1])..(t.nm and' «'..E.name()..'»'or'')..' · '..y.name(n9)..(t.e and d(-7387)..t.e or d(-7388)..t.y)}
e[#e+1]={'bar',d(-7389),t.e and 100 or M(99,t.p*10//r[2])}e[#e+1]={'t',d(-7390)..zs(t.k)}e[#e+1]={'r',d(-7391),a.money(r[2]*bv(n9,100))}if t.e then
e[#e+1]={'r',d(-7392),a.money(pQ(t))..d(-825)}
e[#e+1]={'bar',d(-6754),(t.q or 10)*10,t.q or 10}if(t.q or 10)<4 then e[#e+1]={'s',d(-7393)}end
end
e[#e+1]={'r',d(-7394),t.me..d(-1751)}
e[#e+1]={'s',t.me>=25 and d(-7395)or a.F(d(-7396),a.money(40*R))}
if not t.e then
local aB=(6+fn(n9))*R
e[#e+1]={'b',d(-537),function()gI(300,26);t.day=q.day;t.me=t.me+1
a.pay({n9.id,'gov'},'hero',M(aB,N(0,n9.gov)),'wages')if b.skill<40 then b.skill=b.skill+1 end
a.note(a.F(d(-7397),a.money(aB))..a.T(e7:get('shift')[a.rnd(3)]))
aS(t,15)if not t.e and a.rnd(5)==1 then aj.push('gw'..a.rnd(3),{c=t.c,w=t.k})end
end,d(-7398),b.town~=t.c and d(-7399)..y.name(n9)..'.'or t.day==q.day and d(-7400)or oJ(300,30)}
e[#e+1]={'b',d(-7401),function()zZz.gZ0,zZz.zp3=0,t;s.go('cvsum','great')end}end
e[#e+1]={'b',d(-7402),function()zZz.pI6=nil end}return e
end
e[#e+1]=je({d(-7403),d(-7404),d(-7405)})
if zZz.cm2>3 then zZz.cm2=1 end
if zZz.cm2==3 then
local r=at.works and at.works()or{}for g=2,#r do e[#e+1]=r[g]end
return e
end
if zZz.cm2==1 then
e[#e+1]={'s',d(-7406)}
if#o.gw==0 then e[#e+1]={'t',d(-7407)}end
for g=#o.gw,1,-1 do
local p=o.gw[g]local r=fQ:get(p.k)e[#e+1]={'b',a.T(r[1])..' · '..y.name(q.towns[p.c]),function()zZz.pI6=g end,p.e and d(-7408)..p.e or M(99,p.p*10//r[2])..'%'}end
else
local ap=600*R
e[#e+1]={'t',y.name(c)..a.F(d(-7409),a.money(ap))}
local am=CW(c.id)and d(-7410)or b.mayor~=c.id and bi(c.id)<25 and d(-7411)or oJ(0,nil,ap)
for g in xp:gmatch('%S+')do
if gy(c,g)then
local r=fQ:get(g)e[#e+1]={'b',a.T(r[1]),function()h3(a.T(r[1])..'?',a.F(d(-7412),zs(g),a.money(r[2]*bv(c,100)),a.money(ap)),d(-7404),function()
hS(c,ap,'plans','biz')local p=fi(c,g)p.me=15;aS(p,120);bi(c.id,8)zZz.pI6=#o.gw
return d(-7413)end)end,nil,am or nil}end
end
end
return e
end
zOo[71]=function(z,j)if j and j~=0 then return a.Self.fame(z,j)end
local b=S()return b.fame and b.fame[z]or 0
end
zOo[72]=function(aG,gO,mB)local b=S()if a.st.min+aG>a.DAY then return d(-466)end
if gO and b.energy<gO then return d(-467)end
if mB and b.cash<mB then return a.F(d(-256),a.money(mB))end
end
zOo[73]=function(c)return a.Law and a.Law.wanted and a.Law.wanted(K.natOf(c))or false end
zOo[74]=function(c)local b=S()local bY=(b.vet or b.army)and 35 or 45
return{{d(-7213),b.edu>=1},{a.F(d(-7214),bi(c.id),bY),bi(c.id)>=bY},{d(-7215),b.shifts>=156},{d(-7216),b.home~=nil and b.home.town==c.id},
{d(-7217),not(b.traits and b.traits.record)},{d(-7218),not Jx(c)},{a.F(d(-7219),a.money(rs(c))),b.cash>=rs(c)}}end
zOo[75]=function(c)local b,o=S(),fm()local rK=0
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel>=50 and rK<5 then rK=rK+1 end end
local bI=Y(bi(c.id)*2//5+b.edu*5+(E.q(5)+5)*2+b.skill//12+rK*3-((b.traits and b.traits.record)and 14 or 0)+(o.camp and o.camp.pts or 0),5,96)local n=o.t[c.id]
return bI*100//(bI+42+a.hash(a.st.seed,c.id+(n and n.e or 0),78)%33)end
zOo[76]=function()local q,b,o=a.st,S(),fm()local c=E.town()if b.mayor==c.id then return at.office()end
local e={{'h',d(-5759)..' · '..y.name(c)}}if not y.has(c,'office')then
local z=K.nearest(c.id,'office')e[2]={'t',d(-7224)
..(z and' '..y.name(q.towns[z])..'.'or'')}return e
end
local ab,aA=U.mayor(c)local x=bi(c.id)e[#e+1]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.8,aA)s.bold(h+100,m+12,d(-2157)..ab,20)s.text(h+100,m+44,d(-7225),16);s.text(h+100,m+64,d(-7226),16)
end}e[#e+1]={'bar',x<0 and d(-404)or d(-7227),x<0 and-x or x}e[#e+1]={'bar',d(-7228),vH(c)}e[#e+1]={'b',d(-7229),function()gI(120,10);o.sp=q.day
fT('speech',{town=c.id,q=5},function(bI)if b.skill<60 then b.skill=b.skill+1 end
a.note(a.F(d(-7230),bi(c.id,2+bI//12)))end)end,d(-7231),o.sp==q.day and d(-7232)or oJ(120,10)}
local tK=(18+fn(c)*8)*R
e[#e+1]={'b',d(-7233),function()o.ad=q.day;hS(c,tK,'ads','biz')a.note(a.F(d(-7234),bi(c.id,12)))
end,a.money(tK),o.ad and q.day-o.ad<3 and d(-7235)or oJ(0,nil,tK)}local eA=o.camp
if eA and eA.c==c.id then
e[#e+1]={'t',a.F(d(-7236),N(0,eA.day-q.day))}
else
local P=E8(c)local am=eA and d(-7237)or b.mayor and d(-7238)or o.run and q.day-o.run<168 and a.F(d(-7239),168-q.day+o.run)
for B,g in ipairs(P)do if not am and not g[2]then am=d(-7240)..g[1]..'.'end end
e[#e+1]={'b',d(-7241),function()h3(d(-7242),a.F(d(-7243),vH(c)),d(-7244),function()hS(c,rs(c),'deposit','gov')o.run,o.camp=q.day,{c=c.id,day=q.day+28,pts=0,deb=q.day+12}
bw({'1nD','1nD'},0,_.pairs(aA))end)end,d(-7246)..a.money(rs(c)),am or nil}e[#e+1]={'s',d(-7247)}
for B,g in ipairs(P)do e[#e+1]={'s',(g[2]and'+ 'or'- ')..g[1]}end
end
local t={'g',{d(-7248),s.link('work')},{d(-7249),function()zZz.gZ0=0;s.go('cvsum','gift')end},{d(-7250),s.link('great')}}
if rm()then t[#t+1]={d(-7251),s.link('stance')}end
e[#e+1]=t
return e
end
end
do
local EY,GE,K,a,ag,bk,kp,nB,pQ,y=Sim.coldEnv[3880]()
zOo[34]=function(c,Q,...)
local g=ag.list[Q]if g and nB[g.id]and a.st and a.st.tl and bk.dry(c,g.id)then return end
local i4=select(2,...)if i4~=2 and not bk.allow and bk.gone(c)then return end
return EY(c,Q,...)end
zOo[35]=function(c,j)local n=a.st and a.st.tl and a.st.tl[c.id]
local o=y.scan(c)if n and not bk.forced and kp(o)then
local ax=o.res-pQ(c,n)if ax<=0 then return end
if j>ax then j=ax end
end
return GE(c,j)end
zOo[36]=function()local j,bx={},{}for B,c in ipairs(a.st.towns)do local g=K.natOf(c);if not bx[g]then bx[g]=true;j[#j+1]=g end end
if#j<2 then j[#j+1]=j[1]%#K.NATIONS+1 end
return j
end
end
do
local a,zZz=Sim.coldEnv[3883]()
zOo[38]=function()zZz.f70=nil;if a.st then a.st.way=nil end end
end
do
local _,a,ai,fy,g4,nR,q0=Sim.coldEnv[3885]()
zOo[39]=function()local q=a.st
local c,b=q and q.ties,q and q.hero
if not c or not b or c.d0==b.day0 then return end
local x,ki,lV=fy(c.f),g4('f'),g4('e')if ki then ki.lt=nil end
if lV then lV.lt=nil end
if x and(x.cl or 0)>=35 then c.fl={f=x.f,n=x.n,s=x.s,age=q0(x),c=b.town,m=c.pm and _.first(c.pm)or(_.pairs({f=c.pf,n=c.pn or 1,s=1})),v=nR(5,60)}end
c.d0,c.f,c.e,c.eh,c.fn,c.en=b.day0,nil,nil,nil,q.day+120+ai(200),q.day+200+ai(300)end
end
do
local G,IU,M,a,ag,ak,c3,cG,d,dA,fw,gq,og,p_,rN,s,y,zZz=Sim.coldEnv[3886]()
zOo[40]=function()local q=a.st
local b=q and q.hero
if not b then return end
local H,J,g=dA(),rN(),ag()H.tr={}for C=1,M(4,#J)do
local u=J[a.hash(q.seed,q.day,C)%#J+1]local ke=G(u.n)==G(p_(b))for B,p in ipairs(H.tr)do ke=ke or p.n==u.n end
if not ke then H.tr[#H.tr+1]={n=u.n,f=u.f,b=u.b,d=u.d,k=u.k,w=u.w}end
end
if zZz.uU1 then return end
for k=#g.worlds,1,-1 do if g.worlds[k].seed==q.seed or k<#g.worlds-6 then table.remove(g.worlds,k)end end
g.worlds[#g.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=y.pair(q.towns[1])}
og()end
zOo[80]=function(b3,aF,aZ,q)
return{'img',62,function(t,h,m,r)s.round(h,m,r,56)if aZ then s.foot(h,m,r,56);s.hit(h,m,r,56,aZ);s.chevron(h+r-14,m+28)end
if q~=nil then gq(t,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,c3(b3,18,r-36),18)s.text(h+10,m+30,c3(aF,15,r-36),15)
end}end
zOo[81]=function(g)local P=ak:get(21)if not g then
return{{'h',d(-10061)},{'img',560,function(B,h,m,r)local br=(r-8)//2
for k,v in ipairs(P)do
local bd,a0=h+(k-1)%2*(br+8),m+(k-1)//2*56
s.round(bd,a0,br,50);s.foot(bd,a0,br,50)s.bold(bd+8,a0+3,c3(G(v[1]),17,br-14),17)s.text(bd+8,a0+27,c3(G(v[2]),14,br-14),14)s.hit(bd,a0,br,50,fw(k))end
end}}end
local e,b={{'h',G(P[g][1])}},a.st and a.st.hero
local cS,lx=b and not b.dead,0
for k,l in ipairs(ak:get(g))do
if g>1 then e[#e+1]={'t',cG(G(l))};e[#e+1]={'gap',8}else
local bQ=cS and IU(k,b)e[#e+1]={'img',30,function(t,h,m)t:rect(h,m+2,20,20)if bQ then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,cG(G(l[1])),20)end}if not bQ and lx<4 then e[#e+1]={'s',cG(G(l[2]))}end
if not bQ then lx=lx+1 end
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
b.posts=b.posts or{}local J=b.posts
local eD=J[#J]local g=G.at(a.st.towns[C.town],C.plot)if not g or eD and eD.k==g.id and eD.tier==C.tier and eD.town==C.town and eD.plot==C.plot then return end
if#J==10 then table.remove(J,1)end
J[#J+1]={town=C.town,k=g.id,plot=C.plot,tier=C.tier,day=a.st.day}end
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
local X,a,d,o5,xu,y=Sim.coldEnv[3852]()
zOo[47]=function(c,k)local g,A,m=y.at(c,k),a.month(),a.year()for j=1,#xu-1 do
local At,r,db=xu[j]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(At)//100,tonumber(At)%100
if(r=='any'or g.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and m<=tonumber(db)then return o5:get(j),j end
end
return o5:get(o5.n),o5.n
end
zOo[48]=function(b,c,k)local g=y.at(c,k)if g.season and a.winter()and select(2,X.season(c,k))==o5.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,c.id*1000+k,31)%100>=60 then return d(-579)end
end
end
do
local Bq,E,G,_,a,ak,d,f9=Sim.coldEnv[3869]()
zOo[61]=function(w,i)return(G(w):gsub('{h}',function()return _.first(E.name())end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(f9(i))end))end
zOo[62]=function(i,k)if k==3 then return a.F(d(-2810),i.tpl==6 and 20 or 18)end
return Bq(ak:get('req'..i.tpl)[k+1],i)end
end
do
local DS,Ei,R,S,_,a,d,j2,pi,y=Sim.coldEnv[3870]()
zOo[63]=function(w,i)local l=type(w)=='table'and a.T(w)or d(w)if not l:find('[{<$]')then return l end
if l:find('{',1,true)then
local ab=i and(i.n or i.name)and _.first(_.name(i))or''local dY,bA=pi(ab,i and i.f)local c=a.st.towns[S().town]
l=l:gsub('{([ngvc])}',function(g)return g=='n'and ab or g=='g'and dY or g=='v'and bA or y.name(c)end)local dX=i and i.f
l=l:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return dX and m or h end)end
if l:find('<',1,true)then
local dX=S().sex==2
l=l:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return dX and m or h end)
end
return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
zOo[64]=function(u)if u.luck then return{s={6},d=50-u.luck,dom='money'}elseif u.try==0 then return{sk='job',d=-10,dom='work'}elseif u.also then return{s={u.try,u.also},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}
elseif u.try then return{s={u.try},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}end
end
zOo[65]=function(z)local o,j=z:byte(1),tonumber(z:match('%d+'))if o==118 and j then
local w=Ei:get(j)if not w then return end
local e=z:sub(-1)=='b'return{t=w[1],x=w[e and 4 or 2],o=w[e and 5 or 3]}
elseif o==114 and j then
local u=DS:get(j)return u and{t={'0uA','0uA'},x=u[1],o={u[2],u[3]}}end
return j2:get(z)end
zOo[66]=function()local p=a.st.scenes;local u=p and p[1];return u and u.a end
end
do
local a,aj,d,nk,zy=Sim.coldEnv[3874]()
zOo[67]=function()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
zOo[68]=function()local aX=zy()local e={{'h',d(-4707)},{'t',d(-4708)}}
local fX={}for g in pairs(aX.on)do fX[#fX+1]=g end
table.sort(fX)for B,g in ipairs(fX)do
local u=aX.on[g]local v=aj.defs[u.id]local W,b3=pcall(nk,v and v.t,u.a)local D=v and v.o and v.o[u.i]local Hl,aY=pcall(nk,D and D[1]or'',u.a)e[#e+1]={'b',W and b3 or u.id,function()aX.on[g]=nil;aX.no[g]=true end,nil}
e[#e+1]={'s',Hl and aY or''}end
if#fX==0 then e[#e+1]={'t',d(-4709)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aX.off and d(-4710)or d(-4711),function()aX.off=not aX.off or nil end}return e
end
end
do
local aU,fg,tk,w0=Sim.coldEnv[3855]()
zOo[70]=function(Iz,l,fS)local function n(g,j)return l and fg(l,990+g,j)or aU.rollHero(j)end
local x=Iz==2
local function e2(g,c)return c[n(g,#c)]end
local fq=x and e2(1,{6,7,8,9,10,14,15,16,7,14})or e2(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local Fd=w0[fS]and n(13,4)>1 and w0[fS]or x and e2(10,{1,4,3,6,4})or e2(10,{1,2,3,5,6,2})local Jb=tk[fS]and n(14,5)<=(fS==24 and 4 or 2)and not(x and tk[fS]==4)and tk[fS]or n(11,3)==1 and(x and e2(12,{2,9,6,3,9})or e2(12,{2,3,4,5,2,12}))or 1
return table.concat({x and e2(2,{1,2,4,5,7,8})or n(2,8),fq,n(3,3),x and e2(4,{1,2,4,4,6,5})or e2(4,{1,2,3,5,6,1}),x and e2(5,{2,5,1,4,2})or n(5,6),x and e2(6,{1,2,5,1,4})or n(6,6),x and e2(7,{1,2,3,3,4,6})or e2(7,{1,2,4,5,1,6}),x and 1 or n(8,2)==1 and 1 or n(9,9),Fd,Jb,n(15,7),n(16,2)==1 and 1 or n(17,6)},'.')
end
end
do
local fk=Sim.coldEnv[3879]()
zOo[77]=function(bq)return fk.case(bq)~=nil end
end
do
local G,a,b9,d,f8,hI,qf,s,st,vN,y,zZz=Sim.coldEnv[3892]()
zOo[78]=function(i)if not(i and i.t and a.st.towns[i.t])then return f8()end
local c=a.st.towns[i.t]local g,f=y.at(c,i.i)if not g then return f8()end
if b9.razing(c,i.i)then return{{'h',G(g.name)},{'t',a.F(d(-12673),c.rz[i.i][1])}}end
local cl=y.ownerOf(f)==2
local aA=cl and'hero'or'gov'local ue=not cl and y.condOf(f)>0 and(g.cat=='care'or g.id=='church'or g.id=='park')if zZz.oF1.key~=c.id*1000+i.i then zZz.oF1={key=c.id*1000+i.i,n=3}end
local o=hI(c)[zZz.oF1.n]local e={{'h',a.F(d(-12674),G(g.name))},
{'s',(cl and d(-12675)or d(-12676))
..(ue and d(-12677)or'')},{'h',d(-12678)}}b9.crewRows(e,c,qf(c,g),zZz.oF1.n,function(j)zZz.oF1.n=j end,aA)e[#e+1]={'r',d(-12665),a.F(d(-12679),vN(g,o))}
e[#e+1]={'b',a.F(d(-12680),a.money(b9.price(o,qf(c,g),aA=='hero'))),function()s.back();st(c,i.i,g,zZz.oF1.n)end}return e
end
end
do
local E,G,S,_,a,ah,bL,c3,d,eR,f4,fN,gS,gl,r_,s,ve,wU,yN=Sim.coldEnv[3871]()
zOo[79]=function()local q,b,x=a.st,S(),ah()local e={{'h',d(-4022)},{'t',d(-16523)},{'gap',6}}if not b.dead then return e end
local p=gl()for B,k in ipairs(f4.heirs())do
local g=type(k)=='number'and x.kids[k]or nil
local bm=k=='far'and yN()or nil
local nc=g and c3(g).st or bm and bm.st or ve(p)local a6=g and eR(g)or bm and bm.age or p.age
local ab
if g then ab=gS(g)elseif bm then fN.f,fN.n=bm.f,bm.n;ab=bL(fN)else ab=_.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if nc[h]==nc[H]then return h<H end return nc[h]>nc[H]end)if b.testament then
local a4,fO=a.Household.share(k)e[#e+1]={'r',d(-4024),a4..'/'..fO}end
local function v7(C)return G(E.STATS[C][1])end
e[#e+1]={'img',116,function(t,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()f4.continueAs(k)end)s.bold(h+12,m+7,ab..', '..a6,21)s.text(h+290,m+10,g and(g.f and d(-4025)or d(-4026))or bm and d(-4027)or p.f and d(-4014)or d(-4015),17)
s.text(h+12,m+35,g and(a6<7 and d(-3959)or r_(g))or bm and d(-4028)or d(-4029),17)s.text(h+12,m+58,v7(D[1])..' '..nc[D[1]]..' · '..v7(D[2])..' '..nc[D[2]]..' · '..d(-4030)..a.lower(v7(D[6]))..' '..nc[D[6]],16)
s.text(h+12,m+81,g and G(wU[g.ch])..((g.cash or 0)>0 and d(-4031)..a.money(g.cash)or'')or bm and d(-4032)or d(-4033),16)s.chevron(h+432,m+46)
end}end
return e
end
end
Sim.ov=zOo error('',0)
