return{function()
do
local a=Sim
local d,s,E,w,J,am,_,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local as=s.screens
local V,L,N=a.clamp,math.min,math.max
local P=40
local function cj(n)return(n:gsub('%$(%d+)',function(k)return a.money(k*P)end))end
local l1={left={}}a.End=l1
local function W()return a.st.hero end
local function df(ah,cs)return function()s.go(ah,cs)end end
local function bd(bz,...)if a.Press then a.Press.note('life',bz,0,...)else a.news(bz,0,...)end end
local function c8()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local ak=a.data(1368,49,49,nil)local function hw(ah)return a.readFile(ah)end
local co
local function af()if not co then
co=hw('simkeep.txt')or{}for C,I in ipairs({'stars','slots','worlds'})do
if type(co[I])~='table'then co[I]={}end
end
end
return co
end
local function mF()return a.keepFile('simkeep.txt',a.dump(af()))end
local function pT()return hw('simhall.txt')or{}end
local function od(c)if c.name or not c.n then return c.name or{'02L','02L'}end
local i,e=_.pairs({f=c.sex==2,n=c.n,s=c.s})return{i[1]..' '..e[1],i[2]..' '..e[2]}end
local function ty(b)return(a.st.nn or 1)>1 and J.NATIONS[(J.natOf(b)+a.st.seed)%#J.NATIONS+1]end
local function Cm(n)return string.format('%02d.%02d.%d',n.day%28+1,n.day%336//28+1,n.y0+n.day//336)end
local function qb()local q,c=a.st,W()return{seed=q.seed,n=od(c),c=w.pair(E.town()),cash=c.cash+c.bank,day=q.day,y0=q.y0}end
function l1.mark(f,y)c8().m[f]=y end
local function b3(b)local k=0;for C in pairs(b)do k=k+1 end return k end
local function cJ(n,dP,r)return s.wrap(n,dP,r)[1]or''end
local function kP(n,h,m,r,dP,av)for j,O in ipairs(s.wrap(n,dP,r))do if j<=av then s.text(h,m,O,dP);m=m+dP+4 end end
return m
end
local Bi={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}local function fH(t,h,m,l,fC)for x=fC and 1 or 4,4 do
local g={}for j=1,22 do g[j]=(j%2==1 and h or m)+Bi[j]*l*x//400 end
t:polyline(g)end
end
local function gq(bN,at,aS,a6,cs)return function()s.ask(bN,at,aS,a6,cs,true)end end
local function jl(bN,az,a6,q)return{'img',62,function(t,h,m,r)s.round(h,m,r,56)if a6 then s.foot(h,m,r,56);s.hit(h,m,r,56,a6);s.chevron(h+r-14,m+28)end
if q~=nil then fH(t,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,cJ(bN,18,r-36),18)
s.text(h+10,m+30,cJ(az,15,r-36),15)end}end
for f in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[f]=true end
local function sI(c)local e=0;for C,y in pairs(c.fame or{})do e=N(e,y)end return e end
local function M()local c=W()local A=c8().m
return A.mayor and 1 or A.opus and 2 or(A.top or 0)>=50000*P and 3 or(A.cell or 0)>=52 and 4
or(A.fame or 0)>=60 and 5 or c.cash+c.bank<40*P and not(c.home and c.home.own)and 6 or 7
end
local function bs()local q,c,H=a.st,W(),c8()local A=H.m
local av,k=N(1,N(A.top or 0,c.cash+c.bank)//P),0
while av>1 do av=av//2;k=k+1 end
k=L(20,c.dead.age//4)+L(15,k*9//10)+L(12,N(A.fame or 0,sI(c))//8)+(A.opus and 10 or 0)+(A.mayor and 8 or 0)+L(9,(q.fam and#q.fam.kids or 0)*3)+(H.ds==2 and 6 or 0)+b3(H.ad)*2-L(15,(A.cell or 0)//26)av=0
for C,g in ipairs(c.pp)do
if g.mate and g.mate>=2 then k=k+5 elseif not g.kin and g.rel>=70 then av=6 end
end
return V(k+av,1,100)end
local function q4(k)return k>=85 and d(-8940)or k>=65 and d(-8941)
or k>=45 and d(-8942)or k>=25 and d(-8943)or d(-8944)end
local function sE(fA,aL,a7,be)return a.cap(G(E.CAUSE[fA]or E.CAUSE.ill))..', '..G(aL)..(a7 and' ('..G(a7)..')'or'')..', '..a.years(be)
end
local function kK(av)local v,F=a.st.diary or{},{}for j=#v,1,-1 do
local u=v[j]if#F>=av then break end
if u[2]=="life"and not u[5]then
local dp,du=a.Press.line(u,true),a.Press.line(u,false)if dp==du and type(u[3])~=type(u[4])then if a.ru then du=''else dp=''end end
if#dp<170 and not dp:find('^Новый год')and not du:find('^New year')then table.insert(F,1,{a.st.y0+u[1]//336,dp,du})end
end
end
return F
end
local function B_()local q,c,H=a.st,W(),c8()local v=c.dead
if not v or v.rec then return end
v.rec,H.k0,v.sc,v.came=true,M(),bs(),1+(q.fam and#q.fam.kids or 0)+N(0,c.fame and c.fame[v.town]or 0)*4
for C,g in ipairs(c.pp)do if g.rel>=30 then v.came=v.came+1 end end
if H.dk and not H.ds then H.ds=1 end
local b,cU,O=q.towns[v.town],q.y0+v.day//336,pT()O[#O+1]={n=od(c),f=c.sex==2,b=cU-v.age,d=cU,a=v.age,k=H.k0,ca=v.cause,sc=v.sc,c=w.pair(b),
l=ty(b),w=H.m.opus,x=kK(3)}if#O>24 then table.remove(O,1)end
a.keepFile('simhall.txt',a.dump(O))end
local Co=E.die
function E.die()Co();pcall(B_)end
local function xS(f,c,bY)if f=='days'then return bY elseif f=='mayor'then return c.mayor and 1 or 0 elseif f=='cash'then return c.cash
elseif f=='money'then return c.cash+c.bank elseif f=='seen'then return b3(c.seen)elseif f=='kids'or f=='grown'then
bY=0
for C,o in ipairs(a.st.fam and a.st.fam.kids or{})do if f=='kids'or a.st.day-o.b>=18*336 then bY=bY+1 end end
return bY
elseif f=='skill'then return c.skill elseif f=='edu'then return c.edu elseif f=='tier'then return c.mayor and 4 or c.job and c.job.tier or 0
elseif f=='fame'then return sI(c)elseif f=='home'then return c.home and c.home.own and 1 or 0 end
return E.age()end
local function wt(H)local c=W();return not H.dk and not c.dead and a.st.day-c.day0<=90 and#H.heads==0 end
local function Ck(H,c)local v=ak:get(22)[H.dk]
local f,bY,dn=v[1],a.st.day-H.dd,v[6]or 0
if f=='pure'and c.jail or f=='home'and c.town~=H.dc or f=='free'and c.job then return false end
if xS(v[4],c,bY)>=(f=='road'and H.dn or v[5])then return true end
if dn<0 and bY>-dn or dn>0 and E.age()>=dn then return false end
end
local function Cl(j)local q,c,H=a.st,W(),c8()if not wt(H)then return end
H.dk,H.dd,H.dc,H.dn=j,q.day,c.town,L(12,N(3,#q.towns-1))local v=ak:get(22)[j]if j==1 then
a.pay('hero',{c.town,'folk'},c.cash,'gift');a.pay('bank',{c.town,'folk'},c.bank,'gift')
end
bd({'2Bn','2Bn'},v[2],{cj(v[3][1]),cj(v[3][2])})a.save()end
as.dares=function()local H,q,R=c8(),af().stars,ak:get(22)local cm,n=wt(H),R[H.dk]local e={{'h',d(-8946)},{'s',d(-8947)..b3(q)..d(-1321)..#R},
{'t',n and(H.ds==2 and d(-8948)or H.ds==1 and d(-8949)or d(-8950))..G(n[2])..'. '..cj(G(n[3]))or cm and d(-8951)
or d(-8952)}}for j,v in ipairs(R)do
local ah,bG=G(v[2]),cj(G(v[3]))e[#e+1]=jl(ah,bG,cm and gq(ah..'?',bG,d(-8953),Cl,j),q[v[1]]and true or false)
end
return e
end
local function rR(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function w0(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local function rQ(z)for C,i in ipairs(ak:get(23))do if i[1]==z then return i end end end
local function rP(i,H,c)return not(i[1]=='clean'and H.dirty)and L(100,xS(i[5],c)*100//i[6])or 0 end
local function BG(i)local H=c8()if#H.al>=3 or W().dead then return end
if rP(i,H,W())>=100 then a.note(d(-8954));return end
H.al[#H.al+1]=i[1]bd({'2Bx','2Bx'},i[2],rR(i))a.save()end
as.aims=function()local H,c=c8(),W()local e,ca={{'h',d(-8956)},{'s',d(-8957)..#H.al..d(-7627)}},{}
for C,z in ipairs(H.al)do
local i,v=rQ(z),H.ad[z]ca[z]=true
e[#e+1]={'s',G(i[2])..': '..G(rR(i))..' '..w0(i)}local y=rP(i,H,c)e[#e+1]={'bar',v and d(-8958)..v or'',v and 100 or y,v and''or i[1]=='clean'and H.dirty and d(-8959)or y..'%'}
end
if#H.al>=3 or c.dead then
e[#e+1]={'t',d(-8960)}
return e
end
e[#e+1]={'t',d(-8961)..(3-#H.al)..d(-8962)}for C,i in ipairs(ak:get(23))do
if not ca[i[1]]then
local ah,bG=G(i[2]),G(rR(i))
e[#e+1]=jl(ah..' · '..w0(i),bG,gq(ah..'?',bG..d(-8963),d(-5261),BG,i))end
end
return e
end
as.obit=function()local q=a.st
local c=q and q.hero
local v=c and c.dead
if not v then return{}end
return{{'img',684,function(t,C,m)local H,vr=c8(),a.Ties
local D,b,cU,k=ak:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,m,d(-8964),28,true)t:line(10,m+36,470,m+36);t:line(10,m+39,470,m+39);t:line(10,m+65,470,m+65);t:line(10,m+572,470,m+572)
s.mid(0,480,m+43,w.name(b)..' · '..cU..d(-8965),16)local n=G(D[(cU+v.age)%2+1])s.mid(0,480,m+74,n,s.width(n,26)<=440 and 26 or 20,true)local bA=m+114
t:rect(14,bA,152,166);t:rect(17,bA+3,146,160)a.Face.hero(t,20,bA+5,1.38)
s.bold(180,bA,cJ(E.name(),22,284),22)s.text(180,bA+30,(cU-v.age)..' — '..cU,19)kP(sE(v.cause,w.pair(b),ty(b),v.age)..'.',180,bA+58,284,18,3)s.text(180,bA+134,d(-8966)..(v.came or 1)..d(-8967),18)
bA=kP(G(D[3]),16,bA+176,448,18,3)+4
local ac,i,e=pcall(vr and vr.words)if not(ac and type(i)=='table')then
for C,g in ipairs(c.pp)do if not g.kin and not g.mate and g.rel>=60 and(not e or g.rel>e.rel)then e=g end end
i=e and d(-8968).._.name(e)..'.'
e=nil
end
for C,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bA=kP(G(p),16,bA,448,18,3)+4 end
for C,u in ipairs(kK(4))do
if bA<m+500 then s.bold(16,bA,u[1]..'',16);bA=kP(a.L(u[2],u[3]),74,bA,390,16,2)+3 end
end
local aC,h_={},0
for C,g in ipairs(c.pp)do h_=h_+(g.lent or 0)end
if h_>0 then aC[1]=d(-8969)..a.money(h_)end
for C,a6 in ipairs(l1.left)do aC[#aC+1]=a6()end
if aC[1]and bA<m+520 then kP(d(-8970)..table.concat(aC,', ')..'.',16,bA+2,448,17,2)end
s.bold(16,m+582,cJ(q4(k),20,350),20);s.bold(376,m+578,k..'/100',28)
for j=0,4 do fH(t,34+j*40,m+636,15,k>=10+j*18)end
if H.dk then s.text(230,m+626,cJ(G(ak:get(22)[H.dk][2])..(H.ds==2 and d(-8971)or d(-8972)),17,236),17)end
end}}end
local mZ=2
local function p6(b_)return function()mZ,s.page=b_,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
local nH=as.dead
as.dead=function()local q=a.st
local c=q and q.hero
local ay=nH()local v=c and c.dead
if not v then return ay end
local b,cU=q.towns[v.town],q.y0+v.day//336
local e={{'h',d(-988)},{'h',E.name()},{'t',(cU-v.age)..' — '..cU..'. '..sE(v.cause,w.pair(b),ty(b),v.age)..'.'},
{'t',d(-8973)..a.money(c.cash+c.bank)..'.'},{'gap',8}}e[#e+1]={'b',d(-8974),df('mortality')}for j=1,#ay-1 do if ay[j][1]=='b'then e[#e+1]=ay[j]end end
e[#e+1]={'g',{d(-8975),df('obit')},{d(-8976),p6(2)},
{d(-8977),function()s.home('start');s.go('creator')end},{d(-8978),function()s.home('start')end}}return e
end
local function bq(u)return V(W().cash//1000*u[2],u[3]*P,u[4]*P)end
local function aM(y,i,t)return(G(y):gsub('{([nmg])}',function(f)if f=='n'then return G(i.n)elseif f=='g'then return t or''end
return i.w and G(i.w)or i.sr and d(-8979)or a.money(i.v or 0)end):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1'))
end
local function an(u,i)local c,H,A=W(),c8(),u.m
a.Self.apply(u,{as={st='_',m='_',cash='_'},why='ill',floor=12})H.hon=V(H.hon+(u.hon or 0),-100,100)H.relic=u.relic or H.relic
if u.st then c.stats=c.stats or{4,4,4,4,4,4};c.stats[u.st]=c.stats[u.st]+1 end
if u.will then H.will={k=u.will,n=u.will=='rich'and i.v or 50,by=a.year()+10}end
if not A then return end
local f=A[1]local k=f=='g'and(A[2]+a.rnd(A[3]))*P or f=='v'and i.v or bq(A)if f=='f'and c.cash<k then return end
if f=='l'or f=='f'then
k=L(k,c.cash)a.pay('hero',{c.town,'folk'},k,'legacy')
else a.pay('world','hero',k,'legacy')end
return a.money(k)end
local function sd(i,D)local c=W()if D.pay then
if c.cash<i.v then a.note(a.F(d(-256),a.money(i.v)));return false end
a.pay('hero',{c.town,'biz'},i.v,'legacy')
end
local l=D.try and(a.rnd(100)<=V(D.try[2]+(c.stats and c.stats[D.try[1]]or 4)*6,8,93)and D.ok or D.no)or D.luck and(a.rnd(100)<=D.luck and D.ok or D.no)or D
local t=an(D,i)if l~=D then t=an(l,i)or t end
return aM(l.x,i,t)end
local iM='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local o0=setmetatable({t=function(i)return aM(ak:get(i.i).t,i)end,x=function(i)return aM(ak:get(i.i).x,i)end},{__index=function(C,f)local i=f=='o'and a.st.scenes[1].a
local D={}for j,p in ipairs(i and ak:get(i.i).o or D)do D[j]={function()return aM(p.l,i)end,function()return sd(i,p)end}end
return i and D
end})for z in iM:gmatch('%S+')do am.def(z,o0)end
local function aJ(z,i)i.i=31+#iM:sub(1,iM:find(z,1,true)):gsub('%S+','')return am.push(z,i)end
local Bo={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local function B9(H,c)local q=a.st
local Y,m,x=q.day,a.year(),H.heads[#H.heads]if c.jail and H.will then H.will.bad=true end
if c.jail or c.army or am.waiting()>0 then return end
local i,r,z=x and{n=x.n,f=x.f},H.will,nil
if not x then
elseif H.due and Y>=H.due then
local k=c.cash//P*3
local n=k>=100000 and 10000 or k>=10000 and 1000 or 100
i.v=N(2000,L(1000000,(k+n//2)//n*n))*P
if aJ('dy_will',i)then H.due=nil end
return
elseif H.r2 and Y>=H.r2 then if aJ('dy_relic',i)then H.r2=nil end return
elseif r and(r.k=='rich'and c.cash+c.bank>=r.n or r.k=='fame'and(c.fame and c.fame[c.town]or 0)>=r.n or r.k=='pure'and not r.bad and m>=r.by)then
if aJ('dy_done',i)then H.will=nil;bd({'2CK','2CK'})end
return
elseif r and(r.bad or m>r.by)then if aJ('dy_fail',i)then H.will=nil end return end
if Y-c.day0<150 or a.hash(q.seed,Y,93)%6>0 then return end
local F={}
if x and Y-(H.fd or-999)>500 then
for f in('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+')do if not H.used[f]then F[#F+1]=f end end
end
if F[1]then
z=F[a.rnd(#F)]i.v=bq({0,30,12,2500})if z=='dy_cousin'or z=='dy_rumble'then
local l=a.rnd(384)
i.f,i.n=l%2==0,od({sex=l%2+1,n=l%12+1,s=l//12%16+1})end
if aJ(z,i)then H.fd,H.used[z]=Y,1 end
return
end
if Y-(H.wd or-999)<=420 then return end
for j,u in ipairs(H.tr or{})do
if(H.used['t'..j]or 0)<2 then
for f in(m<u.b and'wo_seer'or m<u.d and''or Bo[u.k]..(m-u.d<55 and m-u.d>=3 and'wo_old 'or'')..'wo_ghost'):gmatch('%S+')do
if not H.used[f]and(f~='wo_work'or u.w)then F[#F+1]=f;F[#F+1]=j end
end
end
end
if not F[1]then return end
local l=a.rnd(#F//2)*2
z,l=F[l-1],F[l]local u=H.tr[l]if aJ(z,{n=u.n,f=u.f,v=z=='wo_chest'and(90+a.rnd(200))*P or bq({0,20,6,300}),w=z=='wo_work'and u.w or nil,sr=z=='wo_seer'or nil})then
H.wd,H.used[z],H.used['t'..l]=Y,1,(H.used['t'..l]or 0)+1
bd({'2CL','2CL'},u.n)end
end
a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
local H=c8()local A=H.m
A.top,A.fame,A.cell,A.mayor=N(A.top or 0,c.cash+c.bank),N(A.fame or 0,sI(c)),(A.cell or 0)+(c.jail and 1 or 0),A.mayor or c.mayor and true
H.dirty=H.dirty or c.jail and true
local l=H.dk and not H.ds and Ck(H,c)if l or l==false and not H.ds then
local v,n=ak:get(22)[H.dk],af().stars
H.ds=l and 2 or 1
if l then
n[v[1]]=(n[v[1]]or 0)+1
mF()a.Self.fame(c.town,8)bd({'2CM','2CM'},v[2])
end
a.note(l and d(-8983)..G(v[2])..d(-8984)or d(-8985)..'. '..G(v[2])..d(-8986))
end
for C,z in ipairs(H.al)do
local i=not H.ad[z]and rQ(z)if i and rP(i,H,c)>=100 then
H.ad[z]=a.year()bd({'2CR','2CR'},i[2],E.STATS[i[4]][1])
end
end
B9(H,c)end)local s_
a.on('begin',function()local q=a.st
local c=q and q.hero
if not c then return end
local H,O,f=c8(),pT(),af()H.tr={}for B=1,L(4,#O)do
local u=O[a.hash(q.seed,q.day,B)%#O+1]local iY=G(u.n)==G(od(c))for C,p in ipairs(H.tr)do iY=iY or p.n==u.n end
if not iY then H.tr[#H.tr+1]={n=u.n,f=u.f,b=u.b,d=u.d,k=u.k,w=u.w}end
end
if s_ then return end
for j=#f.worlds,1,-1 do if f.worlds[j].seed==q.seed or j<#f.worlds-6 then table.remove(f.worlds,j)end end
f.worlds[#f.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=w.pair(q.towns[1])}
mF()end)local DO=J.make
function J.make(b9,cU,fV)local r=l1.world
l1.world=nil
local j3=r and r.y0==cU and r.nn==fV
if j3 then J.size(r.sz)end
return DO(j3 and r.seed or b9,cU,fV)end
local Bv={14,16,8,-18,8,0,3}local fk=a.Family
local bu=fk and fk.continueAs
if bu then function fk.continueAs(j)local q=a.st
local ay=q.hero
local v=ay.dead
s_=true
local l=bu(j)s_=nil
if not(l and v)then return l end
local H,c=c8(),W()local cU,f=q.y0+v.day//336,H.k0 or 7
H.heads[#H.heads+1]={n=od(ay),f=ay.sex==2,b=cU-v.age,d=cU,age=L(70,v.age),look=ay.look,k=f,w=H.m.opus}
if#H.heads>8 then table.remove(H.heads,1)end
H.hon=V(H.hon+Bv[f],-100,100)a.Self.fame(c.town,H.hon//4)c.stats=c.stats or{4,4,4,4,4,4}if H.hon>=50 or H.hon<=-50 then c.stats[H.hon>0 and 5 or 1]=L(10,c.stats[H.hon>0 and 5 or 1]+1)end
for C,z in ipairs(H.al)do
local i=H.ad[z]and rQ(z)if i then
c.stats[i[4]]=L(10,c.stats[i[4]]+1)bd({'2CS','2CS'},E.STATS[i[4]][1],i[2])end
end
H.m,H.will,H.k0,H.al,H.ad,H.dirty,H.dk,H.ds,H.due,H.r2={},nil,nil,{},{},nil,nil,nil,q.day+5,q.day+60
a.save()return true
end end
as.clan=function()local H=c8()local l,r,mB=H.relic,H.will,H.hon
local e={{'h',d(-8989)..E.name():match('%S+$')},{'s',d(-3640)..#H.heads+1},{'bar',d(-8990),(mB+100)//2,mB..''}}
if l then
e[4]={'s',d(-8991)..(l=='watch'and d(-8992)or l=='ring'and d(-8993)or d(-8994))}end
if r then
e[#e+1]={'t',(r.k=='rich'and d(-8995)..a.money(r.n)or r.k=='fame'and d(-8996)
or d(-8997))..d(-8998)..r.by..d(-8999)}end
e[#e+1]={'b',d(-9000),df('legacy')}for j=#H.heads,1,-1 do
local p=H.heads[j]
e[#e+1]={'img',120,function(t,h,m,hF)s.round(h,m,hF,112)t:rect(h+8,m+6,92,100)a.Face.who(t,h+10,m+8,0.8,p)s.bold(h+114,m+10,cJ(G(p.n),20,hF-122),20)s.text(h+114,m+38,cJ(p.b..' — '..p.d..' · '..G(ak:get(23+p.k)[4]),18,hF-122),18)if p.w then kP('«'..G(p.w)..'»',h+114,m+64,hF-124,16,2)end
end}end
return e
end
local function qQ(i)local j,o,f=i[2],ctx.storage,af()local x='sim'..j..'.txt'local ay=f.slots[j]local jh=ay and ay.alt
if i[1]==1 then
local jH=ay and not jh or nil
if not(a.save()and a.writeFile(jH and x..'b'or x,a.saved()))then
a.note(d(-9001));return
end
local pF=qb()pF.alt=jH
f.slots[j]=pF
if not mF()then
f.slots[j]=ay
a.note(d(-9002));return
end
a.note(d(-9003)..j..'.')return
elseif i[1]==2 then
if j==0 then a.forget()else pcall(o.remove,o,x);pcall(o.remove,o,x..'b')end
f.slots[j]=nil
else
local ac,n=pcall(o.read,o,jh and x..'b'or x)if not(j>0 and ac and a.restore(n)or j==0 and a.load())then
a.note(d(-9004))
return
end
f.slots[0]=qb()s.home(W().dead and'dead'or'hero')end
if not mF()then a.note(d(-9002))end
end
local function bx(i)return function()qQ(i)end end
as.slots=function()local FE=af().slots
local c=a.st and a.st.hero
local cx=c and not c.dead
local e={{'h',d(-9005)}}for j=0,5 do
local n=j==0 and cx and qb()or FE[j]local bG,t=n and G(n.n)..', '..Cm(n),{'g'}e[#e+1]={'s',(j==0 and d(-9006)or d(-9007)..j)..': '..(n and bG..' · '..G(n.c)..' · '..a.money(n.cash)or d(-9008))}
if n and not(j==0 and cx)then
t[2]={d(-9009),gq(d(-9010)..j..'?',d(-9011),d(-9009),qQ,{0,j})}
end
if cx and j>0 then
t[#t+1]={d(-9012),n and gq(d(-9013)..j..'?',bG..d(-9014),d(-9015),qQ,{1,j})or bx({1,j})}end
if n and(j>0 or not cx)then
t[#t+1]={d(-9016),gq(d(-9017),bG..d(-9018),d(-9016),qQ,{2,j})}end
if t[2]then e[#e+1]=t end
end
return e
end
a.on('saved',function()
local q=a.st
local A=af().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
co.slots[0]=qb()mF()end
end)a.on('forgot',function()af().slots[0]=nil
mF()end)local function xG(u)return sE(u.ca,u.c,u.l,u.a)end
local function Gk(u)
local U=a.Create
l1.world,U.year,U.nations,U.code=u,u.y0,u.nn,''s.home('start');s.go('creator')end
as.roster=function()local R=mZ==1 and af().worlds or pT()local e={{'h',d(-9019)},s.tabs({d(-9020),d(-9021)},mZ,function(f)p6(f)()end)}
if not R[1]then
e[3]={'t',mZ==1 and d(-9022)or d(-9023)}end
for j=#R,1,-1 do
local u=R[j]local n=mZ==1 and d(-9024)..u.nn..' · #'..u.seed or xG(u)
e[#e+1]=mZ==1 and jl(G(u.n)..'  ·  '..u.y0,n,gq(G(u.n)..'?',n,d(-9025),Gk,u))or jl(G(u.n)..' ('..u.b..' — '..u.d..')',n,df('bio',j))end
return e
end
as.bio=function(j)local u=pT()[j]if not u then return{{'h',d(-9026)}}end
local e={{'h',d(-9027)},{'t',G(u.n)..' ('..u.b..' — '..u.d..'), '..G(ak:get(23+u.k)[4])..'. '..xG(u)..'.'},{'t',q4(u.sc)..': '..u.sc..'/100.'},{'t',u.w and'«'..G(u.w)..'»'or''}}for C,A in ipairs(u.x)do local n=a.L(A[2],A[3]);if n~=''then e[#e+1]={'s',A[1]..' · '..n}end end
return e
end
local function FN(f,c)local k=0
for C,g in ipairs(c.pp)do if g.mate then k=9 elseif not g.kin then k=k+1 end end
return({c.home,c.job or c.mayor,c.shifts>=6,c.cash+c.bank>=50*P,c.edu>=2 or c.learnt>0,k>=2,k>=9 or#c8().al>=3 or c.home and c.home.own})[f]
end
local function eS(k)return function()s.stack[#s.stack][2]=k;s.page=1 end end
as.help=function(f)local R=ak:get(21)if not f then
return{{'h',d(-9028)},{'img',560,function(C,h,m,r)local bj=(r-8)//2
for j,v in ipairs(R)do
local a8,a5=h+(j-1)%2*(bj+8),m+(j-1)//2*56
s.round(a8,a5,bj,50);s.foot(a8,a5,bj,50)s.bold(a8+8,a5+3,cJ(G(v[1]),17,bj-14),17)s.text(a8+8,a5+27,cJ(G(v[2]),14,bj-14),14)s.hit(a8,a5,bj,50,eS(j))end
end}}end
local e,c={{'h',G(R[f][1])}},a.st and a.st.hero
local cx,kZ=c and not c.dead,0
for j,n in ipairs(ak:get(f))do
if f>1 then e[#e+1]={'t',cj(G(n))};e[#e+1]={'gap',8}else
local bK=cx and FN(j,c)e[#e+1]={'img',30,function(t,h,m)t:rect(h,m+2,20,20)if bK then s.fill(h+4,m+6,12,12)end
s.bold(h+32,m,cj(G(n[1])),20)end}if not bK and kZ<4 then e[#e+1]={'s',cj(G(n[2]))}end
if not bK then kZ=kZ+1 end
end
end
e[#e+1]={'g',{d(-9029),eS(nil)},{d(-9030),eS(f%#R+1)}}return e
end
as.menu=function()local q=a.st
local cx=q and q.hero and not q.hero.dead
return{{'h',d(-9031)},{'b',d(-9005),df('slots')},
{'b',d(-9032),p6(1)},{'b',d(-9028),df('help')},{'b',d(-9033),function()a.setLang(not a.ru)end},{'b',d(-784),df('log')},
{'b',d(-9034),df('creator')},{'b',d(-9035),function()if not cx or a.save()then s.home('start')end end},{'b',d(-9036),function()if cx and not a.save()then return end
a.note(d(-9037))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-9038)..q.seed or'')..' · '..a.memKB()..' KB'}}end
local FJ=as.start
as.start=function()local e=FJ()table.insert(e,{'g',{d(-9005),df('slots')},{d(-9019),p6(2)},
{d(-9028),df('help')},{a.ru and'English'or'Русский',function()a.setLang(not a.ru)end},{d(-9039),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-9037));pcall(ctx.quit,ctx)end}})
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
local ak=a.data(1417,76,76,nil)local function c8()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+ai(120)}};q.dr=H end
return H
end
local function bd(j,b)local g=ak:get(76)[j];a.Press.note('life',{g[1],g[2]},0,{b[1],b[2]})end
local function aM(y,i,n)
local gK=G(y)if gK:find('{',1,true)then
local j,o,A=(i.f and 12 or 0)+(i.n or 1),ak:get(75),i.m
A=type(A)=='number'and a.money(A)or G(A)or''gK=gK:gsub('{(%a)}',{n=i.n and _.name(i)or'',g=o[1][j],v=o[2][j],m=A,s=a.money(n or i.v or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return(gK:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
local function fY(j,aH)return ai(100)<=(j>0 and V(aH+(E.q(j)+5)*6,8,92)or aH)end
local function bq(dx,d7,av)return N(d7*40,L(W().cash//100*dx,av*40))end
local function by(x)return{f=x,n=ai(12),s=ai(16),age=N(18,E.age()+ai(21)-9)}end
local function ep(i,zD,h3,xA)local b=a.st.towns[zD]local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=zD,rel=h3,met=Y(),last=Y(),lent=0,home=0,work=0,dr={xA[1],xA[2]}}
local k,A=0,0
for j=1,#b.plots do
if w.isOpen(b,j)then
local f=w.at(b,j)if f.cap>0 then k=k+1;if ai(k)==1 then g.home=j end end
if f.jobs>0 then A=A+1;if ai(A)==1 then g.work=j end end
end
end
if _.add(g,true)then return _.name(g)end
end
local function hc(r)return N(a.Body.craft(r.c[1]),a.Body.craft(r.c[2])*8//10)end
local function aW(v)return V(28+(E.q(ak:get(v.k).b[2])+5)*6,10,90)end
local aJ,aD
local function an(u,i,M)if not u then return''end
local c,H,F=W(),c8(),{}local v,D,h=H.d,H.o,H.z
local n=u.gain==1 and(i.v or 0)or u.gain and(u.gain[1]+ai(u.gain[2])*100)*40 or 0
local o=u.cost and L(c.cash,u.cost>1 and u.cost*40 or i.v or 0)or u.part and L(c.cash,bq(10,5,3000))or 0
if o>0 then a.pay('hero',u.part and'world'or{c.town,'folk'},o,'dream')end
if n>0 then a.pay(a.st.towns[c.town].folk<n and'world'or{c.town,'folk'},'hero',n,'dream')end
a.Self.apply(u,{as={satiety='food',gain='_',cost='_',part='_',q='_',cash='_',fund='_'},floor=8})F[1]=u.x and aM(u.x,i,n)o=u.fund and v and u.fund*40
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
local ah=ep(i,c.town,u.rel,u.kin)if ah then F[#F+1]=a.F(d(-8564),ah)end
end
o=u.finish
if o then
local r=ak:get(42+D.k)local p=D.q+ai(17)-9
local x=p>=80 and 3 or p>=48 and 2 or 1
local b7,a7=({4,18,40})[x],J.natOf(E.town())
D.fin,D.turn=x,nil
for C,b in ipairs(a.st.towns)do
if J.natOf(b)==a7 then a.Self.fame(b.id,o==2 and b7//4 or b.id==c.town and b7 or b7//2)end
end
D.inc,D.left=(({1,10,35})[x]+hc(r)//8*x)*40,({40,250,700})[x]E.fx({mood=({-8,15,35})[x]})if x>=2 then a.End.mark('opus',{r.t[1],r.t[2]})end
bd(4-x,r.t)F[#F+1]=G(r.r[x])..(o==2 and d(-9600)or'')end
return table.concat(F,' ')end
local ig={}for j=1,3 do
ig[j]={function(i)return aM(ak:get(i.key).o[j][1],i)end,function(i)
local D,H=ak:get(i.key).o[j],c8()local l,v=D[2],H.d
if l then
if not v or v.st then return''end
local ac=l[1]==0 or fY(l[1],l[2])v.q=V(v.q+(ac and l[3]or l[4]),0,100)l=an(ac and l[5]or l[6],i)return aM((ac or not D[4])and D[3]or D[4],i)..(l~=''and' '..l or'')..' '..aD(12)
end
l=D.c
l=an((not l or fY(l[1],l[2])and(not l[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return l end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(l)return false
end}end
local oT={o=ig,who=function(i)return i.n and i end,
t=function(i)return G(i.g and ak:get(37).t[i.g]or ak:get(i.key).t)end,x=function(i)return aM(i.g and ak:get(30+i.id)[i.g]or ak:get(i.key).x,i)end}am.def('dr3',oT)am.def('dr2',setmetatable({o={ig[1],ig[2]}},{__index=oT}))function aJ(I,i)i.key=I;return am.push('dr'..#ak:get(I).o,i)end
local function wk(v)local F,fy,c,f4={},true,W(),ak:get(42)for C,o in ipairs(ak:get(v.k).ch[v.ch][3])do
local f,k,y,aL=o[1],o[2],0,nil
if f=='fund'then y,k=v.fund,k*40
elseif f=='fame'then aL=v.home;y=N(0,c.fame and c.fame[aL]or 0)elseif f=='pals'then for C,g in ipairs(c.pp)do if not g.kin and(g.rel or 0)>=35 then y=y+1 end end
elseif f=='craft'then for C,p in pairs(c.crafts or{})do y=N(y,p//100)end
elseif f=='fight'then y=a.Body.craft(24)elseif f=='wins'then y=a.st.mil and a.st.mil.rw or 0
elseif f=='seen'then
for C in pairs(c.seen)do y=y+1 end
k=L(k,N(2,#a.st.towns*k//18))elseif f=='fit'then y=c.health
elseif f=='days'then y=L(k,Y()-v.since)else aL=f=='here'and v.c or v.home;y=c.town==aL and not a.st.way and 1 or 0 end
F[#F+1]={G(f4[f])..(aL and w.name(a.st.towns[aL])or''),y,k,f=='fund'}if y<k then fy=false end
end
return F,fy
end
function aD(cl,h,m)
local H,c,bx,q=c8(),W(),Y(),a.st
local v,D,n=H.d,H.o,H.z
local aF=not m and(cl==4 and h*60+60 or cl==11 and 240-h*60)if aF and(c.jail or c.army or q.way)then return d(-8609)end
if aF and q.min+aF>a.DAY then return d(-466)end
if v and v.st then v=nil end
local r=v and ak:get(v.k)if cl==1 then
if H.d then return end
H.d={k=h,ch=1,pr=0,fund=0,q=50,p=by(h~=2 and ai(2)==1),home=c.town,c=c.town,since=bx,rest=0,did=-99}if h==2 then aD(15)end
bd(4,ak:get(h).t)elseif cl==2 and v then
if v.fund>0 then a.pay('world','hero',v.fund,'dream')end
E.fx({mood=-10})bd(5,r.t)H.d,H.free=nil,bx+336
elseif cl==3 and v then
h=L(h,c.cash)if h<=0 then return d(-9601)end
a.pay('hero','world',h,'dream')v.fund=v.fund+h
elseif cl==4 and v and bx>=v.rest and bx-v.did>=10 and v.pr<100 then
local u=h*8+2
if c.energy<u+6 then return d(-1447)end
q.min,v.did=q.min+(aF or 0),bx
E.fx({energy=-u})if h==1 then v.pr=L(100,v.pr+12);return d(-9602)end
if ai(100)<=aW(v)then v.pr=L(100,v.pr+30);v.q=L(100,v.q+1);return d(-9603)end
v.pr=N(0,v.pr-4)E.fx({mood=-6})return d(-9604)elseif cl==5 and v and v.pr>=100 and bx>=v.rest and am.waiting()==0 and select(2,wk(v))then
local g=v.p
v.need=0
for C,o in ipairs(r.ch[v.ch][3])do if o[1]=='fund'then v.need=o[2]*40 end end
if aJ(2+v.k*4+v.ch,{f=g.f,n=g.n,s=g.s,age=g.age,c=v.k==2 and v.c or v.home})and h then s.go('scene')end
elseif cl==14 then s.go(h,m)elseif cl==15 then
local R,a7={},J.natOf(q.towns[v.c])for C,b in ipairs(q.towns)do if b.id~=v.c and J.natOf(b)==a7 and not(q.tl and q.tl[b.id]or{}).gone then R[#R+1]=b.id end end
if R[1]then v.c=R[ai(#R)]end
elseif cl==16 then
r=ak:get(42+D.k)local av=42+hc(r)*45//100
D.did,D.pr=bx,D.pr+h
if m<0 or D.q<av then D.q=V(D.q+(m<0 and m or L(m,av-D.q)),0,100)end
a.Body.gain(r.c[1],60)if D.pr>=100 then D.pr,D.turn=100,bx+1 end
elseif cl==6 then H.past[#H.past+1]={H.d.k,H.d.st};H.d=nil
elseif cl==7 then H.o={inc=D.inc,left=D.left}elseif cl==8 then h.auto=not h.auto or nil
elseif cl==9 then
r=ak:get(42+h)if D.k and not D.fin or hc(r)<35 then return end
H.o={k=h,st=1,pr=0,q=38+hc(r)//8,inc=D.inc,left=D.left}
bd(6,r.t)elseif cl==11 and D.k and not D.fin and not D.turn and bx-(D.did or-99)>=7 then
r=ak:get(42+D.k)local k,p=bq(2,6,400),D.q
if h==3 and c.cash<k then return a.F(d(-256),a.money(k))end
if h<3 and c.energy<20 then return d(-9605)end
q.min=q.min+aF
if h==3 then
a.pay('hero',{c.town,'folk'},k,'dream')D.did,D.q=bx,L(100,p+4)return(p>=70 and d(-9606)or p>=48 and d(-9607)
or d(-9608))..d(-9609)..D.q..'/100.'end
E.fx({energy=h==1 and-12 or-14})k=hc(r)if h==1 then
p=ai(100)<=35+k//2+(E.q(6)+5)*2
aD(16,5+k//34,p and 2 or 0)return p and d(-9610)or d(-9611)
end
p=ai(100)<=62-k//3
aD(16,10+k//25,p and-2 or 0)return p and d(-9612)or d(-9613)elseif cl==12 and v then
local dG=L(v.need or 0,v.fund)
if dG>0 then a.pay('world',{v.home,'biz'},dG,'dream')end
v.fund,v.need=v.fund-dG,nil
if v.ch>=4 then aD(13);return d(-9614)end
v.ch,v.pr,v.rest,v.since=v.ch+1,0,bx+(r.last and 200+ai(250)or 450+ai(600)),bx
if v.k==2 then aD(15)end
return d(-9615)..G(r.ch[v.ch][1])..d(-9616)elseif cl==13 and v then
local t,f,x,g=v.q>=75 and 3 or v.q>=42 and 2 or 1,v.k,c.fame or{},v.p
local b=a.st.towns[v.home]v.st,v.e,c.fame=t,bx,x
if v.fund>0 then a.pay('world','hero',v.fund,'dream');v.fund=0 end
bd(10-t,r.t)if t>1 then
if f~=2 and f~=4 then x[b.id]=(x[b.id]or 0)+(f==3 and 15 or 20)*(t-1)end
if f==3 and t==3 then an({gain=1},{v=24000})end
if f==2 then ep(g,v.c,45*(t-1),ak:get(76)[10])end
if f==4 and not(c.home and c.home.own and c.home.town==b.id)then
for j=1,#b.plots do
local d6,p=w.at(b,j)if d6 and d6.cap>0 and d6.cap<=8 and w.isOpen(b,j)and w.ownerOf(p)==0 then
a.st.outside=a.st.outside+w.numOf(p)b.plots[j]=w.setCond((p&~(255<<8))|2<<16,8)w.touch(b)c.home={town=b.id,plot=j,own=true}
break
end
end
end
end
aJ(t==1 and 38 or 39,{f=g.f,n=g.n,s=g.s,age=g.age,g=t,id=f})end
end
a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
local H,bx=c8(),q.day
local v,D,h=H.d,H.o,H.z
if(D.left or 0)>0 then D.left=D.left-1;a.pay('world','hero',D.inc,'royalty')end
if c.jail or c.army or q.way then return end
if v and(v.st or 0)>1 then E.fx({mood=v.st==3 and 3 or 1})end
if v and v.st then v=nil end
local c3=am.waiting()==0
if not v then
if c3 and not H.d and not H.ask and E.age()>=17 and bx-c.day0>=60 then H.ask=true;aJ(40,{})end
else
local r=ak:get(v.k)if v.auto and c.energy>=40 then aD(4,1,true)end
if r.last and E.age()>r.last then v.q,v.ch=N(0,v.q-40),4;aD(13)elseif bx-v.since>1680+(v.ch==1 and 336 or 0)then if c3 then aJ(41,{m=r.t})end
else aD(5)end
end
if D.k and not D.fin then
local r=ak:get(42+D.k)
if D.auto and not D.turn and bx-(D.did or-99)>=7 and c.energy>=45 then E.fx({energy=-10});aD(16,4+hc(r)//40,ai(3)==1 and 1 or 0)end
if D.turn and bx>=D.turn and am.waiting()==0 then
local i,g={m=r.t,v=D.st==4 and bq(50,250,20000)or bq(5,15,1500)},by(ai(2)==1)
if D.st==3 then i.f,i.n,i.s,i.age=g.f,g.n,g.s,g.age end
if aJ(48+D.st,i)then
if D.st<5 then D.st,D.pr,D.turn=D.st+1,0,nil else D.turn=bx+200 end
end
end
end
if h.none or h.fin or am.waiting()>0 then return end
if not h.k then
if bx>=(h.w or 0)then
local f=ai(4)h.k,h.n,h.q,h.p,h.nx=f,0,0,by(f==1 or f==3 and c.sex==2),bx+250+ai(300)
bd(11,ak:get(53+f).t)end
return
end
if h.n==4 then h.n=3 end
if bx>=h.nx then
local y,g=h.k==4 and(h.n>=3 and 900+ai(12)*100 or 10+ai(20))*40 or nil,h.p
if aJ(55+h.k*4+L(h.n,3),{f=g.f,n=g.n,s=g.s,age=g.age,v=y,m=y})then h.n,h.nx=h.n+1,bx+420+ai(500)end
end
end)a.on('begin',function()local q=a.st
local H,c=q and q.dr,q and q.hero
if not H or not c or H.d0==c.day0 then return end
local v=H.d
if v and(v.st or v.k==2)then H.d,H.ask=nil,nil end
if H.d then H.d.did,H.d.since=-99,q.day end
H.d0,H.past,H.free=c.day0,{},nil
H.o={inc=H.o.inc,left=H.o.left}
H.z={none=ai(2)==1 or nil,w=q.day+500}end)if a.End then table.insert(a.End.left,function()local H=a.st.dr
if not H then return end
local aC,v,D,h={},H.d,H.o,H.z
if v and not v.st then aC[1]=a.F(d(-9617),G(ak:get(v.k).t))end
if D.k and not D.fin then aC[#aC+1]=a.F(d(-9618),G(ak:get(42+D.k).t))end
if h.k and not h.fin then aC[#aC+1]=a.F(d(-9619),G(ak:get(53+h.k).t))end
return aC[1]and table.concat(aC,', ')or nil
end)end
local function cD(cl,h,m)return function()local l=aD(cl,h,m);if type(l)=='string'and l~=''then a.note(l)end end end
local function v0(t,h,m,bu,n,iV)s.round(h,m+4,16,16,3)if bu then for f=0,1 do t:polyline({h+3,m+12+f,h+7,m+16+f,h+13,m+7+f})end end;(iV and s.bold or s.text)(h+26,m,n,19)end
local function hd(b,h,lZ,cl,i)return s.screens.ask({b,h,lZ,function()aD(cl,i)end})end
s.screens.dream=function(cs)local H,bx=c8(),Y()local v=H.d
if cs==0 then return hd(d(-9620),d(-9621),d(-9622),2)end
if cs then
local r=ak:get(cs)return hd(G(r.t)..'?',G(r.x)..d(-9623)..a.money(r.cost*40)..'.',d(-9624),1,cs)end
if not v then
local e={{'h',d(-9625)},{'s',d(-9626)},
{'t',d(-9627)}}if(H.free or 0)>bx then e[4]={'t',d(-9628)..H.free-bx..'.'};return e end
for f=1,6 do
local r,ca=ak:get(f),nil
for C,p in ipairs(H.past)do ca=ca or p[1]==f end
e[#e+1]={'b',G(r.t),cD(14,'dream',f),d(-9629)..a.money(r.cost*40),ca and d(-9630)or r.last and E.age()>r.last-8 and d(-9631)or nil}
e[#e+1]={'s',G(r.x)}end
return e
end
local r=ak:get(v.k)if v.st then
local bh=336-bx+v.e
return{{'h',G(r.t)},{'s',G(ak:get(37).t[v.st])},{'t',aM(ak:get(30+v.k)[v.st],v.p)},bh>0 and{'t',d(-9632)..bh..'.'}or{'b',d(-9633),cD(6)}}
end
local o,gs,fy=r.ch[v.ch],wk(v)local dQ=10-bx+v.did
local e={{'h',G(r.t)},{'s',d(-1320)..v.ch..d(-9634)},{'h',G(o[1])},{'t',aM(o[2],v.p)},bx<v.rest and{'note',d(-9635)..v.rest-bx..d(-9636)}
or{'bar',d(-4982),v.pr},{'img',#gs*26+4,function(t,h,m)for j,p in ipairs(gs)do
local bm=m+(j-1)*26
v0(t,h,bm,p[2]>=p[3],p[1])s.text(h+296,bm,p[3]==1 and(p[2]>=1 and d(-9637)or d(-4269))or p[4]and a.money(p[2])..' / '..a.money(p[3])or p[2]..' / '..p[3],18)
end
end}}if bx<v.rest then
elseif v.pr>=100 then e[7]=fy and{'b',d(-9638),cD(5,1)}or{'t',d(-9639)}elseif dQ>0 then e[7]={'s',d(-9640)..dQ}
else
e[7]={'b',G(r.w),cD(4,1)}e[8]={'s',d(-9641)}e[9]={'b',G(r.b[1]),cD(4,2)}e[10]={'s',d(-9642)..G(ak:get(42).odds[(100-aW(v))//20+1])..d(-9643)}
end
e[#e+1]={'s',d(-9644)}e[#e+1]={'g',{a.money(400),cD(3,400)},{a.money(4000),cD(3,4000)},{a.money(40000),cD(3,40000)}}e[#e+1]={'b',v.auto and d(-9645)or d(-9646),cD(8,v)}
if v.k==2 and W().town~=v.c then e[#e+1]={'b',d(-1331),cD(14,'trip',v.c)}end
e[#e+1]={'b',d(-9647),cD(14,'dream',0)}return e
end
s.screens.opus=function(cs)local D=c8().o
if cs then local r=ak:get(42+cs);return hd(G(r.t)..'?',G(r.x),d(-9648),9,cs)end
local e={{'h',d(-9649)}}if not D.k then
e[2]={'s',d(-9650)}e[3]={'t',d(-9651)}
for j=1,6 do
local r=ak:get(42+j)local k=hc(r)local wh=G(r.cn[1])..d(-9652)..G(r.cn[2])..': '..k..' / 35'e[#e+1]={'b',G(r.t),cD(14,'opus',j),nil,k<35 and wh or nil}e[#e+1]={'s',G(r.x)..(k<35 and''or' ('..wh..')')}end
return e
end
local r=ak:get(42+D.k)
local q,pJ,dQ=D.st,D.fin,7-Y()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(t,h,m)for j=1,5 do v0(t,h,m+(j-1)*28,pJ or j<q,G(r.s[j]),j==q and not pJ)end end}if pJ then
e[5]={'t',G(r.r[pJ])..((D.left or 0)>0 and d(-9653)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-9654),cD(7)}return e
end
e[5]={'bar',d(-4982),N(0,D.pr)}if D.turn then e[6]={'t',d(-9655)}elseif dQ>0 then e[6]={'s',d(-9656)..dQ}
else
e[6]={'b',d(-9657),cD(11,1)}e[7]={'s',d(-9658)}e[8]={'b',d(-9659),cD(11,2)}e[9]={'s',d(-9660)}
e[10]={'b',d(-9661),cD(11,3),a.money(bq(2,6,400))}e[11]={'s',d(-9662)}end
e[#e+1]={'b',D.auto and d(-9645)or d(-9646),cD(8,D)}
return e
end
local fS=s.dealsMore
fS[#fS+1]={{'2M-','2M-'},'dream'}fS[#fS+1]={{'2N0','2N0'},'opus'}s.personMore[#s.personMore+1]=function(e,g)if g.dr then e[#e+1]={'s',a.cap(G(g.dr))}end end
end
do
local a=Sim
local d,s,E,w,am,_=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local as,V,L,N=s.screens,a.clamp,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local function G(y)if type(y)=='table'then return d(y[1],y[2])end return y or''end
local function W()return a.st.hero end
local function ai(k)return a.rnd(k)end
local kg=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 '
local ak=a.data(1493,138,138,nil)local function dv(f)local j=kg:find(' '..f..' ',1,true);return j and ak:get(select(2,kg:sub(1,j):gsub('%S+',''))+1)end
local uY='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local function sF(dz)local j=0
for l in uY:gmatch('[^|]+')do
j=j+1
local u={l:match('^(%a+) (%d+) (%S+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+) (.*)$')}if j==dz or u[1]==dz then for f=2,9 do u[f]=math.tointeger(tonumber(u[f]))end;u.i=j;return u end
end
end
local bo,sc
local function gV()local m=a.st and a.year()or 1900
if m~=bo then bo,sc=m,sF(1);for j=2,9 do local u=sF(j);if m>=u[2]then sc=u end end end
return sc
end
local uK=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local By=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function c8()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+ai(200),q.day-30 end
return H
end
local function aM(y,i,K)local n=G(y):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end)
if n:find('{',1,true)then
local ah=i.n and _.name(i)or''n=n:gsub('{([nvmstc])}',function(f)if f=='n'then return ah elseif f=='s'then return K or''elseif f=='c'then return w.name(E.town())elseif f=='v'then
local k=ah:match('^%S+')or''local h=k:match('^(.*)а$')
if not a.ru then return k elseif h then return h..((h:find('ж$')or h:find('ш$')or h:find('ч$')or h:find('щ$')or h:find('ц$'))and'ей'or'ой')end
h=k:match('^(.*)я$')if h then return h..'ей'end
h=k:match('^(.*)й$')or k:match('^(.*)ь$')return h and h..'ем'or k..'ом'elseif f=='t'then return G(dv('ea_'..(i.e or'net')).t)
elseif i.q then return G(dv('ask')[i.q])end
return tostring(i.m or'')end)n=n:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')end
return(n:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
local function bq(g)return V(W().cash//100*g[1],g[2]*P,(g[3]or 60000)*P)end
local function iz()local o=a.st.civ;return o and o.of end
local function al(D,i)local X=D.back and iz()return D.p and bq(D.p)or(D.pv or D.put and not c8().lend)and i.v or D.pn and D.pn*P or X and L(X.took,N(60*P,W().cash//10*4))end
local function v9()return a.Law and a.Law.case(a.W.natOf(E.town()))end
local function kp(oa)local l=ai(100000);return{n=l%12+1,s=l//12%16+1,f=not oa and l//192%2==1}end
local function m4(y)return(y>0 and'+'or'')..y end
local function dL(x,i,l)local q,c,H=a.st,W(),c8()local b=E.town()local o=x.g and(x.g[1]+ai(x.g[2]))*P or(i.v or 0)*(x.gv or 0)//10+(x.gp and bq(x.gp)or 0)
if o>0 then
local f=x.src or'folk'a.pay(f~='world'and b[f]>=o and{b.id,f}or'world','hero',o,'echo');l.m,l.s=l.m+o,a.money(o)end
local X=iz()o=L(c.cash,(x.burn or x.lose)and i.v or not x.put and al(x,i)or 0)if o>0 then
a.pay('hero',x.back and{X.c,'gov'}or x.burn and'world'or{b.id,x.to or'folk'},o,'echo');l.m,l.s=l.m-o,a.money(o)
if x.back then X.took,X.susp=X.took-o,N(0,X.susp-25)end
end
if x.heal then c.ill=nil end
local C,bW=a.Self.apply(x,{as={st='stats',mark='_',cash='_',case='_',raise='_',quit='_',food='_',stock='_',cond='_',trust='_'},why='ill'})for C,f in ipairs({'mood','health','energy'})do l[f]=(l[f]or 0)+(bW[f]or 0)end
if x.fame then l.fame=(l.fame or 0)+x.fame end
if x.raise and c.job then
local k=E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)*x.raise//100
c.job.plus=(c.job.plus or 0)+k
l.t[#l.t+1]=(k>=0 and d(-10602)or d(-10603))..a.money(k>=0 and k or-k)..d(-1538)
end
if x.doc then H.doc,H.dd={i.n,i.s,i.f},q.day+336 end
if x.pal and#c.pp<_.MAX()then
if not i.n then local p=kp();i.n,i.s,i.f=p.n,p.s,p.f end
local ab,fK=0,0
for j=1,#b.plots do
local f,g=w.at(b,j)if f and w.isOpen(b,j)then if ab==0 and f.cap>0 and w.numOf(g)>0 then ab=j elseif fK==0 and f.jobs>0 then fK=j end end
end
c.pp[#c.pp+1]={f=i.f,n=i.n,s=i.s,age=18+ai(30),town=b.id,rel=x.pal,met=q.day,last=q.day,lent=0,home=ab,work=fK}l.t[#l.t+1]=_.name(i)..d(-10604)end
local ax=v9()if x.case then a.Law.open(b.id,x.case[1],x.case[2]*P,x.case[3],14);l.t[#l.t+1]=d(-10605)end
if ax and x.cut then ax.days,ax.fine=N(3,ax.days*x.cut//100),ax.fine*x.cut//100 end
if x.clear then c.traits.record=nil end
if x.votes and q.civ and q.civ.camp then q.civ.camp.pts=q.civ.camp.pts+x.votes end
if x.susp and X then X.susp=L(100,X.susp+x.susp)end
if x.hard and not a.Body.has('hard')then a.Body.give('hard')end
if x.ec then H.due[#H.due+1]={k=x.ec2 and ai(2)==1 and x.ec2 or x.ec,d=q.day+x.ey*336+ai(650),n=i.n,s=i.s,f=i.f}end
if x.quit and c.job then E.lose(type(x.quit)=='table'and x.quit or{'2bk','2bk'})end
if x.pens then c.pens=N(c.pens or 0,x.pens*P);l.t[#l.t+1]=d(-10607)..a.money(c.pens)end
if x.write or x.rew then
H.w={k=x.write or H.w0 and H.w0.k or'pure',y=a.year()+20}if x.write then l.t[#l.t+1]=G(dv('le_write').w)end
end
if x.put then
local pP=not H.lend
if pP then
a.pay('hero',{b.id,'biz'},i.v,'echo');l.m=l.m-i.v
H.lend={v=i.v,d=q.day+185+ai(280),e=i.k:sub(4)}end
l.t[#l.t+1]=G(dv('put')[pP and 1 or 2])end
if x.mark then a.Press.note('life',{x.mark[1],x.mark[2]},0,l.s or'')end
if x.heist then H.he={k=x.heist,won=0,al=0,keep=100}end
local gY=H.he
if gY then
if x.won then gY.won=gY.won+1 end
if x.al then gY.al=gY.al+1 end
if x.keep then gY.keep=x.keep end
if x.loot then
local k=({7000,11000,17000,32000})[gY.k]*P*(40+20*gY.won)//100*gY.keep//100*x.loot//100
a.pay('world','hero',k,'loot');l.m,l.s=l.m+k,a.money(k)H.he=nil
end
if x.case then H.he=nil end
end
end
local function eo(x)local gY=c8().he;if x=='?'then return gY and(gY.al>0 and'he_run'or'he_split')end;if x=='#'then return gY and'he_'..({'train','casino','museum','mint'})[gY.k]..'1'end;return x end
local function dh(D,i)local c,ae,x=W(),{D},D
while x.try or x.luck or x.iff do
local f,ac=x.iff
if x.try then ac=a.Body.try(x.try[1],x.try[2])elseif x.luck then ac=ai(100)<=x.luck+E.q(6)*4
elseif f=='case'then ac=v9()elseif f=='rec'then ac=c.traits and c.traits.record
elseif f=='camp'then ac=a.st.civ and a.st.civ.camp
else ac=c.job end
x=ac and x.ok or x.no
ae[#ae+1]=x
end
local l={m=0,t={}}local ek
for C,p in ipairs(ae)do dL(p,i,l);ek=p.nx and eo(p.nx)or ek end
if ek then local e=i.n and{n=i.n,s=i.s,f=i.f}or kp();e.k=ek;a.st.scenes[#a.st.scenes+1]={id='echo',a=e}end
local F,ow={},{}for C,p in ipairs(ae)do
for C,h in ipairs{p.x or'',p.y or''}do
if h~=''then F[#F+1]=aM(h,i,l.s);if G(h):find('{s}',1,true)then l.m=0 end end
end
end
for C,n in ipairs(l.t)do F[#F+1]=n end
if l.m~=0 then ow[1]=(l.m>0 and'+'or'-')..a.money(l.m>0 and l.m or-l.m)end
for f,k in('mood настроение health здоровье energy бодрость fame известность'):gmatch('(%a+) (%S+)')do
if l[f]and l[f]~=0 then ow[#ow+1]=(a.ru and k or f)..' '..m4(l[f])end
end
if ow[1]then F[#F+1]='('..table.concat(ow,', ')..')'end
local v=dv(i.k)a.news(i.n and{'{1}.','{1}.'}or{'{1}: {2}.','{1}: {2}.'},0,{v.t[1],v.t[2]},{(D[1][1]:gsub('[{<$].*','…')),(D[1][2]:gsub('[{<$].*','…'))})
return F[1]and table.concat(F,'\n')or d(-3338)end
am.def('echo',setmetatable({t=function(i)return aM(dv(i.k).t,i)end,x=function(i)return aM(dv(i.k).x,i)end},{__index=function(C,f)local p=f=='o'and a.st.scenes
local v=p and p[1]and dv(p[1].a.k or'')
if not v then return end
local F={}for j=1,#v.o do
F[j]={function(h)return aM(dv(h.k).o[j][1],h)end,function(h)return dh(dv(h.k).o[j],h)end,can=function(h)local k=al(dv(h.k).o[j],h)if k and W().cash<k then return a.F(d(-256),a.money(k))end
end}end
return F
end}))local function aJ(f,i)i.k=f
if not am.push('echo',i)then return false end
c8().last=a.st.day
return true
end
a.on('decode',function(q)local H=q.ech
if H and H.sown then H.sown['ec_-']=nil end
local cd=H and H.due or{}for j=#cd,1,-1 do if cd[j].k=='ec_-'then table.remove(cd,j)end end
local p=q.scenes or{}for j=#p,1,-1 do
if p[j].id=='echo'and p[j].a.k=='ec_-'then table.remove(p,j)end
end
end)local t5=as.scene
as.scene=function()local e=t5()local p=a.st.scenes
local u=p and p[1]if not u or u.out or not am.defs[u.id]then return e end
local z,i=u.id,u.a
local I=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local ad=uK:find(' '..tostring(I)..'=',1,true)local r=ad and uK:match('=(%S+)',ad)local k=0
for B=1,r and#e or 0 do
local a6=e[B][1]=='b'and e[B][3]
if a6 then
k=k+1
local j=k
e[B][3]=function()a6()if W().dead or not(u.out or a.st.scenes[1]~=u)then return end
local o,H=0,c8()for n in r:gmatch('[^/]+')do
o=o+1
local m=n~='-'and tonumber(By:match(' '..n..'(%d+)'))local f='ec_'..n
if o==j and m and not H.sown[f]and#H.due<24 then
local d7,eD,oa=m//1000,m//10%100,m%10
local g=oa==0 and type(i.n)=='number'and type(i.s)=='number'and i or kp(oa>0)for h=#H.due,1,-1 do if H.due[h].k==f then table.remove(H.due,h)end end
H.due[#H.due+1]={k=f,d=a.st.day+(d7+ai(eD-d7+1)-1)*336+ai(280),y=a.year(),n=g.n,s=g.s,f=g.f and true or false,j=oa==2 or nil}
end
end
end
end
end
return e
end
a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or am.waiting()>0 then return end
local H,Y,m,be=c8(),q.day,a.year(),E.age()local fn=Y-H.last
local u=gV()if u[9]~=0 and ai(2)==1 then E.fx({mood=u[9]})end
local O=H.lend
if O and Y>=O.d then
local o=sF(O.e)or u
local Ag=ai(100)<=o[7]local y=Ag and O.v*o[8]//10 or O.v
if aJ(Ag and'er_pay'or'er_lost',{v=y,m=a.money(y),e=O.e})then H.lend=nil end
return
end
if H.e~=u.i then
if H.e or m<=u[2]+2 or Y-c.day0>=370 or ai(6)==1 then
if fn>=7 and aJ('er_'..u[1],{})then
H.e,H.ed=u.i,Y
local b=dv('er_'..u[1]).t
a.Press.note('event',{'2bm','2bm'},0,{b[1],b[2]})end
return
end
elseif not H.done[u[1]]and not O and Y-(H.ed or 0)>220 and fn>=28 and ai(30)==1 then
local k=bq({12,15,8000})
if aJ('ea_'..u[1],{v=k,m=a.money(k)})then H.done[u[1]]=1 end
return
end
local gT=q.civ
local d0=gT and gT.camp
if d0 and H.vt~=d0.day and c.town==d0.c then
H.vt=d0.day
local aE={}if gT.of and gT.of.took>0 then aE[1]='ec_ledger'end
if c.traits and c.traits.record or q.law and q.law.terms>0 then aE[#aE+1]='ec_theft'end
if aE[1]and aJ(aE[ai(#aE)],kp())then return end
end
for j,h in ipairs(H.due)do
if Y>=h.d then
if h.j and not c.job then h.d=Y+168;h.w=(h.w or 0)+1;if h.w>12 then table.remove(H.due,j)end;return end
local i,wX={n=h.n,s=h.s,f=h.f,m=h.y},h.k:find('^fk')if wX then i.v=bq({5,60,4000});i.m=a.money(i.v)end
if aJ(h.k,i)then
table.remove(H.due,j);H.sown[h.k]=1
local b=dv(h.k).t
if not wX then a.Press.note('life',{'2bn','2bn'},0,{b[1],b[2]},h.y)end
end
return
end
end
if H.doc and Y>=(H.dd or 0)then
H.dd=Y+336
if c.health<85 or c.ill then
c.ill=nil;E.fx({health=20})a.news({'2bo','2bo'},0,_.pairs({n=H.doc[1],s=H.doc[2],f=H.doc[3]}))end
end
if Y>=H.nx then
H.nx=Y+240+ai(280)
local aE={}for f,d7,eD in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not H.sown[f]and be>=tonumber(d7)and be<=tonumber(eD)then aE[#aE+1]=f end end
local f=aE[1]and aE[ai(#aE)]if f and aJ(f,kp())then H.sown[f]=1;return end
end
if fn<24 then return end
local r=H.w
if not r and not H.wrote and be>=16 and be<=34 and Y-c.day0>=56 and ai(8)==1 then
if aJ('le_write',{})then H.wrote=1 end
return
end
if r and m>=r.y then
local ac,f=false,r.k
if f=='rich'then ac=c.cash+c.bank>=3000*P or c.home and c.home.own and c.cash>=800*P
elseif f=='love'then
local x=q.ties and q.ties.f
ac=q.fam and#q.fam.kids>0 or x and not x.st and(x.cl or 0)>=40
for C,g in ipairs(c.pp)do ac=ac or g.mate end
elseif f=='road'then local k=0;for C in pairs(c.seen or{})do k=k+1 end;ac=k>=8
else ac=not(c.traits and c.traits.record or a.Body.has('hard')or q.law and q.law.terms>0)end
if aJ(ac and'le_yes'or'le_no',{q=f})then H.w,H.w0=nil,r end
return
end
local k,O=0,{}for C in pairs(H.did)do k=k+1 end
if k<3 and be>=19 and be<=62 and Y-(H.fd or-9999)>=2030 and Y-c.day0>=370 and ai(20)==1 then
for f in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not H.did[f]and(c.cash>=60*P or f~='fk_fire'and f~='fk_card')then O[#O+1]=f end end
local f=a.Self.choose(O)local i=kp()i.v=f=='fk_fire'and N(40*P,c.cash//10*7)or f=='fk_card'and N(30*P,c.cash//10*6)or bq(f=='fk_sign'and{60,200,15000}or{15,80,3000})i.m=a.money(i.v)if aJ(f,i)then H.did[f],H.fd=m,Y end
end
end)a.on('begin',function()local H=a.st and a.st.ech;if H then a.st.ech={e=H.e,ed=H.ed,done=H.done}end end)
a.End.left[#a.End.left+1]=function()local H=a.st.ech
return H and(H.lend and d(-10611)..a.money(H.lend.v)or H.w and d(-10612))or nil
end
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aH=h and h.cost
if aH and(type(aH)=='function'or aH>0)then
h.cost=function(b,j)local y=type(aH)=='function'and aH(b,j)or aH
return a.st and y*gV()[z=='clothes'and 5 or 4]//100 or y
end
end
end
local ng,ju,EM=w.wage,w.yield,a.Body.points
function w.wage(b,aH)local y=ng(b,aH);return a.st and y*(100+gV()[3])//100 or y end
function w.yield(b,j)local m=ju(b,j)local e=a.st and gV()[6]or 100
if m>0 and e~=100 and w.at(b,j).cap==0 then m=m*e//100 end
return m
end
function a.Body.points(bG)
local A=a.st and bG and gV()[10]:match(bG..' (%-?%d+)')return EM(bG)+(A and tonumber(A)or 0)end
as.era=function()local u=gV()local v=dv('er_'..u[1])local e={{'h',G(v.t)..' · '..a.year()},{'t',G(v.x)},{'gap',6},{'s',d(-10613)}}
for C,l in ipairs(v.r)do e[#e+1]={'t','— '..G(l)}end
local O=a.st.ech and a.st.ech.lend
if O then e[#e+1]={'note',d(-10614)..a.money(O.v)..d(-10615)}end
local bx={}for z in('war epidemic crisis boom flood building fair harvest strike'):gmatch('%a+')do if a.Press.active(z,a.st.hero.town)then bx[#bx+1]=a.lower(G(a.Press.KINDS:get(z).t))end end
if bx[1]then e[#e+1]={'s',d(-1328)..table.concat(bx,', ')..'.'}end
e[#e+1]={'img',60,function(t,h,m)local j=0
for GI in('|'..uY):gmatch('|%a+ (%d+)')do
j=j+1
local a8=h+4+(j-1)*49
t:rect(a8,m+8,40,22)for B=4,j==u.i and 36 or 0,4 do t:line(a8+B,m+10,a8+B-2,m+28)end
if j<u.i then t:line(a8+4,m+19,a8+36,m+19)end
s.text(a8-2,m+36,GI,14)end
end}if u.i<9 then e[#e+1]={'t',d(-10616)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2bv','2bv'},'era'}
a.Echo={era=gV,push=aJ,get=dv,state=c8}a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
if c.pens then a.pay('world','hero',c.pens,'pension')end
local B,H=c.job,c8()if not B or c.jail or c.army or c.mayor or(B.wks or 0)<10 or q.day-(H.ax or 0)<150 or am.waiting()>0 then return end
local l,be=ai(1000),E.age()local f=be>=63 and not c.pens and l<=60 and'ax_old'or l<=6 and'ax_rum'or l<=11 and B.tier>=2 and'ax_son'or l<=16 and a.year()>=1880 and B.tier<=2 and'ax_mach'or l<=24 and c.skill>=40 and'ax_poach'or l<=34 and c.skill<12*B.tier and'ax_weak'or l<=40 and'ax_cut'
if f and aJ(f,{})then H.ax=q.day end
end)a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or am.waiting()>0 or E.age()<20 or c.cash<400*P then return end
local H=c8()if H.he or q.day-(H.hd or-2000)<1680 or ai(c.traits and c.traits.record and 12 or 160)>1 then return end
if aJ('he_call',kp())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or am.waiting()>0 or q.day<90 then return end
local H=c8()if q.day-(H.rd or-999)<336 or ai(14)>1 then return end
if aJ('rd_'..({'bell','nose','pies','mill','letters','goat'})[ai(6)]..'1',kp())then H.rd=q.day end
end)end
do
local a=Sim
local d,G,ag,s,E,am=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local V,L,N,ap,aA,a4,ai=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local P,b_,p=40,{1,1},E.q
E.CAUSE.violence={'2bw','2bw'}local function q()
local n=a.st.sw
if not n then n={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=n end
return n
end
local gO=a.data(1631,16,16,nil)local u8=a.data(1647,3,3,nil)local ij=a.data(1650,10,10,nil)local function kF(k)local n,f=q(),a.W.natOf(E.town())if k then
k=V((n.ht[f]or 0)+k,0,100);n.ht[f]=k>0 and k or nil
end
return n.ht[f]or 0
end
local function pv()local k=0;for C,A in ipairs(q().g)do k=k+A.s end;return k end
local function of()return p(1)*2+p(2)+p(3)+24+q().r//8-(a.st.hero.health<40 and 12 or 0)end
local function eL(b)local g=a.Town.pop(b);return g>=3000 and 3 or g>=800 and 2 or 1 end
local function dX(k,M,z)local bi='world'if M then z=z or E.town().id;bi={z,M};k=L(k,N(0,a.st.towns[z][M]))end
if k<=0 then return 0 end
aA(bi,'hero',k,'crime')
return k
end
local function bP(k,M,z)k=L(k,N(0,a.st.hero.cash))if k<=0 then return 0 end
aA('hero',{z or E.town().id,M or'folk'},k,'crime')return k
end
local function nJ(bz,...)a.Press.note('case',bz,0,...)end
local function mo(M,aa,K)return ai(100)<=60+(aa or 0)and a.Law.crime(M,E.town().id,K or 0)end
local function iu(k)local c=a.st.hero;E.fx({health=-L(k,N(0,c.health-6))},'violence')end
local function gu(bz,...)local c=a.st.hero
if type(bz)=='table'then nJ(bz,...)end
c.hurt,c.health={violence=999},0
E.die()end
local function aE(u,aF,oi)
local c,n,j4=a.st.hero,q(),a.st
local aj=(c.jail or c.army)and d(-10769)or u>0 and c.energy<u+8 and d(-10770)or oi and n.l==j4.day and d(-10771)
or j4.min+aF>a.DAY and d(-466)if aj then a.note(aj);return end
j4.min,c.energy=j4.min+aF,c.energy-(u>0 and E.tire(u)or 0)if oi then n.l=j4.day end
return true
end
local Bl={20,10,45,15,60}local function dh(D,i,h)
local n,z=q(),E.town().id
if D.lose then h=bP(D.lose=='m'and i.m or D.lose*P)end
if D.buy then bP(D.buy*P,'biz')end
if D.get then h=dX(D.get=='m'and h or ai(D.get)*P,'folk')end
if D.gm then h=dX(i.m,'folk')end
if D.lp then h=bP(a.st.hero.cash*D.lp//100+ai(6)*P)end
if D.gt then h=dX((D.gt[1]+ai(D.gt[2])+i.c*D.gt[3])*P,D.gt[4]or'folk')end
if D.stock then a.st.hero.stock=a.st.hero.stock+1 end
if D.rw then h=dX(i.ms.r*D.rw//100,'biz',i.ms.t);n.en=n.en+1 end
if D.ms then n.ms=i.ms end
if D.fx then E.fx(D.fx)end
if D.hurt then iu(D.hurt+ai(D.hr or 1)-1)end
if D.nm then n.r=V(n.r+D.nm,0,100)end
if D.ht then kF(D.ht)end
if D.set then n[D.set]=a.st.day+D.days+ai(D.rd or 1)end
if D.law then a.Law.crime(D.law,z,0,true)end
if D.gl then for C,A in ipairs(n.g)do A.l=A.l+D.gl end end
if D.kl then n.k=n.k+1;if i.bs then n.dd[z]=(n.dd[z]or 0)+1 end end
if D.tf then
local y=V((n.tf[z]or 0)+D.tf+ai(D.tr or 1)-1,0,D.cap or 100)n.tf[z]=y>0 and y or nil
if y>=100 and not n.crown then n.crown=true;nJ({'2eK','2eK'},a.Town.pair(E.town()))end
end
if D.mug then
local k,r=of(),Bl[i.w]i.u,i.b,i.pre=k//2-r+(D.mug==2 and(r>=45 and-10 or 15)or 0),r-k,D.mug==2 and G(u8:get(3)[r>=45 and 2 or 1])or''return dh(u8:get(D.mug),i)end
if D.die then return gu(D.die,ap(h or 0),i.bs)end
local m=D.try
if m then
local f=m[2]m=f=='r'and(n.r>=m[1]and 100 or 0)or f=='p'and m[1]or V(m[1]+(f=='n'and of()or f=='l'and p(6)*6 or f=='c'and p(5)*8 or f=='g'and pv()
or f=='t'and n.r//3+p(5)*5+p(4)*2 or i[f]or 0),5,95)return dh(ai(100)<=m and D.ok or D.bad,i,h)end
m=(i.pre or'')..ag(G(i.w==4 and D.sf or D.s),ap(h or 0),i.bs)if D.cr and mo(D.cr,D.ca)then return m..G(i.w==4 and D.lf or D.ls)end
return D.lt and m..G(D.lt)or m
end
do
local function fr(i,f)local mN=ij:get(i.k).o
if type(mN)=='number'then mN=ij:get(mN).o end
return mN[f]end
local k7={}for f=1,5 do k7[f]={function(i)return a.Story.sums(G(fr(i,f)[1]))end,function(i)return dh(fr(i,f)[2],i)end}end
for C,k in ipairs({2,3,5})do am.def('sw'..k,{t=function(i)return G(ij:get(i.k).t)end,x=function(i)return G(ij:get(i.k).x)end,o=table.move(k7,1,k,1,{})})end
end
local function sW(A)return G(gO:get(3)[A.n])end
local function dB(b)local k,j4=q().dd[b.id]or 0,a.st.seed
return G(gO:get(1)[a4(j4,b.id*7,731+k)%6+1])..' '..G(gO:get(2)[a4(j4,b.id*11,733+k)%7+1]),12+eL(b)*14+(10-a.Civic.scales(b).safe)*3+a4(j4,b.id,735+k)%15
end
local function hS(z,y)return y*(6+eL(a.st.towns[z])*11)*(y>=100 and 14 or 10)//1000*P end
local aD
local function cD(f,i)return function()local l=aD(f,i)if a.st.hero.dead then a.forget();s.home('dead')elseif l then a.note(l)end
end end
aD=function(f,i)
local n,c,b,v=q(),a.st.hero,E.town(),a.st.day
if f==1 then b_[i//10]=i%10
elseif f==2 then n.pk=i
elseif f==3 then
if not aE(8+i*2,60,1)then return end
return dh(gO:get(8+i),{k=p(3)*9+p(6)*5+n.r//5,c=eL(b)})elseif f==4 then
if not aE(16,90,1)then return end
local r=ai(5)
am.push('sw3',{k=r,w=r,m=(6+ai(8)+eL(b)*5+(r==2 and 14 or 0))*P})s.go('scene')elseif f==5 then
local e,g=gO:get(4)[n.pk],gO:get(5)[i]if#n.g<n.pk then return d(-10773)..n.pk..'.'end
if n.bd and v-n.bd<30 then return d(-10774).. 30-v+n.bd..'.'end
if not aE(35,240,1)then return end
local y,h=45+p(3)*9+p(6)*5+ai(41)-21-n.pk*5,G(e[1])..'. 'local vQ=V((y-20)//15,0,5)n.bd=v
if y>=30 and vQ==0 then
kF(6)h=mo('raid_try',10)and d(-10775)or d(-10776)
else
local ac=ai(100)<=V(58+pv()-e[3]+of()//2-g[5]-kF()//4-(y<30 and 34 or 0)+p(6)*3,6,94)kF(25+n.pk*10)if ac then
local k=dX(e[2]*g[6]//10*(35+vQ*25)//100*(80+ai(40))//100*P//10,n.pk~=2 and'biz'or nil)local cF=k*2//(2+#n.g)if k>cF then aA('hero',{b.id,'folk'},k-cF,'crime')end
n.r=L(100,n.r+6+n.pk*4)for C,A in ipairs(n.g)do A.l,A.s=L(100,A.l+10),L(60,A.s+2)end
h=h..ag(d(-10777),ap(k),ap(cF))else
iu(10+ai(15))h=h..d(-10778)
if ai(2)==1 then h=h..sW(table.remove(n.g,ai(#n.g)))..d(-10779)end
end
if mo('armed',ac and 0 or 30)then h=h..d(-10780)end
end
n.pk=nil
nJ({'{1}','{1}'},h)
return h
elseif f==6 then
local il,gK=dB(b)if#n.g<1 and i~=3 then return d(-10781)end
if not aE(28,180,1)then return end
return dh(gO:get(6)[i],{bs=il,f=pv()+of()//2+(n.tf[b.id]or 0)//4-gK*(i==3 and 1 or 2)//2})
elseif f==8 then
local o=i.s*2*P
if#n.g>=5 then return d(-10782)end
if n.r<5 then return d(-10783)end
if c.cash<o then return d(-10784)..ap(o)..'.'end
bP(o);n.g[#n.g+1]=i
return sW(i)..d(-7757)elseif f==9 then table.remove(n.g,i)elseif f==10 then
i=i*P
if c.cash<i then return d(-10785)end
if not aE(0,30)then return end
aA('hero',{b.id,'biz'},i,'bet')local l=ai(100)if l<=6 then return ag(d(-10786),ap(dX(i,'biz')))end
if l>42 then n.nb=n.nb-i;return ag(d(-10787),ap(i))end
l=dX(i*24//10,'biz')n.nb=n.nb+l-i
return ag(d(-10788),ap(l),ap(l-i))elseif f==11 then
if n.ev==v then return d(-10789)end
if not aE(9,180)then return end
n.ev=v
return ag(d(-10790),ap(dX(7*P,'biz')))elseif f==12 then n.ban=v+28
elseif f==15 then
if not aE(20,240)then return end
n.lm,n.ms=v,{t=b.id,p=v*31+b.id,r=(55+n.rk*15)*P,k=1}
elseif f==16 then
local A=n.ms
if not A then return end
if i==4 or i==6 then A.k=i==4 and 2 or 1;return end
n.ms=nil
if i==1 then n.en=N(0,n.en-1);return d(-10791)end
return dh(gO:get(7)[i],{ms=A})elseif f==17 then
n.rk,n.oc,n.en=1,b.id,0
for C,g in ipairs(c.pp)do if g.town==b.id and g.rel then g.rel=N(0,g.rel-8)end end
elseif f==18 then n.rk=n.rk+1
elseif f==20 then if aE(20,180,true)then a.Echo.push('bg_1',{})end
elseif f==19 then i=gO:get(15)[i];s.ask(G(i[1]),G(i[2]),G(i[3]),cD(i[4],i[5]))end
end
local function aB(aS,f,i,eR,ds)return{'b',aS,cD(f,i),eR,ds}end
local function cy(e,k)for C,h in ipairs(gO:get(k))do e[#e+1]=aB(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
a.on('night',function(cZ)local c,n,v,b=a.st.hero,a.st.sw or{},a.st.day,E.town()if c.dead or c.jail or c.army or am.waiting()>0 then return end
if n.gh and v>=n.gh then n.gh=nil;return am.push('sw3',{k=8})end
if n.vd and v>=n.vd then n.vd=nil;return am.push('sw3',{k=9})end
local fm=7-a.Civic.scales(b).safe
if v<(n.hd or 12)or a.Towns.gone(b)or fm<=0 then return end
if c.cash>=4*P and ai(1000)<=fm*(cZ=='street'and 15 or 3)//2//((n.tf and n.tf[b.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;am.push('sw5',{k=6,m=L(120*P,N(3*P,c.cash*(15+ai(20))//100))})
elseif c.home and c.home.town==b.id and c.cash>=10*P and v>(n.lk or 0)and ai(1000)<=fm then
q().hd=v+25;am.push('sw3',{k=7,m=L(90*P,N(3*P,c.cash//5))})end
end)a.on('week',function()local n,c,v=a.st.sw,a.st.hero,a.st.day
if not n or c.dead then return end
local b,iw,K,k,cd=E.town(),c.jail,0,#n.g,0
for f,y in pairs(n.ht)do y=y-(f==a.W.natOf(b)and 3 or 8);n.ht[f]=y>0 and y or nil end
for z,y in pairs(n.tf)do
K=K+dX(hS(z,y),'biz',z)if iw or k==0 or c.town~=z then y=y-(k>0 and v%14<7 and 0 or 1)elseif y>=100 then y=101 end
n.tf[z]=y>0 and L(100,y)or nil
end
if not iw then for C,A in ipairs(n.g)do cd=cd+(3+A.s//8)*P end end
k=bP(cd)n.inc=K-cd
for f=#n.g,1,-1 do
local A=n.g[f]A.l=L(100,A.l+(n.inc>0 and 1 or-2)-(iw and 1 or 0)-(k<cd and 20 or 0))if A.l<=15 then
table.remove(n.g,f)
local yJ=ai(3)==1
if yJ then a.Law.open(A.c or b.id,'tip',60*P,0,5)end
nJ(yJ and{'2ee','2ee'}or{'2ef','2ef'},gO:get(3)[A.n])
end
end
if not iw and kF()>=55 and ai(100)<=kF()-45 then
a.Law.crime('banditry',b.id,0,true);kF(-30)nJ({'2eg','2eg'})elseif not iw and n.r>=10 and ai(18)==1 then am.push('sw2',{k=10})end
if n.rk>=2 and not iw then dX(({12,30,70})[n.rk-1]*P,'biz',n.oc)end
end)local function ib(k,...)return s.tabs({...},b_[k],function(j)cD(1,k*10+j)()end)end
local function aK(e,A,az,aS,f,i)local a6=cD(f,i)e[#e+1]={'img',62,function(t,h,m,r)a.Face.who(t,h+4,m+4,0.46,{f=A.f,n=A.n,s=A.n+3,age=20+A.s//2});s.bold(h+64,m+6,sW(A),20);s.text(h+64,m+34,az,16)
s.btn(h+r-132,m+9,132,44,aS,a6)end}end
s.screens.street=function()local n,b=q(),E.town()local f,e=0,{{'h',d(-10795)},false,{'bar',d(-10796),n.r},{'bar',d(-10797),kF()},
{'s',d(-10798)},ib(1,d(-10799),d(-10800),d(-6701))}for C,y in pairs(n.tf)do if y>=100 then f=f+1 end end
e[2]={'s',G(gO:get(16)[f>=3 and 1 or f>0 and 2 or n.r>=50 and 3 or n.r>=20 and 4 or n.r>0 and 5 or 6])..(n.k>0 and d(-10801)..n.k or'')}
if a.Towns.gone(b)then e[#e+1]={'t',d(-10802)};return e end
if b_[1]==1 then
cy(e,11)e[10],e[11]={'s',a.Law.risk(b)},{'s',d(-10803)}
if n.pk then
cy(e,5)e[#e+1]=aB(d(-10804),2)else
for j,h in ipairs(gO:get(4))do e[#e+1]=aB(G(h[1])..d(-10805)..j..d(-10806)..ap(h[2]*14//10*P),2,j)end
e[#e+1]={'s',d(-10807)}
end
e[#e+1]={'gap',6}e[#e+1]=aB(d(-10808),20,nil,a.span(180))elseif b_[1]==2 then
for j,A in ipairs(n.g)do aK(e,A,d(-10809)..A.s..d(-10810)..A.l,d(-10811),9,j)end
e[#e+1]={'s',ag(d(-10812),ap(n.inc or 0))}if#n.g<5 then
local gB,bE=a.year()*12+a.month(),0
for C,A in ipairs(n.g)do bE=bE|1<<A.n end
for j=1,3 do
local k=a4(a.st.seed,b.id*19+j,gB)%10+1
if bE&1<<k==0 then
local A={n=k,f=k==4 or k==6 or k==9,s=8+a4(a.st.seed,b.id+j*5,gB+1)%22,l=60,c=b.id}bE=bE|1<<k
aK(e,A,d(-10809)..A.s..d(-10813),d(-10814)..ap(A.s*2*P),8,A)end
end
end
else
local il,gK=dB(b)
local y=n.tf[b.id]or 0
e[7]={'bar',a.Town.name(b),y}e[8]={'t',y>=100 and d(-10815)or ag(d(-10816),il,(function()
local bZ=pv()+of()//2+y//4
return bZ>=gK*3//2 and d(-10817)or bZ>=gK and d(-10818)or bZ*3//2>=gK and d(-10819)or d(-10820)
end)())}if y<100 then
cy(e,12)e[11]=aB(d(-10821),19,1)end
for z,h in pairs(n.tf)do
local n2=h>=100 and d(-10822)or h>=60 and d(-10823)or h>=30 and d(-10824)or d(-10825)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..n2..d(-10826)..ap(hS(z,h))}end
e[#e+1]={'s',d(-10827)}end
return e
end
s.screens.under=function()local n,b,v=q(),E.town(),a.st.day
local cj,A=a.Story.sums,n.ms
if A then b_[2]=2 end
local e,fO,rZ={{'h',d(-10828)},ib(2,d(-10829),d(-10830))},a.Towns.gone(b),v<(n.ban or 0)
if b_[2]==1 then
e[3]={'s',d(-10831)..ap(n.nb)..(rZ and d(-10832)..n.ban-v..d(-1304)or'')}if fO then return e end
if not rZ then
e[4]={'g',{cj(d(-10833)),cD(10,5)},{cj(d(-10834)),cD(10,20)}}
e[5]={'s',d(-10835)}end
e[#e+1]=aB(cj(d(-10836)),11)
if not rZ then e[#e+1]=aB(d(-10837),12)end
else
e[3]={'t',G(gO:get(10)[n.rk+1])..(n.rk>0 and d(-10838)..n.en or'')}if A then
local l=a4(a.st.seed,A.p,77)
local g={f=l%3==0,n=l//3%12+1,s=l//36%16+1,age=30+l//576%30}e[4]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,g);s.bold(h+96,m+30,a.People.name(g),20)end}e[5]={'t',ag(d(-10839),a.People.name(g),ap(A.r))}
if A.k==2 then
e[6]={'t',d(-10840)}cy(e,14)else
cy(e,13)end
elseif not fO then
local bh=7-v+(n.lm or-99)e[4]=bh>0 and{'s',ag(d(-10841),bh)}or aB(d(-10842),15)
if n.rk==0 then
e[5]=aB(d(-10843),19,2)else
local bI,tG,f=({2,5,9})[n.rk],0,a.W.natOf(b)for C,h in ipairs(a.st.towns)do if a.W.natOf(h)==f and not a.Towns.gone(h)and a.Town.pop(h)>=800 then tG=tG+1 end end
e[5]=aB(d(-10844),18,nil,nil,not bI and d(-10845)
or n.en<bI and ag(d(-10846),bI,n.en)or n.rk==3 and tG<2 and d(-10847)or nil)end
end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2eh','2eh'},'street'}s.dealsMore[#s.dealsMore+1]={{'2fC','2fC'},'under'}s.dealsMore[#s.dealsMore+1]={{'2fW','2fW'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}
end

end}
