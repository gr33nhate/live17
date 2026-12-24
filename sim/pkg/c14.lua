local zOo={}
do
local E,Gf,L,N,Q,U,V,W,Z,a,aH,aM,aO,bw,cd,d,eC,eR,fg,hk,iU,kj,lx,mr,pS,s,w,wB,yC,zq,zZz=Sim.coldEnv[3620]()
zOo[1]=function(e,b)local o,co=w.scan(b),iU(b)local bE=o.res
local function l(f,k)return a.hash(a.st.seed,b.id,f,3021)%k end
local qp=V(b.folk//N(bE,1)//15-co.un*3,0,100)local ub=bE*V(52-qp*9//20+co.un*4,4,82)//100
local zh=L(bE-ub,bE*(15+qp*3//2)//1000)
local fy,ax=bE*(140+l(1,82)+qp*2//5)//1000,bE*(105+l(2,85))//1000
e[#e+1]={'r',d(-6533),fy..' / '..ax}e[#e+1]={'r',d(-6534),a.F(d(-6535),ub,bE-ub-zh,zh)}
e[#e+1]={'r',d(-6536),a.F(d(-6537),(bE-fy-ax)*(8+qp//10+co.care*2//5)//1000,bE*(4+(10-co.care)*4//5+(10-co.clean)*2//5)//1000)}local cg=a.st.civ and a.st.civ.pop and a.st.civ.pop[b.id]
if cg and cg~=bE then e[#e+1]={'r',d(-6538),(bE>cg and d(-6539)or d(-6540))..(bE>cg and bE-cg or cg-bE)}end
end
zOo[2]=function(b)local p=a.st.civ and a.st.civ.hits[b.id]if not p then return end
local v=aH:get(p.k)return a.T(v[1])..', '..p.y,aO(v[2],{c=b.id})..a.F(d(-6652),p.n)
end
zOo[3]=function()local e=lx()local b=E.town()local o=a.st.civ
local ab={{'r',d(-6697),(U.mayor(b))}}local u=eC:get('econ')[pS(b)]ab[#ab+1]={'r',d(-6698),a.T(u[1])}ab[#ab+1]={'s',a.T(u[2])}
zq(ab,b)if b.projects then
if(b.projects.untilDay or 0)>a.st.day then ab[#ab+1]={'s',d(-6699)}end
for z,kp in pairs(mr)do
if b.projects[z]then ab[#ab+1]={'r',d(-6700),a.T(kp[1])}end
end
end
wB(ab,b)local l=o and o.t[b.id]if l and l.mon then ab[#ab+1]={'r',d(-6701),a.T(eC:get('mon')[l.mon])}end
local i,h=U.ruin(b)if i then ab[#ab+1]={'note',i..'. '..h}end
ab[#ab+1]={'g',{d(-5039),s.link('hall')},{d(-6702),s.link('wards')},{d(-6527),s.link('great')}}
for f,y in ipairs(ab)do table.insert(e,6+f,y)end
return e
end
zOo[41]=function(e,eJ)s.pad(e,eJ//100,function()return zZz.gl0//100 end,function(y)zZz.gl0=y*100 end)end
zOo[42]=function(A)local q,c,o=a.st,W(),eR()local b=E.town()local X=o.of
local e
if A=='steal'then
if not X or X.c~=b.id then return{{'h',d(-6597)},{'t',d(-6598)}}end
local uK=N(0,b.gov)e={{'h',d(-6597)},{'s',d(-6599)..a.money(uK)},
{'t',X.took>0 and a.F(d(-6600),a.money(X.took))or d(-6601)}}
yC(e,uK)local br=zZz.gl0*100//N(1,uK)e[#e+1]={'s',zZz.gl0<1 and' 'or br>=50 and d(-6602)or br>=15 and d(-6603)or br>=3 and d(-6604)or d(-6605)}
e[#e+1]={'b',d(-6606)..a.money(zZz.gl0),function()local k=zZz.gl0
hk(d(-6606)..a.money(k)..'?',d(-6607),
d(-5262),function()zZz.gl0=0;return Gf(b,X,L(k,N(0,b.gov)))end)end,nil,zZz.gl0<1 and d(-766)or nil}else
local t=A=='great'and zZz.xq3
e={{'h',t and a.T(fg:get(t.k)[1])or d(-6608)},{'s',d(-6609)..a.money(c.cash)},
{'t',t and d(-6610)or d(-6611)}}
yC(e,N(0,c.cash))e[#e+1]={'b',d(-6612)..a.money(zZz.gl0),function()local k=zZz.gl0
zZz.gl0=0
if t then
a.pay('hero',{t.c,'biz'},k,'works')t.me=t.me+k//(40*Q)aM(t,k*10//cd(q.towns[t.c],100))a.note(d(-6613))
else
a.pay('hero',{b.id,'gov'},k,'gift')local l=Z(b.id)l.g=L(1000000000,(l.g or 0)+k)bw(b.id,V(k*12//kj(b),1,20))if X and X.c==b.id then X.appr=L(100,X.appr+V(k*4//kj(b),0,6))end
a.note(k*2>=kj(b)and d(-6614)or d(-6615))
end
s.back()end,nil,zZz.gl0<1 and d(-766)or nil}end
return e
end
end
do
local BZ,E,T,a,a1,cI,cR,d,lx,mn,oB,uU,w,zt,zZz=Sim.coldEnv[3622]()
zOo[4]=function(e,b)uU(b.id)local l=zZz.jM0[b.id]local b8=l and l.lw
if not b8 then e[#e+1]={'s',d(-7321)};return end
e[#e+1]={'h',d(-7322)}
local mS,F=0,0
for C,oM in ipairs{'+','-'}do
for I,y in pairs(b8)do
if I:sub(1,1)==oM and not I:find('_c',1,true)and y>0 then
local r=BZ:get(I:sub(2))e[#e+1]={'r',(oM=='+'and'+ 'or'- ')..(r and a.T(r)or I:sub(2)),a.money(y*100)}if oM=='+'then mS=mS+y else F=F+y end
end
end
end
e[#e+1]={'r',d(-5109),(mS>=F and'+'or'-')..a.money((mS>=F and mS-F or F-mS)*100)}end
zOo[5]=function(e,b)
local l=a.st.tl and a.st.tl[b.id]if l and l.gone then
e[#e+1]={'note',a.F(d(-7333),l.gone)..(l.razed and d(-7334)or'')}
if l.who then
local c_={}for k in l.who:gmatch('%d+')do c_[#c_+1]=a.T(cR:get('folk')[tonumber(k)][1])end
e[#e+1]={'s',d(-7335)..table.concat(c_,d(-7336))..'.'}e[#e+1]=oB(T.by.ruin_folk)end
e[#e+1]={'s',d(-7337)}
end
if l and l.sick then e[#e+1]={'note',a.F(d(-7338),a.lower(a.T(cR:get('sick')[l.sk][1])))}end
e[#e+1]={'r',d(-7339),a1.tax(b)..'%'}
local bO=a1.capital(b)if bO and a1.ntax then e[#e+1]={'r',d(-7340),a1.ntax(b)..'%'}end
if w.scan(b).prod>0 then
local c0,eo,bS,ie=a1.market(b)e[#e+1]={'s',not eo and(c0<50 and d(-7341)or d(-7342))
or a.F(ie and d(-7343)or c0>=75 and d(-7344)
or d(-7345),w.name(eo),bS)}if a.month()==3 or a.month()==4 then if eo and not ie and not(a.State and a.State.has(b,'mud'))then e[#e+1]={'s',d(-7346)}end end
end
local g=w.pull(b)e[#e+1]={'s',g>=110 and d(-7347)or g<=80 and d(-7348)or d(-7349)}
if a1.lean(b)>=1 then e[#e+1]={'s',a1.lean(b)==2 and d(-7350)or d(-7351)}end
for C,z in ipairs{'mine','sawmill','fishery'}do
if w.count(b,z)>0 or a.st.tl and a.st.tl[b.id]and a.st.tl[b.id][mn[z]]and a1.dry(b,z)then
local v=cR:get('res')[mn[z]]e[#e+1]={'r',a.T(v[2]),a1.left(b,z)}end
end
local m6=zt(b)if m6~=100 then e[#e+1]={'s',m6>100 and d(-7352)or d(-7353)}end
end
zOo[6]=function()local e=lx()cI(e,E.town())a1.ledger(e,E.town())return e
end
end
do
local E,a,bv,cR,c_,d,eC,lx=Sim.coldEnv[3624]()
zOo[7]=function(b)
local F={}for C,u in ipairs(eC)do if bv(b,u[1])then F[#F+1]=a.lower(a.T(cR:get(u[1])[1]))end end
return F
end
zOo[8]=function()local e=lx()local b=E.town()local k=c_(b)if k[1]then e[#e+1]={'s',d(-7847)..table.concat(k,', ')..'.'}end
return e
end
end
do
local G,a,cR,d,lp,lx=Sim.coldEnv[3631]()
zOo[9]=function()local e=lx()local b=a.Hero.town()local bN={}if b.big then for C,u in ipairs(lp)do if b.big[u[1]]then bN[#bN+1]=a.lower(G(cR:get('t_'..u[1])[1]))end end end
if bN[1]then e[#e+1]={'s',d(-10931)..table.concat(bN,', ')..'.'}end
return e
end
end
do
local J,a,zZz=Sim.coldEnv[3587]()
zOo[10]=function(aW)
if zZz.zb2==aW and zZz.za0==a.st.day and zZz.c01 then return zZz.c01 end
local ar,bN={[aW]=0},{}while true do
local ad
for z,v in pairs(ar)do if not bN[z]and(not ad or v<ar[ad]or v==ar[ad]and z<ad)then ad=z end end
if not ad then break end
bN[ad]=true
for C,l in ipairs(J.roadsOf(ad))do
local bX=l[1]==ad and l[2]or l[1]local A
for C,bP in ipairs(J.MODES)do
local aG=J.leg(l,bP)if aG and(not A or aG<A)then A=aG end
end
if A and(not ar[bX]or ar[ad]+A<ar[bX])then ar[bX]=ar[ad]+A end
end
end
zZz.zb2,zZz.za0,zZz.c01=aW,a.st.day,ar
return ar
end
end
do
local G,a,aP,ak,d,s,yj,zG=Sim.coldEnv[3640]()
zOo[11]=function(b)local c=a.st.hero
local co=a.Civic.scales(b)local l={id=b.id,jobs=0,pay=0,same=0,kin=0,care=co.care,safe=co.safe,hospital=G.has(b,'heal2')}local B=c.job
local hj=B and a.Body.jobCraft(G.at(a.st.towns[B.town],B.plot))for C,y in ipairs(aP.vacancies(b))do
if not aP.unfit(y.tier,b,y.plot)then
l.jobs=l.jobs+1
if hj and hj==a.Body.jobCraft(G.at(b,y.plot))then l.same=l.same+1 end
l.pay=math.max(l.pay,a.Work.weekPay(c,{town=b.id,plot=y.plot,tier=y.tier}))end
end
l.pay=a.Funds.net(b,l.pay)local C,gn=G.rooms(b,c.home)
l.rent=gn
for C,g in ipairs(c.pp)do if(g.kin or g.mate)and g.town==b.id then l.kin=l.kin+1 end end
l.score={l.pay,-(l.rent or 100000000),(l.hospital and 20 or 0)+l.care,l.kin,hj and l.same or l.jobs,l.safe}return l
end
zOo[12]=function(z)
local b=a.st.towns[z]or aP.town()local l,c=yj(b),a.st.hero
local aG=a.W.reach(c.town)[b.id]local e={{'h',G.name(b)},{'r',d(-11357),tostring(l.jobs)},{'r',d(-11358),c.job and tostring(l.same)or'—'},
{'r',d(-11359),a.money(l.pay)},{'r',d(-11360),l.rent and a.money(l.rent)or'—'},{'r',d(-11361),l.care..'/10'..(l.hospital and d(-11362)or'')},{'r',d(-11354),l.safe..'/10'},{'r',d(-11352),tostring(l.kin)},
{'b',d(-960),function()s.go('local_history',b.id)end},{'b',d(-11363),function()s.mapAt(b)end}}if b.id==c.town then e[#e+1]={'b',d(-919),function()a.Work.resetTab();s.go('work')end}elseif aG then e[#e+1]={'b',d(-11364),function()s.go('trip',b.id)end,a.span(aG)}end
return e
end
zOo[31]=function(hF)if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
local ca={}for C,b in ipairs(a.st.towns)do ca[#ca+1]=yj(b)end
table.sort(ca,function(i,e)if i.score[hF]==e.score[hF]then return i.id<e.id end
return i.score[hF]>e.score[hF]end)return ca
end
zOo[32]=function(hF)hF=zG[hF]and hF or 1
local e={{'h',d(-845)}}for j=1,6,2 do
local bB={'g'}for B=j,j+1 do
bB[#bB+1]={B==5 and not a.st.hero.job and d(-11355)or a.T(zG[B]),function()s.stack[#s.stack][2]=B;s.page=1 end,hF==B}end
e[#e+1]=bB
end
e[#e+1]={'s',d(-11356)}for C,l in ipairs(ak.compare(hF))do
local bQ=G.name(a.st.towns[l.id])if hF==4 then bQ=bQ..' · '..l.kin elseif hF==5 then bQ=bQ..' · '..l.score[5]elseif hF==6 then bQ=bQ..' · '..l.safe..'/10'end
local tq=l.jobs..' · '..(l.jobs>0 and a.money(l.pay)or'—')..' · '..(l.rent and a.money(l.rent)or'—')..' · '..l.care..'/10'..(l.hospital and' +'or'')e[#e+1]={'b',bQ,function()s.go('city_card',l.id)end,tq}end
return e
end
end
do
local BK,CO,E,G,W,a,af,ak,bV,cO,cp,d,dc,dk,gz,jz,k3,s,wS=Sim.coldEnv[3627]()
zOo[13]=function()local H=dc()local l,r,mQ=H.relic,H.will,H.hon
local e={{'h',d(-8990)..E.name():match('%S+$')},{'s',d(-3641)..#H.heads+1},{'bar',d(-8991),(mQ+100)//2,mQ..''}}
if l then
e[4]={'s',d(-8992)..(l=='watch'and d(-8993)or l=='ring'and d(-8994)or d(-8995))}end
if r then
e[#e+1]={'t',(r.k=='rich'and d(-8996)..a.money(r.n)or r.k=='fame'and d(-8997)
or d(-8998))..d(-8999)..r.by..d(-9000)}end
e[#e+1]={'b',d(-9001),dk('legacy')}for j=#H.heads,1,-1 do
local p=H.heads[j]
e[#e+1]={'img',120,function(t,h,m,hM)s.round(h,m,hM,112)t:rect(h+8,m+6,92,100)a.Face.who(t,h+10,m+8,0.8,p)s.bold(h+114,m+10,cO(G(p.n),20,hM-122),20)s.text(h+114,m+38,cO(p.b..' — '..p.d..' · '..G(ak:get(23+p.k)[4]),18,hM-122),18)if p.w then k3('«'..G(p.w)..'»',h+114,m+64,hM-124,16,2)end
end}end
return e
end
zOo[43]=function(b)local k=0;for C in pairs(b)do k=k+1 end return k end
zOo[44]=function(t,h,m,l,fO)for x=fO and 1 or 4,4 do
local g={}for j=1,22 do g[j]=(j%2==1 and h or m)+BK[j]*l*x//400 end
t:polyline(g)end
end
zOo[45]=function(H)local c=W();return not H.dk and not c.dead and a.st.day-c.day0<=90 and#H.heads==0 end
zOo[46]=function()local H,q,R=dc(),af().stars,ak:get(22)local cs,n=wS(H),R[H.dk]local e={{'h',d(-8947)},{'s',d(-8948)..bV(q)..d(-1322)..#R},
{'t',n and(H.ds==2 and d(-8949)or H.ds==1 and d(-8950)or d(-8951))..G(n[2])..'. '..cp(G(n[3]))or cs and d(-8952)
or d(-8953)}}for j,v in ipairs(R)do
local ah,bK=G(v[2]),cp(G(v[3]))e[#e+1]=jz(ah,bK,cs and gz(ah..'?',bK,d(-8954),CO,j),q[v[1]]and true or false)
end
return e
end
end
do
local E,a,d=Sim.coldEnv[3595]()
zOo[14]=function(o)return a.st.level==1 and o*3//4 or a.st.level==3 and o*3//2 or o
end
zOo[15]=function(c)if c.ill and c.ill.sev==2 then return d(-505)end
if not c.ill and c.health>=E.top()-10 then return d(-506)end
end
zOo[16]=function(c)if not c.ill and c.health>=50 then return d(-510)end end
end
do
local A2,A7,E,G,J,T,W,a,aB,ag,ce,ct,d,eM,gm,pR,s,tn,w=Sim.coldEnv[3616]()
zOo[17]=function(cL)local b=E.town()if not w.has(b,cL or'heal1')then return d(-4345)end
if a.Press and a.Press.active and a.Press.active('epidemic',b.id)and a.hash(a.st.seed,a.st.day,b.id,77)%100<45 then
return d(-4346)end
end
zOo[18]=function(z,h,aU,et)local i=T.by[z]local al=T.costOf(i,E.town(),0)
return{'b',aU or G(i.name),function()local aa=T.run(i,nil,h)if W().dead then a.forget();s.home('dead')elseif aa and et then et()end
end,(i.mins>0 and a.span(i.mins)or'')..(al>0 and' · '..a.money(al)or''),(T.can(i,nil,h))}end
zOo[19]=function()local u=aB.near('heal1')[1]if u and u[1]<=A2 then return a.st.towns[u[2]],u[1]end
end
zOo[20]=function()local C,A=pR();return 40+(A or 0)//6 end
zOo[21]=function(c)if w.has(E.town(),'heal1')then return d(-4357)end
if not pR()then return d(-4358)end
if c.ill and c.ill.sev==2 then return d(-4359)end
if not c.ill and not(c.inj and not c.inj.c)and c.health>=E.top()-10 then return d(-506)end
end
zOo[22]=function(c)if a.st.day-(c.bd and c.bd.free or-9)<7 then return d(-4365)end
if not c.ill and c.health>=E.top()-10 then return d(-506)end
if c.ill and c.ill.sev==2 and not w.has(E.town(),'heal2')then return d(-505)end
return ct()end
zOo[23]=function(cL)local aW,F=W().town,{}local lA=J.reach(aW)for z,p in ipairs(a.st.towns)do
if z~=aW and lA[z]and w.has(p,cL)then F[#F+1]={lA[z],z}end
end
table.sort(F,function(h,m)return h[1]<m[1]end)for j=#F,5,-1 do F[j]=nil end
return F
end
zOo[24]=function(bW)return s.tabs({d(-4438),d(-4439),d(-4440)},bW=='body'and 1 or bW=='clinic'and 2 or 3,
function(j)s.stack[#s.stack]={A7[j]}end)end
zOo[25]=function()local c,b=W(),E.town()local cz=c.ill
local e={{'h',d(-457)},tn('clinic'),{'bar',d(-457),c.health},{'t',(cz and(cz.sev==2 and d(-4441)or d(-4442)..ag(d(-4443),math.max(1,cz.len-cz.days)))or d(-4444))},
{'s',w.name(b)..': '..(ct()or d(-4445))}}local function ac()a.save();s.home('hero')end
local wk=a.Money and a.Money.bill and a.Money.bill()or 0
e[#e+1]={'s',(wk>0 and ag(d(-4446),a.money(wk))or'')
..d(-4447)}if w.has(b,'heal1')then
e[#e+1]=ce('doctor',nil,d(-4448))
e[#e+1]=ce('queue')if c.inj and not c.inj.c then e[#e+1]=ce('cast')end
end
if cz and w.has(b,'medicine')then e[#e+1]=ce('medicine')end
if w.has(b,'heal2')then e[#e+1]=ce('ward',nil,nil,ac)end
local wX=not w.has(b,'heal1')and pR()if wX then e[#e+1]=ce('calldoc',nil,ag(d(-4449),w.name(wX)))end
e[#e+1]={'gap',8}e[#e+1]={'t',w.has(b,'heal1')and d(-4450)or d(-4451)}local cP=aB.near('heal1')local GV=cz and cz.sev==2 or c.health<=35
for C,u in ipairs(cP)do
e[#e+1]={'b',w.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,GV and d(-4452)or d(-1997)}
end
if not cP[1]then e[#e+1]={'s',d(-4453)}end
return e
end
zOo[33]=function()local c=W()local e={{'h',d(-4398)},{'s',d(-4399)}}
local U=eM:get('craft')for z=1,#U do
local ci=aB.craft(z)if ci>0 then
e[#e+1]={'bar',G(U[z]),ci}e[#e+1]={'s',gm(ci)}end
end
if#e==2 then e[#e+1]={'t',d(-4400)}end
return e
end
end
do
local dl=Sim.coldEnv[3618]()
zOo[26]=function()for C,P in ipairs(dl().ln)do if P.k=='m'then return P.p end end return 0 end
end
do
local a=Sim.coldEnv[3591]()
zOo[27]=function(a4)if not a4 or#a4==0 then return''end
local D={}for j,g in ipairs(a4)do D[j]=type(g)=='table'and a.T(g[1])..g[2]or g end
return'('..table.concat(D,', ')..')'end
end
do
local E,U,V,a,bc,c6,ce,d,dq,dr,dx,hT,is,s,zj,zZz=Sim.coldEnv[3606]()
zOo[28]=function(h,m,r,c,a3)s.round(h,m,r,c);if a3 then s.hit(h,m,r,c,a3)end end
zOo[29]=function()return bc(function()dx(d(-1038))for f,az in ipairs(s.wrap(d(-1053),20,444))do s.text(17,68+(f-1)*26,az,20)end
hT(8,190,464,78)s.mid(8,464,212,U.code==''and d(-1039)or U.code..(#U.code<6 and'_'or''),30,true)for f=1,12 do
local h,m=8+(f-1)%3*157,292+(f-1)//3*88
if f==12 then is(h,m,150,80,true,function()U.code=U.code:sub(1,-2)end)else
local n=f==10 and d(-1054)or f==11 and'0'or tostring(f)
ce(h,m,150,80,n,function()if f==10 then U.code=''elseif#U.code<6 then U.code=U.code..n end end)end
end
ce(8,722,464,66,d(-1022),function()s.back()end,true)end)end
zOo[35]=function(g)g.n,g.s,g.name=dr.dice(12),dr.dice(16),nil end
zOo[36]=function(g)local n=g.stats;return E.POINTS-(n[1]+n[2]+n[3]+n[4]+n[5]+n[6])end
zOo[37]=function(k)if not a.ru then return k..(k==1 and' year'or' years')end
local v,sE=k%10,k%100
return k..((v==1 and sE~=11)and' год'or(v>=2 and v<=4 and(sE<12 or sE>14))and' года'or' лет')
end
zOo[38]=function()local g=U.p or U.reroll()return bc(function()local bi=c6(g)dx(d(-769))hT(8,66,464,114)dr.draw(zZz.t0,18,70,0.95,g.look,g.age)s.bold(130,74,E.name(g),22)s.text(130,104,(g.sex==1 and d(-1004)or d(-1005))..' · '..dq(g.age),18)
ce(130,132,165,44,d(-1006),function()U.edit=E.name(g);U.lat=not a.ru;U.cap=false;s.go('letter')end)ce(300,132,164,44,d(-978),s.link('face'))s.hit(12,68,112,108,s.link('face'))ce(8,186,148,48,d(-1007),U.reroll)
ce(160,186,148,48,d(-1008),function()g.sex=3-g.sex;g.look=dr.random(g.sex);if not g.name then zj(g)end end)ce(312,186,78,48,d(-1009),function()g.age=V(g.age-1,17,65)end)ce(394,186,78,48,d(-1010),function()g.age=V(g.age+1,17,65)end)
for j=1,6 do
local m=246+(j-1)*66
s.bold(14,m+6,a.T(E.STATS[j][1]),20)s.bold(186,m+5,tostring(g.stats[j]),22)local aL=a.T(E.STATS[j][2])if s.width(aL,16)<=204 then s.text(14,m+32,aL,16)else for f,aJ in ipairs(s.wrap(aL,14,204))do if f<=2 then s.text(14,m+30+(f-1)*16,aJ,14)end end end
ce(224,m,60,56,'-',function()g.stats[j]=math.max(1,g.stats[j]-1)end)for f=1,E.TOP do local h=278+f*15;if f<=g.stats[j]then s.fill(h,m+18,9,20)else zZz.t0:rect(h,m+18,9,20)end end
ce(410,m,60,56,'+',function()if bi<=0 then a.note(d(-1011))
elseif g.stats[j]<E.TOP then g.stats[j]=g.stats[j]+1
else a.note(d(-1012))end
end)end
if a.said then
s.paper(8,644,464,64);zZz.t0:rect(8,644,464,64);s.fill(8,644,5,64)
for f,az in ipairs(s.wrap(a.said,18,440))do if f<=2 then s.text(22,650+(f-1)*26,az,18)end end
else
s.mid(0,480,650,d(-1013)..bi,21,true)s.mid(0,480,680,d(-1014),16)
end
ce(8,722,148,66,d(-772),function()s.back()end)ce(164,722,308,66,d(-1015),function()if bi>0 and not g.warned then g.warned=true;a.note(d(-1016));return end
s.go('world')end,true)end)end
zOo[63]=function()local cA=a.st and a.st.hero and not U.p
local g=cA and a.st.hero or U.p
if not g then return{{'t',''}}end
return bc(function()local x=dr.parse(g.look)local bg=U.old and 70 or g.age or E.age()dx(d(-1023))zZz.t0:rect(144,62,192,206);dr.draw(zZz.t0,160,84,1.6,g.look,bg)ce(8,84,128,60,d(-1007),function()g.look=dr.random(g.sex or 1)end)
ce(344,84,128,60,U.old and d(-971)or d(-1024),function()U.old=not U.old end)for f,v in ipairs(dr.PARTS)do
local h,m=8+(f-1)%2*236,278+(f-1)//2*72
local function a8(k)x[f]=(x[f]-1+k)%v[2]+1;g.look=table.concat(x,'.')end
s.mid(h,228,m,a.T(v[1]),16)
is(h,m+20,72,46,true,function()a8(-1)end)s.mid(h+72,84,m+33,x[f]..' / '..v[2],18,true)is(h+156,m+20,72,46,false,function()a8(1)end)end
ce(8,724,464,64,d(-1022),function()U.old=nil;if cA then a.save()end;s.back()end,true)end)end
end
do
local E,N,a,w,yO=Sim.coldEnv[3617]()
zOo[30]=function(c,S,ns)local b=a.st.towns[S.town]local aI=E.pay(b,S.tier,S.plot)
if S.tier>=2 and b.scarcity then aI=aI+aI*b.scarcity//100 end
local rm=aI+a.Body.craftBonus(w.at(b,S.plot),aI)ns=ns or(a.st.wk and a.st.wk.tempo)or 2
local iF=ns==3 and rm*15//100 or ns==1 and-(rm//10)or 0
if a.Career.spec(c,S)then iF=iF+aI*5//100 end
return N(0,rm+rm*yO(c,S.tier)//100+iF+(S.plus or 0))end
end
do
local zZz=Sim.coldEnv[3598]()
zOo[34]=function(k)zZz.c60=(zZz.c60*16807+11)%2147483647;return 1+zZz.c60//7%k end
end
do
local BA,E,G,V,a,aH,bU,d,gZ,w=Sim.coldEnv[3632]()
zOo[39]=function(i)local b=i and a.st.towns[i.t]if not b then return{{'h',d(-10966)}}end
local R=gZ(b)i.n=V(i.n or 1,1,#R)local q,c=a.st,a.st.hero
local o,bM=R[i.n],a.st.day//7
local e={{'h',a.People.name(o)},{'s',a.cap(G(aH:get(o.k)[1]))..' · '..w.name(b)}}e[#e+1]={'t',bU.fame(o)}e[#e+1]={'t',o.met==bM and G(BA:get(o.h>=7 and 1 or o.h>=4 and 2 or 3))or d(-10967)}
if o.cut then e[#e+1]={'s',a.F(d(-10968),o.cut)}end
local cH=q.min+30>a.DAY and d(-10969)e[#e+1]={'b',d(-10970),function()q.min=q.min+30;o.met=bM end,d(-10971),
o.met==bM and d(-10972)or cH or nil}e[#e+1]={'b',d(-10973),function()o.tried=bM
if a.rnd(10)+E.q(5)*2+(c.fame and c.fame[b.id]or 0)//20>=6 then
o.cut=4+a.rnd(4)+(9-o.h)//2
a.note(a.F(d(-10974),o.cut))
else a.note(d(-10975))end
end,nil,o.cut and d(-10976)or o.tried==bM and d(-10977)or nil}return e
end
end
do
local a,d,s,zZz=Sim.coldEnv[3599]()
zOo[40]=function(e,eJ,dA,gO)eJ=math.max(0,eJ)if dA()>eJ then gO(eJ)end
e[#e+1]={'img',282,function(t,h,m,r)local K=dA()s.round(h,m,r,48);s.mid(h,r,m+9,a.money(K*100),26,true)local function I(o,l,D_,aU,a3)s.btn(h+o*90,m+58+l*56,D_,46,aU,a3)end
local function ab(k,yq)return function()local y=dA();gO(y>(eJ-k)//yq and eJ or y*yq+k)end end
for k=1,9 do I((k-1)%3,(k-1)//3,84,tostring(k),ab(k,10))end
I(0,3,84,'0',ab(0,10));I(1,3,84,'00',ab(0,100));I(2,3,84,d(-761),function()gO(dA()//10)end)
I(3,0,178,d(-762),function()gO(eJ)end);I(3,1,178,d(-763),function()gO(eJ//2)end)I(3,2,178,d(-764),function()gO(eJ//10)end);I(3,3,178,d(-765),function()gO(0)end)
end}end
zOo[50]=function()if#s.stack>1 then s.stack[#s.stack]=nil;s.page=s.stack[#s.stack].page or 1;zZz.o52,zZz.nB1={},0;s.lean(s.stack[#s.stack][1]);return true end
return false
end
end
do
local G,a,d,kZ=Sim.coldEnv[3643]()
zOo[47]=function()local c=a.st.hero
local e={{'h',d(-11067)},{'s',d(-11428)}}for C,f in ipairs({'honest','crook','kind','cruel','brave','coward','generous','greedy','diligent','lazy','careful','reckless','loyal','faithless','modest','vain'})do
local k=a.Self.trail(f)if k>0 then e[#e+1]={'r',a.T(kZ[f]),'+'..k}end
end
local kF=c.acts or{}for j=#kF,1,-1 do
local i=kF[j]e[#e+1]={'s',(a.st.y0+i.day//336)..' · '..G.name(a.st.towns[i.town])..' · '..a.T(kZ[i.k])..' '..((i.n>0 and'+'or'')..i.n)}
end
return e
end
end
do
local E,G,W,Y,a,aO,aY,ak,cG,d,dc,hk,s,wJ,wq=Sim.coldEnv[3628]()
zOo[48]=function(cw)local H,by=dc(),Y()local v=H.d
if cw==0 then return hk(d(-9621),d(-9622),d(-9623),2)end
if cw then
local r=ak:get(cw)return hk(G(r.t)..'?',G(r.x)..d(-9624)..a.money(r.cost*40)..'.',d(-9625),1,cw)end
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
local o,gB,fK=r.ch[v.ch],wJ(v)local dX=10-by+v.did
local e={{'h',G(r.t)},{'s',d(-1321)..v.ch..d(-9635)},{'h',G(o[1])},{'t',aO(o[2],v.p)},by<v.rest and{'note',d(-9636)..v.rest-by..d(-9637)}
or{'bar',d(-4983),v.pr},{'img',#gB*26+4,function(t,h,m)for j,p in ipairs(gB)do
local bf=m+(j-1)*26
wq(t,h,bf,p[2]>=p[3],p[1])s.text(h+296,bf,p[3]==1 and(p[2]>=1 and d(-9638)or d(-4270))or p[4]and a.money(p[2])..' / '..a.money(p[3])or p[2]..' / '..p[3],18)
end
end}}if by<v.rest then
elseif v.pr>=100 then e[7]=fK and{'b',d(-9639),cG(5,1)}or{'t',d(-9640)}elseif dX>0 then e[7]={'s',d(-9641)..dX}
else
e[7]={'b',G(r.w),cG(4,1)}e[8]={'s',d(-9642)}e[9]={'b',G(r.b[1]),cG(4,2)}e[10]={'s',d(-9643)..G(ak:get(42).odds[(100-aY(v))//20+1])..d(-9644)}
end
e[#e+1]={'s',d(-9645)}e[#e+1]={'g',{a.money(400),cG(3,400)},{a.money(4000),cG(3,4000)},{a.money(40000),cG(3,40000)}}e[#e+1]={'b',v.auto and d(-9646)or d(-9647),cG(8,v)}
if v.k==2 and W().town~=v.c then e[#e+1]={'b',d(-1332),cG(14,'trip',v.c)}end
e[#e+1]={'b',d(-9648),cG(14,'dream',0)}return e
end
end
do
local N,Q,_,a,d,eb,w=Sim.coldEnv[3650]()
zOo[49]=function()local q,c=a.st,a.st.hero
local e={{'h',d(-11832)}}local R={}for C,D in ipairs(c.prom or{})do
local g=eb(D.w)if g then R[#R+1]={D.due,(D.k=='money'and d(-11833)..a.money(D.sum*Q)or d(-11834)..w.name(q.towns[g.town]))..' · '.._.name(g)}end
end
for C,D in ipairs(q.talk and q.talk.owed or{})do
if D.due then R[#R+1]={D.due,d(-11835)..a.money(D.full or D.amt or 0)}end
end
table.sort(R,function(i,o)return i[1]<o[1]end)if#R==0 then e[#e+1]={'t',d(-11836)}end
for C,u in ipairs(R)do e[#e+1]={'r',u[2],a.F(d(-11837),N(0,u[1]-q.day))}end
if c.inc and#c.inc.wait>0 then
e[#e+1]={'h',d(-11838)}local iQ={}for j,i in ipairs(c.inc.wait)do iQ[j]=i end
table.sort(iQ,function(i,o)return i.due<o.due end)for C,i in ipairs(iQ)do
e[#e+1]={'t',a.F(d(-11839),N(0,i.due-q.day),a.T(a.Incidents.deck:get(i.id)[3]))}end
end
local k=0
for C,n in ipairs(c.sec or{})do if not n.pub then k=k+1 end end
if k>0 then e[#e+1]={'s',a.F(d(-11840),k)}end
return e
end
end
do
local G,a,ak,d,dA,g1,ky,s,vl=Sim.coldEnv[3629]()
zOo[51]=function(y)if type(y)=='table'then return d(y[1],y[2])end return y or''end
zOo[52]=function(f)local j=ky:find(' '..f..' ',1,true);return j and ak:get(select(2,ky:sub(1,j):gsub('%S+',''))+1)end
zOo[53]=function()local u=g1()local v=dA('er_'..u[1])local e={{'h',G(v.t)..' · '..a.year()},{'t',G(v.x)},{'gap',6},{'s',d(-10614)}}
for C,l in ipairs(v.r)do e[#e+1]={'t','— '..G(l)}end
local P=a.st.ech and a.st.ech.lend
if P then e[#e+1]={'note',d(-10615)..a.money(P.v)..d(-10616)}end
local by={}for z in('war epidemic crisis boom flood building fair harvest strike'):gmatch('%a+')do if a.Press.active(z,a.st.hero.town)then by[#by+1]=a.lower(G(a.Press.KINDS:get(z).t))end end
if by[1]then e[#e+1]={'s',d(-1329)..table.concat(by,', ')..'.'}end
e[#e+1]={'img',60,function(t,h,m)local j=0
for Ha in('|'..vl):gmatch('|%a+ (%d+)')do
j=j+1
local ba=h+4+(j-1)*49
t:rect(ba,m+8,40,22)for B=4,j==u.i and 36 or 0,4 do t:line(ba+B,m+10,ba+B-2,m+28)end
if j<u.i then t:line(ba+4,m+19,ba+36,m+19)end
s.text(ba-2,m+36,Ha,14)end
end}if u.i<9 then e[#e+1]={'t',d(-10617)}end
return e
end
end
do
local a,ag,d,it,sQ,w6=Sim.coldEnv[3633]()
zOo[54]=function()local q,c=a.st,a.st.hero
local b=c and q.towns[c.town]local _=a.Press and a.Press.active
local m,F,K=a.year(),{},5
local function ab(y,du,dz)K=K+y;F[#F+1]={y,{du,dz}}end
if _ and b then
if _('war',b.id)then ab(200,'война','the war')end
if _('harvest',b.id)then ab(15,'неурожай','the failed harvest')end
if _('crisis',b.id)then ab(-30,'кризис','the crisis')end
if _('boom',b.id)then ab(5,'хорошие времена','the good times')end
end
if m>=1930 and m<1936 then ab(-20,'великая депрессия','the depression')end
if m>=1939 and m<1947 then ab(30,'карточки и дефицит','rationing and shortages')end
local bO=b and a.Towns and a.Towns.capital and a.Towns.capital(b)
if bO and(bO.state or 0)<0 then ab(15,'долги казны страны','the country\'s debts')end
return K,F
end
zOo[55]=function(y)local i=math.abs(y)return(y>0 and'+'or y<0 and'-'or'')..i//10 ..(i%10>0 and(a.ru and','or'.')..i%10 or'')..' %'end
zOo[56]=function(...)local e=w6(...)local q=a.st
local g,r=q.px or 10000,q.wx or 10000
local C,aL=sQ()local R={}for C,u in ipairs(aL)do R[#R+1]=a.T(u[2])end
table.insert(e,2,{'r',d(-11015),it.pct((g-10000)//10)})
table.insert(e,3,{'r',d(-11016),it.pct((r-10000)//10)})table.insert(e,4,{'s',#R>0 and ag(d(-11017),table.concat(R,', '))or d(-11018)})
return e
end
end
do
local a,d,hZ,iv,jG,s,tl,w,zO=Sim.coldEnv[3609]()
zOo[57]=function(i)local q,c=a.st,a.st.hero
local a8,gs=tl()local e={{'h',d(-850)}}if#gs==0 then e[#e+1]={'t',d(-1481)};return e end
if not i and#gs>1 then
for C,b in ipairs(gs)do e[#e+1]={'b',w.name(b),function()s.go('estates',b.id)end,a.F(d(-1482),#a8[b.id]+(c.home and c.home.flat and c.home.town==b.id and 1 or 0))}end
return e
end
local b=q.towns[i or gs[1].id]e[#e+1]={'s',w.name(b)}
local ac=c.home
if ac and ac.flat and ac.town==b.id then
e[#e+1]={'b',a.F(d(-997),ac.flat),s.link('home')}end
for C,j in ipairs(a8[b.id]or{})do
local f,g=w.at(b,j)local bo=c.town==b.id
if not f then
e[#e+1]={'b',d(-904),function()if bo then s.go('spot',j)else a.note(d(-1483))end end}
else
local cs=w.condOf(g)>0 and iv:index(f.id)e[#e+1]={'g',{a.T(f.name),function()if cs then if bo then hZ(b,j)end;s.go('house',{t=b.id,i=j,own=true})elseif bo then s.go('spot',j)else a.note(d(-1484))end
end},{d(-1485),function()s.mapAt(b,j)end}}local I=a.Biz and a.Biz.of and a.Biz.of(b,j)if I then e[#e][4]={d(-1486),function()s.go('biz_one',I)end}end
e[#e+1]={'s',f.cap>0 and w.condOf(g)>0 and zO(b,j,jG(b,j))..'.'or w.condOf(g)==0 and d(-1487)
or a.F(d(-1488),w.condOf(g))}end
end
return e
end
end
do
local AE,E,G,Q,W,a,cp,d,dn,dx,i0,ik,jn,s,yx,yy=Sim.coldEnv[3610]()
zOo[58]=function(f)local er=a.W.NATIONS;return er[(f+a.st.seed)%#er+1]end
zOo[59]=function(n)
local cI=s.wrap(n,20,446)return{'img',#cI*26+2,function(t,h,m)for j,P in ipairs(cI)do s.bold(h,m+(j-1)*26,P,20)end end}end
zOo[60]=function()return{'img',14,function(t,h,m,r)t:line(h-2,m+6,h+r+2,m+6)end}end
zOo[61]=function()local aT,c,b=dn(),W(),E.town()local e={{'h',d(-1993)}}for C,a0 in ipairs(aT.ev)do
local f=i0:get(a0.k)local bo=jn(a0,b.id)e[#e+1]=dx(G(f.t)..' · '..G(AE(a0)))e[#e+1]={'t',G(f.e)}
e[#e+1]={'s',a.F(d(-1994),a0.left)..(bo and''or' '..d(-1995))}if a0.k=='building'and bo then
e[#e+1]={'b',cp(G(f.o[1][1])),function()yy(f.o[1],c,b);a.note(d(-1996));a.save()end,nil,yx(f.o[1],c,b)}
elseif not bo and a0.town>0 then
e[#e+1]={'b',d(-1997),function()s.go('trip',a0.town)end}end
e[#e+1]=ik()end
if#aT.ev==0 then e[#e+1]={'t',d(-1998)}end
return e
end
zOo[62]=function(D,c,b)local o=D.fx and D.fx.cash
if D.sp=='site'then
if c.did.site==a.st.day then return d(-468)end
if b.gov<o*Q then return d(-1668)end
o=nil
end
if D.need and c.energy<D.need then return d(-1669)end
if o and o<0 and c.cash<-o*Q then return d(-226)end
end
end
do
local E,Eq,G,L,Q,W,_,a,aM,ag,as,c5,d,dq,dv,fP,fc,iI,iM,j8,ms,pL,qk,s,s9,tV,tx,w,xR=Sim.coldEnv[3613]()
zOo[64]=function()local c=W();return c.home and c.home.town==c.town end
zOo[65]=function()local q,c,x=a.st,W(),ag()local p=fP()local e=as.tree()table.insert(e,2,{'g',{d(-3639),s.link('legacy')},{d(-3640),s.link('testament')}})e[1]={'h',d(-973)..(x.gen>1 and' · '..d(-3641)..x.gen or'')}
if p then
e[#e+1]={'bar',_.name(p)..d(-3642),p.love}Eq(e,c,x,p)else
e[#e+1]={'t',d(-3643)}
e[#e+1]={'b',d(-986),s.link('people')}end
for j=6,#x.kids do
local f=x.kids[j]e[#e+1]={'b',iM(f)..', '..fc(f),function()s.go('kid',j)end,f.away and d(-3644)or d(-3645)}end
local gT,e9,aA,mW=pL(c,x,p)
if gT+e9+aA+mW>0 then
e[#e+1]={'s',a.F(d(-3646),a.money(e9),(gT+1)//2)}if aA+mW>0 then
local a4={}if aA>0 then a4[1]=a.F('{1} — {2}',c5(p),a.money(tV(a.st.towns[p.town],aA)))end
for C,f in ipairs(x.kids)do if f.work then a4[#a4+1]=a.F('{1} — {2}',G(xR(f)),a.money(tV(a.st.towns[f.wt],tx(c,f))))end end
e[#e+1]={'s',d(-3647)
..table.concat(a4,', ')..'.'}end
if x.kids[1]then e[#e+1]={'s',d(-3648)}end
end
local b=E.town()if w.has(b,'heal2')and#x.kids<5 and iI()and(c.home.own or p and p.mate>=2)then
e[#e+1]={'b',d(-3649),function()x.adopt=q.day
local ea=a.rnd(2)==1
aM('adopt',{nm=s9(ea,a.rnd(12)),f=ea,m=3+a.rnd(6)})end,a.money(25*Q),x.adopt and q.day-x.adopt<30 and d(-3650)or nil}
end
return e
end
zOo[66]=function()local c,x=W(),ag()local p=fP()local cq={}
for k=1,2 do cq[#cq+1]=j8(k)end
local fy=x.kids
local k=L(5,#fy)local e={{'h',d(-3694)..(x.gen>1 and' · '..d(-3641)..x.gen or'')},{'img',(cq[1]and 80 or 0)+56+(k>0 and 100 or 0),function(t,C,m)local de=118
if cq[1]then
local r=464//#cq
s.text(14,m,d(-3695),16);m=m+22
for j,g in ipairs(cq)do
local h=8+(j-1)*r
dv(t,h,m,r-18,46,_.name(g),dq(g.age))if j<#cq then t:line(h+r-18,m+23,h+r,m+23)end
end
de=8+(#cq-1)*r+(r-18)//2
t:line(de,m+46,de,m+58);m=m+58
end
t:line(de,m,118,m);t:line(118,m,118,m+4);m=m+4
dv(t,8,m,220,48,E.name(c),dq(E.age())..d(-3696))if p then
dv(t,252,m,220,48,_.name(p),dq(p.age)..' · '..(p.mate<3 and G(ms[p.mate])or p.f and d(-3697)or d(-3698)),function()s.go('person',p)end)
t:line(228,m+21,252,m+21);t:line(228,m+27,252,m+27)else s.text(256,m+14,d(-3699),17)end
m=m+48
if k==0 then return end
local r=464//k
local aW=p and 240 or 118
t:line(aW,m,aW,m+12);t:line(8+r//2-4,m+12,8+(k-1)*r+r//2-4,m+12)m=m+12
for j=1,k do
local f,h=fy[j],8+(j-1)*r
local bb=h+r//2-4
t:line(bb,m,bb,m+8)dv(t,h,m+8,r-8,k<=3 and 66 or 48,iM(f),dq(fc(f)),function()s.go('kid',j)end)if k<=3 then s.text(h+5,m+52,fc(f)<7 and d(-3645)or qk(f),14)end
end
end}}a.Pulse.tree(e,c)
if#fy>5 then e[#e+1]={'s',d(-3700)..(#fy-5)..d(-3701)}end
if k==0 then
e[#e+1]={'t',p and d(-3702)
or d(-3703)}end
return e
end
end
do
local G,a,d,jS=Sim.coldEnv[3608]()
zOo[67]=function(c)local F={}for C,f in ipairs({'scar','shell','record','foreign'})do
if c.traits and c.traits[f]and jS[f]then F[#F+1]={G(jS[f][1]),G(jS[f][2])}end
end
local c4=a.BodyParts
if c4 and c.body then
for C,P in ipairs(c4.lines(c))do if P[3]then F[#F+1]={P[1],P[2]}end end
local ct=c4.closed(c)if ct~=''then F[#F+1]={d(-1306),ct}end
end
local aR=a.Self
if aR and a.st.hero==c then
local b=a.Hero.town()local a4={}for C,g in ipairs(aR.regardParts(b))do a4[#a4+1]=g[2]..(g[1]>0 and' +'or' ')..g[1]end
F[#F+1]={a.F(d(-1307),aR.meetWord(aR.regard(b))),#a4>0 and d(-1308)..table.concat(a4,', ')..'.'or d(-1309)}
local K,k=0,{}for C,i in ipairs(aR.assets(c))do K=K+i[2];k[i[1]]=(k[i[1]]or 0)+1 end
local bK,j={},0
for fH in d(-1310):gmatch('[^|]+')do
j=j+1
local o=k[({'home','house','plot','biz','car','paper'})[j]]
if o then bK[#bK+1]=o>1 and fH..' '..o or fH end
end
F[#F+1]={a.F(d(-1311),a.money(K)),(#bK>0 and a.cap(table.concat(bK,', '))..'. 'or'')..d(-1312)}
local aO={}local Gu=aR.tags(c)local r,j=d(-1313),0
for fH in r:gmatch('[^|]+')do
j=j+1
if Gu[({'honest','crook','kind','cruel','brave','coward','generous','greedy'})[j]]then aO[#aO+1]=fH end
end
if#aO>0 then F[#F+1]={d(-1314),a.cap(table.concat(aO,', '))..'.'}end
end
return F
end
end
Sim.ov=zOo error('',0)
