local zOo={}
do
local CP,E,E9,K,M,N,X,Z,a,aD,aF,ab,ak,bw,c5,cd,d,db,ex,f6,fX,fd,gI,h8,hY,hb,ib,ij,j_,lM,lZ,m6,ml,n1,qn,rJ,s,uT,ve,xB,y,zR=Sim.coldEnv[6689]()
zOo[1]=function(w)return N(120,hb:get(w.m).cost*(100+55*w.c)//1000)end
zOo[2]=function(z,eN,bS)
if a.Games and a.Games[z]then return a.Games[z](eN,bS)end
bS(Z(10+db().mech+E.q(3)*8+E.q(4)*4+a.rnd(50),0,100))end
zOo[3]=function(bI)return bI<30 and 0 or bI<55 and 1 or bI<80 and 2 or 3 end
zOo[4]=function(j)local q=a.st;q.min=M(a.DAY,q.min+j)end
zOo[5]=function(c,D)local b,t=a.st.hero,db()if b.cash<D.price then return a.F(d(-4292),a.money(D.price-b.cash))end
if#t.cars>=4 then return d(-4293)end
a.pay('hero',{c.id,D.new and'biz'or'folk'},D.price,'vehicle')t.cs[c.id*100+D.m]=2
t.cars[#t.cars+1]={m=D.m,c=D.cond,t=c.id,w=0}
t.car=#t.cars
bw({'136','136'},a.T(hb:get(D.m)[1])..', '..a.money(D.price))if D.said>D.cond then return a.F(d(-4295),D.said,D.cond)end
end
zOo[6]=function(k)local t,c=db(),E.town()local w=t.cars[k]if not w or w.t~=c.id then return end
local ca=ml(w)local az=c.biz>=ca and'biz'or c.folk>=ca and'folk'if not az then return d(-4296)end
a.pay({c.id,az},'hero',ca,'vehicle')table.remove(t.cars,k)t.car=t.cars[1]and 1 or nil
return a.F(d(-658),a.money(ca))end
zOo[7]=function(w)local b,c=a.st.hero,E.town()local j=rJ(w)if w.c>=9 then return d(-1780)end
if b.cash<j then return a.F(d(-4297),a.money(j))end
a.pay('hero',{c.id,'biz'},j,'repair')w.c=M(10,w.c+4)return d(-4298)end
zOo[8]=function(w)
local q,b,t=a.st,a.st.hero,db()if w.c>=9 then return d(-1780)end
if t.fix==q.day then return d(-4299)end
if b.energy<22 then return d(-4300)end
if q.min+120>a.DAY then return d(-466)end
t.fix=q.day
m6(120)b.energy=b.energy-12
fX(hb:get(w.m).k=='car'and a.rnd(3)>1 and'motor'or'wheel',{id='fix_home',lv=t.mech},function(bI)local j=f6(bI)
w.c=Z(w.c+({-1,2,4,6})[j+1],1,10)t.mech=M(100,t.mech+j)a.note(j==0 and d(-4301)or a.F(d(-4302),j,w.c))
end)end
zOo[9]=function(o)if not o then local w=n1();o=w and hb:get(w.m)end
if not o then return end
local dl,b=a.BodyParts,a.st.hero
if o.k=='car'then return dl.able(b,'drive')end
if o.k=='cart'and o.kg<=10 then return dl.able(b,'cycle')end
return dl.able(b,'see')
end
zOo[10]=function(bH)local t,w=db(),n1()if not w then return end
local o=hb:get(w.m)if fd.unable(o)then return end
if o.k=='boat'and bH then
for g=1,2 do local p=a.st.towns[bH[g]];if y.count(p,'fishery')+y.count(p,'port')==0 and K.around(p,'w')==0 then return end end
end
return{id='own',name=o[1],per=o.per,add=10,fare=o.fare,tire=o.tire,own=t.car}end
zOo[11]=function(e,bH,aq,aW,V)local A=fd.ride(bH)if not A then return end
local aG,dD=K.leg(bH,A)if a.Road and hb:get(n1().m).k~='boat'then
table.insert(e,V or#e+1,{'b',aW..a.T(A.name),function()a.Road.start('ride',aq)end,a.span(aG)})
return
end
local i,h=X.by.go,{to=aq,mode=A}table.insert(e,V or#e+1,{'b',aW..a.T(A.name),function()local W=X.run(i,nil,h)if a.st.hero.dead then a.forget();s.home('dead')elseif W then
local o=E.town().cells[1]if a.Map then a.Map.pin,a.Map.center=o,o end
s.home('map')end
end,a.span(aG)..(dD>0 and' · '..a.money(dD)or''),X.can(i,nil,h)})end
zOo[12]=function()local w=n1();return w and rJ(w)end
zOo[13]=function(b,c,k,h)local FQ=b.energy
local F=uT(b,c,k,h)local A=h.mode
if A.id=='foot'and aD(28)>0 then b.energy=b.energy+(FQ-b.energy)*15//100 end
local w=A.own and db().cars[A.own]if w then
w.t,w.w=b.town,w.w+1
local o=hb:get(w.m)local yr=o.brk==0 and o.k=='cart'if a.rnd(100)<=(yr and 12-w.c or o.brk*(13-w.c)//10)then ak.push('th_break',{s=a.rnd(yr and 2 or 4),p=rJ(w)})end
end
return F
end
zOo[14]=function(i)return aF(8+i.s)..(i.tried and' '..d(-4304)or'')end
zOo[15]=function(i)return i.s<=2 and d(-4305)or d(-4306)end
zOo[16]=function(i)local t=db()fX(i.s<=2 and'wheel'or'motor',{id='fix_way',lv=t.mech},function(bI)local j=f6(bI)local av
if j==0 and i.s>2 and ex(9)then j=1;av=d(-4307)end
local aG=({40,35,25,15})[j+1]m6(aG)E.fx({energy=-5})if j>0 then
t.mech=M(100,t.mech+j)av=(av or'')..a.F(d(-4308),j,aG)else
av=d(-4309)
ak.push('th_break',{s=i.s,p=i.p,tried=true})end
local u=a.st.scenes and a.st.scenes[1]if u and u.id=='th_break'then u.out=av else a.note(av)end
end)return false
end
zOo[17]=function(i)if i.tried then return d(-4304)end end
zOo[18]=function(i)a.pay('hero',{a.st.hero.town,'biz'},i.p,'repair')m6(50)return d(-4311)
end
zOo[19]=function(i)if a.st.hero.cash<i.p then return a.F(d(-4312),a.money(i.p))end end
zOo[20]=function(z)local l=j_:get(z)[2]return l and s.big()and s.width(a.T(l),16)>446 and(a.zh and 24 or 20)or 0
end
zOo[21]=function(u,m,eE)if not u[2]then return m end
if eE==0 then gI(16,m+(s.big()and 23 or 27),a.T(u[2]),446)else for g,l in ipairs(s.wrap(a.T(u[2]),16,446))do if g<3 then s.text(16,m+23+(g-1)*eE,l,16)end end end
return m+eE
end
zOo[22]=function(c,z,m,fE)local u=j_:get(z)local eE=ve(z)hY(m,88+eE)s.bold(16,m+5,a.T(u[1]),20)qn(m+7,d(-4327)..a.money((c5(c,z))),16)m=lM(u,m,eE)s.text(16,m+58,d(-4328),16)
if not fE then s.btn(344,m+44,126,40,d(-4326)..a.money(CP(c,z)),function()cd(E9(c,z))end,true)end
end
zOo[23]=function(l0,o,h,m)local ai=24
for B,l in ipairs(xB:get(o.s))do for g=2,#l,2 do ai=N(ai,-l[g])end end
h=Z(h,46,434)s.paper(h-42,m-ai-6,84,ai+22);l0:rect(h-42,m-ai-6,84,ai+22);l0:rect(h-41,m-ai-5,82,ai+20)zR(l0,o,h-38,m)end
zOo[24]=function(e,f)local b=a.st.hero
if not f.rel or f.town~=b.town or b.things==nil then return end
local j=0
for z in pairs(b.things)do
if j<4 and ib[z]and aD(z)>(h8(z)and 1 or 0)and lZ(z,'g')then
j=j+1
e[#e+1]={'b',d(-4378)..ab(z),function()local u=j_:get(z)local cH=f.tr or a.Talk and a.Talk.temper(f)or 1
local B,B,B,B,B,ap=ij(z)local e4=u.like and u.like:find(tostring(cH),1,true)and 2 or(z+cH)%5==0 and 0 or 1
local v=e4==0 and-2 or(e4==2 and 10 or 5)+M(e4*3,ap//80)ex(z)f.giftDay=a.st.day
f.rel=Z(f.rel+v,0,100)if f.mate and f.love and v>0 then f.love=Z(f.love+v//2,0,100)end
cd(a.F(d(-4379),a.T(u[1]),(v>0 and'+'or'')..v))
end,nil,a.st.day-(f.giftDay or-99)<7 and d(-2770)or nil}end
end
end
end
do
local E,Ep,G,R,S,Z,a,aB,aC,aM,ah,aj,bc,c5,cV,d,ed,fa,hr,mq,qW,rz,wP,y=Sim.coldEnv[6690]()
zOo[25]=function(bQ,...)a.news(bQ,0,...);aC.stop=a.newsText(a.st.news[1])end
zOo[26]=function(gl,bw)local b=S()b.health,b.hurt=0,{[gl]=100}E.die()if b.dead then b.dead.note=bw end
end
zOo[27]=function(u)return(u.h or 0)>a.st.day end
zOo[28]=function(g,bx)
local b=S()b.ail=b.ail or{}local u=b.ail[g]or{s=1}b.ail[g]=u
if bx then u.v=true end
local a4=a.BodyParts.AIL[g]if a4=='heart'or a4=='back'or a4=='stomach'then a.BodyParts.set(b,a4,1)end
if a4=='lungs'and a.BodyParts.get(b,'lungs')==0 then a.BodyParts.set(b,'lungs',1)end
return u
end
zOo[29]=function(g,l)local m=a.year()if g=='heart'then return 0,m<1950 and 65 or m<1980 and 80 or 93,0
elseif g=='tb'then if m<1946 then return 34-l*6,45,0 end return 96-l*4,4,0
elseif g=='ulcer'then return m<1945 and 80 or 93,10,m<1930 and 6 or m<1945 and 3 or 1
elseif g=='tumor'then return Z(50+(m-1930)//2-l*14,8,85),12,(m<1945 and 6 or 2)+l
elseif g=='sugar'then return 0,m<1923 and 35 or 95,0 end
return 10,80,0
end
zOo[30]=function(g,l)return a.medCost(fa:get(g).p*R*(7+l*3)//10)end
zOo[31]=function(g,aP,gl)local b,v=S(),fa:get(g)if b.inj and b.inj.w>=v.w then return''end
b.inj={k=g,w=v.w,g=v.g}
E.fx({health=-math.min(8*v.g,math.max(0,b.health-8)),energy=-20},gl or'work')a.news({'18u','18u'},0,v.n,aP or'')return G(v.n)..'. '..(aP and G(aP)or'')end
zOo[32]=function(g,aP)if not(a.Maim and a.Maim.give(g,false,aP))then return''end
return aC.stop
end
zOo[33]=function(aG)if aj(1000000)>aG*(a.year()<1960 and 26 or 20)//10 then return end
if aj(100)<=14 then
return aC.kill('crash',fa:get('cause').crash)or''end
local aP={'18v','18v'}local l=aC.hurt(({'ribs','head','leg','arm'})[aj(4)],aP,'crash')
if aj(100)<=7 then l=aC.maim(({'leg','lame','eye','arm'})[aj(4)],aP)end
return l
end
zOo[34]=function(b)local j=0
b.exam=a.st.day
for B,u in pairs(b.ail or{})do if not u.v then j=j+1;u.v=true end end
return j>0 and d(-4667)
or d(-4668)end
zOo[35]=function(b)b.inj.c,b.inj.w=true,math.max(1,(b.inj.w*6+9)//10)return d(-4672)
end
zOo[36]=function(b)local aR=rz()local F={}if b.ill then b.ill=nil;E.fx({health=6});F[#F+1]=d(-4677)else E.fx({health=8});F[#F+1]=d(-4678)end
if b.inj and not b.inj.c then b.inj.c,b.inj.w=true,math.max(1,(b.inj.w*6+9)//10);F[#F+1]=d(-4679)end
return a.F(d(-4680),y.name(aR),table.concat(F,', '))end
zOo[37]=function(b)aC.clocks().free=a.st.day
local cR=b.ill
if cR then cR.sev,cR.len=1,cR.days+(cR.sev==2 and 6 or 4)end
E.fx({health=5})return d(-4683)
end
zOo[38]=function(b,c,k,g)local u,v=b.ail[g],fa:get(g)
aB(-c5(g,u.s),'gov')local hi,pS,hj=bc(g,u.s)if aj(100)<=hj then
aC.kill('table',{'19F','19F'})return''end
if v.op then b.energy=math.max(5,b.energy-40)end
local p,l=aj(100)if p<=hi then
b.ail[g]=nil;l=d(-4688)if g=='ulcer'or g=='back'then a.BodyParts.set(b,a.BodyParts.AIL[g],0,true)end
elseif p<=hi+pS then u.h,u.s=a.st.day+168,math.max(1,u.s-1);l=d(-4689)
else l=d(-4690)end
a.news({'{1}{2}','{1}{2}'},0,v.n,l)return G(v.n)..l
end
zOo[39]=function()a.st.min=a.DAY-120;E.fx({health=3,energy=30,mood=10});return d(-4695)end
zOo[40]=function(b)local o=aC.clocks()local cI=a.st.day-(o.guest or-9)<6
o.guest=a.st.day
if cI then return d(-4699)end
E.fx({food=25,mood=-3})return d(-4700)
end
zOo[41]=function(g)local b=a.st and a.st.hero;return b and b.tm and b.tm.have[g]end
zOo[42]=function(g)local cz,v=aC.temper().have,aM:get(g)cz[g]=a.year()if v.op then cz[v.op]=nil end
a.news({'19T','19T'},0,v.n)end
zOo[43]=function(bX)local j=0
for g in pairs(aC.temper().have)do j=j+(aM:get(g).p[bX]or 0)end
local cH=Ep[bX]if cH then j=j+a.clamp(a.Self.trail(cH[1]),-3,3)*cH[2]//2 end
return j
end
zOo[44]=function(z)return fa:get('craft')[z]end
zOo[45]=function(cv)return G(fa:get('rank')[cv>=90 and 5 or cv>=70 and 4 or cv>=45 and 3 or cv>=20 and 2 or 1])end
zOo[46]=function(z,ao)local b=S()b.crafts=b.crafts or{}b.crafts[z]=math.min(10000,(b.crafts[z]or 0)+ao)end
zOo[47]=function(b)local o=b.course
o.done=o.done+1
if o.done<o.need then return ah(d(-4718),o.done,o.need)end
b.edu,b.learnt,b.course=o.lv,0,nil
b.stats[4]=math.min(10,b.stats[4]+1)cV({'19l','19l'},fa:get('course')[o.kind],b.stats[4])
return aC.stop
end
zOo[48]=function(b,c,k,h)local Q=hr(c,b.edu+1)a.pay(h and ed(b)or'hero',{c.id,'gov'},mq[Q],'study')b.course={lv=b.edu+1,kind=Q,town=c.id,need=math.max(4,qW[Q]-math.max(0,E.q(4))),done=0,miss=0}if h then b.bond={w=8,fee=mq[Q],town=c.id,plot=b.job.plot}end
return d(-4724)end
zOo[49]=function()aC.gain(13,500);aC.gain(14,300);return d(-4727)end
zOo[50]=function(ap)local b,I=S(),a.Money
local dW=ap-b.cash
if dW<=0 then return''end
local F=''local e=math.min(dW,b.bank)if e>0 then a.pay('bank','hero',e,'deposit');dW=dW-e;F=ah(d(-4753),a.money(e))end
if dW>0 and I and I.medical then
I.medical(dW)F=F..ah(d(-4754),a.money(dW))end
return F
end
zOo[51]=function()local b=S()
local zK,jx=b.health,b.hurt
wP()if b.health==0 and zK>0 and b.hurt.age==100 then b.health,b.hurt=zK,jx end
end
end
do
local CD,E,G,Hx,Hy,I,K,M,N,R,X,Z,_,a,aM,ag,ah,ak,al,as,au,b6,bU,bi,cl,d,ed,f6,fX,iF,ir,jL,jr,kK,kR,oM,oo,qS,s,sV,ta,ud,v4,y,zB,zG,zZz=Sim.coldEnv[6691]()
zOo[52]=function(b,T,oU)local fS=kK(b,T,oU)return fS//6+((T.wn or 0)%6<fS%6 and 1 or 0)end
zOo[53]=function(j)a.Self.fame(a.st.hero.town,j)end
zOo[54]=function(u)local b,F=a.st.hero,{}local c7,aB=ed()local o=(u.cash or 0)*R+(u.pay or 0)*(aB or 420)//100
if o~=0 then
o=b6(c7 or{b.town,'biz'},o,'bonus')if o~=0 then F[1]=(o>0 and'+'or'-')..au(o>0 and o or-o)end
end
a.Self.apply(u,{as={en='energy',st='stress',hp='health',cash='_',pay='_',skill='_',raise='_'},why='work',parts=F})
local l=a.Self.words(F)if u.skill then l=l..oo((u.skill+1)//2)end
local T=b.job
if u.raise and T and(T.raises or 0)<6 then
T.plus,T.raises=(T.plus or 0)+u.raise*R,(T.raises or 0)+1
l=l..' '..ah(d(-5644),au(kK(b,T)))
end
return(l:gsub('^ ',''))end
zOo[55]=function(c,mH,ee,ck)local j=-b6({c.id,'gov'},-ee*R,'fine')
bi(-6)a.news({'1OD','1OD'},c.id,mH,au(j))return ah(d(-5646),au(j))end
zOo[56]=function(l,i)if l:find('$',1,true)and a.Story then l=a.Story.sums(l)end
if l:find('<',1,true)then
local du=i.f
if du==nil then du=a.st.hero.sex==2 end
l=l:gsub('<(.-)|(.-)>',du and'%2'or'%1')end
if l:find('{',1,true)then
l=l:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')local B,aB,B,g=ed()aB=aB or 420
l=l:gsub('{(%w)}',function(o)
if o=='c'then return y.name(a.st.towns[i.c])elseif o=='e'then return g and G(g.name)or''elseif o=='w'then return G(aM:get(i.kd)[1])elseif o=='m'then return type(i.m)=='number'and au(i.m)or i.m or''elseif o=='q'or o=='h'then return G(o=='q'and a.vary('hc_'..i.kd,qS:get(i.kd)[2],i)or qS:get(i.kd)[3])
elseif o=='1'then return au(aB*16//100)elseif o=='2'then return au(aB*8//100)elseif o=='3'then return au(aB*12//100)end
return tostring(i[o]or'')end)end
return l
end
zOo[57]=function(i)local v=iF:get(i.id);return G(i.t2 and v.t2 or v.t)end
zOo[58]=function(i)return cl(G(a.vary('wk_'..i.id,iF:get(i.id).x,i)),i)end
zOo[59]=function(b,c,k,h)local T,eS=b.job,b.health
local cQ=T.due
local l=Hy(b,c,k,h)if b.dead or b.job~=T then return l end
local r,q=bU(),a.st
if r.tempo==3 then b.energy=N(0,b.energy-8);E.fx({mood=-2})elseif r.tempo==1 and b.skill<ag.tier[T.tier].top and a.rnd(10)==1 then b.skill=b.skill+1 end
T.wn=(T.wn or 0)+1
b.workDay=q.day
a.Career.shift(b,c)local n,g=jL(c,T.plot)if n and(n[1]==15 or n[1]==16)and a.weekday()==6 then bi(1)end
if T.due>cQ and b.health>=eS then l=ah(d(-544),au(T.due))end
if a.weekday()==3 and q.day-r.ev>=(q.detail==1 and 130 or q.detail==3 and 35 or 84)and ak.waiting()==0 and a.rnd(100)<=40 and not(b.jail or b.army)then
I.happen(n)r.ev=q.day
end
return l
end
zOo[60]=function(b,c)local bT=b.job.tier
local l=Hx(b,c)local T=b.job
if T.tier~=bT then a.Bio.post(b);return ah(d(-5656),I.title(c,T.plot,T.tier),au(kK(b,T)))end
return l
end
zOo[61]=function()local q,b,r=a.st,a.st.hero,bU()local T=b.job
if not(T and T.town==b.town and jL(q.towns[T.town],T.plot))then return d(-463)end
if q.day-r.hl<7 and not r.hc then return ah(d(-5657),N(1,7-(q.day-r.hl)))end
if b.energy<20 then return d(-5658)end
end
zOo[62]=function()local am=zG()if am then return a.note(am)end
local q,b,r=a.st,a.st.hero,bU()local Q=r.hc or jL(q.towns[b.job.town],b.job.plot)[3]
b.energy=b.energy-8
r.hc,r.hl,r.hn=nil,q.day,N(r.hn,q.day+14+a.rnd(14))fX(Q,{lv=b.skill<30 and 1 or b.skill<60 and 2 or 3,hard=true},function(bI)local l=f6(bI)if#r.log<4 and(l==3 and a.rnd(2)==1 or l==0 and a.rnd(3)==1)then r.log[#r.log+1]={k=Q,s=l,d=q.day+15+a.rnd(40)}end
r.hk=r.hk+1
local av=''local c7,aB=ed()if c7 then
local j=l>0 and b6(c7,N(R,aB*({4,9,16})[l]//100),'bonus')or 0
if j>0 then av=ah(d(-5659),au(j))end
av=av..oo(({1,1,2,4})[l+1])if l==0 then E.fx({mood=-8});av=av..d(-5660)end
if l==3 then
E.fx({mood=8});bi(2);r.h3=r.h3+1
av=av..d(-5661)if r.h3%5==0 then b.hasRec=true;av=av..d(-5662)end
end
end
oM(l,Q,av)
end)end
zOo[63]=function(aq)local b,r=a.st.hero,bU()if b.town==aq then return true end
local bH,an,nX,dD
for B,n in ipairs(K.roadsOf(b.town))do if n[1]==aq or n[2]==aq then bH=n end end
if not bH then return false,d(-670)end
for B,A in ipairs(K.MODES)do
local aG,x=K.leg(bH,A)if aG and(not an or aG<an)then an,nX,dD=aG,A,x end
end
local c7=ed()or'world'local xY=b6(c7,dD,'fare')local W,aP=X.run(X.by.go,nil,{to=aq,mode=nX})if not W or b.town~=aq then
if xY>0 then a.pay('hero',c7,M(xY,b.cash),'fare')end
return false,aP
end
if nX.tag and a.st.day>=r.road and ak.waiting()==0 and a.rnd(100)<=55 and not b.dead then
local g=a.rnd(8)if g==r.rl then g=g%8+1 end
if ak.push(g==5 and'wk2'or'wk3',{id='r'..g,c=aq})then r.rl,r.road=g,a.st.day+6 end
end
return true
end
zOo[64]=function(o)
local b=a.st.hero
if not o.on and b.town==o.c then
o.on,o.e=true,a.st.day+o.days
b6(ed()or'world',o.m,'trip')end
end
zOo[65]=function(i)local r,b=bU(),a.st.hero
r.tno=0
local o={c=i.c,h=b.town,k=i.kd,s=a.st.day,e=a.st.day+i.n+3,days=i.n,p=0,n=5+i.n//2,d=-1,u={},m=i.m}
r.trip=o
local W=ir(i.c)sV(o)return G(aM:get(i.kd)[2])..' '..(o.on and d(-5684)or d(-5685))
end
zOo[66]=function(aJ,i)local r,b=bU(),a.st.hero
if aJ=='go'then return CD(i)elseif aJ=='more'then
if a.rnd(100)<=51+E.q(5)*10 then i.m=i.m+N(R,i.m*6//10)else E.fx({mood=-4})end
return ah(d(-5686),au(i.m))..CD(i)..' '
elseif aJ=='no'then
r.tno=r.tno+1;r.tn=a.st.day+45*r.tno
return r.tno>1 and d(-5687)or''end
r.hc=i.kd
return''end
zOo[67]=function(o)local p=o.p*10//o.n;return p<6 and 1 or p<10 and 2 or p<15 and 3 or 4 end
zOo[68]=function()local r,b,q=bU(),a.st.hero,a.st
local o,T=r.trip,b.job
local t=zB(o)r.trip,r.tc=nil,(r.tc or 0)+1
local l=''if o.g then
for B,f in ipairs(b.pp)do if f.town==o.h then f.rel=Z(f.rel+3,0,100)end end
E.fx({mood=4})l=d(-5688)
end
if T then
local c7,aB=ed()local j=b6(c7,aB*({0,10,25,45})[t]//100,'bonus')if j>0 then l=l..ah(d(-5689),au(j))end
local cK=({0,1,3,6})[t]+(o.k=='study'and t>1 and 3 or 0)if cK>0 then l=l..oo(cK)end
if t==4 or t==3 and o.k=='study'then l=l..' '..as({rec=1,raise=t==4 and 3 or 2})
elseif t==1 then E.fx({mood=-10});r.tn=q.day+90 end
end
a.news(t==1 and{'1Ow','1Ow'}or t==2 and{'1Ox','1Ox'}or t==3 and{'1Oy','1Oy'}or{'1Oz','1Oz'},b.town)
ak.push('wk1',{id='te'..t,c=o.c,m=l})end
zOo[69]=function(k)local r,b,q=bU(),a.st.hero,a.st
local o,i=r.trip,ta:get(k)if q.day>o.e then return a.note(d(-5694))end
if b.energy<i[3]+4 then return a.note(d(-5695))end
if q.min+i[2]*60>a.DAY then return a.note(d(-466))end
local u,av,ao=i[6],i[7],i[4]if u.gift and b.cash<4*R then return a.note(ah(d(-256),au(4*R)))end
q.min,b.energy,o.u[k]=q.min+i[2]*60,b.energy-i[3],1
if i[5]>0 and a.rnd(100)>57+E.q(i[5])*10 then u,av,ao=i[8]or{},i[9],0 end
local l=G(av)local c=q.towns[o.c]if u.pal then
local az=_.chance(c,y.find(c,'bed')[1]or 1,100)if az then l=l..ah(d(-5696),_.name(az))end
elseif u.bribe then
local j=b6({c.id,'biz'},(8+a.rnd(10))*R,'bribe')E.fx({mood=-8});l=l..' +'..au(j)..'.'if a.rnd(100)<=25 then l=l..d(-5697)..(I.caught(c,{'1P2','1P2'},90,14)or'')end
elseif u.gift then b6({c.id,'biz'},-4*R,'gift');o.g=1
else
local n=as(u)if n~=''then l=l..' '..n end
ao=u.p or ao
end
if ao~=0 then
o.p=N(0,o.p+ao)if ao>0 then o.d=q.day end
l=l..ah(d(-5699),(ao>0 and'+'or'')..ao)end
a.note(l)end
zOo[70]=function(c,b2)local P={}for B,n in ipairs(K.roadsOf(c.id))do if b2~='train'or n[4]==1 then P[#P+1]=n end end
table.sort(P,function(i,e)if i[3]~=e[3]then return i[3]<e[3]end return i[1]+i[2]<e[1]+e[2]end)local j=#P
if j>3 then P={P[1],P[(j+1)//2],P[j]}end
if bU().rn<6 and#P>2 then P[3]=nil end
return P
end
zOo[71]=function(aG,gA)local q,b=a.st,a.st.hero
if b.ill then return d(-540)end
if b.energy<30 then return d(-5718)end
if q.min>600 or q.min+aG>a.DAY then return d(-5719)end
if not gA and(b.did.shift==q.day or a.weekday()==7)then return d(-468)end
end
zOo[72]=function()local q,b=a.st,a.st.hero
local T=b.job
if T and b.did.shift~=q.day and a.weekday()<=6 then
b.did.shift,b.shifts,b.workDay=q.day,b.shifts+1,q.day
a.Career.shift(b,q.towns[T.town])a.Story.shift(b.town)T.due,T.wn=T.due+I.shiftPay(b,T),(T.wn or 0)+1
end
end
zOo[73]=function(aq,bY,b2,gA)local q,b,r=a.st,a.st.hero,bU()local aG=bY*kR[b2]+20
local am=v4(aG,gA)if am then return a.note(am)end
local aR=b.town
fX('run',{m=b2,km=bY},function(bI)local cI,f3,dU=N(0,70-bI)*aG//100,Z(50+bI//2+a.rnd(12),0,100),''
q.min=q.min+aG
b.energy=N(5,b.energy-E.tire(15+aG//30))E.fx({food=-aG//40})if bI<18 and a.rnd(100)<=35 then
f3,cI=N(0,f3-35),cI+50
if a.rnd(100)<=5 then
b.health,b.hurt,r.run=0,{work=100},nil
a.news({'1PO','1PO'},0)
E.die()return jr()end
E.fx({health=-M(20,N(0,b.health-10))},'work')dU=d(-5721)end
b.town,b.seen[aq]=aq,true
ud()local o=r.run
if not gA then
local B,aB=ed()r.run={h=aR,to=aq,m=b2,km=bY,late=cI,load=f3,day=q.day,pay=N(3*R,(aB or 420)*(10+aG*16//600)//100)}
b6(ed()or'world',40,'trip')return a.note(dU..ah(d(-5722),y.name(q.towns[aq]))..(cI>5 and ah(d(-5723),cI)or d(-5724))..'.')end
cI,f3=cI+o.late,(f3+o.load)//2
local t=3-(cI>10 and 1 or 0)-(cI>45 and 1 or 0)-(cI>120 and 1 or 0)-(f3<75 and 1 or 0)-(f3<45 and 1 or 0)if t<0 then t=0 end
local j=b6(ed()or{aq,'biz'},o.pay*({20,60,100,135})[t+1]//100,'wages')r.run,r.rn=nil,r.rn+1
local l=dU..(t==0 and d(-5725)or t==1 and d(-5726)or t==2 and d(-5727)or d(-5728))
..' '..(cI>5 and ah(d(-5729),cI)or d(-5730))..'. '..(b2=='lorry'and d(-5731)or b2=='bus'and d(-5732)or d(-5733))..': '..f3..'%. '
..ah(d(-5734),au(j))..oo((2+t)//2)if r.rn%6==0 and r.rn<=18 then l=l..d(-5735)end
a.news({'1Pe','1Pe'},aq,y.pair(q.towns[o.to]),au(j))
oM(t,'run',l)if a.Echo and a.rnd(100)<=30 then a.Echo.push('rn_'..(b2=='train'and 5+a.rnd(2)or a.rnd(a.year()<1912 and 4 or 5)),{})end
end)end
zOo[74]=function()local q,b,r=a.st,a.st.hero,bU()if b.energy<15 then return a.note(d(-5737))end
if q.min+240>a.DAY then return a.note(d(-466))end
local B,aB,c=ed()local Q=jL(c,b.job.plot)[3]q.min,r.rest=q.min+240,q.day+10
b.energy=N(5,b.energy-E.tire(20))fX(Q,{lv=b.skill<30 and 1 or b.skill<60 and 2 or 3,call=true},function(bI)
local l=f6(bI)local j=b6(ed()or'world',N(3*R,aB*6//100)*({20,60,100,135})[l+1]//100,'wages')if l>1 then bi(l-1)end
oM(l,Q,ah(d(-5734),au(j))..oo((2+l)//2))end)end
zOo[75]=function()local x=zZz.mO4
if not x or s.busy then return end
local q=a.st
local b,ai=q and q.hero,s.stack[#s.stack]local ab=ai and ai[1]if x.st~=q or not b or b.dead then zZz.mO4=nil;return end
if ab=='scene'or ab=='story'or ak.waiting()>0 or q.story and q.story.pend and not q.story.off then return end
zZz.mO4=nil
local r=bU()if ab~=x.top or r.rem<=0 or x.day~=q.day or b.jail or b.army or q.way or b.ill and not x.ill or x.job and not b.job
or x.home and not b.home or r.hc~=x.hc or r.trip~=x.trip or b.health<x.health-15 or b.food<=0 then return end
al.live(r.rem,true)a.Story.tick()end
zOo[76]=function()return zZz.mO4 and bU().rem or 0 end
zOo[77]=function(n)local b,F=a.st.hero,{d(-5801)..a.Funds.signed(n.diff)}if n.done>0 then F[#F+1]=d(-5802)..n.done end
local function eP(aW,bD,cf,pX)if math.abs(bD-cf)>=pX then F[#F+1]=aW..(bD>cf and' +'or' ')..bD-cf end
end
eP(d(-250),b.skill,n.sk,1)eP(d(-245),b.health,n.hl,4)eP(d(-5803),b.mood,n.md,8)if b.food<35 then F[#F+1]=d(-5804)end
if b.energy<25 then F[#F+1]=d(-5805)end
return table.concat(F,' · ')end
zOo[78]=function(t,h,m,iz)local r=bU()local br=(iz-12)//3
for k=1,3 do
s.btn(h+(k-1)*(br+6),m,br,42,k==1 and d(-5816)or k==2 and d(-5817)or d(-5818),function()r.tempo=k end,nil,r.tempo==k)
end
end
end
do
local Bf,By,Bz,C0,E,G,I,IC,Iz,K,M,N,R,S,X,Z,_,a,aB,aM,ah,ak,au,b6,bi,bj,cA,cF,cG,ce,d,dK,dy,e2,ef,fE,gJ,i6,iY,j7,jF,jt,kG,nQ,ny,oF,pX,qh,rh,s,vd,y,yD,yo,zU,zZz=Sim.coldEnv[6692]()
zOo[79]=function(aG)local q=a.st
if q.min+aG>a.DAY then a.note(d(-466));return false end
q.min=q.min+aG
return true
end
zOo[80]=function(j)return j>=70 and d(-5848)or j>=50 and d(-5849)or j>=30 and d(-306)
or j>=15 and d(-307)or d(-5850)end
zOo[81]=function(b4,av,aW,aZ)s.ask(b4,av,aW,aZ)end
zOo[82]=function(z,h,aW,ev,e_)local i=X.by[z]
return{'b',aW or G(i.name),function()local W=X.run(i,nil,h)if S().dead then a.forget();s.home('dead')elseif W and e_ then e_()end
end,ev,X.can(i,nil,h)}end
zOo[83]=function(b)return b.job and a.Work.weekPay(b,b.job)or a.st.civ and a.st.civ.of and a.wx(1240)or 0 end
zOo[84]=function(g,O,oF,bU,V)local A=dK()aB('world','hero',O,'loan')A.ln[#A.ln+1]={k=g,p=O,r=oF,w=bU,s=0,t=S().town,at=V}
end
zOo[85]=function(O)local A=dK()aB('world','hero',O,'loan')for B,J in ipairs(A.ln)do if J.k=='m'then J.p=J.p+O;J.w=N(J.w,J.p//20);return end end
A.ln[#A.ln+1]={k='m',p=O,r=0,w=N(2*R,O//20),s=0,t=S().town}end
zOo[86]=function(A,j)
table.remove(A.ln,j)a.news({'1T3','1T3'},0)end
zOo[87]=function(j,O)local A,b=dK(),S()local J=A.ln[j]O=M(O,J.p)if b.cash<O then return a.note(a.F(d(-4297),au(O)))end
aB('hero','world',O,'loan')J.p=J.p-O
if J.p<=0 then fE(A,j)end
end
zOo[88]=function(c,bt)local A,b=a.st.mon,S()if not A or zZz.v80 then return end
for j=#A.ln,1,-1 do
local J=A.ln[j]if J.at==c.id*1000+bt then
local h=M(b.cash,J.p)aB('hero','world',h,'loan');J.p,J.at=J.p-h,nil
a.news({'42C','42C'},0,au(h))if J.p<=0 then fE(A,j)end
end
end
end
zOo[89]=function(b,A,J)for k in pairs(A.own)do I.sell(k,false,true)end
if b.cash<J.p then
local ri,tZ,k0
for B,c in ipairs(a.st.towns)do
for k=1,#c.plots do
if c.plots[k]>>16&3==2 and c.plots[k]&63>0 and not(b.home and b.home.town==c.id and b.home.plot==k)then
local w=c.id*1000+k==J.at and 2000000000 or y.price(c,k)if w>(k0 or 0)then ri,tZ,k0=c,k,w end
end
end
end
if ri then
local ab=y.at(ri,tZ).name
zZz.v80=true;X.by.sell.run(b,ri,nil,tZ);zZz.v80=nil
a.news({'1T4','1T4'},0,ab)end
end
local h=M(b.cash,J.p)if h>0 then aB('hero','world',h,'loan');J.p=J.p-h end
end
zOo[90]=function(f,n)return f//48000*n+f%48000*n//48000 end
zOo[91]=function(b,A)for j=#A.ln,1,-1 do
local J=A.ln[j]local rX=zU(J.p,J.r)local cQ=M(J.w,J.p+rX)if b.cash<cQ and b.cash+b.bank>=cQ then aB('bank','hero',cQ-b.cash,'deposit')end
J.p=J.p+rX
if b.cash>=cQ then
aB('hero',{J.t,'biz'},M(rX,cQ),'interest');aB('hero','world',cQ-M(rX,cQ),'loan')
J.p,J.s=J.p-cQ,0
else
J.s=M(5,J.s+1)if J.s==1 then a.news({'1T5','1T5'},0,au(cQ))elseif J.s==3 then a.news({'1T6','1T6'},0)
elseif J.s==4 then a.news({'1T7','1T7'},0)end
if J.s>=4 then kG(b,A,J)elseif J.s==3 then
local h=M(b.cash,J.p)if h>0 then aB('hero','world',h,'loan');J.p=J.p-h end
end
if J.s==5 and J.p>0 then
if not b.insolvent then
b.insolvent=a.st.day+336
b.defaulted=true
for B,p in ipairs(A.ln)do
p.r,p.w,p.s=0,N(1,p.w//2),0
end
a.news({'1T8','1T8'},0)
end
bi(J.t,-3);E.fx({mood=-6})end
end
if J.p<=0 then fE(A,j)end
end
end
zOo[92]=function(n)return n//10 ..d(-5961)..n%10 ..'%'end
zOo[93]=function(p,j)return j*p.p//1000*1000+j*p.p%1000 end
zOo[94]=function(k,mG)local A,b,x=dK(),S(),e2()local p=A.a[k]if not x or p.dead then return a.note(d(-5997))end
local D=A.own[k]or{n=0,b=0}
local CK=p.p*(1000+x)local j=M(M(mG,b.cash,400000)*1000//CK,320000//p.p-D.n)if j<1 then return a.note(d(-5998))end
local o=(j*CK+999)//1000
aB('hero','world',o,'stock')D.n,D.b=D.n+j,D.b+o
A.own[k]=D
a.note(ah(d(-5999),j,au(o)))end
zOo[95]=function(k,gd,F6)local A,x=dK(),e2()local p,D=A.a[k],A.own[k]if F6 then x=x or 25 end
if not x or not D then return a.note(d(-6000))end
local j=gd and N(1,D.n//2)or D.n
local w=j*p.p
local ca=w//1000*(1000-x)+w%1000*(1000-x)//1000
local aN=j==D.n and D.b or D.b//2
aB('world','hero',ca,'stock')D.n,D.b=D.n-j,D.b-aN
if D.n<1 then A.own[k]=nil end
a.note(ah(ca>=aN and d(-6001)or d(-6002),au(ca),au(math.abs(ca-aN))))
end
zOo[96]=function(p)if not p.s or a.st.day-p.s>120 then return d(-6003)end
if p.r==0 then return d(-6004)end
return p.r>=115 and d(-6005)or p.r<=87 and d(-6006)
or d(-6007)end
zOo[97]=function(A,k,p)p.p,p.v,p.x,p.dead=4,4,nil,true
A.nw={a.st.day,k,9}end
zOo[98]=function(bz,O)if O<=0 or a.st.towns[bz[1]][bz[2]]<O then return 0 end
aB(bz,'hero',O,'dividend')return O
end
zOo[99]=function(A)local i,q=A.a,a.st
local bU=q.day//7
local function v(k,l,j)return bj(q.seed,bU,k*8+l)%j+1 end
local yK=v(0,0,420)==1
local O,fi=0,0
for k,p in ipairs(i)do
local cf,g=p.p,p.k
if g==2 and not p.dead then
local c=q.towns[p.c]local o=y.scan(c)local nl=p.o*((o.n[p.u]or 0)==0 and 50 or 70+(o.jobs>0 and(c.emp or 0)*30//o.jobs or 0))//100
p.v=N(24,p.v+(nl-p.v)//40+p.v*(v(k,1,41)-21)//2000)if v(k,2,60)==1 then
local cK=v(k,3,2)==1
p.v,p.p=p.v*(cK and 115 or 85)//100,p.p*(cK and 108 or 92)//100
A.nw={q.day,k,cK and v(k,4,4)or 4+v(k,4,4)}if next(A.own)then a.news({'«{1}»: {2}','"{1}": {2}'},0,rh(p),j7:get(cK and'good'or'bad')[A.nw[3]-(cK and 0 or 4)])end
end
if p.x then
p.p=p.p*126//125+1
if q.day>p.x then
jt(A,k,p)if next(A.own)then a.news({'1Tu','1Tu'},0,rh(p))end
end
else p.p=p.p+(p.v-p.p)//20 end
if not p.dead then p.p=N(4,p.p*(975+v(k,5,49))//1000);O=O+p.p*1000//p.o;fi=fi+1 end
elseif g==3 then
p.v=Z((p.v*(995+v(k,1,9))+500)//1000,100,40000)if v(k,2,220)==1 then p.v=p.v*3//5;A.nw={q.day,k,10}end
p.p=N(50,p.p+(p.v-p.p)*3//10+v(k,3,21)-11)
elseif g==5 then p.p=Z(p.p*(856+v(k,1,287))//1000,20,900000)end
if yK and(g==2 and not p.dead or g>=4)then p.p=N(4,p.p*62//100)end
local fv=p.h
fv[#fv+1]=cf
if#fv>24 then table.remove(fv,1)end
end
for B,p in ipairs(i)do if p.k==4 and fi>0 and A.mean then p.p=N(50,p.p*Z(O//fi*1000//A.mean,500,1500)//1000)end end
A.mean=fi>0 and O//fi or nil
if yK then
A.nw={q.day,0,11}if next(A.own)then a.news({'1Tv','1Tv'},0)end
end
A.q=(A.q or 0)+1
if A.q>=12 then
A.q=0
local ca,b1=0,1
for z,c in ipairs(q.towns)do if c.cap and c.nat==K.natOf(E.town())then b1=z end end
for k,D in pairs(A.own)do
local p=i[k]if p.k==1 then ca=ca+b6({b1,'gov'},D.n*10)elseif p.k==2 and not p.dead and not p.x then ca=ca+b6({p.c,'biz'},D.n*p.v*9//1000)
elseif p.k==4 and i[2]then ca=ca+b6({i[2+bU%fi].c,'biz'},D.n*p.p*7//1000)end
end
if ca>0 then a.news({'1Tw','1Tw'},0,au(ca))end
end
end
zOo[100]=function(c,k)local b=S();return c.plots[k]>>16&3==2 and c.plots[k]&63>0 and not(b.home and b.home.town==c.id and b.home.plot==k)end
zOo[101]=function(b,c,k,h)local A=dK()local L=c.id*1000+h
local p=A.ipo[L]local cQ=p and y.price(c,h)//100*p.s
local F=Iz(b,c,k,h)if p then aB('hero','world',M(b.cash,cQ),'issue');A.ipo[L]=nil end
A.o[L]=nil
By(c,h)return F
end
zOo[102]=function(b,c,k,h)local bt=b.home.plot
local F=IC(b,c,k,h)By(c,bt)return F
end
zOo[103]=function(b,A)for L,p in pairs(A.ipo)do
local c,k=a.st.towns[L//1000],L%1000
if not ce(c,k)then A.ipo[L]=nil
else
local m=y.yield(c,k)aB('hero','world',M(b.cash,m*p.s//100),'issue')p.m=Z(p.m+(m>0 and 1 or-3),0,100)if p.s>50 and p.m<15 then
a.news({'1Ub','1Ub'},0,y.at(c,k).name)X.by.sell.run(b,c,nil,k)elseif bj(a.st.seed,a.st.day,L,7)%40==0 and c.id==b.town and ak.waiting()==0 then ak.push('sx_meet',{key=L})
end
end
end
end
zOo[104]=function(i,j)local p=dK().ipo[i.key];if p then p.m=Z(p.m+j,0,100)end end
zOo[105]=function(i)return G(y.at(a.st.towns[i.key//1000],i.key%1000).name)..d(-6055)end
zOo[106]=function(i)if S().cash<10*R then a.note(cG(d(-6057)));return false end
aB('hero',{S().town,'biz'},10*R,'issue');dy(i,12)return d(-6058)end
zOo[107]=function(i)dy(i,ef(50)and 10 or-4);E.fx({mood=-2});return d(-6060)end
zOo[108]=function(i)dy(i,16);E.fx({mood=-5});return d(-6062)end
zOo[109]=function(i)return ah(d(-6064),jF(dK().a[i.i]))end
zOo[110]=function(i)
local p=dK().a[i.i]if S().cash<30*R or not e2()or p.dead then a.note(cG(d(-6066)));return false end
p.p=p.p*(ef(45)and 125 or 80)//100
I.buy(i.i,30*R)return d(-6067)end
zOo[111]=function(p)local v=p.d
local u4=(p.ad and 100 or({135,180,110,115})[p.tm])*(100-E.q(5)*3)//100*(600-Z(bi(p.t.id),-60,60))//600*(100-(v.m or 0))//100
if v.f then u4=u4*3//4 end
return qh(p.t,p.i)//100*N(u4,v.f and 54 or 72)
end
zOo[112]=function(p)p.d.u=a.st.day;dK().o[p.key]=p.d;return p.d end
zOo[113]=function(p)local am=(p.d.no or 0)-a.st.day
if am>0 then a.note(d(-6070)..am..'.');return true end
end
zOo[114]=function(p)return Z(({35,18,55,45})[p.tm]+E.q(5)*8+bi(p.t.id)//5+a.Self.regard(p.t)*4,5,90)end
zOo[115]=function(p)return Z(22+({0,-18,5,30})[p.tm]+E.q(1)*6-bi(p.t.id)//4+(a.Self.is('cruel')and 8 or 0),5,85)end
zOo[116]=function(p,j)if cF(p)then return end
if S().cash<j then return a.note(d(-6071))end
if not gJ(20)then return end
local v=cA(p)local n=j*100//N(1,pX(p)//100)//100
if n>=100 then
v.a,v.no,v.t=j,nil,nil
a.note(n>=160 and d(-6072)or ah(d(-6073),au(j)))
return true
end
v.t=(v.t or 0)+(n<40 and 2 or 1)local bp=(E.q(5)>=2 and 4 or 3)-v.t
local l=n<40 and d(-6074)or n<75 and d(-6075)
or d(-6076)if bp<=0 then v.t,v.no=nil,a.st.day+10;l=l..d(-6077)
else l=l..d(-6078)..bp..'.'end
a.note(l)return bp<=0
end
zOo[117]=function(p)local v=p.d
if cF(p)then return end
if v.day==a.st.day then return a.note(d(-6079))end
if(v.m or 0)>=15 then return a.note(d(-6080))end
if not gJ(60)then return end
cA(p).day=a.st.day
if ef(yD(p))then
v.m=(v.m or 0)+5
a.note(d(-6081))
else
a.note(G(j7:get('coax')[p.tm]))if ef(25)then v.no=a.st.day+5 end
end
end
zOo[118]=function(p)local v,b,z=p.d,S(),p.t.id
if cF(p)then return end
if v.f then return a.note(d(-6082))end
if not gJ(60)then return end
cA(p)if ef(Bf(p))then
v.a,v.f=nil,1
bi(z,-5)return a.note(d(-6083))
end
v.no=a.st.day+30
local l=bi(z)>=25 and d(-6084)or p.tm==2 and d(-6085)or d(-6086)
bi(z,-3)if ef(26+(b.fame[z]<0 and 10 or 0))then
local ee=M(b.cash,60*R)if ee>0 then aB('hero',{z,'gov'},ee,'fine')end
E.fx({mood=-20})a.news({'1V7','1V7'},0,{'1V8','1V8'},au(ee))
l=l..d(-6089)end
a.note(l)end
zOo[119]=function(Q,v,m)if Q=='g'then return 104+(m-1)*4 end
return(Q=='h'and 60 or 80)+(v==1 and 10 or v==3 and-5 or 0)+(m-1)*5
end
zOo[120]=function(j,n,dB)local dm=dB*48
return j//dm+(j//100)*n//480*(dm+1)//(2*dm)+1
end
zOo[121]=function(Q,b,r,ap)if(b.insolvent or 0)>a.st.day then return d(-5988)end
local ks=iY(b)+(Q=='b'and ap//150 or 0)
if r>0 and I.service(1)+r>ks*2//5 then
return d(-6091)end
end
zOo[122]=function(Q,b,c,r,ap)local Bw=yo(Q,b,r,ap)if Bw then return Bw end
if not y.has(c,'bank')then return d(-6092)end
if vd(Q)then return Q=='h'and d(-6093)or d(-6094)end
if Q=='g'then if ap>I.limit()then return ah(d(-6095),au(N(0,I.limit())))end return end
if b.traits and b.traits.record then return d(-6096)end
local ks=iY(b)+(Q=='b'and ap//150 or 0)if Q=='h'and ks==0 then return d(-6097)end
end
zOo[123]=function(Q,ap,aZ,L,v,m)local b=S()v,m=v or 2,m or 2
local j=ap-ap*ny[Q][v]//100
local n=oF(Q,v,m)local r=C0(j,n,nQ[Q][m])if yo(Q,b,r,ap)then return false end
local iL=b.cash
aB('world','hero',j,'loan')
local W=aZ()if W==false or Q~='g'and b.cash>iL+j-ap//2 then aB('hero','world',M(j,b.cash),'loan');return false end
local A=dK()A.ln[#A.ln+1]={k=Q,p=j,r=n,w=r,s=0,t=b.town,at=L}a.news({'1VI','1VI'},0,aM[Q],au(j),au(r))
return true
end
zOo[124]=function(Q,ap,aZ,L,e_)local b=S()local dF=Bz(Q,b,E.town(),0,ap)return{'b',Q=='h'and d(-6099)or d(-6100),function()s.go('loan',{k=Q,c=ap,fn=aZ,key=L,after=e_,d=2,y=2})end,
ah(d(-6101),au(ap*ny[Q][1]//100)),dF}end
zOo[125]=function(p)local b=S()local u=44-b.edu*8-E.q(4)*4
if u>44 then return d(-6118)end
u=N(6,u)local cu=pX(p)//100*(100+bj(a.st.seed,p.key,977)%(u+1)-u//2)//100
return ah(d(-6119),au(cu*(100-u//2)),au(cu*(100+u//2)))end
zOo[126]=function(c,C,d_)local g=a.rnd(4)local bQ=j7:get(d_ and'pro'or'con')[g]
bi(c.id,d_ and 4 or-4)C.last={a.st.day,g,d_}a.news({'1W2','1W2'},c.id,ah(G(bQ),E.name()),d_ and'+4'or'-4')return ah(G(bQ),E.name())end
zOo[127]=function(e,c,k)local p=i6(c,k)if p then e[#e+1]={'b',d(-6174).._.name(p),function()s.go('owner',k)end,(p.d.a or p.ad)and d(-6175)or nil}end
local g=y.at(c,k)local l=g and y.isOpen(c,k)and g.tags or''if l:find('bank',1,true)then
e[#e+1]={'b',d(-6176),s.link('bank')}e[#e+1]={'b',d(-6177),s.link('stock')}
elseif l:find('ads',1,true)then e[#e+1]={'b',d(-6178),s.link('press_man')}end
end
end
do
local DI,Gx,aC,ce,iw,q,y,yl=Sim.coldEnv[6693]()
zOo[128]=function(g,P)return P:find(' '..g.id..' ',1,true)end
zOo[129]=function(L)local l=q()local x=l.f[L]if x then return x end
local c,k=iw(L)local g=ce(c,k)if not g then return end
x={k=c.plots[k]&63,m=0,pm=2,lv=1,g=1,rm='',o=1,r=40,ag=0}if Gx(g,DI)then x.b=aC.br or yl(c)end
if g.id=='bank'then x.bl,x.tr,x.dp=2,50,0 end
if g.id=='paper'then x.tn,x.r,x.cc=1,50,y.pop(c)//8+50 end
l.f[L]=x
return x
end
end
Sim.ov=zOo error('',0)
