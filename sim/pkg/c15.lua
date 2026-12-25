local zOo={}
do
local E,E9,Ex,Fn,G,I_,S,a,ae,ah,ak,d,dc,fS,gW,iq,nP,p,s,to,y,zZz=Sim.coldEnv[3880]()
zOo[1]=function(gv)local b,A=S(),dc()local x=A.f
if not x then return{{'h',d(-8432)},{'t',d(-8433)}}end
if gv then
return{{'h',x.war and d(-8434)or d(-8435)},
{'t',x.war and d(-8436)
or d(-8437)},{'b',x.war and d(-8438)or d(-8439),E9},{'b',d(-1537),function()s.back()end}}end
local e={{'h',x.war and d(-8440)or d(-8432)},
{'s',d(-8441)..G(gW(x.r))..(x.war and d(-8442)..x.n-1 ..d(-8443)or d(-8444)..a.money(y.wage(E.town(),to[x.r]))..d(-825))},{'img',190,I_}}if not x.war then
e[#e+1]={'t',d(-8445)}e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}
e[#e+1]={'b',d(-8448),function()iq(180,20);b.did.drill=a.st.day
fS('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},Fn)end,nil,b.did.drill==a.st.day and d(-468)or b.town~=x.town and d(-8449)or nP(180,20)or nil}
e[#e+1]={'b',d(-8318),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-8450)
or d(-8451)}if x.med then e[#e+1]={'t',d(-8452)..G(ak:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-8453),ae}return e
end
local bm=x.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-8454)or d(-8455)}
e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}e[#e+1]={'b',d(-8456),Ex,nil,bm>0 and ah(d(-8457),bm)or nil}
e[#e+1]={'b',d(-8458),function()s.go('front',true)end}return e
end
zOo[37]=function()a.st.mil,a.st.band=nil,nil;zZz.cl0,zZz.bI1,zZz.gv2=1,nil,nil end
end
do
local E,H6,HS,Ia,J,M,a,aN,c9,cc,d,eo,g4,hR,hX,k0,ma,rx,s,y=Sim.coldEnv[3872]()
zOo[2]=function()local c,b=E.town(),a.st.hero
local t,ah=c9(),k0(c)local e={{'h',d(-4345)}}if t.mech>0 then e[#e+1]={'r',d(-4365),t.mech}end
local bh
for j,w in ipairs(t.cars)do
local Z=w.t==c.id
bh=bh or Z
e[#e+1]={'img',Z and 168 or 70,function(B,B,m)local o=g4:get(w.m)hR(m,Z and 162 or 64)s.bold(16,m+7,a.T(o[1])..(j==t.car and d(-4366)or''),20)s.text(16,m+33,d(-4367)..w.c..'/10'..d(-4368)..o.kg..d(-4336)..(Z and''or' · '..y.name(a.st.towns[w.t])),17)
if not Z then return end
local h,br=14,m+56
local function cs(aX,a0)s.btn(h,br,148,46,aX,a0);h=h+152;if h>400 then h,br=14,br+52 end end
if w.c<9 then
if ah.made then cs(d(-4369)..a.money(rx(w)),function()cc(hX(w))end)end
if o.k~='boat'then cs(d(-4370),function()cc(H6(w))end)
elseif aN(9)>0 then cs(d(-4371),function()eo(9);w.c=M(10,w.c+3)end)end
end
if j~=t.car then cs(d(-4372),function()t.car=j end)end
cs(d(-4325)..a.money(ma(w)),function()s.ask(table.unpack({d(-4373)..a.T(o[1])..'?',a.F(d(-4374),a.money(ma(w))),d(-830),function()return Ia(j)end}))
end)end}end
if not bh then e[#e+1]={'t',d(-4375)}end
if bh then
for B,n in ipairs(J.roadsOf(c.id))do
local as=n[1]==c.id and n[2]or n[1]
HS(e,n,as,y.name(a.st.towns[as])..': ')end
end
e[#e+1]={'b',d(-4348),s.link('cars'),nil,not ah.mart and d(-461)or nil}return e
end
end
do
local BN,J,a,bg,fm,mv,tu,uN=Sim.coldEnv[3843]()
zOo[3]=function(j)local F={}for v=1,6 do local C=J.side(j,v);if C then F[#F+1]=C end end
return F
end
zOo[4]=function(j)local o=a.st.land:sub(j,j);return o~='s'and o~='l'and o~='m'end
zOo[5]=function(q,aQ,as,ib)local dy=q.land
local ap,ew,q5,an={[aQ]=0},as and{}or nil,{[0]={aQ}},0
local BR
if as then
local function Z(j)local h,m=J.xy(j);return h+m%2*0.5,m*0.866 end
local cd,ce=Z(aQ);local ba,a_=Z(as)local ej=((ba-cd)^2+(a_-ce)^2)^0.5
BR=function(j)local h,m=Z(j);local v=math.abs((ba-cd)*(ce-m)-(cd-h)*(a_-ce))/ej;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=an do
local e=q5[o]if e then
q5[o]=nil
for k=1,#e do
local j=e[k]if ap[j]==o then
if j==as then an=-1;break end
for v=1,6 do
local C=J.side(j,v)local r=C and tu[dy:sub(C,C)]if r then
if ib then
if ib[J.ekey(j,C)]then r=1 else r=r+BR(C)+bg(q.seed,51,j+C)%2+(J.river(j,C)and 3 or 0)end
end
local w=o+r
if not ap[C]or w<ap[C]then
ap[C]=w;if ew then ew[C]=j end
local p=q5[w];if not p then p={};q5[w]=p end
p[#p+1]=C
if w>an then an=w end
end
end
end
end
end
end
if an<0 then break end
o=o+1
end
return ap,ew
end
zOo[11]=function(cn,m4,h,m,k)local lR,lS=h//k,m//k
local ar,iK=h%k,m%k
local function w(i,e)return bg(cn,m4,i,e)%256 end
local an=w(lR,lS)*(k-ar)+w(lR+1,lS)*ar
local EE=w(lR,lS+1)*(k-ar)+w(lR+1,lS+1)*ar
return(an*(k-iK)+EE*iK)//(k*k)end
zOo[12]=function(q)local cn,k=q.seed,J.w*J.h
local kf,F={},{}local jI,hG={},{}for g=1,4 do jI[g]=bg(cn,31,g)%3==0 and 1 or 0 end
jI[bg(cn,32)%4+1]=2
for j=1,k do
local h,m=J.xy(j)local w=(fm(cn,1,h,m,4)*2+fm(cn,5,h,m,2))//3+14
hG[1],hG[2],hG[3],hG[4]=h,J.w-1-h,m,J.h-1-m
for g=1,4 do if hG[g]<3 then w=w-jI[g]*(3-hG[g])*26 end end
kf[j]=w
end
local ho,on={},{}for j=1,k do
local h,m=J.xy(j)if kf[j]<92 and(h==0 or m==0 or h==J.w-1 or m==J.h-1)then ho[j]=true;on[#on+1]=j end
end
local Z=1
while on[Z]do
for v=1,6 do local C=J.side(on[Z],v);if C and not ho[C]and kf[C]<92 then ho[C]=true;on[#on+1]=C end end
Z=Z+1
end
for j=1,k do
local h,m=J.xy(j)local w,lr=kf[j],fm(cn,2,h,m,3)F[j]=ho[j]and's'or w<80 and'l'or w>196 and'm'or w>168 and(lr>130 and'H'or'h')or lr>136 and'f'or'p'
end
local a3,al,d1={},0,0
for j=1,k do
if not a3[j]and F[j]~='s'and F[j]~='l'then
local p,g={j},1
a3[j]=j
while p[g]do
for v=1,6 do local C=J.side(p[g],v);if C and not a3[C]and F[C]~='s'and F[C]~='l'then a3[C]=j;p[#p+1]=C end end
g=g+1
end
if#p>d1 then al,d1=j,#p end
end
end
q.land=table.concat(F)return kf,a3,al
end
zOo[13]=function(bl,bA)if bA%3~=0 then return end
local m=bA//3
local qx=bl-m%2
if m<0 or m>=J.h or qx%2~=0 then return end
local h=qx//2
if h<0 or h>=J.w then return end
return m*J.w+h+1
end
zOo[14]=function(eS,iA,eL,cb)
local v=iA%3==1 and 1 or-1
eL[1],eL[2],eL[3]=uN(eS,iA+2*v)or 0,uN(eS-1,iA-v)or 0,uN(eS+1,iA-v)or 0
if cb then cb[1],cb[2],cb[3],cb[4],cb[5],cb[6]=eS,iA-2*v,eS-1,iA+v,eS+1,iA+v end
end
zOo[15]=function(q,kf)local cn,dy=q.seed,q.land
local function oO(j)local o=dy:sub(j,j);return o=='s'or o=='l'end
local ke={}for j=1,J.w*J.h do
local o=dy:sub(j,j)if o=='m'or o=='h'or o=='H'then ke[#ke+1]={j,bg(cn,41,j)%1000-(o=='m'and 400 or 0)}end
end
table.sort(ke,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local vQ,hp,wt={},{},{}
local eL,cb,zl={},{},{}local ic=0
for B,FX in ipairs(ke)do
if ic>=6 then break end
local h,m=J.xy(FX[1])local eS,iA=2*h+m%2,3*m-2
local bu,iH,Y={},{},false
for B=1,70 do
local K=(eS+8)*256+iA+8
bu[K]=true
mv(eS,iA,eL,cb)if wt[K]and#iH>0 then Y=true;break end
local bQ=false
for g=1,3 do if eL[g]>0 and oO(eL[g])then bQ=true end end
if bQ then Y=#iH>0;break end
local ba,a_,kQ,o6
for g=1,5,2 do
local eO,cZ=cb[g],cb[g+1]if not bu[(eO+8)*256+cZ+8]then
mv(eO,cZ,zl)local N,e9,i,e=0,0,nil,nil
for p=1,3 do
local j=zl[p]
N=N+(j>0 and kf[j]or 300);e9=e9+1
if j>0 and(j==eL[1]or j==eL[2]or j==eL[3])then if i then e=j else i=j end end
end
if i and e then
local w=N*4//e9+bg(cn,43,eO,cZ)%40
if not kQ or w<kQ then ba,a_,kQ,o6=eO,cZ,w,J.ekey(i,e)end
end
end
end
if not ba then break end
iH[#iH+1]=o6;iH[#iH+1]=K
eS,iA=ba,a_
end
if Y and#iH>=8 then
ic=ic+1
for g=1,#iH,2 do
if not hp[iH[g]]then hp[iH[g]]=true;vQ[#vQ+1]=iH[g]end
wt[iH[g+1]]=true
end
wt[(eS+8)*256+iA+8]=true
end
end
q.riv=vQ
J.riv=nil
end
zOo[16]=function(q,a3,u5)local O,dA,dF={},0,0
for j=1,J.w*J.h do
if a3[j]==u5 and J.free(j)then
local h,m=J.xy(j)local hG=(h==0 or m==0 or h==J.w-1 or m==J.h-1)and 1000000000 or 0
O[#O+1]={j,bg(q.seed,7,j)%1000000+hG}dA,dF=dA+h,dF+m
end
end
table.sort(O,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local ct=J.idx(dA//#O,dF//#O)local al,c7=O[1][1],9999
for B,u in ipairs(O)do
local v=J.dist(u[1],ct)*4+u[2]%4
if v<c7 and u[2]<1000000000 then al,c7=u[1],v end
end
local ca={al}for dW=6,2,-1 do
for B,u in ipairs(O)do
if#ca>=J.TOWNS then break end
local Y=u[2]<1000000000 or dW==2
for B,t in ipairs(ca)do if J.dist(t,u[1])<dW then Y=false;break end end
if Y then ca[#ca+1]=u[1]end
end
end
return ca
end
zOo[17]=function(q,bB)local G,gY,cz=q.towns,{},{}local function ds(i,e)if i>e then i,e=e,i end
local K=i*100+e
if cz[K]then return end
cz[K]=true
gY[#gY+1]={i,e,bB[i][e],0,{}}end
for i=1,#G do
local bY,hV
for e=1,#G do
if e~=i then
if not bY or bB[i][e]<bB[i][bY]then hV,bY=bY,e
elseif not hV or bB[i][e]<bB[i][hV]then hV=e end
end
end
ds(i,bY);ds(i,hV)end
local mD={}
local function l6(i)while mD[i]~=i do i=mD[i]end return i end
for i=1,#G do mD[i]=i end
for B,n in ipairs(gY)do mD[l6(n[1])]=l6(n[2])end
while true do
local qV,tM,c7
for i=1,#G do
for e=i+1,#G do
if l6(i)~=l6(e)then
local v=bB[i][e]if not c7 or v<c7 then qV,tM,c7=i,e,v end
end
end
end
if not qV then break end
ds(qV,tM);mD[l6(qV)]=l6(tM)end
table.sort(gY,function(f,p)if f[3]~=p[3]then return f[3]<p[3]end if f[1]~=p[1]then return f[1]<p[1]end return f[2]<p[2]end)q.roads=gY
end
zOo[18]=function(q,n,ib)local aQ,as=q.towns[n[1]].cells[1],q.towns[n[2]].cells[1]
local B,ew=BN(q,aQ,as,ib)local af,Z={},as
while Z do table.insert(af,1,Z);Z=ew[Z]end
if af[1]~=aQ then af={aQ,as}end
for g=1,#af-1 do ib[J.ekey(af[g],af[g+1])]=true end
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
zOo[20]=function(q,bB,k)local iE={1}while#iE<k do
local al,ga
for z,c in ipairs(q.towns)do
local bS=1000000
for B,o in ipairs(iE)do if bB[o][z]<bS then bS=bB[o][z]end end
if c.rank>=2 and bS<100000 and bS>(ga or 0)then al,ga=z,bS end
end
if not al then break end
iE[#iE+1]=al
end
for z,c in ipairs(q.towns)do
local bn,bS=1,1000000
for g,o in ipairs(iE)do if bB[o][z]<bS then bn,bS=g,bB[o][z]end end
c.nat=bn
end
for g,o in ipairs(iE)do q.towns[o].cap=true;q.towns[o].nat=g end
local F={}
for j=1,#q.land do
local o=q.land:sub(j,j)local bn=0
if o~='s'then
local bS=1000
for B,c in ipairs(q.towns)do local v=J.dist(j,c.cells[1]);if v<bS then bS,bn=v,c.nat end end
end
F[j]=tostring(bn)end
q.nat,q.nn=table.concat(F),#iE
end
zOo[69]=function(aQ,c0)local my=J.reach(aQ)local j2
for z,c in ipairs(a.st.towns)do
if z~=aQ and my[z]and a.Town.has(c,c0)and(not j2 or my[z]<my[j2])then j2=z end
end
if j2 then return j2,{mins=my[j2]}end
end
end
do
local A9,F1,GG,J,a,ag,bI,bg,bq,g7,hI,i8,iX,jj,lx,s3,sv,vN,y=Sim.coldEnv[3844]()
zOo[6]=function(c)if#c.cells>=4 then return false end
local al,tN
for B,o in ipairs(c.cells)do
for B,j in ipairs(J.near(o))do
if J.free(j)and not J.owner(j)then
local dj=true
for B,C in ipairs(J.near(j))do local D=J.owner(C);if D and D~=c.id then dj=false end end
local b=bg(a.st.seed,c.id,j)%1000
if dj and(not tN or b<tN)then al,tN=j,b end
end
end
end
if not al then return false end
if not c.rank and#c.cells>=2 and not c.wardBase then c.wardBase=#c.cells end
c.cells[#c.cells+1]=al
for B=1,36 do c.plots[#c.plots+1]=0 end
J.own=nil;y.touch(c)return true
end
zOo[7]=function(c,g)local dG=(g.cat=='prod')and 2 or(g.cat=='home')and 1 or 0
for B=1,2 do
local al,ji
for j=1,#c.plots do
local f=c.plots[j]local ou=f~=0 and jj(f)==0 and y.ownerOf(f)~=2
if f==0 or ou then
local C=(j-1)%36
local v=math.abs(2*(C//6)-5)+math.abs(2*(C%6)-5)+(j-1)//36*6
local l=(dG==0 and v or dG==2 and-v or math.abs(v-7))*4+bg(c.id,j,5)%7+(ou and 60 or 0)if not ji or l<ji then al,ji=j,l end
end
end
if al then return al end
if not hI(c)then return end
end
end
zOo[8]=function(c,k)local bm=k
for j=1,#c.plots do
if bm==0 then break end
local f=c.plots[j]local g=ag.list[f&63]if g and g.cap>0 and i8(f)==g7 and(y.ownerOf(f)~=2 or g.cap>8)then
local ad=g.cap-iX(f)if ad>bm then ad=bm end
if ad>0 then c.plots[j]=f+(ad<<8);bm=bm-ad end
end
end
a.st.outside=a.st.outside-(k-bm)y.touch(c)return k-bm
end
zOo[9]=function(c)
local cn=a.st.seed
local function b(k)return bg(cn,c.id,k,21)end
local gk,lr,kh,ja=J.around(c,'p'),J.around(c,'f'),J.around(c,'h'),J.around(c,'w')local function cR(z,k)for B=1,k do y.build(c,ag.by[z],true)end end
local n=c.rank
if n==4 then for B=1,3 do hI(c)end elseif n==3 then hI(c)end
if n==1 then
cR('farm',gk>0 and 1+b(1)%5 or 1)if ja>0 and b(2)%2==0 then cR('fishery',1+b(4)%2)end
if lr>0 and b(3)%2==0 then cR('sawmill',1)end
if b(5)%4==0 then cR('workshop',1)end
elseif n==2 then
cR('farm',1+b(3)%3);cR('workshop',2+b(1)%4)if lr>0 then cR('sawmill',1)end
if ja>0 then cR('fishery',1)end
if kh>0 and b(2)%2==0 then cR('mine',1)end
if y.rail(c)then cR('factory',1+b(4)%2)end
elseif n==3 then
cR('farm',b(3)%3);cR('workshop',3+b(4)%4);cR('factory',3+b(1)%4)if kh>0 and b(2)%2==0 then cR('mine',1)end
else
cR('workshop',6);cR('factory',15+b(1)%4)end
for B=1,200 do if not y.week(c,true)then break end end
for j=1,#c.plots do
if c.plots[j]==0 then
local n=bg(cn,c.id,j,62)%100
if n<(#c.plots>72 and 30 or 9)then
local Q=n%3==0 and ag.by.workshop or 1+bg(cn,c.id,j,63)%2
c.plots[j]=bq(Q,lx,bg(cn,c.id,j,64)%11,0,n<4 and 0 or 1+n%4)end
end
end
y.touch(c)if y.scan(c).free<#c.plots//12 then
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]local n=bg(cn,c.id,j,65)%100
if g and g.cap>0 and n<14 then
a.st.outside=a.st.outside+iX(f)
c.plots[j]=n<5 and 0 or bq(f&63,lx,0,0,n<10 and 0 or 1+n%4)end
end
y.touch(c)end
local o=y.scan(c)c.folk,c.biz,c.gov=o.res*300,o.jobs*500,o.res*100
a.st.world=0;a.st.worldBig=-1
c.rank=nil
end
zOo[21]=function(c)local b=a.st.hero
local al
for j=#c.plots,1,-1 do
local f=c.plots[j]local g=ag.list[f&63]if g and g.cap>0 and i8(f)==g7 and y.ownerOf(f)==0 and not(b and b.home and b.home.town==c.id and b.home.plot==j)and(not al or f&63<c.plots[al]&63)then al=j end
end
if not al then return end
a.st.outside=a.st.outside+iX(c.plots[al])c.plots[al]=0
y.touch(c)if a.People and b then a.People.closed(c,al)end
return al
end
zOo[22]=function(c,Q,bC,iZ,Z)local g=ag.list[Q]local j=Z or bI(c,g)or g.cat~='home'and iZ~=2 and GG(c)
if not j then return end
c.plots[j]=bC and bq(Q,g7,0,iZ or(g.pub and 1 or 0),4+bg(a.st.seed,c.id,j,61)%7)or bq(Q,s3,ag.weeks(g),iZ or(g.pub and 1 or 0))y.touch(c)return j
end
zOo[23]=function(c,k)local bm=k
for j=#c.plots,1,-1 do
if bm==0 then break end
local f=c.plots[j]
local g=ag.list[f&63]if g and g.cap>0 and i8(f)==g7 then
local F=iX(f)if F>bm then F=bm end
if F>0 then c.plots[j]=f-(F<<8);bm=bm-F end
end
end
a.st.outside=a.st.outside+(k-bm)y.touch(c)end
zOo[24]=function(c,bK)local an=bK<150 and 1 or bK<600 and 2 or bK<2000 and 3 or 4
if bK>=2500 and a.year()>=ag.list[ag.by.block].from then an=5 end
local n=bg(a.st.seed,c.id,y.scan(c).cap,33)%10
local Q=n<5 and an or n<8 and an-1 or an-2
return Q<1 and 1 or Q,an
end
zOo[25]=function(c,Q)for cX=1,Q-1 do
for j=#c.plots,1,-1 do
local f=c.plots[j]if f&63==cX and i8(f)==g7 and y.ownerOf(f)==0 then
c.plots[j]=sv(f-cX+Q,a.st.hero and 10 or 4+bg(a.st.seed,c.id,j,61)%7)y.touch(c)return true
end
end
end
end
zOo[26]=function(c,o,dS,fe)local Q,an=F1(c,o.res+fe)
if not dS then
for cX=an,1,-1 do if vN(c,cX)then return ag.list[cX].cap end end
if(o.up[Q]or 0)>0 then return end
end
local ap=y.cost(c,ag.list[Q])*3//5
if not dS and c.folk<ap then return end
local aG,ad=o.cap,0
local m9=o.free<=#c.plots//10 and#c.cells>=(c.id==1 and 4 or 2)
if m9 and A9(c,an)then ad=y.scan(c).cap-aG
elseif not y.build(c,Q,dS)then
if not A9(c,an)then return end
ad=y.scan(c).cap-aG
elseif dS then ad=ag.list[Q].cap end
if not dS then a.pay({c.id,'folk'},'world',ap,'build')end
return ad
end
end
do
local a,d=Sim.coldEnv[3861]()
zOo[10]=function(bm)return{{'h',d(-805)},{'t',a.F(d(-806),bm or'')}}end
end
do
local E,a=Sim.coldEnv[3845]()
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
local er,h0=Sim.coldEnv[3847]()
zOo[28]=function()er.day,er.h,er.t=-1,nil,nil;h0.day,h0.h=-1,nil end
end
do
local a,jJ,oT,y=Sim.coldEnv[3852]()
zOo[29]=function(c,n,ae)local O={}for j=1,#c.plots do
if y.isOpen(c,j)then
local g,f=y.at(c,j)if ae and g.cap>0 and y.numOf(f)>0 or not ae and g.jobs>0 then O[#O+1]=j end
end
end
return#O>0 and O[n%#O+1]or 0
end
zOo[30]=function(b,c)local n=a.hash(a.st.seed,c.id,77)local ae=jJ(c,n,true)local j9=n//7%#oT+1
b.fam=j9
local aN=math.max(17,b.age0 or 17)
local i,e,da=aN+21+n%9,aN+24+n//13%9,72+n//29%14
if i<=da then b.pp[#b.pp+1]={f=true,n=n//3%12+1,s=j9,age=i,town=c.id,rel=80,met=a.st.day,lent=0,kin=1,home=ae,work=i<62 and jJ(c,n//11,false)or 0}end
if e<=da then b.pp[#b.pp+1]={f=false,n=n//5%12+1,s=j9,age=e,town=c.id,rel=80,met=a.st.day,lent=0,kin=2,home=ae,work=e<62 and jJ(c,n//17,false)or 0}end
if ae>0 then b.home=b.pp[1]and{town=c.id,plot=ae,kin=true}or{town=c.id,plot=ae,rent=true,owe=0}end
end
end
do
local a,zZz=Sim.coldEnv[3867]()
zOo[31]=function()if zZz.mX2~=a.st then zZz.kr0,zZz.mX2,zZz.mR1={},nil,nil end end
end
do
local DV,E,G,I,M,P,R,V,W,a,ah,at,b5,bP,bf,bu,d,f1,fR,fS,jF,jl,oa,oy,qE,s,vk,wV,wW,y,zf,zg,zZz=Sim.coldEnv[3874]()
zOo[32]=function()zZz.cS2,zZz.d93,zZz.rG0,zZz.cl1=nil,0,nil,1;a.Plan.running=nil end
zOo[46]=function(c,C)return P(2*R,E.pay(c,1)//6*C[6]//10)end
zOo[49]=function(c)local F,de,hk,_={},{},a.month(),a.st.day
for g=1,24 do
local j=a.hash(a.st.seed,_,c.id*37+g,981)%#wV+1
if not de[j]then
de[j]=true
local l=wV[j]local A,bW=tonumber(l:match('^%d+'))or 0,l:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and hk>=i and hk<=e or i>e and(hk>=i or hk<=e))and(l:sub(1,1)=='d')==(#F==3)and(not bW or y.count(c,bW)>0)then
F[#F+1]=j
if#F==4 then break end
end
end
end
return F
end
zOo[50]=function(c,aL)return aL+(y.count(c,'police')>0 and 8 or 0)-E.q(6)*2-E.q(3)*2 end
zOo[51]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bP()local e={{'h',d(-5671)},{'s',y.name(c)..d(-5672)},
{'t',r.gig==q.day and d(-5673)or d(-5674)}}
for B,j in ipairs(vk(c))do
local C=wW:get(j)local v=C[8]local fA=v and bu(c,v[2])e[#e+1]={'s',G(C[2])..' '..a.span(C[4])..d(-5675)..C[5]..' · '..G(qE:get(C[3])[4])..(v and d(-5676)..(fA<12 and d(-5677)or fA<22 and d(-5678)or d(-5679))or'')}
e[#e+1]={'b',G(C[1]),function()zf(j)end,d(-5680)..at(zg(c,C)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-5681),function()zf(j,true)end}end
end
local As=y.find(c,'odd')
if#As>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-5682)}for B,j in ipairs(As)do
local am,r=V.can(V.by.odd,j),V.season(c,j)e[#e+1]={'b',G(r[3]),function()V.run(V.by.odd,j);jl()end,G(y.at(c,j).name)..' · '..at(V.ODD*r[5]//100)..((r[9]or 0)>0 and d(-5683)or''),am}
end
end
return e
end
zOo[52]=function(c5,k,aR)if k>0 then
if c5~='world'then k=M(k,P(0,a.st.towns[c5[1]][c5[2]]))end
if k>0 then a.pay(c5,'hero',k,aR)end
elseif k<0 then
k=-M(-k,P(0,a.st.hero.cash))if k<0 then a.pay('hero',c5,-k,aR)end
end
return k
end
zOo[53]=function(k)local b=a.st.hero
k=M(100,b.skill+k)-b.skill
if k<=0 then return''end
b.skill=b.skill+k
return' '..fR(b.job and jF(a.st.towns[b.job.town],b.job.plot))..' +'..k..'.'end
zOo[54]=function(bG)return bG<35 and 0 or bG<60 and 1 or bG<85 and 2 or 3 end
zOo[55]=function(z,eF,bQ)
local h3=a.Games
if h3 and h3[z]then return h3[z](eF,bQ)end
local b=a.st.hero
bQ(W(20+b.skill*2//5+E.q(tonumber(DV:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
zOo[56]=function(l,Q,av,b2)zZz.cS2={s=l,k=Q,g=av,t=b2}s.go('work_done')end
zOo[57]=function(j,gk)local q,b,c,r=a.st,a.st.hero,E.town(),bP()local C=wW:get(j)if E.held(b)then return a.note(E.held(b))end
if r.gig==q.day then return a.note(d(-5663))end
if b.energy<C[5]+6 then return a.note(d(-5664))end
if q.min+C[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,b.energy=q.day,q.min+C[4],b.energy-C[5]
E.fx({food=-5})local function bQ(bG)local l=gk and 1 or f1(bG)local v=C[8]local k=b5({c.id,'biz'},zg(c,C)*({25,75,100,135})[l+1]//100,'gig')local av=k>0 and ah(d(-5665),at(k))or d(-5666)
av=av..(l>0 and oa(l)or'')if l==3 then
E.fx({mood=6})if not v then bf(2);av=av..d(-5661)end
end
if v then
if a.rnd(100)<=bu(c,v[2]+(l==0 and 14 or l==3 and-8 or 0))then av=av..d(-5667)..(I.caught(c,v[1],v[3],v[4])or'')
else av=av..d(-5668)end
end
a.news({'1Ob','1Ob'},c.id,C[1])oy(l,C[3],gk and d(-5670)..' '..av or av,G(C[1]))
end
if gk then return bQ(0)end
fS(C[3],{lv=b.skill>=45 and 3 or b.skill>=15 and 2 or 1,dark=C[8]and true or nil},bQ)end
end
do
local CH,Cp,E,ET,J,Jd,M,P,R,S,U,W,a,aS,aa,aj,au,bf,bs,bt,d,e3,fP,fS,ff,fj,fk,gG,gy,hN,hZ,i9,nC,oA,oK,pH,qd,rc,ri,s,vA,xd,y,zh,zZz=Sim.coldEnv[3877]()
zOo[33]=function()local o=a.st and a.st.civ
if not o then return end
if o.of then oK(a.st.towns[o.of.c])end
o.of,o.camp,o.app,o.hunt,o.trail,o.dirt,o.honor=nil,nil,nil,nil,{},0,0
end
zOo[58]=function(b1)return s.tabs(b1,zZz.cl1,function(g)zZz.cl1=g;nC[zZz.BU2]=g end)end
zOo[59]=function(t,g,h,m)local r=fP:get(g)for B,p in ipairs(r.sign)do
local f={}for j=1,#p,2 do f[j],f[j+1]=h+p[j],m+p[j+1]end
t:polyline(f)end
for B,p in ipairs(r.solid)do s.fill(h+p[1],m+p[2],p[3],p[4])end
end
zOo[60]=function()
Cp('great')local q,b,o=a.st,S(),fj()local c=E.town()local e={{'h',d(-7250)},{'s',d(-7386)},{'img',66,function(t,h,m,r)local g=0
for z in('dam light crane mast star stat park'):gmatch('%S+')do qd(t,z,h+34+g*64,m+36);g=g+1 end
s.fill(h,m+60,r,2)end}}local t=zZz.pz6 and o.gw[zZz.pz6]if t then
local r=fP:get(t.k)local n1=q.towns[t.c]e[#e+1]={'t',a.T(r[1])..(t.nm and' «'..E.name()..'»'or'')..' · '..y.name(n1)..(t.e and d(-7387)..t.e or d(-7388)..t.y)}
e[#e+1]={'bar',d(-7389),t.e and 100 or M(99,t.p*10//r[2])}e[#e+1]={'t',d(-7390)..zh(t.k)}e[#e+1]={'r',d(-7391),a.money(r[2]*bs(n1,100))}if t.e then
e[#e+1]={'r',d(-7392),a.money(pH(t))..d(-825)}
e[#e+1]={'bar',d(-6754),(t.q or 10)*10,t.q or 10}if(t.q or 10)<4 then e[#e+1]={'s',d(-7393)}end
end
e[#e+1]={'r',d(-7394),t.me..d(-1751)}
e[#e+1]={'s',t.me>=25 and d(-7395)or a.F(d(-7396),a.money(40*R))}
if not t.e then
local aB=(6+fk(n1))*R
e[#e+1]={'b',d(-537),function()gG(300,26);t.day=q.day;t.me=t.me+1
a.pay({n1.id,'gov'},'hero',M(aB,P(0,n1.gov)),'wages')if b.skill<40 then b.skill=b.skill+1 end
a.note(a.F(d(-7397),a.money(aB))..a.T(e3:get('shift')[a.rnd(3)]))
aS(t,15)if not t.e and a.rnd(5)==1 then aj.push('gw'..a.rnd(3),{c=t.c,w=t.k})end
end,d(-7398),b.town~=t.c and d(-7399)..y.name(n1)..'.'or t.day==q.day and d(-7400)or oA(300,30)}
e[#e+1]={'b',d(-7401),function()zZz.gV0,zZz.ze3=0,t;s.go('cvsum','great')end}end
e[#e+1]={'b',d(-7402),function()zZz.pz6=nil end}return e
end
e[#e+1]=i9({d(-7403),d(-7404),d(-7405)})
if zZz.cl1>3 then zZz.cl1=1 end
if zZz.cl1==3 then
local r=au.works and au.works()or{}for g=2,#r do e[#e+1]=r[g]end
return e
end
if zZz.cl1==1 then
e[#e+1]={'s',d(-7406)}
if#o.gw==0 then e[#e+1]={'t',d(-7407)}end
for g=#o.gw,1,-1 do
local p=o.gw[g]local r=fP:get(p.k)e[#e+1]={'b',a.T(r[1])..' · '..y.name(q.towns[p.c]),function()zZz.pz6=g end,p.e and d(-7408)..p.e or M(99,p.p*10//r[2])..'%'}end
else
local ap=600*R
e[#e+1]={'t',y.name(c)..a.F(d(-7409),a.money(ap))}
local am=CH(c.id)and d(-7410)or b.mayor~=c.id and bf(c.id)<25 and d(-7411)or oA(0,nil,ap)
for g in xd:gmatch('%S+')do
if gy(c,g)then
local r=fP:get(g)e[#e+1]={'b',a.T(r[1]),function()hZ(a.T(r[1])..'?',a.F(d(-7412),zh(g),a.money(r[2]*bs(c,100)),a.money(ap)),d(-7404),function()
hN(c,ap,'plans','biz')local p=ff(c,g)p.me=15;aS(p,120);bf(c.id,8)zZz.pz6=#o.gw
return d(-7413)end)end,nil,am or nil}end
end
end
return e
end
zOo[71]=function(z,k)if k and k~=0 then return a.Self.fame(z,k)end
local b=S()return b.fame and b.fame[z]or 0
end
zOo[72]=function(aF,fy,mt)local b=S()if a.st.min+aF>a.DAY then return d(-466)end
if fy and b.energy<fy then return d(-467)end
if mt and b.cash<mt then return a.F(d(-256),a.money(mt))end
end
zOo[73]=function(c)return a.Law and a.Law.wanted and a.Law.wanted(J.natOf(c))or false end
zOo[74]=function(c)local b=S()local bW=(b.vet or b.army)and 35 or 45
return{{d(-7213),b.edu>=1},{a.F(d(-7214),bf(c.id),bW),bf(c.id)>=bW},{d(-7215),b.shifts>=156},{d(-7216),b.home~=nil and b.home.town==c.id},
{d(-7217),not(b.traits and b.traits.record)},{d(-7218),not Jd(c)},{a.F(d(-7219),a.money(ri(c))),b.cash>=ri(c)}}end
zOo[75]=function(c)local b,o=S(),fj()local rC=0
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel>=50 and rC<5 then rC=rC+1 end end
local bG=W(bf(c.id)*2//5+b.edu*5+(E.q(5)+5)*2+b.skill//12+rC*3-((b.traits and b.traits.record)and 14 or 0)+(o.camp and o.camp.pts or 0),5,96)local n=o.t[c.id]
return bG*100//(bG+42+a.hash(a.st.seed,c.id+(n and n.e or 0),78)%33)end
zOo[76]=function()local q,b,o=a.st,S(),fj()local c=E.town()if b.mayor==c.id then return au.office()end
local e={{'h',d(-5759)..' · '..y.name(c)}}if not y.has(c,'office')then
local z=J.nearest(c.id,'office')e[2]={'t',d(-7224)
..(z and' '..y.name(q.towns[z])..'.'or'')}return e
end
local ab,aA=U.mayor(c)local x=bf(c.id)e[#e+1]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.8,aA)s.bold(h+100,m+12,d(-2157)..ab,20)s.text(h+100,m+44,d(-7225),16);s.text(h+100,m+64,d(-7226),16)
end}e[#e+1]={'bar',x<0 and d(-404)or d(-7227),x<0 and-x or x}e[#e+1]={'bar',d(-7228),vA(c)}e[#e+1]={'b',d(-7229),function()gG(120,10);o.sp=q.day
fS('speech',{town=c.id,q=5},function(bG)if b.skill<60 then b.skill=b.skill+1 end
a.note(a.F(d(-7230),bf(c.id,2+bG//12)))end)end,d(-7231),o.sp==q.day and d(-7232)or oA(120,10)}
local tA=(18+fk(c)*8)*R
e[#e+1]={'b',d(-7233),function()o.ad=q.day;hN(c,tA,'ads','biz')a.note(a.F(d(-7234),bf(c.id,12)))
end,a.money(tA),o.ad and q.day-o.ad<3 and d(-7235)or oA(0,nil,tA)}local es=o.camp
if es and es.c==c.id then
e[#e+1]={'t',a.F(d(-7236),P(0,es.day-q.day))}
else
local O=ET(c)local am=es and d(-7237)or b.mayor and d(-7238)or o.run and q.day-o.run<168 and a.F(d(-7239),168-q.day+o.run)
for B,g in ipairs(O)do if not am and not g[2]then am=d(-7240)..g[1]..'.'end end
e[#e+1]={'b',d(-7241),function()hZ(d(-7242),a.F(d(-7243),vA(c)),d(-7244),function()hN(c,ri(c),'deposit','gov')o.run,o.camp=q.day,{c=c.id,day=q.day+28,pts=0,deb=q.day+12}
bt({'1nD','1nD'},0,aa.pairs(aA))end)end,d(-7246)..a.money(ri(c)),am or nil}e[#e+1]={'s',d(-7247)}
for B,g in ipairs(O)do e[#e+1]={'s',(g[2]and'+ 'or'- ')..g[1]}end
end
local t={'g',{d(-7248),s.link('work')},{d(-7249),function()zZz.gV0=0;s.go('cvsum','gift')end},{d(-7250),s.link('great')}}
if rc()then t[#t+1]={d(-7251),s.link('stance')}end
e[#e+1]=t
return e
end
end
do
local EI,Gn,J,a,ag,bj,kj,nu,pH,y=Sim.coldEnv[3879]()
zOo[34]=function(c,Q,...)
local g=ag.list[Q]if g and nu[g.id]and a.st and a.st.tl and bj.dry(c,g.id)then return end
local iZ=select(2,...)if iZ~=2 and not bj.allow and bj.gone(c)then return end
return EI(c,Q,...)end
zOo[35]=function(c,k)local n=a.st and a.st.tl and a.st.tl[c.id]
local o=y.scan(c)if n and not bj.forced and kj(o)then
local ax=o.res-pH(c,n)if ax<=0 then return end
if k>ax then k=ax end
end
return Gn(c,k)end
zOo[36]=function()local k,bu={},{}for B,c in ipairs(a.st.towns)do local g=J.natOf(c);if not bu[g]then bu[g]=true;k[#k+1]=g end end
if#k<2 then k[#k+1]=k[1]%#J.NATIONS+1 end
return k
end
end
do
local a,zZz=Sim.coldEnv[3882]()
zOo[38]=function()zZz.f60=nil;if a.st then a.st.way=nil end end
end
do
local a,aa,ai,fw,g_,nK,qS=Sim.coldEnv[3884]()
zOo[39]=function()local q=a.st
local c,b=q and q.ties,q and q.hero
if not c or not b or c.d0==b.day0 then return end
local x,kb,lM=fw(c.f),g_('f'),g_('e')if kb then kb.lt=nil end
if lM then lM.lt=nil end
if x and(x.cl or 0)>=35 then c.fl={f=x.f,n=x.n,s=x.s,age=qS(x),c=b.town,m=c.pm and c.pm:match('^%S+')or(aa.pairs({f=c.pf,n=c.pn or 1,s=1})),v=nK(5,60)}end
c.d0,c.f,c.e,c.eh,c.fn,c.en=b.day0,nil,nil,nil,q.day+120+ai(200),q.day+200+ai(300)end
end
do
local G,IB,M,a,ag,ak,c2,cF,d,dw,fu,gp,n7,pR,rF,s,y,zZz=Sim.coldEnv[3885]()
zOo[40]=function()local q=a.st
local b=q and q.hero
if not b then return end
local H,L,g=dw(),rF(),ag()H.tr={}for C=1,M(4,#L)do
local u=L[a.hash(q.seed,q.day,C)%#L+1]local j7=G(u.n)==G(pR(b))for B,p in ipairs(H.tr)do j7=j7 or p.n==u.n end
if not j7 then H.tr[#H.tr+1]={n=u.n,f=u.f,b=u.b,d=u.d,k=u.k,w=u.w}end
end
if zZz.uM1 then return end
for j=#g.worlds,1,-1 do if g.worlds[j].seed==q.seed or j<#g.worlds-6 then table.remove(g.worlds,j)end end
g.worlds[#g.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=y.pair(q.towns[1])}
n7()end
zOo[80]=function(b2,aE,a0,q)return{'img',62,function(t,h,m,r)s.round(h,m,r,56)if a0 then s.foot(h,m,r,56);s.hit(h,m,r,56,a0);s.chevron(h+r-14,m+28)end
if q~=nil then gp(t,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,c2(b2,18,r-36),18)
s.text(h+10,m+30,c2(aE,15,r-36),15)end}end
zOo[81]=function(g)local O=ak:get(21)if not g then
return{{'h',d(-10061)},{'img',560,function(B,h,m,r)local bo=(r-8)//2
for j,v in ipairs(O)do
local ba,a_=h+(j-1)%2*(bo+8),m+(j-1)//2*56
s.round(ba,a_,bo,50);s.foot(ba,a_,bo,50)s.bold(ba+8,a_+3,c2(G(v[1]),17,bo-14),17)s.text(ba+8,a_+27,c2(G(v[2]),14,bo-14),14)s.hit(ba,a_,bo,50,fu(j))end
end}}end
local e,b={{'h',G(O[g][1])}},a.st and a.st.hero
local cQ,ln=b and not b.dead,0
for j,l in ipairs(ak:get(g))do
if g>1 then e[#e+1]={'t',cF(G(l))};e[#e+1]={'gap',8}else
local bQ=cQ and IB(j,b)e[#e+1]={'img',30,function(t,h,m)t:rect(h,m+2,20,20)if bQ then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,cF(G(l[1])),20)end}if not bQ and ln<4 then e[#e+1]={'s',cF(G(l[2]))}end
if not bQ then ln=ln+1 end
end
end
e[#e+1]={'g',{d(-10062),fu(nil)},{d(-10063),fu(g%#O+1)}}return e
end
end
do
local a,ai=Sim.coldEnv[3886]()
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
local a=Sim.coldEnv[3887]()
zOo[42]=function()local H=a.st and a.st.ech;if H then a.st.ech={e=H.e,ed=H.ed,done=H.done}end end
end
do
local G,a=Sim.coldEnv[3894]()
zOo[43]=function(b)local C=b.job
if not C then return end
b.posts=b.posts or{}local L=b.posts
local ew=L[#L]local g=G.at(a.st.towns[C.town],C.plot)if not g or ew and ew.k==g.id and ew.tier==C.tier and ew.town==C.town and ew.plot==C.plot then return end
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
local V,a,d,oY,xi,y=Sim.coldEnv[3851]()
zOo[47]=function(c,j)local g,A,m=y.at(c,j),a.month(),a.year()for k=1,#xi-1 do
local Ag,r,da=xi[k]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(Ag)//100,tonumber(Ag)%100
if(r=='any'or g.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and m<=tonumber(da)then return oY:get(k),k end
end
return oY:get(oY.n),oY.n
end
zOo[48]=function(b,c,j)local g=y.at(c,j)if g.season and a.winter()and select(2,V.season(c,j))==oY.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,c.id*1000+j,31)%100>=60 then return d(-579)end
end
end
do
local Bc,E,G,a,ak,d,f8=Sim.coldEnv[3868]()
zOo[61]=function(w,i)return(G(w):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(f8(i))end))end
zOo[62]=function(i,j)if j==3 then return a.F(d(-2810),i.tpl==6 and 20 or 18)end
return Bc(ak:get('req'..i.tpl)[j+1],i)end
end
do
local D3,DD,R,S,a,aa,d,jW,pb,y=Sim.coldEnv[3869]()
zOo[63]=function(w,i)local l=type(w)=='table'and a.T(w)or d(w)if not l:find('[{<$]')then return l end
if l:find('{',1,true)then
local ab=i and(i.n or i.name)and(aa.name(i):match('^%S+'))or''local dS,bx=pb(ab,i and i.f)local c=a.st.towns[S().town]
l=l:gsub('{([ngvc])}',function(g)return g=='n'and ab or g=='g'and dS or g=='v'and bx or y.name(c)end)local dR=i and i.f
l=l:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return dR and m or h end)end
if l:find('<',1,true)then
local dR=S().sex==2
l=l:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return dR and m or h end)
end
return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[64]=function(u)if u.luck then return{s={6},d=50-u.luck,dom='money'}elseif u.try==0 then return{sk='job',d=-10,dom='work'}elseif u.also then return{s={u.try,u.also},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}
elseif u.try then return{s={u.try},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}end
end
zOo[65]=function(z)local o,k=z:byte(1),tonumber(z:match('%d+'))if o==118 and k then
local w=D3:get(k)if not w then return end
local e=z:sub(-1)=='b'return{t=w[1],x=w[e and 4 or 2],o=w[e and 5 or 3]}
elseif o==114 and k then
local u=DD:get(k)return u and{t={'0uA','0uA'},x=u[1],o={u[2],u[3]}}end
return jW:get(z)end
zOo[66]=function()local p=a.st.scenes;local u=p and p[1];return u and u.a end
end
do
local a,aj,d,nf,zm=Sim.coldEnv[3873]()
zOo[67]=function()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
zOo[68]=function()local aZ=zm()local e={{'h',d(-4707)},{'t',d(-4708)}}
local fV={}for g in pairs(aZ.on)do fV[#fV+1]=g end
table.sort(fV)for B,g in ipairs(fV)do
local u=aZ.on[g]local v=aj.defs[u.id]local Y,b2=pcall(nf,v and v.t,u.a)local D=v and v.o and v.o[u.i]local G3,aX=pcall(nf,D and D[1]or'',u.a)e[#e+1]={'b',Y and b2 or u.id,function()aZ.on[g]=nil;aZ.no[g]=true end,nil}
e[#e+1]={'s',G3 and aX or''}end
if#fV==0 then e[#e+1]={'t',d(-4709)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aZ.off and d(-4710)or d(-4711),function()aZ.off=not aZ.off or nil end}return e
end
end
do
local aU,fd,td,wS=Sim.coldEnv[3854]()
zOo[70]=function(Ig,l,fR)local function n(g,k)return l and fd(l,990+g,k)or aU.rollHero(k)end
local x=Ig==2
local function eZ(g,c)return c[n(g,#c)]end
local fn=x and eZ(1,{6,7,8,9,10,14,15,16,7,14})or eZ(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local EY=wS[fR]and n(13,4)>1 and wS[fR]or x and eZ(10,{1,4,3,6,4})or eZ(10,{1,2,3,5,6,2})local IS=td[fR]and n(14,5)<=(fR==24 and 4 or 2)and not(x and td[fR]==4)and td[fR]or n(11,3)==1 and(x and eZ(12,{2,9,6,3,9})or eZ(12,{2,3,4,5,2,12}))or 1
return table.concat({x and eZ(2,{1,2,4,5,7,8})or n(2,8),fn,n(3,3),x and eZ(4,{1,2,4,4,6,5})or eZ(4,{1,2,3,5,6,1}),x and eZ(5,{2,5,1,4,2})or n(5,6),x and eZ(6,{1,2,5,1,4})or n(6,6),x and eZ(7,{1,2,3,3,4,6})or eZ(7,{1,2,4,5,1,6}),x and 1 or n(8,2)==1 and 1 or n(9,9),EY,IS,n(15,7),n(16,2)==1 and 1 or n(17,6)},'.')
end
end
do
local fh=Sim.coldEnv[3878]()
zOo[77]=function(bn)return fh.case(bn)~=nil end
end
do
local G,a,b9,d,f7,hD,p6,s,sl,vG,y,zZz=Sim.coldEnv[3891]()
zOo[78]=function(i)if not(i and i.t and a.st.towns[i.t])then return f7()end
local c=a.st.towns[i.t]local g,f=y.at(c,i.i)if not g then return f7()end
if b9.razing(c,i.i)then return{{'h',G(g.name)},{'t',a.F(d(-12673),c.rz[i.i][1])}}end
local ck=y.ownerOf(f)==2
local aA=ck and'hero'or'gov'local t5=not ck and y.condOf(f)>0 and(g.cat=='care'or g.id=='church'or g.id=='park')if zZz.ow1.key~=c.id*1000+i.i then zZz.ow1={key=c.id*1000+i.i,n=3}end
local o=hD(c)[zZz.ow1.n]local e={{'h',a.F(d(-12674),G(g.name))},
{'s',(ck and d(-12675)or d(-12676))
..(t5 and d(-12677)or'')},{'h',d(-12678)}}b9.crewRows(e,c,p6(c,g),zZz.ow1.n,function(k)zZz.ow1.n=k end,aA)e[#e+1]={'r',d(-12665),a.F(d(-12679),vG(g,o))}
e[#e+1]={'b',a.F(d(-12680),a.money(b9.price(o,p6(c,g),aA=='hero'))),function()s.back();sl(c,i.i,g,zZz.ow1.n)end}return e
end
end
do
local E,G,S,a,aa,ah,bY,c2,d,eM,f3,fM,gP,gj,rS,s,u6,wL,yC=Sim.coldEnv[3870]()
zOo[79]=function()local q,b,x=a.st,S(),ah()local e={{'h',d(-4022)},{'t',d(-16523)},{'gap',6}}if not b.dead then return e end
local p=gj()for B,j in ipairs(f3.heirs())do
local g=type(j)=='number'and x.kids[j]or nil
local bB=j=='far'and yC()or nil
local m7=g and c2(g).st or bB and bB.st or u6(p)local a5=g and eM(g)or bB and bB.age or p.age
local ab
if g then ab=gP(g)elseif bB then fM.f,fM.n=bB.f,bB.n;ab=bY(fM)else ab=aa.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if m7[h]==m7[H]then return h<H end return m7[h]>m7[H]end)if b.testament then
local a3,fN=a.Household.share(j)e[#e+1]={'r',d(-4024),a3..'/'..fN}end
local function v_(C)return G(E.STATS[C][1])end
e[#e+1]={'img',116,function(t,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()f3.continueAs(j)end)s.bold(h+12,m+7,ab..', '..a5,21)s.text(h+290,m+10,g and(g.f and d(-4025)or d(-4026))or bB and d(-4027)or p.f and d(-4014)or d(-4015),17)
s.text(h+12,m+35,g and(a5<7 and d(-3959)or rS(g))or bB and d(-4028)or d(-4029),17)s.text(h+12,m+58,v_(D[1])..' '..m7[D[1]]..' · '..v_(D[2])..' '..m7[D[2]]..' · '..d(-4030)..a.lower(v_(D[6]))..' '..m7[D[6]],16)
s.text(h+12,m+81,g and G(wL[g.ch])..((g.cash or 0)>0 and d(-4031)..a.money(g.cash)or'')or bB and d(-4032)or d(-4033),16)s.chevron(h+432,m+46)
end}end
return e
end
end
Sim.ov=zOo error('',0)
