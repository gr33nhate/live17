local zOo={}
do
local E,J,M,W,a,bh,bz,d,hQ,s,y=Sim.coldEnv[5674]()
zOo[1]=function(ar)local q,c=a.st,E.town()local gY=J.roadsOf(c.id)if#gY==0 then return false,d(-8833)end
if q.min>=900 then return false,d(-8834)end
local m=a.year()local eV=W((m<1925 and 18 or m<1950 and 34 or m<1990 and 52 or 36)+M(3,#gY)*10+E.q(5)*6,5,85)local n=bh(q.seed,q.day*16+q.min//60,c.id,911)
if n%100>=eV then return false,d(-8835),nil,eV end
local af=ar and ar~=c.id and J.route(c.id,ar,'foot')local bF=af and af.legs[1]or gY[n//100%#gY+1]
local kW=bF[1]==c.id and bF[2]or bF[1]return true,d(-8836)..y.name(q.towns[kW]),bF,eV
end
zOo[6]=function()if bz()then return{{'img',0,hQ}}end
return{{'h',d(-8543)},{'b',d(-1070),function()s.home('place')end}}
end
end
do
local E,G,a,aD,ah,au,bh,cQ,cV,cj,d,hz,i9,q,s=Sim.coldEnv[5681]()
zOo[2]=function(k,...)return s.tabs({...},cj[k],function(j)cV(1,k*10+j)()end)end
zOo[3]=function()local l,c,v=q(),E.town(),a.st.day
local cF,A=a.Story.sums,l.ms
if A then cj[2]=2 end
local e,gt,tF={{'h',d(-12508)},i9(2,d(-12509),d(-12510))},a.Towns.gone(c),v<(l.ban or 0)
if cj[2]==1 then
e[3]={'s',d(-12511)..au(l.nb)..(tF and d(-12512)..l.ban-v..d(-1558)or'')}if gt then return e end
if not tF then
e[4]={'g',{cF(d(-12513)),cV(10,5)},{cF(d(-12514)),cV(10,20)}}
e[5]={'s',d(-12515)}end
e[#e+1]=aD(cF(d(-12516)),11)
if not tF then e[#e+1]=aD(d(-12517),12)end
else
e[3]={'t',G(hz:get(10)[l.rk+1])..(l.rk>0 and d(-12518)..l.en or'')}if A then
local n=bh(a.st.seed,A.p,77)
local f={f=n%3==0,n=n//3%12+1,s=n//36%16+1,age=30+n//576%30}e[4]={'img',96,function(u,h,m)a.Face.who(u,h,m,0.8,f);s.bold(h+96,m+30,a.People.name(f),20)end}e[5]={'t',ah(d(-12519),a.People.name(f),au(A.r))}
if A.k==2 then
e[6]={'t',d(-12520)}cQ(e,14)else
cQ(e,13)end
elseif not gt then
local bm=7-v+(l.lm or-99)e[4]=bm>0 and{'s',ah(d(-12521),bm)}or aD(d(-12522),15)
if l.rk==0 then
e[5]=aD(d(-12523),19,2)else
local bU,vm,g=({2,5,9})[l.rk],0,a.W.natOf(c)for B,h in ipairs(a.st.towns)do if a.W.natOf(h)==g and not a.Towns.gone(h)and a.Town.pop(h)>=800 then vm=vm+1 end end
e[5]=aD(d(-12524),18,nil,nil,not bU and d(-12525)
or l.en<bU and ah(d(-12526),bU,l.en)or l.rk==3 and vm<2 and d(-12527)or nil)end
end
end
return e
end
end
do
local E,P,S,a,ah,d,dO,eN,gO,gg,jU,q9,rM,sQ,y=Sim.coldEnv[5662]()
zOo[4]=function(j)local b,x=S(),ah()local g=x.kids[j]if not g then return{{'h',d(-986)}}end
local i=eN(g)local B,fE=q9(b,x,gg())local aa=gO(g)local function p2(l)return function()local c=b.home and a.st.towns[b.home.town]or E.town()
local an=l==2 and jU.priv or l==3 and jU.board or 0
local am=(i<7 and d(-3989))or(i>17 and d(-3990))or(l<3 and not y.has(c,'study1')and d(-3991))
if am then a.note(aa..': '..am);return end
if an>0 and b.cash<an*4 then a.note(dO(an*4));return end
g.sch,g.edu=l>1 and l or nil,P(g.edu or 1,2)a.note(aa..': '..(l==3 and d(-3992)
or l==2 and d(-3993)or d(-3994)))end
end
local e={{'h',d(-3995)..aa},{'s',d(-3996)..sQ(fE)},
{'gap',6},{'t',d(-3997)},{'b',d(-3998),p2(1),d(-3999)},{'b',d(-4000),p2(2),sQ(jU.priv)},{'b',d(-4001),p2(3),sQ(jU.board)},{'s',a.F(d(-4002),i<7 and d(-4003)or rM(g))..' '..d(-4004)},
{'gap',6},{'t',d(-4005)},{'b',g.tut and d(-4006)or d(-4007),function()if not g.tut and(i<6 or i>18)then a.note(aa..': '..d(-4008));return end
if not g.tut and b.cash<jU.tut*2 then a.note(dO(jU.tut*2));return end
g.tut=not g.tut or nil
a.note(aa..': '..(g.tut and d(-4009)or d(-4010)))
end,sQ(jU.tut)}}return e
end
end
do
local Ci,E,V,a,d,s,y=Sim.coldEnv[5669]()
zOo[5]=function()local c=E.town()local e={{'h',a.F(d(-7192),y.name(c))}}for v=1,#c.cells do
local A=Ci(c,v)e[#e+1]={'b',V.ward(c,v),function()s.openWard(v)end,d(-7193),keep=6}
e[#e+1]={'bar',d(-7194),A.wealth*10,A.wealth}e[#e+1]={'bar',d(-7195),A.cond*10,A.cond}e[#e+1]={'bar',d(-7196),A.safe*10,A.safe}e[#e+1]={'bar',d(-7197),A.clean*10,A.clean}e[#e+1]={'bar',d(-7198),A.prestige*10,A.prestige}
e[#e+1]={'r',d(-7199),tostring(A.services)}e[#e+1]={'gap',8}end
e[#e+1]={'s',d(-7200)}
e[#e+1]={'b',d(-7201),function()s.home('place')end}return e
end
end
do
local Ay,CW,E,G,GM,HO,I,P,X,a,ag,ah,ak,au,bP,d,e5,g9,i9,jC,jk,kz,of,rY,s,tn,ts,vl,wD,y,zH,zg,zZz=Sim.coldEnv[5666]()
zOo[7]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bP()local T,ae=b.job,b.home
local x=a.Funds.forecast()local e={{'h',d(-5779)},{'b',d(-5819),s.link('budget'),a.Funds.signed(x.net)},
{'s',a.F(d(-5820),au(x.pay),au(x.rent),au(x.food))},{'s',a.F(d(-5821),x.shifts)}}
if x.living>0 then e[#e+1]={'b',d(-5822),s.link('living'),au(x.living)}end
if x.short then e[#e+1]={'s',d(-5823)}end
if T then
e[#e+1]={'img',50,of}
e[#e+1]={'s',r.tempo==1 and d(-5824)or r.tempo==3 and d(-5825)or d(-5826)}local iO=ae and ae.town==c.id and 100 or a.winter()and 40 or 60
local an=E.tire(45,T.tier==1)+(r.tempo==3 and 8 or 0)e[#e+1]={'s',a.F(d(-5827),an,iO)}else e[#e+1]={'g',{d(-5828),s.link('work')},{d(-5671),s.link('gigs')}}end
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
local function bU(aX,bC,bV)e[#e+1]={'bar',aX..(bC~=bV and(bC>bV and' +'or' ')..bC-bV or''),bC}end
bU(d(-457),n.after[1],n.hl);bU(d(-4589),n.after[2],n.en)bU(d(-4591),n.after[3],n.fd);bU(d(-5840),n.after[4],n.md)if b.ill then
e[#e+1]={'t',d(-5841)}
e[#e+1]={'b',d(-4765),s.link('clinic')}elseif not E.works(b)then e[#e+1]={'b',d(-932),s.link('work')}elseif b.food<35 then e[#e+1]={'b',d(-455),function()s.go('cat','food')end}end
if r.rem>0 then e[#e+1]={'b',d(-5842)..r.rem,function()ak.live(r.rem,true)end}end
end
e[#e+1]={'b',d(-5843),function()s.back()end}return e
end
zOo[21]=function(w)if type(w)=='string'then return d(w,w)end return G(w)end
zOo[22]=function(c,bw,bS)local n,g=jC(c,bw)if not g then return 100 end
local k=100+(CW[g.id]or 0)+(n and n[2]==3 and 5 or 0)local L=n and n[5+bS]return k+(L and n.rate and n.rate[bS*10+bw%#L+1]or 0)
end
zOo[23]=function(c,bw,bS)local g=y.at(c,bw)return I.postName(g and g.id,bw,bS,a.year())end
zOo[24]=function(z,bw,bS,c9)local n=z and tn:get(z)local L=n and n[5+bS]if not L then return a.cap(G(ag.tier[bS].name))end
if n.was and bS==2 and c9<1912 then return ts(n.was)end
return ts(L[bw%#L+1])end
zOo[25]=function(n)return n and a.Body.craftName(n[1])or d(-989)end
zOo[26]=function(bS,c,bw)local am=vl(bS,c,bw)
local n=c and bw and jC(c,bw)local h=n and n[5]if not am and bS==2 and(h=='lorry'or h=='bus'or h=='train')then
am=a.BodyParts.able(a.st.hero,h=='train'and'see'or'drive')if am then return am end
end
if am or bS<3 then return am end
local bU=bS==4 and 208 or 40
local Bf=a.st.hero.shifts//6+P(0,E.age()-22)*26
if Bf<bU then return ah(d(-5647),bU-Bf)end
end
zOo[27]=function(b,c,j,h)if b.mayor then return d(-5648)end
if b.jail then return d(-5649)end
local g=y.at(c,h.plot)if g and b.traits and b.traits.record and(g.id=='court'or g.id=='bank'or g.id=='police'or g.id=='townhall')and a.st.day-(b.freed or b.day0)<1008 then
return d(-5650)
end
return rY(b,c,j,h)end
zOo[28]=function(z,j,h,aX,fr)
local i=X.by[z]return{'b',aX or G(i.name),function()X.run(i,j,h);jk()end,fr,(X.can(i,j,h))}end
zOo[29]=function()return s.tabs({d(-5757),d(-5758),d(-5759),d(-5760)},zZz.cj3,function(j)zZz.cj3=j end)end
zOo[30]=function(e,c,f6)local q=a.st
local O=E.leads(c,f6)for B,t in ipairs(O)do
local p,al=q.towns[t.id],t.best
e[#e+1]={'s',y.name(p)..d(-5761)..a.span(t.mins)..' · '..G(y.at(p,al.plot).name)..d(-5762)..t.n}
e[#e+1]={'b',I.title(p,al.plot,al.tier),function()s.go('trip',t.id)end,au(kz(a.st.hero,{town=p.id,plot=al.plot,tier=al.tier}))..d(-825)}end
if#O==0 then e[#e+1]={'t',d(-5763)}end
return e
end
zOo[31]=function()local q,b,c,r=a.st,a.st.hero,E.town(),bP()local e={{'h',d(-932)},i9()}if zZz.cj3==4 then
e[3]={'t',d(-5764)}if b.paper~=q.day//7 then
e[4]={'s',d(-5765)}e[5]=X.by.paper and e5('paper')or{'b',d(-5766),s.link('press')}return e
end
return zH(e,c,15)end
local T=b.job
if T then
local iR=q.towns[T.town]
local n,g=jC(iR,T.plot)local dX=Ay(b,T.tier)e[#e+1]={'t',I.title(iR,T.plot,T.tier)..' · '..(T.tier==4 and d(-5767)or T.tier==3 and d(-5768)or T.tier==2 and d(-5769)or d(-5770))}
e[#e+1]={'s',G(g.name)..(iR~=c and', '..y.name(iR)or'')..' · '..au(kz(b,T))..d(-825)..(dX>0 and' (+'..dX..'%)'or'')}e[#e+1]={'s',g9(n)..': '..b.skill..'/100 · '..ah(d(-5771),T.wn or 0,au(T.due),T.miss)}
e[#e+1]=e5('shift')e[#e+1]={'g',{d(-5772),s.link('career')},{d(-5773),s.link('team')}}e[#e+1]={'b',d(-5774),s.link('trade_skill')}if r.run or I.mode()then e[#e+1]={'b',r.run and d(-5775)or I.mode()=='call'and d(-5776)or d(-5742),s.link('run')}end
if n and iR==c then e[#e+1]={'b',(q.day-r.hl>=7 or r.hc)and d(-5628)or d(-5777),I.hard,nil,zg()}end
local cZ=E.nextTier(g,T.tier)if cZ and iR==c then e[#e+1]=e5('raise',nil,nil,d(-5778)..I.title(iR,T.plot,cZ),au(kz(b,{town=iR.id,plot=T.plot,tier=cZ,plus=T.plus}))..d(-825))end
if r.trip then e[#e+1]={'b',d(-5700),s.link('mission')}end
e[#e+1]={'g',{d(-5779),s.link('week_plan')},{d(-5780),function()s.ask(d(-5781),d(-5782),d(-5783),function()return(select(2,X.run(X.by.quit)))end)end}}
elseif q.civ and q.civ.of and q.towns[q.civ.of.c]then
local Y=q.civ.of
e[#e+1]={'t',E.post(b)..d(-5784)}e[#e+1]={'s',ah(d(-5785),au(a.Civic.salary(q.towns[Y.c])),Y.left)}
e[#e+1]={'b',d(-5786),s.link('office')}return e
else
e[#e+1]={'t',ah(d(-5787),G(ag.edu[b.edu+1]),b.skill)}end
e[#e+1]={'gap',6}local qh,i7=E.vacancies(c),0
for B,w in ipairs(qh)do
local n,g=jC(c,w.plot)local fW=w.tier>=3 and 1 or n and n[2]or 2
if(g.cat=='civic'and g.pub and 3 or(w.tier>=3 or fW==1)and 2 or 1)==zZz.cj3 then
i7=i7+1
e[#e+1]={'s',G(g.name)..' · '..(fW==3 and d(-5788)or fW==2 and d(-5789)or d(-5790))
..d(-5791)..G(ag.edu[ag.tier[w.tier].edu+1])..' · '..g9(n)}e[#e+1]=e5('apply',nil,w,I.title(c,w.plot,w.tier),au(kz(b,{town=c.id,plot=w.plot,tier=w.tier}))..d(-825))end
end
if i7<=1 then
e[#e+1]={'t',i7==0 and d(-5792)
or d(-5793)}zH(e,c,2)end
e[#e+1]={'b',d(-5794),s.link('gigs')}return e
end
zOo[40]=function()if a.st.hero.dead then a.forget();s.home('dead');return true end end
zOo[41]=function(b,c,j,h)local l=GM(b,c,j,h)local T=b.job
if T and T.since==a.st.day and T.plot==h.plot and T.tier==h.tier and T.due==0 then
return ah(d(-5651),I.title(c,h.plot,h.tier),G(y.at(c,h.plot).name),au(kz(b,T)))
elseif b.tried[E.vacancyKey(c,h)]then
local v5=not b.hasRec and d(-5652)or b.shifts<72 and d(-5653)or d(-5654)if(b.dress or 0)<=50 then v5=v5..d(-5655)end
return l..' '..v5..'.'end
return l
end
zOo[44]=function(u,h,m,r)local n=zZz.cR0
local l,bl,bA=n.s,h+r//2,m+78
local function _(j,sd)return bl+wD[j%16+1]*sd//64,bA+wD[(j+12)%16+1]*sd//64 end
local function ez(sd)local f={}
for j=0,16 do f[#f+1],f[#f+2]=_(j,sd)end
u:polyline(f)end
if n.t then s.mid(h,r,m,n.t,17)end
if l==0 then
for t=-1,1,2 do
local i,j,D=bl+t*40,bl+t*9,bl+t*78
for g=0,4 do u:line(i-24,bA-40+g*18+t*3,i+24,bA-40+g*18+t*3)end
u:polyline({D,bA-60+t*4,j+t*4,bA-60-t*4,j-4,bA-40,j+5,bA-22,j-5,bA-4,j+6,bA+14,j-4,bA+32,j+3,bA+54,D,bA+58+t*4,D,bA-60+t*4})
end
else
for p=0,4 do u:polyline({bl-19,bA-8+p,bl-6,bA+8+p,bl+22,bA-22+p})end
ez(33);ez(37)if l==3 then ez(42)end
for j=0,15 do
if j~=4 and j~=12 then
if l>=2 then
local cd,ce=_(j,52)local a9,a2=_(j+(j>4 and j<12 and 1 or-1),60)local bW,b1=(a2-ce)//4,(cd-a9)//4
u:polyline({cd,ce,(cd+a9)//2+bW,(ce+a2)//2+b1,a9,a2,(cd+a9)//2-bW,(ce+a2)//2-b1,cd,ce})
end
if l==3 and(j>6 and j<15 or j<2)then local cd,ce=_(j,68);local a9,a2=_(j,76);u:line(cd,ce,a9,a2)end
end
end
for t=-1,1,2 do u:polyline({bl+t*4,bA+36,bl+t*22,bA+32,bl+t*34,bA+70,bl+t*23,bA+64,bl+t*17,bA+74,bl+t*4,bA+36})end
end
s.mid(h,r,m+160,n.k=='run'and''or l==0 and d(-5753)or l==1 and d(-5754)or l==2 and d(-5755)or d(-5756),26,true)
end
zOo[45]=function()local n=zZz.cR0
local e={}if n then e[1]={'img',196,HO};e[2]={'t',n.g}else e[1]={'h',d(-932)}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-1070),function()zZz.cR0=nil;s.back()end}return e
end
end
do
local aa,ab,d,s=Sim.coldEnv[5698]()
zOo[8]=function(e)e[#e+1]={'g',{d(-13287)..' · '..aa(ab.get().mode),s.link('schedule')},
{d(-13288),s.link('stops')}}end
end
do
local Du,Dv,E,J,a,ag,d,k7,y=Sim.coldEnv[5637]()
zOo[10]=function(c,f6)local q,db,O=a.st,J.reach(c.id),{}for z,p in ipairs(q.towns)do
if z~=c.id and db[z]then
local qh=E.vacancies(p)if#qh>0 then O[#O+1]={id=z,n=#qh,mins=db[z],vac=qh}end
end
end
table.sort(O,function(i,o)if i.n~=o.n then return i.n>o.n end return i.id<o.id end)for k=#O,f6+1,-1 do O[k]=nil end
for B,t in ipairs(O)do
for B,w in ipairs(t.vac)do if not E.unfit(w.tier,q.towns[t.id],w.plot)and(not t.best or w.tier>t.best.tier)then t.best=w end end
t.best,t.vac=t.best or t.vac[1],nil
end
return O
end
zOo[11]=function(c,w)return c.id*10000+w.plot*10+w.tier end
zOo[12]=function(bS,c,bw)local b,p=a.st.hero,ag.tier[bS]if b.edu<p.edu then
local T=b.job
local aU=c and T and T.town==c.id and T.plot==bw
if not(aU and p.edu==b.edu+1 and a.st.day-T.since>=Du and b.skill>=Dv)then
return a.F(aU and p.edu==b.edu+1 and d(-151)
or d(-152),a.T(ag.edu[p.edu+1]))end
end
if b.skill<p.skill then return a.F(d(-153),p.skill,b.skill)end
end
zOo[13]=function(c,cx)local bj=a.Towns
if not(bj and bj.ntax)then return 0,0 end
local ga=bj.stateAcc(c)return cx*bj.tax(c)//100,ga and cx*bj.ntax(c)//100 or 0,ga
end
zOo[35]=function()local b=a.st.hero
local cG=b.traits
if not cG or b.shifts>=156 then return 0 end
return((cG.scar and(b.dress or 0)<=50)and 15 or 0)+(cG.record and 15 or 0)+((a.BodyParts and a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))and 10 or 0)
end
zOo[63]=function(q)local b=q.hero
local ay=b and b.tried
if not ay then return end
for g in pairs(ay)do
if g<10000 then
local fx={}for k,w in pairs(ay)do fx[k<10000 and b.town*10000+k or k]=w end
b.tried=fx
break
end
end
end
zOo[64]=function(g,bS)for o in g.tiers:gmatch('%d')do if tonumber(o)>bS then return tonumber(o)end end
end
zOo[65]=function(c,j,bS)local b=a.st.hero
b.job={town=c.id,plot=j,tier=bS,since=a.st.day,due=0,miss=0,asked=0}if a.Bio then a.Bio.post(b)end
end
zOo[66]=function(c,g)return{c.id,g and g.pub and'gov'or'biz'}end
zOo[67]=function(b)local C=b.job
if not C then return end
local c=a.st.towns[C.town]local g=y.at(c,C.plot)return k7(c,g),g,c
end
zOo[68]=function()local b=a.st.hero
local c4,g,c=E.employer(b)
if c4 then return c4,E.pay(c,b.job.tier,b.job.plot),c,g end
end
zOo[69]=function(c,bw,cx)a.pay(k7(c,y.at(c,bw)),'hero',cx,'wages')local o,k,ga=E.tax(c,cx)a.pay('hero',{c.id,'gov'},o,'tax')if ga then a.pay('hero',ga,k,'state')end
return cx-o-k,o+k
end
zOo[70]=function(T)if not T or T.due<=0 then return end
local em,jI=E.wage(a.st.towns[T.town],T.plot,T.due)T.due=0
return em,jI
end
zOo[71]=function(bN)local b=a.st.hero
E.settle(b.job)b.job=nil
a.news(bN,b.town)
a.note(a.T(bN))end
zOo[72]=function()local q,b=a.st,a.st.hero
for B,c in ipairs(q.towns)do y.year(c)end
if b.bank>0 then
a.pay('world','bank',b.bank//50,'interest')end
local i=E.age()
if i>=60 then
local a8=(i-58)*(i-58)//4
if a.rnd(1000)<=a.risk(a8)then b.health=0;b.hurt={age=100}end
end
if a.People then a.People.year()end
a.fire('year')a.news({'02h','02h'},0,a.year(),i)end
zOo[73]=function()
local b=a.st.hero
if b.dead then return end
local gd,f6='ill',0
for g,w in pairs(b.hurt)do if w>f6 or w==f6 and w>0 and g<gd then gd,f6=g,w end end
b.dead={cause=gd,age=E.age(),day=a.st.day,town=b.town}end
end
do
local CJ,E,a,a3,ac,am,cM,eV,h2=Sim.coldEnv[5638]()
zOo[14]=function(b,bT)b=b or a.st.hero
local pj,yJ,qM,gx=cM.works(b,'eyes'),cM.works(b,'ears'),cM.works(b,'arms'),cM.works(b,'legs')if bT=='see'then return pj>=3 and am('see')or nil
elseif bT=='hear'then return yJ>=2 and am('hear')or nil
elseif bT=='drive'then
if pj==1 or pj>=3 then return am('see')end
if qM>=2 then return am('arm')end
if gx>=2 then return am('leg')end
elseif bT=='cycle'then
if pj>=3 then return am('see')end
if gx>=1 then return am('leg')end
elseif bT=='heavy'then
if pj>=3 then return am('see')end
if qM>=2 then return am('arm')end
if gx>=2 then return am('leg')end
elseif bT=='stand'then return gx>=2 and am('leg')or nil
elseif bT=='army'then
if cM.get(b,'eyes')>=2 then return am('see')end
if yJ>=2 then return am('hear')end
if qM>=1 then return am('arm')end
if gx>=1 then return am('leg')end
if cM.get(b,'lungs')>=2 then return am('lungs')end
if cM.get(b,'heart')>=1 then return am('heart')end
elseif bT=='fight'then
if cM.get(b,'eyes')>=2 then return am('see')end
if qM>=1 then return am('arm')end
if gx>=1 then return am('leg')end
if cM.get(b,'heart')>=1 then return am('heart')end
end
end
zOo[74]=function(b,z,cu,hb)local e=ac(b)local ay=e[z]or 0
if cu==ay or(cu<ay and not hb)then return false end
local f=a3(z)local q=f.st
for B,l in ipairs({{q[ay+1],1},{q[cu+1],-1}})do
local v=l[1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+l[2]*v[j+1],1,10)end
end
e[z]=cu>0 and cu or nil
if b.aid and b.aid[z]then
local k6=a3(z)if k6.aid and ay>0 and ay<=k6.aid[1]then local v=q[ay+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]-v[j+1],1,10)end end
if cu>(k6.aid and k6.aid[1]or 0)or cu<ay then b.aid[z]=nil
else local v=q[cu+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end end
end
return true
end
zOo[75]=function(b,z)ac(b)if b.aid[z]then return end
b.aid[z]=true
local f,w=a3(z),cM.get(b,z)
if f.aid and w>0 and w<=f.aid[1]then
local v=f.st[w+1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end
end
end
zOo[76]=function(b,z)local f=a3(z);return f.lv[cM.get(b,z)+1]end
zOo[77]=function()local b=a.st and a.st.hero
if not b or b.dead then return end
local i=E.age()local gS=function(f)a.news(f,0)end
if i>=40 and cM.get(b,'eyes')==0 and eV(i>=55 and 120 or 60)then
cM.set(b,'eyes',1);gS({'03S','03S'})end
if i>=60 and cM.get(b,'ears')==0 and eV(i>=72 and 90 or 40)then
cM.set(b,'ears',1);gS({'03T','03T'})end
local T=b.job
local g=T and a.Town.at(a.st.towns[T.town],T.plot)local E6=g and CJ[g.id]
if i>=45 and cM.get(b,'lungs')<2 and eV((E6 and 25 or 4)*(cM.get(b,'lungs')+1))then
cM.set(b,'lungs',2);gS({'03U','03U'})
end
end
zOo[78]=function(z,cu)
local f=h2[z]return{f.n[1]..': '..f.lv[cu+1][1],f.n[2]..': '..f.lv[cu+1][2]}end
end
do
local E,W,a,aV,d,s5=Sim.coldEnv[5639]()
zOo[15]=function(aH)local b=a.st.hero
local D=b.shame and a.st.towns[b.shame]
if not(D and aH)then return b.shame~=nil end
if a.W.natOf(D)~=a.W.natOf(aH)then return true end
return a.W.dist(D.cells[1],aH.cells[1])>=s5
end
zOo[16]=function(aH)local b=a.st.hero
local c=aV.tags(b)local F={}
local function ad(k,r)if k~=0 then F[#F+1]={k,r}end end
local gJ=aV.class(b)local wz=E.age()<25
ad(gJ==1 and(wz and-1 or-2)or gJ==2 and(wz and 0 or-1)or gJ==4 and 1 or gJ==5 and 2 or 0,d(-229))ad(c.mayor and 2 or c.boss and 1 or c.worker and-1 or(c.jobless and not wz and gJ<=2)and-1 or 0,d(-230))
ad((b.edu or 0)>=3 and 1 or 0,d(-231))local ge=aH and b.fame and b.fame[aH.id]or 0
ad(ge>=80 and 2 or ge>=50 and 1 or ge<=-30 and-2 or ge<=-10 and-1 or 0,d(-232))local bB,d6=aV.far(aH),aV.good()local ay=(b.traits or{}).recDay and a.st.day-b.traits.recDay>=5*336 and d6>=3
ad(c.record and((bB or ay)and-1 or-2)or 0,(bB or ay)and d(-233)or d(-234))ad(c.foreign and-1 or 0,d(-235))ad((c.dirty and-1 or 0)+(c.dressed and 1 or 0)+(c.scarred and-1 or 0),d(-236))
ad(c.charming and 1 or c.plain and-1 or 0,d(-237))ad((c.blind or c.maimed)and gJ<=3 and-1 or 0,d(-238))ad(c.honest and 1 or c.crook and not bB and-1 or 0,d(-239))ad(aH and b.arr and b.arr[1]==aH.id and a.st.day-b.arr[2]>=10*336 and 1 or 0,d(-240))
ad(d6>=6 and 1 or 0,d(-241))return F
end
zOo[17]=function(aH)local k=0
for B,f in ipairs(aV.regardParts(aH or E.town()))do k=k+f[1]end
return W(k,-3,3)end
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
zOo[37]=function(b,c,j,h)local r,B,C=y.labour(c)local eV=a.Self.regard(c)*6+(C>r and 90 or 55)-(h.tier-1)*15+b.skill//3-(b.clean<30 and 30 or 0)+((b.dress or 0)>50 and 15 or 0)+E.q(5)*4+E.q(6)*2-E.marked()+(b.hasRec and 10 or 0)
+a.Rep.hire(c,h.plot)if a.rnd(100)>eV then
b.tried[E.vacancyKey(c,h)]=true
return d(-616)end
if b.job then E.lose({'09f','09f'})end
E.hire(c,h.plot,h.tier)
return a.F(d(-618),a.T(y.at(c,h.plot).name),a.T(ag.tier[h.tier].name),a.money(E.pay(c,h.tier,h.plot)))
end
zOo[79]=function(b)if b.skill<30 then b.skill=b.skill+1 end;return d(-493)end
zOo[80]=function(b)if b.ill then b.ill=nil;E.fx({health=6});return d(-507)end
E.fx({health=10});return d(-508)
end
zOo[81]=function(b)b.ill=nil
for B=1,5 do
if b.dead then break end
E.fx({food=40,health=5});E.night('ward')end
return d(-511)end
zOo[82]=function(b,c,j,h)a.pay('hero','bank',h,'deposit');return a.F(d(-522),a.money(b.bank))end
zOo[83]=function(b,c,j,h)if(h or 0)<=0 or b.bank<h then return d(-524)end end
end
do
local G,aD,fe,t_=Sim.coldEnv[5665]()
zOo[19]=function(z)return G(fe:get('craft')[z])end
zOo[20]=function(g,aL)local z=t_(g)return aL*aD.craft(z)*((z>=11 and z<=16 or z==22)and 40 or 25)//10000
end
end
do
local S,dg=Sim.coldEnv[5672]()
zOo[32]=function(bS)local b=S()if bS<3 then local am=dg.able(b,'see');if am then return am end end
if bS==1 then local am=dg.able(b,'heavy');if am then return am end end
end
end
do
local fk,lL=Sim.coldEnv[5689]()
zOo[33]=function(b,C)local x=b.trades and fk(C or b.job)local n=x and b.trades[x]return n and lL:get(x)[n.pick]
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
zOo[36]=function(c,bw)local u=d3.at(c,bw)local k=(u and d3.get(u)//5 or 0)-(a.Bio and a.Bio.penalty(a.st.hero,c)or 0)
if a.Memory and a.Memory.atPlot then k=k+a.Memory.atPlot(c,bw)end
return k
end
end
do
local E,Ea,M,a,aU,d,fg,jZ,kD=Sim.coldEnv[5664]()
zOo[38]=function(Q)local k=0
for z in pairs(jZ())do
if z>=18 and aU(z)>0 then local w=kD:get(z)[Q];k=k+(w==true and 1 or w or 0)end
end
return M(k,30)end
zOo[39]=function(b,c,j,h)local F=Ea(b,c,j,h)
if b.tried[E.vacancyKey(c,h)]and a.rnd(100)<=fg.bonus('job')*3 then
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
local AI,a,jg,xw=Sim.coldEnv[5658]()
zOo[46]=function(cN,g)if jg[cN]then return AI(cN)end
local h=cN:find('%u')and xw:get(cN)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cN,g)or 0
end
end
do
local BX,BY,G,GC,Hq,J,P,a,ac,au,bj,c3,d,kn,mj,nt,oh,qf,vc,y=Sim.coldEnv[5682]()
zOo[47]=function(k)local bY=bj.capital({nat=k});return bY and bj.people(bY)or 0 end
zOo[48]=function(k)local al
for B,c in ipairs(a.st.towns)do
if kn(c)==k and not c.cap and y.pop(c)>=400 and not y.rail(c)and not(a.Towns.gone and a.Towns.gone(c))and(not al or y.pop(c)>y.pop(al))then al=c end
end
if not al then return end
local bY=bj.capital(al)local af=bY and J.route(al.id,bY.id,'foot')if not af then return end
local b3=0
for B,hM in ipairs(af.legs)do if hM[4]~=1 then b3=b3+hM[3]end end
return al,af,b3
end
zOo[49]=function(k,t)if t[1]=='rail'then
local c,B,b3=Hq(k)if not c then return end
return P(50000,b3*2500)*100,20+b3//2,c
end
if t[1]=='univ'then local bY=bj.capital({nat=k});if not bY or y.count(bY,'university')>0 then return end end
return P(150000,oh(k)*t[3])*100,t[4]end
zOo[50]=function(k,n)
local m=a.year()for B,t in ipairs(nt)do
if m>=t[2]and(t[1]=='rail'or not n.d[t[1]])then
local an,eb,c=GC(k,t)if an then return t,an,eb,c end
end
end
end
zOo[51]=function(c,t)if c.big and c.big[t[1]]then return d(-12583)end
if a.year()<t[2]then return a.F(d(-12584),t[2])end
if y.scan(c).res<t[7]then return a.F(d(-12585),t[7])end
if t[8]=='rail'and not y.rail(c)then return d(-12586)end
end
zOo[52]=function()local q=a.st
local c=a.Hero.town()local k=kn(c)local n=ac(k)local bx,bY=bj.stateAcc(c)local Y=q.civ and q.civ.of
local rQ=Y and Y.c==c.id and q.hero.town==c.id
local e={{'h',d(-12587)}}e[#e+1]={'t',d(-12588)}e[#e+1]={'r',d(-970),J.natName(k)}
e[#e+1]={'r',d(-8155),n.r..'%'}e[#e+1]={'r',d(-12589),bj.tax(c)..'%'}if bY then
e[#e+1]={'r',d(-12590),bY.state>=0 and au(bY.state)or d(-12591)..au(-bY.state)}
if n.li then e[#e+1]={'s',a.F(d(-12592),au(n.li*100),au(n.lo*100))}end
e[#e+1]={'s',d(-12593)}end
e[#e+1]={'h',d(-12594)}if n.c then
local r=c3:get('n_'..n.c[1])local _=q.towns[n.c[4]]e[#e+1]={'note',a.F(d(-12595),G(r[1])..(n.c[1]=='rail'and _ and' — '..y.name(_)or''),n.c[2],au(n.c[3]))}
end
for B,t in ipairs(nt)do
if n.d[t[1]]then
local p=n.q and n.q[t[1]]or 10
e[#e+1]={'s',a.F(d(-12596),G(c3:get('n_'..t[1])[1]),n.d[t[1]],p,p<4 and d(-12597)or'')}
end
end
local t,an,B,_=vc(k,n)if t and not n.c then
local r=c3:get('n_'..t[1])e[#e+1]={'s',a.F(d(-12598),G(r[1]),a.F(G(r[2]),_ and y.name(_)or''),au(an))}
end
e[#e+1]={'h',a.F(d(-12599),y.name(c))}e[#e+1]={'r',d(-12600),au(c.gov)}if c.bw then
e[#e+1]={'note',a.F(d(-12595),G(c3:get('t_'..c.bw[1])[1]),c.bw[2],au(c.bw[3]))}
end
for B,t in ipairs(mj)do
local r=c3:get('t_'..t[1])local aP=BY(c,t)if not(aP and a.year()<t[2])then
local an,eb=qf(c,t)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aP then
local p=c.big and c.big[t[1]]and(c.bq and c.bq[t[1]]or 10)e[#e+1]={'s',a.cap(aP)..(p and a.F(d(-12601),c.big[t[1]],p,au(qf(c,t)//1500))..(p<4 and d(-12602)or'')or'.')}
else
e[#e+1]={'r',d(-12603),a.F(d(-12604),au(an),eb)}if rQ then
local eh=c.bw and d(-12605)or c.gov<an and d(-12606)or nil
e[#e+1]={'b',d(-12607),function()BX(c,t)a.note(a.F(d(-12608),G(r[1])))end,nil,eh}end
end
end
end
if not rQ then e[#e+1]={'s',d(-12609)}end
return e
end
end
do
local a,av,ck,d7,ei,s,zZz=Sim.coldEnv[5647]()
zOo[53]=function(h,m,r,j,k,ex,e9,hp)
if k<2 then return end
local _=h+(r-1)*(a.clamp(j,1,k)-1)//(k-1)if _>h then ck(h,m+12,_-h,5)end
zZz.u0:rect(h,m+12,r,5)local kk=k>21 and 21 or k
for g=1,kk do local c=h+(r-1)*(g-1)//(kk-1);zZz.u0:line(c,m+19,c,m+24)end
ck(_-9,m,19,29);s.paper(_-7,m+2,15,25)
for g=-3,3,3 do zZz.u0:line(_+g,m+7,_+g,m+21)end
av(h-4,m+30,ex,16);av(h+r+4-ei(e9,16),m+30,e9,16)local a1=math.max(0,h-14)d7(a1,m-8,math.min(479,h+r+14)-a1,52,function(ct)hp(a.clamp(((ct-h)*(k-1)+(r-1)//2)//(r-1)+1,1,k))end)end
end
do
local CL,H8,V,W,a,bb,cr,d,dp,iF,jD,lt,no,s,sZ,zZz=Sim.coldEnv[5654]()
zOo[54]=function(h,m,r,b)zZz.u0:rect(h,m,r,b);zZz.u0:rect(h+3,m+3,r-6,b-6)
local H,gC=a.W.sizeOf(V.size),V.nations
local g=({0.55,0.75,0.95})[V.size]local bl,bA=h+r//2,m+b//2-6
local hn,oq=(r//2-14)*g,(b//2-18)*g
local function gi(i,Hp)local k=math.floor(i)%20
local n=(sZ[k+1]+(sZ[(k+1)%20+1]-sZ[k+1])*(i-math.floor(i)))/100*Hp
local c=i*math.pi/10
return math.floor(bl+hn*n*math.cos(c)+0.5),math.floor(bA+oq*n*math.sin(c)+0.5)end
for t=1,3 do
local ao={}for i=0,20 do local az,w=gi(i,1+(t-1)*4/hn);ao[#ao+1],ao[#ao+2]=az,w end
if t==1 then zZz.u0:polyline(ao)else for i=t,19,2 do zZz.u0:line(ao[i*2-1],ao[i*2],ao[i*2+1],ao[i*2+2])end end
end
if gC>1 then
for C=1,gC do
local i=(C-0.5)*20/gC
for p=1,9,2 do
local aS,be=gi(i,0.1+p*0.09);local IM,IS=gi(i,0.1+(p+1)*0.09)zZz.u0:line(aS,be,IM,IS)end
end
end
for c=1,H[3]do
local o=(c-1)%gC
local x=((c-1)//gC*0.618+0.21)%1
local az,w=gi((o-0.5+0.15+x*0.7)*20/gC,0.3+0.55*((c*0.414+0.1)%1))
if c<=gC then s.fill(az-3,w-3,7,7);s.paper(az-1,w-1,3,3)else s.fill(az-1,w-1,3,3)end
end
local b3=H[1]*a.W.KM
local kN=math.floor(50*hn*2/b3+0.5)s.fill(h+10,m+b-14,kN,3);zZz.u0:line(h+10,m+b-18,h+10,m+b-11);zZz.u0:line(h+10+kN,m+b-18,h+10+kN,m+b-11)s.text(h+16+kN,m+b-24,d(-1042),14)
end
zOo[55]=function()return bb(function()V.year=W(V.year,lt,no)dp(d(-1043))H8(8,68,184,124)local hH;for B,t in ipairs(CL)do if V.year<t[1]then hH=a.T(t[2]);break end end
for g,aF in ipairs(s.wrap(hH,18,264))do if g<=3 then s.text(204,74+(g-1)*24,aF,18)end end
local H=a.W.sizeOf(V.size)s.text(204,150,s.pick(268,16,a.F(d(-1044),H[3],H[1]*a.W.KM,H[2]*a.W.KM),a.F(d(-1045),H[3],H[1]*a.W.KM,H[2]*a.W.KM)),16)
s.text(204,172,({d(-1046),d(-1047),d(-1048)})[V.size],16)s.text(14,206,d(-1049),19);s.bold(168,205,tostring(V.year),20)
jD(92,236,296,V.year-lt+1,no-lt+1,tostring(lt),tostring(no),function(g)V.year=lt+g-1 end)cr(8,226,60,50,'-1',function()V.year=math.max(lt,V.year-1)end)cr(412,226,60,50,'+1',function()V.year=math.min(no,V.year+1)end)s.text(14,300,d(-1050),19);s.bold(168,299,tostring(V.nations),20)
jD(26,330,428,V.nations,6,'1','6',function(g)V.nations=g end)s.text(14,388,d(-1051),16)iF(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1052),19);s.bold(168,428,V.code==''and d(-1053)or V.code,20)
s.text(22,454,d(-1054),16)s.chevron(452,451)local tq={d(-1055),d(-1056),d(-1057)}s.text(14,500,d(-1058),19);s.bold(168,499,tq[V.size],20)
jD(26,530,428,V.size,3,tq[1],tq[3],function(g)V.size=g end)cr(8,722,148,66,d(-772),function()s.back()end)local uZ={d(-1059),d(-1060),d(-1061)}local mK=V.level or 2
s.bold(14,590,d(-1062),19)
for j=1,3 do
s.btn(8+(j-1)*156,618,150,48,uZ[j],function()V.level=j end,false,mK==j)end
s.text(14,679,mK==1 and d(-1063)or mK==3 and d(-1064)
or d(-1065),16)cr(164,722,308,66,d(-1066),s.link('origin'),true)end)end
end
do
local BA,Dl,F3,Gi,Gj,Gk,Gl,Gm,J,a,bh,lu,mh,ss,zZz=Sim.coldEnv[5635]()
zOo[56]=function(k)k=mh[k]and k or 3
J.w,J.h,J.TOWNS,J.n=mh[k][1],mh[k][2],mh[k][3],k
return k
end
zOo[57]=function(cm,c9,pL)local q={v=3,sz=J.n or 3,seed=cm,y0=c9,day=0,min=0,rng=cm%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
a.st,J.own,J.graph,J.riv,J.nets,zZz.db2=q,nil,nil,nil,nil,nil
local cn,z,ic,bF,bB=0,0,{},0,{}return function()if cn==0 then
local kd,a3,u3=Gi(q)Gl(q,kd)kd=nil
a.collect()local _=ss(q,a3,u3)local dx={}for j=1,#q.land do dx[j]=q.land:sub(j,j)end
for k,dC in ipairs(_)do
q.towns[k]={id=k,n=(bh(cm,3)+k-1)%#lu+1,rank=Dl[k]or 1,cells={dC},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for g=1,36 do q.towns[k].plots[g]=0 end
for v=1,6 do local C=J.side(dC,v);if C and dx[C]=='p'and bh(cm,9,C)%3>0 then dx[C]='a'end end
end
q.land=table.concat(dx)cn=1
elseif cn==1 then
for B=1,4 do
z=z+1
local c=q.towns[z]if not c then z=0;Gj(q,bB,a.clamp(pL or 3,1,6));Gm(q,bB);bB=nil;cn=2;break end
local an=BA(q,c.cells[1])bB[z]={}for k,p in ipairs(q.towns)do bB[z][k]=an[p.cells[1]]or 100000 end
end
elseif cn==2 then
for B=1,8 do
bF=bF+1
if q.roads[bF]then F3(q,q.roads[bF],ic)else Gk(q);ic=nil;cn=3;break end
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
local J,a,ag,bh,g7,i8,iX,jj,lv,sp,y=Sim.coldEnv[5636]()
zOo[58]=function(c,j)local g,f=y.at(c,j)if not g then return y.land(c)end
local bk=jj(f)if bk==0 then return y.land(c)*4//5 end
local w=ag.cost(g)*(30+bk*7)//100
if i8(f)==lv then w=w*3//5 end
return w+y.land(c)end
zOo[59]=function(c,j)return ag.cost((y.at(c,j)))//25 end
zOo[60]=function(c,j)local g,f=y.at(c,j)if not g or i8(f)~=g7 or jj(f)<3 then return 0 end
local gf=a.px(ag.cost(g))//500
if g.cap>0 then return gf*iX(f)//g.cap end
local B,t,C=y.labour(c)return C>0 and gf*t//C or 0
end
zOo[61]=function(c,Q,ae)local b=a.st.hero
for j=#c.plots,1,-1 do
local f=c.plots[j]if f&63==Q and i8(f)==g7 and y.ownerOf(f)~=2 and(not ae or iX(f)==0)and not(b and b.town==c.id and b.home and b.home.plot==j)then return j end
end
end
zOo[62]=function(c)local q=a.st
local b=q.hero
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]if g and i8(f)==g7 then
local bk,aU=jj(f),y.ownerOf(f)local n=bh(q.seed,a.year(),c.id*1000+j,31)%100
local ci=aU==2 or b and(b.home and b.home.town==c.id and b.home.plot==j or b.job and b.job.town==c.id and b.job.plot==j)local cz=g.pub and a.Civic and a.Civic.keep and a.Civic.keep(c,g)local wp=cz and a.clamp(60-cz*30//100,15,60)or 30
if y.wear then wp=wp*y.wear(c,j)//100 end
if n<wp and bk>1 then bk=bk-1
elseif n<6 and bk==1 and not ci and(y.scan(c).n[f&63]or 0)>1 then y.close(c,j,'worn');bk=nil end
if bk and aU~=2 and bk<=6 and not(cz and cz<100)then
local aB=g.pub and'gov'or g.cap>0 and'folk'or'biz'local bM=y.fix(c,j)
if c[aB]>=bM*6 then a.pay({c.id,aB},'world',bM*2,'repair');bk=bk+2 end
end
if bk and bk~=jj(c.plots[j])then c.plots[j]=sp(c.plots[j],bk);y.touch(c)end
end
end
local n=bh(q.seed,a.year(),c.id,11)%100
local o=y.scan(c)local bK=o.res
if n<12 then
local z=(bK>=3000 and a.year()>=1925)and'plant'or(bK>=900 or bK>=400 and y.rail(c))and'factory'or bK>=100 and'workshop'or'farm'if z=='farm'and J.around(c,'p')==0 then return end
local lE=y.build(c,ag.by[z])if not lE and z~='farm'and z~='workshop'then
local cY=ag.by[z=='plant'and'factory'or'workshop']for j=#c.plots,1,-1 do
local f=c.plots[j]if not lE and f&63==cY and i8(f)==g7 and y.ownerOf(f)==0 and not(a.st.hero and a.st.hero.job and a.st.hero.job.town==c.id and a.st.hero.job.plot==j)then
c.plots[j]=sp(f-cY+ag.by[z],10);y.touch(c);lE=true
end
end
end
if lE then
a.pay({c.id,'biz'},'world',y.cost(c,ag.list[ag.by[z]]),'build')a.news({'020','020'},c.id,y.pair(c),ag.list[ag.by[z]].name)end
elseif n<18 then
local O={}for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]local Fd=(g and g.tags or''):find('food',1,true)and#y.find(c,'food')<2
if g and g.cat=='prod'and i8(f)==g7 and y.ownerOf(f)~=2 and not Fd then O[#O+1]=j end
end
if#O>1 then
local j=O[bh(q.seed,a.year(),c.id,12)%#O+1]local g=y.at(c,j)a.news({'021','021'},c.id,y.pair(c),g.name)y.close(c,j,'bust')end
end
end
end
Sim.ov=zOo error('',0)
