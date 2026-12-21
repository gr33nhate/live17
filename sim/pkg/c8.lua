return{function()
do
local a=Sim
local d,s,E,w,J,am,_,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local as=s.screens
local V,L,N=a.clamp,math.min,math.max
local Q=40
local function co(n)return(n:gsub('%$(%d+)',function(k)return a.money(k*Q)end))end
local mb={left={}}a.End=mb
local function W()return a.st.hero end
local function dk(ah,cw)return function()s.go(ah,cw)end end
local function be(bB,...)if a.Press then a.Press.note('life',bB,0,...)else a.news(bB,0,...)end end
local function dc()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local ak=a.data(1368,49,49,nil)local function hA(ah)return a.readFile(ah)end
local ct
local function af()if not ct then
ct=hA('simkeep.txt')or{}for C,I in ipairs({'stars','slots','worlds'})do
if type(ct[I])~='table'then ct[I]={}end
end
end
return ct
end
local function mQ()return a.keepFile('simkeep.txt',a.dump(af()))end
local function p4()return hA('simhall.txt')or{}end
local function op(b)if b.name or not b.n then return b.name or{'02L','02L'}end
local i,e=_.pairs({f=b.sex==2,n=b.n,s=b.s})return{i[1]..' '..e[1],i[2]..' '..e[2]}end
local function tL(c)return(a.st.nn or 1)>1 and J.NATIONS[(J.natOf(c)+a.st.seed)%#J.NATIONS+1]end
local function CC(n)return string.format('%02d.%02d.%d',n.day%28+1,n.day%336//28+1,n.y0+n.day//336)end
local function qn()local q,b=a.st,W()return{seed=q.seed,n=op(b),c=w.pair(E.town()),cash=b.cash+b.bank,day=q.day,y0=q.y0}end
function mb.mark(f,y)dc().m[f]=y end
local function b7(c)local k=0;for C in pairs(c)do k=k+1 end return k end
local function cN(n,dS,r)return s.wrap(n,dS,r)[1]or''end
local function kX(n,h,m,r,dS,av)for j,P in ipairs(s.wrap(n,dS,r))do if j<=av then s.text(h,m,P,dS);m=m+dS+4 end end
return m
end
local Bx={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}local function fO(t,h,m,l,fJ)for x=fJ and 1 or 4,4 do
local g={}for j=1,22 do g[j]=(j%2==1 and h or m)+Bx[j]*l*x//400 end
t:polyline(g)end
end
local function gu(bP,at,aT,a8,cw)return function()s.ask(bP,at,aT,a8,cw,true)end end
local function jx(bP,ay,a8,q)return{'img',62,function(t,h,m,r)s.round(h,m,r,56)if a8 then s.foot(h,m,r,56);s.hit(h,m,r,56,a8);s.chevron(h+r-14,m+28)end
if q~=nil then fO(t,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,cN(bP,18,r-36),18)
s.text(h+10,m+30,cN(ay,15,r-36),15)end}end
for f in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[f]=true end
local function sU(b)local e=0;for C,y in pairs(b.fame or{})do e=N(e,y)end return e end
local function M()local b=W()local A=dc().m
return A.mayor and 1 or A.opus and 2 or(A.top or 0)>=50000*Q and 3 or(A.cell or 0)>=52 and 4
or(A.fame or 0)>=60 and 5 or b.cash+b.bank<40*Q and not(b.home and b.home.own)and 6 or 7
end
local function bt()local q,b,H=a.st,W(),dc()local A=H.m
local av,k=N(1,N(A.top or 0,b.cash+b.bank)//Q),0
while av>1 do av=av//2;k=k+1 end
k=L(20,b.dead.age//4)+L(15,k*9//10)+L(12,N(A.fame or 0,sU(b))//8)+(A.opus and 10 or 0)+(A.mayor and 8 or 0)+L(9,(q.fam and#q.fam.kids or 0)*3)+(H.ds==2 and 6 or 0)+b7(H.ad)*2-L(15,(A.cell or 0)//26)av=0
for C,g in ipairs(b.pp)do
if g.mate and g.mate>=2 then k=k+5 elseif not g.kin and g.rel>=70 then av=6 end
end
return V(k+av,1,100)end
local function rg(k)return k>=85 and d(-8941)or k>=65 and d(-8942)
or k>=45 and d(-8943)or k>=25 and d(-8944)or d(-8945)end
local function sQ(fH,aN,a9,bg)return a.cap(G(E.CAUSE[fH]or E.CAUSE.ill))..', '..G(aN)..(a9 and' ('..G(a9)..')'or'')..', '..a.years(bg)
end
local function kS(av)local v,F=a.st.diary or{},{}for j=#v,1,-1 do
local u=v[j]if#F>=av then break end
if u[2]=="life"and not u[5]then
local dt,dx=a.Press.line(u,true),a.Press.line(u,false)if dt==dx and type(u[3])~=type(u[4])then if a.ru then dx=''else dt=''end end
if#dt<170 and not dt:find('^Новый год')and not dx:find('^New year')then table.insert(F,1,{a.st.y0+u[1]//336,dt,dx})end
end
end
return F
end
local function Ce()local q,b,H=a.st,W(),dc()local v=b.dead
if not v or v.rec then return end
v.rec,H.k0,v.sc,v.came=true,M(),bt(),1+(q.fam and#q.fam.kids or 0)+N(0,b.fame and b.fame[v.town]or 0)*4
for C,g in ipairs(b.pp)do if g.rel>=30 then v.came=v.came+1 end end
if H.dk and not H.ds then H.ds=1 end
local c,cX,P=q.towns[v.town],q.y0+v.day//336,p4()P[#P+1]={n=op(b),f=b.sex==2,b=cX-v.age,d=cX,a=v.age,k=H.k0,ca=v.cause,sc=v.sc,c=w.pair(c),
l=tL(c),w=H.m.opus,x=kS(3)}if#P>24 then table.remove(P,1)end
a.keepFile('simhall.txt',a.dump(P))end
local CE=E.die
function E.die()CE();pcall(Ce)end
local function x7(f,b,b0)if f=='days'then return b0 elseif f=='mayor'then return b.mayor and 1 or 0 elseif f=='cash'then return b.cash
elseif f=='money'then return b.cash+b.bank elseif f=='seen'then return b7(b.seen)elseif f=='kids'or f=='grown'then
b0=0
for C,o in ipairs(a.st.fam and a.st.fam.kids or{})do if f=='kids'or a.st.day-o.b>=18*336 then b0=b0+1 end end
return b0
elseif f=='skill'then return b.skill elseif f=='edu'then return b.edu elseif f=='tier'then return b.mayor and 4 or b.job and b.job.tier or 0
elseif f=='fame'then return sU(b)elseif f=='home'then return b.home and b.home.own and 1 or 0 end
return E.age()end
local function wI(H)local b=W();return not H.dk and not b.dead and a.st.day-b.day0<=90 and#H.heads==0 end
local function CA(H,b)local v=ak:get(22)[H.dk]
local f,b0,ds=v[1],a.st.day-H.dd,v[6]or 0
if f=='pure'and b.jail or f=='home'and b.town~=H.dc or f=='free'and b.job then return false end
if x7(v[4],b,b0)>=(f=='road'and H.dn or v[5])then return true end
if ds<0 and b0>-ds or ds>0 and E.age()>=ds then return false end
end
local function CB(j)local q,b,H=a.st,W(),dc()if not wI(H)then return end
H.dk,H.dd,H.dc,H.dn=j,q.day,b.town,L(12,N(3,#q.towns-1))local v=ak:get(22)[j]if j==1 then
a.pay('hero',{b.town,'folk'},b.cash,'gift');a.pay('bank',{b.town,'folk'},b.bank,'gift')
end
be({'2Bo','2Bo'},v[2],{co(v[3][1]),co(v[3][2])})a.save()end
as.dares=function()local H,q,R=dc(),af().stars,ak:get(22)local cr,n=wI(H),R[H.dk]local e={{'h',d(-8947)},{'s',d(-8948)..b7(q)..d(-1322)..#R},
{'t',n and(H.ds==2 and d(-8949)or H.ds==1 and d(-8950)or d(-8951))..G(n[2])..'. '..co(G(n[3]))or cr and d(-8952)
or d(-8953)}}for j,v in ipairs(R)do
local ah,bJ=G(v[2]),co(G(v[3]))e[#e+1]=jx(ah,bJ,cr and gu(ah..'?',bJ,d(-8954),CB,j),q[v[1]]and true or false)
end
return e
end
local function r3(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function xf(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local function r2(z)for C,i in ipairs(ak:get(23))do if i[1]==z then return i end end end
local function r1(i,H,b)return not(i[1]=='clean'and H.dirty)and L(100,x7(i[5],b)*100//i[6])or 0 end
local function BV(i)local H=dc()if#H.al>=3 or W().dead then return end
if r1(i,H,W())>=100 then a.note(d(-8955));return end
H.al[#H.al+1]=i[1]be({'2By','2By'},i[2],r3(i))a.save()end
as.aims=function()local H,b=dc(),W()local e,cg={{'h',d(-8957)},{'s',d(-8958)..#H.al..d(-7628)}},{}
for C,z in ipairs(H.al)do
local i,v=r2(z),H.ad[z]cg[z]=true
e[#e+1]={'s',G(i[2])..': '..G(r3(i))..' '..xf(i)}local y=r1(i,H,b)e[#e+1]={'bar',v and d(-8959)..v or'',v and 100 or y,v and''or i[1]=='clean'and H.dirty and d(-8960)or y..'%'}
end
if#H.al>=3 or b.dead then
e[#e+1]={'t',d(-8961)}
return e
end
e[#e+1]={'t',d(-8962)..(3-#H.al)..d(-8963)}for C,i in ipairs(ak:get(23))do
if not cg[i[1]]then
local ah,bJ=G(i[2]),G(r3(i))
e[#e+1]=jx(ah..' · '..xf(i),bJ,gu(ah..'?',bJ..d(-8964),d(-5262),BV,i))end
end
return e
end
as.obit=function()local q=a.st
local b=q and q.hero
local v=b and b.dead
if not v then return{}end
return{{'img',684,function(t,C,m)local H,vF=dc(),a.Ties
local D,c,cX,k=ak:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,m,d(-8965),28,true)t:line(10,m+36,470,m+36);t:line(10,m+39,470,m+39);t:line(10,m+65,470,m+65);t:line(10,m+572,470,m+572)
s.mid(0,480,m+43,w.name(c)..' · '..cX..d(-8966),16)local n=G(D[(cX+v.age)%2+1])s.mid(0,480,m+74,n,s.width(n,26)<=440 and 26 or 20,true)local bC=m+114
t:rect(14,bC,152,166);t:rect(17,bC+3,146,160)a.Face.hero(t,20,bC+5,1.38)
s.bold(180,bC,cN(E.name(),22,284),22)s.text(180,bC+30,(cX-v.age)..' — '..cX,19)kX(sQ(v.cause,w.pair(c),tL(c),v.age)..'.',180,bC+58,284,18,3)s.text(180,bC+134,d(-8967)..(v.came or 1)..d(-8968),18)
bC=kX(G(D[3]),16,bC+176,448,18,3)+4
local ac,i,e=pcall(vF and vF.words)if not(ac and type(i)=='table')then
for C,g in ipairs(b.pp)do if not g.kin and not g.mate and g.rel>=60 and(not e or g.rel>e.rel)then e=g end end
i=e and d(-8969).._.name(e)..'.'
e=nil
end
for C,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bC=kX(G(p),16,bC,448,18,3)+4 end
for C,u in ipairs(kS(4))do
if bC<m+500 then s.bold(16,bC,u[1]..'',16);bC=kX(a.L(u[2],u[3]),74,bC,390,16,2)+3 end
end
local aC,h9={},0
for C,g in ipairs(b.pp)do h9=h9+(g.lent or 0)end
if h9>0 then aC[1]=d(-8970)..a.money(h9)end
for C,a8 in ipairs(mb.left)do aC[#aC+1]=a8()end
if aC[1]and bC<m+520 then kX(d(-8971)..table.concat(aC,', ')..'.',16,bC+2,448,17,2)end
s.bold(16,m+582,cN(rg(k),20,350),20);s.bold(376,m+578,k..'/100',28)
for j=0,4 do fO(t,34+j*40,m+636,15,k>=10+j*18)end
if H.dk then s.text(230,m+626,cN(G(ak:get(22)[H.dk][2])..(H.ds==2 and d(-8972)or d(-8973)),17,236),17)end
end}}end
local nb=2
local function qi(b3)return function()nb,s.page=b3,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
local nV=as.dead
as.dead=function()local q=a.st
local b=q and q.hero
local az=nV()local v=b and b.dead
if not v then return az end
local c,cX=q.towns[v.town],q.y0+v.day//336
local e={{'h',d(-989)},{'h',E.name()},{'t',(cX-v.age)..' — '..cX..'. '..sQ(v.cause,w.pair(c),tL(c),v.age)..'.'},
{'t',d(-8974)..a.money(b.cash+b.bank)..'.'},{'gap',8}}e[#e+1]={'b',d(-8975),dk('mortality')}for j=1,#az-1 do if az[j][1]=='b'then e[#e+1]=az[j]end end
e[#e+1]={'g',{d(-8976),dk('obit')},{d(-8977),qi(2)},
{d(-8978),function()s.home('start');s.go('creator')end},{d(-8979),function()s.home('start')end}}return e
end
local function br(u)return V(W().cash//1000*u[2],u[3]*Q,u[4]*Q)end
local function aO(y,i,t)return(G(y):gsub('{([nmg])}',function(f)if f=='n'then return G(i.n)elseif f=='g'then return t or''end
return i.w and G(i.w)or i.sr and d(-8980)or a.money(i.v or 0)end):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1'))
end
local function an(u,i)local b,H,A=W(),dc(),u.m
a.Self.apply(u,{as={st='_',m='_',cash='_'},why='ill',floor=12})H.hon=V(H.hon+(u.hon or 0),-100,100)H.relic=u.relic or H.relic
if u.st then b.stats=b.stats or{4,4,4,4,4,4};b.stats[u.st]=b.stats[u.st]+1 end
if u.will then H.will={k=u.will,n=u.will=='rich'and i.v or 50,by=a.year()+10}end
if not A then return end
local f=A[1]local k=f=='g'and(A[2]+a.rnd(A[3]))*Q or f=='v'and i.v or br(A)if f=='f'and b.cash<k then return end
if f=='l'or f=='f'then
k=L(k,b.cash)a.pay('hero',{b.town,'folk'},k,'legacy')
else a.pay('world','hero',k,'legacy')end
return a.money(k)end
local function sp(i,D)local b=W()if D.pay then
if b.cash<i.v then a.note(a.F(d(-256),a.money(i.v)));return false end
a.pay('hero',{b.town,'biz'},i.v,'legacy')
end
local l=D.try and(a.rnd(100)<=V(D.try[2]+(b.stats and b.stats[D.try[1]]or 4)*6,8,93)and D.ok or D.no)or D.luck and(a.rnd(100)<=D.luck and D.ok or D.no)or D
local t=an(D,i)if l~=D then t=an(l,i)or t end
return aO(l.x,i,t)end
local i_='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local pc=setmetatable({t=function(i)return aO(ak:get(i.i).t,i)end,x=function(i)return aO(ak:get(i.i).x,i)end},{__index=function(C,f)local i=f=='o'and a.st.scenes[1].a
local D={}for j,p in ipairs(i and ak:get(i.i).o or D)do D[j]={function()return aO(p.l,i)end,function()return sp(i,p)end}end
return i and D
end})for z in i_:gmatch('%S+')do am.def(z,pc)end
local function aM(z,i)i.i=31+#i_:sub(1,i_:find(z,1,true)):gsub('%S+','')return am.push(z,i)end
local BD={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local function Cp(H,b)local q=a.st
local Y,m,x=q.day,a.year(),H.heads[#H.heads]if b.jail and H.will then H.will.bad=true end
if b.jail or b.army or am.waiting()>0 then return end
local i,r,z=x and{n=x.n,f=x.f},H.will,nil
if not x then
elseif H.due and Y>=H.due then
local k=b.cash//Q*3
local n=k>=100000 and 10000 or k>=10000 and 1000 or 100
i.v=N(2000,L(1000000,(k+n//2)//n*n))*Q
if aM('dy_will',i)then H.due=nil end
return
elseif H.r2 and Y>=H.r2 then if aM('dy_relic',i)then H.r2=nil end return
elseif r and(r.k=='rich'and b.cash+b.bank>=r.n or r.k=='fame'and(b.fame and b.fame[b.town]or 0)>=r.n or r.k=='pure'and not r.bad and m>=r.by)then
if aM('dy_done',i)then H.will=nil;be({'2CL','2CL'})end
return
elseif r and(r.bad or m>r.by)then if aM('dy_fail',i)then H.will=nil end return end
if Y-b.day0<150 or a.hash(q.seed,Y,93)%6>0 then return end
local F={}
if x and Y-(H.fd or-999)>500 then
for f in('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+')do if not H.used[f]then F[#F+1]=f end end
end
if F[1]then
z=F[a.rnd(#F)]i.v=br({0,30,12,2500})if z=='dy_cousin'or z=='dy_rumble'then
local l=a.rnd(384)
i.f,i.n=l%2==0,op({sex=l%2+1,n=l%12+1,s=l//12%16+1})end
if aM(z,i)then H.fd,H.used[z]=Y,1 end
return
end
if Y-(H.wd or-999)<=420 then return end
for j,u in ipairs(H.tr or{})do
if(H.used['t'..j]or 0)<2 then
for f in(m<u.b and'wo_seer'or m<u.d and''or BD[u.k]..(m-u.d<55 and m-u.d>=3 and'wo_old 'or'')..'wo_ghost'):gmatch('%S+')do
if not H.used[f]and(f~='wo_work'or u.w)then F[#F+1]=f;F[#F+1]=j end
end
end
end
if not F[1]then return end
local l=a.rnd(#F//2)*2
z,l=F[l-1],F[l]local u=H.tr[l]if aM(z,{n=u.n,f=u.f,v=z=='wo_chest'and(90+a.rnd(200))*Q or br({0,20,6,300}),w=z=='wo_work'and u.w or nil,sr=z=='wo_seer'or nil})then
H.wd,H.used[z],H.used['t'..l]=Y,1,(H.used['t'..l]or 0)+1
be({'2CM','2CM'},u.n)end
end
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H=dc()local A=H.m
A.top,A.fame,A.cell,A.mayor=N(A.top or 0,b.cash+b.bank),N(A.fame or 0,sU(b)),(A.cell or 0)+(b.jail and 1 or 0),A.mayor or b.mayor and true
H.dirty=H.dirty or b.jail and true
local l=H.dk and not H.ds and CA(H,b)if l or l==false and not H.ds then
local v,n=ak:get(22)[H.dk],af().stars
H.ds=l and 2 or 1
if l then
n[v[1]]=(n[v[1]]or 0)+1
mQ()a.Self.fame(b.town,8)be({'2CN','2CN'},v[2])
end
a.note(l and d(-8984)..G(v[2])..d(-8985)or d(-8986)..'. '..G(v[2])..d(-8987))
end
for C,z in ipairs(H.al)do
local i=not H.ad[z]and r2(z)if i and r1(i,H,b)>=100 then
H.ad[z]=a.year()be({'2CS','2CS'},i[2],E.STATS[i[4]][1])
end
end
Cp(H,b)end)local tb
a.on('begin',function()local q=a.st
local b=q and q.hero
if not b then return end
local H,P,f=dc(),p4(),af()H.tr={}for B=1,L(4,#P)do
local u=P[a.hash(q.seed,q.day,B)%#P+1]local jb=G(u.n)==G(op(b))for C,p in ipairs(H.tr)do jb=jb or p.n==u.n end
if not jb then H.tr[#H.tr+1]={n=u.n,f=u.f,b=u.b,d=u.d,k=u.k,w=u.w}end
end
if tb then return end
for j=#f.worlds,1,-1 do if f.worlds[j].seed==q.seed or j<#f.worlds-6 then table.remove(f.worlds,j)end end
f.worlds[#f.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=w.pair(q.towns[1])}
mQ()end)local D3=J.make
function J.make(cf,cX,f0)local r=mb.world
mb.world=nil
local ke=r and r.y0==cX and r.nn==f0
if ke then J.size(r.sz)end
return D3(ke and r.seed or cf,cX,f0)end
local BK={14,16,8,-18,8,0,3}local fr=a.Family
local bv=fr and fr.continueAs
if bv then function fr.continueAs(j)local q=a.st
local az=q.hero
local v=az.dead
tb=true
local l=bv(j)tb=nil
if not(l and v)then return l end
local H,b=dc(),W()local cX,f=q.y0+v.day//336,H.k0 or 7
H.heads[#H.heads+1]={n=op(az),f=az.sex==2,b=cX-v.age,d=cX,age=L(70,v.age),look=az.look,k=f,w=H.m.opus}
if#H.heads>8 then table.remove(H.heads,1)end
H.hon=V(H.hon+BK[f],-100,100)a.Self.fame(b.town,H.hon//4)b.stats=b.stats or{4,4,4,4,4,4}if H.hon>=50 or H.hon<=-50 then b.stats[H.hon>0 and 5 or 1]=L(10,b.stats[H.hon>0 and 5 or 1]+1)end
for C,z in ipairs(H.al)do
local i=H.ad[z]and r2(z)if i then
b.stats[i[4]]=L(10,b.stats[i[4]]+1)be({'2CT','2CT'},E.STATS[i[4]][1],i[2])end
end
H.m,H.will,H.k0,H.al,H.ad,H.dirty,H.dk,H.ds,H.due,H.r2={},nil,nil,{},{},nil,nil,nil,q.day+5,q.day+60
a.save()return true
end end
as.clan=function()local H=dc()local l,r,mM=H.relic,H.will,H.hon
local e={{'h',d(-8990)..E.name():match('%S+$')},{'s',d(-3641)..#H.heads+1},{'bar',d(-8991),(mM+100)//2,mM..''}}
if l then
e[4]={'s',d(-8992)..(l=='watch'and d(-8993)or l=='ring'and d(-8994)or d(-8995))}end
if r then
e[#e+1]={'t',(r.k=='rich'and d(-8996)..a.money(r.n)or r.k=='fame'and d(-8997)
or d(-8998))..d(-8999)..r.by..d(-9000)}end
e[#e+1]={'b',d(-9001),dk('legacy')}for j=#H.heads,1,-1 do
local p=H.heads[j]
e[#e+1]={'img',120,function(t,h,m,hK)s.round(h,m,hK,112)t:rect(h+8,m+6,92,100)a.Face.who(t,h+10,m+8,0.8,p)s.bold(h+114,m+10,cN(G(p.n),20,hK-122),20)s.text(h+114,m+38,cN(p.b..' — '..p.d..' · '..G(ak:get(23+p.k)[4]),18,hK-122),18)if p.w then kX('«'..G(p.w)..'»',h+114,m+64,hK-124,16,2)end
end}end
return e
end
local function q1(i)local j,o,f=i[2],ctx.storage,af()local x='sim'..j..'.txt'local az=f.slots[j]local ju=az and az.alt
if i[1]==1 then
local jS=az and not ju or nil
if not(a.save()and a.writeFile(jS and x..'b'or x,a.saved()))then
a.note(d(-9002));return
end
local pR=qn()pR.alt=jS
f.slots[j]=pR
if not mQ()then
f.slots[j]=az
a.note(d(-9003));return
end
a.note(d(-9004)..j..'.')return
elseif i[1]==2 then
if j==0 then a.forget()else pcall(o.remove,o,x);pcall(o.remove,o,x..'b')end
f.slots[j]=nil
else
local ac,n=pcall(o.read,o,ju and x..'b'or x)if not(j>0 and ac and a.restore(n)or j==0 and a.load())then
a.note(d(-9005))
return
end
f.slots[0]=qn()s.home(W().dead and'dead'or'hero')end
if not mQ()then a.note(d(-9003))end
end
local function by(i)return function()q1(i)end end
as.slots=function()local FX=af().slots
local b=a.st and a.st.hero
local cB=b and not b.dead
local e={{'h',d(-9006)}}for j=0,5 do
local n=j==0 and cB and qn()or FX[j]local bJ,t=n and G(n.n)..', '..CC(n),{'g'}e[#e+1]={'s',(j==0 and d(-9007)or d(-9008)..j)..': '..(n and bJ..' · '..G(n.c)..' · '..a.money(n.cash)or d(-9009))}
if n and not(j==0 and cB)then
t[2]={d(-9010),gu(d(-9011)..j..'?',d(-9012),d(-9010),q1,{0,j})}
end
if cB and j>0 then
t[#t+1]={d(-9013),n and gu(d(-9014)..j..'?',bJ..d(-9015),d(-9016),q1,{1,j})or by({1,j})}end
if n and(j>0 or not cB)then
t[#t+1]={d(-9017),gu(d(-9018),bJ..d(-9019),d(-9017),q1,{2,j})}end
if t[2]then e[#e+1]=t end
end
return e
end
a.on('saved',function()
local q=a.st
local A=af().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
ct.slots[0]=qn()mQ()end
end)a.on('forgot',function()af().slots[0]=nil
mQ()end)local function xW(u)return sQ(u.ca,u.c,u.l,u.a)end
local function GC(u)
local U=a.Create
mb.world,U.year,U.nations,U.code=u,u.y0,u.nn,''s.home('start');s.go('creator')end
as.roster=function()local R=nb==1 and af().worlds or p4()local e={{'h',d(-9020)},s.tabs({d(-9021),d(-9022)},nb,function(f)qi(f)()end)}
if not R[1]then
e[3]={'t',nb==1 and d(-9023)or d(-9024)}end
for j=#R,1,-1 do
local u=R[j]local n=nb==1 and d(-9025)..u.nn..' · #'..u.seed or xW(u)
e[#e+1]=nb==1 and jx(G(u.n)..'  ·  '..u.y0,n,gu(G(u.n)..'?',n,d(-9026),GC,u))or jx(G(u.n)..' ('..u.b..' — '..u.d..')',n,dk('bio',j))end
return e
end
as.bio=function(j)local u=p4()[j]if not u then return{{'h',d(-9027)}}end
local e={{'h',d(-9028)},{'t',G(u.n)..' ('..u.b..' — '..u.d..'), '..G(ak:get(23+u.k)[4])..'. '..xW(u)..'.'},{'t',rg(u.sc)..': '..u.sc..'/100.'},{'t',u.w and'«'..G(u.w)..'»'or''}}for C,A in ipairs(u.x)do local n=a.L(A[2],A[3]);if n~=''then e[#e+1]={'s',A[1]..' · '..n}end end
return e
end
local function F5(f,b)local k=0
for C,g in ipairs(b.pp)do if g.mate then k=9 elseif not g.kin then k=k+1 end end
return({b.home,b.job or b.mayor,b.shifts>=6,b.cash+b.bank>=50*Q,b.edu>=2 or b.learnt>0,k>=2,k>=9 or#dc().al>=3 or b.home and b.home.own})[f]
end
local function eX(k)return function()s.stack[#s.stack][2]=k;s.page=1 end end
as.help=function(f)local R=ak:get(21)if not f then
return{{'h',d(-9029)},{'img',560,function(C,h,m,r)local bl=(r-8)//2
for j,v in ipairs(R)do
local ba,a7=h+(j-1)%2*(bl+8),m+(j-1)//2*56
s.round(ba,a7,bl,50);s.foot(ba,a7,bl,50)s.bold(ba+8,a7+3,cN(G(v[1]),17,bl-14),17)s.text(ba+8,a7+27,cN(G(v[2]),14,bl-14),14)s.hit(ba,a7,bl,50,eX(j))end
end}}end
local e,b={{'h',G(R[f][1])}},a.st and a.st.hero
local cB,k6=b and not b.dead,0
for j,n in ipairs(ak:get(f))do
if f>1 then e[#e+1]={'t',co(G(n))};e[#e+1]={'gap',8}else
local bM=cB and F5(j,b)e[#e+1]={'img',30,function(t,h,m)t:rect(h,m+2,20,20)if bM then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,co(G(n[1])),20)end}if not bM and k6<4 then e[#e+1]={'s',co(G(n[2]))}end
if not bM then k6=k6+1 end
end
end
e[#e+1]={'g',{d(-9030),eX(nil)},{d(-9031),eX(f%#R+1)}}return e
end
as.menu=function()local q=a.st
local cB=q and q.hero and not q.hero.dead
return{{'h',d(-9032)},{'b',d(-9006),dk('slots')},
{'b',d(-9033),qi(1)},{'b',d(-9029),dk('help')},{'b',d(-9034),function()a.setLang(not a.ru)end},{'b',d(-784),dk('log')},
{'b',d(-9035),dk('creator')},{'b',d(-9036),function()if not cB or a.save()then s.home('start')end end},{'b',d(-9037),function()if cB and not a.save()then return end
a.note(d(-9038))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-9039)..q.seed or'')..' · '..a.memKB()..' KB'}}end
local F1=as.start
as.start=function()local e=F1()table.insert(e,{'g',{d(-9006),dk('slots')},{d(-9020),qi(2)},
{d(-9029),dk('help')},{a.ru and'English'or'Русский',function()a.setLang(not a.ru)end},{d(-9040),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-9038));pcall(ctx.quit,ctx)end}})
return e
end
local k=#s.dealsMore
s.dealsMore[k+1]={{'2Bz','2Bz'},'aims'}s.dealsMore[k+2]={{'2Bp','2Bp'},'dares'}s.dealsMore[k+3]={{'2DH','2DH'},'clan'}end
do
local a=Sim
local d,s,E,w,_,am,J,ai=a.L,a.U,a.Hero,a.Town,a.People,a.Scene,a.W,a.rnd
local V,L,N,G=a.clamp,math.min,math.max,a.T
local function W()return a.st.hero end
local function Y()return a.st.day end
local ak=a.data(1417,76,76,nil)local function dc()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+ai(120)}};q.dr=H end
return H
end
local function be(j,c)local g=ak:get(76)[j];a.Press.note('life',{g[1],g[2]},0,{c[1],c[2]})end
local function aO(y,i,n)
local gO=G(y)if gO:find('{',1,true)then
local j,o,A=(i.f and 12 or 0)+(i.n or 1),ak:get(75),i.m
A=type(A)=='number'and a.money(A)or G(A)or''gO=gO:gsub('{(%a)}',{n=i.n and _.name(i)or'',g=o[1][j],v=o[2][j],m=A,s=a.money(n or i.v or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return(gO:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
local function f3(j,aI)return ai(100)<=(j>0 and V(aI+(E.q(j)+5)*6,8,92)or aI)end
local function br(dA,ed,av)return N(ed*40,L(W().cash//100*dA,av*40))end
local function bz(x)return{f=x,n=ai(12),s=ai(16),age=N(18,E.age()+ai(21)-9)}end
local function eu(i,zS,ie,xP)local c=a.st.towns[zS]local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=zS,rel=ie,met=Y(),last=Y(),lent=0,home=0,work=0,dr={xP[1],xP[2]}}
local k,A=0,0
for j=1,#c.plots do
if w.isOpen(c,j)then
local f=w.at(c,j)if f.cap>0 then k=k+1;if ai(k)==1 then g.home=j end end
if f.jobs>0 then A=A+1;if ai(A)==1 then g.work=j end end
end
end
if _.add(g,true)then return _.name(g)end
end
local function hh(r)return N(a.Body.craft(r.c[1]),a.Body.craft(r.c[2])*8//10)end
local function aX(v)return V(28+(E.q(ak:get(v.k).b[2])+5)*6,10,90)end
local aM,aD
local function an(u,i,M)if not u then return''end
local b,H,F=W(),dc(),{}local v,D,h=H.d,H.o,H.z
local n=u.gain==1 and(i.v or 0)or u.gain and(u.gain[1]+ai(u.gain[2])*100)*40 or 0
local o=u.cost and L(b.cash,u.cost>1 and u.cost*40 or i.v or 0)or u.part and L(b.cash,br(10,5,3000))or 0
if o>0 then a.pay('hero',u.part and'world'or{b.town,'folk'},o,'dream')end
if n>0 then a.pay(a.st.towns[b.town].folk<n and'world'or{b.town,'folk'},'hero',n,'dream')end
a.Self.apply(u,{as={satiety='food',gain='_',cost='_',part='_',q='_',cash='_',fund='_'},floor=8})F[1]=u.x and aO(u.x,i,n)o=u.fund and v and u.fund*40
if o then
if o<0 then o=-L(v.fund,-o);if o<0 then a.pay('world',{v.home,'folk'},-o,'dream')end end
v.fund=v.fund+o
if o~=0 then F[#F+1]=(o>0 and'+'or'-')..a.money(math.abs(o))..d(-9596)end
end
o=u.fame
if o then F[#F+1]=d(-9597)..(o>0 and'+'or'')..o..'.'end
o=u.q
if o and M==1 then
D.q=V(D.q+o,0,100)F[#F+1]=o>0 and d(-9598)or o<0 and d(-9599)or nil
elseif o and M==2 then
h.q=V(h.q+o,0,100)if o>0 then F[#F+1]=d(-9600)end
elseif o and v then v.q=V(v.q+o,0,100)end
if u.dust and v then v.pr,v.since=L(100,v.pr+u.dust),Y()end
D.pr,h.fin=u.pr or D.pr,u.fin or h.fin
if u.kin then
local ah=eu(i,b.town,u.rel,u.kin)if ah then F[#F+1]=a.F(d(-8565),ah)end
end
o=u.finish
if o then
local r=ak:get(42+D.k)local p=D.q+ai(17)-9
local x=p>=80 and 3 or p>=48 and 2 or 1
local cd,a9=({4,18,40})[x],J.natOf(E.town())
D.fin,D.turn=x,nil
for C,c in ipairs(a.st.towns)do
if J.natOf(c)==a9 then a.Self.fame(c.id,o==2 and cd//4 or c.id==b.town and cd or cd//2)end
end
D.inc,D.left=(({1,10,35})[x]+hh(r)//8*x)*40,({40,250,700})[x]E.fx({mood=({-8,15,35})[x]})if x>=2 then a.End.mark('opus',{r.t[1],r.t[2]})end
be(4-x,r.t)F[#F+1]=G(r.r[x])..(o==2 and d(-9601)or'')end
return table.concat(F,' ')end
local it={}for j=1,3 do
it[j]={function(i)return aO(ak:get(i.key).o[j][1],i)end,function(i)
local D,H=ak:get(i.key).o[j],dc()local l,v=D[2],H.d
if l then
if not v or v.st then return''end
local ac=l[1]==0 or f3(l[1],l[2])v.q=V(v.q+(ac and l[3]or l[4]),0,100)l=an(ac and l[5]or l[6],i)return aO((ac or not D[4])and D[3]or D[4],i)..(l~=''and' '..l or'')..' '..aD(12)
end
l=D.c
l=an((not l or f3(l[1],l[2])and(not l[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return l end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(l)return false
end}end
local o5={o=it,who=function(i)return i.n and i end,
t=function(i)return G(i.g and ak:get(37).t[i.g]or ak:get(i.key).t)end,x=function(i)return aO(i.g and ak:get(30+i.id)[i.g]or ak:get(i.key).x,i)end}am.def('dr3',o5)am.def('dr2',setmetatable({o={it[1],it[2]}},{__index=o5}))function aM(I,i)i.key=I;return am.push('dr'..#ak:get(I).o,i)end
local function wz(v)local F,fF,b,f9={},true,W(),ak:get(42)for C,o in ipairs(ak:get(v.k).ch[v.ch][3])do
local f,k,y,aN=o[1],o[2],0,nil
if f=='fund'then y,k=v.fund,k*40
elseif f=='fame'then aN=v.home;y=N(0,b.fame and b.fame[aN]or 0)elseif f=='pals'then for C,g in ipairs(b.pp)do if not g.kin and(g.rel or 0)>=35 then y=y+1 end end
elseif f=='craft'then for C,p in pairs(b.crafts or{})do y=N(y,p//100)end
elseif f=='fight'then y=a.Body.craft(24)elseif f=='wins'then y=a.st.mil and a.st.mil.rw or 0
elseif f=='seen'then
for C in pairs(b.seen)do y=y+1 end
k=L(k,N(2,#a.st.towns*k//18))elseif f=='fit'then y=b.health
elseif f=='days'then y=L(k,Y()-v.since)else aN=f=='here'and v.c or v.home;y=b.town==aN and not a.st.way and 1 or 0 end
F[#F+1]={G(f9[f])..(aN and w.name(a.st.towns[aN])or''),y,k,f=='fund'}if y<k then fF=false end
end
return F,fF
end
function aD(cq,h,m)
local H,b,by,q=dc(),W(),Y(),a.st
local v,D,n=H.d,H.o,H.z
local aG=not m and(cq==4 and h*60+60 or cq==11 and 240-h*60)if aG and(b.jail or b.army or q.way)then return d(-8610)end
if aG and q.min+aG>a.DAY then return d(-466)end
if v and v.st then v=nil end
local r=v and ak:get(v.k)if cq==1 then
if H.d then return end
H.d={k=h,ch=1,pr=0,fund=0,q=50,p=bz(h~=2 and ai(2)==1),home=b.town,c=b.town,since=by,rest=0,did=-99}if h==2 then aD(15)end
be(4,ak:get(h).t)elseif cq==2 and v then
if v.fund>0 then a.pay('world','hero',v.fund,'dream')end
E.fx({mood=-10})be(5,r.t)H.d,H.free=nil,by+336
elseif cq==3 and v then
h=L(h,b.cash)if h<=0 then return d(-9602)end
a.pay('hero','world',h,'dream')v.fund=v.fund+h
elseif cq==4 and v and by>=v.rest and by-v.did>=10 and v.pr<100 then
local u=h*8+2
if b.energy<u+6 then return d(-1448)end
q.min,v.did=q.min+(aG or 0),by
E.fx({energy=-u})if h==1 then v.pr=L(100,v.pr+12);return d(-9603)end
if ai(100)<=aX(v)then v.pr=L(100,v.pr+30);v.q=L(100,v.q+1);return d(-9604)end
v.pr=N(0,v.pr-4)E.fx({mood=-6})return d(-9605)elseif cq==5 and v and v.pr>=100 and by>=v.rest and am.waiting()==0 and select(2,wz(v))then
local g=v.p
v.need=0
for C,o in ipairs(r.ch[v.ch][3])do if o[1]=='fund'then v.need=o[2]*40 end end
if aM(2+v.k*4+v.ch,{f=g.f,n=g.n,s=g.s,age=g.age,c=v.k==2 and v.c or v.home})and h then s.go('scene')end
elseif cq==14 then s.go(h,m)elseif cq==15 then
local R,a9={},J.natOf(q.towns[v.c])for C,c in ipairs(q.towns)do if c.id~=v.c and J.natOf(c)==a9 and not(q.tl and q.tl[c.id]or{}).gone then R[#R+1]=c.id end end
if R[1]then v.c=R[ai(#R)]end
elseif cq==16 then
r=ak:get(42+D.k)local av=42+hh(r)*45//100
D.did,D.pr=by,D.pr+h
if m<0 or D.q<av then D.q=V(D.q+(m<0 and m or L(m,av-D.q)),0,100)end
a.Body.gain(r.c[1],60)if D.pr>=100 then D.pr,D.turn=100,by+1 end
elseif cq==6 then H.past[#H.past+1]={H.d.k,H.d.st};H.d=nil
elseif cq==7 then H.o={inc=D.inc,left=D.left}elseif cq==8 then h.auto=not h.auto or nil
elseif cq==9 then
r=ak:get(42+h)if D.k and not D.fin or hh(r)<35 then return end
H.o={k=h,st=1,pr=0,q=38+hh(r)//8,inc=D.inc,left=D.left}
be(6,r.t)elseif cq==11 and D.k and not D.fin and not D.turn and by-(D.did or-99)>=7 then
r=ak:get(42+D.k)local k,p=br(2,6,400),D.q
if h==3 and b.cash<k then return a.F(d(-256),a.money(k))end
if h<3 and b.energy<20 then return d(-9606)end
q.min=q.min+aG
if h==3 then
a.pay('hero',{b.town,'folk'},k,'dream')D.did,D.q=by,L(100,p+4)return(p>=70 and d(-9607)or p>=48 and d(-9608)
or d(-9609))..d(-9610)..D.q..'/100.'end
E.fx({energy=h==1 and-12 or-14})k=hh(r)if h==1 then
p=ai(100)<=35+k//2+(E.q(6)+5)*2
aD(16,5+k//34,p and 2 or 0)return p and d(-9611)or d(-9612)
end
p=ai(100)<=62-k//3
aD(16,10+k//25,p and-2 or 0)return p and d(-9613)or d(-9614)elseif cq==12 and v then
local dJ=L(v.need or 0,v.fund)
if dJ>0 then a.pay('world',{v.home,'biz'},dJ,'dream')end
v.fund,v.need=v.fund-dJ,nil
if v.ch>=4 then aD(13);return d(-9615)end
v.ch,v.pr,v.rest,v.since=v.ch+1,0,by+(r.last and 200+ai(250)or 450+ai(600)),by
if v.k==2 then aD(15)end
return d(-9616)..G(r.ch[v.ch][1])..d(-9617)elseif cq==13 and v then
local t,f,x,g=v.q>=75 and 3 or v.q>=42 and 2 or 1,v.k,b.fame or{},v.p
local c=a.st.towns[v.home]v.st,v.e,b.fame=t,by,x
if v.fund>0 then a.pay('world','hero',v.fund,'dream');v.fund=0 end
be(10-t,r.t)if t>1 then
if f~=2 and f~=4 then x[c.id]=(x[c.id]or 0)+(f==3 and 15 or 20)*(t-1)end
if f==3 and t==3 then an({gain=1},{v=24000})end
if f==2 then eu(g,v.c,45*(t-1),ak:get(76)[10])end
if f==4 and not(b.home and b.home.own and b.home.town==c.id)then
for j=1,#c.plots do
local ec,p=w.at(c,j)if ec and ec.cap>0 and ec.cap<=8 and w.isOpen(c,j)and w.ownerOf(p)==0 then
a.st.outside=a.st.outside+w.numOf(p)c.plots[j]=w.setCond((p&~(255<<8))|2<<16,8)w.touch(c)b.home={town=c.id,plot=j,own=true}
break
end
end
end
end
aM(t==1 and 38 or 39,{f=g.f,n=g.n,s=g.s,age=g.age,g=t,id=f})end
end
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H,by=dc(),q.day
local v,D,h=H.d,H.o,H.z
if(D.left or 0)>0 then D.left=D.left-1;a.pay('world','hero',D.inc,'royalty')end
if b.jail or b.army or q.way then return end
if v and(v.st or 0)>1 then E.fx({mood=v.st==3 and 3 or 1})end
if v and v.st then v=nil end
local c7=am.waiting()==0
if not v then
if c7 and not H.d and not H.ask and E.age()>=17 and by-b.day0>=60 then H.ask=true;aM(40,{})end
else
local r=ak:get(v.k)if v.auto and b.energy>=40 then aD(4,1,true)end
if r.last and E.age()>r.last then v.q,v.ch=N(0,v.q-40),4;aD(13)elseif by-v.since>1680+(v.ch==1 and 336 or 0)then if c7 then aM(41,{m=r.t})end
else aD(5)end
end
if D.k and not D.fin then
local r=ak:get(42+D.k)
if D.auto and not D.turn and by-(D.did or-99)>=7 and b.energy>=45 then E.fx({energy=-10});aD(16,4+hh(r)//40,ai(3)==1 and 1 or 0)end
if D.turn and by>=D.turn and am.waiting()==0 then
local i,g={m=r.t,v=D.st==4 and br(50,250,20000)or br(5,15,1500)},bz(ai(2)==1)
if D.st==3 then i.f,i.n,i.s,i.age=g.f,g.n,g.s,g.age end
if aM(48+D.st,i)then
if D.st<5 then D.st,D.pr,D.turn=D.st+1,0,nil else D.turn=by+200 end
end
end
end
if h.none or h.fin or am.waiting()>0 then return end
if not h.k then
if by>=(h.w or 0)then
local f=ai(4)h.k,h.n,h.q,h.p,h.nx=f,0,0,bz(f==1 or f==3 and b.sex==2),by+250+ai(300)
be(11,ak:get(53+f).t)end
return
end
if h.n==4 then h.n=3 end
if by>=h.nx then
local y,g=h.k==4 and(h.n>=3 and 900+ai(12)*100 or 10+ai(20))*40 or nil,h.p
if aM(55+h.k*4+L(h.n,3),{f=g.f,n=g.n,s=g.s,age=g.age,v=y,m=y})then h.n,h.nx=h.n+1,by+420+ai(500)end
end
end)a.on('begin',function()local q=a.st
local H,b=q and q.dr,q and q.hero
if not H or not b or H.d0==b.day0 then return end
local v=H.d
if v and(v.st or v.k==2)then H.d,H.ask=nil,nil end
if H.d then H.d.did,H.d.since=-99,q.day end
H.d0,H.past,H.free=b.day0,{},nil
H.o={inc=H.o.inc,left=H.o.left}
H.z={none=ai(2)==1 or nil,w=q.day+500}end)if a.End then table.insert(a.End.left,function()local H=a.st.dr
if not H then return end
local aC,v,D,h={},H.d,H.o,H.z
if v and not v.st then aC[1]=a.F(d(-9618),G(ak:get(v.k).t))end
if D.k and not D.fin then aC[#aC+1]=a.F(d(-9619),G(ak:get(42+D.k).t))end
if h.k and not h.fin then aC[#aC+1]=a.F(d(-9620),G(ak:get(53+h.k).t))end
return aC[1]and table.concat(aC,', ')or nil
end)end
local function cG(cq,h,m)return function()local l=aD(cq,h,m);if type(l)=='string'and l~=''then a.note(l)end end end
local function wf(t,h,m,bv,n,i8)s.round(h,m+4,16,16,3)if bv then for f=0,1 do t:polyline({h+3,m+12+f,h+7,m+16+f,h+13,m+7+f})end end;(i8 and s.bold or s.text)(h+26,m,n,19)end
local function hi(c,h,l8,cq,i)return s.screens.ask({c,h,l8,function()aD(cq,i)end})end
s.screens.dream=function(cw)local H,by=dc(),Y()local v=H.d
if cw==0 then return hi(d(-9621),d(-9622),d(-9623),2)end
if cw then
local r=ak:get(cw)return hi(G(r.t)..'?',G(r.x)..d(-9624)..a.money(r.cost*40)..'.',d(-9625),1,cw)end
if not v then
local e={{'h',d(-9626)},{'s',d(-9627)},
{'t',d(-9628)}}if(H.free or 0)>by then e[4]={'t',d(-9629)..H.free-by..'.'};return e end
for f=1,6 do
local r,cg=ak:get(f),nil
for C,p in ipairs(H.past)do cg=cg or p[1]==f end
e[#e+1]={'b',G(r.t),cG(14,'dream',f),d(-9630)..a.money(r.cost*40),cg and d(-9631)or r.last and E.age()>r.last-8 and d(-9632)or nil}
e[#e+1]={'s',G(r.x)}end
return e
end
local r=ak:get(v.k)if v.st then
local bi=336-by+v.e
return{{'h',G(r.t)},{'s',G(ak:get(37).t[v.st])},{'t',aO(ak:get(30+v.k)[v.st],v.p)},bi>0 and{'t',d(-9633)..bi..'.'}or{'b',d(-9634),cG(6)}}
end
local o,gw,fF=r.ch[v.ch],wz(v)local dU=10-by+v.did
local e={{'h',G(r.t)},{'s',d(-1321)..v.ch..d(-9635)},{'h',G(o[1])},{'t',aO(o[2],v.p)},by<v.rest and{'note',d(-9636)..v.rest-by..d(-9637)}
or{'bar',d(-4983),v.pr},{'img',#gw*26+4,function(t,h,m)for j,p in ipairs(gw)do
local bf=m+(j-1)*26
wf(t,h,bf,p[2]>=p[3],p[1])s.text(h+296,bf,p[3]==1 and(p[2]>=1 and d(-9638)or d(-4270))or p[4]and a.money(p[2])..' / '..a.money(p[3])or p[2]..' / '..p[3],18)
end
end}}if by<v.rest then
elseif v.pr>=100 then e[7]=fF and{'b',d(-9639),cG(5,1)}or{'t',d(-9640)}elseif dU>0 then e[7]={'s',d(-9641)..dU}
else
e[7]={'b',G(r.w),cG(4,1)}e[8]={'s',d(-9642)}e[9]={'b',G(r.b[1]),cG(4,2)}e[10]={'s',d(-9643)..G(ak:get(42).odds[(100-aX(v))//20+1])..d(-9644)}
end
e[#e+1]={'s',d(-9645)}e[#e+1]={'g',{a.money(400),cG(3,400)},{a.money(4000),cG(3,4000)},{a.money(40000),cG(3,40000)}}e[#e+1]={'b',v.auto and d(-9646)or d(-9647),cG(8,v)}
if v.k==2 and W().town~=v.c then e[#e+1]={'b',d(-1332),cG(14,'trip',v.c)}end
e[#e+1]={'b',d(-9648),cG(14,'dream',0)}return e
end
s.screens.opus=function(cw)local D=dc().o
if cw then local r=ak:get(42+cw);return hi(G(r.t)..'?',G(r.x),d(-9649),9,cw)end
local e={{'h',d(-9650)}}if not D.k then
e[2]={'s',d(-9651)}e[3]={'t',d(-9652)}
for j=1,6 do
local r=ak:get(42+j)local k=hh(r)local ww=G(r.cn[1])..d(-9653)..G(r.cn[2])..': '..k..' / 35'e[#e+1]={'b',G(r.t),cG(14,'opus',j),nil,k<35 and ww or nil}e[#e+1]={'s',G(r.x)..(k<35 and''or' ('..ww..')')}end
return e
end
local r=ak:get(42+D.k)
local q,pV,dU=D.st,D.fin,7-Y()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(t,h,m)for j=1,5 do wf(t,h,m+(j-1)*28,pV or j<q,G(r.s[j]),j==q and not pV)end end}if pV then
e[5]={'t',G(r.r[pV])..((D.left or 0)>0 and d(-9654)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-9655),cG(7)}return e
end
e[5]={'bar',d(-4983),N(0,D.pr)}if D.turn then e[6]={'t',d(-9656)}elseif dU>0 then e[6]={'s',d(-9657)..dU}
else
e[6]={'b',d(-9658),cG(11,1)}e[7]={'s',d(-9659)}e[8]={'b',d(-9660),cG(11,2)}e[9]={'s',d(-9661)}
e[10]={'b',d(-9662),cG(11,3),a.money(br(2,6,400))}e[11]={'s',d(-9663)}end
e[#e+1]={'b',D.auto and d(-9646)or d(-9647),cG(8,D)}
return e
end
local fY=s.dealsMore
fY[#fY+1]={{'2N0','2N0'},'dream'}fY[#fY+1]={{'2N1','2N1'},'opus'}s.personMore[#s.personMore+1]=function(e,g)if g.dr then e[#e+1]={'s',a.cap(G(g.dr))}end end
end
do
local a=Sim
local d,s,E,w,am,_=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local as,V,L,N=s.screens,a.clamp,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local function G(y)if type(y)=='table'then return d(y[1],y[2])end return y or''end
local function W()return a.st.hero end
local function ai(k)return a.rnd(k)end
local kr=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 '
local ak=a.data(1493,138,138,nil)local function dy(f)local j=kr:find(' '..f..' ',1,true);return j and ak:get(select(2,kr:sub(1,j):gsub('%S+',''))+1)end
local vb='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local function sR(dC)local j=0
for l in vb:gmatch('[^|]+')do
j=j+1
local u={l:match('^(%a+) (%d+) (%S+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+) (.*)$')}if j==dC or u[1]==dC then for f=2,9 do u[f]=math.tointeger(tonumber(u[f]))end;u.i=j;return u end
end
end
local bp,so
local function g_()local m=a.st and a.year()or 1900
if m~=bp then bp,so=m,sR(1);for j=2,9 do local u=sR(j);if m>=u[2]then so=u end end end
return so
end
local uY=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local BN=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function dc()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+ai(200),q.day-30 end
return H
end
local function aO(y,i,K)local n=G(y):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end)
if n:find('{',1,true)then
local ah=i.n and _.name(i)or''n=n:gsub('{([nvmstc])}',function(f)if f=='n'then return ah elseif f=='s'then return K or''elseif f=='c'then return w.name(E.town())elseif f=='v'then
local k=ah:match('^%S+')or''local h=k:match('^(.*)а$')
if not a.ru then return k elseif h then return h..((h:find('ж$')or h:find('ш$')or h:find('ч$')or h:find('щ$')or h:find('ц$'))and'ей'or'ой')end
h=k:match('^(.*)я$')if h then return h..'ей'end
h=k:match('^(.*)й$')or k:match('^(.*)ь$')return h and h..'ем'or k..'ом'elseif f=='t'then return G(dy('ea_'..(i.e or'net')).t)
elseif i.q then return G(dy('ask')[i.q])end
return tostring(i.m or'')end)n=n:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')end
return(n:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
local function br(g)return V(W().cash//100*g[1],g[2]*Q,(g[3]or 60000)*Q)end
local function iM()local o=a.st.civ;return o and o.of end
local function al(D,i)local X=D.back and iM()return D.p and br(D.p)or(D.pv or D.put and not dc().lend)and i.v or D.pn and D.pn*Q or X and L(X.took,N(60*Q,W().cash//10*4))end
local function wo()return a.Law and a.Law.case(a.W.natOf(E.town()))end
local function kz(om)local l=ai(100000);return{n=l%12+1,s=l//12%16+1,f=not om and l//192%2==1}end
local function nh(y)return(y>0 and'+'or'')..y end
local function dM(x,i,l)local q,b,H=a.st,W(),dc()local c=E.town()local o=x.g and(x.g[1]+ai(x.g[2]))*Q or(i.v or 0)*(x.gv or 0)//10+(x.gp and br(x.gp)or 0)
if o>0 then
local f=x.src or'folk'a.pay(f~='world'and c[f]>=o and{c.id,f}or'world','hero',o,'echo');l.m,l.s=l.m+o,a.money(o)end
local X=iM()o=L(b.cash,(x.burn or x.lose)and i.v or not x.put and al(x,i)or 0)if o>0 then
a.pay('hero',x.back and{X.c,'gov'}or x.burn and'world'or{c.id,x.to or'folk'},o,'echo');l.m,l.s=l.m-o,a.money(o)
if x.back then X.took,X.susp=X.took-o,N(0,X.susp-25)end
end
if x.heal then b.ill=nil end
local C,bZ=a.Self.apply(x,{as={st='stats',mark='_',cash='_',case='_',raise='_',quit='_',food='_',stock='_',cond='_',trust='_'},why='ill'})for C,f in ipairs({'mood','health','energy'})do l[f]=(l[f]or 0)+(bZ[f]or 0)end
if x.fame then l.fame=(l.fame or 0)+x.fame end
if x.raise and b.job then
local k=E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)*x.raise//100
b.job.plus=(b.job.plus or 0)+k
l.t[#l.t+1]=(k>=0 and d(-10603)or d(-10604))..a.money(k>=0 and k or-k)..d(-1539)
end
if x.doc then H.doc,H.dd={i.n,i.s,i.f},q.day+336 end
if x.pal and#b.pp<_.MAX()then
if not i.n then local p=kz();i.n,i.s,i.f=p.n,p.s,p.f end
local ab,fQ=0,0
for j=1,#c.plots do
local f,g=w.at(c,j)if f and w.isOpen(c,j)then if ab==0 and f.cap>0 and w.numOf(g)>0 then ab=j elseif fQ==0 and f.jobs>0 then fQ=j end end
end
b.pp[#b.pp+1]={f=i.f,n=i.n,s=i.s,age=18+ai(30),town=c.id,rel=x.pal,met=q.day,last=q.day,lent=0,home=ab,work=fQ}l.t[#l.t+1]=_.name(i)..d(-10605)end
local ax=wo()if x.case then a.Law.open(c.id,x.case[1],x.case[2]*Q,x.case[3],14);l.t[#l.t+1]=d(-10606)end
if ax and x.cut then ax.days,ax.fine=N(3,ax.days*x.cut//100),ax.fine*x.cut//100 end
if x.clear then b.traits.record=nil end
if x.votes and q.civ and q.civ.camp then q.civ.camp.pts=q.civ.camp.pts+x.votes end
if x.susp and X then X.susp=L(100,X.susp+x.susp)end
if x.hard and not a.Body.has('hard')then a.Body.give('hard')end
if x.ec then H.due[#H.due+1]={k=x.ec2 and ai(2)==1 and x.ec2 or x.ec,d=q.day+x.ey*336+ai(650),n=i.n,s=i.s,f=i.f}end
if x.quit and b.job then E.lose(type(x.quit)=='table'and x.quit or{'2bl','2bl'})end
if x.pens then b.pens=N(b.pens or 0,x.pens*Q);l.t[#l.t+1]=d(-10608)..a.money(b.pens)end
if x.write or x.rew then
H.w={k=x.write or H.w0 and H.w0.k or'pure',y=a.year()+20}if x.write then l.t[#l.t+1]=G(dy('le_write').w)end
end
if x.put then
local p0=not H.lend
if p0 then
a.pay('hero',{c.id,'biz'},i.v,'echo');l.m=l.m-i.v
H.lend={v=i.v,d=q.day+185+ai(280),e=i.k:sub(4)}end
l.t[#l.t+1]=G(dy('put')[p0 and 1 or 2])end
if x.mark then a.Press.note('life',{x.mark[1],x.mark[2]},0,l.s or'')end
if x.heist then H.he={k=x.heist,won=0,al=0,keep=100}end
local g2=H.he
if g2 then
if x.won then g2.won=g2.won+1 end
if x.al then g2.al=g2.al+1 end
if x.keep then g2.keep=x.keep end
if x.loot then
local k=({7000,11000,17000,32000})[g2.k]*Q*(40+20*g2.won)//100*g2.keep//100*x.loot//100
a.pay('world','hero',k,'loot');l.m,l.s=l.m+k,a.money(k)H.he=nil
end
if x.case then H.he=nil end
end
end
local function et(x)local g2=dc().he;if x=='?'then return g2 and(g2.al>0 and'he_run'or'he_split')end;if x=='#'then return g2 and'he_'..({'train','casino','museum','mint'})[g2.k]..'1'end;return x end
local function dm(D,i)local b,ae,x=W(),{D},D
while x.try or x.luck or x.iff do
local f,ac=x.iff
if x.try then ac=a.Body.try(x.try[1],x.try[2])elseif x.luck then ac=ai(100)<=x.luck+E.q(6)*4
elseif f=='case'then ac=wo()elseif f=='rec'then ac=b.traits and b.traits.record
elseif f=='camp'then ac=a.st.civ and a.st.civ.camp
else ac=b.job end
x=ac and x.ok or x.no
ae[#ae+1]=x
end
local l={m=0,t={}}local ep
for C,p in ipairs(ae)do dM(p,i,l);ep=p.nx and et(p.nx)or ep end
if ep then local e=i.n and{n=i.n,s=i.s,f=i.f}or kz();e.k=ep;a.st.scenes[#a.st.scenes+1]={id='echo',a=e}end
local F,oJ={},{}for C,p in ipairs(ae)do
for C,h in ipairs{p.x or'',p.y or''}do
if h~=''then F[#F+1]=aO(h,i,l.s);if G(h):find('{s}',1,true)then l.m=0 end end
end
end
for C,n in ipairs(l.t)do F[#F+1]=n end
if l.m~=0 then oJ[1]=(l.m>0 and'+'or'-')..a.money(l.m>0 and l.m or-l.m)end
for f,k in('mood настроение health здоровье energy бодрость fame известность'):gmatch('(%a+) (%S+)')do
if l[f]and l[f]~=0 then oJ[#oJ+1]=(a.ru and k or f)..' '..nh(l[f])end
end
if oJ[1]then F[#F+1]='('..table.concat(oJ,', ')..')'end
local v=dy(i.k)a.news(i.n and{'{1}.','{1}.'}or{'{1}: {2}.','{1}: {2}.'},0,{v.t[1],v.t[2]},{(D[1][1]:gsub('[{<$].*','…')),(D[1][2]:gsub('[{<$].*','…'))})
return F[1]and table.concat(F,'\n')or d(-3339)end
am.def('echo',setmetatable({t=function(i)return aO(dy(i.k).t,i)end,x=function(i)return aO(dy(i.k).x,i)end},{__index=function(C,f)local p=f=='o'and a.st.scenes
local v=p and p[1]and dy(p[1].a.k or'')
if not v then return end
local F={}for j=1,#v.o do
F[j]={function(h)return aO(dy(h.k).o[j][1],h)end,function(h)return dm(dy(h.k).o[j],h)end,can=function(h)local k=al(dy(h.k).o[j],h)if k and W().cash<k then return a.F(d(-256),a.money(k))end
end}end
return F
end}))local function aM(f,i)i.k=f
if not am.push('echo',i)then return false end
dc().last=a.st.day
return true
end
a.on('decode',function(q)local H=q.ech
if H and H.sown then H.sown['ec_-']=nil end
local cj=H and H.due or{}for j=#cj,1,-1 do if cj[j].k=='ec_-'then table.remove(cj,j)end end
local p=q.scenes or{}for j=#p,1,-1 do
if p[j].id=='echo'and p[j].a.k=='ec_-'then table.remove(p,j)end
end
end)local ui=as.scene
as.scene=function()local e=ui()local p=a.st.scenes
local u=p and p[1]if not u or u.out or not am.defs[u.id]then return e end
local z,i=u.id,u.a
local I=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local ad=uY:find(' '..tostring(I)..'=',1,true)local r=ad and uY:match('=(%S+)',ad)local k=0
for B=1,r and#e or 0 do
local a8=e[B][1]=='b'and e[B][3]
if a8 then
k=k+1
local j=k
e[B][3]=function()a8()if W().dead or not(u.out or a.st.scenes[1]~=u)then return end
local o,H=0,dc()for n in r:gmatch('[^/]+')do
o=o+1
local m=n~='-'and tonumber(BN:match(' '..n..'(%d+)'))local f='ec_'..n
if o==j and m and not H.sown[f]and#H.due<24 then
local ed,eH,om=m//1000,m//10%100,m%10
local g=om==0 and type(i.n)=='number'and type(i.s)=='number'and i or kz(om>0)for h=#H.due,1,-1 do if H.due[h].k==f then table.remove(H.due,h)end end
H.due[#H.due+1]={k=f,d=a.st.day+(ed+ai(eH-ed+1)-1)*336+ai(280),y=a.year(),n=g.n,s=g.s,f=g.f and true or false,j=om==2 or nil}
end
end
end
end
end
return e
end
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or am.waiting()>0 then return end
local H,Y,m,bg=dc(),q.day,a.year(),E.age()local fu=Y-H.last
local u=g_()if u[9]~=0 and ai(2)==1 then E.fx({mood=u[9]})end
local P=H.lend
if P and Y>=P.d then
local o=sR(P.e)or u
local Au=ai(100)<=o[7]local y=Au and P.v*o[8]//10 or P.v
if aM(Au and'er_pay'or'er_lost',{v=y,m=a.money(y),e=P.e})then H.lend=nil end
return
end
if H.e~=u.i then
if H.e or m<=u[2]+2 or Y-b.day0>=370 or ai(6)==1 then
if fu>=7 and aM('er_'..u[1],{})then
H.e,H.ed=u.i,Y
local c=dy('er_'..u[1]).t
a.Press.note('event',{'2bn','2bn'},0,{c[1],c[2]})end
return
end
elseif not H.done[u[1]]and not P and Y-(H.ed or 0)>220 and fu>=28 and ai(30)==1 then
local k=br({12,15,8000})
if aM('ea_'..u[1],{v=k,m=a.money(k)})then H.done[u[1]]=1 end
return
end
local gY=q.civ
local d6=gY and gY.camp
if d6 and H.vt~=d6.day and b.town==d6.c then
H.vt=d6.day
local aF={}if gY.of and gY.of.took>0 then aF[1]='ec_ledger'end
if b.traits and b.traits.record or q.law and q.law.terms>0 then aF[#aF+1]='ec_theft'end
if aF[1]and aM(aF[ai(#aF)],kz())then return end
end
for j,h in ipairs(H.due)do
if Y>=h.d then
if h.j and not b.job then h.d=Y+168;h.w=(h.w or 0)+1;if h.w>12 then table.remove(H.due,j)end;return end
local i,xb={n=h.n,s=h.s,f=h.f,m=h.y},h.k:find('^fk')if xb then i.v=br({5,60,4000});i.m=a.money(i.v)end
if aM(h.k,i)then
table.remove(H.due,j);H.sown[h.k]=1
local c=dy(h.k).t
if not xb then a.Press.note('life',{'2bo','2bo'},0,{c[1],c[2]},h.y)end
end
return
end
end
if H.doc and Y>=(H.dd or 0)then
H.dd=Y+336
if b.health<85 or b.ill then
b.ill=nil;E.fx({health=20})a.news({'2bp','2bp'},0,_.pairs({n=H.doc[1],s=H.doc[2],f=H.doc[3]}))end
end
if Y>=H.nx then
H.nx=Y+240+ai(280)
local aF={}for f,ed,eH in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not H.sown[f]and bg>=tonumber(ed)and bg<=tonumber(eH)then aF[#aF+1]=f end end
local f=aF[1]and aF[ai(#aF)]if f and aM(f,kz())then H.sown[f]=1;return end
end
if fu<24 then return end
local r=H.w
if not r and not H.wrote and bg>=16 and bg<=34 and Y-b.day0>=56 and ai(8)==1 then
if aM('le_write',{})then H.wrote=1 end
return
end
if r and m>=r.y then
local ac,f=false,r.k
if f=='rich'then ac=b.cash+b.bank>=3000*Q or b.home and b.home.own and b.cash>=800*Q
elseif f=='love'then
local x=q.ties and q.ties.f
ac=q.fam and#q.fam.kids>0 or x and not x.st and(x.cl or 0)>=40
for C,g in ipairs(b.pp)do ac=ac or g.mate end
elseif f=='road'then local k=0;for C in pairs(b.seen or{})do k=k+1 end;ac=k>=8
else ac=not(b.traits and b.traits.record or a.Body.has('hard')or q.law and q.law.terms>0)end
if aM(ac and'le_yes'or'le_no',{q=f})then H.w,H.w0=nil,r end
return
end
local k,P=0,{}for C in pairs(H.did)do k=k+1 end
if k<3 and bg>=19 and bg<=62 and Y-(H.fd or-9999)>=2030 and Y-b.day0>=370 and ai(20)==1 then
for f in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not H.did[f]and(b.cash>=60*Q or f~='fk_fire'and f~='fk_card')then P[#P+1]=f end end
local f=a.Self.choose(P)local i=kz()i.v=f=='fk_fire'and N(40*Q,b.cash//10*7)or f=='fk_card'and N(30*Q,b.cash//10*6)or br(f=='fk_sign'and{60,200,15000}or{15,80,3000})i.m=a.money(i.v)if aM(f,i)then H.did[f],H.fd=m,Y end
end
end)a.on('begin',function()local H=a.st and a.st.ech;if H then a.st.ech={e=H.e,ed=H.ed,done=H.done}end end)
a.End.left[#a.End.left+1]=function()local H=a.st.ech
return H and(H.lend and d(-10612)..a.money(H.lend.v)or H.w and d(-10613))or nil
end
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aI=h and h.cost
if aI and(type(aI)=='function'or aI>0)then
h.cost=function(c,j)local y=type(aI)=='function'and aI(c,j)or aI
return a.st and y*g_()[z=='clothes'and 5 or 4]//100 or y
end
end
end
local nt,jG,E2=w.wage,w.yield,a.Body.points
function w.wage(c,aI)local y=nt(c,aI);return a.st and y*(100+g_()[3])//100 or y end
function w.yield(c,j)local m=jG(c,j)local e=a.st and g_()[6]or 100
if m>0 and e~=100 and w.at(c,j).cap==0 then m=m*e//100 end
return m
end
function a.Body.points(bJ)
local A=a.st and bJ and g_()[10]:match(bJ..' (%-?%d+)')return E2(bJ)+(A and tonumber(A)or 0)end
as.era=function()local u=g_()local v=dy('er_'..u[1])local e={{'h',G(v.t)..' · '..a.year()},{'t',G(v.x)},{'gap',6},{'s',d(-10614)}}
for C,l in ipairs(v.r)do e[#e+1]={'t','— '..G(l)}end
local P=a.st.ech and a.st.ech.lend
if P then e[#e+1]={'note',d(-10615)..a.money(P.v)..d(-10616)}end
local by={}for z in('war epidemic crisis boom flood building fair harvest strike'):gmatch('%a+')do if a.Press.active(z,a.st.hero.town)then by[#by+1]=a.lower(G(a.Press.KINDS:get(z).t))end end
if by[1]then e[#e+1]={'s',d(-1329)..table.concat(by,', ')..'.'}end
e[#e+1]={'img',60,function(t,h,m)local j=0
for G_ in('|'..vb):gmatch('|%a+ (%d+)')do
j=j+1
local ba=h+4+(j-1)*49
t:rect(ba,m+8,40,22)for B=4,j==u.i and 36 or 0,4 do t:line(ba+B,m+10,ba+B-2,m+28)end
if j<u.i then t:line(ba+4,m+19,ba+36,m+19)end
s.text(ba-2,m+36,G_,14)end
end}if u.i<9 then e[#e+1]={'t',d(-10617)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2bw','2bw'},'era'}
a.Echo={era=g_,push=aM,get=dy,state=dc}a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
if b.pens then a.pay('world','hero',b.pens,'pension')end
local B,H=b.job,dc()if not B or b.jail or b.army or b.mayor or(B.wks or 0)<10 or q.day-(H.ax or 0)<150 or am.waiting()>0 then return end
local l,bg=ai(1000),E.age()local f=bg>=63 and not b.pens and l<=60 and'ax_old'or l<=6 and'ax_rum'or l<=11 and B.tier>=2 and'ax_son'or l<=16 and a.year()>=1880 and B.tier<=2 and'ax_mach'or l<=24 and b.skill>=40 and'ax_poach'or l<=34 and b.skill<12*B.tier and'ax_weak'or l<=40 and'ax_cut'
if f and aM(f,{})then H.ax=q.day end
end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or am.waiting()>0 or E.age()<20 or b.cash<400*Q then return end
local H=dc()if H.he or q.day-(H.hd or-2000)<1680 or ai(b.traits and b.traits.record and 12 or 160)>1 then return end
if aM('he_call',kz())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or am.waiting()>0 or q.day<90 then return end
local H=dc()if q.day-(H.rd or-999)<336 or ai(14)>1 then return end
if aM('rd_'..({'bell','nose','pies','mill','letters','goat'})[ai(6)]..'1',kz())then H.rd=q.day end
end)end
do
local a=Sim
local d,G,ag,s,E,am=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local V,L,N,ap,aA,a5,ai=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local Q,b3,p=40,{1,1},E.q
E.CAUSE.violence={'2bx','2bx'}local function q()
local n=a.st.sw
if not n then n={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=n end
return n
end
local gS=a.data(1631,16,16,nil)local vm=a.data(1647,3,3,nil)local iw=a.data(1650,10,10,nil)local function kN(k)local n,f=q(),a.W.natOf(E.town())if k then
k=V((n.ht[f]or 0)+k,0,100);n.ht[f]=k>0 and k or nil
end
return n.ht[f]or 0
end
local function pH()local k=0;for C,A in ipairs(q().g)do k=k+A.s end;return k end
local function ot()return p(1)*2+p(2)+p(3)+24+q().r//8-(a.st.hero.health<40 and 12 or 0)end
local function eQ(c)local g=a.Town.pop(c);return g>=3000 and 3 or g>=800 and 2 or 1 end
local function d1(k,M,z)local bk='world'if M then z=z or E.town().id;bk={z,M};k=L(k,N(0,a.st.towns[z][M]))end
if k<=0 then return 0 end
aA(bk,'hero',k,'crime')
return k
end
local function bR(k,M,z)k=L(k,N(0,a.st.hero.cash))if k<=0 then return 0 end
aA('hero',{z or E.town().id,M or'folk'},k,'crime')return k
end
local function nX(bB,...)a.Press.note('case',bB,0,...)end
local function mz(M,aa,K)return ai(100)<=60+(aa or 0)and a.Law.crime(M,E.town().id,K or 0)end
local function iH(k)local b=a.st.hero;E.fx({health=-L(k,N(0,b.health-6))},'violence')end
local function gy(bB,...)local b=a.st.hero
if type(bB)=='table'then nX(bB,...)end
b.hurt,b.health={violence=999},0
E.die()end
local function aF(u,aG,ow)
local b,n,kf=a.st.hero,q(),a.st
local aj=(b.jail or b.army)and d(-10770)or u>0 and b.energy<u+8 and d(-10771)or ow and n.l==kf.day and d(-10772)
or kf.min+aG>a.DAY and d(-466)if aj then a.note(aj);return end
kf.min,b.energy=kf.min+aG,b.energy-(u>0 and E.tire(u)or 0)if ow then n.l=kf.day end
return true
end
local BA={20,10,45,15,60}local function dm(D,i,h)
local n,z=q(),E.town().id
if D.lose then h=bR(D.lose=='m'and i.m or D.lose*Q)end
if D.buy then bR(D.buy*Q,'biz')end
if D.get then h=d1(D.get=='m'and h or ai(D.get)*Q,'folk')end
if D.gm then h=d1(i.m,'folk')end
if D.lp then h=bR(a.st.hero.cash*D.lp//100+ai(6)*Q)end
if D.gt then h=d1((D.gt[1]+ai(D.gt[2])+i.c*D.gt[3])*Q,D.gt[4]or'folk')end
if D.stock then a.st.hero.stock=a.st.hero.stock+1 end
if D.rw then h=d1(i.ms.r*D.rw//100,'biz',i.ms.t);n.en=n.en+1 end
if D.ms then n.ms=i.ms end
if D.fx then E.fx(D.fx)end
if D.hurt then iH(D.hurt+ai(D.hr or 1)-1)end
if D.nm then n.r=V(n.r+D.nm,0,100)end
if D.ht then kN(D.ht)end
if D.set then n[D.set]=a.st.day+D.days+ai(D.rd or 1)end
if D.law then a.Law.crime(D.law,z,0,true)end
if D.gl then for C,A in ipairs(n.g)do A.l=A.l+D.gl end end
if D.kl then n.k=n.k+1;if i.bs then n.dd[z]=(n.dd[z]or 0)+1 end end
if D.tf then
local y=V((n.tf[z]or 0)+D.tf+ai(D.tr or 1)-1,0,D.cap or 100)n.tf[z]=y>0 and y or nil
if y>=100 and not n.crown then n.crown=true;nX({'2eL','2eL'},a.Town.pair(E.town()))end
end
if D.mug then
local k,r=ot(),BA[i.w]i.u,i.b,i.pre=k//2-r+(D.mug==2 and(r>=45 and-10 or 15)or 0),r-k,D.mug==2 and G(vm:get(3)[r>=45 and 2 or 1])or''return dm(vm:get(D.mug),i)end
if D.die then return gy(D.die,ap(h or 0),i.bs)end
local m=D.try
if m then
local f=m[2]m=f=='r'and(n.r>=m[1]and 100 or 0)or f=='p'and m[1]or V(m[1]+(f=='n'and ot()or f=='l'and p(6)*6 or f=='c'and p(5)*8 or f=='g'and pH()
or f=='t'and n.r//3+p(5)*5+p(4)*2 or i[f]or 0),5,95)return dm(ai(100)<=m and D.ok or D.bad,i,h)end
m=(i.pre or'')..ag(G(i.w==4 and D.sf or D.s),ap(h or 0),i.bs)if D.cr and mz(D.cr,D.ca)then return m..G(i.w==4 and D.lf or D.ls)end
return D.lt and m..G(D.lt)or m
end
do
local function fy(i,f)local mZ=iw:get(i.k).o
if type(mZ)=='number'then mZ=iw:get(mZ).o end
return mZ[f]end
local lf={}for f=1,5 do lf[f]={function(i)return a.Story.sums(G(fy(i,f)[1]))end,function(i)return dm(fy(i,f)[2],i)end}end
for C,k in ipairs({2,3,5})do am.def('sw'..k,{t=function(i)return G(iw:get(i.k).t)end,x=function(i)return G(iw:get(i.k).x)end,o=table.move(lf,1,k,1,{})})end
end
local function s7(A)return G(gS:get(3)[A.n])end
local function dE(c)local k,kf=q().dd[c.id]or 0,a.st.seed
return G(gS:get(1)[a5(kf,c.id*7,731+k)%6+1])..' '..G(gS:get(2)[a5(kf,c.id*11,733+k)%7+1]),12+eQ(c)*14+(10-a.Civic.scales(c).safe)*3+a5(kf,c.id,735+k)%15
end
local function h_(z,y)return y*(6+eQ(a.st.towns[z])*11)*(y>=100 and 14 or 10)//1000*Q end
local aD
local function cG(f,i)return function()local l=aD(f,i)if a.st.hero.dead then a.forget();s.home('dead')elseif l then a.note(l)end
end end
aD=function(f,i)
local n,b,c,v=q(),a.st.hero,E.town(),a.st.day
if f==1 then b3[i//10]=i%10
elseif f==2 then n.pk=i
elseif f==3 then
if not aF(8+i*2,60,1)then return end
return dm(gS:get(8+i),{k=p(3)*9+p(6)*5+n.r//5,c=eQ(c)})elseif f==4 then
if not aF(16,90,1)then return end
local r=ai(5)
am.push('sw3',{k=r,w=r,m=(6+ai(8)+eQ(c)*5+(r==2 and 14 or 0))*Q})s.go('scene')elseif f==5 then
local e,g=gS:get(4)[n.pk],gS:get(5)[i]if#n.g<n.pk then return d(-10774)..n.pk..'.'end
if n.bd and v-n.bd<30 then return d(-10775).. 30-v+n.bd..'.'end
if not aF(35,240,1)then return end
local y,h=45+p(3)*9+p(6)*5+ai(41)-21-n.pk*5,G(e[1])..'. 'local v3=V((y-20)//15,0,5)n.bd=v
if y>=30 and v3==0 then
kN(6)h=mz('raid_try',10)and d(-10776)or d(-10777)
else
local ac=ai(100)<=V(58+pH()-e[3]+ot()//2-g[5]-kN()//4-(y<30 and 34 or 0)+p(6)*3,6,94)kN(25+n.pk*10)if ac then
local k=d1(e[2]*g[6]//10*(35+v3*25)//100*(80+ai(40))//100*Q//10,n.pk~=2 and'biz'or nil)local cJ=k*2//(2+#n.g)if k>cJ then aA('hero',{c.id,'folk'},k-cJ,'crime')end
n.r=L(100,n.r+6+n.pk*4)for C,A in ipairs(n.g)do A.l,A.s=L(100,A.l+10),L(60,A.s+2)end
h=h..ag(d(-10778),ap(k),ap(cJ))else
iH(10+ai(15))h=h..d(-10779)
if ai(2)==1 then h=h..s7(table.remove(n.g,ai(#n.g)))..d(-10780)end
end
if mz('armed',ac and 0 or 30)then h=h..d(-10781)end
end
n.pk=nil
nX({'{1}','{1}'},h)
return h
elseif f==6 then
local iz,gO=dE(c)if#n.g<1 and i~=3 then return d(-10782)end
if not aF(28,180,1)then return end
return dm(gS:get(6)[i],{bs=iz,f=pH()+ot()//2+(n.tf[c.id]or 0)//4-gO*(i==3 and 1 or 2)//2})
elseif f==8 then
local o=i.s*2*Q
if#n.g>=5 then return d(-10783)end
if n.r<5 then return d(-10784)end
if b.cash<o then return d(-10785)..ap(o)..'.'end
bR(o);n.g[#n.g+1]=i
return s7(i)..d(-7758)elseif f==9 then table.remove(n.g,i)elseif f==10 then
i=i*Q
if b.cash<i then return d(-10786)end
if not aF(0,30)then return end
aA('hero',{c.id,'biz'},i,'bet')local l=ai(100)if l<=6 then return ag(d(-10787),ap(d1(i,'biz')))end
if l>42 then n.nb=n.nb-i;return ag(d(-10788),ap(i))end
l=d1(i*24//10,'biz')n.nb=n.nb+l-i
return ag(d(-10789),ap(l),ap(l-i))elseif f==11 then
if n.ev==v then return d(-10790)end
if not aF(9,180)then return end
n.ev=v
return ag(d(-10791),ap(d1(7*Q,'biz')))elseif f==12 then n.ban=v+28
elseif f==15 then
if not aF(20,240)then return end
n.lm,n.ms=v,{t=c.id,p=v*31+c.id,r=(55+n.rk*15)*Q,k=1}
elseif f==16 then
local A=n.ms
if not A then return end
if i==4 or i==6 then A.k=i==4 and 2 or 1;return end
n.ms=nil
if i==1 then n.en=N(0,n.en-1);return d(-10792)end
return dm(gS:get(7)[i],{ms=A})elseif f==17 then
n.rk,n.oc,n.en=1,c.id,0
for C,g in ipairs(b.pp)do if g.town==c.id and g.rel then g.rel=N(0,g.rel-8)end end
elseif f==18 then n.rk=n.rk+1
elseif f==20 then if aF(20,180,true)then a.Echo.push('bg_1',{})end
elseif f==19 then i=gS:get(15)[i];s.ask(G(i[1]),G(i[2]),G(i[3]),cG(i[4],i[5]))end
end
local function aB(aT,f,i,eW,df)return{'b',aT,cG(f,i),eW,df}end
local function cC(e,k)for C,h in ipairs(gS:get(k))do e[#e+1]=aB(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
a.on('night',function(c1)local b,n,v,c=a.st.hero,a.st.sw or{},a.st.day,E.town()if b.dead or b.jail or b.army or am.waiting()>0 then return end
if n.gh and v>=n.gh then n.gh=nil;return am.push('sw3',{k=8})end
if n.vd and v>=n.vd then n.vd=nil;return am.push('sw3',{k=9})end
local ft=7-a.Civic.scales(c).safe
if v<(n.hd or 12)or a.Towns.gone(c)or ft<=0 then return end
if b.cash>=4*Q and ai(1000)<=ft*(c1=='street'and 15 or 3)//2//((n.tf and n.tf[c.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;am.push('sw5',{k=6,m=L(120*Q,N(3*Q,b.cash*(15+ai(20))//100))})
elseif b.home and b.home.town==c.id and b.cash>=10*Q and v>(n.lk or 0)and ai(1000)<=ft then
q().hd=v+25;am.push('sw3',{k=7,m=L(90*Q,N(3*Q,b.cash//5))})end
end)a.on('week',function()local n,b,v=a.st.sw,a.st.hero,a.st.day
if not n or b.dead then return end
local c,iJ,K,k,cj=E.town(),b.jail,0,#n.g,0
for f,y in pairs(n.ht)do y=y-(f==a.W.natOf(c)and 3 or 8);n.ht[f]=y>0 and y or nil end
for z,y in pairs(n.tf)do
K=K+d1(h_(z,y),'biz',z)if iJ or k==0 or b.town~=z then y=y-(k>0 and v%14<7 and 0 or 1)elseif y>=100 then y=101 end
n.tf[z]=y>0 and L(100,y)or nil
end
if not iJ then for C,A in ipairs(n.g)do cj=cj+(3+A.s//8)*Q end end
k=bR(cj)n.inc=K-cj
for f=#n.g,1,-1 do
local A=n.g[f]A.l=L(100,A.l+(n.inc>0 and 1 or-2)-(iJ and 1 or 0)-(k<cj and 20 or 0))if A.l<=15 then
table.remove(n.g,f)
local yY=ai(3)==1
if yY then a.Law.open(A.c or c.id,'tip',60*Q,0,5)end
nX(yY and{'2ef','2ef'}or{'2eg','2eg'},gS:get(3)[A.n])
end
end
if not iJ and kN()>=55 and ai(100)<=kN()-45 then
a.Law.crime('banditry',c.id,0,true);kN(-30)nX({'2eh','2eh'})elseif not iJ and n.r>=10 and ai(18)==1 then am.push('sw2',{k=10})end
if n.rk>=2 and not iJ then d1(({12,30,70})[n.rk-1]*Q,'biz',n.oc)end
end)local function ip(k,...)return s.tabs({...},b3[k],function(j)cG(1,k*10+j)()end)end
local function aJ(e,A,ay,aT,f,i)local a8=cG(f,i)e[#e+1]={'img',62,function(t,h,m,r)a.Face.who(t,h+4,m+4,0.46,{f=A.f,n=A.n,s=A.n+3,age=20+A.s//2});s.bold(h+64,m+6,s7(A),20);s.text(h+64,m+34,ay,16)
s.btn(h+r-132,m+9,132,44,aT,a8)end}end
s.screens.street=function()local n,c=q(),E.town()local f,e=0,{{'h',d(-10796)},false,{'bar',d(-10797),n.r},{'bar',d(-10798),kN()},
{'s',d(-10799)},ip(1,d(-10800),d(-10801),d(-6702))}for C,y in pairs(n.tf)do if y>=100 then f=f+1 end end
e[2]={'s',G(gS:get(16)[f>=3 and 1 or f>0 and 2 or n.r>=50 and 3 or n.r>=20 and 4 or n.r>0 and 5 or 6])..(n.k>0 and d(-10802)..n.k or'')}
if a.Towns.gone(c)then e[#e+1]={'t',d(-10803)};return e end
if b3[1]==1 then
cC(e,11)e[10],e[11]={'s',a.Law.risk(c)},{'s',d(-10804)}
if n.pk then
cC(e,5)e[#e+1]=aB(d(-10805),2)else
for j,h in ipairs(gS:get(4))do e[#e+1]=aB(G(h[1])..d(-10806)..j..d(-10807)..ap(h[2]*14//10*Q),2,j)end
e[#e+1]={'s',d(-10808)}
end
e[#e+1]={'gap',6}e[#e+1]=aB(d(-10809),20,nil,a.span(180))elseif b3[1]==2 then
for j,A in ipairs(n.g)do aJ(e,A,d(-10810)..A.s..d(-10811)..A.l,d(-10812),9,j)end
e[#e+1]={'s',ag(d(-10813),ap(n.inc or 0))}if#n.g<5 then
local gF,bH=a.year()*12+a.month(),0
for C,A in ipairs(n.g)do bH=bH|1<<A.n end
for j=1,3 do
local k=a5(a.st.seed,c.id*19+j,gF)%10+1
if bH&1<<k==0 then
local A={n=k,f=k==4 or k==6 or k==9,s=8+a5(a.st.seed,c.id+j*5,gF+1)%22,l=60,c=c.id}bH=bH|1<<k
aJ(e,A,d(-10810)..A.s..d(-10814),d(-10815)..ap(A.s*2*Q),8,A)end
end
end
else
local iz,gO=dE(c)
local y=n.tf[c.id]or 0
e[7]={'bar',a.Town.name(c),y}e[8]={'t',y>=100 and d(-10816)or ag(d(-10817),iz,(function()
local b2=pH()+ot()//2+y//4
return b2>=gO*3//2 and d(-10818)or b2>=gO and d(-10819)or b2*3//2>=gO and d(-10820)or d(-10821)
end)())}if y<100 then
cC(e,12)e[11]=aB(d(-10822),19,1)end
for z,h in pairs(n.tf)do
local of=h>=100 and d(-10823)or h>=60 and d(-10824)or h>=30 and d(-10825)or d(-10826)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..of..d(-10827)..ap(h_(z,h))}end
e[#e+1]={'s',d(-10828)}end
return e
end
s.screens.under=function()local n,c,v=q(),E.town(),a.st.day
local co,A=a.Story.sums,n.ms
if A then b3[2]=2 end
local e,fU,sb={{'h',d(-10829)},ip(2,d(-10830),d(-10831))},a.Towns.gone(c),v<(n.ban or 0)
if b3[2]==1 then
e[3]={'s',d(-10832)..ap(n.nb)..(sb and d(-10833)..n.ban-v..d(-1305)or'')}if fU then return e end
if not sb then
e[4]={'g',{co(d(-10834)),cG(10,5)},{co(d(-10835)),cG(10,20)}}
e[5]={'s',d(-10836)}end
e[#e+1]=aB(co(d(-10837)),11)
if not sb then e[#e+1]=aB(d(-10838),12)end
else
e[3]={'t',G(gS:get(10)[n.rk+1])..(n.rk>0 and d(-10839)..n.en or'')}if A then
local l=a5(a.st.seed,A.p,77)
local g={f=l%3==0,n=l//3%12+1,s=l//36%16+1,age=30+l//576%30}e[4]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,g);s.bold(h+96,m+30,a.People.name(g),20)end}e[5]={'t',ag(d(-10840),a.People.name(g),ap(A.r))}
if A.k==2 then
e[6]={'t',d(-10841)}cC(e,14)else
cC(e,13)end
elseif not fU then
local bi=7-v+(n.lm or-99)e[4]=bi>0 and{'s',ag(d(-10842),bi)}or aB(d(-10843),15)
if n.rk==0 then
e[5]=aB(d(-10844),19,2)else
local bK,tT,f=({2,5,9})[n.rk],0,a.W.natOf(c)for C,h in ipairs(a.st.towns)do if a.W.natOf(h)==f and not a.Towns.gone(h)and a.Town.pop(h)>=800 then tT=tT+1 end end
e[5]=aB(d(-10845),18,nil,nil,not bK and d(-10846)
or n.en<bK and ag(d(-10847),bK,n.en)or n.rk==3 and tT<2 and d(-10848)or nil)end
end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2ei','2ei'},'street'}s.dealsMore[#s.dealsMore+1]={{'2fD','2fD'},'under'}s.dealsMore[#s.dealsMore+1]={{'2fX','2fX'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}
end

end}
