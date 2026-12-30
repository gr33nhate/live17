local zOo={}
do
local E,EW,FN,Fz,G,Jr,S,a,ae,ah,al,d,df,fX,g0,iy,n0,p,s,tx,y,zZz=Sim.coldEnv[3881]()
zOo[1]=function(gz)local b,A=S(),df()local x=A.f
if not x then return{{'h',d(-8432)},{'t',d(-8433)}}end
if gz then
return{{'h',x.war and d(-8434)or d(-8435)},
{'t',x.war and d(-8436)
or d(-8437)},{'b',x.war and d(-8438)or d(-8439),Fz},{'b',d(-1537),function()s.back()end}}end
local e={{'h',x.war and d(-8440)or d(-8432)},
{'s',d(-8441)..G(g0(x.r))..(x.war and d(-8442)..x.n-1 ..d(-8443)or d(-8444)..a.money(y.wage(E.town(),tx[x.r]))..d(-825))},{'img',190,Jr}}if not x.war then
e[#e+1]={'t',d(-8445)}e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}
e[#e+1]={'b',d(-8448),function()iy(180,20);b.did.drill=a.st.day
fX('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},FN)end,nil,b.did.drill==a.st.day and d(-468)or b.town~=x.town and d(-8449)or n0(180,20)or nil}
e[#e+1]={'b',d(-8318),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-8450)
or d(-8451)}if x.med then e[#e+1]={'t',d(-8452)..G(al:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-8453),ae}return e
end
local bp=x.at-a.st.day
e[#e+1]={'t',G(al:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-8454)or d(-8455)}
e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}e[#e+1]={'b',d(-8456),EW,nil,bp>0 and ah(d(-8457),bp)or nil}
e[#e+1]={'b',d(-8458),function()s.go('front',true)end}return e
end
zOo[37]=function()a.st.mil,a.st.band=nil,nil;zZz.cm0,zZz.bK1,zZz.gz2=1,nil,nil end
end
do
local E,IB,Ih,Ix,K,M,a,aD,cc,d,db,ex,h3,hY,hb,lb,ml,rJ,s,y=Sim.coldEnv[3873]()
zOo[2]=function()local c,b=E.town(),a.st.hero
local t,ah=db(),lb(c)local e={{'h',d(-4345)}}if t.mech>0 then e[#e+1]={'r',d(-4365),t.mech}end
local ba
for k,w in ipairs(t.cars)do
local V=w.t==c.id
ba=ba or V
e[#e+1]={'img',V and 168 or 70,function(B,B,m)local o=hb:get(w.m)hY(m,V and 162 or 64)s.bold(16,m+7,a.T(o[1])..(k==t.car and d(-16605)or''),20)s.text(16,m+33,d(-4367)..w.c..'/10'..d(-4368)..o.kg..d(-4336)..(V and''or' · '..y.name(a.st.towns[w.t])),17)
if not V then return end
local h,bu=14,m+56
local function cq(aW,aZ)s.btn(h,bu,148,46,aW,aZ);h=h+152;if h>400 then h,bu=14,bu+52 end end
if w.c<9 then
if ah.made then cq(d(-4369)..a.money(rJ(w)),function()cc(h3(w))end)end
if o.k~='boat'then cq(d(-4370),function()cc(Ix(w))end)
elseif aD(9)>0 then cq(d(-4371),function()ex(9);w.c=M(10,w.c+3)end)end
end
if k~=t.car then cq(d(-16606),function()t.car=k end)end
cq(d(-4325)..a.money(ml(w)),function()s.ask(table.unpack({d(-4373)..a.T(o[1])..'?',a.F(d(-4374),a.money(ml(w))),d(-830),function()return IB(k)end}))
end)end}end
if not ba then e[#e+1]={'t',d(-4375)}end
if ba then
for B,n in ipairs(K.roadsOf(c.id))do
local aq=n[1]==c.id and n[2]or n[1]
Ih(e,n,aq,y.name(a.st.towns[aq])..': ')end
end
e[#e+1]={'b',d(-4348),s.link('cars'),nil,not ah.mart and d(-461)or nil}return e
end
end
do
local Cb,K,a,bj,ft,mI,tE,uX=Sim.coldEnv[3844]()
zOo[3]=function(k)local F={}for v=1,6 do local C=K.side(k,v);if C then F[#F+1]=C end end
return F
end
zOo[4]=function(k)local o=a.st.land:sub(k,k);return o~='s'and o~='l'and o~='m'end
zOo[5]=function(q,aR,aq,ik)local dE=q.land
local ap,eF,rj,ai={[aR]=0},aq and{}or nil,{[0]={aR}},0
local Cf
if aq then
local function V(k)local h,m=K.xy(k);return h+m%2*0.5,m*0.866 end
local cf,cg=V(aR);local bd,a_=V(aq)local dp=((bd-cf)^2+(a_-cg)^2)^0.5
Cf=function(k)local h,m=V(k);local v=math.abs((bd-cf)*(cg-m)-(cf-h)*(a_-cg))/dp;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=ai do
local e=rj[o]if e then
rj[o]=nil
for j=1,#e do
local k=e[j]if ap[k]==o then
if k==aq then ai=-1;break end
for v=1,6 do
local C=K.side(k,v)local r=C and tE[dE:sub(C,C)]if r then
if ik then
if ik[K.ekey(k,C)]then r=1 else r=r+Cf(C)+bj(q.seed,51,k+C)%2+(K.river(k,C)and 3 or 0)end
end
local w=o+r
if not ap[C]or w<ap[C]then
ap[C]=w;if eF then eF[C]=k end
local p=rj[w];if not p then p={};rj[w]=p end
p[#p+1]=C
if w>ai then ai=w end
end
end
end
end
end
end
if ai<0 then break end
o=o+1
end
return ap,eF
end
zOo[11]=function(co,nf,h,m,j)local l2,l3=h//j,m//j
local as,iS=h%j,m%j
local function w(i,e)return bj(co,nf,i,e)%256 end
local ai=w(l2,l3)*(j-as)+w(l2+1,l3)*as
local E2=w(l2,l3+1)*(j-as)+w(l2+1,l3+1)*as
return(ai*(j-iS)+E2*iS)//(j*j)end
zOo[12]=function(q)local co,j=q.seed,K.w*K.h
local kn,F={},{}local jO,hN={},{}for g=1,4 do jO[g]=bj(co,31,g)%3==0 and 1 or 0 end
jO[bj(co,32)%4+1]=2
for k=1,j do
local h,m=K.xy(k)local w=(ft(co,1,h,m,4)*2+ft(co,5,h,m,2))//3+14
hN[1],hN[2],hN[3],hN[4]=h,K.w-1-h,m,K.h-1-m
for g=1,4 do if hN[g]<3 then w=w-jO[g]*(3-hN[g])*26 end end
kn[k]=w
end
local hu,oE={},{}for k=1,j do
local h,m=K.xy(k)if kn[k]<92 and(h==0 or m==0 or h==K.w-1 or m==K.h-1)then hu[k]=true;oE[#oE+1]=k end
end
local V=1
while oE[V]do
for v=1,6 do local C=K.side(oE[V],v);if C and not hu[C]and kn[C]<92 then hu[C]=true;oE[#oE+1]=C end end
V=V+1
end
for k=1,j do
local h,m=K.xy(k)local w,lC=kn[k],ft(co,2,h,m,3)F[k]=hu[k]and's'or w<80 and'l'or w>196 and'm'or w>168 and(lC>130 and'H'or'h')or lC>136 and'f'or'p'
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
q.land=table.concat(F)return kn,a4,an
end
zOo[13]=function(bo,bC)if bC%3~=0 then return end
local m=bC//3
local qL=bo-m%2
if m<0 or m>=K.h or qL%2~=0 then return end
local h=qL//2
if h<0 or h>=K.w then return end
return m*K.w+h+1
end
zOo[14]=function(dZ,hg,eT,cb)
local v=hg%3==1 and 1 or-1
eT[1],eT[2],eT[3]=uX(dZ,hg+2*v)or 0,uX(dZ-1,hg-v)or 0,uX(dZ+1,hg-v)or 0
if cb then cb[1],cb[2],cb[3],cb[4],cb[5],cb[6]=dZ,hg-2*v,dZ-1,hg+v,dZ+1,hg+v end
end
zOo[15]=function(q,kn)local co,dE=q.seed,q.land
local function o2(k)local o=dE:sub(k,k);return o=='s'or o=='l'end
local km={}for k=1,K.w*K.h do
local o=dE:sub(k,k)if o=='m'or o=='h'or o=='H'then km[#km+1]={k,bj(co,41,k)%1000-(o=='m'and 400 or 0)}end
end
table.sort(km,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local v2,hv,wH={},{},{}
local eT,cb,zD={},{},{}local il=0
for B,Gm in ipairs(km)do
if il>=6 then break end
local h,m=K.xy(Gm[1])local dZ,hg=2*h+m%2,3*m-2
local bx,iP,W={},{},false
for B=1,70 do
local L=(dZ+8)*256+hg+8
bx[L]=true
mI(dZ,hg,eT,cb)if wH[L]and#iP>0 then W=true;break end
local bR=false
for g=1,3 do if eT[g]>0 and o2(eT[g])then bR=true end end
if bR then W=#iP>0;break end
local bd,a_,k0,pk
for g=1,5,2 do
local eW,c_=cb[g],cb[g+1]if not bx[(eW+8)*256+c_+8]then
mI(eW,c_,zD)local O,fh,i,e=0,0,nil,nil
for p=1,3 do
local k=zD[p]
O=O+(k>0 and kn[k]or 300);fh=fh+1
if k>0 and(k==eT[1]or k==eT[2]or k==eT[3])then if i then e=k else i=k end end
end
if i and e then
local w=O*4//fh+bj(co,43,eW,c_)%40
if not k0 or w<k0 then bd,a_,k0,pk=eW,c_,w,K.ekey(i,e)end
end
end
end
if not bd then break end
iP[#iP+1]=pk;iP[#iP+1]=L
dZ,hg=bd,a_
end
if W and#iP>=8 then
il=il+1
for g=1,#iP,2 do
if not hv[iP[g]]then hv[iP[g]]=true;v2[#v2+1]=iP[g]end
wH[iP[g+1]]=true
end
wH[(dZ+8)*256+hg+8]=true
end
end
q.riv=v2
K.riv=nil
end
zOo[16]=function(q,a4,vh)local P,dG,dM={},0,0
for k=1,K.w*K.h do
if a4[k]==vh and K.free(k)then
local h,m=K.xy(k)local hN=(h==0 or m==0 or h==K.w-1 or m==K.h-1)and 1000000000 or 0
P[#P+1]={k,bj(q.seed,7,k)%1000000+hN}dG,dM=dG+h,dM+m
end
end
table.sort(P,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local cu=K.idx(dG//#P,dM//#P)local an,c9=P[1][1],9999
for B,u in ipairs(P)do
local v=K.dist(u[1],cu)*4+u[2]%4
if v<c9 and u[2]<1000000000 then an,c9=u[1],v end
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
zOo[17]=function(q,bm)local G,g3,cy=q.towns,{},{}local function dx(i,e)if i>e then i,e=e,i end
local L=i*100+e
if cy[L]then return end
cy[L]=true
g3[#g3+1]={i,e,bm[i][e],0,{}}end
for i=1,#G do
local bM,h1
for e=1,#G do
if e~=i then
if not bM or bm[i][e]<bm[i][bM]then h1,bM=bM,e
elseif not h1 or bm[i][e]<bm[i][h1]then h1=e end
end
end
dx(i,bM);dx(i,h1)end
local mP={}
local function mh(i)while mP[i]~=i do i=mP[i]end return i end
for i=1,#G do mP[i]=i end
for B,n in ipairs(g3)do mP[mh(n[1])]=mh(n[2])end
while true do
local q8,tX,c9
for i=1,#G do
for e=i+1,#G do
if mh(i)~=mh(e)then
local v=bm[i][e]if not c9 or v<c9 then q8,tX,c9=i,e,v end
end
end
end
if not q8 then break end
dx(q8,tX);mP[mh(q8)]=mh(tX)end
table.sort(g3,function(f,p)if f[3]~=p[3]then return f[3]<p[3]end if f[1]~=p[1]then return f[1]<p[1]end return f[2]<p[2]end)q.roads=g3
end
zOo[18]=function(q,n,ik)local aR,aq=q.towns[n[1]].cells[1],q.towns[n[2]].cells[1]
local B,eF=Cb(q,aR,aq,ik)local af,V={},aq
while V do table.insert(af,1,V);V=eF[V]end
if af[1]~=aR then af={aR,aq}end
for g=1,#af-1 do ik[K.ekey(af[g],af[g+1])]=true end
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
zOo[20]=function(q,bm,j)local iM={1}while#iM<j do
local an,gf
for z,c in ipairs(q.towns)do
local bW=1000000
for B,o in ipairs(iM)do if bm[o][z]<bW then bW=bm[o][z]end end
if c.rank>=2 and bW<100000 and bW>(gf or 0)then an,gf=z,bW end
end
if not an then break end
iM[#iM+1]=an
end
for z,c in ipairs(q.towns)do
local bq,bW=1,1000000
for g,o in ipairs(iM)do if bm[o][z]<bW then bq,bW=g,bm[o][z]end end
c.nat=bq
end
for g,o in ipairs(iM)do q.towns[o].cap=true;q.towns[o].nat=g end
local F={}
for k=1,#q.land do
local o=q.land:sub(k,k)local bq=0
if o~='s'then
local bW=1000
for B,c in ipairs(q.towns)do local v=K.dist(k,c.cells[1]);if v<bW then bW,bq=v,c.nat end end
end
F[k]=tostring(bq)end
q.nat,q.nn=table.concat(F),#iM
end
zOo[69]=function(aR,c2)local mL=K.reach(aR)local j9
for z,c in ipairs(a.st.towns)do
if z~=aR and mL[z]and a.Town.has(c,c2)and(not j9 or mL[z]<mL[j9])then j9=z end
end
if j9 then return j9,{mins=mL[j9]}end
end
end
do
local Bx,G3,Gr,K,a,ag,bK,bj,bt,hP,he,i4,je,jp,lI,sF,tc,v_,y=Sim.coldEnv[3845]()
zOo[6]=function(c)if#c.cells>=4 then return false end
local an,tY
for B,o in ipairs(c.cells)do
for B,k in ipairs(K.near(o))do
if K.free(k)and not K.owner(k)then
local cY=true
for B,C in ipairs(K.near(k))do local D=K.owner(C);if D and D~=c.id then cY=false end end
local b=bj(a.st.seed,c.id,k)%1000
if cY and(not tY or b<tY)then an,tY=k,b end
end
end
end
if not an then return false end
if not c.rank and#c.cells>=2 and not c.wardBase then c.wardBase=#c.cells end
c.cells[#c.cells+1]=an
for B=1,36 do c.plots[#c.plots+1]=0 end
K.own=nil;y.touch(c)return true
end
zOo[7]=function(c,g)local dN=(g.cat=='prod')and 2 or(g.cat=='home')and 1 or 0
for B=1,2 do
local an,jo
for k=1,#c.plots do
local f=c.plots[k]local oI=f~=0 and jp(f)==0 and y.ownerOf(f)~=2
if f==0 or oI then
local C=(k-1)%36
local v=math.abs(2*(C//6)-5)+math.abs(2*(C%6)-5)+(k-1)//36*6
local l=(dN==0 and v or dN==2 and-v or math.abs(v-7))*4+bj(c.id,k,5)%7+(oI and 60 or 0)if not jo or l<jo then an,jo=k,l end
end
end
if an then return an end
if not hP(c)then return end
end
end
zOo[8]=function(c,j)local bp=j
for k=1,#c.plots do
if bp==0 then break end
local f=c.plots[k]local g=ag.list[f&63]if g and g.cap>0 and je(f)==he and(y.ownerOf(f)~=2 or g.cap>8)then
local ad=g.cap-i4(f)if ad>bp then ad=bp end
if ad>0 then c.plots[k]=f+(ad<<8);bp=bp-ad end
end
end
a.st.outside=a.st.outside-(j-bp)y.touch(c)return j-bp
end
zOo[9]=function(c)
local co=a.st.seed
local function b(j)return bj(co,c.id,j,21)end
local gq,lC,ko,jg=K.around(c,'p'),K.around(c,'f'),K.around(c,'h'),K.around(c,'w')local function cT(z,j)for B=1,j do y.build(c,ag.by[z],true)end end
local n=c.rank
if n==4 then for B=1,3 do hP(c)end elseif n==3 then hP(c)end
if n==1 then
cT('farm',gq>0 and 1+b(1)%5 or 1)if jg>0 and b(2)%2==0 then cT('fishery',1+b(4)%2)end
if lC>0 and b(3)%2==0 then cT('sawmill',1)end
if b(5)%4==0 then cT('workshop',1)end
elseif n==2 then
cT('farm',1+b(3)%3);cT('workshop',2+b(1)%4)if lC>0 then cT('sawmill',1)end
if jg>0 then cT('fishery',1)end
if ko>0 and b(2)%2==0 then cT('mine',1)end
if y.rail(c)then cT('factory',1+b(4)%2)end
elseif n==3 then
cT('farm',b(3)%3);cT('workshop',3+b(4)%4);cT('factory',3+b(1)%4)if ko>0 and b(2)%2==0 then cT('mine',1)end
else
cT('workshop',6);cT('factory',15+b(1)%4)end
for B=1,200 do if not y.week(c,true)then break end end
for k=1,#c.plots do
if c.plots[k]==0 then
local n=bj(co,c.id,k,62)%100
if n<(#c.plots>72 and 30 or 9)then
local Q=n%3==0 and ag.by.workshop or 1+bj(co,c.id,k,63)%2
c.plots[k]=bt(Q,lI,bj(co,c.id,k,64)%11,0,n<4 and 0 or 1+n%4)end
end
end
y.touch(c)if y.scan(c).free<#c.plots//12 then
for k=1,#c.plots do
local f=c.plots[k]local g=ag.list[f&63]local n=bj(co,c.id,k,65)%100
if g and g.cap>0 and n<14 then
a.st.outside=a.st.outside+i4(f)
c.plots[k]=n<5 and 0 or bt(f&63,lI,0,0,n<10 and 0 or 1+n%4)end
end
y.touch(c)end
local o=y.scan(c)c.folk,c.biz,c.gov=o.res*300,o.jobs*500,o.res*100
a.st.world=0;a.st.worldBig=-1
c.rank=nil
end
zOo[21]=function(c)local b=a.st.hero
local an
for k=#c.plots,1,-1 do
local f=c.plots[k]local g=ag.list[f&63]if g and g.cap>0 and je(f)==he and y.ownerOf(f)==0 and not(b and b.home and b.home.town==c.id and b.home.plot==k)and(not an or f&63<c.plots[an]&63)then an=k end
end
if not an then return end
a.st.outside=a.st.outside+i4(c.plots[an])c.plots[an]=0
y.touch(c)if a.People and b then a.People.closed(c,an)end
return an
end
zOo[22]=function(c,Q,bD,i6,V)local g=ag.list[Q]local k=V or bK(c,g)or g.cat~='home'and i6~=2 and G3(c)
if not k then return end
c.plots[k]=bD and bt(Q,he,0,i6 or(g.pub and 1 or 0),4+bj(a.st.seed,c.id,k,61)%7)or bt(Q,tc,ag.weeks(g),i6 or(g.pub and 1 or 0))y.touch(c)return k
end
zOo[23]=function(c,j)local bp=j
for k=#c.plots,1,-1 do
if bp==0 then break end
local f=c.plots[k]
local g=ag.list[f&63]if g and g.cap>0 and je(f)==he then
local F=i4(f)if F>bp then F=bp end
if F>0 then c.plots[k]=f-(F<<8);bp=bp-F end
end
end
a.st.outside=a.st.outside+(j-bp)y.touch(c)end
zOo[24]=function(c,bL)local ai=bL<150 and 1 or bL<600 and 2 or bL<2000 and 3 or 4
if bL>=2500 and a.year()>=ag.list[ag.by.block].from then ai=5 end
local n=bj(a.st.seed,c.id,y.scan(c).cap,33)%10
local Q=n<5 and ai or n<8 and ai-1 or ai-2
return Q<1 and 1 or Q,ai
end
zOo[25]=function(c,Q)for cJ=1,Q-1 do
for k=#c.plots,1,-1 do
local f=c.plots[k]if f&63==cJ and je(f)==he and y.ownerOf(f)==0 then
c.plots[k]=sF(f-cJ+Q,a.st.hero and 10 or 4+bj(a.st.seed,c.id,k,61)%7)y.touch(c)return true
end
end
end
end
zOo[26]=function(c,o,dJ,fn)local Q,ai=Gr(c,o.res+fn)
if not dJ then
for cJ=ai,1,-1 do if v_(c,cJ)then return ag.list[cJ].cap end end
if(o.up[Q]or 0)>0 then return end
end
local ap=y.cost(c,ag.list[Q])*3//5
if not dJ and c.folk<ap then return end
local aH,ad=o.cap,0
local nk=o.free<=#c.plots//10 and#c.cells>=(c.id==1 and 4 or 2)
if nk and Bx(c,ai)then ad=y.scan(c).cap-aH
elseif not y.build(c,Q,dJ)then
if not Bx(c,ai)then return end
ad=y.scan(c).cap-aH
elseif dJ then ad=ag.list[Q].cap end
if not dJ then a.pay({c.id,'folk'},'world',ap,'build')end
return ad
end
end
do
local a,d=Sim.coldEnv[3862]()
zOo[10]=function(bp)return{{'h',d(-805)},{'t',a.F(d(-806),bp or'')}}end
end
do
local E,a=Sim.coldEnv[3846]()
zOo[27]=function(aI,az)local q=a.st
q.day=84
az=az or{}local b={town=aI,age0=az.age or 17,day0=q.day,cash=300,bank=0,health=100,energy=100,food=80,
mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[aI]=true},shifts=0,hurt={},sex=az.sex or 1,n=az.n,s=az.s,name=az.name,look=az.look,stats=az.stats or{4,4,4,4,4,4},traits={}}q.hero=b
if b.health>E.top()then b.health=E.top()end
if a.People then a.People.family(b,q.towns[aI])end
return b
end
end
do
local eA,h7=Sim.coldEnv[3848]()
zOo[28]=function()eA.day,eA.h,eA.t=-1,nil,nil;h7.day,h7.h=-1,nil end
end
do
local a,jQ,o6,y=Sim.coldEnv[3853]()
zOo[29]=function(c,n,ae)local P={}for k=1,#c.plots do
if y.isOpen(c,k)then
local g,f=y.at(c,k)if ae and g.cap>0 and y.numOf(f)>0 or not ae and g.jobs>0 then P[#P+1]=k end
end
end
return#P>0 and P[n%#P+1]or 0
end
zOo[30]=function(b,c)local n=a.hash(a.st.seed,c.id,77)local ae=jQ(c,n,true)local kh=b.s or n//7%#o6+1
b.fam=kh
local aD=math.max(17,b.age0 or 17)
local i,e,dc=aD+21+n%9,aD+24+n//13%9,72+n//29%14
if i<=dc then b.pp[#b.pp+1]={f=true,n=n//3%12+1,s=kh,age=i,town=c.id,rel=80,met=a.st.day,lent=0,kin=1,home=ae,work=i<62 and jQ(c,n//11,false)or 0}end
if e<=dc then b.pp[#b.pp+1]={f=false,n=n//5%12+1,s=kh,age=e,town=c.id,rel=80,met=a.st.day,lent=0,kin=2,home=ae,work=e<62 and jQ(c,n//17,false)or 0}end
if ae>0 then b.home=b.pp[1]and{town=c.id,plot=ae,kin=true}or{town=c.id,plot=ae,rent=true,owe=0}end
end
end
do
local a,zZz=Sim.coldEnv[3868]()
zOo[31]=function()if zZz.m71~=a.st then zZz.kA2,zZz.m71,zZz.m10={},nil,nil end end
end
do
local E,Ej,G,I,M,N,R,X,Z,a,ah,au,b6,bU,bi,bx,d,f6,fW,fX,jL,jr,oM,oo,qS,s,vy,w8,w9,y,zw,zx,zZz=Sim.coldEnv[3875]()
zOo[32]=function()zZz.cU2,zZz.ei3,zZz.rR0,zZz.cm1=nil,0,nil,1;a.Plan.running=nil end
zOo[46]=function(c,C)return N(2*R,E.pay(c,1)//6*C[6]//10)end
zOo[49]=function(c)local F,dh,hq,aa={},{},a.month(),a.st.day
for g=1,24 do
local k=a.hash(a.st.seed,aa,c.id*37+g,981)%#w8+1
if not dh[k]then
dh[k]=true
local l=w8[k]local A,bZ=tonumber(l:match('^%d+'))or 0,l:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and hq>=i and hq<=e or i>e and(hq>=i or hq<=e))and(l:sub(1,1)=='d')==(#F==3)and(not bZ or y.count(c,bZ)>0)then
F[#F+1]=k
if#F==4 then break end
end
end
end
return F
end
zOo[50]=function(c,aN)return aN+(y.count(c,'police')>0 and 8 or 0)-E.q(6)*2-E.q(3)*2 end
zOo[51]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bU()local e={{'h',d(-5671)},{'s',y.name(c)..d(-5672)},
{'t',r.gig==q.day and d(-5673)or d(-5674)}}
for B,k in ipairs(vy(c))do
local C=w9:get(k)local v=C[8]local fG=v and bx(c,v[2])e[#e+1]={'s',G(C[2])..' '..a.span(C[4])..d(-5675)..C[5]..' · '..G(qS:get(C[3])[4])..(v and d(-5676)..(fG<12 and d(-5677)or fG<22 and d(-5678)or d(-5679))or'')}
e[#e+1]={'b',G(C[1]),function()zw(k)end,d(-5680)..au(zx(c,C)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-5681),function()zw(k,true)end}end
end
local AO=y.find(c,'odd')
if#AO>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-5682)}for B,k in ipairs(AO)do
local am,r=X.can(X.by.odd,k),X.season(c,k)e[#e+1]={'b',G(r[3]),function()X.run(X.by.odd,k);jr()end,G(y.at(c,k).name)..' · '..au(X.ODD*r[5]//100)..((r[9]or 0)>0 and d(-5683)or''),am}
end
end
return e
end
zOo[52]=function(c7,j,aP)if j>0 then
if c7~='world'then j=M(j,N(0,a.st.towns[c7[1]][c7[2]]))end
if j>0 then a.pay(c7,'hero',j,aP)end
elseif j<0 then
j=-M(-j,N(0,a.st.hero.cash))if j<0 then a.pay('hero',c7,-j,aP)end
end
return j
end
zOo[53]=function(j)local b=a.st.hero
j=M(100,b.skill+j)-b.skill
if j<=0 then return''end
b.skill=b.skill+j
return' '..fW(b.job and jL(a.st.towns[b.job.town],b.job.plot))..' +'..j..'.'end
zOo[54]=function(bI)return bI<35 and 0 or bI<60 and 1 or bI<85 and 2 or 3 end
zOo[55]=function(z,eN,bR)
local ia=a.Games
if ia and ia[z]then return ia[z](eN,bR)end
local b=a.st.hero
bR(Z(20+b.skill*2//5+E.q(tonumber(Ej:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
zOo[56]=function(l,Q,av,b4)zZz.cU2={s=l,k=Q,g=av,t=b4}s.go('work_done')end
zOo[57]=function(k,gq)local q,b,c,r=a.st,a.st.hero,E.town(),bU()local C=w9:get(k)if E.held(b)then return a.note(E.held(b))end
if r.gig==q.day then return a.note(d(-5663))end
if b.energy<C[5]+6 then return a.note(d(-5664))end
if q.min+C[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,b.energy=q.day,q.min+C[4],b.energy-C[5]
E.fx({food=-5})local function bR(bI)local l=gq and 1 or f6(bI)local v=C[8]local j=b6({c.id,'biz'},zx(c,C)*({25,75,100,135})[l+1]//100,'gig')local av=j>0 and ah(d(-5665),au(j))or d(-5666)
av=av..(l>0 and oo(l)or'')if l==3 then
E.fx({mood=6})if not v then bi(2);av=av..d(-5661)end
end
if v then
if a.rnd(100)<=bx(c,v[2]+(l==0 and 14 or l==3 and-8 or 0))then av=av..d(-5667)..(I.caught(c,v[1],v[3],v[4])or'')
else av=av..d(-5668)end
end
a.news({'1Ob','1Ob'},c.id,C[1])oM(l,C[3],gq and d(-5670)..' '..av or av,G(C[1]))
end
if gq then return bR(0)end
fX(C[3],{lv=b.skill>=45 and 3 or b.skill>=15 and 2 or 1,dark=C[8]and true or nil},bR)end
end
do
local C5,CO,E,Fh,JF,K,M,N,R,S,U,Z,_,a,aS,ak,at,bi,bv,bw,d,fU,fX,fb,fo,fq,fr,gB,gH,h5,hU,jP,jf,nO,oO,oZ,pW,rq,rw,s,vN,xu,y,zy,zZz=Sim.coldEnv[3878]()
zOo[33]=function()local o=a.st and a.st.civ
if not o then return end
if o.of then oZ(a.st.towns[o.of.c])end
o.of,o.camp,o.app,o.hunt,o.trail,o.dirt,o.honor=nil,nil,nil,nil,{},0,0
end
zOo[58]=function(b3)return s.tabs(b3,zZz.cm2,function(g)zZz.cm2=g;nO[zZz.Ci1]=g end)end
zOo[59]=function(t,g,h,m)local r=fU:get(g)for B,p in ipairs(r.sign)do
local f={}for k=1,#p,2 do f[k],f[k+1]=h+p[k],m+p[k+1]end
t:polyline(f)end
for B,p in ipairs(r.solid)do s.fill(h+p[1],m+p[2],p[3],p[4])end
end
zOo[60]=function()
CO('great')local q,b,o=a.st,S(),fq()local c=E.town()local e={{'h',d(-7250)},{'s',d(-7386)},{'img',66,function(t,h,m,r)local g=0
for z in('dam light crane mast star stat park'):gmatch('%S+')do jP(t,z,h+34+g*64,m+36);g=g+1 end
s.fill(h,m+60,r,2)end}}local t=zZz.pO6 and o.gw[zZz.pO6]if t then
local r=fU:get(t.k)local oe=q.towns[t.c]e[#e+1]={'t',a.T(r[1])..(t.nm and' «'..E.name()..'»'or'')..' · '..y.name(oe)..(t.e and d(-7387)..t.e or d(-7388)..t.y)}
e[#e+1]={'bar',d(-7389),t.e and 100 or M(99,t.p*10//r[2])}e[#e+1]={'t',d(-7390)..zy(t.k)}e[#e+1]={'r',d(-7391),a.money(r[2]*bv(oe,100))}if t.e then
e[#e+1]={'r',d(-7392),a.money(pW(t))..d(-825)}
e[#e+1]={'bar',d(-6754),(t.q or 10)*10,t.q or 10}if(t.q or 10)<4 then e[#e+1]={'s',d(-7393)}end
end
e[#e+1]={'r',d(-7394),t.me..d(-1751)}
e[#e+1]={'s',t.me>=25 and d(-7395)or a.F(d(-7396),a.money(40*R))}
if not t.e then
local aB=(6+fr(oe))*R
e[#e+1]={'b',d(-537),function()gH(300,26);t.day=q.day;t.me=t.me+1
a.pay({oe.id,'gov'},'hero',M(aB,N(0,oe.gov)),'wages')if b.skill<40 then b.skill=b.skill+1 end
a.note(a.F(d(-7397),a.money(aB))..a.T(fb:get('shift')[a.rnd(3)]))
aS(t,15)if not t.e and a.rnd(5)==1 then ak.push('gw'..a.rnd(3),{c=t.c,w=t.k})end
end,d(-7398),b.town~=t.c and d(-7399)..y.name(oe)..'.'or t.day==q.day and d(-7400)or oO(300,30)}
e[#e+1]={'b',d(-7401),function()zZz.gZ0,zZz.zv3=0,t;s.go('cvsum','great')end}end
e[#e+1]={'b',d(-7402),function()zZz.pO6=nil end}return e
end
e[#e+1]=jf({d(-7403),d(-7404),d(-7405)})
if zZz.cm2>3 then zZz.cm2=1 end
if zZz.cm2==3 then
local r=at.works and at.works()or{}for g=2,#r do e[#e+1]=r[g]end
return e
end
if zZz.cm2==1 then
e[#e+1]={'s',d(-7406)}
if#o.gw==0 then e[#e+1]={'t',d(-7407)}end
for g=#o.gw,1,-1 do
local p=o.gw[g]local r=fU:get(p.k)e[#e+1]={'b',a.T(r[1])..' · '..y.name(q.towns[p.c]),function()zZz.pO6=g end,p.e and d(-7408)..p.e or M(99,p.p*10//r[2])..'%'}end
else
local ap=600*R
e[#e+1]={'t',y.name(c)..a.F(d(-7409),a.money(ap))}
local am=C5(c.id)and d(-7410)or b.mayor~=c.id and bi(c.id)<25 and d(-7411)or oO(0,nil,ap)
for g in xu:gmatch('%S+')do
if gB(c,g)then
local r=fU:get(g)e[#e+1]={'b',a.T(r[1]),function()h5(a.T(r[1])..'?',a.F(d(-7412),zy(g),a.money(r[2]*bv(c,100)),a.money(ap)),d(-7404),function()
hU(c,ap,'plans','biz')local p=fo(c,g)p.me=15;aS(p,120);bi(c.id,8)zZz.pO6=#o.gw
return d(-7413)end)end,nil,am or nil}end
end
end
return e
end
zOo[71]=function(z,j)if j and j~=0 then return a.Self.fame(z,j)end
local b=S()return b.fame and b.fame[z]or 0
end
zOo[72]=function(aG,gO,mG)local b=S()if a.st.min+aG>a.DAY then return d(-466)end
if gO and b.energy<gO then return d(-467)end
if mG and b.cash<mG then return a.F(d(-256),a.money(mG))end
end
zOo[73]=function(c)return a.Law and a.Law.wanted and a.Law.wanted(K.natOf(c))or false end
zOo[74]=function(c)local b=S()local bZ=(b.vet or b.army)and 35 or 45
return{{d(-7213),b.edu>=1},{a.F(d(-7214),bi(c.id),bZ),bi(c.id)>=bZ},{d(-7215),b.shifts>=156},{d(-7216),b.home~=nil and b.home.town==c.id},
{d(-7217),not(b.traits and b.traits.record)},{d(-7218),not JF(c)},{a.F(d(-7219),a.money(rw(c))),b.cash>=rw(c)}}end
zOo[75]=function(c)local b,o=S(),fq()local rO=0
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel>=50 and rO<5 then rO=rO+1 end end
local bI=Z(bi(c.id)*2//5+b.edu*5+(E.q(5)+5)*2+b.skill//12+rO*3-((b.traits and b.traits.record)and 14 or 0)+(o.camp and o.camp.pts or 0),5,96)local n=o.t[c.id]
return bI*100//(bI+42+a.hash(a.st.seed,c.id+(n and n.e or 0),78)%33)end
zOo[76]=function()local q,b,o=a.st,S(),fq()local c=E.town()if b.mayor==c.id then return at.office()end
local e={{'h',d(-5759)..' · '..y.name(c)}}if not y.has(c,'office')then
local z=K.nearest(c.id,'office')e[2]={'t',d(-7224)
..(z and' '..y.name(q.towns[z])..'.'or'')}return e
end
local ab,az=U.mayor(c)local x=bi(c.id)e[#e+1]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.8,az)s.bold(h+100,m+12,d(-2157)..ab,20)s.text(h+100,m+44,d(-7225),16);s.text(h+100,m+64,d(-7226),16)
end}e[#e+1]={'bar',x<0 and d(-404)or d(-7227),x<0 and-x or x}e[#e+1]={'bar',d(-7228),vN(c)}e[#e+1]={'b',d(-7229),function()gH(120,10);o.sp=q.day
fX('speech',{town=c.id,q=5},function(bI)if b.skill<60 then b.skill=b.skill+1 end
a.note(a.F(d(-7230),bi(c.id,2+bI//12)))end)end,d(-7231),o.sp==q.day and d(-7232)or oO(120,10)}
local tM=(18+fr(c)*8)*R
e[#e+1]={'b',d(-7233),function()o.ad=q.day;hU(c,tM,'ads','biz')a.note(a.F(d(-7234),bi(c.id,12)))
end,a.money(tM),o.ad and q.day-o.ad<3 and d(-7235)or oO(0,nil,tM)}local eB=o.camp
if eB and eB.c==c.id then
e[#e+1]={'t',a.F(d(-7236),N(0,eB.day-q.day))}
else
local P=Fh(c)local am=eB and d(-7237)or b.mayor and d(-7238)or o.run and q.day-o.run<168 and a.F(d(-7239),168-q.day+o.run)
for B,g in ipairs(P)do if not am and not g[2]then am=d(-7240)..g[1]..'.'end end
e[#e+1]={'b',d(-7241),function()h5(d(-7242),a.F(d(-7243),vN(c)),d(-7244),function()hU(c,rw(c),'deposit','gov')o.run,o.camp=q.day,{c=c.id,day=q.day+28,pts=0,deb=q.day+12}
bw({'1nD','1nD'},0,_.pairs(az))end)end,d(-7246)..a.money(rw(c)),am or nil}e[#e+1]={'s',d(-7247)}
for B,g in ipairs(P)do e[#e+1]={'s',(g[2]and'+ 'or'- ')..g[1]}end
end
local t={'g',{d(-7248),s.link('work')},{d(-7249),function()zZz.gZ0=0;s.go('cvsum','gift')end},{d(-7250),s.link('great')}}
if rq()then t[#t+1]={d(-7251),s.link('stance')}end
e[#e+1]=t
return e
end
end
do
local E6,GM,K,a,ag,bk,kq,nG,pW,y=Sim.coldEnv[3880]()
zOo[34]=function(c,Q,...)
local g=ag.list[Q]if g and nG[g.id]and a.st and a.st.tl and bk.dry(c,g.id)then return end
local i6=select(2,...)if i6~=2 and not bk.allow and bk.gone(c)then return end
return E6(c,Q,...)end
zOo[35]=function(c,j)local n=a.st and a.st.tl and a.st.tl[c.id]
local o=y.scan(c)if n and not bk.forced and kq(o)then
local ax=o.res-pW(c,n)if ax<=0 then return end
if j>ax then j=ax end
end
return GM(c,j)end
zOo[36]=function()local j,bx={},{}for B,c in ipairs(a.st.towns)do local g=K.natOf(c);if not bx[g]then bx[g]=true;j[#j+1]=g end end
if#j<2 then j[#j+1]=j[1]%#K.NATIONS+1 end
return j
end
end
do
local a,zZz=Sim.coldEnv[3883]()
zOo[38]=function()zZz.gb0=nil;if a.st then a.st.way=nil end end
end
do
local _,a,aj,fC,g6,nW,q5=Sim.coldEnv[3885]()
zOo[39]=function()local q=a.st
local c,b=q and q.ties,q and q.hero
if not c or not b or c.d0==b.day0 then return end
local x,kj,lX=fC(c.f),g6('f'),g6('e')if kj then kj.lt=nil end
if lX then lX.lt=nil end
if x and(x.cl or 0)>=35 then c.fl={f=x.f,n=x.n,s=x.s,age=q5(x),c=b.town,m=c.pm and _.first(c.pm)or(_.pairs({f=c.pf,n=c.pn or 1,s=1})),v=nW(5,60)}end
c.d0,c.f,c.e,c.eh,c.fn,c.en=b.day0,nil,nil,nil,q.day+120+aj(200),q.day+200+aj(300)
end
end
do
local G,I1,M,a,ag,al,c4,cG,d,dC,fA,gu,ol,p5,rQ,s,y,zZz=Sim.coldEnv[3886]()
zOo[40]=function()local q=a.st
local b=q and q.hero
if not b then return end
local H,J,g=dC(),rQ(),ag()H.tr={}for C=1,M(4,#J)do
local u=J[a.hash(q.seed,q.day,C)%#J+1]local kf=G(u.n)==G(p5(b))for B,p in ipairs(H.tr)do kf=kf or p.n==u.n end
if not kf then H.tr[#H.tr+1]={n=u.n,f=u.f,b=u.b,d=u.d,k=u.k,w=u.w}end
end
if zZz.uW1 then return end
for k=#g.worlds,1,-1 do if g.worlds[k].seed==q.seed or k<#g.worlds-6 then table.remove(g.worlds,k)end end
g.worlds[#g.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=y.pair(q.towns[1])}
ol()end
zOo[80]=function(b4,aF,aZ,q)
return{'img',62,function(t,h,m,r)s.round(h,m,r,56)if aZ then s.foot(h,m,r,56);s.hit(h,m,r,56,aZ);s.chevron(h+r-14,m+28)end
if q~=nil then gu(t,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,c4(b4,18,r-36),18)s.text(h+10,m+30,c4(aF,15,r-36),15)
end}end
zOo[81]=function(g)local P=al:get(21)if not g then
return{{'h',d(-10061)},{'img',560,function(B,h,m,r)local br=(r-8)//2
for k,v in ipairs(P)do
local bd,a_=h+(k-1)%2*(br+8),m+(k-1)//2*56
s.round(bd,a_,br,50);s.foot(bd,a_,br,50)s.bold(bd+8,a_+3,c4(G(v[1]),17,br-14),17)s.text(bd+8,a_+27,c4(G(v[2]),14,br-14),14)s.hit(bd,a_,br,50,fA(k))end
end}}end
local e,b={{'h',G(P[g][1])}},a.st and a.st.hero
local cS,ly=b and not b.dead,0
for k,l in ipairs(al:get(g))do
if g>1 then e[#e+1]={'t',cG(G(l))};e[#e+1]={'gap',8}else
local bR=cS and I1(k,b)e[#e+1]={'img',30,function(t,h,m)t:rect(h,m+2,20,20)if bR then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,cG(G(l[1])),20)end}if not bR and ly<4 then e[#e+1]={'s',cG(G(l[2]))}end
if not bR then ly=ly+1 end
end
end
e[#e+1]={'g',{d(-10062),fA(nil)},{d(-10063),fA(g%#P+1)}}return e
end
end
do
local a,aj=Sim.coldEnv[3887]()
zOo[41]=function()local q=a.st
local H,b=q and q.dr,q and q.hero
if not H or not b or H.d0==b.day0 then return end
local v=H.d
if v and(v.st or v.k==2)then H.d,H.ask=nil,nil end
if H.d then H.d.did,H.d.since=-99,q.day end
H.d0,H.past,H.free=b.day0,{},nil
H.o={inc=H.o.inc,left=H.o.left}H.z={none=aj(2)==1 or nil,w=q.day+500}end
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
local eF=J[#J]local g=G.at(a.st.towns[C.town],C.plot)if not g or eF and eF.k==g.id and eF.tier==C.tier and eF.town==C.town and eF.plot==C.plot then return end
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
local X,a,d,pb,xz,y=Sim.coldEnv[3852]()
zOo[47]=function(c,k)local g,A,m=y.at(c,k),a.month(),a.year()for j=1,#xz-1 do
local AB,r,dc=xz[j]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(AB)//100,tonumber(AB)%100
if(r=='any'or g.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and m<=tonumber(dc)then return pb:get(j),j end
end
return pb:get(pb.n),pb.n
end
zOo[48]=function(b,c,k)local g=y.at(c,k)if g.season and a.winter()and select(2,X.season(c,k))==pb.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,c.id*1000+k,31)%100>=60 then return d(-579)end
end
end
do
local BA,E,G,_,a,al,d,gd=Sim.coldEnv[3869]()
zOo[61]=function(w,i)return(G(w):gsub('{h}',function()return _.first(E.name())end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(gd(i))end))end
zOo[62]=function(i,k)if k==3 then return a.F(d(-2810),i.tpl==6 and 20 or 18)end
return BA(al:get('req'..i.tpl)[k+1],i)end
end
do
local D1,Es,R,S,_,a,d,j4,po,y=Sim.coldEnv[3870]()
zOo[63]=function(w,i)local l=type(w)=='table'and a.T(w)or d(w)if not l:find('[{<$]')then return l end
if l:find('{',1,true)then
local ab=i and(i.n or i.name)and _.first(_.name(i))or''local dJ,bz=po(ab,i and i.f)local c=a.st.towns[S().town]
l=l:gsub('{([ngvc])}',function(g)return g=='n'and ab or g=='g'and dJ or g=='v'and bz or y.name(c)end)local du=i and i.f
l=l:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return du and m or h end)end
if l:find('<',1,true)then
local du=S().sex==2
l=l:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return du and m or h end)
end
return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
zOo[64]=function(u)if u.luck then return{s={6},d=50-u.luck,dom='money'}elseif u.try==0 then return{sk='job',d=-10,dom='work'}elseif u.also then return{s={u.try,u.also},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}
elseif u.try then return{s={u.try},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}end
end
zOo[65]=function(z)local o,j=z:byte(1),tonumber(z:match('%d+'))if o==118 and j then
local w=Es:get(j)if not w then return end
local e=z:sub(-1)=='b'return{t=w[1],x=w[e and 4 or 2],o=w[e and 5 or 3]}
elseif o==114 and j then
local u=D1:get(j)return u and{t={'0uA','0uA'},x=u[1],o={u[2],u[3]}}end
return j4:get(z)end
zOo[66]=function()local p=a.st.scenes;local u=p and p[1];return u and u.a end
end
do
local a,ak,d,nq,zE=Sim.coldEnv[3874]()
zOo[67]=function()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
zOo[68]=function()local aY=zE()local e={{'h',d(-4707)},{'t',d(-4708)}}
local f0={}for g in pairs(aY.on)do f0[#f0+1]=g end
table.sort(f0)for B,g in ipairs(f0)do
local u=aY.on[g]local v=ak.defs[u.id]local W,b4=pcall(nq,v and v.t,u.a)local D=v and v.o and v.o[u.i]local Hs,aW=pcall(nq,D and D[1]or'',u.a)e[#e+1]={'b',W and b4 or u.id,function()aY.on[g]=nil;aY.no[g]=true end,nil}
e[#e+1]={'s',Hs and aW or''}end
if#f0==0 then e[#e+1]={'t',d(-4709)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aY.off and d(-4710)or d(-4711),function()aY.off=not aY.off or nil end}return e
end
end
do
local aU,fm,tm,w5=Sim.coldEnv[3855]()
zOo[70]=function(IH,l,fW)local function n(g,j)return l and fm(l,990+g,j)or aU.rollHero(j)end
local x=IH==2
local function e6(g,c)return c[n(g,#c)]end
local fu=x and e6(1,{6,7,8,9,10,14,15,16,7,14})or e6(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local Fm=w5[fW]and n(13,4)>1 and w5[fW]or x and e6(10,{1,4,3,6,4})or e6(10,{1,2,3,5,6,2})local Jj=tm[fW]and n(14,5)<=(fW==24 and 4 or 2)and not(x and tm[fW]==4)and tm[fW]or n(11,3)==1 and(x and e6(12,{2,9,6,3,9})or e6(12,{2,3,4,5,2,12}))or 1
return table.concat({x and e6(2,{1,2,4,5,7,8})or n(2,8),fu,n(3,3),x and e6(4,{1,2,4,4,6,5})or e6(4,{1,2,3,5,6,1}),x and e6(5,{2,5,1,4,2})or n(5,6),x and e6(6,{1,2,5,1,4})or n(6,6),x and e6(7,{1,2,3,3,4,6})or e6(7,{1,2,4,5,1,6}),x and 1 or n(8,2)==1 and 1 or n(9,9),Fm,Jj,n(15,7),n(16,2)==1 and 1 or n(17,6)},'.')
end
end
do
local fp=Sim.coldEnv[3879]()
zOo[77]=function(bq)return fp.case(bq)~=nil end
end
do
local G,a,b9,d,gc,hJ,ql,s,sv,vT,y,zZz=Sim.coldEnv[3892]()
zOo[78]=function(i)if not(i and i.t and a.st.towns[i.t])then return gc()end
local c=a.st.towns[i.t]local g,f=y.at(c,i.i)if not g then return gc()end
if b9.razing(c,i.i)then return{{'h',G(g.name)},{'t',a.F(d(-12673),c.rz[i.i][1])}}end
local cd=y.ownerOf(f)==2
local az=cd and'hero'or'gov'local ug=not cd and y.condOf(f)>0 and(g.cat=='care'or g.id=='church'or g.id=='park')if zZz.oK1.key~=c.id*1000+i.i then zZz.oK1={key=c.id*1000+i.i,n=3}end
local o=hJ(c)[zZz.oK1.n]local e={{'h',a.F(d(-12674),G(g.name))},
{'s',(cd and d(-12675)or d(-12676))
..(ug and d(-12677)or'')},{'h',d(-12678)}}b9.crewRows(e,c,ql(c,g),zZz.oK1.n,function(j)zZz.oK1.n=j end,az)e[#e+1]={'r',d(-12665),a.F(d(-12679),vT(g,o))}
e[#e+1]={'b',a.F(d(-12680),a.money(b9.price(o,ql(c,g),az=='hero'))),function()s.back();sv(c,i.i,g,zZz.oK1.n)end}return e
end
end
do
local E,G,S,_,a,ah,bM,c4,d,eU,f8,fR,gS,gp,r2,s,vi,wZ,yT=Sim.coldEnv[3871]()
zOo[79]=function()local q,b,x=a.st,S(),ah()local e={{'h',d(-4022)},{'t',d(-16523)},{'gap',6}}if not b.dead then return e end
local p=gp()for B,k in ipairs(f8.heirs())do
local g=type(k)=='number'and x.kids[k]or nil
local bm=k=='far'and yT()or nil
local ni=g and c4(g).st or bm and bm.st or vi(p)local a6=g and eU(g)or bm and bm.age or p.age
local ab
if g then ab=gS(g)elseif bm then fR.f,fR.n=bm.f,bm.n;ab=bM(fR)else ab=_.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if ni[h]==ni[H]then return h<H end return ni[h]>ni[H]end)if b.testament then
local a4,fS=a.Household.share(k)e[#e+1]={'r',d(-4024),a4..'/'..fS}end
local function wd(C)return G(E.STATS[C][1])end
e[#e+1]={'img',116,function(t,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()f8.continueAs(k)end)s.bold(h+12,m+7,ab..', '..a6,21)s.text(h+290,m+10,g and(g.f and d(-4025)or d(-4026))or bm and d(-4027)or p.f and d(-4014)or d(-4015),17)
s.text(h+12,m+35,g and(a6<7 and d(-3959)or r2(g))or bm and d(-4028)or d(-4029),17)s.text(h+12,m+58,wd(D[1])..' '..ni[D[1]]..' · '..wd(D[2])..' '..ni[D[2]]..' · '..d(-4030)..a.lower(wd(D[6]))..' '..ni[D[6]],16)
s.text(h+12,m+81,g and G(wZ[g.ch])..((g.cash or 0)>0 and d(-4031)..a.money(g.cash)or'')or bm and d(-4032)or d(-4033),16)s.chevron(h+432,m+46)
end}end
return e
end
end
Sim.ov=zOo error('',0)
