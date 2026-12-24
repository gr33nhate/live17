local zOo={}
do
local CV,DT,E,EG,Er,J,N,U,W,Z,_,a,aH,aM,af,am,be,cd,eC,eL,eR,eS,f9,fh,gE,hV,hi,jE,kj,nw,pS,vA,w,xB,xe,zW=Sim.coldEnv[2596]()
zOo[1]=function(o,c)local q=a.st
local b=q.towns[a.rnd(3)==1 and c.town or a.rnd(#q.towns)]if c.mayor==b.id or not w.has(b,'office')or b.gov<kj(b)*2 or not zW(b)then return end
local at=xB(b)[1]if not at then return end
local p=q.towns[at[1]]local C,aw=U.mayor(b)local i,e=_.pairs(aw)
local k=b.gov//3+a.rnd(N(1,b.gov//3))a.pay({b.id,'gov'},{p.id,'folk'},k,'theft')nw(b)local C,m1=U.mayor(b)local h,m=_.pairs(m1)o.fled={n=aw.n,s=aw.s,c=b.id,to=p.id,sum=k,day=q.day}be({'1du',
'1du'},0,w.pair(b),i,e,a.money(k),w.pair(p),h,m)end
zOo[2]=function(o,c)local q=a.st
for z,p in pairs(o.hits)do p.left=p.left-1;if p.left<=0 then o.hits[z]=nil;w.touch(q.towns[z])end end
local p=o.hits[c.town]if p and not p.met and p.left>20 and p.day~=q.day then p.met=true;am.push('come',{c=c.town})end
if o.plan or q.day<140 or a.rnd(64)>1 then return end
local z=a.rnd(7)==1 and c.town or a.rnd(#q.towns)local b=q.towns[z]if o.hits[z]or w.pop(b)<40 then return end
local f=a.rnd(aH.n)if not xe(b,aH:get(f)[6])then return end
o.plan={k=f,c=z,d=q.day+7+a.rnd(7)}
if z==c.town and a.rnd(3)>1 then am.push('omen',{c=z})end
end
zOo[3]=function(o,c)local q=a.st
DT(o)for C,t in ipairs(o.gw)do
if not t.e then
local b=q.towns[t.c]local bk=a.Towns.stateAcc and a.Towns.stateAcc(b)local br=cd(b,100)//20
if bk and a.st.towns[bk[1]].state>=br then a.pay(bk,'world',br,'works')
elseif b.gov>0 then a.pay({b.id,'gov'},'world',b.gov//20,'works')end
aM(t,(5+eS(b)*2)*(o.hits[t.c]and 3 or 10)//10)end
end
if q.day<o.next then return end
o.next=q.day+420+a.rnd(420)local cs=0
for C,t in ipairs(o.gw)do if not t.e then cs=cs+1 end end
if cs>=3 or#o.gw>=24 then return end
for C=1,6 do
local b=q.towns[a.rnd(5)<=2 and c.town or a.rnd(#q.towns)]local k,f=a.rnd(16),nil
for z in vA:gmatch('%S+')do k=k-1;if k==0 then f=z end end
if gE(b,f)then eL(b,f);return end
end
end
zOo[4]=function(o,c)local q=a.st
local b=q.towns[a.rnd(3)==1 and c.town or a.rnd(#q.towns)]local ec=pS(b)<=2 and a.rnd(3)>1
local l,eW=Z(b.id),a.rnd(#b.plots)local g=b.plots[eW]local f=af.list[g&63]local bK=a.rnd(4)if bK==1 then
if ec and not l.mon and w.pop(b)>=300 and b.gov>cd(b,60)then
l.mon=a.rnd(8)a.pay({b.id,'gov'},'world',cd(b,60),'build')be({'1ea','1ea'},b.id,w.pair(b),eC:get('mon')[l.mon])elseif not ec and l.mon and a.rnd(4)==1 then
be({'1eb','1eb'},b.id,w.pair(b),eC:get('mon')[l.mon])
l.mon=nil
end
elseif bK==2 and f and f.cap>0 and w.stageOf(g)==0 and w.ownerOf(g)==0 then
local a2,b_=w.condOf(g),w.fix(b,eW)if ec and a2<=6 and b.folk>=b_*6 then
a.pay({b.id,'folk'},'world',b_*3,'repair')b.plots[eW]=w.setCond(g,a2+3);w.touch(b)
be({'{1}: {2}','{1}: {2}'},b.id,w.pair(b),eC:get('alive')[1])elseif not ec and a2>=4 then
b.plots[eW]=w.setCond(g,a2-2);w.touch(b)if w.numOf(g)==0 and not(c.home and c.home.town==b.id and c.home.plot==eW)then
w.close(b,eW,'empty')
be({'{1}: {2}','{1}: {2}'},b.id,w.pair(b),eC:get('alive')[2])end
end
elseif bK==3 and ec and b.id==c.town and w.pop(b)>=600 and am.waiting()==0 then
local t4=w.find(b,'walk')if#t4>1 then am.push('green',{c=b.id,i=t4[#t4],k=a.rnd(eS(b)>=3 and 2 or 1)})end
end
end
zOo[5]=function()local c=W()if c.dead then return end
local o=eR()local q=a.st
if o.of then Er(o,o.of,c)end
hi(o,c)for f=#o.trail,1,-1 do
local e=o.trail[f]e.w=e.w-1
if a.rnd(1200)<=e.r*10 then
table.remove(o.trail,f)local b=q.towns[e.c]nw(b)be({'1ec','1ec'},0,w.pair(b))hV('bribe',e.c,e.s,{'1ed','1ed'})
elseif e.w<=0 then table.remove(o.trail,f)end
end
CV(o,c)f9(o,c)fh(o,c)if a.rnd(50)==1 then EG(o,c)end
local gH=o.hunt
if gH and gH[2]>0 and not c.jail then
local a9=J.natOf(E.town())if a9~=gH[1]then
if q.day>=gH[3]and am.push('hunt',{c=c.town,s=gH[2]})then gH[3]=q.day+45 end
elseif not a.Law then
local k=jE()be({'1ee','1ee'},0,a.money(k))end
end
end
end
do
local L,N,a,cR,iU=Sim.coldEnv[2598]()
zOo[6]=function(b,c)if not c or c.dead or c.jail or c.army or c.town~=b.id or c.cash<500 then return end
local co=iU(b)local il=co and co.safe or 5
local aY=il>=8 and 2 or(9-il)*(9-il)*2
if c.traits and c.traits.wary then aY=aY//2 end
aY=aY*(a.Rules and a.Rules.pct(b,'crime')or 100)//100
if a.rnd(1000)>aY then return end
local R=cR:get('theft')
local f=c.home and c.home.town==b.id and a.rnd(3)or(a.rnd(2)==1 and 1 or 3)local K=L(c.cash,N(500,c.cash*(5+a.rnd(15))//100))a.pay('hero',{b.id,'folk'},K,'theft')a.news(R[f],b.id,a.money(K))if a.Body then a.Body.stop=a.F(a.T(R[f]),a.money(K));if a.Body.lived then a.Body.lived('robbed')end end
end
end
do
local E,GX,J,L,N,Q,a,aM,ai,am,bR,cE,cJ,ck,e1,g6,hV,jH,jN,rU,sb,w=Sim.coldEnv[2599]()
zOo[7]=function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local A=cJ()local Y=q.day
local a9=J.natOf(E.town())if A.pen then
bR(e1(),A.pen,'pension')if not A.pen1 then A.pen1=true;aM('pension_first')end
end
if E.age()>=65 and not ck('blind')and ai(4000)==1 then
A.cat=true
a.news({'1vI','1vI'},0)jN.give('blind')end
local x=A.f
if x then
bR(e1(x.nat),w.wage(q.towns[x.town]or E.town(),rU[x.r]),'army')
if not x.war and c.town~=x.town and J.natOf(E.town())~=x.nat then
g6()a.news({'1vJ','1vJ'},0)end
end
local r=sb(x and x.nat or a9)if r then
if x then
if not x.war and not x.call and am.waiting()==0 then x.call=true;aM('army_call')end
elseif r.run then
if Y>=r.run then
r.run=nil
if a9~=r.side then
r.gone=true
a.news({'1vK','1vK'},0)
else hV('dodge');aM('patrol')end
end
elseif r.gone then
if a9==r.side and ai(3)==1 then r.gone=nil;hV('dodge');aM('patrol')end
elseif not r.called and c.sex~=2 and not c.jail and not c.mayor and E.age()>=18 and E.age()<=40 and am.waiting()==0 and ai(8)==1 then
am.push('draft',{})end
elseif A.w and not jH()then
r,A.w=A.w,nil
local z4=r.tilt+a.hash(q.seed,r.at,r.d0,7)%41-20
local f8,g8=z4>=0 and r.a or r.b,z4>=0 and r.b or r.a
if r.b>0 then
local i,e=e1(g8),e1(f8)local K=N(0,q.towns[i[1]].gov)//20
if K>0 and i[1]~=e[1]then a.pay(i,e,K,'war')end
cE({'1vL','1vL'},J.NATIONS[(f8+q.seed)%#J.NATIONS+1])end
if x and x.war then x.over=true end
end
if A.rw>=3 and Y-A.rlast<=40 and not c.army and not c.jail and am.waiting()==0 and ai(9)==1 then
local K=L((15+A.rw*4)*Q,N(0,E.town().folk//4))if K>0 then aM('ring_fix',{c=K})end
end
local e=q.band
if e then GX(c,e)end
end
end
do
local N,a,eC,hn,w=Sim.coldEnv[2600]()
zOo[8]=function()local q=a.st
if not q or not q.towns then return end
local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if b.rul then
local al,da=0,0
for z,Y in pairs(b.rul)do
local u=eC[hn[z]]if u then
al=al+u[10]local dN=(q.day-Y)//7
da=da+(dN<12 and u[8]or dN<52 and u[8]//2 or 0)end
end
local K=w.pop(b)*(al<0 and-al or al)//100
if K>0 then
if al>0 then a.pay({b.id,'gov'},{b.id,'folk'},math.min(K,N(0,b.gov)),'rules')
else a.pay({b.id,'biz'},{b.id,'gov'},math.min(K,N(0,b.biz)),'rules')end
end
if X and X.c==b.id and da~=0 then X.acc=(X.acc or 0)+da end
end
end
end
end
do
local E,EZ,J,L,Q,V,Y,_,a,aM,ab,af,ai,ak,am,bQ,be,eE,eo,fh,gq,lq,mz,pV,po,pt=Sim.coldEnv[2602]()
zOo[9]=function()local b=E.town()for j=1,#b.plots do
local g=b.plots[j]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then return j,af.list[g&63]end
end
end
zOo[10]=function(I,i)i.key=I;return am.push('tie'..#ak:get(I).o,i)end
zOo[11]=function(b,c)local u,g,v=b.e,gq('e'),Y()if b.eh and v>=b.eh[2]and not fh(u)then
local h=b.eh
local i={f=false,n=ai(12),s=h[3],age=26,c=c.town}
b.eh=nil
pt('e',i,{45,'blood',h[1]},2)i.m=bQ(b.e)return aM(9,i)end
if not fh(u)then
if u and u.st~='dead'and u.st~='shot'and g and v>=(b.ea or 0)and ai(4)==1 then b.ea=v+700+ai(500);return aM(25,lq(u,g))end
local bg=E.age()if v<b.en or bg<18 or bg>=68 then return end
local aF={4,5,6}if c.job and(c.job.wn or 0)>=6 then aF[4],aF[5]=3,3 end
if eE()then aF[#aF+1]=7;aF[#aF+1]=7 end
for C,p in ipairs(c.pp)do if p.mate then aF[#aF+1]=8 end end
if aM(a.Self.choose(aF,'clash'),{f=ai(3)==1,n=ai(12),s=ai(16),age=V(bg-4+ai(9),17,60),c=c.town})then b.en=v+260+ai(200)end
return
end
if not g then g=eo(u,15,'e',u.p);g.age=po(u)end
if(u.away or 0)>v or(u.quiet or 0)>v then return end
local i=lq(u,g)local d8=a.st.civ and a.st.civ.camp
if d8 and d8.c==c.town and u.p=='power'and u.voted~=d8.day then u.voted=d8.day;return aM(18,i)end
if u.news then u.news=nil;i.m=bQ(u);return aM(9,i)end
if v<u.nx or J.natOf(a.st.towns[g.town])~=J.natOf(E.town())then return end
u.nx=v+280+ai(220)-u.h
local mJ=a.st.fam
for j,ed in ipairs(mJ and not u.kin and mJ.kids or{})do
if a.Family.kidAge(ed)>=19 and not ed.away and ai(3)==1 then u.kin=1;i.m,i.k=(_.pairs({f=ed.f,n=ed.n,s=1})),j;return aM(24,i)end
end
if u.h<=18 then return aM(23,i)end
if u.r==4 and u.h>=60 and v-u.b>=4000 and not u.fin then u.fin=1;u.used={};return aM(26,i)end
if u.weak then u.weak=nil;i.v=mz(8,12);i.m=i.v;return aM(22,i)end
local aF=EZ(u,c)if not aF[1]then u.used={};u.nx=v+700+ai(400);return aM(u.h>=50 and 26 or 23,i)end
local f=a.Self.choose(aF,'en')u.used[f]=(u.used[f]or 0)+1
be(u,ak:get(f).t)i.v=(f==13 or f==17)and mz(3,8)or f==15 and mz(5,20)or nil
i.m=i.v
return aM(f,i)end
zOo[12]=function(b,c)local x,g,v=b.f,gq('f'),Y()if b.fl then local i=b.fl;b.fl=nil;return aM(44,i)end
if x and not x.st and not g then pV()end
if not x or x.st=='dead'then
local bg=E.age()if v>=b.fn and bg>=17 and bg<(x and 45 or 62)and aM(({29,30,31})[ai(3)],{f=ai(2)==1,n=ai(12),s=ai(16),age=V(bg-3+ai(5),16,70),c=c.town})then b.fn=v+200 end
return
end
if not g then return end
x.cl=g.rel
local i,I=lq(x,g),nil
if x.st then
if v>=b.fn and(x.far or 0)<3 then x.far,b.fn,i.v,i.m=(x.far or 0)+1,v+1500,20*Q,20*Q;return aM(40,i)end
return
end
if g.rel>=35 and v-(x.aid or-999)>420 then
if c.cash<8*Q and not x.me then I=36;i.v=(10+10*x.r)*Q;i.m=i.v
elseif c.health<35 and g.town==c.town then I=37 end
if I then x.aid=v;be(x,ak:get(I).t);return aM(I,i)end
end
if x.me and v>=(x.md or 0)then x.md,i.v,i.m=v+200,x.me,x.me;return aM(39,i)end
if v<b.fn or g.town~=c.town then return end
x.told=(x.told or 0)+1
b.fn=v+200+ai(240)+L(x.told,18)*24
local aF={}if x.r<4 then ab(aF,x,32,3,2)end
for C,p in ipairs(c.pp)do if(p.mate or 0)>=2 and v-x.b>1400 then ab(aF,x,33,1,1)end end
for j,ed in ipairs(a.st.fam and a.st.fam.kids or{})do if a.Family.kidAge(ed)<12 then ab(aF,x,34,4,1);i.k=i.k or j end end
if fh(b.e)and b.e.h>=30 then ab(aF,x,38,3,1)end
if E.age()>=58 then ab(aF,x,41,4,2)end
I=aF[1]and aF[ai(#aF)]if I and aM(I,i)then x.used[I]=(x.used[I]or 0)+1;be(x,ak:get(I).t)end
end
end
do
local BQ,CC,CN,E,G,L,N,Q,a,aM,af,ak,am,be,br,d,dc,mU,ow,r4,r5,s1=Sim.coldEnv[2603]()
zOo[13]=function(H,c)local q=a.st
local Y,m,x=q.day,a.year(),H.heads[#H.heads]if c.jail and H.will then H.will.bad=true end
if c.jail or c.army or am.waiting()>0 then return end
local i,r,z=x and{n=x.n,f=x.f},H.will,nil
if not x then
elseif H.due and Y>=H.due then
local k=c.cash//Q*3
local n=k>=100000 and 10000 or k>=10000 and 1000 or 100
i.v=N(2000,L(1000000,(k+n//2)//n*n))*Q
if aM('dy_will',i)then H.due=nil end
return
elseif H.r2 and Y>=H.r2 then if aM('dy_relic',i)then H.r2=nil end return
elseif r and(r.k=='rich'and c.cash+c.bank>=r.n or r.k=='fame'and(c.fame and c.fame[c.town]or 0)>=r.n or r.k=='pure'and not r.bad and m>=r.by)then
if aM('dy_done',i)then H.will=nil;be({'2CL','2CL'})end
return
elseif r and(r.bad or m>r.by)then if aM('dy_fail',i)then H.will=nil end return end
if Y-c.day0<150 or a.hash(q.seed,Y,93)%6>0 then return end
local F={}
if x and Y-(H.fd or-999)>500 then
for f in('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+')do if not H.used[f]then F[#F+1]=f end end
end
if F[1]then
z=F[a.rnd(#F)]i.v=br({0,30,12,2500})if z=='dy_cousin'or z=='dy_rumble'then
local l=a.rnd(384)
i.f,i.n=l%2==0,ow({sex=l%2+1,n=l%12+1,s=l//12%16+1})end
if aM(z,i)then H.fd,H.used[z]=Y,1 end
return
end
if Y-(H.wd or-999)<=420 then return end
for j,u in ipairs(H.tr or{})do
if(H.used['t'..j]or 0)<2 then
for f in(m<u.b and'wo_seer'or m<u.d and''or BQ[u.k]..(m-u.d<55 and m-u.d>=3 and'wo_old 'or'')..'wo_ghost'):gmatch('%S+')do
if not H.used[f]and(f~='wo_work'or u.w)then F[#F+1]=f;F[#F+1]=j end
end
end
end
if not F[1]then return end
local l=a.rnd(#F//2)*2
z,l=F[l-1],F[l]local u=H.tr[l]if aM(z,{n=u.n,f=u.f,v=z=='wo_chest'and(90+a.rnd(200))*Q or br({0,20,6,300}),w=z=='wo_work'and u.w or nil,sr=z=='wo_seer'or nil})then
H.wd,H.used[z],H.used['t'..l]=Y,1,(H.used['t'..l]or 0)+1
be({'2CM','2CM'},u.n)end
end
zOo[14]=function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
local H=dc()local A=H.m
A.top,A.fame,A.cell,A.mayor=N(A.top or 0,c.cash+c.bank),N(A.fame or 0,s1(c)),(A.cell or 0)+(c.jail and 1 or 0),A.mayor or c.mayor and true
H.dirty=H.dirty or c.jail and true
local l=H.dk and not H.ds and CN(H,c)if l or l==false and not H.ds then
local v,n=ak:get(22)[H.dk],af().stars
H.ds=l and 2 or 1
if l then
n[v[1]]=(n[v[1]]or 0)+1
mU()a.Self.fame(c.town,8)be({'2CN','2CN'},v[2])
end
a.note(l and d(-8984)..G(v[2])..d(-8985)or d(-8986)..'. '..G(v[2])..d(-8987))
end
for C,z in ipairs(H.al)do
local i=not H.ad[z]and r5(z)if i and r4(i,H,c)>=100 then
H.ad[z]=a.year()be({'2CS','2CS'},i[2],E.STATS[i[4]][1])
end
end
CC(H,c)end
end
do
local E,L,N,a,aD,aM,ai,ak,am,be,br,bz,dc,hj=Sim.coldEnv[2604]()
zOo[15]=function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
local H,by=dc(),q.day
local v,D,h=H.d,H.o,H.z
if(D.left or 0)>0 then D.left=D.left-1;a.pay('world','hero',D.inc,'royalty')end
if c.jail or c.army or q.way then return end
if v and(v.st or 0)>1 then E.fx({mood=v.st==3 and 3 or 1})end
if v and v.st then v=nil end
local c6=am.waiting()==0
if not v then
if c6 and not H.d and not H.ask and E.age()>=17 and by-c.day0>=60 then H.ask=true;aM(40,{})end
else
local r=ak:get(v.k)if v.auto and c.energy>=40 then aD(4,1,true)end
if r.last and E.age()>r.last then v.q,v.ch=N(0,v.q-40),4;aD(13)elseif by-v.since>1680+(v.ch==1 and 336 or 0)then if c6 then aM(41,{m=r.t})end
else aD(5)end
end
if D.k and not D.fin then
local r=ak:get(42+D.k)
if D.auto and not D.turn and by-(D.did or-99)>=7 and c.energy>=45 then E.fx({energy=-10});aD(16,4+hj(r)//40,ai(3)==1 and 1 or 0)end
if D.turn and by>=D.turn and am.waiting()==0 then
local i,g={m=r.t,v=D.st==4 and br(50,250,20000)or br(5,15,1500)},bz(ai(2)==1)
if D.st==3 then i.f,i.n,i.s,i.age=g.f,g.n,g.s,g.age end
if aM(48+D.st,i)then
if D.st<5 then D.st,D.pr,D.turn=D.st+1,0,nil else D.turn=by+200 end
end
end
end
if h.none or h.fin or am.waiting()>0 then return end
if not h.k then
if by>=(h.w or 0)then
local f=ai(4)h.k,h.n,h.q,h.p,h.nx=f,0,0,bz(f==1 or f==3 and c.sex==2),by+250+ai(300)
be(11,ak:get(53+f).t)end
return
end
if h.n==4 then h.n=3 end
if by>=h.nx then
local y,g=h.k==4 and(h.n>=3 and 900+ai(12)*100 or 10+ai(20))*40 or nil,h.p
if aM(55+h.k*4+L(h.n,3),{f=g.f,n=g.n,s=g.s,age=g.age,v=y,m=y})then h.n,h.nx=h.n+1,by+420+ai(500)end
end
end
end
do
local E,N,Q,_,a,aM,ai,am,br,dA,dc,g1,kG,sY=Sim.coldEnv[2605]()
zOo[16]=function(ot)local l=ai(100000);return{n=l%12+1,s=l//12%16+1,f=not ot and l//192%2==1}end
zOo[17]=function(f,i)i.k=f
if not am.push('echo',i)then return false end
dc().last=a.st.day
return true
end
zOo[18]=function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or am.waiting()>0 then return end
local H,Y,m,bg=dc(),q.day,a.year(),E.age()local fx=Y-H.last
local u=g1()if u[9]~=0 and ai(2)==1 then E.fx({mood=u[9]})end
local P=H.lend
if P and Y>=P.d then
local o=sY(P.e)or u
local AG=ai(100)<=o[7]local y=AG and P.v*o[8]//10 or P.v
if aM(AG and'er_pay'or'er_lost',{v=y,m=a.money(y),e=P.e})then H.lend=nil end
return
end
if H.e~=u.i then
if H.e or m<=u[2]+2 or Y-c.day0>=370 or ai(6)==1 then
if fx>=7 and aM('er_'..u[1],{})then
H.e,H.ed=u.i,Y
local b=dA('er_'..u[1]).t
a.Press.note('event',{'2bn','2bn'},0,{b[1],b[2]})end
return
end
elseif not H.done[u[1]]and not P and Y-(H.ed or 0)>220 and fx>=28 and ai(30)==1 then
local k=br({12,15,8000})
if aM('ea_'..u[1],{v=k,m=a.money(k)})then H.done[u[1]]=1 end
return
end
local g_=q.civ
local d8=g_ and g_.camp
if d8 and H.vt~=d8.day and c.town==d8.c then
H.vt=d8.day
local aF={}if g_.of and g_.of.took>0 then aF[1]='ec_ledger'end
if c.traits and c.traits.record or q.law and q.law.terms>0 then aF[#aF+1]='ec_theft'end
if aF[1]and aM(aF[ai(#aF)],kG())then return end
end
for j,h in ipairs(H.due)do
if Y>=h.d then
if h.j and not c.job then h.d=Y+168;h.w=(h.w or 0)+1;if h.w>12 then table.remove(H.due,j)end;return end
local i,xk={n=h.n,s=h.s,f=h.f,m=h.y},h.k:find('^fk')if xk then i.v=br({5,60,4000});i.m=a.money(i.v)end
if aM(h.k,i)then
table.remove(H.due,j);H.sown[h.k]=1
local b=dA(h.k).t
if not xk then a.Press.note('life',{'2bo','2bo'},0,{b[1],b[2]},h.y)end
end
return
end
end
if H.doc and Y>=(H.dd or 0)then
H.dd=Y+336
if c.health<85 or c.ill then
c.ill=nil;E.fx({health=20})a.news({'2bp','2bp'},0,_.pairs({n=H.doc[1],s=H.doc[2],f=H.doc[3]}))end
end
if Y>=H.nx then
H.nx=Y+240+ai(280)
local aF={}for f,ee,eH in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not H.sown[f]and bg>=tonumber(ee)and bg<=tonumber(eH)then aF[#aF+1]=f end end
local f=aF[1]and aF[ai(#aF)]if f and aM(f,kG())then H.sown[f]=1;return end
end
if fx<24 then return end
local r=H.w
if not r and not H.wrote and bg>=16 and bg<=34 and Y-c.day0>=56 and ai(8)==1 then
if aM('le_write',{})then H.wrote=1 end
return
end
if r and m>=r.y then
local aa,f=false,r.k
if f=='rich'then aa=c.cash+c.bank>=3000*Q or c.home and c.home.own and c.cash>=800*Q
elseif f=='love'then
local x=q.ties and q.ties.f
aa=q.fam and#q.fam.kids>0 or x and not x.st and(x.cl or 0)>=40
for C,g in ipairs(c.pp)do aa=aa or g.mate end
elseif f=='road'then local k=0;for C in pairs(c.seen or{})do k=k+1 end;aa=k>=8
else aa=not(c.traits and c.traits.record or a.Body.has('hard')or q.law and q.law.terms>0)end
if aM(aa and'le_yes'or'le_no',{q=f})then H.w,H.w0=nil,r end
return
end
local k,P=0,{}for C in pairs(H.did)do k=k+1 end
if k<3 and bg>=19 and bg<=62 and Y-(H.fd or-9999)>=2030 and Y-c.day0>=370 and ai(20)==1 then
for f in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not H.did[f]and(c.cash>=60*Q or f~='fk_fire'and f~='fk_card')then P[#P+1]=f end end
local f=a.Self.choose(P)local i=kG()i.v=f=='fk_fire'and N(40*Q,c.cash//10*7)or f=='fk_card'and N(30*Q,c.cash//10*6)or br(f=='fk_sign'and{60,200,15000}or{15,80,3000})i.m=a.money(i.v)if aM(f,i)then H.did[f],H.fd=m,Y end
end
end
zOo[19]=function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
if c.pens then a.pay('world','hero',c.pens,'pension')end
local B,H=c.job,dc()if not B or c.jail or c.army or c.mayor or(B.wks or 0)<10 or q.day-(H.ax or 0)<150 or am.waiting()>0 then return end
local l,bg=ai(1000),E.age()local f=bg>=63 and not c.pens and l<=60 and'ax_old'or l<=6 and'ax_rum'or l<=11 and B.tier>=2 and'ax_son'or l<=16 and a.year()>=1880 and B.tier<=2 and'ax_mach'or l<=24 and c.skill>=40 and'ax_poach'or l<=34 and c.skill<12*B.tier and'ax_weak'or l<=40 and'ax_cut'
if f and aM(f,{})then H.ax=q.day end
end
end
do
local E,L,N,Q,a,aA,ai,am,bR,d3,gU,h1,kV,n1=Sim.coldEnv[2606]()
zOo[20]=function(k,M,z)k=L(k,N(0,a.st.hero.cash))if k<=0 then return 0 end
aA('hero',{z or E.town().id,M or'folk'},k,'crime')return k
end
zOo[21]=function()local n,c,v=a.st.sw,a.st.hero,a.st.day
if not n or c.dead then return end
local b,iL,K,k,cj=E.town(),c.jail,0,#n.g,0
for f,y in pairs(n.ht)do y=y-(f==a.W.natOf(b)and 3 or 8);n.ht[f]=y>0 and y or nil end
for z,y in pairs(n.tf)do
K=K+d3(h1(z,y),'biz',z)if iL or k==0 or c.town~=z then y=y-(k>0 and v%14<7 and 0 or 1)elseif y>=100 then y=101 end
n.tf[z]=y>0 and L(100,y)or nil
end
if not iL then for C,A in ipairs(n.g)do cj=cj+(3+A.s//8)*Q end end
k=bR(cj)n.inc=K-cj
for f=#n.g,1,-1 do
local A=n.g[f]A.l=L(100,A.l+(n.inc>0 and 1 or-2)-(iL and 1 or 0)-(k<cj and 20 or 0))if A.l<=15 then
table.remove(n.g,f)
local y8=ai(3)==1
if y8 then a.Law.open(A.c or b.id,'tip',60*Q,0,5)end
n1(y8 and{'2ef','2ef'}or{'2eg','2eg'},gU:get(3)[A.n])
end
end
if not iL and kV()>=55 and ai(100)<=kV()-45 then
a.Law.crime('banditry',b.id,0,true);kV(-30)n1({'2eh','2eh'})elseif not iL and n.r>=10 and ai(18)==1 then am.push('sw2',{k=10})end
if n.rk>=2 and not iL then d3(({12,30,70})[n.rk-1]*Q,'biz',n.oc)end
end
end
do
local EB,Gz,Z,a,a1,cl,jt,lp,m7,mp,oW=Sim.coldEnv[2607]()
zOo[22]=function()local m=a.year();return(m>=1914 and 3 or 0)+(m>=1940 and 4 or 0)end
zOo[23]=function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
local bM=q.day//7
if b.big then
b.bq=b.bq or{}for C,u in ipairs(lp)do
local z=u[1]if b.big[z]then b.bq[z]=cl({b.id,'gov'},b.gov,oW(b,u)//1500,b,b.bq[z],bM)end
end
end
local dY=b.bw
if dY then
if b.gov>=dY[3]then
a.pay({b.id,'gov'},{b.id,'folk'},dY[3],'works')
dY[2]=dY[2]-1
if dY[2]<=0 then Gz(b)end
end
end
if b.cap then
local k=jt(b)local l=Z(k)local o=l.c
local bk=a1.stateAcc(b)l.q=l.q or{}for C,u in ipairs(mp)do
local z=u[1]if l.d[z]and u[3]>0 then l.q[z]=cl(bk,b.state,m7(k)*u[3]*100//1500,b,l.q[z],bM)end
end
if o and b.state>=o[3]then
local ad=q.towns[o[4]or b.id]or b
a.pay(bk,{ad.id,'folk'},o[3],'works')o[2]=o[2]-1
if o[2]<=0 then EB(k,l)end
end
local av=a1.people(b)*3000+30000000
if b.state>av then a.pay(bk,'world',b.state-av,'reserve')end
end
end
end
end
do
local a,aH,bU,bk,gZ,na,w=Sim.coldEnv[2608]()
zOo[24]=function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
if b.rp then
for j,l in pairs(b.rp)do
local f,g=w.at(b,j)local a2=g and w.condOf(g)or 0
local o=gZ(b)[l[3]]or gZ(b)[2]local x=aH:get(o.k)local aw=l[4]==1 and'hero'or'gov'if not f or a2==0 or a2>=l[1]or w.stageOf(g)==1 or aw=='hero'and w.ownerOf(g)~=2 then b.rp[j]=nil
else
local aA=w.fix(b,j)*x[3]//100*(100-(l[5]or 0))//100//x[4]
if na(b,aw)>=aA then
a.pay(bk(b,aw),{b.id,'folk'},aA,'repair')l[2]=l[2]+1
if l[2]==1 and not l[6]and bU.late(o)then l[2]=0;l[6]=1 end
if l[2]>=x[4]then
l[2]=0
local by=a2+1
if by>=l[1]then
b.rp[j]=nil
local q3=bU.skimp(o)local hB=a.People.name(o)
if q3 then by=a2;a.news({'2h2','2h2'},b.id,{hB,hB},f.name,by)else a.news({'2h3','2h3'},b.id,f.name,by)end
bU.done(o,l[6],q3)end
local p=w.setCond(b.plots[j],by)if w.stageOf(p)==2 and by>=3 then p=p&~(3<<6)&~(255<<8)end
b.plots[j]=p
w.touch(b)end
end
end
end
if not next(b.rp)then b.rp=nil end
end
end
end
end
do
local J,V,a,a6,w=Sim.coldEnv[2609]()
zOo[25]=function()local q=a.st
if not(q and q.towns and a.Towns and a.Towns.outbreak)then return end
local m=a.year()for C,i in ipairs(q.towns)do
local l=q.tl and q.tl[i.id]
if l and l.sick and l.sick>=2 then
for C,e in ipairs(q.towns)do
local k4=q.tl and q.tl[e.id]if e~=i and not(k4 and(k4.sick or k4.sy==m))and w.pop(e)>=30 then
local v=J.dist(i.cells[1],e.cells[1])local ie=w.rail(i)and w.rail(e)if v*J.KM<=40 or ie and v*J.KM<=120 then
local co=a.Civic and a.Civic.scales and a.Civic.scales(e)local Dz=co and(co.care or 4)+(co.clean or 5)or 9
local aY=V(130-Dz*6,15,130)//(1+v//(ie and 8 or 4))if a6(q.seed,q.day,i.id*97+e.id,9802)%1000<aY then a.Towns.outbreak(e,l.sk,i)end
end
end
end
end
end
end
end
do
local Ar,G,GG,O,U,a,am,bz,hu,ru=Sim.coldEnv[2615]()
zOo[26]=function(c)
local B=c.job
if B and B.town==c.town and G.isOpen(a.Hero.town(),B.plot)then return B.plot end
end
zOo[27]=function(f,c)local b=a.Hero.town()local fy=a.st.fam and a.st.fam.kids or{}if f=='mill'then
local j=ru(c)local z=j and G.at(b,j).id
if z=='plant'or z=='workshop'or z=='factory'then return true,nil,j end
elseif f=='family'or f=='kids'then
local bV=0
for C,fa in ipairs(fy)do if not fa.away and a.Family.age(fa)>=5 then bV=bV+1 end end
return f=='kids'and bV>=2 or f=='family'and bV>0 and c.job~=nil
elseif f=='bank'then return c.bank>0
elseif f=='estate'then return a.st.fam and a.st.fam.gen>1
elseif f=='charge'then return ru(c)and(a.Self.is('record')or#(c.sec or{})>0 or a.Rep.get('workers')<0)elseif f=='graft'then return a.Self.is('mayor')or U.sk('law')>=10 or a.Self.trail('honest')>=2
elseif f=='lost'then return true
elseif f=='firm'then
for j,g in ipairs(b.plots)do if G.ownerOf(g)==2 and G.isOpen(b,j)and G.at(b,j).jobs>0 then return true,nil,j end end
elseif f=='fever'then return c.ill or U.sk('med')>0 or a.st.day>=336
elseif f=='vet'then return a.Self.is('veteran')elseif f=='pupil'then return ru(c)and(c.skill>=20 or c.job.tier>=2)elseif f=='vote'then return a.Self.is('mayor')or(c.fame and c.fame[c.town]or 0)>=12 or U.sk('speech')>=10
elseif f=='name'then return a.Self.is('notorious')or a.Rep.get('police')<0 or a.Self.trail('crook')>=2
elseif f=='enemy'then
for C,g in ipairs(c.pp)do if g.town==c.town and g.rs and g.rs.rs>=25 then return true,g end end
end
end
zOo[28]=function(i)local b=a.st.towns[i.town]
if i.uid and not bz(i.uid)then return false end
if i.plot then
if not G.isOpen(b,i.plot)or G.at(b,i.plot).id~=i.kind then return false end
if i.firm then return G.ownerOf(b.plots[i.plot])==2 end
return ru(a.st.hero)==i.plot and i.town==a.st.hero.town
end
return true
end
zOo[29]=function()local c,v=a.st.hero,a.st.day
if not c or c.dead or c.jail or c.army or a.st.way or am.waiting()>0 then return end
local i=c.arc
if not i then
if v<(c.nextArc or(c.day0 or 0)+84)then return end
local eL=a.hash(a.st.seed,v,311)%O.list.n
for b_=1,O.list.n do
local j=(eL+b_-1)%O.list.n+1
if not(c.chapters and c.chapters[j])then
local u=O.list:get(j)local me,g,bn=GG(u[1],c)
if me then
i={id=j,stage=1,score=0,due=v,town=c.town,uid=g and a.Memory.id(g),plot=bn,kind=bn and G.at(a.Hero.town(),bn).id,firm=u[1]=='firm'}c.arc=i
break
end
end
end
if not i then c.nextArc=v+84;return end
end
if v<i.due then return end
if v>i.due+84 or not Ar(i)then hu(c,i,4);return end
if i.town==c.town then am.push('chapter',{id=i.id,stage=i.stage,score=i.score,uid=i.uid,route=i.route})end
end
end
do
local a,aP,cQ,qg,sT=Sim.coldEnv[2620]()
zOo[30]=function()local c,v=a.st.hero,a.st.day
if not c or c.dead or c.jail or c.army or a.st.way or not c.living or c.billed==v then return end
c.billed,c.skipped,c.spent,c.unpaidLiving=v,0,0,nil
for j in ipairs(qg)do
local k=c.living[j]or 0
if k>0 and sT(c,j)then
local K=cQ(j,k)if c.cash-K<(c.plan and c.plan.floor or 0)then
c.skipped=c.skipped+1;c.unpaidLiving=true
else
a.pay('hero',{c.town,'biz'},K,'living')
c.spent=c.spent+K
if j==1 then c.stock=c.stock+2*k;aP.fx({mood=2*k})elseif j==2 then c.dress=math.min(100,(c.dress or 0)+12*k)elseif j==3 then aP.fx({clean=15*k});a.Mind.change(c,-4*k)elseif j==4 then aP.fx({health=2*k})elseif j==5 then aP.fx({mood=5*k});a.Mind.change(c,-9*k)
elseif j==6 then
for C,f in ipairs(a.st.fam.kids)do
if not f.away and v-f.b>=6*336 and v-f.b<18*336 then
f.lessons=(f.lessons or 0)+k
if f.lessons>=4 then f.lessons=f.lessons-4;f.lv=math.min(60,(f.lv or 5)+1)end
end
end
elseif j==7 then c.discount,c.passEnd=k,v+7
else aP.fx({energy=10*k});a.Mind.change(c,-4*k,-5*k)end
end
end
end
end
end
do
local ED,G,L,O,_,a,aH,aU,be=Sim.coldEnv[2621]()
zOo[31]=function()local q,c=a.st,a.st.hero
for C,g in ipairs(c.pp)do
local A=O.last(g)if A and not A.u and q.day-A.d>=28 then
if A.k=='refuse'then
if g.rel>=50 then A.u='peace';g.rel=math.min(100,g.rel+5)elseif not A.cold then A.cold=true;g.rel=math.max(0,g.rel-8)end
elseif aH[A.k]and aH[A.k][3].gr and not c.job and not c.hasRec and not c.mayor and not c.jail and not c.army and g.work>0
and g.rel>=10 and G.isOpen(q.towns[g.town],g.work)then
c.hasRec,A.u=true,'ref'g.rel=math.min(100,g.rel+6)be({'2pr',
'2pr'},0,_.full(g),q.y0+A.d//336,G.pair(q.towns[g.town]))end
end
end
if q.day%28>=7 then return end
for C,g in ipairs(c.pp)do
local x=g.rs
for C,A in ipairs(g.mem or{})do
if not A.u and q.day-A.d>=56 and x then
local b=q.towns[g.town]if x.gr>=35 and x.gr>x.rs and g.age>=18 then
if not c.job and not c.hasRec and not c.mayor and not c.jail and not c.army and g.work>0 and G.isOpen(b,g.work)then
A.u='ref';c.hasRec=true
be({'2ps','2ps'},0,_.full(g),g.f and'а'or'',aU(A.k),G.at(b,g.work).name)
elseif ED(c)and A.w>=60 and b.folk>=50 then
A.u=true
local k=L(2000,(b.folk or 0)//50)if k>0 then a.pay({b.id,'folk'},'hero',k,'gift');be({'2pt','2pt'},0,_.full(g),a.money(k))end
elseif c.ill and g.town==c.town and g.work>0 and a.Rep.at(b,g.work)=='med'and a.Hero.medicate(c,5)then
A.u=true
be({'2pu','2pu'},0,_.full(g))end
elseif x.rs>=40 and x.rs>x.gr and A.w>=60 and(A.k=='betray'or A.k=='wronged'or A.k=='threat'or A.k=='refuse')then
A.u=true
a.Self.fame(g.town,-4)local t=a.Rep.at(b,g.work)if t then a.Rep.add(t,-6,true)end
be({'2pv','2pv'},0,_.full(g),G.pair(b))end
end
end
end
end
zOo[32]=function(g)local q=a.st
if not g.uid then q.personId=(q.personId or 0)+1;g.uid=q.personId end
return g.uid
end
end
do
local a,am,eb,tC,uc=Sim.coldEnv[2626]()
zOo[33]=function()uc()local q,c=a.st,a.st.hero
if not c or c.dead then return end
if q.day%28>=7 then return end
local ut=c.sec or{}for j=#ut,1,-1 do
local n=ut[j]if not n.pub then
local g=eb(n.w)if n.w and not g then n.w=nil end
if g then
local x=a.Memory.feel(g)if(x.rs>=30 or x.tr<20)and x.fe<40 and a.rnd(6)==1 and am.waiting()==0 then am.push('secret',{i=j});break end
else
local aY=80
for C,p in ipairs(c.pp)do if p.town==n.t and p.rs and p.rs.rs>=40 then aY=40 end end
if a.rnd(aY)==1 then tC(n)elseif q.day-n.d>3360 then table.remove(ut,j)end
end
end
end
end
end
do
local a,ag,am=Sim.coldEnv[2628]()
zOo[34]=function(z0)
local c,q=a.st.hero,a.st
if not q.fam or c.dead or c.army or c.jail or q.way or am.waiting()>0 or(c.nextBills or 0)>q.day then return end
local al=a.px(450)if c.cash<al or c.cash>=2*al then return end
for C,g in ipairs(c.pp)do
if(g.kin==1 or g.kin==2)and(z0==g or not z0 and g.sick)and g.town==c.town then
for j,f in ipairs(q.fam.kids)do
if not f.away and ag.age(f)>=7 and ag.age(f)<18 then
if am.push('twoBills',{uid=a.Memory.id(g),child=j,cost=al})then
g.sick=true;c.nextBills=q.day+336;return true
end
return
end
end
end
end
end
end
do
local Cu,F9,O,a,aP,dn,gE=Sim.coldEnv[2630]()
zOo[35]=function(c)return c.home and c.home.town==c.town and a.Town.isOpen(aP.town(),c.home.plot)end
zOo[36]=function(c,Y)local y=dn(c)local ar,av=nil,0
for t,b2 in ipairs(F9)do
local bg=Y-(y.last[t]or(c.day0-b2))if bg>=b2 then
local bt=math.min(300,bg*100//b2)+a.hash(a.st.seed,Y,t)%80
if t==3 and(c.stress or 0)>50 or t==5 and a.Self.trail('crook')>=3 or t==6 and c.mayor then bt=bt+60 end
if bt>av then
local z=Cu(t,c,y,Y)if z then ar,av=z,bt end
end
end
end
return ar
end
zOo[37]=function(z)local c,q=a.st.hero,a.st
if not z or z<1 or z>O.deck.n or c.dead or c.army or c.jail or q.way or a.Scene.waiting()>0 then return end
local oR=gE(z,c)if not oR then return end
local y=dn(c)if#y.wait>=8 and O.deck:get(z)[5]then return end
local i={id=z,town=c.town}if type(oR)=='table'then i.uid=a.Memory.id(oR)elseif z>=141 and z<=160 then i.kid,i.born=oR,q.fam.kids[oR].b end
if not a.Scene.push('incident',i)then return end
y.seen[z],y.last[O.category(z)]=q.day,q.day
return true
end
end
Sim.ov=zOo error('',0)
