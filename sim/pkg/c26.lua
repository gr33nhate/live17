local zOo={}
do
local Cc,E,Eu,J,M,W,X,a,aF,aU,aa,aj,c2,c7,cB,d,eq,fR,fZ,fg,g4,h1,h4,hR,ib,jG,kD,lM,mT,nL,p0,rs,s,uH,y=Sim.coldEnv[6688]()
zOo[1]=function(bF)local u,w=c7(),nL()if not w then return end
local o=g4:get(w.m)if fg.unable(o)then return end
if o.k=='boat'and bF then
for g=1,2 do local p=a.st.towns[bF[g]];if y.count(p,'fishery')+y.count(p,'port')==0 and J.around(p,'w')==0 then return end end
end
return{id='own',name=o[1],per=o.per,add=10,fare=o.fare,tire=o.tire,own=u.car}end
zOo[2]=function(e,bF,ar,aX,_)local A=fg.ride(bF)if not A then return end
local aG,dw=J.leg(bF,A)if a.Road and g4:get(nL().m).k~='boat'then
table.insert(e,_ or#e+1,{'b',aX..a.T(A.name),function()a.Road.start('ride',ar)end,a.span(aG)})
return
end
local i,h=X.by.go,{to=ar,mode=A}table.insert(e,_ or#e+1,{'b',aX..a.T(A.name),function()local U=X.run(i,nil,h)if a.st.hero.dead then a.forget();s.home('dead')elseif U then
local o=E.town().cells[1]if a.Map then a.Map.pin,a.Map.center=o,o end
s.home('map')end
end,a.span(aG)..(dw>0 and' · '..a.money(dw)or''),X.can(i,nil,h)})end
zOo[3]=function()local w=nL();return w and rs(w)end
zOo[4]=function(b,c,j,h)local E7=b.energy
local F=uH(b,c,j,h)local A=h.mode
if A.id=='foot'and aU(28)>0 then b.energy=b.energy+(E7-b.energy)*15//100 end
local w=A.own and c7().cars[A.own]if w then
w.t,w.w=b.town,w.w+1
local o=g4:get(w.m)local x8=o.brk==0 and o.k=='cart'if a.rnd(100)<=(x8 and 12-w.c or o.brk*(13-w.c)//10)then aj.push('th_break',{s=a.rnd(x8 and 2 or 4),p=rs(w)})end
end
return F
end
zOo[5]=function(i)return aF(8+i.s)..(i.tried and' '..d(-4304)or'')end
zOo[6]=function(i)return i.s<=2 and d(-4305)or d(-4306)end
zOo[7]=function(i)local u=c7()fR(i.s<=2 and'wheel'or'motor',{id='fix_way',lv=u.mech},function(bG)local k=fZ(bG)local av
if k==0 and i.s>2 and eq(9)then k=1;av=d(-4307)end
local aG=({40,35,25,15})[k+1]mT(aG)E.fx({energy=-5})if k>0 then
u.mech=M(100,u.mech+k)av=(av or'')..a.F(d(-4308),k,aG)else
av=d(-4309)
aj.push('th_break',{s=i.s,p=i.p,tried=true})end
local t=a.st.scenes and a.st.scenes[1]if t and t.id=='th_break'then t.out=av else a.note(av)end
end)return false
end
zOo[8]=function(i)if i.tried then return d(-4304)end end
zOo[9]=function(i)a.pay('hero',{a.st.hero.town,'biz'},i.p,'repair')mT(50)return d(-4311)
end
zOo[10]=function(i)if a.st.hero.cash<i.p then return a.F(d(-4312),a.money(i.p))end end
zOo[11]=function(c,z,m,fP)local t=kD:get(z)hR(m,88)s.bold(16,m+5,a.T(t[1]),20)p0(m+7,d(-4327)..a.money((c2(c,z))),16)jG(16,m+(s.big()and 23 or 27),a.T(t[2]),446)s.text(16,m+58,d(-4328),16)
if not fP then s.btn(344,m+44,126,40,d(-4326)..a.money(Cc(c,z)),function()cB(Eu(c,z))end,true)end
end
zOo[12]=function(e,f)local b=a.st.hero
if not f.rel or f.town~=b.town or b.things==nil then return end
local k=0
for z in pairs(b.things)do
if k<4 and h4[z]and aU(z)>(h1(z)and 1 or 0)and lM(z,'g')then
k=k+1
e[#e+1]={'b',d(-4378)..aa(z),function()local t=kD:get(z)local cG=f.tr or a.Talk and a.Talk.temper(f)or 1
local B,B,B,B,B,an=ib(z)local eY=t.like and t.like:find(tostring(cG),1,true)and 2 or(z+cG)%5==0 and 0 or 1
local v=eY==0 and-2 or(eY==2 and 10 or 5)+M(eY*3,an//80)eq(z)f.giftDay=a.st.day
f.rel=W(f.rel+v,0,100)if f.mate and f.love and v>0 then f.love=W(f.love+v//2,0,100)end
cB(a.F(d(-4379),a.T(t[1]),(v>0 and'+'or'')..v))
end,nil,a.st.day-(f.giftDay or-99)<7 and d(-2770)or nil}end
end
end
end
do
local DK,E,G,R,S,W,a,a8,aC,aD,aK,ah,ai,c2,cS,d,d4,fe,hm,mc,qA,rf,wy,y=Sim.coldEnv[6689]()
zOo[13]=function(bN,...)a.news(bN,0,...);aD.stop=a.newsText(a.st.news[1])end
zOo[14]=function(gd,bs)local b=S()b.health,b.hurt=0,{[gd]=100}E.die()if b.dead then b.dead.note=bs end
end
zOo[15]=function(t)return(t.h or 0)>a.st.day end
zOo[16]=function(g,bt)
local b=S()b.ail=b.ail or{}local t=b.ail[g]or{s=1}b.ail[g]=t
if bt then t.v=true end
local a3=a.BodyParts.AIL[g]if a3=='heart'or a3=='back'or a3=='stomach'then a.BodyParts.set(b,a3,1)end
if a3=='lungs'and a.BodyParts.get(b,'lungs')==0 then a.BodyParts.set(b,'lungs',1)end
return t
end
zOo[17]=function(g,l)local m=a.year()if g=='heart'then return 0,m<1950 and 65 or m<1980 and 80 or 93,0
elseif g=='tb'then if m<1946 then return 34-l*6,45,0 end return 96-l*4,4,0
elseif g=='ulcer'then return m<1945 and 80 or 93,10,m<1930 and 6 or m<1945 and 3 or 1
elseif g=='tumor'then return W(50+(m-1930)//2-l*14,8,85),12,(m<1945 and 6 or 2)+l
elseif g=='sugar'then return 0,m<1923 and 35 or 95,0 end
return 10,80,0
end
zOo[18]=function(g,l)return a.medCost(fe:get(g).p*R*(7+l*3)//10)end
zOo[19]=function(g,aP,gd)local b,v=S(),fe:get(g)if b.inj and b.inj.w>=v.w then return''end
b.inj={k=g,w=v.w,g=v.g}
E.fx({health=-math.min(8*v.g,math.max(0,b.health-8)),energy=-20},gd or'work')a.news({'18u','18u'},0,v.n,aP or'')return G(v.n)..'. '..(aP and G(aP)or'')end
zOo[20]=function(g,aP)if not(a.Maim and a.Maim.give(g,false,aP))then return''end
return aD.stop
end
zOo[21]=function(aG)if ai(1000000)>aG*(a.year()<1960 and 26 or 20)//10 then return end
if ai(100)<=14 then
return aD.kill('crash',fe:get('cause').crash)or''end
local aP={'18v','18v'}local l=aD.hurt(({'ribs','head','leg','arm'})[ai(4)],aP,'crash')
if ai(100)<=7 then l=aD.maim(({'leg','lame','eye','arm'})[ai(4)],aP)end
return l
end
zOo[22]=function(b)local k=0
b.exam=a.st.day
for B,t in pairs(b.ail or{})do if not t.v then k=k+1;t.v=true end end
return k>0 and d(-4667)
or d(-4668)end
zOo[23]=function(b)b.inj.c,b.inj.w=true,math.max(1,(b.inj.w*6+9)//10)return d(-4672)
end
zOo[24]=function(b)local aO=rf()local F={}if b.ill then b.ill=nil;E.fx({health=6});F[#F+1]=d(-4677)else E.fx({health=8});F[#F+1]=d(-4678)end
if b.inj and not b.inj.c then b.inj.c,b.inj.w=true,math.max(1,(b.inj.w*6+9)//10);F[#F+1]=d(-4679)end
return a.F(d(-4680),y.name(aO),table.concat(F,', '))end
zOo[25]=function(b)aD.clocks().free=a.st.day
local cO=b.ill
if cO then cO.sev,cO.len=1,cO.days+(cO.sev==2 and 6 or 4)end
E.fx({health=5})return d(-4683)
end
zOo[26]=function(b,c,j,g)local t,v=b.ail[g],fe:get(g)
aC(-c2(g,t.s),'gov')local hb,pw,hc=a8(g,t.s)if ai(100)<=hc then
aD.kill('table',{'19F','19F'})return''end
if v.op then b.energy=math.max(5,b.energy-40)end
local p,l=ai(100)if p<=hb then
b.ail[g]=nil;l=d(-4688)if g=='ulcer'or g=='back'then a.BodyParts.set(b,a.BodyParts.AIL[g],0,true)end
elseif p<=hb+pw then t.h,t.s=a.st.day+168,math.max(1,t.s-1);l=d(-4689)
else l=d(-4690)end
a.news({'{1}{2}','{1}{2}'},0,v.n,l)return G(v.n)..l
end
zOo[27]=function()a.st.min=a.DAY-120;E.fx({health=3,energy=30,mood=10});return d(-4695)end
zOo[28]=function(b)local o=aD.clocks()local cI=a.st.day-(o.guest or-9)<6
o.guest=a.st.day
if cI then return d(-4699)end
E.fx({food=25,mood=-3})return d(-4700)
end
zOo[29]=function(g)local b=a.st and a.st.hero;return b and b.tm and b.tm.have[g]end
zOo[30]=function(g)local cL,v=aD.temper().have,aK:get(g)cL[g]=a.year()if v.op then cL[v.op]=nil end
a.news({'19T','19T'},0,v.n)end
zOo[31]=function(bT)local k=0
for g in pairs(aD.temper().have)do k=k+(aK:get(g).p[bT]or 0)end
local cG=DK[bT]if cG then k=k+a.clamp(a.Self.trail(cG[1]),-3,3)*cG[2]//2 end
return k
end
zOo[32]=function(cu)return G(fe:get('rank')[cu>=90 and 5 or cu>=70 and 4 or cu>=45 and 3 or cu>=20 and 2 or 1])end
zOo[33]=function(z,ao)local b=S()b.crafts=b.crafts or{}b.crafts[z]=math.min(10000,(b.crafts[z]or 0)+ao)end
zOo[34]=function(b)local o=b.course
o.done=o.done+1
if o.done<o.need then return ah(d(-4718),o.done,o.need)end
b.edu,b.learnt,b.course=o.lv,0,nil
b.stats[4]=math.min(10,b.stats[4]+1)cS({'19l','19l'},fe:get('course')[o.kind],b.stats[4])
return aD.stop
end
zOo[35]=function(b,c,j,h)local Q=hm(c,b.edu+1)a.pay(h and d4(b)or'hero',{c.id,'gov'},mc[Q],'study')b.course={lv=b.edu+1,kind=Q,town=c.id,need=math.max(4,qA[Q]-math.max(0,E.q(4))),done=0,miss=0}if h then b.bond={w=8,fee=mc[Q],town=c.id,plot=b.job.plot}end
return d(-4724)end
zOo[36]=function()aD.gain(13,500);aD.gain(14,300);return d(-4727)end
zOo[37]=function(an)local b,I=S(),a.Money
local dO=an-b.cash
if dO<=0 then return''end
local F=''local e=math.min(dO,b.bank)if e>0 then a.pay('bank','hero',e,'deposit');dO=dO-e;F=ah(d(-4753),a.money(e))end
if dO>0 and I and I.medical then
I.medical(dO)F=F..ah(d(-4754),a.money(dO))end
return F
end
zOo[38]=function()local b=S()
local zk,jq=b.health,b.hurt
wy()if b.health==0 and zk>0 and b.hurt.age==100 then b.health,b.hurt=zk,jq end
end
end
do
local B1,E,G,GQ,GR,I,J,M,P,R,W,X,a,aK,ab,ag,ah,aj,ak,aq,au,b2,bP,bg,ck,d,d4,fR,fZ,ih,iw,jC,jk,kG,kz,n6,ov,qw,s,sG,sW,t0,vP,y,zb,zg,zZz=Sim.coldEnv[6690]()
zOo[39]=function(b,T,oC)local fL=kz(b,T,oC)return fL//6+((T.wn or 0)%6<fL%6 and 1 or 0)end
zOo[40]=function(k)a.Self.fame(a.st.hero.town,k)end
zOo[41]=function(t)local b,F=a.st.hero,{}local c4,aC=d4()local o=(t.cash or 0)*R+(t.pay or 0)*(aC or 420)//100
if o~=0 then
o=b2(c4 or{b.town,'biz'},o,'bonus')if o~=0 then F[1]=(o>0 and'+'or'-')..au(o>0 and o or-o)end
end
a.Self.apply(t,{as={en='energy',st='stress',hp='health',cash='_',pay='_',skill='_',raise='_'},why='work',parts=F})
local l=a.Self.words(F)if t.skill then l=l..n6((t.skill+1)//2)end
local T=b.job
if t.raise and T and(T.raises or 0)<6 then
T.plus,T.raises=(T.plus or 0)+t.raise*R,(T.raises or 0)+1
l=l..' '..ah(d(-5644),au(kz(b,T)))
end
return(l:gsub('^ ',''))end
zOo[42]=function(c,ms,d5,ch)local k=-b2({c.id,'gov'},-d5*R,'fine')
bg(-6)a.news({'1OD','1OD'},c.id,ms,au(k))return ah(d(-5646),au(k))end
zOo[43]=function(l,i)if l:find('$',1,true)and a.Story then l=a.Story.sums(l)end
if l:find('<',1,true)then
local ek=i.f
if ek==nil then ek=a.st.hero.sex==2 end
l=l:gsub('<(.-)|(.-)>',ek and'%2'or'%1')end
if l:find('{',1,true)then
local B,aC,B,g=d4()aC=aC or 420
l=l:gsub('{(%w)}',function(o)if o=='c'then return y.name(a.st.towns[i.c])
elseif o=='e'then return g and G(g.name)or''elseif o=='w'then return G(aK:get(i.kd)[1])elseif o=='m'then return type(i.m)=='number'and au(i.m)or i.m or''elseif o=='q'or o=='h'then return G(o=='q'and a.vary('hc_'..i.kd,qw:get(i.kd)[2],i)or qw:get(i.kd)[3])
elseif o=='1'then return au(aC*16//100)elseif o=='2'then return au(aC*8//100)elseif o=='3'then return au(aC*12//100)end
return tostring(i[o]or'')end)end
return l
end
zOo[44]=function(i)local v=iw:get(i.id);return G(i.t2 and v.t2 or v.t)end
zOo[45]=function(i)return ck(G(a.vary('wk_'..i.id,iw:get(i.id).x,i)),i)end
zOo[46]=function(b,c,j,h)local T,eL=b.job,b.health
local cx=T.due
local l=GR(b,c,j,h)if b.dead or b.job~=T then return l end
local r,q=bP(),a.st
if r.tempo==3 then b.energy=P(0,b.energy-8);E.fx({mood=-2})elseif r.tempo==1 and b.skill<ag.tier[T.tier].top and a.rnd(10)==1 then b.skill=b.skill+1 end
T.wn=(T.wn or 0)+1
b.workDay=q.day
a.Career.shift(b,c)local n,g=jC(c,T.plot)if n and(n[1]==15 or n[1]==16)and a.weekday()==6 then bg(1)end
if T.due>cx and b.health>=eL then l=ah(d(-544),au(T.due))end
if a.weekday()==3 and q.day-r.ev>=(q.detail==1 and 130 or q.detail==3 and 35 or 84)and aj.waiting()==0 and a.rnd(100)<=40 and not(b.jail or b.army)then
I.happen(n)r.ev=q.day
end
return l
end
zOo[47]=function(b,c)local bS=b.job.tier
local l=GQ(b,c)local T=b.job
if T.tier~=bS then a.Bio.post(b);return ah(d(-5656),I.title(c,T.plot,T.tier),au(kz(b,T)))end
return l
end
zOo[48]=function()local q,b,r=a.st,a.st.hero,bP()local T=b.job
if not(T and T.town==b.town and jC(q.towns[T.town],T.plot))then return d(-463)end
if q.day-r.hl<7 and not r.hc then return ah(d(-5657),P(1,7-(q.day-r.hl)))end
if b.energy<20 then return d(-5658)end
end
zOo[49]=function()local am=zg()if am then return a.note(am)end
local q,b,r=a.st,a.st.hero,bP()local Q=r.hc or jC(q.towns[b.job.town],b.job.plot)[3]
b.energy=b.energy-8
r.hc,r.hl,r.hn=nil,q.day,P(r.hn,q.day+14+a.rnd(14))fR(Q,{lv=b.skill<30 and 1 or b.skill<60 and 2 or 3,hard=true},function(bG)local l=fZ(bG)if#r.log<4 and(l==3 and a.rnd(2)==1 or l==0 and a.rnd(3)==1)then r.log[#r.log+1]={k=Q,s=l,d=q.day+15+a.rnd(40)}end
r.hk=r.hk+1
local av=''local c4,aC=d4()if c4 then
local k=l>0 and b2(c4,P(R,aC*({4,9,16})[l]//100),'bonus')or 0
if k>0 then av=ah(d(-5659),au(k))end
av=av..n6(({1,1,2,4})[l+1])if l==0 then E.fx({mood=-8});av=av..d(-5660)end
if l==3 then
E.fx({mood=8});bg(2);r.h3=r.h3+1
av=av..d(-5661)if r.h3%5==0 then b.hasRec=true;av=av..d(-5662)end
end
end
ov(l,Q,av)
end)end
zOo[50]=function(ar)local b,r=a.st.hero,bP()if b.town==ar then return true end
local bF,al,nH,dw
for B,n in ipairs(J.roadsOf(b.town))do if n[1]==ar or n[2]==ar then bF=n end end
if not bF then return false,d(-670)end
for B,A in ipairs(J.MODES)do
local aG,x=J.leg(bF,A)if aG and(not al or aG<al)then al,nH,dw=aG,A,x end
end
local c4=d4()or'world'local xE=b2(c4,dw,'fare')local U,aP=X.run(X.by.go,nil,{to=ar,mode=nH})if not U or b.town~=ar then
if xE>0 then a.pay('hero',c4,M(xE,b.cash),'fare')end
return false,aP
end
if nH.tag and a.st.day>=r.road and aj.waiting()==0 and a.rnd(100)<=55 and not b.dead then
local g=a.rnd(8)if g==r.rl then g=g%8+1 end
if aj.push(g==5 and'wk2'or'wk3',{id='r'..g,c=ar})then r.rl,r.road=g,a.st.day+6 end
end
return true
end
zOo[51]=function(o)
local b=a.st.hero
if not o.on and b.town==o.c then
o.on,o.e=true,a.st.day+o.days
b2(d4()or'world',o.m,'trip')end
end
zOo[52]=function(i)local r,b=bP(),a.st.hero
r.tno=0
local o={c=i.c,h=b.town,k=i.kd,s=a.st.day,e=a.st.day+i.n+3,days=i.n,p=0,n=5+i.n//2,d=-1,u={},m=i.m}
r.trip=o
local U=ih(i.c)sG(o)return G(aK:get(i.kd)[2])..' '..(o.on and d(-5684)or d(-5685))
end
zOo[53]=function(aI,i)local r,b=bP(),a.st.hero
if aI=='go'then return B1(i)elseif aI=='more'then
if a.rnd(100)<=51+E.q(5)*10 then i.m=i.m+P(R,i.m*6//10)else E.fx({mood=-4})end
return ah(d(-5686),au(i.m))..B1(i)..' '
elseif aI=='no'then
r.tno=r.tno+1;r.tn=a.st.day+45*r.tno
return r.tno>1 and d(-5687)or''end
r.hc=i.kd
return''end
zOo[54]=function(o)local p=o.p*10//o.n;return p<6 and 1 or p<10 and 2 or p<15 and 3 or 4 end
zOo[55]=function()local r,b,q=bP(),a.st.hero,a.st
local o,T=r.trip,b.job
local u=zb(o)r.trip,r.tc=nil,(r.tc or 0)+1
local l=''if o.g then
for B,f in ipairs(b.pp)do if f.town==o.h then f.rel=W(f.rel+3,0,100)end end
E.fx({mood=4})l=d(-5688)
end
if T then
local c4,aC=d4()local k=b2(c4,aC*({0,10,25,45})[u]//100,'bonus')if k>0 then l=l..ah(d(-5689),au(k))end
local cp=({0,1,3,6})[u]+(o.k=='study'and u>1 and 3 or 0)if cp>0 then l=l..n6(cp)end
if u==4 or u==3 and o.k=='study'then l=l..' '..aq({rec=1,raise=u==4 and 3 or 2})
elseif u==1 then E.fx({mood=-10});r.tn=q.day+90 end
end
a.news(u==1 and{'1Ow','1Ow'}or u==2 and{'1Ox','1Ox'}or u==3 and{'1Oy','1Oy'}or{'1Oz','1Oz'},b.town)
aj.push('wk1',{id='te'..u,c=o.c,m=l})end
zOo[56]=function(j)local r,b,q=bP(),a.st.hero,a.st
local o,i=r.trip,sW:get(j)if q.day>o.e then return a.note(d(-5694))end
if b.energy<i[3]+4 then return a.note(d(-5695))end
if q.min+i[2]*60>a.DAY then return a.note(d(-466))end
local t,av,ao=i[6],i[7],i[4]if t.gift and b.cash<4*R then return a.note(ah(d(-256),au(4*R)))end
q.min,b.energy,o.u[j]=q.min+i[2]*60,b.energy-i[3],1
if i[5]>0 and a.rnd(100)>57+E.q(i[5])*10 then t,av,ao=i[8]or{},i[9],0 end
local l=G(av)local c=q.towns[o.c]if t.pal then
local aB=ab.chance(c,y.find(c,'bed')[1]or 1,100)if aB then l=l..ah(d(-5696),ab.name(aB))end
elseif t.bribe then
local k=b2({c.id,'biz'},(8+a.rnd(10))*R,'bribe')E.fx({mood=-8});l=l..' +'..au(k)..'.'if a.rnd(100)<=25 then l=l..d(-5697)..(I.caught(c,{'1P2','1P2'},90,14)or'')end
elseif t.gift then b2({c.id,'biz'},-4*R,'gift');o.g=1
else
local n=aq(t)if n~=''then l=l..' '..n end
ao=t.p or ao
end
if ao~=0 then
o.p=P(0,o.p+ao)if ao>0 then o.d=q.day end
l=l..ah(d(-5699),(ao>0 and'+'or'')..ao)end
a.note(l)end
zOo[57]=function(c,bZ)local O={}for B,n in ipairs(J.roadsOf(c.id))do if bZ~='train'or n[4]==1 then O[#O+1]=n end end
table.sort(O,function(i,e)if i[3]~=e[3]then return i[3]<e[3]end return i[1]+i[2]<e[1]+e[2]end)local k=#O
if k>3 then O={O[1],O[(k+1)//2],O[k]}end
if bP().rn<6 and#O>2 then O[3]=nil end
return O
end
zOo[58]=function(aG,gu)local q,b=a.st,a.st.hero
if b.ill then return d(-540)end
if b.energy<30 then return d(-5718)end
if q.min>600 or q.min+aG>a.DAY then return d(-5719)end
if not gu and(b.did.shift==q.day or a.weekday()==7)then return d(-468)end
end
zOo[59]=function()local q,b=a.st,a.st.hero
local T=b.job
if T and b.did.shift~=q.day and a.weekday()<=6 then
b.did.shift,b.shifts,b.workDay=q.day,b.shifts+1,q.day
a.Career.shift(b,q.towns[T.town])a.Story.shift(b.town)T.due,T.wn=T.due+I.shiftPay(b,T),(T.wn or 0)+1
end
end
zOo[60]=function(ar,b3,bZ,gu)local q,b,r=a.st,a.st.hero,bP()local aG=b3*kG[bZ]+20
local am=vP(aG,gu)if am then return a.note(am)end
local aO=b.town
fR('run',{m=bZ,km=b3},function(bG)local cI,fW,dM=P(0,70-bG)*aG//100,W(50+bG//2+a.rnd(12),0,100),''
q.min=q.min+aG
b.energy=P(5,b.energy-E.tire(15+aG//30))E.fx({food=-aG//40})if bG<18 and a.rnd(100)<=35 then
fW,cI=P(0,fW-35),cI+50
if a.rnd(100)<=5 then
b.health,b.hurt,r.run=0,{work=100},nil
a.news({'1PO','1PO'},0)
E.die()return jk()end
E.fx({health=-M(20,P(0,b.health-10))},'work')dM=d(-5721)end
b.town,b.seen[ar]=ar,true
t0()local o=r.run
if not gu then
local B,aC=d4()r.run={h=aO,to=ar,m=bZ,km=b3,late=cI,load=fW,day=q.day,pay=P(3*R,(aC or 420)*(10+aG*16//600)//100)}
b2(d4()or'world',40,'trip')return a.note(dM..ah(d(-5722),y.name(q.towns[ar]))..(cI>5 and ah(d(-5723),cI)or d(-5724))..'.')end
cI,fW=cI+o.late,(fW+o.load)//2
local u=3-(cI>10 and 1 or 0)-(cI>45 and 1 or 0)-(cI>120 and 1 or 0)-(fW<75 and 1 or 0)-(fW<45 and 1 or 0)if u<0 then u=0 end
local k=b2(d4()or{ar,'biz'},o.pay*({20,60,100,135})[u+1]//100,'wages')r.run,r.rn=nil,r.rn+1
local l=dM..(u==0 and d(-5725)or u==1 and d(-5726)or u==2 and d(-5727)or d(-5728))
..' '..(cI>5 and ah(d(-5729),cI)or d(-5730))..'. '..(bZ=='lorry'and d(-5731)or bZ=='bus'and d(-5732)or d(-5733))..': '..fW..'%. '
..ah(d(-5734),au(k))..n6((2+u)//2)if r.rn%6==0 and r.rn<=18 then l=l..d(-5735)end
a.news({'1Pe','1Pe'},ar,y.pair(q.towns[o.to]),au(k))
ov(u,'run',l)if a.Echo and a.rnd(100)<=30 then a.Echo.push('rn_'..(bZ=='train'and 5+a.rnd(2)or a.rnd(a.year()<1912 and 4 or 5)),{})end
end)end
zOo[61]=function()local q,b,r=a.st,a.st.hero,bP()if b.energy<15 then return a.note(d(-5737))end
if q.min+240>a.DAY then return a.note(d(-466))end
local B,aC,c=d4()local Q=jC(c,b.job.plot)[3]q.min,r.rest=q.min+240,q.day+10
b.energy=P(5,b.energy-E.tire(20))fR(Q,{lv=b.skill<30 and 1 or b.skill<60 and 2 or 3,call=true},function(bG)
local l=fZ(bG)local k=b2(d4()or'world',P(3*R,aC*6//100)*({20,60,100,135})[l+1]//100,'wages')if l>1 then bg(l-1)end
ov(l,Q,ah(d(-5734),au(k))..n6((2+l)//2))end)end
zOo[62]=function()local x=zZz.mz4
if not x or s.busy then return end
local q=a.st
local b,as=q and q.hero,s.stack[#s.stack]local aa=as and as[1]if x.st~=q or not b or b.dead then zZz.mz4=nil;return end
if aa=='scene'or aa=='story'or aj.waiting()>0 or q.story and q.story.pend and not q.story.off then return end
zZz.mz4=nil
local r=bP()if aa~=x.top or r.rem<=0 or x.day~=q.day or b.jail or b.army or q.way or b.ill and not x.ill or x.job and not b.job
or x.home and not b.home or r.hc~=x.hc or r.trip~=x.trip or b.health<x.health-15 or b.food<=0 then return end
ak.live(r.rem,true)a.Story.tick()end
zOo[63]=function()return zZz.mz4 and bP().rem or 0 end
zOo[64]=function(n)local b,F=a.st.hero,{d(-5801)..a.Funds.signed(n.diff)}if n.done>0 then F[#F+1]=d(-5802)..n.done end
local function eI(aX,bC,bV,pB)if math.abs(bC-bV)>=pB then F[#F+1]=aX..(bC>bV and' +'or' ')..bC-bV end
end
eI(d(-250),b.skill,n.sk,1)eI(d(-245),b.health,n.hl,4)eI(d(-5803),b.mood,n.md,8)if b.food<35 then F[#F+1]=d(-5804)end
if b.energy<25 then F[#F+1]=d(-5805)end
return table.concat(F,' · ')end
zOo[65]=function(u,h,m,ir)local r=bP()local bo=(ir-12)//3
for j=1,3 do
s.btn(h+(j-1)*(bo+6),m,bo,42,j==1 and d(-5816)or j==2 and d(-5817)or d(-5818),function()r.tempo=j end,nil,r.tempo==j)
end
end
end
do
local AG,AZ,Co,E,G,HR,I,J,M,P,R,S,W,X,a,aC,aK,ah,aj,au,b2,bg,bh,cE,cF,ci,cz,d,d7,dD,ds,fF,fP,gE,iQ,j6,jX,jx,kv,nA,ni,ol,pB,pV,qX,s,u0,x5,y,yh,zs=Sim.coldEnv[6691]()
zOo[66]=function(aG)local q=a.st
if q.min+aG>a.DAY then a.note(d(-466));return false end
q.min=q.min+aG
return true
end
zOo[67]=function(k)return k>=70 and d(-5848)or k>=50 and d(-5849)or k>=30 and d(-306)
or k>=15 and d(-307)or d(-5850)end
zOo[68]=function(b0,av,aX,a_)s.ask(b0,av,aX,a_)end
zOo[69]=function(z,h,aX,fr,eU)local i=X.by[z]
return{'b',aX or G(i.name),function()local U=X.run(i,nil,h)if S().dead then a.forget();s.home('dead')elseif U and eU then eU()end
end,fr,X.can(i,nil,h)}end
zOo[70]=function(b)return b.job and a.Work.weekPay(b,b.job)or a.st.civ and a.st.civ.of and a.wx(1240)or 0 end
zOo[71]=function(g,N,ol,bP,_)local A=dD()aC('world','hero',N,'loan')A.ln[#A.ln+1]={k=g,p=N,r=ol,w=bP,s=0,t=S().town,at=_}
end
zOo[72]=function(N)local A=dD()aC('world','hero',N,'loan')for B,L in ipairs(A.ln)do if L.k=='m'then L.p=L.p+N;L.w=P(L.w,L.p//20);return end end
A.ln[#A.ln+1]={k='m',p=N,r=0,w=P(2*R,N//20),s=0,t=S().town}end
zOo[73]=function(A,k)
table.remove(A.ln,k)a.news({'1T3','1T3'},0)end
zOo[74]=function(k,N)local A,b=dD(),S()local L=A.ln[k]N=M(N,L.p)if b.cash<N then return a.note(a.F(d(-4297),au(N)))end
aC('hero','world',N,'loan')L.p=L.p-N
if L.p<=0 then fP(A,k)end
end
zOo[75]=function(b,A,L)for j in pairs(A.own)do I.sell(j,false,true)end
if b.cash<L.p then
local qY,tJ,kP
for B,c in ipairs(a.st.towns)do
for j=1,#c.plots do
if c.plots[j]>>16&3==2 and c.plots[j]&63>0 and not(b.home and b.home.town==c.id and b.home.plot==j)then
local w=c.id*1000+j==L.at and 2000000000 or y.price(c,j)if w>(kP or 0)then qY,tJ,kP=c,j,w end
end
end
end
if qY then
local aa=y.at(qY,tJ).name
X.by.sell.run(b,qY,nil,tJ)a.news({'1T4','1T4'},0,aa)
end
end
local h=M(b.cash,L.p)if h>0 then aC('hero','world',h,'loan');L.p=L.p-h end
end
zOo[76]=function(f,n)return f//48000*n+f%48000*n//48000 end
zOo[77]=function(b,A)for k=#A.ln,1,-1 do
local L=A.ln[k]local rG=zs(L.p,L.r)local cx=M(L.w,L.p+rG)if b.cash<cx and b.cash+b.bank>=cx then aC('bank','hero',cx-b.cash,'deposit')end
L.p=L.p+rG
if b.cash>=cx then
aC('hero',{L.t,'biz'},M(rG,cx),'interest');aC('hero','world',cx-M(rG,cx),'loan')L.p,L.s=L.p-cx,0
else
L.s=M(5,L.s+1)if L.s==1 then a.news({'1T5','1T5'},0,au(cx))
elseif L.s==3 then a.news({'1T6','1T6'},0)elseif L.s==4 then a.news({'1T7','1T7'},0)end
if L.s>=4 then kv(b,A,L)elseif L.s==3 then
local h=M(b.cash,L.p)if h>0 then aC('hero','world',h,'loan');L.p=L.p-h end
end
if L.s==5 and L.p>0 then
if not b.insolvent then
b.insolvent=a.st.day+336
b.defaulted=true
for B,p in ipairs(A.ln)do
p.r,p.w,p.s=0,P(1,p.w//2),0
end
a.news({'1T8','1T8'},0)
end
bg(L.t,-3);E.fx({mood=-6})end
end
if L.p<=0 then fP(A,k)end
end
end
zOo[78]=function(n)return n//10 ..d(-5961)..n%10 ..'%'end
zOo[79]=function(p,k)return k*p.p//1000*1000+k*p.p%1000 end
zOo[80]=function(j,mr)local A,b,x=dD(),S(),fF()local p=A.a[j]if not x or p.dead then return a.note(d(-5997))end
local D=A.own[j]or{n=0,b=0}
local B7=p.p*(1000+x)local k=M(M(mr,b.cash,400000)*1000//B7,320000//p.p-D.n)if k<1 then return a.note(d(-5998))end
local o=(k*B7+999)//1000
aC('hero','world',o,'stock')D.n,D.b=D.n+k,D.b+o
A.own[j]=D
a.note(ah(d(-5999),k,au(o)))end
zOo[81]=function(j,f4,Fo)local A,x=dD(),fF()local p,D=A.a[j],A.own[j]if Fo then x=x or 25 end
if not x or not D then return a.note(d(-6000))end
local k=f4 and P(1,D.n//2)or D.n
local w=k*p.p
local b9=w//1000*(1000-x)+w%1000*(1000-x)//1000
local aL=k==D.n and D.b or D.b//2
aC('world','hero',b9,'stock')D.n,D.b=D.n-k,D.b-aL
if D.n<1 then A.own[j]=nil end
a.note(ah(b9>=aL and d(-6001)or d(-6002),au(b9),au(math.abs(b9-aL))))
end
zOo[82]=function(p)if not p.s or a.st.day-p.s>120 then return d(-6003)end
if p.r==0 then return d(-6004)end
return p.r>=115 and d(-6005)or p.r<=87 and d(-6006)
or d(-6007)end
zOo[83]=function(A,j,p)p.p,p.v,p.x,p.dead=4,4,nil,true
A.nw={a.st.day,j,9}end
zOo[84]=function(bx,N)if N<=0 or a.st.towns[bx[1]][bx[2]]<N then return 0 end
aC(bx,'hero',N,'dividend')return N
end
zOo[85]=function(A)local i,q=A.a,a.st
local bP=q.day//7
local function v(j,l,k)return bh(q.seed,bP,j*8+l)%k+1 end
local yo=v(0,0,420)==1
local N,e7=0,0
for j,p in ipairs(i)do
local bV,g=p.p,p.k
if g==2 and not p.dead then
local c=q.towns[p.c]local o=y.scan(c)local m6=p.o*((o.n[p.u]or 0)==0 and 50 or 70+(o.jobs>0 and(c.emp or 0)*30//o.jobs or 0))//100
p.v=P(24,p.v+(m6-p.v)//40+p.v*(v(j,1,41)-21)//2000)if v(j,2,60)==1 then
local cp=v(j,3,2)==1
p.v,p.p=p.v*(cp and 115 or 85)//100,p.p*(cp and 108 or 92)//100
A.nw={q.day,j,cp and v(j,4,4)or 4+v(j,4,4)}if next(A.own)then a.news({'«{1}»: {2}','"{1}": {2}'},0,qX(p),jX:get(cp and'good'or'bad')[A.nw[3]-(cp and 0 or 4)])end
end
if p.x then
p.p=p.p*126//125+1
if q.day>p.x then
j6(A,j,p)if next(A.own)then a.news({'1Tu','1Tu'},0,qX(p))end
end
else p.p=p.p+(p.v-p.p)//20 end
if not p.dead then p.p=P(4,p.p*(975+v(j,5,49))//1000);N=N+p.p*1000//p.o;e7=e7+1 end
elseif g==3 then
p.v=W((p.v*(995+v(j,1,9))+500)//1000,100,40000)if v(j,2,220)==1 then p.v=p.v*3//5;A.nw={q.day,j,10}end
p.p=P(50,p.p+(p.v-p.p)*3//10+v(j,3,21)-11)
elseif g==5 then p.p=W(p.p*(856+v(j,1,287))//1000,20,900000)end
if yo and(g==2 and not p.dead or g>=4)then p.p=P(4,p.p*62//100)end
local fm=p.h
fm[#fm+1]=bV
if#fm>24 then table.remove(fm,1)end
end
for B,p in ipairs(i)do if p.k==4 and e7>0 and A.mean then p.p=P(50,p.p*W(N//e7*1000//A.mean,500,1500)//1000)end end
A.mean=e7>0 and N//e7 or nil
if yo then
A.nw={q.day,0,11}if next(A.own)then a.news({'1Tv','1Tv'},0)end
end
A.q=(A.q or 0)+1
if A.q>=12 then
A.q=0
local b9,bY=0,1
for z,c in ipairs(q.towns)do if c.cap and c.nat==J.natOf(E.town())then bY=z end end
for j,D in pairs(A.own)do
local p=i[j]if p.k==1 then b9=b9+b2({bY,'gov'},D.n*10)elseif p.k==2 and not p.dead and not p.x then b9=b9+b2({p.c,'biz'},D.n*p.v*9//1000)
elseif p.k==4 and i[2]then b9=b9+b2({i[2+bP%e7].c,'biz'},D.n*p.p*7//1000)end
end
if b9>0 then a.news({'1Tw','1Tw'},0,au(b9))end
end
end
zOo[86]=function(c,j)local b=S();return c.plots[j]>>16&3==2 and c.plots[j]&63>0 and not(b.home and b.home.town==c.id and b.home.plot==j)end
zOo[87]=function(b,c,j,h)local A=dD()local K=c.id*1000+h
local p=A.ipo[K]local cx=p and y.price(c,h)//100*p.s
local F=HR(b,c,j,h)if p then aC('hero','world',M(b.cash,cx),'issue');A.ipo[K]=nil end
A.o[K]=nil
return F
end
zOo[88]=function(b,A)
for K,p in pairs(A.ipo)do
local c,j=a.st.towns[K//1000],K%1000
if not ci(c,j)then A.ipo[K]=nil
else
local m=y.yield(c,j)aC('hero','world',M(b.cash,m*p.s//100),'issue')p.m=W(p.m+(m>0 and 1 or-3),0,100)if p.s>50 and p.m<15 then
a.news({'1Ub','1Ub'},0,y.at(c,j).name)
X.by.sell.run(b,c,nil,j)elseif bh(a.st.seed,a.st.day,K,7)%40==0 and c.id==b.town and aj.waiting()==0 then aj.push('sx_meet',{key=K})end
end
end
end
zOo[89]=function(i,k)local p=dD().ipo[i.key];if p then p.m=W(p.m+k,0,100)end end
zOo[90]=function(i)return G(y.at(a.st.towns[i.key//1000],i.key%1000).name)..d(-6055)end
zOo[91]=function(i)if S().cash<10*R then a.note(cF(d(-6057)));return false end
aC('hero',{S().town,'biz'},10*R,'issue');ds(i,12)return d(-6058)end
zOo[92]=function(i)ds(i,d7(50)and 10 or-4);E.fx({mood=-2});return d(-6060)end
zOo[93]=function(i)ds(i,16);E.fx({mood=-5});return d(-6062)end
zOo[94]=function(i)return ah(d(-6064),jx(dD().a[i.i]))end
zOo[95]=function(i)
local p=dD().a[i.i]if S().cash<30*R or not fF()or p.dead then a.note(cF(d(-6066)));return false end
p.p=p.p*(d7(45)and 125 or 80)//100
I.buy(i.i,30*R)return d(-6067)end
zOo[96]=function(p)local v=p.d
local uT=(p.ad and 100 or({135,180,110,115})[p.tm])*(100-E.q(5)*3)//100*(600-W(bg(p.t.id),-60,60))//600*(100-(v.m or 0))//100
if v.f then uT=uT*3//4 end
return pV(p.t,p.i)//100*P(uT,v.f and 54 or 72)
end
zOo[97]=function(p)p.d.u=a.st.day;dD().o[p.key]=p.d;return p.d end
zOo[98]=function(p)local am=(p.d.no or 0)-a.st.day
if am>0 then a.note(d(-6070)..am..'.');return true end
end
zOo[99]=function(p)return W(({35,18,55,45})[p.tm]+E.q(5)*8+bg(p.t.id)//5+a.Self.regard(p.t)*4,5,90)end
zOo[100]=function(p)return W(22+({0,-18,5,30})[p.tm]+E.q(1)*6-bg(p.t.id)//4+(a.Self.is('cruel')and 8 or 0),5,85)end
zOo[101]=function(p,k)if cE(p)then return end
if S().cash<k then return a.note(d(-6071))end
if not gE(20)then return end
local v=cz(p)local n=k*100//P(1,pB(p)//100)//100
if n>=100 then
v.a,v.no,v.t=k,nil,nil
a.note(n>=160 and d(-6072)or ah(d(-6073),au(k)))
return true
end
v.t=(v.t or 0)+(n<40 and 2 or 1)local bm=(E.q(5)>=2 and 4 or 3)-v.t
local l=n<40 and d(-6074)or n<75 and d(-6075)
or d(-6076)if bm<=0 then v.t,v.no=nil,a.st.day+10;l=l..d(-6077)
else l=l..d(-6078)..bm..'.'end
a.note(l)return bm<=0
end
zOo[102]=function(p)local v=p.d
if cE(p)then return end
if v.day==a.st.day then return a.note(d(-6079))end
if(v.m or 0)>=15 then return a.note(d(-6080))end
if not gE(60)then return end
cz(p).day=a.st.day
if d7(yh(p))then
v.m=(v.m or 0)+5
a.note(d(-6081))
else
a.note(G(jX:get('coax')[p.tm]))if d7(25)then v.no=a.st.day+5 end
end
end
zOo[103]=function(p)local v,b,z=p.d,S(),p.t.id
if cE(p)then return end
if v.f then return a.note(d(-6082))end
if not gE(60)then return end
cz(p)if d7(AG(p))then
v.a,v.f=nil,1
bg(z,-5)return a.note(d(-6083))
end
v.no=a.st.day+30
local l=bg(z)>=25 and d(-6084)or p.tm==2 and d(-6085)or d(-6086)
bg(z,-3)if d7(26+(b.fame[z]<0 and 10 or 0))then
local d5=M(b.cash,60*R)if d5>0 then aC('hero',{z,'gov'},d5,'fine')end
E.fx({mood=-20})a.news({'1V7','1V7'},0,{'1V8','1V8'},au(d5))
l=l..d(-6089)end
a.note(l)end
zOo[104]=function(Q,v,m)if Q=='g'then return 104+(m-1)*4 end
return(Q=='h'and 60 or 80)+(v==1 and 10 or v==3 and-5 or 0)+(m-1)*5
end
zOo[105]=function(k,n,du)local eS=du*48
return k//eS+(k//100)*n//480*(eS+1)//(2*eS)+1
end
zOo[106]=function(Q,b,r,an)if(b.insolvent or 0)>a.st.day then return d(-5988)end
local ki=iQ(b)+(Q=='b'and an//150 or 0)
if r>0 and I.service(1)+r>ki*2//5 then
return d(-6091)end
end
zOo[107]=function(Q,b,c,r,an)local AX=x5(Q,b,r,an)if AX then return AX end
if not y.has(c,'bank')then return d(-6092)end
if u0(Q)then return Q=='h'and d(-6093)or d(-6094)end
if Q=='g'then if an>I.limit()then return ah(d(-6095),au(P(0,I.limit())))end return end
if b.traits and b.traits.record then return d(-6096)end
local ki=iQ(b)+(Q=='b'and an//150 or 0)if Q=='h'and ki==0 then return d(-6097)end
end
zOo[108]=function(Q,an,a_,K,v,m)local b=S()v,m=v or 2,m or 2
local k=an-an*ni[Q][v]//100
local n=ol(Q,v,m)local r=Co(k,n,nA[Q][m])if x5(Q,b,r,an)then return false end
local iD=b.cash
aC('world','hero',k,'loan')
local U=a_()if U==false or Q~='g'and b.cash>iD+k-an//2 then aC('hero','world',M(k,b.cash),'loan');return false end
local A=dD()A.ln[#A.ln+1]={k=Q,p=k,r=n,w=r,s=0,t=b.town,at=K}a.news({'1VI','1VI'},0,aK[Q],au(k),au(r))
return true
end
zOo[109]=function(Q,an,a_,K,eU)local b=S()local dy=AZ(Q,b,E.town(),0,an)return{'b',Q=='h'and d(-6099)or d(-6100),function()s.go('loan',{k=Q,c=an,fn=a_,key=K,after=eU,d=2,y=2})end,
ah(d(-6101),au(an*ni[Q][1]//100)),dy}end
zOo[110]=function(p)local b=S()local t=44-b.edu*8-E.q(4)*4
if t>44 then return d(-6118)end
t=P(6,t)local cs=pB(p)//100*(100+bh(a.st.seed,p.key,977)%(t+1)-t//2)//100
return ah(d(-6119),au(cs*(100-t//2)),au(cs*(100+t//2)))end
zOo[111]=function(c,C,d6)local g=a.rnd(4)local bN=jX:get(d6 and'pro'or'con')[g]
bg(c.id,d6 and 4 or-4)C.last={a.st.day,g,d6}a.news({'1W2','1W2'},c.id,ah(G(bN),E.name()),d6 and'+4'or'-4')return ah(G(bN),E.name())end
end
do
local C3,FR,G,M,P,S,W,a,aC,aD,ak,au,bh,cV,ci,d,dO,f6,g0,gR,im,jS,jg,kA,q,s,sC,tm,x2,y=Sim.coldEnv[6692]()
zOo[112]=function(g,O)return O:find(' '..g.id..' ',1,true)end
zOo[113]=function(K)local l=q()local x=l.f[K]if x then return x end
local c,j=im(K)local g=ci(c,j)if not g then return end
x={k=c.plots[j]&63,m=0,pm=2,lv=1,g=1,rm='',o=1,r=40,ag=0}if FR(g,C3)then x.b=aD.br or x2(c)end
if g.id=='bank'then x.bl,x.tr,x.dp=2,50,0 end
if g.id=='paper'then x.tn,x.r,x.cc=1,50,y.pop(c)//8+50 end
l.f[K]=x
return x
end
zOo[114]=function(K,m1)local n=bh(a.st.seed,K,m1,85)return{f=n%5<2,n=n//5%12+1,s=n//60%16+1,age=30+n//960%41}end
zOo[115]=function(aG)if a.st.min+aG>a.DAY then a.note(d(-466));return true end
end
zOo[116]=function(k)if S().cash<k then a.note(d(-6717)..au(k)..'.');return true end
end
zOo[117]=function(bx,k)local cL=a.st.towns[bx[1]][bx[2]]k=M(k,P(0,cL))if k>0 then aC(bx,'hero',k,'biz')end
return k
end
zOo[118]=function(k,bx,GA)if GA and dO(k)then return end
k=M(k,P(0,S().cash))if k>0 then aC('hero',bx,k,'biz')end
return k
end
zOo[119]=function(K)local c,j=im(K)local x=q().f[K]return G(y.at(c,j).name)..(x and x.b and' · '..G(ak:get(49)[x.b][1])or'')end
zOo[120]=function(L,z)for k,h in ipairs(L)do if h.id==z then return h,k end end end
zOo[121]=function(c)if S().town~=c.id then a.note(d(-944))else return true end end
zOo[122]=function(dp,av,nf,a_,i,e)return function()s.ask(dp,av,nf,cV(a_,i,e))end end
zOo[123]=function()return a.year()*12+a.month()end
zOo[124]=function(c,g,D)return(bh(c.id*13+g*7,gR(),861)%4+D*(c.id%2==0 and 1 or 3))%4 end
zOo[125]=function(x)return(x.m==3 and 5 or x.m+1)+select(2,x.rm:gsub('o',''))end
zOo[126]=function(x)return x.bl==1 and 50 or x.bl==2 and 26 or 12 end
zOo[127]=function(c,j,x,g)local b,w,n=S(),100,x.rv
local function h(k)w=w*k//100 end
if x.m==0 and(b.town~=c.id or b.jail or b.army)then w=40 end
h(100-M(12,P(0,y.count(c,g.id)-1)*2)+(x.family and 5 or 0))h(x.m==2 and 108 or x.m==3 and 122 or 100)if(x.inspected or 0)>a.st.day then h(108)end
h(100+(x.lv-1)*35)if g.cat=='prod'and x.lv>f6(x)then h(62)end
local ad=(x.g-1)*15
for o in x.rm:gmatch('.')do ad=ad+(jg[o]or o:find('%u')and 6 or 0)end
h(100+ad)h(x.pm==1 and 92 or x.pm==3 and 110 or 100)h(60+y.condOf(c.plots[j])*4)if n then if n.m=='gone'then h(106)else h(60+n.sh*4//5);h(n.m=='war'and 88 or n.m=='pact'and 110 or 100)end end
if jS[g.id]then
local c1=sC(c,x.k,x.o)h((c1==0 and 60 or c1==1 and 90 or c1==2 and 115 or 140)-M(5,x.sm or 0)*7)end
if jS[g.id]or x.tn then h(70+x.r*3//5)end
if x.bl then h(x.bl==1 and 80 or x.bl==3 and 125 or 100);h(70+x.tr*3//5)end
if x.tn then h(x.tn==2 and 110 or x.tn==1 and 97 or 100)end
if x.b then
h(y.count(c,tm[x.b])>0 and 106 or 94)end
if x.bo then h(120)end
if x.dl then h(130)end
if x.id then w=0 end
local zP=bh(a.st.seed,g0()//7,c.id*1000+j,77)%100
h(zP<15 and 75 or zP>=85 and 120 or 100)return W(w,0,300)end
zOo[128]=function(c,j)
local m=kA(c,j)local l=a.st.biz
local x=m>0 and l and l.f[c.id*1000+j]local g=x and ci(c,j)return g and m*aD.pct(c,j,x,g)//100 or m
end
zOo[129]=function(c,j)return P(100,kA(c,j)*4)end
zOo[130]=function(c,j,bS)return P(5,kA(c,j)*bS//20)end
end
Sim.ov=zOo error('',0)
