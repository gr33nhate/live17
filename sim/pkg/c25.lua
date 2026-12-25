local zOo={}
do
local Ap,B7,CB,CZ,E,E1,G,IJ,Jc,M,P,R,S,V,W,a,aJ,aS,aa,ah,aj,bS,bY,c2,c3,cF,d,dI,dP,e2,eM,f3,fM,fX,gG,gH,gP,gj,hL,ha,hi,iM,iP,jz,k2,l2,lK,mh,oU,oz,pK,pb,pg,pu,qR,rO,rV,rb,s,sE,sZ,tg,u3,u6,wB,wv,x_,y,y9,yC,ys,zi,zZz=Sim.coldEnv[6430]()
zOo[1]=function(g)if not g.look then
local b,mf=S(),a.Face
local cn=g.n*131+g.b%9973+(g.f and 7 or 0)local o=mf.parse(mf.random(g.f and 2 or 1,cn))if not g.ad then
local i=mf.parse(b.look or mf.random(b.sex,5+(b.n or 1)))local p=gj()local e=p and mf.parse(u3(p))or mf.parse(mf.random(g.f and 2 or 1,cn+5))
for B,C in ipairs{1,3,4,5,6,7,11}do o[C]=a.hash(cn,60+C)%2==0 and i[C]or e[C]end
end
o[8],o[10]=1,1
g.look=table.concat(o,'.')end
return g.look
end
zOo[2]=function(f)local F={}for C=1,6 do F[C]=2+a.hash(f.n or 1,f.s or 1,C,5)%5 end
return F
end
zOo[3]=function(g)if not g.st then
local i=S().stats or{}
local p=not g.ad and gj()local e=p and u6(p)local cn=g.n*31+g.b%997
g.st={}for C=1,6 do
local ck=g.ad and 2+a.hash(cn,C,4)%5 or i[C]or 4
local k7=e and e[C]or 2+a.hash(cn,C,3)%5
g.st[C]=W((ck+k7+1)//2+a.hash(cn,C,7)%3-1,1,7)end
g.ch=a.hash(cn,11)%6+1
end
g.up=g.up or{0,0,0,0,0,0}return g
end
zOo[4]=function(g,C)c2(g);if g.st[C]<7 and g.up[C]<2 then g.st[C],g.up[C]=g.st[C]+1,g.up[C]+1;return true end end
zOo[5]=function(i)local x=a.st.fam;return x and(i.g and x.gk and x.gk[i.g]or x.kids[i.k or 0])end
zOo[6]=function(i,k)local g=fX(i);if g then g.bond=W(g.bond+k,0,100)end end
zOo[7]=function(C,aL)return a.rnd(100)<=aL+30+E.q(C)*8 end
zOo[8]=function(i)if i.g then local t=(ah().gk or{})[i.g];return t and gP(t)or''end
if i.who then return bY(i.who)end
if i.k then local g=fX(i);return g and gP(g)or''end
if i.nm then fM.f,fM.n=i.f,i.nm;return bY(fM)end
if i.kin then return i.kin==1 and d(-3602)or d(-2780)end
if i.p then local p=gj();return p and bY(p)or''end
return''end
zOo[9]=function(h)return(tostring(h or''):gsub('%%','%%%%'))end
zOo[10]=function(w,i)local l=type(w)=='table'and cF(G(w))or w
local k=jz(i)local dS,bx=pb(k,i.f)local c=a.st.towns[i.c or S().town]l=l:gsub('{n}',l2(k)):gsub('{g}',l2(dS)):gsub('{v}',l2(bx)):gsub('{c}',c and l2(y.name(c))or'?')
:gsub('{m}',l2(i.v and a.money(i.v)or i.m))if i.r then local g=ah().kids[i.r];l=l:gsub('{r}',l2(g and gP(g)or''))end
if a.ru and i.kin then
for B,g in ipairs{'Отец','Мама','Отца','Маму','Мамы'}do l=l:gsub('([%a\128-\255,] )'..g..'%f[^%w\128-\255]',function(e)return e..a.lower(g)end)end
end
l=l:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(l:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))end
zOo[11]=function(ar,i,el)local b=S()if ar.cash and ar.cash<0 and not gG(-ar.cash*R,i.c)then return false end
if ar.cash and ar.cash>0 then iM(ar.cash*R)end
a.Self.apply(ar,{as={cash='_',craft='_'}})if ar.love then
local p=gj()if p then p.love=W(p.love+ar.love,0,100);el[#el+1]=d(-3603)..oz(ar.love)..'.'end
end
local g=fX(i)if g then
if ar.bond then g.bond=W(g.bond+ar.bond,0,100);el[#el+1]=gP(g)..d(-3604)..oz(ar.bond)..'.'end
if ar.lv then g.lv=M(60,(g.lv or 0)+ar.lv)end
if ar.kidedu then g.edu=P(g.edu or 1,ar.kidedu)end
if ar.away then g.away,g.sch,g.tut=true,nil,nil end
end
if ar.craft and b.skill<60 then b.skill=M(60,b.skill+ar.craft[2])end
return true
end
zOo[12]=function(cD,i)local o=cD.cost;if type(o)=='function'then o=o(i)end;return o end
zOo[13]=function(z,c,h,og,v)v=v or{}local D={}for j,cD in ipairs(og)do
local iI,cc,jn=cD[2],cD[3],cD[4]if type(cc)=='table'and cc[1]==nil then jn,cc=cc,nil end
if type(iI)=='table'and iI[1]~=nil then cc,iI=iI,nil end
D[j]={function(i)
local l=type(cD[1])=='function'and cD[1](i)or aJ(cD[1],i)local o=cD.shown and lK(cD,i)return o and l..' · '..a.money(o)or l
end,function(i)local b,el=S(),{}local o=lK(cD,i)if o and not gG(o,i.c,cD.gov)then return false end
local F
if type(iI)=='function'then
F=iI(b,i,el)if F==false then return false end
elseif iI and not dI(iI,i,el)then return false end
if jn then dI(jn,i,el)end
F=F or cc
local l=F and aJ(F,i)or''if#el>0 then l=l..' '..table.concat(el,' ')end
if not v.quiet and not G(c):find('{',1,true)then a.news({'{1}.','{1}.'},0,c)end
return l
end,can=function(i)local o=lK(cD,i)or type(iI)=='table'and iI.cash and iI.cash<0 and-iI.cash*R
return cD.can and cD.can(i)or o and dP(o)or nil
end}end
return{t=function(i)return aJ(c,i)end,x=function(i)return aJ(a.vary('f_'..z,h,i),i)end,o=D,who=v.who}
end
zOo[14]=function(f,K)if zZz.yw1~=f then zZz.yw1,zZz.yq0=f,rb(f[2],f[1]())end
return zZz.yq0[K]end
zOo[15]=function(z,i)
for B,u in ipairs(a.st.scenes or{})do if u.id==z and(not i or u.a.k==i.k and u.a.kin==i.kin)then return true end end
end
zOo[16]=function(z,i)z='f_'..z
if Jc(z,i)then return false end
return aj.push(z,i)end
zOo[17]=function(i)local g,b=fX(i),S()return g and{look=pK(g),age=eM(g),f=g.f,n=g.n,s=b.s or b.fam or 1}end
zOo[18]=function(bN)local q,x,p=a.st,ah(),gj()if not p then return end
a.news(bN,0,aa.pairs(p))
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
p.ex=true
p.rel=M(p.rel,25)x.m,x.want=nil,nil
if p.f then x.due=nil end
local cC=q.scenes
if cC then for j=#cC,2,-1 do if cC[j].a.p then table.remove(cC,j)end end end
end
zOo[19]=function(f)return 40+f.rel//2+E.q(5)*6-((S().traits or{}).scar and 8 or 0)end
zOo[20]=function(f)local a5=E.age()return not gj()and not(f.kin or f.sibling or f.wed)and f.rel>=45 and a5>=18 and f.age>=17 and math.abs(f.age-a5)<=20
end
zOo[21]=function(f)local q,b=a.st,S()if not f3.canCourt(f)or not gG(4*R)then return end
q.min=q.min+120
f.last=q.day
if a.rnd(100)>ys(f)then
f.rel=W(f.rel-4,0,100)E.fx({mood=-6})a.note(aJ({'0uL','0uL'},{who=f,f=f.f}))
return
end
f.mate,f.love,f.seen=1,35,q.day
if f.rel<50 then f.rel=50 end
u3(f)ah().m=true
a.news({'0uM','0uM'},0,aa.pairs(f))aS('love_first',{p=1,f=f.f})a.save()end
zOo[22]=function(e,f)
if f.mate then e[#e+1]={'b',d(-986),s.link('family')};return end
if not f3.canCourt(f)then return end
local b=S()local am=f.town~=b.town and d(-728)or f.last==a.st.day and d(-730)
or sE(120)or dP(4*R)local a9=ys(f)e[#e+1]={'s',a9>=85 and d(-3607)or a9>=65 and d(-3608)
or d(-3609)}e[#e+1]={'b',d(-3610),function()E1(f)end,a.span(120)..' · '..a.money(4*R),am or nil}
end
zOo[23]=function(dR,aQ)local x=ah()for j=0,11 do
local k,de=(aQ+j-1)%12+1,false
for B,g in ipairs(x.kids)do de=de or(g.n==k and(g.f and true or false)==(dR and true or false))end
if not de then return k end
end
return(aQ-1)%12+1
end
zOo[24]=function(dR,dv,k,Eh)local q,x=a.st,ah()local g={n=k,f=dR and true or false,b=q.day-dv*336,bond=dv>0 and 35 or 60,done=dv,edu=1,ad=Eh or nil}x.kids[#x.kids+1]=g
x.due,x.want=nil,nil
pK(g);c2(g)a.news({'0uR','0uR'},0,rO(g))
a.Bio.mile('kid',rO(g))return g
end
zOo[25]=function(i,eU)local f=k2(i.kin)if f then f.sick=a.rnd(100)>eU or nil end
end
zOo[26]=function()if not y.has(E.town(),'medicine')then return d(-461)end
end
zOo[27]=function()return{'0uS','0uS'},{'0uT','0uT'},{
{{'0uU','0uU'},{love=8,mood=14,stress=-10},{'0uV','0uV'}},{{'0uW','0uW'},{love=12,stress=-6},{'0uX','0uX'}},
{{'0uY','0uY'},{love=10,mood=16},{'0uZ','0uZ'}}},mh end
zOo[28]=function(Fv)return function(b,i,el)local p=gj()
if not p then return end
p.mate=3
a.Archive.keep(3,p)a.news({'0ua','0ua'},0,aa.pairs(p))local bY,da=aa.pairs(p)a.Bio.mile('wed',da and{bY[1]..' '..da[1],bY[2]..' '..da[2]}or bY)if Fv then
for B,o in ipairs(b.pp)do if o.town==b.town and o~=p then o.rel=W(o.rel+6,0,100)end end
dI({mood=25,stress=-20,fame=10,love=18},i,el)else dI({mood=18,stress=-12,love=14},i,el)end
end
end
zOo[29]=function()return{'0ub','0ub'},{'0uc','0uc'},{
{{'0ud','0ud'},CB(true),{'0ue','0ue'},cost=40*R},
{{'0uf','0uf'},CB(false),{'0ug','0ug'},cost=5*R,gov=true},
{{'0uh','0uh'},{love=-8},{'0ui','0ui'}}},{who=wv,quiet=true}end
zOo[30]=function()return{'0uj','0uj'},{'0uk','0uk'},{
{{'0ul','0ul'},{love=7,stress=4,craft={11,1}},{'0um','0um'}},{{'0un','0un'},{cash=-10,love=10},{'0uo','0uo'}},
{{'0up','0up'},{love=-14,stress=-4,mood=-8},{'0uq','0uq'}}},mh end
zOo[31]=function()return{'0ur','0ur'},{'0us','0us'},{
{{'0ut','0ut'},{love=14,stress=-10,energy=10},{'0uu','0uu'}},{{'0uv','0uv'},{love=2,stress=3},{'0uw','0uw'}},
{{'0ux','0ux'},{love=-12,mood=-5},{'0uy','0uy'}}},mh end
zOo[32]=function()return{'0uz','0uz'},{'0u+','0u+'},{
{{'0u-','0u-'},{love=12},{'0v0','0v0'},cost=9*R,gov=true},{{'0v1','0v1'},{energy=-28,stress=8,love=15,craft={12,1}},{'0v2','0v2'}},
{{'0v3','0v3'},{love=-15,mood=-6},{'0v4','0v4'}}},mh end
zOo[33]=function()return{'0v5','0v5'},{'0v6','0v6'},{
{{'0v7','0v7'},function(b,i,el)a.pay('world','hero',26*R,'family');dI({love=4,stress=8},i,el)end,{'0v8','0v8'}},
{{'0v9','0v9'},{love=8,mood=6},{'0vA','0vA'}},{{'0vB','0vB'},function(b,i,el)a.pay('world','hero',14*R,'family');dI({love=-7},i,el)end,{'0vC','0vC'}}},mh end
zOo[34]=function()return{'0vD','0vD'},{'0vE','0vE'},{
{{'0vF','0vF'},{cash=-7,love=14,mood=10},{'0vG','0vG'}},{{'0vH','0vH'},{love=5,mood=4},{'0vI','0vI'}},
{{'0vJ','0vJ'},{love=-6,mood=3},{'0vK','0vK'}}},mh end
zOo[35]=function()return{'0vL','0vL'},{'0vM','0vM'},{
{{'0vN','0vN'},function(b,i)local p=gj()if p and a.rnd(100)<=60+E.q(5)*8 then p.love=32;p.seen=a.st.day;return{'0vO','0vO'}end
local l=aJ({'0vP','0vP'},i)hL({'0vQ','0vQ'});E.fx({mood=-34})
return l
end},{{'0vR','0vR'},function(b,i)hL({'0vS','0vS'});E.fx({mood=-15})return{'0vT','0vT'}
end}},{who=wv,quiet=true}end
zOo[36]=function()return{'0vU','0vU'},{'0vV','0vV'},{
{{'0vW','0vW'},{love=14,mood=22,stress=-8},{'0vX','0vX'}},{{'0vY','0vY'},{love=10,energy=-12,craft={4,4}},{'0vZ','0vZ'}},
{{'0va','0va'},{love=12,stress=-6},{'0vb','0vb'}}},mh end
zOo[37]=function(v)return{function(i)fM.f,fM.n=i.f,pu(i.f,i.i+v);return bY(fM)end,function(b,i)
local g=qR(i.f,0,pu(i.f,i.i+v))E.fx({mood=25})local p=gj()if p then p.love=W(p.love+10,0,100)end
return d(-3686)..gP(g)..d(-3687)
end}end
zOo[38]=function()return{'0ve','0ve'},{'0vf','0vf'},
{x_(0),x_(3)},{quiet=true}end
zOo[39]=function()return{'0vg','0vg'},{'0vh','0vh'},{
{{'0vi','0vi'},function(b,i)local l=aJ({'0vj','0vj'},i)
qR(i.f,i.m,i.nm,true);E.fx({mood=18})return l
end,cost=25*R,gov=true},{{'0vk','0vk'},{stress=5},{'0vl','0vl'}}},{quiet=true}end
zOo[40]=function()return{'0vm','0vm'},{'0vn','0vn'},{
{{'0vo','0vo'},{bond=8,mood=12},{'0vp','0vp'}},{{'0vq','0vq'},{bond=5,mood=12},{'0vr','0vr'}}},e2 end
zOo[41]=function()return{'0vs','0vs'},{'0vt','0vt'},{
{{'0vu','0vu'},{bond=8,energy=-14},{'0vv','0vv'},cost=10*R,gov=true},{{'0vw','0vw'},{bond=8,stress=6},{'0vx','0vx'},cost=25,shown=true,can=Ap},
{{'0vy','0vy'},{energy=-30,stress=14,bond=10},{'0vz','0vz'}}},e2 end
zOo[42]=function()return{'0v+','0v+'},{'0v-','0v-'},{
{{'0w0','0w0'},{bond=10,energy=-8,kidedu=1},{'0w1','0w1'}},{{'0w2','0w2'},{bond=9,mood=8},{'0w3','0w3'}},
{{'0w4','0w4'},{bond=-5},{'0w5','0w5'}}},e2 end
zOo[43]=function()return{'00m','00m'},{'0w6','0w6'},{
{{'0w7','0w7'},{cash=-8,bond=6,kidedu=2},{'0w8','0w8'}},
{{'0w9','0w9'},{energy=-16,bond=12,kidedu=2},{'0wA','0wA'}},{{'0wB','0wB'},{bond=-4,cash=4},{'0wC','0wC'}}},e2 end
zOo[44]=function()return{'0wD','0wD'},{'0wE','0wE'},{
{{'0wF','0wF'},{bond=14,mood=10,cash=-3},{'0wG','0wG'}},{{'0wH','0wH'},{bond=2,energy=-5},{'0wI','0wI'}},
{{'0wJ','0wJ'},{bond=-14,stress=3},{'0wK','0wK'}}},e2 end
zOo[45]=function()return{'0wL','0wL'},{'0wM','0wM'},{
{{'0wN','0wN'},{bond=12,energy=-14,fame=1},{'0wO','0wO'}},{{'0wP','0wP'},{cash=-4,bond=6},{'0wQ','0wQ'}},
{{'0wR','0wR'},{bond=-10,stress=4},{'0wS','0wS'}}},e2 end
zOo[46]=function()return{'0wT','0wT'},{'0wU','0wU'},{
{{'0wV','0wV'},{bond=10,mood=8},{'0wW','0wW'}},{{'0wX','0wX'},{bond=4},{'0wY','0wY'}},
{{'0wZ','0wZ'},{bond=-12,craft={4,1}},{'0wa','0wa'}}},e2 end
zOo[47]=function()return{'0wb','0wb'},{'0wc','0wc'},{
{{'0wd','0wd'},{cash=-45,bond=10,kidedu=3},{'0we','0we'}},{{'0wf','0wf'},function(b,i,el)
local g=fX(i)if g then g.lv=P(g.lv or 0,12,b.skill//2)end
dI({bond=12,energy=-8},i,el)end,{'0wg','0wg'}},{{'0wh','0wh'},{bond=8},{'0wi','0wi'}}},e2 end
zOo[48]=function(k,ar)return function(b,i,el)local g=fX(i)a.pay('hero','world',k,'family')if g then g.cash=(g.cash or 0)+k end
dI(ar,i,el)end
end
zOo[49]=function()return{'0wj','0wj'},{'0wk','0wk'},{
{{'0wl','0wl'},B7(30*R,{bond=14,away=1,mood=-4}),{'0wm','0wm'},can=function()return dP(30*R)end},
{{'0wn','0wn'},{bond=8,away=1,mood=-6},{'0wo','0wo'}},{{'0wp','0wp'},{bond=-2,mood=4},{'0wq','0wq'}}},e2 end
zOo[50]=function()return{'0wr','0wr'},{'0ws','0ws'},{
{{'0wt','0wt'},{bond=8,stress=-8},{'0wu','0wu'}},{{'0wv','0wv'},B7(10*R,{bond=7}),{'0ww','0ww'},can=function()return dP(10*R)end},
{{'0wx','0wx'},{bond=10,mood=14,energy=-5},{'0wy','0wy'}}},e2 end
zOo[51]=function()return{'0wz','0wz'},{'0w+','0w+'},{
{{'0w-','0w-'},function(b,i,el)if not gG(30*R)then return false end;fX(i).wed=a.st.day;dI({bond=12,mood=16},i,el)end,{'0x0','0x0'},can=function()return dP(30*R)end},
{{'0x1','0x1'},function(b,i,el)fX(i).wed=a.st.day;dI({bond=9,mood=14,fame=2},i,el)end,{'0x2','0x2'}},
{{'0x3','0x3'},function(b,i,el)fX(i).wed=a.st.day;dI({bond=-8,mood=4},i,el)end,{'0x4','0x4'}}},e2 end
zOo[52]=function(v)return{function(i)fM.f,fM.n=i.f,pu(i.f,i.i+v);return bY(fM)end,function(b,i)local x=ah()x.gk=x.gk or{}local t={n=pu(i.f,i.i+v),f=i.f or nil,b=a.st.day,p=i.k,bond=50}x.gk[#x.gk+1]=t
local g=fX(i)if g then g.bond=W(g.bond+6,0,100)end
E.fx({mood=24})a.Bio.mile('grand',rO(t))return gP(t)..d(-3781)end}end
zOo[53]=function()return{'0x6','0x6'},{'0x7','0x7'},{zi(0),zi(4)},{quiet=true}end
zOo[54]=function()return{'0x8','0x8'},{'0x9','0x9'},{
{{'0xA','0xA'},{bond=10,mood=14},{'0xB','0xB'}},{{'0xC','0xC'},{bond=12,mood=16,energy=-6},{'0xD','0xD'}}},e2 end
zOo[55]=function()return{'0v+','0v+'},{'0xE','0xE'},{
{{'0xF','0xF'},{bond=12,energy=-14,mood=10},{'0xG','0xG'}},
{{'0xH','0xH'},{bond=9,mood=12,energy=4},{'0xI','0xI'}}},e2 end
zOo[56]=function()return{'0xJ','0xJ'},{'0xK','0xK'},{
{{'0xL','0xL'},{bond=16,mood=18,energy=-14},{'0xM','0xM'}},{{'0xN','0xN'},{bond=9,mood=10,energy=-12,lv=8},{'0xO','0xO'}},
{{'0xP','0xP'},{bond=-2,mood=3},{'0xQ','0xQ'}}},e2 end
zOo[57]=function()return{'0xR','0xR'},{'0xS','0xS'},{
{{'0xT','0xT'},{cash=-4,bond=12,mood=8,energy=-8},{'0xU','0xU'}},
{{'0xV','0xV'},{bond=16,mood=10,fame=-2},{'0xW','0xW'}},
{{'0xX','0xX'},{bond=-10},{'0xY','0xY'}}},e2 end
zOo[58]=function()return{'0xZ','0xZ'},{'0xa','0xa'},{
{{'0xb','0xb'},{bond=14,mood=8,stress=4},{'0xc','0xc'}},
{{'0xd','0xd'},{bond=10,mood=10},{'0xe','0xe'}},
{{'0xf','0xf'},{bond=-12},{'0xg','0xg'}}},e2 end
zOo[59]=function()return{'0xh','0xh'},{'0xi','0xi'},{
{{'0xj','0xj'},{bond=16,mood=22},{'0xk','0xk'}},
{{'0xl','0xl'},{bond=12,mood=20,stress=-8},{'0xm','0xm'}}},e2 end
zOo[60]=function()return{'0xn','0xn'},{'0xo','0xo'},{
{{'0xp','0xp'},{mood=24,stress=-12},{'0xq','0xq'}},{{'0xr','0xr'},{mood=18,bond=8},{'0xs','0xs'}}},e2 end
zOo[61]=function(k)return function(b,i,el)local g=fX(i)local aN=g and M(g.cash or 0,k)or 0
if aN>0 then g.cash=g.cash-aN end
a.pay('world','hero',k,'family')end
end
zOo[62]=function()return{'0xt','0xt'},{'0xu','0xu'},{
{{'0xv','0xv'},y9(24*R),{'0xw','0xw'},{bond=4,mood=8}},{{'0xx','0xx'},y9(4*R),{'0xy','0xy'},{bond=9,mood=10}}},e2 end
zOo[63]=function()return{'0xz','0xz'},{'0x+','0x+'},{
{{'0x-','0x-'},function(b,i)ha(i,92);E.fx({mood=4})end,{'0y0','0y0'},cost=20*R,gov=true},
{{'0y1','0y1'},function(b,i)ha(i,80)end,{'0y2','0y2'},cost=25,shown=true,can=Ap},{{'0y3','0y3'},function(b,i)ha(i,55);E.fx({mood=-5})end,{'0y4','0y4'}}},tg end
zOo[64]=function()return{'0y5','0y5'},{'0y6','0y6'},{
{{'0y7','0y7'},{rations=2,mood=14,stress=-8},{'0y8','0y8'}},{{'0y9','0y9'},{rations=2,cash=-8,mood=16,stress=-10},{'0yA','0yA'}}},tg end
zOo[65]=function()return{'0yB','0yB'},{'0yC','0yC'},{
{{'0yD','0yD'},{cash=-12,mood=10},{'0yE','0yE'}},{{'0yF','0yF'},{energy=-5,stress=3},{'0yG','0yG'}}},tg end
zOo[66]=function()return{'0yH','0yH'},{'0yI','0yI'},{
{{'0yJ','0yJ'},{cash=-10,stress=6,mood=-14,energy=-10},{'0yK','0yK'}},
{{'0yL','0yL'},{mood=-16,stress=4},{'0yM','0yM'}}},{quiet=true}end
zOo[67]=function()return{'0yN','0yN'},{'0yO','0yO'},{
{{'0yP','0yP'},{},{'0yQ','0yQ'}},{{'0yR','0yR'},function(b,i)local ae=b.home
if not(ae and ae.own and ae.town==i.c)then return d(-3868)end
local l=V.by.sell_home.run(b,a.st.towns[ae.town])E.fx({mood=-8})return l..' '..d(-3869)
end}},{quiet=true}end
zOo[68]=function()return{'0yU','0yU'},{'0yV','0yV'},{
{{'0yW','0yW'},function(b,i)if gH(5,30)then bS(i,10);hi(fX(i),2);return{'0yX','0yX'}end
bS(i,-8);return{'0yY','0yY'}end},{{'0yZ','0yZ'},function(b,i)bS(i,3);hi(fX(i),5);return{'0ya','0ya'}end,cost=c3},
{{'0yb','0yb'},function(b,i)bS(i,-6);return{'0yc','0yc'}end,{mood=-6}}},e2 end
zOo[69]=function()return{'0yd','0yd'},{'0ye','0ye'},{
{{'0yf','0yf'},function(b,i)local g=fX(i);g.sch=nil;bS(i,18);return{'0yg','0yg'}end,{mood=12}},
{{'0yh','0yh'},function(b,i)bS(i,-5);hi(fX(i),2);return{'0yi','0yi'}end,{stress=6}}},e2 end
zOo[70]=function()return{'0yj','0yj'},{'0yk','0yk'},{
{{'0yl','0yl'},function(b,i)local g=c2(fX(i));local C=1
for j=2,6 do if g.st[j]>g.st[C]then C=j end end
hi(g,C);hi(g,C)return{'0ym','0ym'}
end,cost=c3},{{'0yn','0yn'},function(b,i)local g=c2(fX(i));local C=1
for j=2,6 do if g.st[j]>g.st[C]then C=j end end
hi(g,C);bS(i,6)return{'0yo','0yo'}
end,{energy=-16}},{{'0yp','0yp'},function(b,i)bS(i,3);return{'0yq','0yq'}end}},e2 end
zOo[71]=function()return{'0yr','0yr'},{'0ys','0ys'},{
{{'0yt','0yt'},function(b,i)bS(i,12);hi(fX(i),1);return{'0yu','0yu'}end,{mood=10}},
{{'0yv','0yv'},function(b,i)bS(i,-6);hi(fX(i),5);return{'0yw','0yw'}end,{fame=3}}},e2 end
zOo[72]=function()return{'0yx','0yx'},{'0yy','0yy'},{
{{'0yz','0yz'},function(b,i)hi(fX(i),4);bS(i,4);return{'0y+','0y+'}end},
{{'0y-','0y-'},function(b,i)bS(i,8);return{'0z0','0z0'}end,{mood=8}}},e2 end
zOo[73]=function()return{'0z1','0z1'},{'0z2','0z2'},{
{{'0z3','0z3'},{'0z4','0z4'},{stress=-10,energy=10}},{{'0z5','0z5'},{'0z6','0z6'},{mood=6}}},{quiet=true}end
zOo[74]=function()return{'0z7','0z7'},{'0z8','0z8'},{
{{'0z9','0z9'},{'0zA','0zA'},{mood=14}},{{'0zB','0zB'},{'0zC','0zC'},{mood=6}}},{quiet=true}end
zOo[75]=function()local x=a.st.fam
if not x or S().dead then return end
for B,g in ipairs(x.kids)do
c2(g)local i=eM(g)if i>=6 and i<=18 and not g.away then
local function v(k,C)if a.rnd(100)<=k then hi(g,C)end end
if g.sch==2 then v(48,4);v(40,5)elseif g.sch==3 then v(45,4);v(45,2);g.bond=P(0,g.bond-4)elseif(g.edu or 1)>=2 then v(22,4)end
if g.tut then v(60,4)end
if g.bond>=70 then v(18,a.rnd(6))end
end
if g.sch and i>17 then g.sch=nil end
if g.tut and i>18 then g.tut=nil end
end
end
zOo[76]=function()local q=a.st
for B,f in ipairs(q.hero.pp)do
if f.sick and f.kin then f.age=250 end
if f.mate and f.mate>=2 and f.work==0 then f.work=sZ(q.towns[f.town],f.n+q.day)end
end
return wB()end
zOo[77]=function()local q=a.st
local n=a.hash(q.seed,q.hero.dead and q.hero.dead.day or q.day,71)local v={f=n%2==0,n=n//2%12+1,age=18+n//24%12,st={}}for C=1,6 do v.st[C]=2+a.hash(n,C,9)%5 end
return v
end
zOo[78]=function(ab,dR)local l=ab:match('%S+$')or''
if a.ru then
local aL=l:gsub('а$','')if aL:match('ов$')or aL:match('ев$')or aL:match('ёв$')or aL:match('ин$')then l=dR and aL..'а'or aL end
local xF=l:match('^(.*)ский$')or l:match('^(.*)ская$')if xF then l=xF..(dR and'ская'or'ский')end
end
return l
end
zOo[79]=function(b,g,j,FM,j9)local q=a.st
local aH=q.towns[b.town]local n=a.hash(q.seed,g.wed,23)local p={f=not g.f,n=n%12+1,s=b.s,age=W(b.age0-3+n//12%7,18,60),town=b.town,rel=80,met=g.wed,last=q.day,lent=0,home=b.home and b.home.plot or 0,work=sZ(aH,n),mate=3,love=70,seen=q.day}
table.insert(b.pp,1,p)while#b.pp>aa.MAX()do table.remove(b.pp)end
j9.m=true
for B,t in ipairs(FM)do
if t.p==j then
local i=eM(t)j9.kids[#j9.kids+1]={n=t.n,f=t.f,b=t.b,bond=P(40,t.bond or 50),done=i,edu=i>=7 and 2 or 1,lv=t.lv,away=i>=21 or nil}end
end
end
zOo[80]=function(j)local q,aG,x=a.st,a.st.hero,ah()if not aG.dead then return false end
local p=gj()local g=type(j)=='number'and x.kids[j]or nil
local bB=j=='far'and yC()or nil
if not(g or bB or j=='sp'and p)then return false end
local lh,fN=a.Household.share(j)
local dv=0
if g then c2(g);dv=P(0,16-eM(g));q.day=q.day+dv*336 end
local aA=g or bB or p
local a5=g and eM(g)or aA.age
local dR=aA.f and true or false
local ae=aG.home
if ae and not y.isOpen(q.towns[ae.town],ae.plot)then ae=nil end
if ae and ae.kin then ae={town=ae.town,plot=ae.plot,rent=true,owe=0}end
local aH=ae and ae.town or aG.town
local b={town=aH,age0=a5,day0=q.day,cash=aG.cash,bank=aG.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=aG.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=aG.seen or{},shifts=0,hurt={},
sex=dR and 2 or 1,n=aA.n,s=aG.s or aG.fam or 1,fam=aG.fam,traits={},home=ae,born=aH,things=aG.things,fame=aG.fame}b.seen[aH]=true
if aG.name then fM.f,fM.n=dR,aA.n;b.name=bY(fM)..' '..IJ(aG.name,dR)end
local qc={}if g then
b.look,b.stats=pK(g),g.st
b.edu=W((g.edu or 1)-1,0,3)b.skill=W((g.lv or 5)+P(0,a5-18)*2,5,60)if p and p.mate>=2 and p.age+dv<80 then
p.age,p.kin,p.rel,p.last=p.age+dv,p.f and 1 or 2,80,q.day
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
b.pp[1]=p
end
for C,D in ipairs(x.kids)do
if C~=j then
local f={f=D.f,n=D.n,s=b.s,age=eM(D),town=aH,rel=W(40+D.bond//3,40,80),met=q.day,lent=0,home=ae and ae.plot or 0,work=0,look=pK(D)}f.sibling=true
f.contest=aG.testament and(aG.testament[C]or 0)<(aG.testament[j]or 0)or nil
b.pp[#b.pp+1]=f
if f.age>=16 then qc[#qc+1]=f end
end
end
elseif bB then
b.look,b.stats=a.Face.random(b.sex,bB.n*131+bB.age),bB.st
b.skill=10+(a5-18)*2
else
b.look,b.stats,b.s=u3(p),u6(p),p.s or b.s
b.name=nil
b.skill=W(10+(a5-18),10,50)
for B,f in ipairs(aG.pp)do if f~=p and not f.kin then f.rel=P(10,f.rel*8//10);b.pp[#b.pp+1]=f end end
end
a.Legacy.bequeath(aG,b,dv)a.Archive.inherit(aG,b)q.mil=nil
for B,f in ipairs(b.pp)do
f.course,f.grad,f.lessons,f.discuss,f.trade,f.lent=nil,nil,nil,nil,nil,0
for k=#(f.mem or{}),1,-1 do if f.mem[k].k=='guide'then table.remove(f.mem,k)end end
end
b.accounts,b.booksFrom={},q.day
q.hero=b
a.Bio.init(q)if b.health>E.top()then b.health=E.top()end
local yN=g and 20 or bB and 50 or 10
a.pay('hero',{aH,'gov'},b.cash//100*yN,'estate')
a.pay('bank',{aH,'gov'},b.bank//100*yN,'estate')a.Household.split(b,aH,lh,fN)if g and(g.cash or 0)>0 then a.pay('world','hero',g.cash,'estate')end
q.fam={kids=j=='sp'and x.kids or{},gk=j=='sp'and x.gk or nil,gap=q.day+30,gen=x.gen+(j=='sp'and 0 or 1),
due=j=='sp'and dR and x.due or nil}if g and g.wed then rV(b,g,j,x.gk or{},q.fam)end
q.scenes={}a.news({'0zF','0zF'},0,a5)if dv>0 then a.news({'0zG','0zG'},0,dv)end
if a.Story then a.Story.start(j=='sp'and'widowed'or bB and'distant'or q.fam.gen>2 and'line'or'legacy',aH)end
if j=='sp'then aS('kn_widow',{})elseif bB then aS('kn_far',{})end
if a.Map then a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
a.fire('begin')a.Pulse.inherit(aG,b,g,bB,qc)a.save()s.home('hero')return true
end
zOo[81]=function(g)if g.sch and eM(g)<=17 and not g.away then return g.sch==2 and d(-3927)or d(-3928)end
return G((g.away or eM(g)>=18)and oU[g.edu or 1]or CZ[g.edu or 1])end
zOo[82]=function(t,h,m,r,w)t:rect(h,m,r,12)w=(r-4)*W(w,0,100)//100
if w>0 then s.fill(h+2,m+2,w,8)end
end
zOo[83]=function(o)return a.money(o)..d(-825)end
zOo[84]=function(e,b,x,p)local q=a.st
local bh=p.town==b.town
local bB=not bh and aa.name(p)..d(-3930)..y.name(q.towns[p.town])..'.'e[#e+1]={'b',d(-3931),function()a.pay('hero',{b.town,'biz'},3*R,'family')
q.min=q.min+120
p.eve,p.seen,p.last=q.day,q.day,q.day
p.love=W(p.love+5,0,100)E.fx({mood=13})a.note(d(-3932))end,a.span(120)..' · '..a.money(3*R),bB or p.eve==q.day and d(-3933)or sE(120)or dP(3*R)or nil}
local c=E.town()e[#e+1]={'b',bh and d(-3934)or d(-3935),function()a.pay('hero',{b.town,'biz'},8*R,'family')p.gift,p.seen=q.day,q.day
p.love=W(p.love+8,0,100)a.note(d(-3936))
end,a.money(8*R),E.held(b)or(p.gift or-9)>q.day-7 and d(-3937)or not(y.has(c,'goods')or y.has(c,'food'))and d(-461)or dP(8*R)or nil}
if p.mate==1 then
e[#e+1]={'b',d(-3938),function()p.mate,p.love,p.home=2,W(p.love+6,0,100),b.home.plot
a.news({'0zZ','0zZ'},0,aa.pairs(p))end,nil,not(bh and iP())and d(-3940)or p.love<60 and d(-3941)or nil}
else
if not bh and iP()then
e[#e+1]={'b',d(-3942),function()a.pay('hero',{b.town,'biz'},15*R,'family')p.town,p.home,p.work=b.town,b.home.plot,sZ(c,p.n+q.day)p.love,p.seen=p.love-5,q.day
a.news({'0zd','0zd'},0,y.pair(c))
end,a.money(15*R),p.love<50 and d(-3944)or dP(15*R)or nil}end
if p.f~=(b.sex==2)then
e[#e+1]={'b',x.due and d(-3945)or x.want and d(-3946)or d(-3947),function()
if x.due then a.note(d(-3948)..P(1,(x.due-q.day)//7))else x.want=not x.want or nil end
end}end
end
e[#e+1]={'b',d(-3949),function()s.ask(d(-3950),d(-3951),d(-3949),function()hL({'0zm','0zm'})end)end}
end
zOo[85]=function()local e=pg()if a.st and a.st.hero and a.st.hero.dead then
table.insert(e,#e,{'b',d(-4022),s.link('heir')})end
return e
end
end
do
local Ai,Cg,a,fg,ku,lu,np,oV,pX,t0,t7,w8,wk,yS,yh,yn,zA,zZz=Sim.coldEnv[6431]()
zOo[86]=function(l)local k=pX(l)local nX,N=(k and l or''):match('()\n!(%d+)\n#%d+$')if nX and yh(l,k,3,nX-1)==tonumber(N)then return nX-1 end
end
zOo[87]=function(l)local da=fg(l)if not da then return end
local q=a.parse(l,3,da)if type(q)~='table'or type(q.v)~='number'then return end
if q.v>a.FORMAT then error(w8,0)end
while q.v<a.FORMAT do a.STEPS[q.v](q);q.v=q.v+1 end
local b=q.hero
if type(b)~='table'or type(q.towns)~='table'or not q.towns[b.town]or type(q.roads)~='table'or type(q.day)~='number'or type(q.y0)~='number'or type(b.pp)~='table'or type(b.cash)~='number'or type(q.land)~='string'then return end
if not a.W.sizeOf(q.sz or 3)or type(q.seed)~='number'or type(q.rng)~='number'
or type(q.min)~='number'or type(q.world)~='number'or type(b.did)~='table'or type(b.age0)~='number'or type(b.day0)~='number'or type(b.health)~='number'or type(b.bank)~='number'then return end
for z,c in ipairs(q.towns)do
if c.id~=z or type(c.cells)~='table'or type(c.plots)~='table'then return end
end
for B,bF in ipairs(q.roads)do
if not q.towns[bF[1]]or not q.towns[bF[2]]then return end
end
for B,rr in ipairs(q.diary or{})do if type(rr)~='table'then return end end
return q,da
end
zOo[88]=function(l,hL)local Y,q,fx=pcall(t7,l)if not Y and a.short(q)then
a.relief()Y,q,fx=pcall(t7,l)end
if not Y and a.short(q)and hL and a.st and not a.saveError and zZz.mI3==Ai()then
a.st,a.W.own,a.W.graph,a.W.riv,a.W.nets,a.Town.cache,a.U.hits=nil,nil,nil,nil,nil,{},{}
a.fire('drop')a.relief()Y,q,fx=pcall(t7,l)if not Y then a.U.home('start')end
end
return Y,q,fx
end
zOo[89]=function(be)a.saveError=true
a.note(a.L('Не удалось сохранить игру. Проверьте свободное место и повторите.','Save failed. Check free space and try again.'))
if a.Log then a.Log.err('save',be or'write failed')end
return false
end
zOo[90]=function(q)a.fire('load',q)a.W.size(q.sz)a.st,a.W.own,a.W.graph,a.Town.cache=q,nil,nil,{}a.W.riv,a.W.nets=nil,nil
if a.Map then a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
if a.TownArt then a.TownArt.forget()end
a.W.reach(-1)a.saveError,a.recovered=nil,nil
return true
end
zOo[91]=function(l)if not(ctx and ctx.storage)then return false end
local Y,q,da=Cg(l,true)if not Y or not q then return false end
if not yn(l:sub(3,da))then return yS()end
zA(q)wk()return true
end
zOo[92]=function()if not(ctx and ctx.storage)then return false end
local en=a.Log and a.Log.clock()local i,x,e,t=t0()e=e and true
for j=1,2 do
if i==true then i=ku(x)end
if i then
local Y,q=Cg(i,true)if not Y and a.short(q)then
a.noRoom=a.L('Не хватило памяти, чтобы открыть сохранение. Закройте игру и откройте снова.','Not enough memory to open the save. Close the game and open it again.')if a.Log then a.Log.err('load',q)end
return false
end
if not Y and q==w8 then
a.noRoom=a.L('Эту жизнь сохранила более новая версия игры. Обновите игру, чтобы открыть её.','This life was saved by a newer version of the game. Update the game to open it.')
if a.Log then a.Log.err('load',q)end
return false
end
if Y and q then
zZz.kM2=x
zA(q)wk()if a.Log then a.Log.took('load',en)end
if j==2 then
a.recovered=a.L('Загружена резервная копия.','Loaded the backup save.')a.note(a.recovered)end
return true
end
if a.Log then a.Log.err('load','invalid '..x)end
end
i,x=e,t
end
return false
end
zOo[93]=function()if ctx and ctx.storage then
for B,ab in ipairs({lu,np,oV})do pcall(ctx.storage.remove,ctx.storage,ab)end
end
zZz.qb1,zZz.kM2,zZz.iO0=nil,nil,false
a.fire('forgot')
end
end
do
local Cq,E,Im,J,M,P,V,W,a,aE,aN,ag,b5,bt,c9,cE,d,eo,f1,fS,fY,fe,fi,g4,gS,gi,h1,iP,ia,j1,kE,lO,lj,mW,ma,nQ,rx,y=Sim.coldEnv[6432]()
zOo[94]=function(z)
local l=lj(z)if l and aN(z)==0 then
local dj=true
for g in pairs(j1())do if h1(g)and lj(g)==l then dj=false end end
if dj then return end
end
local B,B,B,B,B,B,r,w=ia(z)local fW,L=fY()local eN,lZ=fe()if fW+r>eN then return d(-4264)end
if L+w>lZ then return d(-4265)end
end
zOo[95]=function(z,ea)local e,t=j1(),c9()local k=aN(z)e[z]=k+1
if k==0 then
local B,B,B,B,B,B,B,B,gA=ia(z)if gA>0 then t.w[z]=ea or gA end
if z==4 then a.st.hero.dress=100 end
end
end
zOo[96]=function(z)local e,t=j1(),c9()local k=aN(z)if k<=0 then return false end
local B,B,B,B,B,B,B,B,gA=ia(z)e[z]=k>1 and k-1 or nil
t.w[z]=k>1 and gA>0 and gA or nil
if k==1 then t.off[z]=nil end
return true
end
zOo[97]=function(c,z)local B,B,B,B,B,f=ia(z);return P(1,f*(30+a.hash(z+c.id,gS())%20)//100)end
zOo[98]=function(c,z)local b,t=a.st.hero,c9()local am=cE()if am then return am end
local f=Cq(c,z)if b.cash<f then return d(-4268)end
if aN(z)>0 then return d(-4275)end
local ae=lO(z,'H')and iP(c)if not ae and gi(z)then return d(-4276)end
local Fo=a.hash(z*3+c.id,gS()+1)%100<22
a.pay('hero',{c.id,'folk'},f,'goods')t.used[c.id*100+z]=true
if Fo then return d(-4277)end
if ae then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;return d(-4271)end
local B,B,B,B,B,B,B,B,gA=ia(z)b5(z,P(4,gA//2))return d(-4278)end
zOo[99]=function(z)local b,c=a.st.hero,E.town()
if aN(z)<=0 then return end
local u=kE:get(z)local av=a.T(u[1])..'. 'if z==2 then
local z8=V.by.medicine
local am=z8.test(b)if am then return am end
eo(z)return z8.run(b)end
if not lO(z,'n')then return end
local ar=u.fx or{}if ar.food and b.food>=96 and not ar.mood then return d(-4279)end
eo(z)if u.lottery then
local n=a.rnd(1000)local gI=(n<=2 and 250 or n<=12 and 40 or n<=50 and 10 or n<=143 and 3 or 0)*40
if gI==0 then E.fx({mood=-1});return av..aE(12+a.rnd(3))end
a.pay('world','hero',gI,'lottery')E.fx({mood=gI>=400 and 12 or 5})return av..a.money(gI)..d(-4280)
end
fi.fx(ar,c)av=av..a.T(u[2])..'.'if u.risk and a.rnd(100)<=u.risk[1]then fi.fx(u.risk[2],c);av=av..' '..a.T(u.risk[3])end
local dK=u.kids and a.st.fam and a.st.fam.kids
if dK and dK[1]then
for B,g in ipairs(dK)do if g.bond then g.bond=W(g.bond+u.kids,0,100)end end
av=av..d(-4281)end
if u.guide then
local bB,i,e=J.reach(b.town)for z,v in pairs(bB)do
if z~=b.town and not b.seen[z]then
if not i or v<bB[i]then i,e=z,i elseif not e or v<bB[e]then e=z end
end
end
for g=1,2 do
local o=a.st.towns[g==1 and i or e or 0]
if o then
local B,gX=y.rooms(o,b.home)local l=a.F(d(-4282),y.name(o),a.money(E.pay(o,1)),gX and a.money(gX)or d(-4283))bt({'12y','12y'},l)
av=av..(g==1 and d(-4285)or'; ')..l
end
end
end
return av
end
zOo[100]=function(z)local t,l=c9(),lj(z)if not l or aN(z)<=0 then return end
if h1(z)then
t.off[z]=true
local fW,L=fY()local eN,lZ=fe()if fW>eN or L>lZ then t.off[z]=nil;return d(-4286)end
else
t.off[z]=nil
for g in pairs(j1())do if g~=z and lj(g)==l then t.off[g]=true end end
if z==4 then a.st.hero.dress=100 end
end
end
zOo[101]=function(b,c,j,h)local F=Im(b,c,j,h)local T=b.job
if T and T.tier==1 and h1(3)then b.energy=M(100,b.energy+4)end
if T and aN(5)>0 and b.shifts%12==0 and b.skill<ag.tier[T.tier].top then b.skill=b.skill+1 end
if aN(6)>0 and b.shifts%3==0 then local t=c9();if t.mech<45 then t.mech=t.mech+1 end end
return F
end
zOo[102]=function(w)return P(160,g4:get(w.m).cost*45//1000//((iP(E.town())and a.House and a.House.has('garage'))and 2 or 1))end
zOo[103]=function(w)return P(120,g4:get(w.m).cost*(100+55*w.c)//1000)end
zOo[104]=function(z,eF,bQ)
if a.Games and a.Games[z]then return a.Games[z](eF,bQ)end
bQ(W(10+c9().mech+E.q(3)*8+E.q(4)*4+a.rnd(50),0,100))end
zOo[105]=function(bG)return bG<30 and 0 or bG<55 and 1 or bG<80 and 2 or 3 end
zOo[106]=function(k)local q=a.st;q.min=M(a.DAY,q.min+k)end
zOo[107]=function(c,D)local b,t=a.st.hero,c9()if b.cash<D.price then return a.F(d(-4292),a.money(D.price-b.cash))end
if#t.cars>=4 then return d(-4293)end
a.pay('hero',{c.id,D.new and'biz'or'folk'},D.price,'vehicle')t.cs[c.id*100+D.m]=2
t.cars[#t.cars+1]={m=D.m,c=D.cond,t=c.id,w=0}
t.car=#t.cars
bt({'136','136'},a.T(g4:get(D.m)[1])..', '..a.money(D.price))if D.said>D.cond then return a.F(d(-4295),D.said,D.cond)end
end
zOo[108]=function(j)local t,c=c9(),E.town()local w=t.cars[j]if not w or w.t~=c.id then return end
local ca=ma(w)local aA=c.biz>=ca and'biz'or c.folk>=ca and'folk'if not aA then return d(-4296)end
a.pay({c.id,aA},'hero',ca,'vehicle')table.remove(t.cars,j)t.car=t.cars[1]and 1 or nil
return a.F(d(-658),a.money(ca))end
zOo[109]=function(w)local b,c=a.st.hero,E.town()local k=rx(w)if w.c>=9 then return d(-1780)end
if b.cash<k then return a.F(d(-4297),a.money(k))end
a.pay('hero',{c.id,'biz'},k,'repair')w.c=M(10,w.c+4)return d(-4298)end
zOo[110]=function(w)
local q,b,t=a.st,a.st.hero,c9()if w.c>=9 then return d(-1780)end
if t.fix==q.day then return d(-4299)end
if b.energy<22 then return d(-4300)end
if q.min+120>a.DAY then return d(-466)end
t.fix=q.day
mW(120)b.energy=b.energy-12
fS(g4:get(w.m).k=='car'and a.rnd(3)>1 and'motor'or'wheel',{id='fix_home',lv=t.mech},function(bG)local k=f1(bG)
w.c=W(w.c+({-1,2,4,6})[k+1],1,10)t.mech=M(100,t.mech+k)a.note(k==0 and d(-4301)or a.F(d(-4302),k,w.c))
end)end
zOo[111]=function(o)if not o then local w=nQ();o=w and g4:get(w.m)end
if not o then return end
local di,b=a.BodyParts,a.st.hero
if o.k=='car'then return di.able(b,'drive')end
if o.k=='cart'and o.kg<=10 then return di.able(b,'cycle')end
return di.able(b,'see')
end
end
Sim.ov=zOo error('',0)
