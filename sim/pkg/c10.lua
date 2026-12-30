local zOo={}
do
local Ck,E,FE,G9,GA,Ho,K,N,S,U,_,a,aM,aS,ac,ag,ak,bv,bw,fC,fc,fo,fq,fr,gB,gM,h3,iO,kG,lo,oZ,rA,xu,y,zI,zi=Sim.coldEnv[2598]()
zOo[1]=function(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]if b.mayor==c.id or not y.has(c,'office')or c.gov<lo(c)*2 or not Ck(c)then return end
local aq=zI(c)[1]if not aq then return end
local p=q.towns[aq[1]]local B,az=U.mayor(c)local i,e=_.pairs(az)
local j=c.gov//3+a.rnd(N(1,c.gov//3))a.pay({c.id,'gov'},{p.id,'folk'},j,'theft')oZ(c)local B,ou=U.mayor(c)local h,m=_.pairs(ou)o.fled={n=az.n,s=az.s,c=c.id,to=p.id,sum=j,day=q.day}bw({'1pB',
'1pB'},0,y.pair(c),i,e,a.money(j),y.pair(p),h,m)end
zOo[2]=function(o,b)local q=a.st
for z,p in pairs(o.hits)do p.left=p.left-1;if p.left<=0 then o.hits[z]=nil;y.touch(q.towns[z])end end
local p=o.hits[b.town]if p and not p.met and p.left>20 and p.day~=q.day and not b.jail and not b.army then p.met=true;ak.push('come',{c=b.town})end
if o.plan or q.day<140 or a.rnd(64)>1 then return end
local z=a.rnd(7)==1 and b.town or a.rnd(#q.towns)local c=q.towns[z]if o.hits[z]or y.pop(c)<40 then return end
local g=a.rnd(aM.n)if not zi(c,aM:get(g)[6])then return end
o.plan={k=g,c=z,d=q.day+7+a.rnd(7)}
if z==b.town and a.rnd(3)>1 and not b.jail and not b.army then ak.push('omen',{c=z})end
end
zOo[3]=function(o,b)local q=a.st
GA(o)for B,t in ipairs(o.gw)do
if not t.e then
local c=q.towns[t.c]local bz=a.Towns.stateAcc and a.Towns.stateAcc(c)local a4=bv(c,100)//20
if bz and a.st.towns[bz[1]].state>=a4 then a.pay(bz,'world',a4,'works')
elseif c.gov>0 then a.pay({c.id,'gov'},'world',c.gov//20,'works')end
aS(t,(5+fr(c)*2)*(o.hits[t.c]and 3 or 10)//10)end
end
if q.day<o.next then return end
o.next=q.day+420+a.rnd(420)local cs=0
for B,t in ipairs(o.gw)do if not t.e then cs=cs+1 end end
if cs>=3 or#o.gw>=24 then return end
for B=1,6 do
local c=q.towns[a.rnd(5)<=2 and b.town or a.rnd(#q.towns)]local j,g=a.rnd(16),nil
for z in xu:gmatch('%S+')do j=j-1;if j==0 then g=z end end
if gB(c,g)then fo(c,g);return end
end
end
zOo[4]=function(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]local d_=rA(c)<=2 and a.rnd(3)>1
local n,fy=ac(c.id),a.rnd(#c.plots)local f=c.plots[fy]local g=ag.list[f&63]local bX=a.rnd(4)if bX==1 then
if d_ and not n.mon and y.pop(c)>=300 and c.gov>bv(c,60)then
n.mon=a.rnd(8)a.pay({c.id,'gov'},'world',bv(c,60),'build')bw({'1pt','1pt'},c.id,y.pair(c),fc:get('mon')[n.mon])elseif not d_ and n.mon and a.rnd(4)==1 then
bw({'1pu','1pu'},c.id,y.pair(c),fc:get('mon')[n.mon])
n.mon=nil
end
elseif bX==2 and g and g.cap>0 and y.stageOf(f)==0 and y.ownerOf(f)==0 then
local bl,bN=y.condOf(f),y.fix(c,fy)if d_ and bl<=6 and c.folk>=bN*6 then
a.pay({c.id,'folk'},'world',bN*3,'repair')c.plots[fy]=y.setCond(f,bl+3);y.touch(c)
bw({'{1}: {2}','{1}: {2}'},c.id,y.pair(c),fc:get('alive')[1])elseif not d_ and bl>=4 then
c.plots[fy]=y.setCond(f,bl-2);y.touch(c)if y.numOf(f)==0 and not(b.home and b.home.town==c.id and b.home.plot==fy)then
y.close(c,fy,'empty')
bw({'{1}: {2}','{1}: {2}'},c.id,y.pair(c),fc:get('alive')[2])end
end
elseif bX==3 and d_ and c.id==b.town and y.pop(c)>=600 and ak.waiting()==0 then
local vH=y.find(c,'walk')local g=a.rnd(fr(c)>=3 and 2 or 1)if#vH>1 and not b.jail and not b.army and a.fresh('gr'..g,8)and ak.push('green',{c=c.id,i=vH[#vH],k=g})then a.fresh('gr'..g,0,true)end
end
end
zOo[5]=function()local b=S()if b.dead then return end
local o=fq()local q=a.st
if o.of then G9(o,o.of,b)end
h3(o,b)for g=#o.trail,1,-1 do
local e=o.trail[g]e.w=e.w-1
if a.rnd(1200)<=e.r*10 then
table.remove(o.trail,g)local c=q.towns[e.c]oZ(c)bw({'1pv','1pv'},0,y.pair(c))iO('bribe',e.c,e.s,{'1pw','1pw'})
elseif e.w<=0 then table.remove(o.trail,g)end
end
FE(o,b)gM(o,b)fC(o,b)if a.rnd(50)==1 then Ho(o,b)end
local ho=o.hunt
if ho and ho[2]>0 and not b.jail then
local bq=K.natOf(E.town())if bq~=ho[1]then
if q.day>=ho[3]and ak.push('hunt',{c=b.town,s=ho[2]})then ho[3]=q.day+45 end
elseif not a.Law then
local j=kG()bw({'1px','1px'},0,a.money(j))end
end
end
end
do
local M,N,a,c6,jN=Sim.coldEnv[2600]()
zOo[6]=function(c,b)if not b or b.dead or b.jail or b.army or b.town~=c.id or b.cash<500 then return end
local cC=jN(c)local jc=cC and cC.safe or 5
local bc=jc>=8 and 2 or(9-jc)*(9-jc)*2
if b.traits and b.traits.wary then bc=bc//2 end
bc=bc*(a.Rules and a.Rules.pct(c,'crime')or 100)//100
if a.rnd(1000)>bc then return end
local P=c6:get('theft')
local g=b.home and b.home.town==c.id and a.rnd(3)or(a.rnd(2)==1 and 1 or 3)local O=M(b.cash,N(500,b.cash*(5+a.rnd(15))//100))a.pay('hero',{c.id,'folk'},O,'theft')a.news(P[g],c.id,a.money(O))if a.Body then a.Body.stop=a.F(a.T(P[g]),a.money(O));if a.Body.lived then a.Body.lived('robbed')end end
end
end
do
local E,JI,K,M,N,R,a,aS,aj,ak,b6,cV,cy,df,fF,hS,iO,kI,kQ,tS,tx,y=Sim.coldEnv[2601]()
zOo[7]=function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local A=df()local aa=q.day
local bq=K.natOf(E.town())if A.pen then
b6(fF(),A.pen,'pension')if not A.pen1 then A.pen1=true;aS('pension_first')end
end
if E.age()>=65 and not cy('blind')and aj(4000)==1 then
A.cat=true
a.news({'260','260'},0)kQ.give('blind')end
local x=A.f
if x then
b6(fF(x.nat),y.wage(q.towns[x.town]or E.town(),tx[x.r]),'army')
if not x.war and b.town~=x.town and K.natOf(E.town())~=x.nat then
hS()a.news({'261','261'},0)end
end
local r=tS(x and x.nat or bq)if r then
if x then
if not x.war and not x.call and ak.waiting()==0 then x.call=true;aS('army_call')end
elseif r.run then
if aa>=r.run then
r.run=nil
if bq~=r.side then
r.gone=true
a.news({'262','262'},0)
else iO('dodge');aS('patrol')end
end
elseif r.gone then
if bq==r.side and aj(3)==1 then r.gone=nil;iO('dodge');aS('patrol')end
elseif not r.called and b.sex~=2 and not b.jail and not b.mayor and E.age()>=18 and E.age()<=40 and ak.waiting()==0 and aj(8)==1 then
ak.push('draft',{})end
elseif A.w and not kI()then
r,A.w=A.w,nil
local Cu=r.tilt+a.hash(q.seed,r.at,r.d0,7)%41-20
local gL,hU=Cu>=0 and r.a or r.b,Cu>=0 and r.b or r.a
if r.b>0 then
local i,e=fF(hU),fF(gL)local O=N(0,q.towns[i[1]].gov)//20
if O>0 and i[1]~=e[1]then a.pay(i,e,O,'war')end
cV({'263','263'},K.NATIONS[(gL+q.seed)%#K.NATIONS+1])end
if x and x.war then x.over=true end
end
if A.rw>=3 and aa-A.rlast<=40 and not b.army and not b.jail and ak.waiting()==0 and aj(9)==1 then
local O=M((15+A.rw*4)*R,N(0,E.town().folk//4))if O>0 then aS('ring_fix',{c=O})end
end
local e=q.band
if e then JI(b,e)end
end
end
do
local N,a,fc,h9,y=Sim.coldEnv[2602]()
zOo[8]=function()local q=a.st
if not q or not q.towns then return end
local Y=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if c.rul then
local ap,dy=0,0
for z,aa in pairs(c.rul)do
local u=fc[h9[z]]if u then
ap=ap+u[10]local ej=(q.day-aa)//7
dy=dy+(ej<12 and u[8]or ej<52 and u[8]//2 or 0)end
end
local O=y.pop(c)*(ap<0 and-ap or ap)//100
if O>0 then
if ap>0 then a.pay({c.id,'gov'},{c.id,'folk'},math.min(O,N(0,c.gov)),'rules')
else a.pay({c.id,'biz'},{c.id,'gov'},math.min(O,N(0,c.biz)),'rules')end
end
if Y and Y.c==c.id and dy~=0 then Y.acc=(Y.acc or 0)+dy end
end
end
end
end
do
local E,HH,K,M,R,Z,_,a,aS,aa,ad,ag,aj,ak,al,b4,bw,eV,fC,fe,g6,mB,nW,q5,rC,rb=Sim.coldEnv[2605]()
zOo[9]=function()local c=E.town()for k=1,#c.plots do
local f=c.plots[k]if f>>16&3==2 and f&63>0 and ag.list[f&63].cap==0 then return k,ag.list[f&63]end
end
end
zOo[10]=function(L,i)i.key=L;return ak.push('tie'..#al:get(L).o,i)end
zOo[11]=function(c,b)local u,f,v=c.e,g6('e'),aa()if c.eh and v>=c.eh[2]and not fC(u)then
local h=c.eh
local i={f=false,n=aj(12),s=h[3],age=26,c=b.town}
c.eh=nil
rb('e',i,{45,'blood',h[1]},2)i.m=b4(c.e)return aS(9,i)end
if not fC(u)then
if u and u.st~='dead'and u.st~='shot'and f and v>=(c.ea or 0)and aj(4)==1 then c.ea=v+700+aj(500);return aS(25,mB(u,f))end
local a6=E.age()if v<c.en or a6<18 or a6>=68 then return end
local ax={4,5,6}if b.job and(b.job.wn or 0)>=6 then ax[4],ax[5]=3,3 end
if fe()then ax[#ax+1]=7;ax[#ax+1]=7 end
for B,p in ipairs(b.pp)do if p.mate then ax[#ax+1]=8 end end
if aS(a.Self.choose(ax,'clash'),{f=aj(3)==1,n=aj(12),s=aj(16),age=Z(a6-4+aj(9),17,60),c=b.town})then c.en=v+260+aj(200)end
return
end
if not f then f=eV(u,15,'e',u.p);f.age=q5(u)end
if(u.away or 0)>v or(u.quiet or 0)>v then return end
local i=mB(u,f)local eB=a.st.civ and a.st.civ.camp
if eB and eB.c==b.town and u.p=='power'and u.voted~=eB.day then u.voted=eB.day;return aS(18,i)end
if u.news then u.news=nil;i.m=b4(u);return aS(9,i)end
if v<u.nx or K.natOf(a.st.towns[f.town])~=K.natOf(E.town())then return end
u.nx=v+280+aj(220)-u.h
local kh=a.st.fam
for k,eD in ipairs(kh and not u.kin and kh.kids or{})do
if a.Family.kidAge(eD)>=19 and not eD.away and aj(3)==1 then u.kin=1;i.m,i.k=(_.pairs({f=eD.f,n=eD.n,s=1})),k;return aS(24,i)end
end
if u.h<=18 then return aS(23,i)end
if u.r==4 and u.h>=60 and v-u.b>=4000 and not u.fin then u.fin=1;u.used={};return aS(26,i)end
if u.weak then u.weak=nil;i.v=nW(8,12);i.m=i.v;return aS(22,i)end
local ax=HH(u,b)if not ax[1]then u.used={};u.nx=v+700+aj(400);return aS(u.h>=50 and 26 or 23,i)end
local g=a.Self.choose(ax,'en')u.used[g]=(u.used[g]or 0)+1
bw(u,al:get(g).t)i.v=(g==13 or g==17)and nW(3,8)or g==15 and nW(5,20)or nil
i.m=i.v
return aS(g,i)end
zOo[12]=function(c,b)local x,f,v=c.f,g6('f'),aa()if c.fl then local i=c.fl;c.fl=nil;return aS(44,i)end
if x and not x.st and not f then rC()end
if not x or x.st=='dead'then
local a6=E.age()if v>=c.fn and a6>=17 and a6<(x and 45 or 62)and aS(({29,30,31})[aj(3)],{f=aj(2)==1,n=aj(12),s=aj(16),age=Z(a6-3+aj(5),16,70),c=b.town})then c.fn=v+200 end
return
end
if not f then return end
x.cl=f.rel
local i,L=mB(x,f),nil
if x.st then
if v>=c.fn and(x.far or 0)<3 then x.far,c.fn,i.v,i.m=(x.far or 0)+1,v+1500,20*R,20*R;return aS(40,i)end
return
end
if f.rel>=35 and v-(x.aid or-999)>420 then
if b.cash<8*R and not x.me then L=36;i.v=(10+10*x.r)*R;i.m=i.v
elseif b.health<35 and f.town==b.town then L=37 end
if L then x.aid=v;bw(x,al:get(L).t);return aS(L,i)end
end
if x.me and v>=(x.md or 0)then x.md,i.v,i.m=v+200,x.me,x.me;return aS(39,i)end
if v<c.fn or f.town~=b.town then return end
x.told=(x.told or 0)+1
c.fn=v+200+aj(240)+M(x.told,18)*24
local ax={}if x.r<4 then ad(ax,x,32,3,2)end
for B,p in ipairs(b.pp)do if(p.mate or 0)>=2 and v-x.b>1400 then ad(ax,x,33,1,1)end end
for k,eD in ipairs(a.st.fam and a.st.fam.kids or{})do if a.Family.kidAge(eD)<12 then ad(ax,x,34,4,1);i.k=i.k or k end end
if fC(c.e)and c.e.h>=30 then ad(ax,x,38,3,1)end
if E.age()>=58 then ad(ax,x,41,4,2)end
L=ax[1]and ax[aj(#ax)]if L and aS(L,i)then x.used[L]=(x.used[L]or 0)+1;bw(x,al:get(L).t)end
end
end
do
local E,Eo,Fj,Fv,G,M,N,R,a,a4,aS,ag,ak,al,bw,d,dC,nS,ol,p5,tN,uE=Sim.coldEnv[2606]()
zOo[13]=function(H,b)local q=a.st
local aa,m,x=q.day,a.year(),H.heads[#H.heads]if b.jail and H.will then H.will.bad=true end
if b.jail or b.army or ak.waiting()>0 then return end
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
i.f,i.n=n%2==0,p5({sex=n%2+1,n=n%12+1,s=n//12%16+1})end
if aS(z,i)then H.fd,H.used[z]=aa,1 end
return
end
if aa-(H.wd or-999)<=420 then return end
for k,u in ipairs(H.tr or{})do
if(H.used['t'..k]or 0)<2 then
for g in(m<u.b and'wo_seer'or m<u.d and''or Eo[u.k]..(m-u.d<55 and m-u.d>=3 and'wo_old 'or'')..'wo_ghost'):gmatch('%S+')do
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
local H=dC()local A=H.m
A.top,A.fame,A.cell,A.mayor=N(A.top or 0,b.cash+b.bank),N(A.fame or 0,uE(b)),(A.cell or 0)+(b.jail and 1 or 0),A.mayor or b.mayor and true
H.dirty=H.dirty or b.jail and true
local n=H.dk and not H.ds and Fv(H,b)if n or n==false and not H.ds then
local v,l=al:get(22)[H.dk],ag().stars
H.ds=n and 2 or 1
if n then
l[v[1]]=(l[v[1]]or 0)+1
ol()a.Self.fame(b.town,8)bw({'2SV','2SV'},v[2])
end
a.note(n and d(-10016)..G(v[2])..d(-10017)or d(-10018)..'. '..G(v[2])..d(-10019))
end
for B,z in ipairs(H.al)do
local i=not H.ad[z]and nS(z)if i and tN(i,H,b)>=100 then
H.ad[z]=a.year()bw({'2Sa','2Sa'},i[2],E.STATS[i[4]][1])
end
end
Fj(H,b)end
end
do
local E,M,N,a,a4,aJ,aS,aj,ak,al,bE,bw,dC,h4=Sim.coldEnv[2607]()
zOo[15]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H,bD=dC(),q.day
local v,D,h=H.d,H.o,H.z
if(D.left or 0)>0 then D.left=D.left-1;a.pay('world','hero',D.inc,'royalty')end
if b.jail or b.army or q.way then return end
if v and(v.st or 0)>1 then E.fx({mood=v.st==3 and 3 or 1})end
if v and v.st then v=nil end
local cY=ak.waiting()==0
if not v then
if cY and not H.d and not H.ask and E.age()>=17 and bD-b.day0>=60 then H.ask=true;aS(40,{})end
else
local r=al:get(v.k)if v.auto and b.energy>=40 then aJ(4,1,true)end
if r.last and E.age()>r.last then v.q,v.ch=N(0,v.q-40),4;aJ(13)elseif bD-v.since>1680+(v.ch==1 and 336 or 0)then if cY then aS(41,{m=r.t})end
else aJ(5)end
end
if D.k and not D.fin then
local r=al:get(42+D.k)
if D.auto and not D.turn and bD-(D.did or-99)>=7 and b.energy>=45 then E.fx({energy=-10});aJ(16,4+h4(r)//40,aj(3)==1 and 1 or 0)end
if D.turn and bD>=D.turn and ak.waiting()==0 then
local i,f={m=r.t,v=D.st==4 and a4(50,250,20000)or a4(5,15,1500)},bE(aj(2)==1)
if D.st==3 then i.f,i.n,i.s,i.age=f.f,f.n,f.s,f.age end
if aS(48+D.st,i)then
if D.st<5 then D.st,D.pr,D.turn=D.st+1,0,nil else D.turn=bD+200 end
end
end
end
if h.none or h.fin or ak.waiting()>0 then return end
if not h.k then
if bD>=(h.w or 0)then
local g,An=aj(4),false
for B,p in ipairs(b.pp)do if p.kin==1 then An=true end end
if g==1 and not An or g==4 and not b.noKin then g=b.noKin and 4 or 1+aj(2)end
h.k,h.n,h.q,h.p,h.nx=g,0,0,bE(g==1 or g==3 and b.sex==2,(g==1 or g==4)and 20 or 0),bD+250+aj(300)bw(11,al:get(53+g).t)end
return
end
if h.n==4 then h.n=3 end
if bD>=h.nx then
local w,f=h.k==4 and(h.n>=3 and 900+aj(12)*100 or 10+aj(20))*40 or nil,h.p
if aS(55+h.k*4+M(h.n,3),{f=f.f,n=f.n,s=f.s,age=f.age,v=w,m=w})then h.n,h.nx=h.n+1,bD+420+aj(500)end
end
end
end
do
local B4,E,N,R,_,a,a4,aS,aj,ak,d3,dC,hO,lP,uA=Sim.coldEnv[2608]()
zOo[16]=function(p0)local n=aj(100000);return{n=n%12+1,s=n//12%16+1,f=not p0 and n//192%2==1}end
zOo[17]=function(g,i)local m=g=='ax_old'and 2 or(g:find('^[ar][xn]_')or g=='tl_tax'or g=='tl_warn'or g=='tl_sick')and 5
if m and not a.fresh(g,m)then return false end
i.k=B4(g)if not ak.push('echo',i)then return false end
if m then a.fresh(g,0,true)end
dC().last=a.st.day
return true
end
zOo[18]=function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or ak.waiting()>0 then return end
local H,aa,m,a6=dC(),q.day,a.year(),E.age()local d2=aa-H.last
local u=hO()if u[9]~=0 and aj(2)==1 then E.fx({mood=u[9]})end
local J=H.lend
if J and aa>=J.d then
local o=uA(J.e)or u
local C4=aj(100)<=o[7]local w=C4 and J.v*o[8]//10 or J.v
if aS(C4 and'er_pay'or'er_lost',{v=w,m=a.money(w),e=J.e})then H.lend=nil end
return
end
if H.e~=u.i then
if H.e or m<=u[2]+2 or aa-b.day0>=370 or aj(6)==1 then
if d2>=7 and aS('er_'..u[1],{})then
H.e,H.ed=u.i,aa
local c=d3('er_'..u[1]).t
a.Press.note('event',{'2y5','2y5'},0,{c[1],c[2]})end
return
end
elseif not H.done[u[1]]and not J and aa-(H.ed or 0)>220 and d2>=28 and aj(30)==1 then
local j=a4({12,15,8000})
if aS('ea_'..u[1],{v=j,m=a.money(j)})then H.done[u[1]]=1 end
return
end
local hL=q.civ
local eB=hL and hL.camp
if eB and H.vt~=eB.day and b.town==eB.c then
H.vt=eB.day
local ax={}if hL.of and hL.of.took>0 then ax[1]='ec_ledger'end
if b.traits and b.traits.record or q.law and q.law.terms>0 then ax[#ax+1]='ec_theft'end
if ax[1]and aS(ax[aj(#ax)],lP())then return end
end
for k,h in ipairs(H.due)do
if aa>=h.d then
if h.j and not b.job then h.d=aa+168;h.w=(h.w or 0)+1;if h.w>12 then table.remove(H.due,k)end;return end
local i,zp={n=h.n,s=h.s,f=h.f,m=h.y},h.k:find('^fk')if zp then i.v=a4({5,60,4000});i.m=a.money(i.v)end
if aS(h.k,i)then
table.remove(H.due,k);H.sown[h.k]=1
local c=d3(h.k).t
if not zp and h.y then a.Press.note('life',{'2y6','2y6'},0,{c[1],c[2]},h.y)end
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
H.nx=aa+240+aj(280)local ax={}for g,e5,fk in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not H.sown[g]and(g~='sd_share'or m>=1912)and a6>=tonumber(e5)and a6<=tonumber(fk)then ax[#ax+1]=g end end
local g=ax[1]and ax[aj(#ax)]
if g and aS(g,lP())then H.sown[g]=1;return end
end
if d2<24 then return end
local r=H.w
if not r and not H.wrote and a6>=16 and a6<=34 and aa-b.day0>=56 and aj(8)==1 then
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
if j<3 and a6>=19 and a6<=62 and aa-(H.fd or-9999)>=2030 and aa-b.day0>=370 and aj(20)==1 then
for g in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not H.did[g]and(b.cash>=60*R or g~='fk_fire'and g~='fk_card')then J[#J+1]=g end end
local g=a.Self.choose(J)local i=lP()i.v=g=='fk_fire'and N(40*R,b.cash//10*7)or g=='fk_card'and N(30*R,b.cash//10*6)or a4(g=='fk_sign'and{60,200,15000}or{15,80,3000})i.m=a.money(i.v)if aS(g,i)then H.did[g],H.fd=m,aa end
end
end
zOo[19]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
if b.pens then a.pay('world','hero',b.pens,'pension')end
local C,H=b.job,dC()if not C or b.jail or b.army or q.way or C.town~=b.town or b.mayor or(C.wks or 0)<10 or q.day-(H.ax or 0)<150 or ak.waiting()>0 then return end
local n,a6=aj(1000),E.age()local r=a.Town.at(q.towns[C.town],C.plot)local aD,Az=r and not r.pub,r and r.cat=='prod'local g=a6>=63 and not b.pens and n<=60 and'ax_old'or n<=6 and aD and'ax_rum'or n<=11 and aD and C.tier>=2 and'ax_son'or n<=16 and Az and a.year()>=1880 and C.tier<=2 and'ax_mach'or n<=24 and b.skill>=40 and aD and'ax_poach'or n<=34 and Az and b.skill<12*C.tier and'ax_weak'or n<=40 and'ax_cut'
if g and aS(g,{})then H.ax=q.day end
end
end
do
local E,S,a,a8,ak,bO,kR,q2=Sim.coldEnv[2609]()
zOo[20]=function()local b,aa=S(),a.st.day
if aa<(b.agn or 0)then return end
local a6=E.age()
local t=a6>=65 and 2 or a6>=50 and 1 or 0
local bx,ax=b.ag or{},{}b.agn=aa+150+a.rnd(200)for k=t*kR+1,t*kR+kR do if not bx[k]then ax[#ax+1]=k end end
local k=ax[1]and ax[a.rnd(#ax)]if k and a.Echo.push('ag_'..k,{m=a6})then b.ag=bx;bx[k]=1 end
end
zOo[21]=function()
local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or q.way or ak.waiting()>0 or E.age()<q2[1]then return end
if not bO.later()and not(q.story and q.story.pend and not q.story.off)then a8()end
end
end
do
local E,M,N,R,a,aB,aj,ak,b6,ex,hF,iY,l4,pv=Sim.coldEnv[2610]()
zOo[22]=function(j,Q,z)j=M(j,N(0,a.st.hero.cash))if j<=0 then return 0 end
aB('hero',{z or E.town().id,Q or'folk'},j,'crime')return j
end
zOo[23]=function()local l,b,v=a.st.sw,a.st.hero,a.st.day
if not l or b.dead then return end
local c,jA,O,j,cQ=E.town(),b.jail,0,#l.g,0
for g,w in pairs(l.ht)do w=w-(g==a.W.natOf(c)and 3 or 8);l.ht[g]=w>0 and w or nil end
for z,w in pairs(l.tf)do
O=O+ex(iY(z,w),'biz',z)if jA or j==0 or b.town~=z then w=w-(j>0 and v%14<7 and 0 or 1)elseif w>=100 then w=101 end
l.tf[z]=w>0 and M(100,w)or nil
end
if not jA then for B,A in ipairs(l.g)do cQ=cQ+(3+A.s//8)*R end end
j=b6(cQ)l.inc=O-cQ
for g=#l.g,1,-1 do
local A=l.g[g]A.l=M(100,A.l+(l.inc>0 and 1 or-2)-(jA and 1 or 0)-(j<cQ and 20 or 0))if A.l<=15 then
table.remove(l.g,g)
local Bs=aj(3)==1
if Bs then a.Law.open(A.c or c.id,'tip',60*R,0,5)end
pv(Bs and{'32u','32u'}or{'32v','32v'},hF:get(3)[A.n])
end
end
if not jA and l4()>=55 and aj(100)<=l4()-45 then
a.Law.crime('banditry',c.id,0,true);l4(-30)pv({'32w','32w'})elseif not jA and l.r>=10 and aj(18)==1 then ak.push('sw2',{k=10})end
if l.rk>=2 and not jA then ex(({12,30,70})[l.rk-1]*R,'biz',l.oc)end
end
end
do
local Hj,Jm,a,ac,bk,cA,ky,mx,nJ,oz,qC=Sim.coldEnv[2611]()
zOo[24]=function()local m=a.year();return(m>=1914 and 3 or 0)+(m>=1940 and 4 or 0)end
zOo[25]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
local bU=q.day//7
if c.big then
c.bq=c.bq or{}for B,u in ipairs(mx)do
local z=u[1]if c.big[z]then c.bq[z]=cA({c.id,'gov'},c.gov,qC(c,u)//1500,c,c.bq[z],bU)end
end
end
local el=c.bw
if el then
if c.gov>=el[3]then
a.pay({c.id,'gov'},{c.id,'folk'},el[3],'works')
el[2]=el[2]-1
if el[2]<=0 then Jm(c)end
end
end
if c.cap then
local j=ky(c)local n=ac(j)local o=n.c
local bz=bk.stateAcc(c)n.q=n.q or{}for B,u in ipairs(nJ)do
local z=u[1]if n.d[z]and u[3]>0 then n.q[z]=cA(bz,c.state,oz(j)*u[3]*100//1500,c,n.q[z],bU)end
end
if o and c.state>=o[3]then
local V=q.towns[o[4]or c.id]or c
a.pay(bz,{V.id,'folk'},o[3],'works')o[2]=o[2]-1
if o[2]<=0 then Hj(j,n)end
end
local ai=bk.people(c)*3000+30000000
if c.state>ai then a.pay(bz,'world',c.state-ai,'reserve')end
end
end
end
end
do
local a,aM,b9,bz,hJ,lm,y=Sim.coldEnv[2612]()
zOo[26]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
if c.rp then
for k,n in pairs(c.rp)do
local g,f=y.at(c,k)local bl=f and y.condOf(f)or 0
local o=hJ(c)[n[3]]or hJ(c)[2]local x=aM:get(o.k)local az=n[4]==1 and'hero'or'gov'if not g or bl==0 or bl>=n[1]or y.stageOf(f)==1 or az=='hero'and y.ownerOf(f)~=2 then c.rp[k]=nil
else
local aB=y.fix(c,k)*x[3]//100*(100-(n[5]or 0))//100//x[4]
if lm(c,az)>=aB then
a.pay(bz(c,az),{c.id,'folk'},aB,'repair')n[2]=n[2]+1
if n[2]==1 and not n[6]and b9.late(o)then n[2]=0;n[6]=1 end
if n[2]>=x[4]then
n[2]=0
local bD=bl+1
if bD>=n[1]then
c.rp[k]=nil
local sJ=b9.skimp(o)local ip=a.People.name(o)
if sJ then bD=bl;a.news({'35H','35H'},c.id,{ip,ip},g.name,bD)else a.news({'35I','35I'},c.id,g.name,bD)end
b9.done(o,n[6],sJ)end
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
local K,Z,a,bj,y=Sim.coldEnv[2613]()
zOo[27]=function()local q=a.st
if not(q and q.towns and a.Towns and a.Towns.outbreak)then return end
local m=a.year()for B,i in ipairs(q.towns)do
local n=q.tl and q.tl[i.id]
if n and n.sick and n.sick>=2 then
for B,e in ipairs(q.towns)do
local me=q.tl and q.tl[e.id]if e~=i and not(me and(me.sick or me.sy==m))and y.pop(e)>=30 then
local v=K.dist(i.cells[1],e.cells[1])local i8=y.rail(i)and y.rail(e)if v*K.KM<=40 or i8 and v*K.KM<=120 then
local cC=a.Civic and a.Civic.scales and a.Civic.scales(e)local Gi=cC and(cC.care or 4)+(cC.clean or 5)or 9
local bc=Z(130-Gi*6,15,130)//(1+v//(i8 and 8 or 4))if bj(q.seed,q.day,i.id*97+e.id,9802)%1000<bc then a.Towns.outbreak(e,n.sk,i)end
end
end
end
end
end
end
end
do
local CQ,G,I,Js,U,a,ak,bE,gS,s8=Sim.coldEnv[2619]()
zOo[28]=function(b)
local C=b.job
if C and C.town==b.town and G.isOpen(a.Hero.town(),C.plot)then return C.plot end
end
zOo[29]=function(g,b)local c=a.Hero.town()local dR=a.st.fam and a.st.fam.kids or{}if g=='mill'then
local k=s8(b)local z=k and G.at(c,k).id
if z=='plant'or z=='workshop'or z=='factory'then return true,nil,k end
elseif g=='family'or g=='kids'then
local bP=0
for B,fh in ipairs(dR)do if not fh.away and a.Family.age(fh)>=5 then bP=bP+1 end end
return g=='kids'and bP>=2 or g=='family'and bP>0 and b.job~=nil
elseif g=='bank'then return b.bank>0
elseif g=='estate'then return a.st.fam and a.st.fam.gen>1
elseif g=='charge'then return s8(b)and(a.Self.is('record')or#(b.sec or{})>0 or a.Rep.get('workers')<0)elseif g=='graft'then return a.Self.is('mayor')or U.sk('law')>=10 or a.Self.trail('honest')>=2
elseif g=='lost'then return not b.noKin
elseif g=='firm'then
for k,f in ipairs(c.plots)do if G.ownerOf(f)==2 and G.isOpen(c,k)and G.at(c,k).jobs>0 then return true,nil,k end end
elseif g=='fever'then return b.ill or U.sk('med')>0 or a.st.day>=336
elseif g=='vet'then return a.Self.is('veteran')elseif g=='pupil'then return s8(b)and(b.skill>=20 or b.job.tier>=2)
elseif g=='vote'then return a.Self.is('mayor')or(b.fame and b.fame[b.town]or 0)>=12 or U.sk('speech')>=10
elseif g=='name'then return a.Self.is('notorious')or a.Rep.get('police')<0 or a.Self.trail('crook')>=2
elseif g=='enemy'then
for B,f in ipairs(b.pp)do if f.town==b.town and f.rs and f.rs.rs>=25 then return true,f end end
end
end
zOo[30]=function(i)local c=a.st.towns[i.town]if i.uid and not bE(i.uid)then return false end
if i.plot then
if not G.isOpen(c,i.plot)or G.at(c,i.plot).id~=i.kind then return false end
if i.firm then return G.ownerOf(c.plots[i.plot])==2 end
return s8(a.st.hero)==i.plot and i.town==a.st.hero.town
end
return true
end
zOo[31]=function()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or ak.waiting()>0 then return end
local i=b.arc
if not i then
if v<(b.nextArc or(b.day0 or 0)+84)then return end
local fo=a.hash(a.st.seed,v,311)%I.list.n
for bN=1,I.list.n do
local k=(fo+bN-1)%I.list.n+1
if not(b.chapters and b.chapters[k])then
local u=I.list:get(k)local nw,f,bt=Js(u[1],b)
if nw then
i={id=k,stage=1,score=0,due=v,town=b.town,uid=f and a.Memory.id(f),plot=bt,kind=bt and G.at(a.Hero.town(),bt).id,firm=u[1]=='firm'}b.arc=i
break
end
end
end
if not i then b.nextArc=v+84;return end
end
if v<i.due then return end
if v>i.due+84 or not CQ(i)then
a.news({'3BC','3BC'},i.town,I.list:get(i.id)[5])gS(b,i,4);return
end
if i.town==b.town then ak.push('chapter',{id=i.id,stage=i.stage,score=i.score,uid=i.uid,route=i.route})end
end
end
do
local a,aY,c5,rY,uw=Sim.coldEnv[2624]()
zOo[32]=function()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or not b.living or b.billed==v then return end
b.billed,b.skipped,b.spent,b.unpaidLiving=v,0,0,nil
for k in ipairs(rY)do
local j=b.living[k]or 0
if j>0 and uw(b,k)then
local O=c5(k,j)if b.cash-O<(b.plan and b.plan.floor or 0)then
b.skipped=b.skipped+1;b.unpaidLiving=true
else
a.pay('hero',{b.town,'biz'},O,'living')
b.spent=b.spent+O
if k==1 then b.stock=b.stock+2*j;aY.fx({mood=2*j})elseif k==2 then b.dress=math.min(100,(b.dress or 0)+12*j)elseif k==3 then aY.fx({clean=15*j});a.Mind.change(b,-4*j)elseif k==4 then aY.fx({health=2*j})elseif k==5 then aY.fx({mood=5*j});a.Mind.change(b,-9*j)
elseif k==6 then
for B,g in ipairs(a.st.fam.kids)do
if not g.away and v-g.b>=6*336 and v-g.b<18*336 then
g.lessons=(g.lessons or 0)+j
if g.lessons>=4 then g.lessons=g.lessons-4;g.lv=math.min(60,(g.lv or 5)+1)end
end
end
elseif k==7 then b.discount,b.passEnd=j,v+7
else aY.fx({energy=10*j});a.Mind.change(b,-4*j,-5*j)end
end
end
end
end
end
do
local G,Hl,I,M,_,a,aM,aW,bw=Sim.coldEnv[2625]()
zOo[33]=function()local q,b=a.st,a.st.hero
for B,f in ipairs(b.pp)do
local A=I.last(f)if A and not A.u and q.day-A.d>=28 then
if A.k=='refuse'then
if f.rel>=50 then A.u='peace';f.rel=math.min(100,f.rel+5)elseif not A.cold then A.cold=true;f.rel=math.max(0,f.rel-8)end
elseif aM[A.k]and aM[A.k][3].gr and not b.job and not b.hasRec and not b.mayor and not b.jail and not b.army and f.work>0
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
bw({'3EC','3EC'},0,_.full(f),f.f and'а'or'',aW(A.k),G.at(c,f.work).name)
elseif Hl(b)and A.w>=60 and c.folk>=50 then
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
local a,ak,em,vQ,va=Sim.coldEnv[2630]()
zOo[35]=function()vQ()local q,b=a.st,a.st.hero
if not b or b.dead then return end
if q.day%28>=7 then return end
local v7=b.sec or{}for k=#v7,1,-1 do
local l=v7[k]if not l.pub then
local f=em(l.w)if l.w and not f then l.w=nil end
if f then
local x=a.Memory.feel(f)if(x.rs>=30 or x.tr<20)and x.fe<40 and not b.jail and not b.army and a.rnd(6)==1 and ak.waiting()==0 then ak.push('secret',{i=k});break end
else
local bc=80
for B,p in ipairs(b.pp)do if p.town==l.t and p.rs and p.rs.rs>=40 then bc=40 end end
if a.rnd(bc)==1 then va(l)elseif q.day-l.d>3360 then table.remove(v7,k)end
end
end
end
end
end
do
local a,ah,ak=Sim.coldEnv[2632]()
zOo[36]=function(Cq)
local b,q=a.st.hero,a.st
if not q.fam or b.dead or b.army or b.jail or q.way or ak.waiting()>0 or(b.nextBills or 0)>q.day then return end
local ap=a.px(450)if b.cash<ap or b.cash>=2*ap then return end
for B,f in ipairs(b.pp)do
if(f.kin==1 or f.kin==2)and(Cq==f or not Cq and f.sick)and f.town==b.town then
for k,g in ipairs(q.fam.kids)do
if not g.away and ah.age(g)>=7 and ah.age(g)<18 then
if ak.push('twoBills',{uid=a.Memory.id(f),child=k,cost=ap})then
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
local Fa,I,IV,a,aY,dL,gB=Sim.coldEnv[2635]()
zOo[37]=function(b)return b.home and b.home.town==b.town and a.Town.isOpen(aY.town(),b.home.plot)end
zOo[38]=function(b,aa)local w=dL(b)local an,ai=nil,0
for t,ck in ipairs(IV)do
local a6=aa-(w.last[t]or(b.day0-ck))if a6>=ck then
local bI=math.min(300,a6*100//ck)+a.hash(a.st.seed,aa,t)%80
if t==3 and(b.stress or 0)>50 or t==5 and a.Self.trail('crook')>=3 or t==6 and b.mayor then bI=bI+60 end
if bI>ai then
local z=Fa(t,b,w,aa)if z then an,ai=z,bI end
end
end
end
return an
end
zOo[39]=function(z)local b,q=a.st.hero,a.st
if not z or z<1 or z>I.deck.n or b.dead or b.army or b.jail or q.way or a.Scene.waiting()>0 then return end
local qx=gB(z,b)
if not qx then return end
local w=dL(b)if#w.wait>=8 and I.deck:get(z)[5]then return end
local i={id=z,town=b.town}if type(qx)=='table'then i.uid=a.Memory.id(qx)elseif z>=141 and z<=160 then i.kid,i.born=qx,q.fam.kids[qx].b end
if not a.Scene.push('incident',i)then return end
if w.seen[z]then w.rep=q.day end
w.seen[z],w.last[I.category(z)]=q.day,q.day
return true
end
end
do
local E,a,aU,ak,y=Sim.coldEnv[2637]()
zOo[40]=function()local function s2(b)local q=a.st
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
s2(b)if q.day<(b.vn or b.day0+200)or ak.waiting()>0 then return end
if aU.come(b)then b.vt=not b.vt or nil;b.vn=q.day+(q.detail==1 and 200 or q.detail==3 and 90 or 130)+a.rnd(80)else b.vn=q.day+28 end
end
end
do
local a,cO,tw=Sim.coldEnv[2567]()
zOo[41]=function(b)local F={}for B,f in ipairs(tw)do
local z=f.id
local w=cO.get(b,z)local r=a.T(f.lv[w+1])if w>0 and f.aid and b.aid and b.aid[z]then r=r..' ('..a.T(f.aid[2])..')'end
F[#F+1]={a.T(f.n),r,w>0}end
return F
end
end
do
local G,X,a,d,dx,s=Sim.coldEnv[2620]()
zOo[42]=function(e,b,c)local q,ae,iu=a.st,b.home,a.st.story
local ba=ae and ae.town==c.id
local bl=ba and ae.own and G.condOf(c.plots[ae.plot])local f=a.Plan.get()if iu and not iu.off and not iu.ended and a.Story.def()then
local jn,b4=a.Story.aimText(),a.T(a.Story.def().t)if iu.id=='rebuild'and iu.ch==1 and not iu.pend then
local j=ae and ae.own and ae.town==iu.home and G.condOf(q.towns[iu.home].plots[ae.plot])or 0
b4=d(-13016)jn=a.F(d(-13017),iu.localSh or 0,j)end
if iu.id=='rebuild'and iu.ch==1 and not iu.pend then
e[#e+1]={'b',b4,s.link('fate'),jn}else
e[#e+1]={'b',jn and jn~=''and jn or b4,function()s.go(iu.pend and'story'or'fate')end}end
elseif f.target>0 then
e[#e+1]={'b',d(-13018),s.link('budget'),a.money(b.cash+b.bank)..' / '..a.money(f.target)}
else
e[#e+1]={'b',d(-13019),s.link('legacy'),d(-13020)}end
local d0={b.job and d(-932)or d(-5828),function()a.Work.resetTab();s.go('work')end}local lp=dx(ba and d(-13021)or d(-13022),'home')
local bM,h1=d0,lp
if b.ill or b.inj or b.health<40 then bM=dx(d(-4684),'clinic')elseif a.Law.case(a.W.natOf(c))then bM=dx(d(-13023),'law')elseif b.cash<20 and(not b.job or X.can(X.by.shift))then bM=dx(d(-13024),'gigs')
elseif not ba then bM,h1=lp,d0
elseif b.job and not X.can(X.by.shift)then bM={d(-13025),s.action('shift')[3]}elseif b.stock<3 then bM=dx(d(-13026),'cat','food')elseif b.clean<20 then bM=dx(d(-13027),'cat','rest')end
if bl and bl>0 and bl<10 then h1=dx(d(-13028),'repair',{t=c.id,i=ae.plot})end
e[#e+1]={'g',bM,h1}e[#e+1]={'g',dx(d(-13029),'overview'),dx(d(-13030),'shortcuts')}for B,z in ipairs(b.favs or{})do e[#e+1]=s.action(z)end
e[#e+1]={'bar',d(-457),b.health}e[#e+1]={'bar',d(-13031),b.energy}e[#e+1]={'bar',d(-13032),b.food}e[#e+1]={'bar',d(-13033),b.mood}e[#e+1]={'bar',d(-7197),b.clean}e[#e+1]={'t',a.F(d(-13034),b.stock//2,b.stock,a.money(b.bank))}
e[#e+1]={'g',dx(d(-5779),'week_plan'),dx(d(-7271),'budget')}local IT=ba and not X.can(X.by.sleep_home)and{d(-11660),s.action('sleep_home')[3]}or dx(d(-13035),'home')local l9=dx(d(-13026),'cat','food')
if bM[1]==l9[1]then l9=dx(d(-457),'body')end
e[#e+1]={'g',l9,IT}local Gt=bM==lp or h1==lp
local qK=bM==d0 or h1==d0
e[#e+1]={'g',Gt and dx(d(-3953),'legacy')or dx(d(-13021),'home'),
qK and dx(d(-852),'compare')or dx(d(-932),'work')}end
end
Sim.ov=zOo error('',0)
