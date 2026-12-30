local zOo={}
do
local U,X,_,a,aY,b3,bE,c5,d,fA,pj,s,z0=Sim.coldEnv[7990]()
zOo[1]=function(b,c,k,h)local n=pj(b,h.id)if h.to then
n.status=3
a.Memory.remember(h.to,'help')h.to.rel=math.min(100,h.to.rel+12);a.Self.mark('generous')return d(-12713)end
n.status=2
a.pay({c.id,'biz'},'hero',c5(h.id),'sale')
a.Mind.change(b,5)return a.T(b3[h.id])..' +'..a.money(c5(h.id))end
zOo[2]=function(k,f)local h={id=k,to=f}local aW=f and d(-12714)or d(-830)return{'b',f and _.name(f)or aW,function()s.ask(aW..'?',a.T(b3[k])..' · '..(f and _.name(f)or a.money(c5(k))),aW,function()
local B,dU=X.run(X.by.souvenir,nil,h)return dU
end)end,not f and a.money(c5(k))or nil,X.can(X.by.souvenir,nil,h)}end
zOo[3]=function(i)return a.F(d(-12721),a.T(b3[i.i]))end
zOo[4]=function()aY.fx({energy=-20});return d(-12723)end
zOo[5]=function()if a.st.hero.energy<20 then return d(-12724)end end
zOo[6]=function(i)local f=a.Secret.find({uid=i.uid})if f then f.rel=math.max(0,f.rel-4)end
return d(-12726)end
zOo[7]=function(i)
local f=i.uid and a.Secret.find({uid=i.uid})if not f or f.town~=a.st.hero.town or f.rel<40 then return d(-12727)end
end
zOo[8]=function(i)local n=pj(a.st.hero,i.i)if n then n.status=4;a.Mind.change(a.st.hero,6)end
return d(-12729)end
zOo[9]=function(b,c,k,j)if not j or not fA(j)or not a.Things.has(j)or b.books and b.books[j]then return d(-12731)end
end
zOo[10]=function(b,c,k,j)
a.Things.take(j);b.books=b.books or{};b.books[j]=true
return a.Things.name(j)..d(-12732)end
zOo[11]=function(b,c,k,j)if not j or not fA(j)or not(b.books and b.books[j])then return d(-12734)end
end
zOo[12]=function(b,c,k,j)local fz=fA(j)local ks=U.learn(fz,3,'book')b.reading=b.reading or{};b.reading[j]=(b.reading[j]or 0)+1
a.Mind.change(b,-4)return a.T(U.SK[U.SKBY[fz]][2])..' +'..ks..d(-12735)end
zOo[13]=function(b,j)return(b.reading and b.reading[j]or 0)>=3 end
zOo[14]=function(b,c,k,h)if not h or not z0(b,h.id)or not bE(b,h.p)then return d(-12737)end
if(h.p.discuss or 0)>a.st.day then return d(-12738)end
end
zOo[15]=function(b,c,k,h)local f,fz=h.p,fA(h.id)local n,j,a5=U.roll({s={4,5},sk=fz,p=f,dom='social'},'book'..h.id)f.discuss=a.st.day+7
if n>=0 then
f.rel=math.min(100,f.rel+6);a.Memory.remember(f,'studyGroup');U.learn(fz,3,'teacher')else a.Mind.change(b,2)end
return U.say(n,j,a5)end
zOo[16]=function(e,f)local b=a.st.hero
if not b.reading or f.town~=b.town then return end
for j=48,55 do
if z0(b,j)then e[#e+1]=s.action('booktalk',nil,{id=j,p=f},a.Things.name(j),d(-12743))end
end
end
end
do
local a,gq,xk=Sim.coldEnv[7991]()
zOo[17]=function(f)if type(f)~='table'then return{f or'',f or''}end
local ba,F=a.T(f),{}
for k,J in ipairs{'ru','en','zh'}do
local l=ba
if J~=a.lang and a.bankMode=='line'then l=a.within(J,a.T,f)or ba end
if k<3 then F[k]=l else F.z=l end
end
local aD=a.how[4]if aD then F[aD]=ba end
return F
end
zOo[18]=function(Q,ab)local b=a.st.hero
local J=b.miles or{}
b.miles=J
local j=0
for B,u in ipairs(J)do if u[2]==Q then j=j+1 end end
if j<(Q=='kid'and 3 or 2)then J[#J+1]={a.st.day,Q,gq(ab)}end
end
zOo[19]=function(ai)local b=a.st.hero
local bK,F={},{}for k,u in ipairs(b.miles or{})do bK[k]={k,xk:get(u[2])[1]}end
table.sort(bK,function(i,e)if i[2]~=e[2]then return i[2]>e[2]end return i[1]<e[1]end)for k=#bK,ai+1,-1 do bK[k]=nil end
table.sort(bK,function(i,e)return i[1]<e[1]end)for k,p in ipairs(bK)do
local u=b.miles[p[1]]local h=gq(xk:get(u[2])[2])F[k]={a.st.y0+u[1]//336,a.F(h[1],u[3][1]),a.F(h[2],u[3][2]),z=a.F(h.z,u[3].z or u[3][2])}
local aD=a.how[4]if aD then F[k][aD]=a.F(h[aD],u[3][aD]or u[3][2])end
end
return F
end
zOo[20]=function(b)local j,ki=0,false
for B,f in ipairs(b.pp)do
if f.town==b.town then j=j+1;ki=ki or f.kin or f.mate end
end
return 1+math.min(2,j)+(ki and 2 or 0)+(b.job and b.job.town==b.town and 1 or 0)+((b.fame and b.fame[b.town]or 0)>=20 and 1 or 0)+(b.cash+b.bank>=1000 and 1 or 0)end
end
do
local E,M,Z,a,aY,ag,b9,d,s,v3,vo,vt,y,zZz=Sim.coldEnv[7993]()
zOo[21]=function(c,g,O)local q,b=a.st,a.st.hero
local az,o=zZz.T0.who,zZz.T0.c>0 and b9.crews(c)[zZz.T0.c]
local dE=az=='hero'and vt(c)and y.land(c)or 0
local aH=zZz.T0.at and c.plots[zZz.T0.at]~=0 and y.at(c,zZz.T0.at)local Fl=aH and b9.razeCost(c,aH)or 0
O=O+Fl
if b9.purse(c,az)<O+dE then a.note(az=='hero'and d(-1008)or d(-7288));return false end
if aH and y.condOf(c.plots[zZz.T0.at])>0 then y.close(c,zZz.T0.at,'razed')end
if aH and c.rp then c.rp[zZz.T0.at]=nil end
local k=y.build(c,ag.by[g.id],false,az=='hero'and 2 or nil,zZz.T0.at)if not k then a.note(d(-12769));return false end
if dE>0 then a.pay('hero',{c.id,'gov'},dE,'land')end
a.pay(b9.acc(c,az),az=='hero'and{c.id,'biz'}or{c.id,'folk'},O,'build')local ej=o and ag.weeks(g)*b9.KIND:get(o.k)[5]//100 or 255
local cI=o and b9.late(o)if cI then ej=ej+2+a.rnd(3)end
c.plots[k]=c.plots[k]&~(255<<8)|Z(ej,1,255)<<8
aY.setWall(c,k,zZz.T0.w)if g.cap>0 or g.id=='offices'then q.plans=q.plans or{};q.plans[c.id*1000+k]={k=ag.by[g.id],r=v3(g)}end
if o then b9.done(o,cI)else q.self={t=c.id,i=k,left=ag.weeks(g)*10}end
if az=='hero'then a.Legacy.site(c,k,g)end
if zZz.T0.biz and a.Biz.start then a.Biz.start(c,k)end
local Y=az=='gov'and b9.mayorHere(c)if Y then Y.appr=M(100,Y.appr+3)end
y.touch(c)a.note(o and a.F(d(-12770),a.People.name(o),ag.weeks(g)*b9.KIND:get(o.k)[5]//100)
or a.F(d(-12771),q.self.left))s.back();s.back()return true
end
zOo[22]=function(c,k)return vo(c,k)~=nil end
zOo[23]=function(c,k)local q,b=a.st,a.st.hero
local l=vo(c,k)if not l then return end
l.left=l.left-1
l.day=q.day
q.min=q.min+210
E.fx({energy=-E.tire(22,true),food=-12})if l.left%3==0 then E.fx({health=-1},'tired')end
if l.left<=0 then
q.self=nil
c.plots[k]=c.plots[k]&~(255<<8)|1<<8
a.note(d(-12795))else a.note(a.F(d(-12796),l.left))end
end
end
do
local U,_,a,aO,d,ft,lY=Sim.coldEnv[7994]()
zOo[24]=function(b)
local oC=(b.burnout or 0)>=60 and-10 or 0
for k=1,3 do
local f=aO.member(b,k)if f then
local x=f.rs
oC=oC+a.clamp((f.rel+(x and x.tr-x.rs or 0)-20)//12,-6,6)*(k==1 and 2 or 1)end
end
return oC+a.School.support(b)end
zOo[25]=function(b,c,aa)aa=aa or a.st.day
local C=b.job
local x=ft(C)if not x or C.town~=c.id or C.trained==aa then return end
C.trained=aa
if not b.firstShift then b.firstShift=aa;a.Archive.keep(1)end
b.trades=b.trades or{}local n=b.trades[x]or{days=0}b.trades[x]=n;n.days=n.days+1
local u=lY:get(x)[n.pick]
if u and n.days%6==0 then U.learn(u[2],2,'teacher')end
if b.town~=c.id then return end
C.team=C.team or{}if C.intro and C.intro>a.st.day then return end
local dh={}for k=1,3 do local f=aO.member(b,k);if f then dh[f]=true end end
for k=1,3 do
if not aO.member(b,k)then
local bE
for B,f in ipairs(b.pp)do
if f.work==C.plot and f.town==c.id and f.age>=16 and not dh[f]and not f.kin and not f.mate then bE=f;break end
end
if not bE and#b.pp<_.MAX()then bE=_.chance(c,C.plot,100)end
if bE and bE.work==C.plot then
C.team[k]=a.Memory.id(bE)
if k==3 then local zd=a.Memory.feel(bE);zd.rs=math.min(100,zd.rs+15)end
end
C.intro=a.st.day+2
return
end
end
C.intro=a.st.day+28
end
zOo[26]=function(b,c,k,j)local C=b.job
local x=ft(C)if not x or c.id~=C.town or not lY:get(x)[j]then return d(-12829)end
local n=b.trades and b.trades[x]if not n or n.days<12 then return d(-12830)end
if n.pick==j then return d(-12831)end
if n.next and n.next>a.st.day then return a.F(d(-12832),n.next-a.st.day)end
end
zOo[27]=function(b,c,k,j)local x=ft(b.job)local n=b.trades[x]n.pick,n.next=j,a.st.day+84
return a.T(lY:get(x)[j][1])..d(-12834)
end
zOo[28]=function(b,c,k,j)if not j or not aO.member(b,math.min(3,j))or b.job.town~=c.id then return d(-12842)end
if(b.teamNext or 0)>a.st.day then return d(-12843)end
end
zOo[29]=function(b,c,k,j)local f=aO.member(b,math.min(3,j))b.teamNext=a.st.day+7
local A=a.Memory
if j==4 then
A.remember(f,'betray');f.rel=math.max(0,f.rel-20)a.Secret.add('betray',c.id,f);a.Self.mark('faithless')a.Mind.change(b,-8);b.hasRec=true
return d(-12844)
end
if j==2 then
A.remember(f,'stood');f.rel=math.min(100,f.rel+10);a.Self.mark('loyal');a.Mind.change(b,4)return d(-12845)end
local n,bc,a5=U.roll({s={5,10},sk=j==1 and'teach'or'talk',p=f,dom='work',d=A.feel(f).rs//3},'team'..j)
if n>=0 then
f.rel=math.min(100,f.rel+8);local rF=A.feel(f);rF.tr=math.min(100,rF.tr+8)if j==1 then local u=aO.spec(b);U.learn(u and u[2]or'lead',4,'teacher')else rF.rs=math.max(0,rF.rs-25)end
else a.Mind.change(b,4)end
return(n<0 and d(-12846)or j==1 and d(-12847)or d(-12848))..'\n'..U.say(n,bc,a5)
end
end
do
local a,ah,d,qI,wh=Sim.coldEnv[7998]()
zOo[30]=function(g)return g.style and a.T(wh[g.style][1])or d(-13088)end
zOo[31]=function(g)local u=wh[g.style]if not u or g.away or ah.age(g)>=18 or(g.review or 0)>a.st.day then return end
g.review=a.st.day+336
g.bond=a.clamp(g.bond+u[3],0,100)
g.lv=math.min(60,(g.lv or 5)+u[4])if ah.age(g)>=4 then ah.lift(g,u[2])end
a.Mind.change(a.st.hero,g.style==2 and 6 or g.style==5 and-6 or 0)end
zOo[32]=function(r,k,p)if not r then return 0 end
if k=='sp'and(not p or not p.uid or p.uid~=r.partner)then return 0 end
return r[k]or 0
end
zOo[33]=function(k)local r,p=a.st.hero.testament,ah.mate()local fS=0
if r then for B,z in ipairs(ah.heirs())do fS=fS+qI(r,z,p)end end
if fS==0 then return 1,1 end
return qI(r,k,p),fS
end
zOo[34]=function(b,aI,j,v)if j==v then return end
local function lj(w)return w-(w//v*j+(w%v)*j//v)end
a.pay('hero',{aI,'folk'},lj(b.cash),'estate')a.pay('bank',{aI,'folk'},lj(b.bank),'estate')end
end
do
local G,a,aY,d,nU,oG,sL=Sim.coldEnv[7999]()
zOo[35]=function(c)return{day=a.st.day,who=aY.name(),town=c.id}end
zOo[36]=function(c,z,iL,ap)local n=oG(c)n.id,n.cost,n.base,n.after,n.pop=z,ap,sL(iL),sL(a.Civic.scales(c)),G.pop(c)nU(c,'chron',n,8)nU(a.st,'sites',{town=c.id,who=n.who,day=n.day,id=z},32)
end
zOo[37]=function(c,k,g)local b=a.st.hero;b.built=(b.built or 0)+1
local n=oG(c)n.kind,n.plot=g.id,k
nU(a.st,'sites',n,32)end
zOo[38]=function(n)nU(a.st,'reports',n,12)end
zOo[39]=function(n)local aI=G.name(a.st.towns[n.town])if n.id then
return aI..' · '..a.Civic.projectName(n.id),a.F(d(-13124),
n.who,n.elapsed,n.pop,n.people,table.concat(n.after,' / '),table.concat(n.follow,' / ')),n.town
end
return aI..d(-13125),a.F(d(-13126),a.money(n.cash),n.w-n.e,n.w,n.who),n.town
end
zOo[40]=function(n)return a.st.y0+n.day//336 end
zOo[41]=function(aH,b,dB)local v=aH.dead
nU(a.st,'heritage',{who=aY.name(aH),person=not aH.name and aH.n and{n=aH.n,s=aH.s,f=aH.sex==2}or nil,day=v.day,age=v.age,town=v.town,cause=v.cause,cash=aH.cash+aH.bank,shifts=aH.shifts,rank=a.Self.class(aH),debt=aH.debt},16)
b.debt=aH.debt
local j=0
for B,f in ipairs(aH.pp)do
local A=a.Memory.last(f)if A and not f.kin and not f.mate and f.age+dB<80 and j<3 and#b.pp<a.People.MAX()then
local jC=false
for B,p in ipairs(b.pp)do if p==f then jC=true end end
if not jC then
f.age,f.rel,f.last=f.age+dB,A.k=='refuse'and 8 or 40,a.st.day
A.family=true
b.pp[#b.pp+1]=f
j=j+1
end
end
end
end
end
do
local Dl,G,Hf,I,M,N,_,a,aM,aW,bw,d,jC,o7,s=Sim.coldEnv[8001]()
zOo[42]=function(g)return aM[g]and aM[g][1]or{'?','?'}end
zOo[43]=function(b,f)for B,p in ipairs(b.pp)do if f==p then return true end end
end
zOo[44]=function(b,c,k,f)if not jC(b,f)or f.town~=c.id then return d(-13186)end
if(f.helpDay or-336)+336>a.st.day then return d(-13187)end
if b.cash<200 then return d(-13188)end
end
zOo[45]=function(b,c,k,f)a.pay('hero',{c.id,'folk'},200,'gift')f.rel,f.last,f.helpDay=math.min(100,f.rel+12),a.st.day,a.st.day
I.remember(f,'help')a.Self.deed('generous');a.Self.mark('loyal')return _.name(f)..d(-13189)
end
zOo[46]=function(b,c,k,f)if not jC(b,f)or f.town~=c.id then return d(-13186)end
if f.age>17 or f.kin then return d(-13191)end
if f.edu then return d(-13192)end
if b.cash<4000 then return d(-13193)end
end
zOo[47]=function(b,c,k,f)a.pay('hero',{c.id,'gov'},4000,'gift')f.edu,f.rel,f.last=1,M(100,f.rel+20),a.st.day
I.remember(f,'study')a.Self.deed('generous');a.Rep.add('intel',5,true);a.Rep.add('church',3)return _.name(f)..d(-13194)end
zOo[48]=function(b)return a.Self.class(b)<=2 end
zOo[49]=function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
for B,f in ipairs(b.pp)do
local J=f.mem
if J then
for k=#J,1,-1 do
local A=J[k]
if A.w<90 then A.w=A.w-5 end
if A.w<60 and q.day-A.d>3*336 or A.w<=0 then table.remove(J,k)end
end
end
local x=f.rs
if x then x.fe=N(0,x.fe-3);x.rs=N(0,x.rs-2)end
local c=q.towns[f.town]if f.edu==1 and f.age>=21 and c then
for B,z in ipairs(o7)do
local bt
for k=1,#c.plots do local g=G.isOpen(c,k)and G.at(c,k);if g and g.id==z then bt=k;break end end
if bt then
f.edu,f.work=2,bt
bw({'3EG','3EG'},0,_.full(f),G.at(c,bt).name,G.pair(c))break
end
end
end
end
end
zOo[50]=function(c,a6,du)local P={}for k=1,#c.plots do
local g=G.isOpen(c,k)and G.at(c,k)
if g and g.cap>0 then P[#P+1]=k end
end
if#P==0 then return end
local f
for J1=1,6 do
f=_.chance(c,P[a.rnd(#P)],100,true)if f then break end
end
if f and du~=nil then f.f=du end
if f and a6 then f.age=a6;if a6<18 then f.work=0 end end
return f
end
zOo[51]=function(j)return j>=70 and d(-13204)or j>=40 and d(-13205)or j>=15 and d(-13206)or d(-4283)end
zOo[52]=function(e,f)if f.rs then
for B,v in ipairs(Dl)do
local j=f.rs[v[1]]or 0
if j>=15 then e[#e+1]={'r',a.T(v[2]),Hf(j)}end
end
end
if f.mem and#f.mem>0 then
e[#e+1]={'s',d(-13207)}for B,A in ipairs(f.mem)do e[#e+1]={'t',(a.st.y0+A.d//336)..' · '..a.T(aW(A.k))..(A.u and d(-13208)or'')}end
end
local A=I.last(f)if A then
if A.family then e[#e+1]={'s',d(-13209)}end
if A.k=='refuse'then
e[#e+1]={'s',A.u=='peace'and d(-13210)or d(-13211)}
elseif A.u=='ref'then e[#e+1]={'s',d(-13212)}end
end
if f.town==a.st.hero.town then
e[#e+1]=s.action('help_friend',nil,f,nil,d(-13213))if f.age<=17 and not f.kin and not f.edu then e[#e+1]=s.action('pay_school',nil,f,nil,d(-13214))end
end
end
zOo[53]=function(f)local b=a.st.hero
if f.uid and b.inc then
for B,i in ipairs(b.inc.wait)do if i.uid==f.uid then return true end end
end
if f.trade or f.uid and(f.uid==b.pupil or f.uid==b.mentor or f.grad and not f.grad.result)then return true end
for B,A in ipairs(f.mem or{})do if A.w>=80 then return true end end
for B,D in ipairs(b.prom or{})do if a.Secret.find(D.w)==f then return true end end
for B,D in ipairs(b.sec or{})do if not D.pub and a.Secret.find(D.w)==f then return true end end
for B,lA in pairs(b.job and b.job.team or{})do if lA==f.uid then return true end end
return b.arc and b.arc.uid and b.arc.uid==f.uid
end
end
do
local I,P,U,a,aY,ap,d=Sim.coldEnv[8002]()
zOo[54]=function(b)I.change(b,-16,-5);aY.fx({mood=5,energy=10})return d(-13216)
end
zOo[55]=function(b,c,k,j)local u=P[j]if ap(u)>0 then a.pay('hero',{c.id,'biz'},ap(u),'hobby')end
b.hobbies=b.hobbies or{}local bP=(b.hobbies[j]or 0)+1
b.hobbies[j]=bP
if j==11 then
b.visited=b.visited or{};b.visited[c.id]=true
a.Archive.keep(6)local f=a.Memory.meet(c,20+a.rnd(35))if f then f.rel=math.max(20,f.rel)end
end
I.change(b,-u[4],-1)aY.fx({mood=4})
local iU=U.learn(u[2],2)local dU=a.T(u[1])..' · '..a.T(U.SK[U.SKBY[u[2]]][2])..' +'..iU
if bP%5==0 then
local n,bc,a5=U.roll({s={u[5],6},sk=u[2],d=5},'hobby'..j)if n>=0 then
if j==1 or j==2 or j==9 then
b.stock=b.stock+3;dU=dU..d(-13234)
elseif j==4 then aY.fx({health=3});dU=dU..d(-13235)elseif j==3 or j==8 then
local f=a.Memory.meet(c,18+a.rnd(40))if f then f.rel=25;dU=dU..' · '..a.People.name(f)end
else
a.Self.fame(c.id,2);a.Rep.add(j==7 and'press'or'intel',2,true)
dU=dU..d(-13236)end
end
dU=dU..'\n'..U.say(n,bc,a5)end
return dU
end
end
do
local BS,_,a,d,s=Sim.coldEnv[8003]()
zOo[56]=function(b,aG)if b.energy<15 or a.st.min+aG>a.DAY then return false end
b.energy,a.st.min=b.energy-6,a.st.min+aG
return true
end
zOo[57]=function(j)local f=_.get()f.target,f.met=j,nil
end
zOo[58]=function()s.sum(d(-13076),d(-13266),100000000,d(-13142),BS)
end
zOo[59]=function(g,P)local f=_.get()for k,j in ipairs(P)do if j==f[g]then f[g]=P[k%#P+1];break end end
end
end
do
local a=Sim.coldEnv[8004]()
zOo[60]=function()local C=a.st.hero.job
local g=C and a.Town.at(a.st.towns[C.town],C.plot)return g and g.id
end
end
do
local Ed,G,GR,I,U,_,a,d,ft,h4,s,uU,wg=Sim.coldEnv[8005]()
zOo[61]=function(b,f)if f and f.town==b.town then for B,p in ipairs(b.pp)do if f==p then return true end end end
end
zOo[62]=function(f)
if f.trade then return Ed[f.trade]end
local c=a.st.towns[f.town]if not f.work or f.work<=0 or not G.isOpen(c,f.work)then return end
local g=G.at(c,f.work).id
for B,u in ipairs(U.SK)do
if(' '..u[3]..' '):find(' '..g..' ',1,true)then return u[1]end
end
return'lead'end
zOo[63]=function(f,fW,ao)f.trade=fW
a.st.hero.mentor=a.Memory.id(f);a.Memory.remember(f,'guide')a.Body.gain(fW,ao)a.news({'41R','41R'},0,_.full(f),a.Body.craftPair(fW))a.note(a.F(d(-16476),_.name(f),a.Body.craftName(fW)))
end
zOo[64]=function(b,f)if f.trade then a.Body.gain(f.trade,120)end
local fz=ft(f)if not fz or f.course then return end
f.lessons=(f.lessons or 0)+1
if f.lessons==3 then
b.mentor=a.Memory.id(f);a.Memory.remember(f,'guide')a.news({'3IL','3IL'},0,_.full(f))
end
if f.uid and b.mentor==f.uid then U.learn(fz,2,'teacher')end
end
zOo[65]=function(b)local u=a.Career.spec(b)if u then return u[2]end
local an
for B,l in ipairs(U.SK)do if not an or U.sk(l[1])>U.sk(an)then an=l[1]end end
if b.job and U.sk(an)<20 then return ft({town=b.job.town,work=b.job.plot})or an end
return an
end
zOo[66]=function(b,f)if not GR(b,f)or f.age<16 or f.mate or f.kin then return d(-13462)end
if f.uid and b.mentor==f.uid then return d(-13463)end
if f.grad then return d(-13464)end
local p=wg(b)if p and p~=f then return d(-13465)end
if f.rel<20 then return d(-13466)end
if not f.course and U.sk(h4(b))<20 and b.skill<35 then return d(-13467)end
if(b.teachNext or 0)>a.st.day then return d(-13468)end
end
zOo[67]=function(b,c,k,f)b.pupil=a.Memory.id(f);b.teachNext=a.st.day+7
local i=f.course or{n=0,sk=h4(b)}f.course=i;i.n=i.n+1
U.learn('teach',2)f.rel=math.min(100,f.rel+3)if i.n==5 then
f.grad={sk=i.sk,level=math.max(10,math.max(U.sk(i.sk),b.skill)//2),due=a.st.day+84}
f.course=nil;b.pupil=nil;U.cnt('taught');a.Memory.remember(f,'taught')return d(-13470)end
return a.T(U.SK[U.SKBY[i.sk]][2])..' · '..i.n..'/5'
end
zOo[68]=function(i)local f=a.Secret.find({uid=i.uid})if f and f.grad and not f.grad.result then return f end
end
zOo[69]=function(i,j)local f=uU(i)if not f then return d(-13471)end
local t=f.grad
local n,bc,a5
if j==1 then n,bc,a5=U.roll({s={11,5},sk='talk',p=f,dom='work',d=(f.rs and f.rs.rs or 0)//2},'pupil'..i.uid)end
if j==1 and n>=0 then
t.result=1
a.Memory.remember(f,'partners');a.Rep.add('biz',5,true)return d(-13472)..'\n'..U.say(n,bc,a5)
elseif j==2 then
t.result=2
U.learn(t.sk,6,'teacher');a.Self.mark('modest');f.rel=math.min(100,f.rel+8)return d(-13473)end
t.result=3;a.Memory.remember(f,'wronged')f.rel=math.max(0,f.rel-15)
return d(-13474)..(j==1 and'\n'..U.say(n,bc,a5)or'')end
zOo[70]=function(i)local f=uU(i)if not f then return d(-13476)end
local t=f.grad
return a.T(U.SK[U.SKBY[t.sk]][2])..' · '..t.level..'. '..(t.level>U.sk(t.sk)and
d(-13477)or
d(-13478))end
zOo[71]=function(b)local j=0
for B,f in ipairs(b.pp)do
if f.town==b.town and f.grad then
if f.grad.result==1 then j=j+5 elseif f.grad.result==3 and(f.rs and f.rs.rs or 0)>0 then j=j-5 end
end
end
return a.clamp(j,-10,10)end
zOo[72]=function(f)return a.F(d(-16477),a.Body.craftName(f.trade),a.Body.craft(f.trade),G.name(a.st.towns[f.town]))
end
zOo[73]=function(e,f)local b=a.st.hero
if f.trade then e[#e+1]={'s',I.what(f)}end
if f.uid and b.mentor==f.uid then e[#e+1]={'s',d(-13490)}elseif f.grad then e[#e+1]={'r',a.T(U.SK[U.SKBY[f.grad.sk]][2]),tostring(f.grad.level)}
elseif not(f.kin or f.mate)and f.age>=16 then
e[#e+1]=s.action('trainPupil',nil,f,nil,f.course and f.course.n..'/5'or nil)end
end
end
do
local M,N,R,_,a,aM,aV,bs,d,em,jH,kT,mT,nd,pt,s,um,va,y,yb=Sim.coldEnv[8006]()
zOo[74]=function(l,aP)l.pub=true
local u=aM[l.k]or aM.theft
aV.fame(l.t,-6)a.Rep.add(u[3],-8,true)a.Press.note('life',{'3Iu','3Iu'},0,y.pair(a.st.towns[l.t]),u[1],aP or'')
end
zOo[75]=function(l)return N(10,M(60,a.st.hero.cash//R//5))end
zOo[76]=function(i)local l=a.st.hero.sec and a.st.hero.sec[i.i];return l and em(l.w)end
zOo[77]=function(i)local l=a.st.hero.sec and a.st.hero.sec[i.i]
local f=l and em(l.w)if not f then return d(-13498)end
return a.F(d(-13499),
_.name(f),a.T((aM[l.k]or aM.theft)[1]),a.money(um(l)*R))end
zOo[78]=function(i)local l=a.st.hero.sec[i.i]local j=M(a.st.hero.cash,um(l)*R)if j>0 then a.pay('hero',{l.t,'folk'},j,'gift')end
l.paid=(l.paid or 0)+1
return d(-13500)
end
zOo[79]=function(i)local l=a.st.hero.sec[i.i]if a.st.hero.cash<um(l)*R then return d(-13232)end
end
zOo[80]=function(i)local l=a.st.hero.sec[i.i]local f=em(l.w)local cU,j,a5=bs.roll({s={5,8},sk='talk',dom='social',p=f,d=10},'sec'..i.i)
if cU>=0 and f then a.Memory.feel(f).tr=M(100,a.Memory.feel(f).tr+20);l.w=nil;return d(-13502)..'\n'..bs.say(cU,j,a5)end
va(l,d(-13503))
return d(-13504)..'\n'..bs.say(cU,j,a5)end
zOo[81]=function(i)local l=a.st.hero.sec[i.i]local f=em(l.w)local cU,j,a5=bs.roll({s={1,11},sk='fight',dom='phys',d=15},'secT'..i.i)
aV.mark('cruel')if cU>=0 and f then a.Memory.remember(f,'threat');l.w=nil;return d(-13506)..'\n'..bs.say(cU,j,a5)end
va(l,d(-13507))
local u=aM[l.k]if u and u[2]and a.Law then a.Law.open(l.t,u[2],20*R,0)end
return d(-13507)..'\n'..bs.say(cU,j,a5)end
zOo[82]=function(i)local l=a.st.hero.sec[i.i]
aV.mark('honest',2)l.pub,l.w=true,nil
aV.fame(l.t,-3)a.Rep.add('police',4,true);a.Rep.add('church',3,true)return d(-13509)
end
zOo[83]=function(f,g,ck,O)local b=a.st.hero
b.prom=b.prom or{}if#b.prom>=6 then return end
b.promiseId=(b.promiseId or 0)+1
table.insert(b.prom,{uid=b.promiseId,k=g,w=nd(f),due=a.st.day+ck,sum=O})end
zOo[84]=function(k,f)
local b=a.st.hero
table.remove(b.prom,k)bs.cnt('kept')aV.mark('loyal')if f then a.Memory.remember(f,'kept');f.rel=M(100,f.rel+10)end
end
zOo[85]=function(k,D,f)local b=a.st.hero
table.remove(b.prom,k)aV.mark('faithless')if f then a.Memory.remember(f,'broke');f.rel=N(0,f.rel-15)end
if D.k=='money'and f and a.Law then a.Law.open(f.town,'debt',D.sum*R,0)end
a.Press.note('life',{'3J6','3J6'},0,f and _.full(f)or'?')end
zOo[86]=function(i)local P=a.st.hero.prom or{}if not i.uid then return P[i.i]end
for B,D in ipairs(P)do if D.uid==i.uid then return D end end
end
zOo[87]=function(i)local D=jH(i);return D and em(D.w)end
zOo[88]=function(i)local D=jH(i)local f=D and em(D.w)if not f then return d(-13512)end
local c=a.st.towns[f.town]return D.k=='money'and a.F(d(-16550),_.name(f),a.money(D.sum*R))or a.F(d(-13514),_.name(f),y.name(c))
end
zOo[89]=function(b,c,k,f)local D
for B,p in ipairs(b.prom or{})do if p.k=='money'and em(p.w)==f then D=p;break end end
if not D then return d(-748)end
if b.cash<D.sum*R then return a.F(d(-4297),a.money(D.sum*R))end
end
zOo[90]=function(b,c,k,f)for j,p in ipairs(b.prom or{})do
if p.k=='money'and em(p.w)==f then
a.pay('hero',{f.town,'folk'},p.sum*R,'loan')mT(j,f)return _.name(f)..d(-13516)
end
end
end
zOo[91]=function(e,f)for B,p in ipairs(a.st.hero.prom or{})do
if p.k=='money'and em(p.w)==f then e[#e+1]=s.action('repay_promise',nil,f,nil,a.money(p.sum*R));break end
end
end
zOo[92]=function(aH,b,dB)yb(aH,b,dB)b.rep={}for t,w in pairs(aH.rep or{})do if w//2~=0 then b.rep[t]=w//2 end end
end
zOo[93]=function()local e=pt()local b=a.st and a.st.hero
if b and b.dead then
table.insert(e,3,{'b',d(-13444),s.link('biography')})
local W,c=pcall(kT.title,b)if W then table.insert(e,3,{'s','«'..c..'»'})end
end
return e
end
end
do
local G,a,aY,d,h3,jK,mS=Sim.coldEnv[8007]()
zOo[94]=function(c,L)c.service=c.service or{}c.service[L]=a.st.day//7+1
G.touch(c)end
zOo[95]=function(b,c)if b.army or b.jail or b.ill or a.st.way then return d(-13557)end
if(b.taskUntil or 0)>a.st.day then return a.F(d(-13558),b.taskUntil-a.st.day)end
if jK(b)==4 then
local w=b.home
if not w or not w.own or w.town~=c.id or not G.isOpen(c,w.plot)or G.condOf(c.plots[w.plot])>=10 then
return d(-13559)end
end
end
zOo[96]=function(b,c)local n,g=jK(b)
b.taskUntil=a.st.day+7
a.Body.gain(a.Body.jobCraft(g),100)if n==1 then
h3(c,'care')for B,f in ipairs(b.pp)do
if f.sick and f.town==c.id then
f.sick,f.told,f.rel=nil,nil,math.min(100,f.rel+12)a.Memory.remember(f,'doctor')a.Self.deed('kind')return a.People.name(f)..d(-13560)
end
end
elseif n==2 then
h3(c,'safe');a.Self.fame(c.id,2);a.Self.deed('honest')elseif n==3 then
for B,p in ipairs(a.st.fam and a.st.fam.kids or{})do
if not p.away and a.st.day-p.b<18*336 then
p.lv=math.min(100,(p.lv or 5)+2);p.bond=math.min(100,p.bond+4);break
end
end
b.pupils=b.pupils or a.st.day+336
elseif n==4 then
local k=b.home.plot
c.plots[k]=G.setCond(c.plots[k],G.condOf(c.plots[k])+1)G.touch(c);a.TownArt.forget()return d(-13561)..' '..G.condOf(c.plots[k])..'/10'elseif n==5 then
local r,u=G.labour(c)a.Legacy.dispatch({day=a.st.day,town=c.id,who=aY.name(),cash=c.gov,w=r,e=u})a.Press.note('life',{'3Jw','3Jw'},c.id,G.pair(c),a.money(c.gov),r-u,r,aY.name())
a.Self.fame(c.id,4)elseif n==6 then b.railTown,b.railUntil=c.id,a.st.day+7
elseif n==7 then b.auditUntil=a.st.day+7
else a.Self.fame(c.id,1)end
return a.T(mS[n][1])..d(-13563)end
end
do
local a,ah,d,ki=Sim.coldEnv[8008]()
zOo[97]=function(i)local f=a.Secret.find({uid=i.uid})local g=a.st.fam and a.st.fam.kids[i.child]if f and f.kin and f.sick and g and not g.away and ah.age(g)<18 then return f,g end
end
zOo[98]=function(g)g.bond=math.min(100,g.bond+8)
g.lv=math.min(60,(g.lv or 5)+3)ah.lift(g,4)end
zOo[99]=function(f)f.sick,f.told=nil,nil
a.Memory.remember(f,'doctor')f.rel=math.min(100,f.rel+8)end
zOo[100]=function(i)local f,g=ki(i)if not f then return d(-13579)end
return a.F(d(-13580),a.money(i.cost),ah.kidName(g))
end
end
do
local I,U,a,cx,d,vX=Sim.coldEnv[8011]()
zOo[101]=function(i)local t=I.category(i.id)if t==3 or t==4 then return vX(i,2)or a.Self.words(a.Self.apply({mood=2}))
elseif t==5 then
a.Rep.add('crime',-3,true);a.Self.mark('honest')return cx(i,'police')elseif t==6 then return cx(i,'press')elseif t==7 then U.learn('money',1);return cx(i,'rest')elseif t==8 then a.Self.mark('modest');return a.Self.words(a.Self.apply({stock=1}))
elseif t==2 then a.Mind.change(a.st.hero,-2);return d(-15781)end
return a.Self.words(a.Self.apply({mood=2,trust=1}))end
end
do
local A3,a,d,dZ,da=Sim.coldEnv[8012]()
zOo[102]=function(i,j)local f=a.Secret.find(i)if f then f.rel=a.clamp(f.rel+j,0,100)end
end
zOo[103]=function()if dZ.trait(3)<2 and dZ.trait(1)<3 then return d(-15787)end
end
zOo[104]=function(i)a.Self.mark('honest');da(i,4)return d(-15791)end
zOo[105]=function(i)a.Self.mark('crook');da(i,-8);a.Mind.change(a.st.hero,5)
return d(-15793)end
zOo[106]=function(i)a.Self.mark('kind');da(i,9);a.Check.learn('probe',2)return d(-15795)
end
zOo[107]=function(e,f)if f.sibling then e[#e+1]={'s',f.f and d(-15803)or d(-15804)}end
if not f.aim or f.mate then return end
e[#e+1]={'s',(f.aim==1 and d(-15805)or f.aim==2 and d(-15806)or d(-15807))..d(-15808)..' '..f.means..d(-15809)..' '..(f.work>0 and f.grade or 0)..'/3'
..(f.wed and d(-15810)..' '..(f.children or 0)or'')}end
zOo[108]=function(i)local b=a.st.hero
a.pay('hero',{b.town,'folk'},math.max(1,b.cash//10),'gift')da(i,20);a.Self.mark('generous')return d(-15814)end
zOo[109]=function()if a.st.hero.cash<1 then return d(-15815)end end
zOo[110]=function(i)da(i,-25);a.Self.mark('greedy');a.Mind.change(a.st.hero,8)return d(-15817)end
zOo[111]=function(i)da(i,10);a.Self.mark('honest')
return d(-15819)end
zOo[112]=function(i)if not i.trust then return A3()end end
zOo[113]=function(aH,b,g,bm,qs)local q=a.st
local n=q.heritage[#q.heritage]n.heir=g and(g.f and 1 or 2)or bm and 3 or 4
local rI=0
for L,x in pairs(q.biz and q.biz.f or{})do
local c=q.towns[L//1000]if c and a.Biz.of(c,L%1000)then x.family=true;rI=rI+1 end
end
n.firms=rI
if not g then return end
local gl=aH.dead.cause
b.pred=(gl=='heart'or gl=='sugar')and gl or aH.pred
if aH.skill>=50 then b.skill=math.min(65,b.skill+5);b.talent=true end
for B,f in ipairs(qs)do
if f.contest or rI>0 and f.rel<55 then
a.Scene.push('division',{uid=a.Memory.id(f),trust=f.rel>=65})break
end
end
end
end
do
local C1,Dd,Dk,Dw,E,Er,Fy,G,HS,H_,I,N,R,S,Z,_,a,aK,aM,aU,aV,ak,al,bE,d,dA,k3,s,xO,xi,xs,y,yR=Sim.coldEnv[8013]()
zOo[114]=function(i)return i.uid and a.Secret.find(i)or nil end
zOo[115]=function(g,h)if g=='work'then return a.Civic.projectName(h)end local k=a.K.by[h];return k and a.T(a.K.list[k].name)or''end
zOo[116]=function(t)local D=a.st.tmo and a.st.tmo[t];return D and _.name(D)or''end
zOo[117]=function(w,i,O)local function bM(i)return _.first(G(_.pairs(i)))end
local l=G(w)if l:find('{',1,true)then
local f=bE(i)or i
l=l:gsub('{([ijunywcdos])}',function(g)
if g=='i'then return bM(f)elseif g=='j'then return(_.cases(bM(f),f.f))elseif g=='u'then return select(2,_.cases(bM(f),f.f))elseif g=='n'then return _.name(f)elseif g=='y'then return tostring(i.y or'')elseif g=='w'then return G(Dk:get(i.w))elseif g=='c'then return y.name(a.st.towns[i.c or S().town])
elseif g=='d'then return yR(i.dk,i.x)elseif g=='o'then return C1(i.g)end
return O or''end)l=l:gsub('{([^{}|]*)|([^{}|]*)}',f.f and'%2'or'%1')end
return(l:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))end
zOo[118]=function(D,i)local b,c,f=S(),E.town(),bE(i)
local x,af=D,{D}while x.try or x.luck do
local W
if x.try then W=a.Body.try(x.try[1],x.try[2])else W=a.rnd(100)<=x.luck+E.q(6)*4 end
x=W and x.ok or x.no
af[#af+1]=x
end
local a5,gj,O={},{},nil
for B,p in ipairs(af)do
if p.pn then a.pay('hero',{c.id,'folk'},p.pn*R,'gift');a5[#a5+1]='-'..a.money(p.pn*R)end
if p.g then
local j=(p.g[1]+a.rnd(p.g[2]))*R
a.pay(c.folk>=j and{c.id,'folk'}or'world','hero',j,'gift')O=a.money(j);a5[#a5+1]='+'..O
end
aV.apply(p,{parts=a5})if f then
if p.rel then f.rel=Z(f.rel+p.rel,0,100);f.last=a.st.day end
if p.fl then local u=I.feel(f);for g,j in pairs(p.fl)do u[g]=Z((u[g]or 0)+j,0,100)end end
if p.mem then I.remember(f,p.mem)end
if p.move then f.town=c.id;f.home,f.work=aU.plot(c,f.s,true),aU.plot(c,f.n,false)end
if p.work and f.work==0 then f.work=aU.plot(a.st.towns[f.town],f.n*7+a.st.day,false)end
end
if p.rec then b.hasRec=true end
if p.soft and i.e then for B,u in ipairs(a.st.tm or{})do if u.d==i.e and u.t==c.id then u.s=true end end;aV.touch()end
if p.x then gj[#gj+1]=aK(p.x,i,O)end
if p.pal then
local j=I.meet(c)if j then j.rel=N(j.rel,p.pal);gj[#gj+1]=_.name(j)..d(-12033)end
end
end
if a5[1]then gj[#gj+1]=aV.words(a5)end
return table.concat(gj,'\n')end
zOo[119]=function(c,n,ae)local J={}for k=1,#c.plots do local g=y.isOpen(c,k)and y.at(c,k);if g and(ae and g.cap>0 or not ae and g.jobs>0)then J[#J+1]=k end end
return J[1]and J[n%#J+1]or 0
end
zOo[120]=function(B,g)local p=g=='o'and a.st.scenes
local u=p and p[1]if not u or u.id~='visit'then return end
local F={}for k,D in ipairs(al:get(u.a.i).o)do
local vM=D.pn
F[k]={function(i)return aK(al:get(i.i).o[k][1],i):gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end)..''end,
function(i)return dA(al:get(i.i).o[k],i)end,can=vM and function()if S().cash<vM*R then return a.F(d(-256),a.money(vM*R))end end or nil}end
return F
end
zOo[121]=function(g,aI,h,aa)local q,b=a.st,S()
local jU=q.tm or{}q.tm=jU
q.tmn=q.tmn or 1
aa=aa or q.day
for B,u in ipairs(jU)do if u.k==g and u.t==aI and u.g==q.tmn and u.x==h and(g=='biz'or aa-u.d<3*336)then return end end
if#jU>=40 then
local j=1
for k,u in ipairs(jU)do if(u.u or 0)>(jU[j].u or 0)then j=k end end
table.remove(jU,j)
end
jU[#jU+1]={k=g,t=aI,d=aa,x=h,g=q.tmn}q.tmo=q.tmo or{}q.tmo[q.tmn]={f=b.sex==2,n=b.n or 1,s=b.s or 1,name=b.name and{b.name,b.name}or nil}aV.touch()end
zOo[122]=function(b,g,j)Fy(b,g,j)
if j>0 and xi[g]and b==a.st.hero and not b.jail and not b.army and not a.st.way then aU.note(xi[g],b.town)end
end
zOo[123]=function(c,z,...)H_(c,z,...);aU.note('work',c.id,z)end
zOo[124]=function(aI)local j=0
for B,u in ipairs(a.st.tm or{})do
if u.t==aI then
local r=aM:get(u.k)[1]*2
if u.s and r<0 then r=r//2 end
j=j+(u.g==a.st.tmn and r or r//2)end
end
return j>=8 and 1 or j<=-6 and-1 or 0
end
zOo[125]=function(aI)local F=HS(aI)local q=a.st
if aI and q.tm and q.tm[1]then
local H=aU.z
if not H or H[1]~=q.tm or H[2]~=#q.tm or H[3]~=aI.id or H[4]~=q.day then H={q.tm,#q.tm,aI.id,q.day,aU.sum(aI.id)};aU.z=H end
if H[5]~=0 then F[#F+1]={H[5],d(-16464)}end
end
return F
end
zOo[126]=function(b)local function Av(f,P)
local an
for B,A in ipairs(f.mem or{})do if P:find(' '..A.k..' ',1,true)and(not an or A.w>an.w)then an=A end end
return an
end
local function Ia(f,b)local n=I.feel(f)if f.town~=b.town then return f.rel>=20 and{'away'}or{}end
local t,e=n.gr>=20 and Av(f,Dw),n.rs>=20 and Av(f,Dd)
if e and n.rs>n.gr then return{'rs','rs','rs'},e end
local J={}local function ad(g,j)for B=1,j do J[#J+1]=g end end
if t then ad('gr',4)end
if n.fe>=20 then ad('fe',4)end
if f.rel<15 then return J,t end
if n.rp>=40 then ad('rp',2)end
if n.tr>=45 then ad('tr',2)end
if f.work==0 and f.age<60 then ad('nojob',3)end
if f.age>=60 then ad('old',3)end
if f.age<=25 and E.age()>=f.age+10 then ad('young',3)end
if b.job and b.job.town==f.town and b.job.plot==f.work then ad('same',2)end
if f.rel>=55 then ad('near',2)end
ad('any',2)return J,t
end
local function bp(Gh,g,bx,aR)
local J,k={},aR
for t in Gh:gmatch('%a+')do k=k+1;if t==g and not bx[k]and(k~=29 or a.month()>6 and a.month()<10)then J[#J+1]=k end end
return J
end
local function CU(b)local q=a.st
local bx,ax=b.vs or{},{}for B,f in ipairs(b.pp)do
if not(f.kin or f.mate or f.sibling or f.lt)and f.age>=16 and q.day>=(f.vd or 0)and(q.day-(f.met or 0)>=56)then
local J,A=Ia(f,b)for B,g in ipairs(J)do ax[#ax+1]={f,g,A}end
end
end
for B=1,6 do
local o=ax[1]and ax[a.rnd(#ax)]if not o then return false end
local f,J=o[1],bp(Er,o[2],bx,0)if J[1]then
local k,A=J[a.rnd(#J)],(o[2]=='gr'or o[2]=='rs')and o[3]or nil
if not ak.push('visit',{i=k,uid=I.id(f),f=f.f and true or false,n=f.n or 1,s=f.s or 1,c=f.town,w=A and A.k,y=A and q.y0+A.d//336})then return false end
b.vs=bx;bx[k]=1
f.vd=q.day+336
return true
end
end
return false
end
local De=' cruel coward mean crime 'local function aI(b)local q=a.st
local bx,ax=b.ws or{},{}local function ad(g,u,j)if bp(xO,g,bx,xs)[1]then for B=1,j do ax[#ax+1]={g,u}end end end
local r=b.tw[b.town]if b.tback==b.town then ad('ret',nil,6)end
if r and r[1]>=480 then ad('long',nil,1)end
for B,u in ipairs(q.tm or{})do
if u.t==b.town and q.day-u.d>=672 and(u.u or 0)<2 then
if u.g~=q.tmn then ad(De:find(' '..u.k..' ',1,true)and'hb'or'hg',u,2)
elseif not(u.k=='mayor'and b.mayor)and not(u.s and aM:get(u.k)[1]<0)then ad(u.k,u,2)end
end
end
local o=ax[1]and ax[a.rnd(#ax)]if not o then return false end
local J,u=bp(xO,o[1],bx,xs),o[2]local k=J[a.rnd(#J)]if not ak.push('visit',{i=k,y=u and q.y0+u.d//336,e=u and u.d,g=u and u.g,f=u and q.tmo[u.g]and q.tmo[u.g].f or nil,x=u and u.x,dk=u and u.k})then return false end
b.ws=bx;bx[k]=1
if u then u.u=(u.u or 0)+1 end
if o[1]=='ret'then b.tback=nil end
return true
end
local i,e=CU,aI
if b.vt then i,e=aI,CU end
return i(b)or e(b)end
zOo[127]=function()local q=a.st;if q.tm then q.tmn=(q.tmn or 1)+1 end end
zOo[128]=function()local q,c=a.st,E.town()local e={{'h',d(-16465)},{'s',a.F(d(-16466),y.name(c))}}
for k=#(q.tm or{}),1,-1 do
local u=q.tm[k]if u.t==c.id then
local Ha,D=u.g==q.tmn,q.tmo[u.g]local l=a.F(G(aM:get(u.k)[Ha and 2 or 3]):gsub('{([^{}|]*)|([^{}|]*)}',D and D.f and'%2'or'%1')..'',u.x and yR(u.k,u.x)or'')e[#e+1]={'t',(q.y0+u.d//336)..' · '..(u.g==q.tmn and d(-16467)or C1(u.g)..': ')..l..(u.s and d(-16468)or'')}
end
end
local j=aU.sum(c.id)e[#e+1]={'s',j>0 and d(-16469)or j<0 and d(-16470)or d(-16471)}
return e
end
zOo[129]=function()local e=k3()for B,u in ipairs(a.st.tm or{})do
if u.t==S().town then
for k,n in ipairs(e)do if n[1]=='b'then table.insert(e,k,{'b',d(-16465),s.link('tmem')});return e end end
end
end
return e
end
end
Sim.ov=zOo error('',0)
