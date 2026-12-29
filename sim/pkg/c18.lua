local zOo={}
do
local E,G,HT,I,M,N,R,S,X,a,aB,aa,ah,at,bE,bh,bx,cG,d,d4,dH,eZ,ed,gI,j3,jD,jr,kS,o5,q7,s,wz,y,yS,yW,yg,yh=Sim.coldEnv[4644]()
zOo[1]=function()local c=E.town()if a.year()>=1998 then return 3 end
if y.has(c,'bank')then return y.pop(c)>=1500 and 10 or 25 end
if a.year()>=1905 and y.has(c,'mail')then return 25 end
end
zOo[2]=function(j)local A,b,x=dH(),S(),eZ()local p=A.a and A.a[j or 0]if not p then return{{'h',d(-6013)}}end
local D=A.own[j]local e={{'h',jD(p)},{'s',o5(p)},{'img',150,function(t,h,m,r)
s.bold(h,m,at(p.p),26);s.text(h+200,m+8,d(-6038)..yg(p),18)s.round(h-2,m+40,r+4,104);yh(t,p,h+4,m+48,r-8,88)end},{'t',D and ah(d(-6039),D.n,at(wz(p,D.n)),at(D.b))or d(-6040)},
{'s',x and d(-6041)..d4(x)or d(-6042)}}if p.k==2 and not p.dead then
e[#e+1]={'t',bx(p)}e[#e+1]={'b',d(-6043),function()
if not gI(120)then return end
p.s,p.r=a.st.day,p.x and 0 or p.v*100//p.p
E.fx({energy=-8})end,nil,b.town~=p.c and d(-6044)..y.name(a.st.towns[p.c])..'.'or nil}if p.x and p.r==0 and p.s and a.st.day-p.s<=120 then
e[#e+1]={'b',d(-6045),function()
jr(A,j,p)local c=E.town()aB(c.biz>=60*R and{c.id,'biz'}or'world','hero',60*R,'story')bh(c.id,10)a.note(cG(d(-6046)))
a.news({'1UV','1UV'},0,q7(p))end}end
end
if x and not p.dead then
e[#e+1]={'b',d(-4361),function()s.sum(d(-6048),d(-6049),b.cash,d(-6050),function(w)I.buy(j,w)end)
end,nil,b.cash<=0 and d(-795)or nil}end
if D then e[#e+1]={'g',{d(-6051),function()I.sell(j,true)end},{d(-6052),function()I.sell(j)end}}end
return e
end
zOo[33]=function(z,k)if k and k~=0 then return a.Self.fame(z,k)end local b=S();return b.fame and b.fame[z]or 0 end
zOo[34]=function(z)local k=bh(z)return k>=50 and d(-5851)or k>=15 and d(-5852)or k>-15 and d(-5853)or k>-50 and d(-5854)or d(-5855)
end
zOo[35]=function(e,p,rS,lZ,zL)e[#e+1]={'img',104,function(t,h,m)a.Face.who(t,h,m,0.85,p)s.bold(h+104,m+6,ah(d(-5856),p.age),19);s.text(h+104,m+34,s.pick(354,17,rS,(rS:gsub('^[^:]*: ',''))),17)if lZ then s.text(h+104,m+58,lZ,16)end
if zL then s.text(h+104,m+80,zL,16)end
end}end
zOo[36]=function(c)if not y.has(c,'ads')then return end
local C=dH().j[c.id]or{r=0}local p=bE(c.id*1000,3000)p.j,p.honest=C,p.tm==2 or p.tm==3
return p
end
zOo[37]=function()local c,b=E.town(),S()
local p=HT(c)if not p then return{{'h',d(-6147)},{'t',d(-6148)}}end
local C,_=p.j,a.st.day
local e={{'h',aa.name(p)}}yS(e,p,d(-6149),p.honest and d(-6150)or d(-6151),yW(c.id))
e[#e+1]={'t',C.r>=25 and d(-6152)or C.r<=-25 and d(-6153)
or d(-6154)}e[#e+1]={'s',(C.hush or 0)>_ and d(-6155)or(C.paid or 0)>_ and d(-6156)or C.r>=25 and d(-6157)
or C.r<=-25 and d(-6158)or d(-6159)}if C.last and _-C.last[1]<7 then e[#e+1]={'s',d(-6160)..ah(G(j3:get(C.last[3]and'pro'or'con')[C.last[2]]),E.name())}end
local ap=(25+(y.pop(c)>=3000 and 60 or 40))*R
local function aI(aY,aF,a0,fv,dD)e[#e+1]={'b',aY,function()if C.day==_ then return a.note(d(-6161))end
if not gI(aF)then return end
C.day=_
dH().j[c.id]=C
a.note(a0())end,fv,dD}end
aI(d(-6162),60,function()C.r=M(100,C.r+5+a.rnd(5));return d(-6163)end)
aI(d(-6164),90,function()C.int=_;return d(-6165)..kS(c,C,C.r>-25)end,nil,_-(C.int or-99)<28 and d(-6166)or nil)aI(d(-6167),60,function()
if p.honest then C.r=N(-100,C.r-35);return d(-6168)..kS(c,C,false)end
aB('hero',{c.id,'folk'},ap,'bribe')C.paid,C.r=_+120,N(C.r,20)return d(-6169)
end,at(ap),b.cash<ap and d(-226)or nil)aI(d(-6170),60,function()if ed(X(20+(p.tm==4 and 30 or 0)+E.q(1)*6,5,85))then C.hush,C.r=_+180,M(C.r,-20);return d(-6171)end
C.r=N(-100,C.r-40)return d(-6172)..kS(c,C,false)end)return e
end
end
do
local I,a,ah,d,s,v5=Sim.coldEnv[4670]()
zOo[3]=function(j)
local g=a.st.fam and a.st.fam.kids[j]local e={{'h',d(-3971)}}if not g or g.away or ah.age(g)>=18 then return e end
e[#e+1]={'r',ah.kidName(g),I.style(g)}e[#e+1]={'s',d(-13089)}
if g.review then e[#e+1]={'r',d(-13090),tostring(math.max(0,(g.review-a.st.day+6)//7))}end
for k,u in ipairs(v5)do
e[#e+1]={'b',a.T(u[1]),function()if g.style~=k then g.style,g.review=k,a.st.day+336 end
a.save();s.back()end,a.T(u[5])}
end
e[#e+1]={'b',d(-13091),function()g.style,g.review=nil,nil;a.save();s.back()end}return e
end
end
do
local P,U,a,ap,d,s=Sim.coldEnv[4674]()
zOo[4]=function(b,c,j,k)local u=P[k]if not u then return d(-13226)end
if k==11 and(b.town==(b.startTown or b.born)or b.visited and b.visited[b.town])then
return d(-13227)end
if k==1 and a.W.around(c,'w')==0 then return d(-13228)end
if k==2 and a.W.around(c,'f')==0 then return d(-13229)end
if k==7 and a.year()<1888 then return d(-13230)end
if k==9 and not(b.home and b.home.town==c.id)then return d(-13231)end
if b.cash<ap(u)then return d(-13232)end
end
zOo[5]=function(k)k=P[k]and k or 1
local b,u=a.st.hero,P[k]local e={{'h',a.T(u[1])},{'r',d(-13239),a.money(ap(u))},{'r',d(-301),'-'..u[4]},{'r',a.T(U.SK[U.SKBY[u[2]]][2]),tostring(U.sk(u[2]))},{'t',d(-13240)},
s.action('hobby',nil,k),{'b',b.favorite==k and d(-13241)or d(-13242),function()b.favorite=k;a.save()end},{'b',d(-13243),s.link('schedule')}}return e
end
zOo[63]=function(e,b)e[#e+1]={'bar',d(-301),b.stress or 0,b.stress or 0}e[#e+1]={'bar',d(-302),b.burnout or 0,b.burnout or 0}
end
end
do
local E,V,a,aa,bj,d,f8,gg,ha,jD,jQ,s,y=Sim.coldEnv[4637]()
zOo[6]=function(i4)if i4>=80 then return d(-2750)elseif i4>=55 then return d(-2751)elseif i4>=30 then return d(-2752)elseif i4>=12 then return d(-2753)end
return d(-2754)end
zOo[7]=function()local b,c=a.st.hero,E.town()local e={{'h',d(-999)}}if#b.pp==0 then e[#e+1]={'t',d(-2786)}end
for B,f in ipairs(b.pp)do
e[#e+1]={'b',aa.name(f),function()s.go('person',f)end,(f.town~=c.id and y.name(a.st.towns[f.town])..' · 'or'')..ha.tier(f.rel)..' · '..f.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for B,D in ipairs(A.owed)do e[#e+1]={'r',d(-2787),jD(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2788)}return e
end
zOo[17]=function(f)if type(f)=='table'and f.rel then for B,p in ipairs(a.st.hero.pp)do if p==f then return end end end
return{{'h',d(-999)},{'t',d(-2784)},{'b',d(-772),function()s.back()end}}end
zOo[18]=function(f)local e=f8(f)if e then return e end
e={gg(f)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',aa.about(f)}
a.Pulse.about(e,f)e[#e+1]={'b',d(-2789),function()ha.open(f);s.go('talk',f)end,nil,bj(f)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=V.by[z]local an,Q=V.can(i,nil,f)if not an or Q~='other'then
e[#e+1]={'b',a.T(i.name),function()
local W=V.run(i,nil,f)if a.st.hero.dead then a.forget();s.home('dead')elseif W and z=='stay'then a.save();s.home('hero')end
end,jQ(i),an}end
end
for B,a0 in ipairs(s.personMore)do a0(e,f)end
return e
end
end
do
local dr,ji,nk,qU,ra,t0,y=Sim.coldEnv[4635]()
zOo[8]=function(c,j)return y.at(c,j)and nk(c,j)//25 or 0 end
zOo[39]=function(c,g,bP,r)return ra(dr(bP,g,r and qU:get(r)[2])+(g.cap>0 and t0(((ji:get(g.id)or ji:get('hut'))[1]).up)or 0),c)end
zOo[40]=function(g)return(ji:get(g.id)or ji:get('hut'))[1]end
end
do
local AH,BY,CD,CN,C_,D1,DU,E,G,J,N,R,S,V,X,a,aa,ag,bK,c2,cG,cT,d,dI,dt,ei,fd,gH,gr,jX,kS,kl,nG,nx,oU,og,oh,pS,r7,ri,s,t5,tH,tc,wO,xd,y,z9,zF,zI,zZz=Sim.coldEnv[4636]()
zOo[9]=function(z)local C=S().job;return C and C.town==z and C or nil end
zOo[10]=function()local q,a1,b=a.st,dI(),S()local z=b.town
if fd(100)<=30 then z=fd(#q.towns)end
local c=q.towns[z]local es={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local Q=CD[a.hash(q.seed,q.day,112)%#CD+1]if c2.wave(Q)and(not a1.waves or(a1.waves[Q]or 0)<=q.day)then es[#es+1]=Q;es[#es+1]=Q end
end
if zI(z)and y.pop(c)>=150 then es[#es+1]='strike'end
if J.around(c,'w')>0 then es[#es+1]='flood'end
if fd(12)==1 and q.day>=3*336 and not(a1.war and q.day-a1.war<15*336)then es={'war'}end
if#es>1 and fd(4)==1 then es[#es+1]='crisis';es[#es+1]='boom'end
for B=1,4 do
local Q=es[fd(#es)]
local mw=Q==a1.last
for B,bc in ipairs(a1.ev)do if kl(bc,z)and(bc.k==Q or jX:get(Q).land and jX:get(bc.k).land)then mw=true end end
if not mw then a1.last=Q;c2.spawn(Q,z);return end
end
end
zOo[20]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[21]=function(m)m=tostring(m);for j=1,#nG//4 do if nG:sub(j*4-3,j*4)==m then return j end end end
zOo[22]=function(c)return G(gr('papers')[a.hash(a.st.seed,c.id,13)%6+1])end
zOo[23]=function(c)local v=a.st.day
local k=og(v)if y.has(c,'ads')then return k end
if y.has(c,'mail')then return v%28>=(y.pop(c)<150 and 4 or 1)and k or k-1 end
end
zOo[24]=function(k)for B,e_ in ipairs(dI().iss)do if e_.n==k then return e_ end end end
zOo[25]=function(i7,k,bW,F)local W,dD={},xd[i7]local m=(k-1)//12
for j=1,wO[i7]do
local eG=DU[dD+j]if not eG or m>=eG//10000 and m<=eG%10000 then W[#W+1]=j end
end
local co,vl=a.st.seed,#a.st.towns
for C=1,bW do
local j=W[(a.hash(co,i7*91,17)%#W+k*3+C)%#W+1]local i=a.hash(co,k*11+i7*5+C,3)%vl+1
local e=a.hash(co,k*13+i7*7+C,9)%vl+1
if e==i then e=e%vl+1 end
F[#F+1]={i7,'T',j,i,e,2+a.hash(co,k*5+C,i7)%8}
end
end
zOo[26]=function(k,c)local q,a1,b=a.st,dI(),S()local i={}local fc=0
for B,bc in ipairs(a1.ev)do
if fc<2 then i[#i+1]={1,'E',bc.k,bc.town,bc.left,bc.nat};fc=fc+1 end
end
local ft=a1.plan
if ft and ft.day>q.day and fc<2 then i[#i+1]={1,'F',ft.k,ft.town};fc=fc+1 end
local CO=CN((k-1)//12)if CO and fc<3 then i[#i+1]={1,'Y',CO};fc=fc+1 end
bK(1,k,3-fc,i)local x=b.fame and b.fame[c.id]or 0
if x>=40 then i[#i+1]={3,'H',c.id,x}else
local o=y.scan(c)local r,B,C=y.labour(c)i[#i+1]={3,'M',c.id,X(58-(o.shut*2+o.ruins*3)*40//N(1,#c.plots)+(c.gov>0 and 6 or-10)+(C>=r and 6 or-6),15,88)}
end
bK(3,k,2,i)bK(4,k,2,i)if k%4==0 then i[#i+1]={4,'G',a.hash(q.seed,k,5)%4+1,0,0}else i[#i+1]={4,'K',(k*17+q.seed%1000)%tc.n+1}end
return i
end
zOo[27]=function(b,c)local k=t5(c)if not k then return d(-2143)end
if zF(k)then
if k<og(a.st.day)then return d(-2144)end
return d(-2145)
end
end
zOo[28]=function(u)local q=a.st
local function ij(z)local c=q.towns[z or 0];return c and y.name(c)or'?'end
local Q=u[2]if Q=='local'then
local n=u[3]return a.Legacy.article(n)elseif Q=='T'then
local e_=u[3]<=wO[u[1]]and D1:get(xd[u[1]]+u[3])
if not e_ then return'?',''end
local sJ,B2=q.towns[u[4]],q.towns[u[5]]local gF,cc=sJ and a.W.natOf(sJ)or r7(),B2 and a.W.natOf(B2)local qb={a=ij(u[4]),b=ij(u[5]),m=sJ and z9(sJ)or'?',n=tostring(u[6]),l=G(oh(gF)),k=G(cc and cc~=gF and(a.st.nn or 1)>1 and oh(cc)or nx(u[4]+u[6],gF))}
local av=G(e_[2]):gsub('{n ([^|}]*)|([^}]*)}',function(FD,pR)return u[6]..' '..(u[6]<5 and FD or pR)end)return(G(e_[1]):gsub('{(%a)}',qb)),(av:gsub('{(%a)}',qb))elseif Q=='E'or Q=='F'then
local g=jX:get(u[3])if not g then return'?',''end
local aH=(u[4]or 0)>0 and u[4]or nil
local b9=aH and ij(aH)or G(oh(u[6]or r7()))if Q=='E'then return G(g.t)..' · '..b9,G(g.e)..a.F(d(-2147),u[5]),aH end
return d(-2148)..G(g.t)..' · '..b9,d(-2149)..G(g.e),aH
elseif Q=='Y'then
local m=ei:get(u[3])return d(-2150),m and G(m[2])or''elseif Q=='J'then
local g=ag.list[u[4]]local b3=u[10]and g and a.Work.postName(g.id,u[10],u[5],a.year())or a.T(ag.tier[u[5]].name)return ij(u[3])..' · '..a.money(u[6])..d(-825),
(u[9]and a.F(d(-2151),g and a.T(g.name)or'?',b3,u[7],a.span(u[9]))or a.F(d(-2152),g and a.T(g.name)or'?',b3,u[7],u[8])),u[3]
elseif Q=='D'then
return ij(u[3])..d(-2153),d(-2154)elseif Q=='U'then
return d(-2155),a.F(d(-2156),ij(u[3]),a.span(u[4])),u[3]
elseif Q=='M'then
local c=q.towns[u[3]]local l=u[4]return d(-2157)..(c and z9(c)or'?'),ij(u[3])..d(-2158)..X((l+5)//10,1,9)..d(-2159)..(l>=60 and d(-2160)or l>=45 and d(-2161)or d(-2162))
elseif Q=='H'then
return d(-2163),E.name()..d(-2164)..ij(u[3])..d(-2165)
elseif Q=='K'then
return d(-2166),G(tc:get(u[3])or tc:get(1))elseif Q=='G'then
local p=u[3]local l
if p==1 and u[4]>0 then l=a.F(d(-2167),ij(u[4]),u[5])
elseif p==2 and u[4]>0 then l=a.F(d(-2168),ij(u[4]),u[5])elseif p==3 and u[5]>0 then l=a.F(d(-2169),u[5])
else l=d(-2170)end
return d(-2166),l
end
return'?',''end
zOo[29]=function()local q,a1,b,c=a.st,dI(),S(),E.town()local k=t5(c)local e_=zF(c2.view or k or 0)if not e_ then
c2.view=nil
local e={{'h',AH(c)},{'s',d(-2256)}}
if k then
if zZz.fS5.n~=k or zZz.fS5.t~=c.id or zZz.fS5.st~=q or zZz.fS5.ru~=a.ru then zZz.fS5={n=k,t=c.id,st=q,ru=a.ru,s=(kS(ri(k,c)[1]))}end
e[#e+1]=dt(pS(k))e[#e+1]={'t',d(-2257)..'«'..zZz.fS5.s..'».'}e[#e+1]={'t',d(-2258)}
local i=V.by[y.has(c,'ads')and'issue'or'issue2']e[#e+1]={'b',cG(d(-2259)),function()V.run(i)if b.dead then a.forget();s.home('dead')else zZz.m14=1;a.save()end
end,a.span(i.mins),V.can(i)}else
e[#e+1]={'t',d(-2260)}
end
if#a1.iss>0 then
e[#e+1]={'b',d(-2261),function()c2.view=a1.iss[#a1.iss].n;zZz.m14=1 end}end
return e
end
local e={{'h',AH(q.towns[e_.c]or c)..' · '..pS(e_.n)},BY({d(-2262),d(-2263),d(-2264),d(-2265)},zZz.m14,function(v)zZz.m14=v end)}
local c7
for B,u in ipairs(e_.a)do
if u[1]==zZz.m14 then
local b3,fz,cW=kS(u)c7=true
e[#e+1]=dt(b3)e[#e+1]={'t',fz}if cW and cW~=c.id and q.towns[cW]then e[#e+1]={'b',d(-2254)..': '..y.name(q.towns[cW]),function()s.go('trip',cW)end}end
e[#e+1]=gH()end
end
if zZz.m14==4 then
local f5=oU:get(e_.ad)or oU:get(1)e[#e+1]=dt(d(-1803))e[#e+1]={'t',G(f5[1])}if e_.done then e[#e+1]={'s',d(-2266)}elseif e_.n~=k or e_.c~=c.id then e[#e+1]={'s',d(-2267)}
else
e[#e+1]={'b',cG(G(f5[2])),function()q.min=q.min+f5[3]b.energy=N(0,b.energy-E.tire(f5[4]))e_.done=true
local z3=not f5[7]or fd(100)<=60
local ar=z3 and f5[5]or{cash=(f5[5].cash or 0)<0 and f5[5].cash or nil}a.note(cT('ad',b.town,{f5[1],f5[6]and(z3 and f5[6]or f5[7])or C_},tH(ar,c)))
a.save()end,nil,b.energy<E.tire(f5[4])+5 and d(-1924)or(f5[5].cash or 0)<0 and b.cash<-f5[5].cash*R and d(-226)or q.min+f5[3]>a.DAY and d(-466)or nil}
end
elseif zZz.m14==2 and not c7 then e[#e+1]={'t',d(-2268)}end
e[#e+1]={'gap',8}local Z=1
for j,h in ipairs(a1.iss)do if h==e_ then Z=j end end
local t={'g'}local function as(A,aY)t[#t+1]={aY or pS(A),function()c2.view=A;s.page=1 end}end
if Z>1 then as(a1.iss[Z-1].n)end
if Z<#a1.iss then as(a1.iss[Z+1].n)elseif k and e_.n<k then as(k,d(-2269))end
if#t>1 then e[#e+1]=t end
return e
end
zOo[30]=function(k,aK)local gG=a.st.nn or 1
if gG<2 then return gr('far')[k%4+1]end
local g=k%(gG-1)+1
if g>=(aK or r7())then g=g+1 end
return oh(g)end
zOo[31]=function(c)if a.Civic and a.Civic.mayor then return a.Civic.mayor(c)end
local n=a.hash(a.st.seed,c.id,77)return aa.name({f=false,n=n%12+1,s=n//12%16+1})end
end
do
local a=Sim.coldEnv[4646]()
zOo[11]=function(bO,aH,...)if a.Press then a.Press.note('town',bO,aH,...)else a.news(bO,aH,...)end end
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
local a,aa,d,dW,s=Sim.coldEnv[4684]()
zOo[14]=function(f,b,gU)if not f.age or f.age<18 or f.mate or f.kin or not f.work then return end
local q=a.st
local lu=a.Memory.id(f)local fg=a.hash(q.seed,lu,gU,731)local jk=f.aim or a.hash(q.seed,lu,77)%3+1
f.aim=jk
local qz=f.work>0
local gY=qz and(f.grade or 1)or 0
local aG=f.means or 45
f.means=a.clamp(aG+(qz and gY+1 or-4)+(jk==3 and 1 or 0)+fg%9-5-(f.children or 0),0,100)if aG<80 and f.means>=80 or aG>15 and f.means<=15 then
a.news(f.means>=80 and{'3sq','3sq'}or{'3sr','3sr'},0,aa.full(f))
end
if not f.wed and fg//10%100<(jk==2 and 5 or 2)then
f.wed=gU
a.news(f.ex and{'3ss','3ss'}or{'3st','3st'},0,aa.full(f))elseif f.wed and gU-f.wed>=10 and f.age<45 and(f.children or 0)<3 and fg//1000%100<(jk==2 and 4 or 2)then
f.children=(f.children or 0)+1;f.wed=gU
a.news({'3su','3su'},0,aa.full(f))end
if qz and gY<3 and fg//100000%100<(jk==1 and 8 or 3)then
gY=gY+1
if gY==3 and a.Career.member(b,2)==f and not b.job.chiefDay and a.Scene.push('newchief',{uid=lu})then
local v6=b.job.team
v6[1],v6[2]=lu,v6[1]b.job.chiefDay=q.day
else a.news({'3sv','3sv'},0,aa.full(f))end
end
f.grade=math.max(1,gY)if f.town==b.town and f.rel+dW.trait(1)+dW.trait(3)>=65 and f.means>=55 and b.stock<3 and fg%4==0 then
f.means=f.means-6;b.stock=b.stock+2
a.news({'3sw','3sw'},0,aa.full(f))end
end
zOo[15]=function()
return{{'h','Life17 '..a.ver},{'r',d(-15844),a.memKB()..' KiB'},{'r',d(-15845),a.Log.peak..' KiB'},{'s',a.Log.at..' · '..tostring(a.bankMode)},{'b',d(-789),s.link('log')},{'b',d(-15846),function()a.collect()end}}
end
end
do
local A0,Df,E,a,aV,bs,d,s=Sim.coldEnv[4676]()
zOo[16]=function()local b=a.st.hero
local e={{'h',d(-13451)},{'t',d(-13454)}}
local cl,fM={},{}for j=1,a.Perks.LIST.n do
local u=a.Perks.LIST:get(j)if b.perks and b.perks[u[1]]then cl[#cl+1]=u else fM[#fM+1]=u end
end
if#cl==0 then e[#e+1]={'s',d(-13455)}end
for B,u in ipairs(cl)do e[#e+1]={'r',a.T(u[2]),u[7]and d(-13456)or''};e[#e+1]={'s',a.T(u[4])}end
e[#e+1]={'s',d(-13457)}for B,u in ipairs(fM)do if not u[7]then e[#e+1]={'t',a.T(u[2])..': '..a.T(u[3])..'.'}end end
return e
end
zOo[49]=function()local e={{'h',d(-12756)},{'t',d(-13460)}}for B,t in ipairs(a.Rep.G)do
e[#e+1]={'r',a.T(a.Rep.NAME[t]),a.Rep.word(a.Rep.get(t))}e[#e+1]={'s',a.T(a.Rep.GIVES[t])}end
return e
end
zOo[64]=function()local b=a.st.hero
local e={{'h',d(-13442)},{'s',d(-13443)}}a.Mind.rows(e,b)e[#e+1]={'g',{d(-13444),s.link('biography')},{d(-13445),s.link('schoolmates')}}
e[#e+1]={'b',d(-13237),s.link('leisure')}for j=1,6 do e[#e+1]={'bar',a.T(E.STATS[j][1]),A0(bs.q(j)),bs.q(j)+4}end
e[#e+1]={'s',d(-13446)}for j=7,13 do e[#e+1]={'bar',a.T(bs.SEC[j-6]),A0(bs.q(j)),bs.q(j)+4}end
e[#e+1]={'s',d(-13447)}local c7
for B,L in ipairs(Df)do
local w=aV.trail(L[1])if math.abs(w)>=2 then
c7=true
local ab=w>0 and d(L[2],L[3])or d(L[4],L[5])e[#e+1]={'r',ab,math.abs(w)>=6 and d(-13448)or d(-13449)}
end
end
if not c7 then e[#e+1]={'t',d(-13450)}end
e[#e+1]={'b',d(-13451),s.link('perks')}e[#e+1]={'b',d(-13452),s.link('skills')}
e[#e+1]={'b',d(-13453),s.link('rep')}e[#e+1]={'b',d(-12753),s.link('deeds')}return e
end
end
do
local AI,AJ,E,EB,Et,G,M,S,a,b3,ba,bp,cG,d,dI,eG,eZ,ei,mY,my,nv,s,xL,xU,x_,y=Sim.coldEnv[4647]()
zOo[19]=function()local b,_=S(),a.st.day
local C=b.jail
if not C then return{{'h',d(-8018)}}end
local cI=not C.kind and _-C.day>28
local e={{'h',d(-8019)},{'s',bp(C)},{'t',d(-8020)..my(C.ch)..'. '..(C.kind=='death'and d(-8021)or C.kind=='life'and d(-8022)or eG(C.total)..'.')}}
b3(e,d(-8023))e[#e+1]={'s',C.app and d(-8024)or cI and d(-8025)
or d(-8026)}if not C.app and not cI then
for gq=1,2 do
local k=eZ(C.total,60,15,gq==2)
e[#e+1]={'b',(gq==2 and d(-8027)or d(-8028))..ba(xL(C,gq==2)),function()Et(C,gq==2)end,a.money(k),b.cash<k and d(-7977)..a.money(k)..'.'or nil}end
end
b3(e,d(-8029))local en=C.beg and 168-(_-C.beg)or 0
e[#e+1]={'s',d(-8030)}
e[#e+1]={'b',d(-8031)..ba(xU(C)),function()EB(C)end,nil,en>0 and d(-8032)..en..'.'or nil}
b3(e,d(-8033))en=x_(C)-C.served
e[#e+1]={'s',C.kind=='death'and d(-7910)or en>0 and d(-8034)..eG(en)..'.'
or d(-8035)}if en<=0 then e[#e+1]={'b',d(-8036)..ba(AJ(C)),AI}end
return e
end
zOo[38]=function()local b=S()local C=b.jail
if not C then return{{'h',d(-8018)},{'b',d(-8040),function()s.home('place')end}}end
local lH,jQ=nv:get('acts'),dI().terms
return{{'h',d(-8041)..y.name(E.town())},{'s',bp(C)..(jQ>1 and d(-8042)..jQ or'')},
{'bar',d(-457),b.health},{'bar',d(-8043),100-b.mood},{'bar',d(-8044),C.resp},{'bar',d(-8045),C.guard},{'img',28+#lH*46,function(B,h,m,r)s.bold(h,m+2,d(-8046),19)
for j,i in ipairs(lH)do
local bu,bn=m+28+(j-1)*46,C.act==j
s.round(h,bu,r,42)if bn then s.round(h+3,bu+3,r-6,36,6);s.fill(h+10,bu+9,8,8)end
s.bold(h+(bn and 26 or 12),bu+2,G(i[1])..(j==6 and C.dig>0 and' · '..C.dig..'%'or''),18)s.text(h+12,bu+22,cG(G(i[2])),15)
s.hit(h,bu,r,42,function()C.act=j end)end
end},{'g',{d(-8047),function()mY(28)end},{(C.kind or C.left>=ei)and d(-8048)or d(-8049),function()mY(M(ei,C.kind and ei or C.left))end},C.dig>=100 and{d(-8050),s.link('breakout')}or{d(-8051),AI},{d(-8052),s.link('plea')}}}
end
end
do
local D4,G,X,a,aH,aM,aX,ag,ci,d,gb,s,sZ,vS,vh,xn,y,zZz=Sim.coldEnv[4665]()
zOo[41]=function(g)return g.cap>0 or g.id=='farm'or g.id=='fishery'or g.id=='sawmill'end
zOo[42]=function()if not zZz.T0.home then return ag.list[ag.by[zZz.T0.kinds[zZz.T0.n]]]end
return ag.list[ag.by[zZz.T0.p==4 and'offices'or zZz.T0.p==1 and(zZz.T0.w==1 and'hut'or'house')or zZz.T0.fl<=3 and'rows'or'tenement']]
end
zOo[43]=function()return math.min(xn[zZz.T0.w],zZz.T0.p==1 and 2 or 5)end
zOo[44]=function(g)if not(zZz.T0.home and zZz.T0.fl)then return aX.plan(g)end
local aM,n=aX.plan(g),{}for x=1,zZz.T0.fl do
local p=''for o=1,zZz.T0.rm do
local h=zZz.T0.p==1 and(aM[x]and aM[x]:sub(o,o)or'')or zZz.T0.p==4 and'f'or zZz.T0.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
n[x]=p
end
return n
end
zOo[45]=function(c,g)return aX.cost(c,g,vS(g),zZz.T0.w)end
zOo[46]=function(c)return not(zZz.T0.at and y.ownerOf(c.plots[zZz.T0.at])==2)end
zOo[47]=function(i)
local c=aH(i)if not c then return{{'h',d(-12772)}}end
if zZz.T0.a~=i then
zZz.T0={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local g=ci()zZz.T0.w=(zZz.T0.home or not sZ(g))and 2 or 1
end
local e={{},{'s',y.name(c)..d(-12773)}}
if zZz.T0.home then
e[#e+1]={'t',d(-12774)}for k,ay in ipairs(D4)do e[#e+1]={'b',(zZz.T0.p==k and'[x]  'or'[  ]  ')..G(ay),function()zZz.T0.p=k;if k>1 and zZz.T0.rm<3 then zZz.T0.fl,zZz.T0.rm=2,4 end
end}end
elseif#zZz.T0.kinds>1 then
local aO={'g'}for k,z in ipairs(zZz.T0.kinds)do aO[#aO+1]={G(ag.list[ag.by[z]].name),function()zZz.T0.n=k end,zZz.T0.n==k}end
e[#e+1]=aO
end
local g=ci()if not g.open then
e[#e+1]={'t',d(-10082)}local aO,dd={'g'},a.year()for r=1,aX.walls().n do
local h=aX.walls():get(r)if dd>=h[4]and(r~=1 or sZ(g))then aO[#aO+1]={G(h[1])..(zZz.T0.home and a.F(d(-12775),xn[r])or''),function()zZz.T0.w=r end,zZz.T0.w==r}end
end
e[#e+1]=aO
if not sZ(g)then e[#e+1]={'s',d(-12776)}end
end
if zZz.T0.w==1 and not sZ(g)then zZz.T0.w=2 end
g=ci()local nj=aX.walls():get(zZz.T0.w)if zZz.T0.home then
local al=gb()zZz.T0.fl,zZz.T0.rm=X(zZz.T0.fl,1,al),X(zZz.T0.rm,1,5)
g=ci()if al>1 then e[#e+1]={'slide',d(-12777),zZz.T0.fl,al,function(w)zZz.T0.fl=w end}else e[#e+1]={'r',d(-12777),'1'}end
e[#e+1]={'slide',d(-12778),zZz.T0.rm,5,function(w)zZz.T0.rm=w end}e[#e+1]={'s',d(-12779)}
else
local k=0
for B,n in ipairs(vS(g))do k=k+#n end
e[#e+1]={'s',a.F(d(-12780),k)}end
e[1]={'h',a.F(d(-12781),G(g.name))..(g.open and''or', '..a.lower(G(nj[1])))}
local O=aM(c,g)e[#e+1]={'r',d(-7427),a.money(O)}if zZz.T0.who=='hero'and vh(c)then e[#e+1]={'r',d(-12782),a.money(y.land(c))}end
if not g.open then e[#e+1]={'s',a.F(d(-12783),a.lower(G(nj[1])),nj[2])}end
e[#e+1]={'b',d(-12784),function()s.go('tender',i)end}return e
end
end
do
local d=Sim.coldEnv[4619]()
zOo[48]=function(k)return k>=60 and d(-448)or k>=25 and d(-449)or k>=8 and d(-450)
or k>-8 and d(-451)or k>-25 and d(-452)or k>-60 and d(-453)or d(-454)end
end
do
local G,N,X,a,aL,ca,d,f8,hG,le,lg,y,zZz=Sim.coldEnv[4660]()
zOo[50]=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return f8()end
local c,j=q.towns[i.t],i.i
local g,f=y.at(c,j)if not g or y.condOf(f)==0 or ca.razing(c,j)then return f8()end
local bl,aA=y.condOf(f),le(c,g,f)local K=c.id*1000+j
if zZz.bK0.key~=K then zZz.bK0={key=K,v=10,f=3}end
zZz.bK0.v=X(zZz.bK0.v,math.min(bl+1,10),10)local e={{'h',a.F(d(-12658),G(g.name))}}e[#e+1]={'bar',d(-984),bl*10,bl}
if bl<9 then e[#e+1]={'slide',d(-12659),zZz.bK0.v-bl,10-bl,function(w)zZz.bK0.v=bl+w end,zZz.bK0.v..'/10',tostring(bl+1),'10'}end
e[#e+1]={'s',d(-12660)}
local n=c.rp and c.rp[j]if n then e[#e+1]={'note',a.F(d(-12661),n[1],ca.crewName(hG(c)[n[3]]or hG(c)[2]))}end
if not aA then e[#e+1]={'t',d(-12662)};return e end
local ht=zZz.bK0.v-bl
local o=hG(c)[zZz.bK0.f]local x=aL:get(o.k)local O=ca.price(o,y.fix(c,j),aA=='hero')//x[4]*x[4]*ht
e[#e+1]={'r',d(-953),a.money(O)..(aA=='hero'and d(-12663)or d(-12664))}
e[#e+1]={'r',d(-12665),a.F(d(-12666),ht*x[4])}local dD=ht<=0 and d(-12667)or lg(c,aA)<O and(aA=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',a.F(d(-12669),zZz.bK0.v),function()c.rp=c.rp or{}c.rp[j]={zZz.bK0.v,0,zZz.bK0.f,aA=='hero'and 1 or nil,aA=='hero'and o.cut or nil}a.note(a.F(d(-12670),a.People.name(o),zZz.bK0.v,ht*x[4]))
end,nil,dD}if n then e[#e+1]={'b',d(-12671),function()c.rp[j]=nil;if not next(c.rp)then c.rp=nil end end}end
e[#e+1]={'h',d(-12672)}ca.crewRows(e,c,y.fix(c,j)*N(1,ht),zZz.bK0.f,function(k)zZz.bK0.f=k end,aA)
return e
end
end
do
local dL=Sim.coldEnv[4623]()
zOo[51]=function(t,h,m,jK,f,dw)if not f.look then f.look=dL.random(f.f and 2 or 1,(f.n or 1)*977+(f.s or 1)*131+(f.f and 7 or 0))end
dL.draw(t,h,m,jK,f.look,f.age or 30,dw)end
end
do
local AY,Bi,E,G,HY,M,N,R,S,a,ak,ba,d,de,dk,nR,p,qS,s,y,y5,yZ,zp=Sim.coldEnv[4649]()
zOo[52]=function(aF,ps)if a.st.min+aF>a.DAY then return d(-466)end
if ps and S().energy<ps+5 then return d(-8388)end
end
zOo[53]=function(aM)return aM>=66 and d(-8389)or aM>=52 and d(-8390)or aM>=40 and d(-4585)or d(-5677)
end
zOo[54]=function(c,g)for c1 in qS[g][1]:gmatch('%S+')do if y.has(c,c1)then return c1 end end
end
zOo[55]=function(c,g,k)return N(3*R,y.wage(c,420)//5*(80+k*45)//100*qS[g][3]//100*(100+p(5)*4)//100)
end
zOo[56]=function(g,k)local n=qS[g]return 58+p(1)*n[4]+p(2)*n[5]//2+p(3)*n[6]+de().dr//5-k*7-(g==3 and 3 or 0)end
zOo[57]=function(c,g)local b,A=S(),de()if not zp(c,g)then return d(-8460)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-8461)..v..'.'end
if dk.able(S(),'fight')then return d(-8462)end
if b.ill then return d(-8463)end
if b.health<45 then return d(-8464)end
if b.energy<35 then return d(-8465)end
return nR(120)end
zOo[58]=function()local b,A,c=S(),de(),E.town()local e={{'h',d(-8480)},{'s',d(-8481)..A.rw..d(-8482)..A.rl..(A.rwon>0 and d(-8483)..a.money(A.rwon)or'')..d(-8447)..A.dr}}
for g=1,3 do
local k=M(9,A.rr[g]+1)local eA,dN,aB=ak:get('kind')[g],ak:get('foe')[k],AY(c,g,k)local aA=y5[k*4+g]if not aA then aA={n=k,s=g+3,age=22+k*2};y5[k*4+g]=aA end
e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.72,aA)s.bold(h+88,m+2,G(eA[1])..(A.rch[g]and d(-8484)or d(-8485)..k..d(-8486)),20)
for j,aE in ipairs(s.wrap(G(eA[2]),16,356))do if j<3 then s.text(h+88,m+8+j*20,aE,16)end end
s.text(h+88,m+70,s.pick(370,16,G(dN[1])..d(-8487).. 2+k..d(-8488)..a.money(aB),G(dN[1])..', '.. 2+k..' · '..a.money(aB)),16)
end}local an=HY(c,g)if an then e[#e+1]={'s',an}else
e[#e+1]={'s',a.cap(G(dN[2]))..'. '..d(-8489)..ba(Bi(g,k))..'.'}local aO={'g',{d(-8490),function()yZ(c,g,0)end}}local oE=M(b.cash,aB*2)
if oE>=2*R then aO[3]={d(-8491)..a.money(oE),function()yZ(c,g,oE)end}end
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
local G,Jb,ag,cW,d,gw,hU,rH,rV,s,z_,zZz=Sim.coldEnv[4654]()
zOo[60]=function()local P=zZz.ow0==1 and ag().worlds or rH()local e={{'h',d(-10052)},s.tabs({d(-10053),d(-10054)},zZz.ow0,function(g)rV(g)()end)}
if not P[1]then
e[3]={'t',zZz.ow0==1 and d(-10055)or d(-10056)}end
for j=#P,1,-1 do
local u=P[j]local l=zZz.ow0==1 and d(-10057)..u.nn..' · #'..u.seed or z_(u)
e[#e+1]=zZz.ow0==1 and hU(G(u.n)..'  ·  '..u.y0,l,gw(G(u.n)..'?',l,d(-10058),Jb,u))or hU(G(u.n)..' ('..u.b..' — '..u.d..')',l,cW('bio',j))end
return e
end
end
do
local E,X,a,aV,bs=Sim.coldEnv[4617]()
zOo[61]=function(j)if j<=6 then return E.q(j)end
local b,p,cH=a.st.hero,E.q,aV.trail
local a5=E.age()local vy=a.Perks and a.Perks.has or function()return false end
local w
if j==7 then w=(p(4)+p(2))//2+cH('brave')//3+cH('diligent')//4
elseif j==8 then w=(p(2)+p(5))//2+(a5>=35 and 1 or 0)+(aV.is('veteran')and 1 or 0)+(vy('iron')and 2 or 0)-((b.mood or 50)<25 and 1 or 0)elseif j==9 then w=(p(4)+p(6))//2+((b.edu or 0)>=2 and 1 or 0)+bs.sk('probe')//30
elseif j==10 then w=cH('diligent')//3+(aV.is('veteran')and 1 or 0)+((b.shifts or 0)>=600 and 1 or 0)-(cH('reckless')>2 and 1 or 0)elseif j==11 then
local gi=b.fame and b.fame[b.town]or 0
w=(b.job and b.job.tier>=3 and 1 or 0)+(aV.is('mayor')and 2 or 0)+gi//40+(a5>=40 and 1 or 0)+p(5)//2+bs.sk('lead')//40
elseif j==12 then w=X((a5-20)//10,0,4)+bs.n('crisis')//3
else w=p(2)//2+bs.n('crisis')//2+(vy('second')and 1 or 0)+(vy('iron')and 1 or 0)end
return X(w,-3,5)end
end
do
local a=Sim.coldEnv[4618]()
zOo[62]=function(z)local f=a.st and a.st.hero and a.st.hero.perks;return f and f[z]~=nil end
end
do
local X,a,bn,c5,d,e6,gz,k4,tU,y=Sim.coldEnv[4650]()
zOo[65]=function()local q,b=a.st,a.st.hero
local Y=q.civ and q.civ.of
local c=Y and q.towns[Y.c]local e={{'h',d(-8645)}}
if not c or b.town~=c.id then e[2]={'t',d(-8646)};return e end
e[#e+1]={'t',d(-8647)}e[#e+1]={'s',a.F(d(-8648),Y.appr,a.money(c.gov))}
for B,u in ipairs(e6)do
if gz(u)then
local z,r=u[1],c5:get(u[1])local _=bn(c,z)e[#e+1]={'h',a.T(r[1])}e[#e+1]={'s',a.T(r[2])}e[#e+1]={'s',d(-8649)..a.T(r[3])}e[#e+1]={'s',d(-8650)..a.T(r[4])}local ap=y.pop(c)*u[10]//100
if ap~=0 then e[#e+1]={'r',ap>0 and d(-8651)or d(-8652),a.money(ap<0 and-ap or ap)..d(-1733)}end
local en=_ and q.day-_<28 and d(-8653)
or Y.rday==q.day and d(-8654)or nil
e[#e+1]={'b',_ and d(-8655)or d(-8656),function()Y.rday=q.day
if _ then
k4(c,z)Y.appr=X(Y.appr+(u[9]>0 and-u[9]or-u[9]//2),0,100)
a.note(a.F(d(-8657),Y.appr))else
tU(c,z)Y.appr=X(Y.appr+u[9],0,100)a.note(a.F(d(-8658),Y.appr))
end
end,_ and d(-8659)or nil,en}end
end
return e
end
end
do
local Bl,G,H6,I,N,R,a,ah,at,bQ,d,eb,jJ,kM,kW,s,tz,vT,wK,y=Sim.coldEnv[4643]()
zOo[66]=function()local b=a.st.hero
local T=b.job
if not T or T.tier<2 then return end
local n=jJ(a.st.towns[T.town],T.plot)local h=n and n[5]if not h then return end
if kM[h]then return T.tier==2 and not(n.was and a.year()<1912)and h or nil end
return'call',h
end
zOo[67]=function()local q,b,r=a.st,a.st.hero,bQ()
local o=r.run
if o and b.town~=o.to then r.run=nil;o=nil end
if o then
local b7,b1=o.km,o.m
return{{'h',y.name(q.towns[o.h])..' — '..y.name(q.towns[o.to])},{'t',ah(d(-5738),y.name(q.towns[o.to]))},
{'b',d(-5739),function()Bl(o.h,b7,b1,true)end,a.span(b7*kM[b1]+20),vT(b7*kM[b1]+20,true)},{'b',d(-5740),function()s.home('place')end}}end
local b1,bV=I.mode()local e={{'h',b1=='call'and d(-5741)or d(-5742)}}
local T=b.job
if not b1 or T.town~=b.town then e[2]={'t',d(-463)};return e end
local c=q.towns[T.town]if b1=='call'then
if q.day<r.rest then e[2]={'t',ah(d(-5743),r.rest-q.day)}
else
e[2]={'t',a.cap(tz(bV))..'.'}e[3]={'b',d(-5744),kW,a.span(240)}end
e[#e+1]={'s',d(-5745)}
return e
end
e[2]={'s',d(-5746)..r.rn}local P=H6(c,b1)local B,aB=eb()for B,n in ipairs(P)do
local as=n[1]==c.id and n[2]or n[1]local aF=n[3]*kM[b1]+20
e[#e+1]={'s',n[3]..d(-5747)..a.span(aF)..' · '..(b1=='lorry'and d(-5748)..G(wK:get(a.hash(q.day,as,5)%wK.n+1))
or b1=='train'and d(-5749)or d(-5750))}e[#e+1]={'b',y.name(q.towns[as]),function()Bl(as,n[3],b1)end,at(N(3*R,aB*(10+aF*16//600)//100)),vT(aF)}
end
e[#e+1]=#P==0 and{'t',d(-5751)}or{'s',d(-5752)}
return e
end
end
do
local a,aj,bR,d,nh,s=Sim.coldEnv[4632]()
zOo[68]=function(w,i)if type(w)=='function'then return w(i)end return a.T(w)end
zOo[69]=function()local p=a.st.scenes
local u=p and p[1]local v=u and aj.defs[u.id]if not v then return{{'h',d(-1069)},{'b',d(-1070),function()s.back()end}}end
local i=u.a
local e={{'h',nh(v.t,i)}}local aA=v.who and v.who(i)if aA and a.Face then e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,aA);s.bold(h+96,m+30,a.People.name(aA),20)end}end
if u.out then
if u.ol==(a.ru and 1 or 0)then e[#e+1]={'t',u.out}end
e[#e+1]={'gap',10}local bp=aj.left and aj.left()or 0
if bp>0 then e[#e+1]={'b',d(-1071),function()aj.halt();bR()end,d(-1072)..bp}end
e[#e+1]={'b',d(-1070),bR}return e
end
e[#e+1]={'t',nh(v.x,i)}e[#e+1]={'gap',10}for B,D in ipairs(v.o or{{{'0Gk','0Gk'}}})do
local an=D.can and D.can(i)local aY=nh(D[1],i)e[#e+1]={'b',aY,function()if u.out or p[1]~=u or(D.can and D.can(i))then return end
local F=D[2]and D[2](i)if a.st.hero.dead then a.forget();s.home('dead');return end
if F==false then return end
if a.Self then a.Self.deed(D.mark)end
if type(F)=='string'and F~=''then u.out,u.ol=F,a.ru and 1 or 0 else bR()end
end,nil,an}end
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
local Bk,Cq,E,EQ,G,K,R,S,a,aC,aJ,ah,aj,bh,d,dy,j_,vU,xb,y,zo,zZz=Sim.coldEnv[4642]()
zOo[71]=function(f,i)local l=G(f):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end)
return(l:gsub('{(%a)}',function(g)return g=='g'and a.money(zZz.pz0)or g=='m'and i and i.v and a.money(i.v)or nil end))end
zOo[72]=function(D,i)local x=D[2]if D.need and not y.has(E.town(),D.need)then return d(-461)end
local o=x.bet and i.v or x.cash and x.cash<0 and not D.soft and a.px(-x.cash*R)if o and S().cash<o then return ah(d(-256),a.money(o))end
end
zOo[73]=function(v,g)local f=j_:get(v.id)if g=='t'then return f.t
elseif g=='x'then return function(i)return aJ(a.vary(v.id,f.x,i),i)end
elseif g=='o'then
local F={}for j,D in ipairs(f.o or j_:get('te_o').o)do
F[j]={function(i)return aJ(D[1],i)end,function(i)return dy(D,i)end,can=function(i)return EQ(D,i)end}end
return F
end
end
zOo[74]=function(z)if z:find('^hd_')or z:find('^wev_')or z:find('^care_')or z=='tk_req'then return 3 end
if z:find('^[dq]_')or z:find('^r%d')or z:find('^house_')or z=='v_quarrel'or z=='v_peace'then return 2 end
end
zOo[75]=function(u)return Bk(u.id)and not(u.id:find('^care_')and u.i==4)end
zOo[76]=function()local e=vU()local u=a.st.scenes and a.st.scenes[1]if not u or not aj.defs[u.id]then return e end
local aX,g,k=zo(),K(u.id,u.a),0
if u.out then
if u.i and Cq(u)and not aX.off and not aX.on[g]then
table.insert(e,#e,{'b',d(-4703),function()
aX.no[g],aX.seen[g],aX.on[g]=nil,nil,{i=u.i,id=u.id,a=u.a}u.out=u.out..'\n'..G(xb)end})end
return e
end
for C=1,#e do
local tR=e[C]local a0=tR[1]=='b'and tR[3]if a0 then
k=k+1
local j=k
tR[3]=function()local b=S()local mx,ab=b.cash,bh(b)u.i=j
a0()if b.dead or a.st.scenes[1]==u and not u.out then u.i=nil;return end
local yA,yC=b.cash-mx,bh(b)-ab
if yC>=3 and yA<=0 then aC.lived('good')elseif yC<=-3 and yA>=0 then aC.lived('bad')end
if not Cq(u)or aX.off or aX.no[g]or aX.on[g]then return end
local l=aX.seen[g]if l and l[1]==j then l[2]=l[2]+1 else l={j,1};aX.seen[g]=l end
if l[2]>=Bk(u.id)then
aX.on[g],aX.seen[g]={i=j,id=u.id,a=u.a},nil
if u.out then u.out=u.out..'\n'..G(xb)end
end
end
end
end
return e
end
end
do
local Ef,S,a,ai,aj,dA,lI,mf,vU=Sim.coldEnv[4656]()
zOo[77]=function()local e=vU()local p=a.st.scenes
local u=p and p[1]if not u or u.out or not aj.defs[u.id]then return e end
local z,i=u.id,u.a
local K=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local Z=mf:find(' '..tostring(K)..'=',1,true)local r=Z and mf:match('=(%S+)',Z)local k=0
for C=1,r and#e or 0 do
local a0=e[C][1]=='b'and e[C][3]if a0 then
k=k+1
local j=k
e[C][3]=function()a0()if S().dead or not(u.out or a.st.scenes[1]~=u)then return end
local o,H=0,dA()
for l in r:gmatch('[^/]+')do
o=o+1
local m=l~='-'and tonumber(Ef:match(' '..l..'(%d+)'))local g='ec_'..l
if o==j and m and not H.sown[g]and#H.due<24 then
local eB,fe,pQ=m//1000,m//10%100,m%10
local f=pQ==0 and type(i.n)=='number'and type(i.s)=='number'and i or lI(pQ>0)
for h=#H.due,1,-1 do if H.due[h].k==g then table.remove(H.due,h)end end
H.due[#H.due+1]={k=g,d=a.st.day+(eB+ai(fe-eB+1)-1)*336+ai(280),y=a.year(),n=f.n,s=f.s,f=f.f and true or false,j=pQ==2 or nil}end
end
end
end
end
return e
end
end
Sim.ov=zOo error('',0)
