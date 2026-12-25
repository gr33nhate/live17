local zOo={}
do
local E,J,M,V,a,bg,by,d,hQ,s,y=Sim.coldEnv[5674]()
zOo[1]=function(as)local q,c=a.st,E.town()local gZ=J.roadsOf(c.id)if#gZ==0 then return false,d(-8833)end
if q.min>=900 then return false,d(-8834)end
local m=a.year()local eU=V((m<1925 and 18 or m<1950 and 34 or m<1990 and 52 or 36)+M(3,#gZ)*10+E.q(5)*6,5,85)local n=bg(q.seed,q.day*16+q.min//60,c.id,911)
if n%100>=eU then return false,d(-8835),nil,eU end
local af=as and as~=c.id and J.route(c.id,as,'foot')local bF=af and af.legs[1]or gZ[n//100%#gZ+1]
local kV=bF[1]==c.id and bF[2]or bF[1]return true,d(-8836)..y.name(q.towns[kV]),bF,eU
end
zOo[6]=function()if by()then return{{'img',0,hQ}}end
return{{'h',d(-8543)},{'b',d(-1070),function()s.home('place')end}}
end
end
do
local E,G,a,aC,ah,au,bg,cR,cU,cj,d,hz,i7,q,s=Sim.coldEnv[5681]()
zOo[2]=function(k,...)return s.tabs({...},cj[k],function(j)cU(1,k*10+j)()end)end
zOo[3]=function()local l,c,v=q(),E.town(),a.st.day
local cE,A=a.Story.sums,l.ms
if A then cj[2]=2 end
local e,gw,tJ={{'h',d(-12508)},i7(2,d(-12509),d(-12510))},a.Towns.gone(c),v<(l.ban or 0)
if cj[2]==1 then
e[3]={'s',d(-12511)..au(l.nb)..(tJ and d(-12512)..l.ban-v..d(-1558)or'')}if gw then return e end
if not tJ then
e[4]={'g',{cE(d(-12513)),cU(10,5)},{cE(d(-12514)),cU(10,20)}}
e[5]={'s',d(-12515)}end
e[#e+1]=aC(cE(d(-12516)),11)
if not tJ then e[#e+1]=aC(d(-12517),12)end
else
e[3]={'t',G(hz:get(10)[l.rk+1])..(l.rk>0 and d(-12518)..l.en or'')}if A then
local n=bg(a.st.seed,A.p,77)
local f={f=n%3==0,n=n//3%12+1,s=n//36%16+1,age=30+n//576%30}e[4]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,f);s.bold(h+96,m+30,a.People.name(f),20)end}e[5]={'t',ah(d(-12519),a.People.name(f),au(A.r))}
if A.k==2 then
e[6]={'t',d(-12520)}cR(e,14)else
cR(e,13)end
elseif not gw then
local bm=7-v+(l.lm or-99)e[4]=bm>0 and{'s',ah(d(-12521),bm)}or aC(d(-12522),15)
if l.rk==0 then
e[5]=aC(d(-12523),19,2)else
local bV,vl,g=({2,5,9})[l.rk],0,a.W.natOf(c)for B,h in ipairs(a.st.towns)do if a.W.natOf(h)==g and not a.Towns.gone(h)and a.Town.pop(h)>=800 then vl=vl+1 end end
e[5]=aC(d(-12524),18,nil,nil,not bV and d(-12525)
or l.en<bV and ah(d(-12526),bV,l.en)or l.rk==3 and vl<2 and d(-12527)or nil)end
end
end
return e
end
end
do
local E,P,S,a,ah,d,dP,eM,gQ,gk,jT,rQ,rc,sU,y=Sim.coldEnv[5662]()
zOo[4]=function(j)local b,x=S(),ah()local g=x.kids[j]if not g then return{{'h',d(-986)}}end
local i=eM(g)local B,fG=rc(b,x,gk())local aa=gQ(g)local function p5(l)return function()local c=b.home and a.st.towns[b.home.town]or E.town()
local ao=l==2 and jT.priv or l==3 and jT.board or 0
local am=(i<7 and d(-3989))or(i>17 and d(-3990))or(l<3 and not y.has(c,'study1')and d(-3991))
if am then a.note(aa..': '..am);return end
if ao>0 and b.cash<ao*4 then a.note(dP(ao*4));return end
g.sch,g.edu=l>1 and l or nil,P(g.edu or 1,2)a.note(aa..': '..(l==3 and d(-3992)
or l==2 and d(-3993)or d(-3994)))end
end
local e={{'h',d(-3995)..aa},{'s',d(-3996)..sU(fG)},
{'gap',6},{'t',d(-3997)},{'b',d(-3998),p5(1),d(-3999)},{'b',d(-4000),p5(2),sU(jT.priv)},{'b',d(-4001),p5(3),sU(jT.board)},{'s',a.F(d(-4002),i<7 and d(-4003)or rQ(g))..' '..d(-4004)},
{'gap',6},{'t',d(-4005)},{'b',g.tut and d(-4006)or d(-4007),function()if not g.tut and(i<6 or i>18)then a.note(aa..': '..d(-4008));return end
if not g.tut and b.cash<jT.tut*2 then a.note(dP(jT.tut*2));return end
g.tut=not g.tut or nil
a.note(aa..': '..(g.tut and d(-4009)or d(-4010)))
end,sU(jT.tut)}}return e
end
end
do
local Cj,E,U,a,d,s,y=Sim.coldEnv[5669]()
zOo[5]=function()local c=E.town()local e={{'h',a.F(d(-7192),y.name(c))}}for v=1,#c.cells do
local A=Cj(c,v)e[#e+1]={'b',U.ward(c,v),function()s.openWard(v)end,d(-7193),keep=6}
e[#e+1]={'bar',d(-7194),A.wealth*10,A.wealth}e[#e+1]={'bar',d(-7195),A.cond*10,A.cond}e[#e+1]={'bar',d(-7196),A.safe*10,A.safe}e[#e+1]={'bar',d(-7197),A.clean*10,A.clean}e[#e+1]={'bar',d(-7198),A.prestige*10,A.prestige}
e[#e+1]={'r',d(-7199),tostring(A.services)}e[#e+1]={'gap',8}end
e[#e+1]={'s',d(-7200)}
e[#e+1]={'b',d(-7201),function()s.home('place')end}return e
end
end
do
local Ay,CX,E,G,GP,HQ,I,P,W,a,ag,ah,ak,au,bP,d,e5,fR,i7,jB,jj,ky,og,r1,s,tr,tw,vk,wC,y,zH,zg,zZz=Sim.coldEnv[5666]()
zOo[7]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bP()local T,ae=b.job,b.home
local x=a.Funds.forecast()local e={{'h',d(-5779)},{'b',d(-5819),s.link('budget'),a.Funds.signed(x.net)},
{'s',a.F(d(-5820),au(x.pay),au(x.rent),au(x.food))},{'s',a.F(d(-5821),x.shifts)}}
if x.living>0 then e[#e+1]={'b',d(-5822),s.link('living'),au(x.living)}end
if x.short then e[#e+1]={'s',d(-5823)}end
if T then
e[#e+1]={'img',50,og}
e[#e+1]={'s',r.tempo==1 and d(-5824)or r.tempo==3 and d(-5825)or d(-5826)}local iM=ae and ae.town==c.id and 100 or a.winter()and 40 or 60
local ao=E.tire(45,T.tier==1)+(r.tempo==3 and 8 or 0)e[#e+1]={'s',a.F(d(-5827),ao,iM)}else e[#e+1]={'g',{d(-5828),s.link('work')},{d(-5671),s.link('gigs')}}end
a.Plan.rows(e)if r.rem>0 then e[#e+1]={'b',d(-5829)..r.rem,function()ak.live(r.rem,true)end}end
e[#e+1]={'g',{d(-5830),function()ak.live(7)end},{d(-5831),function()ak.live(28)end}}
if r.report then e[#e+1]={'b',d(-5832),s.link('week_report')}end
return e
end
zOo[9]=function()local b,r=a.st.hero,bP()local n=r.report
local e={{'h',n and ah(d(-5833),n.n)or d(-5834)}}if n then
if n.stop and n.stop~=''then e[#e+1]={'note',n.ru==a.ru and n.stop or d(-5835)}end
e[#e+1]={'b',d(-5836),s.link('budget'),a.Funds.signed(n.diff)}e[#e+1]={'s',a.F(d(-5837),n.done,au(n.paid),n.tasks)}
if n.inflow or n.outflow then e[#e+1]={'s',ah(d(-5838),au(n.inflow or 0),au(n.outflow or 0))}end
if n.visits or n.minor then e[#e+1]={'s',ah(d(-5839),n.visits or 0,n.minor or 0)}end
if n.press then e[#e+1]={'s',d(-301)..' '..(n.stress or 0)..' → '..n.press}end
if n.skill>n.sk then e[#e+1]={'s',d(-2817)..(n.skill-n.sk)}end
local function bV(aX,bC,b1)e[#e+1]={'bar',aX..(bC~=b1 and(bC>b1 and' +'or' ')..bC-b1 or''),bC}end
bV(d(-457),n.after[1],n.hl);bV(d(-4589),n.after[2],n.en)bV(d(-4591),n.after[3],n.fd);bV(d(-5840),n.after[4],n.md)if b.ill then
e[#e+1]={'t',d(-5841)}
e[#e+1]={'b',d(-4765),s.link('clinic')}elseif not E.works(b)then e[#e+1]={'b',d(-932),s.link('work')}elseif b.food<35 then e[#e+1]={'b',d(-455),function()s.go('cat','food')end}end
if r.rem>0 then e[#e+1]={'b',d(-5842)..r.rem,function()ak.live(r.rem,true)end}end
end
e[#e+1]={'b',d(-5843),function()s.back()end}return e
end
zOo[21]=function(w)if type(w)=='string'then return d(w,w)end return G(w)end
zOo[22]=function(c,bw,bS)local n,g=jB(c,bw)if not g then return 100 end
local k=100+(CX[g.id]or 0)+(n and n[2]==3 and 5 or 0)local L=n and n[5+bS]return k+(L and n.rate and n.rate[bS*10+bw%#L+1]or 0)
end
zOo[23]=function(c,bw,bS)local g=y.at(c,bw)return I.postName(g and g.id,bw,bS,a.year())end
zOo[24]=function(z,bw,bS,da)local n=z and tr:get(z)local L=n and n[5+bS]if not L then return a.cap(G(ag.tier[bS].name))end
if n.was and bS==2 and da<1912 then return tw(n.was)end
return tw(L[bw%#L+1])end
zOo[25]=function(n)return n and a.Body.craftName(n[1])or d(-989)end
zOo[26]=function(bS,c,bw)local am=vk(bS,c,bw)
local n=c and bw and jB(c,bw)local h=n and n[5]if not am and bS==2 and(h=='lorry'or h=='bus'or h=='train')then
am=a.BodyParts.able(a.st.hero,h=='train'and'see'or'drive')if am then return am end
end
if am or bS<3 then return am end
local bV=bS==4 and 208 or 40
local Bf=a.st.hero.shifts//6+P(0,E.age()-22)*26
if Bf<bV then return ah(d(-5647),bV-Bf)end
end
zOo[27]=function(b,c,j,h)if b.mayor then return d(-5648)end
if b.jail then return d(-5649)end
local g=y.at(c,h.plot)if g and b.traits and b.traits.record and(g.id=='court'or g.id=='bank'or g.id=='police'or g.id=='townhall')and a.st.day-(b.freed or b.day0)<1008 then
return d(-5650)
end
return r1(b,c,j,h)end
zOo[28]=function(z,j,h,aX,ft)
local i=W.by[z]return{'b',aX or G(i.name),function()W.run(i,j,h);jj()end,ft,(W.can(i,j,h))}end
zOo[29]=function()return s.tabs({d(-5757),d(-5758),d(-5759),d(-5760)},zZz.cj1,function(j)zZz.cj1=j end)end
zOo[30]=function(e,c,f9)local q=a.st
local O=E.leads(c,f9)for B,u in ipairs(O)do
local p,al=q.towns[u.id],u.best
e[#e+1]={'s',y.name(p)..d(-5761)..a.span(u.mins)..' · '..G(y.at(p,al.plot).name)..d(-5762)..u.n}
e[#e+1]={'b',I.title(p,al.plot,al.tier),function()s.go('trip',u.id)end,au(ky(a.st.hero,{town=p.id,plot=al.plot,tier=al.tier}))..d(-825)}end
if#O==0 then e[#e+1]={'t',d(-5763)}end
return e
end
zOo[31]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bP()local e={{'h',d(-932)},i7()}if zZz.cj1==4 then
e[3]={'t',d(-5764)}if b.paper~=q.day//7 then
e[4]={'s',d(-5765)}e[5]=W.by.paper and e5('paper')or{'b',d(-5766),s.link('press')}return e
end
return zH(e,c,15)end
local T=b.job
if T then
local iQ=q.towns[T.town]
local n,g=jB(iQ,T.plot)local dY=Ay(b,T.tier)e[#e+1]={'t',I.title(iQ,T.plot,T.tier)..' · '..(T.tier==4 and d(-5767)or T.tier==3 and d(-5768)or T.tier==2 and d(-5769)or d(-5770))}
e[#e+1]={'s',G(g.name)..(iQ~=c and', '..y.name(iQ)or'')..' · '..au(ky(b,T))..d(-825)..(dY>0 and' (+'..dY..'%)'or'')}e[#e+1]={'s',fR(n)..': '..b.skill..'/100 · '..ah(d(-5771),T.wn or 0,au(T.due),T.miss)}
e[#e+1]=e5('shift')e[#e+1]={'g',{d(-5772),s.link('career')},{d(-5773),s.link('team')}}e[#e+1]={'b',d(-5774),s.link('trade_skill')}if r.run or I.mode()then e[#e+1]={'b',r.run and d(-5775)or I.mode()=='call'and d(-5776)or d(-5742),s.link('run')}end
if n and iQ==c then e[#e+1]={'b',(q.day-r.hl>=7 or r.hc)and d(-5628)or d(-5777),I.hard,nil,zg()}end
local cY=E.nextTier(g,T.tier)if cY and iQ==c then e[#e+1]=e5('raise',nil,nil,d(-5778)..I.title(iQ,T.plot,cY),au(ky(b,{town=iQ.id,plot=T.plot,tier=cY,plus=T.plus}))..d(-825))end
if r.trip then e[#e+1]={'b',d(-5700),s.link('mission')}end
e[#e+1]={'g',{d(-5779),s.link('week_plan')},{d(-5780),function()s.ask(d(-5781),d(-5782),d(-5783),function()return(select(2,W.run(W.by.quit)))end)end}}
elseif q.civ and q.civ.of and q.towns[q.civ.of.c]then
local X=q.civ.of
e[#e+1]={'t',E.post(b)..d(-5784)}e[#e+1]={'s',ah(d(-5785),au(a.Civic.salary(q.towns[X.c])),X.left)}
e[#e+1]={'b',d(-5786),s.link('office')}return e
else
e[#e+1]={'t',ah(d(-5787),G(ag.edu[b.edu+1]),b.skill)}end
e[#e+1]={'gap',6}local qk,i5=E.vacancies(c),0
for B,w in ipairs(qk)do
local n,g=jB(c,w.plot)local fY=w.tier>=3 and 1 or n and n[2]or 2
if(g.cat=='civic'and g.pub and 3 or(w.tier>=3 or fY==1)and 2 or 1)==zZz.cj1 then
i5=i5+1
e[#e+1]={'s',G(g.name)..' · '..(fY==3 and d(-5788)or fY==2 and d(-5789)or d(-5790))
..d(-5791)..G(ag.edu[ag.tier[w.tier].edu+1])..' · '..fR(n)}e[#e+1]=e5('apply',nil,w,I.title(c,w.plot,w.tier),au(ky(b,{town=c.id,plot=w.plot,tier=w.tier}))..d(-825))end
end
if i5<=1 then
e[#e+1]={'t',i5==0 and d(-5792)
or d(-5793)}zH(e,c,2)end
e[#e+1]={'b',d(-5794),s.link('gigs')}return e
end
zOo[40]=function()if a.st.hero.dead then a.forget();s.home('dead');return true end end
zOo[41]=function(b,c,j,h)local l=GP(b,c,j,h)local T=b.job
if T and T.since==a.st.day and T.plot==h.plot and T.tier==h.tier and T.due==0 then
return ah(d(-5651),I.title(c,h.plot,h.tier),G(y.at(c,h.plot).name),au(ky(b,T)))
elseif b.tried[E.vacancyKey(c,h)]then
local v5=not b.hasRec and d(-5652)or b.shifts<72 and d(-5653)or d(-5654)if(b.dress or 0)<=50 then v5=v5..d(-5655)end
return l..' '..v5..'.'end
return l
end
zOo[44]=function(t,h,m,r)local n=zZz.cS2
local l,bl,bA=n.s,h+r//2,m+78
local function Z(j,sh)return bl+wC[j%16+1]*sh//64,bA+wC[(j+12)%16+1]*sh//64 end
local function ex(sh)local f={}
for j=0,16 do f[#f+1],f[#f+2]=Z(j,sh)end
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
local cc,cd=Z(j,52)local ba,a_=Z(j+(j>4 and j<12 and 1 or-1),60)local bW,b2=(a_-cd)//4,(cc-ba)//4
t:polyline({cc,cd,(cc+ba)//2+bW,(cd+a_)//2+b2,ba,a_,(cc+ba)//2-bW,(cd+a_)//2-b2,cc,cd})
end
if l==3 and(j>6 and j<15 or j<2)then local cc,cd=Z(j,68);local ba,a_=Z(j,76);t:line(cc,cd,ba,a_)end
end
end
for u=-1,1,2 do t:polyline({bl+u*4,bA+36,bl+u*22,bA+32,bl+u*34,bA+70,bl+u*23,bA+64,bl+u*17,bA+74,bl+u*4,bA+36})end
end
s.mid(h,r,m+160,n.k=='run'and''or l==0 and d(-5753)or l==1 and d(-5754)or l==2 and d(-5755)or d(-5756),26,true)
end
zOo[45]=function()local n=zZz.cS2
local e={}if n then e[1]={'img',196,HQ};e[2]={'t',n.g}else e[1]={'h',d(-932)}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-1070),function()zZz.cS2=nil;s.back()end}return e
end
end
do
local aa,ab,d,s=Sim.coldEnv[5698]()
zOo[8]=function(e)e[#e+1]={'g',{d(-13287)..' · '..aa(ab.get().mode),s.link('schedule')},
{d(-13288),s.link('stops')}}end
end
do
local Dv,Dw,E,J,a,ag,d,k7,y=Sim.coldEnv[5637]()
zOo[10]=function(c,f9)local q,dc,O=a.st,J.reach(c.id),{}for z,p in ipairs(q.towns)do
if z~=c.id and dc[z]then
local qk=E.vacancies(p)if#qk>0 then O[#O+1]={id=z,n=#qk,mins=dc[z],vac=qk}end
end
end
table.sort(O,function(i,o)if i.n~=o.n then return i.n>o.n end return i.id<o.id end)for k=#O,f9+1,-1 do O[k]=nil end
for B,u in ipairs(O)do
for B,w in ipairs(u.vac)do if not E.unfit(w.tier,q.towns[u.id],w.plot)and(not u.best or w.tier>u.best.tier)then u.best=w end end
u.best,u.vac=u.best or u.vac[1],nil
end
return O
end
zOo[11]=function(c,w)return c.id*10000+w.plot*10+w.tier end
zOo[12]=function(bS,c,bw)local b,p=a.st.hero,ag.tier[bS]if b.edu<p.edu then
local T=b.job
local aU=c and T and T.town==c.id and T.plot==bw
if not(aU and p.edu==b.edu+1 and a.st.day-T.since>=Dv and b.skill>=Dw)then
return a.F(aU and p.edu==b.edu+1 and d(-151)
or d(-152),a.T(ag.edu[p.edu+1]))end
end
if b.skill<p.skill then return a.F(d(-153),p.skill,b.skill)end
end
zOo[13]=function(c,cO)local bj=a.Towns
if not(bj and bj.ntax)then return 0,0 end
local gd=bj.stateAcc(c)return cO*bj.tax(c)//100,gd and cO*bj.ntax(c)//100 or 0,gd
end
zOo[35]=function()local b=a.st.hero
local cF=b.traits
if not cF or b.shifts>=156 then return 0 end
return((cF.scar and(b.dress or 0)<=50)and 15 or 0)+(cF.record and 15 or 0)+((a.BodyParts and a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))and 10 or 0)
end
zOo[63]=function(g,bS)for o in g.tiers:gmatch('%d')do if tonumber(o)>bS then return tonumber(o)end end
end
zOo[64]=function(c,j,bS)local b=a.st.hero
b.job={town=c.id,plot=j,tier=bS,since=a.st.day,due=0,miss=0,asked=0}if a.Bio then a.Bio.post(b)end
end
zOo[65]=function(c,g)return{c.id,g and g.pub and'gov'or'biz'}end
zOo[66]=function(b)local C=b.job
if not C then return end
local c=a.st.towns[C.town]local g=y.at(c,C.plot)return k7(c,g),g,c
end
zOo[67]=function()local b=a.st.hero
local c5,g,c=E.employer(b)
if c5 then return c5,E.pay(c,b.job.tier,b.job.plot),c,g end
end
zOo[68]=function(c,bw,cO)a.pay(k7(c,y.at(c,bw)),'hero',cO,'wages')local o,k,gd=E.tax(c,cO)a.pay('hero',{c.id,'gov'},o,'tax')if gd then a.pay('hero',gd,k,'state')end
return cO-o-k,o+k
end
zOo[69]=function(T)if not T or T.due<=0 then return end
local ek,jH=E.wage(a.st.towns[T.town],T.plot,T.due)T.due=0
return ek,jH
end
zOo[70]=function(bN)local b=a.st.hero
E.settle(b.job)b.job=nil
a.news(bN,b.town)
a.note(a.T(bN))end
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
local gh,f9='ill',0
for g,w in pairs(b.hurt)do if w>f9 or w==f9 and w>0 and g<gh then gh,f9=g,w end end
b.dead={cause=gh,age=E.age(),day=a.st.day,town=b.town}end
end
do
local CK,E,a,a3,ac,am,cL,eU,h2=Sim.coldEnv[5638]()
zOo[14]=function(b,bT)b=b or a.st.hero
local pl,yJ,qP,gz=cL.works(b,'eyes'),cL.works(b,'ears'),cL.works(b,'arms'),cL.works(b,'legs')if bT=='see'then return pl>=3 and am('see')or nil
elseif bT=='hear'then return yJ>=2 and am('hear')or nil
elseif bT=='drive'then
if pl==1 or pl>=3 then return am('see')end
if qP>=2 then return am('arm')end
if gz>=2 then return am('leg')end
elseif bT=='cycle'then
if pl>=3 then return am('see')end
if gz>=1 then return am('leg')end
elseif bT=='heavy'then
if pl>=3 then return am('see')end
if qP>=2 then return am('arm')end
if gz>=2 then return am('leg')end
elseif bT=='stand'then return gz>=2 and am('leg')or nil
elseif bT=='army'then
if cL.get(b,'eyes')>=2 then return am('see')end
if yJ>=2 then return am('hear')end
if qP>=1 then return am('arm')end
if gz>=1 then return am('leg')end
if cL.get(b,'lungs')>=2 then return am('lungs')end
if cL.get(b,'heart')>=1 then return am('heart')end
elseif bT=='fight'then
if cL.get(b,'eyes')>=2 then return am('see')end
if qP>=1 then return am('arm')end
if gz>=1 then return am('leg')end
if cL.get(b,'heart')>=1 then return am('heart')end
end
end
zOo[73]=function(b,z,cu,hb)local e=ac(b)local aG=e[z]or 0
if cu==aG or(cu<aG and not hb)then return false end
local f=a3(z)local q=f.st
for B,l in ipairs({{q[aG+1],1},{q[cu+1],-1}})do
local v=l[1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+l[2]*v[j+1],1,10)end
end
e[z]=cu>0 and cu or nil
if b.aid and b.aid[z]then
local k6=a3(z)if k6.aid and aG>0 and aG<=k6.aid[1]then local v=q[aG+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]-v[j+1],1,10)end end
if cu>(k6.aid and k6.aid[1]or 0)or cu<aG then b.aid[z]=nil
else local v=q[cu+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end end
end
return true
end
zOo[74]=function(b,z)ac(b)if b.aid[z]then return end
b.aid[z]=true
local f,w=a3(z),cL.get(b,z)
if f.aid and w>0 and w<=f.aid[1]then
local v=f.st[w+1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end
end
end
zOo[75]=function(b,z)local f=a3(z);return f.lv[cL.get(b,z)+1]end
zOo[76]=function()local b=a.st and a.st.hero
if not b or b.dead then return end
local i=E.age()local id=function(f)a.news(f,0)end
if i>=40 and cL.get(b,'eyes')==0 and eU(i>=55 and 120 or 60)then
cL.set(b,'eyes',1);id({'03S','03S'})end
if i>=60 and cL.get(b,'ears')==0 and eU(i>=72 and 90 or 40)then
cL.set(b,'ears',1);id({'03T','03T'})end
local T=b.job
local g=T and a.Town.at(a.st.towns[T.town],T.plot)local E9=g and CK[g.id]
if i>=45 and cL.get(b,'lungs')<2 and eU((E9 and 25 or 4)*(cL.get(b,'lungs')+1))then
cL.set(b,'lungs',2);id({'03U','03U'})
end
end
zOo[77]=function(z,cu)
local f=h2[z]return{f.n[1]..': '..f.lv[cu+1][1],f.n[2]..': '..f.lv[cu+1][2]}end
end
do
local E,V,a,aV,d,s9=Sim.coldEnv[5639]()
zOo[15]=function(aH)local b=a.st.hero
local D=b.shame and a.st.towns[b.shame]
if not(D and aH)then return b.shame~=nil end
if a.W.natOf(D)~=a.W.natOf(aH)then return true end
return a.W.dist(D.cells[1],aH.cells[1])>=s9
end
zOo[16]=function(aH)local b=a.st.hero
local c=aV.tags(b)local F={}
local function ad(k,r)if k~=0 then F[#F+1]={k,r}end end
local gL=aV.class(b)local wy=E.age()<25
ad(gL==1 and(wy and-1 or-2)or gL==2 and(wy and 0 or-1)or gL==4 and 1 or gL==5 and 2 or 0,d(-229))ad(c.mayor and 2 or c.boss and 1 or c.worker and-1 or(c.jobless and not wy and gL<=2)and-1 or 0,d(-230))
ad((b.edu or 0)>=3 and 1 or 0,d(-231))local gi=aH and b.fame and b.fame[aH.id]or 0
ad(gi>=80 and 2 or gi>=50 and 1 or gi<=-30 and-2 or gi<=-10 and-1 or 0,d(-232))local bB,dS=aV.far(aH),aV.good()local aG=(b.traits or{}).recDay and a.st.day-b.traits.recDay>=5*336 and dS>=3
ad(c.record and((bB or aG)and-1 or-2)or 0,(bB or aG)and d(-233)or d(-234))ad(c.foreign and-1 or 0,d(-235))ad((c.dirty and-1 or 0)+(c.dressed and 1 or 0)+(c.scarred and-1 or 0),d(-236))
ad(c.charming and 1 or c.plain and-1 or 0,d(-237))ad((c.blind or c.maimed)and gL<=3 and-1 or 0,d(-238))ad(c.honest and 1 or c.crook and not bB and-1 or 0,d(-239))ad(aH and b.arr and b.arr[1]==aH.id and a.st.day-b.arr[2]>=10*336 and 1 or 0,d(-240))
ad(dS>=6 and 1 or 0,d(-241))return F
end
zOo[17]=function(aH)local k=0
for B,f in ipairs(aV.regardParts(aH or E.town()))do k=k+f[1]end
return V(k,-3,3)end
end
do
local E,a,ag,d,y=Sim.coldEnv[5643]()
zOo[18]=function(b,c,j,h)local cv
for B,w in ipairs(E.vacancies(c))do if w.plot==h.plot and w.tier==h.tier then cv=true end end
if not cv then return d(-612)end
if a.st.civ and a.st.civ.of then return d(-613)end
if b.job and b.job.town==c.id and b.job.plot==h.plot and b.job.tier==h.tier then return d(-614)end
if b.tried[E.vacancyKey(c,h)]then return d(-615)end
return E.unfit(h.tier,c,h.plot)end
zOo[37]=function(b,c,j,h)local r,B,C=y.labour(c)local eU=a.Self.regard(c)*6+(C>r and 90 or 55)-(h.tier-1)*15+b.skill//3-(b.clean<30 and 30 or 0)+((b.dress or 0)>50 and 15 or 0)+E.q(5)*4+E.q(6)*2-E.marked()+(b.hasRec and 10 or 0)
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
end
do
local G,aC,e0,t0=Sim.coldEnv[5665]()
zOo[19]=function(z)return G(e0:get('craft')[z])end
zOo[20]=function(g,aL)local z=t0(g)return aL*aC.craft(z)*((z>=11 and z<=16 or z==22)and 40 or 25)//10000
end
end
do
local S,dh=Sim.coldEnv[5672]()
zOo[32]=function(bS)local b=S()if bS<3 then local am=dh.able(b,'see');if am then return am end end
if bS==1 then local am=dh.able(b,'heavy');if am then return am end end
end
end
do
local fm,lL=Sim.coldEnv[5689]()
zOo[33]=function(b,C)local x=b.trades and fm(C or b.job)local n=x and b.trades[x]return n and lL:get(x)[n.pick]
end
end
do
local a,lc=Sim.coldEnv[5702]()
zOo[34]=function(i,e)local b=a.st and a.st.hero
return b and b.job and b.job.town==b.railTown and(b.railUntil or 0)>a.st.day
and(i==b.railTown or e==b.railTown)and lc(b)==6
end
end
do
local a,d3=Sim.coldEnv[5642]()
zOo[36]=function(c,bw)local t=d3.at(c,bw)local k=(t and d3.get(t)//5 or 0)-(a.Bio and a.Bio.penalty(a.st.hero,c)or 0)
if a.Memory and a.Memory.atPlot then k=k+a.Memory.atPlot(c,bw)end
return k
end
end
do
local E,Ec,M,a,aU,d,fi,jY,kC=Sim.coldEnv[5664]()
zOo[38]=function(Q)local k=0
for z in pairs(jY())do
if z>=18 and aU(z)>0 then local w=kC:get(z)[Q];k=k+(w==true and 1 or w or 0)end
end
return M(k,30)end
zOo[39]=function(b,c,j,h)local F=Ec(b,c,j,h)
if b.tried[E.vacancyKey(c,h)]and a.rnd(100)<=fi.bonus('job')*3 then
b.tried[E.vacancyKey(c,h)]=nil
F=F..' '..d(-4291)end
return F
end
end
do
zOo[42]=function(b,c)return b.settled==c.id and(b.adjust or 0)>0 and((b.adjust+9)//10)or 0
end
end
do
local I,a=Sim.coldEnv[5696]()
zOo[43]=function(c,bw)local k=0
for B,f in ipairs(a.st.hero.pp)do
if f.town==c.id and f.work==bw and not f.kin then
local x=I.feel(f)if x.rs>=30 and x.rs>x.gr then k=k-25 elseif x.gr>=30 or x.tr>=50 then k=k+15 end
end
end
return k
end
end
do
local AI,a,je,xu=Sim.coldEnv[5658]()
zOo[46]=function(cN,g)if je[cN]then return AI(cN)end
local h=cN:find('%u')and xu:get(cN)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cN,g)or 0
end
end
do
local BX,BY,G,GF,Hs,J,P,a,ac,au,bj,c4,d,km,mj,nv,oi,qi,vb,y=Sim.coldEnv[5682]()
zOo[47]=function(k)local bY=bj.capital({nat=k});return bY and bj.people(bY)or 0 end
zOo[48]=function(k)local al
for B,c in ipairs(a.st.towns)do
if km(c)==k and not c.cap and y.pop(c)>=400 and not y.rail(c)and not(a.Towns.gone and a.Towns.gone(c))and(not al or y.pop(c)>y.pop(al))then al=c end
end
if not al then return end
local bY=bj.capital(al)local af=bY and J.route(al.id,bY.id,'foot')if not af then return end
local b4=0
for B,hM in ipairs(af.legs)do if hM[4]~=1 then b4=b4+hM[3]end end
return al,af,b4
end
zOo[49]=function(k,u)if u[1]=='rail'then
local c,B,b4=Hs(k)if not c then return end
return P(50000,b4*2500)*100,20+b4//2,c
end
if u[1]=='univ'then local bY=bj.capital({nat=k});if not bY or y.count(bY,'university')>0 then return end end
return P(150000,oi(k)*u[3])*100,u[4]end
zOo[50]=function(k,n)
local m=a.year()for B,u in ipairs(nv)do
if m>=u[2]and(u[1]=='rail'or not n.d[u[1]])then
local ao,d9,c=GF(k,u)if ao then return u,ao,d9,c end
end
end
end
zOo[51]=function(c,u)if c.big and c.big[u[1]]then return d(-12583)end
if a.year()<u[2]then return a.F(d(-12584),u[2])end
if y.scan(c).res<u[7]then return a.F(d(-12585),u[7])end
if u[8]=='rail'and not y.rail(c)then return d(-12586)end
end
zOo[52]=function()local q=a.st
local c=a.Hero.town()local k=km(c)local n=ac(k)local bx,bY=bj.stateAcc(c)local X=q.civ and q.civ.of
local rU=X and X.c==c.id and q.hero.town==c.id
local e={{'h',d(-12587)}}e[#e+1]={'t',d(-12588)}e[#e+1]={'r',d(-970),J.natName(k)}
e[#e+1]={'r',d(-8155),n.r..'%'}e[#e+1]={'r',d(-12589),bj.tax(c)..'%'}if bY then
e[#e+1]={'r',d(-12590),bY.state>=0 and au(bY.state)or d(-12591)..au(-bY.state)}
if n.li then e[#e+1]={'s',a.F(d(-12592),au(n.li*100),au(n.lo*100))}end
e[#e+1]={'s',d(-12593)}end
e[#e+1]={'h',d(-12594)}if n.c then
local r=c4:get('n_'..n.c[1])local Z=q.towns[n.c[4]]e[#e+1]={'note',a.F(d(-12595),G(r[1])..(n.c[1]=='rail'and Z and' — '..y.name(Z)or''),n.c[2],au(n.c[3]))}
end
for B,u in ipairs(nv)do
if n.d[u[1]]then
local p=n.q and n.q[u[1]]or 10
e[#e+1]={'s',a.F(d(-12596),G(c4:get('n_'..u[1])[1]),n.d[u[1]],p,p<4 and d(-12597)or'')}
end
end
local u,ao,B,Z=vb(k,n)if u and not n.c then
local r=c4:get('n_'..u[1])e[#e+1]={'s',a.F(d(-12598),G(r[1]),a.F(G(r[2]),Z and y.name(Z)or''),au(ao))}
end
e[#e+1]={'h',a.F(d(-12599),y.name(c))}e[#e+1]={'r',d(-12600),au(c.gov)}if c.bw then
e[#e+1]={'note',a.F(d(-12595),G(c4:get('t_'..c.bw[1])[1]),c.bw[2],au(c.bw[3]))}
end
for B,u in ipairs(mj)do
local r=c4:get('t_'..u[1])local aP=BY(c,u)if not(aP and a.year()<u[2])then
local ao,d9=qi(c,u)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aP then
local p=c.big and c.big[u[1]]and(c.bq and c.bq[u[1]]or 10)e[#e+1]={'s',a.cap(aP)..(p and a.F(d(-12601),c.big[u[1]],p,au(qi(c,u)//1500))..(p<4 and d(-12602)or'')or'.')}
else
e[#e+1]={'r',d(-12603),a.F(d(-12604),au(ao),d9)}if rU then
local ef=c.bw and d(-12605)or c.gov<ao and d(-12606)or nil
e[#e+1]={'b',d(-12607),function()BX(c,u)a.note(a.F(d(-12608),G(r[1])))end,nil,ef}end
end
end
end
if not rU then e[#e+1]={'s',d(-12609)}end
return e
end
end
do
local a,av,ck,d6,eg,s,zZz=Sim.coldEnv[5647]()
zOo[53]=function(h,m,r,j,k,ev,fa,hp)
if k<2 then return end
local Z=h+(r-1)*(a.clamp(j,1,k)-1)//(k-1)if Z>h then ck(h,m+12,Z-h,5)end
zZz.t0:rect(h,m+12,r,5)local kj=k>21 and 21 or k
for g=1,kj do local c=h+(r-1)*(g-1)//(kj-1);zZz.t0:line(c,m+19,c,m+24)end
ck(Z-9,m,19,29);s.paper(Z-7,m+2,15,25)
for g=-3,3,3 do zZz.t0:line(Z+g,m+7,Z+g,m+21)end
av(h-4,m+30,ev,16);av(h+r+4-eg(fa,16),m+30,fa,16)local a2=math.max(0,h-14)d6(a2,m-8,math.min(479,h+r+14)-a2,52,function(ct)hp(a.clamp(((ct-h)*(k-1)+(r-1)//2)//(r-1)+1,1,k))end)end
end
do
local CM,Ia,U,V,a,a7,cr,d,dp,gg,jC,lt,nq,s,s2,zZz=Sim.coldEnv[5654]()
zOo[54]=function(h,m,r,b)zZz.t0:rect(h,m,r,b);zZz.t0:rect(h+3,m+3,r-6,b-6)
local H,gE=a.W.sizeOf(U.size),U.nations
local g=({0.55,0.75,0.95})[U.size]local bl,bA=h+r//2,m+b//2-6
local hn,ot=(r//2-14)*g,(b//2-18)*g
local function gm(i,Hr)local k=math.floor(i)%20
local n=(s2[k+1]+(s2[(k+1)%20+1]-s2[k+1])*(i-math.floor(i)))/100*Hr
local c=i*math.pi/10
return math.floor(bl+hn*n*math.cos(c)+0.5),math.floor(bA+ot*n*math.sin(c)+0.5)end
for u=1,3 do
local an={}for i=0,20 do local ay,w=gm(i,1+(u-1)*4/hn);an[#an+1],an[#an+2]=ay,w end
if u==1 then zZz.t0:polyline(an)else for i=u,19,2 do zZz.t0:line(an[i*2-1],an[i*2],an[i*2+1],an[i*2+2])end end
end
if gE>1 then
for C=1,gE do
local i=(C-0.5)*20/gE
for p=1,9,2 do
local aS,bd=gm(i,0.1+p*0.09);local IO,IU=gm(i,0.1+(p+1)*0.09)zZz.t0:line(aS,bd,IO,IU)end
end
end
for c=1,H[3]do
local o=(c-1)%gE
local x=((c-1)//gE*0.618+0.21)%1
local ay,w=gm((o-0.5+0.15+x*0.7)*20/gE,0.3+0.55*((c*0.414+0.1)%1))
if c<=gE then s.fill(ay-3,w-3,7,7);s.paper(ay-1,w-1,3,3)else s.fill(ay-1,w-1,3,3)end
end
local b4=H[1]*a.W.KM
local kM=math.floor(50*hn*2/b4+0.5)s.fill(h+10,m+b-14,kM,3);zZz.t0:line(h+10,m+b-18,h+10,m+b-11);zZz.t0:line(h+10+kM,m+b-18,h+10+kM,m+b-11)s.text(h+16+kM,m+b-24,d(-1042),14)
end
zOo[55]=function()return a7(function()U.year=V(U.year,lt,nq)dp(d(-1043))Ia(8,68,184,124)local hH;for B,u in ipairs(CM)do if U.year<u[1]then hH=a.T(u[2]);break end end
for g,aE in ipairs(s.wrap(hH,18,264))do if g<=3 then s.text(204,74+(g-1)*24,aE,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,s.pick(268,16,a.F(d(-1044),H[3],H[1]*a.W.KM,H[2]*a.W.KM),a.F(d(-1045),H[3],H[1]*a.W.KM,H[2]*a.W.KM)),16)
s.text(204,172,({d(-1046),d(-1047),d(-1048)})[U.size],16)s.text(14,206,d(-1049),19);s.bold(168,205,tostring(U.year),20)
jC(92,236,296,U.year-lt+1,nq-lt+1,tostring(lt),tostring(nq),function(g)U.year=lt+g-1 end)cr(8,226,60,50,'-1',function()U.year=math.max(lt,U.year-1)end)cr(412,226,60,50,'+1',function()U.year=math.min(nq,U.year+1)end)s.text(14,300,d(-1050),19);s.bold(168,299,tostring(U.nations),20)
jC(26,330,428,U.nations,6,'1','6',function(g)U.nations=g end)s.text(14,388,d(-1051),16)gg(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1052),19);s.bold(168,428,U.code==''and d(-1053)or U.code,20)
s.text(22,454,d(-1054),16)s.chevron(452,451)local tu={d(-1055),d(-1056),d(-1057)}s.text(14,500,d(-1058),19);s.bold(168,499,tu[U.size],20)
jC(26,530,428,U.size,3,tu[1],tu[3],function(g)U.size=g end)cr(8,722,148,66,d(-772),function()s.back()end)local uZ={d(-1059),d(-1060),d(-1061)}local mK=U.level or 2
s.bold(14,590,d(-1062),19)
for j=1,3 do
s.btn(8+(j-1)*156,618,150,48,uZ[j],function()U.level=j end,false,mK==j)end
s.text(14,679,mK==1 and d(-1063)or mK==3 and d(-1064)
or d(-1065),16)cr(164,722,308,66,d(-1066),s.link('origin'),true)end)end
end
do
local BA,Dm,F6,Gl,Gm,Gn,Go,Gp,J,a,bg,lu,mh,sw,zZz=Sim.coldEnv[5635]()
zOo[56]=function(k)k=mh[k]and k or 3
J.w,J.h,J.TOWNS,J.n=mh[k][1],mh[k][2],mh[k][3],k
return k
end
zOo[57]=function(cm,da,pN)local q={v=a.FORMAT,sz=J.n or 3,seed=cm,y0=da,day=0,min=0,rng=cm%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
a.st,J.own,J.graph,J.riv,J.nets,zZz.dc2=q,nil,nil,nil,nil,nil
local cn,z,ib,bF,bB=0,0,{},0,{}return function()if cn==0 then
local kc,a3,u3=Gl(q)Go(q,kc)kc=nil
a.collect()local Z=sw(q,a3,u3)local dx={}for j=1,#q.land do dx[j]=q.land:sub(j,j)end
for k,dC in ipairs(Z)do
q.towns[k]={id=k,n=(bg(cm,3)+k-1)%#lu+1,rank=Dm[k]or 1,cells={dC},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for g=1,36 do q.towns[k].plots[g]=0 end
for v=1,6 do local C=J.side(dC,v);if C and dx[C]=='p'and bg(cm,9,C)%3>0 then dx[C]='a'end end
end
q.land=table.concat(dx)cn=1
elseif cn==1 then
for B=1,4 do
z=z+1
local c=q.towns[z]if not c then z=0;Gm(q,bB,a.clamp(pN or 3,1,6));Gp(q,bB);bB=nil;cn=2;break end
local ao=BA(q,c.cells[1])bB[z]={}for k,p in ipairs(q.towns)do bB[z][k]=ao[p.cells[1]]or 100000 end
end
elseif cn==2 then
for B=1,8 do
bF=bF+1
if q.roads[bF]then F6(q,q.roads[bF],ib)else Gn(q);ib=nil;cn=3;break end
end
else
z=z+1
if z>#q.towns then return 0 end
a.Town.found(q.towns[z])if z==#q.towns then
for B,c in ipairs(q.towns)do a.Town.week(c,true)end
q.book={}return 0
end
end
return cn<3 and#q.towns+2 or#q.towns-z
end
end
end
do
local J,a,ag,bg,g8,i6,iW,jh,lv,st,y=Sim.coldEnv[5636]()
zOo[58]=function(c,j)local g,f=y.at(c,j)if not g then return y.land(c)end
local bk=jh(f)if bk==0 then return y.land(c)*4//5 end
local w=ag.cost(g)*(30+bk*7)//100
if i6(f)==lv then w=w*3//5 end
return w+y.land(c)end
zOo[59]=function(c,j)return ag.cost((y.at(c,j)))//25 end
zOo[60]=function(c,j)local g,f=y.at(c,j)if not g or i6(f)~=g8 or jh(f)<3 then return 0 end
local gj=a.px(ag.cost(g))//500
if g.cap>0 then return gj*iW(f)//g.cap end
local B,u,C=y.labour(c)return C>0 and gj*u//C or 0
end
zOo[61]=function(c,Q,ae)local b=a.st.hero
for j=#c.plots,1,-1 do
local f=c.plots[j]if f&63==Q and i6(f)==g8 and y.ownerOf(f)~=2 and(not ae or iW(f)==0)and not(b and b.town==c.id and b.home and b.home.plot==j)then return j end
end
end
zOo[62]=function(c)local q=a.st
local b=q.hero
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]if g and i6(f)==g8 then
local bk,aU=jh(f),y.ownerOf(f)local n=bg(q.seed,a.year(),c.id*1000+j,31)%100
local ci=aU==2 or b and(b.home and b.home.town==c.id and b.home.plot==j or b.job and b.job.town==c.id and b.job.plot==j)local cy=g.pub and a.Civic and a.Civic.keep and a.Civic.keep(c,g)local wo=cy and a.clamp(60-cy*30//100,15,60)or 30
if y.wear then wo=wo*y.wear(c,j)//100 end
if n<wo and bk>1 then bk=bk-1
elseif n<6 and bk==1 and not ci and(y.scan(c).n[f&63]or 0)>1 then y.close(c,j,'worn');bk=nil end
if bk and aU~=2 and bk<=6 and not(cy and cy<100)then
local aA=g.pub and'gov'or g.cap>0 and'folk'or'biz'local bL=y.fix(c,j)
if c[aA]>=bL*6 then a.pay({c.id,aA},'world',bL*2,'repair');bk=bk+2 end
end
if bk and bk~=jh(c.plots[j])then c.plots[j]=st(c.plots[j],bk);y.touch(c)end
end
end
local n=bg(q.seed,a.year(),c.id,11)%100
local o=y.scan(c)local bK=o.res
if n<12 then
local z=(bK>=3000 and a.year()>=1925)and'plant'or(bK>=900 or bK>=400 and y.rail(c))and'factory'or bK>=100 and'workshop'or'farm'if z=='farm'and J.around(c,'p')==0 then return end
local lE=y.build(c,ag.by[z])if not lE and z~='farm'and z~='workshop'then
local cX=ag.by[z=='plant'and'factory'or'workshop']for j=#c.plots,1,-1 do
local f=c.plots[j]if not lE and f&63==cX and i6(f)==g8 and y.ownerOf(f)==0 and not(a.st.hero and a.st.hero.job and a.st.hero.job.town==c.id and a.st.hero.job.plot==j)then
c.plots[j]=st(f-cX+ag.by[z],10);y.touch(c);lE=true
end
end
end
if lE then
a.pay({c.id,'biz'},'world',y.cost(c,ag.list[ag.by[z]]),'build')a.news({'020','020'},c.id,y.pair(c),ag.list[ag.by[z]].name)end
elseif n<18 then
local O={}for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]local Fg=(g and g.tags or''):find('food',1,true)and#y.find(c,'food')<2
if g and g.cat=='prod'and i6(f)==g8 and y.ownerOf(f)~=2 and not Fg then O[#O+1]=j end
end
if#O>1 then
local j=O[bg(q.seed,a.year(),c.id,12)%#O+1]local g=y.at(c,j)a.news({'021','021'},c.id,y.pair(c),g.name)y.close(c,j,'bust')end
end
end
end
Sim.ov=zOo error('',0)
