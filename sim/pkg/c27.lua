local zOo={}
do
local Ag,E,EQ,ER,G,J,L,N,O,Q,T,V,_,a,aH,af,ag,am,an,aq,bM,bR,bw,d,dH,fk,ft,hD,iD,iS,ix,jI,mX,nJ,q0,rh,rw,s,sC,uq,w,xu,xz=Sim.coldEnv[6945]()
zOo[1]=function(i)local v=ix:get(i.id);return G(i.t2 and v.t2 or v.t)end
zOo[2]=function(c,b,j,h)local S,en=c.job,c.health
local cj=S.due
local n=ER(c,b,j,h)if c.dead or c.job~=S then return n end
local r,q=bM(),a.st
if r.tempo==3 then c.energy=N(0,c.energy-8);E.fx({mood=-2})elseif r.tempo==1 and c.skill<af.tier[S.tier].top and a.rnd(10)==1 then c.skill=c.skill+1 end
S.wn=(S.wn or 0)+1
c.workDay=q.day
a.Career.shift(c,b)local l,f=iS(b,S.plot)if l and(l[1]==15 or l[1]==16)and a.weekday()==6 then bw(1)end
if S.due>cj and c.health>=en then n=ag(d(-544),aq(S.due))end
if a.weekday()==3 and q.day-r.ev>=(q.detail==1 and 75 or q.detail==3 and 20 or 40)and am.waiting()==0 and a.rnd(100)<=40 and not(c.jail or c.army)then
local P={}for k=1,9 do if k~=r.ei then P[#P+1]=k end end
local bD=a.Self.choose(P,'wk')if am.push('wk3',{id='e'..bD,t2=l and l[2]==1 or nil})then r.ev,r.ei=q.day,bD end
end
return n
end
zOo[3]=function(c,b)local bJ=c.job.tier
local n=EQ(c,b)local S=c.job
if S.tier~=bJ then a.Bio.post(c);return ag(d(-4936),O.title(b,S.plot,S.tier),aq(jI(c,S)))end
return n
end
zOo[4]=function()local q,c,r=a.st,a.st.hero,bM()local S=c.job
if not(S and S.town==c.town and iS(q.towns[S.town],S.plot))then return d(-463)end
if q.day-r.hl<7 and not r.hc then return ag(d(-4937),N(1,7-(q.day-r.hl)))end
if c.energy<20 then return d(-4938)end
end
zOo[5]=function()local aj=xz()if aj then return a.note(aj)end
local q,c,r=a.st,a.st.hero,bM()local M=r.hc or iS(q.towns[c.job.town],c.job.plot)[3]
c.energy=c.energy-8
r.hc,r.hl,r.hn=nil,q.day,N(r.hn,q.day+14+a.rnd(14))fk(M,{lv=c.skill<30 and 1 or c.skill<60 and 2 or 3,hard=true},function(bt)local n=ft(bt)if#r.log<4 and(n==3 and a.rnd(2)==1 or n==0 and a.rnd(3)==1)then r.log[#r.log+1]={k=M,s=n,d=q.day+15+a.rnd(40)}end
r.hk=r.hk+1
local au=''local cS,aA=dH()if cS then
local k=n>0 and bR(cS,N(Q,aA*({4,9,16})[n]//100),'bonus')or 0
if k>0 then au=ag(d(-4939),aq(k))end
au=au..mX(({1,1,2,4})[n+1])if n==0 then E.fx({mood=-8});au=au..d(-4940)end
if n==3 then
E.fx({mood=8});bw(2);r.h3=r.h3+1
au=au..d(-4941)if r.h3%5==0 then c.hasRec=true;au=au..d(-4942)end
end
end
q0(n,M,au)
end)end
zOo[6]=function(at)local c,r=a.st.hero,bM()if c.town==at then return true end
local bs,ar,mA,dd
for C,l in ipairs(J.roadsOf(c.town))do if l[1]==at or l[2]==at then bs=l end end
if not bs then return false,d(-670)end
for C,A in ipairs(J.MODES)do
local aG,x=J.leg(bs,A)if aG and(not ar or aG<ar)then ar,mA,dd=aG,A,x end
end
local cS=dH()or'world'local v5=bR(cS,dd,'fare')local aa,aL=T.run(T.by.go,nil,{to=at,mode=mA})if not aa or c.town~=at then
if v5>0 then a.pay('hero',cS,L(v5,c.cash),'fare')end
return false,aL
end
if mA.tag and a.st.day>=r.road and am.waiting()==0 and a.rnd(100)<=55 and not c.dead then
local f=a.rnd(8)if f==r.rl then f=f%8+1 end
if am.push(f==5 and'wk2'or'wk3',{id='r'..f,c=at})then r.rl,r.road=f,a.st.day+6 end
end
return true
end
zOo[7]=function(o)
local c=a.st.hero
if not o.on and c.town==o.c then
o.on,o.e=true,a.st.day+o.days
bR(dH()or'world',o.m,'trip')end
end
zOo[8]=function(i)local r,c=bM(),a.st.hero
r.tno=0
local o={c=i.c,h=c.town,k=i.kd,s=a.st.day,e=a.st.day+i.n+3,days=i.n,p=0,n=5+i.n//2,d=-1,u={},m=i.m}
r.trip=o
local aa=hD(i.c)rh(o)return G(aH:get(i.kd)[2])..' '..(o.on and d(-4964)or d(-4965))
end
zOo[9]=function(aD,i)local r,c=bM(),a.st.hero
if aD=='go'then return Ag(i)elseif aD=='more'then
if a.rnd(100)<=51+E.q(5)*10 then i.m=i.m+N(Q,i.m*6//10)else E.fx({mood=-4})end
return ag(d(-4966),aq(i.m))..Ag(i)..' '
elseif aD=='no'then
r.tno=r.tno+1;r.tn=a.st.day+45*r.tno
return r.tno>1 and d(-4967)or''end
r.hc=i.kd
return''end
zOo[10]=function(o)local p=o.p*10//o.n;return p<6 and 1 or p<10 and 2 or p<15 and 3 or 4 end
zOo[11]=function()local r,c,q=bM(),a.st.hero,a.st
local o,S=r.trip,c.job
local t=xu(o)r.trip,r.tc=nil,(r.tc or 0)+1
local n=''if o.g then
for C,g in ipairs(c.pp)do if g.town==o.h then g.rel=V(g.rel+3,0,100)end end
E.fx({mood=4})n=d(-4968)
end
if S then
local cS,aA=dH()local k=bR(cS,aA*({0,10,25,45})[t]//100,'bonus')if k>0 then n=n..ag(d(-4969),aq(k))end
local cq=({0,1,3,6})[t]+(o.k=='study'and t>1 and 3 or 0)if cq>0 then n=n..mX(cq)end
if t==4 or t==3 and o.k=='study'then n=n..' '..an({rec=1,raise=t==4 and 3 or 2})
elseif t==1 then E.fx({mood=-10});r.tn=q.day+90 end
end
a.news(t==1 and{'1Dg','1Dg'}or t==2 and{'1Dh','1Dh'}or t==3 and{'1Di','1Di'}or{'1Dj','1Dj'},c.town)
am.push('wk1',{id='te'..t,c=o.c,m=n})end
zOo[12]=function(j)local r,c,q=bM(),a.st.hero,a.st
local o,i=r.trip,rw:get(j)if q.day>o.e then return a.note(d(-4974))end
if c.energy<i[3]+4 then return a.note(d(-4975))end
if q.min+i[2]*60>a.DAY then return a.note(d(-466))end
local u,au,ao=i[6],i[7],i[4]if u.gift and c.cash<4*Q then return a.note(ag(d(-256),aq(4*Q)))end
q.min,c.energy,o.u[j]=q.min+i[2]*60,c.energy-i[3],1
if i[5]>0 and a.rnd(100)>57+E.q(i[5])*10 then u,au,ao=i[8]or{},i[9],0 end
local n=G(au)local b=q.towns[o.c]if u.pal then
local aw=_.chance(b,w.find(b,'bed')[1]or 1,100)if aw then n=n..ag(d(-4976),_.name(aw))end
elseif u.bribe then
local k=bR({b.id,'biz'},(8+a.rnd(10))*Q,'bribe')E.fx({mood=-8});n=n..' +'..aq(k)..'.'if a.rnd(100)<=25 then n=n..d(-4977)..(O.caught(b,{'1Do','1Do'},90,14)or'')end
elseif u.gift then bR({b.id,'biz'},-4*Q,'gift');o.g=1
else
local l=an(u)if l~=''then n=n..' '..l end
ao=u.p or ao
end
if ao~=0 then
o.p=N(0,o.p+ao)if ao>0 then o.d=q.day end
n=n..ag(d(-4979),(ao>0 and'+'or'')..ao)end
a.note(n)end
zOo[13]=function(b,bP)local R={}for C,l in ipairs(J.roadsOf(b.id))do if bP~='train'or l[4]==1 then R[#R+1]=l end end
table.sort(R,function(i,e)if i[3]~=e[3]then return i[3]<e[3]end return i[1]+i[2]<e[1]+e[2]end)local k=#R
if k>3 then R={R[1],R[(k+1)//2],R[k]}end
if bM().rn<6 and#R>2 then R[3]=nil end
return R
end
zOo[14]=function(aG,gW)local q,c=a.st,a.st.hero
if c.ill then return d(-540)end
if c.energy<30 then return d(-4998)end
if q.min>600 or q.min+aG>a.DAY then return d(-4999)end
if not gW and(c.did.shift==q.day or a.weekday()==7)then return d(-468)end
end
zOo[15]=function()local q,c=a.st,a.st.hero
local S=c.job
if S and c.did.shift~=q.day and a.weekday()<=6 then
c.did.shift,c.shifts,c.workDay=q.day,c.shifts+1,q.day
a.Career.shift(c,q.towns[S.town])a.Story.shift(c.town)S.due,S.wn=S.due+O.shiftPay(c,S),(S.wn or 0)+1
end
end
zOo[16]=function(at,bS,bP,gW)local q,c,r=a.st,a.st.hero,bM()local aG=bS*nJ[bP]+20
local aj=uq(aG,gW)if aj then return a.note(aj)end
local aW=c.town
fk('run',{m=bP,km=bS},function(bt)local cH,fA,dL=N(0,70-bt)*aG//100,V(50+bt//2+a.rnd(12),0,100),''
q.min=q.min+aG
c.energy=N(5,c.energy-E.tire(15+aG//30))E.fx({food=-aG//40})if bt<18 and a.rnd(100)<=35 then
fA,cH=N(0,fA-35),cH+50
if a.rnd(100)<=5 then
c.health,c.hurt,r.run=0,{work=100},nil
a.news({'1E8','1E8'},0)
E.die()return iD()end
E.fx({health=-L(20,N(0,c.health-10))},'work')dL=d(-5001)end
c.town,c.seen[at]=at,true
sC()local o=r.run
if not gW then
local C,aA=dH()r.run={h=aW,to=at,m=bP,km=bS,late=cH,load=fA,day=q.day,pay=N(3*Q,(aA or 420)*(10+aG*16//600)//100)}
bR(dH()or'world',40,'trip')return a.note(dL..ag(d(-5002),w.name(q.towns[at]))..(cH>5 and ag(d(-5003),cH)or d(-5004))..'.')end
cH,fA=cH+o.late,(fA+o.load)//2
local t=3-(cH>10 and 1 or 0)-(cH>45 and 1 or 0)-(cH>120 and 1 or 0)-(fA<75 and 1 or 0)-(fA<45 and 1 or 0)if t<0 then t=0 end
local k=bR(dH()or{at,'biz'},o.pay*({20,60,100,135})[t+1]//100,'wages')r.run,r.rn=nil,r.rn+1
local n=dL..(t==0 and d(-5005)or t==1 and d(-5006)or t==2 and d(-5007)or d(-5008))
..' '..(cH>5 and ag(d(-5009),cH)or d(-5010))..'. '..(bP=='lorry'and d(-5011)or bP=='bus'and d(-5012)or d(-5013))..': '..fA..'%. '
..ag(d(-5014),aq(k))..mX((2+t)//2)if r.rn%6==0 and r.rn<=18 then n=n..d(-5015)end
a.news({'1EO','1EO'},at,w.pair(q.towns[o.to]),aq(k))
q0(t,'run',n)if a.Echo and a.rnd(100)<=30 then a.Echo.push('rn_'..(bP=='train'and 5+a.rnd(2)or a.rnd(5)),{})end
end)end
zOo[17]=function()local q,c,r=a.st,a.st.hero,bM()if c.energy<15 then return a.note(d(-5017))end
if q.min+240>a.DAY then return a.note(d(-466))end
local C,aA,b=dH()local M=iS(b,c.job.plot)[3]q.min,r.rest=q.min+240,q.day+10
c.energy=N(5,c.energy-E.tire(20))fk(M,{lv=c.skill<30 and 1 or c.skill<60 and 2 or 3,call=true},function(bt)
local n=ft(bt)local k=bR(dH()or'world',N(3*Q,aA*6//100)*({20,60,100,135})[n+1]//100,'wages')if n>1 then bw(n-1)end
q0(n,M,ag(d(-5014),aq(k))..mX((2+n)//2))end)end
zOo[18]=function(t,h,m,hM)local r=bM()local bl=(hM-12)//3
for j=1,3 do
s.btn(h+(j-1)*(bl+6),m,bl,42,j==1 and d(-5091)or j==2 and d(-5092)or d(-5093),function()r.tempo=j end,nil,r.tempo==j)
end
end
end
do
local AD,E,FP,G,J,L,N,O,Q,T,V,W,a,a6,aA,aH,ag,am,aq,b4,bR,bw,cl,cp,ct,d,dJ,da,dl,fb,gY,gp,h1,i5,iO,jE,jf,mf,mw,nc,oC,py,s,tD,tG,w,wH,wv,xK,yW,ze=Sim.coldEnv[6946]()
zOo[19]=function(aG)local q=a.st
if q.min+aG>a.DAY then a.note(d(-466));return false end
q.min=q.min+aG
return true
end
zOo[20]=function(k)return k>=70 and d(-5123)or k>=50 and d(-5124)or k>=30 and d(-306)
or k>=15 and d(-307)or d(-5125)end
zOo[21]=function(bQ,au,aU,a3)s.ask(bQ,au,aU,a3)end
zOo[22]=function(z,h,aU,eY,et)local i=T.by[z]
return{'b',aU or G(i.name),function()local aa=T.run(i,nil,h)if W().dead then a.forget();s.home('dead')elseif aa and et then et()end
end,eY,T.can(i,nil,h)}end
zOo[23]=function(c)return c.job and a.Work.weekPay(c,c.job)or a.st.civ and a.st.civ.of and a.wx(1240)or 0 end
zOo[24]=function(f,K,nc,bM,ad)local A=dl()aA('world','hero',K,'loan')A.ln[#A.ln+1]={k=f,p=K,r=nc,w=bM,s=0,t=W().town,at=ad}
end
zOo[25]=function(K)local A=dl()aA('world','hero',K,'loan')for C,P in ipairs(A.ln)do if P.k=='m'then P.p=P.p+K;P.w=N(P.w,P.p//20);return end end
A.ln[#A.ln+1]={k='m',p=K,r=0,w=N(2*Q,K//20),s=0,t=W().town}end
zOo[26]=function(A,k)
table.remove(A.ln,k)a.news({'1Hk','1Hk'},0)end
zOo[27]=function(k,K)local A,c=dl(),W()local P=A.ln[k]K=L(K,P.p)if c.cash<K then return a.note(a.F(d(-3979),aq(K)))end
aA('hero','world',K,'loan')P.p=P.p-K
if P.p<=0 then gY(A,k)end
end
zOo[28]=function(c,A,P)for j in pairs(A.own)do O.sell(j,false,true)end
if c.cash<P.p then
local pz,sj,jZ
for C,b in ipairs(a.st.towns)do
for j=1,#b.plots do
if b.plots[j]>>16&3==2 and b.plots[j]&63>0 and not(c.home and c.home.town==b.id and c.home.plot==j)then
local y=b.id*1000+j==P.at and 2000000000 or w.price(b,j)if y>(jZ or 0)then pz,sj,jZ=b,j,y end
end
end
end
if pz then
local ah=w.at(pz,sj).name
T.by.sell.run(c,pz,nil,sj)a.news({'1Hl','1Hl'},0,ah)
end
end
local h=L(c.cash,P.p)if h>0 then aA('hero','world',h,'loan');P.p=P.p-h end
end
zOo[29]=function(g,l)return g//48000*l+g%48000*l//48000 end
zOo[30]=function(c,A)for k=#A.ln,1,-1 do
local P=A.ln[k]local qf=xK(P.p,P.r)local cj=L(P.w,P.p+qf)if c.cash<cj and c.cash+c.bank>=cj then aA('bank','hero',cj-c.cash,'deposit')end
P.p=P.p+qf
if c.cash>=cj then
aA('hero',{P.t,'biz'},L(qf,cj),'interest');aA('hero','world',cj-L(qf,cj),'loan')P.p,P.s=P.p-cj,0
else
P.s=L(5,P.s+1)if P.s==1 then a.news({'1Hm','1Hm'},0,aq(cj))
elseif P.s==3 then a.news({'1Hn','1Hn'},0)elseif P.s==4 then a.news({'1Ho','1Ho'},0)end
if P.s>=4 then jE(c,A,P)elseif P.s==3 then
local h=L(c.cash,P.p)if h>0 then aA('hero','world',h,'loan');P.p=P.p-h end
end
if P.s==5 and P.p>0 then
if not c.insolvent then
c.insolvent=a.st.day+336
c.defaulted=true
for C,p in ipairs(A.ln)do
p.r,p.w,p.s=0,N(1,p.w//2),0
end
a.news({'1Hp','1Hp'},0)
end
bw(P.t,-3);E.fx({mood=-6})end
end
if P.p<=0 then gY(A,k)end
end
end
zOo[31]=function(l)return l//10 ..d(-5236)..l%10 ..'%'end
zOo[32]=function(p,k)return k*p.p//1000*1000+k*p.p%1000 end
zOo[33]=function(j,lu)local A,c,x=dl(),W(),fb()local p=A.a[j]if not x or p.dead then return a.note(d(-5272))end
local D=A.own[j]or{n=0,b=0}
local Al=p.p*(1000+x)local k=L(L(lu,c.cash,400000)*1000//Al,320000//p.p-D.n)if k<1 then return a.note(d(-5273))end
local o=(k*Al+999)//1000
aA('hero','world',o,'stock')D.n,D.b=D.n+k,D.b+o
A.own[j]=D
a.note(ag(d(-5274),k,aq(o)))end
zOo[34]=function(j,iH,Dp)local A,x=dl(),fb()local p,D=A.a[j],A.own[j]if Dp then x=x or 25 end
if not x or not D then return a.note(d(-5275))end
local k=iH and N(1,D.n//2)or D.n
local y=k*p.p
local b0=y//1000*(1000-x)+y%1000*(1000-x)//1000
local aI=k==D.n and D.b or D.b//2
aA('world','hero',b0,'stock')D.n,D.b=D.n-k,D.b-aI
if D.n<1 then A.own[j]=nil end
a.note(ag(b0>=aI and d(-5276)or d(-5277),aq(b0),aq(math.abs(b0-aI))))
end
zOo[35]=function(p)if not p.s or a.st.day-p.s>120 then return d(-5278)end
if p.r==0 then return d(-5279)end
return p.r>=115 and d(-5280)or p.r<=87 and d(-5281)
or d(-5282)end
zOo[36]=function(A,j,p)p.p,p.v,p.x,p.dead=4,4,nil,true
A.nw={a.st.day,j,9}end
zOo[37]=function(bk,K)if K<=0 or a.st.towns[bk[1]][bk[2]]<K then return 0 end
aA(bk,'hero',K,'dividend')return K
end
zOo[38]=function(A)local i,q=A.a,a.st
local bM=q.day//7
local function v(j,n,k)return a6(q.seed,bM,j*8+n)%k+1 end
local wO=v(0,0,420)==1
local K,e0=0,0
for j,p in ipairs(i)do
local cg,f=p.p,p.k
if f==2 and not p.dead then
local b=q.towns[p.c]local o=w.scan(b)local l6=p.o*((o.n[p.u]or 0)==0 and 50 or 70+(o.jobs>0 and(b.emp or 0)*30//o.jobs or 0))//100
p.v=N(24,p.v+(l6-p.v)//40+p.v*(v(j,1,41)-21)//2000)if v(j,2,60)==1 then
local cq=v(j,3,2)==1
p.v,p.p=p.v*(cq and 115 or 85)//100,p.p*(cq and 108 or 92)//100
A.nw={q.day,j,cq and v(j,4,4)or 4+v(j,4,4)}if next(A.own)then a.news({'«{1}»: {2}','"{1}": {2}'},0,py(p),i5:get(cq and'good'or'bad')[A.nw[3]-(cq and 0 or 4)])end
end
if p.x then
p.p=p.p*126//125+1
if q.day>p.x then
jf(A,j,p)if next(A.own)then a.news({'1IZ','1IZ'},0,py(p))end
end
else p.p=p.p+(p.v-p.p)//20 end
if not p.dead then p.p=N(4,p.p*(975+v(j,5,49))//1000);K=K+p.p*1000//p.o;e0=e0+1 end
elseif f==3 then
p.v=V((p.v*(995+v(j,1,9))+500)//1000,100,40000)if v(j,2,220)==1 then p.v=p.v*3//5;A.nw={q.day,j,10}end
p.p=N(50,p.p+(p.v-p.p)*3//10+v(j,3,21)-11)
elseif f==5 then p.p=V(p.p*(856+v(j,1,287))//1000,20,900000)end
if wO and(f==2 and not p.dead or f>=4)then p.p=N(4,p.p*62//100)end
local fm=p.h
fm[#fm+1]=cg
if#fm>24 then table.remove(fm,1)end
end
for C,p in ipairs(i)do if p.k==4 and e0>0 and A.mean then p.p=N(50,p.p*V(K//e0*1000//A.mean,500,1500)//1000)end end
A.mean=e0>0 and K//e0 or nil
if wO then
A.nw={q.day,0,11}if next(A.own)then a.news({'1Ia','1Ia'},0)end
end
A.q=(A.q or 0)+1
if A.q>=12 then
A.q=0
local b0,bO=0,1
for z,b in ipairs(q.towns)do if b.cap and b.nat==J.natOf(E.town())then bO=z end end
for j,D in pairs(A.own)do
local p=i[j]if p.k==1 then b0=b0+bR({bO,'gov'},D.n*10)elseif p.k==2 and not p.dead and not p.x then b0=b0+bR({p.c,'biz'},D.n*p.v*9//1000)
elseif p.k==4 and i[2]then b0=b0+bR({i[2+bM%e0].c,'biz'},D.n*p.p*7//1000)end
end
if b0>0 then a.news({'1Ib','1Ib'},0,aq(b0))end
end
end
zOo[39]=function(b,j)local c=W();return b.plots[j]>>16&3==2 and b.plots[j]&63>0 and not(c.home and c.home.town==b.id and c.home.plot==j)end
zOo[40]=function(c,b,j,h)local A=dl()local I=b.id*1000+h
local p=A.ipo[I]local cj=p and w.price(b,h)//100*p.s
local F=FP(c,b,j,h)if p then aA('hero','world',L(c.cash,cj),'issue');A.ipo[I]=nil end
A.o[I]=nil
return F
end
zOo[41]=function(c,A)
for I,p in pairs(A.ipo)do
local b,j=a.st.towns[I//1000],I%1000
if not b4(b,j)then A.ipo[I]=nil
else
local m=w.yield(b,j)aA('hero','world',L(c.cash,m*p.s//100),'issue')p.m=V(p.m+(m>0 and 1 or-3),0,100)if p.s>50 and p.m<15 then
a.news({'1JG','1JG'},0,w.at(b,j).name)
T.by.sell.run(c,b,nil,j)elseif a6(a.st.seed,a.st.day,I,7)%40==0 and b.id==c.town and am.waiting()==0 then am.push('sx_meet',{key=I})end
end
end
end
zOo[42]=function(i,k)local p=dl().ipo[i.key];if p then p.m=V(p.m+k,0,100)end end
zOo[43]=function(i)return G(w.at(a.st.towns[i.key//1000],i.key%1000).name)..d(-5330)end
zOo[44]=function(i)if W().cash<10*Q then a.note(cp(d(-5332)));return false end
aA('hero',{W().town,'biz'},10*Q,'issue');da(i,12)return d(-5333)end
zOo[45]=function(i)da(i,dJ(50)and 10 or-4);E.fx({mood=-2});return d(-5335)end
zOo[46]=function(i)da(i,16);E.fx({mood=-5});return d(-5337)end
zOo[47]=function(i)return ag(d(-5339),iO(dl().a[i.i]))end
zOo[48]=function(i)
local p=dl().a[i.i]if W().cash<30*Q or not fb()or p.dead then a.note(cp(d(-5341)));return false end
p.p=p.p*(dJ(45)and 125 or 80)//100
O.buy(i.i,30*Q)return d(-5342)end
zOo[49]=function(p)local v=p.d
local tv=(p.ad and 100 or({135,180,110,115})[p.tm])*(100-E.q(5)*3)//100*(600-V(bw(p.t.id),-60,60))//600*(100-(v.m or 0))//100
if v.f then tv=tv*3//4 end
return oC(p.t,p.i)//100*N(tv,v.f and 54 or 72)
end
zOo[50]=function(p)p.d.u=a.st.day;dl().o[p.key]=p.d;return p.d end
zOo[51]=function(p)local aj=(p.d.no or 0)-a.st.day
if aj>0 then a.note(d(-5345)..aj..'.');return true end
end
zOo[52]=function(p)return V(({35,18,55,45})[p.tm]+E.q(5)*8+bw(p.t.id)//5+a.Self.regard(p.t)*4,5,90)end
zOo[53]=function(p)return V(22+({0,-18,5,30})[p.tm]+E.q(1)*6-bw(p.t.id)//4+(a.Self.is('cruel')and 8 or 0),5,85)end
zOo[54]=function(p,k)if ct(p)then return end
if W().cash<k then return a.note(d(-5346))end
if not gp(20)then return end
local v=cl(p)local l=k*100//N(1,tD(p)//100)//100
if l>=100 then
v.a,v.no,v.t=k,nil,nil
a.note(l>=160 and d(-5347)or ag(d(-5348),aq(k)))
return true
end
v.t=(v.t or 0)+(l<40 and 2 or 1)local bi=(E.q(5)>=2 and 4 or 3)-v.t
local n=l<40 and d(-5349)or l<75 and d(-5350)
or d(-5351)if bi<=0 then v.t,v.no=nil,a.st.day+10;n=n..d(-5352)
else n=n..d(-5353)..bi..'.'end
a.note(n)return bi<=0
end
zOo[55]=function(p)local v=p.d
if ct(p)then return end
if v.day==a.st.day then return a.note(d(-5354))end
if(v.m or 0)>=15 then return a.note(d(-5355))end
if not gp(60)then return end
cl(p).day=a.st.day
if dJ(wH(p))then
v.m=(v.m or 0)+5
a.note(d(-5356))
else
a.note(G(i5:get('coax')[p.tm]))if dJ(25)then v.no=a.st.day+5 end
end
end
zOo[56]=function(p)local v,c,z=p.d,W(),p.t.id
if ct(p)then return end
if v.f then return a.note(d(-5357))end
if not gp(60)then return end
cl(p)if dJ(yW(p))then
v.a,v.f=nil,1
bw(z,-5)return a.note(d(-5358))
end
v.no=a.st.day+30
local n=bw(z)>=25 and d(-5359)or p.tm==2 and d(-5360)or d(-5361)
bw(z,-3)if dJ(26+(c.fame[z]<0 and 10 or 0))then
local em=L(c.cash,60*Q)if em>0 then aA('hero',{z,'gov'},em,'fine')end
E.fx({mood=-20})a.news({'1Jo','1Jo'},0,{'1Jp','1Jp'},aq(em))
n=n..d(-5364)end
a.note(n)end
zOo[57]=function(M,v,m)if M=='g'then return 104+(m-1)*4 end
return(M=='h'and 60 or 80)+(v==1 and 10 or v==3 and-5 or 0)+(m-1)*5
end
zOo[58]=function(k,l,dq)local er=dq*48
return k//er+(k//100)*l//480*(er+1)//(2*er)+1
end
zOo[59]=function(M,c,r,al)if(c.insolvent or 0)>a.st.day then return d(-5263)end
local jp=h1(c)+(M=='b'and al//150 or 0)
if r>0 and O.service(1)+r>jp*2//5 then
return d(-5366)end
end
zOo[60]=function(M,c,b,r,al)local zc=wv(M,c,r,al)if zc then return zc end
if not w.has(b,'bank')then return d(-5367)end
if tG(M)then return M=='h'and d(-5368)or d(-5369)end
if M=='g'then if al>O.limit()then return ag(d(-5370),aq(N(0,O.limit())))end return end
if c.traits and c.traits.record then return d(-5371)end
local jp=h1(c)+(M=='b'and al//150 or 0)if M=='h'and jp==0 then return d(-5372)end
end
zOo[61]=function(M,al,a3,I,v,m)local c=W()v,m=v or 2,m or 2
local k=al-al*mf[M][v]//100
local l=nc(M,v,m)local r=AD(k,l,mw[M][m])if wv(M,c,r,al)then return false end
local hR=c.cash
aA('world','hero',k,'loan')
local aa=a3()if aa==false or M~='g'and c.cash>hR+k-al//2 then aA('hero','world',L(k,c.cash),'loan');return false end
local A=dl()A.ln[#A.ln+1]={k=M,p=k,r=l,w=r,s=0,t=c.town,at=I}a.news({'1Jz','1Jz'},0,aH[M],aq(k),aq(r))
return true
end
zOo[62]=function(M,al,a3,I,et)local c=W()local df=ze(M,c,E.town(),0,al)return{'b',M=='h'and d(-5374)or d(-5375),function()s.go('loan',{k=M,c=al,fn=a3,key=I,after=et,d=2,y=2})end,
ag(d(-5376),aq(al*mf[M][1]//100)),df}end
zOo[63]=function(p)local c=W()local u=44-c.edu*8-E.q(4)*4
if u>44 then return d(-5393)end
u=N(6,u)local de=tD(p)//100*(100+a6(a.st.seed,p.key,977)%(u+1)-u//2)//100
return ag(d(-5394),aq(de*(100-u//2)),aq(de*(100+u//2)))end
zOo[64]=function(b,B,ec)local f=a.rnd(4)local bB=i5:get(ec and'pro'or'con')[f]
bw(b.id,ec and 4 or-4)B.last={a.st.day,f,ec}a.news({'1Kj','1Kj'},b.id,ag(G(bB),E.name()),ec and'+4'or'-4')return ag(G(bB),E.name())end
end
do
local A9,As,Bg,DQ,Ds,E,Fh,G,L,N,V,W,_,a,a2,a6,aA,aB,aI,aM,aO,ad,ak,am,aq,aw,b4,bQ,bR,bw,bz,cG,cZ,ctx,d,dM,dP,dy,eb,ev,f2,gj,gr,hJ,i1,iw,jJ,k6,lm,mL,ps,q,qH,rW,rd,s,tB,w,ws=Sim.coldEnv[6947]()
zOo[65]=function(f,R)return R:find(' '..f.id..' ',1,true)end
zOo[66]=function(I)local n=q()local x=n.f[I]if x then return x end
local b,j=hJ(I)local f=b4(b,j)if not f then return end
x={k=b.plots[j]&63,m=0,pm=2,lv=1,g=1,rm='',o=1,r=40,ag=0}if DQ(f,Bg)then x.b=aB.br or ws(b)end
if f.id=='bank'then x.bl,x.tr,x.dp=2,50,0 end
if f.id=='paper'then x.tn,x.r,x.cc=1,50,w.pop(b)//8+50 end
n.f[I]=x
return x
end
zOo[67]=function(I,l2)local l=a6(a.st.seed,I,l2,85)return{f=l%5<2,n=l//5%12+1,s=l//60%16+1,age=30+l//960%41}end
zOo[68]=function(aG)if a.st.min+aG>a.DAY then a.note(d(-466));return true end
end
zOo[69]=function(k)if W().cash<k then a.note(d(-5993)..aq(k)..'.');return true end
end
zOo[70]=function(bk,k)local ds=a.st.towns[bk[1]][bk[2]]k=L(k,N(0,ds))if k>0 then aA(bk,'hero',k,'biz')end
return k
end
zOo[71]=function(k,bk,Ey)if Ey and dy(k)then return end
k=L(k,N(0,W().cash))if k>0 then aA('hero',bk,k,'biz')end
return k
end
zOo[72]=function(I)local b,j=hJ(I)local x=q().f[I]return G(w.at(b,j).name)..(x and x.b and' · '..G(ak:get(49)[x.b][1])or'')end
zOo[73]=function(P,z)for k,h in ipairs(P)do if h.id==z then return h,k end end end
zOo[74]=function(b)if W().town~=b.id then a.note(d(-931))else return true end end
zOo[75]=function(dx,au,me,a3,i,e)return function()s.ask(dx,au,me,cG(a3,i,e))end end
zOo[76]=function()return a.year()*12+a.month()end
zOo[77]=function(b,f,D)return(a6(b.id*13+f*7,gj(),861)%4+D*(b.id%2==0 and 1 or 3))%4 end
zOo[78]=function(x)return(x.m==3 and 5 or x.m+1)+select(2,x.rm:gsub('o',''))end
zOo[79]=function(x)return x.bl==1 and 50 or x.bl==2 and 26 or 12 end
zOo[80]=function(b,j,x,f)local c,y,l=W(),100,x.rv
local function h(k)y=y*k//100 end
if x.m==0 and(c.town~=b.id or c.jail or c.army)then y=40 end
h(100-L(12,N(0,w.count(b,f.id)-1)*2)+(x.family and 5 or 0))h(x.m==2 and 108 or x.m==3 and 122 or 100)if(x.inspected or 0)>a.st.day then h(108)end
h(100+(x.lv-1)*35)if f.cat=='prod'and x.lv>f2(x)then h(62)end
local ab=(x.g-1)*15
for o in x.rm:gmatch('.')do ab=ab+(iw[o]or o:find('%u')and 6 or 0)end
h(100+ab)h(x.pm==1 and 92 or x.pm==3 and 110 or 100)h(60+w.condOf(b.plots[j])*4)if l then if l.m=='gone'then h(106)else h(60+l.sh*4//5);h(l.m=='war'and 88 or l.m=='pact'and 110 or 100)end end
if i1[f.id]then
local cO=rd(b,x.k,x.o)h((cO==0 and 60 or cO==1 and 90 or cO==2 and 115 or 140)-L(5,x.sm or 0)*7)end
if i1[f.id]or x.tn then h(70+x.r*3//5)end
if x.bl then h(x.bl==1 and 80 or x.bl==3 and 125 or 100);h(70+x.tr*3//5)end
if x.tn then h(x.tn==2 and 110 or x.tn==1 and 97 or 100)end
if x.b then
h(w.count(b,rW[x.b])>0 and 106 or 94)end
if x.bo then h(120)end
if x.dl then h(130)end
if x.id then y=0 end
local x8=a6(a.st.seed,gr()//7,b.id*1000+j,77)%100
h(x8<15 and 75 or x8>=85 and 120 or 100)return V(y,0,300)end
zOo[81]=function(b,j)
local m=jJ(b,j)local n=a.st.biz
local x=m>0 and n and n.f[b.id*1000+j]local f=x and b4(b,j)return f and m*aB.pct(b,j,x,f)//100 or m
end
zOo[82]=function(b,j)return N(100,jJ(b,j)*4)end
zOo[83]=function(b,j,bJ)return N(5,jJ(b,j)*bJ//20)end
zOo[84]=function(i)return i.fr or i.p and bz(i.b or 0,i.p)end
zOo[85]=function(n,i,K)local p=aw(i)n=a.Story.sums(n:gsub('{([^{}|]*)|([^{}|]*)}',p and p.f and'%2'or'%1'))return(n:gsub('{(%a)}',function(o)if o=='n'then return p and _.name(p)or''end
if o=='m'then return aq(i.v or 0)end
if o=='b'then return i.b and bQ(i.b)or''end
if o=='w'then return i.x and G(ak:get(59)[i.x][1])or''end
if o=='h'then return i.h and G(ak:get(61)[i.h])or''end
return aq(o=='s'and K or o=='c'and i.c or 0)end))end
zOo[86]=function(i)local o={}if i.b then
local b,j,f,x=ad(i.b)o.t,o.i,o.f=b,j,x
o.r=x and x.rv
if i.rb then o.r=q().f[i.rb]and q().f[i.rb].rv end
end
if i.i then o.q=eb(q().sk,i.i);o.t=o.q and a.st.towns[o.q.town]end
o.t=o.t or E.town()return o
end
zOo[87]=function(X,i,o)return X=='a'and(i.v or 0)or X=='c'and o.i and w.price(o.t,o.i)or o.i and aI(o.t,o.i)or 100
end
zOo[88]=function(h,o)local p,l=E.q(h[1]),o.r
local k=(h[3]or 0)>0 and o.f and h[2]+o.f.r*h[3]//100+p*4 or h[2]+30+p*8
if h[4]and l then k=k-5+(l.k or 0)*8+(l.t==3 and 18 or l.t==4 and-20 or 0)end
return V(k,8,92)end
zOo[89]=function(bv,o)local l,x,k=o.r,o.f,a.rnd(100)if type(bv)=='number'then return o.i and w.condOf(o.t.plots[o.i])>=bv end
if bv=='sh'then return k<=V((l and l.sh or 50)+E.q(4)*3+5,10,90)end
if bv=='t1'then return l and l.t==1 or k<=ev({5,10},o)end
if bv=='back'then return not l or l.t~=2 or a.rnd(3)==1 end
if bv=='paper'then return mL('tn')~=nil end
return k<=V(33+(x and x.r or 50)//2+E.q(4)*3,10,90)
end
zOo[90]=function(o,k,F)local x,b=o.f,o.t
local xV=k-x.dp*As(x)//100
if xV>0 and not dM(xV,{b.id,'folk'},true)then
dM(W().cash,{b.id,'folk'})bw(b.id,-35)b.plots[o.i]=b.plots[o.i]&~(3<<16)
w.touch(b)q().f[b.id*1000+o.i]=nil
F[#F+1]=G(ak:get(63)[2])return
end
x.dp,x.tr=N(0,x.dp-k),L(95,x.tr+14)F[#F+1]=cZ(G(ak:get(63)[1]),{},k)end
zOo[91]=function(p5)for C,g in ipairs(W().pp)do if p5 and g.n==p5.n and g.s==p5.s and g.f==p5.f then return g end end
end
zOo[92]=function(h,i,o,F,n0)local c,x,l,p,Y=W(),o.f,o.r,o.q,gr()local bk,n={o.t.id,'biz'},q()local k=h.pay or h.get
if k then
k=k*ps(h.of,i,o)//100
if h.pay then k=dM(k,bk,not n0);if not k then return end else k=bR(bk,k)end
o.sum=k
end
k=h.capa and h.capa*(i.v or 0)//100 or h.capd and o.i and h.capd*w.price(o.t,o.i)//100
if k then
local t={o.t.id,h.capa and'gov'or'folk'}if k<0 then k=dM(-k,t,not n0);if not k then return end else k=bR(h.capa and t or bk,k)end
o.sum=k
end
if h.cash then if h.cash>0 then bR(bk,h.cash*40)elseif not dM(-h.cash*40,bk,not n0)then return end end
if h.buy or h.addm then
k=(i.v or 0)*(h.buy or 100)//100
if h.buy and#n.sk>=4 then a.note(d(-5994));return end
if not dM(k,bk,true)then return end
if h.buy then
n.sk[#n.sk+1]={id=n.id,fr=i.fr,x=i.x,p=k,v=k,pc=h.buy==100 and 50 or 25,q=V((i.q or 50)+(h.qa or 0),5,95),t=Y+168,dv=0,d=Y,town=o.t.id}n.id=n.id+1
elseif p then p.p,p.v,p.q=p.p+k,p.v+k*19//20,L(80,p.q+5)end
end
if h.sellq and p then o.sum=bR(bk,(i.v or 0)*h.sellq//100);table.remove(n.sk,select(2,eb(n.sk,p.id)));p=nil end
if p then
p.v=p.v*(h.qv or 100)//100
p.q=V(p.q+(h.qq or 0),5,95)p.pc=h.pct or p.pc
end
if h.read then n.ask={fr=i.fr,v=i.v,x=i.x,q=i.q,h=a.rnd(100)<=ev({4,25},o)and((i.q or 50)>=62 and 1 or(i.q or 50)>=38 and 2 or 3)or 4,d=Y+1}end
local g=Ds(i.fr)if g and(h.rel or h.buy)then g.rel=V(g.rel+(h.rel or 10),0,100)end
if l then
l.sh=V(l.sh+(h.sh or 0),5,95)l.s=V(h.stto or l.s+(h.st or 0),5,95)l.k=(l.k or 0)+(h.k or 0)if h.mode then l.m,l.u,l.mine=h.mode,Y+h.w*7,h.mine end
if h.bonus then l.b,l.bw=h.bonus[1],h.bonus[2]end
if h.owe then l.owe,l.due=(o.sum or 0)*6//5,Y+180 end
if h.back then o.sum=bR(bk,l.owe or 0)end
if h.back~=nil then l.owe,l.due=nil,nil end
if h.gone then l.m,l.u,l.sh,l.owe='gone',Y+h.gone*7,80,nil end
end
if x then
if h.mgr then x.m,x.mp=N(x.m,h.mgr),l and l.p end
x.dl,x.bo,x.id=h.deal or x.dl,h.boost or x.bo,h.idle or x.id
x.r=V(x.r+(h.nm or 0),3,100)if x.tr then x.tr=V(x.tr+(h.tr or 0),2,95)end
if x.dp then x.dp=x.dp*(100+(h.depd or 0))//100 end
x.tn=h.tone or x.tn
end
if h.cond and o.i then g=o.t.plots[o.i];o.t.plots[o.i]=w.setCond(g,V(w.condOf(g)+h.cond,1,10));w.touch(o.t)end
if h.btr then local e=mL('bl');if e then e.tr=V(e.tr+h.btr,2,95)end end
a.Self.apply({fame=h.fame,mood=h.mood,energy=h.energy,food=h.food,skill=h.skill},{town=o.t})if h.law and a.Law then a.Law.open(o.t.id,A9[i.k]or'illegal',N(400,ps(nil,i,o)*h.law//100),nil,3)end
if h.sell and o.i then
o.sum=bR(bk,i.v or 0)o.t.plots[o.i]=o.t.plots[o.i]&~(3<<16);w.touch(o.t)n.f[i.b]=nil
end
if h.yes then F[#F+1]=cZ(G(ak:get(60)[a.rnd(2)]),i)end
if h.s then F[#F+1]=cZ(G(h.s),i,o.sum)end
if h.run and x then qH(o,(i.v or 0)*h.run//100,F)end
if h.suit then aM(33,{b=i.b,p=a.rnd(900),v=ps(nil,i,o)*3},true)end
local aa
if h.try then aa=a.rnd(100)<=ev(h.try,o)elseif h.pc then aa=a.rnd(100)<=h.pc elseif h.on then aa=a2(h.on,o)end
local m=aa~=nil and(aa and h.ok or h.bad)return not m or dP(m,i,o,F,true)
end
zOo[93]=function(i,k)local o=ctx(i)if i.b and not o.f or i.i and not o.q or i.k<=10 and not o.r then
return d(-5995)end
local F={}return dP(ak:get(i.k).o[k][2],i,o,F)and table.concat(F,' ')
end
zOo[94]=function(h)return type(h)~='table'or not h.law and tB(h.ok)and tB(h.bad)end
zOo[95]=function(i,k)local D=ak:get(i.k).o[k]if D[2].pay then i.c=D[2].pay*ps(D[2].of,i,ctx(i))//100 end
local n=cZ(G(D[1]),i)if not tB(D[2])and not n:find(d(-5996),1,true)then n=n..d(-5997)end
return n
end
zOo[96]=function(C,k)
local u=a.st.scenes and a.st.scenes[1]return u and u.id=='bz'and ak:get(u.a.k).o[k]and lm[k]or nil
end
zOo[97]=function(f,i,GL)local n=q()if not GL and(gr()<n.nx or am.waiting()>0)then return end
i.k=f
if am.push('bz',i)then n.nx=gr()+21;return true end
end
zOo[98]=function(l)return l.s>=75 and d(-5998)or l.s>=50 and d(-5999)or l.s>=28 and d(-6000)or d(-6001)end
zOo[99]=function(x,l,b,j)
local i=44+(54-l.s)*3//5+(w.condOf(b.plots[j])-8)*3+(x.m==0 and 4 or x.m==1 and 0 or x.m==2 and 5 or 10)+(x.pm==1 and 14 or x.pm==3 and-14 or 0)+(l.bw and l.b or 0)+select(2,x.rm:gsub('[dw]',''))*5
if l.m=='war'then i=i+(l.mine and 20 or-14)end
return V(i,5,95)end
zOo[100]=function(l)
local P={}if l.owe and gr()>=l.due then return 10 end
if l.s<=12 then return 9 end
if l.m~='war'then P[1]=2;if l.t==4 then P[2]=2 end end
P[#P+1]=3;P[#P+1]=5
if(l.k or 0)<2 and l.t~=1 then P[#P+1]=6 end
if not l.m and l.t~=4 then P[#P+1]=4 end
if l.s>=60 and l.sh<45 then P[#P+1]=7 end
if a.rnd(4)==1 then P[#P+1]=8 end
for k=#P,1,-1 do if P[k]==l.last then table.remove(P,k)end end
return P[a.rnd(#P)]end
zOo[101]=function(k,I,l)local n,p=ak:get(62)[k],bz(I,l.p)local function ez(y)return(y:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1'):gsub('{b}','{1}'):gsub('{n}','{2} {3}'))end
a.news({ez(n[1]),ez(n[2])},0,w.pair((hJ(I))),_.pairs(p))end
zOo[102]=function(I,x,b,j)local l,Y=x.rv,gr()if not l or l.m=='gone'and Y>=l.u then
if x.ag<8 then return end
local dI=l and(l.old or 0)+1 or 0
l={p=500+dI*7+a.rnd(400),t=a.rnd(4),s=V(26+a.rnd(30)+dI*8,20,85),sh=50,l=Y,d=-99,old=dI}
x.rv=l
return aM(1,{b=I,p=l.p},true)end
if l.m=='gone'then return end
if l.bw then l.bw=l.bw>1 and l.bw-1 or nil end
l.sh=V(l.sh+V((Fh(x,l,b,j)-l.sh)*12//100,-4,4)+a.rnd(5)-3,5,95)if x.ag%2==0 then l.s=V(l.s+(50-l.sh)//40+(l.m=='war'and-2 or 0)+(l.s<45 and 1 or l.s>78 and-1 or 0),5,95)end
local k
if l.m=='war'and Y>=l.u then k=1 end
if l.m=='pact'then
if a.rnd(1000)<=11 then
k,l.sh=2,V(l.sh-4,5,95)if a.Law then a.Law.open(b.id,'illegal',aI(b,j)*9//10,nil,3)end
elseif l.t==2 and a.rnd(100)<=2 then k,l.sh=3,V(l.sh-12,5,95)elseif Y>=l.u then k=4 end
end
if k then l.m,l.mine=nil,nil;aO(k,I,l)end
if Y-(l.l or 0)>(l.s<=12 and 14 or 84)and a.rnd(5)==1 then
local f=k6(l)if f and aM(f,{b=I,p=l.p,v=f==7 and w.price(b,j)*(80+l.s//2)//100 or l.owe})then l.l,l.last=Y,f end
end
end
end
Sim.ov=zOo error('',0)
