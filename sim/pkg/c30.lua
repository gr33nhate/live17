local zOo={}
do
local B5,BC,Bq,Di,E,FT,G,J,L,N,O,Q,V,a,a7,aO,bi,bv,c0,cI,cp,d,dZ,dv,g7,gI,hD,iZ,is,jE,jy,kr,mu,om,qD,qm,re,s,sa,uJ,uQ,vm,w,x0,zD,zZz=Sim.coldEnv[7721]()
zOo[1]=function()local r=a.st.way
if not r then return end
for C=1,40 do
if not a7.go(r.sp)or a.st.way~=r or r.ev or a.said or om(r)or iZ(r,r.i+r.d)~=iZ(r)then break end
end
end
zOo[2]=function(o,at)local F,ad={},at
while ad~=o.from do local l=o.prev[ad];table.insert(F,1,l);ad=l[1]==ad and l[2]or l[1]end
return F
end
zOo[3]=function(b,M)local dF=M and a.K.by[M]for j=1,#b.plots do
local g=b.plots[j]if dF and w.kindOf(g)==dF and w.isOpen(b,j)then
local D=w.ownerOf(g)
return D==2 and'hero'or{b.id,D==1 and'gov'or'biz'}end
end
return{b.id,'gov'}end
zOo[4]=function(at,aG,gS,z,lV,f_)local q,c=a.st,a.st.hero
local aW,oq=c.town,q.min
local a9,dg,k=J.natOf(E.town()),nil,1
if f_ then
for C,l in ipairs(f_)do
local bX=l[1]==c.town and l[2]or l[1]local qs=J.natOf(q.towns[bX])sa(bX,z)k=k+#l[5]-1
if qs~=a9 and kr(qs)then dg=qs;break end
a9=qs
end
else
c.town=at;c.seen[at]=true
k=J.dist(q.towns[aW].cells[1],q.towns[at].cells[1])+1
if J.natOf(q.towns[at])~=a9 and kr(J.natOf(q.towns[at]))then dg=J.natOf(q.towns[at])end
end
c.energy=N(0,c.energy-gS)E.fx({food=-(aG//40)})if oq+aG>a.DAY then
E.night('inn')if c.dead then a.forget();s.home('dead');return end
q.min=V(oq+aG-a.DAY,0,a.DAY-60)else q.min=oq+aG end
if dg then return jE(dg,c.town)end
qm()
if k>=3 then zZz.g20={st=q,m=lV,legs=f_,from=aW,to=c.town,n=k,at=1,step=(k+13)//14,t0=oq,t1=oq+aG,nat=J.natOf(q.towns[aW])}end
a.save()s.home('place')if c.prom then a.Secret.arrival()end
a.note(a.F(d(-674),w.name(E.town()),a.span(aG)))
end
zOo[5]=function(at,aG,gS,lV)if bv()or not c0().km[at]or at==a.st.hero.town then return false end
uJ(at,aG,gS or 0,lV or'bus',lV or'bus',x0(c0(),at))return true
end
zOo[6]=function(f,at)local q,c=a.st,a.st.hero
if bv()then return end
local dd,aG,hf=re(f,at)
if not dd or hf<=0 then return aO(d(-8016))end
local jv=q.min+aG>a.DAY
if jv and(f==4 or aG>a.DAY)then return aO(d(-672))end
if jv then dd=dd+4*Q end
if c.cash<dd then return aO(d(-8017))end
local gS=E.tire(V(aG//60,2,16))if c.energy<gS then return aO(d(-673))end
if f==4 and a.rnd(100)<=10 then
q.min=L(a.DAY-1,q.min+60)return aO(d(-8018))end
local bk=FT(E.town(),mu[f][2])if bk~='hero'then a.pay('hero',bk,dd,'fare')end
uJ(at,aG,gS,mu[f][1],mu[f][4],f<=2 and x0(c0(f==2),at)or nil)end
zOo[7]=function(at)local q,c=a.st,a.st.hero
if bv()then return end
local aa,C,bs=gI(at)if not aa then return end
local aG=bs[3]*(a.year()<1925 and 6 or 2)+10
if q.min+aG>a.DAY then return aO(d(-672))end
uJ(bs[1]==c.town and bs[2]or bs[1],aG,E.tire(N(1,bs[3]//10)),'cart','lorry',{bs})
end
zOo[8]=function(x,f)local q=a.st
if x.legs then
local ad,k=x.from,f-1
for C,l in ipairs(x.legs)do
local g=l[5]local xn=l[1]==ad
if k<=#g-1 then return xn and g[1+k]or g[#g-k]end
k=k-(#g-1);ad=xn and l[2]or l[1]end
return q.towns[x.to].cells[1]end
local bj,aE=J.xy(q.towns[x.from].cells[1])
local cW,cX=J.xy(q.towns[x.to].cells[1])local v=x.n-1
return J.idx((bj*(v-f+1)+cW*(f-1)+v//2)//v,(aE*(v-f+1)+cX*(f-1)+v//2)//v)end
zOo[9]=function()zZz.g20=nil
qm()s.home('place')end
zOo[10]=function()local x=zZz.g20
if not x then return end
x.at=x.at+x.step
if x.at>=x.n then dZ()end
end
zOo[11]=function(x)if x.wait or x.hand then return end
local aa,l,u=pcall(function()return ctx:after(450,function()x.wait=nil
local av=s.stack[#s.stack]if zZz.g20~=x or not av or av[1]~='way'then return end
a7.tick();s.redraw()end)end)
if aa and l~=false and not u then x.wait=true else x.hand=true end
end
zOo[12]=function(t,f)local aJ=0
for m=100,410,f==3 and 22 or 40 do
aJ=aJ+1
for h=14+aJ*23%46,466,(f==3 or f==4)and 116 or 58 do
if f==2 then t:line(h,m,h-6,m+13)elseif f==3 then t:line(h,m,L(474,h+70),m)
elseif f==4 then t:line(h-4,m,h+4,m);t:line(h,m-4,h,m+4)else t:polyline({h-5,m+3,h,m-4,h+5,m+3,h-5,m+3})end
end
end
end
zOo[13]=function(F,n,f2)for C,P in ipairs(s.wrap(n,16,448))do if#F<f2 then F[#F+1]=P end end
end
zOo[14]=function(t)local q,c,r,x=a.st,a.st.hero,a.st.way,zZz.g20
local o=x and Di(x,L(x.at,x.n))or dv(r)O.big,O.center,O.pin=false,o,o
O.quick=true
local aa,bH=pcall(O.draw,t)O.quick=false
if not aa then error(bH,0)end
local y=not x and r.m=='ride'and hD()
local lV=x and x.m or y and(y.kind=='car'and'call'or'lorry')if lV then
for C,p in ipairs(O.cells or{})do
if p[3]==o then
local h,m,av=V(p[1],34,446),p[2],J.owner(o)and 46 or 22
s.paper(h-30,m-av,60,av+16);t:rect(h-30,m-av,60,av+16);t:rect(h-29,m-av+1,58,av+14)
O.pic(t,lV,h,m-2)end
end
end
if r and not x and iZ(r)>1 then qD(t,iZ(r))end
s.paper(0,428,480,277);s.fill(0,428,480,3)if x then
local br=(L(x.at,x.n)-1)*100//(x.n-1)local DM=(x.t0+(x.t1-x.t0)*br//100)//60%16+6
s.bold(16,436,w.name(q.towns[x.from])..' - '..w.name(q.towns[x.to]),20)
s.text(16,462,d(-8033)..string.format('%02d:00',DM),16)t:rect(16,486,448,16)if br>0 then s.fill(19,489,442*br//100,10)end
local f=x.m=='plane'and 5 or x.m=='sea'and 8 or 1
local n=G(BC[f+br*(f==1 and 4 or 3)//101])local a9=J.nat(o)
if a9>0 and a9~=x.nat then n=a.F(d(-8034),J.natName(a9))end
local F={}cI(F,n,3)for k=1,#F do s.text(16,512+(k-1)*22,F[k],16)end
if x.hand then s.btn(8,600,464,44,d(-8035),a7.tick)else is(x)end
s.btn(8,652,464,44,d(-8036),dZ)return
end
local j0=y and y.kind=='car'local k=bi(r)s.bold(16,434,(y and uQ(y)..': 'or d(-8037))..w.name(q.towns[r.to]),17)local n=d(-8038)..k..' · '..k*J.KM..d(-8039)
s.text(464-s.width(n,15),436,n,15)s.text(16,455,y and(j0 and d(-8040)..' '..(y.fuel or 0)..'/'..(y.tank or 20)..' · 'or'')..d(-6030)..' '..y.cond..'/10'or d(-8041)..c.stock..' · '..(c.things and c.things[7]and d(-8042)or d(-8043)),15)
t:line(14,474,466,474)local F={}if r.ev then
local u=r.ev~='b'and vm:get(r.ev)local gk={}if u then
n=G(u[1])for f=1,2 do gk[f]={cp(G(u[f+1][1])),f}end
else
local a9=J.nat(g7(r)[5][r.i+r.d])local C,mc=zD(r)n=a.F(d(-8044),J.natName(a9))
..(kr(a9)and' '..d(-8045)or'')..(y and''or' '..mc)gk[1]={d(-8046),1}if not y then gk[2]={d(-8047),2}end
gk[#gk+1]={d(-8048),3}end
cI(F,n,#gk==2 and 6 or 4)for f=1,#F do s.text(16,479+(f-1)*20,F[f],16)end
for f,D in ipairs(gk)do s.btn(8,700-(#gk-f+1)*48,464,42,D[1],function()a7.answer(D[2])end)end
return
end
if a.said then cI(F,a.said,4)end
local d1=g7(r)[5][r.i+r.d]if#F<3 then
cI(F,d(-8049)..B5(r)..'.',4)local i={}local kJ=J.raw(d1)if kJ=='m'then i[#i+1]=d(-8050)elseif kJ=='h'or kJ=='H'then i[#i+1]=d(-8051)end
if kJ=='f'or kJ=='H'then i[#i+1]=d(-8052)end
if J.river(o,d1)then i[#i+1]=d(-8053)end
i[#i+1]=d(-8054)if J.nat(d1)~=J.nat(o)and r.pass~=d1 then i[#i+1]=d(-8055)end
if q.min>=840 then i[#i+1]=d(-8056)end
if J.owner(d1)then i[#i+1]=w.name(q.towns[J.owner(d1)])end
cI(F,d(-8057)..table.concat(i,', ')..'.',4)end
local B=r.job
if B then
local A=B[2]-r.road
cI(F,A>=0 and d(-8058)..a.span(A)..d(-8059)or d(-8060)..-A,4)
elseif r.ask then cI(F,d(-8061)..G(Bq[r.ask[3]])..'.',4)end
for f=1,#F do s.text(16,477+(f-1)*18,F[f],16)end
local fD=y and{3,1,2}or{1,2}local bl=y and 152 or 230
for p,f in ipairs(fD)do
local h=8+(p-1)*(bl+4)local aG,u,e5=jy(r,f)
s.round(h,552,bl,54);s.foot(h,552,bl,54)s.mid(h,bl,554,f==2 and d(-8062)or f==3 and d(-8063)or y and d(-8064)or d(-8065),17,true)s.mid(h,bl,573,a.span(aG)..d(-8066)..u,15)s.mid(h,bl,589,e5==0 and d(-8067)or e5<=4 and d(-8068)or e5<=10 and d(-8069)or d(-8070),15)
s.hit(h,552,bl,54,function()a7.go(f)end)end
local aB={{d(-8071),a7.rest},{d(-8072),a7.night}}if y then aB[3]={j0 and(y.fuel or 0)<(y.tank or 20)and d(-8073)or d(-1524),a7.service}end
aB[#aB+1]={y and d(-8074)or d(-8075),a7.onward}
local dY=(468-#aB*4)//#aB
for f,e in ipairs(aB)do s.btn(8+(f-1)*(dY+4),614,dY,38,e[1],e[2])end
local iD=r.m=='ride'and not(y and y.cond>0 and(not j0 or(y.fuel or 0)>0))local Ez=r.ask and 206 or 416
s.btn(8,658,Ez,40,om(r)and d(-8076)..w.name(E.town())or iD and d(-8077)or d(-8048),a7.stop)
if r.ask then s.btn(218,658,206,40,d(-8078)..a.money(r.ask[1]),function()r.job,r.ask=r.ask,nil end)end
s.btn(428,658,44,40,'?',s.link('roadrules'))end
end
do
local E,EX,G,N,S,V,W,Y,a,aM,aO,ab,af,ai,ak,bQ,be,cE,d,dP,da,eE,fh,gq,j5,jJ,lc,lq,pU,pV,po,s,yA=Sim.coldEnv[7722]()
zOo[15]=function(g)local lW=W().pp;for j=#lW,1,-1 do if lW[j]==g then table.remove(lW,j)end end end
zOo[16]=function()local c=W();return c.home and c.home.own and c.home.town==c.town and c.home.plot end
zOo[17]=function(k)return a.F(d(-256),a.money(k))end
zOo[18]=function(u,k)u.h=V(u.h+k,0,100);return k<0 and d(-8561)or d(-8562)end
zOo[19]=function(j8,g)
local b=lc()local u=b.e
u.h=0;pU(j8 and'kin'or'peace');b.ea=Y()+200
E.fx({mood=20})if g then
g.rel,g.last=N(g.rel,50),Y()cE(j8 and{'25x','25x'}or{'25y','25y'},g)
end
return d(-8573)end
zOo[20]=function(q)local b=lc()b.e.st,b.en=q,Y()+1500+ai(1200)if q=='dead'or q=='shot'then b.e.over=a.year();local g=gq('e');if g then j5(g)end end
end
zOo[21]=function()local b=lc()local x,g=b.f,gq('f')x.st,x.over,b.fn='dead',a.year(),Y()+1100+ai(700)be(x,{'25+','25+'})if g then cE({'25-','25-'},g);j5(g)end
end
zOo[22]=function(aF,h,z,k,av)if z~=h.last and(h.used[z]or 0)<av then for C=1,k do aF[#aF+1]=z end end end
zOo[23]=function(u,c)local aF,j,f={},eE()ab(aF,u,10,1,3)if c.mayor then ab(aF,u,19,3,3)elseif c.job then ab(aF,u,11,1,3)end
local ac=j or yA()if u.p=='law'then ab(aF,u,13,2,3);if u.r>=2 then ab(aF,u,12,3,3)end
elseif u.p=='trade'then if j then if f.cat=='trade'then ab(aF,u,14,3,3)end;ab(aF,u,15,2,3)elseif c.job and not c.mayor and u.r>=3 then ab(aF,u,16,3,3)end
elseif u.p=='power'then if ac then ab(aF,u,17,3,3)end
else ab(aF,u,20,3,3);if ac and u.h>=55 then ab(aF,u,21,2,3)end end
return aF
end
zOo[24]=function()local q=a.st
local c,b=q.hero,q.ties
if not c or c.dead or not b then return end
for C,f in ipairs{'e','f'}do
local h,g=b[f],gq(f)if h and h.st~='dead'and h.st~='shot'then
local i,dw=po(h),f=='e'if g then g.age=i end
local eD=lq(h,g)
if not g and(dw or not h.st)or i>57 and ai(1000)<=(i-56)*(dw and 13 or 11)then
if dw then
local Dh=not h.st
if g then cE({'268','268'},g)end
pU('dead')if Dh then eD.m=bQ(h);aM(27,eD)end
elseif not h.st and g and g.town==c.town and g.rel>=45 and not c.jail and aM(42,eD)then
else
local cg=h.st
pV()if not cg then aM(43,eD)end
end
elseif not h.st and(h.away or 0)<=q.day then
if h.r<4 and ai(100)<=(dw and 30 or 16)then
h.r=h.r+1
if dw and h.r>(h.top or 1)then h.top,h.news=h.r,1 end
be(h,bQ(h))if g then S(g,h.p or h.k);cE({'269','269'},g,bQ(h))end
elseif h.r>1 and ai(100)<=(dw and 12 or 7)then h.r=h.r-1;if dw then h.weak=1 else be(h,{'26A','26A'})end end
if dw then h.h=N(0,h.h-1)elseif g then
if g.rel>12 and g.rel<28 then cE({'26B','26B'},g)end
if g.rel<=12 then
h.st,b.fn='lost',q.day+1000+ai(1200)be(h,{'26C','26C'})cE({'26D','26D'},g)end
end
end
end
end
end
zOo[25]=function(b,j)local m=jJ(b,j)local q=a.st
local v=q and q.ties and q.ties.deal
if v and m>0 and v[1]==b.id and q.day<v[3]and b.plots[j]>>16&3==2 and af.list[b.plots[j]&63].cap==0 then m=m*v[2]//100 end
return m
end
zOo[26]=function(...)local ay=EX(...)local b=a.st.ties
local u,x=b and fh(b.e),b and fh(b.f)local kO,jh=u and gq('e'),x and gq('f')local k=(kO and u.p=='law'and u.r>=3 and 125 or 100)*(jh and x.k=='bar'and x.r>=2 and jh.rel>=35 and 96-x.r*3 or 100)//100
if k~=100 and not ay.tie then
ay.tie,ay.days,ay.fine=1,ay.days*k//100,ay.fine*k//100
cE(k>100 and{'26E','26E'}or{'26F','26F'},k>100 and kO or jh)
end
return ay
end
zOo[27]=function(f,j,i,al)local c,q=W(),a.st
local h=q.ties[f]local D=ak:get(f=='e'and 28 or 45)[j]if al>0 then a.pay('hero',{c.town,'folk'},al,'tie')end
local l=dP(D,i,f=='e')if not l then return end
q.min,h.did=q.min+120,q.day
a.note(l)a.Press.note('life',f=='e'and{'26G','26G'}or{'26H','26H'},0,D[1]or ak:get(46)[h.k][1])
if c.dead then a.forget();s.home('dead')end
end
zOo[28]=function(e,g)
local b=a.st.ties
local h=g.lt and b and b[g.lt]if not h then return end
e[#e+1]={'s',a.cap(G(bQ(h)))..' · '..da(h,g)}e[#e+1]={'b',g.lt=='e'and d(-8617)or d(-8618),function()s.go(g.lt=='e'and'foe'or'friend')end}
end
zOo[29]=function()local q=a.st
local b=q and q.ties
if not b then return nil end
local R,du,x,u,jh,kO={},a.ru,fh(b.f),b.e,gq('f'),gq('e')local r={x and jh and jh.rel>=55 and{'26h','26h'},
u and kO and(u.st and{'26i','26i'}or{'26j','26j'})}
for j=1,2 do
if r[j]then
local bB={}bB[1]=aO(r[j],j==1 and jh or kO);bB[2]=bB[1]R[#R+1]=bB
end
end
return R[1]and R or nil
end
end
do
local BX,E,Ef,G,J,L,M,N,Q,V,W,a,aO,ak,am,an,bV,be,br,bt,bv,cp,d,dc,dk,i2,kZ,mh,n_,ow,p9,ql,r4,r5,r6,s,s1,sX,sv,tT,w,wS,yg,zZz=Sim.coldEnv[7723]()
zOo[30]=function(bB,...)if a.Press then a.Press.note('life',bB,0,...)else a.news(bB,0,...)end end
zOo[31]=function(b)return(a.st.nn or 1)>1 and J.NATIONS[(J.natOf(b)+a.st.seed)%#J.NATIONS+1]end
zOo[32]=function(n,h,m,r,dV,av)for j,P in ipairs(s.wrap(n,dV,r))do if j<=av then s.text(h,m,P,dV);m=m+dV+4 end end
return m
end
zOo[33]=function()local c=W()local A=dc().m
return A.mayor and 1 or A.opus and 2 or(A.top or 0)>=50000*Q and 3 or(A.cell or 0)>=52 and 4
or(A.fame or 0)>=60 and 5 or c.cash+c.bank<40*Q and not(c.home and c.home.own)and 6 or 7
end
zOo[34]=function()local q,c,H=a.st,W(),dc()local A=H.m
local av,k=N(1,N(A.top or 0,c.cash+c.bank)//Q),0
while av>1 do av=av//2;k=k+1 end
k=L(20,c.dead.age//4)+L(15,k*9//10)+L(12,N(A.fame or 0,s1(c))//8)+(A.opus and 10 or 0)+(A.mayor and 8 or 0)+L(9,(q.fam and#q.fam.kids or 0)*3)+(H.ds==2 and 6 or 0)+bV(H.ad)*2-L(15,(A.cell or 0)//26)av=0
for C,g in ipairs(c.pp)do
if g.mate and g.mate>=2 then k=k+5 elseif not g.kin and g.rel>=70 then av=6 end
end
return V(k+av,1,100)end
zOo[35]=function(k)return k>=85 and d(-8941)or k>=65 and d(-8942)
or k>=45 and d(-8943)or k>=25 and d(-8944)or d(-8945)end
zOo[36]=function(fM,aN,a9,bg)return a.cap(G(E.CAUSE[fM]or E.CAUSE.ill))..', '..G(aN)..(a9 and' ('..G(a9)..')'or'')..', '..a.years(bg)
end
zOo[37]=function(av)local v,F=a.st.diary or{},{}for j=#v,1,-1 do
local u=v[j]if#F>=av then break end
if u[2]=="life"and not u[5]then
local du,dz=a.Press.line(u,true),a.Press.line(u,false)if du==dz and type(u[3])~=type(u[4])then if a.ru then dz=''else du=''end end
if#du<170 and not du:find('^Новый год')and not dz:find('^New year')then table.insert(F,1,{a.st.y0+u[1]//336,du,dz})end
end
end
return F
end
zOo[38]=function()local q,c,H=a.st,W(),dc()local v=c.dead
if not v or v.rec then return end
v.rec,H.k0,v.sc,v.came=true,M(),bt(),1+(q.fam and#q.fam.kids or 0)+N(0,c.fame and c.fame[v.town]or 0)*4
for C,g in ipairs(c.pp)do if g.rel>=30 then v.came=v.came+1 end end
if H.dk and not H.ds then H.ds=1 end
local b,cY,P=q.towns[v.town],q.y0+v.day//336,p9()P[#P+1]={n=ow(c),f=c.sex==2,b=cY-v.age,d=cY,a=v.age,k=H.k0,ca=v.cause,sc=v.sc,c=w.pair(b),
l=tT(b),w=H.m.opus,x=kZ(3)}if#P>24 then table.remove(P,1)end
a.keepFile('simhall.txt',a.dump(P))end
zOo[39]=function(f,c,b2)if f=='days'then return b2 elseif f=='mayor'then return c.mayor and 1 or 0 elseif f=='cash'then return c.cash
elseif f=='money'then return c.cash+c.bank elseif f=='seen'then return bV(c.seen)elseif f=='kids'or f=='grown'then
b2=0
for C,o in ipairs(a.st.fam and a.st.fam.kids or{})do if f=='kids'or a.st.day-o.b>=18*336 then b2=b2+1 end end
return b2
elseif f=='skill'then return c.skill elseif f=='edu'then return c.edu elseif f=='tier'then return c.mayor and 4 or c.job and c.job.tier or 0
elseif f=='fame'then return s1(c)elseif f=='home'then return c.home and c.home.own and 1 or 0 end
return E.age()end
zOo[40]=function(H,c)local v=ak:get(22)[H.dk]
local f,b2,dt=v[1],a.st.day-H.dd,v[6]or 0
if f=='pure'and c.jail or f=='home'and c.town~=H.dc or f=='free'and c.job then return false end
if yg(v[4],c,b2)>=(f=='road'and H.dn or v[5])then return true end
if dt<0 and b2>-dt or dt>0 and E.age()>=dt then return false end
end
zOo[41]=function(j)local q,c,H=a.st,W(),dc()if not wS(H)then return end
H.dk,H.dd,H.dc,H.dn=j,q.day,c.town,L(12,N(3,#q.towns-1))local v=ak:get(22)[j]if j==1 then
a.pay('hero',{c.town,'folk'},c.cash,'gift');a.pay('bank',{c.town,'folk'},c.bank,'gift')
end
be({'2Bo','2Bo'},v[2],{cp(v[3][1]),cp(v[3][2])})a.save()end
zOo[42]=function(z)for C,i in ipairs(ak:get(23))do if i[1]==z then return i end end end
zOo[43]=function(i,H,c)return not(i[1]=='clean'and H.dirty)and L(100,yg(i[5],c)*100//i[6])or 0 end
zOo[44]=function(i)local H=dc()if#H.al>=3 or W().dead then return end
if r4(i,H,W())>=100 then a.note(d(-8955));return end
H.al[#H.al+1]=i[1]be({'2By','2By'},i[2],r6(i))a.save()end
zOo[45]=function()local q=a.st
local c=q and q.hero
local ax=n_()local v=c and c.dead
if not v then return ax end
local b,cY=q.towns[v.town],q.y0+v.day//336
local e={{'h',d(-989)},{'h',E.name()},{'t',(cY-v.age)..' — '..cY..'. '..sX(v.cause,w.pair(b),tT(b),v.age)..'.'},
{'t',d(-8974)..a.money(c.cash+c.bank)..'.'},{'gap',8}}e[#e+1]={'b',d(-8975),dk('mortality')}for j=1,#ax-1 do if ax[j][1]=='b'then e[#e+1]=ax[j]end end
e[#e+1]={'g',{d(-8976),dk('obit')},{d(-8977),ql(2)},
{d(-8978),function()s.home('start');s.go('creator')end},{d(-8979),function()s.home('start')end}}return e
end
zOo[46]=function(u)return V(W().cash//1000*u[2],u[3]*Q,u[4]*Q)end
zOo[47]=function(y,i,t)return(G(y):gsub('{([nmg])}',function(f)if f=='n'then return G(i.n)elseif f=='g'then return t or''end
return i.w and G(i.w)or i.sr and d(-8980)or a.money(i.v or 0)end):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1'))
end
zOo[48]=function(u,i)local c,H,A=W(),dc(),u.m
a.Self.apply(u,{as={st='_',m='_',cash='_'},why='ill',floor=12})H.hon=V(H.hon+(u.hon or 0),-100,100)H.relic=u.relic or H.relic
if u.st then c.stats=c.stats or{4,4,4,4,4,4};c.stats[u.st]=c.stats[u.st]+1 end
if u.will then H.will={k=u.will,n=u.will=='rich'and i.v or 50,by=a.year()+10}end
if not A then return end
local f=A[1]local k=f=='g'and(A[2]+a.rnd(A[3]))*Q or f=='v'and i.v or br(A)if f=='f'and c.cash<k then return end
if f=='l'or f=='f'then
k=L(k,c.cash)a.pay('hero',{c.town,'folk'},k,'legacy')
else a.pay('world','hero',k,'legacy')end
return a.money(k)end
zOo[49]=function(i,D)local c=W()if D.pay then
if c.cash<i.v then a.note(a.F(d(-256),a.money(i.v)));return false end
a.pay('hero',{c.town,'biz'},i.v,'legacy')
end
local l=D.try and(a.rnd(100)<=V(D.try[2]+(c.stats and c.stats[D.try[1]]or 4)*6,8,93)and D.ok or D.no)or D.luck and(a.rnd(100)<=D.luck and D.ok or D.no)or D
local t=an(D,i)if l~=D then t=an(l,i)or t end
return aO(l.x,i,t)end
zOo[50]=function(C,f)local i=f=='o'and a.st.scenes[1].a
local D={}for j,p in ipairs(i and ak:get(i.i).o or D)do D[j]={function()return aO(p.l,i)end,function()return sv(i,p)end}end
return i and D
end
zOo[51]=function(z,i)i.i=31+#i2:sub(1,i2:find(z,1,true)):gsub('%S+','')return am.push(z,i)end
zOo[52]=function(cf,cY,f4)local r=mh.world
mh.world=nil
local kk=r and r.y0==cY and r.nn==f4
if kk then J.size(r.sz)end
return Ef(kk and r.seed or cf,cY,f4)end
zOo[53]=function(j)local q=a.st
local ax=q.hero
local v=ax.dead
zZz.tj1=true
local l=bv(j)zZz.tj1=nil
if not(l and v)then return l end
local H,c=dc(),W()local cY,f=q.y0+v.day//336,H.k0 or 7
H.heads[#H.heads+1]={n=ow(ax),f=ax.sex==2,b=cY-v.age,d=cY,age=L(70,v.age),look=ax.look,k=f,w=H.m.opus}
if#H.heads>8 then table.remove(H.heads,1)end
H.hon=V(H.hon+BX[f],-100,100)a.Self.fame(c.town,H.hon//4)c.stats=c.stats or{4,4,4,4,4,4}if H.hon>=50 or H.hon<=-50 then c.stats[H.hon>0 and 5 or 1]=L(10,c.stats[H.hon>0 and 5 or 1]+1)end
for C,z in ipairs(H.al)do
local i=H.ad[z]and r5(z)if i then
c.stats[i[4]]=L(10,c.stats[i[4]]+1)be({'2CT','2CT'},E.STATS[i[4]][1],i[2])end
end
H.m,H.will,H.k0,H.al,H.ad,H.dirty,H.dk,H.ds,H.due,H.r2={},nil,nil,{},{},nil,nil,nil,q.day+5,q.day+60
a.save()return true
end
zOo[54]=function(u)return sX(u.ca,u.c,u.l,u.a)end
zOo[55]=function(u)
local U=a.Create
mh.world,U.year,U.nations,U.code=u,u.y0,u.nn,''s.home('start');s.go('creator')end
zOo[56]=function(f,c)local k=0
for C,g in ipairs(c.pp)do if g.mate then k=9 elseif not g.kin then k=k+1 end end
return({c.home,c.job or c.mayor,c.shifts>=6,c.cash+c.bank>=50*Q,c.edu>=2 or c.learnt>0,k>=2,k>=9 or#dc().al>=3 or c.home and c.home.own})[f]
end
end
do
local E,G,J,L,N,V,W,Y,_,a,aD,aM,aY,ai,ak,am,an,be,br,bz,d,dc,eu,hj,s,w,wJ=Sim.coldEnv[7724]()
zOo[57]=function(j,aI)return ai(100)<=(j>0 and V(aI+(E.q(j)+5)*6,8,92)or aI)end
zOo[58]=function(dC,ee,av)return N(ee*40,L(W().cash//100*dC,av*40))end
zOo[59]=function(i,z3,ig,xY)local b=a.st.towns[z3]local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=z3,rel=ig,met=Y(),last=Y(),lent=0,home=0,work=0,dr={xY[1],xY[2]}}
local k,A=0,0
for j=1,#b.plots do
if w.isOpen(b,j)then
local f=w.at(b,j)if f.cap>0 then k=k+1;if ai(k)==1 then g.home=j end end
if f.jobs>0 then A=A+1;if ai(A)==1 then g.work=j end end
end
end
if _.add(g,true)then return _.name(g)end
end
zOo[60]=function(v)return V(28+(E.q(ak:get(v.k).b[2])+5)*6,10,90)end
zOo[61]=function(v)local F,fK,c,gd={},true,W(),ak:get(42)for C,o in ipairs(ak:get(v.k).ch[v.ch][3])do
local f,k,y,aN=o[1],o[2],0,nil
if f=='fund'then y,k=v.fund,k*40
elseif f=='fame'then aN=v.home;y=N(0,c.fame and c.fame[aN]or 0)elseif f=='pals'then for C,g in ipairs(c.pp)do if not g.kin and(g.rel or 0)>=35 then y=y+1 end end
elseif f=='craft'then for C,p in pairs(c.crafts or{})do y=N(y,p//100)end
elseif f=='fight'then y=a.Body.craft(24)elseif f=='wins'then y=a.st.mil and a.st.mil.rw or 0
elseif f=='seen'then
for C in pairs(c.seen)do y=y+1 end
k=L(k,N(2,#a.st.towns*k//18))elseif f=='fit'then y=c.health
elseif f=='days'then y=L(k,Y()-v.since)else aN=f=='here'and v.c or v.home;y=c.town==aN and not a.st.way and 1 or 0 end
F[#F+1]={G(gd[f])..(aN and w.name(a.st.towns[aN])or''),y,k,f=='fund'}if y<k then fK=false end
end
return F,fK
end
zOo[62]=function(cr,h,m)
local H,c,by,q=dc(),W(),Y(),a.st
local v,D,n=H.d,H.o,H.z
local aG=not m and(cr==4 and h*60+60 or cr==11 and 240-h*60)if aG and(c.jail or c.army or q.way)then return d(-8610)end
if aG and q.min+aG>a.DAY then return d(-466)end
if v and v.st then v=nil end
local r=v and ak:get(v.k)if cr==1 then
if H.d then return end
H.d={k=h,ch=1,pr=0,fund=0,q=50,p=bz(h~=2 and ai(2)==1),home=c.town,c=c.town,since=by,rest=0,did=-99}if h==2 then aD(15)end
be(4,ak:get(h).t)elseif cr==2 and v then
if v.fund>0 then a.pay('world','hero',v.fund,'dream')end
E.fx({mood=-10})be(5,r.t)H.d,H.free=nil,by+336
elseif cr==3 and v then
h=L(h,c.cash)if h<=0 then return d(-9602)end
a.pay('hero','world',h,'dream')v.fund=v.fund+h
elseif cr==4 and v and by>=v.rest and by-v.did>=10 and v.pr<100 then
local u=h*8+2
if c.energy<u+6 then return d(-1448)end
q.min,v.did=q.min+(aG or 0),by
E.fx({energy=-u})if h==1 then v.pr=L(100,v.pr+12);return d(-9603)end
if ai(100)<=aY(v)then v.pr=L(100,v.pr+30);v.q=L(100,v.q+1);return d(-9604)end
v.pr=N(0,v.pr-4)E.fx({mood=-6})return d(-9605)elseif cr==5 and v and v.pr>=100 and by>=v.rest and am.waiting()==0 and select(2,wJ(v))then
local g=v.p
v.need=0
for C,o in ipairs(r.ch[v.ch][3])do if o[1]=='fund'then v.need=o[2]*40 end end
if aM(2+v.k*4+v.ch,{f=g.f,n=g.n,s=g.s,age=g.age,c=v.k==2 and v.c or v.home})and h then s.go('scene')end
elseif cr==14 then s.go(h,m)elseif cr==15 then
local R,a9={},J.natOf(q.towns[v.c])for C,b in ipairs(q.towns)do if b.id~=v.c and J.natOf(b)==a9 and not(q.tl and q.tl[b.id]or{}).gone then R[#R+1]=b.id end end
if R[1]then v.c=R[ai(#R)]end
elseif cr==16 then
r=ak:get(42+D.k)local av=42+hj(r)*45//100
D.did,D.pr=by,D.pr+h
if m<0 or D.q<av then D.q=V(D.q+(m<0 and m or L(m,av-D.q)),0,100)end
a.Body.gain(r.c[1],60)if D.pr>=100 then D.pr,D.turn=100,by+1 end
elseif cr==6 then H.past[#H.past+1]={H.d.k,H.d.st};H.d=nil
elseif cr==7 then H.o={inc=D.inc,left=D.left}elseif cr==8 then h.auto=not h.auto or nil
elseif cr==9 then
r=ak:get(42+h)if D.k and not D.fin or hj(r)<35 then return end
H.o={k=h,st=1,pr=0,q=38+hj(r)//8,inc=D.inc,left=D.left}
be(6,r.t)elseif cr==11 and D.k and not D.fin and not D.turn and by-(D.did or-99)>=7 then
r=ak:get(42+D.k)local k,p=br(2,6,400),D.q
if h==3 and c.cash<k then return a.F(d(-256),a.money(k))end
if h<3 and c.energy<20 then return d(-9606)end
q.min=q.min+aG
if h==3 then
a.pay('hero',{c.town,'folk'},k,'dream')D.did,D.q=by,L(100,p+4)return(p>=70 and d(-9607)or p>=48 and d(-9608)
or d(-9609))..d(-9610)..D.q..'/100.'end
E.fx({energy=h==1 and-12 or-14})k=hj(r)if h==1 then
p=ai(100)<=35+k//2+(E.q(6)+5)*2
aD(16,5+k//34,p and 2 or 0)return p and d(-9611)or d(-9612)
end
p=ai(100)<=62-k//3
aD(16,10+k//25,p and-2 or 0)return p and d(-9613)or d(-9614)elseif cr==12 and v then
local dM=L(v.need or 0,v.fund)
if dM>0 then a.pay('world',{v.home,'biz'},dM,'dream')end
v.fund,v.need=v.fund-dM,nil
if v.ch>=4 then aD(13);return d(-9615)end
v.ch,v.pr,v.rest,v.since=v.ch+1,0,by+(r.last and 200+ai(250)or 450+ai(600)),by
if v.k==2 then aD(15)end
return d(-9616)..G(r.ch[v.ch][1])..d(-9617)elseif cr==13 and v then
local t,f,x,g=v.q>=75 and 3 or v.q>=42 and 2 or 1,v.k,c.fame or{},v.p
local b=a.st.towns[v.home]v.st,v.e,c.fame=t,by,x
if v.fund>0 then a.pay('world','hero',v.fund,'dream');v.fund=0 end
be(10-t,r.t)if t>1 then
if f~=2 and f~=4 then x[b.id]=(x[b.id]or 0)+(f==3 and 15 or 20)*(t-1)end
if f==3 and t==3 then an({gain=1},{v=24000})end
if f==2 then eu(g,v.c,45*(t-1),ak:get(76)[10])end
if f==4 and not(c.home and c.home.own and c.home.town==b.id)then
for j=1,#b.plots do
local ed,p=w.at(b,j)if ed and ed.cap>0 and ed.cap<=8 and w.isOpen(b,j)and w.ownerOf(p)==0 then
a.st.outside=a.st.outside+w.numOf(p)b.plots[j]=w.setCond((p&~(255<<8))|2<<16,8)w.touch(b)c.home={town=b.id,plot=j,own=true}
break
end
end
end
end
aM(t==1 and 38 or 39,{f=g.f,n=g.n,s=g.s,age=g.age,g=t,id=f})end
end
zOo[63]=function()local H=a.st.dr
if not H then return end
local aC,v,D,h={},H.d,H.o,H.z
if v and not v.st then aC[1]=a.F(d(-9618),G(ak:get(v.k).t))end
if D.k and not D.fin then aC[#aC+1]=a.F(d(-9619),G(ak:get(42+D.k).t))end
if h.k and not h.fin then aC[#aC+1]=a.F(d(-9620),G(ak:get(53+h.k).t))end
return aC[1]and table.concat(aC,', ')or nil
end
zOo[64]=function(t,h,m,bv,n,ja)s.round(h,m+4,16,16,3)if bv then for f=0,1 do t:polyline({h+3,m+12+f,h+7,m+16+f,h+13,m+7+f})end end;(ja and s.bold or s.text)(h+26,m,n,19)end
zOo[65]=function(b,h,me,cr,i)return s.screens.ask({b,h,me,function()aD(cr,i)end})end
zOo[66]=function(e,g)if g.dr then e[#e+1]={'s',a.cap(G(g.dr))}end end
end
do
local Fe,Q,V,W,a,d,g1,jJ,w=Sim.coldEnv[7725]()
zOo[67]=function(g)return V(W().cash//100*g[1],g[2]*Q,(g[3]or 60000)*Q)end
zOo[68]=function(q)local H=q.ech
if H and H.sown then H.sown['ec_-']=nil end
local cj=H and H.due or{}for j=#cj,1,-1 do if cj[j].k=='ec_-'then table.remove(cj,j)end end
local p=q.scenes or{}for j=#p,1,-1 do
if p[j].id=='echo'and p[j].a.k=='ec_-'then table.remove(p,j)end
end
end
zOo[69]=function()local H=a.st.ech
return H and(H.lend and d(-10612)..a.money(H.lend.v)or H.w and d(-10613))or nil
end
zOo[70]=function(b,j)local m=jJ(b,j)local e=a.st and g1()[6]or 100
if m>0 and e~=100 and w.at(b,j).cap==0 then m=m*e//100 end
return m
end
zOo[71]=function(bK)
local A=a.st and bK and g1()[10]:match(bK..' (%-?%d+)')return Fe(bK)+(A and tonumber(A)or 0)end
end
do
local BN,E,G,L,N,Q,V,a,a6,aA,ag,ai,aq,bR,d,d3,dm,eS,gD,gU,iJ,ix,kV,mE,n1,oy,p,pM,q,vw=Sim.coldEnv[7726]()
zOo[72]=function()local k=0;for C,A in ipairs(q().g)do k=k+A.s end;return k end
zOo[73]=function()return p(1)*2+p(2)+p(3)+24+q().r//8-(a.st.hero.health<40 and 12 or 0)end
zOo[74]=function(b)local g=a.Town.pop(b);return g>=3000 and 3 or g>=800 and 2 or 1 end
zOo[75]=function(k,M,z)local bk='world'if M then z=z or E.town().id;bk={z,M};k=L(k,N(0,a.st.towns[z][M]))end
if k<=0 then return 0 end
aA(bk,'hero',k,'crime')
return k
end
zOo[76]=function(bB,...)a.Press.note('case',bB,0,...)end
zOo[77]=function(M,ab,K)return ai(100)<=60+(ab or 0)and a.Law.crime(M,E.town().id,K or 0)end
zOo[78]=function(k)local c=a.st.hero;E.fx({health=-L(k,N(0,c.health-6))},'violence')end
zOo[79]=function(bB,...)local c=a.st.hero
if type(bB)=='table'then n1(bB,...)end
c.hurt,c.health={violence=999},0
E.die()end
zOo[80]=function(u,aG,oA)
local c,n,kl=a.st.hero,q(),a.st
local aj=(c.jail or c.army)and d(-10770)or u>0 and c.energy<u+8 and d(-10771)or oA and n.l==kl.day and d(-10772)
or kl.min+aG>a.DAY and d(-466)if aj then a.note(aj);return end
kl.min,c.energy=kl.min+aG,c.energy-(u>0 and E.tire(u)or 0)if oA then n.l=kl.day end
return true
end
zOo[81]=function(D,i,h)
local n,z=q(),E.town().id
if D.lose then h=bR(D.lose=='m'and i.m or D.lose*Q)end
if D.buy then bR(D.buy*Q,'biz')end
if D.get then h=d3(D.get=='m'and h or ai(D.get)*Q,'folk')end
if D.gm then h=d3(i.m,'folk')end
if D.lp then h=bR(a.st.hero.cash*D.lp//100+ai(6)*Q)end
if D.gt then h=d3((D.gt[1]+ai(D.gt[2])+i.c*D.gt[3])*Q,D.gt[4]or'folk')end
if D.stock then a.st.hero.stock=a.st.hero.stock+1 end
if D.rw then h=d3(i.ms.r*D.rw//100,'biz',i.ms.t);n.en=n.en+1 end
if D.ms then n.ms=i.ms end
if D.fx then E.fx(D.fx)end
if D.hurt then iJ(D.hurt+ai(D.hr or 1)-1)end
if D.nm then n.r=V(n.r+D.nm,0,100)end
if D.ht then kV(D.ht)end
if D.set then n[D.set]=a.st.day+D.days+ai(D.rd or 1)end
if D.law then a.Law.crime(D.law,z,0,true)end
if D.gl then for C,A in ipairs(n.g)do A.l=A.l+D.gl end end
if D.kl then n.k=n.k+1;if i.bs then n.dd[z]=(n.dd[z]or 0)+1 end end
if D.tf then
local y=V((n.tf[z]or 0)+D.tf+ai(D.tr or 1)-1,0,D.cap or 100)n.tf[z]=y>0 and y or nil
if y>=100 and not n.crown then n.crown=true;n1({'2eL','2eL'},a.Town.pair(E.town()))end
end
if D.mug then
local k,r=oy(),BN[i.w]i.u,i.b,i.pre=k//2-r+(D.mug==2 and(r>=45 and-10 or 15)or 0),r-k,D.mug==2 and G(vw:get(3)[r>=45 and 2 or 1])or''return dm(vw:get(D.mug),i)end
if D.die then return gD(D.die,aq(h or 0),i.bs)end
local m=D.try
if m then
local f=m[2]m=f=='r'and(n.r>=m[1]and 100 or 0)or f=='p'and m[1]or V(m[1]+(f=='n'and oy()or f=='l'and p(6)*6 or f=='c'and p(5)*8 or f=='g'and pM()
or f=='t'and n.r//3+p(5)*5+p(4)*2 or i[f]or 0),5,95)return dm(ai(100)<=m and D.ok or D.bad,i,h)end
m=(i.pre or'')..ag(G(i.w==4 and D.sf or D.s),aq(h or 0),i.bs)if D.cr and mE(D.cr,D.ca)then return m..G(i.w==4 and D.lf or D.ls)end
return D.lt and m..G(D.lt)or m
end
zOo[82]=function(i,f)local m3=ix:get(i.k).o
if type(m3)=='number'then m3=ix:get(m3).o end
return m3[f]end
zOo[83]=function(b)local k,kl=q().dd[b.id]or 0,a.st.seed
return G(gU:get(1)[a6(kl,b.id*7,731+k)%6+1])..' '..G(gU:get(2)[a6(kl,b.id*11,733+k)%7+1]),12+eS(b)*14+(10-a.Civic.scales(b).safe)*3+a6(kl,b.id,735+k)%15
end
zOo[84]=function(z,y)return y*(6+eS(a.st.towns[z])*11)*(y>=100 and 14 or 10)//1000*Q end
end
Sim.ov=zOo error('',0)
