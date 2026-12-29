local zOo={}
do
local Ae,E,G,J,M,N,S,X,a,ae,ah,aj,ba,d,dI,dM,eG,eZ,fU,fk,my,nv,p,p7,ru,s,xm,y,zG=Sim.coldEnv[7207]()
zOo[1]=function(ar)local b,cn,F=S(),dI(),''local C=b.jail
for g,w in pairs(ar)do
if g=='resp'or g=='guard'or g=='dig'then if C then C[g]=X(C[g]+w,0,100)end
elseif g=='days'then if C and not C.kind then C.left,C.total=N(1,C.left+w),N(1,C.total+w)end
elseif g=='cash'then a.pay('world','hero',w,'prison')elseif g=='lore'then cn.lore=M(100,cn.lore+w)end
end
a.Self.apply(ar,{as={cash='_',resp='_',guard='_',dig='_',days='_'},floor=8})if b.health<8 then b.health=8 end
for j=1,5,2 do
local w=ar[xm[j]]if w and C then F=F..G(xm[j+1])..(w>0 and'+'or'')..w..'.'end
end
return F
end
zOo[2]=function(i)local F={}for j,D in ipairs(nv:get(i.k).o)do
F[j]={D[1],function()local n,c=D[2],D.test
if c and a.rnd(100)>c[1]+p(c[2])*c[3]+(c[4]and p(c[4])*c[5]or 0)then n=D[3]end
return G(n[2])..dM(n[1])end}end
return F
end
zOo[3]=function(i)local aD=fk.case(i.n)return(ah(d(-7937),
aD and my(aD.ch)or''):gsub('{([^{}|]*)|([^{}|]*)}',S().sex==2 and'%2'or'%1'))end
zOo[4]=function(i)local b,aD=S(),fk.case(i.n)or{}local D={{{'1y2','1y2'},function()if aD.speech or aD.lawyer then return d(-7939)end
aD.speech=a.rnd(100)<=25+p(5)*10+p(4)*6 and 8 or-6
return aD.speech>0 and d(-7940)or d(-7941)
end},{{'1y6','1y6'},function()aD.plea='guilty'return d(-7943)
end}}local i0=aD.sum or 0
if i0>0 and b.cash*2>=i0 then
D[3]={function()return d(-7944)..a.money(M(b.cash,i0))end,function()a.pay('hero',{aD.town,'gov'},M(b.cash,i0),'fine')aD.plea,aD.grand,aD.sum='back',nil,0
return d(-7945)end}end
return D
end
zOo[5]=function(i,gE)local l=i.s=='death'and d(-7946)
or i.s=='life'and d(-7947)or d(-7948)..eG(i.s)..d(-7949)
return gE and l..d(-7950)or l
end
zOo[6]=function()local C=S().jail;return ah(d(-7952),C and my(C.ch)or'')end
zOo[7]=function()local b=S()if b.food<85 then b.food=85 end
if b.clean<50 then b.clean=50 end
if b.ill and b.ill.sev==2 then b.ill.sev,b.ill.len=1,b.ill.days+5 end
E.night('jail')end
zOo[8]=function(k)local b=S()local function t_()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e)end
for B=1,M(k,14)do
if not b.jail or b.dead or aj.waiting()>0 then k=0 break end
zG()k=k-1
end
s.busy,s.busyGo=nil,nil
if b.dead then a.forget();ae('dead')elseif k>0 and b.jail and aj.waiting()==0 and ctx and ctx.after and pcall(ctx.after,ctx,30,t_)then s.busy,s.busyGo=d(-7956),t_
else a.save()end
s.redraw()end
t_()end
zOo[9]=function(e,l)e[#e+1]={'img',30,function(B,h,m)s.bold(h,m+4,l,20)end}end
zOo[10]=function(e,aD,bj)local q,b=a.st,S()local eB,fe,al=p7(aD)local v=aD.due-q.day
local function ad(w)e[#e+1]=w end
ad({'gap',8})ad({'note',d(-7965)..my(aD.ch)..' · '..J.natName(aD.nat)})ad({'r',d(-7966),(eB>=fe and eG(fe)or eG(eB)..' — '..eG(fe))..(fe<=30 and d(-7967)..a.money(aD.fine)or'')})
ad({'r',d(-58),y.name(q.towns[aD.court])})ad({'t',(al=='death'and d(-7968)or al=='life'and d(-7969)or d(-7970))..' · '
..(aD.absent and d(-7971)or not bj and d(-7972)or v>0 and d(-7973)..v..d(-1558)or d(-7974))})
if not aD.lawyer then
for gq=1,2 do
local k=eZ(aD.days,35,25,gq==2)ad({'b',gq==2 and d(-7975)or d(-7976),function()a.pay('hero',{aD.court,'biz'},k,'lawyer')aD.lawyer=gq
end,a.money(k),b.cash<k and d(-7977)..a.money(k)..'.'or nil})
end
else ad({'t',aD.lawyer==2 and d(-7978)or d(-7979)})end
if not aD.speech then
ad({'b',d(-7980),function()
q.min,b.energy=q.min+120,b.energy-10
fU('plead',{id='own_case',lv=aD.days>1500 and 3 or aD.days>120 and 2 or 1,q=5,q2=4,plus=dI().lore//10},function(bI)aD.speech=bI>=85 and 26 or bI>=60 and 16 or bI>=35 and 6 or-6
a.note(aD.speech<0 and d(-7981)or d(-7982))
end)end,nil,b.energy<20 and d(-7983)or q.min+120>a.DAY and d(-466)or nil})end
ad({'s',d(-7984)..ba(Ae(aD))..(aD.lawyer and d(-7985)or'')..((aD.speech or 0)>0 and d(-7986)or'')
..(ru(aD.town)>=10 and d(-7987)or'')..(dI().lore>=50 and d(-7988)or'')..(dI().terms>0 and d(-7989)or'')})end
end
do
local E,FS,Fk,IR,It,J,M,N,X,a,ac,ag,b9,bi,bk,c5,cl,d,hu,ii,jL,nT,y=Sim.coldEnv[7208]()
zOo[11]=function(bO,c,...)if a.Press and a.Press.note then a.Press.note('town',bO,c.id,...)else a.news(bO,c.id,...)end
end
zOo[12]=function(c)local b=a.st.hero;return a.Echo and b and not b.dead and b.town==c.id end
zOo[13]=function(c,n)local cS=c5:get('res')for B,K in ipairs{'m','w','f'}do
local v=cS[K]local z=v[1]local cw=y.count(c,z)local k=hu(c,K)if cw==0 then
if K=='w'and k<60 and a.year()%2==0 then n[K]=k+1 elseif K=='f'and k<60 then n[K]=k+1 end
elseif k>0 then
k=N(0,k-cw+(K=='f'and 1 or 0))n[K]=k
if k<=0 then
ii(v[3],c,y.pair(c))for j=1,#c.plots do
local iV,f=y.at(c,j)if iV and iV.id==z and y.stageOf(f)~=2 then y.close(c,j,'dry')end
end
elseif k//cw<=2 and n.warn~=K then
n.warn=K
ii(v[4],c,y.pair(c))
if cl(c)then a.Echo.push('tl_warn',{})end
end
end
end
end
zOo[14]=function(c,n)local m=a.year()if n.sick or m-(n.sy or-99)<4 or y.pop(c)<30 then return end
local cC=jL(c)local tX,kZ=cC and cC.care or 4,cC and cC.clean or 5
local aM=m<1900 and 60 or m<1930 and 40 or m<1950 and 22 or 8
if m>=1918 and m<=1920 then aM=300 end
local ba=aM*X(22-tX-kZ,2,20)//12*(a.Rules and a.Rules.pct(c,'sick')or 100)//100
if bi(a.st.seed,c.id,m,8802)%1000>=ba then return end
local P,bK=c5:get('sick'),{}for g,u in ipairs(P)do if m>=u[4]and m<=u[5]then bK[#bK+1]=g end end
if#bK==0 then return end
bk.outbreak(c,(m>=1918 and m<=1920)and 4 or bK[bi(a.st.seed,c.id,m,8803)%#bK+1])end
zOo[15]=function(c,g,aQ)local n,m=ac(c),a.year()local cC=jL(c)local tX=cC and cC.care or 4
local P=c5:get('sick')local u=P[g]
n.sick,n.sk,n.sy=4+bi(a.st.seed,c.id,m,8804)%7,g,m
local jo=y.pop(c)*u[3]*(14-tX)//10000
if jo>0 then y.leave(c,jo);a.st.outside=N(0,a.st.outside-jo)end
if aQ then ii({'1+u','1+u'},c,y.pair(c),u[1],y.pair(aQ))
else ii(u[2],c,y.pair(c))end
if cl(c)then a.Echo.push('tl_sick',{})end
end
zOo[16]=function(c)local Y=a.st.civ and a.st.civ.of
if Y and Y.c==c.id then return end
local jP,ga=c.tax or 10,bk.lean(c)local v=ga==2 and 1 or ga==0 and(jP>10 and-1 or jP<10 and 1)or 0
if bi(a.st.seed,c.id,a.year(),8805)%4==0 then v=v+bi(a.st.seed,c.id,a.year(),8806)%3-1 end
c.tax=X(jP+v,6,16)if c.tax>jP and cl(c)then a.Echo.push('tl_tax',{})end
end
zOo[17]=function(c,n)return N(0,bi(a.st.seed,c.id,8810)%4-(n.died or 0))end
zOo[18]=function(c,n)local m,o=a.year(),y.scan(c)if o.res>0 and bi(a.st.seed,c.id,m,8814)%7==0 then
n.died=(n.died or 0)+1
bk.forced=true;y.leave(c,1);bk.forced=nil
a.st.outside=N(0,a.st.outside-1)end
local dz=m-n.gone
local fg=bi(a.st.seed,c.id,m,8815)%100
local Q
if J.around(c,'f')>0 and hu(c,'w')>=20 then Q='sawmill'elseif J.around(c,'w')>0 and hu(c,'f')>=20 then Q='fishery'
elseif J.around(c,'p')>0 then Q='farm'else Q='workshop'end
local ba=2+(Q~='farm'and Q~='workshop'and 4 or 0)+(y.rail(c)and 3 or 0)if dz>=5 and fg<ba then
bk.allow=true
local j=y.build(c,ag.by[Q],true)for B=1,2 do y.build(c,ag.by.hut,true)end
bk.allow=nil
if j then
y.settle(c,8+bi(a.st.seed,c.id,m,8816)%6)n.gone,n.who,n.razed=nil,nil,nil
ii(c5:get('revive'),c,y.pair(c),a.lower(a.T(ag.list[ag.by[Q]].name)))end
return
end
if dz>=20 and m>=1920 and not n.razed and fg>=95 then
local b=a.st.hero
for j=1,#c.plots do
local f=c.plots[j]if f>0 and y.stageOf(f)==2 and y.ownerOf(f)~=2 then c.plots[j]=0 end
end
y.touch(c)n.razed=m
ii(c5:get('raze'),c,y.pair(c))end
end
zOo[19]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
local n=ac(c)Fk(c,n)if n.gone then FS(c,n)end
if(c.red or 0)>=26 then
local bK
for j=#c.plots,1,-1 do
local g,f=y.at(c,j)if not bK and g and g.cat=='prod'and y.stageOf(f)==0 and y.ownerOf(f)~=2 and not((g.tags or''):find('food',1,true)and#y.find(c,'food')<2)then bK=j end
end
if bK then
local B,eS=bk.market(c)ii({'1-A','1-A'},c,y.pair(c),y.at(c,bK).name,
eS and a.F(d(-8139),y.name(eS))or'')y.close(c,bK,'bust')end
end
c.red=0
It(c,n)IR(c)end
end
zOo[20]=function(c,j,gV)if bk.gone(c)then return false end
local b=a.st.hero
local cC=jL(c)local i8=cC and cC.safe or 5
if a.rnd(100)>X(i8*5+(gV and-10 or 0),4,45)then return false end
local ec=M(b.cash,300+i8*120)local aK=y.ownerOf(c.plots[j])
if ec>0 then a.pay('hero',{c.id,aK==1 and'gov'or'biz'},ec,'fine')end
return a.F(a.T(c5:get('caught')[aK==1 and 1 or 2]),a.money(ec))end
zOo[21]=function(c,j)return a.lower(a.T(y.at(c,j).name))end
zOo[22]=function(b,c,B,j)
b.did['ruin'..c.id..':'..j]=a.st.day
local an=nT(c,j)if an then return an end
local n=ac(c)local bx=(n.ex or''):find(','..j..',',1,true)if not bx then n.ex=(n.ex or',')..j..',';if#n.ex>200 then n.ex=','..j..','end end
local f8,ox=bk.gone(c),y.condOf(c.plots[j])==0
local P,O=c5:get('find'),0
local r={}for g,u in ipairs(P)do
local k=f8 and u[2]or u[3]if bx and(u[1]=='coin'or u[1]=='tins'or u[1]=='letters')then k=0 end
if ox and u[1]=='hurt'then k=k*2 end
r[g]=k;O=O+k
end
local fg,g=a.rnd(O),1
while fg>r[g]do fg=fg-r[g];g=g+1 end
local u,cJ=P[g],''local bV=u[1]if bV=='coin'then
local k=(f8 and 400 or 150)+a.rnd(f8 and 1600 or 500)a.pay('world','hero',k,'find');cJ=a.money(k)elseif bV=='tins'then b.stock=M(21,b.stock+3)elseif bV=='letters'then E.fx({mood=5});cJ=(n.gone or a.year())-5-a.rnd(30)
elseif bV=='photo'then E.fx({mood=2})elseif bV=='hurt'then E.fx({health=g==8 and-8 or-14,mood=-3},'ruin')elseif bV=='tramp'then E.fx({mood=-1})end
return a.F(a.T(u[4]),y.at(c,j).name and a.T(y.at(c,j).name)or'',cJ)end
zOo[23]=function(b,c,B,j)local an=nT(c,j,true)if an then E.night('street');return an..' '..d(-8144)end
local ab=b9(c,j)E.night('ruin')b.energy=M(b.energy,a.winter()and 55 or 75)E.fx({mood=-3,health=a.winter()and-2 or 0},'cold')return a.F(a.T(c5:get('night')[a.winter()and 2 or 1]),ab)end
zOo[24]=function(b,c)local n=a.st.tl and a.st.tl[c.id]if not(n and n.gone and n.who)then return d(-8146)end
if(n.vis or-99)>a.st.day-7 then return d(-8147)end
end
zOo[25]=function(b,c)local n=ac(c)n.vis=a.st.day
local du={}for k in n.who:gmatch('%d+')do du[#du+1]=tonumber(k)end
local g=du[a.st.day//7%#du+1]E.fx({mood=6})if g==4 or g==2 then b.stock=M(21,b.stock+1)end
return a.T(c5:get('folk')[g][2])end
end
do
local AY,Bi,Cf,DT,E,FM,G,J,M,N,R,S,X,a,a3,a8,aJ,aL,aS,ah,ai,aj,ak,am,ar,b3,b6,bW,bh,cT,cz,d,d4,de,dk,eu,fB,fU,gY,hO,he,iJ,iu,jv,kC,kL,lJ,lT,mO,nR,o6,p,pT,qS,s,up,vr,wG,y,yv,zp=Sim.coldEnv[7209]()
zOo[26]=function(bO,...)if a.Press then a.Press.note('life',bO,0,...)else a.news(bO,0,...)end end
zOo[27]=function(c6,O,aR)if c6~='world'then O=M(O,N(0,a.st.towns[c6[1]][c6[2]]))end
if O>0 then a.pay(c6,'hero',O,aR)end
return O
end
zOo[28]=function(c6,O,aR)O=M(O,N(0,S().cash))if O>0 then a.pay('hero',c6,O,aR)end
return O
end
zOo[29]=function(bq)bq=bq or J.natOf(E.town())for z,c in ipairs(a.st.towns)do if c.cap and(c.nat or 1)==bq then return{z,'gov'}end end
return{1,'gov'}end
zOo[30]=function(Q)if a.Law then a.Law.crime(Q,S().town,0);return true end end
zOo[31]=function(aF,ps)a.st.min=a.st.min+aF
if ps then E.fx({energy=-ps})end
end
zOo[32]=function(z,i,bR)local h6=a.Games and a.Games[z]if h6 then return h6(i,bR)end
bR(X(i.base+ai(41)-21,0,100))end
zOo[33]=function(e,z,k)local w=X((e.pop[z]or 0)+k,0,1000)e.pop[z]=w>0 and w or nil
end
zOo[34]=function(e,k)for B,A in ipairs(e.m)do A.h=X(A.h+k,0,100)end end
zOo[35]=function(c)local b=S()local z=b.town
a.Self.apply(c,{as={cash='_',pop='_',band='_',muz='_'}})if c.cash then
if c.cash>0 then b6({z,'folk'},c.cash*R,'scene')else eu({z,'biz'},-c.cash*R,'scene')end
end
local e=a.st.band
if e then
if c.pop then for g in pairs(e.pop)do o6(e,g,c.pop*10)end;o6(e,z,c.pop*10)end
if c.band then pT(e,c.band);e.tie=X(e.tie+c.band//2,0,100)end
if c.muz then e.sk=M(100,e.sk+c.muz)end
end
end
zOo[36]=function(g)local A=aL[g]or g=='eye'and{'eyes',2}if A then return dk.PARTS_WORD(A[1],A[2])end
local v=ak:get('maim')[g]return v and v[1]or a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g}end
zOo[37]=function(g,kC,aR)local b,A=S(),de()local c=b.traits
if not c then c={};b.traits=c end
local bR
if g=='eye'then
local u=dk.get(b,'eyes')if u>=3 then return end
bR=dk.set(b,'eyes',u>=2 and 3 or 2)
if u>=2 then g='blind'end
elseif aL[g]then bR=dk.set(b,aL[g][1],aL[g][2])elseif not c[g]then c[g]=true;bR=true end
if not bR then return end
E.fx({health=-M(15,N(0,b.health-8)),mood=-25},kC and'war'or'ill')if kC then A.pen=N(A.pen or 0,y.wage(E.town(),420)*35//100)end
local a3=aL[g]and aL[g][1]or g=='eye'and'eyes'if a3 then cT({'237','237'},dk.name(a3),dk.word(b,a3),aR and(G(aR)..' ')or'')else cT({'238','238'},a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g})end
if b.job and E.unfit(b.job.tier,a.st.towns[b.job.town],b.job.plot)then E.lose({'239','239'})end
if kC and not lT()then aS('maimed',{tr=g})end
return g
end
zOo[38]=function(Q,k)if a.Body and a.Body.hurt then return a.Body.hurt(Q)end
E.fx({health=-M(k,N(0,S().health-6))},'war')end
zOo[39]=function(c,g)local b,A=S(),de()local c4=y.wage(c,420)*(g=='blind'and 16 or 8)//5
local dm=g~='blind'and A.vet
local aY=(g=='arm'and d(-8395)or g=='leg'and d(-8396)or d(-8397))..(dm and d(-8398)or a.money(c4))
local an=nR(g=='blind'and 300 or 180)or not dm and b.cash<c4 and ah(d(-4297),a.money(c4))return{'b',aY,function()iu(g=='blind'and 300 or 180)if dm then local i=fB();c4=M(c4,N(0,a.st.towns[i[1]].gov));if i[1]~=c.id then a.pay(i,{c.id,'gov'},c4,'care')end
else a.pay('hero',{c.id,'gov'},c4,'care')end
if g=='blind'then
if d4(a.year()>=1970 and 93 or 75)then
A.cat=nil
dk.set(b,'eyes',1,true)cT({'23F','23F'})a.note(d(-8400))
else a.note(d(-8401))end
return
end
dk.give(b,aL[g][1])a.note(g=='arm'and d(-8402)
or d(-8403))end,nil,an or nil}end
zOo[40]=function(oK)local b,A=S(),de()local r=oK and kC()if r then r.called=true end
if A.f then
if oK and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,ai(3),a.st.day+21,true end
return d(-8404)end
if b.mayor then return d(-8405)end
if b.jail then return d(-8406)end
local a5=E.age()if a5<18 then if r then r.called=nil end;return d(-8407)end
if a5>50 then return b.sex==2 and d(-1927)or d(-1928)end
if dk.able(b,'army')then
return d(-8408)..d(-8409)..d(-8410)end
local C=b.job
if C then
E.settle(C)
C.wn=0
b.job=nil
end
A.f={r=A.mil or b.edu>=3 and 3 or 1,n=1,sum=0,q=ai(3),at=a.st.day+21,job=oK and C or nil,nat=J.natOf(E.town()),town=b.town,war=oK or nil}b.army=true
cT(oK and{'23R','23R'}or{'23S','23S'})
if oK then s.home('front')end
return d(-8404)end
zOo[41]=function()local b=S()b.health,b.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
zOo[42]=function(bI)local b,A=S(),de()local x=A.f
if not x then return end
local lM=x.r>=4
local f2=bI>=78 and 3 or bI>=52 and 2 or bI>=28 and 1 or 0
local ed=lM and 0 or f2==0 and 3 or f2==1 and ai(2)or f2==2 and ai(2)-1 or 0
local F={G(ak:get('ends')[(lM and 5 or 1)+f2])}x.sum,x.n,x.q,x.at=x.sum+f2,x.n+1,ai(3),a.st.day+21
A.dr=M(100,A.dr+5+f2*2)E.fx({mood=-8})if not lM then
E.fx({health=-M(ed*14,N(0,b.health-12))},'war')if ed>=3 and d4(a.year()<1943 and 14 or 9)then
cT({'23T','23T'})return he()end
if d4(ed>=3 and 55 or ed==2 and 14 or ed==1 and 3 or 0)then
local g=kL.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[ai(10)],true)if g then F[#F+1]=d(-8414)..' '..G(Cf(g))..d(-8415);x.home=true end
elseif ed>=3 then
F[#F+1]=d(-8416)jv(ai(2)==1 and'cut'or'ribs',0)end
if f2>0 and ed<2 and d4(20)then x.med=N(x.med or 0,2)end
if ed>=3 and not x.home and ai(2)==1 then x.home=true end
elseif f2==0 and d4(5)then
cT({'23X','23X'})return he()end
if f2==3 then x.med=N(x.med or 0,lM and 3 or 1)end
if f2>=2 and x.r~=3 and x.r~=5 and d4(f2==3 and 75 or 35)then
x.r=x.r+1
F[#F+1]=d(-8418)..G(gY(x.r))..'.'
elseif f2==3 and x.r==3 and b.edu>=2 and ai(3)==1 then
x.r=4
F[#F+1]=d(-8419)end
if x.n>3 or x.home then x.over=true end
local r=A.w
if r then r.tilt=X(r.tilt+(f2*2-3)*(lM and 6 or 2)*(x.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
zOo[43]=function()local A=de()local x=A.f
local lM=x.r>=4
local cv=X(x.n-(A.dr>=45 and 1 or 0),1,3)fU(lM and'command'or'soldier',{id='front',lv=cv,hard=true,base=56+(lM and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-cv*6},FM)
end
zOo[44]=function()local b,A=S(),de()local x=A.f
A.mil=N(A.mil or 0,x.r)b6(fB(x.nat),(30+x.r*15)*R,'army')A.vet={y=a.year(),m=x.med or A.vet and A.vet.m or 0}if x.med then
A.dr=M(100,A.dr+4)bh(b.town,x.med*5)cT({'23a','23a'},gY(x.r),ak:get('med')[x.med])
else cT({'23b','23b'},gY(x.r))end
local C=x.job
local c=C and a.st.towns[C.town]local bw
if x.pro and not x.home and not kL.any()then
x.war,x.over,x.med=nil,nil,nil
bw=d(-8422)
else
hO()if x.pro then bw=d(-8423)end
if C and C.town==b.town and y.isOpen(c,C.plot)and not E.unfit(C.tier,c,C.plot)then
C.miss=0;b.job=C
bw=d(-8424)end
end
if A.w then A.w.called=true end
if A.pen and not A.seen1 then
for B,g in ipairs{'blind','leg','arm','eye'}do if cz(g)then A.seen1=true;aS('maimed',{tr=g});break end end
end
a.save()s.home('hero')
if bw then a.note(bw)end
end
zOo[45]=function()local b,A=S(),de()local kC=A.f.war
hO()A.mil=nil
cT({'23f','23f'})s.home('hero')if not kC then
bh(b.town,-4)return a.note(d(-8319))
end
if d4(48+p(3)*6+p(6)*4)then
bh(b.town,-10)a.note(d(-8426))
else
if not iJ('desert')then bh(b.town,-20);b.traits=b.traits or{};b.traits.record=true end
a.note(d(-8427))end
end
zOo[46]=function(bI)local A=de()local x=A.f
A.dr=M(100,A.dr+1+bI//34)
local l=bI>=70 and d(-8428)or bI>=35 and d(-8429)
or d(-8430)if x and bI>=60 and x.r<3 and A.dr>=x.r*30 and d4(15)then
x.r=x.r+1
l=l..' '..d(-8418)..G(gY(x.r))..'.'
end
a.note(l..' '..d(-8431)..A.dr..'.')end
zOo[47]=function(t,h,m,r,b)local H=m+b-28
t:polyline({h,m+62,h+82,m+48,h+172,m+56,h+272,m+44,h+372,m+54,h+r,m+46})for g=0,2 do for u=0,3 do vr(t,h+316+g*44+u*5,m+38-u*9-g*3,5+u*2,4+u)end end
t:polyline({h+112,m+22,h+120,m+14,h+128,m+20,h+136,m+14,h+144,m+22})
for g=0,3 do
local i=h+246+g*52
t:line(i,H-52,i+20,H-92);t:line(i+20,H-52,i,H-92);t:line(i-8,H-66,i+52,H-76);t:line(i-8,H-80,i+52,H-64)end
for n=0,2 do for g=0,6 do vr(t,h+240+g*30+n%2*14,H-9-n*17,15,8)end end
t:polyline({h+10,H-48,h+56,H-84,h+102,H-48});t:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for g=0,1 do
local i,e=h+136+g*52,H-22-g*4
t:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})t:rect(i-7,e,15,10);t:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for u=0,2 do t:line(h,H+u,h+r,H+u)end
for g=1,22 do t:line(h+g*20,H+5,h+g*20-12,H+26)end
end
zOo[48]=function(c,g,oE)local b,A=S(),de()local k=M(9,A.rr[g]+1)local aB,c1=AY(c,g,k),zp(c,g)fU('fight',{kind=g,n=k,lv=2+k,base=Bi(g,k)},function(bI)local gK,u_=bI>=50,bI>=82 or bI<18
local hg={c.id,'folk'}
local l
iu(120,22);A.rlast=a.st.day
if g<3 then bh(c.id,gK and 3 or 1)end
A.dr=M(100,A.dr+(gK and 3 or 1))local u6=M((100-bI)*26//100*qS[g][2]//100,N(0,b.health-6))E.fx({health=-u6},'work')if gK then
A.rw=A.rw+1;A.rr[g]=M(9,A.rr[g]+1)local cb=b6(g==3 and hg or{c.id,c1=='drink'and'biz'or'gov'},aB,'prize')+b6(hg,oE,'bet')
A.rwon=A.rwon+cb
E.fx({mood=12})l=(u_ and d(-8466)or d(-8467))..d(-8468)..a.money(cb)..'.'if k==9 and not A.rch[g]then
A.rch[g]=true
cT(g==3 and{'24L','24L'}or{'24M','24M'},ak:get('kind')[g][1])l=l..d(-8471)end
else
A.rl=A.rl+1
if A.rr[g]>0 and ai(2)==1 then A.rr[g]=A.rr[g]-1 end
eu(hg,oE,'bet')local cb=g<3 and b6({c.id,c1=='drink'and'biz'or'gov'},aB*3//10,'prize')or 0
l=(u_ and d(-8472)or d(-8473))..(cb>0 and d(-8474)..a.money(cb)..'.'or'')
if u_ and d4(20+k*3+(g==3 and 20 or 0))then
jv(({'ribs','head','arm'})[ai(3)],8)l=l..' '..d(-8475)end
end
if u6>0 then l=l..d(-8476)..u6..'.'end
if g==3 and d4(10-p(6)*2)then
if not iJ('fights')then eu({c.id,'gov'},20*R,'fine')end
l=l..d(-8477)end
cT({'{1}, {2}: {3}.','{1}, {2}: {3}.'},ak:get('kind')[g][1],ak:get('foe')[k][1],gK and{'24U','24U'}or{'24V','24V'})
a.save()a.note(l)end)end
zOo[49]=function(e)local l,k=e.sk*50,0
for B,A in ipairs(e.m)do k=k+A.sk end
if#e.m>0 then l=l+k*30//#e.m+e.tie*20 else l=l+e.sk*15 end
return X(l//1000,0,10)end
zOo[50]=function(e)
local i,e7=0,0
for z,c in ipairs(a.st.towns)do
local f=y.pop(c)local r=f<150 and 1 or f<1500 and 2 or 3
i,e7=i+(e.pop[z]or 0)*r,e7+r
end
e.f=e7>0 and i//(e7*10)or 0
return e.f
end
zOo[51]=function(x)return x>=60 and d(-8493)or x>=35 and d(-8494)or x>=15 and d(-8495)or x>=4 and d(-8496)or d(-8497)
end
zOo[52]=function(l)return'«'..G(ak:get('ta')[l.a])..' '..G(ak:get('tb')[l.b])..'»'end
zOo[53]=function(e)local al
for B,l in ipairs(e.songs)do if not al or l.q*10+l.h>al.q*10+al.h then al=l end end
return al
end
zOo[54]=function(c,eP)if eP[5]==''then return 0 end
for c1 in eP[5]:gmatch('%S+')do if y.has(c,c1)then return y.find(c,c1)[1]end end
end
zOo[55]=function(e,c,g,eP)local f=e.pop[c.id]or 0
local k=g==1 and eP[2]//2 or eP[2]*X(300+f*8//10-(g-2)*70,60,1000)//1000
if e.last[c.id]and a.st.day-e.last[c.id]<28 then k=k*45//100 end
return N(3,M(k,y.pop(c)//4))end
zOo[56]=function(e,c,g,eP)local b=S()if#e.songs<2 then return d(-8498)end
if e.last[c.id]and a.st.day-e.last[c.id]<3 then return d(-8499)end
if(e.pop[c.id]or 0)<eP[6]*10 then return d(-8500)..eP[6]..d(-8501)..(e.pop[c.id]or 0)//10 ..'.'end
if b.cash<eP[3]*R then return d(-8502)..a.money(eP[3]*R)..'.'end
if a.st.min>780 then return d(-8503)end
return nR(180,26)end
zOo[57]=function(e,c,g)local b=S()local eP=ak:get('hall')[g]local k,cv=yv(e,c,g,eP),mO(e)local al=am(e)fU('gig',{hall=g,crowd=k,level=cv,base=34+cv*5+p(5)*3+(al and al.q or 0)},function(bI)
local _,z=a.st.day,c.id
local aG=e.last[z]and _-e.last[z]<28
eu({z,eP[8]},eP[3]*R,'rent')local cb=k*eP[4]*R//100*(g==1 and bI*16//10 or 40+bI*8//10)//100
local cl=b6({z,'folk'},cb*10//(10+#e.m*2),'concert')local cr=bI*(6+g*4)//10*(aG and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bI<30 and 40 or 0)
iu(180,26)E.fx({mood=bI*22//100-10})o6(e,z,cr)if cr>0 then
for B,n in ipairs(J.roadsOf(z))do o6(e,n[1]==z and n[2]or n[1],cr*3//10)end
end
e.last[z],e.n,e.best=_,e.n+1,N(e.best,k)pT(e,bI>50 and 6 or-4)e.sk=M(100,e.sk+2)for B,l in ipairs(e.songs)do l.h=M(100,l.h+l.q*bI//100*eP[7]//2)end
if cr>20 then bh(z,cr//30)end
local l=(bI>75 and d(-8504)or bI>50 and d(-8505)or bI>30 and d(-8506)or d(-8507))..'. '..G(ak:get(bI>50 and'good'or'bad')[ai(5)])..' '..d(-8508)..k..d(-8509)..a.money(cl)..d(-8510)..(cr>=0 and'+'or'')..cr//10 ..d(-8511)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=_
local g3=0
for o,v in pairs(e.tour)do if _-v>70 then e.tour[o]=nil else g3=g3+1 end end
if g3>=5 then
e.tour={}local q3=b6('world',(20+bW(e)*4)*R,'concert')for o in pairs(e.pop)do o6(e,o,50)end
cT({'250','250'})
l=l..' '..d(-8513)..a.money(q3)..d(-8514)end
bW(e)cT({'253','253'},eP[1],k,'+'..a.money(cl))
a.save()a.note(l)end)end
zOo[58]=function(e)iu(120,14);e.reh=a.st.day
e.sk=M(100,e.sk+(e.sk<50 and 2 or 1))e.tie=X(e.tie+5+ai(4),0,100);pT(e,1)for B,A in ipairs(e.m)do if ai(3)==1 then A.sk=M(100,A.sk+1)end end
a.note(#e.m==0 and d(-8516)or d(-8517)..e.tie..'.')
end
zOo[59]=function(e,g)local b=S()iu(180,18);e.wr=a.st.day
local l={a=ai(10),b=ai(12),k=g,h=0,q=X(3+e.sk//16+(p(4)+p(6))//2+math.abs(b.mood-55)//15+ai(4)-3,1,10)}if#e.songs>=8 then
local r=1
for j,D in ipairs(e.songs)do if D.q<e.songs[r].q then r=j end end
table.remove(e.songs,r)end
e.songs[#e.songs+1]=l
e.sk=M(100,e.sk+1)a.note(b3(l)..': '..(l.q>=9 and d(-8518)or l.q>=6 and d(-8519)or l.q>=4 and d(-8520)or d(-8521)))
end
zOo[60]=function(e,c)if a.year()<1900 then return d(-8522)end
if#e.songs<4 then return d(-8523)end
local v=120-(a.st.day-(e.rd or-200))if v>0 then return d(-8524)..v..'.'end
if S().cash<60*R then return ah(d(-8525),a.money(60*R))end
if y.pop(c)<1500 then return d(-8526)end
end
zOo[61]=function(e,c)local l,O=am(e),0
a.pay('hero',{c.id,'biz'},60*R,'record');e.rd=a.st.day
for B,h in ipairs(e.songs)do O=O+h.q end
e.recs[#e.recs+1]={a=l.a,b=l.b,q=O*5//#e.songs+mO(e)*5,w=40}
if#e.recs>4 then table.remove(e.recs,1)end
cT({'25F','25F'})a.note(d(-8528)..b3(l)..d(-8529))
end
zOo[62]=function(e,c)local F,hn={},a.st.day//28
for g=1,3 do
local n=a.hash(a.st.seed,c.id*71+g*13,hn,31)local A={f=n%2==1,n=n//2%12+1,s=n//24%16+1,i=n//400%7+1,sk=15+n//2800%60,h=70,age=20+n//170000%30}local cL
for B,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then cL=true end end
if not cL then F[#F+1]=A end
end
return F
end
zOo[63]=function(e,g)table.remove(e.m,g);e.tie=N(5,e.tie-10)end
zOo[64]=function(j)local l=ak:get('style')[j];return a.year()>=l[2]and a.year()<=l[3]end
zOo[65]=function(i)return ak:get(i.k or'draft')end
zOo[66]=function(w,i)local l=G(w)if l:find('[{$]')then
local aA=i.m
local k=aA and a.People.name(aA)or i.tr and a.cap(G(Cf(i.tr)))..d(-8415)or i.c and a.money(i.c)or''
l=l:gsub('{n}',k):gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return aA and aA.f and m or h end)l=l:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*R)end)end
return l
end
zOo[67]=function()local r=de().w
if r then r.called=true end
if d4(45+p(6)*8+p(3)*4)then return end
iJ('dodge')return G(ak:get('draft').o[2].alt)..' '..up(true)end
zOo[68]=function()local r=kC();if r then r.called,r.run,r.side=true,a.st.day+10,J.natOf(E.town())end end
zOo[69]=function(i)local A=de()b6({S().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for g=1,3 do A.rr[g]=N(0,A.rr[g]-1)end
end
zOo[70]=function(i)local A=de()A.rlast=a.st.day
if d4(38+p(1)*6+p(3)*4)then b6({S().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end
zOo[71]=function()local e=lJ();return e~=nil and ai(10)<=mO(e)+2 end
zOo[72]=function(i)local e=lJ()for g,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then a3(e,g);break end end
end
zOo[73]=function(i,j)
local D=a8(i).o[j]a.Self.deed(D.mark)local n=D.sp and DT[D.sp](i)if type(n)=='string'then return n end
if n==false then
if D.fx2 then ar(D.fx2)end
return aJ(D.alt,i)end
if D[2]then ar(D[2])end
return D[3]and aJ(D[3],i)or nil
end
zOo[74]=function(g,i)i=i or{}i.k=g
return aj.push('army'..#ak:get(g).o,i)end
zOo[75]=function(b,e)local _=a.st.day
for o,w in pairs(e.pop)do
local k=w>50 and w*985//1000 or w-2
e.pop[o]=k>5 and k or nil
end
local x,O=bW(e),0
for g=#e.recs,1,-1 do
local n=e.recs[g]
O=O+n.q*(20+x*9)*n.w//400*R//100
n.w=n.w-1
if n.w<=0 then table.remove(e.recs,g)end
end
e.roy=O
if O>0 then b6('world',O,'record')end
for B,l in ipairs(e.songs)do l.h=N(0,l.h-1)end
if#e.m>0 then
local km=999
for B,v in pairs(e.last)do km=M(km,_-v)end
if km>35 then pT(e,-4)end
for g=#e.m,1,-1 do
if e.m[g].h<=10 then
cT({'25-','25-'},a.People.pairs(e.m[g]))a3(e,g)end
end
end
if e.n>0 and _>=e.next and not b.army and not b.jail and aj.waiting()==0 then
e.next=_+21+ai(21)local u=wG[ai(#wG)]local g,rA=u:match('^([%w_]+):?(%a*)$')if g~=e.sc and(#e.m>0 or not rA:find('g'))and(x>=8 or not rA:find('b'))and(a.year()>=1924 or rA~='r')then
e.sc=g
local A=e.m[1]and e.m[ai(#e.m)]aS(g,rA:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
end
do
local a,bi,bn,c5,e6,gz,k4,tU,y=Sim.coldEnv[7210]()
zOo[76]=function(u)local m=a.year();return m>=u[2]and(u[3]==0 or m<=u[3])end
zOo[77]=function(c,z,kx)c.rul=c.rul or{}c.rul[z]=a.st.day
y.touch(c)if not kx then
local r=c5:get(z)if a.Press and a.Press.note then a.Press.note('town',r[5],c.id,y.pair(c))else a.news(r[5],c.id,y.pair(c))end
end
end
zOo[78]=function(c,z)if c.rul then c.rul[z]=nil;if not next(c.rul)then c.rul=nil end end
y.touch(c)end
zOo[79]=function()local q=a.st
if not q or not q.towns then return end
local m=a.year()local Y=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if not(Y and Y.c==c.id)and y.pop(c)>=60 then
local yM=m>=1919 and m<=1933 and bi(q.seed,c.nat or 1,9001)%3==0
if yM and not bn(c,'dry')then tU(c,'dry',not c.cap)elseif not yM and bn(c,'dry')then k4(c,'dry')end
local n=bi(q.seed,c.id,m,9002)%100
local u=e6[bi(q.seed,c.id,m,9003)%#e6+1]if n<8 and u[1]~='dry'and gz(u)and not bn(c,u[1])then tU(c,u[1],true)elseif n>=95 and c.rul then
for B,gH in ipairs(e6)do local z=gH[1];if c.rul[z]and z~='dry'then k4(c,z);break end end
end
end
end
end
end
do
local Bw,C4,Ck,E,G,I,J,M,N,R,V,X,a,aJ,bi,bn,bp,d,d5,dG,db,fU,gP,hA,hP,iD,il,pJ,pN,qY,s,tv,wE,xA,y,zZz=Sim.coldEnv[7211]()
zOo[80]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[81]=function(z,eK,bR)local h6=a.Games
if h6 and h6[z]then return h6[z](eK,bR)end
bR(X(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
zOo[82]=function(w)return w.name and G(w.name)or w.kind=='car'and d(-8663)or w.kind=='cart'and d(-8664)or d(-8665)end
zOo[83]=function(bq)local mk=a.Law;return mk and mk.wanted and mk.wanted(bq)end
zOo[84]=function(r,h)local q,b=a.st,a.st.hero
local l=''if h.t then q.min=X(q.min+h.t,0,a.DAY-1);r.road=r.road+h.t end
a.Self.apply(h,{as={e='energy',h='health',s='food',m='mood',st='stress',c='cash',r='stock',t='_',k='_'},why='road',from='world',pay='road',floor=3})
if h.rob then
local k=M(b.cash,b.cash*h.rob//100+R)if k>0 then a.pay('hero',{b.town,'folk'},k,'road');l=' '..d(-8773)..a.money(k)..'.'end
end
local w=r.m=='ride'and il()if w and h.k then w.cond=N(0,w.cond+h.k)end
if w and h.fix then q.min=M(a.DAY-1,q.min+25)end
if h.hurt then E.fx({health=-4},'road');l=l..' '..d(-8774)end
if b.health<3 then b.health=3 end
return l
end
zOo[85]=function(h)local l={}local function r(w,go,fA)if w and w~=0 then l[#l+1]=d(go,fA)..' '..(w>0 and'+'or'')..w end end
r(h.t,'минут','minutes');r(h.e,'бодрость','energy');r(h.h,'здоровье','health');r(h.s,'сытость','food')if h.c then l[#l+1]=(h.c>0 and'+'or'')..a.money(h.c*R)end
r(h.r,'еда в запасе','food in store');r(h.k,'состояние машины','vehicle')return l[1]and' ('..table.concat(l,', ')..')'or''
end
zOo[86]=function(r)return r.at or hP(r)[5][r.i]end
zOo[87]=function(r)return r.d==1 and#hP(r)[5]or 1 end
zOo[88]=function(r)return J.owner(dG(r))==a.st.hero.town end
zOo[89]=function(r)return math.abs(db(r)-r.i)+r.rest end
zOo[90]=function(r)local b=a.st.hero
local af=J.route(b.town,r.to,'foot')local n=af and af.legs[1]if not n then return false end
for g,p in ipairs(a.st.roads)do if p==n then r.r=g end end
r.d=n[1]==b.town and 1 or-1
r.i=r.d==1 and 1 or#n[5]local b7=0
for B,p in ipairs(af.legs)do b7=b7+p[3]end
r.rest=(b7-n[3])//J.KM
return true
end
zOo[91]=function(as,z)local b=a.st.hero
xA.id=z
for B,n in ipairs(J.roadsOf(b.town))do
if n[1]==as or n[2]==as then V.by.go.run(b,E.town(),nil,{to=as,mode=xA});return end
end
b.town=as;b.seen[as]=true
end
zOo[92]=function()I.center,I.sel,I.big=E.town().cells[1],nil,false
I.pin=I.center
end
zOo[93]=function(r,j)local n=bi(a.st.seed,a.st.day,r.r,(j or r.i)//3)%10
if n<6 then return 1 end
if a.winter()then return n<8 and 4 or n==8 and 5 or 3 end
return n<9 and 2 or 3
end
zOo[94]=function(r)local j,u=r.i+r.d,db(r)local g,k=hA(r,j),0
while(u-j)*r.d>=0 and hA(r,j)==g do k=k+1;j=j+r.d end
return G(iD[g])..d(-8778)..N(1,k)..((u-j)*r.d>=0 and d(-8779)..G(iD[hA(r,j)])or d(-8780))end
zOo[95]=function(r,g)local cY=hP(r)[5][r.i+r.d]local eF=hA(r,r.i+r.d)local o=J.raw(cY)
local zy=o=='h'or o=='H'or o=='m'local w=r.m=='ride'and il()if not w then
local aF=(zy and 100 or o=='f'and 85 or 75)*tv[eF]//100
local u=E.tire(eF==4 and 3 or 2,true)if g==2 then return aF*7//10,N(1,u*3//2),3+(zy and 4 or 0)+wE[eF],0 end
return aF,u,eF==5 and 3 or 0,0
end
local kX=w.kind=='car'local aF=(w.mins or kX and 12 or 30)*(g==2 and 75 or g==3 and 130 or 100)//100*tv[eF]//100
local fC=2+wE[eF]//2
fC=(g==2 and fC*(80+C4[eF])//100 or g==3 and fC*4//10 or fC)+(w.cond<4 and 4 or 0)return aF,g==2 and 2 or 1,fC,kX and(g==2 and 2 or 1)or 0
end
zOo[96]=function(r,aR)local q,b=a.st,a.st.hero
q.way=nil
local C=r.job
if C and b.town==C[5]then
local cI=r.road-C[2]local k=cI<=0 and C[1]or cI<=60 and C[1]//2 or 0
k=X(k,0,N(0,q.towns[C[4]].folk))if k>0 then a.pay({C[4],'folk'},'hero',k,'parcel')end
aR=(aR and aR..' 'or'')..(k==0 and d(-8781)or cI>0 and d(-8782)..a.money(k)..'.'or d(-8783)..a.money(k)..'.')
end
pN()a.save()s.home('place')if aR then a.note(aR)end
end
zOo[97]=function(bq,aH)local q,b=a.st,a.st.hero
q.way,zZz.f70=nil,nil
if b.town~=aH then qY(aH,'law')end
pN()s.home('place')a.note(d(-8784))
local mk=a.Law
local x=mk and(mk.border or mk.arrest)if x then x(bq,aH)else
local ec=M(b.cash,50*R)if ec>0 then a.pay('hero',{aH,'gov'},ec,'fine')end
E.fx({mood=-20})q.min=a.DAY-1
a.news({'29H','29H'},0,J.natName(bq),a.money(ec))
end
a.save()end
zOo[98]=function(A,as)local q,b=a.st,a.st.hero
if bn()or as==b.town then return false end
if E.held(b)then return aJ(E.held(b))end
local w
if A=='ride'then
w=il()if not w or w.cond<=0 then return aJ(d(-8786))end
if w.kind=='boat'then return aJ(d(-8787))end
local an=a.Things and a.Things.unable and a.Things.unable()if an then return aJ(an)end
end
local r={m=A,to=as,q=0,sp=1,road=0}if not Bw(r)then return aJ(d(-8788))end
q.way=r
local k=bp(r)if k>=4 then r.ask={k*10+a.rnd(2)*R,k*(w and(w.mins or w.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),b.town,as}end
s.home('way')return true
end
zOo[99]=function(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-8789))end
zOo[100]=function()local r=a.st.way
if not r or r.ev then return end
local w=r.m=='ride'and il()if pJ(r)then gP(r)elseif r.m=='ride'and not(w and w.cond>0 and(w.kind~='car'or(w.fuel or 0)>0))then r.m='foot';a.note(d(-8790))
else Ck(r)end
end
zOo[101]=function(g)local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local w
if r.m=='ride'then
w=il()if not w or w.cond<=0 then return aJ(d(-8791))end
if w.kind=='car'and(w.fuel or 0)<=0 then return aJ(d(-8792))end
end
local cY=hP(r)[5][r.i+r.d]local gF,cc=J.nat(dG(r)),J.nat(cY)
if gF~=cc and gF>0 and cc>0 and r.pass~=cY then r.ev='b';return true end
local aF,u,fC,zb=d5(r,g)if q.min+aF>a.DAY then return aJ(d(-8793))end
if b.energy-u<5 then return aJ(d(-8794))end
r.sp,r.ask=g,nil
r.road=r.road+aF;q.min=q.min+aF
b.energy=b.energy-u
E.fx({food=-(aF//40)})r.i=r.i+r.d
if w and zb>0 then w.fuel=N(0,(w.fuel or 0)-zb)end
local dR
if fC>0 and a.rnd(100)<=fC then
if w then
fU('drive',{v=w,pace=g},function(bI)
if bI>=50 then return end
w.cond=N(0,w.cond-2)a.note(w.cond==0 and d(-8791)or w.kind=='car'and d(-8795)or d(-8796))
end)else E.fx({health=-3},'road');if b.health<3 then b.health=3 end;dR=d(-8797)end
end
if r.i==db(r)then
local n=hP(r)local aH=r.d==1 and n[2]or n[1]if aH~=b.town then qY(aH,w and w.kind or'foot')end
if w and w.town then w.town=b.town end
if b.town==r.to or not Bw(r)then gP(r,dR);return true end
dR=(dR and dR..' 'or'')..d(-8798)..y.name(E.town())..'.'else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local k=w and 10+a.rnd(8)or a.rnd(10)if k==r.last then k=w and 11+(k-10)%8 or k%10+1 end
r.ev,r.last,r.q=k,k,0
end
end
if dR then a.note(dR)end
return true
end
end
Sim.ov=zOo error('',0)
