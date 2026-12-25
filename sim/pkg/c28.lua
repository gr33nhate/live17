local zOo={}
do
local Ab,E,J,M,S,a,a9,ae,ah,aj,d,dE,eA,eW,fS,mu,p3,rs,s,y,zE=Sim.coldEnv[7206]()
zOo[1]=function(i,gC)local l=i.s=='death'and d(-7946)
or i.s=='life'and d(-7947)or d(-7948)..eA(i.s)..d(-7949)
return gC and l..d(-7950)or l
end
zOo[2]=function()local C=S().jail;return ah(d(-7952),C and mu(C.ch)or'')end
zOo[3]=function()local b=S()if b.food<85 then b.food=85 end
if b.clean<50 then b.clean=50 end
if b.ill and b.ill.sev==2 then b.ill.sev,b.ill.len=1,b.ill.days+5 end
E.night('jail')end
zOo[4]=function(k)local b=S()local function tY()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e)end
for B=1,M(k,14)do
if not b.jail or b.dead or aj.waiting()>0 then k=0 break end
zE()k=k-1
end
s.busy,s.busyGo=nil,nil
if b.dead then a.forget();ae('dead')elseif k>0 and b.jail and aj.waiting()==0 and ctx and ctx.after and pcall(ctx.after,ctx,30,tY)then s.busy,s.busyGo=d(-7956),tY
else a.save()end
s.redraw()end
tY()end
zOo[5]=function(e,l)e[#e+1]={'img',30,function(B,h,m)s.bold(h,m+4,l,20)end}end
zOo[6]=function(e,aD,bh)local q,b=a.st,S()local ev,fb,an=p3(aD)local v=aD.due-q.day
local function ad(w)e[#e+1]=w end
ad({'gap',8})ad({'note',d(-7965)..mu(aD.ch)..' · '..J.natName(aD.nat)})ad({'r',d(-7966),(ev>=fb and eA(fb)or eA(ev)..' — '..eA(fb))..(fb<=30 and d(-7967)..a.money(aD.fine)or'')})
ad({'r',d(-58),y.name(q.towns[aD.court])})ad({'t',(an=='death'and d(-7968)or an=='life'and d(-7969)or d(-7970))..' · '
..(aD.absent and d(-7971)or not bh and d(-7972)or v>0 and d(-7973)..v..d(-1558)or d(-7974))})
if not aD.lawyer then
for gp=1,2 do
local k=eW(aD.days,35,25,gp==2)ad({'b',gp==2 and d(-7975)or d(-7976),function()a.pay('hero',{aD.court,'biz'},k,'lawyer')aD.lawyer=gp
end,a.money(k),b.cash<k and d(-7977)..a.money(k)..'.'or nil})
end
else ad({'t',aD.lawyer==2 and d(-7978)or d(-7979)})end
if not aD.speech then
ad({'b',d(-7980),function()
q.min,b.energy=q.min+120,b.energy-10
fS('plead',{id='own_case',lv=aD.days>1500 and 3 or aD.days>120 and 2 or 1,q=5,q2=4,plus=dE().lore//10},function(bG)aD.speech=bG>=85 and 26 or bG>=60 and 16 or bG>=35 and 6 or-6
a.note(aD.speech<0 and d(-7981)or d(-7982))
end)end,nil,b.energy<20 and d(-7983)or q.min+120>a.DAY and d(-466)or nil})end
ad({'s',d(-7984)..a9(Ab(aD))..(aD.lawyer and d(-7985)or'')..((aD.speech or 0)>0 and d(-7986)or'')
..(rs(aD.town)>=10 and d(-7987)or'')..(dE().lore>=50 and d(-7988)or'')..(dE().terms>0 and d(-7989)or'')})end
end
do
local E,FO,Fg,IN,Ip,J,M,P,W,a,ac,ag,b8,bg,bj,c4,ck,d,hr,id,jH,nR,y=Sim.coldEnv[7207]()
zOo[7]=function(bN,c,...)if a.Press and a.Press.note then a.Press.note('town',bN,c.id,...)else a.news(bN,c.id,...)end
end
zOo[8]=function(c)local b=a.st.hero;return a.Echo and b and not b.dead and b.town==c.id end
zOo[9]=function(c,n)local cS=c4:get('res')for B,K in ipairs{'m','w','f'}do
local v=cS[K]local z=v[1]local cw=y.count(c,z)local k=hr(c,K)if cw==0 then
if K=='w'and k<60 and a.year()%2==0 then n[K]=k+1 elseif K=='f'and k<60 then n[K]=k+1 end
elseif k>0 then
k=P(0,k-cw+(K=='f'and 1 or 0))n[K]=k
if k<=0 then
id(v[3],c,y.pair(c))for j=1,#c.plots do
local iS,f=y.at(c,j)if iS and iS.id==z and y.stageOf(f)~=2 then y.close(c,j,'dry')end
end
elseif k//cw<=2 and n.warn~=K then
n.warn=K
id(v[4],c,y.pair(c))
if ck(c)then a.Echo.push('tl_warn',{})end
end
end
end
end
zOo[10]=function(c,n)local m=a.year()if n.sick or m-(n.sy or-99)<4 or y.pop(c)<30 then return end
local cC=jH(c)local tV,kU=cC and cC.care or 4,cC and cC.clean or 5
local aL=m<1900 and 60 or m<1930 and 40 or m<1950 and 22 or 8
if m>=1918 and m<=1920 then aL=300 end
local a9=aL*W(22-tV-kU,2,20)//12*(a.Rules and a.Rules.pct(c,'sick')or 100)//100
if bg(a.st.seed,c.id,m,8802)%1000>=a9 then return end
local O,bI=c4:get('sick'),{}for g,u in ipairs(O)do if m>=u[4]and m<=u[5]then bI[#bI+1]=g end end
if#bI==0 then return end
bj.outbreak(c,(m>=1918 and m<=1920)and 4 or bI[bg(a.st.seed,c.id,m,8803)%#bI+1])end
zOo[11]=function(c,g,aQ)local n,m=ac(c),a.year()local cC=jH(c)local tV=cC and cC.care or 4
local O=c4:get('sick')local u=O[g]
n.sick,n.sk,n.sy=4+bg(a.st.seed,c.id,m,8804)%7,g,m
local jl=y.pop(c)*u[3]*(14-tV)//10000
if jl>0 then y.leave(c,jl);a.st.outside=P(0,a.st.outside-jl)end
if aQ then id({'1+u','1+u'},c,y.pair(c),u[1],y.pair(aQ))
else id(u[2],c,y.pair(c))end
if ck(c)then a.Echo.push('tl_sick',{})end
end
zOo[12]=function(c)local X=a.st.civ and a.st.civ.of
if X and X.c==c.id then return end
local jL,f9=c.tax or 10,bj.lean(c)local v=f9==2 and 1 or f9==0 and(jL>10 and-1 or jL<10 and 1)or 0
if bg(a.st.seed,c.id,a.year(),8805)%4==0 then v=v+bg(a.st.seed,c.id,a.year(),8806)%3-1 end
c.tax=W(jL+v,6,16)if c.tax>jL and ck(c)then a.Echo.push('tl_tax',{})end
end
zOo[13]=function(c,n)return P(0,bg(a.st.seed,c.id,8810)%4-(n.died or 0))end
zOo[14]=function(c,n)local m,o=a.year(),y.scan(c)if o.res>0 and bg(a.st.seed,c.id,m,8814)%7==0 then
n.died=(n.died or 0)+1
bj.forced=true;y.leave(c,1);bj.forced=nil
a.st.outside=P(0,a.st.outside-1)end
local dv=m-n.gone
local fd=bg(a.st.seed,c.id,m,8815)%100
local Q
if J.around(c,'f')>0 and hr(c,'w')>=20 then Q='sawmill'elseif J.around(c,'w')>0 and hr(c,'f')>=20 then Q='fishery'
elseif J.around(c,'p')>0 then Q='farm'else Q='workshop'end
local a9=2+(Q~='farm'and Q~='workshop'and 4 or 0)+(y.rail(c)and 3 or 0)if dv>=5 and fd<a9 then
bj.allow=true
local j=y.build(c,ag.by[Q],true)for B=1,2 do y.build(c,ag.by.hut,true)end
bj.allow=nil
if j then
y.settle(c,8+bg(a.st.seed,c.id,m,8816)%6)n.gone,n.who,n.razed=nil,nil,nil
id(c4:get('revive'),c,y.pair(c),a.lower(a.T(ag.list[ag.by[Q]].name)))end
return
end
if dv>=20 and m>=1920 and not n.razed and fd>=95 then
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
local n=ac(c)Fg(c,n)if n.gone then FO(c,n)end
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
Ip(c,n)IN(c)end
end
zOo[16]=function(c,j,gT)if bj.gone(c)then return false end
local b=a.st.hero
local cC=jH(c)local i5=cC and cC.safe or 5
if a.rnd(100)>W(i5*5+(gT and-10 or 0),4,45)then return false end
local d6=M(b.cash,300+i5*120)local aN=y.ownerOf(c.plots[j])
if d6>0 then a.pay('hero',{c.id,aN==1 and'gov'or'biz'},d6,'fine')end
return a.F(a.T(c4:get('caught')[aN==1 and 1 or 2]),a.money(d6))end
zOo[17]=function(c,j)return a.lower(a.T(y.at(c,j).name))end
zOo[18]=function(b,c,B,j)
b.did['ruin'..c.id..':'..j]=a.st.day
local am=nR(c,j)if am then return am end
local n=ac(c)local bu=(n.ex or''):find(','..j..',',1,true)if not bu then n.ex=(n.ex or',')..j..',';if#n.ex>200 then n.ex=','..j..','end end
local f7,ou=bj.gone(c),y.condOf(c.plots[j])==0
local O,N=c4:get('find'),0
local r={}for g,u in ipairs(O)do
local k=f7 and u[2]or u[3]if bu and(u[1]=='coin'or u[1]=='tins'or u[1]=='letters')then k=0 end
if ou and u[1]=='hurt'then k=k*2 end
r[g]=k;N=N+k
end
local fd,g=a.rnd(N),1
while fd>r[g]do fd=fd-r[g];g=g+1 end
local u,cJ=O[g],''local bU=u[1]if bU=='coin'then
local k=(f7 and 400 or 150)+a.rnd(f7 and 1600 or 500)a.pay('world','hero',k,'find');cJ=a.money(k)elseif bU=='tins'then b.stock=M(21,b.stock+3)elseif bU=='letters'then E.fx({mood=5});cJ=(n.gone or a.year())-5-a.rnd(30)
elseif bU=='photo'then E.fx({mood=2})elseif bU=='hurt'then E.fx({health=g==8 and-8 or-14,mood=-3},'ruin')elseif bU=='tramp'then E.fx({mood=-1})end
return a.F(a.T(u[4]),y.at(c,j).name and a.T(y.at(c,j).name)or'',cJ)end
zOo[19]=function(b,c,B,j)local am=nR(c,j,true)if am then E.night('street');return am..' '..d(-8144)end
local ab=b8(c,j)E.night('ruin')b.energy=M(b.energy,a.winter()and 55 or 75)E.fx({mood=-3,health=a.winter()and-2 or 0},'cold')return a.F(a.T(c4:get('night')[a.winter()and 2 or 1]),ab)end
zOo[20]=function(b,c)local n=a.st.tl and a.st.tl[c.id]if not(n and n.gone and n.who)then return d(-8146)end
if(n.vis or-99)>a.st.day-7 then return d(-8147)end
end
zOo[21]=function(b,c)local n=ac(c)n.vis=a.st.day
local dr={}for k in n.who:gmatch('%d+')do dr[#dr+1]=tonumber(k)end
local g=dr[a.st.day//7%#dr+1]E.fx({mood=6})if g==4 or g==2 then b.stock=M(21,b.stock+1)end
return a.T(c4:get('folk')[g][2])end
end
do
local AV,Bf,Cc,DQ,E,FI,G,J,M,P,R,S,W,a,a3,a7,aJ,aK,aS,ah,ai,aj,ak,al,ar,b2,b5,bV,bf,cT,cz,d,dZ,dc,di,eo,fS,fz,gW,hL,hb,iG,iq,jr,kG,ky,lE,lP,mM,nP,o3,p,pP,qO,s,un,vp,wF,y,yu,zn=Sim.coldEnv[7208]()
zOo[22]=function(bN,...)if a.Press then a.Press.note('life',bN,0,...)else a.news(bN,0,...)end end
zOo[23]=function(c5,N,aR)if c5~='world'then N=M(N,P(0,a.st.towns[c5[1]][c5[2]]))end
if N>0 then a.pay(c5,'hero',N,aR)end
return N
end
zOo[24]=function(c5,N,aR)N=M(N,P(0,S().cash))if N>0 then a.pay('hero',c5,N,aR)end
return N
end
zOo[25]=function(bn)bn=bn or J.natOf(E.town())for z,c in ipairs(a.st.towns)do if c.cap and(c.nat or 1)==bn then return{z,'gov'}end end
return{1,'gov'}end
zOo[26]=function(Q)if a.Law then a.Law.crime(Q,S().town,0);return true end end
zOo[27]=function(aF,po)a.st.min=a.st.min+aF
if po then E.fx({energy=-po})end
end
zOo[28]=function(z,i,bQ)local h3=a.Games and a.Games[z]if h3 then return h3(i,bQ)end
bQ(W(i.base+ai(41)-21,0,100))end
zOo[29]=function(e,z,k)local w=W((e.pop[z]or 0)+k,0,1000)e.pop[z]=w>0 and w or nil
end
zOo[30]=function(e,k)for B,A in ipairs(e.m)do A.h=W(A.h+k,0,100)end end
zOo[31]=function(c)local b=S()local z=b.town
a.Self.apply(c,{as={cash='_',pop='_',band='_',muz='_'}})if c.cash then
if c.cash>0 then b5({z,'folk'},c.cash*R,'scene')else eo({z,'biz'},-c.cash*R,'scene')end
end
local e=a.st.band
if e then
if c.pop then for g in pairs(e.pop)do o3(e,g,c.pop*10)end;o3(e,z,c.pop*10)end
if c.band then pP(e,c.band);e.tie=W(e.tie+c.band//2,0,100)end
if c.muz then e.sk=M(100,e.sk+c.muz)end
end
end
zOo[32]=function(g)local A=aK[g]or g=='eye'and{'eyes',2}if A then return di.PARTS_WORD(A[1],A[2])end
local v=ak:get('maim')[g]return v and v[1]or a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g}end
zOo[33]=function(g,ky,aR)local b,A=S(),dc()local c=b.traits
if not c then c={};b.traits=c end
local bQ
if g=='eye'then
local u=di.get(b,'eyes')if u>=3 then return end
bQ=di.set(b,'eyes',u>=2 and 3 or 2)
if u>=2 then g='blind'end
elseif aK[g]then bQ=di.set(b,aK[g][1],aK[g][2])elseif not c[g]then c[g]=true;bQ=true end
if not bQ then return end
E.fx({health=-M(15,P(0,b.health-8)),mood=-25},ky and'war'or'ill')if ky then A.pen=P(A.pen or 0,y.wage(E.town(),420)*35//100)end
local a3=aK[g]and aK[g][1]or g=='eye'and'eyes'if a3 then cT({'237','237'},di.name(a3),di.word(b,a3),aR and(G(aR)..' ')or'')else cT({'238','238'},a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g})end
if b.job and E.unfit(b.job.tier,a.st.towns[b.job.town],b.job.plot)then E.lose({'239','239'})end
if ky and not lP()then aS('maimed',{tr=g})end
return g
end
zOo[34]=function(Q,k)if a.Body and a.Body.hurt then return a.Body.hurt(Q)end
E.fx({health=-M(k,P(0,S().health-6))},'war')end
zOo[35]=function(c,g)local b,A=S(),dc()local c3=y.wage(c,420)*(g=='blind'and 16 or 8)//5
local dj=g~='blind'and A.vet
local aX=(g=='arm'and d(-8395)or g=='leg'and d(-8396)or d(-8397))..(dj and d(-8398)or a.money(c3))
local am=nP(g=='blind'and 300 or 180)or not dj and b.cash<c3 and ah(d(-4297),a.money(c3))return{'b',aX,function()iq(g=='blind'and 300 or 180)if dj then local i=fz();c3=M(c3,P(0,a.st.towns[i[1]].gov));if i[1]~=c.id then a.pay(i,{c.id,'gov'},c3,'care')end
else a.pay('hero',{c.id,'gov'},c3,'care')end
if g=='blind'then
if dZ(a.year()>=1970 and 93 or 75)then
A.cat=nil
di.set(b,'eyes',1,true)cT({'23F','23F'})a.note(d(-8400))
else a.note(d(-8401))end
return
end
di.give(b,aK[g][1])a.note(g=='arm'and d(-8402)
or d(-8403))end,nil,am or nil}end
zOo[36]=function(oH)local b,A=S(),dc()local r=oH and ky()if r then r.called=true end
if A.f then
if oH and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,ai(3),a.st.day+21,true end
return d(-8404)end
if b.mayor then return d(-8405)end
if b.jail then return d(-8406)end
local a5=E.age()if a5<18 then if r then r.called=nil end;return d(-8407)end
if a5>50 then return b.sex==2 and d(-1927)or d(-1928)end
if di.able(b,'army')then
return d(-8408)..d(-8409)..d(-8410)end
local C=b.job
if C then
E.settle(C)
C.wn=0
b.job=nil
end
A.f={r=A.mil or b.edu>=3 and 3 or 1,n=1,sum=0,q=ai(3),at=a.st.day+21,job=oH and C or nil,nat=J.natOf(E.town()),town=b.town,war=oH or nil}b.army=true
cT(oH and{'23R','23R'}or{'23S','23S'})
if oH then s.home('front')end
return d(-8404)end
zOo[37]=function()local b=S()b.health,b.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
zOo[38]=function(bG)local b,A=S(),dc()local x=A.f
if not x then return end
local lI=x.r>=4
local f1=bG>=78 and 3 or bG>=52 and 2 or bG>=28 and 1 or 0
local d7=lI and 0 or f1==0 and 3 or f1==1 and ai(2)or f1==2 and ai(2)-1 or 0
local F={G(ak:get('ends')[(lI and 5 or 1)+f1])}x.sum,x.n,x.q,x.at=x.sum+f1,x.n+1,ai(3),a.st.day+21
A.dr=M(100,A.dr+5+f1*2)E.fx({mood=-8})if not lI then
E.fx({health=-M(d7*14,P(0,b.health-12))},'war')if d7>=3 and dZ(a.year()<1943 and 14 or 9)then
cT({'23T','23T'})return hb()end
if dZ(d7>=3 and 55 or d7==2 and 14 or d7==1 and 3 or 0)then
local g=kG.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[ai(10)],true)if g then F[#F+1]=d(-8414)..' '..G(Cc(g))..d(-8415);x.home=true end
elseif d7>=3 then
F[#F+1]=d(-8416)jr(ai(2)==1 and'cut'or'ribs',0)end
if f1>0 and d7<2 and dZ(20)then x.med=P(x.med or 0,2)end
if d7>=3 and not x.home and ai(2)==1 then x.home=true end
elseif f1==0 and dZ(5)then
cT({'23X','23X'})return hb()end
if f1==3 then x.med=P(x.med or 0,lI and 3 or 1)end
if f1>=2 and x.r~=3 and x.r~=5 and dZ(f1==3 and 75 or 35)then
x.r=x.r+1
F[#F+1]=d(-8418)..G(gW(x.r))..'.'
elseif f1==3 and x.r==3 and b.edu>=2 and ai(3)==1 then
x.r=4
F[#F+1]=d(-8419)end
if x.n>3 or x.home then x.over=true end
local r=A.w
if r then r.tilt=W(r.tilt+(f1*2-3)*(lI and 6 or 2)*(x.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
zOo[39]=function()local A=dc()local x=A.f
local lI=x.r>=4
local cv=W(x.n-(A.dr>=45 and 1 or 0),1,3)fS(lI and'command'or'soldier',{id='front',lv=cv,hard=true,base=56+(lI and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-cv*6},FI)
end
zOo[40]=function()local b,A=S(),dc()local x=A.f
A.mil=P(A.mil or 0,x.r)b5(fz(x.nat),(30+x.r*15)*R,'army')A.vet={y=a.year(),m=x.med or A.vet and A.vet.m or 0}if x.med then
A.dr=M(100,A.dr+4)bf(b.town,x.med*5)cT({'23a','23a'},gW(x.r),ak:get('med')[x.med])
else cT({'23b','23b'},gW(x.r))end
local C=x.job
local c=C and a.st.towns[C.town]local bt
if x.pro and not x.home and not kG.any()then
x.war,x.over,x.med=nil,nil,nil
bt=d(-8422)
else
hL()if x.pro then bt=d(-8423)end
if C and C.town==b.town and y.isOpen(c,C.plot)and not E.unfit(C.tier,c,C.plot)then
C.miss=0;b.job=C
bt=d(-8424)end
end
if A.w then A.w.called=true end
if A.pen and not A.seen1 then
for B,g in ipairs{'blind','leg','arm','eye'}do if cz(g)then A.seen1=true;aS('maimed',{tr=g});break end end
end
a.save()s.home('hero')
if bt then a.note(bt)end
end
zOo[41]=function()local b,A=S(),dc()local ky=A.f.war
hL()A.mil=nil
cT({'23f','23f'})s.home('hero')if not ky then
bf(b.town,-4)return a.note(d(-8319))
end
if dZ(48+p(3)*6+p(6)*4)then
bf(b.town,-10)a.note(d(-8426))
else
if not iG('desert')then bf(b.town,-20);b.traits=b.traits or{};b.traits.record=true end
a.note(d(-8427))end
end
zOo[42]=function(bG)local A=dc()local x=A.f
A.dr=M(100,A.dr+1+bG//34)
local l=bG>=70 and d(-8428)or bG>=35 and d(-8429)
or d(-8430)if x and bG>=60 and x.r<3 and A.dr>=x.r*30 and dZ(15)then
x.r=x.r+1
l=l..' '..d(-8418)..G(gW(x.r))..'.'
end
a.note(l..' '..d(-8431)..A.dr..'.')end
zOo[43]=function(t,h,m,r,b)local H=m+b-28
t:polyline({h,m+62,h+82,m+48,h+172,m+56,h+272,m+44,h+372,m+54,h+r,m+46})for g=0,2 do for u=0,3 do vp(t,h+316+g*44+u*5,m+38-u*9-g*3,5+u*2,4+u)end end
t:polyline({h+112,m+22,h+120,m+14,h+128,m+20,h+136,m+14,h+144,m+22})
for g=0,3 do
local i=h+246+g*52
t:line(i,H-52,i+20,H-92);t:line(i+20,H-52,i,H-92);t:line(i-8,H-66,i+52,H-76);t:line(i-8,H-80,i+52,H-64)end
for n=0,2 do for g=0,6 do vp(t,h+240+g*30+n%2*14,H-9-n*17,15,8)end end
t:polyline({h+10,H-48,h+56,H-84,h+102,H-48});t:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for g=0,1 do
local i,e=h+136+g*52,H-22-g*4
t:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})t:rect(i-7,e,15,10);t:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for u=0,2 do t:line(h,H+u,h+r,H+u)end
for g=1,22 do t:line(h+g*20,H+5,h+g*20-12,H+26)end
end
zOo[44]=function(c,g,oB)local b,A=S(),dc()local k=M(9,A.rr[g]+1)local aB,c0=AV(c,g,k),zn(c,g)fS('fight',{kind=g,n=k,lv=2+k,base=Bf(g,k)},function(bG)local gI,uY=bG>=50,bG>=82 or bG<18
local hd={c.id,'folk'}
local l
iq(120,22);A.rlast=a.st.day
if g<3 then bf(c.id,gI and 3 or 1)end
A.dr=M(100,A.dr+(gI and 3 or 1))local u4=M((100-bG)*26//100*qO[g][2]//100,P(0,b.health-6))E.fx({health=-u4},'work')if gI then
A.rw=A.rw+1;A.rr[g]=M(9,A.rr[g]+1)local ca=b5(g==3 and hd or{c.id,c0=='drink'and'biz'or'gov'},aB,'prize')+b5(hd,oB,'bet')
A.rwon=A.rwon+ca
E.fx({mood=12})l=(uY and d(-8466)or d(-8467))..d(-8468)..a.money(ca)..'.'if k==9 and not A.rch[g]then
A.rch[g]=true
cT(g==3 and{'24L','24L'}or{'24M','24M'},ak:get('kind')[g][1])l=l..d(-8471)end
else
A.rl=A.rl+1
if A.rr[g]>0 and ai(2)==1 then A.rr[g]=A.rr[g]-1 end
eo(hd,oB,'bet')local ca=g<3 and b5({c.id,c0=='drink'and'biz'or'gov'},aB*3//10,'prize')or 0
l=(uY and d(-8472)or d(-8473))..(ca>0 and d(-8474)..a.money(ca)..'.'or'')
if uY and dZ(20+k*3+(g==3 and 20 or 0))then
jr(({'ribs','head','arm'})[ai(3)],8)l=l..' '..d(-8475)end
end
if u4>0 then l=l..d(-8476)..u4..'.'end
if g==3 and dZ(10-p(6)*2)then
if not iG('fights')then eo({c.id,'gov'},20*R,'fine')end
l=l..d(-8477)end
cT({'{1}, {2}: {3}.','{1}, {2}: {3}.'},ak:get('kind')[g][1],ak:get('foe')[k][1],gI and{'24U','24U'}or{'24V','24V'})
a.save()a.note(l)end)end
zOo[45]=function(e)local l,k=e.sk*50,0
for B,A in ipairs(e.m)do k=k+A.sk end
if#e.m>0 then l=l+k*30//#e.m+e.tie*20 else l=l+e.sk*15 end
return W(l//1000,0,10)end
zOo[46]=function(e)
local i,e4=0,0
for z,c in ipairs(a.st.towns)do
local f=y.pop(c)local r=f<150 and 1 or f<1500 and 2 or 3
i,e4=i+(e.pop[z]or 0)*r,e4+r
end
e.f=e4>0 and i//(e4*10)or 0
return e.f
end
zOo[47]=function(x)return x>=60 and d(-8493)or x>=35 and d(-8494)or x>=15 and d(-8495)or x>=4 and d(-8496)or d(-8497)
end
zOo[48]=function(l)return'«'..G(ak:get('ta')[l.a])..' '..G(ak:get('tb')[l.b])..'»'end
zOo[49]=function(e)local an
for B,l in ipairs(e.songs)do if not an or l.q*10+l.h>an.q*10+an.h then an=l end end
return an
end
zOo[50]=function(c,eK)if eK[5]==''then return 0 end
for c0 in eK[5]:gmatch('%S+')do if y.has(c,c0)then return y.find(c,c0)[1]end end
end
zOo[51]=function(e,c,g,eK)local f=e.pop[c.id]or 0
local k=g==1 and eK[2]//2 or eK[2]*W(300+f*8//10-(g-2)*70,60,1000)//1000
if e.last[c.id]and a.st.day-e.last[c.id]<28 then k=k*45//100 end
return P(3,M(k,y.pop(c)//4))end
zOo[52]=function(e,c,g,eK)local b=S()if#e.songs<2 then return d(-8498)end
if e.last[c.id]and a.st.day-e.last[c.id]<3 then return d(-8499)end
if(e.pop[c.id]or 0)<eK[6]*10 then return d(-8500)..eK[6]..d(-8501)..(e.pop[c.id]or 0)//10 ..'.'end
if b.cash<eK[3]*R then return d(-8502)..a.money(eK[3]*R)..'.'end
if a.st.min>780 then return d(-8503)end
return nP(180,26)end
zOo[53]=function(e,c,g)local b=S()local eK=ak:get('hall')[g]local k,cv=yu(e,c,g,eK),mM(e)local an=al(e)fS('gig',{hall=g,crowd=k,level=cv,base=34+cv*5+p(5)*3+(an and an.q or 0)},function(bG)
local _,z=a.st.day,c.id
local aG=e.last[z]and _-e.last[z]<28
eo({z,eK[8]},eK[3]*R,'rent')local ca=k*eK[4]*R//100*(g==1 and bG*16//10 or 40+bG*8//10)//100
local ck=b5({z,'folk'},ca*10//(10+#e.m*2),'concert')local cq=bG*(6+g*4)//10*(aG and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bG<30 and 40 or 0)
iq(180,26)E.fx({mood=bG*22//100-10})o3(e,z,cq)if cq>0 then
for B,n in ipairs(J.roadsOf(z))do o3(e,n[1]==z and n[2]or n[1],cq*3//10)end
end
e.last[z],e.n,e.best=_,e.n+1,P(e.best,k)pP(e,bG>50 and 6 or-4)e.sk=M(100,e.sk+2)for B,l in ipairs(e.songs)do l.h=M(100,l.h+l.q*bG//100*eK[7]//2)end
if cq>20 then bf(z,cq//30)end
local l=(bG>75 and d(-8504)or bG>50 and d(-8505)or bG>30 and d(-8506)or d(-8507))..'. '..G(ak:get(bG>50 and'good'or'bad')[ai(5)])..' '..d(-8508)..k..d(-8509)..a.money(ck)..d(-8510)..(cq>=0 and'+'or'')..cq//10 ..d(-8511)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=_
local g1=0
for o,v in pairs(e.tour)do if _-v>70 then e.tour[o]=nil else g1=g1+1 end end
if g1>=5 then
e.tour={}local q_=b5('world',(20+bV(e)*4)*R,'concert')for o in pairs(e.pop)do o3(e,o,50)end
cT({'250','250'})
l=l..' '..d(-8513)..a.money(q_)..d(-8514)end
bV(e)cT({'253','253'},eK[1],k,'+'..a.money(ck))
a.save()a.note(l)end)end
zOo[54]=function(e)iq(120,14);e.reh=a.st.day
e.sk=M(100,e.sk+(e.sk<50 and 2 or 1))e.tie=W(e.tie+5+ai(4),0,100);pP(e,1)for B,A in ipairs(e.m)do if ai(3)==1 then A.sk=M(100,A.sk+1)end end
a.note(#e.m==0 and d(-8516)or d(-8517)..e.tie..'.')
end
zOo[55]=function(e,g)local b=S()iq(180,18);e.wr=a.st.day
local l={a=ai(10),b=ai(12),k=g,h=0,q=W(3+e.sk//16+(p(4)+p(6))//2+math.abs(b.mood-55)//15+ai(4)-3,1,10)}if#e.songs>=8 then
local r=1
for j,D in ipairs(e.songs)do if D.q<e.songs[r].q then r=j end end
table.remove(e.songs,r)end
e.songs[#e.songs+1]=l
e.sk=M(100,e.sk+1)a.note(b2(l)..': '..(l.q>=9 and d(-8518)or l.q>=6 and d(-8519)or l.q>=4 and d(-8520)or d(-8521)))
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
e.recs[#e.recs+1]={a=l.a,b=l.b,q=N*5//#e.songs+mM(e)*5,w=40}
if#e.recs>4 then table.remove(e.recs,1)end
cT({'25F','25F'})a.note(d(-8528)..b2(l)..d(-8529))
end
zOo[58]=function(e,c)local F,hk={},a.st.day//28
for g=1,3 do
local n=a.hash(a.st.seed,c.id*71+g*13,hk,31)local A={f=n%2==1,n=n//2%12+1,s=n//24%16+1,i=n//400%7+1,sk=15+n//2800%60,h=70,age=20+n//170000%30}local cL
for B,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then cL=true end end
if not cL then F[#F+1]=A end
end
return F
end
zOo[59]=function(e,g)table.remove(e.m,g);e.tie=P(5,e.tie-10)end
zOo[60]=function(j)local l=ak:get('style')[j];return a.year()>=l[2]and a.year()<=l[3]end
zOo[61]=function(i)return ak:get(i.k or'draft')end
zOo[62]=function(w,i)local l=G(w)if l:find('[{$]')then
local aA=i.m
local k=aA and a.People.name(aA)or i.tr and a.cap(G(Cc(i.tr)))..d(-8415)or i.c and a.money(i.c)or''
l=l:gsub('{n}',k):gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return aA and aA.f and m or h end)l=l:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*R)end)end
return l
end
zOo[63]=function()local r=dc().w
if r then r.called=true end
if dZ(45+p(6)*8+p(3)*4)then return end
iG('dodge')return G(ak:get('draft').o[2].alt)..' '..un(true)end
zOo[64]=function()local r=ky();if r then r.called,r.run,r.side=true,a.st.day+10,J.natOf(E.town())end end
zOo[65]=function(i)local A=dc()b5({S().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for g=1,3 do A.rr[g]=P(0,A.rr[g]-1)end
end
zOo[66]=function(i)local A=dc()A.rlast=a.st.day
if dZ(38+p(1)*6+p(3)*4)then b5({S().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end
zOo[67]=function()local e=lE();return e~=nil and ai(10)<=mM(e)+2 end
zOo[68]=function(i)local e=lE()for g,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then a3(e,g);break end end
end
zOo[69]=function(i,j)
local D=a7(i).o[j]a.Self.deed(D.mark)local n=D.sp and DQ[D.sp](i)if type(n)=='string'then return n end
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
local x,N=bV(e),0
for g=#e.recs,1,-1 do
local n=e.recs[g]
N=N+n.q*(20+x*9)*n.w//400*R//100
n.w=n.w-1
if n.w<=0 then table.remove(e.recs,g)end
end
e.roy=N
if N>0 then b5('world',N,'record')end
for B,l in ipairs(e.songs)do l.h=P(0,l.h-1)end
if#e.m>0 then
local kj=999
for B,v in pairs(e.last)do kj=M(kj,_-v)end
if kj>35 then pP(e,-4)end
for g=#e.m,1,-1 do
if e.m[g].h<=10 then
cT({'25-','25-'},a.People.pairs(e.m[g]))a3(e,g)end
end
end
if e.n>0 and _>=e.next and not b.army and not b.jail and aj.waiting()==0 then
e.next=_+21+ai(21)local u=wF[ai(#wF)]local g,ry=u:match('^([%w_]+):?(%a*)$')if g~=e.sc and(#e.m>0 or not ry:find('g'))and(x>=8 or not ry:find('b'))and(a.year()>=1924 or ry~='r')then
e.sc=g
local A=e.m[1]and e.m[ai(#e.m)]aS(g,ry:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
end
do
local a,bg,by,c4,e3,gy,k_,tS,y=Sim.coldEnv[7209]()
zOo[72]=function(u)local m=a.year();return m>=u[2]and(u[3]==0 or m<=u[3])end
zOo[73]=function(c,z,kt)c.rul=c.rul or{}c.rul[z]=a.st.day
y.touch(c)if not kt then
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
local yL=m>=1919 and m<=1933 and bg(q.seed,c.nat or 1,9001)%3==0
if yL and not by(c,'dry')then tS(c,'dry',not c.cap)elseif not yL and by(c,'dry')then k_(c,'dry')end
local n=bg(q.seed,c.id,m,9002)%100
local u=e3[bg(q.seed,c.id,m,9003)%#e3+1]if n<8 and u[1]~='dry'and gy(u)and not by(c,u[1])then tS(c,u[1],true)elseif n>=95 and c.rul then
for B,gF in ipairs(e3)do local z=gF[1];if c.rul[z]and z~='dry'then k_(c,z);break end end
end
end
end
end
end
do
local BD,BX,Bt,C1,Ch,E,G,I,J,M,P,R,V,W,a,aJ,bg,bm,by,d,dC,dI,d_,da,fS,gN,hM,hx,ih,iz,kx,lq,mc,pF,pJ,q0,qU,s,tt,wD,xz,y,zZz=Sim.coldEnv[7210]()
zOo[76]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[77]=function(z,eF,bQ)local h3=a.Games
if h3 and h3[z]then return h3[z](eF,bQ)end
bQ(W(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
zOo[78]=function(w)return w.name and G(w.name)or w.kind=='car'and d(-8663)or w.kind=='cart'and d(-8664)or d(-8665)end
zOo[79]=function(bn)local mg=a.Law;return mg and mg.wanted and mg.wanted(bn)end
zOo[80]=function(r,h)local q,b=a.st,a.st.hero
local l=''if h.t then q.min=W(q.min+h.t,0,a.DAY-1);r.road=r.road+h.t end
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
zOo[81]=function(h)local l={}local function r(w,gn,fy)if w and w~=0 then l[#l+1]=d(gn,fy)..' '..(w>0 and'+'or'')..w end end
r(h.t,'минут','minutes');r(h.e,'бодрость','energy');r(h.h,'здоровье','health');r(h.s,'сытость','food')if h.c then l[#l+1]=(h.c>0 and'+'or'')..a.money(h.c*R)end
r(h.r,'еда в запасе','food in store');r(h.k,'состояние машины','vehicle')return l[1]and' ('..table.concat(l,', ')..')'or''
end
zOo[82]=function(r)return r.at or hM(r)[5][r.i]end
zOo[83]=function(r)return r.d==1 and#hM(r)[5]or 1 end
zOo[84]=function(r)return J.owner(dC(r))==a.st.hero.town end
zOo[85]=function(r)return math.abs(da(r)-r.i)+r.rest end
zOo[86]=function(r)local b=a.st.hero
local af=J.route(b.town,r.to,'foot')local n=af and af.legs[1]if not n then return false end
for g,p in ipairs(a.st.roads)do if p==n then r.r=g end end
r.d=n[1]==b.town and 1 or-1
r.i=r.d==1 and 1 or#n[5]local b6=0
for B,p in ipairs(af.legs)do b6=b6+p[3]end
r.rest=(b6-n[3])//J.KM
return true
end
zOo[87]=function(as,z)local b=a.st.hero
xz.id=z
for B,n in ipairs(J.roadsOf(b.town))do
if n[1]==as or n[2]==as then V.by.go.run(b,E.town(),nil,{to=as,mode=xz});return end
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
zOo[90]=function(r)local j,u=r.i+r.d,da(r)local g,k=hx(r,j),0
while(u-j)*r.d>=0 and hx(r,j)==g do k=k+1;j=j+r.d end
return G(iz[g])..d(-8778)..P(1,k)..((u-j)*r.d>=0 and d(-8779)..G(iz[hx(r,j)])or d(-8780))end
zOo[91]=function(r,g)local cY=hM(r)[5][r.i+r.d]local ez=hx(r,r.i+r.d)local o=J.raw(cY)
local zw=o=='h'or o=='H'or o=='m'local w=r.m=='ride'and ih()if not w then
local aF=(zw and 100 or o=='f'and 85 or 75)*tt[ez]//100
local u=E.tire(ez==4 and 3 or 2,true)if g==2 then return aF*7//10,P(1,u*3//2),3+(zw and 4 or 0)+wD[ez],0 end
return aF,u,ez==5 and 3 or 0,0
end
local kS=w.kind=='car'local aF=(w.mins or kS and 12 or 30)*(g==2 and 75 or g==3 and 130 or 100)//100*tt[ez]//100
local fA=2+wD[ez]//2
fA=(g==2 and fA*(80+C1[ez])//100 or g==3 and fA*4//10 or fA)+(w.cond<4 and 4 or 0)return aF,g==2 and 2 or 1,fA,kS and(g==2 and 2 or 1)or 0
end
zOo[92]=function(r,aR)local q,b=a.st,a.st.hero
q.way=nil
local C=r.job
if C and b.town==C[5]then
local cH=r.road-C[2]local k=cH<=0 and C[1]or cH<=60 and C[1]//2 or 0
k=W(k,0,P(0,q.towns[C[4]].folk))if k>0 then a.pay({C[4],'folk'},'hero',k,'parcel')end
aR=(aR and aR..' 'or'')..(k==0 and d(-8781)or cH>0 and d(-8782)..a.money(k)..'.'or d(-8783)..a.money(k)..'.')
end
pJ()a.save()s.home('place')if aR then a.note(aR)end
end
zOo[93]=function(bn,aH)local q,b=a.st,a.st.hero
q.way,zZz.f60=nil,nil
if b.town~=aH then qU(aH,'law')end
pJ()s.home('place')a.note(d(-8784))
local mg=a.Law
local x=mg and(mg.border or mg.arrest)if x then x(bn,aH)else
local d6=M(b.cash,50*R)if d6>0 then a.pay('hero',{aH,'gov'},d6,'fine')end
E.fx({mood=-20})q.min=a.DAY-1
a.news({'29H','29H'},0,J.natName(bn),a.money(d6))
end
a.save()end
zOo[94]=function(A,as)local q,b=a.st,a.st.hero
if by()or as==b.town then return false end
if E.held(b)then return aJ(E.held(b))end
local w
if A=='ride'then
w=ih()if not w or w.cond<=0 then return aJ(d(-8786))end
if w.kind=='boat'then return aJ(d(-8787))end
local am=a.Things and a.Things.unable and a.Things.unable()if am then return aJ(am)end
end
local r={m=A,to=as,q=0,sp=1,road=0}if not Bt(r)then return aJ(d(-8788))end
q.way=r
local k=bm(r)if k>=4 then r.ask={k*10+a.rnd(2)*R,k*(w and(w.mins or w.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),b.town,as}end
s.home('way')return true
end
zOo[95]=function(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-8789))end
zOo[96]=function()local r=a.st.way
if not r or r.ev then return end
local w=r.m=='ride'and ih()if pF(r)then gN(r)elseif r.m=='ride'and not(w and w.cond>0 and(w.kind~='car'or(w.fuel or 0)>0))then r.m='foot';a.note(d(-8790))
else Ch(r)end
end
zOo[97]=function(g)local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local w
if r.m=='ride'then
w=ih()if not w or w.cond<=0 then return aJ(d(-8791))end
if w.kind=='car'and(w.fuel or 0)<=0 then return aJ(d(-8792))end
end
local cY=hM(r)[5][r.i+r.d]local gD,cb=J.nat(dC(r)),J.nat(cY)
if gD~=cb and gD>0 and cb>0 and r.pass~=cY then r.ev='b';return true end
local aF,u,fA,za=d_(r,g)if q.min+aF>a.DAY then return aJ(d(-8793))end
if b.energy-u<5 then return aJ(d(-8794))end
r.sp,r.ask=g,nil
r.road=r.road+aF;q.min=q.min+aF
b.energy=b.energy-u
E.fx({food=-(aF//40)})r.i=r.i+r.d
if w and za>0 then w.fuel=P(0,(w.fuel or 0)-za)end
local dN
if fA>0 and a.rnd(100)<=fA then
if w then
fS('drive',{v=w,pace=g},function(bG)
if bG>=50 then return end
w.cond=P(0,w.cond-2)a.note(w.cond==0 and d(-8791)or w.kind=='car'and d(-8795)or d(-8796))
end)else E.fx({health=-3},'road');if b.health<3 then b.health=3 end;dN=d(-8797)end
end
if r.i==da(r)then
local n=hM(r)local aH=r.d==1 and n[2]or n[1]if aH~=b.town then qU(aH,w and w.kind or'foot')end
if w and w.town then w.town=b.town end
if b.town==r.to or not Bt(r)then gN(r,dN);return true end
dN=(dN and dN..' 'or'')..d(-8798)..y.name(E.town())..'.'else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local k=w and 10+a.rnd(8)or a.rnd(10)if k==r.last then k=w and 11+(k-10)%8 or k%10+1 end
r.ev,r.last,r.q=k,k,0
end
end
if dN then a.note(dN)end
return true
end
zOo[98]=function(r)local o=J.raw(hM(r)[5][r.i+r.d])local k=W(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)
return k,k>=65 and d(-8799)or k>=42 and d(-8800)
or d(-8801)end
zOo[99]=function(r,g)local q,b=a.st,a.st.hero
local n=hM(r)local cY=n[5][r.i+r.d]local bn,bB=J.nat(cY),r.d==1 and n[2]or n[1]
if g==3 then return Ch(r)end
r.ev=nil
if g==1 then
q.min=M(a.DAY-1,q.min+15)if lq(bn)then return kx(bn,bB)end
r.pass=cY
return a.note(a.F(d(-8802),J.natName(bn)))
end
q.min=M(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=BD(r)then
r.pass=cY
return a.note(d(-8803))
end
if lq(bn)then return kx(bn,bB)end
local d6=M(b.cash,5*R)if d6>0 then a.pay('hero',{bB,'gov'},d6,'fine')end
r.pass=cY
a.note(a.F(d(-8804),a.money(d6)))
end
zOo[100]=function(g)local r,b=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return q0(r,g)end
local D=mc:get(r.ev)[g+1]local h=D[2]if(h.c or 0)<0 and b.cash<-h.c*R then return aJ(d(-8805))end
if(h.r or 0)<0 and b.stock<1 then return aJ(d(-8806))end
local dT=not D[4]or a.rnd(100)<=W(D[4][2]+E.q(D[4][1])*8,8,95)if not dT then h=D[5]end
r.ev=nil
a.note(G(dT and D[3]or D[6])..dI(r,h)..BX(h))
end
end
Sim.ov=zOo error('',0)
