local zOo={}
do
local E,J,a,kh,w=Sim.coldEnv[5893]()
zOo[1]=function(b,f2)local q,c0,R=a.st,J.reach(b.id),{}for z,p in ipairs(q.towns)do
if z~=b.id and c0[z]then
local oZ=E.vacancies(p)if#oZ>0 then R[#R+1]={id=z,n=#oZ,mins=c0[z],vac=oZ}end
end
end
table.sort(R,function(i,o)if i.n~=o.n then return i.n>o.n end return i.id<o.id end)for k=#R,f2+1,-1 do R[k]=nil end
for C,u in ipairs(R)do
for C,y in ipairs(u.vac)do if not E.unfit(y.tier,q.towns[u.id],y.plot)and(not u.best or y.tier>u.best.tier)then u.best=y end end
u.best,u.vac=u.best or u.vac[1],nil
end
return R
end
zOo[2]=function(b,y)return b.id*10000+y.plot*10+y.tier end
zOo[14]=function()local c=a.st.hero
local cV=c.traits
if not cV or c.shifts>=156 then return 0 end
return((cV.scar and(c.dress or 0)<=50)and 15 or 0)+(cV.record and 15 or 0)+((a.BodyParts and a.BodyParts.works(c,'ears')>=2 and not(c.things and c.things[16]))and 10 or 0)
end
zOo[41]=function(q)local c=q.hero
local ax=c and c.tried
if not ax then return end
for f in pairs(ax)do
if f<10000 then
local e3={}for k,y in pairs(ax)do e3[k<10000 and c.town*10000+k or k]=y end
c.tried=e3
break
end
end
end
zOo[42]=function(f,bJ)for o in f.tiers:gmatch('%d')do if tonumber(o)>bJ then return tonumber(o)end end
end
zOo[43]=function(b,j,bJ)local c=a.st.hero
c.job={town=b.id,plot=j,tier=bJ,since=a.st.day,due=0,miss=0,asked=0}if a.Bio then a.Bio.post(c)end
end
zOo[44]=function(b,f)return{b.id,f and f.pub and'gov'or'biz'}end
zOo[45]=function(c)local B=c.job
if not B then return end
local b=a.st.towns[B.town]local f=w.at(b,B.plot)return kh(b,f),f,b
end
zOo[46]=function()local c=a.st.hero
local cS,f,b=E.employer(c)
if cS then return cS,E.pay(b,c.job.tier,c.job.plot),b,f end
end
zOo[47]=function(b,bn,cj)a.pay(kh(b,w.at(b,bn)),'hero',cj,'wages')local o,k,fF=E.tax(b,cj)a.pay('hero',{b.id,'gov'},o,'tax')if fF then a.pay('hero',fF,k,'state')end
return cj-o-k,o+k
end
zOo[48]=function(S)if not S or S.due<=0 then return end
local fB,iW=E.wage(a.st.towns[S.town],S.plot,S.due)S.due=0
return fB,iW
end
zOo[49]=function(bB)local c=a.st.hero
E.settle(c.job)c.job=nil
a.news(bB,c.town)
a.note(a.T(bB))end
zOo[50]=function()local q,c=a.st,a.st.hero
for C,b in ipairs(q.towns)do w.year(b)end
if c.bank>0 then
a.pay('world','bank',c.bank//50,'interest')end
local i=E.age()
if i>=60 then
local aY=(i-58)*(i-58)//4
if a.rnd(1000)<=a.risk(aY)then c.health=0;c.hurt={age=100}end
end
if a.People then a.People.year()end
a.fire('year')a.news({'02h','02h'},0,a.year(),i)end
zOo[51]=function()
local c=a.st.hero
if c.dead then return end
local fM,f2='ill',0
for f,y in pairs(c.hurt)do if y>f2 or y==f2 and y>0 and f<fM then fM,f2=f,y end end
c.dead={cause=fM,age=E.age(),day=a.st.day,town=c.town}end
end
do
local E,J,T,a,af,d,et,oe,w=Sim.coldEnv[5899]()
zOo[3]=function(c,b,j,h)local cs
for C,y in ipairs(E.vacancies(b))do if y.plot==h.plot and y.tier==h.tier then cs=true end end
if not cs then return d(-612)end
if a.st.civ and a.st.civ.of then return d(-613)end
if c.job and c.job.town==b.id and c.job.plot==h.plot and c.job.tier==h.tier then return d(-614)end
if c.tried[E.vacancyKey(b,h)]then return d(-615)end
return E.unfit(h.tier,b,h.plot)end
zOo[16]=function(c,b,j,h)local r,C,B=w.labour(b)local ev=a.Self.regard(b)*6+(B>r and 90 or 55)-(h.tier-1)*15+c.skill//3-(c.clean<30 and 30 or 0)+((c.dress or 0)>50 and 15 or 0)+E.q(5)*4+E.q(6)*2-E.marked()+(c.hasRec and 10 or 0)
+a.Rep.hire(b,h.plot)if a.rnd(100)>ev then
c.tried[E.vacancyKey(b,h)]=true
return d(-616)end
if c.job then E.lose({'09f','09f'})end
E.hire(b,h.plot,h.tier)
return a.F(d(-618),a.T(w.at(b,h.plot).name),a.T(af.tier[h.tier].name),a.money(E.pay(b,h.tier,h.plot)))
end
zOo[57]=function(c)if c.skill<30 then c.skill=c.skill+1 end;return d(-493)end
zOo[58]=function(c)if c.ill then c.ill=nil;E.fx({health=6});return d(-507)end
E.fx({health=10});return d(-508)end
zOo[59]=function(c)c.ill=nil
for C=1,5 do
if c.dead then break end
E.fx({food=40,health=5});E.night('ward')end
return d(-511)end
zOo[60]=function(c,b,j,h)a.pay('hero','bank',h,'deposit');return a.F(d(-522),a.money(c.bank))end
zOo[61]=function(c,b,j,h)if(h or 0)<=0 or c.bank<h then return d(-524)end end
zOo[62]=function(c,b,j,h)a.pay('bank','hero',h,'deposit');return a.F(d(-525),a.money(c.bank))end
zOo[63]=function(c)c.paper=a.st.day//7;return d(-527)end
zOo[64]=function(c,b,j,g)if not g or not g.rel then return d(-532)end
if g.town==b.id then return d(-533)end
if not w.has(a.st.towns[g.town],'mail')then return d(-534)end
if g.last==a.st.day then return d(-535)end
end
zOo[65]=function(c,b,j,g)g.rel=a.clamp(g.rel+3,0,100);g.last=a.st.day;return a.F(d(-536),a.People.name(g))end
zOo[66]=function(c)if a.weekday()==7 then return d(-539)end
if c.ill then return d(-540)end
if c.clean<10 then return d(-541)end
end
zOo[67]=function(c,b)local S=c.job
local f=w.at(b,S.plot)S.due=S.due+(a.Work and a.Work.shiftPay(c,S)or E.pay(b,S.tier,S.plot)//6)c.did.shift=a.st.day
c.shifts=c.shifts+1
if a.Story then a.Story.shift(b.id)end
if c.skill<af.tier[S.tier].top and c.mood>=15 and c.shifts%((8-E.q(3))*S.tier)==0 then c.skill=c.skill+1 end
E.fx({food=-10,mood=-2,clean=-5})if f.risk and a.rnd(10000)<=a.risk(f.risk*2)then
E.fx({health=-25},'work')a.news({'08U','08U'},c.town)return d(-543)
end
return a.F(d(-544),a.money(S.due))end
zOo[68]=function(c,b,j)local f,r=w.at(b,j),T.season(b,j)local k=T.ODD*r[5]//100
a.pay({b.id,f.pub and'gov'or'biz'},'hero',k,'wages')
E.fx({food=r[6]-6,mood=r[7],clean=-5})c.stock=c.stock+r[8]local n=a.T(r[3])..'. '..a.T(r[4])..' '..a.F(d(-580),a.money(k))..(r[8]>0 and a.F(d(-581),r[8])or'')if(r[9]or 0)>0 and a.rnd(100)<=r[9]then E.fx({health=-7},'work');n=n..d(-582)end
return n
end
zOo[69]=function(k)a.Self.fame(a.st.hero.town,k)end
zOo[70]=function()if a.Echo and a.rnd(100)<=22 then a.Echo.push(({'lx_soup','lx_glove','lx_twin','lx_tip'})[a.rnd(4)],{})end end
zOo[71]=function()oe(3);et();return a.T(({{'098','098'},{'099','099'}})[a.rnd(2)])end
zOo[72]=function(c)et()if a.rnd(100)<=13+a.Hero.q(6)*3 then a.pay('world','hero',1600*6,'win');return a.F(d(-587),a.money(9600))end
return d(-588)end
zOo[73]=function(c)if(c.oilY or-9)>a.year()-5 then return d(-592)end end
zOo[74]=function(c)c.oilY=a.year();oe(5);E.fx({mood=14});return d(-593)end
zOo[75]=function(c)oe(8);et()if a.rnd(100)<=8 then E.fx({health=-12},'road');return d(-595)end
E.fx({mood=26});return d(-596)end
zOo[76]=function(c,b)if not c.home.own or c.home.flat then return d(-598)end
if(c.ballD or-99)>a.st.day-60 then return d(-599)end
end
zOo[77]=function(c,b)c.ballD=a.st.day;oe(15);E.fx({mood=24});et()for C,g in ipairs(c.pp)do if g.town==b.id then g.rel=math.min(100,g.rel+6)end end
return d(-600)
end
zOo[78]=function(c,b)if c.font and c.font[b.id]then return d(-602)end end
zOo[79]=function(c,b)c.font=c.font or{};c.font[b.id]=a.year();oe(40);E.fx({mood=30})a.news({'09R','09R'},b.id,E.name(c))return d(-604)
end
zOo[80]=function(c)local A=a.month();if A<5 or A>6 then return d(-608)end;if c.dacha==a.year()then return d(-609)end end
zOo[81]=function(c,b)local S=c.job
local f=w.at(b,S.plot)local d1=E.nextTier(f,S.tier)if not d1 then return d(-620)end
if a.st.day-S.asked<28 and S.asked>0 then return d(-621)end
return E.unfit(d1,b,S.plot)end
zOo[82]=function(c,b)local S=c.job
local f=w.at(b,S.plot)local d1=E.nextTier(f,S.tier)
S.asked=a.st.day
if a.rnd(100)>25+(c.skill-af.tier[d1].skill)+a.Self.regard(b)*5+a.Perks.bonus('work')+a.Rep.hire(b,S.plot)//2+a.Check.q(10)*3+(a.Career and a.Career.support(c)or 0)then return d(-622)end
S.tier=d1
a.Check.cnt('promo')return a.F(d(-623),a.T(af.tier[d1].name),a.money(E.pay(b,d1,S.plot)))end
zOo[83]=function()E.lose({'09n','09n'});return d(-625)end
zOo[84]=function(b,j,k)return w.rentAt(b,j)*k//4 end
zOo[85]=function(c)local ac=c.home
if not(ac and ac.flat)then return 0 end
local b=a.st.towns[ac.town]local K=w.at(b,ac.plot)and T.flatPrice(b,ac.plot,ac.flat)*4//5 or 0
if K>0 then a.pay({b.id,'biz'},'hero',K,'sale')end
c.home=nil
return K
end
zOo[86]=function(c,b,j,h)local f=w.at(b,h)a.pay('hero',{b.id,'biz'},w.rentAt(b,h),'rent')T.sellFlat(c)c.home={town=b.id,plot=h,rent=true,owe=0}return a.F(d(-631),a.T(f.name),a.money(w.rentAt(b,h)))
end
zOo[87]=function(c,b,j,h)local f,g=w.at(b,h)a.pay('hero',{b.id,'biz'},w.price(b,h),'house')b.plots[h]=g|2<<16
w.touch(b)T.sellFlat(c)c.home={town=b.id,plot=h,own=true}return a.F(d(-637),a.T(f.name))
end
zOo[88]=function(c)if not c.home.own then return d(-639)end end
zOo[89]=function(c,b)local f,g=w.at(b,c.home.plot)
local K=w.price(b,c.home.plot)*4//5
a.pay({b.id,'biz'},'hero',K,'house')b.plots[c.home.plot]=g&~(3<<16)w.touch(b)c.home=nil
return a.F(d(-640),a.money(K))end
zOo[90]=function(c,b,j,h)local f,g=w.at(b,h)a.pay('hero',{b.id,f.cap>0 and'folk'or'biz'},w.price(b,h),'house')b.plots[h]=g|2<<16
w.touch(b)
return a.F(d(-654),a.T(f.name))end
zOo[91]=function(c,b,j,h)local f,g=w.at(b,h or 0)if not f or w.ownerOf(g)~=2 then return d(-656)end
if c.home and c.home.town==b.id and c.home.plot==h then return d(-657)end
end
zOo[92]=function(c,b,j,h)local K=w.price(b,h)*4//5
a.pay({b.id,'biz'},'hero',K,'house')b.plots[h]=b.plots[h]&~(3<<16)w.touch(b)return a.F(d(-658),a.money(K))end
zOo[93]=function(c,b,j,h)local f,g
if h then f,g=w.at(b,h)end
if not(f and f.cap>0 and w.ownerOf(g)==2)then h=T.ownHome(b)end
if not h then return d(-660)end
if c.home and c.home.town==b.id and c.home.plot==h then return d(-629)end
if not w.isOpen(b,h)then return d(-661)end
end
zOo[94]=function(c,b,j,h)local f,g
if h then f,g=w.at(b,h)end
if not(f and f.cap>0 and w.ownerOf(g)==2)then h=T.ownHome(b)end
T.sellFlat(c)c.home={town=b.id,plot=h,own=true}
return d(-662)end
zOo[95]=function(c,b,j,h)local bs
for C,l in ipairs(J.roadsOf(b.id))do if l[1]==h.to or l[2]==h.to then bs=l end end
if not bs then return d(-670)end
local aG,dd,gS=J.leg(bs,h.mode)if not aG then return d(-671)end
if a.st.min+aG>a.DAY then return d(-672)end
if c.cash<dd then return a.F(d(-256),a.money(dd))end
gS=E.tire(gS,not h.mode.tag)
if c.energy<gS then return d(-673)end
end
zOo[96]=function(c,b,j,h)local bs
for C,l in ipairs(J.roadsOf(b.id))do if l[1]==h.to or l[2]==h.to then bs=l end end
local aG,dd,gS=J.leg(bs,h.mode)a.st.min=a.st.min+aG
if dd>0 then a.pay('hero',h.mode.tag and{b.id,'gov'}or{b.id,'folk'},dd,'fare')end
c.energy=c.energy-E.tire(gS,not h.mode.tag)E.fx({food=-aG//40})c.town=h.to
c.seen[h.to]=true
return a.F(d(-674),w.name(a.st.towns[h.to]),a.span(aG))
end
end
do
local G,eM=Sim.coldEnv[5920]()
zOo[4]=function(z)return G(eM:get('craft')[z])end
end
do
local E,EM,FL,G,O,T,a,af,ag,aq,bM,d,eF,gA,iD,iS,iq,jI,qx,r0,rX,s,u9,w,x_,xz,yO,zZz=Sim.coldEnv[5921]()
zOo[5]=function(y)if type(y)=='string'then return d(y,y)end return G(y)end
zOo[6]=function(b,bn,bJ)local f=w.at(b,bn)return O.postName(f and f.id,bn,bJ,a.year())end
zOo[7]=function(z,bn,bJ,cY)local l=z and rX:get(z)local P=l and l[5+bJ]if not P then return a.cap(G(af.tier[bJ].name))end
if l.was and bJ==2 and cY<1912 then return r0(l.was)end
return r0(P[bn%#P+1])end
zOo[8]=function(l)return l and a.Body.craftName(l[1])or d(-976)end
zOo[9]=function(c,b,j,h)if c.mayor then return d(-4928)end
if c.jail then return d(-4929)end
local f=w.at(b,h.plot)if f and c.traits and c.traits.record and(f.id=='court'or f.id=='bank'or f.id=='police'or f.id=='townhall')and a.st.day-(c.freed or c.day0)<1008 then
return d(-4930)
end
return qx(c,b,j,h)end
zOo[10]=function(z,j,h,aU,eY)
local i=T.by[z]return{'b',aU or G(i.name),function()T.run(i,j,h);iD()end,eY,(T.can(i,j,h))}end
zOo[11]=function()return s.tabs({d(-5037),d(-5038),d(-5039),d(-5040)},zZz.b53,function(j)zZz.b53=j end)end
zOo[12]=function(e,b,f2)local q=a.st
local R=E.leads(b,f2)for C,u in ipairs(R)do
local p,ar=q.towns[u.id],u.best
e[#e+1]={'s',w.name(p)..d(-5041)..a.span(u.mins)..' · '..G(w.at(p,ar.plot).name)..d(-5042)..u.n}
e[#e+1]={'b',O.title(p,ar.plot,ar.tier),function()s.go('trip',u.id)end,aq(jI(a.st.hero,{town=p.id,plot=ar.plot,tier=ar.tier}))..d(-818)}end
if#R==0 then e[#e+1]={'t',d(-5043)}end
return e
end
zOo[13]=function()local q,c,b,r=a.st,a.st.hero,E.town(),bM()local e={{'h',d(-919)},iq()}if zZz.b53==4 then
e[3]={'t',d(-5044)}if c.paper~=q.day//7 then
e[4]={'s',d(-5045)}e[5]=T.by.paper and eF('paper')or{'b',d(-5046),s.link('press')}return e
end
return x_(e,b,15)end
local S=c.job
if S then
local h2=q.towns[S.town]
local l,f=iS(h2,S.plot)local dC=yO(c,S.tier)e[#e+1]={'t',O.title(h2,S.plot,S.tier)..' · '..(S.tier==4 and d(-5047)or S.tier==3 and d(-5048)or S.tier==2 and d(-5049)or d(-5050))}
e[#e+1]={'s',G(f.name)..(h2~=b and', '..w.name(h2)or'')..' · '..aq(jI(c,S))..d(-818)..(dC>0 and' (+'..dC..'%)'or'')}e[#e+1]={'s',gA(l)..': '..c.skill..'/100 · '..ag(d(-5051),S.wn or 0,aq(S.due),S.miss)}
e[#e+1]=eF('shift')e[#e+1]={'g',{d(-5052),s.link('career')},{d(-5053),s.link('team')}}e[#e+1]={'b',d(-5054),s.link('trade_skill')}if r.run or O.mode()then e[#e+1]={'b',r.run and d(-5055)or O.mode()=='call'and d(-5056)or d(-5022),s.link('run')}end
if l and h2==b then e[#e+1]={'b',(q.day-r.hl>=7 or r.hc)and d(-4908)or d(-5057),O.hard,nil,xz()}end
local d1=E.nextTier(f,S.tier)if d1 and h2==b then e[#e+1]=eF('raise',nil,nil,d(-5058)..O.title(h2,S.plot,d1),aq(jI(c,{town=h2.id,plot=S.plot,tier=d1,plus=S.plus}))..d(-818))end
if r.trip then e[#e+1]={'b',d(-4980),s.link('mission')}end
e[#e+1]={'g',{d(-5059),s.link('week_plan')},{d(-5060),function()s.ask(d(-5061),d(-5062),d(-5063),function()return(select(2,T.run(T.by.quit)))end)end}}
elseif q.civ and q.civ.of and q.towns[q.civ.of.c]then
local X=q.civ.of
e[#e+1]={'t',E.post(c)..d(-5064)}e[#e+1]={'s',ag(d(-5065),aq(a.Civic.salary(q.towns[X.c])),X.left)}
e[#e+1]={'b',d(-5066),s.link('office')}return e
else
e[#e+1]={'t',ag(d(-5067),G(af.edu[c.edu+1]),c.skill)}end
e[#e+1]={'gap',6}local oZ,im=E.vacancies(b),0
for C,y in ipairs(oZ)do
local l,f=iS(b,y.plot)local fA=y.tier>=3 and 1 or l and l[2]or 2
if(f.cat=='civic'and f.pub and 3 or(y.tier>=3 or fA==1)and 2 or 1)==zZz.b53 then
im=im+1
e[#e+1]={'s',G(f.name)..' · '..(fA==3 and d(-5068)or fA==2 and d(-5069)or d(-5070))
..d(-5071)..G(af.edu[af.tier[y.tier].edu+1])..' · '..gA(l)}e[#e+1]=eF('apply',nil,y,O.title(b,y.plot,y.tier),aq(jI(c,{town=b.id,plot=y.plot,tier=y.tier}))..d(-818))end
end
if im<=1 then
e[#e+1]={'t',im==0 and d(-5072)
or d(-5073)}x_(e,b,2)end
e[#e+1]={'b',d(-5074),s.link('gigs')}return e
end
zOo[19]=function()if a.st.hero.dead then a.forget();s.home('dead');return true end end
zOo[20]=function(c,b,j,h)local n=EM(c,b,j,h)local S=c.job
if S and S.since==a.st.day and S.plot==h.plot and S.tier==h.tier and S.due==0 then
return ag(d(-4931),O.title(b,h.plot,h.tier),G(w.at(b,h.plot).name),aq(jI(c,S)))
elseif c.tried[E.vacancyKey(b,h)]then
local uG=not c.hasRec and d(-4932)or c.shifts<72 and d(-4933)or d(-4934)if(c.dress or 0)<=50 then uG=uG..d(-4935)end
return n..' '..uG..'.'end
return n
end
zOo[23]=function(t,h,m,r)local l=zZz.cD0
local n,bb,bp=l.s,h+r//2,m+78
local function ad(j,qM)return bb+u9[j%16+1]*qM//64,bp+u9[(j+12)%16+1]*qM//64 end
local function eg(qM)local g={}
for j=0,16 do g[#g+1],g[#g+2]=ad(j,qM)end
t:polyline(g)end
if l.t then s.mid(h,r,m,l.t,17)end
if n==0 then
for u=-1,1,2 do
local i,j,D=bb+u*40,bb+u*9,bb+u*78
for f=0,4 do t:line(i-24,bp-40+f*18+u*3,i+24,bp-40+f*18+u*3)end
t:polyline({D,bp-60+u*4,j+u*4,bp-60-u*4,j-4,bp-40,j+5,bp-22,j-5,bp-4,j+6,bp+14,j-4,bp+32,j+3,bp+54,D,bp+58+u*4,D,bp-60+u*4})
end
else
for p=0,4 do t:polyline({bb-19,bp-8+p,bb-6,bp+8+p,bb+22,bp-22+p})end
eg(33);eg(37)if n==3 then eg(42)end
for j=0,15 do
if j~=4 and j~=12 then
if n>=2 then
local b6,ch=ad(j,52)local ba,a8=ad(j+(j>4 and j<12 and 1 or-1),60)local b3,b7=(a8-ch)//4,(b6-ba)//4
t:polyline({b6,ch,(b6+ba)//2+b3,(ch+a8)//2+b7,ba,a8,(b6+ba)//2-b3,(ch+a8)//2-b7,b6,ch})
end
if n==3 and(j>6 and j<15 or j<2)then local b6,ch=ad(j,68);local ba,a8=ad(j,76);t:line(b6,ch,ba,a8)end
end
end
for u=-1,1,2 do t:polyline({bb+u*4,bp+36,bb+u*22,bp+32,bb+u*34,bp+70,bb+u*23,bp+64,bb+u*17,bp+74,bb+u*4,bp+36})end
end
s.mid(h,r,m+160,l.k=='run'and''or n==0 and d(-5033)or n==1 and d(-5034)or n==2 and d(-5035)or d(-5036),26,true)
end
zOo[24]=function()local l=zZz.cD0
local e={}if l then e[1]={'img',196,FL};e[2]={'t',l.g}else e[1]={'h',d(-919)}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-1056),function()zZz.cD0=nil;s.back()end}return e
end
end
do
local a,dG=Sim.coldEnv[5898]()
zOo[15]=function(b,bn)local t=dG.at(b,bn)local k=(t and dG.get(t)//5 or 0)-(a.Bio and a.Bio.penalty(a.st.hero,b)or 0)
if a.Memory and a.Memory.atPlot then k=k+a.Memory.atPlot(b,bn)end
return k
end
end
do
local Cb,E,L,a,aQ,d,eP,i7,jL=Sim.coldEnv[5919]()
zOo[17]=function(M)local k=0
for z in pairs(i7())do
if z>=18 and aQ(z)>0 then local y=jL:get(z)[M];k=k+(y==true and 1 or y or 0)end
end
return L(k,30)end
zOo[18]=function(c,b,j,h)local F=Cb(c,b,j,h)
if c.tried[E.vacancyKey(b,h)]and a.rnd(100)<=eP.bonus('job')*3 then
c.tried[E.vacancyKey(b,h)]=nil
F=F..' '..d(-3973)end
return F
end
end
do
zOo[21]=function(c,b)return c.settled==b.id and(c.adjust or 0)>0 and((c.adjust+9)//10)or 0
end
end
do
local O,a=Sim.coldEnv[5949]()
zOo[22]=function(b,bn)local k=0
for C,g in ipairs(a.st.hero.pp)do
if g.town==b.id and g.work==bn and not g.kin then
local x=O.feel(g)if x.rs>=30 and x.rs>x.gr then k=k-25 elseif x.gr>=30 or x.tr>=50 then k=k+15 end
end
end
return k
end
end
do
local Ac,EA,Fo,G,J,N,Z,a,a1,aq,cR,d,jt,lp,m7,mp,oW,tS,w,z9=Sim.coldEnv[5935]()
zOo[25]=function(k)local bO=a1.capital({nat=k});return bO and a1.people(bO)or 0 end
zOo[26]=function(k)local ar
for C,b in ipairs(a.st.towns)do
if jt(b)==k and not b.cap and w.pop(b)>=400 and not w.rail(b)and not(a.Towns.gone and a.Towns.gone(b))and(not ar or w.pop(b)>w.pop(ar))then ar=b end
end
if not ar then return end
local bO=a1.capital(ar)local ae=bO and J.route(ar.id,bO.id,'foot')if not ae then return end
local bS=0
for C,g7 in ipairs(ae.legs)do if g7[4]~=1 then bS=bS+g7[3]end end
return ar,ae,bS
end
zOo[27]=function(k,u)if u[1]=='rail'then
local b,C,bS=Fo(k)if not b then return end
return N(50000,bS*2500)*100,20+bS//2,b
end
if u[1]=='univ'then local bO=a1.capital({nat=k});if not bO or w.count(bO,'university')>0 then return end end
return N(150000,m7(k)*u[3])*100,u[4]end
zOo[28]=function(k,l)
local m=a.year()for C,u in ipairs(mp)do
if m>=u[2]and(u[1]=='rail'or not l.d[u[1]])then
local al,dN,b=EA(k,u)if al then return u,al,dN,b end
end
end
end
zOo[29]=function(b,u)if b.big and b.big[u[1]]then return d(-10904)end
if a.year()<u[2]then return a.F(d(-10905),u[2])end
if w.scan(b).res<u[7]then return a.F(d(-10906),u[7])end
if u[8]=='rail'and not w.rail(b)then return d(-10907)end
end
zOo[30]=function()local q=a.st
local b=a.Hero.town()local k=jt(b)local l=Z(k)local bk,bO=a1.stateAcc(b)local X=q.civ and q.civ.of
local qo=X and X.c==b.id and q.hero.town==b.id
local e={{'h',d(-10908)}}e[#e+1]={'t',d(-10909)}e[#e+1]={'r',d(-957),J.natName(k)}
e[#e+1]={'r',d(-7340),l.r..'%'}e[#e+1]={'r',d(-10910),a1.tax(b)..'%'}if bO then
e[#e+1]={'r',d(-10911),bO.state>=0 and aq(bO.state)or d(-10912)..aq(-bO.state)}
if l.li then e[#e+1]={'s',a.F(d(-10913),aq(l.li*100),aq(l.lo*100))}end
e[#e+1]={'s',d(-10914)}end
e[#e+1]={'h',d(-10915)}if l.c then
local r=cR:get('n_'..l.c[1])local ad=q.towns[l.c[4]]e[#e+1]={'note',a.F(d(-10916),G(r[1])..(l.c[1]=='rail'and ad and' — '..w.name(ad)or''),l.c[2],aq(l.c[3]))}
end
for C,u in ipairs(mp)do
if l.d[u[1]]then
local p=l.q and l.q[u[1]]or 10
e[#e+1]={'s',a.F(d(-10917),G(cR:get('n_'..u[1])[1]),l.d[u[1]],p,p<4 and d(-10918)or'')}
end
end
local u,al,C,ad=tS(k,l)if u and not l.c then
local r=cR:get('n_'..u[1])e[#e+1]={'s',a.F(d(-10919),G(r[1]),a.F(G(r[2]),ad and w.name(ad)or''),aq(al))}
end
e[#e+1]={'h',a.F(d(-10920),w.name(b))}e[#e+1]={'r',d(-10921),aq(b.gov)}if b.bw then
e[#e+1]={'note',a.F(d(-10916),G(cR:get('t_'..b.bw[1])[1]),b.bw[2],aq(b.bw[3]))}
end
for C,u in ipairs(lp)do
local r=cR:get('t_'..u[1])local aL=Ac(b,u)if not(aL and a.year()<u[2])then
local al,dN=oW(b,u)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aL then
local p=b.big and b.big[u[1]]and(b.bq and b.bq[u[1]]or 10)e[#e+1]={'s',a.cap(aL)..(p and a.F(d(-10922),b.big[u[1]],p,aq(oW(b,u)//1500))..(p<4 and d(-10923)or'')or'.')}
else
e[#e+1]={'r',d(-10924),a.F(d(-10925),aq(al),dN)}if qo then
local dX=b.bw and d(-10926)or b.gov<al and d(-10927)or nil
e[#e+1]={'b',d(-10928),function()z9(b,u)a.note(a.F(d(-10929),G(r[1])))end,nil,dX}end
end
end
end
if not qo then e[#e+1]={'s',d(-10930)}end
return e
end
end
do
local a,au,cZ,dJ,gu,s,zZz=Sim.coldEnv[5903]()
zOo[31]=function(h,m,r,j,k,ee,eH,gO)if k<2 then return end
local ad=h+(r-1)*(a.clamp(j,1,k)-1)//(k-1)if ad>h then cZ(h,m+12,ad-h,5)end
zZz.t0:rect(h,m+12,r,5)local kZ=k>21 and 21 or k
for f=1,kZ do local b=h+(r-1)*(f-1)//(kZ-1);zZz.t0:line(b,m+19,b,m+24)end
cZ(ad-9,m,19,29);s.paper(ad-7,m+2,15,25)for f=-3,3,3 do zZz.t0:line(ad+f,m+7,ad+f,m+21)end
au(h-4,m+30,ee,16);au(h+r+4-gu(eH,16),m+30,eH,16)local bA=math.max(0,h-14)dJ(bA,m-8,math.min(479,h+r+14)-bA,52,function(cC)gO(a.clamp(((cC-h)*(k-1)+(r-1)//2)//(r-1)+1,1,k))end)
end
end
do
local AZ,F6,U,V,a,bc,ce,d,dx,hT,iT,kx,ml,rz,s,zZz=Sim.coldEnv[5910]()
zOo[32]=function(h,m,r,c)zZz.t0:rect(h,m,r,c);zZz.t0:rect(h+3,m+3,r-6,c-6)
local H,f4=a.W.sizeOf(U.size),U.nations
local f=({0.55,0.75,0.95})[U.size]local bb,bp=h+r//2,m+c//2-6
local gM,ni=(r//2-14)*f,(c//2-18)*f
local function fQ(i,Fn)local k=math.floor(i)%20
local l=(rz[k+1]+(rz[(k+1)%20+1]-rz[k+1])*(i-math.floor(i)))/100*Fn
local b=i*math.pi/10
return math.floor(bb+gM*l*math.cos(b)+0.5),math.floor(bp+ni*l*math.sin(b)+0.5)end
for u=1,3 do
local ao={}for i=0,20 do local aC,y=fQ(i,1+(u-1)*4/gM);ao[#ao+1],ao[#ao+2]=aC,y end
if u==1 then zZz.t0:polyline(ao)else for i=u,19,2 do zZz.t0:line(ao[i*2-1],ao[i*2],ao[i*2+1],ao[i*2+2])end end
end
if f4>1 then
for B=1,f4 do
local i=(B-0.5)*20/f4
for p=1,9,2 do
local aK,a_=fQ(i,0.1+p*0.09);local GK,GP=fQ(i,0.1+(p+1)*0.09)zZz.t0:line(aK,a_,GK,GP)end
end
end
for b=1,H[3]do
local o=(b-1)%f4
local x=((b-1)//f4*0.618+0.21)%1
local aC,y=fQ((o-0.5+0.15+x*0.7)*20/f4,0.3+0.55*((b*0.414+0.1)%1))
if b<=f4 then s.fill(aC-3,y-3,7,7);s.paper(aC-1,y-1,3,3)else s.fill(aC-1,y-1,3,3)end
end
local bS=H[1]*a.W.KM
local jX=math.floor(50*gM*2/bS+0.5)s.fill(h+10,m+c-14,jX,3);zZz.t0:line(h+10,m+c-18,h+10,m+c-11);zZz.t0:line(h+10+jX,m+c-18,h+10+jX,m+c-11)s.text(h+16+jX,m+c-24,d(-1029),14)
end
zOo[33]=function()return bc(function()U.year=V(U.year,kx,ml)dx(d(-1030))F6(8,68,184,124)local g1;for C,u in ipairs(AZ)do if U.year<u[1]then g1=a.T(u[2]);break end end
for f,az in ipairs(s.wrap(g1,18,264))do if f<=3 then s.text(204,74+(f-1)*24,az,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,a.F(d(-1031),H[3],H[1]*a.W.KM,H[2]*a.W.KM),16)s.text(204,172,({d(-1032),d(-1033),d(-1034)})[U.size],16)
s.text(14,206,d(-1035),19);s.bold(168,205,tostring(U.year),20)iT(92,236,296,U.year-kx+1,ml-kx+1,tostring(kx),tostring(ml),function(f)U.year=kx+f-1 end)ce(8,226,60,50,'-1',function()U.year=math.max(kx,U.year-1)end)ce(412,226,60,50,'+1',function()U.year=math.min(ml,U.year+1)end)
s.text(14,300,d(-1036),19);s.bold(168,299,tostring(U.nations),20)iT(26,330,428,U.nations,6,'1','6',function(f)U.nations=f end)s.text(14,388,d(-1037),16)
hT(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1038),19);s.bold(168,428,U.code==''and d(-1039)or U.code,20)s.text(22,454,d(-1040),16)
s.chevron(452,451)local rZ={d(-1041),d(-1042),d(-1043)}s.text(14,500,d(-1044),19);s.bold(168,499,rZ[U.size],20)iT(26,530,428,U.size,3,rZ[1],rZ[3],function(f)U.size=f end)ce(8,722,148,66,d(-772),function()s.back()end)
local tE={d(-1045),d(-1046),d(-1047)}local lM=U.level or 2
s.bold(14,590,d(-1048),19)for j=1,3 do
s.btn(8+(j-1)*156,618,150,48,tE[j],function()U.level=j end,false,lM==j)end
s.text(14,679,lM==1 and d(-1049)or lM==3 and d(-1050)or d(-1051),16)
ce(164,722,308,66,d(-1052),s.link('origin'),true)end)end
end
do
local Bv,D1,Eg,Eh,Ei,Ej,Ek,J,a,a6,ky,nL,q2,zM,zZz=Sim.coldEnv[5891]()
zOo[34]=function(k)k=nL[k]and k or 3
J.w,J.h,J.TOWNS,J.n=nL[k][1],nL[k][2],nL[k][3],k
return k
end
zOo[35]=function(cf,cY,ox)local q={v=3,sz=J.n or 3,seed=cf,y0=cY,day=0,min=0,rng=cf%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
a.st,J.own,J.graph,J.riv,J.nets,zZz.c01=q,nil,nil,nil,nil,nil
local cb,z,iN,bs,bx=0,0,{},0,{}return function()if cb==0 then
local jl,br,tJ=Eg(q)Ej(q,jl)jl=nil
a.collect()local ad=q2(q,br,tJ)local dZ={}for j=1,#q.land do dZ[j]=q.land:sub(j,j)end
for k,dv in ipairs(ad)do
q.towns[k]={id=k,n=(a6(cf,3)+k-1)%#ky+1,rank=Bv[k]or 1,cells={dv},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for f=1,36 do q.towns[k].plots[f]=0 end
for v=1,6 do local B=J.side(dv,v);if B and dZ[B]=='p'and a6(cf,9,B)%3>0 then dZ[B]='a'end end
end
q.land=table.concat(dZ)cb=1
elseif cb==1 then
for C=1,4 do
z=z+1
local b=q.towns[z]if not b then z=0;Eh(q,bx,a.clamp(ox or 3,1,6));Ek(q,bx);bx=nil;cb=2;break end
local al=zM(q,b.cells[1])bx[z]={}for k,p in ipairs(q.towns)do bx[z][k]=al[p.cells[1]]or 100000 end
end
elseif cb==2 then
for C=1,8 do
bs=bs+1
if q.roads[bs]then D1(q,q.roads[bs],iN)else Ei(q);iN=nil;cb=3;break end
end
else
z=z+1
if z>#q.towns then return 0 end
a.Town.found(q.towns[z])if z==#q.towns then
for C,b in ipairs(q.towns)do a.Town.week(b,true)end
q.book={}return 0
end
end
return cb<3 and#q.towns+2 or#q.towns-z
end
end
end
do
local J,a,a6,af,gx,h9,iC,ip,kz,qZ,w=Sim.coldEnv[5892]()
zOo[36]=function(b,j)local f,g=w.at(b,j)if not f then return w.land(b)end
local a2=iC(g)if a2==0 then return w.land(b)*4//5 end
local y=af.cost(f)*(30+a2*7)//100
if ip(g)==kz then y=y*3//5 end
return y+w.land(b)end
zOo[37]=function(b,j)return af.cost((w.at(b,j)))//25 end
zOo[38]=function(b,j)local f,g=w.at(b,j)if not f or ip(g)~=gx or iC(g)<3 then return 0 end
local fO=a.px(af.cost(f))//500
if f.cap>0 then return fO*h9(g)//f.cap end
local C,u,B=w.labour(b)return B>0 and fO*u//B or 0
end
zOo[39]=function(b,M,ac)local c=a.st.hero
for j=#b.plots,1,-1 do
local g=b.plots[j]if g&63==M and ip(g)==gx and w.ownerOf(g)~=2 and(not ac or h9(g)==0)and not(c and c.town==b.id and c.home and c.home.plot==j)then return j end
end
end
zOo[40]=function(b)local q=a.st
local c=q.hero
for j=1,#b.plots do
local g=b.plots[j]local f=af.list[g&63]if f and ip(g)==gx then
local a2,aQ=iC(g),w.ownerOf(g)local l=a6(q.seed,a.year(),b.id*1000+j,31)%100
local b4=aQ==2 or c and(c.home and c.home.town==b.id and c.home.plot==j or c.job and c.job.town==b.id and c.job.plot==j)local cl=f.pub and a.Civic and a.Civic.keep and a.Civic.keep(b,f)local uV=cl and a.clamp(60-cl*30//100,15,60)or 30
if w.wear then uV=uV*w.wear(b,j)//100 end
if l<uV and a2>1 then a2=a2-1
elseif l<6 and a2==1 and not b4 and(w.scan(b).n[g&63]or 0)>1 then w.close(b,j,'worn');a2=nil end
if a2 and aQ~=2 and a2<=6 and not(cl and cl<100)then
local aw=f.pub and'gov'or f.cap>0 and'folk'or'biz'local b_=w.fix(b,j)
if b[aw]>=b_*6 then a.pay({b.id,aw},'world',b_*2,'repair');a2=a2+2 end
end
if a2 and a2~=iC(b.plots[j])then b.plots[j]=qZ(b.plots[j],a2);w.touch(b)end
end
end
local l=a6(q.seed,a.year(),b.id,11)%100
local o=w.scan(b)local bE=o.res
if l<12 then
local z=(bE>=3000 and a.year()>=1925)and'plant'or(bE>=900 or bE>=400 and w.rail(b))and'factory'or bE>=100 and'workshop'or'farm'if z=='farm'and J.around(b,'p')==0 then return end
local kI=w.build(b,af.by[z])if not kI and z~='farm'and z~='workshop'then
local dT=af.by[z=='plant'and'factory'or'workshop']for j=#b.plots,1,-1 do
local g=b.plots[j]if not kI and g&63==dT and ip(g)==gx and w.ownerOf(g)==0 and not(a.st.hero and a.st.hero.job and a.st.hero.job.town==b.id and a.st.hero.job.plot==j)then
b.plots[j]=qZ(g-dT+af.by[z],10);w.touch(b);kI=true
end
end
end
if kI then
a.pay({b.id,'biz'},'world',w.cost(b,af.list[af.by[z]]),'build')a.news({'020','020'},b.id,w.pair(b),af.list[af.by[z]].name)end
elseif l<18 then
local R={}for j=1,#b.plots do
local g=b.plots[j]local f=af.list[g&63]local Df=(f and f.tags or''):find('food',1,true)and#w.find(b,'food')<2
if f and f.cat=='prod'and ip(g)==gx and w.ownerOf(g)~=2 and not Df then R[#R+1]=j end
end
if#R>1 then
local j=R[a6(q.seed,a.year(),b.id,12)%#R+1]local f=w.at(b,j)a.news({'021','021'},b.id,w.pair(b),f.name)w.close(b,j,'bust')end
end
end
end
do
local AX,E,Z,a,br,cx,ev,hn=Sim.coldEnv[5894]()
zOo[52]=function(c,z,ci,gC)local e=Z(c)local ax=e[z]or 0
if ci==ax or(ci<ax and not gC)then return false end
local g=br(z)local q=g.st
for C,n in ipairs({{q[ax+1],1},{q[ci+1],-1}})do
local v=n[1]for j=1,#v,2 do c.stats[v[j]]=a.clamp(c.stats[v[j]]+n[2]*v[j+1],1,10)end
end
e[z]=ci>0 and ci or nil
if c.aid and c.aid[z]then
local kg=br(z)if kg.aid and ax>0 and ax<=kg.aid[1]then local v=q[ax+1];for j=1,#v,2 do c.stats[v[j]]=a.clamp(c.stats[v[j]]-v[j+1],1,10)end end
if ci>(kg.aid and kg.aid[1]or 0)or ci<ax then c.aid[z]=nil
else local v=q[ci+1];for j=1,#v,2 do c.stats[v[j]]=a.clamp(c.stats[v[j]]+v[j+1],1,10)end end
end
return true
end
zOo[53]=function(c,z)Z(c)if c.aid[z]then return end
c.aid[z]=true
local g,y=br(z),cx.get(c,z)
if g.aid and y>0 and y<=g.aid[1]then
local v=g.st[y+1]for j=1,#v,2 do c.stats[v[j]]=a.clamp(c.stats[v[j]]+v[j+1],1,10)end
end
end
zOo[54]=function(c,z)local g=br(z);return g.lv[cx.get(c,z)+1]end
zOo[55]=function()local c=a.st and a.st.hero
if not c or c.dead then return end
local i=E.age()local hA=function(g)a.news(g,0)end
if i>=40 and cx.get(c,'eyes')==0 and ev(i>=55 and 120 or 60)then
cx.set(c,'eyes',1);hA({'03S','03S'})end
if i>=60 and cx.get(c,'ears')==0 and ev(i>=72 and 90 or 40)then
cx.set(c,'ears',1);hA({'03T','03T'})end
local S=c.job
local f=S and a.Town.at(a.st.towns[S.town],S.plot)local C8=f and AX[f.id]
if i>=45 and cx.get(c,'lungs')<2 and ev((C8 and 25 or 4)*(cx.get(c,'lungs')+1))then
cx.set(c,'lungs',2);hA({'03U','03U'})
end
end
zOo[56]=function(z,ci)
local g=hn[z]return{g.n[1]..': '..g.lv[ci+1][1],g.n[2]..': '..g.lv[ci+1][2]}end
end
do
local E_,_,a,bo,d,jF,ro,w=Sim.coldEnv[5900]()
zOo[97]=function(g)local b=a.st.towns[g.town]local F={(g.kin==1 and d(-715)or g.kin==2 and d(-716)or'')..a.F(d(-717),g.age,w.name(b))}F[#F+1]=g.work>0 and a.F(d(-718),a.T(w.at(b,g.work).name))or d(-719)
F[#F+1]=g.home>0 and a.F(d(-720),a.T(w.at(b,g.home).name))or d(-721)if g.lent>0 then F[#F+1]=a.F(d(-722),a.money(g.lent))end
return table.concat(F,' ')end
zOo[98]=function(c)for C,g in ipairs(c.pp)do if g.kin then return end end
local ac=c.home
if not(ac and ac.kin)then return end
ac.kin=nil
local b=a.st.towns[ac.town]local f,g=w.at(b,ac.plot)
if f.cap<=8 and w.isOpen(b,ac.plot)then
ac.own=true
a.st.outside=a.st.outside+w.numOf(g)b.plots[ac.plot]=(g&~(255<<8))|2<<16
w.touch(b)a.news({'0BJ','0BJ'},b.id)else
ac.rent,ac.owe=true,0
a.news({'0BK','0BK'},b.id)end
end
zOo[99]=function()local q,c=a.st,a.st.hero
for k=#c.pp,1,-1 do
local g=c.pp[k]g.age=g.age+1
local b=q.towns[g.town]if g.age>62 and a.rnd(1000)<=(g.age-60)*(g.age-60)//4 then
a.news({'0BM','0BM'},0,_.pairs(g))
if a.Archive then
if g.kin==2 then a.Archive.keep(2,g)elseif not g.kin and not g.mate and g.rel>=60 and q.day-(g.met or q.day)>=336 then a.Archive.keep(5,g)end
end
table.remove(c.pp,k)E_(c)elseif g.work==0 and g.age<60 and not g.kin then
local r,C,B=w.labour(b)if B>=r then g.work=jF(b,g.n*7+q.day,false)
else
local ar,eK
for z,p in ipairs(q.towns)do
local y3,C,y2=w.labour(p)if z~=g.town and y2-y3>(eK or 0)then ar,eK=z,y2-y3 end
end
if ar then
a.news({'0BN','0BN'},0,w.pair(q.towns[ar]),_.pairs(g))
g.town=ar
g.work,g.home=jF(q.towns[ar],g.n,false),jF(q.towns[ar],g.s,true)end
end
end
end
end
zOo[100]=function(c,b,j,g)local aj=bo(c,b,j,g)if aj then return aj end
if g.last==a.st.day then return d(-730)end
end
zOo[101]=function(c,b,j,g)ro(g,4);return a.F(d(-731),_.name(g))end
zOo[102]=function(c,b,j,g)ro(g,10);return a.F(d(-733),_.name(g))end
zOo[103]=function(c,b,j,g)local aj=bo(c,b,j,g)if aj then return aj end
if g.work==0 or not w.isOpen(b,g.work)then return d(-739)end
if g.rel<30 then return d(-736)end
end
end
Sim.ov=zOo error('',0)
