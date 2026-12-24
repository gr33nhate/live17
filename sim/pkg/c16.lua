local zOo={}
do
local a,ak,d,zf=Sim.coldEnv[4123]()
zOo[1]=function(i,j)if j==3 then return a.F(d(-2554),i.tpl==6 and 20 or 18)end
return zf(ak:get('req'..i.tpl)[j+1],i)end
end
do
local BT,Bx,Q,W,_,a,d,i2,nW,w=Sim.coldEnv[4124]()
zOo[2]=function(y,i)local n=type(y)=='table'and a.T(y)or d(y)if not n:find('[{<$]')then return n end
if n:find('{',1,true)then
local ah=i and(i.n or i.name)and(_.name(i):match('^%S+'))or''local dI,bk=nW(ah,i and i.f)local b=a.st.towns[W().town]
n=n:gsub('{([ngvc])}',function(f)return f=='n'and ah or f=='g'and dI or f=='v'and bk or w.name(b)end)local ea=i and i.f
n=n:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return ea and m or h end)end
if n:find('<',1,true)then
local ea=W().sex==2
n=n:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return ea and m or h end)
end
return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
zOo[3]=function(u)if u.luck then return{s={6},d=50-u.luck,dom='money'}elseif u.try==0 then return{sk='job',d=-10,dom='work'}elseif u.also then return{s={u.try,u.also},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}
elseif u.try then return{s={u.try},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}end
end
zOo[4]=function(z)local o,k=z:byte(1),tonumber(z:match('%d+'))if o==118 and k then
local y=BT:get(k)if not y then return end
local e=z:sub(-1)=='b'return{t=y[1],x=y[e and 4 or 2],o=y[e and 5 or 3]}
elseif o==114 and k then
local u=Bx:get(k)return u and{t={'0qA','0qA'},x=u[1],o={u[2],u[3]}}end
return i2:get(z)end
zOo[5]=function()local p=a.st.scenes;local u=p and p[1];return u and u.a end
end
do
local a,am,d,l9,xx=Sim.coldEnv[4128]()
zOo[6]=function()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
zOo[7]=function()local aP=xx()local e={{'h',d(-4390)},{'t',d(-4391)}}
local e3={}for f in pairs(aP.on)do e3[#e3+1]=f end
table.sort(e3)for C,f in ipairs(e3)do
local u=aP.on[f]local v=am.defs[u.id]local aa,bQ=pcall(l9,v and v.t,u.a)local D=v and v.o and v.o[u.i]local EL,aU=pcall(l9,D and D[1]or'',u.a)e[#e+1]={'b',aa and bQ or u.id,function()aP.on[f]=nil;aP.no[f]=true end,nil}
e[#e+1]={'s',EL and aU or''}end
if#e3==0 then e[#e+1]={'t',d(-4392)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aP.off and d(-4393)or d(-4394),function()aP.off=not aP.off or nil end}return e
end
end
do
local J,a=Sim.coldEnv[4099]()
zOo[8]=function(aW,cL)local lA=J.reach(aW)local i8
for z,b in ipairs(a.st.towns)do
if z~=aW and lA[z]and a.Town.has(b,cL)and(not i8 or lA[z]<lA[i8])then i8=z end
end
if i8 then return i8,{mins=lA[i8]}end
end
end
do
local db,fd,rJ,vk=Sim.coldEnv[4110]()
zOo[9]=function(FW,n,gA)local function l(f,k)return n and fd(n,990+f,k)or db.rollHero(k)end
local x=FW==2
local function ez(f,b)return b[l(f,#b)]end
local eV=x and ez(1,{6,7,8,9,10,14,15,16,7,14})or ez(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local CE=vk[gA]and l(13,4)>1 and vk[gA]or x and ez(10,{1,4,3,6,4})or ez(10,{1,2,3,5,6,2})local Gw=rJ[gA]and l(14,5)<=(gA==24 and 4 or 2)and not(x and rJ[gA]==4)and rJ[gA]or l(11,3)==1 and(x and ez(12,{2,9,6,3,9})or ez(12,{2,3,4,5,2,12}))or 1
return table.concat({x and ez(2,{1,2,4,5,7,8})or l(2,8),eV,l(3,3),x and ez(4,{1,2,4,4,6,5})or ez(4,{1,2,3,5,6,1}),x and ez(5,{2,5,1,4,2})or l(5,6),x and ez(6,{1,2,5,1,4})or l(6,6),x and ez(7,{1,2,3,3,4,6})or ez(7,{1,2,4,5,1,6}),x and 1 or l(8,2)==1 and 1 or l(9,9),CE,Gw,l(15,7),l(16,2)==1 and 1 or l(17,6)},'.')
end
end
do
local CA,E,GT,J,N,Q,U,V,W,_,a,as,be,bw,d,eR,eS,fk,g8,gp,hk,nn,pI,pO,s,ua,w,zZz=Sim.coldEnv[4132]()
zOo[10]=function(z,k)if k and k~=0 then return a.Self.fame(z,k)end
local c=W()return c.fame and c.fame[z]or 0
end
zOo[11]=function(aG,dz,lu)local c=W()if a.st.min+aG>a.DAY then return d(-466)end
if dz and c.energy<dz then return d(-467)end
if lu and c.cash<lu then return a.F(d(-256),a.money(lu))end
end
zOo[12]=function(b)return a.Law and a.Law.wanted and a.Law.wanted(J.natOf(b))or false end
zOo[13]=function(b)local c=W()local bL=(c.vet or c.army)and 35 or 45
return{{d(-6490),c.edu>=1},{a.F(d(-6491),bw(b.id),bL),bw(b.id)>=bL},{d(-6492),c.shifts>=156},{d(-6493),c.home~=nil and c.home.town==b.id},
{d(-6494),not(c.traits and c.traits.record)},{d(-6495),not GT(b)},{a.F(d(-6496),a.money(pO(b))),c.cash>=pO(b)}}end
zOo[14]=function(b)local c,o=W(),eR()local p6=0
for C,g in ipairs(c.pp)do if g.town==b.id and g.rel>=50 and p6<5 then p6=p6+1 end end
local bt=V(bw(b.id)*2//5+c.edu*5+(E.q(5)+5)*2+c.skill//12+p6*3-((c.traits and c.traits.record)and 14 or 0)+(o.camp and o.camp.pts or 0),5,96)local l=o.t[b.id]
return bt*100//(bt+42+a.hash(a.st.seed,b.id+(l and l.e or 0),78)%33)end
zOo[15]=function()
local q,c,o=a.st,W(),eR()local b=E.town()if c.mayor==b.id then return as.office()end
local e={{'h',d(-5039)..' · '..w.name(b)}}if not w.has(b,'office')then
local z=J.nearest(b.id,'office')e[2]={'t',d(-6501)
..(z and' '..w.name(q.towns[z])..'.'or'')}return e
end
local ah,aw=U.mayor(b)local x=bw(b.id)e[#e+1]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.8,aw)s.bold(h+100,m+12,d(-1900)..ah,20)s.text(h+100,m+44,d(-6502),16);s.text(h+100,m+64,d(-6503),16)
end}e[#e+1]={'bar',x<0 and d(-404)or d(-6504),x<0 and-x or x}e[#e+1]={'bar',d(-6505),ua(b)}e[#e+1]={'b',d(-6506),function()gp(120,10);o.sp=q.day
fk('speech',{town=b.id,q=5},function(bt)if c.skill<60 then c.skill=c.skill+1 end
a.note(a.F(d(-6507),bw(b.id,2+bt//12)))end)end,d(-6508),o.sp==q.day and d(-6509)or nn(120,10)}
local r3=(18+eS(b)*8)*Q
e[#e+1]={'b',d(-6510),function()o.ad=q.day;g8(b,r3,'ads','biz')a.note(a.F(d(-6511),bw(b.id,12)))
end,a.money(r3),o.ad and q.day-o.ad<3 and d(-6512)or nn(0,nil,r3)}local d8=o.camp
if d8 and d8.c==b.id then
e[#e+1]={'t',a.F(d(-6513),N(0,d8.day-q.day))}
else
local R=CA(b)local aj=d8 and d(-6514)or c.mayor and d(-6515)or o.run and q.day-o.run<168 and a.F(d(-6516),168-q.day+o.run)
for C,f in ipairs(R)do if not aj and not f[2]then aj=d(-6517)..f[1]..'.'end end
e[#e+1]={'b',d(-6518),function()hk(d(-6519),a.F(d(-6520),ua(b)),d(-6521),function()g8(b,pO(b),'deposit','gov')o.run,o.camp=q.day,{c=b.id,day=q.day+28,pts=0,deb=q.day+12}
be({'1bw','1bw'},0,_.pairs(aw))end)end,d(-6523)..a.money(pO(b)),aj or nil}e[#e+1]={'s',d(-6524)}
for C,f in ipairs(R)do e[#e+1]={'s',(f[2]and'+ 'or'- ')..f[1]}end
end
local t={'g',{d(-6525),s.link('work')},{d(-6526),function()zZz.gl0=0;s.go('cvsum','gift')end},{d(-6527),s.link('great')}}
if pI()then t[#t+1]={d(-6528),s.link('stance')}end
e[#e+1]=t
return e
end
end
do
local eN=Sim.coldEnv[4133]()
zOo[16]=function(a9)return eN.case(a9)~=nil end
end
do
local G,a,bU,d,gZ,gf,oF,qO,s,ue,w,zZz=Sim.coldEnv[4144]()
zOo[17]=function(i)if not(i and i.t and a.st.towns[i.t])then return gf()end
local b=a.st.towns[i.t]local f,g=w.at(b,i.i)if not f then return gf()end
if bU.razing(b,i.i)then return{{'h',G(f.name)},{'t',a.F(d(-10994),b.rz[i.i][1])}}end
local b4=w.ownerOf(g)==2
local aw=b4 and'hero'or'gov'local sF=not b4 and w.condOf(g)>0 and(f.cat=='care'or f.id=='church'or f.id=='park')if zZz.nj1.key~=b.id*1000+i.i then zZz.nj1={key=b.id*1000+i.i,n=3}end
local o=gZ(b)[zZz.nj1.n]local e={{'h',a.F(d(-10995),G(f.name))},
{'s',(b4 and d(-10996)or d(-10997))
..(sF and d(-10998)or'')},{'h',d(-10999)}}bU.crewRows(e,b,oF(b,f),zZz.nj1.n,function(k)zZz.nj1.n=k end,aw)e[#e+1]={'r',d(-10986),a.F(d(-11000),ue(f,o))}
e[#e+1]={'b',a.F(d(-11001),a.money(bU.price(o,oF(b,f),aw=='hero'))),function()s.back();qO(b,i.i,f,zZz.nj1.n)end}return e
end
end
do
local E,G,W,_,a,ag,c5,cO,d,fP,fU,fc,fu,iM,qk,s,tK,ve,wV=Sim.coldEnv[4125]()
zOo[18]=function()local q,c,x=a.st,W(),ag()local e={{'h',d(-3704)},
{'t',d(-3705)},{'gap',6}}
if not c.dead then return e end
local p=fP()for C,j in ipairs(fu.heirs())do
local f=type(j)=='number'and x.kids[j]or nil
local bx=j=='far'and wV()or nil
local l3=f and cO(f).st or bx and bx.st or tK(p)local bg=f and fc(f)or bx and bx.age or p.age
local ah
if f then ah=iM(f)elseif bx then fU.f,fU.n=bx.f,bx.n;ah=c5(fU)else ah=_.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if l3[h]==l3[H]then return h<H end return l3[h]>l3[H]end)if c.testament then
local br,fe=a.Household.share(j)
e[#e+1]={'r',d(-3706),br..'/'..fe}end
local function ux(B)return G(E.STATS[B][1])end
e[#e+1]={'img',116,function(t,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()fu.continueAs(j)end)s.bold(h+12,m+7,ah..', '..bg,21)
s.text(h+290,m+10,f and(f.f and d(-3707)or d(-3708))or bx and d(-3709)or p.f and d(-3697)or d(-3698),17)s.text(h+12,m+35,f and(bg<7 and d(-3645)or qk(f))or bx and d(-3710)or d(-3711),17)
s.text(h+12,m+58,ux(D[1])..' '..l3[D[1]]..' · '..ux(D[2])..' '..l3[D[2]]..' · '..d(-3712)..a.lower(ux(D[6]))..' '..l3[D[6]],16)s.text(h+12,m+81,f and G(ve[f.ch])..((f.cash or 0)>0 and d(-3713)..a.money(f.cash)or'')or bx and d(-3714)or d(-3715),16)
s.chevron(h+432,m+46)end}end
return e
end
end
do
local G,Gg,a,ak,cO,cp,d,eZ,s=Sim.coldEnv[4139]()
zOo[19]=function(f)local R=ak:get(21)if not f then
return{{'h',d(-9029)},{'img',560,function(C,h,m,r)local bl=(r-8)//2
for j,v in ipairs(R)do
local ba,a8=h+(j-1)%2*(bl+8),m+(j-1)//2*56
s.round(ba,a8,bl,50);s.foot(ba,a8,bl,50)s.bold(ba+8,a8+3,cO(G(v[1]),17,bl-14),17)s.text(ba+8,a8+27,cO(G(v[2]),14,bl-14),14)s.hit(ba,a8,bl,50,eZ(j))end
end}}end
local e,c={{'h',G(R[f][1])}},a.st and a.st.hero
local cA,ld=c and not c.dead,0
for j,n in ipairs(ak:get(f))do
if f>1 then e[#e+1]={'t',cp(G(n))};e[#e+1]={'gap',8}else
local bN=cA and Gg(j,c)e[#e+1]={'img',30,function(t,h,m)t:rect(h,m+2,20,20)if bN then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,cp(G(n[1])),20)end}if not bN and ld<4 then e[#e+1]={'s',cp(G(n[2]))}end
if not bN then ld=ld+1 end
end
end
e[#e+1]={'g',{d(-9030),eZ(nil)},{d(-9031),eZ(f%#R+1)}}return e
end
end
do
local a,d,w=Sim.coldEnv[4107]()
zOo[20]=function(c,b,j,h)if not(h and w.isOpen(b,h))then return d(-627)end
if not w.roomAt(b,h)then return d(-628)end
if c.home and c.home.town==b.id and c.home.plot==h then return d(-629)end
if c.cash<w.rentAt(b,h)then return a.F(d(-630),a.money(w.rentAt(b,h)))end
end
zOo[21]=function(c)if not c.home then return d(-642)end
if c.home.own then return d(-643)end end
zOo[22]=function(b)local c=a.st.hero
for j=1,#b.plots do
local f,g=w.at(b,j)if f and f.cap>0 and w.ownerOf(g)==2 and not(c.home and c.home.town==b.id and c.home.plot==j)then return j,w.isOpen(b,j)end
end
end
zOo[28]=function(b,j,k)local f=w.at(b,j);return w.price(b,j)*3*k//(2*f.cap)end
end
do
local E,_,a,bo,d,jF,nG,ro,w=Sim.coldEnv[4108]()
zOo[23]=function(c,b,j,g)if not g or g.town~=b.id then return d(-728)end
end
zOo[24]=function(c,b,j,g)local aj=bo(c,b,j,g)if aj then return aj end
if g.home==0 or not w.isOpen(b,g.home)then return d(-735)end
if g.rel<40 then return d(-736)end
end
zOo[29]=function(aw,ol)local c=a.st.hero
if#c.pp>=_.MAX()then
local dT
for k,p in ipairs(c.pp)do
if(ol or p.rel<=aw.rel)and not(p.lt or p.kin or p.sibling or p.mate or(p.lent or 0)>0 or a.Memory and a.Memory.protected(p))and(not dT or p.rel<c.pp[dT].rel)then dT=k end
end
if dT then table.remove(c.pp,dT)elseif not(aw.lt or aw.name)then return end
end
c.pp[#c.pp+1]=aw
return aw
end
zOo[30]=function(b,j,aY,ol)local c=a.st.hero
if a.rnd(100)>aY or not w.isOpen(b,j)then return end
local f,g=w.at(b,j)if f.cap>0 and w.numOf(g)==0 or f.cap==0 and w.staff(b,j)==0 and f.jobs==0 then return end
local l=a.rnd(100000)local aw={f=l%2==0,n=l//2%12+1,s=l//24%#nG+1,age=17+l//400%45,town=b.id,rel=10,met=a.st.day,lent=0}
for C,p in ipairs(c.pp)do if p.n==aw.n and p.s==aw.s and p.f==aw.f then return end end
if f.cap>0 then aw.home,aw.work=j,jF(b,l,false)else aw.work,aw.home=(f.jobs>0 and w.staff(b,j)>0)and j or jF(b,l,false),jF(b,l,true)end
return _.add(aw,ol)
end
zOo[31]=function(g,v)if v>0 then
v=math.max(1,v+E.q(5))local c=a.st.hero
local cV=c.traits
if cV and((a.BodyParts.works(c,'ears')>=2 and not(c.things and c.things[16]))or(cV.foreign and c.shifts<156))then v=math.max(1,v*6//10)end
end
g.rel=a.clamp(g.rel+v,0,100);g.last=a.st.day end
zOo[32]=function(c,b,j,g)ro(g,-4);E.night('friend');return a.F(d(-737),_.name(g))end
end
do
local E,T,_,a,af,as,d,eF,s,w=Sim.coldEnv[4117]()
zOo[25]=function()local q,c,b=a.st,a.st.hero,E.town()local e={{'h',d(-805)}}local ac=c.home
if ac then
local gG=q.towns[ac.town]local f=w.at(gG,ac.plot)e[#e+1]={'t',a.T(f.name)..', '..w.name(gG)..'. '..(ac.kin and d(-806)
or ac.own and d(-807)or ac.flat and a.F(d(-808),ac.flat,a.money(T.flatFee(gG,ac.plot,ac.flat)))or a.F(d(-809),a.money(w.rentAt(gG,ac.plot))))}
else e[#e+1]={'t',d(-810)}end
a.Archive.rows(e)a.Bio.rows(e,c)if ac and ac.own then e[#e+1]={'b',d(-811),function()if a.House and a.st.hero.town==ac.town then a.House.ensure(q.towns[ac.town],ac.plot)end;s.go('house',{t=ac.town,i=ac.plot,own=true})end}end
if as.estates then e[#e+1]={'b',d(-812),s.link('estates')}end
e[#e+1]={'s',d(-813)}
if ac and ac.town==b.id then e[#e+1]=eF('sleep_home')end
if w.has(b,'bed')then e[#e+1]=eF('sleep_inn',nil,nil,nil,a.T(w.at(b,w.find(b,'bed')[1]).name))else e[#e+1]={'s',d(-814)}end
for C,g in ipairs(c.pp)do if not T.can(T.by.stay,nil,g)then e[#e+1]=eF('stay',nil,g,a.F(d(-815),_.name(g)))end end
e[#e+1]=eF('sleep_out')e[#e+1]={'gap',8}for j=1,#b.plots do
local f,g=w.at(b,j)if f and f.cap>0 and w.ownerOf(g)==2 and w.isOpen(b,j)and not(ac and ac.town==b.id and ac.plot==j)then
e[#e+1]=eF('move_in',nil,j,a.F(d(-816),a.lower(a.T(f.name))))end
end
local ar=w.rooms(b,c.home)local dj
for M=1,5 do
local j=ar[af.list[M].id]if j then
if not dj then e[#e+1]={'t',d(-817)};dj=true end
e[#e+1]=eF('rent',nil,j,a.T(w.at(b,j).name),a.money(w.rentAt(b,j))..d(-818))end
end
for M=1,5 do
local j=ar[af.list[M].id]if j and af.list[M].cap>8 then
if dj~=2 then e[#e+1]={'t',d(-819)};dj=2 end
local aJ={'g'}for k=2,4 do aJ[#aJ+1]={a.F(d(-820),k,a.money(T.flatPrice(b,j,k))),function()s.go('flat',{t=b.id,i=j,n=k})end}end
e[#e+1]={'s',a.T(w.at(b,j).name)}e[#e+1]=aJ
end
end
if ac and ac.flat and ac.town==b.id then
e[#e+1]={'b',d(-821),function()s.ask(d(-822),a.money(T.flatPrice(b,ac.plot,ac.flat)*4//5),d(-823),function()return a.F(d(-824),a.money(T.sellFlat(c)))end)end,a.money(T.flatPrice(b,ac.plot,ac.flat)*4//5)}
end
if not dj then e[#e+1]={'t',d(-825)}end
if ac and(ac.rent or ac.kin)then e[#e+1]=eF('leave_home',nil,nil,ac.town~=b.id and a.F(d(-826),w.name(q.towns[ac.town]))or nil)end
if ac and ac.town==b.id and ac.own then e[#e+1]=eF('sell_home',nil,nil,nil,a.money(a.px(af.cost((w.at(b,ac.plot))))*4//5))end
do
e[#e+1]={'gap',8}e[#e+1]={'t',(T.ownHome(b)or ac and ac.own)and d(-827)or d(-828)}
local f=af.list[af.by.hut]e[#e+1]={'b',d(-829),function()s.go('project',{t=b.id,home=true,who='hero'})end,d(-830)..a.money(w.cost(b,f)*45//100+w.land(b)),w.scan(b).free==0 and d(-831)or nil}
end
return e
end
end
do
local O,a,d,s,wW=Sim.coldEnv[4147]()
zOo[26]=function(e,c)if c.settled==c.town and(c.adjust or 0)>0 then
e[#e+1]={'bar',d(-11075),(56-c.adjust)*100//56}e[#e+1]={'s',a.F(d(-11076),(c.adjust+O.speed(c)-1)//O.speed(c))}
end
e[#e+1]={'b',d(-8739),s.link('wards')}if c.home and c.home.town==c.town then e[#e+1]=s.action('neighbours')end
end
zOo[36]=function(c,b)
local p=wW(c)if c.settled==c.town and(c.adjust or 0)>0 then c.adjust=math.max(1,c.adjust-5)end
local g=a.People.chance(b,c.home.plot,math.min(90,35+p.services*4+p.prestige*2))if g then g.rel=math.min(100,g.rel+6);return a.People.name(g)end
a.Mind.change(c,-2)
return d(-11074)end
end
do
local i1,w=Sim.coldEnv[4106]()
zOo[27]=function(b,bn)local f=b and bn and bn>0 and w.at(b,bn);return f and i1[f.id]end
end
do
local s=Sim.coldEnv[4111]()
zOo[33]=function(bQ,au,aU,a3,cw,E3)s.go('ask',{bQ,au,aU,a3,cw,E3})end
end
do
local a=Sim.coldEnv[4138]()
zOo[34]=function(h,bB)local hx=h.hist;hx[#hx+1]={a.year(),bB[1],bB[2]};if#hx>6 then table.remove(hx,1)end end
end
do
local ak,am=Sim.coldEnv[4140]()
zOo[35]=function(I,i)i.key=I;return am.push('dr'..#ak:get(I).o,i)end
end
do
local Cy,V,a=Sim.coldEnv[4157]()
zOo[37]=function(b,j,aY,ol)local g=Cy(b,j,aY,ol)local t=g and a.Rep.at(b,g.work)if t then g.rel=V(g.rel+a.Rep.get(t)//10,0,100)end
return g
end
end
do
local a,c8,iR=Sim.coldEnv[4167]()
zOo[38]=function(z)if not z or not c8:find(' '..z..' ',1,true)then return end
local c=a.st.hero
local R=c.lastActs or{}c.lastActs=R
local j=iR(R,z)if j then table.remove(R,j)end
table.insert(R,1,z)R[5]=nil
end
end
do
local Dc,Dm,L,N,a,aV,ae,af,ap,bm,c3,cc,ck,cu,d,d0,dA,eg,go,h3,hr,iv,iw,jG,jy,kA,ls,nf,oP,ph,qj,s,tO,vX,w,w_,xX,zZz=Sim.coldEnv[4121]()
zOo[39]=function(b,j,bO)return L(bO,2+a.hash(a.st.seed,h3(b,j),77)%4)end
zOo[40]=function(b,j)local f,g=w.at(b,j)local R=iv:get(f.id)or iv:get('hut')local eW=R[((f.v or 1)-1)%#R+1]or R[1]
local Z={k=g&63,r={},up='',inv=0,m=0,w=0,q=Dc(b,j,f.cap)}for x=1,#eW do Z.r[x]=eW[x]end
local aQ=a.st.plans and a.st.plans[h3(b,j)]if aQ and aQ.k==Z.k then Z.r={};for x=1,#aQ.r do Z.r[x]=aQ.r[x]end end
local cY=a.year()for o in(eW.up or''):gmatch('.')do if kA[o]and(not kA[o][5]or cY>=kA[o][5])then Z.up=Z.up..o end end
return Z
end
zOo[41]=function(b,j)return dA(b,j)or jy(b,j)end
zOo[42]=function()local i=s.stack[#s.stack][2]local q=a.st
local b=q and i and q.towns[i.t]if not b then return end
local f,g=w.at(b,i.i)if not f or not iv:index(f.id)or w.condOf(g)==0 then return end
local Z=jG(b,i.i)if zZz.d61 and zZz.d61.key==oP(b,i.i,Z,w.condOf(g))then return end
return function()w_(b,i.i,Z)end,d(-1542)end
zOo[50]=function(l)local k=0;for x=1,#l do k=k+#l[x]end;return k end
zOo[51]=function(Z,cy)if cy=='p'then return a.year()>=1912 end
if cy=='w'then return a.year()>=1925 end
if cy=='g'then local f=af.list[Z.k or 0];return f~=nil and f.garden==true end
return Z.up:find(cy,1,true)~=nil
end
zOo[52]=function(Z,x,o)return tonumber((Z.ql and Z.ql[x]or''):sub(o,o))or 1 end
zOo[53]=function(f)return f.cap>0 and f.cap<=30 end
zOo[54]=function(h,m,r,c)ae({h,m,h+r,m,h+r,m+c,h,m+c,h,m});d0({h,m,h+r,m,h+r,m+c,h,m+c})end
zOo[55]=function(h,m,r,c)
local g,b9={},false
if r>=c then for f=0,c-1 do local i,e=h,h+r-1;if b9 then i,e=e,i end;b9=not b9;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
else for f=0,r-1 do local i,e=m,m+c-1;if b9 then i,e=e,i end;b9=not b9;g[#g+1]=h+f;g[#g+1]=i;g[#g+1]=h+f;g[#g+1]=e end end
ae(g);d0({h,m,h+r-1,m,h+r-1,m+c-1,h,m+c-1})end
zOo[56]=function(h,m,r,c,b_)ap.hatch(h,m,h+r,m,h+r,m+c,h,m+c,b_ or 3)end
zOo[57]=function(h,m,l)local g,b9={},false
for f=-l,l do local p=aV((l*l-f*f)^0.5+0.5);local i,e=h-p,h+p;if b9 then i,e=e,i end;b9=not b9;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
ae(g);d0({h-l,m-l,h+l,m-l,h+l,m+l,h-l,m+l})end
zOo[58]=function(h,m,l)local g={};for f=0,10 do local i=f*math.pi/5;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*math.sin(i)end;ae(g)end
zOo[59]=function(h,t,zA)hr(h,t-(zA and 15 or 20),2)if zA then cu(h-2,t-12,5,7);ae({h+2,t-6,h+7,t-6,h+7,t,h+8,t,h+8,t-7,h+2,t-7})else cu(h-2,t-17,5,9);ae({h-2,t-8,h-2,t,h-1,t,h-1,t-8,h+2,t-8,h+2,t,h+1,t,h+1,t-8})end
end
zOo[60]=function(h,m,r,c)ae({h+r/2,m,h+r/2,m+c,h+r/2,m+c*0.4,h,m+c*0.4,h+r,m+c*0.4})ae({h+1,m,h+4,m+c*0.5,h+1,m+c,h+2,m,h+1,m+c});ae({h+r-1,m,h+r-4,m+c*0.5,h+r-1,m+c,h+r-2,m,h+r-1,m+c})bm(h,m,r,c);ae({h-2,m+c+1,h+r+2,m+c+1})end
zOo[61]=function(h,m,k)ae({h,m,h,m+k,h-5,m+k+5,h+5,m+k+5,h,m+k,h-3,m+k+4,h+3,m+k+4})end
zOo[62]=function(l)local ks=0
for x=1,#l do ks=N(ks,#l[x])end
local bl=L(90,330//ks)local he=L(76,(c3-ph-62)//#l)return ks,bl,he,240-ks*bl//2
end
zOo[63]=function(h,r,m,a2,ac)local ih=34
local i,e=h-9,h+r+9
local iK=L(aV(r/2)-4,34)if ac and a2>=3 then local g={};for p=0,3 do local bb,bp,l=h+r-18+p*8,m-ih-14-p*5,2+p;for f=0,5 do g[#g+1]=bb-l*math.cos(f*1.05);g[#g+1]=bp-l*math.sin(f*1.05)end end;ae(g)end
if ac then bm(h+r-27,m-ih-10,12,4);go(h+r-21,m-ih-6,5,22,2);bm(h+r-25,m-ih-6,8,24)end
eg(h+aV(r/2),m-15,6);ae({h+aV(r/2)-6,m-15,h+aV(r/2)+6,m-15,h+aV(r/2),m-15,h+aV(r/2),m-21,h+aV(r/2),m-9});d0({h+aV(r/2)-7,m-22,h+aV(r/2)+7,m-22,h+aV(r/2)+7,m-8,h+aV(r/2)-7,m-8})for f=0,4 do
local bf=m-3-f*7
local P,jD=i+iK*(m-bf)/ih,e-iK*(m-bf)/ih
local g,p={P,bf},P+(f%2)*5
while p<jD-4 do g[#g+1]=p;g[#g+1]=bf;g[#g+1]=p;g[#g+1]=bf-4;g[#g+1]=p;g[#g+1]=bf;p=p+9 end
g[#g+1]=jD;g[#g+1]=bf
ae(g)end
cu(i-2,m-2,e-i+5,3)ae({i,m,i+iK,m-ih,e-iK,m-ih,e,m});ae({i+iK,m-ih-1,e-iK,m-ih-1})
d0({i,m,i+iK,m-ih,e-iK,m-ih,e,m})end
zOo[64]=function(Z,f,a2,b,cf)local l=Z.r
local ks,bl,he,bA=xX(l)zZz.cY0=a.year()local aN=tO(b)local qr=aN and zZz.cY0>=1950
local yS,Gh,od=ck(Z,'p'),ck(Z,'s'),ck(Z,'g')local cs=f.open
ap.lod=0
ap.begin(0,ph-4,479,c3+20,1,0,0,c3)
ap.at(0,0)for x=#l,1,-1 do
local aE=c3-(x-1)*he
local bG=aE-he
local k=#l[x]for o=1,k do
local ed=l[x]:sub(o,o)local h=bA+(o-1)*bl
local n=cf+x*5+o*3
if cs then;(cc[ed]or cc.e)(h+5,bl-9,bG+4,aE,n,qr)if o==1 then ae({h-4,aE,h-4,aE-16,h-1,aE-16,h-1,aE});ae({h-16,aE-10,h-4,aE-10})end
if o==k then ae({h+bl+1,aE,h+bl+1,aE-16,h+bl+4,aE-16,h+bl+4,aE});ae({h+bl+4,aE-10,h+bl+16,aE-10})end
elseif yS and ed~='n'and ed~='s'and ed~='o'then qj(h+bl//2+(ed=='l'and 24 or ed=='f'and 22 or 0),bG+4,3)end
if not cs then
if a2<5 then local p=h+8+n*7%(bl-24);ae({p,bG+4,p+5,bG+12,p+1,bG+18,p+7,bG+27,p+4,bG+34});ae({p+5,bG+12,p+11,bG+15})end
;(cc[ed]or cc[a.Biz and a.Biz.alias(ed)or'e']or cc.e)(h+5,bl-9,bG+4,aE-5,n,qr)if Gh and ed~='k'and ed~='p'and aN and bl>70 then go(h+bl-17,aE-14,11,8,2);ae({h+bl-17,aE-14,h+bl-6,aE-14,h+bl-6,aE-6,h+bl-17,aE-6,h+bl-17,aE-14})end
local g={}
for p=0,(bl-8)//7 do local i=h+4+p*7;g[#g+1]=i;g[#g+1]=aE-4;g[#g+1]=i+3;g[#g+1]=aE-1;g[#g+1]=i+3;g[#g+1]=aE-4 end
ae(g)cu(h-(o==1 and 2 or 1),bG,o==1 and 5 or 3,he)if o==k then cu(h+bl-2,bG,5,he)end
cu(h-2,aE-1,bl+5,3)if x==#l or o>#l[x+1]then cu(h-2,bG-1,bl+5,4)end
end
d0({h,bG,h+bl,bG,h+bl,aE,h,aE})end
local m4=l[x+1]and#l[x+1]or 0
if x<#l and k>m4 then
local i,e=bA+m4*bl+4,bA+k*bl
local g={}for p=0,(e-i)//8 do
local y=i+p*8
local u=L(e,y+8)g[#g+1]=y;g[#g+1]=bG-2;g[#g+1]=y;g[#g+1]=bG-13;g[#g+1]=u;g[#g+1]=bG-13;g[#g+1]=y;g[#g+1]=bG-13
g[#g+1]=y;g[#g+1]=bG-11;g[#g+1]=u;g[#g+1]=bG-11;g[#g+1]=y;g[#g+1]=bG-11;g[#g+1]=y;g[#g+1]=bG-2
end
ae(g)end
end
local z8=c3-#l*he
if cs then elseif f.id=='block'then Dm(bA,#l[#l]*bl,z8)else nf(bA,#l[#l]*bl,z8,a2,f.cap>0)end
if od then for p=0,11 do local h=70+p*31;ae({h,c3+14,h,c3+9,h-4,c3+6,h,c3+9,h+4,c3+6,h,c3+9,h,c3+5})end;ae({60,c3+15,420,c3+15})end
if od then ap.tree(60,0,46);ap.tree(24,0,58)else ap.tree(30,0,60);ap.tree(54,0,40,true)end
ap.tree(452,0,64,true);ap.tree(430,0,44,true)if yS then ae({400,c3,400,c3-150,402,c3-150,402,c3,402,c3-142,390,c3-142,413,c3-142});ae({413,c3-142,440,c3-132,479,c3-136})end
local eh=ph+40
ae({30,eh,36,eh-8,46,eh-7,52,eh-14,64,eh-12,70,eh-6,80,eh-6,84,eh,30,eh});ae({396,eh-20,401,eh-24,406,eh-20,411,eh-24,416,eh-20});ae({424,eh-10,428,eh-13,432,eh-10,436,eh-13,440,eh-10})ae({0,c3+1,479,c3+1});ae({0,c3+2,479,c3+2})
ap.hatch(0,c3+4,479,c3+4,470,c3+18,-9,c3+18,9)local F=ap.tidy(16)ap.out={}return F
end
zOo[65]=function(b,j,Z,a2)return table.concat({b.id,j,Z.k,a2<3 and 0 or a2<5 and 1 or 2,a.year(),Z.up,table.concat(Z.r,','),tO(b)and 1 or 0},';')
end
zOo[66]=function(b,j,Z)local f,g=w.at(b,j)local a2=w.condOf(g)local I=oP(b,j,Z,a2)if not(zZz.d61 and zZz.d61.key==I)then
zZz.d61=nil
zZz.d61={key=I,out=ls(Z,f,a2,b,a.hash(a.st.seed,h3(b,j),79)%97)}end
return zZz.d61.out
end
zOo[67]=function(cy)if cy=='e'then return d(-1470),d(-1471)end
if iw[cy]then return a.T(iw[cy][2]),a.cap(a.T(iw[cy][4]))..'.'end
local h=cy:find('%u')and vX:get(cy)if h then return a.T(h[1]),a.T(h[2])end
local e=a.Biz and a.Biz.room(cy)if e then return e[1],e[2]end
return'?',''end
zOo[68]=function(n,m,k)for p,az in ipairs(s.wrap(n,17,444))do if p<=k then s.text(16,m+(p-1)*21,az,17)end end
end
end
do
local L,N,_,aJ,aV,ae,ap,d0,db,dg,eL,gv,iy,mk,zZz=Sim.coldEnv[4113]()
zOo[43]=function(bA,bG,bj,aE,r,c,bb,bp)zZz.kD2,zZz.gc3,zZz.kE4,zZz.jT5=bA,bG,bj,aE
zZz.e26,zZz.kW7,zZz.ke8,zZz.kf9=r,c,bb,bp
local k=(aE-bG+1)*iy
zZz.gi1=table.create and table.create(k,1)or{}
zZz.gX0=table.create and table.create(k,1)or{}for f=0,k do zZz.gi1[f],zZz.gX0[f]=0,0 end
ap.out={}end
zOo[44]=function(g,k,bf)
local i,e=1e9,-1e9
local cC,bF=g[k-1],g[k]for f=1,k,2 do
local id,hd=g[f],g[f+1]if(bF<=bf and hd>=bf)or(hd<=bf and bF>=bf)then
local h,H=cC,id
if bF~=hd then h=cC+(bf-bF)*(id-cC)/(hd-bF);H=h end
if h<i then i=h end;if H<i then i=H end;if h>e then e=h end;if H>e then e=H end
end
cC,bF=id,hd
end
return i,e
end
zOo[45]=function(g)local k=#g
local ee,eH=1e9,-1e9
for f=2,k,2 do local m=g[f];if m<ee then ee=m end;if m>eH then eH=m end end
local bG,aE=N(zZz.gc3,aV(ee+0.5)),L(zZz.jT5,aV(eH+0.5))if bG>aE then return end
zZz.fI10=zZz.fI10+(aE-bG)*3
for m=bG,aE do zZz.T11[m],zZz.aB12[m]=1e9,-1e9 end
local cC,bF=g[k-1],g[k]for f=1,k,2 do
local id,hd=g[f],g[f+1]local eB,e8,fJ,ga=cC,bF,id,hd
if e8>ga then eB,e8,fJ,ga=fJ,ga,eB,e8 end
local aW,at=-(-e8//1)|0,ga//1|0
if aW<bG then aW=bG end;if at>aE then at=aE end
if e8==ga then
if aW==at then
if fJ<eB then eB,fJ=fJ,eB end
if eB<zZz.T11[aW]then zZz.T11[aW]=eB end;if fJ>zZz.aB12[aW]then zZz.aB12[aW]=fJ end
end
elseif aW<=at then
local v=(fJ-eB)/(ga-e8)local h=eB+(aW-e8)*v
for m=aW,at do
if h<zZz.T11[m]then zZz.T11[m]=h end;if h>zZz.aB12[m]then zZz.aB12[m]=h end
h=h+v
end
end
cC,bF=id,hd
end
if bG<ee then zZz.T11[bG],zZz.aB12[bG]=aJ(g,k,ee)end
if aE>eH then zZz.T11[aE],zZz.aB12[aE]=aJ(g,k,eH)end
local ad=(bG-zZz.gc3)*iy
for m=bG,aE do
local i,e=(zZz.T11[m]+0.5)//1|0,(zZz.aB12[m]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local nx,rp=ad+i//gv,ad+e//gv
local A,u=mk<<(i%gv)&mk,mk>>(gv-1-e%gv)if nx==rp then zZz.gi1[nx]=zZz.gi1[nx]|(A&u)
else
zZz.gi1[nx]=zZz.gi1[nx]|A
for r=nx+1,rp-1 do zZz.gi1[r]=mk end
zZz.gi1[rp]=zZz.gi1[rp]|u
end
end
ad=ad+iy
end
end
zOo[46]=function(g)if zZz.fI10>2500 then zZz.fI10=0;db.pause(8)end
local gi,gX,kD,gc,kE,jT=zZz.gi1,zZz.gX0,zZz.kD2,zZz.gc3,zZz.kE4,zZz.jT5
local bv=false
local fJ,ga=(g[1]+0.5)//1|0,(g[2]+0.5)//1|0
for f=3,#g-1,2 do
local eB,e8=fJ,ga
fJ,ga=(g[f]+0.5)//1|0,(g[f+1]+0.5)//1|0
local b3,b7=fJ-eB,ga-e8
local k,A=b3<0 and-b3 or b3,b7<0 and-b7 or b7
if A>k then k=A end
zZz.fI10=zZz.fI10+k+2
local qK=f==3 and 0 or 1
if e8<gc and ga<gc or e8>jT and ga>jT or eB<kD and fJ<kD or eB>kE and fJ>kE then
bv=false
elseif eB<kD or fJ<kD or eB>kE or fJ>kE or e8<gc or ga<gc or e8>jT or ga>jT then
local dh,dp=k>0 and b3/k or 0,k>0 and b7/k or 0
local h7,g9=eB,e8
for p=qK,k do
local h,m=(eB+dh*p+0.5)//1|0,(e8+dp*p+0.5)//1|0
local r,d5=0,0
local c6=h>=kD and h<=kE and m>=gc and m<=jT
if c6 then r=(m-gc)*iy+h//gv;d5=1<<(h%gv);c6=gi[r]&d5==0 end
if c6 then
if not bv then eL(h,m);bv=true end
gX[r]=gX[r]|d5
elseif bv then dg(h7,g9);bv=false end
h7,g9=h,m
end
elseif b3==0 then
local b_=b7<0 and-1 or 1
local d5,sR=1<<(eB%gv),b_*iy
local r=(e8+b_*qK-gc)*iy+eB//gv
for p=qK,k do
if gi[r]&d5==0 then
if not bv then eL(eB,e8+b_*p);bv=true end
gX[r]=gX[r]|d5
elseif bv then dg(eB,e8+b_*(p-1));bv=false end
r=r+sR
end
else
local dh,dp=b3/k,b7/k
local an,h_=eB+0.5,e8-gc+0.5
for p=qK,k do
local h,m=(an+dh*p)//1|0,(h_+dp*p)//1|0
local r,d5=m*iy+h//gv,1<<(h%gv)if gi[r]&d5==0 then
if not bv then eL(h,m+gc);bv=true end
gX[r]=gX[r]|d5
elseif bv then dg((an+dh*(p-1))//1|0,((h_+dp*(p-1))//1|0)+gc);bv=false end
end
end
if bv then dg(fJ,ga)end
end
end
zOo[47]=function(b6,ch,ba,a8,bb,bp,b3,b7,b_)if ap.lod>0 then b_=b_+ap.lod end
local d_=N(math.abs(ba-b6),math.abs(a8-ch),math.abs(bb-b3))
local k=aV(d_/b_)if k<1 then return end
local g,b9={},false
for f=1,k do
local b=f/(k+1)local bj,aE,cW,cX=b6+(ba-b6)*b,ch+(a8-ch)*b,b3+(bb-b3)*b,b7+(bp-b7)*b
if b9 then bj,aE,cW,cX=cW,cX,bj,aE end
b9=not b9
g[#g+1]=bj;g[#g+1]=aE;g[#g+1]=cW;g[#g+1]=cX
end
ae(g)end
zOo[48]=function(aC,y,n,mK)local h,m=_(aC,y,0)if mK then
local g,r={},n*0.36
for p=0,3 do
local bf=m-n+n*0.27*p
local i=r*(0.25+p*0.25)g[#g+1]=h+i*0.45;g[#g+1]=bf;g[#g+1]=h-i;g[#g+1]=bf+n*0.2;g[#g+1]=h+i;g[#g+1]=bf+n*0.2
g[#g+1]=h+1;g[#g+1]=bf+n*0.05;g[#g+1]=h+i*0.8;g[#g+1]=bf+n*0.13
end
g[#g+1]=h;g[#g+1]=m-2;g[#g+1]=h;g[#g+1]=m
ae(g);d0({h,m-n,h-r,m-2,h+r,m-2})
else
local l=n*0.36
local bp=m-n*0.62
local g,A={h,m,h,bp+l},{}for p=0,9 do
local i=math.pi/2+p*math.pi*2/9
local B=l*(0.92+(p*7+aV(h))%3*0.1)g[#g+1]=h+B*math.cos(i);g[#g+1]=bp+B*math.sin(i);A[#A+1]=g[#g-1];A[#A+1]=g[#g]end
local p=1
while p<l*1.5 do
local bf=bp+l*0.75-p
local iH=N(0,l*l-(bf-bp)*(bf-bp))^0.5
local i,e=h+iH*0.1,h+iH*0.9
if aV(p/2)%2==1 then i,e=e,i end
g[#g+1]=i;g[#g+1]=bf;g[#g+1]=e;g[#g+1]=bf
p=p+2+ap.lod
end
ae(g);d0(A);d0({h-1,m,h+1,m,h+1,bp,h-1,bp})end
end
zOo[49]=function(c0)c0=c0 or 18
local kv=13
local fS,k=ap.out,0
local dx,dE={},{}for C,n in ipairs(fS)do
local g=type(n)=='string'and ap.unpack(n)or n
local d_=0
for f=1,#g-3,2 do
local i,e=g[f+2]-g[f],g[f+3]-g[f+1]if i<0 then i=-i end;if e<0 then e=-e end
d_=d_+(i>e and i or e);if d_>=3 then break end
end
if d_>=3 then
k=k+1
fS[k]=type(n)=='string'and n or ap.pack(n)dx[k],dE[k]=g[1]+1024<<15|g[2]+1024,g[#g-1]+1024<<15|g[#g]+1024
end
end
for j=#fS,k+1,-1 do fS[j]=nil end
ap.out,zZz.gi1,zZz.T11,zZz.aB12,zZz.bW13={},{},{},{},nil
local kS={}local function cB(h,m,y)local I=(m//kv)*64+h//kv;local o=kS[I];if not o then o={};kS[I]=o end;o[#o+1]=y end
for f=1,k do
local i,e=dx[f],dE[f]cB((i>>15)-1024,(i&32767)-1024,f);cB((e>>15)-1024,(e&32767)-1024,-f)
end
local function GU(eB,e8,fJ,ga,v)if v<=2 then return true end
local tN=0
local gX=zZz.gX0
local dh,dp=(fJ-eB)/v,(ga-e8)/v
local an,h_=eB+0.5,e8-zZz.gc3+0.5
for p=1,v-1 do
local h=(an+dh*p)//1|0
if gX[((h_+dp*p)//1|0)*iy+h//gv]>>h%gv&1==0 then tN=tN+1;if tN>1 then return false end end
end
return true
end
local function EC(h,m)local ar,cT=nil,c0+1
local bb,bp=h//kv,m//kv
for eg=0,2 do
for kU=bp-eg,bp+eg do for kT=bb-eg,bb+eg do
if eg==0 or kU==bp-eg or kU==bp+eg or kT==bb-eg or kT==bb+eg then
local o=kS[kU*64+kT]if o then
for B=#o,1,-1 do
local y=o[B]local f=y<0 and-y or y
if not fS[f]then o[B]=o[#o];o[#o]=nil
else
local u=y<0 and dE[f]or dx[f]local cC,bF=(u>>15)-1024,(u&32767)-1024
local v=N(math.abs(cC-h),math.abs(bF-m))if v<cT and GU(h,m,cC,bF,v)then ar,cT=y,v end
end
end
end
end
end end
if ar and cT<=eg*kv then break end
end
return ar
end
local cl,l5={},0
local bW
local uR=0
local function ab(h,m)if#bW>=112 then local i,e=bW[#bW-1],bW[#bW];bW={i,e};cl[#cl+1]=bW end
if bW[#bW-1]~=h or bW[#bW]~=m then bW[#bW+1]=h;bW[#bW+1]=m end
end
for n=1,k do
if fS[n]then
bW={};cl[#cl+1]=bW
local y=n
while y do
local f=y<0 and-y or y
local g=ap.unpack(fS[f])fS[f]=false
if y>0 then
if#bW+#g<=112 then
local k,aW=#bW,1
if k>0 and bW[k-1]==g[1]and bW[k]==g[2]then aW=3 end
table.move(g,aW,#g,k+1,bW)
else for B=1,#g,2 do ab(g[B],g[B+1])end end
else for B=#g-1,1,-2 do ab(g[B],g[B+1])end end
uR=uR+1;if uR%25==0 then db.pause(8)end
y=EC(bW[#bW-1],bW[#bW])end
while l5<#cl do
l5=l5+1
cl[l5]=ap.pack(cl[l5])end
end
end
ap.out=cl
zZz.gi1,zZz.gX0={},{}return cl
end
end
Sim.ov=zOo error('',0)
