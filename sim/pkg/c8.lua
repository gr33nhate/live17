return{function()
do
local a=Sim
local d,s,E,w,J,am,_,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local as=s.screens
local V,L,N=a.clamp,math.min,math.max
local Q=40
local function cn(n)return(n:gsub('%$(%d+)',function(k)return a.money(k*Q)end))end
local ma={left={}}a.End=ma
local function W()return a.st.hero end
local function dj(ah,cv)return function()s.go(ah,cv)end end
local function be(bB,...)if a.Press then a.Press.note('life',bB,0,...)else a.news(bB,0,...)end end
local function db()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local ak=a.data(1368,49,49,nil)local function hA(ah)return a.readFile(ah)end
local cs
local function af()if not cs then
cs=hA('simkeep.txt')or{}for C,I in ipairs({'stars','slots','worlds'})do
if type(cs[I])~='table'then cs[I]={}end
end
end
return cs
end
local function mP()return a.keepFile('simkeep.txt',a.dump(af()))end
local function p2()return hA('simhall.txt')or{}end
local function om(b)if b.name or not b.n then return b.name or{'02L','02L'}end
local i,e=_.pairs({f=b.sex==2,n=b.n,s=b.s})return{i[1]..' '..e[1],i[2]..' '..e[2]}end
local function tK(c)return(a.st.nn or 1)>1 and J.NATIONS[(J.natOf(c)+a.st.seed)%#J.NATIONS+1]end
local function CC(n)return string.format('%02d.%02d.%d',n.day%28+1,n.day%336//28+1,n.y0+n.day//336)end
local function ql()local q,b=a.st,W()return{seed=q.seed,n=om(b),c=w.pair(E.town()),cash=b.cash+b.bank,day=q.day,y0=q.y0}end
function ma.mark(f,x)db().m[f]=x end
local function b7(c)local k=0;for C in pairs(c)do k=k+1 end return k end
local function cM(n,dS,r)return s.wrap(n,dS,r)[1]or''end
local function kZ(n,h,m,r,dS,av)for j,O in ipairs(s.wrap(n,dS,r))do if j<=av then s.text(h,m,O,dS);m=m+dS+4 end end
return m
end
local Bx={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}local function fN(t,h,m,l,fI)for y=fI and 1 or 4,4 do
local g={}for j=1,22 do g[j]=(j%2==1 and h or m)+Bx[j]*l*y//400 end
t:polyline(g)end
end
local function gu(bP,at,aT,a8,cv)return function()s.ask(bP,at,aT,a8,cv,true)end end
local function jy(bP,ay,a8,q)return{'img',62,function(t,h,m,r)s.round(h,m,r,56)if a8 then s.foot(h,m,r,56);s.hit(h,m,r,56,a8);s.chevron(h+r-14,m+28)end
if q~=nil then fN(t,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,cM(bP,18,r-36),18)
s.text(h+10,m+30,cM(ay,15,r-36),15)end}end
for f in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[f]=true end
local function sT(b)local e=0;for C,x in pairs(b.fame or{})do e=N(e,x)end return e end
local function M()local b=W()local A=db().m
return A.mayor and 1 or A.opus and 2 or(A.top or 0)>=50000*Q and 3 or(A.cell or 0)>=52 and 4
or(A.fame or 0)>=60 and 5 or b.cash+b.bank<40*Q and not(b.home and b.home.own)and 6 or 7
end
local function bt()local q,b,H=a.st,W(),db()local A=H.m
local av,k=N(1,N(A.top or 0,b.cash+b.bank)//Q),0
while av>1 do av=av//2;k=k+1 end
k=L(20,b.dead.age//4)+L(15,k*9//10)+L(12,N(A.fame or 0,sT(b))//8)+(A.opus and 10 or 0)+(A.mayor and 8 or 0)+L(9,(q.fam and#q.fam.kids or 0)*3)+(H.ds==2 and 6 or 0)+b7(H.ad)*2-L(15,(A.cell or 0)//26)av=0
for C,g in ipairs(b.pp)do
if g.mate and g.mate>=2 then k=k+5 elseif not g.kin and g.rel>=70 then av=6 end
end
return V(k+av,1,100)end
local function re(k)return k>=85 and d(-8940)or k>=65 and d(-8941)
or k>=45 and d(-8942)or k>=25 and d(-8943)or d(-8944)end
local function sP(fG,aN,a9,bg)return a.cap(G(E.CAUSE[fG]or E.CAUSE.ill))..', '..G(aN)..(a9 and' ('..G(a9)..')'or'')..', '..a.years(bg)
end
local function kU(av)local v,F=a.st.diary or{},{}for j=#v,1,-1 do
local u=v[j]if#F>=av then break end
if u[2]=="life"and not u[5]then
local ds,dw=a.Press.line(u,true),a.Press.line(u,false)if ds==dw and type(u[3])~=type(u[4])then if a.ru then dw=''else ds=''end end
if#ds<170 and not ds:find('^Новый год')and not dw:find('^New year')then table.insert(F,1,{a.st.y0+u[1]//336,ds,dw})end
end
end
return F
end
local function Ce()local q,b,H=a.st,W(),db()local v=b.dead
if not v or v.rec then return end
v.rec,H.k0,v.sc,v.came=true,M(),bt(),1+(q.fam and#q.fam.kids or 0)+N(0,b.fame and b.fame[v.town]or 0)*4
for C,g in ipairs(b.pp)do if g.rel>=30 then v.came=v.came+1 end end
if H.dk and not H.ds then H.ds=1 end
local c,cW,O=q.towns[v.town],q.y0+v.day//336,p2()O[#O+1]={n=om(b),f=b.sex==2,b=cW-v.age,d=cW,a=v.age,k=H.k0,ca=v.cause,sc=v.sc,c=w.pair(c),
l=tK(c),w=H.m.opus,x=kU(3)}if#O>24 then table.remove(O,1)end
a.keepFile('simhall.txt',a.dump(O))end
local CE=E.die
function E.die()CE();pcall(Ce)end
local function x6(f,b,b_)if f=='days'then return b_ elseif f=='mayor'then return b.mayor and 1 or 0 elseif f=='cash'then return b.cash
elseif f=='money'then return b.cash+b.bank elseif f=='seen'then return b7(b.seen)elseif f=='kids'or f=='grown'then
b_=0
for C,o in ipairs(a.st.fam and a.st.fam.kids or{})do if f=='kids'or a.st.day-o.b>=18*336 then b_=b_+1 end end
return b_
elseif f=='skill'then return b.skill elseif f=='edu'then return b.edu elseif f=='tier'then return b.mayor and 4 or b.job and b.job.tier or 0
elseif f=='fame'then return sT(b)elseif f=='home'then return b.home and b.home.own and 1 or 0 end
return E.age()end
local function wH(H)local b=W();return not H.dk and not b.dead and a.st.day-b.day0<=90 and#H.heads==0 end
local function CA(H,b)local v=ak:get(22)[H.dk]
local f,b_,dr=v[1],a.st.day-H.dd,v[6]or 0
if f=='pure'and b.jail or f=='home'and b.town~=H.dc or f=='free'and b.job then return false end
if x6(v[4],b,b_)>=(f=='road'and H.dn or v[5])then return true end
if dr<0 and b_>-dr or dr>0 and E.age()>=dr then return false end
end
local function CB(j)local q,b,H=a.st,W(),db()if not wH(H)then return end
H.dk,H.dd,H.dc,H.dn=j,q.day,b.town,L(12,N(3,#q.towns-1))local v=ak:get(22)[j]if j==1 then
a.pay('hero',{b.town,'folk'},b.cash,'gift');a.pay('bank',{b.town,'folk'},b.bank,'gift')
end
be({'2Bn','2Bn'},v[2],{cn(v[3][1]),cn(v[3][2])})a.save()end
as.dares=function()local H,q,R=db(),af().stars,ak:get(22)local cq,n=wH(H),R[H.dk]local e={{'h',d(-8946)},{'s',d(-8947)..b7(q)..d(-1321)..#R},
{'t',n and(H.ds==2 and d(-8948)or H.ds==1 and d(-8949)or d(-8950))..G(n[2])..'. '..cn(G(n[3]))or cq and d(-8951)
or d(-8952)}}for j,v in ipairs(R)do
local ah,bJ=G(v[2]),cn(G(v[3]))e[#e+1]=jy(ah,bJ,cq and gu(ah..'?',bJ,d(-8953),CB,j),q[v[1]]and true or false)
end
return e
end
local function r1(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function xe(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local function r0(z)for C,i in ipairs(ak:get(23))do if i[1]==z then return i end end end
local function r_(i,H,b)return not(i[1]=='clean'and H.dirty)and L(100,x6(i[5],b)*100//i[6])or 0 end
local function BV(i)local H=db()if#H.al>=3 or W().dead then return end
if r_(i,H,W())>=100 then a.note(d(-8954));return end
H.al[#H.al+1]=i[1]be({'2Bx','2Bx'},i[2],r1(i))a.save()end
as.aims=function()local H,b=db(),W()local e,cf={{'h',d(-8956)},{'s',d(-8957)..#H.al..d(-7627)}},{}
for C,z in ipairs(H.al)do
local i,v=r0(z),H.ad[z]cf[z]=true
e[#e+1]={'s',G(i[2])..': '..G(r1(i))..' '..xe(i)}local x=r_(i,H,b)e[#e+1]={'bar',v and d(-8958)..v or'',v and 100 or x,v and''or i[1]=='clean'and H.dirty and d(-8959)or x..'%'}
end
if#H.al>=3 or b.dead then
e[#e+1]={'t',d(-8960)}
return e
end
e[#e+1]={'t',d(-8961)..(3-#H.al)..d(-8962)}for C,i in ipairs(ak:get(23))do
if not cf[i[1]]then
local ah,bJ=G(i[2]),G(r1(i))
e[#e+1]=jy(ah..' · '..xe(i),bJ,gu(ah..'?',bJ..d(-8963),d(-5261),BV,i))end
end
return e
end
as.obit=function()local q=a.st
local b=q and q.hero
local v=b and b.dead
if not v then return{}end
return{{'img',684,function(t,C,m)local H,vE=db(),a.Ties
local D,c,cW,k=ak:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,m,d(-8964),28,true)t:line(10,m+36,470,m+36);t:line(10,m+39,470,m+39);t:line(10,m+65,470,m+65);t:line(10,m+572,470,m+572)
s.mid(0,480,m+43,w.name(c)..' · '..cW..d(-8965),16)local n=G(D[(cW+v.age)%2+1])s.mid(0,480,m+74,n,s.width(n,26)<=440 and 26 or 20,true)local bC=m+114
t:rect(14,bC,152,166);t:rect(17,bC+3,146,160)a.Face.hero(t,20,bC+5,1.38)
s.bold(180,bC,cM(E.name(),22,284),22)s.text(180,bC+30,(cW-v.age)..' — '..cW,19)kZ(sP(v.cause,w.pair(c),tK(c),v.age)..'.',180,bC+58,284,18,3)s.text(180,bC+134,d(-8966)..(v.came or 1)..d(-8967),18)
bC=kZ(G(D[3]),16,bC+176,448,18,3)+4
local ac,i,e=pcall(vE and vE.words)if not(ac and type(i)=='table')then
for C,g in ipairs(b.pp)do if not g.kin and not g.mate and g.rel>=60 and(not e or g.rel>e.rel)then e=g end end
i=e and d(-8968).._.name(e)..'.'
e=nil
end
for C,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bC=kZ(G(p),16,bC,448,18,3)+4 end
for C,u in ipairs(kU(4))do
if bC<m+500 then s.bold(16,bC,u[1]..'',16);bC=kZ(a.L(u[2],u[3]),74,bC,390,16,2)+3 end
end
local aC,h8={},0
for C,g in ipairs(b.pp)do h8=h8+(g.lent or 0)end
if h8>0 then aC[1]=d(-8969)..a.money(h8)end
for C,a8 in ipairs(ma.left)do aC[#aC+1]=a8()end
if aC[1]and bC<m+520 then kZ(d(-8970)..table.concat(aC,', ')..'.',16,bC+2,448,17,2)end
s.bold(16,m+582,cM(re(k),20,350),20);s.bold(376,m+578,k..'/100',28)
for j=0,4 do fN(t,34+j*40,m+636,15,k>=10+j*18)end
if H.dk then s.text(230,m+626,cM(G(ak:get(22)[H.dk][2])..(H.ds==2 and d(-8971)or d(-8972)),17,236),17)end
end}}end
local m8=2
local function qg(b3)return function()m8,s.page=b3,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
local nR=as.dead
as.dead=function()local q=a.st
local b=q and q.hero
local az=nR()local v=b and b.dead
if not v then return az end
local c,cW=q.towns[v.town],q.y0+v.day//336
local e={{'h',d(-988)},{'h',E.name()},{'t',(cW-v.age)..' — '..cW..'. '..sP(v.cause,w.pair(c),tK(c),v.age)..'.'},
{'t',d(-8973)..a.money(b.cash+b.bank)..'.'},{'gap',8}}e[#e+1]={'b',d(-8974),dj('mortality')}for j=1,#az-1 do if az[j][1]=='b'then e[#e+1]=az[j]end end
e[#e+1]={'g',{d(-8975),dj('obit')},{d(-8976),qg(2)},
{d(-8977),function()s.home('start');s.go('creator')end},{d(-8978),function()s.home('start')end}}return e
end
local function br(u)return V(W().cash//1000*u[2],u[3]*Q,u[4]*Q)end
local function aO(x,i,t)return(G(x):gsub('{([nmg])}',function(f)if f=='n'then return G(i.n)elseif f=='g'then return t or''end
return i.w and G(i.w)or i.sr and d(-8979)or a.money(i.v or 0)end):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1'))
end
local function an(u,i)local b,H,A=W(),db(),u.m
a.Self.apply(u,{as={st='_',m='_',cash='_'},why='ill',floor=12})H.hon=V(H.hon+(u.hon or 0),-100,100)H.relic=u.relic or H.relic
if u.st then b.stats=b.stats or{4,4,4,4,4,4};b.stats[u.st]=b.stats[u.st]+1 end
if u.will then H.will={k=u.will,n=u.will=='rich'and i.v or 50,by=a.year()+10}end
if not A then return end
local f=A[1]local k=f=='g'and(A[2]+a.rnd(A[3]))*Q or f=='v'and i.v or br(A)if f=='f'and b.cash<k then return end
if f=='l'or f=='f'then
k=L(k,b.cash)a.pay('hero',{b.town,'folk'},k,'legacy')
else a.pay('world','hero',k,'legacy')end
return a.money(k)end
local function so(i,D)local b=W()if D.pay then
if b.cash<i.v then a.note(a.F(d(-256),a.money(i.v)));return false end
a.pay('hero',{b.town,'biz'},i.v,'legacy')
end
local l=D.try and(a.rnd(100)<=V(D.try[2]+(b.stats and b.stats[D.try[1]]or 4)*6,8,93)and D.ok or D.no)or D.luck and(a.rnd(100)<=D.luck and D.ok or D.no)or D
local t=an(D,i)if l~=D then t=an(l,i)or t end
return aO(l.x,i,t)end
local iZ='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local pa=setmetatable({t=function(i)return aO(ak:get(i.i).t,i)end,x=function(i)return aO(ak:get(i.i).x,i)end},{__index=function(C,f)local i=f=='o'and a.st.scenes[1].a
local D={}for j,p in ipairs(i and ak:get(i.i).o or D)do D[j]={function()return aO(p.l,i)end,function()return so(i,p)end}end
return i and D
end})for z in iZ:gmatch('%S+')do am.def(z,pa)end
local function aM(z,i)i.i=31+#iZ:sub(1,iZ:find(z,1,true)):gsub('%S+','')return am.push(z,i)end
local BD={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local function Cp(H,b)local q=a.st
local Y,m,y=q.day,a.year(),H.heads[#H.heads]if b.jail and H.will then H.will.bad=true end
if b.jail or b.army or am.waiting()>0 then return end
local i,r,z=y and{n=y.n,f=y.f},H.will,nil
if not y then
elseif H.due and Y>=H.due then
local k=b.cash//Q*3
local n=k>=100000 and 10000 or k>=10000 and 1000 or 100
i.v=N(2000,L(1000000,(k+n//2)//n*n))*Q
if aM('dy_will',i)then H.due=nil end
return
elseif H.r2 and Y>=H.r2 then if aM('dy_relic',i)then H.r2=nil end return
elseif r and(r.k=='rich'and b.cash+b.bank>=r.n or r.k=='fame'and(b.fame and b.fame[b.town]or 0)>=r.n or r.k=='pure'and not r.bad and m>=r.by)then
if aM('dy_done',i)then H.will=nil;be({'2CK','2CK'})end
return
elseif r and(r.bad or m>r.by)then if aM('dy_fail',i)then H.will=nil end return end
if Y-b.day0<150 or a.hash(q.seed,Y,93)%6>0 then return end
local F={}
if y and Y-(H.fd or-999)>500 then
for f in('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+')do if not H.used[f]then F[#F+1]=f end end
end
if F[1]then
z=F[a.rnd(#F)]i.v=br({0,30,12,2500})if z=='dy_cousin'or z=='dy_rumble'then
local l=a.rnd(384)
i.f,i.n=l%2==0,om({sex=l%2+1,n=l%12+1,s=l//12%16+1})end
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
be({'2CL','2CL'},u.n)end
end
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
local H=db()local A=H.m
A.top,A.fame,A.cell,A.mayor=N(A.top or 0,b.cash+b.bank),N(A.fame or 0,sT(b)),(A.cell or 0)+(b.jail and 1 or 0),A.mayor or b.mayor and true
H.dirty=H.dirty or b.jail and true
local l=H.dk and not H.ds and CA(H,b)if l or l==false and not H.ds then
local v,n=ak:get(22)[H.dk],af().stars
H.ds=l and 2 or 1
if l then
n[v[1]]=(n[v[1]]or 0)+1
mP()a.Self.fame(b.town,8)be({'2CM','2CM'},v[2])
end
a.note(l and d(-8983)..G(v[2])..d(-8984)or d(-8985)..'. '..G(v[2])..d(-8986))
end
for C,z in ipairs(H.al)do
local i=not H.ad[z]and r0(z)if i and r_(i,H,b)>=100 then
H.ad[z]=a.year()be({'2CR','2CR'},i[2],E.STATS[i[4]][1])
end
end
Cp(H,b)end)local ta
a.on('begin',function()local q=a.st
local b=q and q.hero
if not b then return end
local H,O,f=db(),p2(),af()H.tr={}for B=1,L(4,#O)do
local u=O[a.hash(q.seed,q.day,B)%#O+1]local ja=G(u.n)==G(om(b))for C,p in ipairs(H.tr)do ja=ja or p.n==u.n end
if not ja then H.tr[#H.tr+1]={n=u.n,f=u.f,b=u.b,d=u.d,k=u.k,w=u.w}end
end
if ta then return end
for j=#f.worlds,1,-1 do if f.worlds[j].seed==q.seed or j<#f.worlds-6 then table.remove(f.worlds,j)end end
f.worlds[#f.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=w.pair(q.towns[1])}
mP()end)local D3=J.make
function J.make(ce,cW,f_)local r=ma.world
ma.world=nil
local kg=r and r.y0==cW and r.nn==f_
if kg then J.size(r.sz)end
return D3(kg and r.seed or ce,cW,f_)end
local BK={14,16,8,-18,8,0,3}local fq=a.Family
local bv=fq and fq.continueAs
if bv then function fq.continueAs(j)local q=a.st
local az=q.hero
local v=az.dead
ta=true
local l=bv(j)ta=nil
if not(l and v)then return l end
local H,b=db(),W()local cW,f=q.y0+v.day//336,H.k0 or 7
H.heads[#H.heads+1]={n=om(az),f=az.sex==2,b=cW-v.age,d=cW,age=L(70,v.age),look=az.look,k=f,w=H.m.opus}
if#H.heads>8 then table.remove(H.heads,1)end
H.hon=V(H.hon+BK[f],-100,100)a.Self.fame(b.town,H.hon//4)b.stats=b.stats or{4,4,4,4,4,4}if H.hon>=50 or H.hon<=-50 then b.stats[H.hon>0 and 5 or 1]=L(10,b.stats[H.hon>0 and 5 or 1]+1)end
for C,z in ipairs(H.al)do
local i=H.ad[z]and r0(z)if i then
b.stats[i[4]]=L(10,b.stats[i[4]]+1)be({'2CS','2CS'},E.STATS[i[4]][1],i[2])end
end
H.m,H.will,H.k0,H.al,H.ad,H.dirty,H.dk,H.ds,H.due,H.r2={},nil,nil,{},{},nil,nil,nil,q.day+5,q.day+60
a.save()return true
end end
as.clan=function()local H=db()local l,r,mL=H.relic,H.will,H.hon
local e={{'h',d(-8989)..E.name():match('%S+$')},{'s',d(-3640)..#H.heads+1},{'bar',d(-8990),(mL+100)//2,mL..''}}
if l then
e[4]={'s',d(-8991)..(l=='watch'and d(-8992)or l=='ring'and d(-8993)or d(-8994))}end
if r then
e[#e+1]={'t',(r.k=='rich'and d(-8995)..a.money(r.n)or r.k=='fame'and d(-8996)
or d(-8997))..d(-8998)..r.by..d(-8999)}end
e[#e+1]={'b',d(-9000),dj('legacy')}for j=#H.heads,1,-1 do
local p=H.heads[j]
e[#e+1]={'img',120,function(t,h,m,hK)s.round(h,m,hK,112)t:rect(h+8,m+6,92,100)a.Face.who(t,h+10,m+8,0.8,p)s.bold(h+114,m+10,cM(G(p.n),20,hK-122),20)s.text(h+114,m+38,cM(p.b..' — '..p.d..' · '..G(ak:get(23+p.k)[4]),18,hK-122),18)if p.w then kZ('«'..G(p.w)..'»',h+114,m+64,hK-124,16,2)end
end}end
return e
end
local function q_(i)local j,o,f=i[2],ctx.storage,af()local y='sim'..j..'.txt'local az=f.slots[j]local ju=az and az.alt
if i[1]==1 then
local jT=az and not ju or nil
if not(a.save()and a.writeFile(jT and y..'b'or y,a.saved()))then
a.note(d(-9001));return
end
local pP=ql()pP.alt=jT
f.slots[j]=pP
if not mP()then
f.slots[j]=az
a.note(d(-9002));return
end
a.note(d(-9003)..j..'.')return
elseif i[1]==2 then
if j==0 then a.forget()else pcall(o.remove,o,y);pcall(o.remove,o,y..'b')end
f.slots[j]=nil
else
local ac,n=pcall(o.read,o,ju and y..'b'or y)if not(j>0 and ac and a.restore(n)or j==0 and a.load())then
a.note(d(-9004))
return
end
f.slots[0]=ql()s.home(W().dead and'dead'or'hero')end
if not mP()then a.note(d(-9002))end
end
local function by(i)return function()q_(i)end end
as.slots=function()local FX=af().slots
local b=a.st and a.st.hero
local cA=b and not b.dead
local e={{'h',d(-9005)}}for j=0,5 do
local n=j==0 and cA and ql()or FX[j]local bJ,t=n and G(n.n)..', '..CC(n),{'g'}e[#e+1]={'s',(j==0 and d(-9006)or d(-9007)..j)..': '..(n and bJ..' · '..G(n.c)..' · '..a.money(n.cash)or d(-9008))}
if n and not(j==0 and cA)then
t[2]={d(-9009),gu(d(-9010)..j..'?',d(-9011),d(-9009),q_,{0,j})}
end
if cA and j>0 then
t[#t+1]={d(-9012),n and gu(d(-9013)..j..'?',bJ..d(-9014),d(-9015),q_,{1,j})or by({1,j})}end
if n and(j>0 or not cA)then
t[#t+1]={d(-9016),gu(d(-9017),bJ..d(-9018),d(-9016),q_,{2,j})}end
if t[2]then e[#e+1]=t end
end
return e
end
a.on('saved',function()
local q=a.st
local A=af().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
cs.slots[0]=ql()mP()end
end)a.on('forgot',function()af().slots[0]=nil
mP()end)local function xV(u)return sP(u.ca,u.c,u.l,u.a)end
local function GC(u)
local U=a.Create
ma.world,U.year,U.nations,U.code=u,u.y0,u.nn,''s.home('start');s.go('creator')end
as.roster=function()local R=m8==1 and af().worlds or p2()local e={{'h',d(-9019)},s.tabs({d(-9020),d(-9021)},m8,function(f)qg(f)()end)}
if not R[1]then
e[3]={'t',m8==1 and d(-9022)or d(-9023)}end
for j=#R,1,-1 do
local u=R[j]local n=m8==1 and d(-9024)..u.nn..' · #'..u.seed or xV(u)
e[#e+1]=m8==1 and jy(G(u.n)..'  ·  '..u.y0,n,gu(G(u.n)..'?',n,d(-9025),GC,u))or jy(G(u.n)..' ('..u.b..' — '..u.d..')',n,dj('bio',j))end
return e
end
as.bio=function(j)local u=p2()[j]if not u then return{{'h',d(-9026)}}end
local e={{'h',d(-9027)},{'t',G(u.n)..' ('..u.b..' — '..u.d..'), '..G(ak:get(23+u.k)[4])..'. '..xV(u)..'.'},{'t',re(u.sc)..': '..u.sc..'/100.'},{'t',u.w and'«'..G(u.w)..'»'or''}}for C,A in ipairs(u.x)do local n=a.L(A[2],A[3]);if n~=''then e[#e+1]={'s',A[1]..' · '..n}end end
return e
end
local function F5(f,b)local k=0
for C,g in ipairs(b.pp)do if g.mate then k=9 elseif not g.kin then k=k+1 end end
return({b.home,b.job or b.mayor,b.shifts>=6,b.cash+b.bank>=50*Q,b.edu>=2 or b.learnt>0,k>=2,k>=9 or#db().al>=3 or b.home and b.home.own})[f]
end
local function eX(k)return function()s.stack[#s.stack][2]=k;s.page=1 end end
as.help=function(f)local R=ak:get(21)if not f then
return{{'h',d(-9028)},{'img',560,function(C,h,m,r)local bl=(r-8)//2
for j,v in ipairs(R)do
local ba,a7=h+(j-1)%2*(bl+8),m+(j-1)//2*56
s.round(ba,a7,bl,50);s.foot(ba,a7,bl,50)s.bold(ba+8,a7+3,cM(G(v[1]),17,bl-14),17)s.text(ba+8,a7+27,cM(G(v[2]),14,bl-14),14)s.hit(ba,a7,bl,50,eX(j))end
end}}end
local e,b={{'h',G(R[f][1])}},a.st and a.st.hero
local cA,k8=b and not b.dead,0
for j,n in ipairs(ak:get(f))do
if f>1 then e[#e+1]={'t',cn(G(n))};e[#e+1]={'gap',8}else
local bM=cA and F5(j,b)e[#e+1]={'img',30,function(t,h,m)t:rect(h,m+2,20,20)if bM then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,cn(G(n[1])),20)end}if not bM and k8<4 then e[#e+1]={'s',cn(G(n[2]))}end
if not bM then k8=k8+1 end
end
end
e[#e+1]={'g',{d(-9029),eX(nil)},{d(-9030),eX(f%#R+1)}}return e
end
as.menu=function()local q=a.st
local cA=q and q.hero and not q.hero.dead
return{{'h',d(-9031)},{'b',d(-9005),dj('slots')},
{'b',d(-9032),qg(1)},{'b',d(-9028),dj('help')},{'b',d(-9033),function()a.setLang(not a.ru)end},{'b',d(-784),dj('log')},
{'b',d(-9034),dj('creator')},{'b',d(-9035),function()if not cA or a.save()then s.home('start')end end},{'b',d(-9036),function()if cA and not a.save()then return end
a.note(d(-9037))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-9038)..q.seed or'')..' · '..a.memKB()..' KB'}}end
local F1=as.start
as.start=function()local e=F1()table.insert(e,{'g',{d(-9005),dj('slots')},{d(-9019),qg(2)},
{d(-9028),dj('help')},{a.ru and'English'or'Русский',function()a.setLang(not a.ru)end},{d(-9039),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-9037));pcall(ctx.quit,ctx)end}})
return e
end
local k=#s.dealsMore
s.dealsMore[k+1]={{'2By','2By'},'aims'}s.dealsMore[k+2]={{'2Bo','2Bo'},'dares'}s.dealsMore[k+3]={{'2DG','2DG'},'clan'}end
do
local a=Sim
local d,s,E,w,_,am,J,ai=a.L,a.U,a.Hero,a.Town,a.People,a.Scene,a.W,a.rnd
local V,L,N,G=a.clamp,math.min,math.max,a.T
local function W()return a.st.hero end
local function Y()return a.st.day end
local ak=a.data(1417,76,76,nil)local function db()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+ai(120)}};q.dr=H end
return H
end
local function be(j,c)local g=ak:get(76)[j];a.Press.note('life',{g[1],g[2]},0,{c[1],c[2]})end
local function aO(x,i,n)
local gO=G(x)if gO:find('{',1,true)then
local j,o,A=(i.f and 12 or 0)+(i.n or 1),ak:get(75),i.m
A=type(A)=='number'and a.money(A)or G(A)or''gO=gO:gsub('{(%a)}',{n=i.n and _.name(i)or'',g=o[1][j],v=o[2][j],m=A,s=a.money(n or i.v or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return(gO:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
local function f2(j,aI)return ai(100)<=(j>0 and V(aI+(E.q(j)+5)*6,8,92)or aI)end
local function br(dz,ec,av)return N(ec*40,L(W().cash//100*dz,av*40))end
local function bz(y)return{f=y,n=ai(12),s=ai(16),age=N(18,E.age()+ai(21)-9)}end
local function eu(i,zS,ic,xO)local c=a.st.towns[zS]local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=zS,rel=ic,met=Y(),last=Y(),lent=0,home=0,work=0,dr={xO[1],xO[2]}}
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
local b,H,F=W(),db(),{}local v,D,h=H.d,H.o,H.z
local n=u.gain==1 and(i.v or 0)or u.gain and(u.gain[1]+ai(u.gain[2])*100)*40 or 0
local o=u.cost and L(b.cash,u.cost>1 and u.cost*40 or i.v or 0)or u.part and L(b.cash,br(10,5,3000))or 0
if o>0 then a.pay('hero',u.part and'world'or{b.town,'folk'},o,'dream')end
if n>0 then a.pay(a.st.towns[b.town].folk<n and'world'or{b.town,'folk'},'hero',n,'dream')end
a.Self.apply(u,{as={satiety='food',gain='_',cost='_',part='_',q='_',cash='_',fund='_'},floor=8})F[1]=u.x and aO(u.x,i,n)o=u.fund and v and u.fund*40
if o then
if o<0 then o=-L(v.fund,-o);if o<0 then a.pay('world',{v.home,'folk'},-o,'dream')end end
v.fund=v.fund+o
if o~=0 then F[#F+1]=(o>0 and'+'or'-')..a.money(math.abs(o))..d(-9595)end
end
o=u.fame
if o then F[#F+1]=d(-9596)..(o>0 and'+'or'')..o..'.'end
o=u.q
if o and M==1 then
D.q=V(D.q+o,0,100)F[#F+1]=o>0 and d(-9597)or o<0 and d(-9598)or nil
elseif o and M==2 then
h.q=V(h.q+o,0,100)if o>0 then F[#F+1]=d(-9599)end
elseif o and v then v.q=V(v.q+o,0,100)end
if u.dust and v then v.pr,v.since=L(100,v.pr+u.dust),Y()end
D.pr,h.fin=u.pr or D.pr,u.fin or h.fin
if u.kin then
local ah=eu(i,b.town,u.rel,u.kin)if ah then F[#F+1]=a.F(d(-8564),ah)end
end
o=u.finish
if o then
local r=ak:get(42+D.k)local p=D.q+ai(17)-9
local y=p>=80 and 3 or p>=48 and 2 or 1
local cc,a9=({4,18,40})[y],J.natOf(E.town())
D.fin,D.turn=y,nil
for C,c in ipairs(a.st.towns)do
if J.natOf(c)==a9 then a.Self.fame(c.id,o==2 and cc//4 or c.id==b.town and cc or cc//2)end
end
D.inc,D.left=(({1,10,35})[y]+hh(r)//8*y)*40,({40,250,700})[y]E.fx({mood=({-8,15,35})[y]})if y>=2 then a.End.mark('opus',{r.t[1],r.t[2]})end
be(4-y,r.t)F[#F+1]=G(r.r[y])..(o==2 and d(-9600)or'')end
return table.concat(F,' ')end
local ir={}for j=1,3 do
ir[j]={function(i)return aO(ak:get(i.key).o[j][1],i)end,function(i)
local D,H=ak:get(i.key).o[j],db()local l,v=D[2],H.d
if l then
if not v or v.st then return''end
local ac=l[1]==0 or f2(l[1],l[2])v.q=V(v.q+(ac and l[3]or l[4]),0,100)l=an(ac and l[5]or l[6],i)return aO((ac or not D[4])and D[3]or D[4],i)..(l~=''and' '..l or'')..' '..aD(12)
end
l=D.c
l=an((not l or f2(l[1],l[2])and(not l[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return l end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(l)return false
end}end
local o3={o=ir,who=function(i)return i.n and i end,
t=function(i)return G(i.g and ak:get(37).t[i.g]or ak:get(i.key).t)end,x=function(i)return aO(i.g and ak:get(30+i.id)[i.g]or ak:get(i.key).x,i)end}am.def('dr3',o3)am.def('dr2',setmetatable({o={ir[1],ir[2]}},{__index=o3}))function aM(I,i)i.key=I;return am.push('dr'..#ak:get(I).o,i)end
local function wy(v)local F,fE,b,f9={},true,W(),ak:get(42)for C,o in ipairs(ak:get(v.k).ch[v.ch][3])do
local f,k,x,aN=o[1],o[2],0,nil
if f=='fund'then x,k=v.fund,k*40
elseif f=='fame'then aN=v.home;x=N(0,b.fame and b.fame[aN]or 0)elseif f=='pals'then for C,g in ipairs(b.pp)do if not g.kin and(g.rel or 0)>=35 then x=x+1 end end
elseif f=='craft'then for C,p in pairs(b.crafts or{})do x=N(x,p//100)end
elseif f=='fight'then x=a.Body.craft(24)elseif f=='wins'then x=a.st.mil and a.st.mil.rw or 0
elseif f=='seen'then
for C in pairs(b.seen)do x=x+1 end
k=L(k,N(2,#a.st.towns*k//18))elseif f=='fit'then x=b.health
elseif f=='days'then x=L(k,Y()-v.since)else aN=f=='here'and v.c or v.home;x=b.town==aN and not a.st.way and 1 or 0 end
F[#F+1]={G(f9[f])..(aN and w.name(a.st.towns[aN])or''),x,k,f=='fund'}if x<k then fE=false end
end
return F,fE
end
function aD(cp,h,m)
local H,b,by,q=db(),W(),Y(),a.st
local v,D,n=H.d,H.o,H.z
local aG=not m and(cp==4 and h*60+60 or cp==11 and 240-h*60)if aG and(b.jail or b.army or q.way)then return d(-8609)end
if aG and q.min+aG>a.DAY then return d(-466)end
if v and v.st then v=nil end
local r=v and ak:get(v.k)if cp==1 then
if H.d then return end
H.d={k=h,ch=1,pr=0,fund=0,q=50,p=bz(h~=2 and ai(2)==1),home=b.town,c=b.town,since=by,rest=0,did=-99}if h==2 then aD(15)end
be(4,ak:get(h).t)elseif cp==2 and v then
if v.fund>0 then a.pay('world','hero',v.fund,'dream')end
E.fx({mood=-10})be(5,r.t)H.d,H.free=nil,by+336
elseif cp==3 and v then
h=L(h,b.cash)if h<=0 then return d(-9601)end
a.pay('hero','world',h,'dream')v.fund=v.fund+h
elseif cp==4 and v and by>=v.rest and by-v.did>=10 and v.pr<100 then
local u=h*8+2
if b.energy<u+6 then return d(-1447)end
q.min,v.did=q.min+(aG or 0),by
E.fx({energy=-u})if h==1 then v.pr=L(100,v.pr+12);return d(-9602)end
if ai(100)<=aX(v)then v.pr=L(100,v.pr+30);v.q=L(100,v.q+1);return d(-9603)end
v.pr=N(0,v.pr-4)E.fx({mood=-6})return d(-9604)elseif cp==5 and v and v.pr>=100 and by>=v.rest and am.waiting()==0 and select(2,wy(v))then
local g=v.p
v.need=0
for C,o in ipairs(r.ch[v.ch][3])do if o[1]=='fund'then v.need=o[2]*40 end end
if aM(2+v.k*4+v.ch,{f=g.f,n=g.n,s=g.s,age=g.age,c=v.k==2 and v.c or v.home})and h then s.go('scene')end
elseif cp==14 then s.go(h,m)elseif cp==15 then
local R,a9={},J.natOf(q.towns[v.c])for C,c in ipairs(q.towns)do if c.id~=v.c and J.natOf(c)==a9 and not(q.tl and q.tl[c.id]or{}).gone then R[#R+1]=c.id end end
if R[1]then v.c=R[ai(#R)]end
elseif cp==16 then
r=ak:get(42+D.k)local av=42+hh(r)*45//100
D.did,D.pr=by,D.pr+h
if m<0 or D.q<av then D.q=V(D.q+(m<0 and m or L(m,av-D.q)),0,100)end
a.Body.gain(r.c[1],60)if D.pr>=100 then D.pr,D.turn=100,by+1 end
elseif cp==6 then H.past[#H.past+1]={H.d.k,H.d.st};H.d=nil
elseif cp==7 then H.o={inc=D.inc,left=D.left}elseif cp==8 then h.auto=not h.auto or nil
elseif cp==9 then
r=ak:get(42+h)if D.k and not D.fin or hh(r)<35 then return end
H.o={k=h,st=1,pr=0,q=38+hh(r)//8,inc=D.inc,left=D.left}
be(6,r.t)elseif cp==11 and D.k and not D.fin and not D.turn and by-(D.did or-99)>=7 then
r=ak:get(42+D.k)local k,p=br(2,6,400),D.q
if h==3 and b.cash<k then return a.F(d(-256),a.money(k))end
if h<3 and b.energy<20 then return d(-9605)end
q.min=q.min+aG
if h==3 then
a.pay('hero',{b.town,'folk'},k,'dream')D.did,D.q=by,L(100,p+4)return(p>=70 and d(-9606)or p>=48 and d(-9607)
or d(-9608))..d(-9609)..D.q..'/100.'end
E.fx({energy=h==1 and-12 or-14})k=hh(r)if h==1 then
p=ai(100)<=35+k//2+(E.q(6)+5)*2
aD(16,5+k//34,p and 2 or 0)return p and d(-9610)or d(-9611)
end
p=ai(100)<=62-k//3
aD(16,10+k//25,p and-2 or 0)return p and d(-9612)or d(-9613)elseif cp==12 and v then
local dI=L(v.need or 0,v.fund)
if dI>0 then a.pay('world',{v.home,'biz'},dI,'dream')end
v.fund,v.need=v.fund-dI,nil
if v.ch>=4 then aD(13);return d(-9614)end
v.ch,v.pr,v.rest,v.since=v.ch+1,0,by+(r.last and 200+ai(250)or 450+ai(600)),by
if v.k==2 then aD(15)end
return d(-9615)..G(r.ch[v.ch][1])..d(-9616)elseif cp==13 and v then
local t,f,y,g=v.q>=75 and 3 or v.q>=42 and 2 or 1,v.k,b.fame or{},v.p
local c=a.st.towns[v.home]v.st,v.e,b.fame=t,by,y
if v.fund>0 then a.pay('world','hero',v.fund,'dream');v.fund=0 end
be(10-t,r.t)if t>1 then
if f~=2 and f~=4 then y[c.id]=(y[c.id]or 0)+(f==3 and 15 or 20)*(t-1)end
if f==3 and t==3 then an({gain=1},{v=24000})end
if f==2 then eu(g,v.c,45*(t-1),ak:get(76)[10])end
if f==4 and not(b.home and b.home.own and b.home.town==c.id)then
for j=1,#c.plots do
local eb,p=w.at(c,j)if eb and eb.cap>0 and eb.cap<=8 and w.isOpen(c,j)and w.ownerOf(p)==0 then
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
local H,by=db(),q.day
local v,D,h=H.d,H.o,H.z
if(D.left or 0)>0 then D.left=D.left-1;a.pay('world','hero',D.inc,'royalty')end
if b.jail or b.army or q.way then return end
if v and(v.st or 0)>1 then E.fx({mood=v.st==3 and 3 or 1})end
if v and v.st then v=nil end
local c6=am.waiting()==0
if not v then
if c6 and not H.d and not H.ask and E.age()>=17 and by-b.day0>=60 then H.ask=true;aM(40,{})end
else
local r=ak:get(v.k)if v.auto and b.energy>=40 then aD(4,1,true)end
if r.last and E.age()>r.last then v.q,v.ch=N(0,v.q-40),4;aD(13)elseif by-v.since>1680+(v.ch==1 and 336 or 0)then if c6 then aM(41,{m=r.t})end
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
local x,g=h.k==4 and(h.n>=3 and 900+ai(12)*100 or 10+ai(20))*40 or nil,h.p
if aM(55+h.k*4+L(h.n,3),{f=g.f,n=g.n,s=g.s,age=g.age,v=x,m=x})then h.n,h.nx=h.n+1,by+420+ai(500)end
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
if v and not v.st then aC[1]=a.F(d(-9617),G(ak:get(v.k).t))end
if D.k and not D.fin then aC[#aC+1]=a.F(d(-9618),G(ak:get(42+D.k).t))end
if h.k and not h.fin then aC[#aC+1]=a.F(d(-9619),G(ak:get(53+h.k).t))end
return aC[1]and table.concat(aC,', ')or nil
end)end
local function cF(cp,h,m)return function()local l=aD(cp,h,m);if type(l)=='string'and l~=''then a.note(l)end end end
local function we(t,h,m,bv,n,i7)s.round(h,m+4,16,16,3)if bv then for f=0,1 do t:polyline({h+3,m+12+f,h+7,m+16+f,h+13,m+7+f})end end;(i7 and s.bold or s.text)(h+26,m,n,19)end
local function hi(c,h,l7,cp,i)return s.screens.ask({c,h,l7,function()aD(cp,i)end})end
s.screens.dream=function(cv)local H,by=db(),Y()local v=H.d
if cv==0 then return hi(d(-9620),d(-9621),d(-9622),2)end
if cv then
local r=ak:get(cv)return hi(G(r.t)..'?',G(r.x)..d(-9623)..a.money(r.cost*40)..'.',d(-9624),1,cv)end
if not v then
local e={{'h',d(-9625)},{'s',d(-9626)},
{'t',d(-9627)}}if(H.free or 0)>by then e[4]={'t',d(-9628)..H.free-by..'.'};return e end
for f=1,6 do
local r,cf=ak:get(f),nil
for C,p in ipairs(H.past)do cf=cf or p[1]==f end
e[#e+1]={'b',G(r.t),cF(14,'dream',f),d(-9629)..a.money(r.cost*40),cf and d(-9630)or r.last and E.age()>r.last-8 and d(-9631)or nil}
e[#e+1]={'s',G(r.x)}end
return e
end
local r=ak:get(v.k)if v.st then
local bi=336-by+v.e
return{{'h',G(r.t)},{'s',G(ak:get(37).t[v.st])},{'t',aO(ak:get(30+v.k)[v.st],v.p)},bi>0 and{'t',d(-9632)..bi..'.'}or{'b',d(-9633),cF(6)}}
end
local o,gw,fE=r.ch[v.ch],wy(v)local dT=10-by+v.did
local e={{'h',G(r.t)},{'s',d(-1320)..v.ch..d(-9634)},{'h',G(o[1])},{'t',aO(o[2],v.p)},by<v.rest and{'note',d(-9635)..v.rest-by..d(-9636)}
or{'bar',d(-4982),v.pr},{'img',#gw*26+4,function(t,h,m)for j,p in ipairs(gw)do
local bf=m+(j-1)*26
we(t,h,bf,p[2]>=p[3],p[1])s.text(h+296,bf,p[3]==1 and(p[2]>=1 and d(-9637)or d(-4269))or p[4]and a.money(p[2])..' / '..a.money(p[3])or p[2]..' / '..p[3],18)
end
end}}if by<v.rest then
elseif v.pr>=100 then e[7]=fE and{'b',d(-9638),cF(5,1)}or{'t',d(-9639)}elseif dT>0 then e[7]={'s',d(-9640)..dT}
else
e[7]={'b',G(r.w),cF(4,1)}e[8]={'s',d(-9641)}e[9]={'b',G(r.b[1]),cF(4,2)}e[10]={'s',d(-9642)..G(ak:get(42).odds[(100-aX(v))//20+1])..d(-9643)}
end
e[#e+1]={'s',d(-9644)}e[#e+1]={'g',{a.money(400),cF(3,400)},{a.money(4000),cF(3,4000)},{a.money(40000),cF(3,40000)}}e[#e+1]={'b',v.auto and d(-9645)or d(-9646),cF(8,v)}
if v.k==2 and W().town~=v.c then e[#e+1]={'b',d(-1331),cF(14,'trip',v.c)}end
e[#e+1]={'b',d(-9647),cF(14,'dream',0)}return e
end
s.screens.opus=function(cv)local D=db().o
if cv then local r=ak:get(42+cv);return hi(G(r.t)..'?',G(r.x),d(-9648),9,cv)end
local e={{'h',d(-9649)}}if not D.k then
e[2]={'s',d(-9650)}e[3]={'t',d(-9651)}
for j=1,6 do
local r=ak:get(42+j)local k=hh(r)local wv=G(r.cn[1])..d(-9652)..G(r.cn[2])..': '..k..' / 35'e[#e+1]={'b',G(r.t),cF(14,'opus',j),nil,k<35 and wv or nil}e[#e+1]={'s',G(r.x)..(k<35 and''or' ('..wv..')')}end
return e
end
local r=ak:get(42+D.k)
local q,pT,dT=D.st,D.fin,7-Y()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(t,h,m)for j=1,5 do we(t,h,m+(j-1)*28,pT or j<q,G(r.s[j]),j==q and not pT)end end}if pT then
e[5]={'t',G(r.r[pT])..((D.left or 0)>0 and d(-9653)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-9654),cF(7)}return e
end
e[5]={'bar',d(-4982),N(0,D.pr)}if D.turn then e[6]={'t',d(-9655)}elseif dT>0 then e[6]={'s',d(-9656)..dT}
else
e[6]={'b',d(-9657),cF(11,1)}e[7]={'s',d(-9658)}e[8]={'b',d(-9659),cF(11,2)}e[9]={'s',d(-9660)}
e[10]={'b',d(-9661),cF(11,3),a.money(br(2,6,400))}e[11]={'s',d(-9662)}end
e[#e+1]={'b',D.auto and d(-9645)or d(-9646),cF(8,D)}
return e
end
local fX=s.dealsMore
fX[#fX+1]={{'2M-','2M-'},'dream'}fX[#fX+1]={{'2N0','2N0'},'opus'}s.personMore[#s.personMore+1]=function(e,g)if g.dr then e[#e+1]={'s',a.cap(G(g.dr))}end end
end
do
local a=Sim
local d,s,E,w,am,_=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local as,V,L,N=s.screens,a.clamp,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local function G(x)if type(x)=='table'then return d(x[1],x[2])end return x or''end
local function W()return a.st.hero end
local function ai(k)return a.rnd(k)end
local kt=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 '
local ak=a.data(1493,138,138,nil)local function dx(f)local j=kt:find(' '..f..' ',1,true);return j and ak:get(select(2,kt:sub(1,j):gsub('%S+',''))+1)end
local va='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local function sQ(dB)local j=0
for l in va:gmatch('[^|]+')do
j=j+1
local u={l:match('^(%a+) (%d+) (%S+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+) (.*)$')}if j==dB or u[1]==dB then for f=2,9 do u[f]=math.tointeger(tonumber(u[f]))end;u.i=j;return u end
end
end
local bp,sn
local function g_()local m=a.st and a.year()or 1900
if m~=bp then bp,sn=m,sQ(1);for j=2,9 do local u=sQ(j);if m>=u[2]then sn=u end end end
return sn
end
local uX=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local BN=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function db()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+ai(200),q.day-30 end
return H
end
local function aO(x,i,K)local n=G(x):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end)
if n:find('{',1,true)then
local ah=i.n and _.name(i)or''n=n:gsub('{([nvmstc])}',function(f)if f=='n'then return ah elseif f=='s'then return K or''elseif f=='c'then return w.name(E.town())elseif f=='v'then
local k=ah:match('^%S+')or''local h=k:match('^(.*)а$')
if not a.ru then return k elseif h then return h..((h:find('ж$')or h:find('ш$')or h:find('ч$')or h:find('щ$')or h:find('ц$'))and'ей'or'ой')end
h=k:match('^(.*)я$')if h then return h..'ей'end
h=k:match('^(.*)й$')or k:match('^(.*)ь$')return h and h..'ем'or k..'ом'elseif f=='t'then return G(dx('ea_'..(i.e or'net')).t)
elseif i.q then return G(dx('ask')[i.q])end
return tostring(i.m or'')end)n=n:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')end
return(n:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
local function br(g)return V(W().cash//100*g[1],g[2]*Q,(g[3]or 60000)*Q)end
local function iK()local o=a.st.civ;return o and o.of end
local function al(D,i)local X=D.back and iK()return D.p and br(D.p)or(D.pv or D.put and not db().lend)and i.v or D.pn and D.pn*Q or X and L(X.took,N(60*Q,W().cash//10*4))end
local function wn()return a.Law and a.Law.case(a.W.natOf(E.town()))end
local function kB(oj)local l=ai(100000);return{n=l%12+1,s=l//12%16+1,f=not oj and l//192%2==1}end
local function ne(x)return(x>0 and'+'or'')..x end
local function dM(y,i,l)local q,b,H=a.st,W(),db()local c=E.town()local o=y.g and(y.g[1]+ai(y.g[2]))*Q or(i.v or 0)*(y.gv or 0)//10+(y.gp and br(y.gp)or 0)
if o>0 then
local f=y.src or'folk'a.pay(f~='world'and c[f]>=o and{c.id,f}or'world','hero',o,'echo');l.m,l.s=l.m+o,a.money(o)end
local X=iK()o=L(b.cash,(y.burn or y.lose)and i.v or not y.put and al(y,i)or 0)if o>0 then
a.pay('hero',y.back and{X.c,'gov'}or y.burn and'world'or{c.id,y.to or'folk'},o,'echo');l.m,l.s=l.m-o,a.money(o)
if y.back then X.took,X.susp=X.took-o,N(0,X.susp-25)end
end
if y.heal then b.ill=nil end
local C,bY=a.Self.apply(y,{as={st='stats',mark='_',cash='_',case='_',raise='_',quit='_',food='_',stock='_',cond='_',trust='_'},why='ill'})for C,f in ipairs({'mood','health','energy'})do l[f]=(l[f]or 0)+(bY[f]or 0)end
if y.fame then l.fame=(l.fame or 0)+y.fame end
if y.raise and b.job then
local k=E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)*y.raise//100
b.job.plus=(b.job.plus or 0)+k
l.t[#l.t+1]=(k>=0 and d(-10602)or d(-10603))..a.money(k>=0 and k or-k)..d(-1538)
end
if y.doc then H.doc,H.dd={i.n,i.s,i.f},q.day+336 end
if y.pal and#b.pp<_.MAX()then
if not i.n then local p=kB();i.n,i.s,i.f=p.n,p.s,p.f end
local ab,fP=0,0
for j=1,#c.plots do
local f,g=w.at(c,j)if f and w.isOpen(c,j)then if ab==0 and f.cap>0 and w.numOf(g)>0 then ab=j elseif fP==0 and f.jobs>0 then fP=j end end
end
b.pp[#b.pp+1]={f=i.f,n=i.n,s=i.s,age=18+ai(30),town=c.id,rel=y.pal,met=q.day,last=q.day,lent=0,home=ab,work=fP}l.t[#l.t+1]=_.name(i)..d(-10604)end
local ax=wn()if y.case then a.Law.open(c.id,y.case[1],y.case[2]*Q,y.case[3],14);l.t[#l.t+1]=d(-10605)end
if ax and y.cut then ax.days,ax.fine=N(3,ax.days*y.cut//100),ax.fine*y.cut//100 end
if y.clear then b.traits.record=nil end
if y.votes and q.civ and q.civ.camp then q.civ.camp.pts=q.civ.camp.pts+y.votes end
if y.susp and X then X.susp=L(100,X.susp+y.susp)end
if y.hard and not a.Body.has('hard')then a.Body.give('hard')end
if y.ec then H.due[#H.due+1]={k=y.ec2 and ai(2)==1 and y.ec2 or y.ec,d=q.day+y.ey*336+ai(650),n=i.n,s=i.s,f=i.f}end
if y.quit and b.job then E.lose(type(y.quit)=='table'and y.quit or{'2bk','2bk'})end
if y.pens then b.pens=N(b.pens or 0,y.pens*Q);l.t[#l.t+1]=d(-10607)..a.money(b.pens)end
if y.write or y.rew then
H.w={k=y.write or H.w0 and H.w0.k or'pure',y=a.year()+20}if y.write then l.t[#l.t+1]=G(dx('le_write').w)end
end
if y.put then
local pZ=not H.lend
if pZ then
a.pay('hero',{c.id,'biz'},i.v,'echo');l.m=l.m-i.v
H.lend={v=i.v,d=q.day+185+ai(280),e=i.k:sub(4)}end
l.t[#l.t+1]=G(dx('put')[pZ and 1 or 2])end
if y.mark then a.Press.note('life',{y.mark[1],y.mark[2]},0,l.s or'')end
if y.heist then H.he={k=y.heist,won=0,al=0,keep=100}end
local g2=H.he
if g2 then
if y.won then g2.won=g2.won+1 end
if y.al then g2.al=g2.al+1 end
if y.keep then g2.keep=y.keep end
if y.loot then
local k=({7000,11000,17000,32000})[g2.k]*Q*(40+20*g2.won)//100*g2.keep//100*y.loot//100
a.pay('world','hero',k,'loot');l.m,l.s=l.m+k,a.money(k)H.he=nil
end
if y.case then H.he=nil end
end
end
local function et(y)local g2=db().he;if y=='?'then return g2 and(g2.al>0 and'he_run'or'he_split')end;if y=='#'then return g2 and'he_'..({'train','casino','museum','mint'})[g2.k]..'1'end;return y end
local function dl(D,i)local b,ae,y=W(),{D},D
while y.try or y.luck or y.iff do
local f,ac=y.iff
if y.try then ac=a.Body.try(y.try[1],y.try[2])elseif y.luck then ac=ai(100)<=y.luck+E.q(6)*4
elseif f=='case'then ac=wn()elseif f=='rec'then ac=b.traits and b.traits.record
elseif f=='camp'then ac=a.st.civ and a.st.civ.camp
else ac=b.job end
y=ac and y.ok or y.no
ae[#ae+1]=y
end
local l={m=0,t={}}local ep
for C,p in ipairs(ae)do dM(p,i,l);ep=p.nx and et(p.nx)or ep end
if ep then local e=i.n and{n=i.n,s=i.s,f=i.f}or kB();e.k=ep;a.st.scenes[#a.st.scenes+1]={id='echo',a=e}end
local F,oG={},{}for C,p in ipairs(ae)do
for C,h in ipairs{p.x or'',p.y or''}do
if h~=''then F[#F+1]=aO(h,i,l.s);if G(h):find('{s}',1,true)then l.m=0 end end
end
end
for C,n in ipairs(l.t)do F[#F+1]=n end
if l.m~=0 then oG[1]=(l.m>0 and'+'or'-')..a.money(l.m>0 and l.m or-l.m)end
for f,k in('mood настроение health здоровье energy бодрость fame известность'):gmatch('(%a+) (%S+)')do
if l[f]and l[f]~=0 then oG[#oG+1]=(a.ru and k or f)..' '..ne(l[f])end
end
if oG[1]then F[#F+1]='('..table.concat(oG,', ')..')'end
local v=dx(i.k)a.news(i.n and{'{1}.','{1}.'}or{'{1}: {2}.','{1}: {2}.'},0,{v.t[1],v.t[2]},{(D[1][1]:gsub('[{<$].*','…')),(D[1][2]:gsub('[{<$].*','…'))})
return F[1]and table.concat(F,'\n')or d(-3338)end
am.def('echo',setmetatable({t=function(i)return aO(dx(i.k).t,i)end,x=function(i)return aO(dx(i.k).x,i)end},{__index=function(C,f)local p=f=='o'and a.st.scenes
local v=p and p[1]and dx(p[1].a.k or'')
if not v then return end
local F={}for j=1,#v.o do
F[j]={function(h)return aO(dx(h.k).o[j][1],h)end,function(h)return dl(dx(h.k).o[j],h)end,can=function(h)local k=al(dx(h.k).o[j],h)if k and W().cash<k then return a.F(d(-256),a.money(k))end
end}end
return F
end}))local function aM(f,i)i.k=f
if not am.push('echo',i)then return false end
db().last=a.st.day
return true
end
a.on('decode',function(q)local H=q.ech
if H and H.sown then H.sown['ec_-']=nil end
local ci=H and H.due or{}for j=#ci,1,-1 do if ci[j].k=='ec_-'then table.remove(ci,j)end end
local p=q.scenes or{}for j=#p,1,-1 do
if p[j].id=='echo'and p[j].a.k=='ec_-'then table.remove(p,j)end
end
end)local uh=as.scene
as.scene=function()local e=uh()local p=a.st.scenes
local u=p and p[1]if not u or u.out or not am.defs[u.id]then return e end
local z,i=u.id,u.a
local I=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local ad=uX:find(' '..tostring(I)..'=',1,true)local r=ad and uX:match('=(%S+)',ad)local k=0
for B=1,r and#e or 0 do
local a8=e[B][1]=='b'and e[B][3]
if a8 then
k=k+1
local j=k
e[B][3]=function()a8()if W().dead or not(u.out or a.st.scenes[1]~=u)then return end
local o,H=0,db()for n in r:gmatch('[^/]+')do
o=o+1
local m=n~='-'and tonumber(BN:match(' '..n..'(%d+)'))local f='ec_'..n
if o==j and m and not H.sown[f]and#H.due<24 then
local ec,eH,oj=m//1000,m//10%100,m%10
local g=oj==0 and type(i.n)=='number'and type(i.s)=='number'and i or kB(oj>0)for h=#H.due,1,-1 do if H.due[h].k==f then table.remove(H.due,h)end end
H.due[#H.due+1]={k=f,d=a.st.day+(ec+ai(eH-ec+1)-1)*336+ai(280),y=a.year(),n=g.n,s=g.s,f=g.f and true or false,j=oj==2 or nil}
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
local H,Y,m,bg=db(),q.day,a.year(),E.age()local ft=Y-H.last
local u=g_()if u[9]~=0 and ai(2)==1 then E.fx({mood=u[9]})end
local O=H.lend
if O and Y>=O.d then
local o=sQ(O.e)or u
local Au=ai(100)<=o[7]local x=Au and O.v*o[8]//10 or O.v
if aM(Au and'er_pay'or'er_lost',{v=x,m=a.money(x),e=O.e})then H.lend=nil end
return
end
if H.e~=u.i then
if H.e or m<=u[2]+2 or Y-b.day0>=370 or ai(6)==1 then
if ft>=7 and aM('er_'..u[1],{})then
H.e,H.ed=u.i,Y
local c=dx('er_'..u[1]).t
a.Press.note('event',{'2bm','2bm'},0,{c[1],c[2]})end
return
end
elseif not H.done[u[1]]and not O and Y-(H.ed or 0)>220 and ft>=28 and ai(30)==1 then
local k=br({12,15,8000})
if aM('ea_'..u[1],{v=k,m=a.money(k)})then H.done[u[1]]=1 end
return
end
local gY=q.civ
local d5=gY and gY.camp
if d5 and H.vt~=d5.day and b.town==d5.c then
H.vt=d5.day
local aF={}if gY.of and gY.of.took>0 then aF[1]='ec_ledger'end
if b.traits and b.traits.record or q.law and q.law.terms>0 then aF[#aF+1]='ec_theft'end
if aF[1]and aM(aF[ai(#aF)],kB())then return end
end
for j,h in ipairs(H.due)do
if Y>=h.d then
if h.j and not b.job then h.d=Y+168;h.w=(h.w or 0)+1;if h.w>12 then table.remove(H.due,j)end;return end
local i,xa={n=h.n,s=h.s,f=h.f,m=h.y},h.k:find('^fk')if xa then i.v=br({5,60,4000});i.m=a.money(i.v)end
if aM(h.k,i)then
table.remove(H.due,j);H.sown[h.k]=1
local c=dx(h.k).t
if not xa then a.Press.note('life',{'2bn','2bn'},0,{c[1],c[2]},h.y)end
end
return
end
end
if H.doc and Y>=(H.dd or 0)then
H.dd=Y+336
if b.health<85 or b.ill then
b.ill=nil;E.fx({health=20})a.news({'2bo','2bo'},0,_.pairs({n=H.doc[1],s=H.doc[2],f=H.doc[3]}))end
end
if Y>=H.nx then
H.nx=Y+240+ai(280)
local aF={}for f,ec,eH in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not H.sown[f]and bg>=tonumber(ec)and bg<=tonumber(eH)then aF[#aF+1]=f end end
local f=aF[1]and aF[ai(#aF)]if f and aM(f,kB())then H.sown[f]=1;return end
end
if ft<24 then return end
local r=H.w
if not r and not H.wrote and bg>=16 and bg<=34 and Y-b.day0>=56 and ai(8)==1 then
if aM('le_write',{})then H.wrote=1 end
return
end
if r and m>=r.y then
local ac,f=false,r.k
if f=='rich'then ac=b.cash+b.bank>=3000*Q or b.home and b.home.own and b.cash>=800*Q
elseif f=='love'then
local y=q.ties and q.ties.f
ac=q.fam and#q.fam.kids>0 or y and not y.st and(y.cl or 0)>=40
for C,g in ipairs(b.pp)do ac=ac or g.mate end
elseif f=='road'then local k=0;for C in pairs(b.seen or{})do k=k+1 end;ac=k>=8
else ac=not(b.traits and b.traits.record or a.Body.has('hard')or q.law and q.law.terms>0)end
if aM(ac and'le_yes'or'le_no',{q=f})then H.w,H.w0=nil,r end
return
end
local k,O=0,{}for C in pairs(H.did)do k=k+1 end
if k<3 and bg>=19 and bg<=62 and Y-(H.fd or-9999)>=2030 and Y-b.day0>=370 and ai(20)==1 then
for f in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not H.did[f]and(b.cash>=60*Q or f~='fk_fire'and f~='fk_card')then O[#O+1]=f end end
local f=a.Self.choose(O)local i=kB()i.v=f=='fk_fire'and N(40*Q,b.cash//10*7)or f=='fk_card'and N(30*Q,b.cash//10*6)or br(f=='fk_sign'and{60,200,15000}or{15,80,3000})i.m=a.money(i.v)if aM(f,i)then H.did[f],H.fd=m,Y end
end
end)a.on('begin',function()local H=a.st and a.st.ech;if H then a.st.ech={e=H.e,ed=H.ed,done=H.done}end end)
a.End.left[#a.End.left+1]=function()local H=a.st.ech
return H and(H.lend and d(-10611)..a.money(H.lend.v)or H.w and d(-10612))or nil
end
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aI=h and h.cost
if aI and(type(aI)=='function'or aI>0)then
h.cost=function(c,j)local x=type(aI)=='function'and aI(c,j)or aI
return a.st and x*g_()[z=='clothes'and 5 or 4]//100 or x
end
end
end
local nq,jH,E2=w.wage,w.yield,a.Body.points
function w.wage(c,aI)local x=nq(c,aI);return a.st and x*(100+g_()[3])//100 or x end
function w.yield(c,j)local m=jH(c,j)local e=a.st and g_()[6]or 100
if m>0 and e~=100 and w.at(c,j).cap==0 then m=m*e//100 end
return m
end
function a.Body.points(bJ)
local A=a.st and bJ and g_()[10]:match(bJ..' (%-?%d+)')return E2(bJ)+(A and tonumber(A)or 0)end
as.era=function()local u=g_()local v=dx('er_'..u[1])local e={{'h',G(v.t)..' · '..a.year()},{'t',G(v.x)},{'gap',6},{'s',d(-10613)}}
for C,l in ipairs(v.r)do e[#e+1]={'t','— '..G(l)}end
local O=a.st.ech and a.st.ech.lend
if O then e[#e+1]={'note',d(-10614)..a.money(O.v)..d(-10615)}end
local by={}for z in('war epidemic crisis boom flood building fair harvest strike'):gmatch('%a+')do if a.Press.active(z,a.st.hero.town)then by[#by+1]=a.lower(G(a.Press.KINDS:get(z).t))end end
if by[1]then e[#e+1]={'s',d(-1328)..table.concat(by,', ')..'.'}end
e[#e+1]={'img',60,function(t,h,m)local j=0
for G_ in('|'..va):gmatch('|%a+ (%d+)')do
j=j+1
local ba=h+4+(j-1)*49
t:rect(ba,m+8,40,22)for B=4,j==u.i and 36 or 0,4 do t:line(ba+B,m+10,ba+B-2,m+28)end
if j<u.i then t:line(ba+4,m+19,ba+36,m+19)end
s.text(ba-2,m+36,G_,14)end
end}if u.i<9 then e[#e+1]={'t',d(-10616)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2bv','2bv'},'era'}
a.Echo={era=g_,push=aM,get=dx,state=db}a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead then return end
if b.pens then a.pay('world','hero',b.pens,'pension')end
local B,H=b.job,db()if not B or b.jail or b.army or b.mayor or(B.wks or 0)<10 or q.day-(H.ax or 0)<150 or am.waiting()>0 then return end
local l,bg=ai(1000),E.age()local f=bg>=63 and not b.pens and l<=60 and'ax_old'or l<=6 and'ax_rum'or l<=11 and B.tier>=2 and'ax_son'or l<=16 and a.year()>=1880 and B.tier<=2 and'ax_mach'or l<=24 and b.skill>=40 and'ax_poach'or l<=34 and b.skill<12*B.tier and'ax_weak'or l<=40 and'ax_cut'
if f and aM(f,{})then H.ax=q.day end
end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or am.waiting()>0 or E.age()<20 or b.cash<400*Q then return end
local H=db()if H.he or q.day-(H.hd or-2000)<1680 or ai(b.traits and b.traits.record and 12 or 160)>1 then return end
if aM('he_call',kB())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or am.waiting()>0 or q.day<90 then return end
local H=db()if q.day-(H.rd or-999)<336 or ai(14)>1 then return end
if aM('rd_'..({'bell','nose','pies','mill','letters','goat'})[ai(6)]..'1',kB())then H.rd=q.day end
end)end
do
local a=Sim
local d,G,ag,s,E,am=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local V,L,N,ap,aA,a5,ai=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local Q,b3,p=40,{1,1},E.q
E.CAUSE.violence={'2bw','2bw'}local function q()
local n=a.st.sw
if not n then n={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=n end
return n
end
local gS=a.data(1631,16,16,nil)local vl=a.data(1647,3,3,nil)local iu=a.data(1650,10,10,nil)local function kP(k)local n,f=q(),a.W.natOf(E.town())if k then
k=V((n.ht[f]or 0)+k,0,100);n.ht[f]=k>0 and k or nil
end
return n.ht[f]or 0
end
local function pF()local k=0;for C,A in ipairs(q().g)do k=k+A.s end;return k end
local function oo()return p(1)*2+p(2)+p(3)+24+q().r//8-(a.st.hero.health<40 and 12 or 0)end
local function eQ(c)local g=a.Town.pop(c);return g>=3000 and 3 or g>=800 and 2 or 1 end
local function d0(k,M,z)local bk='world'if M then z=z or E.town().id;bk={z,M};k=L(k,N(0,a.st.towns[z][M]))end
if k<=0 then return 0 end
aA(bk,'hero',k,'crime')
return k
end
local function bR(k,M,z)k=L(k,N(0,a.st.hero.cash))if k<=0 then return 0 end
aA('hero',{z or E.town().id,M or'folk'},k,'crime')return k
end
local function nT(bB,...)a.Press.note('case',bB,0,...)end
local function my(M,aa,K)return ai(100)<=60+(aa or 0)and a.Law.crime(M,E.town().id,K or 0)end
local function iF(k)local b=a.st.hero;E.fx({health=-L(k,N(0,b.health-6))},'violence')end
local function gy(bB,...)local b=a.st.hero
if type(bB)=='table'then nT(bB,...)end
b.hurt,b.health={violence=999},0
E.die()end
local function aF(u,aG,ot)
local b,n,kh=a.st.hero,q(),a.st
local aj=(b.jail or b.army)and d(-10769)or u>0 and b.energy<u+8 and d(-10770)or ot and n.l==kh.day and d(-10771)
or kh.min+aG>a.DAY and d(-466)if aj then a.note(aj);return end
kh.min,b.energy=kh.min+aG,b.energy-(u>0 and E.tire(u)or 0)if ot then n.l=kh.day end
return true
end
local BA={20,10,45,15,60}local function dl(D,i,h)
local n,z=q(),E.town().id
if D.lose then h=bR(D.lose=='m'and i.m or D.lose*Q)end
if D.buy then bR(D.buy*Q,'biz')end
if D.get then h=d0(D.get=='m'and h or ai(D.get)*Q,'folk')end
if D.gm then h=d0(i.m,'folk')end
if D.lp then h=bR(a.st.hero.cash*D.lp//100+ai(6)*Q)end
if D.gt then h=d0((D.gt[1]+ai(D.gt[2])+i.c*D.gt[3])*Q,D.gt[4]or'folk')end
if D.stock then a.st.hero.stock=a.st.hero.stock+1 end
if D.rw then h=d0(i.ms.r*D.rw//100,'biz',i.ms.t);n.en=n.en+1 end
if D.ms then n.ms=i.ms end
if D.fx then E.fx(D.fx)end
if D.hurt then iF(D.hurt+ai(D.hr or 1)-1)end
if D.nm then n.r=V(n.r+D.nm,0,100)end
if D.ht then kP(D.ht)end
if D.set then n[D.set]=a.st.day+D.days+ai(D.rd or 1)end
if D.law then a.Law.crime(D.law,z,0,true)end
if D.gl then for C,A in ipairs(n.g)do A.l=A.l+D.gl end end
if D.kl then n.k=n.k+1;if i.bs then n.dd[z]=(n.dd[z]or 0)+1 end end
if D.tf then
local x=V((n.tf[z]or 0)+D.tf+ai(D.tr or 1)-1,0,D.cap or 100)n.tf[z]=x>0 and x or nil
if x>=100 and not n.crown then n.crown=true;nT({'2eK','2eK'},a.Town.pair(E.town()))end
end
if D.mug then
local k,r=oo(),BA[i.w]i.u,i.b,i.pre=k//2-r+(D.mug==2 and(r>=45 and-10 or 15)or 0),r-k,D.mug==2 and G(vl:get(3)[r>=45 and 2 or 1])or''return dl(vl:get(D.mug),i)end
if D.die then return gy(D.die,ap(h or 0),i.bs)end
local m=D.try
if m then
local f=m[2]m=f=='r'and(n.r>=m[1]and 100 or 0)or f=='p'and m[1]or V(m[1]+(f=='n'and oo()or f=='l'and p(6)*6 or f=='c'and p(5)*8 or f=='g'and pF()
or f=='t'and n.r//3+p(5)*5+p(4)*2 or i[f]or 0),5,95)return dl(ai(100)<=m and D.ok or D.bad,i,h)end
m=(i.pre or'')..ag(G(i.w==4 and D.sf or D.s),ap(h or 0),i.bs)if D.cr and my(D.cr,D.ca)then return m..G(i.w==4 and D.lf or D.ls)end
return D.lt and m..G(D.lt)or m
end
do
local function fx(i,f)local mX=iu:get(i.k).o
if type(mX)=='number'then mX=iu:get(mX).o end
return mX[f]end
local lh={}for f=1,5 do lh[f]={function(i)return a.Story.sums(G(fx(i,f)[1]))end,function(i)return dl(fx(i,f)[2],i)end}end
for C,k in ipairs({2,3,5})do am.def('sw'..k,{t=function(i)return G(iu:get(i.k).t)end,x=function(i)return G(iu:get(i.k).x)end,o=table.move(lh,1,k,1,{})})end
end
local function s6(A)return G(gS:get(3)[A.n])end
local function dD(c)local k,kh=q().dd[c.id]or 0,a.st.seed
return G(gS:get(1)[a5(kh,c.id*7,731+k)%6+1])..' '..G(gS:get(2)[a5(kh,c.id*11,733+k)%7+1]),12+eQ(c)*14+(10-a.Civic.scales(c).safe)*3+a5(kh,c.id,735+k)%15
end
local function h_(z,x)return x*(6+eQ(a.st.towns[z])*11)*(x>=100 and 14 or 10)//1000*Q end
local aD
local function cF(f,i)return function()local l=aD(f,i)if a.st.hero.dead then a.forget();s.home('dead')elseif l then a.note(l)end
end end
aD=function(f,i)
local n,b,c,v=q(),a.st.hero,E.town(),a.st.day
if f==1 then b3[i//10]=i%10
elseif f==2 then n.pk=i
elseif f==3 then
if not aF(8+i*2,60,1)then return end
return dl(gS:get(8+i),{k=p(3)*9+p(6)*5+n.r//5,c=eQ(c)})elseif f==4 then
if not aF(16,90,1)then return end
local r=ai(5)
am.push('sw3',{k=r,w=r,m=(6+ai(8)+eQ(c)*5+(r==2 and 14 or 0))*Q})s.go('scene')elseif f==5 then
local e,g=gS:get(4)[n.pk],gS:get(5)[i]if#n.g<n.pk then return d(-10773)..n.pk..'.'end
if n.bd and v-n.bd<30 then return d(-10774).. 30-v+n.bd..'.'end
if not aF(35,240,1)then return end
local x,h=45+p(3)*9+p(6)*5+ai(41)-21-n.pk*5,G(e[1])..'. 'local v2=V((x-20)//15,0,5)n.bd=v
if x>=30 and v2==0 then
kP(6)h=my('raid_try',10)and d(-10775)or d(-10776)
else
local ac=ai(100)<=V(58+pF()-e[3]+oo()//2-g[5]-kP()//4-(x<30 and 34 or 0)+p(6)*3,6,94)kP(25+n.pk*10)if ac then
local k=d0(e[2]*g[6]//10*(35+v2*25)//100*(80+ai(40))//100*Q//10,n.pk~=2 and'biz'or nil)local cI=k*2//(2+#n.g)if k>cI then aA('hero',{c.id,'folk'},k-cI,'crime')end
n.r=L(100,n.r+6+n.pk*4)for C,A in ipairs(n.g)do A.l,A.s=L(100,A.l+10),L(60,A.s+2)end
h=h..ag(d(-10777),ap(k),ap(cI))else
iF(10+ai(15))h=h..d(-10778)
if ai(2)==1 then h=h..s6(table.remove(n.g,ai(#n.g)))..d(-10779)end
end
if my('armed',ac and 0 or 30)then h=h..d(-10780)end
end
n.pk=nil
nT({'{1}','{1}'},h)
return h
elseif f==6 then
local ix,gO=dD(c)if#n.g<1 and i~=3 then return d(-10781)end
if not aF(28,180,1)then return end
return dl(gS:get(6)[i],{bs=ix,f=pF()+oo()//2+(n.tf[c.id]or 0)//4-gO*(i==3 and 1 or 2)//2})
elseif f==8 then
local o=i.s*2*Q
if#n.g>=5 then return d(-10782)end
if n.r<5 then return d(-10783)end
if b.cash<o then return d(-10784)..ap(o)..'.'end
bR(o);n.g[#n.g+1]=i
return s6(i)..d(-7757)elseif f==9 then table.remove(n.g,i)elseif f==10 then
i=i*Q
if b.cash<i then return d(-10785)end
if not aF(0,30)then return end
aA('hero',{c.id,'biz'},i,'bet')local l=ai(100)if l<=6 then return ag(d(-10786),ap(d0(i,'biz')))end
if l>42 then n.nb=n.nb-i;return ag(d(-10787),ap(i))end
l=d0(i*24//10,'biz')n.nb=n.nb+l-i
return ag(d(-10788),ap(l),ap(l-i))elseif f==11 then
if n.ev==v then return d(-10789)end
if not aF(9,180)then return end
n.ev=v
return ag(d(-10790),ap(d0(7*Q,'biz')))elseif f==12 then n.ban=v+28
elseif f==15 then
if not aF(20,240)then return end
n.lm,n.ms=v,{t=c.id,p=v*31+c.id,r=(55+n.rk*15)*Q,k=1}
elseif f==16 then
local A=n.ms
if not A then return end
if i==4 or i==6 then A.k=i==4 and 2 or 1;return end
n.ms=nil
if i==1 then n.en=N(0,n.en-1);return d(-10791)end
return dl(gS:get(7)[i],{ms=A})elseif f==17 then
n.rk,n.oc,n.en=1,c.id,0
for C,g in ipairs(b.pp)do if g.town==c.id and g.rel then g.rel=N(0,g.rel-8)end end
elseif f==18 then n.rk=n.rk+1
elseif f==20 then if aF(20,180,true)then a.Echo.push('bg_1',{})end
elseif f==19 then i=gS:get(15)[i];s.ask(G(i[1]),G(i[2]),G(i[3]),cF(i[4],i[5]))end
end
local function aB(aT,f,i,eW,de)return{'b',aT,cF(f,i),eW,de}end
local function cB(e,k)for C,h in ipairs(gS:get(k))do e[#e+1]=aB(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
a.on('night',function(c0)local b,n,v,c=a.st.hero,a.st.sw or{},a.st.day,E.town()if b.dead or b.jail or b.army or am.waiting()>0 then return end
if n.gh and v>=n.gh then n.gh=nil;return am.push('sw3',{k=8})end
if n.vd and v>=n.vd then n.vd=nil;return am.push('sw3',{k=9})end
local fs=7-a.Civic.scales(c).safe
if v<(n.hd or 12)or a.Towns.gone(c)or fs<=0 then return end
if b.cash>=4*Q and ai(1000)<=fs*(c0=='street'and 15 or 3)//2//((n.tf and n.tf[c.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;am.push('sw5',{k=6,m=L(120*Q,N(3*Q,b.cash*(15+ai(20))//100))})
elseif b.home and b.home.town==c.id and b.cash>=10*Q and v>(n.lk or 0)and ai(1000)<=fs then
q().hd=v+25;am.push('sw3',{k=7,m=L(90*Q,N(3*Q,b.cash//5))})end
end)a.on('week',function()local n,b,v=a.st.sw,a.st.hero,a.st.day
if not n or b.dead then return end
local c,iH,K,k,ci=E.town(),b.jail,0,#n.g,0
for f,x in pairs(n.ht)do x=x-(f==a.W.natOf(c)and 3 or 8);n.ht[f]=x>0 and x or nil end
for z,x in pairs(n.tf)do
K=K+d0(h_(z,x),'biz',z)if iH or k==0 or b.town~=z then x=x-(k>0 and v%14<7 and 0 or 1)elseif x>=100 then x=101 end
n.tf[z]=x>0 and L(100,x)or nil
end
if not iH then for C,A in ipairs(n.g)do ci=ci+(3+A.s//8)*Q end end
k=bR(ci)n.inc=K-ci
for f=#n.g,1,-1 do
local A=n.g[f]A.l=L(100,A.l+(n.inc>0 and 1 or-2)-(iH and 1 or 0)-(k<ci and 20 or 0))if A.l<=15 then
table.remove(n.g,f)
local yX=ai(3)==1
if yX then a.Law.open(A.c or c.id,'tip',60*Q,0,5)end
nT(yX and{'2ee','2ee'}or{'2ef','2ef'},gS:get(3)[A.n])
end
end
if not iH and kP()>=55 and ai(100)<=kP()-45 then
a.Law.crime('banditry',c.id,0,true);kP(-30)nT({'2eg','2eg'})elseif not iH and n.r>=10 and ai(18)==1 then am.push('sw2',{k=10})end
if n.rk>=2 and not iH then d0(({12,30,70})[n.rk-1]*Q,'biz',n.oc)end
end)local function il(k,...)return s.tabs({...},b3[k],function(j)cF(1,k*10+j)()end)end
local function aJ(e,A,ay,aT,f,i)local a8=cF(f,i)e[#e+1]={'img',62,function(t,h,m,r)a.Face.who(t,h+4,m+4,0.46,{f=A.f,n=A.n,s=A.n+3,age=20+A.s//2});s.bold(h+64,m+6,s6(A),20);s.text(h+64,m+34,ay,16)
s.btn(h+r-132,m+9,132,44,aT,a8)end}end
s.screens.street=function()local n,c=q(),E.town()local f,e=0,{{'h',d(-10795)},false,{'bar',d(-10796),n.r},{'bar',d(-10797),kP()},
{'s',d(-10798)},il(1,d(-10799),d(-10800),d(-6701))}for C,x in pairs(n.tf)do if x>=100 then f=f+1 end end
e[2]={'s',G(gS:get(16)[f>=3 and 1 or f>0 and 2 or n.r>=50 and 3 or n.r>=20 and 4 or n.r>0 and 5 or 6])..(n.k>0 and d(-10801)..n.k or'')}
if a.Towns.gone(c)then e[#e+1]={'t',d(-10802)};return e end
if b3[1]==1 then
cB(e,11)e[10],e[11]={'s',a.Law.risk(c)},{'s',d(-10803)}
if n.pk then
cB(e,5)e[#e+1]=aB(d(-10804),2)else
for j,h in ipairs(gS:get(4))do e[#e+1]=aB(G(h[1])..d(-10805)..j..d(-10806)..ap(h[2]*14//10*Q),2,j)end
e[#e+1]={'s',d(-10807)}
end
e[#e+1]={'gap',6}e[#e+1]=aB(d(-10808),20,nil,a.span(180))elseif b3[1]==2 then
for j,A in ipairs(n.g)do aJ(e,A,d(-10809)..A.s..d(-10810)..A.l,d(-10811),9,j)end
e[#e+1]={'s',ag(d(-10812),ap(n.inc or 0))}if#n.g<5 then
local gF,bH=a.year()*12+a.month(),0
for C,A in ipairs(n.g)do bH=bH|1<<A.n end
for j=1,3 do
local k=a5(a.st.seed,c.id*19+j,gF)%10+1
if bH&1<<k==0 then
local A={n=k,f=k==4 or k==6 or k==9,s=8+a5(a.st.seed,c.id+j*5,gF+1)%22,l=60,c=c.id}bH=bH|1<<k
aJ(e,A,d(-10809)..A.s..d(-10813),d(-10814)..ap(A.s*2*Q),8,A)end
end
end
else
local ix,gO=dD(c)
local x=n.tf[c.id]or 0
e[7]={'bar',a.Town.name(c),x}e[8]={'t',x>=100 and d(-10815)or ag(d(-10816),ix,(function()
local b1=pF()+oo()//2+x//4
return b1>=gO*3//2 and d(-10817)or b1>=gO and d(-10818)or b1*3//2>=gO and d(-10819)or d(-10820)
end)())}if x<100 then
cB(e,12)e[11]=aB(d(-10821),19,1)end
for z,h in pairs(n.tf)do
local ob=h>=100 and d(-10822)or h>=60 and d(-10823)or h>=30 and d(-10824)or d(-10825)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..ob..d(-10826)..ap(h_(z,h))}end
e[#e+1]={'s',d(-10827)}end
return e
end
s.screens.under=function()local n,c,v=q(),E.town(),a.st.day
local cn,A=a.Story.sums,n.ms
if A then b3[2]=2 end
local e,fT,r9={{'h',d(-10828)},il(2,d(-10829),d(-10830))},a.Towns.gone(c),v<(n.ban or 0)
if b3[2]==1 then
e[3]={'s',d(-10831)..ap(n.nb)..(r9 and d(-10832)..n.ban-v..d(-1304)or'')}if fT then return e end
if not r9 then
e[4]={'g',{cn(d(-10833)),cF(10,5)},{cn(d(-10834)),cF(10,20)}}
e[5]={'s',d(-10835)}end
e[#e+1]=aB(cn(d(-10836)),11)
if not r9 then e[#e+1]=aB(d(-10837),12)end
else
e[3]={'t',G(gS:get(10)[n.rk+1])..(n.rk>0 and d(-10838)..n.en or'')}if A then
local l=a5(a.st.seed,A.p,77)
local g={f=l%3==0,n=l//3%12+1,s=l//36%16+1,age=30+l//576%30}e[4]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,g);s.bold(h+96,m+30,a.People.name(g),20)end}e[5]={'t',ag(d(-10839),a.People.name(g),ap(A.r))}
if A.k==2 then
e[6]={'t',d(-10840)}cB(e,14)else
cB(e,13)end
elseif not fT then
local bi=7-v+(n.lm or-99)e[4]=bi>0 and{'s',ag(d(-10841),bi)}or aB(d(-10842),15)
if n.rk==0 then
e[5]=aB(d(-10843),19,2)else
local bK,tS,f=({2,5,9})[n.rk],0,a.W.natOf(c)for C,h in ipairs(a.st.towns)do if a.W.natOf(h)==f and not a.Towns.gone(h)and a.Town.pop(h)>=800 then tS=tS+1 end end
e[5]=aB(d(-10844),18,nil,nil,not bK and d(-10845)
or n.en<bK and ag(d(-10846),bK,n.en)or n.rk==3 and tS<2 and d(-10847)or nil)end
end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2eh','2eh'},'street'}s.dealsMore[#s.dealsMore+1]={{'2fC','2fC'},'under'}s.dealsMore[#s.dealsMore+1]={{'2fW','2fW'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}
end

end}
