local zOo={}
do
local E,E4,ER,Eg,G,II,S,a,ae,ah,ak,d,da,fR,gW,iq,nK,p,s,tj,y,zZz=Sim.coldEnv[3880]()
zOo[1]=function(gs)local b,A=S(),da()local x=A.f
if not x then return{{'h',d(-8432)},{'t',d(-8433)}}end
if gs then
return{{'h',x.war and d(-8434)or d(-8435)},
{'t',x.war and d(-8436)
or d(-8437)},{'b',x.war and d(-8438)or d(-8439),ER},{'b',d(-1537),function()s.back()end}}end
local e={{'h',x.war and d(-8440)or d(-8432)},
{'s',d(-8441)..G(gW(x.r))..(x.war and d(-8442)..x.n-1 ..d(-8443)or d(-8444)..a.money(y.wage(E.town(),tj[x.r]))..d(-825))},{'img',190,II}}if not x.war then
e[#e+1]={'t',d(-8445)}e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}
e[#e+1]={'b',d(-8448),function()iq(180,20);b.did.drill=a.st.day
fR('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},E4)end,nil,b.did.drill==a.st.day and d(-468)or b.town~=x.town and d(-8449)or nK(180,20)or nil}
e[#e+1]={'b',d(-8318),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-8450)
or d(-8451)}if x.med then e[#e+1]={'t',d(-8452)..G(ak:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-8453),ae}return e
end
local bm=x.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-8454)or d(-8455)}
e[#e+1]={'s',d(-8446)..b.health..d(-8447)..A.dr}e[#e+1]={'b',d(-8456),Eg,nil,bm>0 and ah(d(-8457),bm)or nil}
e[#e+1]={'b',d(-8458),function()s.go('front',true)end}return e
end
zOo[37]=function()a.st.mil,a.st.band=nil,nil;zZz.cj0,zZz.bI1,zZz.gs2=1,nil,nil end
end
do
local E,HA,HP,HT,J,M,a,aU,c7,cB,d,eq,g4,hR,hX,kZ,l8,rs,s,y=Sim.coldEnv[3872]()
zOo[2]=function()local c,b=E.town(),a.st.hero
local u,ah=c7(),kZ(c)local e={{'h',d(-4345)}}if u.mech>0 then e[#e+1]={'r',d(-4365),u.mech}end
local bc
for j,w in ipairs(u.cars)do
local _=w.t==c.id
bc=bc or _
e[#e+1]={'img',_ and 168 or 70,function(B,B,m)local o=g4:get(w.m)hR(m,_ and 162 or 64)s.bold(16,m+7,a.T(o[1])..(j==u.car and d(-4366)or''),20)s.text(16,m+33,d(-4367)..w.c..'/10'..d(-4368)..o.kg..d(-4336)..(_ and''or' · '..y.name(a.st.towns[w.t])),17)
if not _ then return end
local h,bq=14,m+56
local function cr(aX,a_)s.btn(h,bq,148,46,aX,a_);h=h+152;if h>400 then h,bq=14,bq+52 end end
if w.c<9 then
if ah.made then cr(d(-4369)..a.money(rs(w)),function()cB(hX(w))end)end
if o.k~='boat'then cr(d(-4370),function()cB(HP(w))end)
elseif aU(9)>0 then cr(d(-4371),function()eq(9);w.c=M(10,w.c+3)end)end
end
if j~=u.car then cr(d(-4372),function()u.car=j end)end
cr(d(-4325)..a.money(l8(w)),function()s.ask(table.unpack({d(-4373)..a.T(o[1])..'?',a.F(d(-4374),a.money(l8(w))),d(-830),function()return HT(j)end}))
end)end}end
if not bc then e[#e+1]={'t',d(-4375)}end
if bc then
for B,n in ipairs(J.roadsOf(c.id))do
local ar=n[1]==c.id and n[2]or n[1]
HA(e,n,ar,y.name(a.st.towns[ar])..': ')end
end
e[#e+1]={'b',d(-4348),s.link('cars'),nil,not ah.mart and d(-461)or nil}return e
end
end
do
local BA,J,a,bh,fk,mt,tp,uL=Sim.coldEnv[3843]()
zOo[3]=function(j)local F={}for v=1,6 do local C=J.side(j,v);if C then F[#F+1]=C end end
return F
end
zOo[4]=function(j)local o=a.st.land:sub(j,j);return o~='s'and o~='l'and o~='m'end
zOo[5]=function(q,aO,ar,ic)local dx=q.land
local an,ey,qZ,as={[aO]=0},ar and{}or nil,{[0]={aO}},0
local BE
if ar then
local function _(j)local h,m=J.xy(j);return h+m%2*0.5,m*0.866 end
local cd,ce=_(aO);local a9,a2=_(ar)local el=((a9-cd)^2+(a2-ce)^2)^0.5
BE=function(j)local h,m=_(j);local v=math.abs((a9-cd)*(ce-m)-(cd-h)*(a2-ce))/el;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=as do
local e=qZ[o]if e then
qZ[o]=nil
for k=1,#e do
local j=e[k]if an[j]==o then
if j==ar then as=-1;break end
for v=1,6 do
local C=J.side(j,v)local r=C and tp[dx:sub(C,C)]if r then
if ic then
if ic[J.ekey(j,C)]then r=1 else r=r+BE(C)+bh(q.seed,51,j+C)%2+(J.river(j,C)and 3 or 0)end
end
local w=o+r
if not an[C]or w<an[C]then
an[C]=w;if ey then ey[C]=j end
local p=qZ[w];if not p then p={};qZ[w]=p end
p[#p+1]=C
if w>as then as=w end
end
end
end
end
end
end
if as<0 then break end
o=o+1
end
return an,ey
end
zOo[11]=function(cm,m1,h,m,k)local lP,lQ=h//k,m//k
local aq,iM=h%k,m%k
local function w(i,e)return bh(cm,m1,i,e)%256 end
local as=w(lP,lQ)*(k-aq)+w(lP+1,lQ)*aq
local En=w(lP,lQ+1)*(k-aq)+w(lP+1,lQ+1)*aq
return(as*(k-iM)+En*iM)//(k*k)end
zOo[12]=function(q)local cm,k=q.seed,J.w*J.h
local kd,F={},{}local jF,hG={},{}for g=1,4 do jF[g]=bh(cm,31,g)%3==0 and 1 or 0 end
jF[bh(cm,32)%4+1]=2
for j=1,k do
local h,m=J.xy(j)local w=(fk(cm,1,h,m,4)*2+fk(cm,5,h,m,2))//3+14
hG[1],hG[2],hG[3],hG[4]=h,J.w-1-h,m,J.h-1-m
for g=1,4 do if hG[g]<3 then w=w-jF[g]*(3-hG[g])*26 end end
kd[j]=w
end
local ho,ok={},{}for j=1,k do
local h,m=J.xy(j)if kd[j]<92 and(h==0 or m==0 or h==J.w-1 or m==J.h-1)then ho[j]=true;ok[#ok+1]=j end
end
local _=1
while ok[_]do
for v=1,6 do local C=J.side(ok[_],v);if C and not ho[C]and kd[C]<92 then ho[C]=true;ok[#ok+1]=C end end
_=_+1
end
for j=1,k do
local h,m=J.xy(j)local w,lp=kd[j],fk(cm,2,h,m,3)F[j]=ho[j]and's'or w<80 and'l'or w>196 and'm'or w>168 and(lp>130 and'H'or'h')or lp>136 and'f'or'p'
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
q.land=table.concat(F)return kd,a3,al
end
zOo[13]=function(bl,bA)if bA%3~=0 then return end
local m=bA//3
local qp=bl-m%2
if m<0 or m>=J.h or qp%2~=0 then return end
local h=qp//2
if h<0 or h>=J.w then return end
return m*J.w+h+1
end
zOo[14]=function(eT,iA,eM,ca)
local v=iA%3==1 and 1 or-1
eM[1],eM[2],eM[3]=uL(eT,iA+2*v)or 0,uL(eT-1,iA-v)or 0,uL(eT+1,iA-v)or 0
if ca then ca[1],ca[2],ca[3],ca[4],ca[5],ca[6]=eT,iA-2*v,eT-1,iA+v,eT+1,iA+v end
end
zOo[15]=function(q,kd)local cm,dx=q.seed,q.land
local function oL(j)local o=dx:sub(j,j);return o=='s'or o=='l'end
local kc={}for j=1,J.w*J.h do
local o=dx:sub(j,j)if o=='m'or o=='h'or o=='H'then kc[#kc+1]={j,bh(cm,41,j)%1000-(o=='m'and 400 or 0)}end
end
table.sort(kc,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local vN,hp,wq={},{},{}
local eM,ca,zd={},{},{}local id=0
for B,FF in ipairs(kc)do
if id>=6 then break end
local h,m=J.xy(FF[1])local eT,iA=2*h+m%2,3*m-2
local bt,iJ,U={},{},false
for B=1,70 do
local K=(eT+8)*256+iA+8
bt[K]=true
mt(eT,iA,eM,ca)if wq[K]and#iJ>0 then U=true;break end
local bQ=false
for g=1,3 do if eM[g]>0 and oL(eM[g])then bQ=true end end
if bQ then U=#iJ>0;break end
local a9,a2,kP,o0
for g=1,5,2 do
local eP,c_=ca[g],ca[g+1]if not bt[(eP+8)*256+c_+8]then
mt(eP,c_,zd)local N,e7,i,e=0,0,nil,nil
for p=1,3 do
local j=zd[p]
N=N+(j>0 and kd[j]or 300);e7=e7+1
if j>0 and(j==eM[1]or j==eM[2]or j==eM[3])then if i then e=j else i=j end end
end
if i and e then
local w=N*4//e7+bh(cm,43,eP,c_)%40
if not kP or w<kP then a9,a2,kP,o0=eP,c_,w,J.ekey(i,e)end
end
end
end
if not a9 then break end
iJ[#iJ+1]=o0;iJ[#iJ+1]=K
eT,iA=a9,a2
end
if U and#iJ>=8 then
id=id+1
for g=1,#iJ,2 do
if not hp[iJ[g]]then hp[iJ[g]]=true;vN[#vN+1]=iJ[g]end
wq[iJ[g+1]]=true
end
wq[(eT+8)*256+iA+8]=true
end
end
q.riv=vN
J.riv=nil
end
zOo[16]=function(q,a3,u3)local O,dz,dF={},0,0
for j=1,J.w*J.h do
if a3[j]==u3 and J.free(j)then
local h,m=J.xy(j)local hG=(h==0 or m==0 or h==J.w-1 or m==J.h-1)and 1000000000 or 0
O[#O+1]={j,bh(q.seed,7,j)%1000000+hG}dz,dF=dz+h,dF+m
end
end
table.sort(O,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local cs=J.idx(dz//#O,dF//#O)local al,c5=O[1][1],9999
for B,t in ipairs(O)do
local v=J.dist(t[1],cs)*4+t[2]%4
if v<c5 and t[2]<1000000000 then al,c5=t[1],v end
end
local b9={al}for dU=6,2,-1 do
for B,t in ipairs(O)do
if#b9>=J.TOWNS then break end
local U=t[2]<1000000000 or dU==2
for B,u in ipairs(b9)do if J.dist(u,t[1])<dU then U=false;break end end
if U then b9[#b9+1]=t[1]end
end
end
return b9
end
zOo[17]=function(q,bB)local G,gY,cy=q.towns,{},{}local function dr(i,e)if i>e then i,e=e,i end
local K=i*100+e
if cy[K]then return end
cy[K]=true
gY[#gY+1]={i,e,bB[i][e],0,{}}end
for i=1,#G do
local b8,hV
for e=1,#G do
if e~=i then
if not b8 or bB[i][e]<bB[i][b8]then hV,b8=b8,e
elseif not hV or bB[i][e]<bB[i][hV]then hV=e end
end
end
dr(i,b8);dr(i,hV)end
local mB={}
local function l4(i)while mB[i]~=i do i=mB[i]end return i end
for i=1,#G do mB[i]=i end
for B,n in ipairs(gY)do mB[l4(n[1])]=l4(n[2])end
while true do
local qO,tH,c5
for i=1,#G do
for e=i+1,#G do
if l4(i)~=l4(e)then
local v=bB[i][e]if not c5 or v<c5 then qO,tH,c5=i,e,v end
end
end
end
if not qO then break end
dr(qO,tH);mB[l4(qO)]=l4(tH)end
table.sort(gY,function(f,p)if f[3]~=p[3]then return f[3]<p[3]end if f[1]~=p[1]then return f[1]<p[1]end return f[2]<p[2]end)q.roads=gY
end
zOo[18]=function(q,n,ic)local aO,ar=q.towns[n[1]].cells[1],q.towns[n[2]].cells[1]
local B,ey=BA(q,aO,ar,ic)local af,_={},ar
while _ do table.insert(af,1,_);_=ey[_]end
if af[1]~=aO then af={aO,ar}end
for g=1,#af-1 do ic[J.ekey(af[g],af[g+1])]=true end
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
local al,f6
for z,c in ipairs(q.towns)do
local cc=1000000
for B,o in ipairs(iE)do if bB[o][z]<cc then cc=bB[o][z]end end
if c.rank>=2 and cc<100000 and cc>(f6 or 0)then al,f6=z,cc end
end
if not al then break end
iE[#iE+1]=al
end
for z,c in ipairs(q.towns)do
local bn,cc=1,1000000
for g,o in ipairs(iE)do if bB[o][z]<cc then bn,cc=g,bB[o][z]end end
c.nat=bn
end
for g,o in ipairs(iE)do q.towns[o].cap=true;q.towns[o].nat=g end
local F={}
for j=1,#q.land do
local o=q.land:sub(j,j)local bn=0
if o~='s'then
local cc=1000
for B,c in ipairs(q.towns)do local v=J.dist(j,c.cells[1]);if v<cc then cc,bn=v,c.nat end end
end
F[j]=tostring(bn)end
q.nat,q.nn=table.concat(F),#iE
end
zOo[69]=function(aO,c0)local mw=J.reach(aO)local j_
for z,c in ipairs(a.st.towns)do
if z~=aO and mw[z]and a.Town.has(c,c0)and(not j_ or mw[z]<mw[j_])then j_=z end
end
if j_ then return j_,{mins=mw[j_]}end
end
end
do
local AY,FK,Gn,J,a,ag,bI,bh,bw,g7,hI,i8,iX,jj,lv,sY,sp,vK,y=Sim.coldEnv[3844]()
zOo[6]=function(c)if#c.cells>=4 then return false end
local al,tI
for B,o in ipairs(c.cells)do
for B,j in ipairs(J.near(o))do
if J.free(j)and not J.owner(j)then
local dh=true
for B,C in ipairs(J.near(j))do local D=J.owner(C);if D and D~=c.id then dh=false end end
local b=bh(a.st.seed,c.id,j)%1000
if dh and(not tI or b<tI)then al,tI=j,b end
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
local f=c.plots[j]local op=f~=0 and jj(f)==0 and y.ownerOf(f)~=2
if f==0 or op then
local C=(j-1)%36
local v=math.abs(2*(C//6)-5)+math.abs(2*(C%6)-5)+(j-1)//36*6
local l=(dG==0 and v or dG==2 and-v or math.abs(v-7))*4+bh(c.id,j,5)%7+(op and 60 or 0)if not ji or l<ji then al,ji=j,l end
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
local cm=a.st.seed
local function b(k)return bh(cm,c.id,k,21)end
local gh,lp,kf,ja=J.around(c,'p'),J.around(c,'f'),J.around(c,'h'),J.around(c,'w')local function cQ(z,k)for B=1,k do y.build(c,ag.by[z],true)end end
local n=c.rank
if n==4 then for B=1,3 do hI(c)end elseif n==3 then hI(c)end
if n==1 then
cQ('farm',gh>0 and 1+b(1)%5 or 1)if ja>0 and b(2)%2==0 then cQ('fishery',1+b(4)%2)end
if lp>0 and b(3)%2==0 then cQ('sawmill',1)end
if b(5)%4==0 then cQ('workshop',1)end
elseif n==2 then
cQ('farm',1+b(3)%3);cQ('workshop',2+b(1)%4)if lp>0 then cQ('sawmill',1)end
if ja>0 then cQ('fishery',1)end
if kf>0 and b(2)%2==0 then cQ('mine',1)end
if y.rail(c)then cQ('factory',1+b(4)%2)end
elseif n==3 then
cQ('farm',b(3)%3);cQ('workshop',3+b(4)%4);cQ('factory',3+b(1)%4)if kf>0 and b(2)%2==0 then cQ('mine',1)end
else
cQ('workshop',6);cQ('factory',15+b(1)%4)end
for B=1,200 do if not y.week(c,true)then break end end
for j=1,#c.plots do
if c.plots[j]==0 then
local n=bh(cm,c.id,j,62)%100
if n<(#c.plots>72 and 30 or 9)then
local Q=n%3==0 and ag.by.workshop or 1+bh(cm,c.id,j,63)%2
c.plots[j]=bw(Q,lv,bh(cm,c.id,j,64)%11,0,n<4 and 0 or 1+n%4)end
end
end
y.touch(c)if y.scan(c).free<#c.plots//12 then
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]local n=bh(cm,c.id,j,65)%100
if g and g.cap>0 and n<14 then
a.st.outside=a.st.outside+iX(f)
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
local f=c.plots[j]local g=ag.list[f&63]if g and g.cap>0 and i8(f)==g7 and y.ownerOf(f)==0 and not(b and b.home and b.home.town==c.id and b.home.plot==j)and(not al or f&63<c.plots[al]&63)then al=j end
end
if not al then return end
a.st.outside=a.st.outside+iX(c.plots[al])c.plots[al]=0
y.touch(c)if a.People and b then a.People.closed(c,al)end
return al
end
zOo[22]=function(c,Q,bC,iZ,_)local g=ag.list[Q]local j=_ or bI(c,g)or g.cat~='home'and iZ~=2 and Gn(c)
if not j then return end
c.plots[j]=bC and bw(Q,g7,0,iZ or(g.pub and 1 or 0),4+bh(a.st.seed,c.id,j,61)%7)or bw(Q,sY,ag.weeks(g),iZ or(g.pub and 1 or 0))y.touch(c)return j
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
zOo[24]=function(c,bK)local as=bK<150 and 1 or bK<600 and 2 or bK<2000 and 3 or 4
if bK>=2500 and a.year()>=ag.list[ag.by.block].from then as=5 end
local n=bh(a.st.seed,c.id,y.scan(c).cap,33)%10
local Q=n<5 and as or n<8 and as-1 or as-2
return Q<1 and 1 or Q,as
end
zOo[25]=function(c,Q)for cY=1,Q-1 do
for j=#c.plots,1,-1 do
local f=c.plots[j]if f&63==cY and i8(f)==g7 and y.ownerOf(f)==0 then
c.plots[j]=sp(f-cY+Q,a.st.hero and 10 or 4+bh(a.st.seed,c.id,j,61)%7)y.touch(c)return true
end
end
end
end
zOo[26]=function(c,o,dQ,fc)local Q,as=FK(c,o.res+fc)
if not dQ then
for cY=as,1,-1 do if vK(c,cY)then return ag.list[cY].cap end end
if(o.up[Q]or 0)>0 then return end
end
local an=y.cost(c,ag.list[Q])*3//5
if not dQ and c.folk<an then return end
local ay,ad=o.cap,0
local m5=o.free<=#c.plots//10 and#c.cells>=(c.id==1 and 4 or 2)
if m5 and AY(c,as)then ad=y.scan(c).cap-ay
elseif not y.build(c,Q,dQ)then
if not AY(c,as)then return end
ad=y.scan(c).cap-ay
elseif dQ then ad=ag.list[Q].cap end
if not dQ then a.pay({c.id,'folk'},'world',an,'build')end
return ad
end
end
do
local a,d=Sim.coldEnv[3861]()
zOo[10]=function(bm)return{{'h',d(-805)},{'t',a.F(d(-806),bm or'')}}end
end
do
local E,a=Sim.coldEnv[3845]()
zOo[27]=function(aH,aB)local q=a.st
q.day=84
aB=aB or{}local b={town=aH,age0=aB.age or 17,day0=q.day,cash=300,bank=0,health=100,energy=100,food=80,
mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[aH]=true},shifts=0,hurt={},sex=aB.sex or 1,n=aB.n,s=aB.s,name=aB.name,look=aB.look,stats=aB.stats or{4,4,4,4,4,4},traits={}}q.hero=b
if b.health>E.top()then b.health=E.top()end
if a.People then a.People.family(b,q.towns[aH])end
return b
end
end
do
local et,h0=Sim.coldEnv[3847]()
zOo[28]=function()et.day,et.h,et.t=-1,nil,nil;h0.day,h0.h=-1,nil end
end
do
local a,kw,oQ,y=Sim.coldEnv[3852]()
zOo[29]=function(c,n,ae)local O={}for j=1,#c.plots do
if y.isOpen(c,j)then
local g,f=y.at(c,j)if ae and g.cap>0 and y.numOf(f)>0 or not ae and g.jobs>0 then O[#O+1]=j end
end
end
return#O>0 and O[n%#O+1]or 0
end
zOo[30]=function(b,c)local n=a.hash(a.st.seed,c.id,77)local ae=kw(c,n,true)local j7=n//7%#oQ+1
b.fam=j7
local aU=math.max(17,b.age0 or 17)local i,e,c8=aU+21+n%9,aU+24+n//13%9,72+n//29%14
if i<=c8 then b.pp[#b.pp+1]={f=true,n=n//3%12+1,s=j7,age=i,town=c.id,rel=80,met=a.st.day,lent=0,kin=1,home=ae,work=i<62 and kw(c,n//11,false)or 0}end
if e<=c8 then b.pp[#b.pp+1]={f=false,n=n//5%12+1,s=j7,age=e,town=c.id,rel=80,met=a.st.day,lent=0,kin=2,home=ae,work=e<62 and kw(c,n//17,false)or 0}end
if ae>0 then b.home=b.pp[1]and{town=c.id,plot=ae,kin=true}or{town=c.id,plot=ae,rent=true,owe=0}end
end
end
do
local a,zZz=Sim.coldEnv[3867]()
zOo[31]=function()if zZz.mU2~=a.st then zZz.kq0,zZz.mU2,zZz.mO1={},nil,nil end end
end
do
local DE,E,G,I,M,P,R,W,X,a,ah,au,b2,bP,bg,bt,d,fR,fZ,g9,jC,jk,n6,ov,qw,s,vj,wS,wT,y,y7,y8,zZz=Sim.coldEnv[3874]()
zOo[32]=function()zZz.cR0,zZz.ea1,zZz.rB2,zZz.cj3=nil,0,nil,1;a.Plan.running=nil end
zOo[46]=function(c,C)return P(2*R,E.pay(c,1)//6*C[6]//10)end
zOo[49]=function(c)local F,dc,hl,Z={},{},a.month(),a.st.day
for g=1,24 do
local j=a.hash(a.st.seed,Z,c.id*37+g,981)%#wS+1
if not dc[j]then
dc[j]=true
local l=wS[j]local A,bU=tonumber(l:match('^%d+'))or 0,l:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and hl>=i and hl<=e or i>e and(hl>=i or hl<=e))and(l:sub(1,1)=='d')==(#F==3)and(not bU or y.count(c,bU)>0)then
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
for B,j in ipairs(vj(c))do
local C=wT:get(j)local v=C[8]local fy=v and bt(c,v[2])e[#e+1]={'s',G(C[2])..' '..a.span(C[4])..d(-5675)..C[5]..' · '..G(qw:get(C[3])[4])..(v and d(-5676)..(fy<12 and d(-5677)or fy<22 and d(-5678)or d(-5679))or'')}
e[#e+1]={'b',G(C[1]),function()y7(j)end,d(-5680)..au(y8(c,C)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-5681),function()y7(j,true)end}end
end
local Ag=y.find(c,'odd')
if#Ag>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-5682)}for B,j in ipairs(Ag)do
local am,r=X.can(X.by.odd,j),X.season(c,j)e[#e+1]={'b',G(r[3]),function()X.run(X.by.odd,j);jk()end,G(y.at(c,j).name)..' · '..au(X.ODD*r[5]//100)..((r[9]or 0)>0 and d(-5683)or''),am}
end
end
return e
end
zOo[52]=function(c4,k,aP)if k>0 then
if c4~='world'then k=M(k,P(0,a.st.towns[c4[1]][c4[2]]))end
if k>0 then a.pay(c4,'hero',k,aP)end
elseif k<0 then
k=-M(-k,P(0,a.st.hero.cash))if k<0 then a.pay('hero',c4,-k,aP)end
end
return k
end
zOo[53]=function(k)local b=a.st.hero
k=M(100,b.skill+k)-b.skill
if k<=0 then return''end
b.skill=b.skill+k
return' '..g9(b.job and jC(a.st.towns[b.job.town],b.job.plot))..' +'..k..'.'end
zOo[54]=function(bG)return bG<35 and 0 or bG<60 and 1 or bG<85 and 2 or 3 end
zOo[55]=function(z,eG,bQ)
local h3=a.Games
if h3 and h3[z]then return h3[z](eG,bQ)end
local b=a.st.hero
bQ(W(20+b.skill*2//5+E.q(tonumber(DE:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
zOo[56]=function(l,Q,av,b0)zZz.cR0={s=l,k=Q,g=av,t=b0}s.go('work_done')end
zOo[57]=function(j,gh)local q,b,c,r=a.st,a.st.hero,E.town(),bP()local C=wT:get(j)if r.gig==q.day then return a.note(d(-5663))end
if b.energy<C[5]+6 then return a.note(d(-5664))end
if q.min+C[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,b.energy=q.day,q.min+C[4],b.energy-C[5]
E.fx({food=-5})local function bQ(bG)local l=gh and 1 or fZ(bG)local v=C[8]local k=b2({c.id,'biz'},y8(c,C)*({25,75,100,135})[l+1]//100,'gig')local av=k>0 and ah(d(-5665),au(k))or d(-5666)
av=av..(l>0 and n6(l)or'')if l==3 then
E.fx({mood=6})if not v then bg(2);av=av..d(-5661)end
end
if v then
if a.rnd(100)<=bt(c,v[2]+(l==0 and 14 or l==3 and-8 or 0))then av=av..d(-5667)..(I.caught(c,v[1],v[3],v[4])or'')
else av=av..d(-5668)end
end
a.news({'1Ob','1Ob'},c.id,C[1])ov(l,C[3],gh and d(-5670)..' '..av or av,G(C[1]))
end
if gh then return bQ(0)end
fR(C[3],{lv=b.skill>=45 and 3 or b.skill>=15 and 2 or 1,dark=C[8]and true or nil},bQ)end
end
do
local Cb,Ct,E,EB,IW,J,M,P,R,S,V,W,a,aQ,ab,aj,at,bg,br,bs,d,e2,fN,fR,fd,fh,fi,gE,gw,hN,hZ,i9,ny,oH,ox,p5,pA,q6,rc,s,vx,xa,y,y9,zZz=Sim.coldEnv[3877]()
zOo[33]=function()local o=a.st and a.st.civ
if not o then return end
if o.of then oH(a.st.towns[o.of.c])end
o.of,o.camp,o.app,o.hunt,o.trail,o.dirt,o.honor=nil,nil,nil,nil,{},0,0
end
zOo[58]=function(b_)return s.tabs(b_,zZz.cj2,function(g)zZz.cj2=g;ny[zZz.BH1]=g end)end
zOo[59]=function(u,g,h,m)local r=fN:get(g)for B,p in ipairs(r.sign)do
local f={}for j=1,#p,2 do f[j],f[j+1]=h+p[j],m+p[j+1]end
u:polyline(f)end
for B,p in ipairs(r.solid)do s.fill(h+p[1],m+p[2],p[3],p[4])end
end
zOo[60]=function()
Cb('great')local q,b,o=a.st,S(),fh()local c=E.town()local e={{'h',d(-7250)},{'s',d(-7386)},{'img',66,function(u,h,m,r)local g=0
for z in('dam light crane mast star stat park'):gmatch('%S+')do p5(u,z,h+34+g*64,m+36);g=g+1 end
s.fill(h,m+60,r,2)end}}local u=zZz.ps6 and o.gw[zZz.ps6]if u then
local r=fN:get(u.k)local nW=q.towns[u.c]e[#e+1]={'t',a.T(r[1])..(u.nm and' «'..E.name()..'»'or'')..' · '..y.name(nW)..(u.e and d(-7387)..u.e or d(-7388)..u.y)}
e[#e+1]={'bar',d(-7389),u.e and 100 or M(99,u.p*10//r[2])}e[#e+1]={'t',d(-7390)..y9(u.k)}e[#e+1]={'r',d(-7391),a.money(r[2]*br(nW,100))}if u.e then
e[#e+1]={'r',d(-7392),a.money(pA(u))..d(-825)}
e[#e+1]={'bar',d(-6754),(u.q or 10)*10,u.q or 10}if(u.q or 10)<4 then e[#e+1]={'s',d(-7393)}end
end
e[#e+1]={'r',d(-7394),u.me..d(-1751)}
e[#e+1]={'s',u.me>=25 and d(-7395)or a.F(d(-7396),a.money(40*R))}
if not u.e then
local aC=(6+fi(nW))*R
e[#e+1]={'b',d(-537),function()gE(300,26);u.day=q.day;u.me=u.me+1
a.pay({nW.id,'gov'},'hero',M(aC,P(0,nW.gov)),'wages')if b.skill<40 then b.skill=b.skill+1 end
a.note(a.F(d(-7397),a.money(aC))..a.T(e2:get('shift')[a.rnd(3)]))
aQ(u,15)if not u.e and a.rnd(5)==1 then aj.push('gw'..a.rnd(3),{c=u.c,w=u.k})end
end,d(-7398),b.town~=u.c and d(-7399)..y.name(nW)..'.'or u.day==q.day and d(-7400)or ox(300,30)}
e[#e+1]={'b',d(-7401),function()zZz.gV0,zZz.y63=0,u;s.go('cvsum','great')end}end
e[#e+1]={'b',d(-7402),function()zZz.ps6=nil end}return e
end
e[#e+1]=i9({d(-7403),d(-7404),d(-7405)})
if zZz.cj2>3 then zZz.cj2=1 end
if zZz.cj2==3 then
local r=at.works and at.works()or{}for g=2,#r do e[#e+1]=r[g]end
return e
end
if zZz.cj2==1 then
e[#e+1]={'s',d(-7406)}
if#o.gw==0 then e[#e+1]={'t',d(-7407)}end
for g=#o.gw,1,-1 do
local p=o.gw[g]local r=fN:get(p.k)e[#e+1]={'b',a.T(r[1])..' · '..y.name(q.towns[p.c]),function()zZz.ps6=g end,p.e and d(-7408)..p.e or M(99,p.p*10//r[2])..'%'}end
else
local an=600*R
e[#e+1]={'t',y.name(c)..a.F(d(-7409),a.money(an))}
local am=Ct(c.id)and d(-7410)or b.mayor~=c.id and bg(c.id)<25 and d(-7411)or ox(0,nil,an)
for g in xa:gmatch('%S+')do
if gw(c,g)then
local r=fN:get(g)e[#e+1]={'b',a.T(r[1]),function()hZ(a.T(r[1])..'?',a.F(d(-7412),y9(g),a.money(r[2]*br(c,100)),a.money(an)),d(-7404),function()
hN(c,an,'plans','biz')local p=fd(c,g)p.me=15;aQ(p,120);bg(c.id,8)zZz.ps6=#o.gw
return d(-7413)end)end,nil,am or nil}end
end
end
return e
end
zOo[71]=function(z,k)if k and k~=0 then return a.Self.fame(z,k)end
local b=S()return b.fame and b.fame[z]or 0
end
zOo[72]=function(aG,dT,mr)local b=S()if a.st.min+aG>a.DAY then return d(-466)end
if dT and b.energy<dT then return d(-467)end
if mr and b.cash<mr then return a.F(d(-256),a.money(mr))end
end
zOo[73]=function(c)return a.Law and a.Law.wanted and a.Law.wanted(J.natOf(c))or false end
zOo[74]=function(c)local b=S()local bU=(b.vet or b.army)and 35 or 45
return{{d(-7213),b.edu>=1},{a.F(d(-7214),bg(c.id),bU),bg(c.id)>=bU},{d(-7215),b.shifts>=156},{d(-7216),b.home~=nil and b.home.town==c.id},
{d(-7217),not(b.traits and b.traits.record)},{d(-7218),not IW(c)},{a.F(d(-7219),a.money(rc(c))),b.cash>=rc(c)}}end
zOo[75]=function(c)local b,o=S(),fh()local rx=0
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel>=50 and rx<5 then rx=rx+1 end end
local bG=W(bg(c.id)*2//5+b.edu*5+(E.q(5)+5)*2+b.skill//12+rx*3-((b.traits and b.traits.record)and 14 or 0)+(o.camp and o.camp.pts or 0),5,96)local n=o.t[c.id]
return bG*100//(bG+42+a.hash(a.st.seed,c.id+(n and n.e or 0),78)%33)end
zOo[76]=function()local q,b,o=a.st,S(),fh()local c=E.town()if b.mayor==c.id then return at.office()end
local e={{'h',d(-5759)..' · '..y.name(c)}}if not y.has(c,'office')then
local z=J.nearest(c.id,'office')e[2]={'t',d(-7224)
..(z and' '..y.name(q.towns[z])..'.'or'')}return e
end
local aa,aB=V.mayor(c)local x=bg(c.id)e[#e+1]={'img',100,function(u,h,m)a.Face.who(u,h,m,0.8,aB)s.bold(h+100,m+12,d(-2157)..aa,20)s.text(h+100,m+44,d(-7225),16);s.text(h+100,m+64,d(-7226),16)
end}e[#e+1]={'bar',x<0 and d(-404)or d(-7227),x<0 and-x or x}e[#e+1]={'bar',d(-7228),vx(c)}e[#e+1]={'b',d(-7229),function()gE(120,10);o.sp=q.day
fR('speech',{town=c.id,q=5},function(bG)if b.skill<60 then b.skill=b.skill+1 end
a.note(a.F(d(-7230),bg(c.id,2+bG//12)))end)end,d(-7231),o.sp==q.day and d(-7232)or ox(120,10)}
local tv=(18+fi(c)*8)*R
e[#e+1]={'b',d(-7233),function()o.ad=q.day;hN(c,tv,'ads','biz')a.note(a.F(d(-7234),bg(c.id,12)))
end,a.money(tv),o.ad and q.day-o.ad<3 and d(-7235)or ox(0,nil,tv)}local eu=o.camp
if eu and eu.c==c.id then
e[#e+1]={'t',a.F(d(-7236),P(0,eu.day-q.day))}
else
local O=EB(c)local am=eu and d(-7237)or b.mayor and d(-7238)or o.run and q.day-o.run<168 and a.F(d(-7239),168-q.day+o.run)
for B,g in ipairs(O)do if not am and not g[2]then am=d(-7240)..g[1]..'.'end end
e[#e+1]={'b',d(-7241),function()hZ(d(-7242),a.F(d(-7243),vx(c)),d(-7244),function()hN(c,rc(c),'deposit','gov')o.run,o.camp=q.day,{c=c.id,day=q.day+28,pts=0,deb=q.day+12}
bs({'1nD','1nD'},0,ab.pairs(aB))end)end,d(-7246)..a.money(rc(c)),am or nil}e[#e+1]={'s',d(-7247)}
for B,g in ipairs(O)do e[#e+1]={'s',(g[2]and'+ 'or'- ')..g[1]}end
end
local u={'g',{d(-7248),s.link('work')},{d(-7249),function()zZz.gV0=0;s.go('cvsum','gift')end},{d(-7250),s.link('great')}}
if q6()then u[#u+1]={d(-7251),s.link('stance')}end
e[#e+1]=u
return e
end
end
do
local Er,F5,J,a,ag,bj,kh,nq,pA,y=Sim.coldEnv[3879]()
zOo[34]=function(c,Q,...)
local g=ag.list[Q]if g and nq[g.id]and a.st and a.st.tl and bj.dry(c,g.id)then return end
local iZ=select(2,...)if iZ~=2 and not bj.allow and bj.gone(c)then return end
return Er(c,Q,...)end
zOo[35]=function(c,k)local n=a.st and a.st.tl and a.st.tl[c.id]
local o=y.scan(c)if n and not bj.forced and kh(o)then
local ax=o.res-pA(c,n)if ax<=0 then return end
if k>ax then k=ax end
end
return F5(c,k)end
zOo[36]=function()local k,bt={},{}for B,c in ipairs(a.st.towns)do local g=J.natOf(c);if not bt[g]then bt[g]=true;k[#k+1]=g end end
if#k<2 then k[#k+1]=k[1]%#J.NATIONS+1 end
return k
end
end
do
local a,zZz=Sim.coldEnv[3882]()
zOo[38]=function()zZz.gv0=nil;if a.st then a.st.way=nil end end
end
do
local a,ab,ai,fu,g_,nG,qL=Sim.coldEnv[3884]()
zOo[39]=function()local q=a.st
local c,b=q and q.ties,q and q.hero
if not c or not b or c.d0==b.day0 then return end
local x,j9,lK=fu(c.f),g_('f'),g_('e')if j9 then j9.lt=nil end
if lK then lK.lt=nil end
if x and(x.cl or 0)>=35 then c.fl={f=x.f,n=x.n,s=x.s,age=qL(x),c=b.town,m=c.pm and c.pm:match('^%S+')or(ab.pairs({f=c.pf,n=c.pn or 1,s=1})),v=nG(5,60)}end
c.d0,c.f,c.e,c.eh,c.fn,c.en=b.day0,nil,nil,nil,q.day+120+ai(200),q.day+200+ai(300)end
end
do
local G,Ij,M,a,ag,ak,c1,cF,d,dv,fs,gl,n3,pK,rA,s,y,zZz=Sim.coldEnv[3885]()
zOo[40]=function()local q=a.st
local b=q and q.hero
if not b then return end
local H,L,g=dv(),rA(),ag()H.tr={}for C=1,M(4,#L)do
local t=L[a.hash(q.seed,q.day,C)%#L+1]local j4=G(t.n)==G(pK(b))for B,p in ipairs(H.tr)do j4=j4 or p.n==t.n end
if not j4 then H.tr[#H.tr+1]={n=t.n,f=t.f,b=t.b,d=t.d,k=t.k,w=t.w}end
end
if zZz.uK1 then return end
for j=#g.worlds,1,-1 do if g.worlds[j].seed==q.seed or j<#g.worlds-6 then table.remove(g.worlds,j)end end
g.worlds[#g.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=y.pair(q.towns[1])}
n3()end
zOo[80]=function(b0,aF,a_,q)return{'img',62,function(u,h,m,r)s.round(h,m,r,56)if a_ then s.foot(h,m,r,56);s.hit(h,m,r,56,a_);s.chevron(h+r-14,m+28)end
if q~=nil then gl(u,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,c1(b0,18,r-36),18)
s.text(h+10,m+30,c1(aF,15,r-36),15)end}end
zOo[81]=function(g)local O=ak:get(21)if not g then
return{{'h',d(-10061)},{'img',560,function(B,h,m,r)local bo=(r-8)//2
for j,v in ipairs(O)do
local a9,a2=h+(j-1)%2*(bo+8),m+(j-1)//2*56
s.round(a9,a2,bo,50);s.foot(a9,a2,bo,50)s.bold(a9+8,a2+3,c1(G(v[1]),17,bo-14),17)s.text(a9+8,a2+27,c1(G(v[2]),14,bo-14),14)s.hit(a9,a2,bo,50,fs(j))end
end}}end
local e,b={{'h',G(O[g][1])}},a.st and a.st.hero
local cP,l7=b and not b.dead,0
for j,l in ipairs(ak:get(g))do
if g>1 then e[#e+1]={'t',cF(G(l))};e[#e+1]={'gap',8}else
local bQ=cP and Ij(j,b)e[#e+1]={'img',30,function(u,h,m)u:rect(h,m+2,20,20)if bQ then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,cF(G(l[1])),20)end}if not bQ and l7<4 then e[#e+1]={'s',cF(G(l[2]))}end
if not bQ then l7=l7+1 end
end
end
e[#e+1]={'g',{d(-10062),fs(nil)},{d(-10063),fs(g%#O+1)}}return e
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
local ey=L[#L]local g=G.at(a.st.towns[C.town],C.plot)if not g or ey and ey.k==g.id and ey.tier==C.tier and ey.town==C.town and ey.plot==C.plot then return end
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
local X,a,d,oT,xf,y=Sim.coldEnv[3851]()
zOo[47]=function(c,j)local g,A,m=y.at(c,j),a.month(),a.year()for k=1,#xf-1 do
local z4,r,c8=xf[k]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(z4)//100,tonumber(z4)%100
if(r=='any'or g.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and m<=tonumber(c8)then return oT:get(k),k end
end
return oT:get(oT.n),oT.n
end
zOo[48]=function(b,c,j)local g=y.at(c,j)if g.season and a.winter()and select(2,X.season(c,j))==oT.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,c.id*1000+j,31)%100>=60 then return d(-579)end
end
end
do
local A_,E,G,a,ak,d,f4=Sim.coldEnv[3868]()
zOo[61]=function(w,i)return(G(w):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(f4(i))end))end
zOo[62]=function(i,j)if j==3 then return a.F(d(-2810),i.tpl==6 and 20 or 18)end
return A_(ak:get('req'..i.tpl)[j+1],i)end
end
do
local DN,Dn,R,S,a,ab,d,jT,o5,y=Sim.coldEnv[3869]()
zOo[63]=function(w,i)local l=type(w)=='table'and a.T(w)or d(w)if not l:find('[{<$]')then return l end
if l:find('{',1,true)then
local aa=i and(i.n or i.name)and(ab.name(i):match('^%S+'))or''local dQ,bx=o5(aa,i and i.f)local c=a.st.towns[S().town]
l=l:gsub('{([ngvc])}',function(g)return g=='n'and aa or g=='g'and dQ or g=='v'and bx or y.name(c)end)local ek=i and i.f
l=l:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return ek and m or h end)end
if l:find('<',1,true)then
local ek=S().sex==2
l=l:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return ek and m or h end)
end
return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[64]=function(t)if t.luck then return{s={6},d=50-t.luck,dom='money'}elseif t.try==0 then return{sk='job',d=-10,dom='work'}elseif t.also then return{s={t.try,t.also},d=-5,dom=t.try==1 and'phys'or t.try==5 and'social'or'mind'}
elseif t.try then return{s={t.try},d=-5,dom=t.try==1 and'phys'or t.try==5 and'social'or'mind'}end
end
zOo[65]=function(z)local o,k=z:byte(1),tonumber(z:match('%d+'))if o==118 and k then
local w=DN:get(k)if not w then return end
local e=z:sub(-1)=='b'return{t=w[1],x=w[e and 4 or 2],o=w[e and 5 or 3]}
elseif o==114 and k then
local t=Dn:get(k)return t and{t={'0uA','0uA'},x=t[1],o={t[2],t[3]}}end
return jT:get(z)end
zOo[66]=function()local p=a.st.scenes;local t=p and p[1];return t and t.a end
end
do
local a,aj,d,nb,ze=Sim.coldEnv[3873]()
zOo[67]=function()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
zOo[68]=function()local aZ=ze()local e={{'h',d(-4707)},{'t',d(-4708)}}
local fx={}for g in pairs(aZ.on)do fx[#fx+1]=g end
table.sort(fx)for B,g in ipairs(fx)do
local t=aZ.on[g]local v=aj.defs[t.id]local U,b0=pcall(nb,v and v.t,t.a)local D=v and v.o and v.o[t.i]local GL,aX=pcall(nb,D and D[1]or'',t.a)e[#e+1]={'b',U and b0 or t.id,function()aZ.on[g]=nil;aZ.no[g]=true end,nil}
e[#e+1]={'s',GL and aX or''}end
if#fx==0 then e[#e+1]={'t',d(-4709)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aZ.off and d(-4710)or d(-4711),function()aZ.off=not aZ.off or nil end}return e
end
end
do
local aT,fb,s8,wP=Sim.coldEnv[3854]()
zOo[70]=function(HY,l,g9)local function n(g,k)return l and fb(l,990+g,k)or aT.rollHero(k)end
local x=HY==2
local function eZ(g,c)return c[n(g,#c)]end
local fl=x and eZ(1,{6,7,8,9,10,14,15,16,7,14})or eZ(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local EF=wP[g9]and n(13,4)>1 and wP[g9]or x and eZ(10,{1,4,3,6,4})or eZ(10,{1,2,3,5,6,2})local IA=s8[g9]and n(14,5)<=(g9==24 and 4 or 2)and not(x and s8[g9]==4)and s8[g9]or n(11,3)==1 and(x and eZ(12,{2,9,6,3,9})or eZ(12,{2,3,4,5,2,12}))or 1
return table.concat({x and eZ(2,{1,2,4,5,7,8})or n(2,8),fl,n(3,3),x and eZ(4,{1,2,4,4,6,5})or eZ(4,{1,2,3,5,6,1}),x and eZ(5,{2,5,1,4,2})or n(5,6),x and eZ(6,{1,2,5,1,4})or n(6,6),x and eZ(7,{1,2,3,3,4,6})or eZ(7,{1,2,4,5,1,6}),x and 1 or n(8,2)==1 and 1 or n(9,9),EF,IA,n(15,7),n(16,2)==1 and 1 or n(17,6)},'.')
end
end
do
local ff=Sim.coldEnv[3878]()
zOo[77]=function(bn)return ff.case(bn)~=nil end
end
do
local G,a,b5,d,gM,hD,pZ,s,sf,vD,y,zZz=Sim.coldEnv[3891]()
zOo[78]=function(i)if not(i and i.t and a.st.towns[i.t])then return gM()end
local c=a.st.towns[i.t]local g,f=y.at(c,i.i)if not g then return gM()end
if b5.razing(c,i.i)then return{{'h',G(g.name)},{'t',a.F(d(-12673),c.rz[i.i][1])}}end
local ci=y.ownerOf(f)==2
local aB=ci and'hero'or'gov'local t3=not ci and y.condOf(f)>0 and(g.cat=='care'or g.id=='church'or g.id=='park')if zZz.ot1.key~=c.id*1000+i.i then zZz.ot1={key=c.id*1000+i.i,n=3}end
local o=hD(c)[zZz.ot1.n]local e={{'h',a.F(d(-12674),G(g.name))},
{'s',(ci and d(-12675)or d(-12676))
..(t3 and d(-12677)or'')},{'h',d(-12678)}}b5.crewRows(e,c,pZ(c,g),zZz.ot1.n,function(k)zZz.ot1.n=k end,aB)e[#e+1]={'r',d(-12665),a.F(d(-12679),vD(g,o))}
e[#e+1]={'b',a.F(d(-12680),a.money(b5.price(o,pZ(c,g),aB=='hero'))),function()s.back();sf(c,i.i,g,zZz.ot1.n)end}return e
end
end
do
local E,G,S,a,ab,ah,b8,c1,d,eN,f0,fK,gO,gg,rM,s,u4,wI,yw=Sim.coldEnv[3870]()
zOo[79]=function()local q,b,x=a.st,S(),ah()local e={{'h',d(-4022)},{'t',d(-4023)},{'gap',6}}if not b.dead then return e end
local p=gg()for B,j in ipairs(f0.heirs())do
local g=type(j)=='number'and x.kids[j]or nil
local bB=j=='far'and yw()or nil
local m3=g and c1(g).st or bB and bB.st or u4(p)local a5=g and eN(g)or bB and bB.age or p.age
local aa
if g then aa=gO(g)elseif bB then fK.f,fK.n=bB.f,bB.n;aa=b8(fK)else aa=ab.name(p)end
local D={1,2,3,4,5,6}
table.sort(D,function(h,H)if m3[h]==m3[H]then return h<H end return m3[h]>m3[H]end)if b.testament then
local a3,fL=a.Household.share(j)e[#e+1]={'r',d(-4024),a3..'/'..fL}end
local function vW(C)return G(E.STATS[C][1])end
e[#e+1]={'img',116,function(u,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()f0.continueAs(j)end)s.bold(h+12,m+7,aa..', '..a5,21)s.text(h+290,m+10,g and(g.f and d(-4025)or d(-4026))or bB and d(-4027)or p.f and d(-4014)or d(-4015),17)
s.text(h+12,m+35,g and(a5<7 and d(-3959)or rM(g))or bB and d(-4028)or d(-4029),17)s.text(h+12,m+58,vW(D[1])..' '..m3[D[1]]..' · '..vW(D[2])..' '..m3[D[2]]..' · '..d(-4030)..a.lower(vW(D[6]))..' '..m3[D[6]],16)
s.text(h+12,m+81,g and G(wI[g.ch])..((g.cash or 0)>0 and d(-4031)..a.money(g.cash)or'')or bB and d(-4032)or d(-4033),16)s.chevron(h+432,m+46)
end}end
return e
end
end
Sim.ov=zOo error('',0)
