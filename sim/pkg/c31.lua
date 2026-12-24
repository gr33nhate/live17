local zOo={}
do
local E,G,L,N,Q,V,a,aA,aF,ag,ai,am,aq,b5,bR,cG,d,d3,dH,dm,eS,gU,iJ,kV,mE,n1,oy,p,pM,q,s,tf=Sim.coldEnv[7982]()
zOo[1]=function(f,i)
local n,c,b,v=q(),a.st.hero,E.town(),a.st.day
if f==1 then b5[i//10]=i%10
elseif f==2 then n.pk=i
elseif f==3 then
if not aF(8+i*2,60,1)then return end
return dm(gU:get(8+i),{k=p(3)*9+p(6)*5+n.r//5,c=eS(b)})elseif f==4 then
if not aF(16,90,1)then return end
local r=ai(5)
am.push('sw3',{k=r,w=r,m=(6+ai(8)+eS(b)*5+(r==2 and 14 or 0))*Q})s.go('scene')elseif f==5 then
local e,g=gU:get(4)[n.pk],gU:get(5)[i]if#n.g<n.pk then return d(-10774)..n.pk..'.'end
if n.bd and v-n.bd<30 then return d(-10775).. 30-v+n.bd..'.'end
if not aF(35,240,1)then return end
local y,h=45+p(3)*9+p(6)*5+ai(41)-21-n.pk*5,G(e[1])..'. 'local we=V((y-20)//15,0,5)n.bd=v
if y>=30 and we==0 then
kV(6)h=mE('raid_try',10)and d(-10776)or d(-10777)
else
local aa=ai(100)<=V(58+pM()-e[3]+oy()//2-g[5]-kV()//4-(y<30 and 34 or 0)+p(6)*3,6,94)kV(25+n.pk*10)if aa then
local k=d3(e[2]*g[6]//10*(35+we*25)//100*(80+ai(40))//100*Q//10,n.pk~=2 and'biz'or nil)local cJ=k*2//(2+#n.g)if k>cJ then aA('hero',{b.id,'folk'},k-cJ,'crime')end
n.r=L(100,n.r+6+n.pk*4)for C,A in ipairs(n.g)do A.l,A.s=L(100,A.l+10),L(60,A.s+2)end
h=h..ag(d(-10778),aq(k),aq(cJ))else
iJ(10+ai(15))h=h..d(-10779)
if ai(2)==1 then h=h..tf(table.remove(n.g,ai(#n.g)))..d(-10780)end
end
if mE('armed',aa and 0 or 30)then h=h..d(-10781)end
end
n.pk=nil
n1({'{1}','{1}'},h)
return h
elseif f==6 then
local iB,gR=dH(b)if#n.g<1 and i~=3 then return d(-10782)end
if not aF(28,180,1)then return end
return dm(gU:get(6)[i],{bs=iB,f=pM()+oy()//2+(n.tf[b.id]or 0)//4-gR*(i==3 and 1 or 2)//2})
elseif f==8 then
local o=i.s*2*Q
if#n.g>=5 then return d(-10783)end
if n.r<5 then return d(-10784)end
if c.cash<o then return d(-10785)..aq(o)..'.'end
bR(o);n.g[#n.g+1]=i
return tf(i)..d(-7758)elseif f==9 then table.remove(n.g,i)elseif f==10 then
i=i*Q
if c.cash<i then return d(-10786)end
if not aF(0,30)then return end
aA('hero',{b.id,'biz'},i,'bet')local l=ai(100)if l<=6 then return ag(d(-10787),aq(d3(i,'biz')))end
if l>42 then n.nb=n.nb-i;return ag(d(-10788),aq(i))end
l=d3(i*24//10,'biz')n.nb=n.nb+l-i
return ag(d(-10789),aq(l),aq(l-i))elseif f==11 then
if n.ev==v then return d(-10790)end
if not aF(9,180)then return end
n.ev=v
return ag(d(-10791),aq(d3(7*Q,'biz')))elseif f==12 then n.ban=v+28
elseif f==15 then
if not aF(20,240)then return end
n.lm,n.ms=v,{t=b.id,p=v*31+b.id,r=(55+n.rk*15)*Q,k=1}
elseif f==16 then
local A=n.ms
if not A then return end
if i==4 or i==6 then A.k=i==4 and 2 or 1;return end
n.ms=nil
if i==1 then n.en=N(0,n.en-1);return d(-10792)end
return dm(gU:get(7)[i],{ms=A})elseif f==17 then
n.rk,n.oc,n.en=1,b.id,0
for C,g in ipairs(c.pp)do if g.town==b.id and g.rel then g.rel=N(0,g.rel-8)end end
elseif f==18 then n.rk=n.rk+1
elseif f==20 then if aF(20,180,true)then a.Echo.push('bg_1',{})end
elseif f==19 then i=gU:get(15)[i];s.ask(G(i[1]),G(i[2]),G(i[3]),cG(i[4],i[5]))end
end
zOo[2]=function(e,A,az,aU,f,i)local a3=cG(f,i)e[#e+1]={'img',62,function(t,h,m,r)a.Face.who(t,h+4,m+4,0.46,{f=A.f,n=A.n,s=A.n+3,age=20+A.s//2});s.bold(h+64,m+6,tf(A),20);s.text(h+64,m+34,az,16)
s.btn(h+r-132,m+9,132,44,aU,a3)end}end
end
do
local Ac,G,J,L,V,Z,a,a1,a6,af,cR,g1,jt,lp,mp,oW,rS,r_,tS,w,z9=Sim.coldEnv[7983]()
zOo[3]=function(b,nc)local o,u=w.scan(b),b.emp or 0
if o.jobs==0 then return 0 end
return(u*620+o.prod*u//o.jobs*400+o.trade*u//o.jobs*200)*nc//100
end
zOo[4]=function(k,l)local o=l.c
l.c=nil
local u=mp[rS[o[1]]]
local bO=a1.capital({nat=k})local oj=a.st.hero and jt(a.Hero.town())if o[1]=='rail'then
local b=a.st.towns[o[4]]local ae=b and bO and J.route(b.id,bO.id,'foot')if ae then for C,g7 in ipairs(ae.legs)do g7[4]=1 end end
J.graph,J.nets=nil,nil
if a.st.tl then for C,h in pairs(a.st.tl)do h.mm=nil end end
if b and oj==k then a.news(cR:get('n_rail')[3],a.st.hero.town,w.pair(b))end
return
end
l.d[o[1]]=a.year()if o[1]=='univ'and bO then w.build(bO,af.by.university,true,1)end
if oj==k then a.news(cR:get('n_'..o[1])[3],a.st.hero.town)end
w.touch(bO or a.st.towns[1])
end
zOo[5]=function(b,u)local al,dN=oW(b,u)b.bw={u[1],dN,al//dN+1}w.touch(b)end
zOo[6]=function(b)local z=b.bw[1]b.bw=nil
b.big=b.big or{}b.big[z]=a.year()local u=lp[r_[z]]if u[9]then w.build(b,af.by[u[9]],true,1)end
local X=a.st.civ and a.st.civ.of
if X and X.c==b.id then X.appr=V(X.appr+6,0,100)end
if a.Press and a.Press.note then a.Press.note('town',cR:get('t_'..z)[3],b.id,w.pair(b))else a.news(cR:get('t_'..z)[3],b.id,w.pair(b))end
w.touch(b)end
zOo[7]=function(bk,na,fb,b,p,bM)p=p or 10
if na>=fb then
a.pay(bk,{b.id,'folk'},fb,'upkeep')if p<10 and bM%4==0 then p=p+1 end
elseif bM%6==0 and p>0 then p=p-1 end
return p
end
zOo[8]=function()local q=a.st
if not q or not q.towns then return end
local c=q.hero
local oj=c and jt(a.Hero.town())local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if b.cap then
local k=jt(b)local l=Z(k)a1.stateAcc(b)l.li,l.lo,l.i,l.o=l.i,l.o,0,0
local cg,uF=l.r,g1()-(l.e or 0)local u,al,dN,ad=tS(k,l)if uF>0 then l.r,l.e=L(30,l.r+uF),g1()elseif b.state<0 or l.lo>l.li and b.state<l.li*100 then l.r=L(30,l.r+1)elseif l.r>2 and b.state>l.li*200 and not(u and b.state>=al)then l.r=l.r-1 end
if l.r~=cg and oj==k then
a.news(cR:get(l.r>cg and(uF>0 and'times'or'up')or'down'),c.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],l.r)end
if not l.c and u and b.state>=al then
l.c={u[1],dN,al//dN+1,ad and ad.id or b.id}if oj==k then
local ah=a.lower(G(cR:get('n_'..u[1])[1]))..(ad and' — '..w.name(ad)or'')
a.news(cR:get('start'),c.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],ah)end
end
end
if not b.bw and not(X and X.c==b.id)and a6(q.seed,b.id,a.year(),9702)%3==0 then
for C,u in ipairs(lp)do
if not Ac(b,u)then
local al=oW(b,u)if b.gov>=al*3//2 then z9(b,u)end
break
end
end
end
end
end
end
do
local G,N,V,a,aH,af,bU,bk,d,gZ,kh,mZ,na,oF,s,ue,w=Sim.coldEnv[7984]()
zOo[9]=function(b)local q=a.st
q.crews=q.crews or{}local R=q.crews[b.id]if not R then
R={}for p=1,4 do
local l=a.hash(q.seed,b.id,p,401)local f=p<=2 and 1 or p-1
local v=2+l%9
local mQ=l//7%10
R[p]={n=l//11%12+1,s=l//13%12+1,k=f,h=mQ,d=v,l=v*(aH:get(f)[6]+(9-mQ)*3)//100,x=v*aH:get(f)[7]*(10-mQ)//1000}
end
q.crews[b.id]=R
end
return R
end
zOo[10]=function(o)return a.People.name(o)..' · '..G(aH:get(o.k)[1])end
zOo[11]=function(o)local fw=(o.l+2*o.x)*10//N(1,o.d)return a.F(d(-10941),o.d,o.l,o.x)
..(o.d<3 and d(-10942)or fw<=2 and d(-10943)or fw<=6 and d(-10944)or d(-10945))end
zOo[12]=function(o,aI,W)return aI*aH:get(o.k)[3]//100*(100-(W and o.cut or 0))//100 end
zOo[13]=function(o,cH,q3)o.d=o.d+1
if cH then o.l=o.l+1 end
if q3 then o.x=o.x+1 end
o.cut=nil
end
zOo[14]=function(o)return a.rnd(100)<=aH:get(o.k)[6]+(9-o.h)*3 end
zOo[15]=function(o)return a.rnd(1000)<=aH:get(o.k)[7]*(10-o.h)end
zOo[16]=function(b,aw)return aw=='hero'and a.st.hero.cash or b.gov end
zOo[17]=function(b,aw)return aw=='hero'and'hero'or{b.id,'gov'}end
zOo[18]=function(b,f,g,j)if w.ownerOf(g)==2 then return not(a.Biz and a.Biz.of(b,j))end
return mZ(b)and w.ownerOf(g)==1
end
zOo[19]=function(f,o)return N(1,af.weeks(f)//3)*aH:get(o.k)[5]//100+1 end
zOo[20]=function(b,j,f,k)local g=b.plots[j]local aw=w.condOf(g)==0 and w.ownerOf(g)~=2 and mZ(b)and'gov'or kh(b,f,g)if not aw then return end
local o=gZ(b)[k]or gZ(b)[3]local al=bU.price(o,oF(b,f),aw=='hero')if na(b,aw)<al then a.note(aw=='hero'and d(-10948)or d(-10949));return end
if w.condOf(g)>0 and w.stageOf(g)~=2 then w.close(b,j,'razed')end
a.pay(bk(b,aw),{b.id,'folk'},al,'build')if b.rp then b.rp[j]=nil end
local c=a.st.hero
if c.home and c.home.town==b.id and c.home.plot==j then c.home=nil end
local cH=bU.late(o)b.rz=b.rz or{}
b.rz[j]={ue(f,o)+(cH and 1+a.rnd(2)or 0),k,cH,w.ownerOf(g)==2 or nil}local X=mZ(b)local sF=f.cat=='care'or f.id=='church'or f.id=='park'if X and w.ownerOf(g)~=2 then
X.appr=V(X.appr-(sF and 6 or 1),0,100)a.news({'2h6','2h6'},b.id,w.pair(b),f.name)
end
a.note(a.F(d(-10951),a.People.name(o),ue(f,o)))while s.stack[#s.stack]and(s.stack[#s.stack][1]=='house'or s.stack[#s.stack][1]=='repair')do s.back()end
end
zOo[21]=function(e,b,aI,dU,EV,aw)
for k,o in ipairs(gZ(b))do
e[#e+1]={'b',(dU==k and'[x]  'or'[  ]  ')..bU.crewName(o),function()EV(k)end,a.money(bU.price(o,aI,aw=='hero'))}e[#e+1]={'s',G(aH:get(o.k)[2])..' '..bU.fame(o)..(aw=='hero'and o.cut and a.F(d(-10964),o.cut)or'')}
end
local o=gZ(b)[dU]if o then e[#e+1]={'b',a.F(d(-10965),a.People.name(o)),function()s.go('crew',{t=b.id,n=dU})end}end
end
end
do
local a,it=Sim.coldEnv[7985]()
zOo[22]=function()local q=a.st
if not q or not q.hero then return end
local x7,b8=q.lpx or 10000,q.lwx or 10000
local g,r=q.px or 10000,q.wx or 10000
q.lpx,q.lwx=g,r
local sP,sR=(g-x7)*1000//x7,(r-b8)*1000//b8
if sP>=30 or sP<=-10 then
a.news({'2hz','2hz'},0,it.pct(sP),it.pct(sR))
end
end
end
do
local T,U,_,a,aP,bz,cQ,c_,d,eZ,nQ,s,xS=Sim.coldEnv[7986]()
zOo[23]=function(z,g)local c=a.st.hero
c.keeps=c.keeps or{}if c.keeps[z]then return end
c.keeps[z]={day=a.st.day,town=c.town,status=1,gen=0,who=g and{n=g.n,s=g.s,f=g.f,name=g.name}or nil}
a.news({'2iL','2iL'},0,c_[z])end
zOo[24]=function(ax,c)c.books=ax.books
for j,l in pairs(ax.keeps or{})do
if l.status==1 then
c.keeps=c.keeps or{}c.keeps[j]={day=l.day,town=l.town,status=1,gen=l.gen+1,who=l.who}
end
end
end
zOo[25]=function(c,z)local l=c.keeps and c.keeps[z]return l and l.status==1 and l
end
zOo[26]=function(c,g)for C,p in ipairs(c.pp)do if g==p and g.town==c.town then return true end end
end
zOo[27]=function(c,b,j,h)if not h or not nQ(c,h.id)then return d(-11031)end
if h.to then
if not bz(c,h.to)then return d(-11032)end
elseif b.biz<cQ(h.id)then return d(-11033)end
end
zOo[28]=function(c,b,j,h)local l=nQ(c,h.id)if h.to then
l.status=3
a.Memory.remember(h.to,'help')h.to.rel=math.min(100,h.to.rel+12);a.Self.mark('generous')return d(-11034)end
l.status=2
a.pay({b.id,'biz'},'hero',cQ(h.id),'sale')
a.Mind.change(c,5)return a.T(c_[h.id])..' +'..a.money(cQ(h.id))end
zOo[29]=function(j,g)local h={id=j,to=g}local aU=g and d(-11035)or d(-823)return{'b',g and _.name(g)or aU,function()s.ask(aU..'?',a.T(c_[j])..' · '..(g and _.name(g)or a.money(cQ(j))),aU,function()
local C,dL=T.run(T.by.souvenir,nil,h)return dL
end)end,not g and a.money(cQ(j))or nil,T.can(T.by.souvenir,nil,h)}end
zOo[30]=function(i)return a.F(d(-11042),a.T(c_[i.i]))end
zOo[31]=function()aP.fx({energy=-20});return d(-11044)end
zOo[32]=function()if a.st.hero.energy<20 then return d(-11045)end end
zOo[33]=function(i)local g=a.Secret.find({uid=i.uid})if g then g.rel=math.max(0,g.rel-4)end
return d(-11047)end
zOo[34]=function(i)
local g=i.uid and a.Secret.find({uid=i.uid})if not g or g.town~=a.st.hero.town or g.rel<40 then return d(-11048)end
end
zOo[35]=function(i)local l=nQ(a.st.hero,i.i)if l then l.status=4;a.Mind.change(a.st.hero,6)end
return d(-11050)end
zOo[36]=function(c,b,j,k)if not k or not eZ(k)or not a.Things.has(k)or c.books and c.books[k]then return d(-11052)end
end
zOo[37]=function(c,b,j,k)
a.Things.take(k);c.books=c.books or{};c.books[k]=true
return a.Things.name(k)..d(-11053)end
zOo[38]=function(c,b,j,k)if not k or not eZ(k)or not(c.books and c.books[k])then return d(-11055)end
end
zOo[39]=function(c,b,j,k)local eX=eZ(k)local jp=U.learn(eX,3,'book')c.reading=c.reading or{};c.reading[k]=(c.reading[k]or 0)+1
a.Mind.change(c,-4)return a.T(U.SK[U.SKBY[eX]][2])..' +'..jp..d(-11056)end
zOo[40]=function(c,k)return(c.reading and c.reading[k]or 0)>=3 end
zOo[41]=function(c,b,j,h)if not h or not xS(c,h.id)or not bz(c,h.p)then return d(-11058)end
if(h.p.discuss or 0)>a.st.day then return d(-11059)end
end
zOo[42]=function(c,b,j,h)local g,eX=h.p,eZ(h.id)local l,k,a4=U.roll({s={4,5},sk=eX,p=g,dom='social'},'book'..h.id)g.discuss=a.st.day+7
if l>=0 then
g.rel=math.min(100,g.rel+6);a.Memory.remember(g,'studyGroup');U.learn(eX,3,'teacher')else a.Mind.change(c,2)end
return U.say(l,k,a4)end
zOo[43]=function(e,g)local c=a.st.hero
if not c.reading or g.town~=c.town then return end
for k=48,55 do
if xS(c,k)then e[#e+1]=s.action('booktalk',nil,{id=k,p=g},a.Things.name(k),d(-11064))end
end
end
end
do
zOo[44]=function(c)local k,jg=0,false
for C,g in ipairs(c.pp)do
if g.town==c.town then k=k+1;jg=jg or g.kin or g.mate end
end
return 1+math.min(2,k)+(jg and 2 or 0)+(c.job and c.job.town==c.town and 1 or 0)+((c.fame and c.fame[c.town]or 0)>=20 and 1 or 0)+(c.cash+c.bank>=1000 and 1 or 0)
end
end
do
local E,L,V,a,aP,af,bU,d,s,tR,tU,up,w,zZz=Sim.coldEnv[7989]()
zOo[45]=function(b,f,K)local q,c=a.st,a.st.hero
local aw,o=zZz.S0.who,zZz.S0.c>0 and bU.crews(b)[zZz.S0.c]
local dZ=aw=='hero'and tU(b)and w.land(b)or 0
local ax=zZz.S0.at and b.plots[zZz.S0.at]~=0 and w.at(b,zZz.S0.at)local CD=ax and bU.razeCost(b,ax)or 0
K=K+CD
if bU.purse(b,aw)<K+dZ then a.note(aw=='hero'and d(-995)or d(-6565));return false end
if ax and w.condOf(b.plots[zZz.S0.at])>0 then w.close(b,zZz.S0.at,'razed')end
if ax and b.rp then b.rp[zZz.S0.at]=nil end
local j=w.build(b,af.by[f.id],false,aw=='hero'and 2 or nil,zZz.S0.at)if not j then a.note(d(-11082));return false end
if dZ>0 then a.pay('hero',{b.id,'gov'},dZ,'land')end
a.pay(bU.acc(b,aw),aw=='hero'and{b.id,'biz'}or{b.id,'folk'},K,'build')local dN=o and af.weeks(f)*bU.KIND:get(o.k)[5]//100 or 255
local cH=o and bU.late(o)if cH then dN=dN+2+a.rnd(3)end
b.plots[j]=b.plots[j]&~(255<<8)|V(dN,1,255)<<8
aP.setWall(b,j,zZz.S0.w)if f.cap>0 or f.id=='offices'then q.plans=q.plans or{};q.plans[b.id*1000+j]={k=af.by[f.id],r=up(f)}end
if o then bU.done(o,cH)else q.self={t=b.id,i=j,left=af.weeks(f)*10}end
if aw=='hero'then a.Legacy.site(b,j,f)end
if zZz.S0.biz and a.Biz.start then a.Biz.start(b,j)end
local X=aw=='gov'and bU.mayorHere(b)if X then X.appr=L(100,X.appr+3)end
w.touch(b)a.note(o and a.F(d(-11083),a.People.name(o),af.weeks(f)*bU.KIND:get(o.k)[5]//100)
or a.F(d(-11084),q.self.left))s.back();s.back()return true
end
zOo[46]=function(b,j)return tR(b,j)~=nil end
zOo[47]=function(b,j)local q,c=a.st,a.st.hero
local n=tR(b,j)if not n then return end
n.left=n.left-1
n.day=q.day
q.min=q.min+210
E.fx({energy=-E.tire(22,true),food=-12})if n.left%3==0 then E.fx({health=-1},'tired')end
if n.left<=0 then
q.self=nil
b.plots[j]=b.plots[j]&~(255<<8)|1<<8
a.note(d(-11108))else a.note(a.F(d(-11109),n.left))end
end
end
do
local U,_,a,a7,d,eU,n7=Sim.coldEnv[7990]()
zOo[48]=function(c)
local t9=(c.burnout or 0)>=60 and-10 or 0
for j=1,3 do
local g=a7.member(c,j)if g then
local x=g.rs
t9=t9+a.clamp((g.rel+(x and x.tr-x.rs or 0)-20)//12,-6,6)*(j==1 and 2 or 1)end
end
return t9+a.School.support(c)end
zOo[49]=function(c,b,Y)Y=Y or a.st.day
local B=c.job
local x=eU(B)if not x or B.town~=b.id or B.trained==Y then return end
B.trained=Y
if not c.firstShift then c.firstShift=Y;a.Archive.keep(1)end
c.trades=c.trades or{}local l=c.trades[x]or{days=0}c.trades[x]=l;l.days=l.days+1
local u=n7:get(x)[l.pick]
if u and l.days%6==0 then U.learn(u[2],2,'teacher')end
if c.town~=b.id then return end
B.team=B.team or{}if B.intro and B.intro>a.st.day then return end
local ff={}for j=1,3 do local g=a7.member(c,j);if g then ff[g]=true end end
for j=1,3 do
if not a7.member(c,j)then
local bz
for C,g in ipairs(c.pp)do
if g.work==B.plot and g.town==b.id and g.age>=16 and not ff[g]and not g.kin and not g.mate then bz=g;break end
end
if not bz and#c.pp<_.MAX()then bz=_.chance(b,B.plot,100)end
if bz and bz.work==B.plot then
B.team[j]=a.Memory.id(bz)
if j==3 then local xb=a.Memory.feel(bz);xb.rs=math.min(100,xb.rs+15)end
end
B.intro=a.st.day+2
return
end
end
B.intro=a.st.day+28
end
zOo[50]=function(c,b,j,k)local B=c.job
local x=eU(B)if not x or b.id~=B.town or not n7:get(x)[k]then return d(-11142)end
local l=c.trades and c.trades[x]if not l or l.days<12 then return d(-11143)end
if l.pick==k then return d(-11144)end
if l.next and l.next>a.st.day then return a.F(d(-11145),l.next-a.st.day)end
end
zOo[51]=function(c,b,j,k)local x=eU(c.job)local l=c.trades[x]l.pick,l.next=k,a.st.day+84
return a.T(n7:get(x)[k][1])..d(-11147)
end
zOo[52]=function(c,b,j,k)if not k or not a7.member(c,math.min(3,k))or c.job.town~=b.id then return d(-11155)end
if(c.teamNext or 0)>a.st.day then return d(-11156)end
end
zOo[53]=function(c,b,j,k)local g=a7.member(c,math.min(3,k))c.teamNext=a.st.day+7
local A=a.Memory
if k==4 then
A.remember(g,'betray');g.rel=math.max(0,g.rel-20)a.Secret.add('betray',b.id,g);a.Self.mark('faithless')a.Mind.change(c,-8);c.hasRec=true
return d(-11157)
end
if k==2 then
A.remember(g,'stood');g.rel=math.min(100,g.rel+10);a.Self.mark('loyal');a.Mind.change(c,4)return d(-11158)end
local l,aY,a4=U.roll({s={5,10},sk=k==1 and'teach'or'talk',p=g,dom='work',d=A.feel(g).rs//3},'team'..k)
if l>=0 then
g.rel=math.min(100,g.rel+8);local pZ=A.feel(g);pZ.tr=math.min(100,pZ.tr+8)if k==1 then local u=a7.spec(c);U.learn(u and u[2]or'lead',4,'teacher')else pZ.rs=math.max(0,pZ.rs-25)end
else a.Mind.change(c,4)end
return(l<0 and d(-11159)or k==1 and d(-11160)or d(-11161))..'\n'..U.say(l,aY,a4)
end
end
do
local a,ag,d,o1,uB=Sim.coldEnv[7994]()
zOo[54]=function(f)return f.style and a.T(uB[f.style][1])or d(-11402)end
zOo[55]=function(f)local u=uB[f.style]if not u or f.away or ag.age(f)>=18 or(f.review or 0)>a.st.day then return end
f.review=a.st.day+336
f.bond=a.clamp(f.bond+u[3],0,100)
f.lv=math.min(60,(f.lv or 5)+u[4])if ag.age(f)>=4 then ag.lift(f,u[2])end
a.Mind.change(a.st.hero,f.style==2 and 6 or f.style==5 and-6 or 0)end
zOo[56]=function(r,j,p)if not r then return 0 end
if j=='sp'and(not p or not p.uid or p.uid~=r.partner)then return 0 end
return r[j]or 0
end
zOo[57]=function(j)local r,p=a.st.hero.testament,ag.mate()local fe=0
if r then for C,z in ipairs(ag.heirs())do fe=fe+o1(r,z,p)end end
if fe==0 then return 1,1 end
return o1(r,j,p),fe
end
zOo[58]=function(c,aN,k,v)if k==v then return end
local function jw(y)return y-(y//v*k+(y%v)*k//v)end
a.pay('hero',{aN,'folk'},jw(c.cash),'estate')a.pay('bank',{aN,'folk'},jw(c.bank),'estate')end
end
do
local G,a,aP,d,mx,nd,q6=Sim.coldEnv[7995]()
zOo[59]=function(b)return{day=a.st.day,who=aP.name(),town=b.id}end
zOo[60]=function(b,z,hR,al)local l=nd(b)l.id,l.cost,l.base,l.after,l.pop=z,al,q6(hR),q6(a.Civic.scales(b)),G.pop(b)mx(b,'chron',l,8)mx(a.st,'sites',{town=b.id,who=l.who,day=l.day,id=z},32)
end
zOo[61]=function(b,j,f)local c=a.st.hero;c.built=(c.built or 0)+1
local l=nd(b)l.kind,l.plot=f.id,j
mx(a.st,'sites',l,32)end
zOo[62]=function(l)mx(a.st,'reports',l,12)end
zOo[63]=function(l)local aN=G.name(a.st.towns[l.town])if l.id then
return aN..' · '..a.Civic.projectName(l.id),a.F(d(-11438),
l.who,l.elapsed,l.pop,l.people,table.concat(l.after,' / '),table.concat(l.follow,' / ')),l.town
end
return aN..d(-11439),a.F(d(-11440),a.money(l.cash),l.w-l.e,l.w,l.who),l.town
end
zOo[64]=function(l)return a.st.y0+l.day//336 end
zOo[65]=function(ax,c,dq)local v=ax.dead
mx(a.st,'heritage',{who=aP.name(ax),person=not ax.name and ax.n and{n=ax.n,s=ax.s,f=ax.sex==2}or nil,day=v.day,age=v.age,town=v.town,cause=v.cause,cash=ax.cash+ax.bank,shifts=ax.shifts,rank=a.Self.class(ax),debt=ax.debt},16)
c.debt=ax.debt
local k=0
for C,g in ipairs(ax.pp)do
local A=a.Memory.last(g)if A and not g.kin and not g.mate and g.age+dq<80 and k<3 and#c.pp<a.People.MAX()then
local jq=false
for C,p in ipairs(c.pp)do if p==g then jq=true end end
if not jq then
g.age,g.rel,g.last=g.age+dq,A.k=='refuse'and 8 or 40,a.st.day
A.family=true
c.pp[#c.pp+1]=g
k=k+1
end
end
end
end
end
do
local AV,Ex,G,L,N,O,_,a,aH,aU,be,d,jq,rH,s=Sim.coldEnv[7997]()
zOo[66]=function(f)return aH[f]and aH[f][1]or{'?','?'}end
zOo[67]=function(q)for C,g in ipairs(q.hero.pp)do
local ax=g.memory
if ax then
local A=O.last(g)if not g.mem and ax.kind and ax.day then
local u=aH[ax.kind]A={k=ax.kind,d=ax.day,w=u and u[2]or 50}g.mem={A}end
if A and A.k==ax.kind and A.d==ax.day then
if ax.used then A.u=A.k=='refuse'and'peace'or'ref'end
A.cold,A.family=ax.cold,ax.family
end
g.memory=nil
end
end
end
zOo[68]=function(c,g)for C,p in ipairs(c.pp)do if g==p then return true end end
end
zOo[69]=function(c,b,j,g)if not jq(c,g)or g.town~=b.id then return d(-11500)end
if(g.helpDay or-336)+336>a.st.day then return d(-11501)end
if c.cash<200 then return d(-11502)end
end
zOo[70]=function(c,b,j,g)a.pay('hero',{b.id,'folk'},200,'gift')g.rel,g.last,g.helpDay=math.min(100,g.rel+12),a.st.day,a.st.day
O.remember(g,'help')a.Self.deed('generous');a.Self.mark('loyal')
return _.name(g)..d(-11503)end
zOo[71]=function(c,b,j,g)if not jq(c,g)or g.town~=b.id then return d(-11500)end
if g.age>17 or g.kin then return d(-11505)end
if g.edu then return d(-11506)end
if c.cash<4000 then return d(-11507)end
end
zOo[72]=function(c,b,j,g)
a.pay('hero',{b.id,'gov'},4000,'gift')g.edu,g.rel,g.last=1,L(100,g.rel+20),a.st.day
O.remember(g,'study')a.Self.deed('generous');a.Rep.add('intel',5,true);a.Rep.add('church',3)return _.name(g)..d(-11508)
end
zOo[73]=function(c)return a.Self.class(c)<=2 end
zOo[74]=function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
for C,g in ipairs(c.pp)do
local P=g.mem
if P then
for j=#P,1,-1 do
local A=P[j]
if A.w<90 then A.w=A.w-5 end
if A.w<60 and q.day-A.d>3*336 or A.w<=0 then table.remove(P,j)end
end
end
local x=g.rs
if x then x.fe=N(0,x.fe-3);x.rs=N(0,x.rs-2)end
local b=q.towns[g.town]if g.edu==1 and g.age>=21 and b then
for C,z in ipairs(rH)do
local bn
for j=1,#b.plots do local f=G.isOpen(b,j)and G.at(b,j);if f and f.id==z then bn=j;break end end
if bn then
g.edu,g.work=2,bn
be({'2pw','2pw'},0,_.full(g),G.at(b,bn).name,G.pair(b))break
end
end
end
end
end
zOo[75]=function(b,bg)local R={}for j=1,#b.plots do
local f=G.isOpen(b,j)and G.at(b,j)
if f and f.cap>0 then R[#R+1]=j end
end
if#R==0 then return end
local g
for He=1,6 do
g=_.chance(b,R[a.rnd(#R)],100,true)if g then break end
end
if g and bg then g.age=bg;if bg<18 then g.work=0 end end
return g
end
zOo[76]=function(k)return k>=70 and d(-11518)or k>=40 and d(-11519)or k>=15 and d(-11520)or d(-3965)end
zOo[77]=function(e,g)if g.rs then
for C,v in ipairs(AV)do
local k=g.rs[v[1]]or 0
if k>=15 then e[#e+1]={'r',a.T(v[2]),Ex(k)}end
end
end
if g.mem and#g.mem>0 then
e[#e+1]={'s',d(-11521)}for C,A in ipairs(g.mem)do e[#e+1]={'t',(a.st.y0+A.d//336)..' · '..a.T(aU(A.k))..(A.u and d(-11522)or'')}end
end
local A=O.last(g)if A then
if A.family then e[#e+1]={'s',d(-11523)}end
if A.k=='refuse'then
e[#e+1]={'s',A.u=='peace'and d(-11524)or d(-11525)}
elseif A.u=='ref'then e[#e+1]={'s',d(-11526)}end
end
if g.town==a.st.hero.town then
e[#e+1]=s.action('help_friend',nil,g,nil,d(-11527))if g.age<=17 and not g.kin and not g.edu then e[#e+1]=s.action('pay_school',nil,g,nil,d(-11528))end
end
end
zOo[78]=function(g)local c=a.st.hero
if g.uid and c.inc then
for C,i in ipairs(c.inc.wait)do if i.uid==g.uid then return true end end
end
if g.uid and(g.uid==c.pupil or g.uid==c.mentor or g.grad and not g.grad.result)then return true end
for C,A in ipairs(g.mem or{})do if A.w>=80 then return true end end
for C,D in ipairs(c.prom or{})do if a.Secret.find(D.w)==g then return true end end
for C,D in ipairs(c.sec or{})do if not D.pub and a.Secret.find(D.w)==g then return true end end
for C,kq in pairs(c.job and c.job.team or{})do if kq==g.uid then return true end end
return c.arc and c.arc.uid and c.arc.uid==g.uid
end
end
do
local O,R,U,a,aP,al,d=Sim.coldEnv[7998]()
zOo[79]=function(c)O.change(c,-16,-5);aP.fx({mood=5,energy=10})return d(-11530)
end
zOo[80]=function(c,b,j,k)local u=R[k]if al(u)>0 then a.pay('hero',{b.id,'biz'},al(u),'hobby')end
c.hobbies=c.hobbies or{}local bV=(c.hobbies[k]or 0)+1
c.hobbies[k]=bV
if k==11 then
c.visited=c.visited or{};c.visited[b.id]=true
a.Archive.keep(6)local g=a.Memory.meet(b,20+a.rnd(35))if g then g.rel=math.max(20,g.rel)end
end
O.change(c,-u[4],-1)aP.fx({mood=4})
local kR=U.learn(u[2],2)local dL=a.T(u[1])..' · '..a.T(U.SK[U.SKBY[u[2]]][2])..' +'..kR
if bV%5==0 then
local l,aY,a4=U.roll({s={u[5],6},sk=u[2],d=5},'hobby'..k)if l>=0 then
if k==1 or k==2 or k==9 then
c.stock=c.stock+3;dL=dL..d(-11548)
elseif k==4 then aP.fx({health=3});dL=dL..d(-11549)elseif k==3 or k==8 then
local g=a.Memory.meet(b,18+a.rnd(40))if g then g.rel=25;dL=dL..' · '..a.People.name(g)end
else
a.Self.fame(b.id,2);a.Rep.add(k==7 and'press'or'intel',2,true)
dL=dL..d(-11550)end
end
dL=dL..'\n'..U.say(l,aY,a4)end
return dL
end
end
do
local _,a,d,s,zw=Sim.coldEnv[7999]()
zOo[81]=function(c,aG)if c.energy<15 or a.st.min+aG>a.DAY then return false end
c.energy,a.st.min=c.energy-6,a.st.min+aG
return true
end
zOo[82]=function(k)local g=_.get()g.target,g.met=k,nil
end
zOo[83]=function()s.sum(d(-11390),d(-11580),100000000,d(-11456),zw)
end
zOo[84]=function(f,R)local g=_.get()for j,k in ipairs(R)do if k==g[f]then g[f]=R[j%#R+1];break end end
end
end
do
local a=Sim.coldEnv[8000]()
zOo[85]=function()local B=a.st.hero.job
local f=B and a.Town.at(a.st.towns[B.town],B.plot)return f and f.id
end
end
do
local D9,G,U,_,a,d,eU,hj,s,th,uA=Sim.coldEnv[8001]()
zOo[86]=function(c,g)if g and g.town==c.town then for C,p in ipairs(c.pp)do if g==p then return true end end end
end
zOo[87]=function(g)local b=a.st.towns[g.town]if not g.work or g.work<=0 or not G.isOpen(b,g.work)then return end
local f=G.at(b,g.work).id
for C,u in ipairs(U.SK)do
if(' '..u[3]..' '):find(' '..f..' ',1,true)then return u[1]end
end
return'lead'end
zOo[88]=function(c,g)local eX=eU(g)if not eX or g.course then return end
g.lessons=(g.lessons or 0)+1
if g.lessons==3 then
c.mentor=a.Memory.id(g);a.Memory.remember(g,'guide')
a.news({'2t-','2t-'},0,_.full(g))end
if g.uid and c.mentor==g.uid then U.learn(eX,2,'teacher')end
end
zOo[89]=function(c)local u=a.Career.spec(c)if u then return u[2]end
local ar
for C,n in ipairs(U.SK)do if not ar or U.sk(n[1])>U.sk(ar)then ar=n[1]end end
if c.job and U.sk(ar)<20 then return eU({town=c.job.town,work=c.job.plot})or ar end
return ar
end
zOo[90]=function(c,g)if not D9(c,g)or g.age<16 or g.mate or g.kin then return d(-11776)end
if g.uid and c.mentor==g.uid then return d(-11777)end
if g.grad then return d(-11778)end
local p=uA(c)if p and p~=g then return d(-11779)end
if g.rel<20 then return d(-11780)end
if not g.course and U.sk(hj(c))<20 and c.skill<35 then return d(-11781)end
if(c.teachNext or 0)>a.st.day then return d(-11782)end
end
zOo[91]=function(c,b,j,g)c.pupil=a.Memory.id(g);c.teachNext=a.st.day+7
local i=g.course or{n=0,sk=hj(c)}g.course=i;i.n=i.n+1
U.learn('teach',2)g.rel=math.min(100,g.rel+3)if i.n==5 then
g.grad={sk=i.sk,level=math.max(10,math.max(U.sk(i.sk),c.skill)//2),due=a.st.day+84}
g.course=nil;c.pupil=nil;U.cnt('taught');a.Memory.remember(g,'taught')return d(-11784)end
return a.T(U.SK[U.SKBY[i.sk]][2])..' · '..i.n..'/5'
end
zOo[92]=function(i)local g=a.Secret.find({uid=i.uid})if g and g.grad and not g.grad.result then return g end
end
zOo[93]=function(i,k)local g=th(i)if not g then return d(-11785)end
local t=g.grad
local l,aY,a4
if k==1 then l,aY,a4=U.roll({s={11,5},sk='talk',p=g,dom='work',d=(g.rs and g.rs.rs or 0)//2},'pupil'..i.uid)end
if k==1 and l>=0 then
t.result=1
a.Memory.remember(g,'partners');a.Rep.add('biz',5,true)return d(-11786)..'\n'..U.say(l,aY,a4)
elseif k==2 then
t.result=2
U.learn(t.sk,6,'teacher');a.Self.mark('modest');g.rel=math.min(100,g.rel+8)return d(-11787)end
t.result=3;a.Memory.remember(g,'wronged')g.rel=math.max(0,g.rel-15)
return d(-11788)..(k==1 and'\n'..U.say(l,aY,a4)or'')end
zOo[94]=function(i)local g=th(i)if not g then return d(-11790)end
local t=g.grad
return a.T(U.SK[U.SKBY[t.sk]][2])..' · '..t.level..'. '..(t.level>U.sk(t.sk)and
d(-11791)or
d(-11792))end
zOo[95]=function(c)local k=0
for C,g in ipairs(c.pp)do
if g.town==c.town and g.grad then
if g.grad.result==1 then k=k+5 elseif g.grad.result==3 and(g.rs and g.rs.rs or 0)>0 then k=k-5 end
end
end
return a.clamp(k,-10,10)end
zOo[96]=function(e,g)local c=a.st.hero
if g.uid and c.mentor==g.uid then e[#e+1]={'s',d(-11804)}
elseif g.grad then e[#e+1]={'r',a.T(U.SK[U.SKBY[g.grad.sk]][2]),tostring(g.grad.level)}elseif not(g.kin or g.mate)and g.age>=16 then
e[#e+1]=s.action('trainPupil',nil,g,nil,g.course and g.course.n..'/5'or nil)end
end
end
do
local L,N,Q,_,a,aH,aR,bd,d,eb,iQ,jR,l1,lK,n_,s,sL,tC,w,wi=Sim.coldEnv[8002]()
zOo[97]=function(n,aL)n.pub=true
local u=aH[n.k]or aH.theft
aR.fame(n.t,-6)a.Rep.add(u[3],-8,true)a.Press.note('life',{'2uY','2uY'},0,w.pair(a.st.towns[n.t]),u[1],aL or'')
end
zOo[98]=function(n)return N(10,L(60,a.st.hero.cash//Q//5))end
zOo[99]=function(i)local n=a.st.hero.sec and a.st.hero.sec[i.i];return n and eb(n.w)end
zOo[100]=function(i)local n=a.st.hero.sec and a.st.hero.sec[i.i]
local g=n and eb(n.w)if not g then return d(-11812)end
return a.F(d(-11813),
_.name(g),a.T((aH[n.k]or aH.theft)[1]),a.money(sL(n)*Q))end
zOo[101]=function(i)local n=a.st.hero.sec[i.i]local k=L(a.st.hero.cash,sL(n)*Q)if k>0 then a.pay('hero',{n.t,'folk'},k,'gift')end
n.paid=(n.paid or 0)+1
return d(-11814)
end
zOo[102]=function(i)local n=a.st.hero.sec[i.i]if a.st.hero.cash<sL(n)*Q then return d(-11546)end
end
zOo[103]=function(i)local n=a.st.hero.sec[i.i]local g=eb(n.w)local cD,k,a4=bd.roll({s={5,8},sk='talk',dom='social',p=g,d=10},'sec'..i.i)
if cD>=0 and g then a.Memory.feel(g).tr=L(100,a.Memory.feel(g).tr+20);n.w=nil;return d(-11816)..'\n'..bd.say(cD,k,a4)end
tC(n,d(-11817))
return d(-11818)..'\n'..bd.say(cD,k,a4)end
zOo[104]=function(i)local n=a.st.hero.sec[i.i]local g=eb(n.w)local cD,k,a4=bd.roll({s={1,11},sk='fight',dom='phys',d=15},'secT'..i.i)
aR.mark('cruel')if cD>=0 and g then a.Memory.remember(g,'threat');n.w=nil;return d(-11820)..'\n'..bd.say(cD,k,a4)end
tC(n,d(-11821))
local u=aH[n.k]if u and u[2]and a.Law then a.Law.open(n.t,u[2],20*Q,0)end
return d(-11821)..'\n'..bd.say(cD,k,a4)end
zOo[105]=function(i)local n=a.st.hero.sec[i.i]
aR.mark('honest',2)n.pub,n.w=true,nil
aR.fame(n.t,-3)a.Rep.add('police',4,true);a.Rep.add('church',3,true)return d(-11823)
end
zOo[106]=function(g,f,b2,K)local c=a.st.hero
c.prom=c.prom or{}if#c.prom>=6 then return end
c.promiseId=(c.promiseId or 0)+1
table.insert(c.prom,{uid=c.promiseId,k=f,w=l1(g),due=a.st.day+b2,sum=K})end
zOo[107]=function(j,g)
local c=a.st.hero
table.remove(c.prom,j)bd.cnt('kept')aR.mark('loyal')if g then a.Memory.remember(g,'kept');g.rel=L(100,g.rel+10)end
end
zOo[108]=function(j,D,g)local c=a.st.hero
table.remove(c.prom,j)aR.mark('faithless')if g then a.Memory.remember(g,'broke');g.rel=N(0,g.rel-15)end
if D.k=='money'and g and a.Law then a.Law.open(g.town,'debt',D.sum*Q,0)end
a.Press.note('life',{'2um','2um'},0,g and _.full(g)or'?')end
zOo[109]=function(i)local R=a.st.hero.prom or{}if not i.uid then return R[i.i]end
for C,D in ipairs(R)do if D.uid==i.uid then return D end end
end
zOo[110]=function(i)local D=iQ(i);return D and eb(D.w)end
zOo[111]=function(i)local D=iQ(i)local g=D and eb(D.w)if not g then return d(-11826)end
local b=a.st.towns[g.town]return D.k=='money'and a.F(d(-11827),_.name(g),a.money(D.sum*Q))or a.F(d(-11828),_.name(g),w.name(b))
end
zOo[112]=function(c,b,j,g)local D
for C,p in ipairs(c.prom or{})do if p.k=='money'and eb(p.w)==g then D=p;break end end
if not D then return d(-748)end
if c.cash<D.sum*Q then return a.F(d(-3979),a.money(D.sum*Q))end
end
zOo[113]=function(c,b,j,g)for k,p in ipairs(c.prom or{})do
if p.k=='money'and eb(p.w)==g then
a.pay('hero',{g.town,'folk'},p.sum*Q,'loan')lK(k,g)return _.name(g)..d(-11830)
end
end
end
zOo[114]=function(e,g)for C,p in ipairs(a.st.hero.prom or{})do
if p.k=='money'and eb(p.w)==g then e[#e+1]=s.action('repay_promise',nil,g,nil,a.money(p.sum*Q));break end
end
end
zOo[115]=function(ax,c,dq)wi(ax,c,dq)c.rep={}for t,y in pairs(ax.rep or{})do if y//2~=0 then c.rep[t]=y//2 end end
end
zOo[116]=function()local e=n_()local c=a.st and a.st.hero
if c and c.dead then
table.insert(e,3,{'b',d(-11758),s.link('biography')})
local aa,b=pcall(jR.title,c)if aa then table.insert(e,3,{'s','«'..b..'»'})end
end
return e
end
end
do
local G,a,aP,d,hi,k7,lJ=Sim.coldEnv[8003]()
zOo[117]=function(b,I)b.service=b.service or{}b.service[I]=a.st.day//7+1
G.touch(b)end
zOo[118]=function(c,b)if c.army or c.jail or c.ill or a.st.way then return d(-11871)end
if(c.taskUntil or 0)>a.st.day then return a.F(d(-11872),c.taskUntil-a.st.day)end
if k7(c)==4 then
local y=c.home
if not y or not y.own or y.town~=b.id or not G.isOpen(b,y.plot)or G.condOf(b.plots[y.plot])>=10 then
return d(-11873)end
end
end
zOo[119]=function(c,b)local l,f=k7(c)
c.taskUntil=a.st.day+7
a.Body.gain(a.Body.jobCraft(f),100)if l==1 then
hi(b,'care')for C,g in ipairs(c.pp)do
if g.sick and g.town==b.id then
g.sick,g.told,g.rel=nil,nil,math.min(100,g.rel+12)a.Memory.remember(g,'doctor')a.Self.deed('kind')return a.People.name(g)..d(-11874)
end
end
elseif l==2 then
hi(b,'safe');a.Self.fame(b.id,2);a.Self.deed('honest')elseif l==3 then
for C,p in ipairs(a.st.fam and a.st.fam.kids or{})do
if not p.away and a.st.day-p.b<18*336 then
p.lv=math.min(100,(p.lv or 5)+2);p.bond=math.min(100,p.bond+4);break
end
end
c.pupils=c.pupils or a.st.day+336
elseif l==4 then
local j=c.home.plot
b.plots[j]=G.setCond(b.plots[j],G.condOf(b.plots[j])+1)G.touch(b);a.TownArt.forget()return d(-11875)..' '..G.condOf(b.plots[j])..'/10'elseif l==5 then
local r,u=G.labour(b)a.Legacy.dispatch({day=a.st.day,town=b.id,who=aP.name(),cash=b.gov,w=r,e=u})a.Press.note('life',{'2va','2va'},b.id,G.pair(b),a.money(b.gov),r-u,r,aP.name())
a.Self.fame(b.id,4)elseif l==6 then c.railTown,c.railUntil=b.id,a.st.day+7
elseif l==7 then c.auditUntil=a.st.day+7
else a.Self.fame(b.id,1)end
return a.T(lJ[l][1])..d(-11877)end
end
do
local a,ag,d,jg=Sim.coldEnv[8004]()
zOo[120]=function(i)local g=a.Secret.find({uid=i.uid})local f=a.st.fam and a.st.fam.kids[i.child]if g and g.kin and g.sick and f and not f.away and ag.age(f)<18 then return g,f end
end
zOo[121]=function(f)f.bond=math.min(100,f.bond+8)
f.lv=math.min(60,(f.lv or 5)+3)ag.lift(f,4)end
zOo[122]=function(g)g.sick,g.told=nil,nil
a.Memory.remember(g,'doctor')g.rel=math.min(100,g.rel+8)end
zOo[123]=function(i)local g,f=jg(i)if not g then return d(-11893)end
return a.F(d(-11894),a.money(i.cost),ag.kidName(f))
end
end
do
local a,d,es,fL,yJ=Sim.coldEnv[8007]()
zOo[124]=function(i,k)local g=a.Secret.find(i)if g then g.rel=a.clamp(g.rel+k,0,100)end
end
zOo[125]=function()if es.trait(3)<2 and es.trait(1)<3 then return d(-12708)end
end
zOo[126]=function(i)a.Self.mark('honest');fL(i,4)return d(-12712)end
zOo[127]=function(i)a.Self.mark('crook');fL(i,-8);a.Mind.change(a.st.hero,5)
return d(-12714)end
zOo[128]=function(i)a.Self.mark('kind');fL(i,9);a.Check.learn('probe',2)return d(-12716)
end
zOo[129]=function(e,g)if g.sibling then e[#e+1]={'s',g.f and d(-12724)or d(-12725)}end
if not g.aim or g.mate then return end
e[#e+1]={'s',(g.aim==1 and d(-12726)or g.aim==2 and d(-12727)or d(-12728))..d(-12729)..' '..g.means..d(-12730)..' '..(g.work>0 and g.grade or 0)..'/3'
..(g.wed and d(-12731)..' '..(g.children or 0)or'')}end
zOo[130]=function(i)local c=a.st.hero
a.pay('hero',{c.town,'folk'},math.max(1,c.cash//10),'gift')fL(i,20);a.Self.mark('generous')return d(-12735)end
zOo[131]=function()if a.st.hero.cash<1 then return d(-12736)end end
zOo[132]=function(i)fL(i,-25);a.Self.mark('greedy');a.Mind.change(a.st.hero,8)return d(-12738)end
zOo[133]=function(i)fL(i,10);a.Self.mark('honest')
return d(-12740)end
zOo[134]=function(i)if not i.trust then return yJ()end end
zOo[135]=function(ax,c,f,bx,oL)local q=a.st
local l=q.heritage[#q.heritage]l.heir=f and(f.f and 1 or 2)or bx and 3 or 4
local p1=0
for I,x in pairs(q.biz and q.biz.f or{})do
local b=q.towns[I//1000]if b and a.Biz.of(b,I%1000)then x.family=true;p1=p1+1 end
end
l.firms=p1
if not f then return end
local fM=ax.dead.cause
c.pred=(fM=='heart'or fM=='sugar')and fM or ax.pred
if ax.skill>=50 then c.skill=math.min(65,c.skill+5);c.talent=true end
for C,g in ipairs(oL)do
if g.contest or p1>0 and g.rel<55 then
a.Scene.push('division',{uid=a.Memory.id(g),trust=g.rel>=65})break
end
end
end
end
Sim.ov=zOo error('',0)
