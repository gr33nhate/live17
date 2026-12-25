local zOo={}
do
local AQ,E,FC,G,He,Hu,Hv,Io,J,P,R,S,a,a3,ah,ak,b0,cS,cn,d,lC,nK,oh,on,pI,q8,s,vu,y,yp,zZz=Sim.coldEnv[3368]()
zOo[1]=function()local b,e,c=S(),lC(),E.town()local Z=a.st.day
if not e then
zZz.bI1=zZz.bI1 or{n=1,s=1}return{{'h',d(-5291)},{'s',d(-8530)},{'img',176,cn},
{'t',d(-8531)},
{'b',d(-8532)..G(ak:get('names')[zZz.bI1.n]),function()zZz.bI1.n=zZz.bI1.n%10+1 end},{'b',d(-8533)..a.lower(G(ak:get('style')[zZz.bI1.s][1])),function()repeat zZz.bI1.s=zZz.bI1.s%8+1 until Io(zZz.bI1.s)end},{'b',d(-8534),function()
a.st.band={nm=zZz.bI1.n,st=zZz.bI1.s,sk=8,m={},songs={},recs={},pop={},last={},tour={},tie=20,n=0,next=Z+20,reh=-1,best=0,f=0}cS({'25N','25N'},ak:get('names')[zZz.bI1.n])zZz.bI1=nil
end}}end
local bc=e.pop[c.id]or 0
local F={{'h','«'..G(ak:get('names')[e.nm])..'»'},{'s',AQ(e.f)..d(-8536)..e.n},{'s',G(ak:get('style')[e.st][1])..d(-8537)..e.sk..(#e.m>0 and d(-8538)..e.tie or'')},{'bar',d(-8539),e.f},
{'s',(e.roy or 0)>0 and d(-8540)..a.money(e.roy)..d(-1733)or d(-8541)}}F[#F+1]=s.tabs({d(-8542),d(-8543),d(-8544),d(-8545)},zZz.cj0,function(g)zZz.cj0,zZz.gs2=g,nil end)
local function ad(h)F[#F+1]=h end
if zZz.cj0==1 then
ad({'img',176,cn})ad({'t',d(-8546)..bc//10 ..d(-8547)..(e.last[c.id]and Z-e.last[c.id]<28 and d(-8548)or d(-8549))})
for g=1,5 do
local eL=ak:get('hall')[g]if FC(c,eL)then
local am=He(e,c,g,eL)ad({'b',G(eL[1]),function()vu(e,c,g)end,d(-8550)..yp(e,c,g,eL)..(eL[3]>0 and d(-8551)..a.money(eL[3]*R)or''),am or nil})end
end
ad({'b',d(-8552),function()Hv(e)end,nil,e.reh==Z and d(-8553)or nK(120,14)or nil})elseif zZz.cj0==2 then
local gY=J.roadsOf(c.id)
if#gY==0 then ad({'t',d(-8554)})end
for k,n in ipairs(gY)do
if k<=8 then
local z=n[1]==c.id and n[2]or n[1]local jo=not e.last[z]or Z-e.last[z]>=28
ad({'b',y.name(a.st.towns[z]),function()s.go('trip',z)end,d(-8555)..(e.pop[z]or 0)//10 ..(jo and''or d(-8556))})end
end
elseif zZz.cj0==3 then
if#e.songs==0 then ad({'t',d(-8557)})
else
ad({'img',#e.songs*30,function(u,h,m)local k1=ak:get('songk')for g,l in ipairs(e.songs)do
local bq=m+(g-1)*30
s.text(h,bq+2,b0(l)..', '..G(k1[l.k]),16)for j=1,10 do if j<=l.q then s.fill(h+316+j*13,bq+4,9,12)else u:rect(h+316+j*13,bq+4,9,12)end end
end
end})end
local eh=e.wr and 6-(Z-e.wr)or 0
local am=eh>0 and d(-8558)..eh..'.'or nK(180,18)if am then ad({'s',am})else
local aN={'g'}for g=1,3 do aN[g+1]={d(-8559)..G(ak:get('songk')[g]),function()q8(e,g)end}end
ad(aN)end
ad({'b',ah(d(-8560),a.money(60*R)),function()on(e,c)end,nil,Hu(e,c)})ad({'s',d(-8561)})
else
local rF=ak:get('inst')local function aN(A,aX,a_)ad({'img',64,function(u,h,m)a.Face.who(u,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(rF[A.i])..' '..A.sk..d(-8562)..(a_ and''or d(-8563)..A.h),16)
end})ad({'b',aX,a_})end
for g,A in ipairs(e.m)do
ad({'img',64,function(u,h,m)a.Face.who(u,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(rF[A.i])..' '..A.sk..d(-8563)..A.h,16)s.btn(h+336,m+8,112,44,d(-8564),function()
s.ask(d(-8565),a.People.name(A)..d(-8566),d(-8564),function()a3(e,g);pI(e,-6)end)end)end})end
if#e.m<4 then
local L=oh(e,c)
ad({'s',#L>0 and d(-8567)or d(-8568)})for B,A in ipairs(L)do
ad({'img',64,function(u,h,m)a.Face.who(u,h,m,0.5,A)
s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,s.pick(262,16,G(rF[A.i])..d(-8569)..A.sk..d(-8562),G(rF[A.i])..', '..A.sk..'/100'),16)s.btn(h+336,m+8,112,44,d(-8570),function()if A.sk>35+e.f and A.sk>e.sk+25 then return a.note(d(-8571))end
e.m[#e.m+1]=A;e.tie=P(5,e.tie-12)a.note(a.People.name(A)..d(-8572))end)end})end
else ad({'s',d(-8573)})end
end
return F
end
end
do
local E,a,d,lI=Sim.coldEnv[3339]()
zOo[2]=function(b,c,j,h)if(h or 0)<=0 or b.cash<h then return d(-521)end end
zOo[49]=function(b)if b.stock<1 then return d(-481)end
if b.food>75 then return d(-482)end
end
zOo[50]=function(i)
local m=a.year()return not(i.y0 and m<i.y0 or i.y1 and m>i.y1 or i.rich and a.st.hero.cash<lI(i,E.town(),0)//2)end
zOo[53]=function(b)b.stock=b.stock-1;E.fx({food=35});return d(-483)end
end
do
local E,F_,J,X,a,d,e5,s,wH,y,ya=Sim.coldEnv[3349]()
zOo[3]=function(i,j)if type(i)=='string'then i=X.by[i]end
local b=a.st.hero
local cL=i.id=='put'and b.cash or b.bank
return{'b',a.T(i.name),function()s.sum(a.T(i.name),(i.id=='put'and d(-793)or d(-794))..a.money(cL),cL,a.T(i.name),function(k)
local U,am=X.run(i,j,k)return not U and am or nil
end)end,a.money(cL),cL<=0 and(i.id=='put'and d(-795)or d(-796))or X.can(i,j,1)}end
zOo[51]=function(c,c0)local bt,F={},{}for B,j in ipairs(y.find(c,c0))do
local Q=y.kindOf(c.plots[j])if not bt[Q]then bt[Q]=true;F[#F+1]=j end
end
return F
end
zOo[52]=function(eH)local c=E.town()local aa
for B,o in ipairs(X.CATS)do if o[1]==eH then aa=a.T(o[2])end end
local e,lZ={{'h',aa}},{}for B,i in ipairs(X.list)do
if i.cat==eH and X.shown(i)then
if not i.tag then
if i.id~='letter'then e[#e+1]=e5(i)end
elseif i.id=='put'or i.id=='take'then
if y.has(c,i.tag)then
local b=a.st.hero
e[#e+1]=s.moneyRow(i,nil)else lZ[#lZ+1]=i end
elseif i.id=='letter'then
if not y.has(c,i.tag)then lZ[#lZ+1]=i end
else
local _=F_(c,i.tag)for B,j in ipairs(_)do e[#e+1]=e5(i,j,nil,a.T(y.at(c,j).name)..': '..a.T(i.name))end
if#_==0 then lZ[#lZ+1]=i end
end
end
end
if#lZ>0 then
e[#e+1]={'gap',8}
e[#e+1]={'t',d(-807)}for B,i in ipairs(lZ)do
local z,af=J.nearest(c.id,i.tag)e[#e+1]={'s',a.T(i.name)..' — '..(z and a.F(d(-808),y.name(a.st.towns[z]),a.span(af.mins))or d(-809))..'.'}
end
e[#e+1]={'b',d(-810),function()s.home('map')end}end
return e
end
zOo[57]=function()local q,c=a.st,E.town()local o=y.scan(c)local r,t,C=y.labour(c)local e={{'h',y.name(c)..', '..y.class(c)},
{'r',d(-966),a.F(d(-967),o.res,o.cap-o.res)},{'r',d(-932),a.F(d(-968),C,r)},{'r',d(-969),tostring(r-t)},
{'r',d(-970),J.natName(J.natOf(c))..(c.cap and d(-938)or'')},{'r',d(-971),a.money(c.gov)},{'gap',6},{'t',d(-972)}}
table.insert(e,7,{'b',d(-973),function()s.go('local_history',c.id)end})local k={}for j=1,#c.plots do local eH=ya(c,j);k[eH]=(k[eH]or 0)+1 end
for B,eH in ipairs(wH)do
if k[eH[1]]then e[#e+1]={'b',a.T(eH[2]),function()s.go('list',eH[1])end,tostring(k[eH[1]])}end
end
if y.rail(c)then e[#e+1]={'s',d(-974)}end
return e
end
end
do
local E,Em,G,Hw,I,M,P,R,S,W,a,aK,ah,au,cF,d,dD,dX,gs,iQ,iZ,jX,j_,k_,s,u0,y,zs,zZz=Sim.coldEnv[3363]()
zOo[4]=function(g)for B,L in ipairs(dD().ln)do if L.k==g then return L end end end
zOo[5]=function()local b,c=S(),E.town()if(b.insolvent or 0)>a.st.day then return 0 end
local dL,aU=b.job and a.Work.weekPay(b,b.job)*8 or a.st.civ and a.st.civ.of and a.wx(1240)*8 or 0,false
for j=1,#c.plots do if c.plots[j]>>16&3==2 then aU=true;dL=dL+y.price(c,j)//4 end end
for B,L in ipairs(dD().ln)do if L.k~='s'then dL=dL-L.p end end
if b.traits and b.traits.record then dL=dL//2 end
if aU and dL<1000*R then dL=1000*R end
if dL>0 then dL=dL//100*a.Self.lean(c)end
if(b.auditUntil or 0)>a.st.day then dL=dL+dL//5 end
if a.Press.active("panic",c.id)then dL=dL//2 end
return W(dL,0,4000000)//1000*1000
end
zOo[6]=function(eb)local N,cI=0,0
local A=a.st.mon
if A then for B,L in ipairs(A.ln)do
local f=L.p
cI=P(cI,L.s)
for j=1,eb do
f=f+zs(f,L.r)local cx=M(L.w,f)N,f=N+cx,f-cx
end
end end
return N,cI
end
zOo[7]=function()local b,A,c=S(),dD(),E.town()local bc=y.has(c,'bank')local e={{'h',d(-5962)},{'r',d(-5963),au(b.bank)..d(-5964)}}
local hX=I.service(1)if hX>0 then
e[#e+1]={'r',d(-5965),au(hX)}e[#e+1]={'r',d(-5966),au(iQ(b)*2//5)}end
if(b.insolvent or 0)>a.st.day then e[#e+1]={'s',d(-5967)..' '..(b.insolvent-a.st.day)}end
if bc then
e[#e+1]=s.moneyRow('put')e[#e+1]=s.moneyRow('take')else e[#e+1]={'s',d(-5968)}end
if b.debt then
e[#e+1]={'r',d(-1589),au(b.debt)}e[#e+1]={'b',d(-5969)..au(M(b.debt,10*R)),function()a.Story.repay()end}
end
for k,L in ipairs(A.ln)do
e[#e+1]={'r',G(aK[L.k]),au(L.p)}e[#e+1]={'s',dX(L.r)..d(-5970)..au(L.w)..d(-5971)..G(jX:get('stage')[M(4,L.s)+1])}e[#e+1]={'b',d(-5972),function()
s.sum(G(aK[L.k]),d(-5973)..au(L.p)..d(-5974)..au(b.cash),M(L.p,b.cash),d(-5975),function(w)Hw(k,w)end)end,nil,b.cash<=0 and d(-795)or nil}end
if#A.ln==0 and not b.debt then e[#e+1]={'s',d(-5976)}end
if not bc then return e end
local dL=I.limit()e[#e+1]={'t',dL>0 and ah(d(-5977),au(dL))or d(-5978)}
if u0('g')then e[#e+1]={'s',d(-5979)}elseif dL>0 then
e[#e+1]={'b',d(-5980),function()s.sum(d(-5981),d(-5982),dL,d(-5983),function(ty)
s.go('loan',{k='g',c=ty,fn=function()return true end,d=1,y=2})end)end,d(-5680)..au(dL)}end
local Ar=b.job
for B,f in ipairs(b.pp)do if f.rel>=60 then Ar=true end end
e[#e+1]={'b',cF(d(-5984)),function()gs(d(-5985),cF(d(-5986)),d(-5987),function()Em('s',120*R,75,8*R)end)end,nil,
(b.insolvent or 0)>a.st.day and d(-5988)or u0('s')and d(-5979)or not Ar and d(-5989)or nil}
return e
end
zOo[8]=function(j)local c,b=E.town(),S()local p=j and iZ(c,j)if not p or p.d.a then return{{'h',d(-6137)},{'b',d(-1070),function()s.back()end}}end
local e={{'h',d(-6138)..a.lower(G(p.k.name))},{'t',d(-6139)},{'s',k_(p)}}
s.pad(e,b.cash//100,function()return zZz.N1 end,function(w)zZz.N1=w end)e[#e+1]={'b',ah(d(-6140),au(zZz.N1*100)),function()if j_(p,zZz.N1*100)then s.back()end end,nil,zZz.N1<1 and d(-766)or nil}
return e
end
end
do
local a,ks=Sim.coldEnv[3359]()
zOo[9]=function(aa)if not(ctx and ctx.storage)then return end
local al,qS,Bw
for B,x in ipairs({aa,aa..'b'})do
local l=ks(x)if l then
local g=tonumber(l:match('\n#(%d+)$'))or 0
local d6,c=pcall(a.parse,(l:gsub('\n#%d+$','')))if d6 and type(c)=='table'and(not qS or g>qS)then al,qS,Bw=c,g,x end
end
end
return al,qS,Bw
end
end
do
local G,a,ak,d,ig,rA,sI,zM=Sim.coldEnv[3373]()
zOo[10]=function()return ig('simhall.txt')or{}end
zOo[11]=function(j)local t=rA()[j]if not t then return{{'h',d(-10059)}}end
local e={{'h',d(-10060)},{'t',G(t.n)..' ('..t.b..' — '..t.d..'), '..G(ak:get(23+t.k)[4])..'. '..zM(t)..'.'},{'t',sI(t.sc)..': '..t.sc..'/100.'},{'t',t.w and'«'..G(t.w)..'»'or''}}for B,A in ipairs(t.x)do local l=a.L(A[2],A[3]);if l~=''then e[#e+1]={'s',A[1]..' · '..l}end end
return e
end
end
do
local G,a,aN,aZ,au,d,s=Sim.coldEnv[3382]()
zOo[12]=function(w)if w and w[1]>0 then return'$'..w[1]..string.format('%06d.%02d',w[2]//100,w[2]%100)end
return a.money(w and w[2]or 0)end
zOo[13]=function()local q,b=a.st,a.st.hero
local e={{'h',aZ.name()},{'s',a.Secret.title(b)}}aN(e,'Возраст','Age',aZ.age())aN(e,'Происхождение','Origin',a.Story.originTitle()or G.name(q.towns[b.born or b.startTown or b.town]))aN(e,'Образование','Education',b.edu..'/3')
aN(e,'Смен за жизнь','Shifts worked',b.shifts)aN(e,'Построено','Buildings built',b.built or 0)for B,C in ipairs(b.posts or{})do
local c=q.towns[C.town]e[#e+1]={'s',(q.y0+C.day//336)..' · '..G.name(c)..' · '..a.Work.postName(C.k,C.plot,C.tier,q.y0+C.day//336)}
end
e[#e+1]={'s',a.F(d(-12751),q.y0+(b.sinceBio or q.day)//336)}aN(e,'Получено','Received',au(b.earnedLife))aN(e,'Потрачено','Spent',au(b.spentLife))
aN(e,'Деньги и вклад','Cash and savings',a.money(b.cash+b.bank))aN(e,'Дети','Children',#(q.fam and q.fam.kids or{}))if q.fam and q.fam.gk and q.fam.gk[1]then aN(e,'Внуки','Grandchildren',#q.fam.gk)end
aN(e,'Знакомые','Contacts',#b.pp)local al
for B,f in ipairs(b.pp)do if not al or f.rel>al.rel then al=f end end
if al then
aN(e,'Самый близкий','Closest contact',a.People.name(al))if b.dead and al.rel>=60 then e[#e+1]={'s',a.F(d(-12752),a.People.name(al))}end
end
aN(e,'Спасено жизней','Lives saved',a.Check.n('saved'))aN(e,'Выпущено учеников','Pupils taught',a.Check.n('taught'))aN(e,'Сдержано обещаний','Promises kept',a.Check.n('kept'))aN(e,'Судебные дела','Legal cases',b.cases or 0)for B,z in ipairs(a.Press.history)do
local k=b.periods and b.periods[z]if k then e[#e+1]={'r',a.T(a.Press.KINDS:get(z).t),tostring(k)}end
end
if b.dead then aN(e,'Причина смерти','Cause of death',a.T(aZ.CAUSE[b.dead.cause]or aZ.CAUSE.ill))end
e[#e+1]={'g',{d(-12753),s.link('deeds')},{d(-12754),s.link('chapters')},
{d(-12755),s.link('perks')},{d(-12756),s.link('rep')}}return e
end
end
do
local a,aV,bp,d=Sim.coldEnv[3397]()
zOo[14]=function(b)local c,k,p_=aV.tags(b),bp.n,a.Rep.get
return k('saved')>=2 and d(-13527)
or p_('crime')>=60 and aV.trail('honest')<=-6 and d(-13528)or c.mayor and d(-13529)or aV.class(b)==5 and d(-13530)
or bp.sk('med')>=60 and d(-13531)or(k('taught')>=3 or bp.sk('teach')>=60)and d(-13532)or p_('workers')>=60 and d(-13533)or(a.st.fam and a.st.fam.kids and#a.st.fam.kids>=4)and d(-13534)
or k('ruin')>=1 and aV.class(b)==1 and d(-13535)or(b.fame and b.fame[b.town]or 0)>=80 and d(-6321)or aV.trail('honest')>=6 and d(-13536)or aV.trail('kind')>=6 and d(-13537)
or aV.trail('crook')>=6 and d(-13538)or d(-13539)end
end
do
local Ce,E,EL,G,HS,HU,Ie,M,P,S,_,a,a8,aD,aL,aP,ab,ag,ak,au,b0,bD,bh,cE,cV,ci,d,dY,eD,eV,f6,fx,g0,gM,gR,hI,hZ,im,jS,j_,kV,l5,lO,nT,q,s,tm,x2,xU,y,z9=Sim.coldEnv[3364]()
zOo[15]=function(a_,i,e)return function()a_(i,e)end end
zOo[16]=function()local l=q()l5(E.town())local e,r={{'h',d(-6743)}},0
local rJ=fx()
if not rJ[1]then e[2]={'t',d(-6745)}end
if rJ[1]then
local N=0
for B,K in ipairs(rJ)do local c,j=im(K);N=N+y.yield(c,j)end
e[#e+1]={'b',d(-6746)..#rJ,cV(s.go,'estates'),au(N)..d(-1767)}end
for B,p in ipairs(l.sk)do r=r+p.v end
e[#e+1]={'b',d(-6747),cV(s.go,'biz_open')}
e[#e+1]={'b',d(-6748),cV(s.go,'biz_stake'),r>0 and au(r)or nil}e[#e+1]={'b',d(-6749),cV(s.go,'biz_big')}return e
end
zOo[17]=function(fk)for B,K in ipairs(fx())do if q().f[K][fk]then return q().f[K],K end end end
zOo[18]=function(e,fk,aa,av,z)local x,K=nT(fk)if K then return e,K,x end
local c=E.town()
local g=ag.list[ag.by[z]]local an=y.cost(c,g)+y.land(c)e[#e+1]={'s',av}e[#e+1]={'b',aa,dY(c,ag.by[z]),au(an),aP(c,g)}end
zOo[19]=function()local l=q()l5(E.town())local e={{'h',d(-6811)},{'t',d(-6812)}}
local B,K,x=xU(e,'bl',d(-6813),d(-6814),'bank')
if K then e[#e+1]={'b',d(-5962)..' · '..y.name((im(K))),cV(s.go,'biz_one',K),au(x.dp)}end
B,K,x=xU(e,'tn',d(-6815),d(-6816),'paper')
if K then e[#e+1]={'b',d(-6817)..' · '..y.name((im(K))),cV(s.go,'biz_one',K),d(-6818)..x.cc}end
return e
end
zOo[21]=function(K)return a.st.towns[K//1000],K%1000 end
zOo[22]=function(K)local c,j=im(K)local g=ci(c,j)return c,j,g,g and q().f[K]end
zOo[23]=function(K)local c,B,g,x=_(K)if not x then return gM()end
local gH,an=g.cat=='prod',a.px(ag.cost(g))local c7,bY=ak:get(49)[gH and(x.b or 1)or 6][5],2+g.jobs//10
local e={{'h',d(-6767)},{'r',d(-6800),G(c7[x.g])}}
if c7[x.g+1]then e[3]={'b',d(-4362)..G(c7[x.g+1]),cV(hI,K,'g'),au(an*15//100*x.g)}end
e[#e+1]={'s',d(-6801)..#x.rm..d(-1576)..bY..(gH and x.lv>f6(x)and d(-6802)or'')}
for k,dZ in ipairs(ak:get(48))do
local cL=select(2,x.rm:gsub(dZ[1],''))if cL>0 then e[#e+1]={'s',G(dZ[2])..(dZ[3]and': '..G(dZ[3])or'')..(cL>1 and' x'..cL or'')}end
end
local B,j=im(K)e[#e+1]={'b',d(-6803),function()s.go('house',{t=c.id,i=j})end}
return e
end
zOo[24]=function(K)
local c,j,g,x=_(K)if not x then return gM()end
local f,b_=c.plots[j],ak:get(51)local cn,Y=y.stageOf(f),jS[g.id]and ak:get(jS[g.id])local id,an=Y and G(Y[x.o])or'',a.px(ag.cost(g))if x.b then id=G(ak:get(49)[x.b][3][M(3,x.lv)])end
local e={{'h',b0(K)},{'s',y.name(c)..(id~=''and' · '..id or'')}}
if cn==1 then e[3]={'t',d(-6750)};return e end
e[#e+1]={'r',d(-951),au(y.yield(c,j))..d(-1767)}
e[#e+1]={'r',d(-6751),au(x.w or 0)}e[#e+1]={'s',d(-6752)..M(12,P(0,y.count(c,g.id)-1)*2)..'%'..(x.family and d(-6753)or'')}e[#e+1]={'r',d(-6754),y.condOf(f)..'/10'}
if cn==2 then
e[#e+1]={'b',d(-6755),cV(cE,K,false),au(an//20)}else
e[#e+1]={'s',x.m>0 and ab.name(x.mp and bD(K,x.mp)or bD(K,300+x.m))..', '..au(z9(c,j,x.m))..d(-6756)..G(b_[7][x.m])..'.'
or d(-6757)}lO(e,{{'1fc','1fc'},b_[1][1],b_[1][2],b_[1][3]},x,'m',-1)
if not(x.bl or x.tn)then e[#e+1]={'s',d(-6759)};lO(e,b_[2],x,'pm')end
if Y then
e[#e+1]={'bar',d(-6760),x.r}e[#e+1]={'s',d(-6761)}
for D=1,4 do e[#e+1]={'b',(x.o==D and'[x]  'or'[  ]  ')..G(Y[D])..(x.hm==gR()and x.ho==D and d(-6762)or''),function()x.o=D end}end
e[#e+1]={'b',d(-6763),cV(Ie,K)}end
if x.lv<(g.cat=='prod'and 3 or 4)then
local h=x.b and d(-6764)..G(ak:get(49)[x.b][3][x.lv+1])or d(-6765)e[#e+1]={'b',h,function()local ep,FO=im(K);s.go('house',{t=ep.id,i=FO})end,au(an*3//10*x.lv)}e[#e+1]={'s',d(-6766)}
end
e[#e+1]={'b',d(-6767),cV(s.go,'biz_gear',K)}local n=x.rv
if g.id~='bank'and g.id~='paper'then e[#e+1]={'b',n and n.m~='gone'and d(-6768)..n.sh..'%'or d(-6769),cV(s.go,'biz_rival',K)}end
if x.bl then
e[#e+1]={'bar',d(-6770),x.tr}e[#e+1]={'r',d(-6771),au(x.dp)}e[#e+1]={'r',d(-6772),au(x.dp*Ce(x)//100)}e[#e+1]={'s',d(-6773)}
lO(e,b_[3],x,'bl')end
if x.tn then
e[#e+1]={'r',d(-6774),tostring(x.cc)}e[#e+1]={'bar',d(-6775),x.r}lO(e,b_[4],x,'tn')local bm=14-(g0()-(x.cd or-99))if bm>0 then e[#e+1]={'s',d(-6776)..bm}
else
for k,h in ipairs(ak:get(37))do
local bU=h[2].need
e[#e+1]={'b',G(h[1])..'\n'..d(-6777)..a8(eV(h[2].try,{f=x})),function()kV(K,k,true)end,nil,bU=='rival'and not nT('rv')and d(-6778)or bU=='bank'and not nT('bl')and d(-6779)or nil}
end
end
end
e[#e+1]={'b',d(-6780),cV(cE,K,true)}end
local ou=y.price(c,j)*4//5
e[#e+1]={'b',d(-6781),hZ(d(-6782),b0(K)..'. '..d(-6783)..au(ou)..d(-6784),d(-830),HS,K),
au(ou),S().town~=c.id and d(-6785)or nil}return e
end
zOo[27]=function(c)for e=1,5 do if y.count(c,tm[e])>0 then return e end end
return bh(a.st.seed,c.id,85)%5+1
end
zOo[28]=function(i)local c=E.town()aD.br=aD.br or x2(c)local x1=ak:get(49)[aD.br]local e={{'h',d(-6804)},{'t',d(-6805)},
{'b',d(-6806)..G(x1[1]),EL},{'s',d(-6807)..G(x1[2])..'. '..(y.count(c,tm[aD.br])>0 and d(-6808)or d(-6809))..d(-6810)}}
for Q,g in ipairs(ag.list)do
if g.cap==0 and not g.pub and(g.cat~='civic'or g.id=='paper')and g.id~='church'and g.id~='offices'and(g.from or 0)<=a.year()then
local an=y.cost(c,g)+y.land(c)e[#e+1]={'b',G(g.name),dY(c,Q,i and i.at),au(i and i.at and y.cost(c,g)or an),aP(c,g)}
end
end
return e
end
zOo[30]=function(K)local c,j,B,x=_(K)local n=x and x.rv
local e={{'h',d(-6786)}}if not n or n.m=='gone'then
e[2]={'t',n and d(-6787)or d(-6788)}
return e
end
local p,o,ji=bD(K,n.p),{t=c,i=j,f=x,r=n},aL(c,j)local rK,lT=G(ak:get(51)[6][n.t])..', '..eD(n),n.m=='war'and d(-6789)or n.m=='pact'and d(-6790)or d(-6791)
e[2]={'img',100,function(u,h,m)a.Face.who(u,h,m,0.85,p);s.bold(h+104,m+4,ab.name(p),20);s.text(h+104,m+34,rK,17);s.text(h+104,m+60,lT,17)end}e[3]={'bar',d(-6792),n.sh,n.sh..'%'}e[4]={'s',d(-6793)}
local bm=14-(g0()-n.d)if bm>0 then e[5]={'s',d(-6794)..bm};return e end
for k,h in ipairs(ak:get(11))do
local l=h[2]e[#e+1]={'b',G(h[1])..'\n'..(l.pay and au(l.pay*ji//100)or d(-6795))..' · '..(l.try and a8(eV(l.try,o))or d(-6796))..d(-6797),cV(kV,K,k),nil,
(k==2 and n.m=='war'or k==5 and n.m)and d(-6798)or nil}end
e[#e+1]={'s',d(-6799)}local u={'g'}for k=1,4 do u[k+1]={au(ji*(k*15+5)//10),cV(j_,K,ji*(k*15+5)//10)}end
e[#e+1]=u
return e
end
zOo[31]=function()local l=q()local e={{'h',d(-6748)}}
if not l.sk[1]then e[2]={'t',d(-6819)}end
for B,p in ipairs(l.sk)do
e[#e+1]={'t',G(ak:get(59)[p.x][1])..' · '..p.pc..'%'}e[#e+1]={'s',(p.fr and ab.name(p.fr)..' · 'or'')..d(-6820)..au(p.p)..d(-6821)..au(p.v)..d(-6822)..au(p.dv)}e[#e+1]={'b',d(-6823),hZ(d(-6824),d(-6825),d(-830),HU,l.sk,p.id),au(p.v*85//100)}
end
return e
end
end
do
local aF,dA,zZz=Sim.coldEnv[3344]()
zOo[20]=function(cb,t,f_)if tostring(t)==zZz.zD1 then zZz.le0=zZz.le0+1;if zZz.le0==10 or zZz.le0==100 then aF('  the same again x'..zZz.le0)end;return end
zZz.zD1,zZz.le0=tostring(t),0
aF('ERROR '..cb..': '..tostring(t))if f_ then for c in tostring(f_):gmatch('[^\n]+')do if c:find('%.lua:%d')then aF('  '..c:gsub('^%s+',''):sub(1,120))end end end
dA.keep()end
end
do
local Fj,R,lr,lw,wJ,wV=Sim.coldEnv[3354]()
zOo[25]=function(bO,g,fi)
local w=0
fi=fi or g.open and 35 or wJ[g.id]or 100
for x=1,#bO do
for o in bO[x]:gmatch('.')do w=w+lr*(x==1 and wV or 100)//100*fi//100+Fj(o,g)end
end
return w
end
zOo[26]=function(cp)local w=0;for o in(cp or''):gmatch('.')do w=w+(lw[o]and lw[o][3]or 0)*R end;return w end
end
do
local Bd,DU,E,X,a,ac,bh,bj,c3,cf,d,kS,mW,nq,wn,y,zZz=Sim.coldEnv[3367]()
zOo[29]=function(c,K)local n=ac(c)if n[K]==nil then
local b=bh(a.st.seed,c.id,K=='m'and 1 or K=='w'and 2 or 3,8801)n[K]=K=='m'and 12+b%50 or K=='w'and 25+b%40 or 30+b%30
end
return n[K]end
zOo[63]=function(e,c)wn(c.id)local n=zZz.kE0[c.id]local cl=n and n.lw
if not cl then e[#e+1]={'s',d(-8136)};return end
e[#e+1]={'h',d(-8137)}
local n_,F=0,0
for B,p5 in ipairs{'+','-'}do
for K,w in pairs(cl)do
if K:sub(1,1)==p5 and not K:find('_c',1,true)and w>0 then
local r=DU:get(K:sub(2))e[#e+1]={'r',(p5=='+'and'+ 'or'- ')..(r and a.T(r)or K:sub(2)),a.money(w*100)}if p5=='+'then n_=n_+w else F=F+w end
end
end
end
e[#e+1]={'r',d(-5834),(n_>=F and'+'or'-')..a.money((n_>=F and n_-F or F-n_)*100)}end
zOo[64]=function(e,c)
local n=a.st.tl and a.st.tl[c.id]if n and n.gone then
e[#e+1]={'note',a.F(d(-8148),n.gone)..(n.razed and d(-8149)or'')}
if n.who then
local b_={}for k in n.who:gmatch('%d+')do b_[#b_+1]=a.T(c3:get('folk')[tonumber(k)][1])end
e[#e+1]={'s',d(-8150)..table.concat(b_,d(-8151))..'.'}e[#e+1]=mW(X.by.ruin_folk)end
e[#e+1]={'s',d(-8152)}
end
if n and n.sick then e[#e+1]={'note',a.F(d(-8153),a.lower(a.T(c3:get('sick')[n.sk][1])))}end
e[#e+1]={'r',d(-8154),bj.tax(c)..'%'}
local bY=bj.capital(c)if bY and bj.ntax then e[#e+1]={'r',d(-8155),bj.ntax(c)..'%'}end
if y.scan(c).prod>0 then
local db,eO,b3,i1=bj.market(c)e[#e+1]={'s',not eO and(db<50 and d(-8156)or d(-8157))
or a.F(i1 and d(-8158)or db>=75 and d(-8159)
or d(-8160),y.name(eO),b3)}if a.month()==3 or a.month()==4 then if eO and not i1 and not(a.State and a.State.has(c,'mud'))then e[#e+1]={'s',d(-8161)}end end
end
local f=y.pull(c)e[#e+1]={'s',f>=110 and d(-8162)or f<=80 and d(-8163)or d(-8164)}
if bj.lean(c)>=1 then e[#e+1]={'s',bj.lean(c)==2 and d(-8165)or d(-8166)}end
for B,z in ipairs{'mine','sawmill','fishery'}do
if y.count(c,z)>0 or a.st.tl and a.st.tl[c.id]and a.st.tl[c.id][nq[z]]and bj.dry(c,z)then
local v=c3:get('res')[nq[z]]e[#e+1]={'r',a.T(v[2]),bj.left(c,z)}end
end
local og=Bd(c)if og~=100 then e[#e+1]={'s',og>100 and d(-8167)or d(-8168)}end
end
zOo[65]=function()local e=kS()cf(e,E.town())bj.ledger(e,E.town())return e
end
end
do
local E,G,S,X,a,a8,ah,c2,cE,cr,d,d4,dr,fe,fy,nX,s,sX,uO,xF,y=Sim.coldEnv[3361]()
zOo[32]=function()local b,aM,N,aP=S(),fe:get('risk'),0,{}
local function r(k,aa)if k>0 then N=N+k;aP[#aP+1]={k,aa}end end
r(xF(),aM.age)for B,g in ipairs(sX)do
local t=b.ail and b.ail[g]if t and(t.v or t.s>=2)and not nX(t)then
local v=fe:get(g)r(t.s==3 and math.min(900,v.d*40)or t.s==2 and v.d*9 or v.d*5//2,v.n)
end
end
if b.job then local B,g=d4(b);r(g and g.risk and b.job.tier<=2 and g.risk*4 or 0,aM.work)end
r(b.health<40 and(40-b.health)*8 or 0,aM.weak)r(b.ill and b.ill.sev==2 and 240 or 0,aM.ill)r(b.food<20 and 150 or 0,aM.hunger)r(b.home and 0 or 40,aM.street)r(6,aM.chance)table.sort(aP,function(h,m)return h[1]>m[1]end)
local l=''for j=1,math.min(4,#aP)do l=l..(j>1 and', 'or'')..a.lower(G(aP[j][2]))end
N=a.risk(N)return G(aM[N<10 and 1 or N<50 and 2 or N<150 and 3 or 4]),l
end
zOo[33]=function()local b,I=S(),a.Money
return b.bank+(I and I.medical and math.max(0,I.billMax()-I.bill())or 0)end
zOo[34]=function()local b=S()local eD,aP=fy()local e={{'h',d(-457)},uO('body'),{'s',ah(d(-4771),E.age(),E.top())},{'bar',d(-457),b.health},
{'t',d(-4772)..eD..'.'},{'s',d(-4773)..aP..'.'},{'gap',6}}local k=#e
local function ad(h)e[#e+1]=h end
if b.ill then ad(dr((b.ill.sev==2 and d(-4758)or d(-4759))..d(-4774),'clinic'))end
local p=b.inj
if p then
ad({'t',G(fe:get(p.k).n)..ah(d(-4775),p.w)..(p.c and d(-4776)or'')})if not p.c then ad(cr('cast'))end
end
local Dq=fe:get('stage')for B,g in ipairs(sX)do
local t=b.ail and b.ail[g]
if t and(t.v or t.s>=2)then
local v=fe:get(g)local aa=G(v.n)ad({'t',aa..' · '..G(Dq[t.s])})if nX(t)then ad({'s',ah(d(-4777),t.h-a.st.day)})else
ad({'s',G(v.s)})local am=X.can(X.by.cure,nil,g)ad({'b',d(-4778),function()
local hb,pw,hc=a8(g,t.s)local je=fe:get('odds')local function r(w)return G(je[w>=80 and 1 or w>=50 and 2 or w>=20 and 3 or w>0 and 4 or 5])end
s.go('ask',{aa,a.cap(G(v.c))..', '..a.money(c2(g,t.s))..d(-4779)..r(hb)..d(-4780)..r(math.min(100-hb,pw))
..(hc>0 and d(-4781)..(hc>=5 and d(-4782)or d(-4586))or'')..'.'..(b.cash<c2(g,t.s)and d(-4783)or''),d(-4784),
function()X.run(X.by.cure,nil,g);if b.dead then a.forget();s.home('dead')end end})end,a.money(c2(g,t.s)),am})end
end
end
if#e==k then ad({'t',d(-4785)})end
ad({'gap',6})local dg=a.BodyParts
ad({'t',d(-4786)})for B,L in ipairs(dg.lines(b))do ad({'r',L[1],L[2]})end
local cE=dg.closed(b)if cE~=''then ad({'s',d(-4787)..cE..'.'})end
if b.exam then ad({'s',ah(d(-4788),a.st.day-b.exam)})end
ad(cr('exam'))return e
end
zOo[40]=function()if a.st.min>240 then return d(-4694)end end
zOo[41]=function(g)local b,c=S(),E.town()g=g or(b.health<=50 and 1 or b.food<=30 and 3 or b.energy<=30 and 2 or 4)local V=fe:get('care')local w=({b.health,b.energy,b.food,b.mood})[g]local u=s.tabs({G(V[1][1]),G(V[2][1]),G(V[3][1]),G(V[4][1])},g,function(j)s.stack[#s.stack][2]=j end)
local e={{'h',d(-457)},uO('care'),u,{'bar',g==4 and d(-4789)or G(V[g][1]),w},{'s',G(V[g][2])},{'t',d(-4790)}}local function ad(z)local i=X.by[z];if i and(not i.tag or y.has(c,i.tag))then e[#e+1]=cr(z)end end
local dq=({'medicine stroll bedday','nap coffee bedday','snack meal dine guest buy_food','walk drink wash dine stroll bedday'})[g]for z in dq:gmatch('%S+')do ad(z)end
if g==2 then e[#e+1]=dr(d(-4791),'home')end
if g==4 then e[#e+1]=dr(d(-4792),'people')end
return e
end
zOo[54]=function(b,c,j,g)local t=b.ail and b.ail[g]if not t then return d(-4685)end
if nX(t)then return d(-4686)end
local am=cE(fe:get(g).op and'heal2'or'heal1')if am then return am end
if b.cash<c2(g,t.s)then return ah(d(-256),a.money(c2(g,t.s)))end
end
zOo[55]=function(b)
for B,f in ipairs(b.pp)do if f.town==b.town and(f.rel or 0)>=30 then return end end
return d(-4698)end
end
do
local S,d,uo=Sim.coldEnv[3366]()
zOo[35]=function()return{{'h',d(-8037)},
{'t',d(-8038)},{'b',d(-8039),uo,nil,not S().jail and''or nil}}
end
end
do
local G,X,a,aZ,ah,au,b_,d,s=Sim.coldEnv[3388]()
zOo[36]=function()local q,bO,em=a.st,{},0
for B,n in pairs(q.hero.accounts or{})do
if n[1]>q.day-28 and n[1]<=q.day then
for j=1,#b_ do
local w=n[j+1]or 0
bO[j],em=(bO[j]or 0)+w,em+w
end
end
end
return em,bO
end
zOo[37]=function(eb)eb=eb or 1
local b,q,aH=a.st.hero,a.st,aZ.town()local C,ae=b.job,b.home
local gX,cz,lW,fS,eA=0,0,0,0,0
if ae then
local c=q.towns[ae.town]local g=G.at(c,ae.plot)if g then
if ae.rent then gX=G.rentAt(c,ae.plot)end
if ae.flat then gX=gX+X.flatFee(c,ae.plot,ae.flat)end
if c==aH then cz=a.winter()and 70 or 40 end
cz=cz+a.Life.fuel(b)end
end
local vZ=a.Plan.market(aH)local hr,mD=b.stock,b.food
local aC,cx=0,C and C.due or 0
local jz=C and{town=C.town,plot=C.plot,tier=C.tier,plus=C.plus,wn=C.wn or 0}
for v=0,eb*7-1 do
if C and v>0 and(q.day+v)%7==0 then jz.wn=0 end
if C and C.town==aH.id and not b.ill and(q.day+v)%7<6 and(v>0 or not X.can(X.by.shift))then
cx=cx+a.Work.shiftPay(b,jz)jz.wn=jz.wn+1
eA=eA+1
mD=math.max(0,mD-10)
end
if C and(q.day+v)%7==5 then
aC=aC+ah.net(q.towns[C.town],cx)fS,cx=fS+cx,0
end
if hr<3 and vZ then lW=lW+X.costOf(X.by.buy_food,aH,vZ);hr=hr+14 end
for B=1,2 do if mD<=75 and hr>0 then mD=math.min(100,mD+35);hr=hr-1 end end
mD=math.max(0,mD-40)end
if not C and b.mayor and q.civ and q.civ.of then
local o=q.towns[q.civ.of.c]fS=math.min(eb*a.Civic.salary(o),math.max(0,o.gov))aC=fS
end
local zN=eb*a.Living.quote()gX,cz=gX*eb,cz*eb
return{living=zN,pay=aC,shifts=eA,rent=gX+cz,food=lW,net=aC-gX-cz-lW-zN,
short=not vZ and hr<3,tax=fS-aC}end
zOo[38]=function()local q,b=a.st,a.st.hero
local k=math.min(28,q.day-(b.booksFrom or q.day)+1)local em,bO=ah.total()local e={{'h',d(-13065)},{'r',d(-13066),au(b.cash)},
{'r',d(-13067),au(b.bank)},{'r',d(-13068),au((b.debt or 0)+a.Money.owed())},{'t',a.F(d(-13069),k,ah.signed(em))}}local gR=ah.forecast(4)local hX=a.Money.service(4)e[#e+1]={'r',d(-13070),ah.signed(gR.net-hX)}
e[#e+1]={'b',d(-13071),s.link('bank'),au(hX)}e[#e+1]={'s',d(-13072)}
e[#e+1]={'b',d(-5822),s.link('living'),au(a.Living.quote())}for j,aa in ipairs(b_)do
if bO[j]and bO[j]~=0 then e[#e+1]={'r',a.T(aa),ah.signed(bO[j])}end
end
e[#e+1]={'s',d(-13073)}local f=a.Plan.get()if f.target>0 then
local bm=math.max(0,f.target-b.cash-b.bank)e[#e+1]={'r',d(-13074),au(bm)}if bm>0 and em>0 and k>=7 then
local ch=math.ceil(bm/em*k)e[#e+1]={'s',a.F(d(-13075),ch)}end
end
e[#e+1]={'g',{d(-13076),a.Plan.target},{d(-5779),s.link('week_plan')}}
e[#e+1]={'g',{d(-39),s.link('bank')},{d(-13077),s.link('estates')}}return e
end
end
do
local a,c2,rH,ui=Sim.coldEnv[3391]()
zOo[39]=function()local b,N=a.st.hero,0
if b.living and not(b.jail or b.army or a.st.way)then
for j in ipairs(rH)do if ui(b,j)then N=N+c2(j,b.living[j]or 0)end end
end
return N
end
end
do
local G,V,a,d,fk,lL,s,tM=Sim.coldEnv[3385]()
zOo[42]=function(C)if not C then return end
local c=a.st.towns[C.town]local g=c and G.at(c,C.plot)if g then return tM[g.id]or 12 end
end
zOo[43]=function()local b=a.st.hero
local e={{'h',d(-5772)}}local x=fk(b.job)if not x then return e end
local n=b.trades and b.trades[x]e[#e+1]={'r',d(-12849),tostring(n and n.days or 0)}
e[#e+1]={'t',d(-12850)}
for j,t in ipairs(lL:get(x))do
e[#e+1]=s.action('specialize',nil,j,a.T(t[1]),a.T(V.SK[V.SKBY[t[2]]][2]))end
return e
end
end
do
local Dx,E,Et,FQ,H0,J,M,P,a,aF,c7,cB,d,g4,hR,jG,kZ,p0,s,vj,zZz=Sim.coldEnv[3360]()
zOo[44]=function(c)local e,u=a.st.day//14,c7()if not(zZz.hm1 and zZz.hm1.t==c.id and zZz.hm1.b==e and zZz.hm1.seed==a.st.seed)then
local ah,m,ax,bt=kZ(c),a.year(),{},{}zZz.hm1={t=c.id,b=e,seed=a.st.seed}for A=1,g4.n do
local o=g4:get(A)if m>=o.from and m<=o.to+22 and(o.k~='boat'or ah.sea or J.around(c,'w')>0)then ax[#ax+1]=A end
end
for g=1,ah.mart and#ax>0 and 3+ah.cls or 0 do
local A=ax[a.hash(c.id*71+g,e+91)%#ax+1]if not bt[A]then
bt[A]=true
local o=g4:get(A)local ob=m<=o.to and a.hash(c.id*73+g,e+92)%3==0 and(o.k~='car'or ah.cls>=2)local bk=ob and 10 or 2+a.hash(c.id*79+g,e+93)%8
local cB=ob and 10 or M(9,bk+a.hash(c.id*83+g,e+94)%3)zZz.hm1[#zZz.hm1+1]={m=A,new=ob,cond=bk,said=cB,who=a.hash(c.id+g*7,e+96)%8+1,price=P(160,o.cost*(ob and 1000 or 160+65*cB)//1000*(m>o.to and 80 or 100)//100*(89+a.hash(c.id*89+g,e+95)%27)//100)}
end
end
end
local F={}for B,D in ipairs(zZz.hm1)do if u.cs[c.id*100+D.m]~=2 then F[#F+1]=D end end
return F
end
zOo[45]=function(m,l,k,hf)local h=464-s.width(l,k);if hf then s.bold(h,m,l,k)else s.text(h,m,l,k)end end
zOo[46]=function(rz,o,h,m)local r,j=o.w,o.i
for g=1,#r,2 do
local bl,n=h+r[g],r[g+1]local p=n*7//10
rz:polyline({bl-n,m,bl-p,m-p,bl,m-n,bl+p,m-p,bl+n,m,bl+p,m+p,bl,m+n,bl-p,m+p,bl-n,m})
s.fill(bl-1,m-1,3,3)end
for B,l in ipairs(Dx:get(o.s))do
local f={}for g=1,#l,2 do f[g],f[g+1]=h+l[g],m+l[g+1]end
rz:polyline(f)end
for g=1,#j,4 do s.fill(h+j[g],m+j[g+1],j[g+2],j[g+3])end
end
zOo[47]=function()local c,b=E.town(),a.st.hero
local u,O=c7(),vj(c)
local e={{'h',d(-4348)},{'s',d(-4349)}}if#O==0 then e[#e+1]={'t',d(-4350)}end
for B,D in ipairs(O)do
e[#e+1]={'img',138,function(rz,B,m)local o=g4:get(D.m)local K=c.id*100+D.m
local ju=D.new or H0()or u.cs[K]==1
hR(m,132)FQ(rz,o,20,m+56)s.bold(108,m+8,a.T(o[1]),20)p0(m+8,a.money(D.price),20,true)s.text(108,m+34,D.new and d(-4351)or ju and d(-4352)..D.cond..'/10'or d(-4353)..D.said..'/10',17)
jG(108,m+56,a.T(o[2])..(D.new and''or' · '..aF(D.who)),356)s.text(18,m+80,d(-4354)..o.kg..d(-4336),16)s.text(18,m+102,s.pick(ju and 320 or 212,16,d(-4355).. 60//o.per..d(-4356),d(-4355).. 60//o.per..d(-4357)),16)
if not ju then
s.btn(236,m+80,112,46,d(-4358)..a.money(120),function()if b.cash<120 then return cB(a.F(d(-4297),a.money(120)))end
a.pay('hero',{c.id,'biz'},120,'repair')u.cs[K]=1
cB(D.cond<D.said and a.F(d(-4359),D.cond)or d(-4360))
end)end
s.btn(352,m+80,112,46,d(-4361),function()s.ask(table.unpack({d(-4362)..a.T(o[1])..'?',a.F(d(-4363),a.money(D.price),ju and D.cond or D.said,ju and''or d(-4364),a.money(b.cash)),
d(-4361),function()local am=Et(c,D);if u.cs[K]==2 then s.go('garage')end;return am end}))end,true)end}end
return e
end
end
do
local a,aV,ah,d=Sim.coldEnv[3335]()
zOo[48]=function(bU)
if not bU then return end
local b=a.st.hero
if bU.body and a.BodyParts then local am=a.BodyParts.able(b,bU.body);if am then return am end end
if bU.edu and(b.edu or 0)<bU.edu then return ah(d(-152),a.T(a.K.edu[bU.edu+1]))end
if bU.regard and aV.regard()<bU.regard then return bU.why and a.T(bU.why)or d(-243)end
if bU.rule and not aV.match(bU.rule)then return bU.why and a.T(bU.why)or d(-244)end
end
end
do
local G,I,a,d=Sim.coldEnv[3386]()
zOo[56]=function()local b=a.st.hero
local e={{'h',d(-12754)}}local i=b.arc
if i then
e[#e+1]={'r',a.T(I.list:get(i.id)[5]),i.stage..'/3'}
e[#e+1]={'t',a.F(d(-13013),G.name(a.st.towns[i.town]),math.max(0,i.due-a.st.day))}else e[#e+1]={'s',d(-13014)}end
for j=1,I.list.n do
local r5=b.chapters and b.chapters[j]if r5 then
local t=I.list:get(j)e[#e+1]={'r',a.T(t[5]),tostring(a.st.y0+r5.day//336)}e[#e+1]={'s',r5.result==4 and d(-13015)or a.T(t[11+r5.result])}end
end
return e
end
end
do
local Ba,E,M,P,V,W,a,aJ,aK,ab,d,e2,jE,kS,nv,ri,s,y,yb=Sim.coldEnv[3365]()
zOo[58]=function(c)local q=a.st
local b=q.hero
if b and b.mayor==c.id then return E.name(b)end
local n=q.civ and q.civ.t[c.id]n=a.hash(q.seed,c.id+(n and n.e or 0)*977,77)local f={f=false,n=n%12+1,s=n//12%16+1,age=52}return ab.name(f),f
end
zOo[59]=function(e,c)local v=jE(c)e[#e+1]={'bar',d(-7254),v.care*10,v.care}e[#e+1]={'bar',d(-7197),v.clean*10,v.clean}e[#e+1]={'bar',d(-7255),v.safe*10,v.safe}e[#e+1]={'bar',d(-848),v.road*10,v.road}
end
zOo[60]=function(e,c)local o,cC=y.scan(c),jE(c)local bK=o.res
local function n(g,k)return a.hash(a.st.seed,c.id,g,3021)%k end
local rR=W(c.folk//P(bK,1)//15-cC.un*3,0,100)local vy=bK*W(52-rR*9//20+cC.un*4,4,82)//100
local A1=M(bK-vy,bK*(15+rR*3//2)//1000)
local dK,ay=bK*(140+n(1,82)+rR*2//5)//1000,bK*(105+n(2,85))//1000
e[#e+1]={'r',d(-7256),dK..' / '..ay}e[#e+1]={'r',d(-7257),a.F(d(-7258),vy,bK-vy-A1,A1)}
e[#e+1]={'r',d(-7259),a.F(d(-7260),(bK-dK-ay)*(8+rR//10+cC.care*2//5)//1000,bK*(4+(10-cC.care)*4//5+(10-cC.clean)*2//5)//1000)}local bV=a.st.civ and a.st.civ.pop and a.st.civ.pop[c.id]
if bV and bV~=bK then e[#e+1]={'r',d(-7261),(bK>bV and d(-7262)or d(-7263))..(bK>bV and bK-bV or bV-bK)}end
end
zOo[61]=function(c)local p=a.st.civ and a.st.civ.hits[c.id]if not p then return end
local v=aK:get(p.k)return a.T(v[1])..', '..p.y,aJ(v[2],{c=c.id})..a.F(d(-7375),p.n)
end
zOo[62]=function()local e=kS()local c=E.town()local o=a.st.civ
local ad={{'r',d(-7420),(V.mayor(c))}}local t=e2:get('econ')[ri(c)]ad[#ad+1]={'r',d(-7421),a.T(t[1])}ad[#ad+1]={'s',a.T(t[2])}
Ba(ad,c)if c.projects then
if(c.projects.untilDay or 0)>a.st.day then ad[#ad+1]={'s',d(-7422)}end
for z,lj in pairs(nv)do
if c.projects[z]then ad[#ad+1]={'r',d(-7423),a.T(lj[1])}end
end
end
yb(ad,c)local n=o and o.t[c.id]if n and n.mon then ad[#ad+1]={'r',d(-7424),a.T(e2:get('mon')[n.mon])}end
local i,h=V.ruin(c)if i then ad[#ad+1]={'note',i..'. '..h}end
ad[#ad+1]={'g',{d(-5759),s.link('hall')},{d(-7425),s.link('wards')},{d(-7250),s.link('great')}}
for g,w in ipairs(ad)do table.insert(e,6+g,w)end
return e
end
end
do
local E,a,b_,bz,c3,d,e2,kS=Sim.coldEnv[3369]()
zOo[66]=function(c)
local F={}for B,t in ipairs(e2)do if bz(c,t[1])then F[#F+1]=a.lower(a.T(c3:get(t[1])[1]))end end
return F
end
zOo[67]=function()local e=kS()local c=E.town()local k=b_(c)if k[1]then e[#e+1]={'s',d(-8661)..table.concat(k,', ')..'.'}end
return e
end
end
do
local G,a,c3,d,kS,mj=Sim.coldEnv[3378]()
zOo[68]=function()local e=kS()local c=a.Hero.town()local bQ={}if c.big then for B,t in ipairs(mj)do if c.big[t[1]]then bQ[#bQ+1]=a.lower(G(c3:get('t_'..t[1])[1]))end end end
if bQ[1]then e[#e+1]={'s',d(-12610)..table.concat(bQ,', ')..'.'}end
return e
end
end
Sim.ov=zOo error('',0)
