local zOo={}
do
local J,a,zZz=Sim.coldEnv[3587]()
zOo[1]=function(aQ)
if zZz.A72==aQ and zZz.A60==a.st.day and zZz.dd1 then return zZz.dd1 end
local al,bQ={[aQ]=0},{}while true do
local Z
for z,v in pairs(al)do if not bQ[z]and(not Z or v<al[Z]or v==al[Z]and z<Z)then Z=z end end
if not Z then break end
bQ[Z]=true
for B,n in ipairs(J.roadsOf(Z))do
local cb=n[1]==Z and n[2]or n[1]local A
for B,b0 in ipairs(J.MODES)do
local aF=J.leg(n,b0)if aF and(not A or aF<A)then A=aF end
end
if A and(not al[cb]or al[Z]+A<al[cb])then al[cb]=al[Z]+A end
end
end
zZz.A72,zZz.A60,zZz.dd1=aQ,a.st.day,al
return al
end
end
do
local Ac,BH,G,a,aZ,ak,d,s=Sim.coldEnv[3643]()
zOo[2]=function(c)local b=a.st.hero
local cC=a.Civic.scales(c)local n={id=c.id,jobs=0,pay=0,same=0,kin=0,care=cC.care,safe=cC.safe,hospital=G.has(c,'heal2')}local C=b.job
local hY=C and a.Body.jobCraft(G.at(a.st.towns[C.town],C.plot))for B,w in ipairs(aZ.vacancies(c))do
if not aZ.unfit(w.tier,c,w.plot)then
n.jobs=n.jobs+1
if hY and hY==a.Body.jobCraft(G.at(c,w.plot))then n.same=n.same+1 end
n.pay=math.max(n.pay,a.Work.weekPay(b,{town=c.id,plot=w.plot,tier=w.tier}))end
end
n.pay=a.Funds.net(c,n.pay)local B,gX=G.rooms(c,b.home)
n.rent=gX
for B,f in ipairs(b.pp)do if(f.kin or f.mate)and f.town==c.id then n.kin=n.kin+1 end end
n.score={n.pay,-(n.rent or 100000000),(n.hospital and 20 or 0)+n.care,n.kin,hY and n.same or n.jobs,n.safe}return n
end
zOo[3]=function(z)
local c=a.st.towns[z]or aZ.town()local n,b=Ac(c),a.st.hero
local aF=a.W.reach(b.town)[c.id]local e={{'h',G.name(c)},{'r',d(-13043),tostring(n.jobs)},{'r',d(-13044),b.job and tostring(n.same)or'—'},
{'r',d(-13045),a.money(n.pay)},{'r',d(-13046),n.rent and a.money(n.rent)or'—'},{'r',d(-13047),n.care..'/10'..(n.hospital and d(-13048)or'')},{'r',d(-13040),n.safe..'/10'},{'r',d(-13038),tostring(n.kin)},
{'b',d(-973),function()s.go('local_history',c.id)end},{'b',d(-13049),function()s.mapAt(c)end}}if c.id==b.town then e[#e+1]={'b',d(-932),function()a.Work.resetTab();s.go('work')end}elseif aF then e[#e+1]={'b',d(-13050),function()s.go('trip',c.id)end,a.span(aF)}end
return e
end
zOo[22]=function(ii)if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget)end
local bO={}for B,c in ipairs(a.st.towns)do bO[#bO+1]=Ac(c)end
table.sort(bO,function(i,e)if i.score[ii]==e.score[ii]then return i.id<e.id end
return i.score[ii]>e.score[ii]end)return bO
end
zOo[23]=function(ii)ii=BH[ii]and ii or 1
local e={{'h',d(-852)}}for j=1,6,2 do
local bN={'g'}for C=j,j+1 do
bN[#bN+1]={C==5 and not a.st.hero.job and d(-13041)or a.T(BH[C]),function()s.stack[#s.stack][2]=C;s.page=1 end,ii==C}end
e[#e+1]=bN
end
e[#e+1]={'s',d(-13042)}for B,n in ipairs(ak.compare(ii))do
local b2=G.name(a.st.towns[n.id])if ii==4 then b2=b2..' · '..n.kin elseif ii==5 then b2=b2..' · '..n.score[5]elseif ii==6 then b2=b2..' · '..n.safe..'/10'end
local uS=n.jobs..' · '..(n.jobs>0 and a.money(n.pay)or'—')..' · '..(n.rent and a.money(n.rent)or'—')..' · '..n.care..'/10'..(n.hospital and' +'or'')e[#e+1]={'b',b2,function()s.go('city_card',n.id)end,uS}end
return e
end
end
do
local DU,E,E6,G,S,a,ag,ak,bV,c2,cF,cW,d,dw,gv,hR,l1,s,yx=Sim.coldEnv[3629]()
zOo[4]=function()local H=dw()local n,r,n3=H.relic,H.will,H.hon
local e={{'h',d(-10022)..E.name():match('%S+$')},{'s',d(-3955)..#H.heads+1},{'bar',d(-10023),(n3+100)//2,n3..''}}
if n then
e[4]={'s',d(-10024)..(n=='watch'and d(-10025)or n=='ring'and d(-10026)or d(-10027))}end
if r then
e[#e+1]={'t',(r.k=='rich'and d(-10028)..a.money(r.n)or r.k=='fame'and d(-10029)
or d(-10030))..d(-10031)..r.by..d(-10032)}end
e[#e+1]={'b',d(-10033),cW('legacy')}for j=#H.heads,1,-1 do
local p=H.heads[j]
e[#e+1]={'img',120,function(t,h,m,ir)s.round(h,m,ir,112)t:rect(h+8,m+6,92,100)a.Face.who(t,h+10,m+8,0.8,p)s.bold(h+114,m+10,c2(G(p.n),20,ir-122),20)s.text(h+114,m+38,c2(p.b..' — '..p.d..' · '..G(ak:get(23+p.k)[4]),18,ir-122),18)if p.w then l1('«'..G(p.w)..'»',h+114,m+64,ir-124,16,2)end
end}end
return e
end
zOo[34]=function(c)local k=0;for B in pairs(c)do k=k+1 end return k end
zOo[35]=function(t,h,m,n,gi)for x=gi and 1 or 4,4 do
local f={}for j=1,22 do f[j]=(j%2==1 and h or m)+DU[j]*n*x//400 end
t:polyline(f)end
end
zOo[36]=function(H)local b=S();return not H.dk and not b.dead and a.st.day-b.day0<=90 and#H.heads==0 end
zOo[37]=function()local H,q,O=dw(),ag().stars,ak:get(22)local cw,l=yx(H),O[H.dk]local e={{'h',d(-9979)},{'s',d(-9980)..bV(q)..d(-1576)..#O},
{'t',l and(H.ds==2 and d(-9981)or H.ds==1 and d(-9982)or d(-9983))..G(l[2])..'. '..cF(G(l[3]))or cw and d(-9984)
or d(-9985)}}for j,v in ipairs(O)do
local ab,bU=G(v[2]),cF(G(v[3]))e[#e+1]=hR(ab,bU,cw and gv(ab..'?',bU,d(-9986),E6,j),q[v[1]]and true or false)
end
return e
end
end
do
local E,a,d=Sim.coldEnv[3595]()
zOo[5]=function(o)return a.st.level==1 and o*3//4 or a.st.level==3 and o*3//2 or o
end
zOo[6]=function(b)if b.ill and b.ill.sev==2 then return d(-505)end
if not b.ill and b.health>=E.top()-10 then return d(-506)end
end
zOo[7]=function(b)if not b.ill and b.health>=50 then return d(-510)end end
end
do
local C2,C9,E,G,J,S,V,a,aC,ah,cE,cs,d,e1,gW,rl,s,uQ,y=Sim.coldEnv[3617]()
zOo[8]=function(c0)local c=E.town()if not y.has(c,c0 or'heal1')then return d(-4662)end
if a.Press and a.Press.active and a.Press.active('epidemic',c.id)and a.hash(a.st.seed,a.st.day,c.id,77)%100<45 then
return d(-4663)end
end
zOo[9]=function(z,h,aX,eT)local i=V.by[z]local ap=V.costOf(i,E.town(),0)
return{'b',aX or G(i.name),function()local Y=V.run(i,nil,h)if S().dead then a.forget();s.home('dead')elseif Y and eT then eT()end
end,(i.mins>0 and a.span(i.mins)or'')..(ap>0 and' · '..a.money(ap)or''),(V.can(i,nil,h))}end
zOo[10]=function()local u=aC.near('heal1')[1]if u and u[1]<=C2 then return a.st.towns[u[2]],u[1]end
end
zOo[11]=function()local B,A=rl();return 40+(A or 0)//6 end
zOo[12]=function(b)if y.has(E.town(),'heal1')then return d(-4674)end
if not rl()then return d(-4675)end
if b.ill and b.ill.sev==2 then return d(-4676)end
if not b.ill and not(b.inj and not b.inj.c)and b.health>=E.top()-10 then return d(-506)end
end
zOo[13]=function(b)if a.st.day-(b.bd and b.bd.free or-9)<7 then return d(-4682)end
if not b.ill and b.health>=E.top()-10 then return d(-506)end
if b.ill and b.ill.sev==2 and not y.has(E.town(),'heal2')then return d(-505)end
return cE()end
zOo[14]=function(c0)local aQ,F=S().town,{}local my=J.reach(aQ)for z,p in ipairs(a.st.towns)do
if z~=aQ and my[z]and y.has(p,c0)then F[#F+1]={my[z],z}end
end
table.sort(F,function(h,m)return h[1]<m[1]end)for j=#F,5,-1 do F[j]=nil end
return F
end
zOo[15]=function(ch)return s.tabs({d(-4755),d(-4756),d(-4757)},ch=='body'and 1 or ch=='clinic'and 2 or 3,
function(j)s.stack[#s.stack]={C9[j]}end)end
zOo[16]=function()local b,c=S(),E.town()local cP=b.ill
local e={{'h',d(-457)},uQ('clinic'),{'bar',d(-457),b.health},{'t',(cP and(cP.sev==2 and d(-4758)or d(-4759)..ah(d(-4760),math.max(1,cP.len-cP.days)))or d(-4761))},
{'s',y.name(c)..': '..(cE()or d(-4762))}}local function ae()a.save();s.home('hero')end
local xX=a.Money and a.Money.bill and a.Money.bill()or 0
e[#e+1]={'s',(xX>0 and ah(d(-4763),a.money(xX))or'')
..d(-4764)}if y.has(c,'heal1')then
e[#e+1]=cs('doctor',nil,d(-4765))
e[#e+1]=cs('queue')if b.inj and not b.inj.c then e[#e+1]=cs('cast')end
end
if cP and y.has(c,'medicine')then e[#e+1]=cs('medicine')end
if y.has(c,'heal2')then e[#e+1]=cs('ward',nil,nil,ae)end
local yE=not y.has(c,'heal1')and rl()if yE then e[#e+1]=cs('calldoc',nil,ah(d(-4766),y.name(yE)))end
e[#e+1]={'gap',8}e[#e+1]={'t',y.has(c,'heal1')and d(-4767)or d(-4768)}local bS=aC.near('heal1')local Je=cP and cP.sev==2 or b.health<=35
for B,u in ipairs(bS)do
e[#e+1]={'b',y.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,Je and d(-4769)or d(-2254)}
end
if not bS[1]then e[#e+1]={'s',d(-4770)}end
return e
end
zOo[24]=function()local b=S()local e={{'h',d(-4715)},{'s',d(-4716)}}
local U=e1:get('craft')for z=1,#U do
local cv=aC.craft(z)if cv>0 then
e[#e+1]={'bar',G(U[z]),cv}local a_=''for B,f in ipairs(b.pp)do if f.trade==z then a_=d(-16473)..a.People.name(f)end end
e[#e+1]={'s',gW(cv)..a_}end
end
if#e==2 then e[#e+1]={'t',d(-4717)}end
return e
end
end
do
local dD=Sim.coldEnv[3619]()
zOo[17]=function()for B,L in ipairs(dD().ln)do if L.k=='m'then return L.p end end return 0 end
end
do
local a=Sim.coldEnv[3591]()
zOo[18]=function(a4)if not a4 or#a4==0 then return''end
local D={}for j,f in ipairs(a4)do D[j]=type(f)=='table'and a.T(f[1])..f[2]or f end
return'('..table.concat(D,', ')..')'end
end
do
local Bg,E,U,W,a,a7,cs,d,dH,dj,dq,dv,gf,hu,s,zZz=Sim.coldEnv[3606]()
zOo[19]=function(h,m,r,b,a0)s.round(h,m,r,b);if a0 then s.hit(h,m,r,b,a0)end end
zOo[20]=function()return a7(function()dq(d(-1052))for g,aE in ipairs(s.wrap(d(-1067),20,444))do s.text(17,68+(g-1)*26,aE,20)end
gf(8,190,464,78)s.mid(8,464,212,U.code==''and d(-1053)or U.code..(#U.code<6 and'_'or''),30,true)for g=1,12 do
local h,m=8+(g-1)%3*157,292+(g-1)//3*88
if g==12 then hu(h,m,150,80,true,function()U.code=U.code:sub(1,-2)end)else
local l=g==10 and d(-1068)or g==11 and'0'or tostring(g)
cs(h,m,150,80,l,function()if g==10 then U.code=''elseif#U.code<6 then U.code=U.code..l end end)end
end
cs(8,722,464,66,d(-1035),function()s.back()end,true)end)end
zOo[26]=function(f)f.n,f.s,f.name=dH.dice(12),dH.dice(16),nil end
zOo[27]=function(f)local l=f.stats;return E.POINTS-(l[1]+l[2]+l[3]+l[4]+l[5]+l[6])end
zOo[28]=function(k)if not a.ru then return k..(k==1 and' year'or' years')end
local v,t4=k%10,k%100
return k..((v==1 and t4~=11)and' год'or(v>=2 and v<=4 and(t4<12 or t4>14))and' года'or' лет')
end
zOo[29]=function()local f=U.p or U.reroll()return a7(function()local bm=dj(f)dq(d(-769))gf(8,66,464,114)dH.draw(zZz.t0,18,70,0.95,f.look,f.age)s.bold(130,74,E.name(f),22)s.text(130,104,(f.sex==1 and d(-1017)or d(-1018))..' · '..dv(f.age),18)
cs(130,132,165,44,d(-1019),function()U.edit=E.name(f);U.lat=not a.ru;U.cap=false;s.go('letter')end)cs(300,132,164,44,d(-991),s.link('face'))s.hit(12,68,112,108,s.link('face'))cs(8,186,148,48,d(-1020),U.reroll)
cs(160,186,148,48,d(-1021),function()f.sex=3-f.sex;f.look=dH.random(f.sex);if not f.name then Bg(f)end end)cs(312,186,78,48,d(-1022),function()f.age=W(f.age-1,17,65)end)cs(394,186,78,48,d(-1023),function()f.age=W(f.age+1,17,65)end)
for j=1,6 do
local m=246+(j-1)*66
s.bold(14,m+6,a.T(E.STATS[j][1]),20)s.bold(186,m+5,tostring(f.stats[j]),22)local aR=a.T(E.STATS[j][2])if s.width(aR,16)<=204 then s.text(14,m+32,aR,16)else for g,aO in ipairs(s.wrap(aR,14,204))do if g<=2 then s.text(14,m+30+(g-1)*16,aO,14)end end end
cs(224,m,60,56,'-',function()f.stats[j]=math.max(1,f.stats[j]-1)end)for g=1,E.TOP do local h=278+g*15;if g<=f.stats[j]then s.fill(h,m+18,9,20)else zZz.t0:rect(h,m+18,9,20)end end
cs(410,m,60,56,'+',function()if bm<=0 then a.note(d(-1024))
elseif f.stats[j]<E.TOP then f.stats[j]=f.stats[j]+1
else a.note(d(-1025))end
end)end
if a.said then
s.paper(8,644,464,64);zZz.t0:rect(8,644,464,64);s.fill(8,644,5,64)
for g,aE in ipairs(s.wrap(a.said,18,440))do if g<=2 then s.text(22,650+(g-1)*26,aE,18)end end
else
s.mid(0,480,650,d(-1026)..bm,21,true)s.mid(0,480,680,d(-1027),16)
end
cs(8,722,148,66,d(-772),function()s.back()end)cs(164,722,308,66,d(-1028),function()if bm>0 and not f.warned then f.warned=true;a.note(d(-1029));return end
s.go('world')end,true)end)end
zOo[54]=function()local cQ=a.st and a.st.hero and not U.p
local f=cQ and a.st.hero or U.p
if not f then return{{'t',''}}end
return a7(function()local x=dH.parse(f.look)local a5=U.old and 70 or f.age or E.age()dq(d(-1036))zZz.t0:rect(144,62,192,206);dH.draw(zZz.t0,160,84,1.6,f.look,a5)cs(8,84,128,60,d(-1020),function()f.look=dH.random(f.sex or 1)end)
cs(344,84,128,60,U.old and d(-984)or d(-1037),function()U.old=not U.old end)for g,v in ipairs(dH.PARTS)do
local h,m=8+(g-1)%2*236,278+(g-1)//2*72
local function a_(k)x[g]=(x[g]-1+k)%v[2]+1;f.look=table.concat(x,'.')end
s.mid(h,228,m,a.T(v[1]),16)
hu(h,m+20,72,46,true,function()a_(-1)end)s.mid(h+72,84,m+33,x[g]..' / '..v[2],18,true)hu(h+156,m+20,72,46,false,function()a_(1)end)end
cs(8,724,464,64,d(-1035),function()U.old=nil;if cQ then a.save()end;s.back()end,true)end)end
end
do
local AK,E,P,a,y=Sim.coldEnv[3618]()
zOo[21]=function(b,T,oF)local c=a.st.towns[T.town]local aL=E.pay(c,T.tier,T.plot)
if T.tier>=2 and c.scarcity then aL=aL+aL*c.scarcity//100 end
local sR=aL+a.Body.craftBonus(y.at(c,T.plot),aL)oF=oF or(a.st.wk and a.st.wk.tempo)or 2
local jn=oF==3 and sR*15//100 or oF==1 and-(sR//10)or 0
if a.Career.spec(b,T)then jn=jn+aL*5//100 end
return P(0,sR+sR*AK(b,T.tier)//100+jn+(T.plus or 0))end
end
do
local zZz=Sim.coldEnv[3598]()
zOo[25]=function(k)zZz.dj0=(zZz.dj0*16807+11)%2147483647;return 1+zZz.dj0//7%k end
zOo[65]=function(f)local D={};for j=1,#f,2 do D[j],D[j+1]=100-f[j],f[j+1]end;return D end
end
do
local DH,E,G,W,a,aK,b9,d,hD,y=Sim.coldEnv[3635]()
zOo[30]=function(i)local c=i and a.st.towns[i.t]if not c then return{{'h',d(-12645)}}end
local O=hD(c)i.n=W(i.n or 1,1,#O)local q,b=a.st,a.st.hero
local o,bP=O[i.n],a.st.day//7
local e={{'h',a.People.name(o)},{'s',a.cap(G(aK:get(o.k)[1]))..' · '..y.name(c)}}e[#e+1]={'t',b9.fame(o)}e[#e+1]={'t',o.met==bP and G(DH:get(o.h>=7 and 1 or o.h>=4 and 2 or 3))or d(-12646)}
if o.cut then e[#e+1]={'s',a.F(d(-12647),o.cut)}end
local cH=q.min+30>a.DAY and d(-12648)e[#e+1]={'b',d(-12649),function()q.min=q.min+30;o.met=bP end,d(-12650),
o.met==bP and d(-12651)or cH or nil}e[#e+1]={'b',d(-12652),function()o.tried=bP
if a.rnd(10)+E.q(5)*2+(b.fame and b.fame[c.id]or 0)//20>=6 then
o.cut=4+a.rnd(4)+(9-o.h)//2
a.note(a.F(d(-12653),o.cut))
else a.note(d(-12654))end
end,nil,o.cut and d(-12655)or o.tried==bP and d(-12656)or nil}return e
end
end
do
local a,d,s,zZz=Sim.coldEnv[3599]()
zOo[31]=function(e,fc,dX,hp)fc=math.max(0,fc)if dX()>fc then hp(fc)end
e[#e+1]={'img',282,function(t,h,m,r)local N=dX()s.round(h,m,r,48);s.mid(h,r,m+9,a.money(N*100),26,true)local function K(o,n,Gi,aX,a0)s.btn(h+o*90,m+58+n*56,Gi,46,aX,a0)end
local function ad(k,Am)return function()local w=dX();hp(w>(fc-k)//Am and fc or w*Am+k)end end
for k=1,9 do K((k-1)%3,(k-1)//3,84,tostring(k),ad(k,10))end
K(0,3,84,'0',ad(0,10));K(1,3,84,'00',ad(0,100));K(2,3,84,d(-761),function()hp(dX()//10)end)
K(3,0,178,d(-762),function()hp(fc)end);K(3,1,178,d(-763),function()hp(fc//2)end)K(3,2,178,d(-764),function()hp(fc//10)end);K(3,3,178,d(-765),function()hp(0)end)
end}end
zOo[41]=function()if#s.stack>1 then s.stack[#s.stack]=nil;s.page=s.stack[#s.stack].page or 1;zZz.qw2,zZz.oP1={},0;s.lean(s.stack[#s.stack][1]);return true end
return false
end
end
do
local AA,E,FE,IA,J,M,P,R,S,W,a,a9,aS,ac,bf,bs,d,dx,e3,fP,fj,hZ,jA,ld,s,uy,y,zq,zZz=Sim.coldEnv[3621]()
zOo[32]=function(e,fc)s.pad(e,fc//100,function()return zZz.gV0//100 end,function(w)zZz.gV0=w*100 end)end
zOo[33]=function(A)local q,b,o=a.st,S(),fj()local c=E.town()local X=o.of
local e
if A=='steal'then
if not X or X.c~=c.id then return{{'h',d(-7320)},{'t',d(-7321)}}end
local wg=P(0,c.gov)e={{'h',d(-7320)},{'s',d(-7322)..a.money(wg)},
{'t',X.took>0 and a.F(d(-7323),a.money(X.took))or d(-7324)}}
AA(e,wg)local a3=zZz.gV0*100//P(1,wg)e[#e+1]={'s',zZz.gV0<1 and' 'or a3>=50 and d(-7325)or a3>=15 and d(-7326)or a3>=3 and d(-7327)or d(-7328)}
e[#e+1]={'b',d(-7329)..a.money(zZz.gV0),function()local k=zZz.gV0
hZ(d(-7329)..a.money(k)..'?',d(-7330),
d(-5987),function()zZz.gV0=0;return IA(c,X,M(k,P(0,c.gov)))end)end,nil,zZz.gV0<1 and d(-766)or nil}else
local t=A=='great'and zZz.ze3
e={{'h',t and a.T(fP:get(t.k)[1])or d(-7331)},{'s',d(-7332)..a.money(b.cash)},
{'t',t and d(-7333)or d(-7334)}}
AA(e,P(0,b.cash))e[#e+1]={'b',d(-7335)..a.money(zZz.gV0),function()local k=zZz.gV0
zZz.gV0=0
if t then
a.pay('hero',{t.c,'biz'},k,'works')t.me=t.me+k//(40*R)aS(t,k*10//bs(q.towns[t.c],100))a.note(d(-7336))
else
a.pay('hero',{c.id,'gov'},k,'gift')local n=ac(c.id)n.g=M(1000000000,(n.g or 0)+k)bf(c.id,W(k*12//ld(c),1,20))if X and X.c==c.id then X.appr=M(100,X.appr+W(k*4//ld(c),0,6))end
a.note(k*2>=ld(c)and d(-7337)or d(-7338))
end
s.back()end,nil,zZz.gV0<1 and d(-766)or nil}end
return e
end
zOo[63]=function()local o=a.st.civ;return o and o.of end
zOo[64]=function()local b,X=S(),jA()
local c=E.town()local e={{'h',d(-7309)}}if not X or X.c~=c.id then e[2]={'t',d(-7344)};return e end
e[2]={'s',a.F(d(-7345),a.money(b.cash),a.money(X.took))}
local O=zq(c)if#O==0 then e[3]={'t',d(-7346)};return e end
if zZz.pr4>#O then zZz.pr4=1 end
e[#e+1]={'t',d(-7347)}
local t={'g'}for g,D in ipairs(O)do local p=a.st.towns[D[1]];t[#t+1]={y.name(p)..', '..J.natName(J.natOf(p)),function()zZz.pr4=g end,zZz.pr4==g}end
e[#e+1]=t
e[#e+1]={'t',d(-7348)}local kz=e3:get('way')for g=1,3 do
local x=dx(c,g)e[#e+1]={'b',(zZz.uz5==g and'[x] 'or'[  ] ')..a.T(kz[g][1]),function()zZz.uz5=g end,x>0 and a.money(x)or d(-3999)}
e[#e+1]={'s',a.T(kz[g][2])..' '..d(-7349)..a9(uy(X,g))..'.'}end
local as,g=O[zZz.pr4][1],zZz.uz5
e[#e+1]={'b',d(-7350),function()hZ(d(-7351),y.name(a.st.towns[as])..'. '..a.F(d(-7352),a9(uy(X,g))),
d(-7350),function()return FE(c,X,as,g)end)end,nil,b.cash<dx(c,g)and a.F(d(-256),a.money(dx(c,g)))or nil}return e
end
end
do
local G,a,d,km=Sim.coldEnv[3646]()
zOo[38]=function()local b=a.st.hero
local e={{'h',d(-12753)},{'s',d(-13114)}}for B,g in ipairs({'honest','crook','kind','cruel','brave','coward','generous','greedy','diligent','lazy','careful','reckless','loyal','faithless','modest','vain'})do
local k=a.Self.trail(g)if k>0 then e[#e+1]={'r',a.T(km[g]),'+'..k}end
end
local lC=b.acts or{}for j=#lC,1,-1 do
local i=lC[j]e[#e+1]={'s',(a.st.y0+i.day//336)..' · '..G.name(a.st.towns[i.town])..' · '..a.T(km[i.k])..' '..((i.n>0 and'+'or'')..i.n)}
end
return e
end
end
do
local E,G,S,_,a,a9,aJ,ak,cU,d,dw,hZ,s,x2,yo=Sim.coldEnv[3630]()
zOo[39]=function(cJ)local H,bC=dw(),_()local v=H.d
if cJ==0 then return hZ(d(-10653),d(-10654),d(-10655),2)end
if cJ then
local r=ak:get(cJ)return hZ(G(r.t)..'?',G(r.x)..d(-10656)..a.money(r.cost*40)..'.',d(-10657),1,cJ)end
if not v then
local e={{'h',d(-10658)},{'s',d(-10659)},
{'t',d(-10660)}}if(H.free or 0)>bC then e[4]={'t',d(-10661)..H.free-bC..'.'};return e end
for g=1,6 do
local r,b3=ak:get(g),nil
for B,p in ipairs(H.past)do b3=b3 or p[1]==g end
e[#e+1]={'b',G(r.t),cU(14,'dream',g),d(-10662)..a.money(r.cost*40),b3 and d(-10663)or r.last and E.age()>r.last-8 and d(-10664)or nil}
e[#e+1]={'s',G(r.x)}end
return e
end
local r=ak:get(v.k)if v.st then
local bm=336-bC+v.e
return{{'h',G(r.t)},{'s',G(ak:get(37).t[v.st])},{'t',aJ(ak:get(30+v.k)[v.st],v.p)},bm>0 and{'t',d(-10665)..bm..'.'}or{'b',d(-10666),cU(6)}}
end
local o,g9,e4=r.ch[v.ch],yo(v)local eg=10-bC+v.did
local e={{'h',G(r.t)},{'s',d(-1575)..v.ch..d(-10667)},{'h',G(o[1])},{'t',aJ(o[2],v.p)},bC<v.rest and{'note',d(-10668)..v.rest-bC..d(-10669)}
or{'bar',d(-5703),v.pr},{'img',#g9*26+4,function(t,h,m)for j,p in ipairs(g9)do
local br=m+(j-1)*26
x2(t,h,br,p[2]>=p[3],p[1])s.text(h+296,br,p[3]==1 and(p[2]>=1 and d(-10670)or d(-4587))or p[4]and a.money(p[2])..' / '..a.money(p[3])or p[2]..' / '..p[3],18)
end
end}}if bC<v.rest then
elseif v.pr>=100 then e[7]=e4 and{'b',d(-10671),cU(5,1)}or{'t',d(-10672)}elseif eg>0 then e[7]={'s',d(-10673)..eg}
else
e[7]={'b',G(r.w),cU(4,1)}e[8]={'s',d(-10674)}e[9]={'b',G(r.b[1]),cU(4,2)}e[10]={'s',d(-10675)..G(ak:get(42).odds[(100-a9(v))//20+1])..d(-10676)}
end
e[#e+1]={'s',d(-10677)}e[#e+1]={'g',{a.money(400),cU(3,400)},{a.money(4000),cU(3,4000)},{a.money(40000),cU(3,40000)}}e[#e+1]={'b',v.auto and d(-10678)or d(-10679),cU(8,v)}
if v.k==2 and S().town~=v.c then e[#e+1]={'b',d(-1586),cU(14,'trip',v.c)}end
e[#e+1]={'b',d(-10680),cU(14,'dream',0)}return e
end
end
do
local P,R,a,aa,d,ed,y=Sim.coldEnv[3653]()
zOo[40]=function()local q,b=a.st,a.st.hero
local e={{'h',d(-13518)}}local O={}for B,D in ipairs(b.prom or{})do
local f=ed(D.w)if f then O[#O+1]={D.due,(D.k=='money'and d(-13519)..a.money(D.sum*R)or d(-13520)..y.name(q.towns[f.town]))..' · '..aa.name(f)}end
end
for B,D in ipairs(q.talk and q.talk.owed or{})do
if D.due then O[#O+1]={D.due,d(-13521)..a.money(D.full or D.amt or 0)}end
end
table.sort(O,function(i,o)return i[1]<o[1]end)if#O==0 then e[#e+1]={'t',d(-13522)}end
for B,u in ipairs(O)do e[#e+1]={'r',u[2],a.F(d(-13523),P(0,u[1]-q.day))}end
if b.inc and#b.inc.wait>0 then
e[#e+1]={'h',d(-13524)}local jB={}for j,i in ipairs(b.inc.wait)do jB[j]=i end
table.sort(jB,function(i,o)return i.due<o.due end)for B,i in ipairs(jB)do
e[#e+1]={'t',a.F(d(-13525),P(0,i.due-q.day),a.T(a.Incidents.deck:get(i.id)[3]))}end
end
local k=0
for B,l in ipairs(b.sec or{})do if not l.pub then k=k+1 end end
if k>0 then e[#e+1]={'s',a.F(d(-13526),k)}end
return e
end
end
do
local G,a,ak,d,dX,hH,lw,s,wT=Sim.coldEnv[3631]()
zOo[42]=function(w)if type(w)=='table'then return d(w[1],w[2])end return w or''end
zOo[43]=function(g)local j=lw:find(' '..g..' ',1,true);return j and ak:get(select(2,lw:sub(1,j):gsub('%S+',''))+1)end
zOo[44]=function()local u=hH()local v=dX('er_'..u[1])local e={{'h',G(v.t)..' · '..a.year()},{'t',G(v.x)},{'gap',6},{'s',d(-12042)}}
for B,n in ipairs(v.r)do e[#e+1]={'t','— '..G(n)}end
local L=a.st.ech and a.st.ech.lend
if L then e[#e+1]={'note',d(-12043)..a.money(L.v)..d(-12044)}end
local bC={}for z in('war epidemic crisis boom flood building fair harvest strike'):gmatch('%a+')do if a.Press.active(z,a.st.hero.town)then bC[#bC+1]=a.lower(G(a.Press.KINDS:get(z).t))end end
if bC[1]then e[#e+1]={'s',d(-1583)..table.concat(bC,', ')..'.'}end
e[#e+1]={'img',60,function(t,h,m)local j=0
for Jv in('|'..wT):gmatch('|%a+ (%d+)')do
j=j+1
local ba=h+4+(j-1)*49
t:rect(ba,m+8,40,22)for C=4,j==u.i and 36 or 0,4 do t:line(ba+C,m+10,ba+C-2,m+28)end
if j<u.i then t:line(ba+4,m+19,ba+36,m+19)end
s.text(ba-2,m+36,Jv,14)end
end}if u.i<9 then e[#e+1]={'t',d(-12045)}end
return e
end
end
do
local a,ah,d,jd,ui,yQ=Sim.coldEnv[3636]()
zOo[45]=function()local q,b=a.st,a.st.hero
local c=b and q.towns[b.town]local aa=a.Press and a.Press.active
local m,F,N=a.year(),{},5
local function ad(w,gn,fy)N=N+w;F[#F+1]={w,{gn,fy}}end
if aa and c then
if aa('war',c.id)then ad(200,'война','the war')end
if aa('harvest',c.id)then ad(15,'неурожай','the failed harvest')end
if aa('crisis',c.id)then ad(-30,'кризис','the crisis')end
if aa('boom',c.id)then ad(5,'хорошие времена','the good times')end
end
if m>=1930 and m<1936 then ad(-20,'великая депрессия','the depression')end
if m>=1939 and m<1947 then ad(30,'карточки и дефицит','rationing and shortages')end
local b_=c and a.Towns and a.Towns.capital and a.Towns.capital(c)
if b_ and(b_.state or 0)<0 then ad(15,'долги казны страны','the country\'s debts')end
return N,F
end
zOo[46]=function(w)local i=math.abs(w)return(w>0 and'+'or w<0 and'-'or'')..i//10 ..(i%10>0 and(a.ru and','or'.')..i%10 or'')..' %'end
zOo[47]=function(...)local e=yQ(...)local q=a.st
local f,r=q.px or 10000,q.wx or 10000
local B,aR=ui()local O={}for B,u in ipairs(aR)do O[#O+1]=a.T(u[2])end
table.insert(e,2,{'r',d(-12694),jd.pct((f-10000)//10)})
table.insert(e,3,{'r',d(-12695),jd.pct((r-10000)//10)})table.insert(e,4,{'s',#O>0 and ah(d(-12696),table.concat(O,', '))or d(-12697)})
return e
end
end
do
local BP,a,d,iJ,jO,jf,s,uO,y=Sim.coldEnv[3610]()
zOo[48]=function(i)local q,b=a.st,a.st.hero
local a_,g1=uO()local e={{'h',d(-859)}}if#g1==0 then e[#e+1]={'t',d(-1736)};return e end
if not i and#g1>1 then
for B,c in ipairs(g1)do e[#e+1]={'b',y.name(c),function()s.go('estates',c.id)end,a.F(d(-1737),#a_[c.id]+(b.home and b.home.flat and b.home.town==c.id and 1 or 0))}end
return e
end
local c=q.towns[i or g1[1].id]e[#e+1]={'s',y.name(c)}
local ae=b.home
if ae and ae.flat and ae.town==c.id then
e[#e+1]={'b',a.F(d(-1010),ae.flat),s.link('home')}end
for B,j in ipairs(a_[c.id]or{})do
local g,f=y.at(c,j)local bh=b.town==c.id
if not g then
e[#e+1]={'b',d(-917),function()if bh then s.go('spot',j)else a.note(d(-1738))end end}
else
local cw=y.condOf(f)>0 and jf:index(g.id)e[#e+1]={'g',{a.T(g.name),function()if cw then if bh then iJ(c,j)end;s.go('house',{t=c.id,i=j,own=true})elseif bh then s.go('spot',j)else a.note(d(-1739))end
end},{d(-1740),function()s.mapAt(c,j)end}}local K=a.Biz and a.Biz.of and a.Biz.of(c,j)if K then e[#e][4]={d(-1741),function()s.go('biz_one',K)end}end
e[#e+1]={'s',g.cap>0 and y.condOf(f)>0 and BP(c,j,jO(c,j))..'.'or y.condOf(f)==0 and d(-1742)
or a.F(d(-1743),y.condOf(f))}end
end
return e
end
end
do
local Au,Av,E,G,R,S,a,cF,d,dE,dq,gF,jT,ki,s,wu=Sim.coldEnv[3611]()
zOo[49]=function(g)local eR=a.W.NATIONS;return eR[(g+a.st.seed)%#eR+1]end
zOo[50]=function(l)
local cf=s.wrap(l,20,446)return{'img',#cf*26+2,function(t,h,m)for j,L in ipairs(cf)do s.bold(h,m+(j-1)*26,L,20)end end}end
zOo[51]=function()return{'img',14,function(t,h,m,r)t:line(h-2,m+6,h+r+2,m+6)end}end
zOo[52]=function()local a1,b,c=dE(),S(),E.town()local e={{'h',d(-2250)}}for B,bb in ipairs(a1.ev)do
local g=jT:get(bb.k)local bh=ki(bb,c.id)e[#e+1]=dq(G(g.t)..' · '..G(wu(bb)))e[#e+1]={'t',G(g.e)}
e[#e+1]={'s',a.F(d(-2251),bb.left)..(bh and''or' '..d(-2252))}if bb.k=='building'and bh then
e[#e+1]={'b',cF(G(g.o[1][1])),function()Av(g.o[1],b,c);a.note(d(-2253));a.save()end,nil,Au(g.o[1],b,c)}
elseif not bh and bb.town>0 then
e[#e+1]={'b',d(-2254),function()s.go('trip',bb.town)end}end
e[#e+1]=gF()end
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
local E,G,GL,M,R,S,a,aS,aa,ah,au,bY,d,dC,dv,eM,gP,gj,iP,k2,nB,pu,rO,rS,rf,s,uX,vg,y=Sim.coldEnv[3614]()
zOo[55]=function()local b=S();return b.home and b.home.town==b.town end
zOo[56]=function()local q,b,x=a.st,S(),ah()local p=gj()local e=au.tree()table.insert(e,2,{'g',{d(-3953),s.link('legacy')},{d(-3954),s.link('testament')}})e[1]={'h',d(-986)..(x.gen>1 and' · '..d(-3955)..x.gen or'')}
if p then
e[#e+1]={'bar',aa.name(p)..d(-3956),p.love}GL(e,b,x,p)else
e[#e+1]={'t',d(-3957)}
e[#e+1]={'b',d(-999),s.link('people')}end
for j=6,#x.kids do
local g=x.kids[j]e[#e+1]={'b',gP(g)..', '..eM(g),function()s.go('kid',j)end,g.away and d(-3958)or d(-3959)}end
local hv,fG,aB,n8=rf(b,x,p)
if hv+fG+aB+n8>0 then
e[#e+1]={'s',a.F(d(-3960),a.money(fG),(hv+1)//2)}if aB+n8>0 then
local a4={}if aB>0 then a4[1]=a.F('{1} — {2}',bY(p),a.money(vg(a.st.towns[p.town],aB)))end
for B,g in ipairs(x.kids)do if g.work then a4[#a4+1]=a.F('{1} — {2}',G(rO(g)),a.money(vg(a.st.towns[g.wt],uX(b,g))))end end
e[#e+1]={'s',d(-3961)
..table.concat(a4,', ')..'.'}end
if x.kids[1]then e[#e+1]={'s',d(-3962)}end
end
local c=E.town()if y.has(c,'heal2')and#x.kids<5 and iP()and(b.home.own or p and p.mate>=2)then
e[#e+1]={'b',d(-3963),function()x.adopt=q.day
local dR=a.rnd(2)==1
aS('adopt',{nm=pu(dR,a.rnd(12)),f=dR,m=3+a.rnd(6)})end,a.money(25*R),E.held(b)or x.adopt and q.day-x.adopt<30 and d(-3964)or nil}
end
return e
end
zOo[57]=function(t,h,m,r,b,i,e,a0)if a0 then s.round(h,m,r,b);s.hit(h,m,r,b,a0)else t:rect(h,m,r,b)end
s.bold(h+5,m+3,i,17)if e then s.text(h+5,m+24,e,15)end
end
zOo[58]=function()local b,x=S(),ah()local p=gj()local cq={}
for k=1,2 do cq[#cq+1]=k2(k)end
local dK=x.kids
local k=M(5,#dK)local e={{'h',d(-4011)..(x.gen>1 and' · '..d(-3955)..x.gen or'')},{'img',(cq[1]and 80 or 0)+56+(k>0 and 100 or 0),function(t,B,m)local ct=118
if cq[1]then
local r=464//#cq
s.text(14,m,d(-4012),16);m=m+22
for j,f in ipairs(cq)do
local h=8+(j-1)*r
dC(t,h,m,r-18,46,aa.name(f),dv(f.age))if j<#cq then t:line(h+r-18,m+23,h+r,m+23)end
end
ct=8+(#cq-1)*r+(r-18)//2
t:line(ct,m+46,ct,m+58);m=m+58
end
t:line(ct,m,118,m);t:line(118,m,118,m+4);m=m+4
dC(t,8,m,220,48,E.name(b),dv(E.age())..d(-4013))if p then
dC(t,252,m,220,48,aa.name(p),dv(p.age)..' · '..(p.mate<3 and G(nB[p.mate])or p.f and d(-4014)or d(-4015)),function()s.go('person',p)end)
t:line(228,m+21,252,m+21);t:line(228,m+27,252,m+27)else s.text(256,m+14,d(-4016),17)end
m=m+48
if k==0 then return end
local r=464//k
local aQ=p and 240 or 118
t:line(aQ,m,aQ,m+12);t:line(8+r//2-4,m+12,8+(k-1)*r+r//2-4,m+12)m=m+12
for j=1,k do
local g,h=dK[j],8+(j-1)*r
local bl=h+r//2-4
t:line(bl,m,bl,m+8)dC(t,h,m+8,r-8,k<=3 and 66 or 48,gP(g),dv(eM(g)),function()s.go('kid',j)end)if k<=3 then s.text(h+5,m+52,eM(g)<7 and d(-3959)or rS(g),14)end
end
end}}a.Pulse.tree(e,b)
if x.gk and x.gk[1]then
local b1={}for B,t in ipairs(x.gk)do b1[#b1+1]=gP(t)..', '..eM(t)end
e[#e+1]={'s',d(-4017)..table.concat(b1,'; ')..'.'}end
if#dK>5 then e[#e+1]={'s',d(-4018)..(#dK-5)..d(-4019)}end
if k==0 then
e[#e+1]={'t',p and d(-4020)or d(-4021)}
end
return e
end
end
do
local a,aa,d,s,tR=Sim.coldEnv[3659]()
zOo[59]=function(e,b)for B,f in ipairs(b.pp)do
if f.sibling then e[#e+1]={'b',aa.name(f),function()s.go('person',f)end,f.f and d(-15803)or d(-15804)}end
end
if b.pred then e[#e+1]={'s',(b.pred=='heart'and d(-15821)or d(-15822))..
d(-15823)}end
if b.talent then e[#e+1]={'s',d(-15824)}end
for B,n in ipairs(a.st.heritage or{})do
e[#e+1]={'t',(n.person and aa.name(n.person)or n.who)..(n.heir and' → '..a.T(tR[n.heir])or'')
..((n.firms or 0)>0 and d(-15825)..' '..n.firms or'')}end
e[#e+1]={'g',{d(-3953),s.link('legacy')},{d(-3954),s.link('testament')}}end
end
do
local G,M,R,S,a,bM,cF,cj,d,gq,kK,nG,o0,s=Sim.coldEnv[3609]()
zOo[60]=function(b)local F={}for B,g in ipairs({'scar','shell','record','foreign'})do
if b.traits and b.traits[g]and kK[g]then F[#F+1]={G(kK[g][1]),G(kK[g][2])}end
end
local di=a.BodyParts
if di and b.body then
for B,L in ipairs(di.lines(b))do if L[3]then F[#F+1]={L[1],L[2]}end end
local cE=di.closed(b)if cE~=''then F[#F+1]={d(-1559),cE}end
end
local aV=a.Self
if aV and a.st.hero==b then
local c=a.Hero.town()local a4={}for B,f in ipairs(aV.regardParts(c))do a4[#a4+1]=f[2]..(f[1]>0 and' +'or' ')..f[1]end
F[#F+1]={a.F(d(-1560),aV.meetWord(aV.regard(c))),
#a4>0 and d(-1561)..table.concat(a4,', ')..'.'or d(-1562)}local N,k=0,{}for B,i in ipairs(aV.assets(b))do N=N+i[2];k[i[1]]=(k[i[1]]or 0)+1 end
local bU,j={},0
for eC in d(-1563):gmatch('[^|]+')do
j=j+1
local o=k[({'home','house','plot','biz','car','paper'})[j]]if o then bU[#bU+1]=o>1 and eC..' '..o or eC end
end
F[#F+1]={a.F(d(-1564),a.money(N)),(#bU>0 and a.cap(table.concat(bU,', '))..'. 'or'')..d(-1565)}
local aJ={}local IQ=aV.tags(b)local r,j=d(-1566),0
for eC in r:gmatch('[^|]+')do
j=j+1
if IQ[({'honest','crook','kind','cruel','brave','coward','generous','greedy'})[j]]then aJ[#aJ+1]=eC end
end
if#aJ>0 then F[#F+1]={d(-1567),a.cap(table.concat(aJ,', '))..'.'}end
end
return F
end
zOo[61]=function()local b=S()local l,o=a.st.story,bM.chapter()local e={{'h',d(-1582)},{'s',bM.originTitle()or''}}if l and o then
e[#e+1]={'gap',6}e[#e+1]={'t',G(bM.def().t)}e[#e+1]={'s',cj(gq(o))}
if not l.pend then e[#e+1]={'note',d(-1583)..bM.aimText()}end
if l.off then
e[#e+1]={'b',d(-1584),function()l.off=false;if l.ch==1 and not l.pend and not l.wk then l.pend=true end;bM.tick()end}elseif not l.ended then
if l.pend then e[#e+1]={'b',d(-1585),s.link('story')}end
if l.cid and l.cid~=b.town and o.aim and G(nG(o,l)):find('{c}',1,true)then
e[#e+1]={'b',d(-1586),function()s.mapAt(a.st.towns[l.cid])
end}end
e[#e+1]={'b',d(-1587),function()l.off=true end}end
end
local aG=a.st.tale
if aG and o0[aG.id]and(not l or l.ended or l.off or l.pend)then
e[#e+1]={'b',a.F(d(-1588),G(o0[aG.id]().t)),function()
a.st.tale=l and not l.ended and l or nil
a.st.story=aG;aG.off=nil
bM.tick()end}end
if b.debt then
e[#e+1]={'gap',6}e[#e+1]={'r',d(-1589),a.money(b.debt)}e[#e+1]={'b',a.F(d(-1590),a.money(M(b.debt,10*R))),bM.repay,nil,b.cash<=0 and d(-1591)or nil}
end
for B,cG in ipairs(bM.traitLines(b))do
e[#e+1]={'gap',6};e[#e+1]={'t',cG[1]};e[#e+1]={'s',cF(cG[2])}end
if b.things then
for z,k in pairs(b.things)do if k and z<=17 then e[#e+1]={'r',d(-1592),a.cap(a.Things.name(z))}end end
end
return e
end
end
do
local V,a,d,s,y=Sim.coldEnv[3605]()
zOo[62]=function(i)local q,b=a.st,a.st.hero
local c=i and q.towns[i.t]local g=c and y.at(c,i.i)if not g or not y.roomAt(c,i.i)then return{{'h',d(-1006)},{'t',d(-1007)}}end
local N=V.flatPrice(c,i.i,i.n)local function o9()if b.cash<N then a.note(d(-1008));return false end
V.sellFlat(b)a.pay('hero',{c.id,'biz'},N,'build')b.home={town=c.id,plot=i.i,flat=i.n}a.note(d(-1009))
s.back()return true
end
local e={{'h',a.F(d(-1010),i.n)},{'t',a.T(g.name)..', '..y.name(c)..a.F(d(-1011),y.condOf(c.plots[i.i]))},{'r',d(-953),a.money(N)},
{'r',d(-1012),a.money(V.flatFee(c,i.i,i.n))..d(-825)},{'s',d(-1013)}}
local aO={'g'}for k=2,4 do aO[#aO+1]={a.F(d(-1014),k),function()i.n=k end,i.n==k}end
e[#e+1]=aO
local dz=b.town~=c.id and d(-944)or b.home and b.home.own and d(-1015)or nil
e[#e+1]={'b',a.F(d(-1016),a.money(N)),o9,nil,dz or b.cash<N and d(-1008)or nil}if a.Money and not dz then e[#e+1]=a.Money.creditRow('h',N,o9)end
return e
end
end
do
local E,G,M,P,R,S,W,_,a,a9,aJ,aa,ak,b2,d,d5,dP,dt,g_,kX,mp,nK,pb,qS,s,sG,y=Sim.coldEnv[3628]()
zOo[66]=function(w,i,l,g)
local hs=a.Story.sums(G(w))if hs:find('{',1,true)then
local ab=aa.name(i)local t,bx=pb(ab:match('^%S+'),i.f)local A=i.m
A=type(A)=='number'and a.money(A)or a.Story.sums(G(A)or'')hs=hs:gsub('{(%a)}',{n=ab,g=t,v=bx,m=A,s=a.money(l or 0),k=tostring(g or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return(hs:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))end
zOo[67]=function(p,u)local k=p[1]+((p[2]or 0)>0 and(E.q(p[2])+5)*p[3]or 0)+((p[4]or 0)>0 and(E.q(p[4])+5)*p[5]or 0)if u then k=k-((p[6]or 0)>0 and u.h//p[6]or 0)+((p[7]or 0)>0 and u.d//p[7]or 0)-(p[8]or 0)*u.r end
return W(k,5,92)end
zOo[68]=function(g)local dJ,c,b,v=g=='e',a.st.ties,S(),_()local h=c and c[g]local e={{'h',dJ and d(-9626)or d(-2751)}}if not h then e[2]={'t',dJ and d(-9627)or d(-9628)};return e end
local f=g_(g)local p,i,o=f or mp(h),mp(h,f),nil
e[2]={'img',104,function(t,ba,a_)a.Face.who(t,ba,a_,0.85,p)s.bold(ba+104,a_+6,aa.name(p),20)s.text(ba+104,a_+34,a.cap(G(b2(h)))..', '..(h.over or a.year())-h.by..d(-9629),17)s.text(ba+104,a_+58,dt(h,f),16)
end}if dJ then
if not h.st then e[3]={'bar',d(-9630),h.h};e[4]={'bar',d(-9631),h.d}end
e[#e+1]={'t',aJ(ak:get(2)[h.why],i)}elseif f then
o=y.name(a.st.towns[f.town])e[3]={'s',d(-9632)..o..(f.wed and d(-9633)..f.wed or'')}
e[4]={'bar',d(-9634),f.rel}end
for k=#h.hist,P(1,#h.hist-2),-1 do local n=h.hist[k];e[#e+1]={'s',n[1]..'  '..d(n[2],n[3])}end
if h.st or not f then
if not dJ then e[#e+1]={'t',h.st=='dead'and d(-9635)
or d(-9636)}end
return e
end
if(h.away or 0)>v then e[#e+1]={'t',a.F(d(-9637),a.year()+(h.away-v)//336)};return e end
e[#e+1]={'s',dJ and d(-9638)or h.me and d(-9639)..a.money(h.me)or''}local eg=(dJ and 28 or 14)-v+(h.did or-99)local am=eg>0 and a.F(d(-9640),eg)
or b.jail and d(-9641)or(b.army or a.st.way)and d(-9642)or a.st.min+120>a.DAY and d(-466)or nil
i.v=h.me
for j,D in ipairs(ak:get(dJ and 28 or 45))do
if dJ or j<6 or h.me then
local ap=dJ and(D.cost and nK(2,12)*h.r or 0)or sG(D,i)local k=D.q and a9(D.q,h)or 100
local gw=D.here and f.town~=b.town and a.F(d(-9643),o)
e[#e+1]={'b',G(D[1]or ak:get(46)[h.k][1]),function()kX(g,j,i,dJ and ap or 0)end,dJ and(ap>0 and a.money(ap)..' · 'or'')..G(ak:get(47).odds[k>=100 and 1 or k>=70 and 2 or k>=50 and 3 or k>=30 and 4 or k>=15 and 5 or 6])or gw and d(-9644)or j==4 and d(-9645)..a.money(({40,120,350,900})[h.r]*R)..d(-9646)
or D.pay and a.money(ap)or d(-9647),dJ and h.d<(D.need or 0)and a.F(d(-9648),D.need)or gw or am or(dJ or D.pay)and ap>b.cash and dP(ap)or nil}end
end
return e
end
zOo[69]=function(w)if type(w)=='table'then return d(w[1],w[2])end return w end
zOo[70]=function(h)return ak:get(1)[h.p or h.k][h.r]end
zOo[71]=function(dZ,cX)return P(cX,M(S().cash//R*dZ//100,50000))*R end
zOo[72]=function(D,i)if D.n then return D.n*R end
if D.b then return nK(D.b[1],D.b[2])end
if D.wk then local B,aB=d5();return(aB or 400)*D.wk//100 end
return(i.v or 0)*(D.k or 100)//100
end
zOo[73]=function(h,f)return{f=h.f,n=h.n,s=h.s,age=qS(h),c=f and f.town or S().town,lt=h.p and'e'or'f'}end
zOo[74]=function(h,f)local o,v=f and f.rel or 0,_()local b=h.h or 0
return G(ak:get(47).mood[h.p and(h.st=='dead'and 1 or h.st=='shot'and 2 or h.st=='kin'and 3 or h.st and 4 or(h.away or 0)>v and 5 or(h.quiet or 0)>v and 6
or b>=75 and 7 or b>=45 and 8 or b>=20 and 9 or 10)or h.st=='dead'and 11 or h.st and 12 or o>=80 and 13 or o>=55 and 14 or o>=30 and 15 or 16])
end
end
Sim.ov=zOo error('',0)
