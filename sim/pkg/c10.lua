local zOo={}
do
local BW,E,Fe,G0,GM,Gb,J,P,S,U,a,aK,aS,aa,ac,ag,aj,bs,bt,e3,ff,fj,fk,fw,gJ,gy,hX,iG,kx,ld,oK,ro,xd,y,y1,zq=Sim.coldEnv[2597]()
zOo[1]=function(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]if b.mayor==c.id or not y.has(c,'office')or c.gov<ld(c)*2 or not BW(c)then return end
local as=zq(c)[1]if not as then return end
local p=q.towns[as[1]]local B,aA=U.mayor(c)local i,e=aa.pairs(aA)
local k=c.gov//3+a.rnd(P(1,c.gov//3))a.pay({c.id,'gov'},{p.id,'folk'},k,'theft')oK(c)local B,of=U.mayor(c)local h,m=aa.pairs(of)o.fled={n=aA.n,s=aA.s,c=c.id,to=p.id,sum=k,day=q.day}bt({'1pB',
'1pB'},0,y.pair(c),i,e,a.money(k),y.pair(p),h,m)end
zOo[2]=function(o,b)local q=a.st
for z,p in pairs(o.hits)do p.left=p.left-1;if p.left<=0 then o.hits[z]=nil;y.touch(q.towns[z])end end
local p=o.hits[b.town]if p and not p.met and p.left>20 and p.day~=q.day then p.met=true;aj.push('come',{c=b.town})end
if o.plan or q.day<140 or a.rnd(64)>1 then return end
local z=a.rnd(7)==1 and b.town or a.rnd(#q.towns)local c=q.towns[z]if o.hits[z]or y.pop(c)<40 then return end
local g=a.rnd(aK.n)if not y1(c,aK:get(g)[6])then return end
o.plan={k=g,c=z,d=q.day+7+a.rnd(7)}
if z==b.town and a.rnd(3)>1 then aj.push('omen',{c=z})end
end
zOo[3]=function(o,b)local q=a.st
Gb(o)for B,t in ipairs(o.gw)do
if not t.e then
local c=q.towns[t.c]local bx=a.Towns.stateAcc and a.Towns.stateAcc(c)local a3=bs(c,100)//20
if bx and a.st.towns[bx[1]].state>=a3 then a.pay(bx,'world',a3,'works')
elseif c.gov>0 then a.pay({c.id,'gov'},'world',c.gov//20,'works')end
aS(t,(5+fk(c)*2)*(o.hits[t.c]and 3 or 10)//10)end
end
if q.day<o.next then return end
o.next=q.day+420+a.rnd(420)local cw=0
for B,t in ipairs(o.gw)do if not t.e then cw=cw+1 end end
if cw>=3 or#o.gw>=24 then return end
for B=1,6 do
local c=q.towns[a.rnd(5)<=2 and b.town or a.rnd(#q.towns)]local k,g=a.rnd(16),nil
for z in xd:gmatch('%S+')do k=k-1;if k==0 then g=z end end
if gy(c,g)then ff(c,g);return end
end
end
zOo[4]=function(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]local dT=ro(c)<=2 and a.rnd(3)>1
local n,fr=ac(c.id),a.rnd(#c.plots)local f=c.plots[fr]local g=ag.list[f&63]local bU=a.rnd(4)if bU==1 then
if dT and not n.mon and y.pop(c)>=300 and c.gov>bs(c,60)then
n.mon=a.rnd(8)a.pay({c.id,'gov'},'world',bs(c,60),'build')bt({'1pt','1pt'},c.id,y.pair(c),e3:get('mon')[n.mon])elseif not dT and n.mon and a.rnd(4)==1 then
bt({'1pu','1pu'},c.id,y.pair(c),e3:get('mon')[n.mon])
n.mon=nil
end
elseif bU==2 and g and g.cap>0 and y.stageOf(f)==0 and y.ownerOf(f)==0 then
local bk,bL=y.condOf(f),y.fix(c,fr)if dT and bk<=6 and c.folk>=bL*6 then
a.pay({c.id,'folk'},'world',bL*3,'repair')c.plots[fr]=y.setCond(f,bk+3);y.touch(c)
bt({'{1}: {2}','{1}: {2}'},c.id,y.pair(c),e3:get('alive')[1])elseif not dT and bk>=4 then
c.plots[fr]=y.setCond(f,bk-2);y.touch(c)if y.numOf(f)==0 and not(b.home and b.home.town==c.id and b.home.plot==fr)then
y.close(c,fr,'empty')
bt({'{1}: {2}','{1}: {2}'},c.id,y.pair(c),e3:get('alive')[2])end
end
elseif bU==3 and dT and c.id==b.town and y.pop(c)>=600 and aj.waiting()==0 then
local vt=y.find(c,'walk')local g=a.rnd(fk(c)>=3 and 2 or 1)if#vt>1 and a.fresh('gr'..g,8)and aj.push('green',{c=c.id,i=vt[#vt],k=g})then a.fresh('gr'..g,0,true)end
end
end
zOo[5]=function()local b=S()if b.dead then return end
local o=fj()local q=a.st
if o.of then GM(o,o.of,b)end
hX(o,b)for g=#o.trail,1,-1 do
local e=o.trail[g]e.w=e.w-1
if a.rnd(1200)<=e.r*10 then
table.remove(o.trail,g)local c=q.towns[e.c]oK(c)bt({'1pv','1pv'},0,y.pair(c))iG('bribe',e.c,e.s,{'1pw','1pw'})
elseif e.w<=0 then table.remove(o.trail,g)end
end
Fe(o,b)gJ(o,b)fw(o,b)if a.rnd(50)==1 then G0(o,b)end
local hh=o.hunt
if hh and hh[2]>0 and not b.jail then
local bn=J.natOf(E.town())if bn~=hh[1]then
if q.day>=hh[3]and aj.push('hunt',{c=b.town,s=hh[2]})then hh[3]=q.day+45 end
elseif not a.Law then
local k=kx()bt({'1px','1px'},0,a.money(k))end
end
end
end
do
local M,P,a,c4,jH=Sim.coldEnv[2599]()
zOo[6]=function(c,b)if not b or b.dead or b.jail or b.army or b.town~=c.id or b.cash<500 then return end
local cC=jH(c)local i5=cC and cC.safe or 5
local a9=i5>=8 and 2 or(9-i5)*(9-i5)*2
if b.traits and b.traits.wary then a9=a9//2 end
a9=a9*(a.Rules and a.Rules.pct(c,'crime')or 100)//100
if a.rnd(1000)>a9 then return end
local O=c4:get('theft')
local g=b.home and b.home.town==c.id and a.rnd(3)or(a.rnd(2)==1 and 1 or 3)local N=M(b.cash,P(500,b.cash*(5+a.rnd(15))//100))a.pay('hero',{c.id,'folk'},N,'theft')a.news(O[g],c.id,a.money(N))if a.Body then a.Body.stop=a.F(a.T(O[g]),a.money(N));if a.Body.lived then a.Body.lived('robbed')end end
end
end
do
local E,J,Jg,M,P,R,a,aS,ai,aj,b5,cT,cz,dc,fz,hL,iG,kG,ky,tG,to,y=Sim.coldEnv[2600]()
zOo[7]=function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local A=dc()local _=q.day
local bn=J.natOf(E.town())if A.pen then
b5(fz(),A.pen,'pension')if not A.pen1 then A.pen1=true;aS('pension_first')end
end
if E.age()>=65 and not cz('blind')and ai(4000)==1 then
A.cat=true
a.news({'260','260'},0)kG.give('blind')end
local x=A.f
if x then
b5(fz(x.nat),y.wage(q.towns[x.town]or E.town(),to[x.r]),'army')
if not x.war and b.town~=x.town and J.natOf(E.town())~=x.nat then
hL()a.news({'261','261'},0)end
end
local r=tG(x and x.nat or bn)if r then
if x then
if not x.war and not x.call and aj.waiting()==0 then x.call=true;aS('army_call')end
elseif r.run then
if _>=r.run then
r.run=nil
if bn~=r.side then
r.gone=true
a.news({'262','262'},0)
else iG('dodge');aS('patrol')end
end
elseif r.gone then
if bn==r.side and ai(3)==1 then r.gone=nil;iG('dodge');aS('patrol')end
elseif not r.called and b.sex~=2 and not b.jail and not b.mayor and E.age()>=18 and E.age()<=40 and aj.waiting()==0 and ai(8)==1 then
aj.push('draft',{})end
elseif A.w and not ky()then
r,A.w=A.w,nil
local B5=r.tilt+a.hash(q.seed,r.at,r.d0,7)%41-20
local gI,hN=B5>=0 and r.a or r.b,B5>=0 and r.b or r.a
if r.b>0 then
local i,e=fz(hN),fz(gI)local N=P(0,q.towns[i[1]].gov)//20
if N>0 and i[1]~=e[1]then a.pay(i,e,N,'war')end
cT({'263','263'},J.NATIONS[(gI+q.seed)%#J.NATIONS+1])end
if x and x.war then x.over=true end
end
if A.rw>=3 and _-A.rlast<=40 and not b.army and not b.jail and aj.waiting()==0 and ai(9)==1 then
local N=M((15+A.rw*4)*R,P(0,E.town().folk//4))if N>0 then aS('ring_fix',{c=N})end
end
local e=q.band
if e then Jg(b,e)end
end
end
do
local P,a,e3,h2,y=Sim.coldEnv[2601]()
zOo[8]=function()local q=a.st
if not q or not q.towns then return end
local X=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if c.rul then
local ap,dt=0,0
for z,_ in pairs(c.rul)do
local u=e3[h2[z]]if u then
ap=ap+u[10]local ea=(q.day-_)//7
dt=dt+(ea<12 and u[8]or ea<52 and u[8]//2 or 0)end
end
local N=y.pop(c)*(ap<0 and-ap or ap)//100
if N>0 then
if ap>0 then a.pay({c.id,'gov'},{c.id,'folk'},math.min(N,P(0,c.gov)),'rules')
else a.pay({c.id,'biz'},{c.id,'gov'},math.min(N,P(0,c.biz)),'rules')end
end
if X and X.c==c.id and dt~=0 then X.acc=(X.acc or 0)+dt end
end
end
end
end
do
local E,Hi,J,M,R,W,_,a,aS,aa,ad,ag,ai,aj,ak,b2,bt,e5,eN,fw,g_,mp,nK,qS,qY,rq=Sim.coldEnv[2604]()
zOo[9]=function()local c=E.town()for j=1,#c.plots do
local f=c.plots[j]if f>>16&3==2 and f&63>0 and ag.list[f&63].cap==0 then return j,ag.list[f&63]end
end
end
zOo[10]=function(K,i)i.key=K;return aj.push('tie'..#ak:get(K).o,i)end
zOo[11]=function(c,b)local u,f,v=c.e,g_('e'),_()if c.eh and v>=c.eh[2]and not fw(u)then
local h=c.eh
local i={f=false,n=ai(12),s=h[3],age=26,c=b.town}
c.eh=nil
qY('e',i,{45,'blood',h[1]},2)i.m=b2(c.e)return aS(9,i)end
if not fw(u)then
if u and u.st~='dead'and u.st~='shot'and f and v>=(c.ea or 0)and ai(4)==1 then c.ea=v+700+ai(500);return aS(25,mp(u,f))end
local a5=E.age()if v<c.en or a5<18 or a5>=68 then return end
local ax={4,5,6}if b.job and(b.job.wn or 0)>=6 then ax[4],ax[5]=3,3 end
if e5()then ax[#ax+1]=7;ax[#ax+1]=7 end
for B,p in ipairs(b.pp)do if p.mate then ax[#ax+1]=8 end end
if aS(a.Self.choose(ax,'clash'),{f=ai(3)==1,n=ai(12),s=ai(16),age=W(a5-4+ai(9),17,60),c=b.town})then c.en=v+260+ai(200)end
return
end
if not f then f=eN(u,15,'e',u.p);f.age=qS(u)end
if(u.away or 0)>v or(u.quiet or 0)>v then return end
local i=mp(u,f)local es=a.st.civ and a.st.civ.camp
if es and es.c==b.town and u.p=='power'and u.voted~=es.day then u.voted=es.day;return aS(18,i)end
if u.news then u.news=nil;i.m=b2(u);return aS(9,i)end
if v<u.nx or J.natOf(a.st.towns[f.town])~=J.natOf(E.town())then return end
u.nx=v+280+ai(220)-u.h
local j9=a.st.fam
for j,eu in ipairs(j9 and not u.kin and j9.kids or{})do
if a.Family.kidAge(eu)>=19 and not eu.away and ai(3)==1 then u.kin=1;i.m,i.k=(aa.pairs({f=eu.f,n=eu.n,s=1})),j;return aS(24,i)end
end
if u.h<=18 then return aS(23,i)end
if u.r==4 and u.h>=60 and v-u.b>=4000 and not u.fin then u.fin=1;u.used={};return aS(26,i)end
if u.weak then u.weak=nil;i.v=nK(8,12);i.m=i.v;return aS(22,i)end
local ax=Hi(u,b)if not ax[1]then u.used={};u.nx=v+700+ai(400);return aS(u.h>=50 and 26 or 23,i)end
local g=a.Self.choose(ax,'en')u.used[g]=(u.used[g]or 0)+1
bt(u,ak:get(g).t)i.v=(g==13 or g==17)and nK(3,8)or g==15 and nK(5,20)or nil
i.m=i.v
return aS(g,i)end
zOo[12]=function(c,b)local x,f,v=c.f,g_('f'),_()if c.fl then local i=c.fl;c.fl=nil;return aS(44,i)end
if x and not x.st and not f then rq()end
if not x or x.st=='dead'then
local a5=E.age()if v>=c.fn and a5>=17 and a5<(x and 45 or 62)and aS(({29,30,31})[ai(3)],{f=ai(2)==1,n=ai(12),s=ai(16),age=W(a5-3+ai(5),16,70),c=b.town})then c.fn=v+200 end
return
end
if not f then return end
x.cl=f.rel
local i,K=mp(x,f),nil
if x.st then
if v>=c.fn and(x.far or 0)<3 then x.far,c.fn,i.v,i.m=(x.far or 0)+1,v+1500,20*R,20*R;return aS(40,i)end
return
end
if f.rel>=35 and v-(x.aid or-999)>420 then
if b.cash<8*R and not x.me then K=36;i.v=(10+10*x.r)*R;i.m=i.v
elseif b.health<35 and f.town==b.town then K=37 end
if K then x.aid=v;bt(x,ak:get(K).t);return aS(K,i)end
end
if x.me and v>=(x.md or 0)then x.md,i.v,i.m=v+200,x.me,x.me;return aS(39,i)end
if v<c.fn or f.town~=b.town then return end
x.told=(x.told or 0)+1
c.fn=v+200+ai(240)+M(x.told,18)*24
local ax={}if x.r<4 then ad(ax,x,32,3,2)end
for B,p in ipairs(b.pp)do if(p.mate or 0)>=2 and v-x.b>1400 then ad(ax,x,33,1,1)end end
for j,eu in ipairs(a.st.fam and a.st.fam.kids or{})do if a.Family.kidAge(eu)<12 then ad(ax,x,34,4,1);i.k=i.k or j end end
if fw(c.e)and c.e.h>=30 then ad(ax,x,38,3,1)end
if E.age()>=58 then ad(ax,x,41,4,2)end
K=ax[1]and ax[ai(#ax)]if K and aS(K,i)then x.used[K]=(x.used[K]or 0)+1;bt(x,ak:get(K).t)end
end
end
do
local D_,E,E5,EV,G,M,P,R,a,a3,aS,ag,aj,ak,bt,d,dw,n7,nG,pR,tB,ut=Sim.coldEnv[2605]()
zOo[13]=function(H,b)local q=a.st
local _,m,x=q.day,a.year(),H.heads[#H.heads]if b.jail and H.will then H.will.bad=true end
if b.jail or b.army or aj.waiting()>0 then return end
local i,r,z=x and{n=x.n,f=x.f},H.will,nil
if not x then
elseif H.due and _>=H.due then
local k=b.cash//R*3
local l=k>=100000 and 10000 or k>=10000 and 1000 or 100
i.v=P(2000,M(1000000,(k+l//2)//l*l))*R
if aS('dy_will',i)then H.due=nil end
return
elseif H.r2 and _>=H.r2 then if aS('dy_relic',i)then H.r2=nil end return
elseif r and(r.k=='rich'and b.cash+b.bank>=r.n or r.k=='fame'and(b.fame and b.fame[b.town]or 0)>=r.n or r.k=='pure'and not r.bad and m>=r.by)then
if aS('dy_done',i)then H.will=nil;bt({'2ST','2ST'})end
return
elseif r and(r.bad or m>r.by)then if aS('dy_fail',i)then H.will=nil end return end
if _-b.day0<150 or a.hash(q.seed,_,93)%6>0 then return end
local F={}
if x and _-(H.fd or-999)>500 then
for g in('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+')do if not H.used[g]then F[#F+1]=g end end
end
if F[1]then
z=F[a.rnd(#F)]i.v=a3({0,30,12,2500})if z=='dy_cousin'or z=='dy_rumble'then
local n=a.rnd(384)
i.f,i.n=n%2==0,pR({sex=n%2+1,n=n%12+1,s=n//12%16+1})end
if aS(z,i)then H.fd,H.used[z]=_,1 end
return
end
if _-(H.wd or-999)<=420 then return end
for j,u in ipairs(H.tr or{})do
if(H.used['t'..j]or 0)<2 then
for g in(m<u.b and'wo_seer'or m<u.d and''or D_[u.k]..(m-u.d<55 and m-u.d>=3 and'wo_old 'or'')..'wo_ghost'):gmatch('%S+')do
if not H.used[g]and(g~='wo_work'or u.w)then F[#F+1]=g;F[#F+1]=j end
end
end
end
if not F[1]then return end
local n=a.rnd(#F//2)*2
z,n=F[n-1],F[n]local u=H.tr[n]if aS(z,{n=u.n,f=u.f,v=z=='wo_chest'and(90+a.rnd(200))*R or a3({0,20,6,300}),w=z=='wo_work'and u.w or nil,sr=z=='wo_seer'or nil})then
H.wd,H.used[z],H.used['t'..n]=_,1,(H.used['t'..n]or 0)+1
bt({'2SU','2SU'},u.n)end
end
zOo[14]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H=dw()local A=H.m
A.top,A.fame,A.cell,A.mayor=P(A.top or 0,b.cash+b.bank),P(A.fame or 0,ut(b)),(A.cell or 0)+(b.jail and 1 or 0),A.mayor or b.mayor and true
H.dirty=H.dirty or b.jail and true
local n=H.dk and not H.ds and E5(H,b)if n or n==false and not H.ds then
local v,l=ak:get(22)[H.dk],ag().stars
H.ds=n and 2 or 1
if n then
l[v[1]]=(l[v[1]]or 0)+1
n7()a.Self.fame(b.town,8)bt({'2SV','2SV'},v[2])
end
a.note(n and d(-10016)..G(v[2])..d(-10017)or d(-10018)..'. '..G(v[2])..d(-10019))
end
for B,z in ipairs(H.al)do
local i=not H.ad[z]and nG(z)if i and tB(i,H,b)>=100 then
H.ad[z]=a.year()bt({'2Sa','2Sa'},i[2],E.STATS[i[4]][1])
end
end
EV(H,b)end
end
do
local E,M,P,a,a3,aI,aS,ai,aj,ak,bD,bt,dw,hY=Sim.coldEnv[2606]()
zOo[15]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H,bC=dw(),q.day
local v,D,h=H.d,H.o,H.z
if(D.left or 0)>0 then D.left=D.left-1;a.pay('world','hero',D.inc,'royalty')end
if b.jail or b.army or q.way then return end
if v and(v.st or 0)>1 then E.fx({mood=v.st==3 and 3 or 1})end
if v and v.st then v=nil end
local dj=aj.waiting()==0
if not v then
if dj and not H.d and not H.ask and E.age()>=17 and bC-b.day0>=60 then H.ask=true;aS(40,{})end
else
local r=ak:get(v.k)if v.auto and b.energy>=40 then aI(4,1,true)end
if r.last and E.age()>r.last then v.q,v.ch=P(0,v.q-40),4;aI(13)elseif bC-v.since>1680+(v.ch==1 and 336 or 0)then if dj then aS(41,{m=r.t})end
else aI(5)end
end
if D.k and not D.fin then
local r=ak:get(42+D.k)
if D.auto and not D.turn and bC-(D.did or-99)>=7 and b.energy>=45 then E.fx({energy=-10});aI(16,4+hY(r)//40,ai(3)==1 and 1 or 0)end
if D.turn and bC>=D.turn and aj.waiting()==0 then
local i,f={m=r.t,v=D.st==4 and a3(50,250,20000)or a3(5,15,1500)},bD(ai(2)==1)
if D.st==3 then i.f,i.n,i.s,i.age=f.f,f.n,f.s,f.age end
if aS(48+D.st,i)then
if D.st<5 then D.st,D.pr,D.turn=D.st+1,0,nil else D.turn=bC+200 end
end
end
end
if h.none or h.fin or aj.waiting()>0 then return end
if not h.k then
if bC>=(h.w or 0)then
local g,z2=ai(4),false
for B,p in ipairs(b.pp)do if p.kin==1 then z2=true end end
if g==1 and not z2 or g==4 and not b.noKin then g=b.noKin and 4 or 1+ai(2)end
h.k,h.n,h.q,h.p,h.nx=g,0,0,bD(g==1 or g==3 and b.sex==2,(g==1 or g==4)and 20 or 0),bC+250+ai(300)bt(11,ak:get(53+g).t)end
return
end
if h.n==4 then h.n=3 end
if bC>=h.nx then
local w,f=h.k==4 and(h.n>=3 and 900+ai(12)*100 or 10+ai(20))*40 or nil,h.p
if aS(55+h.k*4+M(h.n,3),{f=f.f,n=f.n,s=f.s,age=f.age,v=w,m=w})then h.n,h.nx=h.n+1,bC+420+ai(500)end
end
end
end
do
local BG,E,P,R,a,a3,aS,aa,ai,aj,dX,dw,hH,lD,up=Sim.coldEnv[2607]()
zOo[16]=function(pM)local n=ai(100000);return{n=n%12+1,s=n//12%16+1,f=not pM and n//192%2==1}end
zOo[17]=function(g,i)local m=g=='ax_old'and 2 or(g:find('^[ar][xn]_')or g=='tl_tax'or g=='tl_warn'or g=='tl_sick')and 5
if m and not a.fresh(g,m)then return false end
i.k=BG(g)if not aj.push('echo',i)then return false end
if m then a.fresh(g,0,true)end
dw().last=a.st.day
return true
end
zOo[18]=function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 then return end
local H,_,m,a5=dw(),q.day,a.year(),E.age()local dW=_-H.last
local u=hH()if u[9]~=0 and ai(2)==1 then E.fx({mood=u[9]})end
local L=H.lend
if L and _>=L.d then
local o=up(L.e)or u
local CG=ai(100)<=o[7]local w=CG and L.v*o[8]//10 or L.v
if aS(CG and'er_pay'or'er_lost',{v=w,m=a.money(w),e=L.e})then H.lend=nil end
return
end
if H.e~=u.i then
if H.e or m<=u[2]+2 or _-b.day0>=370 or ai(6)==1 then
if dW>=7 and aS('er_'..u[1],{})then
H.e,H.ed=u.i,_
local c=dX('er_'..u[1]).t
a.Press.note('event',{'2y5','2y5'},0,{c[1],c[2]})end
return
end
elseif not H.done[u[1]]and not L and _-(H.ed or 0)>220 and dW>=28 and ai(30)==1 then
local k=a3({12,15,8000})if aS('ea_'..u[1],{v=k,m=a.money(k)})then H.done[u[1]]=1 end
return
end
local hF=q.civ
local es=hF and hF.camp
if es and H.vt~=es.day and b.town==es.c then
H.vt=es.day
local ax={}if hF.of and hF.of.took>0 then ax[1]='ec_ledger'end
if b.traits and b.traits.record or q.law and q.law.terms>0 then ax[#ax+1]='ec_theft'end
if ax[1]and aS(ax[ai(#ax)],lD())then return end
end
for j,h in ipairs(H.due)do
if _>=h.d then
if h.j and not b.job then h.d=_+168;h.w=(h.w or 0)+1;if h.w>12 then table.remove(H.due,j)end;return end
local i,y8={n=h.n,s=h.s,f=h.f,m=h.y},h.k:find('^fk')if y8 then i.v=a3({5,60,4000});i.m=a.money(i.v)end
if aS(h.k,i)then
table.remove(H.due,j);H.sown[h.k]=1
local c=dX(h.k).t
if not y8 then a.Press.note('life',{'2y6','2y6'},0,{c[1],c[2]},h.y)end
end
return
end
end
if H.doc and _>=(H.dd or 0)then
H.dd=_+336
if b.health<85 or b.ill then
b.ill=nil;E.fx({health=20})a.news({'2y7','2y7'},0,aa.pairs({n=H.doc[1],s=H.doc[2],f=H.doc[3]}))end
end
if _>=H.nx then
H.nx=_+240+ai(280)
local ax={}for g,ev,fb in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not H.sown[g]and(g~='sd_share'or m>=1912)and a5>=tonumber(ev)and a5<=tonumber(fb)then ax[#ax+1]=g end end
local g=ax[1]and ax[ai(#ax)]if g and aS(g,lD())then H.sown[g]=1;return end
end
if dW<24 then return end
local r=H.w
if not r and not H.wrote and a5>=16 and a5<=34 and _-b.day0>=56 and ai(8)==1 then
if aS('le_write',{})then H.wrote=1 end
return
end
if r and m>=r.y then
local Y,g=false,r.k
if g=='rich'then Y=b.cash+b.bank>=3000*R or b.home and b.home.own and b.cash>=800*R
elseif g=='love'then
local x=q.ties and q.ties.f
Y=q.fam and#q.fam.kids>0 or x and not x.st and(x.cl or 0)>=40
for B,f in ipairs(b.pp)do Y=Y or f.mate end
elseif g=='road'then local k=0;for B in pairs(b.seen or{})do k=k+1 end;Y=k>=8
else Y=not(b.traits and b.traits.record or a.Body.has('hard')or q.law and q.law.terms>0)end
if aS(Y and'le_yes'or'le_no',{q=g})then H.w,H.w0=nil,r end
return
end
local k,L=0,{}for B in pairs(H.did)do k=k+1 end
if k<3 and a5>=19 and a5<=62 and _-(H.fd or-9999)>=2030 and _-b.day0>=370 and ai(20)==1 then
for g in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not H.did[g]and(b.cash>=60*R or g~='fk_fire'and g~='fk_card')then L[#L+1]=g end end
local g=a.Self.choose(L)local i=lD()i.v=g=='fk_fire'and P(40*R,b.cash//10*7)or g=='fk_card'and P(30*R,b.cash//10*6)or a3(g=='fk_sign'and{60,200,15000}or{15,80,3000})i.m=a.money(i.v)if aS(g,i)then H.did[g],H.fd=m,_ end
end
end
zOo[19]=function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
if b.pens then a.pay('world','hero',b.pens,'pension')end
local C,H=b.job,dw()if not C or b.jail or b.army or q.way or C.town~=b.town or b.mayor or(C.wks or 0)<10 or q.day-(H.ax or 0)<150 or aj.waiting()>0 then return end
local n,a5=ai(1000),E.age()local r=a.Town.at(q.towns[C.town],C.plot)local aN,Ae=r and not r.pub,r and r.cat=='prod'local g=a5>=63 and not b.pens and n<=60 and'ax_old'or n<=6 and aN and'ax_rum'or n<=11 and aN and C.tier>=2 and'ax_son'or n<=16 and Ae and a.year()>=1880 and C.tier<=2 and'ax_mach'or n<=24 and b.skill>=40 and aN and'ax_poach'or n<=34 and Ae and b.skill<12*C.tier and'ax_weak'or n<=40 and'ax_cut'
if g and aS(g,{})then H.ax=q.day end
end
end
do
local E,S,a,a7,aj,bM,kH,qP=Sim.coldEnv[2608]()
zOo[20]=function()local b,_=S(),a.st.day
if _<(b.agn or 0)then return end
local a5=E.age()
local t=a5>=65 and 2 or a5>=50 and 1 or 0
local bu,ax=b.ag or{},{}b.agn=_+150+a.rnd(200)for j=t*kH+1,t*kH+kH do if not bu[j]then ax[#ax+1]=j end end
local j=ax[1]and ax[a.rnd(#ax)]if j and a.Echo.push('ag_'..j,{m=a5})then b.ag=bu;bu[j]=1 end
end
zOo[21]=function()
local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or q.way or aj.waiting()>0 or E.age()<qP[1]then return end
if not bM.later()and not(q.story and q.story.pend and not q.story.off)then a7()end
end
end
do
local E,M,P,R,a,aB,ai,aj,b5,eo,hz,iQ,lT,pi=Sim.coldEnv[2609]()
zOo[22]=function(k,Q,z)k=M(k,P(0,a.st.hero.cash))if k<=0 then return 0 end
aB('hero',{z or E.town().id,Q or'folk'},k,'crime')return k
end
zOo[23]=function()local l,b,v=a.st.sw,a.st.hero,a.st.day
if not l or b.dead then return end
local c,ju,N,k,cO=E.town(),b.jail,0,#l.g,0
for g,w in pairs(l.ht)do w=w-(g==a.W.natOf(c)and 3 or 8);l.ht[g]=w>0 and w or nil end
for z,w in pairs(l.tf)do
N=N+eo(iQ(z,w),'biz',z)if ju or k==0 or b.town~=z then w=w-(k>0 and v%14<7 and 0 or 1)elseif w>=100 then w=101 end
l.tf[z]=w>0 and M(100,w)or nil
end
if not ju then for B,A in ipairs(l.g)do cO=cO+(3+A.s//8)*R end end
k=b5(cO)l.inc=N-cO
for g=#l.g,1,-1 do
local A=l.g[g]A.l=M(100,A.l+(l.inc>0 and 1 or-2)-(ju and 1 or 0)-(k<cO and 20 or 0))if A.l<=15 then
table.remove(l.g,g)
local A4=ai(3)==1
if A4 then a.Law.open(A.c or c.id,'tip',60*R,0,5)end
pi(A4 and{'32u','32u'}or{'32v','32v'},hz:get(3)[A.n])
end
end
if not ju and lT()>=55 and ai(100)<=lT()-45 then
a.Law.crime('banditry',c.id,0,true);lT(-30)pi({'32w','32w'})elseif not ju and l.r>=10 and ai(18)==1 then aj.push('sw2',{k=10})end
if l.rk>=2 and not ju then eo(({12,30,70})[l.rk-1]*R,'biz',l.oc)end
end
end
do
local GW,IV,a,ac,bj,cA,kp,ml,nx,ok,qn=Sim.coldEnv[2610]()
zOo[24]=function()local m=a.year();return(m>=1914 and 3 or 0)+(m>=1940 and 4 or 0)end
zOo[25]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
local bP=q.day//7
if c.big then
c.bq=c.bq or{}for B,u in ipairs(ml)do
local z=u[1]if c.big[z]then c.bq[z]=cA({c.id,'gov'},c.gov,qn(c,u)//1500,c,c.bq[z],bP)end
end
end
local ec=c.bw
if ec then
if c.gov>=ec[3]then
a.pay({c.id,'gov'},{c.id,'folk'},ec[3],'works')
ec[2]=ec[2]-1
if ec[2]<=0 then IV(c)end
end
end
if c.cap then
local k=kp(c)local n=ac(k)local o=n.c
local bx=bj.stateAcc(c)n.q=n.q or{}for B,u in ipairs(nx)do
local z=u[1]if n.d[z]and u[3]>0 then n.q[z]=cA(bx,c.state,ok(k)*u[3]*100//1500,c,n.q[z],bP)end
end
if o and c.state>=o[3]then
local Z=q.towns[o[4]or c.id]or c
a.pay(bx,{Z.id,'folk'},o[3],'works')o[2]=o[2]-1
if o[2]<=0 then GW(k,n)end
end
local an=bj.people(c)*3000+30000000
if c.state>an then a.pay(bx,'world',c.state-an,'reserve')end
end
end
end
end
do
local a,aK,b9,bx,hD,lb,y=Sim.coldEnv[2611]()
zOo[26]=function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
if c.rp then
for j,n in pairs(c.rp)do
local g,f=y.at(c,j)local bk=f and y.condOf(f)or 0
local o=hD(c)[n[3]]or hD(c)[2]local x=aK:get(o.k)local aA=n[4]==1 and'hero'or'gov'if not g or bk==0 or bk>=n[1]or y.stageOf(f)==1 or aA=='hero'and y.ownerOf(f)~=2 then c.rp[j]=nil
else
local aB=y.fix(c,j)*x[3]//100*(100-(n[5]or 0))//100//x[4]
if lb(c,aA)>=aB then
a.pay(bx(c,aA),{c.id,'folk'},aB,'repair')n[2]=n[2]+1
if n[2]==1 and not n[6]and b9.late(o)then n[2]=0;n[6]=1 end
if n[2]>=x[4]then
n[2]=0
local bC=bk+1
if bC>=n[1]then
c.rp[j]=nil
local sA=b9.skimp(o)local ie=a.People.name(o)
if sA then bC=bk;a.news({'35H','35H'},c.id,{ie,ie},g.name,bC)else a.news({'35I','35I'},c.id,g.name,bC)end
b9.done(o,n[6],sA)end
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
local J,W,a,bg,y=Sim.coldEnv[2612]()
zOo[27]=function()local q=a.st
if not(q and q.towns and a.Towns and a.Towns.outbreak)then return end
local m=a.year()for B,i in ipairs(q.towns)do
local n=q.tl and q.tl[i.id]
if n and n.sick and n.sick>=2 then
for B,e in ipairs(q.towns)do
local l3=q.tl and q.tl[e.id]if e~=i and not(l3 and(l3.sick or l3.sy==m))and y.pop(e)>=30 then
local v=J.dist(i.cells[1],e.cells[1])local i0=y.rail(i)and y.rail(e)if v*J.KM<=40 or i0 and v*J.KM<=120 then
local cC=a.Civic and a.Civic.scales and a.Civic.scales(e)local FT=cC and(cC.care or 4)+(cC.clean or 5)or 9
local a9=W(130-FT*6,15,130)//(1+v//(i0 and 8 or 4))if bg(q.seed,q.day,i.id*97+e.id,9802)%1000<a9 then a.Towns.outbreak(e,n.sk,i)end
end
end
end
end
end
end
end
do
local Cr,G,I,I0,U,a,aj,bD,gN,s_=Sim.coldEnv[2618]()
zOo[28]=function(b)
local C=b.job
if C and C.town==b.town and G.isOpen(a.Hero.town(),C.plot)then return C.plot end
end
zOo[29]=function(g,b)local c=a.Hero.town()local dK=a.st.fam and a.st.fam.kids or{}if g=='mill'then
local j=s_(b)local z=j and G.at(c,j).id
if z=='plant'or z=='workshop'or z=='factory'then return true,nil,j end
elseif g=='family'or g=='kids'then
local bV=0
for B,e8 in ipairs(dK)do if not e8.away and a.Family.age(e8)>=5 then bV=bV+1 end end
return g=='kids'and bV>=2 or g=='family'and bV>0 and b.job~=nil
elseif g=='bank'then return b.bank>0
elseif g=='estate'then return a.st.fam and a.st.fam.gen>1
elseif g=='charge'then return s_(b)and(a.Self.is('record')or#(b.sec or{})>0 or a.Rep.get('workers')<0)elseif g=='graft'then return a.Self.is('mayor')or U.sk('law')>=10 or a.Self.trail('honest')>=2
elseif g=='lost'then return not b.noKin
elseif g=='firm'then
for j,f in ipairs(c.plots)do if G.ownerOf(f)==2 and G.isOpen(c,j)and G.at(c,j).jobs>0 then return true,nil,j end end
elseif g=='fever'then return b.ill or U.sk('med')>0 or a.st.day>=336
elseif g=='vet'then return a.Self.is('veteran')elseif g=='pupil'then return s_(b)and(b.skill>=20 or b.job.tier>=2)
elseif g=='vote'then return a.Self.is('mayor')or(b.fame and b.fame[b.town]or 0)>=12 or U.sk('speech')>=10
elseif g=='name'then return a.Self.is('notorious')or a.Rep.get('police')<0 or a.Self.trail('crook')>=2
elseif g=='enemy'then
for B,f in ipairs(b.pp)do if f.town==b.town and f.rs and f.rs.rs>=25 then return true,f end end
end
end
zOo[30]=function(i)local c=a.st.towns[i.town]if i.uid and not bD(i.uid)then return false end
if i.plot then
if not G.isOpen(c,i.plot)or G.at(c,i.plot).id~=i.kind then return false end
if i.firm then return G.ownerOf(c.plots[i.plot])==2 end
return s_(a.st.hero)==i.plot and i.town==a.st.hero.town
end
return true
end
zOo[31]=function()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or aj.waiting()>0 then return end
local i=b.arc
if not i then
if v<(b.nextArc or(b.day0 or 0)+84)then return end
local ff=a.hash(a.st.seed,v,311)%I.list.n
for bL=1,I.list.n do
local j=(ff+bL-1)%I.list.n+1
if not(b.chapters and b.chapters[j])then
local u=I.list:get(j)local nj,f,bq=I0(u[1],b)
if nj then
i={id=j,stage=1,score=0,due=v,town=b.town,uid=f and a.Memory.id(f),plot=bq,kind=bq and G.at(a.Hero.town(),bq).id,firm=u[1]=='firm'}b.arc=i
break
end
end
end
if not i then b.nextArc=v+84;return end
end
if v<i.due then return end
if v>i.due+84 or not Cr(i)then
a.news({'3BC','3BC'},i.town,I.list:get(i.id)[5])gN(b,i,4);return
end
if i.town==b.town then aj.push('chapter',{id=i.id,stage=i.stage,score=i.score,uid=i.uid,route=i.route})end
end
end
do
local a,aZ,c3,rN,ul=Sim.coldEnv[2623]()
zOo[32]=function()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or not b.living or b.billed==v then return end
b.billed,b.skipped,b.spent,b.unpaidLiving=v,0,0,nil
for j in ipairs(rN)do
local k=b.living[j]or 0
if k>0 and ul(b,j)then
local N=c3(j,k)if b.cash-N<(b.plan and b.plan.floor or 0)then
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
local G,GY,I,M,a,aK,aX,aa,bt=Sim.coldEnv[2624]()
zOo[33]=function()local q,b=a.st,a.st.hero
for B,f in ipairs(b.pp)do
local A=I.last(f)if A and not A.u and q.day-A.d>=28 then
if A.k=='refuse'then
if f.rel>=50 then A.u='peace';f.rel=math.min(100,f.rel+5)elseif not A.cold then A.cold=true;f.rel=math.max(0,f.rel-8)end
elseif aK[A.k]and aK[A.k][3].gr and not b.job and not b.hasRec and not b.mayor and not b.jail and not b.army and f.work>0
and f.rel>=10 and G.isOpen(q.towns[f.town],f.work)then
b.hasRec,A.u=true,'ref'f.rel=math.min(100,f.rel+6)bt({'3EB',
'3EB'},0,aa.full(f),q.y0+A.d//336,G.pair(q.towns[f.town]))end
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
bt({'3EC','3EC'},0,aa.full(f),f.f and'а'or'',aX(A.k),G.at(c,f.work).name)
elseif GY(b)and A.w>=60 and c.folk>=50 then
A.u=true
local k=M(2000,(c.folk or 0)//50)if k>0 then a.pay({c.id,'folk'},'hero',k,'gift');bt({'3ED','3ED'},0,aa.full(f),a.money(k))end
elseif b.ill and f.town==b.town and f.work>0 and a.Rep.at(c,f.work)=='med'and a.Hero.medicate(b,5)then
A.u=true
bt({'3EE','3EE'},0,aa.full(f))end
elseif x.rs>=40 and x.rs>x.gr and A.w>=60 and(A.k=='betray'or A.k=='wronged'or A.k=='threat'or A.k=='refuse')then
A.u=true
a.Self.fame(f.town,-4)local t=a.Rep.at(c,f.work)if t then a.Rep.add(t,-6,true)end
bt({'3EF','3EF'},0,aa.full(f),G.pair(c))end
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
local a,aj,ed,u_,vD=Sim.coldEnv[2629]()
zOo[35]=function()vD()local q,b=a.st,a.st.hero
if not b or b.dead then return end
if q.day%28>=7 then return end
local vV=b.sec or{}for j=#vV,1,-1 do
local l=vV[j]if not l.pub then
local f=ed(l.w)if l.w and not f then l.w=nil end
if f then
local x=a.Memory.feel(f)if(x.rs>=30 or x.tr<20)and x.fe<40 and a.rnd(6)==1 and aj.waiting()==0 then aj.push('secret',{i=j});break end
else
local a9=80
for B,p in ipairs(b.pp)do if p.town==l.t and p.rs and p.rs.rs>=40 then a9=40 end end
if a.rnd(a9)==1 then u_(l)elseif q.day-l.d>3360 then table.remove(vV,j)end
end
end
end
end
end
do
local a,ah,aj=Sim.coldEnv[2631]()
zOo[36]=function(B1)
local b,q=a.st.hero,a.st
if not q.fam or b.dead or b.army or b.jail or q.way or aj.waiting()>0 or(b.nextBills or 0)>q.day then return end
local ap=a.px(450)if b.cash<ap or b.cash>=2*ap then return end
for B,f in ipairs(b.pp)do
if(f.kin==1 or f.kin==2)and(B1==f or not B1 and f.sick)and f.town==b.town then
for j,g in ipairs(q.fam.kids)do
if not g.away and ah.age(g)>=7 and ah.age(g)<18 then
if aj.push('twoBills',{uid=a.Memory.id(f),child=j,cost=ap})then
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
local EM,I,Iu,a,aZ,dE,gy=Sim.coldEnv[2634]()
zOo[37]=function(b)return b.home and b.home.town==b.town and a.Town.isOpen(aZ.town(),b.home.plot)end
zOo[38]=function(b,_)local w=dE(b)local al,an=nil,0
for t,ci in ipairs(Iu)do
local a5=_-(w.last[t]or(b.day0-ci))if a5>=ci then
local bG=math.min(300,a5*100//ci)+a.hash(a.st.seed,_,t)%80
if t==3 and(b.stress or 0)>50 or t==5 and a.Self.trail('crook')>=3 or t==6 and b.mayor then bG=bG+60 end
if bG>an then
local z=EM(t,b,w,_)if z then al,an=z,bG end
end
end
end
return al
end
zOo[39]=function(z)local b,q=a.st.hero,a.st
if not z or z<1 or z>I.deck.n or b.dead or b.army or b.jail or q.way or a.Scene.waiting()>0 then return end
local qi=gy(z,b)
if not qi then return end
local w=dE(b)if#w.wait>=8 and I.deck:get(z)[5]then return end
local i={id=z,town=b.town}if type(qi)=='table'then i.uid=a.Memory.id(qi)elseif z>=141 and z<=160 then i.kid,i.born=qi,q.fam.kids[qi].b end
if not a.Scene.push('incident',i)then return end
if w.seen[z]then w.rep=q.day end
w.seen[z],w.last[I.category(z)]=q.day,q.day
return true
end
end
do
local E,a,aU,aj,y=Sim.coldEnv[2636]()
zOo[40]=function()local function sU(b)local q=a.st
b.tw=b.tw or{}local r=b.tw[b.town]if not r then r={0,q.day};b.tw[b.town]=r end
if r[1]>=48 and q.day-r[2]>=336 then b.tback=b.town end
r[1],r[2]=r[1]+1,q.day
if b.tback and b.tback~=b.town then b.tback=nil end
if b.tmm and b.mayor~=b.tmm then aU.note('mayor',b.tmm)end
b.tmm=b.mayor
local cG=b.traits
if cG and cG.recDay and b.tmc~=cG.recDay then b.tmc=cG.recDay;aU.note('crime',b.shame or b.town,nil,cG.recDay)end
if q.day%28<7 and a.Biz and a.Biz.of then
local c=E.town()for j=1,#c.plots do
if y.ownerOf(c.plots[j])==2 and a.Biz.of(c,j)and y.isOpen(c,j)then aU.note('biz',c.id,y.at(c,j).id);break end
end
end
end
local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or q.way then return end
sU(b)if q.day<(b.vn or b.day0+200)or aj.waiting()>0 then return end
if aU.come(b)then b.vt=not b.vt or nil;b.vn=q.day+(q.detail==1 and 200 or q.detail==3 and 90 or 130)+a.rnd(80)else b.vn=q.day+28 end
end
end
do
local a,cM,tn=Sim.coldEnv[2566]()
zOo[41]=function(b)local F={}for B,f in ipairs(tn)do
local z=f.id
local w=cM.get(b,z)local r=a.T(f.lv[w+1])if w>0 and f.aid and b.aid and b.aid[z]then r=r..' ('..a.T(f.aid[2])..')'end
F[#F+1]={a.T(f.n),r,w>0}end
return F
end
end
do
local G,V,a,d,ds,s=Sim.coldEnv[2619]()
zOo[42]=function(e,b,c)local q,ae,ik=a.st,b.home,a.st.story
local bh=ae and ae.town==c.id
local bk=bh and ae.own and G.condOf(c.plots[ae.plot])local f=a.Plan.get()if ik and not ik.off and not ik.ended and a.Story.def()then
local jh,b2=a.Story.aimText(),a.T(a.Story.def().t)if ik.id=='rebuild'and ik.ch==1 and not ik.pend then
local k=ae and ae.own and ae.town==ik.home and G.condOf(q.towns[ik.home].plots[ae.plot])or 0
b2=d(-13016)jh=a.F(d(-13017),ik.localSh or 0,k)end
if ik.id=='rebuild'and ik.ch==1 and not ik.pend then
e[#e+1]={'b',b2,s.link('fate'),jh}else
e[#e+1]={'b',jh and jh~=''and jh or b2,function()s.go(ik.pend and'story'or'fate')end}end
elseif f.target>0 then
e[#e+1]={'b',d(-13018),s.link('budget'),a.money(b.cash+b.bank)..' / '..a.money(f.target)}
else
e[#e+1]={'b',d(-13019),s.link('legacy'),d(-13020)}end
local dU={b.job and d(-932)or d(-5828),function()a.Work.resetTab();s.go('work')end}local le=ds(bh and d(-13021)or d(-13022),'home')
local bY,hV=dU,le
if b.ill or b.inj or b.health<40 then bY=ds(d(-4684),'clinic')elseif a.Law.case(a.W.natOf(c))then bY=ds(d(-13023),'law')elseif b.cash<20 and(not b.job or V.can(V.by.shift))then bY=ds(d(-13024),'gigs')
elseif not bh then bY,hV=le,dU
elseif b.job and not V.can(V.by.shift)then bY={d(-13025),s.action('shift')[3]}elseif b.stock<3 then bY=ds(d(-13026),'cat','food')elseif b.clean<20 then bY=ds(d(-13027),'cat','rest')end
if bk and bk>0 and bk<10 then hV=ds(d(-13028),'repair',{t=c.id,i=ae.plot})end
e[#e+1]={'g',bY,hV}e[#e+1]={'g',ds(d(-13029),'overview'),ds(d(-13030),'shortcuts')}for B,z in ipairs(b.favs or{})do e[#e+1]=s.action(z)end
e[#e+1]={'bar',d(-457),b.health}e[#e+1]={'bar',d(-13031),b.energy}e[#e+1]={'bar',d(-13032),b.food}e[#e+1]={'bar',d(-13033),b.mood}e[#e+1]={'bar',d(-7197),b.clean}e[#e+1]={'t',a.F(d(-13034),b.stock//2,b.stock,a.money(b.bank))}
e[#e+1]={'g',ds(d(-5779),'week_plan'),ds(d(-7271),'budget')}local Is=bh and not V.can(V.by.sleep_home)and{d(-11660),s.action('sleep_home')[3]}or ds(d(-13035),'home')local lY=ds(d(-13026),'cat','food')
if bY[1]==lY[1]then lY=ds(d(-457),'body')end
e[#e+1]={'g',lY,Is}local F3=bY==le or hV==le
local qv=bY==dU or hV==dU
e[#e+1]={'g',F3 and ds(d(-3953),'legacy')or ds(d(-13021),'home'),
qv and ds(d(-852),'compare')or ds(d(-932),'work')}end
end
Sim.ov=zOo error('',0)
