local zOo={}
do
local E,_,a,bo,d,ro,w=Sim.coldEnv[6156]()
zOo[1]=function(c,b,j,g)local f=w.at(b,g.work)for C,y in ipairs(E.vacancies(b))do
if y.plot==g.work and not E.unfit(y.tier,b,y.plot)then
c.tried[E.vacancyKey(b,y)]=nil
return a.F(d(-740),a.T(f.name),a.Work.title(b,y.plot,y.tier))
end
end
return a.F(d(-741),a.T(f.name))end
zOo[2]=function(c,b,j,g)local aj=bo(c,b,j,g)if aj then return aj end
if g.lent>0 then return d(-743)end
if g.rel<60 then return d(-744)end
if g.work==0 then return d(-745)end
end
zOo[3]=function(c,b,j,g)a.pay({b.id,'folk'},'hero',200,'loan');g.lent,g.lentDay=200,a.st.day
return a.F(d(-746),_.name(g))end
zOo[4]=function(c,b,j,g)local aj=bo(c,b,j,g)if aj then return aj end
if g.lent==0 then return d(-748)end
if c.cash<g.lent then return d(-226)end
end
zOo[5]=function(c,b,j,g)a.pay('hero',{b.id,'folk'},g.lent,'loan');g.lent=0;ro(g,5)if a.Memory then a.Memory.remember(g,'paid');a.Self.deed('honest')end
return d(-749)
end
end
do
zOo[6]=function(n)local k=7;for j=1,#(n or'')do k=(k*31+n:byte(j))%99991 end;return k end
end
do
local a,s,zZz=Sim.coldEnv[6159]()
zOo[7]=function(bQ,au,eJ,aU,a3)zZz.l43=0;s.go('sum',{bQ,au,eJ,aU,a3})end
zOo[8]=function(f)if f=='back'then return s.back()end
local av=s.stack[#s.stack]if av and av[1]=='map'and a.Map and not a.Map.big then
local v=({left={-1,0},right={1,0},up={0,-1},down={0,1}})[f]if v then a.Map.move(v[1],v[2]);return true end
end
if s.pages>1 then
if f=='down'or f=='right'then s.page=s.page%s.pages+1
elseif f=='up'or f=='left'then s.page=(s.page-2)%s.pages+1 end
end
return true
end
end
do
local N,_,aV,ap,az,bh,di,eA,eT,ek,hp,i_,lC,lZ,ln,ma,my,xE=Sim.coldEnv[6162]()
zOo[9]=function()ek(0.12,0.18,0.6,0.36,15,10,'u',5);bh(0.84,0.36,15);bh(0.86,0.66,14);az({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});lC(0.08,0.1,0.94,0.92);return 34 end
zOo[10]=function()ma(0.3,0.62,0.8,8,0);ma(0.64,0.86,0.8,12,1);lZ(0.8);ek(0.12,0.14,0.34,0.46,13,8,'v',1);ek(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
zOo[11]=function()for f=2,0,-1 do eA(0.12+f*0.26,0.7,0.34+f*0.26,0.84,8+(f%2)*8,1+f%2,0)end
az({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});az({0.55,0.6,34,0.55,0.6,18})
ek(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
zOo[12]=function(n)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)>0 then bh(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
if n%2==0 then
local h,m=_(0.5,0.5,34);ap.path({h,m-13,h-2,m-11,h-2,m-8,h+2,m-8,h+2,m-11,h,m-13,h,m-8,h-4,m-5,h+6,m-9,h-4,m-5,h-2,m,h+2,m,h+3,m-7});eT(0.5,0.5,3,3,8,34)
else eT(0.5,0.5,4,1,8,44)end
eA(0.4,0.4,0.6,0.6,8,1,0);ap.disc(0.5,0.5,17);ap.disc(0.5,0.5,24)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)<=0 then bh(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
return 46
end
zOo[13]=function()local h,m=_(0.56,0.7,0)ap.path({h-20,m-12,h-22,m-20,h-18,m-19,h-13,m-12,h+12,m+3,h+16,m+7,h+10,m+7,h-18,m-9,h-20,m-12})
ap.path({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});ap.path({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3,h-6,m-2,h-15,m+8})ap.mark({h-22,m-20,h-18,m-19,h-13,m-12,h+16,m+7,h+10,m+7,h-18,m-9});ap.mark({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});ap.mark({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3})
az({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for f=0,4 do az({0.05+f*0.2,0.73,0,0.15+f*0.2,0.73,0})end
ek(0.14,0.1,0.42,0.34,10,10,'v',0);eT(0.78,0.26,3,3,0,22);return 30
end
zOo[14]=function(C,C,C,ct)if not ct then ap.smoke(0.74,0.6,38,9)end
eT(0.74,0.64,14,9,0,36);eT(0.3,0.72,14,9,0,34)eA(0.16,0.14,0.7,0.4,20,2,6);eT(0.84,0.2,3,2,0,54);return 56
end
zOo[15]=function()eT(0.48,0.48,11,13,26,40,'cone')az({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});eT(0.48,0.48,3,3,0,26)
ek(0.1,0.16,0.26,0.24,8,6,'u',1);bh(0.84,0.82,12);bh(0.14,0.82,13);return 68
end
zOo[16]=function()for C,o in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local h,m=_(o[1],o[2],5);ap.path({h-13,m,h+13,m,h,m-8,h,m+8});eT(o[1],o[2],15,15,0,5)end;ek(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
zOo[17]=function(n)for C,o in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local h,m=_(o[1],o[2],0);local l=o[3]local b={h-l,m,h-l*0.6,m-l*0.5,h-l*0.3,m-l*0.45,h,m-l*0.8,h+l*0.3,m-l*0.55,h+l*0.7,m-l*0.4,h+l,m,h-l,m}ap.path(b);for f=0,4 do local i=h-l*0.6+f*l*0.3;ap.path({i,m-2-f%3*2,i+4,m-4-f%2*2,i+3,m-1})end
ap.mark(b)end
return 18
end
zOo[18]=function(n)eA(0.18,0.22,0.82,0.54,60,9,7);bh(0.3,0.8,12);bh(0.7,0.82,13);ap.car(0.5,0.94,n%2==0);return 62 end
zOo[19]=function(n)eA(0.3,0.24,0.66,0.58,76,12,6,3);eA(0.16,0.18,0.86,0.76,9,1,8);az({0.48,0.4,76,0.48,0.4,92});ap.car(0.5,0.94,n%2==0);return 92 end
zOo[20]=function()for f=0,3 do local i=0.8+f*1.57;bh(0.5+0.36*math.cos(i),0.5+0.36*math.sin(i),12)end;ap.disc(0.5,0.5,9);ap.disc(0.5,0.5,19);return 24 end
zOo[21]=function(n)local c=n%3
if c==0 then my(0.1,0.1,0.9,0.9,9)elseif c==1 then local b={};for f=0,9 do local y=0.1+f*0.09;local i,e=0.1,0.9;if f%2==1 then i,e=e,i end;for C,r in ipairs({i,y,0,e,y,0})do b[#b+1]=r end end;az(b)else for f=0,2 do for p=0,2 do if(f+p)%2==0 then eT(0.22+f*0.28,0.22+p*0.28,4,4,0,3,'dome')end end end end
return 10
end
zOo[22]=function(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.7-f*0.22+(n+f)%3*0.1,0);ap.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end;return 2 end
zOo[23]=function(aC,y,l)
local h,m=_(aC,y,0)local b={h-l,m,h-l*0.6,m-l*0.5,h-l*0.3,m-l*0.45,h,m-l*0.8,h+l*0.3,m-l*0.55,h+l*0.7,m-l*0.4,h+l,m,h-l,m}ap.path(b);for f=0,4 do local i=h-l*0.6+f*l*0.3;ap.path({i,m-2-f%3*2,i+4,m-4-f%2*2,i+3,m-1})end
ap.mark(b)end
zOo[24]=function(n,C,C,C,y)if y==2 then eA(0.3,0.3,0.7,0.66,78,12,4);bh(0.84,0.8,12);bh(0.16,0.86,13);ap.car(0.5,0.95,n%2==0);return 80
elseif y==3 then eA(0.06,0.3,0.94,0.54,40,6,11);bh(0.3,0.8,12);bh(0.7,0.84,13);ap.car(0.5,0.95,true);return 42 end
eA(0.2,0.24,0.8,0.56,54,8,7);bh(0.84,0.8,12);bh(0.5,0.86,13);ap.car(0.5,0.95,n%2==0);return 56
end
zOo[25]=function(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.86-f*0.04,0);ap.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end
local h,m=_(0.7,0.66,0);ap.path({h-12,m-2,h+12,m-2,h+8,m+4,h-8,m+4,h-12,m-2,h,m-2,h,m-20,h+9,m-5,h,m-5})az({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});az({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
ek(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end
zOo[26]=function(n)xE(0.68,0.72,17);xE(0.3,0.8,12)az({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})az({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})ek(0.62,0.14,0.28,0.3,14,8,'v',1);ek(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end
zOo[27]=function(n)for f=0,3 do local h,m=_(0.2+f*0.2,0.92,0);ap.path({h-10,m,h-5,m-2,h,m,h+5,m-2,h+10,m})end
local h,m=_(0.6,0.78,0);ap.path({h-20,m-3,h+20,m-3,h+14,m+5,h-14,m+5,h-20,m-3});ap.path({h-6,m-3,h-6,m-11,h+8,m-11,h+8,m-3});ap.path({h+2,m-11,h+2,m-20,h+6,m-20,h+6,m-11})
az({0.06,0.66,0,0.94,0.66,0});for f=0,5 do az({0.1+f*0.16,0.66,0,0.1+f*0.16,0.66,-5})end
ek(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end
zOo[28]=function(t,k)local h,m=di.spot(k)local c=di.cache and di.cache.tall[k]or 20
t:polyline({h-hp+3,m,h,m-i_+3,h+hp-3,m})for p=0,3 do t:polyline({h-hp+1+p,m,h,m+i_-1-p,h+hp-1-p,m})end
local bF=N(ln+24,m-c-4)local g,b9={},false
for f=0,16 do
local r=f<=7 and f or aV((7.5*7.5-(f-9)*(f-9))^0.5+0.5)if f>7 then r=N(0,r)end
local i,e=h-r,h+r
if b9 then i,e=e,i end;b9=not b9
g[#g+1]=i;g[#g+1]=bF-f;g[#g+1]=e;g[#g+1]=bF-f
end
t:rect(h-9,bF-18,19,13,{fill=true,color=0});t:polyline(g);t:rect(h-2,bF-12,5,5,{fill=true,color=0})end
end
do
local O,V,aS,bY,bZ,pc,zZz=Sim.coldEnv[6163]()
zOo[29]=function(b6,ch,ba,a8,D8)b6,ch,ba,a8=aS(b6),aS(ch),aS(ba),aS(a8)local b7=D8 and 1 or 0
bY({b6,ch,ba,a8,ba+1,a8+b7,b6+1,ch+b7,b6,ch+1+b7,ba,a8+1+b7})end
zOo[30]=function(ao)local F,bi={aS(ao[1]),aS(ao[2])},3
for f=1,#ao-3,2 do
local b6,ch,b3,b7=ao[f],ao[f+1],ao[f+2]-ao[f],ao[f+3]-ao[f+1]local d_=(b3*b3+b7*b7)^0.5
while bi<d_ do
local i,e=b6+b3*bi/d_,ch+b7*bi/d_
local ep,cK=-b7*3/d_,b3*3/d_
local k=#F
F[k+1],F[k+2]=aS(i),aS(e)F[k+3],F[k+4]=aS(i+ep),aS(e+cK)F[k+5],F[k+6]=aS(i-ep),aS(e-cK)F[k+7],F[k+8]=aS(i),aS(e)if#F>(pc-4)*2 then bY(F);F={aS(i),aS(e)}end
bi=bi+6
end
bi=bi-d_
end
F[#F+1],F[#F+2]=aS(ao[#ao-1]),aS(ao[#ao])bY(F)end
zOo[31]=function(q)local dQ=(q.mapView or 0)&15
q.mapView=dQ~=0 and dQ or nil
for f=1,4 do O.on[f]=dQ&(1<<(f-1))==0 end
end
zOo[32]=function(k)if k then zZz.eQ1=k;zZz.mV4=nil end return zZz.eQ1 end
zOo[33]=function(aC,y)if O.big then return end
if math.abs(aC)>=math.abs(y)and math.abs(aC)<40 then aC=aC<0 and-80 or 80 end
O.move(-aS(aC/80),-aS(y/69))end
zOo[34]=function(b3,b7)local h,m=bZ.xy(O.center)O.center=bZ.idx(V(h+b3,2,bZ.w-3),V(m+b7,3,bZ.h-4))end
end
do
local E,O,a,af,d,s,w=Sim.coldEnv[6165]()
zOo[35]=function(b,bn)O.sel=b.cells[bn and w.wardOf(bn)or 1]O.center,O.big=O.sel,false
s.home('map')end
zOo[36]=function()
local c=a.st.hero
local v=c.dead
return{{'h',d(-989)},{'t',a.F(d(-990),v.age,a.T(E.CAUSE[v.cause]or E.CAUSE.ill),w.name(a.st.towns[v.town]))},
{'r',d(-975),a.T(af.edu[c.edu+1])},{'r',d(-991),tostring(c.shifts)},{'r',d(-992),a.money(c.cash+c.bank)},{'gap',10},{'b',d(-796),function()s.home('start')end}}
end
end
do
local E,U,dr,zj=Sim.coldEnv[6166]()
zOo[37]=function()
local g={sex=dr.dice(2),stats={2,2,2,2,2,2}}g.age=16+math.min(dr.dice(40),dr.dice(40))zj(g)for C=1,E.POINTS-12 do
local f=dr.dice(6)while g.stats[f]>=E.TOP do f=f%6+1 end
g.stats[f]=g.stats[f]+1
end
g.look=dr.random(g.sex)U.p=g
return g
end
end
do
local CS,DW,E,G,J,L,N,Q,V,W,a,aA,aO,ad,af,bw,cF,cp,cv,d,d9,eu,f6,fI,g,jO,jP,ju,lS,mT,pY,te,uk,vB,vJ,w,y6,zP,zZz=Sim.coldEnv[6168]()
zOo[38]=function(an,a5)local a4,aL=a.Self.apply(an,{town=a.st.towns[a5 or W().town],unit=Q,from='world',to='world',pay='story'})if not a4 then a.note(aL);return false end
return true
end
zOo[39]=function(a5,z,al,bw)return d9({civicWork=z,price=al and al*Q,fame=bw,mark='generous'},a5)
end
zOo[40]=function(C,f)local c=W()if f=='cash'then return c.cash//Q
elseif f=='debt'then return(c.debt or 0)//Q
elseif f=='stress'then return 100-c.mood
elseif f=='weeksExp'then return c.shifts//6
elseif f=='home'or f=='startCid'then return c.born or c.town
elseif f=='edu'then return c.edu+1
elseif f=='rations'then return c.stock//2
elseif vB[f]then return c[f]end
end
zOo[41]=function(C,f,y)local c=W()if f=='cash'then
d9({cash=y-c.cash//Q})elseif f=='debt'then c.debt=y>0 and y*Q or nil
elseif f=='stress'then d9({mood=100-y-c.mood})elseif f=='energy'or f=='mood'then d9({[f]=y-c[f]})elseif f=='health'then d9({health=y-c.health})elseif f=='home'then c.born=y
elseif f=='edu'then c.edu=V(N(c.edu,y-1),0,3)elseif f=='rations'then d9({stock=y*2-c.stock})elseif f=='hasRec'then d9({rec=y})elseif f=='tent'and y then d9({itemId=7})elseif f=='bagType'and y>0 then a.Things.pack(y)elseif f=='meds'then for C=1,y do d9({itemId=2})end
elseif f=='housing'then if y=='none'then cv.homeless(c)end
elseif f=='noKin'then c.noKin=y;if y then cv.alone(c)end
elseif vB[f]then c[f]=y
else error('unknown story effect: '..f)end
end
zOo[42]=function(c)for j=#c.pp,1,-1 do if c.pp[j].kin then table.remove(c.pp,j)end end
if c.home and c.home.kin then c.home=nil end
end
zOo[43]=function(c)if c.home and not c.home.own then c.home=nil end end
zOo[44]=function(C,k)local c=W()if c.cash<k*Q then a.note(a.F(d(-256),a.money(k*Q)));return false end
d9({cash=-k})return true
end
zOo[45]=function(a5,a2)local c,b=W(),a.st.towns[a5]local ar
for j=1,#b.plots do
local f,p=w.at(b,j)if f and f.cap>0 and f.cap<=8 and w.isOpen(b,j)and w.ownerOf(p)==0 then ar=j;break end
end
if not ar then ar=w.build(b,af.by.house,true,2)end
if not ar then return end
local p=b.plots[ar]a.st.outside=a.st.outside+w.numOf(p)b.plots[ar]=w.setCond((p&~(255<<8))|2<<16,a2)w.touch(b)c.home={town=a5,plot=ar,own=true}end
zOo[46]=function(a5)local c=W()local ac=c.home
if ac and ac.own and ac.town==a5 then return{cond=w.condOf(a.st.towns[a5].plots[ac.plot])}end
end
zOo[47]=function(n)if n.id=='rebuild'then return n.localSh or 0 end
return math.max(0,W().shifts-(n.wk or 0))end
zOo[48]=function(aN)local n=a.st.story
if n and n.id=='rebuild'and n.ch==1 and not n.pend and n.home==aN then n.localSh=(n.localSh or 0)+1 end
end
zOo[49]=function()local n=a.st.story
if n and n.id=='exile'and n.ch==1 and not n.pend then
n.wk=W().shifts
a.news({'0GX','0GX'},0)end
end
zOo[50]=function()return((W().debt or 0)+Q-1)//Q end
zOo[51]=function(a5)local b,ac=a.st.towns[a5],W().home
local tm=0
for j,g in ipairs(b.plots)do
if w.isOpen(b,j)and w.ownerOf(g)~=2 and not(ac and ac.plot==j)then
local f=w.at(b,j)if f.cap>0 then tm=tm+1 end
if f.id=='clinic'or f.id=='hospital'or f.cap>0 and tm%2==0 then
w.close(b,j,'disaster')b.plots[j]=w.setCond(b.plots[j],0)end
end
end
b.projects={untilDay=a.st.day+5*336}w.touch(b)end
zOo[52]=function(a5,lQ,yU)local bI,aJ,f,p4={[a5]=true},{a5},1,{}while aJ[f]do
local i=aJ[f];f=f+1
for C,l in ipairs(J.roadsOf(i))do
local e=l[1]==i and l[2]or l[1]if not bI[e]then
bI[e]=true;aJ[#aJ+1]=e
local b=a.st.towns[e]if not yU or yU(b)then p4[#p4+1]=e end
end
end
end
return p4[L(lQ,#p4)]or aJ[L(lQ+1,#aJ)]or a5
end
zOo[53]=function(du,dz,k7,a5,GJ)
local c=W()local ea=du:find('Анна')or du:find('Вера')or du:find('сестра')or du:find('Марта')or du:find('тётя')or false
local p={name={du,dz},role=k7,f=ea and true or false,n=1,s=1,age=30+a.hash(#du,a5)%30,town=a5,rel=GJ,met=a.st.day,lent=0,home=0,work=0}
return a.People.add(p,true)end
zOo[54]=function(a5,p)local c,b=W(),a.st.towns[a5]c.noKin=nil;c.born=a5
p.f,p.kin=true,3
for j=1,#b.plots do
local f=w.at(b,j)if f and f.cap>0 and w.isOpen(b,j)then p.home=j;c.home={town=a5,plot=j,kin=true};break end
end
end
zOo[55]=function()local c=W()return c.home and c.home.rent and c.home.town==c.town
end
zOo[56]=function()local D={};for z,b in ipairs(a.st.towns)do D[#D+1]={z,w.pop(b)}end;table.sort(D,function(i,e)return i[2]<e[2]end);return D end
zOo[57]=function()local D=y6()for C,i in ipairs(D)do
local b=a.st.towns[i[1]]if i[2]>0 and not w.has(b,'heal1')and#E.vacancies(b)==0 then return b.id end
end
return D[1][1]end
zOo[58]=function()local D=y6();return D[#D//3+a.rnd(N(1,#D//5))][1]end
zOo[59]=function()local ar=1
for C,b in ipairs(a.st.towns)do if w.scan(b).prod>w.scan(a.st.towns[ar]).prod then ar=b.id end end
return ar
end
zOo[60]=function(g)g.cash,g.rations,g.edu=6,4,1
f6(14)end
zOo[61]=function(g,a5)g.cash,g.rations,g.noKin=16,3,true
te(a5,2)CS(a5)f6(8)end
zOo[62]=function(g)g.cash=110;d9({body={'legs',1},itemId=15});g.stats[6]=L(10,g.stats[6]+1)end
zOo[63]=function(g)g.cash=95;g.traits.scar=true;g.stats[2]=L(10,g.stats[2]+1)end
zOo[64]=function(g)g.cash=58;d9({body={'lungs',1}});g.meds=2;g.health=78 end
zOo[65]=function(g,a5)g.cash=40;d9({body={'ears',2}});f6(26)eu('Мастер Аким','Master Akim',d(-1072),a5,48)end
zOo[66]=function(g,a5)g.cash,g.traits.record,g.noKin,g.housing=11,true,true,'none'
g.stats[1]=L(10,g.stats[1]+1);g.tent=true;g.rations=3
eu('Гриша Сиплый','Hoarse Gregory',d(-1077),a5,40)end
zOo[67]=function(g,a5)g.cash,g.noKin=20,true
te(a5,1)end
zOo[68]=function(g)g.cash,g.traits.foreign,g.noKin,g.housing=9,true,true,'none'
g.tent,g.rations=true,4;g.stats[2]=L(10,g.stats[2]+1)end
zOo[69]=function(g)g.cash,g.noKin,g.housing=19,true,'none'end
zOo[70]=function(g,a5)g.cash,g.bagType,g.rations,g.stress,g.health=22,3,5,38,80
g.stats[1],g.stats[2]=L(10,g.stats[1]+1),L(10,g.stats[2]+1);g.tent=true;g.traits.shell=true
end
zOo[71]=function(g,a5)g.cash,g.noKin,g.housing,g.bagType=46,true,'none',2
f6(16);f6(8)eu('Боцман Рябой','Pockmarked Boatswain',d(-1088),a5,42)end
zOo[72]=function(g)g.cash,g.noKin,g.outcast,g.edu=14,true,true,N(3,g.edu or 1);g.housing='none';g.stats[5]=L(10,g.stats[5]+1);d9({itemId=4})end
zOo[73]=function(g)g.cash,g.rations=12,1;g.stats[6]=L(10,g.stats[6]+2);g.mood=60;f6(18)end
zOo[74]=function(g)g.cash,g.traits.foreign,g.traits.record,g.noKin,g.housing=30,true,true,true,'none'g.edu=N(3,g.edu or 1);f6(20);g.rations=3
end
zOo[75]=function(g,a5)g.cash,g.rations,g.noKin=18,6,true
f6(24)te(a5,5)
g.debt=140
end
zOo[76]=function()return{t={'0HL','0HL'},{x={'0HM',
'0HM'},o={{{'0HN','0HN'}}},aim={'0HO','0HO'},
start=function(n,a5)n.cid=ju(a5,2)end,done=function(g,n)return ad(n.cid)end},{x={'0HP','0HP'},
o={{mark='greedy',{'0HQ','0HQ'},function(g)g.cash=g.cash+30 end},{mark='generous',{'0HR','0HR'},function(g,n)eu('Савва','Savva',d(-1116),n.cid,62);g.hasRec=true;cF(g,10);n.n=1 end},
{{'0HT','0HT'},function(g,n)eu('Савва','Savva',d(-1116),n.cid,45);f6(10);f6(6);n.n=2 end}},aim={'0HU','0HU'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0HV','0HV'},
o={{{'0HW','0HW'},function(g,n)g.cash=g.cash+(n.n==1 and 70 or n.n==2 and 45 or 12);cF(g,15)end}}}}end
zOo[77]=function()return{t={'0HX','0HX'},{x={'0HY',
'0HY'},o=jO,aim={'0HZ','0HZ'},
start=function(n,a5)n.home=a5;n.cid=ju(a5,1,function(b)return w.pop(b)>=400 end)end,done=function(g)return g.cash>=25 end},{x={'0Ha',
'0Ha'},o={{{'0Hb','0Hb'},function(g,n)if not mT(n.home,'well',20,20)then return false end
g.energy=N(5,g.energy-20);n.n=1;cF(g,10)aO(d(-1126),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0Hd','0Hd'}}},aim={'0He','0He'},done=function(g,n)return ad(n.cid)end},
{x={'0Hf','0Hf'},
o=jO,aim={'0Hg','0Hg'},weeks=4,done=function(g,n)return uk()and fI(g,n,4)end},{x={'0Hh',
'0Hh'},o={{{'0Hi','0Hi'},function(g,n)eu('Земляк Тихон','Tikhon from home',d(-1133),n.cid,58);cF(g,12)end},
{{'0Hk','0Hk'},function(g,n)if not aA(g,15)then return false end;bw(n.home,15);cF(g,18)end}}}}end
zOo[78]=function()return{t={'0Hl','0Hl'},{x={'0Hm',
'0Hm'},o={{mark='kind',{'0Hn','0Hn'},function(g,n)g.energy=N(5,g.energy-25);bw(n.home,8)end}},
start=function(n,a5)n.home=a5;n.cid=a5 end,aim={'0Ho','0Ho'},weeks=3,done=function(g,n)local c=lS(n.home);return ad(n.home)and fI(g,n,3)or(c and c.cond>=4)end},
{x={'0Hp','0Hp'},
o={{{'0Hq','0Hq'},function(g,n)if not mT(n.home,'water',15,15)then return false end end},{{'0Hr','0Hr'},function(g,n)if not mT(n.home,'clinic',15,15)then return false end end},
{{'0Hs','0Hs'},function(g,n)if not mT(n.home,'patrol',5,12)then return false end;g.stress=V(g.stress+8,0,100)end}},aim={'0Ht','0Ht'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ad(n.home)end},
{x={'0Hu','0Hu'},
o={{{'0Hv','0Hv'},function(g,n)bw(n.home,35);g.hasRec=true end},{{'0Hw','0Hw'},function(g)cF(g,20)end}}}}end
zOo[79]=function()return{t={'0Hx','0Hx'},
{x={'0Hy','0Hy'},
o={{{'0Hz','0Hz'}}},aim={'0HO','0HO'},start=function(n,a5)n.cid=ju(a5,1,function(b)return w.count(b,'workshop')>0 end)end,done=function(g,n)return ad(n.cid)end},{x={'0H+',
'0H+'},o={{{'0H-','0H-'},function(g)f6(14);f6(10)end},
{{'0I0','0I0'},function(g)if not aA(g,10)then return false end
local c4,c=a.BodyParts,W()local z=c4.get(c,'legs')>=1 and 15 or c4.get(c,'ears')>=1 and 16 or c4.get(c,'lungs')>=1 and 17 or 4
d9({itemId=z})a.news({'0I1','0I1'},0,a.Things.name(z))
end},{{'0I2','0I2'},function(g,n)eu('Вера из артели','Vera of the workshop',d(-1155),n.cid,64);g.hasRec=true;cF(g,10)end}},aim={'0I4','0I4'},weeks=12,done=function(g,n)return fI(g,n,12)end},
{x={'0I5','0I5'},
o={{{'0I6','0I6'},function(g)local o=W().town;eu('Ученик Мишка','Misha the pupil',d(-1159),o,60);bw(o,12);cF(g,20)end},{{'0I8','0I8'},function(g)cF(g,10)end}}}}end
zOo[80]=function()return{t={'0I9','0I9'},{x={'0IA','0IA'},
o=jO,aim={'0IB','0IB'},start=function(n,a5)n.cid=a5 end,done=function()return pY()<=90 end},{x={'0IC',
'0IC'},o={{mark='crook',{'0ID','0ID'},function(g,n)
g.debt=0
if a.rnd(100)<=40 then d9({case={'carry',70,14,3}},n.cid);a.note(d(-1166))else a.note(d(-1167))end
end},{{'0IG','0IG'},function(g)cF(g,5);g.hasRec=true end}},aim={'0IH','0IH'},done=function()return pY()<=0 end},{x={'0II',
'0II'},o={{{'0IJ','0IJ'},function(g,n)cF(g,30);eu('Лазарь','Lazar',d(-1172),n.cid,60)end}}}}end
zOo[81]=function()return{t={'0IL','0IL'},{x={'0IM','0IM'},
o={{{'0IN','0IN'}},{{'0IO','0IO'},function(g,n)n.n=1;g.stress=V(g.stress+8,0,100)end}},start=function(n,a5)n.cid=ju(a5,2)end,aim={'0HO','0HO'},done=function(g,n)return ad(n.cid)end},
{x={'0IP','0IP'},
o={{mark='honest',{'0IQ','0IQ'},function(g,n)eu('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1179),n.cid,58);cF(g,12);n.n=2 end},{{'0IS','0IS'},function(g,n)eu('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1179),n.cid,48);g.stress=V(g.stress+6,0,100)end},
{{'0IT','0IT'},function(g,n)if not aA(g,15)then return false end;eu('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1179),n.cid,52);cF(g,6)end}},aim={'0IU','0IU'},weeks=8,done=function(g,n)return fI(g,n,8)end},
{x={'0IV','0IV'},
o={{{'0IW','0IW'},function(g)g.traits.shell=nil;cF(g,25)end},{{'0IX','0IX'},function(g)if not aA(g,8)then return false end;g.traits.shell=nil;cF(g,22);g.hasRec=true end}}}}end
zOo[82]=function()return{t={'0IY','0IY'},{x={'0IZ','0IZ'},
o=jO,start=function(n,a5)n.cid=ju(a5,2)end,aim={'0Ia','0Ia'},weeks=4,done=function(g,n)return uk()and fI(g,n,4)end},{x={'0Ib',
'0Ib'},o={{{'0Ic','0Ic'}},{{'0Id','0Id'},function(g)g.stress=V(g.stress+5,0,100)end}},aim={'0HO','0HO'},done=function(g,n)return ad(n.cid)end},
{x={'0Ie','0Ie'},
o={{{'0If','0If'},function(g)g.cash=g.cash+65;cF(g,10)end},{{'0Ig','0Ig'},function(g,n)eu('Боцман Рябой','Pockmarked Boatswain',d(-1195),n.cid,72);bw(n.cid,25);g.cash=g.cash+20;cF(g,20)end}}}}end
zOo[83]=function()return{t={'0Ii','0Ii'},{x={'0Ij',
'0Ij'},o=jO,start=function(n,a5)n.cid=a5 end,aim={'0Ik','0Ik'},weeks=10,done=function(g,n)return fI(g,n,10)end},
{x={'0Il','0Il'},
o={{{'0Im','0Im'},function(g,n)n.n=1;cF(g,6)end},{{'08J','08J'},function(g,n)n.n=2 end},{{'0In','0In'},function(g,n)n.n=3;g.stress=V(g.stress+10,0,100)end}},aim={'0Io','0Io'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0Ip','0Ip'},
o={{{'0Iq','0Iq'},function(g)g.cash=g.cash+150;cF(g,10)end},{{'0Ir','0Ir'},function(g,n)if not mT(n.cid,'gift',nil,35)then return false end;g.hasRec=true;cF(g,22)end}}}}end
zOo[84]=function()return{t={'0Is','0Is'},{x={'0It','0It'},
o={{{'0Iu','0Iu'}}},start=function(n,a5)n.cid=ju(a5,2,function(b)return w.pop(b)>=400 end)end,aim={'0HO','0HO'},done=function(g,n)return ad(n.cid)end},{x={'0Iv',
'0Iv'},o={{{'0Iw','0Iw'},function(g,n)g.cash=g.cash+28;g.energy=N(5,g.energy-20);bw(n.cid,8);n.n=1 end},
{{'0Ix','0Ix'},function(g,n)f6(15);g.hasRec=true;n.n=2;cF(g,8)end},{{'0Iy','0Iy'},function(g,n)if not aA(g,30)then return false end;n.n=3;cF(g,18)end}},aim={'0Iz','0Iz'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},
{x={'0I+','0I+'},
o={{{'0I-','0I-'},function(g)g.cash=g.cash+120;bw(W().town,20);cF(g,10)end},{{'0J0','0J0'},function(g)bw(W().town,35);cF(g,28)end}}}}end
zOo[85]=function()return{t={'0J1','0J1'},
{x={'0J2','0J2'},
o={{{'0J3','0J3'}},{{'0J4','0J4'},function(g)cF(g,6)end}},start=function(n,a5)n.cid=a5 end,aim={'0J5','0J5'},weeks=12,done=function(g,n)return fI(g,n,12)and not(a.st.law and a.st.law.cs[1])end},
{x={'0J6','0J6'},
o={{mark='honest',{'0J7','0J7'},function(g,n)n.n=1;bw(n.cid,25);g.traits.record=nil;f6(8)end},{{'0J8','0J8'},function(g,n)n.n=2;g.traits.record=nil;g.cash=g.cash+25;g.mood=N(0,g.mood-25)end},
{{'0J9','0J9'},function(g,n)n.n=3;g.stress=V(g.stress+8,0,100)end}},aim={'0JA','0JA'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ad(n.cid)end},{x={'0JB',
'0JB'},o={{{'0JC','0JC'},function(g,n)g.traits.foreign,g.traits.record=nil,nil;g.home=n.cid;eu('Пристав Ганс','Officer Hans',d(-1229),n.cid,60);cF(g,22)end},
{{'0JE','0JE'},function(g)g.traits.record=nil;g.cash=g.cash+40;cF(g,10)end}}}}end
zOo[86]=function()return{t={'0JF','0JF'},{x={'0JG',
'0JG'},o=jO,start=function(n,a5)n.home=a5;n.cid=ju(a5,1,function(b)return w.pop(b)>=400 end)end,
aim={'0JH','0JH'},done=function()return pY()<=70 end},{x={'0JI',
'0JI'},o={{{'0JJ','0JJ'},function(g,n)g.cash=g.cash+60;n.n=1;bw(n.home,-8)end},
{{'0JK','0JK'},function(g,n)n.n=2;g.energy=N(5,g.energy-15);bw(n.home,20);g.cash=g.cash+25 end},{mark='greedy',{'0JL','0JL'},function(g,n)n.n=3;cF(g,6)end}},aim={'0IH','0IH'},done=function()return pY()<=0 end},
{x={'0JM','0JM'},
o={{{'0JN','0JN'},function(g,n)eu('Сашка с межи','Sasha from next door',d(-1159),n.home,60);f6(10);cF(g,22)end},{{'0JO','0JO'},function(g,n)if not mT(n.home,'coop',nil,30)then return false end;g.hasRec=true end}}}}end
zOo[87]=function()return{t={'0JP','0JP'},{x={'0JQ',
'0JQ'},o={{{'0JR','0JR'},function(g)cF(g,8)end},{{'0JS','0JS'},function(g,n)n.n=1 end}},
start=function(n,a5)n.cid=a5 end,aim={'0JT','0JT'},weeks=10,done=function(g,n)return fI(g,n,10)end},{x={'0JU',
'0JU'},o={{{'0JV','0JV'},function(g)g.cash=g.cash+22 end},{{'0JW','0JW'},function(g)cF(g,16);g.hasRec=true end}},
aim={'0JX','0JX'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},{x={'0JY',
'0JY'},o={{{'0JZ','0JZ'},function(g,n)bw(n.cid,12);cF(g,25)end},{{'0Ja','0Ja'},function(g)cF(g,14);f6(6)end},{{'0Jb','0Jb'},function(g)cF(g,18)end}}}}end
zOo[88]=function()return{t={'0Jc','0Jc'},{x={'0Jd','0Jd'},
o={{{'0Je','0Je'}}},start=function(n,a5)n.cid=a5 end,aim={'0Jf','0Jf'},weeks=4,done=function(g,n)return fI(g,n,4)end},{x={'0Jg',
'0Jg'},o={{mark='crook',{'0Jh','0Jh'},function(g,n)g.cash=g.cash+30;n.n=1
if a.rnd(100)<=40 then d9({case={'keep',60,21,3}},n.cid);a.note(d(-1260))end
end},{mark='greedy',{'0JL','0JL'},function(g)g.stress=V(g.stress+10,0,100)end},{mark='kind',{'0Jj','0Jj'},function(g,n)local o=eu('Гриша Сиплый','Hoarse Gregory',d(-1262),n.cid,70);o.role=d(-1262);g.energy=N(5,g.energy-15);n.n=2 end}},
aim={'0Jl','0Jl'},done=function(g)return(g.weeksExp or 0)>=26 end},{x={'0Jm',
'0Jm'},o={{{'0Jn','0Jn'},function(g,n)g.traits.record=nil;cF(g,n.n==2 and 30 or 20);g.hasRec=true end}}}}end
zOo[89]=function()return{t={'0Jo','0Jo'},{x={'0Jp','0Jp'},
o=jO,start=function(n,a5)n.home=a5;n.cid=a5 end,aim={'0Jq','0Jq'},done=function(g,n)local c=lS(n.home);return not c or c.cond>=4 end},{x={'0Jr',
'0Jr'},o={{{'0Js','0Js'},function(g)g.cash=g.cash+35 end},
{{'0Jt','0Jt'},function(g,n)n.n=1;cF(g,8)end}},aim={'0Ju','0Ju'},done=function(g,n)local c=lS(n.home);return not c or c.cond>=8 end},{x={'0Jv',
'0Jv'},o={{{'0Jw','0Jw'},function(g,n)cF(g,25);if n.n==1 then eu('Господин Н.','Mr N.',d(-1275),n.home,75);g.cash=g.cash+60 else eu('Господин Н.','Mr N.',d(-1275),n.home,45)end end}}}}end
zOo[90]=function()return{t={'0Jy','0Jy'},{x={'0Jz','0Jz'},
o=jO,start=function(n,a5)n.cid=a5 end,aim={'0J+','0J+'},done=function(g)return uk()and W().job~=nil end},{x={'0J-',
'0J-'},o={{{'0K0','0K0'},function(g,n)if not aA(g,10)then return false end;eu('Мария с рынка','Maria from the market',d(-1281),n.cid,66);cF(g,12)end},
{{'0K2','0K2'},function(g,n)eu('Мария с рынка','Maria from the market',d(-1281),n.cid,35)end},{{'0K3','0K3'},function(g)g.mood=N(0,g.mood-10)end}},aim={'0K4','0K4'},done=function(g)return(g.weeksExp or 0)>=26 end},
{x={'0K5','0K5'},
o={{{'0K6','0K6'},function(g)g.traits.foreign=nil;cF(g,25)end}}}}end
zOo[91]=function()return{t={'0K7','0K7'},{x={'0K8',
'0K8'},o=jO,start=function(n,a5)n.cid=ju(a5,2);n.cid2=ju(n.cid,3)end,aim={'0K9','0K9'},done=function(g,n)return ad(n.cid)end},
{x={'0KA','0KA'},o={{{'0KB','0KB'},function(g,n)if not aA(g,10)then return false end;n.cid=n.cid2 end},
{{'0KC','0KC'},function(g,n)g.energy=N(5,g.energy-35);f6(4);n.cid=n.cid2 end},{{'0KD','0KD'},function(g,n)n.cid=n.cid2
if(g.stats[5]or 5)<6 then g.stress=V(g.stress+12,0,100);a.note(d(-1294))end
end}},aim={'0KF','0KF'},done=function(g,n)return ad(n.cid)end},{x={'0KG',
'0KG'},o={{{'0KH','0KH'},function(g,n)local F5=eu('Сестра Нина','Sister Nina',d(-1298),n.cid,90);cF(g,35)
DW(n.cid,F5)a.note(d(-1299))end},{{'0KK','0KK'},function(g,n)eu('Сестра Нина','Sister Nina',d(-1298),n.cid,85);cF(g,25);g.cash=g.cash+25 end}}}}end
zOo[92]=function(z)if z~=zZz.v01 then
zZz.v01,zZz.v10=z,vJ[z]and vJ[z]()end
return zZz.v10
end
zOo[93]=function(y)local n=a.st.story or{}local b=a.st.towns[n.cid or 0]local F=G(y):gsub('{c}',b and w.name(b)or'?'):gsub('{n}',tostring(n.n or''))F=F:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')return cp(F)end
zOo[94]=function(z,a5)local el=zP(z)if not el then a.st.story=nil;return end
local n={id=z,ch=1,day=a.st.day,wk=0,pend=true}
a.st.story=n
if el[1].start then el[1].start(n,a5)end
end
zOo[95]=function(f)local n,o=a.st.story,cv.chapter()if not n or not n.pend or not o then return end
local D=o.o[f]if not D then return false end
if D[2]and D[2](g,n)==false then return false end
a.Self.touch()n.pend=false
n.day,n.wk,n.localSh,n.localDays=a.st.day,W().shifts,0,0
if D.mark then a.Self.deed(D.mark)end
a.news({'{1}: {2}.','{1}: {2}.'},0,cv.def().t,D[1])if not o.done then
n.ended=true
a.news({'0KL','0KL'},0,cv.def().t)end
return true
end
zOo[96]=function(j)local D=jP[j]or jP[1]if D.pick then return D.pick()end
return 1+a.rnd(#a.st.towns-1)end
zOo[97]=function(j,aw)local D=jP[j]or jP[1]local a5=cv.pickTown(j)local c=E.new(a5,aw)c.origin,c.born=j,a5
if D.foreign then
c.born=ju(a5,99)local bo=J.natOf(a.st.towns[a5])for z,b in ipairs(a.st.towns)do if J.natOf(b)~=bo then c.born=z;break end end
end
if D.go then
if c.cash%Q>0 then a.pay('hero','world',c.cash%Q,'story')end
D.go(g,a5)end
a.Self.touch()cv.start(D.story,a5)a.news({'0KZ','0KZ'},0,D.t,w.pair(a.st.towns[a5]))return c
end
zOo[98]=function()
local c=W()local K=L(c.debt or 0,c.cash,10*Q)if K<=0 then return a.note(d(-1316))end
a.pay('hero','world',K,'debt')c.debt=c.debt-K
if c.debt<=0 then c.debt=nil;a.news({'0Kb','0Kb'},0)end
end
end
do
local L,Q,a,bV,dA,dF,h3,h6,jy,q_,rP,rQ,ud,w=Sim.coldEnv[6169]()
zOo[99]=function(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
zOo[100]=function(l,cy)local k=0
for x=1,#l do local C,o=l[x]:gsub(cy,'');k=k+o end
return k
end
zOo[101]=function(Z)local k=0;for x=1,#Z.r do for o=1,#Z.r[x]do k=k+ud(Z,x,o)-1 end end;return k end
zOo[102]=function(b,j)local ac=a.st.hero.home;return ac~=nil and ac.own==true and ac.town==b.id and ac.plot==j end
zOo[103]=function(b,j)local Z=dA(b,j)if not Z then
local f,g=w.at(b,j)Z=jy(b,j)if a.st.plans then a.st.plans[h3(b,j)]=nil end
local f1=f.cap==0 and a.Biz and a.Biz.cells(b,j)or''for o in f1:gmatch('.')do
local av=Z.r[#Z.r]if#av<rQ and(#Z.r==1 or#av<#Z.r[#Z.r-1])then Z.r[#Z.r]=av..o
elseif#Z.r<rP then Z.r[#Z.r+1]=o end
end
if f.cap<=8 and w.numOf(g)>0 and not h6(b,j)then Z.m,Z.q=1,L(f.cap,w.numOf(g))end
a.st.houses=a.st.houses or{}a.st.houses[h3(b,j)]=Z
end
Z.own=w.ownerOf(b.plots[j])==2 or nil
return Z
end
zOo[104]=function(b,j,k)local g=b.plots[j]local ax=w.numOf(g)if k==ax then return end
a.st.outside=a.st.outside+ax-k
b.plots[j]=g&~(255<<8)|k<<8
w.touch(b)end
zOo[105]=function(b,j,Z,cA,f)if f.cap>8 then return nil end
if w.condOf(b.plots[j])<3 then return 0 end
if Z.m==1 and not cA then return L(f.cap,Z.q or 3)end
return L(f.cap-(cA and 1 or 0),bV(Z.r,'r')+4*bV(Z.r,'d'))end
zOo[106]=function(b,j,Z,g3)if not w.isOpen(b,j)then return end
local f,g=w.at(b,j)local r=dF(b,j,Z,h6(b,j),f)if not r then return end
local k=w.numOf(g)if k>r or g3 and k<r then q_(b,j,r)end
end
end
Sim.ov=zOo error('',0)
