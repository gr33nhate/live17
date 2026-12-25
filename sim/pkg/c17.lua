local zOo={}
do
local E,G,I,I1,I2,P,a,aK,ah,at,bP,cj,d,ih,jl,kA,r2,s,s1,sM,y,zj=Sim.coldEnv[4386]()
zOo[1]=function(as)local q,b=a.st,a.st.hero
local T=b.job
local h8=q.towns[as]local e={{'h',d(-5795)}}local function hL()s.back();r2('trip',as)end
if not h8 then e[2]={'b',d(-772),s.back};return e end
if not T then e[2]={'b',d(-1070),hL};return e end
local iR=q.towns[T.town]e[2]={'t',I.title(iR,T.plot,T.tier)..' ('..G(y.at(iR,T.plot).name)..')'}e[3]={'t',ah(d(-5796),at(kA(b,T)),y.name(h8))}
e[4]={'b',ah(d(-5797),at(a.Funds.net(iR,T.due))),function()E.lose({'09n','09n'});hL()end}local ax=(T.wks or 0)>=1 or T.tier>=2 or b.hasRec
e[5]={'b',d(-5798),function()T.leave=q.day+7;hL()end,nil,not ax and d(-5799)or nil}e[6]={'b',d(-5800),function()s.back()end}
return e
end
zOo[45]=function()local q,b,r=a.st,a.st.hero,bP()local o=r.trip
local e={{'h',d(-5700)}}if not o then e[2]={'t',d(-5701)};return e end
sM(o)local h8=q.towns[o.c]
e[2]={'s',y.name(h8)..', '..G(aK:get(o.k)[1])..d(-5702)..P(0,o.e-q.day)}e[3]={'img',30,function(t,h,m,ir)s.bold(h,m,d(-5703),19)local bo=280//o.n
for g=1,o.n do
local ba=h+104+(g-1)*bo
if g<=o.p then s.fill(ba,m+4,bo-5,14)else t:rect(ba,m+4,bo-5,14)end
end
s.bold(h+ir-50,m,o.p..'/'..o.n,19)end}local ae=function()local Y,aR=ih(o.h)if jl()then return end
if Y then I2();s.back()elseif aR then a.note(aR)end
end
if not o.on then
e[4]={'t',ah(d(-5704),y.name(h8))}
e[5]={'b',d(-669),function()local Y,aR=ih(o.c);if jl()then return end;sM(o);if not Y and aR then a.note(aR)end end}e[6]={'b',d(-2561),function()r.trip=nil;s.back()end}return e
end
if b.town==o.c then
e[4]={'t',G(aK:get(o.k)[2])..d(-5705)}
for j=1,s1.n do
local i=s1:get(j)if not i[10]or i[10]==o.k then
local de=o.u[j]e[#e+1]={'s',de and d(-5706)or i[2]..d(-5707)..i[3]..(i[4]~=0 and d(-5708)..(i[4]>0 and'+'or'')..i[4]or'')..(i[5]>0 and d(-5709)or'')}
e[#e+1]={'b',cj(G(i[1]),o),function()I1(j)end,nil,de and''or nil}end
end
else e[4]={'t',b.town==o.h and d(-5710)or d(-5711)}end
local t=zj(o)e[#e+1]={'b',d(-5712)..(t==1 and d(-5713)or t==2 and d(-5714)or t==3 and d(-5715)or d(-5716)),ae,nil,nil}if t<3 and q.day<o.e then e[#e+1]={'s',d(-5717)}end
return e
end
end
do
local a,aa,b1,d,dE,o5,s,yp=Sim.coldEnv[4405]()
zOo[2]=function()local b=a.st.hero
local e={{'h',d(-12715)},{'s',d(-12716)}}
if not b.keeps then e[#e+1]={'t',d(-12717)}end
for j,aX in ipairs(b1)do
local n=b.keeps and b.keeps[j]if n then
e[#e+1]={'b',a.T(aX),function()s.go('keepsake',j)end,a.T(dE[n.status])}
e[#e+1]={'s',a.st.y0+n.day//336 ..' · '..a.Town.name(a.st.towns[n.town])}end
end
return e
end
zOo[3]=function(j)local b=a.st.hero
local n=b.keeps and b.keeps[j]if not n then return s.screens.keeps()end
local e={{'h',a.T(b1[j])},{'r',a.Town.name(a.st.towns[n.town]),tostring(a.st.y0+n.day//336)},
{'r',a.T(dE[n.status]),a.F(d(-12718),n.gen)}}if n.who then e[#e+1]={'t',aa.name(n.who)}end
if o5(b,j)then
e[#e+1]=yp(j)e[#e+1]={'s',d(-12719)}for B,f in ipairs(b.pp)do if f.town==b.town then e[#e+1]=yp(j,f)end end
end
return e
end
end
do
local E,G,M,P,R,S,W,a,ah,c2,d,dP,eM,gP,hi,iP,kO,pK,rS,s,sE,wL,y=Sim.coldEnv[4382]()
zOo[4]=function(j)local q,b,x=a.st,S(),ah()local g=x.kids[j]if not g then return{{'h',d(-986)}}end
c2(g)local i=eM(g)local e={{'h',gP(g)..', '..i},{'s',(g.f and d(-3965)or d(-3966))..string.format('%02d.%02d.%d',g.b%28+1,g.b%336//28+1,q.y0+g.b//336)},
{'img',134,function(t,h,m)s.round(h,m,116,128)a.Face.draw(t,h+4,m+6,1.08,pK(g),i,g.bond>=60 and 1 or g.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3603)..g.bond..'/100',18)kO(t,h+128,m+28,320,g.bond)local l=i<7 and d(-3967)or d(-3968)..rS(g)..'.'
if g.lv then l=l..' '..d(-3969)..g.lv..'/100.'end
local cf=s.wrap(l,17,318)for k=1,M(#cf,4)do s.text(h+128,m+48+(k-1)*21,cf[k],17)end
end},{'s',d(-3970)..G(wL[g.ch])},{'img',84,function(t,h,m)
for C=1,6 do
local dA,dF=h+(C-1)%2*232,m+(C-1)//2*26
s.text(dA,dF,G(E.STATS[C][1]),16)t:rect(dA+138,dF+5,62,10)s.fill(dA+140,dF+7,58*g.st[C]//7,6)s.bold(dA+206,dF,tostring(g.st[C]),16)end
end}}if not g.away and i<18 then
e[#e+1]={'b',d(-3971),function()s.go('parenting',j)end,a.Household.style(g)}
end
if g.wed then
local b1={}for B,t in ipairs(x.gk or{})do if t.p==j then b1[#b1+1]=gP(t)..', '..eM(t)end end
e[#e+1]={'s',(g.f and d(-3972)or d(-3973))..(b1[1]and d(-3974)..table.concat(b1,'; ')or'')..'.'}
end
if g.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{b.town,'gov'},3,'family')q.min=q.min+30
g.mail,g.bond=q.day,W(g.bond+4,0,100)a.note(d(-3975))end,a.span(30)..' · '..a.money(3),(g.mail or-9)>q.day-7 and d(-3976)
or not y.has(E.town(),'mail')and d(-461)or sE(30)or dP(3)or nil}if i>=18 then
local N=W(b.cash//10,10*R,50000*R)e[#e+1]={'b',d(-3977),function()
a.pay('hero','world',N,'family')g.cash,g.sent,g.bond=(g.cash or 0)+N,q.day,M(100,g.bond+7)a.note(gP(g)..': '..d(-3978)..a.money(N)..d(-3979))
end,a.money(N),(g.sent or-99)>q.day-60 and gP(g)..': '..d(-3980)or dP(N)or nil}e[#e+1]={'r',d(-3981),a.money(g.cash or 0)}end
elseif g.sch~=3 then
local function CF(aF,fy,a0)return function()q.min=q.min+aF;g.day=q.day;E.fx({energy=-fy});a0()end,not(iP()or not b.home)and d(-3982)or g.day==q.day and d(-3983)
or b.energy<fy+5 and d(-1703)or sE(aF)or nil
end
local a0,am=CF(60,4,function()g.bond=W(g.bond+4,0,100)E.fx({mood=10})local C=a.rnd(6)local cq=a.rnd(14)==1 and hi(g,C)a.note(d(-3975)..(cq and' '..G(E.STATS[C][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3984)or d(-3985),a0,a.span(60),am}if i>=8 then
a0,am=CF(120,10,function()g.lv=M(P(5,b.skill*7//10),(g.lv or 0)+1)g.bond=W(g.bond+2,0,100)a.note(d(-989)..': '..g.lv..'/100')
end)e[#e+1]={'b',d(-3986),a0,a.span(120),am}end
end
if not g.away then e[#e+1]={'b',d(-3987),function()s.go('upbring',j)end}end
e[#e+1]={'s',d(-3988)}
return e
end
end
do
local E,G,J,M,P,S,W,a,au,d,dE,eA,eb,fh,gf,p,r0,rs,s,sU,v6,y=Sim.coldEnv[4390]()
zOo[5]=function()local q=a.st
if not q.law then q.law={cs={},terms=0,lore=0}end
return q.law
end
zOo[6]=function(z)local x=S().fame;return x and x[z]or 0 end
zOo[7]=function(bn)local q=a.st
local function n(g,k)return a.hash(q.seed,bn*131+17,870+g)%k+1 end
local l,u,m,h=n(1,10),n(2,10),a.year(),a.hash(q.seed,bn,97)
local kc=l<=3 and 1 or l<=7 and 2 or 3
local f7=(u<=2 and 1868+n(3,50)or u<=8 and 1920+n(3,75)or 9999)+(kc==3 and 25 or kc==1 and-15 or 0)return{harsh=kc,death=m<f7,life=not(kc==1 and m>=1975),top=(kc==1 and 21 or kc==2 and 25 or 30)*eb,k=kc==1 and 7 or kc==2 and 10 or 14,
board=(kc==1 and 12 or kc==2 and 18 or 25)*eb,bet=h%3,debt=h%4==0,indep=W(4+h//8%6+(m>=1970 and 1 or 0),2,10)}end
zOo[8]=function(c)local x=rs(c.id)return W(18+M(y.count(c,'police'),3)*14+(c.cap and 10 or 0)+(x<0 and 10 or-M(10,x//5))-p(4)*5-p(6)*4-p(3)*4,5,95)
end
zOo[9]=function(c)local k=sU(c or E.town())return k<25 and d(-7899)or k<45 and d(-7900)or k<65 and d(-7901)or d(-7902)
end
zOo[10]=function()local q,b,cm=a.st,S(),dE()
local bn=r0()local cB=fh.code(bn)local e={{'h',d(-7990)},{'s',J.natName(bn)..' · '..fh.risk()},{'t',(cB.bet==0 and d(-7991)or cB.bet==1 and d(-7992)or d(-7993))
..(cB.debt and d(-7994)or d(-7995))..(cB.indep>=7 and d(-7996)or d(-7997))},
{'b',d(-7998),s.link('lawcode')}}if b.jail then e[#e+1]={'b',d(-7856),function()s.home('prison')end}end
if(cm.prob or 0)>q.day then e[#e+1]={'s',d(-7999)..cm.prob-q.day}end
for B,aD in ipairs(cm.cs)do gf(e,aD,aD.nat==bn)end
if au.street and not b.jail then e[#e+1]={'gap',8};e[#e+1]={'b',d(-8000),s.link('street')}end
return e
end
zOo[11]=function(v)if v>=90000 then return d(-7891)end
if v<60 then return v..d(-7892)end
local m,l=v//eb,''local A,i,e=(v-m*eb)//28,m%10,m%100
if m>0 then
l=m..(m==1 and d(-7893)or i==1 and e~=11 and d(-7894)or i>=2 and i<=4 and(e<12 or e>14)and d(-7895)or d(-7896))end
if A>0 and m<10 then l=l..(l~=''and' 'or'')..A..(A==1 and d(-7897)or d(-7898))end
return l
end
zOo[12]=function(c,k)local h=M(k,20000000)*100//P(20000,y.wage(c,420)*48)local n=M(h,40000)while n*n>h do n=(n+h//n)//2 end
return W(403*n//10,45,30*eb)end
zOo[13]=function()local bn,c=r0(),E.town()local cB,bP=fh.code(bn),y.wage(c,420)*48
local bO={{{'1z1','1z1'},12},{{'1qU','1qU'},270},{{'1qQ','1qQ'},500},{{'1qN','1qN'},6*eb},{{'1qL','1qL'},15*eb},{{'1z2','1z2'},2*eb},{{'1z3','1z3'},300},{{'1qX','1qX'},2*eb},
{d(-8004)..a.money(bP),v6(c,bP)},{d(-8004)..a.money(bP*100),v6(c,bP*100)}}return{{'h',d(-8005)},{'s',J.natName(bn)},{'t',(cB.harsh==1 and d(-8006)or cB.harsh==2 and d(-8007)or d(-8008))
..(cB.death and d(-8009)..(cB.harsh==1 and d(-8010)or'')..d(-8011)..(cB.harsh==3 and d(-8012)or'. ')or d(-8013))
..(cB.life and d(-8014)or d(-8015))..d(-8016)..eA(cB.top)..'.'},{'img',#bO*30+4,function(t,h,m,r)for j,n in ipairs(bO)do
local br=m+j*30-26
s.text(h,br,G(n[1]),18)s.bold(h+280,br,'~ '..eA(M(cB.top,P(1,n[2]*cB.k//10))),18)t:line(h,br+25,h+r,br+25)end
end},{'s',d(-8017)}}
end
end
do
local E,I,a,d,s,wK,y,yd=Sim.coldEnv[4373]()
zOo[14]=function()local b1={d(-847),d(-848),d(-849),d(-850)}local e={{'h',d(-851)}}
e[#e+1]={'b',d(-852),s.link('compare')}for g=1,4 do e[#e+1]={'b',(I.on[g]and'[x]  'or'[  ]  ')..b1[g],function()I.toggle(g)end}end
if ctx and ctx.layers then
e[#e+1]={'b',(I.plain and'[x]  'or'[  ]  ')..d(-853),function()I.toggle(5)end}
e[#e+1]={'s',d(-854)}end
return e
end
zOo[37]=function(eG)local c=E.town()local b2
for B,o in ipairs(wK)do if o[1]==eG then b2=a.T(o[2])end end
local e={{'h',b2}}
local da
for j=1,#c.plots do
if yd(c,j)==eG then
local g,f=y.at(c,j)local v=y.wardOf(j)if v~=da then da=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(c,v)}end
local ft
if not g then ft=a.money(y.land(c))else
ft=y.condOf(f)..'/10'if y.stageOf(f)==0 then ft=ft..' · '..(g.cap>0 and y.numOf(f)..'/'..g.cap or y.staff(c,j)..'/'..g.jobs)end
local aN=y.ownerOf(f)ft=ft..' · '..(aN==2 and d(-975)or aN==1 and d(-976)or a.money(y.price(c,j)))end
e[#e+1]={'b',g and(y.condOf(f)==0 and d(-919)..a.lower(a.T(g.name))or a.T(g.name))or d(-917),function()s.go('spot',j)end,ft}
end
end
return e
end
end
do
zOo[15]=function(g)return 6+(g.jobs+g.cap)//8 end
end
do
local Bm,Fi,I,W,a,eE,fw,ge,is,j0,jO,kl,lB,ls,mv,qo,uh,vO,wR,wd,xY,xo,yH,yI,zZz=Sim.coldEnv[4371]()
zOo[16]=function()local dV=jO()a.st.mapView=dV~=0 and dV or nil
end
zOo[17]=function(g)if g==5 then I.plain=not I.plain;I.drop()else I.on[g]=not I.on[g]end
Bm()end
zOo[21]=function(h,m,l,d1)zZz.ac2[#zZz.ac2+1]={h,m,l,d1,2}end
zOo[22]=function(t,jC)qo(t,xY(jC//1024,jC%1024))end
zOo[23]=function(h,m)zZz.ac2[#zZz.ac2+1]={h-14,W(m-27,eE,ge-29),29,30,4}zZz.gd0=zZz.gd0+5
end
zOo[24]=function(hE,ab)local v=hE[ab]if not v then
v=xo:get(ab,true)local k=#v[4]//4+1
for B in v[3]:gmatch(' ')do k=k+1 end
v={v,k}hE[ab]=v
end
return v
end
zOo[25]=function(t,O,oh,aQ,nc)local x=a.U.font
for g=aQ or 1,nc or#O do
local f=O[g]
if type(f)=='number'then Fi(t,f);goto next end
if type(f)=='string'then
qo(t,(a.Iso.unpack(f)))goto next
end
do
local n=f[5]if oh and(n==4 or n==2)then oh[#oh+1]=f
elseif n==5 then wd(t,f[3],f[1],f[2])elseif n==4 then uh(t,f)elseif not n then qo(t,f)
elseif n==0 then t:rect(f[1],f[2],f[3],f[4],j0)elseif n==1 then t:rect(f[1],f[2],f[3],f[4],ls)elseif n==3 then t:rect(f[1],f[2],f[3],f[4])else t:text(f[1],f[2],f[3],{font=x(f[4])})end
end::next::end
end
zOo[26]=function(K,jD)if I.rec and not(jD and I.img)then I.forget();a.collect()end
zZz.ac2,zZz.gd0,zZz.cn1={},0,a.st.seed
fw()local cf=zZz.e69
if jD then zZz.e69=wR end
local bs,cV,B,fJ,f2=kl()local Y,be=pcall(function()if bs then is();yI(fJ,f2)
else
local fq,f_=mv(cV)is(fq,f_,fq+479,f_+ge-eE,{-fq,eE-f_})yH(cV,fJ,f2)end
end)is()zZz.e69=cf
if not Y then zZz.ac2,zZz.dn14={},nil;error(be,0)end
if jD then zZz.co18={K,{bs,cV},zZz.ac2,zZz.dn14 or false}else I.rec,I.cells,zZz.mJ17=zZz.ac2,zZz.dn14,K end
zZz.ac2,zZz.dn14={},nil
a.collect()end
zOo[27]=function()fw()local O=zZz.co18[3]local k=#O
if not zZz.co18[5]then
zZz.co18[5],zZz.co18[6]=a.Raster.new(ge-eE+1,eE),{}vO(zZz.co18[5],O,zZz.co18[6],1,k//2)else
vO(zZz.co18[5],O,zZz.co18[6],k//2+1,k)zZz.co18[3],zZz.co18[7]=nil,true
end
a.collect()end
zOo[28]=function()fw()local p=zZz.co18
zZz.co18=nil
a.collect()local fI=a.Raster.show(p[5])p[5]=nil
if not fI then I.forget();return end
if I.img and I.img~=fI then a.Raster.drop(I.img)end
I.img,I.view,I.rec,I.cells,zZz.mJ17=fI,p[2],p[6],p[4]or nil,p[1]
end
zOo[29]=function()local w=I.img and I.view
if not w then return end
local bs,cV=kl()if(bs or false)~=(w[1]or false)then return end
if bs or cV==w[2]then return 0,0 end
local a2,bi=I.spot(cV,false,w[2])
local aY,az=I.spot(cV,false,cV)local bX,b4=aY-a2,az-bi
if lB(bX)>400 or lB(b4)>420 then return end
if not(ctx.api and(ctx.api.minor or 0)>=13)then return 0,0 end
return bX,b4
end
end
do
local A3,G,a,aZ,d,db,gg,s,sC,u0=Sim.coldEnv[4414]()
zOo[18]=function()local q,b,c=a.st,a.st.hero,aZ.town()local e={{'h',d(-10033)},{'r',aZ.name(),a.T(A3[a.Self.class(b)])},
{'g',{d(-13141),s.link('clan')},{d(-13077),s.link('estates')}},{'g',{d(-836),function()s.go('project',{t=c.id,home=true,who='hero'})end},{d(-13142),a.Plan.target}}}e[#e+1]={'b',d(-992),s.link('deeds')}
if(b.debt or 0)>0 then e[#e+1]={'b',d(-13143),s.link('fate'),a.money(b.debt)}end
local zx=q.heritage or{}for j=#zx,1,-1 do
local n=zx[j]e[#e+1]={'t',(n.person and a.People.name(n.person)or n.who)..' · '..db(n)..' · '..a.years(n.age)..' · '..gg(n.cause)}
e[#e+1]={'r',a.T(A3[n.rank]),a.money(n.cash)..' · '..n.shifts..d(-1557)}end
e[#e+1]={'b',d(-973),function()s.go('local_history',c.id)end,G.name(c)}local sz=q.sites or{}for j=#sz,1,-1 do
local n=sz[j]
local uT=n.id and a.Civic.projectName(n.id)or a.T(a.K.list[a.K.by[n.kind]].name)..' №'..n.plot
e[#e+1]={'b',db(n)..' · '..uT,function()s.go('local_history',n.town)end,G.name(q.towns[n.town])}end
return e
end
zOo[40]=function(v)return{v.clean,v.care,v.safe}end
zOo[41]=function(z)local c=a.st.towns[z]or aZ.town()
local e={{'h',G.name(c)},{'s',d(-13128)},{'r',d(-13129),table.concat(sC(a.Civic.scales(c)),' / ')},{'r',d(-13130),tostring(G.pop(c))}}
local O=c.chron or{}for j=#O,1,-1 do
local n=O[j]e[#e+1]={'t',db(n)..' · '..a.Civic.projectName(n.id)..' · '..n.who}if n.cost then e[#e+1]={'r',d(-13131),a.money(n.cost)}end
e[#e+1]={'r',d(-13132),table.concat(n.base,' / ')}
e[#e+1]={'r',d(-13133),table.concat(n.after,' / ')}if n.follow then
e[#e+1]={'r',n.elapsed..d(-13134),table.concat(n.follow,' / ')}e[#e+1]={'r',d(-13130),n.pop..' → '..n.people}end
end
for B,n in ipairs(a.st.sites or{})do
if n.town==c.id and n.kind then e[#e+1]={'t',db(n)..' · '..n.who..' · '..a.T(a.K.list[a.K.by[n.kind]].name)..' №'..n.plot}end
end
if#e==4 then e[#e+1]={'s',d(-13135)}end
e[#e+1]={'b',d(-852),s.link('compare')}
return e
end
zOo[46]=function(g)return a.T(aZ.CAUSE[g]or aZ.CAUSE.ill)end
zOo[47]=function()local b=a.st.hero
local v,u=b.dead,b.exposure or{}local e={{'h',aZ.name(b)},{'r',d(-1062),a.T(u0[a.st.level or 2])},{'r',d(-13115),tostring(v and v.age or aZ.age())},{'r',d(-13116),tostring(b.shifts)}}
if v then
e[#e+1]={'t',d(-13117)..' '..gg(v.cause)}if v.note then e[#e+1]={'s',a.T(v.note)}end
for g,i in pairs(b.ail or{})do
e[#e+1]={'r',a.cap(gg(g)),d(-13118)..' '..i.s}end
end
e[#e+1]={'s',d(-13119)}for j,g in ipairs({'ill','street','hungry','low'})do
e[#e+1]={'r',a.T(({{'3D0','3D0'},{'3D1','3D1'},{'3D2','3D2'},{'3D3','3D3'}})[j]),tostring(u[g]or 0)}
end
local O={}for g,k in pairs(b.damage or{})do O[#O+1]={g,k}end
table.sort(O,function(i,e)return i[2]>e[2]end)for B,n in ipairs(O)do e[#e+1]={'r',a.cap(gg(n[1])),'-'..n[2]}end
e[#e+1]={'b',d(-772),s.back}return e
end
end
do
local I,O,U,a,d,s=Sim.coldEnv[4417]()
zOo[19]=function()local b=a.st.hero
local e={{'h',d(-13237)}}I.rows(e,b)e[#e+1]={'s',d(-13238)}
e[#e+1]=s.action('quiet')for j,u in ipairs(O)do
e[#e+1]={'b',a.T(u[1])..(b.favorite==j and' *'or''),function()s.go('pastime',j)end,a.T(U.SK[U.SKBY[u[2]]][2])..' · '..(b.hobbies and b.hobbies[j]or 0)}end
return e
end
end
do
local U,a7,cs,d,dq,gf,s=Sim.coldEnv[4374]()
zOo[20]=function()return a7(function()dq(d(-1030))gf(10,74,460,66)s.mid(10,460,94,U.edit..'_',24,true)local ev=U.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local cq=U.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local xJ=U.cap and cq or ev
local bL=U.lat and 1 or 2
local function ad(eH)local B,ej=U.edit:gsub('[^\128-\191]','')if ej<24 then U.edit=U.edit..eH;U.cap=(eH==' 'or eH=='-')end
end
for C=1,#xJ//bL do
local eH=xJ:sub(1+(C-1)*bL,C*bL)cs(6+((C-1)%7)*67,156+(C-1)//7*68,66,66,eH,function()ad(eH)end)end
cs(8,510,102,60,U.lat and'АБВ'or'ABC',function()U.lat=not U.lat end)cs(114,510,96,60,U.cap and'abc'or'ABC',function()U.cap=not U.cap end)
cs(214,510,168,60,d(-1031),function()ad(' ')end)cs(386,510,86,60,'-',function()ad('-')end)cs(8,576,224,60,d(-1032),function()U.edit='';U.cap=true end)cs(238,576,234,60,d(-1033),function()U.edit=U.edit:gsub('[^\128-\191][\128-\191]*$','');if U.edit==''then U.cap=true end end)
cs(8,646,168,68,d(-1034),function()s.back()end)cs(182,646,290,68,d(-1035),function()local l=U.edit:match('^%s*(.-)%s*$')local f=U.who or U.p
if l~=''and f then f.name=l end
U.who=nil
s.back()end,true)end)end
end
do
local J,a,aM,hA,iT,mk,nq,th,zP=Sim.coldEnv[4372]()
zOo[30]=function(b,bi)local dV={}for j=1,hA*b do dV[j]=0 end
local o={bits=dV,h=b,y0=bi}local function jm(h,m)if h<0 or h>=J or m<0 or m>=b then return end
local j=m*hA+(h>>5)+1
dV[j]=dV[j]|(mk>>(h&31))end
local function eA(m,i,e,fD)if m<0 or m>=b then return end
if i<0 then i=0 end
if e>J-1 then e=J-1 end
local aL=m*hA+1
while i<=e do
local qu=i>>5
local nc=(qu<<5)+31
if nc>e then nc=e end
local A=(1<<(32-(i&31)))-1
if(nc&31)<31 then A=A&~((1<<(31-(nc&31)))-1)end
A=A&th
local j=aL+qu
if fD then dV[j]=dV[j]&~A else dV[j]=dV[j]|A end
i=nc+1
end
end
local function aE(a2,dg,aY,az)
if dg==az then
if a2>aY then a2,aY=aY,a2 end
return eA(dg,a2,aY)end
if a2==aY then
if a2<0 or a2>=J then return end
if dg>az then dg,az=az,dg end
if dg<0 then dg=0 end
if az>b-1 then az=b-1 end
local eq,j=mk>>(a2&31),dg*hA+(a2>>5)+1
for B=dg,az do dV[j]=dV[j]|eq;j=j+hA end
return
end
if a2<0 or aY<0 or a2>=J or aY>=J or dg<0 or az<0 or dg>=b or az>=b then
local bX,b4,en,jK=aY-a2,az-dg,0,1
for dQ=1,4 do
local f,p
if dQ==1 then f,p=-bX,a2 elseif dQ==2 then f,p=bX,J-1-a2
elseif dQ==3 then f,p=-b4,dg else f,p=b4,b-1-dg end
if f==0 then
if p<0 then return end
else
local n=p/f
if f<0 then if n>jK then return elseif n>en then en=n end
else if n<en then return elseif n<jK then jK=n end end
end
end
a2,dg,aY,az=a2+bX*en+0.5,dg+b4*en+0.5,a2+bX*jK+0.5,dg+b4*jK+0.5
a2,dg,aY,az=a2//1,dg//1,aY//1,az//1
a2,dg,aY,az=math.tointeger(a2)or 0,math.tointeger(dg)or 0,math.tointeger(aY)or 0,math.tointeger(az)or 0
end
local iB,iC=aY-a2,az-dg
if iB<0 then iB=-iB end
if iC<0 then iC=-iC end
if iB>=iC then
if a2>aY then a2,dg,aY,az=aY,az,a2,dg end
local bL=az>dg and hA or-hA
local j,eq=dg*hA+(a2>>5)+1,mk>>(a2&31)local be,cq,kZ=iC+iC-iB,iC+iC,iB+iB
for B=0,iB do
dV[j]=dV[j]|eq
if be>0 then j=j+bL;be=be-kZ end
be=be+cq
eq=eq>>1
if eq==0 then eq=mk;j=j+1 end
end
else
if dg>az then a2,dg,aY,az=aY,az,a2,dg end
local p8=aY>a2
local j,eq=dg*hA+(a2>>5)+1,mk>>(a2&31)local be,cq,kZ=iB+iB-iC,iB+iB,iC+iC
for B=0,iC do
dV[j]=dV[j]|eq
if be>0 then
if p8 then
eq=eq>>1
if eq==0 then eq=mk;j=j+1 end
elseif eq==mk then eq=1;j=j-1
else eq=eq<<1 end
be=be-kZ
end
be=be+cq
j=j+hA
end
end
end
local a6=math.floor
function o.rect(B,h,m,r,fo,q)h,m,r,fo=a6(h),a6(m)-o.y0,a6(r),a6(fo)
if r<=0 or fo<=0 then return end
if q and q.fill then
local fD=q.color==0
for br=m,m+fo-1 do eA(br,h,h+r-1,fD)end
else
eA(m,h,h+r-1);eA(m+fo-1,h,h+r-1)for br=m+1,m+fo-2 do jm(h,br);jm(h+r-1,br)end
end
end
function o.polyline(B,f)local dz=o.y0
local a2,dg=f[1],f[2]
if math.type(a2)~='integer'then a2=a6(a2)end
if math.type(dg)~='integer'then dg=a6(dg)end
dg=dg-dz
for g=3,#f-1,2 do
local aY,az=f[g],f[g+1]if math.type(aY)~='integer'then aY=a6(aY)end
if math.type(az)~='integer'then az=a6(az)end
az=az-dz
aE(a2,dg,aY,az)
a2,dg=aY,az
end
end
function o.line(B,i,e,EP,v)aE(a6(i),a6(e)-o.y0,a6(EP),a6(v)-o.y0)end
return o
end
zOo[31]=function(w)return string.char(w&255,(w>>8)&255,(w>>16)&255,(w>>24)&255)end
zOo[32]=function(w)return string.char(w&255,(w>>8)&255)end
zOo[33]=function(o)
local dV,b=o.bits,o.h
local bO,wj,vq={},table.unpack,string.pack
for m=b-1,0,-1 do
local i=m*hA+1
if th~=-1 then for j=i,i+hA-1 do dV[j]=dV[j]&th end end
bO[#bO+1]=vq(nq,wj(dV,i,i+hA-1))end
a.room()local jk=table.concat(bO)
bO=nil
local dq=14+40+8
return'BM'..iT(dq+#jk)..iT(0)..iT(dq)..iT(40)..iT(J)..iT(b)..zP(1)..zP(1)..iT(0)..iT(#jk)..iT(2835)..iT(2835)..iT(2)..iT(2)..'\255\255\255\0'..'\0\0\0\0'..jk
end
zOo[34]=function(o)return aM.decode(aM.bmp(o))end
zOo[35]=function(fI)if type(fI)~='string'then pcall(function()if fI.release then fI:release()end end)end
end
zOo[36]=function(l)local Y,fI=pcall(function()return ctx.image:decode(l)end)if Y and fI then return fI end
aM.broken=true
if a.Log and a.Log.note then a.Log.note('map: no picture from ctx.image:decode: '..tostring(fI))end
end
end
do
local a,aU,c3,d,rN,s,ul=Sim.coldEnv[4415]()
zOo[38]=function()local b=a.st.hero
local e={{'h',d(-5822)},{'r',d(-13160),a.money(aU.quote())},{'s',d(-13161)}}
if b.billed then e[#e+1]={'s',a.F(d(-13162),a.money(b.spent),b.skipped)}end
for j,u in ipairs(rN)do
local k=b.living and b.living[j]or 0
local aX=k==0 and d(-13163)or(k==1 and'+'or'++')..' '..a.money(c3(j,k))
e[#e+1]={'b',a.T(u[1])..' · '..aX,function()b.living=b.living or{};b.living[j]=(k+1)%3
end,a.T(u[3]),k==0 and not ul(b,j)and(j==6 and d(-13164)or d(-13165))or nil}
end
e[#e+1]={'b',d(-13166),function()b.living=nil;b.unpaidLiving=nil;a.save()end}e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
end
do
local AS,Bb,CC,E,EZ,Ed,G,I,M,S,V,a,a9,aK,aa,ah,at,cE,d,dZ,gG,iZ,j_,k1,mZ,nE,nm,oo,pI,s,y,yR,yV,ym,zZz=Sim.coldEnv[4387]()
zOo[39]=function(i)local b,c=S(),E.town()local Q,ap=i.k,i.c
local aN=ap*nm[Q][i.d]//100
local k,n,dv=ap-aN,oo(Q,i.d,i.y),nE[Q][i.y]local r=CC(k,n,dv)
local gk=#nm[Q]==1
local e={{'h',G(aK[Q])},{'r',gk and d(-6102)or d(-953),at(ap)}}if not gk then
e[#e+1]={'t',d(-6103)}local t={'g'}for v,w in ipairs(nm[Q])do t[#t+1]={w..'%',function()i.d=v end,i.d==v}end
e[#e+1]=t
end
e[#e+1]={'t',d(-6104)}local t={'g'}for m,w in ipairs(nE[Q])do t[#t+1]={ah(d(-6105),w),function()i.y=m end,i.y==m}end
e[#e+1]=t
if not gk then e[#e+1]={'r',d(-6106),at(aN)}end
e[#e+1]={'r',d(-6107),at(k)}
e[#e+1]={'r',d(-6108),dZ(n)..d(-6109)}e[#e+1]={'r',d(-6110),at(r)..d(-825)}e[#e+1]={'r',d(-6111),at(aN+r*dv*48)}local am=Bb(Q,b,c,r,ap)e[#e+1]={'t',am and d(-6112)..am or d(-6113)}
e[#e+1]={'s',d(-6114)}
e[#e+1]={'b',d(-6115),function()if I.credit(Q,ap,i.fn,i.key,i.d,i.y)then s.back();if i.after then i.after()end;a.note(ah(d(-6116),at(r)))end
end,nil,am or b.cash<aN and ah(d(-6117),at(aN))or nil}return e
end
zOo[56]=function(j)local c,b=E.town(),S()local p=j and iZ(c,j)if not p then return{{'h',d(-6120)},{'t',d(-6121)}}end
local v,z=p.d,c.id
local e={{'h',aa.name(p)}}
yR(e,p,d(-6122)..a.lower(G(p.k.name)),G(j_:get('temper')[p.tm]),yV(z))e[#e+1]={'t',G(j_:get('hi')[p.tm])}e[#e+1]={'t',v.a and d(-6123)..at(v.a)or p.ad and d(-6124)..at(y.price(c,j))
or v.f and d(-6125)or(v.m or 0)>0 and d(-6126)or d(-6127)}if not v.a then
e[#e+1]={'s',d(-6128)..a9(ym(p))..d(-6129)..a9(AS(p))..'.'}
e[#e+1]={'s',k1(p)}end
if v.a or p.ad then
local aI=p.k.cap>0 and p.k.cap<=8 and y.numOf(c.plots[j])==0 and y.isOpen(c,j)and'buy_home'or'buy'local ap=y.price(c,j)e[#e+1]=Ed(aI,j,d(-6130),at(ap),s.back)
local aO=I.creditRow(aI=='buy_home'and'h'or'b',ap,function()return V.run(V.by[aI],nil,j)and true or false end,p.key,s.back)aO[5]=aO[5]or V.can(V.by[aI],nil,j)and d(-6131)or nil
e[#e+1]=aO
end
if not v.a then
e[#e+1]={'b',d(-6132),function()zZz.N2=M(b.cash,pI(p)*4//5)//100;s.go('bid',j)end}e[#e+1]={'b',d(-6133),function()EZ(p)end}end
e[#e+1]={'b',d(-6134),function()
if cE(p)or not gG(30)then return end
E.fx({mood=2})local aA=aa.chance(c,j,30)a.note(d(-6135)..(aA and' '..ah(d(-469),aa.name(aA))or''))
end}if not v.a then e[#e+1]={'b',d(-6136),function()mZ(p)end}end
return e
end
end
do
local d,dB=Sim.coldEnv[4368]()
zOo[42]=function()local e={{'h',d(-789)},{'t',d(-790)}}
for L in dB.text():gmatch('[^\n]+')do e[#e+1]={'s',L}end
return e
end
end
do
local E,G,a,aa,ak,c2,cW,d,dw,gp,km,l1,no,rT,s,sO,uo,ve,y=Sim.coldEnv[4397]()
zOo[43]=function()local q=a.st
local cQ=q and q.hero and not q.hero.dead
return{{'h',d(-10064)},{'b',d(-10038),cW('slots')},
{'b',d(-10065),rT(1)},{'b',d(-10061),cW('help')},{'b',d(-10066),function()a.setLang(not a.ru)end},{'b',d(-789),cW('log')},
{'b',d(-10067),cW('creator')},{'b',d(-10068),function()if not cQ or a.save()then s.home('start')end end},{'b',d(-10069),function()if cQ and not a.save()then return end
a.note(d(-10070))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-10071)..q.seed or'')..' · '..a.memKB()..' KB'}}end
zOo[48]=function()local q=a.st
local b=q and q.hero
local v=b and b.dead
if not v then return{}end
return{{'img',684,function(t,B,m)local H,xr=dw(),a.Ties
local D,c,db,k=ak:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,m,d(-9997),28,true)t:line(10,m+36,470,m+36);t:line(10,m+39,470,m+39);t:line(10,m+65,470,m+65);t:line(10,m+572,470,m+572)
s.mid(0,480,m+43,y.name(c)..' · '..db..d(-9998),16)local l=G(D[(db+v.age)%2+1])s.mid(0,480,m+74,l,s.width(l,26)<=440 and 26 or 20,true)local bJ=m+114
t:rect(14,bJ,152,166);t:rect(17,bJ+3,146,160)a.Face.hero(t,20,bJ+5,1.38)
s.bold(180,bJ,c2(E.name(),22,284),22)s.text(180,bJ+30,(db-v.age)..' — '..db,19)l1(uo(v.cause,y.pair(c),ve(c),v.age)..'.',180,bJ+58,284,18,3)s.text(180,bJ+134,d(-9999)..(v.came or 1)..d(-10000),18)
bJ=l1(G(D[3]),16,bJ+176,448,18,3)+4
local Y,i,e=pcall(xr and xr.words)if not(Y and type(i)=='table')then
for B,f in ipairs(b.pp)do if not f.kin and not f.mate and f.rel>=60 and(not e or f.rel>e.rel)then e=f end end
i=e and d(-10001)..aa.name(e)..'.'
e=nil
end
for B,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bJ=l1(G(p),16,bJ,448,18,3)+4 end
for B,u in ipairs(km(4))do
if bJ<m+500 then s.bold(16,bJ,u[1]..'',16);bJ=l1(a.L(u[2],u[3]),74,bJ,390,16,2)+3 end
end
local ay,iY={},0
for B,f in ipairs(b.pp)do iY=iY+(f.lent or 0)end
if iY>0 then ay[1]=d(-10002)..a.money(iY)end
for B,a0 in ipairs(no.left)do ay[#ay+1]=a0()end
if ay[1]and bJ<m+520 then l1(d(-10003)..table.concat(ay,', ')..'.',16,bJ+2,448,17,2)end
s.bold(16,m+582,c2(sO(k),20,350),20);s.bold(376,m+578,k..'/100',28)
for j=0,4 do gp(t,34+j*40,m+636,15,k>=10+j*18)end
if H.dk then s.text(230,m+626,c2(G(ak:get(22)[H.dk][2])..(H.ds==2 and d(-10004)or d(-10005)),17,236),17)end
end}}end
end
do
local GP,a,d,oi,s=Sim.coldEnv[4426]()
zOo[44]=function()local e,q=GP(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-15786),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()
end,a.T(oi[q.detail or 2])})end
return e
end
end
do
local Bn,CT,Cp,E,M,P,S,W,a,ag,bs,d,fj,fk,gG,hZ,i9,jH,jo,ld,nw,oA,s,st,u1,us,x6,y,ye,zZz=Sim.coldEnv[4389]()
zOo[49]=function()Cp('office')local q,b,o=a.st,S(),fj()local X=o.of
local c=X and q.towns[X.c]if not X or b.town~=X.c then return{{'h',d(-7267)},{'t',d(-7268)}}end
local e={{'h',d(-7269)..y.name(c)},{'s',a.F(d(-7270),a.money(c.gov),X.appr)},i9({d(-7271),d(-7272),d(-770),d(-963)})}
if zZz.cl1==1 then
local N=0
for B,dY in ipairs(nw)do
local mO,ap=X.b[dY[1]]or 100,u1(c,X,dY)N=N+ap
if us(c,dY)then
e[#e+1]={'slide',a.T(dY[2])..' · '..a.money(ap),mO//5+1,31,function(w)w=(w-1)*5
if w==mO then return end
X.b[dY[1]]=w
if w<mO then X.appr=P(0,X.appr-((mO-w)*2+24)//25)end
y.touch(c)end,mO..'%','0%','150%'}else e[#e+1]={'r',a.T(dY[2]),d(-7273)}end
end
e[#e+1]={'slide',d(-7274),X.tax-3,17,function(w)w=w+3
if w==X.tax then return end
if X.tday==q.day then a.note(d(-7275));return end
local v=w-X.tax
X.tax,X.tday=w,q.day
X.appr=W(X.appr-(v>0 and v*2 or v),0,100)a.note(a.F(d(-7276),w,X.appr))end,X.tax..'%','4%','20%'}if a.Towns and a.Towns.ntax then e[#e+1]={'s',a.F(d(-7277),a.Towns.ntax(c))}end
local BZ=a.Towns and a.Towns.taxes and a.Towns.taxes(c,X.tax)or ld(c)*X.tax//10
e[#e+1]={'s',a.F(d(-7278),a.money(BZ),a.money(N),a.money(BZ-N))}
if a.Towns then a.Towns.ledger(e,c)end
local kn=x6(c,X)e[#e+1]={'s',a.F(d(-7279),kn)}
elseif zZz.cl1==2 then
for Q,g in ipairs(ag.list)do
if g.pub and g.from<=a.year()and g.pop<=y.pop(c)*2 and g.need==nil then
local cL,ap=y.count(c,g.id),y.cost(c,g)e[#e+1]={'b',a.T(g.name),function()s.go('project',{t=c.id,kinds={g.id},who='gov'})end,(cL>0 and d(-7280)..cL..' · 'or'')..a.money(ap),c.gov<ap and d(-7281)or nil}
end
end
local dj,ox=0,{}for j,f in ipairs(c.plots)do
if f&63==0 then dj=dj+1
elseif y.ownerOf(f)==0 and y.stageOf(f)~=1 and(y.condOf(f)==0 or y.stageOf(f)==2)and not(a.Hall and a.Hall.razing(c,j))then ox[#ox+1]=j end
end
e[#e+1]={'h',d(-7282)}
e[#e+1]={'s',a.F(d(-7283),dj)}
for B,j in ipairs(ox)do
local g,f=y.at(c,j)local N=y.price(c,j)e[#e+1]={'b',a.T(g.name)..(y.condOf(f)==0 and d(-7284)or d(-7285)),function()s.ask(d(-7286),a.T(g.name)..' · '..a.money(N)..d(-7287),d(-6033),function()
if c.gov<N then return d(-7288)end
a.pay({c.id,'gov'},{c.id,'folk'},N,'land')c.plots[j]=c.plots[j]&~(3<<16)|1<<16
y.touch(c)return d(-7289)
end)end,a.money(N),c.gov<N and d(-7288)or nil}end
e[#e+1]={'s',d(-7290)}
for B,v in ipairs(CT)do
local ap=bs(c,v[3])local i=X.acts and X.acts[v[1]]e[#e+1]={'b',a.T(v[2]),function()X.acts=X.acts or{}X.acts[v[1]]={M(4,(i and i[1]or 0)+2),24}a.pay({c.id,'gov'},{c.id,'folk'},ap,'works')X.appr=W(X.appr+(v[1]=='safe'and-2 or 4),0,100)
y.touch(c)a.note(a.T(v[2])..' '..jH(c)[v[1]]..'/10 · -'..a.money(ap)..d(-7291))end,a.money(ap),c.gov<ap and d(-7281)or i and i[2]>22 and d(-7292)or nil}
end
e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7293),s.link('city')}}elseif zZz.cl1==3 then
e[#e+1]={'bar',d(-7210),X.appr}e[#e+1]={'s',a.F(d(-7294),X.left,a.money(st(c)),X.terms+1)}
e[#e+1]={'b',d(-7295),function()gG(180);X.meet=q.day;X.appr=M(100,X.appr+4);E.fx({mood=-2})a.note(d(-7296))
end,d(-7297),X.meet and q.day-X.meet<7 and d(-7298)or oA(180)}e[#e+1]={'b',d(-7299),function()gG(120);X.grant=q.day
if a.rnd(100)>45+E.q(5)*6 then a.note(d(-7300));return end
local k=bs(c,120+fk(c)*110)a.pay('world',{c.id,'gov'},k,'grant')a.note(a.F(d(-7301),a.money(k)))
end,d(-7302),X.grant and q.day-X.grant<84 and a.F(d(-7303),84-q.day+X.grant)or oA(120)}e[#e+1]={'b',X.debt>0 and d(-7304)..a.money(X.debt)or d(-7305)..a.money(bs(c,600)),function()
X.debt,X.dw=bs(c,690),bs(c,24)a.pay('world',{c.id,'gov'},bs(c,600),'loan')a.note(a.F(d(-7306),a.money(X.dw)))end,nil,X.debt>0 and a.F(d(-7307),a.money(X.dw or 0))or nil}
e[#e+1]={'g',{d(-7308),function()zZz.gV0=0;s.go('cvsum','steal')end},{d(-7309),s.link('flee')},{d(-7249),function()zZz.gV0=0;s.go('cvsum','gift')end},{d(-7251),s.link('stance')},
{d(-7310),function()hZ(d(-7311),d(-7312),d(-7313),function()jo({'1oI','1oI'});s.home('hero')end)end},
{d(-7250),s.link('great')}}e[#e+1]={'s',d(-7315)}else
Bn(e,c)
local r,u=y.labour(c)e[#e+1]={'r',d(-966),tostring(y.pop(c))}e[#e+1]={'r',d(-7316),tostring(r-u)}e[#e+1]={'r',d(-7317),tostring(y.scan(c).shops)}ye(e,c)e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7318),s.link('city')}}
end
return e
end
end
do
local a,d,s,vl=Sim.coldEnv[4393]()
zOo[50]=function()local e=vl()local X=a.st.civ and a.st.civ.of
if X and a.st.hero.town==X.c then table.insert(e,4,{'b',d(-8660),s.link('rules')})end
return e
end
end
do
local a,vl=Sim.coldEnv[4402]()
zOo[51]=function()local e=vl()local X=a.st.civ and a.st.civ.of
return e
end
end
do
local G,P,_,a,a3,ak,cU,d,dw,hY,hZ,x2=Sim.coldEnv[4398]()
zOo[52]=function(r)return P(a.Body.craft(r.c[1]),a.Body.craft(r.c[2])*8//10)end
zOo[53]=function(cJ)local D=dw().o
if cJ then local r=ak:get(42+cJ);return hZ(G(r.t)..'?',G(r.x),d(-10681),9,cJ)end
local e={{'h',d(-10682)}}if not D.k then
e[2]={'s',d(-10683)}e[3]={'t',d(-10684)}
for j=1,6 do
local r=ak:get(42+j)local k=hY(r)local yl=G(r.cn[1])..d(-10685)..G(r.cn[2])..': '..k..' / 35'e[#e+1]={'b',G(r.t),cU(14,'opus',j),nil,k<35 and yl or nil}e[#e+1]={'s',G(r.x)..(k<35 and''or' ('..yl..')')}end
return e
end
local r=ak:get(42+D.k)
local q,rv,eg=D.st,D.fin,7-_()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(t,h,m)for j=1,5 do x2(t,h,m+(j-1)*28,rv or j<q,G(r.s[j]),j==q and not rv)end end}if rv then
e[5]={'t',G(r.r[rv])..((D.left or 0)>0 and d(-10686)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-10687),cU(7)}return e
end
e[5]={'bar',d(-5703),P(0,D.pr)}if D.turn then e[6]={'t',d(-10688)}elseif eg>0 then e[6]={'s',d(-10689)..eg}
else
e[6]={'b',d(-10690),cU(11,1)}e[7]={'s',d(-10691)}e[8]={'b',d(-10692),cU(11,2)}e[9]={'s',d(-10693)}
e[10]={'b',d(-10694),cU(11,3),a.money(a3(2,6,400))}e[11]={'s',d(-10695)}end
e[#e+1]={'b',D.auto and d(-10678)or d(-10679),cU(8,D)}
return e
end
end
do
local G,M,U,W,a,bM,cF,d,fO,s=Sim.coldEnv[4377]()
zOo[54]=function()return{{'img',10,function(t)s.bold(16,12,d(-987),24)if bM.lived()>0 then local l=a.F(d(-1571),bM.lived(),#fO-1);s.text(464-s.width(l,17),18,l,17)end
t:line(0,50,480,50);t:line(0,51,480,51)s.text(16,62,d(-1572),18)local ol=7
local hP=(#fO+ol-1)//ol
U.opage=W(U.opage or 1,1,hP)local i=(U.opage-1)*ol+1
for g=i,M(#fO,i+ol-1)do
local D=fO[g]local m=92+(g-i)*80
local by=U.origin==g
s.round(8,m,464,74);s.hit(8,m,464,74,function()U.origin=g end)if by then t:rect(11,m+3,458,68);t:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(by and 36 or 20,m+8,s.clip(g>1 and g-1 ..'. '..G(D.t)or G(D.t),21,by and 396 or 412),21)
if bM.lived(D.story)then for v=0,2 do t:polyline({440,m+20+v,446,m+27+v,458,m+12+v})end end
s.text(20,m+42,s.clip(cF(G(D.d)),17,440),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-785),20)s.hit(8,662,150,48,function()U.opage=(U.opage-2)%hP+1 end)
s.mid(0,480,674,U.opage..' / '..hP,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-786),20)s.hit(322,662,150,48,function()U.opage=U.opage%hP+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1573),function()a.begin(U.year,nil,U.p,U.origin,U.code,U.nations)end,true)end}}end
end
do
local a,aZ,d,s=Sim.coldEnv[4427]()
zOo[55]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-13029)}}local function aO(ab,ds,uS)e[#e+1]={'b',ab,s.link(ds),uS}end
if b.ill or b.inj or b.health<40 then aO(d(-15829),'clinic')end
if(b.burnout or 0)>=60 then aO(d(-15830),'week_plan')end
if b.stock<3 then e[#e+1]=s.action('buy_food',nil,nil,d(-15831))end
if not b.home then aO(d(-15832),'home')end
if(b.stress or 0)>=60 then aO(d(-15833),'schedule')end
if q.story and q.story.pend and not q.story.off then aO(d(-15834),'story')end
if q.wk and(q.wk.rem or 0)>0 then aO(d(-15835),'week_plan',q.wk.rem..d(-1558))end
local cO,cH=a.Money.service(4)if cH>0 then aO(d(-15836),'bank')end
local ci
for B,D in ipairs(b.prom or{})do ci=math.min(ci or D.due,D.due)end
aO(d(-13518),'duties',ci and math.max(0,ci-q.day)..d(-1558)or nil)
aO(d(-13070),'budget',a.Funds.signed(a.Funds.forecast(4).net-cO))if aZ.town().scarcity then e[#e+1]={'s',d(-15837)..aZ.town().scarcity..'%'}end
aO(d(-15838),'tree')aO(d(-15839),'stops')aO(d(-15840),'performance')e[#e+1]={'t',d(-15841)}for B,n in ipairs(b.reviews or{})do
e[#e+1]={'r',d(-15842)..' '..(n[1]+1)..'–'..(n[1]+n[2]),a.Funds.signed(n[3])}e[#e+1]={'s',a.F(d(-15843),n[4],n[5],n[6],n[7])}end
return e
end
end
Sim.ov=zOo error('',0)
