local zOo={}
do
local DA,E,Fc,Fr,Fs,G,Gk,J,N,Q,W,a,ag,ak,bQ,br,cE,cb,d,kH,m7,mC,nd,ov,pK,s,t1,t8,w,wP,y5,zZz=Sim.coldEnv[3367]()
zOo[1]=function(t,h,m,r,c)local e=kH()local de=h+r//2
t:rect(h,m,r,c);s.fill(h,m,r,4)for u=-1,1,2 do
local o=de+u*(r//2)t:polyline({o,m+4,o-u*92,m+4,o-u*84,m+44,o-u*60,m+82,o-u*34,m+96,o-u*50,m+126,o,m+126})
for f=1,6 do t:polyline({o-u*f*13,m+16,o-u*f*10,m+50,o-u*f*5,m+94})end
end
for f=0,7 do
local i=h+f*r//8
t:polyline({i,m+4,i+7,m+16,i+r//16,m+23,i+r//8-7,m+16,i+r//8,m+4})end
t:line(h+76,m+110,h+r-76,m+110)for f=0,10 do t:line(h+86+f*28,m+110,h+44+f*36,m+126)end
t:rect(h+26,m+126,r-52,12)local k=1+(e and#e.m or 0)for f=1,k do
local cC=de+(2*f-k-1)*34-27
if f==(k+1)//2 then a.Face.hero(t,cC,m+44,0.54)else a.Face.who(t,cC,m+44,0.54,e.m[f>(k+1)//2 and f-1 or f])end
end
for f=0,12 do
local i=h+20+f*34
t1(t,i,m+c-16,9,8);t:polyline({i-14,m+c,i-12,m+c-5,i+12,m+c-5,i+14,m+c})
end
end
zOo[2]=function()local c,e,b=W(),kH(),E.town()local Y=a.st.day
if not e then
zZz.bD1=zZz.bD1 or{n=1,s=1}return{{'h',d(-7715)},{'s',d(-7716)},{'img',176,cb},
{'t',d(-7717)},
{'b',d(-7718)..G(ak:get('names')[zZz.bD1.n]),function()zZz.bD1.n=zZz.bD1.n%10+1 end},{'b',d(-7719)..a.lower(G(ak:get('style')[zZz.bD1.s][1])),function()repeat zZz.bD1.s=zZz.bD1.s%8+1 until Gk(zZz.bD1.s)end},{'b',d(-7720),function()
a.st.band={nm=zZz.bD1.n,st=zZz.bD1.s,sk=8,m={},songs={},recs={},pop={},last={},tour={},tie=20,n=0,next=Y+20,reh=-1,best=0,f=0}cE({'1uf','1uf'},ak:get('names')[zZz.bD1.n])zZz.bD1=nil
end}}end
local bo=e.pop[b.id]or 0
local F={{'h','«'..G(ak:get('names')[e.nm])..'»'},{'s',y5(e.f)..d(-7722)..e.n},{'s',G(ak:get('style')[e.st][1])..d(-7723)..e.sk..(#e.m>0 and d(-7724)..e.tie or'')},{'bar',d(-7725),e.f},
{'s',(e.roy or 0)>0 and d(-7726)..a.money(e.roy)..d(-1478)or d(-7727)}}F[#F+1]=s.tabs({d(-7728),d(-7729),d(-7730),d(-7731)},zZz.b50,function(f)zZz.b50,zZz.gz2=f,nil end)
local function ab(h)F[#F+1]=h end
if zZz.b50==1 then
ab({'img',176,cb})ab({'t',d(-7732)..bo//10 ..d(-7733)..(e.last[b.id]and Y-e.last[b.id]<28 and d(-7734)or d(-7735))})
for f=1,5 do
local en=ak:get('hall')[f]if DA(b,en)then
local aj=Fc(e,b,f,en)ab({'b',G(en[1]),function()t8(e,b,f)end,d(-7736)..wP(e,b,f,en)..(en[3]>0 and d(-7737)..a.money(en[3]*Q)or''),aj or nil})end
end
ab({'b',d(-7738),function()Fs(e)end,nil,e.reh==Y and d(-7739)or mC(120,14)or nil})elseif zZz.b50==2 then
local hE=J.roadsOf(b.id)
if#hE==0 then ab({'t',d(-7740)})end
for k,l in ipairs(hE)do
if k<=8 then
local z=l[1]==b.id and l[2]or l[1]local kQ=not e.last[z]or Y-e.last[z]>=28
ab({'b',w.name(a.st.towns[z]),function()s.go('trip',z)end,d(-7741)..(e.pop[z]or 0)//10 ..(kQ and''or d(-7742))})end
end
elseif zZz.b50==3 then
if#e.songs==0 then ab({'t',d(-7743)})
else
ab({'img',#e.songs*30,function(t,h,m)local j9=ak:get('songk')for f,n in ipairs(e.songs)do
local bf=m+(f-1)*30
s.text(h,bf+2,bQ(n)..', '..G(j9[n.k]),16)for j=1,10 do if j<=n.q then s.fill(h+316+j*13,bf+4,9,12)else t:rect(h+316+j*13,bf+4,9,12)end end
end
end})end
local dX=e.wr and 6-(Y-e.wr)or 0
local aj=dX>0 and d(-7744)..dX..'.'or mC(180,18)if aj then ab({'s',aj})else
local aJ={'g'}for f=1,3 do aJ[f+1]={d(-7745)..G(ak:get('songk')[f]),function()pK(e,f)end}end
ab(aJ)end
ab({'b',ag(d(-7746),a.money(60*Q)),function()nd(e,b)end,nil,Fr(e,b)})ab({'s',d(-7747)})
else
local tr=ak:get('inst')local function aJ(A,aU,a3)ab({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(tr[A.i])..' '..A.sk..d(-7748)..(a3 and''or d(-7749)..A.h),16)
end})ab({'b',aU,a3})end
for f,A in ipairs(e.m)do
ab({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(tr[A.i])..' '..A.sk..d(-7749)..A.h,16)s.btn(h+336,m+8,112,44,d(-7750),function()
s.ask(d(-7751),a.People.name(A)..d(-7752),d(-7750),function()br(e,f);ov(e,-6)end)end)end})end
if#e.m<4 then
local P=m7(e,b)
ab({'s',#P>0 and d(-7753)or d(-7754)})for C,A in ipairs(P)do
ab({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)
s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(tr[A.i])..d(-7755)..A.sk..d(-7748),16)s.btn(h+336,m+8,112,44,d(-7756),function()if A.sk>35+e.f and A.sk>e.sk+25 then return a.note(d(-7757))end
e.m[#e.m+1]=A;e.tie=N(5,e.tie-12)a.note(a.People.name(A)..d(-7758))end)end})end
else ab({'s',d(-7759)})end
end
return F
end
end
do
local E,a,d,kM=Sim.coldEnv[3339]()
zOo[3]=function(c,b,j,h)if(h or 0)<=0 or c.cash<h then return d(-521)end end
zOo[50]=function(c)if c.stock<1 then return d(-481)end
if c.food>75 then return d(-482)end
end
zOo[51]=function(i)
local m=a.year()return not(i.y0 and m<i.y0 or i.y1 and m>i.y1 or i.rich and a.st.hero.cash<kM(i,E.town(),0)//2)end
zOo[54]=function(c)c.stock=c.stock-1;E.fx({food=35});return d(-483)end
end
do
local DZ,E,J,T,a,d,eF,s,vd,w,wA=Sim.coldEnv[3349]()
zOo[4]=function(i,j)if type(i)=='string'then i=T.by[i]end
local c=a.st.hero
local ds=i.id=='put'and c.cash or c.bank
return{'b',a.T(i.name),function()s.sum(a.T(i.name),(i.id=='put'and d(-788)or d(-789))..a.money(ds),ds,a.T(i.name),function(k)
local aa,aj=T.run(i,j,k)return not aa and aj or nil
end)end,a.money(ds),ds<=0 and(i.id=='put'and d(-790)or d(-791))or T.can(i,j,1)}end
zOo[52]=function(b,cL)local bI,F={},{}for C,j in ipairs(w.find(b,cL))do
local M=w.kindOf(b.plots[j])if not bI[M]then bI[M]=true;F[#F+1]=j end
end
return F
end
zOo[53]=function(ej)local b=E.town()local ah
for C,o in ipairs(T.CATS)do if o[1]==ej then ah=a.T(o[2])end end
local e,k2={{'h',ah}},{}for C,i in ipairs(T.list)do
if i.cat==ej and T.shown(i)then
if not i.tag then
if i.id~='letter'then e[#e+1]=eF(i)end
elseif i.id=='put'or i.id=='take'then
if w.has(b,i.tag)then
local c=a.st.hero
e[#e+1]=s.moneyRow(i,nil)else k2[#k2+1]=i end
elseif i.id=='letter'then
if not w.has(b,i.tag)then k2[#k2+1]=i end
else
local ad=DZ(b,i.tag)for C,j in ipairs(ad)do e[#e+1]=eF(i,j,nil,a.T(w.at(b,j).name)..': '..a.T(i.name))end
if#ad==0 then k2[#k2+1]=i end
end
end
end
if#k2>0 then
e[#e+1]={'gap',8}
e[#e+1]={'t',d(-800)}for C,i in ipairs(k2)do
local z,ae=J.nearest(b.id,i.tag)e[#e+1]={'s',a.T(i.name)..' — '..(z and a.F(d(-801),w.name(a.st.towns[z]),a.span(ae.mins))or d(-802))..'.'}
end
e[#e+1]={'b',d(-803),function()s.home('map')end}end
return e
end
zOo[58]=function()local q,b=a.st,E.town()local o=w.scan(b)local r,u,B=w.labour(b)local e={{'h',w.name(b)..', '..w.class(b)},
{'r',d(-953),a.F(d(-954),o.res,o.cap-o.res)},{'r',d(-919),a.F(d(-955),B,r)},{'r',d(-956),tostring(r-u)},
{'r',d(-957),J.natName(J.natOf(b))..(b.cap and d(-925)or'')},{'r',d(-958),a.money(b.gov)},{'gap',6},{'t',d(-959)}}
table.insert(e,7,{'b',d(-960),function()s.go('local_history',b.id)end})local k={}for j=1,#b.plots do local ej=wA(b,j);k[ej]=(k[ej]or 0)+1 end
for C,ej in ipairs(vd)do
if k[ej[1]]then e[#e+1]={'b',a.T(ej[2]),function()s.go('list',ej[1])end,tostring(k[ej[1]])}end
end
if w.rail(b)then e[#e+1]={'s',d(-961)}end
return e
end
end
do
local Cm,E,Ft,G,L,N,O,Q,V,W,a,aH,ag,aq,cp,d,dC,dl,gz,h1,i5,i8,ib,lG,s,tG,w,xK,zZz=Sim.coldEnv[3362]()
zOo[5]=function(f)for C,P in ipairs(dl().ln)do if P.k==f then return P end end end
zOo[6]=function()local c,b=W(),E.town()if(c.insolvent or 0)>a.st.day then return 0 end
local dt,aQ=c.job and a.Work.weekPay(c,c.job)*8 or a.st.civ and a.st.civ.of and a.wx(1240)*8 or 0,false
for j=1,#b.plots do if b.plots[j]>>16&3==2 then aQ=true;dt=dt+w.price(b,j)//4 end end
for C,P in ipairs(dl().ln)do if P.k~='s'then dt=dt-P.p end end
if c.traits and c.traits.record then dt=dt//2 end
if aQ and dt<1000*Q then dt=1000*Q end
if dt>0 then dt=dt//100*a.Self.lean(b)end
if(c.auditUntil or 0)>a.st.day then dt=dt+dt//5 end
if a.Press.active("panic",b.id)then dt=dt//2 end
return V(dt,0,4000000)//1000*1000
end
zOo[7]=function(dN)local K,cH=0,0
local A=a.st.mon
if A then for C,P in ipairs(A.ln)do
local g=P.p
cH=N(cH,P.s)
for j=1,dN do
g=g+xK(g,P.r)local cj=L(P.w,g)K,g=K+cj,g-cj
end
end end
return K,cH
end
zOo[8]=function()local c,A,b=W(),dl(),E.town()local bo=w.has(b,'bank')local e={{'h',d(-5237)},{'r',d(-5238),aq(c.bank)..d(-5239)}}
local hi=O.service(1)if hi>0 then
e[#e+1]={'r',d(-5240),aq(hi)}e[#e+1]={'r',d(-5241),aq(h1(c)*2//5)}end
if(c.insolvent or 0)>a.st.day then e[#e+1]={'s',d(-5242)..' '..(c.insolvent-a.st.day)}end
if bo then
e[#e+1]=s.moneyRow('put')e[#e+1]=s.moneyRow('take')else e[#e+1]={'s',d(-5243)}end
if c.debt then
e[#e+1]={'r',d(-1334),aq(c.debt)}e[#e+1]={'b',d(-5244)..aq(L(c.debt,10*Q)),function()a.Story.repay()end}
end
for k,P in ipairs(A.ln)do
e[#e+1]={'r',G(aH[P.k]),aq(P.p)}e[#e+1]={'s',dC(P.r)..d(-5245)..aq(P.w)..d(-5246)..G(i5:get('stage')[L(4,P.s)+1])}e[#e+1]={'b',d(-5247),function()
s.sum(G(aH[P.k]),d(-5248)..aq(P.p)..d(-5249)..aq(c.cash),L(P.p,c.cash),d(-5250),function(y)Ft(k,y)end)end,nil,c.cash<=0 and d(-790)or nil}end
if#A.ln==0 and not c.debt then e[#e+1]={'s',d(-5251)}end
if not bo then return e end
local dt=O.limit()e[#e+1]={'t',dt>0 and ag(d(-5252),aq(dt))or d(-5253)}
if tG('g')then e[#e+1]={'s',d(-5254)}elseif dt>0 then
e[#e+1]={'b',d(-5255),function()s.sum(d(-5256),d(-5257),dt,d(-5258),function(r7)
s.go('loan',{k='g',c=r7,fn=function()return true end,d=1,y=2})end)end,d(-4960)..aq(dt)}end
local yF=c.job
for C,g in ipairs(c.pp)do if g.rel>=60 then yF=true end end
e[#e+1]={'b',cp(d(-5259)),function()gz(d(-5260),cp(d(-5261)),d(-5262),function()Cm('s',120*Q,75,8*Q)end)end,nil,
(c.insolvent or 0)>a.st.day and d(-5263)or tG('s')and d(-5254)or not yF and d(-5264)or nil}
return e
end
zOo[9]=function(j)local b,c=E.town(),W()local p=j and ib(b,j)if not p or p.d.a then return{{'h',d(-5412)},{'b',d(-1056),function()s.back()end}}end
local e={{'h',d(-5413)..a.lower(G(p.k.name))},{'t',d(-5414)},{'s',lG(p)}}
s.pad(e,c.cash//100,function()return zZz.K1 end,function(y)zZz.K1=y end)e[#e+1]={'b',ag(d(-5415),aq(zZz.K1*100)),function()if i8(p,zZz.K1*100)then s.back()end end,nil,zZz.K1<1 and d(-766)or nil}
return e
end
end
do
local a,jB=Sim.coldEnv[3358]()
zOo[10]=function(ah)if not(ctx and ctx.storage)then return end
local ar,pu,zI
for C,x in ipairs({ah,ah..'b'})do
local n=jB(x)if n then
local f=tonumber(n:match('\n#(%d+)$'))or 0
local ec,b=pcall(a.parse,(n:gsub('\n#%d+$','')))if ec and type(b)=='table'and(not pu or f>pu)then ar,pu,zI=b,f,x end
end
end
return ar,pu,zI
end
end
do
local G,a,ak,d,hC,p9,rj,x4=Sim.coldEnv[3371]()
zOo[11]=function()return hC('simhall.txt')or{}end
zOo[12]=function(j)local u=p9()[j]if not u then return{{'h',d(-9027)}}end
local e={{'h',d(-9028)},{'t',G(u.n)..' ('..u.b..' — '..u.d..'), '..G(ak:get(23+u.k)[4])..'. '..x4(u)..'.'},{'t',rj(u.sc)..': '..u.sc..'/100.'},{'t',u.w and'«'..G(u.w)..'»'or''}}for C,A in ipairs(u.x)do local n=a.L(A[2],A[3]);if n~=''then e[#e+1]={'s',A[1]..' · '..n}end end
return e
end
end
do
local G,a,aJ,aP,aq,d,s=Sim.coldEnv[3379]()
zOo[13]=function(y)if y and y[1]>0 then return'$'..y[1]..string.format('%06d.%02d',y[2]//100,y[2]%100)end
return a.money(y and y[2]or 0)end
zOo[14]=function()local q,c=a.st,a.st.hero
local e={{'h',aP.name()},{'s',a.Secret.title(c)}}aJ(e,'Возраст','Age',aP.age())aJ(e,'Происхождение','Origin',a.Story.originTitle()or G.name(q.towns[c.born or c.startTown or c.town]))aJ(e,'Образование','Education',c.edu..'/3')
aJ(e,'Смен за жизнь','Shifts worked',c.shifts)aJ(e,'Построено','Buildings built',c.built or 0)for C,B in ipairs(c.posts or{})do
local b=q.towns[B.town]e[#e+1]={'s',(q.y0+B.day//336)..' · '..G.name(b)..' · '..a.Work.postName(B.k,B.plot,B.tier,q.y0+B.day//336)}
end
e[#e+1]={'s',a.F(d(-11065),q.y0+(c.sinceBio or q.day)//336)}aJ(e,'Получено','Received',aq(c.earnedLife))aJ(e,'Потрачено','Spent',aq(c.spentLife))
aJ(e,'Деньги и вклад','Cash and savings',a.money(c.cash+c.bank))aJ(e,'Дети','Children',#(q.fam and q.fam.kids or{}))aJ(e,'Знакомые','Contacts',#c.pp)local ar
for C,g in ipairs(c.pp)do if not ar or g.rel>ar.rel then ar=g end end
if ar then
aJ(e,'Самый близкий','Closest contact',a.People.name(ar))
if c.dead and ar.rel>=60 then e[#e+1]={'s',a.F(d(-11066),a.People.name(ar))}end
end
aJ(e,'Спасено жизней','Lives saved',a.Check.n('saved'))aJ(e,'Выпущено учеников','Pupils taught',a.Check.n('taught'))
aJ(e,'Сдержано обещаний','Promises kept',a.Check.n('kept'))aJ(e,'Судебные дела','Legal cases',c.cases or 0)for C,z in ipairs(a.Press.history)do
local k=c.periods and c.periods[z]if k then e[#e+1]={'r',a.T(a.Press.KINDS:get(z).t),tostring(k)}end
end
if c.dead then aJ(e,'Причина смерти','Cause of death',a.T(aP.CAUSE[c.dead.cause]or aP.CAUSE.ill))end
e[#e+1]={'g',{d(-11067),s.link('deeds')},{d(-11068),s.link('chapters')},{d(-11069),s.link('perks')},{d(-11070),s.link('rep')}}return e
end
end
do
local a,aR,bd,d=Sim.coldEnv[3394]()
zOo[15]=function(c)local b,k,oG=aR.tags(c),bd.n,a.Rep.get
return k('saved')>=2 and d(-11841)
or oG('crime')>=60 and aR.trail('honest')<=-6 and d(-11842)or b.mayor and d(-11843)or aR.class(c)==5 and d(-11844)
or bd.sk('med')>=60 and d(-11845)or(k('taught')>=3 or bd.sk('teach')>=60)and d(-11846)or oG('workers')>=60 and d(-11847)or(a.st.fam and a.st.fam.kids and#a.st.fam.kids>=4)and d(-11848)
or k('ruin')>=1 and aR.class(c)==1 and d(-11849)or(c.fame and c.fame[c.town]or 0)>=80 and d(-5596)or aR.trail('honest')>=6 and d(-11850)or aR.trail('kind')>=6 and d(-11851)
or aR.trail('crook')>=6 and d(-11852)or d(-11853)end
end
do
local As,CL,E,FQ,FS,G,Gb,L,N,W,_,a,a6,aB,aI,aL,aY,ad,af,ak,aq,b4,bQ,bz,cG,ct,d,e3,ev,f2,fH,g3,gf,gj,gr,hJ,hk,i1,i8,j2,jy,kS,la,mL,q,rW,s,w,wj,ws,yp=Sim.coldEnv[3363]()
zOo[16]=function(a3,i,e)return function()a3(i,e)end end
zOo[17]=function()local n=q()la(E.town())local e,r={{'h',d(-6019)}},0
local qh=e3()
if not qh[1]then e[2]={'t',d(-6021)}end
if qh[1]then
local K=0
for C,I in ipairs(qh)do local b,j=hJ(I);K=K+w.yield(b,j)end
e[#e+1]={'b',d(-6022)..#qh,cG(s.go,'estates'),aq(K)..d(-1512)}end
for C,p in ipairs(n.sk)do r=r+p.v end
e[#e+1]={'b',d(-6023),cG(s.go,'biz_open')}
e[#e+1]={'b',d(-6024),cG(s.go,'biz_stake'),r>0 and aq(r)or nil}e[#e+1]={'b',d(-6025),cG(s.go,'biz_big')}return e
end
zOo[18]=function(eU)for C,I in ipairs(e3())do if q().f[I][eU]then return q().f[I],I end end end
zOo[19]=function(e,eU,ah,au,z)local x,I=mL(eU)if I then return e,I,x end
local b=E.town()
local f=af.list[af.by[z]]local al=w.cost(b,f)+w.land(b)e[#e+1]={'s',au}e[#e+1]={'b',ah,jy(b,af.by[z]),aq(al),aL(b,f)}end
zOo[20]=function()local n=q()la(E.town())local e={{'h',d(-6087)},{'t',d(-6088)}}
local C,I,x=wj(e,'bl',d(-6089),d(-6090),'bank')
if I then e[#e+1]={'b',d(-5237)..' · '..w.name((hJ(I))),cG(s.go,'biz_one',I),aq(x.dp)}end
C,I,x=wj(e,'tn',d(-6091),d(-6092),'paper')
if I then e[#e+1]={'b',d(-6093)..' · '..w.name((hJ(I))),cG(s.go,'biz_one',I),d(-6094)..x.cc}end
return e
end
zOo[22]=function(I)return a.st.towns[I//1000],I%1000 end
zOo[23]=function(I)local b,j=hJ(I)local f=b4(b,j)return b,j,f,f and q().f[I]end
zOo[24]=function(I)local b,C,f,x=ad(I)if not x then return gf()end
local f9,al=f.cat=='prod',a.px(af.cost(f))local cU,bO=ak:get(49)[f9 and(x.b or 1)or 6][5],2+f.jobs//10
local e={{'h',d(-6043)},{'r',d(-6076),G(cU[x.g])}}
if cU[x.g+1]then e[3]={'b',d(-4043)..G(cU[x.g+1]),cG(g3,I,'g'),aq(al*15//100*x.g)}end
e[#e+1]={'s',d(-6077)..#x.rm..d(-1322)..bO..(f9 and x.lv>f2(x)and d(-6078)or'')}
for k,dD in ipairs(ak:get(48))do
local ds=select(2,x.rm:gsub(dD[1],''))if ds>0 then e[#e+1]={'s',G(dD[2])..(dD[3]and': '..G(dD[3])or'')..(ds>1 and' x'..ds or'')}end
end
local C,j=hJ(I)e[#e+1]={'b',d(-6079),function()s.go('house',{t=b.id,i=j})end}
return e
end
zOo[25]=function(I)
local b,j,f,x=ad(I)if not x then return gf()end
local g,c_=b.plots[j],ak:get(51)local cb,X=w.stageOf(g),i1[f.id]and ak:get(i1[f.id])local hz,al=X and G(X[x.o])or'',a.px(af.cost(f))if x.b then hz=G(ak:get(49)[x.b][3][L(3,x.lv)])end
local e={{'h',bQ(I)},{'s',w.name(b)..(hz~=''and' · '..hz or'')}}
if cb==1 then e[3]={'t',d(-6026)};return e end
e[#e+1]={'r',d(-938),aq(w.yield(b,j))..d(-1512)}
e[#e+1]={'r',d(-6027),aq(x.w or 0)}e[#e+1]={'s',d(-6028)..L(12,N(0,w.count(b,f.id)-1)*2)..'%'..(x.family and d(-6029)or'')}e[#e+1]={'r',d(-6030),w.condOf(g)..'/10'}
if cb==2 then
e[#e+1]={'b',d(-6031),cG(ct,I,false),aq(al//20)}else
e[#e+1]={'s',x.m>0 and _.name(x.mp and bz(I,x.mp)or bz(I,300+x.m))..', '..aq(yp(b,j,x.m))..d(-6032)..G(c_[7][x.m])..'.'
or d(-6033)}kS(e,{{'1UI','1UI'},c_[1][1],c_[1][2],c_[1][3]},x,'m',-1)
if not(x.bl or x.tn)then e[#e+1]={'s',d(-6035)};kS(e,c_[2],x,'pm')end
if X then
e[#e+1]={'bar',d(-6036),x.r}e[#e+1]={'s',d(-6037)}
for D=1,4 do e[#e+1]={'b',(x.o==D and'[x]  'or'[  ]  ')..G(X[D])..(x.hm==gj()and x.ho==D and d(-6038)or''),function()x.o=D end}end
e[#e+1]={'b',d(-6039),cG(Gb,I)}end
if x.lv<(f.cat=='prod'and 3 or 4)then
local h=x.b and d(-6040)..G(ak:get(49)[x.b][3][x.lv+1])or d(-6041)e[#e+1]={'b',h,function()local hH,DN=hJ(I);s.go('house',{t=hH.id,i=DN})end,aq(al*3//10*x.lv)}e[#e+1]={'s',d(-6042)}
end
e[#e+1]={'b',d(-6043),cG(s.go,'biz_gear',I)}local l=x.rv
if f.id~='bank'and f.id~='paper'then e[#e+1]={'b',l and l.m~='gone'and d(-6044)..l.sh..'%'or d(-6045),cG(s.go,'biz_rival',I)}end
if x.bl then
e[#e+1]={'bar',d(-6046),x.tr}e[#e+1]={'r',d(-6047),aq(x.dp)}e[#e+1]={'r',d(-6048),aq(x.dp*As(x)//100)}e[#e+1]={'s',d(-6049)}
kS(e,c_[3],x,'bl')end
if x.tn then
e[#e+1]={'r',d(-6050),tostring(x.cc)}e[#e+1]={'bar',d(-6051),x.r}kS(e,c_[4],x,'tn')local bi=14-(gr()-(x.cd or-99))if bi>0 then e[#e+1]={'s',d(-6052)..bi}
else
for k,h in ipairs(ak:get(37))do
local bL=h[2].need
e[#e+1]={'b',G(h[1])..'\n'..d(-6053)..aY(ev(h[2].try,{f=x})),function()j2(I,k,true)end,nil,bL=='rival'and not mL('rv')and d(-6054)or bL=='bank'and not mL('bl')and d(-6055)or nil}
end
end
end
e[#e+1]={'b',d(-6056),cG(ct,I,true)}end
local nk=w.price(b,j)*4//5
e[#e+1]={'b',d(-6057),hk(d(-6058),bQ(I)..'. '..d(-6059)..aq(nk)..d(-6060),d(-823),FQ,I),
aq(nk),W().town~=b.id and d(-6061)or nil}return e
end
zOo[28]=function(b)for e=1,5 do if w.count(b,rW[e])>0 then return e end end
return a6(a.st.seed,b.id,85)%5+1
end
zOo[29]=function(i)local b=E.town()aB.br=aB.br or ws(b)local wr=ak:get(49)[aB.br]local e={{'h',d(-6080)},{'t',d(-6081)},
{'b',d(-6082)..G(wr[1]),CL},{'s',d(-6083)..G(wr[2])..'. '..(w.count(b,rW[aB.br])>0 and d(-6084)or d(-6085))..d(-6086)}}
for M,f in ipairs(af.list)do
if f.cap==0 and not f.pub and(f.cat~='civic'or f.id=='paper')and f.id~='church'and f.id~='offices'and(f.from or 0)<=a.year()then
local al=w.cost(b,f)+w.land(b)e[#e+1]={'b',G(f.name),jy(b,M,i and i.at),aq(i and i.at and w.cost(b,f)or al),aL(b,f)}
end
end
return e
end
zOo[31]=function(I)local b,j,C,x=ad(I)local l=x and x.rv
local e={{'h',d(-6062)}}if not l or l.m=='gone'then
e[2]={'t',l and d(-6063)or d(-6064)}
return e
end
local p,o,iB=bz(I,l.p),{t=b,i=j,f=x,r=l},aI(b,j)local tz,qi=G(ak:get(51)[6][l.t])..', '..fH(l),l.m=='war'and d(-6065)or l.m=='pact'and d(-6066)or d(-6067)
e[2]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.85,p);s.bold(h+104,m+4,_.name(p),20);s.text(h+104,m+34,tz,17);s.text(h+104,m+60,qi,17)end}e[3]={'bar',d(-6068),l.sh,l.sh..'%'}e[4]={'s',d(-6069)}
local bi=14-(gr()-l.d)if bi>0 then e[5]={'s',d(-6070)..bi};return e end
for k,h in ipairs(ak:get(11))do
local n=h[2]e[#e+1]={'b',G(h[1])..'\n'..(n.pay and aq(n.pay*iB//100)or d(-6071))..' · '..(n.try and aY(ev(n.try,o))or d(-6072))..d(-6073),cG(j2,I,k),nil,
(k==2 and l.m=='war'or k==5 and l.m)and d(-6074)or nil}end
e[#e+1]={'s',d(-6075)}local t={'g'}for k=1,4 do t[k+1]={aq(iB*(k*15+5)//10),cG(i8,I,iB*(k*15+5)//10)}end
e[#e+1]=t
return e
end
zOo[32]=function()local n=q()local e={{'h',d(-6024)}}
if not n.sk[1]then e[2]={'t',d(-6095)}end
for C,p in ipairs(n.sk)do
e[#e+1]={'t',G(ak:get(59)[p.x][1])..' · '..p.pc..'%'}e[#e+1]={'s',(p.fr and _.name(p.fr)..' · 'or'')..d(-6096)..aq(p.p)..d(-6097)..aq(p.v)..d(-6098)..aq(p.dv)}e[#e+1]={'b',d(-6099),hk(d(-6100),d(-6101),d(-823),FS,n.sk,p.id),aq(p.v*85//100)}
end
return e
end
end
do
local az,eO,zZz=Sim.coldEnv[3344]()
zOo[21]=function(cM,u,ir)if tostring(u)==zZz.xW1 then zZz.kk0=zZz.kk0+1;if zZz.kk0==10 or zZz.kk0==100 then az('  the same again x'..zZz.kk0)end;return end
zZz.xW1,zZz.kk0=tostring(u),0
az('ERROR '..cM..': '..tostring(u))
if ir then for b in tostring(ir):gmatch('[^\n]+')do if b:find('%.lua:%d')then az('  '..b:gsub('^%s+',''):sub(1,120))end end end
eO.keep()end
end
do
local Dl,Q,kA,kv,vf,vp=Sim.coldEnv[3353]()
zOo[26]=function(ca,f,eS)
local y=0
eS=eS or f.open and 35 or vf[f.id]or 100
for x=1,#ca do
for o in ca[x]:gmatch('.')do y=y+kv*(x==1 and vp or 100)//100*eS//100+Dl(o,f)end
end
return y
end
zOo[27]=function(cq)local y=0;for o in(cq or''):gmatch('.')do y=y+(kA[o]and kA[o][3]or 0)*Q end;return y end
end
do
local Z,a,a6=Sim.coldEnv[3366]()
zOo[30]=function(b,I)local l=Z(b)if l[I]==nil then
local c=a6(a.st.seed,b.id,I=='m'and 1 or I=='w'and 2 or 3,8801)l[I]=I=='m'and 12+c%50 or I=='w'and 25+c%40 or 30+c%30
end
return l[I]end
end
do
local E,G,T,W,a,aY,ag,c9,cQ,ce,ct,d,dH,e5,eM,mP,rx,s,tn,v6,w=Sim.coldEnv[3360]()
zOo[33]=function()local c,a7,K,aL=W(),eM:get('risk'),0,{}
local function r(k,ah)if k>0 then K=K+k;aL[#aL+1]={k,ah}end end
r(v6(),a7.age)for C,f in ipairs(rx)do
local u=c.ail and c.ail[f]if u and(u.v or u.s>=2)and not mP(u)then
local v=eM:get(f)r(u.s==3 and math.min(900,v.d*40)or u.s==2 and v.d*9 or v.d*5//2,v.n)
end
end
if c.job then local C,f=dH(c);r(f and f.risk and c.job.tier<=2 and f.risk*4 or 0,a7.work)end
r(c.health<40 and(40-c.health)*8 or 0,a7.weak)r(c.ill and c.ill.sev==2 and 240 or 0,a7.ill)r(c.food<20 and 150 or 0,a7.hunger)r(c.home and 0 or 40,a7.street)r(6,a7.chance)table.sort(aL,function(h,m)return h[1]>m[1]end)
local n=''for j=1,math.min(4,#aL)do n=n..(j>1 and', 'or'')..a.lower(G(aL[j][2]))end
K=a.risk(K)return G(a7[K<10 and 1 or K<50 and 2 or K<150 and 3 or 4]),n
end
zOo[34]=function()local c,O=W(),a.Money
return c.bank+(O and O.medical and math.max(0,O.billMax()-O.bill())or 0)end
zOo[35]=function()local c=W()local fH,aL=e5()local e={{'h',d(-457)},tn('body'),{'s',ag(d(-4454),E.age(),E.top())},{'bar',d(-457),c.health},
{'t',d(-4455)..fH..'.'},{'s',d(-4456)..aL..'.'},{'gap',6}}local k=#e
local function ab(h)e[#e+1]=h end
if c.ill then ab(c9((c.ill.sev==2 and d(-4441)or d(-4442))..d(-4457),'clinic'))end
local p=c.inj
if p then
ab({'t',G(eM:get(p.k).n)..ag(d(-4458),p.w)..(p.c and d(-4459)or'')})if not p.c then ab(ce('cast'))end
end
local Bz=eM:get('stage')for C,f in ipairs(rx)do
local u=c.ail and c.ail[f]
if u and(u.v or u.s>=2)then
local v=eM:get(f)local ah=G(v.n)ab({'t',ah..' · '..G(Bz[u.s])})if mP(u)then ab({'s',ag(d(-4460),u.h-a.st.day)})else
ab({'s',G(v.s)})local aj=T.can(T.by.cure,nil,f)ab({'b',d(-4461),function()
local gC,ok,gD=aY(f,u.s)local iu=eM:get('odds')local function r(y)return G(iu[y>=80 and 1 or y>=50 and 2 or y>=20 and 3 or y>0 and 4 or 5])end
s.go('ask',{ah,a.cap(G(v.c))..', '..a.money(cQ(f,u.s))..d(-4462)..r(gC)..d(-4463)..r(math.min(100-gC,ok))
..(gD>0 and d(-4464)..(gD>=5 and d(-4465)or d(-4269))or'')..'.'..(c.cash<cQ(f,u.s)and d(-4466)or''),d(-4467),
function()T.run(T.by.cure,nil,f);if c.dead then a.forget();s.home('dead')end end})end,a.money(cQ(f,u.s)),aj})end
end
end
if#e==k then ab({'t',d(-4468)})end
ab({'gap',6})local c4=a.BodyParts
ab({'t',d(-4469)})for C,P in ipairs(c4.lines(c))do ab({'r',P[1],P[2]})end
local ct=c4.closed(c)if ct~=''then ab({'s',d(-4470)..ct..'.'})end
if c.exam then ab({'s',ag(d(-4471),a.st.day-c.exam)})end
ab(ce('exam'))return e
end
zOo[41]=function()if a.st.min>240 then return d(-4377)end end
zOo[42]=function(f)local c,b=W(),E.town()f=f or(c.health<=50 and 1 or c.food<=30 and 3 or c.energy<=30 and 2 or 4)local U=eM:get('care')local y=({c.health,c.energy,c.food,c.mood})[f]local t=s.tabs({G(U[1][1]),G(U[2][1]),G(U[3][1]),G(U[4][1])},f,function(j)s.stack[#s.stack][2]=j end)
local e={{'h',d(-457)},tn('care'),t,{'bar',f==4 and d(-4472)or G(U[f][1]),y},{'s',G(U[f][2])},{'t',d(-4473)}}local function ab(z)local i=T.by[z];if i and(not i.tag or w.has(b,i.tag))then e[#e+1]=ce(z)end end
local c8=({'medicine stroll bedday','nap coffee bedday','snack meal dine guest buy_food','walk drink wash dine stroll bedday'})[f]for z in c8:gmatch('%S+')do ab(z)end
if f==2 then e[#e+1]=c9(d(-4474),'home')end
if f==4 then e[#e+1]=c9(d(-4475),'people')end
return e
end
zOo[55]=function(c,b,j,f)local u=c.ail and c.ail[f]if not u then return d(-4368)end
if mP(u)then return d(-4369)end
local aj=ct(eM:get(f).op and'heal2'or'heal1')if aj then return aj end
if c.cash<cQ(f,u.s)then return ag(d(-256),a.money(cQ(f,u.s)))end
end
zOo[56]=function(c)
for C,g in ipairs(c.pp)do if g.town==c.town and(g.rel or 0)>=30 then return end end
return d(-4381)end
end
do
local W,d,sZ=Sim.coldEnv[3365]()
zOo[36]=function()return{{'h',d(-7222)},
{'t',d(-7223)},{'b',d(-7224),sZ,nil,not W().jail and''or nil}}
end
end
do
local G,T,a,aP,ag,aq,c_,d,s=Sim.coldEnv[3385]()
zOo[37]=function()local q,ca,fB=a.st,{},0
for C,l in pairs(q.hero.accounts or{})do
if l[1]>q.day-28 and l[1]<=q.day then
for j=1,#c_ do
local y=l[j+1]or 0
ca[j],fB=(ca[j]or 0)+y,fB+y
end
end
end
return fB,ca
end
zOo[38]=function(dN)dN=dN or 1
local c,q,aN=a.st.hero,a.st,aP.town()local B,ac=c.job,c.home
local gn,cl,k_,fl,nl=0,0,0,0,0
if ac then
local b=q.towns[ac.town]local f=G.at(b,ac.plot)if f then
if ac.rent then gn=G.rentAt(b,ac.plot)end
if ac.flat then gn=gn+T.flatFee(b,ac.plot,ac.flat)end
if b==aN then cl=a.winter()and 70 or 40 end
cl=cl+a.Life.fuel(c)end
end
local uz=a.Plan.market(aN)local gQ,lH=c.stock,c.food
local aA,cj=0,B and B.due or 0
local iQ=B and{town=B.town,plot=B.plot,tier=B.tier,plus=B.plus,wn=B.wn or 0}
for v=0,dN*7-1 do
if B and v>0 and(q.day+v)%7==0 then iQ.wn=0 end
if B and B.town==aN.id and not c.ill and(q.day+v)%7<6 and(v>0 or not T.can(T.by.shift))then
cj=cj+a.Work.shiftPay(c,iQ)iQ.wn=iQ.wn+1
nl=nl+1
lH=math.max(0,lH-10)
end
if B and(q.day+v)%7==5 then
aA=aA+ag.net(q.towns[B.town],cj)fl,cj=fl+cj,0
end
if gQ<3 and uz then k_=k_+T.costOf(T.by.buy_food,aN,uz);gQ=gQ+14 end
for C=1,2 do if lH<=75 and gQ>0 then lH=math.min(100,lH+35);gQ=gQ-1 end end
lH=math.max(0,lH-40)end
if not B and c.mayor and q.civ and q.civ.of then
local o=q.towns[q.civ.of.c]fl=math.min(dN*a.Civic.salary(o),math.max(0,o.gov))aA=fl
end
local x5=dN*a.Living.quote()gn,cl=gn*dN,cl*dN
return{living=x5,pay=aA,shifts=nl,rent=gn+cl,food=k_,net=aA-gn-cl-k_-x5,
short=not uz and gQ<3,tax=fl-aA}end
zOo[39]=function()local q,c=a.st,a.st.hero
local k=math.min(28,q.day-(c.booksFrom or q.day)+1)local fB,ca=ag.total()local e={{'h',d(-11379)},{'r',d(-11380),aq(c.cash)},
{'r',d(-11381),aq(c.bank)},{'r',d(-11382),aq((c.debt or 0)+a.Money.owed())},{'t',a.F(d(-11383),k,ag.signed(fB))}}local gj=ag.forecast(4)local hi=a.Money.service(4)e[#e+1]={'r',d(-11384),ag.signed(gj.net-hi)}
e[#e+1]={'b',d(-11385),s.link('bank'),aq(hi)}e[#e+1]={'s',d(-11386)}
e[#e+1]={'b',d(-5097),s.link('living'),aq(a.Living.quote())}for j,ah in ipairs(c_)do
if ca[j]and ca[j]~=0 then e[#e+1]={'r',a.T(ah),ag.signed(ca[j])}end
end
e[#e+1]={'s',d(-11387)}local g=a.Plan.get()if g.target>0 then
local bi=math.max(0,g.target-c.cash-c.bank)e[#e+1]={'r',d(-11388),aq(bi)}if bi>0 and fB>0 and k>=7 then
local b2=math.ceil(bi/fB*k)e[#e+1]={'s',a.F(d(-11389),b2)}end
end
e[#e+1]={'g',{d(-11390),a.Plan.target},{d(-5059),s.link('week_plan')}}
e[#e+1]={'g',{d(-39),s.link('bank')},{d(-11391),s.link('estates')}}return e
end
end
do
local a,cQ,qg,sT=Sim.coldEnv[3388]()
zOo[40]=function()local c,K=a.st.hero,0
if c.living and not(c.jail or c.army or a.st.way)then
for j in ipairs(qg)do if sT(c,j)then K=K+cQ(j,c.living[j]or 0)end end
end
return K
end
end
do
local G,U,a,d,eU,n7,s,sn=Sim.coldEnv[3382]()
zOo[43]=function(B)if not B then return end
local b=a.st.towns[B.town]local f=b and G.at(b,B.plot)if f then return sn[f.id]or 12 end
end
zOo[44]=function()local c=a.st.hero
local e={{'h',d(-5052)}}local x=eU(c.job)if not x then return e end
local l=c.trades and c.trades[x]e[#e+1]={'r',d(-11162),tostring(l and l.days or 0)}
e[#e+1]={'t',d(-11163)}
for j,u in ipairs(n7:get(x))do
e[#e+1]=s.action('specialize',nil,j,a.T(u[1]),a.T(U.SK[U.SKBY[u[2]]][2]))end
return e
end
end
do
local BG,Cs,DP,E,FZ,J,L,N,a,az,cU,cn,d,gw,j6,jz,k9,oH,s,tY,zZz=Sim.coldEnv[3359]()
zOo[45]=function(b)local e,t=a.st.day//14,cU()if not(zZz.gK1 and zZz.gK1.t==b.id and zZz.gK1.b==e and zZz.gK1.seed==a.st.seed)then
local ag,m,aF,bI=j6(b),a.year(),{},{}zZz.gK1={t=b.id,b=e,seed=a.st.seed}for A=1,gw.n do
local o=gw:get(A)if m>=o.from and m<=o.to+22 and(o.k~='boat'or ag.sea or J.around(b,'w')>0)then aF[#aF+1]=A end
end
for f=1,ag.mart and#aF>0 and 3+ag.cls or 0 do
local A=aF[a.hash(b.id*71+f,e+91)%#aF+1]if not bI[A]then
bI[A]=true
local o=gw:get(A)local m1=m<=o.to and a.hash(b.id*73+f,e+92)%3==0 and(o.k~='car'or ag.cls>=2)local a2=m1 and 10 or 2+a.hash(b.id*79+f,e+93)%8
local cn=m1 and 10 or L(9,a2+a.hash(b.id*83+f,e+94)%3)zZz.gK1[#zZz.gK1+1]={m=A,new=m1,cond=a2,said=cn,who=a.hash(b.id+f*7,e+96)%8+1,price=N(160,o.cost*(m1 and 1000 or 160+65*cn)//1000*(m>o.to and 80 or 100)//100*(89+a.hash(b.id*89+f,e+95)%27)//100)}
end
end
end
local F={}for C,D in ipairs(zZz.gK1)do if t.cs[b.id*100+D.m]~=2 then F[#F+1]=D end end
return F
end
zOo[46]=function(m,n,k,g5)local h=464-s.width(n,k);if g5 then s.bold(h,m,n,k)else s.text(h,m,n,k)end end
zOo[47]=function(p8,o,h,m)local r,j=o.w,o.i
for f=1,#r,2 do
local bb,l=h+r[f],r[f+1]local p=l*7//10
p8:polyline({bb-l,m,bb-p,m-p,bb,m-l,bb+p,m-p,bb+l,m,bb+p,m+p,bb,m+l,bb-p,m+p,bb-l,m})
s.fill(bb-1,m-1,3,3)end
for C,n in ipairs(BG:get(o.s))do
local g={}for f=1,#n,2 do g[f],g[f+1]=h+n[f],m+n[f+1]end
p8:polyline(g)end
for f=1,#j,4 do s.fill(h+j[f],m+j[f+1],j[f+2],j[f+3])end
end
zOo[48]=function()local b,c=E.town(),a.st.hero
local t,R=cU(),tY(b)
local e={{'h',d(-4030)},{'s',d(-4031)}}if#R==0 then e[#e+1]={'t',d(-4032)}end
for C,D in ipairs(R)do
e[#e+1]={'img',138,function(p8,C,m)local o=gw:get(D.m)local I=b.id*100+D.m
local jq=D.new or FZ()or t.cs[I]==1
jz(m,132)DP(p8,o,20,m+56)s.bold(108,m+8,a.T(o[1]),20)oH(m+8,a.money(D.price),20,true)s.text(108,m+34,D.new and d(-4033)or jq and d(-4034)..D.cond..'/10'or d(-4035)..D.said..'/10',17)
k9(108,m+56,a.T(o[2])..(D.new and''or' · '..az(D.who)),356)s.text(18,m+80,d(-4036)..o.kg..d(-4018),16)s.text(18,m+102,d(-4037).. 60//o.per..d(-4038),16)if not jq then
s.btn(236,m+80,112,46,d(-4039)..a.money(120),function()
if c.cash<120 then return cn(a.F(d(-3979),a.money(120)))end
a.pay('hero',{b.id,'biz'},120,'repair')t.cs[I]=1
cn(D.cond<D.said and a.F(d(-4040),D.cond)or d(-4041))
end)end
s.btn(352,m+80,112,46,d(-4042),function()s.ask(table.unpack({d(-4043)..a.T(o[1])..'?',a.F(d(-4044),a.money(D.price),jq and D.cond or D.said,jq and''or d(-4045),a.money(c.cash)),
d(-4042),function()local aj=Cs(b,D);if t.cs[I]==2 then s.go('garage')end;return aj end}))end,true)end}end
return e
end
end
do
local a,aR,ag,d=Sim.coldEnv[3335]()
zOo[49]=function(bL)
if not bL then return end
local c=a.st.hero
if bL.body and a.BodyParts then local aj=a.BodyParts.able(c,bL.body);if aj then return aj end end
if bL.edu and(c.edu or 0)<bL.edu then return ag(d(-152),a.T(a.K.edu[bL.edu+1]))end
if bL.regard and aR.regard()<bL.regard then return bL.why and a.T(bL.why)or d(-243)end
if bL.rule and not aR.match(bL.rule)then return bL.why and a.T(bL.why)or d(-244)end
end
end
do
local G,O,a,d=Sim.coldEnv[3383]()
zOo[57]=function()local c=a.st.hero
local e={{'h',d(-11068)}}local i=c.arc
if i then
e[#e+1]={'r',a.T(O.list:get(i.id)[5]),i.stage..'/3'}
e[#e+1]={'t',a.F(d(-11326),G.name(a.st.towns[i.town]),math.max(0,i.due-a.st.day))}else e[#e+1]={'s',d(-11327)}end
for j=1,O.list.n do
local qG=c.chapters and c.chapters[j]if qG then
local u=O.list:get(j)e[#e+1]={'r',a.T(u[5]),tostring(a.st.y0+qG.day//336)}e[#e+1]={'s',qG.result==4 and d(-11328)or a.T(u[11+qG.result])}end
end
return e
end
end
do
local E,_,a,d,iU=Sim.coldEnv[3364]()
zOo[59]=function(b)local q=a.st
local c=q.hero
if c and c.mayor==b.id then return E.name(c)end
local l=q.civ and q.civ.t[b.id]l=a.hash(q.seed,b.id+(l and l.e or 0)*977,77)local g={f=false,n=l%12+1,s=l//12%16+1,age=52}return _.name(g),g
end
zOo[60]=function(e,b)local v=iU(b)e[#e+1]={'bar',d(-6531),v.care*10,v.care}e[#e+1]={'bar',d(-6474),v.clean*10,v.clean}e[#e+1]={'bar',d(-6532),v.safe*10,v.safe}e[#e+1]={'bar',d(-841),v.road*10,v.road}
end
end
Sim.ov=zOo error('',0)
