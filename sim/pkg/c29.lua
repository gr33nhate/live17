local zOo={}
do
local BG,B_,Ck,DM,Dy,E,En,FE,G,I,IG,Ih,J,M,N,R,V,X,a,aJ,aN,bn,bp,cG,cg,d,d5,dC,dG,dM,df,hA,hP,hU,hl,hx,il,kB,lv,mg,nF,pJ,pN,q4,qY,s,sM,sa,uz,wg,wm,y,y_,zU,zZz=Sim.coldEnv[7467]()
zOo[1]=function(r)local o=J.raw(hP(r)[5][r.i+r.d])local k=X(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)
return k,k>=65 and d(-8799)or k>=42 and d(-8800)
or d(-8801)end
zOo[2]=function(r,g)local q,b=a.st,a.st.hero
local n=hP(r)local cY=n[5][r.i+r.d]local bq,bm=J.nat(cY),r.d==1 and n[2]or n[1]
if g==3 then return Ck(r)end
r.ev=nil
if g==1 then
q.min=M(a.DAY-1,q.min+15)if lv(bq)then return kB(bq,bm)end
r.pass=cY
return a.note(a.F(d(-8802),J.natName(bq)))
end
q.min=M(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=BG(r)then
r.pass=cY
return a.note(d(-8803))
end
if lv(bq)then return kB(bq,bm)end
local ec=M(b.cash,5*R)if ec>0 then a.pay('hero',{bm,'gov'},ec,'fine')end
r.pass=cY
a.note(a.F(d(-8804),a.money(ec)))
end
zOo[3]=function(g)local r,b=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return q4(r,g)end
local D=mg:get(r.ev)[g+1]local h=D[2]if(h.c or 0)<0 and b.cash<-h.c*R then return aJ(d(-8805))end
if(h.r or 0)<0 and b.stock<1 then return aJ(d(-8806))end
local dZ=not D[4]or a.rnd(100)<=X(D[4][2]+E.q(D[4][1])*8,8,95)if not dZ then h=D[5]end
r.ev=nil
a.note(G(dZ and D[3]or D[6])..dM(r,h)..B_(h))
end
zOo[4]=function()local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
if q.min>=900 then return aJ(d(-8807))end
if b.energy>=96 and b.food>60 then return aJ(d(-8808))end
local tJ=b.food<70 and b.stock>0
if tJ then b.stock=b.stock-1 end
q.min=q.min+60
E.fx({energy=9,food=tJ and 40 or 0,mood=1})a.note(tJ and d(-8809)or d(-8810))
end
zOo[5]=function()local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
local w=r.m=='ride'and il()local l
if pJ(r)and V.run(V.by.sleep_inn)then l=d(-8811)elseif w and w.kind=='car'then E.night('friend');l=d(-8812)
elseif b.things and b.things[7]then E.night('friend');l=d(-8813)else E.night('street');l=d(-8814)end
if b.dead then a.forget();s.home('dead');return end
r.q=M(r.q+2,6)if b.ill and b.ill.sev>=2 then l=d(-8815)end
a.save()a.note(l)end
zOo[6]=function()
local b,w,c=a.st.hero,il(),E.town()if not w then return end
local r=a.st.way
local aH=not r or pJ(r)local B0=w.tank or 20
if w.kind=='car'and(w.fuel or 0)<B0 then
if not aH then return aJ(d(-8816))end
if b.cash<5*R then return aJ(cG(d(-8817)))end
a.pay('hero',{c.id,'biz'},5*R,'fuel');w.fuel=B0
elseif w.cond>=9 then return aJ(d(-8818))elseif b.things and(b.things[9]or 0)>0 then b.things[9]=b.things[9]>1 and b.things[9]-1 or nil;w.cond=M(10,w.cond+4)
elseif not aH then return aJ(d(-8819))else
local k=a.Things and a.Things.fixCost and a.Things.fixCost()or 14*R
if b.cash<k then return aJ(d(-8820)..a.money(k))end
a.pay('hero',{c.id,'biz'},k,'repair');w.cond=M(10,w.cond+4)end
a.note(d(-8821))end
zOo[7]=function()local r=a.st.way
if not r then return end
for B=1,40 do
if not aN.go(r.sp)or a.st.way~=r or r.ev or a.said or pJ(r)or hA(r,r.i+r.d)~=hA(r)then break end
end
end
zOo[8]=function(o,as)local F,Z={},as
while Z~=o.from do local n=o.prev[Z];table.insert(F,1,n);Z=n[1]==Z and n[2]or n[1]end
return F
end
zOo[9]=function(c,Q)local dK=Q and a.K.by[Q]for j=1,#c.plots do
local f=c.plots[j]if dK and y.kindOf(f)==dK and y.isOpen(c,j)then
local D=y.ownerOf(f)
return D==2 and'hero'or{c.id,D==1 and'gov'or'biz'}end
end
return{c.id,'gov'}end
zOo[10]=function(as,aF,hw,z,lf,gB)local q,b=a.st,a.st.hero
local aQ,pP=b.town,q.min
local bq,c0,k=J.natOf(E.town()),nil,1
if gB then
for B,n in ipairs(gB)do
local cc=n[1]==b.town and n[2]or n[1]local r1=J.natOf(q.towns[cc])qY(cc,z)k=k+#n[5]-1
if r1~=bq and lv(r1)then c0=r1;break end
bq=r1
end
else
b.town=as;b.seen[as]=true
k=J.dist(q.towns[aQ].cells[1],q.towns[as].cells[1])+1
if J.natOf(q.towns[as])~=bq and lv(J.natOf(q.towns[as]))then c0=J.natOf(q.towns[as])end
end
b.energy=N(0,b.energy-hw)E.fx({food=-(aF//40)})if pP+aF>a.DAY then
E.night('inn')if b.dead then a.forget();s.home('dead');return end
q.min=X(pP+aF-a.DAY,0,a.DAY-60)else q.min=pP+aF end
if c0 then return kB(c0,b.town)end
pN()
if k>=3 then zZz.f70={st=q,m=lf,legs=gB,from=aQ,to=b.town,n=k,at=1,step=(k+13)//14,t0=pP,t1=pP+aF,nat=J.natOf(q.towns[aQ])}end
a.save()s.home('place')if b.prom then a.Secret.arrival()end
a.note(a.F(d(-674),y.name(E.town()),a.span(aF)))
end
zOo[11]=function(as,aF,hw,lf)if bn()or not df().km[as]or as==a.st.hero.town then return false end
wg(as,aF,hw or 0,lf or'bus',lf or'bus',zU(df(),as))return true
end
zOo[12]=function(g,as)local q,b=a.st,a.st.hero
if bn()then return end
if E.held(b)then return aJ(E.held(b))end
local dB,aF,hX=sM(g,as)if not dB or hX<=0 then return aJ(d(-8830))end
local gV=q.min+aF>a.DAY
if gV and(g==4 or aF>a.DAY)then return aJ(d(-672))end
if gV then dB=dB+4*R end
if b.cash<dB then return aJ(d(-8831))end
local hw=E.tire(X(aF//60,2,16))if b.energy<hw then return aJ(d(-673))end
if g==4 and a.rnd(100)<=10 then
q.min=M(a.DAY-1,q.min+60)return aJ(d(-8832))end
local bA=Ih(E.town(),nF[g][2])if bA~='hero'then a.pay('hero',bA,dB,'fare')end
wg(as,aF,hw,nF[g][1],nF[g][4],g<=2 and zU(df(g==2),as)or nil)end
zOo[13]=function(as)local q,b=a.st,a.st.hero
if bn()then return end
if E.held(b)then return aJ(E.held(b))end
local W,B,bH=hl(as)if not W then return end
local aF=bH[3]*(a.year()<1925 and 6 or 2)+10
if q.min+aF>a.DAY then return aJ(d(-672))end
wg(bH[1]==b.town and bH[2]or bH[1],aF,E.tire(N(1,bH[3]//10)),'cart','lorry',{bH})
end
zOo[14]=function(x,g)local q=a.st
if x.legs then
local Z,k=x.from,g-1
for B,n in ipairs(x.legs)do
local f=n[5]local zc=n[1]==Z
if k<=#f-1 then return zc and f[1+k]or f[#f-k]end
k=k-(#f-1);Z=zc and n[2]or n[1]end
return q.towns[x.to].cells[1]end
local aZ,az=J.xy(q.towns[x.from].cells[1])
local dp,dq=J.xy(q.towns[x.to].cells[1])local v=x.n-1
return J.idx((aZ*(v-g+1)+dp*(g-1)+v//2)//v,(az*(v-g+1)+dq*(g-1)+v//2)//v)end
zOo[15]=function()zZz.f70=nil
pN()s.home('place')a.Story.tick();a.Scene.tick()end
zOo[16]=function()local x=zZz.f70
if not x then return end
x.at=x.at+x.step
if x.at>=x.n then dC()end
end
zOo[17]=function(x)if x.shot then return x.shot end
local P,iy={},{}local a2,bd,aZ,az=999,999,0,0
for g=1,x.n do
P[g]=y_(x,g)local i,e=J.xy(P[g])a2,bd,aZ,az=M(a2,i),M(bd,e),N(aZ,i),N(az,e)end
local cu,bv=J.idx((a2+aZ)//2,(bd+az)//2),false
for B,o in ipairs(P)do
local h,m=I.spot(o,false,cu)
if h<40 or h>440 or m<112 or m>526 then bv=true;break end
end
for g,o in ipairs(P)do iy[g*2-1],iy[g*2]=I.spot(o,bv,cu)end
x.xy,x.shot=iy,{big=bv,center=cu,sel=a.st.towns[x.to].cells[1],from=P[1]}return x.shot
end
zOo[18]=function(x,a0,...)I.shot=IG(x)
local W,a6=pcall(a0,...)I.shot=nil
if not W then error(a6,0)end
end
zOo[19]=function()local x=bn()and zZz.f70
if not x then
local r=a.st and a.st.way
if not r or not I.layered()then return end
I.big,I.center,I.pin=false,dG(r),dG(r)local bM,hi=I.next()if bM then return bM,d(-942),hi end
return
end
if not I.able()then return end
local bM,hi
uz(x,function()bM,hi=I.next()end)if bM then return function()uz(x,bM)end,d(-942),hi end
end
zOo[20]=function(x)if x.wait or x.hand then return end
if ctx and ctx.defer_full_refresh then pcall(function()ctx:defer_full_refresh(2500)end)end
local W,n,u=pcall(function()return ctx:after(450,function()x.wait=nil
local al=s.stack[#s.stack]if zZz.f70~=x or not al or al[1]~='way'then return end
aN.tick();s.redraw()end)end)if W and n~=false and not u then x.wait=true else x.hand=true end
end
zOo[21]=function(t,g)
local aO=0
for m=100,410,g==3 and 22 or 40 do
aO=aO+1
for h=14+aO*23%46,466,(g==3 or g==4)and 116 or 58 do
if g==2 then t:line(h,m,h-6,m+13)elseif g==3 then t:line(h,m,M(474,h+70),m)elseif g==4 then t:line(h-4,m,h+4,m);t:line(h,m-4,h,m+4)else t:polyline({h-5,m+3,h,m-4,h+5,m+3,h-5,m+3})end
end
end
end
zOo[22]=function(F,l,gb)for B,L in ipairs(s.wrap(l,16,448))do if#F<gb then F[#F+1]=L end end
end
zOo[23]=function(t,lf,h,m,al)h=X(h,34,446)s.paper(h-30,m-al,60,al+16);t:rect(h-30,m-al,60,al+16);t:rect(h-29,m-al+1,58,al+14)I.pic(t,lf,h,m-2)end
zOo[24]=function(t,x)local q=a.st
local Z=M(x.at,x.n)local o=y_(x,Z)uz(x,I.draw,t)
local iy,bv=x.xy,x.shot.big
local h,m=iy[Z*2-1],iy[Z*2]for g=1,Z do
local n=bv and 2 or 4
s.paper(iy[g*2-1]-n-1,iy[g*2]-n-1,n*2+3,n*2+3)s.fill(iy[g*2-1]-n,iy[g*2]-n,n*2+1,n*2+1)end
if bv then hU(t,x.m,h,m<140 and m+28 or m-22,22)else hU(t,x.m,h,m,J.owner(o)and 46 or 22)end
s.paper(0,556,480,149);s.fill(0,556,480,3)local a3=(Z-1)*100//(x.n-1)local F8=(x.t0+(x.t1-x.t0)*a3//100)//60%16+6
local l=d(-8847)..string.format('%02d:00',F8)s.bold(16,563,y.name(q.towns[x.from])..' - '..y.name(q.towns[x.to]),18)
s.text(464-s.width(l,16),565,l,16)t:rect(16,590,448,14)if a3>0 then s.fill(19,593,442*a3//100,8)end
local g=x.m=='plane'and 5 or x.m=='sea'and 8 or 1
l=G(DM[g+a3*(g==1 and 4 or 3)//101])local bq=J.nat(o)if bq>0 and bq~=x.nat then l=a.F(d(-8848),J.natName(bq))end
local F={}cg(F,l,2)for k=1,#F do s.text(16,609+(k-1)*20,F[k],16)end
hx(x)if x.hand then s.btn(8,654,228,44,d(-8849),aN.tick)end
s.btn(x.hand and 244 or 8,654,x.hand and 228 or 464,44,d(-8850),dC)end
zOo[25]=function(t)
if zZz.f70 then return FE(t,zZz.f70)end
local q,b,r=a.st,a.st.hero,a.st.way
local o=dG(r)I.big,I.center,I.pin=false,o,o
I.quick=not I.layered()local W,a6=pcall(I.draw,t)I.quick=false
if not W then error(a6,0)end
local w=r.m=='ride'and il()local lf=w and(w.kind=='car'and'call'or'lorry')
if lf then
local h,m=I.spot(o,false,o)hU(t,lf,h,m,J.owner(o)and 46 or 22)end
if hA(r)>1 then sa(t,hA(r))end
s.paper(0,428,480,277);s.fill(0,428,480,3)local kX=w and w.kind=='car'local k=bp(r)s.bold(16,434,(w and wm(w)..': 'or d(-8851))..y.name(q.towns[r.to]),17)
local l=d(-8852)..k..' · '..k*J.KM..d(-4357)s.text(464-s.width(l,15),436,l,15)s.text(16,455,w and(kX and d(-8853)..' '..(w.fuel or 0)..'/'..(w.tank or 20)..' · 'or'')..d(-6754)..' '..w.cond..'/10'
or d(-8854)..b.stock..' · '..(b.things and b.things[7]and d(-8855)or d(-8856)),15)t:line(14,474,466,474)local F={}if r.ev then
local u=r.ev~='b'and mg:get(r.ev)local gW={}if u then
l=G(u[1])
for g=1,2 do gW[g]={cG(G(u[g+1][1])),g}end
else
local bq=J.nat(hP(r)[5][r.i+r.d])local B,gr=BG(r)l=a.F(d(-8857),J.natName(bq))
..(lv(bq)and' '..d(-8858)or'')..(w and''or' '..gr)gW[1]={d(-8859),1}if not w then gW[2]={d(-8860),2}end
gW[#gW+1]={d(-8861),3}end
cg(F,l,#gW==2 and 6 or 4)for g=1,#F do s.text(16,479+(g-1)*20,F[g],16)end
for g,D in ipairs(gW)do s.btn(8,700-(#gW-g+1)*48,464,42,D[1],function()aN.answer(D[2])end)end
return
end
if a.said then cg(F,a.said,4)end
local cY=hP(r)[5][r.i+r.d]if#F<3 then
cg(F,d(-8862)..En(r)..'.',4)local i={}local lL=J.raw(cY)if lL=='m'then i[#i+1]=d(-8863)elseif lL=='h'or lL=='H'then i[#i+1]=d(-8864)end
if lL=='f'or lL=='H'then i[#i+1]=d(-8865)end
if J.river(o,cY)then i[#i+1]=d(-8866)end
i[#i+1]=d(-8867)if J.nat(cY)~=J.nat(o)and r.pass~=cY then i[#i+1]=d(-8868)end
if q.min>=840 then i[#i+1]=d(-8869)end
if J.owner(cY)then i[#i+1]=y.name(q.towns[J.owner(cY)])end
cg(F,d(-8870)..table.concat(i,', ')..'.',4)end
local C=r.job
if C then
local A=C[2]-r.road
cg(F,A>=0 and d(-8871)..a.span(A)..d(-8872)or d(-8873)..-A,4)
elseif r.ask then cg(F,d(-8874)..G(Dy[r.ask[3]])..'.',4)end
for g=1,#F do s.text(16,477+(g-1)*18,F[g],16)end
local gc=w and{3,1,2}or{1,2}local br=w and 152 or 230
for p,g in ipairs(gc)do
local h=8+(p-1)*(br+4)local aF,u,fC=d5(r,g)
s.round(h,552,br,54);s.foot(h,552,br,54)local ab,eH=g==2 and d(-8875)or g==3 and d(-8876)or w and d(-8877)or d(-8878),fC==0 and d(-8879)or fC<=4 and d(-8880)or fC<=10 and d(-8881)or d(-8882)
if s.big()then
s.mid(h,br,553,s.pick(br-8,17,ab..' · '..a.span(aF),a.span(aF)),17,true)s.mid(h,br,577,s.pick(br-8,15,eH..d(-8883)..u,eH),15)else
s.mid(h,br,554,ab,17,true)s.mid(h,br,573,a.span(aF)..d(-8883)..u,15)
s.mid(h,br,589,eH,15)end
s.hit(h,552,br,54,function()aN.go(g)end)end
local aC={{d(-8884),aN.rest},{d(-8885),aN.night}}if w then aC[3]={kX and(w.fuel or 0)<(w.tank or 20)and d(-8886)or d(-1779),aN.service}end
aC[#aC+1]={w and d(-8887)or d(-8888),aN.onward}
local ej=(468-#aC*4)//#aC
for g,e in ipairs(aC)do s.btn(8+(g-1)*(ej+4),614,ej,38,e[1],e[2])end
local jo=r.m=='ride'and not(w and w.cond>0 and(not kX or(w.fuel or 0)>0))local GY=r.ask and 206 or 416
s.btn(8,658,GY,40,pJ(r)and d(-8889)..y.name(E.town())or jo and d(-8890)or d(-8861),aN.stop)
if r.ask then s.btn(218,658,206,40,d(-8891)..a.money(r.ask[1]),function()r.job,r.ask=r.ask,nil end)end
s.btn(428,658,44,40,'?',s.link('roadrules'))end
end
do
local Ac,DR,E,G,I,J,U,a,aJ,aN,aU,ap,ax,bM,bT,bi,bj,cg,d,ek,gP,gz,hA,hT,hx,jT,jd,k6,lj,mg,nC,nO,nm,nx,s,s9,xa,y,zZz=Sim.coldEnv[7468]()
zOo[26]=function()local r=a.st and a.st.way;return r and r.m=='wild'and r or nil end
zOo[27]=function()local q=a.st;q.wild=q.wild or{ev={},found={}};return q.wild end
zOo[28]=function(j)local h,m=J.xy(j)local n=bi(a.st.seed,a.st.day,h//4+40,m//4)%10
if n<6 then return 1 end
if a.winter()then return n<8 and 4 or n==8 and 5 or 3 end
return n<9 and 2 or 3
end
zOo[29]=function(i,e)local o=s9[J.raw(e)]local gF,cc=J.nat(i),J.nat(e)if not o or gF~=cc and gF>0 and cc>0 then return end
if J.net().road[J.ekey(i,e)]then return 75 end
return o+(J.river(i,e)and 45 or 0)end
zOo[30]=function(j)for v=1,6 do
local C=J.side(j,v)if C and(J.land(C)=='w'or J.river(j,C))then return true end
end
end
zOo[31]=function(aQ,as)if aQ==as then return{},0 end
if not s9[J.raw(as)]then return end
local am,gy,bP,al={[aQ]=0},{},{[0]={aQ}},0
local g=0
while g<=al do
local aO=bP[g]if aO then
for B,j in ipairs(aO)do
if am[j]==g then
if j==as then
local F,C={},as
while C~=aQ do table.insert(F,1,C);C=gy[C]end
return F,g*5
end
for v=1,6 do
local C=J.side(j,v)
local o=C and ap(j,C)if o then
local k=g+o//5
if not am[C]or k<am[C]then
am[C],gy[C]=k,j
bP[k]=bP[k]or{}bP[k][#bP[k]+1]=C
if k>al then al=k end
end
end
end
end
end
bP[g]=nil
end
g=g+1
end
end
zOo[32]=function(aQ,as)
if zZz.mR0.from~=aQ or zZz.mR0.to~=as or zZz.mR0.st~=a.st then
local f,k=ek(aQ,as)zZz.mR0={from=aQ,to=as,st=a.st,path=f,mins=k}end
return zZz.mR0.path,zZz.mR0.mins
end
zOo[33]=function(j)local o=J.raw(j)
if not s9[o]or J.owner(j)or bi(a.st.seed,j,911)%9>0 then return end
local k,P=nC.n,{}for g=1,k do if nC:get(g)[1]:find(o,1,true)then P[#P+1]=g end end
return P[bi(a.st.seed,j,912)%#P+1]end
zOo[34]=function(j)local e=a.st.wild;return e and e.found[j]and aU.spot(j)or nil end
zOo[35]=function(g)return G(nC:get(g)[2])end
zOo[36]=function(j)local g=aU.found(j);return g and nC:get(g)[5]and g end
zOo[37]=function(K,k)local e=nO()e.tx=e.tx or{}e.tx[K]=(e.tx[K]or a.rnd(k))%k+1
return e.tx[K]end
zOo[38]=function(j)for v=1,6 do
local C=J.side(j,v)for u=0,6 do
local p=C and(u==0 and C or J.side(C,u))if p and p~=j and aU.spot(p)and not nO().found[p]and aU.path(j,p)then return p,v end
end
end
end
zOo[39]=function(z,j)local o,A=J.raw(j),a.month()if z=='fish'then return jd(j)elseif z=='mush'then return(o=='f'or o=='H')and A>=7 and A<=10
elseif z=='berry'then return o~='a'and o~='m'and A>=6 and A<=8
elseif z=='herb'then return(o=='p'or o=='h')and A>=5 and A<=9
elseif z=='track'then return a.winter()and o~='a'elseif z=='swim'then return jd(j)and A>=6 and A<=8
elseif z=='view'then return o=='h'or o=='H'or o=='m'elseif z=='hay'then return o=='a'and A>=6 and A<=9 end
return true
end
zOo[40]=function(r)local F={}if J.owner(r.at)then return F end
for g=1,nm.n do
local u=nm:get(g)if#F<3 and ax(u[1],r.at)then F[#F+1]=g end
end
return F
end
zOo[41]=function(g)local r,q=bj(),a.st
if not r or r.ev then return false end
local b,u=q.hero,nm:get(g)if J.owner(r.at)or not ax(u[1],r.at)then return false end
if r.did[u[1]]==q.day then return aJ(d(-9002))end
if q.min+u[3]>a.DAY then return aJ(d(-9003))end
if b.energy-u[4]<5 then return aJ(d(-8794))end
r.did[u[1]]=q.day
q.min=q.min+u[3]E.fx({energy=-u[4],food=-(u[3]//40)})local n,ba,a4=1,nil,nil
if u[5]then
local o={}for i,e in pairs(u[5])do o[i]=e end
n,ba,a4=U.roll(o,'wild'..u[1])else U.learn('surv',1)end
local iP,sL=n>=0 and u[6]or u[7],n>=0 and u[8]or u[9]
local ar={}for i,e in pairs(iP)do ar[i]=n==2 and i=='stock'and e*3//2 or e end
local l=G(sL[hx(u[1]..(n>=0 and''or'0'),#sL)])local p,dU
if u[1]=='look'then p,dU=k6(r.at)end
if p then r.to=p;l=a.F(d(-9004),G(DR[dU]))end
if n==-2 and u[1]=='mush'then
ar={health=-8,mood=-4}l=d(-9005)end
local cb=a.Self.words(a.Self.apply(ar,{unit=a.px(40),why='road',from='folk'}))
a.note(l..(cb~=''and' '..cb or''))return true
end
zOo[42]=function(u,j,gV)local CH,o=a.winter(),J.raw(j)local gH=u[1]if(gH:find('n',1,true)~=nil)~=gV or gH:find('i',1,true)and not CH or gH:find('s',1,true)and CH then return false end
local dC=gH:gsub('[nis]','')if dC==''or dC=='*'then return true end
return dC:find(o,1,true)~=nil or dC:find('w',1,true)~=nil and jd(j)end
zOo[43]=function(j,gV)local e,P=nO(),{}for g=1,mg.n do
local Z=e.ev[g]if not(Z and a.st.day-Z<672)and gz(mg:get(g),j,gV)then P[#P+1]=g end
end
return#P>0 and P[a.rnd(#P)]or nil
end
zOo[44]=function(r,gV)local g=aU.pick(r.at,gV)if not g then return end
r.ev,r.q=g,0
nO().ev[g]=a.st.day
end
zOo[45]=function(g)local r,b=bj(),a.st.hero
if not r or not r.ev then return end
local D=mg:get(r.ev)[g+2]
local h=D[2]if(h.c or 0)<0 and b.cash<-h.c*aN.RATE then return aJ(d(-8805))end
if(h.r or 0)<0 and b.stock<1 then return aJ(d(-8806))end
local dZ=not D[4]or a.rnd(100)<=a.clamp(D[4][2]+E.q(D[4][1])*8,8,95)
if not dZ then h=D[5]end
r.ev=nil
a.note(G(dZ and D[3]or D[6])..aN.apply(r,h)..aN.tally(h))end
zOo[46]=function(j)local am,k
for B,o in ipairs(E.town().cells)do local v=J.dist(j,o);if not k or v<k then am,k=o,v end end
return am,k
end
zOo[47]=function(as)local q,b=a.st,a.st.hero
if q.way or b.dead or b.jail or b.army then return false end
if b.ill and b.ill.sev>=2 then return aJ(d(-9114))end
local aQ=bT(as)if not aU.path(aQ,as)then return aJ(d(-9115))end
q.way={m='wild',at=aQ,to=as,road=0,q=0,n=0,did={}}s.home('way')return true
end
zOo[48]=function(j)local r=bj()if not r or r.ev then return end
if j==r.at then r.to=j;a.said=nil;return end
if not aU.path(r.at,j)then return aJ(J.nat(j)~=J.nat(r.at)and d(-9116)or d(-9115))end
r.to=j;a.said=nil
end
zOo[49]=function()local r=bj()if not r or r.ev then return end
r.to=bT(r.at)aU.walk()end
zOo[50]=function(r,dR)local q=a.st
q.way=nil
if r.n>0 then a.Press.note('life',{'2ET','2ET'},0,r.n)end
aN.lookAt()a.save()s.home('place')if dR then a.note(dR)end
end
zOo[51]=function(r,af)local q,b,cY=a.st,a.st.hero,af[1]local o=J.raw(cY)local aF=ap(r.at,cY)*aN.SLOW[hA(cY)]//100
local u=E.tire((o=='h'or o=='H'or o=='m'or hA(cY)==4)and 4 or 3,true)
if q.min+aF>a.DAY then return aJ(d(-9118))end
if b.energy-u<5 then return aJ(d(-8794))end
local y7=J.river(r.at,cY)and not J.net().road[J.ekey(r.at,cY)]
r.at,r.road,q.min,b.energy=cY,r.road+aF,q.min+aF,b.energy-u
E.fx({food=-(aF//40),clean=y7 and 8 or-1})table.remove(af,1)local z=J.owner(cY)if z and(z~=b.town or#af==0)then
if z~=b.town then aN.arrive(z,'foot')end
gP(r)return false
end
local g=not z and aU.spot(cY)if g and not nO().found[cY]then
nO().found[cY]=q.day
local l=nC:get(g)a.Press.note('life',{'2EV','2EV'},0,aU.spotName(g))r.to=cY
a.note(G(l[2])..'. '..G(l[3])..' '..a.Self.words(a.Self.apply(l[4],{unit=a.px(40),why='road',from='world'})))
return false
end
r.q=r.q+1
if not z and#af>0 and a.rnd(100)<=r.q*10 then Ac(r,false);if r.ev then return false end end
if y7 then a.note(d(-9120))end
return#af>0
end
zOo[52]=function()local r=bj()if not r or r.ev then return end
local af=table.move(aU.path(r.at,r.to)or{},1,99,1,{})if#af==0 then return end
a.said=nil
for B=1,40 do if not bM(r,af)then break end end
end
zOo[53]=function()local r=bj();if r and J.owner(r.at)then gP(r)end end
zOo[54]=function()local r=bj()if r and r.did.rest==a.st.day then return aJ(d(-9121))end
local b4=a.st.min
aN.rest()if r and a.st.min>b4 then r.did.rest=a.st.day end
end
zOo[55]=function()local r,q=bj(),a.st
if not r then return end
if r.ev then return aJ(d(-9126))end
if J.owner(r.at)then return aU.stay()end
local b,g=q.hero,lj(r.at)local oJ=b.things and b.things[7]E.night((g or oJ)and'friend'or'street')if b.dead then a.forget();s.home('dead');return end
r.n=r.n+1
U.learn('surv',1)if b.ill and b.ill.sev>=2 then a.note(d(-9127))
else
if a.rnd(100)<=45 then Ac(r,true)end
a.note(g and a.F(d(-9128),aU.spotName(g))or oJ and G(xa[hx('night',#xa)])or d(-8814))
end
a.save()end
zOo[56]=function(F,l,gb)for B,L in ipairs(s.wrap(l,16,448))do if#F<gb then F[#F+1]=L end end end
zOo[57]=function(j)local z=J.owner(j)if z then return y.name(a.st.towns[z])end
local g=aU.found(j)return g and aU.spotName(g)or G(nx[J.raw(j)]or nx.p)
end
zOo[58]=function(t)local q,b,r=a.st,a.st.hero,bj()I.big,I.center,I.pin,I.sel=false,r.at,r.at,r.to~=r.at and r.to or nil
I.quick=not I.layered()local W,a6=pcall(I.draw,t)I.quick=false
if not W then error(a6,0)end
if not r.ev then s.hit(0,82,480,344,function(h,m)local j=I.hexAt(h,m);if j then aU.aim(j)end end)end
s.paper(0,428,480,277);s.fill(0,428,480,3)local aH=J.owner(r.at)local oJ=b.things and b.things[7]s.bold(16,434,s.pick(448,18,aU.name(r.at)..' · '..G(aN.SKY[hA(r.at)])),18)s.text(16,456,s.pick(448,15,d(-9129)..b.stock..' · '..(oJ and d(-9130)or d(-9131))..' · '..d(-9132)..a.F(d(-9133),aU.far(r.at)*J.KM),
d(-9129)..b.stock..' · '..(oJ and d(-9130)or d(-9131))),15)t:line(14,476,466,476)local F={}if r.ev then
local u=mg:get(r.ev)if a.said then cg(F,a.said,2)end
cg(F,G(u[2]),6)for g=1,#F do s.text(16,481+(g-1)*20,F[g],16)end
for g=1,2 do s.btn(8,700-(3-g)*48,464,42,G(u[g+2][1]),function()aU.answer(g)end)end
return
end
if a.said then cg(F,a.said,4)else
cg(F,aH and d(-9134)
or d(-9135),3)if not oJ and not lj(r.at)then cg(F,d(-9136),4)end
end
for g=1,#F do s.text(16,481+(g-1)*18,F[g],16)end
local af,aF=aU.path(r.at,r.to)local cW=af and#af>0
s.btn(8,556,304,46,cW and s.pick(290,16,a.F(d(-9137),aU.name(r.to),a.span(aF)),d(-9138)..a.span(aF))or d(-9139),cW and aU.walk or function()end,cW)
s.btn(316,556,156,46,aH and d(-1537)or d(-9140),aH and aU.stay or aU.back)if aH then return end
local aC={}for B,g in ipairs(aU.acts(r))do aC[#aC+1]={G(nm:get(g)[2]),function()aU.act(g)end}end
while#aC<3 do aC[#aC+1]=false end
aC[4],aC[5]={d(-9141),aU.rest},{d(-8885),aU.night}
aC[6]={d(-9142),s.link('wild')}for g,e in ipairs(aC)do if e then s.btn(8+(g-1)%3*156,606+(g-1)//3*49,152,45,e[1],e[2])end end
end
zOo[59]=function(...)if bj()then return{{'img',0,hT}}end
return jT(...)end
zOo[60]=function()
local e={{'h',d(-9143)}}local bP,q={},a.st
for j,_ in pairs(q.wild and q.wild.found or{})do bP[#bP+1]={_,j}end
table.sort(bP,function(h,m)if h[1]~=m[1]then return h[1]<m[1]end return h[2]<m[2]end)if#bP==0 then e[2]={'t',d(-9144)}end
for B,n in ipairs(bP)do
local g=aU.spot(n[2])if g then
local l=nC:get(g)e[#e+1]={'s',G(l[2])..' · '..a.st.y0+n[1]//336 ..(l[5]and' · '..d(-9145)or'')}end
end
e[#e+1]={'gap',8}e[#e+1]={'t',d(-9146)}e[#e+1]={'t',d(-9147)}
return e
end
end
do
local AB,E,G,Hk,N,S,T,X,_,a,aJ,aS,ad,ag,ai,ak,b3,bw,cT,d,dM,dw,e8,fy,g1,k4,kF,md,mt,qW,rr,rs,s=Sim.coldEnv[7469]()
zOo[61]=function(f)local m_=S().pp;for j=#m_,1,-1 do if m_[j]==f then table.remove(m_,j)end end end
zOo[62]=function()local b=S();return b.home and b.home.own and b.home.town==b.town and b.home.plot end
zOo[63]=function(k)return a.F(d(-256),a.money(k))end
zOo[64]=function(u,k)u.h=X(u.h+k,0,100);return k<0 and d(-9593)or d(-9594)end
zOo[65]=function(k7,f)
local c=md()local u=c.e
u.h=0;rr(k7 and'kin'or'peace');c.ea=_()+200
E.fx({mood=20})if f then
f.rel,f.last=N(f.rel,50),_()cT(k7 and{'2M3','2M3'}or{'2M4','2M4'},f)
end
return d(-9605)end
zOo[66]=function(q)local c=md()c.e.st,c.en=q,_()+1500+ai(1200)if q=='dead'or q=='shot'then c.e.over=a.year();local f=g1('e');if f then k4(f)end end
end
zOo[67]=function()local c=md()local x,f=c.f,g1('f')x.st,x.over,c.fn='dead',a.year(),_()+1100+ai(700)bw(x,{'2M6','2M6'})if f then cT({'2M7','2M7'},f);k4(f)end
end
zOo[68]=function(ax,h,z,k,al)if z~=h.last and(h.used[z]or 0)<al then for B=1,k do ax[#ax+1]=z end end end
zOo[69]=function(u,b)local ax,j,g={},e8()ad(ax,u,10,1,3)if b.mayor then ad(ax,u,19,3,3)elseif b.job then ad(ax,u,11,1,3)end
local ae=j or AB()if u.p=='law'then ad(ax,u,13,2,3);if u.r>=2 then ad(ax,u,12,3,3)end
elseif u.p=='trade'then if j then if g.cat=='trade'then ad(ax,u,14,3,3)end;ad(ax,u,15,2,3)elseif b.job and not b.mayor and u.r>=3 then ad(ax,u,16,3,3)end
elseif u.p=='power'then if ae then ad(ax,u,17,3,3)end
else ad(ax,u,20,3,3);if ae and u.h>=55 then ad(ax,u,21,2,3)end end
return ax
end
zOo[70]=function()local q=a.st
local b,c=q.hero,q.ties
if not b or b.dead or not c then return end
for B,g in ipairs{'e','f'}do
local h,f=c[g],g1(g)if h and h.st~='dead'and h.st~='shot'then
local i,dN=qW(h),g=='e'if f then f.age=i end
local eK=mt(h,f)
if not f and(dN or not h.st)or i>57 and ai(1000)<=(i-56)*(dN and 13 or 11)then
if dN then
local FC=not h.st
if f then cT({'2MG','2MG'},f)end
rr('dead')if FC then eK.m=b3(h);aS(27,eK)end
elseif not h.st and f and f.town==b.town and f.rel>=45 and not b.jail and aS(42,eK)then
else
local b4=h.st
rs()if not b4 then aS(43,eK)end
end
elseif not h.st and(h.away or 0)<=q.day then
if h.r<4 and ai(100)<=(dN and 30 or 16)then
h.r=h.r+1
if dN and h.r>(h.top or 1)then h.top,h.news=h.r,1 end
bw(h,b3(h))if f then T(f,h.p or h.k);cT({'2MH','2MH'},f,b3(h))end
elseif h.r>1 and ai(100)<=(dN and 12 or 7)then h.r=h.r-1;if dN then h.weak=1 else bw(h,{'2MI','2MI'})end end
if dN then h.h=N(0,h.h-1)elseif f then
if f.rel>12 and f.rel<28 then cT({'2MJ','2MJ'},f)end
if f.rel<=12 then
h.st,c.fn='lost',q.day+1000+ai(1200)bw(h,{'2MK','2MK'})cT({'2ML','2ML'},f)end
end
end
end
end
end
zOo[71]=function(c,j)local m=kF(c,j)local q=a.st
local v=q and q.ties and q.ties.deal
if v and m>0 and v[1]==c.id and q.day<v[3]and c.plots[j]>>16&3==2 and ag.list[c.plots[j]&63].cap==0 then m=m*v[2]//100 end
return m
end
zOo[72]=function(...)local aD=Hk(...)local c=a.st.ties
local u,x=c and fy(c.e),c and fy(c.f)local lQ,kf=u and g1('e'),x and g1('f')local k=(lQ and u.p=='law'and u.r>=3 and 125 or 100)*(kf and x.k=='bar'and x.r>=2 and kf.rel>=35 and 96-x.r*3 or 100)//100
if k~=100 and not aD.tie then
aD.tie,aD.days,aD.fine=1,aD.days*k//100,aD.fine*k//100
cT(k>100 and{'2MM','2MM'}or{'2MN','2MN'},k>100 and lQ or kf)
end
return aD
end
zOo[73]=function(g,j,i,ap)local b,q=S(),a.st
local h=q.ties[g]local D=ak:get(g=='e'and 28 or 45)[j]if ap>0 then a.pay('hero',{b.town,'folk'},ap,'tie')end
local n=dM(D,i,g=='e')if not n then return end
q.min,h.did=q.min+120,q.day
a.note(n)a.Press.note('life',g=='e'and{'2MO','2MO'}or{'2MP','2MP'},0,D[1]or ak:get(46)[h.k][1])
if b.dead then a.forget();s.home('dead')end
end
zOo[74]=function(e,f)
local c=a.st.ties
local h=f.lt and c and c[f.lt]if not h then return end
e[#e+1]={'s',a.cap(G(b3(h)))..' · '..dw(h,f)}e[#e+1]={'b',f.lt=='e'and d(-9649)or d(-9650),function()s.go(f.lt=='e'and'foe'or'friend')end}
end
zOo[75]=function()local q=a.st
local c=q and q.ties
if not c then return nil end
local P,go,x,u,kf,lQ={},a.ru,fy(c.f),c.e,g1('f'),g1('e')local r={x and kf and kf.rel>=55 and{'2Mp','2Mp'},
u and lQ and(u.st and{'2Mq','2Mq'}or{'2Mr','2Mr'})}
for j=1,2 do
if r[j]then
local bO={}bO[1]=aJ(r[j],j==1 and kf or lQ);bO[2]=bO[1]P[#P+1]=bO
end
end
return P[1]and P or nil
end
end
do
local Aa,E,Ea,G,GE,J,M,N,Q,R,S,X,a,a3,aJ,aj,ak,ar,bI,bW,bn,bw,cG,cW,d,dA,j_,kq,nI,nq,pV,pj,rH,rV,s,tD,tE,tZ,uq,uv,vg,y,yy,zZz=Sim.coldEnv[7470]()
zOo[76]=function(bO,...)if a.Press then a.Press.note('life',bO,0,...)else a.news(bO,0,...)end end
zOo[77]=function(c)return(a.st.nn or 1)>1 and J.NATIONS[(J.natOf(c)+a.st.seed)%#J.NATIONS+1]end
zOo[78]=function(l,h,m,r,d7,al)for j,L in ipairs(s.wrap(l,d7,r))do if j<=al then s.text(h,m,L,d7);m=m+d7+4 end end
return m
end
zOo[79]=function()local b=S()local A=dA().m
return A.mayor and 1 or A.opus and 2 or(A.top or 0)>=50000*R and 3 or(A.cell or 0)>=52 and 4
or(A.fame or 0)>=60 and 5 or b.cash+b.bank<40*R and not(b.home and b.home.own)and 6 or 7
end
zOo[80]=function()local q,b,H=a.st,S(),dA()local A=H.m
local al,k=N(1,N(A.top or 0,b.cash+b.bank)//R),0
while al>1 do al=al//2;k=k+1 end
k=M(20,b.dead.age//4)+M(15,k*9//10)+M(12,N(A.fame or 0,uv(b))//8)+(A.opus and 10 or 0)+(A.mayor and 8 or 0)+M(9,(q.fam and#q.fam.kids or 0)*3)+(H.ds==2 and 6 or 0)+bW(H.ad)*2-M(15,(A.cell or 0)//26)al=0
for B,f in ipairs(b.pp)do
if f.mate and f.mate>=2 then k=k+5 elseif not f.kin and f.rel>=70 then al=6 end
end
return X(k+al,1,100)end
zOo[81]=function(k)return k>=85 and d(-9973)or k>=65 and d(-9974)
or k>=45 and d(-9975)or k>=25 and d(-9976)or d(-9977)end
zOo[82]=function(gh,aH,bq,a5)return a.cap(G(E.CAUSE[gh]or E.CAUSE.ill))..', '..G(aH)..(bq and' ('..G(bq)..')'or'')..', '..a.years(a5)
end
zOo[83]=function(al)local v,F=a.st.diary or{},{}local am=a.Bio and a.Bio.miles(al)or{}al=al-#am
for j=#v,1,-1 do
local u=v[j]if#F>=al then break end
if u[2]=="life"and not u[4]then
local go,fA=a.Press.line(u,true),a.Press.line(u,false)if#go<170 and not go:find('^Новый год')and not fA:find('^New year')then table.insert(F,1,{a.st.y0+u[1]//336,go,fA})end
end
end
for j=#F,1,-1 do table.insert(am,F[j])end
table.sort(am,function(i,e)return i[1]<e[1]end)return am
end
zOo[84]=function()local q,b,H=a.st,S(),dA()local v=b.dead
if not v or v.rec then return end
v.rec,H.k0,v.sc,v.came=true,Q(),bI(),1+(q.fam and#q.fam.kids+#(q.fam.gk or{})or 0)+N(0,b.fame and b.fame[v.town]or 0)*4
for B,f in ipairs(b.pp)do if f.rel>=30 then v.came=v.came+1 end end
if H.dk and not H.ds then H.ds=1 end
local c,dd,L=q.towns[v.town],q.y0+v.day//336,rH()L[#L+1]={n=pV(b),f=b.sex==2,b=dd-v.age,d=dd,a=v.age,k=H.k0,ca=v.cause,sc=v.sc,c=y.pair(c),
l=vg(c),w=H.m.opus,x=kq(3)}if#L>24 then table.remove(L,1)end
a.keepFile('simhall.txt',a.dump(L))end
zOo[85]=function(g,b,cj)if g=='days'then return cj elseif g=='mayor'then return b.mayor and 1 or 0 elseif g=='cash'then return b.cash
elseif g=='money'then return b.cash+b.bank elseif g=='seen'then return bW(b.seen)elseif g=='kids'or g=='grown'then
cj=0
for B,o in ipairs(a.st.fam and a.st.fam.kids or{})do if g=='kids'or a.st.day-o.b>=18*336 then cj=cj+1 end end
return cj
elseif g=='skill'then return b.skill elseif g=='edu'then return b.edu elseif g=='tier'then return b.mayor and 4 or b.job and b.job.tier or 0
elseif g=='fame'then return uv(b)elseif g=='home'then return b.home and b.home.own and 1 or 0 end
return E.age()end
zOo[86]=function(H,b)local v=ak:get(22)[H.dk]
local g,cj,dP=v[1],a.st.day-H.dd,v[6]or 0
if g=='pure'and b.jail or g=='home'and b.town~=H.dc or g=='free'and b.job then return false end
if Aa(v[4],b,cj)>=(g=='road'and H.dn or v[5])then return true end
if dP<0 and cj>-dP or dP>0 and E.age()>=dP then return false end
end
zOo[87]=function(j)local q,b,H=a.st,S(),dA()if not yy(H)then return end
H.dk,H.dd,H.dc,H.dn=j,q.day,b.town,M(12,N(3,#q.towns-1))local v=ak:get(22)[j]if j==1 then
a.pay('hero',{b.town,'folk'},b.cash,'gift');a.pay('bank',{b.town,'folk'},b.bank,'gift')
end
bw({'2Rw','2Rw'},v[2],{cG(v[3][1]),cG(v[3][2])})a.save()end
zOo[88]=function(z)for B,i in ipairs(ak:get(23))do if i[1]==z then return i end end end
zOo[89]=function(i,H,b)return not(i[1]=='clean'and H.dirty)and M(100,Aa(i[5],b)*100//i[6])or 0 end
zOo[90]=function(i)local H=dA()if#H.al>=3 or S().dead then return end
if tD(i,H,S())>=100 then a.note(d(-9987));return end
H.al[#H.al+1]=i[1]bw({'2S4','2S4'},i[2],tE(i))a.save()end
zOo[91]=function()local q=a.st
local b=q and q.hero
local aG=pj()local v=b and b.dead
if not v then return aG end
local c,dd=q.towns[v.town],q.y0+v.day//336
local e={{'h',d(-1002)},{'h',E.name()},{'t',(dd-v.age)..' — '..dd..'. '..uq(v.cause,y.pair(c),vg(c),v.age)..'.'},
{'t',d(-10006)..a.money(b.cash+b.bank)..'.'},{'gap',8}}e[#e+1]={'b',d(-10007),cW('mortality')}for j=1,#aG-1 do if aG[j][1]=='b'then e[#e+1]=aG[j]end end
e[#e+1]={'g',{d(-10008),cW('obit')},{d(-10009),rV(2)},
{d(-10010),function()s.home('start');s.go('creator')end},{d(-10011),function()s.home('start')end}}return e
end
zOo[92]=function(u)return X(S().cash//1000*u[2],u[3]*R,u[4]*R)end
zOo[93]=function(w,i,t)return(G(w):gsub('{([nmg])}',function(g)if g=='n'then return G(i.n)elseif g=='g'then return t or''end
return i.w and G(i.w)or i.sr and d(-10012)or a.money(i.v or 0)end):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1'))
end
zOo[94]=function(u,i)local b,H,A=S(),dA(),u.m
a.Self.apply(u,{as={st='_',m='_',cash='_'},why='ill',floor=12})H.hon=X(H.hon+(u.hon or 0),-100,100)H.relic=u.relic or H.relic
if u.st then b.stats=b.stats or{4,4,4,4,4,4};b.stats[u.st]=b.stats[u.st]+1 end
if u.will then H.will={k=u.will,n=u.will=='rich'and i.v or 50,by=a.year()+10}end
if not A then return end
local g=A[1]local k=g=='g'and(A[2]+a.rnd(A[3]))*R or g=='v'and i.v or a3(A)if g=='f'and b.cash<k then return end
if g=='l'or g=='f'then
k=M(k,b.cash)a.pay('hero',{b.town,'folk'},k,'legacy')
else a.pay('world','hero',k,'legacy')end
return a.money(k)end
zOo[95]=function(i,D)local b=S()if D.pay then
if b.cash<i.v then a.note(a.F(d(-256),a.money(i.v)));return false end
a.pay('hero',{b.town,'biz'},i.v,'legacy')
end
local n=D.try and(a.rnd(100)<=X(D.try[2]+(b.stats and b.stats[D.try[1]]or 4)*6,8,93)and D.ok or D.no)or D.luck and(a.rnd(100)<=D.luck and D.ok or D.no)or D
local t=ar(D,i)if n~=D then t=ar(n,i)or t end
return aJ(n.x,i,t)end
zOo[96]=function(B,g)local i=g=='o'and a.st.scenes[1].a
local D={}for j,p in ipairs(i and ak:get(i.i).o or D)do D[j]={function()return aJ(p.l,i)end,function()return tZ(i,p)end}end
return i and D
end
zOo[97]=function(z,i)i.i=31+#j_:sub(1,j_:find(z,1,true)):gsub('%S+','')return aj.push(z,i)end
zOo[98]=function(co,dd,gG)local r=nq.world
nq.world=nil
local lk=r and r.y0==dd and r.nn==gG
if lk then J.size(r.sz)end
return GE(lk and r.seed or co,dd,gG)end
zOo[99]=function(j)local q=a.st
local aG=q.hero
local v=aG.dead
zZz.uO1=true
local n=bn(j)zZz.uO1=nil
if not(n and v)then return n end
local H,b=dA(),S()local dd,g=q.y0+v.day//336,H.k0 or 7
H.heads[#H.heads+1]={n=pV(aG),f=aG.sex==2,b=dd-v.age,d=dd,age=M(70,v.age),look=aG.look,k=g,w=H.m.opus}
if#H.heads>8 then table.remove(H.heads,1)end
H.hon=X(H.hon+Ea[g],-100,100)a.Self.fame(b.town,H.hon//4)b.stats=b.stats or{4,4,4,4,4,4}if H.hon>=50 or H.hon<=-50 then b.stats[H.hon>0 and 5 or 1]=M(10,b.stats[H.hon>0 and 5 or 1]+1)end
for B,z in ipairs(H.al)do
local i=H.ad[z]and nI(z)if i then
b.stats[i[4]]=M(10,b.stats[i[4]]+1)bw({'2Sb','2Sb'},E.STATS[i[4]][1],i[2])end
end
H.m,H.will,H.k0,H.al,H.ad,H.dirty,H.dk,H.ds,H.due,H.r2={},nil,nil,{},{},nil,nil,nil,q.day+5,q.day+60
a.save()return true
end
zOo[100]=function(u)return uq(u.ca,u.c,u.l,u.a)end
end
Sim.ov=zOo error('',0)
