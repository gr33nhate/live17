return{function()
do
local a=Sim
local d,af,J,w,E,T,s,_=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local as=s.screens
local function k6(i,j,h,aG,al)local F={}aG=aG or i.mins
al=al or T.costOf(i,E.town(),j or 0)if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if aG>0 then F[#F+1]=a.span(aG)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function eF(i,j,h,aT,eW,et)if type(i)=='string'then i=T.by[i]end
local aj=T.can(i,j,h)local function dl()local ac=T.run(i,j,h)
if ac and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif ac then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif et then et()end
end
end
local dj=i.sure and function()s.ask(a.T(i.name)..'?',eW or k6(i,j,h)or'',d(-787),dl)end or dl
return{'b',aT or a.T(i.name),dj,eW or k6(i,j,h),aj}end
s.action=eF
function s.moneyRow(i,j)if type(i)=='string'then i=T.by[i]end
local b=a.st.hero
local ea=i.id=='put'and b.cash or b.bank
return{'b',a.T(i.name),function()s.sum(a.T(i.name),(i.id=='put'and d(-788)or d(-789))..a.money(ea),ea,a.T(i.name),function(k)
local ac,aj=T.run(i,j,k)return not ac and aj or nil
end)end,a.money(ea),ea<=0 and(i.id=='put'and d(-790)or d(-791))or T.can(i,j,1)}end
local function yl(e,M,al,z,h,I)
if not a.Money then return end
local b=a.st.hero
local k=al-a.Money.own(M,al)b.cash=b.cash+k
local aj=T.can(T.by[z],nil,h)b.cash=b.cash-k
if not aj then e[#e+1]=a.Money.creditRow(M,al,function()return T.run(T.by[z],nil,h)and true or false end,I)end
end
local function DN(c,cK)local bH,F={},{}for C,j in ipairs(w.find(c,cK))do
local M=w.kindOf(c.plots[j])if not bH[M]then bH[M]=true;F[#F+1]=j end
end
return F
end
local function jw(t,ka,kb,n)local function _(R)local F={}
for f=1,#R,2 do F[f]=ka+R[f]*n//100;F[f+1]=kb+R[f+1]*n//100 end
return F
end
local function jz(R,e6)t:polygon(_(R),{fill=true,color=e6 and 0 or nil})end
local function pJ(h,m,l,e6)t:circle(ka+h*n//100,kb+m*n//100,l*n//100,{fill=true,color=e6 and 0 or nil})end
pJ(374,72,32)jz({240,150,440,250,240,350,40,250})t:polygon(_({40,257,240,357,240,388,40,288}),{})for f=1,2 do local v=f*10;t:line(ka+40*n//100,kb+(257+v)*n//100,ka+240*n//100,kb+(357+v)*n//100)end
jz({240,357,440,257,440,288,240,388})local function tH(cw,bC,O,lF,l,k_,uo)
jz({cw,bC-7,l+8,k_+3,O-8,lF+3},true)jz({cw,bC,l,k_,O,lF})local dn=bC+uo
local function bv(bA,bG,c)return bA+(cw-bA)*(100-c)//100,bG+(bC-bG)*(100-c)//100 end
local b4,cg=bv(O,lF,uo*100//(lF-bC))local ba,a7=bv(l,k_,uo*100//(k_-bC))local r=ba-b4
jz({cw,bC+6,ba-5,a7,b4+r*78//100,dn+9,b4+r*60//100,dn-4,b4+r*42//100,dn+12,b4+r*24//100,dn-2,b4+5,cg},true)end
tH(210,56,96,228,326,222,56)tH(126,128,60,254,198,244,34)tH(320,112,246,240,412,250,40)local a6={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for f=1,#a6-5,3 do
local bA,bG,rg,bj,aE,oU=a6[f],a6[f+1],a6[f+2],a6[f+3],a6[f+4],a6[f+5]local b0,b5=bj-bA,aE-bG
local k=math.max(1,math.floor(math.sqrt(b0*b0+b5*b5)))local cw,bC=-b5*100//k,b0*100//k
jz({bA+cw*rg//200,bG+bC*rg//200,bj+cw*oU//200,aE+bC*oU//200,bj-cw*oU//200,aE-bC*oU//200,bA-cw*rg//200,bG-bC*rg//200},true)
pJ(bj,aE,oU//2,true)end
local function mF(bb,aI,b)local function eq(u)local c=b//3
local ao={bb,aI-b-u}local fm={}for j=1,3 do
local m=aI-b+j*c-c//5
local iD=b*(4+j*5)//40
fm[#fm+1]={iD+u,m+u}if j<3 then fm[#fm+1]={iD*5//10+u,m-c//6+u}end
end
for C,p in ipairs(fm)do ao[#ao+1]=bb+p[1];ao[#ao+1]=p[2]end
for j=#fm,1,-1 do ao[#ao+1]=bb-fm[j][1];ao[#ao+1]=fm[j][2]end
return ao
end
jz(eq(5),true)jz({bb-7,aI-8,bb+7,aI-8,bb+7,aI+12,bb-7,aI+12},true)jz(eq(0))jz({bb-3,aI-8,bb+3,aI-8,bb+3,aI+8,bb-3,aI+8})
end
mF(118,266,78);mF(170,298,52);mF(362,264,70);mF(318,302,44)end
as.start=function()local e={{'img',424,function(t,h,m,r)jw(t,240-240*98//100,m-36,98)s.mid(0,480,m+358,'LIFE 17',44,true)s.mid(0,480,m+401,d(-792),20)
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
local e,kY={{'h',ah}},{}for C,i in ipairs(T.list)do
if i.cat==ej and T.shown(i)then
if not i.tag then
if i.id~='letter'then e[#e+1]=eF(i)end
elseif i.id=='put'or i.id=='take'then
if w.has(c,i.tag)then
local b=a.st.hero
e[#e+1]=s.moneyRow(i,nil)else kY[#kY+1]=i end
elseif i.id=='letter'then
if not w.has(c,i.tag)then kY[#kY+1]=i end
else
local ad=DN(c,i.tag)for C,j in ipairs(ad)do e[#e+1]=eF(i,j,nil,a.T(w.at(c,j).name)..': '..a.T(i.name))end
if#ad==0 then kY[#kY+1]=i end
end
end
end
if#kY>0 then
e[#e+1]={'gap',8}
e[#e+1]={'t',d(-800)}for C,i in ipairs(kY)do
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
local ar=w.rooms(c,b.home)local di
for M=1,5 do
local j=ar[af.list[M].id]if j then
if not di then e[#e+1]={'t',d(-817)};di=true end
e[#e+1]=eF('rent',nil,j,a.T(w.at(c,j).name),a.money(w.rentAt(c,j))..d(-818))end
end
for M=1,5 do
local j=ar[af.list[M].id]if j and af.list[M].cap>8 then
if di~=2 then e[#e+1]={'t',d(-819)};di=2 end
local aJ={'g'}for k=2,4 do aJ[#aJ+1]={a.F(d(-820),k,a.money(T.flatPrice(c,j,k))),function()s.go('flat',{t=c.id,i=j,n=k})end}end
e[#e+1]={'s',a.T(w.at(c,j).name)}e[#e+1]=aJ
end
end
if ab and ab.flat and ab.town==c.id then
e[#e+1]={'b',d(-821),function()s.ask(d(-822),a.money(T.flatPrice(c,ab.plot,ab.flat)*4//5),d(-823),function()return a.F(d(-824),a.money(T.sellFlat(b)))end)end,a.money(T.flatPrice(c,ab.plot,ab.flat)*4//5)}
end
if not di then e[#e+1]={'t',d(-825)}end
if ab and(ab.rent or ab.kin)then e[#e+1]=eF('leave_home',nil,nil,ab.town~=c.id and a.F(d(-826),w.name(q.towns[ab.town]))or nil)end
if ab and ab.town==c.id and ab.own then e[#e+1]=eF('sell_home',nil,nil,nil,a.money(a.px(af.cost((w.at(c,ab.plot))))*4//5))end
do
e[#e+1]={'gap',8}e[#e+1]={'t',(T.ownHome(c)or ab and ab.own)and d(-827)or d(-828)}
local f=af.list[af.by.hut]e[#e+1]={'b',d(-829),function()s.go('project',{t=c.id,home=true,who='hero'})end,d(-830)..a.money(w.cost(c,f)*45//100+w.land(c)),w.scan(c).free==0 and d(-831)or nil}
end
return e
end
local P,dh=a.Map,a.TownArt
local rI={s={'0D0','0D0'},l={'0D1','0D1'},p={'0D2','0D2'},a={'0D3','0D3'},f={'0D4','0D4'},h={'0D5','0D5'},H={'0D6','0D6'},m={'0D7','0D7'}}local function hR(t,m,b)s.round(8,m,464,b,10,2)end
local function aM(t,h,m,r,b,aT,a8,g3)s.btn(h,m,r,b,aT,a8,g3)end
as.layers=function()local cY={d(-840),d(-841),d(-842),d(-843)}local e={{'h',d(-844)}}
e[#e+1]={'b',d(-845),s.link('compare')}for f=1,4 do e[#e+1]={'b',(P.on[f]and'[x]  'or'[  ]  ')..cY[f],function()P.toggle(f)end}end
return e
end
function s.mapAt(c,bn)P.sel=c.cells[bn and w.wardOf(bn)or 1]P.center,P.big=P.sel,false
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
local bo=E.town()P.pin=bo.cells[1]P.center=P.center or P.pin
local wl
local function jw(t)wl(t)
P.draw(t)s.hit(0,82,480,494,function(h,m)local j=P.hexAt(h,m)if not j then return end
P.sel=j
if P.big then P.big=false;P.center=j end
end)local fm={{function(h,m)P.pic(t,'flag',h,m)end,s.link('spots')},{function(h,m)P.pic(t,'layers',h,m)end,s.link('layers')},
{function(h,m)t:rect(h-10,m-1,21,3,{fill=true});t:rect(h-1,m-10,3,21,{fill=true})end,function()if P.big then P.big=false;P.center=P.sel or P.pin;return end
local z=J.owner(P.sel or P.pin)if z==bo.id then s.openWard(w.wardAt(bo,P.sel or P.pin))elseif z then a.note(d(-851))
else a.note(d(-852))end
end},{function(h,m)t:rect(h-10,m-1,21,3,{fill=true})end,function()P.big=true end},{function(h,m)P.pic(t,'aim',h,m)end,function()P.big=false;P.center=P.pin;P.sel=nil end}}
for f,e in ipairs(fm)do
local a7=327+49*(f-1)s.paper(422,a7,52,45);s.round(422,a7,51,44)e[1](448,a7+22)s.hit(422,a7,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for j=1,3 do s.fill(427+j*9,313-j*8,6,j*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function wl(t)local dR=P.sel or P.pin
local z=J.owner(dR)s.paper(0,577,480,128)hR(t,582,118)if a.said then
local cH=s.wrap(a.said,17,440)for f=1,math.min(#cH,5)do s.text(20,588+(f-1)*21,cH[f],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local c=q.towns[z]local bF=w.pop(c)P.pic(t,bF<200 and'hut'or'place',42,640)t:rect(76,592,1,98,{fill=true})s.bold(88,590,w.name(c),22)s.text(88,620,a.F(d(-853),w.class(c),bF),17)if z==bo.id then
local v=w.wardAt(c,dR)s.text(88,644,d(-854),17)s.text(88,666,a.Civic.ward(c,v),16)aM(t,316,596,146,90,d(-855),function()s.openWard(v)end,true)else
local aG=J.reach(bo.id)[z]s.text(88,644,aG and a.F(d(-856),a.span(aG))or d(-857),17)
local aT=a.Civic.ward(c,w.wardAt(c,dR))s.text(88,666,aT..(w.rail(c)and d(-858)or''),16)aM(t,316,596,146,90,d(-859),function()s.go('trip',z)end,true)end
else
local o=J.raw(dR)P.pic(t,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
t:rect(76,592,1,98,{fill=true})s.bold(88,590,a.T(rI[o]),22)s.text(88,620,d(-860),17)s.text(88,644,d(-861),16)end
end
return{{'img',0,jw}}
end
local dR,hJ,qE
local function y5()dR,hJ,qE=nil,1,nil end
a.on('begin',y5)a.on('load',y5)local function zF(c)if qE~=c.id or not c.cells[hJ]then dR,hJ,qE=nil,1,c.id end
end
function s.openWard(v,bn)
local c=E.town()if not c.cells[v]then return end
dR,hJ,qE=bn,v,c.id
s.home('place')end
local A9={townhall=1,station=1,hospital=1,market=1,church=1}local AE={[0]={'0DU','0DU'},{'0DV','0DV'},{'0DW','0DW'},{'0DW','0DW'},{'0DX','0DX'},{'0DX','0DX'},
{'0DY','0DY'},{'0DY','0DY'},{'0DZ','0DZ'},{'0DZ','0DZ'},{'0Da','0Da'}}local function ss(g)local o=w.condOf(g);return a.F(d(-869),o,a.T(AE[o]))end
local Bl=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local function Fv(c,j,f)local b=a.hash(c.id,j,77,a.st.seed or 0)local bG=a.st.y0
local kD=bG-15-b%50
local C4=kD+4+b//7%math.max(1,bG-kD-5)
local aw={n=1+b//13%12,s=1+b//31%16}local k,y=_.pairs(aw)local eD={kD,a.T(k),a.T(y),a.lower(a.T(f.name)),C4}local function ez(I,lW)local R=Bl:get(I);return a.F(a.T(R[1+b//lW%#R]),table.unpack(eD))end
local ej=(f.cat=='home'or f.cat=='prod'or f.cat=='trade')and f.cat or'other'
local n=ez(ej,3)..' '..ez((ej=='prod'or ej=='trade')and b%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(c)if i and b%2==0 then n=ez(ej,3)..' '..a.F(d(-901),i)end
return n..' '..ez('left',11)end
local function yC(c,j)local b=a.st.hero
local f,g=w.at(c,j)if not f and g~=0 then return d(-902),d(-903)end
if not f then return d(-904),a.F(d(-905),a.money(w.land(c)))end
local dJ,a2=w.stageOf(g),w.condOf(g)if a2==0 then return d(-906)..a.lower(a.T(f.name)),d(-907)end
local n
if dJ==1 and a.Hall and a.Hall.selfSite(c,j)then n=d(-908)elseif dJ==1 then n=a.F(d(-909),w.numOf(g))elseif dJ==2 then n=d(-910)..ss(g)
elseif f.cap>0 then n=a.F(d(-911),w.numOf(g),f.cap)..ss(g)else n=a.F(d(-912),w.staff(c,j),f.jobs)..ss(g)end
local aQ=w.ownerOf(g)if aQ==2 then n=n..d(-913)elseif aQ==1 then n=n..d(-914)end
if b.home and b.home.town==c.id and b.home.plot==j then n=n..d(-915)end
if b.job and b.job.town==c.id and b.job.plot==j then n=n..d(-916)end
return a.T(f.name),n
end
as.place=function()local q,b,c=a.st,a.st.hero,E.town()
local qp=#c.cells
zF(c)if dR and w.wardOf(dR)~=hJ then dR=nil end
local function jw(t)local k,h=qp+1,8
for v=1,k do
local dU=(464-(k-1)*6)//k
if qp==4 then dU=v==1 and 68 or v==k and 78 or 98 end
local aT=v<=qp and a.Civic.ward(c,v)or d(-917)
s.btn(h,88,dU,33,aT,v<=qp and function()hJ=v;dR=nil end or s.link('city'),false,v==hJ)h=h+dU+6
end
local o=dh.draw(t,c,hJ)s.hit(0,126,480,404,function(h,m)local p=dh.touch(h,m)dR=p and(hJ-1)*36+p or nil
end)local bH={}for p=1,36 do
local j=(hJ-1)*36+p
local f=w.at(c,j)if f and w.isOpen(c,j)then
local b1=b.home and b.home.town==c.id and b.home.plot==j and d(-918)or b.job and b.job.town==c.id and b.job.plot==j and d(-919)if b1 then dh.label(t,p,b1,true)elseif A9[f.id]and not bH[f.id]and j~=dR then bH[f.id]=true;dh.label(t,p,a.T(f.name))end
end
end
if dR then dh.pick(t,dR-(hJ-1)*36)end
s.paper(0,528,480,177)if a.said then
hR(t,534,166)local cH=s.wrap(a.said,17,440)for f=1,math.min(#cH,7)do s.text(20,542+(f-1)*21,cH[f],17)end
s.hit(8,534,464,166,function()end)return
end
if dR then
local ah,ay=yC(c,dR)s.bold(16,536,ah,22)local cH=s.wrap(ay,17,448)for f=1,math.min(#cH,3)do s.text(16,566+(f-1)*21,cH[f],17)end
local f,g=w.at(c,dR)local ad=dR
local cq=f and w.isOpen(c,dR)aM(t,12,644,224,52,cq and d(-920)or d(-921),function()s.go('spot',ad)end,true)
if cq and f.jobs>0 then aM(t,244,644,224,52,d(-922),s.link('work'))elseif cq and f.cap>0 then aM(t,244,644,224,52,d(-923),s.link('home'))elseif not f or w.condOf(g)==0 then aM(t,244,644,224,52,d(-924),function()s.go('spot',ad)end)end
else
s.bold(16,536,w.name(c)..', '..w.class(c),22)s.text(16,566,J.natName(J.natOf(c))..(c.cap and d(-925)or'')..a.F(d(-926),w.pop(c)),17)s.text(16,590,d(-927),16)
aM(t,12,644,224,52,d(-805),s.link('home'),true)aM(t,244,644,224,52,d(-919),s.link('work'))end
end
return{{'img',0,jw}}end
s.heavy.place=function()local c=E.town()zF(c)if dh.stale(c,hJ)then return function()dh.ready(c,hJ)end,d(-928)end
end
local function sB(e,c,j)local b=a.st.hero
local f,g=w.at(c,j)local gU=function()end
if not f or w.condOf(g)==0 or w.stageOf(g)==2 and w.ownerOf(g)~=2 then
do
local h1=af.list[af.by.hut]e[#e+1]={'b',d(-929),function()s.go('project',{t=c.id,at=j,home=true,who='hero'})end,
d(-830)..a.money(w.cost(c,h1)*45//100+(w.ownerOf(g)==2 and 0 or w.land(c))+(f and a.Hall.razeCost(c,f)or 0)),b.town~=c.id and d(-930)or nil}if f then e[#e+1]={'s',a.F(d(-931),a.money(a.Hall.razeCost(c,f)))}end
end
if not f and w.ownerOf(g)==2 then
local K=w.land(c)*4//5
e[#e+1]={'b',d(-932),function()s.go('biz_open',{at=j})end}e[#e+1]={'b',d(-933),function()s.ask(d(-934),a.money(K),d(-823),function()
if c.gov<K then return d(-935)end
a.pay({c.id,'gov'},'hero',K,'sale');c.plots[j]=0;w.touch(c);s.back()return a.F(d(-936),a.money(K))
end)end,a.money(K),b.town~=c.id and d(-930)or nil}end
return
end
local aQ=w.ownerOf(g)local cA=b.home and b.home.town==c.id and b.home.plot==j
if aQ==2 then
e[#e+1]={'r',d(-937),cA and d(-938)or a.money(w.yield(c,j))..d(-818)}
if not cA then e[#e+1]=eF('sell',nil,j,nil,a.money(w.price(c,j)*4//5))end
if f.cap>0 and not cA and w.isOpen(c,j)then e[#e+1]=eF('move_in',nil,j)end
elseif aQ==0 and w.stageOf(g)~=1 then
e[#e+1]={'r',d(-939),a.money(w.price(c,j))}
local aL=a.Life and a.Life.why(c,j)if aL and#aL>0 then e[#e+1]={'s',a.F(d(-940),table.concat(aL,', '))}end
if f.cap>0 and w.isOpen(c,j)then
e[#e+1]=eF('rent',nil,j,d(-941),a.money(w.rentAt(c,j))..d(-818))
end
if f.cap>0 and f.cap<=8 and w.numOf(g)==0 and w.isOpen(c,j)then e[#e+1]=eF('buy_home',nil,j,d(-942),a.money(w.price(c,j)))yl(e,'h',w.price(c,j),'buy_home',j,c.id*1000+j)else e[#e+1]=eF('buy',nil,j,nil,a.money(w.price(c,j)));yl(e,'b',w.price(c,j),'buy',j,c.id*1000+j)end
end
end
as.spot=function(j)local q,b,c=a.st,a.st.hero,E.town()local ah,ay=yC(c,j)local e={{'h',ah},{'t',a.Civic.ward(c,w.wardOf(j))..'. '..ay}}local f,g=w.at(c,j)if f and w.condOf(g)==0 then e[#e+1]={'note',Fv(c,j,f)}end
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
for C,x in ipairs(E.vacancies(c))do
if x.plot==j then e[#e+1]=eF('apply',nil,x,d(-943)..a.Work.title(c,j,x.tier),a.money(a.Work.weekPay(b,{town=c.id,plot=j,tier=x.tier}))..d(-818))end
end
end
sB(e,c,j)for C,a8 in ipairs(s.spotMore)do a8(e,c,j)end
if#e==k then e[#e+1]={'s',d(-944)}end
e[#e+1]={'b',d(-945),function()s.openWard(w.wardOf(j),j)end}
return e
end
local u2={{'home',{'0ER','0ER'}},{'prod',{'0Eo','0Eo'}},{'trade',{'043','043'}},{'fun',{'0Ep','0Ep'}},{'care',{'0Eq','0Eq'}},{'civic',{'0Er','0Er'}},{'idle',{'0Es','0Es'}},{'land',{'0Et','0Et'}}}
local function wo(c,j)local f,g=w.at(c,j)if not f then return'land'end
if w.stageOf(g)==2 then return'idle'end
return f.cat
end
as.city=function()local q,c=a.st,E.town()local o=w.scan(c)local r,u,B=w.labour(c)local e={{'h',w.name(c)..', '..w.class(c)},
{'r',d(-952),a.F(d(-953),o.res,o.cap-o.res)},{'r',d(-919),a.F(d(-954),B,r)},{'r',d(-955),tostring(r-u)},
{'r',d(-956),J.natName(J.natOf(c))..(c.cap and d(-925)or'')},{'r',d(-957),a.money(c.gov)},{'gap',6},{'t',d(-958)}}
table.insert(e,7,{'b',d(-959),function()s.go('local_history',c.id)end})local k={}for j=1,#c.plots do local ej=wo(c,j);k[ej]=(k[ej]or 0)+1 end
for C,ej in ipairs(u2)do
if k[ej[1]]then e[#e+1]={'b',a.T(ej[2]),function()s.go('list',ej[1])end,tostring(k[ej[1]])}end
end
if w.rail(c)then e[#e+1]={'s',d(-960)}end
return e
end
as.list=function(ej)local c=E.town()local bP
for C,o in ipairs(u2)do if o[1]==ej then bP=a.T(o[2])end end
local e={{'h',bP}}
local fJ
for j=1,#c.plots do
if wo(c,j)==ej then
local f,g=w.at(c,j)local v=w.wardOf(j)if v~=fJ then fJ=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(c,v)}end
local eW
if not f then eW=a.money(w.land(c))else
eW=w.condOf(g)..'/10'if w.stageOf(g)==0 then eW=eW..' · '..(f.cap>0 and w.numOf(g)..'/'..f.cap or w.staff(c,j)..'/'..f.jobs)end
local aQ=w.ownerOf(g)eW=eW..' · '..(aQ==2 and d(-961)or aQ==1 and d(-962)or a.money(w.price(c,j)))end
e[#e+1]={'b',f and(w.condOf(g)==0 and d(-906)..a.lower(a.T(f.name))or a.T(f.name))or d(-904),function()s.go('spot',j)end,eW}
end
end
return e
end
local lA=1
a.on('begin',function()lA=1 end)a.on('load',function()lA=1 end)as.hero=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(b)..', '..E.age(),24)local oJ=not b.home and d(-963)or b.home.town~=b.town and d(-964)
or b.home.own and d(-965)or b.home.kin and d(-966)or b.home.flat and d(-967)or d(-968)if b.job then oJ=oJ..' · '..a.money(a.Work.weekPay(b,b.job))..d(-969)
elseif b.mayor and q.civ and q.civ.of then oJ=oJ..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-969)end
s.text(h,m+38,s.wrap(oJ,18,380)[1]or'',18)if b.look and a.Face then
a.Face.draw(t,404,m-2,0.62,b.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local cY={d(-970),d(-971),d(-972),d(-973)}for f=1,4 do
local ba=8+(f-1)*117
s.btn(ba,m,113,40,cY[f],function()lA=f;s.page=1 end,false,lA==f)
end
end}}if lA==2 then
e[#e+1]={'r',d(-974),a.cap(a.T(af.edu[b.edu+1]))}e[#e+1]={'bar',d(-975),b.skill}e[#e+1]={'gap',8}for j=1,6 do
e[#e+1]={'bar',a.T(E.STATS[j][1]),(b.stats and b.stats[j]or 4)*10,b.stats and b.stats[j]or 4}
e[#e+1]={'s',a.T(E.STATS[j][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-976),s.link('rpg')}e[#e+1]={'b',d(-977),s.link('face')}return e
elseif lA==3 and as.family then
local y=as.family()for f=2,#y do e[#e+1]=y[f]end
return e
elseif lA==4 then
local y=as.fate()e[#e+1]={'b',d(-978),s.link('deeds')}for f=3,#y do e[#e+1]=y[f]end
if#y<3 then e[#e+1]={'t',d(-979)}end
return e
end
a.Dashboard.rows(e,b,c)return e
end
local AF={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local rz={{'0FK','0FK'},{'0FL','0FL'},{'0FM','0FM'},{'0FN','0FN'},{'0FO','0FO'}}
as.deals=function(cv)local e={{'h',d(-770)}}local mI={{'g',{d(-919),s.link('work')}},{'g',{d(-805),s.link('home')},{d(-985),s.link('people')}},{'g'},{'g',{d(-949),s.link('city')}},{'g'}}
for C,o in ipairs(T.CATS)do local t=mI[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for C,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=mI[AF[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cq=type(cv)=='number'and mI[cv]
if cq then e[1]={'h',a.T(rz[cv])};e[#e+1]=cq
else
e[#e+1]={'s',a.T(rz[1])};e[#e+1]=mI[1]local aJ={'g'}for k=2,#mI do if#mI[k]>1 then aJ[#aJ+1]={a.T(rz[k]),function()s.go('deals',k)end}end end
e[#e+1]={'s',d(-986)};e[#e+1]=aJ
end
local b=a.st.hero
local bx=E.rumour(E.town())if not cv and not E.post(b)and bx then e[#e+1]={'s',a.F(d(-987),w.name(bx))}end
return e
end
as.dead=function()
local b=a.st.hero
local v=b.dead
return{{'h',d(-988)},{'t',a.F(d(-989),v.age,a.T(E.CAUSE[v.cause]or E.CAUSE.ill),w.name(a.st.towns[v.town]))},
{'r',d(-974),a.T(af.edu[b.edu+1])},{'r',d(-990),tostring(b.shifts)},{'r',d(-991),a.money(b.cash+b.bank)},{'gap',10},{'b',d(-796),function()s.home('start')end}}
end
as.flat=function(i)local q,b=a.st,a.st.hero
local c=i and q.towns[i.t]local f=c and w.at(c,i.i)if not f or not w.roomAt(c,i.i)then return{{'h',d(-992)},{'t',d(-993)}}end
local K=T.flatPrice(c,i.i,i.n)local function nM()if b.cash<K then a.note(d(-994));return false end
T.sellFlat(b)a.pay('hero',{c.id,'biz'},K,'build')b.home={town=c.id,plot=i.i,flat=i.n}a.note(d(-995))
s.back()return true
end
local e={{'h',a.F(d(-996),i.n)},{'t',a.T(f.name)..', '..w.name(c)..a.F(d(-997),w.condOf(c.plots[i.i]))},{'r',d(-939),a.money(K)},
{'r',d(-998),a.money(T.flatFee(c,i.i,i.n))..d(-818)},{'s',d(-999)}}
local aJ={'g'}for k=2,4 do aJ[#aJ+1]={a.F(d(-1000),k),function()i.n=k end,i.n==k}end
e[#e+1]=aJ
local de=b.town~=c.id and d(-930)or b.home and b.home.own and d(-1001)or nil
e[#e+1]={'b',a.F(d(-1002),a.money(K)),nM,nil,de or b.cash<K and d(-994)or nil}if a.Money and not de then e[#e+1]=a.Money.creditRow('h',K,nM)end
return e
end
end
do
local a=Sim
local d,s,E,dq,_=a.L,a.U,a.Hero,a.Face,a.People
local as=s.screens
local V=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for C,k in ipairs{'creator','letter','face','world','code','origin'}do s.bare[k]=true;s.plain[k]=true end
local t
local function dV(n)s.bold(16,12,n,24);t:line(0,50,480,50);t:line(0,51,480,51)end
local function cd(h,m,r,b,aT,a8,g3)s.btn(h,m,r-2,b-3,aT,a8,g3)end
local function hR(h,m,r,b,a8)s.round(h,m,r,b);if a8 then s.hit(h,m,r,b,a8)end end
local function bc(a8)return{{'img',10,function(sk)t=sk;a8()end}}end
local function ip(h,m,r,b,bi,a8)s.round(h,m,r-2,b-3);s.foot(h,m,r-2,b-3);s.chevron(h+r//2,m+b//2-1,bi);s.hit(h,m,r,b,a8)end
local function iP(...)s.scale(...)end
local function y8(g)g.n,g.s,g.name=dq.dice(12),dq.dice(16),nil end
function U.reroll()
local g={sex=dq.dice(2),stats={2,2,2,2,2,2}}g.age=16+math.min(dq.dice(40),dq.dice(40))y8(g)for C=1,E.POINTS-12 do
local f=dq.dice(6)while g.stats[f]>=E.TOP do f=f%6+1 end
g.stats[f]=g.stats[f]+1
end
g.look=dq.random(g.sex)U.p=g
return g
end
local function c6(g)local n=g.stats;return E.POINTS-(n[1]+n[2]+n[3]+n[4]+n[5]+n[6])end
local function dp(k)if not a.ru then return k..(k==1 and' year'or' years')end
local v,sx=k%10,k%100
return k..((v==1 and sx~=11)and' год'or(v>=2 and v<=4 and(sx<12 or sx>14))and' года'or' лет')
end
a.years=dp
as.creator=function()local g=U.p or U.reroll()return bc(function()local bi=c6(g)dV(d(-769))hR(8,66,464,114)dq.draw(t,18,70,0.95,g.look,g.age)s.bold(130,74,E.name(g),22)s.text(130,104,(g.sex==1 and d(-1003)or d(-1004))..' · '..dp(g.age),18)
cd(130,132,165,44,d(-1005),function()U.edit=E.name(g);U.lat=not a.ru;U.cap=false;s.go('letter')end)cd(300,132,164,44,d(-977),s.link('face'))s.hit(12,68,112,108,s.link('face'))cd(8,186,148,48,d(-1006),U.reroll)
cd(160,186,148,48,d(-1007),function()g.sex=3-g.sex;g.look=dq.random(g.sex);if not g.name then y8(g)end end)cd(312,186,78,48,d(-1008),function()g.age=V(g.age-1,17,65)end)cd(394,186,78,48,d(-1009),function()g.age=V(g.age+1,17,65)end)
for j=1,6 do
local m=246+(j-1)*66
s.bold(14,m+6,a.T(E.STATS[j][1]),20)s.bold(186,m+5,tostring(g.stats[j]),22)local aL=a.T(E.STATS[j][2])if s.width(aL,16)<=204 then s.text(14,m+32,aL,16)else for f,aJ in ipairs(s.wrap(aL,14,204))do if f<=2 then s.text(14,m+30+(f-1)*16,aJ,14)end end end
cd(224,m,60,56,'-',function()g.stats[j]=math.max(1,g.stats[j]-1)end)for f=1,E.TOP do local h=278+f*15;if f<=g.stats[j]then s.fill(h,m+18,9,20)else t:rect(h,m+18,9,20)end end
cd(410,m,60,56,'+',function()if bi<=0 then a.note(d(-1010))
elseif g.stats[j]<E.TOP then g.stats[j]=g.stats[j]+1
else a.note(d(-1011))end
end)end
if a.said then
s.paper(8,644,464,64);t:rect(8,644,464,64);s.fill(8,644,5,64)
for f,ay in ipairs(s.wrap(a.said,18,440))do if f<=2 then s.text(22,650+(f-1)*26,ay,18)end end
else
s.mid(0,480,650,d(-1012)..bi,21,true)s.mid(0,480,680,d(-1013),16)
end
cd(8,722,148,66,d(-772),function()s.back()end)cd(164,722,308,66,d(-1014),function()if bi>0 and not g.warned then g.warned=true;a.note(d(-1015));return end
s.go('world')end,true)end)end
as.letter=function()return bc(function()dV(d(-1016))hR(10,74,460,66)s.mid(10,460,94,U.edit..'_',24,true)local ec=U.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local co=U.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local vX=U.cap and co or ec
local b2=U.lat and 1 or 2
local function aa(eZ)local C,dX=U.edit:gsub('[^\128-\191]','')if dX<24 then U.edit=U.edit..eZ;U.cap=(eZ==' 'or eZ=='-')end
end
for B=1,#vX//b2 do
local eZ=vX:sub(1+(B-1)*b2,B*b2)cd(6+((B-1)%7)*67,156+(B-1)//7*68,66,66,eZ,function()aa(eZ)end)end
cd(8,510,102,60,U.lat and'АБВ'or'ABC',function()U.lat=not U.lat end)cd(114,510,96,60,U.cap and'abc'or'ABC',function()U.cap=not U.cap end)
cd(214,510,168,60,d(-1017),function()aa(' ')end)cd(386,510,86,60,'-',function()aa('-')end)cd(8,576,224,60,d(-1018),function()U.edit='';U.cap=true end)cd(238,576,234,60,d(-1019),function()U.edit=U.edit:gsub('[^\128-\191][\128-\191]*$','');if U.edit==''then U.cap=true end end)
cd(8,646,168,68,d(-1020),function()s.back()end)cd(182,646,290,68,d(-1021),function()local n=U.edit:match('^%s*(.-)%s*$')local g=U.who or U.p
if n~=''and g then g.name=n end
U.who=nil
s.back()end,true)end)end
as.face=function()local cA=a.st and a.st.hero and not U.p
local g=cA and a.st.hero or U.p
if not g then return{{'t',''}}end
return bc(function()local y=dq.parse(g.look)local bg=U.old and 70 or g.age or E.age()dV(d(-1022))t:rect(144,62,192,206);dq.draw(t,160,84,1.6,g.look,bg)cd(8,84,128,60,d(-1006),function()g.look=dq.random(g.sex or 1)end)
cd(344,84,128,60,U.old and d(-970)or d(-1023),function()U.old=not U.old end)for f,v in ipairs(dq.PARTS)do
local h,m=8+(f-1)%2*236,278+(f-1)//2*72
local function a7(k)y[f]=(y[f]-1+k)%v[2]+1;g.look=table.concat(y,'.')end
s.mid(h,228,m,a.T(v[1]),16)
ip(h,m+20,72,46,true,function()a7(-1)end)s.mid(h+72,84,m+33,y[f]..' / '..v[2],18,true)ip(h+156,m+20,72,46,false,function()a7(1)end)end
cd(8,724,464,64,d(-1021),function()U.old=nil;if cA then a.save()end;s.back()end,true)end)end
local AN={
{1925,{'0G0','0G0'}},{1945,{'0G1','0G1'}},{1970,{'0G2','0G2'}},
{9999,{'0G3','0G3'}},}local ks,me=1900,1960
local ru={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local function FW(h,m,r,b)t:rect(h,m,r,b);t:rect(h+3,m+3,r-6,b-6)
local H,f_=a.W.sizeOf(U.size),U.nations
local f=({0.55,0.75,0.95})[U.size]local bb,bp=h+r//2,m+b//2-6
local gJ,na=(r//2-14)*f,(b//2-18)*f
local function fL(i,Fb)local k=math.floor(i)%20
local l=(ru[k+1]+(ru[(k+1)%20+1]-ru[k+1])*(i-math.floor(i)))/100*Fb
local c=i*math.pi/10
return math.floor(bb+gJ*l*math.cos(c)+0.5),math.floor(bp+na*l*math.sin(c)+0.5)end
for u=1,3 do
local ao={}for i=0,20 do local aC,x=fL(i,1+(u-1)*4/gJ);ao[#ao+1],ao[#ao+2]=aC,x end
if u==1 then t:polyline(ao)else for i=u,19,2 do t:line(ao[i*2-1],ao[i*2],ao[i*2+1],ao[i*2+2])end end
end
if f_>1 then
for B=1,f_ do
local i=(B-0.5)*20/f_
for p=1,9,2 do
local aK,aZ=fL(i,0.1+p*0.09);local Gz,GE=fL(i,0.1+(p+1)*0.09)t:line(aK,aZ,Gz,GE)end
end
end
for c=1,H[3]do
local o=(c-1)%f_
local y=((c-1)//f_*0.618+0.21)%1
local aC,x=fL((o-0.5+0.15+y*0.7)*20/f_,0.3+0.55*((c*0.414+0.1)%1))
if c<=f_ then s.fill(aC-3,x-3,7,7);s.paper(aC-1,x-1,3,3)else s.fill(aC-1,x-1,3,3)end
end
local bS=H[1]*a.W.KM
local mr=math.floor(50*gJ*2/bS+0.5)s.fill(h+10,m+b-14,mr,3);t:line(h+10,m+b-18,h+10,m+b-11);t:line(h+10+mr,m+b-18,h+10+mr,m+b-11)s.text(h+16+mr,m+b-24,d(-1028),14)
end
as.world=function()return bc(function()U.year=V(U.year,ks,me)dV(d(-1029))FW(8,68,184,124)local g_;for C,u in ipairs(AN)do if U.year<u[1]then g_=a.T(u[2]);break end end
for f,ay in ipairs(s.wrap(g_,18,264))do if f<=3 then s.text(204,74+(f-1)*24,ay,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,a.F(d(-1030),H[3],H[1]*a.W.KM,H[2]*a.W.KM),16)s.text(204,172,({d(-1031),d(-1032),d(-1033)})[U.size],16)
s.text(14,206,d(-1034),19);s.bold(168,205,tostring(U.year),20)iP(92,236,296,U.year-ks+1,me-ks+1,tostring(ks),tostring(me),function(f)U.year=ks+f-1 end)cd(8,226,60,50,'-1',function()U.year=math.max(ks,U.year-1)end)cd(412,226,60,50,'+1',function()U.year=math.min(me,U.year+1)end)
s.text(14,300,d(-1035),19);s.bold(168,299,tostring(U.nations),20)iP(26,330,428,U.nations,6,'1','6',function(f)U.nations=f end)s.text(14,388,d(-1036),16)
hR(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1037),19);s.bold(168,428,U.code==''and d(-1038)or U.code,20)s.text(22,454,d(-1039),16)
s.chevron(452,451)local rU={d(-1040),d(-1041),d(-1042)}s.text(14,500,d(-1043),19);s.bold(168,499,rU[U.size],20)iP(26,530,428,U.size,3,rU[1],rU[3],function(f)U.size=f end)cd(8,722,148,66,d(-772),function()s.back()end)
local tv={d(-1044),d(-1045),d(-1046)}local lG=U.level or 2
s.bold(14,590,d(-1047),19)for j=1,3 do
s.btn(8+(j-1)*156,618,150,48,tv[j],function()U.level=j end,false,lG==j)end
s.text(14,679,lG==1 and d(-1048)or lG==3 and d(-1049)or d(-1050),16)
cd(164,722,308,66,d(-1051),s.link('origin'),true)end)end
as.code=function()return bc(function()dV(d(-1037))for f,ay in ipairs(s.wrap(d(-1052),20,444))do s.text(17,68+(f-1)*26,ay,20)end
hR(8,190,464,78)s.mid(8,464,212,U.code==''and d(-1038)or U.code..(#U.code<6 and'_'or''),30,true)for f=1,12 do
local h,m=8+(f-1)%3*157,292+(f-1)//3*88
if f==12 then ip(h,m,150,80,true,function()U.code=U.code:sub(1,-2)end)else
local n=f==10 and d(-1053)or f==11 and'0'or tostring(f)
cd(h,m,150,80,n,function()if f==10 then U.code=''elseif#U.code<6 then U.code=U.code..n end end)end
end
cd(8,722,464,66,d(-1021),function()s.back()end,true)end)end
end
do
local a=Sim
local d,s=a.L,a.U
local as=s.screens
local am={defs={}}a.Scene=am
function am.def(z,v)if am.defs[z]then error('duplicate id '..z)end am.defs[z]=v end
local function l1(x,i)if type(x)=='function'then return x(i)end return a.T(x)end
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
local u=p and p[1]local v=u and am.defs[u.id]if not v then return{{'h',d(-1054)},{'b',d(-1055),function()s.back()end}}end
local i=u.a
local e={{'h',l1(v.t,i)}}local aw=v.who and v.who(i)if aw and a.Face then e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,aw);s.bold(h+96,m+30,a.People.name(aw),20)end}end
if u.out then
if u.ol==(a.ru and 1 or 0)then e[#e+1]={'t',u.out}end
e[#e+1]={'gap',10}e[#e+1]={'b',d(-1055),bM}return e
end
e[#e+1]={'t',l1(v.x,i)}e[#e+1]={'gap',10}for C,D in ipairs(v.o or{{{'0GV','0GV'}}})do
local aj=D.can and D.can(i)local aT=l1(D[1],i)e[#e+1]={'b',aT,function()if u.out or p[1]~=u or(D.can and D.can(i))then return end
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
local cu={}a.Story=cu
local Q=40
cu.RATE=Q
local function G(x)return x and d(x[1],x[2])or''end
local function W()return a.st.hero end
local function d6(an,a4)local a3,aL=a.Self.apply(an,{town=a.st.towns[a4 or W().town],unit=Q,from='world',to='world',pay='story'})if not a3 then a.note(aL);return false end
return true
end
local function mO(a4,z,al,bw)return d6({civicWork=z,price=al and al*Q,fame=bw,mark='generous'},a4)
end
local vq={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local g=setmetatable({},{__index=function(C,f)local b=W()if f=='cash'then return b.cash//Q
elseif f=='debt'then return(b.debt or 0)//Q
elseif f=='stress'then return 100-b.mood
elseif f=='weeksExp'then return b.shifts//6
elseif f=='home'or f=='startCid'then return b.born or b.town
elseif f=='edu'then return b.edu+1
elseif f=='rations'then return b.stock//2
elseif vq[f]then return b[f]end
end,__newindex=function(C,f,x)local b=W()if f=='cash'then
d6({cash=x-b.cash//Q})elseif f=='debt'then b.debt=x>0 and x*Q or nil
elseif f=='stress'then d6({mood=100-x-b.mood})elseif f=='energy'or f=='mood'then d6({[f]=x-b[f]})elseif f=='health'then d6({health=x-b.health})elseif f=='home'then b.born=x
elseif f=='edu'then b.edu=V(N(b.edu,x-1),0,3)elseif f=='rations'then d6({stock=x*2-b.stock})elseif f=='hasRec'then d6({rec=x})elseif f=='tent'and x then d6({itemId=7})elseif f=='bagType'and x>0 then a.Things.pack(x)elseif f=='meds'then for C=1,x do d6({itemId=2})end
elseif f=='housing'then if x=='none'then cu.homeless(b)end
elseif f=='noKin'then b.noKin=x;if x then cu.alone(b)end
elseif vq[f]then b[f]=x
else error('unknown story effect: '..f)end
end})function cu.alone(b)for j=#b.pp,1,-1 do if b.pp[j].kin then table.remove(b.pp,j)end end
if b.home and b.home.kin then b.home=nil end
end
function cu.homeless(b)if b.home and not b.home.own then b.home=nil end end
local function ad(a4)return W().town==a4 end
local function aA(C,k)local b=W()if b.cash<k*Q then a.note(a.F(d(-256),a.money(k*Q)));return false end
d6({cash=-k})return true
end
local function s5(a4,a2)local b,c=W(),a.st.towns[a4]local ar
for j=1,#c.plots do
local f,p=w.at(c,j)if f and f.cap>0 and f.cap<=8 and w.isOpen(c,j)and w.ownerOf(p)==0 then ar=j;break end
end
if not ar then ar=w.build(c,af.by.house,true,2)end
if not ar then return end
local p=c.plots[ar]a.st.outside=a.st.outside+w.numOf(p)c.plots[ar]=w.setCond((p&~(255<<8))|2<<16,a2)w.touch(c)b.home={town=a4,plot=ar,own=true}end
local function lM(a4)local b=W()local ab=b.home
if ab and ab.own and ab.town==a4 then return{cond=w.condOf(a.st.towns[a4].plots[ab.plot])}end
end
local function nd(n)if n.id=='rebuild'then return n.localSh or 0 end
return math.max(0,W().shifts-(n.wk or 0))end
local function fC(C,n,dK)return nd(n)>=dK*6 end
function cu.shift(aN)local n=a.st.story
if n and n.id=='rebuild'and n.ch==1 and not n.pend and n.home==aN then n.localSh=(n.localSh or 0)+1 end
end
function cu.court()local n=a.st.story
if n and n.id=='exile'and n.ch==1 and not n.pend then
n.wk=W().shifts
a.news({'0GW','0GW'},0)end
end
a.on('night',function()
local n=a.st.story
if n and n.ch==2 and not n.pend and(n.id=='rebuild'or n.id=='exile')and ad(n.home or n.cid)and not a.st.way then
n.localDays=(n.localDays or 0)+1
end
end)local function cE(C,k)d6({mood=k})end
local function bw(a4,k)d6({fame=k},a4)end
local function pR()return((W().debt or 0)+Q-1)//Q end
local function CF(a4)local c,ab=a.st.towns[a4],W().home
local td=0
for j,g in ipairs(c.plots)do
if w.isOpen(c,j)and w.ownerOf(g)~=2 and not(ab and ab.plot==j)then
local f=w.at(c,j)if f.cap>0 then td=td+1 end
if f.id=='clinic'or f.id=='hospital'or f.cap>0 and td%2==0 then
w.close(c,j,'disaster')c.plots[j]=w.setCond(c.plots[j],0)end
end
end
c.projects={untilDay=a.st.day+5*336}w.touch(c)end
local function js(a4,lK,yJ)local bH,aJ,f,pX={[a4]=true},{a4},1,{}while aJ[f]do
local i=aJ[f];f=f+1
for C,l in ipairs(J.roadsOf(i))do
local e=l[1]==i and l[2]or l[1]if not bH[e]then
bH[e]=true;aJ[#aJ+1]=e
local c=a.st.towns[e]if not yJ or yJ(c)then pX[#pX+1]=e end
end
end
end
return pX[L(lK,#pX)]or aJ[L(lK+1,#aJ)]or a4
end
local function eu(ds,dw,k2,a4,Gy)
local b=W()local d7=ds:find('Анна')or ds:find('Вера')or ds:find('сестра')or ds:find('Марта')or ds:find('тётя')or false
local p={name={ds,dw},role=k2,f=d7 and true or false,n=1,s=1,age=30+a.hash(#ds,a4)%30,town=a4,rel=Gy,met=a.st.day,lent=0,home=0,work=0}
return a.People.add(p,true)end
local function DK(a4,p)local b,c=W(),a.st.towns[a4]b.noKin=nil;b.born=a4
p.f,p.kin=true,3
for j=1,#c.plots do
local f=w.at(c,j)if f and f.cap>0 and w.isOpen(c,j)then p.home=j;b.home={town=a4,plot=j,kin=true};break end
end
end
local function aO(cK,ds,dw)a.news({ds,dw},0)end
local function ub()local b=W()return b.home and b.home.rent and b.home.town==b.town
end
local function f1(k)d6({skill=(k+1)//2})end
local function yV()local D={};for z,c in ipairs(a.st.towns)do D[#D+1]={z,w.pop(c)}end;table.sort(D,function(i,e)return i[2]<e[2]end);return D end
local function Ai()local D=yV()for C,i in ipairs(D)do
local c=a.st.towns[i[1]]if i[2]>0 and not w.has(c,'heal1')and#E.vacancies(c)==0 then return c.id end
end
return D[1][1]end
local function ud()return 1 end
local function E3()local D=yV();return D[#D//3+a.rnd(N(1,#D//5))][1]end
local function Ei()local ar=1
for C,c in ipairs(a.st.towns)do if w.scan(c).prod>w.scan(a.st.towns[ar]).prod then ar=c.id end end
return ar
end
local jN={{id='plain',story='letter',t={'0GX','0GX'},d={'0GY','0GY'}},
{id='village',story='road',native=true,pick=Ai,t={'0GZ','0GZ'},d={'0Ga','0Ga'},go=function(g)g.cash,g.rations,g.edu=6,4,1
f1(14)end},{id='ruins',story='rebuild',native=true,pick=E3,t={'0Gb','0Gb'},
d={'0Gc','0Gc'},go=function(g,a4)g.cash,g.rations,g.noKin=16,3,true
s5(a4,2)CF(a4)f1(8)end},{id='lame',story='own_way',pick=ud,t={'0Gd','0Gd'},
d={'0Ge','0Ge'},go=function(g)g.cash=110;d6({body={'legs',1},itemId=15});g.stats[6]=L(10,g.stats[6]+1)end},{id='face',story='own_way',pick=ud,t={'0Gf','0Gf'},
d={'0Gg','0Gg'},go=function(g)g.cash=95;g.traits.scar=true;g.stats[2]=L(10,g.stats[2]+1)end},{id='lungs',story='own_way',pick=Ei,t={'0Gh','0Gh'},
d={'0Gi','0Gi'},go=function(g)g.cash=58;d6({body={'lungs',1}});g.meds=2;g.health=78 end},{id='deaf',story='own_way',native=true,t={'0Gj','0Gj'},d={'0Gk','0Gk'},
go=function(g,a4)g.cash=40;d6({body={'ears',2}});f1(26)eu('Мастер Аким','Master Akim',d(-1071),a4,48)end},{id='debt',story='debt',native=true,t={'0Gm','0Gm'},d={'0Gn','0Gn'},
go=function(g,a4)g.cash=24
g.debt=180
end},{id='prison',story='second',t={'0Go','0Go'},d={'0Gp','0Gp'},go=function(g,a4)g.cash,g.traits.record,g.noKin,g.housing=11,true,true,'none'
g.stats[1]=L(10,g.stats[1]+1);g.tent=true;g.rations=3
eu('Гриша Сиплый','Hoarse Gregory',d(-1076),a4,40)end},{id='heir',story='house',t={'0Gr','0Gr'},d={'0Gs','0Gs'},
go=function(g,a4)g.cash,g.noKin=20,true
s5(a4,1)end},{id='refugee',story='stranger',foreign=true,t={'0Gt','0Gt'},d={'0Gu','0Gu'},go=function(g)g.cash,g.traits.foreign,g.noKin,g.housing=9,true,true,'none'
g.tent,g.rations=true,4;g.stats[2]=L(10,g.stats[2]+1)end},{id='orphan',story='sibling',t={'0Gv','0Gv'},d={'0Gw','0Gw'},go=function(g)g.cash,g.noKin,g.housing=19,true,'none'end},
{id='soldier',story='comrade',t={'0Gx','0Gx'},d={'0Gy','0Gy'},go=function(g,a4)g.cash,g.bagType,g.rations,g.stress,g.health=22,3,5,38,80
g.stats[1],g.stats[2]=L(10,g.stats[1]+1),L(10,g.stats[2]+1);g.tent=true;g.traits.shell=true
end},{id='sailor',story='shore',t={'0Gz','0Gz'},d={'0G+','0G+'},
go=function(g,a4)g.cash,g.noKin,g.housing,g.bagType=46,true,'none',2
f1(16);f1(8)eu('Боцман Рябой','Pockmarked Boatswain',d(-1087),a4,42)end},{id='outcast',story='will',native=true,pick=ud,t={'0H0','0H0'},
d={'0H1','0H1'},go=function(g)g.cash,g.noKin,g.outcast,g.edu=14,true,true,N(3,g.edu or 1);g.housing='none';g.stats[5]=L(10,g.stats[5]+1);d6({itemId=4})end},{id='artist',story='canvas',t={'0H2','0H2'},
d={'0H3','0H3'},go=function(g)g.cash,g.rations=12,1;g.stats[6]=L(10,g.stats[6]+2);g.mood=60;f1(18)end},{id='exile',story='exile',foreign=true,t={'0H4','0H4'},
d={'0H5','0H5'},go=function(g)g.cash,g.traits.foreign,g.traits.record,g.noKin,g.housing=30,true,true,true,'none'g.edu=N(3,g.edu or 1);f1(20);g.rations=3
end},
{id='farmer',story='land',native=true,pick=Ai,t={'0H6','0H6'},d={'0H7','0H7'},go=function(g,a4)g.cash,g.rations,g.noKin=18,6,true
f1(24)s5(a4,5)
g.debt=140
end},}cu.ORIGINS=jN
local jQ={lame={{'0H8','0H8'},{'0H9','0H9'}},
scar={{'0HA','0HA'},{'0HB','0HB'}},lungs={{'0Gh','0Gh'},{'0HC','0HC'}},
deaf={{'0Gj','0Gj'},{'0HD','0HD'}},shell={{'0HE','0HE'},{'0HF','0HF'}},
record={{'0HG','0HG'},{'0HH','0HH'}},foreign={{'0HI','0HI'},{'0HJ','0HJ'}},
}cu.TRAITS=jQ
local jM={{{'0GV','0GV'}}}local vx={letter=function()return{t={'0HK','0HK'},{x={'0HL',
'0HL'},o={{{'0HM','0HM'}}},aim={'0HN','0HN'},
start=function(n,a4)n.cid=js(a4,2)end,done=function(g,n)return ad(n.cid)end},{x={'0HO','0HO'},
o={{mark='greedy',{'0HP','0HP'},function(g)g.cash=g.cash+30 end},{mark='generous',{'0HQ','0HQ'},function(g,n)eu('Савва','Savva',d(-1115),n.cid,62);g.hasRec=true;cE(g,10);n.n=1 end},
{{'0HS','0HS'},function(g,n)eu('Савва','Savva',d(-1115),n.cid,45);f1(10);f1(6);n.n=2 end}},aim={'0HT','0HT'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0HU','0HU'},
o={{{'0HV','0HV'},function(g,n)g.cash=g.cash+(n.n==1 and 70 or n.n==2 and 45 or 12);cE(g,15)end}}}}end,road=function()return{t={'0HW','0HW'},{x={'0HX',
'0HX'},o=jM,aim={'0HY','0HY'},
start=function(n,a4)n.home=a4;n.cid=js(a4,1,function(c)return w.pop(c)>=400 end)end,done=function(g)return g.cash>=25 end},{x={'0HZ',
'0HZ'},o={{{'0Ha','0Ha'},function(g,n)if not mO(n.home,'well',20,20)then return false end
g.energy=N(5,g.energy-20);n.n=1;cE(g,10)aO(d(-1125),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0Hc','0Hc'}}},aim={'0Hd','0Hd'},done=function(g,n)return ad(n.cid)end},
{x={'0He','0He'},
o=jM,aim={'0Hf','0Hf'},weeks=4,done=function(g,n)return ub()and fC(g,n,4)end},{x={'0Hg',
'0Hg'},o={{{'0Hh','0Hh'},function(g,n)eu('Земляк Тихон','Tikhon from home',d(-1132),n.cid,58);cE(g,12)end},
{{'0Hj','0Hj'},function(g,n)if not aA(g,15)then return false end;bw(n.home,15);cE(g,18)end}}}}end,rebuild=function()return{t={'0Hk','0Hk'},{x={'0Hl',
'0Hl'},o={{mark='kind',{'0Hm','0Hm'},function(g,n)g.energy=N(5,g.energy-25);bw(n.home,8)end}},
start=function(n,a4)n.home=a4;n.cid=a4 end,aim={'0Hn','0Hn'},weeks=3,done=function(g,n)local b=lM(n.home);return ad(n.home)and fC(g,n,3)or(b and b.cond>=4)end},
{x={'0Ho','0Ho'},
o={{{'0Hp','0Hp'},function(g,n)if not mO(n.home,'water',15,15)then return false end end},{{'0Hq','0Hq'},function(g,n)if not mO(n.home,'clinic',15,15)then return false end end},
{{'0Hr','0Hr'},function(g,n)if not mO(n.home,'patrol',5,12)then return false end;g.stress=V(g.stress+8,0,100)end}},aim={'0Hs','0Hs'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ad(n.home)end},
{x={'0Ht','0Ht'},
o={{{'0Hu','0Hu'},function(g,n)bw(n.home,35);g.hasRec=true end},{{'0Hv','0Hv'},function(g)cE(g,20)end}}}}end,own_way=function()return{t={'0Hw','0Hw'},
{x={'0Hx','0Hx'},
o={{{'0Hy','0Hy'}}},aim={'0HN','0HN'},start=function(n,a4)n.cid=js(a4,1,function(c)return w.count(c,'workshop')>0 end)end,done=function(g,n)return ad(n.cid)end},{x={'0Hz',
'0Hz'},o={{{'0H+','0H+'},function(g)f1(14);f1(10)end},
{{'0H-','0H-'},function(g)if not aA(g,10)then return false end
local c3,b=a.BodyParts,W()local z=c3.get(b,'legs')>=1 and 15 or c3.get(b,'ears')>=1 and 16 or c3.get(b,'lungs')>=1 and 17 or 4
d6({itemId=z})a.news({'0I0','0I0'},0,a.Things.name(z))
end},{{'0I1','0I1'},function(g,n)eu('Вера из артели','Vera of the workshop',d(-1154),n.cid,64);g.hasRec=true;cE(g,10)end}},aim={'0I3','0I3'},weeks=12,done=function(g,n)return fC(g,n,12)end},
{x={'0I4','0I4'},
o={{{'0I5','0I5'},function(g)local o=W().town;eu('Ученик Мишка','Misha the pupil',d(-1158),o,60);bw(o,12);cE(g,20)end},{{'0I7','0I7'},function(g)cE(g,10)end}}}}end,
debt=function()return{t={'0I8','0I8'},{x={'0I9','0I9'},
o=jM,aim={'0IA','0IA'},start=function(n,a4)n.cid=a4 end,done=function()return pR()<=90 end},{x={'0IB',
'0IB'},o={{mark='crook',{'0IC','0IC'},function(g,n)
g.debt=0
if a.rnd(100)<=40 then d6({case={'carry',70,14,3}},n.cid);a.note(d(-1165))else a.note(d(-1166))end
end},{{'0IF','0IF'},function(g)cE(g,5);g.hasRec=true end}},aim={'0IG','0IG'},done=function()return pR()<=0 end},{x={'0IH',
'0IH'},o={{{'0II','0II'},function(g,n)cE(g,30);eu('Лазарь','Lazar',d(-1171),n.cid,60)end}}}}end,
comrade=function()return{t={'0IK','0IK'},{x={'0IL','0IL'},
o={{{'0IM','0IM'}},{{'0IN','0IN'},function(g,n)n.n=1;g.stress=V(g.stress+8,0,100)end}},start=function(n,a4)n.cid=js(a4,2)end,aim={'0HN','0HN'},done=function(g,n)return ad(n.cid)end},
{x={'0IO','0IO'},
o={{mark='honest',{'0IP','0IP'},function(g,n)eu('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),n.cid,58);cE(g,12);n.n=2 end},{{'0IR','0IR'},function(g,n)eu('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),n.cid,48);g.stress=V(g.stress+6,0,100)end},
{{'0IS','0IS'},function(g,n)if not aA(g,15)then return false end;eu('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),n.cid,52);cE(g,6)end}},aim={'0IT','0IT'},weeks=8,done=function(g,n)return fC(g,n,8)end},
{x={'0IU','0IU'},
o={{{'0IV','0IV'},function(g)g.traits.shell=nil;cE(g,25)end},{{'0IW','0IW'},function(g)if not aA(g,8)then return false end;g.traits.shell=nil;cE(g,22);g.hasRec=true end}}}}end,
shore=function()return{t={'0IX','0IX'},{x={'0IY','0IY'},
o=jM,start=function(n,a4)n.cid=js(a4,2)end,aim={'0IZ','0IZ'},weeks=4,done=function(g,n)return ub()and fC(g,n,4)end},{x={'0Ia',
'0Ia'},o={{{'0Ib','0Ib'}},{{'0Ic','0Ic'},function(g)g.stress=V(g.stress+5,0,100)end}},aim={'0HN','0HN'},done=function(g,n)return ad(n.cid)end},
{x={'0Id','0Id'},
o={{{'0Ie','0Ie'},function(g)g.cash=g.cash+65;cE(g,10)end},{{'0If','0If'},function(g,n)eu('Боцман Рябой','Pockmarked Boatswain',d(-1194),n.cid,72);bw(n.cid,25);g.cash=g.cash+20;cE(g,20)end}}}}end,
will=function()return{t={'0Ih','0Ih'},{x={'0Ii',
'0Ii'},o=jM,start=function(n,a4)n.cid=a4 end,aim={'0Ij','0Ij'},weeks=10,done=function(g,n)return fC(g,n,10)end},
{x={'0Ik','0Ik'},
o={{{'0Il','0Il'},function(g,n)n.n=1;cE(g,6)end},{{'08J','08J'},function(g,n)n.n=2 end},{{'0Im','0Im'},function(g,n)n.n=3;g.stress=V(g.stress+10,0,100)end}},aim={'0In','0In'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0Io','0Io'},
o={{{'0Ip','0Ip'},function(g)g.cash=g.cash+150;cE(g,10)end},{{'0Iq','0Iq'},function(g,n)if not mO(n.cid,'gift',nil,35)then return false end;g.hasRec=true;cE(g,22)end}}}}end,
canvas=function()return{t={'0Ir','0Ir'},{x={'0Is','0Is'},
o={{{'0It','0It'}}},start=function(n,a4)n.cid=js(a4,2,function(c)return w.pop(c)>=400 end)end,aim={'0HN','0HN'},done=function(g,n)return ad(n.cid)end},{x={'0Iu',
'0Iu'},o={{{'0Iv','0Iv'},function(g,n)g.cash=g.cash+28;g.energy=N(5,g.energy-20);bw(n.cid,8);n.n=1 end},
{{'0Iw','0Iw'},function(g,n)f1(15);g.hasRec=true;n.n=2;cE(g,8)end},{{'0Ix','0Ix'},function(g,n)if not aA(g,30)then return false end;n.n=3;cE(g,18)end}},aim={'0Iy','0Iy'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},
{x={'0Iz','0Iz'},
o={{{'0I+','0I+'},function(g)g.cash=g.cash+120;bw(W().town,20);cE(g,10)end},{{'0I-','0I-'},function(g)bw(W().town,35);cE(g,28)end}}}}end,exile=function()return{t={'0J0','0J0'},
{x={'0J1','0J1'},
o={{{'0J2','0J2'}},{{'0J3','0J3'},function(g)cE(g,6)end}},start=function(n,a4)n.cid=a4 end,aim={'0J4','0J4'},weeks=12,done=function(g,n)return fC(g,n,12)and not(a.st.law and a.st.law.cs[1])end},
{x={'0J5','0J5'},
o={{mark='honest',{'0J6','0J6'},function(g,n)n.n=1;bw(n.cid,25);g.traits.record=nil;f1(8)end},{{'0J7','0J7'},function(g,n)n.n=2;g.traits.record=nil;g.cash=g.cash+25;g.mood=N(0,g.mood-25)end},
{{'0J8','0J8'},function(g,n)n.n=3;g.stress=V(g.stress+8,0,100)end}},aim={'0J9','0J9'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ad(n.cid)end},{x={'0JA',
'0JA'},o={{{'0JB','0JB'},function(g,n)g.traits.foreign,g.traits.record=nil,nil;g.home=n.cid;eu('Пристав Ганс','Officer Hans',d(-1228),n.cid,60);cE(g,22)end},
{{'0JD','0JD'},function(g)g.traits.record=nil;g.cash=g.cash+40;cE(g,10)end}}}}end,land=function()return{t={'0JE','0JE'},{x={'0JF',
'0JF'},o=jM,start=function(n,a4)n.home=a4;n.cid=js(a4,1,function(c)return w.pop(c)>=400 end)end,
aim={'0JG','0JG'},done=function()return pR()<=70 end},{x={'0JH',
'0JH'},o={{{'0JI','0JI'},function(g,n)g.cash=g.cash+60;n.n=1;bw(n.home,-8)end},
{{'0JJ','0JJ'},function(g,n)n.n=2;g.energy=N(5,g.energy-15);bw(n.home,20);g.cash=g.cash+25 end},{mark='greedy',{'0JK','0JK'},function(g,n)n.n=3;cE(g,6)end}},aim={'0IG','0IG'},done=function()return pR()<=0 end},
{x={'0JL','0JL'},
o={{{'0JM','0JM'},function(g,n)eu('Сашка с межи','Sasha from next door',d(-1158),n.home,60);f1(10);cE(g,22)end},{{'0JN','0JN'},function(g,n)if not mO(n.home,'coop',nil,30)then return false end;g.hasRec=true end}}}}end,
legacy=function()return{t={'0JO','0JO'},{x={'0JP',
'0JP'},o={{{'0JQ','0JQ'},function(g)cE(g,8)end},{{'0JR','0JR'},function(g,n)n.n=1 end}},
start=function(n,a4)n.cid=a4 end,aim={'0JS','0JS'},weeks=10,done=function(g,n)return fC(g,n,10)end},{x={'0JT',
'0JT'},o={{{'0JU','0JU'},function(g)g.cash=g.cash+22 end},{{'0JV','0JV'},function(g)cE(g,16);g.hasRec=true end}},
aim={'0JW','0JW'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},{x={'0JX',
'0JX'},o={{{'0JY','0JY'},function(g,n)bw(n.cid,12);cE(g,25)end},{{'0JZ','0JZ'},function(g)cE(g,14);f1(6)end},{{'0Ja','0Ja'},function(g)cE(g,18)end}}}}end,
second=function()return{t={'0Jb','0Jb'},{x={'0Jc','0Jc'},
o={{{'0Jd','0Jd'}}},start=function(n,a4)n.cid=a4 end,aim={'0Je','0Je'},weeks=4,done=function(g,n)return fC(g,n,4)end},{x={'0Jf',
'0Jf'},o={{mark='crook',{'0Jg','0Jg'},function(g,n)g.cash=g.cash+30;n.n=1
if a.rnd(100)<=40 then d6({case={'keep',60,21,3}},n.cid);a.note(d(-1259))end
end},{mark='greedy',{'0JK','0JK'},function(g)g.stress=V(g.stress+10,0,100)end},{mark='kind',{'0Ji','0Ji'},function(g,n)local o=eu('Гриша Сиплый','Hoarse Gregory',d(-1261),n.cid,70);o.role=d(-1261);g.energy=N(5,g.energy-15);n.n=2 end}},
aim={'0Jk','0Jk'},done=function(g)return(g.weeksExp or 0)>=26 end},{x={'0Jl',
'0Jl'},o={{{'0Jm','0Jm'},function(g,n)g.traits.record=nil;cE(g,n.n==2 and 30 or 20);g.hasRec=true end}}}}end,
house=function()return{t={'0Jn','0Jn'},{x={'0Jo','0Jo'},
o=jM,start=function(n,a4)n.home=a4;n.cid=a4 end,aim={'0Jp','0Jp'},done=function(g,n)local b=lM(n.home);return not b or b.cond>=4 end},{x={'0Jq',
'0Jq'},o={{{'0Jr','0Jr'},function(g)g.cash=g.cash+35 end},
{{'0Js','0Js'},function(g,n)n.n=1;cE(g,8)end}},aim={'0Jt','0Jt'},done=function(g,n)local b=lM(n.home);return not b or b.cond>=8 end},{x={'0Ju',
'0Ju'},o={{{'0Jv','0Jv'},function(g,n)cE(g,25);if n.n==1 then eu('Господин Н.','Mr N.',d(-1274),n.home,75);g.cash=g.cash+60 else eu('Господин Н.','Mr N.',d(-1274),n.home,45)end end}}}}end,
stranger=function()return{t={'0Jx','0Jx'},{x={'0Jy','0Jy'},
o=jM,start=function(n,a4)n.cid=a4 end,aim={'0Jz','0Jz'},done=function(g)return ub()and W().job~=nil end},{x={'0J+',
'0J+'},o={{{'0J-','0J-'},function(g,n)if not aA(g,10)then return false end;eu('Мария с рынка','Maria from the market',d(-1280),n.cid,66);cE(g,12)end},
{{'0K1','0K1'},function(g,n)eu('Мария с рынка','Maria from the market',d(-1280),n.cid,35)end},{{'0K2','0K2'},function(g)g.mood=N(0,g.mood-10)end}},aim={'0K3','0K3'},done=function(g)return(g.weeksExp or 0)>=26 end},
{x={'0K4','0K4'},
o={{{'0K5','0K5'},function(g)g.traits.foreign=nil;cE(g,25)end}}}}end,sibling=function()return{t={'0K6','0K6'},{x={'0K7',
'0K7'},o=jM,start=function(n,a4)n.cid=js(a4,2);n.cid2=js(n.cid,3)end,aim={'0K8','0K8'},done=function(g,n)return ad(n.cid)end},
{x={'0K9','0K9'},o={{{'0KA','0KA'},function(g,n)if not aA(g,10)then return false end;n.cid=n.cid2 end},
{{'0KB','0KB'},function(g,n)g.energy=N(5,g.energy-35);f1(4);n.cid=n.cid2 end},{{'0KC','0KC'},function(g,n)n.cid=n.cid2
if(g.stats[5]or 5)<6 then g.stress=V(g.stress+12,0,100);a.note(d(-1293))end
end}},aim={'0KE','0KE'},done=function(g,n)return ad(n.cid)end},{x={'0KF',
'0KF'},o={{{'0KG','0KG'},function(g,n)local FV=eu('Сестра Нина','Sister Nina',d(-1297),n.cid,90);cE(g,35)
DK(n.cid,FV)a.note(d(-1298))end},{{'0KJ','0KJ'},function(g,n)eu('Сестра Нина','Sister Nina',d(-1297),n.cid,85);cE(g,25);g.cash=g.cash+25 end}}}}end,
}local vP,vQ
local function zD(z)if z~=vP then
vP,vQ=z,vx[z]and vx[z]()end
return vQ
end
local function cn(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
cu.sums=cn
local function cX(x)local n=a.st.story or{}local c=a.st.towns[n.cid or 0]local F=G(x):gsub('{c}',c and w.name(c)or'?'):gsub('{n}',tostring(n.n or''))F=F:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')return cn(F)end
function cu.def()local n=a.st.story;return n and zD(n.id)end
function cu.chapter()local v=cu.def();return v and v[a.st.story.ch]end
function cu.originTitle()local D=jN[a.st.hero.origin or 0];return D and G(D.t)end
function cu.start(z,a4)local el=zD(z)if not el then a.st.story=nil;return end
local n={id=z,ch=1,day=a.st.day,wk=0,pend=true}
a.st.story=n
if el[1].start then el[1].start(n,a4)end
end
function cu.check()local n,b=a.st and a.st.story,a.st and a.st.hero
if not n or not b or b.dead or n.ended or n.off or n.pend then return false end
local o=cu.chapter()if not o or not o.done or not o.done(g,n)then return false end
n.ch=n.ch+1;n.pend=true
return true
end
function cu.tick()local n=a.st and a.st.story
if not n or not a.st.hero or a.st.hero.dead then return end
cu.check()local av=s.stack[#s.stack]if n.pend and not n.off and av and not s.bare[av[1]]and av[1]~='story'then s.go('story')end
end
function cu.choose(f)local n,o=a.st.story,cu.chapter()if not n or not n.pend or not o then return end
local D=o.o[f]if not D then return false end
if D[2]and D[2](g,n)==false then return false end
a.Self.touch()n.pend=false
n.day,n.wk,n.localSh,n.localDays=a.st.day,W().shifts,0,0
if D.mark then a.Self.deed(D.mark)end
a.news({'{1}: {2}.','{1}: {2}.'},0,cu.def().t,D[1])if not o.done then
n.ended=true
a.news({'0KK','0KK'},0,cu.def().t)end
return true
end
function cu.aimText()local n,o=a.st.story,cu.chapter()
if not n or not o then return nil end
if n.ended then return d(-1301)end
if n.pend then return d(-1302)end
local i=o.aim and cX(o.aim)or''if o.weeks then i=i..' · '..nd(n)..'/'..o.weeks*6 ..d(-1303)end
if o.days then i=i..' · '..(o.here and(n.localDays or 0)or a.st.day-n.day)..'/'..o.days..d(-1304)end
return i
end
function cu.traitLines(b)local F={}for C,f in ipairs({'scar','shell','record','foreign'})do
if b.traits and b.traits[f]and jQ[f]then F[#F+1]={G(jQ[f][1]),G(jQ[f][2])}end
end
local c3=a.BodyParts
if c3 and b.body then
for C,O in ipairs(c3.lines(b))do if O[3]then F[#F+1]={O[1],O[2]}end end
local cr=c3.closed(b)if cr~=''then F[#F+1]={d(-1305),cr}end
end
local aR=a.Self
if aR and a.st.hero==b then
local c=a.Hero.town()local a3={}for C,g in ipairs(aR.regardParts(c))do a3[#a3+1]=g[2]..(g[1]>0 and' +'or' ')..g[1]end
F[#F+1]={a.F(d(-1306),aR.meetWord(aR.regard(c))),#a3>0 and d(-1307)..table.concat(a3,', ')..'.'or d(-1308)}
local K,k=0,{}for C,i in ipairs(aR.assets(b))do K=K+i[2];k[i[1]]=(k[i[1]]or 0)+1 end
local bJ,j={},0
for fB in d(-1309):gmatch('[^|]+')do
j=j+1
local o=k[({'home','house','plot','biz','car','paper'})[j]]
if o then bJ[#bJ+1]=o>1 and fB..' '..o or fB end
end
F[#F+1]={a.F(d(-1310),a.money(K)),(#bJ>0 and a.cap(table.concat(bJ,', '))..'. 'or'')..d(-1311)}
local aO={}local Gj=aR.tags(b)local r,j=d(-1312),0
for fB in r:gmatch('[^|]+')do
j=j+1
if Gj[({'honest','crook','kind','cruel','brave','coward','generous','greedy'})[j]]then aO[#aO+1]=fB end
end
if#aO>0 then F[#F+1]={d(-1313),a.cap(table.concat(aO,', '))..'.'}end
end
return F
end
function cu.pickTown(j)local D=jN[j]or jN[1]if D.pick then return D.pick()end
return 1+a.rnd(#a.st.towns-1)end
function cu.begin(j,aw)local D=jN[j]or jN[1]local a4=cu.pickTown(j)local b=E.new(a4,aw)b.origin,b.born=j,a4
if D.foreign then
b.born=js(a4,99)local bo=J.natOf(a.st.towns[a4])for z,c in ipairs(a.st.towns)do if J.natOf(c)~=bo then b.born=z;break end end
end
if D.go then
if b.cash%Q>0 then a.pay('hero','world',b.cash%Q,'story')end
D.go(g,a4)end
a.Self.touch()cu.start(D.story,a4)a.news({'0KY','0KY'},0,D.t,w.pair(a.st.towns[a4]))return b
end
function cu.repay()
local b=W()local K=L(b.debt or 0,b.cash,10*Q)if K<=0 then return a.note(d(-1315))end
a.pay('hero','world',K,'debt')b.debt=b.debt-K
if b.debt<=0 then b.debt=nil;a.news({'0Ka','0Ka'},0)end
end
local U=a.Create
s.bare.origin,s.plain.origin=true,true
as.origin=function()return{{'img',10,function(t)s.bold(16,12,d(-973),24);t:line(0,50,480,50);t:line(0,51,480,51)s.text(16,62,d(-1317),18)
local m0=7
local g9=(#jN+m0-1)//m0
U.opage=V(U.opage or 1,1,g9)local i=(U.opage-1)*m0+1
for f=i,L(#jN,i+m0-1)do
local D=jN[f]local m=92+(f-i)*80
local bv=U.origin==f
s.round(8,m,464,74);s.hit(8,m,464,74,function()U.origin=f end)
if bv then t:rect(11,m+3,458,68);t:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(bv and 36 or 20,m+8,G(D.t),21)s.text(20,m+42,cn(G(D.d)),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-780),20)s.hit(8,662,150,48,function()U.opage=(U.opage-2)%g9+1 end)
s.mid(0,480,674,U.opage..' / '..g9,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-781),20)s.hit(322,662,150,48,function()U.opage=U.opage%g9+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1318),function()a.begin(U.year,nil,U.p,U.origin,U.code,U.nations)end,true)end}}end
as.story=function()local n,o=a.st.story,cu.chapter()if not n or not n.pend or not o then return{{'h',d(-1319)},{'t',cu.aimText()or''}}end
local v=cu.def()local e={{'h',G(v.t)},{'s',d(-1320)..n.ch..d(-1321)..#v},{'gap',6},{'t',cX(o.x)},{'gap',10}}if n.id=='rebuild'and n.ch==2 then
local v=a.Civic.scales(a.st.towns[n.home])e[#e+1]={'s',a.F(d(-1322),v.clean,v.care,v.safe)}
end
for f,D in ipairs(o.o)do
local lB
if n.id=='rebuild'and n.ch==2 then
local bi=W().cash-(f==3 and 5 or 15)*Q
lB=bi>=0 and d(-1323)..' '..a.money(bi)or d(-1324)..' '..a.money(-bi)local c=a.st.towns[n.home]local I=({'clean','care','safe'})[f]
local by,qq=a.Civic.scales(c)[I],a.Civic.scales(c,({'water','clinic','patrol'})[f])[I]lB=by..' → '..qq..' · '..lB
end
e[#e+1]={'b',cn(G(D[1])),function()if cu.choose(f)then
a.save();s.back()if n.id=='rebuild'and n.ch==2 then s.go('local_history',n.home)end
end
end,lB}end
e[#e+1]={'gap',10}if n.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1325),function()n.off=true;n.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1326),function()n.off=true;s.back()end}
end
return e
end
as.fate=function()local b=W()local n,o=a.st.story,cu.chapter()local e={{'h',d(-1327)},{'s',cu.originTitle()or''}}if n and o then
e[#e+1]={'gap',6}e[#e+1]={'t',G(cu.def().t)}e[#e+1]={'s',cX(o.x)}
if not n.pend then e[#e+1]={'note',d(-1328)..cu.aimText()}end
if n.off then
e[#e+1]={'b',d(-1329),function()n.off=false;if n.ch==1 and not n.pend and not n.wk then n.pend=true end;cu.tick()end}elseif not n.ended then
if n.pend then e[#e+1]={'b',d(-1330),s.link('story')}end
if n.cid and n.cid~=b.town and o.aim and G(o.aim):find('{c}',1,true)then
e[#e+1]={'b',d(-1331),function()s.mapAt(a.st.towns[n.cid])end}
end
e[#e+1]={'b',d(-1332),function()n.off=true end}end
end
if b.debt then
e[#e+1]={'gap',6}e[#e+1]={'r',d(-1333),a.money(b.debt)}e[#e+1]={'b',a.F(d(-1334),a.money(L(b.debt,10*Q))),cu.repay,nil,b.cash<=0 and d(-1335)or nil}
end
for C,cT in ipairs(cu.traitLines(b))do
e[#e+1]={'gap',6};e[#e+1]={'t',cT[1]};e[#e+1]={'s',cn(cT[2])}end
if b.things then
for z,k in pairs(b.things)do if k and z<=17 then e[#e+1]={'r',d(-1336),a.cap(a.Things.name(z))}end end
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
local function cn(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
local vs={{'b',{'0Kv','0Kv'},14,{'0Kw','0Kw'}},{'k',{'0Kx','0Kx'},20,{'0Ky','0Ky'}},
{'l',{'0Kz','0Kz'},18,{'0K+','0K+'}},{'o',{'00j','00j'},28,{'0K-','0K-'}},{'w',{'00T','00T'},48,{'0L0','0L0'}},
{'n',{'0L1','0L1'},30,{'0L2','0L2'}},{'g',{'0L3','0L3'},30,{'0L4','0L4'}},{'f',{'0L5','0L5'},36,{'0L6','0L6'}},
{'r',{'0L7','0L7'},26,{'0L8','0L8'}},{'d',{'0L9','0L9'},34,{'0LA','0LA'}},
{'s',{'0LB','0LB'},70,{'0LC','0LC'},true},{'p',{'0LD','0LD'},95,{'0LE','0LE'},true},
{'a',{'00e','00e'},36,{'0LF','0LF'},true,nil,true},{'c',{'0LG','0LG'},55,{'0LH','0LH'},true,1905,true},
}local it={}for C,v in ipairs(vs)do it[v[1]]=v end
local vF={{'s',{'0LI','0LI'},24,{'0LJ','0LJ'},nil,{'0LK','0LK'}},{'o',{'0LL','0LL'},30,{'0LM','0LM'},nil,{'0LN','0LN'}},
{'f',{'0LO','0LO'},22,{'0LP','0LP'},nil,{'0LQ','0LQ'}},{'y',{'0LR','0LR'},18,{'0LS','0LS'},1925,{'0LT','0LT'}},
}local vr={{'0LU','0LU'},{'0LV','0LV'},{'0LW','0LW'}}local pc={0,60,210}local kv={}for C,aC in ipairs(vF)do kv[aC[1]]=aC end
local A6,rL,rK=12,5,5
local is=a.data(204,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local vL=a.data(248,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local pf=a.data(274,4,4,nil)local function jn(c,j)return c.id*1000+j end
local function fd(l)local k=0;for y=1,#l do k=k+#l[y]end;return k end
local function b7(l,cy)local k=0
for y=1,#l do local C,o=l[y]:gsub(cy,'');k=k+o end
return k
end
local function xT(l)return b7(l,'[rdsp]')end
local function cj(Z,cy)if cy=='p'then return a.year()>=1912 end
if cy=='w'then return a.year()>=1925 end
if cy=='g'then local f=af.list[Z.k or 0];return f~=nil and f.garden==true end
return Z.up:find(cy,1,true)~=nil
end
local function t3(Z,y,o)return tonumber((Z.ql and Z.ql[y]or''):sub(o,o))or 1 end
local function C7(Z)local k=0;for y=1,#Z.r do for o=1,#Z.r[y]do k=k+t3(Z,y,o)-1 end end;return k end
local function yM(cy)local v=it[cy];return v and v[3]*Q or 0 end
local kq,ve=14000,140
local u4={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local function C9(cy,f)if it[cy]then return yM(cy)end
local h=cy:find('%u')and vL:get(cy)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cy,f)or 0
end
local function d4(ca,f,eQ)
local x=0
eQ=eQ or f.open and 35 or u4[f.id]or 100
for y=1,#ca do
for o in ca[y]:gmatch('.')do x=x+kq*(y==1 and ve or 100)//100*eQ//100+C9(o,f)end
end
return x
end
local function sr(co)local x=0;for o in(co or''):gmatch('.')do x=x+(kv[o]and kv[o][3]or 0)*Q end;return x end
local vJ={}function af.worth(f)local x=vJ[f.id]if not x then local R=is:get(f.id);x=R and d4(R[1],f)+sr(R[1].up)or false;vJ[f.id]=x end
return x or nil
end
local vk=setmetatable({},{__mode="k"})function w.loc(c)local Y=a.st and a.st.day or 0
local o=vk[c]if not o or o[1]~=Y then o={Y,a.px(V(70+w.pop(c)//60,70,170)*100)//100};vk[c]=o end
return o[2]end
local function pu(x,c)local O=w.loc(c);return x//100*O+x%100*O//100 end
aP.byLoc=pu
function w.cost(c,f)return pu(af.cost(f),c)end
local function C0(c,j,bN)return L(bN,2+a.hash(a.st.seed,jn(c,j),77)%4)end
function aP.drawn(f)return is:index(f.id)~=nil end
local function jx(c,j)local f,g=w.at(c,j)local R=is:get(f.id)or is:get('hut')local eU=R[((f.v or 1)-1)%#R+1]or R[1]
local Z={k=g&63,r={},up='',inv=0,m=0,w=0,q=C0(c,j,f.cap)}for y=1,#eU do Z.r[y]=eU[y]end
local aQ=a.st.plans and a.st.plans[jn(c,j)]if aQ and aQ.k==Z.k then Z.r={};for y=1,#aQ.r do Z.r[y]=aQ.r[y]end end
local cW=a.year()for o in(eU.up or''):gmatch('.')do if kv[o]and(not kv[o][5]or cW>=kv[o][5])then Z.up=Z.up..o end end
return Z
end
local function dx(c,j)local hv=a.st.houses
local Z=hv and hv[jn(c,j)]if Z and Z.k==c.plots[j]&63 then return Z end
end
local function jE(c,j)return dx(c,j)or jx(c,j)end
local function h4(c,j)local ab=a.st.hero.home;return ab~=nil and ab.own==true and ab.town==c.id and ab.plot==j end
local function hX(c,j)local Z=dx(c,j)if not Z then
local f,g=w.at(c,j)Z=jx(c,j)if a.st.plans then a.st.plans[jn(c,j)]=nil end
local fX=f.cap==0 and a.Biz and a.Biz.cells(c,j)or''for o in fX:gmatch('.')do
local av=Z.r[#Z.r]if#av<rL and(#Z.r==1 or#av<#Z.r[#Z.r-1])then Z.r[#Z.r]=av..o
elseif#Z.r<rK then Z.r[#Z.r+1]=o end
end
if f.cap<=8 and w.numOf(g)>0 and not h4(c,j)then Z.m,Z.q=1,L(f.cap,w.numOf(g))end
a.st.houses=a.st.houses or{}a.st.houses[jn(c,j)]=Z
end
Z.own=w.ownerOf(c.plots[j])==2 or nil
return Z
end
aP.ensure=hX
local function qV(c,j,k)local g=c.plots[j]local az=w.numOf(g)if k==az then return end
a.st.outside=a.st.outside+az-k
c.plots[j]=g&~(255<<8)|k<<8
w.touch(c)end
local function dB(c,j,Z,cA,f)if f.cap>8 then return nil end
if w.condOf(c.plots[j])<3 then return 0 end
if Z.m==1 and not cA then return L(f.cap,Z.q or 3)end
return L(f.cap-(cA and 1 or 0),b7(Z.r,'r')+4*b7(Z.r,'d'))end
local function k5(c,j,Z,g1)if not w.isOpen(c,j)then return end
local f,g=w.at(c,j)local r=dB(c,j,Z,h4(c,j),f)if not r then return end
local k=w.numOf(g)if k>r or g1 and k<r then qV(c,j,r)end
end
local function xU(c,Z,fI,jd)local m
if jd then
m=fI*(cj(Z,'f')and 102 or 85)//100
else
local Dh=cj(Z,'f')and 120 or 100
local bF=w.pop(c)local K=(b7(Z.r,'r')*100+b7(Z.r,'d')*150)*Dh//100
+b7(Z.r,'s')*(bF<150 and 70 or bF<1500 and 110 or 140)+b7(Z.r,'p')*(cj(Z,'p')and 150 or 110)if K==0 then return 0 end
m=fI*K//(fd(Z.r)*100)if m>fI*5//4 then m=fI*5//4 end
end
return m
end
local function h_(c,j,cA)local f,g=w.at(c,j)
if not f or f.cap==0 or w.stageOf(g)~=0 then return 0 end
local a2=w.condOf(g)if a2<3 then return 0 end
local Z=dx(c,j)local fI=(af.cost(f)+(Z and Z.inv or 0))//500
local zv=70+a2*3
local g8=w.numOf(g)if f.cap>8 then
local m=fI*g8//f.cap*zv//100
if cA then local k=fd((Z or jx(c,j)).r);m=m*(k-1)//k end
return m
end
Z=Z or jx(c,j)local r=dB(c,j,Z,cA,f)local m=xU(c,Z,fI,Z.m==1 and not cA)if r>0 then m=m*L(g8,r)//r end
return m*zv//100
end
aP.income=h_
local function p5()
local q=a.st
local ab=q and q.hero and q.hero.home
if not(ab and ab.own)then return end
local c=q.towns[ab.town]if not w.isOpen(c,ab.plot)then return end
local f=w.at(c,ab.plot)if not f or f.cap==0 then return end
return jE(c,ab.plot),c,ab.plot
end
local kt={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local vG={stove='s',garden='g',furn='f',power='p',pipes='w'}function aP.has(ah)local Z=p5()
if not Z then return false end
if vG[ah]then return cj(Z,vG[ah])end
return kt[ah]~=nil and b7(Z.r,kt[ah])>0
end
local ov,G2,jH,ua=w.price,w.fix,w.yield,w.rent
local function uH(c,j)local x=a.st.wall and a.st.wall[jn(c,j)]
return x and x//8==c.plots[j]&63 and x%8 or nil
end
aP.wallOf=uH
function aP.walls()return pf end
function aP.setWall(c,j,r)a.st.wall=a.st.wall or{};a.st.wall[jn(c,j)]=(c.plots[j]&63)*8+r end
function w.wear(c,j)local r=uH(c,j);return r and pf:get(r)[3]or 100 end
function aP.cost(c,f,ca,r)return pu(d4(ca,f,r and pf:get(r)[2])+(f.cap>0 and sr(((is:get(f.id)or is:get('hut'))[1]).up)or 0),c)end
function aP.plan(f)return(is:get(f.id)or is:get('hut'))[1]end
local function l6(c,j)local f=w.at(c,j)
local Z=dx(c,j)local r=uH(c,j)return pu(Z and d4(Z.r,f,r and pf:get(r)[2])+sr(Z.up)or af.cost(f),c)end
function w.price(c,j)local f,g=w.at(c,j)local x
if not f or w.condOf(g)==0 then x=ov(c,j)else
x=l6(c,j)//100*(30+w.condOf(g)*7)
if w.stageOf(g)==2 then x=x//5*3 end
x=x+w.land(c)end
local fA=w.spot(c,j)return x//100*fA+x%100*fA//100
end
function w.fix(c,j)return w.at(c,j)and l6(c,j)//25 or 0 end
function w.yield(c,j)local f,g=w.at(c,j)if not f then return 0 end
if f.id=='offices'then
if w.stageOf(g)~=0 or w.condOf(g)<3 then return 0 end
local bF=w.pop(c)return w.price(c,j)//500*(bF<600 and 80 or bF<3000 and 100 or 125)//100
end
if f.cap==0 then
local m=jH(c,j)if m>0 then local Z,gB=p5();if Z and gB==c and b7(Z.r,'f')>0 then m=m+m//20 end end
return m
end
if w.ownerOf(g)~=2 then return jH(c,j)end
return h_(c,j,false)end
function w.rent(c,f,j)local x=ua(c,f,j)local Z=j and dx(c,j)if Z and Z.inv>0 then x=x+x*#Z.up*3//100 end
return x
end
local function uS(f)return f.cap>0 and f.cap<=30 end
local function k1(c,j,K)local b=a.st.hero
if b.town~=c.id then a.note(d(-930));return false end
if w.ownerOf(c.plots[j])~=2 then a.note(d(-656));return false end
if w.condOf(c.plots[j])<4 then a.note(d(-1433));return false end
if b.cash<K then a.note(d(-1434)..a.money(K-b.cash)..'.');return false end
return true
end
local function yq(Z)return fd(Z.r)-xT(Z.r)end
local function FK(c,j,y,o,cy)local Z=hX(c,j)local f=w.at(c,j)
local aJ,v=Z.r[y],it[cy]local az=aJ and aJ:sub(o,o)if not v or not az or az==''or az==cy then return false end
if v[7]and not uS(f)then a.note(d(-1435));return false end
if v[6]and a.year()<v[6]then a.note(d(-1436)..v[6]..d(-1437));return false end
if v[5]and y>1 then a.note(d(-1438));return false end
local DS,cf=cy:find('[rdsp]')~=nil,az:find('[rdsp]')~=nil
if DS and not cf and h4(c,j)and yq(Z)<=1 then a.note(d(-1439));return false end
local K=v[3]*Q
if not k1(c,j,K)then return false end
a.pay('hero',{c.id,'biz'},K,'build')Z.r[y]=aJ:sub(1,o-1)..cy..aJ:sub(o+1)Z.inv=N(0,Z.inv+K-yM(az))E.fx({mood=3})k5(c,j,Z)return true
end
local function px(Z,f,y,eE)local l=Z.r
if not(uS(f)and fd(l)<A6 or eE and fd(l)<rL*rK)then return false end
if y==#l+1 then return y<=rK end
return l[y]~=nil and#l[y]<(y==1 and rL or#l[y-1])end
local function rY(c,f,y)return kq*(y==1 and ve or 100)//100*(u4[f.id]or 100)//100*w.loc(c)//100 end
local function vS(c,j,y)local f=w.at(c,j)local Z=hX(c,j)local K=rY(c,f,y)if not px(Z,f,y,f.cap==0 and a.Biz and a.Biz.of(c,j))or not k1(c,j,K)then return false end
a.pay('hero',{c.id,'biz'},K,'build')Z.r[y]=(Z.r[y]or'')..'e'
Z.inv=Z.inv+K
a.note((y>1 and d(-1440)or d(-1441))..fd(Z.r)..'.')return true
end
local function tF(c)return w.pop(c)>=600 end
local function Aa(aC,c)if aC[1]=='s'then return not tF(c)and d(-1442)or a.year()>=1950 and d(-1443)or a.T(aC[2])end
return a.T(aC[2])end
local function FJ(c,j,y,o,p)local Z=hX(c,j)local f=w.at(c,j)
local v=it[Z.r[y]:sub(o,o)]local by=t3(Z,y,o)if not v or p<=by then return false end
if p==3 and(f.id=='hut'or aP.wallOf(c,j)==1)then a.note(d(-1444));return false end
local K=v[3]*Q*(pc[p]-pc[by])//100
if not k1(c,j,K)then return false end
a.pay('hero',{c.id,'biz'},K,'build')Z.ql=Z.ql or{}local aJ=Z.ql[y]or''while#aJ<#Z.r[y]do aJ=aJ..'1'end
Z.ql[y]=aJ:sub(1,o-1)..p..aJ:sub(o+1)Z.inv=Z.inv+K
E.fx({mood=3})return true
end
local function Cu(c,j,cy)
local aC=kv[cy]local Z=hX(c,j)if cj(Z,cy)then return false end
if aC[5]and a.year()<aC[5]then a.note(d(-1436)..aC[5]..d(-1437));return false end
if not k1(c,j,aC[3]*Q)then return false end
a.pay('hero',{c.id,'biz'},aC[3]*Q,'build')Z.up=Z.up..cy
Z.inv=Z.inv+aC[3]*Q
E.fx({mood=8})a.note(Aa(aC,c)..d(-1445))return true
end
local function C_(c,j)local q,b=a.st,a.st.hero
local Z=jE(c,j)if not(h4(c,j)and b.town==c.id and b7(Z.r,'w')>0)then return false end
if b.did.bench==q.day then a.note(d(-1446));return false end
local gP=E.tire(15)if b.energy<gP+5 then a.note(d(-1447));return false end
if q.min+180>a.DAY then a.note(d(-466));return false end
local K=16+b.skill//4+a.rnd(8)if c.folk<K then a.note(d(-1448));return false end
q.min=q.min+180
b.energy=b.energy-gP
b.did.bench=q.day
a.pay({c.id,'folk'},'hero',K,'wages')b.bench=(b.bench or 0)+1
local xl=b.bench%4==0 and b.skill<60
if xl then b.skill=b.skill+1 end
a.note(d(-1449)..a.money(K)..(xl and d(-1450)or''))
return true
end
local function GB(c,j)local b=a.st.hero
if b.town~=c.id then a.note(d(-930));return end
if not w.isOpen(c,j)then a.note(d(-1451));return end
local Z=hX(c,j)if h4(c,j)then return end
if yq(Z)==0 then a.note(d(-1452));return end
Z.m=0
b.home={town=c.id,plot=j,own=true}
k5(c,j,Z)a.note(d(-662))end
local function Ac(c,j,bO)local b=a.st.hero
if b.town~=c.id then a.note(d(-930));return end
if w.condOf(c.plots[j])<3 or not w.isOpen(c,j)then a.note(d(-1453));return end
local Z=hX(c,j)local cA=h4(c,j)if cA then b.home=nil end
Z.m=bO
k5(c,j,Z)a.note(cA and d(-1454)or bO==1 and d(-1455)or d(-1456))
end
local function et(z,a8)local i=T.by[z]if not i then return end
local dl=i.run
i.run=function(b,c,j,h)local bn=(z=='sell_home'or z=='move_in')and(z=='sell_home'and b.home.plot or h or(T.ownHome(c)))or h
local F=dl(b,c,j,h)a8(c,bn)return F
end
end
local function sg(c,j)local f=w.at(c,j);if f and f.cap>0 then local Z=hX(c,j);if h4(c,j)then Z.m=0;k5(c,j,Z)end end end
local function zt(c,j)local Z=dx(c,j);if Z then Z.own=nil;if Z.inv==0 then a.st.houses[jn(c,j)]=nil end end end
et('buy',sg);et('buy_home',sg);et('move_in',sg)et('sell',zt);et('sell_home',zt)local function b1()local hv,R=a.st.houses,{}if hv then for I in pairs(hv)do R[#R+1]=I end end
table.sort(R)return R
end
local function an(u)a.Self.apply(u,{why='tired',from='world'})end
if am then
am.def('house_lodger',{t={'0Mn','0Mn'},x={'0Mo','0Mo'},
o={{{'0Mp','0Mp'},function()an({mood=20,fame=2});return d(-1460)end},{function()return cn(d(-1461))end,function()
local c=E.town()if c.folk>=6*Q then a.pay({c.id,'folk'},'hero',6*Q,'profit')end
an({mood=4});return d(-1462)end},{{'0Mt','0Mt'},function()an({mood=-4});return d(-1464)end}}})
end
a.on('week',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local gp=q.day//7
local gB=q.towns[b.town]for j=1,#gB.plots do
local g=gB.plots[j]if g>>16&3==2 and g>>6&3==0 and af.list[g&63]and af.list[g&63].cap>0 and not dx(gB,j)then hX(gB,j)end
end
local lM=0
for C,I in ipairs(b1())do
local Z=q.houses[I]local c,j=q.towns[I//1000],I%1000
local g=c and c.plots[j]or 0
local aQ=g>>16&3==2
local h1=af.list[g&63]if g&63~=Z.k or w.condOf(g)==0 or not aQ and Z.inv==0 or not aQ and h1 and h1.cap==0 then q.houses[I]=nil
elseif h1 and h1.cap==0 then
elseif not aQ then Z.own=nil
else
Z.own=true
lM=lM+1
local f=w.at(c,j)local cA=h4(c,j)if cA and Z.m~=0 then Z.m=0 end
local a2=w.condOf(g)local r=w.isOpen(c,j)and dB(c,j,Z,cA,f)if r then
local k=w.numOf(g)
if a2<3 and k>0 then
qV(c,j,0)a.news({'0Mv','0Mv'},0,w.pair(c))elseif k>r then qV(c,j,r)elseif k<r then
local o=w.scan(c)local aX=35+a2*5+(cj(Z,'f')and 10 or 0)-(o.cap-o.res>o.cap//4 and 20 or 0)
if a.hash(q.seed,gp,I,78)%100<aX then
qV(c,j,r)a.news({'0Mw','0Mw'},0,w.pair(c))end
end
if Z.m~=1 and w.numOf(c.plots[j])>0 then
Z.w=(Z.w or 0)+(b7(Z.r,'d')>0 and 3 or 2)
if Z.w>=288 then
Z.w=0
if a2>1 then
c.plots[j]=w.setCond(c.plots[j],a2-1);w.touch(c)a.news({'0Mx','0Mx'},0,w.pair(c),a2-1)
end
end
end
end
if cA then
local m=h_(c,j,true)if m>0 and c.folk>=m then
a.pay({c.id,'folk'},'hero',m,'profit')a.news({'0My','0My'},0,a.money(m))end
end
if gp%4==0 and lM>1 then
local iS=L(b.cash,4*Q)
if iS>0 then a.pay('hero',{c.id,'gov'},iS,'tax')end
end
end
end
local Z,c=p5()if Z and c.id==b.town then
local A=a.month()local zl=b7(Z.r,'o')if zl>0 and b.skill<70 then b.skill=L(70,b.skill+L(2,zl))end
local xs=(b7(Z.r,'g')>0 and 1 or 0)+(cj(Z,'s')and(A>=11 or A<=3)and 1 or 0)+(cj(Z,'w')and 2 or 0)+(cj(Z,'y')and 1 or 0)
if xs>0 then E.fx({health=xs})end
if cj(Z,'g')and A>=5 and A<=10 and b.stock<12 then b.stock=b.stock+2 end
end
end)a.on('night',function(c0)local b=a.st.hero
if c0~='home'or not b or b.dead then return end
local Z,c=p5()if not Z or c.id~=b.town then return end
local l=Z.r
if b7(l,'b')==0 and b.energy>85 then b.energy=85 end
local da=(b7(l,'l')>0 and 2 or 0)+(cj(Z,'p')and 2 or 0)+(cj(Z,'o')and 1 or 0)+math.min(3,C7(Z)//2)+(b7(l,'g')>0 and 1 or 0)+(b7(l,'a')>0 and 3 or 0)-(b7(l,'p')>0 and 2 or 0)if da~=0 then E.fx({mood=da})end
if b7(l,'k')>0 then E.fx({food=5})end
if b7(l,'a')>0 or cj(Z,'w')then b.clean=100 end
end)local ae,dY=aq.path,aq.mark
local function bm(h,m,r,b)ae({h,m,h+r,m,h+r,m+b,h,m+b,h,m});dY({h,m,h+r,m,h+r,m+b,h,m+b})end
local function ct(h,m,r,b)
local g,b9={},false
if r>=b then for f=0,b-1 do local i,e=h,h+r-1;if b9 then i,e=e,i end;b9=not b9;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
else for f=0,r-1 do local i,e=m,m+b-1;if b9 then i,e=e,i end;b9=not b9;g[#g+1]=h+f;g[#g+1]=i;g[#g+1]=h+f;g[#g+1]=e end end
ae(g);dY({h,m,h+r-1,m,h+r-1,m+b-1,h,m+b-1})end
local function gk(h,m,r,b,b2)aq.hatch(h,m,h+r,m,h+r,m+b,h,m+b,b2 or 3)end
local function ca(h,m,r,b,b2)aq.hatch(h,m,h,m+b,h+r,m+b,h+r,m,b2 or 3)end
local function hp(h,m,l)local g,b9={},false
for f=-l,l do local p=aV((l*l-f*f)^0.5+0.5);local i,e=h-p,h+p;if b9 then i,e=e,i end;b9=not b9;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
ae(g);dY({h-l,m-l,h+l,m-l,h+l,m+l,h-l,m+l})end
local function ee(h,m,l)local g={};for f=0,10 do local i=f*math.pi/5;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*math.sin(i)end;ae(g)end
local function bz(h,t,zo)hp(h,t-(zo and 15 or 20),2)if zo then ct(h-2,t-12,5,7);ae({h+2,t-6,h+7,t-6,h+7,t,h+8,t,h+8,t-7,h+2,t-7})else ct(h-2,t-17,5,9);ae({h-2,t-8,h-2,t,h-1,t,h-1,t-8,h+2,t-8,h+2,t,h+1,t,h+1,t-8})end
end
local function jw(h,m,r,b)ae({h+2,m+b-3,h+r*0.4,m+4,h+r*0.6,m+b-5,h+r*0.75,m+5,h+r-2,m+b-3});bm(h,m,r,b)end
local function rl(h,m,r,b)ae({h+r/2,m,h+r/2,m+b,h+r/2,m+b*0.4,h,m+b*0.4,h+r,m+b*0.4})ae({h+1,m,h+4,m+b*0.5,h+1,m+b,h+2,m,h+1,m+b});ae({h+r-1,m,h+r-4,m+b*0.5,h+r-1,m+b,h+r-2,m,h+r-1,m+b})bm(h,m,r,b);ae({h-2,m+b+1,h+r+2,m+b+1})end
local function qe(h,m,k)ae({h,m,h,m+k,h-5,m+k+5,h+5,m+k+5,h,m+k,h-3,m+k+4,h+3,m+k+4})end
local cW=1900
local cb={}function cb.b(h,r,c,t,n)local e=L(r-4,46)ct(h+2,t-20,3,20);bm(h+5,t-15,9,5);gk(h+15,t-14,e-18,8,3);bm(h+5,t-14,e-6,9);ct(h+e-2,t-12,2,12);ae({h+5,t-4,h+e-2,t-4})
if r>58 then bm(h+r-12,t-11,10,11);ae({h+r-7,t-11,h+r-7,t-16,h+r-11,t-16,h+r-9,t-22,h+r-5,t-22,h+r-3,t-16,h+r-7,t-16})end
rl(h+aV(r/2)-7,c+6,15,17)end
function cb.k(h,r,c,t,n,qm)ae({h+9,t-27,h+7,t-31,h+10,t-34,h+8,t-38})ct(h+6,t-25,9,4);bm(h+2,t-20,17,20);ct(h+6,t-12,9,7);ae({h+4,t-16,h+17,t-16})
if qm and r>50 then bm(h+21,t-33,13,33);ae({h+21,t-22,h+34,t-22});ct(h+23,t-19,2,6);h,r=h+14,r-14 end
local p=h+24
if r>44 then ae({p,t,p,t-13,p-2,t-13,h+r-3,t-13,h+r-3,t-14,p-2,t-14,p-2,t-13});ae({h+r-6,t-13,h+r-6,t});ee(p+7,t-17,2);bm(p+13,t-19,4,5)end
local m=c+15
for f=0,2 do bm(h+r-8-f*7,m-6-f%2*2,4,6+f%2*2)end
ae({h+r-26,m,h+r-2,m,h+r-2,m+1,h+r-26,m+1})end
function cb.l(h,r,c,t,n)if r>60 then
if cW>=1955 then bm(h+r-17,t-20,15,12);bm(h+r-15,t-18,9,8);ae({h+r-10,t-20,h+r-14,t-28,h+r-10,t-20,h+r-5,t-27})else bm(h+r-16,t-20,14,12);ca(h+r-14,t-18,10,8,2)end
ae({h+r-15,t-8,h+r-15,t,h+r-15,t-8,h+r-4,t-8,h+r-4,t})end
bz(h+16,t-2,true)local e=L(r-8,42)bm(h+2,t-14,5,12);bm(h+e-2,t-14,5,12);bm(h+7,t-9,e-9,6);gk(h+8,t-19,e-11,9,5);bm(h+7,t-20,e-9,12)ae({h+4,t-2,h+4,t});ae({h+e,t-2,h+e,t})
jw(h+aV(r/2)-10,c+8,20,13)end
function cb.o(h,r,c,t,n)local e=r>52 and r-22 or r-4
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
function cb.w(h,r,c,t,n)local e=L(r-4,48)ct(h+8,t-22,10,5);ae({h+13,t-22,h+13,t-27,h+9,t-27,h+17,t-27});bm(h+e-16,t-23,11,6)ct(h+2,t-17,e,3);ct(h+5,t-14,3,14);ct(h+e-4,t-14,3,14);ae({h+8,t-5,h+e-4,t-5})
local m=c+10
ae({h+6,m,h+20,m+4,h+20,m+9,h+18,m+7,h+16,m+8,h+14,m+6,h+12,m+7,h+10,m+5,h+8,m+5,h+6,m})ct(h+25,m,8,4);ae({h+28,m+4,h+28,m+14,h+29,m+14,h+29,m+4});ae({h+38,m,h+38,m+8,h+36,m+13,h+40,m+13,h+39,m+8,h+39,m})end
function cb.n(h,r,c,t,n)
local e=L(r-16,36)for f=0,5 do local p=h+3+f*e/5;ae({p,t-4,p,t-20})end
ae({h+2,t-20,h+3+e,t-20,h+3+e,t,h+3+e,t-4,h+2,t-4,h+2,t,h+2,t-20});ct(h+5,t-9,e-4,4)bm(h+r-9,t-7,7,7);bm(h+r-8,t-14,6,6);hp(h+r-14,t-3,3)local o=h+aV(e/2)ae({o,c,o,c+8,o-12,c+10,o-12,c+15,o-14,c+18,o-10,c+18,o-12,c+15,o-12,c+10,o,c+8,o,c+17,o-2,c+20,o+2,c+20,o,c+17,o,c+8,o+12,c+10,o+12,c+15,o+10,c+18,o+14,c+18,o+12,c+15})
end
function cb.g(h,r,c,t,n)local o=h+13
ae({o,c,o,c+12});bm(o-6,c+12,12,26);gk(o,c+13,6,24,2);bz(h+29,t)if r>46 then local p=h+r-13;ct(p-2,t-6,3,6);ct(p+8,t-6,3,6);ae({p,t-3,p+9,t-3})end
ae({h+r-12,c+8,h+r-12,t-12,h+r-4,t-12,h+r-4,c+8,h+r-4,c+14,h+r-12,c+14,h+r-12,c+20,h+r-4,c+20,h+r-4,c+26,h+r-12,c+26})
end
function cb.f(h,r,c,t,n)local e=L(r-6,44)bz(h+12,t-1,true);bm(h+23,t-22,12,6);ae({h+25,t-22,h+25,t-28,h+33,t-28,h+33,t-22})ct(h+16,t-16,e-14,3);bm(h+e-10,t-13,11,12);ae({h+e-10,t-7,h+e+1,t-7});ae({h+18,t-13,h+18,t})jw(h+aV(r/2)-13,c+7,26,15)
end
function cb.r(h,r,c,t,n)local e=L(r-14,36)ct(h+2,t-16,2,16);bm(h+4,t-13,7,4);bm(h+4,t-11,e-4,6);gk(h+12,t-11,e-13,5,4);ae({h+e,t-5,h+e,t})bm(h+r-11,t-9,10,9);ae({h+r-8,t-9,h+r-8,t-12,h+r-4,t-12,h+r-4,t-9})if n%2==0 then bz(h+r-6,t-10)end
rl(h+aV(r/2)-8,c+6,15,16)end
function cb.d(h,r,c,t,n)local k=r>62 and 2 or 1
local e=k==2 and aV((r-8)/2)or L(r-4,46)for f=0,k-1 do
local p=h+2+f*(e+4)for B=0,1 do
local m=t-6-B*20
bm(p+3,m-7,7,4);bm(p+2,m-4,e-4,5)if(n+f+B)%3~=0 then hp(p+8,m-8,2);gk(p+12,m-9,e-17,6,2);ae({p+11,m-4,p+12,m-9,p+e-5,m-8,p+e-3,m-4})end
end
ct(p,t-36,2,36);ct(p+e-2,t-36,2,36)end
end
function cb.s(h,r,c,t,n)local e=L(r-6,40)bz(h+e-8,t-10);bm(h+8,t-24,10,3);ae({h+13,t-21,h+13,t-17})ct(h+3,t-17,e,2);ca(h+4,t-14,e-2,14,5);bm(h+4,t-15,e-2,15)for f=0,1 do
local m=c+13+f*12
for p=0,aV((r-8)/8)-1 do local b=4+(p*3+f+n)%4;if(p+f)%3==0 then ct(h+4+p*8,m-b,5,b)else bm(h+4+p*8,m-b,5,b)end end
ae({h+2,m,h+r-3,m,h+r-3,m+1,h+2,m+1})end
end
function cb.p(h,r,c,t,n)local o=h+16
ee(o,t-22,10);ee(o,t-22,4);for f=0,3 do local i=f*math.pi/4;ae({o-10*math.cos(i),t-22-10*math.sin(i),o+10*math.cos(i),t-22+10*math.sin(i)})end
ae({o-4,t-32,h+r-14,c+9,h+r-12,c+13,o+8,t-14});ee(h+r-12,c+10,4)bm(h+4,t-12,24,12);gk(h+5,t-11,22,10,3)if r>42 then bz(h+r-12,t)end
if r>60 then bm(h+r-32,t-8,9,8);bm(h+r-30,t-15,8,7)end
end
function cb.a(h,r,c,t,n)ae({h+9,t-25,h+9,c});ae({h+11,t-25,h+11,c})
for f=0,2 do hp(h+6+f*4,t-24-f%2*2,2)end
ct(h+5,t-11,9,6);bm(h+2,t-21,16,21)for f=0,2 do local p=h+22+f*7;ae({p,t-32,p+3,t-36,p,t-40,p+3,t-44,p,t-48})end
local e=L(r-24,44)local p=h+r-e
bz(p+e-12,t-23,true)ct(p+aV(e/2),t-23,e-aV(e/2),3);ct(p,t-11,e,3)
ae({p+e-2,t-20,p+e-2,t});ae({p+aV(e/2)+1,t-20,p+aV(e/2)+1,t-11});ae({p+2,t-8,p+2,t})if r>52 then bm(p+5,t-18,9,7);ae({p+5,t-15,p+14,t-15});ae({p+9,t-18,p+6,t-25,p+9,t-18,p+9,t-27,p+9,t-18,p+13,t-25})end
end
function cb.c(h,r,c,t,n)local e=L(r-4,66)
local i=h+2
hp(i+aV(e*0.22),t-5,5);hp(i+aV(e*0.78),t-5,5)ae({i+e*0.34,t-17,i+e*0.4,t-25,i+e*0.68,t-25,i+e*0.76,t-17});ae({i+e*0.54,t-25,i+e*0.54,t-8})ct(i+e-3,t-14,3,3);ae({i+e*0.46,t-13,i+e*0.5,t-13})ae({i,t-7,i,t-15,i+4,t-17,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7,i,t-7})
dY({i,t-7,i,t-16,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7})ee(h+8,c+11,6);ee(h+8,c+11,3)local m=c+16
for f=0,2 do bm(h+r-9-f*8,m-8,6,8)end
ae({h+r-28,m,h+r-2,m,h+r-2,m+1,h+r-28,m+1})end
function cb.A(h,r,c,t,n)
qe(h+aV(r/2),c,6)local e=aV(r/2)-6
for f=0,1 do
local p=h+3+f*(e+4)bm(p,t-9,e,4);ae({p+1,t-5,p+1,t,p+1,t-5,p+e-1,t-5,p+e-1,t})if(n+f)%2==0 then bz(p+8,t-4,true)end
end
if r>60 then rl(h+4,c+6,12,18)end
end
function cb.T(h,r,c,t,n)local o=h+aV(r/2)
bm(o-14,t-14,28,14);gk(o-13,t-13,26,4,2)ae({o,t-16,o,t-36,o,t-30,o-6,t-30,o+6,t-30})for f=-1,1,2 do local p=o+f*11;ct(p-1,t-22,3,8);ae({p,t-23,p,t-27})end
ae({o-8,c+26,o-8,c+10,o-4,c+5,o+4,c+5,o+8,c+10,o+8,c+26,o-8,c+26})end
function cb.U(h,r,c,t,n)
local o=h+aV(r/2)ae({o,c,o,c+6})ae({o-11,c+26,o-8,c+12,o-4,c+6,o+4,c+6,o+8,c+12,o+11,c+26,o-11,c+26});hp(o,c+29,2)ae({o+7,c+26,o+7,t-3,o+5,t,o+9,t})end
function cb.J(h,r,c,t,n)bm(h+4,c+6,L(38,r-10),18);ae({h+8,c+11,h+20,c+11,h+8,c+16,h+26,c+16})
for f=0,1 do
local p=h+6+f*26
if p+20<h+r then ct(p,t-12,18,3);ae({p+2,t-9,p+2,t,p+2,t-9,p+16,t-9,p+16,t});bz(p+9,t-1,true)end
end
end
function cb.H(h,r,c,t,n)for f=0,r>66 and 1 or 0 do
local p=h+2+f*34
ct(p,t-16,2,16);bm(p+2,t-11,28,5);ae({p+29,t-6,p+29,t})
if(n+f)%2==0 then hp(p+7,t-14,2);gk(p+10,t-15,18,4,2)end
end
ae({h+r-8,c+6,h+r-8,c+18,h+r-8,c+11,h+r-13,c+11,h+r-3,c+11})end
function cb.I(h,r,c,t,n)bm(h+4,t-14,32,4);ae({h+8,t-10,h+8,t,h+8,t-10,h+32,t-10,h+32,t});gk(h+8,t-18,22,4,2)
qe(h+20,c,9);if r>48 then bz(h+r-10,t)end
end
function cb.K(h,r,c,t,n)bm(h+3,t-9,24,5);if n%2==0 then bz(h+12,t-4,true)end
for p=h+r-30,h+r-4,5 do ae({p,c+2,p,t})end
ae({h+r-32,c+18,h+r-2,c+18})end
function cb.N(h,r,c,t,n)bz(h+14,t-12)
ct(h+2,t-16,r-4,3);bm(h+2,t-13,r-4,13)for p=h+6,h+26,5 do ae({p,t-16,p,t-34})end
ae({h+4,t-34,h+28,t-34})if r>50 then bz(h+r-12,t)end
end
function cb.F(h,r,c,t,n)for f=0,N(1,aV((r-6)/14))-1 do
for B=0,(n+f)%3 do local i,e=h+3+f*14,t-12-B*12;bm(i,e,12,12);ae({i,e,i+12,e+12})end
end
end
function cb.O(h,r,c,t,n)local o=h+aV(r/2)bm(o-16,t-34,32,34);bm(o-13,t-31,26,28);ee(o,t-17,7);ae({o-7,t-17,o+7,t-17,o,t-17,o,t-24,o,t-10})end
function cb.V(h,r,c,t,n)ct(h,c,r,4);ct(h,t-8,r,3)ae({h+2,c+4,h+12,t-11,h+2,t-11});ae({h+r-2,c+4,h+r-12,t-11,h+r-2,t-11})
bz(h+aV(r/2),t-8)end
function cb.Z(h,r,c,t,n)ct(h+3,t-15,r-8,3);ae({h+5,t-12,h+5,t,h+5,t-12,h+r-7,t-12,h+r-7,t})for f=0,2 do local p=h+9+f*10;ae({p,t-15,p-4,t-20,p-1,t-24,p-1,t-29,p+1,t-29,p+1,t-24,p+4,t-20,p,t-15})end
for f=0,3 do bm(h+6+f*8,c+8,5,7)end
ae({h+4,c+15,h+40,c+15})end
function cb.B(h,r,c,t,n)bm(h+4,t-28,26,28);ee(h+17,t-19,4);ct(h+8,t-8,18,5)ae({h+24,t-28,h+24,c+6,h+r-4,c+6})if r>46 then bz(h+r-10,t)end
end
function cb.W(h,r,c,t,n)for f=0,1 do local i=h+3+f*14;bm(i,t-10,12,10);ae({i+2,t-7,i+10,t-7})end
bm(h+10,t-20,12,10)if r>54 then local p=h+r-28;bm(p,t-16,20,9);ae({p+2,t-7,p+2,t,p+2,t-7,p+17,t-7,p+17,t});bm(p+18,t-20,7,6)end
end
function cb.M(h,r,c,t,n)bm(h+4,t-30,24,30);gk(h+9,t-16,14,8,2);ae({h+8,t-30,h+12,c+4,h+20,c+4,h+24,t-30})
ae({h+r-18,c,h+r-18,t-26});ae({h+r-26,t-26,h+r-10,t-26,h+r-13,t-18,h+r-23,t-18,h+r-26,t-26})if r>50 then bz(h+36,t)end
end
function cb.Y(h,r,c,t,n)ct(h+3,t-14,r-8,3);for p=h+6,h+r-8,9 do ee(p,t-9,3)end
for p=h+8,h+r-12,14 do bm(p,t-21,7,7)end
bz(h+r-10,t-14);ae({h+4,c+8,h+r-4,c+8});qe(h+aV(r/2),c+8,4)end
function cb.R(h,r,c,t,n)for p=h+4,h+r-18,14 do bm(p,t-12,11,7);ae({p+1,t-5,p+1,t,p+10,t-5,p+10,t});hp(p+5,t-14,2)end
bz(h+r-8,t);rl(h+aV(r/2)-7,c+6,14,15)end
function cb.X(h,r,c,t,n)
bm(h+4,t-10,26,4);ae({h+8,t-6,h+8,t,h+26,t-6,h+26,t})ae({h+17,t-10,h+17,c+6,h+10,c+6});bm(h+6,c+6,9,12)ct(h+r-18,t-30,3,30);bm(h+r-15,t-30,12,26);bz(h+r-8,t)end
function cb.G(h,r,c,t,n)for p=0,(r-8)//10 do
local i,fj=h+5+p*10,20+(n+p)%3*6
ae({i,t,i,t-fj});ee(i,t-fj-4,4);ae({i,t-fj//2,i+4,t-fj//2-4})end
bm(h+1,t-4,r-2,4)end
function cb.Q(h,r,c,t,n)local A=h+r//2
bm(A-28,t-14,56,14);bm(A-31,t-17,62,3);ct(A-3,t-46,7,32);bm(A-14,t-51,28,5)for p=-1,1,2 do ae({A,t-54,A+p*10,t-64,A+p*18,t-58,A+p*24,t-18})end
ae({A,t-54,A,t-68})end
function cb.S(h,r,c,t,n)local A=h+r//2
bm(A-14,t-28,28,28);bm(A-18,t-32,36,4)ct(A-4,t-58,9,24);hp(A,t-64,5);ae({A+4,t-54,A+16,t-70});ae({A-4,t-54,A-12,t-42})ae({A-3,t-34,A-3,t-38});ae({A+3,t-34,A+3,t-38})
end
function cb.E(h,r,c,t,n)gk(h+2,t-34,r-4,34,3)local g={h+2,t-34}for p=0,(r-4)//12 do g[#g+1]=h+8+p*12;g[#g+1]=t-42;g[#g+1]=h+14+p*12;g[#g+1]=t-34 end
ae(g)end
function cb.L(h,r,c,t,n)aq.tree(h+14,0,64,true)ae({h+r-12,t,h+r-12,t-60});ae({h+r-12,t-60,h+r-18,t-60});ee(h+r-19,t-56,4)
local A=h+r//2+4
ct(A-16,t-14,32,4);ae({A-14,t-10,A-14,t});ae({A+14,t-10,A+14,t})ae({A-16,t-14,A-16,t-26,A+16,t-26});bz(A-4,t-10,true)end
function cb.C(h,r,c,t,n)local i,e=h+2,h+r-2
local g={i,t-46}for p=0,(e-i)//10 do g[#g+1]=i+p*10+5;g[#g+1]=t-40;g[#g+1]=math.min(e,i+p*10+10);g[#g+1]=t-46 end
ae(g);ae({i,t-46,i+8,t-60,e-8,t-60,e,t-46});ae({i+2,t-46,i+2,t});ae({e-2,t-46,e-2,t})bm(i+5,t-18,e-i-10,18)for p=0,3 do hp(i+12+p*9,t-22,4)end
bz(e-12,t-18)end
function cb.D(h,r,c,t,n)local g={h+2,t}for p=0,4 do g[#g+1]=h+2+p*(r-4)//5;g[#g+1]=t-10-p*11;g[#g+1]=h+2+(p+1)*(r-4)//5;g[#g+1]=t-10-p*11 end
g[#g+1]=h+r-2;g[#g+1]=t
ae(g)for p=0,4 do hp(h+7+p*(r-4)//5,t-16-p*11,3)end
end
function cb.P(h,r,c,t,n)ae({h+2,t-2,h+r-2,t-2});ae({h+r//2,t,h+r//2,t-6})if n%2==0 then bm(h+4,t-30,12,28);ae({h+4,t-30,h+10,t-24,h+10,t-2})end
hp(h+r//2+n%7*2,t-7,4);bz(h+r//2-14+n%5*3,t-2)
end
function cb.e(h,r,c,t,n)ae({h+r-14,t,h+r-9,t-34,h+r-8,t-34,h+r-3,t,h+r-8,t-34,h+r-6,t-14,h+r-12,t-14,h+r-10,t-24,h+r-7,t-24,h+r-5,t-6,h+r-13,t-6})bm(h+8,t-8,9,8);ae({h+8,t-8,h+12,t-14,h+17,t-8})ae({h,c+8,h+8,c,h,c+4,h+4,c,h,c+12,h+12,c})
end
local c2,pb=430,136
local d3
local function xN(l)local l3=0
for y=1,#l do l3=N(l3,#l[y])end
local bl=L(90,330//l3)local hc=L(76,(c2-pb-62)//#l)return l3,bl,hc,240-l3*bl//2
end
local function m7(h,r,m,a2,ab)local id=34
local i,e=h-9,h+r+9
local iG=L(aV(r/2)-4,34)if ab and a2>=3 then local g={};for p=0,3 do local bb,bp,l=h+r-18+p*8,m-id-14-p*5,2+p;for f=0,5 do g[#g+1]=bb-l*math.cos(f*1.05);g[#g+1]=bp-l*math.sin(f*1.05)end end;ae(g)end
if ab then bm(h+r-27,m-id-10,12,4);gk(h+r-21,m-id-6,5,22,2);bm(h+r-25,m-id-6,8,24)end
ee(h+aV(r/2),m-15,6);ae({h+aV(r/2)-6,m-15,h+aV(r/2)+6,m-15,h+aV(r/2),m-15,h+aV(r/2),m-21,h+aV(r/2),m-9});dY({h+aV(r/2)-7,m-22,h+aV(r/2)+7,m-22,h+aV(r/2)+7,m-8,h+aV(r/2)-7,m-8})for f=0,4 do
local bf=m-3-f*7
local O,jB=i+iG*(m-bf)/id,e-iG*(m-bf)/id
local g,p={O,bf},O+(f%2)*5
while p<jB-4 do g[#g+1]=p;g[#g+1]=bf;g[#g+1]=p;g[#g+1]=bf-4;g[#g+1]=p;g[#g+1]=bf;p=p+9 end
g[#g+1]=jB;g[#g+1]=bf
ae(g)end
ct(i-2,m-2,e-i+5,3)ae({i,m,i+iG,m-id,e-iG,m-id,e,m});ae({i+iG,m-id-1,e-iG,m-id-1})
dY({i,m,i+iG,m-id,e-iG,m-id,e,m})end
local function Da(h,r,m)ct(h-4,m-5,r+9,4)bm(h+r-30,m-22,18,17);ae({h+r-26,m-5,h+r-26,m-16,h+r-18,m-16,h+r-18,m-5})ae({h+16,m-5,h+16,m-34,h+8,m-30,h+24,m-30,h+16,m-30,h+16,m-25,h+10,m-25,h+22,m-25})
end
local function ln(Z,f,a2,c,ce)local l=Z.r
local l3,bl,hc,bA=xN(l)cW=a.year()local aN=tF(c)local qm=aN and cW>=1950
local yH,F6,n4=cj(Z,'p'),cj(Z,'s'),cj(Z,'g')local cq=f.open
aq.lod=0
aq.begin(0,pb-4,479,c2+20,1,0,0,c2)
aq.at(0,0)for y=#l,1,-1 do
local aE=c2-(y-1)*hc
local bG=aE-hc
local k=#l[y]for o=1,k do
local eb=l[y]:sub(o,o)local h=bA+(o-1)*bl
local n=ce+y*5+o*3
if cq then;(cb[eb]or cb.e)(h+5,bl-9,bG+4,aE,n,qm)if o==1 then ae({h-4,aE,h-4,aE-16,h-1,aE-16,h-1,aE});ae({h-16,aE-10,h-4,aE-10})end
if o==k then ae({h+bl+1,aE,h+bl+1,aE-16,h+bl+4,aE-16,h+bl+4,aE});ae({h+bl+4,aE-10,h+bl+16,aE-10})end
elseif yH and eb~='n'and eb~='s'and eb~='o'then qe(h+bl//2+(eb=='l'and 24 or eb=='f'and 22 or 0),bG+4,3)end
if not cq then
if a2<5 then local p=h+8+n*7%(bl-24);ae({p,bG+4,p+5,bG+12,p+1,bG+18,p+7,bG+27,p+4,bG+34});ae({p+5,bG+12,p+11,bG+15})end
;(cb[eb]or cb[a.Biz and a.Biz.alias(eb)or'e']or cb.e)(h+5,bl-9,bG+4,aE-5,n,qm)if F6 and eb~='k'and eb~='p'and aN and bl>70 then gk(h+bl-17,aE-14,11,8,2);ae({h+bl-17,aE-14,h+bl-6,aE-14,h+bl-6,aE-6,h+bl-17,aE-6,h+bl-17,aE-14})end
local g={}
for p=0,(bl-8)//7 do local i=h+4+p*7;g[#g+1]=i;g[#g+1]=aE-4;g[#g+1]=i+3;g[#g+1]=aE-1;g[#g+1]=i+3;g[#g+1]=aE-4 end
ae(g)ct(h-(o==1 and 2 or 1),bG,o==1 and 5 or 3,hc)if o==k then ct(h+bl-2,bG,5,hc)end
ct(h-2,aE-1,bl+5,3)if y==#l or o>#l[y+1]then ct(h-2,bG-1,bl+5,4)end
end
dY({h,bG,h+bl,bG,h+bl,aE,h,aE})end
local j9=l[y+1]and#l[y+1]or 0
if y<#l and k>j9 then
local i,e=bA+j9*bl+4,bA+k*bl
local g={}for p=0,(e-i)//8 do
local x=i+p*8
local u=L(e,x+8)g[#g+1]=x;g[#g+1]=bG-2;g[#g+1]=x;g[#g+1]=bG-13;g[#g+1]=u;g[#g+1]=bG-13;g[#g+1]=x;g[#g+1]=bG-13
g[#g+1]=x;g[#g+1]=bG-11;g[#g+1]=u;g[#g+1]=bG-11;g[#g+1]=x;g[#g+1]=bG-11;g[#g+1]=x;g[#g+1]=bG-2
end
ae(g)end
end
local zX=c2-#l*hc
if cq then elseif f.id=='block'then Da(bA,#l[#l]*bl,zX)else m7(bA,#l[#l]*bl,zX,a2,f.cap>0)end
if n4 then for p=0,11 do local h=70+p*31;ae({h,c2+14,h,c2+9,h-4,c2+6,h,c2+9,h+4,c2+6,h,c2+9,h,c2+5})end;ae({60,c2+15,420,c2+15})end
if n4 then aq.tree(60,0,46);aq.tree(24,0,58)else aq.tree(30,0,60);aq.tree(54,0,40,true)end
aq.tree(452,0,64,true);aq.tree(430,0,44,true)if yH then ae({400,c2,400,c2-150,402,c2-150,402,c2,402,c2-142,390,c2-142,413,c2-142});ae({413,c2-142,440,c2-132,479,c2-136})end
local ef=pb+40
ae({30,ef,36,ef-8,46,ef-7,52,ef-14,64,ef-12,70,ef-6,80,ef-6,84,ef,30,ef});ae({396,ef-20,401,ef-24,406,ef-20,411,ef-24,416,ef-20});ae({424,ef-10,428,ef-13,432,ef-10,436,ef-13,440,ef-10})ae({0,c2+1,479,c2+1});ae({0,c2+2,479,c2+2})
aq.hatch(0,c2+4,479,c2+4,470,c2+18,-9,c2+18,9)local F=aq.tidy(16)aq.out={}return F
end
local function oI(c,j,Z,a2)return table.concat({c.id,j,Z.k,a2<3 and 0 or a2<5 and 1 or 2,a.year(),Z.up,table.concat(Z.r,','),tF(c)and 1 or 0},';')
end
local function wP(c,j,Z)local f,g=w.at(c,j)local a2=w.condOf(g)local I=oI(c,j,Z,a2)if not(d3 and d3.key==I)then
d3=nil
d3={key=I,out=ln(Z,f,a2,c,a.hash(a.st.seed,jn(c,j),79)%97)}end
return d3.out
end
function aP.forget()d3=nil end
local function nF(cy)if cy=='e'then return d(-1469),d(-1470)end
if it[cy]then return a.T(it[cy][2]),a.cap(a.T(it[cy][4]))..'.'end
local h=cy:find('%u')and vL:get(cy)if h then return a.T(h[1]),a.T(h[2])end
local e=a.Biz and a.Biz.room(cy)if e then return e[1],e[2]end
return'?',''end
local function Ft(cy)return(nF(cy))end
local function zC(c,j,Z)local f,g=w.at(c,j)
if w.stageOf(g)==1 then return d(-1471)end
if w.stageOf(g)==2 then return d(-1472)end
local cA=h4(c,j)local m=h_(c,j,cA)if cA then return m>0 and d(-1473)..a.money(m)..d(-818)or d(-1474)end
if w.condOf(g)<3 then return d(-1475)end
if m>0 then return d(-1476)..a.money(m)..d(-1477)end
local r=dB(c,j,Z,false,f)if r and r>0 then return d(-1478)end
return d(-1479)end
local function Ax(c,j,Z,bO)local f,g=w.at(c,j)local a2=w.condOf(g)if a2<3 then return 0 end
local fI=(af.cost(f)+Z.inv)//500
local m=xU(c,Z,fI,bO==1)return m*(70+a2*3)//100
end
local function tc()
local q,a7,go=a.st,{},{}for C,c in ipairs(q.towns)do
for j=1,#c.plots do
if w.ownerOf(c.plots[j])==2 then
if not a7[c.id]then a7[c.id]={};go[#go+1]=c end
local O=a7[c.id];O[#O+1]=j
end
end
end
local ab=q.hero.home
if ab and ab.flat and not a7[ab.town]then a7[ab.town]={};go[#go+1]=q.towns[ab.town]end
return a7,go
end
aP.holdings=tc
as.estates=function(i)local q,b=a.st,a.st.hero
local a7,go=tc()local e={{'h',d(-850)}}if#go==0 then e[#e+1]={'t',d(-1480)};return e end
if not i and#go>1 then
for C,c in ipairs(go)do e[#e+1]={'b',w.name(c),function()s.go('estates',c.id)end,a.F(d(-1481),#a7[c.id]+(b.home and b.home.flat and b.home.town==c.id and 1 or 0))}end
return e
end
local c=q.towns[i or go[1].id]e[#e+1]={'s',w.name(c)}
local ab=b.home
if ab and ab.flat and ab.town==c.id then
e[#e+1]={'b',a.F(d(-996),ab.flat),s.link('home')}end
for C,j in ipairs(a7[c.id]or{})do
local f,g=w.at(c,j)local bo=b.town==c.id
if not f then
e[#e+1]={'b',d(-904),function()if bo then s.go('spot',j)else a.note(d(-1482))end end}
else
local cq=w.condOf(g)>0 and is:index(f.id)e[#e+1]={'g',{a.T(f.name),function()if cq then if bo then hX(c,j)end;s.go('house',{t=c.id,i=j,own=true})elseif bo then s.go('spot',j)else a.note(d(-1483))end
end},{d(-1484),function()s.mapAt(c,j)end}}local I=a.Biz and a.Biz.of and a.Biz.of(c,j)if I then e[#e][4]={d(-1485),function()s.go('biz_one',I)end}end
e[#e+1]={'s',f.cap>0 and w.condOf(g)>0 and zC(c,j,jE(c,j))..'.'or w.condOf(g)==0 and d(-1486)
or a.F(d(-1487),w.condOf(g))}end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0NG','0NG'},'estates',function()local C,go=tc();return#go>0 end}s.spotMore[#s.spotMore+1]=function(e,c,j)
local f,g=w.at(c,j)if not f or f.cap==0 or w.condOf(g)==0 or w.stageOf(g)==1 then return end
if w.ownerOf(g)==2 then
e[#e+1]={'b',d(-1489),function()hX(c,j);s.go('house',{t=c.id,i=j,own=true})end}
else
e[#e+1]={'b',d(-1490),function()s.go('house',{t=c.id,i=j})end}end
end
local bq={}local function dt(t,h,m,r,b,av,eW,a8,bv)t:rect(h,m,r,b)if bv then t:rect(h+1,m+1,r-2,b-2);t:rect(h+2,m+2,r-4,b-4)end
s.bold(h+5,m+3,av,s.width(av,16)>r-10 and 13 or 16)
if eW then s.text(h+5,m+22,eW,14)end
if a8 then s.hit(h,m,r,b,a8)end
end
local function cH(n,m,k)for p,ay in ipairs(s.wrap(n,17,444))do if p<=k then s.text(16,m+(p-1)*21,ay,17)end end
end
local function bc(t,i)local q,b=a.st,a.st.hero
local c,j=q.towns[i.t],i.i
local f,g=w.at(c,j)if not f or not is:index(f.id)or w.condOf(g)==0 then
s.bold(16,92,d(-1491),22)s.btn(16,140,200,50,d(-772),function()s.back()end)return
end
local Z=jE(c,j)local l=Z.r
local aQ=w.ownerOf(g)==2
local eE=f.cap==0 and a.Biz and a.Biz.of(c,j)local aF=aQ and b.town==c.id and(f.cap>0 or eE)local I=jn(c,j)if bq.key~=I then bq={key=I,f=1,c=1,up=i.own and aQ and'own'or nil}end
bq.f=V(bq.f,1,#l);bq.c=V(bq.c,1,#l[bq.f])local g1=uS(f)or eE
local a2=w.condOf(g)s.bold(16,87,a.T(f.name),22)s.text(16,114,w.name(c)..d(-1492)..a2..(f.open and d(-1493)or d(-1494))..fd(l)..(g1 and(eE and d(-1495)or d(-1496))or''),16)
aq.show(t,wP(c,j,Z))local l3,bl,hc,bA=xN(l)for y=1,#l do
for o=1,#l[y]do
local h,m=bA+(o-1)*bl,c2-y*hc
if not bq.up and not bq.add and y==bq.f and o==bq.c then for p=3,5 do t:rect(h+p,m+p,bl-2*p,hc-2*p)end end
s.hit(h,m,bl,hc,function()bq.f,bq.c,bq.up,bq.add,bq.pick=y,o,nil,nil,false end)
end
end
if aF and g1 then
for y=1,#l+1 do
if px(Z,f,y,eE)then
local k=l[y]and#l[y]or 0
local h,m=bA+k*bl+(y==1 and 8 or bl//2-18),c2-y*hc+hc//2-18
if y==#l+1 then h,m=bA-46>4 and bA-46 or 6,N(pb,c2-#l*hc-38)elseif y==1 then h=L(438,h)end
s.paper(h,m,36,36);t:rect(h,m,36,36);t:rect(h+1,m+1,34,34);s.fill(h+9,m+16,18,4);s.fill(h+16,m+9,4,18)
s.hit(h,m,36,36,function()bq.add,bq.up,bq.pick=y,nil,false end)end
end
end
local cl=a.said
if f.cap==0 then
local y=bq.add
if y and aF and px(Z,f,y,eE)then
s.bold(16,454,y==#l+1 and d(-1497)or y==1 and d(-1498)or d(-1499)..y,20)
cH(d(-1500),481,2)s.btn(8,530,464,54,d(-1501)..a.money(rY(c,f,y)),function()
if vS(c,j,y)then bq.f,bq.c,bq.add=y,#jE(c,j).r[y],nil end
end,true)elseif bq.pick and aF then
local B=0
for C,D in ipairs(a.Biz.rooms(c,j)or{})do
local h,m=8+B%3*156,454+B//3*40
if m<650 then
dt(t,h,m,152,38,D[2],D[3],function()if D[4]()then
local k0=hX(c,j)
k0.r[bq.f]=k0.r[bq.f]:sub(1,bq.c-1)..D[1]..k0.r[bq.f]:sub(bq.c+1)aP.forget();bq.pick=false
end
end)B=B+1
end
end
dt(t,8+B%3*156,454+B//3*40,152,38,d(-1020),nil,function()bq.pick=false end)else
local cy=l[bq.f]:sub(bq.c,bq.c)local ah,at=nF(cy)
s.bold(16,454,ah..(#l>1 and d(-1502)..bq.f or''),20)cH(at,481,2)if cy=='e'and aF then s.btn(8,530,464,54,d(-1503),function()bq.pick=true end,true)elseif a.Hall then a.Hall.panel(c,j,f,g,530)end
end
if cl then cH(cl,656,2)end
return
end
if bq.pick and aF then
local B=0
for C,v in ipairs(vs)do
if g1 or not v[7]then
local h,m=8+B%3*156,454+B//3*40
dt(t,h,m,152,38,a.T(v[2]),a.money(v[3]*Q),function()if FK(c,j,bq.f,bq.c,v[1])then bq.pick=false end end,l[bq.f]:sub(bq.c,bq.c)==v[1])
B=B+1
end
end
dt(t,8+B%3*156,454+B//3*40,152,38,d(-1020),nil,function()bq.pick=false end)if cl then cH(cl,656,2)end
return
end
local R={}for C,aC in ipairs(vF)do
local bY=cj(Z,aC[1])if bY or aQ and not(aC[5]and a.year()<aC[5])then R[#R+1]=aC end
end
local b2=aQ and 464//(#R+1)or 93
for k,aC in ipairs(R)do
local h=8+(k-1)*b2
local bY=cj(Z,aC[1])dt(t,h,454,b2-3,40,a.T(aC[6]),not bY and a.money(aC[3]*Q)or nil,function()bq.up,bq.add,bq.sell=aC[1],nil,nil end,bq.up==aC[1])if bY then s.fill(h+6,481,30,4);s.text(h+42,474,d(-1504),14)end
end
if aQ then dt(t,8+#R*b2,454,b2-3,40,d(-1505),nil,function()bq.up,bq.add,bq.sell='own',nil,nil end,bq.up=='own')end
local m=502
local y=bq.add
if y and aF and px(Z,f,y)then
s.bold(16,m,y==#l+1 and d(-1497)or y==1 and d(-1498)or d(-1506)..y,20)
cH(d(-1507),m+27,2)s.btn(8,m+76,464,54,d(-1508)..a.money(rY(c,f,y)),function()
if vS(c,j,y)then bq.f,bq.c,bq.add=y,#jE(c,j).r[y],nil end
end,true)elseif bq.up=='own'and aQ then
local cA,fT=h4(c,j),not aF and d(-930)or nil
s.bold(16,m,zC(c,j,Z),18)if f.cap<=8 then
local a7=Ax(c,j,Z,2)
local function hI(a8)return function()if fT then a.note(fT)else a8()end end end
dt(t,8,m+24,152,40,d(-1509),nil,hI(function()GB(c,j)end),cA)dt(t,164,m+24,152,40,d(-1510),a.money(Ax(c,j,Z,1))..d(-1511),hI(function()Ac(c,j,1)end),not cA and Z.m==1)
dt(t,320,m+24,152,40,d(-1512),a7>0 and a.money(a7)..d(-1511)or d(-1513),hI(function()if a7>0 then Ac(c,j,2)else a.note(d(-1514))end
end),not cA and Z.m~=1 and xT(Z.r)>0)else cH(a.F(d(-1515),w.numOf(g),f.cap),m+24,2)end
if cA then
local b=a.st.hero
b.staff=b.staff or{}for k,r in ipairs{{'c',d(-1516),60},{'m',d(-1517),50}}do
local aA=E.pay(c,1)*r[3]//100
dt(t,8+(k-1)*232,m+70,228,42,r[2],b.staff[r[1]]and d(-1518)..a.money(aA)..d(-1511)or d(-1519)..a.money(aA)..d(-1511),function()b.staff[r[1]]=not b.staff[r[1]]or nil;a.note(b.staff[r[1]]and d(-1520)or d(-1521))end,b.staff[r[1]])
end
end
local K=w.price(c,j)*4//5
if a.Hall.razing(c,j)then cH(a.F(d(-1522),c.rz[j][1]),m+116,2);return end
s.btn(8,m+118,112,48,d(-1523),function()if a2<10 then s.go('repair',{t=i.t,i=j})else a.note(d(-1524))end end)
s.btn(124,m+118,112,48,d(-1525),function()if a.Hall.canRaze(c,f,g,j)then s.go('hall_raze',{t=i.t,i=j})else a.note(d(-1526))end
end)s.btn(240,m+118,232,48,d(-1527)..a.money(K),function()
if fT then a.note(fT);return end
s.ask(d(-1528),a.money(K),d(-823),function()local ac,aj=T.run(T.by[cA and'sell_home'or'sell'],nil,not cA and j or nil)if ac then bq={};s.back()end
return not ac and aj or nil
end)end)
elseif bq.up then
local aC=kv[bq.up]s.bold(16,m,Aa(aC,c),20)cH(a.cap(a.T(aC[4]))..(aC[5]and a.year()<aC[5]and d(-1529)..aC[5]..d(-1530)or'')..'.',m+27,2)if cj(Z,aC[1])then s.text(16,m+90,d(-1531),18)
elseif aF then s.btn(8,m+76,464,54,d(-1532)..a.money(aC[3]*Q),function()Cu(c,j,aC[1])end,true)end
else
local M=l[bq.f]:sub(bq.c,bq.c)local v=it[M]local p=t3(Z,bq.f,bq.c)s.bold(16,m,Ft(M)..(v and', '..a.T(vr[p])or'')..(#l>1 and d(-1502)..bq.f or''),20)
if v and aF then
for k=1,3 do
dt(t,8+(k-1)*156,m+24,152,36,a.cap(a.T(vr[k])),k>p and a.money(v[3]*Q*(pc[k]-pc[p])//100)or nil,function()FJ(c,j,bq.f,bq.c,k)end,k==p)end
cH(a.cap(a.T(v[4]))..'.',m+62,1)m=m+10
else cH(v and a.cap(a.T(v[4]))..'.'or d(-1470),m+27,2)end
if aF then
local v5=M=='w'and h4(c,j)s.btn(8,m+76,v5 and 228 or 464,54,v and d(-1533)or d(-1503),function()bq.pick=true end,true)if v5 then s.btn(244,m+76,228,54,d(-1534),function()C_(c,j)end)end
end
end
local hY=bq.up=='own'and aQ and 676 or 646
if cl then cH(cl,hY-4,2)elseif not aQ then s.text(16,hY,d(-1535),16)elseif not aF then s.text(16,hY,d(-1536),16)
else
local jm=h_(c,j,h4(c,j))local n=jm>0 and d(-1537)..a.money(jm)..d(-1538)or g1 and d(-1539)or d(-1540)
s.text(16,hY,n,16)end
end
as.house=function(i)return{{'img',0,function(t)bc(t,i)end}}end
s.heavy.house=function()local i=s.stack[#s.stack][2]local q=a.st
local c=q and i and q.towns[i.t]if not c then return end
local f,g=w.at(c,i.i)if not f or not is:index(f.id)or w.condOf(g)==0 then return end
local Z=jE(c,i.i)if d3 and d3.key==oI(c,i.i,Z,w.condOf(g))then return end
return function()wP(c,i.i,Z)end,d(-1541)end
a.on('begin',function()d3=nil;bq={}end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local A=a.month()if b.dacha==a.year()and A>=6 and A<=8 then E.fx({mood=5,health=1})end
local y=b.staff
if not(y and(y.c or y.m))then return end
local ab=b.home
local c=ab and q.towns[ab.town]if not c or not ab.own then b.staff=nil;return a.note(d(-1542))end
for f,r in pairs{c=60,m=50}do
if y[f]then
local aA=E.pay(c,1)*r//100
if b.cash<aA then y[f]=nil;a.note(d(-1543))else a.pay('hero',{c.id,'folk'},aA,'staff')end
end
end
end)a.on('night',function()
local b=a.st and a.st.hero
local y=b and b.staff
if not y or b.dead or not b.home or b.town~=b.home.town then return end
if y.c and b.food<75 then E.fx({food=75-b.food,mood=1})end
if y.m then E.fx({clean=100-b.clean,energy=5})end
end)end

end}
