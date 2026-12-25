local zOo={}
do
local V,a,aZ,bD,b_,d,fs,o_,s,zz=Sim.coldEnv[7989]()
zOo[1]=function(i)return a.F(d(-12721),a.T(b_[i.i]))end
zOo[2]=function()aZ.fx({energy=-20});return d(-12723)end
zOo[3]=function()if a.st.hero.energy<20 then return d(-12724)end end
zOo[4]=function(i)local f=a.Secret.find({uid=i.uid})if f then f.rel=math.max(0,f.rel-4)end
return d(-12726)end
zOo[5]=function(i)
local f=i.uid and a.Secret.find({uid=i.uid})if not f or f.town~=a.st.hero.town or f.rel<40 then return d(-12727)end
end
zOo[6]=function(i)local n=o_(a.st.hero,i.i)if n then n.status=4;a.Mind.change(a.st.hero,6)end
return d(-12729)end
zOo[7]=function(b,c,j,k)if not k or not fs(k)or not a.Things.has(k)or b.books and b.books[k]then return d(-12731)end
end
zOo[8]=function(b,c,j,k)
a.Things.take(k);b.books=b.books or{};b.books[k]=true
return a.Things.name(k)..d(-12732)end
zOo[9]=function(b,c,j,k)if not k or not fs(k)or not(b.books and b.books[k])then return d(-12734)end
end
zOo[10]=function(b,c,j,k)local fq=fs(k)local ki=V.learn(fq,3,'book')b.reading=b.reading or{};b.reading[k]=(b.reading[k]or 0)+1
a.Mind.change(b,-4)return a.T(V.SK[V.SKBY[fq]][2])..' +'..ki..d(-12735)end
zOo[11]=function(b,k)return(b.reading and b.reading[k]or 0)>=3 end
zOo[12]=function(b,c,j,h)if not h or not zz(b,h.id)or not bD(b,h.p)then return d(-12737)end
if(h.p.discuss or 0)>a.st.day then return d(-12738)end
end
zOo[13]=function(b,c,j,h)local f,fq=h.p,fs(h.id)local n,k,a4=V.roll({s={4,5},sk=fq,p=f,dom='social'},'book'..h.id)f.discuss=a.st.day+7
if n>=0 then
f.rel=math.min(100,f.rel+6);a.Memory.remember(f,'studyGroup');V.learn(fq,3,'teacher')else a.Mind.change(b,2)end
return V.say(n,k,a4)end
zOo[14]=function(e,f)local b=a.st.hero
if not b.reading or f.town~=b.town then return end
for k=48,55 do
if zz(b,k)then e[#e+1]=s.action('booktalk',nil,{id=k,p=f},a.Things.name(k),d(-12743))end
end
end
end
do
local a,gh,w3=Sim.coldEnv[7990]()
zOo[15]=function(f)if type(f)~='table'then return{f or'',f or''}end
local bV,F=a.ru,{}
F[1]=a.T(f);F[2]=F[1]if a.bankMode=='line'then
a.ru=not bV
local U,l=pcall(a.T,f)a.ru=bV
if U and l then F[2]=l end
end
return bV and F or{F[2],F[1]}end
zOo[16]=function(Q,aa)local b=a.st.hero
local L=b.miles or{}b.miles=L
local k=0
for B,t in ipairs(L)do if t[2]==Q then k=k+1 end end
if k<(Q=='kid'and 3 or 2)then L[#L+1]={a.st.day,Q,gh(aa)}end
end
zOo[17]=function(as)local b=a.st.hero
local bI,F={},{}for j,t in ipairs(b.miles or{})do bI[j]={j,w3:get(t[2])[1]}end
table.sort(bI,function(i,e)if i[2]~=e[2]then return i[2]>e[2]end return i[1]<e[1]end)
for j=#bI,as+1,-1 do bI[j]=nil end
table.sort(bI,function(i,e)return i[1]<e[1]end)for j,p in ipairs(bI)do
local t=b.miles[p[1]]local h=gh(w3:get(t[2])[2])F[j]={a.st.y0+t[1]//336,a.F(h[1],t[3][1]),a.F(h[2],t[3][2])}end
return F
end
zOo[18]=function(b)local k,j8=0,false
for B,f in ipairs(b.pp)do
if f.town==b.town then k=k+1;j8=j8 or f.kin or f.mate end
end
return 1+math.min(2,k)+(j8 and 2 or 0)+(b.job and b.job.town==b.town and 1 or 0)+((b.fame and b.fame[b.town]or 0)>=20 and 1 or 0)+(b.cash+b.bank>=1000 and 1 or 0)end
end
do
local E,M,W,a,aZ,ag,b5,d,s,vO,vb,ve,y,zZz=Sim.coldEnv[7992]()
zOo[19]=function(c,g,N)local q,b=a.st,a.st.hero
local aB,o=zZz.T0.who,zZz.T0.c>0 and b5.crews(c)[zZz.T0.c]
local dx=aB=='hero'and ve(c)and y.land(c)or 0
local ay=zZz.T0.at and c.plots[zZz.T0.at]~=0 and y.at(c,zZz.T0.at)local EE=ay and b5.razeCost(c,ay)or 0
N=N+EE
if b5.purse(c,aB)<N+dx then a.note(aB=='hero'and d(-1008)or d(-7288));return false end
if ay and y.condOf(c.plots[zZz.T0.at])>0 then y.close(c,zZz.T0.at,'razed')end
if ay and c.rp then c.rp[zZz.T0.at]=nil end
local j=y.build(c,ag.by[g.id],false,aB=='hero'and 2 or nil,zZz.T0.at)if not j then a.note(d(-12769));return false end
if dx>0 then a.pay('hero',{c.id,'gov'},dx,'land')end
a.pay(b5.acc(c,aB),aB=='hero'and{c.id,'biz'}or{c.id,'folk'},N,'build')local eb=o and ag.weeks(g)*b5.KIND:get(o.k)[5]//100 or 255
local cI=o and b5.late(o)if cI then eb=eb+2+a.rnd(3)end
c.plots[j]=c.plots[j]&~(255<<8)|W(eb,1,255)<<8
aZ.setWall(c,j,zZz.T0.w)if g.cap>0 or g.id=='offices'then q.plans=q.plans or{};q.plans[c.id*1000+j]={k=ag.by[g.id],r=vO(g)}end
if o then b5.done(o,cI)else q.self={t=c.id,i=j,left=ag.weeks(g)*10}end
if aB=='hero'then a.Legacy.site(c,j,g)end
if zZz.T0.biz and a.Biz.start then a.Biz.start(c,j)end
local Y=aB=='gov'and b5.mayorHere(c)if Y then Y.appr=M(100,Y.appr+3)end
y.touch(c)a.note(o and a.F(d(-12770),a.People.name(o),ag.weeks(g)*b5.KIND:get(o.k)[5]//100)
or a.F(d(-12771),q.self.left))s.back();s.back()return true
end
zOo[20]=function(c,j)return vb(c,j)~=nil end
zOo[21]=function(c,j)local q,b=a.st,a.st.hero
local l=vb(c,j)if not l then return end
l.left=l.left-1
l.day=q.day
q.min=q.min+210
E.fx({energy=-E.tire(22,true),food=-12})if l.left%3==0 then E.fx({health=-1},'tired')end
if l.left<=0 then
q.self=nil
c.plots[j]=c.plots[j]&~(255<<8)|1<<8
a.note(d(-12795))else a.note(a.F(d(-12796),l.left))end
end
end
do
local V,a,aM,ab,d,fk,lL=Sim.coldEnv[7993]()
zOo[22]=function(b)
local vw=(b.burnout or 0)>=60 and-10 or 0
for j=1,3 do
local f=aM.member(b,j)if f then
local x=f.rs
vw=vw+a.clamp((f.rel+(x and x.tr-x.rs or 0)-20)//12,-6,6)*(j==1 and 2 or 1)end
end
return vw+a.School.support(b)end
zOo[23]=function(b,c,Z)Z=Z or a.st.day
local C=b.job
local x=fk(C)if not x or C.town~=c.id or C.trained==Z then return end
C.trained=Z
if not b.firstShift then b.firstShift=Z;a.Archive.keep(1)end
b.trades=b.trades or{}local n=b.trades[x]or{days=0}b.trades[x]=n;n.days=n.days+1
local t=lL:get(x)[n.pick]
if t and n.days%6==0 then V.learn(t[2],2,'teacher')end
if b.town~=c.id then return end
C.team=C.team or{}if C.intro and C.intro>a.st.day then return end
local dc={}for j=1,3 do local f=aM.member(b,j);if f then dc[f]=true end end
for j=1,3 do
if not aM.member(b,j)then
local bD
for B,f in ipairs(b.pp)do
if f.work==C.plot and f.town==c.id and f.age>=16 and not dc[f]and not f.kin and not f.mate then bD=f;break end
end
if not bD and#b.pp<ab.MAX()then bD=ab.chance(c,C.plot,100)end
if bD and bD.work==C.plot then
C.team[j]=a.Memory.id(bD)
if j==3 then local yQ=a.Memory.feel(bD);yQ.rs=math.min(100,yQ.rs+15)end
end
C.intro=a.st.day+2
return
end
end
C.intro=a.st.day+28
end
zOo[24]=function(b,c,j,k)local C=b.job
local x=fk(C)if not x or c.id~=C.town or not lL:get(x)[k]then return d(-12829)end
local n=b.trades and b.trades[x]if not n or n.days<12 then return d(-12830)end
if n.pick==k then return d(-12831)end
if n.next and n.next>a.st.day then return a.F(d(-12832),n.next-a.st.day)end
end
zOo[25]=function(b,c,j,k)local x=fk(b.job)local n=b.trades[x]n.pick,n.next=k,a.st.day+84
return a.T(lL:get(x)[k][1])..d(-12834)
end
zOo[26]=function(b,c,j,k)if not k or not aM.member(b,math.min(3,k))or b.job.town~=c.id then return d(-12842)end
if(b.teamNext or 0)>a.st.day then return d(-12843)end
end
zOo[27]=function(b,c,j,k)local f=aM.member(b,math.min(3,k))b.teamNext=a.st.day+7
local A=a.Memory
if k==4 then
A.remember(f,'betray');f.rel=math.max(0,f.rel-20)a.Secret.add('betray',c.id,f);a.Self.mark('faithless')a.Mind.change(b,-8);b.hasRec=true
return d(-12844)
end
if k==2 then
A.remember(f,'stood');f.rel=math.min(100,f.rel+10);a.Self.mark('loyal');a.Mind.change(b,4)return d(-12845)end
local n,a8,a4=V.roll({s={5,10},sk=k==1 and'teach'or'talk',p=f,dom='work',d=A.feel(f).rs//3},'team'..k)
if n>=0 then
f.rel=math.min(100,f.rel+8);local ro=A.feel(f);ro.tr=math.min(100,ro.tr+8)if k==1 then local t=aM.spec(b);V.learn(t and t[2]or'lead',4,'teacher')else ro.rs=math.max(0,ro.rs-25)end
else a.Mind.change(b,4)end
return(n<0 and d(-12846)or k==1 and d(-12847)or d(-12848))..'\n'..V.say(n,a8,a4)
end
end
do
local a,ah,d,ql,v0=Sim.coldEnv[7997]()
zOo[28]=function(g)return g.style and a.T(v0[g.style][1])or d(-13088)end
zOo[29]=function(g)local t=v0[g.style]if not t or g.away or ah.age(g)>=18 or(g.review or 0)>a.st.day then return end
g.review=a.st.day+336
g.bond=a.clamp(g.bond+t[3],0,100)
g.lv=math.min(60,(g.lv or 5)+t[4])if ah.age(g)>=4 then ah.lift(g,t[2])end
a.Mind.change(a.st.hero,g.style==2 and 6 or g.style==5 and-6 or 0)end
zOo[30]=function(r,j,p)if not r then return 0 end
if j=='sp'and(not p or not p.uid or p.uid~=r.partner)then return 0 end
return r[j]or 0
end
zOo[31]=function(j)local r,p=a.st.hero.testament,ah.mate()local fL=0
if r then for B,z in ipairs(ah.heirs())do fL=fL+ql(r,z,p)end end
if fL==0 then return 1,1 end
return ql(r,j,p),fL
end
zOo[32]=function(b,aH,k,v)if k==v then return end
local function kp(w)return w-(w//v*k+(w%v)*k//v)end
a.pay('hero',{aH,'folk'},kp(b.cash),'estate')a.pay('bank',{aH,'folk'},kp(b.bank),'estate')end
end
do
local G,a,aZ,d,nE,on,sw=Sim.coldEnv[7998]()
zOo[33]=function(c)return{day=a.st.day,who=aZ.name(),town=c.id}end
zOo[34]=function(c,z,iD,an)local n=on(c)n.id,n.cost,n.base,n.after,n.pop=z,an,sw(iD),sw(a.Civic.scales(c)),G.pop(c)nE(c,'chron',n,8)nE(a.st,'sites',{town=c.id,who=n.who,day=n.day,id=z},32)
end
zOo[35]=function(c,j,g)local b=a.st.hero;b.built=(b.built or 0)+1
local n=on(c)n.kind,n.plot=g.id,j
nE(a.st,'sites',n,32)end
zOo[36]=function(n)nE(a.st,'reports',n,12)end
zOo[37]=function(n)local aH=G.name(a.st.towns[n.town])if n.id then
return aH..' · '..a.Civic.projectName(n.id),a.F(d(-13124),
n.who,n.elapsed,n.pop,n.people,table.concat(n.after,' / '),table.concat(n.follow,' / ')),n.town
end
return aH..d(-13125),a.F(d(-13126),a.money(n.cash),n.w-n.e,n.w,n.who),n.town
end
zOo[38]=function(n)return a.st.y0+n.day//336 end
zOo[39]=function(ay,b,du)local v=ay.dead
nE(a.st,'heritage',{who=aZ.name(ay),person=not ay.name and ay.n and{n=ay.n,s=ay.s,f=ay.sex==2}or nil,day=v.day,age=v.age,town=v.town,cause=v.cause,cash=ay.cash+ay.bank,shifts=ay.shifts,rank=a.Self.class(ay),debt=ay.debt},16)
b.debt=ay.debt
local k=0
for B,f in ipairs(ay.pp)do
local A=a.Memory.last(f)if A and not f.kin and not f.mate and f.age+du<80 and k<3 and#b.pp<a.People.MAX()then
local ju=false
for B,p in ipairs(b.pp)do if p==f then ju=true end end
if not ju then
f.age,f.rel,f.last=f.age+du,A.k=='refuse'and 8 or 40,a.st.day
A.family=true
b.pp[#b.pp+1]=f
k=k+1
end
end
end
end
end
do
local CH,G,Gz,I,M,P,a,aK,aX,ab,bs,d,ju,s,s7=Sim.coldEnv[8000]()
zOo[40]=function(g)return aK[g]and aK[g][1]or{'?','?'}end
zOo[41]=function(q)for B,f in ipairs(q.hero.pp)do
local ay=f.memory
if ay then
local A=I.last(f)if not f.mem and ay.kind and ay.day then
local t=aK[ay.kind]A={k=ay.kind,d=ay.day,w=t and t[2]or 50}f.mem={A}end
if A and A.k==ay.kind and A.d==ay.day then
if ay.used then A.u=A.k=='refuse'and'peace'or'ref'end
A.cold,A.family=ay.cold,ay.family
end
f.memory=nil
end
end
end
zOo[42]=function(b,f)for B,p in ipairs(b.pp)do if f==p then return true end end
end
zOo[43]=function(b,c,j,f)if not ju(b,f)or f.town~=c.id then return d(-13186)end
if(f.helpDay or-336)+336>a.st.day then return d(-13187)end
if b.cash<200 then return d(-13188)end
end
zOo[44]=function(b,c,j,f)a.pay('hero',{c.id,'folk'},200,'gift')f.rel,f.last,f.helpDay=math.min(100,f.rel+12),a.st.day,a.st.day
I.remember(f,'help')a.Self.deed('generous');a.Self.mark('loyal')
return ab.name(f)..d(-13189)end
zOo[45]=function(b,c,j,f)if not ju(b,f)or f.town~=c.id then return d(-13186)end
if f.age>17 or f.kin then return d(-13191)end
if f.edu then return d(-13192)end
if b.cash<4000 then return d(-13193)end
end
zOo[46]=function(b,c,j,f)
a.pay('hero',{c.id,'gov'},4000,'gift')f.edu,f.rel,f.last=1,M(100,f.rel+20),a.st.day
I.remember(f,'study')a.Self.deed('generous');a.Rep.add('intel',5,true);a.Rep.add('church',3)return ab.name(f)..d(-13194)
end
zOo[47]=function(b)return a.Self.class(b)<=2 end
zOo[48]=function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
for B,f in ipairs(b.pp)do
local L=f.mem
if L then
for j=#L,1,-1 do
local A=L[j]
if A.w<90 then A.w=A.w-5 end
if A.w<60 and q.day-A.d>3*336 or A.w<=0 then table.remove(L,j)end
end
end
local x=f.rs
if x then x.fe=P(0,x.fe-3);x.rs=P(0,x.rs-2)end
local c=q.towns[f.town]if f.edu==1 and f.age>=21 and c then
for B,z in ipairs(s7)do
local bw
for j=1,#c.plots do local g=G.isOpen(c,j)and G.at(c,j);if g and g.id==z then bw=j;break end end
if bw then
f.edu,f.work=2,bw
bs({'3EG','3EG'},0,ab.full(f),G.at(c,bw).name,G.pair(c))break
end
end
end
end
end
zOo[49]=function(c,a5)local O={}for j=1,#c.plots do
local g=G.isOpen(c,j)and G.at(c,j)
if g and g.cap>0 then O[#O+1]=j end
end
if#O==0 then return end
local f
for Jh=1,6 do
f=ab.chance(c,O[a.rnd(#O)],100,true)if f then break end
end
if f and a5 then f.age=a5;if a5<18 then f.work=0 end end
return f
end
zOo[50]=function(k)return k>=70 and d(-13204)or k>=40 and d(-13205)or k>=15 and d(-13206)or d(-4283)end
zOo[51]=function(e,f)if f.rs then
for B,v in ipairs(CH)do
local k=f.rs[v[1]]or 0
if k>=15 then e[#e+1]={'r',a.T(v[2]),Gz(k)}end
end
end
if f.mem and#f.mem>0 then
e[#e+1]={'s',d(-13207)}for B,A in ipairs(f.mem)do e[#e+1]={'t',(a.st.y0+A.d//336)..' · '..a.T(aX(A.k))..(A.u and d(-13208)or'')}end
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
zOo[52]=function(f)local b=a.st.hero
if f.uid and b.inc then
for B,i in ipairs(b.inc.wait)do if i.uid==f.uid then return true end end
end
if f.uid and(f.uid==b.pupil or f.uid==b.mentor or f.grad and not f.grad.result)then return true end
for B,A in ipairs(f.mem or{})do if A.w>=80 then return true end end
for B,D in ipairs(b.prom or{})do if a.Secret.find(D.w)==f then return true end end
for B,D in ipairs(b.sec or{})do if not D.pub and a.Secret.find(D.w)==f then return true end end
for B,ln in pairs(b.job and b.job.team or{})do if ln==f.uid then return true end end
return b.arc and b.arc.uid and b.arc.uid==f.uid
end
end
do
local I,O,V,a,aZ,an,d=Sim.coldEnv[8001]()
zOo[53]=function(b)I.change(b,-16,-5);aZ.fx({mood=5,energy=10})return d(-13216)
end
zOo[54]=function(b,c,j,k)local t=O[k]if an(t)>0 then a.pay('hero',{c.id,'biz'},an(t),'hobby')end
b.hobbies=b.hobbies or{}local b6=(b.hobbies[k]or 0)+1
b.hobbies[k]=b6
if k==11 then
b.visited=b.visited or{};b.visited[c.id]=true
a.Archive.keep(6)local f=a.Memory.meet(c,20+a.rnd(35))if f then f.rel=math.max(20,f.rel)end
end
I.change(b,-t[4],-1)aZ.fx({mood=4})
local iO=V.learn(t[2],2)local dM=a.T(t[1])..' · '..a.T(V.SK[V.SKBY[t[2]]][2])..' +'..iO
if b6%5==0 then
local n,a8,a4=V.roll({s={t[5],6},sk=t[2],d=5},'hobby'..k)if n>=0 then
if k==1 or k==2 or k==9 then
b.stock=b.stock+3;dM=dM..d(-13234)
elseif k==4 then aZ.fx({health=3});dM=dM..d(-13235)elseif k==3 or k==8 then
local f=a.Memory.meet(c,18+a.rnd(40))if f then f.rel=25;dM=dM..' · '..a.People.name(f)end
else
a.Self.fame(c.id,2);a.Rep.add(k==7 and'press'or'intel',2,true)
dM=dM..d(-13236)end
end
dM=dM..'\n'..V.say(n,a8,a4)end
return dM
end
end
do
local Bh,a,ab,d,s=Sim.coldEnv[8002]()
zOo[55]=function(b,aG)if b.energy<15 or a.st.min+aG>a.DAY then return false end
b.energy,a.st.min=b.energy-6,a.st.min+aG
return true
end
zOo[56]=function(k)local f=ab.get()f.target,f.met=k,nil
end
zOo[57]=function()s.sum(d(-13076),d(-13266),100000000,d(-13142),Bh)
end
zOo[58]=function(g,O)local f=ab.get()for j,k in ipairs(O)do if k==f[g]then f[g]=O[j%#O+1];break end end
end
end
do
local a=Sim.coldEnv[8003]()
zOo[59]=function()local C=a.st.hero.job
local g=C and a.Town.at(a.st.towns[C.town],C.plot)return g and g.id
end
end
do
local G,Gb,V,a,ab,d,fk,hY,s,uI,v_=Sim.coldEnv[8004]()
zOo[60]=function(b,f)if f and f.town==b.town then for B,p in ipairs(b.pp)do if f==p then return true end end end
end
zOo[61]=function(f)local c=a.st.towns[f.town]if not f.work or f.work<=0 or not G.isOpen(c,f.work)then return end
local g=G.at(c,f.work).id
for B,t in ipairs(V.SK)do
if(' '..t[3]..' '):find(' '..g..' ',1,true)then return t[1]end
end
return'lead'end
zOo[62]=function(b,f)local fq=fk(f)if not fq or f.course then return end
f.lessons=(f.lessons or 0)+1
if f.lessons==3 then
b.mentor=a.Memory.id(f);a.Memory.remember(f,'guide')
a.news({'3IL','3IL'},0,ab.full(f))end
if f.uid and b.mentor==f.uid then V.learn(fq,2,'teacher')end
end
zOo[63]=function(b)local t=a.Career.spec(b)if t then return t[2]end
local al
for B,l in ipairs(V.SK)do if not al or V.sk(l[1])>V.sk(al)then al=l[1]end end
if b.job and V.sk(al)<20 then return fk({town=b.job.town,work=b.job.plot})or al end
return al
end
zOo[64]=function(b,f)if not Gb(b,f)or f.age<16 or f.mate or f.kin then return d(-13462)end
if f.uid and b.mentor==f.uid then return d(-13463)end
if f.grad then return d(-13464)end
local p=v_(b)if p and p~=f then return d(-13465)end
if f.rel<20 then return d(-13466)end
if not f.course and V.sk(hY(b))<20 and b.skill<35 then return d(-13467)end
if(b.teachNext or 0)>a.st.day then return d(-13468)end
end
zOo[65]=function(b,c,j,f)b.pupil=a.Memory.id(f);b.teachNext=a.st.day+7
local i=f.course or{n=0,sk=hY(b)}f.course=i;i.n=i.n+1
V.learn('teach',2)f.rel=math.min(100,f.rel+3)if i.n==5 then
f.grad={sk=i.sk,level=math.max(10,math.max(V.sk(i.sk),b.skill)//2),due=a.st.day+84}
f.course=nil;b.pupil=nil;V.cnt('taught');a.Memory.remember(f,'taught')return d(-13470)end
return a.T(V.SK[V.SKBY[i.sk]][2])..' · '..i.n..'/5'
end
zOo[66]=function(i)local f=a.Secret.find({uid=i.uid})if f and f.grad and not f.grad.result then return f end
end
zOo[67]=function(i,k)local f=uI(i)if not f then return d(-13471)end
local u=f.grad
local n,a8,a4
if k==1 then n,a8,a4=V.roll({s={11,5},sk='talk',p=f,dom='work',d=(f.rs and f.rs.rs or 0)//2},'pupil'..i.uid)end
if k==1 and n>=0 then
u.result=1
a.Memory.remember(f,'partners');a.Rep.add('biz',5,true)return d(-13472)..'\n'..V.say(n,a8,a4)
elseif k==2 then
u.result=2
V.learn(u.sk,6,'teacher');a.Self.mark('modest');f.rel=math.min(100,f.rel+8)return d(-13473)end
u.result=3;a.Memory.remember(f,'wronged')f.rel=math.max(0,f.rel-15)
return d(-13474)..(k==1 and'\n'..V.say(n,a8,a4)or'')end
zOo[68]=function(i)local f=uI(i)if not f then return d(-13476)end
local u=f.grad
return a.T(V.SK[V.SKBY[u.sk]][2])..' · '..u.level..'. '..(u.level>V.sk(u.sk)and
d(-13477)or
d(-13478))end
zOo[69]=function(b)local k=0
for B,f in ipairs(b.pp)do
if f.town==b.town and f.grad then
if f.grad.result==1 then k=k+5 elseif f.grad.result==3 and(f.rs and f.rs.rs or 0)>0 then k=k-5 end
end
end
return a.clamp(k,-10,10)end
zOo[70]=function(e,f)local b=a.st.hero
if f.uid and b.mentor==f.uid then e[#e+1]={'s',d(-13490)}
elseif f.grad then e[#e+1]={'r',a.T(V.SK[V.SKBY[f.grad.sk]][2]),tostring(f.grad.level)}elseif not(f.kin or f.mate)and f.age>=16 then
e[#e+1]=s.action('trainPupil',nil,f,nil,f.course and f.course.n..'/5'or nil)end
end
end
do
local M,P,R,a,aK,aV,ab,bp,d,ee,jz,kI,mG,m_,pa,s,t9,uY,xT,y=Sim.coldEnv[8005]()
zOo[71]=function(l,aP)l.pub=true
local t=aK[l.k]or aK.theft
aV.fame(l.t,-6)a.Rep.add(t[3],-8,true)a.Press.note('life',{'3Iu','3Iu'},0,y.pair(a.st.towns[l.t]),t[1],aP or'')
end
zOo[72]=function(l)return P(10,M(60,a.st.hero.cash//R//5))end
zOo[73]=function(i)local l=a.st.hero.sec and a.st.hero.sec[i.i];return l and ee(l.w)end
zOo[74]=function(i)local l=a.st.hero.sec and a.st.hero.sec[i.i]
local f=l and ee(l.w)if not f then return d(-13498)end
return a.F(d(-13499),
ab.name(f),a.T((aK[l.k]or aK.theft)[1]),a.money(t9(l)*R))end
zOo[75]=function(i)local l=a.st.hero.sec[i.i]local k=M(a.st.hero.cash,t9(l)*R)if k>0 then a.pay('hero',{l.t,'folk'},k,'gift')end
l.paid=(l.paid or 0)+1
return d(-13500)
end
zOo[76]=function(i)local l=a.st.hero.sec[i.i]if a.st.hero.cash<t9(l)*R then return d(-13232)end
end
zOo[77]=function(i)local l=a.st.hero.sec[i.i]local f=ee(l.w)local cR,k,a4=bp.roll({s={5,8},sk='talk',dom='social',p=f,d=10},'sec'..i.i)
if cR>=0 and f then a.Memory.feel(f).tr=M(100,a.Memory.feel(f).tr+20);l.w=nil;return d(-13502)..'\n'..bp.say(cR,k,a4)end
uY(l,d(-13503))
return d(-13504)..'\n'..bp.say(cR,k,a4)end
zOo[78]=function(i)local l=a.st.hero.sec[i.i]local f=ee(l.w)local cR,k,a4=bp.roll({s={1,11},sk='fight',dom='phys',d=15},'secT'..i.i)
aV.mark('cruel')if cR>=0 and f then a.Memory.remember(f,'threat');l.w=nil;return d(-13506)..'\n'..bp.say(cR,k,a4)end
uY(l,d(-13507))
local t=aK[l.k]if t and t[2]and a.Law then a.Law.open(l.t,t[2],20*R,0)end
return d(-13507)..'\n'..bp.say(cR,k,a4)end
zOo[79]=function(i)local l=a.st.hero.sec[i.i]
aV.mark('honest',2)l.pub,l.w=true,nil
aV.fame(l.t,-3)a.Rep.add('police',4,true);a.Rep.add('church',3,true)return d(-13509)
end
zOo[80]=function(f,g,ch,N)local b=a.st.hero
b.prom=b.prom or{}if#b.prom>=6 then return end
b.promiseId=(b.promiseId or 0)+1
table.insert(b.prom,{uid=b.promiseId,k=g,w=m_(f),due=a.st.day+ch,sum=N})end
zOo[81]=function(j,f)
local b=a.st.hero
table.remove(b.prom,j)bp.cnt('kept')aV.mark('loyal')if f then a.Memory.remember(f,'kept');f.rel=M(100,f.rel+10)end
end
zOo[82]=function(j,D,f)local b=a.st.hero
table.remove(b.prom,j)aV.mark('faithless')if f then a.Memory.remember(f,'broke');f.rel=P(0,f.rel-15)end
if D.k=='money'and f and a.Law then a.Law.open(f.town,'debt',D.sum*R,0)end
a.Press.note('life',{'3J6','3J6'},0,f and ab.full(f)or'?')end
zOo[83]=function(i)local O=a.st.hero.prom or{}if not i.uid then return O[i.i]end
for B,D in ipairs(O)do if D.uid==i.uid then return D end end
end
zOo[84]=function(i)local D=jz(i);return D and ee(D.w)end
zOo[85]=function(i)local D=jz(i)local f=D and ee(D.w)if not f then return d(-13512)end
local c=a.st.towns[f.town]return D.k=='money'and a.F(d(-13513),ab.name(f),a.money(D.sum*R))or a.F(d(-13514),ab.name(f),y.name(c))
end
zOo[86]=function(b,c,j,f)local D
for B,p in ipairs(b.prom or{})do if p.k=='money'and ee(p.w)==f then D=p;break end end
if not D then return d(-748)end
if b.cash<D.sum*R then return a.F(d(-4297),a.money(D.sum*R))end
end
zOo[87]=function(b,c,j,f)for k,p in ipairs(b.prom or{})do
if p.k=='money'and ee(p.w)==f then
a.pay('hero',{f.town,'folk'},p.sum*R,'loan')mG(k,f)return ab.name(f)..d(-13516)
end
end
end
zOo[88]=function(e,f)for B,p in ipairs(a.st.hero.prom or{})do
if p.k=='money'and ee(p.w)==f then e[#e+1]=s.action('repay_promise',nil,f,nil,a.money(p.sum*R));break end
end
end
zOo[89]=function(ay,b,du)xT(ay,b,du)b.rep={}for u,w in pairs(ay.rep or{})do if w//2~=0 then b.rep[u]=w//2 end end
end
zOo[90]=function()local e=pa()local b=a.st and a.st.hero
if b and b.dead then
table.insert(e,3,{'b',d(-13444),s.link('biography')})
local U,c=pcall(kI.title,b)if U then table.insert(e,3,{'s','«'..c..'»'})end
end
return e
end
end
do
local G,a,aZ,d,hX,lc,mF=Sim.coldEnv[8006]()
zOo[91]=function(c,K)c.service=c.service or{}c.service[K]=a.st.day//7+1
G.touch(c)end
zOo[92]=function(b,c)if b.army or b.jail or b.ill or a.st.way then return d(-13557)end
if(b.taskUntil or 0)>a.st.day then return a.F(d(-13558),b.taskUntil-a.st.day)end
if lc(b)==4 then
local w=b.home
if not w or not w.own or w.town~=c.id or not G.isOpen(c,w.plot)or G.condOf(c.plots[w.plot])>=10 then
return d(-13559)end
end
end
zOo[93]=function(b,c)local n,g=lc(b)
b.taskUntil=a.st.day+7
a.Body.gain(a.Body.jobCraft(g),100)if n==1 then
hX(c,'care')for B,f in ipairs(b.pp)do
if f.sick and f.town==c.id then
f.sick,f.told,f.rel=nil,nil,math.min(100,f.rel+12)a.Memory.remember(f,'doctor')a.Self.deed('kind')return a.People.name(f)..d(-13560)
end
end
elseif n==2 then
hX(c,'safe');a.Self.fame(c.id,2);a.Self.deed('honest')elseif n==3 then
for B,p in ipairs(a.st.fam and a.st.fam.kids or{})do
if not p.away and a.st.day-p.b<18*336 then
p.lv=math.min(100,(p.lv or 5)+2);p.bond=math.min(100,p.bond+4);break
end
end
b.pupils=b.pupils or a.st.day+336
elseif n==4 then
local j=b.home.plot
c.plots[j]=G.setCond(c.plots[j],G.condOf(c.plots[j])+1)G.touch(c);a.TownArt.forget()return d(-13561)..' '..G.condOf(c.plots[j])..'/10'elseif n==5 then
local r,t=G.labour(c)a.Legacy.dispatch({day=a.st.day,town=c.id,who=aZ.name(),cash=c.gov,w=r,e=t})a.Press.note('life',{'3Jw','3Jw'},c.id,G.pair(c),a.money(c.gov),r-t,r,aZ.name())
a.Self.fame(c.id,4)elseif n==6 then b.railTown,b.railUntil=c.id,a.st.day+7
elseif n==7 then b.auditUntil=a.st.day+7
else a.Self.fame(c.id,1)end
return a.T(mF[n][1])..d(-13563)end
end
do
local a,ah,d,j8=Sim.coldEnv[8007]()
zOo[94]=function(i)local f=a.Secret.find({uid=i.uid})local g=a.st.fam and a.st.fam.kids[i.child]if f and f.kin and f.sick and g and not g.away and ah.age(g)<18 then return f,g end
end
zOo[95]=function(g)g.bond=math.min(100,g.bond+8)
g.lv=math.min(60,(g.lv or 5)+3)ah.lift(g,4)end
zOo[96]=function(f)f.sick,f.told=nil,nil
a.Memory.remember(f,'doctor')f.rel=math.min(100,f.rel+8)end
zOo[97]=function(i)local f,g=j8(i)if not f then return d(-13579)end
return a.F(d(-13580),a.money(i.cost),ah.kidName(g))
end
end
do
local I,V,a,cH,d,vH=Sim.coldEnv[8010]()
zOo[98]=function(i)local u=I.category(i.id)if u==3 or u==4 then return vH(i,2)or a.Self.words(a.Self.apply({mood=2}))
elseif u==5 then
a.Rep.add('crime',-3,true);a.Self.mark('honest')return cH(i,'police')elseif u==6 then return cH(i,'press')elseif u==7 then V.learn('money',1);return cH(i,'rest')elseif u==8 then a.Self.mark('modest');return a.Self.words(a.Self.apply({stock=1}))
elseif u==2 then a.Mind.change(a.st.hero,-2);return d(-15781)end
return a.Self.words(a.Self.apply({mood=2,trust=1}))end
end
do
local Av,a,c6,d,eT=Sim.coldEnv[8011]()
zOo[99]=function(i,k)local f=a.Secret.find(i)if f then f.rel=a.clamp(f.rel+k,0,100)end
end
zOo[100]=function()if eT.trait(3)<2 and eT.trait(1)<3 then return d(-15787)end
end
zOo[101]=function(i)a.Self.mark('honest');c6(i,4)return d(-15791)end
zOo[102]=function(i)a.Self.mark('crook');c6(i,-8);a.Mind.change(a.st.hero,5)
return d(-15793)end
zOo[103]=function(i)a.Self.mark('kind');c6(i,9);a.Check.learn('probe',2)return d(-15795)
end
zOo[104]=function(e,f)if f.sibling then e[#e+1]={'s',f.f and d(-15803)or d(-15804)}end
if not f.aim or f.mate then return end
e[#e+1]={'s',(f.aim==1 and d(-15805)or f.aim==2 and d(-15806)or d(-15807))..d(-15808)..' '..f.means..d(-15809)..' '..(f.work>0 and f.grade or 0)..'/3'
..(f.wed and d(-15810)..' '..(f.children or 0)or'')}end
zOo[105]=function(i)local b=a.st.hero
a.pay('hero',{b.town,'folk'},math.max(1,b.cash//10),'gift')c6(i,20);a.Self.mark('generous')return d(-15814)end
zOo[106]=function()if a.st.hero.cash<1 then return d(-15815)end end
zOo[107]=function(i)c6(i,-25);a.Self.mark('greedy');a.Mind.change(a.st.hero,8)return d(-15817)end
zOo[108]=function(i)c6(i,10);a.Self.mark('honest')
return d(-15819)end
zOo[109]=function(i)if not i.trust then return Av()end end
zOo[110]=function(ay,b,g,bB,p4)local q=a.st
local n=q.heritage[#q.heritage]n.heir=g and(g.f and 1 or 2)or bB and 3 or 4
local rr=0
for K,x in pairs(q.biz and q.biz.f or{})do
local c=q.towns[K//1000]if c and a.Biz.of(c,K%1000)then x.family=true;rr=rr+1 end
end
n.firms=rr
if not g then return end
local gd=ay.dead.cause
b.pred=(gd=='heart'or gd=='sugar')and gd or ay.pred
if ay.skill>=50 then b.skill=math.min(65,b.skill+5);b.talent=true end
for B,f in ipairs(p4)do
if f.contest or rr>0 and f.rel<55 then
a.Scene.push('division',{uid=a.Memory.id(f),trust=f.rel>=65})break
end
end
end
end
do
local CG,CS,Cp,Cz,DM,E,EQ,G,Hb,Hi,I,P,R,S,W,a,aJ,aK,aT,aV,ab,aj,ak,bD,d,dt,kS,s,w1,w8,xu,y,yu=Sim.coldEnv[8012]()
zOo[111]=function(i)return i.uid and a.Secret.find(i)or nil end
zOo[112]=function(g,h)if g=='work'then return a.Civic.projectName(h)end local j=a.K.by[h];return j and a.T(a.K.list[j].name)or''end
zOo[113]=function(u)local D=a.st.tmo and a.st.tmo[u];return D and ab.name(D)or''end
zOo[114]=function(w,i,N)local function b8(i)return G(ab.pairs(i)):match('^%S+')or''end
local l=G(w)if l:find('{',1,true)then
local f=bD(i)or i
l=l:gsub('{([ijunywcdos])}',function(g)
if g=='i'then return b8(f)elseif g=='j'then return(ab.cases(b8(f),f.f))elseif g=='u'then return select(2,ab.cases(b8(f),f.f))elseif g=='n'then return ab.name(f)elseif g=='y'then return tostring(i.y or'')elseif g=='w'then return G(CG:get(i.w))elseif g=='c'then return y.name(a.st.towns[i.c or S().town])
elseif g=='d'then return yu(i.dk,i.x)elseif g=='o'then return Cp(i.g)end
return N or''end)l=l:gsub('{([^{}|]*)|([^{}|]*)}',f.f and'%2'or'%1')end
return(l:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))end
zOo[115]=function(D,i)local b,c,f=S(),E.town(),bD(i)
local x,af=D,{D}while x.try or x.luck do
local U
if x.try then U=a.Body.try(x.try[1],x.try[2])else U=a.rnd(100)<=x.luck+E.q(6)*4 end
x=U and x.ok or x.no
af[#af+1]=x
end
local a4,gn,N={},{},nil
for B,p in ipairs(af)do
if p.pn then a.pay('hero',{c.id,'folk'},p.pn*R,'gift');a4[#a4+1]='-'..a.money(p.pn*R)end
if p.g then
local k=(p.g[1]+a.rnd(p.g[2]))*R
a.pay(c.folk>=k and{c.id,'folk'}or'world','hero',k,'gift')N=a.money(k);a4[#a4+1]='+'..N
end
aV.apply(p,{parts=a4})if f then
if p.rel then f.rel=W(f.rel+p.rel,0,100);f.last=a.st.day end
if p.fl then local t=I.feel(f);for g,k in pairs(p.fl)do t[g]=W((t[g]or 0)+k,0,100)end end
if p.mem then I.remember(f,p.mem)end
if p.move then f.town=c.id;f.home,f.work=aT.plot(c,f.s,true),aT.plot(c,f.n,false)end
if p.work and f.work==0 then f.work=aT.plot(a.st.towns[f.town],f.n*7+a.st.day,false)end
end
if p.rec then b.hasRec=true end
if p.soft and i.e then for B,t in ipairs(a.st.tm or{})do if t.d==i.e and t.t==c.id then t.s=true end end;aV.touch()end
if p.x then gn[#gn+1]=aJ(p.x,i,N)end
if p.pal then
local k=I.meet(c)if k then k.rel=P(k.rel,p.pal);gn[#gn+1]=ab.name(k)..d(-12033)end
end
end
if a4[1]then gn[#gn+1]=aV.words(a4)end
return table.concat(gn,'\n')end
zOo[116]=function(c,n,ae)local L={}for j=1,#c.plots do local g=y.isOpen(c,j)and y.at(c,j);if g and(ae and g.cap>0 or not ae and g.jobs>0)then L[#L+1]=j end end
return L[1]and L[n%#L+1]or 0
end
zOo[117]=function(B,g)local p=g=='o'and a.st.scenes
local t=p and p[1]if not t or t.id~='visit'then return end
local F={}for j,D in ipairs(ak:get(t.a.i).o)do
local vv=D.pn
F[j]={function(i)return aJ(ak:get(i.i).o[j][1],i):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end)..''end,
function(i)return dt(ak:get(i.i).o[j],i)end,can=vv and function()if S().cash<vv*R then return a.F(d(-256),a.money(vv*R))end end or nil}end
return F
end
zOo[118]=function(g,aH,h,Z)local q,b=a.st,S()
local jK=q.tm or{}q.tm=jK
q.tmn=q.tmn or 1
Z=Z or q.day
for B,t in ipairs(jK)do if t.k==g and t.t==aH and t.g==q.tmn and t.x==h and(g=='biz'or Z-t.d<3*336)then return end end
if#jK>=40 then
local k=1
for j,t in ipairs(jK)do if(t.u or 0)>(jK[k].u or 0)then k=j end end
table.remove(jK,k)
end
jK[#jK+1]={k=g,t=aH,d=Z,x=h,g=q.tmn}q.tmo=q.tmo or{}q.tmo[q.tmn]={f=b.sex==2,n=b.n or 1,s=b.s or 1,name=b.name and{b.name,b.name}or nil}aV.touch()end
zOo[119]=function(b,g,k)EQ(b,g,k)
if k>0 and w1[g]and b==a.st.hero and not b.jail and not b.army and not a.st.way then aT.note(w1[g],b.town)end
end
zOo[120]=function(c,z,...)Hi(c,z,...);aT.note('work',c.id,z)end
zOo[121]=function(aH)local k=0
for B,t in ipairs(a.st.tm or{})do
if t.t==aH then
local r=aK:get(t.k)[1]*2
if t.s and r<0 then r=r//2 end
k=k+(t.g==a.st.tmn and r or r//2)end
end
return k>=8 and 1 or k<=-6 and-1 or 0
end
zOo[122]=function(aH)local F=Hb(aH)local q=a.st
if aH and q.tm and q.tm[1]then
local H=aT.z
if not H or H[1]~=q.tm or H[2]~=#q.tm or H[3]~=aH.id or H[4]~=q.day then H={q.tm,#q.tm,aH.id,q.day,aT.sum(aH.id)};aT.z=H end
if H[5]~=0 then F[#F+1]={H[5],d(-16464)}end
end
return F
end
zOo[123]=function(b)local function z_(f,O)
local al
for B,A in ipairs(f.mem or{})do if O:find(' '..A.k..' ',1,true)and(not al or A.w>al.w)then al=A end end
return al
end
local function Ht(f,b)local n=I.feel(f)if f.town~=b.town then return f.rel>=20 and{'away'}or{}end
local u,e=n.gr>=20 and z_(f,CS),n.rs>=20 and z_(f,Cz)
if e and n.rs>n.gr then return{'rs','rs','rs'},e end
local L={}local function ad(g,k)for B=1,k do L[#L+1]=g end end
if u then ad('gr',4)end
if n.fe>=20 then ad('fe',4)end
if f.rel<15 then return L,u end
if n.rp>=40 then ad('rp',2)end
if n.tr>=45 then ad('tr',2)end
if f.work==0 and f.age<60 then ad('nojob',3)end
if f.age>=60 then ad('old',3)end
if f.age<=25 and E.age()>=f.age+10 then ad('young',3)end
if b.job and b.job.town==f.town and b.job.plot==f.work then ad('same',2)end
if f.rel>=55 then ad('near',2)end
ad('any',2)return L,u
end
local function bm(FA,g,bt,aO)
local L,j={},aO
for u in FA:gmatch('%a+')do j=j+1;if u==g and not bt[j]then L[#L+1]=j end end
return L
end
local function Ch(b)local q=a.st
local bt,ax=b.vs or{},{}for B,f in ipairs(b.pp)do
if not(f.kin or f.mate or f.sibling or f.lt)and f.age>=16 and q.day>=(f.vd or 0)and(q.day-(f.met or 0)>=56)then
local L,A=Ht(f,b)for B,g in ipairs(L)do ax[#ax+1]={f,g,A}end
end
end
for B=1,6 do
local o=ax[1]and ax[a.rnd(#ax)]if not o then return false end
local f,L=o[1],bm(DM,o[2],bt,0)if L[1]then
local j,A=L[a.rnd(#L)],(o[2]=='gr'or o[2]=='rs')and o[3]or nil
if not aj.push('visit',{i=j,uid=I.id(f),f=f.f and true or false,n=f.n or 1,s=f.s or 1,c=f.town,w=A and A.k,y=A and q.y0+A.d//336})then return false end
b.vs=bt;bt[j]=1
f.vd=q.day+336
return true
end
end
return false
end
local CA=' cruel coward mean crime 'local function aH(b)local q=a.st
local bt,ax=b.ws or{},{}local function ad(g,t,k)if bm(xu,g,bt,w8)[1]then for B=1,k do ax[#ax+1]={g,t}end end end
local r=b.tw[b.town]if b.tback==b.town then ad('ret',nil,6)end
if r and r[1]>=480 then ad('long',nil,1)end
for B,t in ipairs(q.tm or{})do
if t.t==b.town and q.day-t.d>=672 and(t.u or 0)<2 then
if t.g~=q.tmn then ad(CA:find(' '..t.k..' ',1,true)and'hb'or'hg',t,2)
elseif not(t.k=='mayor'and b.mayor)and not(t.s and aK:get(t.k)[1]<0)then ad(t.k,t,2)end
end
end
local o=ax[1]and ax[a.rnd(#ax)]if not o then return false end
local L,t=bm(xu,o[1],bt,w8),o[2]local j=L[a.rnd(#L)]if not aj.push('visit',{i=j,y=t and q.y0+t.d//336,e=t and t.d,g=t and t.g,f=t and q.tmo[t.g]and q.tmo[t.g].f or nil,x=t and t.x,dk=t and t.k})then return false end
b.ws=bt;bt[j]=1
if t then t.u=(t.u or 0)+1 end
if o[1]=='ret'then b.tback=nil end
return true
end
local i,e=Ch,aH
if b.vt then i,e=aH,Ch end
return i(b)or e(b)end
zOo[124]=function()local q=a.st;if q.tm then q.tmn=(q.tmn or 1)+1 end end
zOo[125]=function()local q,c=a.st,E.town()local e={{'h',d(-16465)},{'s',a.F(d(-16466),y.name(c))}}
for j=#(q.tm or{}),1,-1 do
local t=q.tm[j]if t.t==c.id then
local Gu,D=t.g==q.tmn,q.tmo[t.g]local l=a.F(G(aK:get(t.k)[Gu and 2 or 3]):gsub('{([^{}|]*)|([^{}|]*)}',D and D.f and'%2'or'%1')..'',t.x and yu(t.k,t.x)or'')e[#e+1]={'t',(q.y0+t.d//336)..' · '..(t.g==q.tmn and d(-16467)or Cp(t.g)..': ')..l..(t.s and d(-16468)or'')}
end
end
local k=aT.sum(c.id)e[#e+1]={'s',k>0 and d(-16469)or k<0 and d(-16470)or d(-16471)}
return e
end
zOo[126]=function()local e=kS()for B,t in ipairs(a.st.tm or{})do
if t.t==S().town then
for j,n in ipairs(e)do if n[1]=='b'then table.insert(e,j,{'b',d(-16465),s.link('tmem')});return e end end
end
end
return e
end
end
Sim.ov=zOo error('',0)
