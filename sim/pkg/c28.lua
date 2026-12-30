local zOo={}
do
local Aw,E,G,K,M,N,S,Z,a,aK,ae,ah,ak,bc,d,dL,dn,e2,eJ,ek,fX,fp,mH,nF,p,qi,rE,s,sX,sa,xD,y,zX=Sim.coldEnv[7207]()
zOo[1]=function(cn,k)local aE,aa=cn.cs[k],a.st.day
if sa()~=aE.nat then
if not aE.absent and aa>=aE.due+30 then
aE.absent,aE.days,aE.fine=aa,M(60000,aE.days*115//100+7),aE.fine//2*3
aK({'1xx','1xx'})
elseif aE.absent and not aE.kills and aa>aE.absent+Z(aE.days,3*ek,15*ek)then
table.remove(cn.cs,k)aK({'1xy','1xy'})
end
return
end
if aa<aE.due then return end
if aE.days>60 and not aE.asked then
aE.asked=1
if ak.push('lawday',{n=aE.nat})then return end
end
table.remove(cn.cs,k)sX(aE)end
zOo[2]=function(as)local b,cn,F=S(),dL(),''local C=b.jail
for g,w in pairs(as)do
if g=='resp'or g=='guard'or g=='dig'then if C then C[g]=Z(C[g]+w,0,100)end
elseif g=='days'then if C and not C.kind then C.left,C.total=N(1,C.left+w),N(1,C.total+w)end
elseif g=='cash'then a.pay('world','hero',w,'prison')elseif g=='lore'then cn.lore=M(100,cn.lore+w)end
end
a.Self.apply(as,{as={cash='_',resp='_',guard='_',dig='_',days='_'},floor=8})if b.health<8 then b.health=8 end
for k=1,5,2 do
local w=as[xD[k]]if w and C then F=F..G(xD[k+1])..(w>0 and'+'or'')..w..'.'end
end
return F
end
zOo[3]=function(i)local F={}for k,D in ipairs(nF:get(i.k).o)do
F[k]={D[1],function()local n,c=D[2],D.test
if c and a.rnd(100)>c[1]+p(c[2])*c[3]+(c[4]and p(c[4])*c[5]or 0)then n=D[3]end
return G(n[2])..dn(n[1])end}end
return F
end
zOo[4]=function(i)local aE=fp.case(i.n)return(ah(d(-7937),
aE and mH(aE.ch)or''):gsub('{([^{}|]*)|([^{}|]*)}',S().sex==2 and'%2'or'%1'))end
zOo[5]=function(i)local b,aE=S(),fp.case(i.n)or{}local D={{{'1y2','1y2'},function()if aE.speech or aE.lawyer then return d(-7939)end
aE.speech=a.rnd(100)<=25+p(5)*10+p(4)*6 and 8 or-6
return aE.speech>0 and d(-7940)or d(-7941)
end},{{'1y6','1y6'},function()aE.plea='guilty'return d(-7943)
end}}local i5=aE.sum or 0
if i5>0 and b.cash*2>=i5 then
D[3]={function()return d(-7944)..a.money(M(b.cash,i5))end,function()a.pay('hero',{aE.town,'gov'},M(b.cash,i5),'fine')aE.plea,aE.grand,aE.sum='back',nil,0
return d(-7945)end}end
return D
end
zOo[6]=function(i,eE)local l=i.s=='death'and d(-7946)
or i.s=='life'and d(-7947)or a.dot(d(-7948)..eJ(i.s))..d(-16612)
return eE and l..d(-7950)or l
end
zOo[7]=function()local C=S().jail;return ah(d(-7952),C and mH(C.ch)or'')end
zOo[8]=function()local b=S()if b.food<85 then b.food=85 end
if b.clean<50 then b.clean=50 end
if b.ill and b.ill.sev==2 then b.ill.sev,b.ill.len=1,b.ill.days+5 end
E.night('jail')end
zOo[9]=function(j)local b=S()local function t8()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e)end
for B=1,M(j,14)do
if not b.jail or b.dead or ak.waiting()>0 then j=0 break end
zX()j=j-1
end
s.busy,s.busyGo=nil,nil
if b.dead then a.forget();ae('dead')elseif j>0 and b.jail and ak.waiting()==0 and ctx and ctx.after and pcall(ctx.after,ctx,30,t8)then s.busy,s.busyGo=d(-7956),t8
else a.save()end
s.redraw()end
t8()end
zOo[10]=function(e,l)e[#e+1]={'img',30,function(B,h,m)s.bold(h,m+4,l,20)end}end
zOo[11]=function(e,aE,ba)local q,b=a.st,S()local e5,fk,ai=qi(aE)local v=aE.due-q.day
local function ad(w)e[#e+1]=w end
ad({'gap',8})ad({'note',d(-7965)..mH(aE.ch)..' · '..K.natName(aE.nat)})ad({'r',d(-7966),(e5>=fk and eJ(fk)or eJ(e5)..' — '..eJ(fk))..(fk<=30 and d(-7967)..a.money(aE.fine)or'')})
ad({'r',d(-58),y.name(q.towns[aE.court])})ad({'t',(ai=='death'and d(-7968)or ai=='life'and d(-7969)or d(-7970))..' · '
..(aE.absent and d(-7971)or not ba and d(-7972)or v>0 and d(-7973)..v..d(-1558)or d(-7974))})
if not aE.lawyer then
for gu=1,2 do
local j=e2(aE.days,35,25,gu==2)ad({'b',gu==2 and d(-7975)or d(-7976),function()a.pay('hero',{aE.court,'biz'},j,'lawyer')aE.lawyer=gu
end,a.money(j),b.cash<j and d(-7977)..a.money(j)..'.'or nil})
end
else ad({'t',aE.lawyer==2 and d(-7978)or d(-7979)})end
if not aE.speech then
ad({'b',d(-7980),function()
q.min,b.energy=q.min+120,b.energy-10
fX('plead',{id='own_case',lv=aE.days>1500 and 3 or aE.days>120 and 2 or 1,q=5,q2=4,plus=dL().lore//10},function(bI)aE.speech=bI>=85 and 26 or bI>=60 and 16 or bI>=35 and 6 or-6
a.note(aE.speech<0 and d(-7981)or d(-7982))
end)end,nil,b.energy<20 and d(-7983)or q.min+120>a.DAY and d(-466)or nil})end
ad({'s',d(-7984)..bc(Aw(aE))..(aE.lawyer and d(-7985)or'')..((aE.speech or 0)>0 and d(-7986)or'')
..(rE(aE.town)>=10 and d(-7987)or'')..(dL().lore>=50 and d(-7988)or'')..(dL().terms>0 and d(-7989)or'')})end
end
do
local E,FG,Gd,IQ,Jd,K,M,N,Z,a,ac,ag,b8,bj,bk,c6,ce,d,hx,im,jN,n2,y=Sim.coldEnv[7208]()
zOo[12]=function(bQ,c,...)if a.Press and a.Press.note then a.Press.note('town',bQ,c.id,...)else a.news(bQ,c.id,...)end
end
zOo[13]=function(c)local b=a.st.hero;return a.Echo and b and not b.dead and not b.jail and not b.army and b.town==c.id end
zOo[14]=function(c,n)local cU=c6:get('res')for B,L in ipairs{'m','w','f'}do
local v=cU[L]local z=v[1]local cs=y.count(c,z)local j=hx(c,L)if cs==0 then
if L=='w'and j<60 and a.year()%2==0 then n[L]=j+1 elseif L=='f'and j<60 then n[L]=j+1 end
elseif j>0 then
j=N(0,j-cs+(L=='f'and 1 or 0))n[L]=j
if j<=0 then
im(v[3],c,y.pair(c))for k=1,#c.plots do
local i_,f=y.at(c,k)if i_ and i_.id==z and y.stageOf(f)~=2 then y.close(c,k,'dry')end
end
elseif j//cs<=2 and n.warn~=L then
n.warn=L
im(v[4],c,y.pair(c))
if ce(c)then a.Echo.push('tl_warn',{})end
end
end
end
end
zOo[15]=function(c,n)local m=a.year()if n.sick or m-(n.sy or-99)<4 or y.pop(c)<30 then return end
local cC=jN(c)local t5,k4=cC and cC.care or 4,cC and cC.clean or 5
local aN=m<1900 and 60 or m<1930 and 40 or m<1950 and 22 or 8
if m>=1918 and m<=1920 then aN=300 end
local bc=aN*Z(22-t5-k4,2,20)//12*(a.Rules and a.Rules.pct(c,'sick')or 100)//100
if bj(a.st.seed,c.id,m,8802)%1000>=bc then return end
local P,bK=c6:get('sick'),{}for g,u in ipairs(P)do if m>=u[4]and m<=u[5]then bK[#bK+1]=g end end
if#bK==0 then return end
bk.outbreak(c,(m>=1918 and m<=1920)and 4 or bK[bj(a.st.seed,c.id,m,8803)%#bK+1])end
zOo[16]=function(c,g,aR)local n,m=ac(c),a.year()local cC=jN(c)local t5=cC and cC.care or 4
local P=c6:get('sick')local u=P[g]
n.sick,n.sk,n.sy=4+bj(a.st.seed,c.id,m,8804)%7,g,m
local jr=y.pop(c)*u[3]*(14-t5)//10000
if jr>0 then y.leave(c,jr);a.st.outside=N(0,a.st.outside-jr)end
if aR then im({'1+u','1+u'},c,y.pair(c),u[1],y.pair(aR))
else im(u[2],c,y.pair(c))end
if ce(c)then a.Echo.push('tl_sick',{})end
end
zOo[17]=function(c)local Y=a.st.civ and a.st.civ.of
if Y and Y.c==c.id then return end
local jS,ge=c.tax or 10,bk.lean(c)local v=ge==2 and 1 or ge==0 and(jS>10 and-1 or jS<10 and 1)or 0
if bj(a.st.seed,c.id,a.year(),8805)%4==0 then v=v+bj(a.st.seed,c.id,a.year(),8806)%3-1 end
c.tax=Z(jS+v,6,16)if c.tax>jS and ce(c)then a.Echo.push('tl_tax',{})end
end
zOo[18]=function(c,n)return N(0,bj(a.st.seed,c.id,8810)%4-(n.died or 0))end
zOo[19]=function(c,n)local m,o=a.year(),y.scan(c)if o.res>0 and bj(a.st.seed,c.id,m,8814)%7==0 then
n.died=(n.died or 0)+1
bk.forced=true;y.leave(c,1);bk.forced=nil
a.st.outside=N(0,a.st.outside-1)end
local dB=m-n.gone
local fn=bj(a.st.seed,c.id,m,8815)%100
local Q
if K.around(c,'f')>0 and hx(c,'w')>=20 then Q='sawmill'elseif K.around(c,'w')>0 and hx(c,'f')>=20 then Q='fishery'
elseif K.around(c,'p')>0 then Q='farm'else Q='workshop'end
local bc=2+(Q~='farm'and Q~='workshop'and 4 or 0)+(y.rail(c)and 3 or 0)if dB>=5 and fn<bc then
bk.allow=true
local k=y.build(c,ag.by[Q],true)for B=1,2 do y.build(c,ag.by.hut,true)end
bk.allow=nil
if k then
y.settle(c,8+bj(a.st.seed,c.id,m,8816)%6)n.gone,n.who,n.razed=nil,nil,nil
im(c6:get('revive'),c,y.pair(c),a.lower(a.T(ag.list[ag.by[Q]].name)))end
return
end
if dB>=20 and m>=1920 and not n.razed and fn>=95 then
local b=a.st.hero
for k=1,#c.plots do
local f=c.plots[k]if f>0 and y.stageOf(f)==2 and y.ownerOf(f)~=2 then c.plots[k]=0 end
end
y.touch(c)n.razed=m
im(c6:get('raze'),c,y.pair(c))end
end
zOo[20]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
local n=ac(c)FG(c,n)if n.gone then Gd(c,n)end
if(c.red or 0)>=26 then
local bK
for k=#c.plots,1,-1 do
local g,f=y.at(c,k)if not bK and g and g.cat=='prod'and y.stageOf(f)==0 and y.ownerOf(f)~=2 and not((g.tags or''):find('food',1,true)and#y.find(c,'food')<2)then bK=k end
end
if bK then
local B,eV=bk.market(c)
im({'1-A','1-A'},c,y.pair(c),y.at(c,bK).name,eV and a.F(d(-8139),y.name(eV))or'')y.close(c,bK,'bust')
end
end
c.red=0
IQ(c,n)Jd(c)end
end
zOo[21]=function(c,k,gZ)
if bk.gone(c)then return false end
local b=a.st.hero
local cC=jN(c)local jc=cC and cC.safe or 5
if a.rnd(100)>Z(jc*5+(gZ and-10 or 0),4,45)then return false end
local ee=M(b.cash,300+jc*120)local aD=y.ownerOf(c.plots[k])if ee>0 then a.pay('hero',{c.id,aD==1 and'gov'or'biz'},ee,'fine')end
return a.F(a.T(c6:get('caught')[aD==1 and 1 or 2]),a.money(ee))end
zOo[22]=function(c,k)return a.lower(a.T(y.at(c,k).name))end
zOo[23]=function(b,c,B,k)b.did['ruin'..c.id..':'..k]=a.st.day
local am=n2(c,k)if am then return am end
local n=ac(c)local bx=(n.ex or''):find(','..k..',',1,true)
if not bx then n.ex=(n.ex or',')..k..',';if#n.ex>200 then n.ex=','..k..','end end
local gc,oI=bk.gone(c),y.condOf(c.plots[k])==0
local P,O=c6:get('find'),0
local r={}for g,u in ipairs(P)do
local j=gc and u[2]or u[3]if bx and(u[1]=='coin'or u[1]=='tins'or u[1]=='letters')then j=0 end
if oI and u[1]=='hurt'then j=j*2 end
r[g]=j;O=O+j
end
local fn,g=a.rnd(O),1
while fn>r[g]do fn=fn-r[g];g=g+1 end
local u,cL=P[g],''local bX=u[1]if bX=='coin'then
local j=(gc and 400 or 150)+a.rnd(gc and 1600 or 500)a.pay('world','hero',j,'find');cL=a.money(j)
elseif bX=='tins'then b.stock=M(21,b.stock+3)elseif bX=='letters'then E.fx({mood=5});cL=(n.gone or a.year())-5-a.rnd(30)elseif bX=='photo'then E.fx({mood=2})elseif bX=='hurt'then E.fx({health=g==8 and-8 or-14,mood=-3},'ruin')elseif bX=='tramp'then E.fx({mood=-1})end
return a.F(a.T(u[4]),y.at(c,k).name and a.T(y.at(c,k).name)or'',cL)end
zOo[24]=function(b,c,B,k)local am=n2(c,k,true)if am then E.night('street');return am..' '..d(-8144)end
local ab=b8(c,k)E.night('ruin')b.energy=M(b.energy,a.winter()and 55 or 75)
E.fx({mood=-3,health=a.winter()and-2 or 0},'cold')return a.F(a.T(c6:get('night')[a.winter()and 2 or 1]),ab)end
zOo[25]=function(b,c)local n=a.st.tl and a.st.tl[c.id]
if not(n and n.gone and n.who)then return d(-8146)end
if(n.vis or-99)>a.st.day-7 then return d(-8147)end
end
zOo[26]=function(b,c)local n=ac(c)n.vis=a.st.day
local dw={}for j in n.who:gmatch('%d+')do dw[#dw+1]=tonumber(j)end
local g=dw[a.st.day//7%#dw+1]E.fx({mood=6})if g==4 or g==2 then b.stock=M(21,b.stock+1)end
return a.T(c6:get('folk')[g][2])end
end
do
local BD,Bi,CB,E,Ee,F7,G,K,M,N,R,S,Z,a,a4,a8,aK,aM,aS,ah,aj,ak,al,an,as,b4,b6,bP,bi,cV,cy,d,d5,df,dl,ex,fF,fX,g1,hS,hj,iO,iy,jx,kI,kQ,lQ,l_,mW,n0,p,p3,pg,q1,s,uy,vD,wT,y,yL,zF=Sim.coldEnv[7209]()
zOo[27]=function(bQ,...)if a.Press then a.Press.note('life',bQ,0,...)else a.news(bQ,0,...)end end
zOo[28]=function(c7,O,aP)if c7~='world'then O=M(O,N(0,a.st.towns[c7[1]][c7[2]]))end
if O>0 then a.pay(c7,'hero',O,aP)end
return O
end
zOo[29]=function(c7,O,aP)O=M(O,N(0,S().cash))if O>0 then a.pay('hero',c7,O,aP)end
return O
end
zOo[30]=function(bq)bq=bq or K.natOf(E.town())for z,c in ipairs(a.st.towns)do if c.cap and(c.nat or 1)==bq then return{z,'gov'}end end
return{1,'gov'}end
zOo[31]=function(Q)if a.Law then a.Law.crime(Q,S().town,0);return true end end
zOo[32]=function(aG,pC)a.st.min=a.st.min+aG
if pC then E.fx({energy=-pC})end
end
zOo[33]=function(z,i,bS)local ia=a.Games and a.Games[z]if ia then return ia(i,bS)end
bS(Z(i.base+aj(41)-21,0,100))end
zOo[34]=function(e,z,j)local w=Z((e.pop[z]or 0)+j,0,1000)e.pop[z]=w>0 and w or nil
end
zOo[35]=function(e,j)for B,A in ipairs(e.m)do A.h=Z(A.h+j,0,100)end end
zOo[36]=function(c)local b=S()local z=b.town
a.Self.apply(c,{as={cash='_',pop='_',band='_',muz='_'}})if c.cash then
if c.cash>0 then b6({z,'folk'},c.cash*R,'scene')else ex({z,'biz'},-c.cash*R,'scene')end
end
local e=a.st.band
if e then
if c.pop then for g in pairs(e.pop)do pg(e,g,c.pop*10)end;pg(e,z,c.pop*10)end
if c.band then p3(e,c.band);e.tie=Z(e.tie+c.band//2,0,100)end
if c.muz then e.sk=M(100,e.sk+c.muz)end
end
end
zOo[37]=function(g)local A=aM[g]or g=='eye'and{'eyes',2}if A then return dl.PARTS_WORD(A[1],A[2])end
local v=al:get('maim')[g]return v and v[1]or a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g}end
zOo[38]=function(g,kI,aP)local b,A=S(),df()local c=b.traits
if not c then c={};b.traits=c end
local bS
if g=='eye'then
local u=dl.get(b,'eyes')if u>=3 then return end
bS=dl.set(b,'eyes',u>=2 and 3 or 2)
if u>=2 then g='blind'end
elseif aM[g]then bS=dl.set(b,aM[g][1],aM[g][2])elseif not c[g]then c[g]=true;bS=true end
if not bS then return end
E.fx({health=-M(15,N(0,b.health-8)),mood=-25},kI and'war'or'ill')if kI then A.pen=N(A.pen or 0,y.wage(E.town(),420)*35//100)end
local a4=aM[g]and aM[g][1]or g=='eye'and'eyes'if a4 then cV({'237','237'},dl.name(a4),dl.word(b,a4),aP and(G(aP)..' ')or'')else cV({'238','238'},a.Story and a.Story.TRAITS[g]and a.Story.TRAITS[g][1]or{g,g})end
if b.job and E.unfit(b.job.tier,a.st.towns[b.job.town],b.job.plot)then E.lose({'239','239'})end
if kI and not l_()then aS('maimed',{tr=g})end
return g
end
zOo[39]=function(Q,j)if a.Body and a.Body.hurt then return a.Body.hurt(Q)end
E.fx({health=-M(j,N(0,S().health-6))},'war')end
zOo[40]=function(c,g)local b,A=S(),df()local c5=y.wage(c,420)*(g=='blind'and 16 or 8)//5
local cY=g~='blind'and A.vet
local aW=(g=='arm'and d(-8395)or g=='leg'and d(-8396)or d(-8397))..(cY and d(-8398)or a.money(c5))
local am=n0(g=='blind'and 300 or 180)or not cY and b.cash<c5 and ah(d(-4297),a.money(c5))return{'b',aW,function()iy(g=='blind'and 300 or 180)if cY then local i=fF();c5=M(c5,N(0,a.st.towns[i[1]].gov));if i[1]~=c.id then a.pay(i,{c.id,'gov'},c5,'care')end
else a.pay('hero',{c.id,'gov'},c5,'care')end
if g=='blind'then
if d5(a.year()>=1970 and 93 or 75)then
A.cat=nil
dl.set(b,'eyes',1,true)cV({'23F','23F'})a.note(d(-8400))
else a.note(d(-8401))end
return
end
dl.give(b,aM[g][1])a.note(g=='arm'and d(-8402)
or d(-8403))end,nil,am or nil}end
zOo[41]=function(oW)local b,A=S(),df()local r=oW and kI()if r then r.called=true end
if A.f then
if oW and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,aj(3),a.st.day+21,true end
return d(-8404)end
if b.mayor then return d(-8405)end
if b.jail then return d(-8406)end
local a6=E.age()if a6<18 then if r then r.called=nil end;return d(-8407)end
if a6>50 then return b.sex==2 and d(-1927)or d(-1928)end
if dl.able(b,'army')then
return d(-8408)..d(-8409)..d(-8410)end
local C=b.job
if C then
E.settle(C)
C.wn=0
b.job=nil
end
A.f={r=A.mil or b.edu>=3 and 3 or 1,n=1,sum=0,q=aj(3),at=a.st.day+21,job=oW and C or nil,nat=K.natOf(E.town()),town=b.town,war=oW or nil}b.army=true
cV(oW and{'23R','23R'}or{'23S','23S'})
if oW then s.home('front')end
return d(-8404)end
zOo[42]=function()local b=S()b.health,b.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
zOo[43]=function(bI)local b,A=S(),df()local x=A.f
if not x then return end
local lT=x.r>=4
local f6=bI>=78 and 3 or bI>=52 and 2 or bI>=28 and 1 or 0
local ef=lT and 0 or f6==0 and 3 or f6==1 and aj(2)or f6==2 and aj(2)-1 or 0
local F={G(al:get('ends')[(lT and 5 or 1)+f6])}x.sum,x.n,x.q,x.at=x.sum+f6,x.n+1,aj(3),a.st.day+21
A.dr=M(100,A.dr+5+f6*2)E.fx({mood=-8})if not lT then
E.fx({health=-M(ef*14,N(0,b.health-12))},'war')if ef>=3 and d5(a.year()<1943 and 14 or 9)then
cV({'23T','23T'})return hj()end
if d5(ef>=3 and 55 or ef==2 and 14 or ef==1 and 3 or 0)then
local g=kQ.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[aj(10)],true)if g then F[#F+1]=d(-8414)..' '..G(CB(g))..d(-8415);x.home=true end
elseif ef>=3 then
F[#F+1]=d(-8416)jx(aj(2)==1 and'cut'or'ribs',0)end
if f6>0 and ef<2 and d5(20)then x.med=N(x.med or 0,2)end
if ef>=3 and not x.home and aj(2)==1 then x.home=true end
elseif f6==0 and d5(5)then
cV({'23X','23X'})return hj()end
if f6==3 then x.med=N(x.med or 0,lT and 3 or 1)end
if f6>=2 and x.r~=3 and x.r~=5 and d5(f6==3 and 75 or 35)then
x.r=x.r+1
F[#F+1]=d(-8418)..G(g1(x.r))..'.'
elseif f6==3 and x.r==3 and b.edu>=2 and aj(3)==1 then
x.r=4
F[#F+1]=d(-8419)end
if x.n>3 or x.home then x.over=true end
local r=A.w
if r then r.tilt=Z(r.tilt+(f6*2-3)*(lT and 6 or 2)*(x.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
zOo[44]=function()local A=df()local x=A.f
local lT=x.r>=4
local cv=Z(x.n-(A.dr>=45 and 1 or 0),1,3)fX(lT and'command'or'soldier',{id='front',lv=cv,hard=true,base=56+(lT and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-cv*6},F7)
end
zOo[45]=function()local b,A=S(),df()local x=A.f
A.mil=N(A.mil or 0,x.r)b6(fF(x.nat),(30+x.r*15)*R,'army')A.vet={y=a.year(),m=x.med or A.vet and A.vet.m or 0}if x.med then
A.dr=M(100,A.dr+4)bi(b.town,x.med*5)cV({'23a','23a'},g1(x.r),al:get('med')[x.med])
else cV({'23b','23b'},g1(x.r))end
local C=x.job
local c=C and a.st.towns[C.town]local bw
if x.pro and not x.home and not kQ.any()then
x.war,x.over,x.med=nil,nil,nil
bw=d(-8422)
else
hS()if x.pro then bw=d(-8423)end
if C and C.town==b.town and y.isOpen(c,C.plot)and not E.unfit(C.tier,c,C.plot)then
C.miss=0;b.job=C
bw=d(-8424)end
end
if A.w then A.w.called=true end
if A.pen and not A.seen1 then
for B,g in ipairs{'blind','leg','arm','eye'}do if cy(g)then A.seen1=true;aS('maimed',{tr=g});break end end
end
a.save()s.home('hero')
if bw then a.note(bw)end
end
zOo[46]=function()local b,A=S(),df()local kI=A.f.war
hS()A.mil=nil
cV({'23f','23f'})s.home('hero')if not kI then
bi(b.town,-4)return a.note(d(-8319))
end
if d5(48+p(3)*6+p(6)*4)then
bi(b.town,-10)a.note(d(-8426))
else
if not iO('desert')then bi(b.town,-20);b.traits=b.traits or{};b.traits.record=true end
a.note(d(-8427))end
end
zOo[47]=function(bI)local A=df()local x=A.f
A.dr=M(100,A.dr+1+bI//34)
local l=bI>=70 and d(-8428)or bI>=35 and d(-8429)
or d(-8430)if x and bI>=60 and x.r<3 and A.dr>=x.r*30 and d5(15)then
x.r=x.r+1
l=l..' '..d(-8418)..G(g1(x.r))..'.'
end
a.note(l..' '..d(-8431)..A.dr..'.')end
zOo[48]=function(t,h,m,r,b)local H=m+b-28
t:polyline({h,m+62,h+82,m+48,h+172,m+56,h+272,m+44,h+372,m+54,h+r,m+46})for g=0,2 do for u=0,3 do vD(t,h+316+g*44+u*5,m+38-u*9-g*3,5+u*2,4+u)end end
t:polyline({h+112,m+22,h+120,m+14,h+128,m+20,h+136,m+14,h+144,m+22})
for g=0,3 do
local i=h+246+g*52
t:line(i,H-52,i+20,H-92);t:line(i+20,H-52,i,H-92);t:line(i-8,H-66,i+52,H-76);t:line(i-8,H-80,i+52,H-64)end
for n=0,2 do for g=0,6 do vD(t,h+240+g*30+n%2*14,H-9-n*17,15,8)end end
t:polyline({h+10,H-48,h+56,H-84,h+102,H-48});t:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for g=0,1 do
local i,e=h+136+g*52,H-22-g*4
t:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})t:rect(i-7,e,15,10);t:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for u=0,2 do t:line(h,H+u,h+r,H+u)end
for g=1,22 do t:line(h+g*20,H+5,h+g*20-12,H+26)end
end
zOo[49]=function(c,g,oP)local b,A=S(),df()local j=M(9,A.rr[g]+1)local aB,c2=Bi(c,g,j),zF(c,g)fX('fight',{kind=g,n=j,lv=2+j,base=BD(g,j)},function(bI)local gL,u7=bI>=50,bI>=82 or bI<18
local hl={c.id,'folk'}
local l
iy(120,22);A.rlast=a.st.day
if g<3 then bi(c.id,gL and 3 or 1)end
A.dr=M(100,A.dr+(gL and 3 or 1))local vg=M((100-bI)*26//100*q1[g][2]//100,N(0,b.health-6))E.fx({health=-vg},'work')if gL then
A.rw=A.rw+1;A.rr[g]=M(9,A.rr[g]+1)local ca=b6(g==3 and hl or{c.id,c2=='drink'and'biz'or'gov'},aB,'prize')+b6(hl,oP,'bet')
A.rwon=A.rwon+ca
E.fx({mood=12})l=(u7 and d(-8466)or d(-8467))..d(-8468)..a.money(ca)..'.'if j==9 and not A.rch[g]then
A.rch[g]=true
cV(g==3 and{'24L','24L'}or{'24M','24M'},al:get('kind')[g][1])l=l..d(-8471)end
else
A.rl=A.rl+1
if A.rr[g]>0 and aj(2)==1 then A.rr[g]=A.rr[g]-1 end
ex(hl,oP,'bet')local ca=g<3 and b6({c.id,c2=='drink'and'biz'or'gov'},aB*3//10,'prize')or 0
l=(u7 and d(-8472)or d(-8473))..(ca>0 and d(-8474)..a.money(ca)..'.'or'')
if u7 and d5(20+j*3+(g==3 and 20 or 0))then
jx(({'ribs','head','arm'})[aj(3)],8)l=l..' '..d(-8475)end
end
if vg>0 then l=l..d(-8476)..vg..'.'end
if g==3 and d5(10-p(6)*2)then
if not iO('fights')then ex({c.id,'gov'},20*R,'fine')end
l=l..d(-8477)end
cV({'{1}, {2}: {3}.','{1}, {2}: {3}.'},al:get('kind')[g][1],al:get('foe')[j][1],gL and{'24U','24U'}or{'24V','24V'})
a.save()a.note(l)end)end
zOo[50]=function(e)local l,j=e.sk*50,0
for B,A in ipairs(e.m)do j=j+A.sk end
if#e.m>0 then l=l+j*30//#e.m+e.tie*20 else l=l+e.sk*15 end
return Z(l//1000,0,10)end
zOo[51]=function(e)
local i,ec=0,0
for z,c in ipairs(a.st.towns)do
local f=y.pop(c)local r=f<150 and 1 or f<1500 and 2 or 3
i,ec=i+(e.pop[z]or 0)*r,ec+r
end
e.f=ec>0 and i//(ec*10)or 0
return e.f
end
zOo[52]=function(x)return x>=60 and d(-8493)or x>=35 and d(-8494)or x>=15 and d(-8495)or x>=4 and d(-8496)or d(-8497)
end
zOo[53]=function(l)local i,e=G(al:get('ta')[l.a]),G(al:get('tb')[l.b])return a.zh and'《'..i..e..'》'or'«'..i..' '..e..'»'end
zOo[54]=function(e)local ai
for B,l in ipairs(e.songs)do if not ai or l.q*10+l.h>ai.q*10+ai.h then ai=l end end
return ai
end
zOo[55]=function(c,eS)
if eS[5]==''then return 0 end
for c2 in eS[5]:gmatch('%S+')do if y.has(c,c2)then return y.find(c,c2)[1]end end
end
zOo[56]=function(e,c,g,eS)local f=e.pop[c.id]or 0
local j=g==1 and eS[2]//2 or eS[2]*Z(300+f*8//10-(g-2)*70,60,1000)//1000
if e.last[c.id]and a.st.day-e.last[c.id]<28 then j=j*45//100 end
return N(3,M(j,y.pop(c)//4))end
zOo[57]=function(e,c,g,eS)local b=S()if#e.songs<2 then return d(-8498)end
if e.last[c.id]and a.st.day-e.last[c.id]<3 then return d(-8499)end
if(e.pop[c.id]or 0)<eS[6]*10 then return d(-8500)..eS[6]..d(-8501)..(e.pop[c.id]or 0)//10 ..'.'end
if b.cash<eS[3]*R then return d(-8502)..a.money(eS[3]*R)..'.'end
if a.st.min>780 then return d(-8503)end
return n0(180,26)end
zOo[58]=function(e,c,g)local b=S()local eS=al:get('hall')[g]local j,cv=yL(e,c,g,eS),mW(e)local ai=an(e)fX('gig',{hall=g,crowd=j,level=cv,base=34+cv*5+p(5)*3+(ai and ai.q or 0)},function(bI)
local aa,z=a.st.day,c.id
local aH=e.last[z]and aa-e.last[z]<28
ex({z,eS[8]},eS[3]*R,'rent')local ca=j*eS[4]*R//100*(g==1 and bI*16//10 or 40+bI*8//10)//100
local ce=b6({z,'folk'},ca*10//(10+#e.m*2),'concert')local cK=bI*(6+g*4)//10*(aH and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bI<30 and 40 or 0)
iy(180,26)E.fx({mood=bI*22//100-10})pg(e,z,cK)if cK>0 then
for B,n in ipairs(K.roadsOf(z))do pg(e,n[1]==z and n[2]or n[1],cK*3//10)end
end
e.last[z],e.n,e.best=aa,e.n+1,N(e.best,j)p3(e,bI>50 and 6 or-4)e.sk=M(100,e.sk+2)for B,l in ipairs(e.songs)do l.h=M(100,l.h+l.q*bI//100*eS[7]//2)end
if cK>20 then bi(z,cK//30)end
local l=(bI>75 and d(-8504)or bI>50 and d(-8505)or bI>30 and d(-8506)or d(-8507))..'. '..G(al:get(bI>50 and'good'or'bad')[aj(5)])..' '..d(-8508)..j..d(-8509)..a.money(ce)..d(-8510)..(cK>=0 and'+'or'')..cK//10 ..d(-8511)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=aa
local g8=0
for o,v in pairs(e.tour)do if aa-v>70 then e.tour[o]=nil else g8=g8+1 end end
if g8>=5 then
e.tour={}local rd=b6('world',(20+bP(e)*4)*R,'concert')for o in pairs(e.pop)do pg(e,o,50)end
cV({'250','250'})
l=l..' '..d(-8513)..a.money(rd)..d(-8514)end
bP(e)cV({'253','253'},eS[1],j,'+'..a.money(ce))
a.save()a.note(l)end)end
zOo[59]=function(e)iy(120,14);e.reh=a.st.day
e.sk=M(100,e.sk+(e.sk<50 and 2 or 1))e.tie=Z(e.tie+5+aj(4),0,100);p3(e,1)for B,A in ipairs(e.m)do if aj(3)==1 then A.sk=M(100,A.sk+1)end end
a.note(#e.m==0 and d(-8516)or d(-8517)..e.tie..'.')
end
zOo[60]=function(e,g)local b=S()iy(180,18);e.wr=a.st.day
local l={a=aj(10),b=aj(12),k=g,h=0,q=Z(3+e.sk//16+(p(4)+p(6))//2+math.abs(b.mood-55)//15+aj(4)-3,1,10)}if#e.songs>=8 then
local r=1
for k,D in ipairs(e.songs)do if D.q<e.songs[r].q then r=k end end
table.remove(e.songs,r)end
e.songs[#e.songs+1]=l
e.sk=M(100,e.sk+1)a.note(b4(l)..': '..(l.q>=9 and d(-8518)or l.q>=6 and d(-8519)or l.q>=4 and d(-8520)or d(-8521)))
end
zOo[61]=function(e,c)if a.year()<1900 then return d(-8522)end
if#e.songs<4 then return d(-8523)end
local v=120-(a.st.day-(e.rd or-200))if v>0 then return d(-8524)..v..'.'end
if S().cash<60*R then return ah(d(-8525),a.money(60*R))end
if y.pop(c)<1500 then return d(-8526)end
end
zOo[62]=function(e,c)local l,O=an(e),0
a.pay('hero',{c.id,'biz'},60*R,'record');e.rd=a.st.day
for B,h in ipairs(e.songs)do O=O+h.q end
e.recs[#e.recs+1]={a=l.a,b=l.b,q=O*5//#e.songs+mW(e)*5,w=40}
if#e.recs>4 then table.remove(e.recs,1)end
cV({'25F','25F'})a.note(d(-8528)..b4(l)..d(-8529))
end
zOo[63]=function(e,c)local F,hq={},a.st.day//28
for g=1,3 do
local n=a.hash(a.st.seed,c.id*71+g*13,hq,31)local A={f=n%2==1,n=n//2%12+1,s=n//24%16+1,i=n//400%7+1,sk=15+n//2800%60,h=70,age=20+n//170000%30}local cz
for B,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then cz=true end end
if not cz then F[#F+1]=A end
end
return F
end
zOo[64]=function(e,g)table.remove(e.m,g);e.tie=N(5,e.tie-10)end
zOo[65]=function(k)local l=al:get('style')[k];return a.year()>=l[2]and a.year()<=l[3]end
zOo[66]=function(i)return al:get(i.k or'draft')end
zOo[67]=function(w,i)local l=G(w)if l:find('[{$]')then
local az=i.m
local j=az and a.People.name(az)or i.tr and a.cap(G(CB(i.tr)))..d(-8415)or i.c and a.money(i.c)or''
l=l:gsub('{n}',j):gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return az and az.f and m or h end)l=l:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*R)end)end
return l
end
zOo[68]=function()local r=df().w
if r then r.called=true end
if d5(45+p(6)*8+p(3)*4)then return end
iO('dodge')return G(al:get('draft').o[2].alt)..' '..uy(true)end
zOo[69]=function()local r=kI();if r then r.called,r.run,r.side=true,a.st.day+10,K.natOf(E.town())end end
zOo[70]=function(i)local A=df()b6({S().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for g=1,3 do A.rr[g]=N(0,A.rr[g]-1)end
end
zOo[71]=function(i)local A=df()A.rlast=a.st.day
if d5(38+p(1)*6+p(3)*4)then b6({S().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end
zOo[72]=function()local e=lQ();return e~=nil and aj(10)<=mW(e)+2 end
zOo[73]=function(i)local e=lQ()for g,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then a4(e,g);break end end
end
zOo[74]=function(i,k)
local D=a8(i).o[k]a.Self.deed(D.mark)local n=D.sp and Ee[D.sp](i)if type(n)=='string'then return n end
if n==false then
if D.fx2 then as(D.fx2)end
return aK(D.alt,i)end
if D[2]then as(D[2])end
return D[3]and aK(D[3],i)or nil
end
zOo[75]=function(g,i)i=i or{}i.k=g
return ak.push('army'..#al:get(g).o,i)end
zOo[76]=function(b,e)local aa=a.st.day
for o,w in pairs(e.pop)do
local j=w>50 and w*985//1000 or w-2
e.pop[o]=j>5 and j or nil
end
local x,O=bP(e),0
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
local kq=999
for B,v in pairs(e.last)do kq=M(kq,aa-v)end
if kq>35 then p3(e,-4)end
for g=#e.m,1,-1 do
if e.m[g].h<=10 then
cV({'25-','25-'},a.People.pairs(e.m[g]))a4(e,g)end
end
end
if e.n>0 and aa>=e.next and not b.army and not b.jail and ak.waiting()==0 then
e.next=aa+21+aj(21)local u=wT[aj(#wT)]local g,rK=u:match('^([%w_]+):?(%a*)$')if g~=e.sc and(#e.m>0 or not rK:find('g'))and(x>=8 or not rK:find('b'))and(a.year()>=1924 or rK~='r')then
e.sc=g
local A=e.m[1]and e.m[aj(#e.m)]aS(g,rK:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
end
do
local a,bj,bn,c6,fc,gB,la,t2,y=Sim.coldEnv[7210]()
zOo[77]=function(u)local m=a.year();return m>=u[2]and(u[3]==0 or m<=u[3])end
zOo[78]=function(c,z,kC)c.rul=c.rul or{}c.rul[z]=a.st.day
y.touch(c)if not kC then
local r=c6:get(z)if a.Press and a.Press.note then a.Press.note('town',r[5],c.id,y.pair(c))else a.news(r[5],c.id,y.pair(c))end
end
end
zOo[79]=function(c,z)if c.rul then c.rul[z]=nil;if not next(c.rul)then c.rul=nil end end
y.touch(c)end
zOo[80]=function()local q=a.st
if not q or not q.towns then return end
local m=a.year()local Y=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if not(Y and Y.c==c.id)and y.pop(c)>=60 then
local y1=m>=1919 and m<=1933 and bj(q.seed,c.nat or 1,9001)%3==0
if y1 and not bn(c,'dry')then t2(c,'dry',not c.cap)elseif not y1 and bn(c,'dry')then la(c,'dry')end
local n=bj(q.seed,c.id,m,9002)%100
local u=fc[bj(q.seed,c.id,m,9003)%#fc+1]if n<8 and u[1]~='dry'and gB(u)and not bn(c,u[1])then t2(c,u[1],true)elseif n>=95 and c.rul then
for B,gH in ipairs(fc)do local z=gH[1];if c.rul[z]and z~='dry'then la(c,z);break end end
end
end
end
end
end
do
local BR,CG,Dr,E,G,I,K,M,N,R,X,Z,a,aK,bj,bn,bp,d,d6,dI,dc,fX,gS,hD,hT,iI,ir,pU,pY,q7,s,tD,wR,xS,y,zZz=Sim.coldEnv[7211]()
zOo[81]=function(l)return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
zOo[82]=function(z,eN,bS)local ia=a.Games
if ia and ia[z]then return ia[z](eN,bS)end
bS(Z(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
zOo[83]=function(w)return w.name and G(w.name)or w.kind=='car'and d(-8663)or w.kind=='cart'and d(-8664)or d(-8665)end
zOo[84]=function(bq)local ms=a.Law;return ms and ms.wanted and ms.wanted(bq)end
zOo[85]=function(r,h)local q,b=a.st,a.st.hero
local l=''if h.t then q.min=Z(q.min+h.t,0,a.DAY-1);r.road=r.road+h.t end
a.Self.apply(h,{as={e='energy',h='health',s='food',m='mood',st='stress',c='cash',r='stock',t='_',k='_'},why='road',from='world',pay='road',floor=3})
if h.rob then
local j=M(b.cash,b.cash*h.rob//100+R)if j>0 then a.pay('hero',{b.town,'folk'},j,'road');l=' '..d(-8773)..a.money(j)..'.'end
end
local w=r.m=='ride'and ir()if w and h.k then w.cond=N(0,w.cond+h.k)end
if w and h.fix then q.min=M(a.DAY-1,q.min+25)end
if h.hurt then E.fx({health=-4},'road');l=l..' '..d(-8774)end
if b.health<3 then b.health=3 end
return l
end
zOo[86]=function(h)local l={}local function r(w,ab)if w and w~=0 then l[#l+1]=a.T(ab)..' '..(w>0 and'+'or'')..w end end
r(h.t,{'42o','42o'});r(h.e,{'03s','03s'});r(h.h,{'03r','03r'});r(h.s,{'03t','03t'})if h.c then l[#l+1]=(h.c>0 and'+'or'')..a.money(h.c*R)end
r(h.r,{'0SE','0SE'});r(h.k,{'42p','42p'})
return l[1]and' ('..table.concat(l,', ')..')'or''end
zOo[87]=function(r)return r.at or hT(r)[5][r.i]end
zOo[88]=function(r)return r.d==1 and#hT(r)[5]or 1 end
zOo[89]=function(r)return K.owner(dI(r))==a.st.hero.town end
zOo[90]=function(r)return math.abs(dc(r)-r.i)+r.rest end
zOo[91]=function(r)local b=a.st.hero
local af=K.route(b.town,r.to,'foot')local n=af and af.legs[1]if not n then return false end
for g,p in ipairs(a.st.roads)do if p==n then r.r=g end end
r.d=n[1]==b.town and 1 or-1
r.i=r.d==1 and 1 or#n[5]local bY=0
for B,p in ipairs(af.legs)do bY=bY+p[3]end
r.rest=(bY-n[3])//K.KM
return true
end
zOo[92]=function(aq,z)local b=a.st.hero
xS.id=z
for B,n in ipairs(K.roadsOf(b.town))do
if n[1]==aq or n[2]==aq then X.by.go.run(b,E.town(),nil,{to=aq,mode=xS});return end
end
b.town=aq;b.seen[aq]=true
end
zOo[93]=function()I.center,I.sel,I.big=E.town().cells[1],nil,false
I.pin=I.center
end
zOo[94]=function(r,k)local n=bj(a.st.seed,a.st.day,r.r,(k or r.i)//3)%10
if n<6 then return 1 end
if a.winter()then return n<8 and 4 or n==8 and 5 or 3 end
return n<9 and 2 or 3
end
zOo[95]=function(r)local k,u=r.i+r.d,dc(r)local g,j=hD(r,k),0
while(u-k)*r.d>=0 and hD(r,k)==g do j=j+1;k=k+r.d end
return G(iI[g])..d(-8778)..N(1,j)..((u-k)*r.d>=0 and d(-8779)..G(iI[hD(r,k)])or d(-8780))end
zOo[96]=function(r,g)local cZ=hT(r)[5][r.i+r.d]local eI=hD(r,r.i+r.d)local o=K.raw(cZ)
local zO=o=='h'or o=='H'or o=='m'local w=r.m=='ride'and ir()if not w then
local aG=(zO and 100 or o=='f'and 85 or 75)*tD[eI]//100
local u=E.tire(eI==4 and 3 or 2,true)if g==2 then return aG*7//10,N(1,u*3//2),3+(zO and 4 or 0)+wR[eI],0 end
return aG,u,eI==5 and 3 or 0,0
end
local k2=w.kind=='car'local aG=(w.mins or k2 and 12 or 30)*(g==2 and 75 or g==3 and 130 or 100)//100*tD[eI]//100
local fG=2+wR[eI]//2
fG=(g==2 and fG*(80+Dr[eI])//100 or g==3 and fG*4//10 or fG)+(w.cond<4 and 4 or 0)return aG,g==2 and 2 or 1,fG,k2 and(g==2 and 2 or 1)or 0
end
zOo[97]=function(r,aP)local q,b=a.st,a.st.hero
q.way=nil
local C=r.job
if C and b.town==C[5]then
local cI=r.road-C[2]local j=cI<=0 and C[1]or cI<=60 and C[1]//2 or 0
j=Z(j,0,N(0,q.towns[C[4]].folk))if j>0 then a.pay({C[4],'folk'},'hero',j,'parcel')end
aP=(aP and aP..' 'or'')..(j==0 and d(-8781)or cI>0 and d(-8782)..a.money(j)..'.'or d(-8783)..a.money(j)..'.')
end
pY()a.save()s.home('place')if aP then a.note(aP)end
end
zOo[98]=function(bq,aI)local q,b=a.st,a.st.hero
q.way,zZz.gb0=nil,nil
if b.town~=aI then q7(aI,'law')end
pY()s.home('place')a.note(d(-8784))
local ms=a.Law
local x=ms and(ms.border or ms.arrest)if x then x(bq,aI)else
local ee=M(b.cash,50*R)if ee>0 then a.pay('hero',{aI,'gov'},ee,'fine')end
E.fx({mood=-20})q.min=a.DAY-1
a.news({'29H','29H'},0,K.natName(bq),a.money(ee))
end
a.save()end
zOo[99]=function(A,aq)local q,b=a.st,a.st.hero
if bn()or aq==b.town then return false end
if E.held(b)then return aK(E.held(b))end
local w
if A=='ride'then
w=ir()if not w or w.cond<=0 then return aK(d(-8786))end
if w.kind=='boat'then return aK(d(-8787))end
local am=a.Things and a.Things.unable and a.Things.unable()if am then return aK(am)end
end
local r={m=A,to=aq,q=0,sp=1,road=0}if not BR(r)then return aK(d(-8788))end
q.way=r
local j=bp(r)if j>=4 then r.ask={j*10+a.rnd(2)*R,j*(w and(w.mins or w.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),b.town,aq}end
s.home('way')return true
end
zOo[100]=function(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-8789))end
zOo[101]=function()local r=a.st.way
if not r or r.ev then return end
local w=r.m=='ride'and ir()if pU(r)then gS(r)elseif r.m=='ride'and not(w and w.cond>0 and(w.kind~='car'or(w.fuel or 0)>0))then r.m='foot';a.note(d(-8790))
else CG(r)end
end
zOo[102]=function(g)local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local w
if r.m=='ride'then
w=ir()if not w or w.cond<=0 then return aK(d(-8791))end
if w.kind=='car'and(w.fuel or 0)<=0 then return aK(d(-8792))end
end
local cZ=hT(r)[5][r.i+r.d]local gE,cb=K.nat(dI(r)),K.nat(cZ)
if gE~=cb and gE>0 and cb>0 and r.pass~=cZ then r.ev='b';return true end
local aG,u,fG,zr=d6(r,g)if q.min+aG>a.DAY then return aK(d(-8793))end
if b.energy-u<5 then return aK(d(-8794))end
r.sp,r.ask=g,nil
r.road=r.road+aG;q.min=q.min+aG
b.energy=b.energy-u
E.fx({food=-(aG//40)})r.i=r.i+r.d
if w and zr>0 then w.fuel=N(0,(w.fuel or 0)-zr)end
local dU
if fG>0 and a.rnd(100)<=fG then
if w then
fX('drive',{v=w,pace=g},function(bI)
if bI>=50 then return end
w.cond=N(0,w.cond-2)a.note(w.cond==0 and d(-8791)or w.kind=='car'and d(-8795)or d(-8796))
end)else E.fx({health=-3},'road');if b.health<3 then b.health=3 end;dU=d(-8797)end
end
if r.i==dc(r)then
local n=hT(r)local aI=r.d==1 and n[2]or n[1]if aI~=b.town then q7(aI,w and w.kind or'foot')end
if w and w.town then w.town=b.town end
if b.town==r.to or not BR(r)then gS(r,dU);return true end
dU=(dU and dU..' 'or'')..d(-8798)..y.name(E.town())..'.'else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local j=w and 10+a.rnd(8)or a.rnd(10)if j==r.last then j=w and 11+(j-10)%8 or j%10+1 end
r.ev,r.last,r.q=j,j,0
end
end
if dU then a.note(dU)end
return true
end
end
Sim.ov=zOo error('',0)
