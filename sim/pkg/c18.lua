local zOo={}
do
local G,a,aP,cY,d,fM,q6,s,tE=Sim.coldEnv[4667]()
zOo[1]=function(v)return{v.clean,v.care,v.safe}end
zOo[2]=function(z)local b=a.st.towns[z]or aP.town()
local e={{'h',G.name(b)},{'s',d(-11442)},{'r',d(-11443),table.concat(q6(a.Civic.scales(b)),' / ')},{'r',d(-11444),tostring(G.pop(b))}}
local R=b.chron or{}for j=#R,1,-1 do
local l=R[j]e[#e+1]={'t',cY(l)..' · '..a.Civic.projectName(l.id)..' · '..l.who}if l.cost then e[#e+1]={'r',d(-11445),a.money(l.cost)}end
e[#e+1]={'r',d(-11446),table.concat(l.base,' / ')}
e[#e+1]={'r',d(-11447),table.concat(l.after,' / ')}if l.follow then
e[#e+1]={'r',l.elapsed..d(-11448),table.concat(l.follow,' / ')}e[#e+1]={'r',d(-11444),l.pop..' → '..l.people}end
end
for C,l in ipairs(a.st.sites or{})do
if l.town==b.id and l.kind then e[#e+1]={'t',cY(l)..' · '..l.who..' · '..a.T(a.K.list[a.K.by[l.kind]].name)..' №'..l.plot}end
end
if#e==4 then e[#e+1]={'s',d(-11449)}end
e[#e+1]={'b',d(-845),s.link('compare')}
return e
end
zOo[7]=function(f)return a.T(aP.CAUSE[f]or aP.CAUSE.ill)end
zOo[8]=function()local c=a.st.hero
local v,u=c.dead,c.exposure or{}local e={{'h',aP.name(c)},{'r',d(-1048),a.T(tE[a.st.level or 2])},{'r',d(-11429),tostring(v and v.age or aP.age())},{'r',d(-11430),tostring(c.shifts)}}
if v then
e[#e+1]={'t',d(-11431)..' '..fM(v.cause)}if v.note then e[#e+1]={'s',a.T(v.note)}end
for f,i in pairs(c.ail or{})do
e[#e+1]={'r',a.cap(fM(f)),d(-11432)..' '..i.s}end
end
e[#e+1]={'s',d(-11433)}for j,f in ipairs({'ill','street','hungry','low'})do
e[#e+1]={'r',a.T(({{'2og','2og'},{'2oh','2oh'},{'2oi','2oi'},{'2oj','2oj'}})[j]),tostring(u[f]or 0)}
end
local R={}for f,k in pairs(c.damage or{})do R[#R+1]={f,k}end
table.sort(R,function(i,e)return i[2]>e[2]end)for C,l in ipairs(R)do e[#e+1]={'r',a.cap(fM(l[1])),'-'..l[2]}end
e[#e+1]={'b',d(-772),s.back}return e
end
end
do
local d,eO=Sim.coldEnv[4624]()
zOo[3]=function()local e={{'h',d(-784)},{'t',d(-785)}}
for P in eO.text():gmatch('[^\n]+')do e[#e+1]={'s',P}end
return e
end
end
do
local E,G,_,a,ak,cO,d,dc,dk,fT,k3,kZ,mh,ql,rj,s,sX,tT,w=Sim.coldEnv[4651]()
zOo[4]=function()local q=a.st
local cA=q and q.hero and not q.hero.dead
return{{'h',d(-9032)},{'b',d(-9006),dk('slots')},
{'b',d(-9033),ql(1)},{'b',d(-9029),dk('help')},{'b',d(-9034),function()a.setLang(not a.ru)end},{'b',d(-784),dk('log')},
{'b',d(-9035),dk('creator')},{'b',d(-9036),function()if not cA or a.save()then s.home('start')end end},{'b',d(-9037),function()if cA and not a.save()then return end
a.note(d(-9038))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-9039)..q.seed or'')..' · '..a.memKB()..' KB'}}end
zOo[9]=function()local q=a.st
local c=q and q.hero
local v=c and c.dead
if not v then return{}end
return{{'img',684,function(t,C,m)local H,vQ=dc(),a.Ties
local D,b,cY,k=ak:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,m,d(-8965),28,true)t:line(10,m+36,470,m+36);t:line(10,m+39,470,m+39);t:line(10,m+65,470,m+65);t:line(10,m+572,470,m+572)
s.mid(0,480,m+43,w.name(b)..' · '..cY..d(-8966),16)local n=G(D[(cY+v.age)%2+1])s.mid(0,480,m+74,n,s.width(n,26)<=440 and 26 or 20,true)local bF=m+114
t:rect(14,bF,152,166);t:rect(17,bF+3,146,160)a.Face.hero(t,20,bF+5,1.38)
s.bold(180,bF,cO(E.name(),22,284),22)s.text(180,bF+30,(cY-v.age)..' — '..cY,19)k3(sX(v.cause,w.pair(b),tT(b),v.age)..'.',180,bF+58,284,18,3)s.text(180,bF+134,d(-8967)..(v.came or 1)..d(-8968),18)
bF=k3(G(D[3]),16,bF+176,448,18,3)+4
local aa,i,e=pcall(vQ and vQ.words)if not(aa and type(i)=='table')then
for C,g in ipairs(c.pp)do if not g.kin and not g.mate and g.rel>=60 and(not e or g.rel>e.rel)then e=g end end
i=e and d(-8969).._.name(e)..'.'
e=nil
end
for C,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bF=k3(G(p),16,bF,448,18,3)+4 end
for C,u in ipairs(kZ(4))do
if bF<m+500 then s.bold(16,bF,u[1]..'',16);bF=k3(a.L(u[2],u[3]),74,bF,390,16,2)+3 end
end
local aC,ia={},0
for C,g in ipairs(c.pp)do ia=ia+(g.lent or 0)end
if ia>0 then aC[1]=d(-8970)..a.money(ia)end
for C,a3 in ipairs(mh.left)do aC[#aC+1]=a3()end
if aC[1]and bF<m+520 then k3(d(-8971)..table.concat(aC,', ')..'.',16,bF+2,448,17,2)end
s.bold(16,m+582,cO(rj(k),20,350),20);s.bold(376,m+578,k..'/100',28)
for j=0,4 do fT(t,34+j*40,m+636,15,k>=10+j*18)end
if H.dk then s.text(230,m+626,cO(G(ak:get(22)[H.dk][2])..(H.ds==2 and d(-8972)or d(-8973)),17,236),17)end
end}}end
end
do
local Et,a,d,m5,s=Sim.coldEnv[4678]()
zOo[5]=function()local e,q=Et(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-12707),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()end,a.T(m5[q.detail or 2])})end
return e
end
end
do
local G,GH,GI,N,a,aH,ag,bM,cZ,d,hD,iD,rh,rw,s,w,xu=Sim.coldEnv[4641]()
zOo[6]=function()local q,c,r=a.st,a.st.hero,bM()local o=r.trip
local e={{'h',d(-4980)}}if not o then e[2]={'t',d(-4981)};return e end
rh(o)local hv=q.towns[o.c]
e[2]={'s',w.name(hv)..', '..G(aH:get(o.k)[1])..d(-4982)..N(0,o.e-q.day)}e[3]={'img',30,function(t,h,m,hM)s.bold(h,m,d(-4983),19)local bl=280//o.n
for f=1,o.n do
local ba=h+104+(f-1)*bl
if f<=o.p then s.fill(ba,m+4,bl-5,14)else t:rect(ba,m+4,bl-5,14)end
end
s.bold(h+hM-50,m,o.p..'/'..o.n,19)end}local ac=function()local aa,aL=hD(o.h)if iD()then return end
if aa then GI();s.back()elseif aL then a.note(aL)end
end
if not o.on then
e[4]={'t',ag(d(-4984),w.name(hv))}
e[5]={'b',d(-669),function()local aa,aL=hD(o.c);if iD()then return end;rh(o);if not aa and aL then a.note(aL)end end}e[6]={'b',d(-2304),function()r.trip=nil;s.back()end}return e
end
if c.town==o.c then
e[4]={'t',G(aH:get(o.k)[2])..d(-4985)}
for j=1,rw.n do
local i=rw:get(j)if not i[10]or i[10]==o.k then
local ff=o.u[j]e[#e+1]={'s',ff and d(-4986)or i[2]..d(-4987)..i[3]..(i[4]~=0 and d(-4988)..(i[4]>0 and'+'or'')..i[4]or'')..(i[5]>0 and d(-4989)or'')}
e[#e+1]={'b',cZ(G(i[1]),o),function()GH(j)end,nil,ff and''or nil}end
end
else e[4]={'t',c.town==o.h and d(-4990)or d(-4991)}end
local t=xu(o)e[#e+1]={'b',d(-4992)..(t==1 and d(-4993)or t==2 and d(-4994)or t==3 and d(-4995)or d(-4996)),ac,nil,nil}if t<3 and q.day<o.e then e[#e+1]={'s',d(-4997)}end
return e
end
end
do
local AS,Ap,E,L,N,V,W,a,af,cd,d,eR,eS,gp,hk,iU,iq,jf,kj,mo,nn,qX,s,s0,tF,w,wB,wu,zq,zZz=Sim.coldEnv[4644]()
zOo[10]=function()Ap('office')local q,c,o=a.st,W(),eR()local X=o.of
local b=X and q.towns[X.c]if not X or c.town~=X.c then return{{'h',d(-6544)},{'t',d(-6545)}}end
local e={{'h',d(-6546)..w.name(b)},{'s',a.F(d(-6547),a.money(b.gov),X.appr)},iq({d(-6548),d(-6549),d(-770),d(-950)})}
if zZz.b52==1 then
local K=0
for C,dB in ipairs(mo)do
local lO,al=X.b[dB[1]]or 100,tF(b,X,dB)K=K+al
if s0(b,dB)then
e[#e+1]={'slide',a.T(dB[2])..' · '..a.money(al),lO//5+1,31,function(y)y=(y-1)*5
if y==lO then return end
X.b[dB[1]]=y
if y<lO then X.appr=N(0,X.appr-((lO-y)*2+24)//25)end
w.touch(b)end,lO..'%','0%','150%'}else e[#e+1]={'r',a.T(dB[2]),d(-6550)}end
end
e[#e+1]={'slide',d(-6551),X.tax-3,17,function(y)y=y+3
if y==X.tax then return end
if X.tday==q.day then a.note(d(-6552));return end
local v=y-X.tax
X.tax,X.tday=y,q.day
X.appr=V(X.appr-(v>0 and v*2 or v),0,100)a.note(a.F(d(-6553),y,X.appr))end,X.tax..'%','4%','20%'}if a.Towns and a.Towns.ntax then e[#e+1]={'s',a.F(d(-6554),a.Towns.ntax(b))}end
local zY=a.Towns and a.Towns.taxes and a.Towns.taxes(b,X.tax)or kj(b)*X.tax//10
e[#e+1]={'s',a.F(d(-6555),a.money(zY),a.money(K),a.money(zY-K))}
if a.Towns then a.Towns.ledger(e,b)end
local jr=wu(b,X)e[#e+1]={'s',a.F(d(-6556),jr)}
elseif zZz.b52==2 then
for M,f in ipairs(af.list)do
if f.pub and f.from<=a.year()and f.pop<=w.pop(b)*2 and f.need==nil then
local ds,al=w.count(b,f.id),w.cost(b,f)e[#e+1]={'b',a.T(f.name),function()s.go('project',{t=b.id,kinds={f.id},who='gov'})end,(ds>0 and d(-6557)..ds..' · 'or'')..a.money(al),b.gov<al and d(-6558)or nil}
end
end
local c6,nk=0,{}for j,g in ipairs(b.plots)do
if g&63==0 then c6=c6+1
elseif w.ownerOf(g)==0 and w.stageOf(g)~=1 and(w.condOf(g)==0 or w.stageOf(g)==2)and not(a.Hall and a.Hall.razing(b,j))then nk[#nk+1]=j end
end
e[#e+1]={'h',d(-6559)}
e[#e+1]={'s',a.F(d(-6560),c6)}
for C,j in ipairs(nk)do
local f,g=w.at(b,j)local K=w.price(b,j)e[#e+1]={'b',a.T(f.name)..(w.condOf(g)==0 and d(-6561)or d(-6562)),function()s.ask(d(-6563),a.T(f.name)..' · '..a.money(K)..d(-6564),d(-5308),function()
if b.gov<K then return d(-6565)end
a.pay({b.id,'gov'},{b.id,'folk'},K,'land')b.plots[j]=b.plots[j]&~(3<<16)|1<<16
w.touch(b)return d(-6566)
end)end,a.money(K),b.gov<K and d(-6565)or nil}end
e[#e+1]={'s',d(-6567)}
for C,v in ipairs(AS)do
local al=cd(b,v[3])local i=X.acts and X.acts[v[1]]e[#e+1]={'b',a.T(v[2]),function()X.acts=X.acts or{}X.acts[v[1]]={L(4,(i and i[1]or 0)+2),24}a.pay({b.id,'gov'},{b.id,'folk'},al,'works')X.appr=V(X.appr+(v[1]=='safe'and-2 or 4),0,100)
w.touch(b)a.note(a.T(v[2])..' '..iU(b)[v[1]]..'/10 · -'..a.money(al)..d(-6568))end,a.money(al),b.gov<al and d(-6558)or i and i[2]>22 and d(-6569)or nil}
end
e[#e+1]={'g',{d(-6478),function()s.home('place')end},{d(-6570),s.link('city')}}elseif zZz.b52==3 then
e[#e+1]={'bar',d(-6487),X.appr}e[#e+1]={'s',a.F(d(-6571),X.left,a.money(qX(b)),X.terms+1)}
e[#e+1]={'b',d(-6572),function()gp(180);X.meet=q.day;X.appr=L(100,X.appr+4);E.fx({mood=-2})a.note(d(-6573))
end,d(-6574),X.meet and q.day-X.meet<7 and d(-6575)or nn(180)}e[#e+1]={'b',d(-6576),function()gp(120);X.grant=q.day
if a.rnd(100)>45+E.q(5)*6 then a.note(d(-6577));return end
local k=cd(b,120+eS(b)*110)a.pay('world',{b.id,'gov'},k,'grant')a.note(a.F(d(-6578),a.money(k)))
end,d(-6579),X.grant and q.day-X.grant<84 and a.F(d(-6580),84-q.day+X.grant)or nn(120)}e[#e+1]={'b',X.debt>0 and d(-6581)..a.money(X.debt)or d(-6582)..a.money(cd(b,600)),function()
X.debt,X.dw=cd(b,690),cd(b,24)a.pay('world',{b.id,'gov'},cd(b,600),'loan')a.note(a.F(d(-6583),a.money(X.dw)))end,nil,X.debt>0 and a.F(d(-6584),a.money(X.dw or 0))or nil}
e[#e+1]={'g',{d(-6585),function()zZz.gl0=0;s.go('cvsum','steal')end},{d(-6586),s.link('flee')},{d(-6526),function()zZz.gl0=0;s.go('cvsum','gift')end},{d(-6528),s.link('stance')},
{d(-6587),function()hk(d(-6588),d(-6589),d(-6590),function()jf({'1c-','1c-'});s.home('hero')end)end},
{d(-6527),s.link('great')}}e[#e+1]={'s',d(-6592)}else
zq(e,b)
local r,u=w.labour(b)e[#e+1]={'r',d(-953),tostring(w.pop(b))}e[#e+1]={'r',d(-6593),tostring(r-u)}e[#e+1]={'r',d(-6594),tostring(w.scan(b).shops)}wB(e,b)e[#e+1]={'g',{d(-6478),function()s.home('place')end},{d(-6595),s.link('city')}}
end
return e
end
zOo[28]=function(bB,aN,...)if a.Press then a.Press.note('town',bB,aN,...)else a.news(bB,aN,...)end end
end
do
local a,d,s,tZ=Sim.coldEnv[4648]()
zOo[11]=function()local e=tZ()local X=a.st.civ and a.st.civ.of
if X and a.st.hero.town==X.c then table.insert(e,4,{'b',d(-7846),s.link('rules')})end
return e
end
end
do
local a,tZ=Sim.coldEnv[4655]()
zOo[12]=function()local e=tZ()local X=a.st.civ and a.st.civ.of
return e
end
end
do
local G,N,Y,a,ak,br,cG,d,dc,hj,hk,wq=Sim.coldEnv[4652]()
zOo[13]=function(r)return N(a.Body.craft(r.c[1]),a.Body.craft(r.c[2])*8//10)end
zOo[14]=function(cw)local D=dc().o
if cw then local r=ak:get(42+cw);return hk(G(r.t)..'?',G(r.x),d(-9649),9,cw)end
local e={{'h',d(-9650)}}if not D.k then
e[2]={'s',d(-9651)}e[3]={'t',d(-9652)}
for j=1,6 do
local r=ak:get(42+j)local k=hj(r)local wG=G(r.cn[1])..d(-9653)..G(r.cn[2])..': '..k..' / 35'e[#e+1]={'b',G(r.t),cG(14,'opus',j),nil,k<35 and wG or nil}e[#e+1]={'s',G(r.x)..(k<35 and''or' ('..wG..')')}end
return e
end
local r=ak:get(42+D.k)
local q,p0,dX=D.st,D.fin,7-Y()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(t,h,m)for j=1,5 do wq(t,h,m+(j-1)*28,p0 or j<q,G(r.s[j]),j==q and not p0)end end}if p0 then
e[5]={'t',G(r.r[p0])..((D.left or 0)>0 and d(-9654)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-9655),cG(7)}return e
end
e[5]={'bar',d(-4983),N(0,D.pr)}if D.turn then e[6]={'t',d(-9656)}elseif dX>0 then e[6]={'s',d(-9657)..dX}
else
e[6]={'b',d(-9658),cG(11,1)}e[7]={'s',d(-9659)}e[8]={'b',d(-9660),cG(11,2)}e[9]={'s',d(-9661)}
e[10]={'b',d(-9662),cG(11,3),a.money(br(2,6,400))}e[11]={'s',d(-9663)}end
e[#e+1]={'b',D.auto and d(-9646)or d(-9647),cG(8,D)}
return e
end
end
do
local G,L,U,V,a,cp,d,jP,s=Sim.coldEnv[4632]()
zOo[15]=function()return{{'img',10,function(t)s.bold(16,12,d(-974),24);t:line(0,50,480,50);t:line(0,51,480,51)s.text(16,62,d(-1318),18)
local m8=7
local hc=(#jP+m8-1)//m8
U.opage=V(U.opage or 1,1,hc)local i=(U.opage-1)*m8+1
for f=i,L(#jP,i+m8-1)do
local D=jP[f]local m=92+(f-i)*80
local bv=U.origin==f
s.round(8,m,464,74);s.hit(8,m,464,74,function()U.origin=f end)
if bv then t:rect(11,m+3,458,68);t:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(bv and 36 or 20,m+8,G(D.t),21)s.text(20,m+42,cp(G(D.d)),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-780),20)s.hit(8,662,150,48,function()U.opage=(U.opage-2)%hc+1 end)
s.mid(0,480,674,U.opage..' / '..hc,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-781),20)s.hit(322,662,150,48,function()U.opage=U.opage%hc+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1319),function()a.begin(U.year,nil,U.p,U.origin,U.code,U.nations)end,true)end}}end
end
do
local _,a,aP,d,es,s=Sim.coldEnv[4679]()
zOo[16]=function()local q,c=a.st,a.st.hero
local e={{'h',d(-11342)}}local function aJ(ah,c9,tq)e[#e+1]={'b',ah,s.link(c9),tq}end
if c.ill or c.inj or c.health<40 then aJ(d(-12750),'clinic')end
if(c.burnout or 0)>=60 then aJ(d(-12751),'week_plan')end
if c.stock<3 then e[#e+1]=s.action('buy_food',nil,nil,d(-12752))end
if not c.home then aJ(d(-12753),'home')end
if(c.stress or 0)>=60 then aJ(d(-12754),'schedule')end
if q.story and q.story.pend and not q.story.off then aJ(d(-12755),'story')end
if q.wk and(q.wk.rem or 0)>0 then aJ(d(-12756),'week_plan',q.wk.rem..d(-1305))end
local cj,cH=a.Money.service(4)if cH>0 then aJ(d(-12757),'bank')end
local b2
for C,D in ipairs(c.prom or{})do b2=math.min(b2 or D.due,D.due)end
aJ(d(-11832),'duties',b2 and math.max(0,b2-q.day)..d(-1305)or nil)
aJ(d(-11384),'budget',a.Funds.signed(a.Funds.forecast(4).net-cj))if aP.town().scarcity then e[#e+1]={'s',d(-12758)..aP.town().scarcity..'%'}end
aJ(d(-12759),'tree')aJ(d(-12760),'stops')aJ(d(-12761),'performance')e[#e+1]={'t',d(-12762)}for C,l in ipairs(c.reviews or{})do
e[#e+1]={'r',d(-12763)..' '..(l[1]+1)..'–'..(l[1]+l[2]),a.Funds.signed(l[3])}e[#e+1]={'s',a.F(d(-12764),l[4],l[5],l[6],l[7])}end
return e
end
zOo[31]=function(g,c,gj)if not g.age or g.age<18 or g.mate or g.kin or not g.work then return end
local q=a.st
local kq=a.Memory.id(g)local fd=a.hash(q.seed,kq,gj,731)local iA=g.aim or a.hash(q.seed,kq,77)%3+1
g.aim=iA
local o4=g.work>0
local gm=o4 and(g.grade or 1)or 0
local ax=g.means or 45
g.means=a.clamp(ax+(o4 and gm+1 or-4)+(iA==3 and 1 or 0)+fd%9-5-(g.children or 0),0,100)if ax<80 and g.means>=80 or ax>15 and g.means<=15 then
a.news(g.means>=80 and{'36j','36j'}or{'36k','36k'},0,_.full(g))
end
if not g.wed and fd//10%100<(iA==2 and 5 or 2)then
g.wed=gj
a.news(g.ex and{'36l','36l'}or{'36m','36m'},0,_.full(g))elseif g.wed and gj-g.wed>=10 and g.age<45 and(g.children or 0)<3 and fd//1000%100<(iA==2 and 4 or 2)then
g.children=(g.children or 0)+1;g.wed=gj
a.news({'36n','36n'},0,_.full(g))end
if o4 and gm<3 and fd//100000%100<(iA==1 and 8 or 3)then
gm=gm+1
if gm==3 and a.Career.member(c,2)==g and not c.job.chiefDay and a.Scene.push('newchief',{uid=kq})then
local uC=c.job.team
uC[1],uC[2]=kq,uC[1]c.job.chiefDay=q.day
else a.news({'36o','36o'},0,_.full(g))end
end
g.grade=math.max(1,gm)if g.town==c.town and g.rel+es.trait(1)+es.trait(3)>=65 and g.means>=55 and c.stock<3 and fd%4==0 then
g.means=g.means-6;c.stock=c.stock+2
a.news({'36p','36p'},0,_.full(g))end
end
zOo[32]=function()
return{{'h','LifeSim '..a.ver},{'r',d(-12765),a.memKB()..' KiB'},{'r',d(-12766),a.Log.peak..' KiB'},{'s',a.Log.at..' · '..tostring(a.bankMode)},{'b',d(-784),s.link('log')},{'b',d(-12767),function()a.collect()end}}
end
end
do
local B0,CF,E,G,L,O,Q,T,W,_,a,aA,aY,ag,aq,bI,bw,bz,cp,ct,d,dC,dl,fb,gp,i5,iO,ib,jf,lG,nN,oB,py,s,tD,u0,w,w7,wC,wD,wH,xa,yW,zZz=Sim.coldEnv[4642]()
zOo[17]=function(j)local b,c=E.town(),W()local p=j and ib(b,j)if not p then return{{'h',d(-5395)},{'t',d(-5396)}}end
local v,z=p.d,b.id
local e={{'h',_.name(p)}}
w7(e,p,d(-5397)..a.lower(G(p.k.name)),G(i5:get('temper')[p.tm]),xa(z))e[#e+1]={'t',G(i5:get('hi')[p.tm])}e[#e+1]={'t',v.a and d(-5398)..aq(v.a)or p.ad and d(-5399)..aq(w.price(b,j))
or v.f and d(-5400)or(v.m or 0)>0 and d(-5401)or d(-5402)}if not v.a then
e[#e+1]={'s',d(-5403)..aY(wH(p))..d(-5404)..aY(yW(p))..'.'}
e[#e+1]={'s',lG(p)}end
if v.a or p.ad then
local aD=p.k.cap>0 and p.k.cap<=8 and w.numOf(b.plots[j])==0 and w.isOpen(b,j)and'buy_home'or'buy'local al=w.price(b,j)e[#e+1]=B0(aD,j,d(-5405),aq(al),s.back)
local aJ=O.creditRow(aD=='buy_home'and'h'or'b',al,function()return T.run(T.by[aD],nil,j)and true or false end,p.key,s.back)aJ[5]=aJ[5]or T.can(T.by[aD],nil,j)and d(-5406)or nil
e[#e+1]=aJ
end
if not v.a then
e[#e+1]={'b',d(-5407),function()zZz.K1=L(c.cash,tD(p)*4//5)//100;s.go('bid',j)end}e[#e+1]={'b',d(-5408),function()CF(p)end}end
e[#e+1]={'b',d(-5409),function()
if ct(p)or not gp(30)then return end
E.fx({mood=2})local aw=_.chance(b,j,30)a.note(d(-5410)..(aw and' '..ag(d(-469),_.name(aw))or''))
end}if not v.a then e[#e+1]={'b',d(-5411),function()oB(p)end}end
return e
end
zOo[18]=function()local b=E.town()if a.year()>=1998 then return 3 end
if w.has(b,'bank')then return w.pop(b)>=1500 and 10 or 25 end
if a.year()>=1905 and w.has(b,'mail')then return 25 end
end
zOo[19]=function(j)local A,c,x=dl(),W(),fb()local p=A.a and A.a[j or 0]if not p then return{{'h',d(-5288)}}end
local D=A.own[j]local e={{'h',iO(p)},{'s',nN(p)},{'img',150,function(t,h,m,r)
s.bold(h,m,aq(p.p),26);s.text(h+200,m+8,d(-5313)..wC(p),18)s.round(h-2,m+40,r+4,104);wD(t,p,h+4,m+48,r-8,88)end},{'t',D and ag(d(-5314),D.n,aq(u0(p,D.n)),aq(D.b))or d(-5315)},
{'s',x and d(-5316)..dC(x)or d(-5317)}}if p.k==2 and not p.dead then
e[#e+1]={'t',bI(p)}e[#e+1]={'b',d(-5318),function()
if not gp(120)then return end
p.s,p.r=a.st.day,p.x and 0 or p.v*100//p.p
E.fx({energy=-8})end,nil,c.town~=p.c and d(-5319)..w.name(a.st.towns[p.c])..'.'or nil}if p.x and p.r==0 and p.s and a.st.day-p.s<=120 then
e[#e+1]={'b',d(-5320),function()
jf(A,j,p)local b=E.town()aA(b.biz>=60*Q and{b.id,'biz'}or'world','hero',60*Q,'story')bw(b.id,10)a.note(cp(d(-5321)))
a.news({'1JA','1JA'},0,py(p))end}end
end
if x and not p.dead then
e[#e+1]={'b',d(-4042),function()s.sum(d(-5323),d(-5324),c.cash,d(-5325),function(y)O.buy(j,y)end)
end,nil,c.cash<=0 and d(-790)or nil}end
if D then e[#e+1]={'g',{d(-5326),function()O.sell(j,true)end},{d(-5327),function()O.sell(j)end}}end
return e
end
zOo[50]=function(z,k)if k and k~=0 then return a.Self.fame(z,k)end local c=W();return c.fame and c.fame[z]or 0 end
zOo[51]=function(z)local k=bw(z)return k>=50 and d(-5126)or k>=15 and d(-5127)or k>-15 and d(-5128)or k>-50 and d(-5129)or d(-5130)
end
zOo[52]=function(e,p,tz,qi,xT)e[#e+1]={'img',104,function(t,h,m)a.Face.who(t,h,m,0.85,p)s.bold(h+104,m+6,ag(d(-5131),p.age),19);s.text(h+104,m+34,tz,17)if qi then s.text(h+104,m+58,qi,16)end
if xT then s.text(h+104,m+80,xT,16)end
end}end
zOo[53]=function(b)if not w.has(b,'ads')then return end
local B=dl().j[b.id]or{r=0}local p=bz(b.id*1000,3000)p.j,p.honest=B,p.tm==2 or p.tm==3
return p
end
end
do
local O,a,ag,d,s,uB=Sim.coldEnv[4666]()
zOo[20]=function(j)
local f=a.st.fam and a.st.fam.kids[j]local e={{'h',d(-3657)}}if not f or f.away or ag.age(f)>=18 then return e end
e[#e+1]={'r',ag.kidName(f),O.style(f)}e[#e+1]={'s',d(-11403)}
if f.review then e[#e+1]={'r',d(-11404),tostring(math.max(0,(f.review-a.st.day+6)//7))}end
for k,u in ipairs(uB)do
e[#e+1]={'b',a.T(u[1]),function()if f.style~=k then f.style,f.review=k,a.st.day+336 end
a.save();s.back()end,a.T(u[5])}
end
e[#e+1]={'b',d(-11405),function()f.style,f.review=nil,nil;a.save();s.back()end}return e
end
end
do
local R,U,a,al,d,s=Sim.coldEnv[4670]()
zOo[21]=function(c,b,j,k)local u=R[k]if not u then return d(-11540)end
if k==11 and(c.town==(c.startTown or c.born)or c.visited and c.visited[c.town])then
return d(-11541)end
if k==1 and a.W.around(b,'w')==0 then return d(-11542)end
if k==2 and a.W.around(b,'f')==0 then return d(-11543)end
if k==7 and a.year()<1888 then return d(-11544)end
if k==9 and not(c.home and c.home.town==b.id)then return d(-11545)end
if c.cash<al(u)then return d(-11546)end
end
zOo[22]=function(k)k=R[k]and k or 1
local c,u=a.st.hero,R[k]local e={{'h',a.T(u[1])},{'r',d(-11553),a.money(al(u))},{'r',d(-301),'-'..u[4]},{'r',a.T(U.SK[U.SKBY[u[2]]][2]),tostring(U.sk(u[2]))},{'t',d(-11554)},
s.action('hobby',nil,k),{'b',c.favorite==k and d(-11555)or d(-11556),function()c.favorite=k;a.save()end},{'b',d(-11557),s.link('schedule')}}return e
end
end
do
local E,T,_,a,bo,d,gf,gy,hT,iO,lb,s,w=Sim.coldEnv[4635]()
zOo[23]=function(ig)if ig>=80 then return d(-2493)elseif ig>=55 then return d(-2494)elseif ig>=30 then return d(-2495)elseif ig>=12 then return d(-2496)end
return d(-2497)end
zOo[24]=function()local c,b=a.st.hero,E.town()local e={{'h',d(-986)}}if#c.pp==0 then e[#e+1]={'t',d(-2529)}end
for C,g in ipairs(c.pp)do
e[#e+1]={'b',_.name(g),function()s.go('person',g)end,(g.town~=b.id and w.name(a.st.towns[g.town])..' · 'or'')..gy.tier(g.rel)..' · '..g.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for C,D in ipairs(A.owed)do e[#e+1]={'r',d(-2530),iO(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2531)}return e
end
zOo[34]=function(g)if type(g)=='table'and g.rel then for C,p in ipairs(a.st.hero.pp)do if p==g then return end end end
return{{'h',d(-986)},{'t',d(-2527)},{'b',d(-772),function()s.back()end}}end
zOo[35]=function(g)local e=gf(g)if e then return e end
e={hT(g)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',_.about(g)}
a.Pulse.about(e,g)e[#e+1]={'b',d(-2532),function()gy.open(g);s.go('talk',g)end,nil,bo(g)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=T.by[z]local aj,M=T.can(i,nil,g)if not aj or M~='other'then
e[#e+1]={'b',a.T(i.name),function()
local aa=T.run(i,nil,g)if a.st.hero.dead then a.forget();s.home('dead')elseif aa and z=='stay'then a.save();s.home('hero')end
end,lb(i),aj}end
end
for C,a3 in ipairs(s.personMore)do a3(e,g)end
return e
end
end
do
local md,w=Sim.coldEnv[4633]()
zOo[25]=function(b,j)return w.at(b,j)and md(b,j)//25 or 0 end
end
do
local AA,AL,AW,BI,BP,E,G,J,N,Q,T,V,W,_,a,af,bD,cE,cN,cp,d,dO,dn,dx,eG,i0,ik,jW,jn,m0,m_,mc,mw,nD,ou,pK,qA,r9,rG,rN,s,sD,vg,vz,w,xM,xP,yG,yf,zV,zZz=Sim.coldEnv[4634]()
zOo[26]=function(z)local B=W().job;return B and B.town==z and B or nil end
zOo[27]=function()local q,aT,c=a.st,dn(),W()local z=c.town
if eG(100)<=30 then z=eG(#q.towns)end
local b=q.towns[z]local d2={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local M=AA[a.hash(q.seed,q.day,112)%#AA+1]if cN.wave(M)and(not aT.waves or(aT.waves[M]or 0)<=q.day)then d2[#d2+1]=M;d2[#d2+1]=M end
end
if xP(z)and w.pop(b)>=150 then d2[#d2+1]='strike'end
if J.around(b,'w')>0 then d2[#d2+1]='flood'end
if eG(12)==1 and q.day>=3*336 and not(aT.war and q.day-aT.war<15*336)then d2={'war'}end
if#d2>1 and eG(4)==1 then d2[#d2+1]='crisis';d2[#d2+1]='boom'end
for C=1,4 do
local M=d2[eG(#d2)]
local lt=M==aT.last
for C,a0 in ipairs(aT.ev)do if jn(a0,z)and(a0.k==M or i0:get(M).land and i0:get(a0.k).land)then lt=true end end
if not lt then aT.last=M;cN.spawn(M,z);return end
end
end
zOo[37]=function(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
zOo[38]=function(m)m=tostring(m);for j=1,#mw//4 do if mw:sub(j*4-3,j*4)==m then return j end end end
zOo[39]=function(b)return G(mc('papers')[a.hash(a.st.seed,b.id,13)%6+1])end
zOo[40]=function(b)local v=a.st.day
local k=m_(v)if w.has(b,'ads')then return k end
if w.has(b,'mail')then return v%28>=(w.pop(b)<150 and 4 or 1)and k or k-1 end
end
zOo[41]=function(k)for C,ex in ipairs(dn().iss)do if ex.n==k then return ex end end end
zOo[42]=function(ij,k,bV,F)local aa,df={},vz[ij]local m=(k-1)//12
for j=1,vg[ij]do
local ei=BI[df+j]if not ei or m>=ei//10000 and m<=ei%10000 then aa[#aa+1]=j end
end
local cf,tX=a.st.seed,#a.st.towns
for B=1,bV do
local j=aa[(a.hash(cf,ij*91,17)%#aa+k*3+B)%#aa+1]local i=a.hash(cf,k*11+ij*5+B,3)%tX+1
local e=a.hash(cf,k*13+ij*7+B,9)%tX+1
if e==i then e=e%tX+1 end
F[#F+1]={ij,'T',j,i,e,2+a.hash(cf,k*5+B,ij)%8}
end
end
zOo[43]=function(k,b)local q,aT,c=a.st,dn(),W()local i={}local e0=0
for C,a0 in ipairs(aT.ev)do
if e0<2 then i[#i+1]={1,'E',a0.k,a0.town,a0.left,a0.nat};e0=e0+1 end
end
local eW=aT.plan
if eW and eW.day>q.day and e0<2 then i[#i+1]={1,'F',eW.k,eW.town};e0=e0+1 end
local AM=AL((k-1)//12)if AM and e0<3 then i[#i+1]={1,'Y',AM};e0=e0+1 end
bD(1,k,3-e0,i)local x=c.fame and c.fame[b.id]or 0
if x>=40 then i[#i+1]={3,'H',b.id,x}else
local o=w.scan(b)local r,C,B=w.labour(b)i[#i+1]={3,'M',b.id,V(58-(o.shut*2+o.ruins*3)*40//N(1,#b.plots)+(b.gov>0 and 6 or-10)+(B>=r and 6 or-6),15,88)}
end
bD(3,k,2,i)bD(4,k,2,i)if k%4==0 then i[#i+1]={4,'G',a.hash(q.seed,k,5)%4+1,0,0}else i[#i+1]={4,'K',(k*17+q.seed%1000)%rG.n+1}end
return i
end
zOo[44]=function(c,b)local k=sD(b)if not k then return d(-1886)end
if xM(k)then
if k<m_(a.st.day)then return d(-1887)end
return d(-1888)
end
end
zOo[45]=function(u)local q=a.st
local function hB(z)local b=q.towns[z or 0];return b and w.name(b)or'?'end
local M=u[2]if M=='local'then
local l=u[3]return a.Legacy.article(l)elseif M=='T'then
local ex=u[3]<=vg[u[1]]and BP:get(vz[u[1]]+u[3])
if not ex then return'?',''end
local rc,zZ=q.towns[u[4]],q.towns[u[5]]local f3,bX=rc and a.W.natOf(rc)or qA(),zZ and a.W.natOf(zZ)local oG={a=hB(u[4]),b=hB(u[5]),m=rc and yf(rc)or'?',n=tostring(u[6]),l=G(m0(f3)),k=G(bX and bX~=f3 and(a.st.nn or 1)>1 and m0(bX)or rN(u[4]+u[6],f3))}
return(G(ex[1]):gsub('{(%a)}',oG)),(G(ex[2]):gsub('{(%a)}',oG))elseif M=='E'or M=='F'then
local f=i0:get(u[3])if not f then return'?',''end
local aN=(u[4]or 0)>0 and u[4]or nil
local cM=aN and hB(aN)or G(m0(u[6]or qA()))if M=='E'then return G(f.t)..' · '..cM,G(f.e)..a.F(d(-1890),u[5]),aN end
return d(-1891)..G(f.t)..' · '..cM,d(-1892)..G(f.e),aN
elseif M=='Y'then
local m=dO:get(u[3])return d(-1893),m and G(m[2])or''
elseif M=='J'then
local f=af.list[u[4]]local bQ=u[10]and f and a.Work.postName(f.id,u[10],u[5],a.year())or a.T(af.tier[u[5]].name)return hB(u[3])..' · '..a.money(u[6])..d(-818),(u[9]and a.F(d(-1894),f and a.T(f.name)or'?',bQ,u[7],a.span(u[9]))
or a.F(d(-1895),f and a.T(f.name)or'?',bQ,u[7],u[8])),u[3]elseif M=='D'then
return hB(u[3])..d(-1896),d(-1897)
elseif M=='U'then
return d(-1898),a.F(d(-1899),hB(u[3]),a.span(u[4])),u[3]elseif M=='M'then
local b=q.towns[u[3]]local n=u[4]
return d(-1900)..(b and yf(b)or'?'),hB(u[3])..d(-1901)..V((n+5)//10,1,9)..d(-1902)..(n>=60 and d(-1903)or n>=45 and d(-1904)or d(-1905))
elseif M=='H'then
return d(-1906),E.name()..d(-1907)..hB(u[3])..d(-1908)
elseif M=='K'then
return d(-1909),G(rG:get(u[3])or rG:get(1))elseif M=='G'then
local p=u[3]local n
if p==1 and u[4]>0 then n=a.F(d(-1910),hB(u[4]),u[5])
elseif p==2 and u[4]>0 then n=a.F(d(-1911),hB(u[4]),u[5])elseif p==3 and u[5]>0 then n=a.F(d(-1912),u[5])
else n=d(-1913)end
return d(-1909),n
end
return'?',''end
zOo[46]=function()local q,aT,c,b=a.st,dn(),W(),E.town()local k=sD(b)local ex=xM(cN.view or k or 0)if not ex then
cN.view=nil
local e={{'h',yG(b)},{'s',d(-1999)}}
if k then
if zZz.fj5.n~=k or zZz.fj5.t~=b.id or zZz.fj5.st~=q or zZz.fj5.ru~=a.ru then zZz.fj5={n=k,t=b.id,st=q,ru=a.ru,s=(jW(pK(k,b)[1]))}end
e[#e+1]=dx(ou(k))e[#e+1]={'t',d(-2000)..'«'..zZz.fj5.s..'».'}e[#e+1]={'t',d(-2001)}
local i=T.by[w.has(b,'ads')and'issue'or'issue2']e[#e+1]={'b',cp(d(-2002)),function()T.run(i)if c.dead then a.forget();s.home('dead')else zZz.lX4=1;a.save()end
end,a.span(i.mins),T.can(i)}else
e[#e+1]={'t',d(-2003)}
end
if#aT.iss>0 then
e[#e+1]={'b',d(-2004),function()cN.view=aT.iss[#aT.iss].n;zZz.lX4=1 end}end
return e
end
local e={{'h',yG(q.towns[ex.c]or b)..' · '..ou(ex.n)},zV({d(-2005),d(-2006),d(-2007),d(-2008)},zZz.lX4,function(v)zZz.lX4=v end)}
local dj
for C,u in ipairs(ex.a)do
if u[1]==zZz.lX4 then
local bQ,fi,dk=jW(u)dj=true
e[#e+1]=dx(bQ)e[#e+1]={'t',fi}if dk and dk~=b.id and q.towns[dk]then e[#e+1]={'b',d(-1997)..': '..w.name(q.towns[dk]),function()s.go('trip',dk)end}end
e[#e+1]=ik()end
end
if zZz.lX4==4 then
local fv=nD:get(ex.ad)or nD:get(1)e[#e+1]=dx(d(-1548))e[#e+1]={'t',G(fv[1])}if ex.done then e[#e+1]={'s',d(-2009)}elseif ex.n~=k or ex.c~=b.id then e[#e+1]={'s',d(-2010)}
else
e[#e+1]={'b',cp(G(fv[2])),function()q.min=q.min+fv[3]c.energy=N(0,c.energy-E.tire(fv[4]))ex.done=true
local x9=not fv[7]or eG(100)<=60
local an=x9 and fv[5]or{cash=(fv[5].cash or 0)<0 and fv[5].cash or nil}a.note(cE('ad',c.town,{fv[1],fv[6]and(x9 and fv[6]or fv[7])or AW},r9(an,b)))
a.save()end,nil,c.energy<E.tire(fv[4])+5 and d(-1669)or(fv[5].cash or 0)<0 and c.cash<-fv[5].cash*Q and d(-226)or q.min+fv[3]>a.DAY and d(-466)or nil}
end
elseif zZz.lX4==2 and not dj then e[#e+1]={'t',d(-2011)}end
e[#e+1]={'gap',8}local ad=1
for j,h in ipairs(aT.iss)do if h==ex then ad=j end end
local t={'g'}local function at(A,aU)t[#t+1]={aU or ou(A),function()cN.view=A;s.page=1 end}end
if ad>1 then at(aT.iss[ad-1].n)end
if ad<#aT.iss then at(aT.iss[ad+1].n)elseif k and ex.n<k then at(k,d(-2012))end
if#t>1 then e[#e+1]=t end
return e
end
zOo[47]=function(k,aQ)local f4=a.st.nn or 1
if f4<2 then return mc('far')[k%4+1]end
local f=k%(f4-1)+1
if f>=(aQ or qA())then f=f+1 end
return m0(f)end
zOo[48]=function(b)if a.Civic and a.Civic.mayor then return a.Civic.mayor(b)end
local l=a.hash(a.st.seed,b.id,77)return _.name({f=false,n=l%12+1,s=l//12%16+1})end
end
do
local G,a,aP=Sim.coldEnv[4659]()
zOo[29]=function(c)if c.home and c.home.town==c.town then return a.Civic.wardInfo(aP.town(),G.wardOf(c.home.plot))end
end
zOo[49]=function(M)local c=a.st.hero
c.periods=c.periods or{}c.periods[M]=(c.periods[M]or 0)+1
end
end
do
local a=Sim.coldEnv[4674]()
zOo[30]=function(l)if not l then return end
for C,p in ipairs(a.st.hero.pp)do if l.uid and l.uid==p.uid or not l.uid and(p.f and true or false)==l.f and(p.n or 1)==l.n and(p.s or 1)==l.s then return p end end
end
end
do
local a,d=Sim.coldEnv[4672]()
zOo[33]=function()local c=a.st.hero
local e={{'h',d(-11765)},{'t',d(-11768)}}
local b4,fq={},{}for j=1,a.Perks.LIST.n do
local u=a.Perks.LIST:get(j)if c.perks and c.perks[u[1]]then b4[#b4+1]=u else fq[#fq+1]=u end
end
if#b4==0 then e[#e+1]={'s',d(-11769)}end
for C,u in ipairs(b4)do e[#e+1]={'r',a.T(u[2]),u[7]and d(-11770)or''};e[#e+1]={'s',a.T(u[4])}end
e[#e+1]={'s',d(-11771)}for C,u in ipairs(fq)do if not u[7]then e[#e+1]={'t',a.T(u[2])..': '..a.T(u[3])..'.'}end end
return e
end
end
do
local Ca,Ci,W,a,aY,bQ,bi,d,ei,fb,lw,v9,wg,wm,yH,yI=Sim.coldEnv[4645]()
zOo[36]=function()local c,Y=W(),a.st.day
local B=c.jail
if not B then return{{'h',d(-7203)}}end
local cH=not B.kind and Y-B.day>28
local e={{'h',d(-7204)},{'s',bi(B)},{'t',d(-7205)..lw(B.ch)..'. '..(B.kind=='death'and d(-7206)or B.kind=='life'and d(-7207)or ei(B.total)..'.')}}
bQ(e,d(-7208))e[#e+1]={'s',B.app and d(-7209)or cH and d(-7210)
or d(-7211)}if not B.app and not cH then
for fT=1,2 do
local k=fb(B.total,60,15,fT==2)
e[#e+1]={'b',(fT==2 and d(-7212)or d(-7213))..aY(v9(B,fT==2)),function()Ca(B,fT==2)end,a.money(k),c.cash<k and d(-7162)..a.money(k)..'.'or nil}end
end
bQ(e,d(-7214))local dX=B.beg and 168-(Y-B.beg)or 0
e[#e+1]={'s',d(-7215)}
e[#e+1]={'b',d(-7216)..aY(wg(B)),function()Ci(B)end,nil,dX>0 and d(-7217)..dX..'.'or nil}
bQ(e,d(-7218))dX=wm(B)-B.served
e[#e+1]={'s',B.kind=='death'and d(-7095)or dX>0 and d(-7219)..ei(dX)..'.'
or d(-7220)}if dX<=0 then e[#e+1]={'b',d(-7221)..aY(yI(B)),yH}end
return e
end
end
Sim.ov=zOo error('',0)
