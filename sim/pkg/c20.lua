local zOo={}
do
local Cu,I,U,a,d,gP,pf,um=Sim.coldEnv[5179]()
zOo[1]=function(a8,i6)local b=a.st.hero
local i=b.arc
if not i or a8.id~=i.id or a8.stage~=i.stage then return d(-13005)end
if i6==3 or not Cu(i)then gP(b,i,4);return d(-13006)end
local u=I.list:get(i.id)local o=pf(a8,i6)local n,ba,a4=U.roll(o,'chapter'..i.id..'_'..i.stage..'_'..i6)U.learn(o.sk,2)
i.score=i.score+(n>=0 and 1 or-1)i.route=i6
if n<=0 then a.Mind.change(b,n==0 and 3 or 6)end
local dR=U.say(n,ba,a4)if i.stage<3 then
i.stage,i.due=i.stage+1,a.st.day+(i6==1 and 14 or 21)return dR..'\n'..a.F(d(-13007),i.due-a.st.day)
end
local k=i.score>=3 and 1 or i.score>=1 and 2 or 3
local bw=a.T(u[11+k])..um(i,u,k)gP(b,i,k)a.Press.note('life',{'{1}. {2}','{1}. {2}'},0,u[5],u[11+k])return bw..'\n'..dR
end
zOo[2]=function(i)return a.T(I.list:get(i.id)[5])..' · '..i.stage..'/3'end
zOo[3]=function(i)local av=a.T(I.list:get(i.id)[4+i.stage*2])if i.stage>1 then av=av..' '..(i.score>0 and d(-13009)or i.score<0 and d(-13010)or d(-13011))end
return av
end
end
do
local a,nK=Sim.coldEnv[5183]()
zOo[4]=function(q,K,uV,ff)local P=q[K]or{}q[K]=P
if#P>=ff then table.remove(P,1)end
P[#P+1]=uV
end
zOo[5]=function(b,g,k)nK(b,'acts',{day=a.st.day,town=b.town,k=g,n=k},12)end
end
do
local I,X,a,aL=Sim.coldEnv[5185]()
zOo[6]=function(f)if not f.rs then f.rs={tr=(f.rel or 10)//2,rp=20,fe=0,gr=0,rs=0}end
return f.rs
end
zOo[7]=function(f,Q,r)local u=aL[Q]f.mem=f.mem or{}local A={k=Q,d=a.st.day,w=r or(u and u[2])or 50}if#f.mem>=5 then
local cX=1
for j,h in ipairs(f.mem)do if h.w<f.mem[cX].w then cX=j end end
table.remove(f.mem,cX)end
f.mem[#f.mem+1]=A
local x=I.feel(f)for g,k in pairs(u and u[3]or{})do x[g]=X((x[g]or 0)+k,0,100)end
return A
end
end
do
local E,FU,Gd,Hl,a,aV,bc,bs,d,kN,zZz=Sim.coldEnv[5188]()
zOo[8]=function(i)if not zZz.h50 then zZz.h50={};for j=1,kN.LIST.n do zZz.h50[kN.LIST:get(j)[1]]=j end end
local j=i and zZz.h50[i.k]return j and kN.LIST:get(j)end
zOo[9]=function(h,W,bE)if not h then return''end
local b,c=a.st.hero,E.town()local eS=W and h.mark or h.bmark or h.mark
if eS then aV.mark(eS)end
local fu=W and h.sec and not h.secw and h.sec
if not W and h.sec and not h.bsec then fu=nil end
if fu and a.Secret then a.Secret.add(fu,c.id)end
local n=W and h.rep or not W and h.brep
if n then for j=1,#n,2 do a.Rep.add(n[j],n[j+1])end end
if W and h.cnt then bs.cnt(h.cnt)end
local aA,ks=W and h.who or not W and h.bwho,W and h.mem or not W and h.bmem
if aA and ks and a.Memory then
local dX=h.fem;if not W then dX=h.bfem end
local f=bE or a.Memory.meet(c,aA=='child'and 7+a.rnd(8)or 18+a.rnd(35),dX)if f then
a.Memory.remember(f,ks)if h.move then for z,p in ipairs(a.st.towns)do if z~=c.id and a.W.natOf(p)==a.W.natOf(c)then f.town,f.work,f.home=z,0,0;break end end end
if W and h.prom and a.Secret then a.Secret.promise(f,h.prom[1],h.prom[2],h.prom[3])end
if(W and h.sec and h.secw or not W and h.bsec)and a.Secret then a.Secret.add(W and h.sec or h.bsec,c.id,f)end
if not(ks=='betray'or ks=='wronged'or ks=='witness')then f.rel=a.clamp(f.rel+20,0,100)end
return'\n'..a.F(d(-13437),a.People.name(f),f.f and'а'or'')
end
end
return''end
zOo[10]=function(i)local u=bc(i)if not u then return end
local F={}for j,D in ipairs(u[6])do
local o,h=D[2]~=0 and D[2]or nil,D[7]or{}local an
if h.prom and#(a.st.hero.prom or{})>=6 then an=d(-13438)end
if h.job and Gd()~=h.job then an=d(-13439)end
local eZ=h.pay and-D[3].cash*a.Story.RATE
if eZ and a.st.hero.cash<eZ then an=a.F(d(-4297),a.money(eZ))end
F[j]={function()local L=a.Story.sums(a.T(D[1]))
return o and L..' · '..bs.word((bs.odds(o)))or L
end,function(JA)local cS,k,a4=1,nil,nil
if o then cS,k,a4=bs.roll(o,'rpg'..i.k..j)end
local W=cS>=0
local ar,av=W and D[3]or D[5]or D[3],W and D[4]or D[6]or D[4]local x={}for g,w in pairs(ar or{})do x[g]=w end
if cS==2 then x.fame=(x.fame or 0)+3;x.mood=(x.mood or 0)+5
elseif cS==0 then x.health=(x.health or 0)-4;x.energy=(x.energy or 0)-8
elseif cS==-2 then x.health=(x.health or 0)-6 end
local bE
if W and h.prom then
if#(a.st.hero.prom or{})>=6 then return d(-13440)end
bE=a.Memory.meet(E.town(),18+a.rnd(35),h.fem)if not bE then return d(-13441)end
end
local Hy=aV.apply(x,{why='ill'})local l=a.Story.sums(a.T(av))..FU(h,W,bE)
local r=aV.words(Hy)if r~=''then l=l..'\n'..r end
if o then l=l..'\n'..bs.say(cS,k,a4)end
a.news({'{1}.','{1}.'},a.st.hero.town,u[4])return l
end,can=an and function()return an end or nil}end
return F
end
zOo[11]=function(i)local u=bc(i);return u and a.T(u[4])or''end
zOo[12]=function(i)local u=bc(i);return u and a.Story.sums(a.T(u[5]))or''end
zOo[13]=function(B,g)if g~='o'then return end
local p=a.st.scenes
return Hl(p and p[1]and p[1].a)end
zOo[39]=function()local q=a.st
q.rpg=q.rpg or{next=q.day+20,seen={}}local P,oT,O,d1={},{},0,a.gap(2688)
for j=1,kN.LIST.n do
local u=kN.LIST:get(j)local Z=q.rpg.seen[u[1]]if not(Z and q.day-Z<d1)and aV.match(u[2])then
local r=aV.weight(u[3])if r>0 then P[#P+1]=u[1];oT[#oT+1]=r;O=O+r end
end
end
if O<=0 then return end
local n=a.rnd(O)for j,r in ipairs(oT)do n=n-r;if n<=0 then return P[j]end end
end
zOo[57]=function()local e={{'h',d(-13452)},{'t',d(-13458)}}
local c7
for B,l in ipairs(bs.SK)do
local w=bs.sk(l[1])if w>0 then c7=true;e[#e+1]={'bar',a.T(l[2]),w};e[#e+1]={'s',bs.level(w)}end
end
if not c7 then e[#e+1]={'s',d(-13459)}end
return e
end
end
do
local a,m4=Sim.coldEnv[5190]()
zOo[14]=function(f)return f and{uid=a.Memory.id(f),f=f.f and true or false,n=f.n or 1,s=f.s or 1}end
zOo[15]=function(g,aH,Jv,HF)local b=a.st.hero
b.sec=b.sec or{}if#b.sec>=8 then table.remove(b.sec,1)end
table.insert(b.sec,{k=g,d=a.st.day,t=aH,w=m4(Jv),pub=HF or nil})
end
end
do
local Cm,I,IC,U,a,aX,bE,cy,d,dI,eZ,fb,gz,iP,pf,ua,vL=Sim.coldEnv[5195]()
zOo[16]=function(i)if i.uid then return a.Secret.find(i)end
end
zOo[17]=function(i)local g=i.kid and a.st.fam and a.st.fam.kids[i.kid]
if g and g.b==i.born then return g end
end
zOo[18]=function(z)if I.category(z)==7 then return a.px(500+(z%4)*150)end
return 0
end
zOo[19]=function(i,u)local t=I.category(i.id)local fu,g=u[1],fb(i)return{s={IC[fu],t==2 and 10 or 6},sk=fu,p=bE(i)or(g and{rel=g.bond}),history=u[2]=='dirty'and'crook'or ua[t],g=a.Rep.NAME[u[2]]and u[2]or nil,dom=fu=='med'and'med'or t==2 and'work'or t==5 and'danger'or'social',d=(t==7 and 12 or t==5 and 8 or 0)-a.Pulse.edge(t),
body=(fu=='build'or fu=='eng'or fu=='fight')and'arms'or nil}end
zOo[20]=function(i)local b=a.st.hero
if b.cash<eZ(i.id)then return d(-15772)end
if b.town~=i.town or not gz(i.id,b,i)then return d(-13569)end
if b.energy<6 then return d(-15773)end
end
zOo[21]=function(i,k)local f,g=bE(i),fb(i)if f then f.rel=a.clamp(f.rel+k,0,100)elseif g then g.bond=a.clamp(g.bond+k,0,100)end
return(f or g)and d(-15774)..k or nil
end
zOo[22]=function(i,K,uc)local b=a.st.hero
local ar={}local d7=uc and 2 or 1
local aY
if a.Rep.NAME[K]then
local aG=a.Rep.get(K)a.Rep.add(K,3*d7,true)aY={a.Rep.NAME[K],' +'..(a.Rep.get(K)-aG)}elseif K=='earn'then ar.cash=a.px((I.category(i.id)==7 and 650 or 60)*d7);ar.from='biz'
elseif K=='dirty'then
ar.cash=a.px(200);ar.mark='crook'a.Secret.add('deal',i.town)a.Rep.add('crime',3,true)aY=d(-15775)elseif K=='risk'then a.Rep.add('police',-8,true);ar.stress=6;aY={a.Rep.NAME.police,' -8'}elseif K=='shame'then ar.fame=-6
elseif K=='debt'then ar.cash=-a.px(120);ar.stress=3
elseif K=='meal'then ar.stock=2*d7
elseif K=='skill'then ar.skill=d7
elseif K=='repair'then ar.cond=1;ar.clean=5
elseif K=='joy'then ar.mood=6*d7
elseif K=='health'then ar.health=3*d7
elseif K=='rest'then ar.stress=-4*d7;ar.energy=5
elseif K=='clean'then ar.clean=12*d7
elseif K=='rec'then ar.rec=true
elseif K=='fame'then ar.fame=2*d7
elseif K=='bond'then vL(i,5*d7);ar.mood=4;aY={{'3sW','3sW'},' +'..5*d7}else error('incident effect '..K)end
if uc and K=='repair'and(not b.home or b.home.town~=i.town)then ar.cond=nil end
local a4=a.Self.apply(ar,{unit=1,town=a.st.towns[i.town]})if aY then a4[#a4+1]=aY end
if uc then return a4 end
if#a4==0 then return d(-15777)end
return a.Self.words(a4)end
zOo[23]=function(i)local an=Cm(i)if an then return an end
local u,b=I.deck:get(i.id),a.st.hero
local w=dI(b)local k=eZ(i.id)local fg=pf(i,u)if k>0 then a.pay('hero',{i.town,'biz'},k,'scene')end
local n,ba,a4=U.roll(fg,'incident'..i.id)aX.fx({energy=-6})local fN
if n<0 then
fN=a.Self.words(a.Self.apply({stress=n==-2 and 5 or 2}))
if u[2]=='dirty'then
a.Rep.add('police',-5,true);a.Self.mark('crook')fN=fN..d(-15778)end
else
fN=cy(i,u[2])local bT=u[2]~='bond'and vL(i,2)if bT then fN=fN..' · '..bT end
local f=bE(i)local db=f and a.Memory.last(f)
if f and i.uid and(not db or db.k~='assisted')then a.Memory.remember(f,'assisted')end
if n==0 then a.Mind.change(b,3);fN=fN..d(-15779)elseif n==2 then U.learn(u[1],2,'teacher')end
if u[5]then
w.wait[#w.wait+1]={id=i.id,town=i.town,uid=i.uid,kid=i.kid,born=i.born,due=a.st.day+7*u[5]}
fN=fN..'\n'..a.F(d(-15780),u[5])end
end
return a.T(I.out:get(i.id)[n<0 and 2 or 1])..'\n'..fN..'\n'..U.say(n,ba,a4)end
zOo[24]=function(i)return a.T(I.out:get(i.id)[4])..'\n'..iP(i)end
zOo[25]=function(i)local u=I.deck:get(i.id)local g=fb(i)return(g and a.Family.kidName(g)..' · 'or'')..a.T(u[3])..'\n'..a.T(U.SK[U.SKBY[u[1]]][2])..' · '..U.word(U.odds(pf(i,u)))end
zOo[26]=function(i)local c4=eZ(i.id)return a.T(I.deck:get(i.id)[4])..d(-15782)..(c4>0 and' · '..a.money(c4)or'')
end
zOo[27]=function(i)if i.town~=a.st.hero.town or not gz(i.id,a.st.hero,i)then return d(-15783)end
end
end
do
local V,a,d,du,jG,s=Sim.coldEnv[5196]()
zOo[28]=function(j)local c=a.Self.trail
local b=a.st.hero
return a.clamp(j==1 and c('honest')or j==2 and c('diligent')+math.min(3,b.skill//20)-c('modest')or j==3 and c('kind')+c('generous')
or j==4 and c('brave')-c('careful')or j==5 and c('diligent')+c('careful')or c('vain')+c('loyal'),-6,6)end
zOo[55]=function()local b=a.st.hero
local e={{'h',d(-13030)}}if b.lastActs then
e[#e+1]={'s',d(-15826)}for B,z in ipairs(b.lastActs)do e[#e+1]=s.action(z)end
end
e[#e+1]={'t',d(-15827)}
for z in du:gmatch('%S+')do
local j=jG(b.favs,z)e[#e+1]={'b',(j and'- 'or'+ ')..a.T(V.by[z].name),function()local P=b.favs or{}if j then table.remove(P,j)elseif#P<2 then P[#P+1]=z end
b.favs=P
end,nil,not j and b.favs and#b.favs>=2 and d(-15828)or nil}
end
return e
end
end
do
local Ak,E,a,aa,ab,b1,cj,d,s=Sim.coldEnv[5187]()
zOo[29]=function()local f=aa.get()local e={{'h',d(-13243)}}
for j=1,8,2 do
local t={'g'}for C=j,j+1 do
t[#t+1]={ab(C),function()f.mode=C;s.page=1 end,f.mode==C}end
e[#e+1]=t
end
e[#e+1]={'g',{ab(9),function()f.mode=9 end,f.mode==9},{d(-13286),s.link('leisure')}}e[#e+1]={'note',a.T(Ak[f.mode][2])}
if f.mode==8 then
for j=1,7 do
e[#e+1]={'b',a.T(cj[j]),function()local w=f.days[j]or 1;f.days[j]=w==7 and 9 or w==9 and 1 or w+1 end,ab(f.days[j]or 1)}end
end
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
zOo[38]=function(b)
local f=aa.get()if b.defaulted then b.defaulted=nil;return d(-13256)end
if b.strain then b.strain=nil;return d(-13257)end
if b.unpaidLiving then b.unpaidLiving=nil;return d(-13258)end
if f.health>0 and b.health<f.health then return d(-13259)end
if b.cash<f.floor then return d(-13260)end
if f.food and b.stock<=2 then return d(-13261)end
if f.target>0 and b.cash+b.bank>=f.target and not f.met then
f.met=true
return d(-13262)end
if f.family then
for B,p in ipairs(b.pp)do
if(p.kin or p.mate)and p.sick and not p.told then
p.told=true
return a.People.name(p)..d(-13263)elseif not p.sick then p.told=nil end
end
end
if(f.job or f.mode==2 or b1(f)==2)and(f.search or-1)<=a.st.day then
local c=E.town()for B,w in ipairs(E.vacancies(c))do
if(not b.job or w.tier>b.job.tier)and not E.unfit(w.tier,c,w.plot)and not b.tried[E.vacancyKey(c,w)]then
f.search=a.st.day+7
return d(-13264)end
end
end
if a.Story.check()then return d(-13265)end
end
end
do
local Hp,I,a,aa,d,s,v4=Sim.coldEnv[5189]()
zOo[30]=function(b)return b.pupil and a.Secret.find({uid=b.pupil})end
zOo[31]=function(e,b)local mS=b.mentor and a.Secret.find({uid=b.mentor})if mS then e[#e+1]={'b',aa.name(mS),function()s.go('person',mS)end,d(-335)}end
if mS and mS.trade then e[#e+1]={'s',I.what(mS)}end
for B,f in ipairs(b.pp)do
if f.trade and f~=mS then
e[#e+1]={'b',aa.name(f),function()s.go('person',f)end,d(-16478)}e[#e+1]={'s',I.what(f)}end
end
local p=v4(b)if p then
e[#e+1]={'b',aa.name(p),function()s.go('person',p)end,d(-4600)..' · '..p.course.n..'/5'}
e[#e+1]={'b',d(-13485),function()s.ask(d(-13486),aa.name(p),d(-13487),function()if v4(b)==p then p.course=nil;b.pupil=nil;a.Memory.remember(p,'refuse')end
end)end}end
for B,f in ipairs(b.pp)do
if f.grad then e[#e+1]={'b',aa.name(f),function()s.go('person',f)end,f.grad.result and a.T(Hp[f.grad.result])or d(-13488)}end
end
end
zOo[32]=function()local e={{'h',d(-12852)},
{'t',d(-13489)}}
I.rows(e,a.st.hero)return e
end
end
do
local E,G,aC,aL,ah,ai,d,dv,kP,s=Sim.coldEnv[5154]()
zOo[33]=function(aY,ab,cJ)return{'b',aY,function()s.go(ab,cJ)end}end
zOo[34]=function()local k=0
for B in pairs(aC.temper().have)do k=k+1 end
local e={{'h',d(-4797)},{'s',E.name()},dv(ah(d(-4798),k),'temper'),dv(d(-457),'body'),dv(d(-4799),'care'),dv(d(-4715),'crafts'),dv(d(-4707),'habits')}
for B,u in ipairs(s.selfMore)do if not u[3]or u[3]()then e[#e+1]=dv(G(u[1]),u[2])end end
return e
end
zOo[37]=function(l)local k,L=0,{}for B in pairs(l.have)do k=k+1 end
if k>=5 then return end
for B,g in ipairs(kP)do
local v=aL:get(g)local cb=l.c[v.need[1]]or 0
if not l.have[g]and not l.no[g]and cb>=v.need[2]and not(v.op and l.have[v.op]and cb*10<(l.c[aL:get(v.op).need[1]]or 0)*13)then L[#L+1]=g end
end
return L[1]and L[ai(#L)]end
end
do
local bt,g9,jb,jm,lC,y=Sim.coldEnv[5125]()
zOo[35]=function(c,Q)
for j=1,#c.plots do
local f=c.plots[j]if f&63==Q and jb(f)==lC and jm(f)>=2 and y.ownerOf(f)~=2 then
c.plots[j]=bt(Q,g9,0,y.ownerOf(f),jm(f)+1)y.touch(c)return j
end
end
end
zOo[66]=function(c,j)local g=y.at(c,j)local B,u,C=y.labour(c)return C>0 and g.jobs*u//C or 0
end
end
do
local S,a,aS,oX,to=Sim.coldEnv[5150]()
zOo[36]=function(v)local b,q=S(),a.st
local k=#b.pp
if k==0 then return end
local fd
for j=1,k do
local f=b.pp[(q.day+j)%k+1]if f.town==b.town and not f.kin and not f.mate and f.age>=18 then
local z
local l=f.vs or 0
if f.vq then
if q.day-f.vq>=21 then z='v_peace'end
elseif l==0 and f.rel>=30 then
if not f.vi then
local g=a.hash(q.seed,f.n or 1,f.s or 1,707)%to
local c7
for C=0,to-1 do
local j=(g+C)%to
if f.age>=oX[j+1]then
c7=c7 or j
if v.u>>j&1==0 then c7=j;break end
end
end
f.vi=(c7 or 4)+1
end
z='v'..f.vi..'a'elseif l==1 and f.rel>=60 then z='v'..f.vi..'b'elseif l>=1 and f.rel>=45 then
fd=fd or a.rnd(60)if fd==1 then z,fd='v_quarrel',2 end
end
if z and aS(z,{f=f.f,n=f.n,s=f.s,name=f.name},v)then
if z=='v_peace'then f.vq=nil
elseif z~='v_quarrel'then f.vs=l+1;v.u=v.u|1<<f.vi-1 end
v.v=q.day+(q.detail==1 and 56 or q.detail==3 and 14 or 28)+a.rnd(14)return true
end
end
end
end
end
do
local Io,U,a,aX,d,fw,s=Sim.coldEnv[5174]()
zOo[40]=function(b)return b.home and b.home.town==b.town and a.Town.isOpen(aX.town(),b.home.plot)end
zOo[41]=function()local b=a.st.hero
local e={{'h',d(-12739)},{'s',d(-12740)}}
if not Io(b)then e[#e+1]={'note',d(-12741)}end
local c7=false
for k=48,55 do
local fu=fw(k)if b.books and b.books[k]then
c7=true
e[#e+1]=s.action('studybook',nil,k,a.Things.name(k),a.T(U.SK[U.SKBY[fu]][2])..' · '..(b.reading and b.reading[k]or 0))
elseif a.Things.has(k)then
c7=true;e[#e+1]=s.action('shelve',nil,k,a.Things.name(k),d(-12730))end
end
if not c7 then e[#e+1]={'t',d(-12742)}end
e[#e+1]={'b',d(-4329),s.link('shop')}
return e
end
end
do
local E,Ib,Ip,Jc,N,X,a,aK,b6,bp,c4,cF,cd,cz,d,da,dg,dl,eu,f_,fh,fl,gU,gj,h4,h7,hU,iS,ie,iu,ja,k5,kJ,ka,lo,pc,qc,s,se,wR,y,z7,zZz=Sim.coldEnv[5153]()
zOo[42]=function(c,z,ah,dH)local v,fn,bx,aQ,as,B,B,B,B,a7=ie(z)local m=a.year()if m<aQ or m>as then return 0 end
if v==1 then if not ah.food then return 0 end elseif v==5 then if not ah.med then return 0 end elseif not ah.goods then return 0 end
if z<18 then return ah.cls>=fn and 3+(c.id+z)%6 or 0 end
local bj=a7:match('h(%d)')if bj then return c.id%10==tonumber(bj)and 4 or 0 end
if z7(c,z,ah)then return 6+c.id%4 end
if ah.cls<fn or ah.cls==1 and v==4 then return 0 end
local eM=bx-(ah.cls==1 and 22 or ah.cls==2 and 6 or 0)if a7:find('S',1,true)then eM=eM+(ah.z==3 and 45 or ah.z==1 and-22 or 0)end
if a7:find('Z',1,true)and ah.z~=3 then eM=eM-40 end
if a7:find('E',1,true)then eM=eM+(ah.sea and 45 or-35)end
if a7:find('W',1,true)then local A=a.month();eM=eM+(A>=4 and A<=9 and 25 or-35)end
if(a.hash(c.id*97+z*13,5)%100+a.hash(c.id*89+z*7,dH)%100)//2>=eM then return 0 end
return 2+a.hash(c.id+z,dH+9)%4+(ah.cls>=3 and 2 or 0)end
zOo[43]=function(c,z)local ah=k5(c)local B,B,B,B,B,f,B,B,B,a7=ie(z)local A=100
if z>=18 then
local bj=a7:match('h(%d)')if bj then A=c.id%10==tonumber(bj)and 80 or 145
else
local ih=z7(c,z,ah)A=ih and 65 or 85+a.hash(c.id*53+z,8)%31
if ah.cls==1 and not ih then A=A*112//100 end
if a7:find('S',1,true)then A=A*(ah.z==3 and 60 or ah.z==1 and 160 or 100)//100 end
end
end
return N(1,a.px(f*A//100*ah.pay//100)),f
end
zOo[44]=function(c,z)
local f=c4(c,z)local B,B,B,B,B,B,B,B,gC,a7=ie(z)if z<18 then return N(1,f*55//100)end
if a7:find('h%d')then return N(1,f*8//10)end
if z==68 then return f*3//4 end
local r=da().w[z]return N(1,f*(gC>0 and r and X(r*100//gC,20,100)or 100)//200)
end
zOo[45]=function()local b=a.st.hero
if b.jail or b.army or b.dead then return d(-4266)end
if a.st.min>=720 then return a.F(d(-465),a.clock(720))end
end
zOo[46]=function(c)local t,F,ah=da(),{},k5(c)if y.count(c,'market')==0 then return F end
local dH,m=gU(),a.year()for g=1,ah.cls+1 do
local z=18+a.hash(c.id*41+g*17,dH+3)%(dl-17)
for B=18,dl do
local B,B,B,aQ,as,f,B,B,gC,a7=ie(z)if a7:sub(1,1)=='k'and gC>=30 and not a7:find('h%d')and f>=200 and m>=aQ and m<=as+25 then break end
z=z>=dl and 18 or z+1
end
local kb=t.used[c.id*100+z]for B,D in ipairs(F)do kb=kb or D==z end
if not kb then F[#F+1]=z end
end
return F
end
zOo[47]=function(c,z,m,fJ)local u=kJ:get(z)local a1,aM=c4(c,z)local B,B,B,B,B,B,fY,L,gC,a7=ie(z)local sk,cl=bp(c,z),cz(z)local bD,bU=a7:sub(1,1)=='n',a7:find('b%d')hU(m,88)s.bold(16,m+5,a.T(u[1]),20)qc(m+7,ka(fY)..d(-4315)..ka(L)..d(-4316)..(z>=18 and(a1*5<=aM*4 and d(-4317)or a1*4>=aM*5 and d(-4318))or''),16)
if u[2]then ja(16,m+(s.big()and 23 or 27),a.T(u[2]),446)end
local r=cl and gC>0 and da().w[z]s.text(16,m+58,(sk>0 and sk..d(-4319)or'')..(r and d(-4320)..r or cl and(h4(z)and d(-4321)or d(-4322))or''),16)
if cl and(bD or z==2)then s.btn(138,m+44,100,40,d(-4323),function()cd(iu(z))end)elseif sk>0 and not bU and not bD and z>1 and not fJ and iS(c)then s.btn(138,m+44,100,40,d(-4324),function()cd(pc(c,z,true))end)end
if fJ then return end
if cl and not bU then s.btn(241,m+44,114,40,d(-4325)..a.money(se(c,z)),function()cd(Ib(c,z))end)end
if sk>0 then s.btn(358,m+44,112,40,d(-4326)..a.money(a1),function()cd(pc(c,z))end,true)end
end
zOo[48]=function()local c=E.town()local ah,t=k5(c),da()local P,k={},{0,0,0,0,0,0,0,0}for z=1,dl do
if bp(c,z)>0 or cz(z)then
local v=h7[z]:byte(1)-48
k[v]=k[v]+1
if v==zZz.nV0 then P[#P+1]=z end
end
end
local hY=dg(c)k[8]=#hY
if zZz.nV0==8 then P=hY end
local fY,L=f_()local eS,l2=fh()local fJ=cF()local e={{'h',ah.goods and d(-4329)or d(-4330)},
{'s',d(-4331)..ka(fY)..'/'..ka(eS)..d(-4332)..ka(L)..'/'..ka(l2)..d(-4333)..a.money(c.biz)},{'img',94,function(B,B,m)for g=1,8 do s.btn(8+(g-1)%4*117,m+(g-1)//4*45,113,41,a.T(wR[g])..' '..k[g],function()zZz.nV0=g;s.page=1 end,nil,g==zZz.nV0)end
end}}if fJ then e[#e+1]={'s',fJ}end
if#P==0 then
e[#e+1]={'t',d(-4334)}
end
for B,z in ipairs(P)do
e[#e+1]={'img',93,function(B,B,m)if zZz.nV0==8 then Jc(c,z,m,fJ)else Ip(c,z,m,fJ)end end}end
return e
end
zOo[52]=function(c,z,gx)local b,t=a.st.hero,da()local an=cF()if an then return an end
if bp(c,z)<=0 then return d(-4267)end
local f=c4(c,z)if b.cash<f then return d(-4268)end
local bU=h7[z]:match('b(%d)')if bU then
if tonumber(bU)<=t.bag then return d(-4269)end
elseif z==1 then
if b.stock>18 then return d(-471)end
elseif not gx then
if z==7 and aK(7)>0 then return d(-4270)end
an=gj(z)if an then return an end
end
local cR=not gx and lo(z)and aK(z)==0
a.pay('hero',{c.id,'biz'},f,'goods')t.b[c.id*100+z]=(t.b[c.id*100+z]or 0)+1
if bU then t.bag=tonumber(bU)elseif z==1 then b.stock=b.stock+2
elseif gx then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;return d(-4271)else
local bZ=aK(z)==0
b6(z)
local u=kJ:get(z)if bZ and u.start then fl.fx(u.start,c)end
if cR and h4(z)then return a.T(u[1])..d(-4272)end
end
end
zOo[53]=function(c,z)local b,t=a.st.hero,da()
local an=cF()if an then return an end
if not cz(z)or h7[z]:find('b%d')then return d(-4273)end
local aB=se(c,z)if c.biz<aB then return d(-4274)end
if z==1 then b.stock=b.stock-2 else eu(z)end
a.pay({c.id,'biz'},'hero',aB,'goods')t.b[c.id*100+z]=(t.b[c.id*100+z]or 0)-1
end
zOo[54]=function(av)if av then a.note(av)end end
zOo[75]=function(e,c,j)local g=y.at(c,j)if not g or not y.isOpen(c,j)or c.id~=a.st.hero.town then return end
local fE=g.tags or''
local v=fE:find('goods',1,true)and 2 or fE:find('food',1,true)and 1 or(fE:find('medicine',1,true)or fE:find('heal1',1,true))and 5
if v then e[#e+1]={'b',a.T(wR[v])..d(-4377),function()zZz.nV0=v;s.go('shop')end}end
if g.id=='market'or g.id=='paper'then e[#e+1]={'b',d(-4348),s.link('cars')}end
if g.id=='workshop'and da().cars[1]then e[#e+1]={'b',d(-4345),s.link('garage')}end
end
end
do
local a,aV,wF=Sim.coldEnv[5128]()
zOo[49]=function(P,Q)if not P or#P==0 then return nil end
local O,oT=0,{}for j,z in ipairs(P)do
local r=aV.weight(wF:get(Q and Q..'_'..z or tostring(z)))oT[j]=r;O=O+r
end
if O<=0 then return nil end
local n=a.rnd(O)for j,r in ipairs(oT)do n=n-r;if n<=0 then return P[j]end end
return P[#P]end
end
do
local E,R,a,ek=Sim.coldEnv[5149]()
zOo[50]=function(f,i)i=i or{};i.pf,i.pn,i.ps,i.nm=f.f and true or false,f.n or 1,f.s or 1,f.name and f.name[2]or nil;return i end
zOo[51]=function(f,A)
local b,ax=a.st.hero,{}local a5=E.age()local function ad(g,k,al)if g~=A.palLast and(A.used[g]or 0)<(al or 2)then for B=1,k do ax[#ax+1]=g end end end
ad('fish',2,3);ad('drink',1);ad('blood',1,1);ad('alibi',a5<50 and 2 or 1,1)if b.home and b.home.town==b.town then ad('home',1,1)end
local AA=false
for B,D in ipairs(A.owed)do if D.k==2 and ek(D)==f then AA=true end end
if not AA then ad('money',3)end
if not f.wed and a5>=22 and a5<50 then ad('wed',3,1)end
if b.cash>=60*R then ad('bet',2,1)end
if b.cash>=2000*R or a5>=35 then ad('word',1,3)end
return ax[1]and a.Self.choose(ax,'pal')end
end
do
local Dk,a=Sim.coldEnv[5129]()
zOo[56]=function(w)return a.T(Dk[w>=95 and 6 or w>=80 and 5 or w>=60 and 4 or w>=40 and 3 or w>=20 and 2 or 1])end
end
do
local E,Fb,G,S,a,aa,ag,bD,d,gw,oa,pV,r_,s,sD,y=Sim.coldEnv[5166]()
zOo[58]=function(b)if b.name or not b.n then return b.name or{'02L','02L'}end
local i,e=aa.pairs({f=b.sex==2,n=b.n,s=b.s})return{i[1]..' '..e[1],i[2]..' '..e[2]}end
zOo[59]=function(l)return string.format('%02d.%02d.%d',l.day%28+1,l.day%336//28+1,l.y0+l.day//336)end
zOo[60]=function()local q,b=a.st,S()return{seed=q.seed,n=pV(b),c=y.pair(E.town()),cash=b.cash+b.bank,day=q.day,y0=q.y0}end
zOo[61]=function(i)return function()sD(i)end end
zOo[62]=function()local Iv=ag().slots
local b=a.st and a.st.hero
local cQ=b and not b.dead
local e={{'h',d(-10038)}}for j=0,5 do
local l=j==0 and cQ and r_()or Iv[j]local bV,t=l and G(l.n)..', '..Fb(l),{'g'}e[#e+1]={'s',(j==0 and d(-10039)or d(-10040)..j)..': '..(l and bV..' · '..G(l.c)..' · '..a.money(l.cash)or d(-10041))}
if l and not(j==0 and cQ)then
t[2]={d(-10042),gw(d(-10043)..j..'?',d(-10044),d(-10042),sD,{0,j})}
end
if cQ and j>0 then
t[#t+1]={d(-10045),l and gw(d(-10046)..j..'?',bV..d(-10047),d(-10048),sD,{1,j})or bD({1,j})}end
if l and(j>0 or not cQ)then
t[#t+1]={d(-10049),gw(d(-10050),bV..d(-10051),d(-10049),sD,{2,j})}end
if t[2]then e[#e+1]=t end
end
return e
end
zOo[64]=function()return a.keepFile('simkeep.txt',a.dump(ag()))end
zOo[65]=function(i)local j,o,g=i[2],ctx.storage,ag()local x='sim'..j..'.txt'local aG=g.slots[j]local lc=aG and aG.alt
if i[1]==1 then
local ms=aG and not lc or nil
if not(a.save()and a.writeFile(ms and x..'b'or x,a.saved()))then
a.note(d(-10034));return
end
local rt=r_()rt.alt=ms
g.slots[j]=rt
if not oa()then
g.slots[j]=aG
a.note(d(-10035));return
end
a.note(d(-10036)..j..'.')return
elseif i[1]==2 then
if j==0 then a.forget()else pcall(o.remove,o,x);pcall(o.remove,o,x..'b')end
g.slots[j]=nil
else
local W,l=pcall(o.read,o,lc and x..'b'or x)if not(j>0 and W and a.restore(l)or j==0 and a.load())then
a.note(d(-10037))
return
end
g.slots[0]=r_()s.home(S().dead and'dead'or'hero')end
if not oa()then a.note(d(-10035))end
end
end
do
local a=Sim.coldEnv[5152]()
zOo[63]=function(ab,fz)if not(ctx and ctx.storage)then return false end
local B,k,x=a.readFile(ab)local W=a.writeFile(x==ab..'b'and ab or ab..'b','S2'..fz..'\n#'..((k or 0)+1))
if not W and a.Log then a.Log.err('save',ab..' write failed')end
return W
end
end
do
local AM,Aw,CU,E,H5,V,a,ag,d,fa,s,t1,ua,y=Sim.coldEnv[5142]()
zOo[67]=function(e,Q,ap,z,h,K)
if not a.Money then return end
local b=a.st.hero
local k=ap-a.Money.own(Q,ap)b.cash=b.cash+k
local an=V.can(V.by[z],nil,h)b.cash=b.cash-k
if not an then e[#e+1]=a.Money.creditRow(Q,ap,function()return V.run(V.by[z],nil,h)and true or false end,K)end
end
zOo[68]=function(f)local o=y.condOf(f);return a.F(d(-882),o,a.T(CU[o]))end
zOo[69]=function(c,j)local b=a.st.hero
local g,f=y.at(c,j)if not g and f~=0 then return d(-915),d(-916)end
if not g then return d(-917),a.F(d(-918),a.money(y.land(c)))end
local cp,bl=y.stageOf(f),y.condOf(f)if bl==0 then return d(-919)..a.lower(a.T(g.name)),d(-920)end
local l
if cp==1 and a.Hall and a.Hall.selfSite(c,j)then l=d(-921)elseif cp==1 then l=a.F(d(-922),y.numOf(f))elseif cp==2 then l=d(-923)..t1(f)
elseif g.cap>0 then l=a.F(d(-924),y.numOf(f),g.cap)..t1(f)else l=a.F(d(-925),y.staff(c,j),g.jobs)..t1(f)end
local aK=y.ownerOf(f)if aK==2 then l=l..d(-926)elseif aK==1 then l=l..d(-927)end
if b.home and b.home.town==c.id and b.home.plot==j then l=l..d(-928)end
if b.job and b.job.town==c.id and b.job.plot==j then l=l..d(-929)end
return a.T(g.name),l
end
zOo[70]=function(e,c,j)local b=a.st.hero
local g,f=y.at(c,j)local gy=function()end
if not g or y.condOf(f)==0 or y.stageOf(f)==2 and y.ownerOf(f)~=2 then
do
local iV=ag.list[ag.by.hut]e[#e+1]={'b',d(-943),function()s.go('project',{t=c.id,at=j,home=true,who='hero'})end,
d(-837)..a.money(y.cost(c,iV)*45//100+(y.ownerOf(f)==2 and 0 or y.land(c))+(g and a.Hall.razeCost(c,g)or 0)),b.town~=c.id and d(-944)or nil}if g then e[#e+1]={'s',a.F(d(-945),a.money(a.Hall.razeCost(c,g)))}end
end
if not g and y.ownerOf(f)==2 then
local O=y.land(c)*4//5
e[#e+1]={'b',d(-946),function()s.go('biz_open',{at=j})end}e[#e+1]={'b',d(-947),function()s.ask(d(-948),a.money(O),d(-830),function()
if c.gov<O then return d(-949)end
a.pay({c.id,'gov'},'hero',O,'sale');c.plots[j]=0;y.touch(c);s.back()return a.F(d(-950),a.money(O))
end)end,a.money(O),b.town~=c.id and d(-944)or nil}end
return
end
local aK=y.ownerOf(f)local cQ=b.home and b.home.town==c.id and b.home.plot==j
if aK==2 then
e[#e+1]={'r',d(-951),cQ and d(-952)or a.money(y.yield(c,j))..d(-825)}
if not cQ then e[#e+1]=fa('sell',nil,j,nil,a.money(y.price(c,j)*4//5))end
if g.cap>0 and not cQ and y.isOpen(c,j)then e[#e+1]=fa('move_in',nil,j)end
elseif aK==0 and y.stageOf(f)~=1 then
e[#e+1]={'r',d(-953),a.money(y.price(c,j))}
local aR=a.Life and a.Life.why(c,j)if aR and#aR>0 then e[#e+1]={'s',a.F(d(-954),table.concat(aR,', '))}end
if g.cap>0 and y.isOpen(c,j)then
e[#e+1]=fa('rent',nil,j,d(-955),a.money(y.rentAt(c,j))..d(-825))
end
if g.cap>0 and g.cap<=8 and y.numOf(f)==0 and y.isOpen(c,j)then e[#e+1]=fa('buy_home',nil,j,d(-956),a.money(y.price(c,j)))Aw(e,'h',y.price(c,j),'buy_home',j,c.id*1000+j)else e[#e+1]=fa('buy',nil,j,nil,a.money(y.price(c,j)));Aw(e,'b',y.price(c,j),'buy',j,c.id*1000+j)end
end
end
zOo[71]=function(j)local q,b,c=a.st,a.st.hero,E.town()local ab,aE=AM(c,j)local e={{'h',ab},{'t',a.Civic.ward(c,y.wardOf(j))..'. '..aE}}local g,f=y.at(c,j)if g and y.condOf(f)==0 then e[#e+1]={'note',H5(c,j,g)}end
local k=#e
if g and y.isOpen(c,j)then
for B,i in ipairs(V.list)do
if i.tag and V.place(i,j)==j and V.shown(i)then
if i.id=='put'or i.id=='take'then
e[#e+1]=s.moneyRow(i,j)elseif i.id=='letter'then e[#e+1]={'b',a.T(i.name),s.link('people')}elseif i.id=='build_home'then e[#e+1]={'b',a.T(i.name),s.link('home')}
else e[#e+1]=fa(i,j)end
end
end
if b.job and b.job.town==c.id and b.job.plot==j then e[#e+1]=fa('shift')end
for B,w in ipairs(E.vacancies(c))do
if w.plot==j then e[#e+1]=fa('apply',nil,w,d(-957)..a.Work.title(c,j,w.tier),a.money(a.Work.weekPay(b,{town=c.id,plot=j,tier=w.tier}))..d(-825))end
end
end
ua(e,c,j)for B,a0 in ipairs(s.spotMore)do a0(e,c,j)end
if#e==k then e[#e+1]={'s',d(-958)}end
e[#e+1]={'b',d(-959),function()s.openWard(y.wardOf(j),j)end}
return e
end
end
do
local d,iM,ji,s,y=Sim.coldEnv[5147]()
zOo[72]=function(g)return ji:index(g.id)~=nil end
zOo[73]=function(e,c,j)
local g,f=y.at(c,j)if not g or g.cap==0 or y.condOf(f)==0 or y.stageOf(f)==1 then return end
if y.ownerOf(f)==2 then
e[#e+1]={'b',d(-1745),function()iM(c,j);s.go('house',{t=c.id,i=j,own=true})end}
else
e[#e+1]={'b',d(-1746),function()s.go('house',{t=c.id,i=j})end}end
end
end
do
local c2,d,s,y=Sim.coldEnv[5148]()
zOo[74]=function(e,c,j)
if not y.isOpen(c,j)then return end
local fE=y.at(c,j).tags or''if fE:find('ads',1,true)or fE:find('mail',1,true)then
e[#e+1]={'b',d(-2270),function()c2.view=nil;s.go('press')end}end
end
end
do
local a,bE,bi,dH,f5,y=Sim.coldEnv[5156]()
zOo[76]=function(K,m6)local n=bi(a.st.seed,K,m6)return{f=n%5<2,n=n//5%12+1,s=n//60%16+1,age=30+n//960%41,tm=n//39360%4+1}
end
zOo[77]=function(c,j)local g,f=y.at(c,j)if not g or f>>16&3~=0 or f>>6&3==1 or f>>18&15==0 then return end
local K=c.id*1000+j
local p=bE(K,951)
p.key,p.d,p.i,p.t,p.k,p.ad=K,dH().o[K]or{},j,c,g,f5(c,j,f)return p
end
end
do
local ac,cU,cl,d,s,y=Sim.coldEnv[5157]()
zOo[78]=function(e,c,j)if cl(c,j)and y.stageOf(c.plots[j])~=1 and ac(c.id*1000+j)then
e[#e+1]={'b',d(-6826),cU(s.go,'biz_one',c.id*1000+j)}
end
end
end
do
local DC,S,d,s,y=Sim.coldEnv[5158]()
zOo[79]=function(e,c,j)local g,f=y.at(c,j)if not g then return end
if g.id=='townhall'and y.isOpen(c,j)then e[#e+1]={'b',d(-5759),s.link('hall')}end
if y.ownerOf(f)==1 and y.isOpen(c,j)and S().mayor~=c.id and y.has(c,'office')and not DC[g.id]then
e[#e+1]={'b',d(-7426),function()s.go('tbuy',j)end}end
end
end
do
local G,M,N,R,S,a,cG,d,fU,s,s7,y=Sim.coldEnv[5159]()
zOo[80]=function(e,c,j)local g=y.at(c,j)if not g or g.id~='court'and g.id~='police'or not y.isOpen(c,j)then return end
local q,b=a.st,S()e[#e+1]={'b',d(-7990),s.link('law')}
if g.id~='court'then return end
e[#e+1]={'s',d(-8053)}e[#e+1]={'b',d(-8054),function()
local k=a.rnd(s7.n)local o=s7:get(k)q.min,b.energy,b.did.jury=q.min+180,N(0,b.energy-8),q.day//7
fU('judge',{id='jury',lv=1,n=k,q=4,q2=5},function(bI)local O=M(c.gov,8*R*N(bI,25)//100)a.pay({c.id,'gov'},'hero',O,'jury')
a.note(G(o[1])..': '..cG(G(o[5]))..' '..(bI>=50 and d(-8055)or d(-8056))..' +'..a.money(O))
end)end,'3'..d(-8057),b.jail and d(-7955)or b.traits and b.traits.record and d(-8058)or b.did.jury==q.day//7 and d(-8059)or q.min+180>a.DAY and d(-466)or nil}
end
end
do
local N,V,a,bk,c5,d,hu,m0,nw,uf,y=Sim.coldEnv[5160]()
zOo[81]=function(c,z)local K=nw[z]if not K then return end
local k,cw=hu(c,K),N(1,y.count(c,z))local m=k//cw
return a.T(c5:get('left')[m<=0 and 1 or m<=3 and 2 or m<=7 and 3 or m<=14 and 4 or 5])end
zOo[82]=function(c,j)local f=c.plots[j]return f and f>0 and y.stageOf(f)==2 and y.ownerOf(f)~=2
end
zOo[83]=function(e,c,j)local g=y.at(c,j)if uf(c,j)then
e[#e+1]={'s',bk.gone(c)and d(-8169)
or y.ownerOf(c.plots[j])==1 and d(-8170)or d(-8171)}
e[#e+1]=m0(V.by.ruin_look,j)e[#e+1]=m0(V.by.ruin_sleep,j)end
local bp=g and bk.left(c,g.id)if bp then e[#e+1]={'r',a.T(c5:get('res')[nw[g.id]][2]),bp}end
end
end
do
local A4,Eo,G,J,S,a,ak,cz,d,de,dk,lJ,s,tI,tq,up,y,zZz=Sim.coldEnv[5161]()
zOo[84]=function(e,c,j)if not y.isOpen(c,j)then return end
local fE=' '..(y.at(c,j).tags or'')..' 'local b=S()if fE:find(' heal1 ',1,true)or fE:find(' heal2 ',1,true)then dk.aids(e,c)end
if fE:find(' heal2 ',1,true)then
for B,g in ipairs{'arm','leg'}do if cz(g)==1 then e[#e+1]=Eo(c,g)end end
end
if fE:find(' sport ',1,true)or fE:find(' dance ',1,true)or fE:find(' drink ',1,true)then
e[#e+1]={'b',d(-8580),s.link('ring')}
end
if fE:find(' dance ',1,true)or fE:find(' show ',1,true)or fE:find(' drink ',1,true)or fE:find(' coffee ',1,true)or fE:find(' sport ',1,true)then
local c8=lJ()e[#e+1]={'b',c8 and'«'..G(ak:get('names')[c8.nm])..'»: '..A4(c8.f)or d(-8581),function()zZz.cm0=1;s.go('band')end}
end
if c.cap and fE:find(' office ',1,true)and not b.army then
local r=tI(J.natOf(c))e[#e+1]={'b',r and d(-8582)or d(-8583),function()
a.note(up(r and true or false))end,r and''or a.money(y.wage(c,tq[de().mil or 1]))..d(-825)}end
end
end
do
local a,ca,d,le,of,qa,s,y=Sim.coldEnv[5172]()
zOo[85]=function(c)
local Y=a.st.civ and a.st.civ.of
return Y and Y.c==c.id and a.st.hero.town==c.id and Y
end
zOo[86]=function(c,g,f)local aK=y.ownerOf(f)if aK==2 then return'hero'end
if of(c)and(aK==1 or g.id=='church')then return'gov'end
end
zOo[87]=function(c,j)return c.rz and c.rz[j]end
zOo[88]=function(e,c,j)local g,f=y.at(c,j)if not g then return end
if y.condOf(f)==0 then
if y.ownerOf(f)==2 or of(c)and y.ownerOf(f)==1 then
e[#e+1]={'b',a.F(d(-12681),a.money(qa(c,g))),function()s.go('hall_raze',{t=c.id,i=j})end}end
end
if y.condOf(f)==0 or y.stageOf(f)==1 then return end
if g.cap==0 and a.House and a.House.drawn(g)then
e[#e+1]={'b',g.open and d(-12682)or d(-12683),function()s.go('house',{t=c.id,i=j})end}end
if ca.razing(c,j)then e[#e+1]={'s',a.F(d(-12639),c.rz[j][1])}
elseif le(c,g,f)then
local aO={'g',{d(-1779),function()s.go('repair',{t=c.id,i=j})end}}if ca.canRaze(c,g,f,j)then aO[3]={d(-1781),function()s.go('hall_raze',{t=c.id,i=j})end}end
e[#e+1]=aO
end
end
end
do
local Ag,a,bT,d,wd,y=Sim.coldEnv[5173]()
zOo[89]=function(c,j)local F={}local A,k,Ce=Ag(j),bT(c,j),wd(c)local AW=a.Civic.wardInfo(c,y.wardOf(j)).prestige
if AW>=7 then F[#F+1]=d(-12685)elseif AW<=3 then F[#F+1]=d(-12686)end
if A>=8 then F[#F+1]=d(-12687)elseif A<0 then F[#F+1]=d(-12688)end
if k>=6 then F[#F+1]=d(-12689)elseif k<=-6 then F[#F+1]=d(-12690)end
if Ce>=8 then F[#F+1]=d(-12691)elseif Ce<=-8 then F[#F+1]=d(-12692)end
return F
end
end
do
local a,d,d_,ve,y=Sim.coldEnv[5177]()
zOo[90]=function(c,j)local l=a.st.self
if l and l.t==c.id and l.i==j then
if y.ownerOf(c.plots[j])~=2 or y.stageOf(c.plots[j])~=1 then a.st.self=nil;return end
return l
end
end
zOo[91]=function(e,c,j)local l=ve(c,j)if not l then return end
local q,b=a.st,a.st.hero
local dD=b.town~=c.id and d(-12797)or q.min+210>a.DAY and d(-12648)
or b.job and l.day==q.day and d(-12798)or b.energy<25 and d(-467)or nil
e[#e+1]={'b',d(-12799),function()d_(c,j)end,d(-12800),dD}
e[#e+1]={'s',a.F(d(-12801),l.left)}end
end
Sim.ov=zOo error('',0)
