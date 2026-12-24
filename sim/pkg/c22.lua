local zOo={}
do
local jB,kw,m2,mi,sA,zZz=Sim.coldEnv[5662]()
zOo[1]=function()local i,e=jB(kw),jB(mi)
local h,m=m2(i)or-1,m2(e)or-1
zZz.oK1=math.max(zZz.oK1 or 0,h,m)if m>h then return e,mi,i,kw end
return i,kw,e,mi
end
zOo[2]=function()if not(ctx and ctx.storage)then return end
if zZz.jU2 then return jB(zZz.jU2)end
local i=sA()if m2(i)then return i end
end
end
do
local E,EH,G,J,L,N,Q,W,a,a6,aA,af,ag,aq,b4,d,dl,gz,i5,iO,nN,py,s,t3,u0,w,wC,wD,zZz=Sim.coldEnv[5666]()
zOo[3]=function()local A,q=dl(),a.st
local i=A.a
if not i then
i={{k=1,p=1000,v=1000,h={}}}A.a=i
for z,b in ipairs(q.towns)do
local aC=w.count(b,'plant')>0 and af.by.plant or w.count(b,'factory')>0 and af.by.factory or w.count(b,'mine')>0 and af.by.mine
if aC and#i<7 and a6(q.seed,z,901)%4>0 then
local y=320+a6(q.seed,z,902)%40*40
i[#i+1]={k=2,c=z,u=aC,b=(#i+q.seed)%12+1,p=y*(70+a6(q.seed,z,903)%70)//100,v=y,o=y,h={}}end
end
if i[3]then i[3].x=q.day+60+a.rnd(490)end
end
local m,ck=a.year(),{}
for C,p in ipairs(i)do ck[p.k]=true end
if m>=1971 and not ck[3]then
for o=1,L(4,q.nn or 1)do
local y=500+a6(q.seed,o,905)%30*120
if o~=J.natOf(q.towns[1])then i[#i+1]={k=3,c=o,p=y,v=y,h={}}end
end
end
if m>=1976 and not ck[4]then i[#i+1]={k=4,p=2000,v=2000,h={}}end
if m>=2010 and not ck[5]then i[#i+1]={k=5,p=360,v=360,h={}}end
return i
end
zOo[4]=function(p)return i5:get('brand')[p.b]end
zOo[5]=function(p)if p.k==2 then return'«'..G(py(p))..'»'end
if p.k==3 then return G(i5:get('coin')[(p.c-1)%8+1])..' · '..J.natName(p.c)end
return p.k==1 and d(-5265)or p.k==4 and d(-5266)or d(-5267)end
zOo[6]=function(p)if p.k==2 then return G(af.list[p.u].name)..', '..w.name(a.st.towns[p.c])end
return p.k==3 and d(-5268)or p.k==1 and d(-5269)or p.k==4 and d(-5270)
or d(-5271)end
zOo[7]=function(A)local u=A.nw
local p=u and A.a[u[2]]if not u or a.st.day-u[1]>=14 then return end
if u[3]==11 then return d(-5284)end
if u[3]==10 then return iO(p)..d(-5286)end
if u[3]==9 then return iO(p)..d(-5287)end
return iO(p)..': '..G(i5:get(u[3]>4 and'bad'or'good')[(u[3]-1)%4+1])end
zOo[8]=function(t,p,h,m,r,c)local fm,ee,eH=p.h,p.p,p.p
for C,y in ipairs(fm)do ee,eH=L(ee,y),N(eH,y)end
if(eH-ee)*16<p.p then ee,eH=ee-p.p//20-1,eH+p.p//20+1 end
local k,ao=#fm+1,{}for f=1,k do
local y=fm[f]or p.p
ao[#ao+1]=h+(f-1)*r//N(1,k-1);ao[#ao+1]=m+c-(y-ee)*c//(eH-ee)end
if k>1 then t:polyline(ao)end
end
zOo[9]=function(p)local D=p.h[N(1,#p.h-3)]or p.p
local k=(p.p-D)*100//N(1,D)return(k>0 and'+'or'')..k..'%'end
zOo[10]=function()local A,b=dl(),E.town()local i=t3()local K=0
for j,D in pairs(A.own)do K=K+u0(i[j],D.n)end
local e={{'h',d(-5288)},{'s',d(-5289)},{'t',d(-5290)..aq(K)},s.tabs({d(-5291),d(-5292),d(-5293)},zZz.b50,function(f)zZz.b50=f end)}
if zZz.b50==3 then
local dj
for j=1,#b.plots do
if b4(b,j)then
local I,r=b.id*1000+j,w.price(b,j)local p=A.ipo[I]dj=true
e[#e+1]={'r',G(w.at(b,j).name),d(-5294)..aq(r)..(p and ag(d(-5295),p.s)or'')}if p then e[#e+1]={'bar',d(-5296),p.m,p.m>=50 and d(-5297)or p.m>=15 and d(-5298)or d(-5299)}end
local t={'g'}for C,n in ipairs{10,25,40}do
t[#t+1]={n..'%',function()if r<5000*Q then return a.note(ag(d(-5300),aq(5000*Q),aq(r)))end
if(p and p.s or 0)+n>80 then return a.note(d(-5301))end
local b0=r//100*n*92//100
gz(ag(d(-5302),n),ag(d(-5303),aq(b0)),d(-5304),function()
aA('world','hero',b0,'issue')local u=A.ipo[I]or{s=0,m=60}u.s=u.s+n
A.ipo[I]=u
a.news({'1Iv','1Iv'},0,w.at(b,j).name,u.s)end)end}end
if p then
local o=r//100*p.s*11//10
t[#t+1]={d(-5306),function()
gz(d(-5307),aq(o)..'.',d(-5308),function()if W().cash<o then return a.note(ag(d(-3979),aq(o)))end
aA('hero','world',o,'issue');A.ipo[I]=nil
end)end}end
e[#e+1]=t
end
end
if not dj then e[#e+1]={'t',d(-5309)}end
return e
end
local dj
for j,p in ipairs(i)do
local D=A.own[j]if zZz.b50==1 or D then
dj=true
e[#e+1]={'img',64,function(t,h,m,r)s.round(h-8,m,r+16,58)s.bold(h+2,m+6,iO(p),18);s.text(h+2,m+32,D and d(-5310)..D.n..' · '..aq(u0(p,D.n))or nN(p),15)
wD(t,p,h+270,m+10,70,38)s.bold(h+352,m+6,aq(p.p),17);s.text(h+352,m+32,p.dead and d(-5311)or wC(p),16)s.hit(h-8,m,r+16,58,function()s.go('paper',j)end)end}end
end
if not dj then e[#e+1]={'t',d(-5312)}end
local n=EH(A)if n then e[#e+1]={'s',n}end
return e
end
end
do
local _,a,ah,d,oV,qv,s,zw=Sim.coldEnv[5695]()
zOo[11]=function(f,aU)local g=_.get()return{'b',aU,function()g[f]=not g[f]end,g[f]and d(-11581)or d(-4270)}
end
zOo[12]=function()local g=_.get()local e={{'h',d(-11582)},{'s',d(-11583)},
{'b',d(-11584),function()qv('health',{40,50,65,80,0})end,tostring(g.health)},{'b',d(-11585),function()qv('floor',{0,100,500,1000,2500,5000})end,a.money(g.floor)},oV('food',d(-11586)),oV('job',d(-11587)),
oV('auto',d(-11588)),oV('quiet',d(-11589)),{'s',d(-11590)},
oV('family',d(-11591)),{'b',d(-11592),_.target,a.money(g.target)}}if g.target>0 then e[#e+1]={'b',d(-11593),function()zw(0)end}end
e[#e+1]={'b',d(-1022),function()a.save();s.back()end}
return e
end
zOo[53]=function(e)e[#e+1]={'g',{d(-11601)..' · '..ah(_.get().mode),s.link('schedule')},
{d(-11602),s.link('stops')}}end
end
do
local G,Q,W,a,cZ,cp,cv,d,nl,s=Sim.coldEnv[5656]()
zOo[13]=function()local n,o=a.st.story,cv.chapter()
if not n or not o then return nil end
if n.ended then return d(-1302)end
if n.pend then return d(-1303)end
local i=o.aim and cZ(o.aim)or''if o.weeks then i=i..' · '..nl(n)..'/'..o.weeks*6 ..d(-1304)end
if o.days then i=i..' · '..(o.here and(n.localDays or 0)or a.st.day-n.day)..'/'..o.days..d(-1305)end
return i
end
zOo[14]=function()local n,o=a.st.story,cv.chapter()if not n or not n.pend or not o then return{{'h',d(-1320)},{'t',cv.aimText()or''}}end
local v=cv.def()local e={{'h',G(v.t)},{'s',d(-1321)..n.ch..d(-1322)..#v},{'gap',6},{'t',cZ(o.x)},{'gap',10}}if n.id=='rebuild'and n.ch==2 then
local v=a.Civic.scales(a.st.towns[n.home])e[#e+1]={'s',a.F(d(-1323),v.clean,v.care,v.safe)}
end
for f,D in ipairs(o.o)do
local lG
if n.id=='rebuild'and n.ch==2 then
local bi=W().cash-(f==3 and 5 or 15)*Q
lG=bi>=0 and d(-1324)..' '..a.money(bi)or d(-1325)..' '..a.money(-bi)local b=a.st.towns[n.home]local I=({'clean','care','safe'})[f]
local by,qv=a.Civic.scales(b)[I],a.Civic.scales(b,({'water','clinic','patrol'})[f])[I]lG=by..' → '..qv..' · '..lG
end
e[#e+1]={'b',cp(G(D[1])),function()if cv.choose(f)then
a.save();s.back()if n.id=='rebuild'and n.ch==2 then s.go('local_history',n.home)end
end
end,lG}end
e[#e+1]={'gap',10}if n.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1326),function()n.off=true;n.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1327),function()n.off=true;s.back()end}
end
return e
end
end
do
local E,G,Q,V,a,a6,aB,aJ,ag,aq,b5,cB,cG,d,dH,gU,h1,iq,kV,oy,pM,q,s=Sim.coldEnv[5678]()
zOo[15]=function(k)local n,f=q(),a.W.natOf(E.town())if k then
k=V((n.ht[f]or 0)+k,0,100);n.ht[f]=k>0 and k or nil
end
return n.ht[f]or 0
end
zOo[16]=function(e,k)for C,h in ipairs(gU:get(k))do e[#e+1]=aB(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
zOo[17]=function()local n,b=q(),E.town()local f,e=0,{{'h',d(-10796)},false,{'bar',d(-10797),n.r},{'bar',d(-10798),kV()},
{'s',d(-10799)},iq(1,d(-10800),d(-10801),d(-6702))}for C,y in pairs(n.tf)do if y>=100 then f=f+1 end end
e[2]={'s',G(gU:get(16)[f>=3 and 1 or f>0 and 2 or n.r>=50 and 3 or n.r>=20 and 4 or n.r>0 and 5 or 6])..(n.k>0 and d(-10802)..n.k or'')}
if a.Towns.gone(b)then e[#e+1]={'t',d(-10803)};return e end
if b5[1]==1 then
cB(e,11)e[10],e[11]={'s',a.Law.risk(b)},{'s',d(-10804)}
if n.pk then
cB(e,5)e[#e+1]=aB(d(-10805),2)else
for j,h in ipairs(gU:get(4))do e[#e+1]=aB(G(h[1])..d(-10806)..j..d(-10807)..aq(h[2]*14//10*Q),2,j)end
e[#e+1]={'s',d(-10808)}
end
e[#e+1]={'gap',6}e[#e+1]=aB(d(-10809),20,nil,a.span(180))elseif b5[1]==2 then
for j,A in ipairs(n.g)do aJ(e,A,d(-10810)..A.s..d(-10811)..A.l,d(-10812),9,j)end
e[#e+1]={'s',ag(d(-10813),aq(n.inc or 0))}if#n.g<5 then
local gJ,bI=a.year()*12+a.month(),0
for C,A in ipairs(n.g)do bI=bI|1<<A.n end
for j=1,3 do
local k=a6(a.st.seed,b.id*19+j,gJ)%10+1
if bI&1<<k==0 then
local A={n=k,f=k==4 or k==6 or k==9,s=8+a6(a.st.seed,b.id+j*5,gJ+1)%22,l=60,c=b.id}bI=bI|1<<k
aJ(e,A,d(-10810)..A.s..d(-10814),d(-10815)..aq(A.s*2*Q),8,A)end
end
end
else
local iB,gR=dH(b)
local y=n.tf[b.id]or 0
e[7]={'bar',a.Town.name(b),y}e[8]={'t',y>=100 and d(-10816)or ag(d(-10817),iB,(function()
local b4=pM()+oy()//2+y//4
return b4>=gR*3//2 and d(-10818)or b4>=gR and d(-10819)or b4*3//2>=gR and d(-10820)or d(-10821)
end)())}if y<100 then
cB(e,12)e[11]=aB(d(-10822),19,1)end
for z,h in pairs(n.tf)do
local ok=h>=100 and d(-10823)or h>=60 and d(-10824)or h>=30 and d(-10825)or d(-10826)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..ok..d(-10827)..aq(h1(z,h))}end
e[#e+1]={'s',d(-10828)}end
return e
end
zOo[47]=function(k,...)return s.tabs({...},b5[k],function(j)cG(1,k*10+j)()end)end
zOo[48]=function()local n,b,v=q(),E.town(),a.st.day
local cp,A=a.Story.sums,n.ms
if A then b5[2]=2 end
local e,fZ,sf={{'h',d(-10829)},iq(2,d(-10830),d(-10831))},a.Towns.gone(b),v<(n.ban or 0)
if b5[2]==1 then
e[3]={'s',d(-10832)..aq(n.nb)..(sf and d(-10833)..n.ban-v..d(-1305)or'')}if fZ then return e end
if not sf then
e[4]={'g',{cp(d(-10834)),cG(10,5)},{cp(d(-10835)),cG(10,20)}}
e[5]={'s',d(-10836)}end
e[#e+1]=aB(cp(d(-10837)),11)
if not sf then e[#e+1]=aB(d(-10838),12)end
else
e[3]={'t',G(gU:get(10)[n.rk+1])..(n.rk>0 and d(-10839)..n.en or'')}if A then
local l=a6(a.st.seed,A.p,77)
local g={f=l%3==0,n=l//3%12+1,s=l//36%16+1,age=30+l//576%30}e[4]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,g);s.bold(h+96,m+30,a.People.name(g),20)end}e[5]={'t',ag(d(-10840),a.People.name(g),aq(A.r))}
if A.k==2 then
e[6]={'t',d(-10841)}cB(e,14)else
cB(e,13)end
elseif not fZ then
local bi=7-v+(n.lm or-99)e[4]=bi>0 and{'s',ag(d(-10842),bi)}or aB(d(-10843),15)
if n.rk==0 then
e[5]=aB(d(-10844),19,2)else
local bL,t0,f=({2,5,9})[n.rk],0,a.W.natOf(b)for C,h in ipairs(a.st.towns)do if a.W.natOf(h)==f and not a.Towns.gone(h)and a.Town.pop(h)>=800 then t0=t0+1 end end
e[5]=aB(d(-10845),18,nil,nil,not bL and d(-10846)
or n.en<bL and ag(d(-10847),bL,n.en)or n.rk==3 and t0<2 and d(-10848)or nil)end
end
end
return e
end
end
do
local E,G,Q,W,a,aA,aB,aH,af,ag,c9,ce,d,dH,eM,gK,jS,li,pd,s,w=Sim.coldEnv[5664]()
zOo[18]=function(b,ci)if w.has(b,'study'..ci)then return ci end
if ci==2 and a.year()>=1978 and w.has(b,'mail')then return 4 end
if ci==3 and a.year()>=1998 and w.has(b,'mail')and w.has(b,'bank')then return 5 end
end
zOo[19]=function(c,b,j,h)local M=c.edu<3 and gK(b,c.edu+1)if c.course or not M then return d(-4404)end
if h then
if not(c.job and c.job.town==b.id)then return d(-4405)end
if b[dH(c)[2]]<li[M]then return d(-4406)end
elseif c.cash<li[M]then return ag(d(-256),a.money(li[M]))end
end
zOo[20]=function()local c,b,U=W(),E.town(),eM:get('course')local e={{'h',d(-458)},{'r',d(-975),a.cap(G(af.edu[c.edu+1]))..ag(d(-4414),c.edu+1,c.stats[4])}}
local o=c.course
local function ab(h)e[#e+1]=h end
if o then
local p=a.st.towns[o.town]ab({'t',G(U[o.kind])..' · '..w.name(p)})ab({'bar',d(-4415),o.done*100//o.need,o.done..'/'..o.need})if o.town==b.id or o.kind>3 then
ab({'t',ag(d(-4416),o.miss)})
if o.kind<=3 then ab(ce('study'..o.lv,nil,d(-4417)))end
else
ab({'t',ag(d(-4418),o.miss)})
local aj=not gK(b,o.lv)and d(-4404)or c.cash<12*Q and ag(d(-256),a.money(12*Q))or nil
ab({'b',d(-4419),function()aA(-12*Q,'gov','study');o.town,o.kind=b.id,gK(b,o.lv)end,a.money(12*Q),aj})
ab(c9(d(-4420)..w.name(p),'trip',o.town))end
ab(c9(d(-4421),'ask',{d(-4422),d(-4423),d(-4424),function()c.course=nil end}))
if c.bond then ab({'s',ag(d(-4425),c.bond.w)})end
return e
end
if c.edu>=3 then
ab({'t',d(-4426)})
if w.has(b,'study3')then ab(ce('seminar'))end
return e
end
local ci=c.edu+1
local M=gK(b,ci)if M then
ab({'t',G(U[M])})ab({'s',ag(d(-4427),pd[M])})
ab(ce('enrol',nil,d(-4428)..' · '..a.money(li[M])))if c.job then ab(ce('enrol',true,d(-4429)))end
else
ab({'t',(ci==3 and d(-4430)or ci==2 and d(-4431)or d(-4432))..d(-4433)})
end
if M~=ci then
local cP=aB.near('study'..ci)if cP[1]then ab({'t',d(-4434)})end
for C,u in ipairs(cP)do ab({'b',w.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,d(-4435)..a.money(li[ci])})end
end
return e
end
zOo[26]=function()local ds=aB.temper().have
local e={{'h',d(-4476)},{'s',d(-4477)}}for C,f in ipairs(jS)do
if ds[f]then
local v=aH:get(f)e[#e+1]={'r',G(v.n),tostring(ds[f])}e[#e+1]={'s',G(v.d)}end
end
table.insert(e,3,{'t',#e>2 and d(-4478)
or d(-4479)})return e
end
end
do
local a,d,s,zZz=Sim.coldEnv[5647]()
zOo[21]=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return zZz.l43 end,function(y)zZz.l43=y end)e[#e+1]={'b',i[4]..' '..a.money(zZz.l43*100),function()local k=zZz.l43*100
s.back();zZz.l43=0
local l=i[5](k)if type(l)=='string'then a.note(l)end
a.save()end,nil,zZz.l43<1 and d(-766)or nil}return e
end
end
do
local E,G,Q,T,U,_,a,ak,cp,d,gf,gy,hT,j2,lb,w,yu=Sim.coldEnv[5659]()
zOo[22]=function(g)local e=gf(g)if e then return e end
if U.p~=g or U.ru~=a.ru then gy.open(g)end
local c=a.st.hero
e={hT(g)}if U.said then e[#e+1]={'s',U.said}end
if U.line and U.line~=''then e[#e+1]={'t',U.line}end
if U.note then e[#e+1]={'s',U.note}end
if U.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',U.askText}for f,i in ipairs(ak:get('ask'..U.ask)[2])do e[#e+1]={'b',cp(G(i[1])),function()gy.answer(g,f)end}end
e[#e+1]={'b',d(-2533),function()U.ask,U.note=nil,nil end}return e
end
if U.mode=='gift'then
e[#e+1]={'s',d(-2534)}if not w.has(E.town(),'goods')then
e[#e+1]={'t',d(-2535)}
else
for f,t in ipairs(ak:get('gifts'))do
U.gift=f
e[#e+1]={'b',G(t[1]),function()U.gift=f;if j2('present',g)then U.mode=nil end end,a.money(t[2]*Q),(T.can(T.by.present,nil,g))}end
end
return yu(e)end
if U.mode=='help'then
e[#e+1]={'s',d(-2536)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=T.by[z]e[#e+1]={'b',a.T(i.name),function()j2(z,g)end,lb(i),(T.can(i,nil,g))}end
local aj=a.st.day-(g.helpDay or-99)<14 and d(-2537)
or c.hasRec and d(-2538)or nil
e[#e+1]={'b',d(-2539),function()g.helpDay=a.st.day;c.hasRec=true
a.news({'0di','0di'},0,_.pairs(g))
U.said,U.note=nil,nil
U.line=d(-2541)end,nil,aj}return yu(e)end
e[#e+1]={'s',a.F(d(-2542),a.span(T.by[g.last~=a.st.day and'talk'or'chat'].mins))}
local t={'g'}for C,p in ipairs(ak:get('topic'))do t[#t+1]={G(p[2]),function()gy.say(g,p[1])end}end
e[#e+1]=t
local function bP(A)return function()U.mode,U.said,U.note=A,nil,nil end end
t={'g',{d(-2517),function()j2('lesson',g)end},
{d(-2543),function()j2('treat',g,true)end},{d(-2544),bP('gift')}}if g.rel>=55 then t[#t+1]={d(-2545),bP('help')}end
e[#e+1]=t
return e
end
end
do
local Av,Dy,E,J,U,W,a,be,bw,cm,d,eR,fg,hV,s,w,xe=Sim.coldEnv[5668]()
zOo[23]=function(j)local b,o,c=E.town(),eR(),W()
local f,g=w.at(b,j or 0)if not f or w.ownerOf(g)~=1 then return{{'h',d(-6704)},{'t',d(-6705)}}end
local md=w.price(b,j)local cs,tw=md*70//100,md*30//100
local t=Dy(b)local e={{'h',a.F(d(-6706),a.T(f.name))},
{'t',d(-6707)},
{'r',d(-6708),a.money(cs)},{'r',d(-6709),a.money(tw)},{'s',({d(-6710),d(-6711),
d(-6712)})[t]}}local bM=a.st.day//7
o.tb=o.tb or{}local df=o.tb[b.id]==bM and d(-6713)or c.cash<md and a.F(d(-3979),a.money(md))or nil
e[#e+1]={'b',d(-6714),function()o.tb[b.id]=bM
if t==3 or t==2 and bw(b.id)<20 then
if t==3 then
bw(b.id,-6)if cm(b)>=6 then hV('bribe',b.id,tw,{'1ed','1ed'});a.note(d(-6715));return end
a.note(d(-6716));return
end
a.note(d(-6717));return
end
a.pay('hero',{b.id,'gov'},cs,'sale');a.pay('hero','world',tw,'bribe')b.plots[j]=g&~(3<<16)|2<<16
w.touch(b)be({'1e+','1e+'},b.id,f.name)a.note(a.F(d(-6719),a.T(f.name)))
s.back()end,nil,df}return e
end
zOo[31]=function(b,r)if r=='big'then return w.pop(b)>=600 end
if r=='rare'then return a.hash(a.st.seed,b.id,771)%4==0 end
if r=='rail'then return not w.rail(b)end
return r==''or J.around(b,r)>0
end
zOo[32]=function(b,f)local r=fg:get(f)if a.year()<r[4]or not xe(b,r[5])then return false end
for C,t in ipairs(eR().gw)do if t.c==b.id and(t.k==f or not t.e)then return false end end
if f=='rail'then for C,l in ipairs(J.roadsOf(b.id))do if w.rail(a.st.towns[l[1]==b.id and l[2]or l[1]])then return true end end return false end
return true
end
zOo[33]=function(b,f)local o=eR()local t={k=f,c=b.id,p=0,y=a.year(),me=0}o.gw[#o.gw+1]=t
be({'1dz','1dz'},0,fg:get(f)[1],w.pair(b))
return t
end
zOo[50]=function()local b=E.town()local e={{'h',a.F(d(-6469),w.name(b))}}for v=1,#b.cells do
local A=Av(b,v)e[#e+1]={'b',U.ward(b,v),function()s.openWard(v)end,d(-6470),keep=6}
e[#e+1]={'bar',d(-6471),A.wealth*10,A.wealth}e[#e+1]={'bar',d(-6472),A.cond*10,A.cond}e[#e+1]={'bar',d(-6473),A.safe*10,A.safe}e[#e+1]={'bar',d(-6474),A.clean*10,A.clean}e[#e+1]={'bar',d(-6475),A.prestige*10,A.prestige}
e[#e+1]={'r',d(-6476),tostring(A.services)}e[#e+1]={'gap',8}end
e[#e+1]={'s',d(-6477)}
e[#e+1]={'b',d(-6478),function()s.home('place')end}return e
end
end
do
local FC,_,a,a7,d,kF,s=Sim.coldEnv[5686]()
zOo[24]=function(c,j)local B=c.job
local z=B and B.team and B.team[j]if z then
for C,g in ipairs(c.pp)do
if g.uid==z and g.work==B.plot and g.town==B.town then return g end
end
end
end
zOo[25]=function()local c=a.st.hero
local e={{'h',d(-5053)},{'s',d(-11164)}}
e[#e+1]={'b',d(-11165),s.link('schoolmates')}for j,k7 in ipairs(FC)do
local g=a7.member(c,j)e[#e+1]={'r',a.T(k7),g and _.name(g)or d(-11166)}if g then
e[#e+1]={'bar',d(-11167),g.rel,g.rel}
e[#e+1]=s.action('teamwork',nil,j,a.T(kF[j]))if j==3 then e[#e+1]=s.action('teamwork',nil,4,a.T(kF[4]))end
end
end
return e
end
end
do
local G,a,aI,aN,af,bU,bW,d,eL,tU,w,zZz=Sim.coldEnv[5685]()
zOo[27]=function(i)return i and a.st.towns[i.t]end
zOo[28]=function(i)local b=aN(i)if not b or zZz.S0.a~=i then return{{'h',d(-11085)}}end
local f=bW()local ra=aI(b,f)
local e={{'h',a.F(d(-11098),G(f.name))},{'s',w.name(b)..d(-11099)}}local b4=zZz.S0.who=='hero'and f.cap>0 and f.cap<=8 and zZz.S0.w==1 and not a.st.self
if not b4 and zZz.S0.c==0 then zZz.S0.c=3 end
local o=zZz.S0.c>0 and bU.crews(b)[zZz.S0.c]local K=o and bU.price(o,ra,zZz.S0.who=='hero')or ra*45//100
local dZ=zZz.S0.who=='hero'and tU(b)and w.land(b)or 0
local ax=zZz.S0.at and b.plots[zZz.S0.at]~=0 and w.at(b,zZz.S0.at)
if ax then dZ=dZ+bU.razeCost(b,ax)end
e[#e+1]={'h',d(-11100)}if b4 then
e[#e+1]={'b',(zZz.S0.c==0 and'[x]  'or'[  ]  ')..d(-11101),function()zZz.S0.c=0 end,a.money(ra*45//100)}
e[#e+1]={'s',d(-11102)}
end
bU.crewRows(e,b,ra,zZz.S0.c,function(k)zZz.S0.c=k end,zZz.S0.who)e[#e+1]={'h',d(-11103)}e[#e+1]={'r',d(-940),a.money(K+dZ)..(dZ>0 and d(-11104)or'')}e[#e+1]={'r',d(-10986),o and a.F(d(-11000),af.weeks(f)*bU.KIND:get(o.k)[5]//100)or a.F(d(-11105),af.weeks(f)*10)}
local dy=bU.purse(b,zZz.S0.who)<K+dZ and(zZz.S0.who=='hero'and d(-10989)or d(-6565))or nil
e[#e+1]={'b',zZz.S0.who=='hero'and a.F(d(-11106),a.money(K+dZ))or a.F(d(-11107),a.money(K)),
function()eL(b,f,K)end,nil,dy}if zZz.S0.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(f.cap>0 and'h'or'b',K+dZ,function()return eL(b,f,K)end)end
return e
end
end
do
local E,N,W,a,ag,d,dy,fP,fc,i3,iM,pL,qk,rr,w=Sim.coldEnv[5661]()
zOo[29]=function()local x,F=ag(),{}for j,f in ipairs(x.kids)do if fc(f)>=1 then F[#F+1]=j end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=fP()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
zOo[49]=function(j)local c,x=W(),ag()local f=x.kids[j]if not f then return{{'h',d(-973)}}end
local i=fc(f)local C,e9=pL(c,x,fP())local ah=iM(f)local function oJ(n)return function()local b=c.home and a.st.towns[c.home.town]or E.town()
local al=n==2 and i3.priv or n==3 and i3.board or 0
local aj=(i<7 and d(-3672))or(i>17 and d(-3673))or(n<3 and not w.has(b,'study1')and d(-3674))
if aj then a.note(ah..': '..aj);return end
if al>0 and c.cash<al*4 then a.note(dy(al*4));return end
f.sch,f.edu=n>1 and n or nil,N(f.edu or 1,2)a.note(ah..': '..(n==3 and d(-3675)
or n==2 and d(-3676)or d(-3677)))end
end
local e={{'h',d(-3678)..ah},{'s',d(-3679)..rr(e9)},
{'gap',6},{'t',d(-3680)},{'b',d(-3681),oJ(1),d(-3682)},{'b',d(-3683),oJ(2),rr(i3.priv)},{'b',d(-3684),oJ(3),rr(i3.board)},{'s',a.F(d(-3685),i<7 and d(-3686)or qk(f))..' '..d(-3687)},
{'gap',6},{'t',d(-3688)},{'b',f.tut and d(-3689)or d(-3690),function()if not f.tut and(i<6 or i>18)then a.note(ah..': '..d(-3691));return end
if not f.tut and c.cash<i3.tut*2 then a.note(dy(i3.tut*2));return end
f.tut=not f.tut or nil
a.note(ah..': '..(f.tut and d(-3692)or d(-3693)))
end,rr(i3.tut)}}return e
end
end
do
local O,a,ag,d,o1,s=Sim.coldEnv[5690]()
zOo[30]=function()local c,p=a.st.hero,ag.mate()local R=ag.heirs()local e={{'h',d(-3640)},{'t',d(-11406)}}if R[1]=='far'then e[#e+1]={'s',d(-11407)};return e end
e[#e+1]={'s',d(-11408)}for C,z in ipairs(R)do
local aU=z=='sp'and a.People.name(p)or ag.kidName(a.st.fam.kids[z])..' · '..ag.age(a.st.fam.kids[z])local r=o1(c.testament,z,p)
local k,v=O.share(z)e[#e+1]={'b',aU,function()if c.dead then return end
c.testament=c.testament or{}if z=='sp'then c.testament.partner=a.Memory.id(p)end
c.testament[z]=(r+1)%5
end,d(-11409)..' '..r..(r==0 and k==1 and v==1 and''or' · '..k..'/'..v)}
end
e[#e+1]={'b',d(-11410),function()if c.dead then return end
local r={}for C,z in ipairs(R)do r[z]=1;if z=='sp'then r.partner=a.Memory.id(p)end end
c.testament=r
end}e[#e+1]={'b',d(-11411),function()if not c.dead then c.testament=nil end end}
e[#e+1]={'b',d(-1022),function()a.save();s.back()end}return e
end
end
do
local E,aQ,ah,bR,cU,cn,d,d3,fO,gw,hm,hq,i7,iI,mD,vT=Sim.coldEnv[5663]()
zOo[34]=function()local b=E.town()local t,uE=cU(),i7()local e={{'h',d(-4026)}}if not iI(b)then e[#e+1]={'t',d(-462)};return e end
local c8={}for I,k in pairs(t.loc)do if I//100==b.id and k>0 then c8[#c8+1]=I%100 end end
table.sort(c8)for C,z in ipairs(c8)do
local I=b.id*100+z
e[#e+1]={'b',d(-4028)..ah(z)..' x'..t.loc[I],function()if z==7 and aQ(7)>0 then return cn(d(-3952))end
if fO(z)then return cn(d(-3958))end
t.loc[I]=t.loc[I]>1 and t.loc[I]-1 or nil
bR(z)end}end
c8={}for z in pairs(uE)do if hq[z]and aQ(z)>(hm(z)and 1 or 0)then c8[#c8+1]=z end end
table.sort(c8)
if#c8>0 then e[#e+1]={'gap',8}end
for C,z in ipairs(c8)do
e[#e+1]={'b',d(-4029)..ah(z),function()local r=t.w[z]if d3(z)then t.loc[b.id*100+z]=(t.loc[b.id*100+z]or 0)+1;if aQ(z)==0 then t.w[z]=nil elseif r then t.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4021)}end
return e
end
zOo[43]=function()local y=mD()if not y then return end
local o=gw:get(y.m)return setmetatable({},{__index=function(C,f)
if f=='cond'then return y.c elseif f=='town'then return y.t elseif f=='kind'then return o.k elseif f=='name'then return o[1]elseif f=='tank'then return o.k=='car'and 20 or nil elseif f=='fuel'then return o.k=='car'and(y.fuel or 20)or nil end
end,__newindex=function(C,f,h)if vT[f]then y[vT[f]]=h end end})
end
end
do
local E,G,J,L,N,Q,V,a,a6,a7,aO,as,bv,c0,cp,d,gI,hD,ic,kr,mu,re,s,uQ,w,zZz=Sim.coldEnv[5673]()
zOo[35]=function(y)if type(y)=='table'then return d(y[1],y[2])end return d(y)end
zOo[36]=function(ie)local q=a.st
local aW=q.hero.town
local o=zZz.pj2[ie and 2 or 1]if o and o.from==aW and o.st==q then return o end
o={from=aW,st=q,km={[aW]=0},prev={}}
local bS,bN=o.km,{}while true do
local ad
for z=1,#q.towns do if bS[z]and not bN[z]and(not ad or bS[z]<bS[ad])then ad=z end end
if not ad then break end
bN[ad]=true
for C,l in ipairs(J.roadsOf(ad))do
if not ie or l[4]==1 then
local bX=l[1]==ad and l[2]or l[1]local v=bS[ad]+l[3]
if not bS[bX]or v<bS[bX]then bS[bX]=v;o.prev[bX]=l end
end
end
end
zZz.pj2[ie and 2 or 1]=o
return o
end
zOo[37]=function(f,at)local q=a.st
local i,e=E.town(),q.towns[at]local bS,aG,dd,hf
if f==1 then
if a.year()<1928 or not(w.has(i,'bus')and w.has(e,'bus'))then return end
bS=c0().km[at]if not bS then return end
aG,dd,hf=bS*2+20,bS*3,6
elseif f==2 then
bS=c0(true).km[at]if not bS then return end
if not(w.has(i,'train')and w.has(e,'train'))then return 0,0,-1 end
aG,dd,hf=bS+30,bS*4,8
elseif f==3 then
if w.count(i,'port')==0 or w.count(e,'port')==0 then return end
bS=J.dist(i.cells[1],e.cells[1])*J.KM
aG,dd,hf=bS*3+40,bS*2,6
else
bS=J.dist(i.cells[1],e.cells[1])*J.KM
if a.year()<1938 or bS<40 or w.pop(i)<1500 or w.pop(e)<1500 then return end
aG,dd,hf=bS//4+45,N(18*Q,bS*8),5
end
local k=a6(q.seed,q.day,i.id*32+at,f)%hf
local c6=f==2 and a.Trade.pass(i.id,at)
return c6 and 0 or a.Living.fare(a.px(N(3*Q,dd))),aG,f==2 and k+1 or k
end
zOo[38]=function()local q,b=a.st,E.town()
local e={{'h',d(-8113)}}local ca={}for z=1,#q.towns do
if z~=b.id then
local ar,nR,mA
for f=1,4 do
local dd,aG,hf=re(f,z)if dd and hf>=0 and(not ar or dd<ar)then ar,nR,mA=dd,f,aG end
end
if ar then ca[#ca+1]={z,ar,nR,mA}end
end
end
table.sort(ca,function(h,m)if h[2]~=m[2]then return h[2]<m[2]end return h[1]<m[1]end)if#ca==0 then e[2]={'t',d(-8114)}end
for C,l in ipairs(ca)do
local p=q.towns[l[1]]e[#e+1]={'b',w.name(p),function()zZz.b51=1
s.back()local av=s.stack[#s.stack]if av[1]=='trip'then av[2]=l[1]else s.go('trip',l[1])end
end,d(-830)..a.money(l[2])}e[#e+1]={'s',G(mu[l[3]][3])..' · ~'..a.span(l[4])..' · '..J.natName(J.natOf(p))}
end
return e
end
zOo[44]=function()local c=a.st.hero
local y=a.Things and a.Things.vehicle and a.Things.vehicle()or c.ride
if type(y)=='table'and(y.town==nil or y.town==c.town)then return y end
end
zOo[45]=function(at)local q,c,b=a.st,a.st.hero,E.town()local hv=q.towns[at]local e={{'h',a.F(d(-8083),w.name(hv))}}if bv()then e[2]={'t',d(-8084)};return e end
if at==b.id then e[2]={'t',d(-8085)};return e end
local ae=J.route(b.id,at,'foot')local rk,bS,ad={},0,b.id
for C,l in ipairs(ae and ae.legs or{})do
ad=l[1]==ad and l[2]or l[1]bS=bS+l[3]if ad~=at then rk[#rk+1]=w.name(q.towns[ad])end
end
local a9=J.natOf(hv)e[#e+1]={'t',a.F(d(-8086),a.cap(w.class(hv)),w.pop(hv),J.natName(a9),bS)
..(#rk>0 and' '..a.F(d(-8087),table.concat(rk,', '))or'')..(a9~=J.natOf(b)and' '..d(-8088)..(kr(a9)and' '..d(-8089)or'')or'')}
e[#e+1]={'b',d(-8090),function()a7.start('foot',at)end,a.span(bS*15),not ae and d(-670)or nil}local y=hD()if y then e[#e+1]={'b',d(-8091)..uQ(y),function()a7.start('ride',at)end,nil,not ae and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8092),d(-8093),d(-8094)},zZz.b51,function(f)zZz.b51=f end)if zZz.b51==1 then
local dj
for f=1,4 do
local dd,aG,hf=re(f,at)if dd then
dj=true
if hf<0 then e[#e+1]={'b',d(-8095),nil,nil,d(-8096)}
else
local jv=q.min+aG>a.DAY
e[#e+1]={'b',G(mu[f][3])..' · '..(jv and d(-8097)or G(mu[f][5])),function()a7.buy(f,at)end,a.money(dd+(jv and 4*Q or 0)),hf==0 and d(-8098)or nil}e[#e+1]={'s',d(-8099)..a.span(aG)..(jv and d(-8100)or'')..(hf>0 and' · '..d(-8101)..hf or'')}
end
end
end
if not dj then e[#e+1]={'t',d(-8102)}end
e[#e+1]={'s',d(-8103)}
e[#e+1]={'b',d(-8104),s.link('tickets')}elseif zZz.b51==2 then
if y then
local j0=y.kind=='car'e[#e+1]={'t',uQ(y)..': '..d(-4048)..y.cond..'/10'..(j0 and d(-8105)..(y.fuel or 0)..'/'..(y.tank or 20)or'')}
if j0 and(y.fuel or 0)<(y.tank or 20)then e[#e+1]={'b',cp(d(-8106)),a7.service}elseif y.cond<9 then e[#e+1]={'b',d(-4050)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*Q),a7.service}end
else e[#e+1]={'t',d(-4056)}end
if as.cars then e[#e+1]={'b',d(-8107),s.link('cars')}end
else
local aa,dL,bs,ev=gI(at)e[#e+1]={'t',dL}if ev then e[#e+1]={'s',ev>=55 and d(-8108)or ev>=35 and d(-8109)or d(-8110)}end
if aa then e[#e+1]={'b',d(-8111)..w.name(q.towns[bs[1]==b.id and bs[2]or bs[1]]),function()a7.lift(at)end,a.span(bs[3]*(a.year()<1925 and 6 or 2)+10)}end
e[#e+1]={'b',d(-8112),function()
if q.min+60>=a.DAY then return aO(d(-8020))end
q.min=q.min+60;c.energy=N(0,c.energy-3)end}end
return e
end
zOo[46]=function(at)local q,b=a.st,E.town()local hE=J.roadsOf(b.id)if#hE==0 then return false,d(-8019)end
if q.min>=900 then return false,d(-8020)end
local m=a.year()local ev=V((m<1925 and 18 or m<1950 and 34 or m<1990 and 52 or 36)+L(3,#hE)*10+E.q(5)*6,5,85)local l=a6(q.seed,q.day*16+q.min//60,b.id,911)
if l%100>=ev then return false,d(-8021),nil,ev end
local ae=at and at~=b.id and J.route(b.id,at,'foot')local bs=ae and ae.legs[1]or hE[l//100%#hE+1]
local j3=bs[1]==b.id and bs[2]or bs[1]return true,d(-8022)..w.name(q.towns[j3]),bs,ev
end
zOo[51]=function()if bv()then return{{'img',0,ic}}end
return{{'h',d(-7729)},{'b',d(-1056),function()s.home('place')end}}
end
end
do
local a=Sim.coldEnv[5692]()
zOo[39]=function(k)local c=a.st.hero
if a.Press.active('motors',c.town)then k=k*9//10 end
return k-((c.passEnd or 0)>a.st.day and k*(c.discount or 0)//10 or 0)end
end
do
local G,Gp,O,a,aP,d,k7,lJ,s=Sim.coldEnv[5699]()
zOo[40]=function(c)local B=c.job
local f=B and G.at(a.st.towns[B.town],B.plot)local l=a.Career.field(B)or 8
if l>7 then l=8 end
if l==1 and B.tier<2 or l==3 and B.tier<3 then l=8 end
return l,f
end
zOo[41]=function()local c=a.st.hero
local l=k7(c)
local e={{'h',aP.post(c)or d(-11879)},{'t',a.T(lJ[l][2])},s.action(Gp,nil,nil,a.T(lJ[l][1]),d(-11880))}if l==7 then e[#e+1]={'r',d(-11881),a.money(a.Money.limit())}end
if l==6 and O.pass(c.town,c.job.town)then e[#e+1]={'s',d(-11882)..' '..c.railUntil-a.st.day}end
return e
end
end
do
local J,a=Sim.coldEnv[5635]()
zOo[42]=function(aW,at,kd)local G=a.st.towns
local ar,ef,bN={[aW]=0},{},{}while true do
local ad
for z,v in pairs(ar)do if not bN[z]and(not ad or v<ar[ad]or v==ar[ad]and z<ad)then ad=z end end
if not ad or ad==at then break end
bN[ad]=true
for C,l in ipairs(J.roadsOf(ad))do
local bX=l[1]==ad and l[2]or l[1]local A
for C,bP in ipairs(J.MODES)do
if not kd or bP.id==kd then
local aG=J.leg(l,bP)if aG and(not A or aG<A)then A=aG end
end
end
if A and(not ar[bX]or ar[ad]+A<ar[bX])then ar[bX]=ar[ad]+A;ef[bX]={ad,l}end
end
end
if not ar[at]then return end
local f_,ad={},at
while ad~=aW do table.insert(f_,1,ef[ad][2]);ad=ef[ad][1]end
return{mins=ar[at],legs=f_,first=#f_>0 and(f_[1][1]==aW and f_[1][2]or f_[1][1])or at}end
end
do
local E,a,ag,ak,aq,bM,d,m5,s=Sim.coldEnv[5665]()
zOo[52]=function()local q,c,b,r=a.st,a.st.hero,E.town(),bM()local S,ac=c.job,c.home
local x=a.Funds.forecast()local e={{'h',d(-5059)},{'b',d(-5094),s.link('budget'),a.Funds.signed(x.net)},
{'s',a.F(d(-5095),aq(x.pay),aq(x.rent),aq(x.food))},{'s',a.F(d(-5096),x.shifts)}}
if x.living>0 then e[#e+1]={'b',d(-5097),s.link('living'),aq(x.living)}end
if x.short then e[#e+1]={'s',d(-5098)}end
if S then
e[#e+1]={'img',50,m5}
e[#e+1]={'s',r.tempo==1 and d(-5099)or r.tempo==3 and d(-5100)or d(-5101)}local kR=ac and ac.town==b.id and 100 or a.winter()and 40 or 60
local al=E.tire(45,S.tier==1)+(r.tempo==3 and 8 or 0)e[#e+1]={'s',a.F(d(-5102),al,kR)}else e[#e+1]={'g',{d(-5103),s.link('work')},{d(-4951),s.link('gigs')}}end
a.Plan.rows(e)if r.rem>0 then e[#e+1]={'b',d(-5104)..r.rem,function()ak.live(r.rem,true)end}end
e[#e+1]={'g',{d(-5105),function()ak.live(7)end},{d(-5106),function()ak.live(28)end}}
if r.report then e[#e+1]={'b',d(-5107),s.link('week_report')}end
return e
end
zOo[54]=function()local c,r=a.st.hero,bM()local l=r.report
local e={{'h',l and ag(d(-5108),l.n)or d(-5109)}}if l then
if l.stop and l.stop~=''then e[#e+1]={'note',l.ru==a.ru and l.stop or d(-5110)}end
e[#e+1]={'b',d(-5111),s.link('budget'),a.Funds.signed(l.diff)}e[#e+1]={'s',a.F(d(-5112),l.done,aq(l.paid),l.tasks)}
if l.inflow or l.outflow then e[#e+1]={'s',ag(d(-5113),aq(l.inflow or 0),aq(l.outflow or 0))}end
if l.visits or l.minor then e[#e+1]={'s',ag(d(-5114),l.visits or 0,l.minor or 0)}end
if l.press then e[#e+1]={'s',d(-301)..' '..(l.stress or 0)..' → '..l.press}end
if l.skill>l.sk then e[#e+1]={'s',d(-2561)..(l.skill-l.sk)}end
local function bL(aU,by,cg)e[#e+1]={'bar',aU..(by~=cg and(by>cg and' +'or' ')..by-cg or''),by}end
bL(d(-457),l.after[1],l.hl);bL(d(-4272),l.after[2],l.en)bL(d(-4274),l.after[3],l.fd);bL(d(-5115),l.after[4],l.md)if c.ill then
e[#e+1]={'t',d(-5116)}
e[#e+1]={'b',d(-4448),s.link('clinic')}elseif not E.works(c)then e[#e+1]={'b',d(-919),s.link('work')}elseif c.food<35 then e[#e+1]={'b',d(-455),function()s.go('cat','food')end}end
if r.rem>0 then e[#e+1]={'b',d(-5117)..r.rem,function()ak.live(r.rem,true)end}end
end
e[#e+1]={'b',d(-5118),function()s.back()end}return e
end
end
Sim.ov=zOo error('',0)
