local zOo={}
do
local E,G,I,I5,I6,N,a,aL,ah,at,bQ,ck,d,il,jo,kE,r4,s,s3,sO,y,zl=Sim.coldEnv[4387]()
zOo[1]=function(as)local q,b=a.st,a.st.hero
local T=b.job
local ic=q.towns[as]local e={{'h',d(-5795)}}local function hO()s.back();r4('trip',as)end
if not ic then e[2]={'b',d(-772),s.back};return e end
if not T then e[2]={'b',d(-1070),hO};return e end
local iU=q.towns[T.town]e[2]={'t',I.title(iU,T.plot,T.tier)..' ('..G(y.at(iU,T.plot).name)..')'}e[3]={'t',ah(d(-5796),at(kE(b,T)),y.name(ic))}
e[4]={'b',ah(d(-5797),at(a.Funds.net(iU,T.due))),function()E.lose({'09n','09n'});hO()end}local ax=(T.wks or 0)>=1 or T.tier>=2 or b.hasRec
e[5]={'b',d(-5798),function()T.leave=q.day+7;hO()end,nil,not ax and d(-5799)or nil}e[6]={'b',d(-5800),function()s.back()end}
return e
end
zOo[45]=function()local q,b,r=a.st,a.st.hero,bQ()local o=r.trip
local e={{'h',d(-5700)}}if not o then e[2]={'t',d(-5701)};return e end
sO(o)local ic=q.towns[o.c]
e[2]={'s',y.name(ic)..', '..G(aL:get(o.k)[1])..d(-5702)..N(0,o.e-q.day)}e[3]={'img',30,function(t,h,m,iv)s.bold(h,m,d(-5703),19)local br=280//o.n
for g=1,o.n do
local bb=h+104+(g-1)*br
if g<=o.p then s.fill(bb,m+4,br-5,14)else t:rect(bb,m+4,br-5,14)end
end
s.bold(h+iv-50,m,o.p..'/'..o.n,19)end}local ae=function()local W,aR=il(o.h)if jo()then return end
if W then I6();s.back()elseif aR then a.note(aR)end
end
if not o.on then
e[4]={'t',ah(d(-5704),y.name(ic))}
e[5]={'b',d(-669),function()local W,aR=il(o.c);if jo()then return end;sO(o);if not W and aR then a.note(aR)end end}e[6]={'b',d(-2561),function()r.trip=nil;s.back()end}return e
end
if b.town==o.c then
e[4]={'t',G(aL:get(o.k)[2])..d(-5705)}
for j=1,s3.n do
local i=s3:get(j)if not i[10]or i[10]==o.k then
local dg=o.u[j]e[#e+1]={'s',dg and d(-5706)or i[2]..d(-5707)..i[3]..(i[4]~=0 and d(-5708)..(i[4]>0 and'+'or'')..i[4]or'')..(i[5]>0 and d(-5709)or'')}
e[#e+1]={'b',ck(G(i[1]),o),function()I5(j)end,nil,dg and''or nil}end
end
else e[4]={'t',b.town==o.h and d(-5710)or d(-5711)}end
local t=zl(o)e[#e+1]={'b',d(-5712)..(t==1 and d(-5713)or t==2 and d(-5714)or t==3 and d(-5715)or d(-5716)),ae,nil,nil}if t<3 and q.day<o.e then e[#e+1]={'s',d(-5717)}end
return e
end
end
do
local a,aa,b2,d,dI,o8,s,yq=Sim.coldEnv[4406]()
zOo[2]=function()local b=a.st.hero
local e={{'h',d(-12715)},{'s',d(-12716)}}
if not b.keeps then e[#e+1]={'t',d(-12717)}end
for j,aY in ipairs(b2)do
local n=b.keeps and b.keeps[j]if n then
e[#e+1]={'b',a.T(aY),function()s.go('keepsake',j)end,a.T(dI[n.status])}
e[#e+1]={'s',a.st.y0+n.day//336 ..' · '..a.Town.name(a.st.towns[n.town])}end
end
return e
end
zOo[3]=function(j)local b=a.st.hero
local n=b.keeps and b.keeps[j]if not n then return s.screens.keeps()end
local e={{'h',a.T(b2[j])},{'r',a.Town.name(a.st.towns[n.town]),tostring(a.st.y0+n.day//336)},
{'r',a.T(dI[n.status]),a.F(d(-12718),n.gen)}}if n.who then e[#e+1]={'t',aa.name(n.who)}end
if o8(b,j)then
e[#e+1]=yq(j)e[#e+1]={'s',d(-12719)}for B,f in ipairs(b.pp)do if f.town==b.town then e[#e+1]=yq(j,f)end end
end
return e
end
end
do
local E,G,M,N,R,S,X,a,ah,c3,d,dT,eR,gR,hl,iS,kT,pO,rU,s,sG,wM,y=Sim.coldEnv[4383]()
zOo[4]=function(j)local q,b,x=a.st,S(),ah()local g=x.kids[j]if not g then return{{'h',d(-986)}}end
c3(g)local i=eR(g)local e={{'h',gR(g)..', '..i},{'s',(g.f and d(-3965)or d(-3966))..string.format('%02d.%02d.%d',g.b%28+1,g.b%336//28+1,q.y0+g.b//336)},
{'img',134,function(t,h,m)s.round(h,m,116,128)a.Face.draw(t,h+4,m+6,1.08,pO(g),i,g.bond>=60 and 1 or g.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3603)..g.bond..'/100',18)kT(t,h+128,m+28,320,g.bond)local l=i<7 and d(-3967)or d(-3968)..rU(g)..'.'
if g.lv then l=l..' '..d(-3969)..g.lv..'/100.'end
local cg=s.wrap(l,17,318)for k=1,M(#cg,4)do s.text(h+128,m+48+(k-1)*21,cg[k],17)end
end},{'s',d(-3970)..G(wM[g.ch])},{'img',84,function(t,h,m)
for C=1,6 do
local dE,dJ=h+(C-1)%2*232,m+(C-1)//2*26
s.text(dE,dJ,G(E.STATS[C][1]),16)t:rect(dE+138,dJ+5,62,10)s.fill(dE+140,dJ+7,58*g.st[C]//7,6)s.bold(dE+206,dJ,tostring(g.st[C]),16)end
end}}if not g.away and i<18 then
e[#e+1]={'b',d(-3971),function()s.go('parenting',j)end,a.Household.style(g)}
end
if g.wed then
local b2={}for B,t in ipairs(x.gk or{})do if t.p==j then b2[#b2+1]=gR(t)..', '..eR(t)end end
e[#e+1]={'s',(g.f and d(-3972)or d(-3973))..(b2[1]and d(-3974)..table.concat(b2,'; ')or'')..'.'}
end
if g.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{b.town,'gov'},3,'family')q.min=q.min+30
g.mail,g.bond=q.day,X(g.bond+4,0,100)a.note(d(-3975))end,a.span(30)..' · '..a.money(3),(g.mail or-9)>q.day-7 and d(-3976)
or not y.has(E.town(),'mail')and d(-461)or sG(30)or dT(3)or nil}if i>=18 then
local O=X(b.cash//10,10*R,50000*R)e[#e+1]={'b',d(-3977),function()
a.pay('hero','world',O,'family')g.cash,g.sent,g.bond=(g.cash or 0)+O,q.day,M(100,g.bond+7)a.note(gR(g)..': '..d(-3978)..a.money(O)..d(-3979))
end,a.money(O),(g.sent or-99)>q.day-60 and gR(g)..': '..d(-3980)or dT(O)or nil}e[#e+1]={'r',d(-3981),a.money(g.cash or 0)}end
elseif g.sch~=3 then
local function CI(aF,fA,a0)return function()q.min=q.min+aF;g.day=q.day;E.fx({energy=-fA});a0()end,not(iS()or not b.home)and d(-3982)or g.day==q.day and d(-3983)
or b.energy<fA+5 and d(-1703)or sG(aF)or nil
end
local a0,an=CI(60,4,function()g.bond=X(g.bond+4,0,100)E.fx({mood=10})local C=a.rnd(6)local cr=a.rnd(14)==1 and hl(g,C)a.note(d(-3975)..(cr and' '..G(E.STATS[C][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3984)or d(-3985),a0,a.span(60),an}if i>=8 then
a0,an=CI(120,10,function()g.lv=M(N(5,b.skill*7//10),(g.lv or 0)+1)g.bond=X(g.bond+2,0,100)a.note(d(-989)..': '..g.lv..'/100')
end)e[#e+1]={'b',d(-3986),a0,a.span(120),an}end
end
if not g.away then e[#e+1]={'b',d(-3987),function()s.go('upbring',j)end}end
e[#e+1]={'s',d(-3988)}
return e
end
end
do
local E,G,J,M,N,S,X,a,au,d,dI,eG,ei,fk,gg,p,r2,ru,s,sW,v7,y=Sim.coldEnv[4391]()
zOo[5]=function()local q=a.st
if not q.law then q.law={cs={},terms=0,lore=0}end
return q.law
end
zOo[6]=function(z)local x=S().fame;return x and x[z]or 0 end
zOo[7]=function(bq)local q=a.st
local function n(g,k)return a.hash(q.seed,bq*131+17,870+g)%k+1 end
local l,u,m,h=n(1,10),n(2,10),a.year(),a.hash(q.seed,bq,97)
local kg=l<=3 and 1 or l<=7 and 2 or 3
local f8=(u<=2 and 1868+n(3,50)or u<=8 and 1920+n(3,75)or 9999)+(kg==3 and 25 or kg==1 and-15 or 0)return{harsh=kg,death=m<f8,life=not(kg==1 and m>=1975),top=(kg==1 and 21 or kg==2 and 25 or 30)*ei,k=kg==1 and 7 or kg==2 and 10 or 14,
board=(kg==1 and 12 or kg==2 and 18 or 25)*ei,bet=h%3,debt=h%4==0,indep=X(4+h//8%6+(m>=1970 and 1 or 0),2,10)}end
zOo[8]=function(c)local x=ru(c.id)return X(18+M(y.count(c,'police'),3)*14+(c.cap and 10 or 0)+(x<0 and 10 or-M(10,x//5))-p(4)*5-p(6)*4-p(3)*4,5,95)
end
zOo[9]=function(c)local k=sW(c or E.town())return k<25 and d(-7899)or k<45 and d(-7900)or k<65 and d(-7901)or d(-7902)
end
zOo[10]=function()local q,b,cn=a.st,S(),dI()
local bq=r2()local cB=fk.code(bq)local e={{'h',d(-7990)},{'s',J.natName(bq)..' · '..fk.risk()},{'t',(cB.bet==0 and d(-7991)or cB.bet==1 and d(-7992)or d(-7993))
..(cB.debt and d(-7994)or d(-7995))..(cB.indep>=7 and d(-7996)or d(-7997))},
{'b',d(-7998),s.link('lawcode')}}if b.jail then e[#e+1]={'b',d(-7856),function()s.home('prison')end}end
if(cn.prob or 0)>q.day then e[#e+1]={'s',d(-7999)..cn.prob-q.day}end
for B,aD in ipairs(cn.cs)do gg(e,aD,aD.nat==bq)end
if au.street and not b.jail then e[#e+1]={'gap',8};e[#e+1]={'b',d(-8000),s.link('street')}end
return e
end
zOo[11]=function(v)if v>=90000 then return d(-7891)end
if v<60 then return v..d(-7892)end
local m,l=v//ei,''local A,i,e=(v-m*ei)//28,m%10,m%100
if m>0 then
l=m..(m==1 and d(-7893)or i==1 and e~=11 and d(-7894)or i>=2 and i<=4 and(e<12 or e>14)and d(-7895)or d(-7896))end
if A>0 and m<10 then l=l..(l~=''and' 'or'')..A..(A==1 and d(-7897)or d(-7898))end
return l
end
zOo[12]=function(c,k)local h=M(k,20000000)*100//N(20000,y.wage(c,420)*48)local n=M(h,40000)while n*n>h do n=(n+h//n)//2 end
return X(403*n//10,45,30*ei)end
zOo[13]=function()local bq,c=r2(),E.town()local cB,bQ=fk.code(bq),y.wage(c,420)*48
local bP={{{'1z1','1z1'},12},{{'1qU','1qU'},270},{{'1qQ','1qQ'},500},{{'1qN','1qN'},6*ei},{{'1qL','1qL'},15*ei},{{'1z2','1z2'},2*ei},{{'1z3','1z3'},300},{{'1qX','1qX'},2*ei},
{d(-8004)..a.money(bQ),v7(c,bQ)},{d(-8004)..a.money(bQ*100),v7(c,bQ*100)}}return{{'h',d(-8005)},{'s',J.natName(bq)},{'t',(cB.harsh==1 and d(-8006)or cB.harsh==2 and d(-8007)or d(-8008))
..(cB.death and d(-8009)..(cB.harsh==1 and d(-8010)or'')..d(-8011)..(cB.harsh==3 and d(-8012)or'. ')or d(-8013))
..(cB.life and d(-8014)or d(-8015))..d(-8016)..eG(cB.top)..'.'},{'img',#bP*30+4,function(t,h,m,r)for j,n in ipairs(bP)do
local bu=m+j*30-26
s.text(h,bu,G(n[1]),18)s.bold(h+280,bu,'~ '..eG(M(cB.top,N(1,n[2]*cB.k//10))),18)t:line(h,bu+25,h+r,bu+25)end
end},{'s',d(-8017)}}
end
end
do
local E,I,a,d,s,wL,y,ye=Sim.coldEnv[4374]()
zOo[14]=function()local b2={d(-847),d(-848),d(-849),d(-850)}local e={{'h',d(-851)}}
e[#e+1]={'b',d(-852),s.link('compare')}for g=1,4 do e[#e+1]={'b',(I.on[g]and'[x]  'or'[  ]  ')..b2[g],function()I.toggle(g)end}end
if ctx and ctx.layers then
e[#e+1]={'b',(I.plain and'[x]  'or'[  ]  ')..d(-853),function()I.toggle(5)end}
e[#e+1]={'s',d(-854)}end
return e
end
zOo[37]=function(eL)local c=E.town()local b3
for B,o in ipairs(wL)do if o[1]==eL then b3=a.T(o[2])end end
local e={{'h',b3}}
local db
for j=1,#c.plots do
if ye(c,j)==eL then
local g,f=y.at(c,j)local v=y.wardOf(j)if v~=db then db=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(c,v)}end
local fv
if not g then fv=a.money(y.land(c))else
fv=y.condOf(f)..'/10'if y.stageOf(f)==0 then fv=fv..' · '..(g.cap>0 and y.numOf(f)..'/'..g.cap or y.staff(c,j)..'/'..g.jobs)end
local aK=y.ownerOf(f)fv=fv..' · '..(aK==2 and d(-975)or aK==1 and d(-976)or a.money(y.price(c,j)))end
e[#e+1]={'b',g and(y.condOf(f)==0 and d(-919)..a.lower(a.T(g.name))or a.T(g.name))or d(-917),function()s.go('spot',j)end,fv}
end
end
return e
end
end
do
zOo[15]=function(g)return 6+(g.jobs+g.cap)//8 end
end
do
local Bp,Fm,I,X,a,eJ,fy,gf,h9,iw,jS,kp,lG,lx,mz,qs,uj,vP,wS,we,xZ,xp,yI,yJ,zZz=Sim.coldEnv[4372]()
zOo[16]=function()local d0=jS()a.st.mapView=d0~=0 and d0 or nil
end
zOo[17]=function(g)if g==5 then I.plain=not I.plain;I.drop()else I.on[g]=not I.on[g]end
Bp()end
zOo[21]=function(h,m,l,d7)zZz.ac2[#zZz.ac2+1]={h,m,l,d7,2}end
zOo[22]=function(t,jG)qs(t,xZ(jG//1024,jG%1024))end
zOo[23]=function(h,m)zZz.ac2[#zZz.ac2+1]={h-14,X(m-27,eJ,gf-29),29,30,4}zZz.ge0=zZz.ge0+5
end
zOo[24]=function(hH,ab)local v=hH[ab]if not v then
v=xp:get(ab,true)local k=#v[4]//4+1
for B in v[3]:gmatch(' ')do k=k+1 end
v={v,k}hH[ab]=v
end
return v
end
zOo[25]=function(t,P,ok,aQ,ne)local x=a.U.font
for g=aQ or 1,ne or#P do
local f=P[g]
if type(f)=='number'then Fm(t,f);goto next end
if type(f)=='string'then
qs(t,(a.Iso.unpack(f)))goto next
end
do
local n=f[5]if ok and(n==4 or n==2)then ok[#ok+1]=f
elseif n==5 then we(t,f[3],f[1],f[2])elseif n==4 then uj(t,f)elseif not n then qs(t,f)
elseif n==0 then t:rect(f[1],f[2],f[3],f[4],h9)elseif n==1 then t:rect(f[1],f[2],f[3],f[4],lx)elseif n==3 then t:rect(f[1],f[2],f[3],f[4])else t:text(f[1],f[2],f[3],{font=x(f[4])})end
end::next::end
end
zOo[26]=function(K,jH)if I.rec and not(jH and I.img)then I.forget();a.collect()end
zZz.ac2,zZz.ge0,zZz.co1={},0,a.st.seed
fy()local cg=zZz.e99
if jH then zZz.e99=wS end
local bv,cV,B,fK,f3=kp()local W,a6=pcall(function()if bv then iw();yJ(fK,f3)
else
local dc,dx=mz(cV)iw(dc,dx,dc+479,dx+gf-eJ,{-dc,eJ-dx})yI(cV,fK,f3)end
end)iw()zZz.e99=cg
if not W then zZz.ac2,zZz.dr14={},nil;error(a6,0)end
if jH then zZz.cp18={K,{bv,cV},zZz.ac2,zZz.dr14 or false}else I.rec,I.cells,zZz.mM17=zZz.ac2,zZz.dr14,K end
zZz.ac2,zZz.dr14={},nil
a.collect()end
zOo[27]=function()fy()local P=zZz.cp18[3]local k=#P
if not zZz.cp18[5]then
zZz.cp18[5],zZz.cp18[6]=a.Raster.new(gf-eJ+1,eJ),{}vP(zZz.cp18[5],P,zZz.cp18[6],1,k//2)else
vP(zZz.cp18[5],P,zZz.cp18[6],k//2+1,k)zZz.cp18[3],zZz.cp18[7]=nil,true
end
a.collect()end
zOo[28]=function()fy()local p=zZz.cp18
zZz.cp18=nil
a.collect()local ee=a.Raster.show(p[5])p[5]=nil
if not ee then I.forget();return end
if I.img and I.img~=ee then a.Raster.drop(I.img)end
I.img,I.view,I.rec,I.cells,zZz.mM17=ee,p[2],p[6],p[4]or nil,p[1]
end
zOo[29]=function()local w=I.img and I.view
if not w then return end
local bv,cV=kp()if(bv or false)~=(w[1]or false)then return end
if bv or cV==w[2]then return 0,0 end
local a2,bd=I.spot(cV,false,w[2])
local aZ,az=I.spot(cV,false,cV)local bY,b5=aZ-a2,az-bd
if lG(bY)>400 or lG(b5)>420 then return end
if not(ctx.api and(ctx.api.minor or 0)>=13)then return 0,0 end
return bY,b5
end
end
do
local A6,G,a,aX,d,dd,gh,s,sE,u2=Sim.coldEnv[4415]()
zOo[18]=function()local q,b,c=a.st,a.st.hero,aX.town()local e={{'h',d(-10033)},{'r',aX.name(),a.T(A6[a.Self.class(b)])},
{'g',{d(-13141),s.link('clan')},{d(-13077),s.link('estates')}},{'g',{d(-836),function()s.go('project',{t=c.id,home=true,who='hero'})end},{d(-13142),a.Plan.target}}}e[#e+1]={'b',d(-992),s.link('deeds')}
if(b.debt or 0)>0 then e[#e+1]={'b',d(-13143),s.link('fate'),a.money(b.debt)}end
local zz=q.heritage or{}for j=#zz,1,-1 do
local n=zz[j]e[#e+1]={'t',(n.person and a.People.name(n.person)or n.who)..' · '..dd(n)..' · '..a.years(n.age)..' · '..gh(n.cause)}
e[#e+1]={'r',a.T(A6[n.rank]),a.money(n.cash)..' · '..n.shifts..d(-1557)}end
e[#e+1]={'b',d(-973),function()s.go('local_history',c.id)end,G.name(c)}local sB=q.sites or{}for j=#sB,1,-1 do
local n=sB[j]
local uV=n.id and a.Civic.projectName(n.id)or a.T(a.K.list[a.K.by[n.kind]].name)..' №'..n.plot
e[#e+1]={'b',dd(n)..' · '..uV,function()s.go('local_history',n.town)end,G.name(q.towns[n.town])}end
return e
end
zOo[40]=function(v)return{v.clean,v.care,v.safe}end
zOo[41]=function(z)local c=a.st.towns[z]or aX.town()
local e={{'h',G.name(c)},{'s',d(-13128)},{'r',d(-13129),table.concat(sE(a.Civic.scales(c)),' / ')},{'r',d(-13130),tostring(G.pop(c))}}
local P=c.chron or{}for j=#P,1,-1 do
local n=P[j]e[#e+1]={'t',dd(n)..' · '..a.Civic.projectName(n.id)..' · '..n.who}if n.cost then e[#e+1]={'r',d(-13131),a.money(n.cost)}end
e[#e+1]={'r',d(-13132),table.concat(n.base,' / ')}
e[#e+1]={'r',d(-13133),table.concat(n.after,' / ')}if n.follow then
e[#e+1]={'r',n.elapsed..d(-13134),table.concat(n.follow,' / ')}e[#e+1]={'r',d(-13130),n.pop..' → '..n.people}end
end
for B,n in ipairs(a.st.sites or{})do
if n.town==c.id and n.kind then e[#e+1]={'t',dd(n)..' · '..n.who..' · '..a.T(a.K.list[a.K.by[n.kind]].name)..' №'..n.plot}end
end
if#e==4 then e[#e+1]={'s',d(-13135)}end
e[#e+1]={'b',d(-852),s.link('compare')}
return e
end
zOo[46]=function(g)return a.T(aX.CAUSE[g]or aX.CAUSE.ill)end
zOo[47]=function()local b=a.st.hero
local v,u=b.dead,b.exposure or{}local e={{'h',aX.name(b)},{'r',d(-1062),a.T(u2[a.st.level or 2])},{'r',d(-13115),tostring(v and v.age or aX.age())},{'r',d(-13116),tostring(b.shifts)}}
if v then
e[#e+1]={'t',d(-13117)..' '..gh(v.cause)}if v.note then e[#e+1]={'s',a.T(v.note)}end
for g,i in pairs(b.ail or{})do
e[#e+1]={'r',a.cap(gh(g)),d(-13118)..' '..i.s}end
end
e[#e+1]={'s',d(-13119)}for j,g in ipairs({'ill','street','hungry','low'})do
e[#e+1]={'r',a.T(({{'3D0','3D0'},{'3D1','3D1'},{'3D2','3D2'},{'3D3','3D3'}})[j]),tostring(u[g]or 0)}
end
local P={}for g,k in pairs(b.damage or{})do P[#P+1]={g,k}end
table.sort(P,function(i,e)return i[2]>e[2]end)for B,n in ipairs(P)do e[#e+1]={'r',a.cap(gh(n[1])),'-'..n[2]}end
e[#e+1]={'b',d(-772),s.back}return e
end
end
do
local I,P,U,a,d,s=Sim.coldEnv[4418]()
zOo[19]=function()local b=a.st.hero
local e={{'h',d(-13237)}}I.rows(e,b)e[#e+1]={'s',d(-13238)}
e[#e+1]=s.action('quiet')for j,u in ipairs(P)do
e[#e+1]={'b',a.T(u[1])..(b.favorite==j and' *'or''),function()s.go('pastime',j)end,a.T(U.SK[U.SKBY[u[2]]][2])..' · '..(b.hobbies and b.hobbies[j]or 0)}end
return e
end
end
do
local U,a8,ct,d,dt,gg,s=Sim.coldEnv[4375]()
zOo[20]=function()return a8(function()dt(d(-1030))gg(10,74,460,66)s.mid(10,460,94,U.edit..'_',24,true)local eB=U.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local cr=U.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local xK=U.cap and cr or eB
local bM=U.lat and 1 or 2
local function ad(eM)local B,dn=U.edit:gsub('[^\128-\191]','')if dn<24 then U.edit=U.edit..eM;U.cap=(eM==' 'or eM=='-')end
end
for C=1,#xK//bM do
local eM=xK:sub(1+(C-1)*bM,C*bM)ct(6+((C-1)%7)*67,156+(C-1)//7*68,66,66,eM,function()ad(eM)end)end
ct(8,510,102,60,U.lat and'АБВ'or'ABC',function()U.lat=not U.lat end)ct(114,510,96,60,U.cap and'abc'or'ABC',function()U.cap=not U.cap end)
ct(214,510,168,60,d(-1031),function()ad(' ')end)ct(386,510,86,60,'-',function()ad('-')end)ct(8,576,224,60,d(-1032),function()U.edit='';U.cap=true end)ct(238,576,234,60,d(-1033),function()U.edit=U.edit:gsub('[^\128-\191][\128-\191]*$','');if U.edit==''then U.cap=true end end)
ct(8,646,168,68,d(-1034),function()s.back()end)ct(182,646,290,68,d(-1035),function()local l=U.edit:match('^%s*(.-)%s*$')local f=U.who or U.p
if l~=''and f then f.name=l end
U.who=nil
s.back()end,true)end)end
end
do
local J,a,aN,hD,iW,mo,ns,tj,zS=Sim.coldEnv[4373]()
zOo[30]=function(b,bd)local d0={}for j=1,hD*b do d0[j]=0 end
local o={bits=d0,h=b,y0=bd}local function jp(h,m)if h<0 or h>=J or m<0 or m>=b then return end
local j=m*hD+(h>>5)+1
d0[j]=d0[j]|(mo>>(h&31))end
local function eG(m,i,e,fF)if m<0 or m>=b then return end
if i<0 then i=0 end
if e>J-1 then e=J-1 end
local aM=m*hD+1
while i<=e do
local qy=i>>5
local ne=(qy<<5)+31
if ne>e then ne=e end
local A=(1<<(32-(i&31)))-1
if(ne&31)<31 then A=A&~((1<<(31-(ne&31)))-1)end
A=A&tj
local j=aM+qy
if fF then d0[j]=d0[j]&~A else d0[j]=d0[j]|A end
i=ne+1
end
end
local function aE(a2,di,aZ,az)
if di==az then
if a2>aZ then a2,aZ=aZ,a2 end
return eG(di,a2,aZ)end
if a2==aZ then
if a2<0 or a2>=J then return end
if di>az then di,az=az,di end
if di<0 then di=0 end
if az>b-1 then az=b-1 end
local ew,j=mo>>(a2&31),di*hD+(a2>>5)+1
for B=di,az do d0[j]=d0[j]|ew;j=j+hD end
return
end
if a2<0 or aZ<0 or a2>=J or aZ>=J or di<0 or az<0 or di>=b or az>=b then
local bY,b5,et,jO=aZ-a2,az-di,0,1
for dU=1,4 do
local f,p
if dU==1 then f,p=-bY,a2 elseif dU==2 then f,p=bY,J-1-a2
elseif dU==3 then f,p=-b5,di else f,p=b5,b-1-di end
if f==0 then
if p<0 then return end
else
local n=p/f
if f<0 then if n>jO then return elseif n>et then et=n end
else if n<et then return elseif n<jO then jO=n end end
end
end
a2,di,aZ,az=a2+bY*et+0.5,di+b5*et+0.5,a2+bY*jO+0.5,di+b5*jO+0.5
a2,di,aZ,az=a2//1,di//1,aZ//1,az//1
a2,di,aZ,az=math.tointeger(a2)or 0,math.tointeger(di)or 0,math.tointeger(aZ)or 0,math.tointeger(az)or 0
end
local iE,iF=aZ-a2,az-di
if iE<0 then iE=-iE end
if iF<0 then iF=-iF end
if iE>=iF then
if a2>aZ then a2,di,aZ,az=aZ,az,a2,di end
local bM=az>di and hD or-hD
local j,ew=di*hD+(a2>>5)+1,mo>>(a2&31)local a6,cr,k3=iF+iF-iE,iF+iF,iE+iE
for B=0,iE do
d0[j]=d0[j]|ew
if a6>0 then j=j+bM;a6=a6-k3 end
a6=a6+cr
ew=ew>>1
if ew==0 then ew=mo;j=j+1 end
end
else
if di>az then a2,di,aZ,az=aZ,az,a2,di end
local qc=aZ>a2
local j,ew=di*hD+(a2>>5)+1,mo>>(a2&31)local a6,cr,k3=iE+iE-iF,iE+iE,iF+iF
for B=0,iF do
d0[j]=d0[j]|ew
if a6>0 then
if qc then
ew=ew>>1
if ew==0 then ew=mo;j=j+1 end
elseif ew==mo then ew=1;j=j-1
else ew=ew<<1 end
a6=a6-k3
end
a6=a6+cr
j=j+hD
end
end
end
local a7=math.floor
function o.rect(B,h,m,r,fr,q)h,m,r,fr=a7(h),a7(m)-o.y0,a7(r),a7(fr)
if r<=0 or fr<=0 then return end
if q and q.fill then
local fF=q.color==0
for bu=m,m+fr-1 do eG(bu,h,h+r-1,fF)end
else
eG(m,h,h+r-1);eG(m+fr-1,h,h+r-1)for bu=m+1,m+fr-2 do jp(h,bu);jp(h+r-1,bu)end
end
end
function o.polyline(B,f)local dD=o.y0
local a2,di=f[1],f[2]
if math.type(a2)~='integer'then a2=a7(a2)end
if math.type(di)~='integer'then di=a7(di)end
di=di-dD
for g=3,#f-1,2 do
local aZ,az=f[g],f[g+1]if math.type(aZ)~='integer'then aZ=a7(aZ)end
if math.type(az)~='integer'then az=a7(az)end
az=az-dD
aE(a2,di,aZ,az)
a2,di=aZ,az
end
end
function o.line(B,i,e,ES,v)aE(a7(i),a7(e)-o.y0,a7(ES),a7(v)-o.y0)end
return o
end
zOo[31]=function(w)return string.char(w&255,(w>>8)&255,(w>>16)&255,(w>>24)&255)end
zOo[32]=function(w)return string.char(w&255,(w>>8)&255)end
zOo[33]=function(o)
local d0,b=o.bits,o.h
local bP,wk,vs={},table.unpack,string.pack
for m=b-1,0,-1 do
local i=m*hD+1
if tj~=-1 then for j=i,i+hD-1 do d0[j]=d0[j]&tj end end
bP[#bP+1]=vs(ns,wk(d0,i,i+hD-1))end
a.room()local jn=table.concat(bP)
bP=nil
local dt=14+40+8
return'BM'..iW(dt+#jn)..iW(0)..iW(dt)..iW(40)..iW(J)..iW(b)..zS(1)..zS(1)..iW(0)..iW(#jn)..iW(2835)..iW(2835)..iW(2)..iW(2)..'\255\255\255\0'..'\0\0\0\0'..jn
end
zOo[34]=function(o)return aN.decode(aN.bmp(o))end
zOo[35]=function(ee)if type(ee)~='string'then pcall(function()if ee.release then ee:release()end end)end
end
zOo[36]=function(l)local W,ee=pcall(function()return ctx.image:decode(l)end)if W and ee then return ee end
aN.broken=true
if a.Log and a.Log.note then a.Log.note('map: no picture from ctx.image:decode: '..tostring(ee))end
end
end
do
local a,aU,c4,d,rP,s,un=Sim.coldEnv[4416]()
zOo[38]=function()local b=a.st.hero
local e={{'h',d(-5822)},{'r',d(-13160),a.money(aU.quote())},{'s',d(-13161)}}
if b.billed then e[#e+1]={'s',a.F(d(-13162),a.money(b.spent),b.skipped)}end
for j,u in ipairs(rP)do
local k=b.living and b.living[j]or 0
local aY=k==0 and d(-13163)or(k==1 and'+'or'++')..' '..a.money(c4(j,k))
e[#e+1]={'b',a.T(u[1])..' · '..aY,function()b.living=b.living or{};b.living[j]=(k+1)%3
end,a.T(u[3]),k==0 and not un(b,j)and(j==6 and d(-13164)or d(-13165))or nil}
end
e[#e+1]={'b',d(-13166),function()b.living=nil;b.unpaidLiving=nil;a.save()end}e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
end
do
local AV,Be,CF,E,E1,Eg,G,I,M,S,V,a,aL,aa,ah,at,ba,cF,d,d4,gI,i1,j3,k6,m0,nG,no,ou,pM,s,y,yS,yW,yn,zZz=Sim.coldEnv[4388]()
zOo[39]=function(i)local b,c=S(),E.town()local Q,ap=i.k,i.c
local aK=ap*no[Q][i.d]//100
local k,n,dz=ap-aK,ou(Q,i.d,i.y),nG[Q][i.y]local r=CF(k,n,dz)
local gl=#no[Q]==1
local e={{'h',G(aL[Q])},{'r',gl and d(-6102)or d(-953),at(ap)}}if not gl then
e[#e+1]={'t',d(-6103)}local t={'g'}for v,w in ipairs(no[Q])do t[#t+1]={w..'%',function()i.d=v end,i.d==v}end
e[#e+1]=t
end
e[#e+1]={'t',d(-6104)}local t={'g'}for m,w in ipairs(nG[Q])do t[#t+1]={ah(d(-6105),w),function()i.y=m end,i.y==m}end
e[#e+1]=t
if not gl then e[#e+1]={'r',d(-6106),at(aK)}end
e[#e+1]={'r',d(-6107),at(k)}
e[#e+1]={'r',d(-6108),d4(n)..d(-6109)}e[#e+1]={'r',d(-6110),at(r)..d(-825)}e[#e+1]={'r',d(-6111),at(aK+r*dz*48)}local an=Be(Q,b,c,r,ap)e[#e+1]={'t',an and d(-6112)..an or d(-6113)}
e[#e+1]={'s',d(-6114)}
e[#e+1]={'b',d(-6115),function()if I.credit(Q,ap,i.fn,i.key,i.d,i.y)then s.back();if i.after then i.after()end;a.note(ah(d(-6116),at(r)))end
end,nil,an or b.cash<aK and ah(d(-6117),at(aK))or nil}return e
end
zOo[56]=function(j)local c,b=E.town(),S()local p=j and i1(c,j)if not p then return{{'h',d(-6120)},{'t',d(-6121)}}end
local v,z=p.d,c.id
local e={{'h',aa.name(p)}}
yS(e,p,d(-6122)..a.lower(G(p.k.name)),G(j3:get('temper')[p.tm]),yW(z))e[#e+1]={'t',G(j3:get('hi')[p.tm])}e[#e+1]={'t',v.a and d(-6123)..at(v.a)or p.ad and d(-6124)..at(y.price(c,j))
or v.f and d(-6125)or(v.m or 0)>0 and d(-6126)or d(-6127)}if not v.a then
e[#e+1]={'s',d(-6128)..ba(yn(p))..d(-6129)..ba(AV(p))..'.'}
e[#e+1]={'s',k6(p)}end
if v.a or p.ad then
local aI=p.k.cap>0 and p.k.cap<=8 and y.numOf(c.plots[j])==0 and y.isOpen(c,j)and'buy_home'or'buy'local ap=y.price(c,j)e[#e+1]=Eg(aI,j,d(-6130),at(ap),s.back)
local aO=I.creditRow(aI=='buy_home'and'h'or'b',ap,function()return V.run(V.by[aI],nil,j)and true or false end,p.key,s.back)aO[5]=aO[5]or V.can(V.by[aI],nil,j)and d(-6131)or nil
e[#e+1]=aO
end
if not v.a then
e[#e+1]={'b',d(-6132),function()zZz.O2=M(b.cash,pM(p)*4//5)//100;s.go('bid',j)end}e[#e+1]={'b',d(-6133),function()E1(p)end}end
e[#e+1]={'b',d(-6134),function()
if cF(p)or not gI(30)then return end
E.fx({mood=2})local aA=aa.chance(c,j,30)a.note(d(-6135)..(aA and' '..ah(d(-469),aa.name(aA))or''))
end}if not v.a then e[#e+1]={'b',d(-6136),function()m0(p)end}end
return e
end
end
do
local d,dF=Sim.coldEnv[4369]()
zOo[42]=function()local e={{'h',d(-789)},{'t',d(-790)}}
for L in dF.text():gmatch('[^\n]+')do e[#e+1]={'s',L}end
return e
end
end
do
local E,G,a,aa,ak,c3,cW,d,dA,gq,kq,l5,nq,rV,s,sQ,uq,vg,y=Sim.coldEnv[4398]()
zOo[43]=function()local q=a.st
local cQ=q and q.hero and not q.hero.dead
return{{'h',d(-10064)},{'b',d(-10038),cW('slots')},
{'b',d(-10065),rV(1)},{'b',d(-10061),cW('help')},{'b',d(-10066),function()a.setLang(not a.ru)end},{'b',d(-789),cW('log')},
{'b',d(-10067),cW('creator')},{'b',d(-10068),function()if not cQ or a.save()then s.home('start')end end},{'b',d(-10069),function()if cQ and not a.save()then return end
a.note(d(-10070))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-10071)..q.seed or'')..' · '..a.memKB()..' KB'}}end
zOo[48]=function()local q=a.st
local b=q and q.hero
local v=b and b.dead
if not v then return{}end
return{{'img',684,function(t,B,m)local H,xs=dA(),a.Ties
local D,c,dd,k=ak:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,m,d(-9997),28,true)t:line(10,m+36,470,m+36);t:line(10,m+39,470,m+39);t:line(10,m+65,470,m+65);t:line(10,m+572,470,m+572)
s.mid(0,480,m+43,y.name(c)..' · '..dd..d(-9998),16)local l=G(D[(dd+v.age)%2+1])s.mid(0,480,m+74,l,s.width(l,26)<=440 and 26 or 20,true)local bg=m+114
t:rect(14,bg,152,166);t:rect(17,bg+3,146,160)a.Face.hero(t,20,bg+5,1.38)
s.bold(180,bg,c3(E.name(),22,284),22)s.text(180,bg+30,(dd-v.age)..' — '..dd,19)l5(uq(v.cause,y.pair(c),vg(c),v.age)..'.',180,bg+58,284,18,3)s.text(180,bg+134,d(-9999)..(v.came or 1)..d(-10000),18)
bg=l5(G(D[3]),16,bg+176,448,18,3)+4
local W,i,e=pcall(xs and xs.words)if not(W and type(i)=='table')then
for B,f in ipairs(b.pp)do if not f.kin and not f.mate and f.rel>=60 and(not e or f.rel>e.rel)then e=f end end
i=e and d(-10001)..aa.name(e)..'.'
e=nil
end
for B,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bg=l5(G(p),16,bg,448,18,3)+4 end
for B,u in ipairs(kq(4))do
if bg<m+500 then s.bold(16,bg,u[1]..'',16);bg=l5(a.L(u[2],u[3]),74,bg,390,16,2)+3 end
end
local ay,i0={},0
for B,f in ipairs(b.pp)do i0=i0+(f.lent or 0)end
if i0>0 then ay[1]=d(-10002)..a.money(i0)end
for B,a0 in ipairs(nq.left)do ay[#ay+1]=a0()end
if ay[1]and bg<m+520 then l5(d(-10003)..table.concat(ay,', ')..'.',16,bg+2,448,17,2)end
s.bold(16,m+582,c3(sQ(k),20,350),20);s.bold(376,m+578,k..'/100',28)
for j=0,4 do gq(t,34+j*40,m+636,15,k>=10+j*18)end
if H.dk then s.text(230,m+626,c3(G(ak:get(22)[H.dk][2])..(H.ds==2 and d(-10004)or d(-10005)),17,236),17)end
end}}end
end
do
local GT,a,d,ol,s=Sim.coldEnv[4427]()
zOo[44]=function()local e,q=GT(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-15786),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()
end,a.T(ol[q.detail or 2])})end
return e
end
end
do
local Bq,CW,Cs,E,M,N,S,X,a,ag,bv,d,fm,fn,gI,h1,jL,jc,jr,li,ny,oD,s,sv,u3,uu,x7,y,yf,zZz=Sim.coldEnv[4390]()
zOo[49]=function()Cs('office')local q,b,o=a.st,S(),fm()local Y=o.of
local c=Y and q.towns[Y.c]if not Y or b.town~=Y.c then return{{'h',d(-7267)},{'t',d(-7268)}}end
local e={{'h',d(-7269)..y.name(c)},{'s',a.F(d(-7270),a.money(c.gov),Y.appr)},jc({d(-7271),d(-7272),d(-770),d(-963)})}
if zZz.cm1==1 then
local O=0
for B,d3 in ipairs(ny)do
local mQ,ap=Y.b[d3[1]]or 100,u3(c,Y,d3)O=O+ap
if uu(c,d3)then
e[#e+1]={'slide',a.T(d3[2])..' · '..a.money(ap),mQ//5+1,31,function(w)w=(w-1)*5
if w==mQ then return end
Y.b[d3[1]]=w
if w<mQ then Y.appr=N(0,Y.appr-((mQ-w)*2+24)//25)end
y.touch(c)end,mQ..'%','0%','150%'}else e[#e+1]={'r',a.T(d3[2]),d(-7273)}end
end
e[#e+1]={'slide',d(-7274),Y.tax-3,17,function(w)w=w+3
if w==Y.tax then return end
if Y.tday==q.day then a.note(d(-7275));return end
local v=w-Y.tax
Y.tax,Y.tday=w,q.day
Y.appr=X(Y.appr-(v>0 and v*2 or v),0,100)a.note(a.F(d(-7276),w,Y.appr))end,Y.tax..'%','4%','20%'}if a.Towns and a.Towns.ntax then e[#e+1]={'s',a.F(d(-7277),a.Towns.ntax(c))}end
local B1=a.Towns and a.Towns.taxes and a.Towns.taxes(c,Y.tax)or li(c)*Y.tax//10
e[#e+1]={'s',a.F(d(-7278),a.money(B1),a.money(O),a.money(B1-O))}
if a.Towns then a.Towns.ledger(e,c)end
local kr=x7(c,Y)e[#e+1]={'s',a.F(d(-7279),kr)}
elseif zZz.cm1==2 then
for Q,g in ipairs(ag.list)do
if g.pub and g.from<=a.year()and g.pop<=y.pop(c)*2 and g.need==nil then
local cL,ap=y.count(c,g.id),y.cost(c,g)e[#e+1]={'b',a.T(g.name),function()s.go('project',{t=c.id,kinds={g.id},who='gov'})end,(cL>0 and d(-7280)..cL..' · 'or'')..a.money(ap),c.gov<ap and d(-7281)or nil}
end
end
local dm,oA=0,{}for j,f in ipairs(c.plots)do
if f&63==0 then dm=dm+1
elseif y.ownerOf(f)==0 and y.stageOf(f)~=1 and(y.condOf(f)==0 or y.stageOf(f)==2)and not(a.Hall and a.Hall.razing(c,j))then oA[#oA+1]=j end
end
e[#e+1]={'h',d(-7282)}
e[#e+1]={'s',a.F(d(-7283),dm)}
for B,j in ipairs(oA)do
local g,f=y.at(c,j)local O=y.price(c,j)e[#e+1]={'b',a.T(g.name)..(y.condOf(f)==0 and d(-7284)or d(-7285)),function()s.ask(d(-7286),a.T(g.name)..' · '..a.money(O)..d(-7287),d(-6033),function()
if c.gov<O then return d(-7288)end
a.pay({c.id,'gov'},{c.id,'folk'},O,'land')c.plots[j]=c.plots[j]&~(3<<16)|1<<16
y.touch(c)return d(-7289)
end)end,a.money(O),c.gov<O and d(-7288)or nil}end
e[#e+1]={'s',d(-7290)}
for B,v in ipairs(CW)do
local ap=bv(c,v[3])local i=Y.acts and Y.acts[v[1]]e[#e+1]={'b',a.T(v[2]),function()Y.acts=Y.acts or{}Y.acts[v[1]]={M(4,(i and i[1]or 0)+2),24}a.pay({c.id,'gov'},{c.id,'folk'},ap,'works')Y.appr=X(Y.appr+(v[1]=='safe'and-2 or 4),0,100)
y.touch(c)a.note(a.T(v[2])..' '..jL(c)[v[1]]..'/10 · -'..a.money(ap)..d(-7291))end,a.money(ap),c.gov<ap and d(-7281)or i and i[2]>22 and d(-7292)or nil}
end
e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7293),s.link('city')}}elseif zZz.cm1==3 then
e[#e+1]={'bar',d(-7210),Y.appr}e[#e+1]={'s',a.F(d(-7294),Y.left,a.money(sv(c)),Y.terms+1)}
e[#e+1]={'b',d(-7295),function()gI(180);Y.meet=q.day;Y.appr=M(100,Y.appr+4);E.fx({mood=-2})a.note(d(-7296))
end,d(-7297),Y.meet and q.day-Y.meet<7 and d(-7298)or oD(180)}e[#e+1]={'b',d(-7299),function()gI(120);Y.grant=q.day
if a.rnd(100)>45+E.q(5)*6 then a.note(d(-7300));return end
local k=bv(c,120+fn(c)*110)a.pay('world',{c.id,'gov'},k,'grant')a.note(a.F(d(-7301),a.money(k)))
end,d(-7302),Y.grant and q.day-Y.grant<84 and a.F(d(-7303),84-q.day+Y.grant)or oD(120)}e[#e+1]={'b',Y.debt>0 and d(-7304)..a.money(Y.debt)or d(-7305)..a.money(bv(c,600)),function()
Y.debt,Y.dw=bv(c,690),bv(c,24)a.pay('world',{c.id,'gov'},bv(c,600),'loan')a.note(a.F(d(-7306),a.money(Y.dw)))end,nil,Y.debt>0 and a.F(d(-7307),a.money(Y.dw or 0))or nil}
e[#e+1]={'g',{d(-7308),function()zZz.gX0=0;s.go('cvsum','steal')end},{d(-7309),s.link('flee')},{d(-7249),function()zZz.gX0=0;s.go('cvsum','gift')end},{d(-7251),s.link('stance')},
{d(-7310),function()h1(d(-7311),d(-7312),d(-7313),function()jr({'1oI','1oI'});s.home('hero')end)end},
{d(-7250),s.link('great')}}e[#e+1]={'s',d(-7315)}else
Bq(e,c)
local r,u=y.labour(c)e[#e+1]={'r',d(-966),tostring(y.pop(c))}e[#e+1]={'r',d(-7316),tostring(r-u)}e[#e+1]={'r',d(-7317),tostring(y.scan(c).shops)}yf(e,c)e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7318),s.link('city')}}
end
return e
end
end
do
local a,d,s,vn=Sim.coldEnv[4394]()
zOo[50]=function()local e=vn()local Y=a.st.civ and a.st.civ.of
if Y and a.st.hero.town==Y.c then table.insert(e,4,{'b',d(-8660),s.link('rules')})end
return e
end
end
do
local a,vn=Sim.coldEnv[4403]()
zOo[51]=function()local e=vn()local Y=a.st.civ and a.st.civ.of
return e
end
end
do
local G,N,_,a,a3,ak,cU,d,dA,h0,h1,x3=Sim.coldEnv[4399]()
zOo[52]=function(r)return N(a.Body.craft(r.c[1]),a.Body.craft(r.c[2])*8//10)end
zOo[53]=function(cJ)local D=dA().o
if cJ then local r=ak:get(42+cJ);return h1(G(r.t)..'?',G(r.x),d(-10681),9,cJ)end
local e={{'h',d(-10682)}}if not D.k then
e[2]={'s',d(-10683)}e[3]={'t',d(-10684)}
for j=1,6 do
local r=ak:get(42+j)local k=h0(r)local ym=G(r.cn[1])..d(-10685)..G(r.cn[2])..': '..k..' / 35'e[#e+1]={'b',G(r.t),cU(14,'opus',j),nil,k<35 and ym or nil}e[#e+1]={'s',G(r.x)..(k<35 and''or' ('..ym..')')}end
return e
end
local r=ak:get(42+D.k)
local q,rx,en=D.st,D.fin,7-_()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(t,h,m)for j=1,5 do x3(t,h,m+(j-1)*28,rx or j<q,G(r.s[j]),j==q and not rx)end end}if rx then
e[5]={'t',G(r.r[rx])..((D.left or 0)>0 and d(-10686)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-10687),cU(7)}return e
end
e[5]={'bar',d(-5703),N(0,D.pr)}if D.turn then e[6]={'t',d(-10688)}elseif en>0 then e[6]={'s',d(-10689)..en}
else
e[6]={'b',d(-10690),cU(11,1)}e[7]={'s',d(-10691)}e[8]={'b',d(-10692),cU(11,2)}e[9]={'s',d(-10693)}
e[10]={'b',d(-10694),cU(11,3),a.money(a3(2,6,400))}e[11]={'s',d(-10695)}end
e[#e+1]={'b',D.auto and d(-10678)or d(-10679),cU(8,D)}
return e
end
end
do
local G,M,U,X,a,bN,cG,d,fQ,s=Sim.coldEnv[4378]()
zOo[54]=function()return{{'img',10,function(t)s.bold(16,12,d(-987),24)if bN.lived()>0 then local l=a.F(d(-1571),bN.lived(),#fQ-1);s.text(464-s.width(l,17),18,l,17)end
t:line(0,50,480,50);t:line(0,51,480,51)s.text(16,62,d(-1572),18)local oo=7
local hS=(#fQ+oo-1)//oo
U.opage=X(U.opage or 1,1,hS)local i=(U.opage-1)*oo+1
for g=i,M(#fQ,i+oo-1)do
local D=fQ[g]local m=92+(g-i)*80
local bn=U.origin==g
s.round(8,m,464,74);s.hit(8,m,464,74,function()U.origin=g end)if bn then t:rect(11,m+3,458,68);t:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(bn and 36 or 20,m+8,s.clip(g>1 and g-1 ..'. '..G(D.t)or G(D.t),21,bn and 396 or 412),21)
if bN.lived(D.story)then for v=0,2 do t:polyline({440,m+20+v,446,m+27+v,458,m+12+v})end end
s.text(20,m+42,s.clip(cG(G(D.d)),17,440),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-785),20)s.hit(8,662,150,48,function()U.opage=(U.opage-2)%hS+1 end)
s.mid(0,480,674,U.opage..' / '..hS,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-786),20)s.hit(322,662,150,48,function()U.opage=U.opage%hS+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1573),function()a.begin(U.year,nil,U.p,U.origin,U.code,U.nations)end,true)end}}end
end
do
local a,aX,d,s=Sim.coldEnv[4428]()
zOo[55]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-13029)}}local function aO(ab,dv,uU)e[#e+1]={'b',ab,s.link(dv),uU}end
if b.ill or b.inj or b.health<40 then aO(d(-15829),'clinic')end
if(b.burnout or 0)>=60 then aO(d(-15830),'week_plan')end
if b.stock<3 then e[#e+1]=s.action('buy_food',nil,nil,d(-15831))end
if not b.home then aO(d(-15832),'home')end
if(b.stress or 0)>=60 then aO(d(-15833),'schedule')end
if q.story and q.story.pend and not q.story.off then aO(d(-15834),'story')end
if q.wk and(q.wk.rem or 0)>0 then aO(d(-15835),'week_plan',q.wk.rem..d(-1558))end
local cO,cI=a.Money.service(4)if cI>0 then aO(d(-15836),'bank')end
local cj
for B,D in ipairs(b.prom or{})do cj=math.min(cj or D.due,D.due)end
aO(d(-13518),'duties',cj and math.max(0,cj-q.day)..d(-1558)or nil)
aO(d(-13070),'budget',a.Funds.signed(a.Funds.forecast(4).net-cO))if aX.town().scarcity then e[#e+1]={'s',d(-15837)..aX.town().scarcity..'%'}end
aO(d(-15838),'tree')aO(d(-15839),'stops')aO(d(-15840),'performance')e[#e+1]={'t',d(-15841)}for B,n in ipairs(b.reviews or{})do
e[#e+1]={'r',d(-15842)..' '..(n[1]+1)..'–'..(n[1]+n[2]),a.Funds.signed(n[3])}e[#e+1]={'s',a.F(d(-15843),n[4],n[5],n[6],n[7])}end
return e
end
end
Sim.ov=zOo error('',0)
