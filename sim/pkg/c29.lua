local zOo={}
do
local Aa,B1,CG,Cl,D8,DU,E,EI,F_,G,I,I2,IE,K,M,N,R,X,Z,a,aK,aO,bn,bp,cG,cc,d,d6,dE,dI,dg,dn,hA,hD,hT,hY,hp,ir,kG,lB,mo,nP,pU,pY,q7,re,s,sT,si,uI,ws,wz,y,zf,zZz=Sim.coldEnv[7467]()
zOo[1]=function(r)local o=K.raw(hT(r)[5][r.i+r.d])local j=Z(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)
return j,j>=65 and d(-8799)or j>=42 and d(-8800)
or d(-8801)end
zOo[2]=function(r,g)local q,b=a.st,a.st.hero
local n=hT(r)local cZ=n[5][r.i+r.d]local bq,bm=K.nat(cZ),r.d==1 and n[2]or n[1]
if g==3 then return CG(r)end
r.ev=nil
if g==1 then
q.min=M(a.DAY-1,q.min+15)if lB(bq)then return kG(bq,bm)end
r.pass=cZ
return a.note(a.F(d(-8802),K.natName(bq)))
end
q.min=M(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=B1(r)then
r.pass=cZ
return a.note(d(-8803))
end
if lB(bq)then return kG(bq,bm)end
local ee=M(b.cash,5*R)if ee>0 then a.pay('hero',{bm,'gov'},ee,'fine')end
r.pass=cZ
a.note(a.F(d(-8804),a.money(ee)))
end
zOo[3]=function(g)local r,b=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return re(r,g)end
local D=mo:get(r.ev)[g+1]local h=D[2]if(h.c or 0)<0 and b.cash<-h.c*R then return aK(d(-8805))end
if(h.r or 0)<0 and b.stock<1 then return aK(d(-8806))end
local d_=not D[4]or a.rnd(100)<=Z(D[4][2]+E.q(D[4][1])*8,8,95)if not d_ then h=D[5]end
r.ev=nil
a.note(G(d_ and D[3]or D[6])..dn(r,h)..Cl(h))
end
zOo[4]=function()local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
if q.min>=900 then return aK(d(-8807))end
if b.energy>=96 and b.food>60 then return aK(d(-8808))end
local tT=b.food<70 and b.stock>0
if tT then b.stock=b.stock-1 end
q.min=q.min+60
E.fx({energy=9,food=tT and 40 or 0,mood=1})a.note(tT and d(-8809)or d(-8810))
end
zOo[5]=function()local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
local w=r.m=='ride'and ir()local l
if pU(r)and X.run(X.by.sleep_inn)then l=d(-8811)elseif w and w.kind=='car'then E.night('friend');l=d(-8812)
elseif b.things and b.things[7]then E.night('friend');l=d(-8813)else E.night('street');l=d(-8814)end
if b.dead then a.forget();s.home('dead');return end
r.q=M(r.q+2,6)if b.ill and b.ill.sev>=2 then l=d(-8815)end
a.save()a.note(l)end
zOo[6]=function()
local b,w,c=a.st.hero,ir(),E.town()if not w then return end
local r=a.st.way
local aI=not r or pU(r)local Cm=w.tank or 20
if w.kind=='car'and(w.fuel or 0)<Cm then
if not aI then return aK(d(-8816))end
if b.cash<5*R then return aK(cG(d(-8817)))end
a.pay('hero',{c.id,'biz'},5*R,'fuel');w.fuel=Cm
elseif w.cond>=9 then return aK(d(-8818))elseif b.things and(b.things[9]or 0)>0 then b.things[9]=b.things[9]>1 and b.things[9]-1 or nil;w.cond=M(10,w.cond+4)
elseif not aI then return aK(d(-8819))else
local j=a.Things and a.Things.fixCost and a.Things.fixCost()or 14*R
if b.cash<j then return aK(d(-8820)..a.money(j))end
a.pay('hero',{c.id,'biz'},j,'repair');w.cond=M(10,w.cond+4)end
a.note(d(-8821))end
zOo[7]=function()local r=a.st.way
if not r then return end
for B=1,40 do
if not aO.go(r.sp)or a.st.way~=r or r.ev or a.said or pU(r)or hD(r,r.i+r.d)~=hD(r)then break end
end
end
zOo[8]=function(o,aq)local F,V={},aq
while V~=o.from do local n=o.prev[V];table.insert(F,1,n);V=n[1]==V and n[2]or n[1]end
return F
end
zOo[9]=function(c,Q)local dN=Q and a.K.by[Q]for k=1,#c.plots do
local f=c.plots[k]if dN and y.kindOf(f)==dN and y.isOpen(c,k)then
local D=y.ownerOf(f)
return D==2 and'hero'or{c.id,D==1 and'gov'or'biz'}end
end
return{c.id,'gov'}end
zOo[10]=function(aq,aG,hz,z,oB,gC)local q,b=a.st,a.st.hero
local aR,p_=b.town,q.min
local bq,c1,j=K.natOf(E.town()),nil,1
if gC then
for B,n in ipairs(gC)do
local cb=n[1]==b.town and n[2]or n[1]local m0=K.natOf(q.towns[cb])q7(cb,z)j=j+#n[5]-1
if m0~=bq and lB(m0)then c1=m0;break end
bq=m0
end
else
b.town=aq;b.seen[aq]=true
j=K.dist(q.towns[aR].cells[1],q.towns[aq].cells[1])+1
if K.natOf(q.towns[aq])~=bq and lB(K.natOf(q.towns[aq]))then c1=K.natOf(q.towns[aq])end
end
b.energy=N(0,b.energy-hz)E.fx({food=-(aG//40)})if p_+aG>a.DAY then
E.night('inn')if b.dead then a.forget();s.home('dead');return end
q.min=Z(p_+aG-a.DAY,0,a.DAY-60)else q.min=p_+aG end
if c1 then return kG(c1,b.town)end
pY()
if j>=3 then zZz.gb0={st=q,m=oB,legs=gC,from=aR,to=b.town,n=j,at=1,step=(j+13)//14,t0=p_,t1=p_+aG,nat=K.natOf(q.towns[aR])}end
a.save()s.home('place')if b.prom then a.Secret.arrival()end
a.note(a.F(d(-674),y.name(E.town()),a.span(aG)))
end
zOo[11]=function(aq,aG,hz,oB)if bn()or not dg().km[aq]or aq==a.st.hero.town then return false end
ws(aq,aG,hz or 0,oB or'bus',oB or'bus',Aa(dg(),aq))return true
end
zOo[12]=function(g,aq)local q,b=a.st,a.st.hero
if bn()then return end
if E.held(b)then return aK(E.held(b))end
local dD,aG,h0=sT(g,aq)if not dD or h0<=0 then return aK(d(-8830))end
local gZ=q.min+aG>a.DAY
if gZ and(g==4 or aG>a.DAY)then return aK(d(-672))end
if gZ then dD=dD+4*R end
if b.cash<dD then return aK(d(-8831))end
local hz=E.tire(Z(aG//60,2,16))if b.energy<hz then return aK(d(-673))end
if g==4 and a.rnd(100)<=10 then
q.min=M(a.DAY-1,q.min+60)return aK(d(-8832))end
local bz=IE(E.town(),nP[g][2])if bz~='hero'then a.pay('hero',bz,dD,'fare')end
ws(aq,aG,hz,nP[g][1],nP[g][4],g<=2 and Aa(dg(g==2),aq)or nil)end
zOo[13]=function(aq)local q,b=a.st,a.st.hero
if bn()then return end
if E.held(b)then return aK(E.held(b))end
local W,B,bH=hp(aq)if not W then return end
local aG=bH[3]*(a.year()<1925 and 6 or 2)+10
if q.min+aG>a.DAY then return aK(d(-672))end
ws(bH[1]==b.town and bH[2]or bH[1],aG,E.tire(N(1,bH[3]//10)),'cart','lorry',{bH})
end
zOo[14]=function(x,g)local q=a.st
if x.legs then
local V,j=x.from,g-1
for B,n in ipairs(x.legs)do
local f=n[5]local zs=n[1]==V
if j<=#f-1 then return zs and f[1+j]or f[#f-j]end
j=j-(#f-1);V=zs and n[2]or n[1]end
return q.towns[x.to].cells[1]end
local a0,aA=K.xy(q.towns[x.from].cells[1])
local dq,dr=K.xy(q.towns[x.to].cells[1])local v=x.n-1
return K.idx((a0*(v-g+1)+dq*(g-1)+v//2)//v,(aA*(v-g+1)+dr*(g-1)+v//2)//v)end
zOo[15]=function()zZz.gb0=nil
pY()s.home('place')a.Story.tick();a.Scene.tick()end
zOo[16]=function()local x=zZz.gb0
if not x then return end
x.at=x.at+x.step
if x.at>=x.n then dE()end
end
zOo[17]=function(x)if x.shot then return x.shot end
local P,iD={},{}local a2,a9,a0,aA=999,999,0,0
for g=1,x.n do
P[g]=zf(x,g)local i,e=K.xy(P[g])a2,a9,a0,aA=M(a2,i),M(a9,e),N(a0,i),N(aA,e)end
local cu,bv=K.idx((a2+a0)//2,(a9+aA)//2),false
for B,o in ipairs(P)do
local h,m=I.spot(o,false,cu)
if h<40 or h>440 or m<112 or m>526 then bv=true;break end
end
for g,o in ipairs(P)do iD[g*2-1],iD[g*2]=I.spot(o,bv,cu)end
x.xy,x.shot=iD,{big=bv,center=cu,sel=a.st.towns[x.to].cells[1],from=P[1]}return x.shot
end
zOo[18]=function(x,aZ,...)I.shot=I2(x)
local W,a3=pcall(aZ,...)I.shot=nil
if not W then error(a3,0)end
end
zOo[19]=function()local x=bn()and zZz.gb0
if not x then
local r=a.st and a.st.way
if not r or not I.layered()then return end
I.big,I.center,I.pin=false,dI(r),dI(r)local bN,fZ=I.next()if bN then return bN,d(-942),fZ end
return
end
if not I.able()then return end
local bN,fZ
uI(x,function()bN,fZ=I.next()end)if bN then return function()uI(x,bN)end,d(-942),fZ end
end
zOo[20]=function(x)if x.wait or x.hand then return end
if ctx and ctx.defer_full_refresh then pcall(function()ctx:defer_full_refresh(2500)end)end
local W,n,u=pcall(function()return ctx:after(450,function()x.wait=nil
local ai=s.stack[#s.stack]if zZz.gb0~=x or not ai or ai[1]~='way'then return end
aO.tick();s.redraw()end)end)if W and n~=false and not u then x.wait=true else x.hand=true end
end
zOo[21]=function(t,g)
local aL=0
for m=100,410,g==3 and 22 or 40 do
aL=aL+1
for h=14+aL*23%46,466,(g==3 or g==4)and 116 or 58 do
if g==2 then t:line(h,m,h-6,m+13)elseif g==3 then t:line(h,m,M(474,h+70),m)elseif g==4 then t:line(h-4,m,h+4,m);t:line(h,m-4,h,m+4)else t:polyline({h-5,m+3,h,m-4,h+5,m+3,h-5,m+3})end
end
end
end
zOo[22]=function(F,l,gf)for B,J in ipairs(s.wrap(l,16,448))do if#F<gf then F[#F+1]=J end end
end
zOo[23]=function(t,oB,h,m,ai)h,ai=Z(h,34,446),M(ai,N(22,m-84))m=N(m,84+ai)s.paper(h-30,m-ai,60,ai+16);t:rect(h-30,m-ai,60,ai+16);t:rect(h-29,m-ai+1,58,ai+14)I.pic(t,oB,h,m-2)end
zOo[24]=function(t,x)local q=a.st
local V=M(x.at,x.n)
local o=zf(x,V)I.low=556
uI(x,I.draw,t)I.low=nil
local iD,bv=x.xy,x.shot.big
local h,m=iD[V*2-1],iD[V*2]for g=1,V do
local n=bv and 2 or 4
s.paper(iD[g*2-1]-n-1,iD[g*2]-n-1,n*2+3,n*2+3)s.fill(iD[g*2-1]-n,iD[g*2]-n,n*2+1,n*2+1)end
if bv then hY(t,x.m,h,m<140 and m+50 or m-22,22)else hY(t,x.m,h,m,K.owner(o)and 46 or 22)end
s.paper(0,556,480,149);s.fill(0,556,480,3)local a4=(V-1)*100//(x.n-1)local Gu=(x.t0+(x.t1-x.t0)*a4//100)//60%16+6
local l=d(-8847)..string.format('%02d:00',Gu)s.bold(16,563,y.name(q.towns[x.from])..' - '..y.name(q.towns[x.to]),18)
s.text(464-s.width(l,16),565,l,16)t:rect(16,590,448,14)if a4>0 then s.fill(19,593,442*a4//100,8)end
local g=x.m=='plane'and 5 or x.m=='sea'and 8 or 1
l=G(D8[g+a4*(g==1 and 4 or 3)//101])local bq=K.nat(o)if bq>0 and bq~=x.nat then l=a.F(d(-8848),K.natName(bq))end
local F={}cc(F,l,2)for j=1,#F do s.text(16,609+(j-1)*s.step(20,#F,44),F[j],16)end
hA(x)if x.hand then s.btn(8,654,228,44,d(-8849),aO.tick)end
s.btn(x.hand and 244 or 8,654,x.hand and 228 or 464,44,d(-8850),dE)
end
zOo[25]=function(t)if zZz.gb0 then return F_(t,zZz.gb0)end
local q,b,r=a.st,a.st.hero,a.st.way
local o=dI(r)I.big,I.center,I.pin=false,o,o
I.quick,I.low=not I.layered(),428
local W,a3=pcall(I.draw,t)I.quick,I.low=false,nil
if not W then error(a3,0)end
local w=r.m=='ride'and ir()if w then
local h,m=I.spot(o,false,o)m=M(m,408)if w.model then a.Things.sign(t,w.model,h,K.owner(o)and q.towns[K.owner(o)].cells[1]==o and m-2 or m+6)else hY(t,w.kind=='car'and'call'or'lorry',h,m,K.owner(o)and 46 or 22)end
end
if hD(r)>1 then si(t,hD(r))end
s.paper(0,428,480,277);s.fill(0,428,480,3)local k2=w and w.kind=='car'local j=bp(r)local aq,bY=y.name(q.towns[r.to]),j*K.KM..d(-4357)local l=d(-8852)..j..' · '..bY
local eK=(w and wz(w)..': 'or d(-8851))..aq
if s.width(eK,17)+s.width(l,15)>440 then l=j..' · '..bY end
s.bold(16,434,s.pick(440-s.width(l,15),17,eK,aq),17)s.text(464-s.width(l,15),436,l,15)s.text(16,455,w and(k2 and d(-8853)..' '..(w.fuel or 0)..'/'..(w.tank or 20)..' · 'or'')..d(-6754)..' '..w.cond..'/10'
or d(-8854)..b.stock..' · '..(b.things and b.things[7]and d(-8855)or d(-8856)),15)t:line(14,474,466,474)local F={}if r.ev then
local u=r.ev~='b'and mo:get(r.ev)local gG={}if u then
l=G(u[1])
for g=1,2 do gG[g]={cG(G(u[g+1][1])),g}end
else
local bq=K.nat(hT(r)[5][r.i+r.d])local B,gj=B1(r)l=a.F(d(-8857),K.natName(bq))
..(lB(bq)and' '..d(-8858)or'')..(w and''or' '..gj)gG[1]={d(-8859),1}if not w then gG[2]={d(-8860),2}end
gG[#gG+1]={d(-8861),3}end
cc(F,l,#gG==2 and 6 or 4)for g=1,#F do s.text(16,479+(g-1)*s.step(20,#F,218-#gG*48),F[g],16)end
for g,D in ipairs(gG)do s.btn(8,700-(#gG-g+1)*48,464,42,D[1],function()aO.answer(D[2])end)end
return
end
if a.said then cc(F,a.said,4)end
local cZ=hT(r)[5][r.i+r.d]if#F<3 then
cc(F,d(-8862)..EI(r)..'.',4)local i={}local lS=K.raw(cZ)if lS=='m'then i[#i+1]=d(-8863)elseif lS=='h'or lS=='H'then i[#i+1]=d(-8864)end
if lS=='f'or lS=='H'then i[#i+1]=d(-8865)end
if K.river(o,cZ)then i[#i+1]=d(-8866)end
i[#i+1]=d(-8867)if K.nat(cZ)~=K.nat(o)and r.pass~=cZ then i[#i+1]=d(-8868)end
if q.min>=840 then i[#i+1]=d(-8869)end
if K.owner(cZ)then i[#i+1]=y.name(q.towns[K.owner(cZ)])end
cc(F,d(-8870)..table.concat(i,', ')..'.',4)end
local C=r.job
if C then
local A=C[2]-r.road
cc(F,A>=0 and d(-8871)..a.span(A)..d(-8872)or d(-8873)..-A,4)
elseif r.ask then cc(F,d(-8874)..G(DU[r.ask[3]])..'.',4)end
for g=1,#F do s.text(16,477+(g-1)*18,F[g],16)end
local gg=w and{3,1,2}or{1,2}local br=w and 152 or 230
for p,g in ipairs(gg)do
local h=8+(p-1)*(br+4)local aG,u,fG=d6(r,g)
s.round(h,552,br,54);s.foot(h,552,br,54)local ab,eq=g==2 and d(-8875)or g==3 and d(-8876)or w and d(-8877)or d(-8878),fG==0 and d(-8879)or fG<=4 and d(-8880)or fG<=10 and d(-8881)or d(-8882)
if s.big()then
s.mid(h,br,553,s.pick(br-8,17,ab..' · '..a.span(aG),a.span(aG)),17,true)s.mid(h,br,577,s.pick(br-8,15,eq..d(-8883)..u,eq),15)else
s.mid(h,br,554,ab,17,true)s.mid(h,br,573,a.span(aG)..d(-8883)..u,15)
s.mid(h,br,589,eq,15)end
s.hit(h,552,br,54,function()aO.go(g)end)end
local aC={{d(-8884),aO.rest},{d(-8885),aO.night}}if w then aC[3]={k2 and(w.fuel or 0)<(w.tank or 20)and d(-8886)or d(-1779),aO.service}end
aC[#aC+1]={w and d(-8887)or d(-8888),aO.onward}
local el=(468-#aC*4)//#aC
for g,e in ipairs(aC)do s.btn(8+(g-1)*(el+4),614,el,38,e[1],e[2])end
local jr=r.m=='ride'and not(w and w.cond>0 and(not k2 or(w.fuel or 0)>0))local Hh=r.ask and 206 or 416
s.btn(8,658,Hh,40,pU(r)and d(-8889)..y.name(E.town())or jr and d(-8890)or d(-8861),aO.stop)
if r.ask then s.btn(218,658,206,40,d(-8891)..a.money(r.ask[1]),function()r.job,r.ask=r.ask,nil end)end
s.btn(428,658,44,40,'?',s.link('roadrules'))end
end
do
local Au,E,Ec,G,I,K,U,a,aK,aO,aU,ap,ax,bN,bW,ba,bj,cc,d,em,gB,gS,hA,hD,hX,jW,jg,lc,lp,mo,nH,nM,nY,nx,s,tg,xo,y,zZz=Sim.coldEnv[7468]()
zOo[26]=function()local r=a.st and a.st.way;return r and r.m=='wild'and r or nil end
zOo[27]=function()local q=a.st;q.wild=q.wild or{ev={},found={}};return q.wild end
zOo[28]=function(k)local h,m=K.xy(k)local n=bj(a.st.seed,a.st.day,h//4+40,m//4)%10
if n<6 then return 1 end
if a.winter()then return n<8 and 4 or n==8 and 5 or 3 end
return n<9 and 2 or 3
end
zOo[29]=function(i,e)local o=tg[K.raw(e)]local gE,cb=K.nat(i),K.nat(e)if not o or gE~=cb and gE>0 and cb>0 then return end
if K.net().road[K.ekey(i,e)]then return 75 end
return o+(K.river(i,e)and 45 or 0)end
zOo[30]=function(k)for v=1,6 do
local C=K.side(k,v)if C and(K.land(C)=='w'or K.river(k,C))then return true end
end
end
zOo[31]=function(aR,aq)if aR==aq then return{},0 end
if not tg[K.raw(aq)]then return end
local an,gA,bR,ai={[aR]=0},{},{[0]={aR}},0
local g=0
while g<=ai do
local aL=bR[g]if aL then
for B,k in ipairs(aL)do
if an[k]==g then
if k==aq then
local F,C={},aq
while C~=aR do table.insert(F,1,C);C=gA[C]end
return F,g*5
end
for v=1,6 do
local C=K.side(k,v)
local o=C and ap(k,C)if o then
local j=g+o//5
if not an[C]or j<an[C]then
an[C],gA[C]=j,k
bR[j]=bR[j]or{}bR[j][#bR[j]+1]=C
if j>ai then ai=j end
end
end
end
end
end
bR[g]=nil
end
g=g+1
end
end
zOo[32]=function(aR,aq)
if zZz.mZ0.from~=aR or zZz.mZ0.to~=aq or zZz.mZ0.st~=a.st then
local f,j=em(aR,aq)zZz.mZ0={from=aR,to=aq,st=a.st,path=f,mins=j}end
return zZz.mZ0.path,zZz.mZ0.mins
end
zOo[33]=function(k)local o=K.raw(k)
if not tg[o]or K.owner(k)or bj(a.st.seed,k,911)%9>0 then return end
local j,P=nM.n,{}for g=1,j do if nM:get(g)[1]:find(o,1,true)then P[#P+1]=g end end
return P[bj(a.st.seed,k,912)%#P+1]end
zOo[34]=function(k)local e=a.st.wild;return e and e.found[k]and aU.spot(k)or nil end
zOo[35]=function(g)return G(nM:get(g)[2])end
zOo[36]=function(k)local g=aU.found(k);return g and nM:get(g)[5]and g end
zOo[37]=function(L,j)local e=nY()e.tx=e.tx or{}e.tx[L]=(e.tx[L]or a.rnd(j))%j+1
return e.tx[L]end
zOo[38]=function(k)for v=1,6 do
local C=K.side(k,v)for u=0,6 do
local p=C and(u==0 and C or K.side(C,u))if p and p~=k and aU.spot(p)and not nY().found[p]and aU.path(k,p)then return p,v end
end
end
end
zOo[39]=function(z,k)local o,A=K.raw(k),a.month()if z=='fish'then return jg(k)elseif z=='mush'then return(o=='f'or o=='H')and A>=7 and A<=10
elseif z=='berry'then return o~='a'and o~='m'and A>=6 and A<=8
elseif z=='herb'then return(o=='p'or o=='h')and A>=5 and A<=9
elseif z=='track'then return a.winter()and o~='a'elseif z=='swim'then return jg(k)and A>=6 and A<=8
elseif z=='view'then return o=='h'or o=='H'or o=='m'elseif z=='hay'then return o=='a'and A>=6 and A<=9 end
return true
end
zOo[40]=function(r)local F={}if K.owner(r.at)then return F end
for g=1,nx.n do
local u=nx:get(g)if#F<3 and ax(u[1],r.at)then F[#F+1]=g end
end
return F
end
zOo[41]=function(g)local r,q=ba(),a.st
if not r or r.ev then return false end
local b,u=q.hero,nx:get(g)if K.owner(r.at)or not ax(u[1],r.at)then return false end
if r.did[u[1]]==q.day then return aK(d(-9002))end
if q.min+u[3]>a.DAY then return aK(d(-9003))end
if b.energy-u[4]<5 then return aK(d(-8794))end
r.did[u[1]]=q.day
q.min=q.min+u[3]E.fx({energy=-u[4],food=-(u[3]//40)})local n,bc,a5=1,nil,nil
if u[5]then
local o={}for i,e in pairs(u[5])do o[i]=e end
n,bc,a5=U.roll(o,'wild'..u[1])else U.learn('surv',1)end
local iU,sS=n>=0 and u[6]or u[7],n>=0 and u[8]or u[9]
local as={}for i,e in pairs(iU)do as[i]=n==2 and i=='stock'and e*3//2 or e end
local l=G(sS[hA(u[1]..(n>=0 and''or'0'),#sS)])local p,dX
if u[1]=='look'then p,dX=lc(r.at)end
if p then r.to=p;l=a.F(d(-9004),G(Ec[dX]))end
if n==-2 and u[1]=='mush'then
as={health=-8,mood=-4}l=d(-9005)end
local ca=a.Self.words(a.Self.apply(as,{unit=a.px(40),why='road',from='folk'}))
a.note(l..(ca~=''and' '..ca or''))return true
end
zOo[42]=function(u,k,gZ)local C2,o=a.winter(),K.raw(k)local gH=u[1]if(gH:find('n',1,true)~=nil)~=gZ or gH:find('i',1,true)and not C2 or gH:find('s',1,true)and C2 then return false end
local dE=gH:gsub('[nis]','')if dE==''or dE=='*'then return true end
return dE:find(o,1,true)~=nil or dE:find('w',1,true)~=nil and jg(k)end
zOo[43]=function(k,gZ)local e,P=nY(),{}for g=1,mo.n do
local V=e.ev[g]if not(V and a.st.day-V<672)and gB(mo:get(g),k,gZ)then P[#P+1]=g end
end
return#P>0 and P[a.rnd(#P)]or nil
end
zOo[44]=function(r,gZ)local g=aU.pick(r.at,gZ)if not g then return end
r.ev,r.q=g,0
nY().ev[g]=a.st.day
end
zOo[45]=function(g)local r,b=ba(),a.st.hero
if not r or not r.ev then return end
local D=mo:get(r.ev)[g+2]
local h=D[2]if(h.c or 0)<0 and b.cash<-h.c*aO.RATE then return aK(d(-8805))end
if(h.r or 0)<0 and b.stock<1 then return aK(d(-8806))end
local d_=not D[4]or a.rnd(100)<=a.clamp(D[4][2]+E.q(D[4][1])*8,8,95)
if not d_ then h=D[5]end
r.ev=nil
a.note(G(d_ and D[3]or D[6])..aO.apply(r,h)..aO.tally(h))end
zOo[46]=function(k)local an,j
for B,o in ipairs(E.town().cells)do local v=K.dist(k,o);if not j or v<j then an,j=o,v end end
return an,j
end
zOo[47]=function(aq)local q,b=a.st,a.st.hero
if q.way or b.dead or b.jail or b.army then return false end
if b.ill and b.ill.sev>=2 then return aK(d(-9114))end
local aR=bW(aq)if not aU.path(aR,aq)then return aK(d(-9115))end
q.way={m='wild',at=aR,to=aq,road=0,q=0,n=0,did={}}s.home('way')return true
end
zOo[48]=function(k)local r=ba()if not r or r.ev then return end
if k==r.at then r.to=k;a.said=nil;return end
if not aU.path(r.at,k)then return aK(K.nat(k)~=K.nat(r.at)and d(-9116)or d(-9115))end
r.to=k;a.said=nil
end
zOo[49]=function()local r=ba()if not r or r.ev then return end
r.to=bW(r.at)aU.walk()end
zOo[50]=function(r,dU)local q=a.st
q.way=nil
if r.n>0 then a.Press.note('life',{'2ET','2ET'},0,r.n)end
aO.lookAt()a.save()s.home('place')if dU then a.note(dU)end
end
zOo[51]=function(r,af)local q,b,cZ=a.st,a.st.hero,af[1]local o=K.raw(cZ)local aG=ap(r.at,cZ)*aO.SLOW[hD(cZ)]//100
local u=E.tire((o=='h'or o=='H'or o=='m'or hD(cZ)==4)and 4 or 3,true)
if q.min+aG>a.DAY then return aK(d(-9118))end
if b.energy-u<5 then return aK(d(-8794))end
local zn=K.river(r.at,cZ)and not K.net().road[K.ekey(r.at,cZ)]
r.at,r.road,q.min,b.energy=cZ,r.road+aG,q.min+aG,b.energy-u
E.fx({food=-(aG//40),clean=zn and 8 or-1})table.remove(af,1)local z=K.owner(cZ)if z and(z~=b.town or#af==0)then
if z~=b.town then aO.arrive(z,'foot')end
gS(r)return false
end
local g=not z and aU.spot(cZ)if g and not nY().found[cZ]then
nY().found[cZ]=q.day
local l=nM:get(g)a.Press.note('life',{'2EV','2EV'},0,aU.spotName(g))r.to=cZ
a.note(G(l[2])..'. '..G(l[3])..' '..a.Self.words(a.Self.apply(l[4],{unit=a.px(40),why='road',from='world'})))
return false
end
r.q=r.q+1
if not z and#af>0 and a.rnd(100)<=r.q*10 then Au(r,false);if r.ev then return false end end
if zn then a.note(d(-9120))end
return#af>0
end
zOo[52]=function()local r=ba()if not r or r.ev then return end
local af=table.move(aU.path(r.at,r.to)or{},1,99,1,{})if#af==0 then return end
a.said=nil
for B=1,40 do if not bN(r,af)then break end end
end
zOo[53]=function()local r=ba();if r and K.owner(r.at)then gS(r)end end
zOo[54]=function()local r=ba()if r and r.did.rest==a.st.day then return aK(d(-9121))end
local cf=a.st.min
aO.rest()if r and a.st.min>cf then r.did.rest=a.st.day end
end
zOo[55]=function()local r,q=ba(),a.st
if not r then return end
if r.ev then return aK(d(-9126))end
if K.owner(r.at)then return aU.stay()end
local b,g=q.hero,lp(r.at)local oV=b.things and b.things[7]E.night((g or oV)and'friend'or'street')if b.dead then a.forget();s.home('dead');return end
r.n=r.n+1
U.learn('surv',1)if b.ill and b.ill.sev>=2 then a.note(d(-9127))
else
if a.rnd(100)<=45 then Au(r,true)end
a.note(g and a.F(d(-9128),aU.spotName(g))or oV and G(xo[hA('night',#xo)])or d(-8814))
end
a.save()end
zOo[56]=function(F,l,gf)for B,J in ipairs(s.wrap(l,16,448))do if#F<gf then F[#F+1]=J end end end
zOo[57]=function(k)local z=K.owner(k)if z then return y.name(a.st.towns[z])end
local g=aU.found(k)return g and aU.spotName(g)or G(nH[K.raw(k)]or nH.p)
end
zOo[58]=function(t)local q,b,r=a.st,a.st.hero,ba()I.big,I.center,I.pin,I.sel=false,r.at,r.at,r.to~=r.at and r.to or nil
I.quick,I.low=not I.layered(),428
local W,a3=pcall(I.draw,t)I.quick,I.low=false,nil
if not W then error(a3,0)end
if not r.ev then s.hit(0,82,480,344,function(h,m)local k=I.hexAt(h,m);if k then aU.aim(k)end end)end
s.paper(0,428,480,277);s.fill(0,428,480,3)local aI=K.owner(r.at)local oV=b.things and b.things[7]s.bold(16,434,s.pick(448,18,aU.name(r.at)..' · '..G(aO.SKY[hD(r.at)])),18)s.text(16,456,s.pick(448,15,d(-9129)..b.stock..' · '..(oV and d(-9130)or d(-9131))..' · '..d(-9132)..a.F(d(-9133),aU.far(r.at)*K.KM),
d(-9129)..b.stock..' · '..(oV and d(-9130)or d(-9131))),15)t:line(14,476,466,476)local F={}if r.ev then
local u=mo:get(r.ev)if a.said then cc(F,a.said,2)end
cc(F,G(u[2]),6)for g=1,#F do s.text(16,481+(g-1)*s.step(20,#F,120),F[g],16)end
for g=1,2 do s.btn(8,700-(3-g)*48,464,42,G(u[g+2][1]),function()aU.answer(g)end)end
return
end
if a.said then cc(F,a.said,4)else
cc(F,aI and d(-9134)
or d(-9135),3)if not oV and not lp(r.at)then cc(F,d(-9136),4)end
end
for g=1,#F do s.text(16,481+(g-1)*18,F[g],16)end
local af,aG=aU.path(r.at,r.to)local cN=af and#af>0
s.btn(8,556,304,46,cN and s.pick(290,16,a.F(d(-9137),aU.name(r.to),a.span(aG)),d(-9138)..a.span(aG))or d(-9139),cN and aU.walk or function()end,cN)
s.btn(316,556,156,46,aI and d(-1537)or d(-9140),aI and aU.stay or aU.back)if aI then return end
local aC={}for B,g in ipairs(aU.acts(r))do aC[#aC+1]={G(nx:get(g)[2]),function()aU.act(g)end}end
while#aC<3 do aC[#aC+1]=false end
aC[4],aC[5]={d(-9141),aU.rest},{d(-8885),aU.night}
aC[6]={d(-9142),s.link('wild')}for g,e in ipairs(aC)do if e then s.btn(8+(g-1)%3*156,606+(g-1)//3*49,152,45,e[1],e[2])end end
end
zOo[59]=function(...)if ba()then return{{'img',0,hX}}end
return jW(...)end
zOo[60]=function()
local e={{'h',d(-9143)}}local bR,q={},a.st
for k,aa in pairs(q.wild and q.wild.found or{})do bR[#bR+1]={aa,k}end
table.sort(bR,function(h,m)if h[1]~=m[1]then return h[1]<m[1]end return h[2]<m[2]end)if#bR==0 then e[2]={'t',d(-9144)}end
for B,n in ipairs(bR)do
local g=aU.spot(n[2])if g then
local l=nM:get(g)e[#e+1]={'s',G(l[2])..' · '..a.st.y0+n[1]//336 ..(l[5]and' · '..d(-9145)or'')}end
end
e[#e+1]={'gap',8}e[#e+1]={'t',d(-9146)}e[#e+1]={'t',d(-9147)}
return e
end
end
do
local AU,E,G,HF,N,S,T,Z,a,aK,aS,aa,ad,ag,aj,al,b4,bw,cV,d,dn,dy,fC,fe,g6,kL,la,mB,mk,q5,rB,rC,s=Sim.coldEnv[7469]()
zOo[61]=function(f)local m8=S().pp;for k=#m8,1,-1 do if m8[k]==f then table.remove(m8,k)end end end
zOo[62]=function()local b=S();return b.home and b.home.own and b.home.town==b.town and b.home.plot end
zOo[63]=function(j)return a.F(d(-256),a.money(j))end
zOo[64]=function(u,j)u.h=Z(u.h+j,0,100);return j<0 and d(-9593)or d(-9594)end
zOo[65]=function(ld,f)
local c=mk()local u=c.e
u.h=0;rB(ld and'kin'or'peace');c.ea=aa()+200
E.fx({mood=20})if f then
f.rel,f.last=N(f.rel,50),aa()cV(ld and{'2M3','2M3'}or{'2M4','2M4'},f)
end
return d(-9605)end
zOo[66]=function(q)local c=mk()c.e.st,c.en=q,aa()+1500+aj(1200)if q=='dead'or q=='shot'then c.e.over=a.year();local f=g6('e');if f then la(f)end end
end
zOo[67]=function()local c=mk()local x,f=c.f,g6('f')x.st,x.over,c.fn='dead',a.year(),aa()+1100+aj(700)bw(x,{'2M6','2M6'})if f then cV({'2M7','2M7'},f);la(f)end
end
zOo[68]=function(ax,h,z,j,ai)if z~=h.last and(h.used[z]or 0)<ai then for B=1,j do ax[#ax+1]=z end end end
zOo[69]=function(u,b)local ax,k,g={},fe()ad(ax,u,10,1,3)if b.mayor then ad(ax,u,19,3,3)elseif b.job then ad(ax,u,11,1,3)end
local ae=k or AU()if u.p=='law'then ad(ax,u,13,2,3);if u.r>=2 then ad(ax,u,12,3,3)end
elseif u.p=='trade'then if k then if g.cat=='trade'then ad(ax,u,14,3,3)end;ad(ax,u,15,2,3)elseif b.job and not b.mayor and u.r>=3 then ad(ax,u,16,3,3)end
elseif u.p=='power'then if ae then ad(ax,u,17,3,3)end
else ad(ax,u,20,3,3);if ae and u.h>=55 then ad(ax,u,21,2,3)end end
return ax
end
zOo[70]=function()local q=a.st
local b,c=q.hero,q.ties
if not b or b.dead or not c then return end
for B,g in ipairs{'e','f'}do
local h,f=c[g],g6(g)if h and h.st~='dead'and h.st~='shot'then
local i,dQ=q5(h),g=='e'if f then f.age=i end
local eN=mB(h,f)
if not f and(dQ or not h.st)or i>57 and aj(1000)<=(i-56)*(dQ and 13 or 11)then
if dQ then
local FY=not h.st and not b.jail and not b.army
if f then cV({'2MG','2MG'},f)end
rB('dead')if FY then eN.m=b4(h);aS(27,eN)end
elseif not h.st and f and f.town==b.town and f.rel>=45 and not b.jail and aS(42,eN)then
else
local cf=h.st
rC()if not cf then aS(43,eN)end
end
elseif not h.st and(h.away or 0)<=q.day then
if h.r<4 and aj(100)<=(dQ and 30 or 16)then
h.r=h.r+1
if dQ and h.r>(h.top or 1)then h.top,h.news=h.r,1 end
bw(h,b4(h))if f then T(f,h.p or h.k);cV({'2MH','2MH'},f,b4(h))end
elseif h.r>1 and aj(100)<=(dQ and 12 or 7)then h.r=h.r-1;if dQ then h.weak=1 else bw(h,{'2MI','2MI'})end end
if dQ then h.h=N(0,h.h-1)
elseif f then
if f.rel>12 and f.rel<28 then cV({'2MJ','2MJ'},f)end
if f.rel<=12 then
h.st,c.fn='lost',q.day+1000+aj(1200)bw(h,{'2MK','2MK'})
cV({'2ML','2ML'},f)end
end
end
end
end
end
zOo[71]=function(c,k)local m=kL(c,k)local q=a.st
local v=q and q.ties and q.ties.deal
if v and m>0 and v[1]==c.id and q.day<v[3]and c.plots[k]>>16&3==2 and ag.list[c.plots[k]&63].cap==0 then m=m*v[2]//100 end
return m
end
zOo[72]=function(...)local aE=HF(...)local c=a.st.ties
local u,x=c and fC(c.e),c and fC(c.f)local lX,kj=u and g6('e'),x and g6('f')local j=(lX and u.p=='law'and u.r>=3 and 125 or 100)*(kj and x.k=='bar'and x.r>=2 and kj.rel>=35 and 96-x.r*3 or 100)//100
if j~=100 and not aE.tie then
aE.tie,aE.days,aE.fine=1,aE.days*j//100,aE.fine*j//100
cV(j>100 and{'2MM','2MM'}or{'2MN','2MN'},j>100 and lX or kj)
end
return aE
end
zOo[73]=function(g,k,i,ap)local b,q=S(),a.st
local h=q.ties[g]local D=al:get(g=='e'and 28 or 45)[k]if ap>0 then a.pay('hero',{b.town,'folk'},ap,'tie')end
local n=dn(D,i,g=='e')if not n then return end
q.min,h.did=q.min+120,q.day
a.note(n)a.Press.note('life',g=='e'and{'2MO','2MO'}or{'2MP','2MP'},0,D[1]or al:get(46)[h.k][1])
if b.dead then a.forget();s.home('dead')end
end
zOo[74]=function(e,f)
local c=a.st.ties
local h=f.lt and c and c[f.lt]if not h then return end
e[#e+1]={'s',a.cap(G(b4(h)))..' · '..dy(h,f)}e[#e+1]={'b',f.lt=='e'and d(-9649)or d(-9650),function()s.go(f.lt=='e'and'foe'or'friend')end}
end
zOo[75]=function()local q=a.st
local c=q and q.ties
if not c then return nil end
local P,x,u,kj,lX={},fC(c.f),c.e,g6('f'),g6('e')local r={x and kj and kj.rel>=55 and{'2Mp','2Mp'},
u and lX and(u.st and{'2Mq','2Mq'}or{'2Mr','2Mr'})}
for k=1,2 do
if r[k]then
local bQ={}bQ[1]=aK(r[k],k==1 and kj or lX);bQ[2]=bQ[1]P[#P+1]=bQ
end
end
return P[1]and P or nil
end
end
do
local As,E,Ew,G,GY,K,M,N,Q,R,S,Z,a,a4,aK,ak,al,as,bI,bP,bn,bw,cG,cN,d,dC,j4,kv,nA,nS,p5,pt,r3,rQ,s,t7,tN,tO,uE,uz,vs,y,yO,zZz=Sim.coldEnv[7470]()
zOo[76]=function(bQ,...)if a.Press then a.Press.note('life',bQ,0,...)else a.news(bQ,0,...)end end
zOo[77]=function(c)return(a.st.nn or 1)>1 and K.NATIONS[(K.natOf(c)+a.st.seed)%#K.NATIONS+1]end
zOo[78]=function(l,h,m,r,d8,ai)for k,J in ipairs(s.wrap(l,d8,r))do if k<=ai then s.text(h,m,J,d8);m=m+d8+4 end end
return m
end
zOo[79]=function()local b=S()local A=dC().m
return A.mayor and 1 or A.opus and 2 or(A.top or 0)>=50000*R and 3 or(A.cell or 0)>=52 and 4
or(A.fame or 0)>=60 and 5 or b.cash+b.bank<40*R and not(b.home and b.home.own)and 6 or 7
end
zOo[80]=function()local q,b,H=a.st,S(),dC()local A=H.m
local ai,j=N(1,N(A.top or 0,b.cash+b.bank)//R),0
while ai>1 do ai=ai//2;j=j+1 end
j=M(20,b.dead.age//4)+M(15,j*9//10)+M(12,N(A.fame or 0,uE(b))//8)+(A.opus and 10 or 0)+(A.mayor and 8 or 0)
+M(9,(q.fam and#q.fam.kids or 0)*3)+(H.ds==2 and 6 or 0)+bP(H.ad)*2-M(15,(A.cell or 0)//26)ai=0
for B,f in ipairs(b.pp)do
if f.mate and f.mate>=2 then j=j+5 elseif not f.kin and f.rel>=70 then ai=6 end
end
return Z(j+ai,1,100)end
zOo[81]=function(j)return j>=85 and d(-9973)or j>=65 and d(-9974)
or j>=45 and d(-9975)or j>=25 and d(-9976)or d(-9977)end
zOo[82]=function(gl,aI,bq,a6)return a.cap(G(E.CAUSE[gl]or E.CAUSE.ill))..', '..G(aI)..(bq and' ('..G(bq)..')'or'')..', '..a.years(a6)
end
zOo[83]=function(ai)local v,F=a.st.diary or{},{}local an=a.Bio and a.Bio.miles(ai)or{}ai=ai-#an
for k=#v,1,-1 do
local u=v[k]if#F>=ai then break end
if u[2]=="life"and not u[4]then
local qo,gQ,Da=a.Press.line(u,'ru'),a.Press.line(u,'en'),a.Press.line(u,'zh')
if#qo<170 and not qo:find('^Новый год')and not gQ:find('^New year')then
local n,aD={a.st.y0+u[1]//336,qo,gQ,z=Da~=''and Da or nil},a.how[4]if aD then n[aD]=a.Press.line(u)end
table.insert(F,1,n)end
end
end
for k=#F,1,-1 do table.insert(an,F[k])end
table.sort(an,function(i,e)return i[1]<e[1]end)
return an
end
zOo[84]=function()local q,b,H=a.st,S(),dC()local v=b.dead
if not v or v.rec then return end
v.rec,H.k0,v.sc,v.came=true,Q(),bI(),1+(q.fam and#q.fam.kids+#(q.fam.gk or{})or 0)+N(0,b.fame and b.fame[v.town]or 0)*4
for B,f in ipairs(b.pp)do if f.rel>=30 then v.came=v.came+1 end end
if H.dk and not H.ds then H.ds=1 end
local c,de,J=q.towns[v.town],q.y0+v.day//336,rQ()J[#J+1]={n=p5(b),f=b.sex==2,b=de-v.age,d=de,a=v.age,k=H.k0,ca=v.cause,sc=v.sc,c=y.pair(c),l=vs(c),w=H.m.opus,x=kv(3)}if#J>24 then table.remove(J,1)end
a.keepFile('simhall.txt',a.dump(J))end
zOo[85]=function(g,b,ck)if g=='days'then return ck elseif g=='mayor'then return b.mayor and 1 or 0 elseif g=='cash'then return b.cash
elseif g=='money'then return b.cash+b.bank elseif g=='seen'then return bP(b.seen)
elseif g=='kids'or g=='grown'then
ck=0
for B,o in ipairs(a.st.fam and a.st.fam.kids or{})do if g=='kids'or a.st.day-o.b>=18*336 then ck=ck+1 end end
return ck
elseif g=='skill'then return b.skill elseif g=='edu'then return b.edu elseif g=='tier'then return b.mayor and 4 or b.job and b.job.tier or 0
elseif g=='fame'then return uE(b)elseif g=='home'then return b.home and b.home.own and 1 or 0 end
return E.age()end
zOo[86]=function(H,b)local v=al:get(22)[H.dk]
local g,ck,dS=v[1],a.st.day-H.dd,v[6]or 0
if g=='pure'and b.jail or g=='home'and b.town~=H.dc or g=='free'and b.job then return false end
if As(v[4],b,ck)>=(g=='road'and H.dn or v[5])then return true end
if dS<0 and ck>-dS or dS>0 and E.age()>=dS then return false end
end
zOo[87]=function(k)local q,b,H=a.st,S(),dC()if not yO(H)then return end
H.dk,H.dd,H.dc,H.dn=k,q.day,b.town,M(12,N(3,#q.towns-1))local v=al:get(22)[k]if k==1 then
a.pay('hero',{b.town,'folk'},b.cash,'gift');a.pay('bank',{b.town,'folk'},b.bank,'gift')
end
bw({'2Rw','2Rw'},v[2],{cG(v[3][1]),cG(v[3][2])})a.save()end
zOo[88]=function(z)for B,i in ipairs(al:get(23))do if i[1]==z then return i end end end
zOo[89]=function(i,H,b)return not(i[1]=='clean'and H.dirty)and M(100,As(i[5],b)*100//i[6])or 0 end
zOo[90]=function(i)local H=dC()if#H.al>=3 or S().dead then return end
if tN(i,H,S())>=100 then a.note(d(-9987));return end
H.al[#H.al+1]=i[1]bw({'2S4','2S4'},i[2],tO(i))a.save()end
zOo[91]=function()local q=a.st
local b=q and q.hero
local aH=pt()local v=b and b.dead
if not v then return aH end
local c,de=q.towns[v.town],q.y0+v.day//336
local e={{'h',d(-1002)},{'h',E.name()},{'t',(de-v.age)..' — '..de..'. '..uz(v.cause,y.pair(c),vs(c),v.age)..'.'},{'t',d(-10006)..a.money(b.cash+b.bank)..'.'},{'gap',8}}
e[#e+1]={'b',d(-10007),cN('mortality')}for k=1,#aH-1 do if aH[k][1]=='b'then e[#e+1]=aH[k]end end
e[#e+1]={'g',{d(-10008),cN('obit')},{d(-10009),r3(2)},
{d(-10010),function()s.home('start');s.go('creator')end},{d(-10011),function()s.home('start')end}}return e
end
zOo[92]=function(u)return Z(S().cash//1000*u[2],u[3]*R,u[4]*R)end
zOo[93]=function(w,i,t)return(G(w):gsub('{([nmg])}',function(g)if g=='n'then return G(i.n)elseif g=='g'then return t or''end
return i.w and G(i.w)or i.sr and d(-10012)or a.money(i.v or 0)end):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1'))
end
zOo[94]=function(u,i)local b,H,A=S(),dC(),u.m
a.Self.apply(u,{as={st='_',m='_',cash='_'},why='ill',floor=12})H.hon=Z(H.hon+(u.hon or 0),-100,100)H.relic=u.relic or H.relic
if u.st then b.stats=b.stats or{4,4,4,4,4,4};b.stats[u.st]=b.stats[u.st]+1 end
if u.will then H.will={k=u.will,n=u.will=='rich'and i.v or 50,by=a.year()+10}end
if not A then return end
local g=A[1]local j=g=='g'and(A[2]+a.rnd(A[3]))*R or g=='v'and i.v or a4(A)if g=='f'and b.cash<j then return end
if g=='l'or g=='f'then
j=M(j,b.cash)a.pay('hero',{b.town,'folk'},j,'legacy')
else a.pay('world','hero',j,'legacy')end
return a.money(j)end
zOo[95]=function(i,D)local b=S()if D.pay then
if b.cash<i.v then a.note(a.F(d(-256),a.money(i.v)));return false end
a.pay('hero',{b.town,'biz'},i.v,'legacy')
end
local n=D.try and(a.rnd(100)<=Z(D.try[2]+(b.stats and b.stats[D.try[1]]or 4)*6,8,93)and D.ok or D.no)or D.luck and(a.rnd(100)<=D.luck and D.ok or D.no)or D
local t=as(D,i)if n~=D then t=as(n,i)or t end
return aK(n.x,i,t)end
zOo[96]=function(B,g)local i=g=='o'and a.st.scenes[1].a
local D={}for k,p in ipairs(i and al:get(i.i).o or D)do D[k]={function()return aK(p.l,i)end,function()return t7(i,p)end}end
return i and D
end
zOo[97]=function(z,i)i.i=31+#j4:sub(1,j4:find(z,1,true)):gsub('%S+','')return ak.push(z,i)end
zOo[98]=function(co,de,gF)local r=nA.world
nA.world=nil
local lq=r and r.y0==de and r.nn==gF
if lq then K.size(r.sz)end
return GY(lq and r.seed or co,de,gF)end
zOo[99]=function(k)local q=a.st
local aH=q.hero
local v=aH.dead
zZz.uW1=true
local n=bn(k)zZz.uW1=nil
if not(n and v)then return n end
local H,b=dC(),S()local de,g=q.y0+v.day//336,H.k0 or 7
H.heads[#H.heads+1]={n=p5(aH),f=aH.sex==2,b=de-v.age,d=de,age=M(70,v.age),look=aH.look,k=g,w=H.m.opus}
if#H.heads>8 then table.remove(H.heads,1)end
H.hon=Z(H.hon+Ew[g],-100,100)a.Self.fame(b.town,H.hon//4)b.stats=b.stats or{4,4,4,4,4,4}if H.hon>=50 or H.hon<=-50 then b.stats[H.hon>0 and 5 or 1]=M(10,b.stats[H.hon>0 and 5 or 1]+1)end
for B,z in ipairs(H.al)do
local i=H.ad[z]and nS(z)if i then
b.stats[i[4]]=M(10,b.stats[i[4]]+1)bw({'2Sb','2Sb'},E.STATS[i[4]][1],i[2])end
end
H.m,H.will,H.k0,H.al,H.ad,H.dirty,H.dk,H.ds,H.due,H.r2={},nil,nil,{},{},nil,nil,nil,q.day+5,q.day+60
a.save()return true
end
end
Sim.ov=zOo error('',0)
