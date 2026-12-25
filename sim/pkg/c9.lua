local zOo={}
do
local a,bw,iW,jh,lv,y=Sim.coldEnv[2308]()
zOo[1]=function(c,j,aP)local g,f=y.at(c,j)if g.cap>0 and iW(f)>0 then a.st.outside=a.st.outside+iW(f)end
c.plots[j]=bw(f&63,lv,0,y.ownerOf(f),jh(f))y.touch(c)if a.Hero and a.st.hero then a.Hero.closed(c,j,aP)end
end
end
do
local E,a,ag,y=Sim.coldEnv[2309]()
zOo[2]=function(c,j,aP)local b=a.st.hero
if b.job and b.job.town==c.id and b.job.plot==j then
E.lose({'02Q','02Q'})if a.Echo then a.Echo.push('tl_shut',{})end
end
if b.home and b.home.town==c.id and b.home.plot==j then b.home=nil end
if a.People then a.People.closed(c,j)end
end
zOo[3]=function(b,ch)
local cO=b.ill
if not cO or cO.sev~=1 or cO.len<=cO.days+1 then return false end
cO.len=math.max(cO.days+1,cO.len-ch)return true
end
zOo[4]=function(b)local q=a.st
local ae=b.home
local N=0
for B,c in ipairs(q.towns)do
for j=1,#c.plots do
local f=c.plots[j]
if f>>16&3==2 and f&63>0 and not(ae and ae.town==c.id and ae.plot==j)then
local m=y.yield(c,j)local aA=ag.list[f&63].cap>0 and'folk'or'biz'if m>0 and c[aA]>=m then a.pay({c.id,aA},'hero',m,'profit');N=N+m end
end
end
end
if N>0 then a.news({'02U','02U'},b.town,a.money(N))end
if ae and ae.flat then
local c=q.towns[ae.town]if y.at(c,ae.plot)then a.pay('hero',{c.id,'biz'},math.min(b.cash,a.A.flatFee(c,ae.plot,ae.flat)),'rent')else b.home=nil end
end
if ae and ae.rent then
local c=q.towns[ae.town]local gX=y.rentAt(c,ae.plot)
if b.cash>=gX then
a.pay('hero',{c.id,'biz'},gX,'rent');ae.owe=0
if ae.town~=b.town then a.news({'02V','02V'},0,y.pair(c),a.money(gX))end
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
local c=q.towns[ae.town]local N=a.winter()and 70 or 40
if b.cash>=N then a.pay('hero',{c.id,'biz'},N,'keep')else
E.fx({clean=-20,mood=-8})a.news(a.winter()and{'02Y','02Y'}or{'02Z','02Z'},b.town)
end
end
if(b.dress or 0)>0 then b.dress=b.dress-1 end
end
end
do
local E,M,P,V,a,aV,d,ow,w3,y=Sim.coldEnv[2311]()
zOo[5]=function(ar,D)D=D or{}local h=ar
if D.as then
h={}for g,w in pairs(ar)do
if D.as[g]or h[g]==nil then h[D.as[g]or g]=w end
end
end
local q,b=a.st,a.st.hero
local c=D.town or E.town()local a4=D.parts or{}local b8={}local function ad(g,k)b8[g]=k;if k~=0 then a4[#a4+1]={w3[g],ow(k)}end end
if h.price and b.cash<h.price then
return nil,a.F(d(-256),a.money(h.price))
end
if h.civicWork then
local am=a.Civic.project(c,h.civicWork,h.price)if am then return nil,am end
end
if h.price then
a.pay('hero',{c.id,'gov'},h.price,'project')b8.cash=-h.price
a4[#a4+1]='-'..a.money(h.price)end
if h.itemId then a.Things.give(h.itemId)end
local o=h.cash
if o and o~=0 then
local k=o*(D.unit or(a.Story and a.Story.RATE or 40))if k>0 then
local gn=h.from or D.from or'folk'local bx=gn~='world'and(c[gn]or 0)>=k and{c.id,gn}or'world'a.pay(bx,'hero',k,h.why or D.pay or'scene')else
k=-M(-k,b.cash)local ph=h.to or D.to or'folk'
if k<0 then a.pay('hero',ph=='world'and'world'or{c.id,ph},-k,h.why or D.pay or'scene')end
end
b8.cash=(b8.cash or 0)+k
if k~=0 then a4[#a4+1]=(k>0 and'+'or'-')..a.money(math.abs(k))end
end
if h.stress and a.Mind then a.Mind.change(b,h.stress)end
local ds=(h.mood or 0)-(h.stress or 0)
for B,g in ipairs({'health','energy','food','mood','clean'})do
local v=g=='mood'and ds or h[g]if v and v~=0 then
local b1=b[g]if v<0 and(g=='health'or g=='food')then v=-M(-v,P(0,b1-(D.floor or 15)))end
if v~=0 then E.fx({[g]=v},D.why)end
ad(g,b[g]-b1)end
end
if h.skill and h.skill~=0 then
local k=V(b.skill+h.skill,0,P(b.skill,D.top or 100))-b.skill
b.skill=b.skill+k;ad('skill',k)end
local n=(h.stock or 0)+(h.rations or 0)*2
if n~=0 then local k=P(0,b.stock+n)-b.stock;b.stock=b.stock+k;ad('stock',k)end
if h.fame and h.fame~=0 then local b1=b.fame and b.fame[c.id]or 0;ad('fame',aV.fame(c.id,h.fame)-b1)end
if h.rec then b.hasRec=true;a4[#a4+1]={w3.rec,''}end
if h.trust and h.trust~=0 then
local aA=D.who
if not aA then for B,f in ipairs(b.pp)do if f.town==c.id and not f.kin and(not aA or f.rel>aA.rel)then aA=f end end end
if aA then local b1=aA.rel;aA.rel=V(b1+h.trust,0,100);aA.last=q.day;ad('trust',aA.rel-b1)end
end
if h.meds then E.medicate(b,D.meds or 3)end
local pv=h.cond and h.cond~=0 and b.home
if pv and pv.own then
local hh=q.towns[pv.town]local f=hh.plots[pv.plot]local w=V(y.condOf(f)+h.cond,1,10)if w~=y.condOf(f)then hh.plots[pv.plot]=y.setCond(f,w);y.touch(hh);ad('cond',w-y.condOf(f))end
end
local p=h.stats
if p then b.stats=b.stats or{4,4,4,4,4,4};for j=1,#p,2 do b.stats[p[j]]=V(b.stats[p[j]]+p[j+1],1,9)end end
if h.raise and b.job then
local k=E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)*h.raise//100
b.job.plus=(b.job.plus or 0)+k
end
if h.case and a.Law then a.Law.open(c.id,h.case[1],h.case[2]*(a.Story and a.Story.RATE or 40),h.case[3],h.case[4])end
if h.quit and b.job then E.lose(type(h.quit)=='table'and h.quit or{'041','041'})end
if h.mark then if type(h.mark)=='table'then aV.mark(h.mark[1],h.mark[2])else aV.mark(h.mark)end end
if h.body and a.BodyParts then a.BodyParts.set(b,h.body[1],h.body[2])end
if h.ail and a.Body and a.Body.catch then a.Body.catch(h.ail,true)end
aV.touch()return a4,b8
end
end
do
local V,a,aV,d3=Sim.coldEnv[2314]()
zOo[6]=function(t,k,bC)local b=a.st.hero
if not b or k==0 or not d3.NAME[t]then return end
if not bC then
local gh=b.fame and b.fame[b.town]or 0
if gh<50 then b.repq=b.repq or{};table.insert(b.repq,{t,k,a.st.day});if#b.repq>24 then table.remove(b.repq,1)end;return end
end
b.rep=b.rep or{}b.rep[t]=V((b.rep[t]or 0)+k,-100,100)aV.touch()end
zOo[7]=function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local p=b.repq
if p then
for j=#p,1,-1 do if q.day-p[j][3]>=21 then local u=table.remove(p,j);d3.add(u[1],u[2],true)end end
end
if q.day%28>=7 then return end
local C=b.job
local t=C and d3.at(q.towns[C.town],C.plot)if t and d3.get(t)<40 then d3.add(t,C.tier>=3 and 2 or 1,true)end
if C and C.tier>=3 and d3.get('workers')>-30 then d3.add('workers',-1,true)end
if aV.is('mayor')and d3.get('gov')<50 then d3.add('gov',2,true)end
local gh=b.fame and b.fame[b.town]or 0
local f=d3.get('press')if f<gh//2 then d3.add('press',2,true)elseif f>gh//2+5 then d3.add('press',-1,true)end
local cF=b.traits or{}if cF.record and not b.repRec then b.repRec=true;d3.add('police',-20,true);d3.add('crime',15,true);d3.add('biz',-5,true)end
if q.mil and q.mil.vet and not b.repVet then b.repVet=true;d3.add('army',20,true);d3.add('gov',5,true)end
end
end
do
local a,ab,kv,oQ,tj,tw=Sim.coldEnv[2316]()
zOo[8]=function(f)if f.name then return f.name end
local i,e=(f.f and tw or tj)[f.n],oQ[f.s]return{i[1]..' '..e[1],i[2]..' '..e[2]}end
zOo[9]=function(c,j)for B,f in ipairs(a.st.hero.pp)do
if f.town==c.id then
if f.work==j then
f.work=0
a.news({'0BL','0BL'},0,ab.pairs(f))end
if f.home==j then f.home=kv(c,f.n+f.s,true)end
end
end
end
end
do
local E,M,R,a,ag,bU,ci,cx,dG,dW,iJ,iP,iT,rF,st,y=Sim.coldEnv[2330]()
zOo[10]=function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local g2=q.day//7
local hh=q.towns[b.town]for j=1,#hh.plots do
local f=hh.plots[j]if f>>16&3==2 and f>>6&3==0 and ag.list[f&63]and ag.list[f&63].cap>0 and not dW(hh,j)then iJ(hh,j)end
end
local pV=0
for B,K in ipairs(ci())do
local ac=q.houses[K]local c,j=q.towns[K//1000],K%1000
local f=c and c.plots[j]or 0
local aU=f>>16&3==2
local iR=ag.list[f&63]if f&63~=ac.k or y.condOf(f)==0 or not aU and ac.inv==0 or not aU and iR and iR.cap==0 then q.houses[K]=nil
elseif iR and iR.cap==0 then
elseif not aU then ac.own=nil
else
ac.own=true
pV=pV+1
local g=y.at(c,j)local cP=iT(c,j)if cP and ac.m~=0 then ac.m=0 end
local bk=y.condOf(f)local r=y.isOpen(c,j)and dG(c,j,ac,cP,g)if r then
local k=y.numOf(f)
if bk<3 and k>0 then
st(c,j,0)a.news({'0Qv','0Qv'},0,y.pair(c))elseif k>r then st(c,j,r)elseif k<r then
local o=y.scan(c)local a9=35+bk*5+(cx(ac,'f')and 10 or 0)-(o.cap-o.res>o.cap//4 and 20 or 0)
if a.hash(q.seed,g2,K,78)%100<a9 then
st(c,j,r)a.news({'0Qw','0Qw'},0,y.pair(c))end
end
if ac.m~=1 and y.numOf(c.plots[j])>0 then
ac.w=(ac.w or 0)+(bU(ac.r,'d')>0 and 3 or 2)
if ac.w>=288 then
ac.w=0
if bk>1 then
c.plots[j]=y.setCond(c.plots[j],bk-1);y.touch(c)a.news({'0Qx','0Qx'},0,y.pair(c),bk-1)
end
end
end
end
if cP then
local m=iP(c,j,true)if m>0 and c.folk>=m then
a.pay({c.id,'folk'},'hero',m,'profit')a.news({'0Qy','0Qy'},0,a.money(m))end
end
if g2%4==0 and pV>1 then
local jH=M(b.cash,4*R)
if jH>0 then a.pay('hero',{c.id,'gov'},jH,'tax')end
end
end
end
local ac,c=rF()if ac and c.id==b.town then
local A=a.month()local Bi=bU(ac.r,'o')if Bi>0 and b.skill<70 then b.skill=M(70,b.skill+M(2,Bi))end
local zj=(bU(ac.r,'g')>0 and 1 or 0)+(cx(ac,'s')and(A>=11 or A<=3)and 1 or 0)+(cx(ac,'w')and 2 or 0)+(cx(ac,'y')and 1 or 0)
if zj>0 then E.fx({health=zj})end
if cx(ac,'g')and A>=5 and A<=10 and b.stock<12 then b.stock=b.stock+2 end
end
end
end
do
local CQ,HI,R,S,a,ag,aj,c1,dE,e7,jP,kf,uB,wq,y=Sim.coldEnv[2331]()
zOo[11]=function(b)b.ill={sev=1,days=0,len=4+e7(4)}end
zOo[12]=function(Q)local u=a.Echo.era()if Q=='grid'then return a.year()>=1880 and u.i<=3 end
if Q=='motors'then return a.year()>=1900 and u.i<=4 end
if Q=='air'then return u.i>=2 and u.i<=5 end
if Q=='television'then return a.year()>=1950 end
return true
end
zOo[13]=function(Q,z)local a0,g,b=dE(),jP:get(Q),S()local bb={k=Q,town=g.land and 0 or z,at=z,left=g.weeks,nat=g.land and a.W.natOf(a.st.towns[z])or nil}
a0.ev[#a0.ev+1]=bb
if g.o[1].sk or Q=='influx'then
a0.waves=a0.waves or{}a0.waves[Q]=a.st.day+(Q=='revolt'and 3360 or 672)end
if Q=='war'then a0.war=a.st.day end
c1.note('event',{'{1} · {2}.','{1} · {2}.'},0,g.t,wq(bb))if b and not b.dead and kf(bb,b.town)then
a.Bio.event(Q)if b.jail or b.army then return bb end
if Q~='war'then
a0.shown=a0.shown or{}if aj.waiting()>0 or(a0.shown[Q]or 0)>a.st.day or not a.fresh('ev'..Q,3)then
a.news({'{1}: {2}.','{1}: {2}.'},b.town,g.t,wq(bb))return bb
end
a.fresh('ev'..Q,0,true)
a0.shown[Q]=a.st.day+(a.st.detail==1 and 1008 or a.st.detail==3 and 168 or 504)end
aj.push('wev'..#g.o,{k=Q,town=g.land and b.town or z})end
return bb
end
zOo[14]=function()
local q,a0,b=a.st,dE(),S()for k=#a0.ev,1,-1 do
local bb=a0.ev[k]bb.left=bb.left-1
local aO,as,Hg=(CQ[bb.k]or''):match('(%a+) (%a+) (%d)')if aO then
for z=bb.town==0 and 1 or bb.town,bb.town==0 and#q.towns or bb.town do
local c=q.towns[z]local N=kf(bb,z)and(aO=='world'and c[as]or c[aO])//1000*tonumber(Hg)or 0
if N>0 then a.pay(aO=='world'and'world'or{z,aO},as=='world'and'world'or{z,as},N,'event')end
end
end
if bb.left<=0 then
table.remove(a0.ev,k)if kf(bb,b.town)then c1.note('event',{'0UC','0UC'},0,jP:get(bb.k).t)end
end
end
local fr=a0.plan
if fr and q.day>=fr.day then
a0.plan=nil
local j3
for B,bb in ipairs(a0.ev)do if bb.k==fr.k and kf(bb,fr.town)then j3=true end end
if not j3 and q.towns[fr.town]then c1.spawn(fr.k,fr.town)end
elseif q.day>=a0.next then
a0.next=q.day+18+e7(24)
HI()end
end
zOo[15]=function(b,c,ca,a0)local l={tire=not(b.ill and b.ill.sev>=2)}for k=1,6 do if b.cash>=k*R then l['c'..k]=true end end
if b.jail or b.prison then l.prison=true;return l end
local A=a.month()l[(A==12 or A<=2)and'winter'or A<=5 and'spring'or A<=8 and'summer'or'autumn']=true
if a0.town and a0.town~=c.id then l.road=true;return l end
l.town=true
local m,bK=a.year(),y.pop(c)if m>=1975 or m>=1955 and y.count(c,'block')>0 then l.modern=true elseif bK<1500 and m<1985 then l.old=true end
if m>=1958 and(l.modern or m>=1975)then l.tv=true end
if m>=1996 then l.net=true end
l[bK>=1500 and'city'or'small']=true
if b.job and b.job.town==c.id and a.weekday()<=5 then l.job=true end
if ca=='home'then l.home=true elseif ca=='street'then l.street=true end
local x=uB(c.id)
if x and x.rel>=35 then l.friend=true end
if b.ill then l.ill=true end
for j=1,#c.plots do
local f=c.plots[j]if f>>16&3==2 and f&63>0 and ag.list[f&63].cap==0 then l.firm=true;break end
end
if b.mayor==c.id then l.mayor=true end
if b.cash<5*R then l.poor=true elseif b.cash>=400*R then l.rich=true end
return l
end
end
do
local DH,E,Hb,M,P,R,a,aj,ak,kl,m_=Sim.coldEnv[2332]()
zOo[16]=function()local q,b=a.st,a.st.hero
if not b or b.dead or aj.waiting()>0 then return end
local A=kl()if q.day-A.reqDay>=(q.detail==1 and 160 or q.detail==3 and 56 or 98)and a.rnd(100)<=22 then
local o={}for B,f in ipairs(b.pp)do
if not f.kin and f.town==b.town and f.rel>=32 and q.day-(f.reqDay or-99)>=56 then o[#o+1]=f end
end
if o[1]then
local f=o[a.rnd(#o)]local em={1,2,3,4}if b.job then em[#em+1]=5 end
if b.hasRec then em[#em+1]=6 end
local ip=a.Self.choose(em,'req')
if ip==A.reqTpl then ip=em[1]==ip and em[2]or em[1]end
local tB=ip==1 and(24+a.rnd(5)*6)*R or ip==2 and 30*R or ip==3 and 10*R or ip==4 and 8*R
or ip==5 and P(40,E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)//6)or 16*R
local qk={}
for w=0,#ak:get('req'..ip)[5]do if a.fresh('rq'..ip..w,6)then qk[#qk+1]=w end end
local w=qk[1]and qk[a.rnd(#qk)]if not w then A.reqDay=q.day-60;return end
if aj.push('tk_req',m_(f,{tpl=ip,amt=tB,v=w}))then
a.fresh('rq'..ip..w,0,true)A.reqDay,A.reqTpl,f.reqDay=q.day,ip,q.day
return
end
end
end
if q.day>=A.palNext then
local o={}for B,f in ipairs(b.pp)do if not f.kin and not f.mate and f.town==b.town and f.rel>=55 then o[#o+1]=f end end
if o[1]then
local f=o[a.rnd(#o)]local g=Hb(f,A)local l=g and DH[g]if g and aj.push('tk_pal',m_(f,{k=g,v=l and P(l%100*R,M(b.cash//100*(l//100),20000*R))or nil}))then
A.used[g]=(A.used[g]or 0)+1;A.palLast=g
if g=='wed'then f.wed=a.year()end
A.palNext=q.day+120+a.rnd(200)end
end
end
end
end
do
local R,S,a,aj,fO,gx,xg,xl,y,zZz=Sim.coldEnv[2333]()
zOo[17]=function(dG)local b,q=S(),a.st
local T,N=b.job,0
zZz.a51=a.gap(1)if T then
local g=y.at(q.towns[T.town],T.plot)local L=g and xl[g.id]if L then
for B,z in ipairs(L)do
if gx(z,3360,T.tier)then N=N+500;if dG and N>=dG then return z,true end end
end
end
if q.day-T.since>=56 then
for B,z in ipairs(fO)do if gx(z,5040)then N=N+100;if dG and N>=dG then return z,true end end end
end
end
for B,z in ipairs(xg)do if gx(z,5040)then N=N+a.Self.weight(a.Self.AFF:get(z));if dG and N>=dG then return z end end end
return not dG and N or nil
end
zOo[18]=function(z,i,v)i.id=z
if not aj.push('day',i)then return false end
a.st.seen[z]=a.st.day
v.last=a.st.day
return true
end
zOo[19]=function(v)local b,q=S(),a.st
local ae,O=b.home,{}if ae and ae.town==b.town and(ae.own or ae.kin)then
local c=q.towns[ae.town]local g,f=y.at(c,ae.plot)
if g and g.cap>0 and y.isOpen(c,ae.plot)then
O[1],O[2]='house_mice','house_wall'if y.condOf(f)<=7 then O[#O+1]='house_leak';O[#O+1]='house_leak'end
local pq=g.garden
if ae.own and a.House then
pq=a.House.has('garden')if y.numOf(f)>0 and a.House.has('rent')then O[#O+1]='house_lodger'end
end
local A=a.month()if pq and(A==8 or A==9)then O[#O+1]='house_orchard';O[#O+1]='house_orchard'end
end
end
if b.cash>=600*R then O[#O+1]='house_guests'end
if#O==0 or a.rnd(3)>1 then return end
local z=a.Self.choose(O)if z and z~=v.hl and a.fresh(z,4)and aj.push(z,{})then
a.fresh(z,0,true)v.hl,v.last=z,q.day
v.h=q.day+35+a.rnd(30)return true
end
end
end
do
local E,FN,M,P,R,S,a,aQ,ah,di,eM,gj,gt,jS,k_,n6,rb,sI,uU,wT,yI=Sim.coldEnv[2334]()
zOo[20]=function(b,x,p)local hv,fG,aB=rb(b,x,p)if aB>0 then yI(a.st.towns[p.town],p.work,aB)end
for B,g in ipairs(x.kids)do if g.work then yI(a.st.towns[g.wt],g.work,uU(b,g))end end
if hv==0 and fG==0 then x.bad=nil;return end
local mx=M(hv,P(0,b.stock-2))b.stock=b.stock-mx
local bV=fG+(hv-mx)*10
local d8=M(bV,P(0,b.cash))a.pay('hero',{b.town,'biz'},d8,'family')if d8>=bV then x.bad=nil;return end
local dK=false
for B,g in ipairs(x.kids)do if not g.away then g.bond=P(0,g.bond-3);dK=true end end
if p then p.love=P(0,p.love-3)end
E.fx({mood=-6})x.bad=(x.bad or 0)+1
if dK then a.news({'0zD','0zD'},0)end
if x.bad>=3 then
local dB=false
for B,g in ipairs(x.kids)do if g.sch or g.tut then g.sch,g.tut,dB=nil,nil,true end end
if dB then a.news({'0zE','0zE'},0)end
x.bad=nil
end
end
zOo[21]=function(x)local q=a.st
if q.day<(x.kg or 0)then return false end
x.gk=x.gk or{}local pH={}for B,t in ipairs(x.gk)do pH[t.p]=(pH[t.p]or 0)+1 end
for j,g in ipairs(x.kids)do
local i=eM(g)if not g.wed and i>=21 and i<=40 and a.rnd(90)==1 then
if aQ('k_wed',{k=j,f=g.f})then x.kg=q.day+28;return true end
elseif g.wed and q.day-g.wed>280 and i<=44 and(pH[j]or 0)<3 and#x.gk<9 and a.rnd(110)==1 then
if aQ('gk_born',{k=j,r=j,f=a.rnd(2)==1,i=a.rnd(12)})then x.kg=q.day+28;return true end
end
end
if#x.gk==0 or a.rnd(4)>1 then return false end
local ax={}for j,t in ipairs(x.gk)do
local i=eM(t)for C,u in ipairs(wT)do if i>=u[2]and i<=u[3]and not(t.did or''):find(C,1,true)then ax[#ax+1]={j,C}end end
end
local u=ax[1]and ax[a.rnd(#ax)]if not u then return false end
local t=x.gk[u[1]]if not aQ('gk_'..wT[u[2]][1],{g=u[1],r=t.p,f=t.f})then return false end
t.did=(t.did or'')..u[2]x.kg=q.day+50+a.rnd(90)return true
end
zOo[22]=function()local q,b=a.st,S()if not b or b.dead then return end
local x,p=ah(),gj()if x.m and not p then
x.m,x.want=nil,nil
if b.sex~=2 then x.due=nil end
local cB=q.scenes
if cB then for j=#cB,1,-1 do if cB[j].a.p then table.remove(cB,j)end end end
aQ('kn_widow',{})end
for k=1,2 do
local K,f='k'..k,k_(k)if f then x[K]=f.town
elseif x[K]then
aQ('kin_dead',{kin=k,f=k==1,c=x[K]})x[K]=nil
if not x.k1 and not x.k2 and x.hk and b.home and b.home.own then aQ('kin_house',{c=b.home.town})end
end
end
x.hk=b.home and b.home.kin and true or nil
if not p and#x.kids==0 and not x.k1 and not x.k2 then return end
FN(b,x,p)
if p then
local kg,gv=q.day-(p.seen or 0),p.town~=b.town
if kg>21 or(gv and kg>10)then p.love=P(0,p.love-(gv and 3 or 2))elseif p.mate>=2 and p.love<90 then p.love=p.love+1 end
if p.rel<40 then p.rel=40 end
p.last=q.day
local oF=sI(p)if oF then p.home=b.home.plot end
local i={p=1,f=p.f}if p.love<=12 and aQ('leaving',i)then return end
if p.mate==2 and p.love>=75 and not p.asked and oF and aQ('wedding',i)then p.asked=q.day;return end
if p.asked and q.day-p.asked>120 then p.asked=nil end
if q.day%28==0 and x.want and not x.due and oF and p.love>=50 and p.f~=(b.sex==2)and#x.kids<6
and(p.f and p.age or E.age())<45 and a.rnd(4)==1 then
x.due,x.want=q.day+250+a.rnd(25),nil
aQ('expecting',i)end
end
if x.due and q.day>=x.due and(not p or sI(p))and aQ('born',{f=a.rnd(2)==1,i=a.rnd(12)})then x.due=nil;return end
for j,g in ipairs(x.kids)do
local i=eM(g)for B,Z in ipairs(jS)do
if i>=Z and g.done<Z and not g.away then
if i>Z+1 then g.done=Z
elseif aQ('k'..Z,{k=j,f=g.f})then g.done=Z;return
else break end
end
end
end
if not di()then return end
if#x.kids>0 and q.day>=(x.kn or 0)and a.rnd(3)==1 then
local ax={}for j,g in ipairs(x.kids)do
local i=eM(g)if not g.away then
if g.sch==2 then ax[#ax+1]={'kn_snob',j,26*R}elseif g.sch==3 then ax[#ax+1]={'kn_night',j}end
if i>=8 and i<=16 then ax[#ax+1]={'kn_gift',j,20*R};ax[#ax+1]={'kn_fight',j};ax[#ax+1]={'kn_talk',j}end
end
end
local u=ax[1]and ax[a.rnd(#ax)]if u and u[1]~=x.lastKn and aQ(u[1],{k=u[2],f=x.kids[u[2]].f,v=u[3]})then x.lastKn,x.kn=u[1],q.day+70+a.rnd(90);return end
end
if n6(x)then return end
if q.day<x.gap then return end
local ax={}if sI(p)then for B,l in ipairs(gt)do ax[#ax+1]={l,{p=1,f=p.f}}end end
for j,g in ipairs(x.kids)do
if g.away and eM(g)>=18 then ax[#ax+1]={(g.bond>=60 and b.cash<40*R)and'k_help'or'k_letter',{k=j,f=g.f}}end
end
if not(b.home and b.home.kin)then
for k=1,2 do
local f=k_(k)if f and not f.sick then
local n=a.hash(q.seed,q.day,k)%4
ax[#ax+1]={f.age>=62 and n<2 and'kin_ill'or n%2==1 and'kin_parcel'or'kin_help',{kin=k,f=k==1,c=f.town}}end
end
end
if#ax>0 and a.rnd(3)==1 then
local u=ax[a.rnd(#ax)]local K=u[1]..(u[2].kin or u[2].k or'')if u[1]~=x.last and a.fresh(K,3)then
a.fresh(K,0,true)
local El=u[1]=='kin_ill'and a.Household.bills(k_(u[2].kin))if El or aQ(u[1],u[2])then x.last,x.gap=u[1],q.day+26+a.rnd(24)end
end
end
end
end
do
local E,J,M,P,V,a,aU,bs,c8,eo,fi,gS,h1,ia,jY,jo,kC,kY,lM=Sim.coldEnv[2336]()
zOo[23]=function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local t,e,c=c8(),jY(),E.town()local dD=gS()if t.mon~=dD then t.mon,t.b,t.used=dD,{},{}end
if t.cb~=q.day//14 then t.cb,t.cs=q.day//14,{}end
local ah,ae=kY(c),jo(c)local N={mood=0,stress=0,health=0,energy=0,cash=0,food=0}local g9,A=0,a.month()
local function dT(z,Ey)local u=kC:get(z)local by=not(u.hot and(A<6 or A>8))and not(u.cold and not a.winter())and not(u.hands and not(b.job and b.job.tier==1))and not(u.water and not(ah.sea or J.around(c,'w')>0))and not(lM(z,'H')and not ae)if by then
for g,w in pairs(u.wk or N)do if u.wk then N[g]=N[g]+w end end
if u.craft and(q.day//7)%u.craft==0 then g9=g9+1 end
if u.bad and a.rnd(100)<=u.bad[1]then fi.fx(u.bad[2],c);bs(u.bad[3])end
end
if not Ey then return end
local hN=u.lose
if hN and a.rnd(100)<=hN[1]and not(hN[3]and ah.cls<hN[3])and not b.jail then eo(z);bs(hN[2]);return end
local B,v,B,B,B,B,B,B,gz=ia(z)local r=(t.w[z]or(gz>0 and gz or 50))-1
t.w[z]=r
if r<=0 then
eo(z)bs(v==4 and{'12-','12-'}or z==65 and{'130','130'}or v==5 and{'131','131'}or{'132','132'},{u[1][1],u[1][2]})
end
end
local dq={}for z in pairs(e)do if z>=18 and aU(z)>0 and not lM(z,'n')then dq[#dq+1]=z end end
table.sort(dq)for B,z in ipairs(dq)do dT(z,true)end
if ae then
dq={}for K,k in pairs(t.loc)do if K//100==c.id and k>0 and K%100>=18 and lM(K%100,'H')and aU(K%100)==0 then dq[#dq+1]=K%100 end end
table.sort(dq)for B,z in ipairs(dq)do dT(z)end
end
fi.fx({mood=V(N.mood,-5,7),stress=V(N.stress,-7,5),health=N.health>0 and M(2,N.health)or nil,energy=V(N.energy,-8,8),food=V(N.food,0,14),cash=N.cash~=0 and N.cash or nil},c)
if g9>0 and b.skill<45 then b.skill=b.skill+M(2,g9)end
if h1(4)then b.dress=100 end
for B,w in ipairs(t.cars)do
if not(b.home and b.home.town==w.t and a.House and a.House.has('garage'))then
w.w=w.w+1
if w.w>=20 then w.w=0;w.c=P(1,w.c-1)end
end
end
end
end
do
local E,G,HE,Ix,Jd,R,S,V,a,aB,aC,aJ,aK,ai,aj,ar,bU,bf,cD,cS,d4,fg,hO,kI,n_,s,s_,xD,y,zZz=Sim.coldEnv[2337]()
zOo[24]=function(k,aA,aP)local b=S()local c=a.st.towns[b.town]local bx={c.id,aA or(k>0 and'folk'or'biz')}if k>0 then
k=math.max(0,math.min(k,c[bx[2]]))
a.pay(bx,'hero',k,aP or'luck')else
k=-math.max(0,math.min(-k,b.cash))a.pay('hero',bx,-k,aP or'cure')end
return k
end
zOo[25]=function(o)if type(o)=='number'then return o end
local b,m,Y=S(),a.year(),not cD()if o=='side'then return Y and(m<1945 and 3 or 1)or 12
elseif o=='heart'then return Y and(m<1960 and 8 or 4)or 18
elseif o=='noclinic'then return Y and 0 or 100
elseif o=='river'then return math.max(2,7-E.q(2)-b.energy//20)elseif o=='roof'then return math.max(1,3-E.q(3)//2)elseif o=='gas'then return math.max(1,4-E.q(6)-E.q(4)//2)elseif o=='slip'then return(4-E.q(3))*8 end
return aC.odds(o=='wits'and 4 or 6,o=='wits'and 12 or 8)end
zOo[26]=function(x,i)local b=S()local a4=a.Self.apply(x,{as={cash='_',gain='_',bet='_',trait='_',ill='_'},floor=5,why='ill'})local o=x.cash and aB(a.px(x.cash*R),x.who)or x.bet and aB(-i.v,'folk')or 0
if x.gain then zZz.pp0=aB((x.gain[1]+ai(x.gain[2]))*R);o=zZz.pp0 end
if x.bet==3 then zZz.pp0=aB(i.v*3);o=o+zZz.pp0 end
if o~=0 then a4[#a4+1]=(o>0 and'+'or'')..a.money(o)end
local F=#a4>0 and'\n'..a.Self.words(a4)or''if x.hurt then F=F..'\n'..aC.hurt(x.hurt,nil,'ill')end
if x.cut then a.BodyParts.set(b,x.cut,1)end
if x.ill then b.ill={sev=x.ill,days=0,len=6}end
if x.trait then aC.give(i.q)end
if x.shun then aC.temper().no[i.q]=true end
return F
end
zOo[27]=function(D,i)local hc,mm,x,av=D.die,D.alt,D[2],D[3]
if hc and ai(100)<=a.risk(hO(hc[1]))then aC.kill(hc[2],hc[3]);return G(hc[3])end
if mm and ai(100)<=hO(mm[1])then x,av=mm[2]or x,mm[3]or av end
if x.open then
table.remove(a.st.scenes,1)s.stack[#s.stack]={'care',x.open}a.note(G(av))return false
end
local d1=ar(x,i)return aJ(av,i)..d1
end
zOo[28]=function(b)local l=aC.temper()local r,dC,jM,ao,k=l.was,b.jail,b.cash+b.bank,0,0
local function ad(g,ng)if ng then aC.lived(g)end end
ad('poor',jM<15*R);ad('cell',dC);ad('glad',b.mood>=78 and not dC);ad('sad',b.mood<35);ad('sick',b.ill or b.inj)local xE=not dC
for B,f in ipairs(b.pp)do if f.mate or not f.kin and(f.rel or 0)>=55 then xE=false end end
ad('alone',xE);ad('fame',bf(b)>=50)
if r then
ad('toil',b.job and b.shifts-r.s>=6)ad('hurt',b.health<=r.h-14 and b.health<70)ad('swing',r.c>=100*R and(jM>r.c*8//5 or jM<r.c//2))end
for B in pairs(b.seen)do k=k+1 end
for B,w in pairs(b.crafts or{})do if w>ao then ao=w end end
l.c.towns,l.c.craft=k,ao//100
l.was={h=b.health,c=jM,s=b.shifts}end
zOo[29]=function(b)local l,_=aC.temper(),a.st.day
bU(b)for B,g in ipairs(kI)do local r=l.have[g]and aK:get(g).w;if r then E.fx(r,'gloom')end end
if l.have.thrift and ai(4)==1 and b.stock<20 then b.stock=b.stock+1 end
if not b.jail and not b.army then
if l.have.hands then aB((2+ai(5))*R,'folk','wages')end
if l.have.work and b.job and b.job.town==b.town then aB(E.pay(E.town(),b.job.tier,b.job.plot)*6//100,d4(b)[2],'wages')end
end
if l.have.road then
if l.at==b.town then l.stay=(l.stay or 0)+1;if l.stay>45 then E.fx({mood=-2})end else l.at,l.stay=b.town,0 end
end
if aj.waiting()>0 or b.jail or b.army or ai(3)>1 then return end
local g=_-(l.d or-999)>=120 and HE(l)if g then l.d=_;aj.push('te_'..g,{q=g})elseif l.have.light and not l.u1 and ai(30)==1 then l.u1=true;aj.push('te_urge',{})elseif l.have.risk and ai(40)==1 and b.cash>=10*R and _-(l.u2 or-999)>900 then
l.u2=_
aj.push('te_idle',{v=V(b.cash//10,5*R,2000*R)})end
end
zOo[30]=function()local b,_=S(),a.st.day
if b.dead then return end
local c6,p=aC.clocks(),b.inj
if p then
local aG=a.year()<1943
if not p.c and(p.k=='cut'or p.k=='burn')and not(b.ill and b.ill.sev==2)and ai(100)<=(aG and 14 or 6)then
b.ill={sev=2,days=0,len=6}cS({'1B2','1B2'})
elseif not p.c and p.k=='cut'and b.ill and b.ill.sev==2 and ai(100)<=(aG and 16 or 5)then
aC.maim(ai(2)==1 and'arm'or'leg',{'1B3','1B3'})end
p.w=p.w-1
if p.w<=0 then
b.inj=nil
local k=p.k=='leg'and 2 or p.k=='arm'and 3
if not p.c and k and ai(100)<=30 then
b.stats[k]=math.max(1,b.stats[k]-1)cS({'1B4','1B4'},fg:get(p.k).n,E.STATS[k][1])else cS({'1B5','1B5'},fg:get(p.k).n)end
end
end
if ai(48000)<=a.risk(xD())then
local aG=E.age()>=65
return aC.kill(aG and'age'or'heart',aG and{'1B6','1B6'}or{'1B7','1B7'})
end
for B,g in ipairs(s_)do
local u=b.ail and b.ail[g]if not u then
local fA=Jd(b,g)if b.pred==g and((b.stress or 0)>=60 or b.food<30)then fA=fA+fA//2 end
if ai(480000)<=a.risk(fA)then aC.catch(g)end
elseif n_(u)then
elseif u.s==3 then
local v=fg:get(g)
E.fx({health=-1},g)if ai(1000)<=a.risk(v.d)then return aC.kill(g,{'1B8','1B8'})end
elseif ai(1000)<=(g=='tumor'and 40 or 13)then
local v=fg:get(g)u.s,u.v=u.s+1,true
cS({'{1}: {2}. {3}','{1}: {2}. {3}'},v.n,v.s,u.s==3 and{'1B9','1B9'}or{'1BA','1BA'})
end
end
if _>=c6.next and not b.jail and not b.army then
local rE=b.ail and b.ail.heart
local L={}for z in('b_side b_gas b_river b_mush b_dog b_roof b_bone'):gmatch('%S+')do
local Z=c6.seen[z]if z=='b_side'and a.BodyParts.get(b,'appendix')==0 and ai(80)==1 or z~='b_side'and(not Z or _-Z>6720)then L[#L+1]=z end
end
local z=rE and rE.s>=2 and not n_(rE)and ai(3)==1 and'b_heart'or not rE and E.age()>=48 and ai(9)==1 and'b_heart'or L[1]and a.Self.choose(L)if not z then c6.next=_+60 elseif aj.push(z,{})then c6.seen[z],c6.next=_,_+900+ai(900)end
end
Ix(b)local c7=b.bond
if c7 then
local T,c=b.job,a.st.towns[c7.town]if T and T.town==c7.town and T.plot==c7.plot then
c7.w=c7.w-1
if c7.w<=0 then b.bond=nil end
else
b.bond=nil
if y.isOpen(c,c7.plot)then
local N=math.min(b.cash,c7.fee*c7.w//8)
a.pay('hero',{c.id,y.at(c,c7.plot).pub and'gov'or'biz'},N,'study')a.news({'1BB','1BB'},0,a.money(N))end
end
end
end
end
do
local E,I,J,M,P,R,a,aK,ab,aj,au,b3,bP,iw,jB,qy,y=Sim.coldEnv[2338]()
zOo[31]=function(n)local DU='e1 0-99 1-5 0-9999 0 0|e2 0-99 1-5 0-9999 0 0|e3 0-99 1-5 0-9999 0 0|e4 0-99 1-5 0-9999 0 0|'..'e5 0-99 1-5 0-9999 0 0|e6 0-99 1-5 0-9999 0 0|e7 0-99 1-5 0-9999 0 0|e8 0-99 1-5 0-9999 0 0|'..'e9 0-99 1-5 0-9999 0 0|j1 0-99 1-5 0-9999 2 0|j2 0-99 1-5 0-9999 2 0|j3 0-99 1-5 0-9999 2 0|'
..'j4 0-99 1-5 0-9999 2 0|n1 42-99 1-5 0-9999 20 0|n2 0-99 1-2 1905-1970 4 0|n3 44-99 1-5 0-9999 4 0|'..'n4 57-99 1-2 0-9999 20 0|n5 30-99 1-5 0-9999 90 0|n6 58-99 1-5 0-9999 40 0|n7 40-99 1-5 0-9999 90 0|'..'n8 42-99 1-5 0-9999 20 0|n9 32-58 2-4 0-9999 30 0|n10 30-99 1-5 0-9999 10 0|n11 35-99 2-5 0-9999 10 0|'
..'n12 30-99 3-5 0-9999 10 0|n13 28-99 3-5 0-9999 10 0|n14 28-99 3-5 0-9999 4 0|n15 35-99 4-5 0-9999 10 0|'..'n16 0-99 1-5 1925-1950 2 0|'..'n17 0-99 2-5 1955-1982 2 bank+plant+factory+townhall+university+college+hospital+paper+station+port+offices|'
..'n18 30-99 2-5 1988-2012 2 bank+plant+factory+townhall+university+college+hospital+paper+station+port+offices+shop+store+library+post+police+school+clinic+pharmacy+court|'..'n19 0-99 1-5 2011-9999 2 bank+plant+factory+townhall+university+college+hospital+paper+station+port+offices+shop+store+library+post+police+school+clinic+pharmacy+court|'
..'n20 0-99 1-5 1882-1912 2 0|n22 0-99 2-5 1972-9999 10 0|n23 0-99 1-5 0-9999 4 0|n24 0-99 1-5 0-9999 4 0|'..'n25 20-99 1-5 0-9999 20 0|n26 0-99 1-5 0-9999 4 0|n27 0-99 1-3 0-9999 4 0|n28 0-99 1-5 0-9999 4 0|'..'n29 0-99 3-5 0-9999 4 clinic+hospital|n30 0-99 3-5 0-9999 4 clinic+hospital|n31 0-99 2-5 0-9999 4 police|'
..'n33 0-99 2-5 0-9999 4 school|n34 0-99 1-3 0-9999 4 factory+plant+workshop+sawmill|n35 0-99 2-5 0-9999 4 paper|'..'n36 0-99 1-5 0-9999 4 station+depot|n37 0-99 2-5 0-9999 4 bank|n38 0-99 2-5 0-9999 4 townhall|'..'n39 0-99 1-5 0-9999 4 shop+store+market|n40 0-99 1-5 0-9999 4 tavern+restaurant+cafe+inn|'
..'n41 0-99 1-5 0-9999 4 farm+fishery|n42 48-99 3-5 0-9999 20 clinic+hospital|n43 46-99 2-5 0-9999 20 school|'..'n44 45-99 2-5 0-9999 20 police|n45 40-99 2-5 0-9999 20 station+depot|n46 48-99 1-5 0-9999 20 shop+store+market|'..'n47 38-99 1-5 0-9999 20 tavern+restaurant+cafe+inn|n48 48-99 1-5 0-9999 20 factory+plant+workshop|'
..'n49 42-99 2-5 0-9999 20 paper|n50 38-99 2-5 0-9999 20 bank|n51 45-99 3-5 0-9999 20 townhall|'..'n52 40-99 1-5 0-9999 20 farm+fishery|n53 62-99 1-5 0-9999 20 0|n54 28-57 2-5 0-9999 40 0|'local b,L,k=a.st.hero,{},tonumber
local C,a5,m=b.job,E.age(),a.year()
local Z=y.at(a.st.towns[C.town],C.plot)for z,i,e,o,v,u,x,r,g in DU:gmatch('(%w+) (%d+)-(%d+) (%d)-(%d) (%d+)-(%d+) (%d+) ([^|]+)')do
if a5>=k(i)and a5<=k(e)and C.tier>=k(o)and C.tier<=k(v)and m>=k(u)and m<=k(x)and(C.wks or 0)>=k(r)and(g=='0'or Z and('+'..g..'+'):find('+'..Z.id..'+',1,true))and a.fresh('w_'..z,8)then L[#L+1]=z end
end
local z=a.Self.choose(L,'wk')if z and aj.push('wk'..#iw:get(z).o,{id=z,t2=n and n[2]==1 or nil,f=a.rnd(2)==1})then return a.fresh('w_'..z,0,true)end
end
zOo[32]=function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local r,_,T=bP(),q.day,b.job
local n,c
if T then
c=q.towns[T.town]n=jB(c,T.plot)if(T.wn or 0)>=3 then
local k=(T.wks or 0)+1
T.wks=k
if k%4==0 then b.hasRec=true end
if k==4 and b.town==c.id then
local aA=ab.chance(c,T.plot,100)if aA then aA.rel=aA.rel+10;a.news({'1RK','1RK'},c.id,ab.full(aA))end
end
if k%96==0 and b.stats then
local g=n and(n[2]==3 and 1 or n[2]==2 and 2 or 4)or 2
if b.stats[g]<6 then b.stats[g]=b.stats[g]+1 end
end
end
T.wn=0
end
if b.jail or b.army then return end
for g=#r.log,1,-1 do
local u=r.log[g]if _>=u.d and aj.waiting()==0 and(u.s==3 or T)then table.remove(r.log,g);aj.push('wk2',{id=u.s==3 and'ht'or'hcl',kd=u.k});break end
end
if T and b.town==c.id and not r.trip and not r.run and not b.ill then
local ws=T.wks or 0
if _>=r.tn and ws>=3 and not b.mayor and n and n[4]~=''and(T.tier>=2 or a.rnd(4)==1)then
local k0,O={},{}for g in n[4]:gmatch('%a+')do k0[#k0+1]=g end
for B,bF in ipairs(J.roadsOf(c.id))do
local p=q.towns[bF[1]==c.id and bF[2]or bF[1]]if J.natOf(p)==J.natOf(c)and y.has(p,'bed')then O[#O+1]=p.id end
end
if O[1]then
local eu=k0[a.rnd(#k0)]r.tc=(r.tc or 0)+1
r.tn=_+(75+a.rnd(60))*M(3,1+r.tc//8)if aj.push('wk3',{id='tof',c=O[a.rnd(#O)],kd=eu,n=aK:get(eu)[3]+a.rnd(3),m=40+E.pay(c,T.tier,T.plot)*6//100})then return end
end
end
if _>=r.tw and aj.waiting()==0 and ws>=2 and a.rnd(3)==1 then
I.happen(n)r.tw=_+(q.detail==1 and 240 or q.detail==3 and 70 or 140)+a.rnd(50)elseif n and _>=r.hn and _-r.hl>=7 and ws>=1 and aj.waiting()==0 and qy:get(n[3])[2]then
if aj.push('wk2',{id='hc',kd=n[3]})then r.hn=_+((q.detail==1 and 90 or q.detail==3 and 28 or 56)+a.rnd(28))*M(6,1+(r.hi or 0)//3);r.hi=(r.hi or 0)+1 end
end
end
if not T and b.cash<6*R and b.health>15 then
local k=b3({b.town,'biz'},E.pay(E.town(),1)*(30+E.q(1)*2)//100,'wages')b.energy=P(10,b.energy-12)if k>0 and _>=(r.poor or 0)then
r.poor=_+28
a.news({'1RL','1RL'},b.town,au(k))
end
end
end
end
do
local E,FK,Gb,Gs,a,aj,bg,fH,kL,y=Sim.coldEnv[2339]()
zOo[33]=function()local q=a.st
local b,A=q.hero,q.mon
if not A or not b or b.dead then return end
local _,c=q.day,E.town()if A.ln[1]then Gb(b,A)end
if A.a then
Gs(A)if next(A.own)and fH()and aj.waiting()==0 and bg(q.seed,_,5,71)%30==0 then
local j=2+bg(q.seed,_,6,71)%(#A.a-1)if A.a[j].k==2 and not A.a[j].dead then aj.push('sx_tip',{i=j})end
end
end
if next(A.ipo)then FK(b,A)end
for K,v in pairs(A.o)do
local a5=_-(v.u or 0)if v.paid then if not v.f and a5>=336 then A.o[K]=nil end
elseif a5>56 then A.o[K]=nil end
end
local C=A.j[c.id]if C and C.r~=0 and(C.hush or 0)<_ and y.has(c,'ads')and a.rnd(6)==1 then
if(C.paid or 0)>_ or C.r>=25 then kL(c,C,true)elseif C.r<=-25 then kL(c,C,false)end
end
end
end
do
local M,P,V,a,aQ,ak,au,b3=Sim.coldEnv[2340]()
zOo[34]=function(l,b,_)for k,p in ipairs(l.sk)do
if _>=p.t then
p.t=p.t+168
local r,n=ak:get(59)[p.x][1],a.rnd(100)+(p.q-50)*12//100
if a.rnd(1000)<=V(28-(p.q-50)*7//10,8,60)then
table.remove(l.sk,k)a.news({'1f7','1f7'},0,r,au(p.p))
return aQ(54,{fr=p.fr,x=p.x,v=p.p},true)end
if n<=38 then p.v=P(1,p.v*93//100);return end
local v=b3({p.town,'biz'},p.v*(n<=85 and 4 or 6)//100)p.dv=p.dv+v
if v>0 then a.news({'1f8','1f8'},0,r,au(v))end
p.v=M(50000000,p.v*(n<=85 and 103 or n<=97 and 120 or 180)//100)return n>97 and aQ(55,{fr=p.fr,x=p.x,i=p.id,v=p.v},true)end
end
local i=l.ask
if i and _>=i.d then l.ask=nil;i.k=nil;return aQ(53,i,true)end
if _<(l.snx or 90)or a.rnd(3)>1 then return end
local p,g,w=l.sk[a.rnd(P(1,#l.sk))]
if p and a.rnd(2)==1 then
if _-p.d<100 then return end
g=55+a.rnd(3)p=aQ(g,{fr=p.fr,x=p.x,i=p.id,v=g==56 and P(200,p.v*3//10)or p.v*(105+a.rnd(35))//100})elseif#l.sk<4 and b.cash>=2400 then
local L={}for B,f in ipairs(b.pp)do if(f.rel or 0)>=36 and not f.dead and f.n~=l.lastn then L[#L+1]=f end end
local f,r=L[1]and L[a.rnd(#L)],11
if not f then return end
for B=1,40 do
local h=a.rnd(16)local eW=ak:get(59)[h]if h>1 and a.year()>=eW[2]and a.year()<=eW[3]then r=h;break end
end
p=aQ(52,{fr={f=f.f,n=f.n,s=f.s,name=f.name},x=r,v=V(b.cash//5,1200,1600000),q=22+a.rnd(52)+f.rel//10})
if p then l.lastn=f.n end
end
if p then l.snx=_+100+a.rnd(90)end
end
end
do
local E,M,P,R,a,aj,bf,bs,cz,fO,fk,gM,iG,lb,q8=Sim.coldEnv[2341]()
zOo[35]=function(c,k)local w,l=(k<0 and-k or k)*lb(c)//100,1
while w//l>=100 do l=l*10 end
return(w+l//2)//l*l*(k<0 and-1 or 1)end
zOo[36]=function(t,k)
t.p=P(0,t.p+k)if t.p>=fO:get(t.k)[2]*10 and not t.e then gM(t)end
end
zOo[37]=function(o,b)local X,C=o.of,q8()if not X and not C then o.dirt,o.honor=P(0,o.dirt-1),0;return end
local c=a.st.towns[X and X.c or C.town]if o.st==3 then
local k=X and(20+fk(c)*15)*R or(4+fk(c)*3+C.tier*4)*R
k=M(k,P(0,c.biz))
a.pay({c.id,'biz'},'hero',k,'bribe')o.honor=0
if X then X.susp,X.took=M(100,X.susp+3),X.took+k else o.dirt=M(100,o.dirt+3)end
elseif o.st==1 then
o.honor=o.honor+1
if X then X.susp=P(0,X.susp-1);if o.honor%2==0 then X.appr=M(100,X.appr+1)end
else
o.dirt=P(0,o.dirt-2)if o.honor>=12 then
o.honor=0
C.plus=(C.plus or 0)+E.pay(c,C.tier,C.plot)*6//100
bf(c.id,4)bs({'1p0','1p0'},0)end
end
else o.dirt=P(0,o.dirt-1)end
if C and o.dirt>8 and a.rnd(1000)<=o.dirt*(11+cz(c)*2)//10 then
local N=(60+o.dirt*2)*R
o.dirt=0
E.lose({'1p1','1p1'})iG('corrupt',c.id,N,{'1p2','1p2'})
return
end
if a.st.day>=(o.gnext or 0)and b.town==c.id then
local v=X and X.susp or o.dirt
local g=v>=22 and a.rnd(2)==1 and'g5'or o.st==1 and a.rnd(4)==1 and'g6'or'g'..a.rnd(4)if g~=o.glast and a.fresh(g,3)and aj.push(g,{c=c.id})then a.fresh(g,0,true);o.glast=g end
o.gnext=a.st.day+18+a.rnd(16)end
end
end
Sim.ov=zOo error('',0)
