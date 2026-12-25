local zOo={}
do
local E,G,HP,I,M,P,R,S,W,a,aB,aa,ah,at,bD,bf,bu,cF,d,d7,dD,dZ,eW,gG,j_,jo,jz,kN,o2,q3,s,wy,y,yR,yV,yf,yg=Sim.coldEnv[4643]()
zOo[1]=function()local c=E.town()if a.year()>=1998 then return 3 end
if y.has(c,'bank')then return y.pop(c)>=1500 and 10 or 25 end
if a.year()>=1905 and y.has(c,'mail')then return 25 end
end
zOo[2]=function(j)local A,b,x=dD(),S(),eW()local p=A.a and A.a[j or 0]if not p then return{{'h',d(-6013)}}end
local D=A.own[j]local e={{'h',jz(p)},{'s',o2(p)},{'img',150,function(t,h,m,r)
s.bold(h,m,at(p.p),26);s.text(h+200,m+8,d(-6038)..yf(p),18)s.round(h-2,m+40,r+4,104);yg(t,p,h+4,m+48,r-8,88)end},{'t',D and ah(d(-6039),D.n,at(wy(p,D.n)),at(D.b))or d(-6040)},
{'s',x and d(-6041)..dZ(x)or d(-6042)}}if p.k==2 and not p.dead then
e[#e+1]={'t',bu(p)}e[#e+1]={'b',d(-6043),function()
if not gG(120)then return end
p.s,p.r=a.st.day,p.x and 0 or p.v*100//p.p
E.fx({energy=-8})end,nil,b.town~=p.c and d(-6044)..y.name(a.st.towns[p.c])..'.'or nil}if p.x and p.r==0 and p.s and a.st.day-p.s<=120 then
e[#e+1]={'b',d(-6045),function()
jo(A,j,p)local c=E.town()aB(c.biz>=60*R and{c.id,'biz'}or'world','hero',60*R,'story')bf(c.id,10)a.note(cF(d(-6046)))
a.news({'1UV','1UV'},0,q3(p))end}end
end
if x and not p.dead then
e[#e+1]={'b',d(-4361),function()s.sum(d(-6048),d(-6049),b.cash,d(-6050),function(w)I.buy(j,w)end)
end,nil,b.cash<=0 and d(-795)or nil}end
if D then e[#e+1]={'g',{d(-6051),function()I.sell(j,true)end},{d(-6052),function()I.sell(j)end}}end
return e
end
zOo[33]=function(z,k)if k and k~=0 then return a.Self.fame(z,k)end local b=S();return b.fame and b.fame[z]or 0 end
zOo[34]=function(z)local k=bf(z)return k>=50 and d(-5851)or k>=15 and d(-5852)or k>-15 and d(-5853)or k>-50 and d(-5854)or d(-5855)
end
zOo[35]=function(e,p,rQ,lV,zJ)e[#e+1]={'img',104,function(t,h,m)a.Face.who(t,h,m,0.85,p)s.bold(h+104,m+6,ah(d(-5856),p.age),19);s.text(h+104,m+34,s.pick(354,17,rQ,(rQ:gsub('^[^:]*: ',''))),17)if lV then s.text(h+104,m+58,lV,16)end
if zJ then s.text(h+104,m+80,zJ,16)end
end}end
zOo[36]=function(c)if not y.has(c,'ads')then return end
local C=dD().j[c.id]or{r=0}local p=bD(c.id*1000,3000)p.j,p.honest=C,p.tm==2 or p.tm==3
return p
end
zOo[37]=function()local c,b=E.town(),S()
local p=HP(c)if not p then return{{'h',d(-6147)},{'t',d(-6148)}}end
local C,_=p.j,a.st.day
local e={{'h',aa.name(p)}}yR(e,p,d(-6149),p.honest and d(-6150)or d(-6151),yV(c.id))
e[#e+1]={'t',C.r>=25 and d(-6152)or C.r<=-25 and d(-6153)
or d(-6154)}e[#e+1]={'s',(C.hush or 0)>_ and d(-6155)or(C.paid or 0)>_ and d(-6156)or C.r>=25 and d(-6157)
or C.r<=-25 and d(-6158)or d(-6159)}if C.last and _-C.last[1]<7 then e[#e+1]={'s',d(-6160)..ah(G(j_:get(C.last[3]and'pro'or'con')[C.last[2]]),E.name())}end
local ap=(25+(y.pop(c)>=3000 and 60 or 40))*R
local function aI(aX,aF,a0,ft,dz)e[#e+1]={'b',aX,function()if C.day==_ then return a.note(d(-6161))end
if not gG(aF)then return end
C.day=_
dD().j[c.id]=C
a.note(a0())end,ft,dz}end
aI(d(-6162),60,function()C.r=M(100,C.r+5+a.rnd(5));return d(-6163)end)
aI(d(-6164),90,function()C.int=_;return d(-6165)..kN(c,C,C.r>-25)end,nil,_-(C.int or-99)<28 and d(-6166)or nil)aI(d(-6167),60,function()
if p.honest then C.r=P(-100,C.r-35);return d(-6168)..kN(c,C,false)end
aB('hero',{c.id,'folk'},ap,'bribe')C.paid,C.r=_+120,P(C.r,20)return d(-6169)
end,at(ap),b.cash<ap and d(-226)or nil)aI(d(-6170),60,function()if d7(W(20+(p.tm==4 and 30 or 0)+E.q(1)*6,5,85))then C.hush,C.r=_+180,M(C.r,-20);return d(-6171)end
C.r=P(-100,C.r-40)return d(-6172)..kN(c,C,false)end)return e
end
end
do
local I,a,ah,d,s,v4=Sim.coldEnv[4669]()
zOo[3]=function(j)
local g=a.st.fam and a.st.fam.kids[j]local e={{'h',d(-3971)}}if not g or g.away or ah.age(g)>=18 then return e end
e[#e+1]={'r',ah.kidName(g),I.style(g)}e[#e+1]={'s',d(-13089)}
if g.review then e[#e+1]={'r',d(-13090),tostring(math.max(0,(g.review-a.st.day+6)//7))}end
for k,u in ipairs(v4)do
e[#e+1]={'b',a.T(u[1]),function()if g.style~=k then g.style,g.review=k,a.st.day+336 end
a.save();s.back()end,a.T(u[5])}
end
e[#e+1]={'b',d(-13091),function()g.style,g.review=nil,nil;a.save();s.back()end}return e
end
end
do
local O,U,a,ap,d,s=Sim.coldEnv[4673]()
zOo[4]=function(b,c,j,k)local u=O[k]if not u then return d(-13226)end
if k==11 and(b.town==(b.startTown or b.born)or b.visited and b.visited[b.town])then
return d(-13227)end
if k==1 and a.W.around(c,'w')==0 then return d(-13228)end
if k==2 and a.W.around(c,'f')==0 then return d(-13229)end
if k==7 and a.year()<1888 then return d(-13230)end
if k==9 and not(b.home and b.home.town==c.id)then return d(-13231)end
if b.cash<ap(u)then return d(-13232)end
end
zOo[5]=function(k)k=O[k]and k or 1
local b,u=a.st.hero,O[k]local e={{'h',a.T(u[1])},{'r',d(-13239),a.money(ap(u))},{'r',d(-301),'-'..u[4]},{'r',a.T(U.SK[U.SKBY[u[2]]][2]),tostring(U.sk(u[2]))},{'t',d(-13240)},
s.action('hobby',nil,k),{'b',b.favorite==k and d(-13241)or d(-13242),function()b.favorite=k;a.save()end},{'b',d(-13243),s.link('schedule')}}return e
end
zOo[63]=function(e,b)e[#e+1]={'bar',d(-301),b.stress or 0,b.stress or 0}e[#e+1]={'bar',d(-302),b.burnout or 0,b.burnout or 0}
end
end
do
local E,V,a,aa,bh,d,f7,g8,gf,jM,jz,s,y=Sim.coldEnv[4636]()
zOo[6]=function(i1)if i1>=80 then return d(-2750)elseif i1>=55 then return d(-2751)elseif i1>=30 then return d(-2752)elseif i1>=12 then return d(-2753)end
return d(-2754)end
zOo[7]=function()local b,c=a.st.hero,E.town()local e={{'h',d(-999)}}if#b.pp==0 then e[#e+1]={'t',d(-2786)}end
for B,f in ipairs(b.pp)do
e[#e+1]={'b',aa.name(f),function()s.go('person',f)end,(f.town~=c.id and y.name(a.st.towns[f.town])..' · 'or'')..g8.tier(f.rel)..' · '..f.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for B,D in ipairs(A.owed)do e[#e+1]={'r',d(-2787),jz(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2788)}return e
end
zOo[17]=function(f)if type(f)=='table'and f.rel then for B,p in ipairs(a.st.hero.pp)do if p==f then return end end end
return{{'h',d(-999)},{'t',d(-2784)},{'b',d(-772),function()s.back()end}}end
zOo[18]=function(f)local e=f7(f)if e then return e end
e={gf(f)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',aa.about(f)}
a.Pulse.about(e,f)e[#e+1]={'b',d(-2789),function()g8.open(f);s.go('talk',f)end,nil,bh(f)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=V.by[z]local am,Q=V.can(i,nil,f)if not am or Q~='other'then
e[#e+1]={'b',a.T(i.name),function()
local Y=V.run(i,nil,f)if a.st.hero.dead then a.forget();s.home('dead')elseif Y and z=='stay'then a.save();s.home('hero')end
end,jM(i),am}end
end
for B,a0 in ipairs(s.personMore)do a0(e,f)end
return e
end
end
do
local dn,jf,ni,q6,qQ,tZ,y=Sim.coldEnv[4634]()
zOo[8]=function(c,j)return y.at(c,j)and ni(c,j)//25 or 0 end
zOo[39]=function(c,g,bO,r)return q6(dn(bO,g,r and qQ:get(r)[2])+(g.cap>0 and tZ(((jf:get(g.id)or jf:get('hut'))[1]).up)or 0),c)end
zOo[40]=function(g)return(jf:get(g.id)or jf:get('hut'))[1]end
end
do
local AE,BV,CA,CK,CX,DR,DZ,E,G,J,P,R,S,V,W,a,aa,ag,bI,c1,cF,cT,d,dE,dq,eb,fa,gF,gq,jT,kN,ki,nE,nv,oR,od,oe,pO,r5,re,s,t3,tF,ta,wN,xc,y,z6,zD,zG,zZz=Sim.coldEnv[4635]()
zOo[9]=function(z)local C=S().job;return C and C.town==z and C or nil end
zOo[10]=function()local q,a1,b=a.st,dE(),S()local z=b.town
if fa(100)<=30 then z=fa(#q.towns)end
local c=q.towns[z]local em={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local Q=CA[a.hash(q.seed,q.day,112)%#CA+1]if c1.wave(Q)and(not a1.waves or(a1.waves[Q]or 0)<=q.day)then em[#em+1]=Q;em[#em+1]=Q end
end
if zG(z)and y.pop(c)>=150 then em[#em+1]='strike'end
if J.around(c,'w')>0 then em[#em+1]='flood'end
if fa(12)==1 and q.day>=3*336 and not(a1.war and q.day-a1.war<15*336)then em={'war'}end
if#em>1 and fa(4)==1 then em[#em+1]='crisis';em[#em+1]='boom'end
for B=1,4 do
local Q=em[fa(#em)]
local ms=Q==a1.last
for B,bb in ipairs(a1.ev)do if ki(bb,z)and(bb.k==Q or jT:get(Q).land and jT:get(bb.k).land)then ms=true end end
if not ms then a1.last=Q;c1.spawn(Q,z);return end
end
end
zOo[20]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[21]=function(m)m=tostring(m);for j=1,#nE//4 do if nE:sub(j*4-3,j*4)==m then return j end end end
zOo[22]=function(c)return G(gq('papers')[a.hash(a.st.seed,c.id,13)%6+1])end
zOo[23]=function(c)local v=a.st.day
local k=od(v)if y.has(c,'ads')then return k end
if y.has(c,'mail')then return v%28>=(y.pop(c)<150 and 4 or 1)and k or k-1 end
end
zOo[24]=function(k)for B,eX in ipairs(dE().iss)do if eX.n==k then return eX end end end
zOo[25]=function(i4,k,bV,F)local Y,dz={},xc[i4]local m=(k-1)//12
for j=1,wN[i4]do
local eA=DR[dz+j]if not eA or m>=eA//10000 and m<=eA%10000 then Y[#Y+1]=j end
end
local cn,vj=a.st.seed,#a.st.towns
for C=1,bV do
local j=Y[(a.hash(cn,i4*91,17)%#Y+k*3+C)%#Y+1]local i=a.hash(cn,k*11+i4*5+C,3)%vj+1
local e=a.hash(cn,k*13+i4*7+C,9)%vj+1
if e==i then e=e%vj+1 end
F[#F+1]={i4,'T',j,i,e,2+a.hash(cn,k*5+C,i4)%8}
end
end
zOo[26]=function(k,c)local q,a1,b=a.st,dE(),S()local i={}local e9=0
for B,bb in ipairs(a1.ev)do
if e9<2 then i[#i+1]={1,'E',bb.k,bb.town,bb.left,bb.nat};e9=e9+1 end
end
local fr=a1.plan
if fr and fr.day>q.day and e9<2 then i[#i+1]={1,'F',fr.k,fr.town};e9=e9+1 end
local CL=CK((k-1)//12)if CL and e9<3 then i[#i+1]={1,'Y',CL};e9=e9+1 end
bI(1,k,3-e9,i)local x=b.fame and b.fame[c.id]or 0
if x>=40 then i[#i+1]={3,'H',c.id,x}else
local o=y.scan(c)local r,B,C=y.labour(c)i[#i+1]={3,'M',c.id,W(58-(o.shut*2+o.ruins*3)*40//P(1,#c.plots)+(c.gov>0 and 6 or-10)+(C>=r and 6 or-6),15,88)}
end
bI(3,k,2,i)bI(4,k,2,i)if k%4==0 then i[#i+1]={4,'G',a.hash(q.seed,k,5)%4+1,0,0}else i[#i+1]={4,'K',(k*17+q.seed%1000)%ta.n+1}end
return i
end
zOo[27]=function(b,c)local k=t3(c)if not k then return d(-2143)end
if zD(k)then
if k<od(a.st.day)then return d(-2144)end
return d(-2145)
end
end
zOo[28]=function(u)local q=a.st
local function ie(z)local c=q.towns[z or 0];return c and y.name(c)or'?'end
local Q=u[2]if Q=='local'then
local n=u[3]return a.Legacy.article(n)elseif Q=='T'then
local eX=u[3]<=wN[u[1]]and DZ:get(xc[u[1]]+u[3])
if not eX then return'?',''end
local sH,B_=q.towns[u[4]],q.towns[u[5]]local gD,cb=sH and a.W.natOf(sH)or r5(),B_ and a.W.natOf(B_)local p7={a=ie(u[4]),b=ie(u[5]),m=sH and z6(sH)or'?',n=tostring(u[6]),l=G(oe(gD)),k=G(cb and cb~=gD and(a.st.nn or 1)>1 and oe(cb)or nv(u[4]+u[6],gD))}
local av=G(eX[2]):gsub('{n ([^|}]*)|([^}]*)}',function(Fz,pN)return u[6]..' '..(u[6]<5 and Fz or pN)end)return(G(eX[1]):gsub('{(%a)}',p7)),(av:gsub('{(%a)}',p7))elseif Q=='E'or Q=='F'then
local g=jT:get(u[3])if not g then return'?',''end
local aH=(u[4]or 0)>0 and u[4]or nil
local b8=aH and ie(aH)or G(oe(u[6]or r5()))if Q=='E'then return G(g.t)..' · '..b8,G(g.e)..a.F(d(-2147),u[5]),aH end
return d(-2148)..G(g.t)..' · '..b8,d(-2149)..G(g.e),aH
elseif Q=='Y'then
local m=eb:get(u[3])return d(-2150),m and G(m[2])or''elseif Q=='J'then
local g=ag.list[u[4]]local b2=u[10]and g and a.Work.postName(g.id,u[10],u[5],a.year())or a.T(ag.tier[u[5]].name)return ie(u[3])..' · '..a.money(u[6])..d(-825),
(u[9]and a.F(d(-2151),g and a.T(g.name)or'?',b2,u[7],a.span(u[9]))or a.F(d(-2152),g and a.T(g.name)or'?',b2,u[7],u[8])),u[3]
elseif Q=='D'then
return ie(u[3])..d(-2153),d(-2154)elseif Q=='U'then
return d(-2155),a.F(d(-2156),ie(u[3]),a.span(u[4])),u[3]
elseif Q=='M'then
local c=q.towns[u[3]]local l=u[4]return d(-2157)..(c and z6(c)or'?'),ie(u[3])..d(-2158)..W((l+5)//10,1,9)..d(-2159)..(l>=60 and d(-2160)or l>=45 and d(-2161)or d(-2162))
elseif Q=='H'then
return d(-2163),E.name()..d(-2164)..ie(u[3])..d(-2165)
elseif Q=='K'then
return d(-2166),G(ta:get(u[3])or ta:get(1))elseif Q=='G'then
local p=u[3]local l
if p==1 and u[4]>0 then l=a.F(d(-2167),ie(u[4]),u[5])
elseif p==2 and u[4]>0 then l=a.F(d(-2168),ie(u[4]),u[5])elseif p==3 and u[5]>0 then l=a.F(d(-2169),u[5])
else l=d(-2170)end
return d(-2166),l
end
return'?',''end
zOo[29]=function()local q,a1,b,c=a.st,dE(),S(),E.town()local k=t3(c)local eX=zD(c1.view or k or 0)if not eX then
c1.view=nil
local e={{'h',AE(c)},{'s',d(-2256)}}
if k then
if zZz.fQ5.n~=k or zZz.fQ5.t~=c.id or zZz.fQ5.st~=q or zZz.fQ5.ru~=a.ru then zZz.fQ5={n=k,t=c.id,st=q,ru=a.ru,s=(kN(re(k,c)[1]))}end
e[#e+1]=dq(pO(k))e[#e+1]={'t',d(-2257)..'«'..zZz.fQ5.s..'».'}e[#e+1]={'t',d(-2258)}
local i=V.by[y.has(c,'ads')and'issue'or'issue2']e[#e+1]={'b',cF(d(-2259)),function()V.run(i)if b.dead then a.forget();s.home('dead')else zZz.m_4=1;a.save()end
end,a.span(i.mins),V.can(i)}else
e[#e+1]={'t',d(-2260)}
end
if#a1.iss>0 then
e[#e+1]={'b',d(-2261),function()c1.view=a1.iss[#a1.iss].n;zZz.m_4=1 end}end
return e
end
local e={{'h',AE(q.towns[eX.c]or c)..' · '..pO(eX.n)},BV({d(-2262),d(-2263),d(-2264),d(-2265)},zZz.m_4,function(v)zZz.m_4=v end)}
local c6
for B,u in ipairs(eX.a)do
if u[1]==zZz.m_4 then
local b2,fx,cW=kN(u)c6=true
e[#e+1]=dq(b2)e[#e+1]={'t',fx}if cW and cW~=c.id and q.towns[cW]then e[#e+1]={'b',d(-2254)..': '..y.name(q.towns[cW]),function()s.go('trip',cW)end}end
e[#e+1]=gF()end
end
if zZz.m_4==4 then
local f4=oR:get(eX.ad)or oR:get(1)e[#e+1]=dq(d(-1803))e[#e+1]={'t',G(f4[1])}if eX.done then e[#e+1]={'s',d(-2266)}elseif eX.n~=k or eX.c~=c.id then e[#e+1]={'s',d(-2267)}
else
e[#e+1]={'b',cF(G(f4[2])),function()q.min=q.min+f4[3]b.energy=P(0,b.energy-E.tire(f4[4]))eX.done=true
local z0=not f4[7]or fa(100)<=60
local ar=z0 and f4[5]or{cash=(f4[5].cash or 0)<0 and f4[5].cash or nil}a.note(cT('ad',b.town,{f4[1],f4[6]and(z0 and f4[6]or f4[7])or CX},tF(ar,c)))
a.save()end,nil,b.energy<E.tire(f4[4])+5 and d(-1924)or(f4[5].cash or 0)<0 and b.cash<-f4[5].cash*R and d(-226)or q.min+f4[3]>a.DAY and d(-466)or nil}
end
elseif zZz.m_4==2 and not c6 then e[#e+1]={'t',d(-2268)}end
e[#e+1]={'gap',8}local Z=1
for j,h in ipairs(a1.iss)do if h==eX then Z=j end end
local t={'g'}local function as(A,aX)t[#t+1]={aX or pO(A),function()c1.view=A;s.page=1 end}end
if Z>1 then as(a1.iss[Z-1].n)end
if Z<#a1.iss then as(a1.iss[Z+1].n)elseif k and eX.n<k then as(k,d(-2269))end
if#t>1 then e[#e+1]=t end
return e
end
zOo[30]=function(k,aN)local gE=a.st.nn or 1
if gE<2 then return gq('far')[k%4+1]end
local g=k%(gE-1)+1
if g>=(aN or r5())then g=g+1 end
return oe(g)end
zOo[31]=function(c)if a.Civic and a.Civic.mayor then return a.Civic.mayor(c)end
local n=a.hash(a.st.seed,c.id,77)return aa.name({f=false,n=n%12+1,s=n//12%16+1})end
end
do
local a=Sim.coldEnv[4645]()
zOo[11]=function(bN,aH,...)if a.Press then a.Press.note('town',bN,aH,...)else a.news(bN,aH,...)end end
end
do
local G,a,aZ=Sim.coldEnv[4662]()
zOo[12]=function(b)if b.home and b.home.town==b.town then return a.Civic.wardInfo(aZ.town(),G.wardOf(b.home.plot))end
end
zOo[32]=function(Q)local b=a.st.hero
b.periods=b.periods or{}b.periods[Q]=(b.periods[Q]or 0)+1
end
end
do
local a=Sim.coldEnv[4677]()
zOo[13]=function(n)if not n then return end
for B,p in ipairs(a.st.hero.pp)do if n.uid and n.uid==p.uid or not n.uid and(p.f and true or false)==n.f and(p.n or 1)==n.n and(p.s or 1)==n.s then return p end end
end
end
do
local a,aa,d,eS,s=Sim.coldEnv[4683]()
zOo[14]=function(f,b,gS)if not f.age or f.age<18 or f.mate or f.kin or not f.work then return end
local q=a.st
local lp=a.Memory.id(f)local fd=a.hash(q.seed,lp,gS,731)local jh=f.aim or a.hash(q.seed,lp,77)%3+1
f.aim=jh
local qv=f.work>0
local gW=qv and(f.grade or 1)or 0
local aG=f.means or 45
f.means=a.clamp(aG+(qv and gW+1 or-4)+(jh==3 and 1 or 0)+fd%9-5-(f.children or 0),0,100)if aG<80 and f.means>=80 or aG>15 and f.means<=15 then
a.news(f.means>=80 and{'3sq','3sq'}or{'3sr','3sr'},0,aa.full(f))
end
if not f.wed and fd//10%100<(jh==2 and 5 or 2)then
f.wed=gS
a.news(f.ex and{'3ss','3ss'}or{'3st','3st'},0,aa.full(f))elseif f.wed and gS-f.wed>=10 and f.age<45 and(f.children or 0)<3 and fd//1000%100<(jh==2 and 4 or 2)then
f.children=(f.children or 0)+1;f.wed=gS
a.news({'3su','3su'},0,aa.full(f))end
if qv and gW<3 and fd//100000%100<(jh==1 and 8 or 3)then
gW=gW+1
if gW==3 and a.Career.member(b,2)==f and not b.job.chiefDay and a.Scene.push('newchief',{uid=lp})then
local v5=b.job.team
v5[1],v5[2]=lp,v5[1]b.job.chiefDay=q.day
else a.news({'3sv','3sv'},0,aa.full(f))end
end
f.grade=math.max(1,gW)if f.town==b.town and f.rel+eS.trait(1)+eS.trait(3)>=65 and f.means>=55 and b.stock<3 and fd%4==0 then
f.means=f.means-6;b.stock=b.stock+2
a.news({'3sw','3sw'},0,aa.full(f))end
end
zOo[15]=function()
return{{'h','Life17 '..a.ver},{'r',d(-15844),a.memKB()..' KiB'},{'r',d(-15845),a.Log.peak..' KiB'},{'s',a.Log.at..' · '..tostring(a.bankMode)},{'b',d(-789),s.link('log')},{'b',d(-15846),function()a.collect()end}}
end
end
do
local AY,Dc,E,a,aV,bp,d,s=Sim.coldEnv[4675]()
zOo[16]=function()local b=a.st.hero
local e={{'h',d(-13451)},{'t',d(-13454)}}
local ck,fK={},{}for j=1,a.Perks.LIST.n do
local u=a.Perks.LIST:get(j)if b.perks and b.perks[u[1]]then ck[#ck+1]=u else fK[#fK+1]=u end
end
if#ck==0 then e[#e+1]={'s',d(-13455)}end
for B,u in ipairs(ck)do e[#e+1]={'r',a.T(u[2]),u[7]and d(-13456)or''};e[#e+1]={'s',a.T(u[4])}end
e[#e+1]={'s',d(-13457)}for B,u in ipairs(fK)do if not u[7]then e[#e+1]={'t',a.T(u[2])..': '..a.T(u[3])..'.'}end end
return e
end
zOo[49]=function()local e={{'h',d(-12756)},{'t',d(-13460)}}for B,t in ipairs(a.Rep.G)do
e[#e+1]={'r',a.T(a.Rep.NAME[t]),a.Rep.word(a.Rep.get(t))}e[#e+1]={'s',a.T(a.Rep.GIVES[t])}end
return e
end
zOo[64]=function()local b=a.st.hero
local e={{'h',d(-13442)},{'s',d(-13443)}}a.Mind.rows(e,b)e[#e+1]={'g',{d(-13444),s.link('biography')},{d(-13445),s.link('schoolmates')}}
e[#e+1]={'b',d(-13237),s.link('leisure')}for j=1,6 do e[#e+1]={'bar',a.T(E.STATS[j][1]),AY(bp.q(j)),bp.q(j)+4}end
e[#e+1]={'s',d(-13446)}for j=7,13 do e[#e+1]={'bar',a.T(bp.SEC[j-6]),AY(bp.q(j)),bp.q(j)+4}end
e[#e+1]={'s',d(-13447)}local c6
for B,L in ipairs(Dc)do
local w=aV.trail(L[1])if math.abs(w)>=2 then
c6=true
local ab=w>0 and d(L[2],L[3])or d(L[4],L[5])e[#e+1]={'r',ab,math.abs(w)>=6 and d(-13448)or d(-13449)}
end
end
if not c6 then e[#e+1]={'t',d(-13450)}end
e[#e+1]={'b',d(-13451),s.link('perks')}e[#e+1]={'b',d(-13452),s.link('skills')}
e[#e+1]={'b',d(-13453),s.link('rep')}e[#e+1]={'b',d(-12753),s.link('deeds')}return e
end
end
do
local AF,AG,E,Eq,Ey,G,M,S,a,a9,b2,bm,cF,d,dE,eA,eW,eb,mW,mu,nt,s,xK,xT,xZ,y=Sim.coldEnv[4646]()
zOo[19]=function()local b,_=S(),a.st.day
local C=b.jail
if not C then return{{'h',d(-8018)}}end
local cH=not C.kind and _-C.day>28
local e={{'h',d(-8019)},{'s',bm(C)},{'t',d(-8020)..mu(C.ch)..'. '..(C.kind=='death'and d(-8021)or C.kind=='life'and d(-8022)or eA(C.total)..'.')}}
b2(e,d(-8023))e[#e+1]={'s',C.app and d(-8024)or cH and d(-8025)
or d(-8026)}if not C.app and not cH then
for gp=1,2 do
local k=eW(C.total,60,15,gp==2)
e[#e+1]={'b',(gp==2 and d(-8027)or d(-8028))..a9(xK(C,gp==2)),function()Eq(C,gp==2)end,a.money(k),b.cash<k and d(-7977)..a.money(k)..'.'or nil}end
end
b2(e,d(-8029))local eg=C.beg and 168-(_-C.beg)or 0
e[#e+1]={'s',d(-8030)}
e[#e+1]={'b',d(-8031)..a9(xT(C)),function()Ey(C)end,nil,eg>0 and d(-8032)..eg..'.'or nil}
b2(e,d(-8033))eg=xZ(C)-C.served
e[#e+1]={'s',C.kind=='death'and d(-7910)or eg>0 and d(-8034)..eA(eg)..'.'
or d(-8035)}if eg<=0 then e[#e+1]={'b',d(-8036)..a9(AG(C)),AF}end
return e
end
zOo[38]=function()local b=S()local C=b.jail
if not C then return{{'h',d(-8018)},{'b',d(-8040),function()s.home('place')end}}end
local lC,jM=nt:get('acts'),dE().terms
return{{'h',d(-8041)..y.name(E.town())},{'s',bm(C)..(jM>1 and d(-8042)..jM or'')},
{'bar',d(-457),b.health},{'bar',d(-8043),100-b.mood},{'bar',d(-8044),C.resp},{'bar',d(-8045),C.guard},{'img',28+#lC*46,function(B,h,m,r)s.bold(h,m+2,d(-8046),19)
for j,i in ipairs(lC)do
local br,by=m+28+(j-1)*46,C.act==j
s.round(h,br,r,42)if by then s.round(h+3,br+3,r-6,36,6);s.fill(h+10,br+9,8,8)end
s.bold(h+(by and 26 or 12),br+2,G(i[1])..(j==6 and C.dig>0 and' · '..C.dig..'%'or''),18)s.text(h+12,br+22,cF(G(i[2])),15)
s.hit(h,br,r,42,function()C.act=j end)end
end},{'g',{d(-8047),function()mW(28)end},{(C.kind or C.left>=eb)and d(-8048)or d(-8049),function()mW(M(eb,C.kind and eb or C.left))end},C.dig>=100 and{d(-8050),s.link('breakout')}or{d(-8051),AF},{d(-8052),s.link('plea')}}}
end
end
do
local D1,G,W,a,aH,aL,aZ,ag,ch,d,ga,s,sX,vR,vf,xm,y,zZz=Sim.coldEnv[4664]()
zOo[41]=function(g)return g.cap>0 or g.id=='farm'or g.id=='fishery'or g.id=='sawmill'end
zOo[42]=function()if not zZz.T0.home then return ag.list[ag.by[zZz.T0.kinds[zZz.T0.n]]]end
return ag.list[ag.by[zZz.T0.p==4 and'offices'or zZz.T0.p==1 and(zZz.T0.w==1 and'hut'or'house')or zZz.T0.fl<=3 and'rows'or'tenement']]
end
zOo[43]=function()return math.min(xm[zZz.T0.w],zZz.T0.p==1 and 2 or 5)end
zOo[44]=function(g)if not(zZz.T0.home and zZz.T0.fl)then return aZ.plan(g)end
local aL,n=aZ.plan(g),{}for x=1,zZz.T0.fl do
local p=''for o=1,zZz.T0.rm do
local h=zZz.T0.p==1 and(aL[x]and aL[x]:sub(o,o)or'')or zZz.T0.p==4 and'f'or zZz.T0.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
n[x]=p
end
return n
end
zOo[45]=function(c,g)return aZ.cost(c,g,vR(g),zZz.T0.w)end
zOo[46]=function(c)return not(zZz.T0.at and y.ownerOf(c.plots[zZz.T0.at])==2)end
zOo[47]=function(i)
local c=aH(i)if not c then return{{'h',d(-12772)}}end
if zZz.T0.a~=i then
zZz.T0={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local g=ch()zZz.T0.w=(zZz.T0.home or not sX(g))and 2 or 1
end
local e={{},{'s',y.name(c)..d(-12773)}}
if zZz.T0.home then
e[#e+1]={'t',d(-12774)}for k,ay in ipairs(D1)do e[#e+1]={'b',(zZz.T0.p==k and'[x]  'or'[  ]  ')..G(ay),function()zZz.T0.p=k;if k>1 and zZz.T0.rm<3 then zZz.T0.fl,zZz.T0.rm=2,4 end
end}end
elseif#zZz.T0.kinds>1 then
local aO={'g'}for k,z in ipairs(zZz.T0.kinds)do aO[#aO+1]={G(ag.list[ag.by[z]].name),function()zZz.T0.n=k end,zZz.T0.n==k}end
e[#e+1]=aO
end
local g=ch()if not g.open then
e[#e+1]={'t',d(-10082)}local aO,db={'g'},a.year()for r=1,aZ.walls().n do
local h=aZ.walls():get(r)if db>=h[4]and(r~=1 or sX(g))then aO[#aO+1]={G(h[1])..(zZz.T0.home and a.F(d(-12775),xm[r])or''),function()zZz.T0.w=r end,zZz.T0.w==r}end
end
e[#e+1]=aO
if not sX(g)then e[#e+1]={'s',d(-12776)}end
end
if zZz.T0.w==1 and not sX(g)then zZz.T0.w=2 end
g=ch()local nh=aZ.walls():get(zZz.T0.w)if zZz.T0.home then
local an=ga()zZz.T0.fl,zZz.T0.rm=W(zZz.T0.fl,1,an),W(zZz.T0.rm,1,5)
g=ch()if an>1 then e[#e+1]={'slide',d(-12777),zZz.T0.fl,an,function(w)zZz.T0.fl=w end}else e[#e+1]={'r',d(-12777),'1'}end
e[#e+1]={'slide',d(-12778),zZz.T0.rm,5,function(w)zZz.T0.rm=w end}e[#e+1]={'s',d(-12779)}
else
local k=0
for B,n in ipairs(vR(g))do k=k+#n end
e[#e+1]={'s',a.F(d(-12780),k)}end
e[1]={'h',a.F(d(-12781),G(g.name))..(g.open and''or', '..a.lower(G(nh[1])))}
local N=aL(c,g)e[#e+1]={'r',d(-7427),a.money(N)}if zZz.T0.who=='hero'and vf(c)then e[#e+1]={'r',d(-12782),a.money(y.land(c))}end
if not g.open then e[#e+1]={'s',a.F(d(-12783),a.lower(G(nh[1])),nh[2])}end
e[#e+1]={'b',d(-12784),function()s.go('tender',i)end}return e
end
end
do
local d=Sim.coldEnv[4618]()
zOo[48]=function(k)return k>=60 and d(-448)or k>=25 and d(-449)or k>=8 and d(-450)
or k>-8 and d(-451)or k>-25 and d(-452)or k>-60 and d(-453)or d(-454)end
end
do
local G,P,W,a,aK,b9,d,f7,hD,k9,lb,y,zZz=Sim.coldEnv[4659]()
zOo[50]=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return f7()end
local c,j=q.towns[i.t],i.i
local g,f=y.at(c,j)if not g or y.condOf(f)==0 or b9.razing(c,j)then return f7()end
local bk,aA=y.condOf(f),k9(c,g,f)local K=c.id*1000+j
if zZz.bI0.key~=K then zZz.bI0={key=K,v=10,f=3}end
zZz.bI0.v=W(zZz.bI0.v,math.min(bk+1,10),10)local e={{'h',a.F(d(-12658),G(g.name))}}e[#e+1]={'bar',d(-984),bk*10,bk}
if bk<9 then e[#e+1]={'slide',d(-12659),zZz.bI0.v-bk,10-bk,function(w)zZz.bI0.v=bk+w end,zZz.bI0.v..'/10',tostring(bk+1),'10'}end
e[#e+1]={'s',d(-12660)}
local n=c.rp and c.rp[j]if n then e[#e+1]={'note',a.F(d(-12661),n[1],b9.crewName(hD(c)[n[3]]or hD(c)[2]))}end
if not aA then e[#e+1]={'t',d(-12662)};return e end
local hq=zZz.bI0.v-bk
local o=hD(c)[zZz.bI0.f]local x=aK:get(o.k)local N=b9.price(o,y.fix(c,j),aA=='hero')//x[4]*x[4]*hq
e[#e+1]={'r',d(-953),a.money(N)..(aA=='hero'and d(-12663)or d(-12664))}
e[#e+1]={'r',d(-12665),a.F(d(-12666),hq*x[4])}local dz=hq<=0 and d(-12667)or lb(c,aA)<N and(aA=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',a.F(d(-12669),zZz.bI0.v),function()c.rp=c.rp or{}c.rp[j]={zZz.bI0.v,0,zZz.bI0.f,aA=='hero'and 1 or nil,aA=='hero'and o.cut or nil}a.note(a.F(d(-12670),a.People.name(o),zZz.bI0.v,hq*x[4]))
end,nil,dz}if n then e[#e+1]={'b',d(-12671),function()c.rp[j]=nil;if not next(c.rp)then c.rp=nil end end}end
e[#e+1]={'h',d(-12672)}b9.crewRows(e,c,y.fix(c,j)*P(1,hq),zZz.bI0.f,function(k)zZz.bI0.f=k end,aA)
return e
end
end
do
local dH=Sim.coldEnv[4622]()
zOo[51]=function(t,h,m,jG,f,dt)if not f.look then f.look=dH.random(f.f and 2 or 1,(f.n or 1)*977+(f.s or 1)*131+(f.f and 7 or 0))end
dH.draw(t,h,m,jG,f.look,f.age or 30,dt)end
end
do
local AV,Bf,E,G,HU,M,P,R,S,a,a9,ak,d,dc,di,nP,p,qO,s,y,y4,yY,zn=Sim.coldEnv[4648]()
zOo[52]=function(aF,po)if a.st.min+aF>a.DAY then return d(-466)end
if po and S().energy<po+5 then return d(-8388)end
end
zOo[53]=function(aL)return aL>=66 and d(-8389)or aL>=52 and d(-8390)or aL>=40 and d(-4585)or d(-5677)
end
zOo[54]=function(c,g)for c0 in qO[g][1]:gmatch('%S+')do if y.has(c,c0)then return c0 end end
end
zOo[55]=function(c,g,k)return P(3*R,y.wage(c,420)//5*(80+k*45)//100*qO[g][3]//100*(100+p(5)*4)//100)
end
zOo[56]=function(g,k)local n=qO[g]return 58+p(1)*n[4]+p(2)*n[5]//2+p(3)*n[6]+dc().dr//5-k*7-(g==3 and 3 or 0)end
zOo[57]=function(c,g)local b,A=S(),dc()if not zn(c,g)then return d(-8460)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-8461)..v..'.'end
if di.able(S(),'fight')then return d(-8462)end
if b.ill then return d(-8463)end
if b.health<45 then return d(-8464)end
if b.energy<35 then return d(-8465)end
return nP(120)end
zOo[58]=function()local b,A,c=S(),dc(),E.town()local e={{'h',d(-8480)},{'s',d(-8481)..A.rw..d(-8482)..A.rl..(A.rwon>0 and d(-8483)..a.money(A.rwon)or'')..d(-8447)..A.dr}}
for g=1,3 do
local k=M(9,A.rr[g]+1)local eu,dJ,aB=ak:get('kind')[g],ak:get('foe')[k],AV(c,g,k)local aA=y4[k*4+g]if not aA then aA={n=k,s=g+3,age=22+k*2};y4[k*4+g]=aA end
e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.72,aA)s.bold(h+88,m+2,G(eu[1])..(A.rch[g]and d(-8484)or d(-8485)..k..d(-8486)),20)
for j,aE in ipairs(s.wrap(G(eu[2]),16,356))do if j<3 then s.text(h+88,m+8+j*20,aE,16)end end
s.text(h+88,m+70,s.pick(370,16,G(dJ[1])..d(-8487).. 2+k..d(-8488)..a.money(aB),G(dJ[1])..', '.. 2+k..' · '..a.money(aB)),16)
end}local am=HU(c,g)if am then e[#e+1]={'s',am}else
e[#e+1]={'s',a.cap(G(dJ[2]))..'. '..d(-8489)..a9(Bf(g,k))..'.'}local aO={'g',{d(-8490),function()yY(c,g,0)end}}local oB=M(b.cash,aB*2)
if oB>=2*R then aO[3]={d(-8491)..a.money(oB),function()yY(c,g,oB)end}end
e[#e+1]=aO
end
end
e[#e+1]={'s',d(-8492)}
return e
end
end
do
local d=Sim.coldEnv[4650]()
zOo[59]=function()return{{'h',d(-8543)},{'t',d(-8892)},{'t',d(-8893)},
{'t',d(-8894)},{'t',d(-8895)}}
end
end
do
local G,I7,ag,cW,d,gv,hR,rF,rT,s,zX,zZz=Sim.coldEnv[4653]()
zOo[60]=function()local O=zZz.ot0==1 and ag().worlds or rF()local e={{'h',d(-10052)},s.tabs({d(-10053),d(-10054)},zZz.ot0,function(g)rT(g)()end)}
if not O[1]then
e[3]={'t',zZz.ot0==1 and d(-10055)or d(-10056)}end
for j=#O,1,-1 do
local u=O[j]local l=zZz.ot0==1 and d(-10057)..u.nn..' · #'..u.seed or zX(u)
e[#e+1]=zZz.ot0==1 and hR(G(u.n)..'  ·  '..u.y0,l,gv(G(u.n)..'?',l,d(-10058),I7,u))or hR(G(u.n)..' ('..u.b..' — '..u.d..')',l,cW('bio',j))end
return e
end
end
do
local E,W,a,aV,bp=Sim.coldEnv[4616]()
zOo[61]=function(j)if j<=6 then return E.q(j)end
local b,p,cG=a.st.hero,E.q,aV.trail
local a5=E.age()local vw=a.Perks and a.Perks.has or function()return false end
local w
if j==7 then w=(p(4)+p(2))//2+cG('brave')//3+cG('diligent')//4
elseif j==8 then w=(p(2)+p(5))//2+(a5>=35 and 1 or 0)+(aV.is('veteran')and 1 or 0)+(vw('iron')and 2 or 0)-((b.mood or 50)<25 and 1 or 0)elseif j==9 then w=(p(4)+p(6))//2+((b.edu or 0)>=2 and 1 or 0)+bp.sk('probe')//30
elseif j==10 then w=cG('diligent')//3+(aV.is('veteran')and 1 or 0)+((b.shifts or 0)>=600 and 1 or 0)-(cG('reckless')>2 and 1 or 0)elseif j==11 then
local gh=b.fame and b.fame[b.town]or 0
w=(b.job and b.job.tier>=3 and 1 or 0)+(aV.is('mayor')and 2 or 0)+gh//40+(a5>=40 and 1 or 0)+p(5)//2+bp.sk('lead')//40
elseif j==12 then w=W((a5-20)//10,0,4)+bp.n('crisis')//3
else w=p(2)//2+bp.n('crisis')//2+(vw('second')and 1 or 0)+(vw('iron')and 1 or 0)end
return W(w,-3,5)end
end
do
local a=Sim.coldEnv[4617]()
zOo[62]=function(z)local f=a.st and a.st.hero and a.st.hero.perks;return f and f[z]~=nil end
end
do
local W,a,by,c4,d,e3,gy,k_,tS,y=Sim.coldEnv[4649]()
zOo[65]=function()local q,b=a.st,a.st.hero
local X=q.civ and q.civ.of
local c=X and q.towns[X.c]local e={{'h',d(-8645)}}
if not c or b.town~=c.id then e[2]={'t',d(-8646)};return e end
e[#e+1]={'t',d(-8647)}e[#e+1]={'s',a.F(d(-8648),X.appr,a.money(c.gov))}
for B,u in ipairs(e3)do
if gy(u)then
local z,r=u[1],c4:get(u[1])local _=by(c,z)e[#e+1]={'h',a.T(r[1])}e[#e+1]={'s',a.T(r[2])}e[#e+1]={'s',d(-8649)..a.T(r[3])}e[#e+1]={'s',d(-8650)..a.T(r[4])}local ap=y.pop(c)*u[10]//100
if ap~=0 then e[#e+1]={'r',ap>0 and d(-8651)or d(-8652),a.money(ap<0 and-ap or ap)..d(-1733)}end
local eg=_ and q.day-_<28 and d(-8653)
or X.rday==q.day and d(-8654)or nil
e[#e+1]={'b',_ and d(-8655)or d(-8656),function()X.rday=q.day
if _ then
k_(c,z)X.appr=W(X.appr+(u[9]>0 and-u[9]or-u[9]//2),0,100)
a.note(a.F(d(-8657),X.appr))else
tS(c,z)X.appr=W(X.appr+u[9],0,100)a.note(a.F(d(-8658),X.appr))
end
end,_ and d(-8659)or nil,eg}end
end
return e
end
end
do
local Bi,G,H2,I,P,R,a,ah,at,bP,d,d5,jF,kH,kR,s,tx,vS,wJ,y=Sim.coldEnv[4642]()
zOo[66]=function()local b=a.st.hero
local T=b.job
if not T or T.tier<2 then return end
local n=jF(a.st.towns[T.town],T.plot)local h=n and n[5]if not h then return end
if kH[h]then return T.tier==2 and not(n.was and a.year()<1912)and h or nil end
return'call',h
end
zOo[67]=function()local q,b,r=a.st,a.st.hero,bP()
local o=r.run
if o and b.town~=o.to then r.run=nil;o=nil end
if o then
local b6,b0=o.km,o.m
return{{'h',y.name(q.towns[o.h])..' — '..y.name(q.towns[o.to])},{'t',ah(d(-5738),y.name(q.towns[o.to]))},
{'b',d(-5739),function()Bi(o.h,b6,b0,true)end,a.span(b6*kH[b0]+20),vS(b6*kH[b0]+20,true)},{'b',d(-5740),function()s.home('place')end}}end
local b0,bU=I.mode()local e={{'h',b0=='call'and d(-5741)or d(-5742)}}
local T=b.job
if not b0 or T.town~=b.town then e[2]={'t',d(-463)};return e end
local c=q.towns[T.town]if b0=='call'then
if q.day<r.rest then e[2]={'t',ah(d(-5743),r.rest-q.day)}
else
e[2]={'t',a.cap(tx(bU))..'.'}e[3]={'b',d(-5744),kR,a.span(240)}end
e[#e+1]={'s',d(-5745)}
return e
end
e[2]={'s',d(-5746)..r.rn}local O=H2(c,b0)local B,aB=d5()for B,n in ipairs(O)do
local as=n[1]==c.id and n[2]or n[1]local aF=n[3]*kH[b0]+20
e[#e+1]={'s',n[3]..d(-5747)..a.span(aF)..' · '..(b0=='lorry'and d(-5748)..G(wJ:get(a.hash(q.day,as,5)%wJ.n+1))
or b0=='train'and d(-5749)or d(-5750))}e[#e+1]={'b',y.name(q.towns[as]),function()Bi(as,n[3],b0)end,at(P(3*R,aB*(10+aF*16//600)//100)),vS(aF)}
end
e[#e+1]=#O==0 and{'t',d(-5751)}or{'s',d(-5752)}
return e
end
end
do
local a,aj,bQ,d,nf,s=Sim.coldEnv[4631]()
zOo[68]=function(w,i)if type(w)=='function'then return w(i)end return a.T(w)end
zOo[69]=function()local p=a.st.scenes
local u=p and p[1]local v=u and aj.defs[u.id]if not v then return{{'h',d(-1069)},{'b',d(-1070),function()s.back()end}}end
local i=u.a
local e={{'h',nf(v.t,i)}}local aA=v.who and v.who(i)if aA and a.Face then e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,aA);s.bold(h+96,m+30,a.People.name(aA),20)end}end
if u.out then
if u.ol==(a.ru and 1 or 0)then e[#e+1]={'t',u.out}end
e[#e+1]={'gap',10}local bm=aj.left and aj.left()or 0
if bm>0 then e[#e+1]={'b',d(-1071),function()aj.halt();bQ()end,d(-1072)..bm}end
e[#e+1]={'b',d(-1070),bQ}return e
end
e[#e+1]={'t',nf(v.x,i)}e[#e+1]={'gap',10}for B,D in ipairs(v.o or{{{'0Gk','0Gk'}}})do
local am=D.can and D.can(i)local aX=nf(D[1],i)e[#e+1]={'b',aX,function()if u.out or p[1]~=u or(D.can and D.can(i))then return end
local F=D[2]and D[2](i)if a.st.hero.dead then a.forget();s.home('dead');return end
if F==false then return end
if a.Self then a.Self.deed(D.mark)end
if type(F)=='string'and F~=''then u.out,u.ol=F,a.ru and 1 or 0 else bQ()end
end,nil,am}end
return e
end
end
do
local S=Sim.coldEnv[4637]()
zOo[70]=function(i)if not(i.n or i.name)then return end
for B,f in ipairs(S().pp)do
if i.name then if f.name and f.name[2]==i.name[2]then return f end
elseif not f.name and f.n==i.n and f.s==i.s and f.f==i.f then return f end
end
end
end
do
local Bh,Cn,E,EN,G,K,R,S,a,aC,aJ,ah,aj,bf,d,du,jW,vT,xa,y,zm,zZz=Sim.coldEnv[4641]()
zOo[71]=function(f,i)local l=G(f):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end)
return(l:gsub('{(%a)}',function(g)return g=='g'and a.money(zZz.pv0)or g=='m'and i and i.v and a.money(i.v)or nil end))end
zOo[72]=function(D,i)local x=D[2]if D.need and not y.has(E.town(),D.need)then return d(-461)end
local o=x.bet and i.v or x.cash and x.cash<0 and not D.soft and a.px(-x.cash*R)if o and S().cash<o then return ah(d(-256),a.money(o))end
end
zOo[73]=function(v,g)local f=jW:get(v.id)if g=='t'then return f.t
elseif g=='x'then return function(i)return aJ(a.vary(v.id,f.x,i),i)end
elseif g=='o'then
local F={}for j,D in ipairs(f.o or jW:get('te_o').o)do
F[j]={function(i)return aJ(D[1],i)end,function(i)return du(D,i)end,can=function(i)return EN(D,i)end}end
return F
end
end
zOo[74]=function(z)if z:find('^hd_')or z:find('^wev_')or z:find('^care_')or z=='tk_req'then return 3 end
if z:find('^[dq]_')or z:find('^r%d')or z:find('^house_')or z=='v_quarrel'or z=='v_peace'then return 2 end
end
zOo[75]=function(u)return Bh(u.id)and not(u.id:find('^care_')and u.i==4)end
zOo[76]=function()local e=vT()local u=a.st.scenes and a.st.scenes[1]if not u or not aj.defs[u.id]then return e end
local aZ,g,k=zm(),K(u.id,u.a),0
if u.out then
if u.i and Cn(u)and not aZ.off and not aZ.on[g]then
table.insert(e,#e,{'b',d(-4703),function()
aZ.no[g],aZ.seen[g],aZ.on[g]=nil,nil,{i=u.i,id=u.id,a=u.a}u.out=u.out..'\n'..G(xa)end})end
return e
end
for C=1,#e do
local tP=e[C]local a0=tP[1]=='b'and tP[3]if a0 then
k=k+1
local j=k
tP[3]=function()local b=S()local mt,ab=b.cash,bf(b)u.i=j
a0()if b.dead or a.st.scenes[1]==u and not u.out then u.i=nil;return end
local yz,yB=b.cash-mt,bf(b)-ab
if yB>=3 and yz<=0 then aC.lived('good')elseif yB<=-3 and yz>=0 then aC.lived('bad')end
if not Cn(u)or aZ.off or aZ.no[g]or aZ.on[g]then return end
local l=aZ.seen[g]if l and l[1]==j then l[2]=l[2]+1 else l={j,1};aZ.seen[g]=l end
if l[2]>=Bh(u.id)then
aZ.on[g],aZ.seen[g]={i=j,id=u.id,a=u.a},nil
if u.out then u.out=u.out..'\n'..G(xa)end
end
end
end
end
return e
end
end
do
local Ec,S,a,ai,aj,dw,lD,mb,vT=Sim.coldEnv[4655]()
zOo[77]=function()local e=vT()local p=a.st.scenes
local u=p and p[1]if not u or u.out or not aj.defs[u.id]then return e end
local z,i=u.id,u.a
local K=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local Z=mb:find(' '..tostring(K)..'=',1,true)local r=Z and mb:match('=(%S+)',Z)local k=0
for C=1,r and#e or 0 do
local a0=e[C][1]=='b'and e[C][3]if a0 then
k=k+1
local j=k
e[C][3]=function()a0()if S().dead or not(u.out or a.st.scenes[1]~=u)then return end
local o,H=0,dw()
for l in r:gmatch('[^/]+')do
o=o+1
local m=l~='-'and tonumber(Ec:match(' '..l..'(%d+)'))local g='ec_'..l
if o==j and m and not H.sown[g]and#H.due<24 then
local ev,fb,pM=m//1000,m//10%100,m%10
local f=pM==0 and type(i.n)=='number'and type(i.s)=='number'and i or lD(pM>0)
for h=#H.due,1,-1 do if H.due[h].k==g then table.remove(H.due,h)end end
H.due[#H.due+1]={k=g,d=a.st.day+(ev+ai(fb-ev+1)-1)*336+ai(280),y=a.year(),n=f.n,s=f.s,f=f.f and true or false,j=pM==2 or nil}end
end
end
end
end
return e
end
end
Sim.ov=zOo error('',0)
