local zOo={}
do
local E,I3,a,at,d,hV,s,y=Sim.coldEnv[5398]()
zOo[1]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-855)}}local function aO(c,av,bt)e[#e+1]={'b',av,function()s.mapAt(c,bt)end}end
e[#e+1]={'b',d(-852),s.link('compare')}aO(E.town(),d(-856)..y.name(E.town()))
if b.home then local c=q.towns[b.home.town];aO(c,d(-857)..y.name(c)..', '..a.T((y.at(c,b.home.plot)).name),b.home.plot)end
if b.job then local c=q.towns[b.job.town];aO(c,d(-858)..y.name(c)..', '..a.T((y.at(c,b.job.plot)).name),b.job.plot)end
if at.estates then e[#e+1]={'b',d(-859),s.link('estates')}end
return e
end
zOo[3]=function(t,dc,dx,l)local function _(P)local F={}
for g=1,#P,2 do F[g]=dc+P[g]*l//100;F[g+1]=dx+P[g+1]*l//100 end
return F
end
local function kz(P,fE)t:polygon(_(P),{fill=true,color=fE and 0 or nil})end
local function rt(h,m,n,fE)t:circle(dc+h*l//100,dx+m*l//100,n*l//100,{fill=true,color=fE and 0 or nil})end
rt(374,72,32)kz({240,150,440,250,240,350,40,250})t:polygon(_({40,257,240,357,240,388,40,288}),{})for g=1,2 do local v=g*10;t:line(dc+40*l//100,dx+(257+v)*l//100,dc+240*l//100,dx+(357+v)*l//100)end
kz({240,357,440,257,440,288,240,388})local function vi(bF,bh,J,mP,n,l9,v7)
kz({bF,bh-7,n+8,l9+3,J-8,mP+3},true)kz({bF,bh,n,l9,J,mP})local dJ=bh+v7
local function bn(a2,a9,c)return a2+(bF-a2)*(100-c)//100,a9+(bh-a9)*(100-c)//100 end
local ce,cf=bn(J,mP,v7*100//(mP-bh))local bc,a0=bn(n,l9,v7*100//(l9-bh))local r=bc-ce
kz({bF,bh+6,bc-5,a0,ce+r*78//100,dJ+9,ce+r*60//100,dJ-4,ce+r*42//100,dJ+12,ce+r*24//100,dJ-2,ce+5,cf},true)end
vi(210,56,96,228,326,222,56)vi(126,128,60,254,198,244,34)vi(320,112,246,240,412,250,40)local aN={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for g=1,#aN-5,3 do
local a2,a9,sX,a_,az,qA=aN[g],aN[g+1],aN[g+2],aN[g+3],aN[g+4],aN[g+5]local bY,b4=a_-a2,az-a9
local j=math.max(1,math.floor(math.sqrt(bY*bY+b4*b4)))local bF,bh=-b4*100//j,bY*100//j
kz({a2+bF*sX//200,a9+bh*sX//200,a_+bF*qA//200,az+bh*qA//200,a_-bF*qA//200,az-bh*qA//200,a2-bF*sX//200,a9-bh*sX//200},true)
rt(a_,az,qA//2,true)end
local function n4(bo,aM,b)local function eV(u)local c=b//3
local ao={bo,aM-b-u}local dU={}for k=1,3 do
local m=aM-b+k*c-c//5
local f8=b*(4+k*5)//40
dU[#dU+1]={f8+u,m+u}if k<3 then dU[#dU+1]={f8*5//10+u,m-c//6+u}end
end
for B,p in ipairs(dU)do ao[#ao+1]=bo+p[1];ao[#ao+1]=p[2]end
for k=#dU,1,-1 do ao[#ao+1]=bo-dU[k][1];ao[#ao+1]=dU[k][2]end
return ao
end
kz(eV(5),true)kz({bo-7,aM-8,bo+7,aM-8,bo+7,aM+12,bo-7,aM+12},true)kz(eV(0))kz({bo-3,aM-8,bo+3,aM-8,bo+3,aM+8,bo-3,aM+8})
end
n4(118,266,78);n4(170,298,52);n4(362,264,70);n4(318,302,44)end
zOo[4]=function()local e={{'img',424,function(t,h,m,r)hV(t,240-240*98//100,m-36,98)s.mid(0,480,m+348,'LIFE17',44,true)s.mid(0,480,m+393,s.pick(464,20,I3()),20)
s.text(12,m-2,a.ver,14)end}}local r=a.saveTitle()if r then
if r==''then r=nil end
e[#e+1]={'b',r and d(-800)..r or d(-801),function()if a.load()then s.home(a.st.hero.dead and'dead'or'hero')else a.note(a.noRoom or d(-802))end end}
end
e[#e+1]={'g',{d(-803),s.link('creator')},{d(-804),function()local T=a.Create
a.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 7)T.reroll();T.code='';T.origin=1+a.Face.dice(#a.Story.ORIGINS)-1
s.go('origin')end}}return e
end
end
do
local CM,E,F8,K,N,R,S,T,a,bi,bw,cB,d,e7,fQ,fm,fn,iM,rl,s,y,zd=Sim.coldEnv[5414]()
zOo[2]=function()local o,c=fm(),E.town()local Z,C=o.of,rl()
local e={{'h',d(-7251)}}if not Z and not C then e[2]={'t',d(-7353)};return e end
local P=e7:get('stance')local kq=Z and(20+fn(c)*15)*R or(4+fn(c)*3+(C and C.tier or 1)*4)*R
for g=1,3 do
e[#e+1]={'b',(o.st==g and'[x] 'or'[  ] ')..a.T(P[g][1]),function()o.st=g end,g==3 and'+'..a.money(kq)..d(-825)or nil}e[#e+1]={'s',a.T(P[g][2])}end
e[#e+1]={'bar',d(-7354),Z and Z.susp or o.dirt}local cn=cB(c)
e[#e+1]={'s',(o.st==1 and C and a.F(d(-7355),N(1,12-o.honor))or'')..d(-7356)..(cn<=3 and d(-7357)or cn<=7 and d(-5714)or d(-7358))..d(-7359)}
return e
end
zOo[31]=function(k)local c,o,b=E.town(),fm(),S()
local g,f=y.at(c,k or 0)if not g or y.ownerOf(f)~=1 then return{{'h',d(-7427)},{'t',d(-7428)}}end
local nn=y.price(c,k)local cs,u2=nn*70//100,nn*30//100
local t=F8(c)local e={{'h',a.F(d(-7429),a.T(g.name))},
{'t',d(-7430)},
{'r',d(-7431),a.money(cs)},{'r',d(-7432),a.money(u2)},{'s',({d(-7433),d(-7434),
d(-7435)})[t]}}local bR=a.st.day//7
o.tb=o.tb or{}local dD=o.tb[c.id]==bR and d(-7436)or b.cash<nn and a.F(d(-4297),a.money(nn))or nil
e[#e+1]={'b',d(-7437),function()o.tb[c.id]=bR
if t==3 or t==2 and bi(c.id)<20 then
if t==3 then
bi(c.id,-6)if cB(c)>=6 then iM('bribe',c.id,u2,{'1pw','1pw'});a.note(d(-7438));return end
a.note(d(-7439));return
end
a.note(d(-7440));return
end
a.pay('hero',{c.id,'gov'},cs,'sale');a.pay('hero','world',u2,'bribe')c.plots[k]=f&~(3<<16)|2<<16
y.touch(c)bw({'1qH','1qH'},c.id,g.name)a.note(a.F(d(-7442),a.T(g.name)))
s.back()end,nil,dD}return e
end
zOo[39]=function(c,r)if r=='big'then return y.pop(c)>=600 end
if r=='rare'then return a.hash(a.st.seed,c.id,771)%4==0 end
if r=='rail'then return not y.rail(c)end
return r==''or K.around(c,r)>0
end
zOo[40]=function(c,g)local r=fQ:get(g)if a.year()<r[4]or not zd(c,r[5])then return false end
for B,t in ipairs(fm().gw)do if t.c==c.id and(t.k==g or not t.e)then return false end end
if g=='rail'then for B,n in ipairs(K.roadsOf(c.id))do if y.rail(a.st.towns[n[1]==c.id and n[2]or n[1]])then return true end end return false end
return true
end
zOo[41]=function(c,g)local o=fm()local t={k=g,c=c.id,p=0,y=a.year(),me=0}o.gw[#o.gw+1]=t
bw({'1pG','1pG'},0,fQ:get(g)[1],y.pair(c))
return t
end
zOo[62]=function()local c=E.town()local e={{'h',a.F(d(-7192),y.name(c))}}for v=1,#c.cells do
local A=CM(c,v)e[#e+1]={'b',T.ward(c,v),function()s.openWard(v)end,d(-7193),keep=6}
e[#e+1]={'bar',d(-7194),A.wealth*10,A.wealth}e[#e+1]={'bar',d(-7195),A.cond*10,A.cond}e[#e+1]={'bar',d(-7196),A.safe*10,A.safe}e[#e+1]={'bar',d(-7197),A.clean*10,A.clean}e[#e+1]={'bar',d(-7198),A.prestige*10,A.prestige}
e[#e+1]={'r',d(-7199),tostring(A.services)}e[#e+1]={'gap',8}end
e[#e+1]={'s',d(-7200)}
e[#e+1]={'b',d(-7201),function()s.home('place')end}return e
end
end
do
local a,kB,lC,nv,o1,p5,t8,zZz=Sim.coldEnv[5408]()
zOo[5]=function()if not(ctx and ctx.storage)then return end
if zZz.iU0==nil then
local l=kB(o1)local W,b=pcall(a.parse,l or'')if W and type(b)=='table'and b.v and type(b.age)=='number'and type(b.year)=='number'then zZz.iU0=b
else zZz.iU0=a.saved()and''or false end
end
if not zZz.iU0 then return end
if type(zZz.iU0)=='table'then
local W,ab=pcall(a.Hero.name,zZz.iU0)return W and type(ab)=='string'and ab..', '..zZz.iU0.age..' · '..zZz.iU0.year or''end
return zZz.iU0
end
zOo[8]=function(l)if type(l)~='string'or l:sub(1,3)~='S2{'then return end
local j=tonumber(l:match('\n#(%d+)$'))if j and math.type(j)=='integer'and j<2147483647 then return j end
end
zOo[9]=function()local i,e=kB(lC),kB(nv)
local h,m=p5(i)or-1,p5(e)or-1
zZz.ql1=math.max(zZz.ql1 or 0,h,m)if m>h then return e,nv,i,lC end
return i,lC,e,nv
end
zOo[10]=function()if not(ctx and ctx.storage)then return end
if zZz.kU2 then return kB(zZz.kU2)end
local i=t8()if p5(i)then return i end
end
end
do
local IQ,a,cL,d,r_,s,zZz=Sim.coldEnv[5422]()
zOo[6]=function(cm)return function()zZz.oB0,s.page=cm,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
zOo[7]=function()local e=IQ()table.insert(e,{'g',{d(-10038),cL('slots')},{d(-10052),r_(2)},{d(-10061),cL('help')},{a.ru and'English · 中文'or a.zh and'English · Русский'or'中文 · Русский',cL('lang')},{d(-10072),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-10070));pcall(ctx.quit,ctx)end}})
return e
end
end
do
local E,G,Hj,K,M,N,R,S,a,aB,ag,ah,au,bj,cl,d,dH,gu,j6,jE,o9,rc,s,vz,wG,y,yr,ys,zZz=Sim.coldEnv[5412]()
zOo[11]=function()local A,q=dH(),a.st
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
local m,cz=a.year(),{}
for B,p in ipairs(i)do cz[p.k]=true end
if m>=1971 and not cz[3]then
for o=1,M(4,q.nn or 1)do
local w=500+bj(q.seed,o,905)%30*120
if o~=K.natOf(q.towns[1])then i[#i+1]={k=3,c=o,p=w,v=w,h={}}end
end
end
if m>=1976 and not cz[4]then i[#i+1]={k=4,p=2000,v=2000,h={}}end
if m>=2010 and not cz[5]then i[#i+1]={k=5,p=360,v=360,h={}}end
return i
end
zOo[12]=function(p)return j6:get('brand')[p.b]end
zOo[13]=function(p)if p.k==2 then return'«'..G(rc(p))..'»'end
if p.k==3 then return G(j6:get('coin')[(p.c-1)%8+1])..' · '..K.natName(p.c)end
return p.k==1 and d(-5990)or p.k==4 and d(-5991)or d(-5992)end
zOo[14]=function(p)if p.k==2 then return G(ag.list[p.u].name)..', '..y.name(a.st.towns[p.c])end
return p.k==3 and d(-5993)or p.k==1 and d(-5994)or p.k==4 and d(-5995)
or d(-5996)end
zOo[15]=function(A)local u=A.nw
local p=u and A.a[u[2]]if not u or a.st.day-u[1]>=14 then return end
if u[3]==11 then return d(-6009)end
if u[3]==10 then return jE(p)..d(-6011)end
if u[3]==9 then return jE(p)..d(-6012)end
return jE(p)..': '..G(j6:get(u[3]>4 and'bad'or'good')[(u[3]-1)%4+1])end
zOo[16]=function(t,p,h,m,r,b)local fr,eD,fe=p.h,p.p,p.p
for B,w in ipairs(fr)do eD,fe=M(eD,w),N(fe,w)end
if(fe-eD)*16<p.p then eD,fe=eD-p.p//20-1,fe+p.p//20+1 end
local j,ao=#fr+1,{}for g=1,j do
local w=fr[g]or p.p
ao[#ao+1]=h+(g-1)*r//N(1,j-1);ao[#ao+1]=m+b-(w-eD)*b//(fe-eD)end
if j>1 then t:polyline(ao)end
end
zOo[17]=function(p)local D=p.h[N(1,#p.h-3)]or p.p
local j=(p.p-D)*100//N(1,D)return(j>0 and'+'or'')..j..'%'end
zOo[18]=function()local A,c=dH(),E.town()local i=vz()local O=0
for k,D in pairs(A.own)do O=O+wG(i[k],D.n)end
local e={{'h',d(-6013)},{'s',d(-6014)},{'t',d(-6015)..au(O)},s.tabs({d(-6016),d(-6017),d(-6018)},zZz.cm1,function(g)zZz.cm1=g end)}
if zZz.cm1==3 then
local c7
for k=1,#c.plots do
if cl(c,k)then
local L,r=c.id*1000+k,y.price(c,k)local p=A.ipo[L]c7=true
e[#e+1]={'r',G(y.at(c,k).name),d(-6019)..au(r)..(p and ah(d(-6020),p.s)or'')}if p then e[#e+1]={'bar',d(-6021),p.m,p.m>=50 and d(-6022)or p.m>=15 and d(-6023)or d(-6024)}end
local t={'g'}for B,l in ipairs{10,25,40}do
t[#t+1]={l..'%',function()if r<5000*R then return a.note(ah(d(-6025),au(5000*R),au(r)))end
if(p and p.s or 0)+l>80 then return a.note(d(-6026))end
local ca=r//100*l*92//100
gu(ah(d(-6027),l),ah(d(-6028),au(ca)),d(-6029),function()
aB('world','hero',ca,'issue')local u=A.ipo[L]or{s=0,m=60}u.s=u.s+l
A.ipo[L]=u
a.news({'1UE','1UE'},0,y.at(c,k).name,u.s)end)end}end
if p then
local o=r//100*p.s*11//10
t[#t+1]={d(-6031),function()
gu(d(-6032),au(o)..'.',d(-6033),function()if S().cash<o then return a.note(ah(d(-4297),au(o)))end
aB('hero','world',o,'issue');A.ipo[L]=nil
end)end}end
e[#e+1]=t
end
end
if not c7 then e[#e+1]={'t',d(-6034)}end
return e
end
local c7
for k,p in ipairs(i)do
local D=A.own[k]if zZz.cm1==1 or D then
c7=true
e[#e+1]={'img',64,function(t,h,m,r)s.round(h-8,m,r+16,58)s.bold(h+2,m+6,jE(p),18);s.text(h+2,m+32,D and d(-6035)..D.n..' · '..au(wG(p,D.n))or o9(p),15)
ys(t,p,h+270,m+10,70,38)s.bold(h+352,m+6,au(p.p),17);s.text(h+352,m+32,p.dead and d(-6036)or yr(p),16)s.hit(h-8,m,r+16,58,function()s.go('paper',k)end)end}end
end
if not c7 then e[#e+1]={'t',d(-6037)}end
local l=Hj(A)if l then e[#e+1]={'s',l}end
return e
end
end
do
local BJ,_,a,d,qv,r8,s=Sim.coldEnv[5443]()
zOo[19]=function(g,aY)local f=_.get()return{'b',aY,function()f[g]=not f[g]end,f[g]and d(-13267)or d(-4587)}
end
zOo[20]=function()local f=_.get()local e={{'h',d(-13268)},{'s',d(-13269)},
{'b',d(-13270),function()r8('health',{40,50,65,80,0})end,tostring(f.health)},{'b',d(-13271),function()r8('floor',{0,100,500,1000,2500,5000})end,a.money(f.floor)},qv('food',d(-13272)),qv('job',d(-13273)),
qv('auto',d(-13274)),qv('quiet',d(-13275)),{'s',d(-13276)},
qv('family',d(-13277)),{'b',d(-13278),_.target,a.money(f.target)}}if f.target>0 then e[#e+1]={'b',d(-13279),function()BJ(0)end}end
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}
return e
end
end
do
local G,R,S,a,bN,ck,d,eG,ge,nM,s=Sim.coldEnv[5402]()
zOo[21]=function()local l,o=a.st.story,bN.chapter()if not l or not o then return nil end
if l.ended then return d(-1555)end
if l.pend then return d(-1556)end
local i=o.aim and ck(nM(o,l))or''
if o.weeks then i=i..' · '..eG(l)..'/'..o.weeks*6 ..d(-1557)end
if o.days then i=i..' · '..(o.here and(l.localDays or 0)or a.st.day-l.day)..'/'..o.days..d(-1558)end
return i
end
zOo[22]=function()local l,o=a.st.story,bN.chapter()if not l or not l.pend or not o then return{{'h',d(-1574)},{'t',bN.aimText()or''}}end
local v=bN.def()local e={{'h',G(v.t)},{'s',d(-1575)..l.ch..d(-1576)..#v},{'gap',6},{'t',ck(ge(o))},{'gap',10}}if l.id=='rebuild'and l.ch==2 then
local v=a.Civic.scales(a.st.towns[l.home])e[#e+1]={'s',a.F(d(-1577),v.clean,v.care,v.safe)}
end
for g,D in ipairs(o.o)do
local k9
if l.id=='rebuild'and l.ch==2 then
local bp=S().cash-(g==3 and 5 or 15)*R
k9=bp>=0 and d(-1578)..' '..a.money(bp)or d(-1579)..' '..a.money(-bp)local c=a.st.towns[l.home]local L=({'clean','care','safe'})[g]
local bD,r8=a.Civic.scales(c)[L],a.Civic.scales(c,({'water','clinic','patrol'})[g])[L]k9=bD..' → '..r8..' · '..k9
end
e[#e+1]={'b',ck(D[1]),function()if bN.choose(g)then
a.save();s.back()if l.id=='rebuild'and l.ch==2 then s.go('local_history',l.home)end
end
end,k9}end
e[#e+1]={'gap',10}if l.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1580),function()l.off=true;l.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1581),function()l.off=true;s.back()end}
end
return e
end
end
do
local E,G,R,Y,a,aC,aO,ah,au,bj,cS,cV,cm,d,ed,hE,iW,je,l_,p3,q,rp,s=Sim.coldEnv[5426]()
zOo[23]=function(j)local l,g=q(),a.W.natOf(E.town())if j then
j=Y((l.ht[g]or 0)+j,0,100);l.ht[g]=j>0 and j or nil
end
return l.ht[g]or 0
end
zOo[24]=function(e,j)for B,h in ipairs(hE:get(j))do e[#e+1]=aC(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
zOo[25]=function()local l,c=q(),E.town()local g,e=0,{{'h',d(-12475)},false,{'bar',d(-12476),l.r},{'bar',d(-12477),l_()},
{'s',d(-12478)},je(1,d(-12479),d(-12480),d(-7425))}for B,w in pairs(l.tf)do if w>=100 then g=g+1 end end
e[2]={'s',G(hE:get(16)[g>=3 and 1 or g>0 and 2 or l.r>=50 and 3 or l.r>=20 and 4 or l.r>0 and 5 or 6])..(l.k>0 and d(-12481)..l.k or'')}
if a.Towns.gone(c)then e[#e+1]={'t',d(-12482)};return e end
if cm[1]==1 then
cS(e,11)e[10],e[11]={'s',a.Law.risk(c)},{'s',d(-12483)}
if l.pk then
cS(e,5)e[#e+1]=aC(d(-12484),2)else
for k,h in ipairs(hE:get(4))do e[#e+1]=aC(G(h[1])..d(-12485)..k..d(-12486)..au(h[2]*14//10*R),2,k)end
e[#e+1]={'s',d(-12487)}
end
e[#e+1]={'gap',6}e[#e+1]=aC(d(-12488),20,nil,a.span(180))elseif cm[1]==2 then
for k,A in ipairs(l.g)do aO(e,A,d(-12489)..A.s..d(-12490)..A.l,d(-12491),9,k)end
e[#e+1]={'s',ah(d(-12492),au(l.inc or 0))}if#l.g<5 then
local hp,bx=a.year()*12+a.month(),0
for B,A in ipairs(l.g)do bx=bx|1<<A.n end
for k=1,3 do
local j=bj(a.st.seed,c.id*19+k,hp)%10+1
if bx&1<<j==0 then
local A={n=j,f=j==4 or j==6 or j==9,s=8+bj(a.st.seed,c.id+k*5,hp+1)%22,l=60,c=c.id}bx=bx|1<<j
aO(e,A,d(-12489)..A.s..d(-12493),d(-12494)..au(A.s*2*R),8,A)end
end
end
else
local jm,hx=ed(c)
local w=l.tf[c.id]or 0
e[7]={'bar',a.Town.name(c),w}e[8]={'t',w>=100 and d(-12495)or ah(d(-12496),jm,(function()
local cl=rp()+p3()//2+w//4
return cl>=hx*3//2 and d(-12497)or cl>=hx and d(-12498)or cl*3//2>=hx and d(-12499)or d(-12500)
end)())}if w<100 then
cS(e,12)e[11]=aC(d(-12501),19,1)end
for z,h in pairs(l.tf)do
local pM=h>=100 and d(-12502)or h>=60 and d(-12503)or h>=30 and d(-12504)or d(-12505)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..pM..d(-12506)..au(iW(z,h))}end
e[#e+1]={'s',d(-12507)}end
return e
end
zOo[59]=function(j,...)return s.tabs({...},cm[j],function(k)cV(1,j*10+k)()end)end
zOo[60]=function()local l,c,v=q(),E.town(),a.st.day
local cG,A=a.Story.sums,l.ms
if A then cm[2]=2 end
local e,gv,tT={{'h',d(-12508)},je(2,d(-12509),d(-12510))},a.Towns.gone(c),v<(l.ban or 0)
if cm[2]==1 then
e[3]={'s',d(-12511)..au(l.nb)..(tT and d(-12512)..l.ban-v..d(-1558)or'')}if gv then return e end
if not tT then
e[4]={'g',{cG(d(-12513)),cV(10,5)},{cG(d(-12514)),cV(10,20)}}
e[5]={'s',d(-12515)}end
e[#e+1]=aC(cG(d(-12516)),11)
if not tT then e[#e+1]=aC(d(-12517),12)end
else
e[3]={'t',G(hE:get(10)[l.rk+1])..(l.rk>0 and d(-12518)..l.en or'')}if A then
local n=bj(a.st.seed,A.p,77)
local f={f=n%3==0,n=n//3%12+1,s=n//36%16+1,age=30+n//576%30}e[4]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,f);s.bold(h+96,m+30,a.People.name(f),20)end}e[5]={'t',ah(d(-12519),a.People.name(f),au(A.r))}
if A.k==2 then
e[6]={'t',d(-12520)}cS(e,14)else
cS(e,13)end
elseif not gv then
local bp=7-v+(l.lm or-99)e[4]=bp>0 and{'s',ah(d(-12521),bp)}or aC(d(-12522),15)
if l.rk==0 then
e[5]=aC(d(-12523),19,2)else
local bX,vv,g=({2,5,9})[l.rk],0,a.W.natOf(c)for B,h in ipairs(a.st.towns)do if a.W.natOf(h)==g and not a.Towns.gone(h)and a.Town.pop(h)>=800 then vv=vv+1 end end
e[5]=aC(d(-12524),18,nil,nil,not bX and d(-12525)
or l.en<bX and ah(d(-12526),bX,l.en)or l.rk==3 and vv<2 and d(-12527)or nil)end
end
end
return e
end
end
do
local E,G,R,S,a,aB,aC,aL,ag,ah,cq,d,dv,e5,ed,hq,kS,mk,qQ,s,y=Sim.coldEnv[5410]()
zOo[26]=function(c,cw)if y.has(c,'study'..cw)then return cw end
if cw==2 and a.year()>=1978 and y.has(c,'mail')then return 4 end
if cw==3 and a.year()>=1998 and y.has(c,'mail')and y.has(c,'bank')then return 5 end
end
zOo[27]=function(b,c,k,h)local Q=b.edu<3 and hq(c,b.edu+1)if b.course or not Q then return d(-4721)end
if h then
if not(b.job and b.job.town==c.id)then return d(-4722)end
if c[ed(b)[2]]<mk[Q]then return d(-4723)end
elseif b.cash<mk[Q]then return ah(d(-256),a.money(mk[Q]))end
end
zOo[28]=function()local b,c,T=S(),E.town(),e5:get('course')local e={{'h',d(-458)},{'r',d(-988),a.cap(G(ag.edu[b.edu+1]))..ah(d(-4731),b.edu+1,b.stats[4])}}
local o=b.course
local function ad(h)e[#e+1]=h end
if o then
local p=a.st.towns[o.town]ad({'t',G(T[o.kind])..' · '..y.name(p)})ad({'bar',d(-4732),o.done*100//o.need,o.done..'/'..o.need})if o.town==c.id or o.kind>3 then
ad({'t',ah(d(-4733),o.miss)})
if o.kind<=3 then ad(cq('study'..o.lv,nil,d(-4734)))end
else
ad({'t',ah(d(-4735),o.miss)})
local am=not hq(c,o.lv)and d(-4721)or b.cash<12*R and ah(d(-256),a.money(12*R))or nil
ad({'b',d(-4736),function()aB(-12*R,'gov','study');o.town,o.kind=c.id,hq(c,o.lv)end,a.money(12*R),am})
ad(dv(d(-4737)..y.name(p),'trip',o.town))end
ad(dv(d(-4738),'ask',{d(-4739),d(-4740),d(-4741),function()b.course=nil end}))
if b.bond then ad({'s',ah(d(-4742),b.bond.w)})end
return e
end
if b.edu>=3 then
ad({'t',d(-4743)})
if y.has(c,'study3')then ad(cq('seminar'))end
return e
end
local cw=b.edu+1
local Q=hq(c,cw)if Q then
ad({'t',G(T[Q])})ad({'s',ah(d(-4744),qQ[Q])})
ad(cq('enrol',nil,d(-4745)..' · '..a.money(mk[Q])))if b.job then ad(cq('enrol',true,d(-4746)))end
else
ad({'t',(cw==3 and d(-4747)or cw==2 and d(-4748)or d(-4749))..d(-4750)})
end
if Q~=cw then
local bT=aC.near('study'..cw)if bT[1]then ad({'t',d(-4751)})end
for B,u in ipairs(bT)do ad({'b',y.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,d(-4752)..a.money(mk[cw])})end
end
return e
end
zOo[34]=function()local cM=aC.temper().have
local e={{'h',d(-4793)},{'s',d(-4794)}}for B,g in ipairs(kS)do
if cM[g]then
local v=aL:get(g)e[#e+1]={'r',G(v.n),tostring(cM[g])}e[#e+1]={'s',G(v.d)}end
end
table.insert(e,3,{'t',#e>2 and d(-4795)
or d(-4796)})return e
end
end
do
local a,d,s,zZz=Sim.coldEnv[5392]()
zOo[29]=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return zZz.nc5 end,function(w)zZz.nc5=w end)e[#e+1]={'b',i[4]..' '..a.money(zZz.nc5*100),function()local j=zZz.nc5*100
s.back();zZz.nc5=0
local n=i[5](j)if type(n)=='string'then a.note(n)end
a.save()end,nil,zZz.nc5<1 and d(-766)or nil}return e
end
end
do
local AE,E,G,R,T,X,_,a,ak,cG,d,f7,gg,hd,jS,k4,y=Sim.coldEnv[5405]()
zOo[30]=function(f)local e=f7(f)if e then return e end
if T.p~=f or T.ru~=a.tongueNo then hd.open(f)end
local b=a.st.hero
e={gg(f)}if T.said then e[#e+1]={'s',T.said}end
if T.line and T.line~=''then e[#e+1]={'t',T.line}end
if T.note then e[#e+1]={'s',T.note}end
if T.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',T.askText}for g,i in ipairs(ak:get('ask'..T.ask)[2])do e[#e+1]={'b',cG(G(i[1])),function()hd.answer(f,g)end}end
e[#e+1]={'b',d(-2790),function()T.ask,T.note=nil,nil end}return e
end
if T.mode=='gift'then
e[#e+1]={'s',d(-2791)}if not y.has(E.town(),'goods')then
e[#e+1]={'t',d(-2792)}
else
for g,t in ipairs(ak:get('gifts'))do
T.gift=g
e[#e+1]={'b',G(t[1]),function()T.gift=g;if k4('present',f)then T.mode=nil end end,a.money(t[2]*R),(X.can(X.by.present,nil,f))}end
end
return AE(e)end
if T.mode=='help'then
e[#e+1]={'s',d(-2793)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=X.by[z]e[#e+1]={'b',a.T(i.name),function()k4(z,f)end,jS(i),(X.can(i,nil,f))}end
local am=a.st.day-(f.helpDay or-99)<14 and d(-2794)
or b.hasRec and d(-2795)or nil
e[#e+1]={'b',d(-1335),function()f.helpDay=a.st.day;b.hasRec=true
a.news({'0hi','0hi'},0,_.pairs(f))
T.said,T.note=nil,nil
T.line=d(-2797)end,nil,am}return AE(e)end
e[#e+1]={'s',a.F(d(-2798),a.span(X.by[f.last~=a.st.day and'talk'or'chat'].mins))}
local t={'g'}for B,p in ipairs(ak:get('topic'))do t[#t+1]={G(p[2]),function()hd.say(f,p[1])end}end
e[#e+1]=t
local function b1(A)return function()T.mode,T.said,T.note=A,nil,nil end end
t={'g',{d(-2774),function()k4('lesson',f)end},
{d(-2799),function()k4('treat',f,true)end},{d(-2800),b1('gift')}}if f.rel>=55 then t[#t+1]={d(-2801),b1('help')}end
e[#e+1]=t
return e
end
end
do
local Ie,_,a,aN,d,lK,s=Sim.coldEnv[5434]()
zOo[32]=function(b,k)local C=b.job
local z=C and C.team and C.team[k]if z then
for B,f in ipairs(b.pp)do
if f.uid==z and f.work==C.plot and f.town==C.town then return f end
end
end
end
zOo[33]=function()local b=a.st.hero
local e={{'h',d(-5773)},{'s',d(-12851)}}
e[#e+1]={'b',d(-12852),s.link('schoolmates')}for k,jJ in ipairs(Ie)do
local f=aN.member(b,k)e[#e+1]={'r',a.T(jJ),f and _.name(f)or d(-12853)}if f then
e[#e+1]={'bar',d(-12854),f.rel,f.rel}
e[#e+1]=s.action('teamwork',nil,k,a.T(lK[k]))if k==3 then e[#e+1]=s.action('teamwork',nil,4,a.T(lK[4]))end
end
end
return e
end
end
do
local G,a,aH,aM,ag,b9,ci,d,fi,vm,y,zZz=Sim.coldEnv[5433]()
zOo[35]=function(i)return i and a.st.towns[i.t]end
zOo[36]=function(i)local c=aH(i)if not c or zZz.U0.a~=i then return{{'h',d(-12772)}}end
local g=ci()local sM=aM(c,g)
local e={{'h',a.F(d(-12785),G(g.name))},{'s',y.name(c)..d(-12786)}}local cl=zZz.U0.who=='hero'and g.cap>0 and g.cap<=8 and zZz.U0.w==1 and not a.st.self
if not cl and zZz.U0.c==0 then zZz.U0.c=3 end
local o=zZz.U0.c>0 and b9.crews(c)[zZz.U0.c]local O=o and b9.price(o,sM,zZz.U0.who=='hero')or sM*45//100
local dC=zZz.U0.who=='hero'and vm(c)and y.land(c)or 0
local aG=zZz.U0.at and c.plots[zZz.U0.at]~=0 and y.at(c,zZz.U0.at)
if aG then dC=dC+b9.razeCost(c,aG)end
e[#e+1]={'h',d(-12787)}if cl then
e[#e+1]={'b',(zZz.U0.c==0 and'[x]  'or'[  ]  ')..d(-12788),function()zZz.U0.c=0 end,a.money(sM*45//100)}
e[#e+1]={'s',d(-12789)}
end
b9.crewRows(e,c,sM,zZz.U0.c,function(j)zZz.U0.c=j end,zZz.U0.who)e[#e+1]={'h',d(-12790)}e[#e+1]={'r',d(-953),a.money(O+dC)..(dC>0 and d(-12791)or'')}e[#e+1]={'r',d(-12665),o and a.F(d(-12679),ag.weeks(g)*b9.KIND:get(o.k)[5]//100)or a.F(d(-12792),ag.weeks(g)*10)}
local dT=b9.purse(c,zZz.U0.who)<O+dC and(zZz.U0.who=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',zZz.U0.who=='hero'and a.F(d(-12793),a.money(O+dC))or a.F(d(-12794),a.money(O)),
function()fi(c,g,O)end,nil,dT}if zZz.U0.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(g.cap>0 and'h'or'b',O+dC,function()return fi(c,g,O)end)end
return e
end
end
do
local E,N,S,a,ah,d,dT,eS,gS,gk,j3,rZ,ro,s2,y=Sim.coldEnv[5407]()
zOo[37]=function()local x,F=ah(),{}for k,g in ipairs(x.kids)do if eS(g)>=1 then F[#F+1]=k end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=gk()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
zOo[61]=function(k)local b,x=S(),ah()local g=x.kids[k]if not g then return{{'h',d(-986)}}end
local i=eS(g)local B,fH=ro(b,x,gk())local ab=gS(g)local function qk(l)return function()local c=b.home and a.st.towns[b.home.town]or E.town()
local ap=l==2 and j3.priv or l==3 and j3.board or 0
local am=(i<7 and d(-3989))or(i>17 and d(-3990))or(l<3 and not y.has(c,'study1')and d(-3991))
if am then a.note(ab..': '..am);return end
if ap>0 and b.cash<ap*4 then a.note(dT(ap*4));return end
g.sch,g.edu=l>1 and l or nil,N(g.edu or 1,2)a.note(ab..': '..(l==3 and d(-3992)
or l==2 and d(-3993)or d(-3994)))end
end
local e={{'h',d(-3995)..ab},{'s',d(-3996)..s2(fH)},
{'gap',6},{'t',d(-3997)},{'b',d(-3998),qk(1),d(-3999)},{'b',d(-4000),qk(2),s2(j3.priv)},{'b',d(-4001),qk(3),s2(j3.board)},{'s',a.F(d(-4002),i<7 and d(-4003)or rZ(g))..' '..d(-4004)},
{'gap',6},{'t',d(-4005)},{'b',g.tut and d(-4006)or d(-4007),function()if not g.tut and(i<6 or i>18)then a.note(ab..': '..d(-4008));return end
if not g.tut and b.cash<j3.tut*2 then a.note(dT(j3.tut*2));return end
g.tut=not g.tut or nil
a.note(ab..': '..(g.tut and d(-4009)or d(-4010)))
end,s2(j3.tut)}}return e
end
end
do
local I,a,ah,d,qC,s=Sim.coldEnv[5438]()
zOo[38]=function()local b,p=a.st.hero,ah.mate()local P=ah.heirs()local e={{'h',d(-3954)},{'t',d(-13092)}}if P[1]=='far'then e[#e+1]={'s',d(-13093)};return e end
e[#e+1]={'s',d(-13094)}for B,z in ipairs(P)do
local aY=z=='sp'and a.People.name(p)or ah.kidName(a.st.fam.kids[z])..' · '..ah.age(a.st.fam.kids[z])local r=qC(b.testament,z,p)
local j,v=I.share(z)e[#e+1]={'b',aY,function()if b.dead then return end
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
local E,a,aK,ab,b5,cc,d,da,dl,ew,g9,gW,gj,h6,h9,hw,iV,j7,k8,nW,xG=Sim.coldEnv[5409]()
zOo[42]=function()local c=E.town()local t,we=da(),j7()local e={{'h',d(-4344)}}if not iV(c)then e[#e+1]={'t',d(-462)};return e end
local du={}for L,j in pairs(t.loc)do if L//100==c.id and j>0 then du[#du+1]=L%100 end end
table.sort(du)for B,z in ipairs(du)do
local L=c.id*100+z
e[#e+1]={'b',d(-4346)..ab(z)..' x'..t.loc[L],function()if z==7 and aK(7)>0 then return cc(d(-4270))end
if gj(z)then return cc(d(-4276))end
t.loc[L]=t.loc[L]>1 and t.loc[L]-1 or nil
b5(z)end}end
du={}for z in pairs(we)do if h9[z]and aK(z)>(h6(z)and 1 or 0)then du[#du+1]=z end end
table.sort(du)
if#du>0 then e[#e+1]={'gap',8}end
for B,z in ipairs(du)do
e[#e+1]={'b',d(-4347)..ab(z),function()local r=t.w[z]if ew(z)then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;if aK(z)==0 then t.w[z]=nil elseif r then t.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4339)}end
return e
end
zOo[43]=function(z)local v,o,l,m,H,f,fX,J,j,x=h9[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(v),tonumber(o),tonumber(l),tonumber(m),tonumber(H),tonumber(f),tonumber(fX),tonumber(J),tonumber(j),x
end
zOo[44]=function(c,z)local ah,t=k8(c),da()
local p=ah.q
if not p then
p={}local dH=gW()for g=1,dl do p[g]=hw(c,g,ah,dH)end
ah.q=p
end
return p[z]-(t.b[c.id*100+z]or 0)end
zOo[45]=function(z)
if z==1 then return a.st.hero.stock>=2 end
local bU=h9[z]:match('b(%d)')if bU then return da().bag==tonumber(bU)end
return aK(z)>0
end
zOo[55]=function()local w=nW()if not w then return end
local o=g9:get(w.m)return setmetatable({},{__index=function(B,g)
if g=='cond'then return w.c elseif g=='town'then return w.t elseif g=='kind'then return o.k elseif g=='name'then return o[1]elseif g=='tank'then return o.k=='car'and 20 or nil elseif g=='fuel'then return o.k=='car'and(w.fuel or 20)or nil end
end,__newindex=function(B,g,h)if xG[g]then w[xG[g]]=h end end})
end
end
do
local E,G,K,M,N,R,Y,a,aJ,aN,at,bj,bn,cG,d,df,hV,hn,ip,ly,nJ,s,sR,wt,y,zZz=Sim.coldEnv[5419]()
zOo[46]=function(w)if type(w)=='table'then return d(w[1],w[2])end return d(w)end
zOo[47]=function(i6)local q=a.st
local aR=q.hero.town
local o=zZz.qV2[i6 and 2 or 1]if o and o.from==aR and o.st==q then return o end
o={from=aR,st=q,km={[aR]=0},prev={}}
local b6,bQ=o.km,{}while true do
local V
for z=1,#q.towns do if b6[z]and not bQ[z]and(not V or b6[z]<b6[V])then V=z end end
if not V then break end
bQ[V]=true
for B,n in ipairs(K.roadsOf(V))do
if not i6 or n[4]==1 then
local cb=n[1]==V and n[2]or n[1]local v=b6[V]+n[3]
if not b6[cb]or v<b6[cb]then b6[cb]=v;o.prev[cb]=n end
end
end
end
zZz.qV2[i6 and 2 or 1]=o
return o
end
zOo[48]=function(g,as)local q=a.st
local i,e=E.town(),q.towns[as]local b6,aF,dB,hZ
if g==1 then
if a.year()<1928 or not(y.has(i,'bus')and y.has(e,'bus'))then return end
b6=df().km[as]if not b6 then return end
aF,dB,hZ=b6*2+20,b6*3,6
elseif g==2 then
b6=df(true).km[as]if not b6 then return end
if not(y.has(i,'train')and y.has(e,'train'))then return 0,0,-1 end
aF,dB,hZ=b6+30,b6*4,8
elseif g==3 then
if y.count(i,'port')==0 or y.count(e,'port')==0 then return end
b6=K.dist(i.cells[1],e.cells[1])*K.KM
aF,dB,hZ=b6*3+40,b6*2,6
else
b6=K.dist(i.cells[1],e.cells[1])*K.KM
if a.year()<1938 or b6<40 or y.pop(i)<1500 or y.pop(e)<1500 then return end
aF,dB,hZ=b6//4+45,N(18*R,b6*8),5
end
local j=bj(q.seed,q.day,i.id*32+as,g)%hZ
local dm=g==2 and a.Trade.pass(i.id,as)
return dm and 0 or a.Living.fare(a.px(N(3*R,dB))),aF,g==2 and j+1 or j
end
zOo[49]=function()local q,c=a.st,E.town()
local e={{'h',d(-8926)}}local bP={}for z=1,#q.towns do
if z~=c.id then
local an,pd,nR
for g=1,4 do
local dB,aF,hZ=sR(g,z)if dB and hZ>=0 and(not an or dB<an)then an,pd,nR=dB,g,aF end
end
if an then bP[#bP+1]={z,an,pd,nR}end
end
end
table.sort(bP,function(h,m)if h[2]~=m[2]then return h[2]<m[2]end return h[1]<m[1]end)if#bP==0 then e[2]={'t',d(-8927)}end
for B,n in ipairs(bP)do
local p=q.towns[n[1]]e[#e+1]={'b',y.name(p),function()zZz.cm1=1
s.back()local al=s.stack[#s.stack]if al[1]=='trip'then al[2]=n[1]else s.go('trip',n[1])end
end,d(-837)..a.money(n[2])}e[#e+1]={'s',G(nJ[n[3]][3])..' · ~'..a.span(n[4])..' · '..K.natName(K.natOf(p))}
end
return e
end
zOo[56]=function()local b=a.st.hero
local w=a.Things and a.Things.vehicle and a.Things.vehicle()or b.ride
if type(w)=='table'and(w.town==nil or w.town==b.town)then return w end
end
zOo[57]=function(as)local q,b,c=a.st,a.st.hero,E.town()local ie=q.towns[as]local e={{'h',a.F(d(-8896),y.name(ie))}}if bn()then e[2]={'t',d(-8897)};return e end
if as==c.id then e[2]={'t',d(-8898)};return e end
if E.held(b)then e[2]={'t',E.held(b)};return e end
local af=K.route(c.id,as,'foot')local sW,b6,V={},0,c.id
for B,n in ipairs(af and af.legs or{})do
V=n[1]==V and n[2]or n[1]b6=b6+n[3]if V~=as then sW[#sW+1]=y.name(q.towns[V])end
end
local bq=K.natOf(ie)
e[#e+1]={'t',a.F(d(-8899),a.cap(y.class(ie)),y.pop(ie),K.natName(bq),b6)..(#sW>0 and' '..a.F(d(-8900),table.concat(sW,', '))or'')
..(bq~=K.natOf(c)and' '..d(-8901)..(ly(bq)and' '..d(-8902)or'')or'')}e[#e+1]={'b',d(-8903),function()aN.start('foot',as)end,a.span(b6*15),not af and d(-670)or nil}
local w=ip()if w then e[#e+1]={'b',d(-8904)..wt(w),function()aN.start('ride',as)end,nil,not af and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8905),d(-8906),d(-8907)},zZz.cm1,function(g)zZz.cm1=g end)
if zZz.cm1==1 then
local c7
for g=1,4 do
local dB,aF,hZ=sR(g,as)if dB then
c7=true
if hZ<0 then e[#e+1]={'b',d(-8908),nil,nil,d(-8909)}
else
local gX=q.min+aF>a.DAY
e[#e+1]={'b',G(nJ[g][3])..' · '..(gX and d(-8910)or G(nJ[g][5])),function()aN.buy(g,as)end,a.money(dB+(gX and 4*R or 0)),hZ==0 and d(-8911)or nil}e[#e+1]={'s',d(-8912)..a.span(aF)..(gX and d(-8913)or'')..(hZ>0 and' · '..d(-8914)..hZ or'')}
end
end
end
if not c7 then e[#e+1]={'t',d(-8915)}end
e[#e+1]={'s',d(-8916)}
e[#e+1]={'b',d(-8917),s.link('tickets')}elseif zZz.cm1==2 then
if w then
local k_=w.kind=='car'e[#e+1]={'t',wt(w)..': '..d(-4367)..w.cond..'/10'..(k_ and d(-8918)..(w.fuel or 0)..'/'..(w.tank or 20)or'')}
if k_ and(w.fuel or 0)<(w.tank or 20)then e[#e+1]={'b',cG(d(-8919)),aN.service}elseif w.cond<9 then e[#e+1]={'b',d(-4369)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*R),aN.service}end
else e[#e+1]={'t',d(-4375)}end
if at.cars then e[#e+1]={'b',d(-8920),s.link('cars')}end
else
local W,dR,bH,eY=hn(as)e[#e+1]={'t',dR}if eY then e[#e+1]={'s',eY>=55 and d(-8921)or eY>=35 and d(-8922)or d(-8923)}end
if W then e[#e+1]={'b',d(-8924)..y.name(q.towns[bH[1]==c.id and bH[2]or bH[1]]),function()aN.lift(as)end,a.span(bH[3]*(a.year()<1925 and 6 or 2)+10)}end
e[#e+1]={'b',d(-8925),function()
if q.min+60>=a.DAY then return aJ(d(-8834))end
q.min=q.min+60;b.energy=N(0,b.energy-3)end}end
return e
end
zOo[58]=function(as)local q,c=a.st,E.town()local g2=K.roadsOf(c.id)if#g2==0 then return false,d(-8833)end
if q.min>=900 then return false,d(-8834)end
local m=a.year()local eY=Y((m<1925 and 18 or m<1950 and 34 or m<1990 and 52 or 36)+M(3,#g2)*10+E.q(5)*6,5,85)local n=bj(q.seed,q.day*16+q.min//60,c.id,911)
if n%100>=eY then return false,d(-8835),nil,eY end
local af=as and as~=c.id and K.route(c.id,as,'foot')local bH=af and af.legs[1]or g2[n//100%#g2+1]
local k5=bH[1]==c.id and bH[2]or bH[1]return true,d(-8836)..y.name(q.towns[k5]),bH,eY
end
zOo[63]=function()if bn()then return{{'img',0,hV}}end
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
local G,I,I4,a,aX,d,jJ,mM,s=Sim.coldEnv[5447]()
zOo[51]=function(b)local C=b.job
local g=C and G.at(a.st.towns[C.town],C.plot)local n=a.Career.field(C)or 8
if n>7 then n=8 end
if n==1 and C.tier<2 or n==3 and C.tier<3 then n=8 end
return n,g
end
zOo[52]=function()local b=a.st.hero
local n=jJ(b)
local e={{'h',aX.post(b)or d(-13565)},{'t',a.T(mM[n][2])},s.action(I4,nil,nil,a.T(mM[n][1]),d(-13566))}if n==7 then e[#e+1]={'r',d(-13567),a.money(a.Money.limit())}end
if n==6 and I.pass(b.town,b.job.town)then e[#e+1]={'s',d(-13568)..' '..b.railUntil-a.st.day}end
return e
end
end
do
local K,a=Sim.coldEnv[5380]()
zOo[53]=function(bH,b1)local G=a.st.towns
if b1.from and a.year()<b1.from then return end
if b1.rail and bH[4]~=1 then return end
if b1.tag and not(a.Town.has(G[bH[1]],b1.tag)and a.Town.has(G[bH[2]],b1.tag))then return end
local b6=bH[3]local dm=b1.rail and a.Trade and a.Trade.pass(bH[1],bH[2])
return b6*b1.per+b1.add,dm and 0 or b6*b1.fare,b6*b1.tire//10
end
zOo[54]=function(aR,as,le)local G=a.st.towns
local an,eE,bQ={[aR]=0},{},{}while true do
local V
for z,v in pairs(an)do if not bQ[z]and(not V or v<an[V]or v==an[V]and z<V)then V=z end end
if not V or V==as then break end
bQ[V]=true
for B,n in ipairs(K.roadsOf(V))do
local cb=n[1]==V and n[2]or n[1]local A
for B,b1 in ipairs(K.MODES)do
if not le or b1.id==le then
local aF=K.leg(n,b1)if aF and(not A or aF<A)then A=aF end
end
end
if A and(not an[cb]or an[V]+A<an[cb])then an[cb]=an[V]+A;eE[cb]={V,n}end
end
end
if not an[as]then return end
local gA,V={},as
while V~=aR do table.insert(gA,1,eE[V][2]);V=eE[V][1]end
return{mins=an[as],legs=gA,first=#gA>0 and(gA[1][1]==aR and gA[1][2]or gA[1][1])or as}end
end
Sim.ov=zOo error('',0)
