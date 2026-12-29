local zOo={}
do
local J,a,zZz=Sim.coldEnv[3588]()
zOo[1]=function(aQ)
if zZz.Ba0==aQ and zZz.A91==a.st.day and zZz.df2 then return zZz.df2 end
local am,bR={[aQ]=0},{}while true do
local Z
for z,v in pairs(am)do if not bR[z]and(not Z or v<am[Z]or v==am[Z]and z<Z)then Z=z end end
if not Z then break end
bR[Z]=true
for B,n in ipairs(J.roadsOf(Z))do
local cc=n[1]==Z and n[2]or n[1]local A
for B,b1 in ipairs(J.MODES)do
local aF=J.leg(n,b1)if aF and(not A or aF<A)then A=aF end
end
if A and(not am[cc]or am[Z]+A<am[cc])then am[cc]=am[Z]+A end
end
end
zZz.Ba0,zZz.A91,zZz.df2=aQ,a.st.day,am
return am
end
end
do
local Af,BK,G,a,aX,ak,d,s=Sim.coldEnv[3644]()
zOo[2]=function(c)local b=a.st.hero
local cC=a.Civic.scales(c)local n={id=c.id,jobs=0,pay=0,same=0,kin=0,care=cC.care,safe=cC.safe,hospital=G.has(c,'heal2')}local C=b.job
local h0=C and a.Body.jobCraft(G.at(a.st.towns[C.town],C.plot))for B,w in ipairs(aX.vacancies(c))do
if not aX.unfit(w.tier,c,w.plot)then
n.jobs=n.jobs+1
if h0 and h0==a.Body.jobCraft(G.at(c,w.plot))then n.same=n.same+1 end
n.pay=math.max(n.pay,a.Work.weekPay(b,{town=c.id,plot=w.plot,tier=w.tier}))end
end
n.pay=a.Funds.net(c,n.pay)local B,gZ=G.rooms(c,b.home)
n.rent=gZ
for B,f in ipairs(b.pp)do if(f.kin or f.mate)and f.town==c.id then n.kin=n.kin+1 end end
n.score={n.pay,-(n.rent or 100000000),(n.hospital and 20 or 0)+n.care,n.kin,h0 and n.same or n.jobs,n.safe}return n
end
zOo[3]=function(z)
local c=a.st.towns[z]or aX.town()local n,b=Af(c),a.st.hero
local aF=a.W.reach(b.town)[c.id]local e={{'h',G.name(c)},{'r',d(-13043),tostring(n.jobs)},{'r',d(-13044),b.job and tostring(n.same)or'—'},
{'r',d(-13045),a.money(n.pay)},{'r',d(-13046),n.rent and a.money(n.rent)or'—'},{'r',d(-13047),n.care..'/10'..(n.hospital and d(-13048)or'')},{'r',d(-13040),n.safe..'/10'},{'r',d(-13038),tostring(n.kin)},
{'b',d(-973),function()s.go('local_history',c.id)end},{'b',d(-13049),function()s.mapAt(c)end}}if c.id==b.town then e[#e+1]={'b',d(-932),function()a.Work.resetTab();s.go('work')end}elseif aF then e[#e+1]={'b',d(-13050),function()s.go('trip',c.id)end,a.span(aF)}end
return e
end
zOo[22]=function(im)if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget)end
local bP={}for B,c in ipairs(a.st.towns)do bP[#bP+1]=Af(c)end
table.sort(bP,function(i,e)if i.score[im]==e.score[im]then return i.id<e.id end
return i.score[im]>e.score[im]end)return bP
end
zOo[23]=function(im)im=BK[im]and im or 1
local e={{'h',d(-852)}}for j=1,6,2 do
local bO={'g'}for C=j,j+1 do
bO[#bO+1]={C==5 and not a.st.hero.job and d(-13041)or a.T(BK[C]),function()s.stack[#s.stack][2]=C;s.page=1 end,im==C}end
e[#e+1]=bO
end
e[#e+1]={'s',d(-13042)}for B,n in ipairs(ak.compare(im))do
local b3=G.name(a.st.towns[n.id])if im==4 then b3=b3..' · '..n.kin elseif im==5 then b3=b3..' · '..n.score[5]elseif im==6 then b3=b3..' · '..n.safe..'/10'end
local uU=n.jobs..' · '..(n.jobs>0 and a.money(n.pay)or'—')..' · '..(n.rent and a.money(n.rent)or'—')..' · '..n.care..'/10'..(n.hospital and' +'or'')e[#e+1]={'b',b3,function()s.go('city_card',n.id)end,uU}end
return e
end
end
do
local DX,E,Fa,G,S,a,ag,ak,bW,c3,cG,cW,d,dA,gw,hU,l5,s,yy=Sim.coldEnv[3630]()
zOo[4]=function()local H=dA()local n,r,n6=H.relic,H.will,H.hon
local e={{'h',d(-10022)..E.name():match('%S+$')},{'s',d(-3955)..#H.heads+1},{'bar',d(-10023),(n6+100)//2,n6..''}}
if n then
e[4]={'s',d(-10024)..(n=='watch'and d(-10025)or n=='ring'and d(-10026)or d(-10027))}end
if r then
e[#e+1]={'t',(r.k=='rich'and d(-10028)..a.money(r.n)or r.k=='fame'and d(-10029)
or d(-10030))..d(-10031)..r.by..d(-10032)}end
e[#e+1]={'b',d(-10033),cW('legacy')}for j=#H.heads,1,-1 do
local p=H.heads[j]
e[#e+1]={'img',120,function(t,h,m,iv)s.round(h,m,iv,112)t:rect(h+8,m+6,92,100)a.Face.who(t,h+10,m+8,0.8,p)s.bold(h+114,m+10,c3(G(p.n),20,iv-122),20)s.text(h+114,m+38,c3(p.b..' — '..p.d..' · '..G(ak:get(23+p.k)[4]),18,iv-122),18)if p.w then l5('«'..G(p.w)..'»',h+114,m+64,iv-124,16,2)end
end}end
return e
end
zOo[34]=function(c)local k=0;for B in pairs(c)do k=k+1 end return k end
zOo[35]=function(t,h,m,n,gj)for x=gj and 1 or 4,4 do
local f={}for j=1,22 do f[j]=(j%2==1 and h or m)+DX[j]*n*x//400 end
t:polyline(f)end
end
zOo[36]=function(H)local b=S();return not H.dk and not b.dead and a.st.day-b.day0<=90 and#H.heads==0 end
zOo[37]=function()local H,q,P=dA(),ag().stars,ak:get(22)local cw,l=yy(H),P[H.dk]local e={{'h',d(-9979)},{'s',d(-9980)..bW(q)..d(-1576)..#P},
{'t',l and(H.ds==2 and d(-9981)or H.ds==1 and d(-9982)or d(-9983))..G(l[2])..'. '..cG(G(l[3]))or cw and d(-9984)
or d(-9985)}}for j,v in ipairs(P)do
local ab,bV=G(v[2]),cG(G(v[3]))e[#e+1]=hU(ab,bV,cw and gw(ab..'?',bV,d(-9986),Fa,j),q[v[1]]and true or false)
end
return e
end
end
do
local E,a,d=Sim.coldEnv[3596]()
zOo[5]=function(o)return a.st.level==1 and o*3//4 or a.st.level==3 and o*3//2 or o
end
zOo[6]=function(b)if b.ill and b.ill.sev==2 then return d(-505)end
if not b.ill and b.health>=E.top()-10 then return d(-506)end
end
zOo[7]=function(b)if not b.ill and b.health>=50 then return d(-510)end end
end
do
local C5,Dc,E,G,J,S,V,a,aC,ah,cF,ct,d,e4,gY,rp,s,uS,y=Sim.coldEnv[3618]()
zOo[8]=function(c1)local c=E.town()if not y.has(c,c1 or'heal1')then return d(-4662)end
if a.Press and a.Press.active and a.Press.active('epidemic',c.id)and a.hash(a.st.seed,a.st.day,c.id,77)%100<45 then
return d(-4663)end
end
zOo[9]=function(z,h,aY,eW)local i=V.by[z]local ap=V.costOf(i,E.town(),0)
return{'b',aY or G(i.name),function()local W=V.run(i,nil,h)if S().dead then a.forget();s.home('dead')elseif W and eW then eW()end
end,(i.mins>0 and a.span(i.mins)or'')..(ap>0 and' · '..a.money(ap)or''),(V.can(i,nil,h))}end
zOo[10]=function()local u=aC.near('heal1')[1]if u and u[1]<=C5 then return a.st.towns[u[2]],u[1]end
end
zOo[11]=function()local B,A=rp();return 40+(A or 0)//6 end
zOo[12]=function(b)if y.has(E.town(),'heal1')then return d(-4674)end
if not rp()then return d(-4675)end
if b.ill and b.ill.sev==2 then return d(-4676)end
if not b.ill and not(b.inj and not b.inj.c)and b.health>=E.top()-10 then return d(-506)end
end
zOo[13]=function(b)if a.st.day-(b.bd and b.bd.free or-9)<7 then return d(-4682)end
if not b.ill and b.health>=E.top()-10 then return d(-506)end
if b.ill and b.ill.sev==2 and not y.has(E.town(),'heal2')then return d(-505)end
return cF()end
zOo[14]=function(c1)local aQ,F=S().town,{}local mC=J.reach(aQ)for z,p in ipairs(a.st.towns)do
if z~=aQ and mC[z]and y.has(p,c1)then F[#F+1]={mC[z],z}end
end
table.sort(F,function(h,m)return h[1]<m[1]end)for j=#F,5,-1 do F[j]=nil end
return F
end
zOo[15]=function(ci)return s.tabs({d(-4755),d(-4756),d(-4757)},ci=='body'and 1 or ci=='clinic'and 2 or 3,
function(j)s.stack[#s.stack]={Dc[j]}end)end
zOo[16]=function()local b,c=S(),E.town()local cP=b.ill
local e={{'h',d(-457)},uS('clinic'),{'bar',d(-457),b.health},{'t',(cP and(cP.sev==2 and d(-4758)or d(-4759)..ah(d(-4760),math.max(1,cP.len-cP.days)))or d(-4761))},
{'s',y.name(c)..': '..(cF()or d(-4762))}}local function ae()a.save();s.home('hero')end
local xY=a.Money and a.Money.bill and a.Money.bill()or 0
e[#e+1]={'s',(xY>0 and ah(d(-4763),a.money(xY))or'')
..d(-4764)}if y.has(c,'heal1')then
e[#e+1]=ct('doctor',nil,d(-4765))
e[#e+1]=ct('queue')if b.inj and not b.inj.c then e[#e+1]=ct('cast')end
end
if cP and y.has(c,'medicine')then e[#e+1]=ct('medicine')end
if y.has(c,'heal2')then e[#e+1]=ct('ward',nil,nil,ae)end
local yF=not y.has(c,'heal1')and rp()if yF then e[#e+1]=ct('calldoc',nil,ah(d(-4766),y.name(yF)))end
e[#e+1]={'gap',8}e[#e+1]={'t',y.has(c,'heal1')and d(-4767)or d(-4768)}local bT=aC.near('heal1')local Ji=cP and cP.sev==2 or b.health<=35
for B,u in ipairs(bT)do
e[#e+1]={'b',y.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,Ji and d(-4769)or d(-2254)}
end
if not bT[1]then e[#e+1]={'s',d(-4770)}end
return e
end
zOo[24]=function()local b=S()local e={{'h',d(-4715)},{'s',d(-4716)}}
local U=e4:get('craft')for z=1,#U do
local cv=aC.craft(z)if cv>0 then
e[#e+1]={'bar',G(U[z]),cv}local a_=''for B,f in ipairs(b.pp)do if f.trade==z then a_=d(-16473)..a.People.name(f)end end
e[#e+1]={'s',gY(cv)..a_}end
end
if#e==2 then e[#e+1]={'t',d(-4717)}end
return e
end
end
do
local dH=Sim.coldEnv[3620]()
zOo[17]=function()for B,L in ipairs(dH().ln)do if L.k=='m'then return L.p end end return 0 end
end
do
local a=Sim.coldEnv[3592]()
zOo[18]=function(a4)if not a4 or#a4==0 then return''end
local D={}for j,f in ipairs(a4)do D[j]=type(f)=='table'and a.T(f[1])..f[2]or f end
return'('..table.concat(D,', ')..')'end
end
do
local Bj,E,U,X,a,a8,ct,d,dL,dm,dt,dz,gg,hx,s,zZz=Sim.coldEnv[3607]()
zOo[19]=function(h,m,r,b,a0)s.round(h,m,r,b);if a0 then s.hit(h,m,r,b,a0)end end
zOo[20]=function()return a8(function()dt(d(-1052))for g,aE in ipairs(s.wrap(d(-1067),20,444))do s.text(17,68+(g-1)*26,aE,20)end
gg(8,190,464,78)s.mid(8,464,212,U.code==''and d(-1053)or U.code..(#U.code<6 and'_'or''),30,true)for g=1,12 do
local h,m=8+(g-1)%3*157,292+(g-1)//3*88
if g==12 then hx(h,m,150,80,true,function()U.code=U.code:sub(1,-2)end)else
local l=g==10 and d(-1068)or g==11 and'0'or tostring(g)
ct(h,m,150,80,l,function()if g==10 then U.code=''elseif#U.code<6 then U.code=U.code..l end end)end
end
ct(8,722,464,66,d(-1035),function()s.back()end,true)end)end
zOo[26]=function(f)f.n,f.s,f.name=dL.dice(12),dL.dice(16),nil end
zOo[27]=function(f)local l=f.stats;return E.POINTS-(l[1]+l[2]+l[3]+l[4]+l[5]+l[6])end
zOo[28]=function(k)if not a.ru then return k..(k==1 and' year'or' years')end
local v,t6=k%10,k%100
return k..((v==1 and t6~=11)and' год'or(v>=2 and v<=4 and(t6<12 or t6>14))and' года'or' лет')
end
zOo[29]=function()local f=U.p or U.reroll()return a8(function()local bp=dm(f)dt(d(-769))gg(8,66,464,114)dL.draw(zZz.t0,18,70,0.95,f.look,f.age)s.bold(130,74,E.name(f),22)s.text(130,104,(f.sex==1 and d(-1017)or d(-1018))..' · '..dz(f.age),18)
ct(130,132,165,44,d(-1019),function()U.edit=E.name(f);U.lat=not a.ru;U.cap=false;s.go('letter')end)ct(300,132,164,44,d(-991),s.link('face'))s.hit(12,68,112,108,s.link('face'))ct(8,186,148,48,d(-1020),U.reroll)
ct(160,186,148,48,d(-1021),function()f.sex=3-f.sex;f.look=dL.random(f.sex);if not f.name then Bj(f)end end)ct(312,186,78,48,d(-1022),function()f.age=X(f.age-1,17,65)end)ct(394,186,78,48,d(-1023),function()f.age=X(f.age+1,17,65)end)
for j=1,6 do
local m=246+(j-1)*66
s.bold(14,m+6,a.T(E.STATS[j][1]),20)s.bold(186,m+5,tostring(f.stats[j]),22)local aR=a.T(E.STATS[j][2])if s.width(aR,16)<=204 then s.text(14,m+32,aR,16)else for g,aO in ipairs(s.wrap(aR,14,204))do if g<=2 then s.text(14,m+30+(g-1)*16,aO,14)end end end
ct(224,m,60,56,'-',function()f.stats[j]=math.max(1,f.stats[j]-1)end)for g=1,E.TOP do local h=278+g*15;if g<=f.stats[j]then s.fill(h,m+18,9,20)else zZz.t0:rect(h,m+18,9,20)end end
ct(410,m,60,56,'+',function()if bp<=0 then a.note(d(-1024))
elseif f.stats[j]<E.TOP then f.stats[j]=f.stats[j]+1
else a.note(d(-1025))end
end)end
if a.said then
s.paper(8,644,464,64);zZz.t0:rect(8,644,464,64);s.fill(8,644,5,64)
for g,aE in ipairs(s.wrap(a.said,18,440))do if g<=2 then s.text(22,650+(g-1)*26,aE,18)end end
else
s.mid(0,480,650,d(-1026)..bp,21,true)s.mid(0,480,680,d(-1027),16)
end
ct(8,722,148,66,d(-772),function()s.back()end)ct(164,722,308,66,d(-1028),function()if bp>0 and not f.warned then f.warned=true;a.note(d(-1029));return end
s.go('world')end,true)end)end
zOo[54]=function()local cQ=a.st and a.st.hero and not U.p
local f=cQ and a.st.hero or U.p
if not f then return{{'t',''}}end
return a8(function()local x=dL.parse(f.look)local a5=U.old and 70 or f.age or E.age()dt(d(-1036))zZz.t0:rect(144,62,192,206);dL.draw(zZz.t0,160,84,1.6,f.look,a5)ct(8,84,128,60,d(-1020),function()f.look=dL.random(f.sex or 1)end)
ct(344,84,128,60,U.old and d(-984)or d(-1037),function()U.old=not U.old end)for g,v in ipairs(dL.PARTS)do
local h,m=8+(g-1)%2*236,278+(g-1)//2*72
local function a_(k)x[g]=(x[g]-1+k)%v[2]+1;f.look=table.concat(x,'.')end
s.mid(h,228,m,a.T(v[1]),16)
hx(h,m+20,72,46,true,function()a_(-1)end)s.mid(h+72,84,m+33,x[g]..' / '..v[2],18,true)hx(h+156,m+20,72,46,false,function()a_(1)end)end
ct(8,724,464,64,d(-1035),function()U.old=nil;if cQ then a.save()end;s.back()end,true)end)end
end
do
local AN,E,N,a,y=Sim.coldEnv[3619]()
zOo[21]=function(b,T,oI)local c=a.st.towns[T.town]local aM=E.pay(c,T.tier,T.plot)
if T.tier>=2 and c.scarcity then aM=aM+aM*c.scarcity//100 end
local sT=aM+a.Body.craftBonus(y.at(c,T.plot),aM)oI=oI or(a.st.wk and a.st.wk.tempo)or 2
local jq=oI==3 and sT*15//100 or oI==1 and-(sT//10)or 0
if a.Career.spec(b,T)then jq=jq+aM*5//100 end
return N(0,sT+sT*AN(b,T.tier)//100+jq+(T.plus or 0))end
end
do
local zZz=Sim.coldEnv[3599]()
zOo[25]=function(k)zZz.dm0=(zZz.dm0*16807+11)%2147483647;return 1+zZz.dm0//7%k end
zOo[65]=function(f)local D={};for j=1,#f,2 do D[j],D[j+1]=100-f[j],f[j+1]end;return D end
end
do
local DK,E,G,X,a,aL,ca,d,hG,y=Sim.coldEnv[3636]()
zOo[30]=function(i)local c=i and a.st.towns[i.t]if not c then return{{'h',d(-12645)}}end
local P=hG(c)i.n=X(i.n or 1,1,#P)local q,b=a.st,a.st.hero
local o,bQ=P[i.n],a.st.day//7
local e={{'h',a.People.name(o)},{'s',a.cap(G(aL:get(o.k)[1]))..' · '..y.name(c)}}e[#e+1]={'t',ca.fame(o)}e[#e+1]={'t',o.met==bQ and G(DK:get(o.h>=7 and 1 or o.h>=4 and 2 or 3))or d(-12646)}
if o.cut then e[#e+1]={'s',a.F(d(-12647),o.cut)}end
local cI=q.min+30>a.DAY and d(-12648)e[#e+1]={'b',d(-12649),function()q.min=q.min+30;o.met=bQ end,d(-12650),
o.met==bQ and d(-12651)or cI or nil}e[#e+1]={'b',d(-12652),function()o.tried=bQ
if a.rnd(10)+E.q(5)*2+(b.fame and b.fame[c.id]or 0)//20>=6 then
o.cut=4+a.rnd(4)+(9-o.h)//2
a.note(a.F(d(-12653),o.cut))
else a.note(d(-12654))end
end,nil,o.cut and d(-12655)or o.tried==bQ and d(-12656)or nil}return e
end
end
do
local a,d,s,zZz=Sim.coldEnv[3600]()
zOo[31]=function(e,ff,d2,hs)ff=math.max(0,ff)if d2()>ff then hs(ff)end
e[#e+1]={'img',282,function(t,h,m,r)local O=d2()s.round(h,m,r,48);s.mid(h,r,m+9,a.money(O*100),26,true)local function K(o,n,Gm,aY,a0)s.btn(h+o*90,m+58+n*56,Gm,46,aY,a0)end
local function ad(k,Ap)return function()local w=d2();hs(w>(ff-k)//Ap and ff or w*Ap+k)end end
for k=1,9 do K((k-1)%3,(k-1)//3,84,tostring(k),ad(k,10))end
K(0,3,84,'0',ad(0,10));K(1,3,84,'00',ad(0,100));K(2,3,84,d(-761),function()hs(d2()//10)end)
K(3,0,178,d(-762),function()hs(ff)end);K(3,1,178,d(-763),function()hs(ff//2)end)K(3,2,178,d(-764),function()hs(ff//10)end);K(3,3,178,d(-765),function()hs(0)end)
end}end
zOo[41]=function()if#s.stack>1 then s.stack[#s.stack]=nil;s.page=s.stack[#s.stack].page or 1;zZz.qA2,zZz.oS1={},0;s.lean(s.stack[#s.stack][1]);return true end
return false
end
end
do
local AD,E,FI,IE,J,M,N,R,S,X,a,aS,ac,ba,bh,bv,d,dB,e6,fR,fm,h1,jE,li,s,uA,y,zs,zZz=Sim.coldEnv[3622]()
zOo[32]=function(e,ff)s.pad(e,ff//100,function()return zZz.gX0//100 end,function(w)zZz.gX0=w*100 end)end
zOo[33]=function(A)local q,b,o=a.st,S(),fm()local c=E.town()local Y=o.of
local e
if A=='steal'then
if not Y or Y.c~=c.id then return{{'h',d(-7320)},{'t',d(-7321)}}end
local wh=N(0,c.gov)e={{'h',d(-7320)},{'s',d(-7322)..a.money(wh)},
{'t',Y.took>0 and a.F(d(-7323),a.money(Y.took))or d(-7324)}}
AD(e,wh)local a3=zZz.gX0*100//N(1,wh)e[#e+1]={'s',zZz.gX0<1 and' 'or a3>=50 and d(-7325)or a3>=15 and d(-7326)or a3>=3 and d(-7327)or d(-7328)}
e[#e+1]={'b',d(-7329)..a.money(zZz.gX0),function()local k=zZz.gX0
h1(d(-7329)..a.money(k)..'?',d(-7330),
d(-5987),function()zZz.gX0=0;return IE(c,Y,M(k,N(0,c.gov)))end)end,nil,zZz.gX0<1 and d(-766)or nil}else
local t=A=='great'and zZz.zf3
e={{'h',t and a.T(fR:get(t.k)[1])or d(-7331)},{'s',d(-7332)..a.money(b.cash)},
{'t',t and d(-7333)or d(-7334)}}
AD(e,N(0,b.cash))e[#e+1]={'b',d(-7335)..a.money(zZz.gX0),function()local k=zZz.gX0
zZz.gX0=0
if t then
a.pay('hero',{t.c,'biz'},k,'works')t.me=t.me+k//(40*R)aS(t,k*10//bv(q.towns[t.c],100))a.note(d(-7336))
else
a.pay('hero',{c.id,'gov'},k,'gift')local n=ac(c.id)n.g=M(1000000000,(n.g or 0)+k)bh(c.id,X(k*12//li(c),1,20))if Y and Y.c==c.id then Y.appr=M(100,Y.appr+X(k*4//li(c),0,6))end
a.note(k*2>=li(c)and d(-7337)or d(-7338))
end
s.back()end,nil,zZz.gX0<1 and d(-766)or nil}end
return e
end
zOo[63]=function()local o=a.st.civ;return o and o.of end
zOo[64]=function()local b,Y=S(),jE()
local c=E.town()local e={{'h',d(-7309)}}if not Y or Y.c~=c.id then e[2]={'t',d(-7344)};return e end
e[2]={'s',a.F(d(-7345),a.money(b.cash),a.money(Y.took))}
local P=zs(c)if#P==0 then e[3]={'t',d(-7346)};return e end
if zZz.pv4>#P then zZz.pv4=1 end
e[#e+1]={'t',d(-7347)}
local t={'g'}for g,D in ipairs(P)do local p=a.st.towns[D[1]];t[#t+1]={y.name(p)..', '..J.natName(J.natOf(p)),function()zZz.pv4=g end,zZz.pv4==g}end
e[#e+1]=t
e[#e+1]={'t',d(-7348)}local kD=e6:get('way')for g=1,3 do
local x=dB(c,g)e[#e+1]={'b',(zZz.uB5==g and'[x] 'or'[  ] ')..a.T(kD[g][1]),function()zZz.uB5=g end,x>0 and a.money(x)or d(-3999)}
e[#e+1]={'s',a.T(kD[g][2])..' '..d(-7349)..ba(uA(Y,g))..'.'}end
local as,g=P[zZz.pv4][1],zZz.uB5
e[#e+1]={'b',d(-7350),function()h1(d(-7351),y.name(a.st.towns[as])..'. '..a.F(d(-7352),ba(uA(Y,g))),
d(-7350),function()return FI(c,Y,as,g)end)end,nil,b.cash<dB(c,g)and a.F(d(-256),a.money(dB(c,g)))or nil}return e
end
end
do
local G,a,d,kq=Sim.coldEnv[3647]()
zOo[38]=function()local b=a.st.hero
local e={{'h',d(-12753)},{'s',d(-13114)}}for B,g in ipairs({'honest','crook','kind','cruel','brave','coward','generous','greedy','diligent','lazy','careful','reckless','loyal','faithless','modest','vain'})do
local k=a.Self.trail(g)if k>0 then e[#e+1]={'r',a.T(kq[g]),'+'..k}end
end
local lH=b.acts or{}for j=#lH,1,-1 do
local i=lH[j]e[#e+1]={'s',(a.st.y0+i.day//336)..' · '..G.name(a.st.towns[i.town])..' · '..a.T(kq[i.k])..' '..((i.n>0 and'+'or'')..i.n)}
end
return e
end
end
do
local E,G,S,_,a,aJ,ak,ba,cU,d,dA,h1,s,x3,yp=Sim.coldEnv[3631]()
zOo[39]=function(cJ)local H,bD=dA(),_()local v=H.d
if cJ==0 then return h1(d(-10653),d(-10654),d(-10655),2)end
if cJ then
local r=ak:get(cJ)return h1(G(r.t)..'?',G(r.x)..d(-10656)..a.money(r.cost*40)..'.',d(-10657),1,cJ)end
if not v then
local e={{'h',d(-10658)},{'s',d(-10659)},
{'t',d(-10660)}}if(H.free or 0)>bD then e[4]={'t',d(-10661)..H.free-bD..'.'};return e end
for g=1,6 do
local r,b4=ak:get(g),nil
for B,p in ipairs(H.past)do b4=b4 or p[1]==g end
e[#e+1]={'b',G(r.t),cU(14,'dream',g),d(-10662)..a.money(r.cost*40),b4 and d(-10663)or r.last and E.age()>r.last-8 and d(-10664)or nil}
e[#e+1]={'s',G(r.x)}end
return e
end
local r=ak:get(v.k)if v.st then
local bp=336-bD+v.e
return{{'h',G(r.t)},{'s',G(ak:get(37).t[v.st])},{'t',aJ(ak:get(30+v.k)[v.st],v.p)},bp>0 and{'t',d(-10665)..bp..'.'}or{'b',d(-10666),cU(6)}}
end
local o,hc,e7=r.ch[v.ch],yp(v)local en=10-bD+v.did
local e={{'h',G(r.t)},{'s',d(-1575)..v.ch..d(-10667)},{'h',G(o[1])},{'t',aJ(o[2],v.p)},bD<v.rest and{'note',d(-10668)..v.rest-bD..d(-10669)}
or{'bar',d(-5703),v.pr},{'img',#hc*26+4,function(t,h,m)for j,p in ipairs(hc)do
local bu=m+(j-1)*26
x3(t,h,bu,p[2]>=p[3],p[1])s.text(h+296,bu,p[3]==1 and(p[2]>=1 and d(-10670)or d(-4587))or p[4]and a.money(p[2])..' / '..a.money(p[3])or p[2]..' / '..p[3],18)
end
end}}if bD<v.rest then
elseif v.pr>=100 then e[7]=e7 and{'b',d(-10671),cU(5,1)}or{'t',d(-10672)}elseif en>0 then e[7]={'s',d(-10673)..en}
else
e[7]={'b',G(r.w),cU(4,1)}e[8]={'s',d(-10674)}e[9]={'b',G(r.b[1]),cU(4,2)}e[10]={'s',d(-10675)..G(ak:get(42).odds[(100-ba(v))//20+1])..d(-10676)}
end
e[#e+1]={'s',d(-10677)}e[#e+1]={'g',{a.money(400),cU(3,400)},{a.money(4000),cU(3,4000)},{a.money(40000),cU(3,40000)}}e[#e+1]={'b',v.auto and d(-10678)or d(-10679),cU(8,v)}
if v.k==2 and S().town~=v.c then e[#e+1]={'b',d(-1586),cU(14,'trip',v.c)}end
e[#e+1]={'b',d(-10680),cU(14,'dream',0)}return e
end
end
do
local N,R,a,aa,d,ek,y=Sim.coldEnv[3654]()
zOo[40]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-13518)}}local P={}for B,D in ipairs(b.prom or{})do
local f=ek(D.w)if f then P[#P+1]={D.due,(D.k=='money'and d(-13519)..a.money(D.sum*R)or d(-13520)..y.name(q.towns[f.town]))..' · '..aa.name(f)}end
end
for B,D in ipairs(q.talk and q.talk.owed or{})do
if D.due then P[#P+1]={D.due,d(-13521)..a.money(D.full or D.amt or 0)}end
end
table.sort(P,function(i,o)return i[1]<o[1]end)if#P==0 then e[#e+1]={'t',d(-13522)}end
for B,u in ipairs(P)do e[#e+1]={'r',u[2],a.F(d(-13523),N(0,u[1]-q.day))}end
if b.inc and#b.inc.wait>0 then
e[#e+1]={'h',d(-13524)}local jF={}for j,i in ipairs(b.inc.wait)do jF[j]=i end
table.sort(jF,function(i,o)return i.due<o.due end)for B,i in ipairs(jF)do
e[#e+1]={'t',a.F(d(-13525),N(0,i.due-q.day),a.T(a.Incidents.deck:get(i.id)[3]))}end
end
local k=0
for B,l in ipairs(b.sec or{})do if not l.pub then k=k+1 end end
if k>0 then e[#e+1]={'s',a.F(d(-13526),k)}end
return e
end
end
do
local G,a,ak,d,d2,hK,lB,s,wU=Sim.coldEnv[3632]()
zOo[42]=function(w)if type(w)=='table'then return d(w[1],w[2])end return w or''end
zOo[43]=function(g)local j=lB:find(' '..g..' ',1,true);return j and ak:get(select(2,lB:sub(1,j):gsub('%S+',''))+1)end
zOo[44]=function()local u=hK()local v=d2('er_'..u[1])local e={{'h',G(v.t)..' · '..a.year()},{'t',G(v.x)},{'gap',6},{'s',d(-12042)}}
for B,n in ipairs(v.r)do e[#e+1]={'t','— '..G(n)}end
local L=a.st.ech and a.st.ech.lend
if L then e[#e+1]={'note',d(-12043)..a.money(L.v)..d(-12044)}end
local bD={}for z in('war epidemic crisis boom flood building fair harvest strike'):gmatch('%a+')do if a.Press.active(z,a.st.hero.town)then bD[#bD+1]=a.lower(G(a.Press.KINDS:get(z).t))end end
if bD[1]then e[#e+1]={'s',d(-1583)..table.concat(bD,', ')..'.'}end
e[#e+1]={'img',60,function(t,h,m)local j=0
for Jz in('|'..wU):gmatch('|%a+ (%d+)')do
j=j+1
local bb=h+4+(j-1)*49
t:rect(bb,m+8,40,22)for C=4,j==u.i and 36 or 0,4 do t:line(bb+C,m+10,bb+C-2,m+28)end
if j<u.i then t:line(bb+4,m+19,bb+36,m+19)end
s.text(bb-2,m+36,Jz,14)end
end}if u.i<9 then e[#e+1]={'t',d(-12045)}end
return e
end
end
do
local a,ah,d,jg,uk,yR=Sim.coldEnv[3637]()
zOo[45]=function()local q,b=a.st,a.st.hero
local c=b and q.towns[b.town]local aa=a.Press and a.Press.active
local m,F,O=a.year(),{},5
local function ad(w,go,fA)O=O+w;F[#F+1]={w,{go,fA}}end
if aa and c then
if aa('war',c.id)then ad(200,'война','the war')end
if aa('harvest',c.id)then ad(15,'неурожай','the failed harvest')end
if aa('crisis',c.id)then ad(-30,'кризис','the crisis')end
if aa('boom',c.id)then ad(5,'хорошие времена','the good times')end
end
if m>=1930 and m<1936 then ad(-20,'великая депрессия','the depression')end
if m>=1939 and m<1947 then ad(30,'карточки и дефицит','rationing and shortages')end
local b0=c and a.Towns and a.Towns.capital and a.Towns.capital(c)
if b0 and(b0.state or 0)<0 then ad(15,'долги казны страны','the country\'s debts')end
return O,F
end
zOo[46]=function(w)local i=math.abs(w)return(w>0 and'+'or w<0 and'-'or'')..i//10 ..(i%10>0 and(a.ru and','or'.')..i%10 or'')..' %'end
zOo[47]=function(...)local e=yR(...)local q=a.st
local f,r=q.px or 10000,q.wx or 10000
local B,aR=uk()local P={}for B,u in ipairs(aR)do P[#P+1]=a.T(u[2])end
table.insert(e,2,{'r',d(-12694),jg.pct((f-10000)//10)})
table.insert(e,3,{'r',d(-12695),jg.pct((r-10000)//10)})table.insert(e,4,{'s',#P>0 and ah(d(-12696),table.concat(P,', '))or d(-12697)})
return e
end
end
do
local BS,a,d,iM,jS,ji,s,uQ,y=Sim.coldEnv[3611]()
zOo[48]=function(i)local q,b=a.st,a.st.hero
local a_,g3=uQ()local e={{'h',d(-859)}}if#g3==0 then e[#e+1]={'t',d(-1736)};return e end
if not i and#g3>1 then
for B,c in ipairs(g3)do e[#e+1]={'b',y.name(c),function()s.go('estates',c.id)end,a.F(d(-1737),#a_[c.id]+(b.home and b.home.flat and b.home.town==c.id and 1 or 0))}end
return e
end
local c=q.towns[i or g3[1].id]e[#e+1]={'s',y.name(c)}
local ae=b.home
if ae and ae.flat and ae.town==c.id then
e[#e+1]={'b',a.F(d(-1010),ae.flat),s.link('home')}end
for B,j in ipairs(a_[c.id]or{})do
local g,f=y.at(c,j)local bj=b.town==c.id
if not g then
e[#e+1]={'b',d(-917),function()if bj then s.go('spot',j)else a.note(d(-1738))end end}
else
local cw=y.condOf(f)>0 and ji:index(g.id)e[#e+1]={'g',{a.T(g.name),function()if cw then if bj then iM(c,j)end;s.go('house',{t=c.id,i=j,own=true})elseif bj then s.go('spot',j)else a.note(d(-1739))end
end},{d(-1740),function()s.mapAt(c,j)end}}local K=a.Biz and a.Biz.of and a.Biz.of(c,j)if K then e[#e][4]={d(-1741),function()s.go('biz_one',K)end}end
e[#e+1]={'s',g.cap>0 and y.condOf(f)>0 and BS(c,j,jS(c,j))..'.'or y.condOf(f)==0 and d(-1742)
or a.F(d(-1743),y.condOf(f))}end
end
return e
end
end
do
local Ax,Ay,E,G,R,S,a,cG,d,dI,dt,gH,jX,kl,s,wv=Sim.coldEnv[3612]()
zOo[49]=function(g)local dl=a.W.NATIONS;return dl[(g+a.st.seed)%#dl+1]end
zOo[50]=function(l)
local cg=s.wrap(l,20,446)return{'img',#cg*26+2,function(t,h,m)for j,L in ipairs(cg)do s.bold(h,m+(j-1)*26,L,20)end end}end
zOo[51]=function()return{'img',14,function(t,h,m,r)t:line(h-2,m+6,h+r+2,m+6)end}end
zOo[52]=function()local a1,b,c=dI(),S(),E.town()local e={{'h',d(-2250)}}for B,bc in ipairs(a1.ev)do
local g=jX:get(bc.k)local bj=kl(bc,c.id)e[#e+1]=dt(G(g.t)..' · '..G(wv(bc)))e[#e+1]={'t',G(g.e)}
e[#e+1]={'s',a.F(d(-2251),bc.left)..(bj and''or' '..d(-2252))}if bc.k=='building'and bj then
e[#e+1]={'b',cG(G(g.o[1][1])),function()Ay(g.o[1],b,c);a.note(d(-2253));a.save()end,nil,Ax(g.o[1],b,c)}
elseif not bj and bc.town>0 then
e[#e+1]={'b',d(-2254),function()s.go('trip',bc.town)end}end
e[#e+1]=gH()end
if#a1.ev==0 then e[#e+1]={'t',d(-2255)}end
return e
end
zOo[53]=function(D,b,c)local o=D.fx and D.fx.cash
if D.sp=='site'then
if b.did.site==a.st.day then return d(-468)end
if c.gov<o*R then return d(-1923)end
o=nil
end
if D.need and b.energy<D.need then return d(-1924)end
if o and o<0 and b.cash<-o*R then return d(-226)end
end
end
do
local E,G,GP,M,R,S,a,aS,aa,ah,au,bZ,d,dG,dz,eR,gR,gk,iS,k7,nD,py,rQ,rU,rj,s,uZ,vi,y=Sim.coldEnv[3615]()
zOo[55]=function()local b=S();return b.home and b.home.town==b.town end
zOo[56]=function()local q,b,x=a.st,S(),ah()local p=gk()local e=au.tree()table.insert(e,2,{'g',{d(-3953),s.link('legacy')},{d(-3954),s.link('testament')}})e[1]={'h',d(-986)..(x.gen>1 and' · '..d(-3955)..x.gen or'')}
if p then
e[#e+1]={'bar',aa.name(p)..d(-3956),p.love}GP(e,b,x,p)else
e[#e+1]={'t',d(-3957)}
e[#e+1]={'b',d(-999),s.link('people')}end
for j=6,#x.kids do
local g=x.kids[j]e[#e+1]={'b',gR(g)..', '..eR(g),function()s.go('kid',j)end,g.away and d(-3958)or d(-3959)}end
local hy,fI,aB,ob=rj(b,x,p)
if hy+fI+aB+ob>0 then
e[#e+1]={'s',a.F(d(-3960),a.money(fI),(hy+1)//2)}if aB+ob>0 then
local a4={}if aB>0 then a4[1]=a.F('{1} — {2}',bZ(p),a.money(vi(a.st.towns[p.town],aB)))end
for B,g in ipairs(x.kids)do if g.work then a4[#a4+1]=a.F('{1} — {2}',G(rQ(g)),a.money(vi(a.st.towns[g.wt],uZ(b,g))))end end
e[#e+1]={'s',d(-3961)
..table.concat(a4,', ')..'.'}end
if x.kids[1]then e[#e+1]={'s',d(-3962)}end
end
local c=E.town()if y.has(c,'heal2')and#x.kids<5 and iS()and(b.home.own or p and p.mate>=2)then
e[#e+1]={'b',d(-3963),function()x.adopt=q.day
local dX=a.rnd(2)==1
aS('adopt',{nm=py(dX,a.rnd(12)),f=dX,m=3+a.rnd(6)})end,a.money(25*R),E.held(b)or x.adopt and q.day-x.adopt<30 and d(-3964)or nil}
end
return e
end
zOo[57]=function(t,h,m,r,b,i,e,a0)if a0 then s.round(h,m,r,b);s.hit(h,m,r,b,a0)else t:rect(h,m,r,b)end
s.bold(h+5,m+3,i,17)if e then s.text(h+5,m+24,e,15)end
end
zOo[58]=function()local b,x=S(),ah()local p=gk()local cr={}
for k=1,2 do cr[#cr+1]=k7(k)end
local dO=x.kids
local k=M(5,#dO)local e={{'h',d(-4011)..(x.gen>1 and' · '..d(-3955)..x.gen or'')},{'img',(cr[1]and 80 or 0)+56+(k>0 and 100 or 0),function(t,B,m)local cu=118
if cr[1]then
local r=464//#cr
s.text(14,m,d(-4012),16);m=m+22
for j,f in ipairs(cr)do
local h=8+(j-1)*r
dG(t,h,m,r-18,46,aa.name(f),dz(f.age))if j<#cr then t:line(h+r-18,m+23,h+r,m+23)end
end
cu=8+(#cr-1)*r+(r-18)//2
t:line(cu,m+46,cu,m+58);m=m+58
end
t:line(cu,m,118,m);t:line(118,m,118,m+4);m=m+4
dG(t,8,m,220,48,E.name(b),dz(E.age())..d(-4013))if p then
dG(t,252,m,220,48,aa.name(p),dz(p.age)..' · '..(p.mate<3 and G(nD[p.mate])or p.f and d(-4014)or d(-4015)),function()s.go('person',p)end)
t:line(228,m+21,252,m+21);t:line(228,m+27,252,m+27)else s.text(256,m+14,d(-4016),17)end
m=m+48
if k==0 then return end
local r=464//k
local aQ=p and 240 or 118
t:line(aQ,m,aQ,m+12);t:line(8+r//2-4,m+12,8+(k-1)*r+r//2-4,m+12)m=m+12
for j=1,k do
local g,h=dO[j],8+(j-1)*r
local bo=h+r//2-4
t:line(bo,m,bo,m+8)dG(t,h,m+8,r-8,k<=3 and 66 or 48,gR(g),dz(eR(g)),function()s.go('kid',j)end)if k<=3 then s.text(h+5,m+52,eR(g)<7 and d(-3959)or rU(g),14)end
end
end}}a.Pulse.tree(e,b)
if x.gk and x.gk[1]then
local b2={}for B,t in ipairs(x.gk)do b2[#b2+1]=gR(t)..', '..eR(t)end
e[#e+1]={'s',d(-4017)..table.concat(b2,'; ')..'.'}end
if#dO>5 then e[#e+1]={'s',d(-4018)..(#dO-5)..d(-4019)}end
if k==0 then
e[#e+1]={'t',p and d(-4020)or d(-4021)}
end
return e
end
end
do
local a,aa,d,s,tT=Sim.coldEnv[3660]()
zOo[59]=function(e,b)for B,f in ipairs(b.pp)do
if f.sibling then e[#e+1]={'b',aa.name(f),function()s.go('person',f)end,f.f and d(-15803)or d(-15804)}end
end
if b.pred then e[#e+1]={'s',(b.pred=='heart'and d(-15821)or d(-15822))..
d(-15823)}end
if b.talent then e[#e+1]={'s',d(-15824)}end
for B,n in ipairs(a.st.heritage or{})do
e[#e+1]={'t',(n.person and aa.name(n.person)or n.who)..(n.heir and' → '..a.T(tT[n.heir])or'')
..((n.firms or 0)>0 and d(-15825)..' '..n.firms or'')}end
e[#e+1]={'g',{d(-3953),s.link('legacy')},{d(-3954),s.link('testament')}}end
end
do
local G,M,R,S,a,bN,cG,ck,d,gr,kP,nI,o3,s=Sim.coldEnv[3610]()
zOo[60]=function(b)local F={}for B,g in ipairs({'scar','shell','record','foreign'})do
if b.traits and b.traits[g]and kP[g]then F[#F+1]={G(kP[g][1]),G(kP[g][2])}end
end
local dk=a.BodyParts
if dk and b.body then
for B,L in ipairs(dk.lines(b))do if L[3]then F[#F+1]={L[1],L[2]}end end
local cF=dk.closed(b)if cF~=''then F[#F+1]={d(-1559),cF}end
end
local aV=a.Self
if aV and a.st.hero==b then
local c=a.Hero.town()local a4={}for B,f in ipairs(aV.regardParts(c))do a4[#a4+1]=f[2]..(f[1]>0 and' +'or' ')..f[1]end
F[#F+1]={a.F(d(-1560),aV.meetWord(aV.regard(c))),
#a4>0 and d(-1561)..table.concat(a4,', ')..'.'or d(-1562)}local O,k=0,{}for B,i in ipairs(aV.assets(b))do O=O+i[2];k[i[1]]=(k[i[1]]or 0)+1 end
local bV,j={},0
for eH in d(-1563):gmatch('[^|]+')do
j=j+1
local o=k[({'home','house','plot','biz','car','paper'})[j]]if o then bV[#bV+1]=o>1 and eH..' '..o or eH end
end
F[#F+1]={a.F(d(-1564),a.money(O)),(#bV>0 and a.cap(table.concat(bV,', '))..'. 'or'')..d(-1565)}
local aJ={}local IU=aV.tags(b)local r,j=d(-1566),0
for eH in r:gmatch('[^|]+')do
j=j+1
if IU[({'honest','crook','kind','cruel','brave','coward','generous','greedy'})[j]]then aJ[#aJ+1]=eH end
end
if#aJ>0 then F[#F+1]={d(-1567),a.cap(table.concat(aJ,', '))..'.'}end
end
return F
end
zOo[61]=function()local b=S()local l,o=a.st.story,bN.chapter()local e={{'h',d(-1582)},{'s',bN.originTitle()or''}}if l and o then
e[#e+1]={'gap',6}e[#e+1]={'t',G(bN.def().t)}e[#e+1]={'s',ck(gr(o))}
if not l.pend then e[#e+1]={'note',d(-1583)..bN.aimText()}end
if l.off then
e[#e+1]={'b',d(-1584),function()l.off=false;if l.ch==1 and not l.pend and not l.wk then l.pend=true end;bN.tick()end}elseif not l.ended then
if l.pend then e[#e+1]={'b',d(-1585),s.link('story')}end
if l.cid and l.cid~=b.town and o.aim and G(nI(o,l)):find('{c}',1,true)then
e[#e+1]={'b',d(-1586),function()s.mapAt(a.st.towns[l.cid])
end}end
e[#e+1]={'b',d(-1587),function()l.off=true end}end
end
local aG=a.st.tale
if aG and o3[aG.id]and(not l or l.ended or l.off or l.pend)then
e[#e+1]={'b',a.F(d(-1588),G(o3[aG.id]().t)),function()
a.st.tale=l and not l.ended and l or nil
a.st.story=aG;aG.off=nil
bN.tick()end}end
if b.debt then
e[#e+1]={'gap',6}e[#e+1]={'r',d(-1589),a.money(b.debt)}e[#e+1]={'b',a.F(d(-1590),a.money(M(b.debt,10*R))),bN.repay,nil,b.cash<=0 and d(-1591)or nil}
end
for B,cH in ipairs(bN.traitLines(b))do
e[#e+1]={'gap',6};e[#e+1]={'t',cH[1]};e[#e+1]={'s',cG(cH[2])}end
if b.things then
for z,k in pairs(b.things)do if k and z<=17 then e[#e+1]={'r',d(-1592),a.cap(a.Things.name(z))}end end
end
return e
end
end
do
local V,a,d,s,y=Sim.coldEnv[3606]()
zOo[62]=function(i)local q,b=a.st,a.st.hero
local c=i and q.towns[i.t]local g=c and y.at(c,i.i)if not g or not y.roomAt(c,i.i)then return{{'h',d(-1006)},{'t',d(-1007)}}end
local O=V.flatPrice(c,i.i,i.n)local function pc()if b.cash<O then a.note(d(-1008));return false end
V.sellFlat(b)a.pay('hero',{c.id,'biz'},O,'build')b.home={town=c.id,plot=i.i,flat=i.n}a.note(d(-1009))
s.back()return true
end
local e={{'h',a.F(d(-1010),i.n)},{'t',a.T(g.name)..', '..y.name(c)..a.F(d(-1011),y.condOf(c.plots[i.i]))},{'r',d(-953),a.money(O)},
{'r',d(-1012),a.money(V.flatFee(c,i.i,i.n))..d(-825)},{'s',d(-1013)}}
local aO={'g'}for k=2,4 do aO[#aO+1]={a.F(d(-1014),k),function()i.n=k end,i.n==k}end
e[#e+1]=aO
local dD=b.town~=c.id and d(-944)or b.home and b.home.own and d(-1015)or nil
e[#e+1]={'b',a.F(d(-1016),a.money(O)),pc,nil,dD or b.cash<O and d(-1008)or nil}if a.Money and not dD then e[#e+1]=a.Money.creditRow('h',O,pc)end
return e
end
end
do
local E,G,M,N,R,S,X,_,a,aJ,aa,ak,b3,ba,d,dT,dw,eb,g1,k1,mt,nM,pe,qW,s,sI,y=Sim.coldEnv[3629]()
zOo[66]=function(w,i,l,g)
local hv=a.Story.sums(G(w))if hv:find('{',1,true)then
local ab=aa.name(i)local t,bA=pe(ab:match('^%S+'),i.f)local A=i.m
A=type(A)=='number'and a.money(A)or a.Story.sums(G(A)or'')hv=hv:gsub('{(%a)}',{n=ab,g=t,v=bA,m=A,s=a.money(l or 0),k=tostring(g or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return(hv:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))end
zOo[67]=function(p,u)local k=p[1]+((p[2]or 0)>0 and(E.q(p[2])+5)*p[3]or 0)+((p[4]or 0)>0 and(E.q(p[4])+5)*p[5]or 0)if u then k=k-((p[6]or 0)>0 and u.h//p[6]or 0)+((p[7]or 0)>0 and u.d//p[7]or 0)-(p[8]or 0)*u.r end
return X(k,5,92)end
zOo[68]=function(g)local dN,c,b,v=g=='e',a.st.ties,S(),_()local h=c and c[g]local e={{'h',dN and d(-9626)or d(-2751)}}if not h then e[2]={'t',dN and d(-9627)or d(-9628)};return e end
local f=g1(g)local p,i,o=f or mt(h),mt(h,f),nil
e[2]={'img',104,function(t,bb,a_)a.Face.who(t,bb,a_,0.85,p)s.bold(bb+104,a_+6,aa.name(p),20)s.text(bb+104,a_+34,a.cap(G(b3(h)))..', '..(h.over or a.year())-h.by..d(-9629),17)s.text(bb+104,a_+58,dw(h,f),16)
end}if dN then
if not h.st then e[3]={'bar',d(-9630),h.h};e[4]={'bar',d(-9631),h.d}end
e[#e+1]={'t',aJ(ak:get(2)[h.why],i)}elseif f then
o=y.name(a.st.towns[f.town])e[3]={'s',d(-9632)..o..(f.wed and d(-9633)..f.wed or'')}
e[4]={'bar',d(-9634),f.rel}end
for k=#h.hist,N(1,#h.hist-2),-1 do local n=h.hist[k];e[#e+1]={'s',n[1]..'  '..d(n[2],n[3])}end
if h.st or not f then
if not dN then e[#e+1]={'t',h.st=='dead'and d(-9635)
or d(-9636)}end
return e
end
if(h.away or 0)>v then e[#e+1]={'t',a.F(d(-9637),a.year()+(h.away-v)//336)};return e end
e[#e+1]={'s',dN and d(-9638)or h.me and d(-9639)..a.money(h.me)or''}local en=(dN and 28 or 14)-v+(h.did or-99)local an=en>0 and a.F(d(-9640),en)
or b.jail and d(-9641)or(b.army or a.st.way)and d(-9642)or a.st.min+120>a.DAY and d(-466)or nil
i.v=h.me
for j,D in ipairs(ak:get(dN and 28 or 45))do
if dN or j<6 or h.me then
local ap=dN and(D.cost and nM(2,12)*h.r or 0)or sI(D,i)local k=D.q and ba(D.q,h)or 100
local gx=D.here and f.town~=b.town and a.F(d(-9643),o)
e[#e+1]={'b',G(D[1]or ak:get(46)[h.k][1]),function()k1(g,j,i,dN and ap or 0)end,dN and(ap>0 and a.money(ap)..' · 'or'')..G(ak:get(47).odds[k>=100 and 1 or k>=70 and 2 or k>=50 and 3 or k>=30 and 4 or k>=15 and 5 or 6])or gx and d(-9644)or j==4 and d(-9645)..a.money(({40,120,350,900})[h.r]*R)..d(-9646)
or D.pay and a.money(ap)or d(-9647),dN and h.d<(D.need or 0)and a.F(d(-9648),D.need)or gx or an or(dN or D.pay)and ap>b.cash and dT(ap)or nil}end
end
return e
end
zOo[69]=function(w)if type(w)=='table'then return d(w[1],w[2])end return w end
zOo[70]=function(h)return ak:get(1)[h.p or h.k][h.r]end
zOo[71]=function(d4,cX)return N(cX,M(S().cash//R*d4//100,50000))*R end
zOo[72]=function(D,i)if D.n then return D.n*R end
if D.b then return nM(D.b[1],D.b[2])end
if D.wk then local B,aB=eb();return(aB or 400)*D.wk//100 end
return(i.v or 0)*(D.k or 100)//100
end
zOo[73]=function(h,f)return{f=h.f,n=h.n,s=h.s,age=qW(h),c=f and f.town or S().town,lt=h.p and'e'or'f'}end
zOo[74]=function(h,f)local o,v=f and f.rel or 0,_()local b=h.h or 0
return G(ak:get(47).mood[h.p and(h.st=='dead'and 1 or h.st=='shot'and 2 or h.st=='kin'and 3 or h.st and 4 or(h.away or 0)>v and 5 or(h.quiet or 0)>v and 6
or b>=75 and 7 or b>=45 and 8 or b>=20 and 9 or 10)or h.st=='dead'and 11 or h.st and 12 or o>=80 and 13 or o>=55 and 14 or o>=30 and 15 or 16])
end
end
Sim.ov=zOo error('',0)
