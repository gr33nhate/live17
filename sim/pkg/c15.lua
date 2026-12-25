local zOo={}
do
local E,E7,EU,Ei,G,IK,S,a,ae,ah,ak,d,db,fS,gX,iq,nN,p,s,tn,y,zZz=Sim.coldEnv[3880]()
zOo[1]=function(gv)local b,A=S(),db()local x=A.f
if not x then return{{'h',d(-8432)},{'t',d(-8433)}}end
if gv then
return{{'h',x.war and d(-8434)or d(-8435)},
{'t',x.war and d(-8436)
or d(-8437)},{'b',x.war and d(-8438)or d(-8439),EU},{'b',d(-1537),function()s.back()end}}end
local e={{'h',x.war and d(-8440)or d(-8432)},
{'s',d(-8441)..G(gX(x.r))..(x.war and d(-8442)..x.n-1 ..d(-8443)or d(-8444)..a.money(y.wage(E.town(),tn[x.r]))..d(-825))},{'img',190,IK}}if not x.war then
e[#e+1]={'t',d(-8445)}e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}
e[#e+1]={'b',d(-8448),function()iq(180,20);b.did.drill=a.st.day
fS('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},E7)end,nil,b.did.drill==a.st.day and d(-468)or b.town~=x.town and d(-8449)or nN(180,20)or nil}
e[#e+1]={'b',d(-8318),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-8450)
or d(-8451)}if x.med then e[#e+1]={'t',d(-8452)..G(ak:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-8453),ae}return e
end
local bm=x.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-8454)or d(-8455)}
e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}e[#e+1]={'b',d(-8456),Ei,nil,bm>0 and ah(d(-8457),bm)or nil}
e[#e+1]={'b',d(-8458),function()s.go('front',true)end}return e
end
zOo[37]=function()a.st.mil,a.st.band=nil,nil;zZz.cj0,zZz.bI1,zZz.gv2=1,nil,nil end
end
do
local E,HC,HR,HV,J,M,a,aU,c8,cA,d,eo,g5,hR,hX,kY,l8,rv,s,y=Sim.coldEnv[3872]()
zOo[2]=function()local c,b=E.town(),a.st.hero
local t,ah=c8(),kY(c)local e={{'h',d(-4345)}}if t.mech>0 then e[#e+1]={'r',d(-4365),t.mech}end
local bh
for j,w in ipairs(t.cars)do
local Z=w.t==c.id
bh=bh or Z
e[#e+1]={'img',Z and 168 or 70,function(B,B,m)local o=g5:get(w.m)hR(m,Z and 162 or 64)s.bold(16,m+7,a.T(o[1])..(j==t.car and d(-4366)or''),20)s.text(16,m+33,d(-4367)..w.c..'/10'..d(-4368)..o.kg..d(-4336)..(Z and''or' · '..y.name(a.st.towns[w.t])),17)
if not Z then return end
local h,bq=14,m+56
local function cr(aX,a0)s.btn(h,bq,148,46,aX,a0);h=h+152;if h>400 then h,bq=14,bq+52 end end
if w.c<9 then
if ah.made then cr(d(-4369)..a.money(rv(w)),function()cA(hX(w))end)end
if o.k~='boat'then cr(d(-4370),function()cA(HR(w))end)
elseif aU(9)>0 then cr(d(-4371),function()eo(9);w.c=M(10,w.c+3)end)end
end
if j~=t.car then cr(d(-4372),function()t.car=j end)end
cr(d(-4325)..a.money(l8(w)),function()s.ask(table.unpack({d(-4373)..a.T(o[1])..'?',a.F(d(-4374),a.money(l8(w))),d(-830),function()return HV(j)end}))
end)end}end
if not bh then e[#e+1]={'t',d(-4375)}end
if bh then
for B,n in ipairs(J.roadsOf(c.id))do
local as=n[1]==c.id and n[2]or n[1]
HC(e,n,as,y.name(a.st.towns[as])..': ')end
end
e[#e+1]={'b',d(-4348),s.link('cars'),nil,not ah.mart and d(-461)or nil}return e
end
end
do
local BA,J,a,bg,fm,mt,tt,uL=Sim.coldEnv[3843]()
zOo[3]=function(j)local F={}for v=1,6 do local C=J.side(j,v);if C then F[#F+1]=C end end
return F
end
zOo[4]=function(j)local o=a.st.land:sub(j,j);return o~='s'and o~='l'and o~='m'end
zOo[5]=function(q,aO,as,ib)local dx=q.land
local ao,ew,q1,ap={[aO]=0},as and{}or nil,{[0]={aO}},0
local BE
if as then
local function Z(j)local h,m=J.xy(j);return h+m%2*0.5,m*0.866 end
local cc,cd=Z(aO);local ba,a_=Z(as)local ej=((ba-cc)^2+(a_-cd)^2)^0.5
BE=function(j)local h,m=Z(j);local v=math.abs((ba-cc)*(cd-m)-(cc-h)*(a_-cd))/ej;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=ap do
local e=q1[o]if e then
q1[o]=nil
for k=1,#e do
local j=e[k]if ao[j]==o then
if j==as then ap=-1;break end
for v=1,6 do
local C=J.side(j,v)local r=C and tt[dx:sub(C,C)]if r then
if ib then
if ib[J.ekey(j,C)]then r=1 else r=r+BE(C)+bg(q.seed,51,j+C)%2+(J.river(j,C)and 3 or 0)end
end
local w=o+r
if not ao[C]or w<ao[C]then
ao[C]=w;if ew then ew[C]=j end
local p=q1[w];if not p then p={};q1[w]=p end
p[#p+1]=C
if w>ap then ap=w end
end
end
end
end
end
end
if ap<0 then break end
o=o+1
end
return ao,ew
end
zOo[11]=function(cm,m2,h,m,k)local lP,lQ=h//k,m//k
local ar,iK=h%k,m%k
local function w(i,e)return bg(cm,m2,i,e)%256 end
local ap=w(lP,lQ)*(k-ar)+w(lP+1,lQ)*ar
local Ep=w(lP,lQ+1)*(k-ar)+w(lP+1,lQ+1)*ar
return(ap*(k-iK)+Ep*iK)//(k*k)end
zOo[12]=function(q)local cm,k=q.seed,J.w*J.h
local kc,F={},{}local jE,hG={},{}for g=1,4 do jE[g]=bg(cm,31,g)%3==0 and 1 or 0 end
jE[bg(cm,32)%4+1]=2
for j=1,k do
local h,m=J.xy(j)local w=(fm(cm,1,h,m,4)*2+fm(cm,5,h,m,2))//3+14
hG[1],hG[2],hG[3],hG[4]=h,J.w-1-h,m,J.h-1-m
for g=1,4 do if hG[g]<3 then w=w-jE[g]*(3-hG[g])*26 end end
kc[j]=w
end
local ho,ol={},{}for j=1,k do
local h,m=J.xy(j)if kc[j]<92 and(h==0 or m==0 or h==J.w-1 or m==J.h-1)then ho[j]=true;ol[#ol+1]=j end
end
local Z=1
while ol[Z]do
for v=1,6 do local C=J.side(ol[Z],v);if C and not ho[C]and kc[C]<92 then ho[C]=true;ol[#ol+1]=C end end
Z=Z+1
end
for j=1,k do
local h,m=J.xy(j)local w,lp=kc[j],fm(cm,2,h,m,3)F[j]=ho[j]and's'or w<80 and'l'or w>196 and'm'or w>168 and(lp>130 and'H'or'h')or lp>136 and'f'or'p'
end
local a3,al,d0={},0,0
for j=1,k do
if not a3[j]and F[j]~='s'and F[j]~='l'then
local p,g={j},1
a3[j]=j
while p[g]do
for v=1,6 do local C=J.side(p[g],v);if C and not a3[C]and F[C]~='s'and F[C]~='l'then a3[C]=j;p[#p+1]=C end end
g=g+1
end
if#p>d0 then al,d0=j,#p end
end
end
q.land=table.concat(F)return kc,a3,al
end
zOo[13]=function(bl,bA)if bA%3~=0 then return end
local m=bA//3
local qs=bl-m%2
if m<0 or m>=J.h or qs%2~=0 then return end
local h=qs//2
if h<0 or h>=J.w then return end
return m*J.w+h+1
end
zOo[14]=function(eS,iA,eL,b9)
local v=iA%3==1 and 1 or-1
eL[1],eL[2],eL[3]=uL(eS,iA+2*v)or 0,uL(eS-1,iA-v)or 0,uL(eS+1,iA-v)or 0
if b9 then b9[1],b9[2],b9[3],b9[4],b9[5],b9[6]=eS,iA-2*v,eS-1,iA+v,eS+1,iA+v end
end
zOo[15]=function(q,kc)local cm,dx=q.seed,q.land
local function oM(j)local o=dx:sub(j,j);return o=='s'or o=='l'end
local kb={}for j=1,J.w*J.h do
local o=dx:sub(j,j)if o=='m'or o=='h'or o=='H'then kb[#kb+1]={j,bg(cm,41,j)%1000-(o=='m'and 400 or 0)}end
end
table.sort(kb,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local vN,hp,wp={},{},{}
local eL,b9,zd={},{},{}local ic=0
for B,FI in ipairs(kb)do
if ic>=6 then break end
local h,m=J.xy(FI[1])local eS,iA=2*h+m%2,3*m-2
local bt,iH,Y={},{},false
for B=1,70 do
local K=(eS+8)*256+iA+8
bt[K]=true
mt(eS,iA,eL,b9)if wp[K]and#iH>0 then Y=true;break end
local bQ=false
for g=1,3 do if eL[g]>0 and oM(eL[g])then bQ=true end end
if bQ then Y=#iH>0;break end
local ba,a_,kO,o2
for g=1,5,2 do
local eO,cZ=b9[g],b9[g+1]if not bt[(eO+8)*256+cZ+8]then
mt(eO,cZ,zd)local N,e7,i,e=0,0,nil,nil
for p=1,3 do
local j=zd[p]
N=N+(j>0 and kc[j]or 300);e7=e7+1
if j>0 and(j==eL[1]or j==eL[2]or j==eL[3])then if i then e=j else i=j end end
end
if i and e then
local w=N*4//e7+bg(cm,43,eO,cZ)%40
if not kO or w<kO then ba,a_,kO,o2=eO,cZ,w,J.ekey(i,e)end
end
end
end
if not ba then break end
iH[#iH+1]=o2;iH[#iH+1]=K
eS,iA=ba,a_
end
if Y and#iH>=8 then
ic=ic+1
for g=1,#iH,2 do
if not hp[iH[g]]then hp[iH[g]]=true;vN[#vN+1]=iH[g]end
wp[iH[g+1]]=true
end
wp[(eS+8)*256+iA+8]=true
end
end
q.riv=vN
J.riv=nil
end
zOo[16]=function(q,a3,u3)local O,dz,dF={},0,0
for j=1,J.w*J.h do
if a3[j]==u3 and J.free(j)then
local h,m=J.xy(j)local hG=(h==0 or m==0 or h==J.w-1 or m==J.h-1)and 1000000000 or 0
O[#O+1]={j,bg(q.seed,7,j)%1000000+hG}dz,dF=dz+h,dF+m
end
end
table.sort(O,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local cs=J.idx(dz//#O,dF//#O)local al,c6=O[1][1],9999
for B,u in ipairs(O)do
local v=J.dist(u[1],cs)*4+u[2]%4
if v<c6 and u[2]<1000000000 then al,c6=u[1],v end
end
local b8={al}for dV=6,2,-1 do
for B,u in ipairs(O)do
if#b8>=J.TOWNS then break end
local Y=u[2]<1000000000 or dV==2
for B,t in ipairs(b8)do if J.dist(t,u[1])<dV then Y=false;break end end
if Y then b8[#b8+1]=u[1]end
end
end
return b8
end
zOo[17]=function(q,bB)local G,gZ,cx=q.towns,{},{}local function dr(i,e)if i>e then i,e=e,i end
local K=i*100+e
if cx[K]then return end
cx[K]=true
gZ[#gZ+1]={i,e,bB[i][e],0,{}}end
for i=1,#G do
local b7,hV
for e=1,#G do
if e~=i then
if not b7 or bB[i][e]<bB[i][b7]then hV,b7=b7,e
elseif not hV or bB[i][e]<bB[i][hV]then hV=e end
end
end
dr(i,b7);dr(i,hV)end
local mB={}
local function l4(i)while mB[i]~=i do i=mB[i]end return i end
for i=1,#G do mB[i]=i end
for B,n in ipairs(gZ)do mB[l4(n[1])]=l4(n[2])end
while true do
local qR,tL,c6
for i=1,#G do
for e=i+1,#G do
if l4(i)~=l4(e)then
local v=bB[i][e]if not c6 or v<c6 then qR,tL,c6=i,e,v end
end
end
end
if not qR then break end
dr(qR,tL);mB[l4(qR)]=l4(tL)end
table.sort(gZ,function(f,p)if f[3]~=p[3]then return f[3]<p[3]end if f[1]~=p[1]then return f[1]<p[1]end return f[2]<p[2]end)q.roads=gZ
end
zOo[18]=function(q,n,ib)local aO,as=q.towns[n[1]].cells[1],q.towns[n[2]].cells[1]
local B,ew=BA(q,aO,as,ib)local af,Z={},as
while Z do table.insert(af,1,Z);Z=ew[Z]end
if af[1]~=aO then af={aO,as}end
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
local al,f9
for z,c in ipairs(q.towns)do
local cb=1000000
for B,o in ipairs(iE)do if bB[o][z]<cb then cb=bB[o][z]end end
if c.rank>=2 and cb<100000 and cb>(f9 or 0)then al,f9=z,cb end
end
if not al then break end
iE[#iE+1]=al
end
for z,c in ipairs(q.towns)do
local bn,cb=1,1000000
for g,o in ipairs(iE)do if bB[o][z]<cb then bn,cb=g,bB[o][z]end end
c.nat=bn
end
for g,o in ipairs(iE)do q.towns[o].cap=true;q.towns[o].nat=g end
local F={}
for j=1,#q.land do
local o=q.land:sub(j,j)local bn=0
if o~='s'then
local cb=1000
for B,c in ipairs(q.towns)do local v=J.dist(j,c.cells[1]);if v<cb then cb,bn=v,c.nat end end
end
F[j]=tostring(bn)end
q.nat,q.nn=table.concat(F),#iE
end
zOo[69]=function(aO,c0)local mw=J.reach(aO)local jZ
for z,c in ipairs(a.st.towns)do
if z~=aO and mw[z]and a.Town.has(c,c0)and(not jZ or mw[z]<mw[jZ])then jZ=z end
end
if jZ then return jZ,{mins=mw[jZ]}end
end
end
do
local AY,FN,Gq,J,a,ag,bI,bg,bw,g8,hI,i6,iW,jh,lv,s1,st,vK,y=Sim.coldEnv[3844]()
zOo[6]=function(c)if#c.cells>=4 then return false end
local al,tM
for B,o in ipairs(c.cells)do
for B,j in ipairs(J.near(o))do
if J.free(j)and not J.owner(j)then
local di=true
for B,C in ipairs(J.near(j))do local D=J.owner(C);if D and D~=c.id then di=false end end
local b=bg(a.st.seed,c.id,j)%1000
if di and(not tM or b<tM)then al,tM=j,b end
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
local al,jg
for j=1,#c.plots do
local f=c.plots[j]local oq=f~=0 and jh(f)==0 and y.ownerOf(f)~=2
if f==0 or oq then
local C=(j-1)%36
local v=math.abs(2*(C//6)-5)+math.abs(2*(C%6)-5)+(j-1)//36*6
local l=(dG==0 and v or dG==2 and-v or math.abs(v-7))*4+bg(c.id,j,5)%7+(oq and 60 or 0)if not jg or l<jg then al,jg=j,l end
end
end
if al then return al end
if not hI(c)then return end
end
end
zOo[8]=function(c,k)local bm=k
for j=1,#c.plots do
if bm==0 then break end
local f=c.plots[j]local g=ag.list[f&63]if g and g.cap>0 and i6(f)==g8 and(y.ownerOf(f)~=2 or g.cap>8)then
local ad=g.cap-iW(f)if ad>bm then ad=bm end
if ad>0 then c.plots[j]=f+(ad<<8);bm=bm-ad end
end
end
a.st.outside=a.st.outside-(k-bm)y.touch(c)return k-bm
end
zOo[9]=function(c)
local cm=a.st.seed
local function b(k)return bg(cm,c.id,k,21)end
local gl,lp,ke,i8=J.around(c,'p'),J.around(c,'f'),J.around(c,'h'),J.around(c,'w')local function cR(z,k)for B=1,k do y.build(c,ag.by[z],true)end end
local n=c.rank
if n==4 then for B=1,3 do hI(c)end elseif n==3 then hI(c)end
if n==1 then
cR('farm',gl>0 and 1+b(1)%5 or 1)if i8>0 and b(2)%2==0 then cR('fishery',1+b(4)%2)end
if lp>0 and b(3)%2==0 then cR('sawmill',1)end
if b(5)%4==0 then cR('workshop',1)end
elseif n==2 then
cR('farm',1+b(3)%3);cR('workshop',2+b(1)%4)if lp>0 then cR('sawmill',1)end
if i8>0 then cR('fishery',1)end
if ke>0 and b(2)%2==0 then cR('mine',1)end
if y.rail(c)then cR('factory',1+b(4)%2)end
elseif n==3 then
cR('farm',b(3)%3);cR('workshop',3+b(4)%4);cR('factory',3+b(1)%4)if ke>0 and b(2)%2==0 then cR('mine',1)end
else
cR('workshop',6);cR('factory',15+b(1)%4)end
for B=1,200 do if not y.week(c,true)then break end end
for j=1,#c.plots do
if c.plots[j]==0 then
local n=bg(cm,c.id,j,62)%100
if n<(#c.plots>72 and 30 or 9)then
local Q=n%3==0 and ag.by.workshop or 1+bg(cm,c.id,j,63)%2
c.plots[j]=bw(Q,lv,bg(cm,c.id,j,64)%11,0,n<4 and 0 or 1+n%4)end
end
end
y.touch(c)if y.scan(c).free<#c.plots//12 then
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]local n=bg(cm,c.id,j,65)%100
if g and g.cap>0 and n<14 then
a.st.outside=a.st.outside+iW(f)
c.plots[j]=n<5 and 0 or bw(f&63,lv,0,0,n<10 and 0 or 1+n%4)end
end
y.touch(c)end
local o=y.scan(c)c.folk,c.biz,c.gov=o.res*300,o.jobs*500,o.res*100
a.st.world=0;a.st.worldBig=-1
c.rank=nil
end
zOo[21]=function(c)local b=a.st.hero
local al
for j=#c.plots,1,-1 do
local f=c.plots[j]local g=ag.list[f&63]if g and g.cap>0 and i6(f)==g8 and y.ownerOf(f)==0 and not(b and b.home and b.home.town==c.id and b.home.plot==j)and(not al or f&63<c.plots[al]&63)then al=j end
end
if not al then return end
a.st.outside=a.st.outside+iW(c.plots[al])c.plots[al]=0
y.touch(c)if a.People and b then a.People.closed(c,al)end
return al
end
zOo[22]=function(c,Q,bC,iY,Z)local g=ag.list[Q]local j=Z or bI(c,g)or g.cat~='home'and iY~=2 and Gq(c)
if not j then return end
c.plots[j]=bC and bw(Q,g8,0,iY or(g.pub and 1 or 0),4+bg(a.st.seed,c.id,j,61)%7)or bw(Q,s1,ag.weeks(g),iY or(g.pub and 1 or 0))y.touch(c)return j
end
zOo[23]=function(c,k)local bm=k
for j=#c.plots,1,-1 do
if bm==0 then break end
local f=c.plots[j]
local g=ag.list[f&63]if g and g.cap>0 and i6(f)==g8 then
local F=iW(f)if F>bm then F=bm end
if F>0 then c.plots[j]=f-(F<<8);bm=bm-F end
end
end
a.st.outside=a.st.outside+(k-bm)y.touch(c)end
zOo[24]=function(c,bK)local ap=bK<150 and 1 or bK<600 and 2 or bK<2000 and 3 or 4
if bK>=2500 and a.year()>=ag.list[ag.by.block].from then ap=5 end
local n=bg(a.st.seed,c.id,y.scan(c).cap,33)%10
local Q=n<5 and ap or n<8 and ap-1 or ap-2
return Q<1 and 1 or Q,ap
end
zOo[25]=function(c,Q)for cX=1,Q-1 do
for j=#c.plots,1,-1 do
local f=c.plots[j]if f&63==cX and i6(f)==g8 and y.ownerOf(f)==0 then
c.plots[j]=st(f-cX+Q,a.st.hero and 10 or 4+bg(a.st.seed,c.id,j,61)%7)y.touch(c)return true
end
end
end
end
zOo[26]=function(c,o,dR,fd)local Q,ap=FN(c,o.res+fd)
if not dR then
for cX=ap,1,-1 do if vK(c,cX)then return ag.list[cX].cap end end
if(o.up[Q]or 0)>0 then return end
end
local ao=y.cost(c,ag.list[Q])*3//5
if not dR and c.folk<ao then return end
local aG,ad=o.cap,0
local m7=o.free<=#c.plots//10 and#c.cells>=(c.id==1 and 4 or 2)
if m7 and AY(c,ap)then ad=y.scan(c).cap-aG
elseif not y.build(c,Q,dR)then
if not AY(c,ap)then return end
ad=y.scan(c).cap-aG
elseif dR then ad=ag.list[Q].cap end
if not dR then a.pay({c.id,'folk'},'world',ao,'build')end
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
local a,kv,oR,y=Sim.coldEnv[3852]()
zOo[29]=function(c,n,ae)local O={}for j=1,#c.plots do
if y.isOpen(c,j)then
local g,f=y.at(c,j)if ae and g.cap>0 and y.numOf(f)>0 or not ae and g.jobs>0 then O[#O+1]=j end
end
end
return#O>0 and O[n%#O+1]or 0
end
zOo[30]=function(b,c)local n=a.hash(a.st.seed,c.id,77)local ae=kv(c,n,true)local j6=n//7%#oR+1
b.fam=j6
local aU=math.max(17,b.age0 or 17)local i,e,c9=aU+21+n%9,aU+24+n//13%9,72+n//29%14
if i<=c9 then b.pp[#b.pp+1]={f=true,n=n//3%12+1,s=j6,age=i,town=c.id,rel=80,met=a.st.day,lent=0,kin=1,home=ae,work=i<62 and kv(c,n//11,false)or 0}end
if e<=c9 then b.pp[#b.pp+1]={f=false,n=n//5%12+1,s=j6,age=e,town=c.id,rel=80,met=a.st.day,lent=0,kin=2,home=ae,work=e<62 and kv(c,n//17,false)or 0}end
if ae>0 then b.home=b.pp[1]and{town=c.id,plot=ae,kin=true}or{town=c.id,plot=ae,rent=true,owe=0}end
end
end
do
local a,zZz=Sim.coldEnv[3867]()
zOo[31]=function()if zZz.mV1~=a.st then zZz.ko2,zZz.mV1,zZz.mP0={},nil,nil end end
end
do
local DG,E,G,I,M,P,R,V,W,a,ah,au,b3,bP,bf,bt,d,f0,fR,fS,jB,jj,n8,ow,qz,s,vi,wR,wS,y,y7,y8,zZz=Sim.coldEnv[3874]()
zOo[32]=function()zZz.cS2,zZz.d83,zZz.rE0,zZz.cj1=nil,0,nil,1;a.Plan.running=nil end
zOo[46]=function(c,C)return P(2*R,E.pay(c,1)//6*C[6]//10)end
zOo[49]=function(c)local F,dd,hl,_={},{},a.month(),a.st.day
for g=1,24 do
local j=a.hash(a.st.seed,_,c.id*37+g,981)%#wR+1
if not dd[j]then
dd[j]=true
local l=wR[j]local A,bV=tonumber(l:match('^%d+'))or 0,l:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and hl>=i and hl<=e or i>e and(hl>=i or hl<=e))and(l:sub(1,1)=='d')==(#F==3)and(not bV or y.count(c,bV)>0)then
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
for B,j in ipairs(vi(c))do
local C=wS:get(j)local v=C[8]local fA=v and bt(c,v[2])e[#e+1]={'s',G(C[2])..' '..a.span(C[4])..d(-5675)..C[5]..' · '..G(qz:get(C[3])[4])..(v and d(-5676)..(fA<12 and d(-5677)or fA<22 and d(-5678)or d(-5679))or'')}
e[#e+1]={'b',G(C[1]),function()y7(j)end,d(-5680)..au(y8(c,C)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-5681),function()y7(j,true)end}end
end
local Ag=y.find(c,'odd')
if#Ag>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-5682)}for B,j in ipairs(Ag)do
local am,r=W.can(W.by.odd,j),W.season(c,j)e[#e+1]={'b',G(r[3]),function()W.run(W.by.odd,j);jj()end,G(y.at(c,j).name)..' · '..au(W.ODD*r[5]//100)..((r[9]or 0)>0 and d(-5683)or''),am}
end
end
return e
end
zOo[52]=function(c5,k,aP)if k>0 then
if c5~='world'then k=M(k,P(0,a.st.towns[c5[1]][c5[2]]))end
if k>0 then a.pay(c5,'hero',k,aP)end
elseif k<0 then
k=-M(-k,P(0,a.st.hero.cash))if k<0 then a.pay('hero',c5,-k,aP)end
end
return k
end
zOo[53]=function(k)local b=a.st.hero
k=M(100,b.skill+k)-b.skill
if k<=0 then return''end
b.skill=b.skill+k
return' '..fR(b.job and jB(a.st.towns[b.job.town],b.job.plot))..' +'..k..'.'end
zOo[54]=function(bG)return bG<35 and 0 or bG<60 and 1 or bG<85 and 2 or 3 end
zOo[55]=function(z,eF,bQ)
local h3=a.Games
if h3 and h3[z]then return h3[z](eF,bQ)end
local b=a.st.hero
bQ(V(20+b.skill*2//5+E.q(tonumber(DG:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
zOo[56]=function(l,Q,av,b0)zZz.cS2={s=l,k=Q,g=av,t=b0}s.go('work_done')end
zOo[57]=function(j,gl)local q,b,c,r=a.st,a.st.hero,E.town(),bP()local C=wS:get(j)if r.gig==q.day then return a.note(d(-5663))end
if b.energy<C[5]+6 then return a.note(d(-5664))end
if q.min+C[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,b.energy=q.day,q.min+C[4],b.energy-C[5]
E.fx({food=-5})local function bQ(bG)local l=gl and 1 or f0(bG)local v=C[8]local k=b3({c.id,'biz'},y8(c,C)*({25,75,100,135})[l+1]//100,'gig')local av=k>0 and ah(d(-5665),au(k))or d(-5666)
av=av..(l>0 and n8(l)or'')if l==3 then
E.fx({mood=6})if not v then bf(2);av=av..d(-5661)end
end
if v then
if a.rnd(100)<=bt(c,v[2]+(l==0 and 14 or l==3 and-8 or 0))then av=av..d(-5667)..(I.caught(c,v[1],v[3],v[4])or'')
else av=av..d(-5668)end
end
a.news({'1Ob','1Ob'},c.id,C[1])ow(l,C[3],gl and d(-5670)..' '..av or av,G(C[1]))
end
if gl then return bQ(0)end
fS(C[3],{lv=b.skill>=45 and 3 or b.skill>=15 and 2 or 1,dark=C[8]and true or nil},bQ)end
end
do
local Cc,Cu,E,EE,IY,J,M,P,R,S,U,V,a,aQ,ab,aj,at,bf,br,bs,d,e2,fO,fS,ff,fj,fk,gG,gy,hN,hZ,i7,nA,oI,oy,p8,pC,q9,rf,s,vx,w9,y,y9,zZz=Sim.coldEnv[3877]()
zOo[33]=function()local o=a.st and a.st.civ
if not o then return end
if o.of then oI(a.st.towns[o.of.c])end
o.of,o.camp,o.app,o.hunt,o.trail,o.dirt,o.honor=nil,nil,nil,nil,{},0,0
end
zOo[58]=function(b_)return s.tabs(b_,zZz.cj2,function(g)zZz.cj2=g;nA[zZz.BH1]=g end)end
zOo[59]=function(t,g,h,m)local r=fO:get(g)for B,p in ipairs(r.sign)do
local f={}for j=1,#p,2 do f[j],f[j+1]=h+p[j],m+p[j+1]end
t:polyline(f)end
for B,p in ipairs(r.solid)do s.fill(h+p[1],m+p[2],p[3],p[4])end
end
zOo[60]=function()
Cc('great')local q,b,o=a.st,S(),fj()local c=E.town()local e={{'h',d(-7250)},{'s',d(-7386)},{'img',66,function(t,h,m,r)local g=0
for z in('dam light crane mast star stat park'):gmatch('%S+')do p8(t,z,h+34+g*64,m+36);g=g+1 end
s.fill(h,m+60,r,2)end}}local t=zZz.pu6 and o.gw[zZz.pu6]if t then
local r=fO:get(t.k)local n_=q.towns[t.c]e[#e+1]={'t',a.T(r[1])..(t.nm and' «'..E.name()..'»'or'')..' · '..y.name(n_)..(t.e and d(-7387)..t.e or d(-7388)..t.y)}
e[#e+1]={'bar',d(-7389),t.e and 100 or M(99,t.p*10//r[2])}e[#e+1]={'t',d(-7390)..y9(t.k)}e[#e+1]={'r',d(-7391),a.money(r[2]*br(n_,100))}if t.e then
e[#e+1]={'r',d(-7392),a.money(pC(t))..d(-825)}
e[#e+1]={'bar',d(-6754),(t.q or 10)*10,t.q or 10}if(t.q or 10)<4 then e[#e+1]={'s',d(-7393)}end
end
e[#e+1]={'r',d(-7394),t.me..d(-1751)}
e[#e+1]={'s',t.me>=25 and d(-7395)or a.F(d(-7396),a.money(40*R))}
if not t.e then
local aB=(6+fk(n_))*R
e[#e+1]={'b',d(-537),function()gG(300,26);t.day=q.day;t.me=t.me+1
a.pay({n_.id,'gov'},'hero',M(aB,P(0,n_.gov)),'wages')if b.skill<40 then b.skill=b.skill+1 end
a.note(a.F(d(-7397),a.money(aB))..a.T(e2:get('shift')[a.rnd(3)]))
aQ(t,15)if not t.e and a.rnd(5)==1 then aj.push('gw'..a.rnd(3),{c=t.c,w=t.k})end
end,d(-7398),b.town~=t.c and d(-7399)..y.name(n_)..'.'or t.day==q.day and d(-7400)or oy(300,30)}
e[#e+1]={'b',d(-7401),function()zZz.gW0,zZz.y63=0,t;s.go('cvsum','great')end}end
e[#e+1]={'b',d(-7402),function()zZz.pu6=nil end}return e
end
e[#e+1]=i7({d(-7403),d(-7404),d(-7405)})
if zZz.cj2>3 then zZz.cj2=1 end
if zZz.cj2==3 then
local r=at.works and at.works()or{}for g=2,#r do e[#e+1]=r[g]end
return e
end
if zZz.cj2==1 then
e[#e+1]={'s',d(-7406)}
if#o.gw==0 then e[#e+1]={'t',d(-7407)}end
for g=#o.gw,1,-1 do
local p=o.gw[g]local r=fO:get(p.k)e[#e+1]={'b',a.T(r[1])..' · '..y.name(q.towns[p.c]),function()zZz.pu6=g end,p.e and d(-7408)..p.e or M(99,p.p*10//r[2])..'%'}end
else
local ao=600*R
e[#e+1]={'t',y.name(c)..a.F(d(-7409),a.money(ao))}
local am=Cu(c.id)and d(-7410)or b.mayor~=c.id and bf(c.id)<25 and d(-7411)or oy(0,nil,ao)
for g in w9:gmatch('%S+')do
if gy(c,g)then
local r=fO:get(g)e[#e+1]={'b',a.T(r[1]),function()hZ(a.T(r[1])..'?',a.F(d(-7412),y9(g),a.money(r[2]*br(c,100)),a.money(ao)),d(-7404),function()
hN(c,ao,'plans','biz')local p=ff(c,g)p.me=15;aQ(p,120);bf(c.id,8)zZz.pu6=#o.gw
return d(-7413)end)end,nil,am or nil}end
end
end
return e
end
zOo[71]=function(z,k)if k and k~=0 then return a.Self.fame(z,k)end
local b=S()return b.fame and b.fame[z]or 0
end
zOo[72]=function(aF,e9,mr)local b=S()if a.st.min+aF>a.DAY then return d(-466)end
if e9 and b.energy<e9 then return d(-467)end
if mr and b.cash<mr then return a.F(d(-256),a.money(mr))end
end
zOo[73]=function(c)return a.Law and a.Law.wanted and a.Law.wanted(J.natOf(c))or false end
zOo[74]=function(c)local b=S()local bV=(b.vet or b.army)and 35 or 45
return{{d(-7213),b.edu>=1},{a.F(d(-7214),bf(c.id),bV),bf(c.id)>=bV},{d(-7215),b.shifts>=156},{d(-7216),b.home~=nil and b.home.town==c.id},
{d(-7217),not(b.traits and b.traits.record)},{d(-7218),not IY(c)},{a.F(d(-7219),a.money(rf(c))),b.cash>=rf(c)}}end
zOo[75]=function(c)local b,o=S(),fj()local rA=0
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel>=50 and rA<5 then rA=rA+1 end end
local bG=V(bf(c.id)*2//5+b.edu*5+(E.q(5)+5)*2+b.skill//12+rA*3-((b.traits and b.traits.record)and 14 or 0)+(o.camp and o.camp.pts or 0),5,96)local n=o.t[c.id]
return bG*100//(bG+42+a.hash(a.st.seed,c.id+(n and n.e or 0),78)%33)end
zOo[76]=function()local q,b,o=a.st,S(),fj()local c=E.town()if b.mayor==c.id then return at.office()end
local e={{'h',d(-5759)..' · '..y.name(c)}}if not y.has(c,'office')then
local z=J.nearest(c.id,'office')e[2]={'t',d(-7224)
..(z and' '..y.name(q.towns[z])..'.'or'')}return e
end
local aa,aA=U.mayor(c)local x=bf(c.id)e[#e+1]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.8,aA)s.bold(h+100,m+12,d(-2157)..aa,20)s.text(h+100,m+44,d(-7225),16);s.text(h+100,m+64,d(-7226),16)
end}e[#e+1]={'bar',x<0 and d(-404)or d(-7227),x<0 and-x or x}e[#e+1]={'bar',d(-7228),vx(c)}e[#e+1]={'b',d(-7229),function()gG(120,10);o.sp=q.day
fS('speech',{town=c.id,q=5},function(bG)if b.skill<60 then b.skill=b.skill+1 end
a.note(a.F(d(-7230),bf(c.id,2+bG//12)))end)end,d(-7231),o.sp==q.day and d(-7232)or oy(120,10)}
local tz=(18+fk(c)*8)*R
e[#e+1]={'b',d(-7233),function()o.ad=q.day;hN(c,tz,'ads','biz')a.note(a.F(d(-7234),bf(c.id,12)))
end,a.money(tz),o.ad and q.day-o.ad<3 and d(-7235)or oy(0,nil,tz)}local es=o.camp
if es and es.c==c.id then
e[#e+1]={'t',a.F(d(-7236),P(0,es.day-q.day))}
else
local O=EE(c)local am=es and d(-7237)or b.mayor and d(-7238)or o.run and q.day-o.run<168 and a.F(d(-7239),168-q.day+o.run)
for B,g in ipairs(O)do if not am and not g[2]then am=d(-7240)..g[1]..'.'end end
e[#e+1]={'b',d(-7241),function()hZ(d(-7242),a.F(d(-7243),vx(c)),d(-7244),function()hN(c,rf(c),'deposit','gov')o.run,o.camp=q.day,{c=c.id,day=q.day+28,pts=0,deb=q.day+12}
bs({'1nD','1nD'},0,ab.pairs(aA))end)end,d(-7246)..a.money(rf(c)),am or nil}e[#e+1]={'s',d(-7247)}
for B,g in ipairs(O)do e[#e+1]={'s',(g[2]and'+ 'or'- ')..g[1]}end
end
local t={'g',{d(-7248),s.link('work')},{d(-7249),function()zZz.gW0=0;s.go('cvsum','gift')end},{d(-7250),s.link('great')}}
if q9()then t[#t+1]={d(-7251),s.link('stance')}end
e[#e+1]=t
return e
end
end
do
local Et,F8,J,a,ag,bj,kg,ns,pC,y=Sim.coldEnv[3879]()
zOo[34]=function(c,Q,...)
local g=ag.list[Q]if g and ns[g.id]and a.st and a.st.tl and bj.dry(c,g.id)then return end
local iY=select(2,...)if iY~=2 and not bj.allow and bj.gone(c)then return end
return Et(c,Q,...)end
zOo[35]=function(c,k)local n=a.st and a.st.tl and a.st.tl[c.id]
local o=y.scan(c)if n and not bj.forced and kg(o)then
local ax=o.res-pC(c,n)if ax<=0 then return end
if k>ax then k=ax end
end
return F8(c,k)end
zOo[36]=function()local k,bt={},{}for B,c in ipairs(a.st.towns)do local g=J.natOf(c);if not bt[g]then bt[g]=true;k[#k+1]=g end end
if#k<2 then k[#k+1]=k[1]%#J.NATIONS+1 end
return k
end
end
do
local a,zZz=Sim.coldEnv[3882]()
zOo[38]=function()zZz.f60=nil;if a.st then a.st.way=nil end end
end
do
local a,ab,ai,fw,g0,nI,qO=Sim.coldEnv[3884]()
zOo[39]=function()local q=a.st
local c,b=q and q.ties,q and q.hero
if not c or not b or c.d0==b.day0 then return end
local x,j8,lK=fw(c.f),g0('f'),g0('e')if j8 then j8.lt=nil end
if lK then lK.lt=nil end
if x and(x.cl or 0)>=35 then c.fl={f=x.f,n=x.n,s=x.s,age=qO(x),c=b.town,m=c.pm and c.pm:match('^%S+')or(ab.pairs({f=c.pf,n=c.pn or 1,s=1})),v=nI(5,60)}end
c.d0,c.f,c.e,c.eh,c.fn,c.en=b.day0,nil,nil,nil,q.day+120+ai(200),q.day+200+ai(300)end
end
do
local G,Il,M,a,ag,ak,c2,cE,d,dv,fu,gp,n5,pM,rD,s,y,zZz=Sim.coldEnv[3885]()
zOo[40]=function()local q=a.st
local b=q and q.hero
if not b then return end
local H,L,g=dv(),rD(),ag()H.tr={}for C=1,M(4,#L)do
local u=L[a.hash(q.seed,q.day,C)%#L+1]local j3=G(u.n)==G(pM(b))for B,p in ipairs(H.tr)do j3=j3 or p.n==u.n end
if not j3 then H.tr[#H.tr+1]={n=u.n,f=u.f,b=u.b,d=u.d,k=u.k,w=u.w}end
end
if zZz.uK1 then return end
for j=#g.worlds,1,-1 do if g.worlds[j].seed==q.seed or j<#g.worlds-6 then table.remove(g.worlds,j)end end
g.worlds[#g.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=y.pair(q.towns[1])}
n5()end
zOo[80]=function(b0,aE,a0,q)return{'img',62,function(t,h,m,r)s.round(h,m,r,56)if a0 then s.foot(h,m,r,56);s.hit(h,m,r,56,a0);s.chevron(h+r-14,m+28)end
if q~=nil then gp(t,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,c2(b0,18,r-36),18)
s.text(h+10,m+30,c2(aE,15,r-36),15)end}end
zOo[81]=function(g)local O=ak:get(21)if not g then
return{{'h',d(-10061)},{'img',560,function(B,h,m,r)local bo=(r-8)//2
for j,v in ipairs(O)do
local ba,a_=h+(j-1)%2*(bo+8),m+(j-1)//2*56
s.round(ba,a_,bo,50);s.foot(ba,a_,bo,50)s.bold(ba+8,a_+3,c2(G(v[1]),17,bo-14),17)s.text(ba+8,a_+27,c2(G(v[2]),14,bo-14),14)s.hit(ba,a_,bo,50,fu(j))end
end}}end
local e,b={{'h',G(O[g][1])}},a.st and a.st.hero
local cQ,l7=b and not b.dead,0
for j,l in ipairs(ak:get(g))do
if g>1 then e[#e+1]={'t',cE(G(l))};e[#e+1]={'gap',8}else
local bQ=cQ and Il(j,b)e[#e+1]={'img',30,function(t,h,m)t:rect(h,m+2,20,20)if bQ then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,cE(G(l[1])),20)end}if not bQ and l7<4 then e[#e+1]={'s',cE(G(l[2]))}end
if not bQ then l7=l7+1 end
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
local W,a,d,oU,xe,y=Sim.coldEnv[3851]()
zOo[47]=function(c,j)local g,A,m=y.at(c,j),a.month(),a.year()for k=1,#xe-1 do
local z4,r,c9=xe[k]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(z4)//100,tonumber(z4)%100
if(r=='any'or g.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and m<=tonumber(c9)then return oU:get(k),k end
end
return oU:get(oU.n),oU.n
end
zOo[48]=function(b,c,j)local g=y.at(c,j)if g.season and a.winter()and select(2,W.season(c,j))==oU.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,c.id*1000+j,31)%100>=60 then return d(-579)end
end
end
do
local A_,E,G,a,ak,d,f7=Sim.coldEnv[3868]()
zOo[61]=function(w,i)return(G(w):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(f7(i))end))end
zOo[62]=function(i,j)if j==3 then return a.F(d(-2810),i.tpl==6 and 20 or 18)end
return A_(ak:get('req'..i.tpl)[j+1],i)end
end
do
local DP,Do,R,S,a,ab,d,jS,o7,y=Sim.coldEnv[3869]()
zOo[63]=function(w,i)local l=type(w)=='table'and a.T(w)or d(w)if not l:find('[{<$]')then return l end
if l:find('{',1,true)then
local aa=i and(i.n or i.name)and(ab.name(i):match('^%S+'))or''local dR,bx=o7(aa,i and i.f)local c=a.st.towns[S().town]
l=l:gsub('{([ngvc])}',function(g)return g=='n'and aa or g=='g'and dR or g=='v'and bx or y.name(c)end)local ei=i and i.f
l=l:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return ei and m or h end)end
if l:find('<',1,true)then
local ei=S().sex==2
l=l:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return ei and m or h end)
end
return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[64]=function(u)if u.luck then return{s={6},d=50-u.luck,dom='money'}elseif u.try==0 then return{sk='job',d=-10,dom='work'}elseif u.also then return{s={u.try,u.also},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}
elseif u.try then return{s={u.try},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}end
end
zOo[65]=function(z)local o,k=z:byte(1),tonumber(z:match('%d+'))if o==118 and k then
local w=DP:get(k)if not w then return end
local e=z:sub(-1)=='b'return{t=w[1],x=w[e and 4 or 2],o=w[e and 5 or 3]}
elseif o==114 and k then
local u=Do:get(k)return u and{t={'0uA','0uA'},x=u[1],o={u[2],u[3]}}end
return jS:get(z)end
zOo[66]=function()local p=a.st.scenes;local u=p and p[1];return u and u.a end
end
do
local a,aj,d,nd,ze=Sim.coldEnv[3873]()
zOo[67]=function()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
zOo[68]=function()local aZ=ze()local e={{'h',d(-4707)},{'t',d(-4708)}}
local fV={}for g in pairs(aZ.on)do fV[#fV+1]=g end
table.sort(fV)for B,g in ipairs(fV)do
local u=aZ.on[g]local v=aj.defs[u.id]local Y,b0=pcall(nd,v and v.t,u.a)local D=v and v.o and v.o[u.i]local GO,aX=pcall(nd,D and D[1]or'',u.a)e[#e+1]={'b',Y and b0 or u.id,function()aZ.on[g]=nil;aZ.no[g]=true end,nil}
e[#e+1]={'s',GO and aX or''}end
if#fV==0 then e[#e+1]={'t',d(-4709)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aZ.off and d(-4710)or d(-4711),function()aZ.off=not aZ.off or nil end}return e
end
end
do
local aT,fc,tc,wO=Sim.coldEnv[3854]()
zOo[70]=function(H_,l,fR)local function n(g,k)return l and fc(l,990+g,k)or aT.rollHero(k)end
local x=H_==2
local function eY(g,c)return c[n(g,#c)]end
local fn=x and eY(1,{6,7,8,9,10,14,15,16,7,14})or eY(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local EI=wO[fR]and n(13,4)>1 and wO[fR]or x and eY(10,{1,4,3,6,4})or eY(10,{1,2,3,5,6,2})local IC=tc[fR]and n(14,5)<=(fR==24 and 4 or 2)and not(x and tc[fR]==4)and tc[fR]or n(11,3)==1 and(x and eY(12,{2,9,6,3,9})or eY(12,{2,3,4,5,2,12}))or 1
return table.concat({x and eY(2,{1,2,4,5,7,8})or n(2,8),fn,n(3,3),x and eY(4,{1,2,4,4,6,5})or eY(4,{1,2,3,5,6,1}),x and eY(5,{2,5,1,4,2})or n(5,6),x and eY(6,{1,2,5,1,4})or n(6,6),x and eY(7,{1,2,3,3,4,6})or eY(7,{1,2,4,5,1,6}),x and 1 or n(8,2)==1 and 1 or n(9,9),EI,IC,n(15,7),n(16,2)==1 and 1 or n(17,6)},'.')
end
end
do
local fh=Sim.coldEnv[3878]()
zOo[77]=function(bn)return fh.case(bn)~=nil end
end
do
local G,a,b6,d,gO,hD,p1,s,sj,vD,y,zZz=Sim.coldEnv[3891]()
zOo[78]=function(i)if not(i and i.t and a.st.towns[i.t])then return gO()end
local c=a.st.towns[i.t]local g,f=y.at(c,i.i)if not g then return gO()end
if b6.razing(c,i.i)then return{{'h',G(g.name)},{'t',a.F(d(-12673),c.rz[i.i][1])}}end
local ci=y.ownerOf(f)==2
local aA=ci and'hero'or'gov'local t4=not ci and y.condOf(f)>0 and(g.cat=='care'or g.id=='church'or g.id=='park')if zZz.ou1.key~=c.id*1000+i.i then zZz.ou1={key=c.id*1000+i.i,n=3}end
local o=hD(c)[zZz.ou1.n]local e={{'h',a.F(d(-12674),G(g.name))},
{'s',(ci and d(-12675)or d(-12676))
..(t4 and d(-12677)or'')},{'h',d(-12678)}}b6.crewRows(e,c,p1(c,g),zZz.ou1.n,function(k)zZz.ou1.n=k end,aA)e[#e+1]={'r',d(-12665),a.F(d(-12679),vD(g,o))}
e[#e+1]={'b',a.F(d(-12680),a.money(b6.price(o,p1(c,g),aA=='hero'))),function()s.back();sj(c,i.i,g,zZz.ou1.n)end}return e
end
end
do
local E,G,S,a,ab,ah,b7,c2,d,eM,f2,fM,gQ,gk,rQ,s,u4,wH,yw=Sim.coldEnv[3870]()
zOo[79]=function()local q,b,x=a.st,S(),ah()local e={{'h',d(-4022)},{'t',d(-4023)},{'gap',6}}if not b.dead then return e end
local p=gk()for B,j in ipairs(f2.heirs())do
local g=type(j)=='number'and x.kids[j]or nil
local bB=j=='far'and yw()or nil
local m5=g and c2(g).st or bB and bB.st or u4(p)local a5=g and eM(g)or bB and bB.age or p.age
local aa
if g then aa=gQ(g)elseif bB then fM.f,fM.n=bB.f,bB.n;aa=b7(fM)else aa=ab.name(p)end
local D={1,2,3,4,5,6}
table.sort(D,function(h,H)if m5[h]==m5[H]then return h<H end return m5[h]>m5[H]end)if b.testament then
local a3,fN=a.Household.share(j)e[#e+1]={'r',d(-4024),a3..'/'..fN}end
local function vW(C)return G(E.STATS[C][1])end
e[#e+1]={'img',116,function(t,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()f2.continueAs(j)end)s.bold(h+12,m+7,aa..', '..a5,21)s.text(h+290,m+10,g and(g.f and d(-4025)or d(-4026))or bB and d(-4027)or p.f and d(-4014)or d(-4015),17)
s.text(h+12,m+35,g and(a5<7 and d(-3959)or rQ(g))or bB and d(-4028)or d(-4029),17)s.text(h+12,m+58,vW(D[1])..' '..m5[D[1]]..' · '..vW(D[2])..' '..m5[D[2]]..' · '..d(-4030)..a.lower(vW(D[6]))..' '..m5[D[6]],16)
s.text(h+12,m+81,g and G(wH[g.ch])..((g.cash or 0)>0 and d(-4031)..a.money(g.cash)or'')or bB and d(-4032)or d(-4033),16)s.chevron(h+432,m+46)
end}end
return e
end
end
Sim.ov=zOo error('',0)
