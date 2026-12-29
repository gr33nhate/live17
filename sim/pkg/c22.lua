local zOo={}
do
local E,G,a,aC,ah,at,bi,cR,cU,cm,d,hC,jc,q,s=Sim.coldEnv[5682]()
zOo[1]=function(k,...)return s.tabs({...},cm[k],function(j)cU(1,k*10+j)()end)end
zOo[2]=function()local l,c,v=q(),E.town(),a.st.day
local cG,A=a.Story.sums,l.ms
if A then cm[2]=2 end
local e,gx,tM={{'h',d(-12508)},jc(2,d(-12509),d(-12510))},a.Towns.gone(c),v<(l.ban or 0)
if cm[2]==1 then
e[3]={'s',d(-12511)..at(l.nb)..(tM and d(-12512)..l.ban-v..d(-1558)or'')}if gx then return e end
if not tM then
e[4]={'g',{cG(d(-12513)),cU(10,5)},{cG(d(-12514)),cU(10,20)}}
e[5]={'s',d(-12515)}end
e[#e+1]=aC(cG(d(-12516)),11)
if not tM then e[#e+1]=aC(d(-12517),12)end
else
e[3]={'t',G(hC:get(10)[l.rk+1])..(l.rk>0 and d(-12518)..l.en or'')}if A then
local n=bi(a.st.seed,A.p,77)
local f={f=n%3==0,n=n//3%12+1,s=n//36%16+1,age=30+n//576%30}e[4]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,f);s.bold(h+96,m+30,a.People.name(f),20)end}e[5]={'t',ah(d(-12519),a.People.name(f),at(A.r))}
if A.k==2 then
e[6]={'t',d(-12520)}cR(e,14)else
cR(e,13)end
elseif not gx then
local bp=7-v+(l.lm or-99)e[4]=bp>0 and{'s',ah(d(-12521),bp)}or aC(d(-12522),15)
if l.rk==0 then
e[5]=aC(d(-12523),19,2)else
local bX,vq,g=({2,5,9})[l.rk],0,a.W.natOf(c)for B,h in ipairs(a.st.towns)do if a.W.natOf(h)==g and not a.Towns.gone(h)and a.Town.pop(h)>=800 then vq=vq+1 end end
e[5]=aC(d(-12524),18,nil,nil,not bX and d(-12525)
or l.en<bX and ah(d(-12526),bX,l.en)or l.rk==3 and vq<2 and d(-12527)or nil)end
end
end
return e
end
end
do
local E,N,S,a,ah,d,dT,eR,gR,gk,j0,rU,rj,sY,y=Sim.coldEnv[5663]()
zOo[3]=function(j)local b,x=S(),ah()local g=x.kids[j]if not g then return{{'h',d(-986)}}end
local i=eR(g)local B,fI=rj(b,x,gk())local ab=gR(g)local function qe(l)return function()local c=b.home and a.st.towns[b.home.town]or E.town()
local ap=l==2 and j0.priv or l==3 and j0.board or 0
local an=(i<7 and d(-3989))or(i>17 and d(-3990))or(l<3 and not y.has(c,'study1')and d(-3991))
if an then a.note(ab..': '..an);return end
if ap>0 and b.cash<ap*4 then a.note(dT(ap*4));return end
g.sch,g.edu=l>1 and l or nil,N(g.edu or 1,2)a.note(ab..': '..(l==3 and d(-3992)
or l==2 and d(-3993)or d(-3994)))end
end
local e={{'h',d(-3995)..ab},{'s',d(-3996)..sY(fI)},
{'gap',6},{'t',d(-3997)},{'b',d(-3998),qe(1),d(-3999)},{'b',d(-4000),qe(2),sY(j0.priv)},{'b',d(-4001),qe(3),sY(j0.board)},{'s',a.F(d(-4002),i<7 and d(-4003)or rU(g))..' '..d(-4004)},
{'gap',6},{'t',d(-4005)},{'b',g.tut and d(-4006)or d(-4007),function()if not g.tut and(i<6 or i>18)then a.note(ab..': '..d(-4008));return end
if not g.tut and b.cash<j0.tut*2 then a.note(dT(j0.tut*2));return end
g.tut=not g.tut or nil
a.note(ab..': '..(g.tut and d(-4009)or d(-4010)))
end,sY(j0.tut)}}return e
end
end
do
local Cz,E,U,a,d,s,y=Sim.coldEnv[5670]()
zOo[4]=function()local c=E.town()local e={{'h',a.F(d(-7192),y.name(c))}}for v=1,#c.cells do
local A=Cz(c,v)e[#e+1]={'b',U.ward(c,v),function()s.openWard(v)end,d(-7193),keep=6}
e[#e+1]={'bar',d(-7194),A.wealth*10,A.wealth}e[#e+1]={'bar',d(-7195),A.cond*10,A.cond}e[#e+1]={'bar',d(-7196),A.safe*10,A.safe}e[#e+1]={'bar',d(-7197),A.clean*10,A.clean}e[#e+1]={'bar',d(-7198),A.prestige*10,A.prestige}
e[#e+1]={'r',d(-7199),tostring(A.services)}e[#e+1]={'gap',8}end
e[#e+1]={'s',d(-7200)}
e[#e+1]={'b',d(-7201),function()s.home('place')end}return e
end
end
do
local bn,d,hT,s=Sim.coldEnv[5675]()
zOo[5]=function()if bn()then return{{'img',0,hT}}end
return{{'h',d(-8543)},{'b',d(-1070),function()s.home('place')end}}
end
end
do
local AN,Dd,E,G,G8,H9,I,N,V,a,ag,ah,ak,at,bQ,d,fT,fa,jJ,jc,jo,kE,ol,r5,s,tu,tz,vo,wH,y,zT,zq,zZz=Sim.coldEnv[5667]()
zOo[6]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bQ()local T,ae=b.job,b.home
local x=a.Funds.forecast()local e={{'h',d(-5779)},{'b',d(-5819),s.link('budget'),a.Funds.signed(x.net)},
{'s',a.F(d(-5820),at(x.pay),at(x.rent),at(x.food))},{'s',a.F(d(-5821),x.shifts)}}
if x.living>0 then e[#e+1]={'b',d(-5822),s.link('living'),at(x.living)}end
if x.short then e[#e+1]={'s',d(-5823)}end
if T then
e[#e+1]={'img',50,ol}
e[#e+1]={'s',r.tempo==1 and d(-5824)or r.tempo==3 and d(-5825)or d(-5826)}local iP=ae and ae.town==c.id and 100 or a.winter()and 40 or 60
local ap=E.tire(45,T.tier==1)+(r.tempo==3 and 8 or 0)e[#e+1]={'s',a.F(d(-5827),ap,iP)}else e[#e+1]={'g',{d(-5828),s.link('work')},{d(-5671),s.link('gigs')}}end
a.Plan.rows(e)if r.rem>0 then e[#e+1]={'b',d(-5829)..r.rem,function()ak.live(r.rem,true)end}end
e[#e+1]={'g',{d(-5830),function()ak.live(7)end},{d(-5831),function()ak.live(28)end}}
if r.report then e[#e+1]={'b',d(-5832),s.link('week_report')}end
return e
end
zOo[8]=function()local b,r=a.st.hero,bQ()local n=r.report
local e={{'h',n and ah(d(-5833),n.n)or d(-5834)}}if n then
if n.stop and n.stop~=''then e[#e+1]={'note',n.ru==a.ru and n.stop or d(-5835)}end
e[#e+1]={'b',d(-5836),s.link('budget'),a.Funds.signed(n.diff)}e[#e+1]={'s',a.F(d(-5837),n.done,at(n.paid),n.tasks)}
if n.inflow or n.outflow then e[#e+1]={'s',ah(d(-5838),at(n.inflow or 0),at(n.outflow or 0))}end
if n.visits or n.minor then e[#e+1]={'s',ah(d(-5839),n.visits or 0,n.minor or 0)}end
if n.press then e[#e+1]={'s',d(-301)..' '..(n.stress or 0)..' → '..n.press}end
if n.skill>n.sk then e[#e+1]={'s',d(-2817)..(n.skill-n.sk)}end
local function bX(aY,bD,b4)e[#e+1]={'bar',aY..(bD~=b4 and(bD>b4 and' +'or' ')..bD-b4 or''),bD}end
bX(d(-457),n.after[1],n.hl);bX(d(-4589),n.after[2],n.en)bX(d(-4591),n.after[3],n.fd);bX(d(-5840),n.after[4],n.md)if b.ill then
e[#e+1]={'t',d(-5841)}
e[#e+1]={'b',d(-4765),s.link('clinic')}elseif not E.works(b)then e[#e+1]={'b',d(-932),s.link('work')}elseif b.food<35 then e[#e+1]={'b',d(-455),function()s.go('cat','food')end}end
if r.rem>0 then e[#e+1]={'b',d(-5842)..r.rem,function()ak.live(r.rem,true)end}end
end
e[#e+1]={'b',d(-5843),function()s.back()end}return e
end
zOo[20]=function(w)if type(w)=='string'then return d(w,w)end return G(w)end
zOo[21]=function(c,bt,bU)local n,g=jJ(c,bt)if not g then return 100 end
local k=100+(Dd[g.id]or 0)+(n and n[2]==3 and 5 or 0)local L=n and n[5+bU]return k+(L and n.rate and n.rate[bU*10+bt%#L+1]or 0)
end
zOo[22]=function(c,bt,bU)local g=y.at(c,bt)return I.postName(g and g.id,bt,bU,a.year())end
zOo[23]=function(z,bt,bU,dd)local n=z and tu:get(z)local L=n and n[5+bU]if not L then return a.cap(G(ag.tier[bU].name))end
if n.was and bU==2 and dd<1912 then return tz(n.was)end
return tz(L[bt%#L+1])end
zOo[24]=function(n)return n and a.Body.craftName(n[1])or d(-989)end
zOo[25]=function(bU,c,bt)local an=vo(bU,c,bt)
local n=c and bt and jJ(c,bt)local h=n and n[5]if not an and bU==2 and(h=='lorry'or h=='bus'or h=='train')then
an=a.BodyParts.able(a.st.hero,h=='train'and'see'or'drive')if an then return an end
end
if an or bU<3 then return an end
local bX=bU==4 and 208 or 40
local Bv=a.st.hero.shifts//6+N(0,E.age()-22)*26
if Bv<bX then return ah(d(-5647),bX-Bv)end
end
zOo[26]=function(b,c,j,h)if b.mayor then return d(-5648)end
if b.jail then return d(-5649)end
local g=y.at(c,h.plot)if g and b.traits and b.traits.record and(g.id=='court'or g.id=='bank'or g.id=='police'or g.id=='townhall')and a.st.day-(b.freed or b.day0)<1008 then
return d(-5650)
end
return r5(b,c,j,h)end
zOo[27]=function(z,j,h,aY,fv)
local i=V.by[z]return{'b',aY or G(i.name),function()V.run(i,j,h);jo()end,fv,(V.can(i,j,h))}end
zOo[28]=function()return s.tabs({d(-5757),d(-5758),d(-5759),d(-5760)},zZz.cm0,function(j)zZz.cm0=j end)end
zOo[29]=function(e,c,gb)local q=a.st
local P=E.leads(c,gb)for B,u in ipairs(P)do
local p,am=q.towns[u.id],u.best
e[#e+1]={'s',y.name(p)..d(-5761)..a.span(u.mins)..' · '..G(y.at(p,am.plot).name)..d(-5762)..u.n}
e[#e+1]={'b',I.title(p,am.plot,am.tier),function()s.go('trip',u.id)end,at(kE(a.st.hero,{town=p.id,plot=am.plot,tier=am.tier}))..d(-825)}end
if#P==0 then e[#e+1]={'t',d(-5763)}end
return e
end
zOo[30]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bQ()local e={{'h',d(-932)},jc()}if zZz.cm0==4 then
e[3]={'t',d(-5764)}if b.paper~=q.day//7 then
e[4]={'s',d(-5765)}e[5]=V.by.paper and fa('paper')or{'b',d(-5766),s.link('press')}return e
end
return zT(e,c,15)end
local T=b.job
if T then
local iU=q.towns[T.town]
local n,g=jJ(iU,T.plot)local d4=AN(b,T.tier)e[#e+1]={'t',I.title(iU,T.plot,T.tier)..' · '..(T.tier==4 and d(-5767)or T.tier==3 and d(-5768)or T.tier==2 and d(-5769)or d(-5770))}
e[#e+1]={'s',G(g.name)..(iU~=c and', '..y.name(iU)or'')..' · '..at(kE(b,T))..d(-825)..(d4>0 and' (+'..d4..'%)'or'')}e[#e+1]={'s',fT(n)..': '..b.skill..'/100 · '..ah(d(-5771),T.wn or 0,at(T.due),T.miss)}
e[#e+1]=fa('shift')e[#e+1]={'g',{d(-5772),s.link('career')},{d(-5773),s.link('team')}}e[#e+1]={'b',d(-5774),s.link('trade_skill')}if r.run or I.mode()then e[#e+1]={'b',r.run and d(-5775)or I.mode()=='call'and d(-5776)or d(-5742),s.link('run')}end
if n and iU==c then e[#e+1]={'b',(q.day-r.hl>=7 or r.hc)and d(-5628)or d(-5777),I.hard,nil,zq()}end
local cY=E.nextTier(g,T.tier)if cY and iU==c then e[#e+1]=fa('raise',nil,nil,d(-5778)..I.title(iU,T.plot,cY),at(kE(b,{town=iU.id,plot=T.plot,tier=cY,plus=T.plus}))..d(-825))end
if r.trip then e[#e+1]={'b',d(-5700),s.link('mission')}end
e[#e+1]={'g',{d(-5779),s.link('week_plan')},{d(-5780),function()s.ask(d(-5781),d(-5782),d(-5783),function()return(select(2,V.run(V.by.quit)))end)end}}
elseif q.civ and q.civ.of and q.towns[q.civ.of.c]then
local Y=q.civ.of
e[#e+1]={'t',E.post(b)..d(-5784)}e[#e+1]={'s',ah(d(-5785),at(a.Civic.salary(q.towns[Y.c])),Y.left)}
e[#e+1]={'b',d(-5786),s.link('office')}return e
else
e[#e+1]={'t',ah(d(-5787),G(ag.edu[b.edu+1]),b.skill)}end
e[#e+1]={'gap',6}local qt,i9=E.vacancies(c),0
for B,w in ipairs(qt)do
local n,g=jJ(c,w.plot)local f_=w.tier>=3 and 1 or n and n[2]or 2
if(g.cat=='civic'and g.pub and 3 or(w.tier>=3 or f_==1)and 2 or 1)==zZz.cm0 then
i9=i9+1
e[#e+1]={'s',G(g.name)..' · '..(f_==3 and d(-5788)or f_==2 and d(-5789)or d(-5790))
..d(-5791)..G(ag.edu[ag.tier[w.tier].edu+1])..' · '..fT(n)}e[#e+1]=fa('apply',nil,w,I.title(c,w.plot,w.tier),at(kE(b,{town=c.id,plot=w.plot,tier=w.tier}))..d(-825))end
end
if i9<=1 then
e[#e+1]={'t',i9==0 and d(-5792)
or d(-5793)}zT(e,c,2)end
e[#e+1]={'b',d(-5794),s.link('gigs')}return e
end
zOo[39]=function()if a.st.hero.dead then a.forget();s.home('dead');return true end end
zOo[40]=function(b,c,j,h)local l=G8(b,c,j,h)local T=b.job
if T and T.since==a.st.day and T.plot==h.plot and T.tier==h.tier and T.due==0 then
return ah(d(-5651),I.title(c,h.plot,h.tier),G(y.at(c,h.plot).name),at(kE(b,T)))
elseif b.tried[E.vacancyKey(c,h)]then
local wa=not b.hasRec and d(-5652)or b.shifts<72 and d(-5653)or d(-5654)if(b.dress or 0)<=50 then wa=wa..d(-5655)end
return l..' '..wa..'.'end
return l
end
zOo[43]=function(t,h,m,r)local n=zZz.cS1
local l,bo,bC=n.s,h+r//2,m+78
local function Z(j,sl)return bo+wH[j%16+1]*sl//64,bC+wH[(j+12)%16+1]*sl//64 end
local function eD(sl)local f={}
for j=0,16 do f[#f+1],f[#f+2]=Z(j,sl)end
t:polyline(f)end
if n.t then s.mid(h,r,m,n.t,17)end
if l==0 then
for u=-1,1,2 do
local i,j,D=bo+u*40,bo+u*9,bo+u*78
for g=0,4 do t:line(i-24,bC-40+g*18+u*3,i+24,bC-40+g*18+u*3)end
t:polyline({D,bC-60+u*4,j+u*4,bC-60-u*4,j-4,bC-40,j+5,bC-22,j-5,bC-4,j+6,bC+14,j-4,bC+32,j+3,bC+54,D,bC+58+u*4,D,bC-60+u*4})
end
else
for p=0,4 do t:polyline({bo-19,bC-8+p,bo-6,bC+8+p,bo+22,bC-22+p})end
eD(33);eD(37)if l==3 then eD(42)end
for j=0,15 do
if j~=4 and j~=12 then
if l>=2 then
local ce,cf=Z(j,52)local bb,a_=Z(j+(j>4 and j<12 and 1 or-1),60)local bY,b5=(a_-cf)//4,(ce-bb)//4
t:polyline({ce,cf,(ce+bb)//2+bY,(cf+a_)//2+b5,bb,a_,(ce+bb)//2-bY,(cf+a_)//2-b5,ce,cf})
end
if l==3 and(j>6 and j<15 or j<2)then local ce,cf=Z(j,68);local bb,a_=Z(j,76);t:line(ce,cf,bb,a_)end
end
end
for u=-1,1,2 do t:polyline({bo+u*4,bC+36,bo+u*22,bC+32,bo+u*34,bC+70,bo+u*23,bC+64,bo+u*17,bC+74,bo+u*4,bC+36})end
end
s.mid(h,r,m+160,n.k=='run'and''or l==0 and d(-5753)or l==1 and d(-5754)or l==2 and d(-5755)or d(-5756),26,true)
end
zOo[44]=function()local n=zZz.cS1
local e={}if n then e[1]={'img',196,H9};e[2]={'t',n.g}else e[1]={'h',d(-932)}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-1070),function()zZz.cS1=nil;s.back()end}return e
end
end
do
local aa,ab,d,s=Sim.coldEnv[5699]()
zOo[7]=function(e)e[#e+1]={'g',{d(-13287)..' · '..ab(aa.get().mode),s.link('schedule')},
{d(-13288),s.link('stops')}}end
end
do
local DN,DO,E,J,a,ag,d,le,y=Sim.coldEnv[5638]()
zOo[9]=function(c,gb)local q,df,P=a.st,J.reach(c.id),{}for z,p in ipairs(q.towns)do
if z~=c.id and df[z]then
local qt=E.vacancies(p)if#qt>0 then P[#P+1]={id=z,n=#qt,mins=df[z],vac=qt}end
end
end
table.sort(P,function(i,o)if i.n~=o.n then return i.n>o.n end return i.id<o.id end)for k=#P,gb+1,-1 do P[k]=nil end
for B,u in ipairs(P)do
for B,w in ipairs(u.vac)do if not E.unfit(w.tier,q.towns[u.id],w.plot)and(not u.best or w.tier>u.best.tier)then u.best=w end end
u.best,u.vac=u.best or u.vac[1],nil
end
return P
end
zOo[10]=function(c,w)return c.id*10000+w.plot*10+w.tier end
zOo[11]=function(bU,c,bt)local b,p=a.st.hero,ag.tier[bU]if b.edu<p.edu then
local T=b.job
local aK=c and T and T.town==c.id and T.plot==bt
if not(aK and p.edu==b.edu+1 and a.st.day-T.since>=DN and b.skill>=DO)then
return a.F(aK and p.edu==b.edu+1 and d(-151)
or d(-152),a.T(ag.edu[p.edu+1]))end
end
if b.skill<p.skill then return a.F(d(-153),p.skill,b.skill)end
end
zOo[12]=function(c,cO)local bk=a.Towns
if not(bk and bk.ntax)then return 0,0 end
local gd=bk.stateAcc(c)return cO*bk.tax(c)//100,gd and cO*bk.ntax(c)//100 or 0,gd
end
zOo[34]=function()local b=a.st.hero
local cH=b.traits
if not cH or b.shifts>=156 then return 0 end
return((cH.scar and(b.dress or 0)<=50)and 15 or 0)+(cH.record and 15 or 0)+((a.BodyParts and a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))and 10 or 0)
end
zOo[65]=function(g,bU)for o in g.tiers:gmatch('%d')do if tonumber(o)>bU then return tonumber(o)end end
end
zOo[66]=function(c,j,bU)local b=a.st.hero
b.job={town=c.id,plot=j,tier=bU,since=a.st.day,due=0,miss=0,asked=0}if a.Bio then a.Bio.post(b)end
end
zOo[67]=function(c,g)return{c.id,g and g.pub and'gov'or'biz'}end
zOo[68]=function(b)local C=b.job
if not C then return end
local c=a.st.towns[C.town]local g=y.at(c,C.plot)return le(c,g),g,c
end
zOo[69]=function()local b=a.st.hero
local c6,g,c=E.employer(b)
if c6 then return c6,E.pay(c,b.job.tier,b.job.plot),c,g end
end
zOo[70]=function(c,bt,cO)a.pay(le(c,y.at(c,bt)),'hero',cO,'wages')local o,k,gd=E.tax(c,cO)a.pay('hero',{c.id,'gov'},o,'tax')if gd then a.pay('hero',gd,k,'state')end
return cO-o-k,o+k
end
zOo[71]=function(T)if not T or T.due<=0 then return end
local eq,jP=E.wage(a.st.towns[T.town],T.plot,T.due)T.due=0
return eq,jP
end
zOo[72]=function(b)b=b or a.st.hero
if b.jail then return d(-7955)end
if b.army then return d(-16480)end
if a.st.way then return d(-8897)end
end
zOo[73]=function(bO)local b=a.st.hero
E.settle(b.job)b.job=nil
a.news(bO,b.town)a.note(a.T(bO))end
zOo[74]=function()local q,b=a.st,a.st.hero
for B,c in ipairs(q.towns)do y.year(c)end
if b.bank>0 then
a.pay('world','bank',b.bank//50,'interest')end
local i=E.age()
if i>=60 then
local ba=(i-58)*(i-58)//4
if a.rnd(1000)<=a.risk(ba)then b.health=0;b.hurt={age=100}end
end
if a.People then a.People.year()end
a.fire('year')a.news({'02h','02h'},0,a.year(),i)end
zOo[75]=function()
local b=a.st.hero
if b.dead then return end
local gh,gb='ill',0
for g,w in pairs(b.hurt)do if w>gb or w==gb and w>0 and g<gh then gh,gb=g,w end end
b.dead={cause=gh,age=E.age(),day=a.st.day,town=b.town}end
end
do
local a,an,cM=Sim.coldEnv[5639]()
zOo[13]=function(b,bV)b=b or a.st.hero
local pt,yQ,qX,gB=cM.works(b,'eyes'),cM.works(b,'ears'),cM.works(b,'arms'),cM.works(b,'legs')if bV=='see'then return pt>=3 and an('see')or nil
elseif bV=='hear'then return yQ>=2 and an('hear')or nil
elseif bV=='drive'then
if pt==1 or pt>=3 then return an('see')end
if qX>=2 then return an('arm')end
if gB>=2 then return an('leg')end
elseif bV=='cycle'then
if pt>=3 then return an('see')end
if gB>=1 then return an('leg')end
elseif bV=='heavy'then
if pt>=3 then return an('see')end
if qX>=2 then return an('arm')end
if gB>=2 then return an('leg')end
elseif bV=='stand'then return gB>=2 and an('leg')or nil
elseif bV=='army'then
if cM.get(b,'eyes')>=2 then return an('see')end
if yQ>=2 then return an('hear')end
if qX>=1 then return an('arm')end
if gB>=1 then return an('leg')end
if cM.get(b,'lungs')>=2 then return an('lungs')end
if cM.get(b,'heart')>=1 then return an('heart')end
elseif bV=='fight'then
if cM.get(b,'eyes')>=2 then return an('see')end
if qX>=1 then return an('arm')end
if gB>=1 then return an('leg')end
if cM.get(b,'heart')>=1 then return an('heart')end
end
end
end
do
local E,X,a,aV,d,td=Sim.coldEnv[5640]()
zOo[14]=function(aH)local b=a.st.hero
local D=b.shame and a.st.towns[b.shame]
if not(D and aH)then return b.shame~=nil end
if a.W.natOf(D)~=a.W.natOf(aH)then return true end
return a.W.dist(D.cells[1],aH.cells[1])>=td
end
zOo[15]=function(aH)local b=a.st.hero
local c=aV.tags(b)local F={}
local function ad(k,r)if k~=0 then F[#F+1]={k,r}end end
local gN=aV.class(b)local wD=E.age()<25
ad(gN==1 and(wD and-1 or-2)or gN==2 and(wD and 0 or-1)or gN==4 and 1 or gN==5 and 2 or 0,d(-229))ad(c.mayor and 2 or c.boss and 1 or c.worker and-1 or(c.jobless and not wD and gN<=2)and-1 or 0,d(-230))
ad((b.edu or 0)>=3 and 1 or 0,d(-231))local gi=aH and b.fame and b.fame[aH.id]or 0
ad(gi>=80 and 2 or gi>=50 and 1 or gi<=-30 and-2 or gi<=-10 and-1 or 0,d(-232))local bm,dZ=aV.far(aH),aV.good()local aG=(b.traits or{}).recDay and a.st.day-b.traits.recDay>=5*336 and dZ>=3
ad(c.record and((bm or aG)and-1 or-2)or 0,(bm or aG)and d(-233)or d(-234))ad(c.foreign and-1 or 0,d(-235))ad((c.dirty and-1 or 0)+(c.dressed and 1 or 0)+(c.scarred and-1 or 0),d(-236))
ad(c.charming and 1 or c.plain and-1 or 0,d(-237))ad((c.blind or c.maimed)and gN<=3 and-1 or 0,d(-238))ad(c.honest and 1 or c.crook and not bm and-1 or 0,d(-239))ad(aH and b.arr and b.arr[1]==aH.id and a.st.day-b.arr[2]>=10*336 and 1 or 0,d(-240))
ad(dZ>=6 and 1 or 0,d(-241))return F
end
zOo[16]=function(aH)local k=0
for B,f in ipairs(aV.regardParts(aH or E.town()))do k=k+f[1]end
return X(k,-3,3)end
end
do
local E,a,ag,d,y=Sim.coldEnv[5644]()
zOo[17]=function(b,c,j,h)local cw
for B,w in ipairs(E.vacancies(c))do if w.plot==h.plot and w.tier==h.tier then cw=true end end
if not cw then return d(-612)end
if a.st.civ and a.st.civ.of then return d(-613)end
if b.job and b.job.town==c.id and b.job.plot==h.plot and b.job.tier==h.tier then return d(-614)end
if b.tried[E.vacancyKey(c,h)]then return d(-615)end
return E.unfit(h.tier,c,h.plot)end
zOo[36]=function(b,c,j,h)local r,B,C=y.labour(c)local eX=a.Self.regard(c)*6+(C>r and 90 or 55)-(h.tier-1)*15+b.skill//3-(b.clean<30 and 30 or 0)+((b.dress or 0)>50 and 15 or 0)+E.q(5)*4+E.q(6)*2-E.marked()+(b.hasRec and 10 or 0)
+a.Rep.hire(c,h.plot)if a.rnd(100)>eX then
b.tried[E.vacancyKey(c,h)]=true
return d(-616)end
if b.job then E.lose({'09f','09f'})end
E.hire(c,h.plot,h.tier)
return a.F(d(-618),a.T(y.at(c,h.plot).name),a.T(ag.tier[h.tier].name),a.money(E.pay(c,h.tier,h.plot)))
end
end
do
local G,aC,e4,t3=Sim.coldEnv[5666]()
zOo[18]=function(z)return G(e4:get('craft')[z])end
zOo[19]=function(g,aM)local z=t3(g)return aM*aC.craft(z)*((z>=11 and z<=16 or z==22)and 40 or 25)//10000
end
end
do
local S,dk=Sim.coldEnv[5673]()
zOo[31]=function(bU)local b=S()if bU<3 then local an=dk.able(b,'see');if an then return an end end
if bU==1 then local an=dk.able(b,'heavy');if an then return an end end
end
end
do
local fp,lR=Sim.coldEnv[5690]()
zOo[32]=function(b,C)local x=b.trades and fp(C or b.job)local n=x and b.trades[x]return n and lR:get(x)[n.pick]
end
end
do
local a,jI=Sim.coldEnv[5703]()
zOo[33]=function(i,e)local b=a.st and a.st.hero
return b and b.job and b.job.town==b.railTown and(b.railUntil or 0)>a.st.day
and(i==b.railTown or e==b.railTown)and jI(b)==6
end
end
do
local a,ea=Sim.coldEnv[5643]()
zOo[35]=function(c,bt)local t=ea.at(c,bt)local k=(t and ea.get(t)//5 or 0)-(a.Bio and a.Bio.penalty(a.st.hero,c)or 0)
if a.Memory and a.Memory.atPlot then k=k+a.Memory.atPlot(c,bt)end
return k
end
end
do
local E,Eu,M,a,aK,d,fl,j4,kJ=Sim.coldEnv[5665]()
zOo[37]=function(Q)local k=0
for z in pairs(j4())do
if z>=18 and aK(z)>0 then local w=kJ:get(z)[Q];k=k+(w==true and 1 or w or 0)end
end
return M(k,30)end
zOo[38]=function(b,c,j,h)local F=Eu(b,c,j,h)
if b.tried[E.vacancyKey(c,h)]and a.rnd(100)<=fl.bonus('job')*3 then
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
local I,a=Sim.coldEnv[5697]()
zOo[42]=function(c,bt)local k=0
for B,f in ipairs(a.st.hero.pp)do
if f.town==c.id and f.work==bt and not f.kin then
local x=I.feel(f)if x.rs>=30 and x.rs>x.gr then k=k-25 elseif x.gr>=30 or x.tr>=50 then k=k+15 end
end
end
return k
end
end
do
local AX,a,jj,xz=Sim.coldEnv[5659]()
zOo[45]=function(cN,g)if jj[cN]then return AX(cN)end
local h=cN:find('%u')and xz:get(cN)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cN,g)or 0
end
end
do
local Cc,Cd,G,GZ,HM,J,N,a,ac,at,bk,c5,d,kt,mp,nz,on,qr,vf,y=Sim.coldEnv[5683]()
zOo[46]=function(k)local b0=bk.capital({nat=k});return b0 and bk.people(b0)or 0 end
zOo[47]=function(k)local am
for B,c in ipairs(a.st.towns)do
if kt(c)==k and not c.cap and y.pop(c)>=400 and not y.rail(c)and not(a.Towns.gone and a.Towns.gone(c))and(not am or y.pop(c)>y.pop(am))then am=c end
end
if not am then return end
local b0=bk.capital(am)local af=b0 and J.route(am.id,b0.id,'foot')if not af then return end
local b7=0
for B,hP in ipairs(af.legs)do if hP[4]~=1 then b7=b7+hP[3]end end
return am,af,b7
end
zOo[48]=function(k,u)if u[1]=='rail'then
local c,B,b7=HM(k)if not c then return end
return N(50000,b7*2500)*100,20+b7//2,c
end
if u[1]=='univ'then local b0=bk.capital({nat=k});if not b0 or y.count(b0,'university')>0 then return end end
return N(150000,on(k)*u[3])*100,u[4]end
zOo[49]=function(k,n)
local m=a.year()for B,u in ipairs(nz)do
if m>=u[2]and(u[1]=='rail'or not n.d[u[1]])then
local ap,eh,c=GZ(k,u)if ap then return u,ap,eh,c end
end
end
end
zOo[50]=function(c,u)if c.big and c.big[u[1]]then return d(-12583)end
if a.year()<u[2]then return a.F(d(-12584),u[2])end
if y.scan(c).res<u[7]then return a.F(d(-12585),u[7])end
if u[8]=='rail'and not y.rail(c)then return d(-12586)end
end
zOo[51]=function()local q=a.st
local c=a.Hero.town()local k=kt(c)local n=ac(k)local bA,b0=bk.stateAcc(c)local Y=q.civ and q.civ.of
local rY=Y and Y.c==c.id and q.hero.town==c.id
local e={{'h',d(-12587)}}e[#e+1]={'t',d(-12588)}e[#e+1]={'r',d(-970),J.natName(k)}
e[#e+1]={'r',d(-8155),n.r..'%'}e[#e+1]={'r',d(-12589),bk.tax(c)..'%'}if b0 then
e[#e+1]={'r',d(-12590),b0.state>=0 and at(b0.state)or d(-12591)..at(-b0.state)}
if n.li then e[#e+1]={'s',a.F(d(-12592),at(n.li*100),at(n.lo*100))}end
e[#e+1]={'s',d(-12593)}end
e[#e+1]={'h',d(-12594)}if n.c then
local r=c5:get('n_'..n.c[1])local Z=q.towns[n.c[4]]e[#e+1]={'note',a.F(d(-12595),G(r[1])..(n.c[1]=='rail'and Z and' — '..y.name(Z)or''),n.c[2],at(n.c[3]))}
end
for B,u in ipairs(nz)do
if n.d[u[1]]then
local p=n.q and n.q[u[1]]or 10
e[#e+1]={'s',a.F(d(-12596),G(c5:get('n_'..u[1])[1]),n.d[u[1]],p,p<4 and d(-12597)or'')}
end
end
local u,ap,B,Z=vf(k,n)if u and not n.c then
local r=c5:get('n_'..u[1])e[#e+1]={'s',a.F(d(-12598),G(r[1]),a.F(G(r[2]),Z and y.name(Z)or''),at(ap))}
end
e[#e+1]={'h',a.F(d(-12599),y.name(c))}e[#e+1]={'r',d(-12600),at(c.gov)}if c.bw then
e[#e+1]={'note',a.F(d(-12595),G(c5:get('t_'..c.bw[1])[1]),c.bw[2],at(c.bw[3]))}
end
for B,u in ipairs(mp)do
local r=c5:get('t_'..u[1])local aR=Cd(c,u)if not(aR and a.year()<u[2])then
local ap,eh=qr(c,u)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aR then
local p=c.big and c.big[u[1]]and(c.bq and c.bq[u[1]]or 10)e[#e+1]={'s',a.cap(aR)..(p and a.F(d(-12601),c.big[u[1]],p,at(qr(c,u)//1500))..(p<4 and d(-12602)or'')or'.')}
else
e[#e+1]={'r',d(-12603),a.F(d(-12604),at(ap),eh)}if rY then
local en=c.bw and d(-12605)or c.gov<ap and d(-12606)or nil
e[#e+1]={'b',d(-12607),function()Cc(c,u)a.note(a.F(d(-12608),G(r[1])))end,nil,en}end
end
end
end
if not rY then e[#e+1]={'s',d(-12609)}end
return e
end
end
do
local a,av,ck,ed,eo,s,zZz=Sim.coldEnv[5648]()
zOo[52]=function(h,m,r,j,k,eB,fe,hs)
if k<2 then return end
local Z=h+(r-1)*(a.clamp(j,1,k)-1)//(k-1)if Z>h then ck(h,m+12,Z-h,5)end
zZz.t0:rect(h,m+12,r,5)local kq=k>21 and 21 or k
for g=1,kq do local c=h+(r-1)*(g-1)//(kq-1);zZz.t0:line(c,m+19,c,m+24)end
ck(Z-9,m,19,29);s.paper(Z-7,m+2,15,25)
for g=-3,3,3 do zZz.t0:line(Z+g,m+7,Z+g,m+21)end
av(h-4,m+30,eB,16);av(h+r+4-eo(fe,16),m+30,fe,16)local a2=math.max(0,h-14)ed(a2,m-8,math.min(479,h+r+14)-a2,52,function(bF)hs(a.clamp(((bF-h)*(k-1)+(r-1)//2)//(r-1)+1,1,k))end)end
end
do
local C2,Iu,U,X,a,a8,ct,d,dt,gg,jK,lA,nu,s,s6,zZz=Sim.coldEnv[5655]()
zOo[53]=function(h,m,r,b)zZz.t0:rect(h,m,r,b);zZz.t0:rect(h+3,m+3,r-6,b-6)
local H,gG=a.W.sizeOf(U.size),U.nations
local g=({0.55,0.75,0.95})[U.size]local bo,bC=h+r//2,m+b//2-6
local hq,oy=(r//2-14)*g,(b//2-18)*g
local function gm(i,HL)local k=math.floor(i)%20
local n=(s6[k+1]+(s6[(k+1)%20+1]-s6[k+1])*(i-math.floor(i)))/100*HL
local c=i*math.pi/10
return math.floor(bo+hq*n*math.cos(c)+0.5),math.floor(bC+oy*n*math.sin(c)+0.5)end
for u=1,3 do
local ao={}for i=0,20 do local ay,w=gm(i,1+(u-1)*4/hq);ao[#ao+1],ao[#ao+2]=ay,w end
if u==1 then zZz.t0:polyline(ao)else for i=u,19,2 do zZz.t0:line(ao[i*2-1],ao[i*2],ao[i*2+1],ao[i*2+2])end end
end
if gG>1 then
for C=1,gG do
local i=(C-0.5)*20/gG
for p=1,9,2 do
local aT,bf=gm(i,0.1+p*0.09);local I7,Jd=gm(i,0.1+(p+1)*0.09)zZz.t0:line(aT,bf,I7,Jd)end
end
end
for c=1,H[3]do
local o=(c-1)%gG
local x=((c-1)//gG*0.618+0.21)%1
local ay,w=gm((o-0.5+0.15+x*0.7)*20/gG,0.3+0.55*((c*0.414+0.1)%1))
if c<=gG then s.fill(ay-3,w-3,7,7);s.paper(ay-1,w-1,3,3)else s.fill(ay-1,w-1,3,3)end
end
local b7=H[1]*a.W.KM
local kT=math.floor(50*hq*2/b7+0.5)s.fill(h+10,m+b-14,kT,3);zZz.t0:line(h+10,m+b-18,h+10,m+b-11);zZz.t0:line(h+10+kT,m+b-18,h+10+kT,m+b-11)s.text(h+16+kT,m+b-24,d(-1042),14)
end
zOo[54]=function()return a8(function()U.year=X(U.year,lA,nu)dt(d(-1043))Iu(8,68,184,124)local hK;for B,u in ipairs(C2)do if U.year<u[1]then hK=a.T(u[2]);break end end
for g,aE in ipairs(s.wrap(hK,18,264))do if g<=3 then s.text(204,74+(g-1)*24,aE,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,s.pick(268,16,a.F(d(-1044),H[3],H[1]*a.W.KM,H[2]*a.W.KM),a.F(d(-1045),H[3],H[1]*a.W.KM,H[2]*a.W.KM)),16)
s.text(204,172,({d(-1046),d(-1047),d(-1048)})[U.size],16)s.text(14,206,d(-1049),19);s.bold(168,205,tostring(U.year),20)
jK(92,236,296,U.year-lA+1,nu-lA+1,tostring(lA),tostring(nu),function(g)U.year=lA+g-1 end)ct(8,226,60,50,'-1',function()U.year=math.max(lA,U.year-1)end)ct(412,226,60,50,'+1',function()U.year=math.min(nu,U.year+1)end)s.text(14,300,d(-1050),19);s.bold(168,299,tostring(U.nations),20)
jK(26,330,428,U.nations,6,'1','6',function(g)U.nations=g end)s.text(14,388,d(-1051),16)gg(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1052),19);s.bold(168,428,U.code==''and d(-1053)or U.code,20)
s.text(22,454,d(-1054),16)s.chevron(452,451)local tx={d(-1055),d(-1056),d(-1057)}s.text(14,500,d(-1058),19);s.bold(168,499,tx[U.size],20)
jK(26,530,428,U.size,3,tx[1],tx[3],function(g)U.size=g end)ct(8,722,148,66,d(-772),function()s.back()end)local u2={d(-1059),d(-1060),d(-1061)}local mO=U.level or 2
s.bold(14,590,d(-1062),19)
for j=1,3 do
s.btn(8+(j-1)*156,618,150,48,u2[j],function()U.level=j end,false,mO==j)end
s.text(14,679,mO==1 and d(-1063)or mO==3 and d(-1064)
or d(-1065),16)ct(164,722,308,66,d(-1066),s.link('origin'),true)end)end
end
do
local j8,zZz=Sim.coldEnv[5634]()
zOo[55]=function(dV,gA)local dl=math.max(math.min(dV,gA*3//5),math.min(dV,480))local I=math.min(gA,dl*5//3)local dW,hb=(dV-dl)//2,(gA-I)//2
local c_=(dl+479)//480
local fL,dc,dx
local zP=setmetatable({},{__mode='k'})
local h9={fill=true,color=0}local M,N=math.min,math.max
local function bF(w)return w*dl//480|0 end
local function bg(w)return w*I//800|0 end
local function dn(Z,i,k)return k>0 and N(1,Z(i+k)-Z(i))or 0 end
local function op(f)local p={}for g=1,#f,2 do p[g],p[g+1]=dc+bF(f[g]),dx+bg(f[g+1])end
return p
end
local U={}function U.size()return 480,800 end
function U.clear(B,E2)return fL:clear(E2)end
function U.line(B,i,e,o,v,D)if i==o or e==v then
if i>o then i,o=o,i end
if e>v then e,v=v,e end
local r,b=dn(bF,i,o-i+1),dn(bg,e,v-e+1)return fL:rect(dc+bF(i),dx+bg(e),i==o and N(c_,r)or r,e==v and N(c_,b)or b,{fill=true,color=D and D.color})
end
return fL:line(dc+bF(i),dx+bg(e),dc+bF(o),dx+bg(v),D)end
function U.rect(B,h,m,r,b,D)local J,aX=dn(bF,h,r),dn(bg,m,b)h,m=dc+bF(h),dx+bg(m)if D and D.fill and not D.radius then return fL:rect(h,m,J,aX,D)end
return fL:rect(h,m,J,aX,{fill=D and D.fill,color=D and D.color,radius=D and D.radius and bg(D.radius),line_width=(D and D.line_width or 1)*c_})
end
function U.circle(B,h,m,n,D)return fL:circle(dc+bF(h),dx+bg(m),N(1,bg(n)),D)end
local function cD(f,D)local p,k={},0
local bd
for g=1,#f,2 do
local h,m,o,v=f[g],f[g+1],f[g+2],f[g+3]local al,jt=bg(m),bg(m+1)-1
if k>240 then
local B,a6=fL:polyline(p,D)
if a6 then return nil,a6 end
p,k={p[k-1],p[k]},2
end
if v==m and jt>al and(bd==m-1 or bd==m+1 or f[g+5]==m+1 or f[g+5]==m-1)then
local i,e=dc+bF(h),dc+bF(o)if o>h then e=dc+bF(o+1)-1 elseif o<h then i=dc+bF(h+1)-1 end
p[k+1],p[k+2],p[k+3],p[k+4]=i,dx+al,e,dx+al
p[k+5],p[k+6],p[k+7],p[k+8]=e,dx+jt,i,dx+jt
k=k+8
else
p[k+1],p[k+2]=dc+bF(h),dx+al
k=k+2
end
bd=m
end
return fL:polyline(p,D)end
function U.polyline(B,f,D)if dl>480 then return cD(f,D)end return fL:polyline(op(f),D)end
function U.polygon(B,f,D)return fL:polygon(op(f),D)end
function U.text(B,h,m,l,D)return fL:text(dc+bF(h),dx+bg(m),l,D)end
function U.text_box(B,h,m,r,b,l,D)return fL:text_box(dc+bF(h),dx+bg(m),dn(bF,h,r),dn(bg,m,b),l,D)end
function U.image(B,ee,h,m,D)local l,L=D and D.src,zP[ee]local r,b=dn(bF,h,l and l.w or ee.width),dn(bg,m,l and l.h or ee.height)local Z={w=r,h=b,src=l}
if L then
local i,e=N(0,M(bF(l and l.x or 0),bF(ee.width)-r)),N(0,M(bg(l and l.y or 0),bg(ee.height)-b))Z={src={x=i,y=e,w=M(r,bF(ee.width)),h=M(b,bg(ee.height))}}end
return fL:image(L or ee,dc+bF(h),dx+bg(m),Z)end
local bn={}function bn.on(t,ko)
fL,dc,dx=t,ko and 0 or dW,ko and 0 or hb
return U
end
function bn.close(t)if dW==0 then return end
t:rect(0,0,dW,gA,h9)t:rect(dW+dl,0,dV-dW-dl,gA,h9)end
function bn.layer(r,b)local L,a6=ctx.layers:create(bF(r),bg(b))if not L then return nil,a6 end
local aK={width=r,height=b}
function aK.draw(B,a0)return L:draw(function(t)return a0(bn.on(t,true))end)end
function aK.release()return L:release()end
zP[aK]=L
return aK
end
function bn.font(ah,k)k=N(8,bg(k))local x=ah:size(k)if x and not x.px and(x.line_height or 0)>k then
local t=ah:size(k*5//6)
if t and t.line_height<=k then return t end
end
return x
end
function bn.back(k)return(k*480+dl-1)//dl end
function bn.touch(h,m)return(h-dW)*480//dl,(m-hb)*800//I end
bn.name=dV..'x'..gA..'/'..dl..'x'..I
return bn
end
zOo[56]=function()local W,r,b=pcall(function()return ctx.screen.width,ctx.screen.height end)
zZz.bm0=W and r and b and not(r==480 and b==800)and j8(r,b)or nil
end
zOo[57]=function()return zZz.bm0 and zZz.bm0.name or'480x800'end
end
do
local BQ,DE,GF,GG,GH,GI,GJ,Gp,J,a,bi,lB,mn,sB,zZz=Sim.coldEnv[5636]()
zOo[58]=function(k)k=mn[k]and k or 3
J.w,J.h,J.TOWNS,J.n=mn[k][1],mn[k][2],mn[k][3],k
return k
end
zOo[59]=function(co,dd,pW)local q={v=a.FORMAT,sz=J.n or 3,seed=co,y0=dd,day=0,min=0,rng=co%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
a.st,J.own,J.graph,J.riv,J.nets,zZz.df2=q,nil,nil,nil,nil,nil
local cp,z,ig,bH,bm=0,0,{},0,{}return function()if cp==0 then
local kj,a3,u7=GF(q)GI(q,kj)kj=nil
a.collect()local Z=sB(q,a3,u7)local dC={}for j=1,#q.land do dC[j]=q.land:sub(j,j)end
for k,dG in ipairs(Z)do
q.towns[k]={id=k,n=(bi(co,3)+k-1)%#lB+1,rank=DE[k]or 1,cells={dG},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for g=1,36 do q.towns[k].plots[g]=0 end
for v=1,6 do local C=J.side(dG,v);if C and dC[C]=='p'and bi(co,9,C)%3>0 then dC[C]='a'end end
end
q.land=table.concat(dC)cp=1
elseif cp==1 then
for B=1,4 do
z=z+1
local c=q.towns[z]if not c then z=0;GG(q,bm,a.clamp(pW or 3,1,6));GJ(q,bm);bm=nil;cp=2;break end
local ap=BQ(q,c.cells[1])bm[z]={}for k,p in ipairs(q.towns)do bm[z][k]=ap[p.cells[1]]or 100000 end
end
elseif cp==2 then
for B=1,8 do
bH=bH+1
if q.roads[bH]then Gp(q,q.roads[bH],ig)else GH(q);ig=nil;cp=3;break end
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
local J,a,ag,bi,g9,i_,jb,jm,lC,sx,y=Sim.coldEnv[5637]()
zOo[60]=function(c,j)local g,f=y.at(c,j)if not g then return y.land(c)end
local bl=jm(f)if bl==0 then return y.land(c)*4//5 end
local w=ag.cost(g)*(30+bl*7)//100
if jb(f)==lC then w=w*3//5 end
return w+y.land(c)end
zOo[61]=function(c,j)return ag.cost((y.at(c,j)))//25 end
zOo[62]=function(c,j)local g,f=y.at(c,j)if not g or jb(f)~=g9 or jm(f)<3 then return 0 end
local gj=a.px(ag.cost(g))//500
if g.cap>0 then return gj*i_(f)//g.cap end
local B,u,C=y.labour(c)return C>0 and gj*u//C or 0
end
zOo[63]=function(c,Q,ae)local b=a.st.hero
for j=#c.plots,1,-1 do
local f=c.plots[j]if f&63==Q and jb(f)==g9 and y.ownerOf(f)~=2 and(not ae or i_(f)==0)and not(b and b.town==c.id and b.home and b.home.plot==j)then return j end
end
end
zOo[64]=function(c)local q=a.st
local b=q.hero
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]if g and jb(f)==g9 then
local bl,aK=jm(f),y.ownerOf(f)local n=bi(q.seed,a.year(),c.id*1000+j,31)%100
local cl=aK==2 or b and(b.home and b.home.town==c.id and b.home.plot==j or b.job and b.job.town==c.id and b.job.plot==j)local cA=g.pub and a.Civic and a.Civic.keep and a.Civic.keep(c,g)local wt=cA and a.clamp(60-cA*30//100,15,60)or 30
if y.wear then wt=wt*y.wear(c,j)//100 end
if n<wt and bl>1 then bl=bl-1
elseif n<6 and bl==1 and not cl and(y.scan(c).n[f&63]or 0)>1 then y.close(c,j,'worn');bl=nil end
if bl and aK~=2 and bl<=6 and not(cA and cA<100)then
local aA=g.pub and'gov'or g.cap>0 and'folk'or'biz'local bM=y.fix(c,j)
if c[aA]>=bM*6 then a.pay({c.id,aA},'world',bM*2,'repair');bl=bl+2 end
end
if bl and bl~=jm(c.plots[j])then c.plots[j]=sx(c.plots[j],bl);y.touch(c)end
end
end
local n=bi(q.seed,a.year(),c.id,11)%100
local o=y.scan(c)local bL=o.res
if n<12 then
local z=(bL>=3000 and a.year()>=1925)and'plant'or(bL>=900 or bL>=400 and y.rail(c))and'factory'or bL>=100 and'workshop'or'farm'if z=='farm'and J.around(c,'p')==0 then return end
local lK=y.build(c,ag.by[z])if not lK and z~='farm'and z~='workshop'then
local cX=ag.by[z=='plant'and'factory'or'workshop']for j=#c.plots,1,-1 do
local f=c.plots[j]if not lK and f&63==cX and jb(f)==g9 and y.ownerOf(f)==0 and not(a.st.hero and a.st.hero.job and a.st.hero.job.town==c.id and a.st.hero.job.plot==j)then
c.plots[j]=sx(f-cX+ag.by[z],10);y.touch(c);lK=true
end
end
end
if lK then
a.pay({c.id,'biz'},'world',y.cost(c,ag.list[ag.by[z]]),'build')a.news({'020','020'},c.id,y.pair(c),ag.list[ag.by[z]].name)end
elseif n<18 then
local P={}for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]local FA=(g and g.tags or''):find('food',1,true)and#y.find(c,'food')<2
if g and g.cat=='prod'and jb(f)==g9 and y.ownerOf(f)~=2 and not FA then P[#P+1]=j end
end
if#P>1 then
local j=P[bi(q.seed,a.year(),c.id,12)%#P+1]local g=y.at(c,j)a.news({'021','021'},c.id,y.pair(c),g.name)y.close(c,j,'bust')end
end
end
end
Sim.ov=zOo error('',0)
