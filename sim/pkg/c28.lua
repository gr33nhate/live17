local zOo={}
do
local E,J,M,S,a,a8,ae,ah,aj,d,dE,eC,fF,fR,ms,pW,rm,s,y,z0,zv=Sim.coldEnv[7206]()
zOo[1]=function(i,gA)local l=i.s=='death'and d(-7946)
or i.s=='life'and d(-7947)or d(-7948)..eC(i.s)..d(-7949)
return gA and l..d(-7950)or l
end
zOo[2]=function()local C=S().jail;return ah(d(-7952),C and ms(C.ch)or'')end
zOo[3]=function()local b=S()if b.food<85 then b.food=85 end
if b.clean<50 then b.clean=50 end
if b.ill and b.ill.sev==2 then b.ill.sev,b.ill.len=1,b.ill.days+5 end
E.night('jail')end
zOo[4]=function(k)local b=S()local function tV()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e)end
for B=1,M(k,14)do
if not b.jail or b.dead or aj.waiting()>0 then k=0 break end
zv()k=k-1
end
s.busy,s.busyGo=nil,nil
if b.dead then a.forget();ae('dead')elseif k>0 and b.jail and aj.waiting()==0 and ctx and ctx.after and pcall(ctx.after,ctx,30,tV)then s.busy,s.busyGo=d(-7956),tV
else a.save()end
s.redraw()end
tV()end
zOo[5]=function(e,l)e[#e+1]={'img',30,function(B,h,m)s.bold(h,m+4,l,20)end}end
zOo[6]=function(e,aE,bc)local q,b=a.st,S()local ex,e9,as=pW(aE)local v=aE.due-q.day
local function ad(w)e[#e+1]=w end
ad({'gap',8})ad({'note',d(-7965)..ms(aE.ch)..' · '..J.natName(aE.nat)})ad({'r',d(-7966),(ex>=e9 and eC(e9)or eC(ex)..' — '..eC(e9))..(e9<=30 and d(-7967)..a.money(aE.fine)or'')})
ad({'r',d(-58),y.name(q.towns[aE.court])})ad({'t',(as=='death'and d(-7968)or as=='life'and d(-7969)or d(-7970))..' · '
..(aE.absent and d(-7971)or not bc and d(-7972)or v>0 and d(-7973)..v..d(-1558)or d(-7974))})
if not aE.lawyer then
for gl=1,2 do
local k=fF(aE.days,35,25,gl==2)ad({'b',gl==2 and d(-7975)or d(-7976),function()a.pay('hero',{aE.court,'biz'},k,'lawyer')aE.lawyer=gl
end,a.money(k),b.cash<k and d(-7977)..a.money(k)..'.'or nil})
end
else ad({'t',aE.lawyer==2 and d(-7978)or d(-7979)})end
if not aE.speech then
ad({'b',d(-7980),function()
q.min,b.energy=q.min+120,b.energy-10
fR('plead',{id='own_case',lv=aE.days>1500 and 3 or aE.days>120 and 2 or 1,q=5,q2=4,plus=dE().lore//10},function(bG)aE.speech=bG>=85 and 26 or bG>=60 and 16 or bG>=35 and 6 or-6
a.note(aE.speech<0 and d(-7981)or d(-7982))
end)end,nil,b.energy<20 and d(-7983)or q.min+120>a.DAY and d(-466)or nil})end
ad({'s',d(-7984)..a8(z0(aE))..(aE.lawyer and d(-7985)or'')..((aE.speech or 0)>0 and d(-7986)or'')
..(rm(aE.town)>=10 and d(-7987)or'')..(dE().lore>=50 and d(-7988)or'')..(dE().terms>0 and d(-7989)or'')})end
end
do
local E,EY,Fw,H6,Iv,J,M,P,W,a,ac,ag,bh,bj,c3,cb,ci,d,gS,hr,jE,nM,y=Sim.coldEnv[7207]()
zOo[7]=function(bN,c,...)if a.Press and a.Press.note then a.Press.note('town',bN,c.id,...)else a.news(bN,c.id,...)end
end
zOo[8]=function(c)local b=a.st.hero;return a.Echo and b and not b.dead and b.town==c.id end
zOo[9]=function(c,n)local cR=c3:get('res')for B,K in ipairs{'m','w','f'}do
local v=cR[K]local z=v[1]local cv=y.count(c,z)local k=hr(c,K)if cv==0 then
if K=='w'and k<60 and a.year()%2==0 then n[K]=k+1 elseif K=='f'and k<60 then n[K]=k+1 end
elseif k>0 then
k=P(0,k-cv+(K=='f'and 1 or 0))n[K]=k
if k<=0 then
gS(v[3],c,y.pair(c))for j=1,#c.plots do
local iS,f=y.at(c,j)if iS and iS.id==z and y.stageOf(f)~=2 then y.close(c,j,'dry')end
end
elseif k//cv<=2 and n.warn~=K then
n.warn=K
gS(v[4],c,y.pair(c))
if ci(c)then a.Echo.push('tl_warn',{})end
end
end
end
end
zOo[10]=function(c,n)local m=a.year()if n.sick or m-(n.sy or-99)<4 or y.pop(c)<30 then return end
local cC=jE(c)local tR,q5=cC and cC.care or 4,cC and cC.clean or 5
local aL=m<1900 and 60 or m<1930 and 40 or m<1950 and 22 or 8
if m>=1918 and m<=1920 then aL=300 end
local a8=aL*W(22-tR-q5,2,20)//12*(a.Rules and a.Rules.pct(c,'sick')or 100)//100
if bh(a.st.seed,c.id,m,8802)%1000>=a8 then return end
local O,bI=c3:get('sick'),{}for g,t in ipairs(O)do if m>=t[4]and m<=t[5]then bI[#bI+1]=g end end
if#bI==0 then return end
bj.outbreak(c,(m>=1918 and m<=1920)and 4 or bI[bh(a.st.seed,c.id,m,8803)%#bI+1])end
zOo[11]=function(c,g,aO)local n,m=ac(c),a.year()local cC=jE(c)local tR=cC and cC.care or 4
local O=c3:get('sick')local t=O[g]
n.sick,n.sk,n.sy=4+bh(a.st.seed,c.id,m,8804)%7,g,m
local jk=y.pop(c)*t[3]*(14-tR)//10000
if jk>0 then y.leave(c,jk);a.st.outside=P(0,a.st.outside-jk)end
if aO then gS({'1+u','1+u'},c,y.pair(c),t[1],y.pair(aO))
else gS(t[2],c,y.pair(c))end
if ci(c)then a.Echo.push('tl_sick',{})end
end
zOo[12]=function(c)local Y=a.st.civ and a.st.civ.of
if Y and Y.c==c.id then return end
local jI,f5=c.tax or 10,bj.lean(c)local v=f5==2 and 1 or f5==0 and(jI>10 and-1 or jI<10 and 1)or 0
if bh(a.st.seed,c.id,a.year(),8805)%4==0 then v=v+bh(a.st.seed,c.id,a.year(),8806)%3-1 end
c.tax=W(jI+v,6,16)if c.tax>jI and ci(c)then a.Echo.push('tl_tax',{})end
end
zOo[13]=function(c,n)return P(0,bh(a.st.seed,c.id,8810)%4-(n.died or 0))end
zOo[14]=function(c,n)local m,o=a.year(),y.scan(c)if o.res>0 and bh(a.st.seed,c.id,m,8814)%7==0 then
n.died=(n.died or 0)+1
bj.forced=true;y.leave(c,1);bj.forced=nil
a.st.outside=P(0,a.st.outside-1)end
local du=m-n.gone
local fb=bh(a.st.seed,c.id,m,8815)%100
local Q
if J.around(c,'f')>0 and hr(c,'w')>=20 then Q='sawmill'elseif J.around(c,'w')>0 and hr(c,'f')>=20 then Q='fishery'
elseif J.around(c,'p')>0 then Q='farm'else Q='workshop'end
local a8=2+(Q~='farm'and Q~='workshop'and 4 or 0)+(y.rail(c)and 3 or 0)if du>=5 and fb<a8 then
bj.allow=true
local j=y.build(c,ag.by[Q],true)for B=1,2 do y.build(c,ag.by.hut,true)end
bj.allow=nil
if j then
y.settle(c,8+bh(a.st.seed,c.id,m,8816)%6)n.gone,n.who,n.razed=nil,nil,nil
gS(c3:get('revive'),c,y.pair(c),a.lower(a.T(ag.list[ag.by[Q]].name)))end
return
end
if du>=20 and m>=1920 and not n.razed and fb>=95 then
local b=a.st.hero
for j=1,#c.plots do
local f=c.plots[j]if f>0 and y.stageOf(f)==2 and y.ownerOf(f)~=2 then c.plots[j]=0 end
end
y.touch(c)n.razed=m
gS(c3:get('raze'),c,y.pair(c))end
end
zOo[15]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
local n=ac(c)EY(c,n)if n.gone then Fw(c,n)end
if(c.red or 0)>=26 then
local bI
for j=#c.plots,1,-1 do
local g,f=y.at(c,j)if not bI and g and g.cat=='prod'and y.stageOf(f)==0 and y.ownerOf(f)~=2 and not((g.tags or''):find('food',1,true)and#y.find(c,'food')<2)then bI=j end
end
if bI then
local B,eO=bj.market(c)gS({'1-A','1-A'},c,y.pair(c),y.at(c,bI).name,
eO and a.F(d(-8139),y.name(eO))or'')y.close(c,bI,'bust')end
end
c.red=0
H6(c,n)Iv(c)end
end
zOo[16]=function(c,j,gT)if bj.gone(c)then return false end
local b=a.st.hero
local cC=jE(c)local i6=cC and cC.safe or 5
if a.rnd(100)>W(i6*5+(gT and-10 or 0),4,45)then return false end
local d5=M(b.cash,300+i6*120)local aU=y.ownerOf(c.plots[j])
if d5>0 then a.pay('hero',{c.id,aU==1 and'gov'or'biz'},d5,'fine')end
return a.F(a.T(c3:get('caught')[aU==1 and 1 or 2]),a.money(d5))end
zOo[17]=function(c,j)return a.lower(a.T(y.at(c,j).name))end
zOo[18]=function(b,c,B,j)
b.did['ruin'..c.id..':'..j]=a.st.day
local am=nM(c,j)if am then return am end
local n=ac(c)local bt=(n.ex or''):find(','..j..',',1,true)if not bt then n.ex=(n.ex or',')..j..',';if#n.ex>200 then n.ex=','..j..','end end
local gM,op=bj.gone(c),y.condOf(c.plots[j])==0
local O,N=c3:get('find'),0
local r={}for g,t in ipairs(O)do
local k=gM and t[2]or t[3]if bt and(t[1]=='coin'or t[1]=='tins'or t[1]=='letters')then k=0 end
if op and t[1]=='hurt'then k=k*2 end
r[g]=k;N=N+k
end
local fb,g=a.rnd(N),1
while fb>r[g]do fb=fb-r[g];g=g+1 end
local t,cK=O[g],''local bT=t[1]if bT=='coin'then
local k=(gM and 400 or 150)+a.rnd(gM and 1600 or 500)a.pay('world','hero',k,'find');cK=a.money(k)elseif bT=='tins'then b.stock=M(21,b.stock+3)elseif bT=='letters'then E.fx({mood=5});cK=(n.gone or a.year())-5-a.rnd(30)
elseif bT=='photo'then E.fx({mood=2})elseif bT=='hurt'then E.fx({health=g==8 and-8 or-14,mood=-3},'ruin')elseif bT=='tramp'then E.fx({mood=-1})end
return a.F(a.T(t[4]),y.at(c,j).name and a.T(y.at(c,j).name)or'',cK)end
zOo[19]=function(b,c,B,j)local am=nM(c,j,true)if am then E.night('street');return am..' '..d(-8144)end
local aa=cb(c,j)E.night('ruin')b.energy=M(b.energy,a.winter()and 55 or 75)E.fx({mood=-3,health=a.winter()and-2 or 0},'cold')return a.F(a.T(c3:get('night')[a.winter()and 2 or 1]),aa)end
zOo[20]=function(b,c)local n=a.st.tl and a.st.tl[c.id]if not(n and n.gone and n.who)then return d(-8146)end
if(n.vis or-99)>a.st.day-7 then return d(-8147)end
end
zOo[21]=function(b,c)local n=ac(c)n.vis=a.st.day
local dq={}for k in n.who:gmatch('%d+')do dq[#dq+1]=tonumber(k)end
local g=dq[a.st.day//7%#dq+1]E.fx({mood=6})if g==4 or g==2 then b.stock=M(21,b.stock+1)end
return a.T(c3:get('folk')[g][2])end
end
do
local A2,AJ,B_,Dz,E,Fq,G,J,M,P,R,S,W,a,a3,aJ,aK,aQ,ah,ai,aj,ak,al,aq,b0,b2,b6,bb,bg,cS,cy,d,dX,da,dg,eq,fR,fw,gW,hL,hc,iH,iq,jq,kF,kx,lC,lN,mK,nK,oY,p,pI,qH,s,ul,vn,wC,y,yp,zf=Sim.coldEnv[7208]()
zOo[22]=function(bN,...)if a.Press then a.Press.note('life',bN,0,...)else a.news(bN,0,...)end end
zOo[23]=function(c4,N,aP)if c4~='world'then N=M(N,P(0,a.st.towns[c4[1]][c4[2]]))end
if N>0 then a.pay(c4,'hero',N,aP)end
return N
end
zOo[24]=function(c4,N,aP)N=M(N,P(0,S().cash))if N>0 then a.pay('hero',c4,N,aP)end
return N
end
zOo[25]=function(bn)bn=bn or J.natOf(E.town())for z,c in ipairs(a.st.towns)do if c.cap and(c.nat or 1)==bn then return{z,'gov'}end end
return{1,'gov'}end
zOo[26]=function(Q)if a.Law then a.Law.crime(Q,S().town,0);return true end end
zOo[27]=function(aG,pi)a.st.min=a.st.min+aG
if pi then E.fx({energy=-pi})end
end
zOo[28]=function(z,i,bQ)local h3=a.Games and a.Games[z]if h3 then return h3(i,bQ)end
bQ(W(i.base+ai(41)-21,0,100))end
zOo[29]=function(e,z,k)local w=W((e.pop[z]or 0)+k,0,1000)e.pop[z]=w>0 and w or nil
end
zOo[30]=function(e,k)for B,A in ipairs(e.m)do A.h=W(A.h+k,0,100)end end
zOo[31]=function(c)local b=S()local z=b.town
a.Self.apply(c,{as={cash='_',pop='_',band='_',muz='_'}})if c.cash then
if c.cash>0 then b2({z,'folk'},c.cash*R,'scene')else eq({z,'biz'},-c.cash*R,'scene')end
end
local e=a.st.band
if e then
if c.pop then for g in pairs(e.pop)do oY(e,g,c.pop*10)end;oY(e,z,c.pop*10)end
if c.band then pI(e,c.band);e.tie=W(e.tie+c.band//2,0,100)end
if c.muz then e.sk=M(100,e.sk+c.muz)end
end
end
zOo[32]=function(g)local A=aK[g]or g=='eye'and{'eyes',2}if A then return dg.PARTS_WORD(A[1],A[2])end
local v=ak:get('maim')[g]return v and v[1]or a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g}end
zOo[33]=function(g,kx,aP)local b,A=S(),da()local c=b.traits
if not c then c={};b.traits=c end
local bQ
if g=='eye'then
local t=dg.get(b,'eyes')if t>=3 then return end
bQ=dg.set(b,'eyes',t>=2 and 3 or 2)
if t>=2 then g='blind'end
elseif aK[g]then bQ=dg.set(b,aK[g][1],aK[g][2])elseif not c[g]then c[g]=true;bQ=true end
if not bQ then return end
E.fx({health=-M(15,P(0,b.health-8)),mood=-25},kx and'war'or'ill')if kx then A.pen=P(A.pen or 0,y.wage(E.town(),420)*35//100)end
local a3=aK[g]and aK[g][1]or g=='eye'and'eyes'if a3 then cS({'237','237'},dg.name(a3),dg.word(b,a3),aP and(G(aP)..' ')or'')else cS({'238','238'},a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g})end
if b.job and E.unfit(b.job.tier,a.st.towns[b.job.town],b.job.plot)then E.lose({'239','239'})end
if kx and not lN()then aQ('maimed',{tr=g})end
return g
end
zOo[34]=function(Q,k)if a.Body and a.Body.hurt then return a.Body.hurt(Q)end
E.fx({health=-M(k,P(0,S().health-6))},'war')end
zOo[35]=function(c,g)local b,A=S(),da()local c2=y.wage(c,420)*(g=='blind'and 16 or 8)//5
local dh=g~='blind'and A.vet
local aX=(g=='arm'and d(-8395)or g=='leg'and d(-8396)or d(-8397))..(dh and d(-8398)or a.money(c2))
local am=nK(g=='blind'and 300 or 180)or not dh and b.cash<c2 and ah(d(-4297),a.money(c2))return{'b',aX,function()iq(g=='blind'and 300 or 180)if dh then local i=fw();c2=M(c2,P(0,a.st.towns[i[1]].gov));if i[1]~=c.id then a.pay(i,{c.id,'gov'},c2,'care')end
else a.pay('hero',{c.id,'gov'},c2,'care')end
if g=='blind'then
if dX(a.year()>=1970 and 93 or 75)then
A.cat=nil
dg.set(b,'eyes',1,true)cS({'23F','23F'})a.note(d(-8400))
else a.note(d(-8401))end
return
end
dg.give(b,aK[g][1])a.note(g=='arm'and d(-8402)
or d(-8403))end,nil,am or nil}end
zOo[36]=function(oE)local b,A=S(),da()local r=oE and kx()if r then r.called=true end
if A.f then
if oE and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,ai(3),a.st.day+21,true end
return d(-8404)end
if b.mayor then return d(-8405)end
if b.jail then return d(-8406)end
local a5=E.age()if a5<18 then if r then r.called=nil end;return d(-8407)end
if a5>50 then return b.sex==2 and d(-1927)or d(-1928)end
if dg.able(b,'army')then
return d(-8408)..d(-8409)..d(-8410)end
local C=b.job
if C then
E.settle(C)
C.wn=0
b.job=nil
end
A.f={r=A.mil or b.edu>=3 and 3 or 1,n=1,sum=0,q=ai(3),at=a.st.day+21,job=oE and C or nil,nat=J.natOf(E.town()),town=b.town,war=oE or nil}b.army=true
cS(oE and{'23R','23R'}or{'23S','23S'})
if oE then s.home('front')end
return d(-8404)end
zOo[37]=function()local b=S()b.health,b.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
zOo[38]=function(bG)local b,A=S(),da()local x=A.f
if not x then return end
local lG=x.r>=4
local fZ=bG>=78 and 3 or bG>=52 and 2 or bG>=28 and 1 or 0
local d7=lG and 0 or fZ==0 and 3 or fZ==1 and ai(2)or fZ==2 and ai(2)-1 or 0
local F={G(ak:get('ends')[(lG and 5 or 1)+fZ])}x.sum,x.n,x.q,x.at=x.sum+fZ,x.n+1,ai(3),a.st.day+21
A.dr=M(100,A.dr+5+fZ*2)E.fx({mood=-8})if not lG then
E.fx({health=-M(d7*14,P(0,b.health-12))},'war')if d7>=3 and dX(a.year()<1943 and 14 or 9)then
cS({'23T','23T'})return hc()end
if dX(d7>=3 and 55 or d7==2 and 14 or d7==1 and 3 or 0)then
local g=kF.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[ai(10)],true)if g then F[#F+1]=d(-8414)..' '..G(B_(g))..d(-8415);x.home=true end
elseif d7>=3 then
F[#F+1]=d(-8416)jq(ai(2)==1 and'cut'or'ribs',0)end
if fZ>0 and d7<2 and dX(20)then x.med=P(x.med or 0,2)end
if d7>=3 and not x.home and ai(2)==1 then x.home=true end
elseif fZ==0 and dX(5)then
cS({'23X','23X'})return hc()end
if fZ==3 then x.med=P(x.med or 0,lG and 3 or 1)end
if fZ>=2 and x.r~=3 and x.r~=5 and dX(fZ==3 and 75 or 35)then
x.r=x.r+1
F[#F+1]=d(-8418)..G(gW(x.r))..'.'
elseif fZ==3 and x.r==3 and b.edu>=2 and ai(3)==1 then
x.r=4
F[#F+1]=d(-8419)end
if x.n>3 or x.home then x.over=true end
local r=A.w
if r then r.tilt=W(r.tilt+(fZ*2-3)*(lG and 6 or 2)*(x.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
zOo[39]=function()local A=da()local x=A.f
local lG=x.r>=4
local cu=W(x.n-(A.dr>=45 and 1 or 0),1,3)fR(lG and'command'or'soldier',{id='front',lv=cu,hard=true,base=56+(lG and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-cu*6},Fq)
end
zOo[40]=function()local b,A=S(),da()local x=A.f
A.mil=P(A.mil or 0,x.r)b2(fw(x.nat),(30+x.r*15)*R,'army')A.vet={y=a.year(),m=x.med or A.vet and A.vet.m or 0}if x.med then
A.dr=M(100,A.dr+4)bg(b.town,x.med*5)cS({'23a','23a'},gW(x.r),ak:get('med')[x.med])
else cS({'23b','23b'},gW(x.r))end
local C=x.job
local c=C and a.st.towns[C.town]local bs
if x.pro and not x.home and not kF.any()then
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
for B,g in ipairs{'blind','leg','arm','eye'}do if cy(g)then A.seen1=true;aQ('maimed',{tr=g});break end end
end
a.save()s.home('hero')
if bs then a.note(bs)end
end
zOo[41]=function()local b,A=S(),da()local kx=A.f.war
hL()A.mil=nil
cS({'23f','23f'})s.home('hero')if not kx then
bg(b.town,-4)return a.note(d(-8319))
end
if dX(48+p(3)*6+p(6)*4)then
bg(b.town,-10)a.note(d(-8426))
else
if not iH('desert')then bg(b.town,-20);b.traits=b.traits or{};b.traits.record=true end
a.note(d(-8427))end
end
zOo[42]=function(bG)local A=da()local x=A.f
A.dr=M(100,A.dr+1+bG//34)
local l=bG>=70 and d(-8428)or bG>=35 and d(-8429)
or d(-8430)if x and bG>=60 and x.r<3 and A.dr>=x.r*30 and dX(15)then
x.r=x.r+1
l=l..' '..d(-8418)..G(gW(x.r))..'.'
end
a.note(l..' '..d(-8431)..A.dr..'.')end
zOo[43]=function(u,h,m,r,b)local H=m+b-28
u:polyline({h,m+62,h+82,m+48,h+172,m+56,h+272,m+44,h+372,m+54,h+r,m+46})for g=0,2 do for t=0,3 do vn(u,h+316+g*44+t*5,m+38-t*9-g*3,5+t*2,4+t)end end
u:polyline({h+112,m+22,h+120,m+14,h+128,m+20,h+136,m+14,h+144,m+22})
for g=0,3 do
local i=h+246+g*52
u:line(i,H-52,i+20,H-92);u:line(i+20,H-52,i,H-92);u:line(i-8,H-66,i+52,H-76);u:line(i-8,H-80,i+52,H-64)end
for n=0,2 do for g=0,6 do vn(u,h+240+g*30+n%2*14,H-9-n*17,15,8)end end
u:polyline({h+10,H-48,h+56,H-84,h+102,H-48});u:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for g=0,1 do
local i,e=h+136+g*52,H-22-g*4
u:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})u:rect(i-7,e,15,10);u:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for t=0,2 do u:line(h,H+t,h+r,H+t)end
for g=1,22 do u:line(h+g*20,H+5,h+g*20-12,H+26)end
end
zOo[44]=function(c,g,oy)local b,A=S(),da()local k=M(9,A.rr[g]+1)local aC,c0=AJ(c,g,k),zf(c,g)fR('fight',{kind=g,n=k,lv=2+k,base=A2(g,k)},function(bG)local gG,uW=bG>=50,bG>=82 or bG<18
local he={c.id,'folk'}
local l
iq(120,22);A.rlast=a.st.day
if g<3 then bg(c.id,gG and 3 or 1)end
A.dr=M(100,A.dr+(gG and 3 or 1))local u2=M((100-bG)*26//100*qH[g][2]//100,P(0,b.health-6))E.fx({health=-u2},'work')if gG then
A.rw=A.rw+1;A.rr[g]=M(9,A.rr[g]+1)local b9=b2(g==3 and he or{c.id,c0=='drink'and'biz'or'gov'},aC,'prize')+b2(he,oy,'bet')
A.rwon=A.rwon+b9
E.fx({mood=12})l=(uW and d(-8466)or d(-8467))..d(-8468)..a.money(b9)..'.'if k==9 and not A.rch[g]then
A.rch[g]=true
cS(g==3 and{'24L','24L'}or{'24M','24M'},ak:get('kind')[g][1])l=l..d(-8471)end
else
A.rl=A.rl+1
if A.rr[g]>0 and ai(2)==1 then A.rr[g]=A.rr[g]-1 end
eq(he,oy,'bet')local b9=g<3 and b2({c.id,c0=='drink'and'biz'or'gov'},aC*3//10,'prize')or 0
l=(uW and d(-8472)or d(-8473))..(b9>0 and d(-8474)..a.money(b9)..'.'or'')
if uW and dX(20+k*3+(g==3 and 20 or 0))then
jq(({'ribs','head','arm'})[ai(3)],8)l=l..' '..d(-8475)end
end
if u2>0 then l=l..d(-8476)..u2..'.'end
if g==3 and dX(10-p(6)*2)then
if not iH('fights')then eq({c.id,'gov'},20*R,'fine')end
l=l..d(-8477)end
cS({'{1}, {2}: {3}.','{1}, {2}: {3}.'},ak:get('kind')[g][1],ak:get('foe')[k][1],gG and{'24U','24U'}or{'24V','24V'})
a.save()a.note(l)end)end
zOo[45]=function(e)local l,k=e.sk*50,0
for B,A in ipairs(e.m)do k=k+A.sk end
if#e.m>0 then l=l+k*30//#e.m+e.tie*20 else l=l+e.sk*15 end
return W(l//1000,0,10)end
zOo[46]=function(e)
local i,fv=0,0
for z,c in ipairs(a.st.towns)do
local f=y.pop(c)local r=f<150 and 1 or f<1500 and 2 or 3
i,fv=i+(e.pop[z]or 0)*r,fv+r
end
e.f=fv>0 and i//(fv*10)or 0
return e.f
end
zOo[47]=function(x)return x>=60 and d(-8493)or x>=35 and d(-8494)or x>=15 and d(-8495)or x>=4 and d(-8496)or d(-8497)
end
zOo[48]=function(l)return'«'..G(ak:get('ta')[l.a])..' '..G(ak:get('tb')[l.b])..'»'end
zOo[49]=function(e)local as
for B,l in ipairs(e.songs)do if not as or l.q*10+l.h>as.q*10+as.h then as=l end end
return as
end
zOo[50]=function(c,eL)if eL[5]==''then return 0 end
for c0 in eL[5]:gmatch('%S+')do if y.has(c,c0)then return y.find(c,c0)[1]end end
end
zOo[51]=function(e,c,g,eL)local f=e.pop[c.id]or 0
local k=g==1 and eL[2]//2 or eL[2]*W(300+f*8//10-(g-2)*70,60,1000)//1000
if e.last[c.id]and a.st.day-e.last[c.id]<28 then k=k*45//100 end
return P(3,M(k,y.pop(c)//4))end
zOo[52]=function(e,c,g,eL)local b=S()if#e.songs<2 then return d(-8498)end
if e.last[c.id]and a.st.day-e.last[c.id]<3 then return d(-8499)end
if(e.pop[c.id]or 0)<eL[6]*10 then return d(-8500)..eL[6]..d(-8501)..(e.pop[c.id]or 0)//10 ..'.'end
if b.cash<eL[3]*R then return d(-8502)..a.money(eL[3]*R)..'.'end
if a.st.min>780 then return d(-8503)end
return nK(180,26)end
zOo[53]=function(e,c,g)local b=S()local eL=ak:get('hall')[g]local k,cu=yp(e,c,g,eL),mK(e)local as=al(e)fR('gig',{hall=g,crowd=k,level=cu,base=34+cu*5+p(5)*3+(as and as.q or 0)},function(bG)
local Z,z=a.st.day,c.id
local ay=e.last[z]and Z-e.last[z]<28
eq({z,eL[8]},eL[3]*R,'rent')local b9=k*eL[4]*R//100*(g==1 and bG*16//10 or 40+bG*8//10)//100
local ci=b2({z,'folk'},b9*10//(10+#e.m*2),'concert')local cp=bG*(6+g*4)//10*(ay and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bG<30 and 40 or 0)
iq(180,26)E.fx({mood=bG*22//100-10})oY(e,z,cp)if cp>0 then
for B,n in ipairs(J.roadsOf(z))do oY(e,n[1]==z and n[2]or n[1],cp*3//10)end
end
e.last[z],e.n,e.best=Z,e.n+1,P(e.best,k)pI(e,bG>50 and 6 or-4)e.sk=M(100,e.sk+2)for B,l in ipairs(e.songs)do l.h=M(100,l.h+l.q*bG//100*eL[7]//2)end
if cp>20 then bg(z,cp//30)end
local l=(bG>75 and d(-8504)or bG>50 and d(-8505)or bG>30 and d(-8506)or d(-8507))..'. '..G(ak:get(bG>50 and'good'or'bad')[ai(5)])..' '..d(-8508)..k..d(-8509)..a.money(ci)..d(-8510)..(cp>=0 and'+'or'')..cp//10 ..d(-8511)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=Z
local g1=0
for o,v in pairs(e.tour)do if Z-v>70 then e.tour[o]=nil else g1=g1+1 end end
if g1>=5 then
e.tour={}local qT=b2('world',(20+b6(e)*4)*R,'concert')for o in pairs(e.pop)do oY(e,o,50)end
cS({'250','250'})
l=l..' '..d(-8513)..a.money(qT)..d(-8514)end
b6(e)cS({'253','253'},eL[1],k,'+'..a.money(ci))
a.save()a.note(l)end)end
zOo[54]=function(e)iq(120,14);e.reh=a.st.day
e.sk=M(100,e.sk+(e.sk<50 and 2 or 1))e.tie=W(e.tie+5+ai(4),0,100);pI(e,1)for B,A in ipairs(e.m)do if ai(3)==1 then A.sk=M(100,A.sk+1)end end
a.note(#e.m==0 and d(-8516)or d(-8517)..e.tie..'.')
end
zOo[55]=function(e,g)local b=S()iq(180,18);e.wr=a.st.day
local l={a=ai(10),b=ai(12),k=g,h=0,q=W(3+e.sk//16+(p(4)+p(6))//2+math.abs(b.mood-55)//15+ai(4)-3,1,10)}if#e.songs>=8 then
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
cS({'25F','25F'})a.note(d(-8528)..b0(l)..d(-8529))
end
zOo[58]=function(e,c)local F,hl={},a.st.day//28
for g=1,3 do
local n=a.hash(a.st.seed,c.id*71+g*13,hl,31)local A={f=n%2==1,n=n//2%12+1,s=n//24%16+1,i=n//400%7+1,sk=15+n//2800%60,h=70,age=20+n//170000%30}local cL
for B,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then cL=true end end
if not cL then F[#F+1]=A end
end
return F
end
zOo[59]=function(e,g)table.remove(e.m,g);e.tie=P(5,e.tie-10)end
zOo[60]=function(j)local l=ak:get('style')[j];return a.year()>=l[2]and a.year()<=l[3]end
zOo[61]=function(i)return ak:get(i.k or'draft')end
zOo[62]=function(w,i)local l=G(w)if l:find('[{$]')then
local aB=i.m
local k=aB and a.People.name(aB)or i.tr and a.cap(G(B_(i.tr)))..d(-8415)or i.c and a.money(i.c)or''
l=l:gsub('{n}',k):gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return aB and aB.f and m or h end)l=l:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*R)end)end
return l
end
zOo[63]=function()local r=da().w
if r then r.called=true end
if dX(45+p(6)*8+p(3)*4)then return end
iH('dodge')return G(ak:get('draft').o[2].alt)..' '..ul(true)end
zOo[64]=function()local r=kx();if r then r.called,r.run,r.side=true,a.st.day+10,J.natOf(E.town())end end
zOo[65]=function(i)local A=da()b2({S().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for g=1,3 do A.rr[g]=P(0,A.rr[g]-1)end
end
zOo[66]=function(i)local A=da()A.rlast=a.st.day
if dX(38+p(1)*6+p(3)*4)then b2({S().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end
zOo[67]=function()local e=lC();return e~=nil and ai(10)<=mK(e)+2 end
zOo[68]=function(i)local e=lC()for g,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then a3(e,g);break end end
end
zOo[69]=function(i,j)
local D=bb(i).o[j]a.Self.deed(D.mark)local n=D.sp and Dz[D.sp](i)if type(n)=='string'then return n end
if n==false then
if D.fx2 then aq(D.fx2)end
return aJ(D.alt,i)end
if D[2]then aq(D[2])end
return D[3]and aJ(D[3],i)or nil
end
zOo[70]=function(g,i)i=i or{}i.k=g
return aj.push('army'..#ak:get(g).o,i)end
zOo[71]=function(b,e)local Z=a.st.day
for o,w in pairs(e.pop)do
local k=w>50 and w*985//1000 or w-2
e.pop[o]=k>5 and k or nil
end
local x,N=b6(e),0
for g=#e.recs,1,-1 do
local n=e.recs[g]
N=N+n.q*(20+x*9)*n.w//400*R//100
n.w=n.w-1
if n.w<=0 then table.remove(e.recs,g)end
end
e.roy=N
if N>0 then b2('world',N,'record')end
for B,l in ipairs(e.songs)do l.h=P(0,l.h-1)end
if#e.m>0 then
local kh=999
for B,v in pairs(e.last)do kh=M(kh,Z-v)end
if kh>35 then pI(e,-4)end
for g=#e.m,1,-1 do
if e.m[g].h<=10 then
cS({'25-','25-'},a.People.pairs(e.m[g]))a3(e,g)end
end
end
if e.n>0 and Z>=e.next and not b.army and not b.jail and aj.waiting()==0 then
e.next=Z+21+ai(21)local t=wC[ai(#wC)]local g,rt=t:match('^([%w_]+):?(%a*)$')if g~=e.sc and(#e.m>0 or not rt:find('g'))and(x>=8 or not rt:find('b'))and(a.year()>=1924 or rt~='r')then
e.sc=g
local A=e.m[1]and e.m[ai(#e.m)]aQ(g,rt:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
end
do
local a,bh,bz,c3,e2,gw,kY,tN,y=Sim.coldEnv[7209]()
zOo[72]=function(t)local m=a.year();return m>=t[2]and(t[3]==0 or m<=t[3])end
zOo[73]=function(c,z,i_)c.rul=c.rul or{}c.rul[z]=a.st.day
y.touch(c)if not i_ then
local r=c3:get(z)if a.Press and a.Press.note then a.Press.note('town',r[5],c.id,y.pair(c))else a.news(r[5],c.id,y.pair(c))end
end
end
zOo[74]=function(c,z)if c.rul then c.rul[z]=nil;if not next(c.rul)then c.rul=nil end end
y.touch(c)end
zOo[75]=function()local q=a.st
if not q or not q.towns then return end
local m=a.year()local Y=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if not(Y and Y.c==c.id)and y.pop(c)>=60 then
local yF=m>=1919 and m<=1933 and bh(q.seed,c.nat or 1,9001)%3==0
if yF and not bz(c,'dry')then tN(c,'dry',not c.cap)elseif not yF and bz(c,'dry')then kY(c,'dry')end
local n=bh(q.seed,c.id,m,9002)%100
local t=e2[bh(q.seed,c.id,m,9003)%#e2+1]if n<8 and t[1]~='dry'and gw(t)and not bz(c,t[1])then tN(c,t[1],true)elseif n>=95 and c.rul then
for B,gD in ipairs(e2)do local z=gD[1];if c.rul[z]and z~='dry'then kY(c,z);break end end
end
end
end
end
end
do
local B3,BK,Bg,Bq,CN,E,G,I,J,M,P,R,W,X,a,aJ,bh,bm,bz,c8,d,dC,dI,dY,fR,gL,hM,hx,ih,iz,kv,lo,ma,pC,py,qN,qU,s,to,wA,xx,y,zZz=Sim.coldEnv[7210]()
zOo[76]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[77]=function(z,eG,bQ)local h3=a.Games
if h3 and h3[z]then return h3[z](eG,bQ)end
bQ(W(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
zOo[78]=function(w)return w.name and G(w.name)or w.kind=='car'and d(-8663)or w.kind=='cart'and d(-8664)or d(-8665)end
zOo[79]=function(bn)local me=a.Law;return me and me.wanted and me.wanted(bn)end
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
zOo[81]=function(h)local l={}local function r(w,d_,dT)if w and w~=0 then l[#l+1]=d(d_,dT)..' '..(w>0 and'+'or'')..w end end
r(h.t,'минут','minutes');r(h.e,'бодрость','energy');r(h.h,'здоровье','health');r(h.s,'сытость','food')if h.c then l[#l+1]=(h.c>0 and'+'or'')..a.money(h.c*R)end
r(h.r,'еда в запасе','food in store');r(h.k,'состояние машины','vehicle')return l[1]and' ('..table.concat(l,', ')..')'or''
end
zOo[82]=function(r)return r.at or hM(r)[5][r.i]end
zOo[83]=function(r)return r.d==1 and#hM(r)[5]or 1 end
zOo[84]=function(r)return J.owner(dC(r))==a.st.hero.town end
zOo[85]=function(r)return math.abs(c8(r)-r.i)+r.rest end
zOo[86]=function(r)local b=a.st.hero
local af=J.route(b.town,r.to,'foot')local n=af and af.legs[1]if not n then return false end
for g,p in ipairs(a.st.roads)do if p==n then r.r=g end end
r.d=n[1]==b.town and 1 or-1
r.i=r.d==1 and 1 or#n[5]local b3=0
for B,p in ipairs(af.legs)do b3=b3+p[3]end
r.rest=(b3-n[3])//J.KM
return true
end
zOo[87]=function(ar,z)local b=a.st.hero
xx.id=z
for B,n in ipairs(J.roadsOf(b.town))do
if n[1]==ar or n[2]==ar then X.by.go.run(b,E.town(),nil,{to=ar,mode=xx});return end
end
b.town=ar;b.seen[ar]=true
end
zOo[88]=function()I.center,I.sel,I.big=E.town().cells[1],nil,false
I.pin=I.center
end
zOo[89]=function(r,j)local n=bh(a.st.seed,a.st.day,r.r,(j or r.i)//3)%10
if n<6 then return 1 end
if a.winter()then return n<8 and 4 or n==8 and 5 or 3 end
return n<9 and 2 or 3
end
zOo[90]=function(r)local j,t=r.i+r.d,c8(r)local g,k=hx(r,j),0
while(t-j)*r.d>=0 and hx(r,j)==g do k=k+1;j=j+r.d end
return G(iz[g])..d(-8778)..P(1,k)..((t-j)*r.d>=0 and d(-8779)..G(iz[hx(r,j)])or d(-8780))end
zOo[91]=function(r,g)local cZ=hM(r)[5][r.i+r.d]local eB=hx(r,r.i+r.d)local o=J.raw(cZ)
local zo=o=='h'or o=='H'or o=='m'local w=r.m=='ride'and ih()if not w then
local aG=(zo and 100 or o=='f'and 85 or 75)*to[eB]//100
local t=E.tire(eB==4 and 3 or 2,true)if g==2 then return aG*7//10,P(1,t*3//2),3+(zo and 4 or 0)+wA[eB],0 end
return aG,t,eB==5 and 3 or 0,0
end
local kR=w.kind=='car'local aG=(w.mins or kR and 12 or 30)*(g==2 and 75 or g==3 and 130 or 100)//100*to[eB]//100
local fy=2+wA[eB]//2
fy=(g==2 and fy*(80+CN[eB])//100 or g==3 and fy*4//10 or fy)+(w.cond<4 and 4 or 0)return aG,g==2 and 2 or 1,fy,kR and(g==2 and 2 or 1)or 0
end
zOo[92]=function(r,aP)local q,b=a.st,a.st.hero
q.way=nil
local C=r.job
if C and b.town==C[5]then
local cI=r.road-C[2]local k=cI<=0 and C[1]or cI<=60 and C[1]//2 or 0
k=W(k,0,P(0,q.towns[C[4]].folk))if k>0 then a.pay({C[4],'folk'},'hero',k,'parcel')end
aP=(aP and aP..' 'or'')..(k==0 and d(-8781)or cI>0 and d(-8782)..a.money(k)..'.'or d(-8783)..a.money(k)..'.')
end
pC()a.save()s.home('place')if aP then a.note(aP)end
end
zOo[93]=function(bn,aH)local q,b=a.st,a.st.hero
q.way,zZz.gv0=nil,nil
if b.town~=aH then qN(aH,'law')end
pC()s.home('place')a.note(d(-8784))
local me=a.Law
local x=me and(me.border or me.arrest)if x then x(bn,aH)else
local d5=M(b.cash,50*R)if d5>0 then a.pay('hero',{aH,'gov'},d5,'fine')end
E.fx({mood=-20})q.min=a.DAY-1
a.news({'29H','29H'},0,J.natName(bn),a.money(d5))
end
a.save()end
zOo[94]=function(A,ar)local q,b=a.st,a.st.hero
if bz()or ar==b.town then return false end
local w
if A=='ride'then
w=ih()if not w or w.cond<=0 then return aJ(d(-8786))end
if w.kind=='boat'then return aJ(d(-8787))end
local am=a.Things and a.Things.unable and a.Things.unable()if am then return aJ(am)end
end
local r={m=A,to=ar,q=0,sp=1,road=0}if not Bg(r)then return aJ(d(-8788))end
q.way=r
local k=bm(r)if k>=4 then r.ask={k*10+a.rnd(2)*R,k*(w and(w.mins or w.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),b.town,ar}end
s.home('way')return true
end
zOo[95]=function(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-8789))end
zOo[96]=function()local r=a.st.way
if not r or r.ev then return end
local w=r.m=='ride'and ih()
if py(r)then gL(r)elseif r.m=='ride'and not(w and w.cond>0 and(w.kind~='car'or(w.fuel or 0)>0))then r.m='foot';a.note(d(-8790))else B3(r)end
end
zOo[97]=function(g)local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local w
if r.m=='ride'then
w=ih()if not w or w.cond<=0 then return aJ(d(-8791))end
if w.kind=='car'and(w.fuel or 0)<=0 then return aJ(d(-8792))end
end
local cZ=hM(r)[5][r.i+r.d]local gB,ca=J.nat(dC(r)),J.nat(cZ)if gB~=ca and gB>0 and ca>0 and r.pass~=cZ then r.ev='b';return true end
local aG,t,fy,y2=dY(r,g)if q.min+aG>a.DAY then return aJ(d(-8793))end
if b.energy-t<5 then return aJ(d(-8794))end
r.sp,r.ask=g,nil
r.road=r.road+aG;q.min=q.min+aG
b.energy=b.energy-t
E.fx({food=-(aG//40)})r.i=r.i+r.d
if w and y2>0 then w.fuel=P(0,(w.fuel or 0)-y2)end
local dM
if fy>0 and a.rnd(100)<=fy then
if w then
fR('drive',{v=w,pace=g},function(bG)if bG>=50 then return end
w.cond=P(0,w.cond-2)a.note(w.cond==0 and d(-8791)
or w.kind=='car'and d(-8795)or d(-8796))end)else E.fx({health=-3},'road');if b.health<3 then b.health=3 end;dM=d(-8797)end
end
if r.i==c8(r)then
local n=hM(r)local aH=r.d==1 and n[2]or n[1]if aH~=b.town then qN(aH,w and w.kind or'foot')end
if w and w.town then w.town=b.town end
if b.town==r.to or not Bg(r)then gL(r,dM);return true end
dM=(dM and dM..' 'or'')..d(-8798)..y.name(E.town())..'.'
else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local k=w and 10+a.rnd(8)or a.rnd(10)if k==r.last then k=w and 11+(k-10)%8 or k%10+1 end
r.ev,r.last,r.q=k,k,0
end
end
if dM then a.note(dM)end
return true
end
zOo[98]=function(r)local o=J.raw(hM(r)[5][r.i+r.d])
local k=W(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)return k,k>=65 and d(-8799)or k>=42 and d(-8800)
or d(-8801)end
zOo[99]=function(r,g)local q,b=a.st,a.st.hero
local n=hM(r)local cZ=n[5][r.i+r.d]local bn,bB=J.nat(cZ),r.d==1 and n[2]or n[1]
if g==3 then return B3(r)end
r.ev=nil
if g==1 then
q.min=M(a.DAY-1,q.min+15)if lo(bn)then return kv(bn,bB)end
r.pass=cZ
return a.note(a.F(d(-8802),J.natName(bn)))
end
q.min=M(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=Bq(r)then
r.pass=cZ
return a.note(d(-8803))
end
if lo(bn)then return kv(bn,bB)end
local d5=M(b.cash,5*R)if d5>0 then a.pay('hero',{bB,'gov'},d5,'fine')end
r.pass=cZ
a.note(a.F(d(-8804),a.money(d5)))
end
zOo[100]=function(g)local r,b=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return qU(r,g)end
local D=ma:get(r.ev)[g+1]local h=D[2]if(h.c or 0)<0 and b.cash<-h.c*R then return aJ(d(-8805))end
if(h.r or 0)<0 and b.stock<1 then return aJ(d(-8806))end
local d6=not D[4]or a.rnd(100)<=W(D[4][2]+E.q(D[4][1])*8,8,95)if not d6 then h=D[5]end
r.ev=nil
a.note(G(d6 and D[3]or D[6])..dI(r,h)..BK(h))
end
end
Sim.ov=zOo error('',0)
