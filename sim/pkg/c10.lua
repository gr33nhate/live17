local zOo={}
do
local Cb,E,Fw,G3,Gt,Hi,K,N,S,T,_,a,aL,aS,ac,ag,aj,bv,bw,e7,fi,fm,fn,fy,gL,gx,h1,iM,kE,ll,oS,rv,xo,y,zD,zd=Sim.coldEnv[2598]()
zOo[1]=function(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]if b.mayor==c.id or not y.has(c,'office')or c.gov<ll(c)*2 or not Cb(c)then return end
local as=zD(c)[1]if not as then return end
local p=q.towns[as[1]]local B,aA=T.mayor(c)local i,e=_.pairs(aA)
local j=c.gov//3+a.rnd(N(1,c.gov//3))a.pay({c.id,'gov'},{p.id,'folk'},j,'theft')oS(c)local B,on=T.mayor(c)local h,m=_.pairs(on)o.fled={n=aA.n,s=aA.s,c=c.id,to=p.id,sum=j,day=q.day}bw({'1pB',
'1pB'},0,y.pair(c),i,e,a.money(j),y.pair(p),h,m)end
zOo[2]=function(o,b)local q=a.st
for z,p in pairs(o.hits)do p.left=p.left-1;if p.left<=0 then o.hits[z]=nil;y.touch(q.towns[z])end end
local p=o.hits[b.town]if p and not p.met and p.left>20 and p.day~=q.day then p.met=true;aj.push('come',{c=b.town})end
if o.plan or q.day<140 or a.rnd(64)>1 then return end
local z=a.rnd(7)==1 and b.town or a.rnd(#q.towns)local c=q.towns[z]if o.hits[z]or y.pop(c)<40 then return end
local g=a.rnd(aL.n)if not zd(c,aL:get(g)[6])then return end
o.plan={k=g,c=z,d=q.day+7+a.rnd(7)}
if z==b.town and a.rnd(3)>1 then aj.push('omen',{c=z})end
end
zOo[3]=function(o,b)local q=a.st
Gt(o)for B,t in ipairs(o.gw)do
if not t.e then
local c=q.towns[t.c]local bA=a.Towns.stateAcc and a.Towns.stateAcc(c)local a4=bv(c,100)//20
if bA and a.st.towns[bA[1]].state>=a4 then a.pay(bA,'world',a4,'works')
elseif c.gov>0 then a.pay({c.id,'gov'},'world',c.gov//20,'works')end
aS(t,(5+fn(c)*2)*(o.hits[t.c]and 3 or 10)//10)end
end
if q.day<o.next then return end
o.next=q.day+420+a.rnd(420)local cs=0
for B,t in ipairs(o.gw)do if not t.e then cs=cs+1 end end
if cs>=3 or#o.gw>=24 then return end
for B=1,6 do
local c=q.towns[a.rnd(5)<=2 and b.town or a.rnd(#q.towns)]local j,g=a.rnd(16),nil
for z in xo:gmatch('%S+')do j=j-1;if j==0 then g=z end end
if gx(c,g)then fi(c,g);return end
end
end
zOo[4]=function(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]local dZ=rv(c)<=2 and a.rnd(3)>1
local n,ft=ac(c.id),a.rnd(#c.plots)local f=c.plots[ft]local g=ag.list[f&63]local bV=a.rnd(4)if bV==1 then
if dZ and not n.mon and y.pop(c)>=300 and c.gov>bv(c,60)then
n.mon=a.rnd(8)a.pay({c.id,'gov'},'world',bv(c,60),'build')bw({'1pt','1pt'},c.id,y.pair(c),e7:get('mon')[n.mon])elseif not dZ and n.mon and a.rnd(4)==1 then
bw({'1pu','1pu'},c.id,y.pair(c),e7:get('mon')[n.mon])
n.mon=nil
end
elseif bV==2 and g and g.cap>0 and y.stageOf(f)==0 and y.ownerOf(f)==0 then
local bl,bM=y.condOf(f),y.fix(c,ft)if dZ and bl<=6 and c.folk>=bM*6 then
a.pay({c.id,'folk'},'world',bM*3,'repair')c.plots[ft]=y.setCond(f,bl+3);y.touch(c)
bw({'{1}: {2}','{1}: {2}'},c.id,y.pair(c),e7:get('alive')[1])elseif not dZ and bl>=4 then
c.plots[ft]=y.setCond(f,bl-2);y.touch(c)if y.numOf(f)==0 and not(b.home and b.home.town==c.id and b.home.plot==ft)then
y.close(c,ft,'empty')
bw({'{1}: {2}','{1}: {2}'},c.id,y.pair(c),e7:get('alive')[2])end
end
elseif bV==3 and dZ and c.id==b.town and y.pop(c)>=600 and aj.waiting()==0 then
local vA=y.find(c,'walk')local g=a.rnd(fn(c)>=3 and 2 or 1)if#vA>1 and a.fresh('gr'..g,8)and aj.push('green',{c=c.id,i=vA[#vA],k=g})then a.fresh('gr'..g,0,true)end
end
end
zOo[5]=function()local b=S()if b.dead then return end
local o=fm()local q=a.st
if o.of then G3(o,o.of,b)end
h1(o,b)for g=#o.trail,1,-1 do
local e=o.trail[g]e.w=e.w-1
if a.rnd(1200)<=e.r*10 then
table.remove(o.trail,g)local c=q.towns[e.c]oS(c)bw({'1pv','1pv'},0,y.pair(c))iM('bribe',e.c,e.s,{'1pw','1pw'})
elseif e.w<=0 then table.remove(o.trail,g)end
end
Fw(o,b)gL(o,b)fy(o,b)if a.rnd(50)==1 then Hi(o,b)end
local hm=o.hunt
if hm and hm[2]>0 and not b.jail then
local bq=K.natOf(E.town())if bq~=hm[1]then
if q.day>=hm[3]and aj.push('hunt',{c=b.town,s=hm[2]})then hm[3]=q.day+45 end
elseif not a.Law then
local j=kE()bw({'1px','1px'},0,a.money(j))end
end
end
end
do
local M,N,a,c5,jM=Sim.coldEnv[2600]()
zOo[6]=function(c,b)if not b or b.dead or b.jail or b.army or b.town~=c.id or b.cash<500 then return end
local cC=jM(c)local jb=cC and cC.safe or 5
local bb=jb>=8 and 2 or(9-jb)*(9-jb)*2
if b.traits and b.traits.wary then bb=bb//2 end
bb=bb*(a.Rules and a.Rules.pct(c,'crime')or 100)//100
if a.rnd(1000)>bb then return end
local P=c5:get('theft')
local g=b.home and b.home.town==c.id and a.rnd(3)or(a.rnd(2)==1 and 1 or 3)local O=M(b.cash,N(500,b.cash*(5+a.rnd(15))//100))a.pay('hero',{c.id,'folk'},O,'theft')a.news(P[g],c.id,a.money(O))if a.Body then a.Body.stop=a.F(a.T(P[g]),a.money(O));if a.Body.lived then a.Body.lived('robbed')end end
end
end
do
local E,JA,K,M,N,R,a,aS,ai,aj,b5,cU,cz,de,fA,hQ,iM,kF,kO,tP,tv,y=Sim.coldEnv[2601]()
zOo[7]=function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local A=de()local aa=q.day
local bq=K.natOf(E.town())if A.pen then
b5(fA(),A.pen,'pension')if not A.pen1 then A.pen1=true;aS('pension_first')end
end
if E.age()>=65 and not cz('blind')and ai(4000)==1 then
A.cat=true
a.news({'260','260'},0)kO.give('blind')end
local x=A.f
if x then
b5(fA(x.nat),y.wage(q.towns[x.town]or E.town(),tv[x.r]),'army')
if not x.war and b.town~=x.town and K.natOf(E.town())~=x.nat then
hQ()a.news({'261','261'},0)end
end
local r=tP(x and x.nat or bq)if r then
if x then
if not x.war and not x.call and aj.waiting()==0 then x.call=true;aS('army_call')end
elseif r.run then
if aa>=r.run then
r.run=nil
if bq~=r.side then
r.gone=true
a.news({'262','262'},0)
else iM('dodge');aS('patrol')end
end
elseif r.gone then
if bq==r.side and ai(3)==1 then r.gone=nil;iM('dodge');aS('patrol')end
elseif not r.called and b.sex~=2 and not b.jail and not b.mayor and E.age()>=18 and E.age()<=40 and aj.waiting()==0 and ai(8)==1 then
aj.push('draft',{})end
elseif A.w and not kF()then
r,A.w=A.w,nil
local Cl=r.tilt+a.hash(q.seed,r.at,r.d0,7)%41-20
local gK,hS=Cl>=0 and r.a or r.b,Cl>=0 and r.b or r.a
if r.b>0 then
local i,e=fA(hS),fA(gK)local O=N(0,q.towns[i[1]].gov)//20
if O>0 and i[1]~=e[1]then a.pay(i,e,O,'war')end
cU({'263','263'},K.NATIONS[(gK+q.seed)%#K.NATIONS+1])end
if x and x.war then x.over=true end
end
if A.rw>=3 and aa-A.rlast<=40 and not b.army and not b.jail and aj.waiting()==0 and ai(9)==1 then
local O=M((15+A.rw*4)*R,N(0,E.town().folk//4))if O>0 then aS('ring_fix',{c=O})end
end
local e=q.band
if e then JA(b,e)end
end
end
do
local N,a,e7,h7,y=Sim.coldEnv[2602]()
zOo[8]=function()local q=a.st
if not q or not q.towns then return end
local Z=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if c.rul then
local ap,dw=0,0
for z,aa in pairs(c.rul)do
local u=e7[h7[z]]if u then
ap=ap+u[10]local ej=(q.day-aa)//7
dw=dw+(ej<12 and u[8]or ej<52 and u[8]//2 or 0)end
end
local O=y.pop(c)*(ap<0 and-ap or ap)//100
if O>0 then
if ap>0 then a.pay({c.id,'gov'},{c.id,'folk'},math.min(O,N(0,c.gov)),'rules')
else a.pay({c.id,'biz'},{c.id,'gov'},math.min(O,N(0,c.biz)),'rules')end
end
if Z and Z.c==c.id and dw~=0 then Z.acc=(Z.acc or 0)+dw end
end
end
end
end
do
local E,HA,K,M,R,Y,_,a,aS,aa,ad,ag,ai,aj,ak,b3,bw,e8,eT,fy,g4,mv,nQ,q6,q_,rx=Sim.coldEnv[2605]()
zOo[9]=function()local c=E.town()for k=1,#c.plots do
local f=c.plots[k]if f>>16&3==2 and f&63>0 and ag.list[f&63].cap==0 then return k,ag.list[f&63]end
end
end
zOo[10]=function(L,i)i.key=L;return aj.push('tie'..#ak:get(L).o,i)end
zOo[11]=function(c,b)local u,f,v=c.e,g4('e'),aa()if c.eh and v>=c.eh[2]and not fy(u)then
local h=c.eh
local i={f=false,n=ai(12),s=h[3],age=26,c=b.town}
c.eh=nil
q6('e',i,{45,'blood',h[1]},2)i.m=b3(c.e)return aS(9,i)end
if not fy(u)then
if u and u.st~='dead'and u.st~='shot'and f and v>=(c.ea or 0)and ai(4)==1 then c.ea=v+700+ai(500);return aS(25,mv(u,f))end
local a6=E.age()if v<c.en or a6<18 or a6>=68 then return end
local ax={4,5,6}if b.job and(b.job.wn or 0)>=6 then ax[4],ax[5]=3,3 end
if e8()then ax[#ax+1]=7;ax[#ax+1]=7 end
for B,p in ipairs(b.pp)do if p.mate then ax[#ax+1]=8 end end
if aS(a.Self.choose(ax,'clash'),{f=ai(3)==1,n=ai(12),s=ai(16),age=Y(a6-4+ai(9),17,60),c=b.town})then c.en=v+260+ai(200)end
return
end
if not f then f=eT(u,15,'e',u.p);f.age=q_(u)end
if(u.away or 0)>v or(u.quiet or 0)>v then return end
local i=mv(u,f)local eA=a.st.civ and a.st.civ.camp
if eA and eA.c==b.town and u.p=='power'and u.voted~=eA.day then u.voted=eA.day;return aS(18,i)end
if u.news then u.news=nil;i.m=b3(u);return aS(9,i)end
if v<u.nx or K.natOf(a.st.towns[f.town])~=K.natOf(E.town())then return end
u.nx=v+280+ai(220)-u.h
local kg=a.st.fam
for k,eC in ipairs(kg and not u.kin and kg.kids or{})do
if a.Family.kidAge(eC)>=19 and not eC.away and ai(3)==1 then u.kin=1;i.m,i.k=(_.pairs({f=eC.f,n=eC.n,s=1})),k;return aS(24,i)end
end
if u.h<=18 then return aS(23,i)end
if u.r==4 and u.h>=60 and v-u.b>=4000 and not u.fin then u.fin=1;u.used={};return aS(26,i)end
if u.weak then u.weak=nil;i.v=nQ(8,12);i.m=i.v;return aS(22,i)end
local ax=HA(u,b)if not ax[1]then u.used={};u.nx=v+700+ai(400);return aS(u.h>=50 and 26 or 23,i)end
local g=a.Self.choose(ax,'en')u.used[g]=(u.used[g]or 0)+1
bw(u,ak:get(g).t)i.v=(g==13 or g==17)and nQ(3,8)or g==15 and nQ(5,20)or nil
i.m=i.v
return aS(g,i)end
zOo[12]=function(c,b)local x,f,v=c.f,g4('f'),aa()if c.fl then local i=c.fl;c.fl=nil;return aS(44,i)end
if x and not x.st and not f then rx()end
if not x or x.st=='dead'then
local a6=E.age()if v>=c.fn and a6>=17 and a6<(x and 45 or 62)and aS(({29,30,31})[ai(3)],{f=ai(2)==1,n=ai(12),s=ai(16),age=Y(a6-3+ai(5),16,70),c=b.town})then c.fn=v+200 end
return
end
if not f then return end
x.cl=f.rel
local i,L=mv(x,f),nil
if x.st then
if v>=c.fn and(x.far or 0)<3 then x.far,c.fn,i.v,i.m=(x.far or 0)+1,v+1500,20*R,20*R;return aS(40,i)end
return
end
if f.rel>=35 and v-(x.aid or-999)>420 then
if b.cash<8*R and not x.me then L=36;i.v=(10+10*x.r)*R;i.m=i.v
elseif b.health<35 and f.town==b.town then L=37 end
if L then x.aid=v;bw(x,ak:get(L).t);return aS(L,i)end
end
if x.me and v>=(x.md or 0)then x.md,i.v,i.m=v+200,x.me,x.me;return aS(39,i)end
if v<c.fn or f.town~=b.town then return end
x.told=(x.told or 0)+1
c.fn=v+200+ai(240)+M(x.told,18)*24
local ax={}if x.r<4 then ad(ax,x,32,3,2)end
for B,p in ipairs(b.pp)do if(p.mate or 0)>=2 and v-x.b>1400 then ad(ax,x,33,1,1)end end
for k,eC in ipairs(a.st.fam and a.st.fam.kids or{})do if a.Family.kidAge(eC)<12 then ad(ax,x,34,4,1);i.k=i.k or k end end
if fy(c.e)and c.e.h>=30 then ad(ax,x,38,3,1)end
if E.age()>=58 then ad(ax,x,41,4,2)end
L=ax[1]and ax[ai(#ax)]if L and aS(L,i)then x.used[L]=(x.used[L]or 0)+1;bw(x,ak:get(L).t)end
end
end
do
local E,Eg,Fb,Fn,G,M,N,R,a,a4,aS,ag,aj,ak,bw,d,dA,nM,of,p_,tK,uB=Sim.coldEnv[2606]()
zOo[13]=function(H,b)local q=a.st
local aa,m,x=q.day,a.year(),H.heads[#H.heads]if b.jail and H.will then H.will.bad=true end
if b.jail or b.army or aj.waiting()>0 then return end
local i,r,z=x and{n=x.n,f=x.f},H.will,nil
if not x then
elseif H.due and aa>=H.due then
local j=b.cash//R*3
local l=j>=100000 and 10000 or j>=10000 and 1000 or 100
i.v=N(2000,M(1000000,(j+l//2)//l*l))*R
if aS('dy_will',i)then H.due=nil end
return
elseif H.r2 and aa>=H.r2 then if aS('dy_relic',i)then H.r2=nil end return
elseif r and(r.k=='rich'and b.cash+b.bank>=r.n or r.k=='fame'and(b.fame and b.fame[b.town]or 0)>=r.n or r.k=='pure'and not r.bad and m>=r.by)then
if aS('dy_done',i)then H.will=nil;bw({'2ST','2ST'})end
return
elseif r and(r.bad or m>r.by)then if aS('dy_fail',i)then H.will=nil end return end
if aa-b.day0<150 or a.hash(q.seed,aa,93)%6>0 then return end
local F={}
if x and aa-(H.fd or-999)>500 then
for g in('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+')do if not H.used[g]then F[#F+1]=g end end
end
if F[1]then
z=F[a.rnd(#F)]i.v=a4({0,30,12,2500})if z=='dy_cousin'or z=='dy_rumble'then
local n=a.rnd(384)
i.f,i.n=n%2==0,p_({sex=n%2+1,n=n%12+1,s=n//12%16+1})end
if aS(z,i)then H.fd,H.used[z]=aa,1 end
return
end
if aa-(H.wd or-999)<=420 then return end
for k,u in ipairs(H.tr or{})do
if(H.used['t'..k]or 0)<2 then
for g in(m<u.b and'wo_seer'or m<u.d and''or Eg[u.k]..(m-u.d<55 and m-u.d>=3 and'wo_old 'or'')..'wo_ghost'):gmatch('%S+')do
if not H.used[g]and(g~='wo_work'or u.w)then F[#F+1]=g;F[#F+1]=k end
end
end
end
if not F[1]then return end
local n=a.rnd(#F//2)*2
z,n=F[n-1],F[n]local u=H.tr[n]if aS(z,{n=u.n,f=u.f,v=z=='wo_chest'and(90+a.rnd(200))*R or a4({0,20,6,300}),w=z=='wo_work'and u.w or nil,sr=z=='wo_seer'or nil})then
H.wd,H.used[z],H.used['t'..n]=aa,1,(H.used['t'..n]or 0)+1
bw({'2SU','2SU'},u.n)end
end
zOo[14]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H=dA()local A=H.m
A.top,A.fame,A.cell,A.mayor=N(A.top or 0,b.cash+b.bank),N(A.fame or 0,uB(b)),(A.cell or 0)+(b.jail and 1 or 0),A.mayor or b.mayor and true
H.dirty=H.dirty or b.jail and true
local n=H.dk and not H.ds and Fn(H,b)if n or n==false and not H.ds then
local v,l=ak:get(22)[H.dk],ag().stars
H.ds=n and 2 or 1
if n then
l[v[1]]=(l[v[1]]or 0)+1
of()a.Self.fame(b.town,8)bw({'2SV','2SV'},v[2])
end
a.note(n and d(-10016)..G(v[2])..d(-10017)or d(-10018)..'. '..G(v[2])..d(-10019))
end
for B,z in ipairs(H.al)do
local i=not H.ad[z]and nM(z)if i and tK(i,H,b)>=100 then
H.ad[z]=a.year()bw({'2Sa','2Sa'},i[2],E.STATS[i[4]][1])
end
end
Fb(H,b)end
end
do
local E,M,N,a,a4,aI,aS,ai,aj,ak,bE,bw,dA,h2=Sim.coldEnv[2607]()
zOo[15]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H,bD=dA(),q.day
local v,D,h=H.d,H.o,H.z
if(D.left or 0)>0 then D.left=D.left-1;a.pay('world','hero',D.inc,'royalty')end
if b.jail or b.army or q.way then return end
if v and(v.st or 0)>1 then E.fx({mood=v.st==3 and 3 or 1})end
if v and v.st then v=nil end
local dm=aj.waiting()==0
if not v then
if dm and not H.d and not H.ask and E.age()>=17 and bD-b.day0>=60 then H.ask=true;aS(40,{})end
else
local r=ak:get(v.k)if v.auto and b.energy>=40 then aI(4,1,true)end
if r.last and E.age()>r.last then v.q,v.ch=N(0,v.q-40),4;aI(13)elseif bD-v.since>1680+(v.ch==1 and 336 or 0)then if dm then aS(41,{m=r.t})end
else aI(5)end
end
if D.k and not D.fin then
local r=ak:get(42+D.k)
if D.auto and not D.turn and bD-(D.did or-99)>=7 and b.energy>=45 then E.fx({energy=-10});aI(16,4+h2(r)//40,ai(3)==1 and 1 or 0)end
if D.turn and bD>=D.turn and aj.waiting()==0 then
local i,f={m=r.t,v=D.st==4 and a4(50,250,20000)or a4(5,15,1500)},bE(ai(2)==1)
if D.st==3 then i.f,i.n,i.s,i.age=f.f,f.n,f.s,f.age end
if aS(48+D.st,i)then
if D.st<5 then D.st,D.pr,D.turn=D.st+1,0,nil else D.turn=bD+200 end
end
end
end
if h.none or h.fin or aj.waiting()>0 then return end
if not h.k then
if bD>=(h.w or 0)then
local g,Ag=ai(4),false
for B,p in ipairs(b.pp)do if p.kin==1 then Ag=true end end
if g==1 and not Ag or g==4 and not b.noKin then g=b.noKin and 4 or 1+ai(2)end
h.k,h.n,h.q,h.p,h.nx=g,0,0,bE(g==1 or g==3 and b.sex==2,(g==1 or g==4)and 20 or 0),bD+250+ai(300)bw(11,ak:get(53+g).t)end
return
end
if h.n==4 then h.n=3 end
if bD>=h.nx then
local w,f=h.k==4 and(h.n>=3 and 900+ai(12)*100 or 10+ai(20))*40 or nil,h.p
if aS(55+h.k*4+M(h.n,3),{f=f.f,n=f.n,s=f.s,age=f.age,v=w,m=w})then h.n,h.nx=h.n+1,bD+420+ai(500)end
end
end
end
do
local BW,E,N,R,_,a,a4,aS,ai,aj,d3,dA,hM,lL,ux=Sim.coldEnv[2608]()
zOo[16]=function(pV)local n=ai(100000);return{n=n%12+1,s=n//12%16+1,f=not pV and n//192%2==1}end
zOo[17]=function(g,i)local m=g=='ax_old'and 2 or(g:find('^[ar][xn]_')or g=='tl_tax'or g=='tl_warn'or g=='tl_sick')and 5
if m and not a.fresh(g,m)then return false end
i.k=BW(g)if not aj.push('echo',i)then return false end
if m then a.fresh(g,0,true)end
dA().last=a.st.day
return true
end
zOo[18]=function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 then return end
local H,aa,m,a6=dA(),q.day,a.year(),E.age()local d2=aa-H.last
local u=hM()if u[9]~=0 and ai(2)==1 then E.fx({mood=u[9]})end
local J=H.lend
if J and aa>=J.d then
local o=ux(J.e)or u
local CW=ai(100)<=o[7]local w=CW and J.v*o[8]//10 or J.v
if aS(CW and'er_pay'or'er_lost',{v=w,m=a.money(w),e=J.e})then H.lend=nil end
return
end
if H.e~=u.i then
if H.e or m<=u[2]+2 or aa-b.day0>=370 or ai(6)==1 then
if d2>=7 and aS('er_'..u[1],{})then
H.e,H.ed=u.i,aa
local c=d3('er_'..u[1]).t
a.Press.note('event',{'2y5','2y5'},0,{c[1],c[2]})end
return
end
elseif not H.done[u[1]]and not J and aa-(H.ed or 0)>220 and d2>=28 and ai(30)==1 then
local j=a4({12,15,8000})
if aS('ea_'..u[1],{v=j,m=a.money(j)})then H.done[u[1]]=1 end
return
end
local hK=q.civ
local eA=hK and hK.camp
if eA and H.vt~=eA.day and b.town==eA.c then
H.vt=eA.day
local ax={}if hK.of and hK.of.took>0 then ax[1]='ec_ledger'end
if b.traits and b.traits.record or q.law and q.law.terms>0 then ax[#ax+1]='ec_theft'end
if ax[1]and aS(ax[ai(#ax)],lL())then return end
end
for k,h in ipairs(H.due)do
if aa>=h.d then
if h.j and not b.job then h.d=aa+168;h.w=(h.w or 0)+1;if h.w>12 then table.remove(H.due,k)end;return end
local i,zk={n=h.n,s=h.s,f=h.f,m=h.y},h.k:find('^fk')if zk then i.v=a4({5,60,4000});i.m=a.money(i.v)end
if aS(h.k,i)then
table.remove(H.due,k);H.sown[h.k]=1
local c=d3(h.k).t
if not zk then a.Press.note('life',{'2y6','2y6'},0,{c[1],c[2]},h.y)end
end
return
end
end
if H.doc and aa>=(H.dd or 0)then
H.dd=aa+336
if b.health<85 or b.ill then
b.ill=nil;E.fx({health=20})a.news({'2y7','2y7'},0,_.pairs({n=H.doc[1],s=H.doc[2],f=H.doc[3]}))end
end
if aa>=H.nx then
H.nx=aa+240+ai(280)
local ax={}for g,eD,fe in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not H.sown[g]and(g~='sd_share'or m>=1912)and a6>=tonumber(eD)and a6<=tonumber(fe)then ax[#ax+1]=g end end
local g=ax[1]and ax[ai(#ax)]if g and aS(g,lL())then H.sown[g]=1;return end
end
if d2<24 then return end
local r=H.w
if not r and not H.wrote and a6>=16 and a6<=34 and aa-b.day0>=56 and ai(8)==1 then
if aS('le_write',{})then H.wrote=1 end
return
end
if r and m>=r.y then
local W,g=false,r.k
if g=='rich'then W=b.cash+b.bank>=3000*R or b.home and b.home.own and b.cash>=800*R
elseif g=='love'then
local x=q.ties and q.ties.f
W=q.fam and#q.fam.kids>0 or x and not x.st and(x.cl or 0)>=40
for B,f in ipairs(b.pp)do W=W or f.mate end
elseif g=='road'then local j=0;for B in pairs(b.seen or{})do j=j+1 end;W=j>=8
else W=not(b.traits and b.traits.record or a.Body.has('hard')or q.law and q.law.terms>0)end
if aS(W and'le_yes'or'le_no',{q=g})then H.w,H.w0=nil,r end
return
end
local j,J=0,{}for B in pairs(H.did)do j=j+1 end
if j<3 and a6>=19 and a6<=62 and aa-(H.fd or-9999)>=2030 and aa-b.day0>=370 and ai(20)==1 then
for g in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not H.did[g]and(b.cash>=60*R or g~='fk_fire'and g~='fk_card')then J[#J+1]=g end end
local g=a.Self.choose(J)local i=lL()i.v=g=='fk_fire'and N(40*R,b.cash//10*7)or g=='fk_card'and N(30*R,b.cash//10*6)or a4(g=='fk_sign'and{60,200,15000}or{15,80,3000})i.m=a.money(i.v)if aS(g,i)then H.did[g],H.fd=m,aa end
end
end
zOo[19]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
if b.pens then a.pay('world','hero',b.pens,'pension')end
local C,H=b.job,dA()if not C or b.jail or b.army or q.way or C.town~=b.town or b.mayor or(C.wks or 0)<10 or q.day-(H.ax or 0)<150 or aj.waiting()>0 then return end
local n,a6=ai(1000),E.age()local r=a.Town.at(q.towns[C.town],C.plot)local aK,As=r and not r.pub,r and r.cat=='prod'local g=a6>=63 and not b.pens and n<=60 and'ax_old'or n<=6 and aK and'ax_rum'or n<=11 and aK and C.tier>=2 and'ax_son'or n<=16 and As and a.year()>=1880 and C.tier<=2 and'ax_mach'or n<=24 and b.skill>=40 and aK and'ax_poach'or n<=34 and As and b.skill<12*C.tier and'ax_weak'or n<=40 and'ax_cut'
if g and aS(g,{})then H.ax=q.day end
end
end
do
local E,S,a,a8,aj,bN,kP,qX=Sim.coldEnv[2609]()
zOo[20]=function()local b,aa=S(),a.st.day
if aa<(b.agn or 0)then return end
local a6=E.age()
local t=a6>=65 and 2 or a6>=50 and 1 or 0
local bx,ax=b.ag or{},{}b.agn=aa+150+a.rnd(200)for k=t*kP+1,t*kP+kP do if not bx[k]then ax[#ax+1]=k end end
local k=ax[1]and ax[a.rnd(#ax)]if k and a.Echo.push('ag_'..k,{m=a6})then b.ag=bx;bx[k]=1 end
end
zOo[21]=function()
local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or q.way or aj.waiting()>0 or E.age()<qX[1]then return end
if not bN.later()and not(q.story and q.story.pend and not q.story.off)then a8()end
end
end
do
local E,M,N,R,a,aB,ai,aj,b5,ew,hE,iW,l_,pp=Sim.coldEnv[2610]()
zOo[22]=function(j,Q,z)j=M(j,N(0,a.st.hero.cash))if j<=0 then return 0 end
aB('hero',{z or E.town().id,Q or'folk'},j,'crime')return j
end
zOo[23]=function()local l,b,v=a.st.sw,a.st.hero,a.st.day
if not l or b.dead then return end
local c,jz,O,j,cP=E.town(),b.jail,0,#l.g,0
for g,w in pairs(l.ht)do w=w-(g==a.W.natOf(c)and 3 or 8);l.ht[g]=w>0 and w or nil end
for z,w in pairs(l.tf)do
O=O+ew(iW(z,w),'biz',z)if jz or j==0 or b.town~=z then w=w-(j>0 and v%14<7 and 0 or 1)elseif w>=100 then w=101 end
l.tf[z]=w>0 and M(100,w)or nil
end
if not jz then for B,A in ipairs(l.g)do cP=cP+(3+A.s//8)*R end end
j=b5(cP)l.inc=O-cP
for g=#l.g,1,-1 do
local A=l.g[g]A.l=M(100,A.l+(l.inc>0 and 1 or-2)-(jz and 1 or 0)-(j<cP and 20 or 0))if A.l<=15 then
table.remove(l.g,g)
local Bj=ai(3)==1
if Bj then a.Law.open(A.c or c.id,'tip',60*R,0,5)end
pp(Bj and{'32u','32u'}or{'32v','32v'},hE:get(3)[A.n])
end
end
if not jz and l_()>=55 and ai(100)<=l_()-45 then
a.Law.crime('banditry',c.id,0,true);l_(-30)pp({'32w','32w'})elseif not jz and l.r>=10 and ai(18)==1 then aj.push('sw2',{k=10})end
if l.rk>=2 and not jz then ew(({12,30,70})[l.rk-1]*R,'biz',l.oc)end
end
end
do
local Hd,Je,a,ac,bk,cA,kw,mr,nD,ou,qw=Sim.coldEnv[2611]()
zOo[24]=function()local m=a.year();return(m>=1914 and 3 or 0)+(m>=1940 and 4 or 0)end
zOo[25]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
local bR=q.day//7
if c.big then
c.bq=c.bq or{}for B,u in ipairs(mr)do
local z=u[1]if c.big[z]then c.bq[z]=cA({c.id,'gov'},c.gov,qw(c,u)//1500,c,c.bq[z],bR)end
end
end
local el=c.bw
if el then
if c.gov>=el[3]then
a.pay({c.id,'gov'},{c.id,'folk'},el[3],'works')
el[2]=el[2]-1
if el[2]<=0 then Je(c)end
end
end
if c.cap then
local j=kw(c)local n=ac(j)local o=n.c
local bA=bk.stateAcc(c)n.q=n.q or{}for B,u in ipairs(nD)do
local z=u[1]if n.d[z]and u[3]>0 then n.q[z]=cA(bA,c.state,ou(j)*u[3]*100//1500,c,n.q[z],bR)end
end
if o and c.state>=o[3]then
local V=q.towns[o[4]or c.id]or c
a.pay(bA,{V.id,'folk'},o[3],'works')o[2]=o[2]-1
if o[2]<=0 then Hd(j,n)end
end
local al=bk.people(c)*3000+30000000
if c.state>al then a.pay(bA,'world',c.state-al,'reserve')end
end
end
end
end
do
local a,aL,b9,bA,hI,lj,y=Sim.coldEnv[2612]()
zOo[26]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
if c.rp then
for k,n in pairs(c.rp)do
local g,f=y.at(c,k)local bl=f and y.condOf(f)or 0
local o=hI(c)[n[3]]or hI(c)[2]local x=aL:get(o.k)local aA=n[4]==1 and'hero'or'gov'if not g or bl==0 or bl>=n[1]or y.stageOf(f)==1 or aA=='hero'and y.ownerOf(f)~=2 then c.rp[k]=nil
else
local aB=y.fix(c,k)*x[3]//100*(100-(n[5]or 0))//100//x[4]
if lj(c,aA)>=aB then
a.pay(bA(c,aA),{c.id,'folk'},aB,'repair')n[2]=n[2]+1
if n[2]==1 and not n[6]and b9.late(o)then n[2]=0;n[6]=1 end
if n[2]>=x[4]then
n[2]=0
local bD=bl+1
if bD>=n[1]then
c.rp[k]=nil
local sH=b9.skimp(o)local il=a.People.name(o)
if sH then bD=bl;a.news({'35H','35H'},c.id,{il,il},g.name,bD)else a.news({'35I','35I'},c.id,g.name,bD)end
b9.done(o,n[6],sH)end
local p=y.setCond(c.plots[k],bD)if y.stageOf(p)==2 and bD>=3 then p=p&~(3<<6)&~(255<<8)end
c.plots[k]=p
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
local K,Y,a,bj,y=Sim.coldEnv[2613]()
zOo[27]=function()local q=a.st
if not(q and q.towns and a.Towns and a.Towns.outbreak)then return end
local m=a.year()for B,i in ipairs(q.towns)do
local n=q.tl and q.tl[i.id]
if n and n.sick and n.sick>=2 then
for B,e in ipairs(q.towns)do
local l9=q.tl and q.tl[e.id]if e~=i and not(l9 and(l9.sick or l9.sy==m))and y.pop(e)>=30 then
local v=K.dist(i.cells[1],e.cells[1])local i6=y.rail(i)and y.rail(e)if v*K.KM<=40 or i6 and v*K.KM<=120 then
local cC=a.Civic and a.Civic.scales and a.Civic.scales(e)local Ga=cC and(cC.care or 4)+(cC.clean or 5)or 9
local bb=Y(130-Ga*6,15,130)//(1+v//(i6 and 8 or 4))if bj(q.seed,q.day,i.id*97+e.id,9802)%1000<bb then a.Towns.outbreak(e,n.sk,i)end
end
end
end
end
end
end
end
do
local CH,G,I,Jk,T,a,aj,bE,gQ,s6=Sim.coldEnv[2619]()
zOo[28]=function(b)
local C=b.job
if C and C.town==b.town and G.isOpen(a.Hero.town(),C.plot)then return C.plot end
end
zOo[29]=function(g,b)local c=a.Hero.town()local dO=a.st.fam and a.st.fam.kids or{}if g=='mill'then
local k=s6(b)local z=k and G.at(c,k).id
if z=='plant'or z=='workshop'or z=='factory'then return true,nil,k end
elseif g=='family'or g=='kids'then
local bW=0
for B,fb in ipairs(dO)do if not fb.away and a.Family.age(fb)>=5 then bW=bW+1 end end
return g=='kids'and bW>=2 or g=='family'and bW>0 and b.job~=nil
elseif g=='bank'then return b.bank>0
elseif g=='estate'then return a.st.fam and a.st.fam.gen>1
elseif g=='charge'then return s6(b)and(a.Self.is('record')or#(b.sec or{})>0 or a.Rep.get('workers')<0)elseif g=='graft'then return a.Self.is('mayor')or T.sk('law')>=10 or a.Self.trail('honest')>=2
elseif g=='lost'then return not b.noKin
elseif g=='firm'then
for k,f in ipairs(c.plots)do if G.ownerOf(f)==2 and G.isOpen(c,k)and G.at(c,k).jobs>0 then return true,nil,k end end
elseif g=='fever'then return b.ill or T.sk('med')>0 or a.st.day>=336
elseif g=='vet'then return a.Self.is('veteran')elseif g=='pupil'then return s6(b)and(b.skill>=20 or b.job.tier>=2)
elseif g=='vote'then return a.Self.is('mayor')or(b.fame and b.fame[b.town]or 0)>=12 or T.sk('speech')>=10
elseif g=='name'then return a.Self.is('notorious')or a.Rep.get('police')<0 or a.Self.trail('crook')>=2
elseif g=='enemy'then
for B,f in ipairs(b.pp)do if f.town==b.town and f.rs and f.rs.rs>=25 then return true,f end end
end
end
zOo[30]=function(i)local c=a.st.towns[i.town]if i.uid and not bE(i.uid)then return false end
if i.plot then
if not G.isOpen(c,i.plot)or G.at(c,i.plot).id~=i.kind then return false end
if i.firm then return G.ownerOf(c.plots[i.plot])==2 end
return s6(a.st.hero)==i.plot and i.town==a.st.hero.town
end
return true
end
zOo[31]=function()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or aj.waiting()>0 then return end
local i=b.arc
if not i then
if v<(b.nextArc or(b.day0 or 0)+84)then return end
local fi=a.hash(a.st.seed,v,311)%I.list.n
for bM=1,I.list.n do
local k=(fi+bM-1)%I.list.n+1
if not(b.chapters and b.chapters[k])then
local u=I.list:get(k)local np,f,bt=Jk(u[1],b)
if np then
i={id=k,stage=1,score=0,due=v,town=b.town,uid=f and a.Memory.id(f),plot=bt,kind=bt and G.at(a.Hero.town(),bt).id,firm=u[1]=='firm'}b.arc=i
break
end
end
end
if not i then b.nextArc=v+84;return end
end
if v<i.due then return end
if v>i.due+84 or not CH(i)then
a.news({'3BC','3BC'},i.town,I.list:get(i.id)[5])gQ(b,i,4);return
end
if i.town==b.town then aj.push('chapter',{id=i.id,stage=i.stage,score=i.score,uid=i.uid,route=i.route})end
end
end
do
local a,aX,c4,rU,ut=Sim.coldEnv[2624]()
zOo[32]=function()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or not b.living or b.billed==v then return end
b.billed,b.skipped,b.spent,b.unpaidLiving=v,0,0,nil
for k in ipairs(rU)do
local j=b.living[k]or 0
if j>0 and ut(b,k)then
local O=c4(k,j)if b.cash-O<(b.plan and b.plan.floor or 0)then
b.skipped=b.skipped+1;b.unpaidLiving=true
else
a.pay('hero',{b.town,'biz'},O,'living')
b.spent=b.spent+O
if k==1 then b.stock=b.stock+2*j;aX.fx({mood=2*j})elseif k==2 then b.dress=math.min(100,(b.dress or 0)+12*j)elseif k==3 then aX.fx({clean=15*j});a.Mind.change(b,-4*j)elseif k==4 then aX.fx({health=2*j})elseif k==5 then aX.fx({mood=5*j});a.Mind.change(b,-9*j)
elseif k==6 then
for B,g in ipairs(a.st.fam.kids)do
if not g.away and v-g.b>=6*336 and v-g.b<18*336 then
g.lessons=(g.lessons or 0)+j
if g.lessons>=4 then g.lessons=g.lessons-4;g.lv=math.min(60,(g.lv or 5)+1)end
end
end
elseif k==7 then b.discount,b.passEnd=j,v+7
else aX.fx({energy=10*j});a.Mind.change(b,-4*j,-5*j)end
end
end
end
end
end
do
local G,Hf,I,M,_,a,aL,aY,bw=Sim.coldEnv[2625]()
zOo[33]=function()local q,b=a.st,a.st.hero
for B,f in ipairs(b.pp)do
local A=I.last(f)if A and not A.u and q.day-A.d>=28 then
if A.k=='refuse'then
if f.rel>=50 then A.u='peace';f.rel=math.min(100,f.rel+5)elseif not A.cold then A.cold=true;f.rel=math.max(0,f.rel-8)end
elseif aL[A.k]and aL[A.k][3].gr and not b.job and not b.hasRec and not b.mayor and not b.jail and not b.army and f.work>0
and f.rel>=10 and G.isOpen(q.towns[f.town],f.work)then
b.hasRec,A.u=true,'ref'f.rel=math.min(100,f.rel+6)bw({'3EB',
'3EB'},0,_.full(f),q.y0+A.d//336,G.pair(q.towns[f.town]))end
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
bw({'3EC','3EC'},0,_.full(f),f.f and'а'or'',aY(A.k),G.at(c,f.work).name)
elseif Hf(b)and A.w>=60 and c.folk>=50 then
A.u=true
local j=M(2000,(c.folk or 0)//50)if j>0 then a.pay({c.id,'folk'},'hero',j,'gift');bw({'3ED','3ED'},0,_.full(f),a.money(j))end
elseif b.ill and f.town==b.town and f.work>0 and a.Rep.at(c,f.work)=='med'and a.Hero.medicate(b,5)then
A.u=true
bw({'3EE','3EE'},0,_.full(f))end
elseif x.rs>=40 and x.rs>x.gr and A.w>=60 and(A.k=='betray'or A.k=='wronged'or A.k=='threat'or A.k=='refuse')then
A.u=true
a.Self.fame(f.town,-4)local t=a.Rep.at(c,f.work)if t then a.Rep.add(t,-6,true)end
bw({'3EF','3EF'},0,_.full(f),G.pair(c))end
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
local a,aj,em,u6,vJ=Sim.coldEnv[2630]()
zOo[35]=function()vJ()local q,b=a.st,a.st.hero
if not b or b.dead then return end
if q.day%28>=7 then return end
local v0=b.sec or{}for k=#v0,1,-1 do
local l=v0[k]if not l.pub then
local f=em(l.w)if l.w and not f then l.w=nil end
if f then
local x=a.Memory.feel(f)if(x.rs>=30 or x.tr<20)and x.fe<40 and a.rnd(6)==1 and aj.waiting()==0 then aj.push('secret',{i=k});break end
else
local bb=80
for B,p in ipairs(b.pp)do if p.town==l.t and p.rs and p.rs.rs>=40 then bb=40 end end
if a.rnd(bb)==1 then u6(l)elseif q.day-l.d>3360 then table.remove(v0,k)end
end
end
end
end
end
do
local a,ah,aj=Sim.coldEnv[2632]()
zOo[36]=function(Ch)
local b,q=a.st.hero,a.st
if not q.fam or b.dead or b.army or b.jail or q.way or aj.waiting()>0 or(b.nextBills or 0)>q.day then return end
local ap=a.px(450)if b.cash<ap or b.cash>=2*ap then return end
for B,f in ipairs(b.pp)do
if(f.kin==1 or f.kin==2)and(Ch==f or not Ch and f.sick)and f.town==b.town then
for k,g in ipairs(q.fam.kids)do
if not g.away and ah.age(g)>=7 and ah.age(g)<18 then
if aj.push('twoBills',{uid=a.Memory.id(f),child=k,cost=ap})then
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
local E2,I,IN,a,aX,dI,gx=Sim.coldEnv[2635]()
zOo[37]=function(b)return b.home and b.home.town==b.town and a.Town.isOpen(aX.town(),b.home.plot)end
zOo[38]=function(b,aa)local w=dI(b)local an,al=nil,0
for t,cj in ipairs(IN)do
local a6=aa-(w.last[t]or(b.day0-cj))if a6>=cj then
local bI=math.min(300,a6*100//cj)+a.hash(a.st.seed,aa,t)%80
if t==3 and(b.stress or 0)>50 or t==5 and a.Self.trail('crook')>=3 or t==6 and b.mayor then bI=bI+60 end
if bI>al then
local z=E2(t,b,w,aa)if z then an,al=z,bI end
end
end
end
return an
end
zOo[39]=function(z)local b,q=a.st.hero,a.st
if not z or z<1 or z>I.deck.n or b.dead or b.army or b.jail or q.way or a.Scene.waiting()>0 then return end
local qr=gx(z,b)
if not qr then return end
local w=dI(b)if#w.wait>=8 and I.deck:get(z)[5]then return end
local i={id=z,town=b.town}if type(qr)=='table'then i.uid=a.Memory.id(qr)elseif z>=141 and z<=160 then i.kid,i.born=qr,q.fam.kids[qr].b end
if not a.Scene.push('incident',i)then return end
if w.seen[z]then w.rep=q.day end
w.seen[z],w.last[I.category(z)]=q.day,q.day
return true
end
end
do
local E,a,aU,aj,y=Sim.coldEnv[2637]()
zOo[40]=function()local function s0(b)local q=a.st
b.tw=b.tw or{}local r=b.tw[b.town]if not r then r={0,q.day};b.tw[b.town]=r end
if r[1]>=48 and q.day-r[2]>=336 then b.tback=b.town end
r[1],r[2]=r[1]+1,q.day
if b.tback and b.tback~=b.town then b.tback=nil end
if b.tmm and b.mayor~=b.tmm then aU.note('mayor',b.tmm)end
b.tmm=b.mayor
local cH=b.traits
if cH and cH.recDay and b.tmc~=cH.recDay then b.tmc=cH.recDay;aU.note('crime',b.shame or b.town,nil,cH.recDay)end
if q.day%28<7 and a.Biz and a.Biz.of then
local c=E.town()for k=1,#c.plots do
if y.ownerOf(c.plots[k])==2 and a.Biz.of(c,k)and y.isOpen(c,k)then aU.note('biz',c.id,y.at(c,k).id);break end
end
end
end
local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or q.way then return end
s0(b)if q.day<(b.vn or b.day0+200)or aj.waiting()>0 then return end
if aU.come(b)then b.vt=not b.vt or nil;b.vn=q.day+(q.detail==1 and 200 or q.detail==3 and 90 or 130)+a.rnd(80)else b.vn=q.day+28 end
end
end
do
local a,cN,tu=Sim.coldEnv[2567]()
zOo[41]=function(b)local F={}for B,f in ipairs(tu)do
local z=f.id
local w=cN.get(b,z)local r=a.T(f.lv[w+1])if w>0 and f.aid and b.aid and b.aid[z]then r=r..' ('..a.T(f.aid[2])..')'end
F[#F+1]={a.T(f.n),r,w>0}end
return F
end
end
do
local G,X,a,d,dv,s=Sim.coldEnv[2620]()
zOo[42]=function(e,b,c)local q,ae,is=a.st,b.home,a.st.story
local be=ae and ae.town==c.id
local bl=be and ae.own and G.condOf(c.plots[ae.plot])local f=a.Plan.get()if is and not is.off and not is.ended and a.Story.def()then
local jl,b3=a.Story.aimText(),a.T(a.Story.def().t)if is.id=='rebuild'and is.ch==1 and not is.pend then
local j=ae and ae.own and ae.town==is.home and G.condOf(q.towns[is.home].plots[ae.plot])or 0
b3=d(-13016)jl=a.F(d(-13017),is.localSh or 0,j)end
if is.id=='rebuild'and is.ch==1 and not is.pend then
e[#e+1]={'b',b3,s.link('fate'),jl}else
e[#e+1]={'b',jl and jl~=''and jl or b3,function()s.go(is.pend and'story'or'fate')end}end
elseif f.target>0 then
e[#e+1]={'b',d(-13018),s.link('budget'),a.money(b.cash+b.bank)..' / '..a.money(f.target)}
else
e[#e+1]={'b',d(-13019),s.link('legacy'),d(-13020)}end
local d0={b.job and d(-932)or d(-5828),function()a.Work.resetTab();s.go('work')end}local lm=dv(be and d(-13021)or d(-13022),'home')
local bZ,h_=d0,lm
if b.ill or b.inj or b.health<40 then bZ=dv(d(-4684),'clinic')elseif a.Law.case(a.W.natOf(c))then bZ=dv(d(-13023),'law')elseif b.cash<20 and(not b.job or X.can(X.by.shift))then bZ=dv(d(-13024),'gigs')
elseif not be then bZ,h_=lm,d0
elseif b.job and not X.can(X.by.shift)then bZ={d(-13025),s.action('shift')[3]}elseif b.stock<3 then bZ=dv(d(-13026),'cat','food')elseif b.clean<20 then bZ=dv(d(-13027),'cat','rest')end
if bl and bl>0 and bl<10 then h_=dv(d(-13028),'repair',{t=c.id,i=ae.plot})end
e[#e+1]={'g',bZ,h_}e[#e+1]={'g',dv(d(-13029),'overview'),dv(d(-13030),'shortcuts')}for B,z in ipairs(b.favs or{})do e[#e+1]=s.action(z)end
e[#e+1]={'bar',d(-457),b.health}e[#e+1]={'bar',d(-13031),b.energy}e[#e+1]={'bar',d(-13032),b.food}e[#e+1]={'bar',d(-13033),b.mood}e[#e+1]={'bar',d(-7197),b.clean}e[#e+1]={'t',a.F(d(-13034),b.stock//2,b.stock,a.money(b.bank))}
e[#e+1]={'g',dv(d(-5779),'week_plan'),dv(d(-7271),'budget')}local IL=be and not X.can(X.by.sleep_home)and{d(-11660),s.action('sleep_home')[3]}or dv(d(-13035),'home')local l4=dv(d(-13026),'cat','food')
if bZ[1]==l4[1]then l4=dv(d(-457),'body')end
e[#e+1]={'g',l4,IL}local Gl=bZ==lm or h_==lm
local qE=bZ==d0 or h_==d0
e[#e+1]={'g',Gl and dv(d(-3953),'legacy')or dv(d(-13021),'home'),
qE and dv(d(-852),'compare')or dv(d(-932),'work')}end
end
Sim.ov=zOo error('',0)
