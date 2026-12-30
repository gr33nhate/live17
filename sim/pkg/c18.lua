local zOo={}
do
local E,G,H8,I,M,N,R,S,Y,_,a,aB,ah,au,bE,bi,bx,cG,d,d5,dJ,eZ,ef,gI,j6,jE,js,kW,pa,re,s,wI,y,y1,y5,yq,yr=Sim.coldEnv[4644]()
zOo[1]=function()local c=E.town()if a.year()>=1998 then return 3 end
if y.has(c,'bank')then return y.pop(c)>=1500 and 10 or 25 end
if a.year()>=1905 and y.has(c,'mail')then return 25 end
end
zOo[2]=function(k)local A,b,x=dJ(),S(),eZ()local p=A.a and A.a[k or 0]if not p then return{{'h',d(-6013)}}end
local D=A.own[k]local e={{'h',jE(p)},{'s',pa(p)},{'img',150,function(t,h,m,r)
s.bold(h,m,au(p.p),26);s.text(h+200,m+8,d(-6038)..yq(p),18)s.round(h-2,m+40,r+4,104);yr(t,p,h+4,m+48,r-8,88)end},{'t',D and ah(d(-6039),D.n,au(wI(p,D.n)),au(D.b))or d(-6040)},
{'s',x and d(-6041)..d5(x)or d(-6042)}}if p.k==2 and not p.dead then
e[#e+1]={'t',bx(p)}e[#e+1]={'b',d(-6043),function()
if not gI(120)then return end
p.s,p.r=a.st.day,p.x and 0 or p.v*100//p.p
E.fx({energy=-8})end,nil,b.town~=p.c and d(-6044)..y.name(a.st.towns[p.c])..'.'or nil}if p.x and p.r==0 and p.s and a.st.day-p.s<=120 then
e[#e+1]={'b',d(-6045),function()
js(A,k,p)local c=E.town()aB(c.biz>=60*R and{c.id,'biz'}or'world','hero',60*R,'story')bi(c.id,10)a.note(cG(d(-6046)))
a.news({'1UV','1UV'},0,re(p))end}end
end
if x and not p.dead then
e[#e+1]={'b',d(-4361),function()s.sum(d(-6048),d(-6049),b.cash,d(-6050),function(w)I.buy(k,w)end)
end,nil,b.cash<=0 and d(-795)or nil}end
if D then e[#e+1]={'g',{d(-6051),function()I.sell(k,true)end},{d(-6052),function()I.sell(k)end}}end
return e
end
zOo[33]=function(z,j)if j and j~=0 then return a.Self.fame(z,j)end local b=S();return b.fame and b.fame[z]or 0 end
zOo[34]=function(z)local j=bi(z)return j>=50 and d(-5851)or j>=15 and d(-5852)or j>-15 and d(-5853)or j>-50 and d(-5854)or d(-5855)
end
zOo[35]=function(e,p,rZ,l3,zV)e[#e+1]={'img',104,function(t,h,m)a.Face.who(t,h,m,0.85,p)s.bold(h+104,m+6,ah(d(-5856),p.age),19);s.text(h+104,m+34,s.pick(354,17,rZ,(rZ:gsub('^[^:]*: ',''))),17)if l3 then s.text(h+104,m+58,l3,16)end
if zV then s.text(h+104,m+80,zV,16)end
end}end
zOo[36]=function(c)if not y.has(c,'ads')then return end
local C=dJ().j[c.id]or{r=0}local p=bE(c.id*1000,3000)p.j,p.honest=C,p.tm==2 or p.tm==3
return p
end
zOo[37]=function()local c,b=E.town(),S()
local p=H8(c)if not p then return{{'h',d(-6147)},{'t',d(-6148)}}end
local C,aa=p.j,a.st.day
local e={{'h',_.name(p)}}y1(e,p,d(-6149),p.honest and d(-6150)or d(-6151),y5(c.id))
e[#e+1]={'t',C.r>=25 and d(-6152)or C.r<=-25 and d(-6153)
or d(-6154)}e[#e+1]={'s',(C.hush or 0)>aa and d(-6155)or(C.paid or 0)>aa and d(-6156)or C.r>=25 and d(-6157)
or C.r<=-25 and d(-6158)or d(-6159)}if C.last and aa-C.last[1]<7 then e[#e+1]={'s',d(-6160)..ah(G(j6:get(C.last[3]and'pro'or'con')[C.last[2]]),E.name())}end
local ap=(25+(y.pop(c)>=3000 and 60 or 40))*R
local function aJ(aY,aG,aZ,fv,dE)e[#e+1]={'b',aY,function()if C.day==aa then return a.note(d(-6161))end
if not gI(aG)then return end
C.day=aa
dJ().j[c.id]=C
a.note(aZ())end,fv,dE}end
aJ(d(-6162),60,function()C.r=M(100,C.r+5+a.rnd(5));return d(-6163)end)
aJ(d(-6164),90,function()C.int=aa;return d(-6165)..kW(c,C,C.r>-25)end,nil,aa-(C.int or-99)<28 and d(-6166)or nil)aJ(d(-6167),60,function()
if p.honest then C.r=N(-100,C.r-35);return d(-6168)..kW(c,C,false)end
aB('hero',{c.id,'folk'},ap,'bribe')C.paid,C.r=aa+120,N(C.r,20)return d(-6169)
end,au(ap),b.cash<ap and d(-226)or nil)aJ(d(-6170),60,function()if ef(Y(20+(p.tm==4 and 30 or 0)+E.q(1)*6,5,85))then C.hush,C.r=aa+180,M(C.r,-20);return d(-6171)end
C.r=N(-100,C.r-40)return d(-6172)..kW(c,C,false)end)return e
end
end
do
local I,a,ah,d,s,wd=Sim.coldEnv[4670]()
zOo[3]=function(k)
local g=a.st.fam and a.st.fam.kids[k]local e={{'h',d(-3971)}}if not g or g.away or ah.age(g)>=18 then return e end
e[#e+1]={'r',ah.kidName(g),I.style(g)}e[#e+1]={'s',d(-13089)}
if g.review then e[#e+1]={'r',d(-13090),tostring(math.max(0,(g.review-a.st.day+6)//7))}end
for j,u in ipairs(wd)do
e[#e+1]={'b',a.T(u[1]),function()if g.style~=j then g.style,g.review=j,a.st.day+336 end
a.save();s.back()end,a.T(u[5])}
end
e[#e+1]={'b',d(-13091),function()g.style,g.review=nil,nil;a.save();s.back()end}return e
end
end
do
local P,U,a,ap,d,s=Sim.coldEnv[4674]()
zOo[4]=function(b,c,k,j)local u=P[j]if not u then return d(-13226)end
if j==11 and(b.town==(b.startTown or b.born)or b.visited and b.visited[b.town])then
return d(-13227)end
if j==1 and a.W.around(c,'w')==0 then return d(-13228)end
if j==2 and a.W.around(c,'f')==0 then return d(-13229)end
if j==7 and a.year()<1888 then return d(-13230)end
if j==9 and not(b.home and b.home.town==c.id)then return d(-13231)end
if b.cash<ap(u)then return d(-13232)end
end
zOo[5]=function(j)j=P[j]and j or 1
local b,u=a.st.hero,P[j]local e={{'h',a.T(u[1])},{'r',d(-13239),a.money(ap(u))},{'r',d(-301),'-'..u[4]},{'r',a.T(U.SK[U.SKBY[u[2]]][2]),tostring(U.sk(u[2]))},{'t',d(-13240)},
s.action('hobby',nil,j),{'b',b.favorite==j and d(-13241)or d(-13242),function()b.favorite=j;a.save()end},{'b',d(-13243),s.link('schedule')}}return e
end
zOo[63]=function(e,b)e[#e+1]={'bar',d(-301),b.stress or 0,b.stress or 0}e[#e+1]={'bar',d(-302),b.burnout or 0,b.burnout or 0}
end
end
do
local E,X,_,a,ba,d,f8,gh,hd,jE,jS,s,y=Sim.coldEnv[4637]()
zOo[6]=function(i7)if i7>=80 then return d(-2750)elseif i7>=55 then return d(-2751)elseif i7>=30 then return d(-2752)elseif i7>=12 then return d(-2753)end
return d(-2754)end
zOo[7]=function()local b,c=a.st.hero,E.town()local e={{'h',d(-999)}}if#b.pp==0 then e[#e+1]={'t',d(-2786)}end
for B,f in ipairs(b.pp)do
e[#e+1]={'b',_.name(f),function()s.go('person',f)end,(f.town~=c.id and y.name(a.st.towns[f.town])..' · 'or'')..hd.tier(f.rel)..' · '..f.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for B,D in ipairs(A.owed)do e[#e+1]={'r',d(-2787),jE(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2788)}return e
end
zOo[17]=function(f)if type(f)=='table'and f.rel then for B,p in ipairs(a.st.hero.pp)do if p==f then return end end end
return{{'h',d(-999)},{'t',d(-2784)},{'b',d(-772),function()s.back()end}}end
zOo[18]=function(f)local e=f8(f)if e then return e end
e={gh(f)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',_.about(f)}
a.Pulse.about(e,f)e[#e+1]={'b',d(-2789),function()hd.open(f);s.go('talk',f)end,nil,ba(f)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=X.by[z]local am,Q=X.can(i,nil,f)if not am or Q~='other'then
e[#e+1]={'b',a.T(i.name),function()
local W=X.run(i,nil,f)if a.st.hero.dead then a.forget();s.home('dead')elseif W and z=='stay'then a.save();s.home('hero')end
end,jS(i),am}end
end
for B,aZ in ipairs(s.personMore)do aZ(e,f)end
return e
end
end
do
local dr,jj,no,q_,rh,t8,y=Sim.coldEnv[4635]()
zOo[8]=function(c,k)return y.at(c,k)and no(c,k)//25 or 0 end
zOo[39]=function(c,g,bP,r)return rh(dr(bP,g,r and q_:get(r)[2])+(g.cap>0 and t8(((jj:get(g.id)or jj:get('hut'))[1]).up)or 0),c)end
zOo[40]=function(g)return(jj:get(g.id)or jj:get('hut'))[1]end
end
do
local AS,Aj,CQ,C_,Ca,D6,Dd,E,Ee,G,K,N,R,S,X,Y,_,a,ag,bK,c2,cG,cV,d,dK,du,ek,fd,gG,gf,j_,kW,ko,nC,nL,oZ,om,on,pY,rp,s,se,tQ,ti,ud,wX,xp,y,zP,zS,zZz=Sim.coldEnv[4636]()
zOo[9]=function(z)local C=S().job;return C and C.town==z and C or nil end
zOo[10]=function()local q,a1,b=a.st,dK(),S()local z=b.town
if fd(100)<=30 then z=fd(#q.towns)end
local c=q.towns[z]local eu={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local Q=CQ[a.hash(q.seed,q.day,112)%#CQ+1]if c2.wave(Q)and(not a1.waves or(a1.waves[Q]or 0)<=q.day)then eu[#eu+1]=Q;eu[#eu+1]=Q end
end
if zS(z)and y.pop(c)>=150 then eu[#eu+1]='strike'end
if K.around(c,'w')>0 then eu[#eu+1]='flood'end
if fd(12)==1 and q.day>=3*336 and not(a1.war and q.day-a1.war<15*336)then eu={'war'}end
if#eu>1 and fd(4)==1 then eu[#eu+1]='crisis';eu[#eu+1]='boom'end
for B=1,4 do
local Q=eu[fd(#eu)]
local mA=Q==a1.last
for B,be in ipairs(a1.ev)do if ko(be,z)and(be.k==Q or j_:get(Q).land and j_:get(be.k).land)then mA=true end end
if not mA then a1.last=Q;c2.spawn(Q,z);return end
end
end
zOo[20]=function(l)return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
zOo[21]=function(m)m=tostring(m);for k=1,#nL//4 do if nL:sub(k*4-3,k*4)==m then return k end end end
zOo[22]=function(c)return G(gf('papers')[a.hash(a.st.seed,c.id,13)%6+1])end
zOo[23]=function(c)local v=a.st.day
local j=om(v)if y.has(c,'ads')then return j end
if y.has(c,'mail')then return v%28>=(y.pop(c)<150 and 4 or 1)and j or j-1 end
end
zOo[24]=function(j)for B,e_ in ipairs(dK().iss)do if e_.n==j then return e_ end end end
zOo[25]=function(ja,j,bX,F)local W,dE={},xp[ja]local m=(j-1)//12
for k=1,wX[ja]do
local eH=D6[dE+k]if not eH or m>=eH//10000 and m<=eH%10000 then W[#W+1]=k end
end
local co,vs=a.st.seed,#a.st.towns
for C=1,bX do
local k=W[(a.hash(co,ja*91,17)%#W+j*3+C)%#W+1]local i=a.hash(co,j*11+ja*5+C,3)%vs+1
local e=a.hash(co,j*13+ja*7+C,9)%vs+1
if e==i then e=e%vs+1 end
F[#F+1]={ja,'T',k,i,e,2+a.hash(co,j*5+C,ja)%8}
end
end
zOo[26]=function(j,c)local q,a1,b=a.st,dK(),S()local i={}local fc=0
for B,be in ipairs(a1.ev)do
if fc<2 then i[#i+1]={1,'E',be.k,be.town,be.left,be.nat};fc=fc+1 end
end
local ft=a1.plan
if ft and ft.day>q.day and fc<2 then i[#i+1]={1,'F',ft.k,ft.town};fc=fc+1 end
local C0=C_((j-1)//12)if C0 and fc<3 then i[#i+1]={1,'Y',C0};fc=fc+1 end
bK(1,j,3-fc,i)local x=b.fame and b.fame[c.id]or 0
if x>=40 then i[#i+1]={3,'H',c.id,x}else
local o=y.scan(c)local r,B,C=y.labour(c)i[#i+1]={3,'M',c.id,Y(58-(o.shut*2+o.ruins*3)*40//N(1,#c.plots)+(c.gov>0 and 6 or-10)+(C>=r and 6 or-6),15,88)}
end
bK(3,j,2,i)bK(4,j,2,i)if j%4==0 then i[#i+1]={4,'G',a.hash(q.seed,j,5)%4+1,0,0}else i[#i+1]={4,'K',(j*17+q.seed%1000)%ti.n+1}end
return i
end
zOo[27]=function(b,c)local j=ud(c)if not j then return d(-2143)end
if zP(j)then
if j<om(a.st.day)then return d(-2144)end
return d(-2145)
end
end
zOo[28]=function(u)local q=a.st
local function il(z)local c=q.towns[z or 0];return c and y.name(c)or'?'end
local Q=u[2]if Q=='local'then
local n=u[3]return a.Legacy.article(n)elseif Q=='T'then
local e_=u[3]<=wX[u[1]]and Ee:get(xp[u[1]]+u[3])
if not e_ then return'?',''end
local sP,Cf=q.towns[u[4]],q.towns[u[5]]local gE,cb=sP and a.W.natOf(sP)or se(),Cf and a.W.natOf(Cf)local qh={a=il(u[4]),b=il(u[5]),m=sP and Aj(sP)or'?',n=tostring(u[6]),l=G(on(gE)),k=G(cb and cb~=gE and(a.st.nn or 1)>1 and on(cb)or nC(u[4]+u[6],gE))}
local av=G(e_[2]):gsub('{n ([^|}]*)|([^}]*)}',function(FR,pX)return u[6]..' '..(u[6]<5 and FR or pX)end)return(G(e_[1]):gsub('{(%a)}',qh)),(av:gsub('{(%a)}',qh))elseif Q=='E'or Q=='F'then
local g=j_:get(u[3])if not g then return'?',''end
local aI=(u[4]or 0)>0 and u[4]or nil
local b8=aI and il(aI)or G(on(u[6]or se()))if Q=='E'then return G(g.t)..' · '..b8,G(g.e)..a.F(d(-2147),u[5]),aI end
return d(-2148)..G(g.t)..' · '..b8,d(-2149)..G(g.e),aI
elseif Q=='Y'then
local m=ek:get(u[3])return d(-2150),m and G(m[2])or''elseif Q=='J'then
local g=ag.list[u[4]]local b3=u[10]and g and a.Work.postName(g.id,u[10],u[5],a.year())or a.T(ag.tier[u[5]].name)return il(u[3])..' · '..a.money(u[6])..d(-825),
(u[9]and a.F(d(-2151),g and a.T(g.name)or'?',b3,u[7],a.span(u[9]))or a.F(d(-2152),g and a.T(g.name)or'?',b3,u[7],u[8])),u[3]
elseif Q=='D'then
return il(u[3])..d(-2153),d(-2154)elseif Q=='U'then
return d(-2155),a.F(d(-2156),il(u[3]),a.span(u[4])),u[3]
elseif Q=='M'then
local c=q.towns[u[3]]local l=u[4]return d(-2157)..(c and Aj(c)or'?'),il(u[3])..d(-2158)..Y((l+5)//10,1,9)..d(-2159)..(l>=60 and d(-2160)or l>=45 and d(-2161)or d(-2162))
elseif Q=='H'then
return d(-2163),E.name()..d(-2164)..il(u[3])..d(-2165)
elseif Q=='K'then
return d(-2166),G(ti:get(u[3])or ti:get(1))elseif Q=='G'then
local p=u[3]local l
if p==1 and u[4]>0 then l=a.F(d(-2167),il(u[4]),u[5])
elseif p==2 and u[4]>0 then l=a.F(d(-2168),il(u[4]),u[5])elseif p==3 and u[5]>0 then l=a.F(d(-2169),u[5])
else l=d(-2170)end
return d(-2166),l
end
return'?',''end
zOo[29]=function()local q,a1,b,c=a.st,dK(),S(),E.town()local j=ud(c)local e_=zP(c2.view or j or 0)if not e_ then
c2.view=nil
local e={{'h',AS(c)},{'s',d(-2256)}}if j then
if zZz.fR5.n~=j or zZz.fR5.t~=c.id or zZz.fR5.st~=q or zZz.fR5.ru~=a.tongueNo then zZz.fR5={n=j,t=c.id,st=q,ru=a.tongueNo,s=(kW(rp(j,c)[1]))}end
e[#e+1]=du(pY(j))e[#e+1]={'t',d(-2257)..'«'..zZz.fR5.s..'».'}e[#e+1]={'t',d(-2258)}
local i=X.by[y.has(c,'ads')and'issue'or'issue2']e[#e+1]={'b',cG(d(-2259)),function()X.run(i)if b.dead then a.forget();s.home('dead')else zZz.m44=1;a.save()end
end,a.span(i.mins),X.can(i)}else
e[#e+1]={'t',d(-2260)}
end
if#a1.iss>0 then
e[#e+1]={'b',d(-2261),function()c2.view=a1.iss[#a1.iss].n;zZz.m44=1 end}end
return e
end
local e={{'h',AS(q.towns[e_.c]or c)..' · '..pY(e_.n)},Ca({d(-2262),d(-2263),d(-2264),d(-2265)},zZz.m44,function(v)zZz.m44=v end)}
local c7
for B,u in ipairs(e_.a)do
if u[1]==zZz.m44 then
local b3,fz,cM=kW(u)c7=true
e[#e+1]=du(b3)e[#e+1]={'t',fz}if cM and cM~=c.id and q.towns[cM]then e[#e+1]={'b',d(-2254)..': '..y.name(q.towns[cM]),function()s.go('trip',cM)end}end
e[#e+1]=gG()end
end
if zZz.m44==4 then
local f5=oZ:get(e_.ad)or oZ:get(1)e[#e+1]=du(d(-1803))e[#e+1]={'t',G(f5[1])}if e_.done then e[#e+1]={'s',d(-2266)}elseif e_.n~=j or e_.c~=c.id then e[#e+1]={'s',d(-2267)}
else
e[#e+1]={'b',cG(G(f5[2])),function()q.min=q.min+f5[3]b.energy=N(0,b.energy-E.tire(f5[4]))e_.done=true
local Ad=not f5[7]or fd(100)<=60
local ar=Ad and f5[5]or{cash=(f5[5].cash or 0)<0 and f5[5].cash or nil}a.note(cV('ad',b.town,{f5[1],f5[6]and(Ad and f5[6]or f5[7])or Dd},tQ(ar,c)))
a.save()end,nil,b.energy<E.tire(f5[4])+5 and d(-1924)or(f5[5].cash or 0)<0 and b.cash<-f5[5].cash*R and d(-226)or q.min+f5[3]>a.DAY and d(-466)or nil}
end
elseif zZz.m44==2 and not c7 then e[#e+1]={'t',d(-2268)}end
e[#e+1]={'gap',8}local V=1
for k,h in ipairs(a1.iss)do if h==e_ then V=k end end
local t={'g'}local function as(A,aY)t[#t+1]={aY or pY(A),function()c2.view=A;s.page=1 end}end
if V>1 then as(a1.iss[V-1].n)end
if V<#a1.iss then as(a1.iss[V+1].n)elseif j and e_.n<j then as(j,d(-2269))end
if#t>1 then e[#e+1]=t end
return e
end
zOo[30]=function(j,aE)local gF=a.st.nn or 1
if gF<2 then return gf('far')[j%4+1]end
local g=j%(gF-1)+1
if g>=(aE or se())then g=g+1 end
return on(g)end
zOo[31]=function(c)if a.Civic and a.Civic.mayor then return a.Civic.mayor(c)end
local n=a.hash(a.st.seed,c.id,77)return _.name({f=false,n=n%12+1,s=n//12%16+1})end
end
do
local a=Sim.coldEnv[4646]()
zOo[11]=function(bO,aI,...)if a.Press then a.Press.note('town',bO,aI,...)else a.news(bO,aI,...)end end
end
do
local G,a,aX=Sim.coldEnv[4663]()
zOo[12]=function(b)if b.home and b.home.town==b.town then return a.Civic.wardInfo(aX.town(),G.wardOf(b.home.plot))end
end
zOo[32]=function(Q)local b=a.st.hero
b.periods=b.periods or{}b.periods[Q]=(b.periods[Q]or 0)+1
end
end
do
local a=Sim.coldEnv[4678]()
zOo[13]=function(n)if not n then return end
for B,p in ipairs(a.st.hero.pp)do if n.uid and n.uid==p.uid or not n.uid and(p.f and true or false)==n.f and(p.n or 1)==n.n and(p.s or 1)==n.s then return p end end
end
end
do
local _,a,d,dY,s=Sim.coldEnv[4684]()
zOo[14]=function(f,b,gW)if not f.age or f.age<18 or f.mate or f.kin or not f.work then return end
local q=a.st
local lz=a.Memory.id(f)local fg=a.hash(q.seed,lz,gW,731)local jl=f.aim or a.hash(q.seed,lz,77)%3+1
f.aim=jl
local qG=f.work>0
local g0=qG and(f.grade or 1)or 0
local aH=f.means or 45
f.means=a.clamp(aH+(qG and g0+1 or-4)+(jl==3 and 1 or 0)+fg%9-5-(f.children or 0),0,100)if aH<80 and f.means>=80 or aH>15 and f.means<=15 then
a.news(f.means>=80 and{'3sq','3sq'}or{'3sr','3sr'},0,_.full(f))
end
if not f.wed and fg//10%100<(jl==2 and 5 or 2)then
f.wed=gW
a.news(f.ex and{'3ss','3ss'}or{'3st','3st'},0,_.full(f))elseif f.wed and gW-f.wed>=10 and f.age<45 and(f.children or 0)<3 and fg//1000%100<(jl==2 and 4 or 2)then
f.children=(f.children or 0)+1;f.wed=gW
a.news({'3su','3su'},0,_.full(f))end
if qG and g0<3 and fg//100000%100<(jl==1 and 8 or 3)then
g0=g0+1
if g0==3 and a.Career.member(b,2)==f and not b.job.chiefDay and a.Scene.push('newchief',{uid=lz})then
local we=b.job.team
we[1],we[2]=lz,we[1]b.job.chiefDay=q.day
else a.news({'3sv','3sv'},0,_.full(f))end
end
f.grade=math.max(1,g0)if f.town==b.town and f.rel+dY.trait(1)+dY.trait(3)>=65 and f.means>=55 and b.stock<3 and fg%4==0 then
f.means=f.means-6;b.stock=b.stock+2
a.news({'3sw','3sw'},0,_.full(f))end
end
zOo[15]=function()
return{{'h','Life17 '..a.ver},{'r',d(-15844),a.memKB()..' KiB'},{'r',d(-15845),a.Log.peak..' KiB'},{'s',a.Log.at..' · '..tostring(a.bankMode)},{'b',d(-789),s.link('log')},{'b',d(-15846),function()a.collect()end}}
end
end
do
local Bc,Ds,E,a,aV,bs,d,s=Sim.coldEnv[4676]()
zOo[16]=function()local b=a.st.hero
local e={{'h',d(-13451)},{'t',d(-13454)}}
local cl,fL={},{}for k=1,a.Perks.LIST.n do
local u=a.Perks.LIST:get(k)if b.perks and b.perks[u[1]]then cl[#cl+1]=u else fL[#fL+1]=u end
end
if#cl==0 then e[#e+1]={'s',d(-13455)}end
for B,u in ipairs(cl)do e[#e+1]={'r',a.T(u[2]),u[7]and d(-13456)or''};e[#e+1]={'s',a.T(u[4])}end
e[#e+1]={'s',d(-13457)}for B,u in ipairs(fL)do if not u[7]then e[#e+1]={'t',a.T(u[2])..': '..a.T(u[3])..'.'}end end
return e
end
zOo[49]=function()local e={{'h',d(-12756)},{'t',d(-13460)}}for B,t in ipairs(a.Rep.G)do
e[#e+1]={'r',a.T(a.Rep.NAME[t]),a.Rep.word(a.Rep.get(t))}e[#e+1]={'s',a.T(a.Rep.GIVES[t])}end
return e
end
zOo[64]=function()local b=a.st.hero
local e={{'h',d(-13442)},{'s',d(-13443)}}a.Mind.rows(e,b)e[#e+1]={'g',{d(-13444),s.link('biography')},{d(-13445),s.link('schoolmates')}}
e[#e+1]={'b',d(-13237),s.link('leisure')}for k=1,6 do e[#e+1]={'bar',a.T(E.STATS[k][1]),Bc(bs.q(k)),bs.q(k)+4}end
e[#e+1]={'s',d(-13446)}for k=7,13 do e[#e+1]={'bar',a.T(bs.SEC[k-6]),Bc(bs.q(k)),bs.q(k)+4}end
e[#e+1]={'s',d(-13447)}local c7
for B,J in ipairs(Ds)do
local w=aV.trail(J[1])if math.abs(w)>=2 then
c7=true
local ab=a.T(w>0 and J[2]or J[3])e[#e+1]={'r',ab,math.abs(w)>=6 and d(-13448)or d(-13449)}
end
end
if not c7 then e[#e+1]={'t',d(-13450)}end
e[#e+1]={'b',d(-13451),s.link('perks')}e[#e+1]={'b',d(-13452),s.link('skills')}
e[#e+1]={'b',d(-13453),s.link('rep')}e[#e+1]={'b',d(-12753),s.link('deeds')}return e
end
end
do
local AT,AU,E,EH,EP,G,M,S,a,b3,bc,bp,cG,d,dK,eH,eZ,ek,m0,mC,nA,s,x3,x9,xV,y=Sim.coldEnv[4647]()
zOo[19]=function()local b,aa=S(),a.st.day
local C=b.jail
if not C then return{{'h',d(-8018)}}end
local cI=not C.kind and aa-C.day>28
local e={{'h',d(-8019)},{'s',bp(C)},{'t',d(-8020)..mC(C.ch)..'. '..(C.kind=='death'and d(-8021)or C.kind=='life'and d(-8022)or eH(C.total)..'.')}}
b3(e,d(-8023))e[#e+1]={'s',C.app and d(-8024)or cI and d(-8025)
or d(-8026)}if not C.app and not cI then
for gq=1,2 do
local j=eZ(C.total,60,15,gq==2)
e[#e+1]={'b',(gq==2 and d(-8027)or d(-8028))..bc(xV(C,gq==2)),function()EH(C,gq==2)end,a.money(j),b.cash<j and d(-7977)..a.money(j)..'.'or nil}end
end
b3(e,d(-8029))local ep=C.beg and 168-(aa-C.beg)or 0
e[#e+1]={'s',d(-8030)}
e[#e+1]={'b',d(-8031)..bc(x3(C)),function()EP(C)end,nil,ep>0 and d(-8032)..ep..'.'or nil}
b3(e,d(-8033))ep=x9(C)-C.served
e[#e+1]={'s',C.kind=='death'and d(-7910)or ep>0 and d(-8034)..eH(ep)..'.'
or d(-8035)}if ep<=0 then e[#e+1]={'b',d(-8036)..bc(AU(C)),AT}end
return e
end
zOo[38]=function()local b=S()local C=b.jail
if not C then return{{'h',d(-8018)},{'b',d(-8040),function()s.home('place')end}}end
local lM,jS=nA:get('acts'),dK().terms
return{{'h',d(-8041)..y.name(E.town())},{'s',bp(C)..(jS>1 and d(-8042)..jS or'')},
{'bar',d(-457),b.health},{'bar',d(-8043),100-b.mood},{'bar',d(-8044),C.resp},{'bar',d(-8045),C.guard},{'img',28+#lM*46,function(B,h,m,r)s.bold(h,m+2,d(-8046),19)
for k,i in ipairs(lM)do
local bu,bn=m+28+(k-1)*46,C.act==k
s.round(h,bu,r,42)if bn then s.round(h+3,bu+3,r-6,36,6);s.fill(h+10,bu+9,8,8)end
s.bold(h+(bn and 26 or 12),bu+2,G(i[1])..(k==6 and C.dig>0 and' · '..C.dig..'%'or''),18)s.text(h+12,bu+22,cG(G(i[2])),15)
s.hit(h,bu,r,42,function()C.act=k end)end
end},{'g',{d(-8047),function()m0(28)end},{(C.kind or C.left>=ek)and d(-8048)or d(-8049),function()m0(M(ek,C.kind and ek or C.left))end},C.dig>=100 and{d(-8050),s.link('breakout')}or{d(-8051),AT},{d(-8052),s.link('plea')}}}
end
end
do
local Eh,G,Y,a,aI,aM,aX,ag,ci,d,gb,s,s4,vZ,vo,xz,y,zZz=Sim.coldEnv[4665]()
zOo[41]=function(g)return g.cap>0 or g.id=='farm'or g.id=='fishery'or g.id=='sawmill'end
zOo[42]=function()if not zZz.T0.home then return ag.list[ag.by[zZz.T0.kinds[zZz.T0.n]]]end
return ag.list[ag.by[zZz.T0.p==4 and'offices'or zZz.T0.p==1 and(zZz.T0.w==1 and'hut'or'house')or zZz.T0.fl<=3 and'rows'or'tenement']]
end
zOo[43]=function()return math.min(xz[zZz.T0.w],zZz.T0.p==1 and 2 or 5)end
zOo[44]=function(g)if not(zZz.T0.home and zZz.T0.fl)then return aX.plan(g)end
local aM,n=aX.plan(g),{}for x=1,zZz.T0.fl do
local p=''for o=1,zZz.T0.rm do
local h=zZz.T0.p==1 and(aM[x]and aM[x]:sub(o,o)or'')or zZz.T0.p==4 and'f'or zZz.T0.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
n[x]=p
end
return n
end
zOo[45]=function(c,g)return aX.cost(c,g,vZ(g),zZz.T0.w)end
zOo[46]=function(c)return not(zZz.T0.at and y.ownerOf(c.plots[zZz.T0.at])==2)end
zOo[47]=function(i)
local c=aI(i)if not c then return{{'h',d(-12772)}}end
if zZz.T0.a~=i then
zZz.T0={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local g=ci()zZz.T0.w=(zZz.T0.home or not s4(g))and 2 or 1
end
local e={{},{'s',y.name(c)..d(-12773)}}
if zZz.T0.home then
e[#e+1]={'t',d(-12774)}for j,ay in ipairs(Eh)do e[#e+1]={'b',(zZz.T0.p==j and'[x]  'or'[  ]  ')..G(ay),function()zZz.T0.p=j;if j>1 and zZz.T0.rm<3 then zZz.T0.fl,zZz.T0.rm=2,4 end
end}end
elseif#zZz.T0.kinds>1 then
local aO={'g'}for j,z in ipairs(zZz.T0.kinds)do aO[#aO+1]={G(ag.list[ag.by[z]].name),function()zZz.T0.n=j end,zZz.T0.n==j}end
e[#e+1]=aO
end
local g=ci()if not g.open then
e[#e+1]={'t',d(-10082)}local aO,dd={'g'},a.year()for r=1,aX.walls().n do
local h=aX.walls():get(r)if dd>=h[4]and(r~=1 or s4(g))then aO[#aO+1]={G(h[1])..(zZz.T0.home and a.F(d(-12775),xz[r])or''),function()zZz.T0.w=r end,zZz.T0.w==r}end
end
e[#e+1]=aO
if not s4(g)then e[#e+1]={'s',d(-12776)}end
end
if zZz.T0.w==1 and not s4(g)then zZz.T0.w=2 end
g=ci()local nn=aX.walls():get(zZz.T0.w)if zZz.T0.home then
local ak=gb()zZz.T0.fl,zZz.T0.rm=Y(zZz.T0.fl,1,ak),Y(zZz.T0.rm,1,5)
g=ci()if ak>1 then e[#e+1]={'slide',d(-12777),zZz.T0.fl,ak,function(w)zZz.T0.fl=w end}else e[#e+1]={'r',d(-12777),'1'}end
e[#e+1]={'slide',d(-12778),zZz.T0.rm,5,function(w)zZz.T0.rm=w end}e[#e+1]={'s',d(-12779)}
else
local j=0
for B,n in ipairs(vZ(g))do j=j+#n end
e[#e+1]={'s',a.F(d(-12780),j)}end
e[1]={'h',a.F(d(-12781),G(g.name))..(g.open and''or', '..a.lower(G(nn[1])))}
local O=aM(c,g)e[#e+1]={'r',d(-7427),a.money(O)}if zZz.T0.who=='hero'and vo(c)then e[#e+1]={'r',d(-12782),a.money(y.land(c))}end
if not g.open then e[#e+1]={'s',a.F(d(-12783),a.lower(G(nn[1])),nn[2])}end
e[#e+1]={'b',d(-12784),function()s.go('tender',i)end}return e
end
end
do
local d=Sim.coldEnv[4619]()
zOo[48]=function(j)return j>=60 and d(-448)or j>=25 and d(-449)or j>=8 and d(-450)
or j>-8 and d(-451)or j>-25 and d(-452)or j>-60 and d(-453)or d(-454)end
end
do
local G,N,Y,a,aL,b9,d,f8,hI,lj,ll,y,zZz=Sim.coldEnv[4660]()
zOo[50]=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return f8()end
local c,k=q.towns[i.t],i.i
local g,f=y.at(c,k)if not g or y.condOf(f)==0 or b9.razing(c,k)then return f8()end
local bl,aA=y.condOf(f),lj(c,g,f)local L=c.id*1000+k
if zZz.bK0.key~=L then zZz.bK0={key=L,v=10,f=3}end
zZz.bK0.v=Y(zZz.bK0.v,math.min(bl+1,10),10)local e={{'h',a.F(d(-12658),G(g.name))}}e[#e+1]={'bar',d(-984),bl*10,bl}
if bl<9 then e[#e+1]={'slide',d(-12659),zZz.bK0.v-bl,10-bl,function(w)zZz.bK0.v=bl+w end,zZz.bK0.v..'/10',tostring(bl+1),'10'}end
e[#e+1]={'s',d(-12660)}
local n=c.rp and c.rp[k]if n then e[#e+1]={'note',a.F(d(-12661),n[1],b9.crewName(hI(c)[n[3]]or hI(c)[2]))}end
if not aA then e[#e+1]={'t',d(-12662)};return e end
local hv=zZz.bK0.v-bl
local o=hI(c)[zZz.bK0.f]local x=aL:get(o.k)local O=b9.price(o,y.fix(c,k),aA=='hero')//x[4]*x[4]*hv
e[#e+1]={'r',d(-953),a.money(O)..(aA=='hero'and d(-12663)or d(-12664))}
e[#e+1]={'r',d(-12665),a.F(d(-12666),hv*x[4])}local dE=hv<=0 and d(-12667)or ll(c,aA)<O and(aA=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',a.F(d(-12669),zZz.bK0.v),function()c.rp=c.rp or{}c.rp[k]={zZz.bK0.v,0,zZz.bK0.f,aA=='hero'and 1 or nil,aA=='hero'and o.cut or nil}a.note(a.F(d(-12670),a.People.name(o),zZz.bK0.v,hv*x[4]))
end,nil,dE}if n then e[#e+1]={'b',d(-12671),function()c.rp[k]=nil;if not next(c.rp)then c.rp=nil end end}end
e[#e+1]={'h',d(-12672)}b9.crewRows(e,c,y.fix(c,k)*N(1,hv),zZz.bK0.f,function(j)zZz.bK0.f=j end,aA)
return e
end
end
do
local dN=Sim.coldEnv[4623]()
zOo[51]=function(t,h,m,jL,f,dx)if not f.look then f.look=dN.random(f.f and 2 or 1,(f.n or 1)*977+(f.s or 1)*131+(f.f and 7 or 0))end
dN.draw(t,h,m,jL,f.look,f.age or 30,dx)end
end
do
local A9,Bu,E,G,Id,M,N,R,S,a,al,bc,d,de,dk,nW,p,qY,s,y,y8,zf,zz=Sim.coldEnv[4649]()
zOo[52]=function(aG,px)if a.st.min+aG>a.DAY then return d(-466)end
if px and S().energy<px+5 then return d(-8388)end
end
zOo[53]=function(aM)return aM>=66 and d(-8389)or aM>=52 and d(-8390)or aM>=40 and d(-4585)or d(-5677)
end
zOo[54]=function(c,g)for c1 in qY[g][1]:gmatch('%S+')do if y.has(c,c1)then return c1 end end
end
zOo[55]=function(c,g,j)return N(3*R,y.wage(c,420)//5*(80+j*45)//100*qY[g][3]//100*(100+p(5)*4)//100)
end
zOo[56]=function(g,j)local n=qY[g]return 58+p(1)*n[4]+p(2)*n[5]//2+p(3)*n[6]+de().dr//5-j*7-(g==3 and 3 or 0)end
zOo[57]=function(c,g)local b,A=S(),de()if not zz(c,g)then return d(-8460)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-8461)..v..'.'end
if dk.able(S(),'fight')then return d(-8462)end
if b.ill then return d(-8463)end
if b.health<45 then return d(-8464)end
if b.energy<35 then return d(-8465)end
return nW(120)end
zOo[58]=function()local b,A,c=S(),de(),E.town()local e={{'h',d(-8480)},{'s',d(-8481)..A.rw..d(-8482)..A.rl..(A.rwon>0 and d(-8483)..a.money(A.rwon)or'')..d(-8447)..A.dr}}
for g=1,3 do
local j=M(9,A.rr[g]+1)local eC,dP,aB=al:get('kind')[g],al:get('foe')[j],A9(c,g,j)local aA=zf[j*4+g]if not aA then aA={n=j,s=g+3,age=22+j*2};zf[j*4+g]=aA end
e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.72,aA)s.bold(h+88,m+2,G(eC[1])..(A.rch[g]and d(-8484)or d(-8485)..j..d(-8486)),20)
for k,aF in ipairs(s.wrap(G(eC[2]),16,356))do if k<3 then s.text(h+88,m+8+k*20,aF,16)end end
s.text(h+88,m+70,s.pick(370,16,G(dP[1])..d(-8487).. 2+j..d(-8488)..a.money(aB),G(dP[1])..', '.. 2+j..' · '..a.money(aB)),16)
end}local am=Id(c,g)if am then e[#e+1]={'s',am}else
e[#e+1]={'s',a.cap(G(dP[2]))..'. '..d(-8489)..bc(Bu(g,j))..'.'}local aO={'g',{d(-8490),function()y8(c,g,0)end}}local oK=M(b.cash,aB*2)
if oK>=2*R then aO[3]={d(-8491)..a.money(oK),function()y8(c,g,oK)end}end
e[#e+1]=aO
end
end
e[#e+1]={'s',d(-8492)}
return e
end
end
do
local d=Sim.coldEnv[4651]()
zOo[59]=function()return{{'h',d(-8543)},{'t',d(-8892)},{'t',d(-8893)},
{'t',d(-8894)},{'t',d(-8895)}}
end
end
do
local G,Jt,ag,cM,d,gv,hW,r1,rO,s,z9,zZz=Sim.coldEnv[4654]()
zOo[60]=function()local P=zZz.oC0==1 and ag().worlds or rO()local e={{'h',d(-10052)},s.tabs({d(-10053),d(-10054)},zZz.oC0,function(g)r1(g)()end)}
if not P[1]then
e[3]={'t',zZz.oC0==1 and d(-10055)or d(-10056)}end
for k=#P,1,-1 do
local u=P[k]local l=zZz.oC0==1 and d(-10057)..u.nn..' · #'..u.seed or z9(u)
e[#e+1]=zZz.oC0==1 and hW(G(u.n)..'  ·  '..u.y0,l,gv(G(u.n)..'?',l,d(-10058),Jt,u))or hW(G(u.n)..' ('..u.b..' — '..u.d..')',l,cM('bio',k))end
return e
end
end
do
local E,Y,a,aV,bs=Sim.coldEnv[4617]()
zOo[61]=function(k)if k<=6 then return E.q(k)end
local b,p,cH=a.st.hero,E.q,aV.trail
local a6=E.age()local vF=a.Perks and a.Perks.has or function()return false end
local w
if k==7 then w=(p(4)+p(2))//2+cH('brave')//3+cH('diligent')//4
elseif k==8 then w=(p(2)+p(5))//2+(a6>=35 and 1 or 0)+(aV.is('veteran')and 1 or 0)+(vF('iron')and 2 or 0)-((b.mood or 50)<25 and 1 or 0)elseif k==9 then w=(p(4)+p(6))//2+((b.edu or 0)>=2 and 1 or 0)+bs.sk('probe')//30
elseif k==10 then w=cH('diligent')//3+(aV.is('veteran')and 1 or 0)+((b.shifts or 0)>=600 and 1 or 0)-(cH('reckless')>2 and 1 or 0)elseif k==11 then
local gj=b.fame and b.fame[b.town]or 0
w=(b.job and b.job.tier>=3 and 1 or 0)+(aV.is('mayor')and 2 or 0)+gj//40+(a6>=40 and 1 or 0)+p(5)//2+bs.sk('lead')//40
elseif k==12 then w=Y((a6-20)//10,0,4)+bs.n('crisis')//3
else w=p(2)//2+bs.n('crisis')//2+(vF('second')and 1 or 0)+(vF('iron')and 1 or 0)end
return Y(w,-3,5)end
end
do
local a=Sim.coldEnv[4618]()
zOo[62]=function(z)local f=a.st and a.st.hero and a.st.hero.perks;return f and f[z]~=nil end
end
do
local Y,a,bn,c5,d,e7,gy,k9,t1,y=Sim.coldEnv[4650]()
zOo[65]=function()local q,b=a.st,a.st.hero
local Z=q.civ and q.civ.of
local c=Z and q.towns[Z.c]local e={{'h',d(-8645)}}
if not c or b.town~=c.id then e[2]={'t',d(-8646)};return e end
e[#e+1]={'t',d(-8647)}e[#e+1]={'s',a.F(d(-8648),Z.appr,a.money(c.gov))}
for B,u in ipairs(e7)do
if gy(u)then
local z,r=u[1],c5:get(u[1])local aa=bn(c,z)e[#e+1]={'h',a.T(r[1])}e[#e+1]={'s',a.T(r[2])}e[#e+1]={'s',d(-8649)..a.T(r[3])}e[#e+1]={'s',d(-8650)..a.T(r[4])}local ap=y.pop(c)*u[10]//100
if ap~=0 then e[#e+1]={'r',ap>0 and d(-8651)or d(-8652),a.money(ap<0 and-ap or ap)..d(-1733)}end
local ep=aa and q.day-aa<28 and d(-8653)
or Z.rday==q.day and d(-8654)or nil
e[#e+1]={'b',aa and d(-8655)or d(-8656),function()Z.rday=q.day
if aa then
k9(c,z)Z.appr=Y(Z.appr+(u[9]>0 and-u[9]or-u[9]//2),0,100)
a.note(a.F(d(-8657),Z.appr))else
t1(c,z)Z.appr=Y(Z.appr+u[9],0,100)a.note(a.F(d(-8658),Z.appr))
end
end,aa and d(-8659)or nil,ep}end
end
return e
end
end
do
local Bx,G,I,Im,N,R,a,ah,au,bS,d,ed,jK,k0,kQ,s,tH,v_,wT,y=Sim.coldEnv[4643]()
zOo[66]=function()local b=a.st.hero
local T=b.job
if not T or T.tier<2 then return end
local n=jK(a.st.towns[T.town],T.plot)local h=n and n[5]if not h then return end
if kQ[h]then return T.tier==2 and not(n.was and a.year()<1912)and h or nil end
return'call',h
end
zOo[67]=function()local q,b,r=a.st,a.st.hero,bS()
local o=r.run
if o and b.town~=o.to then r.run=nil;o=nil end
if o then
local b6,b1=o.km,o.m
return{{'h',y.name(q.towns[o.h])..' — '..y.name(q.towns[o.to])},{'t',ah(d(-5738),y.name(q.towns[o.to]))},
{'b',d(-5739),function()Bx(o.h,b6,b1,true)end,a.span(b6*kQ[b1]+20),v_(b6*kQ[b1]+20,true)},{'b',d(-5740),function()s.home('place')end}}end
local b1,bW=I.mode()local e={{'h',b1=='call'and d(-5741)or d(-5742)}}
local T=b.job
if not b1 or T.town~=b.town then e[2]={'t',d(-463)};return e end
local c=q.towns[T.town]if b1=='call'then
if q.day<r.rest then e[2]={'t',ah(d(-5743),r.rest-q.day)}
else
e[2]={'t',a.cap(tH(bW))..'.'}e[3]={'b',d(-5744),k0,a.span(240)}end
e[#e+1]={'s',d(-5745)}
return e
end
e[2]={'s',d(-5746)..r.rn}local P=Im(c,b1)local B,aB=ed()for B,n in ipairs(P)do
local as=n[1]==c.id and n[2]or n[1]local aG=n[3]*kQ[b1]+20
e[#e+1]={'s',n[3]..d(-5747)..a.span(aG)..' · '..(b1=='lorry'and d(-5748)..G(wT:get(a.hash(q.day,as,5)%wT.n+1))
or b1=='train'and d(-5749)or d(-5750))}e[#e+1]={'b',y.name(q.towns[as]),function()Bx(as,n[3],b1)end,au(N(3*R,aB*(10+aG*16//600)//100)),v_(aG)}
end
e[#e+1]=#P==0 and{'t',d(-5751)}or{'s',d(-5752)}
return e
end
end
do
local a,aj,bQ,d,nk,s=Sim.coldEnv[4632]()
zOo[68]=function(w,i)if type(w)=='function'then return w(i)end return a.T(w)end
zOo[69]=function()local p=a.st.scenes
local u=p and p[1]local v=u and aj.defs[u.id]if not v then return{{'h',d(-1069)},{'b',d(-1070),function()s.back()end}}end
local i=u.a
local e={{'h',nk(v.t,i)}}local aA=v.who and v.who(i)if aA and a.Face then e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,aA);s.bold(h+96,m+30,a.People.name(aA),20)end}end
if u.out then
if u.ol==a.tongueNo then e[#e+1]={'t',u.out}end
e[#e+1]={'gap',10}
local bp=aj.left and aj.left()or 0
if bp>0 then e[#e+1]={'b',d(-1071),function()aj.halt();bQ()end,d(-1072)..bp}end
e[#e+1]={'b',d(-1070),bQ}return e
end
e[#e+1]={'t',nk(v.x,i)}
e[#e+1]={'gap',10}for B,D in ipairs(v.o or{{{'0Gk','0Gk'}}})do
local am=D.can and D.can(i)local aY=nk(D[1],i)e[#e+1]={'b',aY,function()if u.out or p[1]~=u or(D.can and D.can(i))then return end
local F=D[2]and D[2](i)if a.st.hero.dead then a.forget();s.home('dead');return end
if F==false then return end
if a.Self then a.Self.deed(D.mark)end
if type(F)=='string'and F~=''then u.out,u.ol=F,a.tongueNo else bQ()end
end,nil,am}end
return e
end
end
do
local S=Sim.coldEnv[4638]()
zOo[70]=function(i)if not(i.n or i.name)then return end
for B,f in ipairs(S().pp)do
if i.name then if f.name and f.name[2]==i.name[2]then return f end
elseif not f.name and f.n==i.n and f.s==i.s and f.f==i.f then return f end
end
end
end
do
local Bw,CD,E,E3,G,L,R,S,a,aC,aK,ah,aj,bi,d,dz,j2,v0,xl,y,zy,zZz=Sim.coldEnv[4642]()
zOo[71]=function(f,i)local l=G(f):gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end)
return(l:gsub('{(%a)}',function(g)return g=='g'and a.money(zZz.pF0)or g=='m'and i and i.v and a.money(i.v)or nil end))end
zOo[72]=function(D,i)local x=D[2]if D.need and not y.has(E.town(),D.need)then return d(-461)end
local o=x.bet and i.v or x.cash and x.cash<0 and not D.soft and a.px(-x.cash*R)if o and S().cash<o then return ah(d(-256),a.money(o))end
end
zOo[73]=function(v,g)local f=j2:get(v.id)if g=='t'then return f.t
elseif g=='x'then return function(i)return aK(a.vary(v.id,f.x,i),i)end
elseif g=='o'then
local F={}for k,D in ipairs(f.o or j2:get('te_o').o)do
F[k]={function(i)return aK(D[1],i)end,function(i)return dz(D,i)end,can=function(i)return E3(D,i)end}end
return F
end
end
zOo[74]=function(z)if z:find('^hd_')or z:find('^wev_')or z:find('^care_')or z=='tk_req'then return 3 end
if z:find('^[dq]_')or z:find('^r%d')or z:find('^house_')or z=='v_quarrel'or z=='v_peace'then return 2 end
end
zOo[75]=function(u)return Bw(u.id)and not(u.id:find('^care_')and u.i==4)end
zOo[76]=function()local e=v0()local u=a.st.scenes and a.st.scenes[1]if not u or not aj.defs[u.id]then return e end
local aX,g,j=zy(),L(u.id,u.a),0
if u.out then
if u.i and CD(u)and not aX.off and not aX.on[g]then
table.insert(e,#e,{'b',d(-4703),function()
aX.no[g],aX.seen[g],aX.on[g]=nil,nil,{i=u.i,id=u.id,a=u.a}u.out=u.out..'\n'..G(xl)end})end
return e
end
for C=1,#e do
local tZ=e[C]local aZ=tZ[1]=='b'and tZ[3]if aZ then
j=j+1
local k=j
tZ[3]=function()local b=S()local mB,ab=b.cash,bi(b)u.i=k
aZ()if b.dead or a.st.scenes[1]==u and not u.out then u.i=nil;return end
local yK,yM=b.cash-mB,bi(b)-ab
if yM>=3 and yK<=0 then aC.lived('good')elseif yM<=-3 and yK>=0 then aC.lived('bad')end
if not CD(u)or aX.off or aX.no[g]or aX.on[g]then return end
local l=aX.seen[g]if l and l[1]==k then l[2]=l[2]+1 else l={k,1};aX.seen[g]=l end
if l[2]>=Bw(u.id)then
aX.on[g],aX.seen[g]={i=k,id=u.id,a=u.a},nil
if u.out then u.out=u.out..'\n'..G(xl)end
end
end
end
end
return e
end
end
do
local Es,S,a,ai,aj,dB,lN,mj,v0=Sim.coldEnv[4656]()
zOo[77]=function()local e=v0()local p=a.st.scenes
local u=p and p[1]if not u or u.out or not aj.defs[u.id]then return e end
local z,i=u.id,u.a
local L=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local V=mj:find(' '..tostring(L)..'=',1,true)local r=V and mj:match('=(%S+)',V)local j=0
for C=1,r and#e or 0 do
local aZ=e[C][1]=='b'and e[C][3]if aZ then
j=j+1
local k=j
e[C][3]=function()aZ()if S().dead or not(u.out or a.st.scenes[1]~=u)then return end
local o,H=0,dB()for l in r:gmatch('[^/]+')do
o=o+1
local m=l~='-'and tonumber(Es:match(' '..l..'(%d+)'))local g='ec_'..l
if o==k and m and not H.sown[g]and#H.due<24 then
local e1,fe,pW=m//1000,m//10%100,m%10
local f=pW==0 and type(i.n)=='number'and type(i.s)=='number'and i or lN(pW>0)for h=#H.due,1,-1 do if H.due[h].k==g then table.remove(H.due,h)end end
H.due[#H.due+1]={k=g,d=a.st.day+(e1+ai(fe-e1+1)-1)*336+ai(280),y=a.year(),n=f.n,s=f.s,f=f.f and true or false,j=pW==2 or nil}
end
end
end
end
end
return e
end
end
Sim.ov=zOo error('',0)
