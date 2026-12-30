local zOo={}
do
local E,Jb,a,at,d,hX,s,y=Sim.coldEnv[5398]()
zOo[1]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-855)}}local function aL(c,av,bt)e[#e+1]={'b',av,function()s.mapAt(c,bt)end}end
e[#e+1]={'b',d(-852),s.link('compare')}aL(E.town(),d(-856)..y.name(E.town()))
if b.home then local c=q.towns[b.home.town];aL(c,d(-857)..y.name(c)..', '..a.T((y.at(c,b.home.plot)).name),b.home.plot)end
if b.job then local c=q.towns[b.job.town];aL(c,d(-858)..y.name(c)..', '..a.T((y.at(c,b.job.plot)).name),b.job.plot)end
if at.estates then e[#e+1]={'b',d(-859),s.link('estates')}end
return e
end
zOo[3]=function(t,dd,dz,l)local function _(P)local F={}
for g=1,#P,2 do F[g]=dd+P[g]*l//100;F[g+1]=dz+P[g+1]*l//100 end
return F
end
local function kB(P,fJ)t:polygon(_(P),{fill=true,color=fJ and 0 or nil})end
local function ry(h,m,n,fJ)t:circle(dd+h*l//100,dz+m*l//100,n*l//100,{fill=true,color=fJ and 0 or nil})end
ry(374,72,32)kB({240,150,440,250,240,350,40,250})t:polygon(_({40,257,240,357,240,388,40,288}),{})for g=1,2 do local v=g*10;t:line(dd+40*l//100,dz+(257+v)*l//100,dd+240*l//100,dz+(357+v)*l//100)end
kB({240,357,440,257,440,288,240,388})local function vn(bF,bh,J,mV,n,me,we)
kB({bF,bh-7,n+8,me+3,J-8,mV+3},true)kB({bF,bh,n,me,J,mV})local dM=bh+we
local function bn(a2,a9,c)return a2+(bF-a2)*(100-c)//100,a9+(bh-a9)*(100-c)//100 end
local cg,ch=bn(J,mV,we*100//(mV-bh))local bd,a_=bn(n,me,we*100//(me-bh))local r=bd-cg
kB({bF,bh+6,bd-5,a_,cg+r*78//100,dM+9,cg+r*60//100,dM-4,cg+r*42//100,dM+12,cg+r*24//100,dM-2,cg+5,ch},true)end
vn(210,56,96,228,326,222,56)vn(126,128,60,254,198,244,34)vn(320,112,246,240,412,250,40)local aO={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for g=1,#aO-5,3 do
local a2,a9,sZ,a0,aA,qG=aO[g],aO[g+1],aO[g+2],aO[g+3],aO[g+4],aO[g+5]local b_,b5=a0-a2,aA-a9
local j=math.max(1,math.floor(math.sqrt(b_*b_+b5*b5)))local bF,bh=-b5*100//j,b_*100//j
kB({a2+bF*sZ//200,a9+bh*sZ//200,a0+bF*qG//200,aA+bh*qG//200,a0-bF*qG//200,aA-bh*qG//200,a2-bF*sZ//200,a9-bh*sZ//200},true)
ry(a0,aA,qG//2,true)end
local function oa(bo,aN,b)local function eY(u)local c=b//3
local ao={bo,aN-b-u}local dX={}for k=1,3 do
local m=aN-b+k*c-c//5
local gd=b*(4+k*5)//40
dX[#dX+1]={gd+u,m+u}if k<3 then dX[#dX+1]={gd*5//10+u,m-c//6+u}end
end
for B,p in ipairs(dX)do ao[#ao+1]=bo+p[1];ao[#ao+1]=p[2]end
for k=#dX,1,-1 do ao[#ao+1]=bo-dX[k][1];ao[#ao+1]=dX[k][2]end
return ao
end
kB(eY(5),true)kB({bo-7,aN-8,bo+7,aN-8,bo+7,aN+12,bo-7,aN+12},true)kB(eY(0))kB({bo-3,aN-8,bo+3,aN-8,bo+3,aN+8,bo-3,aN+8})
end
oa(118,266,78);oa(170,298,52);oa(362,264,70);oa(318,302,44)end
zOo[4]=function()local e={{'img',424,function(t,h,m,r)hX(t,240-240*98//100,m-36,98)s.mid(0,480,m+348,'LIFE17',44,true)s.mid(0,480,m+393,s.pick(464,20,Jb()),20)
s.text(12,m-2,a.ver,14)end}}local r=a.saveTitle()if r then
if r==''then r=nil end
e[#e+1]={'b',r and d(-800)..r or d(-801),function()if a.load()then s.home(a.st.hero.dead and'dead'or'hero')else a.note(a.noRoom or d(-802))end end}
end
e[#e+1]={'g',{d(-803),s.link('creator')},{d(-804),function()local U=a.Create
a.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 7)U.reroll();U.code='';U.origin=1+a.Face.dice(#a.Story.ORIGINS)-1
s.go('origin')end}}return e
end
end
do
local CV,E,Gg,K,N,R,S,U,a,bi,bw,cB,d,fU,fc,fq,fr,iO,rq,s,y,zi=Sim.coldEnv[5414]()
zOo[2]=function()local o,c=fq(),E.town()local Y,C=o.of,rq()
local e={{'h',d(-7251)}}if not Y and not C then e[2]={'t',d(-7353)};return e end
local P=fc:get('stance')local ks=Y and(20+fr(c)*15)*R or(4+fr(c)*3+(C and C.tier or 1)*4)*R
for g=1,3 do
e[#e+1]={'b',(o.st==g and'[x] 'or'[  ] ')..a.T(P[g][1]),function()o.st=g end,g==3 and'+'..a.money(ks)..d(-825)or nil}e[#e+1]={'s',a.T(P[g][2])}end
e[#e+1]={'bar',d(-7354),Y and Y.susp or o.dirt}local cn=cB(c)
e[#e+1]={'s',(o.st==1 and C and a.F(d(-7355),N(1,12-o.honor))or'')..d(-7356)..(cn<=3 and d(-7357)or cn<=7 and d(-5714)or d(-7358))..d(-7359)}
return e
end
zOo[31]=function(k)local c,o,b=E.town(),fq(),S()
local g,f=y.at(c,k or 0)if not g or y.ownerOf(f)~=1 then return{{'h',d(-7427)},{'t',d(-7428)}}end
local nu=y.price(c,k)local cs,u5=nu*70//100,nu*30//100
local t=Gg(c)local e={{'h',a.F(d(-7429),a.T(g.name))},
{'t',d(-7430)},
{'r',d(-7431),a.money(cs)},{'r',d(-7432),a.money(u5)},{'s',({d(-7433),d(-7434),
d(-7435)})[t]}}local bU=a.st.day//7
o.tb=o.tb or{}local dF=o.tb[c.id]==bU and d(-7436)or b.cash<nu and a.F(d(-4297),a.money(nu))or nil
e[#e+1]={'b',d(-7437),function()o.tb[c.id]=bU
if t==3 or t==2 and bi(c.id)<20 then
if t==3 then
bi(c.id,-6)if cB(c)>=6 then iO('bribe',c.id,u5,{'1pw','1pw'});a.note(d(-7438));return end
a.note(d(-7439));return
end
a.note(d(-7440));return
end
a.pay('hero',{c.id,'gov'},cs,'sale');a.pay('hero','world',u5,'bribe')c.plots[k]=f&~(3<<16)|2<<16
y.touch(c)bw({'1qH','1qH'},c.id,g.name)a.note(a.F(d(-7442),a.T(g.name)))
s.back()end,nil,dF}return e
end
zOo[39]=function(c,r)if r=='big'then return y.pop(c)>=600 end
if r=='rare'then return a.hash(a.st.seed,c.id,771)%4==0 end
if r=='rail'then return not y.rail(c)end
return r==''or K.around(c,r)>0
end
zOo[40]=function(c,g)local r=fU:get(g)if a.year()<r[4]or not zi(c,r[5])then return false end
for B,t in ipairs(fq().gw)do if t.c==c.id and(t.k==g or not t.e)then return false end end
if g=='rail'then for B,n in ipairs(K.roadsOf(c.id))do if y.rail(a.st.towns[n[1]==c.id and n[2]or n[1]])then return true end end return false end
return true
end
zOo[41]=function(c,g)local o=fq()local t={k=g,c=c.id,p=0,y=a.year(),me=0}o.gw[#o.gw+1]=t
bw({'1pG','1pG'},0,fU:get(g)[1],y.pair(c))
return t
end
zOo[62]=function()local c=E.town()local e={{'h',a.F(d(-7192),y.name(c))}}for v=1,#c.cells do
local A=CV(c,v)e[#e+1]={'b',U.ward(c,v),function()s.openWard(v)end,d(-7193),keep=6}
e[#e+1]={'bar',d(-7194),A.wealth*10,A.wealth}e[#e+1]={'bar',d(-7195),A.cond*10,A.cond}e[#e+1]={'bar',d(-7196),A.safe*10,A.safe}e[#e+1]={'bar',d(-7197),A.clean*10,A.clean}e[#e+1]={'bar',d(-7198),A.prestige*10,A.prestige}
e[#e+1]={'r',d(-7199),tostring(A.services)}e[#e+1]={'gap',8}end
e[#e+1]={'s',d(-7200)}
e[#e+1]={'b',d(-7201),function()s.home('place')end}return e
end
end
do
local a,kD,lF,nB,o8,qb,ub,zZz=Sim.coldEnv[5408]()
zOo[5]=function()if not(ctx and ctx.storage)then return end
if zZz.iW0==nil then
local l=kD(o8)local W,b=pcall(a.parse,l or'')if W and type(b)=='table'and b.v and type(b.age)=='number'and type(b.year)=='number'then zZz.iW0=b
else zZz.iW0=a.saved()and''or false end
end
if not zZz.iW0 then return end
if type(zZz.iW0)=='table'then
local W,ab=pcall(a.Hero.name,zZz.iW0)return W and type(ab)=='string'and ab..', '..zZz.iW0.age..' · '..zZz.iW0.year or''end
return zZz.iW0
end
zOo[8]=function(l)if type(l)~='string'or l:sub(1,3)~='S2{'then return end
local j=tonumber(l:match('\n#(%d+)$'))if j and math.type(j)=='integer'and j<2147483647 then return j end
end
zOo[9]=function()local i,e=kD(lF),kD(nB)
local h,m=qb(i)or-1,qb(e)or-1
zZz.qr1=math.max(zZz.qr1 or 0,h,m)if m>h then return e,nB,i,lF end
return i,lF,e,nB
end
zOo[10]=function()if not(ctx and ctx.storage)then return end
if zZz.kW2 then return kD(zZz.kW2)end
local i=ub()if qb(i)then return i end
end
end
do
local IY,a,cN,d,r3,s,zZz=Sim.coldEnv[5422]()
zOo[6]=function(cm)return function()zZz.oH0,s.page=cm,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
zOo[7]=function()local e=IY()table.insert(e,{'g',{d(-10038),cN('slots')},{d(-10052),r3(2)},{d(-10061),cN('help')},{a.lang=='en'and'Language'or d(-16564)..' · Language',cN('lang')},{d(-10072),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-10070));pcall(ctx.quit,ctx)end}})
return e
end
end
do
local E,G,Hp,K,M,N,R,S,a,aB,ag,ah,au,bj,ce,d,dK,gz,j7,jF,lM,rh,s,vG,wM,y,yw,yx,zZz=Sim.coldEnv[5412]()
zOo[11]=function()local A,q=dK(),a.st
local i=A.a
if not i then
i={{k=1,p=1000,v=1000,h={}}}A.a=i
for z,c in ipairs(q.towns)do
local ay=y.count(c,'plant')>0 and ag.by.plant or y.count(c,'factory')>0 and ag.by.factory or y.count(c,'mine')>0 and ag.by.mine
if ay and#i<7 and bj(q.seed,z,901)%4>0 then
local w=320+bj(q.seed,z,902)%40*40
i[#i+1]={k=2,c=z,u=ay,b=(#i+q.seed)%12+1,p=w*(70+bj(q.seed,z,903)%70)//100,v=w,o=w,h={}}end
end
if i[3]then i[3].x=q.day+60+a.rnd(490)end
end
local m,cy=a.year(),{}
for B,p in ipairs(i)do cy[p.k]=true end
if m>=1971 and not cy[3]then
for o=1,M(4,q.nn or 1)do
local w=500+bj(q.seed,o,905)%30*120
if o~=K.natOf(q.towns[1])then i[#i+1]={k=3,c=o,p=w,v=w,h={}}end
end
end
if m>=1976 and not cy[4]then i[#i+1]={k=4,p=2000,v=2000,h={}}end
if m>=2010 and not cy[5]then i[#i+1]={k=5,p=360,v=360,h={}}end
return i
end
zOo[12]=function(p)return j7:get('brand')[p.b]end
zOo[13]=function(p)if p.k==2 then return'«'..G(rh(p))..'»'end
if p.k==3 then return G(j7:get('coin')[(p.c-1)%8+1])..' · '..K.natName(p.c)end
return p.k==1 and d(-5990)or p.k==4 and d(-5991)or d(-5992)end
zOo[14]=function(p)if p.k==2 then return G(ag.list[p.u].name)..', '..y.name(a.st.towns[p.c])end
return p.k==3 and d(-5993)or p.k==1 and d(-5994)or p.k==4 and d(-5995)
or d(-5996)end
zOo[15]=function(A)local u=A.nw
local p=u and A.a[u[2]]if not u or a.st.day-u[1]>=14 then return end
if u[3]==11 then return d(-6009)end
if u[3]==10 then return jF(p)..d(-6011)end
if u[3]==9 then return jF(p)..d(-6012)end
return jF(p)..': '..G(j7:get(u[3]>4 and'bad'or'good')[(u[3]-1)%4+1])end
zOo[16]=function(t,p,h,m,r,b)local fv,e5,fk=p.h,p.p,p.p
for B,w in ipairs(fv)do e5,fk=M(e5,w),N(fk,w)end
if(fk-e5)*16<p.p then e5,fk=e5-p.p//20-1,fk+p.p//20+1 end
local j,ao=#fv+1,{}for g=1,j do
local w=fv[g]or p.p
ao[#ao+1]=h+(g-1)*r//N(1,j-1);ao[#ao+1]=m+b-(w-e5)*b//(fk-e5)end
if j>1 then t:polyline(ao)end
end
zOo[17]=function(p)local D=p.h[N(1,#p.h-3)]or p.p
local j=(p.p-D)*100//N(1,D)return(j>0 and'+'or'')..j..'%'end
zOo[18]=function()local A,c=dK(),E.town()local i=vG()local O=0
for k,D in pairs(A.own)do O=O+wM(i[k],D.n)end
local e={{'h',d(-6013)},{'s',d(-6014)},{'t',d(-6015)..au(O)},s.tabs({d(-6016),d(-6017),d(-6018)},zZz.cm1,function(g)zZz.cm1=g end)}
if zZz.cm1==3 then
local c8
for k=1,#c.plots do
if ce(c,k)then
local L,r=c.id*1000+k,y.price(c,k)local p=A.ipo[L]c8=true
e[#e+1]={'r',G(y.at(c,k).name),d(-6019)..au(r)..(p and ah(d(-6020),p.s)or'')}if p then e[#e+1]={'bar',d(-6021),p.m,p.m>=50 and d(-6022)or p.m>=15 and d(-6023)or d(-6024)}end
local t={'g'}for B,l in ipairs{10,25,40}do
t[#t+1]={l..'%',function()if r<5000*R then return a.note(ah(d(-6025),au(5000*R),au(r)))end
if(p and p.s or 0)+l>80 then return a.note(d(-6026))end
local ca=r//100*l*92//100
gz(ah(d(-6027),l),ah(d(-6028),au(ca)),d(-6029),function()
aB('world','hero',ca,'issue')local u=A.ipo[L]or{s=0,m=60}u.s=u.s+l
A.ipo[L]=u
a.news({'1UE','1UE'},0,y.at(c,k).name,u.s)end)end}end
if p then
local o=r//100*p.s*11//10
t[#t+1]={d(-6031),function()
gz(d(-6032),au(o)..'.',d(-6033),function()if S().cash<o then return a.note(ah(d(-4297),au(o)))end
aB('hero','world',o,'issue');A.ipo[L]=nil
end)end}end
e[#e+1]=t
end
end
if not c8 then e[#e+1]={'t',d(-6034)}end
return e
end
local c8
for k,p in ipairs(i)do
local D=A.own[k]if zZz.cm1==1 or D then
c8=true
e[#e+1]={'img',64,function(t,h,m,r)s.round(h-8,m,r+16,58)s.bold(h+2,m+6,jF(p),18);s.text(h+2,m+32,D and d(-6035)..D.n..' · '..au(wM(p,D.n))or lM(p),15)
yx(t,p,h+270,m+10,70,38)s.bold(h+352,m+6,au(p.p),17);s.text(h+352,m+32,p.dead and d(-6036)or yw(p),16)s.hit(h-8,m,r+16,58,function()s.go('paper',k)end)end}end
end
if not c8 then e[#e+1]={'t',d(-6037)}end
local l=Hp(A)if l then e[#e+1]={'s',l}end
return e
end
end
do
local BS,_,a,d,qB,s,sb=Sim.coldEnv[5443]()
zOo[19]=function(g,aW)local f=_.get()return{'b',aW,function()f[g]=not f[g]end,f[g]and d(-13267)or d(-4587)}
end
zOo[20]=function()local f=_.get()local e={{'h',d(-13268)},{'s',d(-13269)},
{'b',d(-13270),function()sb('health',{40,50,65,80,0})end,tostring(f.health)},{'b',d(-13271),function()sb('floor',{0,100,500,1000,2500,5000})end,a.money(f.floor)},qB('food',d(-13272)),qB('job',d(-13273)),
qB('auto',d(-13274)),qB('quiet',d(-13275)),{'s',d(-13276)},
qB('family',d(-13277)),{'b',d(-13278),_.target,a.money(f.target)}}if f.target>0 then e[#e+1]={'b',d(-13279),function()BS(0)end}end
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}
return e
end
end
do
local G,R,S,a,bO,cl,d,eH,gj,nS,s=Sim.coldEnv[5402]()
zOo[21]=function()local l,o=a.st.story,bO.chapter()if not l or not o then return nil end
if l.ended then return d(-1555)end
if l.pend then return d(-1556)end
local i=o.aim and cl(nS(o,l))or''
if o.weeks then i=i..' · '..eH(l)..'/'..o.weeks*6 ..d(-1557)end
if o.days then i=i..' · '..(o.here and(l.localDays or 0)or a.st.day-l.day)..'/'..o.days..d(-1558)end
return i
end
zOo[22]=function()local l,o=a.st.story,bO.chapter()if not l or not l.pend or not o then return{{'h',d(-1574)},{'t',bO.aimText()or''}}end
local v=bO.def()local e={{'h',G(v.t)},{'s',d(-1575)..l.ch..d(-1576)..#v},{'gap',6},{'t',cl(gj(o))},{'gap',10}}if l.id=='rebuild'and l.ch==2 then
local v=a.Civic.scales(a.st.towns[l.home])e[#e+1]={'s',a.F(d(-1577),v.clean,v.care,v.safe)}
end
for g,D in ipairs(o.o)do
local lc
if l.id=='rebuild'and l.ch==2 then
local bp=S().cash-(g==3 and 5 or 15)*R
lc=bp>=0 and d(-1578)..' '..a.money(bp)or d(-1579)..' '..a.money(-bp)local c=a.st.towns[l.home]local L=({'clean','care','safe'})[g]
local bD,sb=a.Civic.scales(c)[L],a.Civic.scales(c,({'water','clinic','patrol'})[g])[L]lc=bD..' → '..sb..' · '..lc
end
e[#e+1]={'b',cl(D[1]),function()if bO.choose(g)then
a.save();s.back()if l.id=='rebuild'and l.ch==2 then s.go('local_history',l.home)end
end
end,lc}end
e[#e+1]={'gap',10}if l.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1580),function()l.off=true;l.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1581),function()l.off=true;s.back()end}
end
return e
end
end
do
local E,G,R,Z,a,aC,aL,ah,au,bj,cT,cW,cm,d,ed,hF,iY,jf,l4,p9,q,ru,s=Sim.coldEnv[5426]()
zOo[23]=function(j)local l,g=q(),a.W.natOf(E.town())if j then
j=Z((l.ht[g]or 0)+j,0,100);l.ht[g]=j>0 and j or nil
end
return l.ht[g]or 0
end
zOo[24]=function(e,j)for B,h in ipairs(hF:get(j))do e[#e+1]=aC(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
zOo[25]=function()local l,c=q(),E.town()local g,e=0,{{'h',d(-12475)},false,{'bar',d(-12476),l.r},{'bar',d(-12477),l4()},
{'s',d(-12478)},jf(1,d(-12479),d(-12480),d(-7425))}for B,w in pairs(l.tf)do if w>=100 then g=g+1 end end
e[2]={'s',G(hF:get(16)[g>=3 and 1 or g>0 and 2 or l.r>=50 and 3 or l.r>=20 and 4 or l.r>0 and 5 or 6])..(l.k>0 and d(-12481)..l.k or'')}
if a.Towns.gone(c)then e[#e+1]={'t',d(-12482)};return e end
if cm[1]==1 then
cT(e,11)e[10],e[11]={'s',a.Law.risk(c)},{'s',d(-12483)}
if l.pk then
cT(e,5)e[#e+1]=aC(d(-12484),2)else
for k,h in ipairs(hF:get(4))do e[#e+1]=aC(G(h[1])..d(-12485)..k..d(-12486)..au(h[2]*14//10*R),2,k)end
e[#e+1]={'s',d(-12487)}
end
e[#e+1]={'gap',6}e[#e+1]=aC(d(-12488),20,nil,a.span(180))elseif cm[1]==2 then
for k,A in ipairs(l.g)do aL(e,A,d(-12489)..A.s..d(-12490)..A.l,d(-12491),9,k)end
e[#e+1]={'s',ah(d(-12492),au(l.inc or 0))}if#l.g<5 then
local hq,bx=a.year()*12+a.month(),0
for B,A in ipairs(l.g)do bx=bx|1<<A.n end
for k=1,3 do
local j=bj(a.st.seed,c.id*19+k,hq)%10+1
if bx&1<<j==0 then
local A={n=j,f=j==4 or j==6 or j==9,s=8+bj(a.st.seed,c.id+k*5,hq+1)%22,l=60,c=c.id}bx=bx|1<<j
aL(e,A,d(-12489)..A.s..d(-12493),d(-12494)..au(A.s*2*R),8,A)end
end
end
else
local jo,hy=ed(c)
local w=l.tf[c.id]or 0
e[7]={'bar',a.Town.name(c),w}e[8]={'t',w>=100 and d(-12495)or ah(d(-12496),jo,(function()
local ce=ru()+p9()//2+w//4
return ce>=hy*3//2 and d(-12497)or ce>=hy and d(-12498)or ce*3//2>=hy and d(-12499)or d(-12500)
end)())}if w<100 then
cT(e,12)e[11]=aC(d(-12501),19,1)end
for z,h in pairs(l.tf)do
local pS=h>=100 and d(-12502)or h>=60 and d(-12503)or h>=30 and d(-12504)or d(-12505)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..pS..d(-12506)..au(iY(z,h))}end
e[#e+1]={'s',d(-12507)}end
return e
end
zOo[59]=function(j,...)return s.tabs({...},cm[j],function(k)cW(1,j*10+k)()end)end
zOo[60]=function()local l,c,v=q(),E.town(),a.st.day
local cG,A=a.Story.sums,l.ms
if A then cm[2]=2 end
local e,fM,tW={{'h',d(-12508)},jf(2,d(-12509),d(-12510))},a.Towns.gone(c),v<(l.ban or 0)
if cm[2]==1 then
e[3]={'s',d(-12511)..au(l.nb)..(tW and d(-12512)..l.ban-v..d(-1558)or'')}if fM then return e end
if not tW then
e[4]={'g',{cG(d(-12513)),cW(10,5)},{cG(d(-12514)),cW(10,20)}}
e[5]={'s',d(-12515)}end
e[#e+1]=aC(cG(d(-12516)),11)
if not tW then e[#e+1]=aC(d(-12517),12)end
else
e[3]={'t',G(hF:get(10)[l.rk+1])..(l.rk>0 and d(-12518)..l.en or'')}if A then
local n=bj(a.st.seed,A.p,77)
local f={f=n%3==0,n=n//3%12+1,s=n//36%16+1,age=30+n//576%30}e[4]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,f);s.bold(h+96,m+30,a.People.name(f),20)end}e[5]={'t',ah(d(-12519),a.People.name(f),au(A.r))}
if A.k==2 then
e[6]={'t',d(-12520)}cT(e,14)else
cT(e,13)end
elseif not fM then
local bp=7-v+(l.lm or-99)e[4]=bp>0 and{'s',ah(d(-12521),bp)}or aC(d(-12522),15)
if l.rk==0 then
e[5]=aC(d(-12523),19,2)else
local bZ,vC,g=({2,5,9})[l.rk],0,a.W.natOf(c)for B,h in ipairs(a.st.towns)do if a.W.natOf(h)==g and not a.Towns.gone(h)and a.Town.pop(h)>=800 then vC=vC+1 end end
e[5]=aC(d(-12524),18,nil,nil,not bZ and d(-12525)
or l.en<bZ and ah(d(-12526),bZ,l.en)or l.rk==3 and vC<2 and d(-12527)or nil)end
end
end
return e
end
end
do
local E,G,R,S,a,aB,aC,aM,ag,ah,cq,d,dx,ed,fa,hr,kU,mq,qW,s,y=Sim.coldEnv[5410]()
zOo[26]=function(c,cv)if y.has(c,'study'..cv)then return cv end
if cv==2 and a.year()>=1978 and y.has(c,'mail')then return 4 end
if cv==3 and a.year()>=1998 and y.has(c,'mail')and y.has(c,'bank')then return 5 end
end
zOo[27]=function(b,c,k,h)local Q=b.edu<3 and hr(c,b.edu+1)if b.course or not Q then return d(-4721)end
if h then
if not(b.job and b.job.town==c.id)then return d(-4722)end
if c[ed(b)[2]]<mq[Q]then return d(-4723)end
elseif b.cash<mq[Q]then return ah(d(-256),a.money(mq[Q]))end
end
zOo[28]=function()local b,c,U=S(),E.town(),fa:get('course')local e={{'h',d(-458)},{'r',d(-988),a.cap(G(ag.edu[b.edu+1]))..ah(d(-4731),b.edu+1,b.stats[4])}}
local o=b.course
local function ad(h)e[#e+1]=h end
if o then
local p=a.st.towns[o.town]ad({'t',G(U[o.kind])..' · '..y.name(p)})ad({'bar',d(-4732),o.done*100//o.need,o.done..'/'..o.need})if o.town==c.id or o.kind>3 then
ad({'t',ah(d(-4733),o.miss)})
if o.kind<=3 then ad(cq('study'..o.lv,nil,d(-4734)))end
else
ad({'t',ah(d(-4735),o.miss)})
local am=not hr(c,o.lv)and d(-4721)or b.cash<12*R and ah(d(-256),a.money(12*R))or nil
ad({'b',d(-4736),function()aB(-12*R,'gov','study');o.town,o.kind=c.id,hr(c,o.lv)end,a.money(12*R),am})
ad(dx(d(-4737)..y.name(p),'trip',o.town))end
ad(dx(d(-4738),'ask',{d(-4739),d(-4740),d(-4741),function()b.course=nil end}))
if b.bond then ad({'s',ah(d(-4742),b.bond.w)})end
return e
end
if b.edu>=3 then
ad({'t',d(-4743)})
if y.has(c,'study3')then ad(cq('seminar'))end
return e
end
local cv=b.edu+1
local Q=hr(c,cv)if Q then
ad({'t',G(U[Q])})ad({'s',ah(d(-4744),qW[Q])})
ad(cq('enrol',nil,d(-4745)..' · '..a.money(mq[Q])))if b.job then ad(cq('enrol',true,d(-4746)))end
else
ad({'t',(cv==3 and d(-4747)or cv==2 and d(-4748)or d(-4749))..d(-4750)})
end
if Q~=cv then
local bW=aC.near('study'..cv)if bW[1]then ad({'t',d(-4751)})end
for B,u in ipairs(bW)do ad({'b',y.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,d(-4752)..a.money(mq[cv])})end
end
return e
end
zOo[34]=function()local cz=aC.temper().have
local e={{'h',d(-4793)},{'s',d(-4794)}}for B,g in ipairs(kU)do
if cz[g]then
local v=aM:get(g)e[#e+1]={'r',G(v.n),tostring(cz[g])}e[#e+1]={'s',G(v.d)}end
end
table.insert(e,3,{'t',#e>2 and d(-4795)
or d(-4796)})return e
end
end
do
local a,d,s,zZz=Sim.coldEnv[5392]()
zOo[29]=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return zZz.nj5 end,function(w)zZz.nj5=w end)e[#e+1]={'b',i[4]..' '..a.money(zZz.nj5*100),function()local j=zZz.nj5*100
s.back();zZz.nj5=0
local n=i[5](j)if type(n)=='string'then a.note(n)end
a.save()end,nil,zZz.nj5<1 and d(-766)or nil}return e
end
end
do
local AM,E,G,R,U,X,_,a,al,cG,d,gc,gk,hf,jT,k7,y=Sim.coldEnv[5405]()
zOo[30]=function(f)local e=gc(f)if e then return e end
if U.p~=f or U.ru~=a.tongueNo then hf.open(f)end
local b=a.st.hero
e={gk(f)}if U.said then e[#e+1]={'s',U.said}end
if U.line and U.line~=''then e[#e+1]={'t',U.line}end
if U.note then e[#e+1]={'s',U.note}end
if U.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',U.askText}for g,i in ipairs(al:get('ask'..U.ask)[2])do e[#e+1]={'b',cG(G(i[1])),function()hf.answer(f,g)end}end
e[#e+1]={'b',d(-2790),function()U.ask,U.note=nil,nil end}return e
end
if U.mode=='gift'then
e[#e+1]={'s',d(-2791)}if not y.has(E.town(),'goods')then
e[#e+1]={'t',d(-2792)}
else
for g,t in ipairs(al:get('gifts'))do
U.gift=g
e[#e+1]={'b',G(t[1]),function()U.gift=g;if k7('present',f)then U.mode=nil end end,a.money(t[2]*R),(X.can(X.by.present,nil,f))}end
end
return AM(e)end
if U.mode=='help'then
e[#e+1]={'s',d(-2793)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=X.by[z]e[#e+1]={'b',a.T(i.name),function()k7(z,f)end,jT(i),(X.can(i,nil,f))}end
local am=a.st.day-(f.helpDay or-99)<14 and d(-2794)
or b.hasRec and d(-2795)or nil
e[#e+1]={'b',d(-1335),function()f.helpDay=a.st.day;b.hasRec=true
a.news({'0hi','0hi'},0,_.pairs(f))
U.said,U.note=nil,nil
U.line=d(-2797)end,nil,am}return AM(e)end
e[#e+1]={'s',a.F(d(-2798),a.span(X.by[f.last~=a.st.day and'talk'or'chat'].mins))}
local t={'g'}for B,p in ipairs(al:get('topic'))do t[#t+1]={G(p[2]),function()hf.say(f,p[1])end}end
e[#e+1]=t
local function b2(A)return function()U.mode,U.said,U.note=A,nil,nil end end
t={'g',{d(-2774),function()k7('lesson',f)end},
{d(-2799),function()k7('treat',f,true)end},{d(-2800),b2('gift')}}if f.rel>=55 then t[#t+1]={d(-2801),b2('help')}end
e[#e+1]=t
return e
end
end
do
local Im,_,a,aO,d,lO,s=Sim.coldEnv[5434]()
zOo[32]=function(b,k)local C=b.job
local z=C and C.team and C.team[k]if z then
for B,f in ipairs(b.pp)do
if f.uid==z and f.work==C.plot and f.town==C.town then return f end
end
end
end
zOo[33]=function()local b=a.st.hero
local e={{'h',d(-5773)},{'s',d(-12851)}}
e[#e+1]={'b',d(-12852),s.link('schoolmates')}for k,jK in ipairs(Im)do
local f=aO.member(b,k)e[#e+1]={'r',a.T(jK),f and _.name(f)or d(-12853)}if f then
e[#e+1]={'bar',d(-12854),f.rel,f.rel}
e[#e+1]=s.action('teamwork',nil,k,a.T(lO[k]))if k==3 then e[#e+1]=s.action('teamwork',nil,4,a.T(lO[4]))end
end
end
return e
end
end
do
local G,a,aI,aN,ag,b9,cj,d,fo,vt,y,zZz=Sim.coldEnv[5433]()
zOo[35]=function(i)return i and a.st.towns[i.t]end
zOo[36]=function(i)local c=aI(i)if not c or zZz.T0.a~=i then return{{'h',d(-12772)}}end
local g=cj()local sO=aN(c,g)
local e={{'h',a.F(d(-12785),G(g.name))},{'s',y.name(c)..d(-12786)}}local ce=zZz.T0.who=='hero'and g.cap>0 and g.cap<=8 and zZz.T0.w==1 and not a.st.self
if not ce and zZz.T0.c==0 then zZz.T0.c=3 end
local o=zZz.T0.c>0 and b9.crews(c)[zZz.T0.c]local O=o and b9.price(o,sO,zZz.T0.who=='hero')or sO*45//100
local dE=zZz.T0.who=='hero'and vt(c)and y.land(c)or 0
local aH=zZz.T0.at and c.plots[zZz.T0.at]~=0 and y.at(c,zZz.T0.at)
if aH then dE=dE+b9.razeCost(c,aH)end
e[#e+1]={'h',d(-12787)}if ce then
e[#e+1]={'b',(zZz.T0.c==0 and'[x]  'or'[  ]  ')..d(-12788),function()zZz.T0.c=0 end,a.money(sO*45//100)}
e[#e+1]={'s',d(-12789)}
end
b9.crewRows(e,c,sO,zZz.T0.c,function(j)zZz.T0.c=j end,zZz.T0.who)e[#e+1]={'h',d(-12790)}e[#e+1]={'r',d(-953),a.money(O+dE)..(dE>0 and d(-12791)or'')}e[#e+1]={'r',d(-12665),o and a.F(d(-12679),ag.weeks(g)*b9.KIND:get(o.k)[5]//100)or a.F(d(-12792),ag.weeks(g)*10)}
local dW=b9.purse(c,zZz.T0.who)<O+dE and(zZz.T0.who=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',zZz.T0.who=='hero'and a.F(d(-12793),a.money(O+dE))or a.F(d(-12794),a.money(O)),
function()fo(c,g,O)end,nil,dW}if zZz.T0.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(g.cap>0 and'h'or'b',O+dE,function()return fo(c,g,O)end)end
return e
end
end
do
local E,N,S,a,ah,d,dW,eU,gU,gp,j5,r2,rt,s4,y=Sim.coldEnv[5407]()
zOo[37]=function()local x,F=ah(),{}for k,g in ipairs(x.kids)do if eU(g)>=1 then F[#F+1]=k end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=gp()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
zOo[61]=function(k)local b,x=S(),ah()local g=x.kids[k]if not g then return{{'h',d(-986)}}end
local i=eU(g)local B,fN=rt(b,x,gp())local ab=gU(g)local function qq(l)return function()local c=b.home and a.st.towns[b.home.town]or E.town()
local ap=l==2 and j5.priv or l==3 and j5.board or 0
local am=(i<7 and d(-3989))or(i>17 and d(-3990))or(l<3 and not y.has(c,'study1')and d(-3991))
if am then a.note(ab..': '..am);return end
if ap>0 and b.cash<ap*4 then a.note(dW(ap*4));return end
g.sch,g.edu=l>1 and l or nil,N(g.edu or 1,2)a.note(ab..': '..(l==3 and d(-3992)
or l==2 and d(-3993)or d(-3994)))end
end
local e={{'h',d(-3995)..ab},{'s',d(-3996)..s4(fN)},
{'gap',6},{'t',d(-3997)},{'b',d(-3998),qq(1),d(-3999)},{'b',d(-4000),qq(2),s4(j5.priv)},{'b',d(-4001),qq(3),s4(j5.board)},{'s',a.F(d(-4002),i<7 and d(-4003)or r2(g))..' '..d(-4004)},
{'gap',6},{'t',d(-4005)},{'b',g.tut and d(-4006)or d(-4007),function()if not g.tut and(i<6 or i>18)then a.note(ab..': '..d(-4008));return end
if not g.tut and b.cash<j5.tut*2 then a.note(dW(j5.tut*2));return end
g.tut=not g.tut or nil
a.note(ab..': '..(g.tut and d(-4009)or d(-4010)))
end,s4(j5.tut)}}return e
end
end
do
local I,a,ah,d,qI,s=Sim.coldEnv[5438]()
zOo[38]=function()local b,p=a.st.hero,ah.mate()local P=ah.heirs()local e={{'h',d(-3954)},{'t',d(-13092)}}if P[1]=='far'then e[#e+1]={'s',d(-13093)};return e end
e[#e+1]={'s',d(-13094)}for B,z in ipairs(P)do
local aW=z=='sp'and a.People.name(p)or ah.kidName(a.st.fam.kids[z])..' · '..ah.age(a.st.fam.kids[z])local r=qI(b.testament,z,p)
local j,v=I.share(z)e[#e+1]={'b',aW,function()if b.dead then return end
b.testament=b.testament or{}if z=='sp'then b.testament.partner=a.Memory.id(p)end
b.testament[z]=(r+1)%5
end,d(-13095)..' '..r..(r==0 and j==1 and v==1 and''or' · '..j..'/'..v)}
end
e[#e+1]={'b',d(-13096),function()if b.dead then return end
local r={}for B,z in ipairs(P)do r[z]=1;if z=='sp'then r.partner=a.Memory.id(p)end end
b.testament=r
end}e[#e+1]={'b',d(-13097),function()if not b.dead then b.testament=nil end end}
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
end
do
local E,a,aD,ab,b6,cd,d,db,dm,ex,gY,gn,h8,hb,hx,iX,ib,j8,lb,n1,xM=Sim.coldEnv[5409]()
zOo[42]=function()local c=E.town()local t,wk=db(),j8()local e={{'h',d(-4344)}}if not iX(c)then e[#e+1]={'t',d(-462)};return e end
local dw={}for L,j in pairs(t.loc)do if L//100==c.id and j>0 then dw[#dw+1]=L%100 end end
table.sort(dw)for B,z in ipairs(dw)do
local L=c.id*100+z
e[#e+1]={'b',d(-4346)..ab(z)..' x'..t.loc[L],function()if z==7 and aD(7)>0 then return cd(d(-4270))end
if gn(z)then return cd(d(-4276))end
t.loc[L]=t.loc[L]>1 and t.loc[L]-1 or nil
b6(z)end}end
dw={}for z in pairs(wk)do if ib[z]and aD(z)>(h8(z)and 1 or 0)then dw[#dw+1]=z end end
table.sort(dw)
if#dw>0 then e[#e+1]={'gap',8}end
for B,z in ipairs(dw)do
e[#e+1]={'b',d(-4347)..ab(z),function()local r=t.w[z]if ex(z)then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;if aD(z)==0 then t.w[z]=nil elseif r then t.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4339)}end
return e
end
zOo[43]=function(z)local v,o,l,m,H,f,f1,J,j,x=ib[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(v),tonumber(o),tonumber(l),tonumber(m),tonumber(H),tonumber(f),tonumber(f1),tonumber(J),tonumber(j),x
end
zOo[44]=function(c,z)local ah,t=lb(c),db()
local p=ah.q
if not p then
p={}local dK=gY()for g=1,dm do p[g]=hx(c,g,ah,dK)end
ah.q=p
end
return p[z]-(t.b[c.id*100+z]or 0)end
zOo[45]=function(z)
if z==1 then return a.st.hero.stock>=2 end
local bT=ib[z]:match('b(%d)')if bT then return db().bag==tonumber(bT)end
return aD(z)>0
end
zOo[55]=function()local w=n1()if not w then return end
local o=hb:get(w.m)return setmetatable({},{__index=function(B,g)
if g=='cond'then return w.c elseif g=='town'then return w.t elseif g=='kind'then return o.k elseif g=='name'then return o[1]elseif g=='model'then return o
elseif g=='tank'then return o.k=='car'and 20 or nil elseif g=='fuel'then return o.k=='car'and(w.fuel or 20)or nil end
end,
__newindex=function(B,g,h)if xM[g]then w[xM[g]]=h end end})end
end
do
local E,G,K,M,N,R,Z,a,aK,aO,at,bj,bn,cG,d,dg,hX,hp,ir,lB,nP,s,sT,wz,y,zZz=Sim.coldEnv[5419]()
zOo[46]=function(w)if type(w)=='table'then return d(w[1],w[2])end return d(w)end
zOo[47]=function(i8)local q=a.st
local aR=q.hero.town
local o=zZz.q02[i8 and 2 or 1]if o and o.from==aR and o.st==q then return o end
o={from=aR,st=q,km={[aR]=0},prev={}}
local bY,bS=o.km,{}while true do
local V
for z=1,#q.towns do if bY[z]and not bS[z]and(not V or bY[z]<bY[V])then V=z end end
if not V then break end
bS[V]=true
for B,n in ipairs(K.roadsOf(V))do
if not i8 or n[4]==1 then
local cb=n[1]==V and n[2]or n[1]local v=bY[V]+n[3]
if not bY[cb]or v<bY[cb]then bY[cb]=v;o.prev[cb]=n end
end
end
end
zZz.q02[i8 and 2 or 1]=o
return o
end
zOo[48]=function(g,aq)local q=a.st
local i,e=E.town(),q.towns[aq]local bY,aG,dD,h0
if g==1 then
if a.year()<1928 or not(y.has(i,'bus')and y.has(e,'bus'))then return end
bY=dg().km[aq]if not bY then return end
aG,dD,h0=bY*2+20,bY*3,6
elseif g==2 then
bY=dg(true).km[aq]if not bY then return end
if not(y.has(i,'train')and y.has(e,'train'))then return 0,0,-1 end
aG,dD,h0=bY+30,bY*4,8
elseif g==3 then
if y.count(i,'port')==0 or y.count(e,'port')==0 then return end
bY=K.dist(i.cells[1],e.cells[1])*K.KM
aG,dD,h0=bY*3+40,bY*2,6
else
bY=K.dist(i.cells[1],e.cells[1])*K.KM
if a.year()<1938 or bY<40 or y.pop(i)<1500 or y.pop(e)<1500 then return end
aG,dD,h0=bY//4+45,N(18*R,bY*8),5
end
local j=bj(q.seed,q.day,i.id*32+aq,g)%h0
local cY=g==2 and a.Trade.pass(i.id,aq)
return cY and 0 or a.Living.fare(a.px(N(3*R,dD))),aG,g==2 and j+1 or j
end
zOo[49]=function()local q,c=a.st,E.town()
local e={{'h',d(-8926)}}local bR={}for z=1,#q.towns do
if z~=c.id then
local an,pk,nX
for g=1,4 do
local dD,aG,h0=sT(g,z)if dD and h0>=0 and(not an or dD<an)then an,pk,nX=dD,g,aG end
end
if an then bR[#bR+1]={z,an,pk,nX}end
end
end
table.sort(bR,function(h,m)if h[2]~=m[2]then return h[2]<m[2]end return h[1]<m[1]end)if#bR==0 then e[2]={'t',d(-8927)}end
for B,n in ipairs(bR)do
local p=q.towns[n[1]]e[#e+1]={'b',y.name(p),function()zZz.cm1=1
s.back()local ai=s.stack[#s.stack]if ai[1]=='trip'then ai[2]=n[1]else s.go('trip',n[1])end
end,d(-837)..a.money(n[2])}e[#e+1]={'s',G(nP[n[3]][3])..' · ~'..a.span(n[4])..' · '..K.natName(K.natOf(p))}
end
return e
end
zOo[56]=function()local b=a.st.hero
local w=a.Things and a.Things.vehicle and a.Things.vehicle()or b.ride
if type(w)=='table'and(w.town==nil or w.town==b.town)then return w end
end
zOo[57]=function(aq)local q,b,c=a.st,a.st.hero,E.town()local ih=q.towns[aq]local e={{'h',a.F(d(-8896),y.name(ih))}}if bn()then e[2]={'t',d(-8897)};return e end
if aq==c.id then e[2]={'t',d(-8898)};return e end
if E.held(b)then e[2]={'t',E.held(b)};return e end
local af=K.route(c.id,aq,'foot')local sY,bY,V={},0,c.id
for B,n in ipairs(af and af.legs or{})do
V=n[1]==V and n[2]or n[1]bY=bY+n[3]if V~=aq then sY[#sY+1]=y.name(q.towns[V])end
end
local bq=K.natOf(ih)
e[#e+1]={'t',a.F(d(-8899),a.cap(y.class(ih)),y.pop(ih),K.natName(bq),bY)..(#sY>0 and' '..a.F(d(-8900),table.concat(sY,', '))or'')
..(bq~=K.natOf(c)and' '..d(-8901)..(lB(bq)and' '..d(-8902)or'')or'')}e[#e+1]={'b',d(-8903),function()aO.start('foot',aq)end,a.span(bY*15),not af and d(-670)or nil}
local w=ir()if w then e[#e+1]={'b',d(-8904)..wz(w),function()aO.start('ride',aq)end,nil,not af and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8905),d(-8906),d(-8907)},zZz.cm1,function(g)zZz.cm1=g end)
if zZz.cm1==1 then
local c8
for g=1,4 do
local dD,aG,h0=sT(g,aq)if dD then
c8=true
if h0<0 then e[#e+1]={'b',d(-8908),nil,nil,d(-8909)}
else
local gZ=q.min+aG>a.DAY
e[#e+1]={'b',G(nP[g][3])..' · '..(gZ and d(-8910)or G(nP[g][5])),function()aO.buy(g,aq)end,a.money(dD+(gZ and 4*R or 0)),h0==0 and d(-8911)or nil}e[#e+1]={'s',d(-8912)..a.span(aG)..(gZ and d(-8913)or'')..(h0>0 and' · '..d(-8914)..h0 or'')}
end
end
end
if not c8 then e[#e+1]={'t',d(-8915)}end
e[#e+1]={'s',d(-8916)}
e[#e+1]={'b',d(-8917),s.link('tickets')}elseif zZz.cm1==2 then
if w then
local k2=w.kind=='car'e[#e+1]={'t',wz(w)..': '..d(-4367)..w.cond..'/10'..(k2 and d(-8918)..(w.fuel or 0)..'/'..(w.tank or 20)or'')}
if k2 and(w.fuel or 0)<(w.tank or 20)then e[#e+1]={'b',cG(d(-8919)),aO.service}elseif w.cond<9 then e[#e+1]={'b',d(-4369)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*R),aO.service}end
else e[#e+1]={'t',d(-4375)}end
if at.cars then e[#e+1]={'b',d(-8920),s.link('cars')}end
else
local W,dU,bH,e0=hp(aq)e[#e+1]={'t',dU}if e0 then e[#e+1]={'s',e0>=55 and d(-8921)or e0>=35 and d(-8922)or d(-8923)}end
if W then e[#e+1]={'b',d(-16620)..y.name(q.towns[bH[1]==c.id and bH[2]or bH[1]]),function()aO.lift(aq)end,a.span(bH[3]*(a.year()<1925 and 6 or 2)+10)}end
e[#e+1]={'b',d(-8925),function()
if q.min+60>=a.DAY then return aK(d(-8834))end
q.min=q.min+60;b.energy=N(0,b.energy-3)end}end
return e
end
zOo[58]=function(aq)local q,c=a.st,E.town()local g4=K.roadsOf(c.id)if#g4==0 then return false,d(-8833)end
if q.min>=900 then return false,d(-8834)end
local m=a.year()local e0=Z((m<1925 and 18 or m<1950 and 34 or m<1990 and 52 or 36)+M(3,#g4)*10+E.q(5)*6,5,85)local n=bj(q.seed,q.day*16+q.min//60,c.id,911)
if n%100>=e0 then return false,d(-8835),nil,e0 end
local af=aq and aq~=c.id and K.route(c.id,aq,'foot')local bH=af and af.legs[1]or g4[n//100%#g4+1]
local k8=bH[1]==c.id and bH[2]or bH[1]return true,d(-16619)..y.name(q.towns[k8]),bH,e0
end
zOo[63]=function()if bn()then return{{'img',0,hX}}end
return{{'h',d(-8543)},{'b',d(-1070),function()s.home('place')end}}
end
end
do
local a=Sim.coldEnv[5440]()
zOo[50]=function(j)local b=a.st.hero
if a.Press.active('motors',b.town)then j=j*9//10 end
return j-((b.passEnd or 0)>a.st.day and j*(b.discount or 0)//10 or 0)end
end
do
local G,I,Jc,a,aY,d,jK,mS,s=Sim.coldEnv[5447]()
zOo[51]=function(b)local C=b.job
local g=C and G.at(a.st.towns[C.town],C.plot)local n=a.Career.field(C)or 8
if n>7 then n=8 end
if n==1 and C.tier<2 or n==3 and C.tier<3 then n=8 end
return n,g
end
zOo[52]=function()local b=a.st.hero
local n=jK(b)
local e={{'h',aY.post(b)or d(-13565)},{'t',a.T(mS[n][2])},s.action(Jc,nil,nil,a.T(mS[n][1]),d(-13566))}if n==7 then e[#e+1]={'r',d(-13567),a.money(a.Money.limit())}end
if n==6 and I.pass(b.town,b.job.town)then e[#e+1]={'s',d(-13568)..' '..b.railUntil-a.st.day}end
return e
end
end
do
local K,a=Sim.coldEnv[5380]()
zOo[53]=function(bH,b2)local G=a.st.towns
if b2.from and a.year()<b2.from then return end
if b2.rail and bH[4]~=1 then return end
if b2.tag and not(a.Town.has(G[bH[1]],b2.tag)and a.Town.has(G[bH[2]],b2.tag))then return end
local bY=bH[3]local cY=b2.rail and a.Trade and a.Trade.pass(bH[1],bH[2])
return bY*b2.per+b2.add,cY and 0 or bY*b2.fare,bY*b2.tire//10
end
zOo[54]=function(aR,aq,li)local G=a.st.towns
local an,eF,bS={[aR]=0},{},{}while true do
local V
for z,v in pairs(an)do if not bS[z]and(not V or v<an[V]or v==an[V]and z<V)then V=z end end
if not V or V==aq then break end
bS[V]=true
for B,n in ipairs(K.roadsOf(V))do
local cb=n[1]==V and n[2]or n[1]local A
for B,b2 in ipairs(K.MODES)do
if not li or b2.id==li then
local aG=K.leg(n,b2)if aG and(not A or aG<A)then A=aG end
end
end
if A and(not an[cb]or an[V]+A<an[cb])then an[cb]=an[V]+A;eF[cb]={V,n}end
end
end
if not an[aq]then return end
local gC,V={},aq
while V~=aR do table.insert(gC,1,eF[V][2]);V=eF[V][1]end
return{mins=an[aq],legs=gC,first=#gC>0 and(gC[1][1]==aR and gC[1][2]or gC[1][1])or aq}end
end
Sim.ov=zOo error('',0)
