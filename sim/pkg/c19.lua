local zOo={}
do
local N,Y,a,aV,qT=Sim.coldEnv[4872]()
zOo[1]=function(g,j)local b=a.st and a.st.hero
if not b or not qT[g]then return end
b.trail=b.trail or{}b.trail[g]=(b.trail[g]or 0)+(j or 1)
aV.touch()if a.Legacy then a.Legacy.deed(b,g,j or 1)end
if(g=='crook'or g=='cruel')and(j or 1)>0 then b.shame=b.town end
end
zOo[2]=function(aI)return 100+aV.regard(aI)*15 end
zOo[3]=function(z,j)local b=a.st.hero
b.fame=b.fame or{}local c=a.st.towns[z]if j>0 and c then j=N(1,j*aV.lean(c)//100)end
b.fame[z]=Y((b.fame[z]or 0)+j,-100,100)aV.touch()return b.fame[z]
end
zOo[4]=function(dS)if dS then aV.mark(dS)end
end
end
do
local DS,E,Gu,M,N,Y,a,aV,bs,d,gu=Sim.coldEnv[4873]()
zOo[5]=function(g,j)local b=a.st.hero
b.cnt=b.cnt or{}b.cnt[g]=(b.cnt[g]or 0)+(j or 1)return b.cnt[g]end
zOo[6]=function(fV)local b=a.st.hero
local aM=fV=='teacher'and 80 or fV=='book'and 65 or 45
return M(100,aM+(b.edu or 0)*5+E.q(4)*2)
end
zOo[7]=function(z,j,fV)local b=a.st.hero
if not bs.SKBY[z]then return 0 end
b.sk=b.sk or{}local w,b0=b.sk[z]or 0,bs.cap(fV)if w>=b0 then return 0 end
j=N(1,j*(120-w)//120)b.sk[z]=M(b0,w+j)if a.Self then a.Self.touch()end
return b.sk[z]-w
end
zOo[8]=function(k)return k<=6 and E.STATS[k][1]or bs.SEC[k-6]end
zOo[9]=function(o)local b=a.st.hero
local a5={}local function ad(aY,j)if j~=0 then a5[#a5+1]={aY,j}end end
local l=o.s or{}if l[1]then ad(bs.qName(l[1]),bs.q(l[1])*8)end
if l[2]then ad(bs.qName(l[2]),bs.q(l[2])*4)end
if o.sk=='job'then ad(gu.trade,(b.skill or 0)//5)elseif o.sk then ad(bs.SK[bs.SKBY[o.sk]][2],bs.sk(o.sk)//4)end
if o.history then ad({'04i','04i'},Y(aV.trail(o.history),-6,6))end
if o.dom and a.Perks then ad(gu.feat,a.Perks.bonus(o.dom))end
if o.g and a.Rep then ad(gu.them,a.Rep.get(o.g)//10)end
if o.p then ad(gu.friend,(o.p.rel or 0)//12)end
ad(gu.years,bs.q(12)*2)local v=o.d or 0
if v>0 then ad(gu.hard,-v)elseif v<0 then ad(gu.easy,-v)end
local gO=b.energy or 100
if gO<35 then ad(gu.tired,-M(12,(35-gO)//3))end
if b.inj then ad(gu.hurt,-8)end
if b.ill then ad(gu.ill,-5)end
if(b.mood or 50)<30 then ad(gu.low,-M(8,(30-b.mood)//4))end
if o.body and a.BodyParts then ad(gu.body,-a.BodyParts.works(b,o.body)*10)end
if(b.stress or 0)>=50 then ad({'04j','04j'},-(b.stress//10))end
if o.dom=='work'and(b.burnout or 0)>=60 then ad({'04k','04k'},-10)end
if o.sk and a.Career then ad({'04l','04l'},a.Career.bonus(b,o.sk))end
local j=50
for B,f in ipairs(a5)do j=j+f[2]end
return Y(j,5,95),a5
end
zOo[10]=function(j)
return j>=85 and d(-304)or j>=65 and d(-305)or j>=45 and d(-306)or j>=25 and d(-307)or d(-308)end
zOo[11]=function(L)local j=0
for k=1,#L do j=(j*31+L:byte(k))&0xffffff end
return j
end
zOo[12]=function(o,L)local q=a.st
local j,a5=bs.odds(o)local n=a.hash(q.seed or 1,q.day,Gu(L or'?'))%100+1
local cU
if n<=j then cU=n<=N(1,j//10)and 2 or n>j-j//5 and 0 or 1
else cU=n>100-N(1,(100-j)//6)and-2 or-1 end
if cU>=1 then bs.cnt('ok')else bs.cnt('fail')end
if cU==2 then bs.cnt('crit')end
if o.dom=='danger'then bs.cnt('danger')end
if j<35 then aV.mark('reckless')end
if o.sk and o.sk~='job'and cU>=0 and(o.d or 0)+40>=bs.sk(o.sk)then bs.learn(o.sk,cU==2 and 3 or 1)end
return cU,j,a5
end
zOo[13]=function(cU,j,a5)local cw,k8={},{}table.sort(a5,function(i,e)return math.abs(i[2])>math.abs(e[2])end)for B,f in ipairs(a5)do
local J=a.T(f[1])if f[2]>0 and#cw<3 then cw[#cw+1]=J..(f[2]>=12 and' ++'or' +')elseif f[2]<0 and#k8<3 then k8[#k8+1]=J..(f[2]<=-12 and' --'or' -')end
end
local l=a.T(DS[cU]):upper()..' · '..d(-314)..bs.word(j)if#cw>0 then l=l..'\n'..d(-315)..table.concat(cw,', ')end
if#k8>0 then l=l..'\n'..d(-316)..table.concat(k8,', ')end
return l
end
end
do
local Ih,a,j4=Sim.coldEnv[4874]()
zOo[14]=function(Fv)local b=a.st.hero
if not b.perks then return 0 end
local j=0
for k=1,j4.LIST.n do
local u=j4.LIST:get(k)if b.perks[u[1]]then
local e=u[6]for C=1,#e,2 do if e[C]==Fv then j=j+e[C+1]end end
end
end
return j
end
zOo[15]=function(o,L)
local cU,j,a5=Ih(o,L)local b=a.st.hero
b.cnt=b.cnt or{}if cU>=1 then b.cnt.slump=0 elseif cU<=-1 then b.cnt.slump=(b.cnt.slump or 0)+1 end
return cU,j,a5
end
end
do
local Da,GZ,eb=Sim.coldEnv[4875]()
zOo[16]=function(g,j)
GZ(g,j)local v=Da[g]j=j or 1
if v and j>0 then for k=1,#v,2 do eb.add(v[k],v[k+1]*j)end end
end
end
do
local HS,a,o4=Sim.coldEnv[4877]()
zOo[17]=function(j,dt)if a.lang=='pl'then return HS(j,dt)end
if not a.ru then return j,j,j end
if o4[j]then return o4[j],o4[j]end
local l=j:match('^(.*)а$')if l then
local Gc=not(l:match('г$')or l:match('к$')or l:match('х$')or l:match('ж$')or l:match('ш$')or l:match('ч$')or l:match('щ$'))return l..(Gc and'ы'or'и'),l..'у'end
l=j:match('^(.*)я$')if l then return l..'и',l..'ю'end
if dt then return j,j end
l=j:match('^(.*)й$')or j:match('^(.*)ь$')if l then return l..'я',l..'я'end
return j..'а',j..'а'end
end
do
local a,s=Sim.coldEnv[4888]()
zOo[18]=function()table.remove(a.st.scenes,1)a.save()s.back()end
end
do
local E,G,N,R,a,aj,cG,d,fd,j_,on,tQ,y,y4,zS=Sim.coldEnv[4892]()
zOo[19]=function(D,b,c,be)local f1=D.sp
tQ(D.fx,c)if D.sk then
local o={s={D.s,8},sk=D.sk,g=D.g,dom='work',d=12}local n,j,a5=a.Check.roll(o,'wave'..D.sk..c.id)a.Check.learn(D.sk,3,'teacher')a.Rep.add(D.g,n>=0 and 6 or-2,true)if n>=0 then
a.Self.fame(c.id,3)
if D.g=='gov'then a.Rep.add('workers',-3,true)elseif D.g=='workers'then a.Rep.add('biz',-2,true)end
if n==0 then a.Mind.change(b,5)end
else a.Mind.change(b,8)end
return a.Check.say(n,j,a5)elseif f1=='drivers'then a.Rep.add('workers',5,true);a.Rep.add('biz',-3,true)
elseif f1=='welcome'then
local f=a.Memory.meet(c,20+fd(30))a.Self.mark('kind')if f then a.Memory.remember(f,'help');f.rel=35;return a.People.name(f)end
end
if D.guard and be then be.guard=true end
if D.ill then
if not b.ill and fd(100)<=D.ill then y4(b);return G(D.bad)end
return G(D.out)end
if f1=='site'then b.did.site=a.st.day
elseif f1=='flood'then if be then be.left=N(1,be.left-3)end
elseif f1=='strike'then
local C=zS(c.id)if not C then return end
C.due,C.out=0,a.st.day+7
if fd(100)<=60 and(C.plus or 0)<9*R then
C.plus=(C.plus or 0)+3*R
return cG(d(-1925))end
return d(-1926)elseif f1=='wait'or f1=='vol'then
if E.age()>50 then return f1=='vol'and(b.sex==2 and d(-1927)or d(-1928))or nil end
if f1=='wait'and(b.sex==2 or E.age()<18 or E.age()>40)then return d(-1929)end
if aj.defs.draft then aj.push('draft',{});return end
if f1=='vol'then return d(-1930)end
end
end
zOo[20]=function(i,j)local g=j_:get(i.k);return g and g.o[j]or{}end
zOo[21]=function(i)return a.st.towns[i.town]or E.town()end
zOo[22]=function(i)local g,c=j_:get(i.k),a.st.towns[i.town];return G(g.t)..' · '..(g.land and G(on(a.W.natOf(c or E.town())))or c and y.name(c)or'?')end
zOo[23]=function(i)local g,c=j_:get(i.k),a.st.towns[i.town];return(G(i.k=='war'and(i.y or a.year())<1928 and a.WORDS:get('war_old')[1]or a.vary('wev_'..i.k,g.x,i)):gsub('{c}',c and y.name(c)or'?'))..'\n\n'..G(g.e)end
end
do
local AA,Br,E,G,HJ,M,N,R,Y,_,a,al,cG,d,em,f9,gu,hd,i3,jE,ny,vA,vP=Sim.coldEnv[4893]()
zOo[24]=function(l)return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
zOo[25]=function(i)for B,p in ipairs(a.st.hero.pp)do
if(p.f and true or false)==i.pf and(p.n or 1)==i.pn and(p.s or 1)==i.ps and(p.name and p.name[2]or nil)==i.nm then return p end
end
end
zOo[26]=function(i)local f=em(i);if f then return _.name(f)end;local h,m=HJ(i);return _.join(G(h),G(m))end
zOo[27]=function(i)return i.tpl==1 and N(4*R,i.amt*4//10)or i.tpl==2 and 10*R or i.tpl==3 and i.amt+8*R or i.tpl==6 and 14*R or 0 end
zOo[28]=function(i,k)local f,b=em(i),a.st.hero
if not f then return end
local c,j=i.tpl,i.amt
local h,m=_.pairs(f)
if k==3 then
a.Memory.remember(f,'refuse')f.rel=N(0,f.rel-(c==6 and 20 or 18))a.news({'0ho','0ho'},0,h,m)return
elseif k==2 then
if c==4 then E.fx({energy=-16,mood=-3})elseif c==5 then E.fx({mood=-4})else a.pay('hero',{f.town,'folk'},f9(i),'gift')end
a.Memory.remember(f,'help')f.rel=Y(f.rel+gu[c],0,100)return
end
local x=ny[c]if c<=2 then
a.pay('hero',{f.town,'folk'},j,'loan')i3(f,i,c==1 and((f.rel>=72 or a.rnd(100)<=75)and j or j//2)or a.rnd(100)<=80 and j or j*6//10,1,14)elseif c<=4 then a.pay('hero',{f.town,'biz'},j,'gift')
elseif c==5 then
if b.job and b.job.due>=j then b.job.due=b.job.due-j else a.pay('hero',{f.town,'biz'},M(b.cash,j),'gift')end
else b.hasRec=nil end
E.fx({energy=x[2],mood=x[3],health=c==3 and-4 or 0},'tired')a.Memory.remember(f,c<=2 and'loan'or'help')a.Self.deed('kind')
f.rel=Y(f.rel+x[1],0,100)f.last=a.st.day
local bQ=al:get('req'..c)[4]a.news(bQ,0,h,m,a.money(j))return a.F(G(bQ),G(h),G(m),a.money(j))end
zOo[29]=function(i,k)local b,j,c=a.st.hero,i.amt,i.tpl
if k==1 then
if not(c<=2 and b.cash>=j or c==3 and b.cash>=j and b.energy>=30 and b.health>25 or c==4 and b.cash>=j and b.energy>=26
or c==5 and b.energy>=24 and(b.cash>=j or b.job and b.job.due>=j)or c==6)then
return d(-2803)end
elseif k==2 and not(c==4 and b.energy>=18 or c==5 or c~=4 and b.cash>=f9(i))then
return d(-2804)end
end
zOo[30]=function(w,i)local l=cG(G(w))l=l:gsub('{n}',function()return jE(i)end):gsub('{m}',function()return a.money(i.v or 0)end)
return(l:gsub('{([^{}|]*)|([^{}|]*)}',i.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',a.st.hero.sex==2 and'%2'or'%1'))end
zOo[31]=function(f,j)f.rel=Y(f.rel+(j>0 and f.rel>60 and N(1,j*(105-f.rel)//45)or j),0,100)if j>0 then f.last=a.st.day end
return j>=8 and d(-2805)or j<=-8 and d(-2806)or''end
zOo[32]=function(i,k)local f,b=em(i),a.st.hero
local a8=al:get('p_'..tostring(i.k))if not f or not a8 then return end
local p,aI=a8[k+2],f.town
local w=(i.v or 0)*(p.part or 100)//100
if p.part and w<1 then w=1 end
if(p.pay or p.bet)and b.cash<w then a.note(a.F(d(-256),a.money(w)));return false end
local l,dZ,j,d9=p.x,true,0,''if p.poor then l=b.cash<p.poor*R and p.x or p.y end
if p.pay then
a.pay('hero',{aI,p.pay},w,p.why)if p.owe then i3(f,{amt=w},w,2,250+a.rnd(400))end
end
if p.try then dZ=a.rnd(100)<=Y(p.try[2]+30+E.q(p.try[1])*8,8,93)
elseif p.chance then dZ=a.rnd(100)<=p.chance end
if p.ok then l=dZ and p.ok or p.bad end
if p.bet then
a.pay('hero',{aI,'biz'},w,'gift')local n=a.rnd(100)j=n<=30 and w*3 or n<=55 and w or 0
if j>0 then a.pay(a.st.towns[aI].biz>=j and{aI,'biz'}or'world','hero',j,'gift')end
l=n<=30 and p.ok or n<=55 and p.even or p.bad
end
if p.get then j=vP(aI,i.v*p.get//100)end
if p.late then j=vP(aI,i.v*(a.rnd(100)<=55 and 7 or 2)//10)end
if p.fine and not dZ then
local ee=M(b.cash,Y(b.cash//50,20*R,3000*R))if ee>0 then a.pay('hero',{aI,'gov'},ee,'fine');d9=' '..a.F(d(-2807),a.money(ee))end
end
if p.energy or p.health then E.fx({energy=p.energy,health=p.health and-M(-p.health,N(0,b.health-10))},'tired')end
if p.stock and dZ then b.stock=b.stock+p.stock end
if p.jobless=='any'or p.jobless and not dZ then f.work=0 end
if p.badcl and not dZ then AA(f,p.badcl)end
local av=a.F(vA(l,i),a.money(j))..d9
if p.die and dZ then
a.news({'0BM','0BM'},0,_.pairs(f))local m2=b.pp
for g=#m2,1,-1 do if m2[g]==f then table.remove(m2,g)end end
end
if p.mood then E.fx({mood=(2*p.mood-(p.st or 0))//2})end
return av..(p.cl and AA(f,p.cl)or'')end
zOo[33]=function(i)local f=em(i)if not f then return d(-2809)end
local n=al:get('req'..i.tpl)return hd.tier(f.rel)..', '..f.rel..'/100. '..Br(n[5][i.v or 0]or n[1],i)
end
zOo[34]=function(i)local a8=al:get('p_'..tostring(i.k));return a8 and G(a8[1])or''end
zOo[35]=function(i)local a8=al:get('p_'..tostring(i.k));return a8 and vA(a8[2],i)or''end
zOo[36]=function(i,k)local a8=al:get('p_'..tostring(i.k));return a8 and vA(a8[k+2][1],i)or d(-1070)end
end
do
local D7,E,HD,M,N,R,S,a,aK,ag,bE,cV,d,ee,kL,pm,ra,uP,zZz=Sim.coldEnv[4894]()
zOo[37]=function(ar,i)local b,q=S(),a.st
local F=a.Self.apply(ar,{as={satiety='food',tr='trust',raise='_raise'},why=zZz.xZ0 and'work'or'ill',who=ar.tr and bE(i)or nil,meds=1})
local d9={}if ar.mins then q.min=M(a.DAY,q.min+ar.mins);F[#F+1]=a.span(ar.mins)end
if ar.bonus then
local j=ra(ar.bonus)if j>0 then d9[#d9+1]=d(-2814)..a.money(j)..'.'end
end
if ar.raise then
local j=ra(ar.raise*12)if j>0 then d9[#d9+1]=d(-2815)..a.money(j)..'.'end
end
if ar.fine then
local j=ee(ar.fine)if j>0 then d9[#d9+1]=d(-2816)..a.money(j)..'.'end
end
local BS=ar.skl or ar.craft and ar.craft[2]if BS then
local ak=b.job and ar.skl and N(b.skill,ag.tier[b.job.tier].top)or 100
local j=M(ak,b.skill+(BS+1)//2)-b.skill
if j>0 then b.skill=b.skill+j;d9[#d9+1]=d(-2817)..j..'.'end
end
if ar.hurt then
E.fx({health=-M(10,N(0,b.health-15))},'work')if not b.ill then b.ill={sev=1,days=0,len=5}end
d9[#d9+1]=d(-2818)
end
if ar.cold then pm(i)end
if ar.miss and b.job then b.job.miss=b.job.miss+ar.miss;d9[#d9+1]=d(-2819)end
if ar.sack and b.job then
E.lose({'0i4','0i4'})
d9[#d9+1]=d(-2820)end
local l=a.Self.words(F)if#d9>0 then l=l..(l~=''and' 'or'')..table.concat(d9,' ')end
return l
end
zOo[38]=function(ar,i,av)local l=uP(ar,i)
if not av then return l end
return(av:gsub('^ ',''))..(l~=''and'\n'..l or'')end
zOo[39]=function(j)j=j*R
if S().cash<j then return a.F(d(-256),a.money(j))end
end
zOo[40]=function(u,i)if u.special then return D7[u.special](i)end
if u.pick then local o=u[a.rnd(u.pick)];return cV(o[1],i,aK(o[2],i))end
local o=kL.spec(u)if not o then return uP(u,i)end
local cU,j,a5=a.Check.roll(o,(i.id or'?')..(u.try or u.luck or 0))local W=cU>=0
local ar=W and u[1]or u[2]if cU~=1 then
local lQ={}for g,w in pairs(ar or{})do lQ[g]=w end
ar=lQ
if cU==2 then ar.mood=(ar.mood or 0)+6 elseif cU==0 then ar.energy=(ar.energy or 0)-10;ar.mood=(ar.mood or 0)-3
else ar.health=(ar.health or 0)-3 end
end
return cV(ar,i,aK(W and u[3]or u[4],i))..'\n'..a.Check.say(cU,j,a5)end
zOo[41]=function(v,D,i)local ar=D[2]zZz.xZ0=i.w or false
local d9=ar and HD(ar,i)or''local cc=D[3]and aK(D[3],i)or''local av=cc..(cc~=''and d9~=''and'\n'or'')..d9
if av==''then av=d(-3595)end
if a.Body and a.Body.busy then return av end
local c,aY=v.t,D[1]if i.n or i.name or a.T(aY):find('[{<$]')then a.news({'{1}.','{1}.'},S().town,{c[1],c[2]})else a.news({'{1}: {2}.','{1}: {2}.'},S().town,{c[1],c[2]},{aY[1],aY[2]})end
return av
end
end
do
local E,Y,aC,ai=Sim.coldEnv[4898]()
zOo[42]=function(k,aM,bW)return Y(aM+(E.q(k)+5)*6+(bW and aC.points(bW)or 0),8,93)end
zOo[43]=function(k,aM,bW)return ai(100)<=aC.odds(k,aM,bW)end
end
do
local CX,DI,E,Ev,M,N,R,S,Y,a,a8,aK,aL,aS,ag,bv,bw,d,e7,fQ,fm,hS,iD,iS,iu,nr,rn,y=Sim.coldEnv[4902]()
zOo[44]=function()local p=a.st.scenes;local u=p and p[1];return u and iD:get(u.id),u and u.a end
zOo[45]=function(i)return a.st.towns[i and i.c or S().town]end
zOo[46]=function(w,i)local l=a.T(w)if not l:find('[{$]')then return l end
local c=iu(i)l=l:gsub('{?%$%d+}?',function(A)local j=tonumber(A:match('%d+'));return a.money(A:sub(1,1)=='{'and bv(c,j)or j*R)end)return(l:gsub('{(%a)}',function(g)if g=='c'then return y.name(c)end
if g=='m'then return i.s and a.money(i.s)or a.T(e7:get('new')[i.k or 1])end
return i.w and a.T(fQ:get(i.w)[1])or a.T(ag.list[ag.by.park].name)end))end
zOo[47]=function(ar,i)local b,o,c=S(),fm(),iu(i)local Z,F=o.of,{}local function aF(bO,w)F[#F+1]=a.T(bO)..' '..(type(w)=='number'and(w>0 and'+'or'')..w or w)..'.'end
a.Self.apply(ar,{as={cash='_',pay='_'},why='work',town=c})for g,w in pairs(ar)do
if g=='cash'then if w>0 then iS(c,w*R)else hS(c,-w*R)end
elseif g=='treas'then
w=bv(c,w)if w>0 then a.pay('world',{c.id,'gov'},w,'grant')else w=-M(-w,N(0,c.gov));a.pay({c.id,'gov'},{c.id,'folk'},-w,'works')end
aF({'0FB','0FB'},(w>0 and'+'or'-')..a.money(w>0 and w or-w))elseif g=='kick'then w=bv(c,w);iS(c,w,'bribe');if Z then Z.took=Z.took+w end
elseif g=='appr'then if Z then Z.appr=Y(Z.appr+w,0,100);aF({'1mg','1mg'},w)end
elseif g=='susp'or g=='dirt'then Ev(w);if w>0 then F[#F+1]=d(-7211)end
elseif g=='votes'then if o.camp then o.camp.pts=o.camp.pts+w;aF({'1mi','1mi'},w)end
elseif g=='honor'then o.honor=N(0,o.honor+w)elseif g=='pay'then local C=rn();if C then C.plus=(C.plus or 0)+E.pay(c,C.tier,C.plot)*w//100 end
elseif g=='work'then local t=CX(c.id);if t then aS(t,w*10)end
elseif g=='e'then b.energy=N(0,b.energy-w)end
end
local l=ar.act and nr[ar.act](i,c)if l then F[#F+1]=l end
return table.concat(F,' ')end
zOo[48]=function(i)local v=a8();return a.T(v.t or aL:get(i.k)[1])end
zOo[49]=function(i)local v=a8();return aK(v.x or aL:get(i.k)[2],i)end
zOo[50]=function(B,k)local v=a8();return v and v.o[k]and DI[k]or nil end
zOo[51]=function(c,k,L)
local f=c.plots[k]if not f or f&63~=ag.by.park then return end
local Q=L==2 and ag.by.workshop or ag.by.rows
c.plots[k]=0
y.touch(c)y.build(c,Q,false,nil,k)a.pay({c.id,'biz'},'world',M(y.cost(c,ag.list[Q]),N(0,c.biz)),'build')bw({'1ps','1ps'},c.id,y.pair(c),e7:get('new')[L])
end
end
do
local AL,AW,E,G,M,N,R,S,T,Y,_,a,aK,aa,ai,al,b3,b5,bU,bc,bi,bw,c6,cV,d,dV,e8,eS,ed,fy,g4,mh,nb,o9,q8,ry,rz,sO,y,zB=Sim.coldEnv[4909]()
zOo[52]=function(bO,f,h)local i,e=_.pairs(f);a.Press.note('life',bO,0,i,e,h)end
zOo[53]=function(c,dM)local n,j,bK=ai(100000),0,0
for k=1,#c.plots do
if y.isOpen(c,k)then
local g,f=y.at(c,k)if dM=='home'and g.cap>0 and y.numOf(f)>0 or dM=='work'and g.jobs>0 or dM:find(' '..g.id..' ',1,true)then
j=j+1
if a.hash(n,j)%j==0 then bK=k end
end
end
end
return bK
end
zOo[54]=function(f,k0)local r=nb(a.st.towns[f.town],al:get(48)[k0]or'work');if r>0 then f.work=r end end
zOo[55]=function(i,i7,GO,k0)local c=E.town()local f={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=c.id,rel=i7,met=aa(),last=aa(),lent=0,home=nb(c,'home'),work=nb(c,'work'),lt=GO}
T(f,k0)return _.add(f,true)end
zOo[56]=function(ab,i)local b=S()return ab=='world'and'world'or ab=='boss'and ed()or{ab=='pal'and i.c or b.town,ab=='pal'and'folk'or ab=='boss'and'biz'or ab}end
zOo[57]=function(bz,j)if bz~='world'and a.st.towns[bz[1]][bz[2]]<j then if bz[2]=='folk'then bz='world'else j=N(0,a.st.towns[bz[1]][bz[2]])end end
if j>0 then a.pay(bz,'hero',j,'tie')end
return j
end
zOo[58]=function(f,j)f.rel=Y(f.rel+(j>0 and f.rel>60 and N(1,j*(105-f.rel)//45)or j),0,100)
if j>0 then f.last=aa()end
return j>=8 and d(-9595)or j<=-8 and d(-9596)or nil
end
zOo[59]=function(D,i,pB)local b,c,q=S(),mh(),a.st
local u,x,A,o,r=fy(c.e),c.f,q.mon,q.civ,D.w
local l=sO(D,i)if D.pay and b.cash<l then a.note(dV(l));return false end
local h=(not D.q or ai(100)<=bc(D.q,u))and(not D.ch or ai(100)<=D.ch)and(not D.dn or u and u.d>=D.dn)and(not r or r=='dirty'and(b.traits and b.traits.record and ai(3)==1 or q.law and q.law.cs[1])
or r=='sound'and e8()and y.condOf(E.town().plots[e8()])>=7
or r=='took'and(A and(A.took or 0)>0 or o and o.of and(o.of.took or 0)>0)or r=='afford'and b.cash>=l)and D or D.no or{}if h~=D then l=sO(h,i)end
local F,g,f,C={},nil,i.lt and g4(i.lt),b.job
local function ad(w)if w then F[#F+1]=w end end
if h.act then
local n,aP=o9.act(h.act,h,i,l,u,x,f)if n==false then a.note(aP);return false end
if math.type(n)=='integer'then l=n else ad(n)end
end
if h.pay then a.pay('hero',c6(h.pay,i),l,'tie')end
if h.lose then l=M(l,b.cash);if l>0 then a.pay('hero',c6(h.lose,i),l,'tie')end end
if h.get then l=b5(c6(h.get,i),l)end
a.Self.apply(h,{as={hp='health',st='stress',en='energy',cash='_',case='_',raise='_',cond='_',trust='_',stats='_'},floor=8})if h.cut and C then local B,aB=ed();C.plus=(C.plus or 0)-aB*h.cut//100 end
if h.deal and e8()then c.deal={b.town,h.deal[1],aa()+h.deal[2]*7}end
local k=h.burn and(e8()or AL())if k then local ng=E.town();ng.plots[k]=y.setCond(ng.plots[k],N(1,y.condOf(ng.plots[k])-3));y.touch(ng)end
k=h.case
if k then a.Law.open(b.town,k[1],k[2]*R,k[3],k[4])end
k=h.hurt
if k then a.Body.hurt(k[1]=='any'and({'ribs','arm','head'})[ai(3)]or k[1],k[2])end
if h.votes and o and o.camp then o.camp.pts=o.camp.pts+h.votes end
o=o and o.of
if o then o.appr=Y(o.appr+(h.appr or 0),0,100)end
o=A and(A.took or 0)>0 and A or o
if h.susp and o then o.susp=M(100,(o.susp or 0)+h.susp)end
k=h.kid and q.fam and q.fam.kids[i.k or 1]if k then k.bond=Y((k.bond or 50)+h.kid,0,100)end
for B,p in ipairs(h.mate and b.pp or{})do if p.mate then p.love=Y((p.love or 50)+h.mate,0,100)end end
if h.jail and b.jail then b.jail.left=N(2,b.jail.left*(100-h.jail)//100)end
if u and h.dirt then g=h.dirt+(h.dr and ai(h.dr)or 0);u.d=Y(u.d+g,0,100)end
if u and h.rank then u.r=Y(u.r+h.rank,1,4)end
if h.up and x and x.r<4 then x.r=x.r+1;i.m=b3(x);bw(x,i.m)end
if h.later then c.fn=aa()+h.later+ai(200)end
if h.wait then c.en=aa()+h.wait+ai(150)end
local w=h.xs and h.xs[ai(#h.xs)]or h.x
if w then table.insert(F,1,aK(w,i,l,g))end
ad(h.make and q8('e',i,h.make))
ad(h.met and q8('f',i,h.met))if h.pal then
c.en=aa()+300+ai(200)local p=eS(i,35)if p then ad(a.F(d(-9597),_.name(p)))end
end
w=h.hate and u and zB(u,h.hate)ad(pB and w)ad(h.cl and f and i.lt=='f'and bU(f,h.cl))
return F[1]and table.concat(F,' ')or d(-3595)end
zOo[60]=function(g,i,A,g0)local c,aH,dP,v=mh(),g4(g),g=='e',aa()
if aH then aH.lt=nil end
local a6=dP and i.lt=='f'and Y(E.age()-4+ai(9),17,60)or i.age
local k0=dP and A[2+ai(#A-2)]or({'doc','bar','sea','stage'})[ai(4)]local h={f=i.f,n=i.n,s=i.s,by=a.year()-a6,r=g0 or 1,b=v,hist={},used={}}c[g]=h
if dP then h.p,h.h,h.d,h.why,h.nx=k0,A[1],0,A[2],v+150+ai(120)
else h.k,c.fn=k0,v+170+ai(150);bw(h,{'2L+','2L+'})end
local f=eS({f=i.f,n=i.n,s=i.s,age=a6},dP and 15 or A,g,k0)i.lt,i.c=g,f.town
cV(dP and{'2L-','2L-'}or{'2M0','2M0'},f)
return dP and d(-9601)or d(-9602)end
zOo[61]=function(aJ,h,i,l,u,x,f)
local b,c=S(),mh()local v,hf=aa(),a.st.law and a.st.law.cs[1]if aJ=='nephew'then i.f,i.n,i.s,i.age,i.lt=false,ai(12),i.s%16+1,Y(E.age()-2+ai(6),18,50),nil
elseif aJ=='peace'or aJ=='kin'then return u and AW(aJ=='kin',f)or nil
elseif aJ=='ally'then
local a2=c.e
if a2.p=='law'and hf then hf.days,hf.fine=N(3,hf.days//2),hf.fine//2;return G(h.t1)end
if a2.p=='trade'and e8()then c.deal={b.town,130,v+84};return G(h.t2)end
if a2.p=='power'then bi(14);b.hasRec=true;return G(h.t3)end
return aK(h.t4,i,b5(c6('folk',i),(15*a2.r+ai(20))*R))
elseif aJ=='shoot'and u then
if ai(100)<=Y(bc({30,3,3,6,3}),20,80)then
if f then cV({'2M8','2M8'},f)end
ry('shot')if ai(100)<=45 then a.Law.open(b.town,'murder',300*R,90,14);return G(h.t1)end
return G(h.t2)end
if ai(100)<=35 then a.Body.kill('luck',h.t3);return d(-9609)end
a.Body.hurt('ribs',h.t5)return G(h.t4)..' '..zB(u,-60)elseif(aJ=='jail4'or aJ=='jail3')and u then
local uL=aJ=='jail4'u.d,u.r,u.away=0,uL and 1 or N(1,u.r-2),v+(uL and 1344 or 1008)
if f then cV(uL and{'2MA','2MA'}or{'2MB','2MB'},f);f.work=0 end
elseif aJ=='quiet'and u then u.quiet=v+672
elseif aJ=='heir'then c.eh={c.e.p,v+500+ai(900),c.e.s}
elseif aJ=='me'then x.me,x.md=(x.me or 0)+l,v+540
elseif aJ=='paid'then x.me,x.md=nil,nil
elseif aJ=='year'then x.md=v+336
elseif aJ=='back'or aJ=='come'then
x.st,x.did,c.fn=nil,nil,v+120
if f then
f.rel=aJ=='come'and 58 or 40
if aJ=='come'then f.town,f.home=b.town,nb(E.town(),'home');T(f,x.k)end
end
elseif aJ=='gone'then rz()elseif aJ=='near'then eS(i,60)elseif aJ=='loan'then
if x.me then return false,d(-9612)end
if f.rel<30 then return false,d(-9613)end
local j=b5(c6('pal',i),({40,120,350,900})[x.r]*R)x.me,x.md=j,v+336
return j
elseif aJ=='fav'then
if f.rel<40 then return false,d(-9614)end
if v-(x.fav or-999)<180 then return false,d(-9615)end
local uO,n,g=al:get(46)[x.k],x.r,x.k
local gj=b.fame and b.fame[b.town]or 0
local am=g=='doc'and b.health>=90 and 3 or g=='bar'and(not hf and 3 or hf.helped and 4)or g=='stage'and gj>=75 and 3
if am then return false,G(uO[am])end
x.fav=v
if g=='doc'then E.fx({health=8+n*5});if n>=3 then b.inj=nil end
elseif g=='bar'then hf.helped,hf.fine,hf.days=1,hf.fine*(9-n)//10,N(1,hf.days*(9-n)//10)elseif g=='sea'then return aK(uO[2],i,b5(c6('folk',i),12*n*n*(50+ai(100)*10//7)//100*R))else bi(2+n*2)end
return G(uO[2])end
end
zOo[62]=function(i)local f=i.lt and g4(i.lt);return f and f.n==i.n and f.s==i.s and f or i end
end
do
local DJ,E,G,K,M,S,Y,_,a,a4,aK,aa,ai,al,bw,cL,d,dB,h2=Sim.coldEnv[4911]()
zOo[63]=function(w,i,l)
local hx=G(w)if hx:find('{',1,true)then
local ab,A=i.n and _.name(i)or'',i.m
local dI,bz=_.cases(_.first(ab),i.f)A=type(A)=='number'and a.money(A)or G(A)or''hx=hx:gsub('{(%a)}',{n=ab,g=dI,v=bz,m=A,s=a.money(l or i.v or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return(hx:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))end
zOo[64]=function(u,i,Q)if not u then return''end
local b,H,F=S(),dB(),{}local v,D,h=H.d,H.o,H.z
local l=u.gain==1 and(i.v or 0)or u.gain and(u.gain[1]+ai(u.gain[2])*100)*40 or 0
local o=u.cost and M(b.cash,u.cost>1 and u.cost*40 or i.v or 0)or u.part and M(b.cash,a4(10,5,3000))or 0
if o>0 then a.pay('hero',u.part and'world'or{b.town,'folk'},o,'dream')end
if l>0 then a.pay(a.st.towns[b.town].folk<l and'world'or{b.town,'folk'},'hero',l,'dream')end
a.Self.apply(u,{as={satiety='food',gain='_',cost='_',part='_',q='_',cash='_',fund='_'},floor=8})F[1]=u.x and aK(u.x,i,l)o=u.fund and v and u.fund*40
if o then
if o<0 then o=-M(v.fund,-o);if o<0 then a.pay('world',{v.home,'folk'},-o,'dream')end end
v.fund=v.fund+o
if o~=0 then F[#F+1]=(o>0 and'+'or'-')..a.money(math.abs(o))..d(-10628)end
end
o=u.fame
if o then F[#F+1]=d(-10629)..(o>0 and'+'or'')..o..'.'end
o=u.q
if o and Q==1 then
D.q=Y(D.q+o,0,100)F[#F+1]=o>0 and d(-10630)or o<0 and d(-10631)or nil
elseif o and Q==2 then
h.q=Y(h.q+o,0,100)if o>0 then F[#F+1]=d(-10632)end
elseif o and v then v.q=Y(v.q+o,0,100)end
if u.dust and v then v.pr,v.since=M(100,v.pr+u.dust),aa()end
D.pr,h.fin=u.pr or D.pr,u.fin or h.fin
if u.kin then
local ab=cL(i,b.town,u.rel,u.kin)if ab then F[#F+1]=a.F(d(-9597),ab)end
end
o=u.finish
if o then
local r=al:get(42+D.k)local p=D.q+ai(17)-9
local x=p>=80 and 3 or p>=48 and 2 or 1
local bv,bq=({4,18,40})[x],K.natOf(E.town())
D.fin,D.turn=x,nil
for B,c in ipairs(a.st.towns)do
if K.natOf(c)==bq then a.Self.fame(c.id,o==2 and bv//4 or c.id==b.town and bv or bv//2)end
end
D.inc,D.left=(({1,10,35})[x]+h2(r)//8*x)*40,({40,250,700})[x]E.fx({mood=({-8,15,35})[x]})if x>=2 then a.End.mark('opus',{r.t[1],r.t[2]});a.Bio.mile('opus',{r.t[1],r.t[2]})end
bw(4-x,r.t)F[#F+1]=G(r.r[x])..(o==2 and d(-10633)or'')end
return table.concat(F,' ')end
zOo[65]=function(i)return i.n and not DJ[i.key]and i end
zOo[66]=function(i)return G(i.g and al:get(37).t[i.g]or al:get(i.key).t)end
zOo[67]=function(i)return aK(i.g and al:get(30+i.id)[i.g]or al:get(i.key).x,i)end
end
do
local BW,E,G,M,N,R,S,_,a,a4,aK,ai,ap,d,d3,dB,dO,dz,eW,jF,lN,oI,y,ym=Sim.coldEnv[4912]()
zOo[68]=function(w,i,O)local l=G(w):gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end)
if l:find('{',1,true)then
local ab=i.n and _.name(i)or''l=l:gsub('{([nvmstc])}',function(g)if g=='n'then return ab elseif g=='s'then return O or''elseif g=='c'then return y.name(E.town())elseif g=='v'then
local j=a.People.first(ab)local h=j:match('^(.*)а$')
if a.lang=='pl'then return(select(3,_.cases(j,i.f)))elseif not a.ru then return j elseif h then return h..((h:find('ж$')or h:find('ш$')or h:find('ч$')or h:find('щ$')or h:find('ц$'))and'ей'or'ой')end
h=j:match('^(.*)я$')if h then return h..'ей'end
h=j:match('^(.*)й$')or j:match('^(.*)ь$')
return h and h..'ем'or j..'ом'elseif g=='t'then return G(d3('ea_'..(i.e or'net')).t)elseif i.q then return G(d3('ask')[i.q])end
return tostring(i.m or'')end)l=l:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')end
return(l:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))
end
zOo[69]=function()local o=a.st.civ;return o and o.of end
zOo[70]=function(D,i)local Z=D.back and jF()return D.p and a4(D.p)or(D.pv or D.put and not dB().lend)and i.v or D.pn and D.pn*R or Z and M(Z.took,N(60*R,S().cash//10*4))
end
zOo[71]=function()return a.Law and a.Law.case(a.W.natOf(E.town()))end
zOo[72]=function(w)return(w>0 and'+'or'')..w end
zOo[73]=function(x,i,n)
local q,b,H=a.st,S(),dB()local c=E.town()local o=x.g and(x.g[1]+ai(x.g[2]))*R or(i.v or 0)*(x.gv or 0)//10+(x.gp and a4(x.gp)or 0)if o>0 then
local g=x.src or'folk'a.pay(g~='world'and c[g]>=o and{c.id,g}or'world','hero',o,'echo');n.m,n.s=n.m+o,a.money(o)
end
local Z=jF()o=M(b.cash,(x.burn or x.lose)and i.v or not x.put and ap(x,i)or 0)if o>0 then
a.pay('hero',x.back and{Z.c,'gov'}or x.burn and'world'or{c.id,x.to or'folk'},o,'echo');n.m,n.s=n.m-o,a.money(o)if x.back then Z.took,Z.susp=Z.took-o,N(0,Z.susp-25)end
end
if x.heal then b.ill=nil end
local B,ca=a.Self.apply(x,{as={st='stats',mark='_',cash='_',case='_',raise='_',quit='_',stock='_',cond='_',trust='_'},why='ill'})for B,g in ipairs({'mood','health','energy'})do n[g]=(n[g]or 0)+(ca[g]or 0)end
if x.fame then n.fame=(n.fame or 0)+x.fame end
if x.raise and b.job then
local j=E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)*x.raise//100
b.job.plus=(b.job.plus or 0)+j
n.t[#n.t+1]=(j>=0 and d(-12031)or d(-12032))..a.money(j>=0 and j or-j)..d(-1794)
end
if x.doc then H.doc,H.dd={i.n,i.s,i.f},q.day+336 end
if x.pal and#b.pp<_.MAX()then
if not i.n then local p=lN();i.n,i.s,i.f=p.n,p.s,p.f end
local ae,d0=0,0
for k=1,#c.plots do
local g,f=y.at(c,k)if g and y.isOpen(c,k)then if ae==0 and g.cap>0 and y.numOf(f)>0 then ae=k elseif d0==0 and g.jobs>0 then d0=k end end
end
b.pp[#b.pp+1]={f=i.f,n=i.n,s=i.s,age=18+ai(30),town=c.id,rel=x.pal,met=q.day,last=q.day,lent=0,home=ae,work=d0}n.t[#n.t+1]=_.name(i)..d(-12033)end
local aD=ym()if x.case then a.Law.open(c.id,x.case[1],x.case[2]*R,x.case[3],14);n.t[#n.t+1]=d(-12034)end
if aD and x.cut then aD.days,aD.fine=N(3,aD.days*x.cut//100),aD.fine*x.cut//100 end
if x.clear then b.traits.record=nil end
if x.votes and q.civ and q.civ.camp then q.civ.camp.pts=q.civ.camp.pts+x.votes end
if x.susp and Z then Z.susp=M(100,Z.susp+x.susp)end
if x.hard and not a.Body.has('hard')then a.Body.give('hard')end
if x.ec then H.due[#H.due+1]={k=x.ec2 and ai(2)==1 and x.ec2 or x.ec,d=q.day+x.ey*336+ai(650),n=i.n,s=i.s,f=i.f}end
if x.quit and b.job then E.lose(type(x.quit)=='table'and x.quit or{'2y3','2y3'})end
if x.pens then b.pens=N(b.pens or 0,x.pens*R);n.t[#n.t+1]=d(-12036)..a.money(b.pens)end
if x.write or x.rew then
H.w={k=x.write or H.w0 and H.w0.k or'pure',y=a.year()+20}if x.write then n.t[#n.t+1]=G(d3('le_write').w)end
end
if x.put then
local jv=not H.lend
if jv then
a.pay('hero',{c.id,'biz'},i.v,'echo');n.m=n.m-i.v
H.lend={v=i.v,d=q.day+185+ai(280),e=i.k:sub(4)}end
n.t[#n.t+1]=G(d3('put')[jv and 1 or 2])end
if x.mark then a.Press.note('life',{x.mark[1],x.mark[2]},0,n.s or'')end
if x.heist then H.he={k=x.heist,won=0,al=0,keep=100}end
local hO=H.he
if hO then
if x.won then hO.won=hO.won+1 end
if x.al then hO.al=hO.al+1 end
if x.keep then hO.keep=x.keep end
if x.loot then
local j=({7000,11000,17000,32000})[hO.k]*R*(40+20*hO.won)//100*hO.keep//100*x.loot//100
a.pay('world','hero',j,'loot');n.m,n.s=n.m+j,a.money(j)H.he=nil
end
if x.case then H.he=nil end
end
end
zOo[74]=function(x)local hO=dB().he;if x=='?'then return hO and(hO.al>0 and'he_run'or'he_split')end;if x=='#'then return hO and'he_'..({'train','casino','museum','mint'})[hO.k]..'1'end;return x end
zOo[75]=function(D,i)local b,af,x=S(),{D},D
while x.try or x.luck or x.iff do
local g,W=x.iff
if x.try then W=a.Body.try(x.try[1],x.try[2])elseif x.luck then W=ai(100)<=x.luck+E.q(6)*4
elseif g=='case'then W=ym()elseif g=='rec'then W=b.traits and b.traits.record
elseif g=='camp'then W=a.st.civ and a.st.civ.camp
else W=b.job end
x=W and x.ok or x.no
af[#af+1]=x
end
local n={m=0,t={}}local eT
for B,p in ipairs(af)do dO(p,i,n);eT=p.nx and eW(p.nx)or eT end
if eT then local e=i.n and{n=i.n,s=i.s,f=i.f}or lN();e.k=BW(eT);a.st.scenes[#a.st.scenes+1]={id='echo',a=e}end
local F,qp={},{}for B,p in ipairs(af)do
for B,h in ipairs{p.x or'',p.y or''}do
if h~=''then F[#F+1]=aK(h,i,n.s);if G(h):find('{s}',1,true)then n.m=0 end end
end
end
for B,l in ipairs(n.t)do F[#F+1]=l end
if n.m~=0 then qp[1]=(n.m>0 and'+'or'-')..a.money(n.m>0 and n.m or-n.m)end
for B,p in ipairs{{'mood',d(-248)},{'health',d(-245)},{'energy',d(-246)},{'fame',d(-249)}}do
local j=n[p[1]]if j and j~=0 then qp[#qp+1]=p[2]..' '..oI(j)end
end
if qp[1]then F[#F+1]='('..table.concat(qp,', ')..')'end
local v=d3(i.k)a.news(i.n and{'{1}.','{1}.'}or{'{1}: {2}.','{1}: {2}.'},0,{v.t[1],v.t[2]},{(D[1][1]:gsub('[{<$].*','…')),(D[1][2]:gsub('[{<$].*','…'))})return F[1]and table.concat(F,'\n')or d(-3595)end
zOo[76]=function(B,g)
local p=g=='o'and a.st.scenes
local v=p and p[1]and d3(p[1].a.k or'')if not v then return end
local F={}for k=1,#v.o do
F[k]={function(h)return aK(d3(h.k).o[k][1],h)end,function(h)return dz(d3(h.k).o[k],h)end,can=function(h)local j=ap(d3(h.k).o[k],h)
if j and S().cash<j then return a.F(d(-256),a.money(j))end
end}end
return F
end
end
do
local aN=Sim.coldEnv[4922]()
zOo[77]=function(b,fu)local u=aN.spec(b)return u and u[2]==fu and 8 or 0
end
end
do
local CH,G,I,U,a,bE,d,gQ,pk,uu=Sim.coldEnv[4923]()
zOo[78]=function(lz)if lz then for B,f in ipairs(a.st.hero.pp)do if f.uid==lz then return f end end end
end
zOo[79]=function(b,i,j)b.chapters=b.chapters or{}b.chapters[i.id]={day=a.st.day,result=j,town=i.town}b.arc=nil
b.nextArc=a.st.day+336+a.hash(a.st.seed,a.st.day,i.id)%337
end
zOo[80]=function(i,i9)local u=I.list:get(i.id)local sL=i9==2
return{s={sL and 5 or u[4],sL and 11 or 7},sk=sL and'talk'or u[2],g=u[3],p=bE(i.uid),dom=sL and'social'or'work',d=5+i.stage*3-i.score*4+(i.route==i9 and-3 or 0)}
end
zOo[81]=function(i,u,j)local b,c=a.st.hero,a.st.towns[i.town]local g,mF=u[1],({1,0,-1})[j]a.Rep.add(u[3],mF*8,true);a.Self.fame(c.id,mF*5)a.Mind.change(b,-mF*10)if i.plot then
local f=c.plots[i.plot]c.plots[i.plot]=G.setCond(f,a.clamp(G.condOf(f)+mF*2,1,10));G.touch(c)
end
if g=='kids'or g=='family'then
for B,fb in ipairs(a.st.fam.kids)do
if not fb.away then
fb.bond=a.clamp(fb.bond+mF*10,0,100)if j==1 and g=='kids'then fb.lv=math.min(60,(fb.lv or 5)+3)end
end
end
elseif g=='enemy'then
local f=bE(i.uid)if f then
a.Memory.remember(f,j==1 and'kept'or j==2 and'refuse'or'wronged')f.rel=a.clamp(f.rel+mF*20,0,100)if j==1 then a.Memory.feel(f).rs=0 end
end
elseif g=='pupil'and j==1 then
local f=a.Memory.meet(c,18)if f then a.Memory.remember(f,'taught');f.rel=60 end
U.cnt('taught')
elseif g=='fever'and j==3 then a.Hero.fx({health=-math.min(6,math.max(0,b.health-1))})elseif g=='charge'then a.Rep.add('workers',mF*6,true)elseif g=='graft'and j==1 then a.pay({c.id,'biz'},{c.id,'gov'},math.min(500,math.max(0,c.biz)),'town')elseif j==1 and(g=='bank'or g=='estate'or g=='firm')then
local gp=g=='estate'and'folk'or'biz'local O=math.max(0,math.min(c[gp],a.px(350)))a.pay({c.id,gp},'hero',O,'bonus')return' +'..a.money(O)end
return''end
zOo[82]=function(a8,i9)local b=a.st.hero
local i=b.arc
if not i or a8.id~=i.id or a8.stage~=i.stage then return d(-13005)end
if i9==3 or not CH(i)then gQ(b,i,4);return d(-13006)end
local u=I.list:get(i.id)local o=pk(a8,i9)local n,bc,a5=U.roll(o,'chapter'..i.id..'_'..i.stage..'_'..i9)U.learn(o.sk,2)
i.score=i.score+(n>=0 and 1 or-1)i.route=i9
if n<=0 then a.Mind.change(b,n==0 and 3 or 6)end
local dT=U.say(n,bc,a5)if i.stage<3 then
i.stage,i.due=i.stage+1,a.st.day+(i9==1 and 14 or 21)return dT..'\n'..a.F(d(-13007),i.due-a.st.day)
end
local j=i.score>=3 and 1 or i.score>=1 and 2 or 3
local bw=a.T(u[11+j])..uu(i,u,j)gQ(b,i,j)a.Press.note('life',{'{1}. {2}','{1}. {2}'},0,u[5],u[11+j])return bw..'\n'..dT
end
zOo[83]=function(i)return a.T(I.list:get(i.id)[5])..' · '..i.stage..'/3'end
zOo[84]=function(i)local av=a.T(I.list:get(i.id)[4+i.stage*2])if i.stage>1 then av=av..' '..(i.score>0 and d(-13009)or i.score<0 and d(-13010)or d(-13011))end
return av
end
end
do
local a,nP=Sim.coldEnv[4927]()
zOo[85]=function(q,L,u1,ff)local P=q[L]or{}q[L]=P
if#P>=ff then table.remove(P,1)end
P[#P+1]=u1
end
zOo[86]=function(b,g,j)nP(b,'acts',{day=a.st.day,town=b.town,k=g,n=j},12)end
end
do
local I,Y,a,aL=Sim.coldEnv[4929]()
zOo[87]=function(f)if not f.rs then f.rs={tr=(f.rel or 10)//2,rp=20,fe=0,gr=0,rs=0}end
return f.rs
end
zOo[88]=function(f,Q,r)local u=aL[Q]f.mem=f.mem or{}local A={k=Q,d=a.st.day,w=r or(u and u[2])or 50}if#f.mem>=5 then
local cJ=1
for k,h in ipairs(f.mem)do if h.w<f.mem[cJ].w then cJ=k end end
table.remove(f.mem,cJ)end
f.mem[#f.mem+1]=A
local x=I.feel(f)for g,j in pairs(u and u[3]or{})do x[g]=Y((x[g]or 0)+j,0,100)end
return A
end
end
Sim.ov=zOo error('',0)
