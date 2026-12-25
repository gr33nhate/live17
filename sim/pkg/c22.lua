local zOo={}
do
local E,G,a,aC,ah,at,bg,cR,cU,cl,d,hz,i9,q,s=Sim.coldEnv[5681]()
zOo[1]=function(k,...)return s.tabs({...},cl[k],function(j)cU(1,k*10+j)()end)end
zOo[2]=function()local l,c,v=q(),E.town(),a.st.day
local cF,A=a.Story.sums,l.ms
if A then cl[2]=2 end
local e,gw,tK={{'h',d(-12508)},i9(2,d(-12509),d(-12510))},a.Towns.gone(c),v<(l.ban or 0)
if cl[2]==1 then
e[3]={'s',d(-12511)..at(l.nb)..(tK and d(-12512)..l.ban-v..d(-1558)or'')}if gw then return e end
if not tK then
e[4]={'g',{cF(d(-12513)),cU(10,5)},{cF(d(-12514)),cU(10,20)}}
e[5]={'s',d(-12515)}end
e[#e+1]=aC(cF(d(-12516)),11)
if not tK then e[#e+1]=aC(d(-12517),12)end
else
e[3]={'t',G(hz:get(10)[l.rk+1])..(l.rk>0 and d(-12518)..l.en or'')}if A then
local n=bg(a.st.seed,A.p,77)
local f={f=n%3==0,n=n//3%12+1,s=n//36%16+1,age=30+n//576%30}e[4]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,f);s.bold(h+96,m+30,a.People.name(f),20)end}e[5]={'t',ah(d(-12519),a.People.name(f),at(A.r))}
if A.k==2 then
e[6]={'t',d(-12520)}cR(e,14)else
cR(e,13)end
elseif not gw then
local bm=7-v+(l.lm or-99)e[4]=bm>0 and{'s',ah(d(-12521),bm)}or aC(d(-12522),15)
if l.rk==0 then
e[5]=aC(d(-12523),19,2)else
local bW,vo,g=({2,5,9})[l.rk],0,a.W.natOf(c)for B,h in ipairs(a.st.towns)do if a.W.natOf(h)==g and not a.Towns.gone(h)and a.Town.pop(h)>=800 then vo=vo+1 end end
e[5]=aC(d(-12524),18,nil,nil,not bW and d(-12525)
or l.en<bW and ah(d(-12526),bW,l.en)or l.rk==3 and vo<2 and d(-12527)or nil)end
end
end
return e
end
end
do
local E,P,S,a,ah,d,dP,eM,gP,gj,jX,rS,rf,sW,y=Sim.coldEnv[5662]()
zOo[3]=function(j)local b,x=S(),ah()local g=x.kids[j]if not g then return{{'h',d(-986)}}end
local i=eM(g)local B,fG=rf(b,x,gj())local ab=gP(g)local function qa(l)return function()local c=b.home and a.st.towns[b.home.town]or E.town()
local ap=l==2 and jX.priv or l==3 and jX.board or 0
local am=(i<7 and d(-3989))or(i>17 and d(-3990))or(l<3 and not y.has(c,'study1')and d(-3991))
if am then a.note(ab..': '..am);return end
if ap>0 and b.cash<ap*4 then a.note(dP(ap*4));return end
g.sch,g.edu=l>1 and l or nil,P(g.edu or 1,2)a.note(ab..': '..(l==3 and d(-3992)
or l==2 and d(-3993)or d(-3994)))end
end
local e={{'h',d(-3995)..ab},{'s',d(-3996)..sW(fG)},
{'gap',6},{'t',d(-3997)},{'b',d(-3998),qa(1),d(-3999)},{'b',d(-4000),qa(2),sW(jX.priv)},{'b',d(-4001),qa(3),sW(jX.board)},{'s',a.F(d(-4002),i<7 and d(-4003)or rS(g))..' '..d(-4004)},
{'gap',6},{'t',d(-4005)},{'b',g.tut and d(-4006)or d(-4007),function()if not g.tut and(i<6 or i>18)then a.note(ab..': '..d(-4008));return end
if not g.tut and b.cash<jX.tut*2 then a.note(dP(jX.tut*2));return end
g.tut=not g.tut or nil
a.note(ab..': '..(g.tut and d(-4009)or d(-4010)))
end,sW(jX.tut)}}return e
end
end
do
local Cw,E,U,a,d,s,y=Sim.coldEnv[5669]()
zOo[4]=function()local c=E.town()local e={{'h',a.F(d(-7192),y.name(c))}}for v=1,#c.cells do
local A=Cw(c,v)e[#e+1]={'b',U.ward(c,v),function()s.openWard(v)end,d(-7193),keep=6}
e[#e+1]={'bar',d(-7194),A.wealth*10,A.wealth}e[#e+1]={'bar',d(-7195),A.cond*10,A.cond}e[#e+1]={'bar',d(-7196),A.safe*10,A.safe}e[#e+1]={'bar',d(-7197),A.clean*10,A.clean}e[#e+1]={'bar',d(-7198),A.prestige*10,A.prestige}
e[#e+1]={'r',d(-7199),tostring(A.services)}e[#e+1]={'gap',8}end
e[#e+1]={'s',d(-7200)}
e[#e+1]={'b',d(-7201),function()s.home('place')end}return e
end
end
do
local by,d,hQ,s=Sim.coldEnv[5674]()
zOo[5]=function()if by()then return{{'img',0,hQ}}end
return{{'h',d(-8543)},{'b',d(-1070),function()s.home('place')end}}
end
end
do
local AK,Da,E,G,G4,H5,I,P,V,a,ag,ah,ak,at,bP,d,e7,fR,i9,jF,jl,kA,oi,r3,s,ts,tx,vm,wG,y,zQ,zo,zZz=Sim.coldEnv[5666]()
zOo[6]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bP()local T,ae=b.job,b.home
local x=a.Funds.forecast()local e={{'h',d(-5779)},{'b',d(-5819),s.link('budget'),a.Funds.signed(x.net)},
{'s',a.F(d(-5820),at(x.pay),at(x.rent),at(x.food))},{'s',a.F(d(-5821),x.shifts)}}
if x.living>0 then e[#e+1]={'b',d(-5822),s.link('living'),at(x.living)}end
if x.short then e[#e+1]={'s',d(-5823)}end
if T then
e[#e+1]={'img',50,oi}
e[#e+1]={'s',r.tempo==1 and d(-5824)or r.tempo==3 and d(-5825)or d(-5826)}local iM=ae and ae.town==c.id and 100 or a.winter()and 40 or 60
local ap=E.tire(45,T.tier==1)+(r.tempo==3 and 8 or 0)e[#e+1]={'s',a.F(d(-5827),ap,iM)}else e[#e+1]={'g',{d(-5828),s.link('work')},{d(-5671),s.link('gigs')}}end
a.Plan.rows(e)if r.rem>0 then e[#e+1]={'b',d(-5829)..r.rem,function()ak.live(r.rem,true)end}end
e[#e+1]={'g',{d(-5830),function()ak.live(7)end},{d(-5831),function()ak.live(28)end}}
if r.report then e[#e+1]={'b',d(-5832),s.link('week_report')}end
return e
end
zOo[8]=function()local b,r=a.st.hero,bP()local n=r.report
local e={{'h',n and ah(d(-5833),n.n)or d(-5834)}}if n then
if n.stop and n.stop~=''then e[#e+1]={'note',n.ru==a.ru and n.stop or d(-5835)}end
e[#e+1]={'b',d(-5836),s.link('budget'),a.Funds.signed(n.diff)}e[#e+1]={'s',a.F(d(-5837),n.done,at(n.paid),n.tasks)}
if n.inflow or n.outflow then e[#e+1]={'s',ah(d(-5838),at(n.inflow or 0),at(n.outflow or 0))}end
if n.visits or n.minor then e[#e+1]={'s',ah(d(-5839),n.visits or 0,n.minor or 0)}end
if n.press then e[#e+1]={'s',d(-301)..' '..(n.stress or 0)..' → '..n.press}end
if n.skill>n.sk then e[#e+1]={'s',d(-2817)..(n.skill-n.sk)}end
local function bW(aX,bC,b3)e[#e+1]={'bar',aX..(bC~=b3 and(bC>b3 and' +'or' ')..bC-b3 or''),bC}end
bW(d(-457),n.after[1],n.hl);bW(d(-4589),n.after[2],n.en)bW(d(-4591),n.after[3],n.fd);bW(d(-5840),n.after[4],n.md)if b.ill then
e[#e+1]={'t',d(-5841)}
e[#e+1]={'b',d(-4765),s.link('clinic')}elseif not E.works(b)then e[#e+1]={'b',d(-932),s.link('work')}elseif b.food<35 then e[#e+1]={'b',d(-455),function()s.go('cat','food')end}end
if r.rem>0 then e[#e+1]={'b',d(-5842)..r.rem,function()ak.live(r.rem,true)end}end
end
e[#e+1]={'b',d(-5843),function()s.back()end}return e
end
zOo[20]=function(w)if type(w)=='string'then return d(w,w)end return G(w)end
zOo[21]=function(c,bq,bT)local n,g=jF(c,bq)if not g then return 100 end
local k=100+(Da[g.id]or 0)+(n and n[2]==3 and 5 or 0)local L=n and n[5+bT]return k+(L and n.rate and n.rate[bT*10+bq%#L+1]or 0)
end
zOo[22]=function(c,bq,bT)local g=y.at(c,bq)return I.postName(g and g.id,bq,bT,a.year())end
zOo[23]=function(z,bq,bT,db)local n=z and ts:get(z)local L=n and n[5+bT]if not L then return a.cap(G(ag.tier[bT].name))end
if n.was and bT==2 and db<1912 then return tx(n.was)end
return tx(L[bq%#L+1])end
zOo[24]=function(n)return n and a.Body.craftName(n[1])or d(-989)end
zOo[25]=function(bT,c,bq)local am=vm(bT,c,bq)
local n=c and bq and jF(c,bq)local h=n and n[5]if not am and bT==2 and(h=='lorry'or h=='bus'or h=='train')then
am=a.BodyParts.able(a.st.hero,h=='train'and'see'or'drive')if am then return am end
end
if am or bT<3 then return am end
local bW=bT==4 and 208 or 40
local Bs=a.st.hero.shifts//6+P(0,E.age()-22)*26
if Bs<bW then return ah(d(-5647),bW-Bs)end
end
zOo[26]=function(b,c,j,h)if b.mayor then return d(-5648)end
if b.jail then return d(-5649)end
local g=y.at(c,h.plot)if g and b.traits and b.traits.record and(g.id=='court'or g.id=='bank'or g.id=='police'or g.id=='townhall')and a.st.day-(b.freed or b.day0)<1008 then
return d(-5650)
end
return r3(b,c,j,h)end
zOo[27]=function(z,j,h,aX,ft)
local i=V.by[z]return{'b',aX or G(i.name),function()V.run(i,j,h);jl()end,ft,(V.can(i,j,h))}end
zOo[28]=function()return s.tabs({d(-5757),d(-5758),d(-5759),d(-5760)},zZz.cl1,function(j)zZz.cl1=j end)end
zOo[29]=function(e,c,ga)local q=a.st
local O=E.leads(c,ga)for B,u in ipairs(O)do
local p,al=q.towns[u.id],u.best
e[#e+1]={'s',y.name(p)..d(-5761)..a.span(u.mins)..' · '..G(y.at(p,al.plot).name)..d(-5762)..u.n}
e[#e+1]={'b',I.title(p,al.plot,al.tier),function()s.go('trip',u.id)end,at(kA(a.st.hero,{town=p.id,plot=al.plot,tier=al.tier}))..d(-825)}end
if#O==0 then e[#e+1]={'t',d(-5763)}end
return e
end
zOo[30]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bP()local e={{'h',d(-932)},i9()}if zZz.cl1==4 then
e[3]={'t',d(-5764)}if b.paper~=q.day//7 then
e[4]={'s',d(-5765)}e[5]=V.by.paper and e7('paper')or{'b',d(-5766),s.link('press')}return e
end
return zQ(e,c,15)end
local T=b.job
if T then
local iR=q.towns[T.town]
local n,g=jF(iR,T.plot)local dZ=AK(b,T.tier)e[#e+1]={'t',I.title(iR,T.plot,T.tier)..' · '..(T.tier==4 and d(-5767)or T.tier==3 and d(-5768)or T.tier==2 and d(-5769)or d(-5770))}
e[#e+1]={'s',G(g.name)..(iR~=c and', '..y.name(iR)or'')..' · '..at(kA(b,T))..d(-825)..(dZ>0 and' (+'..dZ..'%)'or'')}e[#e+1]={'s',fR(n)..': '..b.skill..'/100 · '..ah(d(-5771),T.wn or 0,at(T.due),T.miss)}
e[#e+1]=e7('shift')e[#e+1]={'g',{d(-5772),s.link('career')},{d(-5773),s.link('team')}}e[#e+1]={'b',d(-5774),s.link('trade_skill')}if r.run or I.mode()then e[#e+1]={'b',r.run and d(-5775)or I.mode()=='call'and d(-5776)or d(-5742),s.link('run')}end
if n and iR==c then e[#e+1]={'b',(q.day-r.hl>=7 or r.hc)and d(-5628)or d(-5777),I.hard,nil,zo()}end
local cY=E.nextTier(g,T.tier)if cY and iR==c then e[#e+1]=e7('raise',nil,nil,d(-5778)..I.title(iR,T.plot,cY),at(kA(b,{town=iR.id,plot=T.plot,tier=cY,plus=T.plus}))..d(-825))end
if r.trip then e[#e+1]={'b',d(-5700),s.link('mission')}end
e[#e+1]={'g',{d(-5779),s.link('week_plan')},{d(-5780),function()s.ask(d(-5781),d(-5782),d(-5783),function()return(select(2,V.run(V.by.quit)))end)end}}
elseif q.civ and q.civ.of and q.towns[q.civ.of.c]then
local X=q.civ.of
e[#e+1]={'t',E.post(b)..d(-5784)}e[#e+1]={'s',ah(d(-5785),at(a.Civic.salary(q.towns[X.c])),X.left)}
e[#e+1]={'b',d(-5786),s.link('office')}return e
else
e[#e+1]={'t',ah(d(-5787),G(ag.edu[b.edu+1]),b.skill)}end
e[#e+1]={'gap',6}local qp,i6=E.vacancies(c),0
for B,w in ipairs(qp)do
local n,g=jF(c,w.plot)local fY=w.tier>=3 and 1 or n and n[2]or 2
if(g.cat=='civic'and g.pub and 3 or(w.tier>=3 or fY==1)and 2 or 1)==zZz.cl1 then
i6=i6+1
e[#e+1]={'s',G(g.name)..' · '..(fY==3 and d(-5788)or fY==2 and d(-5789)or d(-5790))
..d(-5791)..G(ag.edu[ag.tier[w.tier].edu+1])..' · '..fR(n)}e[#e+1]=e7('apply',nil,w,I.title(c,w.plot,w.tier),at(kA(b,{town=c.id,plot=w.plot,tier=w.tier}))..d(-825))end
end
if i6<=1 then
e[#e+1]={'t',i6==0 and d(-5792)
or d(-5793)}zQ(e,c,2)end
e[#e+1]={'b',d(-5794),s.link('gigs')}return e
end
zOo[39]=function()if a.st.hero.dead then a.forget();s.home('dead');return true end end
zOo[40]=function(b,c,j,h)local l=G4(b,c,j,h)local T=b.job
if T and T.since==a.st.day and T.plot==h.plot and T.tier==h.tier and T.due==0 then
return ah(d(-5651),I.title(c,h.plot,h.tier),G(y.at(c,h.plot).name),at(kA(b,T)))
elseif b.tried[E.vacancyKey(c,h)]then
local v9=not b.hasRec and d(-5652)or b.shifts<72 and d(-5653)or d(-5654)if(b.dress or 0)<=50 then v9=v9..d(-5655)end
return l..' '..v9..'.'end
return l
end
zOo[43]=function(t,h,m,r)local n=zZz.cS2
local l,bl,bA=n.s,h+r//2,m+78
local function Z(j,sj)return bl+wG[j%16+1]*sj//64,bA+wG[(j+12)%16+1]*sj//64 end
local function ex(sj)local f={}
for j=0,16 do f[#f+1],f[#f+2]=Z(j,sj)end
t:polyline(f)end
if n.t then s.mid(h,r,m,n.t,17)end
if l==0 then
for u=-1,1,2 do
local i,j,D=bl+u*40,bl+u*9,bl+u*78
for g=0,4 do t:line(i-24,bA-40+g*18+u*3,i+24,bA-40+g*18+u*3)end
t:polyline({D,bA-60+u*4,j+u*4,bA-60-u*4,j-4,bA-40,j+5,bA-22,j-5,bA-4,j+6,bA+14,j-4,bA+32,j+3,bA+54,D,bA+58+u*4,D,bA-60+u*4})
end
else
for p=0,4 do t:polyline({bl-19,bA-8+p,bl-6,bA+8+p,bl+22,bA-22+p})end
ex(33);ex(37)if l==3 then ex(42)end
for j=0,15 do
if j~=4 and j~=12 then
if l>=2 then
local cd,ce=Z(j,52)local ba,a_=Z(j+(j>4 and j<12 and 1 or-1),60)local bX,b4=(a_-ce)//4,(cd-ba)//4
t:polyline({cd,ce,(cd+ba)//2+bX,(ce+a_)//2+b4,ba,a_,(cd+ba)//2-bX,(ce+a_)//2-b4,cd,ce})
end
if l==3 and(j>6 and j<15 or j<2)then local cd,ce=Z(j,68);local ba,a_=Z(j,76);t:line(cd,ce,ba,a_)end
end
end
for u=-1,1,2 do t:polyline({bl+u*4,bA+36,bl+u*22,bA+32,bl+u*34,bA+70,bl+u*23,bA+64,bl+u*17,bA+74,bl+u*4,bA+36})end
end
s.mid(h,r,m+160,n.k=='run'and''or l==0 and d(-5753)or l==1 and d(-5754)or l==2 and d(-5755)or d(-5756),26,true)
end
zOo[44]=function()local n=zZz.cS2
local e={}if n then e[1]={'img',196,H5};e[2]={'t',n.g}else e[1]={'h',d(-932)}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-1070),function()zZz.cS2=nil;s.back()end}return e
end
end
do
local aa,ab,d,s=Sim.coldEnv[5698]()
zOo[7]=function(e)e[#e+1]={'g',{d(-13287)..' · '..ab(aa.get().mode),s.link('schedule')},
{d(-13288),s.link('stops')}}end
end
do
local DK,DL,E,J,a,ag,d,k9,y=Sim.coldEnv[5637]()
zOo[9]=function(c,ga)local q,dd,O=a.st,J.reach(c.id),{}for z,p in ipairs(q.towns)do
if z~=c.id and dd[z]then
local qp=E.vacancies(p)if#qp>0 then O[#O+1]={id=z,n=#qp,mins=dd[z],vac=qp}end
end
end
table.sort(O,function(i,o)if i.n~=o.n then return i.n>o.n end return i.id<o.id end)for k=#O,ga+1,-1 do O[k]=nil end
for B,u in ipairs(O)do
for B,w in ipairs(u.vac)do if not E.unfit(w.tier,q.towns[u.id],w.plot)and(not u.best or w.tier>u.best.tier)then u.best=w end end
u.best,u.vac=u.best or u.vac[1],nil
end
return O
end
zOo[10]=function(c,w)return c.id*10000+w.plot*10+w.tier end
zOo[11]=function(bT,c,bq)local b,p=a.st.hero,ag.tier[bT]if b.edu<p.edu then
local T=b.job
local aN=c and T and T.town==c.id and T.plot==bq
if not(aN and p.edu==b.edu+1 and a.st.day-T.since>=DK and b.skill>=DL)then
return a.F(aN and p.edu==b.edu+1 and d(-151)
or d(-152),a.T(ag.edu[p.edu+1]))end
end
if b.skill<p.skill then return a.F(d(-153),p.skill,b.skill)end
end
zOo[12]=function(c,cO)local bj=a.Towns
if not(bj and bj.ntax)then return 0,0 end
local gc=bj.stateAcc(c)return cO*bj.tax(c)//100,gc and cO*bj.ntax(c)//100 or 0,gc
end
zOo[34]=function()local b=a.st.hero
local cG=b.traits
if not cG or b.shifts>=156 then return 0 end
return((cG.scar and(b.dress or 0)<=50)and 15 or 0)+(cG.record and 15 or 0)+((a.BodyParts and a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))and 10 or 0)
end
zOo[62]=function(g,bT)for o in g.tiers:gmatch('%d')do if tonumber(o)>bT then return tonumber(o)end end
end
zOo[63]=function(c,j,bT)local b=a.st.hero
b.job={town=c.id,plot=j,tier=bT,since=a.st.day,due=0,miss=0,asked=0}if a.Bio then a.Bio.post(b)end
end
zOo[64]=function(c,g)return{c.id,g and g.pub and'gov'or'biz'}end
zOo[65]=function(b)local C=b.job
if not C then return end
local c=a.st.towns[C.town]local g=y.at(c,C.plot)return k9(c,g),g,c
end
zOo[66]=function()local b=a.st.hero
local c5,g,c=E.employer(b)
if c5 then return c5,E.pay(c,b.job.tier,b.job.plot),c,g end
end
zOo[67]=function(c,bq,cO)a.pay(k9(c,y.at(c,bq)),'hero',cO,'wages')local o,k,gc=E.tax(c,cO)a.pay('hero',{c.id,'gov'},o,'tax')if gc then a.pay('hero',gc,k,'state')end
return cO-o-k,o+k
end
zOo[68]=function(T)if not T or T.due<=0 then return end
local ek,jL=E.wage(a.st.towns[T.town],T.plot,T.due)T.due=0
return ek,jL
end
zOo[69]=function(b)b=b or a.st.hero
if b.jail then return d(-7955)end
if b.army then return d(-16480)end
if a.st.way then return d(-8897)end
end
zOo[70]=function(bN)local b=a.st.hero
E.settle(b.job)b.job=nil
a.news(bN,b.town)a.note(a.T(bN))end
zOo[71]=function()local q,b=a.st,a.st.hero
for B,c in ipairs(q.towns)do y.year(c)end
if b.bank>0 then
a.pay('world','bank',b.bank//50,'interest')end
local i=E.age()
if i>=60 then
local a9=(i-58)*(i-58)//4
if a.rnd(1000)<=a.risk(a9)then b.health=0;b.hurt={age=100}end
end
if a.People then a.People.year()end
a.fire('year')a.news({'02h','02h'},0,a.year(),i)end
zOo[72]=function()
local b=a.st.hero
if b.dead then return end
local gg,ga='ill',0
for g,w in pairs(b.hurt)do if w>ga or w==ga and w>0 and g<gg then gg,ga=g,w end end
b.dead={cause=gg,age=E.age(),day=a.st.day,town=b.town}end
end
do
local CY,E,a,a3,ac,am,cM,eU,h2=Sim.coldEnv[5638]()
zOo[13]=function(b,bU)b=b or a.st.hero
local pp,yP,qT,gz=cM.works(b,'eyes'),cM.works(b,'ears'),cM.works(b,'arms'),cM.works(b,'legs')if bU=='see'then return pp>=3 and am('see')or nil
elseif bU=='hear'then return yP>=2 and am('hear')or nil
elseif bU=='drive'then
if pp==1 or pp>=3 then return am('see')end
if qT>=2 then return am('arm')end
if gz>=2 then return am('leg')end
elseif bU=='cycle'then
if pp>=3 then return am('see')end
if gz>=1 then return am('leg')end
elseif bU=='heavy'then
if pp>=3 then return am('see')end
if qT>=2 then return am('arm')end
if gz>=2 then return am('leg')end
elseif bU=='stand'then return gz>=2 and am('leg')or nil
elseif bU=='army'then
if cM.get(b,'eyes')>=2 then return am('see')end
if yP>=2 then return am('hear')end
if qT>=1 then return am('arm')end
if gz>=1 then return am('leg')end
if cM.get(b,'lungs')>=2 then return am('lungs')end
if cM.get(b,'heart')>=1 then return am('heart')end
elseif bU=='fight'then
if cM.get(b,'eyes')>=2 then return am('see')end
if qT>=1 then return am('arm')end
if gz>=1 then return am('leg')end
if cM.get(b,'heart')>=1 then return am('heart')end
end
end
zOo[73]=function(b,z,cv,ha)local e=ac(b)local aG=e[z]or 0
if cv==aG or(cv<aG and not ha)then return false end
local f=a3(z)local q=f.st
for B,l in ipairs({{q[aG+1],1},{q[cv+1],-1}})do
local v=l[1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+l[2]*v[j+1],1,10)end
end
e[z]=cv>0 and cv or nil
if b.aid and b.aid[z]then
local k8=a3(z)if k8.aid and aG>0 and aG<=k8.aid[1]then local v=q[aG+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]-v[j+1],1,10)end end
if cv>(k8.aid and k8.aid[1]or 0)or cv<aG then b.aid[z]=nil
else local v=q[cv+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end end
end
return true
end
zOo[74]=function(b,z)ac(b)if b.aid[z]then return end
b.aid[z]=true
local f,w=a3(z),cM.get(b,z)
if f.aid and w>0 and w<=f.aid[1]then
local v=f.st[w+1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end
end
end
zOo[75]=function(b,z)local f=a3(z);return f.lv[cM.get(b,z)+1]end
zOo[76]=function()local b=a.st and a.st.hero
if not b or b.dead then return end
local i=E.age()local id=function(f)a.news(f,0)end
if i>=40 and cM.get(b,'eyes')==0 and eU(i>=55 and 120 or 60)then
cM.set(b,'eyes',1);id({'03S','03S'})end
if i>=60 and cM.get(b,'ears')==0 and eU(i>=72 and 90 or 40)then
cM.set(b,'ears',1);id({'03T','03T'})end
local T=b.job
local g=T and a.Town.at(a.st.towns[T.town],T.plot)local Fp=g and CY[g.id]
if i>=45 and cM.get(b,'lungs')<2 and eU((Fp and 25 or 4)*(cM.get(b,'lungs')+1))then
cM.set(b,'lungs',2);id({'03U','03U'})
end
end
zOo[77]=function(z,cv)
local f=h2[z]return{f.n[1]..': '..f.lv[cv+1][1],f.n[2]..': '..f.lv[cv+1][2]}end
end
do
local E,W,a,aV,d,tb=Sim.coldEnv[5639]()
zOo[14]=function(aH)local b=a.st.hero
local D=b.shame and a.st.towns[b.shame]
if not(D and aH)then return b.shame~=nil end
if a.W.natOf(D)~=a.W.natOf(aH)then return true end
return a.W.dist(D.cells[1],aH.cells[1])>=tb
end
zOo[15]=function(aH)local b=a.st.hero
local c=aV.tags(b)local F={}
local function ad(k,r)if k~=0 then F[#F+1]={k,r}end end
local gL=aV.class(b)local wC=E.age()<25
ad(gL==1 and(wC and-1 or-2)or gL==2 and(wC and 0 or-1)or gL==4 and 1 or gL==5 and 2 or 0,d(-229))ad(c.mayor and 2 or c.boss and 1 or c.worker and-1 or(c.jobless and not wC and gL<=2)and-1 or 0,d(-230))
ad((b.edu or 0)>=3 and 1 or 0,d(-231))local gh=aH and b.fame and b.fame[aH.id]or 0
ad(gh>=80 and 2 or gh>=50 and 1 or gh<=-30 and-2 or gh<=-10 and-1 or 0,d(-232))local bB,dT=aV.far(aH),aV.good()local aG=(b.traits or{}).recDay and a.st.day-b.traits.recDay>=5*336 and dT>=3
ad(c.record and((bB or aG)and-1 or-2)or 0,(bB or aG)and d(-233)or d(-234))ad(c.foreign and-1 or 0,d(-235))ad((c.dirty and-1 or 0)+(c.dressed and 1 or 0)+(c.scarred and-1 or 0),d(-236))
ad(c.charming and 1 or c.plain and-1 or 0,d(-237))ad((c.blind or c.maimed)and gL<=3 and-1 or 0,d(-238))ad(c.honest and 1 or c.crook and not bB and-1 or 0,d(-239))ad(aH and b.arr and b.arr[1]==aH.id and a.st.day-b.arr[2]>=10*336 and 1 or 0,d(-240))
ad(dT>=6 and 1 or 0,d(-241))return F
end
zOo[16]=function(aH)local k=0
for B,f in ipairs(aV.regardParts(aH or E.town()))do k=k+f[1]end
return W(k,-3,3)end
end
do
local E,a,ag,d,y=Sim.coldEnv[5643]()
zOo[17]=function(b,c,j,h)local cw
for B,w in ipairs(E.vacancies(c))do if w.plot==h.plot and w.tier==h.tier then cw=true end end
if not cw then return d(-612)end
if a.st.civ and a.st.civ.of then return d(-613)end
if b.job and b.job.town==c.id and b.job.plot==h.plot and b.job.tier==h.tier then return d(-614)end
if b.tried[E.vacancyKey(c,h)]then return d(-615)end
return E.unfit(h.tier,c,h.plot)end
zOo[36]=function(b,c,j,h)local r,B,C=y.labour(c)local eU=a.Self.regard(c)*6+(C>r and 90 or 55)-(h.tier-1)*15+b.skill//3-(b.clean<30 and 30 or 0)+((b.dress or 0)>50 and 15 or 0)+E.q(5)*4+E.q(6)*2-E.marked()+(b.hasRec and 10 or 0)
+a.Rep.hire(c,h.plot)if a.rnd(100)>eU then
b.tried[E.vacancyKey(c,h)]=true
return d(-616)end
if b.job then E.lose({'09f','09f'})end
E.hire(c,h.plot,h.tier)
return a.F(d(-618),a.T(y.at(c,h.plot).name),a.T(ag.tier[h.tier].name),a.money(E.pay(c,h.tier,h.plot)))
end
zOo[78]=function(b)if b.skill<30 then b.skill=b.skill+1 end;return d(-493)end
zOo[79]=function(b)if b.ill then b.ill=nil;E.fx({health=6});return d(-507)end
E.fx({health=10});return d(-508)
end
zOo[80]=function(b)b.ill=nil
for B=1,5 do
if b.dead then break end
E.fx({food=40,health=5});E.night('ward')end
return d(-511)end
zOo[81]=function(b,c,j,h)a.pay('hero','bank',h,'deposit');return a.F(d(-522),a.money(b.bank))end
zOo[82]=function(b,c,j,h)if(h or 0)<=0 or b.bank<h then return d(-524)end end
zOo[83]=function(b,c,j,h)a.pay('bank','hero',h,'deposit');return a.F(d(-525),a.money(b.bank))end
zOo[84]=function(b)b.paper=a.st.day//7;return d(-527)end
zOo[85]=function(b,c,j,f)if not f or not f.rel then return d(-532)end
if f.town==c.id then return d(-533)end
if not y.has(a.st.towns[f.town],'mail')then return d(-534)end
if f.last==a.st.day then return d(-535)end
end
zOo[86]=function(b,c,j,f)f.rel=a.clamp(f.rel+3,0,100);f.last=a.st.day;return a.F(d(-536),a.People.name(f))end
zOo[87]=function(b)if a.weekday()==7 then return d(-539)end
if b.ill then return d(-540)end
if b.clean<10 then return d(-541)end
end
zOo[88]=function(b,c)local T=b.job
local g=y.at(c,T.plot)T.due=T.due+(a.Work and a.Work.shiftPay(b,T)or E.pay(c,T.tier,T.plot)//6)b.did.shift=a.st.day
b.shifts=b.shifts+1
if a.Story then a.Story.shift(c.id)end
if b.skill<ag.tier[T.tier].top and b.mood>=15 and b.shifts%((8-E.q(3))*T.tier)==0 then b.skill=b.skill+1 end
E.fx({food=-10,mood=-2,clean=-5})if g.risk and a.rnd(10000)<=a.risk(g.risk*2)then
E.fx({health=-25},'work')a.news({'08U','08U'},b.town)return d(-543)
end
return a.F(d(-544),a.money(T.due))end
end
do
local G,aC,e1,t1=Sim.coldEnv[5665]()
zOo[18]=function(z)return G(e1:get('craft')[z])end
zOo[19]=function(g,aL)local z=t1(g)return aL*aC.craft(z)*((z>=11 and z<=16 or z==22)and 40 or 25)//10000
end
end
do
local S,di=Sim.coldEnv[5672]()
zOo[31]=function(bT)local b=S()if bT<3 then local am=di.able(b,'see');if am then return am end end
if bT==1 then local am=di.able(b,'heavy');if am then return am end end
end
end
do
local fm,lN=Sim.coldEnv[5689]()
zOo[32]=function(b,C)local x=b.trades and fm(C or b.job)local n=x and b.trades[x]return n and lN:get(x)[n.pick]
end
end
do
local a,jE=Sim.coldEnv[5702]()
zOo[33]=function(i,e)local b=a.st and a.st.hero
return b and b.job and b.job.town==b.railTown and(b.railUntil or 0)>a.st.day
and(i==b.railTown or e==b.railTown)and jE(b)==6
end
end
do
local a,d4=Sim.coldEnv[5642]()
zOo[35]=function(c,bq)local t=d4.at(c,bq)local k=(t and d4.get(t)//5 or 0)-(a.Bio and a.Bio.penalty(a.st.hero,c)or 0)
if a.Memory and a.Memory.atPlot then k=k+a.Memory.atPlot(c,bq)end
return k
end
end
do
local E,Er,M,a,aN,d,fi,j1,kE=Sim.coldEnv[5664]()
zOo[37]=function(Q)local k=0
for z in pairs(j1())do
if z>=18 and aN(z)>0 then local w=kE:get(z)[Q];k=k+(w==true and 1 or w or 0)end
end
return M(k,30)end
zOo[38]=function(b,c,j,h)local F=Er(b,c,j,h)
if b.tried[E.vacancyKey(c,h)]and a.rnd(100)<=fi.bonus('job')*3 then
b.tried[E.vacancyKey(c,h)]=nil
F=F..' '..d(-4291)end
return F
end
end
do
zOo[41]=function(b,c)return b.settled==c.id and(b.adjust or 0)>0 and((b.adjust+9)//10)or 0
end
end
do
local I,a=Sim.coldEnv[5696]()
zOo[42]=function(c,bq)local k=0
for B,f in ipairs(a.st.hero.pp)do
if f.town==c.id and f.work==bq and not f.kin then
local x=I.feel(f)if x.rs>=30 and x.rs>x.gr then k=k-25 elseif x.gr>=30 or x.tr>=50 then k=k+15 end
end
end
return k
end
end
do
local AU,a,jg,xy=Sim.coldEnv[5658]()
zOo[45]=function(cN,g)if jg[cN]then return AU(cN)end
local h=cN:find('%u')and xy:get(cN)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cN,g)or 0
end
end
do
local B9,Ca,G,GV,HI,J,P,a,ac,at,bj,c4,d,kp,ml,nx,ok,qn,vd,y=Sim.coldEnv[5682]()
zOo[46]=function(k)local b_=bj.capital({nat=k});return b_ and bj.people(b_)or 0 end
zOo[47]=function(k)local al
for B,c in ipairs(a.st.towns)do
if kp(c)==k and not c.cap and y.pop(c)>=400 and not y.rail(c)and not(a.Towns.gone and a.Towns.gone(c))and(not al or y.pop(c)>y.pop(al))then al=c end
end
if not al then return end
local b_=bj.capital(al)local af=b_ and J.route(al.id,b_.id,'foot')if not af then return end
local b6=0
for B,hM in ipairs(af.legs)do if hM[4]~=1 then b6=b6+hM[3]end end
return al,af,b6
end
zOo[48]=function(k,u)if u[1]=='rail'then
local c,B,b6=HI(k)if not c then return end
return P(50000,b6*2500)*100,20+b6//2,c
end
if u[1]=='univ'then local b_=bj.capital({nat=k});if not b_ or y.count(b_,'university')>0 then return end end
return P(150000,ok(k)*u[3])*100,u[4]end
zOo[49]=function(k,n)
local m=a.year()for B,u in ipairs(nx)do
if m>=u[2]and(u[1]=='rail'or not n.d[u[1]])then
local ap,ea,c=GV(k,u)if ap then return u,ap,ea,c end
end
end
end
zOo[50]=function(c,u)if c.big and c.big[u[1]]then return d(-12583)end
if a.year()<u[2]then return a.F(d(-12584),u[2])end
if y.scan(c).res<u[7]then return a.F(d(-12585),u[7])end
if u[8]=='rail'and not y.rail(c)then return d(-12586)end
end
zOo[51]=function()local q=a.st
local c=a.Hero.town()local k=kp(c)local n=ac(k)local bx,b_=bj.stateAcc(c)local X=q.civ and q.civ.of
local rW=X and X.c==c.id and q.hero.town==c.id
local e={{'h',d(-12587)}}e[#e+1]={'t',d(-12588)}e[#e+1]={'r',d(-970),J.natName(k)}
e[#e+1]={'r',d(-8155),n.r..'%'}e[#e+1]={'r',d(-12589),bj.tax(c)..'%'}if b_ then
e[#e+1]={'r',d(-12590),b_.state>=0 and at(b_.state)or d(-12591)..at(-b_.state)}
if n.li then e[#e+1]={'s',a.F(d(-12592),at(n.li*100),at(n.lo*100))}end
e[#e+1]={'s',d(-12593)}end
e[#e+1]={'h',d(-12594)}if n.c then
local r=c4:get('n_'..n.c[1])local Z=q.towns[n.c[4]]e[#e+1]={'note',a.F(d(-12595),G(r[1])..(n.c[1]=='rail'and Z and' — '..y.name(Z)or''),n.c[2],at(n.c[3]))}
end
for B,u in ipairs(nx)do
if n.d[u[1]]then
local p=n.q and n.q[u[1]]or 10
e[#e+1]={'s',a.F(d(-12596),G(c4:get('n_'..u[1])[1]),n.d[u[1]],p,p<4 and d(-12597)or'')}
end
end
local u,ap,B,Z=vd(k,n)if u and not n.c then
local r=c4:get('n_'..u[1])e[#e+1]={'s',a.F(d(-12598),G(r[1]),a.F(G(r[2]),Z and y.name(Z)or''),at(ap))}
end
e[#e+1]={'h',a.F(d(-12599),y.name(c))}e[#e+1]={'r',d(-12600),at(c.gov)}if c.bw then
e[#e+1]={'note',a.F(d(-12595),G(c4:get('t_'..c.bw[1])[1]),c.bw[2],at(c.bw[3]))}
end
for B,u in ipairs(ml)do
local r=c4:get('t_'..u[1])local aR=Ca(c,u)if not(aR and a.year()<u[2])then
local ap,ea=qn(c,u)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aR then
local p=c.big and c.big[u[1]]and(c.bq and c.bq[u[1]]or 10)e[#e+1]={'s',a.cap(aR)..(p and a.F(d(-12601),c.big[u[1]],p,at(qn(c,u)//1500))..(p<4 and d(-12602)or'')or'.')}
else
e[#e+1]={'r',d(-12603),a.F(d(-12604),at(ap),ea)}if rW then
local eg=c.bw and d(-12605)or c.gov<ap and d(-12606)or nil
e[#e+1]={'b',d(-12607),function()B9(c,u)a.note(a.F(d(-12608),G(r[1])))end,nil,eg}end
end
end
end
if not rW then e[#e+1]={'s',d(-12609)}end
return e
end
end
do
local a,av,cj,d7,eh,s,zZz=Sim.coldEnv[5647]()
zOo[52]=function(h,m,r,j,k,ev,fb,hp)
if k<2 then return end
local Z=h+(r-1)*(a.clamp(j,1,k)-1)//(k-1)if Z>h then cj(h,m+12,Z-h,5)end
zZz.t0:rect(h,m+12,r,5)local km=k>21 and 21 or k
for g=1,km do local c=h+(r-1)*(g-1)//(km-1);zZz.t0:line(c,m+19,c,m+24)end
cj(Z-9,m,19,29);s.paper(Z-7,m+2,15,25)
for g=-3,3,3 do zZz.t0:line(Z+g,m+7,Z+g,m+21)end
av(h-4,m+30,ev,16);av(h+r+4-eh(fb,16),m+30,fb,16)local a2=math.max(0,h-14)d7(a2,m-8,math.min(479,h+r+14)-a2,52,function(cu)hp(a.clamp(((cu-h)*(k-1)+(r-1)//2)//(r-1)+1,1,k))end)end
end
do
local C_,Iq,U,W,a,a7,cs,d,dq,gf,jG,lv,ns,s,s4,zZz=Sim.coldEnv[5654]()
zOo[53]=function(h,m,r,b)zZz.t0:rect(h,m,r,b);zZz.t0:rect(h+3,m+3,r-6,b-6)
local H,gE=a.W.sizeOf(U.size),U.nations
local g=({0.55,0.75,0.95})[U.size]local bl,bA=h+r//2,m+b//2-6
local hn,ov=(r//2-14)*g,(b//2-18)*g
local function gl(i,HH)local k=math.floor(i)%20
local n=(s4[k+1]+(s4[(k+1)%20+1]-s4[k+1])*(i-math.floor(i)))/100*HH
local c=i*math.pi/10
return math.floor(bl+hn*n*math.cos(c)+0.5),math.floor(bA+ov*n*math.sin(c)+0.5)end
for u=1,3 do
local ao={}for i=0,20 do local ay,w=gl(i,1+(u-1)*4/hn);ao[#ao+1],ao[#ao+2]=ay,w end
if u==1 then zZz.t0:polyline(ao)else for i=u,19,2 do zZz.t0:line(ao[i*2-1],ao[i*2],ao[i*2+1],ao[i*2+2])end end
end
if gE>1 then
for C=1,gE do
local i=(C-0.5)*20/gE
for p=1,9,2 do
local aT,bd=gl(i,0.1+p*0.09);local I3,I9=gl(i,0.1+(p+1)*0.09)zZz.t0:line(aT,bd,I3,I9)end
end
end
for c=1,H[3]do
local o=(c-1)%gE
local x=((c-1)//gE*0.618+0.21)%1
local ay,w=gl((o-0.5+0.15+x*0.7)*20/gE,0.3+0.55*((c*0.414+0.1)%1))
if c<=gE then s.fill(ay-3,w-3,7,7);s.paper(ay-1,w-1,3,3)else s.fill(ay-1,w-1,3,3)end
end
local b6=H[1]*a.W.KM
local kO=math.floor(50*hn*2/b6+0.5)s.fill(h+10,m+b-14,kO,3);zZz.t0:line(h+10,m+b-18,h+10,m+b-11);zZz.t0:line(h+10+kO,m+b-18,h+10+kO,m+b-11)s.text(h+16+kO,m+b-24,d(-1042),14)
end
zOo[54]=function()return a7(function()U.year=W(U.year,lv,ns)dq(d(-1043))Iq(8,68,184,124)local hH;for B,u in ipairs(C_)do if U.year<u[1]then hH=a.T(u[2]);break end end
for g,aE in ipairs(s.wrap(hH,18,264))do if g<=3 then s.text(204,74+(g-1)*24,aE,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,s.pick(268,16,a.F(d(-1044),H[3],H[1]*a.W.KM,H[2]*a.W.KM),a.F(d(-1045),H[3],H[1]*a.W.KM,H[2]*a.W.KM)),16)
s.text(204,172,({d(-1046),d(-1047),d(-1048)})[U.size],16)s.text(14,206,d(-1049),19);s.bold(168,205,tostring(U.year),20)
jG(92,236,296,U.year-lv+1,ns-lv+1,tostring(lv),tostring(ns),function(g)U.year=lv+g-1 end)cs(8,226,60,50,'-1',function()U.year=math.max(lv,U.year-1)end)cs(412,226,60,50,'+1',function()U.year=math.min(ns,U.year+1)end)s.text(14,300,d(-1050),19);s.bold(168,299,tostring(U.nations),20)
jG(26,330,428,U.nations,6,'1','6',function(g)U.nations=g end)s.text(14,388,d(-1051),16)gf(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1052),19);s.bold(168,428,U.code==''and d(-1053)or U.code,20)
s.text(22,454,d(-1054),16)s.chevron(452,451)local tv={d(-1055),d(-1056),d(-1057)}s.text(14,500,d(-1058),19);s.bold(168,499,tv[U.size],20)
jG(26,530,428,U.size,3,tv[1],tv[3],function(g)U.size=g end)cs(8,722,148,66,d(-772),function()s.back()end)local u0={d(-1059),d(-1060),d(-1061)}local mM=U.level or 2
s.bold(14,590,d(-1062),19)
for j=1,3 do
s.btn(8+(j-1)*156,618,150,48,u0[j],function()U.level=j end,false,mM==j)end
s.text(14,679,mM==1 and d(-1063)or mM==3 and d(-1064)
or d(-1065),16)cs(164,722,308,66,d(-1066),s.link('origin'),true)end)end
end
do
local BN,DB,GB,GC,GD,GE,GF,Gl,J,a,bg,lw,mj,sz,zZz=Sim.coldEnv[5635]()
zOo[55]=function(k)k=mj[k]and k or 3
J.w,J.h,J.TOWNS,J.n=mj[k][1],mj[k][2],mj[k][3],k
return k
end
zOo[56]=function(cn,db,pS)local q={v=a.FORMAT,sz=J.n or 3,seed=cn,y0=db,day=0,min=0,rng=cn%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
a.st,J.own,J.graph,J.riv,J.nets,zZz.dd1=q,nil,nil,nil,nil,nil
local co,z,ib,bF,bB=0,0,{},0,{}return function()if co==0 then
local kf,a3,u5=GB(q)GE(q,kf)kf=nil
a.collect()local Z=sz(q,a3,u5)local dy={}for j=1,#q.land do dy[j]=q.land:sub(j,j)end
for k,dC in ipairs(Z)do
q.towns[k]={id=k,n=(bg(cn,3)+k-1)%#lw+1,rank=DB[k]or 1,cells={dC},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for g=1,36 do q.towns[k].plots[g]=0 end
for v=1,6 do local C=J.side(dC,v);if C and dy[C]=='p'and bg(cn,9,C)%3>0 then dy[C]='a'end end
end
q.land=table.concat(dy)co=1
elseif co==1 then
for B=1,4 do
z=z+1
local c=q.towns[z]if not c then z=0;GC(q,bB,a.clamp(pS or 3,1,6));GF(q,bB);bB=nil;co=2;break end
local ap=BN(q,c.cells[1])bB[z]={}for k,p in ipairs(q.towns)do bB[z][k]=ap[p.cells[1]]or 100000 end
end
elseif co==2 then
for B=1,8 do
bF=bF+1
if q.roads[bF]then Gl(q,q.roads[bF],ib)else GD(q);ib=nil;co=3;break end
end
else
z=z+1
if z>#q.towns then return 0 end
a.Town.found(q.towns[z])if z==#q.towns then
for B,c in ipairs(q.towns)do a.Town.week(c,true)end
q.book={}return 0
end
end
return co<3 and#q.towns+2 or#q.towns-z
end
end
end
do
local J,a,ag,bg,g7,i8,iX,jj,lx,sv,y=Sim.coldEnv[5636]()
zOo[57]=function(c,j)local g,f=y.at(c,j)if not g then return y.land(c)end
local bk=jj(f)if bk==0 then return y.land(c)*4//5 end
local w=ag.cost(g)*(30+bk*7)//100
if i8(f)==lx then w=w*3//5 end
return w+y.land(c)end
zOo[58]=function(c,j)return ag.cost((y.at(c,j)))//25 end
zOo[59]=function(c,j)local g,f=y.at(c,j)if not g or i8(f)~=g7 or jj(f)<3 then return 0 end
local gi=a.px(ag.cost(g))//500
if g.cap>0 then return gi*iX(f)//g.cap end
local B,u,C=y.labour(c)return C>0 and gi*u//C or 0
end
zOo[60]=function(c,Q,ae)local b=a.st.hero
for j=#c.plots,1,-1 do
local f=c.plots[j]if f&63==Q and i8(f)==g7 and y.ownerOf(f)~=2 and(not ae or iX(f)==0)and not(b and b.town==c.id and b.home and b.home.plot==j)then return j end
end
end
zOo[61]=function(c)local q=a.st
local b=q.hero
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]if g and i8(f)==g7 then
local bk,aN=jj(f),y.ownerOf(f)local n=bg(q.seed,a.year(),c.id*1000+j,31)%100
local ck=aN==2 or b and(b.home and b.home.town==c.id and b.home.plot==j or b.job and b.job.town==c.id and b.job.plot==j)local cA=g.pub and a.Civic and a.Civic.keep and a.Civic.keep(c,g)local ws=cA and a.clamp(60-cA*30//100,15,60)or 30
if y.wear then ws=ws*y.wear(c,j)//100 end
if n<ws and bk>1 then bk=bk-1
elseif n<6 and bk==1 and not ck and(y.scan(c).n[f&63]or 0)>1 then y.close(c,j,'worn');bk=nil end
if bk and aN~=2 and bk<=6 and not(cA and cA<100)then
local aA=g.pub and'gov'or g.cap>0 and'folk'or'biz'local bL=y.fix(c,j)
if c[aA]>=bL*6 then a.pay({c.id,aA},'world',bL*2,'repair');bk=bk+2 end
end
if bk and bk~=jj(c.plots[j])then c.plots[j]=sv(c.plots[j],bk);y.touch(c)end
end
end
local n=bg(q.seed,a.year(),c.id,11)%100
local o=y.scan(c)local bK=o.res
if n<12 then
local z=(bK>=3000 and a.year()>=1925)and'plant'or(bK>=900 or bK>=400 and y.rail(c))and'factory'or bK>=100 and'workshop'or'farm'if z=='farm'and J.around(c,'p')==0 then return end
local lG=y.build(c,ag.by[z])if not lG and z~='farm'and z~='workshop'then
local cX=ag.by[z=='plant'and'factory'or'workshop']for j=#c.plots,1,-1 do
local f=c.plots[j]if not lG and f&63==cX and i8(f)==g7 and y.ownerOf(f)==0 and not(a.st.hero and a.st.hero.job and a.st.hero.job.town==c.id and a.st.hero.job.plot==j)then
c.plots[j]=sv(f-cX+ag.by[z],10);y.touch(c);lG=true
end
end
end
if lG then
a.pay({c.id,'biz'},'world',y.cost(c,ag.list[ag.by[z]]),'build')a.news({'020','020'},c.id,y.pair(c),ag.list[ag.by[z]].name)end
elseif n<18 then
local O={}for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]local Fw=(g and g.tags or''):find('food',1,true)and#y.find(c,'food')<2
if g and g.cat=='prod'and i8(f)==g7 and y.ownerOf(f)~=2 and not Fw then O[#O+1]=j end
end
if#O>1 then
local j=O[bg(q.seed,a.year(),c.id,12)%#O+1]local g=y.at(c,j)a.news({'021','021'},c.id,y.pair(c),g.name)y.close(c,j,'bust')end
end
end
end
Sim.ov=zOo error('',0)
