local zOo={}
do
local BJ,E,EW,FU,GI,Gt,J,P,S,V,a,aK,aQ,ab,ac,ag,aj,br,bs,e2,fd,fh,fi,fu,gH,gw,hX,iH,kv,lb,oH,ri,xa,y,yV,zi=Sim.coldEnv[2597]()
zOo[1]=function(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]if b.mayor==c.id or not y.has(c,'office')or c.gov<lb(c)*2 or not BJ(c)then return end
local ar=zi(c)[1]if not ar then return end
local p=q.towns[ar[1]]local B,aB=V.mayor(c)local i,e=ab.pairs(aB)
local k=c.gov//3+a.rnd(P(1,c.gov//3))a.pay({c.id,'gov'},{p.id,'folk'},k,'theft')oH(c)local B,ob=V.mayor(c)local h,m=ab.pairs(ob)o.fled={n=aB.n,s=aB.s,c=c.id,to=p.id,sum=k,day=q.day}bs({'1pB',
'1pB'},0,y.pair(c),i,e,a.money(k),y.pair(p),h,m)end
zOo[2]=function(o,b)local q=a.st
for z,p in pairs(o.hits)do p.left=p.left-1;if p.left<=0 then o.hits[z]=nil;y.touch(q.towns[z])end end
local p=o.hits[b.town]if p and not p.met and p.left>20 and p.day~=q.day then p.met=true;aj.push('come',{c=b.town})end
if o.plan or q.day<140 or a.rnd(64)>1 then return end
local z=a.rnd(7)==1 and b.town or a.rnd(#q.towns)local c=q.towns[z]if o.hits[z]or y.pop(c)<40 then return end
local g=a.rnd(aK.n)if not yV(c,aK:get(g)[6])then return end
o.plan={k=g,c=z,d=q.day+7+a.rnd(7)}
if z==b.town and a.rnd(3)>1 then aj.push('omen',{c=z})end
end
zOo[3]=function(o,b)local q=a.st
FU(o)for B,u in ipairs(o.gw)do
if not u.e then
local c=q.towns[u.c]local bx=a.Towns.stateAcc and a.Towns.stateAcc(c)local a3=br(c,100)//20
if bx and a.st.towns[bx[1]].state>=a3 then a.pay(bx,'world',a3,'works')
elseif c.gov>0 then a.pay({c.id,'gov'},'world',c.gov//20,'works')end
aQ(u,(5+fi(c)*2)*(o.hits[u.c]and 3 or 10)//10)end
end
if q.day<o.next then return end
o.next=q.day+420+a.rnd(420)local cv=0
for B,u in ipairs(o.gw)do if not u.e then cv=cv+1 end end
if cv>=3 or#o.gw>=24 then return end
for B=1,6 do
local c=q.towns[a.rnd(5)<=2 and b.town or a.rnd(#q.towns)]local k,g=a.rnd(16),nil
for z in xa:gmatch('%S+')do k=k-1;if k==0 then g=z end end
if gw(c,g)then fd(c,g);return end
end
end
zOo[4]=function(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]local d6=ri(c)<=2 and a.rnd(3)>1
local n,fp=ac(c.id),a.rnd(#c.plots)local f=c.plots[fp]local g=ag.list[f&63]local bT=a.rnd(4)if bT==1 then
if d6 and not n.mon and y.pop(c)>=300 and c.gov>br(c,60)then
n.mon=a.rnd(8)a.pay({c.id,'gov'},'world',br(c,60),'build')bs({'1pt','1pt'},c.id,y.pair(c),e2:get('mon')[n.mon])elseif not d6 and n.mon and a.rnd(4)==1 then
bs({'1pu','1pu'},c.id,y.pair(c),e2:get('mon')[n.mon])
n.mon=nil
end
elseif bT==2 and g and g.cap>0 and y.stageOf(f)==0 and y.ownerOf(f)==0 then
local bk,bM=y.condOf(f),y.fix(c,fp)if d6 and bk<=6 and c.folk>=bM*6 then
a.pay({c.id,'folk'},'world',bM*3,'repair')c.plots[fp]=y.setCond(f,bk+3);y.touch(c)
bs({'{1}: {2}','{1}: {2}'},c.id,y.pair(c),e2:get('alive')[1])elseif not d6 and bk>=4 then
c.plots[fp]=y.setCond(f,bk-2);y.touch(c)if y.numOf(f)==0 and not(b.home and b.home.town==c.id and b.home.plot==fp)then
y.close(c,fp,'empty')
bs({'{1}: {2}','{1}: {2}'},c.id,y.pair(c),e2:get('alive')[2])end
end
elseif bT==3 and d6 and c.id==b.town and y.pop(c)>=600 and aj.waiting()==0 then
local vq=y.find(c,'walk')local g=a.rnd(fi(c)>=3 and 2 or 1)if#vq>1 and a.fresh('gr'..g,8)and aj.push('green',{c=c.id,i=vq[#vq],k=g})then a.fresh('gr'..g,0,true)end
end
end
zOo[5]=function()local b=S()if b.dead then return end
local o=fh()local q=a.st
if o.of then Gt(o,o.of,b)end
hX(o,b)for g=#o.trail,1,-1 do
local e=o.trail[g]e.w=e.w-1
if a.rnd(1200)<=e.r*10 then
table.remove(o.trail,g)local c=q.towns[e.c]oH(c)bs({'1pv','1pv'},0,y.pair(c))iH('bribe',e.c,e.s,{'1pw','1pw'})
elseif e.w<=0 then table.remove(o.trail,g)end
end
EW(o,b)gH(o,b)fu(o,b)if a.rnd(50)==1 then GI(o,b)end
local hi=o.hunt
if hi and hi[2]>0 and not b.jail then
local bn=J.natOf(E.town())if bn~=hi[1]then
if q.day>=hi[3]and aj.push('hunt',{c=b.town,s=hi[2]})then hi[3]=q.day+45 end
elseif not a.Law then
local k=kv()bs({'1px','1px'},0,a.money(k))end
end
end
end
do
local M,P,a,c3,jE=Sim.coldEnv[2599]()
zOo[6]=function(c,b)if not b or b.dead or b.jail or b.army or b.town~=c.id or b.cash<500 then return end
local cC=jE(c)local i6=cC and cC.safe or 5
local a8=i6>=8 and 2 or(9-i6)*(9-i6)*2
if b.traits and b.traits.wary then a8=a8//2 end
a8=a8*(a.Rules and a.Rules.pct(c,'crime')or 100)//100
if a.rnd(1000)>a8 then return end
local O=c3:get('theft')
local g=b.home and b.home.town==c.id and a.rnd(3)or(a.rnd(2)==1 and 1 or 3)local N=M(b.cash,P(500,b.cash*(5+a.rnd(15))//100))a.pay('hero',{c.id,'folk'},N,'theft')a.news(O[g],c.id,a.money(N))if a.Body then a.Body.stop=a.F(a.T(O[g]),a.money(N));if a.Body.lived then a.Body.lived('robbed')end end
end
end
do
local E,IZ,J,M,P,R,a,aQ,ai,aj,b2,cS,cy,da,fw,hL,iH,kF,kx,tB,tj,y=Sim.coldEnv[2600]()
zOo[7]=function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local A=da()local Z=q.day
local bn=J.natOf(E.town())if A.pen then
b2(fw(),A.pen,'pension')if not A.pen1 then A.pen1=true;aQ('pension_first')end
end
if E.age()>=65 and not cy('blind')and ai(4000)==1 then
A.cat=true
a.news({'260','260'},0)kF.give('blind')end
local x=A.f
if x then
b2(fw(x.nat),y.wage(q.towns[x.town]or E.town(),tj[x.r]),'army')
if not x.war and b.town~=x.town and J.natOf(E.town())~=x.nat then
hL()a.news({'261','261'},0)end
end
local r=tB(x and x.nat or bn)if r then
if x then
if not x.war and not x.call and aj.waiting()==0 then x.call=true;aQ('army_call')end
elseif r.run then
if Z>=r.run then
r.run=nil
if bn~=r.side then
r.gone=true
a.news({'262','262'},0)
else iH('dodge');aQ('patrol')end
end
elseif r.gone then
if bn==r.side and ai(3)==1 then r.gone=nil;iH('dodge');aQ('patrol')end
elseif not r.called and b.sex~=2 and not b.jail and not b.mayor and E.age()>=18 and E.age()<=40 and aj.waiting()==0 and ai(8)==1 then
aj.push('draft',{})end
elseif A.w and not kx()then
r,A.w=A.w,nil
local BT=r.tilt+a.hash(q.seed,r.at,r.d0,7)%41-20
local gG,hN=BT>=0 and r.a or r.b,BT>=0 and r.b or r.a
if r.b>0 then
local i,e=fw(hN),fw(gG)local N=P(0,q.towns[i[1]].gov)//20
if N>0 and i[1]~=e[1]then a.pay(i,e,N,'war')end
cS({'263','263'},J.NATIONS[(gG+q.seed)%#J.NATIONS+1])end
if x and x.war then x.over=true end
end
if A.rw>=3 and Z-A.rlast<=40 and not b.army and not b.jail and aj.waiting()==0 and ai(9)==1 then
local N=M((15+A.rw*4)*R,P(0,E.town().folk//4))if N>0 then aQ('ring_fix',{c=N})end
end
local e=q.band
if e then IZ(b,e)end
end
end
do
local P,a,e2,h2,y=Sim.coldEnv[2601]()
zOo[8]=function()local q=a.st
if not q or not q.towns then return end
local Y=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if c.rul then
local an,ds=0,0
for z,Z in pairs(c.rul)do
local t=e2[h2[z]]if t then
an=an+t[10]local eb=(q.day-Z)//7
ds=ds+(eb<12 and t[8]or eb<52 and t[8]//2 or 0)end
end
local N=y.pop(c)*(an<0 and-an or an)//100
if N>0 then
if an>0 then a.pay({c.id,'gov'},{c.id,'folk'},math.min(N,P(0,c.gov)),'rules')
else a.pay({c.id,'biz'},{c.id,'gov'},math.min(N,P(0,c.biz)),'rules')end
end
if Y and Y.c==c.id and ds~=0 then Y.acc=(Y.acc or 0)+ds end
end
end
end
end
do
local E,G_,J,M,R,W,Z,a,aQ,ab,ad,ag,ai,aj,ak,b0,bs,e3,eO,fu,g_,mn,nG,qL,qR,rk=Sim.coldEnv[2604]()
zOo[9]=function()local c=E.town()for j=1,#c.plots do
local f=c.plots[j]if f>>16&3==2 and f&63>0 and ag.list[f&63].cap==0 then return j,ag.list[f&63]end
end
end
zOo[10]=function(K,i)i.key=K;return aj.push('tie'..#ak:get(K).o,i)end
zOo[11]=function(c,b)local t,f,v=c.e,g_('e'),Z()if c.eh and v>=c.eh[2]and not fu(t)then
local h=c.eh
local i={f=false,n=ai(12),s=h[3],age=26,c=b.town}
c.eh=nil
qR('e',i,{45,'blood',h[1]},2)i.m=b0(c.e)return aQ(9,i)end
if not fu(t)then
if t and t.st~='dead'and t.st~='shot'and f and v>=(c.ea or 0)and ai(4)==1 then c.ea=v+700+ai(500);return aQ(25,mn(t,f))end
local a5=E.age()if v<c.en or a5<18 or a5>=68 then return end
local ax={4,5,6}if b.job and(b.job.wn or 0)>=6 then ax[4],ax[5]=3,3 end
if e3()then ax[#ax+1]=7;ax[#ax+1]=7 end
for B,p in ipairs(b.pp)do if p.mate then ax[#ax+1]=8 end end
if aQ(a.Self.choose(ax,'clash'),{f=ai(3)==1,n=ai(12),s=ai(16),age=W(a5-4+ai(9),17,60),c=b.town})then c.en=v+260+ai(200)end
return
end
if not f then f=eO(t,15,'e',t.p);f.age=qL(t)end
if(t.away or 0)>v or(t.quiet or 0)>v then return end
local i=mn(t,f)local eu=a.st.civ and a.st.civ.camp
if eu and eu.c==b.town and t.p=='power'and t.voted~=eu.day then t.voted=eu.day;return aQ(18,i)end
if t.news then t.news=nil;i.m=b0(t);return aQ(9,i)end
if v<t.nx or J.natOf(a.st.towns[f.town])~=J.natOf(E.town())then return end
t.nx=v+280+ai(220)-t.h
local j7=a.st.fam
for j,ew in ipairs(j7 and not t.kin and j7.kids or{})do
if a.Family.kidAge(ew)>=19 and not ew.away and ai(3)==1 then t.kin=1;i.m,i.k=(ab.pairs({f=ew.f,n=ew.n,s=1})),j;return aQ(24,i)end
end
if t.h<=18 then return aQ(23,i)end
if t.r==4 and t.h>=60 and v-t.b>=4000 and not t.fin then t.fin=1;t.used={};return aQ(26,i)end
if t.weak then t.weak=nil;i.v=nG(8,12);i.m=i.v;return aQ(22,i)end
local ax=G_(t,b)if not ax[1]then t.used={};t.nx=v+700+ai(400);return aQ(t.h>=50 and 26 or 23,i)end
local g=a.Self.choose(ax,'en')t.used[g]=(t.used[g]or 0)+1
bs(t,ak:get(g).t)i.v=(g==13 or g==17)and nG(3,8)or g==15 and nG(5,20)or nil
i.m=i.v
return aQ(g,i)end
zOo[12]=function(c,b)local x,f,v=c.f,g_('f'),Z()if c.fl then local i=c.fl;c.fl=nil;return aQ(44,i)end
if x and not x.st and not f then rk()end
if not x or x.st=='dead'then
local a5=E.age()if v>=c.fn and a5>=17 and a5<(x and 45 or 62)and aQ(({29,30,31})[ai(3)],{f=ai(2)==1,n=ai(12),s=ai(16),age=W(a5-3+ai(5),16,70),c=b.town})then c.fn=v+200 end
return
end
if not f then return end
x.cl=f.rel
local i,K=mn(x,f),nil
if x.st then
if v>=c.fn and(x.far or 0)<3 then x.far,c.fn,i.v,i.m=(x.far or 0)+1,v+1500,20*R,20*R;return aQ(40,i)end
return
end
if f.rel>=35 and v-(x.aid or-999)>420 then
if b.cash<8*R and not x.me then K=36;i.v=(10+10*x.r)*R;i.m=i.v
elseif b.health<35 and f.town==b.town then K=37 end
if K then x.aid=v;bs(x,ak:get(K).t);return aQ(K,i)end
end
if x.me and v>=(x.md or 0)then x.md,i.v,i.m=v+200,x.me,x.me;return aQ(39,i)end
if v<c.fn or f.town~=b.town then return end
x.told=(x.told or 0)+1
c.fn=v+200+ai(240)+M(x.told,18)*24
local ax={}if x.r<4 then ad(ax,x,32,3,2)end
for B,p in ipairs(b.pp)do if(p.mate or 0)>=2 and v-x.b>1400 then ad(ax,x,33,1,1)end end
for j,ew in ipairs(a.st.fam and a.st.fam.kids or{})do if a.Family.kidAge(ew)<12 then ad(ax,x,34,4,1);i.k=i.k or j end end
if fu(c.e)and c.e.h>=30 then ad(ax,x,38,3,1)end
if E.age()>=58 then ad(ax,x,41,4,2)end
K=ax[1]and ax[ai(#ax)]if K and aQ(K,i)then x.used[K]=(x.used[K]or 0)+1;bs(x,ak:get(K).t)end
end
end
do
local DJ,E,ED,EN,G,M,P,R,a,a3,aQ,ag,aj,ak,bs,d,dv,n3,nC,pK,tw,ur=Sim.coldEnv[2605]()
zOo[13]=function(H,b)local q=a.st
local Z,m,x=q.day,a.year(),H.heads[#H.heads]if b.jail and H.will then H.will.bad=true end
if b.jail or b.army or aj.waiting()>0 then return end
local i,r,z=x and{n=x.n,f=x.f},H.will,nil
if not x then
elseif H.due and Z>=H.due then
local k=b.cash//R*3
local l=k>=100000 and 10000 or k>=10000 and 1000 or 100
i.v=P(2000,M(1000000,(k+l//2)//l*l))*R
if aQ('dy_will',i)then H.due=nil end
return
elseif H.r2 and Z>=H.r2 then if aQ('dy_relic',i)then H.r2=nil end return
elseif r and(r.k=='rich'and b.cash+b.bank>=r.n or r.k=='fame'and(b.fame and b.fame[b.town]or 0)>=r.n or r.k=='pure'and not r.bad and m>=r.by)then
if aQ('dy_done',i)then H.will=nil;bs({'2ST','2ST'})end
return
elseif r and(r.bad or m>r.by)then if aQ('dy_fail',i)then H.will=nil end return end
if Z-b.day0<150 or a.hash(q.seed,Z,93)%6>0 then return end
local F={}
if x and Z-(H.fd or-999)>500 then
for g in('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+')do if not H.used[g]then F[#F+1]=g end end
end
if F[1]then
z=F[a.rnd(#F)]i.v=a3({0,30,12,2500})if z=='dy_cousin'or z=='dy_rumble'then
local n=a.rnd(384)
i.f,i.n=n%2==0,pK({sex=n%2+1,n=n%12+1,s=n//12%16+1})end
if aQ(z,i)then H.fd,H.used[z]=Z,1 end
return
end
if Z-(H.wd or-999)<=420 then return end
for j,t in ipairs(H.tr or{})do
if(H.used['t'..j]or 0)<2 then
for g in(m<t.b and'wo_seer'or m<t.d and''or DJ[t.k]..(m-t.d<55 and m-t.d>=3 and'wo_old 'or'')..'wo_ghost'):gmatch('%S+')do
if not H.used[g]and(g~='wo_work'or t.w)then F[#F+1]=g;F[#F+1]=j end
end
end
end
if not F[1]then return end
local n=a.rnd(#F//2)*2
z,n=F[n-1],F[n]local t=H.tr[n]if aQ(z,{n=t.n,f=t.f,v=z=='wo_chest'and(90+a.rnd(200))*R or a3({0,20,6,300}),w=z=='wo_work'and t.w or nil,sr=z=='wo_seer'or nil})then
H.wd,H.used[z],H.used['t'..n]=Z,1,(H.used['t'..n]or 0)+1
bs({'2SU','2SU'},t.n)end
end
zOo[14]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H=dv()local A=H.m
A.top,A.fame,A.cell,A.mayor=P(A.top or 0,b.cash+b.bank),P(A.fame or 0,ur(b)),(A.cell or 0)+(b.jail and 1 or 0),A.mayor or b.mayor and true
H.dirty=H.dirty or b.jail and true
local n=H.dk and not H.ds and EN(H,b)if n or n==false and not H.ds then
local v,l=ak:get(22)[H.dk],ag().stars
H.ds=n and 2 or 1
if n then
l[v[1]]=(l[v[1]]or 0)+1
n3()a.Self.fame(b.town,8)bs({'2SV','2SV'},v[2])
end
a.note(n and d(-10016)..G(v[2])..d(-10017)or d(-10018)..'. '..G(v[2])..d(-10019))
end
for B,z in ipairs(H.al)do
local i=not H.ad[z]and nC(z)if i and tw(i,H,b)>=100 then
H.ad[z]=a.year()bs({'2Sa','2Sa'},i[2],E.STATS[i[4]][1])
end
end
ED(H,b)end
end
do
local E,M,P,a,a3,aI,aQ,ai,aj,ak,bD,bs,dv,hY=Sim.coldEnv[2606]()
zOo[15]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H,bC=dv(),q.day
local v,D,h=H.d,H.o,H.z
if(D.left or 0)>0 then D.left=D.left-1;a.pay('world','hero',D.inc,'royalty')end
if b.jail or b.army or q.way then return end
if v and(v.st or 0)>1 then E.fx({mood=v.st==3 and 3 or 1})end
if v and v.st then v=nil end
local dh=aj.waiting()==0
if not v then
if dh and not H.d and not H.ask and E.age()>=17 and bC-b.day0>=60 then H.ask=true;aQ(40,{})end
else
local r=ak:get(v.k)if v.auto and b.energy>=40 then aI(4,1,true)end
if r.last and E.age()>r.last then v.q,v.ch=P(0,v.q-40),4;aI(13)elseif bC-v.since>1680+(v.ch==1 and 336 or 0)then if dh then aQ(41,{m=r.t})end
else aI(5)end
end
if D.k and not D.fin then
local r=ak:get(42+D.k)
if D.auto and not D.turn and bC-(D.did or-99)>=7 and b.energy>=45 then E.fx({energy=-10});aI(16,4+hY(r)//40,ai(3)==1 and 1 or 0)end
if D.turn and bC>=D.turn and aj.waiting()==0 then
local i,f={m=r.t,v=D.st==4 and a3(50,250,20000)or a3(5,15,1500)},bD(ai(2)==1)
if D.st==3 then i.f,i.n,i.s,i.age=f.f,f.n,f.s,f.age end
if aQ(48+D.st,i)then
if D.st<5 then D.st,D.pr,D.turn=D.st+1,0,nil else D.turn=bC+200 end
end
end
end
if h.none or h.fin or aj.waiting()>0 then return end
if not h.k then
if bC>=(h.w or 0)then
local g,zS=ai(4),false
for B,p in ipairs(b.pp)do if p.kin==1 then zS=true end end
if g==1 and not zS or g==4 and not b.noKin then g=b.noKin and 4 or 1+ai(2)end
h.k,h.n,h.q,h.p,h.nx=g,0,0,bD(g==1 or g==3 and b.sex==2),bC+250+ai(300)bs(11,ak:get(53+g).t)end
return
end
if h.n==4 then h.n=3 end
if bC>=h.nx then
local w,f=h.k==4 and(h.n>=3 and 900+ai(12)*100 or 10+ai(20))*40 or nil,h.p
if aQ(55+h.k*4+M(h.n,3),{f=f.f,n=f.n,s=f.s,age=f.age,v=w,m=w})then h.n,h.nx=h.n+1,bC+420+ai(500)end
end
end
end
do
local Bt,E,P,R,a,a3,aQ,ab,ai,aj,dV,dv,hH,lB,un=Sim.coldEnv[2607]()
zOo[16]=function(pF)local n=ai(100000);return{n=n%12+1,s=n//12%16+1,f=not pF and n//192%2==1}end
zOo[17]=function(g,i)local m=g=='ax_old'and 2 or(g:find('^[ar][xn]_')or g=='tl_tax'or g=='tl_warn'or g=='tl_sick')and 5
if m and not a.fresh(g,m)then return false end
i.k=Bt(g)if not aj.push('echo',i)then return false end
if m then a.fresh(g,0,true)end
dv().last=a.st.day
return true
end
zOo[18]=function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 then return end
local H,Z,m,a5=dv(),q.day,a.year(),E.age()local dU=Z-H.last
local t=hH()if t[9]~=0 and ai(2)==1 then E.fx({mood=t[9]})end
local L=H.lend
if L and Z>=L.d then
local o=un(L.e)or t
local Cs=ai(100)<=o[7]local w=Cs and L.v*o[8]//10 or L.v
if aQ(Cs and'er_pay'or'er_lost',{v=w,m=a.money(w),e=L.e})then H.lend=nil end
return
end
if H.e~=t.i then
if H.e or m<=t[2]+2 or Z-b.day0>=370 or ai(6)==1 then
if dU>=7 and aQ('er_'..t[1],{})then
H.e,H.ed=t.i,Z
local c=dV('er_'..t[1]).t
a.Press.note('event',{'2y5','2y5'},0,{c[1],c[2]})end
return
end
elseif not H.done[t[1]]and not L and Z-(H.ed or 0)>220 and dU>=28 and ai(30)==1 then
local k=a3({12,15,8000})if aQ('ea_'..t[1],{v=k,m=a.money(k)})then H.done[t[1]]=1 end
return
end
local hF=q.civ
local eu=hF and hF.camp
if eu and H.vt~=eu.day and b.town==eu.c then
H.vt=eu.day
local ax={}if hF.of and hF.of.took>0 then ax[1]='ec_ledger'end
if b.traits and b.traits.record or q.law and q.law.terms>0 then ax[#ax+1]='ec_theft'end
if ax[1]and aQ(ax[ai(#ax)],lB())then return end
end
for j,h in ipairs(H.due)do
if Z>=h.d then
if h.j and not b.job then h.d=Z+168;h.w=(h.w or 0)+1;if h.w>12 then table.remove(H.due,j)end;return end
local i,y0={n=h.n,s=h.s,f=h.f,m=h.y},h.k:find('^fk')if y0 then i.v=a3({5,60,4000});i.m=a.money(i.v)end
if aQ(h.k,i)then
table.remove(H.due,j);H.sown[h.k]=1
local c=dV(h.k).t
if not y0 then a.Press.note('life',{'2y6','2y6'},0,{c[1],c[2]},h.y)end
end
return
end
end
if H.doc and Z>=(H.dd or 0)then
H.dd=Z+336
if b.health<85 or b.ill then
b.ill=nil;E.fx({health=20})a.news({'2y7','2y7'},0,ab.pairs({n=H.doc[1],s=H.doc[2],f=H.doc[3]}))end
end
if Z>=H.nx then
H.nx=Z+240+ai(280)
local ax={}for g,ex,e9 in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not H.sown[g]and(g~='sd_share'or m>=1912)and a5>=tonumber(ex)and a5<=tonumber(e9)then ax[#ax+1]=g end end
local g=ax[1]and ax[ai(#ax)]if g and aQ(g,lB())then H.sown[g]=1;return end
end
if dU<24 then return end
local r=H.w
if not r and not H.wrote and a5>=16 and a5<=34 and Z-b.day0>=56 and ai(8)==1 then
if aQ('le_write',{})then H.wrote=1 end
return
end
if r and m>=r.y then
local U,g=false,r.k
if g=='rich'then U=b.cash+b.bank>=3000*R or b.home and b.home.own and b.cash>=800*R
elseif g=='love'then
local x=q.ties and q.ties.f
U=q.fam and#q.fam.kids>0 or x and not x.st and(x.cl or 0)>=40
for B,f in ipairs(b.pp)do U=U or f.mate end
elseif g=='road'then local k=0;for B in pairs(b.seen or{})do k=k+1 end;U=k>=8
else U=not(b.traits and b.traits.record or a.Body.has('hard')or q.law and q.law.terms>0)end
if aQ(U and'le_yes'or'le_no',{q=g})then H.w,H.w0=nil,r end
return
end
local k,L=0,{}for B in pairs(H.did)do k=k+1 end
if k<3 and a5>=19 and a5<=62 and Z-(H.fd or-9999)>=2030 and Z-b.day0>=370 and ai(20)==1 then
for g in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not H.did[g]and(b.cash>=60*R or g~='fk_fire'and g~='fk_card')then L[#L+1]=g end end
local g=a.Self.choose(L)local i=lB()i.v=g=='fk_fire'and P(40*R,b.cash//10*7)or g=='fk_card'and P(30*R,b.cash//10*6)or a3(g=='fk_sign'and{60,200,15000}or{15,80,3000})i.m=a.money(i.v)if aQ(g,i)then H.did[g],H.fd=m,Z end
end
end
zOo[19]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
if b.pens then a.pay('world','hero',b.pens,'pension')end
local C,H=b.job,dv()if not C or b.jail or b.army or b.mayor or(C.wks or 0)<10 or q.day-(H.ax or 0)<150 or aj.waiting()>0 then return end
local n,a5=ai(1000),E.age()local g=a5>=63 and not b.pens and n<=60 and'ax_old'or n<=6 and'ax_rum'or n<=11 and C.tier>=2 and'ax_son'or n<=16 and a.year()>=1880 and C.tier<=2 and'ax_mach'or n<=24 and b.skill>=40 and'ax_poach'or n<=34 and b.skill<12*C.tier and'ax_weak'or n<=40 and'ax_cut'
if g and aQ(g,{})then H.ax=q.day end
end
end
do
local E,S,a,aj,bL,bb,kG,qI=Sim.coldEnv[2608]()
zOo[20]=function()local b,Z=S(),a.st.day
if Z<(b.agn or 0)then return end
local a5=E.age()local u=a5>=65 and 2 or a5>=50 and 1 or 0
local bt,ax=b.ag or{},{}b.agn=Z+150+a.rnd(200)for j=u*kG+1,u*kG+kG do if not bt[j]then ax[#ax+1]=j end end
local j=ax[1]and ax[a.rnd(#ax)]if j and a.Echo.push('ag_'..j,{m=a5})then b.ag=bt;bt[j]=1 end
end
zOo[21]=function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or q.way or aj.waiting()>0 or E.age()<qI[1]then return end
if not bL.later()and not(q.story and q.story.pend and not q.story.off)then bb()end
end
end
do
local E,M,P,R,a,aC,ai,aj,b2,eq,hz,iQ,lR,pc=Sim.coldEnv[2609]()
zOo[22]=function(k,Q,z)k=M(k,P(0,a.st.hero.cash))if k<=0 then return 0 end
aC('hero',{z or E.town().id,Q or'folk'},k,'crime')return k
end
zOo[23]=function()local l,b,v=a.st.sw,a.st.hero,a.st.day
if not l or b.dead then return end
local c,jt,N,k,cx=E.town(),b.jail,0,#l.g,0
for g,w in pairs(l.ht)do w=w-(g==a.W.natOf(c)and 3 or 8);l.ht[g]=w>0 and w or nil end
for z,w in pairs(l.tf)do
N=N+eq(iQ(z,w),'biz',z)if jt or k==0 or b.town~=z then w=w-(k>0 and v%14<7 and 0 or 1)elseif w>=100 then w=101 end
l.tf[z]=w>0 and M(100,w)or nil
end
if not jt then for B,A in ipairs(l.g)do cx=cx+(3+A.s//8)*R end end
k=b2(cx)l.inc=N-cx
for g=#l.g,1,-1 do
local A=l.g[g]A.l=M(100,A.l+(l.inc>0 and 1 or-2)-(jt and 1 or 0)-(k<cx and 20 or 0))if A.l<=15 then
table.remove(l.g,g)
local AT=ai(3)==1
if AT then a.Law.open(A.c or c.id,'tip',60*R,0,5)end
pc(AT and{'32u','32u'}or{'32v','32v'},hz:get(3)[A.n])
end
end
if not jt and lR()>=55 and ai(100)<=lR()-45 then
a.Law.crime('banditry',c.id,0,true);lR(-30)pc({'32w','32w'})elseif not jt and l.r>=10 and ai(18)==1 then aj.push('sw2',{k=10})end
if l.rk>=2 and not jt then eq(({12,30,70})[l.rk-1]*R,'biz',l.oc)end
end
end
do
local GD,ID,a,ac,bj,cz,kn,mj,nt,oh,qf=Sim.coldEnv[2610]()
zOo[24]=function()local m=a.year();return(m>=1914 and 3 or 0)+(m>=1940 and 4 or 0)end
zOo[25]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
local bP=q.day//7
if c.big then
c.bq=c.bq or{}for B,t in ipairs(mj)do
local z=t[1]if c.big[z]then c.bq[z]=cz({c.id,'gov'},c.gov,qf(c,t)//1500,c,c.bq[z],bP)end
end
end
local ed=c.bw
if ed then
if c.gov>=ed[3]then
a.pay({c.id,'gov'},{c.id,'folk'},ed[3],'works')
ed[2]=ed[2]-1
if ed[2]<=0 then ID(c)end
end
end
if c.cap then
local k=kn(c)local n=ac(k)local o=n.c
local bx=bj.stateAcc(c)n.q=n.q or{}for B,t in ipairs(nt)do
local z=t[1]if n.d[z]and t[3]>0 then n.q[z]=cz(bx,c.state,oh(k)*t[3]*100//1500,c,n.q[z],bP)end
end
if o and c.state>=o[3]then
local _=q.towns[o[4]or c.id]or c
a.pay(bx,{_.id,'folk'},o[3],'works')o[2]=o[2]-1
if o[2]<=0 then GD(k,n)end
end
local as=bj.people(c)*3000+30000000
if c.state>as then a.pay(bx,'world',c.state-as,'reserve')end
end
end
end
end
do
local a,aK,b5,bx,hD,k9,y=Sim.coldEnv[2611]()
zOo[26]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
if c.rp then
for j,n in pairs(c.rp)do
local g,f=y.at(c,j)local bk=f and y.condOf(f)or 0
local o=hD(c)[n[3]]or hD(c)[2]local x=aK:get(o.k)local aB=n[4]==1 and'hero'or'gov'if not g or bk==0 or bk>=n[1]or y.stageOf(f)==1 or aB=='hero'and y.ownerOf(f)~=2 then c.rp[j]=nil
else
local aC=y.fix(c,j)*x[3]//100*(100-(n[5]or 0))//100//x[4]
if k9(c,aB)>=aC then
a.pay(bx(c,aB),{c.id,'folk'},aC,'repair')n[2]=n[2]+1
if n[2]==1 and not n[6]and b5.late(o)then n[2]=0;n[6]=1 end
if n[2]>=x[4]then
n[2]=0
local bC=bk+1
if bC>=n[1]then
c.rp[j]=nil
local st=b5.skimp(o)local ie=a.People.name(o)
if st then bC=bk;a.news({'35H','35H'},c.id,{ie,ie},g.name,bC)else a.news({'35I','35I'},c.id,g.name,bC)end
b5.done(o,n[6],st)end
local p=y.setCond(c.plots[j],bC)if y.stageOf(p)==2 and bC>=3 then p=p&~(3<<6)&~(255<<8)end
c.plots[j]=p
y.touch(c)end
end
end
end
if not next(c.rp)then c.rp=nil end
end
end
end
end
do
local J,W,a,bh,y=Sim.coldEnv[2612]()
zOo[27]=function()local q=a.st
if not(q and q.towns and a.Towns and a.Towns.outbreak)then return end
local m=a.year()for B,i in ipairs(q.towns)do
local n=q.tl and q.tl[i.id]
if n and n.sick and n.sick>=2 then
for B,e in ipairs(q.towns)do
local l1=q.tl and q.tl[e.id]if e~=i and not(l1 and(l1.sick or l1.sy==m))and y.pop(e)>=30 then
local v=J.dist(i.cells[1],e.cells[1])local i1=y.rail(i)and y.rail(e)if v*J.KM<=40 or i1 and v*J.KM<=120 then
local cC=a.Civic and a.Civic.scales and a.Civic.scales(e)local FB=cC and(cC.care or 4)+(cC.clean or 5)or 9
local a8=W(130-FB*6,15,130)//(1+v//(i1 and 8 or 4))if bh(q.seed,q.day,i.id*97+e.id,9802)%1000<a8 then a.Towns.outbreak(e,n.sk,i)end
end
end
end
end
end
end
end
do
local Cd,G,I,IJ,V,a,aj,bD,gL,sU=Sim.coldEnv[2618]()
zOo[28]=function(b)
local C=b.job
if C and C.town==b.town and G.isOpen(a.Hero.town(),C.plot)then return C.plot end
end
zOo[29]=function(g,b)local c=a.Hero.town()local dK=a.st.fam and a.st.fam.kids or{}if g=='mill'then
local j=sU(b)local z=j and G.at(c,j).id
if z=='plant'or z=='workshop'or z=='factory'then return true,nil,j end
elseif g=='family'or g=='kids'then
local b6=0
for B,e6 in ipairs(dK)do if not e6.away and a.Family.age(e6)>=5 then b6=b6+1 end end
return g=='kids'and b6>=2 or g=='family'and b6>0 and b.job~=nil
elseif g=='bank'then return b.bank>0
elseif g=='estate'then return a.st.fam and a.st.fam.gen>1
elseif g=='charge'then return sU(b)and(a.Self.is('record')or#(b.sec or{})>0 or a.Rep.get('workers')<0)elseif g=='graft'then return a.Self.is('mayor')or V.sk('law')>=10 or a.Self.trail('honest')>=2
elseif g=='lost'then return not b.noKin
elseif g=='firm'then
for j,f in ipairs(c.plots)do if G.ownerOf(f)==2 and G.isOpen(c,j)and G.at(c,j).jobs>0 then return true,nil,j end end
elseif g=='fever'then return b.ill or V.sk('med')>0 or a.st.day>=336
elseif g=='vet'then return a.Self.is('veteran')elseif g=='pupil'then return sU(b)and(b.skill>=20 or b.job.tier>=2)
elseif g=='vote'then return a.Self.is('mayor')or(b.fame and b.fame[b.town]or 0)>=12 or V.sk('speech')>=10
elseif g=='name'then return a.Self.is('notorious')or a.Rep.get('police')<0 or a.Self.trail('crook')>=2
elseif g=='enemy'then
for B,f in ipairs(b.pp)do if f.town==b.town and f.rs and f.rs.rs>=25 then return true,f end end
end
end
zOo[30]=function(i)local c=a.st.towns[i.town]if i.uid and not bD(i.uid)then return false end
if i.plot then
if not G.isOpen(c,i.plot)or G.at(c,i.plot).id~=i.kind then return false end
if i.firm then return G.ownerOf(c.plots[i.plot])==2 end
return sU(a.st.hero)==i.plot and i.town==a.st.hero.town
end
return true
end
zOo[31]=function()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or aj.waiting()>0 then return end
local i=b.arc
if not i then
if v<(b.nextArc or(b.day0 or 0)+84)then return end
local fd=a.hash(a.st.seed,v,311)%I.list.n
for bM=1,I.list.n do
local j=(fd+bM-1)%I.list.n+1
if not(b.chapters and b.chapters[j])then
local t=I.list:get(j)local nf,f,bw=IJ(t[1],b)
if nf then
i={id=j,stage=1,score=0,due=v,town=b.town,uid=f and a.Memory.id(f),plot=bw,kind=bw and G.at(a.Hero.town(),bw).id,firm=t[1]=='firm'}b.arc=i
break
end
end
end
if not i then b.nextArc=v+84;return end
end
if v<i.due then return end
if v>i.due+84 or not Cd(i)then
a.news({'3BC','3BC'},i.town,I.list:get(i.id)[5])gL(b,i,4);return
end
if i.town==b.town then aj.push('chapter',{id=i.id,stage=i.stage,score=i.score,uid=i.uid,route=i.route})end
end
end
do
local a,aZ,c2,rH,ui=Sim.coldEnv[2623]()
zOo[32]=function()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or not b.living or b.billed==v then return end
b.billed,b.skipped,b.spent,b.unpaidLiving=v,0,0,nil
for j in ipairs(rH)do
local k=b.living[j]or 0
if k>0 and ui(b,j)then
local N=c2(j,k)if b.cash-N<(b.plan and b.plan.floor or 0)then
b.skipped=b.skipped+1;b.unpaidLiving=true
else
a.pay('hero',{b.town,'biz'},N,'living')
b.spent=b.spent+N
if j==1 then b.stock=b.stock+2*k;aZ.fx({mood=2*k})elseif j==2 then b.dress=math.min(100,(b.dress or 0)+12*k)elseif j==3 then aZ.fx({clean=15*k});a.Mind.change(b,-4*k)elseif j==4 then aZ.fx({health=2*k})elseif j==5 then aZ.fx({mood=5*k});a.Mind.change(b,-9*k)
elseif j==6 then
for B,g in ipairs(a.st.fam.kids)do
if not g.away and v-g.b>=6*336 and v-g.b<18*336 then
g.lessons=(g.lessons or 0)+k
if g.lessons>=4 then g.lessons=g.lessons-4;g.lv=math.min(60,(g.lv or 5)+1)end
end
end
elseif j==7 then b.discount,b.passEnd=k,v+7
else aZ.fx({energy=10*k});a.Mind.change(b,-4*k,-5*k)end
end
end
end
end
end
do
local G,GF,I,M,a,aK,aX,ab,bs=Sim.coldEnv[2624]()
zOo[33]=function()local q,b=a.st,a.st.hero
for B,f in ipairs(b.pp)do
local A=I.last(f)if A and not A.u and q.day-A.d>=28 then
if A.k=='refuse'then
if f.rel>=50 then A.u='peace';f.rel=math.min(100,f.rel+5)elseif not A.cold then A.cold=true;f.rel=math.max(0,f.rel-8)end
elseif aK[A.k]and aK[A.k][3].gr and not b.job and not b.hasRec and not b.mayor and not b.jail and not b.army and f.work>0
and f.rel>=10 and G.isOpen(q.towns[f.town],f.work)then
b.hasRec,A.u=true,'ref'f.rel=math.min(100,f.rel+6)bs({'3EB',
'3EB'},0,ab.full(f),q.y0+A.d//336,G.pair(q.towns[f.town]))end
end
end
if q.day%28>=7 then return end
for B,f in ipairs(b.pp)do
local x=f.rs
for B,A in ipairs(f.mem or{})do
if not A.u and q.day-A.d>=56 and x then
local c=q.towns[f.town]if x.gr>=35 and x.gr>x.rs and f.age>=18 then
if not b.job and not b.hasRec and not b.mayor and not b.jail and not b.army and f.work>0 and G.isOpen(c,f.work)then
A.u='ref';b.hasRec=true
bs({'3EC','3EC'},0,ab.full(f),f.f and'а'or'',aX(A.k),G.at(c,f.work).name)
elseif GF(b)and A.w>=60 and c.folk>=50 then
A.u=true
local k=M(2000,(c.folk or 0)//50)if k>0 then a.pay({c.id,'folk'},'hero',k,'gift');bs({'3ED','3ED'},0,ab.full(f),a.money(k))end
elseif b.ill and f.town==b.town and f.work>0 and a.Rep.at(c,f.work)=='med'and a.Hero.medicate(b,5)then
A.u=true
bs({'3EE','3EE'},0,ab.full(f))end
elseif x.rs>=40 and x.rs>x.gr and A.w>=60 and(A.k=='betray'or A.k=='wronged'or A.k=='threat'or A.k=='refuse')then
A.u=true
a.Self.fame(f.town,-4)local u=a.Rep.at(c,f.work)if u then a.Rep.add(u,-6,true)end
bs({'3EF','3EF'},0,ab.full(f),G.pair(c))end
end
end
end
end
zOo[34]=function(f)local q=a.st
if not f.uid then q.personId=(q.personId or 0)+1;f.uid=q.personId end
return f.uid
end
zOo[43]=function(...)a.Press.note('life',...)end
end
do
local a,aj,ee,uY,vA=Sim.coldEnv[2629]()
zOo[35]=function()vA()local q,b=a.st,a.st.hero
if not b or b.dead then return end
if q.day%28>=7 then return end
local vS=b.sec or{}for j=#vS,1,-1 do
local l=vS[j]if not l.pub then
local f=ee(l.w)if l.w and not f then l.w=nil end
if f then
local x=a.Memory.feel(f)if(x.rs>=30 or x.tr<20)and x.fe<40 and a.rnd(6)==1 and aj.waiting()==0 then aj.push('secret',{i=j});break end
else
local a8=80
for B,p in ipairs(b.pp)do if p.town==l.t and p.rs and p.rs.rs>=40 then a8=40 end end
if a.rnd(a8)==1 then uY(l)elseif q.day-l.d>3360 then table.remove(vS,j)end
end
end
end
end
end
do
local a,ah,aj=Sim.coldEnv[2631]()
zOo[36]=function(BP)
local b,q=a.st.hero,a.st
if not q.fam or b.dead or b.army or b.jail or q.way or aj.waiting()>0 or(b.nextBills or 0)>q.day then return end
local an=a.px(450)if b.cash<an or b.cash>=2*an then return end
for B,f in ipairs(b.pp)do
if(f.kin==1 or f.kin==2)and(BP==f or not BP and f.sick)and f.town==b.town then
for j,g in ipairs(q.fam.kids)do
if not g.away and ah.age(g)>=7 and ah.age(g)<18 then
if aj.push('twoBills',{uid=a.Memory.id(f),child=j,cost=an})then
f.sick=true;b.nextBills=q.day+336;return true
end
return
end
end
end
end
end
end
do
local Ev,I,Ic,a,aZ,dE,gw=Sim.coldEnv[2634]()
zOo[37]=function(b)return b.home and b.home.town==b.town and a.Town.isOpen(aZ.town(),b.home.plot)end
zOo[38]=function(b,Z)local w=dE(b)local al,as=nil,0
for u,ch in ipairs(Ic)do
local a5=Z-(w.last[u]or(b.day0-ch))if a5>=ch then
local bG=math.min(300,a5*100//ch)+a.hash(a.st.seed,Z,u)%80
if u==3 and(b.stress or 0)>50 or u==5 and a.Self.trail('crook')>=3 or u==6 and b.mayor then bG=bG+60 end
if bG>as then
local z=Ev(u,b,w,Z)if z then al,as=z,bG end
end
end
end
return al
end
zOo[39]=function(z)local b,q=a.st.hero,a.st
if not z or z<1 or z>I.deck.n or b.dead or b.army or b.jail or q.way or a.Scene.waiting()>0 then return end
local qa=gw(z,b)
if not qa then return end
local w=dE(b)if#w.wait>=8 and I.deck:get(z)[5]then return end
local i={id=z,town=b.town}if type(qa)=='table'then i.uid=a.Memory.id(qa)elseif z>=141 and z<=160 then i.kid,i.born=qa,q.fam.kids[qa].b end
if not a.Scene.push('incident',i)then return end
if w.seen[z]then w.rep=q.day end
w.seen[z],w.last[I.category(z)]=q.day,q.day
return true
end
end
do
local E,a,aT,aj,y=Sim.coldEnv[2636]()
zOo[40]=function()local function sO(b)local q=a.st
b.tw=b.tw or{}local r=b.tw[b.town]if not r then r={0,q.day};b.tw[b.town]=r end
if r[1]>=48 and q.day-r[2]>=336 then b.tback=b.town end
r[1],r[2]=r[1]+1,q.day
if b.tback and b.tback~=b.town then b.tback=nil end
if b.tmm and b.mayor~=b.tmm then aT.note('mayor',b.tmm)end
b.tmm=b.mayor
local cG=b.traits
if cG and cG.recDay and b.tmc~=cG.recDay then b.tmc=cG.recDay;aT.note('crime',b.shame or b.town,nil,cG.recDay)end
if q.day%28<7 and a.Biz and a.Biz.of then
local c=E.town()for j=1,#c.plots do
if y.ownerOf(c.plots[j])==2 and a.Biz.of(c,j)and y.isOpen(c,j)then aT.note('biz',c.id,y.at(c,j).id);break end
end
end
end
local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or q.way then return end
sO(b)if q.day<(b.vn or b.day0+200)or aj.waiting()>0 then return end
if aT.come(b)then b.vt=not b.vt or nil;b.vn=q.day+(q.detail==1 and 200 or q.detail==3 and 90 or 130)+a.rnd(80)else b.vn=q.day+28 end
end
end
do
local a,cM,ti=Sim.coldEnv[2566]()
zOo[41]=function(b)local F={}for B,f in ipairs(ti)do
local z=f.id
local w=cM.get(b,z)local r=a.T(f.lv[w+1])if w>0 and f.aid and b.aid and b.aid[z]then r=r..' ('..a.T(f.aid[2])..')'end
F[#F+1]={a.T(f.n),r,w>0}end
return F
end
end
do
local G,X,a,d,dr,s=Sim.coldEnv[2619]()
zOo[42]=function(e,b,c)local q,ae,ik=a.st,b.home,a.st.story
local bc=ae and ae.town==c.id
local bk=bc and ae.own and G.condOf(c.plots[ae.plot])local f=a.Plan.get()if ik and not ik.off and not ik.ended and a.Story.def()then
local jh,b0=a.Story.aimText(),a.T(a.Story.def().t)if ik.id=='rebuild'and ik.ch==1 and not ik.pend then
local k=ae and ae.own and ae.town==ik.home and G.condOf(q.towns[ik.home].plots[ae.plot])or 0
b0=d(-13016)jh=a.F(d(-13017),ik.localSh or 0,k)end
if ik.id=='rebuild'and ik.ch==1 and not ik.pend then
e[#e+1]={'b',b0,s.link('fate'),jh}else
e[#e+1]={'b',jh and jh~=''and jh or b0,function()s.go(ik.pend and'story'or'fate')end}end
elseif f.target>0 then
e[#e+1]={'b',d(-13018),s.link('budget'),a.money(b.cash+b.bank)..' / '..a.money(f.target)}
else
e[#e+1]={'b',d(-13019),s.link('legacy'),d(-13020)}end
local dR={b.job and d(-932)or d(-5828),function()a.Work.resetTab();s.go('work')end}local ld=dr(bc and d(-13021)or d(-13022),'home')
local b8,hV=dR,ld
if b.ill or b.inj or b.health<40 then b8=dr(d(-4684),'clinic')elseif a.Law.case(a.W.natOf(c))then b8=dr(d(-13023),'law')elseif b.cash<20 and(not b.job or X.can(X.by.shift))then b8=dr(d(-13024),'gigs')
elseif not bc then b8,hV=ld,dR
elseif b.job and not X.can(X.by.shift)then b8={d(-13025),s.action('shift')[3]}elseif b.stock<3 then b8=dr(d(-13026),'cat','food')elseif b.clean<20 then b8=dr(d(-13027),'cat','rest')end
if bk and bk>0 and bk<10 then hV=dr(d(-13028),'repair',{t=c.id,i=ae.plot})end
e[#e+1]={'g',b8,hV}e[#e+1]={'g',dr(d(-13029),'overview'),dr(d(-13030),'shortcuts')}for B,z in ipairs(b.favs or{})do e[#e+1]=s.action(z)end
e[#e+1]={'bar',d(-457),b.health}e[#e+1]={'bar',d(-13031),b.energy}e[#e+1]={'bar',d(-13032),b.food}e[#e+1]={'bar',d(-13033),b.mood}e[#e+1]={'bar',d(-7197),b.clean}e[#e+1]={'t',a.F(d(-13034),b.stock//2,b.stock,a.money(b.bank))}
e[#e+1]={'g',dr(d(-5779),'week_plan'),dr(d(-7271),'budget')}local Ia=bc and not X.can(X.by.sleep_home)and{d(-11660),s.action('sleep_home')[3]}or dr(d(-13035),'home')local lW=dr(d(-13026),'cat','food')
if b8[1]==lW[1]then lW=dr(d(-457),'body')end
e[#e+1]={'g',lW,Ia}local FM=b8==ld or hV==ld
local qn=b8==dR or hV==dR
e[#e+1]={'g',FM and dr(d(-3953),'legacy')or dr(d(-13021),'home'),
qn and dr(d(-852),'compare')or dr(d(-932),'work')}end
end
Sim.ov=zOo error('',0)
