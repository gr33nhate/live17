local zOo={}
do
local A7,Dz,E,G,Ht,I,Iw,N,X,a,ag,ah,al,au,bU,d,fW,ff,jL,jf,jr,kK,ox,s,sd,tB,tI,vA,wU,y,z9,zG,zZz=Sim.coldEnv[5667]()
zOo[1]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bU()local T,ae=b.job,b.home
local x=a.Funds.forecast()local e={{'h',d(-5779)},{'b',d(-5819),s.link('budget'),a.Funds.signed(x.net)},
{'s',a.F(d(-5820),au(x.pay),au(x.rent),au(x.food))},{'s',a.F(d(-5821),x.shifts)}}
if x.living>0 then e[#e+1]={'b',d(-5822),s.link('living'),au(x.living)}end
if x.short then e[#e+1]={'s',d(-5823)}end
if T then
e[#e+1]={'img',50,ox}
e[#e+1]={'s',r.tempo==1 and d(-5824)or r.tempo==3 and d(-5825)or d(-5826)}local iU=ae and ae.town==c.id and 100 or a.winter()and 40 or 60
local ap=E.tire(45,T.tier==1)+(r.tempo==3 and 8 or 0)e[#e+1]={'s',a.F(d(-5827),ap,iU)}else e[#e+1]={'g',{d(-5828),s.link('work')},{d(-5671),s.link('gigs')}}end
a.Plan.rows(e)if r.rem>0 then e[#e+1]={'b',d(-5829)..r.rem,function()al.live(r.rem,true)end}end
e[#e+1]={'g',{d(-5830),function()al.live(7)end},{d(-5831),function()al.live(28)end}}
if r.report then e[#e+1]={'b',d(-5832),s.link('week_report')}end
return e
end
zOo[3]=function()local b,r=a.st.hero,bU()local n=r.report
local e={{'h',n and ah(d(-5833),n.n)or d(-5834)}}if n then
if n.stop and n.stop~=''then e[#e+1]={'note',n.ru==a.tongueNo and n.stop or d(-5835)}end
e[#e+1]={'b',d(-5836),s.link('budget'),a.Funds.signed(n.diff)}e[#e+1]={'s',a.F(d(-5837),n.done,au(n.paid),n.tasks)}
if n.inflow or n.outflow then e[#e+1]={'s',ah(d(-5838),au(n.inflow or 0),au(n.outflow or 0))}end
if n.visits or n.minor then e[#e+1]={'s',ah(d(-5839),n.visits or 0,n.minor or 0)}end
if n.press then e[#e+1]={'s',d(-301)..' '..(n.stress or 0)..' → '..n.press}end
if n.skill>n.sk then e[#e+1]={'s',d(-2817)..(n.skill-n.sk)}end
local function bZ(aW,bD,ce)e[#e+1]={'bar',aW..(bD~=ce and(bD>ce and' +'or' ')..bD-ce or''),bD}end
bZ(d(-457),n.after[1],n.hl);bZ(d(-4589),n.after[2],n.en)bZ(d(-4591),n.after[3],n.fd);bZ(d(-5840),n.after[4],n.md)if b.ill then
e[#e+1]={'t',d(-5841)}
e[#e+1]={'b',d(-4765),s.link('clinic')}elseif not E.works(b)then e[#e+1]={'b',d(-932),s.link('work')}elseif b.food<35 then e[#e+1]={'b',d(-455),function()s.go('cat','food')end}end
if r.rem>0 then e[#e+1]={'b',d(-5842)..r.rem,function()al.live(r.rem,true)end}end
end
e[#e+1]={'b',d(-5843),function()s.back()end}return e
end
zOo[15]=function(w)if type(w)=='string'then return d(w,w)end return G(w)end
zOo[16]=function(c,bt,bT)local n,g=jL(c,bt)if not g then return 100 end
local j=100+(Dz[g.id]or 0)+(n and n[2]==3 and 5 or 0)local J=n and n[5+bT]return j+(J and n.rate and n.rate[bT*10+bt%#J+1]or 0)
end
zOo[17]=function(c,bt,bT)local g=y.at(c,bt)return I.postName(g and g.id,bt,bT,a.year())end
zOo[18]=function(z,bt,bT,de)local n=z and tB:get(z)local J=n and n[5+bT]if not J then return a.cap(G(ag.tier[bT].name))end
if n.was and bT==2 and de<1912 then return tI(n.was)end
return tI(J[bt%#J+1])end
zOo[19]=function(n)return n and a.Body.craftName(n[1])or d(-989)end
zOo[20]=function(bT,c,bt)local am=vA(bT,c,bt)
local n=c and bt and jL(c,bt)local h=n and n[5]if not am and bT==2 and(h=='lorry'or h=='bus'or h=='train')then
am=a.BodyParts.able(a.st.hero,h=='train'and'see'or'drive')if am then return am end
end
if am or bT<3 then return am end
local bZ=bT==4 and 208 or 40
local BQ=a.st.hero.shifts//6+N(0,E.age()-22)*26
if BQ<bZ then return ah(d(-5647),bZ-BQ)end
end
zOo[21]=function(b,c,k,h)if b.mayor then return d(-5648)end
if b.jail then return d(-5649)end
local g=y.at(c,h.plot)if g and b.traits and b.traits.record and(g.id=='court'or g.id=='bank'or g.id=='police'or g.id=='townhall')and a.st.day-(b.freed or b.day0)<1008 then
return d(-5650)
end
return sd(b,c,k,h)end
zOo[22]=function(z,k,h,aW,ev)
local i=X.by[z]return{'b',aW or G(i.name),function()X.run(i,k,h);jr()end,ev,(X.can(i,k,h))}end
zOo[23]=function()return s.tabs({d(-5757),d(-5758),d(-5759),d(-5760)},zZz.cm1,function(k)zZz.cm1=k end)end
zOo[24]=function(e,c,gf)local q=a.st
local P=E.leads(c,gf)for B,u in ipairs(P)do
local p,an=q.towns[u.id],u.best
e[#e+1]={'s',y.name(p)..d(-5761)..a.span(u.mins)..' · '..G(y.at(p,an.plot).name)..d(-5762)..u.n}
e[#e+1]={'b',I.title(p,an.plot,an.tier),function()s.go('trip',u.id)end,au(kK(a.st.hero,{town=p.id,plot=an.plot,tier=an.tier}))..d(-825)}end
if#P==0 then e[#e+1]={'t',d(-5763)}end
return e
end
zOo[25]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bU()local e={{'h',d(-932)},jf()}if zZz.cm1==4 then
e[3]={'t',d(-5764)}if b.paper~=q.day//7 then
e[4]={'s',d(-5765)}e[5]=X.by.paper and ff('paper')or{'b',d(-5766),s.link('press')}return e
end
return z9(e,c,15)end
local T=b.job
if T then
local iZ=q.towns[T.town]
local n,g=jL(iZ,T.plot)local d5=A7(b,T.tier)e[#e+1]={'t',I.title(iZ,T.plot,T.tier)..' · '..(T.tier==4 and d(-5767)or T.tier==3 and d(-5768)or T.tier==2 and d(-5769)or d(-5770))}
e[#e+1]={'s',G(g.name)..(iZ~=c and', '..y.name(iZ)or'')..' · '..au(kK(b,T))..d(-825)..(d5>0 and' (+'..d5..'%)'or'')}e[#e+1]={'s',fW(n)..': '..b.skill..'/100 · '..ah(d(-5771),T.wn or 0,au(T.due),T.miss)}
e[#e+1]=ff('shift')e[#e+1]={'g',{d(-5772),s.link('career')},{d(-5773),s.link('team')}}e[#e+1]={'b',d(-5774),s.link('trade_skill')}if r.run or I.mode()then e[#e+1]={'b',r.run and d(-5775)or I.mode()=='call'and d(-5776)or d(-5742),s.link('run')}end
if n and iZ==c then e[#e+1]={'b',(q.day-r.hl>=7 or r.hc)and d(-5628)or d(-5777),I.hard,nil,zG()}end
local cZ=E.nextTier(g,T.tier)if cZ and iZ==c then e[#e+1]=ff('raise',nil,nil,d(-5778)..I.title(iZ,T.plot,cZ),au(kK(b,{town=iZ.id,plot=T.plot,tier=cZ,plus=T.plus}))..d(-825))end
if r.trip then e[#e+1]={'b',d(-5700),s.link('mission')}end
e[#e+1]={'g',{d(-5779),s.link('week_plan')},{d(-5780),function()s.ask(d(-5781),d(-5782),d(-5783),function()return(select(2,X.run(X.by.quit)))end)end}}
elseif q.civ and q.civ.of and q.towns[q.civ.of.c]then
local Y=q.civ.of
e[#e+1]={'t',E.post(b)..d(-5784)}e[#e+1]={'s',ah(d(-5785),au(a.Civic.salary(q.towns[Y.c])),Y.left)}
e[#e+1]={'b',d(-5786),s.link('office')}return e
else
e[#e+1]={'t',ah(d(-5787),G(ag.edu[b.edu+1]),b.skill)}end
e[#e+1]={'gap',6}local qE,jd=E.vacancies(c),0
for B,w in ipairs(qE)do
local n,g=jL(c,w.plot)local f3=w.tier>=3 and 1 or n and n[2]or 2
if(g.cat=='civic'and g.pub and 3 or(w.tier>=3 or f3==1)and 2 or 1)==zZz.cm1 then
jd=jd+1
e[#e+1]={'s',G(g.name)..' · '..(f3==3 and d(-5788)or f3==2 and d(-5789)or d(-5790))
..d(-5791)..(a.zh and ag.tier[w.tier].edu==0 and'不限学历'or G(ag.edu[ag.tier[w.tier].edu+1]))..' · '..fW(n)}e[#e+1]=ff('apply',nil,w,I.title(c,w.plot,w.tier),au(kK(b,{town=c.id,plot=w.plot,tier=w.tier}))..d(-825))
end
end
if jd<=1 then
e[#e+1]={'t',jd==0 and d(-5792)or d(-5793)}
z9(e,c,2)end
e[#e+1]={'b',d(-5794),s.link('gigs')}return e
end
zOo[34]=function()if a.st.hero.dead then a.forget();s.home('dead');return true end end
zOo[35]=function(b,c,k,h)local l=Ht(b,c,k,h)local T=b.job
if T and T.since==a.st.day and T.plot==h.plot and T.tier==h.tier and T.due==0 then
return ah(d(-5651),I.title(c,h.plot,h.tier),G(y.at(c,h.plot).name),au(kK(b,T)))
elseif b.tried[E.vacancyKey(c,h)]then
local wm=not b.hasRec and d(-5652)or b.shifts<72 and d(-5653)or d(-5654)if(b.dress or 0)<=50 then wm=wm..d(-5655)end
return l..' '..wm..'.'end
return l
end
zOo[38]=function(t,h,m,r)local n=zZz.cU2
local l,bo,bC=n.s,h+r//2,m+78
local function V(k,st)return bo+wU[k%16+1]*st//64,bC+wU[(k+12)%16+1]*st//64 end
local function eG(st)local f={}
for k=0,16 do f[#f+1],f[#f+2]=V(k,st)end
t:polyline(f)end
if n.t then s.mid(h,r,m,n.t,17)end
if l==0 then
for u=-1,1,2 do
local i,k,D=bo+u*40,bo+u*9,bo+u*78
for g=0,4 do t:line(i-24,bC-40+g*18+u*3,i+24,bC-40+g*18+u*3)end
t:polyline({D,bC-60+u*4,k+u*4,bC-60-u*4,k-4,bC-40,k+5,bC-22,k-5,bC-4,k+6,bC+14,k-4,bC+32,k+3,bC+54,D,bC+58+u*4,D,bC-60+u*4})
end
else
for p=0,4 do t:polyline({bo-19,bC-8+p,bo-6,bC+8+p,bo+22,bC-22+p})end
eG(33);eG(37)if l==3 then eG(42)end
for k=0,15 do
if k~=4 and k~=12 then
if l>=2 then
local cf,cg=V(k,52)local bd,a_=V(k+(k>4 and k<12 and 1 or-1),60)local b_,b5=(a_-cg)//4,(cf-bd)//4
t:polyline({cf,cg,(cf+bd)//2+b_,(cg+a_)//2+b5,bd,a_,(cf+bd)//2-b_,(cg+a_)//2-b5,cf,cg})
end
if l==3 and(k>6 and k<15 or k<2)then local cf,cg=V(k,68);local bd,a_=V(k,76);t:line(cf,cg,bd,a_)end
end
end
for u=-1,1,2 do t:polyline({bo+u*4,bC+36,bo+u*22,bC+32,bo+u*34,bC+70,bo+u*23,bC+64,bo+u*17,bC+74,bo+u*4,bC+36})end
end
s.mid(h,r,m+160,n.k=='run'and''or l==0 and d(-5753)or l==1 and d(-5754)or l==2 and d(-5755)or d(-5756),26,true)
end
zOo[39]=function()local n=zZz.cU2
local e={}if n then e[1]={'img',196,Iw};e[2]={'t',n.g}else e[1]={'h',d(-932)}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-1070),function()zZz.cU2=nil;s.back()end}return e
end
end
do
local _,ab,d,s=Sim.coldEnv[5699]()
zOo[2]=function(e)e[#e+1]={'g',{d(-13287)..' · '..ab(_.get().mode),s.link('schedule')},
{d(-13288),s.link('stops')}}end
end
do
local D9,E,Ea,K,a,ag,d,ll,y=Sim.coldEnv[5638]()
zOo[4]=function(c,gf)local q,dg,P=a.st,K.reach(c.id),{}for z,p in ipairs(q.towns)do
if z~=c.id and dg[z]then
local qE=E.vacancies(p)if#qE>0 then P[#P+1]={id=z,n=#qE,mins=dg[z],vac=qE}end
end
end
table.sort(P,function(i,o)if i.n~=o.n then return i.n>o.n end return i.id<o.id end)for j=#P,gf+1,-1 do P[j]=nil end
for B,u in ipairs(P)do
for B,w in ipairs(u.vac)do if not E.unfit(w.tier,q.towns[u.id],w.plot)and(not u.best or w.tier>u.best.tier)then u.best=w end end
u.best,u.vac=u.best or u.vac[1],nil
end
return P
end
zOo[5]=function(c,w)return c.id*10000+w.plot*10+w.tier end
zOo[6]=function(bT,c,bt)local b,p=a.st.hero,ag.tier[bT]if b.edu<p.edu then
local T=b.job
local aD=c and T and T.town==c.id and T.plot==bt
if not(aD and p.edu==b.edu+1 and a.st.day-T.since>=D9 and b.skill>=Ea)then
return a.F(aD and p.edu==b.edu+1 and d(-151)
or d(-152),a.T(ag.edu[p.edu+1]))end
end
if b.skill<p.skill then return a.F(d(-153),p.skill,b.skill)end
end
zOo[7]=function(c,cQ)local bk=a.Towns
if not(bk and bk.ntax)then return 0,0 end
local gh=bk.stateAcc(c)return cQ*bk.tax(c)//100,gh and cQ*bk.ntax(c)//100 or 0,gh
end
zOo[29]=function()local b=a.st.hero
local cH=b.traits
if not cH or b.shifts>=156 then return 0 end
return((cH.scar and(b.dress or 0)<=50)and 15 or 0)+(cH.record and 15 or 0)+((a.BodyParts and a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))and 10 or 0)
end
zOo[60]=function(g,bT)for o in g.tiers:gmatch('%d')do if tonumber(o)>bT then return tonumber(o)end end
end
zOo[61]=function(c,k,bT)local b=a.st.hero
b.job={town=c.id,plot=k,tier=bT,since=a.st.day,due=0,miss=0,asked=0}if a.Bio then a.Bio.post(b)end
end
zOo[62]=function(c,g)return{c.id,g and g.pub and'gov'or'biz'}end
zOo[63]=function(b)local C=b.job
if not C then return end
local c=a.st.towns[C.town]local g=y.at(c,C.plot)return ll(c,g),g,c
end
zOo[64]=function()local b=a.st.hero
local c7,g,c=E.employer(b)
if c7 then return c7,E.pay(c,b.job.tier,b.job.plot),c,g end
end
zOo[65]=function(c,bt,cQ)a.pay(ll(c,y.at(c,bt)),'hero',cQ,'wages')local o,j,gh=E.tax(c,cQ)a.pay('hero',{c.id,'gov'},o,'tax')if gh then a.pay('hero',gh,j,'state')end
return cQ-o-j,o+j
end
zOo[66]=function(T)if not T or T.due<=0 then return end
local es,jS=E.wage(a.st.towns[T.town],T.plot,T.due)T.due=0
return es,jS
end
zOo[67]=function(b)b=b or a.st.hero
if b.jail then return d(-7955)end
if b.army then return d(-16480)end
if a.st.way then return d(-8897)end
end
zOo[68]=function(bP)local b=a.st.hero
E.settle(b.job)b.job=nil
a.news(bP,b.town)a.note(a.T(bP))end
zOo[69]=function()local q,b=a.st,a.st.hero
for B,c in ipairs(q.towns)do y.year(c)end
if b.bank>0 then
a.pay('world','bank',b.bank//50,'interest')
end
local i=E.age()if i>=60 then
local bc=(i-58)*(i-58)//4
if a.rnd(1000)<=a.risk(bc)then b.health=0;b.hurt={age=100}end
end
if a.People then a.People.year()end
a.fire('year')a.news({'02h','02h'},0,a.year(),i)
end
zOo[70]=function()local b=a.st.hero
if b.dead then return end
local gl,gf='ill',0
for g,w in pairs(b.hurt)do if w>gf or w==gf and w>0 and g<gl then gl,gf=g,w end end
b.dead={cause=gl,age=E.age(),day=a.st.day,town=b.town}end
end
do
local Dn,E,a,a4,ac,am,cO,e_,h9=Sim.coldEnv[5639]()
zOo[8]=function(b,bX)b=b or a.st.hero
local pD,y5,q6,gC=cO.works(b,'eyes'),cO.works(b,'ears'),cO.works(b,'arms'),cO.works(b,'legs')if bX=='see'then return pD>=3 and am('see')or nil
elseif bX=='hear'then return y5>=2 and am('hear')or nil
elseif bX=='drive'then
if pD==1 or pD>=3 then return am('see')end
if q6>=2 then return am('arm')end
if gC>=2 then return am('leg')end
elseif bX=='cycle'then
if pD>=3 then return am('see')end
if gC>=1 then return am('leg')end
elseif bX=='heavy'then
if pD>=3 then return am('see')end
if q6>=2 then return am('arm')end
if gC>=2 then return am('leg')end
elseif bX=='stand'then return gC>=2 and am('leg')or nil
elseif bX=='army'then
if cO.get(b,'eyes')>=2 then return am('see')end
if y5>=2 then return am('hear')end
if q6>=1 then return am('arm')end
if gC>=1 then return am('leg')end
if cO.get(b,'lungs')>=2 then return am('lungs')end
if cO.get(b,'heart')>=1 then return am('heart')end
elseif bX=='fight'then
if cO.get(b,'eyes')>=2 then return am('see')end
if q6>=1 then return am('arm')end
if gC>=1 then return am('leg')end
if cO.get(b,'heart')>=1 then return am('heart')end
end
end
zOo[71]=function(b,z,cv,hi)local e=ac(b)local aH=e[z]or 0
if cv==aH or(cv<aH and not hi)then return false end
local f=a4(z)local q=f.st
for B,l in ipairs({{q[aH+1],1},{q[cv+1],-1}})do
local v=l[1]for k=1,#v,2 do b.stats[v[k]]=a.clamp(b.stats[v[k]]+l[2]*v[k+1],1,10)end
end
e[z]=cv>0 and cv or nil
if b.aid and b.aid[z]then
local lk=a4(z)if lk.aid and aH>0 and aH<=lk.aid[1]then local v=q[aH+1];for k=1,#v,2 do b.stats[v[k]]=a.clamp(b.stats[v[k]]-v[k+1],1,10)end end
if cv>(lk.aid and lk.aid[1]or 0)or cv<aH then b.aid[z]=nil
else local v=q[cv+1];for k=1,#v,2 do b.stats[v[k]]=a.clamp(b.stats[v[k]]+v[k+1],1,10)end end
end
return true
end
zOo[72]=function(b,z)ac(b)if b.aid[z]then return end
b.aid[z]=true
local f,w=a4(z),cO.get(b,z)
if f.aid and w>0 and w<=f.aid[1]then
local v=f.st[w+1]for k=1,#v,2 do b.stats[v[k]]=a.clamp(b.stats[v[k]]+v[k+1],1,10)end
end
end
zOo[73]=function(b,z)local f=a4(z);return f.lv[cO.get(b,z)+1]end
zOo[74]=function()local b=a.st and a.st.hero
if not b or b.dead then return end
local i=E.age()local im=function(f)a.news(f,0)end
if i>=40 and cO.get(b,'eyes')==0 and e_(i>=55 and 120 or 60)then
cO.set(b,'eyes',1);im({'03S','03S'})end
if i>=60 and cO.get(b,'ears')==0 and e_(i>=72 and 90 or 40)then
cO.set(b,'ears',1);im({'03T','03T'})end
local T=b.job
local g=T and a.Town.at(a.st.towns[T.town],T.plot)local FP=g and Dn[g.id]
if i>=45 and cO.get(b,'lungs')<2 and e_((FP and 25 or 4)*(cO.get(b,'lungs')+1))then
cO.set(b,'lungs',2);im({'03U','03U'})
end
end
zOo[75]=function(z,cv)
local f=h9[z]return{f.n[1]..': '..f.lv[cv+1][1],f.n[2]..': '..f.lv[cv+1][2]}end
end
do
local E,Z,a,aV,d,tk=Sim.coldEnv[5640]()
zOo[9]=function(aI)local b=a.st.hero
local D=b.shame and a.st.towns[b.shame]
if not(D and aI)then return b.shame~=nil end
if a.W.natOf(D)~=a.W.natOf(aI)then return true end
return a.W.dist(D.cells[1],aI.cells[1])>=tk
end
zOo[10]=function(aI)local b=a.st.hero
local c=aV.tags(b)local F={}
local function ad(j,r)if j~=0 then F[#F+1]={j,r}end end
local gN=aV.class(b)local wQ=E.age()<25
ad(gN==1 and(wQ and-1 or-2)or gN==2 and(wQ and 0 or-1)or gN==4 and 1 or gN==5 and 2 or 0,d(-229))ad(c.mayor and 2 or c.boss and 1 or c.worker and-1 or(c.jobless and not wQ and gN<=2)and-1 or 0,d(-230))
ad((b.edu or 0)>=3 and 1 or 0,d(-231))local gm=aI and b.fame and b.fame[aI.id]or 0
ad(gm>=80 and 2 or gm>=50 and 1 or gm<=-30 and-2 or gm<=-10 and-1 or 0,d(-232))local bm,d_=aV.far(aI),aV.good()local aH=(b.traits or{}).recDay and a.st.day-b.traits.recDay>=5*336 and d_>=3
ad(c.record and((bm or aH)and-1 or-2)or 0,(bm or aH)and d(-233)or d(-234))ad(c.foreign and-1 or 0,d(-235))ad((c.dirty and-1 or 0)+(c.dressed and 1 or 0)+(c.scarred and-1 or 0),d(-236))
ad(c.charming and 1 or c.plain and-1 or 0,d(-237))ad((c.blind or c.maimed)and gN<=3 and-1 or 0,d(-238))ad(c.honest and 1 or c.crook and not bm and-1 or 0,d(-239))ad(aI and b.arr and b.arr[1]==aI.id and a.st.day-b.arr[2]>=10*336 and 1 or 0,d(-240))
ad(d_>=6 and 1 or 0,d(-241))return F
end
zOo[11]=function(aI)local j=0
for B,f in ipairs(aV.regardParts(aI or E.town()))do j=j+f[1]end
return Z(j,-3,3)end
end
do
local E,X,a,ag,d,y=Sim.coldEnv[5644]()
zOo[12]=function(b,c,k,h)local cs
for B,w in ipairs(E.vacancies(c))do if w.plot==h.plot and w.tier==h.tier then cs=true end end
if not cs then return d(-612)end
if a.st.civ and a.st.civ.of then return d(-613)end
if b.job and b.job.town==c.id and b.job.plot==h.plot and b.job.tier==h.tier then return d(-614)end
if b.tried[E.vacancyKey(c,h)]then return d(-615)end
return E.unfit(h.tier,c,h.plot)end
zOo[31]=function(b,c,k,h)local r,B,C=y.labour(c)local e_=a.Self.regard(c)*6+(C>r and 90 or 55)-(h.tier-1)*15+b.skill//3-(b.clean<30 and 30 or 0)+((b.dress or 0)>50 and 15 or 0)+E.q(5)*4+E.q(6)*2-E.marked()+(b.hasRec and 10 or 0)
+a.Rep.hire(c,h.plot)if a.rnd(100)>e_ then
b.tried[E.vacancyKey(c,h)]=true
return d(-616)end
if b.job then E.lose({'09f','09f'})end
E.hire(c,h.plot,h.tier)
return a.F(d(-618),a.T(y.at(c,h.plot).name),a.T(ag.tier[h.tier].name),a.money(E.pay(c,h.tier,h.plot)))
end
zOo[76]=function(b)if b.skill<30 then b.skill=b.skill+1 end;return d(-493)end
zOo[77]=function(b)if b.ill then b.ill=nil;E.fx({health=6});return d(-507)end
E.fx({health=10});return d(-508)
end
zOo[78]=function(b)b.ill=nil
for B=1,5 do
if b.dead then break end
E.fx({food=40,health=5});E.night('ward')end
return d(-511)end
zOo[79]=function(b,c,k,h)a.pay('hero','bank',h,'deposit');return a.F(d(-522),a.money(b.bank))end
zOo[80]=function(b,c,k,h)if(h or 0)<=0 or b.bank<h then return d(-524)end end
zOo[81]=function(b,c,k,h)a.pay('bank','hero',h,'deposit');return a.F(d(-525),a.money(b.bank))end
zOo[82]=function(b)b.paper=a.st.day//7;return d(-527)end
zOo[83]=function(b,c,k,f)if not f or not f.rel then return d(-532)end
if f.town==c.id then return d(-533)end
if not y.has(a.st.towns[f.town],'mail')then return d(-534)end
if f.last==a.st.day then return d(-535)end
end
zOo[84]=function(b,c,k,f)f.rel=a.clamp(f.rel+3,0,100);f.last=a.st.day;return a.F(d(-536),a.People.name(f))end
zOo[85]=function(b)if a.weekday()==7 then return d(-539)end
if b.ill then return d(-540)end
if b.clean<10 then return d(-541)end
end
zOo[86]=function(b,c)local T=b.job
local g=y.at(c,T.plot)T.due=T.due+(a.Work and a.Work.shiftPay(b,T)or E.pay(c,T.tier,T.plot)//6)b.did.shift=a.st.day
b.shifts=b.shifts+1
if a.Story then a.Story.shift(c.id)end
if b.skill<ag.tier[T.tier].top and b.mood>=15 and b.shifts%((8-E.q(3))*T.tier)==0 then b.skill=b.skill+1 end
E.fx({food=-10,mood=-2,clean=-5})if g.risk and a.rnd(10000)<=a.risk(g.risk*2)then
E.fx({health=-25},'work')a.news({'08U','08U'},b.town)return d(-543)
end
return a.F(d(-544),a.money(T.due))end
zOo[87]=function(b,c,k)local g,r=y.at(c,k),X.season(c,k)local j=X.ODD*r[5]//100
a.pay({c.id,g.pub and'gov'or'biz'},'hero',j,'wages')
E.fx({food=r[6]-6,mood=r[7],clean=-5})b.stock=b.stock+r[8]local l=a.T(r[3])..'. '..a.T(r[4])..' '..a.F(d(-580),a.money(j))..(r[8]>0 and a.F(d(-581),r[8])or'')if(r[9]or 0)>0 and a.rnd(100)<=r[9]then E.fx({health=-7},'work');l=l..d(-582)end
return l
end
end
do
local G,aC,e9,uc=Sim.coldEnv[5666]()
zOo[13]=function(z)return G(e9:get('craft')[z])end
zOo[14]=function(g,aN)local z=uc(g)return aN*aC.craft(z)*((z>=11 and z<=16 or z==22)and 40 or 25)//10000
end
end
do
local S,dl=Sim.coldEnv[5673]()
zOo[26]=function(bT)local b=S()if bT<3 then local am=dl.able(b,'see');if am then return am end end
if bT==1 then local am=dl.able(b,'heavy');if am then return am end end
end
end
do
local ft,lY=Sim.coldEnv[5690]()
zOo[27]=function(b,C)local x=b.trades and ft(C or b.job)local n=x and b.trades[x]return n and lY:get(x)[n.pick]
end
end
do
local a,jK=Sim.coldEnv[5703]()
zOo[28]=function(i,e)local b=a.st and a.st.hero
return b and b.job and b.job.town==b.railTown and(b.railUntil or 0)>a.st.day
and(i==b.railTown or e==b.railTown)and jK(b)==6
end
end
do
local a,eb=Sim.coldEnv[5643]()
zOo[30]=function(c,bt)local t=eb.at(c,bt)local j=(t and eb.get(t)//5 or 0)-(a.Bio and a.Bio.penalty(a.st.hero,c)or 0)
if a.Memory and a.Memory.atPlot then j=j+a.Memory.atPlot(c,bt)end
return j
end
end
do
local E,EQ,M,a,aD,d,fc,j8,j_=Sim.coldEnv[5665]()
zOo[32]=function(Q)local j=0
for z in pairs(j8())do
if z>=18 and aD(z)>0 then local w=j_:get(z)[Q];j=j+(w==true and 1 or w or 0)end
end
return M(j,30)end
zOo[33]=function(b,c,k,h)local F=EQ(b,c,k,h)
if b.tried[E.vacancyKey(c,h)]and a.rnd(100)<=fc.bonus('job')*3 then
b.tried[E.vacancyKey(c,h)]=nil
F=F..' '..d(-4291)end
return F
end
end
do
zOo[36]=function(b,c)return b.settled==c.id and(b.adjust or 0)>0 and((b.adjust+9)//10)or 0
end
end
do
local I,a=Sim.coldEnv[5697]()
zOo[37]=function(c,bt)local j=0
for B,f in ipairs(a.st.hero.pp)do
if f.town==c.id and f.work==bt and not f.kin then
local x=I.feel(f)if x.rs>=30 and x.rs>x.gr then j=j-25 elseif x.gr>=30 or x.tr>=50 then j=j+15 end
end
end
return j
end
end
do
local Bh,a,jl,xR=Sim.coldEnv[5659]()
zOo[40]=function(cP,g)if jl[cP]then return Bh(cP)end
local h=cP:find('%u')and xR:get(cP)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cP,g)or 0
end
end
do
local Cy,Cz,G,H7,Hi,K,N,a,ac,au,bk,c6,d,ky,mx,nJ,oz,qC,vr,y=Sim.coldEnv[5683]()
zOo[41]=function(j)local b1=bk.capital({nat=j});return b1 and bk.people(b1)or 0 end
zOo[42]=function(j)local an
for B,c in ipairs(a.st.towns)do
if ky(c)==j and not c.cap and y.pop(c)>=400 and not y.rail(c)and not(a.Towns.gone and a.Towns.gone(c))and(not an or y.pop(c)>y.pop(an))then an=c end
end
if not an then return end
local b1=bk.capital(an)local af=b1 and K.route(an.id,b1.id,'foot')if not af then return end
local bY=0
for B,hT in ipairs(af.legs)do if hT[4]~=1 then bY=bY+hT[3]end end
return an,af,bY
end
zOo[43]=function(j,u)if u[1]=='rail'then
local c,B,bY=H7(j)if not c then return end
return N(50000,bY*2500)*100,20+bY//2,c
end
if u[1]=='univ'then local b1=bk.capital({nat=j});if not b1 or y.count(b1,'university')>0 then return end end
return N(150000,oz(j)*u[3])*100,u[4]end
zOo[44]=function(j,n)
local m=a.year()for B,u in ipairs(nJ)do
if m>=u[2]and(u[1]=='rail'or not n.d[u[1]])then
local ap,ej,c=Hi(j,u)if ap then return u,ap,ej,c end
end
end
end
zOo[45]=function(c,u)if c.big and c.big[u[1]]then return d(-12583)end
if a.year()<u[2]then return a.F(d(-12584),u[2])end
if y.scan(c).res<u[7]then return a.F(d(-12585),u[7])end
if u[8]=='rail'and not y.rail(c)then return d(-12586)end
end
zOo[46]=function()local q=a.st
local c=a.Hero.town()local j=ky(c)local n=ac(j)local bz,b1=bk.stateAcc(c)local Y=q.civ and q.civ.of
local r6=Y and Y.c==c.id and q.hero.town==c.id
local e={{'h',d(-12587)}}e[#e+1]={'t',d(-12588)}e[#e+1]={'r',d(-970),K.natName(j)}
e[#e+1]={'r',d(-8155),n.r..'%'}e[#e+1]={'r',d(-12589),bk.tax(c)..'%'}if b1 then
e[#e+1]={'r',d(-12590),b1.state>=0 and au(b1.state)or d(-12591)..au(-b1.state)}
if n.li then e[#e+1]={'s',a.F(d(-12592),au(n.li*100),au(n.lo*100))}end
e[#e+1]={'s',d(-12593)}end
e[#e+1]={'h',d(-12594)}if n.c then
local r=c6:get('n_'..n.c[1])local V=q.towns[n.c[4]]e[#e+1]={'note',a.F(d(-12595),G(r[1])..(n.c[1]=='rail'and V and' — '..y.name(V)or''),n.c[2],au(n.c[3]))}
end
for B,u in ipairs(nJ)do
if n.d[u[1]]then
local p=n.q and n.q[u[1]]or 10
e[#e+1]={'s',a.F(d(-12596),G(c6:get('n_'..u[1])[1]),n.d[u[1]],p,p<4 and d(-12597)or'')}
end
end
local u,ap,B,V=vr(j,n)if u and not n.c then
local r=c6:get('n_'..u[1])e[#e+1]={'s',a.F(d(-12598),G(r[1]),a.F(G(r[2]),V and y.name(V)or''),au(ap))}
end
e[#e+1]={'h',a.F(d(-12599),y.name(c))}e[#e+1]={'r',d(-12600),au(c.gov)}if c.bw then
e[#e+1]={'note',a.F(d(-12595),G(c6:get('t_'..c.bw[1])[1]),c.bw[2],au(c.bw[3]))}
end
for B,u in ipairs(mx)do
local r=c6:get('t_'..u[1])local aP=Cz(c,u)if not(aP and a.year()<u[2])then
local ap,ej=qC(c,u)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aP then
local p=c.big and c.big[u[1]]and(c.bq and c.bq[u[1]]or 10)e[#e+1]={'s',a.cap(aP)..(p and a.F(d(-12601),c.big[u[1]],p,au(qC(c,u)//1500))..(p<4 and d(-12602)or'')or'.')}
else
e[#e+1]={'r',d(-12603),a.F(d(-12604),au(ap),ej)}if r6 then
local ep=c.bw and d(-12605)or c.gov<ap and d(-12606)or nil
e[#e+1]={'b',d(-12607),function()Cy(c,u)a.note(a.F(d(-12608),G(r[1])))end,nil,ep}end
end
end
end
if not r6 then e[#e+1]={'s',d(-12609)}end
return e
end
end
do
local a,av,cl,dO,ef,s,zZz=Sim.coldEnv[5648]()
zOo[47]=function(h,m,r,k,j,e4,fj,hv)if j<2 then return end
local V=h+(r-1)*(a.clamp(k,1,j)-1)//(j-1)if V>h then cl(h,m+12,V-h,5)end
zZz.t1:rect(h,m+12,r,5)local kv=j>21 and 21 or j
for g=1,kv do local c=h+(r-1)*(g-1)//(kv-1);zZz.t1:line(c,m+19,c,m+24)end
cl(V-9,m,19,29);s.paper(V-7,m+2,15,25)
for g=-3,3,3 do zZz.t1:line(V+g,m+7,V+g,m+21)end
av(h-4,m+30,e4,16);av(h+r+4-dO(fj,16),m+30,fj,16)local a2=math.max(0,h-14)ef(a2,m-8,math.min(479,h+r+14)-a2,52,function(bF)hv(a.clamp(((bF-h)*(j-1)+(r-1)//2)//(r-1)+1,1,j))end)end
end
do
local Dp,IR,U,Z,a,a8,cq,d,dv,gk,jM,lG,nE,s,td,zZz=Sim.coldEnv[5655]()
zOo[48]=function(h,m,r,b)zZz.t0:rect(h,m,r,b);zZz.t0:rect(h+3,m+3,r-6,b-6)
local H,gF=a.W.sizeOf(U.size),U.nations
local g=({0.55,0.75,0.95})[U.size]local bo,bC=h+r//2,m+b//2-6
local ht,oJ=(r//2-14)*g,(b//2-18)*g
local function gr(i,H6)local j=math.floor(i)%20
local n=(td[j+1]+(td[(j+1)%20+1]-td[j+1])*(i-math.floor(i)))/100*H6
local c=i*math.pi/10
return math.floor(bo+ht*n*math.cos(c)+0.5),math.floor(bC+oJ*n*math.sin(c)+0.5)end
for u=1,3 do
local ao={}for i=0,20 do local ay,w=gr(i,1+(u-1)*4/ht);ao[#ao+1],ao[#ao+2]=ay,w end
if u==1 then zZz.t0:polyline(ao)else for i=u,19,2 do zZz.t0:line(ao[i*2-1],ao[i*2],ao[i*2+1],ao[i*2+2])end end
end
if gF>1 then
for C=1,gF do
local i=(C-0.5)*20/gF
for p=1,9,2 do
local aT,bg=gr(i,0.1+p*0.09);local Jv,JB=gr(i,0.1+(p+1)*0.09)zZz.t0:line(aT,bg,Jv,JB)end
end
end
for c=1,H[3]do
local o=(c-1)%gF
local x=((c-1)//gF*0.618+0.21)%1
local ay,w=gr((o-0.5+0.15+x*0.7)*20/gF,0.3+0.55*((c*0.414+0.1)%1))
if c<=gF then s.fill(ay-3,w-3,7,7);s.paper(ay-1,w-1,3,3)else s.fill(ay-1,w-1,3,3)end
end
local bY=H[1]*a.W.KM
local kY=math.floor(50*ht*2/bY+0.5)s.fill(h+10,m+b-14,kY,3);zZz.t0:line(h+10,m+b-18,h+10,m+b-11);zZz.t0:line(h+10+kY,m+b-18,h+10+kY,m+b-11)s.text(h+16+kY,m+b-24,d(-1042),14)
end
zOo[49]=function()return a8(function()U.year=Z(U.year,lG,nE)dv(d(-1043))IR(8,68,184,124)local hO;for B,u in ipairs(Dp)do if U.year<u[1]then hO=a.T(u[2]);break end end
for g,aF in ipairs(s.wrap(hO,18,264))do if g<=3 then s.text(204,74+(g-1)*24,aF,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,s.pick(268,16,a.F(d(-1044),H[3],H[1]*a.W.KM,H[2]*a.W.KM),a.F(d(-1045),H[3],H[1]*a.W.KM,H[2]*a.W.KM)),16)
s.text(204,172,({d(-1046),d(-1047),d(-1048)})[U.size],16)s.text(14,200,d(-1049),19);s.bold(168,199,tostring(U.year),20)
jM(92,236,296,U.year-lG+1,nE-lG+1,tostring(lG),tostring(nE),function(g)U.year=lG+g-1 end)cq(8,226,60,50,'-1',function()U.year=math.max(lG,U.year-1)end)cq(412,226,60,50,'+1',function()U.year=math.min(nE,U.year+1)end)s.text(14,300,d(-1050),19);s.bold(168,299,tostring(U.nations),20)
jM(26,330,428,U.nations,6,'1','6',function(g)U.nations=g end)s.text(14,388,d(-1051),16)gk(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1052),19);s.bold(168,428,U.code==''and d(-1053)or U.code,20)
s.text(22,454,d(-1054),16)s.chevron(452,451)local tF={d(-1055),d(-1056),d(-1057)}s.text(14,500,d(-1058),19);s.bold(168,499,tF[U.size],20)
jM(26,530,428,U.size,3,tF[1],tF[3],function(g)U.size=g end)cq(8,722,148,66,d(-772),function()s.back()end)local vb={d(-1059),d(-1060),d(-1061)}local mW=U.level or 2
s.bold(14,590,d(-1062),19)
for k=1,3 do
s.btn(8+(k-1)*156,618,150,48,vb[k],function()U.level=k end,false,mW==k)end
s.text(14,679,mW==1 and d(-1063)or mW==3 and d(-1064)
or d(-1065),16)cq(164,722,308,66,d(-1066),s.link('origin'),true)end)end
end
do
local kc,zZz=Sim.coldEnv[5634]()
zOo[50]=function(dY,fk)local dm=math.max(math.min(dY,fk*3//5),math.min(dY,480))local I=math.min(fk,dm*5//3)local dZ,hg=(dY-dm)//2,(fk-I)//2
local c0=(dm+479)//480
local fO,dd,dz
local z5=setmetatable({},{__mode='k'})
local id={fill=true,color=0}local M,N=math.min,math.max
local function bF(w)return w*dm//480|0 end
local function bh(w)return w*I//800|0 end
local function dp(V,i,j)return j>0 and N(1,V(i+j)-V(i))or 0 end
local function oC(f)local p={}for g=1,#f,2 do p[g],p[g+1]=dd+bF(f[g]),dz+bh(f[g+1])end
return p
end
local U={}function U.size()return 480,800 end
function U.clear(B,Fo)return fO:clear(Fo)end
function U.line(B,i,e,o,v,D)if i==o or e==v then
if i>o then i,o=o,i end
if e>v then e,v=v,e end
local r,b=dp(bF,i,o-i+1),dp(bh,e,v-e+1)return fO:rect(dd+bF(i),dz+bh(e),i==o and N(c0,r)or r,e==v and N(c0,b)or b,{fill=true,color=D and D.color})
end
return fO:line(dd+bF(i),dz+bh(e),dd+bF(o),dz+bh(v),D)end
function U.rect(B,h,m,r,b,D)local K,aY=dp(bF,h,r),dp(bh,m,b)h,m=dd+bF(h),dz+bh(m)if D and D.fill and not D.radius then return fO:rect(h,m,K,aY,D)end
return fO:rect(h,m,K,aY,{fill=D and D.fill,color=D and D.color,radius=D and D.radius and bh(D.radius),line_width=(D and D.line_width or 1)*c0})
end
function U.circle(B,h,m,n,D)return fO:circle(dd+bF(h),dz+bh(m),N(1,bh(n)),D)end
local function cD(f,D)local p,j={},0
local a9
for g=1,#f,2 do
local h,m,o,v=f[g],f[g+1],f[g+2],f[g+3]local ai,jv=bh(m),bh(m+1)-1
if j>240 then
local B,a3=fO:polyline(p,D)
if a3 then return nil,a3 end
p,j={p[j-1],p[j]},2
end
if v==m and jv>ai and(a9==m-1 or a9==m+1 or f[g+5]==m+1 or f[g+5]==m-1)then
local i,e=dd+bF(h),dd+bF(o)if o>h then e=dd+bF(o+1)-1 elseif o<h then i=dd+bF(h+1)-1 end
p[j+1],p[j+2],p[j+3],p[j+4]=i,dz+ai,e,dz+ai
p[j+5],p[j+6],p[j+7],p[j+8]=e,dz+jv,i,dz+jv
j=j+8
else
p[j+1],p[j+2]=dd+bF(h),dz+ai
j=j+2
end
a9=m
end
return fO:polyline(p,D)end
function U.polyline(B,f,D)if dm>480 then return cD(f,D)end return fO:polyline(oC(f),D)end
function U.polygon(B,f,D)return fO:polygon(oC(f),D)end
function U.text(B,h,m,l,D)return fO:text(dd+bF(h),dz+bh(m),l,D)end
function U.text_box(B,h,m,r,b,l,D)return fO:text_box(dd+bF(h),dz+bh(m),dp(bF,h,r),dp(bh,m,b),l,D)end
function U.image(B,eg,h,m,D)local l,J=D and D.src,z5[eg]local r,b=dp(bF,h,l and l.w or eg.width),dp(bh,m,l and l.h or eg.height)local V={w=r,h=b,src=l}
if J then
local i,e=N(0,M(bF(l and l.x or 0),bF(eg.width)-r)),N(0,M(bh(l and l.y or 0),bh(eg.height)-b))V={src={x=i,y=e,w=M(r,bF(eg.width)),h=M(b,bh(eg.height))}}end
return fO:image(J or eg,dd+bF(h),dz+bh(m),V)end
local bn={}function bn.on(t,kt)
fO,dd,dz=t,kt and 0 or dZ,kt and 0 or hg
return U
end
function bn.close(t)if dZ==0 then return end
t:rect(0,0,dZ,fk,id)t:rect(dZ+dm,0,dY-dZ-dm,fk,id)end
function bn.layer(r,b)local J,a3=ctx.layers:create(bF(r),bh(b))if not J then return nil,a3 end
local aD={width=r,height=b}
function aD.draw(B,aZ)return J:draw(function(t)return aZ(bn.on(t,true))end)end
function aD.release()return J:release()end
z5[aD]=J
return aD
end
function bn.font(ah,j)j=N(8,bh(j))local x=ah:size(j)if x and not x.px and(x.line_height or 0)>j then
local t=ah:size(j*5//6)
if t and t.line_height<=j then return t end
end
return x
end
function bn.back(j)return(j*480+dm-1)//dm end
function bn.touch(h,m)return(h-dZ)*480//dm,(m-hg)*800//I end
bn.name=dY..'x'..fk..'/'..dm..'x'..I
return bn
end
zOo[51]=function()local W,r,b=pcall(function()return ctx.screen.width,ctx.screen.height end)
zZz.bm0=W and r and b and not(r==480 and b==800)and kc(r,b)or nil
end
zOo[52]=function()return zZz.bm0 and zZz.bm0.name or'480x800'end
end
do
local Cb,D_,G0,G1,G2,GK,GZ,G_,K,a,bj,lH,mv,sI,zZz=Sim.coldEnv[5636]()
zOo[53]=function(j)j=mv[j]and j or 3
K.w,K.h,K.TOWNS,K.n=mv[j][1],mv[j][2],mv[j][3],j
return j
end
zOo[54]=function(co,de,p6)local q={v=a.FORMAT,sz=K.n or 3,seed=co,y0=de,day=0,min=0,rng=co%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
a.st,K.own,K.graph,K.riv,K.nets,zZz.dg0=q,nil,nil,nil,nil,nil
local cp,z,ik,bH,bm=0,0,{},0,{}return function()if cp==0 then
local kn,a4,vh=GZ(q)G1(q,kn)kn=nil
a.collect()local V=sI(q,a4,vh)local dE={}for k=1,#q.land do dE[k]=q.land:sub(k,k)end
for j,dI in ipairs(V)do
q.towns[j]={id=j,n=(bj(co,3)+j-1)%#lH+1,rank=D_[j]or 1,cells={dI},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for g=1,36 do q.towns[j].plots[g]=0 end
for v=1,6 do local C=K.side(dI,v);if C and dE[C]=='p'and bj(co,9,C)%3>0 then dE[C]='a'end end
end
q.land=table.concat(dE)cp=1
elseif cp==1 then
for B=1,4 do
z=z+1
local c=q.towns[z]if not c then z=0;G_(q,bm,a.clamp(p6 or 3,1,6));G2(q,bm);bm=nil;cp=2;break end
local ap=Cb(q,c.cells[1])bm[z]={}for j,p in ipairs(q.towns)do bm[z][j]=ap[p.cells[1]]or 100000 end
end
elseif cp==2 then
for B=1,8 do
bH=bH+1
if q.roads[bH]then GK(q,q.roads[bH],ik)else G0(q);ik=nil;cp=3;break end
end
else
z=z+1
if z>#q.towns then return 0 end
a.Town.found(q.towns[z])if z==#q.towns then
for B,c in ipairs(q.towns)do a.Town.week(c,true)end
q.book={}return 0
end
end
return cp<3 and#q.towns+2 or#q.towns-z
end
end
end
do
local K,a,ag,bj,he,i4,je,jp,lI,sF,y=Sim.coldEnv[5637]()
zOo[55]=function(c,k)local g,f=y.at(c,k)if not g then return y.land(c)end
local bl=jp(f)if bl==0 then return y.land(c)*4//5 end
local w=ag.cost(g)*(30+bl*7)//100
if je(f)==lI then w=w*3//5 end
return w+y.land(c)end
zOo[56]=function(c,k)return ag.cost((y.at(c,k)))//25 end
zOo[57]=function(c,k)local g,f=y.at(c,k)if not g or je(f)~=he or jp(f)<3 then return 0 end
local gn=a.px(ag.cost(g))//500
if g.cap>0 then return gn*i4(f)//g.cap end
local B,u,C=y.labour(c)return C>0 and gn*u//C or 0
end
zOo[58]=function(c,Q,ae)local b=a.st.hero
for k=#c.plots,1,-1 do
local f=c.plots[k]if f&63==Q and je(f)==he and y.ownerOf(f)~=2 and(not ae or i4(f)==0)and not(b and b.town==c.id and b.home and b.home.plot==k)then return k end
end
end
zOo[59]=function(c)local q=a.st
local b=q.hero
for k=1,#c.plots do
local f=c.plots[k]local g=ag.list[f&63]if g and je(f)==he then
local bl,aD=jp(f),y.ownerOf(f)local n=bj(q.seed,a.year(),c.id*1000+k,31)%100
local cd=aD==2 or b and(b.home and b.home.town==c.id and b.home.plot==k or b.job and b.job.town==c.id and b.job.plot==k)local cA=g.pub and a.Civic and a.Civic.keep and a.Civic.keep(c,g)local wG=cA and a.clamp(60-cA*30//100,15,60)or 30
if y.wear then wG=wG*y.wear(c,k)//100 end
if n<wG and bl>1 then bl=bl-1
elseif n<6 and bl==1 and not cd and(y.scan(c).n[f&63]or 0)>1 then y.close(c,k,'worn');bl=nil end
if bl and aD~=2 and bl<=6 and not(cA and cA<100)then
local az=g.pub and'gov'or g.cap>0 and'folk'or'biz'local bS=y.fix(c,k)
if c[az]>=bS*6 then a.pay({c.id,az},'world',bS*2,'repair');bl=bl+2 end
end
if bl and bl~=jp(c.plots[k])then c.plots[k]=sF(c.plots[k],bl);y.touch(c)end
end
end
local n=bj(q.seed,a.year(),c.id,11)%100
local o=y.scan(c)local bL=o.res
if n<12 then
local z=(bL>=3000 and a.year()>=1925)and'plant'or(bL>=900 or bL>=400 and y.rail(c))and'factory'or bL>=100 and'workshop'or'farm'if z=='farm'and K.around(c,'p')==0 then return end
local lR=y.build(c,ag.by[z])if not lR and z~='farm'and z~='workshop'then
local cJ=ag.by[z=='plant'and'factory'or'workshop']for k=#c.plots,1,-1 do
local f=c.plots[k]if not lR and f&63==cJ and je(f)==he and y.ownerOf(f)==0 and not(a.st.hero and a.st.hero.job and a.st.hero.job.town==c.id and a.st.hero.job.plot==k)then
c.plots[k]=sF(f-cJ+ag.by[z],10);y.touch(c);lR=true
end
end
end
if lR then
a.pay({c.id,'biz'},'world',y.cost(c,ag.list[ag.by[z]]),'build')a.news({'020','020'},c.id,y.pair(c),ag.list[ag.by[z]].name)end
elseif n<18 then
local P={}for k=1,#c.plots do
local f=c.plots[k]local g=ag.list[f&63]local FW=(g and g.tags or''):find('food',1,true)and#y.find(c,'food')<2
if g and g.cat=='prod'and je(f)==he and y.ownerOf(f)~=2 and not FW then P[#P+1]=k end
end
if#P>1 then
local k=P[bj(q.seed,a.year(),c.id,12)%#P+1]local g=y.at(c,k)a.news({'021','021'},c.id,y.pair(c),g.name)y.close(c,k,'bust')end
end
end
end
Sim.ov=zOo error('',0)
