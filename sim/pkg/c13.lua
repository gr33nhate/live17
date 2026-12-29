local zOo={}
do
local A4,E,FY,G,HA,HQ,HR,IK,J,N,R,S,a,a3,ah,ak,b3,cT,cp,d,lJ,nR,on,ov,pT,ri,s,vz,y,yv,zZz=Sim.coldEnv[3369]()
zOo[1]=function()local b,e,c=S(),lJ(),E.town()local _=a.st.day
if not e then
zZz.bK1=zZz.bK1 or{n=1,s=1}return{{'h',d(-5291)},{'s',d(-8530)},{'img',176,cp},
{'t',d(-8531)},
{'b',d(-8532)..G(ak:get('names')[zZz.bK1.n]),function()zZz.bK1.n=zZz.bK1.n%10+1 end},{'b',d(-8533)..a.lower(G(ak:get('style')[zZz.bK1.s][1])),function()repeat zZz.bK1.s=zZz.bK1.s%8+1 until IK(zZz.bK1.s)end},{'b',d(-8534),function()
a.st.band={nm=zZz.bK1.n,st=zZz.bK1.s,sk=8,m={},songs={},recs={},pop={},last={},tour={},tie=20,n=0,next=_+20,reh=-1,best=0,f=0}cT({'25N','25N'},ak:get('names')[zZz.bK1.n])zZz.bK1=nil
end}}end
local bj=e.pop[c.id]or 0
local F={{'h','«'..G(ak:get('names')[e.nm])..'»'},{'s',A4(e.f)..d(-8536)..e.n},{'s',G(ak:get('style')[e.st][1])..d(-8537)..e.sk..(#e.m>0 and d(-8538)..e.tie or'')},{'bar',d(-8539),e.f},
{'s',(e.roy or 0)>0 and d(-8540)..a.money(e.roy)..d(-1733)or d(-8541)}}F[#F+1]=s.tabs({d(-8542),d(-8543),d(-8544),d(-8545)},zZz.cm0,function(g)zZz.cm0,zZz.gw2=g,nil end)
local function ad(h)F[#F+1]=h end
if zZz.cm0==1 then
ad({'img',176,cp})ad({'t',d(-8546)..bj//10 ..d(-8547)..(e.last[c.id]and _-e.last[c.id]<28 and d(-8548)or d(-8549))})
for g=1,5 do
local eP=ak:get('hall')[g]if FY(c,eP)then
local an=HA(e,c,g,eP)ad({'b',G(eP[1]),function()vz(e,c,g)end,d(-8550)..yv(e,c,g,eP)..(eP[3]>0 and d(-8551)..a.money(eP[3]*R)or''),an or nil})end
end
ad({'b',d(-8552),function()HR(e)end,nil,e.reh==_ and d(-8553)or nR(120,14)or nil})elseif zZz.cm0==2 then
local g_=J.roadsOf(c.id)
if#g_==0 then ad({'t',d(-8554)})end
for k,n in ipairs(g_)do
if k<=8 then
local z=n[1]==c.id and n[2]or n[1]local ju=not e.last[z]or _-e.last[z]>=28
ad({'b',y.name(a.st.towns[z]),function()s.go('trip',z)end,d(-8555)..(e.pop[z]or 0)//10 ..(ju and''or d(-8556))})end
end
elseif zZz.cm0==3 then
if#e.songs==0 then ad({'t',d(-8557)})
else
ad({'img',#e.songs*30,function(t,h,m)local jz=ak:get('songk')for g,l in ipairs(e.songs)do
local bu=m+(g-1)*30
s.text(h,bu+2,b3(l)..', '..G(jz[l.k]),16)for j=1,10 do if j<=l.q then s.fill(h+316+j*13,bu+4,9,12)else t:rect(h+316+j*13,bu+4,9,12)end end
end
end})end
local en=e.wr and 6-(_-e.wr)or 0
local an=en>0 and d(-8558)..en..'.'or nR(180,18)if an then ad({'s',an})else
local aO={'g'}for g=1,3 do aO[g+1]={d(-8559)..G(ak:get('songk')[g]),function()ri(e,g)end}end
ad(aO)end
ad({'b',ah(d(-8560),a.money(60*R)),function()ov(e,c)end,nil,HQ(e,c)})ad({'s',d(-8561)})
else
local rN=ak:get('inst')local function aO(A,aY,a0)ad({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(rN[A.i])..' '..A.sk..d(-8562)..(a0 and''or d(-8563)..A.h),16)
end})ad({'b',aY,a0})end
for g,A in ipairs(e.m)do
ad({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(rN[A.i])..' '..A.sk..d(-8563)..A.h,16)s.btn(h+336,m+8,112,44,d(-8564),function()
s.ask(d(-8565),a.People.name(A)..d(-8566),d(-8564),function()a3(e,g);pT(e,-6)end)end)end})end
if#e.m<4 then
local L=on(e,c)
ad({'s',#L>0 and d(-8567)or d(-8568)})for B,A in ipairs(L)do
ad({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)
s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,s.pick(262,16,G(rN[A.i])..d(-8569)..A.sk..d(-8562),G(rN[A.i])..', '..A.sk..'/100'),16)s.btn(h+336,m+8,112,44,d(-8570),function()if A.sk>35+e.f and A.sk>e.sk+25 then return a.note(d(-8571))end
e.m[#e.m+1]=A;e.tie=N(5,e.tie-12)a.note(a.People.name(A)..d(-8572))end)end})end
else ad({'s',d(-8573)})end
end
return F
end
end
do
local E,a,d,lO=Sim.coldEnv[3340]()
zOo[2]=function(b,c,j,h)if(h or 0)<=0 or b.cash<h then return d(-521)end end
zOo[49]=function(b)if b.stock<1 then return d(-481)end
if b.food>75 then return d(-482)end
end
zOo[50]=function(i)
local m=a.year()return not(i.y0 and m<i.y0 or i.y1 and m>i.y1 or i.rich and a.st.hero.cash<lO(i,E.town(),0)//2)end
zOo[53]=function(b)b.stock=b.stock-1;E.fx({food=35});return d(-483)end
end
do
local E,Gl,J,V,a,d,fa,s,wL,y,ye=Sim.coldEnv[3350]()
zOo[3]=function(i,j)if type(i)=='string'then i=V.by[i]end
local b=a.st.hero
local cL=i.id=='put'and b.cash or b.bank
return{'b',a.T(i.name),function()s.sum(a.T(i.name),(i.id=='put'and d(-793)or d(-794))..a.money(cL),cL,a.T(i.name),function(k)
local W,an=V.run(i,j,k)return not W and an or nil
end)end,a.money(cL),cL<=0 and(i.id=='put'and d(-795)or d(-796))or V.can(i,j,1)}end
zOo[51]=function(c,c1)local bx,F={},{}for B,j in ipairs(y.find(c,c1))do
local Q=y.kindOf(c.plots[j])if not bx[Q]then bx[Q]=true;F[#F+1]=j end
end
return F
end
zOo[52]=function(eL)local c=E.town()local ab
for B,o in ipairs(V.CATS)do if o[1]==eL then ab=a.T(o[2])end end
local e,l4={{'h',ab}},{}for B,i in ipairs(V.list)do
if i.cat==eL and V.shown(i)then
if not i.tag then
if i.id~='letter'then e[#e+1]=fa(i)end
elseif i.id=='put'or i.id=='take'then
if y.has(c,i.tag)then
local b=a.st.hero
e[#e+1]=s.moneyRow(i,nil)else l4[#l4+1]=i end
elseif i.id=='letter'then
if not y.has(c,i.tag)then l4[#l4+1]=i end
else
local Z=Gl(c,i.tag)for B,j in ipairs(Z)do e[#e+1]=fa(i,j,nil,a.T(y.at(c,j).name)..': '..a.T(i.name))end
if#Z==0 then l4[#l4+1]=i end
end
end
end
if#l4>0 then
e[#e+1]={'gap',8}
e[#e+1]={'t',d(-807)}for B,i in ipairs(l4)do
local z,af=J.nearest(c.id,i.tag)e[#e+1]={'s',a.T(i.name)..' — '..(z and a.F(d(-808),y.name(a.st.towns[z]),a.span(af.mins))or d(-809))..'.'}
end
e[#e+1]={'b',d(-810),function()s.home('map')end}end
return e
end
zOo[57]=function()local q,c=a.st,E.town()local o=y.scan(c)local r,u,C=y.labour(c)local e={{'h',y.name(c)..', '..y.class(c)},
{'r',d(-966),a.F(d(-967),o.res,o.cap-o.res)},{'r',d(-932),a.F(d(-968),C,r)},{'r',d(-969),tostring(r-u)},
{'r',d(-970),J.natName(J.natOf(c))..(c.cap and d(-938)or'')},{'r',d(-971),a.money(c.gov)},{'gap',6},{'t',d(-972)}}
table.insert(e,7,{'b',d(-973),function()s.go('local_history',c.id)end})local k={}for j=1,#c.plots do local eL=ye(c,j);k[eL]=(k[eL]or 0)+1 end
for B,eL in ipairs(wL)do
if k[eL[1]]then e[#e+1]={'b',a.T(eL[2]),function()s.go('list',eL[1])end,tostring(k[eL[1]])}end
end
if y.rail(c)then e[#e+1]={'s',d(-974)}end
return e
end
end
do
local E,EG,G,HS,I,M,N,R,S,X,a,aL,ah,at,cG,d,d4,dH,gw,i1,iT,j3,j5,k6,s,u4,y,zD,zZz=Sim.coldEnv[3364]()
zOo[4]=function(g)for B,L in ipairs(dH().ln)do if L.k==g then return L end end end
zOo[5]=function()local b,c=S(),E.town()if(b.insolvent or 0)>a.st.day then return 0 end
local dP,aK=b.job and a.Work.weekPay(b,b.job)*8 or a.st.civ and a.st.civ.of and a.wx(1240)*8 or 0,false
for j=1,#c.plots do if c.plots[j]>>16&3==2 then aK=true;dP=dP+y.price(c,j)//4 end end
for B,L in ipairs(dH().ln)do if L.k~='s'then dP=dP-L.p end end
if b.traits and b.traits.record then dP=dP//2 end
if aK and dP<1000*R then dP=1000*R end
if dP>0 then dP=dP//100*a.Self.lean(c)end
if(b.auditUntil or 0)>a.st.day then dP=dP+dP//5 end
if a.Press.active("panic",c.id)then dP=dP//2 end
return X(dP,0,4000000)//1000*1000
end
zOo[6]=function(eh)local O,cI=0,0
local A=a.st.mon
if A then for B,L in ipairs(A.ln)do
local f=L.p
cI=N(cI,L.s)for j=1,eh do
f=f+zD(f,L.r)local cO=M(L.w,f)O,f=O+cO,f-cO
end
end end
return O,cI
end
zOo[7]=function()local b,A,c=S(),dH(),E.town()local bj=y.has(c,'bank')local e={{'h',d(-5962)},{'r',d(-5963),at(b.bank)..d(-5964)}}
local h_=I.service(1)if h_>0 then
e[#e+1]={'r',d(-5965),at(h_)}e[#e+1]={'r',d(-5966),at(iT(b)*2//5)}end
if(b.insolvent or 0)>a.st.day then e[#e+1]={'s',d(-5967)..' '..(b.insolvent-a.st.day)}end
if bj then
e[#e+1]=s.moneyRow('put')e[#e+1]=s.moneyRow('take')else e[#e+1]={'s',d(-5968)}end
if b.debt then
e[#e+1]={'r',d(-1589),at(b.debt)}e[#e+1]={'b',d(-5969)..at(M(b.debt,10*R)),function()a.Story.repay()end}
end
for k,L in ipairs(A.ln)do
e[#e+1]={'r',G(aL[L.k]),at(L.p)}e[#e+1]={'s',d4(L.r)..d(-5970)..at(L.w)..d(-5971)..G(j3:get('stage')[M(4,L.s)+1])}e[#e+1]={'b',d(-5972),function()
s.sum(G(aL[L.k]),d(-5973)..at(L.p)..d(-5974)..at(b.cash),M(L.p,b.cash),d(-5975),function(w)HS(k,w)end)end,nil,b.cash<=0 and d(-795)or nil}end
if#A.ln==0 and not b.debt then e[#e+1]={'s',d(-5976)}end
if not bj then return e end
local dP=I.limit()e[#e+1]={'t',dP>0 and ah(d(-5977),at(dP))or d(-5978)}
if u4('g')then e[#e+1]={'s',d(-5979)}elseif dP>0 then
e[#e+1]={'b',d(-5980),function()s.sum(d(-5981),d(-5982),dP,d(-5983),function(tF)
s.go('loan',{k='g',c=tF,fn=function()return true end,d=1,y=2})end)end,d(-5680)..at(dP)}end
local AG=b.job
for B,f in ipairs(b.pp)do if f.rel>=60 then AG=true end end
e[#e+1]={'b',cG(d(-5984)),function()gw(d(-5985),cG(d(-5986)),d(-5987),function()EG('s',120*R,75,8*R)end)end,nil,
a.Hero.held(b)or(b.insolvent or 0)>a.st.day and d(-5988)or u4('s')and d(-5979)or not AG and d(-5989)or nil}
return e
end
zOo[8]=function(j)local c,b=E.town(),S()local p=j and i1(c,j)if not p or p.d.a then return{{'h',d(-6137)},{'b',d(-1070),function()s.back()end}}end
local e={{'h',d(-6138)..a.lower(G(p.k.name))},{'t',d(-6139)},{'s',k6(p)}}
s.pad(e,b.cash//100,function()return zZz.O2 end,function(w)zZz.O2=w end)e[#e+1]={'b',ah(d(-6140),at(zZz.O2*100)),function()if j5(p,zZz.O2*100)then s.back()end end,nil,zZz.O2<1 and d(-766)or nil}
return e
end
end
do
local a,ky=Sim.coldEnv[3360]()
zOo[9]=function(ab)if not(ctx and ctx.storage)then return end
local am,q2,BM
for B,x in ipairs({ab,ab..'b'})do
local l=ky(x)local n_,g=(l and l:sub(1,2)=='S2'and l or''):match('()\n#(%d+)$')if n_ then
g=tonumber(g)local dZ,c=pcall(a.parse,l,3,n_-1)
if dZ and type(c)=='table'and(not q2 or g>q2)then am,q2,BM=c,g,x end
end
end
return am,q2,BM
end
end
do
local G,a,ak,d,ik,rH,sQ,z_=Sim.coldEnv[3374]()
zOo[10]=function()return ik('simhall.txt')or{}end
zOo[11]=function(j)local u=rH()[j]if not u then return{{'h',d(-10059)}}end
local e={{'h',d(-10060)},{'t',G(u.n)..' ('..u.b..' — '..u.d..'), '..G(ak:get(23+u.k)[4])..'. '..z_(u)..'.'},{'t',sQ(u.sc)..': '..u.sc..'/100.'},{'t',u.w and'«'..G(u.w)..'»'or''}}for B,A in ipairs(u.x)do local l=a.L(A[2],A[3]);if l~=''then e[#e+1]={'s',A[1]..' · '..l}end end
return e
end
end
do
local G,a,aO,aX,at,d,s=Sim.coldEnv[3383]()
zOo[12]=function(w)if w and w[1]>0 then return'$'..w[1]..string.format('%06d.%02d',w[2]//100,w[2]%100)end
return a.money(w and w[2]or 0)end
zOo[13]=function()local q,b=a.st,a.st.hero
local e={{'h',aX.name()},{'s',a.Secret.title(b)}}aO(e,'Возраст','Age',aX.age())aO(e,'Происхождение','Origin',a.Story.originTitle()or G.name(q.towns[b.born or b.startTown or b.town]))aO(e,'Образование','Education',b.edu..'/3')
aO(e,'Смен за жизнь','Shifts worked',b.shifts)aO(e,'Построено','Buildings built',b.built or 0)for B,C in ipairs(b.posts or{})do
local c=q.towns[C.town]e[#e+1]={'s',(q.y0+C.day//336)..' · '..G.name(c)..' · '..a.Work.postName(C.k,C.plot,C.tier,q.y0+C.day//336)}
end
e[#e+1]={'s',a.F(d(-12751),q.y0+(b.sinceBio or q.day)//336)}aO(e,'Получено','Received',at(b.earnedLife))aO(e,'Потрачено','Spent',at(b.spentLife))
aO(e,'Деньги и вклад','Cash and savings',a.money(b.cash+b.bank))aO(e,'Дети','Children',#(q.fam and q.fam.kids or{}))if q.fam and q.fam.gk and q.fam.gk[1]then aO(e,'Внуки','Grandchildren',#q.fam.gk)end
aO(e,'Знакомые','Contacts',#b.pp)local am
for B,f in ipairs(b.pp)do if not am or f.rel>am.rel then am=f end end
if am then
aO(e,'Самый близкий','Closest contact',a.People.name(am))if b.dead and am.rel>=60 then e[#e+1]={'s',a.F(d(-12752),a.People.name(am))}end
end
aO(e,'Спасено жизней','Lives saved',a.Check.n('saved'))aO(e,'Выпущено учеников','Pupils taught',a.Check.n('taught'))aO(e,'Сдержано обещаний','Promises kept',a.Check.n('kept'))aO(e,'Судебные дела','Legal cases',b.cases or 0)for B,z in ipairs(a.Press.history)do
local k=b.periods and b.periods[z]if k then e[#e+1]={'r',a.T(a.Press.KINDS:get(z).t),tostring(k)}end
end
if b.dead then aO(e,'Причина смерти','Cause of death',a.T(aX.CAUSE[b.dead.cause]or aX.CAUSE.ill))end
e[#e+1]={'g',{d(-12753),s.link('deeds')},{d(-12754),s.link('chapters')},
{d(-12755),s.link('perks')},{d(-12756),s.link('rep')}}return e
end
end
do
local a,aV,bs,d=Sim.coldEnv[3398]()
zOo[14]=function(b)local c,k,qb=aV.tags(b),bs.n,a.Rep.get
return k('saved')>=2 and d(-13527)
or qb('crime')>=60 and aV.trail('honest')<=-6 and d(-13528)or c.mayor and d(-13529)or aV.class(b)==5 and d(-16551)
or bs.sk('med')>=60 and d(-13531)or(k('taught')>=3 or bs.sk('teach')>=60)and d(-13532)or qb('workers')>=60 and d(-13533)or(a.st.fam and a.st.fam.kids and#a.st.fam.kids>=4)and d(-13534)
or k('ruin')>=1 and aV.class(b)==1 and d(-13535)or(b.fame and b.fame[b.town]or 0)>=80 and d(-6321)or aV.trail('honest')>=6 and d(-16552)or aV.trail('kind')>=6 and d(-13537)
or aV.trail('crook')>=6 and d(-13538)or d(-16553)end
end
do
local Ao,Cv,E,E7,G,IA,Id,Ig,M,N,S,Z,a,aC,aM,aR,aa,ag,ak,at,b3,bE,ba,bi,cF,cU,cl,d,d5,eH,eX,f8,fX,g2,gU,gb,h1,hL,is,j5,jZ,k1,lU,mc,n1,q,s,tt,x5,xX,y=Sim.coldEnv[3365]()
zOo[15]=function(a0,i,e)return function()a0(i,e)end end
zOo[16]=function()local l=q()mc(E.town())local e,r={{'h',d(-6743)}},0
local rR=fX()
if not rR[1]then e[2]={'t',d(-6745)}end
if rR[1]then
local O=0
for B,K in ipairs(rR)do local c,j=is(K);O=O+y.yield(c,j)end
e[#e+1]={'b',d(-6746)..#rR,cU(s.go,'estates'),at(O)..d(-1767)}end
for B,p in ipairs(l.sk)do r=r+p.v end
e[#e+1]={'b',d(-6747),cU(s.go,'biz_open')}
e[#e+1]={'b',d(-6748),cU(s.go,'biz_stake'),r>0 and at(r)or nil}e[#e+1]={'b',d(-6749),cU(s.go,'biz_big')}return e
end
zOo[17]=function(fp)for B,K in ipairs(fX())do if q().f[K][fp]then return q().f[K],K end end end
zOo[18]=function(e,fp,ab,av,z)local x,K=n1(fp)if K then return e,K,x end
local c=E.town()
local g=ag.list[ag.by[z]]local ap=y.cost(c,g)+y.land(c)e[#e+1]={'s',av}e[#e+1]={'b',ab,d5(c,ag.by[z]),at(ap),aR(c,g)}end
zOo[19]=function()local l=q()mc(E.town())local e={{'h',d(-6811)},{'t',d(-6812)}}
local B,K,x=xX(e,'bl',d(-6813),d(-6814),'bank')
if K then e[#e+1]={'b',d(-5962)..' · '..y.name((is(K))),cU(s.go,'biz_one',K),at(x.dp)}end
B,K,x=xX(e,'tn',d(-6815),d(-6816),'paper')
if K then e[#e+1]={'b',d(-6817)..' · '..y.name((is(K))),cU(s.go,'biz_one',K),d(-6818)..x.cc}end
return e
end
zOo[21]=function(K)return a.st.towns[K//1000],K%1000 end
zOo[22]=function(K)local c,j=is(K)local g=cl(c,j)return c,j,g,g and q().f[K]end
zOo[23]=function(K)local c,B,g,x=Z(K)if not x then return f8()end
local gL,ap=g.cat=='prod',a.px(ag.cost(g))local da,b0=ak:get(49)[gL and(x.b or 1)or 6][5],2+g.jobs//10
local e={{'h',d(-6767)},{'r',d(-6800),G(da[x.g])}}
if da[x.g+1]then e[3]={'b',d(-4362)..G(da[x.g+1]),cU(hL,K,'g'),at(ap*15//100*x.g)}end
e[#e+1]={'s',d(-6801)..#x.rm..d(-1576)..b0..(gL and x.lv>gb(x)and d(-6802)or'')}
for k,d6 in ipairs(ak:get(48))do
local cL=select(2,x.rm:gsub(d6[1],''))if cL>0 then e[#e+1]={'s',G(d6[2])..(d6[3]and': '..G(d6[3])or'')..(cL>1 and' x'..cL or'')}end
end
local B,j=is(K)e[#e+1]={'b',d(-6803),function()s.go('house',{t=c.id,i=j})end}
return e
end
zOo[24]=function(K)
local c,j,g,x=Z(K)if not x then return f8()end
local f,b2=c.plots[j],ak:get(51)local cp,Y=y.stageOf(f),jZ[g.id]and ak:get(jZ[g.id])local ih,ap=Y and G(Y[x.o])or'',a.px(ag.cost(g))if x.b then ih=G(ak:get(49)[x.b][3][M(3,x.lv)])end
local e={{'h',b3(K)},{'s',y.name(c)..(ih~=''and' · '..ih or'')}}
if cp==1 then e[3]={'t',d(-6750)};return e end
e[#e+1]={'r',d(-951),at(y.yield(c,j))..d(-1767)}
e[#e+1]={'r',d(-6751),at(x.w or 0)}e[#e+1]={'s',d(-6752)..M(12,N(0,y.count(c,g.id)-1)*2)..'%'..(x.family and d(-6753)or'')}e[#e+1]={'r',d(-6754),y.condOf(f)..'/10'}
if cp==2 then
e[#e+1]={'b',d(-6755),cU(cF,K,false),at(ap//20)}else
e[#e+1]={'s',x.m>0 and aa.name(x.mp and bE(K,x.mp)or bE(K,300+x.m))..', '..at(Ao(c,j,x.m))..d(-6756)..G(b2[7][x.m])..'.'
or d(-6757)}lU(e,{{'1fc','1fc'},b2[1][1],b2[1][2],b2[1][3]},x,'m',-1)
if not(x.bl or x.tn)then e[#e+1]={'s',d(-6759)};lU(e,b2[2],x,'pm')end
if Y then
e[#e+1]={'bar',d(-6760),x.r}e[#e+1]={'s',d(-6761)}
for D=1,4 do e[#e+1]={'b',(x.o==D and'[x]  'or'[  ]  ')..G(Y[D])..(x.hm==gU()and x.ho==D and d(-6762)or''),function()x.o=D end}end
e[#e+1]={'b',d(-6763),cU(IA,K)}end
if x.lv<(g.cat=='prod'and 3 or 4)then
local h=x.b and d(-6764)..G(ak:get(49)[x.b][3][x.lv+1])or d(-6765)e[#e+1]={'b',h,function()local et,F9=is(K);s.go('house',{t=et.id,i=F9})end,at(ap*3//10*x.lv)}e[#e+1]={'s',d(-6766)}
end
e[#e+1]={'b',d(-6767),cU(s.go,'biz_gear',K)}local n=x.rv
if g.id~='bank'and g.id~='paper'then e[#e+1]={'b',n and n.m~='gone'and d(-6768)..n.sh..'%'or d(-6769),cU(s.go,'biz_rival',K)}end
if x.bl then
e[#e+1]={'bar',d(-6770),x.tr}e[#e+1]={'r',d(-6771),at(x.dp)}e[#e+1]={'r',d(-6772),at(x.dp*Cv(x)//100)}e[#e+1]={'s',d(-6773)}
lU(e,b2[3],x,'bl')end
if x.tn then
e[#e+1]={'r',d(-6774),tostring(x.cc)}e[#e+1]={'bar',d(-6775),x.r}lU(e,b2[4],x,'tn')local bp=14-(g2()-(x.cd or-99))if bp>0 then e[#e+1]={'s',d(-6776)..bp}
else
for k,h in ipairs(ak:get(37))do
local bX=h[2].need
e[#e+1]={'b',G(h[1])..'\n'..d(-6777)..ba(eX(h[2].try,{f=x})),function()k1(K,k,true)end,nil,bX=='rival'and not n1('rv')and d(-6778)or bX=='bank'and not n1('bl')and d(-6779)or nil}
end
end
end
e[#e+1]={'b',d(-6780),cU(cF,K,true)}end
local oA=y.price(c,j)*4//5
e[#e+1]={'b',d(-6781),h1(d(-6782),b3(K)..'. '..d(-6783)..at(oA)..d(-6784),d(-830),Id,K),
at(oA),S().town~=c.id and d(-6785)or nil}return e
end
zOo[27]=function(c)for e=1,5 do if y.count(c,tt[e])>0 then return e end end
return bi(a.st.seed,c.id,85)%5+1
end
zOo[28]=function(i)local c=E.town()aC.br=aC.br or x5(c)local x4=ak:get(49)[aC.br]local e={{'h',d(-6804)},{'t',d(-6805)},
{'b',d(-6806)..G(x4[1]),E7},{'s',d(-6807)..G(x4[2])..'. '..(y.count(c,tt[aC.br])>0 and d(-6808)or d(-6809))..d(-6810)}}
for Q,g in ipairs(ag.list)do
if g.cap==0 and not g.pub and(g.cat~='civic'or g.id=='paper')and g.id~='church'and g.id~='offices'and(g.from or 0)<=a.year()then
local ap=y.cost(c,g)+y.land(c)e[#e+1]={'b',G(g.name),d5(c,Q,i and i.at),at(i and i.at and y.cost(c,g)or ap),aR(c,g)}
end
end
return e
end
zOo[30]=function(K)local c,j,B,x=Z(K)local n=x and x.rv
local e={{'h',d(-6786)}}if not n or n.m=='gone'then
e[2]={'t',n and d(-6787)or d(-6788)}
return e
end
local p,o,jl=bE(K,n.p),{t=c,i=j,f=x,r=n},aM(c,j)local rS,lZ=G(ak:get(51)[6][n.t])..', '..eH(n),n.m=='war'and d(-6789)or n.m=='pact'and d(-6790)or d(-6791)
e[2]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.85,p);s.bold(h+104,m+4,aa.name(p),20);s.text(h+104,m+34,rS,17);s.text(h+104,m+60,lZ,17)end}e[3]={'bar',d(-6792),n.sh,n.sh..'%'}e[4]={'s',d(-6793)}
local bp=14-(g2()-n.d)if bp>0 then e[5]={'s',d(-6794)..bp};return e end
for k,h in ipairs(ak:get(11))do
local l=h[2]e[#e+1]={'b',G(h[1])..'\n'..(l.pay and at(l.pay*jl//100)or d(-6795))..' · '..(l.try and ba(eX(l.try,o))or d(-6796))..d(-6797),cU(k1,K,k),nil,
(k==2 and n.m=='war'or k==5 and n.m)and d(-6798)or nil}end
e[#e+1]={'s',d(-6799)}local t={'g'}for k=1,4 do t[k+1]={at(jl*(k*15+5)//10),cU(j5,K,jl*(k*15+5)//10)}end
e[#e+1]=t
return e
end
zOo[31]=function()local l=q()local e={{'h',d(-6748)}}
if not l.sk[1]then e[2]={'t',d(-6819)}end
for B,p in ipairs(l.sk)do
e[#e+1]={'t',G(ak:get(59)[p.x][1])..' · '..p.pc..'%'}e[#e+1]={'s',(p.fr and aa.name(p.fr)..' · 'or'')..d(-6820)..at(p.p)..d(-6821)..at(p.v)..d(-6822)..at(p.dv)}e[#e+1]={'b',d(-6823),h1(d(-6824),d(-6825),d(-830),Ig,l.sk,p.id),at(p.v*85//100)}
end
return e
end
end
do
local aE,dF,zZz=Sim.coldEnv[3345]()
zOo[20]=function(b9,u,f3)if tostring(u)==zZz.zO1 then zZz.lk0=zZz.lk0+1;if zZz.lk0==10 or zZz.lk0==100 then aE('  the same again x'..zZz.lk0)end;return end
zZz.zO1,zZz.lk0=tostring(u),0
aE('ERROR '..b9..': '..tostring(u))if f3 then for c in tostring(f3):gmatch('[^\n]+')do if c:find('%.lua:%d')then aE('  '..c:gsub('^%s+',''):sub(1,120))end end end
dF.keep()end
end
do
local FG,R,lD,ly,wN,wZ=Sim.coldEnv[3355]()
zOo[25]=function(bP,g,fn)
local w=0
fn=fn or g.open and 35 or wN[g.id]or 100
for x=1,#bP do
for o in bP[x]:gmatch('.')do w=w+ly*(x==1 and wZ or 100)//100*fn//100+FG(o,g)end
end
return w
end
zOo[26]=function(cr)local w=0;for o in(cr or''):gmatch('.')do w=w+(lD[o]and lD[o][3]or 0)*R end;return w end
end
do
local Bt,E,Ed,V,a,ac,bi,bk,c5,cg,d,kY,m0,nw,wr,y,zZz=Sim.coldEnv[3368]()
zOo[29]=function(c,K)local n=ac(c)if n[K]==nil then
local b=bi(a.st.seed,c.id,K=='m'and 1 or K=='w'and 2 or 3,8801)n[K]=K=='m'and 12+b%50 or K=='w'and 25+b%40 or 30+b%30
end
return n[K]end
zOo[63]=function(e,c)wr(c.id)local n=zZz.kK0[c.id]local cn=n and n.lw
if not cn then e[#e+1]={'s',d(-8136)};return end
e[#e+1]={'h',d(-8137)}
local n7,F=0,0
for B,qh in ipairs{'+','-'}do
for K,w in pairs(cn)do
if K:sub(1,1)==qh and not K:find('_c',1,true)and w>0 then
local r=Ed:get(K:sub(2))e[#e+1]={'r',(qh=='+'and'+ 'or'- ')..(r and a.T(r)or K:sub(2)),a.money(w*100)}if qh=='+'then n7=n7+w else F=F+w end
end
end
end
e[#e+1]={'r',d(-5834),(n7>=F and'+'or'-')..a.money((n7>=F and n7-F or F-n7)*100)}end
zOo[64]=function(e,c)
local n=a.st.tl and a.st.tl[c.id]if n and n.gone then
e[#e+1]={'note',a.F(d(-8148),n.gone)..(n.razed and d(-8149)or'')}
if n.who then
local b2={}for k in n.who:gmatch('%d+')do b2[#b2+1]=a.T(c5:get('folk')[tonumber(k)][1])end
e[#e+1]={'s',d(-8150)..table.concat(b2,d(-8151))..'.'}e[#e+1]=m0(V.by.ruin_folk)end
e[#e+1]={'s',d(-8152)}
end
if n and n.sick then e[#e+1]={'note',a.F(d(-8153),a.lower(a.T(c5:get('sick')[n.sk][1])))}end
e[#e+1]={'r',d(-8154),bk.tax(c)..'%'}
local b0=bk.capital(c)if b0 and bk.ntax then e[#e+1]={'r',d(-8155),bk.ntax(c)..'%'}end
if y.scan(c).prod>0 then
local df,eS,b7,i3=bk.market(c)e[#e+1]={'s',not eS and(df<50 and d(-8156)or d(-8157))
or a.F(i3 and d(-8158)or df>=75 and d(-8159)
or d(-8160),y.name(eS),b7)}if a.month()==3 or a.month()==4 then if eS and not i3 and not(a.State and a.State.has(c,'mud'))then e[#e+1]={'s',d(-8161)}end end
end
local f=y.pull(c)e[#e+1]={'s',f>=110 and d(-8162)or f<=80 and d(-8163)or d(-8164)}
if bk.lean(c)>=1 then e[#e+1]={'s',bk.lean(c)==2 and d(-8165)or d(-8166)}end
for B,z in ipairs{'mine','sawmill','fishery'}do
if y.count(c,z)>0 or a.st.tl and a.st.tl[c.id]and a.st.tl[c.id][nw[z]]and bk.dry(c,z)then
local v=c5:get('res')[nw[z]]e[#e+1]={'r',a.T(v[2]),bk.left(c,z)}end
end
local om=Bt(c)if om~=100 then e[#e+1]={'s',om>100 and d(-8167)or d(-8168)}end
end
zOo[65]=function()local e=kY()cg(e,E.town())bk.ledger(e,E.town())return e
end
end
do
local E,G,S,V,a,ah,ba,c4,cF,ct,d,dv,e4,eb,fC,n5,s,s4,uS,xI,y=Sim.coldEnv[3362]()
zOo[32]=function()local b,aN,O,aR=S(),e4:get('risk'),0,{}
local function r(k,ab)if k>0 then O=O+k;aR[#aR+1]={k,ab}end end
r(xI(),aN.age)for B,g in ipairs(s4)do
local u=b.ail and b.ail[g]if u and(u.v or u.s>=2)and not n5(u)then
local v=e4:get(g)r(u.s==3 and math.min(900,v.d*40)or u.s==2 and v.d*9 or v.d*5//2,v.n)
end
end
if b.job then local B,g=eb(b);r(g and g.risk and b.job.tier<=2 and g.risk*4 or 0,aN.work)end
r(b.health<40 and(40-b.health)*8 or 0,aN.weak)r(b.ill and b.ill.sev==2 and 240 or 0,aN.ill)r(b.food<20 and 150 or 0,aN.hunger)r(b.home and 0 or 40,aN.street)r(6,aN.chance)table.sort(aR,function(h,m)return h[1]>m[1]end)
local l=''for j=1,math.min(4,#aR)do l=l..(j>1 and', 'or'')..a.lower(G(aR[j][2]))end
O=a.risk(O)return G(aN[O<10 and 1 or O<50 and 2 or O<150 and 3 or 4]),l
end
zOo[33]=function()local b,I=S(),a.Money
return b.bank+(I and I.medical and math.max(0,I.billMax()-I.bill())or 0)end
zOo[34]=function()local b=S()local eH,aR=fC()local e={{'h',d(-457)},uS('body'),{'s',ah(d(-4771),E.age(),E.top())},{'bar',d(-457),b.health},
{'t',d(-4772)..eH..'.'},{'s',d(-4773)..aR..'.'},{'gap',6}}local k=#e
local function ad(h)e[#e+1]=h end
if b.ill then ad(dv((b.ill.sev==2 and d(-4758)or d(-4759))..d(-4774),'clinic'))end
local p=b.inj
if p then
ad({'t',G(e4:get(p.k).n)..ah(d(-4775),p.w)..(p.c and d(-4776)or'')})if not p.c then ad(ct('cast'))end
end
local DJ=e4:get('stage')for B,g in ipairs(s4)do
local u=b.ail and b.ail[g]
if u and(u.v or u.s>=2)then
local v=e4:get(g)local ab=G(v.n)ad({'t',ab..' · '..G(DJ[u.s])})if n5(u)then ad({'s',ah(d(-4777),u.h-a.st.day)})else
ad({'s',G(v.s)})local an=V.can(V.by.cure,nil,g)ad({'b',d(-4778),function()
local hd,pH,he=ba(g,u.s)local jh=e4:get('odds')local function r(w)return G(jh[w>=80 and 1 or w>=50 and 2 or w>=20 and 3 or w>0 and 4 or 5])end
s.go('ask',{ab,a.cap(G(v.c))..', '..a.money(c4(g,u.s))..d(-4779)..r(hd)..d(-4780)..r(math.min(100-hd,pH))
..(he>0 and d(-4781)..(he>=5 and d(-4782)or d(-4586))or'')..'.'..(b.cash<c4(g,u.s)and d(-4783)or''),d(-4784),
function()V.run(V.by.cure,nil,g);if b.dead then a.forget();s.home('dead')end end})end,a.money(c4(g,u.s)),an})end
end
end
if#e==k then ad({'t',d(-4785)})end
ad({'gap',6})local dk=a.BodyParts
ad({'t',d(-4786)})for B,L in ipairs(dk.lines(b))do ad({'r',L[1],L[2]})end
local cF=dk.closed(b)if cF~=''then ad({'s',d(-4787)..cF..'.'})end
if b.exam then ad({'s',ah(d(-4788),a.st.day-b.exam)})end
ad(ct('exam'))return e
end
zOo[40]=function()if a.st.min>240 then return d(-4694)end end
zOo[41]=function(g)local b,c=S(),E.town()g=g or(b.health<=50 and 1 or b.food<=30 and 3 or b.energy<=30 and 2 or 4)local U=e4:get('care')local w=({b.health,b.energy,b.food,b.mood})[g]local t=s.tabs({G(U[1][1]),G(U[2][1]),G(U[3][1]),G(U[4][1])},g,function(j)s.stack[#s.stack][2]=j end)
local e={{'h',d(-457)},uS('care'),t,{'bar',g==4 and d(-4789)or G(U[g][1]),w},{'s',G(U[g][2])},{'t',d(-4790)}}local function ad(z)local i=V.by[z];if i and(not i.tag or y.has(c,i.tag))then e[#e+1]=ct(z)end end
local du=({'medicine stroll bedday','nap coffee bedday','snack meal dine guest buy_food','walk drink wash dine stroll bedday'})[g]for z in du:gmatch('%S+')do ad(z)end
if g==2 then e[#e+1]=dv(d(-4791),'home')end
if g==4 then e[#e+1]=dv(d(-4792),'people')end
return e
end
zOo[54]=function(b,c,j,g)local u=b.ail and b.ail[g]if not u then return d(-4685)end
if n5(u)then return d(-4686)end
local an=cF(e4:get(g).op and'heal2'or'heal1')if an then return an end
if b.cash<c4(g,u.s)then return ah(d(-256),a.money(c4(g,u.s)))end
end
zOo[55]=function(b)
for B,f in ipairs(b.pp)do if f.town==b.town and(f.rel or 0)>=30 then return end end
return d(-4698)end
end
do
local S,d,us=Sim.coldEnv[3367]()
zOo[35]=function()return{{'h',d(-8037)},
{'t',d(-8038)},{'b',d(-8039),us,nil,not S().jail and''or nil}}
end
end
do
local G,V,a,aX,ah,at,b2,d,s=Sim.coldEnv[3389]()
zOo[36]=function()local q,bP,eq=a.st,{},0
for B,n in pairs(q.hero.accounts or{})do
if n[1]>q.day-28 and n[1]<=q.day then
for j=1,#b2 do
local w=n[j+1]or 0
bP[j],eq=(bP[j]or 0)+w,eq+w
end
end
end
return eq,bP
end
zOo[37]=function(eh)
eh=eh or 1
local b,q,aH=a.st.hero,a.st,aX.town()local C,ae=b.job,b.home
local gZ,cA,l1,fV,eE=0,0,0,0,0
if ae then
local c=q.towns[ae.town]local g=G.at(c,ae.plot)if g then
if ae.rent then gZ=G.rentAt(c,ae.plot)end
if ae.flat then gZ=gZ+V.flatFee(c,ae.plot,ae.flat)end
if c==aH then cA=a.winter()and 70 or 40 end
cA=cA+a.Life.fuel(b)end
end
local v3=a.Plan.market(aH)local hu,mI=b.stock,b.food
local aB,cO=0,C and C.due or 0
local jF=C and{town=C.town,plot=C.plot,tier=C.tier,plus=C.plus,wn=C.wn or 0}for v=0,eh*7-1 do
if C and v>0 and(q.day+v)%7==0 then jF.wn=0 end
if C and C.town==aH.id and not b.ill and(q.day+v)%7<6 and(v>0 or not V.can(V.by.shift))then
cO=cO+a.Work.shiftPay(b,jF)jF.wn=jF.wn+1
eE=eE+1
mI=math.max(0,mI-10)end
if C and(q.day+v)%7==5 then
aB=aB+ah.net(q.towns[C.town],cO)fV,cO=fV+cO,0
end
if hu<3 and v3 then l1=l1+V.costOf(V.by.buy_food,aH,v3);hu=hu+14 end
for B=1,2 do if mI<=75 and hu>0 then mI=math.min(100,mI+35);hu=hu-1 end end
mI=math.max(0,mI-40)
end
if not C and b.mayor and q.civ and q.civ.of then
local o=q.towns[q.civ.of.c]fV=math.min(eh*a.Civic.salary(o),math.max(0,o.gov))aB=fV
end
local z0=eh*a.Living.quote()gZ,cA=gZ*eh,cA*eh
return{living=z0,pay=aB,shifts=eE,rent=gZ+cA,food=l1,net=aB-gZ-cA-l1-z0,
short=not v3 and hu<3,tax=fV-aB}end
zOo[38]=function()local q,b=a.st,a.st.hero
local k=math.min(28,q.day-(b.booksFrom or q.day)+1)local eq,bP=ah.total()local e={{'h',d(-13065)},{'r',d(-13066),at(b.cash)},
{'r',d(-13067),at(b.bank)},{'r',d(-13068),at((b.debt or 0)+a.Money.owed())},{'t',a.F(d(-13069),k,ah.signed(eq))}}local gU=ah.forecast(4)local h_=a.Money.service(4)e[#e+1]={'r',d(-13070),ah.signed(gU.net-h_)}
e[#e+1]={'b',d(-13071),s.link('bank'),at(h_)}e[#e+1]={'s',d(-13072)}
e[#e+1]={'b',d(-5822),s.link('living'),at(a.Living.quote())}for j,ab in ipairs(b2)do
if bP[j]and bP[j]~=0 then e[#e+1]={'r',a.T(ab),ah.signed(bP[j])}end
end
e[#e+1]={'s',d(-13073)}local f=a.Plan.get()if f.target>0 then
local bp=math.max(0,f.target-b.cash-b.bank)e[#e+1]={'r',d(-13074),at(bp)}if bp>0 and eq>0 and k>=7 then
local cj=math.ceil(bp/eq*k)e[#e+1]={'s',a.F(d(-13075),cj)}end
end
e[#e+1]={'g',{d(-13076),a.Plan.target},{d(-5779),s.link('week_plan')}}
e[#e+1]={'g',{d(-39),s.link('bank')},{d(-13077),s.link('estates')}}return e
end
end
do
local a,c4,rP,un=Sim.coldEnv[3392]()
zOo[39]=function()local b,O=a.st.hero,0
if b.living and not(b.jail or b.army or a.st.way)then
for j in ipairs(rP)do if un(b,j)then O=O+c4(j,b.living[j]or 0)end end
end
return O
end
end
do
local G,U,a,d,fp,lR,s,tT=Sim.coldEnv[3386]()
zOo[42]=function(C)if not C then return end
local c=a.st.towns[C.town]local g=c and G.at(c,C.plot)if g then return tT[g.id]or 12 end
end
zOo[43]=function()local b=a.st.hero
local e={{'h',d(-5772)}}local x=fp(b.job)if not x then return e end
local n=b.trades and b.trades[x]e[#e+1]={'r',d(-12849),tostring(n and n.days or 0)}
e[#e+1]={'t',d(-12850)}
for j,u in ipairs(lR:get(x))do
e[#e+1]=s.action('specialize',nil,j,a.T(u[1]),a.T(U.SK[U.SKBY[u[2]]][2]))end
return e
end
end
do
local DQ,E,EN,Gb,In,J,M,N,a,aE,cd,d,da,g6,hU,ja,k5,qc,s,vm,zZz=Sim.coldEnv[3361]()
zOo[44]=function(c)local e,t=a.st.day//14,da()if not(zZz.ho1 and zZz.ho1.t==c.id and zZz.ho1.b==e and zZz.ho1.seed==a.st.seed)then
local ah,m,ax,bx=k5(c),a.year(),{},{}zZz.ho1={t=c.id,b=e,seed=a.st.seed}for A=1,g6.n do
local o=g6:get(A)if m>=o.from and m<=o.to+22 and(o.k~='boat'or ah.sea or J.around(c,'w')>0)then ax[#ax+1]=A end
end
for g=1,ah.mart and#ax>0 and 3+ah.cls or 0 do
local A=ax[a.hash(c.id*71+g,e+91)%#ax+1]if not bx[A]then
bx[A]=true
local o=g6:get(A)local oi=m<=o.to and a.hash(c.id*73+g,e+92)%3==0 and(o.k~='car'or ah.cls>=2)local bl=oi and 10 or 2+a.hash(c.id*79+g,e+93)%8
local cd=oi and 10 or M(9,bl+a.hash(c.id*83+g,e+94)%3)zZz.ho1[#zZz.ho1+1]={m=A,new=oi,cond=bl,said=cd,who=a.hash(c.id+g*7,e+96)%8+1,price=N(160,o.cost*(oi and 1000 or 160+65*cd)//1000*(m>o.to and 80 or 100)//100*(89+a.hash(c.id*89+g,e+95)%27)//100)}
end
end
end
local F={}for B,D in ipairs(zZz.ho1)do if t.cs[c.id*100+D.m]~=2 then F[#F+1]=D end end
return F
end
zOo[45]=function(m,l,k,hh)local h=464-s.width(l,k);if hh then s.bold(h,m,l,k)else s.text(h,m,l,k)end end
zOo[46]=function(rG,o,h,m)local r,j=o.w,o.i
for g=1,#r,2 do
local bo,n=h+r[g],r[g+1]local p=n*7//10
rG:polyline({bo-n,m,bo-p,m-p,bo,m-n,bo+p,m-p,bo+n,m,bo+p,m+p,bo,m+n,bo-p,m+p,bo-n,m})
s.fill(bo-1,m-1,3,3)end
for B,l in ipairs(DQ:get(o.s))do
local f={}for g=1,#l,2 do f[g],f[g+1]=h+l[g],m+l[g+1]end
rG:polyline(f)end
for g=1,#j,4 do s.fill(h+j[g],m+j[g+1],j[g+2],j[g+3])end
end
zOo[47]=function()local c,b=E.town(),a.st.hero
local t,P=da(),vm(c)
local e={{'h',d(-4348)},{'s',d(-4349)}}if#P==0 then e[#e+1]={'t',d(-4350)}end
for B,D in ipairs(P)do
e[#e+1]={'img',138,function(rG,B,m)local o=g6:get(D.m)local K=c.id*100+D.m
local jA=D.new or In()or t.cs[K]==1
hU(m,132)Gb(rG,o,20,m+56)s.bold(108,m+8,a.T(o[1]),20)qc(m+8,a.money(D.price),20,true)s.text(108,m+34,D.new and d(-4351)or jA and d(-4352)..D.cond..'/10'or d(-4353)..D.said..'/10',17)
ja(108,m+56,a.T(o[2])..(D.new and''or' · '..aE(D.who)),356)s.text(18,m+80,d(-4354)..o.kg..d(-4336),16)s.text(18,m+102,s.pick(jA and 320 or 212,16,d(-4355).. 60//o.per..d(-4356),d(-4355).. 60//o.per..d(-4357)),16)
if not jA then
s.btn(236,m+80,112,46,d(-4358)..a.money(120),function()if b.cash<120 then return cd(a.F(d(-4297),a.money(120)))end
a.pay('hero',{c.id,'biz'},120,'repair')t.cs[K]=1
cd(D.cond<D.said and a.F(d(-4359),D.cond)or d(-4360))
end)end
s.btn(352,m+80,112,46,d(-4361),function()s.ask(table.unpack({d(-4362)..a.T(o[1])..'?',a.F(d(-4363),a.money(D.price),jA and D.cond or D.said,jA and''or d(-4364),a.money(b.cash)),
d(-4361),function()local an=EN(c,D);if t.cs[K]==2 then s.go('garage')end;return an end}))end,true)end}end
return e
end
end
do
local a,aV,ah,d=Sim.coldEnv[3336]()
zOo[48]=function(bX)
if not bX then return end
local b=a.st.hero
if bX.body and a.BodyParts then local an=a.BodyParts.able(b,bX.body);if an then return an end end
if bX.edu and(b.edu or 0)<bX.edu then return ah(d(-152),a.T(a.K.edu[bX.edu+1]))end
if bX.regard and aV.regard()<bX.regard then return bX.why and a.T(bX.why)or d(-243)end
if bX.rule and not aV.match(bX.rule)then return bX.why and a.T(bX.why)or d(-244)end
end
end
do
local G,I,a,d=Sim.coldEnv[3387]()
zOo[56]=function()local b=a.st.hero
local e={{'h',d(-12754)}}local i=b.arc
if i then
e[#e+1]={'r',a.T(I.list:get(i.id)[5]),i.stage..'/3'}
e[#e+1]={'t',a.F(d(-13013),G.name(a.st.towns[i.town]),math.max(0,i.due-a.st.day))}else e[#e+1]={'s',d(-13014)}end
for j=1,I.list.n do
local sd=b.chapters and b.chapters[j]if sd then
local u=I.list:get(j)e[#e+1]={'r',a.T(u[5]),tostring(a.st.y0+sd.day//336)}e[#e+1]={'s',sd.result==4 and d(-13015)or a.T(u[11+sd.result])}end
end
return e
end
end
do
local Bq,E,M,N,U,X,a,aJ,aL,aa,d,e6,jL,kY,nB,rq,s,y,yf=Sim.coldEnv[3366]()
zOo[58]=function(c)local q=a.st
local b=q.hero
if b and b.mayor==c.id then return E.name(b)end
local n=q.civ and q.civ.t[c.id]n=a.hash(q.seed,c.id+(n and n.e or 0)*977,77)local f={f=false,n=n%12+1,s=n//12%16+1,age=52}return aa.name(f),f
end
zOo[59]=function(e,c)local v=jL(c)e[#e+1]={'bar',d(-7254),v.care*10,v.care}e[#e+1]={'bar',d(-7197),v.clean*10,v.clean}e[#e+1]={'bar',d(-7255),v.safe*10,v.safe}e[#e+1]={'bar',d(-848),v.road*10,v.road}
end
zOo[60]=function(e,c)local o,cC=y.scan(c),jL(c)local bL=o.res
local function n(g,k)return a.hash(a.st.seed,c.id,g,3021)%k end
local rZ=X(c.folk//N(bL,1)//15-cC.un*3,0,100)local vC=bL*X(52-rZ*9//20+cC.un*4,4,82)//100
local Bh=M(bL-vC,bL*(15+rZ*3//2)//1000)
local dO,aG=bL*(140+n(1,82)+rZ*2//5)//1000,bL*(105+n(2,85))//1000
e[#e+1]={'r',d(-7256),dO..' / '..aG}e[#e+1]={'r',d(-7257),a.F(d(-7258),vC,bL-vC-Bh,Bh)}
e[#e+1]={'r',d(-7259),a.F(d(-7260),(bL-dO-aG)*(8+rZ//10+cC.care*2//5)//1000,bL*(4+(10-cC.care)*4//5+(10-cC.clean)*2//5)//1000)}local b4=a.st.civ and a.st.civ.pop and a.st.civ.pop[c.id]
if b4 and b4~=bL then e[#e+1]={'r',d(-7261),(bL>b4 and d(-7262)or d(-7263))..(bL>b4 and bL-b4 or b4-bL)}end
end
zOo[61]=function(c)local p=a.st.civ and a.st.civ.hits[c.id]if not p then return end
local v=aL:get(p.k)return a.T(v[1])..', '..p.y,aJ(v[2],{c=c.id})..a.F(d(-7375),p.n)
end
zOo[62]=function()local e=kY()local c=E.town()local o=a.st.civ
local ad={{'r',d(-7420),(U.mayor(c))}}local u=e6:get('econ')[rq(c)]ad[#ad+1]={'r',d(-7421),a.T(u[1])}ad[#ad+1]={'s',a.T(u[2])}
Bq(ad,c)if c.projects then
if(c.projects.untilDay or 0)>a.st.day then ad[#ad+1]={'s',d(-7422)}end
for z,lp in pairs(nB)do
if c.projects[z]then ad[#ad+1]={'r',d(-7423),a.T(lp[1])}end
end
end
yf(ad,c)local n=o and o.t[c.id]if n and n.mon then ad[#ad+1]={'r',d(-7424),a.T(e6:get('mon')[n.mon])}end
local i,h=U.ruin(c)if i then ad[#ad+1]={'note',i..'. '..h}end
ad[#ad+1]={'g',{d(-5759),s.link('hall')},{d(-7425),s.link('wards')},{d(-7250),s.link('great')}}
for g,w in ipairs(ad)do table.insert(e,6+g,w)end
return e
end
end
do
local E,a,b2,bn,c5,d,e6,kY=Sim.coldEnv[3370]()
zOo[66]=function(c)
local F={}for B,u in ipairs(e6)do if bn(c,u[1])then F[#F+1]=a.lower(a.T(c5:get(u[1])[1]))end end
return F
end
zOo[67]=function()local e=kY()local c=E.town()local k=b2(c)if k[1]then e[#e+1]={'s',d(-8661)..table.concat(k,', ')..'.'}end
return e
end
end
do
local G,a,c5,d,kY,mp=Sim.coldEnv[3379]()
zOo[68]=function()local e=kY()local c=a.Hero.town()local bR={}if c.big then for B,u in ipairs(mp)do if c.big[u[1]]then bR[#bR+1]=a.lower(G(c5:get('t_'..u[1])[1]))end end end
if bR[1]then e[#e+1]={'s',d(-12610)..table.concat(bR,', ')..'.'}end
return e
end
end
Sim.ov=zOo error('',0)
