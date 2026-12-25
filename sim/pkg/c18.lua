local zOo={}
do
local E,G,Hx,I,M,P,R,S,W,a,aC,ab,ah,au,bD,bg,bt,cF,d,d7,dD,dX,fF,gE,j6,jX,jx,kM,oX,qX,s,wv,y,yL,yO,yc,yd=Sim.coldEnv[4643]()
zOo[1]=function()local c=E.town()if a.year()>=1998 then return 3 end
if y.has(c,'bank')then return y.pop(c)>=1500 and 10 or 25 end
if a.year()>=1905 and y.has(c,'mail')then return 25 end
end
zOo[2]=function(j)local A,b,x=dD(),S(),fF()local p=A.a and A.a[j or 0]if not p then return{{'h',d(-6013)}}end
local D=A.own[j]local e={{'h',jx(p)},{'s',oX(p)},{'img',150,function(u,h,m,r)
s.bold(h,m,au(p.p),26);s.text(h+200,m+8,d(-6038)..yc(p),18)s.round(h-2,m+40,r+4,104);yd(u,p,h+4,m+48,r-8,88)end},{'t',D and ah(d(-6039),D.n,au(wv(p,D.n)),au(D.b))or d(-6040)},
{'s',x and d(-6041)..dX(x)or d(-6042)}}if p.k==2 and not p.dead then
e[#e+1]={'t',bt(p)}e[#e+1]={'b',d(-6043),function()
if not gE(120)then return end
p.s,p.r=a.st.day,p.x and 0 or p.v*100//p.p
E.fx({energy=-8})end,nil,b.town~=p.c and d(-6044)..y.name(a.st.towns[p.c])..'.'or nil}if p.x and p.r==0 and p.s and a.st.day-p.s<=120 then
e[#e+1]={'b',d(-6045),function()
j6(A,j,p)local c=E.town()aC(c.biz>=60*R and{c.id,'biz'}or'world','hero',60*R,'story')bg(c.id,10)a.note(cF(d(-6046)))
a.news({'1UV','1UV'},0,qX(p))end}end
end
if x and not p.dead then
e[#e+1]={'b',d(-4361),function()s.sum(d(-6048),d(-6049),b.cash,d(-6050),function(w)I.buy(j,w)end)
end,nil,b.cash<=0 and d(-795)or nil}end
if D then e[#e+1]={'g',{d(-6051),function()I.sell(j,true)end},{d(-6052),function()I.sell(j)end}}end
return e
end
zOo[33]=function(z,k)if k and k~=0 then return a.Self.fame(z,k)end local b=S();return b.fame and b.fame[z]or 0 end
zOo[34]=function(z)local k=bg(z)return k>=50 and d(-5851)or k>=15 and d(-5852)or k>-15 and d(-5853)or k>-50 and d(-5854)or d(-5855)
end
zOo[35]=function(e,p,rK,lT,zA)e[#e+1]={'img',104,function(u,h,m)a.Face.who(u,h,m,0.85,p)s.bold(h+104,m+6,ah(d(-5856),p.age),19);s.text(h+104,m+34,s.pick(354,17,rK,(rK:gsub('^[^:]*: ',''))),17)if lT then s.text(h+104,m+58,lT,16)end
if zA then s.text(h+104,m+80,zA,16)end
end}end
zOo[36]=function(c)if not y.has(c,'ads')then return end
local C=dD().j[c.id]or{r=0}local p=bD(c.id*1000,3000)p.j,p.honest=C,p.tm==2 or p.tm==3
return p
end
zOo[37]=function()local c,b=E.town(),S()
local p=Hx(c)if not p then return{{'h',d(-6147)},{'t',d(-6148)}}end
local C,Z=p.j,a.st.day
local e={{'h',ab.name(p)}}yL(e,p,d(-6149),p.honest and d(-6150)or d(-6151),yO(c.id))
e[#e+1]={'t',C.r>=25 and d(-6152)or C.r<=-25 and d(-6153)
or d(-6154)}e[#e+1]={'s',(C.hush or 0)>Z and d(-6155)or(C.paid or 0)>Z and d(-6156)or C.r>=25 and d(-6157)
or C.r<=-25 and d(-6158)or d(-6159)}if C.last and Z-C.last[1]<7 then e[#e+1]={'s',d(-6160)..ah(G(jX:get(C.last[3]and'pro'or'con')[C.last[2]]),E.name())}end
local an=(25+(y.pop(c)>=3000 and 60 or 40))*R
local function aI(aX,aG,a_,fr,dy)e[#e+1]={'b',aX,function()if C.day==Z then return a.note(d(-6161))end
if not gE(aG)then return end
C.day=Z
dD().j[c.id]=C
a.note(a_())end,fr,dy}end
aI(d(-6162),60,function()C.r=M(100,C.r+5+a.rnd(5));return d(-6163)end)
aI(d(-6164),90,function()C.int=Z;return d(-6165)..kM(c,C,C.r>-25)end,nil,Z-(C.int or-99)<28 and d(-6166)or nil)aI(d(-6167),60,function()
if p.honest then C.r=P(-100,C.r-35);return d(-6168)..kM(c,C,false)end
aC('hero',{c.id,'folk'},an,'bribe')C.paid,C.r=Z+120,P(C.r,20)return d(-6169)
end,au(an),b.cash<an and d(-226)or nil)aI(d(-6170),60,function()if d7(W(20+(p.tm==4 and 30 or 0)+E.q(1)*6,5,85))then C.hush,C.r=Z+180,M(C.r,-20);return d(-6171)end
C.r=P(-100,C.r-40)return d(-6172)..kM(c,C,false)end)return e
end
end
do
local I,a,ah,d,s,v0=Sim.coldEnv[4669]()
zOo[3]=function(j)
local g=a.st.fam and a.st.fam.kids[j]local e={{'h',d(-3971)}}if not g or g.away or ah.age(g)>=18 then return e end
e[#e+1]={'r',ah.kidName(g),I.style(g)}e[#e+1]={'s',d(-13089)}
if g.review then e[#e+1]={'r',d(-13090),tostring(math.max(0,(g.review-a.st.day+6)//7))}end
for k,t in ipairs(v0)do
e[#e+1]={'b',a.T(t[1]),function()if g.style~=k then g.style,g.review=k,a.st.day+336 end
a.save();s.back()end,a.T(t[5])}
end
e[#e+1]={'b',d(-13091),function()g.style,g.review=nil,nil;a.save();s.back()end}return e
end
end
do
local O,V,a,an,d,s=Sim.coldEnv[4673]()
zOo[4]=function(b,c,j,k)local t=O[k]if not t then return d(-13226)end
if k==11 and(b.town==(b.startTown or b.born)or b.visited and b.visited[b.town])then
return d(-13227)end
if k==1 and a.W.around(c,'w')==0 then return d(-13228)end
if k==2 and a.W.around(c,'f')==0 then return d(-13229)end
if k==7 and a.year()<1888 then return d(-13230)end
if k==9 and not(b.home and b.home.town==c.id)then return d(-13231)end
if b.cash<an(t)then return d(-13232)end
end
zOo[5]=function(k)k=O[k]and k or 1
local b,t=a.st.hero,O[k]local e={{'h',a.T(t[1])},{'r',d(-13239),a.money(an(t))},{'r',d(-301),'-'..t[4]},{'r',a.T(V.SK[V.SKBY[t[2]]][2]),tostring(V.sk(t[2]))},{'t',d(-13240)},
s.action('hobby',nil,k),{'b',b.favorite==k and d(-13241)or d(-13242),function()b.favorite=k;a.save()end},{'b',d(-13243),s.link('schedule')}}return e
end
zOo[63]=function(e,b)e[#e+1]={'bar',d(-301),b.stress or 0,b.stress or 0}e[#e+1]={'bar',d(-302),b.burnout or 0,b.burnout or 0}
end
end
do
local E,X,a,ab,bc,d,g8,gM,iF,jJ,jx,s,y=Sim.coldEnv[4636]()
zOo[6]=function(i2)if i2>=80 then return d(-2750)elseif i2>=55 then return d(-2751)elseif i2>=30 then return d(-2752)elseif i2>=12 then return d(-2753)end
return d(-2754)end
zOo[7]=function()local b,c=a.st.hero,E.town()local e={{'h',d(-999)}}if#b.pp==0 then e[#e+1]={'t',d(-2786)}end
for B,f in ipairs(b.pp)do
e[#e+1]={'b',ab.name(f),function()s.go('person',f)end,(f.town~=c.id and y.name(a.st.towns[f.town])..' · 'or'')..g8.tier(f.rel)..' · '..f.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for B,D in ipairs(A.owed)do e[#e+1]={'r',d(-2787),jx(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2788)}return e
end
zOo[17]=function(f)if type(f)=='table'and f.rel then for B,p in ipairs(a.st.hero.pp)do if p==f then return end end end
return{{'h',d(-999)},{'t',d(-2784)},{'b',d(-772),function()s.back()end}}end
zOo[18]=function(f)local e=gM(f)if e then return e end
e={iF(f)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',ab.about(f)}
a.Pulse.about(e,f)e[#e+1]={'b',d(-2789),function()g8.open(f);s.go('talk',f)end,nil,bc(f)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=X.by[z]local am,Q=X.can(i,nil,f)if not am or Q~='other'then
e[#e+1]={'b',a.T(i.name),function()
local U=X.run(i,nil,f)if a.st.hero.dead then a.forget();s.home('dead')elseif U and z=='stay'then a.save();s.home('hero')end
end,jJ(i),am}end
end
for B,a_ in ipairs(s.personMore)do a_(e,f)end
return e
end
end
do
local dm,jf,ne,qJ,q_,tX,y=Sim.coldEnv[4634]()
zOo[8]=function(c,j)return y.at(c,j)and ne(c,j)//25 or 0 end
zOo[39]=function(c,g,bO,r)return q_(dm(bO,g,r and qJ:get(r)[2])+(g.cap>0 and tX(((jf:get(g.id)or jf:get('hut'))[1]).up)or 0),c)end
zOo[40]=function(g)return(jf:get(g.id)or jf:get('hut'))[1]end
end
do
local As,BI,CI,Cm,Cw,DA,DI,E,G,J,P,R,S,W,X,a,ab,ag,bI,cF,cS,cT,d,dE,dp,e8,ec,gD,gn,jQ,kM,kg,n9,nA,nr,oO,oa,pH,q8,r_,s,s4,t1,tA,w9,wK,y,zW,zu,zx,zZz=Sim.coldEnv[4635]()
zOo[9]=function(z)local C=S().job;return C and C.town==z and C or nil end
zOo[10]=function()local q,a0,b=a.st,dE(),S()local z=b.town
if e8(100)<=30 then z=e8(#q.towns)end
local c=q.towns[z]local eo={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local Q=Cm[a.hash(q.seed,q.day,112)%#Cm+1]if cT.wave(Q)and(not a0.waves or(a0.waves[Q]or 0)<=q.day)then eo[#eo+1]=Q;eo[#eo+1]=Q end
end
if zx(z)and y.pop(c)>=150 then eo[#eo+1]='strike'end
if J.around(c,'w')>0 then eo[#eo+1]='flood'end
if e8(12)==1 and q.day>=3*336 and not(a0.war and q.day-a0.war<15*336)then eo={'war'}end
if#eo>1 and e8(4)==1 then eo[#eo+1]='crisis';eo[#eo+1]='boom'end
for B=1,4 do
local Q=eo[e8(#eo)]
local mq=Q==a0.last
for B,ba in ipairs(a0.ev)do if kg(ba,z)and(ba.k==Q or jQ:get(Q).land and jQ:get(ba.k).land)then mq=true end end
if not mq then a0.last=Q;cT.spawn(Q,z);return end
end
end
zOo[20]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[21]=function(m)m=tostring(m);for j=1,#nA//4 do if nA:sub(j*4-3,j*4)==m then return j end end end
zOo[22]=function(c)return G(gn('papers')[a.hash(a.st.seed,c.id,13)%6+1])end
zOo[23]=function(c)local v=a.st.day
local k=n9(v)if y.has(c,'ads')then return k end
if y.has(c,'mail')then return v%28>=(y.pop(c)<150 and 4 or 1)and k or k-1 end
end
zOo[24]=function(k)for B,eX in ipairs(dE().iss)do if eX.n==k then return eX end end end
zOo[25]=function(i5,k,b6,F)local U,dy={},w9[i5]local m=(k-1)//12
for j=1,wK[i5]do
local eC=DA[dy+j]if not eC or m>=eC//10000 and m<=eC%10000 then U[#U+1]=j end
end
local cm,vi=a.st.seed,#a.st.towns
for C=1,b6 do
local j=U[(a.hash(cm,i5*91,17)%#U+k*3+C)%#U+1]local i=a.hash(cm,k*11+i5*5+C,3)%vi+1
local e=a.hash(cm,k*13+i5*7+C,9)%vi+1
if e==i then e=e%vi+1 end
F[#F+1]={i5,'T',j,i,e,2+a.hash(cm,k*5+C,i5)%8}
end
end
zOo[26]=function(k,c)local q,a0,b=a.st,dE(),S()local i={}local e7=0
for B,ba in ipairs(a0.ev)do
if e7<2 then i[#i+1]={1,'E',ba.k,ba.town,ba.left,ba.nat};e7=e7+1 end
end
local fp=a0.plan
if fp and fp.day>q.day and e7<2 then i[#i+1]={1,'F',fp.k,fp.town};e7=e7+1 end
local Cx=Cw((k-1)//12)if Cx and e7<3 then i[#i+1]={1,'Y',Cx};e7=e7+1 end
bI(1,k,3-e7,i)local x=b.fame and b.fame[c.id]or 0
if x>=40 then i[#i+1]={3,'H',c.id,x}else
local o=y.scan(c)local r,B,C=y.labour(c)i[#i+1]={3,'M',c.id,W(58-(o.shut*2+o.ruins*3)*40//P(1,#c.plots)+(c.gov>0 and 6 or-10)+(C>=r and 6 or-6),15,88)}
end
bI(3,k,2,i)bI(4,k,2,i)if k%4==0 then i[#i+1]={4,'G',a.hash(q.seed,k,5)%4+1,0,0}else i[#i+1]={4,'K',(k*17+q.seed%1000)%s4.n+1}end
return i
end
zOo[27]=function(b,c)local k=t1(c)if not k then return d(-2143)end
if zu(k)then
if k<n9(a.st.day)then return d(-2144)end
return d(-2145)
end
end
zOo[28]=function(t)local q=a.st
local function ie(z)local c=q.towns[z or 0];return c and y.name(c)or'?'end
local Q=t[2]if Q=='local'then
local n=t[3]return a.Legacy.article(n)elseif Q=='T'then
local eX=t[3]<=wK[t[1]]and DI:get(w9[t[1]]+t[3])
if not eX then return'?',''end
local sB,BN=q.towns[t[4]],q.towns[t[5]]local gB,ca=sB and a.W.natOf(sB)or r_(),BN and a.W.natOf(BN)local p_={a=ie(t[4]),b=ie(t[5]),m=sB and zW(sB)or'?',n=tostring(t[6]),l=G(oa(gB)),k=G(ca and ca~=gB and(a.st.nn or 1)>1 and oa(ca)or nr(t[4]+t[6],gB))}
local av=G(eX[2]):gsub('{n ([^|}]*)|([^}]*)}',function(Fg,pG)return t[6]..' '..(t[6]<5 and Fg or pG)end)return(G(eX[1]):gsub('{(%a)}',p_)),(av:gsub('{(%a)}',p_))elseif Q=='E'or Q=='F'then
local g=jQ:get(t[3])if not g then return'?',''end
local aH=(t[4]or 0)>0 and t[4]or nil
local cb=aH and ie(aH)or G(oa(t[6]or r_()))if Q=='E'then return G(g.t)..' · '..cb,G(g.e)..a.F(d(-2147),t[5]),aH end
return d(-2148)..G(g.t)..' · '..cb,d(-2149)..G(g.e),aH
elseif Q=='Y'then
local m=ec:get(t[3])return d(-2150),m and G(m[2])or''elseif Q=='J'then
local g=ag.list[t[4]]local b0=t[10]and g and a.Work.postName(g.id,t[10],t[5],a.year())or a.T(ag.tier[t[5]].name)return ie(t[3])..' · '..a.money(t[6])..d(-825),
(t[9]and a.F(d(-2151),g and a.T(g.name)or'?',b0,t[7],a.span(t[9]))or a.F(d(-2152),g and a.T(g.name)or'?',b0,t[7],t[8])),t[3]
elseif Q=='D'then
return ie(t[3])..d(-2153),d(-2154)elseif Q=='U'then
return d(-2155),a.F(d(-2156),ie(t[3]),a.span(t[4])),t[3]
elseif Q=='M'then
local c=q.towns[t[3]]local l=t[4]return d(-2157)..(c and zW(c)or'?'),ie(t[3])..d(-2158)..W((l+5)//10,1,9)..d(-2159)..(l>=60 and d(-2160)or l>=45 and d(-2161)or d(-2162))
elseif Q=='H'then
return d(-2163),E.name()..d(-2164)..ie(t[3])..d(-2165)
elseif Q=='K'then
return d(-2166),G(s4:get(t[3])or s4:get(1))elseif Q=='G'then
local p=t[3]local l
if p==1 and t[4]>0 then l=a.F(d(-2167),ie(t[4]),t[5])
elseif p==2 and t[4]>0 then l=a.F(d(-2168),ie(t[4]),t[5])elseif p==3 and t[5]>0 then l=a.F(d(-2169),t[5])
else l=d(-2170)end
return d(-2166),l
end
return'?',''end
zOo[29]=function()local q,a0,b,c=a.st,dE(),S(),E.town()local k=t1(c)local eX=zu(cT.view or k or 0)if not eX then
cT.view=nil
local e={{'h',As(c)},{'s',d(-2256)}}
if k then
if zZz.fQ5.n~=k or zZz.fQ5.t~=c.id or zZz.fQ5.st~=q or zZz.fQ5.ru~=a.ru then zZz.fQ5={n=k,t=c.id,st=q,ru=a.ru,s=(kM(q8(k,c)[1]))}end
e[#e+1]=dp(pH(k))e[#e+1]={'t',d(-2257)..'«'..zZz.fQ5.s..'».'}e[#e+1]={'t',d(-2258)}
local i=X.by[y.has(c,'ads')and'issue'or'issue2']e[#e+1]={'b',cF(d(-2259)),function()X.run(i)if b.dead then a.forget();s.home('dead')else zZz.mX4=1;a.save()end
end,a.span(i.mins),X.can(i)}else
e[#e+1]={'t',d(-2260)}
end
if#a0.iss>0 then
e[#e+1]={'b',d(-2261),function()cT.view=a0.iss[#a0.iss].n;zZz.mX4=1 end}end
return e
end
local e={{'h',As(q.towns[eX.c]or c)..' · '..pH(eX.n)},BI({d(-2262),d(-2263),d(-2264),d(-2265)},zZz.mX4,function(v)zZz.mX4=v end)}
local dB
for B,t in ipairs(eX.a)do
if t[1]==zZz.mX4 then
local b0,fO,cX=kM(t)dB=true
e[#e+1]=dp(b0)e[#e+1]={'t',fO}if cX and cX~=c.id and q.towns[cX]then e[#e+1]={'b',d(-2254)..': '..y.name(q.towns[cX]),function()s.go('trip',cX)end}end
e[#e+1]=gD()end
end
if zZz.mX4==4 then
local f2=oO:get(eX.ad)or oO:get(1)e[#e+1]=dp(d(-1803))e[#e+1]={'t',G(f2[1])}if eX.done then e[#e+1]={'s',d(-2266)}elseif eX.n~=k or eX.c~=c.id then e[#e+1]={'s',d(-2267)}
else
e[#e+1]={'b',cF(G(f2[2])),function()q.min=q.min+f2[3]b.energy=P(0,b.energy-E.tire(f2[4]))eX.done=true
local zQ=not f2[7]or e8(100)<=60
local aq=zQ and f2[5]or{cash=(f2[5].cash or 0)<0 and f2[5].cash or nil}a.note(cS('ad',b.town,{f2[1],f2[6]and(zQ and f2[6]or f2[7])or CI},tA(aq,c)))
a.save()end,nil,b.energy<E.tire(f2[4])+5 and d(-1924)or(f2[5].cash or 0)<0 and b.cash<-f2[5].cash*R and d(-226)or q.min+f2[3]>a.DAY and d(-466)or nil}
end
elseif zZz.mX4==2 and not dB then e[#e+1]={'t',d(-2268)}end
e[#e+1]={'gap',8}local _=1
for j,h in ipairs(a0.iss)do if h==eX then _=j end end
local u={'g'}local function ar(A,aX)u[#u+1]={aX or pH(A),function()cT.view=A;s.page=1 end}end
if _>1 then ar(a0.iss[_-1].n)end
if _<#a0.iss then ar(a0.iss[_+1].n)elseif k and eX.n<k then ar(k,d(-2269))end
if#u>1 then e[#e+1]=u end
return e
end
zOo[30]=function(k,aU)local gC=a.st.nn or 1
if gC<2 then return gn('far')[k%4+1]end
local g=k%(gC-1)+1
if g>=(aU or r_())then g=g+1 end
return oa(g)end
zOo[31]=function(c)if a.Civic and a.Civic.mayor then return a.Civic.mayor(c)end
local n=a.hash(a.st.seed,c.id,77)return ab.name({f=false,n=n%12+1,s=n//12%16+1})end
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
local a,ab,d,eT,s=Sim.coldEnv[4683]()
zOo[14]=function(f,b,gR)if not f.age or f.age<18 or f.mate or f.kin or not f.work then return end
local q=a.st
local ln=a.Memory.id(f)local fb=a.hash(q.seed,ln,gR,731)local jh=f.aim or a.hash(q.seed,ln,77)%3+1
f.aim=jh
local qn=f.work>0
local gW=qn and(f.grade or 1)or 0
local ay=f.means or 45
f.means=a.clamp(ay+(qn and gW+1 or-4)+(jh==3 and 1 or 0)+fb%9-5-(f.children or 0),0,100)if ay<80 and f.means>=80 or ay>15 and f.means<=15 then
a.news(f.means>=80 and{'3sq','3sq'}or{'3sr','3sr'},0,ab.full(f))
end
if not f.wed and fb//10%100<(jh==2 and 5 or 2)then
f.wed=gR
a.news(f.ex and{'3ss','3ss'}or{'3st','3st'},0,ab.full(f))elseif f.wed and gR-f.wed>=10 and f.age<45 and(f.children or 0)<3 and fb//1000%100<(jh==2 and 4 or 2)then
f.children=(f.children or 0)+1;f.wed=gR
a.news({'3su','3su'},0,ab.full(f))end
if qn and gW<3 and fb//100000%100<(jh==1 and 8 or 3)then
gW=gW+1
if gW==3 and a.Career.member(b,2)==f and not b.job.chiefDay and a.Scene.push('newchief',{uid=ln})then
local v1=b.job.team
v1[1],v1[2]=ln,v1[1]b.job.chiefDay=q.day
else a.news({'3sv','3sv'},0,ab.full(f))end
end
f.grade=math.max(1,gW)if f.town==b.town and f.rel+eT.trait(1)+eT.trait(3)>=65 and f.means>=55 and b.stock<3 and fb%4==0 then
f.means=f.means-6;b.stock=b.stock+2
a.news({'3sw','3sw'},0,ab.full(f))end
end
zOo[15]=function()
return{{'h','Life17 '..a.ver},{'r',d(-15844),a.memKB()..' KiB'},{'r',d(-15845),a.Log.peak..' KiB'},{'s',a.Log.at..' · '..tostring(a.bankMode)},{'b',d(-789),s.link('log')},{'b',d(-15846),function()a.collect()end}}
end
end
do
local AM,CY,E,a,aV,bp,d,s=Sim.coldEnv[4675]()
zOo[16]=function()local b=a.st.hero
local e={{'h',d(-13451)},{'t',d(-13454)}}
local ci,fI={},{}for j=1,a.Perks.LIST.n do
local t=a.Perks.LIST:get(j)if b.perks and b.perks[t[1]]then ci[#ci+1]=t else fI[#fI+1]=t end
end
if#ci==0 then e[#e+1]={'s',d(-13455)}end
for B,t in ipairs(ci)do e[#e+1]={'r',a.T(t[2]),t[7]and d(-13456)or''};e[#e+1]={'s',a.T(t[4])}end
e[#e+1]={'s',d(-13457)}for B,t in ipairs(fI)do if not t[7]then e[#e+1]={'t',a.T(t[2])..': '..a.T(t[3])..'.'}end end
return e
end
zOo[49]=function()local e={{'h',d(-12756)},{'t',d(-13460)}}for B,u in ipairs(a.Rep.G)do
e[#e+1]={'r',a.T(a.Rep.NAME[u]),a.Rep.word(a.Rep.get(u))}e[#e+1]={'s',a.T(a.Rep.GIVES[u])}end
return e
end
zOo[64]=function()local b=a.st.hero
local e={{'h',d(-13442)},{'s',d(-13443)}}a.Mind.rows(e,b)e[#e+1]={'g',{d(-13444),s.link('biography')},{d(-13445),s.link('schoolmates')}}
e[#e+1]={'b',d(-13237),s.link('leisure')}for j=1,6 do e[#e+1]={'bar',a.T(E.STATS[j][1]),AM(bp.q(j)),bp.q(j)+4}end
e[#e+1]={'s',d(-13446)}for j=7,13 do e[#e+1]={'bar',a.T(bp.SEC[j-6]),AM(bp.q(j)),bp.q(j)+4}end
e[#e+1]={'s',d(-13447)}local dB
for B,L in ipairs(CY)do
local w=aV.trail(L[1])if math.abs(w)>=2 then
dB=true
local aa=w>0 and d(L[2],L[3])or d(L[4],L[5])e[#e+1]={'r',aa,math.abs(w)>=6 and d(-13448)or d(-13449)}
end
end
if not dB then e[#e+1]={'t',d(-13450)}end
e[#e+1]={'b',d(-13451),s.link('perks')}e[#e+1]={'b',d(-13452),s.link('skills')}
e[#e+1]={'b',d(-13453),s.link('rep')}e[#e+1]={'b',d(-12753),s.link('deeds')}return e
end
end
do
local At,Au,D9,E,Eh,G,M,S,a,a8,b0,bm,cF,d,dE,eC,ec,fF,mT,ms,np,s,xI,xR,xX,y=Sim.coldEnv[4646]()
zOo[19]=function()local b,Z=S(),a.st.day
local C=b.jail
if not C then return{{'h',d(-8018)}}end
local cI=not C.kind and Z-C.day>28
local e={{'h',d(-8019)},{'s',bm(C)},{'t',d(-8020)..ms(C.ch)..'. '..(C.kind=='death'and d(-8021)or C.kind=='life'and d(-8022)or eC(C.total)..'.')}}
b0(e,d(-8023))e[#e+1]={'s',C.app and d(-8024)or cI and d(-8025)
or d(-8026)}if not C.app and not cI then
for gl=1,2 do
local k=fF(C.total,60,15,gl==2)
e[#e+1]={'b',(gl==2 and d(-8027)or d(-8028))..a8(xI(C,gl==2)),function()D9(C,gl==2)end,a.money(k),b.cash<k and d(-7977)..a.money(k)..'.'or nil}end
end
b0(e,d(-8029))local eh=C.beg and 168-(Z-C.beg)or 0
e[#e+1]={'s',d(-8030)}
e[#e+1]={'b',d(-8031)..a8(xR(C)),function()Eh(C)end,nil,eh>0 and d(-8032)..eh..'.'or nil}
b0(e,d(-8033))eh=xX(C)-C.served
e[#e+1]={'s',C.kind=='death'and d(-7910)or eh>0 and d(-8034)..eC(eh)..'.'
or d(-8035)}if eh<=0 then e[#e+1]={'b',d(-8036)..a8(Au(C)),At}end
return e
end
zOo[38]=function()local b=S()local C=b.jail
if not C then return{{'h',d(-8018)},{'b',d(-8040),function()s.home('place')end}}end
local lA,jJ=np:get('acts'),dE().terms
return{{'h',d(-8041)..y.name(E.town())},{'s',bm(C)..(jJ>1 and d(-8042)..jJ or'')},
{'bar',d(-457),b.health},{'bar',d(-8043),100-b.mood},{'bar',d(-8044),C.resp},{'bar',d(-8045),C.guard},{'img',28+#lA*46,function(B,h,m,r)s.bold(h,m+2,d(-8046),19)
for j,i in ipairs(lA)do
local bq,bz=m+28+(j-1)*46,C.act==j
s.round(h,bq,r,42)if bz then s.round(h+3,bq+3,r-6,36,6);s.fill(h+10,bq+9,8,8)end
s.bold(h+(bz and 26 or 12),bq+2,G(i[1])..(j==6 and C.dig>0 and' · '..C.dig..'%'or''),18)s.text(h+12,bq+22,cF(G(i[2])),15)
s.hit(h,bq,r,42,function()C.act=j end)end
end},{'g',{d(-8047),function()mT(28)end},{(C.kind or C.left>=ec)and d(-8048)or d(-8049),function()mT(M(ec,C.kind and ec or C.left))end},C.dig>=100 and{d(-8050),s.link('breakout')}or{d(-8051),At},{d(-8052),s.link('plea')}}}
end
end
do
local DL,G,W,a,aH,aL,aZ,ag,b7,d,f6,s,sR,vO,ve,xk,y,zZz=Sim.coldEnv[4664]()
zOo[41]=function(g)return g.cap>0 or g.id=='farm'or g.id=='fishery'or g.id=='sawmill'end
zOo[42]=function()if not zZz.T0.home then return ag.list[ag.by[zZz.T0.kinds[zZz.T0.n]]]end
return ag.list[ag.by[zZz.T0.p==4 and'offices'or zZz.T0.p==1 and(zZz.T0.w==1 and'hut'or'house')or zZz.T0.fl<=3 and'rows'or'tenement']]
end
zOo[43]=function()return math.min(xk[zZz.T0.w],zZz.T0.p==1 and 2 or 5)end
zOo[44]=function(g)if not(zZz.T0.home and zZz.T0.fl)then return aZ.plan(g)end
local aL,n=aZ.plan(g),{}for x=1,zZz.T0.fl do
local p=''for o=1,zZz.T0.rm do
local h=zZz.T0.p==1 and(aL[x]and aL[x]:sub(o,o)or'')or zZz.T0.p==4 and'f'or zZz.T0.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
n[x]=p
end
return n
end
zOo[45]=function(c,g)return aZ.cost(c,g,vO(g),zZz.T0.w)end
zOo[46]=function(c)return not(zZz.T0.at and y.ownerOf(c.plots[zZz.T0.at])==2)end
zOo[47]=function(i)
local c=aH(i)if not c then return{{'h',d(-12772)}}end
if zZz.T0.a~=i then
zZz.T0={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local g=b7()zZz.T0.w=(zZz.T0.home or not sR(g))and 2 or 1
end
local e={{},{'s',y.name(c)..d(-12773)}}
if zZz.T0.home then
e[#e+1]={'t',d(-12774)}for k,az in ipairs(DL)do e[#e+1]={'b',(zZz.T0.p==k and'[x]  'or'[  ]  ')..G(az),function()zZz.T0.p=k;if k>1 and zZz.T0.rm<3 then zZz.T0.fl,zZz.T0.rm=2,4 end
end}end
elseif#zZz.T0.kinds>1 then
local aN={'g'}for k,z in ipairs(zZz.T0.kinds)do aN[#aN+1]={G(ag.list[ag.by[z]].name),function()zZz.T0.n=k end,zZz.T0.n==k}end
e[#e+1]=aN
end
local g=b7()if not g.open then
e[#e+1]={'t',d(-10082)}local aN,c9={'g'},a.year()for r=1,aZ.walls().n do
local h=aZ.walls():get(r)if c9>=h[4]and(r~=1 or sR(g))then aN[#aN+1]={G(h[1])..(zZz.T0.home and a.F(d(-12775),xk[r])or''),function()zZz.T0.w=r end,zZz.T0.w==r}end
end
e[#e+1]=aN
if not sR(g)then e[#e+1]={'s',d(-12776)}end
end
if zZz.T0.w==1 and not sR(g)then zZz.T0.w=2 end
g=b7()local nd=aZ.walls():get(zZz.T0.w)if zZz.T0.home then
local as=f6()zZz.T0.fl,zZz.T0.rm=W(zZz.T0.fl,1,as),W(zZz.T0.rm,1,5)
g=b7()if as>1 then e[#e+1]={'slide',d(-12777),zZz.T0.fl,as,function(w)zZz.T0.fl=w end}else e[#e+1]={'r',d(-12777),'1'}end
e[#e+1]={'slide',d(-12778),zZz.T0.rm,5,function(w)zZz.T0.rm=w end}e[#e+1]={'s',d(-12779)}
else
local k=0
for B,n in ipairs(vO(g))do k=k+#n end
e[#e+1]={'s',a.F(d(-12780),k)}end
e[1]={'h',a.F(d(-12781),G(g.name))..(g.open and''or', '..a.lower(G(nd[1])))}
local N=aL(c,g)e[#e+1]={'r',d(-7427),a.money(N)}if zZz.T0.who=='hero'and ve(c)then e[#e+1]={'r',d(-12782),a.money(y.land(c))}end
if not g.open then e[#e+1]={'s',a.F(d(-12783),a.lower(G(nd[1])),nd[2])}end
e[#e+1]={'b',d(-12784),function()s.go('tender',i)end}return e
end
end
do
local d=Sim.coldEnv[4618]()
zOo[48]=function(k)return k>=60 and d(-448)or k>=25 and d(-449)or k>=8 and d(-450)
or k>-8 and d(-451)or k>-25 and d(-452)or k>-60 and d(-453)or d(-454)end
end
do
local G,P,W,a,aK,b5,d,gM,hD,k7,k9,y,zZz=Sim.coldEnv[4659]()
zOo[50]=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return gM()end
local c,j=q.towns[i.t],i.i
local g,f=y.at(c,j)if not g or y.condOf(f)==0 or b5.razing(c,j)then return gM()end
local bk,aB=y.condOf(f),k7(c,g,f)local K=c.id*1000+j
if zZz.bI0.key~=K then zZz.bI0={key=K,v=10,f=3}end
zZz.bI0.v=W(zZz.bI0.v,math.min(bk+1,10),10)local e={{'h',a.F(d(-12658),G(g.name))}}e[#e+1]={'bar',d(-984),bk*10,bk}
if bk<9 then e[#e+1]={'slide',d(-12659),zZz.bI0.v-bk,10-bk,function(w)zZz.bI0.v=bk+w end,zZz.bI0.v..'/10',tostring(bk+1),'10'}end
e[#e+1]={'s',d(-12660)}
local n=c.rp and c.rp[j]if n then e[#e+1]={'note',a.F(d(-12661),n[1],b5.crewName(hD(c)[n[3]]or hD(c)[2]))}end
if not aB then e[#e+1]={'t',d(-12662)};return e end
local hq=zZz.bI0.v-bk
local o=hD(c)[zZz.bI0.f]local x=aK:get(o.k)local N=b5.price(o,y.fix(c,j),aB=='hero')//x[4]*x[4]*hq
e[#e+1]={'r',d(-953),a.money(N)..(aB=='hero'and d(-12663)or d(-12664))}
e[#e+1]={'r',d(-12665),a.F(d(-12666),hq*x[4])}local dy=hq<=0 and d(-12667)or k9(c,aB)<N and(aB=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',a.F(d(-12669),zZz.bI0.v),function()c.rp=c.rp or{}c.rp[j]={zZz.bI0.v,0,zZz.bI0.f,aB=='hero'and 1 or nil,aB=='hero'and o.cut or nil}a.note(a.F(d(-12670),a.People.name(o),zZz.bI0.v,hq*x[4]))
end,nil,dy}if n then e[#e+1]={'b',d(-12671),function()c.rp[j]=nil;if not next(c.rp)then c.rp=nil end end}end
e[#e+1]={'h',d(-12672)}b5.crewRows(e,c,y.fix(c,j)*P(1,hq),zZz.bI0.f,function(k)zZz.bI0.f=k end,aB)
return e
end
end
do
local dH=Sim.coldEnv[4622]()
zOo[51]=function(u,h,m,jD,f,ds)if not f.look then f.look=dH.random(f.f and 2 or 1,(f.n or 1)*977+(f.s or 1)*131+(f.f and 7 or 0))end
dH.draw(u,h,m,jD,f.look,f.age or 30,ds)end
end
do
local A2,AJ,E,G,HC,M,P,R,S,a,a8,ak,d,da,dg,nK,p,qH,s,y,yR,yY,zf=Sim.coldEnv[4648]()
zOo[52]=function(aG,pi)if a.st.min+aG>a.DAY then return d(-466)end
if pi and S().energy<pi+5 then return d(-8388)end
end
zOo[53]=function(aL)return aL>=66 and d(-8389)or aL>=52 and d(-8390)or aL>=40 and d(-4585)or d(-5677)
end
zOo[54]=function(c,g)for c0 in qH[g][1]:gmatch('%S+')do if y.has(c,c0)then return c0 end end
end
zOo[55]=function(c,g,k)return P(3*R,y.wage(c,420)//5*(80+k*45)//100*qH[g][3]//100*(100+p(5)*4)//100)
end
zOo[56]=function(g,k)local n=qH[g]return 58+p(1)*n[4]+p(2)*n[5]//2+p(3)*n[6]+da().dr//5-k*7-(g==3 and 3 or 0)end
zOo[57]=function(c,g)local b,A=S(),da()if not zf(c,g)then return d(-8460)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-8461)..v..'.'end
if dg.able(S(),'fight')then return d(-8462)end
if b.ill then return d(-8463)end
if b.health<45 then return d(-8464)end
if b.energy<35 then return d(-8465)end
return nK(120)end
zOo[58]=function()local b,A,c=S(),da(),E.town()local e={{'h',d(-8480)},{'s',d(-8481)..A.rw..d(-8482)..A.rl..(A.rwon>0 and d(-8483)..a.money(A.rwon)or'')..d(-8447)..A.dr}}
for g=1,3 do
local k=M(9,A.rr[g]+1)local ew,dJ,aC=ak:get('kind')[g],ak:get('foe')[k],AJ(c,g,k)local aB=yY[k*4+g]if not aB then aB={n=k,s=g+3,age=22+k*2};yY[k*4+g]=aB end
e[#e+1]={'img',96,function(u,h,m)a.Face.who(u,h,m,0.72,aB)s.bold(h+88,m+2,G(ew[1])..(A.rch[g]and d(-8484)or d(-8485)..k..d(-8486)),20)
for j,aF in ipairs(s.wrap(G(ew[2]),16,356))do if j<3 then s.text(h+88,m+8+j*20,aF,16)end end
s.text(h+88,m+70,s.pick(370,16,G(dJ[1])..d(-8487).. 2+k..d(-8488)..a.money(aC),G(dJ[1])..', '.. 2+k..' · '..a.money(aC)),16)
end}local am=HC(c,g)if am then e[#e+1]={'s',am}else
e[#e+1]={'s',a.cap(G(dJ[2]))..'. '..d(-8489)..a8(A2(g,k))..'.'}local aN={'g',{d(-8490),function()yR(c,g,0)end}}local oy=M(b.cash,aC*2)
if oy>=2*R then aN[3]={d(-8491)..a.money(oy),function()yR(c,g,oy)end}end
e[#e+1]=aN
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
local G,IQ,ag,cX,d,gs,hR,rA,rN,s,zM,zZz=Sim.coldEnv[4653]()
zOo[60]=function()local O=zZz.oo0==1 and ag().worlds or rA()local e={{'h',d(-10052)},s.tabs({d(-10053),d(-10054)},zZz.oo0,function(g)rN(g)()end)}
if not O[1]then
e[3]={'t',zZz.oo0==1 and d(-10055)or d(-10056)}end
for j=#O,1,-1 do
local t=O[j]local l=zZz.oo0==1 and d(-10057)..t.nn..' · #'..t.seed or zM(t)
e[#e+1]=zZz.oo0==1 and hR(G(t.n)..'  ·  '..t.y0,l,gs(G(t.n)..'?',l,d(-10058),IQ,t))or hR(G(t.n)..' ('..t.b..' — '..t.d..')',l,cX('bio',j))end
return e
end
end
do
local E,W,a,aV,bp=Sim.coldEnv[4616]()
zOo[61]=function(j)if j<=6 then return E.q(j)end
local b,p,cG=a.st.hero,E.q,aV.trail
local a5=E.age()local vt=a.Perks and a.Perks.has or function()return false end
local w
if j==7 then w=(p(4)+p(2))//2+cG('brave')//3+cG('diligent')//4
elseif j==8 then w=(p(2)+p(5))//2+(a5>=35 and 1 or 0)+(aV.is('veteran')and 1 or 0)+(vt('iron')and 2 or 0)-((b.mood or 50)<25 and 1 or 0)elseif j==9 then w=(p(4)+p(6))//2+((b.edu or 0)>=2 and 1 or 0)+bp.sk('probe')//30
elseif j==10 then w=cG('diligent')//3+(aV.is('veteran')and 1 or 0)+((b.shifts or 0)>=600 and 1 or 0)-(cG('reckless')>2 and 1 or 0)elseif j==11 then
local ge=b.fame and b.fame[b.town]or 0
w=(b.job and b.job.tier>=3 and 1 or 0)+(aV.is('mayor')and 2 or 0)+ge//40+(a5>=40 and 1 or 0)+p(5)//2+bp.sk('lead')//40
elseif j==12 then w=W((a5-20)//10,0,4)+bp.n('crisis')//3
else w=p(2)//2+bp.n('crisis')//2+(vt('second')and 1 or 0)+(vt('iron')and 1 or 0)end
return W(w,-3,5)end
end
do
local a=Sim.coldEnv[4617]()
zOo[62]=function(z)local f=a.st and a.st.hero and a.st.hero.perks;return f and f[z]~=nil end
end
do
local W,a,bz,c3,d,e2,gw,kY,tN,y=Sim.coldEnv[4649]()
zOo[65]=function()local q,b=a.st,a.st.hero
local Y=q.civ and q.civ.of
local c=Y and q.towns[Y.c]local e={{'h',d(-8645)}}
if not c or b.town~=c.id then e[2]={'t',d(-8646)};return e end
e[#e+1]={'t',d(-8647)}e[#e+1]={'s',a.F(d(-8648),Y.appr,a.money(c.gov))}
for B,t in ipairs(e2)do
if gw(t)then
local z,r=t[1],c3:get(t[1])local Z=bz(c,z)e[#e+1]={'h',a.T(r[1])}e[#e+1]={'s',a.T(r[2])}e[#e+1]={'s',d(-8649)..a.T(r[3])}e[#e+1]={'s',d(-8650)..a.T(r[4])}local an=y.pop(c)*t[10]//100
if an~=0 then e[#e+1]={'r',an>0 and d(-8651)or d(-8652),a.money(an<0 and-an or an)..d(-1733)}end
local eh=Z and q.day-Z<28 and d(-8653)
or Y.rday==q.day and d(-8654)or nil
e[#e+1]={'b',Z and d(-8655)or d(-8656),function()Y.rday=q.day
if Z then
kY(c,z)Y.appr=W(Y.appr+(t[9]>0 and-t[9]or-t[9]//2),0,100)
a.note(a.F(d(-8657),Y.appr))else
tN(c,z)Y.appr=W(Y.appr+t[9],0,100)a.note(a.F(d(-8658),Y.appr))
end
end,Z and d(-8659)or nil,eh}end
end
return e
end
end
do
local A5,G,HL,I,P,R,a,ah,au,bP,d,d4,jC,kG,kQ,s,ts,vP,wG,y=Sim.coldEnv[4642]()
zOo[66]=function()local b=a.st.hero
local T=b.job
if not T or T.tier<2 then return end
local n=jC(a.st.towns[T.town],T.plot)local h=n and n[5]if not h then return end
if kG[h]then return T.tier==2 and not(n.was and a.year()<1912)and h or nil end
return'call',h
end
zOo[67]=function()local q,b,r=a.st,a.st.hero,bP()
local o=r.run
if o and b.town~=o.to then r.run=nil;o=nil end
if o then
local b3,bZ=o.km,o.m
return{{'h',y.name(q.towns[o.h])..' — '..y.name(q.towns[o.to])},{'t',ah(d(-5738),y.name(q.towns[o.to]))},
{'b',d(-5739),function()A5(o.h,b3,bZ,true)end,a.span(b3*kG[bZ]+20),vP(b3*kG[bZ]+20,true)},{'b',d(-5740),function()s.home('place')end}}end
local bZ,bT=I.mode()local e={{'h',bZ=='call'and d(-5741)or d(-5742)}}
local T=b.job
if not bZ or T.town~=b.town then e[2]={'t',d(-463)};return e end
local c=q.towns[T.town]if bZ=='call'then
if q.day<r.rest then e[2]={'t',ah(d(-5743),r.rest-q.day)}
else
e[2]={'t',a.cap(ts(bT))..'.'}e[3]={'b',d(-5744),kQ,a.span(240)}end
e[#e+1]={'s',d(-5745)}
return e
end
e[2]={'s',d(-5746)..r.rn}local O=HL(c,bZ)local B,aC=d4()for B,n in ipairs(O)do
local ar=n[1]==c.id and n[2]or n[1]local aG=n[3]*kG[bZ]+20
e[#e+1]={'s',n[3]..d(-5747)..a.span(aG)..' · '..(bZ=='lorry'and d(-5748)..G(wG:get(a.hash(q.day,ar,5)%wG.n+1))
or bZ=='train'and d(-5749)or d(-5750))}e[#e+1]={'b',y.name(q.towns[ar]),function()A5(ar,n[3],bZ)end,au(P(3*R,aC*(10+aG*16//600)//100)),vP(aG)}
end
e[#e+1]=#O==0 and{'t',d(-5751)}or{'s',d(-5752)}
return e
end
end
do
local a,aj,bQ,d,nb,s=Sim.coldEnv[4631]()
zOo[68]=function(w,i)if type(w)=='function'then return w(i)end return a.T(w)end
zOo[69]=function()local p=a.st.scenes
local t=p and p[1]local v=t and aj.defs[t.id]if not v then return{{'h',d(-1069)},{'b',d(-1070),function()s.back()end}}end
local i=t.a
local e={{'h',nb(v.t,i)}}local aB=v.who and v.who(i)if aB and a.Face then e[#e+1]={'img',96,function(u,h,m)a.Face.who(u,h,m,0.8,aB);s.bold(h+96,m+30,a.People.name(aB),20)end}end
if t.out then
if t.ol==(a.ru and 1 or 0)then e[#e+1]={'t',t.out}end
e[#e+1]={'gap',10}local bm=aj.left and aj.left()or 0
if bm>0 then e[#e+1]={'b',d(-1071),function()aj.halt();bQ()end,d(-1072)..bm}end
e[#e+1]={'b',d(-1070),bQ}return e
end
e[#e+1]={'t',nb(v.x,i)}e[#e+1]={'gap',10}for B,D in ipairs(v.o or{{{'0Gk','0Gk'}}})do
local am=D.can and D.can(i)local aX=nb(D[1],i)e[#e+1]={'b',aX,function()if t.out or p[1]~=t or(D.can and D.can(i))then return end
local F=D[2]and D[2](i)if a.st.hero.dead then a.forget();s.home('dead');return end
if F==false then return end
if a.Self then a.Self.deed(D.mark)end
if type(F)=='string'and F~=''then t.out,t.ol=F,a.ru and 1 or 0 else bQ()end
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
local A4,B9,E,Ew,G,K,R,S,a,aD,aJ,ah,aj,bg,d,dt,jT,vQ,w7,y,ze,zZz=Sim.coldEnv[4641]()
zOo[71]=function(f,i)local l=G(f):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end)
return(l:gsub('{(%a)}',function(g)return g=='g'and a.money(zZz.po0)or g=='m'and i and i.v and a.money(i.v)or nil end))end
zOo[72]=function(D,i)local x=D[2]if D.need and not y.has(E.town(),D.need)then return d(-461)end
local o=x.bet and i.v or x.cash and x.cash<0 and not D.soft and a.px(-x.cash*R)if o and S().cash<o then return ah(d(-256),a.money(o))end
end
zOo[73]=function(v,g)local f=jT:get(v.id)if g=='t'then return f.t
elseif g=='x'then return function(i)return aJ(a.vary(v.id,f.x,i),i)end
elseif g=='o'then
local F={}for j,D in ipairs(f.o or jT:get('te_o').o)do
F[j]={function(i)return aJ(D[1],i)end,function(i)return dt(D,i)end,can=function(i)return Ew(D,i)end}end
return F
end
end
zOo[74]=function(z)if z:find('^hd_')or z:find('^wev_')or z:find('^care_')or z=='tk_req'then return 3 end
if z:find('^[dq]_')or z:find('^r%d')or z:find('^house_')or z=='v_quarrel'or z=='v_peace'then return 2 end
end
zOo[75]=function(t)return A4(t.id)and not(t.id:find('^care_')and t.i==4)end
zOo[76]=function()local e=vQ()local t=a.st.scenes and a.st.scenes[1]if not t or not aj.defs[t.id]then return e end
local aZ,g,k=ze(),K(t.id,t.a),0
if t.out then
if t.i and B9(t)and not aZ.off and not aZ.on[g]then
table.insert(e,#e,{'b',d(-4703),function()
aZ.no[g],aZ.seen[g],aZ.on[g]=nil,nil,{i=t.i,id=t.id,a=t.a}t.out=t.out..'\n'..G(w7)end})end
return e
end
for C=1,#e do
local tK=e[C]local a_=tK[1]=='b'and tK[3]if a_ then
k=k+1
local j=k
tK[3]=function()local b=S()local mr,aa=b.cash,bg(b)t.i=j
a_()if b.dead or a.st.scenes[1]==t and not t.out then t.i=nil;return end
local yt,yv=b.cash-mr,bg(b)-aa
if yv>=3 and yt<=0 then aD.lived('good')elseif yv<=-3 and yt>=0 then aD.lived('bad')end
if not B9(t)or aZ.off or aZ.no[g]or aZ.on[g]then return end
local l=aZ.seen[g]if l and l[1]==j then l[2]=l[2]+1 else l={j,1};aZ.seen[g]=l end
if l[2]>=A4(t.id)then
aZ.on[g],aZ.seen[g]={i=j,id=t.id,a=t.a},nil
if t.out then t.out=t.out..'\n'..G(w7)end
end
end
end
end
return e
end
end
do
local DW,S,a,ai,aj,dv,l9,lB,vQ=Sim.coldEnv[4655]()
zOo[77]=function()local e=vQ()local p=a.st.scenes
local t=p and p[1]if not t or t.out or not aj.defs[t.id]then return e end
local z,i=t.id,t.a
local K=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local _=l9:find(' '..tostring(K)..'=',1,true)local r=_ and l9:match('=(%S+)',_)local k=0
for C=1,r and#e or 0 do
local a_=e[C][1]=='b'and e[C][3]if a_ then
k=k+1
local j=k
e[C][3]=function()a_()if S().dead or not(t.out or a.st.scenes[1]~=t)then return end
local o,H=0,dv()
for l in r:gmatch('[^/]+')do
o=o+1
local m=l~='-'and tonumber(DW:match(' '..l..'(%d+)'))local g='ec_'..l
if o==j and m and not H.sown[g]and#H.due<24 then
local ex,e9,pF=m//1000,m//10%100,m%10
local f=pF==0 and type(i.n)=='number'and type(i.s)=='number'and i or lB(pF>0)
for h=#H.due,1,-1 do if H.due[h].k==g then table.remove(H.due,h)end end
H.due[#H.due+1]={k=g,d=a.st.day+(ex+ai(e9-ex+1)-1)*336+ai(280),y=a.year(),n=f.n,s=f.s,f=f.f and true or false,j=pF==2 or nil}end
end
end
end
end
return e
end
end
Sim.ov=zOo error('',0)
