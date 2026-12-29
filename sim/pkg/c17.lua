local zOo={}
do
local E,G,I,Jl,Jm,N,a,aL,ah,au,bR,ck,d,ip,jp,kH,r9,s,s8,sT,y,zw=Sim.coldEnv[4387]()
zOo[1]=function(as)local q,b=a.st,a.st.hero
local U=b.job
local ie=q.towns[as]local e={{'h',d(-5795)}}local function hQ()s.back();r9('trip',as)end
if not ie then e[2]={'b',d(-772),s.back};return e end
if not U then e[2]={'b',d(-1070),hQ};return e end
local iX=q.towns[U.town]e[2]={'t',I.title(iX,U.plot,U.tier)..' ('..G(y.at(iX,U.plot).name)..')'}e[3]={'t',ah(d(-5796),au(kH(b,U)),y.name(ie))}
e[4]={'b',ah(d(-5797),au(a.Funds.net(iX,U.due))),function()E.lose({'09n','09n'});hQ()end}local ax=(U.wks or 0)>=1 or U.tier>=2 or b.hasRec
e[5]={'b',d(-5798),function()U.leave=q.day+7;hQ()end,nil,not ax and d(-5799)or nil}e[6]={'b',d(-5800),function()s.back()end}
return e
end
zOo[45]=function()local q,b,r=a.st,a.st.hero,bR()local o=r.trip
local e={{'h',d(-5700)}}if not o then e[2]={'t',d(-5701)};return e end
sT(o)local ie=q.towns[o.c]
e[2]={'s',y.name(ie)..', '..G(aL:get(o.k)[1])..d(-5702)..N(0,o.e-q.day)}e[3]={'img',30,function(t,h,m,ix)s.bold(h,m,d(-5703),19)local br=280//o.n
for g=1,o.n do
local bc=h+104+(g-1)*br
if g<=o.p then s.fill(bc,m+4,br-5,14)else t:rect(bc,m+4,br-5,14)end
end
s.bold(h+ix-50,m,o.p..'/'..o.n,19)end}local ae=function()local W,aP=ip(o.h)if jp()then return end
if W then Jm();s.back()elseif aP then a.note(aP)end
end
if not o.on then
e[4]={'t',ah(d(-5704),y.name(ie))}
e[5]={'b',d(-669),function()local W,aP=ip(o.c);if jp()then return end;sT(o);if not W and aP then a.note(aP)end end}e[6]={'b',d(-2561),function()r.trip=nil;s.back()end}return e
end
if b.town==o.c then
e[4]={'t',G(aL:get(o.k)[2])..d(-5705)}
for k=1,s8.n do
local i=s8:get(k)if not i[10]or i[10]==o.k then
local dg=o.u[k]e[#e+1]={'s',dg and d(-5706)or i[2]..d(-5707)..i[3]..(i[4]~=0 and d(-5708)..(i[4]>0 and'+'or'')..i[4]or'')..(i[5]>0 and d(-5709)or'')}
e[#e+1]={'b',ck(G(i[1]),o),function()Jl(k)end,nil,dg and''or nil}end
end
else e[4]={'t',b.town==o.h and d(-5710)or d(-5711)}end
local t=zw(o)e[#e+1]={'b',d(-5712)..(t==1 and d(-5713)or t==2 and d(-5714)or t==3 and d(-5715)or d(-5716)),ae,nil,nil}if t<3 and q.day<o.e then e[#e+1]={'s',d(-5717)}end
return e
end
end
do
local _,a,b2,d,dI,pc,s,yB=Sim.coldEnv[4406]()
zOo[2]=function()local b=a.st.hero
local e={{'h',d(-12715)},{'s',d(-12716)}}
if not b.keeps then e[#e+1]={'t',d(-12717)}end
for k,aY in ipairs(b2)do
local n=b.keeps and b.keeps[k]if n then
e[#e+1]={'b',a.T(aY),function()s.go('keepsake',k)end,a.T(dI[n.status])}
e[#e+1]={'s',a.st.y0+n.day//336 ..' · '..a.Town.name(a.st.towns[n.town])}end
end
return e
end
zOo[3]=function(k)local b=a.st.hero
local n=b.keeps and b.keeps[k]if not n then return s.screens.keeps()end
local e={{'h',a.T(b2[k])},{'r',a.Town.name(a.st.towns[n.town]),tostring(a.st.y0+n.day//336)},
{'r',a.T(dI[n.status]),a.F(d(-12718),n.gen)}}if n.who then e[#e+1]={'t',_.name(n.who)}end
if pc(b,k)then
e[#e+1]=yB(k)e[#e+1]={'s',d(-12719)}for B,f in ipairs(b.pp)do if f.town==b.town then e[#e+1]=yB(k,f)end end
end
return e
end
end
do
local E,G,M,N,R,S,Y,a,ah,c3,d,dT,eS,gS,hn,iV,kW,pT,rZ,s,sL,wT,y=Sim.coldEnv[4383]()
zOo[4]=function(k)local q,b,x=a.st,S(),ah()local g=x.kids[k]if not g then return{{'h',d(-986)}}end
c3(g)local i=eS(g)local e={{'h',gS(g)..', '..i},{'s',(g.f and d(-3965)or d(-3966))..a.dmy(g.b)},
{'img',134,function(t,h,m)s.round(h,m,116,128)a.Face.draw(t,h+4,m+6,1.08,pT(g),i,g.bond>=60 and 1 or g.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3603)..g.bond..'/100',18)kW(t,h+128,m+28,320,g.bond)local l=i<7 and d(-3967)or d(-3968)..rZ(g)..'.'
if g.lv then l=l..' '..d(-3969)..g.lv..'/100.'end
local cg=s.wrap(l,17,318)for j=1,M(#cg,4)do s.text(h+128,m+48+(j-1)*21,cg[j],17)end
end},{'s',d(-3970)..G(wT[g.ch])},{'img',84,function(t,h,m)
for C=1,6 do
local dE,dJ=h+(C-1)%2*232,m+(C-1)//2*26
s.text(dE,dJ,G(E.STATS[C][1]),16)t:rect(dE+138,dJ+5,62,10)s.fill(dE+140,dJ+7,58*g.st[C]//7,6)s.bold(dE+206,dJ,tostring(g.st[C]),16)end
end}}if not g.away and i<18 then
e[#e+1]={'b',d(-3971),function()s.go('parenting',k)end,a.Household.style(g)}
end
if g.wed then
local b2={}for B,t in ipairs(x.gk or{})do if t.p==k then b2[#b2+1]=gS(t)..', '..eS(t)end end
e[#e+1]={'s',(g.f and d(-3972)or d(-3973))..(b2[1]and d(-3974)..table.concat(b2,'; ')or'')..'.'}
end
if g.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{b.town,'gov'},3,'family')q.min=q.min+30
g.mail,g.bond=q.day,Y(g.bond+4,0,100)a.note(d(-3975))end,a.span(30)..' · '..a.money(3),(g.mail or-9)>q.day-7 and d(-3976)
or not y.has(E.town(),'mail')and d(-461)or sL(30)or dT(3)or nil}if i>=18 then
local O=Y(b.cash//10,10*R,50000*R)e[#e+1]={'b',d(-3977),function()
a.pay('hero','world',O,'family')g.cash,g.sent,g.bond=(g.cash or 0)+O,q.day,M(100,g.bond+7)a.note(gS(g)..': '..d(-3978)..a.money(O)..d(-3979))
end,a.money(O),(g.sent or-99)>q.day-60 and gS(g)..': '..d(-3980)or dT(O)or nil}e[#e+1]={'r',d(-3981),a.money(g.cash or 0)}end
elseif g.sch~=3 then
local function CV(aF,gO,aZ)return function()q.min=q.min+aF;g.day=q.day;E.fx({energy=-gO});aZ()end,not(iV()or not b.home)and d(-3982)or g.day==q.day and d(-3983)
or b.energy<gO+5 and d(-1703)or sL(aF)or nil
end
local aZ,am=CV(60,4,function()g.bond=Y(g.bond+4,0,100)E.fx({mood=10})local C=a.rnd(6)local ct=a.rnd(14)==1 and hn(g,C)a.note(d(-3975)..(ct and' '..G(E.STATS[C][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3984)or d(-3985),aZ,a.span(60),am}if i>=8 then
aZ,am=CV(120,10,function()g.lv=M(N(5,b.skill*7//10),(g.lv or 0)+1)g.bond=Y(g.bond+2,0,100)a.note(d(-989)..': '..g.lv..'/100')
end)e[#e+1]={'b',d(-3986),aZ,a.span(120),am}end
end
if not g.away then e[#e+1]={'b',d(-3987),function()s.go('upbring',k)end}end
e[#e+1]={'s',d(-3988)}
return e
end
end
do
local E,G,K,M,N,S,Y,a,at,d,dI,eI,ek,fk,gg,p,r7,rz,s,s0,wd,y=Sim.coldEnv[4391]()
zOo[5]=function()local q=a.st
if not q.law then q.law={cs={},terms=0,lore=0}end
return q.law
end
zOo[6]=function(z)local x=S().fame;return x and x[z]or 0 end
zOo[7]=function(bq)local q=a.st
local function n(g,j)return a.hash(q.seed,bq*131+17,870+g)%j+1 end
local l,u,m,h=n(1,10),n(2,10),a.year(),a.hash(q.seed,bq,97)
local kj=l<=3 and 1 or l<=7 and 2 or 3
local f7=(u<=2 and 1868+n(3,50)or u<=8 and 1920+n(3,75)or 9999)+(kj==3 and 25 or kj==1 and-15 or 0)return{harsh=kj,death=m<f7,life=not(kj==1 and m>=1975),top=(kj==1 and 21 or kj==2 and 25 or 30)*ek,k=kj==1 and 7 or kj==2 and 10 or 14,
board=(kj==1 and 12 or kj==2 and 18 or 25)*ek,bet=h%3,debt=h%4==0,indep=Y(4+h//8%6+(m>=1970 and 1 or 0),2,10)}end
zOo[8]=function(c)local x=rz(c.id)return Y(18+M(y.count(c,'police'),3)*14+(c.cap and 10 or 0)+(x<0 and 10 or-M(10,x//5))-p(4)*5-p(6)*4-p(3)*4,5,95)
end
zOo[9]=function(c)local j=s0(c or E.town())return j<25 and d(-7899)or j<45 and d(-7900)or j<65 and d(-7901)or d(-7902)
end
zOo[10]=function()local q,b,cn=a.st,S(),dI()
local bq=r7()local cB=fk.code(bq)local e={{'h',d(-7990)},{'s',K.natName(bq)..' · '..fk.risk()},{'t',(cB.bet==0 and d(-7991)or cB.bet==1 and d(-7992)or d(-7993))
..(cB.debt and d(-7994)or d(-7995))..(cB.indep>=7 and d(-7996)or d(-7997))},
{'b',d(-7998),s.link('lawcode')}}if b.jail then e[#e+1]={'b',d(-7856),function()s.home('prison')end}end
if(cn.prob or 0)>q.day then e[#e+1]={'s',d(-7999)..cn.prob-q.day}end
for B,aD in ipairs(cn.cs)do gg(e,aD,aD.nat==bq)end
if at.street and not b.jail then e[#e+1]={'gap',8};e[#e+1]={'b',d(-8000),s.link('street')}end
return e
end
zOo[11]=function(v)if v>=90000 then return d(-7891)end
if v<60 then return v..d(-7892)end
local m,l=v//ek,''local A,i,e=(v-m*ek)//28,m%10,m%100
if m>0 then
l=m..(m==1 and d(-7893)or i==1 and e~=11 and d(-7894)or i>=2 and i<=4 and(e<12 or e>14)and d(-7895)or d(-7896))end
if A>0 and m<10 then l=l..(l~=''and' 'or'')..A..(A==1 and d(-7897)or d(-7898))end
return l
end
zOo[12]=function(c,j)local h=M(j,20000000)*100//N(20000,y.wage(c,420)*48)local n=M(h,40000)while n*n>h do n=(n+h//n)//2 end
return Y(403*n//10,45,30*ek)end
zOo[13]=function()local bq,c=r7(),E.town()local cB,bR=fk.code(bq),y.wage(c,420)*48
local bP={{{'1z1','1z1'},12},{{'1qU','1qU'},270},{{'1qQ','1qQ'},500},{{'1qN','1qN'},6*ek},{{'1qL','1qL'},15*ek},{{'1z2','1z2'},2*ek},{{'1z3','1z3'},300},{{'1qX','1qX'},2*ek},
{d(-8004)..a.money(bR),wd(c,bR)},{d(-8004)..a.money(bR*100),wd(c,bR*100)}}return{{'h',d(-8005)},{'s',K.natName(bq)},{'t',(cB.harsh==1 and d(-8006)or cB.harsh==2 and d(-8007)or d(-8008))
..(cB.death and d(-8009)..(cB.harsh==1 and d(-8010)or'')..d(-8011)..(cB.harsh==3 and d(-8012)or'. ')or d(-8013))
..(cB.life and d(-8014)or d(-8015))..d(-8016)..eI(cB.top)..'.'},{'img',#bP*30+4,function(t,h,m,r)for k,n in ipairs(bP)do
local bu=m+k*30-26
s.text(h,bu,G(n[1]),18)s.bold(h+280,bu,'~ '..eI(M(cB.top,N(1,n[2]*cB.k//10))),18)t:line(h,bu+25,h+r,bu+25)end
end},{'s',d(-8017)}}
end
end
do
local E,I,a,d,s,wS,y,yp=Sim.coldEnv[4374]()
zOo[14]=function()local b2={d(-847),d(-848),d(-849),d(-850)}local e={{'h',d(-851)}}
e[#e+1]={'b',d(-852),s.link('compare')}for g=1,4 do e[#e+1]={'b',(I.on[g]and'[x]  'or'[  ]  ')..b2[g],function()I.toggle(g)end}end
if ctx and ctx.layers then
e[#e+1]={'b',(I.plain and'[x]  'or'[  ]  ')..d(-853),function()I.toggle(5)end}
e[#e+1]={'s',d(-854)}end
return e
end
zOo[37]=function(eM)local c=E.town()local b3
for B,o in ipairs(wS)do if o[1]==eM then b3=a.T(o[2])end end
local e={{'h',b3}}
local db
for k=1,#c.plots do
if yp(c,k)==eM then
local g,f=y.at(c,k)local v=y.wardOf(k)if v~=db then db=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(c,v)}end
local fv
if not g then fv=a.money(y.land(c))else
fv=y.condOf(f)..'/10'if y.stageOf(f)==0 then fv=fv..' · '..(g.cap>0 and y.numOf(f)..'/'..g.cap or y.staff(c,k)..'/'..g.jobs)end
local aK=y.ownerOf(f)fv=fv..' · '..(aK==2 and d(-975)or aK==1 and d(-976)or a.money(y.price(c,k)))end
e[#e+1]={'b',g and(y.condOf(f)==0 and d(-919)..a.lower(a.T(g.name))or a.T(g.name))or d(-917),function()s.go('spot',k)end,fv}
end
end
return e
end
end
do
zOo[15]=function(g)return 6+(g.jobs+g.cap)//8 end
end
do
local BB,FA,I,Y,a,eK,fy,gf,ib,iy,jU,ks,lA,lJ,mB,qx,up,vU,wZ,wk,x9,xA,yT,yU,zZz=Sim.coldEnv[4372]()
zOo[16]=function()local d1=jU()a.st.mapView=d1~=0 and d1 or nil
end
zOo[17]=function(g)if g==5 then I.plain=not I.plain;I.drop()else I.on[g]=not I.on[g]end
BB()end
zOo[21]=function(h,m,l,d8)zZz.ac2[#zZz.ac2+1]={h,m,l,d8,2}end
zOo[22]=function(t,jH)qx(t,x9(jH//1024,jH%1024))end
zOo[23]=function(h,m)zZz.ac2[#zZz.ac2+1]={h-14,Y(m-27,eK,gf-29),29,30,4}zZz.gd0=zZz.gd0+5
end
zOo[24]=function(hJ,ab)local v=hJ[ab]if not v then
v=xA:get(ab,true)local j=#v[4]//4+1
for B in v[3]:gmatch(' ')do j=j+1 end
v={v,j}hJ[ab]=v
end
return v
end
zOo[25]=function(t,P,op,aR,ng)local x=a.U.font
for g=aR or 1,ng or#P do
local f=P[g]
if type(f)=='number'then FA(t,f);goto next end
if type(f)=='string'then
qx(t,(a.Iso.unpack(f)))goto next
end
do
local n=f[5]if op and(n==4 or n==2)then op[#op+1]=f
elseif n==5 then wk(t,f[3],f[1],f[2])elseif n==4 then up(t,f)elseif not n then qx(t,f)
elseif n==0 then t:rect(f[1],f[2],f[3],f[4],ib)elseif n==1 then t:rect(f[1],f[2],f[3],f[4],lA)elseif n==3 then t:rect(f[1],f[2],f[3],f[4])else t:text(f[1],f[2],f[3],{font=x(f[4])})end
end::next::end
end
zOo[26]=function(L,jI)if I.rec and not(jI and I.img)then I.forget();a.collect()end
zZz.ac2,zZz.gd0,zZz.co1={},0,a.st.seed
fy()local cg=zZz.e99
if jI then zZz.e99=wZ end
local bv,cW,B,fJ,f2=ks()local W,a3=pcall(function()if bv then iy();yU(fJ,f2)
else
local dc,dx=mB(cW)iy(dc,dx,dc+479,dx+gf-eK,{-dc,eK-dx})yT(cW,fJ,f2)end
end)iy()zZz.e99=cg
if not W then zZz.ac2,zZz.dr14={},nil;error(a3,0)end
if jI then zZz.cp18={L,{bv,cW},zZz.ac2,zZz.dr14 or false}else I.rec,I.cells,zZz.mO17=zZz.ac2,zZz.dr14,L end
zZz.ac2,zZz.dr14={},nil
a.collect()end
zOo[27]=function()fy()local P=zZz.cp18[3]local j=#P
if not zZz.cp18[5]then
zZz.cp18[5],zZz.cp18[6]=a.Raster.new(gf-eK+1,eK),{}vU(zZz.cp18[5],P,zZz.cp18[6],1,j//2)else
vU(zZz.cp18[5],P,zZz.cp18[6],j//2+1,j)zZz.cp18[3],zZz.cp18[7]=nil,true
end
a.collect()end
zOo[28]=function()fy()local p=zZz.cp18
zZz.cp18=nil
a.collect()local eg=a.Raster.show(p[5])p[5]=nil
if not eg then I.forget();return end
if I.img and I.img~=eg then a.Raster.drop(I.img)end
I.img,I.view,I.rec,I.cells,zZz.mO17=eg,p[2],p[6],p[4]or nil,p[1]
end
zOo[29]=function()local w=I.img and I.view
if not w then return end
local bv,cW=ks()if(bv or false)~=(w[1]or false)then return end
if bv or cW==w[2]then return 0,0 end
local a2,a9=I.spot(cW,false,w[2])
local a_,az=I.spot(cW,false,cW)local bY,b4=a_-a2,az-a9
if lJ(bY)>400 or lJ(b4)>420 then return end
if not(ctx.api and(ctx.api.minor or 0)>=13)then return 0,0 end
return bY,b4
end
end
do
local Bi,G,a,aX,d,dd,gh,s,sJ,u7=Sim.coldEnv[4415]()
zOo[18]=function()local q,b,c=a.st,a.st.hero,aX.town()local e={{'h',d(-10033)},{'r',aX.name(),a.T(Bi[a.Self.class(b)])},
{'g',{d(-13141),s.link('clan')},{d(-13077),s.link('estates')}},{'g',{d(-836),function()s.go('project',{t=c.id,home=true,who='hero'})end},{d(-13142),a.Plan.target}}}e[#e+1]={'b',d(-992),s.link('deeds')}
if(b.debt or 0)>0 then e[#e+1]={'b',d(-13143),s.link('fate'),a.money(b.debt)}end
local zK=q.heritage or{}for k=#zK,1,-1 do
local n=zK[k]e[#e+1]={'t',(n.person and a.People.name(n.person)or n.who)..' · '..dd(n)..' · '..a.years(n.age)..' · '..gh(n.cause)}
e[#e+1]={'r',a.T(Bi[n.rank]),a.money(n.cash)..' · '..n.shifts..d(-1557)}end
e[#e+1]={'b',d(-973),function()s.go('local_history',c.id)end,G.name(c)}local sG=q.sites or{}for k=#sG,1,-1 do
local n=sG[k]
local u_=n.id and a.Civic.projectName(n.id)or a.T(a.K.list[a.K.by[n.kind]].name)..' №'..n.plot
e[#e+1]={'b',dd(n)..' · '..u_,function()s.go('local_history',n.town)end,G.name(q.towns[n.town])}end
return e
end
zOo[40]=function(v)return{v.clean,v.care,v.safe}end
zOo[41]=function(z)local c=a.st.towns[z]or aX.town()
local e={{'h',G.name(c)},{'s',d(-13128)},{'r',d(-13129),table.concat(sJ(a.Civic.scales(c)),' / ')},{'r',d(-13130),tostring(G.pop(c))}}
local P=c.chron or{}for k=#P,1,-1 do
local n=P[k]e[#e+1]={'t',dd(n)..' · '..a.Civic.projectName(n.id)..' · '..n.who}if n.cost then e[#e+1]={'r',d(-13131),a.money(n.cost)}end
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
local v,u=b.dead,b.exposure or{}local e={{'h',aX.name(b)},{'r',d(-1062),a.T(u7[a.st.level or 2])},{'r',d(-13115),tostring(v and v.age or aX.age())},{'r',d(-13116),tostring(b.shifts)}}
if v then
e[#e+1]={'t',d(-13117)..' '..gh(v.cause)}if v.note then e[#e+1]={'s',a.T(v.note)}end
for g,i in pairs(b.ail or{})do
e[#e+1]={'r',a.cap(gh(g)),d(-13118)..' '..i.s}end
end
e[#e+1]={'s',d(-13119)}for k,g in ipairs({'ill','street','hungry','low'})do
e[#e+1]={'r',a.T(({{'3D0','3D0'},{'3D1','3D1'},{'3D2','3D2'},{'3D3','3D3'}})[k]),tostring(u[g]or 0)}
end
local P={}for g,j in pairs(b.damage or{})do P[#P+1]={g,j}end
table.sort(P,function(i,e)return i[2]>e[2]end)for B,n in ipairs(P)do e[#e+1]={'r',a.cap(gh(n[1])),'-'..n[2]}end
e[#e+1]={'b',d(-772),s.back}return e
end
end
do
local I,P,T,a,d,s=Sim.coldEnv[4418]()
zOo[19]=function()local b=a.st.hero
local e={{'h',d(-13237)}}I.rows(e,b)e[#e+1]={'s',d(-13238)}
e[#e+1]=s.action('quiet')for k,u in ipairs(P)do
e[#e+1]={'b',a.T(u[1])..(b.favorite==k and' *'or''),function()s.go('pastime',k)end,a.T(T.SK[T.SKBY[u[2]]][2])..' · '..(b.hobbies and b.hobbies[k]or 0)}end
return e
end
end
do
local T,a,a8,cq,d,dt,gg,s=Sim.coldEnv[4375]()
zOo[20]=function()return a8(function()dt(d(-1030))gg(10,74,460,66)s.mid(10,460,94,T.edit..'_',24,true)local eD=T.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local ct=T.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local xV=T.cap and ct or eD
local bM=T.lat and 1 or 2
local function ad(eN)local B,dn=T.edit:gsub('[^\128-\191]','')if dn<24 then T.edit=T.edit..eN;T.cap=(eN==' 'or eN=='-')end
end
for C=1,#xV//bM do
local eN=xV:sub(1+(C-1)*bM,C*bM)cq(6+((C-1)%7)*67,156+(C-1)//7*68,66,66,eN,function()ad(eN)end)end
if a.zh then
cq(8,510,102,60,d(-16556),function()local W,n=pcall(function()return ctx.input:text({title=d(-1030),text=#T.edit<=36 and T.edit or'',max_bytes=36},function(B,l)
if type(l)=='string'then T.edit=l:gsub('[%c]','')end
s.redraw()end)end)if not W or n==false then a.note(d(-16557))end
end)else cq(8,510,102,60,T.lat and'АБВ'or'ABC',function()T.lat=not T.lat end)end
cq(114,510,96,60,T.cap and'abc'or'ABC',function()T.cap=not T.cap end)cq(214,510,168,60,d(-1031),function()ad(' ')end)cq(386,510,86,60,'-',function()ad('-')end)cq(8,576,224,60,d(-1032),function()T.edit='';T.cap=true end)
cq(238,576,234,60,d(-1033),function()T.edit=T.edit:gsub('[^\128-\191][\128-\191]*$','');if T.edit==''then T.cap=true end end)cq(8,646,168,68,d(-1034),function()s.back()end)cq(182,646,290,68,d(-1035),function()local l=T.edit:match('^%s*(.-)%s*$')
local f=T.who or T.p
if l~=''and f then f.name=l end
T.who=nil
s.back()end,true)end)end
end
do
local K,a,aN,hF,iZ,mq,nw,to,z2=Sim.coldEnv[4373]()
zOo[30]=function(b,a9)local d1={}for k=1,hF*b do d1[k]=0 end
local o={bits=d1,h=b,y0=a9}local function jq(h,m)if h<0 or h>=K or m<0 or m>=b then return end
local k=m*hF+(h>>5)+1
d1[k]=d1[k]|(mq>>(h&31))end
local function eI(m,i,e,fE)if m<0 or m>=b then return end
if i<0 then i=0 end
if e>K-1 then e=K-1 end
local aM=m*hF+1
while i<=e do
local qD=i>>5
local ng=(qD<<5)+31
if ng>e then ng=e end
local A=(1<<(32-(i&31)))-1
if(ng&31)<31 then A=A&~((1<<(31-(ng&31)))-1)end
A=A&to
local k=aM+qD
if fE then d1[k]=d1[k]&~A else d1[k]=d1[k]|A end
i=ng+1
end
end
local function aE(a2,di,a_,az)
if di==az then
if a2>a_ then a2,a_=a_,a2 end
return eI(di,a2,a_)end
if a2==a_ then
if a2<0 or a2>=K then return end
if di>az then di,az=az,di end
if di<0 then di=0 end
if az>b-1 then az=b-1 end
local ey,k=mq>>(a2&31),di*hF+(a2>>5)+1
for B=di,az do d1[k]=d1[k]|ey;k=k+hF end
return
end
if a2<0 or a_<0 or a2>=K or a_>=K or di<0 or az<0 or di>=b or az>=b then
local bY,b4,ev,jQ=a_-a2,az-di,0,1
for dU=1,4 do
local f,p
if dU==1 then f,p=-bY,a2 elseif dU==2 then f,p=bY,K-1-a2
elseif dU==3 then f,p=-b4,di else f,p=b4,b-1-di end
if f==0 then
if p<0 then return end
else
local n=p/f
if f<0 then if n>jQ then return elseif n>ev then ev=n end
else if n<ev then return elseif n<jQ then jQ=n end end
end
end
a2,di,a_,az=a2+bY*ev+0.5,di+b4*ev+0.5,a2+bY*jQ+0.5,di+b4*jQ+0.5
a2,di,a_,az=a2//1,di//1,a_//1,az//1
a2,di,a_,az=math.tointeger(a2)or 0,math.tointeger(di)or 0,math.tointeger(a_)or 0,math.tointeger(az)or 0
end
local iH,iI=a_-a2,az-di
if iH<0 then iH=-iH end
if iI<0 then iI=-iI end
if iH>=iI then
if a2>a_ then a2,di,a_,az=a_,az,a2,di end
local bM=az>di and hF or-hF
local k,ey=di*hF+(a2>>5)+1,mq>>(a2&31)local a3,ct,k6=iI+iI-iH,iI+iI,iH+iH
for B=0,iH do
d1[k]=d1[k]|ey
if a3>0 then k=k+bM;a3=a3-k6 end
a3=a3+ct
ey=ey>>1
if ey==0 then ey=mq;k=k+1 end
end
else
if di>az then a2,di,a_,az=a_,az,a2,di end
local qh=a_>a2
local k,ey=di*hF+(a2>>5)+1,mq>>(a2&31)local a3,ct,k6=iH+iH-iI,iH+iH,iI+iI
for B=0,iI do
d1[k]=d1[k]|ey
if a3>0 then
if qh then
ey=ey>>1
if ey==0 then ey=mq;k=k+1 end
elseif ey==mq then ey=1;k=k-1
else ey=ey<<1 end
a3=a3-k6
end
a3=a3+ct
k=k+hF
end
end
end
local a7=math.floor
function o.rect(B,h,m,r,fr,q)h,m,r,fr=a7(h),a7(m)-o.y0,a7(r),a7(fr)
if r<=0 or fr<=0 then return end
if q and q.fill then
local fE=q.color==0
for bu=m,m+fr-1 do eI(bu,h,h+r-1,fE)end
else
eI(m,h,h+r-1);eI(m+fr-1,h,h+r-1)for bu=m+1,m+fr-2 do jq(h,bu);jq(h+r-1,bu)end
end
end
function o.polyline(B,f)local dD=o.y0
local a2,di=f[1],f[2]
if math.type(a2)~='integer'then a2=a7(a2)end
if math.type(di)~='integer'then di=a7(di)end
di=di-dD
for g=3,#f-1,2 do
local a_,az=f[g],f[g+1]if math.type(a_)~='integer'then a_=a7(a_)end
if math.type(az)~='integer'then az=a7(az)end
az=az-dD
aE(a2,di,a_,az)
a2,di=a_,az
end
end
function o.line(B,i,e,E5,v)aE(a7(i),a7(e)-o.y0,a7(E5),a7(v)-o.y0)end
return o
end
zOo[31]=function(w)return string.char(w&255,(w>>8)&255,(w>>16)&255,(w>>24)&255)end
zOo[32]=function(w)return string.char(w&255,(w>>8)&255)end
zOo[33]=function(o)
local d1,b=o.bits,o.h
local bP,wr,vx={},table.unpack,string.pack
for m=b-1,0,-1 do
local i=m*hF+1
if to~=-1 then for k=i,i+hF-1 do d1[k]=d1[k]&to end end
bP[#bP+1]=vx(nw,wr(d1,i,i+hF-1))end
a.room()local jo=table.concat(bP)
bP=nil
local dt=14+40+8
return'BM'..iZ(dt+#jo)..iZ(0)..iZ(dt)..iZ(40)..iZ(K)..iZ(b)..z2(1)..z2(1)..iZ(0)..iZ(#jo)..iZ(2835)..iZ(2835)..iZ(2)..iZ(2)..'\255\255\255\0'..'\0\0\0\0'..jo
end
zOo[34]=function(o)return aN.decode(aN.bmp(o))end
zOo[35]=function(eg)if type(eg)~='string'then pcall(function()if eg.release then eg:release()end end)end
end
zOo[36]=function(l)local W,eg=pcall(function()return ctx.image:decode(l)end)if W and eg then return eg end
aN.broken=true
if a.Log and a.Log.note then a.Log.note('map: no picture from ctx.image:decode: '..tostring(eg))end
end
end
do
local a,aU,c4,d,rU,s,ut=Sim.coldEnv[4416]()
zOo[38]=function()local b=a.st.hero
local e={{'h',d(-5822)},{'r',d(-13160),a.money(aU.quote())},{'s',d(-13161)}}
if b.billed then e[#e+1]={'s',a.F(d(-13162),a.money(b.spent),b.skipped)}end
for k,u in ipairs(rU)do
local j=b.living and b.living[k]or 0
local aY=j==0 and d(-13163)or(j==1 and'+'or'++')..' '..a.money(c4(k,j))
e[#e+1]={'b',a.T(u[1])..' · '..aY,function()b.living=b.living or{};b.living[k]=(j+1)%3
end,a.T(u[3]),j==0 and not ut(b,k)and(k==6 and d(-13164)or d(-13165))or nil}
end
e[#e+1]={'b',d(-13166),function()b.living=nil;b.unpaidLiving=nil;a.save()end}e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
end
do
local A6,Bq,CS,E,Eu,Ff,G,I,M,S,X,_,a,aL,ah,au,bb,cF,d,d5,gI,i4,j6,k9,m2,nK,ns,oz,pR,s,y,y2,y6,yy,zZz=Sim.coldEnv[4388]()
zOo[39]=function(i)local b,c=S(),E.town()local Q,ap=i.k,i.c
local aK=ap*ns[Q][i.d]//100
local j,n,dz=ap-aK,oz(Q,i.d,i.y),nK[Q][i.y]local r=CS(j,n,dz)
local gl=#ns[Q]==1
local e={{'h',G(aL[Q])},{'r',gl and d(-6102)or d(-953),au(ap)}}if not gl then
e[#e+1]={'t',d(-6103)}local t={'g'}for v,w in ipairs(ns[Q])do t[#t+1]={w..'%',function()i.d=v end,i.d==v}end
e[#e+1]=t
end
e[#e+1]={'t',d(-6104)}local t={'g'}for m,w in ipairs(nK[Q])do t[#t+1]={ah(d(-6105),w),function()i.y=m end,i.y==m}end
e[#e+1]=t
if not gl then e[#e+1]={'r',d(-6106),au(aK)}end
e[#e+1]={'r',d(-6107),au(j)}
e[#e+1]={'r',d(-6108),d5(n)..d(-6109)}e[#e+1]={'r',d(-6110),au(r)..d(-825)}e[#e+1]={'r',d(-6111),au(aK+r*dz*48)}local am=Bq(Q,b,c,r,ap)e[#e+1]={'t',am and d(-6112)..am or d(-6113)}
e[#e+1]={'s',d(-6114)}
e[#e+1]={'b',d(-6115),function()if I.credit(Q,ap,i.fn,i.key,i.d,i.y)then s.back();if i.after then i.after()end;a.note(ah(d(-6116),au(r)))end
end,nil,am or b.cash<aK and ah(d(-6117),au(aK))or nil}return e
end
zOo[56]=function(k)local c,b=E.town(),S()local p=k and i4(c,k)if not p then return{{'h',d(-6120)},{'t',d(-6121)}}end
local v,z=p.d,c.id
local e={{'h',_.name(p)}}
y2(e,p,d(-6122)..a.lower(G(p.k.name)),G(j6:get('temper')[p.tm]),y6(z))e[#e+1]={'t',G(j6:get('hi')[p.tm])}e[#e+1]={'t',v.a and d(-6123)..au(v.a)or p.ad and d(-6124)..au(y.price(c,k))
or v.f and d(-6125)or(v.m or 0)>0 and d(-6126)or d(-6127)}if not v.a then
e[#e+1]={'s',d(-6128)..bb(yy(p))..d(-6129)..bb(A6(p))..'.'}
e[#e+1]={'s',k9(p)}end
if v.a or p.ad then
local aI=p.k.cap>0 and p.k.cap<=8 and y.numOf(c.plots[k])==0 and y.isOpen(c,k)and'buy_home'or'buy'local ap=y.price(c,k)e[#e+1]=Eu(aI,k,d(-6130),au(ap),s.back)
local aO=I.creditRow(aI=='buy_home'and'h'or'b',ap,function()return X.run(X.by[aI],nil,k)and true or false end,p.key,s.back)aO[5]=aO[5]or X.can(X.by[aI],nil,k)and d(-6131)or nil
e[#e+1]=aO
end
if not v.a then
e[#e+1]={'b',d(-6132),function()zZz.O2=M(b.cash,pR(p)*4//5)//100;s.go('bid',k)end}e[#e+1]={'b',d(-6133),function()Ff(p)end}end
e[#e+1]={'b',d(-6134),function()
if cF(p)or not gI(30)then return end
E.fx({mood=2})local aA=_.chance(c,k,30)a.note(d(-6135)..(aA and' '..ah(d(-469),_.name(aA))or''))
end}if not v.a then e[#e+1]={'b',d(-6136),function()m2(p)end}end
return e
end
end
do
local d,dF=Sim.coldEnv[4369]()
zOo[42]=function()local e={{'h',d(-789)},{'t',d(-790)}}
for J in dF.text():gmatch('[^\n]+')do e[#e+1]={'s',J}end
return e
end
end
do
local E,G,_,a,ak,c3,cL,d,dA,g_,gp,kt,nu,r_,s,sV,uw,vl,y=Sim.coldEnv[4398]()
zOo[43]=function()local q=a.st
local cR=q and q.hero and not q.hero.dead
return{{'h',d(-10064)},{'b',d(-10038),cL('slots')},
{'b',d(-10065),r_(1)},{'b',d(-10061),cL('help')},{'b',d(-10066),cL('lang')},{'b',d(-789),cL('log')},{'b',d(-10067),cL('creator')},
{'b',d(-10068),function()if not cR or a.save()then s.home('start')end end},{'b',d(-10069),function()if cR and not a.save()then return end
a.note(d(-10070))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-10071)..q.seed or'')..' · '..a.memKB()..' KB'}}end
zOo[48]=function()local q=a.st
local b=q and q.hero
local v=b and b.dead
if not v then return{}end
return{{'img',684,function(t,B,m)local H,xD=dA(),a.Ties
local D,c,dd,j=ak:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,m,d(-9997),28,true)t:line(10,m+36,470,m+36);t:line(10,m+39,470,m+39);t:line(10,m+65,470,m+65);t:line(10,m+572,470,m+572)
s.mid(0,480,m+43,y.name(c)..' · '..dd..d(-9998),16)local l=G(D[(dd+v.age)%2+1])s.mid(0,480,m+74,l,s.width(l,26)<=440 and 26 or 20,true)local bh=m+114
t:rect(14,bh,152,166);t:rect(17,bh+3,146,160)a.Face.hero(t,20,bh+5,1.38)
s.bold(180,bh,c3(E.name(),22,284),22)s.text(180,bh+30,(dd-v.age)..' — '..dd,19)g_(uw(v.cause,y.pair(c),vl(c),v.age)..'.',180,bh+58,284,18,3)s.text(180,bh+134,d(-9999)..(v.came or 1)..d(-10000),18)
bh=g_(G(D[3]),16,bh+176,448,18,3)+4
local W,i,e=pcall(xD and xD.words)if not(W and type(i)=='table')then
for B,f in ipairs(b.pp)do if not f.kin and not f.mate and f.rel>=60 and(not e or f.rel>e.rel)then e=f end end
i=e and d(-10001).._.name(e)..'.'
e=nil
end
for B,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bh=g_(G(p),16,bh,448,18,3)+4 end
for B,u in ipairs(kt(4))do
if bh<m+500 then s.bold(16,bh,u[1]..'',16);bh=g_(a.zh and u.z or a.L(u[2],u[3]),74,bh,390,16,2)+3 end
end
local ay,i3={},0
for B,f in ipairs(b.pp)do i3=i3+(f.lent or 0)end
if i3>0 then ay[1]=d(-10002)..a.money(i3)end
for B,aZ in ipairs(nu.left)do ay[#ay+1]=aZ()end
if ay[1]and bh<m+520 then g_(d(-10003)..table.concat(ay,', ')..'.',16,bh+2,448,17,2)end
s.bold(16,m+582,c3(sV(j),20,350),20);s.bold(376,m+578,j..'/100',28)for k=0,4 do gp(t,34+k*40,m+636,15,j>=10+k*18)end
if H.dk then s.text(230,m+626,c3(G(ak:get(22)[H.dk][2])..(H.ds==2 and d(-10004)or d(-10005)),17,236),17)end
end}}end
end
do
local G6,a,d,oq,s=Sim.coldEnv[4427]()
zOo[44]=function()local e,q=G6(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-15786),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()
end,a.T(oq[q.detail or 2])})end
return e
end
end
do
local BC,C9,CF,E,M,N,S,Y,a,ag,bv,d,fm,fn,gI,h3,jM,je,js,ll,nC,oI,s,sA,u8,uA,y,yi,yq,zZz=Sim.coldEnv[4390]()
zOo[49]=function()CF('office')local q,b,o=a.st,S(),fm()local Z=o.of
local c=Z and q.towns[Z.c]if not Z or b.town~=Z.c then return{{'h',d(-7267)},{'t',d(-7268)}}end
local e={{'h',d(-7269)..y.name(c)},{'s',a.F(d(-7270),a.money(c.gov),Z.appr)},je({d(-7271),d(-7272),d(-770),d(-963)})}
if zZz.cm1==1 then
local O=0
for B,d4 in ipairs(nC)do
local mS,ap=Z.b[d4[1]]or 100,u8(c,Z,d4)O=O+ap
if uA(c,d4)then
e[#e+1]={'slide',a.T(d4[2])..' · '..a.money(ap),mS//5+1,31,function(w)w=(w-1)*5
if w==mS then return end
Z.b[d4[1]]=w
if w<mS then Z.appr=N(0,Z.appr-((mS-w)*2+24)//25)end
y.touch(c)end,mS..'%','0%','150%'}else e[#e+1]={'r',a.T(d4[2]),d(-7273)}end
end
e[#e+1]={'slide',d(-7274),Z.tax-3,17,function(w)w=w+3
if w==Z.tax then return end
if Z.tday==q.day then a.note(d(-7275));return end
local v=w-Z.tax
Z.tax,Z.tday=w,q.day
Z.appr=Y(Z.appr-(v>0 and v*2 or v),0,100)a.note(a.F(d(-7276),w,Z.appr))end,Z.tax..'%','4%','20%'}if a.Towns and a.Towns.ntax then e[#e+1]={'s',a.F(d(-7277),a.Towns.ntax(c))}end
local Ce=a.Towns and a.Towns.taxes and a.Towns.taxes(c,Z.tax)or ll(c)*Z.tax//10
e[#e+1]={'s',a.F(d(-7278),a.money(Ce),a.money(O),a.money(Ce-O))}
if a.Towns then a.Towns.ledger(e,c)end
local ku=yi(c,Z)e[#e+1]={'s',a.F(d(-7279),ku)}
elseif zZz.cm1==2 then
for Q,g in ipairs(ag.list)do
if g.pub and g.from<=a.year()and g.pop<=y.pop(c)*2 and g.need==nil then
local cM,ap=y.count(c,g.id),y.cost(c,g)e[#e+1]={'b',a.T(g.name),function()s.go('project',{t=c.id,kinds={g.id},who='gov'})end,(cM>0 and d(-7280)..cM..' · 'or'')..a.money(ap),c.gov<ap and d(-7281)or nil}
end
end
local dm,oF=0,{}for k,f in ipairs(c.plots)do
if f&63==0 then dm=dm+1
elseif y.ownerOf(f)==0 and y.stageOf(f)~=1 and(y.condOf(f)==0 or y.stageOf(f)==2)and not(a.Hall and a.Hall.razing(c,k))then oF[#oF+1]=k end
end
e[#e+1]={'h',d(-7282)}
e[#e+1]={'s',a.F(d(-7283),dm)}
for B,k in ipairs(oF)do
local g,f=y.at(c,k)local O=y.price(c,k)e[#e+1]={'b',a.T(g.name)..(y.condOf(f)==0 and d(-7284)or d(-7285)),function()s.ask(d(-7286),a.T(g.name)..' · '..a.money(O)..d(-7287),d(-6033),function()
if c.gov<O then return d(-7288)end
a.pay({c.id,'gov'},{c.id,'folk'},O,'land')c.plots[k]=c.plots[k]&~(3<<16)|1<<16
y.touch(c)return d(-7289)
end)end,a.money(O),c.gov<O and d(-7288)or nil}end
e[#e+1]={'s',d(-7290)}
for B,v in ipairs(C9)do
local ap=bv(c,v[3])local i=Z.acts and Z.acts[v[1]]e[#e+1]={'b',a.T(v[2]),function()Z.acts=Z.acts or{}Z.acts[v[1]]={M(4,(i and i[1]or 0)+2),24}a.pay({c.id,'gov'},{c.id,'folk'},ap,'works')Z.appr=Y(Z.appr+(v[1]=='safe'and-2 or 4),0,100)
y.touch(c)a.note(a.T(v[2])..' '..jM(c)[v[1]]..'/10 · -'..a.money(ap)..d(-7291))end,a.money(ap),c.gov<ap and d(-7281)or i and i[2]>22 and d(-7292)or nil}
end
e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7293),s.link('city')}}elseif zZz.cm1==3 then
e[#e+1]={'bar',d(-7210),Z.appr}e[#e+1]={'s',a.F(d(-7294),Z.left,a.money(sA(c)),Z.terms+1)}
e[#e+1]={'b',d(-7295),function()gI(180);Z.meet=q.day;Z.appr=M(100,Z.appr+4);E.fx({mood=-2})a.note(d(-7296))
end,d(-7297),Z.meet and q.day-Z.meet<7 and d(-7298)or oI(180)}e[#e+1]={'b',d(-7299),function()gI(120);Z.grant=q.day
if a.rnd(100)>45+E.q(5)*6 then a.note(d(-7300));return end
local j=bv(c,120+fn(c)*110)a.pay('world',{c.id,'gov'},j,'grant')a.note(a.F(d(-7301),a.money(j)))
end,d(-7302),Z.grant and q.day-Z.grant<84 and a.F(d(-7303),84-q.day+Z.grant)or oI(120)}e[#e+1]={'b',Z.debt>0 and d(-7304)..a.money(Z.debt)or d(-7305)..a.money(bv(c,600)),function()
Z.debt,Z.dw=bv(c,690),bv(c,24)a.pay('world',{c.id,'gov'},bv(c,600),'loan')a.note(a.F(d(-7306),a.money(Z.dw)))end,nil,Z.debt>0 and a.F(d(-7307),a.money(Z.dw or 0))or nil}
e[#e+1]={'g',{d(-7308),function()zZz.gZ0=0;s.go('cvsum','steal')end},{d(-7309),s.link('flee')},{d(-7249),function()zZz.gZ0=0;s.go('cvsum','gift')end},{d(-7251),s.link('stance')},
{d(-7310),function()h3(d(-7311),d(-7312),d(-7313),function()js({'1oI','1oI'});s.home('hero')end)end},
{d(-7250),s.link('great')}}e[#e+1]={'s',d(-7315)}else
BC(e,c)
local r,u=y.labour(c)e[#e+1]={'r',d(-966),tostring(y.pop(c))}e[#e+1]={'r',d(-7316),tostring(r-u)}e[#e+1]={'r',d(-7317),tostring(y.scan(c).shops)}yq(e,c)e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7318),s.link('city')}}
end
return e
end
end
do
local a,d,s,vs=Sim.coldEnv[4394]()
zOo[50]=function()local e=vs()local Z=a.st.civ and a.st.civ.of
if Z and a.st.hero.town==Z.c then table.insert(e,4,{'b',d(-8660),s.link('rules')})end
return e
end
end
do
local a,vs=Sim.coldEnv[4403]()
zOo[51]=function()local e=vs()local Z=a.st.civ and a.st.civ.of
return e
end
end
do
local G,N,a,a4,aa,ak,cV,d,dA,h2,h3,ye=Sim.coldEnv[4399]()
zOo[52]=function(r)return N(a.Body.craft(r.c[1]),a.Body.craft(r.c[2])*8//10)end
zOo[53]=function(cJ)local D=dA().o
if cJ then local r=ak:get(42+cJ);return h3(G(r.t)..'?',G(r.x),d(-10681),9,cJ)end
local e={{'h',d(-10682)}}if not D.k then
e[2]={'s',d(-10683)}e[3]={'t',d(-10684)}
for k=1,6 do
local r=ak:get(42+k)local j=h2(r)local yx=G(r.cn[1])..d(-10685)..G(r.cn[2])..': '..j..' / 35'e[#e+1]={'b',G(r.t),cV(14,'opus',k),nil,j<35 and yx or nil}e[#e+1]={'s',G(r.x)..(j<35 and''or' ('..yx..')')}end
return e
end
local r=ak:get(42+D.k)
local q,rC,ep=D.st,D.fin,7-aa()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(t,h,m)for k=1,5 do ye(t,h,m+(k-1)*28,rC or k<q,G(r.s[k]),k==q and not rC)end end}if rC then
e[5]={'t',G(r.r[rC])..((D.left or 0)>0 and d(-10686)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-10687),cV(7)}return e
end
e[5]={'bar',d(-5703),N(0,D.pr)}if D.turn then e[6]={'t',d(-10688)}elseif ep>0 then e[6]={'s',d(-10689)..ep}
else
e[6]={'b',d(-10690),cV(11,1)}e[7]={'s',d(-10691)}e[8]={'b',d(-10692),cV(11,2)}e[9]={'s',d(-10693)}
e[10]={'b',d(-10694),cV(11,3),a.money(a4(2,6,400))}e[11]={'s',d(-10695)}end
e[#e+1]={'b',D.auto and d(-10678)or d(-10679),cV(8,D)}
return e
end
end
do
local G,M,T,Y,a,bN,cG,d,fP,s=Sim.coldEnv[4378]()
zOo[54]=function()return{{'img',10,function(t)s.bold(16,12,d(-987),24)if bN.lived()>0 then local l=a.F(d(-1571),bN.lived(),#fP-1);s.text(464-s.width(l,17),18,l,17)end
t:line(0,50,480,50);t:line(0,51,480,51)s.text(16,62,d(-1572),18)local ov=7
local hU=(#fP+ov-1)//ov
T.opage=Y(T.opage or 1,1,hU)local i=(T.opage-1)*ov+1
for g=i,M(#fP,i+ov-1)do
local D=fP[g]local m=92+(g-i)*80
local bn=T.origin==g
s.round(8,m,464,74);s.hit(8,m,464,74,function()T.origin=g end)if bn then t:rect(11,m+3,458,68);t:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(bn and 36 or 20,m+8,s.clip(g>1 and g-1 ..'. '..G(D.t)or G(D.t),21,bn and 396 or 412),21)
if bN.lived(D.story)then for v=0,2 do t:polyline({440,m+20+v,446,m+27+v,458,m+12+v})end end
s.text(20,m+42,s.clip(cG(G(D.d)),17,440),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-785),20)s.hit(8,662,150,48,function()T.opage=(T.opage-2)%hU+1 end)
s.mid(0,480,674,T.opage..' / '..hU,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-786),20)s.hit(322,662,150,48,function()T.opage=T.opage%hU+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1573),function()a.begin(T.year,nil,T.p,T.origin,T.code,T.nations)end,true)end}}end
end
do
local a,aX,d,s=Sim.coldEnv[4428]()
zOo[55]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-13029)}}local function aO(ab,dv,uZ)e[#e+1]={'b',ab,s.link(dv),uZ}end
if b.ill or b.inj or b.health<40 then aO(d(-15829),'clinic')end
if(b.burnout or 0)>=60 then aO(d(-15830),'week_plan')end
if b.stock<3 then e[#e+1]=s.action('buy_food',nil,nil,d(-15831))end
if not b.home then aO(d(-15832),'home')end
if(b.stress or 0)>=60 then aO(d(-15833),'schedule')end
if q.story and q.story.pend and not q.story.off then aO(d(-15834),'story')end
if q.wk and(q.wk.rem or 0)>0 then aO(d(-15835),'week_plan',q.wk.rem..d(-1558))end
local cP,cI=a.Money.service(4)if cI>0 then aO(d(-15836),'bank')end
local cj
for B,D in ipairs(b.prom or{})do cj=math.min(cj or D.due,D.due)end
aO(d(-13518),'duties',cj and math.max(0,cj-q.day)..d(-1558)or nil)
aO(d(-13070),'budget',a.Funds.signed(a.Funds.forecast(4).net-cP))if aX.town().scarcity then e[#e+1]={'s',d(-15837)..aX.town().scarcity..'%'}end
aO(d(-15838),'tree')aO(d(-15839),'stops')aO(d(-15840),'performance')e[#e+1]={'t',d(-15841)}for B,n in ipairs(b.reviews or{})do
e[#e+1]={'r',d(-15842)..' '..(n[1]+1)..'–'..(n[1]+n[2]),a.Funds.signed(n[3])}e[#e+1]={'s',a.F(d(-15843),n[4],n[5],n[6],n[7])}end
return e
end
end
Sim.ov=zOo error('',0)
