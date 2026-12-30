local zOo={}
do
local E,G,I,Jt,Ju,N,a,aM,ah,au,bU,cl,d,ir,jr,kK,s,sV,sc,ta,y,zB=Sim.coldEnv[4387]()
zOo[1]=function(aq)local q,b=a.st,a.st.hero
local T=b.job
local ih=q.towns[aq]local e={{'h',d(-5795)}}local function hS()s.back();sc('trip',aq)end
if not ih then e[2]={'b',d(-772),s.back};return e end
if not T then e[2]={'b',d(-1070),hS};return e end
local iZ=q.towns[T.town]e[2]={'t',I.title(iZ,T.plot,T.tier)..' ('..G(y.at(iZ,T.plot).name)..')'}e[3]={'t',ah(d(-5796),au(kK(b,T)),y.name(ih))}
e[4]={'b',ah(d(-5797),au(a.Funds.net(iZ,T.due))),function()E.lose({'09n','09n'});hS()end}local ax=(T.wks or 0)>=1 or T.tier>=2 or b.hasRec
e[5]={'b',d(-5798),function()T.leave=q.day+7;hS()end,nil,not ax and d(-5799)or nil}e[6]={'b',d(-5800),function()s.back()end}
return e
end
zOo[45]=function()local q,b,r=a.st,a.st.hero,bU()local o=r.trip
local e={{'h',d(-5700)}}if not o then e[2]={'t',d(-5701)};return e end
sV(o)local ih=q.towns[o.c]
e[2]={'s',y.name(ih)..', '..G(aM:get(o.k)[1])..d(-5702)..N(0,o.e-q.day)}e[3]={'img',30,function(t,h,m,iz)s.bold(h,m,d(-5703),19)local br=280//o.n
for g=1,o.n do
local bd=h+104+(g-1)*br
if g<=o.p then s.fill(bd,m+4,br-5,14)else t:rect(bd,m+4,br-5,14)end
end
s.bold(h+iz-50,m,o.p..'/'..o.n,19)end}local ae=function()local W,aP=ir(o.h)if jr()then return end
if W then Ju();s.back()elseif aP then a.note(aP)end
end
if not o.on then
e[4]={'t',ah(d(-5704),y.name(ih))}
e[5]={'b',d(-669),function()local W,aP=ir(o.c);if jr()then return end;sV(o);if not W and aP then a.note(aP)end end}e[6]={'b',d(-2561),function()r.trip=nil;s.back()end}return e
end
if b.town==o.c then
e[4]={'t',G(aM:get(o.k)[2])..d(-5705)}
for k=1,ta.n do
local i=ta:get(k)if not i[10]or i[10]==o.k then
local dh=o.u[k]e[#e+1]={'s',dh and d(-5706)or i[2]..d(-5707)..i[3]..(i[4]~=0 and d(-5708)..(i[4]>0 and'+'or'')..i[4]or'')..(i[5]>0 and d(-5709)or'')}
e[#e+1]={'b',cl(G(i[1]),o),function()Jt(k)end,nil,dh and''or nil}end
end
else e[4]={'t',b.town==o.h and d(-5710)or d(-5711)}end
local t=zB(o)e[#e+1]={'b',d(-5712)..(t==1 and d(-5713)or t==2 and d(-5714)or t==3 and d(-5715)or d(-5716)),ae,nil,nil}if t<3 and q.day<o.e then e[#e+1]={'s',d(-5717)}end
return e
end
end
do
local _,a,b3,d,dL,pj,s,yG=Sim.coldEnv[4406]()
zOo[2]=function()local b=a.st.hero
local e={{'h',d(-12715)},{'s',d(-12716)}}
if not b.keeps then e[#e+1]={'t',d(-12717)}end
for k,aW in ipairs(b3)do
local n=b.keeps and b.keeps[k]if n then
e[#e+1]={'b',a.T(aW),function()s.go('keepsake',k)end,a.T(dL[n.status])}
e[#e+1]={'s',a.st.y0+n.day//336 ..' · '..a.Town.name(a.st.towns[n.town])}end
end
return e
end
zOo[3]=function(k)local b=a.st.hero
local n=b.keeps and b.keeps[k]if not n then return s.screens.keeps()end
local e={{'h',a.T(b3[k])},{'r',a.Town.name(a.st.towns[n.town]),tostring(a.st.y0+n.day//336)},
{'r',a.T(dL[n.status]),a.F(d(-12718),n.gen)}}if n.who then e[#e+1]={'t',_.name(n.who)}end
if pj(b,k)then
e[#e+1]=yG(k)e[#e+1]={'s',d(-12719)}for B,f in ipairs(b.pp)do if f.town==b.town then e[#e+1]=yG(k,f)end end
end
return e
end
end
do
local E,G,M,N,R,S,Z,a,ah,c4,d,dW,eU,gU,hp,iX,kY,pZ,r2,s,sN,wZ,y=Sim.coldEnv[4383]()
zOo[4]=function(k)local q,b,x=a.st,S(),ah()local g=x.kids[k]if not g then return{{'h',d(-986)}}end
c4(g)local i=eU(g)local e={{'h',gU(g)..', '..i},{'s',(g.f and d(-3965)or d(-3966))..a.dmy(g.b)},
{'img',134,function(t,h,m)s.round(h,m,116,128)a.Face.draw(t,h+4,m+6,1.08,pZ(g),i,g.bond>=60 and 1 or g.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3603)..g.bond..'/100',18)kY(t,h+128,m+28,320,g.bond)local l=i<7 and d(-3967)or d(-3968)..r2(g)..'.'
if g.lv then l=l..' '..d(-3969)..g.lv..'/100.'end
local cc=s.wrap(l,17,318)for j=1,M(#cc,4)do s.text(h+128,m+48+(j-1)*21,cc[j],17)end
end},{'s',d(-3970)..G(wZ[g.ch])},{'img',84,function(t,h,m)
for C=1,6 do
local dG,dM=h+(C-1)%2*232,m+(C-1)//2*26
s.text(dG,dM,G(E.STATS[C][1]),16)t:rect(dG+138,dM+5,62,10)s.fill(dG+140,dM+7,58*g.st[C]//7,6)s.bold(dG+206,dM,tostring(g.st[C]),16)end
end}}if not g.away and i<18 then
e[#e+1]={'b',d(-3971),function()s.go('parenting',k)end,a.Household.style(g)}
end
if g.wed then
local b3={}for B,t in ipairs(x.gk or{})do if t.p==k then b3[#b3+1]=gU(t)..', '..eU(t)end end
e[#e+1]={'s',(g.f and d(-3972)or d(-3973))..(b3[1]and d(-3974)..table.concat(b3,'; ')or'')..'.'}
end
if g.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{b.town,'gov'},3,'family')q.min=q.min+30
g.mail,g.bond=q.day,Z(g.bond+4,0,100)a.note(d(-3975))end,a.span(30)..' · '..a.money(3),(g.mail or-9)>q.day-7 and d(-3976)
or not y.has(E.town(),'mail')and d(-461)or sN(30)or dW(3)or nil}if i>=18 then
local O=Z(b.cash//10,10*R,50000*R)e[#e+1]={'b',d(-3977),function()
a.pay('hero','world',O,'family')g.cash,g.sent,g.bond=(g.cash or 0)+O,q.day,M(100,g.bond+7)a.note(gU(g)..': '..d(-3978)..a.money(O)..d(-3979))
end,a.money(O),(g.sent or-99)>q.day-60 and gU(g)..': '..d(-3980)or dW(O)or nil}e[#e+1]={'r',d(-3981),a.money(g.cash or 0)}end
elseif g.sch~=3 then
local function C3(aG,gQ,aZ)return function()q.min=q.min+aG;g.day=q.day;E.fx({energy=-gQ});aZ()end,not(iX()or not b.home)and d(-3982)or g.day==q.day and d(-3983)
or b.energy<gQ+5 and d(-1703)or sN(aG)or nil
end
local aZ,am=C3(60,4,function()g.bond=Z(g.bond+4,0,100)E.fx({mood=10})local C=a.rnd(6)local cK=a.rnd(14)==1 and hp(g,C)a.note(d(-3975)..(cK and' '..G(E.STATS[C][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3984)or d(-3985),aZ,a.span(60),am}if i>=8 then
aZ,am=C3(120,10,function()g.lv=M(N(5,b.skill*7//10),(g.lv or 0)+1)g.bond=Z(g.bond+2,0,100)a.note(d(-989)..': '..g.lv..'/100')
end)e[#e+1]={'b',d(-3986),aZ,a.span(120),am}end
end
if not g.away then e[#e+1]={'b',d(-3987),function()s.go('upbring',k)end}end
e[#e+1]={'s',d(-3988)}
return e
end
end
do
local E,G,K,M,N,S,Z,a,at,d,dL,eJ,ek,fp,gk,p,rE,s,s2,sa,wj,y=Sim.coldEnv[4391]()
zOo[5]=function()local q=a.st
if not q.law then q.law={cs={},terms=0,lore=0}end
return q.law
end
zOo[6]=function(z)local x=S().fame;return x and x[z]or 0 end
zOo[7]=function(bq)local q=a.st
local function n(g,j)return a.hash(q.seed,bq*131+17,870+g)%j+1 end
local l,u,m,h=n(1,10),n(2,10),a.year(),a.hash(q.seed,bq,97)
local kk=l<=3 and 1 or l<=7 and 2 or 3
local gc=(u<=2 and 1868+n(3,50)or u<=8 and 1920+n(3,75)or 9999)+(kk==3 and 25 or kk==1 and-15 or 0)return{harsh=kk,death=m<gc,life=not(kk==1 and m>=1975),top=(kk==1 and 21 or kk==2 and 25 or 30)*ek,k=kk==1 and 7 or kk==2 and 10 or 14,
board=(kk==1 and 12 or kk==2 and 18 or 25)*ek,bet=h%3,debt=h%4==0,indep=Z(4+h//8%6+(m>=1970 and 1 or 0),2,10)}end
zOo[8]=function(c)local x=rE(c.id)return Z(18+M(y.count(c,'police'),3)*14+(c.cap and 10 or 0)+(x<0 and 10 or-M(10,x//5))-p(4)*5-p(6)*4-p(3)*4,5,95)
end
zOo[9]=function(c)local j=s2(c or E.town())return j<25 and d(-7899)or j<45 and d(-7900)or j<65 and d(-7901)or d(-7902)
end
zOo[10]=function()local q,b,cn=a.st,S(),dL()
local bq=sa()local cB=fp.code(bq)local e={{'h',d(-7990)},{'s',K.natName(bq)..' · '..fp.risk()},{'t',(cB.bet==0 and d(-7991)or cB.bet==1 and d(-7992)or d(-7993))
..(cB.debt and d(-7994)or d(-7995))..(cB.indep>=7 and d(-7996)or d(-7997))},
{'b',d(-7998),s.link('lawcode')}}if b.jail then e[#e+1]={'b',d(-7856),function()s.home('prison')end}end
if(cn.prob or 0)>q.day then e[#e+1]={'s',d(-7999)..cn.prob-q.day}end
for B,aE in ipairs(cn.cs)do gk(e,aE,aE.nat==bq)end
if at.street and not b.jail then e[#e+1]={'gap',8};e[#e+1]={'b',d(-8000),s.link('street')}end
return e
end
zOo[11]=function(v)if v>=90000 then return d(-7891)end
if v<60 then return v..d(-7892)end
local m,l=v//ek,''local A,i,e=(v-m*ek)//28,m%10,m%100
if m>0 and a.lang=='vi'then l=a.F(d(-6105),m)elseif m>0 then
l=m..(m==1 and d(-7893)or i==1 and e~=11 and d(-7894)or i>=2 and i<=4 and(e<12 or e>14)and d(-7895)or d(-7896))end
if A>0 and m<10 then l=l..(l~=''and' 'or'')..A..(A==1 and d(-7897)or d(-7898))end
return l
end
zOo[12]=function(c,j)local h=M(j,20000000)*100//N(20000,y.wage(c,420)*48)local n=M(h,40000)while n*n>h do n=(n+h//n)//2 end
return Z(403*n//10,45,30*ek)end
zOo[13]=function()local bq,c=sa(),E.town()local cB,bU=fp.code(bq),y.wage(c,420)*48
local bR={{{'1z1','1z1'},12},{{'1qU','1qU'},270},{{'1qQ','1qQ'},500},{{'1qN','1qN'},6*ek},{{'1qL','1qL'},15*ek},{{'1z2','1z2'},2*ek},{{'1z3','1z3'},300},{{'1qX','1qX'},2*ek},
{d(-8004)..a.money(bU),wj(c,bU)},{d(-8004)..a.money(bU*100),wj(c,bU*100)}}return{{'h',d(-8005)},{'s',K.natName(bq)},{'t',(cB.harsh==1 and d(-8006)or cB.harsh==2 and d(-8007)or d(-8008))
..(cB.death and d(-8009)..(cB.harsh==1 and d(-8010)or'')..d(-8011)..(cB.harsh==3 and d(-8012)or'. ')or d(-8013))
..(cB.life and d(-8014)or d(-8015))..d(-8016)..eJ(cB.top)..'.'},{'img',#bR*30+4,function(t,h,m,r)for k,n in ipairs(bR)do
local bu=m+k*30-26
s.text(h,bu,G(n[1]),18)s.bold(h+280,bu,'~ '..eJ(M(cB.top,N(1,n[2]*cB.k//10))),18)t:line(h,bu+25,h+r,bu+25)end
end},{'s',d(-8017)}}
end
end
do
local E,I,a,d,s,wY,y,yu=Sim.coldEnv[4374]()
zOo[14]=function()local b3={d(-847),d(-848),d(-849),d(-850)}local e={{'h',d(-851)}}
e[#e+1]={'b',d(-852),s.link('compare')}for g=1,4 do e[#e+1]={'b',(I.on[g]and'[x]  'or'[  ]  ')..b3[g],function()I.toggle(g)end}end
if ctx and ctx.layers then
e[#e+1]={'b',(I.plain and'[x]  'or'[  ]  ')..d(-853),function()I.toggle(5)end}
e[#e+1]={'s',d(-854)}end
return e
end
zOo[37]=function(eO)local c=E.town()local b4
for B,o in ipairs(wY)do if o[1]==eO then b4=a.T(o[2])end end
local e={{'h',b4}}
local dc
for k=1,#c.plots do
if yu(c,k)==eO then
local g,f=y.at(c,k)local v=y.wardOf(k)if v~=dc then dc=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(c,v)}end
local ev
if not g then ev=a.money(y.land(c))else
ev=y.condOf(f)..'/10'if y.stageOf(f)==0 then ev=ev..' · '..(g.cap>0 and y.numOf(f)..'/'..g.cap or y.staff(c,k)..'/'..g.jobs)end
local aD=y.ownerOf(f)ev=ev..' · '..(aD==2 and d(-975)or aD==1 and d(-976)or a.money(y.price(c,k)))end
e[#e+1]={'b',g and(y.condOf(f)==0 and d(-919)..a.lower(a.T(g.name))or a.T(g.name))or d(-917),function()s.go('spot',k)end,ev}
end
end
return e
end
end
do
zOo[15]=function(g)return 6+(g.jobs+g.cap)//8 end
end
do
local BK,FI,I,Z,a,eM,fC,gO,iA,id,jV,ku,lD,lN,mI,qD,us,v0,w4,wq,xG,yY,yZ,ye,zZz=Sim.coldEnv[4372]()
zOo[16]=function()local d1=jV()a.st.mapView=d1~=0 and d1 or nil
end
zOo[17]=function(g)if g==5 then I.plain=not I.plain;I.drop()else I.on[g]=not I.on[g]end
BK()end
zOo[21]=function(h,m,l,d8)zZz.ac2[#zZz.ac2+1]={h,m,l,d8,2}end
zOo[22]=function(t,jI)qD(t,ye(jI//1024,jI%1024))end
zOo[23]=function(h,m)zZz.ac2[#zZz.ac2+1]={h-14,Z(m-27,eM,gO-29),29,30,4}zZz.gi0=zZz.gi0+5
end
zOo[24]=function(hK,ab)local v=hK[ab]if not v then
v=xG:get(ab,true)local j=#v[4]//4+1
for B in v[3]:gmatch(' ')do j=j+1 end
v={v,j}hK[ab]=v
end
return v
end
zOo[25]=function(t,P,ow,aR,nn)local x=a.U.font
for g=aR or 1,nn or#P do
local f=P[g]if type(f)=='number'then FI(t,f);goto next end
if type(f)=='string'then
qD(t,(a.Iso.unpack(f)))goto next
end
do
local n=f[5]if ow and(n==4 or n==2)then ow[#ow+1]=f
elseif n==5 then wq(t,f[3],f[1],f[2])elseif n==4 then us(t,f)elseif not n then qD(t,f)elseif n==0 then t:rect(f[1],f[2],f[3],f[4],id)
elseif n==1 then t:rect(f[1],f[2],f[3],f[4],lD)elseif n==3 then t:rect(f[1],f[2],f[3],f[4])else t:text(f[1],f[2],f[3],{font=x(f[4])})end
end::next::end
end
zOo[26]=function(L,jJ)if I.rec and not(jJ and I.img)then I.forget();a.collect()end
zZz.ac2,zZz.gi0,zZz.co1={},0,a.st.seed
fC()local cc=zZz.ff9
if jJ then zZz.ff9=w4 end
local bv,cX,B,fx,f7=ku()local W,a3=pcall(function()if bv then iA();yZ(fx,f7)else
local dd,dz=mI(cX)iA(dd,dz,dd+479,dz+gO-eM,{-dd,eM-dz})yY(cX,fx,f7)end
end)iA()
zZz.ff9=cc
if not W then zZz.ac2,zZz.ds14={},nil;error(a3,0)end
if jJ then zZz.cp18={L,{bv,cX},zZz.ac2,zZz.ds14 or false}else I.rec,I.cells,zZz.mU17=zZz.ac2,zZz.ds14,L end
zZz.ac2,zZz.ds14={},nil
a.collect()end
zOo[27]=function()fC()local P=zZz.cp18[3]local j=#P
if not zZz.cp18[5]then
zZz.cp18[5],zZz.cp18[6]=a.Raster.new(gO-eM+1,eM),{}v0(zZz.cp18[5],P,zZz.cp18[6],1,j//2)else
v0(zZz.cp18[5],P,zZz.cp18[6],j//2+1,j)zZz.cp18[3],zZz.cp18[7]=nil,true
end
a.collect()end
zOo[28]=function()fC()local p=zZz.cp18
zZz.cp18=nil
a.collect()local eg=a.Raster.show(p[5])
p[5]=nil
if not eg then I.forget();return end
if I.img and I.img~=eg then a.Raster.drop(I.img)end
I.img,I.view,I.rec,I.cells,zZz.mU17=eg,p[2],p[6],p[4]or nil,p[1]end
zOo[29]=function()local w=I.img and I.view
if not w then return end
local bv,cX=ku()if(bv or false)~=(w[1]or false)then return end
if bv or cX==w[2]then return 0,0 end
local a2,a9=I.spot(cX,false,w[2])local a0,aA=I.spot(cX,false,cX)local b_,b5=a0-a2,aA-a9
if lN(b_)>400 or lN(b5)>420 then return end
if not(ctx.api and(ctx.api.minor or 0)>=13)then return 0,0 end
return b_,b5
end
end
do
local Br,G,a,aY,d,de,gl,s,sL,vb=Sim.coldEnv[4415]()
zOo[18]=function()local q,b,c=a.st,a.st.hero,aY.town()local e={{'h',d(-10033)},{'r',aY.name(),a.T(Br[a.Self.class(b)])},
{'g',{d(-13141),s.link('clan')},{d(-13077),s.link('estates')}},{'g',{d(-836),function()s.go('project',{t=c.id,home=true,who='hero'})end},{d(-13142),a.Plan.target}}}e[#e+1]={'b',d(-992),s.link('deeds')}
if(b.debt or 0)>0 then e[#e+1]={'b',d(-13143),s.link('fate'),a.money(b.debt)}end
local zP=q.heritage or{}for k=#zP,1,-1 do
local n=zP[k]e[#e+1]={'t',(n.person and a.People.name(n.person)or n.who)..' · '..de(n)..' · '..a.years(n.age)..' · '..gl(n.cause)}
e[#e+1]={'r',a.T(Br[n.rank]),a.money(n.cash)..' · '..n.shifts..d(-1557)}end
e[#e+1]={'b',d(-973),function()s.go('local_history',c.id)end,G.name(c)}local sI=q.sites or{}for k=#sI,1,-1 do
local n=sI[k]
local u2=n.id and a.Civic.projectName(n.id)or a.T(a.K.list[a.K.by[n.kind]].name)..' №'..n.plot
e[#e+1]={'b',de(n)..' · '..u2,function()s.go('local_history',n.town)end,G.name(q.towns[n.town])}end
return e
end
zOo[40]=function(v)return{v.clean,v.care,v.safe}end
zOo[41]=function(z)local c=a.st.towns[z]or aY.town()
local e={{'h',G.name(c)},{'s',d(-13128)},{'r',d(-13129),table.concat(sL(a.Civic.scales(c)),' / ')},{'r',d(-13130),tostring(G.pop(c))}}
local P=c.chron or{}for k=#P,1,-1 do
local n=P[k]e[#e+1]={'t',de(n)..' · '..a.Civic.projectName(n.id)..' · '..n.who}if n.cost then e[#e+1]={'r',d(-13131),a.money(n.cost)}end
e[#e+1]={'r',d(-13132),table.concat(n.base,' / ')}
e[#e+1]={'r',d(-13133),table.concat(n.after,' / ')}if n.follow then
e[#e+1]={'r',n.elapsed..d(-13134),table.concat(n.follow,' / ')}e[#e+1]={'r',d(-13130),n.pop..' → '..n.people}end
end
for B,n in ipairs(a.st.sites or{})do
if n.town==c.id and n.kind then e[#e+1]={'t',de(n)..' · '..n.who..' · '..a.T(a.K.list[a.K.by[n.kind]].name)..' №'..n.plot}end
end
if#e==4 then e[#e+1]={'s',d(-13135)}end
e[#e+1]={'b',d(-852),s.link('compare')}
return e
end
zOo[46]=function(g)return a.T(aY.CAUSE[g]or aY.CAUSE.ill)end
zOo[47]=function()local b=a.st.hero
local v,u=b.dead,b.exposure or{}local e={{'h',aY.name(b)},{'r',d(-1062),a.T(vb[a.st.level or 2])},{'r',d(-13115),tostring(v and v.age or aY.age())},{'r',d(-13116),tostring(b.shifts)}}
if v then
e[#e+1]={'t',d(-13117)..' '..gl(v.cause)}if v.note then e[#e+1]={'s',a.T(v.note)}end
for g,i in pairs(b.ail or{})do
e[#e+1]={'r',a.cap(gl(g)),d(-13118)..' '..i.s}end
end
e[#e+1]={'s',d(-13119)}for k,g in ipairs({'ill','street','hungry','low'})do
e[#e+1]={'r',a.T(({{'3D0','3D0'},{'3D1','3D1'},{'3D2','3D2'},{'3D3','3D3'}})[k]),tostring(u[g]or 0)}
end
local P={}for g,j in pairs(b.damage or{})do P[#P+1]={g,j}end
table.sort(P,function(i,e)return i[2]>e[2]end)for B,n in ipairs(P)do e[#e+1]={'r',a.cap(gl(n[1])),'-'..n[2]}end
e[#e+1]={'b',d(-772),s.back}return e
end
end
do
local I,P,U,a,d,s=Sim.coldEnv[4418]()
zOo[19]=function()local b=a.st.hero
local e={{'h',d(-13237)}}I.rows(e,b)e[#e+1]={'s',d(-13238)}
e[#e+1]=s.action('quiet')for k,u in ipairs(P)do
e[#e+1]={'b',a.T(u[1])..(b.favorite==k and' *'or''),function()s.go('pastime',k)end,a.T(U.SK[U.SKBY[u[2]]][2])..' · '..(b.hobbies and b.hobbies[k]or 0)}end
return e
end
end
do
local U,a,a8,cq,d,dv,gk,s=Sim.coldEnv[4375]()
zOo[20]=function()return a8(function()dv(d(-1030))gk(10,74,460,66)s.mid(10,460,94,U.edit..'_',24,true)local EM=U.lat and'abcdefghijklmnopqrstuvwxyz'..(a.how[6]or'')or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local function ad(eP)local B,dp=U.edit:gsub('[^\128-\191]','')if dp<24 then U.edit=U.edit..eP;U.cap=(eP==' 'or eP=='-')end
end
local C=0
for cJ in EM:gmatch('[%z\1-\127\194-\244][\128-\191]*')do
C=C+1
local eP=U.cap and a.cap(cJ)or cJ
cq(6+((C-1)%7)*67,156+(C-1)//7*68,66,66,eP,function()ad(eP)end)
end
if a.zh or a.lang=='vi'then
cq(8,510,102,60,d(-16556),function()local W,n=pcall(function()return ctx.input:text({title=d(-1030),text=#U.edit<=36 and U.edit or'',max_bytes=36},function(B,l)if type(l)=='string'then U.edit=l:gsub('[%c]','')end
s.redraw()end)end)if not W or n==false then a.note(d(-16557))end
end)else cq(8,510,102,60,U.lat and'АБВ'or'ABC',function()U.lat=not U.lat end)end
cq(114,510,96,60,U.cap and'abc'or'ABC',function()U.cap=not U.cap end)
cq(214,510,168,60,d(-1031),function()ad(' ')end)cq(386,510,86,60,'-',function()ad('-')end)cq(8,576,224,60,d(-1032),function()U.edit='';U.cap=true end)cq(238,576,234,60,d(-1033),function()U.edit=U.edit:gsub('[^\128-\191][\128-\191]*$','');if U.edit==''then U.cap=true end end)
cq(8,646,168,68,d(-1034),function()s.back()end)cq(182,646,290,68,d(-1035),function()local l=U.edit:match('^%s*(.-)%s*$')local f=U.who or U.p
if l~=''and f then f.name=l end
U.who=nil
s.back()end,true)end)end
end
do
local K,a,aO,hG,i0,mw,nC,tq,z8=Sim.coldEnv[4373]()
zOo[30]=function(b,a9)local d1={}for k=1,hG*b do d1[k]=0 end
local o={bits=d1,h=b,y0=a9}local function hM(h,m)if h<0 or h>=K or m<0 or m>=b then return end
local k=m*hG+(h>>5)+1
d1[k]=d1[k]|(mw>>(h&31))end
local function eJ(m,i,e,fJ)if m<0 or m>=b then return end
if i<0 then i=0 end
if e>K-1 then e=K-1 end
local aN=m*hG+1
while i<=e do
local qJ=i>>5
local nn=(qJ<<5)+31
if nn>e then nn=e end
local A=(1<<(32-(i&31)))-1
if(nn&31)<31 then A=A&~((1<<(31-(nn&31)))-1)end
A=A&tq
local k=aN+qJ
if fJ then d1[k]=d1[k]&~A else d1[k]=d1[k]|A end
i=nn+1
end
end
local function aF(a2,dj,a0,aA)
if dj==aA then
if a2>a0 then a2,a0=a0,a2 end
return eJ(dj,a2,a0)end
if a2==a0 then
if a2<0 or a2>=K then return end
if dj>aA then dj,aA=aA,dj end
if dj<0 then dj=0 end
if aA>b-1 then aA=b-1 end
local ez,k=mw>>(a2&31),dj*hG+(a2>>5)+1
for B=dj,aA do d1[k]=d1[k]|ez;k=k+hG end
return
end
if a2<0 or a0<0 or a2>=K or a0>=K or dj<0 or aA<0 or dj>=b or aA>=b then
local b_,b5,ew,jR=a0-a2,aA-dj,0,1
for dX=1,4 do
local f,p
if dX==1 then f,p=-b_,a2 elseif dX==2 then f,p=b_,K-1-a2
elseif dX==3 then f,p=-b5,dj else f,p=b5,b-1-dj end
if f==0 then
if p<0 then return end
else
local n=p/f
if f<0 then if n>jR then return elseif n>ew then ew=n end
else if n<ew then return elseif n<jR then jR=n end end
end
end
a2,dj,a0,aA=a2+b_*ew+0.5,dj+b5*ew+0.5,a2+b_*jR+0.5,dj+b5*jR+0.5
a2,dj,a0,aA=a2//1,dj//1,a0//1,aA//1
a2,dj,a0,aA=math.tointeger(a2)or 0,math.tointeger(dj)or 0,math.tointeger(a0)or 0,math.tointeger(aA)or 0
end
local iJ,iK=a0-a2,aA-dj
if iJ<0 then iJ=-iJ end
if iK<0 then iK=-iK end
if iJ>=iK then
if a2>a0 then a2,dj,a0,aA=a0,aA,a2,dj end
local bN=aA>dj and hG or-hG
local k,ez=dj*hG+(a2>>5)+1,mw>>(a2&31)local a3,cK,k9=iK+iK-iJ,iK+iK,iJ+iJ
for B=0,iJ do
d1[k]=d1[k]|ez
if a3>0 then k=k+bN;a3=a3-k9 end
a3=a3+cK
ez=ez>>1
if ez==0 then ez=mw;k=k+1 end
end
else
if dj>aA then a2,dj,a0,aA=a0,aA,a2,dj end
local qn=a0>a2
local k,ez=dj*hG+(a2>>5)+1,mw>>(a2&31)local a3,cK,k9=iJ+iJ-iK,iJ+iJ,iK+iK
for B=0,iK do
d1[k]=d1[k]|ez
if a3>0 then
if qn then
ez=ez>>1
if ez==0 then ez=mw;k=k+1 end
elseif ez==mw then ez=1;k=k-1
else ez=ez<<1 end
a3=a3-k9
end
a3=a3+cK
k=k+hG
end
end
end
local a7=math.floor
function o.rect(B,h,m,r,fv,q)h,m,r,fv=a7(h),a7(m)-o.y0,a7(r),a7(fv)
if r<=0 or fv<=0 then return end
if q and q.fill then
local fJ=q.color==0
for bu=m,m+fv-1 do eJ(bu,h,h+r-1,fJ)end
else
eJ(m,h,h+r-1);eJ(m+fv-1,h,h+r-1)for bu=m+1,m+fv-2 do hM(h,bu);hM(h+r-1,bu)end
end
end
function o.polyline(B,f)local dF=o.y0
local a2,dj=f[1],f[2]
if math.type(a2)~='integer'then a2=a7(a2)end
if math.type(dj)~='integer'then dj=a7(dj)end
dj=dj-dF
for g=3,#f-1,2 do
local a0,aA=f[g],f[g+1]if math.type(a0)~='integer'then a0=a7(a0)end
if math.type(aA)~='integer'then aA=a7(aA)end
aA=aA-dF
aF(a2,dj,a0,aA)
a2,dj=a0,aA
end
end
function o.line(B,i,e,Fd,v)aF(a7(i),a7(e)-o.y0,a7(Fd),a7(v)-o.y0)end
return o
end
zOo[31]=function(w)return string.char(w&255,(w>>8)&255,(w>>16)&255,(w>>24)&255)end
zOo[32]=function(w)return string.char(w&255,(w>>8)&255)end
zOo[33]=function(o)
local d1,b=o.bits,o.h
local bR,wx,vE={},table.unpack,string.pack
for m=b-1,0,-1 do
local i=m*hG+1
if tq~=-1 then for k=i,i+hG-1 do d1[k]=d1[k]&tq end end
bR[#bR+1]=vE(nC,wx(d1,i,i+hG-1))end
a.room()local jq=table.concat(bR)
bR=nil
local dv=14+40+8
return'BM'..i0(dv+#jq)..i0(0)..i0(dv)..i0(40)..i0(K)..i0(b)..z8(1)..z8(1)..i0(0)..i0(#jq)..i0(2835)..i0(2835)..i0(2)..i0(2)..'\255\255\255\0'..'\0\0\0\0'..jq
end
zOo[34]=function(o)return aO.decode(aO.bmp(o))end
zOo[35]=function(eg)if type(eg)~='string'then pcall(function()if eg.release then eg:release()end end)end
end
zOo[36]=function(l)local W,eg=pcall(function()return ctx.image:decode(l)end)if W and eg then return eg end
aO.broken=true
if a.Log and a.Log.note then a.Log.note('map: no picture from ctx.image:decode: '..tostring(eg))end
end
end
do
local a,aU,c5,d,rY,s,uw=Sim.coldEnv[4416]()
zOo[38]=function()local b=a.st.hero
local e={{'h',d(-5822)},{'r',d(-13160),a.money(aU.quote())},{'s',d(-13161)}}
if b.billed then e[#e+1]={'s',a.F(d(-13162),a.money(b.spent),b.skipped)}end
for k,u in ipairs(rY)do
local j=b.living and b.living[k]or 0
local aW=j==0 and d(-13163)or(j==1 and'+'or'++')..' '..a.money(c5(k,j))
e[#e+1]={'b',a.T(u[1])..' · '..aW,function()b.living=b.living or{};b.living[k]=(j+1)%3
end,a.T(u[3]),j==0 and not uw(b,k)and(k==6 and d(-13164)or d(-13165))or nil}
end
e[#e+1]={'b',d(-13166),function()b.living=nil;b.unpaidLiving=nil;a.save()end}e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
end
do
local Bf,Bz,C0,E,EB,Fn,G,I,M,S,X,_,a,aM,ah,au,bc,cF,d,d5,gJ,i6,j7,lc,m9,nQ,ny,oF,pX,s,y,y7,yD,zb,zZz=Sim.coldEnv[4388]()
zOo[39]=function(i)local b,c=S(),E.town()local Q,ap=i.k,i.c
local aD=ap*ny[Q][i.d]//100
local j,n,dB=ap-aD,oF(Q,i.d,i.y),nQ[Q][i.y]local r=C0(j,n,dB)
local gq=#ny[Q]==1
local e={{'h',G(aM[Q])},{'r',gq and d(-6102)or d(-953),au(ap)}}if not gq then
e[#e+1]={'t',d(-6103)}local t={'g'}for v,w in ipairs(ny[Q])do t[#t+1]={w..'%',function()i.d=v end,i.d==v}end
e[#e+1]=t
end
e[#e+1]={'t',d(-6104)}local t={'g'}for m,w in ipairs(nQ[Q])do t[#t+1]={(a.ru or a.lang=='pl')and a.years(w)or ah(d(-6105),w),function()i.y=m end,i.y==m}end
e[#e+1]=t
if not gq then e[#e+1]={'r',d(-6106),au(aD)}end
e[#e+1]={'r',d(-6107),au(j)}e[#e+1]={'r',d(-6108),d5(n)..d(-6109)}e[#e+1]={'r',d(-6110),au(r)..d(-825)}e[#e+1]={'r',d(-6111),au(aD+r*dB*48)}
local am=Bz(Q,b,c,r,ap)e[#e+1]={'t',am and d(-6112)..am or d(-6113)}e[#e+1]={'s',d(-6114)}
e[#e+1]={'b',d(-6115),function()if I.credit(Q,ap,i.fn,i.key,i.d,i.y)then s.back();if i.after then i.after()end;a.note(ah(d(-6116),au(r)))end
end,nil,am or b.cash<aD and ah(d(-6117),au(aD))or nil}return e
end
zOo[56]=function(k)local c,b=E.town(),S()local p=k and i6(c,k)if not p then return{{'h',d(-6120)},{'t',d(-6121)}}end
local v,z=p.d,c.id
local e={{'h',_.name(p)}}
y7(e,p,d(-6122)..a.lower(G(p.k.name)),G(j7:get('temper')[p.tm]),zb(z))e[#e+1]={'t',G(j7:get('hi')[p.tm])}e[#e+1]={'t',v.a and d(-6123)..au(v.a)or p.ad and d(-6124)..au(y.price(c,k))
or v.f and d(-6125)or(v.m or 0)>0 and d(-6126)or d(-6127)}if not v.a then
e[#e+1]={'s',d(-6128)..bc(yD(p))..d(-6129)..bc(Bf(p))..'.'}
e[#e+1]={'s',lc(p)}end
if v.a or p.ad then
local aJ=p.k.cap>0 and p.k.cap<=8 and y.numOf(c.plots[k])==0 and y.isOpen(c,k)and'buy_home'or'buy'local ap=y.price(c,k)e[#e+1]=EB(aJ,k,d(-6130),au(ap),s.back)
local aL=I.creditRow(aJ=='buy_home'and'h'or'b',ap,function()return X.run(X.by[aJ],nil,k)and true or false end,p.key,s.back)aL[5]=aL[5]or X.can(X.by[aJ],nil,k)and d(-6131)or nil
e[#e+1]=aL
end
if not v.a then
e[#e+1]={'b',d(-6132),function()zZz.O2=M(b.cash,pX(p)*4//5)//100;s.go('bid',k)end}e[#e+1]={'b',d(-6133),function()Fn(p)end}end
e[#e+1]={'b',d(-6134),function()
if cF(p)or not gJ(30)then return end
E.fx({mood=2})local az=_.chance(c,k,30)a.note(d(-6135)..(az and' '..ah(d(-469),_.name(az))or''))
end}if not v.a then e[#e+1]={'b',d(-6136),function()m9(p)end}end
return e
end
end
do
local d,dH=Sim.coldEnv[4369]()
zOo[42]=function()local e={{'h',d(-789)},{'t',d(-790)}}
for J in dH.text():gmatch('[^\n]+')do e[#e+1]={'s',J}end
return e
end
end
do
local E,G,_,a,al,c4,cN,d,dC,g0,gu,kv,nA,r3,s,sX,uz,vs,y=Sim.coldEnv[4398]()
zOo[43]=function()local q=a.st
local cS=q and q.hero and not q.hero.dead
return{{'h',d(-10064)},{'b',d(-10038),cN('slots')},
{'b',d(-10065),r3(1)},{'b',d(-10061),cN('help')},{'b',d(-10066),cN('lang')},{'b',d(-789),cN('log')},{'b',d(-10067),cN('creator')},
{'b',d(-10068),function()if not cS or a.save()then s.home('start')end end},{'b',d(-10069),function()if cS and not a.save()then return end
a.note(d(-10070))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-10071)..q.seed or'')..' · '..a.memKB()..' KB'}}end
zOo[48]=function()local q=a.st
local b=q and q.hero
local v=b and b.dead
if not v then return{}end
return{{'img',684,function(t,B,m)local H,xJ=dC(),a.Ties
local D,c,de,j=al:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,m,d(-9997),28,true)t:line(10,m+36,470,m+36);t:line(10,m+39,470,m+39);t:line(10,m+65,470,m+65);t:line(10,m+572,470,m+572)
s.mid(0,480,m+43,y.name(c)..' · '..de..d(-9998),16)local l=G(D[(de+v.age)%2+1])s.mid(0,480,m+74,l,s.width(l,26)<=440 and 26 or 20,true)local bh=m+114
t:rect(14,bh,152,166);t:rect(17,bh+3,146,160)a.Face.hero(t,20,bh+5,1.38)
s.bold(180,bh,c4(E.name(),22,284),22)s.text(180,bh+30,(de-v.age)..' — '..de,19)g0(uz(v.cause,y.pair(c),vs(c),v.age)..'.',180,bh+58,284,18,3)s.text(180,bh+134,d(-9999)..(v.came or 1)..d(-10000),18)
bh=g0(G(D[3]),16,bh+176,448,18,3)+4
local W,i,e=pcall(xJ and xJ.words)if not(W and type(i)=='table')then
for B,f in ipairs(b.pp)do if not f.kin and not f.mate and f.rel>=60 and(not e or f.rel>e.rel)then e=f end end
i=e and d(-10001).._.name(e)..'.'
e=nil
end
for B,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bh=g0(G(p),16,bh,448,18,3)+4 end
for B,u in ipairs(kv(4))do
if bh<m+500 then s.bold(16,bh,u[1]..'',16);bh=g0(a.how[4]and u[a.how[4]]or a.L(u[2],u[3]),74,bh,390,16,2)+3 end
end
local ay,i5={},0
for B,f in ipairs(b.pp)do i5=i5+(f.lent or 0)end
if i5>0 then ay[1]=d(-10002)..a.money(i5)end
for B,aZ in ipairs(nA.left)do ay[#ay+1]=aZ()end
if ay[1]and bh<m+520 then g0(d(-10003)..table.concat(ay,', ')..'.',16,bh+2,448,17,2)end
s.bold(16,m+582,c4(sX(j),20,350),20);s.bold(376,m+578,j..'/100',28)for k=0,4 do gu(t,34+k*40,m+636,15,j>=10+k*18)end
if H.dk then s.text(230,m+626,c4(G(al:get(22)[H.dk][2])..(H.ds==2 and d(-10004)or d(-10005)),17,236),17)end
end}}end
end
do
local Hc,a,d,ox,s=Sim.coldEnv[4427]()
zOo[44]=function()local e,q=Hc(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-15786),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()
end,a.T(ox[q.detail or 2])})end
return e
end
end
do
local BL,CO,Di,E,M,N,S,Z,a,ag,bv,d,fq,fr,gJ,h5,jN,jf,jt,lo,nI,oO,s,sD,uD,vc,y,yn,yv,zZz=Sim.coldEnv[4390]()
zOo[49]=function()CO('office')local q,b,o=a.st,S(),fq()local Y=o.of
local c=Y and q.towns[Y.c]if not Y or b.town~=Y.c then return{{'h',d(-7267)},{'t',d(-7268)}}end
local e={{'h',d(-7269)..y.name(c)},{'s',a.F(d(-7270),a.money(c.gov),Y.appr)},jf({d(-7271),d(-7272),d(-770),d(-963)})}
if zZz.cm2==1 then
local O=0
for B,d4 in ipairs(nI)do
local mY,ap=Y.b[d4[1]]or 100,vc(c,Y,d4)O=O+ap
if uD(c,d4)then
e[#e+1]={'slide',a.T(d4[2])..' · '..a.money(ap),mY//5+1,31,function(w)w=(w-1)*5
if w==mY then return end
Y.b[d4[1]]=w
if w<mY then Y.appr=N(0,Y.appr-((mY-w)*2+24)//25)end
y.touch(c)end,mY..'%','0%','150%'}else e[#e+1]={'r',a.T(d4[2]),d(-7273)}end
end
e[#e+1]={'slide',d(-7274),Y.tax-3,17,function(w)w=w+3
if w==Y.tax then return end
if Y.tday==q.day then a.note(d(-7275));return end
local v=w-Y.tax
Y.tax,Y.tday=w,q.day
Y.appr=Z(Y.appr-(v>0 and v*2 or v),0,100)a.note(a.F(d(-7276),w,Y.appr))end,Y.tax..'%','4%','20%'}if a.Towns and a.Towns.ntax then e[#e+1]={'s',a.F(d(-7277),a.Towns.ntax(c))}end
local Cn=a.Towns and a.Towns.taxes and a.Towns.taxes(c,Y.tax)or lo(c)*Y.tax//10
e[#e+1]={'s',a.F(d(-7278),a.money(Cn),a.money(O),a.money(Cn-O))}
if a.Towns then a.Towns.ledger(e,c)end
local kw=yn(c,Y)e[#e+1]={'s',a.F(d(-7279),kw)}
elseif zZz.cm2==2 then
for Q,g in ipairs(ag.list)do
if g.pub and g.from<=a.year()and g.pop<=y.pop(c)*2 and g.need==nil then
local cz,ap=y.count(c,g.id),y.cost(c,g)e[#e+1]={'b',a.T(g.name),function()s.go('project',{t=c.id,kinds={g.id},who='gov'})end,(cz>0 and d(-7280)..cz..' · 'or'')..a.money(ap),c.gov<ap and d(-7281)or nil}
end
end
local cY,oL=0,{}for k,f in ipairs(c.plots)do
if f&63==0 then cY=cY+1
elseif y.ownerOf(f)==0 and y.stageOf(f)~=1 and(y.condOf(f)==0 or y.stageOf(f)==2)and not(a.Hall and a.Hall.razing(c,k))then oL[#oL+1]=k end
end
e[#e+1]={'h',d(-7282)}
e[#e+1]={'s',a.F(d(-7283),cY)}
for B,k in ipairs(oL)do
local g,f=y.at(c,k)local O=y.price(c,k)e[#e+1]={'b',a.T(g.name)..(y.condOf(f)==0 and d(-7284)or d(-7285)),function()s.ask(d(-7286),a.T(g.name)..' · '..a.money(O)..d(-7287),d(-6033),function()
if c.gov<O then return d(-7288)end
a.pay({c.id,'gov'},{c.id,'folk'},O,'land')c.plots[k]=c.plots[k]&~(3<<16)|1<<16
y.touch(c)return d(-7289)
end)end,a.money(O),c.gov<O and d(-7288)or nil}end
e[#e+1]={'s',d(-7290)}
for B,v in ipairs(Di)do
local ap=bv(c,v[3])local i=Y.acts and Y.acts[v[1]]e[#e+1]={'b',a.T(v[2]),function()Y.acts=Y.acts or{}Y.acts[v[1]]={M(4,(i and i[1]or 0)+2),24}a.pay({c.id,'gov'},{c.id,'folk'},ap,'works')Y.appr=Z(Y.appr+(v[1]=='safe'and-2 or 4),0,100)
y.touch(c)a.note(a.T(v[2])..' '..jN(c)[v[1]]..'/10 · -'..a.money(ap)..d(-7291))end,a.money(ap),c.gov<ap and d(-7281)or i and i[2]>22 and d(-7292)or nil}
end
e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7293),s.link('city')}}elseif zZz.cm2==3 then
e[#e+1]={'bar',d(-7210),Y.appr}e[#e+1]={'s',a.F(d(-7294),Y.left,a.money(sD(c)),Y.terms+1)}
e[#e+1]={'b',d(-7295),function()gJ(180);Y.meet=q.day;Y.appr=M(100,Y.appr+4);E.fx({mood=-2})a.note(d(-7296))
end,d(-7297),Y.meet and q.day-Y.meet<7 and d(-7298)or oO(180)}e[#e+1]={'b',d(-7299),function()gJ(120);Y.grant=q.day
if a.rnd(100)>45+E.q(5)*6 then a.note(d(-7300));return end
local j=bv(c,120+fr(c)*110)a.pay('world',{c.id,'gov'},j,'grant')a.note(a.F(d(-7301),a.money(j)))
end,d(-7302),Y.grant and q.day-Y.grant<84 and a.F(d(-7303),84-q.day+Y.grant)or oO(120)}e[#e+1]={'b',Y.debt>0 and d(-7304)..a.money(Y.debt)or d(-7305)..a.money(bv(c,600)),function()
Y.debt,Y.dw=bv(c,690),bv(c,24)a.pay('world',{c.id,'gov'},bv(c,600),'loan')a.note(a.F(d(-7306),a.money(Y.dw)))end,nil,Y.debt>0 and a.F(d(-7307),a.money(Y.dw or 0))or nil}
e[#e+1]={'g',{d(-7308),function()zZz.g_0=0;s.go('cvsum','steal')end},{d(-7309),s.link('flee')},{d(-7249),function()zZz.g_0=0;s.go('cvsum','gift')end},{d(-7251),s.link('stance')},
{d(-7310),function()h5(d(-7311),d(-7312),d(-7313),function()jt({'1oI','1oI'});s.home('hero')end)end},
{d(-7250),s.link('great')}}e[#e+1]={'s',d(-7315)}else
BL(e,c)
local r,u=y.labour(c)e[#e+1]={'r',d(-966),tostring(y.pop(c))}e[#e+1]={'r',d(-7316),tostring(r-u)}e[#e+1]={'r',d(-7317),tostring(y.scan(c).shops)}yv(e,c)e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7318),s.link('city')}}
end
return e
end
end
do
local a,d,s,vz=Sim.coldEnv[4394]()
zOo[50]=function()local e=vz()local Y=a.st.civ and a.st.civ.of
if Y and a.st.hero.town==Y.c then table.insert(e,4,{'b',d(-8660),s.link('rules')})end
return e
end
end
do
local a,vz=Sim.coldEnv[4403]()
zOo[51]=function()local e=vz()local Y=a.st.civ and a.st.civ.of
return e
end
end
do
local G,N,a,a4,aa,al,cW,d,dC,h4,h5,yj=Sim.coldEnv[4399]()
zOo[52]=function(r)return N(a.Body.craft(r.c[1]),a.Body.craft(r.c[2])*8//10)end
zOo[53]=function(cL)local D=dC().o
if cL then local r=al:get(42+cL);return h5(G(r.t)..'?',G(r.x),d(-10681),9,cL)end
local e={{'h',d(-10682)}}if not D.k then
e[2]={'s',d(-10683)}e[3]={'t',d(-10684)}
for k=1,6 do
local r=al:get(42+k)local j=h4(r)local yC=G(r.cn[1])..d(-10685)..G(r.cn[2])..': '..j..' / 35'e[#e+1]={'b',G(r.t),cW(14,'opus',k),nil,j<35 and yC or nil}e[#e+1]={'s',G(r.x)..(j<35 and''or' ('..yC..')')}end
return e
end
local r=al:get(42+D.k)
local q,rH,ep=D.st,D.fin,7-aa()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(t,h,m)for k=1,5 do yj(t,h,m+(k-1)*28,rH or k<q,G(r.s[k]),k==q and not rH)end end}if rH then
e[5]={'t',G(r.r[rH])..((D.left or 0)>0 and d(-10686)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-10687),cW(7)}return e
end
e[5]={'bar',d(-5703),N(0,D.pr)}if D.turn then e[6]={'t',d(-10688)}elseif ep>0 then e[6]={'s',d(-10689)..ep}
else
e[6]={'b',d(-10690),cW(11,1)}e[7]={'s',d(-10691)}e[8]={'b',d(-10692),cW(11,2)}e[9]={'s',d(-10693)}
e[10]={'b',d(-10694),cW(11,3),a.money(a4(2,6,400))}e[11]={'s',d(-10695)}end
e[#e+1]={'b',D.auto and d(-10678)or d(-10679),cW(8,D)}
return e
end
end
do
local G,M,U,Z,a,bO,cG,d,fT,s=Sim.coldEnv[4378]()
zOo[54]=function()return{{'img',10,function(t)s.bold(16,12,d(-987),24)if bO.lived()>0 then local l=a.F(d(-1571),bO.lived(),#fT-1);s.text(464-s.width(l,17),18,l,17)end
t:line(0,50,480,50);t:line(0,51,480,51)s.text(16,62,d(-1572),18)local oA=7
local hW=(#fT+oA-1)//oA
U.opage=Z(U.opage or 1,1,hW)local i=(U.opage-1)*oA+1
for g=i,M(#fT,i+oA-1)do
local D=fT[g]local m=92+(g-i)*80
local bn=U.origin==g
s.round(8,m,464,74);s.hit(8,m,464,74,function()U.origin=g end)if bn then t:rect(11,m+3,458,68);t:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(bn and 36 or 20,m+8,s.clip(g>1 and g-1 ..'. '..G(D.t)or G(D.t),21,bn and 396 or 412),21)
if bO.lived(D.story)then for v=0,2 do t:polyline({440,m+20+v,446,m+27+v,458,m+12+v})end end
s.text(20,m+42,s.clip(cG(G(D.d)),17,440),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-785),20)s.hit(8,662,150,48,function()U.opage=(U.opage-2)%hW+1 end)
s.mid(0,480,674,U.opage..' / '..hW,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-786),20)s.hit(322,662,150,48,function()U.opage=U.opage%hW+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1573),function()a.begin(U.year,nil,U.p,U.origin,U.code,U.nations)end,true)end}}end
end
do
local a,aY,d,s=Sim.coldEnv[4428]()
zOo[55]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-13029)}}local function aL(ab,dx,u1)e[#e+1]={'b',ab,s.link(dx),u1}end
if b.ill or b.inj or b.health<40 then aL(d(-15829),'clinic')end
if(b.burnout or 0)>=60 then aL(d(-15830),'week_plan')end
if b.stock<3 then e[#e+1]=s.action('buy_food',nil,nil,d(-15831))end
if not b.home then aL(d(-15832),'home')end
if(b.stress or 0)>=60 then aL(d(-15833),'schedule')end
if q.story and q.story.pend and not q.story.off then aL(d(-15834),'story')end
if q.wk and(q.wk.rem or 0)>0 then aL(d(-15835),'week_plan',q.wk.rem..d(-1558))end
local cQ,cI=a.Money.service(4)if cI>0 then aL(d(-15836),'bank')end
local ck
for B,D in ipairs(b.prom or{})do ck=math.min(ck or D.due,D.due)end
aL(d(-13518),'duties',ck and math.max(0,ck-q.day)..d(-1558)or nil)
aL(d(-13070),'budget',a.Funds.signed(a.Funds.forecast(4).net-cQ))if aY.town().scarcity then e[#e+1]={'s',d(-15837)..aY.town().scarcity..'%'}end
aL(d(-15838),'tree')aL(d(-15839),'stops')aL(d(-15840),'performance')e[#e+1]={'t',d(-15841)}for B,n in ipairs(b.reviews or{})do
e[#e+1]={'r',d(-15842)..' '..(n[1]+1)..'–'..(n[1]+n[2]),a.Funds.signed(n[3])}e[#e+1]={'s',a.F(d(-15843),n[4],n[5],n[6],n[7])}end
return e
end
end
Sim.ov=zOo error('',0)
