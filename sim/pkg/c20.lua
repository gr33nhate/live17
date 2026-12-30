local zOo={}
do
local E,F6,Gq,Hz,a,aV,be,bs,d,kR,zZz=Sim.coldEnv[5188]()
zOo[1]=function(i)if not zZz.h70 then zZz.h70={};for k=1,kR.LIST.n do zZz.h70[kR.LIST:get(k)[1]]=k end end
local k=i and zZz.h70[i.k]return k and kR.LIST:get(k)end
zOo[2]=function(h,W,bE)if not h then return''end
local b,c=a.st.hero,E.town()local eS=W and h.mark or h.bmark or h.mark
if eS then aV.mark(eS)end
local fu=W and h.sec and not h.secw and h.sec
if not W and h.sec and not h.bsec then fu=nil end
if fu and a.Secret then a.Secret.add(fu,c.id)end
local n=W and h.rep or not W and h.brep
if n then for k=1,#n,2 do a.Rep.add(n[k],n[k+1])end end
if W and h.cnt then bs.cnt(h.cnt)end
local aA,kw=W and h.who or not W and h.bwho,W and h.mem or not W and h.bmem
if aA and kw and a.Memory then
local dX=h.fem;if not W then dX=h.bfem end
local f=bE or a.Memory.meet(c,aA=='child'and 7+a.rnd(8)or 18+a.rnd(35),dX)if f then
a.Memory.remember(f,kw)if h.move then for z,p in ipairs(a.st.towns)do if z~=c.id and a.W.natOf(p)==a.W.natOf(c)then f.town,f.work,f.home=z,0,0;break end end end
if W and h.prom and a.Secret then a.Secret.promise(f,h.prom[1],h.prom[2],h.prom[3])end
if(W and h.sec and h.secw or not W and h.bsec)and a.Secret then a.Secret.add(W and h.sec or h.bsec,c.id,f)end
if not(kw=='betray'or kw=='wronged'or kw=='witness')then f.rel=a.clamp(f.rel+20,0,100)end
return'\n'..a.F(d(-13437),a.People.name(f),f.f and'а'or'')
end
end
return''end
zOo[3]=function(i)local u=be(i)if not u then return end
local F={}for k,D in ipairs(u[6])do
local o,h=D[2]~=0 and D[2]or nil,D[7]or{}local am
if h.prom and#(a.st.hero.prom or{})>=6 then am=d(-13438)end
if h.job and Gq()~=h.job then am=d(-13439)end
local eZ=h.pay and-D[3].cash*a.Story.RATE
if eZ and a.st.hero.cash<eZ then am=a.F(d(-4297),a.money(eZ))end
F[k]={function()local J=a.Story.sums(a.T(D[1]))
return o and J..' · '..bs.word((bs.odds(o)))or J
end,function(JR)local cU,j,a5=1,nil,nil
if o then cU,j,a5=bs.roll(o,'rpg'..i.k..k)end
local W=cU>=0
local ar,av=W and D[3]or D[5]or D[3],W and D[4]or D[6]or D[4]local x={}for g,w in pairs(ar or{})do x[g]=w end
if cU==2 then x.fame=(x.fame or 0)+3;x.mood=(x.mood or 0)+5
elseif cU==0 then x.health=(x.health or 0)-4;x.energy=(x.energy or 0)-8
elseif cU==-2 then x.health=(x.health or 0)-6 end
local bE
if W and h.prom then
if#(a.st.hero.prom or{})>=6 then return d(-13440)end
bE=a.Memory.meet(E.town(),18+a.rnd(35),h.fem)if not bE then return d(-13441)end
end
local HM=aV.apply(x,{why='ill'})local l=a.Story.sums(a.T(av))..F6(h,W,bE)
local r=aV.words(HM)if r~=''then l=l..'\n'..r end
if o then l=l..'\n'..bs.say(cU,j,a5)end
a.news({'{1}.','{1}.'},a.st.hero.town,u[4])return l
end,can=am and function()return am end or nil}end
return F
end
zOo[4]=function(i)local u=be(i);return u and a.T(u[4])or''end
zOo[5]=function(i)local u=be(i);return u and a.Story.sums(a.T(u[5]))or''end
zOo[6]=function(B,g)if g~='o'then return end
local p=a.st.scenes
return Hz(p and p[1]and p[1].a)end
zOo[32]=function()local q=a.st
q.rpg=q.rpg or{next=q.day+20,seen={}}local P,jX,O,d2={},{},0,a.gap(2688)
for k=1,kR.LIST.n do
local u=kR.LIST:get(k)local V=q.rpg.seen[u[1]]if not(V and q.day-V<d2)and aV.match(u[2])then
local r=aV.weight(u[3])if r>0 then P[#P+1]=u[1];jX[#jX+1]=r;O=O+r end
end
end
if O<=0 then return end
local n=a.rnd(O)for k,r in ipairs(jX)do n=n-r;if n<=0 then return P[k]end end
end
zOo[50]=function()local e={{'h',d(-13452)},{'t',d(-13458)}}
local c7
for B,l in ipairs(bs.SK)do
local w=bs.sk(l[1])if w>0 then c7=true;e[#e+1]={'bar',a.T(l[2]),w};e[#e+1]={'s',bs.level(w)}end
end
if not c7 then e[#e+1]={'s',d(-13459)}end
return e
end
end
do
local a,m7=Sim.coldEnv[5190]()
zOo[7]=function(f)return f and{uid=a.Memory.id(f),f=f.f and true or false,n=f.n or 1,s=f.s or 1}end
zOo[8]=function(g,aI,JL,HT)local b=a.st.hero
b.sec=b.sec or{}if#b.sec>=8 then table.remove(b.sec,1)end
table.insert(b.sec,{k=g,d=a.st.day,t=aI,w=m7(JL),pub=HT or nil})
end
end
do
local Cy,I,IR,U,a,aX,bE,cy,d,dI,eZ,fb,gy,iS,pj,uh,vR=Sim.coldEnv[5195]()
zOo[9]=function(i)if i.uid then return a.Secret.find(i)end
end
zOo[10]=function(i)local g=i.kid and a.st.fam and a.st.fam.kids[i.kid]
if g and g.b==i.born then return g end
end
zOo[11]=function(z)if I.category(z)==7 then return a.px(500+(z%4)*150)end
return 0
end
zOo[12]=function(i,u)local t=I.category(i.id)local fu,g=u[1],fb(i)return{s={IR[fu],t==2 and 10 or 6},sk=fu,p=bE(i)or(g and{rel=g.bond}),history=u[2]=='dirty'and'crook'or uh[t],g=a.Rep.NAME[u[2]]and u[2]or nil,dom=fu=='med'and'med'or t==2 and'work'or t==5 and'danger'or'social',d=(t==7 and 12 or t==5 and 8 or 0)-a.Pulse.edge(t),
body=(fu=='build'or fu=='eng'or fu=='fight')and'arms'or nil}end
zOo[13]=function(i)local b=a.st.hero
if b.cash<eZ(i.id)then return d(-15772)end
if b.town~=i.town or not gy(i.id,b,i)then return d(-13569)end
if b.energy<6 then return d(-15773)end
end
zOo[14]=function(i,j)local f,g=bE(i),fb(i)if f then f.rel=a.clamp(f.rel+j,0,100)elseif g then g.bond=a.clamp(g.bond+j,0,100)end
return(f or g)and d(-15774)..j or nil
end
zOo[15]=function(i,L,uj)local b=a.st.hero
local ar={}local d8=uj and 2 or 1
local aY
if a.Rep.NAME[L]then
local aH=a.Rep.get(L)a.Rep.add(L,3*d8,true)aY={a.Rep.NAME[L],' +'..(a.Rep.get(L)-aH)}elseif L=='earn'then ar.cash=a.px((I.category(i.id)==7 and 650 or 60)*d8);ar.from='biz'
elseif L=='dirty'then
ar.cash=a.px(200);ar.mark='crook'a.Secret.add('deal',i.town)a.Rep.add('crime',3,true)aY=d(-15775)elseif L=='risk'then a.Rep.add('police',-8,true);ar.stress=6;aY={a.Rep.NAME.police,' -8'}elseif L=='shame'then ar.fame=-6
elseif L=='debt'then ar.cash=-a.px(120);ar.stress=3
elseif L=='meal'then ar.stock=2*d8
elseif L=='skill'then ar.skill=d8
elseif L=='repair'then ar.cond=1;ar.clean=5
elseif L=='joy'then ar.mood=6*d8
elseif L=='health'then ar.health=3*d8
elseif L=='rest'then ar.stress=-4*d8;ar.energy=5
elseif L=='clean'then ar.clean=12*d8
elseif L=='rec'then ar.rec=true
elseif L=='fame'then ar.fame=2*d8
elseif L=='bond'then vR(i,5*d8);ar.mood=4;aY={{'3sW','3sW'},' +'..5*d8}else error('incident effect '..L)end
if uj and L=='repair'and(not b.home or b.home.town~=i.town)then ar.cond=nil end
local a5=a.Self.apply(ar,{unit=1,town=a.st.towns[i.town]})if aY then a5[#a5+1]=aY end
if uj then return a5 end
if#a5==0 then return d(-15777)end
return a.Self.words(a5)end
zOo[16]=function(i)local am=Cy(i)if am then return am end
local u,b=I.deck:get(i.id),a.st.hero
local w=dI(b)local j=eZ(i.id)local fg=pj(i,u)if j>0 then a.pay('hero',{i.town,'biz'},j,'scene')end
local n,bc,a5=U.roll(fg,'incident'..i.id)aX.fx({energy=-6})local fM
if n<0 then
fM=a.Self.words(a.Self.apply({stress=n==-2 and 5 or 2}))
if u[2]=='dirty'then
a.Rep.add('police',-5,true);a.Self.mark('crook')fM=fM..d(-15778)end
else
fM=cy(i,u[2])local bU=u[2]~='bond'and vR(i,2)if bU then fM=fM..' · '..bU end
local f=bE(i)local db=f and a.Memory.last(f)
if f and i.uid and(not db or db.k~='assisted')then a.Memory.remember(f,'assisted')end
if n==0 then a.Mind.change(b,3);fM=fM..d(-15779)elseif n==2 then U.learn(u[1],2,'teacher')end
if u[5]then
w.wait[#w.wait+1]={id=i.id,town=i.town,uid=i.uid,kid=i.kid,born=i.born,due=a.st.day+7*u[5]}
fM=fM..'\n'..a.F(d(-15780),u[5])end
end
return a.T(I.out:get(i.id)[n<0 and 2 or 1])..'\n'..fM..'\n'..U.say(n,bc,a5)end
zOo[17]=function(i)return a.T(I.out:get(i.id)[4])..'\n'..iS(i)end
zOo[18]=function(i)local u=I.deck:get(i.id)local g=fb(i)return(g and a.Family.kidName(g)..' · 'or'')..a.T(u[3])..'\n'..a.T(U.SK[U.SKBY[u[1]]][2])..' · '..U.word(U.odds(pj(i,u)))end
zOo[19]=function(i)local c4=eZ(i.id)return a.T(I.deck:get(i.id)[4])..d(-15782)..(c4>0 and' · '..a.money(c4)or'')
end
zOo[20]=function(i)if i.town~=a.st.hero.town or not gy(i.id,a.st.hero,i)then return d(-15783)end
end
end
do
local X,a,d,du,jH,s=Sim.coldEnv[5196]()
zOo[21]=function(k)local c=a.Self.trail
local b=a.st.hero
return a.clamp(k==1 and c('honest')or k==2 and c('diligent')+math.min(3,b.skill//20)-c('modest')or k==3 and c('kind')+c('generous')
or k==4 and c('brave')-c('careful')or k==5 and c('diligent')+c('careful')or c('vain')+c('loyal'),-6,6)end
zOo[48]=function()local b=a.st.hero
local e={{'h',d(-13030)}}if b.lastActs then
e[#e+1]={'s',d(-15826)}for B,z in ipairs(b.lastActs)do e[#e+1]=s.action(z)end
end
e[#e+1]={'t',d(-15827)}
for z in du:gmatch('%S+')do
local k=jH(b.favs,z)e[#e+1]={'b',(k and'- 'or'+ ')..a.T(X.by[z].name),function()local P=b.favs or{}if k then table.remove(P,k)elseif#P<2 then P[#P+1]=z end
b.favs=P
end,nil,not k and b.favs and#b.favs>=2 and d(-15828)or nil}
end
return e
end
end
do
local Au,E,_,a,ab,b1,cj,d,s=Sim.coldEnv[5187]()
zOo[22]=function()local f=_.get()local e={{'h',d(-13243)}}
for k=1,8,2 do
local t={'g'}for C=k,k+1 do
t[#t+1]={ab(C),function()f.mode=C;s.page=1 end,f.mode==C}end
e[#e+1]=t
end
e[#e+1]={'g',{ab(9),function()f.mode=9 end,f.mode==9},{d(-13286),s.link('leisure')}}e[#e+1]={'note',a.T(Au[f.mode][2])}
if f.mode==8 then
for k=1,7 do
e[#e+1]={'b',a.T(cj[k]),function()local w=f.days[k]or 1;f.days[k]=w==7 and 9 or w==9 and 1 or w+1 end,ab(f.days[k]or 1)}end
end
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
zOo[31]=function(b)
local f=_.get()if b.defaulted then b.defaulted=nil;return d(-13256)end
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
local HD,I,_,a,d,s,wb=Sim.coldEnv[5189]()
zOo[23]=function(b)return b.pupil and a.Secret.find({uid=b.pupil})end
zOo[24]=function(e,b)local mV=b.mentor and a.Secret.find({uid=b.mentor})if mV then e[#e+1]={'b',_.name(mV),function()s.go('person',mV)end,d(-335)}end
if mV and mV.trade then e[#e+1]={'s',I.what(mV)}end
for B,f in ipairs(b.pp)do
if f.trade and f~=mV then
e[#e+1]={'b',_.name(f),function()s.go('person',f)end,d(-16478)}e[#e+1]={'s',I.what(f)}end
end
local p=wb(b)if p then
e[#e+1]={'b',_.name(p),function()s.go('person',p)end,d(-4600)..' · '..p.course.n..'/5'}
e[#e+1]={'b',d(-13485),function()s.ask(d(-13486),_.name(p),d(-13487),function()if wb(b)==p then p.course=nil;b.pupil=nil;a.Memory.remember(p,'refuse')end
end)end}end
for B,f in ipairs(b.pp)do
if f.grad then e[#e+1]={'b',_.name(f),function()s.go('person',f)end,f.grad.result and a.T(HD[f.grad.result])or d(-13488)}end
end
end
zOo[25]=function()local e={{'h',d(-12852)},
{'t',d(-13489)}}
I.rows(e,a.st.hero)return e
end
end
do
local E,G,aC,aL,ah,ai,cF,d,dv,kT,s=Sim.coldEnv[5154]()
zOo[26]=function(aY,ab,cK)return{'b',aY,function()s.go(ab,cK)end}end
zOo[27]=function()local j=0
for B in pairs(aC.temper().have)do j=j+1 end
local e={{'h',d(-4797)},{'s',E.name()},dv(ah(d(-4798),j),'temper'),dv(d(-457),'body'),dv(d(-4799),'care'),dv(d(-4715),'crafts'),dv(d(-4707),'habits')}
for B,u in ipairs(s.selfMore)do if not u[3]or u[3]()then e[#e+1]=dv(G(u[1]),u[2])end end
return e
end
zOo[30]=function(l)local j,J=0,{}for B in pairs(l.have)do j=j+1 end
if j>=5 then return end
for B,g in ipairs(kT)do
local v=aL:get(g)local ca=l.c[v.need[1]]or 0
if not l.have[g]and not l.no[g]and ca>=v.need[2]and not(v.op and l.have[v.op]and ca*10<(l.c[aL:get(v.op).need[1]]or 0)*13)then J[#J+1]=g end
end
return J[1]and J[ai(#J)]end
zOo[92]=function(b)if not b.inj then return d(-4670)end
if b.inj.c then return d(-4671)end
return cF()end
zOo[93]=function(b)if b.edu<3 then return d(-4726)end end
end
do
local bt,hc,jd,jn,lH,y=Sim.coldEnv[5125]()
zOo[28]=function(c,Q)
for k=1,#c.plots do
local f=c.plots[k]if f&63==Q and jd(f)==lH and jn(f)>=2 and y.ownerOf(f)~=2 then
c.plots[k]=bt(Q,hc,0,y.ownerOf(f),jn(f)+1)y.touch(c)return k
end
end
end
zOo[58]=function(c,k)local g=y.at(c,k)local B,u,C=y.labour(c)return C>0 and g.jobs*u//C or 0
end
end
do
local S,a,aS,o1,tt=Sim.coldEnv[5150]()
zOo[29]=function(v)local b,q=S(),a.st
local j=#b.pp
if j==0 then return end
local fd
for k=1,j do
local f=b.pp[(q.day+k)%j+1]if f.town==b.town and not f.kin and not f.mate and f.age>=18 then
local z
local l=f.vs or 0
if f.vq then
if q.day-f.vq>=21 then z='v_peace'end
elseif l==0 and f.rel>=30 then
if not f.vi then
local g=a.hash(q.seed,f.n or 1,f.s or 1,707)%tt
local c7
for C=0,tt-1 do
local k=(g+C)%tt
if f.age>=o1[k+1]then
c7=c7 or k
if v.u>>k&1==0 then c7=k;break end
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
local ID,U,a,aX,d,fw,s=Sim.coldEnv[5174]()
zOo[33]=function(b)return b.home and b.home.town==b.town and a.Town.isOpen(aX.town(),b.home.plot)end
zOo[34]=function()local b=a.st.hero
local e={{'h',d(-12739)},{'s',d(-12740)}}
if not ID(b)then e[#e+1]={'note',d(-12741)}end
local c7=false
for j=48,55 do
local fu=fw(j)if b.books and b.books[j]then
c7=true
e[#e+1]=s.action('studybook',nil,j,a.Things.name(j),a.T(U.SK[U.SKBY[fu]][2])..' · '..(b.reading and b.reading[j]or 0))
elseif a.Things.has(j)then
c7=true;e[#e+1]=s.action('shelve',nil,j,a.Things.name(j),d(-12730))end
end
if not c7 then e[#e+1]={'t',d(-12742)}end
e[#e+1]={'b',d(-4329),s.link('shop')}
return e
end
end
do
local Ah,E,IE,Iq,Js,N,Y,a,aE,b5,bp,c4,cF,cc,cz,d,da,dg,dl,ew,f_,fh,fl,gH,gW,gk,h6,h9,hW,iV,ih,iw,kN,kd,la,lt,pg,qh,s,sk,wZ,y,zZz=Sim.coldEnv[5153]()
zOo[35]=function(c,z,ah,dH)local v,fn,bx,aR,as,B,B,B,B,a7=ih(z)local m=a.year()if m<aR or m>as then return 0 end
if v==1 then if not ah.food then return 0 end elseif v==5 then if not ah.med then return 0 end elseif not ah.goods then return 0 end
if z<18 then return ah.cls>=fn and 3+(c.id+z)%6 or 0 end
local ba=a7:match('h(%d)')if ba then return c.id%10==tonumber(ba)and 4 or 0 end
if Ah(c,z,ah)then return 6+c.id%4 end
if ah.cls<fn or ah.cls==1 and v==4 then return 0 end
local eM=bx-(ah.cls==1 and 22 or ah.cls==2 and 6 or 0)if a7:find('S',1,true)then eM=eM+(ah.z==3 and 45 or ah.z==1 and-22 or 0)end
if a7:find('Z',1,true)and ah.z~=3 then eM=eM-40 end
if a7:find('E',1,true)then eM=eM+(ah.sea and 45 or-35)end
if a7:find('W',1,true)then local A=a.month();eM=eM+(A>=4 and A<=9 and 25 or-35)end
if(a.hash(c.id*97+z*13,5)%100+a.hash(c.id*89+z*7,dH)%100)//2>=eM then return 0 end
return 2+a.hash(c.id+z,dH+9)%4+(ah.cls>=3 and 2 or 0)end
zOo[36]=function(c,z)local ah=la(c)local B,B,B,B,B,f,B,B,B,a7=ih(z)local A=100
if z>=18 then
local ba=a7:match('h(%d)')if ba then A=c.id%10==tonumber(ba)and 80 or 145
else
local ij=Ah(c,z,ah)A=ij and 65 or 85+a.hash(c.id*53+z,8)%31
if ah.cls==1 and not ij then A=A*112//100 end
if a7:find('S',1,true)then A=A*(ah.z==3 and 60 or ah.z==1 and 160 or 100)//100 end
end
end
return N(1,a.px(f*A//100*ah.pay//100)),f
end
zOo[37]=function(c,z)
local f=c4(c,z)local B,B,B,B,B,B,B,B,gB,a7=ih(z)if z<18 then return N(1,f*55//100)end
if a7:find('h%d')then return N(1,f*8//10)end
if z==68 then return f*3//4 end
local r=da().w[z]return N(1,f*(gB>0 and r and Y(r*100//gB,20,100)or 100)//200)
end
zOo[38]=function()local b=a.st.hero
if b.jail or b.army or b.dead then return d(-4266)end
if a.st.min>=720 then return a.F(d(-465),a.clock(720))end
end
zOo[39]=function(c)local t,F,ah=da(),{},la(c)if y.count(c,'market')==0 then return F end
local dH,m=gW(),a.year()for g=1,ah.cls+1 do
local z=18+a.hash(c.id*41+g*17,dH+3)%(dl-17)
for B=18,dl do
local B,B,B,aR,as,f,B,B,gB,a7=ih(z)if a7:sub(1,1)=='k'and gB>=30 and not a7:find('h%d')and f>=200 and m>=aR and m<=as+25 then break end
z=z>=dl and 18 or z+1
end
local ke=t.used[c.id*100+z]for B,D in ipairs(F)do ke=ke or D==z end
if not ke then F[#F+1]=z end
end
return F
end
zOo[40]=function(c,z,m,fI)local u=kN:get(z)local a1,aM=c4(c,z)local B,B,B,B,B,B,fY,J,gB,a7=ih(z)local sq,cl=bp(c,z),cz(z)local bD,bV=a7:sub(1,1)=='n',a7:find('b%d')hW(m,88)s.bold(16,m+5,a.T(u[1]),20)qh(m+7,kd(fY)..d(-4315)..kd(J)..d(-4316)..(z>=18 and(a1*5<=aM*4 and d(-4317)or a1*4>=aM*5 and d(-4318))or''),16)
if u[2]then gH(16,m+(s.big()and 23 or 27),a.T(u[2]),446)end
local r=cl and gB>0 and da().w[z]s.text(16,m+58,(sq>0 and sq..d(-4319)or'')..(r and d(-4320)..r or cl and(h6(z)and d(-4321)or d(-4322))or''),16)
if cl and(bD or z==2)then s.btn(138,m+44,100,40,d(-4323),function()cc(iw(z))end)elseif sq>0 and not bV and not bD and z>1 and not fI and iV(c)then s.btn(138,m+44,100,40,d(-4324),function()cc(pg(c,z,true))end)end
if fI then return end
if cl and not bV then s.btn(241,m+44,114,40,d(-4325)..a.money(sk(c,z)),function()cc(Iq(c,z))end)end
if sq>0 then s.btn(358,m+44,112,40,d(-4326)..a.money(a1),function()cc(pg(c,z))end,true)end
end
zOo[41]=function()local c=E.town()local ah,t=la(c),da()local P,j={},{0,0,0,0,0,0,0,0}for z=1,dl do
if bp(c,z)>0 or cz(z)then
local v=h9[z]:byte(1)-48
j[v]=j[v]+1
if v==zZz.n_0 then P[#P+1]=z end
end
end
local h_=dg(c)j[8]=#h_
if zZz.n_0==8 then P=h_ end
local fY,J=f_()local eS,l7=fh()local fI=cF()local e={{'h',ah.goods and d(-4329)or d(-4330)},
{'s',d(-4331)..kd(fY)..'/'..kd(eS)..d(-4332)..kd(J)..'/'..kd(l7)..d(-4333)..a.money(c.biz)},{'img',94,function(B,B,m)for g=1,8 do s.btn(8+(g-1)%4*117,m+(g-1)//4*45,113,41,a.T(wZ[g])..' '..j[g],function()zZz.n_0=g;s.page=1 end,nil,g==zZz.n_0)end
end}}if fI then e[#e+1]={'s',fI}end
if#P==0 then
e[#e+1]={'t',d(-4334)}
end
for B,z in ipairs(P)do
e[#e+1]={'img',93,function(B,B,m)if zZz.n_0==8 then Js(c,z,m,fI)else IE(c,z,m,fI)end end}end
return e
end
zOo[45]=function(c,z,gw)local b,t=a.st.hero,da()local am=cF()if am then return am end
if bp(c,z)<=0 then return d(-4267)end
local f=c4(c,z)if b.cash<f then return d(-4268)end
local bV=h9[z]:match('b(%d)')if bV then
if tonumber(bV)<=t.bag then return d(-4269)end
elseif z==1 then
if b.stock>18 then return d(-471)end
elseif not gw then
if z==7 and aE(7)>0 then return d(-4270)end
am=gk(z)if am then return am end
end
local cT=not gw and lt(z)and aE(z)==0
a.pay('hero',{c.id,'biz'},f,'goods')t.b[c.id*100+z]=(t.b[c.id*100+z]or 0)+1
if bV then t.bag=tonumber(bV)elseif z==1 then b.stock=b.stock+2
elseif gw then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;return d(-4271)else
local bL=aE(z)==0
b5(z)
local u=kN:get(z)if bL and u.start then fl.fx(u.start,c)end
if cT and h6(z)then return a.T(u[1])..d(-4272)end
end
end
zOo[46]=function(c,z)local b,t=a.st.hero,da()
local am=cF()if am then return am end
if not cz(z)or h9[z]:find('b%d')then return d(-4273)end
local aB=sk(c,z)if c.biz<aB then return d(-4274)end
if z==1 then b.stock=b.stock-2 else ew(z)end
a.pay({c.id,'biz'},'hero',aB,'goods')t.b[c.id*100+z]=(t.b[c.id*100+z]or 0)-1
end
zOo[47]=function(av)if av then a.note(av)end end
zOo[67]=function(e,c,k)local g=y.at(c,k)if not g or not y.isOpen(c,k)or c.id~=a.st.hero.town then return end
local fD=g.tags or''
local v=fD:find('goods',1,true)and 2 or fD:find('food',1,true)and 1 or(fD:find('medicine',1,true)or fD:find('heal1',1,true))and 5
if v then e[#e+1]={'b',a.T(wZ[v])..d(-4377),function()zZz.n_0=v;s.go('shop')end}end
if g.id=='market'or g.id=='paper'then e[#e+1]={'b',d(-4348),s.link('cars')}end
if g.id=='workshop'and da().cars[1]then e[#e+1]={'b',d(-4345),s.link('garage')}end
end
end
do
local a,aV,wN=Sim.coldEnv[5128]()
zOo[42]=function(P,Q)if not P or#P==0 then return nil end
local O,jX=0,{}for k,z in ipairs(P)do
local r=aV.weight(wN:get(Q and Q..'_'..z or tostring(z)))jX[k]=r;O=O+r
end
if O<=0 then return nil end
local n=a.rnd(O)for k,r in ipairs(jX)do n=n-r;if n<=0 then return P[k]end end
return P[#P]end
end
do
local E,R,U,a,ak,em=Sim.coldEnv[5149]()
zOo[43]=function(f,i)i=i or{};i.pf,i.pn,i.ps,i.nm=f.f and true or false,f.n or 1,f.s or 1,f.name and f.name[2]or nil;return i end
zOo[44]=function(f,A)
local b,ax=a.st.hero,{}local a6=E.age()local function ad(g,j,al)if g~=A.palLast and(A.used[g]or 0)<(al or 2)then for B=1,j do ax[#ax+1]=g end end end
ad('fish',2,3);ad('drink',1);ad('blood',1,1);ad('alibi',a6<50 and 2 or 1,1)if b.home and b.home.town==b.town then ad('home',1,1)end
local AK=false
for B,D in ipairs(A.owed)do if D.k==2 and em(D)==f then AK=true end end
if not AK then ad('money',3)end
if not f.wed and a6>=22 and a6<50 then ad('wed',3,1)end
if b.cash>=60*R then ad('bet',2,1)end
if b.cash>=2000*R or a6>=35 then ad('word',1,3)end
return ax[1]and a.Self.choose(ax,'pal')end
zOo[91]=function()local t=ak:get('gifts');return t[U.gift or 1]or t[1]end
end
do
local Dx,a=Sim.coldEnv[5129]()
zOo[49]=function(w)return a.T(Dx[w>=95 and 6 or w>=80 and 5 or w>=60 and 4 or w>=40 and 3 or w>=20 and 2 or 1])end
end
do
local E,Fo,G,S,_,a,ag,bD,d,gv,og,p_,r5,s,sI,y=Sim.coldEnv[5166]()
zOo[51]=function(b)if b.name or not b.n then return b.name or{'02L','02L'}end
local i,e=_.pairs({f=b.sex==2,n=b.n,s=b.s})return{i[1]..' '..e[1],i[2]..' '..e[2]}end
zOo[52]=function()local q,b=a.st,S()return{seed=q.seed,n=p_(b),c=y.pair(E.town()),cash=b.cash+b.bank,day=q.day,y0=q.y0}end
zOo[53]=function(i)return function()sI(i)end end
zOo[54]=function()local IK=ag().slots
local b=a.st and a.st.hero
local cS=b and not b.dead
local e={{'h',d(-10038)}}for k=0,5 do
local l=k==0 and cS and r5()or IK[k]local bW,t=l and G(l.n)..', '..Fo(l),{'g'}e[#e+1]={'s',(k==0 and d(-10039)or d(-10040)..k)..': '..(l and bW..' · '..G(l.c)..' · '..a.money(l.cash)or d(-10041))}
if l and not(k==0 and cS)then
t[2]={d(-10042),gv(d(-10043)..k..'?',d(-10044),d(-10042),sI,{0,k})}
end
if cS and k>0 then
t[#t+1]={d(-10045),l and gv(d(-10046)..k..'?',bW..d(-10047),d(-10048),sI,{1,k})or bD({1,k})}end
if l and(k>0 or not cS)then
t[#t+1]={d(-10049),gv(d(-10050),bW..d(-10051),d(-10049),sI,{2,k})}end
if t[2]then e[#e+1]=t end
end
return e
end
zOo[56]=function()return a.keepFile('simkeep.txt',a.dump(ag()))end
zOo[57]=function(i)local k,o,g=i[2],ctx.storage,ag()local x='sim'..k..'.txt'local aH=g.slots[k]local lh=aH and aH.alt
if i[1]==1 then
local mw=aH and not lh or nil
if not(a.save()and a.writeFile(mw and x..'b'or x,a.saved()))then
a.note(d(-10034));return
end
local rz=r5()rz.alt=mw
g.slots[k]=rz
if not og()then
g.slots[k]=aH
a.note(d(-10035));return
end
a.note(d(-10036)..k..'.')return
elseif i[1]==2 then
if k==0 then a.forget()else pcall(o.remove,o,x);pcall(o.remove,o,x..'b')end
g.slots[k]=nil
else
local W,l=pcall(o.read,o,lh and x..'b'or x)if not(k>0 and W and a.restore(l)or k==0 and a.load())then
a.note(d(-10037))
return
end
g.slots[0]=r5()s.home(S().dead and'dead'or'hero')end
if not og()then a.note(d(-10035))end
end
end
do
local a=Sim.coldEnv[5152]()
zOo[55]=function(ab,fz)if not(ctx and ctx.storage)then return false end
local B,j,x=a.readFile(ab)local W=a.writeFile(x==ab..'b'and ab or ab..'b','S2'..fz..'\n#'..((j or 0)+1))
if not W and a.Log then a.Log.err('save',ab..' write failed')end
return W
end
end
do
local AG,AX,C6,DU,E,Ij,X,_,a,ag,d,fa,s,t8,uh,y=Sim.coldEnv[5142]()
zOo[59]=function(e,Q,ap,z,h,L)
if not a.Money then return end
local b=a.st.hero
local j=ap-a.Money.own(Q,ap)b.cash=b.cash+j
local am=X.can(X.by[z],nil,h)b.cash=b.cash-j
if not am then e[#e+1]=a.Money.creditRow(Q,ap,function()return X.run(X.by[z],nil,h)and true or false end,L)end
end
zOo[60]=function(f)local o=y.condOf(f);return a.F(d(-882),o,a.T(C6[o]))end
zOo[61]=function(c,k)local b=a.st.hero
local g,f=y.at(c,k)if not g and f~=0 then return d(-915),d(-916)end
if not g then return d(-917),a.F(d(-918),a.money(y.land(c)))end
local cp,bl=y.stageOf(f),y.condOf(f)if bl==0 then return d(-919)..a.lower(a.T(g.name)),d(-920)end
local l
if cp==1 and a.Hall and a.Hall.selfSite(c,k)then l=d(-921)elseif cp==1 then l=a.F(d(-922),y.numOf(f))elseif cp==2 then l=d(-923)..t8(f)
elseif g.cap>0 then l=a.F(d(-924),y.numOf(f),g.cap)..t8(f)else l=a.F(d(-925),y.staff(c,k),g.jobs)..t8(f)end
local aE=y.ownerOf(f)if aE==2 then l=l..d(-926)elseif aE==1 then l=l..d(-927)end
if b.home and b.home.town==c.id and b.home.plot==k then l=l..d(-928)end
if b.job and b.job.town==c.id and b.job.plot==k then l=l..d(-929)end
return a.T(g.name),l
end
zOo[62]=function(e,c,k)local b=a.st.hero
local g,f=y.at(c,k)
local gx=function()end
if not g or y.condOf(f)==0 or y.stageOf(f)==2 and y.ownerOf(f)~=2 then
do
local iY=ag.list[ag.by.hut]e[#e+1]={'b',d(-943),function()s.go('project',{t=c.id,at=k,home=true,who='hero'})end,
d(-837)..a.money(y.cost(c,iY)*45//100+(y.ownerOf(f)==2 and 0 or y.land(c))+(g and a.Hall.razeCost(c,g)or 0)),b.town~=c.id and d(-944)or nil}if g then e[#e+1]={'s',a.F(d(-945),a.money(a.Hall.razeCost(c,g)))}end
end
if not g and y.ownerOf(f)==2 then
local O=y.land(c)*4//5
e[#e+1]={'b',d(-946),function()s.go('biz_open',{at=k})end}e[#e+1]={'b',d(-947),function()s.ask(d(-948),a.money(O),d(-830),function()
if c.gov<O then return d(-949)end
a.pay({c.id,'gov'},'hero',O,'sale');c.plots[k]=0;y.touch(c);s.back()return a.F(d(-950),a.money(O))
end)end,a.money(O),b.town~=c.id and d(-944)or nil}end
return
end
local aE=y.ownerOf(f)local cS=b.home and b.home.town==c.id and b.home.plot==k
if aE==2 then
e[#e+1]={'r',d(-951),cS and d(-952)or a.money(y.yield(c,k))..d(-825)}
if not cS then e[#e+1]=fa('sell',nil,k,nil,a.money(y.price(c,k)*4//5))end
if g.cap>0 and not cS and y.isOpen(c,k)then e[#e+1]=fa('move_in',nil,k)end
elseif aE==0 and y.stageOf(f)~=1 then
e[#e+1]={'r',d(-953),a.money(y.price(c,k))}
local aP=a.Life and a.Life.why(c,k)if aP and#aP>0 then e[#e+1]={'s',a.F(d(-954),table.concat(aP,', '))}end
if g.cap>0 and y.isOpen(c,k)then
e[#e+1]=fa('rent',nil,k,d(-955),a.money(y.rentAt(c,k))..d(-825))
end
if g.cap>0 and g.cap<=8 and y.numOf(f)==0 and y.isOpen(c,k)then e[#e+1]=fa('buy_home',nil,k,d(-956),a.money(y.price(c,k)))AG(e,'h',y.price(c,k),'buy_home',k,c.id*1000+k)else e[#e+1]=fa('buy',nil,k,nil,a.money(y.price(c,k)));AG(e,'b',y.price(c,k),'buy',k,c.id*1000+k)end
end
end
zOo[63]=function(k)local q,b,c=a.st,a.st.hero,E.town()local ab,aF=AX(c,k)local e={{'h',ab},{'t',a.Civic.ward(c,y.wardOf(k))..'. '..aF}}local g,f=y.at(c,k)if g and y.condOf(f)==0 then e[#e+1]={'note',Ij(c,k,g)}end
local j=#e
if g and y.isOpen(c,k)then
for B,i in ipairs(X.list)do
if i.tag and X.place(i,k)==k and X.shown(i)then
if i.id=='put'or i.id=='take'then
e[#e+1]=s.moneyRow(i,k)elseif i.id=='letter'then e[#e+1]={'b',a.T(i.name),s.link('people')}elseif i.id=='build_home'then e[#e+1]={'b',a.T(i.name),s.link('home')}
else e[#e+1]=fa(i,k)end
end
end
if b.job and b.job.town==c.id and b.job.plot==k then e[#e+1]=fa('shift')end
for B,w in ipairs(E.vacancies(c))do
if w.plot==k then e[#e+1]=fa('apply',nil,w,d(-957)..a.Work.title(c,k,w.tier),a.money(a.Work.weekPay(b,{town=c.id,plot=k,tier=w.tier}))..d(-825))end
end
end
uh(e,c,k)for B,aZ in ipairs(s.spotMore)do aZ(e,c,k)end
if#e==j then e[#e+1]={'s',d(-958)}end
e[#e+1]={'b',d(-959),function()s.openWard(y.wardOf(k),k)end}
return e
end
zOo[90]=function(c,k,g)local b=a.hash(c.id,k,77,a.st.seed or 0)local a9=a.st.y0
local lP=a9-15-b%50
local FO=lP+4+b//7%math.max(1,a9-lP-5)
local aA={n=1+b//13%12,s=1+b//31%16}local j,x=_.pairs(aA)local eK={lP,a.T(j),a.T(x),a.lower(a.T(g.name)),FO}local function e2(L,m9)local P=DU:get(L);return a.F(a.T(P[1+b//m9%#P]),table.unpack(eK))end
local eL=(g.cat=='home'or g.cat=='prod'or g.cat=='trade')and g.cat or'other'
local l=e2(eL,3)..' '..e2((eL=='prod'or eL=='trade')and b%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(c)if i and b%2==0 then l=e2(eL,3)..' '..a.F(d(-914),i)end
return l..' '..e2('left',11)end
end
do
local d,iP,jj,s,y=Sim.coldEnv[5147]()
zOo[64]=function(g)return jj:index(g.id)~=nil end
zOo[65]=function(e,c,k)
local g,f=y.at(c,k)if not g or g.cap==0 or y.condOf(f)==0 or y.stageOf(f)==1 then return end
if y.ownerOf(f)==2 then
e[#e+1]={'b',d(-1745),function()iP(c,k);s.go('house',{t=c.id,i=k,own=true})end}
else
e[#e+1]={'b',d(-1746),function()s.go('house',{t=c.id,i=k})end}end
end
end
do
local c2,d,s,y=Sim.coldEnv[5148]()
zOo[66]=function(e,c,k)
if not y.isOpen(c,k)then return end
local fD=y.at(c,k).tags or''if fD:find('ads',1,true)or fD:find('mail',1,true)then
e[#e+1]={'b',d(-2270),function()c2.view=nil;s.go('press')end}end
end
end
do
local a,bE,bj,dH,f5,y=Sim.coldEnv[5156]()
zOo[68]=function(L,m9)local n=bj(a.st.seed,L,m9)return{f=n%5<2,n=n//5%12+1,s=n//60%16+1,age=30+n//960%41,tm=n//39360%4+1}
end
zOo[69]=function(c,k)local g,f=y.at(c,k)if not g or f>>16&3~=0 or f>>6&3==1 or f>>18&15==0 then return end
local L=c.id*1000+k
local p=bE(L,951)
p.key,p.d,p.i,p.t,p.k,p.ad=L,dH().o[L]or{},k,c,g,f5(c,k,f)return p
end
end
do
local ac,cW,cl,d,s,y=Sim.coldEnv[5157]()
zOo[70]=function(e,c,k)if cl(c,k)and y.stageOf(c.plots[k])~=1 and ac(c.id*1000+k)then
e[#e+1]={'b',d(-6826),cW(s.go,'biz_one',c.id*1000+k)}
end
end
end
do
local DO,S,d,s,y=Sim.coldEnv[5158]()
zOo[71]=function(e,c,k)local g,f=y.at(c,k)if not g then return end
if g.id=='townhall'and y.isOpen(c,k)then e[#e+1]={'b',d(-5759),s.link('hall')}end
if y.ownerOf(f)==1 and y.isOpen(c,k)and S().mayor~=c.id and y.has(c,'office')and not DO[g.id]then
e[#e+1]={'b',d(-7426),function()s.go('tbuy',k)end}end
end
end
do
local G,M,N,R,S,a,cG,d,fT,s,tc,y=Sim.coldEnv[5159]()
zOo[72]=function(e,c,k)local g=y.at(c,k)if not g or g.id~='court'and g.id~='police'or not y.isOpen(c,k)then return end
local q,b=a.st,S()e[#e+1]={'b',d(-7990),s.link('law')}
if g.id~='court'then return end
e[#e+1]={'s',d(-8053)}e[#e+1]={'b',d(-8054),function()
local j=a.rnd(tc.n)local o=tc:get(j)q.min,b.energy,b.did.jury=q.min+180,N(0,b.energy-8),q.day//7
fT('judge',{id='jury',lv=1,n=j,q=4,q2=5},function(bI)local O=M(c.gov,8*R*N(bI,25)//100)a.pay({c.id,'gov'},'hero',O,'jury')
a.note(G(o[1])..': '..cG(G(o[5]))..' '..(bI>=50 and d(-8055)or d(-8056))..' +'..a.money(O))
end)end,'3'..d(-8057),b.jail and d(-7955)or b.traits and b.traits.record and d(-8058)or b.did.jury==q.day//7 and d(-8059)or q.min+180>a.DAY and d(-466)or nil}
end
end
do
local N,X,a,bk,c5,d,hw,m3,nB,s,um,y=Sim.coldEnv[5160]()
zOo[73]=function(c,z)local L=nB[z]if not L then return end
local j,cs=hw(c,L),N(1,y.count(c,z))local m=j//cs
return a.T(c5:get('left')[m<=0 and 1 or m<=3 and 2 or m<=7 and 3 or m<=14 and 4 or 5])end
zOo[74]=function(c,k)local f=c.plots[k]return f and f>0 and y.stageOf(f)==2 and y.ownerOf(f)~=2
end
zOo[75]=function(e,c,k)local g=y.at(c,k)if um(c,k)then
e[#e+1]={'s',bk.gone(c)and d(-8169)
or y.ownerOf(c.plots[k])==1 and d(-8170)or d(-8171)}
e[#e+1]=m3(X.by.ruin_look,k)e[#e+1]=m3(X.by.ruin_sleep,k)end
local bp=g and bk.left(c,g.id)if bp then e[#e+1]={'r',a.T(c5:get('res')[nB[g.id]][2]),bp}end
end
zOo[94]=function(b,c,B,k)if not um(c,k)then return d(-8141)end
if b.did['ruin'..c.id..':'..k]==a.st.day then return d(-8142)end
end
zOo[95]=function(b,c,B,k)if not um(c,k)then return d(-8141)end end
zOo[96]=function(i,k,eW)local am=X.can(i,nil,k)return{'b',a.T(i.name),function()local W=X.run(i,nil,k)if a.st.hero.dead then a.forget();s.home('dead')elseif W and i.id=='ruin_sleep'then a.save();s.home('hero')end
end,nil,am}end
end
do
local Bf,EA,G,K,S,a,aL,ak,cz,d,de,dk,lO,s,tQ,tv,uw,y,zZz=Sim.coldEnv[5161]()
zOo[76]=function(e,c,k)if not y.isOpen(c,k)then return end
local fD=' '..(y.at(c,k).tags or'')..' 'local b=S()if fD:find(' heal1 ',1,true)or fD:find(' heal2 ',1,true)then dk.aids(e,c)end
if fD:find(' heal2 ',1,true)then
for B,g in ipairs{'arm','leg'}do if cz(g)==1 then e[#e+1]=EA(c,g)end end
end
if fD:find(' sport ',1,true)or fD:find(' dance ',1,true)or fD:find(' drink ',1,true)then
e[#e+1]={'b',d(-8580),s.link('ring')}
end
if fD:find(' dance ',1,true)or fD:find(' show ',1,true)or fD:find(' drink ',1,true)or fD:find(' coffee ',1,true)or fD:find(' sport ',1,true)then
local c8=lO()e[#e+1]={'b',c8 and'«'..G(ak:get('names')[c8.nm])..'»: '..Bf(c8.f)or d(-8581),function()zZz.cm0=1;s.go('band')end}
end
if c.cap and fD:find(' office ',1,true)and not b.army then
local r=tQ(K.natOf(c))e[#e+1]={'b',r and d(-8582)or d(-8583),function()
a.note(uw(r and true or false))end,r and''or a.money(y.wage(c,tv[de().mil or 1]))..d(-825)}end
end
zOo[97]=function(g)local b=S()if g=='eye'then return dk.get(b,'eyes')==2 and 1 or nil end
local A=aL[g]if not A then local c=b.traits;return c and c[g]or nil end
if dk.get(b,A[1])~=A[2]then return nil end
return b.aid and b.aid[A[1]]and 2 or 1
end
end
do
local N,a,b9,d,lj,ol,qf,s,y=Sim.coldEnv[5172]()
zOo[77]=function(c)
local Z=a.st.civ and a.st.civ.of
return Z and Z.c==c.id and a.st.hero.town==c.id and Z
end
zOo[78]=function(c,g,f)local aE=y.ownerOf(f)if aE==2 then return'hero'end
if ol(c)and(aE==1 or g.id=='church')then return'gov'end
end
zOo[79]=function(c,k)return c.rz and c.rz[k]end
zOo[80]=function(e,c,k)local g,f=y.at(c,k)if not g then return end
if y.condOf(f)==0 then
if y.ownerOf(f)==2 or ol(c)and y.ownerOf(f)==1 then
e[#e+1]={'b',a.F(d(-12681),a.money(qf(c,g))),function()s.go('hall_raze',{t=c.id,i=k})end}end
end
if y.condOf(f)==0 or y.stageOf(f)==1 then return end
if g.cap==0 and a.House and a.House.drawn(g)then
e[#e+1]={'b',g.open and d(-12682)or d(-12683),function()s.go('house',{t=c.id,i=k})end}end
if b9.razing(c,k)then e[#e+1]={'s',a.F(d(-12639),c.rz[k][1])}
elseif lj(c,g,f)then
local aO={'g',{d(-1779),function()s.go('repair',{t=c.id,i=k})end}}if b9.canRaze(c,g,f,k)then aO[3]={d(-1781),function()s.go('hall_raze',{t=c.id,i=k})end}end
e[#e+1]=aO
end
end
zOo[98]=function(c,g)return N(500,y.cost(c,g)//10)end
end
do
local Aq,a,bU,d,wk,y=Sim.coldEnv[5173]()
zOo[81]=function(c,k)local F={}local A,j,Cq=Aq(k),bU(c,k),wk(c)local A6=a.Civic.wardInfo(c,y.wardOf(k)).prestige
if A6>=7 then F[#F+1]=d(-12685)elseif A6<=3 then F[#F+1]=d(-12686)end
if A>=8 then F[#F+1]=d(-12687)elseif A<0 then F[#F+1]=d(-12688)end
if j>=6 then F[#F+1]=d(-12689)elseif j<=-6 then F[#F+1]=d(-12690)end
if Cq>=8 then F[#F+1]=d(-12691)elseif Cq<=-8 then F[#F+1]=d(-12692)end
return F
end
end
do
local a,d,d0,vk,y=Sim.coldEnv[5177]()
zOo[82]=function(c,k)local l=a.st.self
if l and l.t==c.id and l.i==k then
if y.ownerOf(c.plots[k])~=2 or y.stageOf(c.plots[k])~=1 then a.st.self=nil;return end
return l
end
end
zOo[83]=function(e,c,k)local l=vk(c,k)if not l then return end
local q,b=a.st,a.st.hero
local dD=b.town~=c.id and d(-12797)or q.min+210>a.DAY and d(-12648)
or b.job and l.day==q.day and d(-12798)or b.energy<25 and d(-467)or nil
e[#e+1]={'b',d(-12799),function()d0(c,k)end,d(-12800),dD}
e[#e+1]={'s',a.F(d(-12801),l.left)}end
end
do
local a,cO,d=Sim.coldEnv[5127]()
zOo[84]=function(e,c)local b=a.st.hero
for B,i in ipairs({{'eyes',1,300,{'03W','03W'}},{'ears',2,400,{'03X','03X'}}})do
local z=i[1]local w=cO.get(b,z)if w>=1 and w<=i[2]and not(b.aid and b.aid[z])then
local O=a.px(i[3])e[#e+1]={'b',a.T(i[4]),function()if b.cash<O then return a.note(d(-226))end
a.pay('hero',{c.id,'biz'},O,'care')cO.give(b,z)a.note(z=='eyes'and d(-227)
or d(-228))end,a.money(O),b.cash<O and d(-226)or nil}end
end
end
end
do
local a,d,y=Sim.coldEnv[5132]()
zOo[85]=function(b)if not b.ill then return d(-512)end
if b.ill.sev==2 then return d(-513)end
if b.ill.len<=b.ill.days+1 then return d(-514)end
end
zOo[86]=function(b)if(b.dress or 0)>60 then return d(-529)end end
zOo[87]=function(b,c,k,h)if not(h and y.isOpen(c,h))then return d(-627)end
local g,f=y.at(c,h)if g.cap==0 or g.cap>8 then return d(-633)end
if y.numOf(f)>0 then return d(-634)end
if y.ownerOf(f)==2 then return d(-635)end
if b.cash<y.price(c,h)then return a.F(d(-636),a.money(y.price(c,h)))end
end
zOo[88]=function(b,c,k,h)local g,f=y.at(c,h or 0)if not g then return d(-648)end
local aE=y.ownerOf(f)if aE==2 then return d(-649)end
if aE==1 then return d(-650)end
if y.condOf(f)==0 then return d(-651)end
if y.stageOf(f)==1 then return d(-652)end
if b.cash<y.price(c,h)then return a.F(d(-653),a.money(y.price(c,h)))end
end
end
do
local a,ba,d=Sim.coldEnv[5133]()
zOo[89]=function(b,c,k,f)local am=ba(b,c,k,f)if am then return am end
if f.age<18 then return d(-16491)end
if f.last==a.st.day then return d(-730)end
end
end
Sim.ov=zOo error('',0)
