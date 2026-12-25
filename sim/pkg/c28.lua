local zOo={}
do
local E,J,M,S,a,a9,ae,ah,aj,d,dE,eA,fH,fS,ms,pZ,rp,s,y,z0,zv=Sim.coldEnv[7206]()
zOo[1]=function(i,gC)local l=i.s=='death'and d(-7946)
or i.s=='life'and d(-7947)or d(-7948)..eA(i.s)..d(-7949)
return gC and l..d(-7950)or l
end
zOo[2]=function()local C=S().jail;return ah(d(-7952),C and ms(C.ch)or'')end
zOo[3]=function()local b=S()if b.food<85 then b.food=85 end
if b.clean<50 then b.clean=50 end
if b.ill and b.ill.sev==2 then b.ill.sev,b.ill.len=1,b.ill.days+5 end
E.night('jail')end
zOo[4]=function(k)local b=S()local function tX()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e)end
for B=1,M(k,14)do
if not b.jail or b.dead or aj.waiting()>0 then k=0 break end
zv()k=k-1
end
s.busy,s.busyGo=nil,nil
if b.dead then a.forget();ae('dead')elseif k>0 and b.jail and aj.waiting()==0 and ctx and ctx.after and pcall(ctx.after,ctx,30,tX)then s.busy,s.busyGo=d(-7956),tX
else a.save()end
s.redraw()end
tX()end
zOo[5]=function(e,l)e[#e+1]={'img',30,function(B,h,m)s.bold(h,m+4,l,20)end}end
zOo[6]=function(e,aD,bh)local q,b=a.st,S()local ev,fa,ap=pZ(aD)local v=aD.due-q.day
local function ad(w)e[#e+1]=w end
ad({'gap',8})ad({'note',d(-7965)..ms(aD.ch)..' · '..J.natName(aD.nat)})ad({'r',d(-7966),(ev>=fa and eA(fa)or eA(ev)..' — '..eA(fa))..(fa<=30 and d(-7967)..a.money(aD.fine)or'')})
ad({'r',d(-58),y.name(q.towns[aD.court])})ad({'t',(ap=='death'and d(-7968)or ap=='life'and d(-7969)or d(-7970))..' · '
..(aD.absent and d(-7971)or not bh and d(-7972)or v>0 and d(-7973)..v..d(-1558)or d(-7974))})
if not aD.lawyer then
for gp=1,2 do
local k=fH(aD.days,35,25,gp==2)ad({'b',gp==2 and d(-7975)or d(-7976),function()a.pay('hero',{aD.court,'biz'},k,'lawyer')aD.lawyer=gp
end,a.money(k),b.cash<k and d(-7977)..a.money(k)..'.'or nil})
end
else ad({'t',aD.lawyer==2 and d(-7978)or d(-7979)})end
if not aD.speech then
ad({'b',d(-7980),function()
q.min,b.energy=q.min+120,b.energy-10
fS('plead',{id='own_case',lv=aD.days>1500 and 3 or aD.days>120 and 2 or 1,q=5,q2=4,plus=dE().lore//10},function(bG)aD.speech=bG>=85 and 26 or bG>=60 and 16 or bG>=35 and 6 or-6
a.note(aD.speech<0 and d(-7981)or d(-7982))
end)end,nil,b.energy<20 and d(-7983)or q.min+120>a.DAY and d(-466)or nil})end
ad({'s',d(-7984)..a9(z0(aD))..(aD.lawyer and d(-7985)or'')..((aD.speech or 0)>0 and d(-7986)or'')
..(rp(aD.town)>=10 and d(-7987)or'')..(dE().lore>=50 and d(-7988)or'')..(dE().terms>0 and d(-7989)or'')})end
end
do
local E,E0,Fz,H8,Ix,J,M,P,V,a,ac,ag,bg,bj,c4,ca,ci,d,hr,id,jD,nP,y=Sim.coldEnv[7207]()
zOo[7]=function(bN,c,...)if a.Press and a.Press.note then a.Press.note('town',bN,c.id,...)else a.news(bN,c.id,...)end
end
zOo[8]=function(c)local b=a.st.hero;return a.Echo and b and not b.dead and b.town==c.id end
zOo[9]=function(c,n)local cS=c4:get('res')for B,K in ipairs{'m','w','f'}do
local v=cS[K]local z=v[1]local cv=y.count(c,z)local k=hr(c,K)if cv==0 then
if K=='w'and k<60 and a.year()%2==0 then n[K]=k+1 elseif K=='f'and k<60 then n[K]=k+1 end
elseif k>0 then
k=P(0,k-cv+(K=='f'and 1 or 0))n[K]=k
if k<=0 then
id(v[3],c,y.pair(c))for j=1,#c.plots do
local iR,f=y.at(c,j)if iR and iR.id==z and y.stageOf(f)~=2 then y.close(c,j,'dry')end
end
elseif k//cv<=2 and n.warn~=K then
n.warn=K
id(v[4],c,y.pair(c))
if ci(c)then a.Echo.push('tl_warn',{})end
end
end
end
end
zOo[10]=function(c,n)local m=a.year()if n.sick or m-(n.sy or-99)<4 or y.pop(c)<30 then return end
local cB=jD(c)local tU,q8=cB and cB.care or 4,cB and cB.clean or 5
local aL=m<1900 and 60 or m<1930 and 40 or m<1950 and 22 or 8
if m>=1918 and m<=1920 then aL=300 end
local a9=aL*V(22-tU-q8,2,20)//12*(a.Rules and a.Rules.pct(c,'sick')or 100)//100
if bg(a.st.seed,c.id,m,8802)%1000>=a9 then return end
local O,bI=c4:get('sick'),{}for g,u in ipairs(O)do if m>=u[4]and m<=u[5]then bI[#bI+1]=g end end
if#bI==0 then return end
bj.outbreak(c,(m>=1918 and m<=1920)and 4 or bI[bg(a.st.seed,c.id,m,8803)%#bI+1])end
zOo[11]=function(c,g,aO)local n,m=ac(c),a.year()local cB=jD(c)local tU=cB and cB.care or 4
local O=c4:get('sick')local u=O[g]
n.sick,n.sk,n.sy=4+bg(a.st.seed,c.id,m,8804)%7,g,m
local jj=y.pop(c)*u[3]*(14-tU)//10000
if jj>0 then y.leave(c,jj);a.st.outside=P(0,a.st.outside-jj)end
if aO then id({'1+u','1+u'},c,y.pair(c),u[1],y.pair(aO))
else id(u[2],c,y.pair(c))end
if ci(c)then a.Echo.push('tl_sick',{})end
end
zOo[12]=function(c)local X=a.st.civ and a.st.civ.of
if X and X.c==c.id then return end
local jH,f8=c.tax or 10,bj.lean(c)local v=f8==2 and 1 or f8==0 and(jH>10 and-1 or jH<10 and 1)or 0
if bg(a.st.seed,c.id,a.year(),8805)%4==0 then v=v+bg(a.st.seed,c.id,a.year(),8806)%3-1 end
c.tax=V(jH+v,6,16)if c.tax>jH and ci(c)then a.Echo.push('tl_tax',{})end
end
zOo[13]=function(c,n)return P(0,bg(a.st.seed,c.id,8810)%4-(n.died or 0))end
zOo[14]=function(c,n)local m,o=a.year(),y.scan(c)if o.res>0 and bg(a.st.seed,c.id,m,8814)%7==0 then
n.died=(n.died or 0)+1
bj.forced=true;y.leave(c,1);bj.forced=nil
a.st.outside=P(0,a.st.outside-1)end
local du=m-n.gone
local fc=bg(a.st.seed,c.id,m,8815)%100
local Q
if J.around(c,'f')>0 and hr(c,'w')>=20 then Q='sawmill'elseif J.around(c,'w')>0 and hr(c,'f')>=20 then Q='fishery'
elseif J.around(c,'p')>0 then Q='farm'else Q='workshop'end
local a9=2+(Q~='farm'and Q~='workshop'and 4 or 0)+(y.rail(c)and 3 or 0)if du>=5 and fc<a9 then
bj.allow=true
local j=y.build(c,ag.by[Q],true)for B=1,2 do y.build(c,ag.by.hut,true)end
bj.allow=nil
if j then
y.settle(c,8+bg(a.st.seed,c.id,m,8816)%6)n.gone,n.who,n.razed=nil,nil,nil
id(c4:get('revive'),c,y.pair(c),a.lower(a.T(ag.list[ag.by[Q]].name)))end
return
end
if du>=20 and m>=1920 and not n.razed and fc>=95 then
local b=a.st.hero
for j=1,#c.plots do
local f=c.plots[j]if f>0 and y.stageOf(f)==2 and y.ownerOf(f)~=2 then c.plots[j]=0 end
end
y.touch(c)n.razed=m
id(c4:get('raze'),c,y.pair(c))end
end
zOo[15]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
local n=ac(c)E0(c,n)if n.gone then Fz(c,n)end
if(c.red or 0)>=26 then
local bI
for j=#c.plots,1,-1 do
local g,f=y.at(c,j)if not bI and g and g.cat=='prod'and y.stageOf(f)==0 and y.ownerOf(f)~=2 and not((g.tags or''):find('food',1,true)and#y.find(c,'food')<2)then bI=j end
end
if bI then
local B,eN=bj.market(c)id({'1-A','1-A'},c,y.pair(c),y.at(c,bI).name,
eN and a.F(d(-8139),y.name(eN))or'')y.close(c,bI,'bust')end
end
c.red=0
H8(c,n)Ix(c)end
end
zOo[16]=function(c,j,gU)if bj.gone(c)then return false end
local b=a.st.hero
local cB=jD(c)local i4=cB and cB.safe or 5
if a.rnd(100)>V(i4*5+(gU and-10 or 0),4,45)then return false end
local d5=M(b.cash,300+i4*120)local aU=y.ownerOf(c.plots[j])
if d5>0 then a.pay('hero',{c.id,aU==1 and'gov'or'biz'},d5,'fine')end
return a.F(a.T(c4:get('caught')[aU==1 and 1 or 2]),a.money(d5))end
zOo[17]=function(c,j)return a.lower(a.T(y.at(c,j).name))end
zOo[18]=function(b,c,B,j)
b.did['ruin'..c.id..':'..j]=a.st.day
local am=nP(c,j)if am then return am end
local n=ac(c)local bt=(n.ex or''):find(','..j..',',1,true)if not bt then n.ex=(n.ex or',')..j..',';if#n.ex>200 then n.ex=','..j..','end end
local gO,oq=bj.gone(c),y.condOf(c.plots[j])==0
local O,N=c4:get('find'),0
local r={}for g,u in ipairs(O)do
local k=gO and u[2]or u[3]if bt and(u[1]=='coin'or u[1]=='tins'or u[1]=='letters')then k=0 end
if oq and u[1]=='hurt'then k=k*2 end
r[g]=k;N=N+k
end
local fc,g=a.rnd(N),1
while fc>r[g]do fc=fc-r[g];g=g+1 end
local u,cJ=O[g],''local bT=u[1]if bT=='coin'then
local k=(gO and 400 or 150)+a.rnd(gO and 1600 or 500)a.pay('world','hero',k,'find');cJ=a.money(k)elseif bT=='tins'then b.stock=M(21,b.stock+3)elseif bT=='letters'then E.fx({mood=5});cJ=(n.gone or a.year())-5-a.rnd(30)
elseif bT=='photo'then E.fx({mood=2})elseif bT=='hurt'then E.fx({health=g==8 and-8 or-14,mood=-3},'ruin')elseif bT=='tramp'then E.fx({mood=-1})end
return a.F(a.T(u[4]),y.at(c,j).name and a.T(y.at(c,j).name)or'',cJ)end
zOo[19]=function(b,c,B,j)local am=nP(c,j,true)if am then E.night('street');return am..' '..d(-8144)end
local aa=ca(c,j)E.night('ruin')b.energy=M(b.energy,a.winter()and 55 or 75)E.fx({mood=-3,health=a.winter()and-2 or 0},'cold')return a.F(a.T(c4:get('night')[a.winter()and 2 or 1]),aa)end
zOo[20]=function(b,c)local n=a.st.tl and a.st.tl[c.id]if not(n and n.gone and n.who)then return d(-8146)end
if(n.vis or-99)>a.st.day-7 then return d(-8147)end
end
zOo[21]=function(b,c)local n=ac(c)n.vis=a.st.day
local dq={}for k in n.who:gmatch('%d+')do dq[#dq+1]=tonumber(k)end
local g=dq[a.st.day//7%#dq+1]E.fx({mood=6})if g==4 or g==2 then b.stock=M(21,b.stock+1)end
return a.T(c4:get('folk')[g][2])end
end
do
local A2,AJ,B_,DB,E,Ft,G,J,M,P,R,S,V,a,a3,a7,aJ,aK,aQ,ah,ai,aj,ak,al,ar,b0,b3,bU,bf,cT,cx,d,dY,db,dh,eo,fS,fz,gX,hL,hc,iG,iq,jp,kE,kw,lC,lN,mK,nN,o_,p,pK,qK,s,ul,vm,wB,y,yp,zf=Sim.coldEnv[7208]()
zOo[22]=function(bN,...)if a.Press then a.Press.note('life',bN,0,...)else a.news(bN,0,...)end end
zOo[23]=function(c5,N,aP)if c5~='world'then N=M(N,P(0,a.st.towns[c5[1]][c5[2]]))end
if N>0 then a.pay(c5,'hero',N,aP)end
return N
end
zOo[24]=function(c5,N,aP)N=M(N,P(0,S().cash))if N>0 then a.pay('hero',c5,N,aP)end
return N
end
zOo[25]=function(bn)bn=bn or J.natOf(E.town())for z,c in ipairs(a.st.towns)do if c.cap and(c.nat or 1)==bn then return{z,'gov'}end end
return{1,'gov'}end
zOo[26]=function(Q)if a.Law then a.Law.crime(Q,S().town,0);return true end end
zOo[27]=function(aF,pk)a.st.min=a.st.min+aF
if pk then E.fx({energy=-pk})end
end
zOo[28]=function(z,i,bQ)local h3=a.Games and a.Games[z]if h3 then return h3(i,bQ)end
bQ(V(i.base+ai(41)-21,0,100))end
zOo[29]=function(e,z,k)local w=V((e.pop[z]or 0)+k,0,1000)e.pop[z]=w>0 and w or nil
end
zOo[30]=function(e,k)for B,A in ipairs(e.m)do A.h=V(A.h+k,0,100)end end
zOo[31]=function(c)local b=S()local z=b.town
a.Self.apply(c,{as={cash='_',pop='_',band='_',muz='_'}})if c.cash then
if c.cash>0 then b3({z,'folk'},c.cash*R,'scene')else eo({z,'biz'},-c.cash*R,'scene')end
end
local e=a.st.band
if e then
if c.pop then for g in pairs(e.pop)do o_(e,g,c.pop*10)end;o_(e,z,c.pop*10)end
if c.band then pK(e,c.band);e.tie=V(e.tie+c.band//2,0,100)end
if c.muz then e.sk=M(100,e.sk+c.muz)end
end
end
zOo[32]=function(g)local A=aK[g]or g=='eye'and{'eyes',2}if A then return dh.PARTS_WORD(A[1],A[2])end
local v=ak:get('maim')[g]return v and v[1]or a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g}end
zOo[33]=function(g,kw,aP)local b,A=S(),db()local c=b.traits
if not c then c={};b.traits=c end
local bQ
if g=='eye'then
local u=dh.get(b,'eyes')if u>=3 then return end
bQ=dh.set(b,'eyes',u>=2 and 3 or 2)
if u>=2 then g='blind'end
elseif aK[g]then bQ=dh.set(b,aK[g][1],aK[g][2])elseif not c[g]then c[g]=true;bQ=true end
if not bQ then return end
E.fx({health=-M(15,P(0,b.health-8)),mood=-25},kw and'war'or'ill')if kw then A.pen=P(A.pen or 0,y.wage(E.town(),420)*35//100)end
local a3=aK[g]and aK[g][1]or g=='eye'and'eyes'if a3 then cT({'237','237'},dh.name(a3),dh.word(b,a3),aP and(G(aP)..' ')or'')else cT({'238','238'},a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g})end
if b.job and E.unfit(b.job.tier,a.st.towns[b.job.town],b.job.plot)then E.lose({'239','239'})end
if kw and not lN()then aQ('maimed',{tr=g})end
return g
end
zOo[34]=function(Q,k)if a.Body and a.Body.hurt then return a.Body.hurt(Q)end
E.fx({health=-M(k,P(0,S().health-6))},'war')end
zOo[35]=function(c,g)local b,A=S(),db()local c3=y.wage(c,420)*(g=='blind'and 16 or 8)//5
local di=g~='blind'and A.vet
local aX=(g=='arm'and d(-8395)or g=='leg'and d(-8396)or d(-8397))..(di and d(-8398)or a.money(c3))
local am=nN(g=='blind'and 300 or 180)or not di and b.cash<c3 and ah(d(-4297),a.money(c3))return{'b',aX,function()iq(g=='blind'and 300 or 180)if di then local i=fz();c3=M(c3,P(0,a.st.towns[i[1]].gov));if i[1]~=c.id then a.pay(i,{c.id,'gov'},c3,'care')end
else a.pay('hero',{c.id,'gov'},c3,'care')end
if g=='blind'then
if dY(a.year()>=1970 and 93 or 75)then
A.cat=nil
dh.set(b,'eyes',1,true)cT({'23F','23F'})a.note(d(-8400))
else a.note(d(-8401))end
return
end
dh.give(b,aK[g][1])a.note(g=='arm'and d(-8402)
or d(-8403))end,nil,am or nil}end
zOo[36]=function(oF)local b,A=S(),db()local r=oF and kw()if r then r.called=true end
if A.f then
if oF and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,ai(3),a.st.day+21,true end
return d(-8404)end
if b.mayor then return d(-8405)end
if b.jail then return d(-8406)end
local a5=E.age()if a5<18 then if r then r.called=nil end;return d(-8407)end
if a5>50 then return b.sex==2 and d(-1927)or d(-1928)end
if dh.able(b,'army')then
return d(-8408)..d(-8409)..d(-8410)end
local C=b.job
if C then
E.settle(C)
C.wn=0
b.job=nil
end
A.f={r=A.mil or b.edu>=3 and 3 or 1,n=1,sum=0,q=ai(3),at=a.st.day+21,job=oF and C or nil,nat=J.natOf(E.town()),town=b.town,war=oF or nil}b.army=true
cT(oF and{'23R','23R'}or{'23S','23S'})
if oF then s.home('front')end
return d(-8404)end
zOo[37]=function()local b=S()b.health,b.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
zOo[38]=function(bG)local b,A=S(),db()local x=A.f
if not x then return end
local lG=x.r>=4
local f0=bG>=78 and 3 or bG>=52 and 2 or bG>=28 and 1 or 0
local d6=lG and 0 or f0==0 and 3 or f0==1 and ai(2)or f0==2 and ai(2)-1 or 0
local F={G(ak:get('ends')[(lG and 5 or 1)+f0])}x.sum,x.n,x.q,x.at=x.sum+f0,x.n+1,ai(3),a.st.day+21
A.dr=M(100,A.dr+5+f0*2)E.fx({mood=-8})if not lG then
E.fx({health=-M(d6*14,P(0,b.health-12))},'war')if d6>=3 and dY(a.year()<1943 and 14 or 9)then
cT({'23T','23T'})return hc()end
if dY(d6>=3 and 55 or d6==2 and 14 or d6==1 and 3 or 0)then
local g=kE.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[ai(10)],true)if g then F[#F+1]=d(-8414)..' '..G(B_(g))..d(-8415);x.home=true end
elseif d6>=3 then
F[#F+1]=d(-8416)jp(ai(2)==1 and'cut'or'ribs',0)end
if f0>0 and d6<2 and dY(20)then x.med=P(x.med or 0,2)end
if d6>=3 and not x.home and ai(2)==1 then x.home=true end
elseif f0==0 and dY(5)then
cT({'23X','23X'})return hc()end
if f0==3 then x.med=P(x.med or 0,lG and 3 or 1)end
if f0>=2 and x.r~=3 and x.r~=5 and dY(f0==3 and 75 or 35)then
x.r=x.r+1
F[#F+1]=d(-8418)..G(gX(x.r))..'.'
elseif f0==3 and x.r==3 and b.edu>=2 and ai(3)==1 then
x.r=4
F[#F+1]=d(-8419)end
if x.n>3 or x.home then x.over=true end
local r=A.w
if r then r.tilt=V(r.tilt+(f0*2-3)*(lG and 6 or 2)*(x.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
zOo[39]=function()local A=db()local x=A.f
local lG=x.r>=4
local cu=V(x.n-(A.dr>=45 and 1 or 0),1,3)fS(lG and'command'or'soldier',{id='front',lv=cu,hard=true,base=56+(lG and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-cu*6},Ft)
end
zOo[40]=function()local b,A=S(),db()local x=A.f
A.mil=P(A.mil or 0,x.r)b3(fz(x.nat),(30+x.r*15)*R,'army')A.vet={y=a.year(),m=x.med or A.vet and A.vet.m or 0}if x.med then
A.dr=M(100,A.dr+4)bf(b.town,x.med*5)cT({'23a','23a'},gX(x.r),ak:get('med')[x.med])
else cT({'23b','23b'},gX(x.r))end
local C=x.job
local c=C and a.st.towns[C.town]local bs
if x.pro and not x.home and not kE.any()then
x.war,x.over,x.med=nil,nil,nil
bs=d(-8422)
else
hL()if x.pro then bs=d(-8423)end
if C and C.town==b.town and y.isOpen(c,C.plot)and not E.unfit(C.tier,c,C.plot)then
C.miss=0;b.job=C
bs=d(-8424)end
end
if A.w then A.w.called=true end
if A.pen and not A.seen1 then
for B,g in ipairs{'blind','leg','arm','eye'}do if cx(g)then A.seen1=true;aQ('maimed',{tr=g});break end end
end
a.save()s.home('hero')
if bs then a.note(bs)end
end
zOo[41]=function()local b,A=S(),db()local kw=A.f.war
hL()A.mil=nil
cT({'23f','23f'})s.home('hero')if not kw then
bf(b.town,-4)return a.note(d(-8319))
end
if dY(48+p(3)*6+p(6)*4)then
bf(b.town,-10)a.note(d(-8426))
else
if not iG('desert')then bf(b.town,-20);b.traits=b.traits or{};b.traits.record=true end
a.note(d(-8427))end
end
zOo[42]=function(bG)local A=db()local x=A.f
A.dr=M(100,A.dr+1+bG//34)
local l=bG>=70 and d(-8428)or bG>=35 and d(-8429)
or d(-8430)if x and bG>=60 and x.r<3 and A.dr>=x.r*30 and dY(15)then
x.r=x.r+1
l=l..' '..d(-8418)..G(gX(x.r))..'.'
end
a.note(l..' '..d(-8431)..A.dr..'.')end
zOo[43]=function(t,h,m,r,b)local H=m+b-28
t:polyline({h,m+62,h+82,m+48,h+172,m+56,h+272,m+44,h+372,m+54,h+r,m+46})for g=0,2 do for u=0,3 do vm(t,h+316+g*44+u*5,m+38-u*9-g*3,5+u*2,4+u)end end
t:polyline({h+112,m+22,h+120,m+14,h+128,m+20,h+136,m+14,h+144,m+22})
for g=0,3 do
local i=h+246+g*52
t:line(i,H-52,i+20,H-92);t:line(i+20,H-52,i,H-92);t:line(i-8,H-66,i+52,H-76);t:line(i-8,H-80,i+52,H-64)end
for n=0,2 do for g=0,6 do vm(t,h+240+g*30+n%2*14,H-9-n*17,15,8)end end
t:polyline({h+10,H-48,h+56,H-84,h+102,H-48});t:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for g=0,1 do
local i,e=h+136+g*52,H-22-g*4
t:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})t:rect(i-7,e,15,10);t:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for u=0,2 do t:line(h,H+u,h+r,H+u)end
for g=1,22 do t:line(h+g*20,H+5,h+g*20-12,H+26)end
end
zOo[44]=function(c,g,oz)local b,A=S(),db()local k=M(9,A.rr[g]+1)local aB,c0=AJ(c,g,k),zf(c,g)fS('fight',{kind=g,n=k,lv=2+k,base=A2(g,k)},function(bG)local gI,uW=bG>=50,bG>=82 or bG<18
local he={c.id,'folk'}
local l
iq(120,22);A.rlast=a.st.day
if g<3 then bf(c.id,gI and 3 or 1)end
A.dr=M(100,A.dr+(gI and 3 or 1))local u2=M((100-bG)*26//100*qK[g][2]//100,P(0,b.health-6))E.fx({health=-u2},'work')if gI then
A.rw=A.rw+1;A.rr[g]=M(9,A.rr[g]+1)local b8=b3(g==3 and he or{c.id,c0=='drink'and'biz'or'gov'},aB,'prize')+b3(he,oz,'bet')
A.rwon=A.rwon+b8
E.fx({mood=12})l=(uW and d(-8466)or d(-8467))..d(-8468)..a.money(b8)..'.'if k==9 and not A.rch[g]then
A.rch[g]=true
cT(g==3 and{'24L','24L'}or{'24M','24M'},ak:get('kind')[g][1])l=l..d(-8471)end
else
A.rl=A.rl+1
if A.rr[g]>0 and ai(2)==1 then A.rr[g]=A.rr[g]-1 end
eo(he,oz,'bet')local b8=g<3 and b3({c.id,c0=='drink'and'biz'or'gov'},aB*3//10,'prize')or 0
l=(uW and d(-8472)or d(-8473))..(b8>0 and d(-8474)..a.money(b8)..'.'or'')
if uW and dY(20+k*3+(g==3 and 20 or 0))then
jp(({'ribs','head','arm'})[ai(3)],8)l=l..' '..d(-8475)end
end
if u2>0 then l=l..d(-8476)..u2..'.'end
if g==3 and dY(10-p(6)*2)then
if not iG('fights')then eo({c.id,'gov'},20*R,'fine')end
l=l..d(-8477)end
cT({'{1}, {2}: {3}.','{1}, {2}: {3}.'},ak:get('kind')[g][1],ak:get('foe')[k][1],gI and{'24U','24U'}or{'24V','24V'})
a.save()a.note(l)end)end
zOo[45]=function(e)local l,k=e.sk*50,0
for B,A in ipairs(e.m)do k=k+A.sk end
if#e.m>0 then l=l+k*30//#e.m+e.tie*20 else l=l+e.sk*15 end
return V(l//1000,0,10)end
zOo[46]=function(e)
local i,fx=0,0
for z,c in ipairs(a.st.towns)do
local f=y.pop(c)local r=f<150 and 1 or f<1500 and 2 or 3
i,fx=i+(e.pop[z]or 0)*r,fx+r
end
e.f=fx>0 and i//(fx*10)or 0
return e.f
end
zOo[47]=function(x)return x>=60 and d(-8493)or x>=35 and d(-8494)or x>=15 and d(-8495)or x>=4 and d(-8496)or d(-8497)
end
zOo[48]=function(l)return'«'..G(ak:get('ta')[l.a])..' '..G(ak:get('tb')[l.b])..'»'end
zOo[49]=function(e)local ap
for B,l in ipairs(e.songs)do if not ap or l.q*10+l.h>ap.q*10+ap.h then ap=l end end
return ap
end
zOo[50]=function(c,eK)if eK[5]==''then return 0 end
for c0 in eK[5]:gmatch('%S+')do if y.has(c,c0)then return y.find(c,c0)[1]end end
end
zOo[51]=function(e,c,g,eK)local f=e.pop[c.id]or 0
local k=g==1 and eK[2]//2 or eK[2]*V(300+f*8//10-(g-2)*70,60,1000)//1000
if e.last[c.id]and a.st.day-e.last[c.id]<28 then k=k*45//100 end
return P(3,M(k,y.pop(c)//4))end
zOo[52]=function(e,c,g,eK)local b=S()if#e.songs<2 then return d(-8498)end
if e.last[c.id]and a.st.day-e.last[c.id]<3 then return d(-8499)end
if(e.pop[c.id]or 0)<eK[6]*10 then return d(-8500)..eK[6]..d(-8501)..(e.pop[c.id]or 0)//10 ..'.'end
if b.cash<eK[3]*R then return d(-8502)..a.money(eK[3]*R)..'.'end
if a.st.min>780 then return d(-8503)end
return nN(180,26)end
zOo[53]=function(e,c,g)local b=S()local eK=ak:get('hall')[g]local k,cu=yp(e,c,g,eK),mK(e)local ap=al(e)fS('gig',{hall=g,crowd=k,level=cu,base=34+cu*5+p(5)*3+(ap and ap.q or 0)},function(bG)
local _,z=a.st.day,c.id
local aG=e.last[z]and _-e.last[z]<28
eo({z,eK[8]},eK[3]*R,'rent')local b8=k*eK[4]*R//100*(g==1 and bG*16//10 or 40+bG*8//10)//100
local ci=b3({z,'folk'},b8*10//(10+#e.m*2),'concert')local cp=bG*(6+g*4)//10*(aG and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bG<30 and 40 or 0)
iq(180,26)E.fx({mood=bG*22//100-10})o_(e,z,cp)if cp>0 then
for B,n in ipairs(J.roadsOf(z))do o_(e,n[1]==z and n[2]or n[1],cp*3//10)end
end
e.last[z],e.n,e.best=_,e.n+1,P(e.best,k)pK(e,bG>50 and 6 or-4)e.sk=M(100,e.sk+2)for B,l in ipairs(e.songs)do l.h=M(100,l.h+l.q*bG//100*eK[7]//2)end
if cp>20 then bf(z,cp//30)end
local l=(bG>75 and d(-8504)or bG>50 and d(-8505)or bG>30 and d(-8506)or d(-8507))..'. '..G(ak:get(bG>50 and'good'or'bad')[ai(5)])..' '..d(-8508)..k..d(-8509)..a.money(ci)..d(-8510)..(cp>=0 and'+'or'')..cp//10 ..d(-8511)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=_
local g2=0
for o,v in pairs(e.tour)do if _-v>70 then e.tour[o]=nil else g2=g2+1 end end
if g2>=5 then
e.tour={}local qW=b3('world',(20+bU(e)*4)*R,'concert')for o in pairs(e.pop)do o_(e,o,50)end
cT({'250','250'})
l=l..' '..d(-8513)..a.money(qW)..d(-8514)end
bU(e)cT({'253','253'},eK[1],k,'+'..a.money(ci))
a.save()a.note(l)end)end
zOo[54]=function(e)iq(120,14);e.reh=a.st.day
e.sk=M(100,e.sk+(e.sk<50 and 2 or 1))e.tie=V(e.tie+5+ai(4),0,100);pK(e,1)for B,A in ipairs(e.m)do if ai(3)==1 then A.sk=M(100,A.sk+1)end end
a.note(#e.m==0 and d(-8516)or d(-8517)..e.tie..'.')
end
zOo[55]=function(e,g)local b=S()iq(180,18);e.wr=a.st.day
local l={a=ai(10),b=ai(12),k=g,h=0,q=V(3+e.sk//16+(p(4)+p(6))//2+math.abs(b.mood-55)//15+ai(4)-3,1,10)}if#e.songs>=8 then
local r=1
for j,D in ipairs(e.songs)do if D.q<e.songs[r].q then r=j end end
table.remove(e.songs,r)end
e.songs[#e.songs+1]=l
e.sk=M(100,e.sk+1)a.note(b0(l)..': '..(l.q>=9 and d(-8518)or l.q>=6 and d(-8519)or l.q>=4 and d(-8520)or d(-8521)))
end
zOo[56]=function(e,c)if a.year()<1900 then return d(-8522)end
if#e.songs<4 then return d(-8523)end
local v=120-(a.st.day-(e.rd or-200))if v>0 then return d(-8524)..v..'.'end
if S().cash<60*R then return ah(d(-8525),a.money(60*R))end
if y.pop(c)<1500 then return d(-8526)end
end
zOo[57]=function(e,c)local l,N=al(e),0
a.pay('hero',{c.id,'biz'},60*R,'record');e.rd=a.st.day
for B,h in ipairs(e.songs)do N=N+h.q end
e.recs[#e.recs+1]={a=l.a,b=l.b,q=N*5//#e.songs+mK(e)*5,w=40}
if#e.recs>4 then table.remove(e.recs,1)end
cT({'25F','25F'})a.note(d(-8528)..b0(l)..d(-8529))
end
zOo[58]=function(e,c)local F,hl={},a.st.day//28
for g=1,3 do
local n=a.hash(a.st.seed,c.id*71+g*13,hl,31)local A={f=n%2==1,n=n//2%12+1,s=n//24%16+1,i=n//400%7+1,sk=15+n//2800%60,h=70,age=20+n//170000%30}local cK
for B,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then cK=true end end
if not cK then F[#F+1]=A end
end
return F
end
zOo[59]=function(e,g)table.remove(e.m,g);e.tie=P(5,e.tie-10)end
zOo[60]=function(j)local l=ak:get('style')[j];return a.year()>=l[2]and a.year()<=l[3]end
zOo[61]=function(i)return ak:get(i.k or'draft')end
zOo[62]=function(w,i)local l=G(w)if l:find('[{$]')then
local aA=i.m
local k=aA and a.People.name(aA)or i.tr and a.cap(G(B_(i.tr)))..d(-8415)or i.c and a.money(i.c)or''
l=l:gsub('{n}',k):gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return aA and aA.f and m or h end)l=l:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*R)end)end
return l
end
zOo[63]=function()local r=db().w
if r then r.called=true end
if dY(45+p(6)*8+p(3)*4)then return end
iG('dodge')return G(ak:get('draft').o[2].alt)..' '..ul(true)end
zOo[64]=function()local r=kw();if r then r.called,r.run,r.side=true,a.st.day+10,J.natOf(E.town())end end
zOo[65]=function(i)local A=db()b3({S().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for g=1,3 do A.rr[g]=P(0,A.rr[g]-1)end
end
zOo[66]=function(i)local A=db()A.rlast=a.st.day
if dY(38+p(1)*6+p(3)*4)then b3({S().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end
zOo[67]=function()local e=lC();return e~=nil and ai(10)<=mK(e)+2 end
zOo[68]=function(i)local e=lC()for g,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then a3(e,g);break end end
end
zOo[69]=function(i,j)
local D=a7(i).o[j]a.Self.deed(D.mark)local n=D.sp and DB[D.sp](i)if type(n)=='string'then return n end
if n==false then
if D.fx2 then ar(D.fx2)end
return aJ(D.alt,i)end
if D[2]then ar(D[2])end
return D[3]and aJ(D[3],i)or nil
end
zOo[70]=function(g,i)i=i or{}i.k=g
return aj.push('army'..#ak:get(g).o,i)end
zOo[71]=function(b,e)local _=a.st.day
for o,w in pairs(e.pop)do
local k=w>50 and w*985//1000 or w-2
e.pop[o]=k>5 and k or nil
end
local x,N=bU(e),0
for g=#e.recs,1,-1 do
local n=e.recs[g]
N=N+n.q*(20+x*9)*n.w//400*R//100
n.w=n.w-1
if n.w<=0 then table.remove(e.recs,g)end
end
e.roy=N
if N>0 then b3('world',N,'record')end
for B,l in ipairs(e.songs)do l.h=P(0,l.h-1)end
if#e.m>0 then
local kg=999
for B,v in pairs(e.last)do kg=M(kg,_-v)end
if kg>35 then pK(e,-4)end
for g=#e.m,1,-1 do
if e.m[g].h<=10 then
cT({'25-','25-'},a.People.pairs(e.m[g]))a3(e,g)end
end
end
if e.n>0 and _>=e.next and not b.army and not b.jail and aj.waiting()==0 then
e.next=_+21+ai(21)local u=wB[ai(#wB)]local g,rw=u:match('^([%w_]+):?(%a*)$')if g~=e.sc and(#e.m>0 or not rw:find('g'))and(x>=8 or not rw:find('b'))and(a.year()>=1924 or rw~='r')then
e.sc=g
local A=e.m[1]and e.m[ai(#e.m)]aQ(g,rw:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
end
do
local a,bg,by,c4,e2,gy,kX,tR,y=Sim.coldEnv[7209]()
zOo[72]=function(u)local m=a.year();return m>=u[2]and(u[3]==0 or m<=u[3])end
zOo[73]=function(c,z,kq)c.rul=c.rul or{}c.rul[z]=a.st.day
y.touch(c)if not kq then
local r=c4:get(z)if a.Press and a.Press.note then a.Press.note('town',r[5],c.id,y.pair(c))else a.news(r[5],c.id,y.pair(c))end
end
end
zOo[74]=function(c,z)if c.rul then c.rul[z]=nil;if not next(c.rul)then c.rul=nil end end
y.touch(c)end
zOo[75]=function()local q=a.st
if not q or not q.towns then return end
local m=a.year()local X=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if not(X and X.c==c.id)and y.pop(c)>=60 then
local yF=m>=1919 and m<=1933 and bg(q.seed,c.nat or 1,9001)%3==0
if yF and not by(c,'dry')then tR(c,'dry',not c.cap)elseif not yF and by(c,'dry')then kX(c,'dry')end
local n=bg(q.seed,c.id,m,9002)%100
local u=e2[bg(q.seed,c.id,m,9003)%#e2+1]if n<8 and u[1]~='dry'and gy(u)and not by(c,u[1])then tR(c,u[1],true)elseif n>=95 and c.rul then
for B,gF in ipairs(e2)do local z=gF[1];if c.rul[z]and z~='dry'then kX(c,z);break end end
end
end
end
end
end
do
local B4,Bg,Bq,CO,E,G,I,J,M,P,R,V,W,a,aJ,bg,bm,by,c9,d,dC,dZ,fS,gN,hM,hx,ih,iz,ku,lo,pA,pE,qQ,s,ts,wz,xv,y,zZz=Sim.coldEnv[7210]()
zOo[76]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[77]=function(z,eF,bQ)local h3=a.Games
if h3 and h3[z]then return h3[z](eF,bQ)end
bQ(V(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
zOo[78]=function(w)return w.name and G(w.name)or w.kind=='car'and d(-8663)or w.kind=='cart'and d(-8664)or d(-8665)end
zOo[79]=function(bn)local me=a.Law;return me and me.wanted and me.wanted(bn)end
zOo[80]=function(r,h)local q,b=a.st,a.st.hero
local l=''if h.t then q.min=V(q.min+h.t,0,a.DAY-1);r.road=r.road+h.t end
a.Self.apply(h,{as={e='energy',h='health',s='food',m='mood',st='stress',c='cash',r='stock',t='_',k='_'},why='road',from='world',pay='road',floor=3})
if h.rob then
local k=M(b.cash,b.cash*h.rob//100+R)if k>0 then a.pay('hero',{b.town,'folk'},k,'road');l=' '..d(-8773)..a.money(k)..'.'end
end
local w=r.m=='ride'and ih()if w and h.k then w.cond=P(0,w.cond+h.k)end
if w and h.fix then q.min=M(a.DAY-1,q.min+25)end
if h.hurt then E.fx({health=-4},'road');l=l..' '..d(-8774)end
if b.health<3 then b.health=3 end
return l
end
zOo[81]=function(h)local l={}local function r(w,fe,e9)if w and w~=0 then l[#l+1]=d(fe,e9)..' '..(w>0 and'+'or'')..w end end
r(h.t,'минут','minutes');r(h.e,'бодрость','energy');r(h.h,'здоровье','health');r(h.s,'сытость','food')if h.c then l[#l+1]=(h.c>0 and'+'or'')..a.money(h.c*R)end
r(h.r,'еда в запасе','food in store');r(h.k,'состояние машины','vehicle')return l[1]and' ('..table.concat(l,', ')..')'or''
end
zOo[82]=function(r)return r.at or hM(r)[5][r.i]end
zOo[83]=function(r)return r.d==1 and#hM(r)[5]or 1 end
zOo[84]=function(r)return J.owner(dC(r))==a.st.hero.town end
zOo[85]=function(r)return math.abs(c9(r)-r.i)+r.rest end
zOo[86]=function(r)local b=a.st.hero
local af=J.route(b.town,r.to,'foot')local n=af and af.legs[1]if not n then return false end
for g,p in ipairs(a.st.roads)do if p==n then r.r=g end end
r.d=n[1]==b.town and 1 or-1
r.i=r.d==1 and 1 or#n[5]local b4=0
for B,p in ipairs(af.legs)do b4=b4+p[3]end
r.rest=(b4-n[3])//J.KM
return true
end
zOo[87]=function(as,z)local b=a.st.hero
xv.id=z
for B,n in ipairs(J.roadsOf(b.town))do
if n[1]==as or n[2]==as then W.by.go.run(b,E.town(),nil,{to=as,mode=xv});return end
end
b.town=as;b.seen[as]=true
end
zOo[88]=function()I.center,I.sel,I.big=E.town().cells[1],nil,false
I.pin=I.center
end
zOo[89]=function(r,j)local n=bg(a.st.seed,a.st.day,r.r,(j or r.i)//3)%10
if n<6 then return 1 end
if a.winter()then return n<8 and 4 or n==8 and 5 or 3 end
return n<9 and 2 or 3
end
zOo[90]=function(r)local j,u=r.i+r.d,c9(r)local g,k=hx(r,j),0
while(u-j)*r.d>=0 and hx(r,j)==g do k=k+1;j=j+r.d end
return G(iz[g])..d(-8778)..P(1,k)..((u-j)*r.d>=0 and d(-8779)..G(iz[hx(r,j)])or d(-8780))end
zOo[91]=function(r,g)local cY=hM(r)[5][r.i+r.d]local ez=hx(r,r.i+r.d)local o=J.raw(cY)
local zo=o=='h'or o=='H'or o=='m'local w=r.m=='ride'and ih()if not w then
local aF=(zo and 100 or o=='f'and 85 or 75)*ts[ez]//100
local u=E.tire(ez==4 and 3 or 2,true)if g==2 then return aF*7//10,P(1,u*3//2),3+(zo and 4 or 0)+wz[ez],0 end
return aF,u,ez==5 and 3 or 0,0
end
local kQ=w.kind=='car'local aF=(w.mins or kQ and 12 or 30)*(g==2 and 75 or g==3 and 130 or 100)//100*ts[ez]//100
local fA=2+wz[ez]//2
fA=(g==2 and fA*(80+CO[ez])//100 or g==3 and fA*4//10 or fA)+(w.cond<4 and 4 or 0)return aF,g==2 and 2 or 1,fA,kQ and(g==2 and 2 or 1)or 0
end
zOo[92]=function(r,aP)local q,b=a.st,a.st.hero
q.way=nil
local C=r.job
if C and b.town==C[5]then
local cH=r.road-C[2]local k=cH<=0 and C[1]or cH<=60 and C[1]//2 or 0
k=V(k,0,P(0,q.towns[C[4]].folk))if k>0 then a.pay({C[4],'folk'},'hero',k,'parcel')end
aP=(aP and aP..' 'or'')..(k==0 and d(-8781)or cH>0 and d(-8782)..a.money(k)..'.'or d(-8783)..a.money(k)..'.')
end
pE()a.save()s.home('place')if aP then a.note(aP)end
end
zOo[93]=function(bn,aH)local q,b=a.st,a.st.hero
q.way,zZz.f60=nil,nil
if b.town~=aH then qQ(aH,'law')end
pE()s.home('place')a.note(d(-8784))
local me=a.Law
local x=me and(me.border or me.arrest)if x then x(bn,aH)else
local d5=M(b.cash,50*R)if d5>0 then a.pay('hero',{aH,'gov'},d5,'fine')end
E.fx({mood=-20})q.min=a.DAY-1
a.news({'29H','29H'},0,J.natName(bn),a.money(d5))
end
a.save()end
zOo[94]=function(A,as)local q,b=a.st,a.st.hero
if by()or as==b.town then return false end
local w
if A=='ride'then
w=ih()if not w or w.cond<=0 then return aJ(d(-8786))end
if w.kind=='boat'then return aJ(d(-8787))end
local am=a.Things and a.Things.unable and a.Things.unable()if am then return aJ(am)end
end
local r={m=A,to=as,q=0,sp=1,road=0}if not Bg(r)then return aJ(d(-8788))end
q.way=r
local k=bm(r)if k>=4 then r.ask={k*10+a.rnd(2)*R,k*(w and(w.mins or w.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),b.town,as}end
s.home('way')return true
end
zOo[95]=function(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-8789))end
zOo[96]=function()local r=a.st.way
if not r or r.ev then return end
local w=r.m=='ride'and ih()
if pA(r)then gN(r)elseif r.m=='ride'and not(w and w.cond>0 and(w.kind~='car'or(w.fuel or 0)>0))then r.m='foot';a.note(d(-8790))else B4(r)end
end
zOo[97]=function(g)local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local w
if r.m=='ride'then
w=ih()if not w or w.cond<=0 then return aJ(d(-8791))end
if w.kind=='car'and(w.fuel or 0)<=0 then return aJ(d(-8792))end
end
local cY=hM(r)[5][r.i+r.d]local gD,b9=J.nat(dC(r)),J.nat(cY)if gD~=b9 and gD>0 and b9>0 and r.pass~=cY then r.ev='b';return true end
local aF,u,fA,y2=dZ(r,g)if q.min+aF>a.DAY then return aJ(d(-8793))end
if b.energy-u<5 then return aJ(d(-8794))end
r.sp,r.ask=g,nil
r.road=r.road+aF;q.min=q.min+aF
b.energy=b.energy-u
E.fx({food=-(aF//40)})r.i=r.i+r.d
if w and y2>0 then w.fuel=P(0,(w.fuel or 0)-y2)end
local dN
if fA>0 and a.rnd(100)<=fA then
if w then
fS('drive',{v=w,pace=g},function(bG)if bG>=50 then return end
w.cond=P(0,w.cond-2)a.note(w.cond==0 and d(-8791)
or w.kind=='car'and d(-8795)or d(-8796))end)else E.fx({health=-3},'road');if b.health<3 then b.health=3 end;dN=d(-8797)end
end
if r.i==c9(r)then
local n=hM(r)local aH=r.d==1 and n[2]or n[1]if aH~=b.town then qQ(aH,w and w.kind or'foot')end
if w and w.town then w.town=b.town end
if b.town==r.to or not Bg(r)then gN(r,dN);return true end
dN=(dN and dN..' 'or'')..d(-8798)..y.name(E.town())..'.'
else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local k=w and 10+a.rnd(8)or a.rnd(10)if k==r.last then k=w and 11+(k-10)%8 or k%10+1 end
r.ev,r.last,r.q=k,k,0
end
end
if dN then a.note(dN)end
return true
end
zOo[98]=function(r)local o=J.raw(hM(r)[5][r.i+r.d])
local k=V(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)return k,k>=65 and d(-8799)or k>=42 and d(-8800)
or d(-8801)end
zOo[99]=function(r,g)local q,b=a.st,a.st.hero
local n=hM(r)local cY=n[5][r.i+r.d]local bn,bB=J.nat(cY),r.d==1 and n[2]or n[1]
if g==3 then return B4(r)end
r.ev=nil
if g==1 then
q.min=M(a.DAY-1,q.min+15)if lo(bn)then return ku(bn,bB)end
r.pass=cY
return a.note(a.F(d(-8802),J.natName(bn)))
end
q.min=M(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=Bq(r)then
r.pass=cY
return a.note(d(-8803))
end
if lo(bn)then return ku(bn,bB)end
local d5=M(b.cash,5*R)if d5>0 then a.pay('hero',{bB,'gov'},d5,'fine')end
r.pass=cY
a.note(a.F(d(-8804),a.money(d5)))
end
end
Sim.ov=zOo error('',0)
