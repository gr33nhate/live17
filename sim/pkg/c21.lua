local zOo={}
do
local a,cM,d=Sim.coldEnv[5383]()
zOo[1]=function(e,c)local b=a.st.hero
for B,i in ipairs({{'eyes',1,300,{'03W','03W'}},{'ears',2,400,{'03X','03X'}}})do
local z=i[1]local w=cM.get(b,z)if w>=1 and w<=i[2]and not(b.aid and b.aid[z])then
local O=a.px(i[3])e[#e+1]={'b',a.T(i[4]),function()if b.cash<O then return a.note(d(-226))end
a.pay('hero',{c.id,'biz'},O,'care')cM.give(b,z)a.note(z=='eyes'and d(-227)
or d(-228))end,a.money(O),b.cash<O and d(-226)or nil}end
end
end
end
do
local a,d,y=Sim.coldEnv[5388]()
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
local aK=y.ownerOf(f)if aK==2 then return d(-649)end
if aK==1 then return d(-650)end
if y.condOf(f)==0 then return d(-651)end
if y.stageOf(f)==1 then return d(-652)end
if b.cash<y.price(c,h)then return a.F(d(-653),a.money(y.price(c,h)))end
end
end
do
local a,bj,d=Sim.coldEnv[5389]()
zOo[6]=function(b,c,j,f)local an=bj(b,c,j,f)if an then return an end
if f.age<18 then return d(-16491)end
if f.last==a.st.day then return d(-730)end
end
end
do
local DI,E,IP,a,aa,au,d,hT,s,y=Sim.coldEnv[5398]()
zOo[7]=function(c,j,g)local b=a.hash(c.id,j,77,a.st.seed or 0)local bd=a.st.y0
local lK=bd-15-b%50
local FB=lK+4+b//7%math.max(1,bd-lK-5)
local aA={n=1+b//13%12,s=1+b//31%16}local k,x=aa.pairs(aA)local eK={lK,a.T(k),a.T(x),a.lower(a.T(g.name)),FB}local function e1(K,m6)local P=DI:get(K);return a.F(a.T(P[1+b//m6%#P]),table.unpack(eK))end
local eL=(g.cat=='home'or g.cat=='prod'or g.cat=='trade')and g.cat or'other'
local l=e1(eL,3)..' '..e1((eL=='prod'or eL=='trade')and b%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(c)if i and b%2==0 then l=e1(eL,3)..' '..a.F(d(-914),i)end
return l..' '..e1('left',11)end
zOo[16]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-855)}}local function aO(c,av,bt)e[#e+1]={'b',av,function()s.mapAt(c,bt)end}end
e[#e+1]={'b',d(-852),s.link('compare')}aO(E.town(),d(-856)..y.name(E.town()))
if b.home then local c=q.towns[b.home.town];aO(c,d(-857)..y.name(c)..', '..a.T((y.at(c,b.home.plot)).name),b.home.plot)end
if b.job then local c=q.towns[b.job.town];aO(c,d(-858)..y.name(c)..', '..a.T((y.at(c,b.job.plot)).name),b.job.plot)end
if au.estates then e[#e+1]={'b',d(-859),s.link('estates')}end
return e
end
zOo[18]=function(t,dc,dx,l)local function aa(P)local F={}
for g=1,#P,2 do F[g]=dc+P[g]*l//100;F[g+1]=dx+P[g+1]*l//100 end
return F
end
local function kw(P,fF)t:polygon(aa(P),{fill=true,color=fF and 0 or nil})end
local function ro(h,m,n,fF)t:circle(dc+h*l//100,dx+m*l//100,n*l//100,{fill=true,color=fF and 0 or nil})end
ro(374,72,32)kw({240,150,440,250,240,350,40,250})t:polygon(aa({40,257,240,357,240,388,40,288}),{})for g=1,2 do local v=g*10;t:line(dc+40*l//100,dx+(257+v)*l//100,dc+240*l//100,dx+(357+v)*l//100)end
kw({240,357,440,257,440,288,240,388})local function vd(bF,bg,L,mN,n,l7,v1)
kw({bF,bg-7,n+8,l7+3,L-8,mN+3},true)kw({bF,bg,n,l7,L,mN})local dJ=bg+v1
local function bn(a2,bd,c)return a2+(bF-a2)*(100-c)//100,bd+(bg-bd)*(100-c)//100 end
local ce,cf=bn(L,mN,v1*100//(mN-bg))local bb,a_=bn(n,l7,v1*100//(l7-bg))local r=bb-ce
kw({bF,bg+6,bb-5,a_,ce+r*78//100,dJ+9,ce+r*60//100,dJ-4,ce+r*42//100,dJ+12,ce+r*24//100,dJ-2,ce+5,cf},true)end
vd(210,56,96,228,326,222,56)vd(126,128,60,254,198,244,34)vd(320,112,246,240,412,250,40)local aN={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for g=1,#aN-5,3 do
local a2,bd,sS,aZ,az,qv=aN[g],aN[g+1],aN[g+2],aN[g+3],aN[g+4],aN[g+5]local bY,b5=aZ-a2,az-bd
local k=math.max(1,math.floor(math.sqrt(bY*bY+b5*b5)))local bF,bg=-b5*100//k,bY*100//k
kw({a2+bF*sS//200,bd+bg*sS//200,aZ+bF*qv//200,az+bg*qv//200,aZ-bF*qv//200,az-bg*qv//200,a2-bF*sS//200,bd-bg*sS//200},true)
ro(aZ,az,qv//2,true)end
local function n0(bo,aM,b)local function eU(u)local c=b//3
local ao={bo,aM-b-u}local dU={}for j=1,3 do
local m=aM-b+j*c-c//5
local f9=b*(4+j*5)//40
dU[#dU+1]={f9+u,m+u}if j<3 then dU[#dU+1]={f9*5//10+u,m-c//6+u}end
end
for B,p in ipairs(dU)do ao[#ao+1]=bo+p[1];ao[#ao+1]=p[2]end
for j=#dU,1,-1 do ao[#ao+1]=bo-dU[j][1];ao[#ao+1]=dU[j][2]end
return ao
end
kw(eU(5),true)kw({bo-7,aM-8,bo+7,aM-8,bo+7,aM+12,bo-7,aM+12},true)kw(eU(0))kw({bo-3,aM-8,bo+3,aM-8,bo+3,aM+8,bo-3,aM+8})
end
n0(118,266,78);n0(170,298,52);n0(362,264,70);n0(318,302,44)end
zOo[19]=function()local e={{'img',424,function(t,h,m,r)hT(t,240-240*98//100,m-36,98)s.mid(0,480,m+348,'LIFE17',44,true)s.mid(0,480,m+393,s.pick(464,20,IP()),20)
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
local At,E,G,R,U,V,a,aa,ak,cG,d,f8,gg,ha,jQ,k1,y=Sim.coldEnv[5405]()
zOo[8]=function()local t=ak:get('gifts');return t[U.gift or 1]or t[1]end
zOo[45]=function(f)local e=f8(f)if e then return e end
if U.p~=f or U.ru~=a.ru then ha.open(f)end
local b=a.st.hero
e={gg(f)}if U.said then e[#e+1]={'s',U.said}end
if U.line and U.line~=''then e[#e+1]={'t',U.line}end
if U.note then e[#e+1]={'s',U.note}end
if U.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',U.askText}for g,i in ipairs(ak:get('ask'..U.ask)[2])do e[#e+1]={'b',cG(G(i[1])),function()ha.answer(f,g)end}end
e[#e+1]={'b',d(-2790),function()U.ask,U.note=nil,nil end}return e
end
if U.mode=='gift'then
e[#e+1]={'s',d(-2791)}if not y.has(E.town(),'goods')then
e[#e+1]={'t',d(-2792)}
else
for g,t in ipairs(ak:get('gifts'))do
U.gift=g
e[#e+1]={'b',G(t[1]),function()U.gift=g;if k1('present',f)then U.mode=nil end end,a.money(t[2]*R),(V.can(V.by.present,nil,f))}end
end
return At(e)end
if U.mode=='help'then
e[#e+1]={'s',d(-2793)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=V.by[z]e[#e+1]={'b',a.T(i.name),function()k1(z,f)end,jQ(i),(V.can(i,nil,f))}end
local an=a.st.day-(f.helpDay or-99)<14 and d(-2794)
or b.hasRec and d(-2795)or nil
e[#e+1]={'b',d(-1335),function()f.helpDay=a.st.day;b.hasRec=true
a.news({'0hi','0hi'},0,aa.pairs(f))
U.said,U.note=nil,nil
U.line=d(-2797)end,nil,an}return At(e)end
e[#e+1]={'s',a.F(d(-2798),a.span(V.by[f.last~=a.st.day and'talk'or'chat'].mins))}
local t={'g'}for B,p in ipairs(ak:get('topic'))do t[#t+1]={G(p[2]),function()ha.say(f,p[1])end}end
e[#e+1]=t
local function b1(A)return function()U.mode,U.said,U.note=A,nil,nil end end
t={'g',{d(-2774),function()k1('lesson',f)end},
{d(-2799),function()k1('treat',f,true)end},{d(-2800),b1('gift')}}if f.rel>=55 then t[#t+1]={d(-2801),b1('help')}end
e[#e+1]=t
return e
end
end
do
local E,G,R,S,a,aB,aC,aL,ag,ah,cF,ct,d,dv,e4,eb,ho,kP,mi,qM,s,y=Sim.coldEnv[5410]()
zOo[9]=function(b)if not b.inj then return d(-4670)end
if b.inj.c then return d(-4671)end
return cF()end
zOo[10]=function(b)if b.edu<3 then return d(-4726)end end
zOo[41]=function(c,cv)if y.has(c,'study'..cv)then return cv end
if cv==2 and a.year()>=1978 and y.has(c,'mail')then return 4 end
if cv==3 and a.year()>=1998 and y.has(c,'mail')and y.has(c,'bank')then return 5 end
end
zOo[42]=function(b,c,j,h)local Q=b.edu<3 and ho(c,b.edu+1)if b.course or not Q then return d(-4721)end
if h then
if not(b.job and b.job.town==c.id)then return d(-4722)end
if c[eb(b)[2]]<mi[Q]then return d(-4723)end
elseif b.cash<mi[Q]then return ah(d(-256),a.money(mi[Q]))end
end
zOo[43]=function()local b,c,U=S(),E.town(),e4:get('course')local e={{'h',d(-458)},{'r',d(-988),a.cap(G(ag.edu[b.edu+1]))..ah(d(-4731),b.edu+1,b.stats[4])}}
local o=b.course
local function ad(h)e[#e+1]=h end
if o then
local p=a.st.towns[o.town]ad({'t',G(U[o.kind])..' · '..y.name(p)})ad({'bar',d(-4732),o.done*100//o.need,o.done..'/'..o.need})if o.town==c.id or o.kind>3 then
ad({'t',ah(d(-4733),o.miss)})
if o.kind<=3 then ad(ct('study'..o.lv,nil,d(-4734)))end
else
ad({'t',ah(d(-4735),o.miss)})
local an=not ho(c,o.lv)and d(-4721)or b.cash<12*R and ah(d(-256),a.money(12*R))or nil
ad({'b',d(-4736),function()aB(-12*R,'gov','study');o.town,o.kind=c.id,ho(c,o.lv)end,a.money(12*R),an})
ad(dv(d(-4737)..y.name(p),'trip',o.town))end
ad(dv(d(-4738),'ask',{d(-4739),d(-4740),d(-4741),function()b.course=nil end}))
if b.bond then ad({'s',ah(d(-4742),b.bond.w)})end
return e
end
if b.edu>=3 then
ad({'t',d(-4743)})
if y.has(c,'study3')then ad(ct('seminar'))end
return e
end
local cv=b.edu+1
local Q=ho(c,cv)if Q then
ad({'t',G(U[Q])})ad({'s',ah(d(-4744),qM[Q])})
ad(ct('enrol',nil,d(-4745)..' · '..a.money(mi[Q])))if b.job then ad(ct('enrol',true,d(-4746)))end
else
ad({'t',(cv==3 and d(-4747)or cv==2 and d(-4748)or d(-4749))..d(-4750)})
end
if Q~=cv then
local bT=aC.near('study'..cv)if bT[1]then ad({'t',d(-4751)})end
for B,u in ipairs(bT)do ad({'b',y.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,d(-4752)..a.money(mi[cv])})end
end
return e
end
zOo[49]=function()local cL=aC.temper().have
local e={{'h',d(-4793)},{'s',d(-4794)}}for B,g in ipairs(kP)do
if cL[g]then
local v=aL:get(g)e[#e+1]={'r',G(v.n),tostring(cL[g])}e[#e+1]={'s',G(v.d)}end
end
table.insert(e,3,{'t',#e>2 and d(-4795)
or d(-4796)})return e
end
end
do
local V,a,d,s,uf=Sim.coldEnv[5416]()
zOo[11]=function(b,c,B,j)if not uf(c,j)then return d(-8141)end
if b.did['ruin'..c.id..':'..j]==a.st.day then return d(-8142)end
end
zOo[12]=function(b,c,B,j)if not uf(c,j)then return d(-8141)end end
zOo[13]=function(i,j,eW)local an=V.can(i,nil,j)return{'b',a.T(i.name),function()local W=V.run(i,nil,j)if a.st.hero.dead then a.forget();s.home('dead')elseif W and i.id=='ruin_sleep'then a.save();s.home('hero')end
end,nil,an}end
end
do
local S,aL,dk=Sim.coldEnv[5417]()
zOo[14]=function(g)local b=S()if g=='eye'then return dk.get(b,'eyes')==2 and 1 or nil end
local A=aL[g]if not A then local c=b.traits;return c and c[g]or nil end
if dk.get(b,A[1])~=A[2]then return nil end
return b.aid and b.aid[A[1]]and 2 or 1
end
end
do
local N,y=Sim.coldEnv[5428]()
zOo[15]=function(c,g)return N(500,y.cost(c,g)//10)end
end
do
local E,FV,J,N,R,S,a,bh,bw,cB,d,e6,fR,fm,fn,iJ,rg,s,y,y2=Sim.coldEnv[5414]()
zOo[17]=function()local o,c=fm(),E.town()local Y,C=o.of,rg()
local e={{'h',d(-7251)}}if not Y and not C then e[2]={'t',d(-7353)};return e end
local P=e6:get('stance')local kn=Y and(20+fn(c)*15)*R or(4+fn(c)*3+(C and C.tier or 1)*4)*R
for g=1,3 do
e[#e+1]={'b',(o.st==g and'[x] 'or'[  ] ')..a.T(P[g][1]),function()o.st=g end,g==3 and'+'..a.money(kn)..d(-825)or nil}e[#e+1]={'s',a.T(P[g][2])}end
e[#e+1]={'bar',d(-7354),Y and Y.susp or o.dirt}local cn=cB(c)
e[#e+1]={'s',(o.st==1 and C and a.F(d(-7355),N(1,12-o.honor))or'')..d(-7356)..(cn<=3 and d(-7357)or cn<=7 and d(-5714)or d(-7358))..d(-7359)}
return e
end
zOo[46]=function(j)local c,o,b=E.town(),fm(),S()
local g,f=y.at(c,j or 0)if not g or y.ownerOf(f)~=1 then return{{'h',d(-7427)},{'t',d(-7428)}}end
local nk=y.price(c,j)local cw,uY=nk*70//100,nk*30//100
local t=FV(c)local e={{'h',a.F(d(-7429),a.T(g.name))},
{'t',d(-7430)},
{'r',d(-7431),a.money(cw)},{'r',d(-7432),a.money(uY)},{'s',({d(-7433),d(-7434),
d(-7435)})[t]}}local bQ=a.st.day//7
o.tb=o.tb or{}local dD=o.tb[c.id]==bQ and d(-7436)or b.cash<nk and a.F(d(-4297),a.money(nk))or nil
e[#e+1]={'b',d(-7437),function()o.tb[c.id]=bQ
if t==3 or t==2 and bh(c.id)<20 then
if t==3 then
bh(c.id,-6)if cB(c)>=6 then iJ('bribe',c.id,uY,{'1pw','1pw'});a.note(d(-7438));return end
a.note(d(-7439));return
end
a.note(d(-7440));return
end
a.pay('hero',{c.id,'gov'},cw,'sale');a.pay('hero','world',uY,'bribe')c.plots[j]=f&~(3<<16)|2<<16
y.touch(c)bw({'1qH','1qH'},c.id,g.name)a.note(a.F(d(-7442),a.T(g.name)))
s.back()end,nil,dD}return e
end
zOo[54]=function(c,r)if r=='big'then return y.pop(c)>=600 end
if r=='rare'then return a.hash(a.st.seed,c.id,771)%4==0 end
if r=='rail'then return not y.rail(c)end
return r==''or J.around(c,r)>0
end
zOo[55]=function(c,g)local r=fR:get(g)if a.year()<r[4]or not y2(c,r[5])then return false end
for B,t in ipairs(fm().gw)do if t.c==c.id and(t.k==g or not t.e)then return false end end
if g=='rail'then for B,n in ipairs(J.roadsOf(c.id))do if y.rail(a.st.towns[n[1]==c.id and n[2]or n[1]])then return true end end return false end
return true
end
zOo[56]=function(c,g)local o=fm()local t={k=g,c=c.id,p=0,y=a.year(),me=0}o.gw[#o.gw+1]=t
bw({'1pG','1pG'},0,fR:get(g)[1],y.pair(c))
return t
end
end
do
local a,ky,lz,nr,oY,p0,t2,zZz=Sim.coldEnv[5408]()
zOo[20]=function()if not(ctx and ctx.storage)then return end
if zZz.iR0==nil then
local l=ky(oY)local W,b=pcall(a.parse,l or'')if W and type(b)=='table'and b.v and type(b.age)=='number'and type(b.year)=='number'then zZz.iR0=b
else zZz.iR0=a.saved()and''or false end
end
if not zZz.iR0 then return end
if type(zZz.iR0)=='table'then
local W,ab=pcall(a.Hero.name,zZz.iR0)return W and type(ab)=='string'and ab..', '..zZz.iR0.age..' · '..zZz.iR0.year or''end
return zZz.iR0
end
zOo[23]=function(l)if type(l)~='string'or l:sub(1,3)~='S2{'then return end
local k=tonumber(l:match('\n#(%d+)$'))if k and math.type(k)=='integer'and k<2147483647 then return k end
end
zOo[24]=function()local i,e=ky(lz),ky(nr)
local h,m=p0(i)or-1,p0(e)or-1
zZz.qf1=math.max(zZz.qf1 or 0,h,m)if m>h then return e,nr,i,lz end
return i,lz,e,nr
end
zOo[25]=function()if not(ctx and ctx.storage)then return end
if zZz.kR2 then return ky(zZz.kR2)end
local i=t2()if p0(i)then return i end
end
end
do
local IB,a,cW,d,rV,s,zZz=Sim.coldEnv[5422]()
zOo[21]=function(cm)return function()zZz.ow0,s.page=cm,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
zOo[22]=function()local e=IB()table.insert(e,{'g',{d(-10038),cW('slots')},{d(-10052),rV(2)},
{d(-10061),cW('help')},{a.ru and'English'or'Русский',function()a.setLang(not a.ru)end},{d(-10072),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-10070));pcall(ctx.quit,ctx)end}})
return e
end
end
do
local E,G,G5,J,M,N,R,S,a,aB,ag,ah,at,bi,cl,d,dH,gw,j3,jD,o5,q7,s,vu,wz,y,yg,yh,zZz=Sim.coldEnv[5412]()
zOo[26]=function()local A,q=dH(),a.st
local i=A.a
if not i then
i={{k=1,p=1000,v=1000,h={}}}A.a=i
for z,c in ipairs(q.towns)do
local ay=y.count(c,'plant')>0 and ag.by.plant or y.count(c,'factory')>0 and ag.by.factory or y.count(c,'mine')>0 and ag.by.mine
if ay and#i<7 and bi(q.seed,z,901)%4>0 then
local w=320+bi(q.seed,z,902)%40*40
i[#i+1]={k=2,c=z,u=ay,b=(#i+q.seed)%12+1,p=w*(70+bi(q.seed,z,903)%70)//100,v=w,o=w,h={}}end
end
if i[3]then i[3].x=q.day+60+a.rnd(490)end
end
local m,cz=a.year(),{}
for B,p in ipairs(i)do cz[p.k]=true end
if m>=1971 and not cz[3]then
for o=1,M(4,q.nn or 1)do
local w=500+bi(q.seed,o,905)%30*120
if o~=J.natOf(q.towns[1])then i[#i+1]={k=3,c=o,p=w,v=w,h={}}end
end
end
if m>=1976 and not cz[4]then i[#i+1]={k=4,p=2000,v=2000,h={}}end
if m>=2010 and not cz[5]then i[#i+1]={k=5,p=360,v=360,h={}}end
return i
end
zOo[27]=function(p)return j3:get('brand')[p.b]end
zOo[28]=function(p)if p.k==2 then return'«'..G(q7(p))..'»'end
if p.k==3 then return G(j3:get('coin')[(p.c-1)%8+1])..' · '..J.natName(p.c)end
return p.k==1 and d(-5990)or p.k==4 and d(-5991)or d(-5992)end
zOo[29]=function(p)if p.k==2 then return G(ag.list[p.u].name)..', '..y.name(a.st.towns[p.c])end
return p.k==3 and d(-5993)or p.k==1 and d(-5994)or p.k==4 and d(-5995)
or d(-5996)end
zOo[30]=function(A)local u=A.nw
local p=u and A.a[u[2]]if not u or a.st.day-u[1]>=14 then return end
if u[3]==11 then return d(-6009)end
if u[3]==10 then return jD(p)..d(-6011)end
if u[3]==9 then return jD(p)..d(-6012)end
return jD(p)..': '..G(j3:get(u[3]>4 and'bad'or'good')[(u[3]-1)%4+1])end
zOo[31]=function(t,p,h,m,r,b)local fr,eB,fe=p.h,p.p,p.p
for B,w in ipairs(fr)do eB,fe=M(eB,w),N(fe,w)end
if(fe-eB)*16<p.p then eB,fe=eB-p.p//20-1,fe+p.p//20+1 end
local k,ao=#fr+1,{}for g=1,k do
local w=fr[g]or p.p
ao[#ao+1]=h+(g-1)*r//N(1,k-1);ao[#ao+1]=m+b-(w-eB)*b//(fe-eB)end
if k>1 then t:polyline(ao)end
end
zOo[32]=function(p)local D=p.h[N(1,#p.h-3)]or p.p
local k=(p.p-D)*100//N(1,D)return(k>0 and'+'or'')..k..'%'end
zOo[33]=function()local A,c=dH(),E.town()local i=vu()local O=0
for j,D in pairs(A.own)do O=O+wz(i[j],D.n)end
local e={{'h',d(-6013)},{'s',d(-6014)},{'t',d(-6015)..at(O)},s.tabs({d(-6016),d(-6017),d(-6018)},zZz.cm1,function(g)zZz.cm1=g end)}
if zZz.cm1==3 then
local c7
for j=1,#c.plots do
if cl(c,j)then
local K,r=c.id*1000+j,y.price(c,j)local p=A.ipo[K]c7=true
e[#e+1]={'r',G(y.at(c,j).name),d(-6019)..at(r)..(p and ah(d(-6020),p.s)or'')}if p then e[#e+1]={'bar',d(-6021),p.m,p.m>=50 and d(-6022)or p.m>=15 and d(-6023)or d(-6024)}end
local t={'g'}for B,l in ipairs{10,25,40}do
t[#t+1]={l..'%',function()if r<5000*R then return a.note(ah(d(-6025),at(5000*R),at(r)))end
if(p and p.s or 0)+l>80 then return a.note(d(-6026))end
local cb=r//100*l*92//100
gw(ah(d(-6027),l),ah(d(-6028),at(cb)),d(-6029),function()
aB('world','hero',cb,'issue')local u=A.ipo[K]or{s=0,m=60}u.s=u.s+l
A.ipo[K]=u
a.news({'1UE','1UE'},0,y.at(c,j).name,u.s)end)end}end
if p then
local o=r//100*p.s*11//10
t[#t+1]={d(-6031),function()
gw(d(-6032),at(o)..'.',d(-6033),function()if S().cash<o then return a.note(ah(d(-4297),at(o)))end
aB('hero','world',o,'issue');A.ipo[K]=nil
end)end}end
e[#e+1]=t
end
end
if not c7 then e[#e+1]={'t',d(-6034)}end
return e
end
local c7
for j,p in ipairs(i)do
local D=A.own[j]if zZz.cm1==1 or D then
c7=true
e[#e+1]={'img',64,function(t,h,m,r)s.round(h-8,m,r+16,58)s.bold(h+2,m+6,jD(p),18);s.text(h+2,m+32,D and d(-6035)..D.n..' · '..at(wz(p,D.n))or o5(p),15)
yh(t,p,h+270,m+10,70,38)s.bold(h+352,m+6,at(p.p),17);s.text(h+352,m+32,p.dead and d(-6036)or yg(p),16)s.hit(h-8,m,r+16,58,function()s.go('paper',j)end)end}end
end
if not c7 then e[#e+1]={'t',d(-6037)}end
local l=G5(A)if l then e[#e+1]={'s',l}end
return e
end
end
do
local Bx,a,aa,d,qq,r3,s=Sim.coldEnv[5443]()
zOo[34]=function(g,aY)local f=aa.get()return{'b',aY,function()f[g]=not f[g]end,f[g]and d(-13267)or d(-4587)}
end
zOo[35]=function()local f=aa.get()local e={{'h',d(-13268)},{'s',d(-13269)},
{'b',d(-13270),function()r3('health',{40,50,65,80,0})end,tostring(f.health)},{'b',d(-13271),function()r3('floor',{0,100,500,1000,2500,5000})end,a.money(f.floor)},qq('food',d(-13272)),qq('job',d(-13273)),
qq('auto',d(-13274)),qq('quiet',d(-13275)),{'s',d(-13276)},
qq('family',d(-13277)),{'b',d(-13278),aa.target,a.money(f.target)}}if f.target>0 then e[#e+1]={'b',d(-13279),function()Bx(0)end}end
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}
return e
end
end
do
local G,R,S,a,bN,ck,d,eE,gr,nI,s=Sim.coldEnv[5402]()
zOo[36]=function()local l,o=a.st.story,bN.chapter()if not l or not o then return nil end
if l.ended then return d(-1555)end
if l.pend then return d(-1556)end
local i=o.aim and ck(nI(o,l))or''
if o.weeks then i=i..' · '..eE(l)..'/'..o.weeks*6 ..d(-1557)end
if o.days then i=i..' · '..(o.here and(l.localDays or 0)or a.st.day-l.day)..'/'..o.days..d(-1558)end
return i
end
zOo[37]=function()local l,o=a.st.story,bN.chapter()if not l or not l.pend or not o then return{{'h',d(-1574)},{'t',bN.aimText()or''}}end
local v=bN.def()local e={{'h',G(v.t)},{'s',d(-1575)..l.ch..d(-1576)..#v},{'gap',6},{'t',ck(gr(o))},{'gap',10}}if l.id=='rebuild'and l.ch==2 then
local v=a.Civic.scales(a.st.towns[l.home])e[#e+1]={'s',a.F(d(-1577),v.clean,v.care,v.safe)}
end
for g,D in ipairs(o.o)do
local k6
if l.id=='rebuild'and l.ch==2 then
local bp=S().cash-(g==3 and 5 or 15)*R
k6=bp>=0 and d(-1578)..' '..a.money(bp)or d(-1579)..' '..a.money(-bp)local c=a.st.towns[l.home]local K=({'clean','care','safe'})[g]
local bD,r3=a.Civic.scales(c)[K],a.Civic.scales(c,({'water','clinic','patrol'})[g])[K]k6=bD..' → '..r3..' · '..k6
end
e[#e+1]={'b',ck(D[1]),function()if bN.choose(g)then
a.save();s.back()if l.id=='rebuild'and l.ch==2 then s.go('local_history',l.home)end
end
end,k6}end
e[#e+1]={'gap',10}if l.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1580),function()l.off=true;l.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1581),function()l.off=true;s.back()end}
end
return e
end
end
do
local E,G,R,X,a,aC,aO,ah,at,bi,cR,cm,d,eb,hC,iT,jc,lX,pZ,q,rk=Sim.coldEnv[5426]()
zOo[38]=function(k)local l,g=q(),a.W.natOf(E.town())if k then
k=X((l.ht[g]or 0)+k,0,100);l.ht[g]=k>0 and k or nil
end
return l.ht[g]or 0
end
zOo[39]=function(e,k)for B,h in ipairs(hC:get(k))do e[#e+1]=aC(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
zOo[40]=function()local l,c=q(),E.town()local g,e=0,{{'h',d(-12475)},false,{'bar',d(-12476),l.r},{'bar',d(-12477),lX()},
{'s',d(-12478)},jc(1,d(-12479),d(-12480),d(-7425))}for B,w in pairs(l.tf)do if w>=100 then g=g+1 end end
e[2]={'s',G(hC:get(16)[g>=3 and 1 or g>0 and 2 or l.r>=50 and 3 or l.r>=20 and 4 or l.r>0 and 5 or 6])..(l.k>0 and d(-12481)..l.k or'')}
if a.Towns.gone(c)then e[#e+1]={'t',d(-12482)};return e end
if cm[1]==1 then
cR(e,11)e[10],e[11]={'s',a.Law.risk(c)},{'s',d(-12483)}
if l.pk then
cR(e,5)e[#e+1]=aC(d(-12484),2)else
for j,h in ipairs(hC:get(4))do e[#e+1]=aC(G(h[1])..d(-12485)..j..d(-12486)..at(h[2]*14//10*R),2,j)end
e[#e+1]={'s',d(-12487)}
end
e[#e+1]={'gap',6}e[#e+1]=aC(d(-12488),20,nil,a.span(180))elseif cm[1]==2 then
for j,A in ipairs(l.g)do aO(e,A,d(-12489)..A.s..d(-12490)..A.l,d(-12491),9,j)end
e[#e+1]={'s',ah(d(-12492),at(l.inc or 0))}if#l.g<5 then
local hn,bx=a.year()*12+a.month(),0
for B,A in ipairs(l.g)do bx=bx|1<<A.n end
for j=1,3 do
local k=bi(a.st.seed,c.id*19+j,hn)%10+1
if bx&1<<k==0 then
local A={n=k,f=k==4 or k==6 or k==9,s=8+bi(a.st.seed,c.id+j*5,hn+1)%22,l=60,c=c.id}bx=bx|1<<k
aO(e,A,d(-12489)..A.s..d(-12493),d(-12494)..at(A.s*2*R),8,A)end
end
end
else
local jl,hv=eb(c)
local w=l.tf[c.id]or 0
e[7]={'bar',a.Town.name(c),w}e[8]={'t',w>=100 and d(-12495)or ah(d(-12496),jl,(function()
local cl=rk()+pZ()//2+w//4
return cl>=hv*3//2 and d(-12497)or cl>=hv and d(-12498)or cl*3//2>=hv and d(-12499)or d(-12500)
end)())}if w<100 then
cR(e,12)e[11]=aC(d(-12501),19,1)end
for z,h in pairs(l.tf)do
local pH=h>=100 and d(-12502)or h>=60 and d(-12503)or h>=30 and d(-12504)or d(-12505)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..pH..d(-12506)..at(iT(z,h))}end
e[#e+1]={'s',d(-12507)}end
return e
end
end
do
local a,d,s,zZz=Sim.coldEnv[5392]()
zOo[44]=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return zZz.na3 end,function(w)zZz.na3=w end)e[#e+1]={'b',i[4]..' '..a.money(zZz.na3*100),function()local k=zZz.na3*100
s.back();zZz.na3=0
local n=i[5](k)if type(n)=='string'then a.note(n)end
a.save()end,nil,zZz.na3<1 and d(-766)or nil}return e
end
end
do
local H0,a,aN,aa,d,lH,s=Sim.coldEnv[5434]()
zOo[47]=function(b,j)local C=b.job
local z=C and C.team and C.team[j]if z then
for B,f in ipairs(b.pp)do
if f.uid==z and f.work==C.plot and f.town==C.town then return f end
end
end
end
zOo[48]=function()local b=a.st.hero
local e={{'h',d(-5773)},{'s',d(-12851)}}
e[#e+1]={'b',d(-12852),s.link('schoolmates')}for j,jI in ipairs(H0)do
local f=aN.member(b,j)e[#e+1]={'r',a.T(jI),f and aa.name(f)or d(-12853)}if f then
e[#e+1]={'bar',d(-12854),f.rel,f.rel}
e[#e+1]=s.action('teamwork',nil,j,a.T(lH[j]))if j==3 then e[#e+1]=s.action('teamwork',nil,4,a.T(lH[4]))end
end
end
return e
end
end
do
local G,a,aH,aM,ag,ca,ci,d,fi,vh,y,zZz=Sim.coldEnv[5433]()
zOo[50]=function(i)return i and a.st.towns[i.t]end
zOo[51]=function(i)local c=aH(i)if not c or zZz.T0.a~=i then return{{'h',d(-12772)}}end
local g=ci()local sH=aM(c,g)
local e={{'h',a.F(d(-12785),G(g.name))},{'s',y.name(c)..d(-12786)}}local cl=zZz.T0.who=='hero'and g.cap>0 and g.cap<=8 and zZz.T0.w==1 and not a.st.self
if not cl and zZz.T0.c==0 then zZz.T0.c=3 end
local o=zZz.T0.c>0 and ca.crews(c)[zZz.T0.c]local O=o and ca.price(o,sH,zZz.T0.who=='hero')or sH*45//100
local dC=zZz.T0.who=='hero'and vh(c)and y.land(c)or 0
local aG=zZz.T0.at and c.plots[zZz.T0.at]~=0 and y.at(c,zZz.T0.at)
if aG then dC=dC+ca.razeCost(c,aG)end
e[#e+1]={'h',d(-12787)}if cl then
e[#e+1]={'b',(zZz.T0.c==0 and'[x]  'or'[  ]  ')..d(-12788),function()zZz.T0.c=0 end,a.money(sH*45//100)}
e[#e+1]={'s',d(-12789)}
end
ca.crewRows(e,c,sH,zZz.T0.c,function(k)zZz.T0.c=k end,zZz.T0.who)e[#e+1]={'h',d(-12790)}e[#e+1]={'r',d(-953),a.money(O+dC)..(dC>0 and d(-12791)or'')}e[#e+1]={'r',d(-12665),o and a.F(d(-12679),ag.weeks(g)*ca.KIND:get(o.k)[5]//100)or a.F(d(-12792),ag.weeks(g)*10)}
local dT=ca.purse(c,zZz.T0.who)<O+dC and(zZz.T0.who=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',zZz.T0.who=='hero'and a.F(d(-12793),a.money(O+dC))or a.F(d(-12794),a.money(O)),
function()fi(c,g,O)end,nil,dT}if zZz.T0.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(g.cap>0 and'h'or'b',O+dC,function()return fi(c,g,O)end)end
return e
end
end
do
local ah,eR,gk=Sim.coldEnv[5407]()
zOo[52]=function()local x,F=ah(),{}for j,g in ipairs(x.kids)do if eR(g)>=1 then F[#F+1]=j end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=gk()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
end
do
local I,a,ah,d,qx,s=Sim.coldEnv[5438]()
zOo[53]=function()local b,p=a.st.hero,ah.mate()local P=ah.heirs()local e={{'h',d(-3954)},{'t',d(-13092)}}if P[1]=='far'then e[#e+1]={'s',d(-13093)};return e end
e[#e+1]={'s',d(-13094)}for B,z in ipairs(P)do
local aY=z=='sp'and a.People.name(p)or ah.kidName(a.st.fam.kids[z])..' · '..ah.age(a.st.fam.kids[z])local r=qx(b.testament,z,p)
local k,v=I.share(z)e[#e+1]={'b',aY,function()if b.dead then return end
b.testament=b.testament or{}if z=='sp'then b.testament.partner=a.Memory.id(p)end
b.testament[z]=(r+1)%5
end,d(-13095)..' '..r..(r==0 and k==1 and v==1 and''or' · '..k..'/'..v)}
end
e[#e+1]={'b',d(-13096),function()if b.dead then return end
local r={}for B,z in ipairs(P)do r[z]=1;if z=='sp'then r.partner=a.Memory.id(p)end end
b.testament=r
end}e[#e+1]={'b',d(-13097),function()if not b.dead then b.testament=nil end end}
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
end
do
local E,a,aK,ab,b6,cd,d,da,dl,eu,g6,gU,gj,h4,h7,hu,iS,j4,k5,nS,xv=Sim.coldEnv[5409]()
zOo[57]=function()local c=E.town()local t,v8=da(),j4()local e={{'h',d(-4344)}}if not iS(c)then e[#e+1]={'t',d(-462)};return e end
local du={}for K,k in pairs(t.loc)do if K//100==c.id and k>0 then du[#du+1]=K%100 end end
table.sort(du)for B,z in ipairs(du)do
local K=c.id*100+z
e[#e+1]={'b',d(-4346)..ab(z)..' x'..t.loc[K],function()if z==7 and aK(7)>0 then return cd(d(-4270))end
if gj(z)then return cd(d(-4276))end
t.loc[K]=t.loc[K]>1 and t.loc[K]-1 or nil
b6(z)end}end
du={}for z in pairs(v8)do if h7[z]and aK(z)>(h4(z)and 1 or 0)then du[#du+1]=z end end
table.sort(du)
if#du>0 then e[#e+1]={'gap',8}end
for B,z in ipairs(du)do
e[#e+1]={'b',d(-4347)..ab(z),function()local r=t.w[z]if eu(z)then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;if aK(z)==0 then t.w[z]=nil elseif r then t.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4339)}end
return e
end
zOo[58]=function(z)local v,o,l,m,H,f,fY,L,k,x=h7[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(v),tonumber(o),tonumber(l),tonumber(m),tonumber(H),tonumber(f),tonumber(fY),tonumber(L),tonumber(k),x
end
zOo[59]=function(c,z)local ah,t=k5(c),da()
local p=ah.q
if not p then
p={}local dH=gU()for g=1,dl do p[g]=hu(c,g,ah,dH)end
ah.q=p
end
return p[z]-(t.b[c.id*100+z]or 0)end
zOo[60]=function(z)
if z==1 then return a.st.hero.stock>=2 end
local bU=h7[z]:match('b(%d)')if bU then return da().bag==tonumber(bU)end
return aK(z)>0
end
zOo[70]=function()local w=nS()if not w then return end
local o=g6:get(w.m)return setmetatable({},{__index=function(B,g)
if g=='cond'then return w.c elseif g=='town'then return w.t elseif g=='kind'then return o.k elseif g=='name'then return o[1]elseif g=='tank'then return o.k=='car'and 20 or nil elseif g=='fuel'then return o.k=='car'and(w.fuel or 20)or nil end
end,__newindex=function(B,g,h)if xv[g]then w[xv[g]]=h end end})
end
end
do
local E,G,J,M,N,R,X,a,aJ,aN,au,bi,bn,cG,d,df,hl,il,lv,nF,s,sM,wm,y,zZz=Sim.coldEnv[5419]()
zOo[61]=function(w)if type(w)=='table'then return d(w[1],w[2])end return d(w)end
zOo[62]=function(i3)local q=a.st
local aQ=q.hero.town
local o=zZz.qR2[i3 and 2 or 1]if o and o.from==aQ and o.st==q then return o end
o={from=aQ,st=q,km={[aQ]=0},prev={}}
local b7,bR=o.km,{}while true do
local Z
for z=1,#q.towns do if b7[z]and not bR[z]and(not Z or b7[z]<b7[Z])then Z=z end end
if not Z then break end
bR[Z]=true
for B,n in ipairs(J.roadsOf(Z))do
if not i3 or n[4]==1 then
local cc=n[1]==Z and n[2]or n[1]local v=b7[Z]+n[3]
if not b7[cc]or v<b7[cc]then b7[cc]=v;o.prev[cc]=n end
end
end
end
zZz.qR2[i3 and 2 or 1]=o
return o
end
zOo[63]=function(g,as)local q=a.st
local i,e=E.town(),q.towns[as]local b7,aF,dB,hX
if g==1 then
if a.year()<1928 or not(y.has(i,'bus')and y.has(e,'bus'))then return end
b7=df().km[as]if not b7 then return end
aF,dB,hX=b7*2+20,b7*3,6
elseif g==2 then
b7=df(true).km[as]if not b7 then return end
if not(y.has(i,'train')and y.has(e,'train'))then return 0,0,-1 end
aF,dB,hX=b7+30,b7*4,8
elseif g==3 then
if y.count(i,'port')==0 or y.count(e,'port')==0 then return end
b7=J.dist(i.cells[1],e.cells[1])*J.KM
aF,dB,hX=b7*3+40,b7*2,6
else
b7=J.dist(i.cells[1],e.cells[1])*J.KM
if a.year()<1938 or b7<40 or y.pop(i)<1500 or y.pop(e)<1500 then return end
aF,dB,hX=b7//4+45,N(18*R,b7*8),5
end
local k=bi(q.seed,q.day,i.id*32+as,g)%hX
local dm=g==2 and a.Trade.pass(i.id,as)
return dm and 0 or a.Living.fare(a.px(N(3*R,dB))),aF,g==2 and k+1 or k
end
zOo[64]=function()local q,c=a.st,E.town()
local e={{'h',d(-8926)}}local bP={}for z=1,#q.towns do
if z~=c.id then
local am,o9,nN
for g=1,4 do
local dB,aF,hX=sM(g,z)if dB and hX>=0 and(not am or dB<am)then am,o9,nN=dB,g,aF end
end
if am then bP[#bP+1]={z,am,o9,nN}end
end
end
table.sort(bP,function(h,m)if h[2]~=m[2]then return h[2]<m[2]end return h[1]<m[1]end)if#bP==0 then e[2]={'t',d(-8927)}end
for B,n in ipairs(bP)do
local p=q.towns[n[1]]e[#e+1]={'b',y.name(p),function()zZz.cm1=1
s.back()local al=s.stack[#s.stack]if al[1]=='trip'then al[2]=n[1]else s.go('trip',n[1])end
end,d(-837)..a.money(n[2])}e[#e+1]={'s',G(nF[n[3]][3])..' · ~'..a.span(n[4])..' · '..J.natName(J.natOf(p))}
end
return e
end
zOo[71]=function()local b=a.st.hero
local w=a.Things and a.Things.vehicle and a.Things.vehicle()or b.ride
if type(w)=='table'and(w.town==nil or w.town==b.town)then return w end
end
zOo[72]=function(as)local q,b,c=a.st,a.st.hero,E.town()local ic=q.towns[as]local e={{'h',a.F(d(-8896),y.name(ic))}}if bn()then e[2]={'t',d(-8897)};return e end
if as==c.id then e[2]={'t',d(-8898)};return e end
if E.held(b)then e[2]={'t',E.held(b)};return e end
local af=J.route(c.id,as,'foot')local sR,b7,Z={},0,c.id
for B,n in ipairs(af and af.legs or{})do
Z=n[1]==Z and n[2]or n[1]b7=b7+n[3]if Z~=as then sR[#sR+1]=y.name(q.towns[Z])end
end
local bq=J.natOf(ic)
e[#e+1]={'t',a.F(d(-8899),a.cap(y.class(ic)),y.pop(ic),J.natName(bq),b7)..(#sR>0 and' '..a.F(d(-8900),table.concat(sR,', '))or'')
..(bq~=J.natOf(c)and' '..d(-8901)..(lv(bq)and' '..d(-8902)or'')or'')}e[#e+1]={'b',d(-8903),function()aN.start('foot',as)end,a.span(b7*15),not af and d(-670)or nil}
local w=il()if w then e[#e+1]={'b',d(-8904)..wm(w),function()aN.start('ride',as)end,nil,not af and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8905),d(-8906),d(-8907)},zZz.cm1,function(g)zZz.cm1=g end)
if zZz.cm1==1 then
local c7
for g=1,4 do
local dB,aF,hX=sM(g,as)if dB then
c7=true
if hX<0 then e[#e+1]={'b',d(-8908),nil,nil,d(-8909)}
else
local gV=q.min+aF>a.DAY
e[#e+1]={'b',G(nF[g][3])..' · '..(gV and d(-8910)or G(nF[g][5])),function()aN.buy(g,as)end,a.money(dB+(gV and 4*R or 0)),hX==0 and d(-8911)or nil}e[#e+1]={'s',d(-8912)..a.span(aF)..(gV and d(-8913)or'')..(hX>0 and' · '..d(-8914)..hX or'')}
end
end
end
if not c7 then e[#e+1]={'t',d(-8915)}end
e[#e+1]={'s',d(-8916)}
e[#e+1]={'b',d(-8917),s.link('tickets')}elseif zZz.cm1==2 then
if w then
local kX=w.kind=='car'e[#e+1]={'t',wm(w)..': '..d(-4367)..w.cond..'/10'..(kX and d(-8918)..(w.fuel or 0)..'/'..(w.tank or 20)or'')}
if kX and(w.fuel or 0)<(w.tank or 20)then e[#e+1]={'b',cG(d(-8919)),aN.service}elseif w.cond<9 then e[#e+1]={'b',d(-4369)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*R),aN.service}end
else e[#e+1]={'t',d(-4375)}end
if au.cars then e[#e+1]={'b',d(-8920),s.link('cars')}end
else
local W,dR,bH,eX=hl(as)e[#e+1]={'t',dR}if eX then e[#e+1]={'s',eX>=55 and d(-8921)or eX>=35 and d(-8922)or d(-8923)}end
if W then e[#e+1]={'b',d(-8924)..y.name(q.towns[bH[1]==c.id and bH[2]or bH[1]]),function()aN.lift(as)end,a.span(bH[3]*(a.year()<1925 and 6 or 2)+10)}end
e[#e+1]={'b',d(-8925),function()
if q.min+60>=a.DAY then return aJ(d(-8834))end
q.min=q.min+60;b.energy=N(0,b.energy-3)end}end
return e
end
zOo[73]=function(as)local q,c=a.st,E.town()local g_=J.roadsOf(c.id)if#g_==0 then return false,d(-8833)end
if q.min>=900 then return false,d(-8834)end
local m=a.year()local eX=X((m<1925 and 18 or m<1950 and 34 or m<1990 and 52 or 36)+M(3,#g_)*10+E.q(5)*6,5,85)local n=bi(q.seed,q.day*16+q.min//60,c.id,911)
if n%100>=eX then return false,d(-8835),nil,eX end
local af=as and as~=c.id and J.route(c.id,as,'foot')local bH=af and af.legs[1]or g_[n//100%#g_+1]
local k2=bH[1]==c.id and bH[2]or bH[1]return true,d(-8836)..y.name(q.towns[k2]),bH,eX
end
end
do
local a=Sim.coldEnv[5440]()
zOo[65]=function(k)local b=a.st.hero
if a.Press.active('motors',b.town)then k=k*9//10 end
return k-((b.passEnd or 0)>a.st.day and k*(b.discount or 0)//10 or 0)end
end
do
local G,I,IQ,a,aX,d,jI,mK,s=Sim.coldEnv[5447]()
zOo[66]=function(b)local C=b.job
local g=C and G.at(a.st.towns[C.town],C.plot)local n=a.Career.field(C)or 8
if n>7 then n=8 end
if n==1 and C.tier<2 or n==3 and C.tier<3 then n=8 end
return n,g
end
zOo[67]=function()local b=a.st.hero
local n=jI(b)
local e={{'h',aX.post(b)or d(-13565)},{'t',a.T(mK[n][2])},s.action(IQ,nil,nil,a.T(mK[n][1]),d(-13566))}if n==7 then e[#e+1]={'r',d(-13567),a.money(a.Money.limit())}end
if n==6 and I.pass(b.town,b.job.town)then e[#e+1]={'s',d(-13568)..' '..b.railUntil-a.st.day}end
return e
end
end
do
local J,a=Sim.coldEnv[5380]()
zOo[68]=function(bH,b1)local G=a.st.towns
if b1.from and a.year()<b1.from then return end
if b1.rail and bH[4]~=1 then return end
if b1.tag and not(a.Town.has(G[bH[1]],b1.tag)and a.Town.has(G[bH[2]],b1.tag))then return end
local b7=bH[3]local dm=b1.rail and a.Trade and a.Trade.pass(bH[1],bH[2])
return b7*b1.per+b1.add,dm and 0 or b7*b1.fare,b7*b1.tire//10
end
zOo[69]=function(aQ,as,lb)local G=a.st.towns
local am,eC,bR={[aQ]=0},{},{}while true do
local Z
for z,v in pairs(am)do if not bR[z]and(not Z or v<am[Z]or v==am[Z]and z<Z)then Z=z end end
if not Z or Z==as then break end
bR[Z]=true
for B,n in ipairs(J.roadsOf(Z))do
local cc=n[1]==Z and n[2]or n[1]local A
for B,b1 in ipairs(J.MODES)do
if not lb or b1.id==lb then
local aF=J.leg(n,b1)if aF and(not A or aF<A)then A=aF end
end
end
if A and(not am[cc]or am[Z]+A<am[cc])then am[cc]=am[Z]+A;eC[cc]={Z,n}end
end
end
if not am[as]then return end
local gB,Z={},as
while Z~=aQ do table.insert(gB,1,eC[Z][2]);Z=eC[Z][1]end
return{mins=am[as],legs=gB,first=#gB>0 and(gB[1][1]==aQ and gB[1][2]or gB[1][1])or as}end
end
Sim.ov=zOo error('',0)
