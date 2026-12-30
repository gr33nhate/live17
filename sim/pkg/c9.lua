local zOo={}
do
local a,bt,i4,jp,lI,y=Sim.coldEnv[2309]()
zOo[1]=function(c,k,aP)local g,f=y.at(c,k)if g.cap>0 and i4(f)>0 then a.st.outside=a.st.outside+i4(f)end
c.plots[k]=bt(f&63,lI,0,y.ownerOf(f),jp(f))y.touch(c)if a.Hero and a.st.hero then a.Hero.closed(c,k,aP)end
end
end
do
local E,a,ag,y=Sim.coldEnv[2310]()
zOo[2]=function(c,k,aP)local b=a.st.hero
if b.job and b.job.town==c.id and b.job.plot==k then
E.lose({'02Q','02Q'})if a.Echo then a.Echo.push('tl_shut',{})end
end
if b.home and b.home.town==c.id and b.home.plot==k then b.home=nil end
if a.People then a.People.closed(c,k)end
end
zOo[3]=function(b,ck)
local cR=b.ill
if not cR or cR.sev~=1 or cR.len<=cR.days+1 then return false end
cR.len=math.max(cR.days+1,cR.len-ck)return true
end
zOo[4]=function(b)local q=a.st
local ae=b.home
local O=0
for B,c in ipairs(q.towns)do
for k=1,#c.plots do
local f=c.plots[k]
if f>>16&3==2 and f&63>0 and not(ae and ae.town==c.id and ae.plot==k)then
local m=y.yield(c,k)local az=ag.list[f&63].cap>0 and'folk'or'biz'if m>0 and c[az]>=m then a.pay({c.id,az},'hero',m,'profit');O=O+m end
end
end
end
if O>0 then a.news({'02U','02U'},b.town,a.money(O))end
if ae and ae.flat then
local c=q.towns[ae.town]if y.at(c,ae.plot)then a.pay('hero',{c.id,'biz'},math.min(b.cash,a.A.flatFee(c,ae.plot,ae.flat)),'rent')else b.home=nil end
end
if ae and ae.rent then
local c=q.towns[ae.town]local g3=y.rentAt(c,ae.plot)
if b.cash>=g3 then
a.pay('hero',{c.id,'biz'},g3,'rent');ae.owe=0
if ae.town~=b.town then a.news({'02V','02V'},0,y.pair(c),a.money(g3))end
else
ae.owe=(ae.owe or 0)+1
if ae.owe>=2 then
b.home=nil
a.news({'02W','02W'},b.town)else
a.news({'02X','02X'},b.town)
end
end
end
b.tried={}ae=b.home
if ae and ae.town==b.town then
local c=q.towns[ae.town]local O=a.winter()and 70 or 40
if b.cash>=O then a.pay('hero',{c.id,'biz'},O,'keep')else
E.fx({clean=-20,mood=-8})a.news(a.winter()and{'02Y','02Y'}or{'02Z','02Z'},b.town)
end
end
if(b.dress or 0)>0 then b.dress=b.dress-1 end
end
end
do
local E,M,N,Z,a,aV,d,oN,xm,y=Sim.coldEnv[2312]()
zOo[5]=function(as,D)D=D or{}local h=as
if D.as then
h={}for g,w in pairs(as)do
if D.as[g]or h[g]==nil then h[D.as[g]or g]=w end
end
end
local q,b=a.st,a.st.hero
local c=D.town or E.town()local a5=D.parts or{}local ca={}local function ad(g,j)ca[g]=j;if j~=0 then a5[#a5+1]={xm[g],oN(j)}end end
if h.price and b.cash<h.price then
return nil,a.F(d(-256),a.money(h.price))
end
if h.civicWork then
local am=a.Civic.project(c,h.civicWork,h.price)if am then return nil,am end
end
if h.price then
a.pay('hero',{c.id,'gov'},h.price,'project')ca.cash=-h.price
a5[#a5+1]='-'..a.money(h.price)end
if h.itemId then a.Things.give(h.itemId)end
local o=h.cash
if o and o~=0 then
local j=o*(D.unit or(a.Story and a.Story.RATE or 40))if j>0 then
local gt=h.from or D.from or'folk'local bz=gt~='world'and(c[gt]or 0)>=j and{c.id,gt}or'world'a.pay(bz,'hero',j,h.why or D.pay or'scene')else
j=-M(-j,b.cash)local pA=h.to or D.to or'folk'
if j<0 then a.pay('hero',pA=='world'and'world'or{c.id,pA},-j,h.why or D.pay or'scene')end
end
ca.cash=(ca.cash or 0)+j
if j~=0 then a5[#a5+1]=(j>0 and'+'or'-')..a.money(math.abs(j))end
end
if h.stress and a.Mind then a.Mind.change(b,h.stress)end
local dy=(h.mood or 0)-(h.stress or 0)
for B,g in ipairs({'health','energy','food','mood','clean'})do
local v=g=='mood'and dy or h[g]if v and v~=0 then
local cf=b[g]if v<0 and(g=='health'or g=='food')then v=-M(-v,N(0,cf-(D.floor or 15)))end
if v~=0 then E.fx({[g]=v},D.why)end
ad(g,b[g]-cf)end
end
if h.skill and h.skill~=0 then
local j=Z(b.skill+h.skill,0,N(b.skill,D.top or 100))-b.skill
b.skill=b.skill+j;ad('skill',j)end
local n=(h.stock or 0)+(h.rations or 0)*2
if n~=0 then local j=N(0,b.stock+n)-b.stock;b.stock=b.stock+j;ad('stock',j)end
if h.fame and h.fame~=0 then local cf=b.fame and b.fame[c.id]or 0;ad('fame',aV.fame(c.id,h.fame)-cf)end
if h.rec then b.hasRec=true;a5[#a5+1]={xm.rec,''}end
if h.trust and h.trust~=0 then
local az=D.who
if not az then for B,f in ipairs(b.pp)do if f.town==c.id and not f.kin and(not az or f.rel>az.rel)then az=f end end end
if az then local cf=az.rel;az.rel=Z(cf+h.trust,0,100);az.last=q.day;ad('trust',az.rel-cf)end
end
if h.meds then E.medicate(b,D.meds or 3)end
local pQ=h.cond and h.cond~=0 and b.home
if pQ and pQ.own then
local hn=q.towns[pQ.town]local f=hn.plots[pQ.plot]local w=Z(y.condOf(f)+h.cond,1,10)if w~=y.condOf(f)then hn.plots[pQ.plot]=y.setCond(f,w);y.touch(hn);ad('cond',w-y.condOf(f))end
end
local p=h.stats
if p then b.stats=b.stats or{4,4,4,4,4,4};for k=1,#p,2 do b.stats[p[k]]=Z(b.stats[p[k]]+p[k+1],1,9)end end
if h.raise and b.job then
local j=E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)*h.raise//100
b.job.plus=(b.job.plus or 0)+j
end
if h.case and a.Law then a.Law.open(c.id,h.case[1],h.case[2]*(a.Story and a.Story.RATE or 40),h.case[3],h.case[4])end
if h.quit and b.job then E.lose(type(h.quit)=='table'and h.quit or{'041','041'})end
if h.mark then if type(h.mark)=='table'then aV.mark(h.mark[1],h.mark[2])else aV.mark(h.mark)end end
if h.body and a.BodyParts then a.BodyParts.set(b,h.body[1],h.body[2])end
if h.ail and a.Body and a.Body.catch then a.Body.catch(h.ail,true)end
aV.touch()return a5,ca
end
end
do
local Z,a,aV,eb=Sim.coldEnv[2315]()
zOo[6]=function(t,j,bD)local b=a.st.hero
if not b or j==0 or not eb.NAME[t]then return end
if not bD then
local gm=b.fame and b.fame[b.town]or 0
if gm<50 then b.repq=b.repq or{};table.insert(b.repq,{t,j,a.st.day});if#b.repq>24 then table.remove(b.repq,1)end;return end
end
b.rep=b.rep or{}b.rep[t]=Z((b.rep[t]or 0)+j,-100,100)aV.touch()end
zOo[7]=function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local p=b.repq
if p then
for k=#p,1,-1 do if q.day-p[k][3]>=21 then local u=table.remove(p,k);eb.add(u[1],u[2],true)end end
end
if q.day%28>=7 then return end
local C=b.job
local t=C and eb.at(q.towns[C.town],C.plot)if t and eb.get(t)<40 then eb.add(t,C.tier>=3 and 2 or 1,true)end
if C and C.tier>=3 and eb.get('workers')>-30 then eb.add('workers',-1,true)end
if aV.is('mayor')and eb.get('gov')<50 then eb.add('gov',2,true)end
local gm=b.fame and b.fame[b.town]or 0
local f=eb.get('press')if f<gm//2 then eb.add('press',2,true)elseif f>gm//2+5 then eb.add('press',-1,true)end
local cH=b.traits or{}if cH.record and not b.repRec then b.repRec=true;eb.add('police',-20,true);eb.add('crime',15,true);eb.add('biz',-5,true)end
if q.mil and q.mil.vet and not b.repVet then b.repVet=true;eb.add('army',20,true);eb.add('gov',5,true)end
end
end
do
local _,a,jQ,o6,tK,tt=Sim.coldEnv[2317]()
zOo[8]=function(f)if f.name then return f.name end
local i,e=(f.f and tK or tt)[f.n],o6[f.s]return{i[1]..' '..e[1],i[2]..' '..e[2]}end
zOo[9]=function(c,k)for B,f in ipairs(a.st.hero.pp)do
if f.town==c.id then
if f.work==k then
f.work=0
a.news({'0BL','0BL'},0,_.pairs(f))
end
if f.home==k then f.home=jQ(c,f.n+f.s,true)end
end
end
end
end
do
local E,M,R,a,ag,bP,ce,cy,d3,dN,i1,iR,iY,rT,sG,y=Sim.coldEnv[2331]()
zOo[10]=function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local g9=q.day//7
local hn=q.towns[b.town]for k=1,#hn.plots do
local f=hn.plots[k]if f>>16&3==2 and f>>6&3==0 and ag.list[f&63]and ag.list[f&63].cap>0 and not d3(hn,k)then iR(hn,k)end
end
local qf=0
for B,L in ipairs(ce())do
local ac=q.houses[L]local c,k=q.towns[L//1000],L%1000
local f=c and c.plots[k]or 0
local aD=f>>16&3==2
local i_=ag.list[f&63]if f&63~=ac.k or y.condOf(f)==0 or not aD and ac.inv==0 or not aD and i_ and i_.cap==0 then q.houses[L]=nil
elseif i_ and i_.cap==0 then
elseif not aD then ac.own=nil
else
ac.own=true
qf=qf+1
local g=y.at(c,k)local cS=i1(c,k)if cS and ac.m~=0 then ac.m=0 end
local bl=y.condOf(f)local r=y.isOpen(c,k)and dN(c,k,ac,cS,g)if r then
local j=y.numOf(f)
if bl<3 and j>0 then
sG(c,k,0)a.news({'0Qv','0Qv'},0,y.pair(c))elseif j>r then sG(c,k,r)elseif j<r then
local o=y.scan(c)local bc=35+bl*5+(cy(ac,'f')and 10 or 0)-(o.cap-o.res>o.cap//4 and 20 or 0)
if a.hash(q.seed,g9,L,78)%100<bc then
sG(c,k,r)a.news({'0Qw','0Qw'},0,y.pair(c))end
end
if ac.m~=1 and y.numOf(c.plots[k])>0 then
ac.w=(ac.w or 0)+(bP(ac.r,'d')>0 and 3 or 2)
if ac.w>=288 then
ac.w=0
if bl>1 then
c.plots[k]=y.setCond(c.plots[k],bl-1);y.touch(c)a.news({'0Qx','0Qx'},0,y.pair(c),bl-1)
end
end
end
end
if cS then
local m=iY(c,k,true)if m>0 and c.folk>=m then
a.pay({c.id,'folk'},'hero',m,'profit')a.news({'0Qy','0Qy'},0,a.money(m))end
end
if g9%4==0 and qf>1 then
local jS=M(b.cash,4*R)
if jS>0 then a.pay('hero',{c.id,'gov'},jS,'tax')end
end
end
end
local ac,c=rT()if ac and c.id==b.town then
local A=a.month()local BT=bP(ac.r,'o')if BT>0 and b.skill<70 then b.skill=M(70,b.skill+M(2,BT))end
local zJ=(bP(ac.r,'g')>0 and 1 or 0)+(cy(ac,'s')and(A>=11 or A<=3)and 1 or 0)+(cy(ac,'w')and 2 or 0)+(cy(ac,'y')and 1 or 0)
if zJ>0 then E.fx({health=zJ})end
if cy(ac,'g')and A>=5 and A<=10 and b.stock<12 then b.stock=b.stock+2 end
end
end
end
do
local Dt,Io,R,S,a,ag,ak,c3,dL,fj,j1,kp,uO,wI,y=Sim.coldEnv[2332]()
zOo[11]=function(b)b.ill={sev=1,days=0,len=4+fj(4)}end
zOo[12]=function(Q)local u=a.Echo.era()if Q=='grid'then return a.year()>=1880 and u.i<=3 end
if Q=='motors'then return a.year()>=1900 and u.i<=4 end
if Q=='air'then return u.i>=2 and u.i<=5 end
if Q=='television'then return a.year()>=1950 end
return true
end
zOo[13]=function(Q,z)local a1,g,b=dL(),j1:get(Q),S()local be={k=Q,town=g.land and 0 or z,at=z,left=g.weeks,nat=g.land and a.W.natOf(a.st.towns[z])or nil}
a1.ev[#a1.ev+1]=be
if g.o[1].sk or Q=='influx'then
a1.waves=a1.waves or{}a1.waves[Q]=a.st.day+(Q=='revolt'and 3360 or 672)end
if Q=='war'then a1.war=a.st.day end
c3.note('event',{'{1} · {2}.','{1} · {2}.'},0,g.t,wI(be))if b and not b.dead and kp(be,b.town)then
a.Bio.event(Q)if b.jail or b.army then return be end
if Q~='war'then
a1.shown=a1.shown or{}if ak.waiting()>0 or(a1.shown[Q]or 0)>a.st.day or not a.fresh('ev'..Q,3)then
a.news({'{1}: {2}.','{1}: {2}.'},b.town,g.t,wI(be))return be
end
a.fresh('ev'..Q,0,true)
a1.shown[Q]=a.st.day+(a.st.detail==1 and 1008 or a.st.detail==3 and 168 or 504)end
ak.push('wev'..#g.o,{k=Q,town=g.land and b.town or z})end
return be
end
zOo[14]=function()
local q,a1,b=a.st,dL(),S()for j=#a1.ev,1,-1 do
local be=a1.ev[j]be.left=be.left-1
local aR,aq,HW=(Dt[be.k]or''):match('(%a+) (%a+) (%d)')if aR then
for z=be.town==0 and 1 or be.town,be.town==0 and#q.towns or be.town do
local c=q.towns[z]local O=kp(be,z)and(aR=='world'and c[aq]or c[aR])//1000*tonumber(HW)or 0
if O>0 then a.pay(aR=='world'and'world'or{z,aR},aq=='world'and'world'or{z,aq},O,'event')end
end
end
if be.left<=0 then
table.remove(a1.ev,j)if kp(be,b.town)then c3.note('event',{'0UC','0UC'},0,j1:get(be.k).t)end
end
end
local fy=a1.plan
if fy and q.day>=fy.day then
a1.plan=nil
local kf
for B,be in ipairs(a1.ev)do if be.k==fy.k and kp(be,fy.town)then kf=true end end
if not kf and q.towns[fy.town]then c3.spawn(fy.k,fy.town)end
elseif q.day>=a1.next then
a1.next=q.day+18+fj(24)
Io()end
end
zOo[15]=function(b,c,b8,a1)local l={tire=not(b.ill and b.ill.sev>=2)}for j=1,6 do if b.cash>=j*R then l['c'..j]=true end end
if b.jail or b.prison then l.prison=true;return l end
local A=a.month()l[(A==12 or A<=2)and'winter'or A<=5 and'spring'or A<=8 and'summer'or'autumn']=true
if a.st.way or a1.town and a1.town~=c.id then l.road=true;return l end
l.town=true
local m,bL=a.year(),y.pop(c)if m>=1975 or m>=1955 and y.count(c,'block')>0 then l.modern=true elseif bL<1500 and m<1985 then l.old=true end
if m>=1958 and(l.modern or m>=1975)then l.tv=true end
if m>=1996 then l.net=true end
l[bL>=1500 and'city'or'small']=true
if b.job and b.job.town==c.id and a.weekday()<=5 then l.job=true end
if b8=='home'then l.home=true elseif b8=='street'then l.street=true end
local x=uO(c.id)
if x and x.rel>=35 then l.friend=true end
if b.ill then l.ill=true end
for k=1,#c.plots do
local f=c.plots[k]if f>>16&3==2 and f&63>0 and ag.list[f&63].cap==0 then l.firm=true;break end
end
if b.mayor==c.id then l.mayor=true end
if b.cash<5*R then l.poor=true elseif b.cash>=400*R then l.rich=true end
return l
end
end
do
local E,El,HR,M,N,R,a,ak,al,kx,nd=Sim.coldEnv[2333]()
zOo[16]=function()local q,b=a.st,a.st.hero
if not b or b.dead or E.held(b)or ak.waiting()>0 then return end
local A=kx()if q.day-A.reqDay>=(q.detail==1 and 160 or q.detail==3 and 56 or 98)and a.rnd(100)<=22 then
local o={}for B,f in ipairs(b.pp)do
if not f.kin and f.town==b.town and f.rel>=32 and q.day-(f.reqDay or-99)>=56 then o[#o+1]=f end
end
if o[1]then
local f=o[a.rnd(#o)]local eu={1,2,3,4}if b.job then eu[#eu+1]=5 end
if b.hasRec then eu[#eu+1]=6 end
local ix=a.Self.choose(eu,'req')
if ix==A.reqTpl then ix=eu[1]==ix and eu[2]or eu[1]end
local tP=ix==1 and(24+a.rnd(5)*6)*R or ix==2 and 30*R or ix==3 and 10*R or ix==4 and 8*R
or ix==5 and N(40,E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)//6)or 16*R
local qF={}
for w=0,#al:get('req'..ix)[5]do if a.fresh('rq'..ix..w,6)then qF[#qF+1]=w end end
local w=qF[1]and qF[a.rnd(#qF)]if not w then A.reqDay=q.day-60;return end
if ak.push('tk_req',nd(f,{tpl=ix,amt=tP,v=w}))then
a.fresh('rq'..ix..w,0,true)A.reqDay,A.reqTpl,f.reqDay=q.day,ix,q.day
return
end
end
end
if q.day>=A.palNext then
local o={}for B,f in ipairs(b.pp)do if not f.kin and not f.mate and f.town==b.town and f.rel>=55 then o[#o+1]=f end end
if o[1]then
local f=o[a.rnd(#o)]local g=HR(f,A)local l=g and El[g]if g and ak.push('tk_pal',nd(f,{k=g,v=l and N(l%100*R,M(b.cash//100*(l//100),20000*R))or nil}))then
A.used[g]=(A.used[g]or 0)+1;A.palLast=g
if g=='wed'then f.wed=a.year()end
A.palNext=q.day+120+a.rnd(200)end
end
end
end
end
do
local R,S,a,ak,fU,gB,xC,xH,y,zZz=Sim.coldEnv[2334]()
zOo[17]=function(dN)local b,q=S(),a.st
local T,O=b.job,0
zZz.a61=a.gap(1)if T and T.town==b.town and not q.way then
local g=y.at(q.towns[T.town],T.plot)local J=g and xH[g.id]if J then
for B,z in ipairs(J)do
if gB(z,3360,T.tier)then O=O+500;if dN and O>=dN then return z,true end end
end
end
if q.day-T.since>=56 then
for B,z in ipairs(fU)do if gB(z,5040)then O=O+100;if dN and O>=dN then return z,true end end end
end
end
for B,z in ipairs(xC)do if gB(z,5040)then O=O+a.Self.weight(a.Self.AFF:get(z));if dN and O>=dN then return z end end end
return not dN and O or nil
end
zOo[18]=function(z,i,v)i.id=z
if not ak.push('day',i)then return false end
a.st.seen[z]=a.st.day
v.last=a.st.day
return true
end
zOo[19]=function(v)
local b,q=S(),a.st
local ae,P=b.home,{}if ae and ae.town==b.town and(ae.own or ae.kin)then
local c=q.towns[ae.town]local g,f=y.at(c,ae.plot)if g and g.cap>0 and y.isOpen(c,ae.plot)then
P[1],P[2]='house_mice','house_wall'if y.condOf(f)<=7 then P[#P+1]='house_leak';P[#P+1]='house_leak'end
local pL=g.garden
if ae.own and a.House then
pL=a.House.has('garden')if y.numOf(f)>0 and a.House.has('rent')then P[#P+1]='house_lodger'end
end
local A=a.month()if pL and(A==8 or A==9)then P[#P+1]='house_orchard';P[#P+1]='house_orchard'end
end
end
if b.cash>=600*R then P[#P+1]='house_guests'end
if#P==0 or a.rnd(3)>1 then return end
local z=a.Self.choose(P)if z and z~=v.hl and a.fresh(z,4)and ak.push(z,{})then
a.fresh(z,0,true)v.hl,v.last=z,q.day
v.h=q.day+35+a.rnd(30)return true
end
end
end
do
local E,Gs,M,N,R,S,a,aS,ah,cY,eU,gp,gy,iX,j4,ld,on,rt,sU,u6,xa,y4=Sim.coldEnv[2335]()
zOo[20]=function(b,x,p)local hB,fN,aB=rt(b,x,p)if aB>0 then y4(a.st.towns[p.town],p.work,aB)end
for B,g in ipairs(x.kids)do if g.work then y4(a.st.towns[g.wt],g.work,u6(b,g))end end
if hB==0 and fN==0 then x.bad=nil;return end
local mM=M(hB,N(0,b.stock-2))b.stock=b.stock-mM
local bZ=fN+(hB-mM)*10
local ei=M(bZ,N(0,b.cash))a.pay('hero',{b.town,'biz'},ei,'family')if ei>=bZ then x.bad=nil;return end
local dR=false
for B,g in ipairs(x.kids)do if not g.away then g.bond=N(0,g.bond-3);dR=true end end
if p then p.love=N(0,p.love-3)end
E.fx({mood=-6})x.bad=(x.bad or 0)+1
if dR then a.news({'0zD','0zD'},0)end
if x.bad>=3 then
local c8=false
for B,g in ipairs(x.kids)do if g.sch or g.tut then g.sch,g.tut,c8=nil,nil,true end end
if c8 then a.news({'0zE','0zE'},0)end
x.bad=nil
end
end
zOo[21]=function(x)local q=a.st
if q.day<(x.kg or 0)then return false end
x.gk=x.gk or{}local p1={}for B,t in ipairs(x.gk)do p1[t.p]=(p1[t.p]or 0)+1 end
for k,g in ipairs(x.kids)do
local i=eU(g)if not g.wed and i>=21 and i<=40 and a.rnd(90)==1 then
if aS('k_wed',{k=k,f=g.f})then x.kg=q.day+28;return true end
elseif g.wed and q.day-g.wed>280 and i<=44 and(p1[k]or 0)<3 and#x.gk<9 and a.rnd(110)==1 then
if aS('gk_born',{k=k,r=k,f=a.rnd(2)==1,i=a.rnd(12)})then x.kg=q.day+28;return true end
end
end
if#x.gk==0 or a.rnd(4)>1 then return false end
local ax={}for k,t in ipairs(x.gk)do
local i=eU(t)for C,u in ipairs(xa)do if i>=u[2]and i<=u[3]and not(t.did or''):find(C,1,true)then ax[#ax+1]={k,C}end end
end
local u=ax[1]and ax[a.rnd(#ax)]if not u then return false end
local t=x.gk[u[1]]if not aS('gk_'..xa[u[2]][1],{g=u[1],r=t.p,f=t.f})then return false end
t.did=(t.did or'')..u[2]x.kg=q.day+50+a.rnd(90)return true
end
zOo[22]=function()local q,b=a.st,S()if not b or b.dead then return end
local x,p=ah(),gp()if x.m and not p then
x.m,x.want=nil,nil
if b.sex~=2 then x.due=nil end
local cC=q.scenes
if cC then for k=#cC,1,-1 do if cC[k].a.p then table.remove(cC,k)end end end
aS('kn_widow',{})end
for j=1,2 do
local L,f='k'..j,ld(j)if f then x[L]=f.town
elseif x[L]then
aS('kin_dead',{kin=j,f=j==1,c=x[L]})x[L]=nil
if not x.k1 and not x.k2 and x.hk and b.home and b.home.own then aS('kin_house',{c=b.home.town})end
end
end
x.hk=b.home and b.home.kin and true or nil
if not p and#x.kids==0 and not x.k1 and not x.k2 then return end
Gs(b,x,p)
if p then
local kq,fM=q.day-(p.seen or 0),p.town~=b.town
if kq>21 or(fM and kq>10)then p.love=N(0,p.love-(fM and 3 or 2))elseif p.mate>=2 and p.love<90 then p.love=p.love+1 end
if p.rel<40 then p.rel=40 end
p.last=q.day
local oX=sU(p)if oX then p.home=b.home.plot end
local i={p=1,f=p.f}if p.love<=12 and aS('leaving',i)then return end
if p.mate==2 and p.love>=75 and not p.asked and oX and aS('wedding',i)then p.asked=q.day;return end
if p.asked and q.day-p.asked>120 then p.asked=nil end
if q.day%28==0 and x.want and not x.due and oX and p.love>=50 and p.f~=(b.sex==2)and#x.kids<6
and(p.f and p.age or E.age())<45 and a.rnd(4)==1 then
x.due,x.want=q.day+250+a.rnd(25),nil
aS('expecting',i)end
end
if x.due and q.day>=x.due and(not p or sU(p))and aS('born',{f=a.rnd(2)==1,i=a.rnd(12)})then x.due=nil;return end
if E.held(b)or b.home and not iX()then return end
for k,g in ipairs(x.kids)do
local i=eU(g)for B,V in ipairs(j4)do
if i>=V and g.done<V and not g.away then
if i>V+1 then g.done=V
elseif aS('k'..V,{k=k,f=g.f})then g.done=V;return
else break end
end
end
end
if not cY()then return end
if#x.kids>0 and q.day>=(x.kn or 0)and a.rnd(3)==1 then
local ax={}for k,g in ipairs(x.kids)do
local i=eU(g)if not g.away then
if g.sch==2 then ax[#ax+1]={'kn_snob',k,26*R}elseif g.sch==3 then ax[#ax+1]={'kn_night',k}end
if i>=8 and i<=16 then ax[#ax+1]={'kn_gift',k,20*R};ax[#ax+1]={'kn_fight',k};ax[#ax+1]={'kn_talk',k}end
end
end
local u=ax[1]and ax[a.rnd(#ax)]if u and u[1]~=x.lastKn and aS(u[1],{k=u[2],f=x.kids[u[2]].f,v=u[3]})then x.lastKn,x.kn=u[1],q.day+70+a.rnd(90);return end
end
if on(x)then return end
if q.day<x.gap then return end
local ax={}if sU(p)then for B,l in ipairs(gy)do ax[#ax+1]={l,{p=1,f=p.f}}end end
for k,g in ipairs(x.kids)do
if g.away and eU(g)>=18 then ax[#ax+1]={(g.bond>=60 and b.cash<40*R)and'k_help'or'k_letter',{k=k,f=g.f}}end
end
if not(b.home and b.home.kin)then
for j=1,2 do
local f=ld(j)if f and not f.sick then
local n=a.hash(q.seed,q.day,j)%4
ax[#ax+1]={f.age>=62 and n<2 and'kin_ill'or n%2==1 and'kin_parcel'or'kin_help',{kin=j,f=j==1,c=f.town}}end
end
end
if#ax>0 and a.rnd(3)==1 then
local u=ax[a.rnd(#ax)]local L=u[1]..(u[2].kin or u[2].k or'')if u[1]~=x.last and a.fresh(L,3)then
a.fresh(L,0,true)
local E_=u[1]=='kin_ill'and a.Household.bills(ld(u[2].kin))if E_ or aS(u[1],u[2])then x.last,x.gap=u[1],q.day+26+a.rnd(24)end
end
end
end
end
do
local E,K,M,N,Z,a,aD,bw,db,ex,fd,gY,h8,iX,ij,j8,j_,lZ,lb=Sim.coldEnv[2337]()
zOo[23]=function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local t,e,c=db(),j8(),E.town()local dK=gY()if t.mon~=dK then t.mon,t.b,t.used=dK,{},{}end
if t.cb~=q.day//14 then t.cb,t.cs=q.day//14,{}end
local ah,ae=lb(c),iX(c)local O={mood=0,stress=0,health=0,energy=0,cash=0,food=0}local fW,A=0,a.month()
local function d0(z,Fc)local u=j_:get(z)local bn=not(u.hot and(A<6 or A>8))and not(u.cold and not a.winter())and not(u.hands and not(b.job and b.job.tier==1))and not(u.water and not(ah.sea or K.around(c,'w')>0))and not(lZ(z,'H')and not ae)if bn then
for g,w in pairs(u.wk or O)do if u.wk then O[g]=O[g]+w end end
if u.craft and(q.day//7)%u.craft==0 then fW=fW+1 end
if u.bad and a.rnd(100)<=u.bad[1]then fd.fx(u.bad[2],c);bw(u.bad[3])end
end
if not Fc then return end
local hU=u.lose
if hU and a.rnd(100)<=hU[1]and not(hU[3]and ah.cls<hU[3])and not b.jail then ex(z);bw(hU[2]);return end
local B,v,B,B,B,B,B,B,gD=ij(z)local r=(t.w[z]or(gD>0 and gD or 50))-1
t.w[z]=r
if r<=0 then
ex(z)bw(v==4 and{'12-','12-'}or z==65 and{'130','130'}or v==5 and{'131','131'}or{'132','132'},{u[1][1],u[1][2]})
end
end
local dw={}for z in pairs(e)do if z>=18 and aD(z)>0 and not lZ(z,'n')then dw[#dw+1]=z end end
table.sort(dw)for B,z in ipairs(dw)do d0(z,true)end
if ae then
dw={}for L,j in pairs(t.loc)do if L//100==c.id and j>0 and L%100>=18 and lZ(L%100,'H')and aD(L%100)==0 then dw[#dw+1]=L%100 end end
table.sort(dw)for B,z in ipairs(dw)do d0(z)end
end
fd.fx({mood=Z(O.mood,-5,7),stress=Z(O.stress,-7,5),health=O.health>0 and M(2,O.health)or nil,energy=Z(O.energy,-8,8),food=Z(O.food,0,14),cash=O.cash~=0 and O.cash or nil},c)
if fW>0 and b.skill<45 then b.skill=b.skill+M(2,fW)end
if h8(4)then b.dress=100 end
for B,w in ipairs(t.cars)do
if not(b.home and b.home.town==w.t and a.House and a.House.has('garage'))then
w.w=w.w+1
if w.w>=20 then w.w=0;w.c=N(1,w.c-1)end
end
end
end
end
do
local E,G,Ik,JW,Je,R,S,Z,a,aB,aC,aK,aM,aj,ak,as,bP,bi,cF,cV,ed,fa,hV,kU,og,s,tb,xZ,y,zZz=Sim.coldEnv[2338]()
zOo[24]=function(j,az,aP)local b=S()local c=a.st.towns[b.town]local bz={c.id,az or(j>0 and'folk'or'biz')}if j>0 then
j=math.max(0,math.min(j,c[bz[2]]))
a.pay(bz,'hero',j,aP or'luck')else
j=-math.max(0,math.min(-j,b.cash))a.pay('hero',bz,-j,aP or'cure')end
return j
end
zOo[25]=function(o)if type(o)=='number'then return o end
local b,m,W=S(),a.year(),not cF()if o=='side'then return W and(m<1945 and 3 or 1)or 12
elseif o=='heart'then return W and(m<1960 and 8 or 4)or 18
elseif o=='noclinic'then return W and 0 or 100
elseif o=='river'then return math.max(2,7-E.q(2)-b.energy//20)elseif o=='roof'then return math.max(1,3-E.q(3)//2)elseif o=='gas'then return math.max(1,4-E.q(6)-E.q(4)//2)elseif o=='slip'then return(4-E.q(3))*8 end
return aC.odds(o=='wits'and 4 or 6,o=='wits'and 12 or 8)end
zOo[26]=function(x,i)local b=S()local a5=a.Self.apply(x,{as={cash='_',gain='_',bet='_',trait='_',ill='_'},floor=5,why='ill'})local o=x.cash and aB(a.px(x.cash*R),x.who)or x.bet and aB(-i.v,'folk')or 0
if x.gain then zZz.pK0=aB((x.gain[1]+aj(x.gain[2]))*R);o=zZz.pK0 end
if x.bet==3 then zZz.pK0=aB(i.v*3);o=o+zZz.pK0 end
if o~=0 then a5[#a5+1]=(o>0 and'+'or'')..a.money(o)end
local F=#a5>0 and'\n'..a.Self.words(a5)or''if x.hurt then F=F..'\n'..aC.hurt(x.hurt,nil,'ill')end
if x.cut then a.BodyParts.set(b,x.cut,1)end
if x.ill then b.ill={sev=x.ill,days=0,len=6}end
if x.trait then aC.give(i.q)end
if x.shun then aC.temper().no[i.q]=true end
return F
end
zOo[27]=function(D,i)local hj,mA,x,av=D.die,D.alt,D[2],D[3]
if hj and aj(100)<=a.risk(hV(hj[1]))then aC.kill(hj[2],hj[3]);return G(hj[3])end
if mA and aj(100)<=hV(mA[1])then x,av=mA[2]or x,mA[3]or av end
if x.open then
table.remove(a.st.scenes,1)s.stack[#s.stack]={'care',x.open}a.note(G(av))return false
end
local d9=as(x,i)return aK(av,i)..d9
end
zOo[28]=function(b)local l=aC.temper()local r,dI,jX,ai,j=l.was,b.jail,b.cash+b.bank,0,0
local function ad(g,nw)if nw then aC.lived(g)end end
ad('poor',jX<15*R);ad('cell',dI);ad('glad',b.mood>=78 and not dI);ad('sad',b.mood<35);ad('sick',b.ill or b.inj)local x_=not dI
for B,f in ipairs(b.pp)do if f.mate or not f.kin and(f.rel or 0)>=55 then x_=false end end
ad('alone',x_);ad('fame',bi(b)>=50)
if r then
ad('toil',b.job and b.shifts-r.s>=6)ad('hurt',b.health<=r.h-14 and b.health<70)ad('swing',r.c>=100*R and(jX>r.c*8//5 or jX<r.c//2))end
for B in pairs(b.seen)do j=j+1 end
for B,w in pairs(b.crafts or{})do if w>ai then ai=w end end
l.c.towns,l.c.craft=j,ai//100
l.was={h=b.health,c=jX,s=b.shifts}end
zOo[29]=function(b)local l,aa=aC.temper(),a.st.day
bP(b)for B,g in ipairs(kU)do local r=l.have[g]and aM:get(g).w;if r then E.fx(r,'gloom')end end
if l.have.thrift and aj(4)==1 and b.stock<20 then b.stock=b.stock+1 end
if not b.jail and not b.army then
if l.have.hands then aB((2+aj(5))*R,'folk','wages')end
if l.have.work and b.job and b.job.town==b.town then aB(E.pay(E.town(),b.job.tier,b.job.plot)*6//100,ed(b)[2],'wages')end
end
if l.have.road then
if l.at==b.town then l.stay=(l.stay or 0)+1;if l.stay>45 then E.fx({mood=-2})end else l.at,l.stay=b.town,0 end
end
if ak.waiting()>0 or b.jail or b.army or aj(3)>1 then return end
local g=aa-(l.d or-999)>=120 and Ik(l)if g then l.d=aa;ak.push('te_'..g,{q=g})elseif l.have.light and not l.u1 and aj(30)==1 then l.u1=true;ak.push('te_urge',{})elseif l.have.risk and aj(40)==1 and b.cash>=10*R and aa-(l.u2 or-999)>900 then
l.u2=aa
ak.push('te_idle',{v=Z(b.cash//10,5*R,2000*R)})end
end
zOo[30]=function()local b,aa=S(),a.st.day
if b.dead then return end
local c9,p=aC.clocks(),b.inj
if p then
local aH=a.year()<1943
if not p.c and(p.k=='cut'or p.k=='burn')and not(b.ill and b.ill.sev==2)and aj(100)<=(aH and 14 or 6)then
b.ill={sev=2,days=0,len=6}cV({'1B2','1B2'})
elseif not p.c and p.k=='cut'and b.ill and b.ill.sev==2 and aj(100)<=(aH and 16 or 5)then
aC.maim(aj(2)==1 and'arm'or'leg',{'1B3','1B3'})end
p.w=p.w-1
if p.w<=0 then
b.inj=nil
local j=p.k=='leg'and 2 or p.k=='arm'and 3
if not p.c and j and aj(100)<=30 then
b.stats[j]=math.max(1,b.stats[j]-1)cV({'1B4','1B4'},fa:get(p.k).n,E.STATS[j][1])else cV({'1B5','1B5'},fa:get(p.k).n)end
end
end
if aj(48000)<=a.risk(xZ())then
local aH=E.age()>=65
return aC.kill(aH and'age'or'heart',aH and{'1B6','1B6'}or{'1B7','1B7'})
end
for B,g in ipairs(tb)do
local u=b.ail and b.ail[g]if not u then
local fG=JW(b,g)if b.pred==g and((b.stress or 0)>=60 or b.food<30)then fG=fG+fG//2 end
if aj(480000)<=a.risk(fG)then aC.catch(g)end
elseif og(u)then
elseif u.s==3 then
local v=fa:get(g)
E.fx({health=-1},g)if aj(1000)<=a.risk(v.d)then return aC.kill(g,{'1B8','1B8'})end
elseif aj(1000)<=(g=='tumor'and 40 or 13)then
local v=fa:get(g)u.s,u.v=u.s+1,true
cV({'{1}: {2}. {3}','{1}: {2}. {3}'},v.n,v.s,u.s==3 and{'1B9','1B9'}or{'1BA','1BA'})
end
end
if aa>=c9.next and not b.jail and not b.army then
local rS=b.ail and b.ail.heart
local J={}for z in('b_side b_gas b_river b_mush b_dog b_roof b_bone'):gmatch('%S+')do
local V=c9.seen[z]if z=='b_side'and a.BodyParts.get(b,'appendix')==0 and aj(80)==1 or z~='b_side'and(not V or aa-V>6720)then J[#J+1]=z end
end
local z=rS and rS.s>=2 and not og(rS)and aj(3)==1 and'b_heart'or not rS and E.age()>=48 and aj(9)==1 and'b_heart'or J[1]and a.Self.choose(J)if not z then c9.next=aa+60 elseif ak.push(z,{})then c9.seen[z],c9.next=aa,aa+900+aj(900)end
end
Je(b)local da=b.bond
if da then
local T,c=b.job,a.st.towns[da.town]if T and T.town==da.town and T.plot==da.plot then
da.w=da.w-1
if da.w<=0 then b.bond=nil end
else
b.bond=nil
if y.isOpen(c,da.plot)then
local O=math.min(b.cash,da.fee*da.w//8)
a.pay('hero',{c.id,y.at(c,da.plot).pub and'gov'or'biz'},O,'study')a.news({'1BB','1BB'},0,a.money(O))end
end
end
end
end
do
local E,I,K,M,N,R,_,a,aM,ak,au,b6,bU,iF,jL,qS,y=Sim.coldEnv[2339]()
zOo[31]=function(n)local Ey='e1 0-99 1-5 0-9999 0 0|e2 0-99 1-5 0-9999 0 0|e3 0-99 1-5 0-9999 0 0|e4 0-99 1-5 0-9999 0 0|'..'e5 0-99 1-5 0-9999 0 0|e6 0-99 1-5 0-9999 0 0|e7 0-99 1-5 0-9999 0 0|e8 0-99 1-5 0-9999 0 0|'..'e9 0-99 1-5 0-9999 0 0|j1 0-99 1-5 0-9999 2 0|j2 0-99 1-5 0-9999 2 0|j3 0-99 1-5 0-9999 2 0|'
..'j4 0-99 1-5 0-9999 2 0|n1 42-99 1-5 0-9999 20 0|n2 0-99 1-2 1905-1970 4 0|n3 44-99 1-5 0-9999 4 0|'..'n4 57-99 1-2 0-9999 20 0|n5 30-99 1-5 0-9999 90 0|n6 58-99 1-5 0-9999 40 0|n7 40-99 1-5 0-9999 90 0|'..'n8 42-99 1-5 0-9999 20 0|n9 32-58 2-4 0-9999 30 0|n10 30-99 1-5 0-9999 10 0|n11 35-99 2-5 0-9999 10 0|'
..'n12 30-99 3-5 0-9999 10 0|n13 28-99 3-5 0-9999 10 0|n14 28-99 3-5 0-9999 4 0|n15 35-99 4-5 0-9999 10 0|'..'n16 0-99 1-5 1925-1950 2 0|'..'n17 0-99 2-5 1955-1982 2 bank+plant+factory+townhall+university+college+hospital+paper+station+port+offices|'
..'n18 30-99 2-5 1988-2012 2 bank+plant+factory+townhall+university+college+hospital+paper+station+port+offices+shop+store+library+post+police+school+clinic+pharmacy+court|'..'n19 0-99 1-5 2011-9999 2 bank+plant+factory+townhall+university+college+hospital+paper+station+port+offices+shop+store+library+post+police+school+clinic+pharmacy+court|'
..'n20 0-99 1-5 1882-1912 2 0|n22 0-99 2-5 1972-9999 10 0|n23 0-99 1-5 0-9999 4 0|n24 0-99 1-5 0-9999 4 0|'..'n25 20-99 1-5 0-9999 20 0|n26 0-99 1-5 0-9999 4 0|n27 0-99 1-3 0-9999 4 0|n28 0-99 1-5 0-9999 4 0|'..'n29 0-99 3-5 0-9999 4 clinic+hospital|n30 0-99 3-5 0-9999 4 clinic+hospital|n31 0-99 2-5 0-9999 4 police|'
..'n33 0-99 2-5 0-9999 4 school|n34 0-99 1-3 0-9999 4 factory+plant+workshop+sawmill|n35 0-99 2-5 0-9999 4 paper|'..'n36 0-99 1-5 0-9999 4 station+depot|n37 0-99 2-5 0-9999 4 bank|n38 0-99 2-5 0-9999 4 townhall|'..'n39 0-99 1-5 0-9999 4 shop+store+market|n40 0-99 1-5 0-9999 4 tavern+restaurant+cafe+inn|'
..'n41 0-99 1-5 0-9999 4 farm+fishery|n42 48-99 3-5 0-9999 20 clinic+hospital|n43 46-99 2-5 0-9999 20 school|'..'n44 45-99 2-5 0-9999 20 police|n45 40-99 2-5 0-9999 20 station+depot|n46 48-99 1-5 0-9999 20 shop+store+market|'..'n47 38-99 1-5 0-9999 20 tavern+restaurant+cafe+inn|n48 48-99 1-5 0-9999 20 factory+plant+workshop|'
..'n49 42-99 2-5 0-9999 20 paper|n50 38-99 2-5 0-9999 20 bank|n51 45-99 3-5 0-9999 20 townhall|'..'n52 40-99 1-5 0-9999 20 farm+fishery|n53 62-99 1-5 0-9999 20 0|n54 28-57 2-5 0-9999 40 0|'local b,J,j=a.st.hero,{},tonumber
local C,a6,m=b.job,E.age(),a.year()
local V=y.at(a.st.towns[C.town],C.plot)for z,i,e,o,v,u,x,r,g in Ey:gmatch('(%w+) (%d+)-(%d+) (%d)-(%d) (%d+)-(%d+) (%d+) ([^|]+)')do
if a6>=j(i)and a6<=j(e)and C.tier>=j(o)and C.tier<=j(v)and m>=j(u)and m<=j(x)and(C.wks or 0)>=j(r)and(g=='0'or V and('+'..g..'+'):find('+'..V.id..'+',1,true))and a.fresh('w_'..z,8)then J[#J+1]=z end
end
local z=a.Self.choose(J,'wk')if z and ak.push('wk'..#iF:get(z).o,{id=z,t2=n and n[2]==1 or nil,f=a.rnd(2)==1})then return a.fresh('w_'..z,0,true)end
end
zOo[32]=function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local r,aa,T=bU(),q.day,b.job
local n,c
if T then
c=q.towns[T.town]n=jL(c,T.plot)if(T.wn or 0)>=3 then
local j=(T.wks or 0)+1
T.wks=j
if j%4==0 then b.hasRec=true end
if j==4 and b.town==c.id then
local az=_.chance(c,T.plot,100)if az then az.rel=az.rel+10;a.news({'1RK','1RK'},c.id,_.full(az))end
end
if j%96==0 and b.stats then
local g=n and(n[2]==3 and 1 or n[2]==2 and 2 or 4)or 2
if b.stats[g]<6 then b.stats[g]=b.stats[g]+1 end
end
end
T.wn=0
end
if b.jail or b.army then return end
for g=#r.log,1,-1 do
local u=r.log[g]if aa>=u.d and ak.waiting()==0 and(u.s==3 or T)then table.remove(r.log,g);ak.push('wk2',{id=u.s==3 and'ht'or'hcl',kd=u.k});break end
end
if T and b.town==c.id and not r.trip and not r.run and not b.ill then
local wK=T.wks or 0
if aa>=r.tn and wK>=3 and not b.mayor and n and n[4]~=''and(T.tier>=2 or a.rnd(4)==1)then
local jB,P={},{}for g in n[4]:gmatch('%a+')do jB[#jB+1]=g end
for B,bH in ipairs(K.roadsOf(c.id))do
local p=q.towns[bH[1]==c.id and bH[2]or bH[1]]if K.natOf(p)==K.natOf(c)and y.has(p,'bed')then P[#P+1]=p.id end
end
if P[1]then
local eD=jB[a.rnd(#jB)]r.tc=(r.tc or 0)+1
r.tn=aa+(75+a.rnd(60))*M(3,1+r.tc//8)if ak.push('wk3',{id='tof',c=P[a.rnd(#P)],kd=eD,n=aM:get(eD)[3]+a.rnd(3),m=40+E.pay(c,T.tier,T.plot)*6//100})then return end
end
end
if aa>=r.tw and ak.waiting()==0 and wK>=2 and a.rnd(3)==1 then
I.happen(n)r.tw=aa+(q.detail==1 and 240 or q.detail==3 and 70 or 140)+a.rnd(50)elseif n and aa>=r.hn and aa-r.hl>=7 and wK>=1 and ak.waiting()==0 and qS:get(n[3])[2]then
if ak.push('wk2',{id='hc',kd=n[3]})then r.hn=aa+((q.detail==1 and 90 or q.detail==3 and 28 or 56)+a.rnd(28))*M(6,1+(r.hi or 0)//3);r.hi=(r.hi or 0)+1 end
end
end
if not T and b.cash<6*R and b.health>15 then
local j=b6({b.town,'biz'},E.pay(E.town(),1)*(30+E.q(1)*2)//100,'wages')b.energy=N(10,b.energy-12)if j>0 and aa>=(r.poor or 0)then
r.poor=aa+28
a.news({'1RL','1RL'},b.town,au(j))
end
end
end
end
do
local a=Sim.coldEnv[2340]()
zOo[33]=function()local A=a.st.mon
if A then for j=#A.ln,1,-1 do if not A.ln[j].at then table.remove(A.ln,j)end end end
end
end
do
local M,N,Z,a,aS,al,au,b6=Sim.coldEnv[2341]()
zOo[34]=function(l,b,aa)local fM=b.jail or b.army
for j,p in ipairs(l.sk)do
if aa>=p.t then
p.t=p.t+168
local r,n=al:get(59)[p.x][1],a.rnd(100)+(p.q-50)*12//100
if a.rnd(1000)<=Z(28-(p.q-50)*7//10,8,60)and not fM then
table.remove(l.sk,j)a.news({'1f7','1f7'},0,r,au(p.p))
return aS(54,{fr=p.fr,x=p.x,v=p.p},true)end
if n<=38 then p.v=N(1,p.v*93//100);return end
local v=b6({p.town,'biz'},p.v*(n<=85 and 4 or 6)//100)p.dv=p.dv+v
if v>0 then a.news({'1f8','1f8'},0,r,au(v))end
p.v=M(50000000,p.v*(n<=85 and 103 or n<=97 and 120 or 180)//100)return n>97 and not fM and aS(55,{fr=p.fr,x=p.x,i=p.id,v=p.v},true)end
end
local i=l.ask
if fM then return end
if i and aa>=i.d then l.ask=nil;i.k=nil;return aS(53,i,true)end
if aa<(l.snx or 90)or a.rnd(3)>1 then return end
local p,g,w=l.sk[a.rnd(N(1,#l.sk))]if p and a.rnd(2)==1 then
if aa-p.d<100 then return end
g=55+a.rnd(3)p=aS(g,{fr=p.fr,x=p.x,i=p.id,v=g==56 and N(200,p.v*3//10)or p.v*(105+a.rnd(35))//100})elseif#l.sk<4 and b.cash>=2400 and not a.Hero.held(b)then
local J={}
for B,f in ipairs(b.pp)do if(f.rel or 0)>=36 and not f.dead and f.n~=l.lastn then J[#J+1]=f end end
local f,r=J[1]and J[a.rnd(#J)],11
if not f then return end
for B=1,40 do
local h=a.rnd(16)local e3=al:get(59)[h]if h>1 and a.year()>=e3[2]and a.year()<=e3[3]then r=h;break end
end
p=aS(52,{fr={f=f.f,n=f.n,s=f.s,name=f.name},x=r,v=Z(b.cash//5,1200,1600000),q=22+a.rnd(52)+f.rel//10})if p then l.lastn=f.n end
end
if p then l.snx=aa+100+a.rnd(90)end
end
end
do
local E,M,N,R,a,ak,bi,bw,cB,fU,fr,gS,iO,lo,rq=Sim.coldEnv[2342]()
zOo[35]=function(c,j)local w,l=(j<0 and-j or j)*lo(c)//100,1
while w//l>=100 do l=l*10 end
return(w+l//2)//l*l*(j<0 and-1 or 1)end
zOo[36]=function(t,j)
t.p=N(0,t.p+j)if t.p>=fU:get(t.k)[2]*10 and not t.e then gS(t)end
end
zOo[37]=function(o,b)local Y,C=o.of,rq()if not Y and not C then o.dirt,o.honor=N(0,o.dirt-1),0;return end
local c=a.st.towns[Y and Y.c or C.town]if o.st==3 then
local j=Y and(20+fr(c)*15)*R or(4+fr(c)*3+C.tier*4)*R
j=M(j,N(0,c.biz))
a.pay({c.id,'biz'},'hero',j,'bribe')o.honor=0
if Y then Y.susp,Y.took=M(100,Y.susp+3),Y.took+j else o.dirt=M(100,o.dirt+3)end
elseif o.st==1 then
o.honor=o.honor+1
if Y then Y.susp=N(0,Y.susp-1);if o.honor%2==0 then Y.appr=M(100,Y.appr+1)end
else
o.dirt=N(0,o.dirt-2)if o.honor>=12 then
o.honor=0
C.plus=(C.plus or 0)+E.pay(c,C.tier,C.plot)*6//100
bi(c.id,4)bw({'1p0','1p0'},0)end
end
else o.dirt=N(0,o.dirt-1)end
if C and o.dirt>8 and a.rnd(1000)<=o.dirt*(11+cB(c)*2)//10 then
local O=(60+o.dirt*2)*R
o.dirt=0
E.lose({'1p1','1p1'})iO('corrupt',c.id,O,{'1p2','1p2'})
return
end
if a.st.day>=(o.gnext or 0)and b.town==c.id then
local v=Y and Y.susp or o.dirt
local g=v>=22 and a.rnd(2)==1 and'g5'or o.st==1 and a.rnd(4)==1 and'g6'or'g'..a.rnd(4)if g~=o.glast and a.fresh(g,3)and ak.push(g,{c=c.id})then a.fresh(g,0,true);o.glast=g end
o.gnext=a.st.day+18+a.rnd(16)end
end
end
Sim.ov=zOo error('',0)
