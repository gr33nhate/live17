local zOo={}
do
local E,G,I,Ie,M,N,R,S,Z,_,a,aB,ah,au,bE,bi,bx,cG,d,d5,dK,e2,ef,gJ,j7,jF,jt,kX,lM,rh,s,wM,y,y7,yw,yx,zb=Sim.coldEnv[4644]()
zOo[1]=function()local c=E.town()if a.year()>=1998 then return 3 end
if y.has(c,'bank')then return y.pop(c)>=1500 and 10 or 25 end
if a.year()>=1905 and y.has(c,'mail')then return 25 end
end
zOo[2]=function(k)local A,b,x=dK(),S(),e2()local p=A.a and A.a[k or 0]if not p then return{{'h',d(-6013)}}end
local D=A.own[k]local e={{'h',jF(p)},{'s',lM(p)},{'img',150,function(t,h,m,r)
s.bold(h,m,au(p.p),26);s.text(h+200,m+8,d(-6038)..yw(p),18)s.round(h-2,m+40,r+4,104);yx(t,p,h+4,m+48,r-8,88)end},{'t',D and ah(d(-6039),D.n,au(wM(p,D.n)),au(D.b))or d(-6040)},
{'s',x and d(-6041)..d5(x)or d(-6042)}}if p.k==2 and not p.dead then
e[#e+1]={'t',bx(p)}e[#e+1]={'b',d(-6043),function()
if not gJ(120)then return end
p.s,p.r=a.st.day,p.x and 0 or p.v*100//p.p
E.fx({energy=-8})end,nil,b.town~=p.c and d(-6044)..y.name(a.st.towns[p.c])..'.'or nil}if p.x and p.r==0 and p.s and a.st.day-p.s<=120 then
e[#e+1]={'b',d(-6045),function()
jt(A,k,p)local c=E.town()aB(c.biz>=60*R and{c.id,'biz'}or'world','hero',60*R,'story')bi(c.id,10)a.note(cG(d(-6046)))
a.news({'1UV','1UV'},0,rh(p))end}end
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
zOo[35]=function(e,p,r0,l6,z1)e[#e+1]={'img',104,function(t,h,m)a.Face.who(t,h,m,0.85,p)s.bold(h+104,m+6,a.ru and a.years(p.age)or ah(d(-5856),p.age),19);s.text(h+104,m+34,s.pick(354,17,r0,(r0:gsub('^[^:]*: ',''))),17)if l6 then s.text(h+104,m+58,l6,16)end
if z1 then s.text(h+104,m+80,z1,16)end
end}end
zOo[36]=function(c)if not y.has(c,'ads')then return end
local C=dK().j[c.id]or{r=0}local p=bE(c.id*1000,3000)p.j,p.honest=C,p.tm==2 or p.tm==3
return p
end
zOo[37]=function()local c,b=E.town(),S()
local p=Ie(c)if not p then return{{'h',d(-6147)},{'t',d(-6148)}}end
local C,aa=p.j,a.st.day
local e={{'h',_.name(p)}}y7(e,p,d(-6149),p.honest and d(-6150)or d(-6151),zb(c.id))
e[#e+1]={'t',C.r>=25 and d(-6152)or C.r<=-25 and d(-6153)
or d(-6154)}e[#e+1]={'s',(C.hush or 0)>aa and d(-6155)or(C.paid or 0)>aa and d(-6156)or C.r>=25 and d(-6157)
or C.r<=-25 and d(-6158)or d(-6159)}if C.last and aa-C.last[1]<7 then e[#e+1]={'s',d(-6160)..ah(G(j7:get(C.last[3]and'pro'or'con')[C.last[2]]),E.name())}end
local ap=(25+(y.pop(c)>=3000 and 60 or 40))*R
local function aJ(aW,aG,aZ,ev,dF)e[#e+1]={'b',aW,function()if C.day==aa then return a.note(d(-6161))end
if not gJ(aG)then return end
C.day=aa
dK().j[c.id]=C
a.note(aZ())end,ev,dF}end
aJ(d(-6162),60,function()C.r=M(100,C.r+5+a.rnd(5));return d(-6163)end)
aJ(d(-6164),90,function()C.int=aa;return d(-6165)..kX(c,C,C.r>-25)end,nil,aa-(C.int or-99)<28 and d(-6166)or nil)aJ(d(-6167),60,function()
if p.honest then C.r=N(-100,C.r-35);return d(-6168)..kX(c,C,false)end
aB('hero',{c.id,'folk'},ap,'bribe')C.paid,C.r=aa+120,N(C.r,20)return d(-6169)
end,au(ap),b.cash<ap and d(-226)or nil)aJ(d(-6170),60,function()if ef(Z(20+(p.tm==4 and 30 or 0)+E.q(1)*6,5,85))then C.hush,C.r=aa+180,M(C.r,-20);return d(-6171)end
C.r=N(-100,C.r-40)return d(-6172)..kX(c,C,false)end)return e
end
end
do
local I,a,ah,d,s,wh=Sim.coldEnv[4670]()
zOo[3]=function(k)
local g=a.st.fam and a.st.fam.kids[k]local e={{'h',d(-3971)}}if not g or g.away or ah.age(g)>=18 then return e end
e[#e+1]={'r',ah.kidName(g),I.style(g)}e[#e+1]={'s',d(-13089)}
if g.review then e[#e+1]={'r',d(-13090),tostring(math.max(0,(g.review-a.st.day+6)//7))}end
for j,u in ipairs(wh)do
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
local E,X,_,a,ba,d,gc,gk,hf,jF,jT,s,y=Sim.coldEnv[4637]()
zOo[6]=function(g2,x)if x and a.ru then
return g2>=80 and d(-16597)or g2>=55 and d(-16598)or g2>=30 and d(-16599)
or g2>=12 and d(-16600)or d(-16601)end
if g2>=80 then return d(-2750)elseif g2>=55 then return d(-2751)elseif g2>=30 then return d(-2752)elseif g2>=12 then return d(-2753)end
return d(-2754)end
zOo[7]=function()local b,c=a.st.hero,E.town()local e={{'h',d(-999)}}if#b.pp==0 then e[#e+1]={'t',d(-2786)}end
for B,f in ipairs(b.pp)do
e[#e+1]={'b',_.name(f),function()s.go('person',f)end,(f.town~=c.id and y.name(a.st.towns[f.town])..' · 'or'')..hf.tier(f.rel,f.f)..' · '..f.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for B,D in ipairs(A.owed)do e[#e+1]={'r',d(-2787),jF(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2788)}return e
end
zOo[17]=function(f)if type(f)=='table'and f.rel then for B,p in ipairs(a.st.hero.pp)do if p==f then return end end end
return{{'h',d(-999)},{'t',d(-2784)},{'b',d(-772),function()s.back()end}}end
zOo[18]=function(f)local e=gc(f)if e then return e end
e={gk(f)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',_.about(f)}
a.Pulse.about(e,f)e[#e+1]={'b',d(-2789),function()hf.open(f);s.go('talk',f)end,nil,ba(f)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=X.by[z]local am,Q=X.can(i,nil,f)if not am or Q~='other'then
e[#e+1]={'b',a.T(i.name),function()
local W=X.run(i,nil,f)if a.st.hero.dead then a.forget();s.home('dead')elseif W and z=='stay'then a.save();s.home('hero')end
end,jT(i),am}end
end
for B,aZ in ipairs(s.personMore)do aZ(e,f)end
return e
end
end
do
local ds,jk,nu,q3,rk,t9,y=Sim.coldEnv[4635]()
zOo[8]=function(c,k)return y.at(c,k)and nu(c,k)//25 or 0 end
zOo[39]=function(c,g,bR,r)return rk(ds(bR,g,r and q3:get(r)[2])+(g.cap>0 and t9(((jk:get(g.id)or jk:get('hut'))[1]).up)or 0),c)end
zOo[40]=function(g)return(jk:get(g.id)or jk:get('hut'))[1]end
end
do
local A0,Ar,C8,CZ,Cj,Dm,E,Ef,En,G,K,N,R,S,X,Z,_,a,ag,bK,c3,cG,cV,d,dL,dv,ek,fj,gH,gj,j1,kX,kp,nH,nQ,o4,oq,ot,p2,rs,s,sf,tR,tj,ue,w0,xt,y,zW,zZ,zZz=Sim.coldEnv[4636]()
zOo[9]=function(z)local C=S().job;return C and C.town==z and C or nil end
zOo[10]=function()local q,a1,b=a.st,dL(),S()local z=b.town
if fj(100)<=30 then z=fj(#q.towns)end
local c=q.towns[z]local eu={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local Q=CZ[a.hash(q.seed,q.day,112)%#CZ+1]if c3.wave(Q)and(not a1.waves or(a1.waves[Q]or 0)<=q.day)then eu[#eu+1]=Q;eu[#eu+1]=Q end
end
if zZ(z)and y.pop(c)>=150 then eu[#eu+1]='strike'end
if K.around(c,'w')>0 then eu[#eu+1]='flood'end
if fj(12)==1 and q.day>=3*336 and not(a1.war and q.day-a1.war<15*336)then eu={'war'}end
if#eu>1 and fj(4)==1 then eu[#eu+1]='crisis';eu[#eu+1]='boom'end
for B=1,4 do
local Q=eu[fj(#eu)]
local mF=Q==a1.last
for B,be in ipairs(a1.ev)do if kp(be,z)and(be.k==Q or j1:get(Q).land and j1:get(be.k).land)then mF=true end end
if not mF then a1.last=Q;c3.spawn(Q,z);return end
end
end
zOo[20]=function(l)return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
zOo[21]=function(m)m=tostring(m);for k=1,#nQ//4 do if nQ:sub(k*4-3,k*4)==m then return k end end end
zOo[22]=function(c)return G(gj('papers')[a.hash(a.st.seed,c.id,13)%6+1])end
zOo[23]=function(c)local v=a.st.day
local j=oq(v)if y.has(c,'ads')then return j end
if y.has(c,'mail')then return v%28>=(y.pop(c)<150 and 4 or 1)and j or j-1 end
end
zOo[24]=function(j)for B,e3 in ipairs(dL().iss)do if e3.n==j then return e3 end end end
zOo[25]=function(jb,j,bP,F)local W,dF={},xt[jb]local m=(j-1)//12
for k=1,w0[jb]do
local eJ=Ef[dF+k]if not eJ or m>=eJ//10000 and m<=eJ%10000 then W[#W+1]=k end
end
local co,vx=a.st.seed,#a.st.towns
for C=1,bP do
local k=W[(a.hash(co,jb*91,17)%#W+j*3+C)%#W+1]local i=a.hash(co,j*11+jb*5+C,3)%vx+1
local e=a.hash(co,j*13+jb*7+C,9)%vx+1
if e==i then e=e%vx+1 end
F[#F+1]={jb,'T',k,i,e,2+a.hash(co,j*5+C,jb)%8}
end
end
zOo[26]=function(j,c)local q,a1,b=a.st,dL(),S()local i={}local fi=0
for B,be in ipairs(a1.ev)do
if fi<2 then i[#i+1]={1,'E',be.k,be.town,be.left,be.nat};fi=fi+1 end
end
local fy=a1.plan
if fy and fy.day>q.day and fi<2 then i[#i+1]={1,'F',fy.k,fy.town};fi=fi+1 end
local C9=C8((j-1)//12)if C9 and fi<3 then i[#i+1]={1,'Y',C9};fi=fi+1 end
bK(1,j,3-fi,i)local x=b.fame and b.fame[c.id]or 0
if x>=40 then i[#i+1]={3,'H',c.id,x}else
local o=y.scan(c)local r,B,C=y.labour(c)i[#i+1]={3,'M',c.id,Z(58-(o.shut*2+o.ruins*3)*40//N(1,#c.plots)+(c.gov>0 and 6 or-10)+(C>=r and 6 or-6),15,88)}
end
bK(3,j,2,i)bK(4,j,2,i)if j%4==0 then i[#i+1]={4,'G',a.hash(q.seed,j,5)%4+1,0,0}else i[#i+1]={4,'K',(j*17+q.seed%1000)%tj.n+1}end
return i
end
zOo[27]=function(b,c)local j=ue(c)if not j then return d(-2143)end
if zW(j)then
if j<oq(a.st.day)then return d(-2144)end
return d(-2145)
end
end
zOo[28]=function(u)local q=a.st
local function ip(z)local c=q.towns[z or 0];return c and y.name(c)or'?'end
local Q=u[2]if Q=='local'then
local n=u[3]return a.Legacy.article(n)elseif Q=='T'then
local e3=u[3]<=w0[u[1]]and En:get(xt[u[1]]+u[3])
if not e3 then return'?',''end
local sQ,Co=q.towns[u[4]],q.towns[u[5]]local gE,cb=sQ and a.W.natOf(sQ)or sf(),Co and a.W.natOf(Co)local qm={a=ip(u[4]),b=ip(u[5]),m=sQ and Ar(sQ)or'?',n=tostring(u[6]),l=G(ot(gE)),k=G(cb and cb~=gE and(a.st.nn or 1)>1 and ot(cb)or nH(u[4]+u[6],gE))}
local av=G(e3[2]):gsub('{n ([^|}]*)|([^}]*)}',function(FZ,p1)return u[6]..' '..(u[6]<5 and FZ or p1)end)return(G(e3[1]):gsub('{(%a)}',qm)),(av:gsub('{(%a)}',qm))elseif Q=='E'or Q=='F'then
local g=j1:get(u[3])if not g then return'?',''end
local aI=(u[4]or 0)>0 and u[4]or nil
local b8=aI and ip(aI)or G(ot(u[6]or sf()))if Q=='E'then return G(g.t)..' · '..b8,G(g.e)..a.F(d(-2147),u[5]),aI end
return d(-2148)..G(g.t)..' · '..b8,d(-2149)..G(g.e),aI
elseif Q=='Y'then
local m=ek:get(u[3])return d(-2150),m and G(m[2])or''elseif Q=='J'then
local g=ag.list[u[4]]local b4=u[10]and g and a.Work.postName(g.id,u[10],u[5],a.year())or a.T(ag.tier[u[5]].name)return ip(u[3])..' · '..a.money(u[6])..d(-825),
(u[9]and a.F(d(-2151),g and a.T(g.name)or'?',b4,u[7],a.span(u[9]))or a.F(d(-2152),g and a.T(g.name)or'?',b4,u[7],u[8])),u[3]
elseif Q=='D'then
return ip(u[3])..d(-2153),d(-2154)elseif Q=='U'then
return d(-2155),a.F(d(-2156),ip(u[3]),a.span(u[4])),u[3]
elseif Q=='M'then
local c=q.towns[u[3]]local l=u[4]return d(-2157)..(c and Ar(c)or'?'),ip(u[3])..d(-2158)..Z((l+5)//10,1,9)..d(-2159)..(l>=60 and d(-2160)or l>=45 and d(-2161)or d(-2162))
elseif Q=='H'then
return d(-2163),E.name()..d(-2164)..ip(u[3])..d(-2165)
elseif Q=='K'then
return d(-2166),G(tj:get(u[3])or tj:get(1))elseif Q=='G'then
local p=u[3]local l
if p==1 and u[4]>0 then l=a.F(d(-2167),ip(u[4]),u[5])
elseif p==2 and u[4]>0 then l=a.F(d(-2168),ip(u[4]),u[5])elseif p==3 and u[5]>0 then l=a.F(d(-2169),u[5])
else l=d(-2170)end
return d(-2166),l
end
return'?',''end
zOo[29]=function()local q,a1,b,c=a.st,dL(),S(),E.town()local j=ue(c)local e3=zW(c3.view or j or 0)if not e3 then
c3.view=nil
local e={{'h',A0(c)},{'s',d(-2256)}}if j then
if zZz.fV5.n~=j or zZz.fV5.t~=c.id or zZz.fV5.st~=q or zZz.fV5.ru~=a.tongueNo then zZz.fV5={n=j,t=c.id,st=q,ru=a.tongueNo,s=(kX(rs(j,c)[1]))}end
e[#e+1]=dv(p2(j))e[#e+1]={'t',d(-2257)..'«'..zZz.fV5.s..'».'}e[#e+1]={'t',d(-2258)}
local i=X.by[y.has(c,'ads')and'issue'or'issue2']e[#e+1]={'b',cG(d(-2259)),function()X.run(i)if b.dead then a.forget();s.home('dead')else zZz.na4=1;a.save()end
end,a.span(i.mins),X.can(i)}else
e[#e+1]={'t',d(-2260)}
end
if#a1.iss>0 then
e[#e+1]={'b',d(-2261),function()c3.view=a1.iss[#a1.iss].n;zZz.na4=1 end}end
return e
end
local e={{'h',A0(q.towns[e3.c]or c)..' · '..p2(e3.n)},Cj({d(-2262),d(-2263),d(-2264),d(-2265)},zZz.na4,function(v)zZz.na4=v end)}
local c8
for B,u in ipairs(e3.a)do
if u[1]==zZz.na4 then
local b4,fD,cN=kX(u)c8=true
e[#e+1]=dv(b4)e[#e+1]={'t',fD}if cN and cN~=c.id and q.towns[cN]then e[#e+1]={'b',d(-2254)..': '..y.name(q.towns[cN]),function()s.go('trip',cN)end}end
e[#e+1]=gH()end
end
if zZz.na4==4 then
local f9=o4:get(e3.ad)or o4:get(1)e[#e+1]=dv(d(-1803))e[#e+1]={'t',G(f9[1])}if e3.done then e[#e+1]={'s',d(-2266)}elseif e3.n~=j or e3.c~=c.id then e[#e+1]={'s',d(-2267)}
else
e[#e+1]={'b',cG(G(f9[2])),function()q.min=q.min+f9[3]b.energy=N(0,b.energy-E.tire(f9[4]))e3.done=true
local Al=not f9[7]or fj(100)<=60
local as=Al and f9[5]or{cash=(f9[5].cash or 0)<0 and f9[5].cash or nil}a.note(cV('ad',b.town,{f9[1],f9[6]and(Al and f9[6]or f9[7])or Dm},tR(as,c)))
a.save()end,nil,b.energy<E.tire(f9[4])+5 and d(-1924)or(f9[5].cash or 0)<0 and b.cash<-f9[5].cash*R and d(-226)or q.min+f9[3]>a.DAY and d(-466)or nil}
end
elseif zZz.na4==2 and not c8 then e[#e+1]={'t',d(-2268)}end
e[#e+1]={'gap',8}local V=1
for k,h in ipairs(a1.iss)do if h==e3 then V=k end end
local t={'g'}local function aq(A,aW)t[#t+1]={aW or p2(A),function()c3.view=A;s.page=1 end}end
if V>1 then aq(a1.iss[V-1].n)end
if V<#a1.iss then aq(a1.iss[V+1].n)elseif j and e3.n<j then aq(j,d(-2269))end
if#t>1 then e[#e+1]=t end
return e
end
zOo[30]=function(j,aD)local gF=a.st.nn or 1
if gF<2 then return gj('far')[j%4+1]end
local g=j%(gF-1)+1
if g>=(aD or sf())then g=g+1 end
return ot(g)end
zOo[31]=function(c)if a.Civic and a.Civic.mayor then return a.Civic.mayor(c)end
local n=a.hash(a.st.seed,c.id,77)return _.name({f=false,n=n%12+1,s=n//12%16+1})end
end
do
local a=Sim.coldEnv[4646]()
zOo[11]=function(bQ,aI,...)if a.Press then a.Press.note('town',bQ,aI,...)else a.news(bQ,aI,...)end end
end
do
local G,a,aY=Sim.coldEnv[4663]()
zOo[12]=function(b)if b.home and b.home.town==b.town then return a.Civic.wardInfo(aY.town(),G.wardOf(b.home.plot))end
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
local _,a,d,dZ,s=Sim.coldEnv[4684]()
zOo[14]=function(f,b,gY)if not f.age or f.age<18 or f.mate or f.kin or not f.work then return end
local q=a.st
local lA=a.Memory.id(f)local fn=a.hash(q.seed,lA,gY,731)local jn=f.aim or a.hash(q.seed,lA,77)%3+1
f.aim=jn
local qK=f.work>0
local g1=qK and(f.grade or 1)or 0
local aH=f.means or 45
f.means=a.clamp(aH+(qK and g1+1 or-4)+(jn==3 and 1 or 0)+fn%9-5-(f.children or 0),0,100)if aH<80 and f.means>=80 or aH>15 and f.means<=15 then
a.news(f.means>=80 and{'3sq','3sq'}or{'3sr','3sr'},0,_.full(f))
end
if not f.wed and fn//10%100<(jn==2 and 5 or 2)then
f.wed=gY
a.news(f.ex and{'3ss','3ss'}or{'3st','3st'},0,_.full(f))elseif f.wed and gY-f.wed>=10 and f.age<45 and(f.children or 0)<3 and fn//1000%100<(jn==2 and 4 or 2)then
f.children=(f.children or 0)+1;f.wed=gY
a.news({'43j','43j'},0,_.full(f))end
if qK and g1<3 and fn//100000%100<(jn==1 and 8 or 3)then
g1=g1+1
if g1==3 and a.Career.member(b,2)==f and not b.job.chiefDay and a.Scene.push('newchief',{uid=lA})then
local wi=b.job.team
wi[1],wi[2]=lA,wi[1]b.job.chiefDay=q.day
else a.news({'43k','43k'},0,_.full(f))end
end
f.grade=math.max(1,g1)if f.town==b.town and f.rel+dZ.trait(1)+dZ.trait(3)>=65 and f.means>=55 and b.stock<3 and fn%4==0 then
f.means=f.means-6;b.stock=b.stock+2
a.news({'3sw','3sw'},0,_.full(f))end
end
zOo[15]=function()
return{{'h','Life17 '..a.ver},{'r',d(-15844),a.memKB()..' KiB'},{'r',d(-15845),a.Log.peak..' KiB'},{'s',a.Log.at..' · '..tostring(a.bankMode)},{'b',d(-789),s.link('log')},{'b',d(-15846),function()a.collect()end}}
end
end
do
local Bl,DB,E,a,aV,bs,d,s=Sim.coldEnv[4676]()
zOo[16]=function()local b=a.st.hero
local e={{'h',d(-13451)},{'t',d(-13454)}}
local ce,fP={},{}for k=1,a.Perks.LIST.n do
local u=a.Perks.LIST:get(k)if b.perks and b.perks[u[1]]then ce[#ce+1]=u else fP[#fP+1]=u end
end
if#ce==0 then e[#e+1]={'s',d(-13455)}end
for B,u in ipairs(ce)do e[#e+1]={'r',a.T(u[2]),u[7]and d(-13456)or''};e[#e+1]={'s',a.T(u[4])}end
e[#e+1]={'s',d(-13457)}for B,u in ipairs(fP)do if not u[7]then e[#e+1]={'t',a.T(u[2])..': '..a.T(u[3])..'.'}end end
return e
end
zOo[49]=function()local e={{'h',d(-12756)},{'t',d(-13460)}}for B,t in ipairs(a.Rep.G)do
e[#e+1]={'r',a.T(a.Rep.NAME[t]),a.Rep.word(a.Rep.get(t))}e[#e+1]={'s',a.T(a.Rep.GIVES[t])}end
return e
end
zOo[64]=function()local b=a.st.hero
local e={{'h',d(-13442)},{'s',d(-13443)}}a.Mind.rows(e,b)e[#e+1]={'g',{d(-13444),s.link('biography')},{d(-13445),s.link('schoolmates')}}
e[#e+1]={'b',d(-13237),s.link('leisure')}for k=1,6 do e[#e+1]={'bar',a.T(E.STATS[k][1]),Bl(bs.q(k)),bs.q(k)+4}end
e[#e+1]={'s',d(-13446)}for k=7,13 do e[#e+1]={'bar',a.T(bs.SEC[k-6]),Bl(bs.q(k)),bs.q(k)+4}end
e[#e+1]={'s',d(-13447)}local c8
for B,J in ipairs(DB)do
local w=aV.trail(J[1])if math.abs(w)>=2 then
c8=true
local ab=a.T(w>0 and J[2]or J[3])e[#e+1]={'r',ab,math.abs(w)>=6 and d(-13448)or d(-13449)}
end
end
if not c8 then e[#e+1]={'t',d(-13450)}end
e[#e+1]={'b',d(-13451),s.link('perks')}e[#e+1]={'b',d(-13452),s.link('skills')}
e[#e+1]={'b',d(-13453),s.link('rep')}e[#e+1]={'b',d(-12753),s.link('deeds')}return e
end
end
do
local A1,A2,E,EP,EX,G,M,S,a,b4,bc,bp,cG,d,dL,e2,eJ,ek,m6,mH,nF,s,x0,x9,y,yf=Sim.coldEnv[4647]()
zOo[19]=function()local b,aa=S(),a.st.day
local C=b.jail
if not C then return{{'h',d(-8018)}}end
local cI=not C.kind and aa-C.day>28
local e={{'h',d(-8019)},{'s',bp(C)},{'t',d(-8020)..mH(C.ch)..'. '..(C.kind=='death'and d(-8021)or C.kind=='life'and d(-8022)or eJ(C.total)..'.')}}
b4(e,d(-8023))e[#e+1]={'s',C.app and d(-8024)or cI and d(-8025)
or d(-8026)}if not C.app and not cI then
for gu=1,2 do
local j=e2(C.total,60,15,gu==2)
e[#e+1]={'b',(gu==2 and d(-8027)or d(-8028))..bc(x0(C,gu==2)),function()EP(C,gu==2)end,a.money(j),b.cash<j and d(-7977)..a.money(j)..'.'or nil}end
end
b4(e,d(-8029))local ep=C.beg and 168-(aa-C.beg)or 0
e[#e+1]={'s',d(-8030)}
e[#e+1]={'b',d(-8031)..bc(x9(C)),function()EX(C)end,nil,ep>0 and d(-8032)..ep..'.'or nil}
b4(e,d(-8033))ep=yf(C)-C.served
e[#e+1]={'s',C.kind=='death'and d(-7910)or ep>0 and d(-8034)..eJ(ep)..'.'
or d(-8035)}if ep<=0 then e[#e+1]={'b',d(-8036)..bc(A2(C)),A1}end
return e
end
zOo[38]=function()local b=S()local C=b.jail
if not C then return{{'h',d(-8018)},{'b',d(-8040),function()s.home('place')end}}end
local lO,jT=nF:get('acts'),dL().terms
local aL=not s.big()and 46 or a.zh and 56 or 50
return{{'h',d(-8041)..y.name(E.town())},{'s',bp(C)..(jT>1 and d(-8042)..jT or'')},{'bar',d(-457),b.health},{'bar',d(-8043),100-b.mood},{'bar',d(-8044),C.resp},{'bar',d(-8045),C.guard},
{'img',28+#lO*aL,function(B,h,m,r)s.bold(h,m+2,d(-8046),19)for k,i in ipairs(lO)do
local bu,bn=m+28+(k-1)*aL,C.act==k
s.round(h,bu,r,aL-4)if bn then s.round(h+3,bu+3,r-6,aL-10,6);s.fill(h+10,bu+9,8,8)end
s.bold(h+(bn and 26 or 12),bu+2,G(i[1])..(k==6 and C.dig>0 and' · '..C.dig..'%'or''),18)
s.text(h+12,bu+(aL-2)//2,s.clip(cG(G(i[2])),15,r-20),15)s.hit(h,bu,r,aL-4,function()C.act=k end)end
end},{'g',{d(-8047),function()m6(28)end},{(C.kind or C.left>=ek)and d(-8048)or d(-8049),function()m6(M(ek,C.kind and ek or C.left))end},
C.dig>=100 and{d(-8050),s.link('breakout')}or{d(-8051),A1},{d(-8052),s.link('plea')}}}end
end
do
local Eq,G,Z,a,aI,aN,aY,ag,cj,d,gf,s,s5,v3,vt,xE,y,zZz=Sim.coldEnv[4665]()
zOo[41]=function(g)return g.cap>0 or g.id=='farm'or g.id=='fishery'or g.id=='sawmill'end
zOo[42]=function()if not zZz.T0.home then return ag.list[ag.by[zZz.T0.kinds[zZz.T0.n]]]end
return ag.list[ag.by[zZz.T0.p==4 and'offices'or zZz.T0.p==1 and(zZz.T0.w==1 and'hut'or'house')or zZz.T0.fl<=3 and'rows'or'tenement']]
end
zOo[43]=function()return math.min(xE[zZz.T0.w],zZz.T0.p==1 and 2 or 5)end
zOo[44]=function(g)if not(zZz.T0.home and zZz.T0.fl)then return aY.plan(g)end
local aN,n=aY.plan(g),{}for x=1,zZz.T0.fl do
local p=''for o=1,zZz.T0.rm do
local h=zZz.T0.p==1 and(aN[x]and aN[x]:sub(o,o)or'')or zZz.T0.p==4 and'f'or zZz.T0.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
n[x]=p
end
return n
end
zOo[45]=function(c,g)return aY.cost(c,g,v3(g),zZz.T0.w)end
zOo[46]=function(c)return not(zZz.T0.at and y.ownerOf(c.plots[zZz.T0.at])==2)end
zOo[47]=function(i)
local c=aI(i)if not c then return{{'h',d(-12772)}}end
if zZz.T0.a~=i then
zZz.T0={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local g=cj()zZz.T0.w=(zZz.T0.home or not s5(g))and 2 or 1
end
local e={{},{'s',y.name(c)..d(-12773)}}
if zZz.T0.home then
e[#e+1]={'t',d(-12774)}for j,ay in ipairs(Eq)do e[#e+1]={'b',(zZz.T0.p==j and'[x]  'or'[  ]  ')..G(ay),function()zZz.T0.p=j;if j>1 and zZz.T0.rm<3 then zZz.T0.fl,zZz.T0.rm=2,4 end
end}end
elseif#zZz.T0.kinds>1 then
local aL={'g'}for j,z in ipairs(zZz.T0.kinds)do aL[#aL+1]={G(ag.list[ag.by[z]].name),function()zZz.T0.n=j end,zZz.T0.n==j}end
e[#e+1]=aL
end
local g=cj()if not g.open then
e[#e+1]={'t',d(-10082)}local aL,de={'g'},a.year()for r=1,aY.walls().n do
local h=aY.walls():get(r)if de>=h[4]and(r~=1 or s5(g))then aL[#aL+1]={G(h[1])..(zZz.T0.home and a.F(d(-12775),xE[r])or''),function()zZz.T0.w=r end,zZz.T0.w==r}end
end
e[#e+1]=aL
if not s5(g)then e[#e+1]={'s',d(-12776)}end
end
if zZz.T0.w==1 and not s5(g)then zZz.T0.w=2 end
g=cj()local nt=aY.walls():get(zZz.T0.w)if zZz.T0.home then
local ai=gf()zZz.T0.fl,zZz.T0.rm=Z(zZz.T0.fl,1,ai),Z(zZz.T0.rm,1,5)
g=cj()if ai>1 then e[#e+1]={'slide',d(-12777),zZz.T0.fl,ai,function(w)zZz.T0.fl=w end}else e[#e+1]={'r',d(-12777),'1'}end
e[#e+1]={'slide',d(-12778),zZz.T0.rm,5,function(w)zZz.T0.rm=w end}e[#e+1]={'s',d(-12779)}
else
local j=0
for B,n in ipairs(v3(g))do j=j+#n end
e[#e+1]={'s',a.F(d(-12780),j)}end
e[1]={'h',a.F(d(-12781),G(g.name))..(g.open and''or', '..a.lower(G(nt[1])))}
local O=aN(c,g)e[#e+1]={'r',d(-7427),a.money(O)}if zZz.T0.who=='hero'and vt(c)then e[#e+1]={'r',d(-12782),a.money(y.land(c))}end
if not g.open then e[#e+1]={'s',a.F(d(-12783),a.lower(G(nt[1])),nt[2])}end
e[#e+1]={'b',d(-12784),function()s.go('tender',i)end}return e
end
end
do
local d=Sim.coldEnv[4619]()
zOo[48]=function(j)return j>=60 and d(-448)or j>=25 and d(-449)or j>=8 and d(-450)
or j>-8 and d(-451)or j>-25 and d(-452)or j>-60 and d(-453)or d(-454)end
end
do
local G,N,Z,a,aM,b9,d,gc,hJ,ll,lm,y,zZz=Sim.coldEnv[4660]()
zOo[50]=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return gc()end
local c,k=q.towns[i.t],i.i
local g,f=y.at(c,k)if not g or y.condOf(f)==0 or b9.razing(c,k)then return gc()end
local bl,az=y.condOf(f),ll(c,g,f)local L=c.id*1000+k
if zZz.bK0.key~=L then zZz.bK0={key=L,v=10,f=3}end
zZz.bK0.v=Z(zZz.bK0.v,math.min(bl+1,10),10)local e={{'h',a.F(d(-12658),G(g.name))}}e[#e+1]={'bar',d(-984),bl*10,bl}
if bl<9 then e[#e+1]={'slide',d(-12659),zZz.bK0.v-bl,10-bl,function(w)zZz.bK0.v=bl+w end,zZz.bK0.v..'/10',tostring(bl+1),'10'}end
e[#e+1]={'s',d(-12660)}
local n=c.rp and c.rp[k]if n then e[#e+1]={'note',a.F(d(-12661),n[1],b9.crewName(hJ(c)[n[3]]or hJ(c)[2]))}end
if not az then e[#e+1]={'t',d(-12662)};return e end
local hw=zZz.bK0.v-bl
local o=hJ(c)[zZz.bK0.f]local x=aM:get(o.k)local O=b9.price(o,y.fix(c,k),az=='hero')//x[4]*x[4]*hw
e[#e+1]={'r',d(-953),a.money(O)..(az=='hero'and d(-12663)or d(-12664))}
e[#e+1]={'r',d(-12665),a.F(d(-12666),hw*x[4])}local dF=hw<=0 and d(-12667)or lm(c,az)<O and(az=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',a.F(d(-12669),zZz.bK0.v),function()c.rp=c.rp or{}c.rp[k]={zZz.bK0.v,0,zZz.bK0.f,az=='hero'and 1 or nil,az=='hero'and o.cut or nil}a.note(a.F(d(-12670),a.People.name(o),zZz.bK0.v,hw*x[4]))
end,nil,dF}if n then e[#e+1]={'b',d(-12671),function()c.rp[k]=nil;if not next(c.rp)then c.rp=nil end end}end
e[#e+1]={'h',d(-12672)}b9.crewRows(e,c,y.fix(c,k)*N(1,hw),zZz.bK0.f,function(j)zZz.bK0.f=j end,az)
return e
end
end
do
local dP=Sim.coldEnv[4623]()
zOo[51]=function(t,h,m,jM,f,dy)if not f.look then f.look=dP.random(f.f and 2 or 1,(f.n or 1)*977+(f.s or 1)*131+(f.f and 7 or 0))end
dP.draw(t,h,m,jM,f.look,f.age or 30,dy)end
end
do
local BD,Bi,E,G,Ij,M,N,R,S,a,al,bc,d,df,dl,n0,p,q1,s,y,zF,ze,zl=Sim.coldEnv[4649]()
zOo[52]=function(aG,pC)if a.st.min+aG>a.DAY then return d(-466)end
if pC and S().energy<pC+5 then return d(-8388)end
end
zOo[53]=function(aN)return aN>=66 and d(-8389)or aN>=52 and d(-8390)or aN>=40 and d(-4585)or d(-5677)
end
zOo[54]=function(c,g)for c2 in q1[g][1]:gmatch('%S+')do if y.has(c,c2)then return c2 end end
end
zOo[55]=function(c,g,j)return N(3*R,y.wage(c,420)//5*(80+j*45)//100*q1[g][3]//100*(100+p(5)*4)//100)
end
zOo[56]=function(g,j)local n=q1[g]return 58+p(1)*n[4]+p(2)*n[5]//2+p(3)*n[6]+df().dr//5-j*7-(g==3 and 3 or 0)end
zOo[57]=function(c,g)local b,A=S(),df()if not zF(c,g)then return d(-8460)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-8461)..v..'.'end
if dl.able(S(),'fight')then return d(-8462)end
if b.ill then return d(-8463)end
if b.health<45 then return d(-8464)end
if b.energy<35 then return d(-8465)end
return n0(120)end
zOo[58]=function()local b,A,c=S(),df(),E.town()local e={{'h',d(-8480)},{'s',d(-8481)..A.rw..d(-8482)..A.rl..(A.rwon>0 and d(-8483)..a.money(A.rwon)or'')..d(-8447)..A.dr}}
for g=1,3 do
local j=M(9,A.rr[g]+1)local eD,dQ,aB=al:get('kind')[g],al:get('foe')[j],Bi(c,g,j)local az=zl[j]if not az then
az={look=a.Face.random(1,j*977+524),age=22+j*2};zl[j]=az
if j==1 then local p=0;az.look=az.look:gsub('%d+',function()p=p+1;if p==10 then return'2'end end)end
end
e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.72,az)s.bold(h+88,m+2,G(eD[1])..(A.rch[g]and d(-8484)or d(-8485)..j..d(-8486)),20)for k,aF in ipairs(s.wrap(G(eD[2]),16,356))do if k<3 then s.text(h+88,m+28+(k-1)*s.step(20,2,42),aF,16)end end
s.text(h+88,m+70,s.pick(370,16,G(dQ[1])..d(-8487).. 2+j..d(-8488)..a.money(aB),G(dQ[1])..', '.. 2+j..' · '..a.money(aB)),16)end}local am=Ij(c,g)if am then e[#e+1]={'s',am}else
e[#e+1]={'s',a.cap(G(dQ[2]))..'. '..d(-8489)..bc(BD(g,j))..'.'}
local aL={'g',{d(-8490),function()ze(c,g,0)end}}local oP=M(b.cash,aB*2)if oP>=2*R then aL[3]={d(-8491)..a.money(oP),function()ze(c,g,oP)end}end
e[#e+1]=aL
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
local Ag,G,Jz,ag,cN,d,gz,hY,r3,rQ,s,zZz=Sim.coldEnv[4654]()
zOo[60]=function()local P=zZz.oH0==1 and ag().worlds or rQ()local e={{'h',d(-10052)},s.tabs({d(-10053),d(-10054)},zZz.oH0,function(g)r3(g)()end)}
if not P[1]then
e[3]={'t',zZz.oH0==1 and d(-10055)or d(-10056)}end
for k=#P,1,-1 do
local u=P[k]local l=zZz.oH0==1 and d(-10057)..u.nn..' · #'..u.seed or Ag(u)
e[#e+1]=zZz.oH0==1 and hY(G(u.n)..'  ·  '..u.y0,l,gz(G(u.n)..'?',l,d(-10058),Jz,u))or hY(G(u.n)..' ('..u.b..' — '..u.d..')',l,cN('bio',k))end
return e
end
end
do
local E,Z,a,aV,bs=Sim.coldEnv[4617]()
zOo[61]=function(k)if k<=6 then return E.q(k)end
local b,p,cH=a.st.hero,E.q,aV.trail
local a6=E.age()local vK=a.Perks and a.Perks.has or function()return false end
local w
if k==7 then w=(p(4)+p(2))//2+cH('brave')//3+cH('diligent')//4
elseif k==8 then w=(p(2)+p(5))//2+(a6>=35 and 1 or 0)+(aV.is('veteran')and 1 or 0)+(vK('iron')and 2 or 0)-((b.mood or 50)<25 and 1 or 0)elseif k==9 then w=(p(4)+p(6))//2+((b.edu or 0)>=2 and 1 or 0)+bs.sk('probe')//30
elseif k==10 then w=cH('diligent')//3+(aV.is('veteran')and 1 or 0)+((b.shifts or 0)>=600 and 1 or 0)-(cH('reckless')>2 and 1 or 0)elseif k==11 then
local gm=b.fame and b.fame[b.town]or 0
w=(b.job and b.job.tier>=3 and 1 or 0)+(aV.is('mayor')and 2 or 0)+gm//40+(a6>=40 and 1 or 0)+p(5)//2+bs.sk('lead')//40
elseif k==12 then w=Z((a6-20)//10,0,4)+bs.n('crisis')//3
else w=p(2)//2+bs.n('crisis')//2+(vK('second')and 1 or 0)+(vK('iron')and 1 or 0)end
return Z(w,-3,5)end
end
do
local a=Sim.coldEnv[4618]()
zOo[62]=function(z)local f=a.st and a.st.hero and a.st.hero.perks;return f and f[z]~=nil end
end
do
local Z,a,bn,c6,d,fc,gB,la,t2,y=Sim.coldEnv[4650]()
zOo[65]=function()local q,b=a.st,a.st.hero
local Y=q.civ and q.civ.of
local c=Y and q.towns[Y.c]local e={{'h',d(-8645)}}
if not c or b.town~=c.id then e[2]={'t',d(-8646)};return e end
e[#e+1]={'t',d(-8647)}e[#e+1]={'s',a.F(d(-8648),Y.appr,a.money(c.gov))}
for B,u in ipairs(fc)do
if gB(u)then
local z,r=u[1],c6:get(u[1])local aa=bn(c,z)e[#e+1]={'h',a.T(r[1])}e[#e+1]={'s',a.T(r[2])}e[#e+1]={'s',d(-8649)..a.T(r[3])}e[#e+1]={'s',d(-8650)..a.T(r[4])}local ap=y.pop(c)*u[10]//100
if ap~=0 then e[#e+1]={'r',ap>0 and d(-8651)or d(-8652),a.money(ap<0 and-ap or ap)..d(-1733)}end
local ep=aa and q.day-aa<28 and d(-8653)
or Y.rday==q.day and d(-8654)or nil
e[#e+1]={'b',aa and d(-8655)or d(-8656),function()Y.rday=q.day
if aa then
la(c,z)Y.appr=Z(Y.appr+(u[9]>0 and-u[9]or-u[9]//2),0,100)
a.note(a.F(d(-8657),Y.appr))else
t2(c,z)Y.appr=Z(Y.appr+u[9],0,100)a.note(a.F(d(-8658),Y.appr))
end
end,aa and d(-8659)or nil,ep}end
end
return e
end
end
do
local BG,G,I,Is,N,R,a,ah,au,bU,d,ed,jL,k1,kR,s,tI,v4,wX,y=Sim.coldEnv[4643]()
zOo[66]=function()local b=a.st.hero
local T=b.job
if not T or T.tier<2 then return end
local n=jL(a.st.towns[T.town],T.plot)local h=n and n[5]if not h then return end
if kR[h]then return T.tier==2 and not(n.was and a.year()<1912)and h or nil end
return'call',h
end
zOo[67]=function()local q,b,r=a.st,a.st.hero,bU()
local o=r.run
if o and b.town~=o.to then r.run=nil;o=nil end
if o then
local bY,b2=o.km,o.m
return{{'h',y.name(q.towns[o.h])..' — '..y.name(q.towns[o.to])},{'t',ah(d(-5738),y.name(q.towns[o.to]))},
{'b',d(-5739),function()BG(o.h,bY,b2,true)end,a.span(bY*kR[b2]+20),v4(bY*kR[b2]+20,true)},{'b',d(-5740),function()s.home('place')end}}end
local b2,bX=I.mode()local e={{'h',b2=='call'and d(-5741)or d(-5742)}}
local T=b.job
if not b2 or T.town~=b.town then e[2]={'t',d(-463)};return e end
local c=q.towns[T.town]if b2=='call'then
if q.day<r.rest then e[2]={'t',ah(d(-5743),r.rest-q.day)}
else
e[2]={'t',a.cap(tI(bX))..'.'}e[3]={'b',d(-5744),k1,a.span(240)}end
e[#e+1]={'s',d(-5745)}
return e
end
e[2]={'s',d(-5746)..r.rn}local P=Is(c,b2)local B,aB=ed()for B,n in ipairs(P)do
local aq=n[1]==c.id and n[2]or n[1]local aG=n[3]*kR[b2]+20
e[#e+1]={'s',n[3]..d(-5747)..a.span(aG)..' · '..(b2=='lorry'and d(-5748)..G(wX:get(a.hash(q.day,aq,5)%wX.n+1))
or b2=='train'and d(-5749)or d(-5750))}e[#e+1]={'b',y.name(q.towns[aq]),function()BG(aq,n[3],b2)end,au(N(3*R,aB*(10+aG*16//600)//100)),v4(aG)}
end
e[#e+1]=#P==0 and{'t',d(-5751)}or{'s',d(-5752)}
return e
end
end
do
local a,ak,bS,d,nq,s=Sim.coldEnv[4632]()
zOo[68]=function(w,i)if type(w)=='function'then return w(i)end return a.T(w)end
zOo[69]=function()local p=a.st.scenes
local u=p and p[1]local v=u and ak.defs[u.id]if not v then return{{'h',d(-1069)},{'b',d(-1070),function()s.back()end}}end
local i=u.a
local e={{'h',nq(v.t,i)}}local az=v.who and v.who(i)if az and a.Face then e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,az);s.bold(h+96,m+30,a.People.name(az),20)end}end
if u.out then
if u.ol==a.tongueNo then e[#e+1]={'t',u.out}end
e[#e+1]={'gap',10}
local bp=ak.left and ak.left()or 0
if bp>0 then e[#e+1]={'b',d(-1071),function()ak.halt();bS()end,d(-1072)..bp}end
e[#e+1]={'b',d(-1070),bS}return e
end
e[#e+1]={'t',nq(v.x,i)}
e[#e+1]={'gap',10}for B,D in ipairs(v.o or{{{'0Gk','0Gk'}}})do
local am=D.can and D.can(i)local aW=nq(D[1],i)e[#e+1]={'b',aW,function()if u.out or p[1]~=u or(D.can and D.can(i))then return end
local F=D[2]and D[2](i)if a.st.hero.dead then a.forget();s.home('dead');return end
if F==false then return end
if a.Self then a.Self.deed(D.mark)end
if type(F)=='string'and F~=''then u.out,u.ol=F,a.tongueNo else bS()end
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
local BF,CM,E,Fb,G,L,R,S,a,aC,aK,ah,ak,bi,d,dA,j4,v5,xp,y,zE,zZz=Sim.coldEnv[4642]()
zOo[71]=function(f,i)local l=G(f):gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end)
return(l:gsub('{(%a)}',function(g)return g=='g'and a.money(zZz.pK0)or g=='m'and i and i.v and a.money(i.v)or nil end))end
zOo[72]=function(D,i)local x=D[2]if D.need and not y.has(E.town(),D.need)then return d(-461)end
local o=x.bet and i.v or x.cash and x.cash<0 and not D.soft and a.px(-x.cash*R)if o and S().cash<o then return ah(d(-256),a.money(o))end
end
zOo[73]=function(v,g)local f=j4:get(v.id)if g=='t'then return f.t
elseif g=='x'then return function(i)return aK(a.vary(v.id,f.x,i),i)end
elseif g=='o'then
local F={}for k,D in ipairs(f.o or j4:get('te_o').o)do
F[k]={function(i)return aK(D[1],i)end,function(i)return dA(D,i)end,can=function(i)return Fb(D,i)end}end
return F
end
end
zOo[74]=function(z)if z:find('^hd_')or z:find('^wev_')or z:find('^care_')or z=='tk_req'then return 3 end
if z:find('^[dq]_')or z:find('^r%d')or z:find('^house_')or z=='v_quarrel'or z=='v_peace'then return 2 end
end
zOo[75]=function(u)return BF(u.id)and not(u.id:find('^care_')and u.i==4)end
zOo[76]=function()local e=v5()local u=a.st.scenes and a.st.scenes[1]if not u or not ak.defs[u.id]then return e end
local aY,g,j=zE(),L(u.id,u.a),0
if u.out then
if u.i and CM(u)and not aY.off and not aY.on[g]then
table.insert(e,#e,{'b',d(-4703),function()
aY.no[g],aY.seen[g],aY.on[g]=nil,nil,{i=u.i,id=u.id,a=u.a}u.out=u.out..'\n'..G(xp)end})end
return e
end
for C=1,#e do
local t_=e[C]local aZ=t_[1]=='b'and t_[3]if aZ then
j=j+1
local k=j
t_[3]=function()local b=S()local mG,ab=b.cash,bi(b)u.i=k
aZ()if b.dead or a.st.scenes[1]==u and not u.out then u.i=nil;return end
local yQ,yS=b.cash-mG,bi(b)-ab
if yS>=3 and yQ<=0 then aC.lived('good')elseif yS<=-3 and yQ>=0 then aC.lived('bad')end
if not CM(u)or aY.off or aY.no[g]or aY.on[g]then return end
local l=aY.seen[g]if l and l[1]==k then l[2]=l[2]+1 else l={k,1};aY.seen[g]=l end
if l[2]>=BF(u.id)then
aY.on[g],aY.seen[g]={i=k,id=u.id,a=u.a},nil
if u.out then u.out=u.out..'\n'..G(xp)end
end
end
end
end
return e
end
end
do
local EA,S,a,aj,ak,dC,lP,mm,v5=Sim.coldEnv[4656]()
zOo[77]=function()local e=v5()local p=a.st.scenes
local u=p and p[1]if not u or u.out or not ak.defs[u.id]then return e end
local z,i=u.id,u.a
local L=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local V=mm:find(' '..tostring(L)..'=',1,true)local r=V and mm:match('=(%S+)',V)local j=0
for C=1,r and#e or 0 do
local aZ=e[C][1]=='b'and e[C][3]if aZ then
j=j+1
local k=j
e[C][3]=function()aZ()if S().dead or not(u.out or a.st.scenes[1]~=u)then return end
local o,H=0,dC()for l in r:gmatch('[^/]+')do
o=o+1
local m=l~='-'and tonumber(EA:match(' '..l..'(%d+)'))local g='ec_'..l
if o==k and m and not H.sown[g]and#H.due<24 then
local e5,fk,p0=m//1000,m//10%100,m%10
local f=p0==0 and type(i.n)=='number'and type(i.s)=='number'and i or lP(p0>0)for h=#H.due,1,-1 do if H.due[h].k==g then table.remove(H.due,h)end end
H.due[#H.due+1]={k=g,d=a.st.day+(e5+aj(fk-e5+1)-1)*336+aj(280),y=a.year(),n=f.n,s=f.s,f=f.f and true or false,j=p0==2 or nil}
end
end
end
end
end
return e
end
end
Sim.ov=zOo error('',0)
