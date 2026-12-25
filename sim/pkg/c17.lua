local zOo={}
do
local E,G,I,IK,IL,P,a,aK,ah,au,bP,ck,d,ih,jk,kz,rX,s,sG,sW,y,zb=Sim.coldEnv[4386]()
zOo[1]=function(ar)local q,b=a.st,a.st.hero
local T=b.job
local h8=q.towns[ar]local e={{'h',d(-5795)}}local function hL()s.back();rX('trip',ar)end
if not h8 then e[2]={'b',d(-772),s.back};return e end
if not T then e[2]={'b',d(-1070),hL};return e end
local iR=q.towns[T.town]e[2]={'t',I.title(iR,T.plot,T.tier)..' ('..G(y.at(iR,T.plot).name)..')'}e[3]={'t',ah(d(-5796),au(kz(b,T)),y.name(h8))}
e[4]={'b',ah(d(-5797),au(a.Funds.net(iR,T.due))),function()E.lose({'09n','09n'});hL()end}local ax=(T.wks or 0)>=1 or T.tier>=2 or b.hasRec
e[5]={'b',d(-5798),function()T.leave=q.day+7;hL()end,nil,not ax and d(-5799)or nil}e[6]={'b',d(-5800),function()s.back()end}
return e
end
zOo[45]=function()local q,b,r=a.st,a.st.hero,bP()local o=r.trip
local e={{'h',d(-5700)}}if not o then e[2]={'t',d(-5701)};return e end
sG(o)local h8=q.towns[o.c]
e[2]={'s',y.name(h8)..', '..G(aK:get(o.k)[1])..d(-5702)..P(0,o.e-q.day)}e[3]={'img',30,function(u,h,m,ir)s.bold(h,m,d(-5703),19)local bo=280//o.n
for g=1,o.n do
local a9=h+104+(g-1)*bo
if g<=o.p then s.fill(a9,m+4,bo-5,14)else u:rect(a9,m+4,bo-5,14)end
end
s.bold(h+ir-50,m,o.p..'/'..o.n,19)end}local ae=function()local U,aP=ih(o.h)if jk()then return end
if U then IL();s.back()elseif aP then a.note(aP)end
end
if not o.on then
e[4]={'t',ah(d(-5704),y.name(h8))}
e[5]={'b',d(-669),function()local U,aP=ih(o.c);if jk()then return end;sG(o);if not U and aP then a.note(aP)end end}e[6]={'b',d(-2561),function()r.trip=nil;s.back()end}return e
end
if b.town==o.c then
e[4]={'t',G(aK:get(o.k)[2])..d(-5705)}
for j=1,sW.n do
local i=sW:get(j)if not i[10]or i[10]==o.k then
local dc=o.u[j]e[#e+1]={'s',dc and d(-5706)or i[2]..d(-5707)..i[3]..(i[4]~=0 and d(-5708)..(i[4]>0 and'+'or'')..i[4]or'')..(i[5]>0 and d(-5709)or'')}
e[#e+1]={'b',ck(G(i[1]),o),function()IK(j)end,nil,dc and''or nil}end
end
else e[4]={'t',b.town==o.h and d(-5710)or d(-5711)}end
local u=zb(o)e[#e+1]={'b',d(-5712)..(u==1 and d(-5713)or u==2 and d(-5714)or u==3 and d(-5715)or d(-5716)),ae,nil,nil}if u<3 and q.day<o.e then e[#e+1]={'s',d(-5717)}end
return e
end
end
do
local a,ab,b_,d,dE,o_,s,yk=Sim.coldEnv[4405]()
zOo[2]=function()local b=a.st.hero
local e={{'h',d(-12715)},{'s',d(-12716)}}
if not b.keeps then e[#e+1]={'t',d(-12717)}end
for j,aX in ipairs(b_)do
local n=b.keeps and b.keeps[j]if n then
e[#e+1]={'b',a.T(aX),function()s.go('keepsake',j)end,a.T(dE[n.status])}
e[#e+1]={'s',a.st.y0+n.day//336 ..' · '..a.Town.name(a.st.towns[n.town])}end
end
return e
end
zOo[3]=function(j)local b=a.st.hero
local n=b.keeps and b.keeps[j]if not n then return s.screens.keeps()end
local e={{'h',a.T(b_[j])},{'r',a.Town.name(a.st.towns[n.town]),tostring(a.st.y0+n.day//336)},
{'r',a.T(dE[n.status]),a.F(d(-12718),n.gen)}}if n.who then e[#e+1]={'t',ab.name(n.who)}end
if o_(b,j)then
e[#e+1]=yk(j)e[#e+1]={'s',d(-12719)}for B,f in ipairs(b.pp)do if f.town==b.town then e[#e+1]=yk(j,f)end end
end
return e
end
end
do
local E,G,M,P,R,S,W,a,ah,c1,d,dO,eN,gO,hj,jp,kN,pD,rM,s,sy,wI,y=Sim.coldEnv[4382]()
zOo[4]=function(j)local q,b,x=a.st,S(),ah()local g=x.kids[j]if not g then return{{'h',d(-986)}}end
c1(g)local i=eN(g)local e={{'h',gO(g)..', '..i},{'s',(g.f and d(-3965)or d(-3966))..string.format('%02d.%02d.%d',g.b%28+1,g.b%336//28+1,q.y0+g.b//336)},
{'img',134,function(u,h,m)s.round(h,m,116,128)a.Face.draw(u,h+4,m+6,1.08,pD(g),i,g.bond>=60 and 1 or g.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3603)..g.bond..'/100',18)kN(u,h+128,m+28,320,g.bond)local l=i<7 and d(-3967)or d(-3968)..rM(g)..'.'
if g.lv then l=l..' '..d(-3969)..g.lv..'/100.'end
local cf=s.wrap(l,17,318)for k=1,M(#cf,4)do s.text(h+128,m+48+(k-1)*21,cf[k],17)end
end},{'s',d(-3970)..G(wI[g.ch])},{'img',84,function(u,h,m)
for C=1,6 do
local dz,dF=h+(C-1)%2*232,m+(C-1)//2*26
s.text(dz,dF,G(E.STATS[C][1]),16)u:rect(dz+138,dF+5,62,10)s.fill(dz+140,dF+7,58*g.st[C]//7,6)s.bold(dz+206,dF,tostring(g.st[C]),16)end
end}}if not g.away and i<18 then
e[#e+1]={'b',d(-3971),function()s.go('parenting',j)end,a.Household.style(g)}
end
if g.wed then
local b_={}for B,u in ipairs(x.gk or{})do if u.p==j then b_[#b_+1]=gO(u)..', '..eN(u)end end
e[#e+1]={'s',(g.f and d(-3972)or d(-3973))..(b_[1]and d(-3974)..table.concat(b_,'; ')or'')..'.'}
end
if g.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{b.town,'gov'},3,'family')q.min=q.min+30
g.mail,g.bond=q.day,W(g.bond+4,0,100)a.note(d(-3975))end,a.span(30)..' · '..a.money(3),(g.mail or-9)>q.day-7 and d(-3976)
or not y.has(E.town(),'mail')and d(-461)or sy(30)or dO(3)or nil}if i>=18 then
local N=W(b.cash//10,10*R,50000*R)e[#e+1]={'b',d(-3977),function()
a.pay('hero','world',N,'family')g.cash,g.sent,g.bond=(g.cash or 0)+N,q.day,M(100,g.bond+7)a.note(gO(g)..': '..d(-3978)..a.money(N)..d(-3979))
end,a.money(N),(g.sent or-99)>q.day-60 and gO(g)..': '..d(-3980)or dO(N)or nil}e[#e+1]={'r',d(-3981),a.money(g.cash or 0)}end
elseif g.sch~=3 then
local function Cr(aG,dT,a_)return function()q.min=q.min+aG;g.day=q.day;E.fx({energy=-dT});a_()end,not(jp()or not b.home)and d(-3982)or g.day==q.day and d(-3983)
or b.energy<dT+5 and d(-1703)or sy(aG)or nil
end
local a_,am=Cr(60,4,function()g.bond=W(g.bond+4,0,100)E.fx({mood=10})local C=a.rnd(6)local cp=a.rnd(14)==1 and hj(g,C)a.note(d(-3975)..(cp and' '..G(E.STATS[C][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3984)or d(-3985),a_,a.span(60),am}if i>=8 then
a_,am=Cr(120,10,function()g.lv=M(P(5,b.skill*7//10),(g.lv or 0)+1)g.bond=W(g.bond+2,0,100)a.note(d(-989)..': '..g.lv..'/100')
end)e[#e+1]={'b',d(-3986),a_,a.span(120),am}end
end
if not g.away then e[#e+1]={'b',d(-3987),function()s.go('upbring',j)end}end
e[#e+1]={'s',d(-3988)}
return e
end
end
do
local E,G,J,M,P,S,W,a,at,d,dE,eC,ec,ff,iF,p,rV,rm,s,sO,v2,y=Sim.coldEnv[4390]()
zOo[5]=function()local q=a.st
if not q.law then q.law={cs={},terms=0,lore=0}end
return q.law
end
zOo[6]=function(z)local x=S().fame;return x and x[z]or 0 end
zOo[7]=function(bn)local q=a.st
local function n(g,k)return a.hash(q.seed,bn*131+17,870+g)%k+1 end
local l,t,m,h=n(1,10),n(2,10),a.year(),a.hash(q.seed,bn,97)
local ka=l<=3 and 1 or l<=7 and 2 or 3
local gM=(t<=2 and 1868+n(3,50)or t<=8 and 1920+n(3,75)or 9999)+(ka==3 and 25 or ka==1 and-15 or 0)return{harsh=ka,death=m<gM,life=not(ka==1 and m>=1975),top=(ka==1 and 21 or ka==2 and 25 or 30)*ec,k=ka==1 and 7 or ka==2 and 10 or 14,
board=(ka==1 and 12 or ka==2 and 18 or 25)*ec,bet=h%3,debt=h%4==0,indep=W(4+h//8%6+(m>=1970 and 1 or 0),2,10)}end
zOo[8]=function(c)local x=rm(c.id)return W(18+M(y.count(c,'police'),3)*14+(c.cap and 10 or 0)+(x<0 and 10 or-M(10,x//5))-p(4)*5-p(6)*4-p(3)*4,5,95)
end
zOo[9]=function(c)local k=sO(c or E.town())return k<25 and d(-7899)or k<45 and d(-7900)or k<65 and d(-7901)or d(-7902)
end
zOo[10]=function()local q,b,cl=a.st,S(),dE()
local bn=rV()local cA=ff.code(bn)local e={{'h',d(-7990)},{'s',J.natName(bn)..' · '..ff.risk()},{'t',(cA.bet==0 and d(-7991)or cA.bet==1 and d(-7992)or d(-7993))
..(cA.debt and d(-7994)or d(-7995))..(cA.indep>=7 and d(-7996)or d(-7997))},
{'b',d(-7998),s.link('lawcode')}}if b.jail then e[#e+1]={'b',d(-7856),function()s.home('prison')end}end
if(cl.prob or 0)>q.day then e[#e+1]={'s',d(-7999)..cl.prob-q.day}end
for B,aE in ipairs(cl.cs)do iF(e,aE,aE.nat==bn)end
if at.street and not b.jail then e[#e+1]={'gap',8};e[#e+1]={'b',d(-8000),s.link('street')}end
return e
end
zOo[11]=function(v)if v>=90000 then return d(-7891)end
if v<60 then return v..d(-7892)end
local m,l=v//ec,''local A,i,e=(v-m*ec)//28,m%10,m%100
if m>0 then
l=m..(m==1 and d(-7893)or i==1 and e~=11 and d(-7894)or i>=2 and i<=4 and(e<12 or e>14)and d(-7895)or d(-7896))end
if A>0 and m<10 then l=l..(l~=''and' 'or'')..A..(A==1 and d(-7897)or d(-7898))end
return l
end
zOo[12]=function(c,k)local h=M(k,20000000)*100//P(20000,y.wage(c,420)*48)local n=M(h,40000)while n*n>h do n=(n+h//n)//2 end
return W(403*n//10,45,30*ec)end
zOo[13]=function()local bn,c=rV(),E.town()local cA,bP=ff.code(bn),y.wage(c,420)*48
local bO={{{'1z1','1z1'},12},{{'1qU','1qU'},270},{{'1qQ','1qQ'},500},{{'1qN','1qN'},6*ec},{{'1qL','1qL'},15*ec},{{'1z2','1z2'},2*ec},{{'1z3','1z3'},300},{{'1qX','1qX'},2*ec},
{d(-8004)..a.money(bP),v2(c,bP)},{d(-8004)..a.money(bP*100),v2(c,bP*100)}}return{{'h',d(-8005)},{'s',J.natName(bn)},{'t',(cA.harsh==1 and d(-8006)or cA.harsh==2 and d(-8007)or d(-8008))
..(cA.death and d(-8009)..(cA.harsh==1 and d(-8010)or'')..d(-8011)..(cA.harsh==3 and d(-8012)or'. ')or d(-8013))
..(cA.life and d(-8014)or d(-8015))..d(-8016)..eC(cA.top)..'.'},{'img',#bO*30+4,function(u,h,m,r)for j,n in ipairs(bO)do
local bq=m+j*30-26
s.text(h,bq,G(n[1]),18)s.bold(h+280,bq,'~ '..eC(M(cA.top,P(1,n[2]*cA.k//10))),18)u:line(h,bq+25,h+r,bq+25)end
end},{'s',d(-8017)}}
end
end
do
local E,I,a,d,s,wH,y,ya=Sim.coldEnv[4373]()
zOo[14]=function()local b_={d(-847),d(-848),d(-849),d(-850)}local e={{'h',d(-851)}}
e[#e+1]={'b',d(-852),s.link('compare')}for g=1,4 do e[#e+1]={'b',(I.on[g]and'[x]  'or'[  ]  ')..b_[g],function()I.toggle(g)end}end
if ctx and ctx.layers then
e[#e+1]={'b',(I.plain and'[x]  'or'[  ]  ')..d(-853),function()I.toggle(5)end}
e[#e+1]={'s',d(-854)}end
return e
end
zOo[37]=function(eH)local c=E.town()local b0
for B,o in ipairs(wH)do if o[1]==eH then b0=a.T(o[2])end end
local e={{'h',b0}}
local c8
for j=1,#c.plots do
if ya(c,j)==eH then
local g,f=y.at(c,j)local v=y.wardOf(j)if v~=c8 then c8=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(c,v)}end
local fr
if not g then fr=a.money(y.land(c))else
fr=y.condOf(f)..'/10'if y.stageOf(f)==0 then fr=fr..' · '..(g.cap>0 and y.numOf(f)..'/'..g.cap or y.staff(c,j)..'/'..g.jobs)end
local aU=y.ownerOf(f)fr=fr..' · '..(aU==2 and d(-975)or aU==1 and d(-976)or a.money(y.price(c,j)))end
e[#e+1]={'b',g and(y.condOf(f)==0 and d(-919)..a.lower(a.T(g.name))or a.T(g.name))or d(-917),function()s.go('spot',j)end,fr}
end
end
return e
end
end
do
zOo[15]=function(g)return 6+(g.jobs+g.cap)//8 end
end
do
local A9,E_,I,W,a,eF,fu,gc,is,jL,jY,kj,lq,lz,mt,qg,ue,v9,vL,wO,xW,xm,yB,yC,zZz=Sim.coldEnv[4371]()
zOo[16]=function()local dS=jL()a.st.mapView=dS~=0 and dS or nil
end
zOo[17]=function(g)if g==5 then I.plain=not I.plain;I.drop()else I.on[g]=not I.on[g]end
A9()end
zOo[21]=function(h,m,l,d0)zZz.ac2[#zZz.ac2+1]={h,m,l,d0,2}end
zOo[22]=function(u,jA)qg(u,xW(jA//1024,jA%1024))end
zOo[23]=function(h,m)zZz.ac2[#zZz.ac2+1]={h-14,W(m-27,eF,gc-29),29,30,4}zZz.gb0=zZz.gb0+5
end
zOo[24]=function(hE,aa)local v=hE[aa]if not v then
v=xm:get(aa,true)local k=#v[4]//4+1
for B in v[3]:gmatch(' ')do k=k+1 end
v={v,k}hE[aa]=v
end
return v
end
zOo[25]=function(u,O,oe,aO,m8)local x=a.U.font
for g=aO or 1,m8 or#O do
local f=O[g]
if type(f)=='number'then E_(u,f);goto next end
if type(f)=='string'then
qg(u,(a.Iso.unpack(f)))goto next
end
do
local n=f[5]if oe and(n==4 or n==2)then oe[#oe+1]=f
elseif n==5 then v9(u,f[3],f[1],f[2])elseif n==4 then ue(u,f)elseif not n then qg(u,f)
elseif n==0 then u:rect(f[1],f[2],f[3],f[4],jY)elseif n==1 then u:rect(f[1],f[2],f[3],f[4],lq)elseif n==3 then u:rect(f[1],f[2],f[3],f[4])else u:text(f[1],f[2],f[3],{font=x(f[4])})end
end::next::end
end
zOo[26]=function(K,jB)if I.rec and not(jB and I.img)then I.forget();a.collect()end
zZz.ac2,zZz.gb0,zZz.cm1={},0,a.st.seed
fu()local cf=zZz.e49
if jB then zZz.e49=wO end
local br,cW,B,fH,f_=kj()local U,bf=pcall(function()if br then is();yC(fH,f_)
else
local fo,fX=mt(cW)is(fo,fX,fo+479,fX+gc-eF,{-fo,eF-fX})yB(cW,fH,f_)end
end)is()zZz.e49=cf
if not U then zZz.ac2,zZz.dm14={},nil;error(bf,0)end
if jB then zZz.cn18={K,{br,cW},zZz.ac2,zZz.dm14 or false}else I.rec,I.cells,zZz.mH17=zZz.ac2,zZz.dm14,K end
zZz.ac2,zZz.dm14={},nil
a.collect()end
zOo[27]=function()fu()local O=zZz.cn18[3]local k=#O
if not zZz.cn18[5]then
zZz.cn18[5],zZz.cn18[6]=a.Raster.new(gc-eF+1,eF),{}vL(zZz.cn18[5],O,zZz.cn18[6],1,k//2)else
vL(zZz.cn18[5],O,zZz.cn18[6],k//2+1,k)zZz.cn18[3],zZz.cn18[7]=nil,true
end
a.collect()end
zOo[28]=function()fu()local p=zZz.cn18
zZz.cn18=nil
a.collect()local fG=a.Raster.show(p[5])p[5]=nil
if not fG then I.forget();return end
if I.img and I.img~=fG then a.Raster.drop(I.img)end
I.img,I.view,I.rec,I.cells,zZz.mH17=fG,p[2],p[6],p[4]or nil,p[1]
end
zOo[29]=function()local w=I.img and I.view
if not w then return end
local br,cW=kj()if(br or false)~=(w[1]or false)then return end
if br or cW==w[2]then return 0,0 end
local a1,bi=I.spot(cW,false,w[2])
local aY,aA=I.spot(cW,false,cW)local bW,b1=aY-a1,aA-bi
if lz(bW)>400 or lz(b1)>420 then return end
if not(ctx.api and(ctx.api.minor or 0)>=13)then return 0,0 end
return bW,b1
end
end
do
local AS,G,a,aZ,c9,d,gd,s,sw,uZ=Sim.coldEnv[4414]()
zOo[18]=function()local q,b,c=a.st,a.st.hero,aZ.town()local e={{'h',d(-10033)},{'r',aZ.name(),a.T(AS[a.Self.class(b)])},
{'g',{d(-13141),s.link('clan')},{d(-13077),s.link('estates')}},{'g',{d(-836),function()s.go('project',{t=c.id,home=true,who='hero'})end},{d(-13142),a.Plan.target}}}e[#e+1]={'b',d(-992),s.link('deeds')}
if(b.debt or 0)>0 then e[#e+1]={'b',d(-13143),s.link('fate'),a.money(b.debt)}end
local zp=q.heritage or{}for j=#zp,1,-1 do
local n=zp[j]e[#e+1]={'t',(n.person and a.People.name(n.person)or n.who)..' · '..c9(n)..' · '..a.years(n.age)..' · '..gd(n.cause)}
e[#e+1]={'r',a.T(AS[n.rank]),a.money(n.cash)..' · '..n.shifts..d(-1557)}end
e[#e+1]={'b',d(-973),function()s.go('local_history',c.id)end,G.name(c)}local ss=q.sites or{}for j=#ss,1,-1 do
local n=ss[j]
local uR=n.id and a.Civic.projectName(n.id)or a.T(a.K.list[a.K.by[n.kind]].name)..' №'..n.plot
e[#e+1]={'b',c9(n)..' · '..uR,function()s.go('local_history',n.town)end,G.name(q.towns[n.town])}end
return e
end
zOo[40]=function(v)return{v.clean,v.care,v.safe}end
zOo[41]=function(z)local c=a.st.towns[z]or aZ.town()
local e={{'h',G.name(c)},{'s',d(-13128)},{'r',d(-13129),table.concat(sw(a.Civic.scales(c)),' / ')},{'r',d(-13130),tostring(G.pop(c))}}
local O=c.chron or{}for j=#O,1,-1 do
local n=O[j]e[#e+1]={'t',c9(n)..' · '..a.Civic.projectName(n.id)..' · '..n.who}if n.cost then e[#e+1]={'r',d(-13131),a.money(n.cost)}end
e[#e+1]={'r',d(-13132),table.concat(n.base,' / ')}
e[#e+1]={'r',d(-13133),table.concat(n.after,' / ')}if n.follow then
e[#e+1]={'r',n.elapsed..d(-13134),table.concat(n.follow,' / ')}e[#e+1]={'r',d(-13130),n.pop..' → '..n.people}end
end
for B,n in ipairs(a.st.sites or{})do
if n.town==c.id and n.kind then e[#e+1]={'t',c9(n)..' · '..n.who..' · '..a.T(a.K.list[a.K.by[n.kind]].name)..' №'..n.plot}end
end
if#e==4 then e[#e+1]={'s',d(-13135)}end
e[#e+1]={'b',d(-852),s.link('compare')}
return e
end
zOo[46]=function(g)return a.T(aZ.CAUSE[g]or aZ.CAUSE.ill)end
zOo[47]=function()local b=a.st.hero
local v,t=b.dead,b.exposure or{}local e={{'h',aZ.name(b)},{'r',d(-1062),a.T(uZ[a.st.level or 2])},{'r',d(-13115),tostring(v and v.age or aZ.age())},{'r',d(-13116),tostring(b.shifts)}}
if v then
e[#e+1]={'t',d(-13117)..' '..gd(v.cause)}if v.note then e[#e+1]={'s',a.T(v.note)}end
for g,i in pairs(b.ail or{})do
e[#e+1]={'r',a.cap(gd(g)),d(-13118)..' '..i.s}end
end
e[#e+1]={'s',d(-13119)}for j,g in ipairs({'ill','street','hungry','low'})do
e[#e+1]={'r',a.T(({{'3D0','3D0'},{'3D1','3D1'},{'3D2','3D2'},{'3D3','3D3'}})[j]),tostring(t[g]or 0)}
end
local O={}for g,k in pairs(b.damage or{})do O[#O+1]={g,k}end
table.sort(O,function(i,e)return i[2]>e[2]end)for B,n in ipairs(O)do e[#e+1]={'r',a.cap(gd(n[1])),'-'..n[2]}end
e[#e+1]={'b',d(-772),s.back}return e
end
end
do
local I,O,V,a,d,s=Sim.coldEnv[4417]()
zOo[19]=function()local b=a.st.hero
local e={{'h',d(-13237)}}I.rows(e,b)e[#e+1]={'s',d(-13238)}
e[#e+1]=s.action('quiet')for j,t in ipairs(O)do
e[#e+1]={'b',a.T(t[1])..(b.favorite==j and' *'or''),function()s.go('pastime',j)end,a.T(V.SK[V.SKBY[t[2]]][2])..' · '..(b.hobbies and b.hobbies[j]or 0)}end
return e
end
end
do
local V,bb,cr,d,dp,iF,s=Sim.coldEnv[4374]()
zOo[20]=function()return bb(function()dp(d(-1030))iF(10,74,460,66)s.mid(10,460,94,V.edit..'_',24,true)local ex=V.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local cp=V.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local xH=V.cap and cp or ex
local bM=V.lat and 1 or 2
local function ad(eI)local B,el=V.edit:gsub('[^\128-\191]','')if el<24 then V.edit=V.edit..eI;V.cap=(eI==' 'or eI=='-')end
end
for C=1,#xH//bM do
local eI=xH:sub(1+(C-1)*bM,C*bM)cr(6+((C-1)%7)*67,156+(C-1)//7*68,66,66,eI,function()ad(eI)end)end
cr(8,510,102,60,V.lat and'АБВ'or'ABC',function()V.lat=not V.lat end)cr(114,510,96,60,V.cap and'abc'or'ABC',function()V.cap=not V.cap end)
cr(214,510,168,60,d(-1031),function()ad(' ')end)cr(386,510,86,60,'-',function()ad('-')end)cr(8,576,224,60,d(-1032),function()V.edit='';V.cap=true end)cr(238,576,234,60,d(-1033),function()V.edit=V.edit:gsub('[^\128-\191][\128-\191]*$','');if V.edit==''then V.cap=true end end)
cr(8,646,168,68,d(-1034),function()s.back()end)cr(182,646,290,68,d(-1035),function()local l=V.edit:match('^%s*(.-)%s*$')local f=V.who or V.p
if l~=''and f then f.name=l end
V.who=nil
s.back()end,true)end)end
end
do
local J,a,aM,hA,iT,mi,nm,td,zG=Sim.coldEnv[4372]()
zOo[30]=function(b,bi)local dS={}for j=1,hA*b do dS[j]=0 end
local o={bits=dS,h=b,y0=bi}local function jl(h,m)if h<0 or h>=J or m<0 or m>=b then return end
local j=m*hA+(h>>5)+1
dS[j]=dS[j]|(mi>>(h&31))end
local function eC(m,i,e,fB)if m<0 or m>=b then return end
if i<0 then i=0 end
if e>J-1 then e=J-1 end
local aL=m*hA+1
while i<=e do
local qm=i>>5
local m8=(qm<<5)+31
if m8>e then m8=e end
local A=(1<<(32-(i&31)))-1
if(m8&31)<31 then A=A&~((1<<(31-(m8&31)))-1)end
A=A&td
local j=aL+qm
if fB then dS[j]=dS[j]&~A else dS[j]=dS[j]|A end
i=m8+1
end
end
local function aF(a1,de,aY,aA)
if de==aA then
if a1>aY then a1,aY=aY,a1 end
return eC(de,a1,aY)end
if a1==aY then
if a1<0 or a1>=J then return end
if de>aA then de,aA=aA,de end
if de<0 then de=0 end
if aA>b-1 then aA=b-1 end
local es,j=mi>>(a1&31),de*hA+(a1>>5)+1
for B=de,aA do dS[j]=dS[j]|es;j=j+hA end
return
end
if a1<0 or aY<0 or a1>=J or aY>=J or de<0 or aA<0 or de>=b or aA>=b then
local bW,b1,ep,jH=aY-a1,aA-de,0,1
for dP=1,4 do
local f,p
if dP==1 then f,p=-bW,a1 elseif dP==2 then f,p=bW,J-1-a1
elseif dP==3 then f,p=-b1,de else f,p=b1,b-1-de end
if f==0 then
if p<0 then return end
else
local n=p/f
if f<0 then if n>jH then return elseif n>ep then ep=n end
else if n<ep then return elseif n<jH then jH=n end end
end
end
a1,de,aY,aA=a1+bW*ep+0.5,de+b1*ep+0.5,a1+bW*jH+0.5,de+b1*jH+0.5
a1,de,aY,aA=a1//1,de//1,aY//1,aA//1
a1,de,aY,aA=math.tointeger(a1)or 0,math.tointeger(de)or 0,math.tointeger(aY)or 0,math.tointeger(aA)or 0
end
local iB,iC=aY-a1,aA-de
if iB<0 then iB=-iB end
if iC<0 then iC=-iC end
if iB>=iC then
if a1>aY then a1,de,aY,aA=aY,aA,a1,de end
local bM=aA>de and hA or-hA
local j,es=de*hA+(a1>>5)+1,mi>>(a1&31)local bf,cp,kX=iC+iC-iB,iC+iC,iB+iB
for B=0,iB do
dS[j]=dS[j]|es
if bf>0 then j=j+bM;bf=bf-kX end
bf=bf+cp
es=es>>1
if es==0 then es=mi;j=j+1 end
end
else
if de>aA then a1,de,aY,aA=aY,aA,a1,de end
local p0=aY>a1
local j,es=de*hA+(a1>>5)+1,mi>>(a1&31)local bf,cp,kX=iB+iB-iC,iB+iB,iC+iC
for B=0,iC do
dS[j]=dS[j]|es
if bf>0 then
if p0 then
es=es>>1
if es==0 then es=mi;j=j+1 end
elseif es==mi then es=1;j=j-1
else es=es<<1 end
bf=bf-kX
end
bf=bf+cp
j=j+hA
end
end
end
local a6=math.floor
function o.rect(B,h,m,r,fm,q)h,m,r,fm=a6(h),a6(m)-o.y0,a6(r),a6(fm)
if r<=0 or fm<=0 then return end
if q and q.fill then
local fB=q.color==0
for bq=m,m+fm-1 do eC(bq,h,h+r-1,fB)end
else
eC(m,h,h+r-1);eC(m+fm-1,h,h+r-1)for bq=m+1,m+fm-2 do jl(h,bq);jl(h+r-1,bq)end
end
end
function o.polyline(B,f)local dy=o.y0
local a1,de=f[1],f[2]
if math.type(a1)~='integer'then a1=a6(a1)end
if math.type(de)~='integer'then de=a6(de)end
de=de-dy
for g=3,#f-1,2 do
local aY,aA=f[g],f[g+1]if math.type(aY)~='integer'then aY=a6(aY)end
if math.type(aA)~='integer'then aA=a6(aA)end
aA=aA-dy
aF(a1,de,aY,aA)
a1,de=aY,aA
end
end
function o.line(B,i,e,Ey,v)aF(a6(i),a6(e)-o.y0,a6(Ey),a6(v)-o.y0)end
return o
end
zOo[31]=function(w)return string.char(w&255,(w>>8)&255,(w>>16)&255,(w>>24)&255)end
zOo[32]=function(w)return string.char(w&255,(w>>8)&255)end
zOo[33]=function(o)
local dS,b=o.bits,o.h
local bO,wg,G6={},table.unpack,string.pack
for m=b-1,0,-1 do
local i=m*hA+1
if td~=-1 then for j=i,i+hA-1 do dS[j]=dS[j]&td end end
bO[#bO+1]=G6(nm,wg(dS,i,i+hA-1))end
a.room()local iI=table.concat(bO)
bO=nil
local dp=14+40+8
return'BM'..iT(dp+#iI)..iT(0)..iT(dp)..iT(40)..iT(J)..iT(b)..zG(1)..zG(1)..iT(0)..iT(#iI)..iT(2835)..iT(2835)..iT(2)..iT(2)..'\255\255\255\0'..'\0\0\0\0'..iI
end
zOo[34]=function(o)return aM.decode(aM.bmp(o))end
zOo[35]=function(fG)if type(fG)~='string'then pcall(function()if fG.release then fG:release()end end)end
end
zOo[36]=function(l)local U,fG=pcall(function()return ctx.image:decode(l)end)if U and fG then return fG end
aM.broken=true
if a.Log and a.Log.note then a.Log.note('map: no picture from ctx.image:decode: '..tostring(fG))end
end
end
do
local a,aT,c2,d,rH,s,ui=Sim.coldEnv[4415]()
zOo[38]=function()local b=a.st.hero
local e={{'h',d(-5822)},{'r',d(-13160),a.money(aT.quote())},{'s',d(-13161)}}
if b.billed then e[#e+1]={'s',a.F(d(-13162),a.money(b.spent),b.skipped)}end
for j,t in ipairs(rH)do
local k=b.living and b.living[j]or 0
local aX=k==0 and d(-13163)or(k==1 and'+'or'++')..' '..a.money(c2(j,k))
e[#e+1]={'b',a.T(t[1])..' · '..aX,function()b.living=b.living or{};b.living[j]=(k+1)%3
end,a.T(t[3]),k==0 and not ui(b,j)and(j==6 and d(-13164)or d(-13165))or nil}
end
e[#e+1]={'b',d(-13166),function()b.living=nil;b.unpaidLiving=nil;a.save()end}e[#e+1]={'b',d(-1035),function()a.save();s.back()end}return e
end
end
do
local AG,AZ,Co,DX,E,EG,G,I,M,S,X,a,a8,aK,ab,ah,au,cE,d,dX,gE,iZ,jX,k_,mW,nA,ni,ol,pB,s,y,yL,yO,yh,zZz=Sim.coldEnv[4387]()
zOo[39]=function(i)local b,c=S(),E.town()local Q,an=i.k,i.c
local aU=an*ni[Q][i.d]//100
local k,n,du=an-aU,ol(Q,i.d,i.y),nA[Q][i.y]local r=Co(k,n,du)
local gh=#ni[Q]==1
local e={{'h',G(aK[Q])},{'r',gh and d(-6102)or d(-953),au(an)}}if not gh then
e[#e+1]={'t',d(-6103)}local u={'g'}for v,w in ipairs(ni[Q])do u[#u+1]={w..'%',function()i.d=v end,i.d==v}end
e[#e+1]=u
end
e[#e+1]={'t',d(-6104)}local u={'g'}for m,w in ipairs(nA[Q])do u[#u+1]={ah(d(-6105),w),function()i.y=m end,i.y==m}end
e[#e+1]=u
if not gh then e[#e+1]={'r',d(-6106),au(aU)}end
e[#e+1]={'r',d(-6107),au(k)}
e[#e+1]={'r',d(-6108),dX(n)..d(-6109)}e[#e+1]={'r',d(-6110),au(r)..d(-825)}e[#e+1]={'r',d(-6111),au(aU+r*du*48)}local am=AZ(Q,b,c,r,an)e[#e+1]={'t',am and d(-6112)..am or d(-6113)}
e[#e+1]={'s',d(-6114)}
e[#e+1]={'b',d(-6115),function()if I.credit(Q,an,i.fn,i.key,i.d,i.y)then s.back();if i.after then i.after()end;a.note(ah(d(-6116),au(r)))end
end,nil,am or b.cash<aU and ah(d(-6117),au(aU))or nil}return e
end
zOo[56]=function(j)local c,b=E.town(),S()local p=j and iZ(c,j)if not p then return{{'h',d(-6120)},{'t',d(-6121)}}end
local v,z=p.d,c.id
local e={{'h',ab.name(p)}}
yL(e,p,d(-6122)..a.lower(G(p.k.name)),G(jX:get('temper')[p.tm]),yO(z))e[#e+1]={'t',G(jX:get('hi')[p.tm])}e[#e+1]={'t',v.a and d(-6123)..au(v.a)or p.ad and d(-6124)..au(y.price(c,j))
or v.f and d(-6125)or(v.m or 0)>0 and d(-6126)or d(-6127)}if not v.a then
e[#e+1]={'s',d(-6128)..a8(yh(p))..d(-6129)..a8(AG(p))..'.'}
e[#e+1]={'s',k_(p)}end
if v.a or p.ad then
local aI=p.k.cap>0 and p.k.cap<=8 and y.numOf(c.plots[j])==0 and y.isOpen(c,j)and'buy_home'or'buy'local an=y.price(c,j)e[#e+1]=DX(aI,j,d(-6130),au(an),s.back)
local aN=I.creditRow(aI=='buy_home'and'h'or'b',an,function()return X.run(X.by[aI],nil,j)and true or false end,p.key,s.back)aN[5]=aN[5]or X.can(X.by[aI],nil,j)and d(-6131)or nil
e[#e+1]=aN
end
if not v.a then
e[#e+1]={'b',d(-6132),function()zZz.N1=M(b.cash,pB(p)*4//5)//100;s.go('bid',j)end}e[#e+1]={'b',d(-6133),function()EG(p)end}end
e[#e+1]={'b',d(-6134),function()
if cE(p)or not gE(30)then return end
E.fx({mood=2})local aB=ab.chance(c,j,30)a.note(d(-6135)..(aB and' '..ah(d(-469),ab.name(aB))or''))
end}if not v.a then e[#e+1]={'b',d(-6136),function()mW(p)end}end
return e
end
end
do
local d,dA=Sim.coldEnv[4368]()
zOo[42]=function()local e={{'h',d(-789)},{'t',d(-790)}}
for L in dA.text():gmatch('[^\n]+')do e[#e+1]={'s',L}end
return e
end
end
do
local E,G,a,ab,ak,c1,cX,d,dv,gl,kk,l_,nk,rN,s,sI,um,vd,y=Sim.coldEnv[4397]()
zOo[43]=function()local q=a.st
local cP=q and q.hero and not q.hero.dead
return{{'h',d(-10064)},{'b',d(-10038),cX('slots')},
{'b',d(-10065),rN(1)},{'b',d(-10061),cX('help')},{'b',d(-10066),function()a.setLang(not a.ru)end},{'b',d(-789),cX('log')},
{'b',d(-10067),cX('creator')},{'b',d(-10068),function()if not cP or a.save()then s.home('start')end end},{'b',d(-10069),function()if cP and not a.save()then return end
a.note(d(-10070))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-10071)..q.seed or'')..' · '..a.memKB()..' KB'}}end
zOo[48]=function()local q=a.st
local b=q and q.hero
local v=b and b.dead
if not v then return{}end
return{{'img',684,function(u,B,m)local H,xp=dv(),a.Ties
local D,c,c9,k=ak:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,m,d(-9997),28,true)u:line(10,m+36,470,m+36);u:line(10,m+39,470,m+39);u:line(10,m+65,470,m+65);u:line(10,m+572,470,m+572)
s.mid(0,480,m+43,y.name(c)..' · '..c9..d(-9998),16)local l=G(D[(c9+v.age)%2+1])s.mid(0,480,m+74,l,s.width(l,26)<=440 and 26 or 20,true)local bJ=m+114
u:rect(14,bJ,152,166);u:rect(17,bJ+3,146,160)a.Face.hero(u,20,bJ+5,1.38)
s.bold(180,bJ,c1(E.name(),22,284),22)s.text(180,bJ+30,(c9-v.age)..' — '..c9,19)l_(um(v.cause,y.pair(c),vd(c),v.age)..'.',180,bJ+58,284,18,3)s.text(180,bJ+134,d(-9999)..(v.came or 1)..d(-10000),18)
bJ=l_(G(D[3]),16,bJ+176,448,18,3)+4
local U,i,e=pcall(xp and xp.words)if not(U and type(i)=='table')then
for B,f in ipairs(b.pp)do if not f.kin and not f.mate and f.rel>=60 and(not e or f.rel>e.rel)then e=f end end
i=e and d(-10001)..ab.name(e)..'.'
e=nil
end
for B,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bJ=l_(G(p),16,bJ,448,18,3)+4 end
for B,t in ipairs(kk(4))do
if bJ<m+500 then s.bold(16,bJ,t[1]..'',16);bJ=l_(a.L(t[2],t[3]),74,bJ,390,16,2)+3 end
end
local az,iY={},0
for B,f in ipairs(b.pp)do iY=iY+(f.lent or 0)end
if iY>0 then az[1]=d(-10002)..a.money(iY)end
for B,a_ in ipairs(nk.left)do az[#az+1]=a_()end
if az[1]and bJ<m+520 then l_(d(-10003)..table.concat(az,', ')..'.',16,bJ+2,448,17,2)end
s.bold(16,m+582,c1(sI(k),20,350),20);s.bold(376,m+578,k..'/100',28)
for j=0,4 do gl(u,34+j*40,m+636,15,k>=10+j*18)end
if H.dk then s.text(230,m+626,c1(G(ak:get(22)[H.dk][2])..(H.ds==2 and d(-10004)or d(-10005)),17,236),17)end
end}}end
end
do
local Gw,a,d,of,s=Sim.coldEnv[4426]()
zOo[44]=function()local e,q=Gw(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-15786),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()
end,a.T(of[q.detail or 2])})end
return e
end
end
do
local Ba,CE,Cb,E,M,P,S,W,a,ag,br,d,fh,fi,gE,hZ,i9,j6,jE,lb,ns,ox,s,sn,u_,uq,x4,y,yb,zZz=Sim.coldEnv[4389]()
zOo[49]=function()Cb('office')local q,b,o=a.st,S(),fh()local Y=o.of
local c=Y and q.towns[Y.c]if not Y or b.town~=Y.c then return{{'h',d(-7267)},{'t',d(-7268)}}end
local e={{'h',d(-7269)..y.name(c)},{'s',a.F(d(-7270),a.money(c.gov),Y.appr)},i9({d(-7271),d(-7272),d(-770),d(-963)})}
if zZz.cj2==1 then
local N=0
for B,dW in ipairs(ns)do
local mM,an=Y.b[dW[1]]or 100,u_(c,Y,dW)N=N+an
if uq(c,dW)then
e[#e+1]={'slide',a.T(dW[2])..' · '..a.money(an),mM//5+1,31,function(w)w=(w-1)*5
if w==mM then return end
Y.b[dW[1]]=w
if w<mM then Y.appr=P(0,Y.appr-((mM-w)*2+24)//25)end
y.touch(c)end,mM..'%','0%','150%'}else e[#e+1]={'r',a.T(dW[2]),d(-7273)}end
end
e[#e+1]={'slide',d(-7274),Y.tax-3,17,function(w)w=w+3
if w==Y.tax then return end
if Y.tday==q.day then a.note(d(-7275));return end
local v=w-Y.tax
Y.tax,Y.tday=w,q.day
Y.appr=W(Y.appr-(v>0 and v*2 or v),0,100)a.note(a.F(d(-7276),w,Y.appr))end,Y.tax..'%','4%','20%'}if a.Towns and a.Towns.ntax then e[#e+1]={'s',a.F(d(-7277),a.Towns.ntax(c))}end
local BM=a.Towns and a.Towns.taxes and a.Towns.taxes(c,Y.tax)or lb(c)*Y.tax//10
e[#e+1]={'s',a.F(d(-7278),a.money(BM),a.money(N),a.money(BM-N))}
if a.Towns then a.Towns.ledger(e,c)end
local kl=x4(c,Y)e[#e+1]={'s',a.F(d(-7279),kl)}
elseif zZz.cj2==2 then
for Q,g in ipairs(ag.list)do
if g.pub and g.from<=a.year()and g.pop<=y.pop(c)*2 and g.need==nil then
local cL,an=y.count(c,g.id),y.cost(c,g)e[#e+1]={'b',a.T(g.name),function()s.go('project',{t=c.id,kinds={g.id},who='gov'})end,(cL>0 and d(-7280)..cL..' · 'or'')..a.money(an),c.gov<an and d(-7281)or nil}
end
end
local dh,ou=0,{}for j,f in ipairs(c.plots)do
if f&63==0 then dh=dh+1
elseif y.ownerOf(f)==0 and y.stageOf(f)~=1 and(y.condOf(f)==0 or y.stageOf(f)==2)and not(a.Hall and a.Hall.razing(c,j))then ou[#ou+1]=j end
end
e[#e+1]={'h',d(-7282)}
e[#e+1]={'s',a.F(d(-7283),dh)}
for B,j in ipairs(ou)do
local g,f=y.at(c,j)local N=y.price(c,j)e[#e+1]={'b',a.T(g.name)..(y.condOf(f)==0 and d(-7284)or d(-7285)),function()s.ask(d(-7286),a.T(g.name)..' · '..a.money(N)..d(-7287),d(-6033),function()
if c.gov<N then return d(-7288)end
a.pay({c.id,'gov'},{c.id,'folk'},N,'land')c.plots[j]=c.plots[j]&~(3<<16)|1<<16
y.touch(c)return d(-7289)
end)end,a.money(N),c.gov<N and d(-7288)or nil}end
e[#e+1]={'s',d(-7290)}
for B,v in ipairs(CE)do
local an=br(c,v[3])local i=Y.acts and Y.acts[v[1]]e[#e+1]={'b',a.T(v[2]),function()Y.acts=Y.acts or{}Y.acts[v[1]]={M(4,(i and i[1]or 0)+2),24}a.pay({c.id,'gov'},{c.id,'folk'},an,'works')Y.appr=W(Y.appr+(v[1]=='safe'and-2 or 4),0,100)
y.touch(c)a.note(a.T(v[2])..' '..jE(c)[v[1]]..'/10 · -'..a.money(an)..d(-7291))end,a.money(an),c.gov<an and d(-7281)or i and i[2]>22 and d(-7292)or nil}
end
e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7293),s.link('city')}}elseif zZz.cj2==3 then
e[#e+1]={'bar',d(-7210),Y.appr}e[#e+1]={'s',a.F(d(-7294),Y.left,a.money(sn(c)),Y.terms+1)}
e[#e+1]={'b',d(-7295),function()gE(180);Y.meet=q.day;Y.appr=M(100,Y.appr+4);E.fx({mood=-2})a.note(d(-7296))
end,d(-7297),Y.meet and q.day-Y.meet<7 and d(-7298)or ox(180)}e[#e+1]={'b',d(-7299),function()gE(120);Y.grant=q.day
if a.rnd(100)>45+E.q(5)*6 then a.note(d(-7300));return end
local k=br(c,120+fi(c)*110)a.pay('world',{c.id,'gov'},k,'grant')a.note(a.F(d(-7301),a.money(k)))
end,d(-7302),Y.grant and q.day-Y.grant<84 and a.F(d(-7303),84-q.day+Y.grant)or ox(120)}e[#e+1]={'b',Y.debt>0 and d(-7304)..a.money(Y.debt)or d(-7305)..a.money(br(c,600)),function()
Y.debt,Y.dw=br(c,690),br(c,24)a.pay('world',{c.id,'gov'},br(c,600),'loan')a.note(a.F(d(-7306),a.money(Y.dw)))end,nil,Y.debt>0 and a.F(d(-7307),a.money(Y.dw or 0))or nil}
e[#e+1]={'g',{d(-7308),function()zZz.gV0=0;s.go('cvsum','steal')end},{d(-7309),s.link('flee')},{d(-7249),function()zZz.gV0=0;s.go('cvsum','gift')end},{d(-7251),s.link('stance')},
{d(-7310),function()hZ(d(-7311),d(-7312),d(-7313),function()j6({'1oI','1oI'});s.home('hero')end)end},
{d(-7250),s.link('great')}}e[#e+1]={'s',d(-7315)}else
Ba(e,c)
local r,t=y.labour(c)e[#e+1]={'r',d(-966),tostring(y.pop(c))}e[#e+1]={'r',d(-7316),tostring(r-t)}e[#e+1]={'r',d(-7317),tostring(y.scan(c).shops)}yb(e,c)e[#e+1]={'g',{d(-7201),function()s.home('place')end},{d(-7318),s.link('city')}}
end
return e
end
end
do
local a,d,s,vk=Sim.coldEnv[4393]()
zOo[50]=function()local e=vk()local Y=a.st.civ and a.st.civ.of
if Y and a.st.hero.town==Y.c then table.insert(e,4,{'b',d(-8660),s.link('rules')})end
return e
end
end
do
local a,vk=Sim.coldEnv[4402]()
zOo[51]=function()local e=vk()local Y=a.st.civ and a.st.civ.of
return e
end
end
do
local G,P,Z,a,a3,ak,cV,d,dv,hY,hZ,x0=Sim.coldEnv[4398]()
zOo[52]=function(r)return P(a.Body.craft(r.c[1]),a.Body.craft(r.c[2])*8//10)end
zOo[53]=function(cK)local D=dv().o
if cK then local r=ak:get(42+cK);return hZ(G(r.t)..'?',G(r.x),d(-10681),9,cK)end
local e={{'h',d(-10682)}}if not D.k then
e[2]={'s',d(-10683)}e[3]={'t',d(-10684)}
for j=1,6 do
local r=ak:get(42+j)local k=hY(r)local yg=G(r.cn[1])..d(-10685)..G(r.cn[2])..': '..k..' / 35'e[#e+1]={'b',G(r.t),cV(14,'opus',j),nil,k<35 and yg or nil}e[#e+1]={'s',G(r.x)..(k<35 and''or' ('..yg..')')}end
return e
end
local r=ak:get(42+D.k)
local q,rq,eh=D.st,D.fin,7-Z()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(u,h,m)for j=1,5 do x0(u,h,m+(j-1)*28,rq or j<q,G(r.s[j]),j==q and not rq)end end}if rq then
e[5]={'t',G(r.r[rq])..((D.left or 0)>0 and d(-10686)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-10687),cV(7)}return e
end
e[5]={'bar',d(-5703),P(0,D.pr)}if D.turn then e[6]={'t',d(-10688)}elseif eh>0 then e[6]={'s',d(-10689)..eh}
else
e[6]={'b',d(-10690),cV(11,1)}e[7]={'s',d(-10691)}e[8]={'b',d(-10692),cV(11,2)}e[9]={'s',d(-10693)}
e[10]={'b',d(-10694),cV(11,3),a.money(a3(2,6,400))}e[11]={'s',d(-10695)}end
e[#e+1]={'b',D.auto and d(-10678)or d(-10679),cV(8,D)}
return e
end
end
do
local G,M,V,W,a,bL,cF,d,f1,s=Sim.coldEnv[4377]()
zOo[54]=function()return{{'img',10,function(u)s.bold(16,12,d(-987),24)if bL.lived()>0 then local l=a.F(d(-1571),bL.lived(),#f1-1);s.text(464-s.width(l,17),18,l,17)end
u:line(0,50,480,50);u:line(0,51,480,51)s.text(16,62,d(-1572),18)local oi=7
local hP=(#f1+oi-1)//oi
V.opage=W(V.opage or 1,1,hP)local i=(V.opage-1)*oi+1
for g=i,M(#f1,i+oi-1)do
local D=f1[g]local m=92+(g-i)*80
local bz=V.origin==g
s.round(8,m,464,74);s.hit(8,m,464,74,function()V.origin=g end)if bz then u:rect(11,m+3,458,68);u:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(bz and 36 or 20,m+8,s.clip(g>1 and g-1 ..'. '..G(D.t)or G(D.t),21,bz and 396 or 412),21)
if bL.lived(D.story)then for v=0,2 do u:polyline({440,m+20+v,446,m+27+v,458,m+12+v})end end
s.text(20,m+42,s.clip(cF(G(D.d)),17,440),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-785),20)s.hit(8,662,150,48,function()V.opage=(V.opage-2)%hP+1 end)
s.mid(0,480,674,V.opage..' / '..hP,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-786),20)s.hit(322,662,150,48,function()V.opage=V.opage%hP+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1573),function()a.begin(V.year,nil,V.p,V.origin,V.code,V.nations)end,true)end}}end
end
do
local a,aZ,d,s=Sim.coldEnv[4427]()
zOo[55]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-13029)}}local function aN(aa,dr,uQ)e[#e+1]={'b',aa,s.link(dr),uQ}end
if b.ill or b.inj or b.health<40 then aN(d(-15829),'clinic')end
if(b.burnout or 0)>=60 then aN(d(-15830),'week_plan')end
if b.stock<3 then e[#e+1]=s.action('buy_food',nil,nil,d(-15831))end
if not b.home then aN(d(-15832),'home')end
if(b.stress or 0)>=60 then aN(d(-15833),'schedule')end
if q.story and q.story.pend and not q.story.off then aN(d(-15834),'story')end
if q.wk and(q.wk.rem or 0)>0 then aN(d(-15835),'week_plan',q.wk.rem..d(-1558))end
local cx,cI=a.Money.service(4)if cI>0 then aN(d(-15836),'bank')end
local ch
for B,D in ipairs(b.prom or{})do ch=math.min(ch or D.due,D.due)end
aN(d(-13518),'duties',ch and math.max(0,ch-q.day)..d(-1558)or nil)
aN(d(-13070),'budget',a.Funds.signed(a.Funds.forecast(4).net-cx))if aZ.town().scarcity then e[#e+1]={'s',d(-15837)..aZ.town().scarcity..'%'}end
aN(d(-15838),'tree')aN(d(-15839),'stops')aN(d(-15840),'performance')e[#e+1]={'t',d(-15841)}for B,n in ipairs(b.reviews or{})do
e[#e+1]={'r',d(-15842)..' '..(n[1]+1)..'–'..(n[1]+n[2]),a.Funds.signed(n[3])}e[#e+1]={'s',a.F(d(-15843),n[4],n[5],n[6],n[7])}end
return e
end
end
Sim.ov=zOo error('',0)
