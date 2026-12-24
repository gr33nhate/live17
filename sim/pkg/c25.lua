local zOo={}
do
local Am,Bi,E,L,N,Q,a,aP,aV,ae,af,an,bV,bm,bz,ck,cu,d,dA,dF,fe,go,h1,h3,h6,hZ,hr,iw,jG,jJ,jy,k6,kA,kv,ky,la,pE,pi,pl,qc,r2,rP,rQ,tO,u2,uS,ud,vS,vf,vp,w,x3,yB,yY=Sim.coldEnv[6425]()
zOo[1]=function(b,Z,fO,jg)local m
if jg then
m=fO*(ck(Z,'f')and 102 or 85)//100
else
local Dt=ck(Z,'f')and 120 or 100
local bE=w.pop(b)local K=(bV(Z.r,'r')*100+bV(Z.r,'d')*150)*Dt//100
+bV(Z.r,'s')*(bE<150 and 70 or bE<1500 and 110 or 140)+bV(Z.r,'p')*(ck(Z,'p')and 150 or 110)if K==0 then return 0 end
m=fO*K//(fe(Z.r)*100)if m>fO*5//4 then m=fO*5//4 end
end
return m
end
zOo[2]=function(b,j,cA)local f,g=w.at(b,j)
if not f or f.cap==0 or w.stageOf(g)~=0 then return 0 end
local a2=w.condOf(g)if a2<3 then return 0 end
local Z=dA(b,j)local fO=(af.cost(f)+(Z and Z.inv or 0))//500
local zH=70+a2*3
local hb=w.numOf(g)if f.cap>8 then
local m=fO*hb//f.cap*zH//100
if cA then local k=fe((Z or jy(b,j)).r);m=m*(k-1)//k end
return m
end
Z=Z or jy(b,j)local r=dF(b,j,Z,cA,f)local m=x3(b,Z,fO,Z.m==1 and not cA)if r>0 then m=m*L(hb,r)//r end
return m*zH//100
end
zOo[3]=function(ah)local Z=qc()
if not Z then return false end
if vS[ah]then return ck(Z,vS[ah])end
return ky[ah]~=nil and bV(Z.r,ky[ah])>0
end
zOo[4]=function(b,j,r)a.st.wall=a.st.wall or{};a.st.wall[h3(b,j)]=(b.plots[j]&63)*8+r end
zOo[5]=function(b,j)local r=uS(b,j);return r and pl:get(r)[3]or 100 end
zOo[6]=function(b,j)local f,g=w.at(b,j)if not f then return 0 end
if f.id=='offices'then
if w.stageOf(g)~=0 or w.condOf(g)<3 then return 0 end
local bE=w.pop(b)return w.price(b,j)//500*(bE<600 and 80 or bE<3000 and 100 or 125)//100
end
if f.cap==0 then
local m=jJ(b,j)if m>0 then local Z,gG=qc();if Z and gG==b and bV(Z.r,'f')>0 then m=m+m//20 end end
return m
end
if w.ownerOf(g)~=2 then return jJ(b,j)end
return h1(b,j,false)end
zOo[7]=function(b,j,K)local c=a.st.hero
if c.town~=b.id then a.note(d(-931));return false end
if w.ownerOf(b.plots[j])~=2 then a.note(d(-656));return false end
if w.condOf(b.plots[j])<4 then a.note(d(-1434));return false end
if c.cash<K then a.note(d(-1435)..a.money(K-c.cash)..'.');return false end
return true
end
zOo[8]=function(b,j,x,o,cy)local Z=hZ(b,j)local f=w.at(b,j)
local aJ,v=Z.r[x],iw[cy]local ax=aJ and aJ:sub(o,o)if not v or not ax or ax==''or ax==cy then return false end
if v[7]and not u2(f)then a.note(d(-1436));return false end
if v[6]and a.year()<v[6]then a.note(d(-1437)..v[6]..d(-1438));return false end
if v[5]and x>1 then a.note(d(-1439));return false end
local D3,cg=cy:find('[rdsp]')~=nil,ax:find('[rdsp]')~=nil
if D3 and not cg and h6(b,j)and yB(Z)<=1 then a.note(d(-1440));return false end
local K=v[3]*Q
if not k6(b,j,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.r[x]=aJ:sub(1,o-1)..cy..aJ:sub(o+1)Z.inv=N(0,Z.inv+K-yY(ax))E.fx({mood=3})la(b,j,Z)return true
end
zOo[9]=function(Z,f,x,eE)local l=Z.r
if not(u2(f)and fe(l)<Bi or eE and fe(l)<rQ*rP)then return false end
if x==#l+1 then return x<=rP end
return l[x]~=nil and#l[x]<(x==1 and rQ or#l[x-1])end
zOo[10]=function(b,f,x)return kv*(x==1 and vp or 100)//100*(vf[f.id]or 100)//100*w.loc(b)//100 end
zOo[11]=function(b,j,x)local f=w.at(b,j)local Z=hZ(b,j)local K=r2(b,f,x)if not pE(Z,f,x,f.cap==0 and a.Biz and a.Biz.of(b,j))or not k6(b,j,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.r[x]=(Z.r[x]or'')..'e'
Z.inv=Z.inv+K
a.note((x>1 and d(-1441)or d(-1442))..fe(Z.r)..'.')return true
end
zOo[12]=function(aC,b)if aC[1]=='s'then return not tO(b)and d(-1443)or a.year()>=1950 and d(-1444)or a.T(aC[2])end
return a.T(aC[2])end
zOo[13]=function(b,j,x,o,p)local Z=hZ(b,j)local f=w.at(b,j)
local v=iw[Z.r[x]:sub(o,o)]local by=ud(Z,x,o)if not v or p<=by then return false end
if p==3 and(f.id=='hut'or aP.wallOf(b,j)==1)then a.note(d(-1445));return false end
local K=v[3]*Q*(pi[p]-pi[by])//100
if not k6(b,j,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.ql=Z.ql or{}local aJ=Z.ql[x]or''while#aJ<#Z.r[x]do aJ=aJ..'1'end
Z.ql[x]=aJ:sub(1,o-1)..p..aJ:sub(o+1)Z.inv=Z.inv+K
E.fx({mood=3})return true
end
zOo[14]=function(b,j,cy)
local aC=kA[cy]local Z=hZ(b,j)if ck(Z,cy)then return false end
if aC[5]and a.year()<aC[5]then a.note(d(-1437)..aC[5]..d(-1438));return false end
if not k6(b,j,aC[3]*Q)then return false end
a.pay('hero',{b.id,'biz'},aC[3]*Q,'build')Z.up=Z.up..cy
Z.inv=Z.inv+aC[3]*Q
E.fx({mood=8})a.note(Am(aC,b)..d(-1446))return true
end
zOo[15]=function(b,j)local q,c=a.st,a.st.hero
local Z=jG(b,j)if not(h6(b,j)and c.town==b.id and bV(Z.r,'w')>0)then return false end
if c.did.bench==q.day then a.note(d(-1447));return false end
local gS=E.tire(15)if c.energy<gS+5 then a.note(d(-1448));return false end
if q.min+180>a.DAY then a.note(d(-466));return false end
local K=16+c.skill//4+a.rnd(8)if b.folk<K then a.note(d(-1449));return false end
q.min=q.min+180
c.energy=c.energy-gS
c.did.bench=q.day
a.pay({b.id,'folk'},'hero',K,'wages')c.bench=(c.bench or 0)+1
local xv=c.bench%4==0 and c.skill<60
if xv then c.skill=c.skill+1 end
a.note(d(-1450)..a.money(K)..(xv and d(-1451)or''))
return true
end
zOo[16]=function(b,j)local c=a.st.hero
if c.town~=b.id then a.note(d(-931));return end
if not w.isOpen(b,j)then a.note(d(-1452));return end
local Z=hZ(b,j)if h6(b,j)then return end
if yB(Z)==0 then a.note(d(-1453));return end
Z.m=0
c.home={town=b.id,plot=j,own=true}
la(b,j,Z)a.note(d(-662))end
zOo[17]=function(b,j,bP)local c=a.st.hero
if c.town~=b.id then a.note(d(-931));return end
if w.condOf(b.plots[j])<3 or not w.isOpen(b,j)then a.note(d(-1454));return end
local Z=hZ(b,j)local cA=h6(b,j)if cA then c.home=nil end
Z.m=bP
la(b,j,Z)a.note(cA and d(-1455)or bP==1 and d(-1456)or d(-1457))
end
zOo[18]=function(b,j)local f=w.at(b,j);if f and f.cap>0 then local Z=hZ(b,j);if h6(b,j)then Z.m=0;la(b,j,Z)end end end
zOo[19]=function(b,j)local Z=dA(b,j);if Z then Z.own=nil;if Z.inv==0 then a.st.houses[h3(b,j)]=nil end end end
zOo[20]=function(u)a.Self.apply(u,{why='tired',from='world'})end
zOo[21]=function()an({mood=20,fame=2});return d(-1461)end
zOo[22]=function()
local b=E.town()if b.folk>=6*Q then a.pay({b.id,'folk'},'hero',6*Q,'profit')end
an({mood=4});return d(-1463)end
zOo[23]=function(h,r,b,t,n)
local e=L(r-16,36)for f=0,5 do local p=h+3+f*e/5;ae({p,t-4,p,t-20})end
ae({h+2,t-20,h+3+e,t-20,h+3+e,t,h+3+e,t-4,h+2,t-4,h+2,t,h+2,t-20});cu(h+5,t-9,e-4,4)bm(h+r-9,t-7,7,7);bm(h+r-8,t-14,6,6);hr(h+r-14,t-3,3)local o=h+aV(e/2)ae({o,b,o,b+8,o-12,b+10,o-12,b+15,o-14,b+18,o-10,b+18,o-12,b+15,o-12,b+10,o,b+8,o,b+17,o-2,b+20,o+2,b+20,o,b+17,o,b+8,o+12,b+10,o+12,b+15,o+10,b+18,o+14,b+18,o+12,b+15})
end
zOo[24]=function(h,r,b,t,n)local o=h+13
ae({o,b,o,b+12});bm(o-6,b+12,12,26);go(o,b+13,6,24,2);bz(h+29,t)if r>46 then local p=h+r-13;cu(p-2,t-6,3,6);cu(p+8,t-6,3,6);ae({p,t-3,p+9,t-3})end
ae({h+r-12,b+8,h+r-12,t-12,h+r-4,t-12,h+r-4,b+8,h+r-4,b+14,h+r-12,b+14,h+r-12,b+20,h+r-4,b+20,h+r-4,b+26,h+r-12,b+26})
end
zOo[25]=function(h,r,m)cu(h-4,m-5,r+9,4)bm(h+r-30,m-22,18,17);ae({h+r-26,m-5,h+r-26,m-16,h+r-18,m-16,h+r-18,m-5})ae({h+16,m-5,h+16,m-34,h+8,m-30,h+24,m-30,h+16,m-30,h+16,m-25,h+10,m-25,h+22,m-25})
end
zOo[26]=function(b,j,Z)local f,g=w.at(b,j)
if w.stageOf(g)==1 then return d(-1472)end
if w.stageOf(g)==2 then return d(-1473)end
local cA=h6(b,j)local m=h1(b,j,cA)if cA then return m>0 and d(-1474)..a.money(m)..d(-818)or d(-1475)end
if w.condOf(g)<3 then return d(-1476)end
if m>0 then return d(-1477)..a.money(m)..d(-1478)end
local r=dF(b,j,Z,false,f)if r and r>0 then return d(-1479)end
return d(-1480)end
zOo[27]=function(b,j,Z,bP)local f,g=w.at(b,j)local a2=w.condOf(g)if a2<3 then return 0 end
local fO=(af.cost(f)+Z.inv)//500
local m=x3(b,Z,fO,bP==1)return m*(70+a2*3)//100
end
end
do
local B2,E,EU,J,a,af,cN,d,dn,je,m_,nD,pK,rL,sD,w=Sim.coldEnv[6426]()
zOo[28]=function(q)
if q.build==a.ver then return end
for C,u in ipairs(q.diary or{})do
if type(u[3])=='table'then u[3]=type(u[4])=='string'and u[4]or''end
if type(u[4])=='table'then u[4]=u[3]end
end
end
zOo[29]=function()local c=a.st.hero;return a.W.natOf(a.st.towns[c and c.town or 1])end
zOo[30]=function(b,j)local m=EU(b,j)if m>0 and je()and je()[1]then
local f=w.at(b,j)if f and f.cap>0 and cN.active('influx',b.id)then m=m*11//10
elseif f and f.cap==0 then
if cN.active('panic',b.id)or cN.active('crisis',b.id)or cN.active('revolt',b.id)then m=m*4//5 end
if cN.active('air',b.id)or cN.active('television',b.id)or af.retail(f)and cN.active('motors',b.id)then m=m*11//10 end
end
end
if m>0 and je()and cN.active('fair',b.id)then
local f=w.at(b,j)if f and f.cap==0 then m=m*13//10 end
end
return m
end
zOo[31]=function(i,b)local q=a.st
local fw
for C,u in ipairs(E.leads(b,5))do
local p,ar=q.towns[u.id],u.best
i[#i+1]={2,'J',u.id,w.kindOf(p.plots[ar.plot]),ar.tier,a.Work.weekPay(q.hero,{town=p.id,plot=ar.plot,tier=ar.tier}),u.n,0,u.mins,ar.plot}end
for C,l in ipairs(J.roadsOf(b.id))do
local z=l[1]==b.id and l[2]or l[1]local p=q.towns[z]local r,C,B=w.labour(p)
if not fw and r-B>r//10 then fw=z end
end
if fw then i[#i+1]={2,'D',fw}end
local Ak,ae=J.nearest(b.id,'study3')if Ak and not w.has(b,'study3')then i[#i+1]={2,'U',Ak,ae.mins}end
for C,u in ipairs(i)do
if u[2]=='G'then
local cd,k9,fK=1,1,0
for z,p in ipairs(q.towns)do
local g=w.pop(p)fK=fK+g
if g>w.pop(q.towns[cd])then cd=z end
if g<w.pop(q.towns[k9])then k9=z end
end
if u[3]==1 then u[4],u[5]=cd,w.pop(q.towns[cd])elseif u[3]==2 then u[4],u[5]=k9,w.pop(q.towns[k9])elseif u[3]==3 then u[5]=fK end
end
end
end
zOo[32]=function(c,b)local aT,k=dn(),sD(b)local ex={n=k,a=pK(k,b),ad=(a.hash(a.st.seed,7,3)%nD.n+k)%nD.n+1,c=b.id}B2(ex.a,b)for C,l in ipairs(a.st.reports or{})do
if m_(l.day)+1==k then table.insert(ex.a,1,{1,'local',l})end
end
aT.iss[#aT.iss+1]=ex
table.sort(aT.iss,function(h,m)return h.n<m.n end)while#aT.iss>rL do table.remove(aT.iss,1)end
cN.view=k
c.paper=a.st.day//7
return d(-1889)
end
end
do
local AO,B4,Bb,E,Fl,G,J,L,N,Q,T,U,V,_,a,af,ak,bD,cZ,cp,d,eb,f9,gy,js,l1,nr,qo,rY,s,sS,tP,vt,w,wb,xd=Sim.coldEnv[6427]()
zOo[33]=function(g)return g.tr or a.hash(g.n or 1,g.s or 1,(g.f and 1 or 2)+(g.name and#g.name[1]or 0),29)%6+1 end
zOo[34]=function(g)local l=a.hash(a.st.seed,a.st.day,(g.n or 1)*31+(g.s or 1),77)%10+1;return l<=3 and 1 or l<=7 and 2 or l<=8 and 3 or 4 end
zOo[35]=function(g)local i=_.pairs(g);return(G(i):match('^%S+'))or''end
zOo[36]=function(i)return _.pairs(eb(i)or{f=i.pf,n=i.pn,s=i.ps})end
zOo[37]=function(g)if g.town~=a.st.hero.town then return d(-728)end end
zOo[38]=function(b,R)for z in R:gmatch('%a+')do if w.count(b,z)>0 then return a.T(af.list[af.by[z]].name)end end
end
zOo[39]=function(g)local c,b=a.st.hero,a.st.towns[g.town]local r,C,B=w.labour(b)local A,bE,bg,ig,S,yl=a.month(),w.pop(b),g.age,g.rel,c.job,a.st.min
local h={h=c,t=b,m=A,winter=A==12 or A<=2,summer=A>=6 and A<=8,autumn=A>=9 and A<=11,spring=A>=3 and A<=5,
hot=A==7 or A==8,evening=yl>=720,morning=yl<300,job=S and true,idle=not S,mayor=c.mayor==b.id,ill=c.ill and true,tired=c.energy<30,rich=c.cash>=800*Q,poor=c.cash<12*Q,plant=f9(b,'plant factory mine')and true,small=bE<150,large=bE>=1500,crisis=r-B>r//10,boom=B>r,
old=bg>=50,young=bg<32,friend=ig>=55,new=ig<15,warm=ig>=30,jail=c.traits and c.traits.record,elder=E.age()>=55,modern=a.year()>=1990,past=a.year()<1960,colleague=S and S.town==g.town and S.plot==g.work}h.cold=h.winter
for C,p in ipairs(c.pp)do if p.mate then h.family=true end end
h.alone=not h.family
local x=a.st.fam
h.kids=x and type(x.kids)=='table'and#x.kids>0
for j=1,#b.plots do
local p=b.plots[j]if p&63>0 and w.ownerOf(p)==2 and af.list[p&63].jobs>0 then h.boss=true;break end
end
return h
end
zOo[40]=function(b)local y=a.Civic and a.Civic.mayor and a.Civic.mayor(b)
if type(y)=='table'then y=(y.n or y.name)and _.name(y)or G(y)end
if type(y)~='string'or y==''then y=_.name({f=false,n=a.hash(a.st.seed,b.id,5)%12+1,s=a.hash(a.st.seed,b.id,6)%16+1})end
return(y:match('%S+$'))end
zOo[41]=function(y,g)local n=type(y)=='table'and cp(G(y))or y
local c,b=a.st.hero,a.st.towns[g.town]if n:find('{o}',1,true)then
local R={}for C,p in ipairs(c.pp)do if p~=g and p.town==g.town then R[#R+1]=p end end
local D=R[1]and R[a.hash(a.st.day,#n,g.n or 1)%#R+1]U.other=D
local ah=D and xd(D)or d(-2498)
n=n:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,e)return'{o} '..(D and D.f and e or i)end):gsub('{o}',function()return ah end)end
n=n:gsub('{(%a)}',function(o)if o=='h'then return(E.name():match('^%S+'))elseif o=='n'then return _.name(g)elseif o=='c'then return w.name(b)
elseif o=='m'then return qo(b)elseif o=='r'then return g.work>0 and w.isOpen(b,g.work)and a.T(w.at(b,g.work).name)or d(-919)elseif o=='p'then return f9(b,'plant factory mine')or''elseif o=='w'then
local l=J.roadsOf(b.id)local p=l[1]and l[a.hash(a.st.day,g.s or 1,3)%#l+1]
return p and w.name(a.st.towns[p[1]==b.id and p[2]or p[1]])or d(-2499)end
end)return(n:gsub('{([^{}|]*)|([^{}|]*)}',g.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',c.sex==2 and'%2'or'%1'))end
zOo[42]=function(d2,z,g,h,cV)
local bI=z and js().seen
local cO,dj={},{}for j,p in ipairs(d2)do
local o2=type(p[1])=='table'local o,kd=o2 and p[2],o2 and p[3]if not(o and not h[o])and not(kd and kd~=cV)then
local ax=false
if bI then for C,n in ipairs(bI)do if n==z*100+j then ax=true;break end end end
dj[#dj+1]=j
if not ax then cO[#cO+1]=j;if o or kd then cO[#cO+1]=j end end
end
end
local P=#cO>0 and cO or dj
if#P==0 then return''end
local j=P[bI and a.rnd(#P)or a.hash(a.st.day,g.n or 1,g.s or 1,g.rel)%#P+1]if bI then
bI[#bI+1]=z*100+j
if#bI>60 then table.remove(bI,1)end
end
local p=d2[j]return cZ(type(p[1])=='table'and p[1]or p,g)end
zOo[43]=function(g,h)local c,b=h.h,h.t
local P={}if c.ill then P[#P+1]=d(-2500)end
if c.mood<40 then P[#P+1]=d(-2501)end
if c.energy<30 then P[#P+1]=d(-2502)end
if not a.Hero.works(c)then P[#P+1]=d(-2503)end
if h.m>=9 and(c.dress or 0)==0 then P[#P+1]=d(-2504)end
if not c.home then P[#P+1]=d(-2505)end
if c.cash>600*Q and not h.boss then P[#P+1]=d(-2506)end
if c.job and not c.hasRec then P[#P+1]=d(-2507)end
local bx=E.rumour(b)if not bx then local l=J.roadsOf(b.id)[1];bx=l and a.st.towns[l[1]==b.id and l[2]or l[1]]end
if bx then
local aA,hz=a.money(E.pay(bx,1)),f9(bx,'plant factory mine sawmill workshop')P[#P+1]=hz and a.F(d(-2508),w.name(bx),aA,a.lower(hz))
or a.F(d(-2509),w.name(bx),aA)end
if#P==0 then return d(-2098)end
return P[a.rnd(#P)]end
zOo[44]=function(g)return 35+(g.rel>=55 and 10 or 0)+(nr(g)==2 and 10 or 0)end
zOo[45]=function(g)U.p,U.ru,U.said,U.note,U.ask,U.mode,U.other=g,a.ru,nil,nil,nil,nil,nil
U.line=bD(ak:get('hello'),nil,g,wb(g))if(g.rel or 0)<40 and not g.kin then
for C,P in ipairs(ak:get('look'))do if a.Self.is(P[1])then U.said=cZ(P[2],g);break end end
end
end
zOo[46]=function(an,g)local c,b=a.st.hero,a.st.towns[g.town]a.Self.apply(an,{as={satiety='food',craft='_'},why='tired',town=b,who=g,pay='gift'})if an.craft and c.skill<30 then c.skill=c.skill+1 end
end
zOo[47]=function(g,h)local bI,P=js().seen,{}
for j=1,22 do
local o=AO[j]if not o or h[o]then
local ax=false
for C,n in ipairs(bI)do ax=ax or n==2000+j end
if not ax then P[#P+1]=j end
end
end
if#P==0 then return end
local j=P[a.rnd(#P)]bI[#bI+1]=2000+j
if#bI>60 then table.remove(bI,1)end
U.ask,U.askText=j,cZ(ak:get('ask'..j)[1],g)
end
zOo[48]=function(g,eZ)local q=a.st
local c5=g.last~=q.day
local hR=g.rel
local aa,aL=T.run(T.by[c5 and'talk'or'chat'],nil,g)a.said=nil
U.said,U.note,U.ask,U.other=nil,nil,nil,nil
if not aa then U.line=aL;return false end
local b0=g.rel-hR
g.rel=hR
local cV,jr=nr(g),tP(g)local ey=Bb[eZ]:byte(cV)-48
if g.topic==eZ and ey>0 then ey=ey-1 end
g.topic=eZ
if eZ=='complain'and jr==4 then ey=3 elseif jr==4 and ey>1 then ey=ey-1 elseif jr==1 and ey==1 then ey=2 end
local aI,da=ey==0 and-2 or 1+ey*3,5
local h=wb(g)if eZ=='joke'then
local p7=a.rnd(100)<=50+E.q(5)*6+ey*9
U.said=bD(ak:get('joke'),7,g,h)U.line=bD(ak:get(p7 and'laugh'or'silence'),p7 and 8 or 9,g,h)aI=p7 and 6+ey*2 or(jr==4 or ey==1)and-2 or 1
da=p7 and 10 or-3
elseif eZ=='life'then
local k=g.known or 0
if k<5 and hR>=rY[k+1]and(ey>0 or hR>=25)then
local gO=ak:get('life'..k+1)g.known=k+1
U.line=cZ(gO[a.hash(g.n or 1,g.s or 1,40+k)%#gO+1],g)aI=9
elseif k>=5 then U.line=d(-2519);aI=4
else U.line=bD(ak:get('bad').life,15,g,h);aI=k==0 and 1 or 2 end
da=4
elseif eZ=='advice'then U.line=B4(g,h);da=3
elseif ey==0 then U.line=bD(ak:get('bad')[eZ],vt[eZ]+8,g,h);da=-1
else
U.line=bD(ak:get(eZ),vt[eZ],g,h,cV)if eZ=='complain'then da=6 end
end
E.fx({mood=c5 and da-4 or da>0 and da//2 or da})if aI<0 then g.rel=V(hR+aI,0,100)elseif c5 then g.rel=V(hR+N(1,(aI+b0-4)*a.Self.lean()//100),0,100)else U.note=d(-2520)end
if eZ=='gossip'and ey>0 and U.other and a.rnd(8)==1 then
local D=U.other
D.rel=N(0,D.rel-3)U.said=a.F(d(-2521),xd(D))end
U.other=nil
if a.rnd(5)<=2 and g.askDay~=q.day then g.askDay=q.day;Fl(g,h)end
return true
end
zOo[49]=function(g,f)local p=U.ask and ak:get('ask'..U.ask)local i=p and p[2][f]if not i then return false end
local c,an=a.st.hero,i[4]if an and(an.cash or 0)<0 and c.cash<-an.cash*Q then U.note=d(-226);return false end
local k,cV=i[2],tostring(nr(g))if i[5]and i[5]:find(cV,1,true)then k=k+3 end
if i[6]and i[6]:find(cV,1,true)then k=k-4 end
g.rel=V(g.rel+k,0,100)if an then sS(an,g)end
U.said,U.note,U.ask=nil,nil,nil
U.line=cZ(i[3],g)..' '..a.F(d(-2515),(k>0 and'+'or'')..k)
return true
end
zOo[50]=function(z,g,Ed)local aa,au=T.run(T.by[z],nil,g)a.said=nil
U.said,U.note,U.ask=nil,nil,nil
if a.st.hero.dead then a.forget();s.home('dead');return end
U.line=aa and Ed and G(ak:get('lunch')[a.st.day%4+1])or au
if aa and z=='stay'then a.save();a.said=au;s.home('hero')end
return aa
end
zOo[51]=function(g)return{'img',142,function(t,h,m)local jr=tP(g)s.round(h-8,m,116,132)if a.Face then a.Face.who(t,h-5,m+7,1.1,g,jr==1 and 1 or jr==4 and 2 or nil)end
local bb,bl=h+118,330
local ah=_.name(g)if s.width(ah,22)<=bl then s.bold(bb,m-2,ah,22)else s.bold(bb,m,s.wrap(ah,18,bl)[1],18)end
s.text(bb,m+28,gy.tier(g.rel),18)local k=g.rel..'/100's.text(bb+bl-s.width(k,17),m+29,k,17)t:rect(bb,m+54,bl,12)if g.rel>0 then s.fill(bb+2,m+56,(bl-4)*V(g.rel,0,100)//100,8)end
local aw=(g.kin==1 and d(-2522)or g.kin==2 and d(-2523)or G(ak:get('trait')[nr(g)]))..a.F(d(-2524),g.age)
s.text(bb,m+72,s.wrap(aw,17,bl)[1],17)s.text(bb,m+95,d(-2525)..G(ak:get('mood')[jr]),17)s.text(bb,m+117,a.F(d(-2526),g.known or 0),16)end}end
zOo[52]=function(i)local F={}local al=T.costOf(i,E.town(),0)
if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if i.mins>0 then F[#F+1]=a.span(i.mins)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
zOo[53]=function(e)e[#e+1]={'b',d(-2528),function()U.mode=nil end};return e end
zOo[54]=function(g,i,gW,M,b2)local A=js()A.owed[#A.owed+1]=l1(g,{amt=gW,full=i.amt or gW,due=a.st.day+b2,town=g.town,k=M})end
zOo[55]=function(aN,k)k=L(k,N(0,a.st.towns[aN].folk))if k>0 then a.pay({aN,'folk'},'hero',k,'loan')end
return k
end
end
do
local E,L,N,Q,V,W,a,aO,bz,cE,d,dC,dH,sx,td=Sim.coldEnv[6428]()
zOo[56]=function(k)return a.rnd(100)<=V(k,5,95)end
zOo[57]=function(i)local g=bz(i);if g then g.vq=a.st.day end end
zOo[58]=function(y)local cS,aA,b=dH()if not cS then return 0 end
local k=L(N(2*Q,aA*y//100),N(0,b[cS[2]]))if k>0 then a.pay(cS,'hero',k,'bonus')end
return k
end
zOo[59]=function(y)local cS,aA=dH()if not cS then return 0 end
local k=L(W().cash,N(2*Q,aA*y//100))if k>0 then a.pay('hero',cS,k,'fine')end
return k
end
zOo[60]=function(i)a.pay('hero','world',25*Q,'scene')if dC(42+E.q(4)*8)then
a.pay('world','hero',160*Q,'scene')return aO(d(-3332),i)..'\n'..td({fame=5},i)
end
return d(-3333)end
zOo[61]=function()a.pay('hero','world',2*Q,'scene')local l=a.rnd(1000)local k=l<=2 and 1000 or l<=30 and 60 or l<=180 and 5 or 0
if k>0 then a.pay('world','hero',k*Q,'scene')end
return k==0 and d(-3334)or k>=1000 and d(-3335)..' (+'..a.money(k*Q)..')'or d(-3336)..a.money(k*Q)..'.'
end
zOo[62]=function(i)return cE({cash=3+W().skill//5+a.rnd(4),energy=-16,fame=3},i,d(-3337))end
zOo[63]=function(q)local c=q.hero
if c and c.houseGap then
local v=sx(q)if c.houseGap>=v.h then v.h,v.hl=c.houseGap,c.houseLast end
c.houseGap,c.houseLast=nil,nil
end
local v=q.days
if v and v.hl then v.hl=v.hl:gsub('^h_','house_')end
for C,u in ipairs(q.scenes or{})do
if u.id=='day'and u.a and u.a.id and u.a.id:sub(1,2)=='h_'then
u.id,u.a='house_'..u.a.id:sub(3),{}end
end
end
end
do
local AC,CJ,E,G,GS,L,N,Q,V,W,_,a,aM,aO,af,ag,am,c5,cO,cp,d,dP,dy,fP,fU,fc,fu,g6,gh,gp,iM,iO,j8,kM,kR,l0,ll,nW,nm,op,pG,q8,s,tH,tK,tV,uX,u_,w,wN,xR,zZz=Sim.coldEnv[6429]()
zOo[64]=function(f)return(a.st.day-f.b)//336 end
zOo[65]=function(g)return _.name(g):match('^%S+')end
zOo[66]=function(f)fU.f,fU.n=f.f,f.n;return c5(fU)end
zOo[67]=function(f)fU.f,fU.n=f.f,f.n;return(_.pairs(fU))end
zOo[68]=function(k)return(k>0 and'+'or'')..k end
zOo[69]=function(b,l)local R={}for j=1,#b.plots do if w.isOpen(b,j)and w.at(b,j).jobs>0 then R[#R+1]=j end end
return#R>0 and R[l%#R+1]or 0
end
zOo[70]=function(b,fl)local a1=a.Towns
if not(a1 and a1.ntax)then return fl end
return fl-fl*a1.tax(b)//100-(a1.stateAcc(b)and fl*a1.ntax(b)//100 or 0)
end
zOo[71]=function(b,bn,fl)if fl<=0 or not w.isOpen(b,bn)then return 0 end
local bk=w.at(b,bn).pub and'gov'or'biz'if b[bk]<fl then return 0 end
a.pay({b.id,bk},'hero',fl,'family')local a1=a.Towns
if a1 and a1.ntax then
a.pay('hero',{b.id,'gov'},fl*a1.tax(b)//100,'tax')
local fF=a1.stateAcc(b)if fF then a.pay('hero',fF,fl*a1.ntax(b)//100,'state')end
end
return tV(b,fl)end
zOo[72]=function(c,f)local i=fc(f)if f.away or i<16 or f.sch or(f.edu or 1)>=3 and i<=21 then f.work=nil;return 0 end
local b=a.st.towns[c.home and c.home.town or c.town]
if not(f.work and f.wt==b.id and w.isOpen(b,f.work))then f.work,f.wt=u_(b,f.b+a.st.day//336),b.id end
if f.work==0 then f.work=nil;return 0 end
return w.wage(b,af.tier[(f.lv or 0)>=50 and 2 or 1].pay)end
zOo[73]=function(k)if W().cash<k then return a.F(d(-256),a.money(k))end end
zOo[74]=function(k,aN,e1)local aj=dy(k)if aj then a.note(aj);return false end
a.pay('hero',{aN or W().town,e1 and'gov'or'biz'},k,'family')return true
end
zOo[75]=function(k)local b=E.town()a.pay(b.folk>=k and{b.id,'folk'}or'world','hero',k,'family')
end
zOo[76]=function(aG)local q=a.st
if q.min+aG>a.DAY then return d(-466)end
end
zOo[77]=function(g)if not g.look then g.look=a.Face.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
return g.look
end
zOo[78]=function(f)if not f.look then
local c,lj=W(),a.Face
local cf=f.n*131+f.b%9973+(f.f and 7 or 0)local o=lj.parse(lj.random(f.f and 2 or 1,cf))if not f.ad then
local i=lj.parse(c.look or lj.random(c.sex,5+(c.n or 1)))local p=fP()local e=p and lj.parse(tH(p))or lj.parse(lj.random(f.f and 2 or 1,cf+5))
for C,B in ipairs{1,3,4,5,6,7,11}do o[B]=a.hash(cf,60+B)%2==0 and i[B]or e[B]end
end
o[8],o[10]=1,1
f.look=table.concat(o,'.')end
return f.look
end
zOo[79]=function(g)local F={}for B=1,6 do F[B]=2+a.hash(g.n or 1,g.s or 1,B,5)%5 end
return F
end
zOo[80]=function(f)if not f.st then
local i=W().stats or{}
local p=not f.ad and fP()local e=p and tK(p)local cf=f.n*31+f.b%997
f.st={}for B=1,6 do
local b4=f.ad and 2+a.hash(cf,B,4)%5 or i[B]or 4
local jw=e and e[B]or 2+a.hash(cf,B,3)%5
f.st[B]=V((b4+jw+1)//2+a.hash(cf,B,7)%3-1,1,7)end
f.ch=a.hash(cf,11)%6+1
end
f.up=f.up or{0,0,0,0,0,0}return f
end
zOo[81]=function(f,B)cO(f);if f.st[B]<7 and f.up[B]<2 then f.st[B],f.up[B]=f.st[B]+1,f.up[B]+1;return true end end
zOo[82]=function(i)local x=a.st.fam;return x and x.kids[i.k or 0]end
zOo[83]=function(i,k)local f=gh(i);if f then f.bond=V(f.bond+k,0,100)end end
zOo[84]=function(B,aI)return a.rnd(100)<=aI+30+E.q(B)*8 end
zOo[85]=function(i)if i.who then return c5(i.who)end
if i.k then local f=gh(i);return f and iM(f)or''end
if i.nm then fU.f,fU.n=i.f,i.nm;return c5(fU)end
if i.kin then return i.kin==1 and d(-3346)or d(-2523)end
if i.p then local p=fP();return p and c5(p)or''end
return''end
zOo[86]=function(h)return(tostring(h or''):gsub('%%','%%%%'))end
zOo[87]=function(y,i)local n=type(y)=='table'and cp(G(y))or y
local k=iO(i)local dI,bk=nW(k,i.f)local b=a.st.towns[i.c or W().town]n=n:gsub('{n}',l0(k)):gsub('{g}',l0(dI)):gsub('{v}',l0(bk)):gsub('{c}',b and l0(w.name(b))or'?'):gsub('{m}',l0(i.v and a.money(i.v)or i.m))
if a.ru and i.kin then
for C,f in ipairs{'Отец','Мама','Отца','Маму','Мамы'}do n=n:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(e)return e..a.lower(f)end)end
end
n=n:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(n:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))
end
zOo[88]=function(an,i,e4)local c=W()if an.cash and an.cash<0 and not gp(-an.cash*Q,i.c)then return false end
if an.cash and an.cash>0 then kR(an.cash*Q)end
a.Self.apply(an,{as={cash='_',craft='_'}})if an.love then
local p=fP()if p then p.love=V(p.love+an.love,0,100);e4[#e4+1]=d(-3347)..nm(an.love)..'.'end
end
local f=gh(i)if f then
if an.bond then f.bond=V(f.bond+an.bond,0,100);e4[#e4+1]=iM(f)..d(-3348)..nm(an.bond)..'.'end
if an.kidedu then f.edu=N(f.edu or 1,an.kidedu)end
if an.away then f.away,f.sch,f.tut=true,nil,nil end
end
if an.craft and c.skill<60 then c.skill=L(60,c.skill+an.craft[2])end
return true
end
zOo[89]=function(cr,i)local o=cr.cost;if type(o)=='function'then o=o(i)end;return o end
zOo[90]=function(b,h,m3,v)v=v or{}local D={}for j,cr in ipairs(m3)do
local hY,cn,iF=cr[2],cr[3],cr[4]
if type(cn)=='table'and cn[1]==nil then iF,cn=cn,nil end
if type(hY)=='table'and hY[1]~=nil then cn,hY=hY,nil end
D[j]={function(i)local n=type(cr[1])=='function'and cr[1](i)or aO(cr[1],i)local o=cr.shown and kM(cr,i)return o and n..' · '..a.money(o)or n
end,function(i)local c,e4=W(),{}local o=kM(cr,i)if o and not gp(o,i.c,cr.gov)then return false end
local F
if type(hY)=='function'then
F=hY(c,i,e4)if F==false then return false end
elseif hY and not dP(hY,i,e4)then return false end
if iF then dP(iF,i,e4)end
F=F or cn
local n=F and aO(F,i)or''if#e4>0 then n=n..' '..table.concat(e4,' ')end
if not v.quiet and not G(b):find('{',1,true)then a.news({'{1}.','{1}.'},0,b)end
return n
end,can=function(i)local o=kM(cr,i)or type(hY)=='table'and hY.cash and hY.cash<0 and-hY.cash*Q
return cr.can and cr.can(i)or o and dy(o)or nil
end}end
return{t=function(i)return aO(b,i)end,x=function(i)return aO(h,i)end,o=D,who=v.who}end
zOo[91]=function(g,I)if zZz.wR1~=g then zZz.wR1,zZz.wL0=g,pG(g[1]())end
return zZz.wL0[I]end
zOo[92]=function(z,i)for C,u in ipairs(a.st.scenes or{})do if u.id==z and(not i or u.a.k==i.k and u.a.kin==i.kin)then return true end end
end
zOo[93]=function(z,i)
z='f_'..z
if GS(z,i)then return false end
return am.push(z,i)end
zOo[94]=function(i)local f,c=gh(i),W()return f and{look=op(f),age=fc(f),f=f.f,n=f.n,s=c.s or c.fam or 1}
end
zOo[95]=function(bB)local q,x,p=a.st,ag(),fP()if not p then return end
a.news(bB,0,_.pairs(p))p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
p.ex=true
p.rel=L(p.rel,25)x.m,x.want=nil,nil
if p.f then x.due=nil end
local co=q.scenes
if co then for j=#co,2,-1 do if co[j].a.p then table.remove(co,j)end end end
end
zOo[96]=function(g)return 40+g.rel//2+E.q(5)*6-((W().traits or{}).scar and 8 or 0)end
zOo[97]=function(g)local bg=E.age()return not fP()and not(g.kin or g.sibling or g.wed)and g.rel>=45 and bg>=18 and g.age>=17 and math.abs(g.age-bg)<=20
end
zOo[98]=function(g)local q,c=a.st,W()if not fu.canCourt(g)or not gp(4*Q)then return end
q.min=q.min+120
g.last=q.day
if a.rnd(100)>wN(g)then
g.rel=V(g.rel-4,0,100)E.fx({mood=-6})a.note(aO({'0qL','0qL'},{who=g,f=g.f}))
return
end
g.mate,g.love,g.seen=1,35,q.day
if g.rel<50 then g.rel=50 end
tH(g)ag().m=true
a.news({'0qM','0qM'},0,_.pairs(g))aM('love_first',{p=1,f=g.f})a.save()end
zOo[99]=function(e,g)
if g.mate then e[#e+1]={'b',d(-973),s.link('family')};return end
if not fu.canCourt(g)then return end
local c=W()local aj=g.town~=c.town and d(-728)or g.last==a.st.day and d(-730)
or q8(120)or dy(4*Q)local aY=wN(g)e[#e+1]={'s',aY>=85 and d(-3351)or aY>=65 and d(-3352)
or d(-3353)}e[#e+1]={'b',d(-3354),function()CJ(g)end,a.span(120)..' · '..a.money(4*Q),aj or nil}
end
zOo[100]=function(ea,aW)local x=ag()for j=0,11 do
local k,ff=(aW+j-1)%12+1,false
for C,f in ipairs(x.kids)do ff=ff or(f.n==k and(f.f and true or false)==(ea and true or false))end
if not ff then return k end
end
return(aW-1)%12+1
end
zOo[101]=function(ea,dq,k,B3)local q,x=a.st,ag()local f={n=k,f=ea and true or false,b=q.day-dq*336,bond=dq>0 and 35 or 60,done=dq,edu=1,ad=B3 or nil}x.kids[#x.kids+1]=f
x.due,x.want=nil,nil
op(f);cO(f)a.news({'0qR','0qR'},0,xR(f))
return f
end
zOo[102]=function(i,ev)local g=j8(i.kin)if g then g.sick=a.rnd(100)>ev or nil end
end
zOo[103]=function()if not w.has(E.town(),'medicine')then return d(-461)end
end
zOo[104]=function()return{'0qS','0qS'},{'0qT','0qT'},{
{{'0qU','0qU'},{love=8,mood=14,stress=-10},{'0qV','0qV'}},{{'0qW','0qW'},{love=12,stress=-6},{'0qX','0qX'}},
{{'0qY','0qY'},{love=10,mood=16},{'0qZ','0qZ'}}},ll end
zOo[105]=function(De)return function(c,i,e4)local p=fP()
if not p then return end
p.mate=3
a.Archive.keep(3,p)a.news({'0qa','0qa'},0,_.pairs(p))if De then
for C,o in ipairs(c.pp)do if o.town==c.town and o~=p then o.rel=V(o.rel+6,0,100)end end
dP({mood=25,stress=-20,fame=10,love=18},i,e4)
else dP({mood=18,stress=-12,love=14},i,e4)end
end
end
zOo[106]=function()return{'0qb','0qb'},{'0qc','0qc'},{
{{'0qd','0qd'},AC(true),{'0qe','0qe'},cost=40*Q},
{{'0qf','0qf'},AC(false),{'0qg','0qg'},cost=5*Q,gov=true},
{{'0qh','0qh'},{love=-8},{'0qi','0qi'}}},{who=uX,quiet=true}end
zOo[107]=function()return{'0qj','0qj'},{'0qk','0qk'},{
{{'0ql','0ql'},{love=7,stress=4,craft={11,1}},{'0qm','0qm'}},{{'0qn','0qn'},{cash=-10,love=10},{'0qo','0qo'}},
{{'0qp','0qp'},{love=-14,stress=-4,mood=-8},{'0qq','0qq'}}},ll end
zOo[108]=function()return{'0qr','0qr'},{'0qs','0qs'},{
{{'0qt','0qt'},{love=14,stress=-10,energy=10},{'0qu','0qu'}},{{'0qv','0qv'},{love=2,stress=3},{'0qw','0qw'}},
{{'0qx','0qx'},{love=-12,mood=-5},{'0qy','0qy'}}},ll end
zOo[109]=function()return{'0qz','0qz'},{'0q+','0q+'},{
{{'0q-','0q-'},{love=12},{'0r0','0r0'},cost=9*Q,gov=true},{{'0r1','0r1'},{energy=-28,stress=8,love=15,craft={12,1}},{'0r2','0r2'}},
{{'0r3','0r3'},{love=-15,mood=-6},{'0r4','0r4'}}},ll end
zOo[110]=function()return{'0r5','0r5'},{'0r6','0r6'},{
{{'0r7','0r7'},function(c,i,e4)a.pay('world','hero',26*Q,'family');dP({love=4,stress=8},i,e4)end,{'0r8','0r8'}},
{{'0r9','0r9'},{love=8,mood=6},{'0rA','0rA'}},{{'0rB','0rB'},function(c,i,e4)a.pay('world','hero',14*Q,'family');dP({love=-7},i,e4)end,{'0rC','0rC'}}},ll end
zOo[111]=function()return{'0rD','0rD'},{'0rE','0rE'},{
{{'0rF','0rF'},{cash=-7,love=14,mood=10},{'0rG','0rG'}},{{'0rH','0rH'},{love=5,mood=4},{'0rI','0rI'}},
{{'0rJ','0rJ'},{love=-6,mood=3},{'0rK','0rK'}}},ll end
zOo[112]=function()return{'0rL','0rL'},{'0rM','0rM'},{
{{'0rN','0rN'},function(c,i)local p=fP()if p and a.rnd(100)<=60+E.q(5)*8 then p.love=32;p.seen=a.st.day;return{'0rO','0rO'}end
local n=aO({'0rP','0rP'},i)g6({'0rQ','0rQ'});E.fx({mood=-34})
return n
end},{{'0rR','0rR'},function(c,i)g6({'0rS','0rS'});E.fx({mood=-15})return{'0rT','0rT'}
end}},{who=uX,quiet=true}end
end
Sim.ov=zOo error('',0)
