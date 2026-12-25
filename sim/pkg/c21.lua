local zOo={}
do
local a,cL,d=Sim.coldEnv[5382]()
zOo[1]=function(e,c)local b=a.st.hero
for B,i in ipairs({{'eyes',1,300,{'03W','03W'}},{'ears',2,400,{'03X','03X'}}})do
local z=i[1]local w=cL.get(b,z)if w>=1 and w<=i[2]and not(b.aid and b.aid[z])then
local N=a.px(i[3])e[#e+1]={'b',a.T(i[4]),function()if b.cash<N then return a.note(d(-226))end
a.pay('hero',{c.id,'biz'},N,'care')cL.give(b,z)a.note(z=='eyes'and d(-227)
or d(-228))end,a.money(N),b.cash<N and d(-226)or nil}end
end
end
end
do
local a,d,y=Sim.coldEnv[5387]()
zOo[2]=function(b)if not b.ill then return d(-512)end
if b.ill.sev==2 then return d(-513)end
if b.ill.len<=b.ill.days+1 then return d(-514)end
end
zOo[3]=function(b)if(b.dress or 0)>60 then return d(-529)end end
zOo[4]=function(b,c,j,h)if not(h and y.isOpen(c,h))then return d(-627)end
local g,f=y.at(c,h)if g.cap==0 or g.cap>8 then return d(-633)end
if y.numOf(f)>0 then return d(-634)end
if y.ownerOf(f)==2 then return d(-635)end
if b.cash<y.price(c,h)then return a.F(d(-636),a.money(y.price(c,h)))end
end
zOo[5]=function(b,c,j,h)local g,f=y.at(c,h or 0)if not g then return d(-648)end
local aU=y.ownerOf(f)if aU==2 then return d(-649)end
if aU==1 then return d(-650)end
if y.condOf(f)==0 then return d(-651)end
if y.stageOf(f)==1 then return d(-652)end
if b.cash<y.price(c,h)then return a.F(d(-653),a.money(y.price(c,h)))end
end
end
do
local a,bh,d=Sim.coldEnv[5388]()
zOo[6]=function(b,c,j,f)local am=bh(b,c,j,f)if am then return am end
if f.last==a.st.day then return d(-730)end
end
end
do
local Dq,E,Iu,a,ab,at,d,hQ,s,y=Sim.coldEnv[5397]()
zOo[7]=function(c,j,g)local b=a.hash(c.id,j,77,a.st.seed or 0)local bi=a.st.y0
local lE=bi-15-b%50
local Fg=lE+4+b//7%math.max(1,bi-lE-5)
local aA={n=1+b//13%12,s=1+b//31%16}local k,x=ab.pairs(aA)local eF={lE,a.T(k),a.T(x),a.lower(a.T(g.name)),Fg}local function eY(K,m1)local O=Dq:get(K);return a.F(a.T(O[1+b//m1%#O]),table.unpack(eF))end
local eG=(g.cat=='home'or g.cat=='prod'or g.cat=='trade')and g.cat or'other'
local l=eY(eG,3)..' '..eY((eG=='prod'or eG=='trade')and b%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(c)if i and b%2==0 then l=eY(eG,3)..' '..a.F(d(-914),i)end
return l..' '..eY('left',11)end
zOo[16]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-855)}}local function aN(c,av,bw)e[#e+1]={'b',av,function()s.mapAt(c,bw)end}end
e[#e+1]={'b',d(-852),s.link('compare')}aN(E.town(),d(-856)..y.name(E.town()))
if b.home then local c=q.towns[b.home.town];aN(c,d(-857)..y.name(c)..', '..a.T((y.at(c,b.home.plot)).name),b.home.plot)end
if b.job then local c=q.towns[b.job.town];aN(c,d(-858)..y.name(c)..', '..a.T((y.at(c,b.job.plot)).name),b.job.plot)end
if at.estates then e[#e+1]={'b',d(-859),s.link('estates')}end
return e
end
zOo[18]=function(t,fq,fY,l)local function ab(O)local F={}
for g=1,#O,2 do F[g]=fq+O[g]*l//100;F[g+1]=fY+O[g+1]*l//100 end
return F
end
local function kp(O,fD)t:polygon(ab(O),{fill=true,color=fD and 0 or nil})end
local function rg(h,m,n,fD)t:circle(fq+h*l//100,fY+m*l//100,n*l//100,{fill=true,color=fD and 0 or nil})end
rg(374,72,32)kp({240,150,440,250,240,350,40,250})t:polygon(ab({40,257,240,357,240,388,40,288}),{})for g=1,2 do local v=g*10;t:line(fq+40*l//100,fY+(257+v)*l//100,fq+240*l//100,fY+(357+v)*l//100)end
kp({240,357,440,257,440,288,240,388})local function u9(ct,bJ,L,mJ,n,l1,vX)
kp({ct,bJ-7,n+8,l1+3,L-8,mJ+3},true)kp({ct,bJ,n,l1,L,mJ})local dF=bJ+vX
local function by(a1,bi,c)return a1+(ct-a1)*(100-c)//100,bi+(bJ-bi)*(100-c)//100 end
local cc,cd=by(L,mJ,vX*100//(mJ-bJ))local ba,a2=by(n,l1,vX*100//(l1-bJ))local r=ba-cc
kp({ct,bJ+6,ba-5,a2,cc+r*78//100,dF+9,cc+r*60//100,dF-4,cc+r*42//100,dF+12,cc+r*24//100,dF-2,cc+5,cd},true)end
u9(210,56,96,228,326,222,56)u9(126,128,60,254,198,244,34)u9(320,112,246,240,412,250,40)local aM={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for g=1,#aM-5,3 do
local a1,bi,sN,aY,az,ql=aM[g],aM[g+1],aM[g+2],aM[g+3],aM[g+4],aM[g+5]local bW,b2=aY-a1,az-bi
local k=math.max(1,math.floor(math.sqrt(bW*bW+b2*b2)))local ct,bJ=-b2*100//k,bW*100//k
kp({a1+ct*sN//200,bi+bJ*sN//200,aY+ct*ql//200,az+bJ*ql//200,aY-ct*ql//200,az-bJ*ql//200,a1-ct*sN//200,bi-bJ*sN//200},true)
rg(aY,az,ql//2,true)end
local function nV(bl,aL,b)local function eP(u)local c=b//3
local ap={bl,aL-b-u}local dQ={}for j=1,3 do
local m=aL-b+j*c-c//5
local f6=b*(4+j*5)//40
dQ[#dQ+1]={f6+u,m+u}if j<3 then dQ[#dQ+1]={f6*5//10+u,m-c//6+u}end
end
for B,p in ipairs(dQ)do ap[#ap+1]=bl+p[1];ap[#ap+1]=p[2]end
for j=#dQ,1,-1 do ap[#ap+1]=bl-dQ[j][1];ap[#ap+1]=dQ[j][2]end
return ap
end
kp(eP(5),true)kp({bl-7,aL-8,bl+7,aL-8,bl+7,aL+12,bl-7,aL+12},true)kp(eP(0))kp({bl-3,aL-8,bl+3,aL-8,bl+3,aL+8,bl-3,aL+8})
end
nV(118,266,78);nV(170,298,52);nV(362,264,70);nV(318,302,44)end
zOo[19]=function()local e={{'img',424,function(t,h,m,r)hQ(t,240-240*98//100,m-36,98)s.mid(0,480,m+348,'LIFE17',44,true)s.mid(0,480,m+393,s.pick(464,20,Iu()),20)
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
local Ae,E,G,R,U,W,a,ab,ak,cE,d,g8,gN,gf,jI,kU,y=Sim.coldEnv[5404]()
zOo[8]=function()local t=ak:get('gifts');return t[U.gift or 1]or t[1]end
zOo[45]=function(f)local e=gN(f)if e then return e end
if U.p~=f or U.ru~=a.ru then g8.open(f)end
local b=a.st.hero
e={gf(f)}if U.said then e[#e+1]={'s',U.said}end
if U.line and U.line~=''then e[#e+1]={'t',U.line}end
if U.note then e[#e+1]={'s',U.note}end
if U.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',U.askText}for g,i in ipairs(ak:get('ask'..U.ask)[2])do e[#e+1]={'b',cE(G(i[1])),function()g8.answer(f,g)end}end
e[#e+1]={'b',d(-2790),function()U.ask,U.note=nil,nil end}return e
end
if U.mode=='gift'then
e[#e+1]={'s',d(-2791)}if not y.has(E.town(),'goods')then
e[#e+1]={'t',d(-2792)}
else
for g,t in ipairs(ak:get('gifts'))do
U.gift=g
e[#e+1]={'b',G(t[1]),function()U.gift=g;if kU('present',f)then U.mode=nil end end,a.money(t[2]*R),(W.can(W.by.present,nil,f))}end
end
return Ae(e)end
if U.mode=='help'then
e[#e+1]={'s',d(-2793)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=W.by[z]e[#e+1]={'b',a.T(i.name),function()kU(z,f)end,jI(i),(W.can(i,nil,f))}end
local am=a.st.day-(f.helpDay or-99)<14 and d(-2794)
or b.hasRec and d(-2795)or nil
e[#e+1]={'b',d(-1335),function()f.helpDay=a.st.day;b.hasRec=true
a.news({'0hi','0hi'},0,ab.pairs(f))
U.said,U.note=nil,nil
U.line=d(-2797)end,nil,am}return Ae(e)end
e[#e+1]={'s',a.F(d(-2798),a.span(W.by[f.last~=a.st.day and'talk'or'chat'].mins))}
local t={'g'}for B,p in ipairs(ak:get('topic'))do t[#t+1]={G(p[2]),function()g8.say(f,p[1])end}end
e[#e+1]=t
local function bZ(A)return function()U.mode,U.said,U.note=A,nil,nil end end
t={'g',{d(-2774),function()kU('lesson',f)end},
{d(-2799),function()kU('treat',f,true)end},{d(-2800),bZ('gift')}}if f.rel>=55 then t[#t+1]={d(-2801),bZ('help')}end
e[#e+1]=t
return e
end
end
do
local E,G,R,S,a,aB,aC,aK,ag,ah,cD,cr,d,d4,dr,fg,hm,kI,mc,qC,s,y=Sim.coldEnv[5409]()
zOo[9]=function(b)if not b.inj then return d(-4670)end
if b.inj.c then return d(-4671)end
return cD()end
zOo[10]=function(b)if b.edu<3 then return d(-4726)end end
zOo[41]=function(c,cu)if y.has(c,'study'..cu)then return cu end
if cu==2 and a.year()>=1978 and y.has(c,'mail')then return 4 end
if cu==3 and a.year()>=1998 and y.has(c,'mail')and y.has(c,'bank')then return 5 end
end
zOo[42]=function(b,c,j,h)local Q=b.edu<3 and hm(c,b.edu+1)if b.course or not Q then return d(-4721)end
if h then
if not(b.job and b.job.town==c.id)then return d(-4722)end
if c[d4(b)[2]]<mc[Q]then return d(-4723)end
elseif b.cash<mc[Q]then return ah(d(-256),a.money(mc[Q]))end
end
zOo[43]=function()local b,c,U=S(),E.town(),fg:get('course')local e={{'h',d(-458)},{'r',d(-988),a.cap(G(ag.edu[b.edu+1]))..ah(d(-4731),b.edu+1,b.stats[4])}}
local o=b.course
local function ad(h)e[#e+1]=h end
if o then
local p=a.st.towns[o.town]ad({'t',G(U[o.kind])..' · '..y.name(p)})ad({'bar',d(-4732),o.done*100//o.need,o.done..'/'..o.need})if o.town==c.id or o.kind>3 then
ad({'t',ah(d(-4733),o.miss)})
if o.kind<=3 then ad(cr('study'..o.lv,nil,d(-4734)))end
else
ad({'t',ah(d(-4735),o.miss)})
local am=not hm(c,o.lv)and d(-4721)or b.cash<12*R and ah(d(-256),a.money(12*R))or nil
ad({'b',d(-4736),function()aB(-12*R,'gov','study');o.town,o.kind=c.id,hm(c,o.lv)end,a.money(12*R),am})
ad(dr(d(-4737)..y.name(p),'trip',o.town))end
ad(dr(d(-4738),'ask',{d(-4739),d(-4740),d(-4741),function()b.course=nil end}))
if b.bond then ad({'s',ah(d(-4742),b.bond.w)})end
return e
end
if b.edu>=3 then
ad({'t',d(-4743)})
if y.has(c,'study3')then ad(cr('seminar'))end
return e
end
local cu=b.edu+1
local Q=hm(c,cu)if Q then
ad({'t',G(U[Q])})ad({'s',ah(d(-4744),qC[Q])})
ad(cr('enrol',nil,d(-4745)..' · '..a.money(mc[Q])))if b.job then ad(cr('enrol',true,d(-4746)))end
else
ad({'t',(cu==3 and d(-4747)or cu==2 and d(-4748)or d(-4749))..d(-4750)})
end
if Q~=cu then
local cb=aC.near('study'..cu)if cb[1]then ad({'t',d(-4751)})end
for B,u in ipairs(cb)do ad({'b',y.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,d(-4752)..a.money(mc[cu])})end
end
return e
end
zOo[49]=function()local cK=aC.temper().have
local e={{'h',d(-4793)},{'s',d(-4794)}}for B,g in ipairs(kI)do
if cK[g]then
local v=aK:get(g)e[#e+1]={'r',G(v.n),tostring(cK[g])}e[#e+1]={'s',G(v.d)}end
end
table.insert(e,3,{'t',#e>2 and d(-4795)
or d(-4796)})return e
end
end
do
local W,a,d,s,ua=Sim.coldEnv[5415]()
zOo[11]=function(b,c,B,j)if not ua(c,j)then return d(-8141)end
if b.did['ruin'..c.id..':'..j]==a.st.day then return d(-8142)end
end
zOo[12]=function(b,c,B,j)if not ua(c,j)then return d(-8141)end end
zOo[13]=function(i,j,eT)local am=W.can(i,nil,j)return{'b',a.T(i.name),function()local Y=W.run(i,nil,j)if a.st.hero.dead then a.forget();s.home('dead')elseif Y and i.id=='ruin_sleep'then a.save();s.home('hero')end
end,nil,am}end
end
do
local S,aK,dh=Sim.coldEnv[5416]()
zOo[14]=function(g)local b=S()if g=='eye'then return dh.get(b,'eyes')==2 and 1 or nil end
local A=aK[g]if not A then local c=b.traits;return c and c[g]or nil end
if dh.get(b,A[1])~=A[2]then return nil end
return b.aid and b.aid[A[1]]and 2 or 1
end
end
do
local P,y=Sim.coldEnv[5427]()
zOo[15]=function(c,g)return P(500,y.cost(c,g)//10)end
end
do
local E,FB,J,P,R,S,a,bf,bs,cz,d,e1,fO,fj,fk,iG,q8,s,y,yV=Sim.coldEnv[5413]()
zOo[17]=function()local o,c=fj(),E.town()local X,C=o.of,q8()
local e={{'h',d(-7251)}}if not X and not C then e[2]={'t',d(-7353)};return e end
local O=e1:get('stance')local kh=X and(20+fk(c)*15)*R or(4+fk(c)*3+(C and C.tier or 1)*4)*R
for g=1,3 do
e[#e+1]={'b',(o.st==g and'[x] 'or'[  ] ')..a.T(O[g][1]),function()o.st=g end,g==3 and'+'..a.money(kh)..d(-825)or nil}e[#e+1]={'s',a.T(O[g][2])}end
e[#e+1]={'bar',d(-7354),X and X.susp or o.dirt}local cl=cz(c)
e[#e+1]={'s',(o.st==1 and C and a.F(d(-7355),P(1,12-o.honor))or'')..d(-7356)..(cl<=3 and d(-7357)or cl<=7 and d(-5714)or d(-7358))..d(-7359)}
return e
end
zOo[46]=function(j)local c,o,b=E.town(),fj(),S()
local g,f=y.at(c,j or 0)if not g or y.ownerOf(f)~=1 then return{{'h',d(-7427)},{'t',d(-7428)}}end
local nf=y.price(c,j)local cv,uT=nf*70//100,nf*30//100
local t=FB(c)local e={{'h',a.F(d(-7429),a.T(g.name))},
{'t',d(-7430)},
{'r',d(-7431),a.money(cv)},{'r',d(-7432),a.money(uT)},{'s',({d(-7433),d(-7434),
d(-7435)})[t]}}local bP=a.st.day//7
o.tb=o.tb or{}local dy=o.tb[c.id]==bP and d(-7436)or b.cash<nf and a.F(d(-4297),a.money(nf))or nil
e[#e+1]={'b',d(-7437),function()o.tb[c.id]=bP
if t==3 or t==2 and bf(c.id)<20 then
if t==3 then
bf(c.id,-6)if cz(c)>=6 then iG('bribe',c.id,uT,{'1pw','1pw'});a.note(d(-7438));return end
a.note(d(-7439));return
end
a.note(d(-7440));return
end
a.pay('hero',{c.id,'gov'},cv,'sale');a.pay('hero','world',uT,'bribe')c.plots[j]=f&~(3<<16)|2<<16
y.touch(c)bs({'1qH','1qH'},c.id,g.name)a.note(a.F(d(-7442),a.T(g.name)))
s.back()end,nil,dy}return e
end
zOo[54]=function(c,r)if r=='big'then return y.pop(c)>=600 end
if r=='rare'then return a.hash(a.st.seed,c.id,771)%4==0 end
if r=='rail'then return not y.rail(c)end
return r==''or J.around(c,r)>0
end
zOo[55]=function(c,g)local r=fO:get(g)if a.year()<r[4]or not yV(c,r[5])then return false end
for B,t in ipairs(fj().gw)do if t.c==c.id and(t.k==g or not t.e)then return false end end
if g=='rail'then for B,n in ipairs(J.roadsOf(c.id))do if y.rail(a.st.towns[n[1]==c.id and n[2]or n[1]])then return true end end return false end
return true
end
zOo[56]=function(c,g)local o=fj()local t={k=g,c=c.id,p=0,y=a.year(),me=0}o.gw[#o.gw+1]=t
bs({'1pG','1pG'},0,fO:get(g)[1],y.pair(c))
return t
end
end
do
local a,kr,ls,nm,oR,pR,tZ,zZz=Sim.coldEnv[5407]()
zOo[20]=function()if not(ctx and ctx.storage)then return end
if zZz.iO0==nil then
local l=kr(oR)local Y,b=pcall(a.parse,l or'')if Y and type(b)=='table'and b.v and type(b.age)=='number'and type(b.year)=='number'then zZz.iO0=b
else zZz.iO0=a.saved()and''or false end
end
if not zZz.iO0 then return end
if type(zZz.iO0)=='table'then
local Y,aa=pcall(a.Hero.name,zZz.iO0)return Y and type(aa)=='string'and aa..', '..zZz.iO0.age..' · '..zZz.iO0.year or''end
return zZz.iO0
end
zOo[23]=function(l)if type(l)~='string'or l:sub(1,3)~='S2{'then return end
local k=tonumber(l:match('\n#(%d+)$'))if k and math.type(k)=='integer'and k<2147483647 then return k end
end
zOo[24]=function()local i,e=kr(ls),kr(nm)
local h,m=pR(i)or-1,pR(e)or-1
zZz.p51=math.max(zZz.p51 or 0,h,m)if m>h then return e,nm,i,ls end
return i,ls,e,nm
end
zOo[25]=function()if not(ctx and ctx.storage)then return end
if zZz.kK2 then return kr(zZz.kK2)end
local i=tZ()if pR(i)then return i end
end
end
do
local Ig,a,cW,d,rQ,s,zZz=Sim.coldEnv[5421]()
zOo[21]=function(cj)return function()zZz.oo0,s.page=cj,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
zOo[22]=function()local e=Ig()table.insert(e,{'g',{d(-10038),cW('slots')},{d(-10052),rQ(2)},
{d(-10061),cW('help')},{a.ru and'English'or'Русский',function()a.setLang(not a.ru)end},{d(-10072),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-10070));pcall(ctx.quit,ctx)end}})
return e
end
end
do
local E,G,GL,J,M,P,R,S,a,aB,ag,ah,au,bg,ci,d,dD,gu,jW,jw,oY,qZ,s,vp,wu,y,ya,yb,zZz=Sim.coldEnv[5411]()
zOo[26]=function()local A,q=dD(),a.st
local i=A.a
if not i then
i={{k=1,p=1000,v=1000,h={}}}A.a=i
for z,c in ipairs(q.towns)do
local ay=y.count(c,'plant')>0 and ag.by.plant or y.count(c,'factory')>0 and ag.by.factory or y.count(c,'mine')>0 and ag.by.mine
if ay and#i<7 and bg(q.seed,z,901)%4>0 then
local w=320+bg(q.seed,z,902)%40*40
i[#i+1]={k=2,c=z,u=ay,b=(#i+q.seed)%12+1,p=w*(70+bg(q.seed,z,903)%70)//100,v=w,o=w,h={}}end
end
if i[3]then i[3].x=q.day+60+a.rnd(490)end
end
local m,cx=a.year(),{}
for B,p in ipairs(i)do cx[p.k]=true end
if m>=1971 and not cx[3]then
for o=1,M(4,q.nn or 1)do
local w=500+bg(q.seed,o,905)%30*120
if o~=J.natOf(q.towns[1])then i[#i+1]={k=3,c=o,p=w,v=w,h={}}end
end
end
if m>=1976 and not cx[4]then i[#i+1]={k=4,p=2000,v=2000,h={}}end
if m>=2010 and not cx[5]then i[#i+1]={k=5,p=360,v=360,h={}}end
return i
end
zOo[27]=function(p)return jW:get('brand')[p.b]end
zOo[28]=function(p)if p.k==2 then return'«'..G(qZ(p))..'»'end
if p.k==3 then return G(jW:get('coin')[(p.c-1)%8+1])..' · '..J.natName(p.c)end
return p.k==1 and d(-5990)or p.k==4 and d(-5991)or d(-5992)end
zOo[29]=function(p)if p.k==2 then return G(ag.list[p.u].name)..', '..y.name(a.st.towns[p.c])end
return p.k==3 and d(-5993)or p.k==1 and d(-5994)or p.k==4 and d(-5995)
or d(-5996)end
zOo[30]=function(A)local u=A.nw
local p=u and A.a[u[2]]if not u or a.st.day-u[1]>=14 then return end
if u[3]==11 then return d(-6009)end
if u[3]==10 then return jw(p)..d(-6011)end
if u[3]==9 then return jw(p)..d(-6012)end
return jw(p)..': '..G(jW:get(u[3]>4 and'bad'or'good')[(u[3]-1)%4+1])end
zOo[31]=function(t,p,h,m,r,b)local fo,ev,e9=p.h,p.p,p.p
for B,w in ipairs(fo)do ev,e9=M(ev,w),P(e9,w)end
if(e9-ev)*16<p.p then ev,e9=ev-p.p//20-1,e9+p.p//20+1 end
local k,ap=#fo+1,{}for g=1,k do
local w=fo[g]or p.p
ap[#ap+1]=h+(g-1)*r//P(1,k-1);ap[#ap+1]=m+b-(w-ev)*b//(e9-ev)end
if k>1 then t:polyline(ap)end
end
zOo[32]=function(p)local D=p.h[P(1,#p.h-3)]or p.p
local k=(p.p-D)*100//P(1,D)return(k>0 and'+'or'')..k..'%'end
zOo[33]=function()local A,c=dD(),E.town()local i=vp()local N=0
for j,D in pairs(A.own)do N=N+wu(i[j],D.n)end
local e={{'h',d(-6013)},{'s',d(-6014)},{'t',d(-6015)..au(N)},s.tabs({d(-6016),d(-6017),d(-6018)},zZz.cj0,function(g)zZz.cj0=g end)}
if zZz.cj0==3 then
local dB
for j=1,#c.plots do
if ci(c,j)then
local K,r=c.id*1000+j,y.price(c,j)local p=A.ipo[K]dB=true
e[#e+1]={'r',G(y.at(c,j).name),d(-6019)..au(r)..(p and ah(d(-6020),p.s)or'')}if p then e[#e+1]={'bar',d(-6021),p.m,p.m>=50 and d(-6022)or p.m>=15 and d(-6023)or d(-6024)}end
local t={'g'}for B,l in ipairs{10,25,40}do
t[#t+1]={l..'%',function()if r<5000*R then return a.note(ah(d(-6025),au(5000*R),au(r)))end
if(p and p.s or 0)+l>80 then return a.note(d(-6026))end
local b8=r//100*l*92//100
gu(ah(d(-6027),l),ah(d(-6028),au(b8)),d(-6029),function()
aB('world','hero',b8,'issue')local u=A.ipo[K]or{s=0,m=60}u.s=u.s+l
A.ipo[K]=u
a.news({'1UE','1UE'},0,y.at(c,j).name,u.s)end)end}end
if p then
local o=r//100*p.s*11//10
t[#t+1]={d(-6031),function()
gu(d(-6032),au(o)..'.',d(-6033),function()if S().cash<o then return a.note(ah(d(-4297),au(o)))end
aB('hero','world',o,'issue');A.ipo[K]=nil
end)end}end
e[#e+1]=t
end
end
if not dB then e[#e+1]={'t',d(-6034)}end
return e
end
local dB
for j,p in ipairs(i)do
local D=A.own[j]if zZz.cj0==1 or D then
dB=true
e[#e+1]={'img',64,function(t,h,m,r)s.round(h-8,m,r+16,58)s.bold(h+2,m+6,jw(p),18);s.text(h+2,m+32,D and d(-6035)..D.n..' · '..au(wu(p,D.n))or oY(p),15)
yb(t,p,h+270,m+10,70,38)s.bold(h+352,m+6,au(p.p),17);s.text(h+352,m+32,p.dead and d(-6036)or ya(p),16)s.hit(h-8,m,r+16,58,function()s.go('paper',j)end)end}end
end
if not dB then e[#e+1]={'t',d(-6037)}end
local l=GL(A)if l then e[#e+1]={'s',l}end
return e
end
end
do
local Bh,a,ab,d,qg,rZ,s=Sim.coldEnv[5442]()
zOo[34]=function(g,aX)local f=ab.get()return{'b',aX,function()f[g]=not f[g]end,f[g]and d(-13267)or d(-4587)}
end
zOo[35]=function()local f=ab.get()local e={{'h',d(-13268)},{'s',d(-13269)},
{'b',d(-13270),function()rZ('health',{40,50,65,80,0})end,tostring(f.health)},{'b',d(-13271),function()rZ('floor',{0,100,500,1000,2500,5000})end,a.money(f.floor)},qg('food',d(-13272)),qg('job',d(-13273)),
qg('auto',d(-13274)),qg('quiet',d(-13275)),{'s',d(-13276)},
qg('family',d(-13277)),{'b',d(-13278),ab.target,a.money(f.target)}}if f.target>0 then e[#e+1]={'b',d(-13279),function()Bh(0)end}end
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}
return e
end
end
do
local G,R,S,a,bM,ck,d,ey,gp,nD,s=Sim.coldEnv[5401]()
zOo[36]=function()local l,o=a.st.story,bM.chapter()if not l or not o then return nil end
if l.ended then return d(-1555)end
if l.pend then return d(-1556)end
local i=o.aim and ck(nD(o,l))or''if o.weeks then i=i..' · '..ey(l)..'/'..o.weeks*6 ..d(-1557)end
if o.days then i=i..' · '..(o.here and(l.localDays or 0)or a.st.day-l.day)..'/'..o.days..d(-1558)end
return i
end
zOo[37]=function()local l,o=a.st.story,bM.chapter()if not l or not l.pend or not o then return{{'h',d(-1574)},{'t',bM.aimText()or''}}end
local v=bM.def()local e={{'h',G(v.t)},{'s',d(-1575)..l.ch..d(-1576)..#v},{'gap',6},{'t',ck(gp(o))},{'gap',10}}if l.id=='rebuild'and l.ch==2 then
local v=a.Civic.scales(a.st.towns[l.home])e[#e+1]={'s',a.F(d(-1577),v.clean,v.care,v.safe)}
end
for g,D in ipairs(o.o)do
local kZ
if l.id=='rebuild'and l.ch==2 then
local bm=S().cash-(g==3 and 5 or 15)*R
kZ=bm>=0 and d(-1578)..' '..a.money(bm)or d(-1579)..' '..a.money(-bm)local c=a.st.towns[l.home]local K=({'clean','care','safe'})[g]
local bC,rZ=a.Civic.scales(c)[K],a.Civic.scales(c,({'water','clinic','patrol'})[g])[K]kZ=bC..' → '..rZ..' · '..kZ
end
e[#e+1]={'b',ck(D[1]),function()if bM.choose(g)then
a.save();s.back()if l.id=='rebuild'and l.ch==2 then s.go('local_history',l.home)end
end
end,kZ}end
e[#e+1]={'gap',10}if l.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1580),function()l.off=true;l.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1581),function()l.off=true;s.back()end}
end
return e
end
end
do
local E,G,R,V,a,aC,aN,ah,au,bg,cQ,cj,d,d4,hz,i7,iP,lR,pP,q,rc=Sim.coldEnv[5425]()
zOo[38]=function(k)local l,g=q(),a.W.natOf(E.town())if k then
k=V((l.ht[g]or 0)+k,0,100);l.ht[g]=k>0 and k or nil
end
return l.ht[g]or 0
end
zOo[39]=function(e,k)for B,h in ipairs(hz:get(k))do e[#e+1]=aC(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
zOo[40]=function()local l,c=q(),E.town()local g,e=0,{{'h',d(-12475)},false,{'bar',d(-12476),l.r},{'bar',d(-12477),lR()},
{'s',d(-12478)},i7(1,d(-12479),d(-12480),d(-7425))}for B,w in pairs(l.tf)do if w>=100 then g=g+1 end end
e[2]={'s',G(hz:get(16)[g>=3 and 1 or g>0 and 2 or l.r>=50 and 3 or l.r>=20 and 4 or l.r>0 and 5 or 6])..(l.k>0 and d(-12481)..l.k or'')}
if a.Towns.gone(c)then e[#e+1]={'t',d(-12482)};return e end
if cj[1]==1 then
cQ(e,11)e[10],e[11]={'s',a.Law.risk(c)},{'s',d(-12483)}
if l.pk then
cQ(e,5)e[#e+1]=aC(d(-12484),2)else
for j,h in ipairs(hz:get(4))do e[#e+1]=aC(G(h[1])..d(-12485)..j..d(-12486)..au(h[2]*14//10*R),2,j)end
e[#e+1]={'s',d(-12487)}
end
e[#e+1]={'gap',6}e[#e+1]=aC(d(-12488),20,nil,a.span(180))elseif cj[1]==2 then
for j,A in ipairs(l.g)do aN(e,A,d(-12489)..A.s..d(-12490)..A.l,d(-12491),9,j)end
e[#e+1]={'s',ah(d(-12492),au(l.inc or 0))}if#l.g<5 then
local hl,bt=a.year()*12+a.month(),0
for B,A in ipairs(l.g)do bt=bt|1<<A.n end
for j=1,3 do
local k=bg(a.st.seed,c.id*19+j,hl)%10+1
if bt&1<<k==0 then
local A={n=k,f=k==4 or k==6 or k==9,s=8+bg(a.st.seed,c.id+j*5,hl+1)%22,l=60,c=c.id}bt=bt|1<<k
aN(e,A,d(-12489)..A.s..d(-12493),d(-12494)..au(A.s*2*R),8,A)end
end
end
else
local jg,hs=d4(c)
local w=l.tf[c.id]or 0
e[7]={'bar',a.Town.name(c),w}e[8]={'t',w>=100 and d(-12495)or ah(d(-12496),jg,(function()
local ci=rc()+pP()//2+w//4
return ci>=hs*3//2 and d(-12497)or ci>=hs and d(-12498)or ci*3//2>=hs and d(-12499)or d(-12500)
end)())}if w<100 then
cQ(e,12)e[11]=aC(d(-12501),19,1)end
for z,h in pairs(l.tf)do
local px=h>=100 and d(-12502)or h>=60 and d(-12503)or h>=30 and d(-12504)or d(-12505)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..px..d(-12506)..au(iP(z,h))}end
e[#e+1]={'s',d(-12507)}end
return e
end
end
do
local a,d,s,zZz=Sim.coldEnv[5391]()
zOo[44]=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return zZz.m53 end,function(w)zZz.m53=w end)e[#e+1]={'b',i[4]..' '..a.money(zZz.m53*100),function()local k=zZz.m53*100
s.back();zZz.m53=0
local n=i[5](k)if type(n)=='string'then a.note(n)end
a.save()end,nil,zZz.m53<1 and d(-766)or nil}return e
end
end
do
local HG,a,aM,ab,d,lA,s=Sim.coldEnv[5433]()
zOo[47]=function(b,j)local C=b.job
local z=C and C.team and C.team[j]if z then
for B,f in ipairs(b.pp)do
if f.uid==z and f.work==C.plot and f.town==C.town then return f end
end
end
end
zOo[48]=function()local b=a.st.hero
local e={{'h',d(-5773)},{'s',d(-12851)}}
e[#e+1]={'b',d(-12852),s.link('schoolmates')}for j,lc in ipairs(HG)do
local f=aM.member(b,j)e[#e+1]={'r',a.T(lc),f and ab.name(f)or d(-12853)}if f then
e[#e+1]={'bar',d(-12854),f.rel,f.rel}
e[#e+1]=s.action('teamwork',nil,j,a.T(lA[j]))if j==3 then e[#e+1]=s.action('teamwork',nil,4,a.T(lA[4]))end
end
end
return e
end
end
do
local G,a,aH,aL,ag,b6,cg,d,fe,vd,y,zZz=Sim.coldEnv[5432]()
zOo[50]=function(i)return i and a.st.towns[i.t]end
zOo[51]=function(i)local c=aH(i)if not c or zZz.T0.a~=i then return{{'h',d(-12772)}}end
local g=cg()local sC=aL(c,g)
local e={{'h',a.F(d(-12785),G(g.name))},{'s',y.name(c)..d(-12786)}}local ci=zZz.T0.who=='hero'and g.cap>0 and g.cap<=8 and zZz.T0.w==1 and not a.st.self
if not ci and zZz.T0.c==0 then zZz.T0.c=3 end
local o=zZz.T0.c>0 and b6.crews(c)[zZz.T0.c]local N=o and b6.price(o,sC,zZz.T0.who=='hero')or sC*45//100
local dx=zZz.T0.who=='hero'and vd(c)and y.land(c)or 0
local aG=zZz.T0.at and c.plots[zZz.T0.at]~=0 and y.at(c,zZz.T0.at)
if aG then dx=dx+b6.razeCost(c,aG)end
e[#e+1]={'h',d(-12787)}if ci then
e[#e+1]={'b',(zZz.T0.c==0 and'[x]  'or'[  ]  ')..d(-12788),function()zZz.T0.c=0 end,a.money(sC*45//100)}
e[#e+1]={'s',d(-12789)}
end
b6.crewRows(e,c,sC,zZz.T0.c,function(k)zZz.T0.c=k end,zZz.T0.who)e[#e+1]={'h',d(-12790)}e[#e+1]={'r',d(-953),a.money(N+dx)..(dx>0 and d(-12791)or'')}e[#e+1]={'r',d(-12665),o and a.F(d(-12679),ag.weeks(g)*b6.KIND:get(o.k)[5]//100)or a.F(d(-12792),ag.weeks(g)*10)}
local dP=b6.purse(c,zZz.T0.who)<N+dx and(zZz.T0.who=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',zZz.T0.who=='hero'and a.F(d(-12793),a.money(N+dx))or a.F(d(-12794),a.money(N)),
function()fe(c,g,N)end,nil,dP}if zZz.T0.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(g.cap>0 and'h'or'b',N+dx,function()return fe(c,g,N)end)end
return e
end
end
do
local ah,eM,gj=Sim.coldEnv[5406]()
zOo[52]=function()local x,F=ah(),{}for j,g in ipairs(x.kids)do if eM(g)>=1 then F[#F+1]=j end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=gj()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
end
do
local I,a,ah,d,qn,s=Sim.coldEnv[5437]()
zOo[53]=function()local b,p=a.st.hero,ah.mate()local O=ah.heirs()local e={{'h',d(-3954)},{'t',d(-13092)}}if O[1]=='far'then e[#e+1]={'s',d(-13093)};return e end
e[#e+1]={'s',d(-13094)}for B,z in ipairs(O)do
local aX=z=='sp'and a.People.name(p)or ah.kidName(a.st.fam.kids[z])..' · '..ah.age(a.st.fam.kids[z])local r=qn(b.testament,z,p)
local k,v=I.share(z)e[#e+1]={'b',aX,function()if b.dead then return end
b.testament=b.testament or{}if z=='sp'then b.testament.partner=a.Memory.id(p)end
b.testament[z]=(r+1)%5
end,d(-13095)..' '..r..(r==0 and k==1 and v==1 and''or' · '..k..'/'..v)}
end
e[#e+1]={'b',d(-13096),function()if b.dead then return end
local r={}for B,z in ipairs(O)do r[z]=1;if z=='sp'then r.partner=a.Memory.id(p)end end
b.testament=r
end}e[#e+1]={'b',d(-13097),function()if not b.dead then b.testament=nil end end}
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
end
do
local E,a,aU,aa,b3,c8,cA,d,eR,eo,g4,gS,gi,h1,h4,hr,jY,jo,kY,nN,xq=Sim.coldEnv[5408]()
zOo[57]=function()local c=E.town()local t,v3=c8(),jY()local e={{'h',d(-4344)}}if not jo(c)then e[#e+1]={'t',d(-462)};return e end
local dq={}for K,k in pairs(t.loc)do if K//100==c.id and k>0 then dq[#dq+1]=K%100 end end
table.sort(dq)for B,z in ipairs(dq)do
local K=c.id*100+z
e[#e+1]={'b',d(-4346)..aa(z)..' x'..t.loc[K],function()if z==7 and aU(7)>0 then return cA(d(-4270))end
if gi(z)then return cA(d(-4276))end
t.loc[K]=t.loc[K]>1 and t.loc[K]-1 or nil
b3(z)end}end
dq={}for z in pairs(v3)do if h4[z]and aU(z)>(h1(z)and 1 or 0)then dq[#dq+1]=z end end
table.sort(dq)
if#dq>0 then e[#e+1]={'gap',8}end
for B,z in ipairs(dq)do
e[#e+1]={'b',d(-4347)..aa(z),function()local r=t.w[z]if eo(z)then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;if aU(z)==0 then t.w[z]=nil elseif r then t.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4339)}end
return e
end
zOo[58]=function(z)local v,o,l,m,H,f,fV,L,k,x=h4[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(v),tonumber(o),tonumber(l),tonumber(m),tonumber(H),tonumber(f),tonumber(fV),tonumber(L),tonumber(k),x
end
zOo[59]=function(c,z)local ah,t=kY(c),c8()
local p=ah.q
if not p then
p={}local dD=gS()for g=1,eR do p[g]=hr(c,g,ah,dD)end
ah.q=p
end
return p[z]-(t.b[c.id*100+z]or 0)end
zOo[60]=function(z)
if z==1 then return a.st.hero.stock>=2 end
local bS=h4[z]:match('b(%d)')if bS then return c8().bag==tonumber(bS)end
return aU(z)>0
end
zOo[70]=function()local w=nN()if not w then return end
local o=g4:get(w.m)return setmetatable({},{__index=function(B,g)
if g=='cond'then return w.c elseif g=='town'then return w.t elseif g=='kind'then return o.k elseif g=='name'then return o[1]elseif g=='tank'then return o.k=='car'and 20 or nil elseif g=='fuel'then return o.k=='car'and(w.fuel or 20)or nil end
end,__newindex=function(B,g,h)if xq[g]then w[xq[g]]=h end end})
end
end
do
local E,G,J,P,R,a,aJ,aM,at,bg,by,cE,d,dc,hj,ih,lo,nA,s,sH,wh,y,zZz=Sim.coldEnv[5418]()
zOo[61]=function(w)if type(w)=='table'then return d(w[1],w[2])end return d(w)end
zOo[62]=function(i_)local q=a.st
local aO=q.hero.town
local o=zZz.qI2[i_ and 2 or 1]if o and o.from==aO and o.st==q then return o end
o={from=aO,st=q,km={[aO]=0},prev={}}
local b4,bQ=o.km,{}while true do
local Z
for z=1,#q.towns do if b4[z]and not bQ[z]and(not Z or b4[z]<b4[Z])then Z=z end end
if not Z then break end
bQ[Z]=true
for B,n in ipairs(J.roadsOf(Z))do
if not i_ or n[4]==1 then
local b9=n[1]==Z and n[2]or n[1]local v=b4[Z]+n[3]
if not b4[b9]or v<b4[b9]then b4[b9]=v;o.prev[b9]=n end
end
end
end
zZz.qI2[i_ and 2 or 1]=o
return o
end
zOo[63]=function(g,as)local q=a.st
local i,e=E.town(),q.towns[as]local b4,aF,dw,hU
if g==1 then
if a.year()<1928 or not(y.has(i,'bus')and y.has(e,'bus'))then return end
b4=dc().km[as]if not b4 then return end
aF,dw,hU=b4*2+20,b4*3,6
elseif g==2 then
b4=dc(true).km[as]if not b4 then return end
if not(y.has(i,'train')and y.has(e,'train'))then return 0,0,-1 end
aF,dw,hU=b4+30,b4*4,8
elseif g==3 then
if y.count(i,'port')==0 or y.count(e,'port')==0 then return end
b4=J.dist(i.cells[1],e.cells[1])*J.KM
aF,dw,hU=b4*3+40,b4*2,6
else
b4=J.dist(i.cells[1],e.cells[1])*J.KM
if a.year()<1938 or b4<40 or y.pop(i)<1500 or y.pop(e)<1500 then return end
aF,dw,hU=b4//4+45,P(18*R,b4*8),5
end
local k=bg(q.seed,q.day,i.id*32+as,g)%hU
local di=g==2 and a.Trade.pass(i.id,as)
return di and 0 or a.Living.fare(a.px(P(3*R,dw))),aF,g==2 and k+1 or k
end
zOo[64]=function()local q,c=a.st,E.town()
local e={{'h',d(-8926)}}local bO={}for z=1,#q.towns do
if z~=c.id then
local al,o1,nI
for g=1,4 do
local dw,aF,hU=sH(g,z)if dw and hU>=0 and(not al or dw<al)then al,o1,nI=dw,g,aF end
end
if al then bO[#bO+1]={z,al,o1,nI}end
end
end
table.sort(bO,function(h,m)if h[2]~=m[2]then return h[2]<m[2]end return h[1]<m[1]end)if#bO==0 then e[2]={'t',d(-8927)}end
for B,n in ipairs(bO)do
local p=q.towns[n[1]]e[#e+1]={'b',y.name(p),function()zZz.cj1=1
s.back()local ao=s.stack[#s.stack]if ao[1]=='trip'then ao[2]=n[1]else s.go('trip',n[1])end
end,d(-837)..a.money(n[2])}e[#e+1]={'s',G(nA[n[3]][3])..' · ~'..a.span(n[4])..' · '..J.natName(J.natOf(p))}
end
return e
end
zOo[71]=function()local b=a.st.hero
local w=a.Things and a.Things.vehicle and a.Things.vehicle()or b.ride
if type(w)=='table'and(w.town==nil or w.town==b.town)then return w end
end
zOo[72]=function(as)local q,b,c=a.st,a.st.hero,E.town()local h8=q.towns[as]local e={{'h',a.F(d(-8896),y.name(h8))}}if by()then e[2]={'t',d(-8897)};return e end
if as==c.id then e[2]={'t',d(-8898)};return e end
local af=J.route(c.id,as,'foot')local sM,b4,Z={},0,c.id
for B,n in ipairs(af and af.legs or{})do
Z=n[1]==Z and n[2]or n[1]b4=b4+n[3]if Z~=as then sM[#sM+1]=y.name(q.towns[Z])end
end
local bn=J.natOf(h8)e[#e+1]={'t',a.F(d(-8899),a.cap(y.class(h8)),y.pop(h8),J.natName(bn),b4)
..(#sM>0 and' '..a.F(d(-8900),table.concat(sM,', '))or'')..(bn~=J.natOf(c)and' '..d(-8901)..(lo(bn)and' '..d(-8902)or'')or'')}
e[#e+1]={'b',d(-8903),function()aM.start('foot',as)end,a.span(b4*15),not af and d(-670)or nil}local w=ih()if w then e[#e+1]={'b',d(-8904)..wh(w),function()aM.start('ride',as)end,nil,not af and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8905),d(-8906),d(-8907)},zZz.cj1,function(g)zZz.cj1=g end)if zZz.cj1==1 then
local dB
for g=1,4 do
local dw,aF,hU=sH(g,as)if dw then
dB=true
if hU<0 then e[#e+1]={'b',d(-8908),nil,nil,d(-8909)}
else
local gT=q.min+aF>a.DAY
e[#e+1]={'b',G(nA[g][3])..' · '..(gT and d(-8910)or G(nA[g][5])),function()aM.buy(g,as)end,a.money(dw+(gT and 4*R or 0)),hU==0 and d(-8911)or nil}e[#e+1]={'s',d(-8912)..a.span(aF)..(gT and d(-8913)or'')..(hU>0 and' · '..d(-8914)..hU or'')}
end
end
end
if not dB then e[#e+1]={'t',d(-8915)}end
e[#e+1]={'s',d(-8916)}
e[#e+1]={'b',d(-8917),s.link('tickets')}elseif zZz.cj1==2 then
if w then
local kQ=w.kind=='car'e[#e+1]={'t',wh(w)..': '..d(-4367)..w.cond..'/10'..(kQ and d(-8918)..(w.fuel or 0)..'/'..(w.tank or 20)or'')}
if kQ and(w.fuel or 0)<(w.tank or 20)then e[#e+1]={'b',cE(d(-8919)),aM.service}elseif w.cond<9 then e[#e+1]={'b',d(-4369)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*R),aM.service}end
else e[#e+1]={'t',d(-4375)}end
if at.cars then e[#e+1]={'b',d(-8920),s.link('cars')}end
else
local Y,dN,bF,eU=hj(as)e[#e+1]={'t',dN}if eU then e[#e+1]={'s',eU>=55 and d(-8921)or eU>=35 and d(-8922)or d(-8923)}end
if Y then e[#e+1]={'b',d(-8924)..y.name(q.towns[bF[1]==c.id and bF[2]or bF[1]]),function()aM.lift(as)end,a.span(bF[3]*(a.year()<1925 and 6 or 2)+10)}end
e[#e+1]={'b',d(-8925),function()
if q.min+60>=a.DAY then return aJ(d(-8834))end
q.min=q.min+60;b.energy=P(0,b.energy-3)end}end
return e
end
end
do
local a=Sim.coldEnv[5439]()
zOo[65]=function(k)local b=a.st.hero
if a.Press.active('motors',b.town)then k=k*9//10 end
return k-((b.passEnd or 0)>a.st.day and k*(b.discount or 0)//10 or 0)end
end
do
local G,I,Iv,a,aZ,d,lc,mF,s=Sim.coldEnv[5446]()
zOo[66]=function(b)local C=b.job
local g=C and G.at(a.st.towns[C.town],C.plot)local n=a.Career.field(C)or 8
if n>7 then n=8 end
if n==1 and C.tier<2 or n==3 and C.tier<3 then n=8 end
return n,g
end
zOo[67]=function()local b=a.st.hero
local n=lc(b)
local e={{'h',aZ.post(b)or d(-13565)},{'t',a.T(mF[n][2])},s.action(Iv,nil,nil,a.T(mF[n][1]),d(-13566))}if n==7 then e[#e+1]={'r',d(-13567),a.money(a.Money.limit())}end
if n==6 and I.pass(b.town,b.job.town)then e[#e+1]={'s',d(-13568)..' '..b.railUntil-a.st.day}end
return e
end
end
do
local J,a=Sim.coldEnv[5379]()
zOo[68]=function(bF,bZ)local G=a.st.towns
if bZ.from and a.year()<bZ.from then return end
if bZ.rail and bF[4]~=1 then return end
if bZ.tag and not(a.Town.has(G[bF[1]],bZ.tag)and a.Town.has(G[bF[2]],bZ.tag))then return end
local b4=bF[3]local di=bZ.rail and a.Trade and a.Trade.pass(bF[1],bF[2])
return b4*bZ.per+bZ.add,di and 0 or b4*bZ.fare,b4*bZ.tire//10
end
zOo[69]=function(aO,as,k4)local G=a.st.towns
local al,ew,bQ={[aO]=0},{},{}while true do
local Z
for z,v in pairs(al)do if not bQ[z]and(not Z or v<al[Z]or v==al[Z]and z<Z)then Z=z end end
if not Z or Z==as then break end
bQ[Z]=true
for B,n in ipairs(J.roadsOf(Z))do
local b9=n[1]==Z and n[2]or n[1]local A
for B,bZ in ipairs(J.MODES)do
if not k4 or bZ.id==k4 then
local aF=J.leg(n,bZ)if aF and(not A or aF<A)then A=aF end
end
end
if A and(not al[b9]or al[Z]+A<al[b9])then al[b9]=al[Z]+A;ew[b9]={Z,n}end
end
end
if not al[as]then return end
local gy,Z={},as
while Z~=aO do table.insert(gy,1,ew[Z][2]);Z=ew[Z][1]end
return{mins=al[as],legs=gy,first=#gy>0 and(gy[1][1]==aO and gy[1][2]or gy[1][1])or as}end
end
Sim.ov=zOo error('',0)
