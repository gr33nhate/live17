return{function()
do
local a=Sim
local d,af,J,w,E,T,s,_=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local as=s.screens
local function k4(i,j,h,aG,al)local F={}aG=aG or i.mins
al=al or T.costOf(i,E.town(),j or 0)if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if aG>0 then F[#F+1]=a.span(aG)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function eF(i,j,h,aT,eW,et)if type(i)=='string'then i=T.by[i]end
local aj=T.can(i,j,h)local function dm()local ac=T.run(i,j,h)
if ac and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif ac then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif et then et()end
end
end
local dk=i.sure and function()s.ask(a.T(i.name)..'?',eW or k4(i,j,h)or'',d(-787),dm)end or dm
return{'b',aT or a.T(i.name),dk,eW or k4(i,j,h),aj}end
s.action=eF
function s.moneyRow(i,j)if type(i)=='string'then i=T.by[i]end
local b=a.st.hero
local eb=i.id=='put'and b.cash or b.bank
return{'b',a.T(i.name),function()s.sum(a.T(i.name),(i.id=='put'and d(-788)or d(-789))..a.money(eb),eb,a.T(i.name),function(k)
local ac,aj=T.run(i,j,k)return not ac and aj or nil
end)end,a.money(eb),eb<=0 and(i.id=='put'and d(-790)or d(-791))or T.can(i,j,1)}end
local function ym(e,M,al,z,h,I)
if not a.Money then return end
local b=a.st.hero
local k=al-a.Money.own(M,al)b.cash=b.cash+k
local aj=T.can(T.by[z],nil,h)b.cash=b.cash-k
if not aj then e[#e+1]=a.Money.creditRow(M,al,function()return T.run(T.by[z],nil,h)and true or false end,I)end
end
local function DN(c,cL)local bH,F={},{}for C,j in ipairs(w.find(c,cL))do
local M=w.kindOf(c.plots[j])if not bH[M]then bH[M]=true;F[#F+1]=j end
end
return F
end
local function ib(t,j8,j9,n)local function _(R)local F={}
for f=1,#R,2 do F[f]=j8+R[f]*n//100;F[f+1]=j9+R[f+1]*n//100 end
return F
end
local function jy(R,e6)t:polygon(_(R),{fill=true,color=e6 and 0 or nil})end
local function pL(h,m,l,e6)t:circle(j8+h*n//100,j9+m*n//100,l*n//100,{fill=true,color=e6 and 0 or nil})end
pL(374,72,32)jy({240,150,440,250,240,350,40,250})t:polygon(_({40,257,240,357,240,388,40,288}),{})for f=1,2 do local v=f*10;t:line(j8+40*n//100,j9+(257+v)*n//100,j8+240*n//100,j9+(357+v)*n//100)end
jy({240,357,440,257,440,288,240,388})local function tI(cx,bC,P,lD,l,kY,up)
jy({cx,bC-7,l+8,kY+3,P-8,lD+3},true)jy({cx,bC,l,kY,P,lD})local dp=bC+up
local function bv(bA,bG,c)return bA+(cx-bA)*(100-c)//100,bG+(bC-bG)*(100-c)//100 end
local b4,ch=bv(P,lD,up*100//(lD-bC))local ba,a7=bv(l,kY,up*100//(kY-bC))local r=ba-b4
jy({cx,bC+6,ba-5,a7,b4+r*78//100,dp+9,b4+r*60//100,dp-4,b4+r*42//100,dp+12,b4+r*24//100,dp-2,b4+5,ch},true)end
tI(210,56,96,228,326,222,56)tI(126,128,60,254,198,244,34)tI(320,112,246,240,412,250,40)local a6={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for f=1,#a6-5,3 do
local bA,bG,ri,bj,aE,oW=a6[f],a6[f+1],a6[f+2],a6[f+3],a6[f+4],a6[f+5]local b1,b5=bj-bA,aE-bG
local k=math.max(1,math.floor(math.sqrt(b1*b1+b5*b5)))local cx,bC=-b5*100//k,b1*100//k
jy({bA+cx*ri//200,bG+bC*ri//200,bj+cx*oW//200,aE+bC*oW//200,bj-cx*oW//200,aE-bC*oW//200,bA-cx*ri//200,bG-bC*ri//200},true)
pL(bj,aE,oW//2,true)end
local function mG(bb,aI,b)local function eq(u)local c=b//3
local ao={bb,aI-b-u}local fn={}for j=1,3 do
local m=aI-b+j*c-c//5
local iF=b*(4+j*5)//40
fn[#fn+1]={iF+u,m+u}if j<3 then fn[#fn+1]={iF*5//10+u,m-c//6+u}end
end
for C,p in ipairs(fn)do ao[#ao+1]=bb+p[1];ao[#ao+1]=p[2]end
for j=#fn,1,-1 do ao[#ao+1]=bb-fn[j][1];ao[#ao+1]=fn[j][2]end
return ao
end
jy(eq(5),true)jy({bb-7,aI-8,bb+7,aI-8,bb+7,aI+12,bb-7,aI+12},true)jy(eq(0))jy({bb-3,aI-8,bb+3,aI-8,bb+3,aI+8,bb-3,aI+8})
end
mG(118,266,78);mG(170,298,52);mG(362,264,70);mG(318,302,44)end
as.start=function()local e={{'img',424,function(t,h,m,r)ib(t,240-240*98//100,m-36,98)s.mid(0,480,m+358,'LIFE 17',44,true)s.mid(0,480,m+401,d(-792),20)
s.text(12,m-2,a.ver,14)end}}local r=a.saveTitle()if r then
if r==''then r=nil end
e[#e+1]={'b',r and d(-793)..r or d(-794),function()if a.load()then s.home(a.st.hero.dead and'dead'or'hero')else a.note(d(-795))end end}
end
e[#e+1]={'g',{d(-796),s.link('creator')},{d(-797),function()local U=a.Create
a.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 7)U.reroll();U.code='';U.origin=1+a.Face.dice(#a.Story.ORIGINS)-1
s.go('origin')end}}return e
end
as.gen=function(bi)return{{'h',d(-798)},{'t',a.F(d(-799),bi or'')}}end
as.cat=function(ej)local c=E.town()local ah
for C,o in ipairs(T.CATS)do if o[1]==ej then ah=a.T(o[2])end end
local e,kW={{'h',ah}},{}for C,i in ipairs(T.list)do
if i.cat==ej and T.shown(i)then
if not i.tag then
if i.id~='letter'then e[#e+1]=eF(i)end
elseif i.id=='put'or i.id=='take'then
if w.has(c,i.tag)then
local b=a.st.hero
e[#e+1]=s.moneyRow(i,nil)else kW[#kW+1]=i end
elseif i.id=='letter'then
if not w.has(c,i.tag)then kW[#kW+1]=i end
else
local ad=DN(c,i.tag)for C,j in ipairs(ad)do e[#e+1]=eF(i,j,nil,a.T(w.at(c,j).name)..': '..a.T(i.name))end
if#ad==0 then kW[#kW+1]=i end
end
end
end
if#kW>0 then
e[#e+1]={'gap',8}
e[#e+1]={'t',d(-800)}for C,i in ipairs(kW)do
local z,ae=J.nearest(c.id,i.tag)e[#e+1]={'s',a.T(i.name)..' — '..(z and a.F(d(-801),w.name(a.st.towns[z]),a.span(ae.mins))or d(-802))..'.'}
end
e[#e+1]={'b',d(-803),function()s.home('map')end}end
return e
end
as.ask=function(i)if not i then return{{'h',''}}end
return{{'h',i[1]},{'t',i[2]or''},{'gap',8},{'b',i[3],function()s.back();local n=i[4](i[5]);if type(n)=='string'then a.note(n)end;if not i[6]then a.save()end end},
{'b',d(-804),function()s.back()end}}end
as.home=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'h',d(-805)}}local ab=b.home
if ab then
local gB=q.towns[ab.town]local f=w.at(gB,ab.plot)e[#e+1]={'t',a.T(f.name)..', '..w.name(gB)..'. '..(ab.kin and d(-806)
or ab.own and d(-807)or ab.flat and a.F(d(-808),ab.flat,a.money(T.flatFee(gB,ab.plot,ab.flat)))or a.F(d(-809),a.money(w.rentAt(gB,ab.plot))))}
else e[#e+1]={'t',d(-810)}end
a.Archive.rows(e)a.Bio.rows(e,b)if ab and ab.own then e[#e+1]={'b',d(-811),function()if a.House and a.st.hero.town==ab.town then a.House.ensure(q.towns[ab.town],ab.plot)end;s.go('house',{t=ab.town,i=ab.plot,own=true})end}end
if as.estates then e[#e+1]={'b',d(-812),s.link('estates')}end
e[#e+1]={'s',d(-813)}
if ab and ab.town==c.id then e[#e+1]=eF('sleep_home')end
if w.has(c,'bed')then e[#e+1]=eF('sleep_inn',nil,nil,nil,a.T(w.at(c,w.find(c,'bed')[1]).name))else e[#e+1]={'s',d(-814)}end
for C,g in ipairs(b.pp)do if not T.can(T.by.stay,nil,g)then e[#e+1]=eF('stay',nil,g,a.F(d(-815),_.name(g)))end end
e[#e+1]=eF('sleep_out')e[#e+1]={'gap',8}for j=1,#c.plots do
local f,g=w.at(c,j)if f and f.cap>0 and w.ownerOf(g)==2 and w.isOpen(c,j)and not(ab and ab.town==c.id and ab.plot==j)then
e[#e+1]=eF('move_in',nil,j,a.F(d(-816),a.lower(a.T(f.name))))end
end
local ar=w.rooms(c,b.home)local dj
for M=1,5 do
local j=ar[af.list[M].id]if j then
if not dj then e[#e+1]={'t',d(-817)};dj=true end
e[#e+1]=eF('rent',nil,j,a.T(w.at(c,j).name),a.money(w.rentAt(c,j))..d(-818))end
end
for M=1,5 do
local j=ar[af.list[M].id]if j and af.list[M].cap>8 then
if dj~=2 then e[#e+1]={'t',d(-819)};dj=2 end
local aJ={'g'}for k=2,4 do aJ[#aJ+1]={a.F(d(-820),k,a.money(T.flatPrice(c,j,k))),function()s.go('flat',{t=c.id,i=j,n=k})end}end
e[#e+1]={'s',a.T(w.at(c,j).name)}e[#e+1]=aJ
end
end
if ab and ab.flat and ab.town==c.id then
e[#e+1]={'b',d(-821),function()s.ask(d(-822),a.money(T.flatPrice(c,ab.plot,ab.flat)*4//5),d(-823),function()return a.F(d(-824),a.money(T.sellFlat(b)))end)end,a.money(T.flatPrice(c,ab.plot,ab.flat)*4//5)}
end
if not dj then e[#e+1]={'t',d(-825)}end
if ab and(ab.rent or ab.kin)then e[#e+1]=eF('leave_home',nil,nil,ab.town~=c.id and a.F(d(-826),w.name(q.towns[ab.town]))or nil)end
if ab and ab.town==c.id and ab.own then e[#e+1]=eF('sell_home',nil,nil,nil,a.money(a.px(af.cost((w.at(c,ab.plot))))*4//5))end
do
e[#e+1]={'gap',8}e[#e+1]={'t',(T.ownHome(c)or ab and ab.own)and d(-827)or d(-828)}
local f=af.list[af.by.hut]e[#e+1]={'b',d(-829),function()s.go('project',{t=c.id,home=true,who='hero'})end,d(-830)..a.money(w.cost(c,f)*45//100+w.land(c)),w.scan(c).free==0 and d(-831)or nil}
end
return e
end
local O,di=a.Map,a.TownArt
local rK={s={'0D0','0D0'},l={'0D1','0D1'},p={'0D2','0D2'},a={'0D3','0D3'},f={'0D4','0D4'},h={'0D5','0D5'},H={'0D6','0D6'},m={'0D7','0D7'}}local function hR(t,m,b)s.round(8,m,464,b,10,2)end
local function aM(t,h,m,r,b,aT,a8,g3)s.btn(h,m,r,b,aT,a8,g3)end
as.layers=function()local cZ={d(-840),d(-841),d(-842),d(-843)}local e={{'h',d(-844)}}
e[#e+1]={'b',d(-845),s.link('compare')}for f=1,4 do e[#e+1]={'b',(O.on[f]and'[x]  'or'[  ]  ')..cZ[f],function()O.toggle(f)end}end
return e
end
function s.mapAt(c,bn)O.sel=c.cells[bn and w.wardOf(bn)or 1]O.center,O.big=O.sel,false
s.home('map')end
as.spots=function()local q,b=a.st,a.st.hero
local e={{'h',d(-846)}}local function aJ(c,at,bn)e[#e+1]={'b',at,function()s.mapAt(c,bn)end}end
e[#e+1]={'b',d(-845),s.link('compare')}
aJ(E.town(),d(-847)..w.name(E.town()))if b.home then local c=q.towns[b.home.town];aJ(c,d(-848)..w.name(c)..', '..a.T((w.at(c,b.home.plot)).name),b.home.plot)end
if b.job then local c=q.towns[b.job.town];aJ(c,d(-849)..w.name(c)..', '..a.T((w.at(c,b.job.plot)).name),b.job.plot)end
if as.estates then e[#e+1]={'b',d(-850),s.link('estates')}end
return e
end
as.map=function()local q,b=a.st,a.st.hero
local bo=E.town()O.pin=bo.cells[1]O.center=O.center or O.pin
local wm
local function ib(t)wm(t)
O.draw(t)s.hit(0,82,480,494,function(h,m)local j=O.hexAt(h,m)if not j then return end
O.sel=j
if O.big then O.big=false;O.center=j end
end)local fn={{function(h,m)O.pic(t,'flag',h,m)end,s.link('spots')},{function(h,m)O.pic(t,'layers',h,m)end,s.link('layers')},
{function(h,m)t:rect(h-10,m-1,21,3,{fill=true});t:rect(h-1,m-10,3,21,{fill=true})end,function()if O.big then O.big=false;O.center=O.sel or O.pin;return end
local z=J.owner(O.sel or O.pin)if z==bo.id then s.openWard(w.wardAt(bo,O.sel or O.pin))elseif z then a.note(d(-851))
else a.note(d(-852))end
end},{function(h,m)t:rect(h-10,m-1,21,3,{fill=true})end,function()O.big=true end},{function(h,m)O.pic(t,'aim',h,m)end,function()O.big=false;O.center=O.pin;O.sel=nil end}}
for f,e in ipairs(fn)do
local a7=327+49*(f-1)s.paper(422,a7,52,45);s.round(422,a7,51,44)e[1](448,a7+22)s.hit(422,a7,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for j=1,3 do s.fill(427+j*9,313-j*8,6,j*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function wm(t)local dR=O.sel or O.pin
local z=J.owner(dR)s.paper(0,577,480,128)hR(t,582,118)if a.said then
local cI=s.wrap(a.said,17,440)for f=1,math.min(#cI,5)do s.text(20,588+(f-1)*21,cI[f],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local c=q.towns[z]local bF=w.pop(c)O.pic(t,bF<200 and'hut'or'place',42,640)t:rect(76,592,1,98,{fill=true})s.bold(88,590,w.name(c),22)s.text(88,620,a.F(d(-853),w.class(c),bF),17)if z==bo.id then
local v=w.wardAt(c,dR)s.text(88,644,d(-854),17)s.text(88,666,a.Civic.ward(c,v),16)aM(t,316,596,146,90,d(-855),function()s.openWard(v)end,true)else
local aG=J.reach(bo.id)[z]s.text(88,644,aG and a.F(d(-856),a.span(aG))or d(-857),17)
local aT=a.Civic.ward(c,w.wardAt(c,dR))s.text(88,666,aT..(w.rail(c)and d(-858)or''),16)aM(t,316,596,146,90,d(-859),function()s.go('trip',z)end,true)end
else
local o=J.raw(dR)O.pic(t,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
t:rect(76,592,1,98,{fill=true})s.bold(88,590,a.T(rK[o]),22)s.text(88,620,d(-860),17)s.text(88,644,d(-861),16)end
end
return{{'img',0,ib}}
end
local dR,hJ,qG
local function y5()dR,hJ,qG=nil,1,nil end
a.on('begin',y5)a.on('load',y5)local function zF(c)if qG~=c.id or not c.cells[hJ]then dR,hJ,qG=nil,1,c.id end
end
function s.openWard(v,bn)
local c=E.town()if not c.cells[v]then return end
dR,hJ,qG=bn,v,c.id
s.home('place')end
local A9={townhall=1,station=1,hospital=1,market=1,church=1}local AE={[0]={'0DU','0DU'},{'0DV','0DV'},{'0DW','0DW'},{'0DW','0DW'},{'0DX','0DX'},{'0DX','0DX'},
{'0DY','0DY'},{'0DY','0DY'},{'0DZ','0DZ'},{'0DZ','0DZ'},{'0Da','0Da'}}local function st(g)local o=w.condOf(g);return a.F(d(-869),o,a.T(AE[o]))end
local Bl=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local function Fv(c,j,f)local b=a.hash(c.id,j,77,a.st.seed or 0)local bG=a.st.y0
local kB=bG-15-b%50
local C4=kB+4+b//7%math.max(1,bG-kB-5)
local aw={n=1+b//13%12,s=1+b//31%16}local k,x=_.pairs(aw)local eD={kB,a.T(k),a.T(x),a.lower(a.T(f.name)),C4}local function ez(I,lW)local R=Bl:get(I);return a.F(a.T(R[1+b//lW%#R]),table.unpack(eD))end
local ej=(f.cat=='home'or f.cat=='prod'or f.cat=='trade')and f.cat or'other'
local n=ez(ej,3)..' '..ez((ej=='prod'or ej=='trade')and b%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(c)if i and b%2==0 then n=ez(ej,3)..' '..a.F(d(-901),i)end
return n..' '..ez('left',11)end
local function yD(c,j)local b=a.st.hero
local f,g=w.at(c,j)if not f and g~=0 then return d(-902),d(-903)end
if not f then return d(-904),a.F(d(-905),a.money(w.land(c)))end
local cb,a2=w.stageOf(g),w.condOf(g)if a2==0 then return d(-906)..a.lower(a.T(f.name)),d(-907)end
local n
if cb==1 and a.Hall and a.Hall.selfSite(c,j)then n=d(-908)elseif cb==1 then n=a.F(d(-909),w.numOf(g))elseif cb==2 then n=d(-910)..st(g)
elseif f.cap>0 then n=a.F(d(-911),w.numOf(g),f.cap)..st(g)else n=a.F(d(-912),w.staff(c,j),f.jobs)..st(g)end
local aQ=w.ownerOf(g)if aQ==2 then n=n..d(-913)elseif aQ==1 then n=n..d(-914)end
if b.home and b.home.town==c.id and b.home.plot==j then n=n..d(-915)end
if b.job and b.job.town==c.id and b.job.plot==j then n=n..d(-916)end
return a.T(f.name),n
end
as.place=function()local q,b,c=a.st,a.st.hero,E.town()
local qr=#c.cells
zF(c)if dR and w.wardOf(dR)~=hJ then dR=nil end
local function ib(t)local k,h=qr+1,8
for v=1,k do
local dV=(464-(k-1)*6)//k
if qr==4 then dV=v==1 and 68 or v==k and 78 or 98 end
local aT=v<=qr and a.Civic.ward(c,v)or d(-917)
s.btn(h,88,dV,33,aT,v<=qr and function()hJ=v;dR=nil end or s.link('city'),false,v==hJ)h=h+dV+6
end
local o=di.draw(t,c,hJ)s.hit(0,126,480,404,function(h,m)local p=di.touch(h,m)dR=p and(hJ-1)*36+p or nil
end)local bH={}for p=1,36 do
local j=(hJ-1)*36+p
local f=w.at(c,j)if f and w.isOpen(c,j)then
local b2=b.home and b.home.town==c.id and b.home.plot==j and d(-918)or b.job and b.job.town==c.id and b.job.plot==j and d(-919)if b2 then di.label(t,p,b2,true)elseif A9[f.id]and not bH[f.id]and j~=dR then bH[f.id]=true;di.label(t,p,a.T(f.name))end
end
end
if dR then di.pick(t,dR-(hJ-1)*36)end
s.paper(0,528,480,177)if a.said then
hR(t,534,166)local cI=s.wrap(a.said,17,440)for f=1,math.min(#cI,7)do s.text(20,542+(f-1)*21,cI[f],17)end
s.hit(8,534,464,166,function()end)return
end
if dR then
local ah,ay=yD(c,dR)s.bold(16,536,ah,22)local cI=s.wrap(ay,17,448)for f=1,math.min(#cI,3)do s.text(16,566+(f-1)*21,cI[f],17)end
local f,g=w.at(c,dR)local ad=dR
local cr=f and w.isOpen(c,dR)aM(t,12,644,224,52,cr and d(-920)or d(-921),function()s.go('spot',ad)end,true)
if cr and f.jobs>0 then aM(t,244,644,224,52,d(-922),s.link('work'))elseif cr and f.cap>0 then aM(t,244,644,224,52,d(-923),s.link('home'))elseif not f or w.condOf(g)==0 then aM(t,244,644,224,52,d(-924),function()s.go('spot',ad)end)end
else
s.bold(16,536,w.name(c)..', '..w.class(c),22)s.text(16,566,J.natName(J.natOf(c))..(c.cap and d(-925)or'')..a.F(d(-926),w.pop(c)),17)s.text(16,590,d(-927),16)
aM(t,12,644,224,52,d(-805),s.link('home'),true)aM(t,244,644,224,52,d(-919),s.link('work'))end
end
return{{'img',0,ib}}end
s.heavy.map=function()local bY=a.Raster.able()and O.next()if bY then return bY,d(-928)end
end
s.heavy.place=function()local c=E.town()zF(c)if di.stale(c,hJ)then return function()di.ready(c,hJ)end,d(-929)end
end
local function sC(e,c,j)local b=a.st.hero
local f,g=w.at(c,j)local gU=function()end
if not f or w.condOf(g)==0 or w.stageOf(g)==2 and w.ownerOf(g)~=2 then
do
local h2=af.list[af.by.hut]e[#e+1]={'b',d(-930),function()s.go('project',{t=c.id,at=j,home=true,who='hero'})end,d(-830)..a.money(w.cost(c,h2)*45//100+(w.ownerOf(g)==2 and 0 or w.land(c))+(f and a.Hall.razeCost(c,f)or 0)),b.town~=c.id and d(-931)or nil}
if f then e[#e+1]={'s',a.F(d(-932),a.money(a.Hall.razeCost(c,f)))}end
end
if not f and w.ownerOf(g)==2 then
local K=w.land(c)*4//5
e[#e+1]={'b',d(-933),function()s.go('biz_open',{at=j})end}
e[#e+1]={'b',d(-934),function()s.ask(d(-935),a.money(K),d(-823),function()if c.gov<K then return d(-936)end
a.pay({c.id,'gov'},'hero',K,'sale');c.plots[j]=0;w.touch(c);s.back()return a.F(d(-937),a.money(K))end)end,a.money(K),b.town~=c.id and d(-931)or nil}
end
return
end
local aQ=w.ownerOf(g)local cB=b.home and b.home.town==c.id and b.home.plot==j
if aQ==2 then
e[#e+1]={'r',d(-938),cB and d(-939)or a.money(w.yield(c,j))..d(-818)}
if not cB then e[#e+1]=eF('sell',nil,j,nil,a.money(w.price(c,j)*4//5))end
if f.cap>0 and not cB and w.isOpen(c,j)then e[#e+1]=eF('move_in',nil,j)end
elseif aQ==0 and w.stageOf(g)~=1 then
e[#e+1]={'r',d(-940),a.money(w.price(c,j))}
local aL=a.Life and a.Life.why(c,j)if aL and#aL>0 then e[#e+1]={'s',a.F(d(-941),table.concat(aL,', '))}end
if f.cap>0 and w.isOpen(c,j)then
e[#e+1]=eF('rent',nil,j,d(-942),a.money(w.rentAt(c,j))..d(-818))
end
if f.cap>0 and f.cap<=8 and w.numOf(g)==0 and w.isOpen(c,j)then e[#e+1]=eF('buy_home',nil,j,d(-943),a.money(w.price(c,j)))ym(e,'h',w.price(c,j),'buy_home',j,c.id*1000+j)else e[#e+1]=eF('buy',nil,j,nil,a.money(w.price(c,j)));ym(e,'b',w.price(c,j),'buy',j,c.id*1000+j)end
end
end
as.spot=function(j)local q,b,c=a.st,a.st.hero,E.town()local ah,ay=yD(c,j)local e={{'h',ah},{'t',a.Civic.ward(c,w.wardOf(j))..'. '..ay}}local f,g=w.at(c,j)if f and w.condOf(g)==0 then e[#e+1]={'note',Fv(c,j,f)}end
local k=#e
if f and w.isOpen(c,j)then
for C,i in ipairs(T.list)do
if i.tag and T.place(i,j)==j and T.shown(i)then
if i.id=='put'or i.id=='take'then
e[#e+1]=s.moneyRow(i,j)elseif i.id=='letter'then e[#e+1]={'b',a.T(i.name),s.link('people')}elseif i.id=='build_home'then e[#e+1]={'b',a.T(i.name),s.link('home')}
else e[#e+1]=eF(i,j)end
end
end
if b.job and b.job.town==c.id and b.job.plot==j then e[#e+1]=eF('shift')end
for C,y in ipairs(E.vacancies(c))do
if y.plot==j then e[#e+1]=eF('apply',nil,y,d(-944)..a.Work.title(c,j,y.tier),a.money(a.Work.weekPay(b,{town=c.id,plot=j,tier=y.tier}))..d(-818))end
end
end
sC(e,c,j)for C,a8 in ipairs(s.spotMore)do a8(e,c,j)end
if#e==k then e[#e+1]={'s',d(-945)}end
e[#e+1]={'b',d(-946),function()s.openWard(w.wardOf(j),j)end}
return e
end
local u3={{'home',{'0ER','0ER'}},{'prod',{'0Ep','0Ep'}},{'trade',{'043','043'}},{'fun',{'0Eq','0Eq'}},{'care',{'0Er','0Er'}},{'civic',{'0Es','0Es'}},{'idle',{'0Et','0Et'}},{'land',{'0Eu','0Eu'}}}
local function wp(c,j)local f,g=w.at(c,j)if not f then return'land'end
if w.stageOf(g)==2 then return'idle'end
return f.cat
end
as.city=function()local q,c=a.st,E.town()local o=w.scan(c)local r,u,B=w.labour(c)local e={{'h',w.name(c)..', '..w.class(c)},
{'r',d(-953),a.F(d(-954),o.res,o.cap-o.res)},{'r',d(-919),a.F(d(-955),B,r)},{'r',d(-956),tostring(r-u)},
{'r',d(-957),J.natName(J.natOf(c))..(c.cap and d(-925)or'')},{'r',d(-958),a.money(c.gov)},{'gap',6},{'t',d(-959)}}
table.insert(e,7,{'b',d(-960),function()s.go('local_history',c.id)end})local k={}for j=1,#c.plots do local ej=wp(c,j);k[ej]=(k[ej]or 0)+1 end
for C,ej in ipairs(u3)do
if k[ej[1]]then e[#e+1]={'b',a.T(ej[2]),function()s.go('list',ej[1])end,tostring(k[ej[1]])}end
end
if w.rail(c)then e[#e+1]={'s',d(-961)}end
return e
end
as.list=function(ej)local c=E.town()local bP
for C,o in ipairs(u3)do if o[1]==ej then bP=a.T(o[2])end end
local e={{'h',bP}}
local fK
for j=1,#c.plots do
if wp(c,j)==ej then
local f,g=w.at(c,j)local v=w.wardOf(j)if v~=fK then fK=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(c,v)}end
local eW
if not f then eW=a.money(w.land(c))else
eW=w.condOf(g)..'/10'if w.stageOf(g)==0 then eW=eW..' · '..(f.cap>0 and w.numOf(g)..'/'..f.cap or w.staff(c,j)..'/'..f.jobs)end
local aQ=w.ownerOf(g)eW=eW..' · '..(aQ==2 and d(-962)or aQ==1 and d(-963)or a.money(w.price(c,j)))end
e[#e+1]={'b',f and(w.condOf(g)==0 and d(-906)..a.lower(a.T(f.name))or a.T(f.name))or d(-904),function()s.go('spot',j)end,eW}
end
end
return e
end
local ly=1
a.on('begin',function()ly=1 end)a.on('load',function()ly=1 end)as.hero=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(b)..', '..E.age(),24)local oM=not b.home and d(-964)or b.home.town~=b.town and d(-965)
or b.home.own and d(-966)or b.home.kin and d(-967)or b.home.flat and d(-968)or d(-969)if b.job then oM=oM..' · '..a.money(a.Work.weekPay(b,b.job))..d(-970)
elseif b.mayor and q.civ and q.civ.of then oM=oM..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-970)end
s.text(h,m+38,s.wrap(oM,18,380)[1]or'',18)if b.look and a.Face then
a.Face.draw(t,404,m-2,0.62,b.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local cZ={d(-971),d(-972),d(-973),d(-974)}for f=1,4 do
local ba=8+(f-1)*117
s.btn(ba,m,113,40,cZ[f],function()ly=f;s.page=1 end,false,ly==f)
end
end}}if ly==2 then
e[#e+1]={'r',d(-975),a.cap(a.T(af.edu[b.edu+1]))}e[#e+1]={'bar',d(-976),b.skill}e[#e+1]={'gap',8}for j=1,6 do
e[#e+1]={'bar',a.T(E.STATS[j][1]),(b.stats and b.stats[j]or 4)*10,b.stats and b.stats[j]or 4}
e[#e+1]={'s',a.T(E.STATS[j][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-977),s.link('rpg')}e[#e+1]={'b',d(-978),s.link('face')}return e
elseif ly==3 and as.family then
local x=as.family()for f=2,#x do e[#e+1]=x[f]end
return e
elseif ly==4 then
local x=as.fate()e[#e+1]={'b',d(-979),s.link('deeds')}for f=3,#x do e[#e+1]=x[f]end
if#x<3 then e[#e+1]={'t',d(-980)}end
return e
end
a.Dashboard.rows(e,b,c)return e
end
local AF={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local rB={{'0FL','0FL'},{'0FM','0FM'},{'0FN','0FN'},{'0FO','0FO'},{'0FP','0FP'}}
as.deals=function(cw)local e={{'h',d(-770)}}local mJ={{'g',{d(-919),s.link('work')}},{'g',{d(-805),s.link('home')},{d(-986),s.link('people')}},{'g'},{'g',{d(-950),s.link('city')}},{'g'}}
for C,o in ipairs(T.CATS)do local t=mJ[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for C,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=mJ[AF[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cr=type(cw)=='number'and mJ[cw]
if cr then e[1]={'h',a.T(rB[cw])};e[#e+1]=cr
else
e[#e+1]={'s',a.T(rB[1])};e[#e+1]=mJ[1]local aJ={'g'}for k=2,#mJ do if#mJ[k]>1 then aJ[#aJ+1]={a.T(rB[k]),function()s.go('deals',k)end}end end
e[#e+1]={'s',d(-987)};e[#e+1]=aJ
end
local b=a.st.hero
local bx=E.rumour(E.town())if not cw and not E.post(b)and bx then e[#e+1]={'s',a.F(d(-988),w.name(bx))}end
return e
end
as.dead=function()
local b=a.st.hero
local v=b.dead
return{{'h',d(-989)},{'t',a.F(d(-990),v.age,a.T(E.CAUSE[v.cause]or E.CAUSE.ill),w.name(a.st.towns[v.town]))},
{'r',d(-975),a.T(af.edu[b.edu+1])},{'r',d(-991),tostring(b.shifts)},{'r',d(-992),a.money(b.cash+b.bank)},{'gap',10},{'b',d(-796),function()s.home('start')end}}
end
as.flat=function(i)local q,b=a.st,a.st.hero
local c=i and q.towns[i.t]local f=c and w.at(c,i.i)if not f or not w.roomAt(c,i.i)then return{{'h',d(-993)},{'t',d(-994)}}end
local K=T.flatPrice(c,i.i,i.n)local function nP()if b.cash<K then a.note(d(-995));return false end
T.sellFlat(b)a.pay('hero',{c.id,'biz'},K,'build')b.home={town=c.id,plot=i.i,flat=i.n}a.note(d(-996))
s.back()return true
end
local e={{'h',a.F(d(-997),i.n)},{'t',a.T(f.name)..', '..w.name(c)..a.F(d(-998),w.condOf(c.plots[i.i]))},{'r',d(-940),a.money(K)},
{'r',d(-999),a.money(T.flatFee(c,i.i,i.n))..d(-818)},{'s',d(-1000)}}
local aJ={'g'}for k=2,4 do aJ[#aJ+1]={a.F(d(-1001),k),function()i.n=k end,i.n==k}end
e[#e+1]=aJ
local df=b.town~=c.id and d(-931)or b.home and b.home.own and d(-1002)or nil
e[#e+1]={'b',a.F(d(-1003),a.money(K)),nP,nil,df or b.cash<K and d(-995)or nil}if a.Money and not df then e[#e+1]=a.Money.creditRow('h',K,nP)end
return e
end
end
do
local a=Sim
local d,s,E,dr,_=a.L,a.U,a.Hero,a.Face,a.People
local as=s.screens
local V=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for C,k in ipairs{'creator','letter','face','world','code','origin'}do s.bare[k]=true;s.plain[k]=true end
local t
local function dW(n)s.bold(16,12,n,24);t:line(0,50,480,50);t:line(0,51,480,51)end
local function ce(h,m,r,b,aT,a8,g3)s.btn(h,m,r-2,b-3,aT,a8,g3)end
local function hR(h,m,r,b,a8)s.round(h,m,r,b);if a8 then s.hit(h,m,r,b,a8)end end
local function bc(a8)return{{'img',10,function(nQ)t=nQ;a8()end}}end
local function ir(h,m,r,b,bi,a8)s.round(h,m,r-2,b-3);s.foot(h,m,r-2,b-3);s.chevron(h+r//2,m+b//2-1,bi);s.hit(h,m,r,b,a8)end
local function iQ(...)s.scale(...)end
local function y8(g)g.n,g.s,g.name=dr.dice(12),dr.dice(16),nil end
function U.reroll()
local g={sex=dr.dice(2),stats={2,2,2,2,2,2}}g.age=16+math.min(dr.dice(40),dr.dice(40))y8(g)for C=1,E.POINTS-12 do
local f=dr.dice(6)while g.stats[f]>=E.TOP do f=f%6+1 end
g.stats[f]=g.stats[f]+1
end
g.look=dr.random(g.sex)U.p=g
return g
end
local function c7(g)local n=g.stats;return E.POINTS-(n[1]+n[2]+n[3]+n[4]+n[5]+n[6])end
local function dq(k)if not a.ru then return k..(k==1 and' year'or' years')end
local v,sy=k%10,k%100
return k..((v==1 and sy~=11)and' год'or(v>=2 and v<=4 and(sy<12 or sy>14))and' года'or' лет')
end
a.years=dq
as.creator=function()local g=U.p or U.reroll()return bc(function()local bi=c7(g)dW(d(-769))hR(8,66,464,114)dr.draw(t,18,70,0.95,g.look,g.age)s.bold(130,74,E.name(g),22)s.text(130,104,(g.sex==1 and d(-1004)or d(-1005))..' · '..dq(g.age),18)
ce(130,132,165,44,d(-1006),function()U.edit=E.name(g);U.lat=not a.ru;U.cap=false;s.go('letter')end)ce(300,132,164,44,d(-978),s.link('face'))s.hit(12,68,112,108,s.link('face'))ce(8,186,148,48,d(-1007),U.reroll)
ce(160,186,148,48,d(-1008),function()g.sex=3-g.sex;g.look=dr.random(g.sex);if not g.name then y8(g)end end)ce(312,186,78,48,d(-1009),function()g.age=V(g.age-1,17,65)end)ce(394,186,78,48,d(-1010),function()g.age=V(g.age+1,17,65)end)
for j=1,6 do
local m=246+(j-1)*66
s.bold(14,m+6,a.T(E.STATS[j][1]),20)s.bold(186,m+5,tostring(g.stats[j]),22)local aL=a.T(E.STATS[j][2])if s.width(aL,16)<=204 then s.text(14,m+32,aL,16)else for f,aJ in ipairs(s.wrap(aL,14,204))do if f<=2 then s.text(14,m+30+(f-1)*16,aJ,14)end end end
ce(224,m,60,56,'-',function()g.stats[j]=math.max(1,g.stats[j]-1)end)for f=1,E.TOP do local h=278+f*15;if f<=g.stats[j]then s.fill(h,m+18,9,20)else t:rect(h,m+18,9,20)end end
ce(410,m,60,56,'+',function()if bi<=0 then a.note(d(-1011))
elseif g.stats[j]<E.TOP then g.stats[j]=g.stats[j]+1
else a.note(d(-1012))end
end)end
if a.said then
s.paper(8,644,464,64);t:rect(8,644,464,64);s.fill(8,644,5,64)
for f,ay in ipairs(s.wrap(a.said,18,440))do if f<=2 then s.text(22,650+(f-1)*26,ay,18)end end
else
s.mid(0,480,650,d(-1013)..bi,21,true)s.mid(0,480,680,d(-1014),16)
end
ce(8,722,148,66,d(-772),function()s.back()end)ce(164,722,308,66,d(-1015),function()if bi>0 and not g.warned then g.warned=true;a.note(d(-1016));return end
s.go('world')end,true)end)end
as.letter=function()return bc(function()dW(d(-1017))hR(10,74,460,66)s.mid(10,460,94,U.edit..'_',24,true)local ed=U.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local cp=U.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local vY=U.cap and cp or ed
local bY=U.lat and 1 or 2
local function aa(eZ)local C,dY=U.edit:gsub('[^\128-\191]','')if dY<24 then U.edit=U.edit..eZ;U.cap=(eZ==' 'or eZ=='-')end
end
for B=1,#vY//bY do
local eZ=vY:sub(1+(B-1)*bY,B*bY)ce(6+((B-1)%7)*67,156+(B-1)//7*68,66,66,eZ,function()aa(eZ)end)end
ce(8,510,102,60,U.lat and'АБВ'or'ABC',function()U.lat=not U.lat end)ce(114,510,96,60,U.cap and'abc'or'ABC',function()U.cap=not U.cap end)
ce(214,510,168,60,d(-1018),function()aa(' ')end)ce(386,510,86,60,'-',function()aa('-')end)ce(8,576,224,60,d(-1019),function()U.edit='';U.cap=true end)ce(238,576,234,60,d(-1020),function()U.edit=U.edit:gsub('[^\128-\191][\128-\191]*$','');if U.edit==''then U.cap=true end end)
ce(8,646,168,68,d(-1021),function()s.back()end)ce(182,646,290,68,d(-1022),function()local n=U.edit:match('^%s*(.-)%s*$')local g=U.who or U.p
if n~=''and g then g.name=n end
U.who=nil
s.back()end,true)end)end
as.face=function()local cB=a.st and a.st.hero and not U.p
local g=cB and a.st.hero or U.p
if not g then return{{'t',''}}end
return bc(function()local x=dr.parse(g.look)local bg=U.old and 70 or g.age or E.age()dW(d(-1023))t:rect(144,62,192,206);dr.draw(t,160,84,1.6,g.look,bg)ce(8,84,128,60,d(-1007),function()g.look=dr.random(g.sex or 1)end)
ce(344,84,128,60,U.old and d(-971)or d(-1024),function()U.old=not U.old end)for f,v in ipairs(dr.PARTS)do
local h,m=8+(f-1)%2*236,278+(f-1)//2*72
local function a7(k)x[f]=(x[f]-1+k)%v[2]+1;g.look=table.concat(x,'.')end
s.mid(h,228,m,a.T(v[1]),16)
ir(h,m+20,72,46,true,function()a7(-1)end)s.mid(h+72,84,m+33,x[f]..' / '..v[2],18,true)ir(h+156,m+20,72,46,false,function()a7(1)end)end
ce(8,724,464,64,d(-1022),function()U.old=nil;if cB then a.save()end;s.back()end,true)end)end
local AN={
{1925,{'0G1','0G1'}},{1945,{'0G2','0G2'}},{1970,{'0G3','0G3'}},
{9999,{'0G4','0G4'}},}local kq,mf=1900,1960
local rw={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local function FW(h,m,r,b)t:rect(h,m,r,b);t:rect(h+3,m+3,r-6,b-6)
local H,f0=a.W.sizeOf(U.size),U.nations
local f=({0.55,0.75,0.95})[U.size]local bb,bp=h+r//2,m+b//2-6
local gJ,nd=(r//2-14)*f,(b//2-18)*f
local function fM(i,Fb)local k=math.floor(i)%20
local l=(rw[k+1]+(rw[(k+1)%20+1]-rw[k+1])*(i-math.floor(i)))/100*Fb
local c=i*math.pi/10
return math.floor(bb+gJ*l*math.cos(c)+0.5),math.floor(bp+nd*l*math.sin(c)+0.5)end
for u=1,3 do
local ao={}for i=0,20 do local aC,y=fM(i,1+(u-1)*4/gJ);ao[#ao+1],ao[#ao+2]=aC,y end
if u==1 then t:polyline(ao)else for i=u,19,2 do t:line(ao[i*2-1],ao[i*2],ao[i*2+1],ao[i*2+2])end end
end
if f0>1 then
for B=1,f0 do
local i=(B-0.5)*20/f0
for p=1,9,2 do
local aK,aZ=fM(i,0.1+p*0.09);local Gz,GE=fM(i,0.1+(p+1)*0.09)t:line(aK,aZ,Gz,GE)end
end
end
for c=1,H[3]do
local o=(c-1)%f0
local x=((c-1)//f0*0.618+0.21)%1
local aC,y=fM((o-0.5+0.15+x*0.7)*20/f0,0.3+0.55*((c*0.414+0.1)%1))
if c<=f0 then s.fill(aC-3,y-3,7,7);s.paper(aC-1,y-1,3,3)else s.fill(aC-1,y-1,3,3)end
end
local bS=H[1]*a.W.KM
local ms=math.floor(50*gJ*2/bS+0.5)s.fill(h+10,m+b-14,ms,3);t:line(h+10,m+b-18,h+10,m+b-11);t:line(h+10+ms,m+b-18,h+10+ms,m+b-11)s.text(h+16+ms,m+b-24,d(-1029),14)
end
as.world=function()return bc(function()U.year=V(U.year,kq,mf)dW(d(-1030))FW(8,68,184,124)local g_;for C,u in ipairs(AN)do if U.year<u[1]then g_=a.T(u[2]);break end end
for f,ay in ipairs(s.wrap(g_,18,264))do if f<=3 then s.text(204,74+(f-1)*24,ay,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,a.F(d(-1031),H[3],H[1]*a.W.KM,H[2]*a.W.KM),16)s.text(204,172,({d(-1032),d(-1033),d(-1034)})[U.size],16)
s.text(14,206,d(-1035),19);s.bold(168,205,tostring(U.year),20)iQ(92,236,296,U.year-kq+1,mf-kq+1,tostring(kq),tostring(mf),function(f)U.year=kq+f-1 end)ce(8,226,60,50,'-1',function()U.year=math.max(kq,U.year-1)end)ce(412,226,60,50,'+1',function()U.year=math.min(mf,U.year+1)end)
s.text(14,300,d(-1036),19);s.bold(168,299,tostring(U.nations),20)iQ(26,330,428,U.nations,6,'1','6',function(f)U.nations=f end)s.text(14,388,d(-1037),16)
hR(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1038),19);s.bold(168,428,U.code==''and d(-1039)or U.code,20)s.text(22,454,d(-1040),16)
s.chevron(452,451)local rW={d(-1041),d(-1042),d(-1043)}s.text(14,500,d(-1044),19);s.bold(168,499,rW[U.size],20)iQ(26,530,428,U.size,3,rW[1],rW[3],function(f)U.size=f end)ce(8,722,148,66,d(-772),function()s.back()end)
local tw={d(-1045),d(-1046),d(-1047)}local lE=U.level or 2
s.bold(14,590,d(-1048),19)for j=1,3 do
s.btn(8+(j-1)*156,618,150,48,tw[j],function()U.level=j end,false,lE==j)end
s.text(14,679,lE==1 and d(-1049)or lE==3 and d(-1050)or d(-1051),16)
ce(164,722,308,66,d(-1052),s.link('origin'),true)end)end
as.code=function()return bc(function()dW(d(-1038))for f,ay in ipairs(s.wrap(d(-1053),20,444))do s.text(17,68+(f-1)*26,ay,20)end
hR(8,190,464,78)s.mid(8,464,212,U.code==''and d(-1039)or U.code..(#U.code<6 and'_'or''),30,true)for f=1,12 do
local h,m=8+(f-1)%3*157,292+(f-1)//3*88
if f==12 then ir(h,m,150,80,true,function()U.code=U.code:sub(1,-2)end)else
local n=f==10 and d(-1054)or f==11 and'0'or tostring(f)
ce(h,m,150,80,n,function()if f==10 then U.code=''elseif#U.code<6 then U.code=U.code..n end end)end
end
ce(8,722,464,66,d(-1022),function()s.back()end,true)end)end
end
do
local a=Sim
local d,s=a.L,a.U
local as=s.screens
local am={defs={}}a.Scene=am
function am.def(z,v)if am.defs[z]then error('duplicate id '..z)end am.defs[z]=v end
local function l2(y,i)if type(y)=='function'then return y(i)end return a.T(y)end
function am.push(z,i)local q=a.st
if not am.defs[z]or not q or not q.hero or q.hero.dead then return false end
if z=='incident'and a.Plan.running and i and i.id and(i.id<=60 or i.id>=221 and i.id<=240)and not a.Incidents.deck:get(i.id)[5]then
local l=a.Plan.running
l.minor=(l.minor or 0)+1
return true
end
q.scenes=q.scenes or{}if#q.scenes>=6 then return false end
q.scenes[#q.scenes+1]={id=z,a=i or{}}return true
end
function am.waiting()local p=a.st and a.st.scenes;return p and#p or 0 end
function am.tick()local q=a.st
local p=q and q.scenes
if not p or not p[1]or not q.hero or q.hero.dead then return end
while p[1]and not am.defs[p[1].id]do table.remove(p,1)end
local av=s.stack[#s.stack]if p[1]and av and not s.bare[av[1]]and av[1]~='scene'and av[1]~='story'then s.go('scene')end
end
local function bM()table.remove(a.st.scenes,1)a.save()s.back()end
as.scene=function()local p=a.st.scenes
local u=p and p[1]local v=u and am.defs[u.id]if not v then return{{'h',d(-1055)},{'b',d(-1056),function()s.back()end}}end
local i=u.a
local e={{'h',l2(v.t,i)}}local aw=v.who and v.who(i)if aw and a.Face then e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,aw);s.bold(h+96,m+30,a.People.name(aw),20)end}end
if u.out then
if u.ol==(a.ru and 1 or 0)then e[#e+1]={'t',u.out}end
e[#e+1]={'gap',10}e[#e+1]={'b',d(-1056),bM}return e
end
e[#e+1]={'t',l2(v.x,i)}e[#e+1]={'gap',10}for C,D in ipairs(v.o or{{{'0GW','0GW'}}})do
local aj=D.can and D.can(i)local aT=l2(D[1],i)e[#e+1]={'b',aT,function()if u.out or p[1]~=u or(D.can and D.can(i))then return end
local F=D[2]and D[2](i)if a.st.hero.dead then a.forget();s.home('dead');return end
if F==false then return end
if a.Self then a.Self.deed(D.mark)end
if type(F)=='string'and F~=''then u.out,u.ol=F,a.ru and 1 or 0 else bM()end
end,nil,aj}end
return e
end
end
do
local a=Sim
local d,s,E,w,J,af=a.L,a.U,a.Hero,a.Town,a.W,a.K
local as=s.screens
local N,L,V=math.max,math.min,a.clamp
local cv={}a.Story=cv
local Q=40
cv.RATE=Q
local function G(y)return y and d(y[1],y[2])or''end
local function W()return a.st.hero end
local function d7(an,a4)local a3,aL=a.Self.apply(an,{town=a.st.towns[a4 or W().town],unit=Q,from='world',to='world',pay='story'})if not a3 then a.note(aL);return false end
return true
end
local function mP(a4,z,al,bw)return d7({civicWork=z,price=al and al*Q,fame=bw,mark='generous'},a4)
end
local vr={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local g=setmetatable({},{__index=function(C,f)local b=W()if f=='cash'then return b.cash//Q
elseif f=='debt'then return(b.debt or 0)//Q
elseif f=='stress'then return 100-b.mood
elseif f=='weeksExp'then return b.shifts//6
elseif f=='home'or f=='startCid'then return b.born or b.town
elseif f=='edu'then return b.edu+1
elseif f=='rations'then return b.stock//2
elseif vr[f]then return b[f]end
end,__newindex=function(C,f,y)local b=W()if f=='cash'then
d7({cash=y-b.cash//Q})elseif f=='debt'then b.debt=y>0 and y*Q or nil
elseif f=='stress'then d7({mood=100-y-b.mood})elseif f=='energy'or f=='mood'then d7({[f]=y-b[f]})elseif f=='health'then d7({health=y-b.health})elseif f=='home'then b.born=y
elseif f=='edu'then b.edu=V(N(b.edu,y-1),0,3)elseif f=='rations'then d7({stock=y*2-b.stock})elseif f=='hasRec'then d7({rec=y})elseif f=='tent'and y then d7({itemId=7})elseif f=='bagType'and y>0 then a.Things.pack(y)elseif f=='meds'then for C=1,y do d7({itemId=2})end
elseif f=='housing'then if y=='none'then cv.homeless(b)end
elseif f=='noKin'then b.noKin=y;if y then cv.alone(b)end
elseif vr[f]then b[f]=y
else error('unknown story effect: '..f)end
end})function cv.alone(b)for j=#b.pp,1,-1 do if b.pp[j].kin then table.remove(b.pp,j)end end
if b.home and b.home.kin then b.home=nil end
end
function cv.homeless(b)if b.home and not b.home.own then b.home=nil end end
local function ad(a4)return W().town==a4 end
local function aA(C,k)local b=W()if b.cash<k*Q then a.note(a.F(d(-256),a.money(k*Q)));return false end
d7({cash=-k})return true
end
local function s6(a4,a2)local b,c=W(),a.st.towns[a4]local ar
for j=1,#c.plots do
local f,p=w.at(c,j)if f and f.cap>0 and f.cap<=8 and w.isOpen(c,j)and w.ownerOf(p)==0 then ar=j;break end
end
if not ar then ar=w.build(c,af.by.house,true,2)end
if not ar then return end
local p=c.plots[ar]a.st.outside=a.st.outside+w.numOf(p)c.plots[ar]=w.setCond((p&~(255<<8))|2<<16,a2)w.touch(c)b.home={town=a4,plot=ar,own=true}end
local function lK(a4)local b=W()local ab=b.home
if ab and ab.own and ab.town==a4 then return{cond=w.condOf(a.st.towns[a4].plots[ab.plot])}end
end
local function ng(n)if n.id=='rebuild'then return n.localSh or 0 end
return math.max(0,W().shifts-(n.wk or 0))end
local function fD(C,n,dK)return ng(n)>=dK*6 end
function cv.shift(aN)local n=a.st.story
if n and n.id=='rebuild'and n.ch==1 and not n.pend and n.home==aN then n.localSh=(n.localSh or 0)+1 end
end
function cv.court()local n=a.st.story
if n and n.id=='exile'and n.ch==1 and not n.pend then
n.wk=W().shifts
a.news({'0GX','0GX'},0)end
end
a.on('night',function()
local n=a.st.story
if n and n.ch==2 and not n.pend and(n.id=='rebuild'or n.id=='exile')and ad(n.home or n.cid)and not a.st.way then
n.localDays=(n.localDays or 0)+1
end
end)local function cF(C,k)d7({mood=k})end
local function bw(a4,k)d7({fame=k},a4)end
local function pT()return((W().debt or 0)+Q-1)//Q end
local function CF(a4)local c,ab=a.st.towns[a4],W().home
local te=0
for j,g in ipairs(c.plots)do
if w.isOpen(c,j)and w.ownerOf(g)~=2 and not(ab and ab.plot==j)then
local f=w.at(c,j)if f.cap>0 then te=te+1 end
if f.id=='clinic'or f.id=='hospital'or f.cap>0 and te%2==0 then
w.close(c,j,'disaster')c.plots[j]=w.setCond(c.plots[j],0)end
end
end
c.projects={untilDay=a.st.day+5*336}w.touch(c)end
local function js(a4,lI,yK)local bH,aJ,f,pZ={[a4]=true},{a4},1,{}while aJ[f]do
local i=aJ[f];f=f+1
for C,l in ipairs(J.roadsOf(i))do
local e=l[1]==i and l[2]or l[1]if not bH[e]then
bH[e]=true;aJ[#aJ+1]=e
local c=a.st.towns[e]if not yK or yK(c)then pZ[#pZ+1]=e end
end
end
end
return pZ[L(lI,#pZ)]or aJ[L(lI+1,#aJ)]or a4
end
local function eu(dt,dx,k0,a4,Gy)
local b=W()local d8=dt:find('Анна')or dt:find('Вера')or dt:find('сестра')or dt:find('Марта')or dt:find('тётя')or false
local p={name={dt,dx},role=k0,f=d8 and true or false,n=1,s=1,age=30+a.hash(#dt,a4)%30,town=a4,rel=Gy,met=a.st.day,lent=0,home=0,work=0}
return a.People.add(p,true)end
local function DK(a4,p)local b,c=W(),a.st.towns[a4]b.noKin=nil;b.born=a4
p.f,p.kin=true,3
for j=1,#c.plots do
local f=w.at(c,j)if f and f.cap>0 and w.isOpen(c,j)then p.home=j;b.home={town=a4,plot=j,kin=true};break end
end
end
local function aO(cL,dt,dx)a.news({dt,dx},0)end
local function ub()local b=W()return b.home and b.home.rent and b.home.town==b.town
end
local function f2(k)d7({skill=(k+1)//2})end
local function yW()local D={};for z,c in ipairs(a.st.towns)do D[#D+1]={z,w.pop(c)}end;table.sort(D,function(i,e)return i[2]<e[2]end);return D end
local function Ai()local D=yW()for C,i in ipairs(D)do
local c=a.st.towns[i[1]]if i[2]>0 and not w.has(c,'heal1')and#E.vacancies(c)==0 then return c.id end
end
return D[1][1]end
local function ue()return 1 end
local function E3()local D=yW();return D[#D//3+a.rnd(N(1,#D//5))][1]end
local function Ei()local ar=1
for C,c in ipairs(a.st.towns)do if w.scan(c).prod>w.scan(a.st.towns[ar]).prod then ar=c.id end end
return ar
end
local jM={{id='plain',story='letter',t={'0GY','0GY'},d={'0GZ','0GZ'}},
{id='village',story='road',native=true,pick=Ai,t={'0Ga','0Ga'},d={'0Gb','0Gb'},go=function(g)g.cash,g.rations,g.edu=6,4,1
f2(14)end},{id='ruins',story='rebuild',native=true,pick=E3,t={'0Gc','0Gc'},
d={'0Gd','0Gd'},go=function(g,a4)g.cash,g.rations,g.noKin=16,3,true
s6(a4,2)CF(a4)f2(8)end},{id='lame',story='own_way',pick=ue,t={'0Ge','0Ge'},
d={'0Gf','0Gf'},go=function(g)g.cash=110;d7({body={'legs',1},itemId=15});g.stats[6]=L(10,g.stats[6]+1)end},{id='face',story='own_way',pick=ue,t={'0Gg','0Gg'},
d={'0Gh','0Gh'},go=function(g)g.cash=95;g.traits.scar=true;g.stats[2]=L(10,g.stats[2]+1)end},{id='lungs',story='own_way',pick=Ei,t={'0Gi','0Gi'},
d={'0Gj','0Gj'},go=function(g)g.cash=58;d7({body={'lungs',1}});g.meds=2;g.health=78 end},{id='deaf',story='own_way',native=true,t={'0Gk','0Gk'},d={'0Gl','0Gl'},
go=function(g,a4)g.cash=40;d7({body={'ears',2}});f2(26)eu('Мастер Аким','Master Akim',d(-1072),a4,48)end},{id='debt',story='debt',native=true,t={'0Gn','0Gn'},d={'0Go','0Go'},
go=function(g,a4)g.cash=24
g.debt=180
end},{id='prison',story='second',t={'0Gp','0Gp'},d={'0Gq','0Gq'},go=function(g,a4)g.cash,g.traits.record,g.noKin,g.housing=11,true,true,'none'
g.stats[1]=L(10,g.stats[1]+1);g.tent=true;g.rations=3
eu('Гриша Сиплый','Hoarse Gregory',d(-1077),a4,40)end},{id='heir',story='house',t={'0Gs','0Gs'},d={'0Gt','0Gt'},
go=function(g,a4)g.cash,g.noKin=20,true
s6(a4,1)end},{id='refugee',story='stranger',foreign=true,t={'0Gu','0Gu'},d={'0Gv','0Gv'},go=function(g)g.cash,g.traits.foreign,g.noKin,g.housing=9,true,true,'none'
g.tent,g.rations=true,4;g.stats[2]=L(10,g.stats[2]+1)end},{id='orphan',story='sibling',t={'0Gw','0Gw'},d={'0Gx','0Gx'},go=function(g)g.cash,g.noKin,g.housing=19,true,'none'end},
{id='soldier',story='comrade',t={'0Gy','0Gy'},d={'0Gz','0Gz'},go=function(g,a4)g.cash,g.bagType,g.rations,g.stress,g.health=22,3,5,38,80
g.stats[1],g.stats[2]=L(10,g.stats[1]+1),L(10,g.stats[2]+1);g.tent=true;g.traits.shell=true
end},{id='sailor',story='shore',t={'0G+','0G+'},d={'0G-','0G-'},
go=function(g,a4)g.cash,g.noKin,g.housing,g.bagType=46,true,'none',2
f2(16);f2(8)eu('Боцман Рябой','Pockmarked Boatswain',d(-1088),a4,42)end},{id='outcast',story='will',native=true,pick=ue,t={'0H1','0H1'},
d={'0H2','0H2'},go=function(g)g.cash,g.noKin,g.outcast,g.edu=14,true,true,N(3,g.edu or 1);g.housing='none';g.stats[5]=L(10,g.stats[5]+1);d7({itemId=4})end},{id='artist',story='canvas',t={'0H3','0H3'},
d={'0H4','0H4'},go=function(g)g.cash,g.rations=12,1;g.stats[6]=L(10,g.stats[6]+2);g.mood=60;f2(18)end},{id='exile',story='exile',foreign=true,t={'0H5','0H5'},
d={'0H6','0H6'},go=function(g)g.cash,g.traits.foreign,g.traits.record,g.noKin,g.housing=30,true,true,true,'none'g.edu=N(3,g.edu or 1);f2(20);g.rations=3
end},
{id='farmer',story='land',native=true,pick=Ai,t={'0H7','0H7'},d={'0H8','0H8'},go=function(g,a4)g.cash,g.rations,g.noKin=18,6,true
f2(24)s6(a4,5)
g.debt=140
end},}cv.ORIGINS=jM
local jP={lame={{'0H9','0H9'},{'0HA','0HA'}},
scar={{'0HB','0HB'},{'0HC','0HC'}},lungs={{'0Gi','0Gi'},{'0HD','0HD'}},
deaf={{'0Gk','0Gk'},{'0HE','0HE'}},shell={{'0HF','0HF'},{'0HG','0HG'}},
record={{'0HH','0HH'},{'0HI','0HI'}},foreign={{'0HJ','0HJ'},{'0HK','0HK'}},
}cv.TRAITS=jP
local jL={{{'0GW','0GW'}}}local vy={letter=function()return{t={'0HL','0HL'},{x={'0HM',
'0HM'},o={{{'0HN','0HN'}}},aim={'0HO','0HO'},
start=function(n,a4)n.cid=js(a4,2)end,done=function(g,n)return ad(n.cid)end},{x={'0HP','0HP'},
o={{mark='greedy',{'0HQ','0HQ'},function(g)g.cash=g.cash+30 end},{mark='generous',{'0HR','0HR'},function(g,n)eu('Савва','Savva',d(-1116),n.cid,62);g.hasRec=true;cF(g,10);n.n=1 end},
{{'0HT','0HT'},function(g,n)eu('Савва','Savva',d(-1116),n.cid,45);f2(10);f2(6);n.n=2 end}},aim={'0HU','0HU'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0HV','0HV'},
o={{{'0HW','0HW'},function(g,n)g.cash=g.cash+(n.n==1 and 70 or n.n==2 and 45 or 12);cF(g,15)end}}}}end,road=function()return{t={'0HX','0HX'},{x={'0HY',
'0HY'},o=jL,aim={'0HZ','0HZ'},
start=function(n,a4)n.home=a4;n.cid=js(a4,1,function(c)return w.pop(c)>=400 end)end,done=function(g)return g.cash>=25 end},{x={'0Ha',
'0Ha'},o={{{'0Hb','0Hb'},function(g,n)if not mP(n.home,'well',20,20)then return false end
g.energy=N(5,g.energy-20);n.n=1;cF(g,10)aO(d(-1126),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0Hd','0Hd'}}},aim={'0He','0He'},done=function(g,n)return ad(n.cid)end},
{x={'0Hf','0Hf'},
o=jL,aim={'0Hg','0Hg'},weeks=4,done=function(g,n)return ub()and fD(g,n,4)end},{x={'0Hh',
'0Hh'},o={{{'0Hi','0Hi'},function(g,n)eu('Земляк Тихон','Tikhon from home',d(-1133),n.cid,58);cF(g,12)end},
{{'0Hk','0Hk'},function(g,n)if not aA(g,15)then return false end;bw(n.home,15);cF(g,18)end}}}}end,rebuild=function()return{t={'0Hl','0Hl'},{x={'0Hm',
'0Hm'},o={{mark='kind',{'0Hn','0Hn'},function(g,n)g.energy=N(5,g.energy-25);bw(n.home,8)end}},
start=function(n,a4)n.home=a4;n.cid=a4 end,aim={'0Ho','0Ho'},weeks=3,done=function(g,n)local b=lK(n.home);return ad(n.home)and fD(g,n,3)or(b and b.cond>=4)end},
{x={'0Hp','0Hp'},
o={{{'0Hq','0Hq'},function(g,n)if not mP(n.home,'water',15,15)then return false end end},{{'0Hr','0Hr'},function(g,n)if not mP(n.home,'clinic',15,15)then return false end end},
{{'0Hs','0Hs'},function(g,n)if not mP(n.home,'patrol',5,12)then return false end;g.stress=V(g.stress+8,0,100)end}},aim={'0Ht','0Ht'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ad(n.home)end},
{x={'0Hu','0Hu'},
o={{{'0Hv','0Hv'},function(g,n)bw(n.home,35);g.hasRec=true end},{{'0Hw','0Hw'},function(g)cF(g,20)end}}}}end,own_way=function()return{t={'0Hx','0Hx'},
{x={'0Hy','0Hy'},
o={{{'0Hz','0Hz'}}},aim={'0HO','0HO'},start=function(n,a4)n.cid=js(a4,1,function(c)return w.count(c,'workshop')>0 end)end,done=function(g,n)return ad(n.cid)end},{x={'0H+',
'0H+'},o={{{'0H-','0H-'},function(g)f2(14);f2(10)end},
{{'0I0','0I0'},function(g)if not aA(g,10)then return false end
local c4,b=a.BodyParts,W()local z=c4.get(b,'legs')>=1 and 15 or c4.get(b,'ears')>=1 and 16 or c4.get(b,'lungs')>=1 and 17 or 4
d7({itemId=z})a.news({'0I1','0I1'},0,a.Things.name(z))
end},{{'0I2','0I2'},function(g,n)eu('Вера из артели','Vera of the workshop',d(-1155),n.cid,64);g.hasRec=true;cF(g,10)end}},aim={'0I4','0I4'},weeks=12,done=function(g,n)return fD(g,n,12)end},
{x={'0I5','0I5'},
o={{{'0I6','0I6'},function(g)local o=W().town;eu('Ученик Мишка','Misha the pupil',d(-1159),o,60);bw(o,12);cF(g,20)end},{{'0I8','0I8'},function(g)cF(g,10)end}}}}end,
debt=function()return{t={'0I9','0I9'},{x={'0IA','0IA'},
o=jL,aim={'0IB','0IB'},start=function(n,a4)n.cid=a4 end,done=function()return pT()<=90 end},{x={'0IC',
'0IC'},o={{mark='crook',{'0ID','0ID'},function(g,n)
g.debt=0
if a.rnd(100)<=40 then d7({case={'carry',70,14,3}},n.cid);a.note(d(-1166))else a.note(d(-1167))end
end},{{'0IG','0IG'},function(g)cF(g,5);g.hasRec=true end}},aim={'0IH','0IH'},done=function()return pT()<=0 end},{x={'0II',
'0II'},o={{{'0IJ','0IJ'},function(g,n)cF(g,30);eu('Лазарь','Lazar',d(-1172),n.cid,60)end}}}}end,
comrade=function()return{t={'0IL','0IL'},{x={'0IM','0IM'},
o={{{'0IN','0IN'}},{{'0IO','0IO'},function(g,n)n.n=1;g.stress=V(g.stress+8,0,100)end}},start=function(n,a4)n.cid=js(a4,2)end,aim={'0HO','0HO'},done=function(g,n)return ad(n.cid)end},
{x={'0IP','0IP'},
o={{mark='honest',{'0IQ','0IQ'},function(g,n)eu('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1179),n.cid,58);cF(g,12);n.n=2 end},{{'0IS','0IS'},function(g,n)eu('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1179),n.cid,48);g.stress=V(g.stress+6,0,100)end},
{{'0IT','0IT'},function(g,n)if not aA(g,15)then return false end;eu('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1179),n.cid,52);cF(g,6)end}},aim={'0IU','0IU'},weeks=8,done=function(g,n)return fD(g,n,8)end},
{x={'0IV','0IV'},
o={{{'0IW','0IW'},function(g)g.traits.shell=nil;cF(g,25)end},{{'0IX','0IX'},function(g)if not aA(g,8)then return false end;g.traits.shell=nil;cF(g,22);g.hasRec=true end}}}}end,
shore=function()return{t={'0IY','0IY'},{x={'0IZ','0IZ'},
o=jL,start=function(n,a4)n.cid=js(a4,2)end,aim={'0Ia','0Ia'},weeks=4,done=function(g,n)return ub()and fD(g,n,4)end},{x={'0Ib',
'0Ib'},o={{{'0Ic','0Ic'}},{{'0Id','0Id'},function(g)g.stress=V(g.stress+5,0,100)end}},aim={'0HO','0HO'},done=function(g,n)return ad(n.cid)end},
{x={'0Ie','0Ie'},
o={{{'0If','0If'},function(g)g.cash=g.cash+65;cF(g,10)end},{{'0Ig','0Ig'},function(g,n)eu('Боцман Рябой','Pockmarked Boatswain',d(-1195),n.cid,72);bw(n.cid,25);g.cash=g.cash+20;cF(g,20)end}}}}end,
will=function()return{t={'0Ii','0Ii'},{x={'0Ij',
'0Ij'},o=jL,start=function(n,a4)n.cid=a4 end,aim={'0Ik','0Ik'},weeks=10,done=function(g,n)return fD(g,n,10)end},
{x={'0Il','0Il'},
o={{{'0Im','0Im'},function(g,n)n.n=1;cF(g,6)end},{{'08J','08J'},function(g,n)n.n=2 end},{{'0In','0In'},function(g,n)n.n=3;g.stress=V(g.stress+10,0,100)end}},aim={'0Io','0Io'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0Ip','0Ip'},
o={{{'0Iq','0Iq'},function(g)g.cash=g.cash+150;cF(g,10)end},{{'0Ir','0Ir'},function(g,n)if not mP(n.cid,'gift',nil,35)then return false end;g.hasRec=true;cF(g,22)end}}}}end,
canvas=function()return{t={'0Is','0Is'},{x={'0It','0It'},
o={{{'0Iu','0Iu'}}},start=function(n,a4)n.cid=js(a4,2,function(c)return w.pop(c)>=400 end)end,aim={'0HO','0HO'},done=function(g,n)return ad(n.cid)end},{x={'0Iv',
'0Iv'},o={{{'0Iw','0Iw'},function(g,n)g.cash=g.cash+28;g.energy=N(5,g.energy-20);bw(n.cid,8);n.n=1 end},
{{'0Ix','0Ix'},function(g,n)f2(15);g.hasRec=true;n.n=2;cF(g,8)end},{{'0Iy','0Iy'},function(g,n)if not aA(g,30)then return false end;n.n=3;cF(g,18)end}},aim={'0Iz','0Iz'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},
{x={'0I+','0I+'},
o={{{'0I-','0I-'},function(g)g.cash=g.cash+120;bw(W().town,20);cF(g,10)end},{{'0J0','0J0'},function(g)bw(W().town,35);cF(g,28)end}}}}end,exile=function()return{t={'0J1','0J1'},
{x={'0J2','0J2'},
o={{{'0J3','0J3'}},{{'0J4','0J4'},function(g)cF(g,6)end}},start=function(n,a4)n.cid=a4 end,aim={'0J5','0J5'},weeks=12,done=function(g,n)return fD(g,n,12)and not(a.st.law and a.st.law.cs[1])end},
{x={'0J6','0J6'},
o={{mark='honest',{'0J7','0J7'},function(g,n)n.n=1;bw(n.cid,25);g.traits.record=nil;f2(8)end},{{'0J8','0J8'},function(g,n)n.n=2;g.traits.record=nil;g.cash=g.cash+25;g.mood=N(0,g.mood-25)end},
{{'0J9','0J9'},function(g,n)n.n=3;g.stress=V(g.stress+8,0,100)end}},aim={'0JA','0JA'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ad(n.cid)end},{x={'0JB',
'0JB'},o={{{'0JC','0JC'},function(g,n)g.traits.foreign,g.traits.record=nil,nil;g.home=n.cid;eu('Пристав Ганс','Officer Hans',d(-1229),n.cid,60);cF(g,22)end},
{{'0JE','0JE'},function(g)g.traits.record=nil;g.cash=g.cash+40;cF(g,10)end}}}}end,land=function()return{t={'0JF','0JF'},{x={'0JG',
'0JG'},o=jL,start=function(n,a4)n.home=a4;n.cid=js(a4,1,function(c)return w.pop(c)>=400 end)end,
aim={'0JH','0JH'},done=function()return pT()<=70 end},{x={'0JI',
'0JI'},o={{{'0JJ','0JJ'},function(g,n)g.cash=g.cash+60;n.n=1;bw(n.home,-8)end},
{{'0JK','0JK'},function(g,n)n.n=2;g.energy=N(5,g.energy-15);bw(n.home,20);g.cash=g.cash+25 end},{mark='greedy',{'0JL','0JL'},function(g,n)n.n=3;cF(g,6)end}},aim={'0IH','0IH'},done=function()return pT()<=0 end},
{x={'0JM','0JM'},
o={{{'0JN','0JN'},function(g,n)eu('Сашка с межи','Sasha from next door',d(-1159),n.home,60);f2(10);cF(g,22)end},{{'0JO','0JO'},function(g,n)if not mP(n.home,'coop',nil,30)then return false end;g.hasRec=true end}}}}end,
legacy=function()return{t={'0JP','0JP'},{x={'0JQ',
'0JQ'},o={{{'0JR','0JR'},function(g)cF(g,8)end},{{'0JS','0JS'},function(g,n)n.n=1 end}},
start=function(n,a4)n.cid=a4 end,aim={'0JT','0JT'},weeks=10,done=function(g,n)return fD(g,n,10)end},{x={'0JU',
'0JU'},o={{{'0JV','0JV'},function(g)g.cash=g.cash+22 end},{{'0JW','0JW'},function(g)cF(g,16);g.hasRec=true end}},
aim={'0JX','0JX'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},{x={'0JY',
'0JY'},o={{{'0JZ','0JZ'},function(g,n)bw(n.cid,12);cF(g,25)end},{{'0Ja','0Ja'},function(g)cF(g,14);f2(6)end},{{'0Jb','0Jb'},function(g)cF(g,18)end}}}}end,
second=function()return{t={'0Jc','0Jc'},{x={'0Jd','0Jd'},
o={{{'0Je','0Je'}}},start=function(n,a4)n.cid=a4 end,aim={'0Jf','0Jf'},weeks=4,done=function(g,n)return fD(g,n,4)end},{x={'0Jg',
'0Jg'},o={{mark='crook',{'0Jh','0Jh'},function(g,n)g.cash=g.cash+30;n.n=1
if a.rnd(100)<=40 then d7({case={'keep',60,21,3}},n.cid);a.note(d(-1260))end
end},{mark='greedy',{'0JL','0JL'},function(g)g.stress=V(g.stress+10,0,100)end},{mark='kind',{'0Jj','0Jj'},function(g,n)local o=eu('Гриша Сиплый','Hoarse Gregory',d(-1262),n.cid,70);o.role=d(-1262);g.energy=N(5,g.energy-15);n.n=2 end}},
aim={'0Jl','0Jl'},done=function(g)return(g.weeksExp or 0)>=26 end},{x={'0Jm',
'0Jm'},o={{{'0Jn','0Jn'},function(g,n)g.traits.record=nil;cF(g,n.n==2 and 30 or 20);g.hasRec=true end}}}}end,
house=function()return{t={'0Jo','0Jo'},{x={'0Jp','0Jp'},
o=jL,start=function(n,a4)n.home=a4;n.cid=a4 end,aim={'0Jq','0Jq'},done=function(g,n)local b=lK(n.home);return not b or b.cond>=4 end},{x={'0Jr',
'0Jr'},o={{{'0Js','0Js'},function(g)g.cash=g.cash+35 end},
{{'0Jt','0Jt'},function(g,n)n.n=1;cF(g,8)end}},aim={'0Ju','0Ju'},done=function(g,n)local b=lK(n.home);return not b or b.cond>=8 end},{x={'0Jv',
'0Jv'},o={{{'0Jw','0Jw'},function(g,n)cF(g,25);if n.n==1 then eu('Господин Н.','Mr N.',d(-1275),n.home,75);g.cash=g.cash+60 else eu('Господин Н.','Mr N.',d(-1275),n.home,45)end end}}}}end,
stranger=function()return{t={'0Jy','0Jy'},{x={'0Jz','0Jz'},
o=jL,start=function(n,a4)n.cid=a4 end,aim={'0J+','0J+'},done=function(g)return ub()and W().job~=nil end},{x={'0J-',
'0J-'},o={{{'0K0','0K0'},function(g,n)if not aA(g,10)then return false end;eu('Мария с рынка','Maria from the market',d(-1281),n.cid,66);cF(g,12)end},
{{'0K2','0K2'},function(g,n)eu('Мария с рынка','Maria from the market',d(-1281),n.cid,35)end},{{'0K3','0K3'},function(g)g.mood=N(0,g.mood-10)end}},aim={'0K4','0K4'},done=function(g)return(g.weeksExp or 0)>=26 end},
{x={'0K5','0K5'},
o={{{'0K6','0K6'},function(g)g.traits.foreign=nil;cF(g,25)end}}}}end,sibling=function()return{t={'0K7','0K7'},{x={'0K8',
'0K8'},o=jL,start=function(n,a4)n.cid=js(a4,2);n.cid2=js(n.cid,3)end,aim={'0K9','0K9'},done=function(g,n)return ad(n.cid)end},
{x={'0KA','0KA'},o={{{'0KB','0KB'},function(g,n)if not aA(g,10)then return false end;n.cid=n.cid2 end},
{{'0KC','0KC'},function(g,n)g.energy=N(5,g.energy-35);f2(4);n.cid=n.cid2 end},{{'0KD','0KD'},function(g,n)n.cid=n.cid2
if(g.stats[5]or 5)<6 then g.stress=V(g.stress+12,0,100);a.note(d(-1294))end
end}},aim={'0KF','0KF'},done=function(g,n)return ad(n.cid)end},{x={'0KG',
'0KG'},o={{{'0KH','0KH'},function(g,n)local FV=eu('Сестра Нина','Sister Nina',d(-1298),n.cid,90);cF(g,35)
DK(n.cid,FV)a.note(d(-1299))end},{{'0KK','0KK'},function(g,n)eu('Сестра Нина','Sister Nina',d(-1298),n.cid,85);cF(g,25);g.cash=g.cash+25 end}}}}end,
}local vQ,vR
local function zD(z)if z~=vQ then
vQ,vR=z,vy[z]and vy[z]()end
return vR
end
local function co(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
cv.sums=co
local function cY(y)local n=a.st.story or{}local c=a.st.towns[n.cid or 0]local F=G(y):gsub('{c}',c and w.name(c)or'?'):gsub('{n}',tostring(n.n or''))F=F:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')return co(F)end
function cv.def()local n=a.st.story;return n and zD(n.id)end
function cv.chapter()local v=cv.def();return v and v[a.st.story.ch]end
function cv.originTitle()local D=jM[a.st.hero.origin or 0];return D and G(D.t)end
function cv.start(z,a4)local el=zD(z)if not el then a.st.story=nil;return end
local n={id=z,ch=1,day=a.st.day,wk=0,pend=true}
a.st.story=n
if el[1].start then el[1].start(n,a4)end
end
function cv.check()local n,b=a.st and a.st.story,a.st and a.st.hero
if not n or not b or b.dead or n.ended or n.off or n.pend then return false end
local o=cv.chapter()if not o or not o.done or not o.done(g,n)then return false end
n.ch=n.ch+1;n.pend=true
return true
end
function cv.tick()local n=a.st and a.st.story
if not n or not a.st.hero or a.st.hero.dead then return end
cv.check()local av=s.stack[#s.stack]if n.pend and not n.off and av and not s.bare[av[1]]and av[1]~='story'then s.go('story')end
end
function cv.choose(f)local n,o=a.st.story,cv.chapter()if not n or not n.pend or not o then return end
local D=o.o[f]if not D then return false end
if D[2]and D[2](g,n)==false then return false end
a.Self.touch()n.pend=false
n.day,n.wk,n.localSh,n.localDays=a.st.day,W().shifts,0,0
if D.mark then a.Self.deed(D.mark)end
a.news({'{1}: {2}.','{1}: {2}.'},0,cv.def().t,D[1])if not o.done then
n.ended=true
a.news({'0KL','0KL'},0,cv.def().t)end
return true
end
function cv.aimText()local n,o=a.st.story,cv.chapter()
if not n or not o then return nil end
if n.ended then return d(-1302)end
if n.pend then return d(-1303)end
local i=o.aim and cY(o.aim)or''if o.weeks then i=i..' · '..ng(n)..'/'..o.weeks*6 ..d(-1304)end
if o.days then i=i..' · '..(o.here and(n.localDays or 0)or a.st.day-n.day)..'/'..o.days..d(-1305)end
return i
end
function cv.traitLines(b)local F={}for C,f in ipairs({'scar','shell','record','foreign'})do
if b.traits and b.traits[f]and jP[f]then F[#F+1]={G(jP[f][1]),G(jP[f][2])}end
end
local c4=a.BodyParts
if c4 and b.body then
for C,P in ipairs(c4.lines(b))do if P[3]then F[#F+1]={P[1],P[2]}end end
local cs=c4.closed(b)if cs~=''then F[#F+1]={d(-1306),cs}end
end
local aR=a.Self
if aR and a.st.hero==b then
local c=a.Hero.town()local a3={}for C,g in ipairs(aR.regardParts(c))do a3[#a3+1]=g[2]..(g[1]>0 and' +'or' ')..g[1]end
F[#F+1]={a.F(d(-1307),aR.meetWord(aR.regard(c))),#a3>0 and d(-1308)..table.concat(a3,', ')..'.'or d(-1309)}
local K,k=0,{}for C,i in ipairs(aR.assets(b))do K=K+i[2];k[i[1]]=(k[i[1]]or 0)+1 end
local bJ,j={},0
for fC in d(-1310):gmatch('[^|]+')do
j=j+1
local o=k[({'home','house','plot','biz','car','paper'})[j]]
if o then bJ[#bJ+1]=o>1 and fC..' '..o or fC end
end
F[#F+1]={a.F(d(-1311),a.money(K)),(#bJ>0 and a.cap(table.concat(bJ,', '))..'. 'or'')..d(-1312)}
local aO={}local Gj=aR.tags(b)local r,j=d(-1313),0
for fC in r:gmatch('[^|]+')do
j=j+1
if Gj[({'honest','crook','kind','cruel','brave','coward','generous','greedy'})[j]]then aO[#aO+1]=fC end
end
if#aO>0 then F[#F+1]={d(-1314),a.cap(table.concat(aO,', '))..'.'}end
end
return F
end
function cv.pickTown(j)local D=jM[j]or jM[1]if D.pick then return D.pick()end
return 1+a.rnd(#a.st.towns-1)end
function cv.begin(j,aw)local D=jM[j]or jM[1]local a4=cv.pickTown(j)local b=E.new(a4,aw)b.origin,b.born=j,a4
if D.foreign then
b.born=js(a4,99)local bo=J.natOf(a.st.towns[a4])for z,c in ipairs(a.st.towns)do if J.natOf(c)~=bo then b.born=z;break end end
end
if D.go then
if b.cash%Q>0 then a.pay('hero','world',b.cash%Q,'story')end
D.go(g,a4)end
a.Self.touch()cv.start(D.story,a4)a.news({'0KZ','0KZ'},0,D.t,w.pair(a.st.towns[a4]))return b
end
function cv.repay()
local b=W()local K=L(b.debt or 0,b.cash,10*Q)if K<=0 then return a.note(d(-1316))end
a.pay('hero','world',K,'debt')b.debt=b.debt-K
if b.debt<=0 then b.debt=nil;a.news({'0Kb','0Kb'},0)end
end
local U=a.Create
s.bare.origin,s.plain.origin=true,true
as.origin=function()return{{'img',10,function(t)s.bold(16,12,d(-974),24);t:line(0,50,480,50);t:line(0,51,480,51)s.text(16,62,d(-1318),18)
local m3=7
local g9=(#jM+m3-1)//m3
U.opage=V(U.opage or 1,1,g9)local i=(U.opage-1)*m3+1
for f=i,L(#jM,i+m3-1)do
local D=jM[f]local m=92+(f-i)*80
local bv=U.origin==f
s.round(8,m,464,74);s.hit(8,m,464,74,function()U.origin=f end)
if bv then t:rect(11,m+3,458,68);t:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(bv and 36 or 20,m+8,G(D.t),21)s.text(20,m+42,co(G(D.d)),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-780),20)s.hit(8,662,150,48,function()U.opage=(U.opage-2)%g9+1 end)
s.mid(0,480,674,U.opage..' / '..g9,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-781),20)s.hit(322,662,150,48,function()U.opage=U.opage%g9+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1319),function()a.begin(U.year,nil,U.p,U.origin,U.code,U.nations)end,true)end}}end
as.story=function()local n,o=a.st.story,cv.chapter()if not n or not n.pend or not o then return{{'h',d(-1320)},{'t',cv.aimText()or''}}end
local v=cv.def()local e={{'h',G(v.t)},{'s',d(-1321)..n.ch..d(-1322)..#v},{'gap',6},{'t',cY(o.x)},{'gap',10}}if n.id=='rebuild'and n.ch==2 then
local v=a.Civic.scales(a.st.towns[n.home])e[#e+1]={'s',a.F(d(-1323),v.clean,v.care,v.safe)}
end
for f,D in ipairs(o.o)do
local lz
if n.id=='rebuild'and n.ch==2 then
local bi=W().cash-(f==3 and 5 or 15)*Q
lz=bi>=0 and d(-1324)..' '..a.money(bi)or d(-1325)..' '..a.money(-bi)local c=a.st.towns[n.home]local I=({'clean','care','safe'})[f]
local by,qs=a.Civic.scales(c)[I],a.Civic.scales(c,({'water','clinic','patrol'})[f])[I]lz=by..' → '..qs..' · '..lz
end
e[#e+1]={'b',co(G(D[1])),function()if cv.choose(f)then
a.save();s.back()if n.id=='rebuild'and n.ch==2 then s.go('local_history',n.home)end
end
end,lz}end
e[#e+1]={'gap',10}if n.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1326),function()n.off=true;n.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1327),function()n.off=true;s.back()end}
end
return e
end
as.fate=function()local b=W()local n,o=a.st.story,cv.chapter()local e={{'h',d(-1328)},{'s',cv.originTitle()or''}}if n and o then
e[#e+1]={'gap',6}e[#e+1]={'t',G(cv.def().t)}e[#e+1]={'s',cY(o.x)}
if not n.pend then e[#e+1]={'note',d(-1329)..cv.aimText()}end
if n.off then
e[#e+1]={'b',d(-1330),function()n.off=false;if n.ch==1 and not n.pend and not n.wk then n.pend=true end;cv.tick()end}elseif not n.ended then
if n.pend then e[#e+1]={'b',d(-1331),s.link('story')}end
if n.cid and n.cid~=b.town and o.aim and G(o.aim):find('{c}',1,true)then
e[#e+1]={'b',d(-1332),function()s.mapAt(a.st.towns[n.cid])end}
end
e[#e+1]={'b',d(-1333),function()n.off=true end}end
end
if b.debt then
e[#e+1]={'gap',6}e[#e+1]={'r',d(-1334),a.money(b.debt)}e[#e+1]={'b',a.F(d(-1335),a.money(L(b.debt,10*Q))),cv.repay,nil,b.cash<=0 and d(-1336)or nil}
end
for C,cU in ipairs(cv.traitLines(b))do
e[#e+1]={'gap',6};e[#e+1]={'t',cU[1]};e[#e+1]={'s',co(cU[2])}end
if b.things then
for z,k in pairs(b.things)do if k and z<=17 then e[#e+1]={'r',d(-1337),a.cap(a.Things.name(z))}end end
end
return e
end
end
do
local a=Sim
local d,af,w,E,T,s,aq,am=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local as=s.screens
local aV,L,N,V=math.floor,math.min,math.max,a.clamp
local Q=40
local aP={}a.House=aP
local function co(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
local vt={{'b',{'0Kw','0Kw'},14,{'0Kx','0Kx'}},{'k',{'0Ky','0Ky'},20,{'0Kz','0Kz'}},
{'l',{'0K+','0K+'},18,{'0K-','0K-'}},{'o',{'00j','00j'},28,{'0L0','0L0'}},{'w',{'00T','00T'},48,{'0L1','0L1'}},
{'n',{'0L2','0L2'},30,{'0L3','0L3'}},{'g',{'0L4','0L4'},30,{'0L5','0L5'}},{'f',{'0L6','0L6'},36,{'0L7','0L7'}},
{'r',{'0L8','0L8'},26,{'0L9','0L9'}},{'d',{'0LA','0LA'},34,{'0LB','0LB'}},
{'s',{'0LC','0LC'},70,{'0LD','0LD'},true},{'p',{'0LE','0LE'},95,{'0LF','0LF'},true},
{'a',{'00e','00e'},36,{'0LG','0LG'},true,nil,true},{'c',{'0LH','0LH'},55,{'0LI','0LI'},true,1905,true},
}local iv={}for C,v in ipairs(vt)do iv[v[1]]=v end
local vG={{'s',{'0LJ','0LJ'},24,{'0LK','0LK'},nil,{'0LL','0LL'}},{'o',{'0LM','0LM'},30,{'0LN','0LN'},nil,{'0LO','0LO'}},
{'f',{'0LP','0LP'},22,{'0LQ','0LQ'},nil,{'0LR','0LR'}},{'y',{'0LS','0LS'},18,{'0LT','0LT'},1925,{'0LU','0LU'}},
}local vs={{'0LV','0LV'},{'0LW','0LW'},{'0LX','0LX'}}local pe={0,60,210}local kt={}for C,aC in ipairs(vG)do kt[aC[1]]=aC end
local A6,rN,rM=12,5,5
local iu=a.data(204,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local vM=a.data(248,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local ph=a.data(274,4,4,nil)local function h1(c,j)return c.id*1000+j end
local function fd(l)local k=0;for x=1,#l do k=k+#l[x]end;return k end
local function b7(l,cz)local k=0
for x=1,#l do local C,o=l[x]:gsub(cz,'');k=k+o end
return k
end
local function xU(l)return b7(l,'[rdsp]')end
local function ck(Z,cz)if cz=='p'then return a.year()>=1912 end
if cz=='w'then return a.year()>=1925 end
if cz=='g'then local f=af.list[Z.k or 0];return f~=nil and f.garden==true end
return Z.up:find(cz,1,true)~=nil
end
local function t4(Z,x,o)return tonumber((Z.ql and Z.ql[x]or''):sub(o,o))or 1 end
local function C7(Z)local k=0;for x=1,#Z.r do for o=1,#Z.r[x]do k=k+t4(Z,x,o)-1 end end;return k end
local function yN(cz)local v=iv[cz];return v and v[3]*Q or 0 end
local ko,vf=14000,140
local u5={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local function C9(cz,f)if iv[cz]then return yN(cz)end
local h=cz:find('%u')and vM:get(cz)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cz,f)or 0
end
local function d5(ca,f,eQ)
local y=0
eQ=eQ or f.open and 35 or u5[f.id]or 100
for x=1,#ca do
for o in ca[x]:gmatch('.')do y=y+ko*(x==1 and vf or 100)//100*eQ//100+C9(o,f)end
end
return y
end
local function ss(cp)local y=0;for o in(cp or''):gmatch('.')do y=y+(kt[o]and kt[o][3]or 0)*Q end;return y end
local vK={}function af.worth(f)local y=vK[f.id]if not y then local R=iu:get(f.id);y=R and d5(R[1],f)+ss(R[1].up)or false;vK[f.id]=y end
return y or nil
end
local vl=setmetatable({},{__mode="k"})function w.loc(c)local Y=a.st and a.st.day or 0
local o=vl[c]if not o or o[1]~=Y then o={Y,a.px(V(70+w.pop(c)//60,70,170)*100)//100};vl[c]=o end
return o[2]end
local function pw(y,c)local P=w.loc(c);return y//100*P+y%100*P//100 end
aP.byLoc=pw
function w.cost(c,f)return pw(af.cost(f),c)end
local function C0(c,j,bN)return L(bN,2+a.hash(a.st.seed,h1(c,j),77)%4)end
function aP.drawn(f)return iu:index(f.id)~=nil end
local function jw(c,j)local f,g=w.at(c,j)local R=iu:get(f.id)or iu:get('hut')local eU=R[((f.v or 1)-1)%#R+1]or R[1]
local Z={k=g&63,r={},up='',inv=0,m=0,w=0,q=C0(c,j,f.cap)}for x=1,#eU do Z.r[x]=eU[x]end
local aQ=a.st.plans and a.st.plans[h1(c,j)]if aQ and aQ.k==Z.k then Z.r={};for x=1,#aQ.r do Z.r[x]=aQ.r[x]end end
local cX=a.year()for o in(eU.up or''):gmatch('.')do if kt[o]and(not kt[o][5]or cX>=kt[o][5])then Z.up=Z.up..o end end
return Z
end
local function dy(c,j)local hv=a.st.houses
local Z=hv and hv[h1(c,j)]if Z and Z.k==c.plots[j]&63 then return Z end
end
local function jD(c,j)return dy(c,j)or jw(c,j)end
local function h5(c,j)local ab=a.st.hero.home;return ab~=nil and ab.own==true and ab.town==c.id and ab.plot==j end
local function hX(c,j)local Z=dy(c,j)if not Z then
local f,g=w.at(c,j)Z=jw(c,j)if a.st.plans then a.st.plans[h1(c,j)]=nil end
local fY=f.cap==0 and a.Biz and a.Biz.cells(c,j)or''for o in fY:gmatch('.')do
local av=Z.r[#Z.r]if#av<rN and(#Z.r==1 or#av<#Z.r[#Z.r-1])then Z.r[#Z.r]=av..o
elseif#Z.r<rM then Z.r[#Z.r+1]=o end
end
if f.cap<=8 and w.numOf(g)>0 and not h5(c,j)then Z.m,Z.q=1,L(f.cap,w.numOf(g))end
a.st.houses=a.st.houses or{}a.st.houses[h1(c,j)]=Z
end
Z.own=w.ownerOf(c.plots[j])==2 or nil
return Z
end
aP.ensure=hX
local function qX(c,j,k)local g=c.plots[j]local az=w.numOf(g)if k==az then return end
a.st.outside=a.st.outside+az-k
c.plots[j]=g&~(255<<8)|k<<8
w.touch(c)end
local function dC(c,j,Z,cB,f)if f.cap>8 then return nil end
if w.condOf(c.plots[j])<3 then return 0 end
if Z.m==1 and not cB then return L(f.cap,Z.q or 3)end
return L(f.cap-(cB and 1 or 0),b7(Z.r,'r')+4*b7(Z.r,'d'))end
local function k3(c,j,Z,g1)if not w.isOpen(c,j)then return end
local f,g=w.at(c,j)local r=dC(c,j,Z,h5(c,j),f)if not r then return end
local k=w.numOf(g)if k>r or g1 and k<r then qX(c,j,r)end
end
local function xV(c,Z,fJ,je)local m
if je then
m=fJ*(ck(Z,'f')and 102 or 85)//100
else
local Dh=ck(Z,'f')and 120 or 100
local bF=w.pop(c)local K=(b7(Z.r,'r')*100+b7(Z.r,'d')*150)*Dh//100
+b7(Z.r,'s')*(bF<150 and 70 or bF<1500 and 110 or 140)+b7(Z.r,'p')*(ck(Z,'p')and 150 or 110)if K==0 then return 0 end
m=fJ*K//(fd(Z.r)*100)if m>fJ*5//4 then m=fJ*5//4 end
end
return m
end
local function h_(c,j,cB)local f,g=w.at(c,j)
if not f or f.cap==0 or w.stageOf(g)~=0 then return 0 end
local a2=w.condOf(g)if a2<3 then return 0 end
local Z=dy(c,j)local fJ=(af.cost(f)+(Z and Z.inv or 0))//500
local zv=70+a2*3
local g8=w.numOf(g)if f.cap>8 then
local m=fJ*g8//f.cap*zv//100
if cB then local k=fd((Z or jw(c,j)).r);m=m*(k-1)//k end
return m
end
Z=Z or jw(c,j)local r=dC(c,j,Z,cB,f)local m=xV(c,Z,fJ,Z.m==1 and not cB)if r>0 then m=m*L(g8,r)//r end
return m*zv//100
end
aP.income=h_
local function p7()
local q=a.st
local ab=q and q.hero and q.hero.home
if not(ab and ab.own)then return end
local c=q.towns[ab.town]if not w.isOpen(c,ab.plot)then return end
local f=w.at(c,ab.plot)if not f or f.cap==0 then return end
return jD(c,ab.plot),c,ab.plot
end
local kr={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local vH={stove='s',garden='g',furn='f',power='p',pipes='w'}function aP.has(ah)local Z=p7()
if not Z then return false end
if vH[ah]then return ck(Z,vH[ah])end
return kr[ah]~=nil and b7(Z.r,kr[ah])>0
end
local oy,G2,jG,ua=w.price,w.fix,w.yield,w.rent
local function uI(c,j)local y=a.st.wall and a.st.wall[h1(c,j)]
return y and y//8==c.plots[j]&63 and y%8 or nil
end
aP.wallOf=uI
function aP.walls()return ph end
function aP.setWall(c,j,r)a.st.wall=a.st.wall or{};a.st.wall[h1(c,j)]=(c.plots[j]&63)*8+r end
function w.wear(c,j)local r=uI(c,j);return r and ph:get(r)[3]or 100 end
function aP.cost(c,f,ca,r)return pw(d5(ca,f,r and ph:get(r)[2])+(f.cap>0 and ss(((iu:get(f.id)or iu:get('hut'))[1]).up)or 0),c)end
function aP.plan(f)return(iu:get(f.id)or iu:get('hut'))[1]end
local function l7(c,j)local f=w.at(c,j)
local Z=dy(c,j)local r=uI(c,j)return pw(Z and d5(Z.r,f,r and ph:get(r)[2])+ss(Z.up)or af.cost(f),c)end
function w.price(c,j)local f,g=w.at(c,j)local y
if not f or w.condOf(g)==0 then y=oy(c,j)else
y=l7(c,j)//100*(30+w.condOf(g)*7)
if w.stageOf(g)==2 then y=y//5*3 end
y=y+w.land(c)end
local fB=w.spot(c,j)return y//100*fB+y%100*fB//100
end
function w.fix(c,j)return w.at(c,j)and l7(c,j)//25 or 0 end
function w.yield(c,j)local f,g=w.at(c,j)if not f then return 0 end
if f.id=='offices'then
if w.stageOf(g)~=0 or w.condOf(g)<3 then return 0 end
local bF=w.pop(c)return w.price(c,j)//500*(bF<600 and 80 or bF<3000 and 100 or 125)//100
end
if f.cap==0 then
local m=jG(c,j)if m>0 then local Z,gB=p7();if Z and gB==c and b7(Z.r,'f')>0 then m=m+m//20 end end
return m
end
if w.ownerOf(g)~=2 then return jG(c,j)end
return h_(c,j,false)end
function w.rent(c,f,j)local y=ua(c,f,j)local Z=j and dy(c,j)if Z and Z.inv>0 then y=y+y*#Z.up*3//100 end
return y
end
local function uT(f)return f.cap>0 and f.cap<=30 end
local function k_(c,j,K)local b=a.st.hero
if b.town~=c.id then a.note(d(-931));return false end
if w.ownerOf(c.plots[j])~=2 then a.note(d(-656));return false end
if w.condOf(c.plots[j])<4 then a.note(d(-1434));return false end
if b.cash<K then a.note(d(-1435)..a.money(K-b.cash)..'.');return false end
return true
end
local function yr(Z)return fd(Z.r)-xU(Z.r)end
local function FK(c,j,x,o,cz)local Z=hX(c,j)local f=w.at(c,j)
local aJ,v=Z.r[x],iv[cz]local az=aJ and aJ:sub(o,o)if not v or not az or az==''or az==cz then return false end
if v[7]and not uT(f)then a.note(d(-1436));return false end
if v[6]and a.year()<v[6]then a.note(d(-1437)..v[6]..d(-1438));return false end
if v[5]and x>1 then a.note(d(-1439));return false end
local DS,cg=cz:find('[rdsp]')~=nil,az:find('[rdsp]')~=nil
if DS and not cg and h5(c,j)and yr(Z)<=1 then a.note(d(-1440));return false end
local K=v[3]*Q
if not k_(c,j,K)then return false end
a.pay('hero',{c.id,'biz'},K,'build')Z.r[x]=aJ:sub(1,o-1)..cz..aJ:sub(o+1)Z.inv=N(0,Z.inv+K-yN(az))E.fx({mood=3})k3(c,j,Z)return true
end
local function pz(Z,f,x,eE)local l=Z.r
if not(uT(f)and fd(l)<A6 or eE and fd(l)<rN*rM)then return false end
if x==#l+1 then return x<=rM end
return l[x]~=nil and#l[x]<(x==1 and rN or#l[x-1])end
local function r_(c,f,x)return ko*(x==1 and vf or 100)//100*(u5[f.id]or 100)//100*w.loc(c)//100 end
local function vT(c,j,x)local f=w.at(c,j)local Z=hX(c,j)local K=r_(c,f,x)if not pz(Z,f,x,f.cap==0 and a.Biz and a.Biz.of(c,j))or not k_(c,j,K)then return false end
a.pay('hero',{c.id,'biz'},K,'build')Z.r[x]=(Z.r[x]or'')..'e'
Z.inv=Z.inv+K
a.note((x>1 and d(-1441)or d(-1442))..fd(Z.r)..'.')return true
end
local function tG(c)return w.pop(c)>=600 end
local function Aa(aC,c)if aC[1]=='s'then return not tG(c)and d(-1443)or a.year()>=1950 and d(-1444)or a.T(aC[2])end
return a.T(aC[2])end
local function FJ(c,j,x,o,p)local Z=hX(c,j)local f=w.at(c,j)
local v=iv[Z.r[x]:sub(o,o)]local by=t4(Z,x,o)if not v or p<=by then return false end
if p==3 and(f.id=='hut'or aP.wallOf(c,j)==1)then a.note(d(-1445));return false end
local K=v[3]*Q*(pe[p]-pe[by])//100
if not k_(c,j,K)then return false end
a.pay('hero',{c.id,'biz'},K,'build')Z.ql=Z.ql or{}local aJ=Z.ql[x]or''while#aJ<#Z.r[x]do aJ=aJ..'1'end
Z.ql[x]=aJ:sub(1,o-1)..p..aJ:sub(o+1)Z.inv=Z.inv+K
E.fx({mood=3})return true
end
local function Cu(c,j,cz)
local aC=kt[cz]local Z=hX(c,j)if ck(Z,cz)then return false end
if aC[5]and a.year()<aC[5]then a.note(d(-1437)..aC[5]..d(-1438));return false end
if not k_(c,j,aC[3]*Q)then return false end
a.pay('hero',{c.id,'biz'},aC[3]*Q,'build')Z.up=Z.up..cz
Z.inv=Z.inv+aC[3]*Q
E.fx({mood=8})a.note(Aa(aC,c)..d(-1446))return true
end
local function C_(c,j)local q,b=a.st,a.st.hero
local Z=jD(c,j)if not(h5(c,j)and b.town==c.id and b7(Z.r,'w')>0)then return false end
if b.did.bench==q.day then a.note(d(-1447));return false end
local gP=E.tire(15)if b.energy<gP+5 then a.note(d(-1448));return false end
if q.min+180>a.DAY then a.note(d(-466));return false end
local K=16+b.skill//4+a.rnd(8)if c.folk<K then a.note(d(-1449));return false end
q.min=q.min+180
b.energy=b.energy-gP
b.did.bench=q.day
a.pay({c.id,'folk'},'hero',K,'wages')b.bench=(b.bench or 0)+1
local xm=b.bench%4==0 and b.skill<60
if xm then b.skill=b.skill+1 end
a.note(d(-1450)..a.money(K)..(xm and d(-1451)or''))
return true
end
local function GB(c,j)local b=a.st.hero
if b.town~=c.id then a.note(d(-931));return end
if not w.isOpen(c,j)then a.note(d(-1452));return end
local Z=hX(c,j)if h5(c,j)then return end
if yr(Z)==0 then a.note(d(-1453));return end
Z.m=0
b.home={town=c.id,plot=j,own=true}
k3(c,j,Z)a.note(d(-662))end
local function Ac(c,j,bO)local b=a.st.hero
if b.town~=c.id then a.note(d(-931));return end
if w.condOf(c.plots[j])<3 or not w.isOpen(c,j)then a.note(d(-1454));return end
local Z=hX(c,j)local cB=h5(c,j)if cB then b.home=nil end
Z.m=bO
k3(c,j,Z)a.note(cB and d(-1455)or bO==1 and d(-1456)or d(-1457))
end
local function et(z,a8)local i=T.by[z]if not i then return end
local dm=i.run
i.run=function(b,c,j,h)local bn=(z=='sell_home'or z=='move_in')and(z=='sell_home'and b.home.plot or h or(T.ownHome(c)))or h
local F=dm(b,c,j,h)a8(c,bn)return F
end
end
local function si(c,j)local f=w.at(c,j);if f and f.cap>0 then local Z=hX(c,j);if h5(c,j)then Z.m=0;k3(c,j,Z)end end end
local function zt(c,j)local Z=dy(c,j);if Z then Z.own=nil;if Z.inv==0 then a.st.houses[h1(c,j)]=nil end end end
et('buy',si);et('buy_home',si);et('move_in',si)et('sell',zt);et('sell_home',zt)local function b2()local hv,R=a.st.houses,{}if hv then for I in pairs(hv)do R[#R+1]=I end end
table.sort(R)return R
end
local function an(u)a.Self.apply(u,{why='tired',from='world'})end
if am then
am.def('house_lodger',{t={'0Mo','0Mo'},x={'0Mp','0Mp'},
o={{{'0Mq','0Mq'},function()an({mood=20,fame=2});return d(-1461)end},{function()return co(d(-1462))end,function()
local c=E.town()if c.folk>=6*Q then a.pay({c.id,'folk'},'hero',6*Q,'profit')end
an({mood=4});return d(-1463)end},{{'0Mu','0Mu'},function()an({mood=-4});return d(-1465)end}}})
end
a.on('week',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local gp=q.day//7
local gB=q.towns[b.town]for j=1,#gB.plots do
local g=gB.plots[j]if g>>16&3==2 and g>>6&3==0 and af.list[g&63]and af.list[g&63].cap>0 and not dy(gB,j)then hX(gB,j)end
end
local lK=0
for C,I in ipairs(b2())do
local Z=q.houses[I]local c,j=q.towns[I//1000],I%1000
local g=c and c.plots[j]or 0
local aQ=g>>16&3==2
local h2=af.list[g&63]if g&63~=Z.k or w.condOf(g)==0 or not aQ and Z.inv==0 or not aQ and h2 and h2.cap==0 then q.houses[I]=nil
elseif h2 and h2.cap==0 then
elseif not aQ then Z.own=nil
else
Z.own=true
lK=lK+1
local f=w.at(c,j)local cB=h5(c,j)if cB and Z.m~=0 then Z.m=0 end
local a2=w.condOf(g)local r=w.isOpen(c,j)and dC(c,j,Z,cB,f)if r then
local k=w.numOf(g)
if a2<3 and k>0 then
qX(c,j,0)a.news({'0Mw','0Mw'},0,w.pair(c))elseif k>r then qX(c,j,r)elseif k<r then
local o=w.scan(c)local aX=35+a2*5+(ck(Z,'f')and 10 or 0)-(o.cap-o.res>o.cap//4 and 20 or 0)
if a.hash(q.seed,gp,I,78)%100<aX then
qX(c,j,r)a.news({'0Mx','0Mx'},0,w.pair(c))end
end
if Z.m~=1 and w.numOf(c.plots[j])>0 then
Z.w=(Z.w or 0)+(b7(Z.r,'d')>0 and 3 or 2)
if Z.w>=288 then
Z.w=0
if a2>1 then
c.plots[j]=w.setCond(c.plots[j],a2-1);w.touch(c)a.news({'0My','0My'},0,w.pair(c),a2-1)
end
end
end
end
if cB then
local m=h_(c,j,true)if m>0 and c.folk>=m then
a.pay({c.id,'folk'},'hero',m,'profit')a.news({'0Mz','0Mz'},0,a.money(m))end
end
if gp%4==0 and lK>1 then
local iT=L(b.cash,4*Q)
if iT>0 then a.pay('hero',{c.id,'gov'},iT,'tax')end
end
end
end
local Z,c=p7()if Z and c.id==b.town then
local A=a.month()local zl=b7(Z.r,'o')if zl>0 and b.skill<70 then b.skill=L(70,b.skill+L(2,zl))end
local xt=(b7(Z.r,'g')>0 and 1 or 0)+(ck(Z,'s')and(A>=11 or A<=3)and 1 or 0)+(ck(Z,'w')and 2 or 0)+(ck(Z,'y')and 1 or 0)
if xt>0 then E.fx({health=xt})end
if ck(Z,'g')and A>=5 and A<=10 and b.stock<12 then b.stock=b.stock+2 end
end
end)a.on('night',function(c1)local b=a.st.hero
if c1~='home'or not b or b.dead then return end
local Z,c=p7()if not Z or c.id~=b.town then return end
local l=Z.r
if b7(l,'b')==0 and b.energy>85 then b.energy=85 end
local db=(b7(l,'l')>0 and 2 or 0)+(ck(Z,'p')and 2 or 0)+(ck(Z,'o')and 1 or 0)+math.min(3,C7(Z)//2)+(b7(l,'g')>0 and 1 or 0)+(b7(l,'a')>0 and 3 or 0)-(b7(l,'p')>0 and 2 or 0)if db~=0 then E.fx({mood=db})end
if b7(l,'k')>0 then E.fx({food=5})end
if b7(l,'a')>0 or ck(Z,'w')then b.clean=100 end
end)local ae,dZ=aq.path,aq.mark
local function bm(h,m,r,b)ae({h,m,h+r,m,h+r,m+b,h,m+b,h,m});dZ({h,m,h+r,m,h+r,m+b,h,m+b})end
local function cu(h,m,r,b)
local g,b9={},false
if r>=b then for f=0,b-1 do local i,e=h,h+r-1;if b9 then i,e=e,i end;b9=not b9;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
else for f=0,r-1 do local i,e=m,m+b-1;if b9 then i,e=e,i end;b9=not b9;g[#g+1]=h+f;g[#g+1]=i;g[#g+1]=h+f;g[#g+1]=e end end
ae(g);dZ({h,m,h+r-1,m,h+r-1,m+b-1,h,m+b-1})end
local function gk(h,m,r,b,bY)aq.hatch(h,m,h+r,m,h+r,m+b,h,m+b,bY or 3)end
local function ca(h,m,r,b,bY)aq.hatch(h,m,h,m+b,h+r,m+b,h+r,m,bY or 3)end
local function hp(h,m,l)local g,b9={},false
for f=-l,l do local p=aV((l*l-f*f)^0.5+0.5);local i,e=h-p,h+p;if b9 then i,e=e,i end;b9=not b9;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
ae(g);dZ({h-l,m-l,h+l,m-l,h+l,m+l,h-l,m+l})end
local function ef(h,m,l)local g={};for f=0,10 do local i=f*math.pi/5;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*math.sin(i)end;ae(g)end
local function bz(h,t,zo)hp(h,t-(zo and 15 or 20),2)if zo then cu(h-2,t-12,5,7);ae({h+2,t-6,h+7,t-6,h+7,t,h+8,t,h+8,t-7,h+2,t-7})else cu(h-2,t-17,5,9);ae({h-2,t-8,h-2,t,h-1,t,h-1,t-8,h+2,t-8,h+2,t,h+1,t,h+1,t-8})end
end
local function ib(h,m,r,b)ae({h+2,m+b-3,h+r*0.4,m+4,h+r*0.6,m+b-5,h+r*0.75,m+5,h+r-2,m+b-3});bm(h,m,r,b)end
local function rn(h,m,r,b)ae({h+r/2,m,h+r/2,m+b,h+r/2,m+b*0.4,h,m+b*0.4,h+r,m+b*0.4})ae({h+1,m,h+4,m+b*0.5,h+1,m+b,h+2,m,h+1,m+b});ae({h+r-1,m,h+r-4,m+b*0.5,h+r-1,m+b,h+r-2,m,h+r-1,m+b})bm(h,m,r,b);ae({h-2,m+b+1,h+r+2,m+b+1})end
local function qg(h,m,k)ae({h,m,h,m+k,h-5,m+k+5,h+5,m+k+5,h,m+k,h-3,m+k+4,h+3,m+k+4})end
local cX=1900
local cc={}function cc.b(h,r,c,t,n)local e=L(r-4,46)cu(h+2,t-20,3,20);bm(h+5,t-15,9,5);gk(h+15,t-14,e-18,8,3);bm(h+5,t-14,e-6,9);cu(h+e-2,t-12,2,12);ae({h+5,t-4,h+e-2,t-4})
if r>58 then bm(h+r-12,t-11,10,11);ae({h+r-7,t-11,h+r-7,t-16,h+r-11,t-16,h+r-9,t-22,h+r-5,t-22,h+r-3,t-16,h+r-7,t-16})end
rn(h+aV(r/2)-7,c+6,15,17)end
function cc.k(h,r,c,t,n,qo)ae({h+9,t-27,h+7,t-31,h+10,t-34,h+8,t-38})cu(h+6,t-25,9,4);bm(h+2,t-20,17,20);cu(h+6,t-12,9,7);ae({h+4,t-16,h+17,t-16})
if qo and r>50 then bm(h+21,t-33,13,33);ae({h+21,t-22,h+34,t-22});cu(h+23,t-19,2,6);h,r=h+14,r-14 end
local p=h+24
if r>44 then ae({p,t,p,t-13,p-2,t-13,h+r-3,t-13,h+r-3,t-14,p-2,t-14,p-2,t-13});ae({h+r-6,t-13,h+r-6,t});ef(p+7,t-17,2);bm(p+13,t-19,4,5)end
local m=c+15
for f=0,2 do bm(h+r-8-f*7,m-6-f%2*2,4,6+f%2*2)end
ae({h+r-26,m,h+r-2,m,h+r-2,m+1,h+r-26,m+1})end
function cc.l(h,r,c,t,n)if r>60 then
if cX>=1955 then bm(h+r-17,t-20,15,12);bm(h+r-15,t-18,9,8);ae({h+r-10,t-20,h+r-14,t-28,h+r-10,t-20,h+r-5,t-27})else bm(h+r-16,t-20,14,12);ca(h+r-14,t-18,10,8,2)end
ae({h+r-15,t-8,h+r-15,t,h+r-15,t-8,h+r-4,t-8,h+r-4,t})end
bz(h+16,t-2,true)local e=L(r-8,42)bm(h+2,t-14,5,12);bm(h+e-2,t-14,5,12);bm(h+7,t-9,e-9,6);gk(h+8,t-19,e-11,9,5);bm(h+7,t-20,e-9,12)ae({h+4,t-2,h+4,t});ae({h+e,t-2,h+e,t})
ib(h+aV(r/2)-10,c+8,20,13)end
function cc.o(h,r,c,t,n)local e=r>52 and r-22 or r-4
if r>52 then bz(h+r-11,t-1,true);bm(h+r-17,t-10,12,9);ae({h+r-18,t-10,h+r-18,t-22,h+r-15,t-22,h+r-15,t-10})end
local k=N(3,aV((t-c-10)/13))for f=0,k-1 do
local m=t-2-f*13
local g,b9,p={},false,h+4
while p<h+e-2 do
local b=7+(p*7+f*5+n)%4
if(p+f)%11~=0 then for B=0,1 do local i,u=m,m-b;if b9 then i,u=u,i end;b9=not b9;g[#g+1]=p+B;g[#g+1]=i;g[#g+1]=p+B;g[#g+1]=u end end
p=p+3
end
if#g>=4 then ae(g)end
ae({h+2,m+1,h+e,m+1})end
ae({h+2,t,h+2,t-k*13,h+e,t-k*13,h+e,t,h+e-1,t,h+e-1,t-k*13})end
function cc.w(h,r,c,t,n)local e=L(r-4,48)cu(h+8,t-22,10,5);ae({h+13,t-22,h+13,t-27,h+9,t-27,h+17,t-27});bm(h+e-16,t-23,11,6)cu(h+2,t-17,e,3);cu(h+5,t-14,3,14);cu(h+e-4,t-14,3,14);ae({h+8,t-5,h+e-4,t-5})
local m=c+10
ae({h+6,m,h+20,m+4,h+20,m+9,h+18,m+7,h+16,m+8,h+14,m+6,h+12,m+7,h+10,m+5,h+8,m+5,h+6,m})cu(h+25,m,8,4);ae({h+28,m+4,h+28,m+14,h+29,m+14,h+29,m+4});ae({h+38,m,h+38,m+8,h+36,m+13,h+40,m+13,h+39,m+8,h+39,m})end
function cc.n(h,r,c,t,n)
local e=L(r-16,36)for f=0,5 do local p=h+3+f*e/5;ae({p,t-4,p,t-20})end
ae({h+2,t-20,h+3+e,t-20,h+3+e,t,h+3+e,t-4,h+2,t-4,h+2,t,h+2,t-20});cu(h+5,t-9,e-4,4)bm(h+r-9,t-7,7,7);bm(h+r-8,t-14,6,6);hp(h+r-14,t-3,3)local o=h+aV(e/2)ae({o,c,o,c+8,o-12,c+10,o-12,c+15,o-14,c+18,o-10,c+18,o-12,c+15,o-12,c+10,o,c+8,o,c+17,o-2,c+20,o+2,c+20,o,c+17,o,c+8,o+12,c+10,o+12,c+15,o+10,c+18,o+14,c+18,o+12,c+15})
end
function cc.g(h,r,c,t,n)local o=h+13
ae({o,c,o,c+12});bm(o-6,c+12,12,26);gk(o,c+13,6,24,2);bz(h+29,t)if r>46 then local p=h+r-13;cu(p-2,t-6,3,6);cu(p+8,t-6,3,6);ae({p,t-3,p+9,t-3})end
ae({h+r-12,c+8,h+r-12,t-12,h+r-4,t-12,h+r-4,c+8,h+r-4,c+14,h+r-12,c+14,h+r-12,c+20,h+r-4,c+20,h+r-4,c+26,h+r-12,c+26})
end
function cc.f(h,r,c,t,n)local e=L(r-6,44)bz(h+12,t-1,true);bm(h+23,t-22,12,6);ae({h+25,t-22,h+25,t-28,h+33,t-28,h+33,t-22})cu(h+16,t-16,e-14,3);bm(h+e-10,t-13,11,12);ae({h+e-10,t-7,h+e+1,t-7});ae({h+18,t-13,h+18,t})ib(h+aV(r/2)-13,c+7,26,15)
end
function cc.r(h,r,c,t,n)local e=L(r-14,36)cu(h+2,t-16,2,16);bm(h+4,t-13,7,4);bm(h+4,t-11,e-4,6);gk(h+12,t-11,e-13,5,4);ae({h+e,t-5,h+e,t})bm(h+r-11,t-9,10,9);ae({h+r-8,t-9,h+r-8,t-12,h+r-4,t-12,h+r-4,t-9})if n%2==0 then bz(h+r-6,t-10)end
rn(h+aV(r/2)-8,c+6,15,16)end
function cc.d(h,r,c,t,n)local k=r>62 and 2 or 1
local e=k==2 and aV((r-8)/2)or L(r-4,46)for f=0,k-1 do
local p=h+2+f*(e+4)for B=0,1 do
local m=t-6-B*20
bm(p+3,m-7,7,4);bm(p+2,m-4,e-4,5)if(n+f+B)%3~=0 then hp(p+8,m-8,2);gk(p+12,m-9,e-17,6,2);ae({p+11,m-4,p+12,m-9,p+e-5,m-8,p+e-3,m-4})end
end
cu(p,t-36,2,36);cu(p+e-2,t-36,2,36)end
end
function cc.s(h,r,c,t,n)local e=L(r-6,40)bz(h+e-8,t-10);bm(h+8,t-24,10,3);ae({h+13,t-21,h+13,t-17})cu(h+3,t-17,e,2);ca(h+4,t-14,e-2,14,5);bm(h+4,t-15,e-2,15)for f=0,1 do
local m=c+13+f*12
for p=0,aV((r-8)/8)-1 do local b=4+(p*3+f+n)%4;if(p+f)%3==0 then cu(h+4+p*8,m-b,5,b)else bm(h+4+p*8,m-b,5,b)end end
ae({h+2,m,h+r-3,m,h+r-3,m+1,h+2,m+1})end
end
function cc.p(h,r,c,t,n)local o=h+16
ef(o,t-22,10);ef(o,t-22,4);for f=0,3 do local i=f*math.pi/4;ae({o-10*math.cos(i),t-22-10*math.sin(i),o+10*math.cos(i),t-22+10*math.sin(i)})end
ae({o-4,t-32,h+r-14,c+9,h+r-12,c+13,o+8,t-14});ef(h+r-12,c+10,4)bm(h+4,t-12,24,12);gk(h+5,t-11,22,10,3)if r>42 then bz(h+r-12,t)end
if r>60 then bm(h+r-32,t-8,9,8);bm(h+r-30,t-15,8,7)end
end
function cc.a(h,r,c,t,n)ae({h+9,t-25,h+9,c});ae({h+11,t-25,h+11,c})
for f=0,2 do hp(h+6+f*4,t-24-f%2*2,2)end
cu(h+5,t-11,9,6);bm(h+2,t-21,16,21)for f=0,2 do local p=h+22+f*7;ae({p,t-32,p+3,t-36,p,t-40,p+3,t-44,p,t-48})end
local e=L(r-24,44)local p=h+r-e
bz(p+e-12,t-23,true)cu(p+aV(e/2),t-23,e-aV(e/2),3);cu(p,t-11,e,3)
ae({p+e-2,t-20,p+e-2,t});ae({p+aV(e/2)+1,t-20,p+aV(e/2)+1,t-11});ae({p+2,t-8,p+2,t})if r>52 then bm(p+5,t-18,9,7);ae({p+5,t-15,p+14,t-15});ae({p+9,t-18,p+6,t-25,p+9,t-18,p+9,t-27,p+9,t-18,p+13,t-25})end
end
function cc.c(h,r,c,t,n)local e=L(r-4,66)
local i=h+2
hp(i+aV(e*0.22),t-5,5);hp(i+aV(e*0.78),t-5,5)ae({i+e*0.34,t-17,i+e*0.4,t-25,i+e*0.68,t-25,i+e*0.76,t-17});ae({i+e*0.54,t-25,i+e*0.54,t-8})cu(i+e-3,t-14,3,3);ae({i+e*0.46,t-13,i+e*0.5,t-13})ae({i,t-7,i,t-15,i+4,t-17,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7,i,t-7})
dZ({i,t-7,i,t-16,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7})ef(h+8,c+11,6);ef(h+8,c+11,3)local m=c+16
for f=0,2 do bm(h+r-9-f*8,m-8,6,8)end
ae({h+r-28,m,h+r-2,m,h+r-2,m+1,h+r-28,m+1})end
function cc.A(h,r,c,t,n)
qg(h+aV(r/2),c,6)local e=aV(r/2)-6
for f=0,1 do
local p=h+3+f*(e+4)bm(p,t-9,e,4);ae({p+1,t-5,p+1,t,p+1,t-5,p+e-1,t-5,p+e-1,t})if(n+f)%2==0 then bz(p+8,t-4,true)end
end
if r>60 then rn(h+4,c+6,12,18)end
end
function cc.T(h,r,c,t,n)local o=h+aV(r/2)
bm(o-14,t-14,28,14);gk(o-13,t-13,26,4,2)ae({o,t-16,o,t-36,o,t-30,o-6,t-30,o+6,t-30})for f=-1,1,2 do local p=o+f*11;cu(p-1,t-22,3,8);ae({p,t-23,p,t-27})end
ae({o-8,c+26,o-8,c+10,o-4,c+5,o+4,c+5,o+8,c+10,o+8,c+26,o-8,c+26})end
function cc.U(h,r,c,t,n)
local o=h+aV(r/2)ae({o,c,o,c+6})ae({o-11,c+26,o-8,c+12,o-4,c+6,o+4,c+6,o+8,c+12,o+11,c+26,o-11,c+26});hp(o,c+29,2)ae({o+7,c+26,o+7,t-3,o+5,t,o+9,t})end
function cc.J(h,r,c,t,n)bm(h+4,c+6,L(38,r-10),18);ae({h+8,c+11,h+20,c+11,h+8,c+16,h+26,c+16})
for f=0,1 do
local p=h+6+f*26
if p+20<h+r then cu(p,t-12,18,3);ae({p+2,t-9,p+2,t,p+2,t-9,p+16,t-9,p+16,t});bz(p+9,t-1,true)end
end
end
function cc.H(h,r,c,t,n)for f=0,r>66 and 1 or 0 do
local p=h+2+f*34
cu(p,t-16,2,16);bm(p+2,t-11,28,5);ae({p+29,t-6,p+29,t})
if(n+f)%2==0 then hp(p+7,t-14,2);gk(p+10,t-15,18,4,2)end
end
ae({h+r-8,c+6,h+r-8,c+18,h+r-8,c+11,h+r-13,c+11,h+r-3,c+11})end
function cc.I(h,r,c,t,n)bm(h+4,t-14,32,4);ae({h+8,t-10,h+8,t,h+8,t-10,h+32,t-10,h+32,t});gk(h+8,t-18,22,4,2)
qg(h+20,c,9);if r>48 then bz(h+r-10,t)end
end
function cc.K(h,r,c,t,n)bm(h+3,t-9,24,5);if n%2==0 then bz(h+12,t-4,true)end
for p=h+r-30,h+r-4,5 do ae({p,c+2,p,t})end
ae({h+r-32,c+18,h+r-2,c+18})end
function cc.N(h,r,c,t,n)bz(h+14,t-12)
cu(h+2,t-16,r-4,3);bm(h+2,t-13,r-4,13)for p=h+6,h+26,5 do ae({p,t-16,p,t-34})end
ae({h+4,t-34,h+28,t-34})if r>50 then bz(h+r-12,t)end
end
function cc.F(h,r,c,t,n)for f=0,N(1,aV((r-6)/14))-1 do
for B=0,(n+f)%3 do local i,e=h+3+f*14,t-12-B*12;bm(i,e,12,12);ae({i,e,i+12,e+12})end
end
end
function cc.O(h,r,c,t,n)local o=h+aV(r/2)bm(o-16,t-34,32,34);bm(o-13,t-31,26,28);ef(o,t-17,7);ae({o-7,t-17,o+7,t-17,o,t-17,o,t-24,o,t-10})end
function cc.V(h,r,c,t,n)cu(h,c,r,4);cu(h,t-8,r,3)ae({h+2,c+4,h+12,t-11,h+2,t-11});ae({h+r-2,c+4,h+r-12,t-11,h+r-2,t-11})
bz(h+aV(r/2),t-8)end
function cc.Z(h,r,c,t,n)cu(h+3,t-15,r-8,3);ae({h+5,t-12,h+5,t,h+5,t-12,h+r-7,t-12,h+r-7,t})for f=0,2 do local p=h+9+f*10;ae({p,t-15,p-4,t-20,p-1,t-24,p-1,t-29,p+1,t-29,p+1,t-24,p+4,t-20,p,t-15})end
for f=0,3 do bm(h+6+f*8,c+8,5,7)end
ae({h+4,c+15,h+40,c+15})end
function cc.B(h,r,c,t,n)bm(h+4,t-28,26,28);ef(h+17,t-19,4);cu(h+8,t-8,18,5)ae({h+24,t-28,h+24,c+6,h+r-4,c+6})if r>46 then bz(h+r-10,t)end
end
function cc.W(h,r,c,t,n)for f=0,1 do local i=h+3+f*14;bm(i,t-10,12,10);ae({i+2,t-7,i+10,t-7})end
bm(h+10,t-20,12,10)if r>54 then local p=h+r-28;bm(p,t-16,20,9);ae({p+2,t-7,p+2,t,p+2,t-7,p+17,t-7,p+17,t});bm(p+18,t-20,7,6)end
end
function cc.M(h,r,c,t,n)bm(h+4,t-30,24,30);gk(h+9,t-16,14,8,2);ae({h+8,t-30,h+12,c+4,h+20,c+4,h+24,t-30})
ae({h+r-18,c,h+r-18,t-26});ae({h+r-26,t-26,h+r-10,t-26,h+r-13,t-18,h+r-23,t-18,h+r-26,t-26})if r>50 then bz(h+36,t)end
end
function cc.Y(h,r,c,t,n)cu(h+3,t-14,r-8,3);for p=h+6,h+r-8,9 do ef(p,t-9,3)end
for p=h+8,h+r-12,14 do bm(p,t-21,7,7)end
bz(h+r-10,t-14);ae({h+4,c+8,h+r-4,c+8});qg(h+aV(r/2),c+8,4)end
function cc.R(h,r,c,t,n)for p=h+4,h+r-18,14 do bm(p,t-12,11,7);ae({p+1,t-5,p+1,t,p+10,t-5,p+10,t});hp(p+5,t-14,2)end
bz(h+r-8,t);rn(h+aV(r/2)-7,c+6,14,15)end
function cc.X(h,r,c,t,n)
bm(h+4,t-10,26,4);ae({h+8,t-6,h+8,t,h+26,t-6,h+26,t})ae({h+17,t-10,h+17,c+6,h+10,c+6});bm(h+6,c+6,9,12)cu(h+r-18,t-30,3,30);bm(h+r-15,t-30,12,26);bz(h+r-8,t)end
function cc.G(h,r,c,t,n)for p=0,(r-8)//10 do
local i,fk=h+5+p*10,20+(n+p)%3*6
ae({i,t,i,t-fk});ef(i,t-fk-4,4);ae({i,t-fk//2,i+4,t-fk//2-4})end
bm(h+1,t-4,r-2,4)end
function cc.Q(h,r,c,t,n)local A=h+r//2
bm(A-28,t-14,56,14);bm(A-31,t-17,62,3);cu(A-3,t-46,7,32);bm(A-14,t-51,28,5)for p=-1,1,2 do ae({A,t-54,A+p*10,t-64,A+p*18,t-58,A+p*24,t-18})end
ae({A,t-54,A,t-68})end
function cc.S(h,r,c,t,n)local A=h+r//2
bm(A-14,t-28,28,28);bm(A-18,t-32,36,4)cu(A-4,t-58,9,24);hp(A,t-64,5);ae({A+4,t-54,A+16,t-70});ae({A-4,t-54,A-12,t-42})ae({A-3,t-34,A-3,t-38});ae({A+3,t-34,A+3,t-38})
end
function cc.E(h,r,c,t,n)gk(h+2,t-34,r-4,34,3)local g={h+2,t-34}for p=0,(r-4)//12 do g[#g+1]=h+8+p*12;g[#g+1]=t-42;g[#g+1]=h+14+p*12;g[#g+1]=t-34 end
ae(g)end
function cc.L(h,r,c,t,n)aq.tree(h+14,0,64,true)ae({h+r-12,t,h+r-12,t-60});ae({h+r-12,t-60,h+r-18,t-60});ef(h+r-19,t-56,4)
local A=h+r//2+4
cu(A-16,t-14,32,4);ae({A-14,t-10,A-14,t});ae({A+14,t-10,A+14,t})ae({A-16,t-14,A-16,t-26,A+16,t-26});bz(A-4,t-10,true)end
function cc.C(h,r,c,t,n)local i,e=h+2,h+r-2
local g={i,t-46}for p=0,(e-i)//10 do g[#g+1]=i+p*10+5;g[#g+1]=t-40;g[#g+1]=math.min(e,i+p*10+10);g[#g+1]=t-46 end
ae(g);ae({i,t-46,i+8,t-60,e-8,t-60,e,t-46});ae({i+2,t-46,i+2,t});ae({e-2,t-46,e-2,t})bm(i+5,t-18,e-i-10,18)for p=0,3 do hp(i+12+p*9,t-22,4)end
bz(e-12,t-18)end
function cc.D(h,r,c,t,n)local g={h+2,t}for p=0,4 do g[#g+1]=h+2+p*(r-4)//5;g[#g+1]=t-10-p*11;g[#g+1]=h+2+(p+1)*(r-4)//5;g[#g+1]=t-10-p*11 end
g[#g+1]=h+r-2;g[#g+1]=t
ae(g)for p=0,4 do hp(h+7+p*(r-4)//5,t-16-p*11,3)end
end
function cc.P(h,r,c,t,n)ae({h+2,t-2,h+r-2,t-2});ae({h+r//2,t,h+r//2,t-6})if n%2==0 then bm(h+4,t-30,12,28);ae({h+4,t-30,h+10,t-24,h+10,t-2})end
hp(h+r//2+n%7*2,t-7,4);bz(h+r//2-14+n%5*3,t-2)
end
function cc.e(h,r,c,t,n)ae({h+r-14,t,h+r-9,t-34,h+r-8,t-34,h+r-3,t,h+r-8,t-34,h+r-6,t-14,h+r-12,t-14,h+r-10,t-24,h+r-7,t-24,h+r-5,t-6,h+r-13,t-6})bm(h+8,t-8,9,8);ae({h+8,t-8,h+12,t-14,h+17,t-8})ae({h,c+8,h+8,c,h,c+4,h+4,c,h,c+12,h+12,c})
end
local c3,pd=430,136
local d4
local function xO(l)local l4=0
for x=1,#l do l4=N(l4,#l[x])end
local bl=L(90,330//l4)local hc=L(76,(c3-pd-62)//#l)return l4,bl,hc,240-l4*bl//2
end
local function na(h,r,m,a2,ab)local ig=34
local i,e=h-9,h+r+9
local iI=L(aV(r/2)-4,34)if ab and a2>=3 then local g={};for p=0,3 do local bb,bp,l=h+r-18+p*8,m-ig-14-p*5,2+p;for f=0,5 do g[#g+1]=bb-l*math.cos(f*1.05);g[#g+1]=bp-l*math.sin(f*1.05)end end;ae(g)end
if ab then bm(h+r-27,m-ig-10,12,4);gk(h+r-21,m-ig-6,5,22,2);bm(h+r-25,m-ig-6,8,24)end
ef(h+aV(r/2),m-15,6);ae({h+aV(r/2)-6,m-15,h+aV(r/2)+6,m-15,h+aV(r/2),m-15,h+aV(r/2),m-21,h+aV(r/2),m-9});dZ({h+aV(r/2)-7,m-22,h+aV(r/2)+7,m-22,h+aV(r/2)+7,m-8,h+aV(r/2)-7,m-8})for f=0,4 do
local bf=m-3-f*7
local P,jA=i+iI*(m-bf)/ig,e-iI*(m-bf)/ig
local g,p={P,bf},P+(f%2)*5
while p<jA-4 do g[#g+1]=p;g[#g+1]=bf;g[#g+1]=p;g[#g+1]=bf-4;g[#g+1]=p;g[#g+1]=bf;p=p+9 end
g[#g+1]=jA;g[#g+1]=bf
ae(g)end
cu(i-2,m-2,e-i+5,3)ae({i,m,i+iI,m-ig,e-iI,m-ig,e,m});ae({i+iI,m-ig-1,e-iI,m-ig-1})
dZ({i,m,i+iI,m-ig,e-iI,m-ig,e,m})end
local function Da(h,r,m)cu(h-4,m-5,r+9,4)bm(h+r-30,m-22,18,17);ae({h+r-26,m-5,h+r-26,m-16,h+r-18,m-16,h+r-18,m-5})ae({h+16,m-5,h+16,m-34,h+8,m-30,h+24,m-30,h+16,m-30,h+16,m-25,h+10,m-25,h+22,m-25})
end
local function ll(Z,f,a2,c,cf)local l=Z.r
local l4,bl,hc,bA=xO(l)cX=a.year()local aN=tG(c)local qo=aN and cX>=1950
local yI,F6,n8=ck(Z,'p'),ck(Z,'s'),ck(Z,'g')local cr=f.open
aq.lod=0
aq.begin(0,pd-4,479,c3+20,1,0,0,c3)
aq.at(0,0)for x=#l,1,-1 do
local aE=c3-(x-1)*hc
local bG=aE-hc
local k=#l[x]for o=1,k do
local ec=l[x]:sub(o,o)local h=bA+(o-1)*bl
local n=cf+x*5+o*3
if cr then;(cc[ec]or cc.e)(h+5,bl-9,bG+4,aE,n,qo)if o==1 then ae({h-4,aE,h-4,aE-16,h-1,aE-16,h-1,aE});ae({h-16,aE-10,h-4,aE-10})end
if o==k then ae({h+bl+1,aE,h+bl+1,aE-16,h+bl+4,aE-16,h+bl+4,aE});ae({h+bl+4,aE-10,h+bl+16,aE-10})end
elseif yI and ec~='n'and ec~='s'and ec~='o'then qg(h+bl//2+(ec=='l'and 24 or ec=='f'and 22 or 0),bG+4,3)end
if not cr then
if a2<5 then local p=h+8+n*7%(bl-24);ae({p,bG+4,p+5,bG+12,p+1,bG+18,p+7,bG+27,p+4,bG+34});ae({p+5,bG+12,p+11,bG+15})end
;(cc[ec]or cc[a.Biz and a.Biz.alias(ec)or'e']or cc.e)(h+5,bl-9,bG+4,aE-5,n,qo)if F6 and ec~='k'and ec~='p'and aN and bl>70 then gk(h+bl-17,aE-14,11,8,2);ae({h+bl-17,aE-14,h+bl-6,aE-14,h+bl-6,aE-6,h+bl-17,aE-6,h+bl-17,aE-14})end
local g={}
for p=0,(bl-8)//7 do local i=h+4+p*7;g[#g+1]=i;g[#g+1]=aE-4;g[#g+1]=i+3;g[#g+1]=aE-1;g[#g+1]=i+3;g[#g+1]=aE-4 end
ae(g)cu(h-(o==1 and 2 or 1),bG,o==1 and 5 or 3,hc)if o==k then cu(h+bl-2,bG,5,hc)end
cu(h-2,aE-1,bl+5,3)if x==#l or o>#l[x+1]then cu(h-2,bG-1,bl+5,4)end
end
dZ({h,bG,h+bl,bG,h+bl,aE,h,aE})end
local m_=l[x+1]and#l[x+1]or 0
if x<#l and k>m_ then
local i,e=bA+m_*bl+4,bA+k*bl
local g={}for p=0,(e-i)//8 do
local y=i+p*8
local u=L(e,y+8)g[#g+1]=y;g[#g+1]=bG-2;g[#g+1]=y;g[#g+1]=bG-13;g[#g+1]=u;g[#g+1]=bG-13;g[#g+1]=y;g[#g+1]=bG-13
g[#g+1]=y;g[#g+1]=bG-11;g[#g+1]=u;g[#g+1]=bG-11;g[#g+1]=y;g[#g+1]=bG-11;g[#g+1]=y;g[#g+1]=bG-2
end
ae(g)end
end
local zX=c3-#l*hc
if cr then elseif f.id=='block'then Da(bA,#l[#l]*bl,zX)else na(bA,#l[#l]*bl,zX,a2,f.cap>0)end
if n8 then for p=0,11 do local h=70+p*31;ae({h,c3+14,h,c3+9,h-4,c3+6,h,c3+9,h+4,c3+6,h,c3+9,h,c3+5})end;ae({60,c3+15,420,c3+15})end
if n8 then aq.tree(60,0,46);aq.tree(24,0,58)else aq.tree(30,0,60);aq.tree(54,0,40,true)end
aq.tree(452,0,64,true);aq.tree(430,0,44,true)if yI then ae({400,c3,400,c3-150,402,c3-150,402,c3,402,c3-142,390,c3-142,413,c3-142});ae({413,c3-142,440,c3-132,479,c3-136})end
local eg=pd+40
ae({30,eg,36,eg-8,46,eg-7,52,eg-14,64,eg-12,70,eg-6,80,eg-6,84,eg,30,eg});ae({396,eg-20,401,eg-24,406,eg-20,411,eg-24,416,eg-20});ae({424,eg-10,428,eg-13,432,eg-10,436,eg-13,440,eg-10})ae({0,c3+1,479,c3+1});ae({0,c3+2,479,c3+2})
aq.hatch(0,c3+4,479,c3+4,470,c3+18,-9,c3+18,9)local F=aq.tidy(16)aq.out={}return F
end
local function oL(c,j,Z,a2)return table.concat({c.id,j,Z.k,a2<3 and 0 or a2<5 and 1 or 2,a.year(),Z.up,table.concat(Z.r,','),tG(c)and 1 or 0},';')
end
local function wQ(c,j,Z)local f,g=w.at(c,j)local a2=w.condOf(g)local I=oL(c,j,Z,a2)if not(d4 and d4.key==I)then
d4=nil
d4={key=I,out=ll(Z,f,a2,c,a.hash(a.st.seed,h1(c,j),79)%97)}end
return d4.out
end
function aP.forget()d4=nil end
local function nI(cz)if cz=='e'then return d(-1470),d(-1471)end
if iv[cz]then return a.T(iv[cz][2]),a.cap(a.T(iv[cz][4]))..'.'end
local h=cz:find('%u')and vM:get(cz)if h then return a.T(h[1]),a.T(h[2])end
local e=a.Biz and a.Biz.room(cz)if e then return e[1],e[2]end
return'?',''end
local function Ft(cz)return(nI(cz))end
local function zC(c,j,Z)local f,g=w.at(c,j)
if w.stageOf(g)==1 then return d(-1472)end
if w.stageOf(g)==2 then return d(-1473)end
local cB=h5(c,j)local m=h_(c,j,cB)if cB then return m>0 and d(-1474)..a.money(m)..d(-818)or d(-1475)end
if w.condOf(g)<3 then return d(-1476)end
if m>0 then return d(-1477)..a.money(m)..d(-1478)end
local r=dC(c,j,Z,false,f)if r and r>0 then return d(-1479)end
return d(-1480)end
local function Ax(c,j,Z,bO)local f,g=w.at(c,j)local a2=w.condOf(g)if a2<3 then return 0 end
local fJ=(af.cost(f)+Z.inv)//500
local m=xV(c,Z,fJ,bO==1)return m*(70+a2*3)//100
end
local function td()
local q,a7,go=a.st,{},{}for C,c in ipairs(q.towns)do
for j=1,#c.plots do
if w.ownerOf(c.plots[j])==2 then
if not a7[c.id]then a7[c.id]={};go[#go+1]=c end
local P=a7[c.id];P[#P+1]=j
end
end
end
local ab=q.hero.home
if ab and ab.flat and not a7[ab.town]then a7[ab.town]={};go[#go+1]=q.towns[ab.town]end
return a7,go
end
aP.holdings=td
as.estates=function(i)local q,b=a.st,a.st.hero
local a7,go=td()local e={{'h',d(-850)}}if#go==0 then e[#e+1]={'t',d(-1481)};return e end
if not i and#go>1 then
for C,c in ipairs(go)do e[#e+1]={'b',w.name(c),function()s.go('estates',c.id)end,a.F(d(-1482),#a7[c.id]+(b.home and b.home.flat and b.home.town==c.id and 1 or 0))}end
return e
end
local c=q.towns[i or go[1].id]e[#e+1]={'s',w.name(c)}
local ab=b.home
if ab and ab.flat and ab.town==c.id then
e[#e+1]={'b',a.F(d(-997),ab.flat),s.link('home')}end
for C,j in ipairs(a7[c.id]or{})do
local f,g=w.at(c,j)local bo=b.town==c.id
if not f then
e[#e+1]={'b',d(-904),function()if bo then s.go('spot',j)else a.note(d(-1483))end end}
else
local cr=w.condOf(g)>0 and iu:index(f.id)e[#e+1]={'g',{a.T(f.name),function()if cr then if bo then hX(c,j)end;s.go('house',{t=c.id,i=j,own=true})elseif bo then s.go('spot',j)else a.note(d(-1484))end
end},{d(-1485),function()s.mapAt(c,j)end}}local I=a.Biz and a.Biz.of and a.Biz.of(c,j)if I then e[#e][4]={d(-1486),function()s.go('biz_one',I)end}end
e[#e+1]={'s',f.cap>0 and w.condOf(g)>0 and zC(c,j,jD(c,j))..'.'or w.condOf(g)==0 and d(-1487)
or a.F(d(-1488),w.condOf(g))}end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0NH','0NH'},'estates',function()local C,go=td();return#go>0 end}s.spotMore[#s.spotMore+1]=function(e,c,j)
local f,g=w.at(c,j)if not f or f.cap==0 or w.condOf(g)==0 or w.stageOf(g)==1 then return end
if w.ownerOf(g)==2 then
e[#e+1]={'b',d(-1490),function()hX(c,j);s.go('house',{t=c.id,i=j,own=true})end}
else
e[#e+1]={'b',d(-1491),function()s.go('house',{t=c.id,i=j})end}end
end
local bq={}local function du(t,h,m,r,b,av,eW,a8,bv)t:rect(h,m,r,b)if bv then t:rect(h+1,m+1,r-2,b-2);t:rect(h+2,m+2,r-4,b-4)end
s.bold(h+5,m+3,av,s.width(av,16)>r-10 and 13 or 16)
if eW then s.text(h+5,m+22,eW,14)end
if a8 then s.hit(h,m,r,b,a8)end
end
local function cI(n,m,k)for p,ay in ipairs(s.wrap(n,17,444))do if p<=k then s.text(16,m+(p-1)*21,ay,17)end end
end
local function bc(t,i)local q,b=a.st,a.st.hero
local c,j=q.towns[i.t],i.i
local f,g=w.at(c,j)if not f or not iu:index(f.id)or w.condOf(g)==0 then
s.bold(16,92,d(-1492),22)s.btn(16,140,200,50,d(-772),function()s.back()end)return
end
local Z=jD(c,j)local l=Z.r
local aQ=w.ownerOf(g)==2
local eE=f.cap==0 and a.Biz and a.Biz.of(c,j)local aF=aQ and b.town==c.id and(f.cap>0 or eE)local I=h1(c,j)if bq.key~=I then bq={key=I,f=1,c=1,up=i.own and aQ and'own'or nil}end
bq.f=V(bq.f,1,#l);bq.c=V(bq.c,1,#l[bq.f])local g1=uT(f)or eE
local a2=w.condOf(g)s.bold(16,87,a.T(f.name),22)s.text(16,114,w.name(c)..d(-1493)..a2..(f.open and d(-1494)or d(-1495))..fd(l)..(g1 and(eE and d(-1496)or d(-1497))or''),16)
aq.show(t,wQ(c,j,Z))local l4,bl,hc,bA=xO(l)for x=1,#l do
for o=1,#l[x]do
local h,m=bA+(o-1)*bl,c3-x*hc
if not bq.up and not bq.add and x==bq.f and o==bq.c then for p=3,5 do t:rect(h+p,m+p,bl-2*p,hc-2*p)end end
s.hit(h,m,bl,hc,function()bq.f,bq.c,bq.up,bq.add,bq.pick=x,o,nil,nil,false end)
end
end
if aF and g1 then
for x=1,#l+1 do
if pz(Z,f,x,eE)then
local k=l[x]and#l[x]or 0
local h,m=bA+k*bl+(x==1 and 8 or bl//2-18),c3-x*hc+hc//2-18
if x==#l+1 then h,m=bA-46>4 and bA-46 or 6,N(pd,c3-#l*hc-38)elseif x==1 then h=L(438,h)end
s.paper(h,m,36,36);t:rect(h,m,36,36);t:rect(h+1,m+1,34,34);s.fill(h+9,m+16,18,4);s.fill(h+16,m+9,4,18)
s.hit(h,m,36,36,function()bq.add,bq.up,bq.pick=x,nil,false end)end
end
end
local cm=a.said
if f.cap==0 then
local x=bq.add
if x and aF and pz(Z,f,x,eE)then
s.bold(16,454,x==#l+1 and d(-1498)or x==1 and d(-1499)or d(-1500)..x,20)
cI(d(-1501),481,2)s.btn(8,530,464,54,d(-1502)..a.money(r_(c,f,x)),function()
if vT(c,j,x)then bq.f,bq.c,bq.add=x,#jD(c,j).r[x],nil end
end,true)elseif bq.pick and aF then
local B=0
for C,D in ipairs(a.Biz.rooms(c,j)or{})do
local h,m=8+B%3*156,454+B//3*40
if m<650 then
du(t,h,m,152,38,D[2],D[3],function()if D[4]()then
local kZ=hX(c,j)
kZ.r[bq.f]=kZ.r[bq.f]:sub(1,bq.c-1)..D[1]..kZ.r[bq.f]:sub(bq.c+1)aP.forget();bq.pick=false
end
end)B=B+1
end
end
du(t,8+B%3*156,454+B//3*40,152,38,d(-1021),nil,function()bq.pick=false end)else
local cz=l[bq.f]:sub(bq.c,bq.c)local ah,at=nI(cz)
s.bold(16,454,ah..(#l>1 and d(-1503)..bq.f or''),20)cI(at,481,2)if cz=='e'and aF then s.btn(8,530,464,54,d(-1504),function()bq.pick=true end,true)elseif a.Hall then a.Hall.panel(c,j,f,g,530)end
end
if cm then cI(cm,656,2)end
return
end
if bq.pick and aF then
local B=0
for C,v in ipairs(vt)do
if g1 or not v[7]then
local h,m=8+B%3*156,454+B//3*40
du(t,h,m,152,38,a.T(v[2]),a.money(v[3]*Q),function()if FK(c,j,bq.f,bq.c,v[1])then bq.pick=false end end,l[bq.f]:sub(bq.c,bq.c)==v[1])
B=B+1
end
end
du(t,8+B%3*156,454+B//3*40,152,38,d(-1021),nil,function()bq.pick=false end)if cm then cI(cm,656,2)end
return
end
local R={}for C,aC in ipairs(vG)do
local bZ=ck(Z,aC[1])if bZ or aQ and not(aC[5]and a.year()<aC[5])then R[#R+1]=aC end
end
local bY=aQ and 464//(#R+1)or 93
for k,aC in ipairs(R)do
local h=8+(k-1)*bY
local bZ=ck(Z,aC[1])du(t,h,454,bY-3,40,a.T(aC[6]),not bZ and a.money(aC[3]*Q)or nil,function()bq.up,bq.add,bq.sell=aC[1],nil,nil end,bq.up==aC[1])if bZ then s.fill(h+6,481,30,4);s.text(h+42,474,d(-1505),14)end
end
if aQ then du(t,8+#R*bY,454,bY-3,40,d(-1506),nil,function()bq.up,bq.add,bq.sell='own',nil,nil end,bq.up=='own')end
local m=502
local x=bq.add
if x and aF and pz(Z,f,x)then
s.bold(16,m,x==#l+1 and d(-1498)or x==1 and d(-1499)or d(-1507)..x,20)
cI(d(-1508),m+27,2)s.btn(8,m+76,464,54,d(-1509)..a.money(r_(c,f,x)),function()
if vT(c,j,x)then bq.f,bq.c,bq.add=x,#jD(c,j).r[x],nil end
end,true)elseif bq.up=='own'and aQ then
local cB,fU=h5(c,j),not aF and d(-931)or nil
s.bold(16,m,zC(c,j,Z),18)if f.cap<=8 then
local a7=Ax(c,j,Z,2)
local function hI(a8)return function()if fU then a.note(fU)else a8()end end end
du(t,8,m+24,152,40,d(-1510),nil,hI(function()GB(c,j)end),cB)du(t,164,m+24,152,40,d(-1511),a.money(Ax(c,j,Z,1))..d(-1512),hI(function()Ac(c,j,1)end),not cB and Z.m==1)
du(t,320,m+24,152,40,d(-1513),a7>0 and a.money(a7)..d(-1512)or d(-1514),hI(function()if a7>0 then Ac(c,j,2)else a.note(d(-1515))end
end),not cB and Z.m~=1 and xU(Z.r)>0)else cI(a.F(d(-1516),w.numOf(g),f.cap),m+24,2)end
if cB then
local b=a.st.hero
b.staff=b.staff or{}for k,r in ipairs{{'c',d(-1517),60},{'m',d(-1518),50}}do
local aA=E.pay(c,1)*r[3]//100
du(t,8+(k-1)*232,m+70,228,42,r[2],b.staff[r[1]]and d(-1519)..a.money(aA)..d(-1512)or d(-1520)..a.money(aA)..d(-1512),function()b.staff[r[1]]=not b.staff[r[1]]or nil;a.note(b.staff[r[1]]and d(-1521)or d(-1522))end,b.staff[r[1]])
end
end
local K=w.price(c,j)*4//5
if a.Hall.razing(c,j)then cI(a.F(d(-1523),c.rz[j][1]),m+116,2);return end
s.btn(8,m+118,112,48,d(-1524),function()if a2<10 then s.go('repair',{t=i.t,i=j})else a.note(d(-1525))end end)
s.btn(124,m+118,112,48,d(-1526),function()if a.Hall.canRaze(c,f,g,j)then s.go('hall_raze',{t=i.t,i=j})else a.note(d(-1527))end
end)s.btn(240,m+118,232,48,d(-1528)..a.money(K),function()
if fU then a.note(fU);return end
s.ask(d(-1529),a.money(K),d(-823),function()local ac,aj=T.run(T.by[cB and'sell_home'or'sell'],nil,not cB and j or nil)if ac then bq={};s.back()end
return not ac and aj or nil
end)end)
elseif bq.up then
local aC=kt[bq.up]s.bold(16,m,Aa(aC,c),20)cI(a.cap(a.T(aC[4]))..(aC[5]and a.year()<aC[5]and d(-1530)..aC[5]..d(-1531)or'')..'.',m+27,2)if ck(Z,aC[1])then s.text(16,m+90,d(-1532),18)
elseif aF then s.btn(8,m+76,464,54,d(-1533)..a.money(aC[3]*Q),function()Cu(c,j,aC[1])end,true)end
else
local M=l[bq.f]:sub(bq.c,bq.c)local v=iv[M]local p=t4(Z,bq.f,bq.c)s.bold(16,m,Ft(M)..(v and', '..a.T(vs[p])or'')..(#l>1 and d(-1503)..bq.f or''),20)
if v and aF then
for k=1,3 do
du(t,8+(k-1)*156,m+24,152,36,a.cap(a.T(vs[k])),k>p and a.money(v[3]*Q*(pe[k]-pe[p])//100)or nil,function()FJ(c,j,bq.f,bq.c,k)end,k==p)end
cI(a.cap(a.T(v[4]))..'.',m+62,1)m=m+10
else cI(v and a.cap(a.T(v[4]))..'.'or d(-1471),m+27,2)end
if aF then
local v6=M=='w'and h5(c,j)s.btn(8,m+76,v6 and 228 or 464,54,v and d(-1534)or d(-1504),function()bq.pick=true end,true)if v6 then s.btn(244,m+76,228,54,d(-1535),function()C_(c,j)end)end
end
end
local hY=bq.up=='own'and aQ and 676 or 646
if cm then cI(cm,hY-4,2)elseif not aQ then s.text(16,hY,d(-1536),16)elseif not aF then s.text(16,hY,d(-1537),16)
else
local jn=h_(c,j,h5(c,j))local n=jn>0 and d(-1538)..a.money(jn)..d(-1539)or g1 and d(-1540)or d(-1541)
s.text(16,hY,n,16)end
end
as.house=function(i)return{{'img',0,function(t)bc(t,i)end}}end
s.heavy.house=function()local i=s.stack[#s.stack][2]local q=a.st
local c=q and i and q.towns[i.t]if not c then return end
local f,g=w.at(c,i.i)if not f or not iu:index(f.id)or w.condOf(g)==0 then return end
local Z=jD(c,i.i)if d4 and d4.key==oL(c,i.i,Z,w.condOf(g))then return end
return function()wQ(c,i.i,Z)end,d(-1542)end
a.on('begin',function()d4=nil;bq={}end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local A=a.month()if b.dacha==a.year()and A>=6 and A<=8 then E.fx({mood=5,health=1})end
local x=b.staff
if not(x and(x.c or x.m))then return end
local ab=b.home
local c=ab and q.towns[ab.town]if not c or not ab.own then b.staff=nil;return a.note(d(-1543))end
for f,r in pairs{c=60,m=50}do
if x[f]then
local aA=E.pay(c,1)*r//100
if b.cash<aA then x[f]=nil;a.note(d(-1544))else a.pay('hero',{c.id,'folk'},aA,'staff')end
end
end
end)a.on('night',function()
local b=a.st and a.st.hero
local x=b and b.staff
if not x or b.dead or not b.home or b.town~=b.home.town then return end
if x.c and b.food<75 then E.fx({food=75-b.food,mood=1})end
if x.m then E.fx({clean=100-b.clean,energy=5})end
end)end

end}
