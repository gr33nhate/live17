local zOo={}
do
local a,cM,d=Sim.coldEnv[5382]()
zOo[1]=function(e,c)local b=a.st.hero
for B,i in ipairs({{'eyes',1,300,{'03W','03W'}},{'ears',2,400,{'03X','03X'}}})do
local z=i[1]local w=cM.get(b,z)if w>=1 and w<=i[2]and not(b.aid and b.aid[z])then
local N=a.px(i[3])e[#e+1]={'b',a.T(i[4]),function()if b.cash<N then return a.note(d(-226))end
a.pay('hero',{c.id,'biz'},N,'care')cM.give(b,z)a.note(z=='eyes'and d(-227)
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
local a,bc,d=Sim.coldEnv[5388]()
zOo[6]=function(b,c,j,f)local am=bc(b,c,j,f)if am then return am end
if f.last==a.st.day then return d(-730)end
end
end
do
local Dp,E,It,a,ab,at,d,hQ,s,y=Sim.coldEnv[5397]()
zOo[7]=function(c,j,g)local b=a.hash(c.id,j,77,a.st.seed or 0)local bi=a.st.y0
local lE=bi-15-b%50
local Fe=lE+4+b//7%math.max(1,bi-lE-5)
local aB={n=1+b//13%12,s=1+b//31%16}local k,x=ab.pairs(aB)local eG={lE,a.T(k),a.T(x),a.lower(a.T(g.name)),Fe}local function eZ(K,m1)local O=Dp:get(K);return a.F(a.T(O[1+b//m1%#O]),table.unpack(eG))end
local eH=(g.cat=='home'or g.cat=='prod'or g.cat=='trade')and g.cat or'other'
local l=eZ(eH,3)..' '..eZ((eH=='prod'or eH=='trade')and b%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(c)if i and b%2==0 then l=eZ(eH,3)..' '..a.F(d(-914),i)end
return l..' '..eZ('left',11)end
zOo[16]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-855)}}local function aN(c,av,bw)e[#e+1]={'b',av,function()s.mapAt(c,bw)end}end
e[#e+1]={'b',d(-852),s.link('compare')}aN(E.town(),d(-856)..y.name(E.town()))
if b.home then local c=q.towns[b.home.town];aN(c,d(-857)..y.name(c)..', '..a.T((y.at(c,b.home.plot)).name),b.home.plot)end
if b.job then local c=q.towns[b.job.town];aN(c,d(-858)..y.name(c)..', '..a.T((y.at(c,b.job.plot)).name),b.job.plot)end
if at.estates then e[#e+1]={'b',d(-859),s.link('estates')}end
return e
end
zOo[18]=function(u,fo,fX,l)local function ab(O)local F={}
for g=1,#O,2 do F[g]=fo+O[g]*l//100;F[g+1]=fX+O[g+1]*l//100 end
return F
end
local function kr(O,fB)u:polygon(ab(O),{fill=true,color=fB and 0 or nil})end
local function re(h,m,n,fB)u:circle(fo+h*l//100,fX+m*l//100,n*l//100,{fill=true,color=fB and 0 or nil})end
re(374,72,32)kr({240,150,440,250,240,350,40,250})u:polygon(ab({40,257,240,357,240,388,40,288}),{})for g=1,2 do local v=g*10;u:line(fo+40*l//100,fX+(257+v)*l//100,fo+240*l//100,fX+(357+v)*l//100)end
kr({240,357,440,257,440,288,240,388})local function va(ct,bJ,L,mJ,n,l1,vX)
kr({ct,bJ-7,n+8,l1+3,L-8,mJ+3},true)kr({ct,bJ,n,l1,L,mJ})local dF=bJ+vX
local function bz(a1,bi,c)return a1+(ct-a1)*(100-c)//100,bi+(bJ-bi)*(100-c)//100 end
local cd,ce=bz(L,mJ,vX*100//(mJ-bJ))local a9,a2=bz(n,l1,vX*100//(l1-bJ))local r=a9-cd
kr({ct,bJ+6,a9-5,a2,cd+r*78//100,dF+9,cd+r*60//100,dF-4,cd+r*42//100,dF+12,cd+r*24//100,dF-2,cd+5,ce},true)end
va(210,56,96,228,326,222,56)va(126,128,60,254,198,244,34)va(320,112,246,240,412,250,40)local aM={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for g=1,#aM-5,3 do
local a1,bi,sK,aY,aA,qj=aM[g],aM[g+1],aM[g+2],aM[g+3],aM[g+4],aM[g+5]local bW,b1=aY-a1,aA-bi
local k=math.max(1,math.floor(math.sqrt(bW*bW+b1*b1)))local ct,bJ=-b1*100//k,bW*100//k
kr({a1+ct*sK//200,bi+bJ*sK//200,aY+ct*qj//200,aA+bJ*qj//200,aY-ct*qj//200,aA-bJ*qj//200,a1-ct*sK//200,bi-bJ*sK//200},true)
re(aY,aA,qj//2,true)end
local function nS(bl,aL,b)local function eQ(t)local c=b//3
local ao={bl,aL-b-t}local dP={}for j=1,3 do
local m=aL-b+j*c-c//5
local f4=b*(4+j*5)//40
dP[#dP+1]={f4+t,m+t}if j<3 then dP[#dP+1]={f4*5//10+t,m-c//6+t}end
end
for B,p in ipairs(dP)do ao[#ao+1]=bl+p[1];ao[#ao+1]=p[2]end
for j=#dP,1,-1 do ao[#ao+1]=bl-dP[j][1];ao[#ao+1]=dP[j][2]end
return ao
end
kr(eQ(5),true)kr({bl-7,aL-8,bl+7,aL-8,bl+7,aL+12,bl-7,aL+12},true)kr(eQ(0))kr({bl-3,aL-8,bl+3,aL-8,bl+3,aL+8,bl-3,aL+8})
end
nS(118,266,78);nS(170,298,52);nS(362,264,70);nS(318,302,44)end
zOo[19]=function()local e={{'img',424,function(u,h,m,r)hQ(u,240-240*98//100,m-36,98)s.mid(0,480,m+348,'LIFE17',44,true)s.mid(0,480,m+393,s.pick(464,20,It()),20)
s.text(12,m-2,a.ver,14)end}}local r=a.saveTitle()if r then
if r==''then r=nil end
e[#e+1]={'b',r and d(-800)..r or d(-801),function()if a.load()then s.home(a.st.hero.dead and'dead'or'hero')else a.note(a.noRoom or d(-802))end end}
end
e[#e+1]={'g',{d(-803),s.link('creator')},{d(-804),function()local V=a.Create
a.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 7)V.reroll();V.code='';V.origin=1+a.Face.dice(#a.Story.ORIGINS)-1
s.go('origin')end}}return e
end
end
do
local Ae,E,G,R,V,X,a,ab,ak,cF,d,g8,gM,iF,jJ,kV,y=Sim.coldEnv[5404]()
zOo[8]=function()local u=ak:get('gifts');return u[V.gift or 1]or u[1]end
zOo[45]=function(f)local e=gM(f)if e then return e end
if V.p~=f or V.ru~=a.ru then g8.open(f)end
local b=a.st.hero
e={iF(f)}if V.said then e[#e+1]={'s',V.said}end
if V.line and V.line~=''then e[#e+1]={'t',V.line}end
if V.note then e[#e+1]={'s',V.note}end
if V.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',V.askText}for g,i in ipairs(ak:get('ask'..V.ask)[2])do e[#e+1]={'b',cF(G(i[1])),function()g8.answer(f,g)end}end
e[#e+1]={'b',d(-2790),function()V.ask,V.note=nil,nil end}return e
end
if V.mode=='gift'then
e[#e+1]={'s',d(-2791)}if not y.has(E.town(),'goods')then
e[#e+1]={'t',d(-2792)}
else
for g,u in ipairs(ak:get('gifts'))do
V.gift=g
e[#e+1]={'b',G(u[1]),function()V.gift=g;if kV('present',f)then V.mode=nil end end,a.money(u[2]*R),(X.can(X.by.present,nil,f))}end
end
return Ae(e)end
if V.mode=='help'then
e[#e+1]={'s',d(-2793)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=X.by[z]e[#e+1]={'b',a.T(i.name),function()kV(z,f)end,jJ(i),(X.can(i,nil,f))}end
local am=a.st.day-(f.helpDay or-99)<14 and d(-2794)
or b.hasRec and d(-2795)or nil
e[#e+1]={'b',d(-1335),function()f.helpDay=a.st.day;b.hasRec=true
a.news({'0hi','0hi'},0,ab.pairs(f))
V.said,V.note=nil,nil
V.line=d(-2797)end,nil,am}return Ae(e)end
e[#e+1]={'s',a.F(d(-2798),a.span(X.by[f.last~=a.st.day and'talk'or'chat'].mins))}
local u={'g'}for B,p in ipairs(ak:get('topic'))do u[#u+1]={G(p[2]),function()g8.say(f,p[1])end}end
e[#e+1]=u
local function bZ(A)return function()V.mode,V.said,V.note=A,nil,nil end end
u={'g',{d(-2774),function()kV('lesson',f)end},
{d(-2799),function()kV('treat',f,true)end},{d(-2800),bZ('gift')}}if f.rel>=55 then u[#u+1]={d(-2801),bZ('help')}end
e[#e+1]=u
return e
end
end
do
local E,G,R,S,a,aC,aD,aK,ag,ah,cE,cr,d,d4,dr,fe,hm,kJ,mc,qA,s,y=Sim.coldEnv[5409]()
zOo[9]=function(b)if not b.inj then return d(-4670)end
if b.inj.c then return d(-4671)end
return cE()end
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
zOo[43]=function()local b,c,V=S(),E.town(),fe:get('course')local e={{'h',d(-458)},{'r',d(-988),a.cap(G(ag.edu[b.edu+1]))..ah(d(-4731),b.edu+1,b.stats[4])}}
local o=b.course
local function ad(h)e[#e+1]=h end
if o then
local p=a.st.towns[o.town]ad({'t',G(V[o.kind])..' · '..y.name(p)})ad({'bar',d(-4732),o.done*100//o.need,o.done..'/'..o.need})if o.town==c.id or o.kind>3 then
ad({'t',ah(d(-4733),o.miss)})
if o.kind<=3 then ad(cr('study'..o.lv,nil,d(-4734)))end
else
ad({'t',ah(d(-4735),o.miss)})
local am=not hm(c,o.lv)and d(-4721)or b.cash<12*R and ah(d(-256),a.money(12*R))or nil
ad({'b',d(-4736),function()aC(-12*R,'gov','study');o.town,o.kind=c.id,hm(c,o.lv)end,a.money(12*R),am})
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
ad({'t',G(V[Q])})ad({'s',ah(d(-4744),qA[Q])})
ad(cr('enrol',nil,d(-4745)..' · '..a.money(mc[Q])))if b.job then ad(cr('enrol',true,d(-4746)))end
else
ad({'t',(cu==3 and d(-4747)or cu==2 and d(-4748)or d(-4749))..d(-4750)})
end
if Q~=cu then
local cc=aD.near('study'..cu)if cc[1]then ad({'t',d(-4751)})end
for B,t in ipairs(cc)do ad({'b',y.name(a.st.towns[t[2]])..' · '..a.span(t[1]),function()s.go('trip',t[2])end,d(-4752)..a.money(mc[cu])})end
end
return e
end
zOo[49]=function()local cL=aD.temper().have
local e={{'h',d(-4793)},{'s',d(-4794)}}for B,g in ipairs(kJ)do
if cL[g]then
local v=aK:get(g)e[#e+1]={'r',G(v.n),tostring(cL[g])}e[#e+1]={'s',G(v.d)}end
end
table.insert(e,3,{'t',#e>2 and d(-4795)
or d(-4796)})return e
end
end
do
local X,a,d,s,ua=Sim.coldEnv[5415]()
zOo[11]=function(b,c,B,j)if not ua(c,j)then return d(-8141)end
if b.did['ruin'..c.id..':'..j]==a.st.day then return d(-8142)end
end
zOo[12]=function(b,c,B,j)if not ua(c,j)then return d(-8141)end end
zOo[13]=function(i,j,eU)local am=X.can(i,nil,j)return{'b',a.T(i.name),function()local U=X.run(i,nil,j)if a.st.hero.dead then a.forget();s.home('dead')elseif U and i.id=='ruin_sleep'then a.save();s.home('hero')end
end,nil,am}end
end
do
local S,aK,dg=Sim.coldEnv[5416]()
zOo[14]=function(g)local b=S()if g=='eye'then return dg.get(b,'eyes')==2 and 1 or nil end
local A=aK[g]if not A then local c=b.traits;return c and c[g]or nil end
if dg.get(b,A[1])~=A[2]then return nil end
return b.aid and b.aid[A[1]]and 2 or 1
end
end
do
local P,y=Sim.coldEnv[5427]()
zOo[15]=function(c,g)return P(500,y.cost(c,g)//10)end
end
do
local E,Fz,J,P,R,S,a,bg,bs,cA,d,e2,fN,fh,fi,iH,q6,s,y,yV=Sim.coldEnv[5413]()
zOo[17]=function()local o,c=fh(),E.town()local Y,C=o.of,q6()
local e={{'h',d(-7251)}}if not Y and not C then e[2]={'t',d(-7353)};return e end
local O=e2:get('stance')local ki=Y and(20+fi(c)*15)*R or(4+fi(c)*3+(C and C.tier or 1)*4)*R
for g=1,3 do
e[#e+1]={'b',(o.st==g and'[x] 'or'[  ] ')..a.T(O[g][1]),function()o.st=g end,g==3 and'+'..a.money(ki)..d(-825)or nil}e[#e+1]={'s',a.T(O[g][2])}end
e[#e+1]={'bar',d(-7354),Y and Y.susp or o.dirt}local cl=cA(c)
e[#e+1]={'s',(o.st==1 and C and a.F(d(-7355),P(1,12-o.honor))or'')..d(-7356)..(cl<=3 and d(-7357)or cl<=7 and d(-5714)or d(-7358))..d(-7359)}
return e
end
zOo[46]=function(j)local c,o,b=E.town(),fh(),S()
local g,f=y.at(c,j or 0)if not g or y.ownerOf(f)~=1 then return{{'h',d(-7427)},{'t',d(-7428)}}end
local ne=y.price(c,j)local cv,uU=ne*70//100,ne*30//100
local u=Fz(c)local e={{'h',a.F(d(-7429),a.T(g.name))},
{'t',d(-7430)},
{'r',d(-7431),a.money(cv)},{'r',d(-7432),a.money(uU)},{'s',({d(-7433),d(-7434),
d(-7435)})[u]}}local bP=a.st.day//7
o.tb=o.tb or{}local dy=o.tb[c.id]==bP and d(-7436)or b.cash<ne and a.F(d(-4297),a.money(ne))or nil
e[#e+1]={'b',d(-7437),function()o.tb[c.id]=bP
if u==3 or u==2 and bg(c.id)<20 then
if u==3 then
bg(c.id,-6)if cA(c)>=6 then iH('bribe',c.id,uU,{'1pw','1pw'});a.note(d(-7438));return end
a.note(d(-7439));return
end
a.note(d(-7440));return
end
a.pay('hero',{c.id,'gov'},cv,'sale');a.pay('hero','world',uU,'bribe')c.plots[j]=f&~(3<<16)|2<<16
y.touch(c)bs({'1qH','1qH'},c.id,g.name)a.note(a.F(d(-7442),a.T(g.name)))
s.back()end,nil,dy}return e
end
zOo[54]=function(c,r)if r=='big'then return y.pop(c)>=600 end
if r=='rare'then return a.hash(a.st.seed,c.id,771)%4==0 end
if r=='rail'then return not y.rail(c)end
return r==''or J.around(c,r)>0
end
zOo[55]=function(c,g)local r=fN:get(g)if a.year()<r[4]or not yV(c,r[5])then return false end
for B,u in ipairs(fh().gw)do if u.c==c.id and(u.k==g or not u.e)then return false end end
if g=='rail'then for B,n in ipairs(J.roadsOf(c.id))do if y.rail(a.st.towns[n[1]==c.id and n[2]or n[1]])then return true end end return false end
return true
end
zOo[56]=function(c,g)local o=fh()local u={k=g,c=c.id,p=0,y=a.year(),me=0}o.gw[#o.gw+1]=u
bs({'1pG','1pG'},0,fN:get(g)[1],y.pair(c))
return u
end
end
do
local a,ks,ls,nl,oR,oc,tZ,zZz=Sim.coldEnv[5407]()
zOo[20]=function()if not(ctx and ctx.storage)then return end
if zZz.h90==nil then
local l=ks(oR)local U,b=pcall(a.parse,l or'')if U and type(b)=='table'and type(b.age)=='number'and type(b.year)=='number'then zZz.h90=b
elseif l and l:sub(1,1)~='{'then zZz.h90=l
else zZz.h90=a.saved()and''or false end
end
if not zZz.h90 then return end
if type(zZz.h90)=='table'then
local U,aa=pcall(a.Hero.name,zZz.h90)return U and type(aa)=='string'and aa..', '..zZz.h90.age..' · '..zZz.h90.year or''end
local d_,dT=zZz.h90:match('^([^\n]*)\n?(.*)$')return not a.ru and dT~=''and dT or d_
end
zOo[23]=function(l)if type(l)~='string'or l:sub(1,3)~='S1{'then return end
if l:sub(-1)=='}'then return 0 end
local k=tonumber(l:match('\n#(%d+)$'))if k and math.type(k)=='integer'and k<2147483647 then return k end
end
zOo[24]=function()local i,e=ks(ls),ks(nl)
local h,m=oc(i)or-1,oc(e)or-1
zZz.p31=math.max(zZz.p31 or 0,h,m)if m>h then return e,nl,i,ls end
return i,ls,e,nl
end
zOo[25]=function()if not(ctx and ctx.storage)then return end
if zZz.kL2 then return ks(zZz.kL2)end
local i=tZ()if oc(i)then return i end
end
end
do
local If,a,cX,d,rN,s,zZz=Sim.coldEnv[5421]()
zOo[21]=function(cj)return function()zZz.oo0,s.page=cj,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
zOo[22]=function()local e=If()table.insert(e,{'g',{d(-10038),cX('slots')},{d(-10052),rN(2)},
{d(-10061),cX('help')},{a.ru and'English'or'Русский',function()a.setLang(not a.ru)end},{d(-10072),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-10070));pcall(ctx.quit,ctx)end}})
return e
end
end
do
local E,G,GJ,J,M,P,R,S,a,aC,ag,ah,au,bh,ci,d,dD,gs,jX,jx,oX,qX,s,vp,wv,y,yc,yd,zZz=Sim.coldEnv[5411]()
zOo[26]=function()local A,q=dD(),a.st
local i=A.a
if not i then
i={{k=1,p=1000,v=1000,h={}}}A.a=i
for z,c in ipairs(q.towns)do
local az=y.count(c,'plant')>0 and ag.by.plant or y.count(c,'factory')>0 and ag.by.factory or y.count(c,'mine')>0 and ag.by.mine
if az and#i<7 and bh(q.seed,z,901)%4>0 then
local w=320+bh(q.seed,z,902)%40*40
i[#i+1]={k=2,c=z,u=az,b=(#i+q.seed)%12+1,p=w*(70+bh(q.seed,z,903)%70)//100,v=w,o=w,h={}}end
end
if i[3]then i[3].x=q.day+60+a.rnd(490)end
end
local m,cy=a.year(),{}
for B,p in ipairs(i)do cy[p.k]=true end
if m>=1971 and not cy[3]then
for o=1,M(4,q.nn or 1)do
local w=500+bh(q.seed,o,905)%30*120
if o~=J.natOf(q.towns[1])then i[#i+1]={k=3,c=o,p=w,v=w,h={}}end
end
end
if m>=1976 and not cy[4]then i[#i+1]={k=4,p=2000,v=2000,h={}}end
if m>=2010 and not cy[5]then i[#i+1]={k=5,p=360,v=360,h={}}end
return i
end
zOo[27]=function(p)return jX:get('brand')[p.b]end
zOo[28]=function(p)if p.k==2 then return'«'..G(qX(p))..'»'end
if p.k==3 then return G(jX:get('coin')[(p.c-1)%8+1])..' · '..J.natName(p.c)end
return p.k==1 and d(-5990)or p.k==4 and d(-5991)or d(-5992)end
zOo[29]=function(p)if p.k==2 then return G(ag.list[p.u].name)..', '..y.name(a.st.towns[p.c])end
return p.k==3 and d(-5993)or p.k==1 and d(-5994)or p.k==4 and d(-5995)
or d(-5996)end
zOo[30]=function(A)local t=A.nw
local p=t and A.a[t[2]]if not t or a.st.day-t[1]>=14 then return end
if t[3]==11 then return d(-6009)end
if t[3]==10 then return jx(p)..d(-6011)end
if t[3]==9 then return jx(p)..d(-6012)end
return jx(p)..': '..G(jX:get(t[3]>4 and'bad'or'good')[(t[3]-1)%4+1])end
zOo[31]=function(u,p,h,m,r,b)local fm,ex,e9=p.h,p.p,p.p
for B,w in ipairs(fm)do ex,e9=M(ex,w),P(e9,w)end
if(e9-ex)*16<p.p then ex,e9=ex-p.p//20-1,e9+p.p//20+1 end
local k,ao=#fm+1,{}for g=1,k do
local w=fm[g]or p.p
ao[#ao+1]=h+(g-1)*r//P(1,k-1);ao[#ao+1]=m+b-(w-ex)*b//(e9-ex)end
if k>1 then u:polyline(ao)end
end
zOo[32]=function(p)local D=p.h[P(1,#p.h-3)]or p.p
local k=(p.p-D)*100//P(1,D)return(k>0 and'+'or'')..k..'%'end
zOo[33]=function()local A,c=dD(),E.town()local i=vp()local N=0
for j,D in pairs(A.own)do N=N+wv(i[j],D.n)end
local e={{'h',d(-6013)},{'s',d(-6014)},{'t',d(-6015)..au(N)},s.tabs({d(-6016),d(-6017),d(-6018)},zZz.cj0,function(g)zZz.cj0=g end)}
if zZz.cj0==3 then
local dB
for j=1,#c.plots do
if ci(c,j)then
local K,r=c.id*1000+j,y.price(c,j)local p=A.ipo[K]dB=true
e[#e+1]={'r',G(y.at(c,j).name),d(-6019)..au(r)..(p and ah(d(-6020),p.s)or'')}if p then e[#e+1]={'bar',d(-6021),p.m,p.m>=50 and d(-6022)or p.m>=15 and d(-6023)or d(-6024)}end
local u={'g'}for B,l in ipairs{10,25,40}do
u[#u+1]={l..'%',function()if r<5000*R then return a.note(ah(d(-6025),au(5000*R),au(r)))end
if(p and p.s or 0)+l>80 then return a.note(d(-6026))end
local b9=r//100*l*92//100
gs(ah(d(-6027),l),ah(d(-6028),au(b9)),d(-6029),function()
aC('world','hero',b9,'issue')local t=A.ipo[K]or{s=0,m=60}t.s=t.s+l
A.ipo[K]=t
a.news({'1UE','1UE'},0,y.at(c,j).name,t.s)end)end}end
if p then
local o=r//100*p.s*11//10
u[#u+1]={d(-6031),function()
gs(d(-6032),au(o)..'.',d(-6033),function()if S().cash<o then return a.note(ah(d(-4297),au(o)))end
aC('hero','world',o,'issue');A.ipo[K]=nil
end)end}end
e[#e+1]=u
end
end
if not dB then e[#e+1]={'t',d(-6034)}end
return e
end
local dB
for j,p in ipairs(i)do
local D=A.own[j]if zZz.cj0==1 or D then
dB=true
e[#e+1]={'img',64,function(u,h,m,r)s.round(h-8,m,r+16,58)s.bold(h+2,m+6,jx(p),18);s.text(h+2,m+32,D and d(-6035)..D.n..' · '..au(wv(p,D.n))or oX(p),15)
yd(u,p,h+270,m+10,70,38)s.bold(h+352,m+6,au(p.p),17);s.text(h+352,m+32,p.dead and d(-6036)or yc(p),16)s.hit(h-8,m,r+16,58,function()s.go('paper',j)end)end}end
end
if not dB then e[#e+1]={'t',d(-6037)}end
local l=GJ(A)if l then e[#e+1]={'s',l}end
return e
end
end
do
local Bh,a,ab,d,qe,rW,s=Sim.coldEnv[5442]()
zOo[34]=function(g,aX)local f=ab.get()return{'b',aX,function()f[g]=not f[g]end,f[g]and d(-13267)or d(-4587)}
end
zOo[35]=function()local f=ab.get()local e={{'h',d(-13268)},{'s',d(-13269)},
{'b',d(-13270),function()rW('health',{40,50,65,80,0})end,tostring(f.health)},{'b',d(-13271),function()rW('floor',{0,100,500,1000,2500,5000})end,a.money(f.floor)},qe('food',d(-13272)),qe('job',d(-13273)),
qe('auto',d(-13274)),qe('quiet',d(-13275)),{'s',d(-13276)},
qe('family',d(-13277)),{'b',d(-13278),ab.target,a.money(f.target)}}if f.target>0 then e[#e+1]={'b',d(-13279),function()Bh(0)end}end
e[#e+1]={'b',d(-1035),function()a.save();s.back()end}
return e
end
end
do
local G,R,S,a,bL,ck,d,eA,gn,nC,s=Sim.coldEnv[5401]()
zOo[36]=function()local l,o=a.st.story,bL.chapter()if not l or not o then return nil end
if l.ended then return d(-1555)end
if l.pend then return d(-1556)end
local i=o.aim and ck(nC(o,l))or''if o.weeks then i=i..' · '..eA(l)..'/'..o.weeks*6 ..d(-1557)end
if o.days then i=i..' · '..(o.here and(l.localDays or 0)or a.st.day-l.day)..'/'..o.days..d(-1558)end
return i
end
zOo[37]=function()local l,o=a.st.story,bL.chapter()if not l or not l.pend or not o then return{{'h',d(-1574)},{'t',bL.aimText()or''}}end
local v=bL.def()local e={{'h',G(v.t)},{'s',d(-1575)..l.ch..d(-1576)..#v},{'gap',6},{'t',ck(gn(o))},{'gap',10}}if l.id=='rebuild'and l.ch==2 then
local v=a.Civic.scales(a.st.towns[l.home])e[#e+1]={'s',a.F(d(-1577),v.clean,v.care,v.safe)}
end
for g,D in ipairs(o.o)do
local k_
if l.id=='rebuild'and l.ch==2 then
local bm=S().cash-(g==3 and 5 or 15)*R
k_=bm>=0 and d(-1578)..' '..a.money(bm)or d(-1579)..' '..a.money(-bm)local c=a.st.towns[l.home]local K=({'clean','care','safe'})[g]
local bC,rW=a.Civic.scales(c)[K],a.Civic.scales(c,({'water','clinic','patrol'})[g])[K]k_=bC..' → '..rW..' · '..k_
end
e[#e+1]={'b',ck(D[1]),function()if bL.choose(g)then
a.save();s.back()if l.id=='rebuild'and l.ch==2 then s.go('local_history',l.home)end
end
end,k_}end
e[#e+1]={'gap',10}if l.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1580),function()l.off=true;l.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1581),function()l.off=true;s.back()end}
end
return e
end
end
do
local E,G,R,W,a,aD,aN,ah,au,bh,cQ,cj,d,d4,hz,i9,iQ,lR,pO,q,ra=Sim.coldEnv[5425]()
zOo[38]=function(k)local l,g=q(),a.W.natOf(E.town())if k then
k=W((l.ht[g]or 0)+k,0,100);l.ht[g]=k>0 and k or nil
end
return l.ht[g]or 0
end
zOo[39]=function(e,k)for B,h in ipairs(hz:get(k))do e[#e+1]=aD(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
zOo[40]=function()local l,c=q(),E.town()local g,e=0,{{'h',d(-12475)},false,{'bar',d(-12476),l.r},{'bar',d(-12477),lR()},
{'s',d(-12478)},i9(1,d(-12479),d(-12480),d(-7425))}for B,w in pairs(l.tf)do if w>=100 then g=g+1 end end
e[2]={'s',G(hz:get(16)[g>=3 and 1 or g>0 and 2 or l.r>=50 and 3 or l.r>=20 and 4 or l.r>0 and 5 or 6])..(l.k>0 and d(-12481)..l.k or'')}
if a.Towns.gone(c)then e[#e+1]={'t',d(-12482)};return e end
if cj[1]==1 then
cQ(e,11)e[10],e[11]={'s',a.Law.risk(c)},{'s',d(-12483)}
if l.pk then
cQ(e,5)e[#e+1]=aD(d(-12484),2)else
for j,h in ipairs(hz:get(4))do e[#e+1]=aD(G(h[1])..d(-12485)..j..d(-12486)..au(h[2]*14//10*R),2,j)end
e[#e+1]={'s',d(-12487)}
end
e[#e+1]={'gap',6}e[#e+1]=aD(d(-12488),20,nil,a.span(180))elseif cj[1]==2 then
for j,A in ipairs(l.g)do aN(e,A,d(-12489)..A.s..d(-12490)..A.l,d(-12491),9,j)end
e[#e+1]={'s',ah(d(-12492),au(l.inc or 0))}if#l.g<5 then
local hl,bt=a.year()*12+a.month(),0
for B,A in ipairs(l.g)do bt=bt|1<<A.n end
for j=1,3 do
local k=bh(a.st.seed,c.id*19+j,hl)%10+1
if bt&1<<k==0 then
local A={n=k,f=k==4 or k==6 or k==9,s=8+bh(a.st.seed,c.id+j*5,hl+1)%22,l=60,c=c.id}bt=bt|1<<k
aN(e,A,d(-12489)..A.s..d(-12493),d(-12494)..au(A.s*2*R),8,A)end
end
end
else
local ji,hs=d4(c)
local w=l.tf[c.id]or 0
e[7]={'bar',a.Town.name(c),w}e[8]={'t',w>=100 and d(-12495)or ah(d(-12496),ji,(function()
local ci=ra()+pO()//2+w//4
return ci>=hs*3//2 and d(-12497)or ci>=hs and d(-12498)or ci*3//2>=hs and d(-12499)or d(-12500)
end)())}if w<100 then
cQ(e,12)e[11]=aD(d(-12501),19,1)end
for z,h in pairs(l.tf)do
local pw=h>=100 and d(-12502)or h>=60 and d(-12503)or h>=30 and d(-12504)or d(-12505)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..pw..d(-12506)..au(iQ(z,h))}end
e[#e+1]={'s',d(-12507)}end
return e
end
end
do
local a,d,s,zZz=Sim.coldEnv[5391]()
zOo[44]=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return zZz.m43 end,function(w)zZz.m43=w end)e[#e+1]={'b',i[4]..' '..a.money(zZz.m43*100),function()local k=zZz.m43*100
s.back();zZz.m43=0
local n=i[5](k)if type(n)=='string'then a.note(n)end
a.save()end,nil,zZz.m43<1 and d(-766)or nil}return e
end
end
do
local HF,a,aM,ab,d,lA,s=Sim.coldEnv[5433]()
zOo[47]=function(b,j)local C=b.job
local z=C and C.team and C.team[j]if z then
for B,f in ipairs(b.pp)do
if f.uid==z and f.work==C.plot and f.town==C.town then return f end
end
end
end
zOo[48]=function()local b=a.st.hero
local e={{'h',d(-5773)},{'s',d(-12851)}}
e[#e+1]={'b',d(-12852),s.link('schoolmates')}for j,lc in ipairs(HF)do
local f=aM.member(b,j)e[#e+1]={'r',a.T(lc),f and ab.name(f)or d(-12853)}if f then
e[#e+1]={'bar',d(-12854),f.rel,f.rel}
e[#e+1]=s.action('teamwork',nil,j,a.T(lA[j]))if j==3 then e[#e+1]=s.action('teamwork',nil,4,a.T(lA[4]))end
end
end
return e
end
end
do
local G,a,aH,aL,ag,b5,b7,d,fd,ve,y,zZz=Sim.coldEnv[5432]()
zOo[50]=function(i)return i and a.st.towns[i.t]end
zOo[51]=function(i)local c=aH(i)if not c or zZz.T0.a~=i then return{{'h',d(-12772)}}end
local g=b7()local sz=aL(c,g)
local e={{'h',a.F(d(-12785),G(g.name))},{'s',y.name(c)..d(-12786)}}local ci=zZz.T0.who=='hero'and g.cap>0 and g.cap<=8 and zZz.T0.w==1 and not a.st.self
if not ci and zZz.T0.c==0 then zZz.T0.c=3 end
local o=zZz.T0.c>0 and b5.crews(c)[zZz.T0.c]local N=o and b5.price(o,sz,zZz.T0.who=='hero')or sz*45//100
local dx=zZz.T0.who=='hero'and ve(c)and y.land(c)or 0
local ay=zZz.T0.at and c.plots[zZz.T0.at]~=0 and y.at(c,zZz.T0.at)
if ay then dx=dx+b5.razeCost(c,ay)end
e[#e+1]={'h',d(-12787)}if ci then
e[#e+1]={'b',(zZz.T0.c==0 and'[x]  'or'[  ]  ')..d(-12788),function()zZz.T0.c=0 end,a.money(sz*45//100)}
e[#e+1]={'s',d(-12789)}
end
b5.crewRows(e,c,sz,zZz.T0.c,function(k)zZz.T0.c=k end,zZz.T0.who)e[#e+1]={'h',d(-12790)}e[#e+1]={'r',d(-953),a.money(N+dx)..(dx>0 and d(-12791)or'')}e[#e+1]={'r',d(-12665),o and a.F(d(-12679),ag.weeks(g)*b5.KIND:get(o.k)[5]//100)or a.F(d(-12792),ag.weeks(g)*10)}
local dO=b5.purse(c,zZz.T0.who)<N+dx and(zZz.T0.who=='hero'and d(-12668)or d(-7288))or nil
e[#e+1]={'b',zZz.T0.who=='hero'and a.F(d(-12793),a.money(N+dx))or a.F(d(-12794),a.money(N)),
function()fd(c,g,N)end,nil,dO}if zZz.T0.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(g.cap>0 and'h'or'b',N+dx,function()return fd(c,g,N)end)end
return e
end
end
do
local ah,eN,gg=Sim.coldEnv[5406]()
zOo[52]=function()local x,F=ah(),{}for j,g in ipairs(x.kids)do if eN(g)>=1 then F[#F+1]=j end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=gg()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
end
do
local I,a,ah,d,ql,s=Sim.coldEnv[5437]()
zOo[53]=function()local b,p=a.st.hero,ah.mate()local O=ah.heirs()local e={{'h',d(-3954)},{'t',d(-13092)}}if O[1]=='far'then e[#e+1]={'s',d(-13093)};return e end
e[#e+1]={'s',d(-13094)}for B,z in ipairs(O)do
local aX=z=='sp'and a.People.name(p)or ah.kidName(a.st.fam.kids[z])..' · '..ah.age(a.st.fam.kids[z])local r=ql(b.testament,z,p)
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
local E,a,aU,aa,b2,c7,cB,d,eS,eq,g4,gR,gf,h1,h4,hr,jZ,jp,kZ,nL,xs=Sim.coldEnv[5408]()
zOo[57]=function()local c=E.town()local u,v3=c7(),jZ()local e={{'h',d(-4344)}}if not jp(c)then e[#e+1]={'t',d(-462)};return e end
local dq={}for K,k in pairs(u.loc)do if K//100==c.id and k>0 then dq[#dq+1]=K%100 end end
table.sort(dq)for B,z in ipairs(dq)do
local K=c.id*100+z
e[#e+1]={'b',d(-4346)..aa(z)..' x'..u.loc[K],function()if z==7 and aU(7)>0 then return cB(d(-4270))end
if gf(z)then return cB(d(-4276))end
u.loc[K]=u.loc[K]>1 and u.loc[K]-1 or nil
b2(z)end}end
dq={}for z in pairs(v3)do if h4[z]and aU(z)>(h1(z)and 1 or 0)then dq[#dq+1]=z end end
table.sort(dq)
if#dq>0 then e[#e+1]={'gap',8}end
for B,z in ipairs(dq)do
e[#e+1]={'b',d(-4347)..aa(z),function()local r=u.w[z]if eq(z)then u.loc[c.id*100+z]=(u.loc[c.id*100+z]or 0)+1;if aU(z)==0 then u.w[z]=nil elseif r then u.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4339)}end
return e
end
zOo[58]=function(z)local v,o,l,m,H,f,fU,L,k,x=h4[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(v),tonumber(o),tonumber(l),tonumber(m),tonumber(H),tonumber(f),tonumber(fU),tonumber(L),tonumber(k),x
end
zOo[59]=function(c,z)local ah,u=kZ(c),c7()
local p=ah.q
if not p then
p={}local dD=gR()for g=1,eS do p[g]=hr(c,g,ah,dD)end
ah.q=p
end
return p[z]-(u.b[c.id*100+z]or 0)end
zOo[60]=function(z)
if z==1 then return a.st.hero.stock>=2 end
local bS=h4[z]:match('b(%d)')if bS then return c7().bag==tonumber(bS)end
return aU(z)>0
end
zOo[70]=function()local w=nL()if not w then return end
local o=g4:get(w.m)return setmetatable({},{__index=function(B,g)
if g=='cond'then return w.c elseif g=='town'then return w.t elseif g=='kind'then return o.k elseif g=='name'then return o[1]elseif g=='tank'then return o.k=='car'and 20 or nil elseif g=='fuel'then return o.k=='car'and(w.fuel or 20)or nil end
end,__newindex=function(B,g,h)if xs[g]then w[xs[g]]=h end end})
end
end
do
local E,G,J,P,R,a,aJ,aM,at,bh,bz,cF,d,db,hj,ih,lo,nz,s,sE,wi,y,zZz=Sim.coldEnv[5418]()
zOo[61]=function(w)if type(w)=='table'then return d(w[1],w[2])end return d(w)end
zOo[62]=function(i1)local q=a.st
local aO=q.hero.town
local o=zZz.qG2[i1 and 2 or 1]if o and o.from==aO and o.st==q then return o end
o={from=aO,st=q,km={[aO]=0},prev={}}
local b3,bQ=o.km,{}while true do
local _
for z=1,#q.towns do if b3[z]and not bQ[z]and(not _ or b3[z]<b3[_])then _=z end end
if not _ then break end
bQ[_]=true
for B,n in ipairs(J.roadsOf(_))do
if not i1 or n[4]==1 then
local ca=n[1]==_ and n[2]or n[1]local v=b3[_]+n[3]
if not b3[ca]or v<b3[ca]then b3[ca]=v;o.prev[ca]=n end
end
end
end
zZz.qG2[i1 and 2 or 1]=o
return o
end
zOo[63]=function(g,ar)local q=a.st
local i,e=E.town(),q.towns[ar]local b3,aG,dw,hU
if g==1 then
if a.year()<1928 or not(y.has(i,'bus')and y.has(e,'bus'))then return end
b3=db().km[ar]if not b3 then return end
aG,dw,hU=b3*2+20,b3*3,6
elseif g==2 then
b3=db(true).km[ar]if not b3 then return end
if not(y.has(i,'train')and y.has(e,'train'))then return 0,0,-1 end
aG,dw,hU=b3+30,b3*4,8
elseif g==3 then
if y.count(i,'port')==0 or y.count(e,'port')==0 then return end
b3=J.dist(i.cells[1],e.cells[1])*J.KM
aG,dw,hU=b3*3+40,b3*2,6
else
b3=J.dist(i.cells[1],e.cells[1])*J.KM
if a.year()<1938 or b3<40 or y.pop(i)<1500 or y.pop(e)<1500 then return end
aG,dw,hU=b3//4+45,P(18*R,b3*8),5
end
local k=bh(q.seed,q.day,i.id*32+ar,g)%hU
local dh=g==2 and a.Trade.pass(i.id,ar)
return dh and 0 or a.Living.fare(a.px(P(3*R,dw))),aG,g==2 and k+1 or k
end
zOo[64]=function()local q,c=a.st,E.town()
local e={{'h',d(-8926)}}local bO={}for z=1,#q.towns do
if z~=c.id then
local al,o0,nH
for g=1,4 do
local dw,aG,hU=sE(g,z)if dw and hU>=0 and(not al or dw<al)then al,o0,nH=dw,g,aG end
end
if al then bO[#bO+1]={z,al,o0,nH}end
end
end
table.sort(bO,function(h,m)if h[2]~=m[2]then return h[2]<m[2]end return h[1]<m[1]end)if#bO==0 then e[2]={'t',d(-8927)}end
for B,n in ipairs(bO)do
local p=q.towns[n[1]]e[#e+1]={'b',y.name(p),function()zZz.cj1=1
s.back()local as=s.stack[#s.stack]if as[1]=='trip'then as[2]=n[1]else s.go('trip',n[1])end
end,d(-837)..a.money(n[2])}e[#e+1]={'s',G(nz[n[3]][3])..' · ~'..a.span(n[4])..' · '..J.natName(J.natOf(p))}
end
return e
end
zOo[71]=function()local b=a.st.hero
local w=a.Things and a.Things.vehicle and a.Things.vehicle()or b.ride
if type(w)=='table'and(w.town==nil or w.town==b.town)then return w end
end
zOo[72]=function(ar)local q,b,c=a.st,a.st.hero,E.town()local h8=q.towns[ar]local e={{'h',a.F(d(-8896),y.name(h8))}}if bz()then e[2]={'t',d(-8897)};return e end
if ar==c.id then e[2]={'t',d(-8898)};return e end
local af=J.route(c.id,ar,'foot')local sJ,b3,_={},0,c.id
for B,n in ipairs(af and af.legs or{})do
_=n[1]==_ and n[2]or n[1]b3=b3+n[3]if _~=ar then sJ[#sJ+1]=y.name(q.towns[_])end
end
local bn=J.natOf(h8)e[#e+1]={'t',a.F(d(-8899),a.cap(y.class(h8)),y.pop(h8),J.natName(bn),b3)
..(#sJ>0 and' '..a.F(d(-8900),table.concat(sJ,', '))or'')..(bn~=J.natOf(c)and' '..d(-8901)..(lo(bn)and' '..d(-8902)or'')or'')}
e[#e+1]={'b',d(-8903),function()aM.start('foot',ar)end,a.span(b3*15),not af and d(-670)or nil}local w=ih()if w then e[#e+1]={'b',d(-8904)..wi(w),function()aM.start('ride',ar)end,nil,not af and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8905),d(-8906),d(-8907)},zZz.cj1,function(g)zZz.cj1=g end)if zZz.cj1==1 then
local dB
for g=1,4 do
local dw,aG,hU=sE(g,ar)if dw then
dB=true
if hU<0 then e[#e+1]={'b',d(-8908),nil,nil,d(-8909)}
else
local gT=q.min+aG>a.DAY
e[#e+1]={'b',G(nz[g][3])..' · '..(gT and d(-8910)or G(nz[g][5])),function()aM.buy(g,ar)end,a.money(dw+(gT and 4*R or 0)),hU==0 and d(-8911)or nil}e[#e+1]={'s',d(-8912)..a.span(aG)..(gT and d(-8913)or'')..(hU>0 and' · '..d(-8914)..hU or'')}
end
end
end
if not dB then e[#e+1]={'t',d(-8915)}end
e[#e+1]={'s',d(-8916)}
e[#e+1]={'b',d(-8917),s.link('tickets')}elseif zZz.cj1==2 then
if w then
local kR=w.kind=='car'e[#e+1]={'t',wi(w)..': '..d(-4367)..w.cond..'/10'..(kR and d(-8918)..(w.fuel or 0)..'/'..(w.tank or 20)or'')}
if kR and(w.fuel or 0)<(w.tank or 20)then e[#e+1]={'b',cF(d(-8919)),aM.service}elseif w.cond<9 then e[#e+1]={'b',d(-4369)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*R),aM.service}end
else e[#e+1]={'t',d(-4375)}end
if at.cars then e[#e+1]={'b',d(-8920),s.link('cars')}end
else
local U,dM,bF,eV=hj(ar)e[#e+1]={'t',dM}if eV then e[#e+1]={'s',eV>=55 and d(-8921)or eV>=35 and d(-8922)or d(-8923)}end
if U then e[#e+1]={'b',d(-8924)..y.name(q.towns[bF[1]==c.id and bF[2]or bF[1]]),function()aM.lift(ar)end,a.span(bF[3]*(a.year()<1925 and 6 or 2)+10)}end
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
local G,I,Iu,a,aZ,d,lc,mF,s=Sim.coldEnv[5446]()
zOo[66]=function(b)local C=b.job
local g=C and G.at(a.st.towns[C.town],C.plot)local n=a.Career.field(C)or 8
if n>7 then n=8 end
if n==1 and C.tier<2 or n==3 and C.tier<3 then n=8 end
return n,g
end
zOo[67]=function()local b=a.st.hero
local n=lc(b)
local e={{'h',aZ.post(b)or d(-13565)},{'t',a.T(mF[n][2])},s.action(Iu,nil,nil,a.T(mF[n][1]),d(-13566))}if n==7 then e[#e+1]={'r',d(-13567),a.money(a.Money.limit())}end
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
local b3=bF[3]local dh=bZ.rail and a.Trade and a.Trade.pass(bF[1],bF[2])
return b3*bZ.per+bZ.add,dh and 0 or b3*bZ.fare,b3*bZ.tire//10
end
zOo[69]=function(aO,ar,k5)local G=a.st.towns
local al,ey,bQ={[aO]=0},{},{}while true do
local _
for z,v in pairs(al)do if not bQ[z]and(not _ or v<al[_]or v==al[_]and z<_)then _=z end end
if not _ or _==ar then break end
bQ[_]=true
for B,n in ipairs(J.roadsOf(_))do
local ca=n[1]==_ and n[2]or n[1]local A
for B,bZ in ipairs(J.MODES)do
if not k5 or bZ.id==k5 then
local aG=J.leg(n,bZ)if aG and(not A or aG<A)then A=aG end
end
end
if A and(not al[ca]or al[_]+A<al[ca])then al[ca]=al[_]+A;ey[ca]={_,n}end
end
end
if not al[ar]then return end
local gx,_={},ar
while _~=aO do table.insert(gx,1,ey[_][2]);_=ey[_][1]end
return{mins=al[ar],legs=gx,first=#gx>0 and(gx[1][1]==aO and gx[1][2]or gx[1][1])or ar}end
end
Sim.ov=zOo error('',0)
