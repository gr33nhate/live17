local zOo={}
do
local Ct,E,EO,J,M,V,X,a,aE,aK,ab,aj,bw,c4,cd,d,da,eu,f2,fU,fl,g6,h4,h7,hU,ie,ja,kJ,lS,mY,me,nS,qc,rz,s,uL,y=Sim.coldEnv[6689]()
zOo[1]=function(z,eK,bR)
if a.Games and a.Games[z]then return a.Games[z](eK,bR)end
bR(X(10+da().mech+E.q(3)*8+E.q(4)*4+a.rnd(50),0,100))end
zOo[2]=function(bI)return bI<30 and 0 or bI<55 and 1 or bI<80 and 2 or 3 end
zOo[3]=function(k)local q=a.st;q.min=M(a.DAY,q.min+k)end
zOo[4]=function(c,D)local b,t=a.st.hero,da()if b.cash<D.price then return a.F(d(-4292),a.money(D.price-b.cash))end
if#t.cars>=4 then return d(-4293)end
a.pay('hero',{c.id,D.new and'biz'or'folk'},D.price,'vehicle')t.cs[c.id*100+D.m]=2
t.cars[#t.cars+1]={m=D.m,c=D.cond,t=c.id,w=0}
t.car=#t.cars
bw({'136','136'},a.T(g6:get(D.m)[1])..', '..a.money(D.price))if D.said>D.cond then return a.F(d(-4295),D.said,D.cond)end
end
zOo[5]=function(j)local t,c=da(),E.town()local w=t.cars[j]if not w or w.t~=c.id then return end
local cb=me(w)local aA=c.biz>=cb and'biz'or c.folk>=cb and'folk'if not aA then return d(-4296)end
a.pay({c.id,aA},'hero',cb,'vehicle')table.remove(t.cars,j)t.car=t.cars[1]and 1 or nil
return a.F(d(-658),a.money(cb))end
zOo[6]=function(w)local b,c=a.st.hero,E.town()local k=rz(w)if w.c>=9 then return d(-1780)end
if b.cash<k then return a.F(d(-4297),a.money(k))end
a.pay('hero',{c.id,'biz'},k,'repair')w.c=M(10,w.c+4)return d(-4298)end
zOo[7]=function(w)
local q,b,t=a.st,a.st.hero,da()if w.c>=9 then return d(-1780)end
if t.fix==q.day then return d(-4299)end
if b.energy<22 then return d(-4300)end
if q.min+120>a.DAY then return d(-466)end
t.fix=q.day
mY(120)b.energy=b.energy-12
fU(g6:get(w.m).k=='car'and a.rnd(3)>1 and'motor'or'wheel',{id='fix_home',lv=t.mech},function(bI)local k=f2(bI)
w.c=X(w.c+({-1,2,4,6})[k+1],1,10)t.mech=M(100,t.mech+k)a.note(k==0 and d(-4301)or a.F(d(-4302),k,w.c))
end)end
zOo[8]=function(o)if not o then local w=nS();o=w and g6:get(w.m)end
if not o then return end
local dk,b=a.BodyParts,a.st.hero
if o.k=='car'then return dk.able(b,'drive')end
if o.k=='cart'and o.kg<=10 then return dk.able(b,'cycle')end
return dk.able(b,'see')
end
zOo[9]=function(bH)local t,w=da(),nS()if not w then return end
local o=g6:get(w.m)if fl.unable(o)then return end
if o.k=='boat'and bH then
for g=1,2 do local p=a.st.towns[bH[g]];if y.count(p,'fishery')+y.count(p,'port')==0 and J.around(p,'w')==0 then return end end
end
return{id='own',name=o[1],per=o.per,add=10,fare=o.fare,tire=o.tire,own=t.car}end
zOo[10]=function(e,bH,as,aY,Z)local A=fl.ride(bH)if not A then return end
local aF,dB=J.leg(bH,A)if a.Road and g6:get(nS().m).k~='boat'then
table.insert(e,Z or#e+1,{'b',aY..a.T(A.name),function()a.Road.start('ride',as)end,a.span(aF)})
return
end
local i,h=V.by.go,{to=as,mode=A}table.insert(e,Z or#e+1,{'b',aY..a.T(A.name),function()local W=V.run(i,nil,h)if a.st.hero.dead then a.forget();s.home('dead')elseif W then
local o=E.town().cells[1]if a.Map then a.Map.pin,a.Map.center=o,o end
s.home('map')end
end,a.span(aF)..(dB>0 and' · '..a.money(dB)or''),V.can(i,nil,h)})end
zOo[11]=function()local w=nS();return w and rz(w)end
zOo[12]=function(b,c,j,h)local Fu=b.energy
local F=uL(b,c,j,h)local A=h.mode
if A.id=='foot'and aK(28)>0 then b.energy=b.energy+(Fu-b.energy)*15//100 end
local w=A.own and da().cars[A.own]if w then
w.t,w.w=b.town,w.w+1
local o=g6:get(w.m)local yb=o.brk==0 and o.k=='cart'if a.rnd(100)<=(yb and 12-w.c or o.brk*(13-w.c)//10)then aj.push('th_break',{s=a.rnd(yb and 2 or 4),p=rz(w)})end
end
return F
end
zOo[13]=function(i)return aE(8+i.s)..(i.tried and' '..d(-4304)or'')end
zOo[14]=function(i)return i.s<=2 and d(-4305)or d(-4306)end
zOo[15]=function(i)local t=da()fU(i.s<=2 and'wheel'or'motor',{id='fix_way',lv=t.mech},function(bI)local k=f2(bI)local av
if k==0 and i.s>2 and eu(9)then k=1;av=d(-4307)end
local aF=({40,35,25,15})[k+1]mY(aF)E.fx({energy=-5})if k>0 then
t.mech=M(100,t.mech+k)av=(av or'')..a.F(d(-4308),k,aF)else
av=d(-4309)
aj.push('th_break',{s=i.s,p=i.p,tried=true})end
local u=a.st.scenes and a.st.scenes[1]if u and u.id=='th_break'then u.out=av else a.note(av)end
end)return false
end
zOo[16]=function(i)if i.tried then return d(-4304)end end
zOo[17]=function(i)a.pay('hero',{a.st.hero.town,'biz'},i.p,'repair')mY(50)return d(-4311)
end
zOo[18]=function(i)if a.st.hero.cash<i.p then return a.F(d(-4312),a.money(i.p))end end
zOo[19]=function(c,z,m,fJ)local u=kJ:get(z)hU(m,88)s.bold(16,m+5,a.T(u[1]),20)qc(m+7,d(-4327)..a.money((c4(c,z))),16)ja(16,m+(s.big()and 23 or 27),a.T(u[2]),446)s.text(16,m+58,d(-4328),16)
if not fJ then s.btn(344,m+44,126,40,d(-4326)..a.money(Ct(c,z)),function()cd(EO(c,z))end,true)end
end
zOo[20]=function(e,f)local b=a.st.hero
if not f.rel or f.town~=b.town or b.things==nil then return end
local k=0
for z in pairs(b.things)do
if k<4 and h7[z]and aK(z)>(h4(z)and 1 or 0)and lS(z,'g')then
k=k+1
e[#e+1]={'b',d(-4378)..ab(z),function()local u=kJ:get(z)local cH=f.tr or a.Talk and a.Talk.temper(f)or 1
local B,B,B,B,B,ap=ie(z)local e0=u.like and u.like:find(tostring(cH),1,true)and 2 or(z+cH)%5==0 and 0 or 1
local v=e0==0 and-2 or(e0==2 and 10 or 5)+M(e0*3,ap//80)eu(z)f.giftDay=a.st.day
f.rel=X(f.rel+v,0,100)if f.mate and f.love and v>0 then f.love=X(f.love+v//2,0,100)end
cd(a.F(d(-4379),a.T(u[1]),(v>0 and'+'or'')..v))
end,nil,a.st.day-(f.giftDay or-99)<7 and d(-2770)or nil}end
end
end
end
do
local D3,E,G,R,S,X,a,aB,aC,aL,ah,ai,ba,c4,cT,d,e4,eb,ho,mi,qM,rp,wC,y=Sim.coldEnv[6690]()
zOo[21]=function(bO,...)a.news(bO,0,...);aC.stop=a.newsText(a.st.news[1])end
zOo[22]=function(gh,bw)local b=S()b.health,b.hurt=0,{[gh]=100}E.die()if b.dead then b.dead.note=bw end
end
zOo[23]=function(u)return(u.h or 0)>a.st.day end
zOo[24]=function(g,bx)
local b=S()b.ail=b.ail or{}local u=b.ail[g]or{s=1}b.ail[g]=u
if bx then u.v=true end
local a3=a.BodyParts.AIL[g]if a3=='heart'or a3=='back'or a3=='stomach'then a.BodyParts.set(b,a3,1)end
if a3=='lungs'and a.BodyParts.get(b,'lungs')==0 then a.BodyParts.set(b,'lungs',1)end
return u
end
zOo[25]=function(g,l)local m=a.year()if g=='heart'then return 0,m<1950 and 65 or m<1980 and 80 or 93,0
elseif g=='tb'then if m<1946 then return 34-l*6,45,0 end return 96-l*4,4,0
elseif g=='ulcer'then return m<1945 and 80 or 93,10,m<1930 and 6 or m<1945 and 3 or 1
elseif g=='tumor'then return X(50+(m-1930)//2-l*14,8,85),12,(m<1945 and 6 or 2)+l
elseif g=='sugar'then return 0,m<1923 and 35 or 95,0 end
return 10,80,0
end
zOo[26]=function(g,l)return a.medCost(e4:get(g).p*R*(7+l*3)//10)end
zOo[27]=function(g,aR,gh)local b,v=S(),e4:get(g)if b.inj and b.inj.w>=v.w then return''end
b.inj={k=g,w=v.w,g=v.g}
E.fx({health=-math.min(8*v.g,math.max(0,b.health-8)),energy=-20},gh or'work')a.news({'18u','18u'},0,v.n,aR or'')return G(v.n)..'. '..(aR and G(aR)or'')end
zOo[28]=function(g,aR)if not(a.Maim and a.Maim.give(g,false,aR))then return''end
return aC.stop
end
zOo[29]=function(aF)if ai(1000000)>aF*(a.year()<1960 and 26 or 20)//10 then return end
if ai(100)<=14 then
return aC.kill('crash',e4:get('cause').crash)or''end
local aR={'18v','18v'}local l=aC.hurt(({'ribs','head','leg','arm'})[ai(4)],aR,'crash')
if ai(100)<=7 then l=aC.maim(({'leg','lame','eye','arm'})[ai(4)],aR)end
return l
end
zOo[30]=function(b)local k=0
b.exam=a.st.day
for B,u in pairs(b.ail or{})do if not u.v then k=k+1;u.v=true end end
return k>0 and d(-4667)
or d(-4668)end
zOo[31]=function(b)b.inj.c,b.inj.w=true,math.max(1,(b.inj.w*6+9)//10)return d(-4672)
end
zOo[32]=function(b)local aQ=rp()local F={}if b.ill then b.ill=nil;E.fx({health=6});F[#F+1]=d(-4677)else E.fx({health=8});F[#F+1]=d(-4678)end
if b.inj and not b.inj.c then b.inj.c,b.inj.w=true,math.max(1,(b.inj.w*6+9)//10);F[#F+1]=d(-4679)end
return a.F(d(-4680),y.name(aQ),table.concat(F,', '))end
zOo[33]=function(b)aC.clocks().free=a.st.day
local cP=b.ill
if cP then cP.sev,cP.len=1,cP.days+(cP.sev==2 and 6 or 4)end
E.fx({health=5})return d(-4683)
end
zOo[34]=function(b,c,j,g)local u,v=b.ail[g],e4:get(g)
aB(-c4(g,u.s),'gov')local hd,pH,he=ba(g,u.s)if ai(100)<=he then
aC.kill('table',{'19F','19F'})return''end
if v.op then b.energy=math.max(5,b.energy-40)end
local p,l=ai(100)if p<=hd then
b.ail[g]=nil;l=d(-4688)if g=='ulcer'or g=='back'then a.BodyParts.set(b,a.BodyParts.AIL[g],0,true)end
elseif p<=hd+pH then u.h,u.s=a.st.day+168,math.max(1,u.s-1);l=d(-4689)
else l=d(-4690)end
a.news({'{1}{2}','{1}{2}'},0,v.n,l)return G(v.n)..l
end
zOo[35]=function()a.st.min=a.DAY-120;E.fx({health=3,energy=30,mood=10});return d(-4695)end
zOo[36]=function(b)local o=aC.clocks()local cI=a.st.day-(o.guest or-9)<6
o.guest=a.st.day
if cI then return d(-4699)end
E.fx({food=25,mood=-3})return d(-4700)
end
zOo[37]=function(g)local b=a.st and a.st.hero;return b and b.tm and b.tm.have[g]end
zOo[38]=function(g)local cL,v=aC.temper().have,aL:get(g)cL[g]=a.year()if v.op then cL[v.op]=nil end
a.news({'19T','19T'},0,v.n)end
zOo[39]=function(bV)local k=0
for g in pairs(aC.temper().have)do k=k+(aL:get(g).p[bV]or 0)end
local cH=D3[bV]if cH then k=k+a.clamp(a.Self.trail(cH[1]),-3,3)*cH[2]//2 end
return k
end
zOo[40]=function(z)return e4:get('craft')[z]end
zOo[41]=function(cv)return G(e4:get('rank')[cv>=90 and 5 or cv>=70 and 4 or cv>=45 and 3 or cv>=20 and 2 or 1])end
zOo[42]=function(z,ao)local b=S()b.crafts=b.crafts or{}b.crafts[z]=math.min(10000,(b.crafts[z]or 0)+ao)end
zOo[43]=function(b)local o=b.course
o.done=o.done+1
if o.done<o.need then return ah(d(-4718),o.done,o.need)end
b.edu,b.learnt,b.course=o.lv,0,nil
b.stats[4]=math.min(10,b.stats[4]+1)cT({'19l','19l'},e4:get('course')[o.kind],b.stats[4])
return aC.stop
end
zOo[44]=function(b,c,j,h)local Q=ho(c,b.edu+1)a.pay(h and eb(b)or'hero',{c.id,'gov'},mi[Q],'study')b.course={lv=b.edu+1,kind=Q,town=c.id,need=math.max(4,qM[Q]-math.max(0,E.q(4))),done=0,miss=0}if h then b.bond={w=8,fee=mi[Q],town=c.id,plot=b.job.plot}end
return d(-4724)end
zOo[45]=function()aC.gain(13,500);aC.gain(14,300);return d(-4727)end
zOo[46]=function(ap)local b,I=S(),a.Money
local dT=ap-b.cash
if dT<=0 then return''end
local F=''local e=math.min(dT,b.bank)if e>0 then a.pay('bank','hero',e,'deposit');dT=dT-e;F=ah(d(-4753),a.money(e))end
if dT>0 and I and I.medical then
I.medical(dT)F=F..ah(d(-4754),a.money(dT))end
return F
end
zOo[47]=function()local b=S()
local zu,jv=b.health,b.hurt
wC()if b.health==0 and zu>0 and b.hurt.age==100 then b.health,b.hurt=zu,jv end
end
end
do
local Ch,E,G,Hc,Hd,I,J,M,N,R,V,X,a,aL,aa,ag,ah,aj,ak,ar,at,b6,bQ,bh,ck,d,eb,f2,fU,iA,il,jJ,jo,kE,kM,oB,od,qI,s,s3,sO,t4,vT,y,zl,zq,zZz=Sim.coldEnv[6691]()
zOo[48]=function(b,T,oI)local fP=kE(b,T,oI)return fP//6+((T.wn or 0)%6<fP%6 and 1 or 0)end
zOo[49]=function(k)a.Self.fame(a.st.hero.town,k)end
zOo[50]=function(u)local b,F=a.st.hero,{}local c6,aB=eb()local o=(u.cash or 0)*R+(u.pay or 0)*(aB or 420)//100
if o~=0 then
o=b6(c6 or{b.town,'biz'},o,'bonus')if o~=0 then F[1]=(o>0 and'+'or'-')..at(o>0 and o or-o)end
end
a.Self.apply(u,{as={en='energy',st='stress',hp='health',cash='_',pay='_',skill='_',raise='_'},why='work',parts=F})
local l=a.Self.words(F)if u.skill then l=l..od((u.skill+1)//2)end
local T=b.job
if u.raise and T and(T.raises or 0)<6 then
T.plus,T.raises=(T.plus or 0)+u.raise*R,(T.raises or 0)+1
l=l..' '..ah(d(-5644),at(kE(b,T)))
end
return(l:gsub('^ ',''))end
zOo[51]=function(c,my,ec,cj)local k=-b6({c.id,'gov'},-ec*R,'fine')
bh(-6)a.news({'1OD','1OD'},c.id,my,at(k))return ah(d(-5646),at(k))end
zOo[52]=function(l,i)if l:find('$',1,true)and a.Story then l=a.Story.sums(l)end
if l:find('<',1,true)then
local dX=i.f
if dX==nil then dX=a.st.hero.sex==2 end
l=l:gsub('<(.-)|(.-)>',dX and'%2'or'%1')end
if l:find('{',1,true)then
local B,aB,B,g=eb()aB=aB or 420
l=l:gsub('{(%w)}',function(o)if o=='c'then return y.name(a.st.towns[i.c])
elseif o=='e'then return g and G(g.name)or''elseif o=='w'then return G(aL:get(i.kd)[1])elseif o=='m'then return type(i.m)=='number'and at(i.m)or i.m or''elseif o=='q'or o=='h'then return G(o=='q'and a.vary('hc_'..i.kd,qI:get(i.kd)[2],i)or qI:get(i.kd)[3])
elseif o=='1'then return at(aB*16//100)elseif o=='2'then return at(aB*8//100)elseif o=='3'then return at(aB*12//100)end
return tostring(i[o]or'')end)end
return l
end
zOo[53]=function(i)local v=iA:get(i.id);return G(i.t2 and v.t2 or v.t)end
zOo[54]=function(i)return ck(G(a.vary('wk_'..i.id,iA:get(i.id).x,i)),i)end
zOo[55]=function(b,c,j,h)local T,eP=b.job,b.health
local cO=T.due
local l=Hd(b,c,j,h)if b.dead or b.job~=T then return l end
local r,q=bQ(),a.st
if r.tempo==3 then b.energy=N(0,b.energy-8);E.fx({mood=-2})elseif r.tempo==1 and b.skill<ag.tier[T.tier].top and a.rnd(10)==1 then b.skill=b.skill+1 end
T.wn=(T.wn or 0)+1
b.workDay=q.day
a.Career.shift(b,c)local n,g=jJ(c,T.plot)if n and(n[1]==15 or n[1]==16)and a.weekday()==6 then bh(1)end
if T.due>cO and b.health>=eP then l=ah(d(-544),at(T.due))end
if a.weekday()==3 and q.day-r.ev>=(q.detail==1 and 130 or q.detail==3 and 35 or 84)and aj.waiting()==0 and a.rnd(100)<=40 and not(b.jail or b.army)then
I.happen(n)r.ev=q.day
end
return l
end
zOo[56]=function(b,c)local bU=b.job.tier
local l=Hc(b,c)local T=b.job
if T.tier~=bU then a.Bio.post(b);return ah(d(-5656),I.title(c,T.plot,T.tier),at(kE(b,T)))end
return l
end
zOo[57]=function()local q,b,r=a.st,a.st.hero,bQ()local T=b.job
if not(T and T.town==b.town and jJ(q.towns[T.town],T.plot))then return d(-463)end
if q.day-r.hl<7 and not r.hc then return ah(d(-5657),N(1,7-(q.day-r.hl)))end
if b.energy<20 then return d(-5658)end
end
zOo[58]=function()local an=zq()if an then return a.note(an)end
local q,b,r=a.st,a.st.hero,bQ()local Q=r.hc or jJ(q.towns[b.job.town],b.job.plot)[3]
b.energy=b.energy-8
r.hc,r.hl,r.hn=nil,q.day,N(r.hn,q.day+14+a.rnd(14))fU(Q,{lv=b.skill<30 and 1 or b.skill<60 and 2 or 3,hard=true},function(bI)local l=f2(bI)if#r.log<4 and(l==3 and a.rnd(2)==1 or l==0 and a.rnd(3)==1)then r.log[#r.log+1]={k=Q,s=l,d=q.day+15+a.rnd(40)}end
r.hk=r.hk+1
local av=''local c6,aB=eb()if c6 then
local k=l>0 and b6(c6,N(R,aB*({4,9,16})[l]//100),'bonus')or 0
if k>0 then av=ah(d(-5659),at(k))end
av=av..od(({1,1,2,4})[l+1])if l==0 then E.fx({mood=-8});av=av..d(-5660)end
if l==3 then
E.fx({mood=8});bh(2);r.h3=r.h3+1
av=av..d(-5661)if r.h3%5==0 then b.hasRec=true;av=av..d(-5662)end
end
end
oB(l,Q,av)
end)end
zOo[59]=function(as)local b,r=a.st.hero,bQ()if b.town==as then return true end
local bH,am,nN,dB
for B,n in ipairs(J.roadsOf(b.town))do if n[1]==as or n[2]==as then bH=n end end
if not bH then return false,d(-670)end
for B,A in ipairs(J.MODES)do
local aF,x=J.leg(bH,A)if aF and(not am or aF<am)then am,nN,dB=aF,A,x end
end
local c6=eb()or'world'local xH=b6(c6,dB,'fare')local W,aR=V.run(V.by.go,nil,{to=as,mode=nN})if not W or b.town~=as then
if xH>0 then a.pay('hero',c6,M(xH,b.cash),'fare')end
return false,aR
end
if nN.tag and a.st.day>=r.road and aj.waiting()==0 and a.rnd(100)<=55 and not b.dead then
local g=a.rnd(8)if g==r.rl then g=g%8+1 end
if aj.push(g==5 and'wk2'or'wk3',{id='r'..g,c=as})then r.rl,r.road=g,a.st.day+6 end
end
return true
end
zOo[60]=function(o)
local b=a.st.hero
if not o.on and b.town==o.c then
o.on,o.e=true,a.st.day+o.days
b6(eb()or'world',o.m,'trip')end
end
zOo[61]=function(i)local r,b=bQ(),a.st.hero
r.tno=0
local o={c=i.c,h=b.town,k=i.kd,s=a.st.day,e=a.st.day+i.n+3,days=i.n,p=0,n=5+i.n//2,d=-1,u={},m=i.m}
r.trip=o
local W=il(i.c)sO(o)return G(aL:get(i.kd)[2])..' '..(o.on and d(-5684)or d(-5685))
end
zOo[62]=function(aI,i)local r,b=bQ(),a.st.hero
if aI=='go'then return Ch(i)elseif aI=='more'then
if a.rnd(100)<=51+E.q(5)*10 then i.m=i.m+N(R,i.m*6//10)else E.fx({mood=-4})end
return ah(d(-5686),at(i.m))..Ch(i)..' '
elseif aI=='no'then
r.tno=r.tno+1;r.tn=a.st.day+45*r.tno
return r.tno>1 and d(-5687)or''end
r.hc=i.kd
return''end
zOo[63]=function(o)local p=o.p*10//o.n;return p<6 and 1 or p<10 and 2 or p<15 and 3 or 4 end
zOo[64]=function()local r,b,q=bQ(),a.st.hero,a.st
local o,T=r.trip,b.job
local t=zl(o)r.trip,r.tc=nil,(r.tc or 0)+1
local l=''if o.g then
for B,f in ipairs(b.pp)do if f.town==o.h then f.rel=X(f.rel+3,0,100)end end
E.fx({mood=4})l=d(-5688)
end
if T then
local c6,aB=eb()local k=b6(c6,aB*({0,10,25,45})[t]//100,'bonus')if k>0 then l=l..ah(d(-5689),at(k))end
local cr=({0,1,3,6})[t]+(o.k=='study'and t>1 and 3 or 0)if cr>0 then l=l..od(cr)end
if t==4 or t==3 and o.k=='study'then l=l..' '..ar({rec=1,raise=t==4 and 3 or 2})
elseif t==1 then E.fx({mood=-10});r.tn=q.day+90 end
end
a.news(t==1 and{'1Ow','1Ow'}or t==2 and{'1Ox','1Ox'}or t==3 and{'1Oy','1Oy'}or{'1Oz','1Oz'},b.town)
aj.push('wk1',{id='te'..t,c=o.c,m=l})end
zOo[65]=function(j)local r,b,q=bQ(),a.st.hero,a.st
local o,i=r.trip,s3:get(j)if q.day>o.e then return a.note(d(-5694))end
if b.energy<i[3]+4 then return a.note(d(-5695))end
if q.min+i[2]*60>a.DAY then return a.note(d(-466))end
local u,av,ao=i[6],i[7],i[4]if u.gift and b.cash<4*R then return a.note(ah(d(-256),at(4*R)))end
q.min,b.energy,o.u[j]=q.min+i[2]*60,b.energy-i[3],1
if i[5]>0 and a.rnd(100)>57+E.q(i[5])*10 then u,av,ao=i[8]or{},i[9],0 end
local l=G(av)local c=q.towns[o.c]if u.pal then
local aA=aa.chance(c,y.find(c,'bed')[1]or 1,100)if aA then l=l..ah(d(-5696),aa.name(aA))end
elseif u.bribe then
local k=b6({c.id,'biz'},(8+a.rnd(10))*R,'bribe')E.fx({mood=-8});l=l..' +'..at(k)..'.'if a.rnd(100)<=25 then l=l..d(-5697)..(I.caught(c,{'1P2','1P2'},90,14)or'')end
elseif u.gift then b6({c.id,'biz'},-4*R,'gift');o.g=1
else
local n=ar(u)if n~=''then l=l..' '..n end
ao=u.p or ao
end
if ao~=0 then
o.p=N(0,o.p+ao)if ao>0 then o.d=q.day end
l=l..ah(d(-5699),(ao>0 and'+'or'')..ao)end
a.note(l)end
zOo[66]=function(c,b1)local P={}for B,n in ipairs(J.roadsOf(c.id))do if b1~='train'or n[4]==1 then P[#P+1]=n end end
table.sort(P,function(i,e)if i[3]~=e[3]then return i[3]<e[3]end return i[1]+i[2]<e[1]+e[2]end)local k=#P
if k>3 then P={P[1],P[(k+1)//2],P[k]}end
if bQ().rn<6 and#P>2 then P[3]=nil end
return P
end
zOo[67]=function(aF,gy)local q,b=a.st,a.st.hero
if b.ill then return d(-540)end
if b.energy<30 then return d(-5718)end
if q.min>600 or q.min+aF>a.DAY then return d(-5719)end
if not gy and(b.did.shift==q.day or a.weekday()==7)then return d(-468)end
end
zOo[68]=function()local q,b=a.st,a.st.hero
local T=b.job
if T and b.did.shift~=q.day and a.weekday()<=6 then
b.did.shift,b.shifts,b.workDay=q.day,b.shifts+1,q.day
a.Career.shift(b,q.towns[T.town])a.Story.shift(b.town)T.due,T.wn=T.due+I.shiftPay(b,T),(T.wn or 0)+1
end
end
zOo[69]=function(as,b7,b1,gy)local q,b,r=a.st,a.st.hero,bQ()local aF=b7*kM[b1]+20
local an=vT(aF,gy)if an then return a.note(an)end
local aQ=b.town
fU('run',{m=b1,km=b7},function(bI)local cI,f_,dR=N(0,70-bI)*aF//100,X(50+bI//2+a.rnd(12),0,100),''
q.min=q.min+aF
b.energy=N(5,b.energy-E.tire(15+aF//30))E.fx({food=-aF//40})if bI<18 and a.rnd(100)<=35 then
f_,cI=N(0,f_-35),cI+50
if a.rnd(100)<=5 then
b.health,b.hurt,r.run=0,{work=100},nil
a.news({'1PO','1PO'},0)
E.die()return jo()end
E.fx({health=-M(20,N(0,b.health-10))},'work')dR=d(-5721)end
b.town,b.seen[as]=as,true
t4()local o=r.run
if not gy then
local B,aB=eb()r.run={h=aQ,to=as,m=b1,km=b7,late=cI,load=f_,day=q.day,pay=N(3*R,(aB or 420)*(10+aF*16//600)//100)}
b6(eb()or'world',40,'trip')return a.note(dR..ah(d(-5722),y.name(q.towns[as]))..(cI>5 and ah(d(-5723),cI)or d(-5724))..'.')end
cI,f_=cI+o.late,(f_+o.load)//2
local t=3-(cI>10 and 1 or 0)-(cI>45 and 1 or 0)-(cI>120 and 1 or 0)-(f_<75 and 1 or 0)-(f_<45 and 1 or 0)if t<0 then t=0 end
local k=b6(eb()or{as,'biz'},o.pay*({20,60,100,135})[t+1]//100,'wages')r.run,r.rn=nil,r.rn+1
local l=dR..(t==0 and d(-5725)or t==1 and d(-5726)or t==2 and d(-5727)or d(-5728))
..' '..(cI>5 and ah(d(-5729),cI)or d(-5730))..'. '..(b1=='lorry'and d(-5731)or b1=='bus'and d(-5732)or d(-5733))..': '..f_..'%. '
..ah(d(-5734),at(k))..od((2+t)//2)if r.rn%6==0 and r.rn<=18 then l=l..d(-5735)end
a.news({'1Pe','1Pe'},as,y.pair(q.towns[o.to]),at(k))
oB(t,'run',l)if a.Echo and a.rnd(100)<=30 then a.Echo.push('rn_'..(b1=='train'and 5+a.rnd(2)or a.rnd(a.year()<1912 and 4 or 5)),{})end
end)end
zOo[70]=function()local q,b,r=a.st,a.st.hero,bQ()if b.energy<15 then return a.note(d(-5737))end
if q.min+240>a.DAY then return a.note(d(-466))end
local B,aB,c=eb()local Q=jJ(c,b.job.plot)[3]q.min,r.rest=q.min+240,q.day+10
b.energy=N(5,b.energy-E.tire(20))fU(Q,{lv=b.skill<30 and 1 or b.skill<60 and 2 or 3,call=true},function(bI)
local l=f2(bI)local k=b6(eb()or'world',N(3*R,aB*6//100)*({20,60,100,135})[l+1]//100,'wages')if l>1 then bh(l-1)end
oB(l,Q,ah(d(-5734),at(k))..od((2+l)//2))end)end
zOo[71]=function()local x=zZz.mF4
if not x or s.busy then return end
local q=a.st
local b,al=q and q.hero,s.stack[#s.stack]local ab=al and al[1]if x.st~=q or not b or b.dead then zZz.mF4=nil;return end
if ab=='scene'or ab=='story'or aj.waiting()>0 or q.story and q.story.pend and not q.story.off then return end
zZz.mF4=nil
local r=bQ()if ab~=x.top or r.rem<=0 or x.day~=q.day or b.jail or b.army or q.way or b.ill and not x.ill or x.job and not b.job
or x.home and not b.home or r.hc~=x.hc or r.trip~=x.trip or b.health<x.health-15 or b.food<=0 then return end
ak.live(r.rem,true)a.Story.tick()end
zOo[72]=function()return zZz.mF4 and bQ().rem or 0 end
zOo[73]=function(n)local b,F=a.st.hero,{d(-5801)..a.Funds.signed(n.diff)}if n.done>0 then F[#F+1]=d(-5802)..n.done end
local function eM(aY,bD,b4,pM)if math.abs(bD-b4)>=pM then F[#F+1]=aY..(bD>b4 and' +'or' ')..bD-b4 end
end
eM(d(-250),b.skill,n.sk,1)eM(d(-245),b.health,n.hl,4)eM(d(-5803),b.mood,n.md,8)if b.food<35 then F[#F+1]=d(-5804)end
if b.energy<25 then F[#F+1]=d(-5805)end
return table.concat(F,' · ')end
zOo[74]=function(t,h,m,iv)local r=bQ()local br=(iv-12)//3
for j=1,3 do
s.btn(h+(j-1)*(br+6),m,br,42,j==1 and d(-5816)or j==2 and d(-5817)or d(-5818),function()r.tempo=j end,nil,r.tempo==j)
end
end
end
do
local AV,Bd,Be,CF,E,G,I,Ic,If,J,M,N,R,S,V,X,a,aB,aL,aa,ah,aj,at,b6,bh,bi,cA,cF,cG,cl,d,dH,dw,eZ,ed,fJ,gI,i1,iT,j3,jD,jr,kB,nG,no,ou,p6,pM,q7,s,u4,x8,y,yn,zD,zZz=Sim.coldEnv[6692]()
zOo[75]=function(aF)local q=a.st
if q.min+aF>a.DAY then a.note(d(-466));return false end
q.min=q.min+aF
return true
end
zOo[76]=function(k)return k>=70 and d(-5848)or k>=50 and d(-5849)or k>=30 and d(-306)
or k>=15 and d(-307)or d(-5850)end
zOo[77]=function(b3,av,aY,a0)s.ask(b3,av,aY,a0)end
zOo[78]=function(z,h,aY,fv,eW)local i=V.by[z]
return{'b',aY or G(i.name),function()local W=V.run(i,nil,h)if S().dead then a.forget();s.home('dead')elseif W and eW then eW()end
end,fv,V.can(i,nil,h)}end
zOo[79]=function(b)return b.job and a.Work.weekPay(b,b.job)or a.st.civ and a.st.civ.of and a.wx(1240)or 0 end
zOo[80]=function(g,O,ou,bQ,Z)local A=dH()aB('world','hero',O,'loan')A.ln[#A.ln+1]={k=g,p=O,r=ou,w=bQ,s=0,t=S().town,at=Z}
end
zOo[81]=function(O)local A=dH()aB('world','hero',O,'loan')for B,L in ipairs(A.ln)do if L.k=='m'then L.p=L.p+O;L.w=N(L.w,L.p//20);return end end
A.ln[#A.ln+1]={k='m',p=O,r=0,w=N(2*R,O//20),s=0,t=S().town}end
zOo[82]=function(A,k)
table.remove(A.ln,k)a.news({'1T3','1T3'},0)end
zOo[83]=function(k,O)local A,b=dH(),S()local L=A.ln[k]O=M(O,L.p)if b.cash<O then return a.note(a.F(d(-4297),at(O)))end
aB('hero','world',O,'loan')L.p=L.p-O
if L.p<=0 then fJ(A,k)end
end
zOo[84]=function(c,bt)local A,b=a.st.mon,S()if not A or zZz.vX0 then return end
for k=#A.ln,1,-1 do
local L=A.ln[k]if L.at==c.id*1000+bt then
local h=M(b.cash,L.p)aB('hero','world',h,'loan');L.p,L.at=L.p-h,nil
a.news({'42C','42C'},0,at(h))if L.p<=0 then fJ(A,k)end
end
end
end
zOo[85]=function(b,A,L)for j in pairs(A.own)do I.sell(j,false,true)end
if b.cash<L.p then
local q8,tQ,kV
for B,c in ipairs(a.st.towns)do
for j=1,#c.plots do
if c.plots[j]>>16&3==2 and c.plots[j]&63>0 and not(b.home and b.home.town==c.id and b.home.plot==j)then
local w=c.id*1000+j==L.at and 2000000000 or y.price(c,j)if w>(kV or 0)then q8,tQ,kV=c,j,w end
end
end
end
if q8 then
local ab=y.at(q8,tQ).name
zZz.vX0=true;V.by.sell.run(b,q8,nil,tQ);zZz.vX0=nil
a.news({'1T4','1T4'},0,ab)end
end
local h=M(b.cash,L.p)if h>0 then aB('hero','world',h,'loan');L.p=L.p-h end
end
zOo[86]=function(f,n)return f//48000*n+f%48000*n//48000 end
zOo[87]=function(b,A)for k=#A.ln,1,-1 do
local L=A.ln[k]local rO=zD(L.p,L.r)local cO=M(L.w,L.p+rO)if b.cash<cO and b.cash+b.bank>=cO then aB('bank','hero',cO-b.cash,'deposit')end
L.p=L.p+rO
if b.cash>=cO then
aB('hero',{L.t,'biz'},M(rO,cO),'interest');aB('hero','world',cO-M(rO,cO),'loan')
L.p,L.s=L.p-cO,0
else
L.s=M(5,L.s+1)if L.s==1 then a.news({'1T5','1T5'},0,at(cO))elseif L.s==3 then a.news({'1T6','1T6'},0)
elseif L.s==4 then a.news({'1T7','1T7'},0)end
if L.s>=4 then kB(b,A,L)elseif L.s==3 then
local h=M(b.cash,L.p)if h>0 then aB('hero','world',h,'loan');L.p=L.p-h end
end
if L.s==5 and L.p>0 then
if not b.insolvent then
b.insolvent=a.st.day+336
b.defaulted=true
for B,p in ipairs(A.ln)do
p.r,p.w,p.s=0,N(1,p.w//2),0
end
a.news({'1T8','1T8'},0)
end
bh(L.t,-3);E.fx({mood=-6})end
end
if L.p<=0 then fJ(A,k)end
end
end
zOo[88]=function(n)return n//10 ..d(-5961)..n%10 ..'%'end
zOo[89]=function(p,k)return k*p.p//1000*1000+k*p.p%1000 end
zOo[90]=function(j,mx)local A,b,x=dH(),S(),eZ()local p=A.a[j]if not x or p.dead then return a.note(d(-5997))end
local D=A.own[j]or{n=0,b=0}
local Co=p.p*(1000+x)local k=M(M(mx,b.cash,400000)*1000//Co,320000//p.p-D.n)if k<1 then return a.note(d(-5998))end
local o=(k*Co+999)//1000
aB('hero','world',o,'stock')D.n,D.b=D.n+k,D.b+o
A.own[j]=D
a.note(ah(d(-5999),k,at(o)))end
zOo[91]=function(j,f9,FL)local A,x=dH(),eZ()local p,D=A.a[j],A.own[j]if FL then x=x or 25 end
if not x or not D then return a.note(d(-6000))end
local k=f9 and N(1,D.n//2)or D.n
local w=k*p.p
local cb=w//1000*(1000-x)+w%1000*(1000-x)//1000
local aM=k==D.n and D.b or D.b//2
aB('world','hero',cb,'stock')D.n,D.b=D.n-k,D.b-aM
if D.n<1 then A.own[j]=nil end
a.note(ah(cb>=aM and d(-6001)or d(-6002),at(cb),at(math.abs(cb-aM))))
end
zOo[92]=function(p)if not p.s or a.st.day-p.s>120 then return d(-6003)end
if p.r==0 then return d(-6004)end
return p.r>=115 and d(-6005)or p.r<=87 and d(-6006)
or d(-6007)end
zOo[93]=function(A,j,p)p.p,p.v,p.x,p.dead=4,4,nil,true
A.nw={a.st.day,j,9}end
zOo[94]=function(bA,O)if O<=0 or a.st.towns[bA[1]][bA[2]]<O then return 0 end
aB(bA,'hero',O,'dividend')return O
end
zOo[95]=function(A)local i,q=A.a,a.st
local bQ=q.day//7
local function v(j,l,k)return bi(q.seed,bQ,j*8+l)%k+1 end
local yu=v(0,0,420)==1
local O,fc=0,0
for j,p in ipairs(i)do
local b4,g=p.p,p.k
if g==2 and not p.dead then
local c=q.towns[p.c]local o=y.scan(c)local nc=p.o*((o.n[p.u]or 0)==0 and 50 or 70+(o.jobs>0 and(c.emp or 0)*30//o.jobs or 0))//100
p.v=N(24,p.v+(nc-p.v)//40+p.v*(v(j,1,41)-21)//2000)if v(j,2,60)==1 then
local cr=v(j,3,2)==1
p.v,p.p=p.v*(cr and 115 or 85)//100,p.p*(cr and 108 or 92)//100
A.nw={q.day,j,cr and v(j,4,4)or 4+v(j,4,4)}if next(A.own)then a.news({'«{1}»: {2}','"{1}": {2}'},0,q7(p),j3:get(cr and'good'or'bad')[A.nw[3]-(cr and 0 or 4)])end
end
if p.x then
p.p=p.p*126//125+1
if q.day>p.x then
jr(A,j,p)if next(A.own)then a.news({'1Tu','1Tu'},0,q7(p))end
end
else p.p=p.p+(p.v-p.p)//20 end
if not p.dead then p.p=N(4,p.p*(975+v(j,5,49))//1000);O=O+p.p*1000//p.o;fc=fc+1 end
elseif g==3 then
p.v=X((p.v*(995+v(j,1,9))+500)//1000,100,40000)if v(j,2,220)==1 then p.v=p.v*3//5;A.nw={q.day,j,10}end
p.p=N(50,p.p+(p.v-p.p)*3//10+v(j,3,21)-11)
elseif g==5 then p.p=X(p.p*(856+v(j,1,287))//1000,20,900000)end
if yu and(g==2 and not p.dead or g>=4)then p.p=N(4,p.p*62//100)end
local fr=p.h
fr[#fr+1]=b4
if#fr>24 then table.remove(fr,1)end
end
for B,p in ipairs(i)do if p.k==4 and fc>0 and A.mean then p.p=N(50,p.p*X(O//fc*1000//A.mean,500,1500)//1000)end end
A.mean=fc>0 and O//fc or nil
if yu then
A.nw={q.day,0,11}if next(A.own)then a.news({'1Tv','1Tv'},0)end
end
A.q=(A.q or 0)+1
if A.q>=12 then
A.q=0
local cb,b0=0,1
for z,c in ipairs(q.towns)do if c.cap and c.nat==J.natOf(E.town())then b0=z end end
for j,D in pairs(A.own)do
local p=i[j]if p.k==1 then cb=cb+b6({b0,'gov'},D.n*10)elseif p.k==2 and not p.dead and not p.x then cb=cb+b6({p.c,'biz'},D.n*p.v*9//1000)
elseif p.k==4 and i[2]then cb=cb+b6({i[2+bQ%fc].c,'biz'},D.n*p.p*7//1000)end
end
if cb>0 then a.news({'1Tw','1Tw'},0,at(cb))end
end
end
zOo[96]=function(c,j)local b=S();return c.plots[j]>>16&3==2 and c.plots[j]&63>0 and not(b.home and b.home.town==c.id and b.home.plot==j)end
zOo[97]=function(b,c,j,h)local A=dH()local K=c.id*1000+h
local p=A.ipo[K]local cO=p and y.price(c,h)//100*p.s
local F=Ic(b,c,j,h)if p then aB('hero','world',M(b.cash,cO),'issue');A.ipo[K]=nil end
A.o[K]=nil
Bd(c,h)return F
end
zOo[98]=function(b,c,j,h)local bt=b.home.plot
local F=If(b,c,j,h)Bd(c,bt)return F
end
zOo[99]=function(b,A)for K,p in pairs(A.ipo)do
local c,j=a.st.towns[K//1000],K%1000
if not cl(c,j)then A.ipo[K]=nil
else
local m=y.yield(c,j)aB('hero','world',M(b.cash,m*p.s//100),'issue')p.m=X(p.m+(m>0 and 1 or-3),0,100)if p.s>50 and p.m<15 then
a.news({'1Ub','1Ub'},0,y.at(c,j).name)V.by.sell.run(b,c,nil,j)elseif bi(a.st.seed,a.st.day,K,7)%40==0 and c.id==b.town and aj.waiting()==0 then aj.push('sx_meet',{key=K})
end
end
end
end
zOo[100]=function(i,k)local p=dH().ipo[i.key];if p then p.m=X(p.m+k,0,100)end end
zOo[101]=function(i)return G(y.at(a.st.towns[i.key//1000],i.key%1000).name)..d(-6055)end
zOo[102]=function(i)if S().cash<10*R then a.note(cG(d(-6057)));return false end
aB('hero',{S().town,'biz'},10*R,'issue');dw(i,12)return d(-6058)end
zOo[103]=function(i)dw(i,ed(50)and 10 or-4);E.fx({mood=-2});return d(-6060)end
zOo[104]=function(i)dw(i,16);E.fx({mood=-5});return d(-6062)end
zOo[105]=function(i)return ah(d(-6064),jD(dH().a[i.i]))end
zOo[106]=function(i)
local p=dH().a[i.i]if S().cash<30*R or not eZ()or p.dead then a.note(cG(d(-6066)));return false end
p.p=p.p*(ed(45)and 125 or 80)//100
I.buy(i.i,30*R)return d(-6067)end
zOo[107]=function(p)local v=p.d
local uX=(p.ad and 100 or({135,180,110,115})[p.tm])*(100-E.q(5)*3)//100*(600-X(bh(p.t.id),-60,60))//600*(100-(v.m or 0))//100
if v.f then uX=uX*3//4 end
return p6(p.t,p.i)//100*N(uX,v.f and 54 or 72)
end
zOo[108]=function(p)p.d.u=a.st.day;dH().o[p.key]=p.d;return p.d end
zOo[109]=function(p)local an=(p.d.no or 0)-a.st.day
if an>0 then a.note(d(-6070)..an..'.');return true end
end
zOo[110]=function(p)return X(({35,18,55,45})[p.tm]+E.q(5)*8+bh(p.t.id)//5+a.Self.regard(p.t)*4,5,90)end
zOo[111]=function(p)return X(22+({0,-18,5,30})[p.tm]+E.q(1)*6-bh(p.t.id)//4+(a.Self.is('cruel')and 8 or 0),5,85)end
zOo[112]=function(p,k)if cF(p)then return end
if S().cash<k then return a.note(d(-6071))end
if not gI(20)then return end
local v=cA(p)local n=k*100//N(1,pM(p)//100)//100
if n>=100 then
v.a,v.no,v.t=k,nil,nil
a.note(n>=160 and d(-6072)or ah(d(-6073),at(k)))
return true
end
v.t=(v.t or 0)+(n<40 and 2 or 1)local bp=(E.q(5)>=2 and 4 or 3)-v.t
local l=n<40 and d(-6074)or n<75 and d(-6075)
or d(-6076)if bp<=0 then v.t,v.no=nil,a.st.day+10;l=l..d(-6077)
else l=l..d(-6078)..bp..'.'end
a.note(l)return bp<=0
end
zOo[113]=function(p)local v=p.d
if cF(p)then return end
if v.day==a.st.day then return a.note(d(-6079))end
if(v.m or 0)>=15 then return a.note(d(-6080))end
if not gI(60)then return end
cA(p).day=a.st.day
if ed(yn(p))then
v.m=(v.m or 0)+5
a.note(d(-6081))
else
a.note(G(j3:get('coax')[p.tm]))if ed(25)then v.no=a.st.day+5 end
end
end
zOo[114]=function(p)local v,b,z=p.d,S(),p.t.id
if cF(p)then return end
if v.f then return a.note(d(-6082))end
if not gI(60)then return end
cA(p)if ed(AV(p))then
v.a,v.f=nil,1
bh(z,-5)return a.note(d(-6083))
end
v.no=a.st.day+30
local l=bh(z)>=25 and d(-6084)or p.tm==2 and d(-6085)or d(-6086)
bh(z,-3)if ed(26+(b.fame[z]<0 and 10 or 0))then
local ec=M(b.cash,60*R)if ec>0 then aB('hero',{z,'gov'},ec,'fine')end
E.fx({mood=-20})a.news({'1V7','1V7'},0,{'1V8','1V8'},at(ec))
l=l..d(-6089)end
a.note(l)end
zOo[115]=function(Q,v,m)if Q=='g'then return 104+(m-1)*4 end
return(Q=='h'and 60 or 80)+(v==1 and 10 or v==3 and-5 or 0)+(m-1)*5
end
zOo[116]=function(k,n,dz)local dl=dz*48
return k//dl+(k//100)*n//480*(dl+1)//(2*dl)+1
end
zOo[117]=function(Q,b,r,ap)if(b.insolvent or 0)>a.st.day then return d(-5988)end
local kn=iT(b)+(Q=='b'and ap//150 or 0)
if r>0 and I.service(1)+r>kn*2//5 then
return d(-6091)end
end
zOo[118]=function(Q,b,c,r,ap)local Bb=x8(Q,b,r,ap)if Bb then return Bb end
if not y.has(c,'bank')then return d(-6092)end
if u4(Q)then return Q=='h'and d(-6093)or d(-6094)end
if Q=='g'then if ap>I.limit()then return ah(d(-6095),at(N(0,I.limit())))end return end
if b.traits and b.traits.record then return d(-6096)end
local kn=iT(b)+(Q=='b'and ap//150 or 0)if Q=='h'and kn==0 then return d(-6097)end
end
zOo[119]=function(Q,ap,a0,K,v,m)local b=S()v,m=v or 2,m or 2
local k=ap-ap*no[Q][v]//100
local n=ou(Q,v,m)local r=CF(k,n,nG[Q][m])if x8(Q,b,r,ap)then return false end
local iG=b.cash
aB('world','hero',k,'loan')
local W=a0()if W==false or Q~='g'and b.cash>iG+k-ap//2 then aB('hero','world',M(k,b.cash),'loan');return false end
local A=dH()A.ln[#A.ln+1]={k=Q,p=k,r=n,w=r,s=0,t=b.town,at=K}a.news({'1VI','1VI'},0,aL[Q],at(k),at(r))
return true
end
zOo[120]=function(Q,ap,a0,K,eW)local b=S()local dD=Be(Q,b,E.town(),0,ap)return{'b',Q=='h'and d(-6099)or d(-6100),function()s.go('loan',{k=Q,c=ap,fn=a0,key=K,after=eW,d=2,y=2})end,
ah(d(-6101),at(ap*no[Q][1]//100)),dD}end
zOo[121]=function(p)local b=S()local u=44-b.edu*8-E.q(4)*4
if u>44 then return d(-6118)end
u=N(6,u)local cu=pM(p)//100*(100+bi(a.st.seed,p.key,977)%(u+1)-u//2)//100
return ah(d(-6119),at(cu*(100-u//2)),at(cu*(100+u//2)))end
zOo[122]=function(c,C,dZ)local g=a.rnd(4)local bO=j3:get(dZ and'pro'or'con')[g]
bh(c.id,dZ and 4 or-4)C.last={a.st.day,g,dZ}a.news({'1W2','1W2'},c.id,ah(G(bO),E.name()),dZ and'+4'or'-4')return ah(G(bO),E.name())end
zOo[123]=function(e,c,j)local p=i1(c,j)if p then e[#e+1]={'b',d(-6174)..aa.name(p),function()s.go('owner',j)end,(p.d.a or p.ad)and d(-6175)or nil}end
local g=y.at(c,j)local l=g and y.isOpen(c,j)and g.tags or''if l:find('bank',1,true)then
e[#e+1]={'b',d(-6176),s.link('bank')}e[#e+1]={'b',d(-6177),s.link('stock')}
elseif l:find('ads',1,true)then e[#e+1]={'b',d(-6178),s.link('press_man')}end
end
end
do
local Dl,Gc,M,N,S,a,aB,aC,at,bi,cl,d,dT,is,q,x5,y=Sim.coldEnv[6693]()
zOo[124]=function(g,P)return P:find(' '..g.id..' ',1,true)end
zOo[125]=function(K)local l=q()local x=l.f[K]if x then return x end
local c,j=is(K)local g=cl(c,j)if not g then return end
x={k=c.plots[j]&63,m=0,pm=2,lv=1,g=1,rm='',o=1,r=40,ag=0}if Gc(g,Dl)then x.b=aC.br or x5(c)end
if g.id=='bank'then x.bl,x.tr,x.dp=2,50,0 end
if g.id=='paper'then x.tn,x.r,x.cc=1,50,y.pop(c)//8+50 end
l.f[K]=x
return x
end
zOo[126]=function(K,m6)local n=bi(a.st.seed,K,m6,85)return{f=n%5<2,n=n//5%12+1,s=n//60%16+1,age=30+n//960%41}end
zOo[127]=function(aF)if a.st.min+aF>a.DAY then a.note(d(-466));return true end
end
zOo[128]=function(k)if S().cash<k then a.note(d(-6717)..at(k)..'.');return true end
end
zOo[129]=function(bA,k)local cL=a.st.towns[bA[1]][bA[2]]k=M(k,N(0,cL))if k>0 then aB(bA,'hero',k,'biz')end
return k
end
zOo[130]=function(k,bA,GX)if GX and dT(k)then return end
k=M(k,N(0,S().cash))if k>0 then aB('hero',bA,k,'biz')end
return k
end
end
Sim.ov=zOo error('',0)
