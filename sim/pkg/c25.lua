local zOo={}
do
local E,M,N,R,S,a,aK,cV,d,d5,ed,uQ=Sim.coldEnv[6430]()
zOo[1]=function(w)local c7,aB=ed()if not c7 then return 0 end
local j=M(S().cash,N(2*R,aB*w//100))if j>0 then a.pay('hero',c7,j,'fine')end
return j
end
zOo[2]=function(i)a.pay('hero','world',25*R,'scene')if d5(42+E.q(4)*8)then
a.pay('world','hero',160*R,'scene')return aK(d(-3588),i)..'\n'..uQ({fame=5},i)
end
return d(-3589)end
zOo[3]=function()a.pay('hero','world',2*R,'scene')local n=a.rnd(1000)local j=n<=2 and 1000 or n<=30 and 60 or n<=180 and 5 or 0
if j>0 then a.pay('world','hero',j*R,'scene')end
return j==0 and d(-3590)or j>=1000 and d(-3591)..' (+'..a.money(j*R)..')'or d(-3592)..a.money(j*R)..'.'
end
zOo[4]=function(i)return cV({cash=3+S().skill//5+a.rnd(4),energy=-16,fame=3},i,d(-3593))end
end
do
local AL,C_,Cw,Do,E,Fr,G,I9,JE,M,N,R,S,X,Z,_,a,aK,aS,ag,ah,ak,bM,bW,c4,c5,cG,d,dW,dn,eU,f2,f8,fR,fb,gJ,gK,gU,gp,hS,hi,hp,iU,iX,jF,lV,ld,md,mt,o7,oN,pJ,pZ,po,pt,q4,r5,rZ,rp,s,s7,sN,tp,vf,vi,vu,wJ,wP,y,yJ,yT,yg,zq,zz,zZz=Sim.coldEnv[6431]()
zOo[5]=function(g)return(a.st.day-g.b)//336 end
zOo[6]=function(f)return _.first(_.name(f))end
zOo[7]=function(g)fR.f,fR.n=g.f,g.n;return bM(fR)end
zOo[8]=function(g)fR.f,fR.n=g.f,g.n;return(_.pairs(fR))end
zOo[9]=function(j)return(j>0 and'+'or'')..j end
zOo[10]=function(c,n)
local P={}for k=1,#c.plots do if y.isOpen(c,k)and y.at(c,k).jobs>0 then P[#P+1]=k end end
return#P>0 and P[n%#P+1]or 0
end
zOo[11]=function(c,fY)local bk=a.Towns
if not(bk and bk.ntax)then return fY end
return fY-fY*bk.tax(c)//100-(bk.stateAcc(c)and fY*bk.ntax(c)//100 or 0)
end
zOo[12]=function(c,bt,fY)if fY<=0 or not y.isOpen(c,bt)then return 0 end
local bz=y.at(c,bt).pub and'gov'or'biz'if c[bz]<fY then return 0 end
a.pay({c.id,bz},'hero',fY,'family')local bk=a.Towns
if bk and bk.ntax then
a.pay('hero',{c.id,'gov'},fY*bk.tax(c)//100,'tax')
local gh=bk.stateAcc(c)if gh then a.pay('hero',gh,fY*bk.ntax(c)//100,'state')end
end
return vu(c,fY)end
zOo[13]=function(b,g)local i=eU(g)if g.away or i<16 or g.sch or(g.edu or 1)>=3 and i<=21 then g.work=nil;return 0 end
local c=a.st.towns[b.home and b.home.town or b.town]
if not(g.work and g.wt==c.id and y.isOpen(c,g.work))then g.work,g.wt=s7(c,g.b+a.st.day//336),c.id end
if g.work==0 then g.work=nil;return 0 end
return y.wage(c,ag.tier[(g.lv or 0)>=50 and 2 or 1].pay)end
zOo[14]=function(j)if S().cash<j then return a.F(d(-256),a.money(j))end end
zOo[15]=function(j,aI,fF)local am=dW(j)if am then a.note(am);return false end
a.pay('hero',{aI or S().town,fF and'gov'or'biz'},j,'family')return true
end
zOo[16]=function(j)local c=E.town()a.pay(c.folk>=j and{c.id,'folk'}or'world','hero',j,'family')
end
zOo[17]=function(aG)local q=a.st
if E.held()then return E.held()end
if q.min+aG>a.DAY then return d(-466)end
end
zOo[18]=function(f)if not f.look then f.look=a.Face.random(f.f and 2 or 1,(f.n or 1)*977+(f.s or 1)*131+(f.f and 7 or 0))end
return f.look
end
zOo[19]=function(g)if not g.look then
local b,mr=S(),a.Face
local co=g.n*131+g.b%9973+(g.f and 7 or 0)local o=mr.parse(mr.random(g.f and 2 or 1,co))if not g.ad then
local i=mr.parse(b.look or mr.random(b.sex,5+(b.n or 1)))local p=gp()local e=p and mr.parse(vf(p))or mr.parse(mr.random(g.f and 2 or 1,co+5))
for B,C in ipairs{1,3,4,5,6,7,11}do o[C]=a.hash(co,60+C)%2==0 and i[C]or e[C]end
end
o[8],o[10]=1,1
g.look=table.concat(o,'.')end
return g.look
end
zOo[20]=function(f)local F={}for C=1,6 do F[C]=2+a.hash(f.n or 1,f.s or 1,C,5)%5 end
return F
end
zOo[21]=function(g)if not g.st then
local i=S().stats or{}
local p=not g.ad and gp()local e=p and vi(p)local co=g.n*31+g.b%997
g.st={}for C=1,6 do
local ce=g.ad and 2+a.hash(co,C,4)%5 or i[C]or 4
local lj=e and e[C]or 2+a.hash(co,C,3)%5
g.st[C]=Z((ce+lj+1)//2+a.hash(co,C,7)%3-1,1,7)end
g.ch=a.hash(co,11)%6+1
end
g.up=g.up or{0,0,0,0,0,0}return g
end
zOo[22]=function(g,C)c4(g);if g.st[C]<7 and g.up[C]<2 then g.st[C],g.up[C]=g.st[C]+1,g.up[C]+1;return true end end
zOo[23]=function(i)local x=a.st.fam;return x and(i.g and x.gk and x.gk[i.g]or x.kids[i.k or 0])end
zOo[24]=function(i,j)local g=f2(i);if g then g.bond=Z(g.bond+j,0,100)end end
zOo[25]=function(C,aN)return a.rnd(100)<=aN+30+E.q(C)*8 end
zOo[26]=function(i)if i.g then local t=(ah().gk or{})[i.g];return t and gU(t)or''end
if i.who then return bM(i.who)end
if i.k then local g=f2(i);return g and gU(g)or''end
if i.nm then fR.f,fR.n=i.f,i.nm;return bM(fR)end
if i.kin then return i.kin==1 and d(-3602)or d(-2780)end
if i.p then local p=gp();return p and bM(p)or''end
return''end
zOo[27]=function(h)return(tostring(h or''):gsub('%%','%%%%'))end
zOo[28]=function(w,i)local l=type(w)=='table'and cG(G(w))or w
local j=jF(i)local dJ,bz=po(j,i.f)local c=a.st.towns[i.c or S().town]l=l:gsub('{n}',md(j)):gsub('{g}',md(dJ)):gsub('{v}',md(bz)):gsub('{c}',c and md(y.name(c))or'?')
:gsub('{m}',md(i.v and a.money(i.v)or i.m))if i.r then local g=ah().kids[i.r];l=l:gsub('{r}',md(g and gU(g)or''))end
if i.kin and(a.ru or a.lang=='pl'or a.lang=='vi')then
for B,g in ipairs(a.lang=='vi'and{'Bố','Mẹ'}or a.ru and{'Отец','Мама','Отца','Маму','Мамы'}or{'Ojciec','Ojca','Mama','Mamę','Mamy'})do l=l:gsub('([%a\128-\255,] )'..g..'%f[^%w\128-\255]',function(e)return e..a.lower(g)end)end
end
l=l:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(l:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))end
zOo[29]=function(as,i,et)local b=S()if as.cash and as.cash<0 and not gJ(-as.cash*R,i.c)then return false end
if as.cash and as.cash>0 then iU(as.cash*R)end
a.Self.apply(as,{as={cash='_',craft='_'}})if as.love then
local p=gp()if p then p.love=Z(p.love+as.love,0,100);et[#et+1]=d(-3603)..oN(as.love)..'.'end
end
local g=f2(i)if g then
if as.bond then g.bond=Z(g.bond+as.bond,0,100);et[#et+1]=gU(g)..d(-3604)..oN(as.bond)..'.'end
if as.lv then g.lv=M(60,(g.lv or 0)+as.lv)end
if as.kidedu then g.edu=N(g.edu or 1,as.kidedu)end
if as.away then g.away,g.sch,g.tut=true,nil,nil end
end
if as.craft and b.skill<60 then b.skill=M(60,b.skill+as.craft[2])end
return true
end
zOo[30]=function(cE,i)local o=cE.cost;if type(o)=='function'then o=o(i)end;return o end
zOo[31]=function(z,c,h,ov,v)v=v or{}local D={}for k,cE in ipairs(ov)do
local iQ,cd,js=cE[2],cE[3],cE[4]if type(cd)=='table'and cd[1]==nil then js,cd=cd,nil end
if type(iQ)=='table'and iQ[1]~=nil then cd,iQ=iQ,nil end
D[k]={function(i)
local l=type(cE[1])=='function'and cE[1](i)or aK(cE[1],i)local o=cE.shown and lV(cE,i)return o and l..' · '..a.money(o)or l
end,function(i)local b,et=S(),{}local o=lV(cE,i)if o and not gJ(o,i.c,cE.gov)then return false end
local F
if type(iQ)=='function'then
F=iQ(b,i,et)if F==false then return false end
elseif iQ and not dn(iQ,i,et)then return false end
if js then dn(js,i,et)end
F=F or cd
local l=F and aK(F,i)or''if#et>0 then l=l..' '..table.concat(et,' ')end
if not v.quiet and not G(c):find('{',1,true)then a.news({'{1}.','{1}.'},0,c)end
return l
end,can=function(i)local o=lV(cE,i)or type(iQ)=='table'and iQ.cash and iQ.cash<0 and-iQ.cash*R
return cE.can and cE.can(i)or o and dW(o)or nil
end}end
return{t=function(i)return aK(c,i)end,x=function(i)return aK(a.vary('f_'..z,h,i),i)end,o=D,who=v.who}
end
zOo[32]=function(f,L)if zZz.yN1~=f then zZz.yN1,zZz.yH0=f,rp(f[2],f[1]())end
return zZz.yH0[L]end
zOo[33]=function(z,i)
for B,u in ipairs(a.st.scenes or{})do if u.id==z and(not i or u.a.k==i.k and u.a.kin==i.kin)then return true end end
end
zOo[34]=function(z,i)z='f_'..z
if JE(z,i)then return false end
return ak.push(z,i)end
zOo[35]=function(i)local g,b=f2(i),S()return g and{look=pZ(g),age=eU(g),f=g.f,n=g.n,s=b.s or b.fam or 1}end
zOo[36]=function(bQ)local q,x,p=a.st,ah(),gp()if not p then return end
a.news(bQ,0,_.pairs(p))
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
p.ex=true
p.rel=M(p.rel,25)x.m,x.want=nil,nil
if p.f then x.due=nil end
local cC=q.scenes
if cC then for k=#cC,2,-1 do if cC[k].a.p then table.remove(cC,k)end end end
end
zOo[37]=function(f)return 40+f.rel//2+E.q(5)*6-((S().traits or{}).scar and 8 or 0)end
zOo[38]=function(f)local a6=E.age()return not gp()and not(f.kin or f.sibling or f.wed)and f.rel>=45 and a6>=18 and f.age>=17 and math.abs(f.age-a6)<=20
end
zOo[39]=function(f)local q,b=a.st,S()if not f8.canCourt(f)or not gJ(4*R)then return end
q.min=q.min+120
f.last=q.day
if a.rnd(100)>yJ(f)then
f.rel=Z(f.rel-4,0,100)E.fx({mood=-6})a.note(aK({'0uL','0uL'},{who=f,f=f.f}))
return
end
f.mate,f.love,f.seen=1,35,q.day
if f.rel<50 then f.rel=50 end
vf(f)ah().m=true
a.news({'0uM','0uM'},0,_.pairs(f))aS('love_first',{p=1,f=f.f})a.save()end
zOo[40]=function(e,f)
if f.mate then e[#e+1]={'b',d(-986),s.link('family')};return end
if not f8.canCourt(f)then return end
local b=S()local am=f.town~=b.town and d(-728)or f.last==a.st.day and d(-730)
or sN(120)or dW(4*R)local bc=yJ(f)e[#e+1]={'s',bc>=85 and d(-3607)or bc>=65 and d(-3608)
or d(-3609)}e[#e+1]={'b',d(-3610),function()Fr(f)end,a.span(120)..' · '..a.money(4*R),am or nil}
end
zOo[41]=function(du,aR)local x=ah()for k=0,11 do
local j,dh=(aR+k-1)%12+1,false
for B,g in ipairs(x.kids)do dh=dh or(g.n==j and(g.f and true or false)==(du and true or false))end
if not dh then return j end
end
return(aR-1)%12+1
end
zOo[42]=function(du,dB,j,EF)local q,x=a.st,ah()local g={n=j,f=du and true or false,b=q.day-dB*336,bond=dB>0 and 35 or 60,done=dB,edu=1,ad=EF or nil}x.kids[#x.kids+1]=g
x.due,x.want=nil,nil
pZ(g);c4(g)a.news({'0uR','0uR'},0,rZ(g))
a.Bio.mile('kid',rZ(g))return g
end
zOo[43]=function(i,e0)local f=ld(i.kin)if f then f.sick=a.rnd(100)>e0 or nil end
end
zOo[44]=function()if not y.has(E.town(),'medicine')then return d(-461)end
end
zOo[45]=function()return{'0uS','0uS'},{'0uT','0uT'},{
{{'0uU','0uU'},{love=8,mood=14,stress=-10},{'0uV','0uV'}},{{'0uW','0uW'},{love=12,stress=-6},{'0uX','0uX'}},
{{'0uY','0uY'},{love=10,mood=16},{'0uZ','0uZ'}}},mt end
zOo[46]=function(FV)return function(b,i,et)local p=gp()
if not p then return end
p.mate=3
a.Archive.keep(3,p)a.news({'0ua','0ua'},0,_.pairs(p))local bM,dc=_.pairs(p)a.Bio.mile('wed',dc and{bM[1]..' '..dc[1],bM[2]..' '..dc[2]}or bM)if FV then
for B,o in ipairs(b.pp)do if o.town==b.town and o~=p then o.rel=Z(o.rel+6,0,100)end end
dn({mood=25,stress=-20,fame=10,love=18},i,et)else dn({mood=18,stress=-12,love=14},i,et)end
end
end
zOo[47]=function()return{'0ub','0ub'},{'0uc','0uc'},{
{{'0ud','0ud'},C_(true),{'0ue','0ue'},cost=40*R},
{{'0uf','0uf'},C_(false),{'0ug','0ug'},cost=5*R,gov=true},
{{'0uh','0uh'},{love=-8},{'0ui','0ui'}}},{who=wJ,quiet=true}end
zOo[48]=function()return{'0uj','0uj'},{'0uk','0uk'},{
{{'0ul','0ul'},{love=7,stress=4,craft={11,1}},{'43S','43S'}},{{'0un','0un'},{cash=-10,love=10},{'0uo','0uo'}},
{{'0up','0up'},{love=-14,stress=-4,mood=-8},{'0uq','0uq'}}},mt end
zOo[49]=function()return{'0ur','0ur'},{'0us','0us'},{
{{'0ut','0ut'},{love=14,stress=-10,energy=10},{'0uu','0uu'}},{{'0uv','0uv'},{love=2,stress=3},{'0uw','0uw'}},
{{'0ux','0ux'},{love=-12,mood=-5},{'0uy','0uy'}}},mt end
zOo[50]=function()return{'0uz','0uz'},{'0u+','0u+'},{
{{'0u-','0u-'},{love=12},{'0v0','0v0'},cost=9*R,gov=true},{{'0v1','0v1'},{energy=-28,stress=8,love=15,craft={12,1}},{'0v2','0v2'}},
{{'0v3','0v3'},{love=-15,mood=-6},{'0v4','0v4'}}},mt end
zOo[51]=function()return{'0v5','0v5'},{'0v6','0v6'},{
{{'0v7','0v7'},function(b,i,et)a.pay('world','hero',26*R,'family');dn({love=4,stress=8},i,et)end,{'0v8','0v8'}},
{{'0v9','0v9'},{love=8,mood=6},{'0vA','0vA'}},{{'0vB','0vB'},function(b,i,et)a.pay('world','hero',14*R,'family');dn({love=-7},i,et)end,{'0vC','0vC'}}},mt end
zOo[52]=function()return{'0vD','0vD'},{'0vE','0vE'},{
{{'0vF','0vF'},{cash=-7,love=14,mood=10},{'0vG','0vG'}},{{'0vH','0vH'},{love=5,mood=4},{'0vI','0vI'}},
{{'0vJ','0vJ'},{love=-6,mood=3},{'0vK','0vK'}}},mt end
zOo[53]=function()return{'0vL','0vL'},{'0vM','0vM'},{
{{'0vN','0vN'},function(b,i)local p=gp()if p and a.rnd(100)<=60+E.q(5)*8 then p.love=32;p.seen=a.st.day;return{'0vO','0vO'}end
local l=aK({'0vP','0vP'},i)hS({'0vQ','0vQ'});E.fx({mood=-34})
return l
end},{{'0vR','0vR'},function(b,i)hS({'0vS','0vS'});E.fx({mood=-15})return{'0vT','0vT'}
end}},{who=wJ,quiet=true}end
zOo[54]=function()return{'0vU','0vU'},{'0vV','0vV'},{
{{'0vW','0vW'},{love=14,mood=22,stress=-8},{'0vX','0vX'}},{{'0vY','0vY'},{love=10,energy=-12,craft={4,4}},{'0vZ','0vZ'}},
{{'0va','0va'},{love=12,stress=-6},{'0vb','0vb'}}},mt end
zOo[55]=function(v)return{function(i)fR.f,fR.n=i.f,pJ(i.f,i.i+v);return bM(fR)end,function(b,i)
local g=q4(i.f,0,pJ(i.f,i.i+v))E.fx({mood=25})local p=gp()if p then p.love=Z(p.love+10,0,100)end
return d(-3686)..gU(g)..d(-3687)
end}end
zOo[56]=function()return{'0ve','0ve'},{'0vf','0vf'},
{yg(0),yg(3)},{quiet=true}end
zOo[57]=function()return{'0vg','0vg'},{'0vh','0vh'},{
{{'0vi','0vi'},function(b,i)local l=aK({'0vj','0vj'},i)
q4(i.f,i.m,i.nm,true);E.fx({mood=18})return l
end,cost=25*R,gov=true},{{'0vk','0vk'},{stress=5},{'0vl','0vl'}}},{quiet=true}end
zOo[58]=function()return{'0vm','0vm'},{'0vn','0vn'},{
{{'0vo','0vo'},{bond=8,mood=12},{'0vp','0vp'}},{{'0vq','0vq'},{bond=5,mood=12},{'0vr','0vr'}}},fb end
zOo[59]=function()return{'0vs','0vs'},{'0vt','0vt'},{
{{'0vu','0vu'},{bond=8,energy=-14},{'0vv','0vv'},cost=10*R,gov=true},{{'0vw','0vw'},{bond=8,stress=6},{'0vx','0vx'},cost=25,shown=true,can=AL},
{{'0vy','0vy'},{energy=-30,stress=14,bond=10},{'0vz','0vz'}}},fb end
zOo[60]=function()return{'0v+','0v+'},{'0v-','0v-'},{
{{'0w0','0w0'},{bond=10,energy=-8,kidedu=1},{'0w1','0w1'}},{{'0w2','0w2'},{bond=9,mood=8},{'0w3','0w3'}},
{{'0w4','0w4'},{bond=-5},{'0w5','0w5'}}},fb end
zOo[61]=function()return{'00m','00m'},{'0w6','0w6'},{
{{'0w7','0w7'},{cash=-8,bond=6,kidedu=2},{'0w8','0w8'}},
{{'0w9','0w9'},{energy=-16,bond=12,kidedu=2},{'0wA','0wA'}},{{'0wB','0wB'},{bond=-4,cash=4},{'0wC','0wC'}}},fb end
zOo[62]=function()return{'0wD','0wD'},{'0wE','0wE'},{
{{'0wF','0wF'},{bond=14,mood=10,cash=-3},{'0wG','0wG'}},{{'0wH','0wH'},{bond=2,energy=-5},{'0wI','0wI'}},
{{'0wJ','0wJ'},{bond=-14,stress=3},{'0wK','0wK'}}},fb end
zOo[63]=function()return{'0wL','0wL'},{'0wM','0wM'},{
{{'0wN','0wN'},{bond=12,energy=-14,fame=1},{'0wO','0wO'}},{{'0wP','0wP'},{cash=-4,bond=6},{'0wQ','0wQ'}},
{{'0wR','0wR'},{bond=-10,stress=4},{'0wS','0wS'}}},fb end
zOo[64]=function()return{'0wT','0wT'},{'0wU','0wU'},{
{{'0wV','0wV'},{bond=10,mood=8},{'0wW','0wW'}},{{'0wX','0wX'},{bond=4},{'0wY','0wY'}},
{{'0wZ','0wZ'},{bond=-12,craft={4,1}},{'0wa','0wa'}}},fb end
zOo[65]=function()return{'0wb','0wb'},{'0wc','0wc'},{
{{'0wd','0wd'},{cash=-45,bond=10,kidedu=3},{'0we','0we'}},{{'0wf','0wf'},function(b,i,et)
local g=f2(i)if g then g.lv=N(g.lv or 0,12,b.skill//2)end
dn({bond=12,energy=-8},i,et)end,{'0wg','0wg'}},{{'0wh','0wh'},{bond=8},{'0wi','0wi'}}},fb end
zOo[66]=function(j,as)return function(b,i,et)local g=f2(i)a.pay('hero','world',j,'family')if g then g.cash=(g.cash or 0)+j end
dn(as,i,et)end
end
zOo[67]=function()return{'0wj','0wj'},{'0wk','0wk'},{
{{'0wl','0wl'},Cw(30*R,{bond=14,away=1,mood=-4}),{'0wm','0wm'},can=function()return dW(30*R)end},
{{'0wn','0wn'},{bond=8,away=1,mood=-6},{'0wo','0wo'}},{{'0wp','0wp'},{bond=-2,mood=4},{'0wq','0wq'}}},fb end
zOo[68]=function()return{'0wr','0wr'},{'0ws','0ws'},{
{{'0wt','0wt'},{bond=8,stress=-8},{'0wu','0wu'}},{{'0wv','0wv'},Cw(10*R,{bond=7}),{'0ww','0ww'},can=function()return dW(10*R)end},
{{'0wx','0wx'},{bond=10,mood=14,energy=-5},{'0wy','0wy'}}},fb end
zOo[69]=function()return{'0wz','0wz'},{'0w+','0w+'},{
{{'0w-','0w-'},function(b,i,et)if not gJ(30*R)then return false end;f2(i).wed=a.st.day;dn({bond=12,mood=16},i,et)end,{'0x0','0x0'},can=function()return dW(30*R)end},
{{'0x1','0x1'},function(b,i,et)f2(i).wed=a.st.day;dn({bond=9,mood=14,fame=2},i,et)end,{'0x2','0x2'}},
{{'0x3','0x3'},function(b,i,et)f2(i).wed=a.st.day;dn({bond=-8,mood=4},i,et)end,{'0x4','0x4'}}},fb end
zOo[70]=function(v)return{function(i)fR.f,fR.n=i.f,pJ(i.f,i.i+v);return bM(fR)end,function(b,i)local x=ah()x.gk=x.gk or{}local t={n=pJ(i.f,i.i+v),f=i.f or nil,b=a.st.day,p=i.k,bond=50}x.gk[#x.gk+1]=t
local g=f2(i)if g then g.bond=Z(g.bond+6,0,100)end
E.fx({mood=24})a.Bio.mile('grand',rZ(t))return gU(t)..d(-3781)end}end
zOo[71]=function()return{'0x6','0x6'},{'0x7','0x7'},{zz(0),zz(4)},{quiet=true}end
zOo[72]=function()return{'0x8','0x8'},{'0x9','0x9'},{
{{'0xA','0xA'},{bond=10,mood=14},{'0xB','0xB'}},{{'0xC','0xC'},{bond=12,mood=16,energy=-6},{'0xD','0xD'}}},fb end
zOo[73]=function()return{'0v+','0v+'},{'0xE','0xE'},{
{{'0xF','0xF'},{bond=12,energy=-14,mood=10},{'0xG','0xG'}},
{{'0xH','0xH'},{bond=9,mood=12,energy=4},{'0xI','0xI'}}},fb end
zOo[74]=function()return{'0xJ','0xJ'},{'0xK','0xK'},{
{{'0xL','0xL'},{bond=16,mood=18,energy=-14},{'0xM','0xM'}},{{'0xN','0xN'},{bond=9,mood=10,energy=-12,lv=8},{'0xO','0xO'}},
{{'0xP','0xP'},{bond=-2,mood=3},{'0xQ','0xQ'}}},fb end
zOo[75]=function()return{'0xR','0xR'},{'0xS','0xS'},{
{{'0xT','0xT'},{cash=-4,bond=12,mood=8,energy=-8},{'0xU','0xU'}},
{{'0xV','0xV'},{bond=16,mood=10,fame=-2},{'0xW','0xW'}},
{{'0xX','0xX'},{bond=-10},{'0xY','0xY'}}},fb end
zOo[76]=function()return{'0xZ','0xZ'},{'0xa','0xa'},{
{{'0xb','0xb'},{bond=14,mood=8,stress=4},{'0xc','0xc'}},
{{'0xd','0xd'},{bond=10,mood=10},{'0xe','0xe'}},
{{'0xf','0xf'},{bond=-12},{'0xg','0xg'}}},fb end
zOo[77]=function()return{'0xh','0xh'},{'0xi','0xi'},{
{{'0xj','0xj'},{bond=16,mood=22},{'0xk','0xk'}},
{{'0xl','0xl'},{bond=12,mood=20,stress=-8},{'0xm','0xm'}}},fb end
zOo[78]=function()return{'0xn','0xn'},{'0xo','0xo'},{
{{'0xp','0xp'},{mood=24,stress=-12},{'0xq','0xq'}},{{'0xr','0xr'},{mood=18,bond=8},{'0xs','0xs'}}},fb end
zOo[79]=function(j)return function(b,i,et)local g=f2(i)local aD=g and M(g.cash or 0,j)or 0
if aD>0 then g.cash=g.cash-aD end
a.pay('world','hero',j,'family')end
end
zOo[80]=function()return{'0xt','0xt'},{'0xu','0xu'},{
{{'0xv','0xv'},zq(24*R),{'0xw','0xw'},{bond=4,mood=8}},{{'0xx','0xx'},zq(4*R),{'0xy','0xy'},{bond=9,mood=10}}},fb end
zOo[81]=function()return{'0xz','0xz'},{'0x+','0x+'},{
{{'0x-','0x-'},function(b,i)hi(i,92);E.fx({mood=4})end,{'0y0','0y0'},cost=20*R,gov=true},
{{'0y1','0y1'},function(b,i)hi(i,80)end,{'0y2','0y2'},cost=25,shown=true,can=AL},{{'0y3','0y3'},function(b,i)hi(i,55);E.fx({mood=-5})end,{'0y4','0y4'}}},tp end
zOo[82]=function()return{'0y5','0y5'},{'0y6','0y6'},{
{{'0y7','0y7'},{rations=2,mood=14,stress=-8},{'0y8','0y8'}},{{'0y9','0y9'},{rations=2,cash=-8,mood=16,stress=-10},{'0yA','0yA'}}},tp end
zOo[83]=function()return{'0yB','0yB'},{'0yC','0yC'},{
{{'0yD','0yD'},{cash=-12,mood=10},{'0yE','0yE'}},{{'0yF','0yF'},{energy=-5,stress=3},{'0yG','0yG'}}},tp end
zOo[84]=function()return{'0yH','0yH'},{'0yI','0yI'},{
{{'0yJ','0yJ'},{cash=-10,stress=6,mood=-14,energy=-10},{'0yK','0yK'}},
{{'0yL','0yL'},{mood=-16,stress=4},{'0yM','0yM'}}},{quiet=true}end
zOo[85]=function()return{'0yN','0yN'},{'0yO','0yO'},{
{{'0yP','0yP'},{},{'0yQ','0yQ'}},{{'0yR','0yR'},function(b,i)local ae=b.home
if not(ae and ae.own and ae.town==i.c)then return d(-3868)end
local l=X.by.sell_home.run(b,a.st.towns[ae.town])E.fx({mood=-8})return l..' '..d(-3869)
end}},{quiet=true}end
zOo[86]=function()return{'0yU','0yU'},{'0yV','0yV'},{
{{'0yW','0yW'},function(b,i)if gK(5,30)then bW(i,10);hp(f2(i),2);return{'0yX','0yX'}end
bW(i,-8);return{'0yY','0yY'}end},{{'0yZ','0yZ'},function(b,i)bW(i,3);hp(f2(i),5);return{'0ya','0ya'}end,cost=c5},
{{'0yb','0yb'},function(b,i)bW(i,-6);return{'0yc','0yc'}end,{mood=-6}}},fb end
zOo[87]=function()return{'0yd','0yd'},{'0ye','0ye'},{
{{'0yf','0yf'},function(b,i)local g=f2(i);g.sch=nil;bW(i,18);return{'0yg','0yg'}end,{mood=12}},
{{'0yh','0yh'},function(b,i)bW(i,-5);hp(f2(i),2);return{'0yi','0yi'}end,{stress=6}}},fb end
zOo[88]=function()return{'0yj','0yj'},{'0yk','0yk'},{
{{'0yl','0yl'},function(b,i)local g=c4(f2(i));local C=1
for k=2,6 do if g.st[k]>g.st[C]then C=k end end
hp(g,C);hp(g,C)return{'0ym','0ym'}
end,cost=c5},{{'0yn','0yn'},function(b,i)local g=c4(f2(i));local C=1
for k=2,6 do if g.st[k]>g.st[C]then C=k end end
hp(g,C);bW(i,6)return{'0yo','0yo'}
end,{energy=-16}},{{'0yp','0yp'},function(b,i)bW(i,3);return{'0yq','0yq'}end}},fb end
zOo[89]=function()return{'0yr','0yr'},{'0ys','0ys'},{
{{'0yt','0yt'},function(b,i)bW(i,12);hp(f2(i),1);return{'0yu','0yu'}end,{mood=10}},
{{'0yv','0yv'},function(b,i)bW(i,-6);hp(f2(i),5);return{'0yw','0yw'}end,{fame=3}}},fb end
zOo[90]=function()return{'0yx','0yx'},{'0yy','0yy'},{
{{'0yz','0yz'},function(b,i)hp(f2(i),4);bW(i,4);return{'0y+','0y+'}end},
{{'0y-','0y-'},function(b,i)bW(i,8);return{'0z0','0z0'}end,{mood=8}}},fb end
zOo[91]=function()return{'0z1','0z1'},{'0z2','0z2'},{
{{'0z3','0z3'},{'0z4','0z4'},{stress=-10,energy=10}},{{'0z5','0z5'},{'0z6','0z6'},{mood=6}}},{quiet=true}end
zOo[92]=function()return{'0z7','0z7'},{'0z8','0z8'},{
{{'0z9','0z9'},{'0zA','0zA'},{mood=14}},{{'0zB','0zB'},{'0zC','0zC'},{mood=6}}},{quiet=true}end
zOo[93]=function()local x=a.st.fam
if not x or S().dead then return end
for B,g in ipairs(x.kids)do
c4(g)local i=eU(g)if i>=6 and i<=18 and not g.away then
local function v(j,C)if a.rnd(100)<=j then hp(g,C)end end
if g.sch==2 then v(48,4);v(40,5)elseif g.sch==3 then v(45,4);v(45,2);g.bond=N(0,g.bond-4)elseif(g.edu or 1)>=2 then v(22,4)end
if g.tut then v(60,4)end
if g.bond>=70 then v(18,a.rnd(6))end
end
if g.sch and i>17 then g.sch=nil end
if g.tut and i>18 then g.tut=nil end
end
end
zOo[94]=function()local q=a.st
for B,f in ipairs(q.hero.pp)do
if f.sick and f.kin then f.age=250 end
if f.mate and f.mate>=2 and f.work==0 then f.work=s7(q.towns[f.town],f.n+q.day)end
end
return wP()end
zOo[95]=function()local q=a.st
local n=a.hash(q.seed,q.hero.dead and q.hero.dead.day or q.day,71)local v={f=n%2==0,n=n//2%12+1,age=18+n//24%12,st={}}for C=1,6 do v.st[C]=2+a.hash(n,C,9)%5 end
return v
end
zOo[96]=function(ab,du)local l=_.last(ab)
if a.ru then
local aN=l:gsub('а$','')if aN:match('ов$')or aN:match('ев$')or aN:match('ёв$')or aN:match('ин$')then l=du and aN..'а'or aN end
local ph=l:match('^(.*)ский$')or l:match('^(.*)ская$')if ph then l=ph..(du and'ская'or'ский')end
elseif a.lang=='pl'then
local ph=l:match('^(.*[sc]k)[ia]$')if ph then l=ph..(du and'a'or'i')end
end
return l
end
zOo[97]=function(b,g,k,Gb,kh)local q=a.st
local aI=q.towns[b.town]local n=a.hash(q.seed,g.wed,23)local p={f=not g.f,n=n%12+1,s=b.s,age=Z(b.age0-3+n//12%7,18,60),town=b.town,rel=80,met=g.wed,last=q.day,
lent=0,home=b.home and b.home.plot or 0,work=s7(aI,n),mate=3,love=70,seen=q.day}table.insert(b.pp,1,p)while#b.pp>_.MAX()do table.remove(b.pp)end
kh.m=true
for B,t in ipairs(Gb)do
if t.p==k then
local i=eU(t)kh.kids[#kh.kids+1]={n=t.n,f=t.f,b=t.b,bond=N(40,t.bond or 50),done=i,edu=i>=7 and 2 or 1,lv=t.lv,away=i>=21 or nil}
end
end
end
zOo[98]=function(k)local q,aH,x=a.st,a.st.hero,ah()if not aH.dead then return false end
local p=gp()local g=type(k)=='number'and x.kids[k]or nil
local bm=k=='far'and yT()or nil
if not(g or bm or k=='sp'and p)then return false end
local ls,fS=a.Household.share(k)
local dB=0
if g then c4(g);dB=N(0,16-eU(g));q.day=q.day+dB*336 end
local az=g or bm or p
local a6=g and eU(g)or az.age
local du=az.f and true or false
local ae=aH.home
if ae and not y.isOpen(q.towns[ae.town],ae.plot)then ae=nil end
if ae and ae.kin then ae={town=ae.town,plot=ae.plot,rent=true,owe=0}end
local aI=ae and ae.town or aH.town
local b={town=aI,age0=a6,day0=q.day,cash=aH.cash,bank=aH.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=aH.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=aH.seen or{},shifts=0,hurt={},
sex=du and 2 or 1,n=az.n,s=aH.s or aH.fam or 1,fam=aH.fam,traits={},home=ae,born=aI,things=aH.things,fame=aH.fame}b.seen[aI]=true
if aH.name then fR.f,fR.n=du,az.n;b.name=_.join(bM(fR),I9(aH.name,du))end
local qs={}if g then
b.look,b.stats=pZ(g),g.st
b.edu=Z((g.edu or 1)-1,0,3)b.skill=Z((g.lv or 5)+N(0,a6-18)*2,5,60)if p and p.mate>=2 and p.age+dB<80 then
p.age,p.kin,p.rel,p.last=p.age+dB,p.f and 1 or 2,80,q.day
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
b.pp[1]=p
end
for C,D in ipairs(x.kids)do
if C~=k then
local f={f=D.f,n=D.n,s=b.s,age=eU(D),town=aI,rel=Z(40+D.bond//3,40,80),met=q.day,lent=0,home=ae and ae.plot or 0,work=0,look=pZ(D)}f.sibling=true
f.contest=aH.testament and(aH.testament[C]or 0)<(aH.testament[k]or 0)or nil
b.pp[#b.pp+1]=f
if f.age>=16 then qs[#qs+1]=f end
end
end
elseif bm then
b.look,b.stats=a.Face.random(b.sex,bm.n*131+bm.age),bm.st
b.skill=10+(a6-18)*2
else
b.look,b.stats,b.s=vf(p),vi(p),p.s or b.s
b.name=nil
b.skill=Z(10+(a6-18),10,50)
for B,f in ipairs(aH.pp)do if f~=p and not f.kin then f.rel=N(10,f.rel*8//10);b.pp[#b.pp+1]=f end end
end
a.Legacy.bequeath(aH,b,dB)a.Archive.inherit(aH,b)q.mil=nil
for B,f in ipairs(b.pp)do
f.course,f.grad,f.lessons,f.discuss,f.trade,f.lent=nil,nil,nil,nil,nil,0
for j=#(f.mem or{}),1,-1 do if f.mem[j].k=='guide'then table.remove(f.mem,j)end end
end
b.accounts,b.booksFrom={},q.day
q.hero=b
a.Bio.init(q)if b.health>E.top()then b.health=E.top()end
local y3=g and 20 or bm and 50 or 10
a.pay('hero',{aI,'gov'},b.cash//100*y3,'estate')
a.pay('bank',{aI,'gov'},b.bank//100*y3,'estate')a.Household.split(b,aI,ls,fS)if g and(g.cash or 0)>0 then a.pay('world','hero',g.cash,'estate')end
q.fam={kids=k=='sp'and x.kids or{},gk=k=='sp'and x.gk or nil,gap=q.day+30,gen=x.gen+(k=='sp'and 0 or 1),
due=k=='sp'and du and x.due or nil}if g and g.wed then r5(b,g,k,x.gk or{},q.fam)end
q.scenes={}a.news({'0zF','0zF'},0,a6)if dB>0 then a.news({'0zG','0zG'},0,dB)end
if a.Story then a.Story.start(k=='sp'and'widowed'or bm and'distant'or q.fam.gen>2 and'line'or'legacy',aI)end
if k=='sp'then aS('kn_widow',{})elseif bm then aS('kn_far',{})end
if a.Map then a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
a.fire('begin')a.Pulse.inherit(aH,b,g,bm,qs)a.save()s.home('hero')return true
end
zOo[99]=function(g)if g.sch and eU(g)<=17 and not g.away then return g.sch==2 and d(-3927)or d(-3928)end
return G((g.away or eU(g)>=18)and o7[g.edu or 1]or Do[g.edu or 1])end
zOo[100]=function(t,h,m,r,w)t:rect(h,m,r,12)w=(r-4)*Z(w,0,100)//100
if w>0 then s.fill(h+2,m+2,w,8)end
end
zOo[101]=function(o)return a.money(o)..d(-825)end
zOo[102]=function(e,b,x,p)local q=a.st
local ba=p.town==b.town
local bm=not ba and _.name(p)..d(-3930)..y.name(q.towns[p.town])..'.'e[#e+1]={'b',d(-3931),function()a.pay('hero',{b.town,'biz'},3*R,'family')
q.min=q.min+120
p.eve,p.seen,p.last=q.day,q.day,q.day
p.love=Z(p.love+5,0,100)E.fx({mood=13})a.note(d(-3932))end,a.span(120)..' · '..a.money(3*R),bm or p.eve==q.day and d(-3933)or sN(120)or dW(3*R)or nil}
local c=E.town()e[#e+1]={'b',ba and d(-3934)or d(-3935),function()a.pay('hero',{b.town,'biz'},8*R,'family')p.gift,p.seen=q.day,q.day
p.love=Z(p.love+8,0,100)a.note(d(-3936))
end,a.money(8*R),E.held(b)or(p.gift or-9)>q.day-7 and d(-3937)or not(y.has(c,'goods')or y.has(c,'food'))and d(-461)or dW(8*R)or nil}
if p.mate==1 then
e[#e+1]={'b',d(-3938),function()p.mate,p.love,p.home=2,Z(p.love+6,0,100),b.home.plot
a.news({'0zZ','0zZ'},0,_.pairs(p))end,nil,not(ba and iX())and d(-3940)or p.love<60 and d(-3941)or nil}
else
if not ba and iX()then
e[#e+1]={'b',d(-3942),function()a.pay('hero',{b.town,'biz'},15*R,'family')p.town,p.home,p.work=b.town,b.home.plot,s7(c,p.n+q.day)p.love,p.seen=p.love-5,q.day
a.news({'0zd','0zd'},0,y.pair(c))
end,a.money(15*R),p.love<50 and d(-3944)or dW(15*R)or nil}end
if p.f~=(b.sex==2)then
e[#e+1]={'b',x.due and d(-3945)or x.want and d(-3946)or d(-3947),function()
if x.due then a.note(d(-3948)..N(1,(x.due-q.day)//7))else x.want=not x.want or nil end
end}end
end
e[#e+1]={'b',d(-3949),function()s.ask(d(-3950),d(-3951),d(-3949),function()hS({'0zm','0zm'})end)end}
end
zOo[103]=function()local e=pt()if a.st and a.st.hero and a.st.hero.dead then
table.insert(e,#e,{'b',d(-4022),s.link('heir')})end
return e
end
end
do
local AD,CF,a,d,eK,kD,lF,nB,o8,qb,ub,ui,wy,xn,y8,yE,yy,zT,zZz=Sim.coldEnv[6432]()
zOo[104]=function(l)local j=qb(l)local n9,O=(j and l or''):match('()\n!(%d+)\n#%d+$')if n9 and yy(l,j,3,n9-1)==tonumber(O)then return n9-1 end
end
zOo[105]=function(l)local dc=eK(l)if not dc then return end
local q=a.parse(l,3,dc)if type(q)~='table'or type(q.v)~='number'then return end
if q.v>a.FORMAT then error(xn,0)end
while q.v<a.FORMAT do a.STEPS[q.v](q);q.v=q.v+1 end
local b=q.hero
if type(b)~='table'or type(q.towns)~='table'or not q.towns[b.town]or type(q.roads)~='table'or type(q.day)~='number'or type(q.y0)~='number'or type(b.pp)~='table'or type(b.cash)~='number'or type(q.land)~='string'then return end
if not a.W.sizeOf(q.sz or 3)or type(q.seed)~='number'or type(q.rng)~='number'
or type(q.min)~='number'or type(q.world)~='number'or type(b.did)~='table'or type(b.age0)~='number'or type(b.day0)~='number'or type(b.health)~='number'or type(b.bank)~='number'then return end
for z,c in ipairs(q.towns)do
if c.id~=z or type(c.cells)~='table'or type(c.plots)~='table'then return end
end
for B,bH in ipairs(q.roads)do
if not q.towns[bH[1]]or not q.towns[bH[2]]then return end
end
for B,rD in ipairs(q.diary or{})do if type(rD)~='table'then return end end
return q,dc
end
zOo[106]=function(l,hS)local W,q,fD=pcall(ui,l)if not W and a.short(q)then
a.relief()W,q,fD=pcall(ui,l)end
if not W and a.short(q)and hS and a.st and not a.saveError and zZz.mT3==AD()then
a.st,a.W.own,a.W.graph,a.W.riv,a.W.nets,a.Town.cache,a.U.hits=nil,nil,nil,nil,nil,{},{}
a.fire('drop')a.relief()W,q,fD=pcall(ui,l)if not W then a.U.home('start')end
end
return W,q,fD
end
zOo[107]=function(a3)a.saveError=true
a.note(d(-16559))
if a.Log then a.Log.err('save',a3 or'write failed')end
return false
end
zOo[108]=function(q)a.fire('load',q)a.W.size(q.sz)a.st,a.W.own,a.W.graph,a.Town.cache=q,nil,nil,{}a.W.riv,a.W.nets=nil,nil
if a.Map then a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
if a.TownArt then a.TownArt.forget()end
a.W.reach(-1)a.saveError,a.recovered=nil,nil
return true
end
zOo[109]=function(l)if not(ctx and ctx.storage)then return false end
local W,q,dc=CF(l,true)if not W or not q then return false end
if not yE(l:sub(3,dc))then return y8()end
zT(q)wy()return true
end
zOo[110]=function()if not(ctx and ctx.storage)then return false end
local ew=a.Log and a.Log.clock()local i,x,e,t=ub()e=e and true
for k=1,2 do
if i==true then i=kD(x)end
if i then
local W,q=CF(i,true)if not W and a.short(q)then
a.noRoom=a.zh and'内存不足，打不开存档。请退出游戏，再重新打开。'or a.L('Не хватило памяти, чтобы открыть сохранение. Закройте игру и откройте снова.','Not enough memory to open the save. Close the game and open it again.')if a.Log then a.Log.err('load',q)end
return false
end
if not W and q==xn then
a.noRoom=d(-16560)if a.Log then a.Log.err('load',q)end
return false
end
if W and q then
zZz.kW2=x
zT(q)wy()if a.Log then a.Log.took('load',ew)end
if k==2 then
a.recovered=d(-16561)a.note(a.recovered)end
return true
end
if a.Log then a.Log.err('load','invalid '..x)end
end
i,x=e,t
end
return false
end
zOo[111]=function()if ctx and ctx.storage then
for B,ab in ipairs({lF,nB,o8})do pcall(ctx.storage.remove,ctx.storage,ab)end
end
zZz.qr1,zZz.kW2,zZz.iW0=nil,nil,false
a.fire('forgot')end
end
do
local CP,E,IN,K,M,N,X,Z,a,aD,aF,ag,b6,bw,cF,d,db,eX,ex,f3,fd,gY,gn,h8,hb,iX,ij,j8,j_,lZ,lu,y=Sim.coldEnv[6433]()
zOo[112]=function(z)
local l=lu(z)if l and aD(z)==0 then
local cY=true
for g in pairs(j8())do if h8(g)and lu(g)==l then cY=false end end
if cY then return end
end
local B,B,B,B,B,B,r,w=ij(z)local f1,J=f3()local eV,ma=eX()if f1+r>eV then return d(-4264)end
if J+w>ma then return d(-4265)end
end
zOo[113]=function(z,ej)local e,t=j8(),db()local j=aD(z)e[z]=j+1
if j==0 then
local B,B,B,B,B,B,B,B,gD=ij(z)if gD>0 then t.w[z]=ej or gD end
if z==4 then a.st.hero.dress=100 end
end
end
zOo[114]=function(z)local e,t=j8(),db()local j=aD(z)if j<=0 then return false end
local B,B,B,B,B,B,B,B,gD=ij(z)e[z]=j>1 and j-1 or nil
t.w[z]=j>1 and gD>0 and gD or nil
if j==1 then t.off[z]=nil end
return true
end
zOo[115]=function(c,z)local B,B,B,B,B,f=ij(z);return N(1,f*(30+a.hash(z+c.id,gY())%20)//100)end
zOo[116]=function(c,z)local b,t=a.st.hero,db()local am=cF()if am then return am end
local f=CP(c,z)if b.cash<f then return d(-4268)end
if aD(z)>0 then return d(-4275)end
local ae=lZ(z,'H')and iX(c)if not ae and gn(z)then return d(-4276)end
local FO=a.hash(z*3+c.id,gY()+1)%100<22
a.pay('hero',{c.id,'folk'},f,'goods')t.used[c.id*100+z]=true
if FO then return d(-4277)end
if ae then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;return d(-4271)end
local B,B,B,B,B,B,B,B,gD=ij(z)b6(z,N(4,gD//2))return d(-4278)end
zOo[117]=function(z)local b,c=a.st.hero,E.town()
if aD(z)<=0 then return end
local u=j_:get(z)local av=a.T(u[1])..'. 'if z==2 then
local At=X.by.medicine
local am=At.test(b)if am then return am end
ex(z)return At.run(b)end
if not lZ(z,'n')then return end
local as=u.fx or{}if as.food and b.food>=96 and not as.mood then return d(-4279)end
ex(z)if u.lottery then
local n=a.rnd(1000)local gL=(n<=2 and 250 or n<=12 and 40 or n<=50 and 10 or n<=143 and 3 or 0)*40
if gL==0 then E.fx({mood=-1});return av..aF(12+a.rnd(3))end
a.pay('world','hero',gL,'lottery')E.fx({mood=gL>=400 and 12 or 5})return av..a.money(gL)..d(-4280)
end
fd.fx(as,c)av=av..a.T(u[2])..'.'if u.risk and a.rnd(100)<=u.risk[1]then fd.fx(u.risk[2],c);av=av..' '..a.T(u.risk[3])end
local dR=u.kids and a.st.fam and a.st.fam.kids
if dR and dR[1]then
for B,g in ipairs(dR)do if g.bond then g.bond=Z(g.bond+u.kids,0,100)end end
av=av..d(-4281)end
if u.guide then
local bm,i,e=K.reach(b.town)for z,v in pairs(bm)do
if z~=b.town and not b.seen[z]then
if not i or v<bm[i]then i,e=z,i elseif not e or v<bm[e]then e=z end
end
end
for g=1,2 do
local o=a.st.towns[g==1 and i or e or 0]
if o then
local B,g3=y.rooms(o,b.home)local l=a.F(d(-4282),y.name(o),a.money(E.pay(o,1)),g3 and a.money(g3)or d(-4283))bw({'12y','12y'},l)
av=av..(g==1 and d(-4285)or'; ')..l
end
end
end
return av
end
zOo[118]=function(z)local t,l=db(),lu(z)if not l or aD(z)<=0 then return end
if h8(z)then
t.off[z]=true
local f1,J=f3()local eV,ma=eX()if f1>eV or J>ma then t.off[z]=nil;return d(-4286)end
else
t.off[z]=nil
for g in pairs(j8())do if g~=z and lu(g)==l then t.off[g]=true end end
if z==4 then a.st.hero.dress=100 end
end
end
zOo[119]=function(b,c,k,h)local F=IN(b,c,k,h)local T=b.job
if T and T.tier==1 and h8(3)then b.energy=M(100,b.energy+4)end
if T and aD(5)>0 and b.shifts%12==0 and b.skill<ag.tier[T.tier].top then b.skill=b.skill+1 end
if aD(6)>0 and b.shifts%3==0 then local t=db();if t.mech<45 then t.mech=t.mech+1 end end
return F
end
zOo[120]=function(w)return N(160,hb:get(w.m).cost*45//1000//((iX(E.town())and a.House and a.House.has('garage'))and 2 or 1))end
end
Sim.ov=zOo error('',0)
