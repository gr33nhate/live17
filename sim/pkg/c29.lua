local zOo={}
do
local BK,Bq,D5,Dg,Du,E,Fk,G,HX,I,Im,J,M,P,R,V,W,a,aJ,aM,bm,by,cE,ce,d,dC,dI,dZ,dc,dx,hM,hR,hj,hu,hx,ih,ku,lo,ma,nB,pA,pE,qQ,qX,r6,s,sI,uv,wb,wh,y,yS,zI,zZz=Sim.coldEnv[7466]()
zOo[1]=function(g)local r,b=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return qX(r,g)end
local D=ma:get(r.ev)[g+1]local h=D[2]if(h.c or 0)<0 and b.cash<-h.c*R then return aJ(d(-8805))end
if(h.r or 0)<0 and b.stock<1 then return aJ(d(-8806))end
local dS=not D[4]or a.rnd(100)<=V(D[4][2]+E.q(D[4][1])*8,8,95)if not dS then h=D[5]end
r.ev=nil
a.note(G(dS and D[3]or D[6])..dI(r,h)..BK(h))
end
zOo[2]=function()local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
if q.min>=900 then return aJ(d(-8807))end
if b.energy>=96 and b.food>60 then return aJ(d(-8808))end
local tG=b.food<70 and b.stock>0
if tG then b.stock=b.stock-1 end
q.min=q.min+60
E.fx({energy=9,food=tG and 40 or 0,mood=1})a.note(tG and d(-8809)or d(-8810))
end
zOo[3]=function()local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
local w=r.m=='ride'and ih()local l
if pA(r)and W.run(W.by.sleep_inn)then l=d(-8811)elseif w and w.kind=='car'then E.night('friend');l=d(-8812)
elseif b.things and b.things[7]then E.night('friend');l=d(-8813)else E.night('street');l=d(-8814)end
if b.dead then a.forget();s.home('dead');return end
r.q=M(r.q+2,6)if b.ill and b.ill.sev>=2 then l=d(-8815)end
a.save()a.note(l)end
zOo[4]=function()
local b,w,c=a.st.hero,ih(),E.town()if not w then return end
local r=a.st.way
local aH=not r or pA(r)local BL=w.tank or 20
if w.kind=='car'and(w.fuel or 0)<BL then
if not aH then return aJ(d(-8816))end
if b.cash<5*R then return aJ(cE(d(-8817)))end
a.pay('hero',{c.id,'biz'},5*R,'fuel');w.fuel=BL
elseif w.cond>=9 then return aJ(d(-8818))elseif b.things and(b.things[9]or 0)>0 then b.things[9]=b.things[9]>1 and b.things[9]-1 or nil;w.cond=M(10,w.cond+4)
elseif not aH then return aJ(d(-8819))else
local k=a.Things and a.Things.fixCost and a.Things.fixCost()or 14*R
if b.cash<k then return aJ(d(-8820)..a.money(k))end
a.pay('hero',{c.id,'biz'},k,'repair');w.cond=M(10,w.cond+4)end
a.note(d(-8821))end
zOo[5]=function()local r=a.st.way
if not r then return end
for B=1,40 do
if not aM.go(r.sp)or a.st.way~=r or r.ev or a.said or pA(r)or hx(r,r.i+r.d)~=hx(r)then break end
end
end
zOo[6]=function(o,as)local F,Z={},as
while Z~=o.from do local n=o.prev[Z];table.insert(F,1,n);Z=n[1]==Z and n[2]or n[1]end
return F
end
zOo[7]=function(c,Q)local dG=Q and a.K.by[Q]for j=1,#c.plots do
local f=c.plots[j]if dG and y.kindOf(f)==dG and y.isOpen(c,j)then
local D=y.ownerOf(f)
return D==2 and'hero'or{c.id,D==1 and'gov'or'biz'}end
end
return{c.id,'gov'}end
zOo[8]=function(as,aF,ht,z,k8,gz)local q,b=a.st,a.st.hero
local aO,pG=b.town,q.min
local bn,c_,k=J.natOf(E.town()),nil,1
if gz then
for B,n in ipairs(gz)do
local b9=n[1]==b.town and n[2]or n[1]local rY=J.natOf(q.towns[b9])qQ(b9,z)k=k+#n[5]-1
if rY~=bn and lo(rY)then c_=rY;break end
bn=rY
end
else
b.town=as;b.seen[as]=true
k=J.dist(q.towns[aO].cells[1],q.towns[as].cells[1])+1
if J.natOf(q.towns[as])~=bn and lo(J.natOf(q.towns[as]))then c_=J.natOf(q.towns[as])end
end
b.energy=P(0,b.energy-ht)E.fx({food=-(aF//40)})if pG+aF>a.DAY then
E.night('inn')if b.dead then a.forget();s.home('dead');return end
q.min=V(pG+aF-a.DAY,0,a.DAY-60)else q.min=pG+aF end
if c_ then return ku(c_,b.town)end
pE()
if k>=3 then zZz.f60={st=q,m=k8,legs=gz,from=aO,to=b.town,n=k,at=1,step=(k+13)//14,t0=pG,t1=pG+aF,nat=J.natOf(q.towns[aO])}end
a.save()s.home('place')if b.prom then a.Secret.arrival()end
a.note(a.F(d(-674),y.name(E.town()),a.span(aF)))
end
zOo[9]=function(as,aF,ht,k8)if by()or not dc().km[as]or as==a.st.hero.town then return false end
wb(as,aF,ht or 0,k8 or'bus',k8 or'bus',zI(dc(),as))return true
end
zOo[10]=function(g,as)local q,b=a.st,a.st.hero
if by()then return end
local dw,aF,hU=sI(g,as)
if not dw or hU<=0 then return aJ(d(-8830))end
local gU=q.min+aF>a.DAY
if gU and(g==4 or aF>a.DAY)then return aJ(d(-672))end
if gU then dw=dw+4*R end
if b.cash<dw then return aJ(d(-8831))end
local ht=E.tire(V(aF//60,2,16))if b.energy<ht then return aJ(d(-673))end
if g==4 and a.rnd(100)<=10 then
q.min=M(a.DAY-1,q.min+60)return aJ(d(-8832))end
local bx=HX(E.town(),nB[g][2])if bx~='hero'then a.pay('hero',bx,dw,'fare')end
wb(as,aF,ht,nB[g][1],nB[g][4],g<=2 and zI(dc(g==2),as)or nil)end
zOo[11]=function(as)local q,b=a.st,a.st.hero
if by()then return end
local Y,B,bF=hj(as)if not Y then return end
local aF=bF[3]*(a.year()<1925 and 6 or 2)+10
if q.min+aF>a.DAY then return aJ(d(-672))end
wb(bF[1]==b.town and bF[2]or bF[1],aF,E.tire(P(1,bF[3]//10)),'cart','lorry',{bF})
end
zOo[12]=function(x,g)local q=a.st
if x.legs then
local Z,k=x.from,g-1
for B,n in ipairs(x.legs)do
local f=n[5]local y3=n[1]==Z
if k<=#f-1 then return y3 and f[1+k]or f[#f-k]end
k=k-(#f-1);Z=y3 and n[2]or n[1]end
return q.towns[x.to].cells[1]end
local aY,az=J.xy(q.towns[x.from].cells[1])
local dk,dl=J.xy(q.towns[x.to].cells[1])local v=x.n-1
return J.idx((aY*(v-g+1)+dk*(g-1)+v//2)//v,(az*(v-g+1)+dl*(g-1)+v//2)//v)end
zOo[13]=function()zZz.f60=nil
pE()s.home('place')a.Story.tick();a.Scene.tick()end
zOo[14]=function()local x=zZz.f60
if not x then return end
x.at=x.at+x.step
if x.at>=x.n then dx()end
end
zOo[15]=function(x)if x.shot then return x.shot end
local O,iu={},{}local a2,bi,aY,az=999,999,0,0
for g=1,x.n do
O[g]=yS(x,g)local i,e=J.xy(O[g])a2,bi,aY,az=M(a2,i),M(bi,e),P(aY,i),P(az,e)end
local cs,br=J.idx((a2+aY)//2,(bi+az)//2),false
for B,o in ipairs(O)do
local h,m=I.spot(o,false,cs)
if h<40 or h>440 or m<112 or m>526 then br=true;break end
end
for g,o in ipairs(O)do iu[g*2-1],iu[g*2]=I.spot(o,br,cs)end
x.xy,x.shot=iu,{big=br,center=cs,sel=a.st.towns[x.to].cells[1],from=O[1]}return x.shot
end
zOo[16]=function(x,a0,...)I.shot=Im(x)
local Y,be=pcall(a0,...)I.shot=nil
if not Y then error(be,0)end
end
zOo[17]=function()local x=by()and zZz.f60
if not x then
local r=a.st and a.st.way
if not r or not I.layered()then return end
I.big,I.center,I.pin=false,dC(r),dC(r)local bL,hg=I.next()if bL then return bL,d(-942),hg end
return
end
if not I.able()then return end
local bL,hg
uv(x,function()bL,hg=I.next()end)if bL then return function()uv(x,bL)end,d(-942),hg end
end
zOo[18]=function(x)if x.wait or x.hand then return end
if ctx and ctx.defer_full_refresh then pcall(function()ctx:defer_full_refresh(2500)end)end
local Y,n,u=pcall(function()return ctx:after(450,function()x.wait=nil
local ap=s.stack[#s.stack]if zZz.f60~=x or not ap or ap[1]~='way'then return end
aM.tick();s.redraw()end)end)if Y and n~=false and not u then x.wait=true else x.hand=true end
end
zOo[19]=function(t,g)
local aN=0
for m=100,410,g==3 and 22 or 40 do
aN=aN+1
for h=14+aN*23%46,466,(g==3 or g==4)and 116 or 58 do
if g==2 then t:line(h,m,h-6,m+13)elseif g==3 then t:line(h,m,M(474,h+70),m)elseif g==4 then t:line(h-4,m,h+4,m);t:line(h,m-4,h,m+4)else t:polyline({h-5,m+3,h,m-4,h+5,m+3,h-5,m+3})end
end
end
end
zOo[20]=function(F,l,f9)for B,L in ipairs(s.wrap(l,16,448))do if#F<f9 then F[#F+1]=L end end
end
zOo[21]=function(t,k8,h,m,ap)h=V(h,34,446)s.paper(h-30,m-ap,60,ap+16);t:rect(h-30,m-ap,60,ap+16);t:rect(h-29,m-ap+1,58,ap+14)I.pic(t,k8,h,m-2)end
zOo[22]=function(t,x)local q=a.st
local Z=M(x.at,x.n)local o=yS(x,Z)uv(x,I.draw,t)
local iu,br=x.xy,x.shot.big
local h,m=iu[Z*2-1],iu[Z*2]for g=1,Z do
local n=br and 2 or 4
s.paper(iu[g*2-1]-n-1,iu[g*2]-n-1,n*2+3,n*2+3)s.fill(iu[g*2-1]-n,iu[g*2]-n,n*2+1,n*2+1)end
if br then hR(t,x.m,h,m<140 and m+28 or m-22,22)else hR(t,x.m,h,m,J.owner(o)and 46 or 22)end
s.paper(0,556,480,149);s.fill(0,556,480,3)local a3=(Z-1)*100//(x.n-1)local FQ=(x.t0+(x.t1-x.t0)*a3//100)//60%16+6
local l=d(-8847)..string.format('%02d:00',FQ)s.bold(16,563,y.name(q.towns[x.from])..' - '..y.name(q.towns[x.to]),18)
s.text(464-s.width(l,16),565,l,16)t:rect(16,590,448,14)if a3>0 then s.fill(19,593,442*a3//100,8)end
local g=x.m=='plane'and 5 or x.m=='sea'and 8 or 1
l=G(Du[g+a3*(g==1 and 4 or 3)//101])local bn=J.nat(o)if bn>0 and bn~=x.nat then l=a.F(d(-8848),J.natName(bn))end
local F={}ce(F,l,2)for k=1,#F do s.text(16,609+(k-1)*20,F[k],16)end
hu(x)if x.hand then s.btn(8,654,228,44,d(-8849),aM.tick)end
s.btn(x.hand and 244 or 8,654,x.hand and 228 or 464,44,d(-8850),dx)end
zOo[23]=function(t)
if zZz.f60 then return Fk(t,zZz.f60)end
local q,b,r=a.st,a.st.hero,a.st.way
local o=dC(r)I.big,I.center,I.pin=false,o,o
I.quick=not I.layered()local Y,be=pcall(I.draw,t)I.quick=false
if not Y then error(be,0)end
local w=r.m=='ride'and ih()local k8=w and(w.kind=='car'and'call'or'lorry')
if k8 then
local h,m=I.spot(o,false,o)hR(t,k8,h,m,J.owner(o)and 46 or 22)end
if hx(r)>1 then r6(t,hx(r))end
s.paper(0,428,480,277);s.fill(0,428,480,3)local kQ=w and w.kind=='car'local k=bm(r)s.bold(16,434,(w and wh(w)..': 'or d(-8851))..y.name(q.towns[r.to]),17)
local l=d(-8852)..k..' · '..k*J.KM..d(-4357)s.text(464-s.width(l,15),436,l,15)s.text(16,455,w and(kQ and d(-8853)..' '..(w.fuel or 0)..'/'..(w.tank or 20)..' · 'or'')..d(-6754)..' '..w.cond..'/10'
or d(-8854)..b.stock..' · '..(b.things and b.things[7]and d(-8855)or d(-8856)),15)t:line(14,474,466,474)local F={}if r.ev then
local u=r.ev~='b'and ma:get(r.ev)local gV={}if u then
l=G(u[1])
for g=1,2 do gV[g]={cE(G(u[g+1][1])),g}end
else
local bn=J.nat(hM(r)[5][r.i+r.d])local B,gq=Bq(r)l=a.F(d(-8857),J.natName(bn))
..(lo(bn)and' '..d(-8858)or'')..(w and''or' '..gq)gV[1]={d(-8859),1}if not w then gV[2]={d(-8860),2}end
gV[#gV+1]={d(-8861),3}end
ce(F,l,#gV==2 and 6 or 4)for g=1,#F do s.text(16,479+(g-1)*20,F[g],16)end
for g,D in ipairs(gV)do s.btn(8,700-(#gV-g+1)*48,464,42,D[1],function()aM.answer(D[2])end)end
return
end
if a.said then ce(F,a.said,4)end
local cY=hM(r)[5][r.i+r.d]if#F<3 then
ce(F,d(-8862)..D5(r)..'.',4)local i={}local lF=J.raw(cY)if lF=='m'then i[#i+1]=d(-8863)elseif lF=='h'or lF=='H'then i[#i+1]=d(-8864)end
if lF=='f'or lF=='H'then i[#i+1]=d(-8865)end
if J.river(o,cY)then i[#i+1]=d(-8866)end
i[#i+1]=d(-8867)if J.nat(cY)~=J.nat(o)and r.pass~=cY then i[#i+1]=d(-8868)end
if q.min>=840 then i[#i+1]=d(-8869)end
if J.owner(cY)then i[#i+1]=y.name(q.towns[J.owner(cY)])end
ce(F,d(-8870)..table.concat(i,', ')..'.',4)end
local C=r.job
if C then
local A=C[2]-r.road
ce(F,A>=0 and d(-8871)..a.span(A)..d(-8872)or d(-8873)..-A,4)
elseif r.ask then ce(F,d(-8874)..G(Dg[r.ask[3]])..'.',4)end
for g=1,#F do s.text(16,477+(g-1)*18,F[g],16)end
local gb=w and{3,1,2}or{1,2}local bo=w and 152 or 230
for p,g in ipairs(gb)do
local h=8+(p-1)*(bo+4)local aF,u,fA=dZ(r,g)
s.round(h,552,bo,54);s.foot(h,552,bo,54)local aa,eC=g==2 and d(-8875)or g==3 and d(-8876)or w and d(-8877)or d(-8878),fA==0 and d(-8879)or fA<=4 and d(-8880)or fA<=10 and d(-8881)or d(-8882)
if s.big()then
s.mid(h,bo,553,s.pick(bo-8,17,aa..' · '..a.span(aF),a.span(aF)),17,true)s.mid(h,bo,577,s.pick(bo-8,15,eC..d(-8883)..u,eC),15)else
s.mid(h,bo,554,aa,17,true)s.mid(h,bo,573,a.span(aF)..d(-8883)..u,15)
s.mid(h,bo,589,eC,15)end
s.hit(h,552,bo,54,function()aM.go(g)end)end
local aC={{d(-8884),aM.rest},{d(-8885),aM.night}}if w then aC[3]={kQ and(w.fuel or 0)<(w.tank or 20)and d(-8886)or d(-1779),aM.service}end
aC[#aC+1]={w and d(-8887)or d(-8888),aM.onward}
local eb=(468-#aC*4)//#aC
for g,e in ipairs(aC)do s.btn(8+(g-1)*(eb+4),614,eb,38,e[1],e[2])end
local jj=r.m=='ride'and not(w and w.cond>0 and(not kQ or(w.fuel or 0)>0))local GE=r.ask and 206 or 416
s.btn(8,658,GE,40,pA(r)and d(-8889)..y.name(E.town())or jj and d(-8890)or d(-8861),aM.stop)
if r.ask then s.btn(218,658,206,40,d(-8891)..a.money(r.ask[1]),function()r.job,r.ask=r.ask,nil end)end
s.btn(428,658,44,40,'?',s.link('roadrules'))end
end
do
local Dz,E,G,I,J,U,a,aJ,aM,aT,ao,ax,bL,bg,bh,cb,ce,d,ec,gN,gy,hQ,hu,hx,i8,jL,kZ,ld,ma,nK,ni,nt,ny,s,s5,w5,y,zZ,zZz=Sim.coldEnv[7467]()
zOo[24]=function()local r=a.st and a.st.way;return r and r.m=='wild'and r or nil end
zOo[25]=function()local q=a.st;q.wild=q.wild or{ev={},found={}};return q.wild end
zOo[26]=function(j)local h,m=J.xy(j)local n=bg(a.st.seed,a.st.day,h//4+40,m//4)%10
if n<6 then return 1 end
if a.winter()then return n<8 and 4 or n==8 and 5 or 3 end
return n<9 and 2 or 3
end
zOo[27]=function(i,e)local o=s5[J.raw(e)]local gD,b9=J.nat(i),J.nat(e)if not o or gD~=b9 and gD>0 and b9>0 then return end
if J.net().road[J.ekey(i,e)]then return 75 end
return o+(J.river(i,e)and 45 or 0)end
zOo[28]=function(j)for v=1,6 do
local C=J.side(j,v)if C and(J.land(C)=='w'or J.river(j,C))then return true end
end
end
zOo[29]=function(aO,as)if aO==as then return{},0 end
if not s5[J.raw(as)]then return end
local al,gx,bO,ap={[aO]=0},{},{[0]={aO}},0
local g=0
while g<=ap do
local aN=bO[g]if aN then
for B,j in ipairs(aN)do
if al[j]==g then
if j==as then
local F,C={},as
while C~=aO do table.insert(F,1,C);C=gx[C]end
return F,g*5
end
for v=1,6 do
local C=J.side(j,v)
local o=C and ao(j,C)if o then
local k=g+o//5
if not al[C]or k<al[C]then
al[C],gx[C]=k,j
bO[k]=bO[k]or{}bO[k][#bO[k]+1]=C
if k>ap then ap=k end
end
end
end
end
end
bO[g]=nil
end
g=g+1
end
end
zOo[30]=function(aO,as)
if zZz.mN0.from~=aO or zZz.mN0.to~=as or zZz.mN0.st~=a.st then
local f,k=ec(aO,as)zZz.mN0={from=aO,to=as,st=a.st,path=f,mins=k}end
return zZz.mN0.path,zZz.mN0.mins
end
zOo[31]=function(j)local o=J.raw(j)
if not s5[o]or J.owner(j)or bg(a.st.seed,j,911)%9>0 then return end
local k,O=ny.n,{}for g=1,k do if ny:get(g)[1]:find(o,1,true)then O[#O+1]=g end end
return O[bg(a.st.seed,j,912)%#O+1]end
zOo[32]=function(j)local e=a.st.wild;return e and e.found[j]and aT.spot(j)or nil end
zOo[33]=function(g)return G(ny:get(g)[2])end
zOo[34]=function(j)local g=aT.found(j);return g and ny:get(g)[5]and g end
zOo[35]=function(K,k)local e=nK()e.tx=e.tx or{}e.tx[K]=(e.tx[K]or a.rnd(k))%k+1
return e.tx[K]end
zOo[36]=function(j)for v=1,6 do
local C=J.side(j,v)for u=0,6 do
local p=C and(u==0 and C or J.side(C,u))if p and p~=j and aT.spot(p)and not nK().found[p]and aT.path(j,p)then return p,v end
end
end
end
zOo[37]=function(z,j)local o,A=J.raw(j),a.month()if z=='fish'then return i8(j)elseif z=='mush'then return(o=='f'or o=='H')and A>=7 and A<=10
elseif z=='berry'then return o~='a'and o~='m'and A>=6 and A<=8
elseif z=='herb'then return(o=='p'or o=='h')and A>=5 and A<=9
elseif z=='track'then return a.winter()and o~='a'elseif z=='swim'then return i8(j)and A>=6 and A<=8
elseif z=='view'then return o=='h'or o=='H'or o=='m'elseif z=='hay'then return o=='a'and A>=6 and A<=9 end
return true
end
zOo[38]=function(r)local F={}if J.owner(r.at)then return F end
for g=1,ni.n do
local u=ni:get(g)if#F<3 and ax(u[1],r.at)then F[#F+1]=g end
end
return F
end
zOo[39]=function(g)local r,q=bh(),a.st
if not r or r.ev then return false end
local b,u=q.hero,ni:get(g)if J.owner(r.at)or not ax(u[1],r.at)then return false end
if r.did[u[1]]==q.day then return aJ(d(-9002))end
if q.min+u[3]>a.DAY then return aJ(d(-9003))end
if b.energy-u[4]<5 then return aJ(d(-8794))end
r.did[u[1]]=q.day
q.min=q.min+u[3]E.fx({energy=-u[4],food=-(u[3]//40)})local n,a9,a4=1,nil,nil
if u[5]then
local o={}for i,e in pairs(u[5])do o[i]=e end
n,a9,a4=U.roll(o,'wild'..u[1])else U.learn('surv',1)end
local iM,sH=n>=0 and u[6]or u[7],n>=0 and u[8]or u[9]
local ar={}for i,e in pairs(iM)do ar[i]=n==2 and i=='stock'and e*3//2 or e end
local l=G(sH[hu(u[1]..(n>=0 and''or'0'),#sH)])local p,dQ
if u[1]=='look'then p,dQ=kZ(r.at)end
if p then r.to=p;l=a.F(d(-9004),G(Dz[dQ]))end
if n==-2 and u[1]=='mush'then
ar={health=-8,mood=-4}l=d(-9005)end
local b8=a.Self.words(a.Self.apply(ar,{unit=a.px(40),why='road',from='folk'}))
a.note(l..(b8~=''and' '..b8 or''))return true
end
zOo[40]=function(u,j,gU)local Cr,o=a.winter(),J.raw(j)local gF=u[1]if(gF:find('n',1,true)~=nil)~=gU or gF:find('i',1,true)and not Cr or gF:find('s',1,true)and Cr then return false end
local dx=gF:gsub('[nis]','')if dx==''or dx=='*'then return true end
return dx:find(o,1,true)~=nil or dx:find('w',1,true)~=nil and i8(j)end
zOo[41]=function(j,gU)local e,O=nK(),{}for g=1,ma.n do
local Z=e.ev[g]if not(Z and a.st.day-Z<672)and gy(ma:get(g),j,gU)then O[#O+1]=g end
end
return#O>0 and O[a.rnd(#O)]or nil
end
zOo[42]=function(r,gU)local g=aT.pick(r.at,gU)if not g then return end
r.ev,r.q=g,0
nK().ev[g]=a.st.day
end
zOo[43]=function(g)local r,b=bh(),a.st.hero
if not r or not r.ev then return end
local D=ma:get(r.ev)[g+2]
local h=D[2]if(h.c or 0)<0 and b.cash<-h.c*aM.RATE then return aJ(d(-8805))end
if(h.r or 0)<0 and b.stock<1 then return aJ(d(-8806))end
local dS=not D[4]or a.rnd(100)<=a.clamp(D[4][2]+E.q(D[4][1])*8,8,95)
if not dS then h=D[5]end
r.ev=nil
a.note(G(dS and D[3]or D[6])..aM.apply(r,h)..aM.tally(h))end
zOo[44]=function(j)local al,k
for B,o in ipairs(E.town().cells)do local v=J.dist(j,o);if not k or v<k then al,k=o,v end end
return al,k
end
zOo[45]=function(as)local q,b=a.st,a.st.hero
if q.way or b.dead or b.jail or b.army then return false end
if b.ill and b.ill.sev>=2 then return aJ(d(-9114))end
local aO=cb(as)if not aT.path(aO,as)then return aJ(d(-9115))end
q.way={m='wild',at=aO,to=as,road=0,q=0,n=0,did={}}s.home('way')return true
end
zOo[46]=function(j)local r=bh()if not r or r.ev then return end
if j==r.at then r.to=j;a.said=nil;return end
if not aT.path(r.at,j)then return aJ(J.nat(j)~=J.nat(r.at)and d(-9116)or d(-9115))end
r.to=j;a.said=nil
end
zOo[47]=function()local r=bh()if not r or r.ev then return end
r.to=cb(r.at)aT.walk()end
zOo[48]=function(r,dN)local q=a.st
q.way=nil
if r.n>0 then a.Press.note('life',{'2ET','2ET'},0,r.n)end
aM.lookAt()a.save()s.home('place')if dN then a.note(dN)end
end
zOo[49]=function(r,af)local q,b,cY=a.st,a.st.hero,af[1]local o=J.raw(cY)local aF=ao(r.at,cY)*aM.SLOW[hx(cY)]//100
local u=E.tire((o=='h'or o=='H'or o=='m'or hx(cY)==4)and 4 or 3,true)
if q.min+aF>a.DAY then return aJ(d(-9118))end
if b.energy-u<5 then return aJ(d(-8794))end
local yZ=J.river(r.at,cY)and not J.net().road[J.ekey(r.at,cY)]
r.at,r.road,q.min,b.energy=cY,r.road+aF,q.min+aF,b.energy-u
E.fx({food=-(aF//40),clean=yZ and 8 or-1})table.remove(af,1)local z=J.owner(cY)if z and(z~=b.town or#af==0)then
if z~=b.town then aM.arrive(z,'foot')end
gN(r)return false
end
local g=not z and aT.spot(cY)if g and not nK().found[cY]then
nK().found[cY]=q.day
local l=ny:get(g)a.Press.note('life',{'2EV','2EV'},0,aT.spotName(g))r.to=cY
a.note(G(l[2])..'. '..G(l[3])..' '..a.Self.words(a.Self.apply(l[4],{unit=a.px(40),why='road',from='world'})))
return false
end
r.q=r.q+1
if not z and#af>0 and a.rnd(100)<=r.q*10 then zZ(r,false);if r.ev then return false end end
if yZ then a.note(d(-9120))end
return#af>0
end
zOo[50]=function()local r=bh()if not r or r.ev then return end
local af=table.move(aT.path(r.at,r.to)or{},1,99,1,{})if#af==0 then return end
a.said=nil
for B=1,40 do if not bL(r,af)then break end end
end
zOo[51]=function()local r=bh();if r and J.owner(r.at)then gN(r)end end
zOo[52]=function()local r=bh()if r and r.did.rest==a.st.day then return aJ(d(-9121))end
local b1=a.st.min
aM.rest()if r and a.st.min>b1 then r.did.rest=a.st.day end
end
zOo[53]=function()local r,q=bh(),a.st
if not r then return end
if r.ev then return aJ(d(-9126))end
if J.owner(r.at)then return aT.stay()end
local b,g=q.hero,ld(r.at)local oE=b.things and b.things[7]E.night((g or oE)and'friend'or'street')if b.dead then a.forget();s.home('dead');return end
r.n=r.n+1
U.learn('surv',1)if b.ill and b.ill.sev>=2 then a.note(d(-9127))
else
if a.rnd(100)<=45 then zZ(r,true)end
a.note(g and a.F(d(-9128),aT.spotName(g))or oE and G(w5[hu('night',#w5)])or d(-8814))
end
a.save()end
zOo[54]=function(F,l,f9)for B,L in ipairs(s.wrap(l,16,448))do if#F<f9 then F[#F+1]=L end end end
zOo[55]=function(j)local z=J.owner(j)if z then return y.name(a.st.towns[z])end
local g=aT.found(j)return g and aT.spotName(g)or G(nt[J.raw(j)]or nt.p)
end
zOo[56]=function(t)local q,b,r=a.st,a.st.hero,bh()I.big,I.center,I.pin,I.sel=false,r.at,r.at,r.to~=r.at and r.to or nil
I.quick=not I.layered()local Y,be=pcall(I.draw,t)I.quick=false
if not Y then error(be,0)end
if not r.ev then s.hit(0,82,480,344,function(h,m)local j=I.hexAt(h,m);if j then aT.aim(j)end end)end
s.paper(0,428,480,277);s.fill(0,428,480,3)local aH=J.owner(r.at)local oE=b.things and b.things[7]s.bold(16,434,s.pick(448,18,aT.name(r.at)..' · '..G(aM.SKY[hx(r.at)])),18)s.text(16,456,s.pick(448,15,d(-9129)..b.stock..' · '..(oE and d(-9130)or d(-9131))..' · '..d(-9132)..a.F(d(-9133),aT.far(r.at)*J.KM),
d(-9129)..b.stock..' · '..(oE and d(-9130)or d(-9131))),15)t:line(14,476,466,476)local F={}if r.ev then
local u=ma:get(r.ev)if a.said then ce(F,a.said,2)end
ce(F,G(u[2]),6)for g=1,#F do s.text(16,481+(g-1)*20,F[g],16)end
for g=1,2 do s.btn(8,700-(3-g)*48,464,42,G(u[g+2][1]),function()aT.answer(g)end)end
return
end
if a.said then ce(F,a.said,4)else
ce(F,aH and d(-9134)
or d(-9135),3)if not oE and not ld(r.at)then ce(F,d(-9136),4)end
end
for g=1,#F do s.text(16,481+(g-1)*18,F[g],16)end
local af,aF=aT.path(r.at,r.to)local cW=af and#af>0
s.btn(8,556,304,46,cW and s.pick(290,16,a.F(d(-9137),aT.name(r.to),a.span(aF)),d(-9138)..a.span(aF))or d(-9139),cW and aT.walk or function()end,cW)
s.btn(316,556,156,46,aH and d(-1537)or d(-9140),aH and aT.stay or aT.back)if aH then return end
local aC={}for B,g in ipairs(aT.acts(r))do aC[#aC+1]={G(ni:get(g)[2]),function()aT.act(g)end}end
while#aC<3 do aC[#aC+1]=false end
aC[4],aC[5]={d(-9141),aT.rest},{d(-8885),aT.night}
aC[6]={d(-9142),s.link('wild')}for g,e in ipairs(aC)do if e then s.btn(8+(g-1)%3*156,606+(g-1)//3*49,152,45,e[1],e[2])end end
end
zOo[57]=function(...)if bh()then return{{'img',0,hQ}}end
return jL(...)end
zOo[58]=function()
local e={{'h',d(-9143)}}local bO,q={},a.st
for j,_ in pairs(q.wild and q.wild.found or{})do bO[#bO+1]={_,j}end
table.sort(bO,function(h,m)if h[1]~=m[1]then return h[1]<m[1]end return h[2]<m[2]end)if#bO==0 then e[2]={'t',d(-9144)}end
for B,n in ipairs(bO)do
local g=aT.spot(n[2])if g then
local l=ny:get(g)e[#e+1]={'s',G(l[2])..' · '..a.st.y0+n[1]//336 ..(l[5]and' · '..d(-9145)or'')}end
end
e[#e+1]={'gap',8}e[#e+1]={'t',d(-9146)}e[#e+1]={'t',d(-9147)}
return e
end
end
do
local Am,E,G,G0,P,S,T,V,_,a,aJ,aQ,ad,ag,ai,ak,b0,bs,cT,d,dI,ds,e3,fw,g0,kX,kz,l6,mn,qO,rm,rn,s=Sim.coldEnv[7468]()
zOo[59]=function(f)local mW=S().pp;for j=#mW,1,-1 do if mW[j]==f then table.remove(mW,j)end end end
zOo[60]=function()local b=S();return b.home and b.home.own and b.home.town==b.town and b.home.plot end
zOo[61]=function(k)return a.F(d(-256),a.money(k))end
zOo[62]=function(u,k)u.h=V(u.h+k,0,100);return k<0 and d(-9593)or d(-9594)end
zOo[63]=function(k_,f)
local c=l6()local u=c.e
u.h=0;rm(k_ and'kin'or'peace');c.ea=_()+200
E.fx({mood=20})if f then
f.rel,f.last=P(f.rel,50),_()cT(k_ and{'2M3','2M3'}or{'2M4','2M4'},f)
end
return d(-9605)end
zOo[64]=function(q)local c=l6()c.e.st,c.en=q,_()+1500+ai(1200)if q=='dead'or q=='shot'then c.e.over=a.year();local f=g0('e');if f then kX(f)end end
end
zOo[65]=function()local c=l6()local x,f=c.f,g0('f')x.st,x.over,c.fn='dead',a.year(),_()+1100+ai(700)bs(x,{'2M6','2M6'})if f then cT({'2M7','2M7'},f);kX(f)end
end
zOo[66]=function(ax,h,z,k,ap)if z~=h.last and(h.used[z]or 0)<ap then for B=1,k do ax[#ax+1]=z end end end
zOo[67]=function(u,b)local ax,j,g={},e3()ad(ax,u,10,1,3)if b.mayor then ad(ax,u,19,3,3)elseif b.job then ad(ax,u,11,1,3)end
local ae=j or Am()if u.p=='law'then ad(ax,u,13,2,3);if u.r>=2 then ad(ax,u,12,3,3)end
elseif u.p=='trade'then if j then if g.cat=='trade'then ad(ax,u,14,3,3)end;ad(ax,u,15,2,3)elseif b.job and not b.mayor and u.r>=3 then ad(ax,u,16,3,3)end
elseif u.p=='power'then if ae then ad(ax,u,17,3,3)end
else ad(ax,u,20,3,3);if ae and u.h>=55 then ad(ax,u,21,2,3)end end
return ax
end
zOo[68]=function()local q=a.st
local b,c=q.hero,q.ties
if not b or b.dead or not c then return end
for B,g in ipairs{'e','f'}do
local h,f=c[g],g0(g)if h and h.st~='dead'and h.st~='shot'then
local i,dJ=qO(h),g=='e'if f then f.age=i end
local eF=mn(h,f)
if not f and(dJ or not h.st)or i>57 and ai(1000)<=(i-56)*(dJ and 13 or 11)then
if dJ then
local Fi=not h.st
if f then cT({'2MG','2MG'},f)end
rm('dead')if Fi then eF.m=b0(h);aQ(27,eF)end
elseif not h.st and f and f.town==b.town and f.rel>=45 and not b.jail and aQ(42,eF)then
else
local b1=h.st
rn()if not b1 then aQ(43,eF)end
end
elseif not h.st and(h.away or 0)<=q.day then
if h.r<4 and ai(100)<=(dJ and 30 or 16)then
h.r=h.r+1
if dJ and h.r>(h.top or 1)then h.top,h.news=h.r,1 end
bs(h,b0(h))if f then T(f,h.p or h.k);cT({'2MH','2MH'},f,b0(h))end
elseif h.r>1 and ai(100)<=(dJ and 12 or 7)then h.r=h.r-1;if dJ then h.weak=1 else bs(h,{'2MI','2MI'})end end
if dJ then h.h=P(0,h.h-1)elseif f then
if f.rel>12 and f.rel<28 then cT({'2MJ','2MJ'},f)end
if f.rel<=12 then
h.st,c.fn='lost',q.day+1000+ai(1200)bs(h,{'2MK','2MK'})cT({'2ML','2ML'},f)end
end
end
end
end
end
zOo[69]=function(c,j)local m=kz(c,j)local q=a.st
local v=q and q.ties and q.ties.deal
if v and m>0 and v[1]==c.id and q.day<v[3]and c.plots[j]>>16&3==2 and ag.list[c.plots[j]&63].cap==0 then m=m*v[2]//100 end
return m
end
zOo[70]=function(...)local aD=G0(...)local c=a.st.ties
local u,x=c and fw(c.e),c and fw(c.f)local lK,j8=u and g0('e'),x and g0('f')local k=(lK and u.p=='law'and u.r>=3 and 125 or 100)*(j8 and x.k=='bar'and x.r>=2 and j8.rel>=35 and 96-x.r*3 or 100)//100
if k~=100 and not aD.tie then
aD.tie,aD.days,aD.fine=1,aD.days*k//100,aD.fine*k//100
cT(k>100 and{'2MM','2MM'}or{'2MN','2MN'},k>100 and lK or j8)
end
return aD
end
zOo[71]=function(g,j,i,ao)local b,q=S(),a.st
local h=q.ties[g]local D=ak:get(g=='e'and 28 or 45)[j]if ao>0 then a.pay('hero',{b.town,'folk'},ao,'tie')end
local n=dI(D,i,g=='e')if not n then return end
q.min,h.did=q.min+120,q.day
a.note(n)a.Press.note('life',g=='e'and{'2MO','2MO'}or{'2MP','2MP'},0,D[1]or ak:get(46)[h.k][1])
if b.dead then a.forget();s.home('dead')end
end
zOo[72]=function(e,f)
local c=a.st.ties
local h=f.lt and c and c[f.lt]if not h then return end
e[#e+1]={'s',a.cap(G(b0(h)))..' · '..ds(h,f)}e[#e+1]={'b',f.lt=='e'and d(-9649)or d(-9650),function()s.go(f.lt=='e'and'foe'or'friend')end}
end
zOo[73]=function()local q=a.st
local c=q and q.ties
if not c then return nil end
local O,fe,x,u,j8,lK={},a.ru,fw(c.f),c.e,g0('f'),g0('e')local r={x and j8 and j8.rel>=55 and{'2Mp','2Mp'},
u and lK and(u.st and{'2Mq','2Mq'}or{'2Mr','2Mr'})}
for j=1,2 do
if r[j]then
local bN={}bN[1]=aJ(r[j],j==1 and j8 or lK);bN[2]=bN[1]O[#O+1]=bN
end
end
return O[1]and O or nil
end
end
do
local DT,E,G,Gk,J,M,P,Q,R,S,V,a,a3,aJ,aj,ak,ar,bG,bU,bs,by,cE,cW,d,dv,jS,kj,nE,nm,pM,pc,rD,rR,s,tA,tB,tW,um,ur,vc,y,ys,zX,zZz=Sim.coldEnv[7469]()
zOo[74]=function(bN,...)if a.Press then a.Press.note('life',bN,0,...)else a.news(bN,0,...)end end
zOo[75]=function(c)return(a.st.nn or 1)>1 and J.NATIONS[(J.natOf(c)+a.st.seed)%#J.NATIONS+1]end
zOo[76]=function(l,h,m,r,d0,ap)for j,L in ipairs(s.wrap(l,d0,r))do if j<=ap then s.text(h,m,L,d0);m=m+d0+4 end end
return m
end
zOo[77]=function()local b=S()local A=dv().m
return A.mayor and 1 or A.opus and 2 or(A.top or 0)>=50000*R and 3 or(A.cell or 0)>=52 and 4
or(A.fame or 0)>=60 and 5 or b.cash+b.bank<40*R and not(b.home and b.home.own)and 6 or 7
end
zOo[78]=function()local q,b,H=a.st,S(),dv()local A=H.m
local ap,k=P(1,P(A.top or 0,b.cash+b.bank)//R),0
while ap>1 do ap=ap//2;k=k+1 end
k=M(20,b.dead.age//4)+M(15,k*9//10)+M(12,P(A.fame or 0,ur(b))//8)+(A.opus and 10 or 0)+(A.mayor and 8 or 0)+M(9,(q.fam and#q.fam.kids or 0)*3)+(H.ds==2 and 6 or 0)+bU(H.ad)*2-M(15,(A.cell or 0)//26)ap=0
for B,f in ipairs(b.pp)do
if f.mate and f.mate>=2 then k=k+5 elseif not f.kin and f.rel>=70 then ap=6 end
end
return V(k+ap,1,100)end
zOo[79]=function(k)return k>=85 and d(-9973)or k>=65 and d(-9974)
or k>=45 and d(-9975)or k>=25 and d(-9976)or d(-9977)end
zOo[80]=function(gh,aH,bn,a5)return a.cap(G(E.CAUSE[gh]or E.CAUSE.ill))..', '..G(aH)..(bn and' ('..G(bn)..')'or'')..', '..a.years(a5)
end
zOo[81]=function(ap)local v,F=a.st.diary or{},{}local al=a.Bio and a.Bio.miles(ap)or{}ap=ap-#al
for j=#v,1,-1 do
local u=v[j]if#F>=ap then break end
if u[2]=="life"and not u[4]then
local fe,e9=a.Press.line(u,true),a.Press.line(u,false)if#fe<170 and not fe:find('^Новый год')and not e9:find('^New year')then table.insert(F,1,{a.st.y0+u[1]//336,fe,e9})end
end
end
for j=#F,1,-1 do table.insert(al,F[j])end
table.sort(al,function(i,e)return i[1]<e[1]end)return al
end
zOo[82]=function()local q,b,H=a.st,S(),dv()local v=b.dead
if not v or v.rec then return end
v.rec,H.k0,v.sc,v.came=true,Q(),bG(),1+(q.fam and#q.fam.kids+#(q.fam.gk or{})or 0)+P(0,b.fame and b.fame[v.town]or 0)*4
for B,f in ipairs(b.pp)do if f.rel>=30 then v.came=v.came+1 end end
if H.dk and not H.ds then H.ds=1 end
local c,da,L=q.towns[v.town],q.y0+v.day//336,rD()L[#L+1]={n=pM(b),f=b.sex==2,b=da-v.age,d=da,a=v.age,k=H.k0,ca=v.cause,sc=v.sc,c=y.pair(c),
l=vc(c),w=H.m.opus,x=kj(3)}if#L>24 then table.remove(L,1)end
a.keepFile('simhall.txt',a.dump(L))end
zOo[83]=function(g,b,ch)if g=='days'then return ch elseif g=='mayor'then return b.mayor and 1 or 0 elseif g=='cash'then return b.cash
elseif g=='money'then return b.cash+b.bank elseif g=='seen'then return bU(b.seen)elseif g=='kids'or g=='grown'then
ch=0
for B,o in ipairs(a.st.fam and a.st.fam.kids or{})do if g=='kids'or a.st.day-o.b>=18*336 then ch=ch+1 end end
return ch
elseif g=='skill'then return b.skill elseif g=='edu'then return b.edu elseif g=='tier'then return b.mayor and 4 or b.job and b.job.tier or 0
elseif g=='fame'then return ur(b)elseif g=='home'then return b.home and b.home.own and 1 or 0 end
return E.age()end
zOo[84]=function(H,b)local v=ak:get(22)[H.dk]
local g,ch,dL=v[1],a.st.day-H.dd,v[6]or 0
if g=='pure'and b.jail or g=='home'and b.town~=H.dc or g=='free'and b.job then return false end
if zX(v[4],b,ch)>=(g=='road'and H.dn or v[5])then return true end
if dL<0 and ch>-dL or dL>0 and E.age()>=dL then return false end
end
zOo[85]=function(j)local q,b,H=a.st,S(),dv()if not ys(H)then return end
H.dk,H.dd,H.dc,H.dn=j,q.day,b.town,M(12,P(3,#q.towns-1))local v=ak:get(22)[j]if j==1 then
a.pay('hero',{b.town,'folk'},b.cash,'gift');a.pay('bank',{b.town,'folk'},b.bank,'gift')
end
bs({'2Rw','2Rw'},v[2],{cE(v[3][1]),cE(v[3][2])})a.save()end
zOo[86]=function(z)for B,i in ipairs(ak:get(23))do if i[1]==z then return i end end end
zOo[87]=function(i,H,b)return not(i[1]=='clean'and H.dirty)and M(100,zX(i[5],b)*100//i[6])or 0 end
zOo[88]=function(i)local H=dv()if#H.al>=3 or S().dead then return end
if tA(i,H,S())>=100 then a.note(d(-9987));return end
H.al[#H.al+1]=i[1]bs({'2S4','2S4'},i[2],tB(i))a.save()end
zOo[89]=function()local q=a.st
local b=q and q.hero
local aG=pc()local v=b and b.dead
if not v then return aG end
local c,da=q.towns[v.town],q.y0+v.day//336
local e={{'h',d(-1002)},{'h',E.name()},{'t',(da-v.age)..' — '..da..'. '..um(v.cause,y.pair(c),vc(c),v.age)..'.'},
{'t',d(-10006)..a.money(b.cash+b.bank)..'.'},{'gap',8}}e[#e+1]={'b',d(-10007),cW('mortality')}for j=1,#aG-1 do if aG[j][1]=='b'then e[#e+1]=aG[j]end end
e[#e+1]={'g',{d(-10008),cW('obit')},{d(-10009),rR(2)},
{d(-10010),function()s.home('start');s.go('creator')end},{d(-10011),function()s.home('start')end}}return e
end
zOo[90]=function(u)return V(S().cash//1000*u[2],u[3]*R,u[4]*R)end
zOo[91]=function(w,i,t)return(G(w):gsub('{([nmg])}',function(g)if g=='n'then return G(i.n)elseif g=='g'then return t or''end
return i.w and G(i.w)or i.sr and d(-10012)or a.money(i.v or 0)end):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1'))
end
zOo[92]=function(u,i)local b,H,A=S(),dv(),u.m
a.Self.apply(u,{as={st='_',m='_',cash='_'},why='ill',floor=12})H.hon=V(H.hon+(u.hon or 0),-100,100)H.relic=u.relic or H.relic
if u.st then b.stats=b.stats or{4,4,4,4,4,4};b.stats[u.st]=b.stats[u.st]+1 end
if u.will then H.will={k=u.will,n=u.will=='rich'and i.v or 50,by=a.year()+10}end
if not A then return end
local g=A[1]local k=g=='g'and(A[2]+a.rnd(A[3]))*R or g=='v'and i.v or a3(A)if g=='f'and b.cash<k then return end
if g=='l'or g=='f'then
k=M(k,b.cash)a.pay('hero',{b.town,'folk'},k,'legacy')
else a.pay('world','hero',k,'legacy')end
return a.money(k)end
zOo[93]=function(i,D)local b=S()if D.pay then
if b.cash<i.v then a.note(a.F(d(-256),a.money(i.v)));return false end
a.pay('hero',{b.town,'biz'},i.v,'legacy')
end
local n=D.try and(a.rnd(100)<=V(D.try[2]+(b.stats and b.stats[D.try[1]]or 4)*6,8,93)and D.ok or D.no)or D.luck and(a.rnd(100)<=D.luck and D.ok or D.no)or D
local t=ar(D,i)if n~=D then t=ar(n,i)or t end
return aJ(n.x,i,t)end
zOo[94]=function(B,g)local i=g=='o'and a.st.scenes[1].a
local D={}for j,p in ipairs(i and ak:get(i.i).o or D)do D[j]={function()return aJ(p.l,i)end,function()return tW(i,p)end}end
return i and D
end
zOo[95]=function(z,i)i.i=31+#jS:sub(1,jS:find(z,1,true)):gsub('%S+','')return aj.push(z,i)end
zOo[96]=function(cm,da,gE)local r=nm.world
nm.world=nil
local le=r and r.y0==da and r.nn==gE
if le then J.size(r.sz)end
return Gk(le and r.seed or cm,da,gE)end
zOo[97]=function(j)local q=a.st
local aG=q.hero
local v=aG.dead
zZz.uK1=true
local n=by(j)zZz.uK1=nil
if not(n and v)then return n end
local H,b=dv(),S()local da,g=q.y0+v.day//336,H.k0 or 7
H.heads[#H.heads+1]={n=pM(aG),f=aG.sex==2,b=da-v.age,d=da,age=M(70,v.age),look=aG.look,k=g,w=H.m.opus}
if#H.heads>8 then table.remove(H.heads,1)end
H.hon=V(H.hon+DT[g],-100,100)a.Self.fame(b.town,H.hon//4)b.stats=b.stats or{4,4,4,4,4,4}if H.hon>=50 or H.hon<=-50 then b.stats[H.hon>0 and 5 or 1]=M(10,b.stats[H.hon>0 and 5 or 1]+1)end
for B,z in ipairs(H.al)do
local i=H.ad[z]and nE(z)if i then
b.stats[i[4]]=M(10,b.stats[i[4]]+1)bs({'2Sb','2Sb'},E.STATS[i[4]][1],i[2])end
end
H.m,H.will,H.k0,H.al,H.ad,H.dirty,H.dk,H.ds,H.due,H.r2={},nil,nil,{},{},nil,nil,nil,q.day+5,q.day+60
a.save()return true
end
zOo[98]=function(u)return um(u.ca,u.c,u.l,u.a)end
zOo[99]=function(u)
local U=a.Create
nm.world,U.year,U.nations,U.code=u,u.y0,u.nn,''s.home('start');s.go('creator')end
zOo[100]=function(g,b)local k=0
for B,f in ipairs(b.pp)do if f.mate then k=9 elseif not f.kin then k=k+1 end end
return({b.home,b.job or b.mayor,b.shifts>=6,b.cash+b.bank>=50*R,b.edu>=2 or b.learnt>0,k>=2,k>=9 or#dv().al>=3 or b.home and b.home.own})[g]
end
end
Sim.ov=zOo error('',0)
