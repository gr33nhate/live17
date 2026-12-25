local zOo={}
do
local Ce,I,U,a,d,gN,o8,ui=Sim.coldEnv[5178]()
zOo[1]=function(a7,i2)local b=a.st.hero
local i=b.arc
if not i or a7.id~=i.id or a7.stage~=i.stage then return d(-13005)end
if i2==3 or not Ce(i)then gN(b,i,4);return d(-13006)end
local u=I.list:get(i.id)local o=o8(a7,i2)local n,a9,a4=U.roll(o,'chapter'..i.id..'_'..i.stage..'_'..i2)U.learn(o.sk,2)
i.score=i.score+(n>=0 and 1 or-1)i.route=i2
if n<=0 then a.Mind.change(b,n==0 and 3 or 6)end
local dN=U.say(n,a9,a4)if i.stage<3 then
i.stage,i.due=i.stage+1,a.st.day+(i2==1 and 14 or 21)return dN..'\n'..a.F(d(-13007),i.due-a.st.day)
end
local k=i.score>=3 and 1 or i.score>=1 and 2 or 3
local bs=a.T(u[11+k])..ui(i,u,k)gN(b,i,k)a.Press.note('life',{'{1}. {2}','{1}. {2}'},0,u[5],u[11+k])return bs..'\n'..dN
end
zOo[2]=function(i)return a.T(I.list:get(i.id)[5])..' · '..i.stage..'/3'end
zOo[3]=function(i)local av=a.T(I.list:get(i.id)[4+i.stage*2])if i.stage>1 then av=av..' '..(i.score>0 and d(-13009)or i.score<0 and d(-13010)or d(-13011))end
return av
end
end
do
local a,nG=Sim.coldEnv[5182]()
zOo[4]=function(q,K,uR,fb)local O=q[K]or{}q[K]=O
if#O>=fb then table.remove(O,1)end
O[#O+1]=uR
end
zOo[5]=function(b,g,k)nG(b,'acts',{day=a.st.day,town=b.town,k=g,n=k},12)end
end
do
local I,V,a,aK=Sim.coldEnv[5184]()
zOo[6]=function(f)if not f.rs then f.rs={tr=(f.rel or 10)//2,rp=20,fe=0,gr=0,rs=0}end
return f.rs
end
zOo[7]=function(f,Q,r)local u=aK[Q]f.mem=f.mem or{}local A={k=Q,d=a.st.day,w=r or(u and u[2])or 50}if#f.mem>=5 then
local cX=1
for j,h in ipairs(f.mem)do if h.w<f.mem[cX].w then cX=j end end
table.remove(f.mem,cX)end
f.mem[#f.mem+1]=A
local x=I.feel(f)for g,k in pairs(u and u[3]or{})do x[g]=V((x[g]or 0)+k,0,100)end
return A
end
end
do
local E,FB,FV,G1,a,aV,bb,bp,d,kG,zZz=Sim.coldEnv[5187]()
zOo[8]=function(i)if not zZz.h20 then zZz.h20={};for j=1,kG.LIST.n do zZz.h20[kG.LIST:get(j)[1]]=j end end
local j=i and zZz.h20[i.k]return j and kG.LIST:get(j)end
zOo[9]=function(h,Y,bD)if not h then return''end
local b,c=a.st.hero,E.town()local eN=Y and h.mark or h.bmark or h.mark
if eN then aV.mark(eN)end
local fs=Y and h.sec and not h.secw and h.sec
if not Y and h.sec and not h.bsec then fs=nil end
if fs and a.Secret then a.Secret.add(fs,c.id)end
local n=Y and h.rep or not Y and h.brep
if n then for j=1,#n,2 do a.Rep.add(n[j],n[j+1])end end
if Y and h.cnt then bp.cnt(h.cnt)end
local aA,kl=Y and h.who or not Y and h.bwho,Y and h.mem or not Y and h.bmem
if aA and kl and a.Memory then
local f=bD or a.Memory.meet(c,aA=='child'and 7+a.rnd(8)or 18+a.rnd(35))
if f then
a.Memory.remember(f,kl)if h.move then for z,p in ipairs(a.st.towns)do if z~=c.id and a.W.natOf(p)==a.W.natOf(c)then f.town,f.work,f.home=z,0,0;break end end end
if Y and h.prom and a.Secret then a.Secret.promise(f,h.prom[1],h.prom[2],h.prom[3])end
if(Y and h.sec and h.secw or not Y and h.bsec)and a.Secret then a.Secret.add(Y and h.sec or h.bsec,c.id,f)end
if not(kl=='betray'or kl=='wronged'or kl=='witness')then f.rel=a.clamp(f.rel+20,0,100)end
return'\n'..a.F(d(-13437),a.People.name(f),f.f and'а'or'')end
end
return''end
zOo[10]=function(i)local u=bb(i)if not u then return end
local F={}for j,D in ipairs(u[6])do
local o,h=D[2]~=0 and D[2]or nil,D[7]or{}local am
if h.prom and#(a.st.hero.prom or{})>=6 then am=d(-13438)end
if h.job and FV()~=h.job then am=d(-13439)end
F[j]={function()local L=a.T(D[1])return o and L..' · '..bp.word((bp.odds(o)))or L
end,function(Jg)local cS,k,a4=1,nil,nil
if o then cS,k,a4=bp.roll(o,'rpg'..i.k..j)end
local Y=cS>=0
local ar,av=Y and D[3]or D[5]or D[3],Y and D[4]or D[6]or D[4]
local x={}for g,w in pairs(ar or{})do x[g]=w end
if cS==2 then x.fame=(x.fame or 0)+3;x.mood=(x.mood or 0)+5
elseif cS==0 then x.health=(x.health or 0)-4;x.energy=(x.energy or 0)-8
elseif cS==-2 then x.health=(x.health or 0)-6 end
local bD
if Y and h.prom then
if#(a.st.hero.prom or{})>=6 then return d(-13440)end
bD=a.Memory.meet(E.town(),18+a.rnd(35))if not bD then return d(-13441)end
end
local He=aV.apply(x,{why='ill'})local l=a.T(av)..FB(h,Y,bD)local r=aV.words(He)
if r~=''then l=l..'\n'..r end
if o then l=l..'\n'..bp.say(cS,k,a4)end
a.news({'{1}.','{1}.'},a.st.hero.town,u[4])return l
end,can=am and function()return am end or nil}end
return F
end
zOo[11]=function(i)local u=bb(i);return u and a.T(u[4])or''end
zOo[12]=function(i)local u=bb(i);return u and a.T(u[5])or''end
zOo[13]=function(B,g)if g~='o'then return end
local p=a.st.scenes
return G1(p and p[1]and p[1].a)end
zOo[39]=function()local q=a.st
q.rpg=q.rpg or{next=q.day+20,seen={}}local O,oO,N,dV={},{},0,a.gap(2688)
for j=1,kG.LIST.n do
local u=kG.LIST:get(j)local Z=q.rpg.seen[u[1]]if not(Z and q.day-Z<dV)and aV.match(u[2])then
local r=aV.weight(u[3])if r>0 then O[#O+1]=u[1];oO[#oO+1]=r;N=N+r end
end
end
if N<=0 then return end
local n=a.rnd(N)for j,r in ipairs(oO)do n=n-r;if n<=0 then return O[j]end end
end
zOo[57]=function()local e={{'h',d(-13452)},{'t',d(-13458)}}
local dB
for B,l in ipairs(bp.SK)do
local w=bp.sk(l[1])if w>0 then dB=true;e[#e+1]={'bar',a.T(l[2]),w};e[#e+1]={'s',bp.level(w)}end
end
if not dB then e[#e+1]={'s',d(-13459)}end
return e
end
end
do
local a,m0=Sim.coldEnv[5189]()
zOo[14]=function(f)return f and{uid=a.Memory.id(f),f=f.f and true or false,n=f.n or 1,s=f.s or 1}end
zOo[15]=function(g,aH,Jb,Hl)local b=a.st.hero
b.sec=b.sec or{}if#b.sec>=8 then table.remove(b.sec,1)end
table.insert(b.sec,{k=g,d=a.st.day,t=aH,w=m0(Jb),pub=Hl or nil})
end
end
do
local B6,I,Ii,U,a,aZ,bD,cG,d,dE,e6,fH,gy,iM,o8,t7,vH=Sim.coldEnv[5194]()
zOo[16]=function(i)if i.uid then return a.Secret.find(i)end
end
zOo[17]=function(i)local g=i.kid and a.st.fam and a.st.fam.kids[i.kid]
if g and g.b==i.born then return g end
end
zOo[18]=function(z)if I.category(z)==7 then return a.px(500+(z%4)*150)end
return 0
end
zOo[19]=function(i,u)local t=I.category(i.id)local fs,g=u[1],e6(i)return{s={Ii[fs],t==2 and 10 or 6},sk=fs,p=bD(i)or(g and{rel=g.bond}),history=u[2]=='dirty'and'crook'or t7[t],g=a.Rep.NAME[u[2]]and u[2]or nil,dom=fs=='med'and'med'or t==2 and'work'or t==5 and'danger'or'social',d=(t==7 and 12 or t==5 and 8 or 0)-a.Pulse.edge(t),
body=(fs=='build'or fs=='eng'or fs=='fight')and'arms'or nil}end
zOo[20]=function(i)local b=a.st.hero
if b.cash<fH(i.id)then return d(-15772)end
if b.town~=i.town or not gy(i.id,b,i)then return d(-13569)end
if b.energy<6 then return d(-15773)end
end
zOo[21]=function(i,k)local f,g=bD(i),e6(i)if f then f.rel=a.clamp(f.rel+k,0,100)elseif g then g.bond=a.clamp(g.bond+k,0,100)end
return(f or g)and d(-15774)..k or nil
end
zOo[22]=function(i,K,t9)local b=a.st.hero
local ar={}local d0=t9 and 2 or 1
local aX
if a.Rep.NAME[K]then
local aG=a.Rep.get(K)a.Rep.add(K,3*d0,true)aX={a.Rep.NAME[K],' +'..(a.Rep.get(K)-aG)}elseif K=='earn'then ar.cash=a.px((I.category(i.id)==7 and 650 or 60)*d0);ar.from='biz'
elseif K=='dirty'then
ar.cash=a.px(200);ar.mark='crook'a.Secret.add('deal',i.town)a.Rep.add('crime',3,true)aX=d(-15775)elseif K=='risk'then a.Rep.add('police',-8,true);ar.stress=6;aX={a.Rep.NAME.police,' -8'}elseif K=='shame'then ar.fame=-6
elseif K=='debt'then ar.cash=-a.px(120);ar.stress=3
elseif K=='meal'then ar.stock=2*d0
elseif K=='skill'then ar.skill=d0
elseif K=='repair'then ar.cond=1;ar.clean=5
elseif K=='joy'then ar.mood=6*d0
elseif K=='health'then ar.health=3*d0
elseif K=='rest'then ar.stress=-4*d0;ar.energy=5
elseif K=='clean'then ar.clean=12*d0
elseif K=='rec'then ar.rec=true
elseif K=='fame'then ar.fame=2*d0
elseif K=='bond'then vH(i,5*d0);ar.mood=4;aX={{'3sW','3sW'},' +'..5*d0}else error('incident effect '..K)end
if t9 and K=='repair'and(not b.home or b.home.town~=i.town)then ar.cond=nil end
local a4=a.Self.apply(ar,{unit=1,town=a.st.towns[i.town]})if aX then a4[#a4+1]=aX end
if t9 then return a4 end
if#a4==0 then return d(-15777)end
return a.Self.words(a4)end
zOo[23]=function(i)local am=B6(i)if am then return am end
local u,b=I.deck:get(i.id),a.st.hero
local w=dE(b)local k=fH(i.id)local fc=o8(i,u)if k>0 then a.pay('hero',{i.town,'biz'},k,'scene')end
local n,a9,a4=U.roll(fc,'incident'..i.id)aZ.fx({energy=-6})local fL
if n<0 then
fL=a.Self.words(a.Self.apply({stress=n==-2 and 5 or 2}))
if u[2]=='dirty'then
a.Rep.add('police',-5,true);a.Self.mark('crook')fL=fL..d(-15778)end
else
fL=cG(i,u[2])local cb=u[2]~='bond'and vH(i,2)if cb then fL=fL..' · '..cb end
local f=bD(i)local c9=f and a.Memory.last(f)
if f and i.uid and(not c9 or c9.k~='assisted')then a.Memory.remember(f,'assisted')end
if n==0 then a.Mind.change(b,3);fL=fL..d(-15779)elseif n==2 then U.learn(u[1],2,'teacher')end
if u[5]then
w.wait[#w.wait+1]={id=i.id,town=i.town,uid=i.uid,kid=i.kid,born=i.born,due=a.st.day+7*u[5]}
fL=fL..'\n'..a.F(d(-15780),u[5])end
end
return a.T(I.out:get(i.id)[n<0 and 2 or 1])..'\n'..fL..'\n'..U.say(n,a9,a4)end
zOo[24]=function(i)return a.T(I.out:get(i.id)[4])..'\n'..iM(i)end
zOo[25]=function(i)local u=I.deck:get(i.id)local g=e6(i)return(g and a.Family.kidName(g)..' · 'or'')..a.T(u[3])..'\n'..a.T(U.SK[U.SKBY[u[1]]][2])..' · '..U.word(U.odds(o8(i,u)))end
zOo[26]=function(i)local c3=fH(i.id)return a.T(I.deck:get(i.id)[4])..d(-15782)..(c3>0 and' · '..a.money(c3)or'')
end
zOo[27]=function(i)if i.town~=a.st.hero.town or not gy(i.id,a.st.hero,i)then return d(-15783)end
end
end
do
local W,a,d,dq,jz,s=Sim.coldEnv[5195]()
zOo[28]=function(j)local c=a.Self.trail
local b=a.st.hero
return a.clamp(j==1 and c('honest')or j==2 and c('diligent')+math.min(3,b.skill//20)-c('modest')or j==3 and c('kind')+c('generous')
or j==4 and c('brave')-c('careful')or j==5 and c('diligent')+c('careful')or c('vain')+c('loyal'),-6,6)end
zOo[55]=function()local b=a.st.hero
local e={{'h',d(-13030)}}if b.lastActs then
e[#e+1]={'s',d(-15826)}for B,z in ipairs(b.lastActs)do e[#e+1]=s.action(z)end
end
e[#e+1]={'t',d(-15827)}
for z in dq:gmatch('%S+')do
local j=jz(b.favs,z)e[#e+1]={'b',(j and'- 'or'+ ')..a.T(W.by[z].name),function()local O=b.favs or{}if j then table.remove(O,j)elseif#O<2 then O[#O+1]=z end
b.favs=O
end,nil,not j and b.favs and#b.favs>=2 and d(-15828)or nil}
end
return e
end
end
do
local E,a,aa,ab,bZ,ch,d,s,z5=Sim.coldEnv[5186]()
zOo[29]=function()local f=ab.get()local e={{'h',d(-13243)}}
for j=1,8,2 do
local t={'g'}for C=j,j+1 do
t[#t+1]={aa(C),function()f.mode=C;s.page=1 end,f.mode==C}end
e[#e+1]=t
end
e[#e+1]={'g',{aa(9),function()f.mode=9 end,f.mode==9},{d(-13286),s.link('leisure')}}e[#e+1]={'note',a.T(z5[f.mode][2])}
if f.mode==8 then
for j=1,7 do
e[#e+1]={'b',a.T(ch[j]),function()local w=f.days[j]or 1;f.days[j]=w==7 and 9 or w==9 and 1 or w+1 end,aa(f.days[j]or 1)}end
end
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
zOo[38]=function(b)
local f=ab.get()if b.defaulted then b.defaulted=nil;return d(-13256)end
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
if(f.job or f.mode==2 or bZ(f)==2)and(f.search or-1)<=a.st.day then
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
local G5,I,a,ab,d,s,v_=Sim.coldEnv[5188]()
zOo[30]=function(b)return b.pupil and a.Secret.find({uid=b.pupil})end
zOo[31]=function(e,b)local mO=b.mentor and a.Secret.find({uid=b.mentor})if mO then e[#e+1]={'b',ab.name(mO),function()s.go('person',mO)end,d(-335)}end
if mO and mO.trade then e[#e+1]={'s',I.what(mO)}end
for B,f in ipairs(b.pp)do
if f.trade and f~=mO then
e[#e+1]={'b',ab.name(f),function()s.go('person',f)end,d(-16478)}e[#e+1]={'s',I.what(f)}end
end
local p=v_(b)if p then
e[#e+1]={'b',ab.name(p),function()s.go('person',p)end,d(-4600)..' · '..p.course.n..'/5'}
e[#e+1]={'b',d(-13485),function()s.ask(d(-13486),ab.name(p),d(-13487),function()if v_(b)==p then p.course=nil;b.pupil=nil;a.Memory.remember(p,'refuse')end
end)end}end
for B,f in ipairs(b.pp)do
if f.grad then e[#e+1]={'b',ab.name(f),function()s.go('person',f)end,f.grad.result and a.T(G5[f.grad.result])or d(-13488)}end
end
end
zOo[32]=function()local e={{'h',d(-12852)},
{'t',d(-13489)}}
I.rows(e,a.st.hero)return e
end
end
do
local E,G,aC,aK,ah,ai,d,dr,kI,s=Sim.coldEnv[5153]()
zOo[33]=function(aX,aa,cJ)return{'b',aX,function()s.go(aa,cJ)end}end
zOo[34]=function()local k=0
for B in pairs(aC.temper().have)do k=k+1 end
local e={{'h',d(-4797)},{'s',E.name()},dr(ah(d(-4798),k),'temper'),dr(d(-457),'body'),dr(d(-4799),'care'),dr(d(-4715),'crafts'),dr(d(-4707),'habits')}
for B,u in ipairs(s.selfMore)do if not u[3]or u[3]()then e[#e+1]=dr(G(u[1]),u[2])end end
return e
end
zOo[37]=function(l)local k,L=0,{}for B in pairs(l.have)do k=k+1 end
if k>=5 then return end
for B,g in ipairs(kI)do
local v=aK:get(g)local b8=l.c[v.need[1]]or 0
if not l.have[g]and not l.no[g]and b8>=v.need[2]and not(v.op and l.have[v.op]and b8*10<(l.c[aK:get(v.op).need[1]]or 0)*13)then L[#L+1]=g end
end
return L[1]and L[ai(#L)]end
end
do
local bw,g8,i6,jh,lv,y=Sim.coldEnv[5124]()
zOo[35]=function(c,Q)
for j=1,#c.plots do
local f=c.plots[j]if f&63==Q and i6(f)==lv and jh(f)>=2 and y.ownerOf(f)~=2 then
c.plots[j]=bw(Q,g8,0,y.ownerOf(f),jh(f)+1)y.touch(c)return j
end
end
end
zOo[66]=function(c,j)local g=y.at(c,j)local B,u,C=y.labour(c)return C>0 and g.jobs*u//C or 0
end
end
do
local S,a,aQ,qE=Sim.coldEnv[5149]()
zOo[36]=function(v)local b,q=S(),a.st
local k=#b.pp
if k==0 then return end
local e8
for j=1,k do
local f=b.pp[(q.day+j)%k+1]
if f.town==b.town and not f.kin then
local z
local l=f.vs or 0
if f.vq then
if q.day-f.vq>=21 then z='v_peace'end
elseif l==0 and f.rel>=30 then
if not f.vi then
local g=a.hash(q.seed,f.n or 1,f.s or 1,707)%qE
for C=0,qE-1 do if v.u>>(g+C)%qE&1==0 then g=(g+C)%qE;break end end
f.vi=g+1
end
z='v'..f.vi..'a'elseif l==1 and f.rel>=60 then z='v'..f.vi..'b'elseif l>=1 and f.rel>=45 then
e8=e8 or a.rnd(60)if e8==1 then z,e8='v_quarrel',2 end
end
if z and aQ(z,{f=f.f,n=f.n,s=f.s,name=f.name},v)then
if z=='v_peace'then f.vq=nil
elseif z~='v_quarrel'then f.vs=l+1;v.u=v.u|1<<f.vi-1 end
v.v=q.day+(q.detail==1 and 56 or q.detail==3 and 14 or 28)+a.rnd(14)return true
end
end
end
end
end
do
local H3,U,a,aZ,d,fu,s=Sim.coldEnv[5173]()
zOo[40]=function(b)return b.home and b.home.town==b.town and a.Town.isOpen(aZ.town(),b.home.plot)end
zOo[41]=function()local b=a.st.hero
local e={{'h',d(-12739)},{'s',d(-12740)}}
if not H3(b)then e[#e+1]={'note',d(-12741)}end
local dB=false
for k=48,55 do
local fs=fu(k)if b.books and b.books[k]then
dB=true
e[#e+1]=s.action('studybook',nil,k,a.Things.name(k),a.T(U.SK[U.SKBY[fs]][2])..' · '..(b.reading and b.reading[k]or 0))
elseif a.Things.has(k)then
dB=true;e[#e+1]=s.action('shelve',nil,k,a.Things.name(k),d(-12730))end
end
if not dB then e[#e+1]={'t',d(-12742)}end
e[#e+1]={'b',d(-4329),s.link('shop')}
return e
end
end
do
local E,H4,HS,IT,P,V,a,aU,b3,bm,c3,c8,cA,cD,cx,d,dd,eR,eo,fY,fd,fi,gT,gj,h1,h4,hR,ia,iq,j2,jF,jo,kC,kY,li,o5,p3,s,sa,wM,y,zU,zZz=Sim.coldEnv[5152]()
zOo[42]=function(c,z,ah,dD)local v,fk,bt,aO,as,B,B,B,B,a6=ia(z)local m=a.year()if m<aO or m>as then return 0 end
if v==1 then if not ah.food then return 0 end elseif v==5 then if not ah.med then return 0 end elseif not ah.goods then return 0 end
if z<18 then return ah.cls>=fk and 3+(c.id+z)%6 or 0 end
local bh=a6:match('h(%d)')if bh then return c.id%10==tonumber(bh)and 4 or 0 end
if zU(c,z,ah)then return 6+c.id%4 end
if ah.cls<fk or ah.cls==1 and v==4 then return 0 end
local eH=bt-(ah.cls==1 and 22 or ah.cls==2 and 6 or 0)if a6:find('S',1,true)then eH=eH+(ah.z==3 and 45 or ah.z==1 and-22 or 0)end
if a6:find('Z',1,true)and ah.z~=3 then eH=eH-40 end
if a6:find('E',1,true)then eH=eH+(ah.sea and 45 or-35)end
if a6:find('W',1,true)then local A=a.month();eH=eH+(A>=4 and A<=9 and 25 or-35)end
if(a.hash(c.id*97+z*13,5)%100+a.hash(c.id*89+z*7,dD)%100)//2>=eH then return 0 end
return 2+a.hash(c.id+z,dD+9)%4+(ah.cls>=3 and 2 or 0)end
zOo[43]=function(c,z)local ah=kY(c)local B,B,B,B,B,f,B,B,B,a6=ia(z)local A=100
if z>=18 then
local bh=a6:match('h(%d)')if bh then A=c.id%10==tonumber(bh)and 80 or 145
else
local ic=zU(c,z,ah)A=ic and 65 or 85+a.hash(c.id*53+z,8)%31
if ah.cls==1 and not ic then A=A*112//100 end
if a6:find('S',1,true)then A=A*(ah.z==3 and 60 or ah.z==1 and 160 or 100)//100 end
end
end
return P(1,a.px(f*A//100*ah.pay//100)),f
end
zOo[44]=function(c,z)
local f=c3(c,z)local B,B,B,B,B,B,B,B,gA,a6=ia(z)if z<18 then return P(1,f*55//100)end
if a6:find('h%d')then return P(1,f*8//10)end
if z==68 then return f*3//4 end
local r=c8().w[z]return P(1,f*(gA>0 and r and V(r*100//gA,20,100)or 100)//200)
end
zOo[45]=function()local b=a.st.hero
if b.jail or b.army or b.dead then return d(-4266)end
if a.st.min>=720 then return a.F(d(-465),a.clock(720))end
end
zOo[46]=function(c)local t,F,ah=c8(),{},kY(c)if y.count(c,'market')==0 then return F end
local dD,m=gT(),a.year()for g=1,ah.cls+1 do
local z=18+a.hash(c.id*41+g*17,dD+3)%(eR-17)
for B=18,eR do
local B,B,B,aO,as,f,B,B,gA,a6=ia(z)if a6:sub(1,1)=='k'and gA>=30 and not a6:find('h%d')and f>=200 and m>=aO and m<=as+25 then break end
z=z>=eR and 18 or z+1
end
local j3=t.used[c.id*100+z]for B,D in ipairs(F)do j3=j3 or D==z end
if not j3 then F[#F+1]=z end
end
return F
end
zOo[47]=function(c,z,m,fP)local u=kC:get(z)local a1,aL=c3(c,z)local B,B,B,B,B,B,fW,L,gA,a6=ia(z)local sg,ci=bm(c,z),cx(z)local bC,bS=a6:sub(1,1)=='n',a6:find('b%d')hR(m,88)s.bold(16,m+5,a.T(u[1]),20)p3(m+7,j2(fW)..d(-4315)..j2(L)..d(-4316)..(z>=18 and(a1*5<=aL*4 and d(-4317)or a1*4>=aL*5 and d(-4318))or''),16)
if u[2]then jF(16,m+(s.big()and 23 or 27),a.T(u[2]),446)end
local r=ci and gA>0 and c8().w[z]s.text(16,m+58,(sg>0 and sg..d(-4319)or'')..(r and d(-4320)..r or ci and(h1(z)and d(-4321)or d(-4322))or''),16)
if ci and(bC or z==2)then s.btn(138,m+44,100,40,d(-4323),function()cA(iq(z))end)elseif sg>0 and not bS and not bC and z>1 and not fP and jo(c)then s.btn(138,m+44,100,40,d(-4324),function()cA(o5(c,z,true))end)end
if fP then return end
if ci and not bS then s.btn(241,m+44,114,40,d(-4325)..a.money(sa(c,z)),function()cA(HS(c,z))end)end
if sg>0 then s.btn(358,m+44,112,40,d(-4326)..a.money(a1),function()cA(o5(c,z))end,true)end
end
zOo[48]=function()local c=E.town()local ah,t=kY(c),c8()local O,k={},{0,0,0,0,0,0,0,0}for z=1,eR do
if bm(c,z)>0 or cx(z)then
local v=h4[z]:byte(1)-48
k[v]=k[v]+1
if v==zZz.nR0 then O[#O+1]=z end
end
end
local hV=dd(c)k[8]=#hV
if zZz.nR0==8 then O=hV end
local fW,L=fY()local eN,lX=fd()local fP=cD()local e={{'h',ah.goods and d(-4329)or d(-4330)},
{'s',d(-4331)..j2(fW)..'/'..j2(eN)..d(-4332)..j2(L)..'/'..j2(lX)..d(-4333)..a.money(c.biz)},{'img',94,function(B,B,m)for g=1,8 do s.btn(8+(g-1)%4*117,m+(g-1)//4*45,113,41,a.T(wM[g])..' '..k[g],function()zZz.nR0=g;s.page=1 end,nil,g==zZz.nR0)end
end}}if fP then e[#e+1]={'s',fP}end
if#O==0 then
e[#e+1]={'t',d(-4334)}
end
for B,z in ipairs(O)do
e[#e+1]={'img',93,function(B,B,m)if zZz.nR0==8 then IT(c,z,m,fP)else H4(c,z,m,fP)end end}end
return e
end
zOo[52]=function(c,z,gw)local b,t=a.st.hero,c8()local am=cD()if am then return am end
if bm(c,z)<=0 then return d(-4267)end
local f=c3(c,z)if b.cash<f then return d(-4268)end
local bS=h4[z]:match('b(%d)')if bS then
if tonumber(bS)<=t.bag then return d(-4269)end
elseif z==1 then
if b.stock>18 then return d(-471)end
elseif not gw then
if z==7 and aU(7)>0 then return d(-4270)end
am=gj(z)if am then return am end
end
local cR=not gw and li(z)and aU(z)==0
a.pay('hero',{c.id,'biz'},f,'goods')t.b[c.id*100+z]=(t.b[c.id*100+z]or 0)+1
if bS then t.bag=tonumber(bS)elseif z==1 then b.stock=b.stock+2
elseif gw then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;return d(-4271)else
local b7=aU(z)==0
b3(z)
local u=kC:get(z)if b7 and u.start then fi.fx(u.start,c)end
if cR and h1(z)then return a.T(u[1])..d(-4272)end
end
end
zOo[53]=function(c,z)local b,t=a.st.hero,c8()
local am=cD()if am then return am end
if not cx(z)or h4[z]:find('b%d')then return d(-4273)end
local aB=sa(c,z)if c.biz<aB then return d(-4274)end
if z==1 then b.stock=b.stock-2 else eo(z)end
a.pay({c.id,'biz'},'hero',aB,'goods')t.b[c.id*100+z]=(t.b[c.id*100+z]or 0)-1
end
zOo[54]=function(av)if av then a.note(av)end end
zOo[75]=function(e,c,j)local g=y.at(c,j)if not g or not y.isOpen(c,j)or c.id~=a.st.hero.town then return end
local fC=g.tags or''
local v=fC:find('goods',1,true)and 2 or fC:find('food',1,true)and 1 or(fC:find('medicine',1,true)or fC:find('heal1',1,true))and 5
if v then e[#e+1]={'b',a.T(wM[v])..d(-4377),function()zZz.nR0=v;s.go('shop')end}end
if g.id=='market'or g.id=='paper'then e[#e+1]={'b',d(-4348),s.link('cars')}end
if g.id=='workshop'and c8().cars[1]then e[#e+1]={'b',d(-4345),s.link('garage')}end
end
end
do
local a,aV,wA=Sim.coldEnv[5127]()
zOo[49]=function(O,Q)if not O or#O==0 then return nil end
local N,oO=0,{}for j,z in ipairs(O)do
local r=aV.weight(wA:get(Q and Q..'_'..z or tostring(z)))oO[j]=r;N=N+r
end
if N<=0 then return nil end
local n=a.rnd(N)for j,r in ipairs(oO)do n=n-r;if n<=0 then return O[j]end end
return O[#O]end
end
do
local E,R,a,ec=Sim.coldEnv[5148]()
zOo[50]=function(f,i)i=i or{};i.pf,i.pn,i.ps,i.nm=f.f and true or false,f.n or 1,f.s or 1,f.name and f.name[2]or nil;return i end
zOo[51]=function(f,A)
local b,ax=a.st.hero,{}local a5=E.age()local function ad(g,k,ap)if g~=A.palLast and(A.used[g]or 0)<(ap or 2)then for B=1,k do ax[#ax+1]=g end end end
ad('fish',2,3);ad('drink',1);ad('blood',1,1);ad('alibi',a5<50 and 2 or 1,1)if b.home and b.home.town==b.town then ad('home',1,1)end
local Al=false
for B,D in ipairs(A.owed)do if D.k==2 and ec(D)==f then Al=true end end
if not Al then ad('money',3)end
if not f.wed and a5>=22 and a5<50 then ad('wed',3,1)end
if b.cash>=60*R then ad('bet',2,1)end
if b.cash>=2000*R or a5>=35 then ad('word',1,3)end
return ax[1]and a.Self.choose(ax,'pal')end
end
do
local C3,a=Sim.coldEnv[5128]()
zOo[56]=function(w)return a.T(C3[w>=95 and 6 or w>=80 and 5 or w>=60 and 4 or w>=40 and 3 or w>=20 and 2 or 1])end
end
do
local E,ES,G,S,a,ab,ag,bC,d,gv,n5,pM,rW,s,sy,y=Sim.coldEnv[5165]()
zOo[58]=function(b)if b.name or not b.n then return b.name or{'02L','02L'}end
local i,e=ab.pairs({f=b.sex==2,n=b.n,s=b.s})return{i[1]..' '..e[1],i[2]..' '..e[2]}end
zOo[59]=function(l)return string.format('%02d.%02d.%d',l.day%28+1,l.day%336//28+1,l.y0+l.day//336)end
zOo[60]=function()local q,b=a.st,S()return{seed=q.seed,n=pM(b),c=y.pair(E.town()),cash=b.cash+b.bank,day=q.day,y0=q.y0}end
zOo[61]=function(i)return function()sy(i)end end
zOo[62]=function()local Ib=ag().slots
local b=a.st and a.st.hero
local cQ=b and not b.dead
local e={{'h',d(-10038)}}for j=0,5 do
local l=j==0 and cQ and rW()or Ib[j]local bT,t=l and G(l.n)..', '..ES(l),{'g'}e[#e+1]={'s',(j==0 and d(-10039)or d(-10040)..j)..': '..(l and bT..' · '..G(l.c)..' · '..a.money(l.cash)or d(-10041))}
if l and not(j==0 and cQ)then
t[2]={d(-10042),gv(d(-10043)..j..'?',d(-10044),d(-10042),sy,{0,j})}
end
if cQ and j>0 then
t[#t+1]={d(-10045),l and gv(d(-10046)..j..'?',bT..d(-10047),d(-10048),sy,{1,j})or bC({1,j})}end
if l and(j>0 or not cQ)then
t[#t+1]={d(-10049),gv(d(-10050),bT..d(-10051),d(-10049),sy,{2,j})}end
if t[2]then e[#e+1]=t end
end
return e
end
zOo[64]=function()return a.keepFile('simkeep.txt',a.dump(ag()))end
zOo[65]=function(i)local j,o,g=i[2],ctx.storage,ag()local x='sim'..j..'.txt'local aG=g.slots[j]local k5=aG and aG.alt
if i[1]==1 then
local mm=aG and not k5 or nil
if not(a.save()and a.writeFile(mm and x..'b'or x,a.saved()))then
a.note(d(-10034));return
end
local ro=rW()ro.alt=mm
g.slots[j]=ro
if not n5()then
g.slots[j]=aG
a.note(d(-10035));return
end
a.note(d(-10036)..j..'.')return
elseif i[1]==2 then
if j==0 then a.forget()else pcall(o.remove,o,x);pcall(o.remove,o,x..'b')end
g.slots[j]=nil
else
local Y,l=pcall(o.read,o,k5 and x..'b'or x)if not(j>0 and Y and a.restore(l)or j==0 and a.load())then
a.note(d(-10037))
return
end
g.slots[0]=rW()s.home(S().dead and'dead'or'hero')end
if not n5()then a.note(d(-10035))end
end
end
do
local a=Sim.coldEnv[5151]()
zOo[63]=function(aa,fy)if not(ctx and ctx.storage)then return false end
local B,k,x=a.readFile(aa)local Y=a.writeFile(x==aa..'b'and aa or aa..'b','S2'..fy..'\n#'..((k or 0)+1))
if not Y and a.Log then a.Log.err('save',aa..' write failed')end
return Y
end
end
do
local Ah,Ax,CD,E,HM,W,a,ag,d,e5,s,t7,tZ,y=Sim.coldEnv[5141]()
zOo[67]=function(e,Q,ao,z,h,K)
if not a.Money then return end
local b=a.st.hero
local k=ao-a.Money.own(Q,ao)b.cash=b.cash+k
local am=W.can(W.by[z],nil,h)b.cash=b.cash-k
if not am then e[#e+1]=a.Money.creditRow(Q,ao,function()return W.run(W.by[z],nil,h)and true or false end,K)end
end
zOo[68]=function(f)local o=y.condOf(f);return a.F(d(-882),o,a.T(CD[o]))end
zOo[69]=function(c,j)local b=a.st.hero
local g,f=y.at(c,j)if not g and f~=0 then return d(-915),d(-916)end
if not g then return d(-917),a.F(d(-918),a.money(y.land(c)))end
local cn,bk=y.stageOf(f),y.condOf(f)if bk==0 then return d(-919)..a.lower(a.T(g.name)),d(-920)end
local l
if cn==1 and a.Hall and a.Hall.selfSite(c,j)then l=d(-921)elseif cn==1 then l=a.F(d(-922),y.numOf(f))elseif cn==2 then l=d(-923)..tZ(f)
elseif g.cap>0 then l=a.F(d(-924),y.numOf(f),g.cap)..tZ(f)else l=a.F(d(-925),y.staff(c,j),g.jobs)..tZ(f)end
local aU=y.ownerOf(f)if aU==2 then l=l..d(-926)elseif aU==1 then l=l..d(-927)end
if b.home and b.home.town==c.id and b.home.plot==j then l=l..d(-928)end
if b.job and b.job.town==c.id and b.job.plot==j then l=l..d(-929)end
return a.T(g.name),l
end
zOo[70]=function(e,c,j)local b=a.st.hero
local g,f=y.at(c,j)local gx=function()end
if not g or y.condOf(f)==0 or y.stageOf(f)==2 and y.ownerOf(f)~=2 then
do
local iR=ag.list[ag.by.hut]e[#e+1]={'b',d(-943),function()s.go('project',{t=c.id,at=j,home=true,who='hero'})end,
d(-837)..a.money(y.cost(c,iR)*45//100+(y.ownerOf(f)==2 and 0 or y.land(c))+(g and a.Hall.razeCost(c,g)or 0)),b.town~=c.id and d(-944)or nil}if g then e[#e+1]={'s',a.F(d(-945),a.money(a.Hall.razeCost(c,g)))}end
end
if not g and y.ownerOf(f)==2 then
local N=y.land(c)*4//5
e[#e+1]={'b',d(-946),function()s.go('biz_open',{at=j})end}e[#e+1]={'b',d(-947),function()s.ask(d(-948),a.money(N),d(-830),function()
if c.gov<N then return d(-949)end
a.pay({c.id,'gov'},'hero',N,'sale');c.plots[j]=0;y.touch(c);s.back()return a.F(d(-950),a.money(N))
end)end,a.money(N),b.town~=c.id and d(-944)or nil}end
return
end
local aU=y.ownerOf(f)local cQ=b.home and b.home.town==c.id and b.home.plot==j
if aU==2 then
e[#e+1]={'r',d(-951),cQ and d(-952)or a.money(y.yield(c,j))..d(-825)}
if not cQ then e[#e+1]=e5('sell',nil,j,nil,a.money(y.price(c,j)*4//5))end
if g.cap>0 and not cQ and y.isOpen(c,j)then e[#e+1]=e5('move_in',nil,j)end
elseif aU==0 and y.stageOf(f)~=1 then
e[#e+1]={'r',d(-953),a.money(y.price(c,j))}
local aP=a.Life and a.Life.why(c,j)if aP and#aP>0 then e[#e+1]={'s',a.F(d(-954),table.concat(aP,', '))}end
if g.cap>0 and y.isOpen(c,j)then
e[#e+1]=e5('rent',nil,j,d(-955),a.money(y.rentAt(c,j))..d(-825))
end
if g.cap>0 and g.cap<=8 and y.numOf(f)==0 and y.isOpen(c,j)then e[#e+1]=e5('buy_home',nil,j,d(-956),a.money(y.price(c,j)))Ah(e,'h',y.price(c,j),'buy_home',j,c.id*1000+j)else e[#e+1]=e5('buy',nil,j,nil,a.money(y.price(c,j)));Ah(e,'b',y.price(c,j),'buy',j,c.id*1000+j)end
end
end
zOo[71]=function(j)local q,b,c=a.st,a.st.hero,E.town()local aa,aE=Ax(c,j)local e={{'h',aa},{'t',a.Civic.ward(c,y.wardOf(j))..'. '..aE}}local g,f=y.at(c,j)if g and y.condOf(f)==0 then e[#e+1]={'note',HM(c,j,g)}end
local k=#e
if g and y.isOpen(c,j)then
for B,i in ipairs(W.list)do
if i.tag and W.place(i,j)==j and W.shown(i)then
if i.id=='put'or i.id=='take'then
e[#e+1]=s.moneyRow(i,j)elseif i.id=='letter'then e[#e+1]={'b',a.T(i.name),s.link('people')}elseif i.id=='build_home'then e[#e+1]={'b',a.T(i.name),s.link('home')}
else e[#e+1]=e5(i,j)end
end
end
if b.job and b.job.town==c.id and b.job.plot==j then e[#e+1]=e5('shift')end
for B,w in ipairs(E.vacancies(c))do
if w.plot==j then e[#e+1]=e5('apply',nil,w,d(-957)..a.Work.title(c,j,w.tier),a.money(a.Work.weekPay(b,{town=c.id,plot=j,tier=w.tier}))..d(-825))end
end
end
t7(e,c,j)for B,a0 in ipairs(s.spotMore)do a0(e,c,j)end
if#e==k then e[#e+1]={'s',d(-958)}end
e[#e+1]={'b',d(-959),function()s.openWard(y.wardOf(j),j)end}
return e
end
end
do
local d,iJ,jd,s,y=Sim.coldEnv[5146]()
zOo[72]=function(g)return jd:index(g.id)~=nil end
zOo[73]=function(e,c,j)
local g,f=y.at(c,j)if not g or g.cap==0 or y.condOf(f)==0 or y.stageOf(f)==1 then return end
if y.ownerOf(f)==2 then
e[#e+1]={'b',d(-1745),function()iJ(c,j);s.go('house',{t=c.id,i=j,own=true})end}
else
e[#e+1]={'b',d(-1746),function()s.go('house',{t=c.id,i=j})end}end
end
end
do
local c1,d,s,y=Sim.coldEnv[5147]()
zOo[74]=function(e,c,j)
if not y.isOpen(c,j)then return end
local fC=y.at(c,j).tags or''if fC:find('ads',1,true)or fC:find('mail',1,true)then
e[#e+1]={'b',d(-2270),function()c1.view=nil;s.go('press')end}end
end
end
do
local a,ab,bD,bg,d,dD,f4,iY,s,y=Sim.coldEnv[5155]()
zOo[76]=function(K,m2)local n=bg(a.st.seed,K,m2)return{f=n%5<2,n=n//5%12+1,s=n//60%16+1,age=30+n//960%41,tm=n//39360%4+1}
end
zOo[77]=function(c,j)local g,f=y.at(c,j)if not g or f>>16&3~=0 or f>>6&3==1 or f>>18&15==0 then return end
local K=c.id*1000+j
local p=bD(K,951)
p.key,p.d,p.i,p.t,p.k,p.ad=K,dD().o[K]or{},j,c,g,f4(c,j,f)return p
end
zOo[78]=function(e,c,j)local p=iY(c,j)if p then e[#e+1]={'b',d(-6174)..ab.name(p),function()s.go('owner',j)end,(p.d.a or p.ad)and d(-6175)or nil}end
local g=y.at(c,j)local l=g and y.isOpen(c,j)and g.tags or''if l:find('bank',1,true)then
e[#e+1]={'b',d(-6176),s.link('bank')}e[#e+1]={'b',d(-6177),s.link('stock')}
elseif l:find('ads',1,true)then e[#e+1]={'b',d(-6178),s.link('press_man')}end
end
end
do
local ac,cU,ci,d,s,y=Sim.coldEnv[5156]()
zOo[79]=function(e,c,j)if ci(c,j)and y.stageOf(c.plots[j])~=1 and ac(c.id*1000+j)then
e[#e+1]={'b',d(-6826),cU(s.go,'biz_one',c.id*1000+j)}
end
end
end
do
local Dk,S,d,s,y=Sim.coldEnv[5157]()
zOo[80]=function(e,c,j)local g,f=y.at(c,j)if not g then return end
if g.id=='townhall'and y.isOpen(c,j)then e[#e+1]={'b',d(-5759),s.link('hall')}end
if y.ownerOf(f)==1 and y.isOpen(c,j)and S().mayor~=c.id and y.has(c,'office')and not Dk[g.id]then
e[#e+1]={'b',d(-7426),function()s.go('tbuy',j)end}end
end
end
do
local G,M,P,R,S,a,cE,d,fS,s,s3,y=Sim.coldEnv[5158]()
zOo[81]=function(e,c,j)local g=y.at(c,j)if not g or g.id~='court'and g.id~='police'or not y.isOpen(c,j)then return end
local q,b=a.st,S()e[#e+1]={'b',d(-7990),s.link('law')}
if g.id~='court'then return end
e[#e+1]={'s',d(-8053)}e[#e+1]={'b',d(-8054),function()
local k=a.rnd(s3.n)local o=s3:get(k)q.min,b.energy,b.did.jury=q.min+180,P(0,b.energy-8),q.day//7
fS('judge',{id='jury',lv=1,n=k,q=4,q2=5},function(bG)local N=M(c.gov,8*R*P(bG,25)//100)a.pay({c.id,'gov'},'hero',N,'jury')
a.note(G(o[1])..': '..cE(G(o[5]))..' '..(bG>=50 and d(-8055)or d(-8056))..' +'..a.money(N))
end)end,'3'..d(-8057),b.jail and d(-7955)or b.traits and b.traits.record and d(-8058)or b.did.jury==q.day//7 and d(-8059)or q.min+180>a.DAY and d(-466)or nil}
end
end
do
local P,W,a,bj,c4,d,hr,mX,ns,ub,y=Sim.coldEnv[5159]()
zOo[82]=function(c,z)local K=ns[z]if not K then return end
local k,cv=hr(c,K),P(1,y.count(c,z))local m=k//cv
return a.T(c4:get('left')[m<=0 and 1 or m<=3 and 2 or m<=7 and 3 or m<=14 and 4 or 5])end
zOo[83]=function(c,j)local f=c.plots[j]return f and f>0 and y.stageOf(f)==2 and y.ownerOf(f)~=2
end
zOo[84]=function(e,c,j)local g=y.at(c,j)if ub(c,j)then
e[#e+1]={'s',bj.gone(c)and d(-8169)
or y.ownerOf(c.plots[j])==1 and d(-8170)or d(-8171)}
e[#e+1]=mX(W.by.ruin_look,j)e[#e+1]=mX(W.by.ruin_sleep,j)end
local bm=g and bj.left(c,g.id)if bm then e[#e+1]={'r',a.T(c4:get('res')[ns[g.id]][2]),bm}end
end
end
do
local AQ,D6,G,J,S,a,ak,cx,d,db,dh,lC,s,tF,tn,ul,y,zZz=Sim.coldEnv[5160]()
zOo[85]=function(e,c,j)if not y.isOpen(c,j)then return end
local fC=' '..(y.at(c,j).tags or'')..' 'local b=S()if fC:find(' heal1 ',1,true)or fC:find(' heal2 ',1,true)then dh.aids(e,c)end
if fC:find(' heal2 ',1,true)then
for B,g in ipairs{'arm','leg'}do if cx(g)==1 then e[#e+1]=D6(c,g)end end
end
if fC:find(' sport ',1,true)or fC:find(' dance ',1,true)or fC:find(' drink ',1,true)then
e[#e+1]={'b',d(-8580),s.link('ring')}
end
if fC:find(' dance ',1,true)or fC:find(' show ',1,true)or fC:find(' drink ',1,true)or fC:find(' coffee ',1,true)or fC:find(' sport ',1,true)then
local c6=lC()e[#e+1]={'b',c6 and'«'..G(ak:get('names')[c6.nm])..'»: '..AQ(c6.f)or d(-8581),function()zZz.cj0=1;s.go('band')end}
end
if c.cap and fC:find(' office ',1,true)and not b.army then
local r=tF(J.natOf(c))e[#e+1]={'b',r and d(-8582)or d(-8583),function()
a.note(ul(r and true or false))end,r and''or a.money(y.wage(c,tn[db().mil or 1]))..d(-825)}end
end
end
do
local a,b6,d,k7,oa,p1,s,y=Sim.coldEnv[5171]()
zOo[86]=function(c)
local X=a.st.civ and a.st.civ.of
return X and X.c==c.id and a.st.hero.town==c.id and X
end
zOo[87]=function(c,g,f)local aU=y.ownerOf(f)if aU==2 then return'hero'end
if oa(c)and(aU==1 or g.id=='church')then return'gov'end
end
zOo[88]=function(c,j)return c.rz and c.rz[j]end
zOo[89]=function(e,c,j)local g,f=y.at(c,j)if not g then return end
if y.condOf(f)==0 then
if y.ownerOf(f)==2 or oa(c)and y.ownerOf(f)==1 then
e[#e+1]={'b',a.F(d(-12681),a.money(p1(c,g))),function()s.go('hall_raze',{t=c.id,i=j})end}end
end
if y.condOf(f)==0 or y.stageOf(f)==1 then return end
if g.cap==0 and a.House and a.House.drawn(g)then
e[#e+1]={'b',g.open and d(-12682)or d(-12683),function()s.go('house',{t=c.id,i=j})end}end
if b6.razing(c,j)then e[#e+1]={'s',a.F(d(-12639),c.rz[j][1])}
elseif k7(c,g,f)then
local aN={'g',{d(-1779),function()s.go('repair',{t=c.id,i=j})end}}if b6.canRaze(c,g,f,j)then aN[3]={d(-1781),function()s.go('hall_raze',{t=c.id,i=j})end}end
e[#e+1]=aN
end
end
end
do
local a,cb,d,v8,y,z2=Sim.coldEnv[5172]()
zOo[90]=function(c,j)local F={}local A,k,BZ=z2(j),cb(c,j),v8(c)local AH=a.Civic.wardInfo(c,y.wardOf(j)).prestige
if AH>=7 then F[#F+1]=d(-12685)elseif AH<=3 then F[#F+1]=d(-12686)end
if A>=8 then F[#F+1]=d(-12687)elseif A<0 then F[#F+1]=d(-12688)end
if k>=6 then F[#F+1]=d(-12689)elseif k<=-6 then F[#F+1]=d(-12690)end
if BZ>=8 then F[#F+1]=d(-12691)elseif BZ<=-8 then F[#F+1]=d(-12692)end
return F
end
end
do
local a,d,dT,va,y=Sim.coldEnv[5176]()
zOo[91]=function(c,j)local l=a.st.self
if l and l.t==c.id and l.i==j then
if y.ownerOf(c.plots[j])~=2 or y.stageOf(c.plots[j])~=1 then a.st.self=nil;return end
return l
end
end
zOo[92]=function(e,c,j)local l=va(c,j)if not l then return end
local q,b=a.st,a.st.hero
local dy=b.town~=c.id and d(-12797)or q.min+210>a.DAY and d(-12648)
or b.job and l.day==q.day and d(-12798)or b.energy<25 and d(-467)or nil
e[#e+1]={'b',d(-12799),function()dT(c,j)end,d(-12800),dy}
e[#e+1]={'s',a.F(d(-12801),l.left)}end
end
Sim.ov=zOo error('',0)
