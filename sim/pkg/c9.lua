local zOo={}
do
local a,bn,h9,iC,kz,w=Sim.coldEnv[2308]()
zOo[1]=function(b,j,aL)local f,g=w.at(b,j)if f.cap>0 and h9(g)>0 then a.st.outside=a.st.outside+h9(g)end
b.plots[j]=bn(g&63,kz,0,w.ownerOf(g),iC(g))w.touch(b)if a.Hero and a.st.hero then a.Hero.closed(b,j,aL)end
end
end
do
local E,a,af,w=Sim.coldEnv[2309]()
zOo[2]=function(b,j,aL)local c=a.st.hero
if c.job and c.job.town==b.id and c.job.plot==j then
E.lose({'02Q','02Q'})if a.Echo then a.Echo.push('tl_shut',{})end
end
if c.home and c.home.town==b.id and c.home.plot==j then c.home=nil end
if a.People then a.People.closed(b,j)end
end
zOo[3]=function(c,b2)
local cz=c.ill
if not cz or cz.sev~=1 or cz.len<=cz.days+1 then return false end
cz.len=math.max(cz.days+1,cz.len-b2)return true
end
zOo[4]=function(c)local q=a.st
local ac=c.home
local K=0
for C,b in ipairs(q.towns)do
for j=1,#b.plots do
local g=b.plots[j]
if g>>16&3==2 and g&63>0 and not(ac and ac.town==b.id and ac.plot==j)then
local m=w.yield(b,j)local aw=af.list[g&63].cap>0 and'folk'or'biz'if m>0 and b[aw]>=m then a.pay({b.id,aw},'hero',m,'profit');K=K+m end
end
end
end
if K>0 then a.news({'02U','02U'},c.town,a.money(K))end
if ac and ac.flat then
local b=q.towns[ac.town]if w.at(b,ac.plot)then a.pay('hero',{b.id,'biz'},math.min(c.cash,a.A.flatFee(b,ac.plot,ac.flat)),'rent')else c.home=nil end
end
if ac and ac.rent then
local b=q.towns[ac.town]local gn=w.rentAt(b,ac.plot)
if c.cash>=gn then
a.pay('hero',{b.id,'biz'},gn,'rent');ac.owe=0
if ac.town~=c.town then a.news({'02V','02V'},0,w.pair(b),a.money(gn))end
else
ac.owe=(ac.owe or 0)+1
if ac.owe>=2 then
c.home=nil
a.news({'02W','02W'},c.town)else
a.news({'02X','02X'},c.town)
end
end
end
c.tried={}ac=c.home
if ac and ac.town==c.town then
local b=q.towns[ac.town]local K=a.winter()and 70 or 40
if c.cash>=K then a.pay('hero',{b.id,'biz'},K,'keep')else
E.fx({clean=-20,mood=-8})a.news(a.winter()and{'02Y','02Y'}or{'02Z','02Z'},c.town)
end
end
if(c.dress or 0)>0 then c.dress=c.dress-1 end
end
end
do
local E,L,N,V,a,aR,d,nm,vx,w=Sim.coldEnv[2311]()
zOo[5]=function(an,D)D=D or{}local h=an
if D.as then
h={}for f,y in pairs(an)do
if D.as[f]or h[f]==nil then h[D.as[f]or f]=y end
end
end
local q,c=a.st,a.st.hero
local b=D.town or E.town()local a4=D.parts or{}local b0={}local function ab(f,k)b0[f]=k;if k~=0 then a4[#a4+1]={vx[f],nm(k)}end end
if h.price and c.cash<h.price then
return nil,a.F(d(-256),a.money(h.price))
end
if h.civicWork then
local aj=a.Civic.project(b,h.civicWork,h.price)if aj then return nil,aj end
end
if h.price then
a.pay('hero',{b.id,'gov'},h.price,'project')b0.cash=-h.price
a4[#a4+1]='-'..a.money(h.price)end
if h.itemId then a.Things.give(h.itemId)end
local o=h.cash
if o and o~=0 then
local k=o*(D.unit or(a.Story and a.Story.RATE or 40))if k>0 then
local fS=h.from or D.from or'folk'local bk=fS~='world'and(b[fS]or 0)>=k and{b.id,fS}or'world'a.pay(bk,'hero',k,h.why or D.pay or'scene')else
k=-L(-k,c.cash)local n4=h.to or D.to or'folk'
if k<0 then a.pay('hero',n4=='world'and'world'or{b.id,n4},-k,h.why or D.pay or'scene')end
end
b0.cash=(b0.cash or 0)+k
if k~=0 then a4[#a4+1]=(k>0 and'+'or'-')..a.money(math.abs(k))end
end
if h.stress and a.Mind then a.Mind.change(c,h.stress)end
local da=(h.mood or 0)-(h.stress or 0)
for C,f in ipairs({'health','energy','food','mood','clean'})do
local v=f=='mood'and da or h[f]if v and v~=0 then
local cg=c[f]if v<0 and(f=='health'or f=='food')then v=-L(-v,N(0,cg-(D.floor or 15)))end
if v~=0 then E.fx({[f]=v},D.why)end
ab(f,c[f]-cg)end
end
if h.skill and h.skill~=0 then
local k=V(c.skill+h.skill,0,N(c.skill,D.top or 100))-c.skill
c.skill=c.skill+k;ab('skill',k)end
local l=(h.stock or 0)+(h.rations or 0)*2
if l~=0 then local k=N(0,c.stock+l)-c.stock;c.stock=c.stock+k;ab('stock',k)end
if h.fame and h.fame~=0 then local cg=c.fame and c.fame[b.id]or 0;ab('fame',aR.fame(b.id,h.fame)-cg)end
if h.rec then c.hasRec=true;a4[#a4+1]={vx.rec,''}end
if h.trust and h.trust~=0 then
local aw=D.who
if not aw then for C,g in ipairs(c.pp)do if g.town==b.id and not g.kin and(not aw or g.rel>aw.rel)then aw=g end end end
if aw then local cg=aw.rel;aw.rel=V(cg+h.trust,0,100);aw.last=q.day;ab('trust',aw.rel-cg)end
end
if h.meds then E.medicate(c,D.meds or 3)end
local oi=h.cond and h.cond~=0 and c.home
if oi and oi.own then
local gG=q.towns[oi.town]local g=gG.plots[oi.plot]local y=V(w.condOf(g)+h.cond,1,10)if y~=w.condOf(g)then gG.plots[oi.plot]=w.setCond(g,y);w.touch(gG);ab('cond',y-w.condOf(g))end
end
local p=h.stats
if p then c.stats=c.stats or{4,4,4,4,4,4};for j=1,#p,2 do c.stats[p[j]]=V(c.stats[p[j]]+p[j+1],1,9)end end
if h.raise and c.job then
local k=E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)*h.raise//100
c.job.plus=(c.job.plus or 0)+k
end
if h.case and a.Law then a.Law.open(b.id,h.case[1],h.case[2]*(a.Story and a.Story.RATE or 40),h.case[3],h.case[4])end
if h.quit and c.job then E.lose(type(h.quit)=='table'and h.quit or{'041','041'})end
if h.mark then if type(h.mark)=='table'then aR.mark(h.mark[1],h.mark[2])else aR.mark(h.mark)end end
if h.body and a.BodyParts then a.BodyParts.set(c,h.body[1],h.body[2])end
if h.ail and a.Body and a.Body.catch then a.Body.catch(h.ail,true)end
aR.touch()return a4,b0
end
end
do
local V,a,aR,dG=Sim.coldEnv[2314]()
zOo[6]=function(t,k,by)local c=a.st.hero
if not c or k==0 or not dG.NAME[t]then return end
if not by then
local fN=c.fame and c.fame[c.town]or 0
if fN<50 then c.repq=c.repq or{};table.insert(c.repq,{t,k,a.st.day});if#c.repq>24 then table.remove(c.repq,1)end;return end
end
c.rep=c.rep or{}c.rep[t]=V((c.rep[t]or 0)+k,-100,100)aR.touch()end
zOo[7]=function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local p=c.repq
if p then
for j=#p,1,-1 do if q.day-p[j][3]>=21 then local u=table.remove(p,j);dG.add(u[1],u[2],true)end end
end
if q.day%28>=7 then return end
local B=c.job
local t=B and dG.at(q.towns[B.town],B.plot)if t and dG.get(t)<40 then dG.add(t,B.tier>=3 and 2 or 1,true)end
if B and B.tier>=3 and dG.get('workers')>-30 then dG.add('workers',-1,true)end
if aR.is('mayor')and dG.get('gov')<50 then dG.add('gov',2,true)end
local fN=c.fame and c.fame[c.town]or 0
local g=dG.get('press')if g<fN//2 then dG.add('press',2,true)elseif g>fN//2+5 then dG.add('press',-1,true)end
local cV=c.traits or{}if cV.record and not c.repRec then c.repRec=true;dG.add('police',-20,true);dG.add('crime',15,true);dG.add('biz',-5,true)end
if q.mil and q.mil.vet and not c.repVet then c.repVet=true;dG.add('army',20,true);dG.add('gov',5,true)end
end
end
do
local _,a,jF,nG,r1,rR=Sim.coldEnv[2316]()
zOo[8]=function(g)if g.name then return g.name end
local i,e=(g.f and r1 or rR)[g.n],nG[g.s]return{i[1]..' '..e[1],i[2]..' '..e[2]}end
zOo[9]=function(b,j)for C,g in ipairs(a.st.hero.pp)do
if g.town==b.id then
if g.work==j then
g.work=0
a.news({'0BL','0BL'},0,_.pairs(g))
end
if g.home==j then g.home=jF(b,g.n+g.s,true)end
end
end
end
end
do
local E,L,Q,a,af,b4,bV,ck,dA,dF,h1,h6,hZ,q_,qc,w=Sim.coldEnv[2329]()
zOo[10]=function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local gt=q.day//7
local gG=q.towns[c.town]for j=1,#gG.plots do
local g=gG.plots[j]if g>>16&3==2 and g>>6&3==0 and af.list[g&63]and af.list[g&63].cap>0 and not dA(gG,j)then hZ(gG,j)end
end
local lS=0
for C,I in ipairs(b4())do
local Z=q.houses[I]local b,j=q.towns[I//1000],I%1000
local g=b and b.plots[j]or 0
local aQ=g>>16&3==2
local h4=af.list[g&63]if g&63~=Z.k or w.condOf(g)==0 or not aQ and Z.inv==0 or not aQ and h4 and h4.cap==0 then q.houses[I]=nil
elseif h4 and h4.cap==0 then
elseif not aQ then Z.own=nil
else
Z.own=true
lS=lS+1
local f=w.at(b,j)local cA=h6(b,j)if cA and Z.m~=0 then Z.m=0 end
local a2=w.condOf(g)local r=w.isOpen(b,j)and dF(b,j,Z,cA,f)if r then
local k=w.numOf(g)
if a2<3 and k>0 then
q_(b,j,0)a.news({'0Mw','0Mw'},0,w.pair(b))elseif k>r then q_(b,j,r)elseif k<r then
local o=w.scan(b)local aY=35+a2*5+(ck(Z,'f')and 10 or 0)-(o.cap-o.res>o.cap//4 and 20 or 0)
if a.hash(q.seed,gt,I,78)%100<aY then
q_(b,j,r)a.news({'0Mx','0Mx'},0,w.pair(b))end
end
if Z.m~=1 and w.numOf(b.plots[j])>0 then
Z.w=(Z.w or 0)+(bV(Z.r,'d')>0 and 3 or 2)
if Z.w>=288 then
Z.w=0
if a2>1 then
b.plots[j]=w.setCond(b.plots[j],a2-1);w.touch(b)a.news({'0My','0My'},0,w.pair(b),a2-1)
end
end
end
end
if cA then
local m=h1(b,j,true)if m>0 and b.folk>=m then
a.pay({b.id,'folk'},'hero',m,'profit')a.news({'0Mz','0Mz'},0,a.money(m))end
end
if gt%4==0 and lS>1 then
local iW=L(c.cash,4*Q)
if iW>0 then a.pay('hero',{b.id,'gov'},iW,'tax')end
end
end
end
local Z,b=qc()if Z and b.id==c.town then
local A=a.month()local zx=bV(Z.r,'o')if zx>0 and c.skill<70 then c.skill=L(70,c.skill+L(2,zx))end
local xC=(bV(Z.r,'g')>0 and 1 or 0)+(ck(Z,'s')and(A>=11 or A<=3)and 1 or 0)+(ck(Z,'w')and 2 or 0)+(ck(Z,'y')and 1 or 0)
if xC>0 then E.fx({health=xC})end
if ck(Z,'g')and A>=5 and A<=10 and c.stock<12 then c.stock=c.stock+2 end
end
end
end
do
local A3,AE,FE,Q,W,a,af,am,cN,dn,eG,i0,jn,tb,w=Sim.coldEnv[2330]()
zOo[11]=function(c)c.ill={sev=1,days=0,len=4+eG(4)}end
zOo[12]=function(M)local u=a.Echo.era()if M=='grid'then return a.year()>=1880 and u.i<=3 end
if M=='motors'then return a.year()>=1900 and u.i<=4 end
if M=='air'then return u.i>=2 and u.i<=5 end
if M=='television'then return a.year()>=1950 end
return true
end
zOo[13]=function(M,z)local aT,f,c=dn(),i0:get(M),W()local a0={k=M,town=f.land and 0 or z,at=z,left=f.weeks,nat=f.land and a.W.natOf(a.st.towns[z])or nil}
aT.ev[#aT.ev+1]=a0
if f.o[1].sk or M=='influx'then
aT.waves=aT.waves or{}aT.waves[M]=a.st.day+(M=='revolt'and 3360 or 672)end
if M=='war'then aT.war=a.st.day end
cN.note('event',{'{1} · {2}.','{1} · {2}.'},0,f.t,AE(a0))if c and not c.dead and jn(a0,c.town)then
a.Bio.event(M)local CI=M=='fair'or M=='building'or M=='harvest'if CI then
aT.shown=aT.shown or{}if am.waiting()>0 or c.jail or c.army or(aT.shown[M]or 0)>a.st.day then return a0 end
aT.shown[M]=a.st.day+(a.st.detail==1 and 672 or a.st.detail==3 and 56 or 196)
end
am.push('wev'..#f.o,{k=M,town=f.land and c.town or z})end
return a0
end
zOo[14]=function()
local q,aT,c=a.st,dn(),W()for k=#aT.ev,1,-1 do
local a0=aT.ev[k]a0.left=a0.left-1
local aW,at,Fd=(A3[a0.k]or''):match('(%a+) (%a+) (%d)')if aW then
for z=a0.town==0 and 1 or a0.town,a0.town==0 and#q.towns or a0.town do
local b=q.towns[z]local K=jn(a0,z)and(aW=='world'and b[at]or b[aW])//1000*tonumber(Fd)or 0
if K>0 then a.pay(aW=='world'and'world'or{z,aW},at=='world'and'world'or{z,at},K,'event')end
end
end
if a0.left<=0 then
table.remove(aT.ev,k)if jn(a0,c.town)then cN.note('event',{'0QB','0QB'},0,i0:get(a0.k).t)end
end
end
local eW=aT.plan
if eW and q.day>=eW.day then
aT.plan=nil
local jd
for C,a0 in ipairs(aT.ev)do if a0.k==eW.k and jn(a0,eW.town)then jd=true end end
if not jd and q.towns[eW.town]then cN.spawn(eW.k,eW.town)end
elseif q.day>=aT.next then
aT.next=q.day+18+eG(24)
FE()end
end
zOo[15]=function(c,b,cM,aT)local n={tire=not(c.ill and c.ill.sev>=2)}for k=1,6 do if c.cash>=k*Q then n['c'..k]=true end end
if c.jail or c.prison then n.prison=true;return n end
local A=a.month()n[(A==12 or A<=2)and'winter'or A<=5 and'spring'or A<=8 and'summer'or'autumn']=true
if aT.town and aT.town~=b.id then n.road=true;return n end
n.town=true
local m,bE=a.year(),w.pop(b)if m>=1975 or m>=1955 and w.count(b,'block')>0 then n.modern=true elseif bE<1500 and m<1985 then n.old=true end
if m>=1958 and(n.modern or m>=1975)then n.tv=true end
if m>=1996 then n.net=true end
n[bE>=1500 and'city'or'small']=true
if c.job and c.job.town==b.id and a.weekday()<=5 then n.job=true end
if cM=='home'then n.home=true elseif cM=='street'then n.street=true end
local x=tb(b.id)
if x and x.rel>=35 then n.friend=true end
if c.ill then n.ill=true end
for j=1,#b.plots do
local g=b.plots[j]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then n.firm=true;break end
end
if c.mayor==b.id then n.mayor=true end
if c.cash<5*Q then n.poor=true elseif c.cash>=400*Q then n.rich=true end
return n
end
end
do
local BM,E,E8,L,N,Q,a,ak,am,js,l1=Sim.coldEnv[2331]()
zOo[16]=function()local q,c=a.st,a.st.hero
if not c or c.dead or am.waiting()>0 then return end
local A=js()if q.day-A.reqDay>=(q.detail==1 and 104 or q.detail==3 and 28 or 56)and a.rnd(100)<=22 then
local o={}for C,g in ipairs(c.pp)do
if not g.kin and g.town==c.town and g.rel>=32 and q.day-(g.reqDay or-99)>=56 then o[#o+1]=g end
end
if o[1]then
local g=o[a.rnd(#o)]local d2={1,2,3,4}if c.job then d2[#d2+1]=5 end
if c.hasRec then d2[#d2+1]=6 end
local iX=a.Self.choose(d2,'req')
if iX==A.reqTpl then iX=d2[1]==iX and d2[2]or d2[1]end
local r7=iX==1 and(24+a.rnd(5)*6)*Q or iX==2 and 30*Q or iX==3 and 10*Q or iX==4 and 8*Q
or iX==5 and N(40,E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)//6)or 16*Q
if am.push('tk_req',l1(g,{tpl=iX,amt=r7,v=a.rnd(#ak:get('req'..iX)[5]+1)-1}))then
A.reqDay,A.reqTpl,g.reqDay=q.day,iX,q.day
return
end
end
end
if q.day>=A.palNext then
local o={}for C,g in ipairs(c.pp)do if not g.kin and not g.mate and g.town==c.town and g.rel>=55 then o[#o+1]=g end end
if o[1]then
local g=o[a.rnd(#o)]local f=E8(g,A)local n=f and BM[f]
if f and am.push('tk_pal',l1(g,{k=f,v=n and N(n%100*Q,L(c.cash//100*(n//100),20000*Q))or nil}))then
A.used[f]=(A.used[f]or 0)+1;A.palLast=f
if f=='wed'then g.wed=a.year()end
A.palNext=q.day+120+a.rnd(200)end
end
end
end
end
do
local Q,W,a,am,fg,gE,vK,vO,w=Sim.coldEnv[2332]()
zOo[17]=function(dF)local c,q=W(),a.st
local S,K=c.job,0
if S then
local f=w.at(q.towns[S.town],S.plot)
local P=f and vO[f.id]if P then
for C,z in ipairs(P)do
if gE(z,400,S.tier)then K=K+500;if dF and K>=dF then return z,true end end
end
end
if q.day-S.since>=56 then
for C,z in ipairs(fg)do if gE(z,900)then K=K+100;if dF and K>=dF then return z,true end end end
end
end
for C,z in ipairs(vK)do if gE(z,900)then K=K+a.Self.weight(a.Self.AFF:get(z));if dF and K>=dF then return z end end end
return not dF and K or nil
end
zOo[18]=function(z,i,v)i.id=z
if not am.push('day',i)then return false end
a.st.seen[z]=a.st.day
v.last=a.st.day
return true
end
zOo[19]=function(v)local c,q=W(),a.st
local ac,R=c.home,{}if ac and ac.town==c.town and(ac.own or ac.kin)then
local b=q.towns[ac.town]local f,g=w.at(b,ac.plot)if f and f.cap>0 and w.isOpen(b,ac.plot)then
R[1],R[2]='house_mice','house_wall'if w.condOf(g)<=7 then R[#R+1]='house_leak';R[#R+1]='house_leak'end
local od=f.garden
if ac.own and a.House then
od=a.House.has('garden')if w.numOf(g)>0 and a.House.has('rent')then R[#R+1]='house_lodger'end
end
local A=a.month()if od and(A==8 or A==9)then R[#R+1]='house_orchard';R[#R+1]='house_orchard'end
end
end
if c.cash>=600*Q then R[#R+1]='house_guests'end
if#R==0 or a.rnd(3)>1 then return end
local z=a.Self.choose(R)if z and z~=v.hl and am.push(z,{})then
v.hl,v.last=z,q.day
v.h=q.day+35+a.rnd(30)return true
end
end
end
do
local DK,E,L,N,Q,W,a,aM,ag,c6,fP,fY,fc,i2,j8,pL,rf,tx,w4=Sim.coldEnv[2333]()
zOo[20]=function(c,x,p)local gT,e9,aA=pL(c,x,p)if aA>0 then w4(a.st.towns[p.town],p.work,aA)end
for C,f in ipairs(x.kids)do if f.work then w4(a.st.towns[f.wt],f.work,tx(c,f))end end
if gT==0 and e9==0 then x.bad=nil;return end
local lB=L(gT,N(0,c.stock-2))c.stock=c.stock-lB
local bL=e9+(gT-lB)*10
local dM=L(bL,N(0,c.cash))a.pay('hero',{c.town,'biz'},dM,'family')if dM>=bL then x.bad=nil;return end
local fy=false
for C,f in ipairs(x.kids)do if not f.away then f.bond=N(0,f.bond-3);fy=true end end
if p then p.love=N(0,p.love-3)end
E.fx({mood=-6})x.bad=(x.bad or 0)+1
if fy then a.news({'0uJ','0uJ'},0)end
if x.bad>=3 then
local dj=false
for C,f in ipairs(x.kids)do if f.sch or f.tut then f.sch,f.tut,dj=nil,nil,true end end
if dj then a.news({'0uK','0uK'},0)end
x.bad=nil
end
end
zOo[21]=function()local q,c=a.st,W()if not c or c.dead then return end
local x,p=ag(),fP()if x.m and not p then
x.m,x.want=nil,nil
if c.sex~=2 then x.due=nil end
local co=q.scenes
if co then for j=#co,1,-1 do if co[j].a.p then table.remove(co,j)end end end
aM('kn_widow',{})
end
for k=1,2 do
local I,g='k'..k,j8(k)if g then x[I]=g.town
elseif x[I]then
aM('kin_dead',{kin=k,f=k==1,c=x[I]})x[I]=nil
if not x.k1 and not x.k2 and x.hk and c.home and c.home.own then aM('kin_house',{c=c.home.town})end
end
end
x.hk=c.home and c.home.kin and true or nil
if not p and#x.kids==0 and not x.k1 and not x.k2 then return end
DK(c,x,p)if p then
local jo,fZ=q.day-(p.seen or 0),p.town~=c.town
if jo>21 or(fZ and jo>10)then p.love=N(0,p.love-(fZ and 3 or 2))elseif p.mate>=2 and p.love<90 then p.love=p.love+1 end
if p.rel<40 then p.rel=40 end
p.last=q.day
local nu=rf(p)if nu then p.home=c.home.plot end
local i={p=1,f=p.f}if p.love<=12 and aM('leaving',i)then return end
if p.mate==2 and p.love>=75 and not p.asked and nu and aM('wedding',i)then p.asked=q.day;return end
if p.asked and q.day-p.asked>120 then p.asked=nil end
if q.day%28==0 and x.want and not x.due and nu and p.love>=50 and p.f~=(c.sex==2)and#x.kids<6
and(p.f and p.age or E.age())<45 and a.rnd(4)==1 then
x.due,x.want=q.day+250+a.rnd(25),nil
aM('expecting',i)end
end
if x.due and q.day>=x.due and(not p or rf(p))and aM('born',{f=a.rnd(2)==1,i=a.rnd(12)})then x.due=nil;return end
for j,f in ipairs(x.kids)do
local i=fc(f)for C,ad in ipairs(i2)do
if i>=ad and f.done<ad and not f.away then
if i>ad+1 then f.done=ad
elseif aM('k'..ad,{k=j,f=f.f})then f.done=ad;return
else break end
end
end
end
if not c6()then return end
if#x.kids>0 and q.day>=(x.kn or 0)and a.rnd(3)==1 then
local aF={}for j,f in ipairs(x.kids)do
local i=fc(f)if not f.away then
if f.sch==2 then aF[#aF+1]={'kn_snob',j,26*Q}elseif f.sch==3 then aF[#aF+1]={'kn_night',j}end
if i>=8 and i<=16 then aF[#aF+1]={'kn_gift',j,20*Q};aF[#aF+1]={'kn_fight',j};aF[#aF+1]={'kn_talk',j}end
end
end
local u=aF[1]and aF[a.rnd(#aF)]if u and u[1]~=x.lastKn and aM(u[1],{k=u[2],f=x.kids[u[2]].f,v=u[3]})then x.lastKn,x.kn=u[1],q.day+70+a.rnd(90);return end
end
if q.day<x.gap then return end
local aF={}if rf(p)then for C,n in ipairs(fY)do aF[#aF+1]={n,{p=1,f=p.f}}end end
for j,f in ipairs(x.kids)do
if f.away and fc(f)>=18 then aF[#aF+1]={(f.bond>=60 and c.cash<40*Q)and'k_help'or'k_letter',{k=j,f=f.f}}end
end
if not(c.home and c.home.kin)then
for k=1,2 do
local g=j8(k)if g and not g.sick then
local l=a.hash(q.seed,q.day,k)%4
aF[#aF+1]={g.age>=62 and l<2 and'kin_ill'or l%2==1 and'kin_parcel'or'kin_help',{kin=k,f=k==1,c=g.town}}end
end
end
if#aF>0 and a.rnd(3)==1 then
local u=aF[a.rnd(#aF)]if u[1]~=x.last then
local Ck=u[1]=='kin_ill'and a.Household.bills(j8(u[2].kin))if Ck or aM(u[1],u[2])then x.last,x.gap=u[1],q.day+26+a.rnd(24)end
end
end
end
end
do
local E,J,L,N,V,a,aQ,be,cU,d3,eP,gj,hm,hy,i7,iI,j6,jL,kP=Sim.coldEnv[2335]()
zOo[22]=function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local t,e,b=cU(),i7(),E.town()local dl=gj()if t.mon~=dl then t.mon,t.b,t.used=dl,{},{}end
if t.cb~=q.day//14 then t.cb,t.cs=q.day//14,{}end
local ag,ac=j6(b),iI(b)local K={mood=0,stress=0,health=0,energy=0,cash=0,food=0}local gA,A=0,a.month()
local function fV(z,Cw)local u=jL:get(z)local bv=not(u.hot and(A<6 or A>8))and not(u.cold and not a.winter())and not(u.hands and not(c.job and c.job.tier==1))and not(u.water and not(ag.sea or J.around(b,'w')>0))and not(kP(z,'H')and not ac)if bv then
for f,y in pairs(u.wk or K)do if u.wk then K[f]=K[f]+y end end
if u.craft and(q.day//7)%u.craft==0 then gA=gA+1 end
if u.bad and a.rnd(100)<=u.bad[1]then eP.fx(u.bad[2],b);be(u.bad[3])end
end
if not Cw then return end
local g8=u.lose
if g8 and a.rnd(100)<=g8[1]and not(g8[3]and ag.cls<g8[3])and not c.jail then d3(z);be(g8[2]);return end
local C,v,C,C,C,C,C,C,f0=hy(z)local r=(t.w[z]or(f0>0 and f0 or 50))-1
t.w[z]=r
if r<=0 then
d3(z)be(v==4 and{'0+1','0+1'}or z==65 and{'0+2','0+2'}or v==5 and{'0+3','0+3'}or{'0+4','0+4'},{u[1][1],u[1][2]})
end
end
local c8={}for z in pairs(e)do if z>=18 and aQ(z)>0 and not kP(z,'n')then c8[#c8+1]=z end end
table.sort(c8)for C,z in ipairs(c8)do fV(z,true)end
if ac then
c8={}for I,k in pairs(t.loc)do if I//100==b.id and k>0 and I%100>=18 and kP(I%100,'H')and aQ(I%100)==0 then c8[#c8+1]=I%100 end end
table.sort(c8)for C,z in ipairs(c8)do fV(z)end
end
eP.fx({mood=V(K.mood,-5,7),stress=V(K.stress,-7,5),health=K.health>0 and L(2,K.health)or nil,energy=V(K.energy,-8,8),food=V(K.food,0,14),cash=K.cash~=0 and K.cash or nil},b)
if gA>0 and c.skill<45 then c.skill=c.skill+L(2,gA)end
if hm(4)then c.dress=100 end
for C,y in ipairs(t.cars)do
if not(c.home and c.home.town==y.t and a.House and a.House.has('garage'))then
y.w=y.w+1
if y.w>=20 then y.w=0;y.c=N(1,y.c-1)end
end
end
end
end
do
local E,FA,G,G9,Gr,Q,V,W,a,aA,aB,aH,aO,ai,am,an,bV,bw,cE,ct,dH,eM,hb,jS,mP,rx,s,v6,w,zZz=Sim.coldEnv[2336]()
zOo[23]=function(k,aw,aL)local c=W()local b=a.st.towns[c.town]local bk={b.id,aw or(k>0 and'folk'or'biz')}if k>0 then
k=math.max(0,math.min(k,b[bk[2]]))
a.pay(bk,'hero',k,aL or'luck')else
k=-math.max(0,math.min(-k,c.cash))a.pay('hero',bk,-k,aL or'cure')end
return k
end
zOo[24]=function(o)if type(o)=='number'then return o end
local c,m,aa=W(),a.year(),not ct()if o=='side'then return aa and(m<1945 and 3 or 1)or 12
elseif o=='heart'then return aa and(m<1960 and 8 or 4)or 18
elseif o=='noclinic'then return aa and 0 or 100
elseif o=='river'then return math.max(2,7-E.q(2)-c.energy//20)elseif o=='roof'then return math.max(1,3-E.q(3)//2)elseif o=='gas'then return math.max(1,4-E.q(6)-E.q(4)//2)elseif o=='slip'then return(4-E.q(3))*8 end
return aB.odds(o=='wits'and 4 or 6,o=='wits'and 12 or 8)end
zOo[25]=function(x,i)local c=W()local a4=a.Self.apply(x,{as={cash='_',gain='_',bet='_',trait='_',ill='_'},floor=5,why='ill'})local o=x.cash and aA(a.px(x.cash*Q),x.who)or x.bet and aA(-i.v,'folk')or 0
if x.gain then zZz.oc0=aA((x.gain[1]+ai(x.gain[2]))*Q);o=zZz.oc0 end
if x.bet==3 then zZz.oc0=aA(i.v*3);o=o+zZz.oc0 end
if o~=0 then a4[#a4+1]=(o>0 and'+'or'')..a.money(o)end
local F=#a4>0 and'\n'..a.Self.words(a4)or''if x.hurt then F=F..'\n'..aB.hurt(x.hurt,nil,'ill')end
if x.cut then a.BodyParts.set(c,x.cut,1)end
if x.ill then c.ill={sev=x.ill,days=0,len=6}end
if x.trait then aB.give(i.q)end
if x.shun then aB.temper().no[i.q]=true end
return F
end
zOo[26]=function(D,i)local gD,jV,x,au=D.die,D.alt,D[2],D[3]
if gD and ai(100)<=a.risk(hb(gD[1]))then aB.kill(gD[2],gD[3]);return G(gD[3])end
if jV and ai(100)<=hb(jV[1])then x,au=jV[2]or x,jV[3]or au end
if x.open then
table.remove(a.st.scenes,1)s.stack[#s.stack]={'care',x.open}a.note(G(au))return false
end
local dE=an(x,i)return aO(au,i)..dE
end
zOo[27]=function(c)local n=aB.temper()local r,dv,iY,av,k=n.was,c.jail,c.cash+c.bank,0,0
local function ab(f,me)if me then aB.lived(f)end end
ab('poor',iY<15*Q);ab('cell',dv);ab('glad',c.mood>=78 and not dv);ab('sad',c.mood<35);ab('sick',c.ill or c.inj)local v7=not dv
for C,g in ipairs(c.pp)do if g.mate or not g.kin and(g.rel or 0)>=55 then v7=false end end
ab('alone',v7);ab('fame',bw(c)>=50)
if r then
ab('toil',c.job and c.shifts-r.s>=6)ab('hurt',c.health<=r.h-14 and c.health<70)ab('swing',r.c>=100*Q and(iY>r.c*8//5 or iY<r.c//2))end
for C in pairs(c.seen)do k=k+1 end
for C,y in pairs(c.crafts or{})do if y>av then av=y end end
n.c.towns,n.c.craft=k,av//100
n.was={h=c.health,c=iY,s=c.shifts}end
zOo[28]=function(c)local n,Y=aB.temper(),a.st.day
bV(c)for C,f in ipairs(jS)do local r=n.have[f]and aH:get(f).w;if r then E.fx(r,'gloom')end end
if n.have.thrift and ai(4)==1 and c.stock<20 then c.stock=c.stock+1 end
if not c.jail and not c.army then
if n.have.hands then aA((2+ai(5))*Q,'folk','wages')end
if n.have.work and c.job and c.job.town==c.town then aA(E.pay(E.town(),c.job.tier,c.job.plot)*6//100,dH(c)[2],'wages')end
end
if n.have.road then
if n.at==c.town then n.stay=(n.stay or 0)+1;if n.stay>45 then E.fx({mood=-2})end else n.at,n.stay=c.town,0 end
end
if am.waiting()>0 or c.jail or c.army or ai(3)>1 then return end
local f=Y-(n.d or-999)>=120 and FA(n)if f then n.d=Y;am.push('te_'..f,{q=f})elseif n.have.light and not n.u1 and ai(30)==1 then n.u1=true;am.push('te_urge',{})elseif n.have.risk and ai(40)==1 and c.cash>=10*Q and Y-(n.u2 or-999)>900 then
n.u2=Y
am.push('te_idle',{v=V(c.cash//10,5*Q,2000*Q)})end
end
zOo[29]=function()local c,Y=W(),a.st.day
if c.dead then return end
local cT,p=aB.clocks(),c.inj
if p then
local ax=a.year()<1943
if not p.c and(p.k=='cut'or p.k=='burn')and not(c.ill and c.ill.sev==2)and ai(100)<=(ax and 14 or 6)then
c.ill={sev=2,days=0,len=6}cE({'165','165'})
elseif not p.c and p.k=='cut'and c.ill and c.ill.sev==2 and ai(100)<=(ax and 16 or 5)then
aB.maim(ai(2)==1 and'arm'or'leg',{'166','166'})end
p.w=p.w-1
if p.w<=0 then
c.inj=nil
local k=p.k=='leg'and 2 or p.k=='arm'and 3
if not p.c and k and ai(100)<=30 then
c.stats[k]=math.max(1,c.stats[k]-1)cE({'167','167'},eM:get(p.k).n,E.STATS[k][1])else cE({'168','168'},eM:get(p.k).n)end
end
end
if ai(48000)<=a.risk(v6())then
local ax=E.age()>=65
return aB.kill(ax and'age'or'heart',ax and{'169','169'}or{'16A','16A'})
end
for C,f in ipairs(rx)do
local u=c.ail and c.ail[f]if not u then
local e5=G9(c,f)if c.pred==f and((c.stress or 0)>=60 or c.food<30)then e5=e5+e5//2 end
if ai(480000)<=a.risk(e5)then aB.catch(f)end
elseif mP(u)then
elseif u.s==3 then
local v=eM:get(f)
E.fx({health=-1},f)if ai(1000)<=a.risk(v.d)then return aB.kill(f,{'16B','16B'})end
elseif ai(1000)<=(f=='tumor'and 40 or 13)then
local v=eM:get(f)u.s,u.v=u.s+1,true
cE({'{1}: {2}. {3}','{1}: {2}. {3}'},v.n,v.s,u.s==3 and{'16C','16C'}or{'16D','16D'})
end
end
if Y>=cT.next and not c.jail and not c.army then
local qb=c.ail and c.ail.heart
local P={}for z in('b_side b_gas b_river b_mush b_dog b_roof b_bone'):gmatch('%S+')do
local ad=cT.seen[z]if z=='b_side'and a.BodyParts.get(c,'appendix')==0 and ai(80)==1 or z~='b_side'and(not ad or Y-ad>6720)then P[#P+1]=z end
end
local z=qb and qb.s>=2 and not mP(qb)and ai(3)==1 and'b_heart'or not qb and E.age()>=48 and ai(9)==1 and'b_heart'or P[1]and a.Self.choose(P)if not z then cT.next=Y+60 elseif am.push(z,{})then cT.seen[z],cT.next=Y,Y+900+ai(900)end
end
Gr(c)local fL=c.bond
if fL then
local S,b=c.job,a.st.towns[fL.town]if S and S.town==fL.town and S.plot==fL.plot then
fL.w=fL.w-1
if fL.w<=0 then c.bond=nil end
else
c.bond=nil
if w.isOpen(b,fL.plot)then
local K=math.min(c.cash,fL.fee*fL.w//8)
a.pay('hero',{b.id,w.at(b,fL.plot).pub and'gov'or'biz'},K,'study')a.news({'16E','16E'},0,a.money(K))end
end
end
end
end
do
local E,J,L,N,Q,_,a,aH,am,aq,bM,bR,iS,rI,w=Sim.coldEnv[2337]()
zOo[30]=function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local r,Y,S=bM(),q.day,c.job
local l,b
if S then
b=q.towns[S.town]l=iS(b,S.plot)if(S.wn or 0)>=3 then
local k=(S.wks or 0)+1
S.wks=k
if k%4==0 then c.hasRec=true end
if k==4 and c.town==b.id then
local aw=_.chance(b,S.plot,100)if aw then aw.rel=aw.rel+10;a.news({'1F-','1F-'},b.id,_.full(aw))end
end
if k%96==0 and c.stats then
local f=l and(l[2]==3 and 1 or l[2]==2 and 2 or 4)or 2
if c.stats[f]<6 then c.stats[f]=c.stats[f]+1 end
end
end
S.wn=0
end
if c.jail or c.army then return end
for f=#r.log,1,-1 do
local u=r.log[f]if Y>=u.d and am.waiting()==0 and(u.s==3 or S)then table.remove(r.log,f);am.push('wk2',{id=u.s==3 and'ht'or'hcl',kd=u.k});break end
end
if S and c.town==b.id and not r.trip and not r.run and not c.ill then
local uY=S.wks or 0
if Y>=r.tn and uY>=3 and not c.mayor and l and l[4]~=''and(S.tier>=2 or a.rnd(4)==1)then
local j9,R={},{}for f in l[4]:gmatch('%a+')do j9[#j9+1]=f end
for C,bs in ipairs(J.roadsOf(b.id))do
local p=q.towns[bs[1]==b.id and bs[2]or bs[1]]if J.natOf(p)==J.natOf(b)and w.has(p,'bed')then R[#R+1]=p.id end
end
if R[1]then
local ed=j9[a.rnd(#j9)]r.tn=Y+75+a.rnd(60)if am.push('wk3',{id='tof',c=R[a.rnd(#R)],kd=ed,n=aH:get(ed)[3]+a.rnd(3),m=40+E.pay(b,S.tier,S.plot)*6//100})then return end
end
end
if Y>=r.tw and am.waiting()==0 and uY>=2 and a.rnd(3)==1 then
local f=a.Self.choose({1,2,3,4},'wj')if f~=r.tl and am.push('wk3',{id='j'..f,f=a.rnd(2)==1})then r.tl,r.tw=f,Y+(q.detail==1 and 140 or q.detail==3 and 40 or 70)+a.rnd(30)end
elseif l and Y>=r.hn and Y-r.hl>=7 and uY>=1 and am.waiting()==0 and rI:get(l[3])[2]then
if am.push('wk2',{id='hc',kd=l[3]})then r.hn=Y+(28+a.rnd(21))*L(3,1+r.hk//15)end
end
end
if not S and c.cash<6*Q and c.health>15 then
local k=bR({c.town,'biz'},E.pay(E.town(),1)*(30+E.q(1)*2)//100,'wages')c.energy=N(10,c.energy-12)
if k>0 and Y>=(r.poor or 0)then
r.poor=Y+28
a.news({'1G0','1G0'},c.town,aq(k))end
end
end
end
do
local D7,DH,E,Eo,a,a6,am,fb,jW,w=Sim.coldEnv[2338]()
zOo[31]=function()local q=a.st
local c,A=q.hero,q.mon
if not A or not c or c.dead then return end
local Y,b=q.day,E.town()if A.ln[1]then D7(c,A)end
if A.a then
Eo(A)if next(A.own)and fb()and am.waiting()==0 and a6(q.seed,Y,5,71)%30==0 then
local j=2+a6(q.seed,Y,6,71)%(#A.a-1)if A.a[j].k==2 and not A.a[j].dead then am.push('sx_tip',{i=j})end
end
end
if next(A.ipo)then DH(c,A)end
for I,v in pairs(A.o)do
local bg=Y-(v.u or 0)if v.paid then if not v.f and bg>=336 then A.o[I]=nil end
elseif bg>56 then A.o[I]=nil end
end
local B=A.j[b.id]if B and B.r~=0 and(B.hush or 0)<Y and w.has(b,'ads')and a.rnd(6)==1 then
if(B.paid or 0)>Y or B.r>=25 then jW(b,B,true)elseif B.r<=-25 then jW(b,B,false)end
end
end
end
do
local L,N,V,a,aM,ak,aq,bR=Sim.coldEnv[2339]()
zOo[32]=function(n,c,Y)for k,p in ipairs(n.sk)do
if Y>=p.t then
p.t=p.t+168
local r,l=ak:get(59)[p.x][1],a.rnd(100)+(p.q-50)*12//100
if a.rnd(1000)<=V(28-(p.q-50)*7//10,8,60)then
table.remove(n.sk,k)a.news({'1Tp','1Tp'},0,r,aq(p.p))
return aM(54,{fr=p.fr,x=p.x,v=p.p},true)end
if l<=38 then p.v=N(1,p.v*93//100);return end
local v=bR({p.town,'biz'},p.v*(l<=85 and 4 or 6)//100)p.dv=p.dv+v
if v>0 then a.news({'1Tq','1Tq'},0,r,aq(v))end
p.v=L(50000000,p.v*(l<=85 and 103 or l<=97 and 120 or 180)//100)return l>97 and aM(55,{fr=p.fr,x=p.x,i=p.id,v=p.v},true)end
end
local i=n.ask
if i and Y>=i.d then n.ask=nil;i.k=nil;return aM(53,i,true)end
if Y<(n.snx or 90)or a.rnd(3)>1 then return end
local p,f,y=n.sk[a.rnd(N(1,#n.sk))]
if p and a.rnd(2)==1 then
if Y-p.d<100 then return end
f=55+a.rnd(3)p=aM(f,{fr=p.fr,x=p.x,i=p.id,v=f==56 and N(200,p.v*3//10)or p.v*(105+a.rnd(35))//100})elseif#n.sk<4 and c.cash>=2400 then
local P={}for C,g in ipairs(c.pp)do if(g.rel or 0)>=36 and not g.dead and g.n~=n.lastn then P[#P+1]=g end end
local g,r=P[1]and P[a.rnd(#P)],11
if not g then return end
for C=1,40 do
local h=a.rnd(16)local ex=ak:get(59)[h]if h>1 and a.year()>=ex[2]and a.year()<=ex[3]then r=h;break end
end
p=aM(52,{fr={f=g.f,n=g.n,s=g.s,name=g.name},x=r,v=V(c.cash//5,1200,1600000),q=22+a.rnd(52)+g.rel//10})
if p then n.lastn=g.n end
end
if p then n.snx=Y+100+a.rnd(90)end
end
end
do
local E,L,N,Q,a,am,be,bw,cm,eS,fg,hV,hu,kj,pI=Sim.coldEnv[2340]()
zOo[33]=function(b,k)local y,n=(k<0 and-k or k)*kj(b)//100,1
while y//n>=100 do n=n*10 end
return(y+n//2)//n*n*(k<0 and-1 or 1)end
zOo[34]=function(t,k)
t.p=N(0,t.p+k)if t.p>=fg:get(t.k)[2]*10 and not t.e then hu(t)end
end
zOo[35]=function(o,c)local X,B=o.of,pI()if not X and not B then o.dirt,o.honor=N(0,o.dirt-1),0;return end
local b=a.st.towns[X and X.c or B.town]if o.st==3 then
local k=X and(20+eS(b)*15)*Q or(4+eS(b)*3+B.tier*4)*Q
k=L(k,N(0,b.biz))
a.pay({b.id,'biz'},'hero',k,'bribe')o.honor=0
if X then X.susp,X.took=L(100,X.susp+3),X.took+k else o.dirt=L(100,o.dirt+3)end
elseif o.st==1 then
o.honor=o.honor+1
if X then X.susp=N(0,X.susp-1);if o.honor%2==0 then X.appr=L(100,X.appr+1)end
else
o.dirt=N(0,o.dirt-2)if o.honor>=12 then
o.honor=0
B.plus=(B.plus or 0)+E.pay(b,B.tier,B.plot)*6//100
bw(b.id,4)be({'1dj','1dj'},0)end
end
else o.dirt=N(0,o.dirt-1)end
if B and o.dirt>8 and a.rnd(1000)<=o.dirt*(11+cm(b)*2)//10 then
local K=(60+o.dirt*2)*Q
o.dirt=0
E.lose({'1dk','1dk'})hV('corrupt',b.id,K,{'1dl','1dl'})
return
end
if a.st.day>=(o.gnext or 0)and c.town==b.id then
local v=X and X.susp or o.dirt
local f=v>=22 and a.rnd(2)==1 and'g5'or o.st==1 and a.rnd(4)==1 and'g6'or'g'..a.rnd(4)if f~=o.glast and am.push(f,{c=b.id})then o.glast,o.gnext=f,a.st.day+18+a.rnd(16)end
end
end
end
Sim.ov=zOo error('',0)
