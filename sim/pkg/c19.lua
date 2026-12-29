local zOo={}
do
local N,X,a,aV,qN=Sim.coldEnv[4872]()
zOo[1]=function(g,k)local b=a.st and a.st.hero
if not b or not qN[g]then return end
b.trail=b.trail or{}b.trail[g]=(b.trail[g]or 0)+(k or 1)
aV.touch()if a.Legacy then a.Legacy.deed(b,g,k or 1)end
if(g=='crook'or g=='cruel')and(k or 1)>0 then b.shame=b.town end
end
zOo[2]=function(aH)return 100+aV.regard(aH)*15 end
zOo[3]=function(z,k)local b=a.st.hero
b.fame=b.fame or{}local c=a.st.towns[z]if k>0 and c then k=N(1,k*aV.lean(c)//100)end
b.fame[z]=X((b.fame[z]or 0)+k,-100,100)aV.touch()return b.fame[z]
end
zOo[4]=function(dQ)if dQ then aV.mark(dQ)end
end
end
do
local DF,E,Gg,M,N,X,a,aV,bs,d,gv=Sim.coldEnv[4873]()
zOo[5]=function(g,k)local b=a.st.hero
b.cnt=b.cnt or{}b.cnt[g]=(b.cnt[g]or 0)+(k or 1)return b.cnt[g]end
zOo[6]=function(hi)local b=a.st.hero
local aM=hi=='teacher'and 80 or hi=='book'and 65 or 45
return M(100,aM+(b.edu or 0)*5+E.q(4)*2)
end
zOo[7]=function(z,k,hi)local b=a.st.hero
if not bs.SKBY[z]then return 0 end
b.sk=b.sk or{}local w,b0=b.sk[z]or 0,bs.cap(hi)if w>=b0 then return 0 end
k=N(1,k*(120-w)//120)b.sk[z]=M(b0,w+k)if a.Self then a.Self.touch()end
return b.sk[z]-w
end
zOo[8]=function(j)return j<=6 and E.STATS[j][1]or bs.SEC[j-6]end
zOo[9]=function(o)local b=a.st.hero
local a4={}local function ad(aY,k)if k~=0 then a4[#a4+1]={aY,k}end end
local l=o.s or{}if l[1]then ad(bs.qName(l[1]),bs.q(l[1])*8)end
if l[2]then ad(bs.qName(l[2]),bs.q(l[2])*4)end
if o.sk=='job'then ad(gv.trade,(b.skill or 0)//5)elseif o.sk then ad(bs.SK[bs.SKBY[o.sk]][2],bs.sk(o.sk)//4)end
if o.history then ad({'04i','04i'},X(aV.trail(o.history),-6,6))end
if o.dom and a.Perks then ad(gv.feat,a.Perks.bonus(o.dom))end
if o.g and a.Rep then ad(gv.them,a.Rep.get(o.g)//10)end
if o.p then ad(gv.friend,(o.p.rel or 0)//12)end
ad(gv.years,bs.q(12)*2)local v=o.d or 0
if v>0 then ad(gv.hard,-v)elseif v<0 then ad(gv.easy,-v)end
local fA=b.energy or 100
if fA<35 then ad(gv.tired,-M(12,(35-fA)//3))end
if b.inj then ad(gv.hurt,-8)end
if b.ill then ad(gv.ill,-5)end
if(b.mood or 50)<30 then ad(gv.low,-M(8,(30-b.mood)//4))end
if o.body and a.BodyParts then ad(gv.body,-a.BodyParts.works(b,o.body)*10)end
if(b.stress or 0)>=50 then ad({'04j','04j'},-(b.stress//10))end
if o.dom=='work'and(b.burnout or 0)>=60 then ad({'04k','04k'},-10)end
if o.sk and a.Career then ad({'04l','04l'},a.Career.bonus(b,o.sk))end
local k=50
for B,f in ipairs(a4)do k=k+f[2]end
return X(k,5,95),a4
end
zOo[10]=function(k)
return k>=85 and d(-304)or k>=65 and d(-305)or k>=45 and d(-306)or k>=25 and d(-307)or d(-308)end
zOo[11]=function(K)local k=0
for j=1,#K do k=(k*31+K:byte(j))&0xffffff end
return k
end
zOo[12]=function(o,K)local q=a.st
local k,a4=bs.odds(o)local n=a.hash(q.seed or 1,q.day,Gg(K or'?'))%100+1
local cS
if n<=k then cS=n<=N(1,k//10)and 2 or n>k-k//5 and 0 or 1
else cS=n>100-N(1,(100-k)//6)and-2 or-1 end
if cS>=1 then bs.cnt('ok')else bs.cnt('fail')end
if cS==2 then bs.cnt('crit')end
if o.dom=='danger'then bs.cnt('danger')end
if k<35 then aV.mark('reckless')end
if o.sk and o.sk~='job'and cS>=0 and(o.d or 0)+40>=bs.sk(o.sk)then bs.learn(o.sk,cS==2 and 3 or 1)end
return cS,k,a4
end
zOo[13]=function(cS,k,a4)local cr,k3={},{}table.sort(a4,function(i,e)return math.abs(i[2])>math.abs(e[2])end)for B,f in ipairs(a4)do
local L=a.T(f[1])if f[2]>0 and#cr<3 then cr[#cr+1]=L..(f[2]>=12 and' ++'or' +')elseif f[2]<0 and#k3<3 then k3[#k3+1]=L..(f[2]<=-12 and' --'or' -')end
end
local l=a.T(DF[cS]):upper()..' · '..d(-314)..bs.word(k)if#cr>0 then l=l..'\n'..d(-315)..table.concat(cr,', ')end
if#k3>0 then l=l..'\n'..d(-316)..table.concat(k3,', ')end
return l
end
end
do
local H1,a,j1=Sim.coldEnv[4874]()
zOo[14]=function(Fh)local b=a.st.hero
if not b.perks then return 0 end
local k=0
for j=1,j1.LIST.n do
local u=j1.LIST:get(j)if b.perks[u[1]]then
local e=u[6]for C=1,#e,2 do if e[C]==Fh then k=k+e[C+1]end end
end
end
return k
end
zOo[15]=function(o,K)
local cS,k,a4=H1(o,K)local b=a.st.hero
b.cnt=b.cnt or{}if cS>=1 then b.cnt.slump=0 elseif cS<=-1 then b.cnt.slump=(b.cnt.slump or 0)+1 end
return cS,k,a4
end
end
do
local CX,GL,ea=Sim.coldEnv[4875]()
zOo[16]=function(g,k)
GL(g,k)local v=CX[g]k=k or 1
if v and k>0 then for j=1,#v,2 do ea.add(v[j],v[j+1]*k)end end
end
end
do
local a,o_=Sim.coldEnv[4877]()
zOo[17]=function(k,dX)if not a.ru then return k,k end
if o_[k]then return o_[k],o_[k]end
local l=k:match('^(.*)а$')if l then
local FZ=not(l:match('г$')or l:match('к$')or l:match('х$')or l:match('ж$')or l:match('ш$')or l:match('ч$')or l:match('щ$'))
return l..(FZ and'ы'or'и'),l..'у'end
l=k:match('^(.*)я$')if l then return l..'и',l..'ю'end
if dX then return k,k end
l=k:match('^(.*)й$')or k:match('^(.*)ь$')if l then return l..'я',l..'я'end
return k..'а',k..'а'end
end
do
local a,s=Sim.coldEnv[4888]()
zOo[18]=function()table.remove(a.st.scenes,1)a.save()s.back()end
end
do
local E,G,N,R,a,aj,cG,d,fd,jX,oh,tH,y,yV,zI=Sim.coldEnv[4892]()
zOo[19]=function(D,b,c,bc)local f1=D.sp
tH(D.fx,c)if D.sk then
local o={s={D.s,8},sk=D.sk,g=D.g,dom='work',d=12}local n,k,a4=a.Check.roll(o,'wave'..D.sk..c.id)a.Check.learn(D.sk,3,'teacher')a.Rep.add(D.g,n>=0 and 6 or-2,true)if n>=0 then
a.Self.fame(c.id,3)
if D.g=='gov'then a.Rep.add('workers',-3,true)elseif D.g=='workers'then a.Rep.add('biz',-2,true)end
if n==0 then a.Mind.change(b,5)end
else a.Mind.change(b,8)end
return a.Check.say(n,k,a4)elseif f1=='drivers'then a.Rep.add('workers',5,true);a.Rep.add('biz',-3,true)
elseif f1=='welcome'then
local f=a.Memory.meet(c,20+fd(30))a.Self.mark('kind')if f then a.Memory.remember(f,'help');f.rel=35;return a.People.name(f)end
end
if D.guard and bc then bc.guard=true end
if D.ill then
if not b.ill and fd(100)<=D.ill then yV(b);return G(D.bad)end
return G(D.out)end
if f1=='site'then b.did.site=a.st.day
elseif f1=='flood'then if bc then bc.left=N(1,bc.left-3)end
elseif f1=='strike'then
local C=zI(c.id)if not C then return end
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
zOo[20]=function(i,k)local g=jX:get(i.k);return g and g.o[k]or{}end
zOo[21]=function(i)return a.st.towns[i.town]or E.town()end
zOo[22]=function(i)local g,c=jX:get(i.k),a.st.towns[i.town];return G(g.t)..' · '..(g.land and G(oh(a.W.natOf(c or E.town())))or c and y.name(c)or'?')end
zOo[23]=function(i)local g,c=jX:get(i.k),a.st.towns[i.town];return(G(i.k=='war'and(i.y or a.year())<1928 and a.WORDS:get('war_old')[1]or a.vary('wev_'..i.k,g.x,i)):gsub('{c}',c and y.name(c)or'?'))..'\n\n'..G(g.e)end
end
do
local Aq,Bf,E,G,Hu,M,N,R,X,a,aa,ak,cG,d,ek,f9,gv,ha,i0,jD,nt,vI,vt=Sim.coldEnv[4893]()
zOo[24]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[25]=function(i)
for B,p in ipairs(a.st.hero.pp)do
if(p.f and true or false)==i.pf and(p.n or 1)==i.pn and(p.s or 1)==i.ps and(p.name and p.name[2]or nil)==i.nm then return p end
end
end
zOo[26]=function(i)local f=ek(i);if f then return aa.name(f)end;local h,m=Hu(i);return G(h)..' '..G(m)end
zOo[27]=function(i)return i.tpl==1 and N(4*R,i.amt*4//10)or i.tpl==2 and 10*R or i.tpl==3 and i.amt+8*R or i.tpl==6 and 14*R or 0 end
zOo[28]=function(i,j)local f,b=ek(i),a.st.hero
if not f then return end
local c,k=i.tpl,i.amt
local h,m=aa.pairs(f)
if j==3 then
a.Memory.remember(f,'refuse')f.rel=N(0,f.rel-(c==6 and 20 or 18))a.news({'0ho','0ho'},0,h,m)return
elseif j==2 then
if c==4 then E.fx({energy=-16,mood=-3})elseif c==5 then E.fx({mood=-4})else a.pay('hero',{f.town,'folk'},f9(i),'gift')end
a.Memory.remember(f,'help')f.rel=X(f.rel+gv[c],0,100)return
end
local x=nt[c]if c<=2 then
a.pay('hero',{f.town,'folk'},k,'loan')i0(f,i,c==1 and((f.rel>=72 or a.rnd(100)<=75)and k or k//2)or a.rnd(100)<=80 and k or k*6//10,1,14)elseif c<=4 then a.pay('hero',{f.town,'biz'},k,'gift')
elseif c==5 then
if b.job and b.job.due>=k then b.job.due=b.job.due-k else a.pay('hero',{f.town,'biz'},M(b.cash,k),'gift')end
else b.hasRec=nil end
E.fx({energy=x[2],mood=x[3],health=c==3 and-4 or 0},'tired')a.Memory.remember(f,c<=2 and'loan'or'help')a.Self.deed('kind')
f.rel=X(f.rel+x[1],0,100)f.last=a.st.day
local bR=ak:get('req'..c)[4]a.news(bR,0,h,m,a.money(k))return a.F(G(bR),G(h),G(m),a.money(k))end
zOo[29]=function(i,j)local b,k,c=a.st.hero,i.amt,i.tpl
if j==1 then
if not(c<=2 and b.cash>=k or c==3 and b.cash>=k and b.energy>=30 and b.health>25 or c==4 and b.cash>=k and b.energy>=26
or c==5 and b.energy>=24 and(b.cash>=k or b.job and b.job.due>=k)or c==6)then
return d(-2803)end
elseif j==2 and not(c==4 and b.energy>=18 or c==5 or c~=4 and b.cash>=f9(i))then
return d(-2804)end
end
zOo[30]=function(w,i)local l=cG(G(w))l=l:gsub('{n}',function()return jD(i)end):gsub('{m}',function()return a.money(i.v or 0)end)
return(l:gsub('{([^{}|]*)|([^{}|]*)}',i.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',a.st.hero.sex==2 and'%2'or'%1'))end
zOo[31]=function(f,k)f.rel=X(f.rel+(k>0 and f.rel>60 and N(1,k*(105-f.rel)//45)or k),0,100)if k>0 then f.last=a.st.day end
return k>=8 and d(-2805)or k<=-8 and d(-2806)or''end
zOo[32]=function(i,j)local f,b=ek(i),a.st.hero
local a8=ak:get('p_'..tostring(i.k))if not f or not a8 then return end
local p,aH=a8[j+2],f.town
local w=(i.v or 0)*(p.part or 100)//100
if p.part and w<1 then w=1 end
if(p.pay or p.bet)and b.cash<w then a.note(a.F(d(-256),a.money(w)));return false end
local l,dZ,k,d8=p.x,true,0,''if p.poor then l=b.cash<p.poor*R and p.x or p.y end
if p.pay then
a.pay('hero',{aH,p.pay},w,p.why)if p.owe then i0(f,{amt=w},w,2,250+a.rnd(400))end
end
if p.try then dZ=a.rnd(100)<=X(p.try[2]+30+E.q(p.try[1])*8,8,93)
elseif p.chance then dZ=a.rnd(100)<=p.chance end
if p.ok then l=dZ and p.ok or p.bad end
if p.bet then
a.pay('hero',{aH,'biz'},w,'gift')local n=a.rnd(100)k=n<=30 and w*3 or n<=55 and w or 0
if k>0 then a.pay(a.st.towns[aH].biz>=k and{aH,'biz'}or'world','hero',k,'gift')end
l=n<=30 and p.ok or n<=55 and p.even or p.bad
end
if p.get then k=vI(aH,i.v*p.get//100)end
if p.late then k=vI(aH,i.v*(a.rnd(100)<=55 and 7 or 2)//10)end
if p.fine and not dZ then
local ec=M(b.cash,X(b.cash//50,20*R,3000*R))if ec>0 then a.pay('hero',{aH,'gov'},ec,'fine');d8=' '..a.F(d(-2807),a.money(ec))end
end
if p.energy or p.health then E.fx({energy=p.energy,health=p.health and-M(-p.health,N(0,b.health-10))},'tired')end
if p.stock and dZ then b.stock=b.stock+p.stock end
if p.jobless=='any'or p.jobless and not dZ then f.work=0 end
if p.badcl and not dZ then Aq(f,p.badcl)end
local av=a.F(vt(l,i),a.money(k))..d8
if p.die and dZ then
a.news({'0BM','0BM'},0,aa.pairs(f))local m_=b.pp
for g=#m_,1,-1 do if m_[g]==f then table.remove(m_,g)end end
end
if p.mood then E.fx({mood=(2*p.mood-(p.st or 0))//2})end
return av..(p.cl and Aq(f,p.cl)or'')end
zOo[33]=function(i)local f=ek(i)if not f then return d(-2809)end
local n=ak:get('req'..i.tpl)return ha.tier(f.rel)..', '..f.rel..'/100. '..Bf(n[5][i.v or 0]or n[1],i)
end
zOo[34]=function(i)local a8=ak:get('p_'..tostring(i.k));return a8 and G(a8[1])or''end
zOo[35]=function(i)local a8=ak:get('p_'..tostring(i.k));return a8 and vt(a8[2],i)or''end
zOo[36]=function(i,j)local a8=ak:get('p_'..tostring(i.k));return a8 and vt(a8[j+2][1],i)or d(-1070)end
end
do
local DV,E,Ho,M,N,R,S,a,aJ,ag,bE,cT,d,ec,kH,ph,q3,uI,zZz=Sim.coldEnv[4894]()
zOo[37]=function(ar,i)local b,q=S(),a.st
local F=a.Self.apply(ar,{as={satiety='food',tr='trust',raise='_raise'},why=zZz.xP0 and'work'or'ill',who=ar.tr and bE(i)or nil,meds=1})
local d8={}if ar.mins then q.min=M(a.DAY,q.min+ar.mins);F[#F+1]=a.span(ar.mins)end
if ar.bonus then
local k=q3(ar.bonus)if k>0 then d8[#d8+1]=d(-2814)..a.money(k)..'.'end
end
if ar.raise then
local k=q3(ar.raise*12)if k>0 then d8[#d8+1]=d(-2815)..a.money(k)..'.'end
end
if ar.fine then
local k=ec(ar.fine)if k>0 then d8[#d8+1]=d(-2816)..a.money(k)..'.'end
end
local BF=ar.skl or ar.craft and ar.craft[2]if BF then
local al=b.job and ar.skl and N(b.skill,ag.tier[b.job.tier].top)or 100
local k=M(al,b.skill+(BF+1)//2)-b.skill
if k>0 then b.skill=b.skill+k;d8[#d8+1]=d(-2817)..k..'.'end
end
if ar.hurt then
E.fx({health=-M(10,N(0,b.health-15))},'work')if not b.ill then b.ill={sev=1,days=0,len=5}end
d8[#d8+1]=d(-2818)
end
if ar.cold then ph(i)end
if ar.miss and b.job then b.job.miss=b.job.miss+ar.miss;d8[#d8+1]=d(-2819)end
if ar.sack and b.job then
E.lose({'0i4','0i4'})
d8[#d8+1]=d(-2820)end
local l=a.Self.words(F)if#d8>0 then l=l..(l~=''and' 'or'')..table.concat(d8,' ')end
return l
end
zOo[38]=function(ar,i,av)local l=uI(ar,i)
if not av then return l end
return(av:gsub('^ ',''))..(l~=''and'\n'..l or'')end
zOo[39]=function(k)k=k*R
if S().cash<k then return a.F(d(-256),a.money(k))end
end
zOo[40]=function(u,i)if u.special then return DV[u.special](i)end
if u.pick then local o=u[a.rnd(u.pick)];return cT(o[1],i,aJ(o[2],i))end
local o=kH.spec(u)if not o then return uI(u,i)end
local cS,k,a4=a.Check.roll(o,(i.id or'?')..(u.try or u.luck or 0))local W=cS>=0
local ar=W and u[1]or u[2]if cS~=1 then
local lL={}for g,w in pairs(ar or{})do lL[g]=w end
ar=lL
if cS==2 then ar.mood=(ar.mood or 0)+6 elseif cS==0 then ar.energy=(ar.energy or 0)-10;ar.mood=(ar.mood or 0)-3
else ar.health=(ar.health or 0)-3 end
end
return cT(ar,i,aJ(W and u[3]or u[4],i))..'\n'..a.Check.say(cS,k,a4)end
zOo[41]=function(v,D,i)local ar=D[2]zZz.xP0=i.w or false
local d8=ar and Ho(ar,i)or''local cd=D[3]and aJ(D[3],i)or''local av=cd..(cd~=''and d8~=''and'\n'or'')..d8
if av==''then av=d(-3595)end
if a.Body and a.Body.busy then return av end
local c,aY=v.t,D[1]if i.n or i.name or a.T(aY):find('[{<$]')then a.news({'{1}.','{1}.'},S().town,{c[1],c[2]})else a.news({'{1}: {2}.','{1}: {2}.'},S().town,{c[1],c[2]},{aY[1],aY[2]})end
return av
end
end
do
local E,X,aC,ai=Sim.coldEnv[4898]()
zOo[42]=function(j,aM,bV)return X(aM+(E.q(j)+5)*6+(bV and aC.points(bV)or 0),8,93)end
zOo[43]=function(j,aM,bV)return ai(100)<=aC.odds(j,aM,bV)end
end
do
local CK,Dv,E,Ei,M,N,R,S,X,a,a8,aJ,aL,aS,ag,bv,bw,d,e6,fR,fm,hQ,iA,iP,is,nm,rg,y=Sim.coldEnv[4902]()
zOo[44]=function()local p=a.st.scenes;local u=p and p[1];return u and iA:get(u.id),u and u.a end
zOo[45]=function(i)return a.st.towns[i and i.c or S().town]end
zOo[46]=function(w,i)local l=a.T(w)if not l:find('[{$]')then return l end
local c=is(i)l=l:gsub('{?%$%d+}?',function(A)local k=tonumber(A:match('%d+'));return a.money(A:sub(1,1)=='{'and bv(c,k)or k*R)end)return(l:gsub('{(%a)}',function(g)if g=='c'then return y.name(c)end
if g=='m'then return i.s and a.money(i.s)or a.T(e6:get('new')[i.k or 1])end
return i.w and a.T(fR:get(i.w)[1])or a.T(ag.list[ag.by.park].name)end))end
zOo[47]=function(ar,i)local b,o,c=S(),fm(),is(i)local Y,F=o.of,{}local function aE(bO,w)F[#F+1]=a.T(bO)..' '..(type(w)=='number'and(w>0 and'+'or'')..w or w)..'.'end
a.Self.apply(ar,{as={cash='_',pay='_'},why='work',town=c})for g,w in pairs(ar)do
if g=='cash'then if w>0 then iP(c,w*R)else hQ(c,-w*R)end
elseif g=='treas'then
w=bv(c,w)if w>0 then a.pay('world',{c.id,'gov'},w,'grant')else w=-M(-w,N(0,c.gov));a.pay({c.id,'gov'},{c.id,'folk'},-w,'works')end
aE({'0FB','0FB'},(w>0 and'+'or'-')..a.money(w>0 and w or-w))elseif g=='kick'then w=bv(c,w);iP(c,w,'bribe');if Y then Y.took=Y.took+w end
elseif g=='appr'then if Y then Y.appr=X(Y.appr+w,0,100);aE({'1mg','1mg'},w)end
elseif g=='susp'or g=='dirt'then Ei(w);if w>0 then F[#F+1]=d(-7211)end
elseif g=='votes'then if o.camp then o.camp.pts=o.camp.pts+w;aE({'1mi','1mi'},w)end
elseif g=='honor'then o.honor=N(0,o.honor+w)elseif g=='pay'then local C=rg();if C then C.plus=(C.plus or 0)+E.pay(c,C.tier,C.plot)*w//100 end
elseif g=='work'then local t=CK(c.id);if t then aS(t,w*10)end
elseif g=='e'then b.energy=N(0,b.energy-w)end
end
local l=ar.act and nm[ar.act](i,c)if l then F[#F+1]=l end
return table.concat(F,' ')end
zOo[48]=function(i)local v=a8();return a.T(v.t or aL:get(i.k)[1])end
zOo[49]=function(i)local v=a8();return aJ(v.x or aL:get(i.k)[2],i)end
zOo[50]=function(B,j)local v=a8();return v and v.o[j]and Dv[j]or nil end
zOo[51]=function(c,j,K)
local f=c.plots[j]if not f or f&63~=ag.by.park then return end
local Q=K==2 and ag.by.workshop or ag.by.rows
c.plots[j]=0
y.touch(c)y.build(c,Q,false,nil,j)a.pay({c.id,'biz'},'world',M(y.cost(c,ag.list[Q]),N(0,c.biz)),'build')bw({'1ps','1ps'},c.id,y.pair(c),e6:get('new')[K])
end
end
do
local AB,AL,E,G,M,N,R,S,T,X,_,a,aJ,aa,ai,ak,b3,b6,bT,ba,bh,bw,c6,cT,d,dT,e8,eS,eb,fy,g1,m8,md,o4,q1,rr,rs,sI,y,zr=Sim.coldEnv[4909]()
zOo[52]=function(bO,f,h)local i,e=aa.pairs(f);a.Press.note('life',bO,0,i,e,h)end
zOo[53]=function(c,dK)local n,k,bK=ai(100000),0,0
for j=1,#c.plots do
if y.isOpen(c,j)then
local g,f=y.at(c,j)if dK=='home'and g.cap>0 and y.numOf(f)>0 or dK=='work'and g.jobs>0 or dK:find(' '..g.id..' ',1,true)then
k=k+1
if a.hash(n,k)%k==0 then bK=j end
end
end
end
return bK
end
zOo[54]=function(f,kW)local r=m8(a.st.towns[f.town],ak:get(48)[kW]or'work');if r>0 then f.work=r end end
zOo[55]=function(i,i4,GA,kW)local c=E.town()local f={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=c.id,rel=i4,met=_(),last=_(),lent=0,home=m8(c,'home'),work=m8(c,'work'),lt=GA}
T(f,kW)return aa.add(f,true)end
zOo[56]=function(ab,i)local b=S()return ab=='world'and'world'or ab=='boss'and eb()or{ab=='pal'and i.c or b.town,ab=='pal'and'folk'or ab=='boss'and'biz'or ab}end
zOo[57]=function(bA,k)if bA~='world'and a.st.towns[bA[1]][bA[2]]<k then if bA[2]=='folk'then bA='world'else k=N(0,a.st.towns[bA[1]][bA[2]])end end
if k>0 then a.pay(bA,'hero',k,'tie')end
return k
end
zOo[58]=function(f,k)f.rel=X(f.rel+(k>0 and f.rel>60 and N(1,k*(105-f.rel)//45)or k),0,100)
if k>0 then f.last=_()end
return k>=8 and d(-9595)or k<=-8 and d(-9596)or nil
end
zOo[59]=function(D,i,pw)local b,c,q=S(),md(),a.st
local u,x,A,o,r=fy(c.e),c.f,q.mon,q.civ,D.w
local l=sI(D,i)if D.pay and b.cash<l then a.note(dT(l));return false end
local h=(not D.q or ai(100)<=ba(D.q,u))and(not D.ch or ai(100)<=D.ch)and(not D.dn or u and u.d>=D.dn)and(not r or r=='dirty'and(b.traits and b.traits.record and ai(3)==1 or q.law and q.law.cs[1])
or r=='sound'and e8()and y.condOf(E.town().plots[e8()])>=7
or r=='took'and(A and(A.took or 0)>0 or o and o.of and(o.of.took or 0)>0)or r=='afford'and b.cash>=l)and D or D.no or{}if h~=D then l=sI(h,i)end
local F,g,f,C={},nil,i.lt and g1(i.lt),b.job
local function ad(w)if w then F[#F+1]=w end end
if h.act then
local n,aR=o4.act(h.act,h,i,l,u,x,f)if n==false then a.note(aR);return false end
if math.type(n)=='integer'then l=n else ad(n)end
end
if h.pay then a.pay('hero',c6(h.pay,i),l,'tie')end
if h.lose then l=M(l,b.cash);if l>0 then a.pay('hero',c6(h.lose,i),l,'tie')end end
if h.get then l=b6(c6(h.get,i),l)end
a.Self.apply(h,{as={hp='health',st='stress',en='energy',cash='_',case='_',raise='_',cond='_',trust='_',stats='_'},floor=8})if h.cut and C then local B,aB=eb();C.plus=(C.plus or 0)-aB*h.cut//100 end
if h.deal and e8()then c.deal={b.town,h.deal[1],_()+h.deal[2]*7}end
local j=h.burn and(e8()or AB())if j then local nd=E.town();nd.plots[j]=y.setCond(nd.plots[j],N(1,y.condOf(nd.plots[j])-3));y.touch(nd)end
j=h.case
if j then a.Law.open(b.town,j[1],j[2]*R,j[3],j[4])end
j=h.hurt
if j then a.Body.hurt(j[1]=='any'and({'ribs','arm','head'})[ai(3)]or j[1],j[2])end
if h.votes and o and o.camp then o.camp.pts=o.camp.pts+h.votes end
o=o and o.of
if o then o.appr=X(o.appr+(h.appr or 0),0,100)end
o=A and(A.took or 0)>0 and A or o
if h.susp and o then o.susp=M(100,(o.susp or 0)+h.susp)end
j=h.kid and q.fam and q.fam.kids[i.k or 1]if j then j.bond=X((j.bond or 50)+h.kid,0,100)end
for B,p in ipairs(h.mate and b.pp or{})do if p.mate then p.love=X((p.love or 50)+h.mate,0,100)end end
if h.jail and b.jail then b.jail.left=N(2,b.jail.left*(100-h.jail)//100)end
if u and h.dirt then g=h.dirt+(h.dr and ai(h.dr)or 0);u.d=X(u.d+g,0,100)end
if u and h.rank then u.r=X(u.r+h.rank,1,4)end
if h.up and x and x.r<4 then x.r=x.r+1;i.m=b3(x);bw(x,i.m)end
if h.later then c.fn=_()+h.later+ai(200)end
if h.wait then c.en=_()+h.wait+ai(150)end
local w=h.xs and h.xs[ai(#h.xs)]or h.x
if w then table.insert(F,1,aJ(w,i,l,g))end
ad(h.make and q1('e',i,h.make))
ad(h.met and q1('f',i,h.met))if h.pal then
c.en=_()+300+ai(200)local p=eS(i,35)if p then ad(a.F(d(-9597),aa.name(p)))end
end
w=h.hate and u and zr(u,h.hate)ad(pw and w)ad(h.cl and f and i.lt=='f'and bT(f,h.cl))
return F[1]and table.concat(F,' ')or d(-3595)end
zOo[60]=function(g,i,A,gY)local c,aG,dN,v=md(),g1(g),g=='e',_()
if aG then aG.lt=nil end
local a5=dN and i.lt=='f'and X(E.age()-4+ai(9),17,60)or i.age
local kW=dN and A[2+ai(#A-2)]or({'doc','bar','sea','stage'})[ai(4)]local h={f=i.f,n=i.n,s=i.s,by=a.year()-a5,r=gY or 1,b=v,hist={},used={}}c[g]=h
if dN then h.p,h.h,h.d,h.why,h.nx=kW,A[1],0,A[2],v+150+ai(120)
else h.k,c.fn=kW,v+170+ai(150);bw(h,{'2L+','2L+'})end
local f=eS({f=i.f,n=i.n,s=i.s,age=a5},dN and 15 or A,g,kW)i.lt,i.c=g,f.town
cT(dN and{'2L-','2L-'}or{'2M0','2M0'},f)
return dN and d(-9601)or d(-9602)end
zOo[61]=function(aI,h,i,l,u,x,f)
local b,c=S(),md()local v,hc=_(),a.st.law and a.st.law.cs[1]if aI=='nephew'then i.f,i.n,i.s,i.age,i.lt=false,ai(12),i.s%16+1,X(E.age()-2+ai(6),18,50),nil
elseif aI=='peace'or aI=='kin'then return u and AL(aI=='kin',f)or nil
elseif aI=='ally'then
local a2=c.e
if a2.p=='law'and hc then hc.days,hc.fine=N(3,hc.days//2),hc.fine//2;return G(h.t1)end
if a2.p=='trade'and e8()then c.deal={b.town,130,v+84};return G(h.t2)end
if a2.p=='power'then bh(14);b.hasRec=true;return G(h.t3)end
return aJ(h.t4,i,b6(c6('folk',i),(15*a2.r+ai(20))*R))
elseif aI=='shoot'and u then
if ai(100)<=X(ba({30,3,3,6,3}),20,80)then
if f then cT({'2M8','2M8'},f)end
rr('shot')if ai(100)<=45 then a.Law.open(b.town,'murder',300*R,90,14);return G(h.t1)end
return G(h.t2)end
if ai(100)<=35 then a.Body.kill('luck',h.t3);return d(-9609)end
a.Body.hurt('ribs',h.t5)return G(h.t4)..' '..zr(u,-60)elseif(aI=='jail4'or aI=='jail3')and u then
local uE=aI=='jail4'u.d,u.r,u.away=0,uE and 1 or N(1,u.r-2),v+(uE and 1344 or 1008)
if f then cT(uE and{'2MA','2MA'}or{'2MB','2MB'},f);f.work=0 end
elseif aI=='quiet'and u then u.quiet=v+672
elseif aI=='heir'then c.eh={c.e.p,v+500+ai(900),c.e.s}
elseif aI=='me'then x.me,x.md=(x.me or 0)+l,v+540
elseif aI=='paid'then x.me,x.md=nil,nil
elseif aI=='year'then x.md=v+336
elseif aI=='back'or aI=='come'then
x.st,x.did,c.fn=nil,nil,v+120
if f then
f.rel=aI=='come'and 58 or 40
if aI=='come'then f.town,f.home=b.town,m8(E.town(),'home');T(f,x.k)end
end
elseif aI=='gone'then rs()elseif aI=='near'then eS(i,60)elseif aI=='loan'then
if x.me then return false,d(-9612)end
if f.rel<30 then return false,d(-9613)end
local k=b6(c6('pal',i),({40,120,350,900})[x.r]*R)x.me,x.md=k,v+336
return k
elseif aI=='fav'then
if f.rel<40 then return false,d(-9614)end
if v-(x.fav or-999)<180 then return false,d(-9615)end
local uH,n,g=ak:get(46)[x.k],x.r,x.k
local gi=b.fame and b.fame[b.town]or 0
local an=g=='doc'and b.health>=90 and 3 or g=='bar'and(not hc and 3 or hc.helped and 4)or g=='stage'and gi>=75 and 3
if an then return false,G(uH[an])end
x.fav=v
if g=='doc'then E.fx({health=8+n*5});if n>=3 then b.inj=nil end
elseif g=='bar'then hc.helped,hc.fine,hc.days=1,hc.fine*(9-n)//10,N(1,hc.days*(9-n)//10)elseif g=='sea'then return aJ(uH[2],i,b6(c6('folk',i),12*n*n*(50+ai(100)*10//7)//100*R))else bh(2+n*2)end
return G(uH[2])end
end
zOo[62]=function(i)local f=i.lt and g1(i.lt);return f and f.n==i.n and f.s==i.s and f or i end
end
do
local Dw,E,G,J,M,S,X,_,a,a3,aJ,aa,ai,ak,bw,cK,d,dA,h0=Sim.coldEnv[4911]()
zOo[63]=function(w,i,l)
local hv=G(w)if hv:find('{',1,true)then
local j,o,A=(i.f and 12 or 0)+(i.n or 1),ak:get(75),i.m
A=type(A)=='number'and a.money(A)or G(A)or''hv=hv:gsub('{(%a)}',{n=i.n and aa.name(i)or'',g=o[1][j],v=o[2][j],m=A,s=a.money(l or i.v or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return(hv:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))end
zOo[64]=function(u,i,Q)if not u then return''end
local b,H,F=S(),dA(),{}local v,D,h=H.d,H.o,H.z
local l=u.gain==1 and(i.v or 0)or u.gain and(u.gain[1]+ai(u.gain[2])*100)*40 or 0
local o=u.cost and M(b.cash,u.cost>1 and u.cost*40 or i.v or 0)or u.part and M(b.cash,a3(10,5,3000))or 0
if o>0 then a.pay('hero',u.part and'world'or{b.town,'folk'},o,'dream')end
if l>0 then a.pay(a.st.towns[b.town].folk<l and'world'or{b.town,'folk'},'hero',l,'dream')end
a.Self.apply(u,{as={satiety='food',gain='_',cost='_',part='_',q='_',cash='_',fund='_'},floor=8})F[1]=u.x and aJ(u.x,i,l)o=u.fund and v and u.fund*40
if o then
if o<0 then o=-M(v.fund,-o);if o<0 then a.pay('world',{v.home,'folk'},-o,'dream')end end
v.fund=v.fund+o
if o~=0 then F[#F+1]=(o>0 and'+'or'-')..a.money(math.abs(o))..d(-10628)end
end
o=u.fame
if o then F[#F+1]=d(-10629)..(o>0 and'+'or'')..o..'.'end
o=u.q
if o and Q==1 then
D.q=X(D.q+o,0,100)F[#F+1]=o>0 and d(-10630)or o<0 and d(-10631)or nil
elseif o and Q==2 then
h.q=X(h.q+o,0,100)if o>0 then F[#F+1]=d(-10632)end
elseif o and v then v.q=X(v.q+o,0,100)end
if u.dust and v then v.pr,v.since=M(100,v.pr+u.dust),_()end
D.pr,h.fin=u.pr or D.pr,u.fin or h.fin
if u.kin then
local ab=cK(i,b.town,u.rel,u.kin)if ab then F[#F+1]=a.F(d(-9597),ab)end
end
o=u.finish
if o then
local r=ak:get(42+D.k)local p=D.q+ai(17)-9
local x=p>=80 and 3 or p>=48 and 2 or 1
local bv,bq=({4,18,40})[x],J.natOf(E.town())
D.fin,D.turn=x,nil
for B,c in ipairs(a.st.towns)do
if J.natOf(c)==bq then a.Self.fame(c.id,o==2 and bv//4 or c.id==b.town and bv or bv//2)end
end
D.inc,D.left=(({1,10,35})[x]+h0(r)//8*x)*40,({40,250,700})[x]E.fx({mood=({-8,15,35})[x]})if x>=2 then a.End.mark('opus',{r.t[1],r.t[2]});a.Bio.mile('opus',{r.t[1],r.t[2]})end
bw(4-x,r.t)F[#F+1]=G(r.r[x])..(o==2 and d(-10633)or'')end
return table.concat(F,' ')end
zOo[65]=function(i)return i.n and not Dw[i.key]and i end
zOo[66]=function(i)return G(i.g and ak:get(37).t[i.g]or ak:get(i.key).t)end
zOo[67]=function(i)return aJ(i.g and ak:get(30+i.id)[i.g]or ak:get(i.key).x,i)end
end
do
local BJ,E,G,M,N,R,S,a,a3,aJ,aa,ai,ap,d,d2,dA,dM,dy,eW,jE,lI,oC,y,yc=Sim.coldEnv[4912]()
zOo[68]=function(w,i,O)local l=G(w):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end)
if l:find('{',1,true)then
local ab=i.n and aa.name(i)or''l=l:gsub('{([nvmstc])}',function(g)if g=='n'then return ab elseif g=='s'then return O or''elseif g=='c'then return y.name(E.town())elseif g=='v'then
local k=ab:match('^%S+')or''local h=k:match('^(.*)а$')
if not a.ru then return k elseif h then return h..((h:find('ж$')or h:find('ш$')or h:find('ч$')or h:find('щ$')or h:find('ц$'))and'ей'or'ой')end
h=k:match('^(.*)я$')if h then return h..'ей'end
h=k:match('^(.*)й$')or k:match('^(.*)ь$')return h and h..'ем'or k..'ом'elseif g=='t'then return G(d2('ea_'..(i.e or'net')).t)
elseif i.q then return G(d2('ask')[i.q])end
return tostring(i.m or'')end)l=l:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')end
return(l:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1'))end
zOo[69]=function()local o=a.st.civ;return o and o.of end
zOo[70]=function(D,i)local Y=D.back and jE()return D.p and a3(D.p)or(D.pv or D.put and not dA().lend)and i.v or D.pn and D.pn*R or Y and M(Y.took,N(60*R,S().cash//10*4))end
zOo[71]=function()return a.Law and a.Law.case(a.W.natOf(E.town()))end
zOo[72]=function(w)return(w>0 and'+'or'')..w end
zOo[73]=function(x,i,n)local q,b,H=a.st,S(),dA()local c=E.town()local o=x.g and(x.g[1]+ai(x.g[2]))*R or(i.v or 0)*(x.gv or 0)//10+(x.gp and a3(x.gp)or 0)
if o>0 then
local g=x.src or'folk'a.pay(g~='world'and c[g]>=o and{c.id,g}or'world','hero',o,'echo');n.m,n.s=n.m+o,a.money(o)end
local Y=jE()o=M(b.cash,(x.burn or x.lose)and i.v or not x.put and ap(x,i)or 0)if o>0 then
a.pay('hero',x.back and{Y.c,'gov'}or x.burn and'world'or{c.id,x.to or'folk'},o,'echo');n.m,n.s=n.m-o,a.money(o)
if x.back then Y.took,Y.susp=Y.took-o,N(0,Y.susp-25)end
end
if x.heal then b.ill=nil end
local B,cb=a.Self.apply(x,{as={st='stats',mark='_',cash='_',case='_',raise='_',quit='_',stock='_',cond='_',trust='_'},why='ill'})for B,g in ipairs({'mood','health','energy'})do n[g]=(n[g]or 0)+(cb[g]or 0)end
if x.fame then n.fame=(n.fame or 0)+x.fame end
if x.raise and b.job then
local k=E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)*x.raise//100
b.job.plus=(b.job.plus or 0)+k
n.t[#n.t+1]=(k>=0 and d(-12031)or d(-12032))..a.money(k>=0 and k or-k)..d(-1794)
end
if x.doc then H.doc,H.dd={i.n,i.s,i.f},q.day+336 end
if x.pal and#b.pp<aa.MAX()then
if not i.n then local p=lI();i.n,i.s,i.f=p.n,p.s,p.f end
local ae,d_=0,0
for j=1,#c.plots do
local g,f=y.at(c,j)if g and y.isOpen(c,j)then if ae==0 and g.cap>0 and y.numOf(f)>0 then ae=j elseif d_==0 and g.jobs>0 then d_=j end end
end
b.pp[#b.pp+1]={f=i.f,n=i.n,s=i.s,age=18+ai(30),town=c.id,rel=x.pal,met=q.day,last=q.day,lent=0,home=ae,work=d_}n.t[#n.t+1]=aa.name(i)..d(-12033)end
local aD=yc()if x.case then a.Law.open(c.id,x.case[1],x.case[2]*R,x.case[3],14);n.t[#n.t+1]=d(-12034)end
if aD and x.cut then aD.days,aD.fine=N(3,aD.days*x.cut//100),aD.fine*x.cut//100 end
if x.clear then b.traits.record=nil end
if x.votes and q.civ and q.civ.camp then q.civ.camp.pts=q.civ.camp.pts+x.votes end
if x.susp and Y then Y.susp=M(100,Y.susp+x.susp)end
if x.hard and not a.Body.has('hard')then a.Body.give('hard')end
if x.ec then H.due[#H.due+1]={k=x.ec2 and ai(2)==1 and x.ec2 or x.ec,d=q.day+x.ey*336+ai(650),n=i.n,s=i.s,f=i.f}end
if x.quit and b.job then E.lose(type(x.quit)=='table'and x.quit or{'2y3','2y3'})end
if x.pens then b.pens=N(b.pens or 0,x.pens*R);n.t[#n.t+1]=d(-12036)..a.money(b.pens)end
if x.write or x.rew then
H.w={k=x.write or H.w0 and H.w0.k or'pure',y=a.year()+20}if x.write then n.t[#n.t+1]=G(d2('le_write').w)end
end
if x.put then
local ju=not H.lend
if ju then
a.pay('hero',{c.id,'biz'},i.v,'echo');n.m=n.m-i.v
H.lend={v=i.v,d=q.day+185+ai(280),e=i.k:sub(4)}end
n.t[#n.t+1]=G(d2('put')[ju and 1 or 2])end
if x.mark then a.Press.note('life',{x.mark[1],x.mark[2]},0,n.s or'')end
if x.heist then H.he={k=x.heist,won=0,al=0,keep=100}end
local hM=H.he
if hM then
if x.won then hM.won=hM.won+1 end
if x.al then hM.al=hM.al+1 end
if x.keep then hM.keep=x.keep end
if x.loot then
local k=({7000,11000,17000,32000})[hM.k]*R*(40+20*hM.won)//100*hM.keep//100*x.loot//100
a.pay('world','hero',k,'loot');n.m,n.s=n.m+k,a.money(k)H.he=nil
end
if x.case then H.he=nil end
end
end
zOo[74]=function(x)local hM=dA().he;if x=='?'then return hM and(hM.al>0 and'he_run'or'he_split')end;if x=='#'then return hM and'he_'..({'train','casino','museum','mint'})[hM.k]..'1'end;return x end
zOo[75]=function(D,i)local b,af,x=S(),{D},D
while x.try or x.luck or x.iff do
local g,W=x.iff
if x.try then W=a.Body.try(x.try[1],x.try[2])elseif x.luck then W=ai(100)<=x.luck+E.q(6)*4
elseif g=='case'then W=yc()elseif g=='rec'then W=b.traits and b.traits.record
elseif g=='camp'then W=a.st.civ and a.st.civ.camp
else W=b.job end
x=W and x.ok or x.no
af[#af+1]=x
end
local n={m=0,t={}}local eT
for B,p in ipairs(af)do dM(p,i,n);eT=p.nx and eW(p.nx)or eT end
if eT then local e=i.n and{n=i.n,s=i.s,f=i.f}or lI();e.k=BJ(eT);a.st.scenes[#a.st.scenes+1]={id='echo',a=e}end
local F,qi={},{}for B,p in ipairs(af)do
for B,h in ipairs{p.x or'',p.y or''}do
if h~=''then F[#F+1]=aJ(h,i,n.s);if G(h):find('{s}',1,true)then n.m=0 end end
end
end
for B,l in ipairs(n.t)do F[#F+1]=l end
if n.m~=0 then qi[1]=(n.m>0 and'+'or'-')..a.money(n.m>0 and n.m or-n.m)end
for g,k in('mood настроение health здоровье energy бодрость fame известность'):gmatch('(%a+) (%S+)')do
if n[g]and n[g]~=0 then qi[#qi+1]=(a.ru and k or g)..' '..oC(n[g])end
end
if qi[1]then F[#F+1]='('..table.concat(qi,', ')..')'end
local v=d2(i.k)a.news(i.n and{'{1}.','{1}.'}or{'{1}: {2}.','{1}: {2}.'},0,{v.t[1],v.t[2]},{(D[1][1]:gsub('[{<$].*','…')),(D[1][2]:gsub('[{<$].*','…'))})
return F[1]and table.concat(F,'\n')or d(-3595)end
zOo[76]=function(B,g)local p=g=='o'and a.st.scenes
local v=p and p[1]and d2(p[1].a.k or'')
if not v then return end
local F={}for j=1,#v.o do
F[j]={function(h)return aJ(d2(h.k).o[j][1],h)end,function(h)return dy(d2(h.k).o[j],h)end,can=function(h)local k=ap(d2(h.k).o[j],h)if k and S().cash<k then return a.F(d(-256),a.money(k))end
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
local G,I,U,a,bE=Sim.coldEnv[4923]()
zOo[78]=function(lu)if lu then for B,f in ipairs(a.st.hero.pp)do if f.uid==lu then return f end end end
end
zOo[79]=function(b,i,k)b.chapters=b.chapters or{}b.chapters[i.id]={day=a.st.day,result=k,town=i.town}b.arc=nil
b.nextArc=a.st.day+336+a.hash(a.st.seed,a.st.day,i.id)%337
end
zOo[80]=function(i,i6)local u=I.list:get(i.id)local sF=i6==2
return{s={sF and 5 or u[4],sF and 11 or 7},sk=sF and'talk'or u[2],g=u[3],p=bE(i.uid),dom=sF and'social'or'work',d=5+i.stage*3-i.score*4+(i.route==i6 and-3 or 0)}
end
zOo[81]=function(i,u,k)local b,c=a.st.hero,a.st.towns[i.town]local g,mB=u[1],({1,0,-1})[k]a.Rep.add(u[3],mB*8,true);a.Self.fame(c.id,mB*5)a.Mind.change(b,-mB*10)if i.plot then
local f=c.plots[i.plot]c.plots[i.plot]=G.setCond(f,a.clamp(G.condOf(f)+mB*2,1,10));G.touch(c)
end
if g=='kids'or g=='family'then
for B,fb in ipairs(a.st.fam.kids)do
if not fb.away then
fb.bond=a.clamp(fb.bond+mB*10,0,100)if k==1 and g=='kids'then fb.lv=math.min(60,(fb.lv or 5)+3)end
end
end
elseif g=='enemy'then
local f=bE(i.uid)if f then
a.Memory.remember(f,k==1 and'kept'or k==2 and'refuse'or'wronged')f.rel=a.clamp(f.rel+mB*20,0,100)if k==1 then a.Memory.feel(f).rs=0 end
end
elseif g=='pupil'and k==1 then
local f=a.Memory.meet(c,18)if f then a.Memory.remember(f,'taught');f.rel=60 end
U.cnt('taught')
elseif g=='fever'and k==3 then a.Hero.fx({health=-math.min(6,math.max(0,b.health-1))})elseif g=='charge'then a.Rep.add('workers',mB*6,true)elseif g=='graft'and k==1 then a.pay({c.id,'biz'},{c.id,'gov'},math.min(500,math.max(0,c.biz)),'town')elseif k==1 and(g=='bank'or g=='estate'or g=='firm')then
local gp=g=='estate'and'folk'or'biz'local O=math.max(0,math.min(c[gp],a.px(350)))a.pay({c.id,gp},'hero',O,'bonus')return' +'..a.money(O)end
return''end
end
Sim.ov=zOo error('',0)
