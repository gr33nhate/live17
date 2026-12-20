return{function()
do
local a=Sim
local d,s,E,w,J,am,_,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local ar=s.screens
local V,L,N=a.clamp,math.min,math.max
local P=40
local function cl(m)return(m:gsub('%$(%d+)',function(j)return a.money(j*P)end))end
local lX={left={}}a.End=lX
local function W()return a.st.hero end
local function dc(ai,ct)return function()s.go(ai,ct)end end
local function bc(bz,...)if a.Press then a.Press.note('life',bz,0,...)else a.news(bz,0,...)end end
local function c5()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local ak=a.data(1383,49,49,nil)local function g3(ai)return a.readFile(ai)end
local cq
local function af()if not cq then
cq=g3('simkeep.txt')or{}for C,I in ipairs({'stars','slots','worlds'})do
if type(cq[I])~='table'then cq[I]={}end
end
end
return cq
end
local function mA()return a.keepFile('simkeep.txt',a.dump(af()))end
local function pI()return g3('simhall.txt')or{}end
local function n2(c)if c.name or not c.n then return c.name or{'02L','02L'}end
local i,e=_.pairs({f=c.sex==2,n=c.n,s=c.s})return{i[1]..' '..e[1],i[2]..' '..e[2]}end
local function ti(b)return(a.st.nn or 1)>1 and J.NATIONS[(J.natOf(b)+a.st.seed)%#J.NATIONS+1]end
local function B3(m)return string.format('%02d.%02d.%d',m.day%28+1,m.day%336//28+1,m.y0+m.day//336)end
local function p2()local q,c=a.st,W()return{seed=q.seed,n=n2(c),c=w.pair(E.town()),cash=c.cash+c.bank,day=q.day,y0=q.y0}end
function lX.mark(f,y)c5().m[f]=y end
local function bW(b)local j=0;for C in pairs(b)do j=j+1 end return j end
local function cM(m,dO,r)return s.wrap(m,dO,r)[1]or''end
local function kH(m,h,n,r,dO,ax)for k,O in ipairs(s.wrap(m,dO,r))do if k<=ax then s.text(h,n,O,dO);n=n+dO+4 end end
return n
end
local AX={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}local function fH(u,h,n,l,fp)for x=fp and 1 or 4,4 do
local g={}for k=1,22 do g[k]=(k%2==1 and h or n)+AX[k]*l*x//400 end
u:polyline(g)end
end
local function gq(bN,at,aR,a5,ct)return function()s.ask(bN,at,aR,a5,ct,true)end end
local function jh(bN,aB,a5,q)return{'img',62,function(u,h,n,r)s.round(h,n,r,56)if a5 then s.foot(h,n,r,56);s.hit(h,n,r,56,a5);s.chevron(h+r-14,n+28)end
if q~=nil then fH(u,h+22,n+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,n+5,cM(bN,18,r-36),18)
s.text(h+10,n+30,cM(aB,15,r-36),15)end}end
for f in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[f]=true end
local function ss(c)local e=0;for C,y in pairs(c.fame or{})do e=N(e,y)end return e end
local function M()local c=W()local A=c5().m
return A.mayor and 1 or A.opus and 2 or(A.top or 0)>=50000*P and 3 or(A.cell or 0)>=52 and 4
or(A.fame or 0)>=60 and 5 or c.cash+c.bank<40*P and not(c.home and c.home.own)and 6 or 7
end
local function bs()local q,c,H=a.st,W(),c5()local A=H.m
local ax,j=N(1,N(A.top or 0,c.cash+c.bank)//P),0
while ax>1 do ax=ax//2;j=j+1 end
j=L(20,c.dead.age//4)+L(15,j*9//10)+L(12,N(A.fame or 0,ss(c))//8)+(A.opus and 10 or 0)+(A.mayor and 8 or 0)+L(9,(q.fam and#q.fam.kids or 0)*3)+(H.ds==2 and 6 or 0)+bW(H.ad)*2-L(15,(A.cell or 0)//26)ax=0
for C,g in ipairs(c.pp)do
if g.mate and g.mate>=2 then j=j+5 elseif not g.kin and g.rel>=70 then ax=6 end
end
return V(j+ax,1,100)end
local function qR(j)return j>=85 and d(-8940)or j>=65 and d(-8941)
or j>=45 and d(-8942)or j>=25 and d(-8943)or d(-8944)end
local function so(fA,aL,a8,be)return a.cap(G(E.CAUSE[fA]or E.CAUSE.ill))..', '..G(aL)..(a8 and' ('..G(a8)..')'or'')..', '..a.years(be)
end
local function kD(ax)local v,F=a.st.diary or{},{}for k=#v,1,-1 do
local t=v[k]if#F>=ax then break end
if t[2]=="life"and not t[5]then
local dj,dq=a.Press.line(t,true),a.Press.line(t,false)if dj==dq and type(t[3])~=type(t[4])then if a.ru then dq=''else dj=''end end
if#dj<170 and not dj:find('^Новый год')and not dq:find('^New year')then table.insert(F,1,{a.st.y0+t[1]//336,dj,dq})end
end
end
return F
end
local function BG()local q,c,H=a.st,W(),c5()local v=c.dead
if not v or v.rec then return end
v.rec,H.k0,v.sc,v.came=true,M(),bs(),1+(q.fam and#q.fam.kids or 0)+N(0,c.fame and c.fame[v.town]or 0)*4
for C,g in ipairs(c.pp)do if g.rel>=30 then v.came=v.came+1 end end
if H.dk and not H.ds then H.ds=1 end
local b,cU,O=q.towns[v.town],q.y0+v.day//336,pI()O[#O+1]={n=n2(c),f=c.sex==2,b=cU-v.age,d=cU,a=v.age,k=H.k0,ca=v.cause,sc=v.sc,c=w.pair(b),
l=ti(b),w=H.m.opus,x=kD(3)}if#O>24 then table.remove(O,1)end
a.keepFile('simhall.txt',a.dump(O))end
local B5=E.die
function E.die()B5();pcall(BG)end
local function xz(f,c,b1)if f=='days'then return b1 elseif f=='mayor'then return c.mayor and 1 or 0 elseif f=='cash'then return c.cash
elseif f=='money'then return c.cash+c.bank elseif f=='seen'then return bW(c.seen)elseif f=='kids'or f=='grown'then
b1=0
for C,o in ipairs(a.st.fam and a.st.fam.kids or{})do if f=='kids'or a.st.day-o.b>=18*336 then b1=b1+1 end end
return b1
elseif f=='skill'then return c.skill elseif f=='edu'then return c.edu elseif f=='tier'then return c.mayor and 4 or c.job and c.job.tier or 0
elseif f=='fame'then return ss(c)elseif f=='home'then return c.home and c.home.own and 1 or 0 end
return E.age()end
local function wc(H)local c=W();return not H.dk and not c.dead and a.st.day-c.day0<=90 and#H.heads==0 end
local function B1(H,c)local v=ak:get(22)[H.dk]
local f,b1,di=v[1],a.st.day-H.dd,v[6]or 0
if f=='pure'and c.jail or f=='home'and c.town~=H.dc or f=='free'and c.job then return false end
if xz(v[4],c,b1)>=(f=='road'and H.dn or v[5])then return true end
if di<0 and b1>-di or di>0 and E.age()>=di then return false end
end
local function B2(k)local q,c,H=a.st,W(),c5()if not wc(H)then return end
H.dk,H.dd,H.dc,H.dn=k,q.day,c.town,L(12,N(3,#q.towns-1))local v=ak:get(22)[k]if k==1 then
a.pay('hero',{c.town,'folk'},c.cash,'gift');a.pay('bank',{c.town,'folk'},c.bank,'gift')
end
bc({'2Bn','2Bn'},v[2],{cl(v[3][1]),cl(v[3][2])})a.save()end
ar.dares=function()local H,q,Q=c5(),af().stars,ak:get(22)local cn,m=wc(H),Q[H.dk]local e={{'h',d(-8946)},{'s',d(-8947)..bW(q)..d(-1321)..#Q},
{'t',m and(H.ds==2 and d(-8948)or H.ds==1 and d(-8949)or d(-8950))..G(m[2])..'. '..cl(G(m[3]))or cn and d(-8951)
or d(-8952)}}for k,v in ipairs(Q)do
local ai,bF=G(v[2]),cl(G(v[3]))e[#e+1]=jh(ai,bF,cn and gq(ai..'?',bF,d(-8953),B2,k),q[v[1]]and true or false)
end
return e
end
local function rC(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function wK(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local function rB(z)for C,i in ipairs(ak:get(23))do if i[1]==z then return i end end end
local function rA(i,H,c)return not(i[1]=='clean'and H.dirty)and L(100,xz(i[5],c)*100//i[6])or 0 end
local function Bm(i)local H=c5()if#H.al>=3 or W().dead then return end
if rA(i,H,W())>=100 then a.note(d(-8954));return end
H.al[#H.al+1]=i[1]bc({'2Bx','2Bx'},i[2],rC(i))a.save()end
ar.aims=function()local H,c=c5(),W()local e,cp={{'h',d(-8956)},{'s',d(-8957)..#H.al..d(-7627)}},{}
for C,z in ipairs(H.al)do
local i,v=rB(z),H.ad[z]cp[z]=true
e[#e+1]={'s',G(i[2])..': '..G(rC(i))..' '..wK(i)}local y=rA(i,H,c)e[#e+1]={'bar',v and d(-8958)..v or'',v and 100 or y,v and''or i[1]=='clean'and H.dirty and d(-8959)or y..'%'}
end
if#H.al>=3 or c.dead then
e[#e+1]={'t',d(-8960)}
return e
end
e[#e+1]={'t',d(-8961)..(3-#H.al)..d(-8962)}for C,i in ipairs(ak:get(23))do
if not cp[i[1]]then
local ai,bF=G(i[2]),G(rC(i))
e[#e+1]=jh(ai..' · '..wK(i),bF,gq(ai..'?',bF..d(-8963),d(-5261),Bm,i))end
end
return e
end
ar.obit=function()local q=a.st
local c=q and q.hero
local v=c and c.dead
if not v then return{}end
return{{'img',684,function(u,C,n)local H,vd=c5(),a.Ties
local D,b,cU,j=ak:get(23+(H.k0 or 7)),q.towns[v.town],q.y0+v.day//336,v.sc or 1
s.mid(0,480,n,d(-8964),28,true)u:line(10,n+36,470,n+36);u:line(10,n+39,470,n+39);u:line(10,n+65,470,n+65);u:line(10,n+572,470,n+572)
s.mid(0,480,n+43,w.name(b)..' · '..cU..d(-8965),16)local m=G(D[(cU+v.age)%2+1])s.mid(0,480,n+74,m,s.width(m,26)<=440 and 26 or 20,true)local bu=n+114
u:rect(14,bu,152,166);u:rect(17,bu+3,146,160)a.Face.hero(u,20,bu+5,1.38)
s.bold(180,bu,cM(E.name(),22,284),22)s.text(180,bu+30,(cU-v.age)..' — '..cU,19)kH(so(v.cause,w.pair(b),ti(b),v.age)..'.',180,bu+58,284,18,3)s.text(180,bu+134,d(-8966)..(v.came or 1)..d(-8967),18)
bu=kH(G(D[3]),16,bu+176,448,18,3)+4
local ae,i,e=pcall(vd and vd.words)if not(ae and type(i)=='table')then
for C,g in ipairs(c.pp)do if not g.kin and not g.mate and g.rel>=60 and(not e or g.rel>e.rel)then e=g end end
i=e and d(-8968).._.name(e)..'.'
e=nil
end
for C,p in ipairs(type(i)=='table'and type(i[1])=='table'and i or{i,e})do bu=kH(G(p),16,bu,448,18,3)+4 end
for C,t in ipairs(kD(4))do
if bu<n+500 then s.bold(16,bu,t[1]..'',16);bu=kH(a.L(t[2],t[3]),74,bu,390,16,2)+3 end
end
local az,hW={},0
for C,g in ipairs(c.pp)do hW=hW+(g.lent or 0)end
if hW>0 then az[1]=d(-8969)..a.money(hW)end
for C,a5 in ipairs(lX.left)do az[#az+1]=a5()end
if az[1]and bu<n+520 then kH(d(-8970)..table.concat(az,', ')..'.',16,bu+2,448,17,2)end
s.bold(16,n+582,cM(qR(j),20,350),20);s.bold(376,n+578,j..'/100',28)
for k=0,4 do fH(u,34+k*40,n+636,15,j>=10+k*18)end
if H.dk then s.text(230,n+626,cM(G(ak:get(22)[H.dk][2])..(H.ds==2 and d(-8971)or d(-8972)),17,236),17)end
end}}end
local mV=2
local function pY(b5)return function()mV,s.page=b5,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
local nz=ar.dead
ar.dead=function()local q=a.st
local c=q and q.hero
local ay=nz()local v=c and c.dead
if not v then return ay end
local b,cU=q.towns[v.town],q.y0+v.day//336
local e={{'h',d(-988)},{'h',E.name()},{'t',(cU-v.age)..' — '..cU..'. '..so(v.cause,w.pair(b),ti(b),v.age)..'.'},
{'t',d(-8973)..a.money(c.cash+c.bank)..'.'},{'gap',8}}e[#e+1]={'b',d(-8974),dc('mortality')}for k=1,#ay-1 do if ay[k][1]=='b'then e[#e+1]=ay[k]end end
e[#e+1]={'g',{d(-8975),dc('obit')},{d(-8976),pY(2)},
{d(-8977),function()s.home('start');s.go('creator')end},{d(-8978),function()s.home('start')end}}return e
end
local function br(t)return V(W().cash//1000*t[2],t[3]*P,t[4]*P)end
local function aM(y,i,u)return(G(y):gsub('{([nmg])}',function(f)if f=='n'then return G(i.n)elseif f=='g'then return u or''end
return i.w and G(i.w)or i.sr and d(-8979)or a.money(i.v or 0)end):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1'))
end
local function an(t,i)local c,H,A=W(),c5(),t.m
a.Self.apply(t,{as={st='_',m='_',cash='_'},why='ill',floor=12})H.hon=V(H.hon+(t.hon or 0),-100,100)H.relic=t.relic or H.relic
if t.st then c.stats=c.stats or{4,4,4,4,4,4};c.stats[t.st]=c.stats[t.st]+1 end
if t.will then H.will={k=t.will,n=t.will=='rich'and i.v or 50,by=a.year()+10}end
if not A then return end
local f=A[1]local j=f=='g'and(A[2]+a.rnd(A[3]))*P or f=='v'and i.v or br(A)if f=='f'and c.cash<j then return end
if f=='l'or f=='f'then
j=L(j,c.cash)a.pay('hero',{c.town,'folk'},j,'legacy')
else a.pay('world','hero',j,'legacy')end
return a.money(j)end
local function rZ(i,D)local c=W()if D.pay then
if c.cash<i.v then a.note(a.F(d(-256),a.money(i.v)));return false end
a.pay('hero',{c.town,'biz'},i.v,'legacy')
end
local l=D.try and(a.rnd(100)<=V(D.try[2]+(c.stats and c.stats[D.try[1]]or 4)*6,8,93)and D.ok or D.no)or D.luck and(a.rnd(100)<=D.luck and D.ok or D.no)or D
local u=an(D,i)if l~=D then u=an(l,i)or u end
return aM(l.x,i,u)end
local iL='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local oP=setmetatable({t=function(i)return aM(ak:get(i.i).t,i)end,x=function(i)return aM(ak:get(i.i).x,i)end},{__index=function(C,f)local i=f=='o'and a.st.scenes[1].a
local D={}for k,p in ipairs(i and ak:get(i.i).o or D)do D[k]={function()return aM(p.l,i)end,function()return rZ(i,p)end}end
return i and D
end})for z in iL:gmatch('%S+')do am.def(z,oP)end
local function aK(z,i)i.i=31+#iL:sub(1,iL:find(z,1,true)):gsub('%S+','')return am.push(z,i)end
local A2={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local function BQ(H,c)local q=a.st
local Y,n,x=q.day,a.year(),H.heads[#H.heads]if c.jail and H.will then H.will.bad=true end
if c.jail or c.army or am.waiting()>0 then return end
local i,r,z=x and{n=x.n,f=x.f},H.will,nil
if not x then
elseif H.due and Y>=H.due then
local j=c.cash//P*3
local m=j>=100000 and 10000 or j>=10000 and 1000 or 100
i.v=N(2000,L(1000000,(j+m//2)//m*m))*P
if aK('dy_will',i)then H.due=nil end
return
elseif H.r2 and Y>=H.r2 then if aK('dy_relic',i)then H.r2=nil end return
elseif r and(r.k=='rich'and c.cash+c.bank>=r.n or r.k=='fame'and(c.fame and c.fame[c.town]or 0)>=r.n or r.k=='pure'and not r.bad and n>=r.by)then
if aK('dy_done',i)then H.will=nil;bc({'2CK','2CK'})end
return
elseif r and(r.bad or n>r.by)then if aK('dy_fail',i)then H.will=nil end return end
if Y-c.day0<150 or a.hash(q.seed,Y,93)%6>0 then return end
local F={}
if x and Y-(H.fd or-999)>500 then
for f in('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+')do if not H.used[f]then F[#F+1]=f end end
end
if F[1]then
z=F[a.rnd(#F)]i.v=br({0,30,12,2500})if z=='dy_cousin'or z=='dy_rumble'then
local l=a.rnd(384)
i.f,i.n=l%2==0,n2({sex=l%2+1,n=l%12+1,s=l//12%16+1})end
if aK(z,i)then H.fd,H.used[z]=Y,1 end
return
end
if Y-(H.wd or-999)<=420 then return end
for k,t in ipairs(H.tr or{})do
if(H.used['t'..k]or 0)<2 then
for f in(n<t.b and'wo_seer'or n<t.d and''or A2[t.k]..(n-t.d<55 and n-t.d>=3 and'wo_old 'or'')..'wo_ghost'):gmatch('%S+')do
if not H.used[f]and(f~='wo_work'or t.w)then F[#F+1]=f;F[#F+1]=k end
end
end
end
if not F[1]then return end
local l=a.rnd(#F//2)*2
z,l=F[l-1],F[l]local t=H.tr[l]if aK(z,{n=t.n,f=t.f,v=z=='wo_chest'and(90+a.rnd(200))*P or br({0,20,6,300}),w=z=='wo_work'and t.w or nil,sr=z=='wo_seer'or nil})then
H.wd,H.used[z],H.used['t'..l]=Y,1,(H.used['t'..l]or 0)+1
bc({'2CL','2CL'},t.n)end
end
a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
local H=c5()local A=H.m
A.top,A.fame,A.cell,A.mayor=N(A.top or 0,c.cash+c.bank),N(A.fame or 0,ss(c)),(A.cell or 0)+(c.jail and 1 or 0),A.mayor or c.mayor and true
H.dirty=H.dirty or c.jail and true
local l=H.dk and not H.ds and B1(H,c)if l or l==false and not H.ds then
local v,m=ak:get(22)[H.dk],af().stars
H.ds=l and 2 or 1
if l then
m[v[1]]=(m[v[1]]or 0)+1
mA()a.Self.fame(c.town,8)bc({'2CM','2CM'},v[2])
end
a.note(l and d(-8983)..G(v[2])..d(-8984)or d(-8985)..'. '..G(v[2])..d(-8986))
end
for C,z in ipairs(H.al)do
local i=not H.ad[z]and rB(z)if i and rA(i,H,c)>=100 then
H.ad[z]=a.year()bc({'2CR','2CR'},i[2],E.STATS[i[4]][1])
end
end
BQ(H,c)end)local sM
a.on('begin',function()local q=a.st
local c=q and q.hero
if not c then return end
local H,O,f=c5(),pI(),af()H.tr={}for B=1,L(4,#O)do
local t=O[a.hash(q.seed,q.day,B)%#O+1]local iW=G(t.n)==G(n2(c))for C,p in ipairs(H.tr)do iW=iW or p.n==t.n end
if not iW then H.tr[#H.tr+1]={n=t.n,f=t.f,b=t.b,d=t.d,k=t.k,w=t.w}end
end
if sM then return end
for k=#f.worlds,1,-1 do if f.worlds[k].seed==q.seed or k<#f.worlds-6 then table.remove(f.worlds,k)end end
f.worlds[#f.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=w.pair(q.towns[1])}
mA()end)local Do=J.make
function J.make(cc,cU,fV)local r=lX.world
lX.world=nil
local jX=r and r.y0==cU and r.nn==fV
if jX then J.size(r.sz)end
return Do(jX and r.seed or cc,cU,fV)end
local Bb={14,16,8,-18,8,0,3}local fm=a.Family
local bm=fm and fm.continueAs
if bm then function fm.continueAs(k)local q=a.st
local ay=q.hero
local v=ay.dead
sM=true
local l=bm(k)sM=nil
if not(l and v)then return l end
local H,c=c5(),W()local cU,f=q.y0+v.day//336,H.k0 or 7
H.heads[#H.heads+1]={n=n2(ay),f=ay.sex==2,b=cU-v.age,d=cU,age=L(70,v.age),look=ay.look,k=f,w=H.m.opus}
if#H.heads>8 then table.remove(H.heads,1)end
H.hon=V(H.hon+Bb[f],-100,100)a.Self.fame(c.town,H.hon//4)c.stats=c.stats or{4,4,4,4,4,4}if H.hon>=50 or H.hon<=-50 then c.stats[H.hon>0 and 5 or 1]=L(10,c.stats[H.hon>0 and 5 or 1]+1)end
for C,z in ipairs(H.al)do
local i=H.ad[z]and rB(z)if i then
c.stats[i[4]]=L(10,c.stats[i[4]]+1)bc({'2CS','2CS'},E.STATS[i[4]][1],i[2])end
end
H.m,H.will,H.k0,H.al,H.ad,H.dirty,H.dk,H.ds,H.due,H.r2={},nil,nil,{},{},nil,nil,nil,q.day+5,q.day+60
a.save()return true
end end
ar.clan=function()local H=c5()local l,r,mw=H.relic,H.will,H.hon
local e={{'h',d(-8989)..E.name():match('%S+$')},{'s',d(-3640)..#H.heads+1},{'bar',d(-8990),(mw+100)//2,mw..''}}
if l then
e[4]={'s',d(-8991)..(l=='watch'and d(-8992)or l=='ring'and d(-8993)or d(-8994))}end
if r then
e[#e+1]={'t',(r.k=='rich'and d(-8995)..a.money(r.n)or r.k=='fame'and d(-8996)
or d(-8997))..d(-8998)..r.by..d(-8999)}end
e[#e+1]={'b',d(-9000),dc('legacy')}for k=#H.heads,1,-1 do
local p=H.heads[k]
e[#e+1]={'img',120,function(u,h,n,hB)s.round(h,n,hB,112)u:rect(h+8,n+6,92,100)a.Face.who(u,h+10,n+8,0.8,p)s.bold(h+114,n+10,cM(G(p.n),20,hB-122),20)s.text(h+114,n+38,cM(p.b..' — '..p.d..' · '..G(ak:get(23+p.k)[4]),18,hB-122),18)if p.w then kH('«'..G(p.w)..'»',h+114,n+64,hB-124,16,2)end
end}end
return e
end
local function qC(i)local k,o,f=i[2],ctx.storage,af()local x='sim'..k..'.txt'local ay=f.slots[k]local jd=ay and ay.alt
if i[1]==1 then
local jB=ay and not jd or nil
if not(a.save()and a.writeFile(jB and x..'b'or x,a.saved()))then
a.note(d(-9001));return
end
local pu=p2()pu.alt=jB
f.slots[k]=pu
if not mA()then
f.slots[k]=ay
a.note(d(-9002));return
end
a.note(d(-9003)..k..'.')return
elseif i[1]==2 then
if k==0 then a.forget()else pcall(o.remove,o,x);pcall(o.remove,o,x..'b')end
f.slots[k]=nil
else
local ae,m=pcall(o.read,o,jd and x..'b'or x)if not(k>0 and ae and a.restore(m)or k==0 and a.load())then
a.note(d(-9004))
return
end
f.slots[0]=p2()s.home(W().dead and'dead'or'hero')end
if not mA()then a.note(d(-9002))end
end
local function bw(i)return function()qC(i)end end
ar.slots=function()local Fc=af().slots
local c=a.st and a.st.hero
local cA=c and not c.dead
local e={{'h',d(-9005)}}for k=0,5 do
local m=k==0 and cA and p2()or Fc[k]local bF,u=m and G(m.n)..', '..B3(m),{'g'}e[#e+1]={'s',(k==0 and d(-9006)or d(-9007)..k)..': '..(m and bF..' · '..G(m.c)..' · '..a.money(m.cash)or d(-9008))}
if m and not(k==0 and cA)then
u[2]={d(-9009),gq(d(-9010)..k..'?',d(-9011),d(-9009),qC,{0,k})}
end
if cA and k>0 then
u[#u+1]={d(-9012),m and gq(d(-9013)..k..'?',bF..d(-9014),d(-9015),qC,{1,k})or bw({1,k})}end
if m and(k>0 or not cA)then
u[#u+1]={d(-9016),gq(d(-9017),bF..d(-9018),d(-9016),qC,{2,k})}end
if u[2]then e[#e+1]=u end
end
return e
end
a.on('saved',function()
local q=a.st
local A=af().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
cq.slots[0]=p2()mA()end
end)a.on('forgot',function()af().slots[0]=nil
mA()end)local function xo(t)return so(t.ca,t.c,t.l,t.a)end
local function FQ(t)
local U=a.Create
lX.world,U.year,U.nations,U.code=t,t.y0,t.nn,''s.home('start');s.go('creator')end
ar.roster=function()local Q=mV==1 and af().worlds or pI()local e={{'h',d(-9019)},s.tabs({d(-9020),d(-9021)},mV,function(f)pY(f)()end)}
if not Q[1]then
e[3]={'t',mV==1 and d(-9022)or d(-9023)}end
for k=#Q,1,-1 do
local t=Q[k]local m=mV==1 and d(-9024)..t.nn..' · #'..t.seed or xo(t)
e[#e+1]=mV==1 and jh(G(t.n)..'  ·  '..t.y0,m,gq(G(t.n)..'?',m,d(-9025),FQ,t))or jh(G(t.n)..' ('..t.b..' — '..t.d..')',m,dc('bio',k))end
return e
end
ar.bio=function(k)local t=pI()[k]if not t then return{{'h',d(-9026)}}end
local e={{'h',d(-9027)},{'t',G(t.n)..' ('..t.b..' — '..t.d..'), '..G(ak:get(23+t.k)[4])..'. '..xo(t)..'.'},{'t',qR(t.sc)..': '..t.sc..'/100.'},{'t',t.w and'«'..G(t.w)..'»'or''}}for C,A in ipairs(t.x)do local m=a.L(A[2],A[3]);if m~=''then e[#e+1]={'s',A[1]..' · '..m}end end
return e
end
local function Fl(f,c)local j=0
for C,g in ipairs(c.pp)do if g.mate then j=9 elseif not g.kin then j=j+1 end end
return({c.home,c.job or c.mayor,c.shifts>=6,c.cash+c.bank>=50*P,c.edu>=2 or c.learnt>0,j>=2,j>=9 or#c5().al>=3 or c.home and c.home.own})[f]
end
local function eQ(j)return function()s.stack[#s.stack][2]=j;s.page=1 end end
ar.help=function(f)local Q=ak:get(21)if not f then
return{{'h',d(-9028)},{'img',560,function(C,h,n,r)local bh=(r-8)//2
for k,v in ipairs(Q)do
local a3,a4=h+(k-1)%2*(bh+8),n+(k-1)//2*56
s.round(a3,a4,bh,50);s.foot(a3,a4,bh,50)s.bold(a3+8,a4+3,cM(G(v[1]),17,bh-14),17)s.text(a3+8,a4+27,cM(G(v[2]),14,bh-14),14)s.hit(a3,a4,bh,50,eQ(k))end
end}}end
local e,c={{'h',G(Q[f][1])}},a.st and a.st.hero
local cA,kT=c and not c.dead,0
for k,m in ipairs(ak:get(f))do
if f>1 then e[#e+1]={'t',cl(G(m))};e[#e+1]={'gap',8}else
local bJ=cA and Fl(k,c)e[#e+1]={'img',30,function(u,h,n)u:rect(h,n+2,20,20)if bJ then s.fill(h+4,n+6,12,12)end
s.bold(h+32,n,cl(G(m[1])),20)end}if not bJ and kT<4 then e[#e+1]={'s',cl(G(m[2]))}end
if not bJ then kT=kT+1 end
end
end
e[#e+1]={'g',{d(-9029),eQ(nil)},{d(-9030),eQ(f%#Q+1)}}return e
end
ar.menu=function()local q=a.st
local cA=q and q.hero and not q.hero.dead
return{{'h',d(-9031)},{'b',d(-9005),dc('slots')},
{'b',d(-9032),pY(1)},{'b',d(-9028),dc('help')},{'b',d(-9033),function()a.setLang(not a.ru)end},{'b',d(-784),dc('log')},
{'b',d(-9034),dc('creator')},{'b',d(-9035),function()if not cA or a.save()then s.home('start')end end},{'b',d(-9036),function()if cA and not a.save()then return end
a.note(d(-9037))
pcall(ctx.quit,ctx)end},{'s','Life17 '..a.ver..(q and d(-9038)..q.seed or'')..' · '..a.memKB()..' KB'}}end
local Fh=ar.start
ar.start=function()local e=Fh()table.insert(e,{'g',{d(-9005),dc('slots')},{d(-9019),pY(2)},
{d(-9028),dc('help')},{a.ru and'English'or'Русский',function()a.setLang(not a.ru)end},{d(-9039),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-9037));pcall(ctx.quit,ctx)end}})
return e
end
local j=#s.dealsMore
s.dealsMore[j+1]={{'2By','2By'},'aims'}s.dealsMore[j+2]={{'2Bo','2Bo'},'dares'}s.dealsMore[j+3]={{'2DG','2DG'},'clan'}end
do
local a=Sim
local d,s,E,w,_,am,J,ah=a.L,a.U,a.Hero,a.Town,a.People,a.Scene,a.W,a.rnd
local V,L,N,G=a.clamp,math.min,math.max,a.T
local function W()return a.st.hero end
local function Y()return a.st.day end
local ak=a.data(1432,76,76,nil)local function c5()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+ah(120)}};q.dr=H end
return H
end
local function bc(k,b)local g=ak:get(76)[k];a.Press.note('life',{g[1],g[2]},0,{b[1],b[2]})end
local function aM(y,i,m)
local gJ=G(y)if gJ:find('{',1,true)then
local k,o,A=(i.f and 12 or 0)+(i.n or 1),ak:get(75),i.m
A=type(A)=='number'and a.money(A)or G(A)or''gJ=gJ:gsub('{(%a)}',{n=i.n and _.name(i)or'',g=o[1][k],v=o[2][k],m=A,s=a.money(m or i.v or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return(gJ:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
local function fY(k,aH)return ah(100)<=(k>0 and V(aH+(E.q(k)+5)*6,8,92)or aH)end
local function br(dw,d4,ax)return N(d4*40,L(W().cash//100*dw,ax*40))end
local function bx(x)return{f=x,n=ah(12),s=ah(16),age=N(18,E.age()+ah(21)-9)}end
local function ek(i,zm,h0,xj)local b=a.st.towns[zm]local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=zm,rel=h0,met=Y(),last=Y(),lent=0,home=0,work=0,dr={xj[1],xj[2]}}
local j,A=0,0
for k=1,#b.plots do
if w.isOpen(b,k)then
local f=w.at(b,k)if f.cap>0 then j=j+1;if ah(j)==1 then g.home=k end end
if f.jobs>0 then A=A+1;if ah(A)==1 then g.work=k end end
end
end
if _.add(g,true)then return _.name(g)end
end
local function g8(r)return N(a.Body.craft(r.c[1]),a.Body.craft(r.c[2])*8//10)end
local function aX(v)return V(28+(E.q(ak:get(v.k).b[2])+5)*6,10,90)end
local aK,aD
local function an(t,i,M)if not t then return''end
local c,H,F=W(),c5(),{}local v,D,h=H.d,H.o,H.z
local m=t.gain==1 and(i.v or 0)or t.gain and(t.gain[1]+ah(t.gain[2])*100)*40 or 0
local o=t.cost and L(c.cash,t.cost>1 and t.cost*40 or i.v or 0)or t.part and L(c.cash,br(10,5,3000))or 0
if o>0 then a.pay('hero',t.part and'world'or{c.town,'folk'},o,'dream')end
if m>0 then a.pay(a.st.towns[c.town].folk<m and'world'or{c.town,'folk'},'hero',m,'dream')end
a.Self.apply(t,{as={satiety='food',gain='_',cost='_',part='_',q='_',cash='_',fund='_'},floor=8})F[1]=t.x and aM(t.x,i,m)o=t.fund and v and t.fund*40
if o then
if o<0 then o=-L(v.fund,-o);if o<0 then a.pay('world',{v.home,'folk'},-o,'dream')end end
v.fund=v.fund+o
if o~=0 then F[#F+1]=(o>0 and'+'or'-')..a.money(math.abs(o))..d(-9595)end
end
o=t.fame
if o then F[#F+1]=d(-9596)..(o>0 and'+'or'')..o..'.'end
o=t.q
if o and M==1 then
D.q=V(D.q+o,0,100)F[#F+1]=o>0 and d(-9597)or o<0 and d(-9598)or nil
elseif o and M==2 then
h.q=V(h.q+o,0,100)if o>0 then F[#F+1]=d(-9599)end
elseif o and v then v.q=V(v.q+o,0,100)end
if t.dust and v then v.pr,v.since=L(100,v.pr+t.dust),Y()end
D.pr,h.fin=t.pr or D.pr,t.fin or h.fin
if t.kin then
local ai=ek(i,c.town,t.rel,t.kin)if ai then F[#F+1]=a.F(d(-8564),ai)end
end
o=t.finish
if o then
local r=ak:get(42+D.k)local p=D.q+ah(17)-9
local x=p>=80 and 3 or p>=48 and 2 or 1
local ca,a8=({4,18,40})[x],J.natOf(E.town())
D.fin,D.turn=x,nil
for C,b in ipairs(a.st.towns)do
if J.natOf(b)==a8 then a.Self.fame(b.id,o==2 and ca//4 or b.id==c.town and ca or ca//2)end
end
D.inc,D.left=(({1,10,35})[x]+g8(r)//8*x)*40,({40,250,700})[x]E.fx({mood=({-8,15,35})[x]})if x>=2 then a.End.mark('opus',{r.t[1],r.t[2]})end
bc(4-x,r.t)F[#F+1]=G(r.r[x])..(o==2 and d(-9600)or'')end
return table.concat(F,' ')end
local id={}for k=1,3 do
id[k]={function(i)return aM(ak:get(i.key).o[k][1],i)end,function(i)
local D,H=ak:get(i.key).o[k],c5()local l,v=D[2],H.d
if l then
if not v or v.st then return''end
local ae=l[1]==0 or fY(l[1],l[2])v.q=V(v.q+(ae and l[3]or l[4]),0,100)l=an(ae and l[5]or l[6],i)return aM((ae or not D[4])and D[3]or D[4],i)..(l~=''and' '..l or'')..' '..aD(12)
end
l=D.c
l=an((not l or fY(l[1],l[2])and(not l[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return l end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(l)return false
end}end
local oH={o=id,who=function(i)return i.n and i end,
t=function(i)return G(i.g and ak:get(37).t[i.g]or ak:get(i.key).t)end,x=function(i)return aM(i.g and ak:get(30+i.id)[i.g]or ak:get(i.key).x,i)end}am.def('dr3',oH)am.def('dr2',setmetatable({o={id[1],id[2]}},{__index=oH}))function aK(I,i)i.key=I;return am.push('dr'..#ak:get(I).o,i)end
local function v5(v)local F,fy,c,f5={},true,W(),ak:get(42)for C,o in ipairs(ak:get(v.k).ch[v.ch][3])do
local f,j,y,aL=o[1],o[2],0,nil
if f=='fund'then y,j=v.fund,j*40
elseif f=='fame'then aL=v.home;y=N(0,c.fame and c.fame[aL]or 0)elseif f=='pals'then for C,g in ipairs(c.pp)do if not g.kin and(g.rel or 0)>=35 then y=y+1 end end
elseif f=='craft'then for C,p in pairs(c.crafts or{})do y=N(y,p//100)end
elseif f=='fight'then y=a.Body.craft(24)elseif f=='wins'then y=a.st.mil and a.st.mil.rw or 0
elseif f=='seen'then
for C in pairs(c.seen)do y=y+1 end
j=L(j,N(2,#a.st.towns*j//18))elseif f=='fit'then y=c.health
elseif f=='days'then y=L(j,Y()-v.since)else aL=f=='here'and v.c or v.home;y=c.town==aL and not a.st.way and 1 or 0 end
F[#F+1]={G(f5[f])..(aL and w.name(a.st.towns[aL])or''),y,j,f=='fund'}if y<j then fy=false end
end
return F,fy
end
function aD(cm,h,n)
local H,c,bw,q=c5(),W(),Y(),a.st
local v,D,m=H.d,H.o,H.z
local aF=not n and(cm==4 and h*60+60 or cm==11 and 240-h*60)if aF and(c.jail or c.army or q.way)then return d(-8609)end
if aF and q.min+aF>a.DAY then return d(-466)end
if v and v.st then v=nil end
local r=v and ak:get(v.k)if cm==1 then
if H.d then return end
H.d={k=h,ch=1,pr=0,fund=0,q=50,p=bx(h~=2 and ah(2)==1),home=c.town,c=c.town,since=bw,rest=0,did=-99}if h==2 then aD(15)end
bc(4,ak:get(h).t)elseif cm==2 and v then
if v.fund>0 then a.pay('world','hero',v.fund,'dream')end
E.fx({mood=-10})bc(5,r.t)H.d,H.free=nil,bw+336
elseif cm==3 and v then
h=L(h,c.cash)if h<=0 then return d(-9601)end
a.pay('hero','world',h,'dream')v.fund=v.fund+h
elseif cm==4 and v and bw>=v.rest and bw-v.did>=10 and v.pr<100 then
local t=h*8+2
if c.energy<t+6 then return d(-1447)end
q.min,v.did=q.min+(aF or 0),bw
E.fx({energy=-t})if h==1 then v.pr=L(100,v.pr+12);return d(-9602)end
if ah(100)<=aX(v)then v.pr=L(100,v.pr+30);v.q=L(100,v.q+1);return d(-9603)end
v.pr=N(0,v.pr-4)E.fx({mood=-6})return d(-9604)elseif cm==5 and v and v.pr>=100 and bw>=v.rest and am.waiting()==0 and select(2,v5(v))then
local g=v.p
v.need=0
for C,o in ipairs(r.ch[v.ch][3])do if o[1]=='fund'then v.need=o[2]*40 end end
if aK(2+v.k*4+v.ch,{f=g.f,n=g.n,s=g.s,age=g.age,c=v.k==2 and v.c or v.home})and h then s.go('scene')end
elseif cm==14 then s.go(h,n)elseif cm==15 then
local Q,a8={},J.natOf(q.towns[v.c])for C,b in ipairs(q.towns)do if b.id~=v.c and J.natOf(b)==a8 and not(q.tl and q.tl[b.id]or{}).gone then Q[#Q+1]=b.id end end
if Q[1]then v.c=Q[ah(#Q)]end
elseif cm==16 then
r=ak:get(42+D.k)local ax=42+g8(r)*45//100
D.did,D.pr=bw,D.pr+h
if n<0 or D.q<ax then D.q=V(D.q+(n<0 and n or L(n,ax-D.q)),0,100)end
a.Body.gain(r.c[1],60)if D.pr>=100 then D.pr,D.turn=100,bw+1 end
elseif cm==6 then H.past[#H.past+1]={H.d.k,H.d.st};H.d=nil
elseif cm==7 then H.o={inc=D.inc,left=D.left}elseif cm==8 then h.auto=not h.auto or nil
elseif cm==9 then
r=ak:get(42+h)if D.k and not D.fin or g8(r)<35 then return end
H.o={k=h,st=1,pr=0,q=38+g8(r)//8,inc=D.inc,left=D.left}
bc(6,r.t)elseif cm==11 and D.k and not D.fin and not D.turn and bw-(D.did or-99)>=7 then
r=ak:get(42+D.k)local j,p=br(2,6,400),D.q
if h==3 and c.cash<j then return a.F(d(-256),a.money(j))end
if h<3 and c.energy<20 then return d(-9605)end
q.min=q.min+aF
if h==3 then
a.pay('hero',{c.town,'folk'},j,'dream')D.did,D.q=bw,L(100,p+4)return(p>=70 and d(-9606)or p>=48 and d(-9607)
or d(-9608))..d(-9609)..D.q..'/100.'end
E.fx({energy=h==1 and-12 or-14})j=g8(r)if h==1 then
p=ah(100)<=35+j//2+(E.q(6)+5)*2
aD(16,5+j//34,p and 2 or 0)return p and d(-9610)or d(-9611)
end
p=ah(100)<=62-j//3
aD(16,10+j//25,p and-2 or 0)return p and d(-9612)or d(-9613)elseif cm==12 and v then
local dE=L(v.need or 0,v.fund)
if dE>0 then a.pay('world',{v.home,'biz'},dE,'dream')end
v.fund,v.need=v.fund-dE,nil
if v.ch>=4 then aD(13);return d(-9614)end
v.ch,v.pr,v.rest,v.since=v.ch+1,0,bw+(r.last and 200+ah(250)or 450+ah(600)),bw
if v.k==2 then aD(15)end
return d(-9615)..G(r.ch[v.ch][1])..d(-9616)elseif cm==13 and v then
local u,f,x,g=v.q>=75 and 3 or v.q>=42 and 2 or 1,v.k,c.fame or{},v.p
local b=a.st.towns[v.home]v.st,v.e,c.fame=u,bw,x
if v.fund>0 then a.pay('world','hero',v.fund,'dream');v.fund=0 end
bc(10-u,r.t)if u>1 then
if f~=2 and f~=4 then x[b.id]=(x[b.id]or 0)+(f==3 and 15 or 20)*(u-1)end
if f==3 and u==3 then an({gain=1},{v=24000})end
if f==2 then ek(g,v.c,45*(u-1),ak:get(76)[10])end
if f==4 and not(c.home and c.home.own and c.home.town==b.id)then
for k=1,#b.plots do
local d2,p=w.at(b,k)if d2 and d2.cap>0 and d2.cap<=8 and w.isOpen(b,k)and w.ownerOf(p)==0 then
a.st.outside=a.st.outside+w.numOf(p)b.plots[k]=w.setCond((p&~(255<<8))|2<<16,8)w.touch(b)c.home={town=b.id,plot=k,own=true}
break
end
end
end
end
aK(u==1 and 38 or 39,{f=g.f,n=g.n,s=g.s,age=g.age,g=u,id=f})end
end
a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
local H,bw=c5(),q.day
local v,D,h=H.d,H.o,H.z
if(D.left or 0)>0 then D.left=D.left-1;a.pay('world','hero',D.inc,'royalty')end
if c.jail or c.army or q.way then return end
if v and(v.st or 0)>1 then E.fx({mood=v.st==3 and 3 or 1})end
if v and v.st then v=nil end
local c1=am.waiting()==0
if not v then
if c1 and not H.d and not H.ask and E.age()>=17 and bw-c.day0>=60 then H.ask=true;aK(40,{})end
else
local r=ak:get(v.k)if v.auto and c.energy>=40 then aD(4,1,true)end
if r.last and E.age()>r.last then v.q,v.ch=N(0,v.q-40),4;aD(13)elseif bw-v.since>1680+(v.ch==1 and 336 or 0)then if c1 then aK(41,{m=r.t})end
else aD(5)end
end
if D.k and not D.fin then
local r=ak:get(42+D.k)
if D.auto and not D.turn and bw-(D.did or-99)>=7 and c.energy>=45 then E.fx({energy=-10});aD(16,4+g8(r)//40,ah(3)==1 and 1 or 0)end
if D.turn and bw>=D.turn and am.waiting()==0 then
local i,g={m=r.t,v=D.st==4 and br(50,250,20000)or br(5,15,1500)},bx(ah(2)==1)
if D.st==3 then i.f,i.n,i.s,i.age=g.f,g.n,g.s,g.age end
if aK(48+D.st,i)then
if D.st<5 then D.st,D.pr,D.turn=D.st+1,0,nil else D.turn=bw+200 end
end
end
end
if h.none or h.fin or am.waiting()>0 then return end
if not h.k then
if bw>=(h.w or 0)then
local f=ah(4)h.k,h.n,h.q,h.p,h.nx=f,0,0,bx(f==1 or f==3 and c.sex==2),bw+250+ah(300)
bc(11,ak:get(53+f).t)end
return
end
if h.n==4 then h.n=3 end
if bw>=h.nx then
local y,g=h.k==4 and(h.n>=3 and 900+ah(12)*100 or 10+ah(20))*40 or nil,h.p
if aK(55+h.k*4+L(h.n,3),{f=g.f,n=g.n,s=g.s,age=g.age,v=y,m=y})then h.n,h.nx=h.n+1,bw+420+ah(500)end
end
end)a.on('begin',function()local q=a.st
local H,c=q and q.dr,q and q.hero
if not H or not c or H.d0==c.day0 then return end
local v=H.d
if v and(v.st or v.k==2)then H.d,H.ask=nil,nil end
if H.d then H.d.did,H.d.since=-99,q.day end
H.d0,H.past,H.free=c.day0,{},nil
H.o={inc=H.o.inc,left=H.o.left}
H.z={none=ah(2)==1 or nil,w=q.day+500}end)if a.End then table.insert(a.End.left,function()local H=a.st.dr
if not H then return end
local az,v,D,h={},H.d,H.o,H.z
if v and not v.st then az[1]=a.F(d(-9617),G(ak:get(v.k).t))end
if D.k and not D.fin then az[#az+1]=a.F(d(-9618),G(ak:get(42+D.k).t))end
if h.k and not h.fin then az[#az+1]=a.F(d(-9619),G(ak:get(53+h.k).t))end
return az[1]and table.concat(az,', ')or nil
end)end
local function cF(cm,h,n)return function()local l=aD(cm,h,n);if type(l)=='string'and l~=''then a.note(l)end end end
local function vN(u,h,n,bm,m,iT)s.round(h,n+4,16,16,3)if bm then for f=0,1 do u:polyline({h+3,n+12+f,h+7,n+16+f,h+13,n+7+f})end end;(iT and s.bold or s.text)(h+26,n,m,19)end
local function g9(b,h,lU,cm,i)return s.screens.ask({b,h,lU,function()aD(cm,i)end})end
s.screens.dream=function(ct)local H,bw=c5(),Y()local v=H.d
if ct==0 then return g9(d(-9620),d(-9621),d(-9622),2)end
if ct then
local r=ak:get(ct)return g9(G(r.t)..'?',G(r.x)..d(-9623)..a.money(r.cost*40)..'.',d(-9624),1,ct)end
if not v then
local e={{'h',d(-9625)},{'s',d(-9626)},
{'t',d(-9627)}}if(H.free or 0)>bw then e[4]={'t',d(-9628)..H.free-bw..'.'};return e end
for f=1,6 do
local r,cp=ak:get(f),nil
for C,p in ipairs(H.past)do cp=cp or p[1]==f end
e[#e+1]={'b',G(r.t),cF(14,'dream',f),d(-9629)..a.money(r.cost*40),cp and d(-9630)or r.last and E.age()>r.last-8 and d(-9631)or nil}
e[#e+1]={'s',G(r.x)}end
return e
end
local r=ak:get(v.k)if v.st then
local bo=336-bw+v.e
return{{'h',G(r.t)},{'s',G(ak:get(37).t[v.st])},{'t',aM(ak:get(30+v.k)[v.st],v.p)},bo>0 and{'t',d(-9632)..bo..'.'}or{'b',d(-9633),cF(6)}}
end
local o,gs,fy=r.ch[v.ch],v5(v)local dP=10-bw+v.did
local e={{'h',G(r.t)},{'s',d(-1320)..v.ch..d(-9634)},{'h',G(o[1])},{'t',aM(o[2],v.p)},bw<v.rest and{'note',d(-9635)..v.rest-bw..d(-9636)}
or{'bar',d(-4982),v.pr},{'img',#gs*26+4,function(u,h,n)for k,p in ipairs(gs)do
local bl=n+(k-1)*26
vN(u,h,bl,p[2]>=p[3],p[1])s.text(h+296,bl,p[3]==1 and(p[2]>=1 and d(-9637)or d(-4269))or p[4]and a.money(p[2])..' / '..a.money(p[3])or p[2]..' / '..p[3],18)
end
end}}if bw<v.rest then
elseif v.pr>=100 then e[7]=fy and{'b',d(-9638),cF(5,1)}or{'t',d(-9639)}elseif dP>0 then e[7]={'s',d(-9640)..dP}
else
e[7]={'b',G(r.w),cF(4,1)}e[8]={'s',d(-9641)}e[9]={'b',G(r.b[1]),cF(4,2)}e[10]={'s',d(-9642)..G(ak:get(42).odds[(100-aX(v))//20+1])..d(-9643)}
end
e[#e+1]={'s',d(-9644)}e[#e+1]={'g',{a.money(400),cF(3,400)},{a.money(4000),cF(3,4000)},{a.money(40000),cF(3,40000)}}e[#e+1]={'b',v.auto and d(-9645)or d(-9646),cF(8,v)}
if v.k==2 and W().town~=v.c then e[#e+1]={'b',d(-1331),cF(14,'trip',v.c)}end
e[#e+1]={'b',d(-9647),cF(14,'dream',0)}return e
end
s.screens.opus=function(ct)local D=c5().o
if ct then local r=ak:get(42+ct);return g9(G(r.t)..'?',G(r.x),d(-9648),9,ct)end
local e={{'h',d(-9649)}}if not D.k then
e[2]={'s',d(-9650)}e[3]={'t',d(-9651)}
for k=1,6 do
local r=ak:get(42+k)local j=g8(r)local v2=G(r.cn[1])..d(-9652)..G(r.cn[2])..': '..j..' / 35'e[#e+1]={'b',G(r.t),cF(14,'opus',k),nil,j<35 and v2 or nil}e[#e+1]={'s',G(r.x)..(j<35 and''or' ('..v2..')')}end
return e
end
local r=ak:get(42+D.k)
local q,py,dP=D.st,D.fin,7-Y()+(D.did or-99)e[2],e[3]={'s',G(r.t)},{'t',G(r.x)}e[4]={'img',144,function(u,h,n)for k=1,5 do vN(u,h,n+(k-1)*28,py or k<q,G(r.s[k]),k==q and not py)end end}if py then
e[5]={'t',G(r.r[py])..((D.left or 0)>0 and d(-9653)..a.money(D.inc)..'.'or'')}
e[6]={'b',d(-9654),cF(7)}return e
end
e[5]={'bar',d(-4982),N(0,D.pr)}if D.turn then e[6]={'t',d(-9655)}elseif dP>0 then e[6]={'s',d(-9656)..dP}
else
e[6]={'b',d(-9657),cF(11,1)}e[7]={'s',d(-9658)}e[8]={'b',d(-9659),cF(11,2)}e[9]={'s',d(-9660)}
e[10]={'b',d(-9661),cF(11,3),a.money(br(2,6,400))}e[11]={'s',d(-9662)}end
e[#e+1]={'b',D.auto and d(-9645)or d(-9646),cF(8,D)}
return e
end
local fT=s.dealsMore
fT[#fT+1]={{'2M-','2M-'},'dream'}fT[#fT+1]={{'2N0','2N0'},'opus'}s.personMore[#s.personMore+1]=function(e,g)if g.dr then e[#e+1]={'s',a.cap(G(g.dr))}end end
end
do
local a=Sim
local d,s,E,w,am,_=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local ar,V,L,N=s.screens,a.clamp,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local function G(y)if type(y)=='table'then return d(y[1],y[2])end return y or''end
local function W()return a.st.hero end
local function ah(j)return a.rnd(j)end
local j9=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 '
local ak=a.data(1508,138,138,nil)local function dt(f)local k=j9:find(' '..f..' ',1,true);return k and ak:get(select(2,j9:sub(1,k):gsub('%S+',''))+1)end
local uJ='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local function sp(dy)local k=0
for l in uJ:gmatch('[^|]+')do
k=k+1
local t={l:match('^(%a+) (%d+) (%S+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+) (.*)$')}if k==dy or t[1]==dy then for f=2,9 do t[f]=math.tointeger(tonumber(t[f]))end;t.i=k;return t end
end
end
local bp,rY
local function gT()local n=a.st and a.year()or 1900
if n~=bp then bp,rY=n,sp(1);for k=2,9 do local t=sp(k);if n>=t[2]then rY=t end end end
return rY
end
local uv=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local Be=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function c5()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+ah(200),q.day-30 end
return H
end
local function aM(y,i,K)local m=G(y):gsub('%$(%d+)',function(j)return a.money(tonumber(j)*P)end)
if m:find('{',1,true)then
local ai=i.n and _.name(i)or''m=m:gsub('{([nvmstc])}',function(f)if f=='n'then return ai elseif f=='s'then return K or''elseif f=='c'then return w.name(E.town())elseif f=='v'then
local j=ai:match('^%S+')or''local h=j:match('^(.*)а$')
if not a.ru then return j elseif h then return h..((h:find('ж$')or h:find('ш$')or h:find('ч$')or h:find('щ$')or h:find('ц$'))and'ей'or'ой')end
h=j:match('^(.*)я$')if h then return h..'ей'end
h=j:match('^(.*)й$')or j:match('^(.*)ь$')return h and h..'ем'or j..'ом'elseif f=='t'then return G(dt('ea_'..(i.e or'net')).t)
elseif i.q then return G(dt('ask')[i.q])end
return tostring(i.m or'')end)m=m:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')end
return(m:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
local function br(g)return V(W().cash//100*g[1],g[2]*P,(g[3]or 60000)*P)end
local function iz()local o=a.st.civ;return o and o.of end
local function al(D,i)local X=D.back and iz()return D.p and br(D.p)or(D.pv or D.put and not c5().lend)and i.v or D.pn and D.pn*P or X and L(X.took,N(60*P,W().cash//10*4))end
local function vV()return a.Law and a.Law.case(a.W.natOf(E.town()))end
local function kh(kC)local l=ah(100000);return{n=l%12+1,s=l//12%16+1,f=not kC and l//192%2==1}end
local function m0(y)return(y>0 and'+'or'')..y end
local function dJ(x,i,l)local q,c,H=a.st,W(),c5()local b=E.town()local o=x.g and(x.g[1]+ah(x.g[2]))*P or(i.v or 0)*(x.gv or 0)//10+(x.gp and br(x.gp)or 0)
if o>0 then
local f=x.src or'folk'a.pay(f~='world'and b[f]>=o and{b.id,f}or'world','hero',o,'echo');l.m,l.s=l.m+o,a.money(o)end
local X=iz()o=L(c.cash,(x.burn or x.lose)and i.v or not x.put and al(x,i)or 0)if o>0 then
a.pay('hero',x.back and{X.c,'gov'}or x.burn and'world'or{b.id,x.to or'folk'},o,'echo');l.m,l.s=l.m-o,a.money(o)
if x.back then X.took,X.susp=X.took-o,N(0,X.susp-25)end
end
if x.heal then c.ill=nil end
local C,bY=a.Self.apply(x,{as={st='stats',mark='_',cash='_',case='_',raise='_',quit='_',food='_',stock='_',cond='_',trust='_'},why='ill'})for C,f in ipairs({'mood','health','energy'})do l[f]=(l[f]or 0)+(bY[f]or 0)end
if x.fame then l.fame=(l.fame or 0)+x.fame end
if x.raise and c.job then
local j=E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)*x.raise//100
c.job.plus=(c.job.plus or 0)+j
l.t[#l.t+1]=(j>=0 and d(-10602)or d(-10603))..a.money(j>=0 and j or-j)..d(-1538)
end
if x.doc then H.doc,H.dd={i.n,i.s,i.f},q.day+336 end
if x.pal and#c.pp<_.MAX()then
if not i.n then local p=kh();i.n,i.s,i.f=p.n,p.s,p.f end
local ab,fK=0,0
for k=1,#b.plots do
local f,g=w.at(b,k)if f and w.isOpen(b,k)then if ab==0 and f.cap>0 and w.numOf(g)>0 then ab=k elseif fK==0 and f.jobs>0 then fK=k end end
end
c.pp[#c.pp+1]={f=i.f,n=i.n,s=i.s,age=18+ah(30),town=b.id,rel=x.pal,met=q.day,last=q.day,lent=0,home=ab,work=fK}l.t[#l.t+1]=_.name(i)..d(-10604)end
local aw=vV()if x.case then a.Law.open(b.id,x.case[1],x.case[2]*P,x.case[3],14);l.t[#l.t+1]=d(-10605)end
if aw and x.cut then aw.days,aw.fine=N(3,aw.days*x.cut//100),aw.fine*x.cut//100 end
if x.clear then c.traits.record=nil end
if x.votes and q.civ and q.civ.camp then q.civ.camp.pts=q.civ.camp.pts+x.votes end
if x.susp and X then X.susp=L(100,X.susp+x.susp)end
if x.hard and not a.Body.has('hard')then a.Body.give('hard')end
if x.ec then H.due[#H.due+1]={k=x.ec2 and ah(2)==1 and x.ec2 or x.ec,d=q.day+x.ey*336+ah(650),n=i.n,s=i.s,f=i.f}end
if x.quit and c.job then E.lose(type(x.quit)=='table'and x.quit or{'2bk','2bk'})end
if x.pens then c.pens=N(c.pens or 0,x.pens*P);l.t[#l.t+1]=d(-10607)..a.money(c.pens)end
if x.write or x.rew then
H.w={k=x.write or H.w0 and H.w0.k or'pure',y=a.year()+20}if x.write then l.t[#l.t+1]=G(dt('le_write').w)end
end
if x.put then
local pE=not H.lend
if pE then
a.pay('hero',{b.id,'biz'},i.v,'echo');l.m=l.m-i.v
H.lend={v=i.v,d=q.day+185+ah(280),e=i.k:sub(4)}end
l.t[#l.t+1]=G(dt('put')[pE and 1 or 2])end
if x.mark then a.Press.note('life',{x.mark[1],x.mark[2]},0,l.s or'')end
if x.heist then H.he={k=x.heist,won=0,al=0,keep=100}end
local gW=H.he
if gW then
if x.won then gW.won=gW.won+1 end
if x.al then gW.al=gW.al+1 end
if x.keep then gW.keep=x.keep end
if x.loot then
local j=({7000,11000,17000,32000})[gW.k]*P*(40+20*gW.won)//100*gW.keep//100*x.loot//100
a.pay('world','hero',j,'loot');l.m,l.s=l.m+j,a.money(j)H.he=nil
end
if x.case then H.he=nil end
end
end
local function ej(x)local gW=c5().he;if x=='?'then return gW and(gW.al>0 and'he_run'or'he_split')end;if x=='#'then return gW and'he_'..({'train','casino','museum','mint'})[gW.k]..'1'end;return x end
local function fa(D,i)local c,ad,x=W(),{D},D
while x.try or x.luck or x.iff do
local f,ae=x.iff
if x.try then ae=a.Body.try(x.try[1],x.try[2])elseif x.luck then ae=ah(100)<=x.luck+E.q(6)*4
elseif f=='case'then ae=vV()elseif f=='rec'then ae=c.traits and c.traits.record
elseif f=='camp'then ae=a.st.civ and a.st.civ.camp
else ae=c.job end
x=ae and x.ok or x.no
ad[#ad+1]=x
end
local l={m=0,t={}}local eg
for C,p in ipairs(ad)do dJ(p,i,l);eg=p.nx and ej(p.nx)or eg end
if eg then local e=i.n and{n=i.n,s=i.s,f=i.f}or kh();e.k=eg;a.st.scenes[#a.st.scenes+1]={id='echo',a=e}end
local F,ol={},{}for C,p in ipairs(ad)do
for C,h in ipairs{p.x or'',p.y or''}do
if h~=''then F[#F+1]=aM(h,i,l.s);if G(h):find('{s}',1,true)then l.m=0 end end
end
end
for C,m in ipairs(l.t)do F[#F+1]=m end
if l.m~=0 then ol[1]=(l.m>0 and'+'or'-')..a.money(l.m>0 and l.m or-l.m)end
for f,j in('mood настроение health здоровье energy бодрость fame известность'):gmatch('(%a+) (%S+)')do
if l[f]and l[f]~=0 then ol[#ol+1]=(a.ru and j or f)..' '..m0(l[f])end
end
if ol[1]then F[#F+1]='('..table.concat(ol,', ')..')'end
local v=dt(i.k)a.news(i.n and{'{1}.','{1}.'}or{'{1}: {2}.','{1}: {2}.'},0,{v.t[1],v.t[2]},{(D[1][1]:gsub('[{<$].*','…')),(D[1][2]:gsub('[{<$].*','…'))})
return F[1]and table.concat(F,'\n')or d(-3338)end
am.def('echo',setmetatable({t=function(i)return aM(dt(i.k).t,i)end,x=function(i)return aM(dt(i.k).x,i)end},{__index=function(C,f)local p=f=='o'and a.st.scenes
local v=p and p[1]and dt(p[1].a.k or'')
if not v then return end
local F={}for k=1,#v.o do
F[k]={function(h)return aM(dt(h.k).o[k][1],h)end,function(h)return fa(dt(h.k).o[k],h)end,can=function(h)local j=al(dt(h.k).o[k],h)if j and W().cash<j then return a.F(d(-256),a.money(j))end
end}end
return F
end}))local function aK(f,i)i.k=f
if not am.push('echo',i)then return false end
c5().last=a.st.day
return true
end
a.on('decode',function(q)local H=q.ech
if H and H.sown then H.sown['ec_-']=nil end
local cg=H and H.due or{}for k=#cg,1,-1 do if cg[k].k=='ec_-'then table.remove(cg,k)end end
local p=q.scenes or{}for k=#p,1,-1 do
if p[k].id=='echo'and p[k].a.k=='ec_-'then table.remove(p,k)end
end
end)local tQ=ar.scene
ar.scene=function()local e=tQ()local p=a.st.scenes
local t=p and p[1]if not t or t.out or not am.defs[t.id]then return e end
local z,i=t.id,t.a
local I=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local ac=uv:find(' '..tostring(I)..'=',1,true)local r=ac and uv:match('=(%S+)',ac)local j=0
for B=1,r and#e or 0 do
local a5=e[B][1]=='b'and e[B][3]
if a5 then
j=j+1
local k=j
e[B][3]=function()a5()if W().dead or not(t.out or a.st.scenes[1]~=t)then return end
local o,H=0,c5()for m in r:gmatch('[^/]+')do
o=o+1
local n=m~='-'and tonumber(Be:match(' '..m..'(%d+)'))local f='ec_'..m
if o==k and n and not H.sown[f]and#H.due<24 then
local d4,eB,kC=n//1000,n//10%100,n%10
local g=kC==0 and type(i.n)=='number'and type(i.s)=='number'and i or kh(kC>0)for h=#H.due,1,-1 do if H.due[h].k==f then table.remove(H.due,h)end end
H.due[#H.due+1]={k=f,d=a.st.day+(d4+ah(eB-d4+1)-1)*336+ah(280),y=a.year(),n=g.n,s=g.s,f=g.f and true or false,j=kC==2 or nil}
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
local H,Y,n,be=c5(),q.day,a.year(),E.age()local eU=Y-H.last
local t=gT()if t[9]~=0 and ah(2)==1 then E.fx({mood=t[9]})end
local O=H.lend
if O and Y>=O.d then
local o=sp(O.e)or t
local zX=ah(100)<=o[7]local y=zX and O.v*o[8]//10 or O.v
if aK(zX and'er_pay'or'er_lost',{v=y,m=a.money(y),e=O.e})then H.lend=nil end
return
end
if H.e~=t.i then
if H.e or n<=t[2]+2 or Y-c.day0>=370 or ah(6)==1 then
if eU>=7 and aK('er_'..t[1],{})then
H.e,H.ed=t.i,Y
local b=dt('er_'..t[1]).t
a.Press.note('event',{'2bm','2bm'},0,{b[1],b[2]})end
return
end
elseif not H.done[t[1]]and not O and Y-(H.ed or 0)>220 and eU>=28 and ah(30)==1 then
local j=br({12,15,8000})
if aK('ea_'..t[1],{v=j,m=a.money(j)})then H.done[t[1]]=1 end
return
end
local gS=q.civ
local dZ=gS and gS.camp
if dZ and H.vt~=dZ.day and c.town==dZ.c then
H.vt=dZ.day
local aE={}if gS.of and gS.of.took>0 then aE[1]='ec_ledger'end
if c.traits and c.traits.record or q.law and q.law.terms>0 then aE[#aE+1]='ec_theft'end
if aE[1]and aK(aE[ah(#aE)],kh())then return end
end
for k,h in ipairs(H.due)do
if Y>=h.d then
if h.j and not c.job then h.d=Y+168;h.w=(h.w or 0)+1;if h.w>12 then table.remove(H.due,k)end;return end
local i,wG={n=h.n,s=h.s,f=h.f,m=h.y},h.k:find('^fk')if wG then i.v=br({5,60,4000});i.m=a.money(i.v)end
if aK(h.k,i)then
table.remove(H.due,k);H.sown[h.k]=1
local b=dt(h.k).t
if not wG then a.Press.note('life',{'2bn','2bn'},0,{b[1],b[2]},h.y)end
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
H.nx=Y+240+ah(280)
local aE={}for f,d4,eB in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not H.sown[f]and be>=tonumber(d4)and be<=tonumber(eB)then aE[#aE+1]=f end end
local f=aE[1]and aE[ah(#aE)]if f and aK(f,kh())then H.sown[f]=1;return end
end
if eU<24 then return end
local r=H.w
if not r and not H.wrote and be>=16 and be<=34 and Y-c.day0>=56 and ah(8)==1 then
if aK('le_write',{})then H.wrote=1 end
return
end
if r and n>=r.y then
local ae,f=false,r.k
if f=='rich'then ae=c.cash+c.bank>=3000*P or c.home and c.home.own and c.cash>=800*P
elseif f=='love'then
local x=q.ties and q.ties.f
ae=q.fam and#q.fam.kids>0 or x and not x.st and(x.cl or 0)>=40
for C,g in ipairs(c.pp)do ae=ae or g.mate end
elseif f=='road'then local j=0;for C in pairs(c.seen or{})do j=j+1 end;ae=j>=8
else ae=not(c.traits and c.traits.record or a.Body.has('hard')or q.law and q.law.terms>0)end
if aK(ae and'le_yes'or'le_no',{q=f})then H.w,H.w0=nil,r end
return
end
local j,O=0,{}for C in pairs(H.did)do j=j+1 end
if j<3 and be>=19 and be<=62 and Y-(H.fd or-9999)>=2030 and Y-c.day0>=370 and ah(20)==1 then
for f in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not H.did[f]and(c.cash>=60*P or f~='fk_fire'and f~='fk_card')then O[#O+1]=f end end
local f=a.Self.choose(O)local i=kh()i.v=f=='fk_fire'and N(40*P,c.cash//10*7)or f=='fk_card'and N(30*P,c.cash//10*6)or br(f=='fk_sign'and{60,200,15000}or{15,80,3000})i.m=a.money(i.v)if aK(f,i)then H.did[f],H.fd=n,Y end
end
end)a.on('begin',function()local H=a.st and a.st.ech;if H then a.st.ech={e=H.e,ed=H.ed,done=H.done}end end)
a.End.left[#a.End.left+1]=function()local H=a.st.ech
return H and(H.lend and d(-10611)..a.money(H.lend.v)or H.w and d(-10612))or nil
end
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aH=h and h.cost
if aH and(type(aH)=='function'or aH>0)then
h.cost=function(b,k)local y=type(aH)=='function'and aH(b,k)or aH
return a.st and y*gT()[z=='clothes'and 5 or 4]//100 or y
end
end
end
local m9,jo,El=w.wage,w.yield,a.Body.points
function w.wage(b,aH)local y=m9(b,aH);return a.st and y*(100+gT()[3])//100 or y end
function w.yield(b,k)local n=jo(b,k)local e=a.st and gT()[6]or 100
if n>0 and e~=100 and w.at(b,k).cap==0 then n=n*e//100 end
return n
end
function a.Body.points(bF)
local A=a.st and bF and gT()[10]:match(bF..' (%-?%d+)')return El(bF)+(A and tonumber(A)or 0)end
ar.era=function()local t=gT()local v=dt('er_'..t[1])local e={{'h',G(v.t)..' · '..a.year()},{'t',G(v.x)},{'gap',6},{'s',d(-10613)}}
for C,l in ipairs(v.r)do e[#e+1]={'t','— '..G(l)}end
local O=a.st.ech and a.st.ech.lend
if O then e[#e+1]={'note',d(-10614)..a.money(O.v)..d(-10615)}end
local bw={}for z in('war epidemic crisis boom flood building fair harvest strike'):gmatch('%a+')do if a.Press.active(z,a.st.hero.town)then bw[#bw+1]=a.lower(G(a.Press.KINDS:get(z).t))end end
if bw[1]then e[#e+1]={'s',d(-1328)..table.concat(bw,', ')..'.'}end
e[#e+1]={'img',60,function(u,h,n)local k=0
for Gd in('|'..uJ):gmatch('|%a+ (%d+)')do
k=k+1
local a3=h+4+(k-1)*49
u:rect(a3,n+8,40,22)for B=4,k==t.i and 36 or 0,4 do u:line(a3+B,n+10,a3+B-2,n+28)end
if k<t.i then u:line(a3+4,n+19,a3+36,n+19)end
s.text(a3-2,n+36,Gd,14)end
end}if t.i<9 then e[#e+1]={'t',d(-10616)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2bv','2bv'},'era'}
a.Echo={era=gT,push=aK,get=dt,state=c5}a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
if c.pens then a.pay('world','hero',c.pens,'pension')end
local B,H=c.job,c5()if not B or c.jail or c.army or c.mayor or(B.wks or 0)<10 or q.day-(H.ax or 0)<150 or am.waiting()>0 then return end
local l,be=ah(1000),E.age()local f=be>=63 and not c.pens and l<=60 and'ax_old'or l<=6 and'ax_rum'or l<=11 and B.tier>=2 and'ax_son'or l<=16 and a.year()>=1880 and B.tier<=2 and'ax_mach'or l<=24 and c.skill>=40 and'ax_poach'or l<=34 and c.skill<12*B.tier and'ax_weak'or l<=40 and'ax_cut'
if f and aK(f,{})then H.ax=q.day end
end)a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or am.waiting()>0 or E.age()<20 or c.cash<400*P then return end
local H=c5()if H.he or q.day-(H.hd or-2000)<1680 or ah(c.traits and c.traits.record and 12 or 160)>1 then return end
if aK('he_call',kh())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or am.waiting()>0 or q.day<90 then return end
local H=c5()if q.day-(H.rd or-999)<336 or ah(14)>1 then return end
if aK('rd_'..({'bell','nose','pies','mill','letters','goat'})[ah(6)]..'1',kh())then H.rd=q.day end
end)end
do
local a=Sim
local d,G,ag,s,E,am=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local V,L,N,ao,aA,a6,ah=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local P,b5,p=40,{1,1},E.q
E.CAUSE.violence={'2bw','2bw'}local function q()
local m=a.st.sw
if not m then m={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=m end
return m
end
local gN=a.data(1646,16,16,nil)local uU=a.data(1662,3,3,nil)local ih=a.data(1665,10,10,nil)local function ky(j)local m,f=q(),a.W.natOf(E.town())if j then
j=V((m.ht[f]or 0)+j,0,100);m.ht[f]=j>0 and j or nil
end
return m.ht[f]or 0
end
local function pi()local j=0;for C,A in ipairs(q().g)do j=j+A.s end;return j end
local function n5()return p(1)*2+p(2)+p(3)+24+q().r//8-(a.st.hero.health<40 and 12 or 0)end
local function eJ(b)local g=a.Town.pop(b);return g>=3000 and 3 or g>=800 and 2 or 1 end
local function dW(j,M,z)local bg='world'if M then z=z or E.town().id;bg={z,M};j=L(j,N(0,a.st.towns[z][M]))end
if j<=0 then return 0 end
aA(bg,'hero',j,'crime')
return j
end
local function bP(j,M,z)j=L(j,N(0,a.st.hero.cash))if j<=0 then return 0 end
aA('hero',{z or E.town().id,M or'folk'},j,'crime')return j
end
local function nB(bz,...)a.Press.note('case',bz,0,...)end
local function mh(M,aa,K)return ah(100)<=60+(aa or 0)and a.Law.crime(M,E.town().id,K or 0)end
local function it(j)local c=a.st.hero;E.fx({health=-L(j,N(0,c.health-6))},'violence')end
local function gu(bz,...)local c=a.st.hero
if type(bz)=='table'then nB(bz,...)end
c.hurt,c.health={violence=999},0
E.die()end
local function aE(t,aF,n8)
local c,m,jY=a.st.hero,q(),a.st
local aj=(c.jail or c.army)and d(-10769)or t>0 and c.energy<t+8 and d(-10770)or n8 and m.l==jY.day and d(-10771)
or jY.min+aF>a.DAY and d(-466)if aj then a.note(aj);return end
jY.min,c.energy=jY.min+aF,c.energy-(t>0 and E.tire(t)or 0)if n8 then m.l=jY.day end
return true
end
local A_={20,10,45,15,60}local function fa(D,i,h)
local m,z=q(),E.town().id
if D.lose then h=bP(D.lose=='m'and i.m or D.lose*P)end
if D.buy then bP(D.buy*P,'biz')end
if D.get then h=dW(D.get=='m'and h or ah(D.get)*P,'folk')end
if D.gm then h=dW(i.m,'folk')end
if D.lp then h=bP(a.st.hero.cash*D.lp//100+ah(6)*P)end
if D.gt then h=dW((D.gt[1]+ah(D.gt[2])+i.c*D.gt[3])*P,D.gt[4]or'folk')end
if D.stock then a.st.hero.stock=a.st.hero.stock+1 end
if D.rw then h=dW(i.ms.r*D.rw//100,'biz',i.ms.t);m.en=m.en+1 end
if D.ms then m.ms=i.ms end
if D.fx then E.fx(D.fx)end
if D.hurt then it(D.hurt+ah(D.hr or 1)-1)end
if D.nm then m.r=V(m.r+D.nm,0,100)end
if D.ht then ky(D.ht)end
if D.set then m[D.set]=a.st.day+D.days+ah(D.rd or 1)end
if D.law then a.Law.crime(D.law,z,0,true)end
if D.gl then for C,A in ipairs(m.g)do A.l=A.l+D.gl end end
if D.kl then m.k=m.k+1;if i.bs then m.dd[z]=(m.dd[z]or 0)+1 end end
if D.tf then
local y=V((m.tf[z]or 0)+D.tf+ah(D.tr or 1)-1,0,D.cap or 100)m.tf[z]=y>0 and y or nil
if y>=100 and not m.crown then m.crown=true;nB({'2eK','2eK'},a.Town.pair(E.town()))end
end
if D.mug then
local j,r=n5(),A_[i.w]i.u,i.b,i.pre=j//2-r+(D.mug==2 and(r>=45 and-10 or 15)or 0),r-j,D.mug==2 and G(uU:get(3)[r>=45 and 2 or 1])or''return fa(uU:get(D.mug),i)end
if D.die then return gu(D.die,ao(h or 0),i.bs)end
local n=D.try
if n then
local f=n[2]n=f=='r'and(m.r>=n[1]and 100 or 0)or f=='p'and n[1]or V(n[1]+(f=='n'and n5()or f=='l'and p(6)*6 or f=='c'and p(5)*8 or f=='g'and pi()
or f=='t'and m.r//3+p(5)*5+p(4)*2 or i[f]or 0),5,95)return fa(ah(100)<=n and D.ok or D.bad,i,h)end
n=(i.pre or'')..ag(G(i.w==4 and D.sf or D.s),ao(h or 0),i.bs)if D.cr and mh(D.cr,D.ca)then return n..G(i.w==4 and D.lf or D.ls)end
return D.lt and n..G(D.lt)or n
end
do
local k3={}for f=1,5 do k3[f]={function(i)return a.Story.sums(G(ih:get(i.k).o[f][1]))end,function(i)return fa(ih:get(i.k).o[f][2],i)end}end
for C,j in ipairs({2,3,5})do am.def('sw'..j,{t=function(i)return G(ih:get(i.k).t)end,x=function(i)return G(ih:get(i.k).x)end,o=table.move(k3,1,j,1,{})})end
end
local function sH(A)return G(gN:get(3)[A.n])end
local function dA(b)local j,jY=q().dd[b.id]or 0,a.st.seed
return G(gN:get(1)[a6(jY,b.id*7,731+j)%6+1])..' '..G(gN:get(2)[a6(jY,b.id*11,733+j)%7+1]),12+eJ(b)*14+(10-a.Civic.scales(b).safe)*3+a6(jY,b.id,735+j)%15
end
local function hO(z,y)return y*(6+eJ(a.st.towns[z])*11)*(y>=100 and 14 or 10)//1000*P end
local aD
local function cF(f,i)return function()local l=aD(f,i)if a.st.hero.dead then a.forget();s.home('dead')elseif l then a.note(l)end
end end
aD=function(f,i)
local m,c,b,v=q(),a.st.hero,E.town(),a.st.day
if f==1 then b5[i//10]=i%10
elseif f==2 then m.pk=i
elseif f==3 then
if not aE(8+i*2,60,1)then return end
return fa(gN:get(8+i),{k=p(3)*9+p(6)*5+m.r//5,c=eJ(b)})elseif f==4 then
if not aE(16,90,1)then return end
local r=ah(5)
am.push('sw3',{k=r,w=r,m=(6+ah(8)+eJ(b)*5+(r==2 and 14 or 0))*P})s.go('scene')elseif f==5 then
local e,g=gN:get(4)[m.pk],gN:get(5)[i]if#m.g<m.pk then return d(-10773)..m.pk..'.'end
if m.bd and v-m.bd<30 then return d(-10774).. 30-v+m.bd..'.'end
if not aE(35,240,1)then return end
local y,h=45+p(3)*9+p(6)*5+ah(41)-21-m.pk*5,G(e[1])..'. 'local vC=V((y-20)//15,0,5)m.bd=v
if y>=30 and vC==0 then
ky(6)h=mh('raid_try',10)and d(-10775)or d(-10776)
else
local ae=ah(100)<=V(58+pi()-e[3]+n5()//2-g[5]-ky()//4-(y<30 and 34 or 0)+p(6)*3,6,94)ky(25+m.pk*10)if ae then
local j=dW(e[2]*g[6]//10*(35+vC*25)//100*(80+ah(40))//100*P//10,m.pk~=2 and'biz'or nil)local cI=j*2//(2+#m.g)if j>cI then aA('hero',{b.id,'folk'},j-cI,'crime')end
m.r=L(100,m.r+6+m.pk*4)for C,A in ipairs(m.g)do A.l,A.s=L(100,A.l+10),L(60,A.s+2)end
h=h..ag(d(-10777),ao(j),ao(cI))else
it(10+ah(15))h=h..d(-10778)
if ah(2)==1 then h=h..sH(table.remove(m.g,ah(#m.g)))..d(-10779)end
end
if mh('armed',ae and 0 or 30)then h=h..d(-10780)end
end
m.pk=nil
nB({'{1}','{1}'},h)
return h
elseif f==6 then
local ij,gJ=dA(b)if#m.g<1 and i~=3 then return d(-10781)end
if not aE(28,180,1)then return end
return fa(gN:get(6)[i],{bs=ij,f=pi()+n5()//2+(m.tf[b.id]or 0)//4-gJ*(i==3 and 1 or 2)//2})
elseif f==8 then
local o=i.s*2*P
if#m.g>=5 then return d(-10782)end
if m.r<5 then return d(-10783)end
if c.cash<o then return d(-10784)..ao(o)..'.'end
bP(o);m.g[#m.g+1]=i
return sH(i)..d(-7757)elseif f==9 then table.remove(m.g,i)elseif f==10 then
i=i*P
if c.cash<i then return d(-10785)end
if not aE(0,30)then return end
aA('hero',{b.id,'biz'},i,'bet')local l=ah(100)if l<=6 then return ag(d(-10786),ao(dW(i,'biz')))end
if l>42 then m.nb=m.nb-i;return ag(d(-10787),ao(i))end
l=dW(i*24//10,'biz')m.nb=m.nb+l-i
return ag(d(-10788),ao(l),ao(l-i))elseif f==11 then
if m.ev==v then return d(-10789)end
if not aE(9,180)then return end
m.ev=v
return ag(d(-10790),ao(dW(7*P,'biz')))elseif f==12 then m.ban=v+28
elseif f==15 then
if not aE(20,240)then return end
m.lm,m.ms=v,{t=b.id,p=v*31+b.id,r=(55+m.rk*15)*P,k=1}
elseif f==16 then
local A=m.ms
if not A then return end
if i==4 or i==6 then A.k=i==4 and 2 or 1;return end
m.ms=nil
if i==1 then m.en=N(0,m.en-1);return d(-10791)end
return fa(gN:get(7)[i],{ms=A})elseif f==17 then
m.rk,m.oc,m.en=1,b.id,0
for C,g in ipairs(c.pp)do if g.town==b.id and g.rel then g.rel=N(0,g.rel-8)end end
elseif f==18 then m.rk=m.rk+1
elseif f==20 then if aE(20,180,true)then a.Echo.push('bg_1',{})end
elseif f==19 then i=gN:get(15)[i];s.ask(G(i[1]),G(i[2]),G(i[3]),cF(i[4],i[5]))end
end
local function aC(aR,f,i,eP,dS)return{'b',aR,cF(f,i),eP,dS}end
local function cr(e,j)for C,h in ipairs(gN:get(j))do e[#e+1]=aC(G(h[1]),h[2],h[3],h[4]and a.span(h[4]))end end
a.on('night',function(cZ)local c,m,v,b=a.st.hero,a.st.sw or{},a.st.day,E.town()if c.dead or c.jail or c.army or am.waiting()>0 then return end
if m.gh and v>=m.gh then m.gh=nil;return am.push('sw3',{k=8})end
if m.vd and v>=m.vd then m.vd=nil;return am.push('sw3',{k=9})end
local fo=7-a.Civic.scales(b).safe
if v<(m.hd or 12)or a.Towns.gone(b)or fo<=0 then return end
if c.cash>=4*P and ah(1000)<=fo*(cZ=='street'and 15 or 3)//2//((m.tf and m.tf[b.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;am.push('sw5',{k=6,m=L(120*P,N(3*P,c.cash*(15+ah(20))//100))})
elseif c.home and c.home.town==b.id and c.cash>=10*P and v>(m.lk or 0)and ah(1000)<=fo then
q().hd=v+25;am.push('sw3',{k=7,m=L(90*P,N(3*P,c.cash//5))})end
end)a.on('week',function()local m,c,v=a.st.sw,a.st.hero,a.st.day
if not m or c.dead then return end
local b,iv,K,j,cg=E.town(),c.jail,0,#m.g,0
for f,y in pairs(m.ht)do y=y-(f==a.W.natOf(b)and 3 or 8);m.ht[f]=y>0 and y or nil end
for z,y in pairs(m.tf)do
K=K+dW(hO(z,y),'biz',z)if iv or j==0 or c.town~=z then y=y-(j>0 and v%14<7 and 0 or 1)elseif y>=100 then y=101 end
m.tf[z]=y>0 and L(100,y)or nil
end
if not iv then for C,A in ipairs(m.g)do cg=cg+(3+A.s//8)*P end end
j=bP(cg)m.inc=K-cg
for f=#m.g,1,-1 do
local A=m.g[f]A.l=L(100,A.l+(m.inc>0 and 1 or-2)-(iv and 1 or 0)-(j<cg and 20 or 0))if A.l<=15 then
table.remove(m.g,f)
local yr=ah(3)==1
if yr then a.Law.open(A.c or b.id,'tip',60*P,0,5)end
nB(yr and{'2ee','2ee'}or{'2ef','2ef'},gN:get(3)[A.n])
end
end
if not iv and ky()>=55 and ah(100)<=ky()-45 then
a.Law.crime('banditry',b.id,0,true);ky(-30)nB({'2eg','2eg'})elseif not iv and m.r>=10 and ah(18)==1 then am.push('sw2',{k=10})end
if m.rk>=2 and not iv then dW(({12,30,70})[m.rk-1]*P,'biz',m.oc)end
end)local function h9(j,...)return s.tabs({...},b5[j],function(k)cF(1,j*10+k)()end)end
local function aI(e,A,aB,aR,f,i)local a5=cF(f,i)e[#e+1]={'img',62,function(u,h,n,r)a.Face.who(u,h+4,n+4,0.46,{f=A.f,n=A.n,s=A.n+3,age=20+A.s//2});s.bold(h+64,n+6,sH(A),20);s.text(h+64,n+34,aB,16)
s.btn(h+r-132,n+9,132,44,aR,a5)end}end
s.screens.street=function()local m,b=q(),E.town()local f,e=0,{{'h',d(-10795)},false,{'bar',d(-10796),m.r},{'bar',d(-10797),ky()},
{'s',d(-10798)},h9(1,d(-10799),d(-10800),d(-6701))}for C,y in pairs(m.tf)do if y>=100 then f=f+1 end end
e[2]={'s',G(gN:get(16)[f>=3 and 1 or f>0 and 2 or m.r>=50 and 3 or m.r>=20 and 4 or m.r>0 and 5 or 6])..(m.k>0 and d(-10801)..m.k or'')}
if a.Towns.gone(b)then e[#e+1]={'t',d(-10802)};return e end
if b5[1]==1 then
cr(e,11)e[10],e[11]={'s',a.Law.risk(b)},{'s',d(-10803)}
if m.pk then
cr(e,5)e[#e+1]=aC(d(-10804),2)else
for k,h in ipairs(gN:get(4))do e[#e+1]=aC(G(h[1])..d(-10805)..k..d(-10806)..ao(h[2]*14//10*P),2,k)end
e[#e+1]={'s',d(-10807)}
end
e[#e+1]={'gap',6}e[#e+1]=aC(d(-10808),20,nil,a.span(180))elseif b5[1]==2 then
for k,A in ipairs(m.g)do aI(e,A,d(-10809)..A.s..d(-10810)..A.l,d(-10811),9,k)end
e[#e+1]={'s',ag(d(-10812),ao(m.inc or 0))}if#m.g<5 then
local gB,bH=a.year()*12+a.month(),0
for C,A in ipairs(m.g)do bH=bH|1<<A.n end
for k=1,3 do
local j=a6(a.st.seed,b.id*19+k,gB)%10+1
if bH&1<<j==0 then
local A={n=j,f=j==4 or j==6 or j==9,s=8+a6(a.st.seed,b.id+k*5,gB+1)%22,l=60,c=b.id}bH=bH|1<<j
aI(e,A,d(-10809)..A.s..d(-10813),d(-10814)..ao(A.s*2*P),8,A)end
end
end
else
local ij,gJ=dA(b)
local y=m.tf[b.id]or 0
e[7]={'bar',a.Town.name(b),y}e[8]={'t',y>=100 and d(-10815)or ag(d(-10816),ij,(function()
local b2=pi()+n5()//2+y//4
return b2>=gJ*3//2 and d(-10817)or b2>=gJ and d(-10818)or b2*3//2>=gJ and d(-10819)or d(-10820)
end)())}if y<100 then
cr(e,12)e[11]=aC(d(-10821),19,1)end
for z,h in pairs(m.tf)do
local nU=h>=100 and d(-10822)or h>=60 and d(-10823)or h>=30 and d(-10824)or d(-10825)
e[#e+1]={'s',a.Town.name(a.st.towns[z])..': '..nU..d(-10826)..ao(hO(z,h))}end
e[#e+1]={'s',d(-10827)}end
return e
end
s.screens.under=function()local m,b,v=q(),E.town(),a.st.day
local cl,A=a.Story.sums,m.ms
if A then b5[2]=2 end
local e,fO,rL={{'h',d(-10828)},h9(2,d(-10829),d(-10830))},a.Towns.gone(b),v<(m.ban or 0)
if b5[2]==1 then
e[3]={'s',d(-10831)..ao(m.nb)..(rL and d(-10832)..m.ban-v..d(-1304)or'')}if fO then return e end
if not rL then
e[4]={'g',{cl(d(-10833)),cF(10,5)},{cl(d(-10834)),cF(10,20)}}
e[5]={'s',d(-10835)}end
e[#e+1]=aC(cl(d(-10836)),11)
if not rL then e[#e+1]=aC(d(-10837),12)end
else
e[3]={'t',G(gN:get(10)[m.rk+1])..(m.rk>0 and d(-10838)..m.en or'')}if A then
local l=a6(a.st.seed,A.p,77)
local g={f=l%3==0,n=l//3%12+1,s=l//36%16+1,age=30+l//576%30}e[4]={'img',96,function(u,h,n)a.Face.who(u,h,n,0.8,g);s.bold(h+96,n+30,a.People.name(g),20)end}e[5]={'t',ag(d(-10839),a.People.name(g),ao(A.r))}
if A.k==2 then
e[6]={'t',d(-10840)}cr(e,14)else
cr(e,13)end
elseif not fO then
local bo=7-v+(m.lm or-99)e[4]=bo>0 and{'s',ag(d(-10841),bo)}or aC(d(-10842),15)
if m.rk==0 then
e[5]=aC(d(-10843),19,2)else
local bT,tq,f=({2,5,9})[m.rk],0,a.W.natOf(b)for C,h in ipairs(a.st.towns)do if a.W.natOf(h)==f and not a.Towns.gone(h)and a.Town.pop(h)>=800 then tq=tq+1 end end
e[5]=aC(d(-10844),18,nil,nil,not bT and d(-10845)
or m.en<bT and ag(d(-10846),bT,m.en)or m.rk==3 and tq<2 and d(-10847)or nil)end
end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2eh','2eh'},'street'}s.dealsMore[#s.dealsMore+1]={{'2fC','2fC'},'under'}s.dealsMore[#s.dealsMore+1]={{'2fW','2fW'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}
end

end}
