local zOo={}
do
local Cd,I,V,a,d,gL,o6,uh=Sim.coldEnv[5178]()
zOo[1]=function(bb,i4)local b=a.st.hero
local i=b.arc
if not i or bb.id~=i.id or bb.stage~=i.stage then return d(-13005)end
if i4==3 or not Cd(i)then gL(b,i,4);return d(-13006)end
local t=I.list:get(i.id)local o=o6(bb,i4)local n,a8,a4=V.roll(o,'chapter'..i.id..'_'..i.stage..'_'..i4)V.learn(o.sk,2)
i.score=i.score+(n>=0 and 1 or-1)i.route=i4
if n<=0 then a.Mind.change(b,n==0 and 3 or 6)end
local dM=V.say(n,a8,a4)if i.stage<3 then
i.stage,i.due=i.stage+1,a.st.day+(i4==1 and 14 or 21)return dM..'\n'..a.F(d(-13007),i.due-a.st.day)
end
local k=i.score>=3 and 1 or i.score>=1 and 2 or 3
local bs=a.T(t[11+k])..uh(i,t,k)gL(b,i,k)a.Press.note('life',{'{1}. {2}','{1}. {2}'},0,t[5],t[11+k])return bs..'\n'..dM
end
zOo[2]=function(i)return a.T(I.list:get(i.id)[5])..' · '..i.stage..'/3'end
zOo[3]=function(i)local av=a.T(I.list:get(i.id)[4+i.stage*2])if i.stage>1 then av=av..' '..(i.score>0 and d(-13009)or i.score<0 and d(-13010)or d(-13011))end
return av
end
end
do
local a,nE=Sim.coldEnv[5182]()
zOo[4]=function(q,K,uR,fa)local O=q[K]or{}q[K]=O
if#O>=fa then table.remove(O,1)end
O[#O+1]=uR
end
zOo[5]=function(b,g,k)nE(b,'acts',{day=a.st.day,town=b.town,k=g,n=k},12)end
end
do
local I,W,a,aK=Sim.coldEnv[5184]()
zOo[6]=function(f)if not f.rs then f.rs={tr=(f.rel or 10)//2,rp=20,fe=0,gr=0,rs=0}end
return f.rs
end
zOo[7]=function(f,Q,r)local t=aK[Q]f.mem=f.mem or{}local A={k=Q,d=a.st.day,w=r or(t and t[2])or 50}
if#f.mem>=5 then
local cY=1
for j,h in ipairs(f.mem)do if h.w<f.mem[cY].w then cY=j end end
table.remove(f.mem,cY)end
f.mem[#f.mem+1]=A
local x=I.feel(f)for g,k in pairs(t and t[3]or{})do x[g]=W((x[g]or 0)+k,0,100)end
return A
end
end
do
local E,FS,Fy,GZ,a,aV,ba,bp,d,kH,zZz=Sim.coldEnv[5187]()
zOo[8]=function(i)if not zZz.h20 then zZz.h20={};for j=1,kH.LIST.n do zZz.h20[kH.LIST:get(j)[1]]=j end end
local j=i and zZz.h20[i.k]return j and kH.LIST:get(j)end
zOo[9]=function(h,U,bD)if not h then return''end
local b,c=a.st.hero,E.town()local eO=U and h.mark or h.bmark or h.mark
if eO then aV.mark(eO)end
local fq=U and h.sec and not h.secw and h.sec
if not U and h.sec and not h.bsec then fq=nil end
if fq and a.Secret then a.Secret.add(fq,c.id)end
local n=U and h.rep or not U and h.brep
if n then for j=1,#n,2 do a.Rep.add(n[j],n[j+1])end end
if U and h.cnt then bp.cnt(h.cnt)end
local aB,km=U and h.who or not U and h.bwho,U and h.mem or not U and h.bmem
if aB and km and a.Memory then
local f=bD or a.Memory.meet(c,aB=='child'and 7+a.rnd(8)or 18+a.rnd(35))
if f then
a.Memory.remember(f,km)if h.move then for z,p in ipairs(a.st.towns)do if z~=c.id and a.W.natOf(p)==a.W.natOf(c)then f.town,f.work,f.home=z,0,0;break end end end
if U and h.prom and a.Secret then a.Secret.promise(f,h.prom[1],h.prom[2],h.prom[3])end
if(U and h.sec and h.secw or not U and h.bsec)and a.Secret then a.Secret.add(U and h.sec or h.bsec,c.id,f)end
if not(km=='betray'or km=='wronged'or km=='witness')then f.rel=a.clamp(f.rel+20,0,100)end
return'\n'..a.F(d(-13437),a.People.name(f),f.f and'а'or'')end
end
return''end
zOo[10]=function(i)local t=ba(i)if not t then return end
local F={}for j,D in ipairs(t[6])do
local o,h=D[2]~=0 and D[2]or nil,D[7]or{}local am
if h.prom and#(a.st.hero.prom or{})>=6 then am=d(-13438)end
if h.job and FS()~=h.job then am=d(-13439)end
F[j]={function()local L=a.T(D[1])return o and L..' · '..bp.word((bp.odds(o)))or L
end,function(Je)local cR,k,a4=1,nil,nil
if o then cR,k,a4=bp.roll(o,'rpg'..i.k..j)end
local U=cR>=0
local aq,av=U and D[3]or D[5]or D[3],U and D[4]or D[6]or D[4]
local x={}for g,w in pairs(aq or{})do x[g]=w end
if cR==2 then x.fame=(x.fame or 0)+3;x.mood=(x.mood or 0)+5
elseif cR==0 then x.health=(x.health or 0)-4;x.energy=(x.energy or 0)-8
elseif cR==-2 then x.health=(x.health or 0)-6 end
local bD
if U and h.prom then
if#(a.st.hero.prom or{})>=6 then return d(-13440)end
bD=a.Memory.meet(E.town(),18+a.rnd(35))if not bD then return d(-13441)end
end
local Hc=aV.apply(x,{why='ill'})local l=a.T(av)..Fy(h,U,bD)local r=aV.words(Hc)
if r~=''then l=l..'\n'..r end
if o then l=l..'\n'..bp.say(cR,k,a4)end
a.news({'{1}.','{1}.'},a.st.hero.town,t[4])return l
end,can=am and function()return am end or nil}end
return F
end
zOo[11]=function(i)local t=ba(i);return t and a.T(t[4])or''end
zOo[12]=function(i)local t=ba(i);return t and a.T(t[5])or''end
zOo[13]=function(B,g)if g~='o'then return end
local p=a.st.scenes
return GZ(p and p[1]and p[1].a)end
zOo[39]=function()local q=a.st
q.rpg=q.rpg or{next=q.day+20,seen={}}local O,oN,N,dU={},{},0,a.gap(2688)
for j=1,kH.LIST.n do
local t=kH.LIST:get(j)local _=q.rpg.seen[t[1]]if not(_ and q.day-_<dU)and aV.match(t[2])then
local r=aV.weight(t[3])if r>0 then O[#O+1]=t[1];oN[#oN+1]=r;N=N+r end
end
end
if N<=0 then return end
local n=a.rnd(N)for j,r in ipairs(oN)do n=n-r;if n<=0 then return O[j]end end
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
local a,m_=Sim.coldEnv[5189]()
zOo[14]=function(f)return f and{uid=a.Memory.id(f),f=f.f and true or false,n=f.n or 1,s=f.s or 1}end
zOo[15]=function(g,aH,I9,Hj)local b=a.st.hero
b.sec=b.sec or{}if#b.sec>=8 then table.remove(b.sec,1)end
table.insert(b.sec,{k=g,d=a.st.day,t=aH,w=m_(I9),pub=Hj or nil})
end
end
do
local B5,I,Ig,V,a,aZ,bD,cH,d,dE,e6,fF,gw,iO,o6,t6,vH=Sim.coldEnv[5194]()
zOo[16]=function(i)if i.uid then return a.Secret.find(i)end
end
zOo[17]=function(i)local g=i.kid and a.st.fam and a.st.fam.kids[i.kid]
if g and g.b==i.born then return g end
end
zOo[18]=function(z)if I.category(z)==7 then return a.px(500+(z%4)*150)end
return 0
end
zOo[19]=function(i,t)local u=I.category(i.id)local fq,g=t[1],e6(i)return{s={Ig[fq],u==2 and 10 or 6},sk=fq,p=bD(i)or(g and{rel=g.bond}),history=t[2]=='dirty'and'crook'or t6[u],g=a.Rep.NAME[t[2]]and t[2]or nil,dom=fq=='med'and'med'or u==2 and'work'or u==5 and'danger'or'social',d=(u==7 and 12 or u==5 and 8 or 0)-a.Pulse.edge(u),
body=(fq=='build'or fq=='eng'or fq=='fight')and'arms'or nil}end
zOo[20]=function(i)local b=a.st.hero
if b.cash<fF(i.id)then return d(-15772)end
if b.town~=i.town or not gw(i.id,b,i)then return d(-13569)end
if b.energy<6 then return d(-15773)end
end
zOo[21]=function(i,k)local f,g=bD(i),e6(i)if f then f.rel=a.clamp(f.rel+k,0,100)elseif g then g.bond=a.clamp(g.bond+k,0,100)end
return(f or g)and d(-15774)..k or nil
end
zOo[22]=function(i,K,t8)local b=a.st.hero
local aq={}local d0=t8 and 2 or 1
local aX
if a.Rep.NAME[K]then
local ay=a.Rep.get(K)a.Rep.add(K,3*d0,true)aX={a.Rep.NAME[K],' +'..(a.Rep.get(K)-ay)}elseif K=='earn'then aq.cash=a.px((I.category(i.id)==7 and 650 or 60)*d0);aq.from='biz'
elseif K=='dirty'then
aq.cash=a.px(200);aq.mark='crook'a.Secret.add('deal',i.town)a.Rep.add('crime',3,true)aX=d(-15775)elseif K=='risk'then a.Rep.add('police',-8,true);aq.stress=6;aX={a.Rep.NAME.police,' -8'}elseif K=='shame'then aq.fame=-6
elseif K=='debt'then aq.cash=-a.px(120);aq.stress=3
elseif K=='meal'then aq.stock=2*d0
elseif K=='skill'then aq.skill=d0
elseif K=='repair'then aq.cond=1;aq.clean=5
elseif K=='joy'then aq.mood=6*d0
elseif K=='health'then aq.health=3*d0
elseif K=='rest'then aq.stress=-4*d0;aq.energy=5
elseif K=='clean'then aq.clean=12*d0
elseif K=='rec'then aq.rec=true
elseif K=='fame'then aq.fame=2*d0
elseif K=='bond'then vH(i,5*d0);aq.mood=4;aX={{'3sW','3sW'},' +'..5*d0}else error('incident effect '..K)end
if t8 and K=='repair'and(not b.home or b.home.town~=i.town)then aq.cond=nil end
local a4=a.Self.apply(aq,{unit=1,town=a.st.towns[i.town]})if aX then a4[#a4+1]=aX end
if t8 then return a4 end
if#a4==0 then return d(-15777)end
return a.Self.words(a4)end
zOo[23]=function(i)local am=B5(i)if am then return am end
local t,b=I.deck:get(i.id),a.st.hero
local w=dE(b)local k=fF(i.id)local fb=o6(i,t)if k>0 then a.pay('hero',{i.town,'biz'},k,'scene')end
local n,a8,a4=V.roll(fb,'incident'..i.id)aZ.fx({energy=-6})local fJ
if n<0 then
fJ=a.Self.words(a.Self.apply({stress=n==-2 and 5 or 2}))
if t[2]=='dirty'then
a.Rep.add('police',-5,true);a.Self.mark('crook')fJ=fJ..d(-15778)end
else
fJ=cH(i,t[2])local cc=t[2]~='bond'and vH(i,2)if cc then fJ=fJ..' · '..cc end
local f=bD(i)local c8=f and a.Memory.last(f)
if f and i.uid and(not c8 or c8.k~='assisted')then a.Memory.remember(f,'assisted')end
if n==0 then a.Mind.change(b,3);fJ=fJ..d(-15779)elseif n==2 then V.learn(t[1],2,'teacher')end
if t[5]then
w.wait[#w.wait+1]={id=i.id,town=i.town,uid=i.uid,kid=i.kid,born=i.born,due=a.st.day+7*t[5]}
fJ=fJ..'\n'..a.F(d(-15780),t[5])end
end
return a.T(I.out:get(i.id)[n<0 and 2 or 1])..'\n'..fJ..'\n'..V.say(n,a8,a4)end
zOo[24]=function(i)return a.T(I.out:get(i.id)[4])..'\n'..iO(i)end
zOo[25]=function(i)local t=I.deck:get(i.id)local g=e6(i)return(g and a.Family.kidName(g)..' · 'or'')..a.T(t[3])..'\n'..a.T(V.SK[V.SKBY[t[1]]][2])..' · '..V.word(V.odds(o6(i,t)))end
zOo[26]=function(i)local c2=fF(i.id)return a.T(I.deck:get(i.id)[4])..d(-15782)..(c2>0 and' · '..a.money(c2)or'')
end
zOo[27]=function(i)if i.town~=a.st.hero.town or not gw(i.id,a.st.hero,i)then return d(-15783)end
end
end
do
local X,a,d,dq,jA,s=Sim.coldEnv[5195]()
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
local j=jA(b.favs,z)e[#e+1]={'b',(j and'- 'or'+ ')..a.T(X.by[z].name),function()local O=b.favs or{}if j then table.remove(O,j)elseif#O<2 then O[#O+1]=z end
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
local u={'g'}for C=j,j+1 do
u[#u+1]={aa(C),function()f.mode=C;s.page=1 end,f.mode==C}end
e[#e+1]=u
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
local G2,I,a,ab,d,s,v_=Sim.coldEnv[5188]()
zOo[30]=function(b)return b.pupil and a.Secret.find({uid=b.pupil})
end
zOo[31]=function(e,b)local u6=b.mentor and a.Secret.find({uid=b.mentor})
if u6 then e[#e+1]={'b',ab.name(u6),function()s.go('person',u6)end,d(-335)}end
local p=v_(b)if p then
e[#e+1]={'b',ab.name(p),function()s.go('person',p)end,d(-4600)..' · '..p.course.n..'/5'}e[#e+1]={'b',d(-13485),function()
s.ask(d(-13486),ab.name(p),d(-13487),function()if v_(b)==p then p.course=nil;b.pupil=nil;a.Memory.remember(p,'refuse')end
end)end}end
for B,f in ipairs(b.pp)do
if f.grad then e[#e+1]={'b',ab.name(f),function()s.go('person',f)end,
f.grad.result and a.T(G2[f.grad.result])or d(-13488)}end
end
end
zOo[32]=function()local e={{'h',d(-12852)},{'t',d(-13489)}}I.rows(e,a.st.hero)return e
end
end
do
local E,G,aD,aK,ah,ai,d,dr,kJ,s=Sim.coldEnv[5153]()
zOo[33]=function(aX,aa,cK)return{'b',aX,function()s.go(aa,cK)end}end
zOo[34]=function()local k=0
for B in pairs(aD.temper().have)do k=k+1 end
local e={{'h',d(-4797)},{'s',E.name()},dr(ah(d(-4798),k),'temper'),dr(d(-457),'body'),dr(d(-4799),'care'),dr(d(-4715),'crafts'),dr(d(-4707),'habits')}
for B,t in ipairs(s.selfMore)do if not t[3]or t[3]()then e[#e+1]=dr(G(t[1]),t[2])end end
return e
end
zOo[37]=function(l)local k,L=0,{}for B in pairs(l.have)do k=k+1 end
if k>=5 then return end
for B,g in ipairs(kJ)do
local v=aK:get(g)local b9=l.c[v.need[1]]or 0
if not l.have[g]and not l.no[g]and b9>=v.need[2]and not(v.op and l.have[v.op]and b9*10<(l.c[aK:get(v.op).need[1]]or 0)*13)then L[#L+1]=g end
end
return L[1]and L[ai(#L)]end
end
do
local bw,g7,i8,jj,lv,y=Sim.coldEnv[5124]()
zOo[35]=function(c,Q)
for j=1,#c.plots do
local f=c.plots[j]if f&63==Q and i8(f)==lv and jj(f)>=2 and y.ownerOf(f)~=2 then
c.plots[j]=bw(Q,g7,0,y.ownerOf(f),jj(f)+1)y.touch(c)return j
end
end
end
zOo[66]=function(c,j)local g=y.at(c,j)local B,t,C=y.labour(c)return C>0 and g.jobs*t//C or 0
end
end
do
local S,a,aQ,qB=Sim.coldEnv[5149]()
zOo[36]=function(v)local b,q=S(),a.st
local k=#b.pp
if k==0 then return end
local e8
for j=1,k do
local f=b.pp[(q.day+j)%k+1]if f.town==b.town and not f.kin then
local z
local l=f.vs or 0
if f.vq then
if q.day-f.vq>=21 then z='v_peace'end
elseif l==0 and f.rel>=30 then
if not f.vi then
local g=a.hash(q.seed,f.n or 1,f.s or 1,707)%qB
for C=0,qB-1 do if v.u>>(g+C)%qB&1==0 then g=(g+C)%qB;break end end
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
local H1,V,a,aZ,d,fs,s=Sim.coldEnv[5173]()
zOo[40]=function(b)return b.home and b.home.town==b.town and a.Town.isOpen(aZ.town(),b.home.plot)end
zOo[41]=function()local b=a.st.hero
local e={{'h',d(-12739)},{'s',d(-12740)}}
if not H1(b)then e[#e+1]={'note',d(-12741)}end
local dB=false
for k=48,55 do
local fq=fs(k)if b.books and b.books[k]then
dB=true
e[#e+1]=s.action('studybook',nil,k,a.Things.name(k),a.T(V.SK[V.SKBY[fq]][2])..' · '..(b.reading and b.reading[k]or 0))
elseif a.Things.has(k)then
dB=true;e[#e+1]=s.action('shelve',nil,k,a.Things.name(k),d(-12730))end
end
if not dB then e[#e+1]={'t',d(-12742)}end
e[#e+1]={'b',d(-4329),s.link('shop')}
return e
end
end
do
local E,H2,HQ,IR,P,W,a,aU,b2,bm,c2,c7,cB,cE,cy,d,dc,eS,eq,fW,fc,fg,gR,gf,h1,h4,hR,ib,iq,j3,jG,jp,kD,kZ,li,o3,p0,r6,s,wN,y,zU,zZz=Sim.coldEnv[5152]()
zOo[42]=function(c,z,ah,dD)local v,fi,bt,aO,ar,B,B,B,B,a6=ib(z)local m=a.year()if m<aO or m>ar then return 0 end
if v==1 then if not ah.food then return 0 end elseif v==5 then if not ah.med then return 0 end elseif not ah.goods then return 0 end
if z<18 then return ah.cls>=fi and 3+(c.id+z)%6 or 0 end
local bc=a6:match('h(%d)')if bc then return c.id%10==tonumber(bc)and 4 or 0 end
if zU(c,z,ah)then return 6+c.id%4 end
if ah.cls<fi or ah.cls==1 and v==4 then return 0 end
local eI=bt-(ah.cls==1 and 22 or ah.cls==2 and 6 or 0)if a6:find('S',1,true)then eI=eI+(ah.z==3 and 45 or ah.z==1 and-22 or 0)end
if a6:find('Z',1,true)and ah.z~=3 then eI=eI-40 end
if a6:find('E',1,true)then eI=eI+(ah.sea and 45 or-35)end
if a6:find('W',1,true)then local A=a.month();eI=eI+(A>=4 and A<=9 and 25 or-35)end
if(a.hash(c.id*97+z*13,5)%100+a.hash(c.id*89+z*7,dD)%100)//2>=eI then return 0 end
return 2+a.hash(c.id+z,dD+9)%4+(ah.cls>=3 and 2 or 0)end
zOo[43]=function(c,z)local ah=kZ(c)local B,B,B,B,B,f,B,B,B,a6=ib(z)local A=100
if z>=18 then
local bc=a6:match('h(%d)')if bc then A=c.id%10==tonumber(bc)and 80 or 145
else
local id=zU(c,z,ah)A=id and 65 or 85+a.hash(c.id*53+z,8)%31
if ah.cls==1 and not id then A=A*112//100 end
if a6:find('S',1,true)then A=A*(ah.z==3 and 60 or ah.z==1 and 160 or 100)//100 end
end
end
return P(1,a.px(f*A//100*ah.pay//100)),f
end
zOo[44]=function(c,z)
local f=c2(c,z)local B,B,B,B,B,B,B,B,gy,a6=ib(z)if z<18 then return P(1,f*55//100)end
if a6:find('h%d')then return P(1,f*8//10)end
if z==68 then return f*3//4 end
local r=c7().w[z]return P(1,f*(gy>0 and r and W(r*100//gy,20,100)or 100)//200)
end
zOo[45]=function()local b=a.st.hero
if b.jail or b.army or b.dead then return d(-4266)end
if a.st.min>=720 then return a.F(d(-465),a.clock(720))end
end
zOo[46]=function(c)local u,F,ah=c7(),{},kZ(c)if y.count(c,'market')==0 then return F end
local dD,m=gR(),a.year()for g=1,ah.cls+1 do
local z=18+a.hash(c.id*41+g*17,dD+3)%(eS-17)
for B=18,eS do
local B,B,B,aO,ar,f,B,B,gy,a6=ib(z)if a6:sub(1,1)=='k'and gy>=30 and not a6:find('h%d')and f>=200 and m>=aO and m<=ar+25 then break end
z=z>=eS and 18 or z+1
end
local j4=u.used[c.id*100+z]for B,D in ipairs(F)do j4=j4 or D==z end
if not j4 then F[#F+1]=z end
end
return F
end
zOo[47]=function(c,z,m,fP)local t=kD:get(z)local a0,aL=c2(c,z)local B,B,B,B,B,B,fU,L,gy,a6=ib(z)local sc,ci=bm(c,z),cy(z)local bC,bS=a6:sub(1,1)=='n',a6:find('b%d')hR(m,88)s.bold(16,m+5,a.T(t[1]),20)p0(m+7,j3(fU)..d(-4315)..j3(L)..d(-4316)..(z>=18 and(a0*5<=aL*4 and d(-4317)or a0*4>=aL*5 and d(-4318))or''),16)
if t[2]then jG(16,m+(s.big()and 23 or 27),a.T(t[2]),446)end
local r=ci and gy>0 and c7().w[z]s.text(16,m+58,(sc>0 and sc..d(-4319)or'')..(r and d(-4320)..r or ci and(h1(z)and d(-4321)or d(-4322))or''),16)
if ci and(bC or z==2)then s.btn(138,m+44,100,40,d(-4323),function()cB(iq(z))end)elseif sc>0 and not bS and not bC and z>1 and not fP and jp(c)then s.btn(138,m+44,100,40,d(-4324),function()cB(o3(c,z,true))end)end
if fP then return end
if ci and not bS then s.btn(241,m+44,114,40,d(-4325)..a.money(r6(c,z)),function()cB(HQ(c,z))end)end
if sc>0 then s.btn(358,m+44,112,40,d(-4326)..a.money(a0),function()cB(o3(c,z))end,true)end
end
zOo[48]=function()local c=E.town()local ah,u=kZ(c),c7()local O,k={},{0,0,0,0,0,0,0,0}for z=1,eS do
if bm(c,z)>0 or cy(z)then
local v=h4[z]:byte(1)-48
k[v]=k[v]+1
if v==zZz.nO0 then O[#O+1]=z end
end
end
local hV=dc(c)k[8]=#hV
if zZz.nO0==8 then O=hV end
local fU,L=fW()local eO,lX=fc()local fP=cE()local e={{'h',ah.goods and d(-4329)or d(-4330)},
{'s',d(-4331)..j3(fU)..'/'..j3(eO)..d(-4332)..j3(L)..'/'..j3(lX)..d(-4333)..a.money(c.biz)},{'img',94,function(B,B,m)for g=1,8 do s.btn(8+(g-1)%4*117,m+(g-1)//4*45,113,41,a.T(wN[g])..' '..k[g],function()zZz.nO0=g;s.page=1 end,nil,g==zZz.nO0)end
end}}if fP then e[#e+1]={'s',fP}end
if#O==0 then
e[#e+1]={'t',d(-4334)}
end
for B,z in ipairs(O)do
e[#e+1]={'img',93,function(B,B,m)if zZz.nO0==8 then IR(c,z,m,fP)else H2(c,z,m,fP)end end}end
return e
end
zOo[52]=function(c,z,gt)local b,u=a.st.hero,c7()local am=cE()if am then return am end
if bm(c,z)<=0 then return d(-4267)end
local f=c2(c,z)if b.cash<f then return d(-4268)end
local bS=h4[z]:match('b(%d)')if bS then
if tonumber(bS)<=u.bag then return d(-4269)end
elseif z==1 then
if b.stock>18 then return d(-471)end
elseif not gt then
if z==7 and aU(7)>0 then return d(-4270)end
am=gf(z)if am then return am end
end
local cQ=not gt and li(z)and aU(z)==0
a.pay('hero',{c.id,'biz'},f,'goods')u.b[c.id*100+z]=(u.b[c.id*100+z]or 0)+1
if bS then u.bag=tonumber(bS)elseif z==1 then b.stock=b.stock+2
elseif gt then u.loc[c.id*100+z]=(u.loc[c.id*100+z]or 0)+1;return d(-4271)else
local b8=aU(z)==0
b2(z)
local t=kD:get(z)if b8 and t.start then fg.fx(t.start,c)end
if cQ and h1(z)then return a.T(t[1])..d(-4272)end
end
end
zOo[53]=function(c,z)local b,u=a.st.hero,c7()
local am=cE()if am then return am end
if not cy(z)or h4[z]:find('b%d')then return d(-4273)end
local aC=r6(c,z)if c.biz<aC then return d(-4274)end
if z==1 then b.stock=b.stock-2 else eq(z)end
a.pay({c.id,'biz'},'hero',aC,'goods')u.b[c.id*100+z]=(u.b[c.id*100+z]or 0)-1
end
zOo[54]=function(av)if av then a.note(av)end end
zOo[75]=function(e,c,j)local g=y.at(c,j)if not g or not y.isOpen(c,j)or c.id~=a.st.hero.town then return end
local fA=g.tags or''
local v=fA:find('goods',1,true)and 2 or fA:find('food',1,true)and 1 or(fA:find('medicine',1,true)or fA:find('heal1',1,true))and 5
if v then e[#e+1]={'b',a.T(wN[v])..d(-4377),function()zZz.nO0=v;s.go('shop')end}end
if g.id=='market'or g.id=='paper'then e[#e+1]={'b',d(-4348),s.link('cars')}end
if g.id=='workshop'and c7().cars[1]then e[#e+1]={'b',d(-4345),s.link('garage')}end
end
end
do
local a,aV,wB=Sim.coldEnv[5127]()
zOo[49]=function(O,Q)if not O or#O==0 then return nil end
local N,oN=0,{}for j,z in ipairs(O)do
local r=aV.weight(wB:get(Q and Q..'_'..z or tostring(z)))oN[j]=r;N=N+r
end
if N<=0 then return nil end
local n=a.rnd(N)for j,r in ipairs(oN)do n=n-r;if n<=0 then return O[j]end end
return O[#O]end
end
do
local E,R,a,ee=Sim.coldEnv[5148]()
zOo[50]=function(f,i)i=i or{};i.pf,i.pn,i.ps,i.nm=f.f and true or false,f.n or 1,f.s or 1,f.name and f.name[2]or nil;return i end
zOo[51]=function(f,A)
local b,ax=a.st.hero,{}local a5=E.age()local function ad(g,k,as)if g~=A.palLast and(A.used[g]or 0)<(as or 2)then for B=1,k do ax[#ax+1]=g end end end
ad('fish',2,3);ad('drink',1);ad('blood',1,1);ad('alibi',a5<50 and 2 or 1,1)if b.home and b.home.town==b.town then ad('home',1,1)end
local Al=false
for B,D in ipairs(A.owed)do if D.k==2 and ee(D)==f then Al=true end end
if not Al then ad('money',3)end
if not f.wed and a5>=22 and a5<50 then ad('wed',3,1)end
if b.cash>=60*R then ad('bet',2,1)end
if b.cash>=2000*R or a5>=35 then ad('word',1,3)end
return ax[1]and a.Self.choose(ax,'pal')end
end
do
local C2,a=Sim.coldEnv[5128]()
zOo[56]=function(w)return a.T(C2[w>=95 and 6 or w>=80 and 5 or w>=60 and 4 or w>=40 and 3 or w>=20 and 2 or 1])end
end
do
local E,EP,G,S,a,ab,ag,bC,d,gs,n3,pK,rS,s,su,y=Sim.coldEnv[5165]()
zOo[58]=function(b)if b.name or not b.n then return b.name or{'02L','02L'}end
local i,e=ab.pairs({f=b.sex==2,n=b.n,s=b.s})return{i[1]..' '..e[1],i[2]..' '..e[2]}end
zOo[59]=function(l)return string.format('%02d.%02d.%d',l.day%28+1,l.day%336//28+1,l.y0+l.day//336)end
zOo[60]=function()local q,b=a.st,S()return{seed=q.seed,n=pK(b),c=y.pair(E.town()),cash=b.cash+b.bank,day=q.day,y0=q.y0}end
zOo[61]=function(i)return function()su(i)end end
zOo[62]=function()local H9=ag().slots
local b=a.st and a.st.hero
local cP=b and not b.dead
local e={{'h',d(-10038)}}for j=0,5 do
local l=j==0 and cP and rS()or H9[j]local bT,u=l and G(l.n)..', '..EP(l),{'g'}e[#e+1]={'s',(j==0 and d(-10039)or d(-10040)..j)..': '..(l and bT..' · '..G(l.c)..' · '..a.money(l.cash)or d(-10041))}
if l and not(j==0 and cP)then
u[2]={d(-10042),gs(d(-10043)..j..'?',d(-10044),d(-10042),su,{0,j})}
end
if cP and j>0 then
u[#u+1]={d(-10045),l and gs(d(-10046)..j..'?',bT..d(-10047),d(-10048),su,{1,j})or bC({1,j})}end
if l and(j>0 or not cP)then
u[#u+1]={d(-10049),gs(d(-10050),bT..d(-10051),d(-10049),su,{2,j})}end
if u[2]then e[#e+1]=u end
end
return e
end
zOo[64]=function()return a.keepFile('simkeep.txt',a.dump(ag()))end
zOo[65]=function(i)local j,o,g=i[2],ctx.storage,ag()local x='sim'..j..'.txt'local ay=g.slots[j]local kp=ay and ay.alt
if i[1]==1 then
local mm=ay and not kp or nil
if not(a.save()and a.writeFile(mm and x..'b'or x,a.saved()))then
a.note(d(-10034));return
end
local rl=rS()rl.alt=mm
g.slots[j]=rl
if not n3()then
g.slots[j]=ay
a.note(d(-10035));return
end
a.note(d(-10036)..j..'.')return
elseif i[1]==2 then
if j==0 then a.forget()else pcall(o.remove,o,x);pcall(o.remove,o,x..'b')end
g.slots[j]=nil
else
local U,l=pcall(o.read,o,kp and x..'b'or x)if not(j>0 and U and a.restore(l)or j==0 and a.load())then
a.note(d(-10037))
return
end
g.slots[0]=rS()s.home(S().dead and'dead'or'hero')end
if not n3()then a.note(d(-10035))end
end
end
do
local a=Sim.coldEnv[5151]()
zOo[63]=function(aa,fO)if not(ctx and ctx.storage)then return false end
local B,k,x=a.readFile(aa)local U=a.writeFile(x==aa..'b'and aa or aa..'b',fO..'\n#'..((k or 0)+1))if not U and a.Log then a.Log.err('save',aa..' write failed')end
return U
end
end
do
local Ah,Ax,CC,E,HK,X,a,ag,d,e5,s,t6,tY,y=Sim.coldEnv[5141]()
zOo[67]=function(e,Q,an,z,h,K)
if not a.Money then return end
local b=a.st.hero
local k=an-a.Money.own(Q,an)b.cash=b.cash+k
local am=X.can(X.by[z],nil,h)b.cash=b.cash-k
if not am then e[#e+1]=a.Money.creditRow(Q,an,function()return X.run(X.by[z],nil,h)and true or false end,K)end
end
zOo[68]=function(f)local o=y.condOf(f);return a.F(d(-882),o,a.T(CC[o]))end
zOo[69]=function(c,j)local b=a.st.hero
local g,f=y.at(c,j)if not g and f~=0 then return d(-915),d(-916)end
if not g then return d(-917),a.F(d(-918),a.money(y.land(c)))end
local cn,bk=y.stageOf(f),y.condOf(f)if bk==0 then return d(-919)..a.lower(a.T(g.name)),d(-920)end
local l
if cn==1 and a.Hall and a.Hall.selfSite(c,j)then l=d(-921)elseif cn==1 then l=a.F(d(-922),y.numOf(f))elseif cn==2 then l=d(-923)..tY(f)
elseif g.cap>0 then l=a.F(d(-924),y.numOf(f),g.cap)..tY(f)else l=a.F(d(-925),y.staff(c,j),g.jobs)..tY(f)end
local aU=y.ownerOf(f)if aU==2 then l=l..d(-926)elseif aU==1 then l=l..d(-927)end
if b.home and b.home.town==c.id and b.home.plot==j then l=l..d(-928)end
if b.job and b.job.town==c.id and b.job.plot==j then l=l..d(-929)end
return a.T(g.name),l
end
zOo[70]=function(e,c,j)local b=a.st.hero
local g,f=y.at(c,j)local gu=function()end
if not g or y.condOf(f)==0 or y.stageOf(f)==2 and y.ownerOf(f)~=2 then
do
local iS=ag.list[ag.by.hut]e[#e+1]={'b',d(-943),function()s.go('project',{t=c.id,at=j,home=true,who='hero'})end,
d(-837)..a.money(y.cost(c,iS)*45//100+(y.ownerOf(f)==2 and 0 or y.land(c))+(g and a.Hall.razeCost(c,g)or 0)),b.town~=c.id and d(-944)or nil}if g then e[#e+1]={'s',a.F(d(-945),a.money(a.Hall.razeCost(c,g)))}end
end
if not g and y.ownerOf(f)==2 then
local N=y.land(c)*4//5
e[#e+1]={'b',d(-946),function()s.go('biz_open',{at=j})end}e[#e+1]={'b',d(-947),function()s.ask(d(-948),a.money(N),d(-830),function()
if c.gov<N then return d(-949)end
a.pay({c.id,'gov'},'hero',N,'sale');c.plots[j]=0;y.touch(c);s.back()return a.F(d(-950),a.money(N))
end)end,a.money(N),b.town~=c.id and d(-944)or nil}end
return
end
local aU=y.ownerOf(f)local cP=b.home and b.home.town==c.id and b.home.plot==j
if aU==2 then
e[#e+1]={'r',d(-951),cP and d(-952)or a.money(y.yield(c,j))..d(-825)}
if not cP then e[#e+1]=e5('sell',nil,j,nil,a.money(y.price(c,j)*4//5))end
if g.cap>0 and not cP and y.isOpen(c,j)then e[#e+1]=e5('move_in',nil,j)end
elseif aU==0 and y.stageOf(f)~=1 then
e[#e+1]={'r',d(-953),a.money(y.price(c,j))}
local aP=a.Life and a.Life.why(c,j)if aP and#aP>0 then e[#e+1]={'s',a.F(d(-954),table.concat(aP,', '))}end
if g.cap>0 and y.isOpen(c,j)then
e[#e+1]=e5('rent',nil,j,d(-955),a.money(y.rentAt(c,j))..d(-825))
end
if g.cap>0 and g.cap<=8 and y.numOf(f)==0 and y.isOpen(c,j)then e[#e+1]=e5('buy_home',nil,j,d(-956),a.money(y.price(c,j)))Ah(e,'h',y.price(c,j),'buy_home',j,c.id*1000+j)else e[#e+1]=e5('buy',nil,j,nil,a.money(y.price(c,j)));Ah(e,'b',y.price(c,j),'buy',j,c.id*1000+j)end
end
end
zOo[71]=function(j)local q,b,c=a.st,a.st.hero,E.town()local aa,aF=Ax(c,j)local e={{'h',aa},{'t',a.Civic.ward(c,y.wardOf(j))..'. '..aF}}local g,f=y.at(c,j)if g and y.condOf(f)==0 then e[#e+1]={'note',HK(c,j,g)}end
local k=#e
if g and y.isOpen(c,j)then
for B,i in ipairs(X.list)do
if i.tag and X.place(i,j)==j and X.shown(i)then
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
t6(e,c,j)for B,a_ in ipairs(s.spotMore)do a_(e,c,j)end
if#e==k then e[#e+1]={'s',d(-958)}end
e[#e+1]={'b',d(-959),function()s.openWard(y.wardOf(j),j)end}
return e
end
end
do
local d,iL,jf,s,y=Sim.coldEnv[5146]()
zOo[72]=function(g)return jf:index(g.id)~=nil end
zOo[73]=function(e,c,j)
local g,f=y.at(c,j)if not g or g.cap==0 or y.condOf(f)==0 or y.stageOf(f)==1 then return end
if y.ownerOf(f)==2 then
e[#e+1]={'b',d(-1745),function()iL(c,j);s.go('house',{t=c.id,i=j,own=true})end}
else
e[#e+1]={'b',d(-1746),function()s.go('house',{t=c.id,i=j})end}end
end
end
do
local cT,d,s,y=Sim.coldEnv[5147]()
zOo[74]=function(e,c,j)
if not y.isOpen(c,j)then return end
local fA=y.at(c,j).tags or''if fA:find('ads',1,true)or fA:find('mail',1,true)then
e[#e+1]={'b',d(-2270),function()cT.view=nil;s.go('press')end}end
end
end
do
local a,ab,bD,bh,d,dD,f2,iZ,s,y=Sim.coldEnv[5155]()
zOo[76]=function(K,m1)local n=bh(a.st.seed,K,m1)return{f=n%5<2,n=n//5%12+1,s=n//60%16+1,age=30+n//960%41,tm=n//39360%4+1}
end
zOo[77]=function(c,j)local g,f=y.at(c,j)if not g or f>>16&3~=0 or f>>6&3==1 or f>>18&15==0 then return end
local K=c.id*1000+j
local p=bD(K,951)
p.key,p.d,p.i,p.t,p.k,p.ad=K,dD().o[K]or{},j,c,g,f2(c,j,f)return p
end
zOo[78]=function(e,c,j)local p=iZ(c,j)if p then e[#e+1]={'b',d(-6174)..ab.name(p),function()s.go('owner',j)end,(p.d.a or p.ad)and d(-6175)or nil}end
local g=y.at(c,j)local l=g and y.isOpen(c,j)and g.tags or''if l:find('bank',1,true)then
e[#e+1]={'b',d(-6176),s.link('bank')}e[#e+1]={'b',d(-6177),s.link('stock')}
elseif l:find('ads',1,true)then e[#e+1]={'b',d(-6178),s.link('press_man')}end
end
end
do
local ac,cV,ci,d,s,y=Sim.coldEnv[5156]()
zOo[79]=function(e,c,j)if ci(c,j)and y.stageOf(c.plots[j])~=1 and ac(c.id*1000+j)then
e[#e+1]={'b',d(-6826),cV(s.go,'biz_one',c.id*1000+j)}
end
end
end
do
local Dj,S,d,s,y=Sim.coldEnv[5157]()
zOo[80]=function(e,c,j)local g,f=y.at(c,j)if not g then return end
if g.id=='townhall'and y.isOpen(c,j)then e[#e+1]={'b',d(-5759),s.link('hall')}end
if y.ownerOf(f)==1 and y.isOpen(c,j)and S().mayor~=c.id and y.has(c,'office')and not Dj[g.id]then
e[#e+1]={'b',d(-7426),function()s.go('tbuy',j)end}end
end
end
do
local G,M,P,R,S,a,cF,d,fR,s,s_,y=Sim.coldEnv[5158]()
zOo[81]=function(e,c,j)local g=y.at(c,j)if not g or g.id~='court'and g.id~='police'or not y.isOpen(c,j)then return end
local q,b=a.st,S()e[#e+1]={'b',d(-7990),s.link('law')}
if g.id~='court'then return end
e[#e+1]={'s',d(-8053)}e[#e+1]={'b',d(-8054),function()
local k=a.rnd(s_.n)local o=s_:get(k)q.min,b.energy,b.did.jury=q.min+180,P(0,b.energy-8),q.day//7
fR('judge',{id='jury',lv=1,n=k,q=4,q2=5},function(bG)local N=M(c.gov,8*R*P(bG,25)//100)a.pay({c.id,'gov'},'hero',N,'jury')
a.note(G(o[1])..': '..cF(G(o[5]))..' '..(bG>=50 and d(-8055)or d(-8056))..' +'..a.money(N))
end)end,'3'..d(-8057),b.jail and d(-7955)or b.traits and b.traits.record and d(-8058)or b.did.jury==q.day//7 and d(-8059)or q.min+180>a.DAY and d(-466)or nil}
end
end
do
local P,X,a,bj,c3,d,hr,mW,nq,ua,y=Sim.coldEnv[5159]()
zOo[82]=function(c,z)local K=nq[z]if not K then return end
local k,cv=hr(c,K),P(1,y.count(c,z))local m=k//cv
return a.T(c3:get('left')[m<=0 and 1 or m<=3 and 2 or m<=7 and 3 or m<=14 and 4 or 5])end
zOo[83]=function(c,j)local f=c.plots[j]return f and f>0 and y.stageOf(f)==2 and y.ownerOf(f)~=2
end
zOo[84]=function(e,c,j)local g=y.at(c,j)if ua(c,j)then
e[#e+1]={'s',bj.gone(c)and d(-8169)
or y.ownerOf(c.plots[j])==1 and d(-8170)or d(-8171)}
e[#e+1]=mW(X.by.ruin_look,j)e[#e+1]=mW(X.by.ruin_sleep,j)end
local bm=g and bj.left(c,g.id)if bm then e[#e+1]={'r',a.T(c3:get('res')[nq[g.id]][2]),bm}end
end
end
do
local AQ,D4,G,J,S,a,ak,cy,d,da,dg,lC,s,tB,tj,ul,y,zZz=Sim.coldEnv[5160]()
zOo[85]=function(e,c,j)if not y.isOpen(c,j)then return end
local fA=' '..(y.at(c,j).tags or'')..' 'local b=S()if fA:find(' heal1 ',1,true)or fA:find(' heal2 ',1,true)then dg.aids(e,c)end
if fA:find(' heal2 ',1,true)then
for B,g in ipairs{'arm','leg'}do if cy(g)==1 then e[#e+1]=D4(c,g)end end
end
if fA:find(' sport ',1,true)or fA:find(' dance ',1,true)or fA:find(' drink ',1,true)then
e[#e+1]={'b',d(-8580),s.link('ring')}
end
if fA:find(' dance ',1,true)or fA:find(' show ',1,true)or fA:find(' drink ',1,true)or fA:find(' coffee ',1,true)or fA:find(' sport ',1,true)then
local c5=lC()e[#e+1]={'b',c5 and'«'..G(ak:get('names')[c5.nm])..'»: '..AQ(c5.f)or d(-8581),function()zZz.cj0=1;s.go('band')end}
end
if c.cap and fA:find(' office ',1,true)and not b.army then
local r=tB(J.natOf(c))e[#e+1]={'b',r and d(-8582)or d(-8583),function()
a.note(ul(r and true or false))end,r and''or a.money(y.wage(c,tj[da().mil or 1]))..d(-825)}end
end
end
do
local a,b5,d,k7,n8,pZ,s,y=Sim.coldEnv[5171]()
zOo[86]=function(c)
local Y=a.st.civ and a.st.civ.of
return Y and Y.c==c.id and a.st.hero.town==c.id and Y
end
zOo[87]=function(c,g,f)local aU=y.ownerOf(f)if aU==2 then return'hero'end
if n8(c)and(aU==1 or g.id=='church')then return'gov'end
end
zOo[88]=function(c,j)return c.rz and c.rz[j]end
zOo[89]=function(e,c,j)local g,f=y.at(c,j)if not g then return end
if y.condOf(f)==0 then
if y.ownerOf(f)==2 or n8(c)and y.ownerOf(f)==1 then
e[#e+1]={'b',a.F(d(-12681),a.money(pZ(c,g))),function()s.go('hall_raze',{t=c.id,i=j})end}end
end
if y.condOf(f)==0 or y.stageOf(f)==1 then return end
if g.cap==0 and a.House and a.House.drawn(g)then
e[#e+1]={'b',g.open and d(-12682)or d(-12683),function()s.go('house',{t=c.id,i=j})end}end
if b5.razing(c,j)then e[#e+1]={'s',a.F(d(-12639),c.rz[j][1])}
elseif k7(c,g,f)then
local aN={'g',{d(-1779),function()s.go('repair',{t=c.id,i=j})end}}if b5.canRaze(c,g,f,j)then aN[3]={d(-1781),function()s.go('hall_raze',{t=c.id,i=j})end}end
e[#e+1]=aN
end
end
end
do
local a,cc,d,v8,y,z2=Sim.coldEnv[5172]()
zOo[90]=function(c,j)local F={}local A,k,BZ=z2(j),cc(c,j),v8(c)local AH=a.Civic.wardInfo(c,y.wardOf(j)).prestige
if AH>=7 then F[#F+1]=d(-12685)elseif AH<=3 then F[#F+1]=d(-12686)end
if A>=8 then F[#F+1]=d(-12687)elseif A<0 then F[#F+1]=d(-12688)end
if k>=6 then F[#F+1]=d(-12689)elseif k<=-6 then F[#F+1]=d(-12690)end
if BZ>=8 then F[#F+1]=d(-12691)elseif BZ<=-8 then F[#F+1]=d(-12692)end
return F
end
end
do
local a,d,dR,vb,y=Sim.coldEnv[5176]()
zOo[91]=function(c,j)local l=a.st.self
if l and l.t==c.id and l.i==j then
if y.ownerOf(c.plots[j])~=2 or y.stageOf(c.plots[j])~=1 then a.st.self=nil;return end
return l
end
end
zOo[92]=function(e,c,j)local l=vb(c,j)if not l then return end
local q,b=a.st,a.st.hero
local dy=b.town~=c.id and d(-12797)or q.min+210>a.DAY and d(-12648)
or b.job and l.day==q.day and d(-12798)or b.energy<25 and d(-467)or nil
e[#e+1]={'b',d(-12799),function()dR(c,j)end,d(-12800),dy}
e[#e+1]={'s',a.F(d(-12801),l.left)}end
end
Sim.ov=zOo error('',0)
