local zOo={}
do
local Bg,E,G,Gb,H5,H6,HP,I0,K,N,R,S,a,a4,ah,al,b3,cV,cp,d,lO,nW,oB,ov,pZ,rp,s,vG,y,yF,zZz=Sim.coldEnv[3369]()
zOo[1]=function()local b,e,c=S(),lO(),E.town()local aa=a.st.day
if not e then
zZz.bK1=zZz.bK1 or{n=1,s=1}return{{'h',d(-5291)},{'s',d(-8530)},{'img',176,cp},
{'t',d(-8531)},
{'b',d(-8532)..G(al:get('names')[zZz.bK1.n]),function()zZz.bK1.n=zZz.bK1.n%10+1 end},{'b',d(-8533)..a.lower(G(al:get('style')[zZz.bK1.s][1])),function()repeat zZz.bK1.s=zZz.bK1.s%8+1 until I0(zZz.bK1.s)end},{'b',d(-8534),function()
a.st.band={nm=zZz.bK1.n,st=zZz.bK1.s,sk=8,m={},songs={},recs={},pop={},last={},tour={},tie=20,n=0,next=aa+20,reh=-1,best=0,f=0}cV({'25N','25N'},al:get('names')[zZz.bK1.n])zZz.bK1=nil
end}}end
local ba=e.pop[c.id]or 0
local F={{'h','«'..G(al:get('names')[e.nm])..'»'},{'s',Bg(e.f)..d(-8536)..e.n},{'s',G(al:get('style')[e.st][1])..d(-8537)..e.sk..(#e.m>0 and d(-8538)..e.tie or'')},{'bar',d(-8539),e.f},
{'s',(e.roy or 0)>0 and d(-8540)..a.money(e.roy)..d(-1733)or d(-8541)}}F[#F+1]=s.tabs({d(-8542),d(-8543),d(-8544),d(-8545)},zZz.cm0,function(g)zZz.cm0,zZz.gv2=g,nil end)
local function ad(h)F[#F+1]=h end
if zZz.cm0==1 then
ad({'img',176,cp})ad({'t',d(-8546)..ba//10 ..d(-8547)..(e.last[c.id]and aa-e.last[c.id]<28 and d(-8548)or d(-8549))})
for g=1,5 do
local eP=al:get('hall')[g]if Gb(c,eP)then
local am=HP(e,c,g,eP)ad({'b',G(eP[1]),function()vG(e,c,g)end,d(-8550)..yF(e,c,g,eP)..(eP[3]>0 and d(-8551)..a.money(eP[3]*R)or''),am or nil})end
end
ad({'b',d(-8552),function()H6(e)end,nil,e.reh==aa and d(-8553)or nW(120,14)or nil})elseif zZz.cm0==2 then
local g2=K.roadsOf(c.id)
if#g2==0 then ad({'t',d(-8554)})end
for j,n in ipairs(g2)do
if j<=8 then
local z=n[1]==c.id and n[2]or n[1]local jv=not e.last[z]or aa-e.last[z]>=28
ad({'b',y.name(a.st.towns[z]),function()s.go('trip',z)end,d(-8555)..(e.pop[z]or 0)//10 ..(jv and''or d(-8556))})end
end
elseif zZz.cm0==3 then
if#e.songs==0 then ad({'t',d(-8557)})
else
ad({'img',#e.songs*30,function(t,h,m)local jA=al:get('songk')for g,l in ipairs(e.songs)do
local bu=m+(g-1)*30
s.text(h,bu+2,b3(l)..', '..G(jA[l.k]),16)for k=1,10 do if k<=l.q then s.fill(h+316+k*13,bu+4,9,12)else t:rect(h+316+k*13,bu+4,9,12)end end
end
end})end
local ep=e.wr and 6-(aa-e.wr)or 0
local am=ep>0 and d(-8558)..ep..'.'or nW(180,18)if am then ad({'s',am})else
local aO={'g'}for g=1,3 do aO[g+1]={d(-8559)..G(al:get('songk')[g]),function()rp(e,g)end}end
ad(aO)end
ad({'b',ah(d(-8560),a.money(60*R)),function()oB(e,c)end,nil,H5(e,c)})ad({'s',d(-8561)})
else
local rU=al:get('inst')local function aO(A,aY,aZ)ad({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(rU[A.i])..' '..A.sk..d(-8562)..(aZ and''or d(-8563)..A.h),16)
end})ad({'b',aY,aZ})end
for g,A in ipairs(e.m)do
ad({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(rU[A.i])..' '..A.sk..d(-8563)..A.h,16)s.btn(h+336,m+8,112,44,d(-8564),function()
s.ask(d(-8565),a.People.name(A)..d(-8566),d(-8564),function()a4(e,g);pZ(e,-6)end)end)end})end
if#e.m<4 then
local J=ov(e,c)
ad({'s',#J>0 and d(-8567)or d(-8568)})for B,A in ipairs(J)do
ad({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)
s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,s.pick(262,16,G(rU[A.i])..d(-8569)..A.sk..d(-8562),G(rU[A.i])..', '..A.sk..'/100'),16)s.btn(h+336,m+8,112,44,d(-8570),function()if A.sk>35+e.f and A.sk>e.sk+25 then return a.note(d(-8571))end
e.m[#e.m+1]=A;e.tie=N(5,e.tie-12)a.note(a.People.name(A)..d(-8572))end)end})end
else ad({'s',d(-8573)})end
end
return F
end
end
do
local E,a,d,lT=Sim.coldEnv[3340]()
zOo[2]=function(b,c,k,h)if(h or 0)<=0 or b.cash<h then return d(-521)end end
zOo[49]=function(b)if b.stock<1 then return d(-481)end
if b.food>75 then return d(-482)end
end
zOo[50]=function(i)
local m=a.year()return not(i.y0 and m<i.y0 or i.y1 and m>i.y1 or i.rich and a.st.hero.cash<lT(i,E.town(),0)//2)end
zOo[53]=function(b)b.stock=b.stock-1;E.fx({food=35});return d(-483)end
end
do
local E,Gz,K,X,a,d,fa,s,wU,y,yo=Sim.coldEnv[3350]()
zOo[3]=function(i,k)if type(i)=='string'then i=X.by[i]end
local b=a.st.hero
local cN=i.id=='put'and b.cash or b.bank
return{'b',a.T(i.name),function()s.sum(a.T(i.name),(i.id=='put'and d(-793)or d(-794))..a.money(cN),cN,a.T(i.name),function(j)
local W,am=X.run(i,k,j)return not W and am or nil
end)end,a.money(cN),cN<=0 and(i.id=='put'and d(-795)or d(-796))or X.can(i,k,1)}end
zOo[51]=function(c,c1)local bx,F={},{}for B,k in ipairs(y.find(c,c1))do
local Q=y.kindOf(c.plots[k])if not bx[Q]then bx[Q]=true;F[#F+1]=k end
end
return F
end
zOo[52]=function(eL)local c=E.town()local ab
for B,o in ipairs(X.CATS)do if o[1]==eL then ab=a.T(o[2])end end
local e,l9={{'h',ab}},{}for B,i in ipairs(X.list)do
if i.cat==eL and X.shown(i)then
if not i.tag then
if i.id~='letter'then e[#e+1]=fa(i)end
elseif i.id=='put'or i.id=='take'then
if y.has(c,i.tag)then
local b=a.st.hero
e[#e+1]=s.moneyRow(i,nil)else l9[#l9+1]=i end
elseif i.id=='letter'then
if not y.has(c,i.tag)then l9[#l9+1]=i end
else
local V=Gz(c,i.tag)for B,k in ipairs(V)do e[#e+1]=fa(i,k,nil,a.T(y.at(c,k).name)..': '..a.T(i.name))end
if#V==0 then l9[#l9+1]=i end
end
end
end
if#l9>0 then
e[#e+1]={'gap',8}
e[#e+1]={'t',d(-807)}for B,i in ipairs(l9)do
local z,af=K.nearest(c.id,i.tag)e[#e+1]={'s',a.T(i.name)..' — '..(z and a.F(d(-808),y.name(a.st.towns[z]),a.span(af.mins))or d(-809))..'.'}
end
e[#e+1]={'b',d(-810),function()s.home('map')end}end
return e
end
zOo[57]=function()local q,c=a.st,E.town()local o=y.scan(c)local r,u,C=y.labour(c)local e={{'h',y.name(c)..', '..y.class(c)},
{'r',d(-966),a.F(d(-967),o.res,o.cap-o.res)},{'r',d(-932),a.F(d(-968),C,r)},{'r',d(-969),tostring(r-u)},
{'r',d(-970),K.natName(K.natOf(c))..(c.cap and d(-938)or'')},{'r',d(-971),a.money(c.gov)},{'gap',6},{'t',d(-972)}}
table.insert(e,7,{'b',d(-973),function()s.go('local_history',c.id)end})local j={}for k=1,#c.plots do local eL=yo(c,k);j[eL]=(j[eL]or 0)+1 end
for B,eL in ipairs(wU)do
if j[eL[1]]then e[#e+1]={'b',a.T(eL[2]),function()s.go('list',eL[1])end,tostring(j[eL[1]])}end
end
if y.rail(c)then e[#e+1]={'s',d(-974)}end
return e
end
end
do
local E,EU,G,H7,I,M,N,R,S,Y,a,aL,ah,au,cG,d,d5,dJ,gv,i4,iW,j6,j8,lb,s,vb,y,zN,zZz=Sim.coldEnv[3364]()
zOo[4]=function(g)for B,J in ipairs(dJ().ln)do if J.k==g then return J end end end
zOo[5]=function()local b,c=S(),E.town()if(b.insolvent or 0)>a.st.day then return 0 end
local dR,aE=b.job and a.Work.weekPay(b,b.job)*8 or a.st.civ and a.st.civ.of and a.wx(1240)*8 or 0,false
for k=1,#c.plots do if c.plots[k]>>16&3==2 then aE=true;dR=dR+y.price(c,k)//4 end end
for B,J in ipairs(dJ().ln)do if J.k~='s'then dR=dR-J.p end end
if b.traits and b.traits.record then dR=dR//2 end
if aE and dR<1000*R then dR=1000*R end
if dR>0 then dR=dR//100*a.Self.lean(c)end
if(b.auditUntil or 0)>a.st.day then dR=dR+dR//5 end
if a.Press.active("panic",c.id)then dR=dR//2 end
return Y(dR,0,4000000)//1000*1000
end
zOo[6]=function(ej)local O,cI=0,0
local A=a.st.mon
if A then for B,J in ipairs(A.ln)do
local f=J.p
cI=N(cI,J.s)for k=1,ej do
f=f+zN(f,J.r)local cQ=M(J.w,f)O,f=O+cQ,f-cQ
end
end end
return O,cI
end
zOo[7]=function()local b,A,c=S(),dJ(),E.town()local ba=y.has(c,'bank')local e={{'h',d(-5962)},{'r',d(-5963),au(b.bank)..d(-5964)}}
local h1=I.service(1)if h1>0 then
e[#e+1]={'r',d(-5965),au(h1)}e[#e+1]={'r',d(-5966),au(iW(b)*2//5)}end
if(b.insolvent or 0)>a.st.day then e[#e+1]={'s',d(-5967)..' '..(b.insolvent-a.st.day)}end
if ba then
e[#e+1]=s.moneyRow('put')e[#e+1]=s.moneyRow('take')else e[#e+1]={'s',d(-5968)}end
if b.debt then
e[#e+1]={'r',d(-1589),au(b.debt)}e[#e+1]={'b',d(-5969)..au(M(b.debt,10*R)),function()a.Story.repay()end}
end
for j,J in ipairs(A.ln)do
e[#e+1]={'r',G(aL[J.k]),au(J.p)}e[#e+1]={'s',d5(J.r)..d(-5970)..au(J.w)..d(-5971)..G(j6:get('stage')[M(4,J.s)+1])}e[#e+1]={'b',d(-5972),function()
s.sum(G(aL[J.k]),d(-5973)..au(J.p)..d(-5974)..au(b.cash),M(J.p,b.cash),d(-5975),function(w)H7(j,w)end)end,nil,b.cash<=0 and d(-795)or nil}end
if#A.ln==0 and not b.debt then e[#e+1]={'s',d(-5976)}end
if not ba then return e end
local dR=I.limit()e[#e+1]={'t',dR>0 and ah(d(-5977),au(dR))or d(-5978)}
if vb('g')then e[#e+1]={'s',d(-5979)}elseif dR>0 then
e[#e+1]={'b',d(-5980),function()s.sum(d(-5981),d(-5982),dR,d(-5983),function(tO)
s.go('loan',{k='g',c=tO,fn=function()return true end,d=1,y=2})end)end,d(-5680)..au(dR)}end
local AR=b.job
for B,f in ipairs(b.pp)do if f.rel>=60 then AR=true end end
e[#e+1]={'b',cG(d(-5984)),function()gv(d(-5985),cG(d(-5986)),d(-5987),function()EU('s',120*R,75,8*R)end)end,nil,
a.Hero.held(b)or(b.insolvent or 0)>a.st.day and d(-5988)or vb('s')and d(-5979)or not AR and d(-5989)or nil}
return e
end
zOo[8]=function(k)local c,b=E.town(),S()local p=k and i4(c,k)if not p or p.d.a then return{{'h',d(-6137)},{'b',d(-1070),function()s.back()end}}end
local e={{'h',d(-6138)..a.lower(G(p.k.name))},{'t',d(-6139)},{'s',lb(p)}}
s.pad(e,b.cash//100,function()return zZz.O2 end,function(w)zZz.O2=w end)e[#e+1]={'b',ah(d(-6140),au(zZz.O2*100)),function()if j8(p,zZz.O2*100)then s.back()end end,nil,zZz.O2<1 and d(-766)or nil}
return e
end
end
do
local a,kC=Sim.coldEnv[3360]()
zOo[9]=function(ab)if not(ctx and ctx.storage)then return end
local an,q9,BZ
for B,x in ipairs({ab,ab..'b'})do
local l=kC(x)local n4,g=(l and l:sub(1,2)=='S2'and l or''):match('()\n#(%d+)$')if n4 then
g=tonumber(g)local dZ,c=pcall(a.parse,l,3,n4-1)
if dZ and type(c)=='table'and(not q9 or g>q9)then an,q9,BZ=c,g,x end
end
end
return an,q9,BZ
end
end
do
local G,a,al,d,im,rO,sW,z9=Sim.coldEnv[3374]()
zOo[10]=function()return im('simhall.txt')or{}end
zOo[11]=function(k)local u=rO()[k]if not u then return{{'h',d(-10059)}}end
local e={{'h',d(-10060)},{'t',G(u.n)..' ('..u.b..' — '..u.d..'), '..G(al:get(23+u.k)[4])..'. '..z9(u)..'.'},{'t',sW(u.sc)..': '..u.sc..'/100.'},{'t',u.w and'«'..G(u.w)..'»'or''}}for B,A in ipairs(u.x)do local l=a.how[4]and A[a.how[4]]or a.L(A[2],A[3]);if l~=''then e[#e+1]={'s',A[1]..' · '..l}end end
return e
end
end
do
local G,a,aO,aX,au,d,s=Sim.coldEnv[3383]()
zOo[12]=function(w)if w and w[1]>0 then return'$'..w[1]..string.format('%06d.%02d',w[2]//100,w[2]%100)end
return a.money(w and w[2]or 0)end
zOo[13]=function()local q,b=a.st,a.st.hero
local e={{'h',aX.name()},{'s',a.Secret.title(b)}}
aO(e,d(-13115),aX.age())aO(e,d(-16573),a.Story.originTitle()or G.name(q.towns[b.born or b.startTown or b.town]))aO(e,d(-16574),b.edu..'/3')aO(e,d(-16575),b.shifts)aO(e,d(-16576),b.built or 0)
for B,C in ipairs(b.posts or{})do
local c=q.towns[C.town]e[#e+1]={'s',(q.y0+C.day//336)..' · '..G.name(c)..' · '..a.Work.postName(C.k,C.plot,C.tier,q.y0+C.day//336)}end
e[#e+1]={'s',a.F(d(-12751),q.y0+(b.sinceBio or q.day)//336)}
aO(e,d(-16577),au(b.earnedLife))aO(e,d(-16578),au(b.spentLife))aO(e,d(-16579),a.money(b.cash+b.bank))aO(e,d(-16580),#(q.fam and q.fam.kids or{}))if q.fam and q.fam.gk and q.fam.gk[1]then aO(e,d(-16581),#q.fam.gk)end
aO(e,d(-16582),#b.pp)local an
for B,f in ipairs(b.pp)do if not an or f.rel>an.rel then an=f end end
if an then
aO(e,d(-16583),a.People.name(an))if b.dead and an.rel>=60 then e[#e+1]={'s',a.F(d(-12752),a.People.name(an))}end
end
aO(e,d(-16584),a.Check.n('saved'))aO(e,d(-16585),a.Check.n('taught'))aO(e,d(-16586),a.Check.n('kept'))aO(e,d(-16587),b.cases or 0)for B,z in ipairs(a.Press.history)do
local j=b.periods and b.periods[z]if j then e[#e+1]={'r',a.T(a.Press.KINDS:get(z).t),tostring(j)}end
end
if b.dead then aO(e,d(-16588),a.T(aX.CAUSE[b.dead.cause]or aX.CAUSE.ill))end
e[#e+1]={'g',{d(-12753),s.link('deeds')},{d(-12754),s.link('chapters')},
{d(-12755),s.link('perks')},{d(-12756),s.link('rep')}}return e
end
end
do
local a,aV,bs,d=Sim.coldEnv[3398]()
zOo[14]=function(b)local c,j,qh=aV.tags(b),bs.n,a.Rep.get
return j('saved')>=2 and d(-13527)
or qh('crime')>=60 and aV.trail('honest')<=-6 and d(-13528)or c.mayor and d(-13529)or aV.class(b)==5 and d(-16551)
or bs.sk('med')>=60 and d(-13531)or(j('taught')>=3 or bs.sk('teach')>=60)and d(-13532)or qh('workers')>=60 and d(-13533)or(a.st.fam and a.st.fam.kids and#a.st.fam.kids>=4)and d(-13534)
or j('ruin')>=1 and aV.class(b)==1 and d(-13535)or(b.fame and b.fame[b.town]or 0)>=80 and d(-6321)or aV.trail('honest')>=6 and d(-16552)or aV.trail('kind')>=6 and d(-13537)
or aV.trail('crook')>=6 and d(-13538)or d(-16553)end
end
do
local Ay,CI,E,Fl,G,IR,Iu,Ix,M,N,S,V,_,a,aC,aM,aP,ag,al,au,b3,bE,bc,bj,cF,cW,cl,d,d6,eX,eq,f8,fX,g5,gW,gb,h3,hN,iu,j1,j8,k6,lZ,mg,n6,q,s,tz,x6,y,yf=Sim.coldEnv[3365]()
zOo[15]=function(aZ,i,e)return function()aZ(i,e)end end
zOo[16]=function()local l=q()mg(E.town())local e,r={{'h',d(-6743)}},0
local rY=fX()
if not rY[1]then e[2]={'t',d(-6745)}end
if rY[1]then
local O=0
for B,L in ipairs(rY)do local c,k=iu(L);O=O+y.yield(c,k)end
e[#e+1]={'b',d(-6746)..#rY,cW(s.go,'estates'),au(O)..d(-1767)}end
for B,p in ipairs(l.sk)do r=r+p.v end
e[#e+1]={'b',d(-6747),cW(s.go,'biz_open')}
e[#e+1]={'b',d(-6748),cW(s.go,'biz_stake'),r>0 and au(r)or nil}e[#e+1]={'b',d(-6749),cW(s.go,'biz_big')}return e
end
zOo[17]=function(fp)for B,L in ipairs(fX())do if q().f[L][fp]then return q().f[L],L end end end
zOo[18]=function(e,fp,ab,av,z)local x,L=n6(fp)if L then return e,L,x end
local c=E.town()
local g=ag.list[ag.by[z]]local ap=y.cost(c,g)+y.land(c)e[#e+1]={'s',av}e[#e+1]={'b',ab,d6(c,ag.by[z]),au(ap),aP(c,g)}end
zOo[19]=function()local l=q()mg(E.town())local e={{'h',d(-6811)},{'t',d(-6812)}}
local B,L,x=x6(e,'bl',d(-6813),d(-6814),'bank')
if L then e[#e+1]={'b',d(-5962)..' · '..y.name((iu(L))),cW(s.go,'biz_one',L),au(x.dp)}end
B,L,x=x6(e,'tn',d(-6815),d(-6816),'paper')
if L then e[#e+1]={'b',d(-6817)..' · '..y.name((iu(L))),cW(s.go,'biz_one',L),d(-6818)..x.cc}end
return e
end
zOo[21]=function(L)return a.st.towns[L//1000],L%1000 end
zOo[22]=function(L)local c,k=iu(L)local g=cl(c,k)return c,k,g,g and q().f[L]end
zOo[23]=function(L)local c,B,g,x=V(L)if not x then return f8()end
local gL,ap=g.cat=='prod',a.px(ag.cost(g))local da,b0=al:get(49)[gL and(x.b or 1)or 6][5],2+g.jobs//10
local e={{'h',d(-6767)},{'r',d(-6800),G(da[x.g])}}
if da[x.g+1]then e[3]={'b',d(-4362)..G(da[x.g+1]),cW(hN,L,'g'),au(ap*15//100*x.g)}end
e[#e+1]={'s',d(-6801)..#x.rm..d(-1576)..b0..(gL and x.lv>gb(x)and d(-6802)or'')}
for j,d7 in ipairs(al:get(48))do
local cN=select(2,x.rm:gsub(d7[1],''))if cN>0 then e[#e+1]={'s',G(d7[2])..(d7[3]and': '..G(d7[3])or'')..(cN>1 and' x'..cN or'')}end
end
local B,k=iu(L)e[#e+1]={'b',d(-6803),function()s.go('house',{t=c.id,i=k})end}
return e
end
zOo[24]=function(L)
local c,k,g,x=V(L)if not x then return f8()end
local f,b2=c.plots[k],al:get(51)local cp,Z=y.stageOf(f),j1[g.id]and al:get(j1[g.id])local ij,ap=Z and G(Z[x.o])or'',a.px(ag.cost(g))if x.b then ij=G(al:get(49)[x.b][3][M(3,x.lv)])end
local e={{'h',b3(L)},{'s',y.name(c)..(ij~=''and' · '..ij or'')}}
if cp==1 then e[3]={'t',d(-6750)};return e end
e[#e+1]={'r',d(-951),au(y.yield(c,k))..d(-1767)}
e[#e+1]={'r',d(-6751),au(x.w or 0)}e[#e+1]={'s',d(-6752)..M(12,N(0,y.count(c,g.id)-1)*2)..'%'..(x.family and d(-6753)or'')}e[#e+1]={'r',d(-6754),y.condOf(f)..'/10'}
if cp==2 then
e[#e+1]={'b',d(-6755),cW(cF,L,false),au(ap//20)}else
e[#e+1]={'s',x.m>0 and _.name(x.mp and bE(L,x.mp)or bE(L,300+x.m))..', '..au(Ay(c,k,x.m))..d(-6756)..G(b2[7][x.m])..'.'
or d(-6757)}lZ(e,{{'1fc','1fc'},b2[1][1],b2[1][2],b2[1][3]},x,'m',-1)
if not(x.bl or x.tn)then e[#e+1]={'s',d(-6759)};lZ(e,b2[2],x,'pm')end
if Z then
e[#e+1]={'bar',d(-6760),x.r}e[#e+1]={'s',d(-6761)}
for D=1,4 do e[#e+1]={'b',(x.o==D and'[x]  'or'[  ]  ')..G(Z[D])..(x.hm==gW()and x.ho==D and d(-6762)or''),function()x.o=D end}end
e[#e+1]={'b',d(-6763),cW(IR,L)}end
if x.lv<(g.cat=='prod'and 3 or 4)then
local h=x.b and d(-6764)..G(al:get(49)[x.b][3][x.lv+1])or d(-6765)e[#e+1]={'b',h,function()local ev,Gn=iu(L);s.go('house',{t=ev.id,i=Gn})end,au(ap*3//10*x.lv)}e[#e+1]={'s',d(-6766)}
end
e[#e+1]={'b',d(-6767),cW(s.go,'biz_gear',L)}local n=x.rv
if g.id~='bank'and g.id~='paper'then e[#e+1]={'b',n and n.m~='gone'and d(-6768)..n.sh..'%'or d(-6769),cW(s.go,'biz_rival',L)}end
if x.bl then
e[#e+1]={'bar',d(-6770),x.tr}e[#e+1]={'r',d(-6771),au(x.dp)}e[#e+1]={'r',d(-6772),au(x.dp*CI(x)//100)}e[#e+1]={'s',d(-6773)}
lZ(e,b2[3],x,'bl')end
if x.tn then
e[#e+1]={'r',d(-6774),tostring(x.cc)}e[#e+1]={'bar',d(-6775),x.r}lZ(e,b2[4],x,'tn')local bp=14-(g5()-(x.cd or-99))if bp>0 then e[#e+1]={'s',d(-6776)..bp}
else
for j,h in ipairs(al:get(37))do
local bY=h[2].need
e[#e+1]={'b',G(h[1])..'\n'..d(-6777)..bc(eX(h[2].try,{f=x})),function()k6(L,j,true)end,nil,bY=='rival'and not n6('rv')and d(-6778)or bY=='bank'and not n6('bl')and d(-6779)or nil}
end
end
end
e[#e+1]={'b',d(-6780),cW(cF,L,true)}end
local oG=y.price(c,k)*4//5
e[#e+1]={'b',d(-6781),h3(d(-6782),b3(L)..'. '..d(-6783)..au(oG)..d(-6784),d(-830),Iu,L),
au(oG),S().town~=c.id and d(-6785)or nil}return e
end
zOo[27]=function(c)for e=1,5 do if y.count(c,tz[e])>0 then return e end end
return bj(a.st.seed,c.id,85)%5+1
end
zOo[28]=function(i)local c=E.town()aC.br=aC.br or yf(c)local ye=al:get(49)[aC.br]local e={{'h',d(-6804)},{'t',d(-6805)},
{'b',d(-6806)..G(ye[1]),Fl},{'s',d(-6807)..G(ye[2])..'. '..(y.count(c,tz[aC.br])>0 and d(-6808)or d(-6809))..d(-6810)}}
for Q,g in ipairs(ag.list)do
if g.cap==0 and not g.pub and(g.cat~='civic'or g.id=='paper')and g.id~='church'and g.id~='offices'and(g.from or 0)<=a.year()then
local ap=y.cost(c,g)+y.land(c)e[#e+1]={'b',G(g.name),d6(c,Q,i and i.at),au(i and i.at and y.cost(c,g)or ap),aP(c,g)}
end
end
return e
end
zOo[30]=function(L)local c,k,B,x=V(L)local n=x and x.rv
local e={{'h',d(-6786)}}if not n or n.m=='gone'then
e[2]={'t',n and d(-6787)or d(-6788)}
return e
end
local p,o,jm=bE(L,n.p),{t=c,i=k,f=x,r=n},aM(c,k)local rZ,l3=G(al:get(51)[6][n.t])..', '..eq(n),n.m=='war'and d(-6789)or n.m=='pact'and d(-6790)or d(-6791)
e[2]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.85,p);s.bold(h+104,m+4,_.name(p),20);s.text(h+104,m+34,rZ,17);s.text(h+104,m+60,l3,17)end}e[3]={'bar',d(-6792),n.sh,n.sh..'%'}e[4]={'s',d(-6793)}
local bp=14-(g5()-n.d)if bp>0 then e[5]={'s',d(-6794)..bp};return e end
for j,h in ipairs(al:get(11))do
local l=h[2]e[#e+1]={'b',G(h[1])..'\n'..(l.pay and au(l.pay*jm//100)or d(-6795))..' · '..(l.try and bc(eX(l.try,o))or d(-6796))..d(-6797),cW(k6,L,j),nil,
(j==2 and n.m=='war'or j==5 and n.m)and d(-6798)or nil}end
e[#e+1]={'s',d(-6799)}local t={'g'}for j=1,4 do t[j+1]={au(jm*(j*15+5)//10),cW(j8,L,jm*(j*15+5)//10)}end
e[#e+1]=t
return e
end
zOo[31]=function()local l=q()local e={{'h',d(-6748)}}
if not l.sk[1]then e[2]={'t',d(-6819)}end
for B,p in ipairs(l.sk)do
e[#e+1]={'t',G(al:get(59)[p.x][1])..' · '..p.pc..'%'}e[#e+1]={'s',(p.fr and _.name(p.fr)..' · 'or'')..d(-6820)..au(p.p)..d(-6821)..au(p.v)..d(-6822)..au(p.dv)}e[#e+1]={'b',d(-6823),h3(d(-6824),d(-6825),d(-830),Ix,l.sk,p.id),au(p.v*85//100)}
end
return e
end
end
do
local aF,dG,zZz=Sim.coldEnv[3345]()
zOo[20]=function(b8,u,f3)if tostring(u)==zZz.zY1 then zZz.lp0=zZz.lp0+1;if zZz.lp0==10 or zZz.lp0==100 then aF('  the same again x'..zZz.lp0)end;return end
zZz.zY1,zZz.lp0=tostring(u),0
aF('ERROR '..b8..': '..tostring(u))if f3 then for c in tostring(f3):gmatch('[^\n]+')do if c:find('%.lua:%d')then aF('  '..c:gsub('^%s+',''):sub(1,120))end end end
dG.keep()end
end
do
local FU,R,lD,lI,w7,wW=Sim.coldEnv[3355]()
zOo[25]=function(bP,g,fn)
local w=0
fn=fn or g.open and 35 or wW[g.id]or 100
for x=1,#bP do
for o in bP[x]:gmatch('.')do w=w+lD*(x==1 and w7 or 100)//100*fn//100+FU(o,g)end
end
return w
end
zOo[26]=function(cw)local w=0;for o in(cw or''):gmatch('.')do w=w+(lI[o]and lI[o][3]or 0)*R end;return w end
end
do
local BF,E,Eq,X,a,ac,bj,bk,c5,cg,d,k2,m3,nB,wA,y,zZz=Sim.coldEnv[3368]()
zOo[29]=function(c,L)local n=ac(c)if n[L]==nil then
local b=bj(a.st.seed,c.id,L=='m'and 1 or L=='w'and 2 or 3,8801)n[L]=L=='m'and 12+b%50 or L=='w'and 25+b%40 or 30+b%30
end
return n[L]end
zOo[63]=function(e,c)wA(c.id)local n=zZz.kO0[c.id]local cn=n and n.lw
if not cn then e[#e+1]={'s',d(-8136)};return end
e[#e+1]={'h',d(-8137)}
local od,F=0,0
for B,jO in ipairs{'+','-'}do
for L,w in pairs(cn)do
if L:sub(1,1)==jO and not L:find('_c',1,true)and w>0 then
local r=Eq:get(L:sub(2))e[#e+1]={'r',(jO=='+'and'+ 'or'- ')..(r and a.T(r)or L:sub(2)),a.money(w*100)}if jO=='+'then od=od+w else F=F+w end
end
end
end
e[#e+1]={'r',d(-5834),(od>=F and'+'or'-')..a.money((od>=F and od-F or F-od)*100)}end
zOo[64]=function(e,c)
local n=a.st.tl and a.st.tl[c.id]if n and n.gone then
e[#e+1]={'note',a.F(d(-8148),n.gone)..(n.razed and d(-8149)or'')}
if n.who then
local b2={}for j in n.who:gmatch('%d+')do b2[#b2+1]=a.T(c5:get('folk')[tonumber(j)][1])end
e[#e+1]={'s',d(-8150)..table.concat(b2,d(-8151))..'.'}e[#e+1]=m3(X.by.ruin_folk)end
e[#e+1]={'s',d(-8152)}
end
if n and n.sick then e[#e+1]={'note',a.F(d(-8153),a.lower(a.T(c5:get('sick')[n.sk][1])))}end
e[#e+1]={'r',d(-8154),bk.tax(c)..'%'}
local b0=bk.capital(c)if b0 and bk.ntax then e[#e+1]={'r',d(-8155),bk.ntax(c)..'%'}end
if y.scan(c).prod>0 then
local df,eS,b6,i6=bk.market(c)e[#e+1]={'s',not eS and(df<50 and d(-8156)or d(-8157))
or a.F(i6 and d(-8158)or df>=75 and d(-8159)
or d(-8160),y.name(eS),b6)}if a.month()==3 or a.month()==4 then if eS and not i6 and not(a.State and a.State.has(c,'mud'))then e[#e+1]={'s',d(-8161)}end end
end
local f=y.pull(c)e[#e+1]={'s',f>=110 and d(-8162)or f<=80 and d(-8163)or d(-8164)}
if bk.lean(c)>=1 then e[#e+1]={'s',bk.lean(c)==2 and d(-8165)or d(-8166)}end
for B,z in ipairs{'mine','sawmill','fishery'}do
if y.count(c,z)>0 or a.st.tl and a.st.tl[c.id]and a.st.tl[c.id][nB[z]]and bk.dry(c,z)then
local v=c5:get('res')[nB[z]]e[#e+1]={'r',a.T(v[2]),bk.left(c,z)}end
end
local ou=BF(c)if ou~=100 then e[#e+1]={'s',ou>100 and d(-8167)or d(-8168)}end
end
zOo[65]=function()local e=k2()cg(e,E.town())bk.ledger(e,E.town())return e
end
end
do
local E,G,S,X,a,ah,bc,c4,cF,cq,d,dw,e5,ed,fB,ob,s,ta,uZ,xT,y=Sim.coldEnv[3362]()
zOo[32]=function()local b,aN,O,aP=S(),e5:get('risk'),0,{}
local function r(j,ab)if j>0 then O=O+j;aP[#aP+1]={j,ab}end end
r(xT(),aN.age)for B,g in ipairs(ta)do
local u=b.ail and b.ail[g]if u and(u.v or u.s>=2)and not ob(u)then
local v=e5:get(g)r(u.s==3 and math.min(900,v.d*40)or u.s==2 and v.d*9 or v.d*5//2,v.n)
end
end
if b.job then local B,g=ed(b);r(g and g.risk and b.job.tier<=2 and g.risk*4 or 0,aN.work)end
r(b.health<40 and(40-b.health)*8 or 0,aN.weak)r(b.ill and b.ill.sev==2 and 240 or 0,aN.ill)r(b.food<20 and 150 or 0,aN.hunger)r(b.home and 0 or 40,aN.street)r(6,aN.chance)table.sort(aP,function(h,m)return h[1]>m[1]end)
local l=''for k=1,math.min(4,#aP)do l=l..(k>1 and', 'or'')..a.lower(G(aP[k][2]))end
O=a.risk(O)return G(aN[O<10 and 1 or O<50 and 2 or O<150 and 3 or 4]),l
end
zOo[33]=function()local b,I=S(),a.Money
return b.bank+(I and I.medical and math.max(0,I.billMax()-I.bill())or 0)end
zOo[34]=function()local b=S()local eq,aP=fB()local e={{'h',d(-457)},uZ('body'),{'s',ah(d(-4771),E.age(),E.top())},{'bar',d(-457),b.health},
{'t',d(-4772)..eq..'.'},{'s',d(-4773)..aP..'.'},{'gap',6}}local j=#e
local function ad(h)e[#e+1]=h end
if b.ill then ad(dw((b.ill.sev==2 and d(-4758)or d(-4759))..d(-4774),'clinic'))end
local p=b.inj
if p then
ad({'t',G(e5:get(p.k).n)..ah(d(-4775),p.w)..(p.c and d(-4776)or'')})if not p.c then ad(cq('cast'))end
end
local DW=e5:get('stage')for B,g in ipairs(ta)do
local u=b.ail and b.ail[g]
if u and(u.v or u.s>=2)then
local v=e5:get(g)local ab=G(v.n)ad({'t',ab..' · '..G(DW[u.s])})if ob(u)then ad({'s',ah(d(-4777),u.h-a.st.day)})else
ad({'s',G(v.s)})local am=X.can(X.by.cure,nil,g)ad({'b',d(-4778),function()
local hg,pN,hh=bc(g,u.s)local ji=e5:get('odds')local function r(w)return G(ji[w>=80 and 1 or w>=50 and 2 or w>=20 and 3 or w>0 and 4 or 5])end
s.go('ask',{ab,a.cap(G(v.c))..', '..a.money(c4(g,u.s))..d(-4779)..r(hg)..d(-4780)..r(math.min(100-hg,pN))
..(hh>0 and d(-4781)..(hh>=5 and d(-4782)or d(-4586))or'')..'.'..(b.cash<c4(g,u.s)and d(-4783)or''),d(-4784),
function()X.run(X.by.cure,nil,g);if b.dead then a.forget();s.home('dead')end end})end,a.money(c4(g,u.s)),am})end
end
end
if#e==j then ad({'t',d(-4785)})end
ad({'gap',6})local dk=a.BodyParts
ad({'t',d(-4786)})for B,J in ipairs(dk.lines(b))do ad({'r',J[1],J[2]})end
local cF=dk.closed(b)if cF~=''then ad({'s',d(-4787)..cF..'.'})end
if b.exam then ad({'s',ah(d(-4788),a.st.day-b.exam)})end
ad(cq('exam'))return e
end
zOo[40]=function()if a.st.min>240 then return d(-4694)end end
zOo[41]=function(g)local b,c=S(),E.town()g=g or(b.health<=50 and 1 or b.food<=30 and 3 or b.energy<=30 and 2 or 4)local U=e5:get('care')local w=({b.health,b.energy,b.food,b.mood})[g]local t=s.tabs({G(U[1][1]),G(U[2][1]),G(U[3][1]),G(U[4][1])},g,function(k)s.stack[#s.stack][2]=k end)
local e={{'h',d(-457)},uZ('care'),t,{'bar',g==4 and d(-4789)or G(U[g][1]),w},{'s',G(U[g][2])},{'t',d(-4790)}}local function ad(z)local i=X.by[z];if i and(not i.tag or y.has(c,i.tag))then e[#e+1]=cq(z)end end
local dv=({'medicine stroll bedday','nap coffee bedday','snack meal dine guest buy_food','walk drink wash dine stroll bedday'})[g]for z in dv:gmatch('%S+')do ad(z)end
if g==2 then e[#e+1]=dw(d(-4791),'home')end
if g==4 then e[#e+1]=dw(d(-4792),'people')end
return e
end
zOo[54]=function(b,c,k,g)local u=b.ail and b.ail[g]if not u then return d(-4685)end
if ob(u)then return d(-4686)end
local am=cF(e5:get(g).op and'heal2'or'heal1')if am then return am end
if b.cash<c4(g,u.s)then return ah(d(-256),a.money(c4(g,u.s)))end
end
zOo[55]=function(b)
for B,f in ipairs(b.pp)do if f.town==b.town and(f.rel or 0)>=30 then return end end
return d(-4698)end
end
do
local S,d,uA=Sim.coldEnv[3367]()
zOo[35]=function()return{{'h',d(-8037)},
{'t',d(-8038)},{'b',d(-8039),uA,nil,not S().jail and''or nil}}
end
end
do
local G,X,a,aX,ah,au,b2,d,s=Sim.coldEnv[3389]()
zOo[36]=function()local q,bP,es=a.st,{},0
for B,n in pairs(q.hero.accounts or{})do
if n[1]>q.day-28 and n[1]<=q.day then
for k=1,#b2 do
local w=n[k+1]or 0
bP[k],es=(bP[k]or 0)+w,es+w
end
end
end
return es,bP
end
zOo[37]=function(ej)
ej=ej or 1
local b,q,aI=a.st.hero,a.st,aX.town()local C,ae=b.job,b.home
local g1,cA,l6,fU,eF=0,0,0,0,0
if ae then
local c=q.towns[ae.town]local g=G.at(c,ae.plot)if g then
if ae.rent then g1=G.rentAt(c,ae.plot)end
if ae.flat then g1=g1+X.flatFee(c,ae.plot,ae.flat)end
if c==aI then cA=a.winter()and 70 or 40 end
cA=cA+a.Life.fuel(b)end
end
local wb=a.Plan.market(aI)local hw,mM=b.stock,b.food
local aB,cQ=0,C and C.due or 0
local jG=C and{town=C.town,plot=C.plot,tier=C.tier,plus=C.plus,wn=C.wn or 0}for v=0,ej*7-1 do
if C and v>0 and(q.day+v)%7==0 then jG.wn=0 end
if C and C.town==aI.id and not b.ill and(q.day+v)%7<6 and(v>0 or not X.can(X.by.shift))then
cQ=cQ+a.Work.shiftPay(b,jG)jG.wn=jG.wn+1
eF=eF+1
mM=math.max(0,mM-10)end
if C and(q.day+v)%7==5 then
aB=aB+ah.net(q.towns[C.town],cQ)fU,cQ=fU+cQ,0
end
if hw<3 and wb then l6=l6+X.costOf(X.by.buy_food,aI,wb);hw=hw+14 end
for B=1,2 do if mM<=75 and hw>0 then mM=math.min(100,mM+35);hw=hw-1 end end
mM=math.max(0,mM-40)
end
if not C and b.mayor and q.civ and q.civ.of then
local o=q.towns[q.civ.of.c]fU=math.min(ej*a.Civic.salary(o),math.max(0,o.gov))aB=fU
end
local Aa=ej*a.Living.quote()g1,cA=g1*ej,cA*ej
return{living=Aa,pay=aB,shifts=eF,rent=g1+cA,food=l6,net=aB-g1-cA-l6-Aa,
short=not wb and hw<3,tax=fU-aB}end
zOo[38]=function()local q,b=a.st,a.st.hero
local j=math.min(28,q.day-(b.booksFrom or q.day)+1)local es,bP=ah.total()local e={{'h',d(-13065)},{'r',d(-13066),au(b.cash)},
{'r',d(-13067),au(b.bank)},{'r',d(-13068),au((b.debt or 0)+a.Money.owed())},{'t',a.F(d(-13069),j,ah.signed(es))}}local gW=ah.forecast(4)local h1=a.Money.service(4)e[#e+1]={'r',d(-13070),ah.signed(gW.net-h1)}
e[#e+1]={'b',d(-13071),s.link('bank'),au(h1)}e[#e+1]={'s',d(-13072)}
e[#e+1]={'b',d(-5822),s.link('living'),au(a.Living.quote())}for k,ab in ipairs(b2)do
if bP[k]and bP[k]~=0 then e[#e+1]={'r',a.T(ab),ah.signed(bP[k])}end
end
e[#e+1]={'s',d(-13073)}local f=a.Plan.get()if f.target>0 then
local bp=math.max(0,f.target-b.cash-b.bank)e[#e+1]={'r',d(-13074),au(bp)}if bp>0 and es>0 and j>=7 then
local cj=math.ceil(bp/es*j)e[#e+1]={'s',a.F(d(-13075),cj)}end
end
e[#e+1]={'g',{d(-13076),a.Plan.target},{d(-5779),s.link('week_plan')}}
e[#e+1]={'g',{d(-39),s.link('bank')},{d(-13077),s.link('estates')}}return e
end
end
do
local a,c4,rW,uv=Sim.coldEnv[3392]()
zOo[39]=function()local b,O=a.st.hero,0
if b.living and not(b.jail or b.army or a.st.way)then
for k in ipairs(rW)do if uv(b,k)then O=O+c4(k,b.living[k]or 0)end end
end
return O
end
end
do
local G,U,a,d,fp,lW,s,t0=Sim.coldEnv[3386]()
zOo[42]=function(C)if not C then return end
local c=a.st.towns[C.town]local g=c and G.at(c,C.plot)if g then return t0[g.id]or 12 end
end
zOo[43]=function()local b=a.st.hero
local e={{'h',d(-5772)}}local x=fp(b.job)if not x then return e end
local n=b.trades and b.trades[x]e[#e+1]={'r',d(-12849),tostring(n and n.days or 0)}
e[#e+1]={'t',d(-12850)}
for k,u in ipairs(lW:get(x))do
e[#e+1]=s.action('specialize',nil,k,a.T(u[1]),a.T(U.SK[U.SKBY[u[2]]][2]))end
return e
end
end
do
local D2,E,E0,Gp,IE,K,M,N,a,aF,cc,d,da,g9,gH,hW,la,qi,s,vt,zZz=Sim.coldEnv[3361]()
zOo[44]=function(c)local e,t=a.st.day//14,da()if not(zZz.hq1 and zZz.hq1.t==c.id and zZz.hq1.b==e and zZz.hq1.seed==a.st.seed)then
local ah,m,ax,bx=la(c),a.year(),{},{}zZz.hq1={t=c.id,b=e,seed=a.st.seed}for A=1,g9.n do
local o=g9:get(A)if m>=o.from and m<=o.to+22 and(o.k~='boat'or ah.sea or K.around(c,'w')>0)then ax[#ax+1]=A end
end
for g=1,ah.mart and#ax>0 and 3+ah.cls or 0 do
local A=ax[a.hash(c.id*71+g,e+91)%#ax+1]if not bx[A]then
bx[A]=true
local o=g9:get(A)local oo=m<=o.to and a.hash(c.id*73+g,e+92)%3==0 and(o.k~='car'or ah.cls>=2)local bl=oo and 10 or 2+a.hash(c.id*79+g,e+93)%8
local cc=oo and 10 or M(9,bl+a.hash(c.id*83+g,e+94)%3)zZz.hq1[#zZz.hq1+1]={m=A,new=oo,cond=bl,said=cc,who=a.hash(c.id+g*7,e+96)%8+1,price=N(160,o.cost*(oo and 1000 or 160+65*cc)//1000*(m>o.to and 80 or 100)//100*(89+a.hash(c.id*89+g,e+95)%27)//100)}
end
end
end
local F={}for B,D in ipairs(zZz.hq1)do if t.cs[c.id*100+D.m]~=2 then F[#F+1]=D end end
return F
end
zOo[45]=function(m,l,j,hk)local h=464-s.width(l,j);if hk then s.bold(h,m,l,j)else s.text(h,m,l,j)end end
zOo[46]=function(rN,o,h,m)local r,k=o.w,o.i
for g=1,#r,2 do
local bo,n=h+r[g],r[g+1]local p=n*7//10
rN:polyline({bo-n,m,bo-p,m-p,bo,m-n,bo+p,m-p,bo+n,m,bo+p,m+p,bo,m+n,bo-p,m+p,bo-n,m})
s.fill(bo-1,m-1,3,3)end
for B,l in ipairs(D2:get(o.s))do
local f={}for g=1,#l,2 do f[g],f[g+1]=h+l[g],m+l[g+1]end
rN:polyline(f)end
for g=1,#k,4 do s.fill(h+k[g],m+k[g+1],k[g+2],k[g+3])end
end
zOo[47]=function()local c,b=E.town(),a.st.hero
local t,P=da(),vt(c)
local e={{'h',d(-4348)},{'s',d(-4349)}}if#P==0 then e[#e+1]={'t',d(-4350)}end
for B,D in ipairs(P)do
e[#e+1]={'img',138,function(rN,B,m)local o=g9:get(D.m)local L=c.id*100+D.m
local jB=D.new or IE()or t.cs[L]==1
hW(m,132)Gp(rN,o,20,m+56)s.bold(108,m+8,a.T(o[1]),20)qi(m+8,a.money(D.price),20,true)s.text(108,m+34,D.new and d(-4351)or jB and d(-4352)..D.cond..'/10'or d(-4353)..D.said..'/10',17)
gH(108,m+56,a.T(o[2])..(D.new and''or' · '..aF(D.who)),356)s.text(18,m+80,d(-4354)..o.kg..d(-4336),16)s.text(18,m+102,s.pick(jB and 320 or 212,16,d(-4355).. 60//o.per..d(-4356),d(-4355).. 60//o.per..d(-4357)),16)
if not jB then
s.btn(236,m+80,112,46,d(-4358)..a.money(120),function()if b.cash<120 then return cc(a.F(d(-4297),a.money(120)))end
a.pay('hero',{c.id,'biz'},120,'repair')t.cs[L]=1
cc(D.cond<D.said and a.F(d(-4359),D.cond)or d(-4360))
end)end
s.btn(352,m+80,112,46,d(-4361),function()s.ask(table.unpack({d(-4362)..a.T(o[1]),a.F(d(-4363),a.money(D.price),jB and D.cond or D.said,jB and''or d(-4364),a.money(b.cash)),
d(-4361),function()local am=E0(c,D);if t.cs[L]==2 then s.go('garage')end;return am end}))end,true)end}end
return e
end
end
do
local a,aV,ah,d=Sim.coldEnv[3336]()
zOo[48]=function(bY)
if not bY then return end
local b=a.st.hero
if bY.body and a.BodyParts then local am=a.BodyParts.able(b,bY.body);if am then return am end end
if bY.edu and(b.edu or 0)<bY.edu then return ah(d(-152),a.T(a.K.edu[bY.edu+1]))end
if bY.regard and aV.regard()<bY.regard then return bY.why and a.T(bY.why)or d(-243)end
if bY.rule and not aV.match(bY.rule)then return bY.why and a.T(bY.why)or d(-244)end
end
end
do
local G,I,a,d=Sim.coldEnv[3387]()
zOo[56]=function()local b=a.st.hero
local e={{'h',d(-12754)}}local i=b.arc
if i then
e[#e+1]={'r',a.T(I.list:get(i.id)[5]),i.stage..'/3'}
e[#e+1]={'t',a.F(d(-13013),G.name(a.st.towns[i.town]),math.max(0,i.due-a.st.day))}else e[#e+1]={'s',d(-13014)}end
for k=1,I.list.n do
local sk=b.chapters and b.chapters[k]if sk then
local u=I.list:get(k)e[#e+1]={'r',a.T(u[5]),tostring(a.st.y0+sk.day//336)}e[#e+1]={'s',sk.result==4 and d(-13015)or a.T(u[11+sk.result])}end
end
return e
end
end
do
local BC,E,M,N,U,Y,_,a,aK,aL,d,e7,jM,k2,nG,rx,s,y,yp=Sim.coldEnv[3366]()
zOo[58]=function(c)local q=a.st
local b=q.hero
if b and b.mayor==c.id then return E.name(b)end
local n=q.civ and q.civ.t[c.id]n=a.hash(q.seed,c.id+(n and n.e or 0)*977,77)local f={f=false,n=n%12+1,s=n//12%16+1,age=52}return _.name(f),f
end
zOo[59]=function(e,c)local v=jM(c)e[#e+1]={'bar',d(-7254),v.care*10,v.care}e[#e+1]={'bar',d(-7197),v.clean*10,v.clean}e[#e+1]={'bar',d(-7255),v.safe*10,v.safe}e[#e+1]={'bar',d(-848),v.road*10,v.road}
end
zOo[60]=function(e,c)local o,cC=y.scan(c),jM(c)local bM=o.res
local function n(g,j)return a.hash(a.st.seed,c.id,g,3021)%j end
local r5=Y(c.folk//N(bM,1)//15-cC.un*3,0,100)local vJ=bM*Y(52-r5*9//20+cC.un*4,4,82)//100
local Bt=M(bM-vJ,bM*(15+r5*3//2)//1000)
local dQ,aH=bM*(140+n(1,82)+r5*2//5)//1000,bM*(105+n(2,85))//1000
e[#e+1]={'r',d(-7256),dQ..' / '..aH}e[#e+1]={'r',d(-7257),a.F(d(-7258),vJ,bM-vJ-Bt,Bt)}
e[#e+1]={'r',d(-7259),a.F(d(-7260),(bM-dQ-aH)*(8+r5//10+cC.care*2//5)//1000,bM*(4+(10-cC.care)*4//5+(10-cC.clean)*2//5)//1000)}local cd=a.st.civ and a.st.civ.pop and a.st.civ.pop[c.id]
if cd and cd~=bM then e[#e+1]={'r',d(-7261),(bM>cd and d(-7262)or d(-7263))..(bM>cd and bM-cd or cd-bM)}end
end
zOo[61]=function(c)local p=a.st.civ and a.st.civ.hits[c.id]if not p then return end
local v=aL:get(p.k)return a.T(v[1])..', '..p.y,aK(v[2],{c=c.id})..a.F(d(-7375),p.n)
end
zOo[62]=function()local e=k2()local c=E.town()local o=a.st.civ
local ad={{'r',d(-7420),(U.mayor(c))}}local u=e7:get('econ')[rx(c)]ad[#ad+1]={'r',d(-7421),a.T(u[1])}ad[#ad+1]={'s',a.T(u[2])}
BC(ad,c)if c.projects then
if(c.projects.untilDay or 0)>a.st.day then ad[#ad+1]={'s',d(-7422)}end
for z,lu in pairs(nG)do
if c.projects[z]then ad[#ad+1]={'r',d(-7423),a.T(lu[1])}end
end
end
yp(ad,c)local n=o and o.t[c.id]if n and n.mon then ad[#ad+1]={'r',d(-7424),a.T(e7:get('mon')[n.mon])}end
local i,h=U.ruin(c)if i then ad[#ad+1]={'note',i..'. '..h}end
ad[#ad+1]={'g',{d(-5759),s.link('hall')},{d(-7425),s.link('wards')},{d(-7250),s.link('great')}}
for g,w in ipairs(ad)do table.insert(e,6+g,w)end
return e
end
end
do
local E,a,b2,bn,c5,d,e7,k2=Sim.coldEnv[3370]()
zOo[66]=function(c)
local F={}for B,u in ipairs(e7)do if bn(c,u[1])then F[#F+1]=a.lower(a.T(c5:get(u[1])[1]))end end
return F
end
zOo[67]=function()local e=k2()local c=E.town()local j=b2(c)if j[1]then e[#e+1]={'s',d(-8661)..table.concat(j,', ')..'.'}end
return e
end
end
do
local G,a,c5,d,k2,mt=Sim.coldEnv[3379]()
zOo[68]=function()local e=k2()local c=a.Hero.town()local bQ={}if c.big then for B,u in ipairs(mt)do if c.big[u[1]]then bQ[#bQ+1]=a.lower(G(c5:get('t_'..u[1])[1]))end end end
if bQ[1]then e[#e+1]={'s',d(-12610)..table.concat(bQ,', ')..'.'}end
return e
end
end
Sim.ov=zOo error('',0)
