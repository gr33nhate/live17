local zOo={}
do
local AY,E,G,Gn,L,N,Q,T,V,W,_,a,aM,aO,ag,c5,cO,cP,cQ,d,dP,dy,f7,fP,fU,fc,g6,gC,gI,gb,gh,iI,iM,ll,n_,op,pm,q8,rH,rM,s,s9,tH,tK,u3,u_,w,wV,wn,xl,yt,z7=Sim.coldEnv[6685]()
zOo[1]=function()return{'0rU','0rU'},{'0rV','0rV'},{
{{'0rW','0rW'},{love=14,mood=22,stress=-8},{'0rX','0rX'}},{{'0rY','0rY'},{love=10,energy=-12,craft={4,4}},{'0rZ','0rZ'}},
{{'0ra','0ra'},{love=12,stress=-6},{'0rb','0rb'}}},ll end
zOo[2]=function(v)return{function(i)fU.f,fU.n=i.f,s9(i.f,i.i+v);return c5(fU)end,function(c,i)
local f=pm(i.f,0,s9(i.f,i.i+v))E.fx({mood=25})local p=fP()if p then p.love=V(p.love+10,0,100)end
return d(-3430)..iM(f)..d(-3431)
end}end
zOo[3]=function()return{'0re','0re'},{'0rf','0rf'},
{wn(0),wn(3)},{quiet=true}end
zOo[4]=function()return{'0rg','0rg'},{'0rh','0rh'},{
{{'0ri','0ri'},function(c,i)local n=aO({'0rj','0rj'},i)
pm(i.f,i.m,i.nm,true);E.fx({mood=18})return n
end,cost=25*Q,gov=true},{{'0rk','0rk'},{stress=5},{'0rl','0rl'}}},{quiet=true}end
zOo[5]=function()return{'0rm','0rm'},{'0rn','0rn'},{
{{'0ro','0ro'},{bond=8,mood=12},{'0rp','0rp'}},{{'0rq','0rq'},{bond=5,mood=12},{'0rr','0rr'}}},gb end
zOo[6]=function()return{'0rs','0rs'},{'0rt','0rt'},{
{{'0ru','0ru'},{bond=8,energy=-14},{'0rv','0rv'},cost=10*Q,gov=true},{{'0rw','0rw'},{bond=8,stress=6},{'0rx','0rx'},cost=25,shown=true,can=yt},
{{'0ry','0ry'},{energy=-30,stress=14,bond=10},{'0rz','0rz'}}},gb end
zOo[7]=function()return{'0r+','0r+'},{'0r-','0r-'},{
{{'0s0','0s0'},{bond=10,energy=-8,kidedu=1},{'0s1','0s1'}},{{'0s2','0s2'},{bond=9,mood=8},{'0s3','0s3'}},
{{'0s4','0s4'},{bond=-5},{'0s5','0s5'}}},gb end
zOo[8]=function()return{'00m','00m'},{'0s6','0s6'},{
{{'0s7','0s7'},{cash=-8,bond=6,kidedu=2},{'0s8','0s8'}},
{{'0s9','0s9'},{energy=-16,bond=12,kidedu=2},{'0sA','0sA'}},{{'0sB','0sB'},{bond=-4,cash=4},{'0sC','0sC'}}},gb end
zOo[9]=function()return{'0sD','0sD'},{'0sE','0sE'},{
{{'0sF','0sF'},{bond=14,mood=10,cash=-3},{'0sG','0sG'}},{{'0sH','0sH'},{bond=2,energy=-5},{'0sI','0sI'}},
{{'0sJ','0sJ'},{bond=-14,stress=3},{'0sK','0sK'}}},gb end
zOo[10]=function()return{'0sL','0sL'},{'0sM','0sM'},{
{{'0sN','0sN'},{bond=12,energy=-14,fame=1},{'0sO','0sO'}},{{'0sP','0sP'},{cash=-4,bond=6},{'0sQ','0sQ'}},
{{'0sR','0sR'},{bond=-10,stress=4},{'0sS','0sS'}}},gb end
zOo[11]=function()return{'0sT','0sT'},{'0sU','0sU'},{
{{'0sV','0sV'},{bond=10,mood=8},{'0sW','0sW'}},{{'0sX','0sX'},{bond=4},{'0sY','0sY'}},
{{'0sZ','0sZ'},{bond=-12,craft={4,1}},{'0sa','0sa'}}},gb end
zOo[12]=function()return{'0sb','0sb'},{'0sc','0sc'},{
{{'0sd','0sd'},{cash=-45,bond=10,kidedu=3},{'0se','0se'}},{{'0sf','0sf'},function(c,i,e4)
local f=gh(i)if f then f.lv=N(f.lv or 0,12,c.skill//2)end
dP({bond=12,energy=-8},i,e4)end,{'0sg','0sg'}},{{'0sh','0sh'},{bond=8},{'0si','0si'}}},gb end
zOo[13]=function(k,an)return function(c,i,e4)local f=gh(i)a.pay('hero','world',k,'family')if f then f.cash=(f.cash or 0)+k end
dP(an,i,e4)end
end
zOo[14]=function()return{'0sj','0sj'},{'0sk','0sk'},{
{{'0sl','0sl'},z7(30*Q,{bond=14,away=1,mood=-4}),{'0sm','0sm'},can=function()return dy(30*Q)end},
{{'0sn','0sn'},{bond=8,away=1,mood=-6},{'0so','0so'}},{{'0sp','0sp'},{bond=-2,mood=4},{'0sq','0sq'}}},gb end
zOo[15]=function()return{'0sr','0sr'},{'0ss','0ss'},{
{{'0st','0st'},{bond=8,stress=-8},{'0su','0su'}},{{'0sv','0sv'},z7(10*Q,{bond=7}),{'0sw','0sw'},can=function()return dy(10*Q)end},
{{'0sx','0sx'},{bond=10,mood=14,energy=-5},{'0sy','0sy'}}},gb end
zOo[16]=function(k)return function(c,i,e4)
local f=gh(i)local aQ=f and L(f.cash or 0,k)or 0
if aQ>0 then f.cash=f.cash-aQ end
a.pay('world','hero',k,'family')end
end
zOo[17]=function()return{'0sz','0sz'},{'0s+','0s+'},{
{{'0s-','0s-'},xl(24*Q),{'0t0','0t0'},{bond=4,mood=8}},{{'0t1','0t1'},xl(4*Q),{'0t2','0t2'},{bond=9,mood=10}}},gb end
zOo[18]=function()return{'0t3','0t3'},{'0t4','0t4'},{
{{'0t5','0t5'},function(c,i)gC(i,92);E.fx({mood=4})end,{'0t6','0t6'},cost=20*Q,gov=true},
{{'0t7','0t7'},function(c,i)gC(i,80)end,{'0t8','0t8'},cost=25,shown=true,can=yt},{{'0t9','0t9'},function(c,i)gC(i,55);E.fx({mood=-5})end,{'0tA','0tA'}}},rM end
zOo[19]=function()return{'0tB','0tB'},{'0tC','0tC'},{
{{'0tD','0tD'},{rations=2,mood=14,stress=-8},{'0tE','0tE'}},{{'0tF','0tF'},{rations=2,cash=-8,mood=16,stress=-10},{'0tG','0tG'}}},rM end
zOo[20]=function()return{'0tH','0tH'},{'0tI','0tI'},{
{{'0tJ','0tJ'},{cash=-12,mood=10},{'0tK','0tK'}},{{'0tL','0tL'},{energy=-5,stress=3},{'0tM','0tM'}}},rM end
zOo[21]=function()return{'0tN','0tN'},{'0tO','0tO'},{
{{'0tP','0tP'},{cash=-10,stress=6,mood=-14,energy=-10},{'0tQ','0tQ'}},
{{'0tR','0tR'},{mood=-16,stress=4},{'0tS','0tS'}}},{quiet=true}end
zOo[22]=function()return{'0tT','0tT'},{'0tU','0tU'},{
{{'0tV','0tV'},{},{'0tW','0tW'}},{{'0tX','0tX'},function(c,i)local ac=c.home
if not(ac and ac.own and ac.town==i.c)then return d(-3554)end
local n=T.by.sell_home.run(c,a.st.towns[ac.town])E.fx({mood=-8})return n..' '..d(-3555)
end}},{quiet=true}end
zOo[23]=function()return{'0ta','0ta'},{'0tb','0tb'},{
{{'0tc','0tc'},function(c,i)if f7(5,30)then cP(i,10);gI(gh(i),2);return{'0td','0td'}end
cP(i,-8);return{'0te','0te'}end},{{'0tf','0tf'},function(c,i)cP(i,3);gI(gh(i),5);return{'0tg','0tg'}end,cost=cQ},
{{'0th','0th'},function(c,i)cP(i,-6);return{'0ti','0ti'}end,{mood=-6}}},gb end
zOo[24]=function()return{'0tj','0tj'},{'0tk','0tk'},{
{{'0tl','0tl'},function(c,i)local f=gh(i);f.sch=nil;cP(i,18);return{'0tm','0tm'}end,{mood=12}},
{{'0tn','0tn'},function(c,i)cP(i,-5);gI(gh(i),2);return{'0to','0to'}end,{stress=6}}},gb end
zOo[25]=function()return{'0tp','0tp'},{'0tq','0tq'},{
{{'0tr','0tr'},function(c,i)local f=cO(gh(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gI(f,B);gI(f,B)return{'0ts','0ts'}
end,cost=cQ},{{'0tt','0tt'},function(c,i)local f=cO(gh(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gI(f,B);cP(i,6)return{'0tu','0tu'}
end,{energy=-16}},{{'0tv','0tv'},function(c,i)cP(i,3);return{'0tw','0tw'}end}},gb end
zOo[26]=function()return{'0tx','0tx'},{'0ty','0ty'},{
{{'0tz','0tz'},function(c,i)cP(i,12);gI(gh(i),1);return{'0t+','0t+'}end,{mood=10}},
{{'0t-','0t-'},function(c,i)cP(i,-6);gI(gh(i),5);return{'0u0','0u0'}end,{fame=3}}},gb end
zOo[27]=function()return{'0u1','0u1'},{'0u2','0u2'},{
{{'0u3','0u3'},function(c,i)gI(gh(i),4);cP(i,4);return{'0u4','0u4'}end},
{{'0u5','0u5'},function(c,i)cP(i,8);return{'0u6','0u6'}end,{mood=8}}},gb end
zOo[28]=function()return{'0u7','0u7'},{'0u8','0u8'},{
{{'0u9','0u9'},{'0uA','0uA'},{stress=-10,energy=10}},{{'0uB','0uB'},{'0uC','0uC'},{mood=6}}},{quiet=true}end
zOo[29]=function()return{'0uD','0uD'},{'0uE','0uE'},{
{{'0uF','0uF'},{'0uG','0uG'},{mood=14}},{{'0uH','0uH'},{'0uI','0uI'},{mood=6}}},{quiet=true}end
zOo[30]=function()local x=a.st.fam
if not x or W().dead then return end
for C,f in ipairs(x.kids)do
cO(f)local i=fc(f)if i>=6 and i<=18 and not f.away then
local function v(k,B)if a.rnd(100)<=k then gI(f,B)end end
if f.sch==2 then v(48,4);v(40,5)elseif f.sch==3 then v(45,4);v(45,2);f.bond=N(0,f.bond-4)elseif(f.edu or 1)>=2 then v(22,4)end
if f.tut then v(60,4)end
if f.bond>=70 then v(18,a.rnd(6))end
end
if f.sch and i>17 then f.sch=nil end
if f.tut and i>18 then f.tut=nil end
end
end
zOo[31]=function()local q=a.st
for C,g in ipairs(q.hero.pp)do
if g.sick and g.kin then g.age=250 end
if g.mate and g.mate>=2 and g.work==0 then g.work=u_(q.towns[g.town],g.n+q.day)end
end
return u3()end
zOo[32]=function()local q=a.st
local l=a.hash(q.seed,q.hero.dead and q.hero.dead.day or q.day,71)local v={f=l%2==0,n=l//2%12+1,age=18+l//24%12,st={}}for B=1,6 do v.st[B]=2+a.hash(l,B,9)%5 end
return v
end
zOo[33]=function(ah,ea)local n=ah:match('%S+$')or''
if a.ru then
local aI=n:gsub('а$','')if aI:match('ов$')or aI:match('ев$')or aI:match('ёв$')or aI:match('ин$')then n=ea and aI..'а'or aI end
local v4=n:match('^(.*)ский$')or n:match('^(.*)ская$')if v4 then n=v4..(ea and'ская'or'ский')end
end
return n
end
zOo[34]=function(j)local q,ax,x=a.st,a.st.hero,ag()if not ax.dead then return false end
local p=fP()local f=type(j)=='number'and x.kids[j]or nil
local bx=j=='far'and wV()or nil
if not(f or bx or j=='sp'and p)then return false end
local km,fe=a.Household.share(j)
local dq=0
if f then cO(f);dq=N(0,16-fc(f));q.day=q.day+dq*336 end
local aw=f or bx or p
local bg=f and fc(f)or aw.age
local ea=aw.f and true or false
local ac=ax.home
if ac and not w.isOpen(q.towns[ac.town],ac.plot)then ac=nil end
if ac and ac.kin then ac={town=ac.town,plot=ac.plot,rent=true,owe=0}end
local aN=ac and ac.town or ax.town
local c={town=aN,age0=bg,day0=q.day,cash=ax.cash,bank=ax.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=ax.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=ax.seen or{},shifts=0,hurt={},
sex=ea and 2 or 1,n=aw.n,s=ax.s or ax.fam or 1,fam=ax.fam,traits={},home=ac,born=aN,things=ax.things,fame=ax.fame}c.seen[aN]=true
if ax.name then fU.f,fU.n=ea,aw.n;c.name=c5(fU)..' '..Gn(ax.name,ea)end
local oL={}if f then
c.look,c.stats=op(f),f.st
c.edu=V((f.edu or 1)-1,0,3)c.skill=V((f.lv or 5)+N(0,bg-18)*2,5,60)if p and p.mate>=2 and p.age+dq<80 then
p.age,p.kin,p.rel,p.last=p.age+dq,p.f and 1 or 2,80,q.day
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
c.pp[1]=p
end
for B,D in ipairs(x.kids)do
if B~=j then
local g={f=D.f,n=D.n,s=c.s,age=fc(D),town=aN,rel=V(40+D.bond//3,40,80),met=q.day,lent=0,home=ac and ac.plot or 0,work=0,look=op(D)}g.sibling=true
g.contest=ax.testament and(ax.testament[B]or 0)<(ax.testament[j]or 0)or nil
c.pp[#c.pp+1]=g
if g.age>=16 then oL[#oL+1]=g end
end
end
elseif bx then
c.look,c.stats=a.Face.random(c.sex,bx.n*131+bx.age),bx.st
c.skill=10+(bg-18)*2
else
c.look,c.stats,c.s=tH(p),tK(p),p.s or c.s
c.name=nil
c.skill=V(10+(bg-18),10,50)
for C,g in ipairs(ax.pp)do if g~=p and not g.kin then g.rel=N(10,g.rel*8//10);c.pp[#c.pp+1]=g end end
end
a.Legacy.bequeath(ax,c,dq)a.Archive.inherit(ax,c)q.mil=nil
for C,g in ipairs(c.pp)do g.course,g.grad,g.lessons,g.discuss=nil,nil,nil,nil end
c.accounts,c.booksFrom={},q.day
q.hero=c
a.Bio.init(q)if c.health>E.top()then c.health=E.top()end
local w3=f and 20 or bx and 50 or 10
a.pay('hero',{aN,'gov'},c.cash//100*w3,'estate')a.pay('bank',{aN,'gov'},c.bank//100*w3,'estate')a.Household.split(c,aN,km,fe)
if f and(f.cash or 0)>0 then a.pay('world','hero',f.cash,'estate')end
q.fam={kids=j=='sp'and x.kids or{},gap=q.day+30,gen=x.gen+(j=='sp'and 0 or 1)}q.scenes={}a.news({'0uL','0uL'},0,bg)
if dq>0 then a.news({'0uM','0uM'},0,dq)end
if a.Story then a.Story.start('legacy',aN)end
if j=='sp'then aM('kn_widow',{})elseif bx then aM('kn_far',{})end
if a.Map then a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
a.fire('begin')a.Pulse.inherit(ax,c,f,bx,oL)a.save()s.home('hero')return true
end
zOo[35]=function(f)if f.sch and fc(f)<=17 and not f.away then return f.sch==2 and d(-3613)or d(-3614)end
return G((f.away or fc(f)>=18)and rH[f.edu or 1]or AY[f.edu or 1])end
zOo[36]=function(t,h,m,r,y)t:rect(h,m,r,12)y=(r-4)*V(y,0,100)//100
if y>0 then s.fill(h+2,m+2,y,8)end
end
zOo[37]=function(o)return a.money(o)..d(-818)end
zOo[38]=function(e,c,x,p)local q=a.st
local bo=p.town==c.town
local bx=not bo and _.name(p)..d(-3616)..w.name(q.towns[p.town])..'.'e[#e+1]={'b',d(-3617),function()a.pay('hero',{c.town,'biz'},3*Q,'family')
q.min=q.min+120
p.eve,p.seen,p.last=q.day,q.day,q.day
p.love=V(p.love+5,0,100)E.fx({mood=13})a.note(d(-3618))end,a.span(120)..' · '..a.money(3*Q),bx or p.eve==q.day and d(-3619)or q8(120)or dy(3*Q)or nil}
local b=E.town()e[#e+1]={'b',bo and d(-3620)or d(-3621),function()a.pay('hero',{c.town,'biz'},8*Q,'family')p.gift,p.seen=q.day,q.day
p.love=V(p.love+8,0,100)a.note(d(-3622))
end,a.money(8*Q),(p.gift or-9)>q.day-7 and d(-3623)or not(w.has(b,'goods')or w.has(b,'food'))and d(-461)or dy(8*Q)or nil}
if p.mate==1 then
e[#e+1]={'b',d(-3624),function()p.mate,p.love,p.home=2,V(p.love+6,0,100),c.home.plot
a.news({'0uf','0uf'},0,_.pairs(p))end,nil,not(bo and iI())and d(-3626)or p.love<60 and d(-3627)or nil}
else
if not bo and iI()then
e[#e+1]={'b',d(-3628),function()a.pay('hero',{c.town,'biz'},15*Q,'family')p.town,p.home,p.work=c.town,c.home.plot,u_(b,p.n+q.day)p.love,p.seen=p.love-5,q.day
a.news({'0uj','0uj'},0,w.pair(b))
end,a.money(15*Q),p.love<50 and d(-3630)or dy(15*Q)or nil}end
if p.f~=(c.sex==2)then
e[#e+1]={'b',x.due and d(-3631)or x.want and d(-3632)or d(-3633),function()
if x.due then a.note(d(-3634)..N(1,(x.due-q.day)//7))else x.want=not x.want or nil end
end}end
end
e[#e+1]={'b',d(-3635),function()s.ask(d(-3636),d(-3637),d(-3635),function()g6({'0us','0us'})end)end}
end
zOo[39]=function()local e=n_()if a.st and a.st.hero and a.st.hero.dead then
table.insert(e,#e,{'b',d(-3704),s.link('heir')})end
return e
end
end
do
local a,jB,kw,m2,mi,nH,sA,sH,su,uM,uP,w8,wI,xJ,yo,zZz=Sim.coldEnv[6686]()
zOo[40]=function(n)local k=m2(n)if not k then return end
local sU,K=n:match('()\n!(%d+)\n#%d+$')local eI=(sU or n:find('\n#%d+$')or#n+1)-1
if K and su(n,k,3,eI)~=tonumber(K)then return end
local q=a.parse(n,3,eI)local c=type(q)=='table'and q.hero
if type(c)~='table'or q.v~=3 or type(q.towns)~='table'or not q.towns[c.town]or type(q.roads)~='table'or type(q.day)~='number'or type(q.y0)~='number'
or type(c.pp)~='table'or type(c.cash)~='number'or type(q.land)~='string'then return end
if not a.W.sizeOf(q.sz or 3)or type(q.seed)~='number'or type(q.rng)~='number'or type(q.min)~='number'or type(q.world)~='number'or type(c.did)~='table'or type(c.age0)~='number'or type(c.day0)~='number'
or type(c.health)~='number'or type(c.bank)~='number'then return end
for z,b in ipairs(q.towns)do
if b.id~=z or type(b.cells)~='table'or type(b.plots)~='table'then return end
end
for C,bs in ipairs(q.roads)do
if not q.towns[bs[1]]or not q.towns[bs[2]]then return end
end
for C,pW in ipairs(q.diary or{})do if type(pW)~='table'then return end end
a.fire('decode',q)return q,eI
end
zOo[41]=function(n,g6)local aa,q,fi=pcall(sH,n)if not aa and a.short(q)then
a.relief()aa,q,fi=pcall(sH,n)end
if not aa and a.short(q)and g6 and a.st and not a.saveError and zZz.lK3==yo()then
a.st,a.W.own,a.W.graph,a.W.riv,a.W.nets,a.Town.cache,a.U.hits=nil,nil,nil,nil,nil,{},{}a.fire('drop')a.relief()aa,q,fi=pcall(sH,n)
if not aa then a.U.home('start')end
end
return aa,q,fi
end
zOo[42]=function(bH)a.saveError=true
a.note(a.L('Не удалось сохранить игру. Проверьте свободное место и повторите.','Save failed. Check free space and try again.'))if a.Log then a.Log.err('save',bH or'write failed')end
return false
end
zOo[43]=function(q)a.fire('load',q)if q.build~=a.ver then q.news={}end
a.W.size(q.sz)a.st,a.W.own,a.W.graph,a.Town.cache=q,nil,nil,{}a.W.riv,a.W.nets=nil,nil
if a.Map then a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
if a.TownArt then a.TownArt.forget()end
a.W.reach(-1)a.saveError,a.recovered=nil,nil
return true
end
zOo[44]=function(n)if not(ctx and ctx.storage)then return false end
local aa,q,eI=uM(n,true)if not aa or not q then return false end
if not wI(n:sub(3,eI))then return w8()end
xJ(q)uP()return true
end
zOo[45]=function()if not(ctx and ctx.storage)then return false end
local i,x,e,t=sA()e=e and true
for j=1,2 do
if i==true then i=jB(x)end
if i then
local aa,q=uM(i,true)if not aa and a.short(q)then
a.noRoom=a.L('Не хватило памяти, чтобы открыть сохранение. Закройте игру и откройте снова.','Not enough memory to open the save. Close the game and open it again.')
if a.Log then a.Log.err('load',q)end
return false
end
if aa and q then
zZz.jU2=x
xJ(q)uP()if j==2 then
a.recovered=a.L('Загружена резервная копия.','Loaded the backup save.')a.note(a.recovered)end
return true
end
if a.Log then a.Log.err('load','invalid '..x)end
end
i,x=e,t
end
return false
end
zOo[46]=function()if ctx and ctx.storage then
for C,ah in ipairs({kw,mi,nH})do pcall(ctx.storage.remove,ctx.storage,ah)end
end
zZz.oK1,zZz.jU2,zZz.hw0=nil,nil,false
a.fire('forgot')end
end
do
local Aq,Ct,E,F1,J,L,N,T,V,a,aQ,af,ah,am,az,bR,be,cQ,cU,cn,ct,d,d3,eK,eP,fA,fO,fk,ft,gj,gw,hm,hq,hy,i7,iI,jL,jz,k9,kP,ko,lT,lf,mD,oH,p2,s,tg,w=Sim.coldEnv[6687]()
zOo[47]=function(z)
local n=ko(z)if n and aQ(z)==0 then
local c6=true
for f in pairs(i7())do if hm(f)and ko(f)==n then c6=false end end
if c6 then return end
end
local C,C,C,C,C,C,r,y=hy(z)local fp,P=fA()local eo,k0=eK()if fp+r>eo then return d(-3946)end
if P+y>k0 then return d(-3947)end
end
zOo[48]=function(z,dN)local e,t=i7(),cU()local k=aQ(z)e[z]=k+1
if k==0 then
local C,C,C,C,C,C,C,C,f0=hy(z)if f0>0 then t.w[z]=dN or f0 end
if z==4 then a.st.hero.dress=100 end
end
end
zOo[49]=function(z)local e,t=i7(),cU()local k=aQ(z)if k<=0 then return false end
local C,C,C,C,C,C,C,C,f0=hy(z)e[z]=k>1 and k-1 or nil
t.w[z]=k>1 and f0>0 and f0 or nil
if k==1 then t.off[z]=nil end
return true
end
zOo[50]=function(b,z)local C,C,C,C,C,g=hy(z);return N(1,g*(30+a.hash(z+b.id,gj())%20)//100)end
zOo[51]=function(b,z)local c,t=a.st.hero,cU()local aj=ct()if aj then return aj end
local g=Aq(b,z)if c.cash<g then return d(-3950)end
if aQ(z)>0 then return d(-3957)end
local ac=kP(z,'H')and iI(b)if not ac and fO(z)then return d(-3958)end
local C7=a.hash(z*3+b.id,gj()+1)%100<22
a.pay('hero',{b.id,'folk'},g,'goods')t.used[b.id*100+z]=true
if C7 then return d(-3959)end
if ac then t.loc[b.id*100+z]=(t.loc[b.id*100+z]or 0)+1;return d(-3953)end
local C,C,C,C,C,C,C,C,f0=hy(z)bR(z,N(4,f0//2))return d(-3960)end
zOo[52]=function(z)local c,b=a.st.hero,E.town()
if aQ(z)<=0 then return end
local u=jL:get(z)local au=a.T(u[1])..'. 'if z==2 then
local yh=T.by.medicine
local aj=yh.test(c)if aj then return aj end
d3(z)return yh.run(c)end
if not kP(z,'n')then return end
local an=u.fx or{}if an.food and c.food>=96 and not an.mood then return d(-3961)end
d3(z)if u.lottery then
local l=a.rnd(1000)local f8=(l<=2 and 250 or l<=12 and 40 or l<=50 and 10 or l<=143 and 3 or 0)*40
if f8==0 then E.fx({mood=-1});return au..az(12+a.rnd(3))end
a.pay('world','hero',f8,'lottery')E.fx({mood=f8>=400 and 12 or 5})return au..a.money(f8)..d(-3962)
end
eP.fx(an,b)au=au..a.T(u[2])..'.'if u.risk and a.rnd(100)<=u.risk[1]then eP.fx(u.risk[2],b);au=au..' '..a.T(u.risk[3])end
local fy=u.kids and a.st.fam and a.st.fam.kids
if fy and fy[1]then
for C,f in ipairs(fy)do if f.bond then f.bond=V(f.bond+u.kids,0,100)end end
au=au..d(-3963)end
if u.guide then
local bx,i,e=J.reach(c.town)for z,v in pairs(bx)do
if z~=c.town and not c.seen[z]then
if not i or v<bx[i]then i,e=z,i elseif not e or v<bx[e]then e=z end
end
end
for f=1,2 do
local o=a.st.towns[f==1 and i or e or 0]
if o then
local C,gn=w.rooms(o,c.home)local n=a.F(d(-3964),w.name(o),a.money(E.pay(o,1)),gn and a.money(gn)or d(-3965))be({'0z+','0z+'},n)
au=au..(f==1 and d(-3967)or'; ')..n
end
end
end
return au
end
zOo[53]=function(z)local t,n=cU(),ko(z)if not n or aQ(z)<=0 then return end
if hm(z)then
t.off[z]=true
local fp,P=fA()local eo,k0=eK()if fp>eo or P>k0 then t.off[z]=nil;return d(-3968)end
else
t.off[z]=nil
for f in pairs(i7())do if f~=z and ko(f)==n then t.off[f]=true end end
if z==4 then a.st.hero.dress=100 end
end
end
zOo[54]=function(c,b,j,h)local F=F1(c,b,j,h)local S=c.job
if S and S.tier==1 and hm(3)then c.energy=L(100,c.energy+4)end
if S and aQ(5)>0 and c.shifts%12==0 and c.skill<af.tier[S.tier].top then c.skill=c.skill+1 end
if aQ(6)>0 and c.shifts%3==0 then local t=cU();if t.mech<45 then t.mech=t.mech+1 end end
return F
end
zOo[55]=function(y)return N(160,gw:get(y.m).cost*45//1000//((iI(E.town())and a.House and a.House.has('garage'))and 2 or 1))end
zOo[56]=function(y)return N(120,gw:get(y.m).cost*(100+55*y.c)//1000)end
zOo[57]=function(z,eD,bN)
if a.Games and a.Games[z]then return a.Games[z](eD,bN)end
bN(V(10+cU().mech+E.q(3)*8+E.q(4)*4+a.rnd(50),0,100))end
zOo[58]=function(bt)return bt<30 and 0 or bt<55 and 1 or bt<80 and 2 or 3 end
zOo[59]=function(k)local q=a.st;q.min=L(a.DAY,q.min+k)end
zOo[60]=function(b,D)local c,t=a.st.hero,cU()if c.cash<D.price then return a.F(d(-3974),a.money(D.price-c.cash))end
if#t.cars>=4 then return d(-3975)end
a.pay('hero',{b.id,D.new and'biz'or'folk'},D.price,'vehicle')t.cs[b.id*100+D.m]=2
t.cars[#t.cars+1]={m=D.m,c=D.cond,t=b.id,w=0}
t.car=#t.cars
be({'0+8','0+8'},a.T(gw:get(D.m)[1])..', '..a.money(D.price))if D.said>D.cond then return a.F(d(-3977),D.said,D.cond)end
end
zOo[61]=function(j)local t,b=cU(),E.town()local y=t.cars[j]if not y or y.t~=b.id then return end
local b0=lf(y)local aw=b.biz>=b0 and'biz'or b.folk>=b0 and'folk'if not aw then return d(-3978)end
a.pay({b.id,aw},'hero',b0,'vehicle')table.remove(t.cars,j)t.car=t.cars[1]and 1 or nil
return a.F(d(-658),a.money(b0))end
zOo[62]=function(y)local c,b=a.st.hero,E.town()local k=p2(y)if y.c>=9 then return d(-1525)end
if c.cash<k then return a.F(d(-3979),a.money(k))end
a.pay('hero',{b.id,'biz'},k,'repair')y.c=L(10,y.c+4)return d(-3980)end
zOo[63]=function(y)
local q,c,t=a.st,a.st.hero,cU()if y.c>=9 then return d(-1525)end
if t.fix==q.day then return d(-3981)end
if c.energy<22 then return d(-3982)end
if q.min+120>a.DAY then return d(-466)end
t.fix=q.day
lT(120)c.energy=c.energy-12
fk(gw:get(y.m).k=='car'and a.rnd(3)>1 and'motor'or'wheel',{id='fix_home',lv=t.mech},function(bt)local k=ft(bt)
y.c=V(y.c+({-1,2,4,6})[k+1],1,10)t.mech=L(100,t.mech+k)a.note(k==0 and d(-3983)or a.F(d(-3984),k,y.c))
end)end
zOo[64]=function(o)if not o then local y=mD();o=y and gw:get(y.m)end
if not o then return end
local c4,c=a.BodyParts,a.st.hero
if o.k=='car'then return c4.able(c,'drive')end
if o.k=='cart'and o.kg<=10 then return c4.able(c,'cycle')end
return c4.able(c,'see')
end
zOo[65]=function(bs)local t,y=cU(),mD()if not y then return end
local o=gw:get(y.m)if eP.unable(o)then return end
if o.k=='boat'and bs then
for f=1,2 do local p=a.st.towns[bs[f]];if w.count(p,'fishery')+w.count(p,'port')==0 and J.around(p,'w')==0 then return end end
end
return{id='own',name=o[1],per=o.per,add=10,fare=o.fare,tire=o.tire,own=t.car}end
zOo[66]=function(e,bs,at,aU,ad)local A=eP.ride(bs)if not A then return end
local aG,dd=J.leg(bs,A)if a.Road and gw:get(mD().m).k~='boat'then
table.insert(e,ad or#e+1,{'b',aU..a.T(A.name),function()a.Road.start('ride',at)end,a.span(aG)})
return
end
local i,h=T.by.go,{to=at,mode=A}table.insert(e,ad or#e+1,{'b',aU..a.T(A.name),function()local aa=T.run(i,nil,h)if a.st.hero.dead then a.forget();s.home('dead')elseif aa then
local o=E.town().cells[1]if a.Map then a.Map.pin,a.Map.center=o,o end
s.home('map')end
end,a.span(aG)..(dd>0 and' · '..a.money(dd)or''),T.can(i,nil,h)})end
zOo[67]=function()local y=mD();return y and p2(y)end
zOo[68]=function(c,b,j,h)local C9=c.energy
local F=tg(c,b,j,h)local A=h.mode
if A.id=='foot'and aQ(28)>0 then c.energy=c.energy+(C9-c.energy)*15//100 end
local y=A.own and cU().cars[A.own]if y then
y.t,y.w=c.town,y.w+1
local o=gw:get(y.m)local wy=o.brk==0 and o.k=='cart'if a.rnd(100)<=(wy and 12-y.c or o.brk*(13-y.c)//10)then am.push('th_break',{s=a.rnd(wy and 2 or 4),p=p2(y)})end
end
return F
end
zOo[69]=function(i)return az(8+i.s)..(i.tried and' '..d(-3986)or'')end
zOo[70]=function(i)return i.s<=2 and d(-3987)or d(-3988)end
zOo[71]=function(i)local t=cU()fk(i.s<=2 and'wheel'or'motor',{id='fix_way',lv=t.mech},function(bt)local k=ft(bt)local au
if k==0 and i.s>2 and d3(9)then k=1;au=d(-3989)end
local aG=({40,35,25,15})[k+1]lT(aG)E.fx({energy=-5})if k>0 then
t.mech=L(100,t.mech+k)au=(au or'')..a.F(d(-3990),k,aG)else
au=d(-3991)
am.push('th_break',{s=i.s,p=i.p,tried=true})end
local u=a.st.scenes and a.st.scenes[1]if u and u.id=='th_break'then u.out=au else a.note(au)end
end)return false
end
zOo[72]=function(i)if i.tried then return d(-3986)end end
zOo[73]=function(i)a.pay('hero',{a.st.hero.town,'biz'},i.p,'repair')lT(50)return d(-3993)
end
zOo[74]=function(i)if a.st.hero.cash<i.p then return a.F(d(-3994),a.money(i.p))end end
zOo[75]=function(b,z,m,gY)local u=jL:get(z)jz(m,88)s.bold(16,m+5,a.T(u[1]),20)oH(m+7,d(-4009)..a.money((cQ(b,z))),16)
k9(16,m+27,a.T(u[2]),446)s.text(16,m+58,d(-4010),16)if not gY then s.btn(344,m+44,126,40,d(-4008)..a.money(Aq(b,z)),function()cn(Ct(b,z))end,true)end
end
zOo[76]=function(e,g)local c=a.st.hero
if not g.rel or g.town~=c.town or c.things==nil then return end
local k=0
for z in pairs(c.things)do
if k<4 and hq[z]and aQ(z)>(hm(z)and 1 or 0)and kP(z,'g')then
k=k+1
e[#e+1]={'b',d(-4059)..ah(z),function()local u=jL:get(z)local cV=g.tr or a.Talk and a.Talk.temper(g)or 1
local C,C,C,C,C,al=hy(z)local ey=u.like and u.like:find(tostring(cV),1,true)and 2 or(z+cV)%5==0 and 0 or 1
local v=ey==0 and-2 or(ey==2 and 10 or 5)+L(ey*3,al//80)d3(z)g.giftDay=a.st.day
g.rel=V(g.rel+v,0,100)if g.mate and g.love and v>0 then g.love=V(g.love+v//2,0,100)end
cn(a.F(d(-4060),a.T(u[1]),(v>0 and'+'or'')..v))
end,nil,a.st.day-(g.giftDay or-99)<7 and d(-2513)or nil}end
end
end
end
do
local BR,E,G,Q,V,W,a,aA,aB,aH,aY,ag,ai,cE,cQ,d,dH,eM,gK,li,pR,pd,u3,w=Sim.coldEnv[6688]()
zOo[77]=function(bB,...)a.news(bB,0,...);aB.stop=a.newsText(a.st.news[1])end
zOo[78]=function(fM,be)local c=W()c.health,c.hurt=0,{[fM]=100}E.die()if c.dead then c.dead.note=be end
end
zOo[79]=function(u)return(u.h or 0)>a.st.day end
zOo[80]=function(f,bI)
local c=W()c.ail=c.ail or{}local u=c.ail[f]or{s=1}c.ail[f]=u
if bI then u.v=true end
local br=a.BodyParts.AIL[f]if br=='heart'or br=='back'or br=='stomach'then a.BodyParts.set(c,br,1)end
if br=='lungs'and a.BodyParts.get(c,'lungs')==0 then a.BodyParts.set(c,'lungs',1)end
return u
end
zOo[81]=function(f,n)local m=a.year()if f=='heart'then return 0,m<1950 and 65 or m<1980 and 80 or 93,0
elseif f=='tb'then if m<1946 then return 34-n*6,45,0 end return 96-n*4,4,0
elseif f=='ulcer'then return m<1945 and 80 or 93,10,m<1930 and 6 or m<1945 and 3 or 1
elseif f=='tumor'then return V(50+(m-1930)//2-n*14,8,85),12,(m<1945 and 6 or 2)+n
elseif f=='sugar'then return 0,m<1923 and 35 or 95,0 end
return 10,80,0
end
zOo[82]=function(f,n)return a.medCost(eM:get(f).p*Q*(7+n*3)//10)end
zOo[83]=function(f,aL,fM)local c,v=W(),eM:get(f)if c.inj and c.inj.w>=v.w then return''end
c.inj={k=f,w=v.w,g=v.g}
E.fx({health=-math.min(8*v.g,math.max(0,c.health-8)),energy=-20},fM or'work')a.news({'13x','13x'},0,v.n,aL or'')return G(v.n)..'. '..(aL and G(aL)or'')end
zOo[84]=function(f,aL)if not(a.Maim and a.Maim.give(f,false,aL))then return''end
return aB.stop
end
zOo[85]=function(aG)if ai(1000000)>aG*(a.year()<1960 and 26 or 20)//10 then return end
if ai(100)<=14 then
return aB.kill('crash',eM:get('cause').crash)or''end
local aL={'13y','13y'}local n=aB.hurt(({'ribs','head','leg','arm'})[ai(4)],aL,'crash')
if ai(100)<=7 then n=aB.maim(({'leg','lame','eye','arm'})[ai(4)],aL)end
return n
end
zOo[86]=function(c)local k=0
c.exam=a.st.day
for C,u in pairs(c.ail or{})do if not u.v then k=k+1;u.v=true end end
return k>0 and d(-4350)
or d(-4351)end
zOo[87]=function(c)c.inj.c,c.inj.w=true,math.max(1,(c.inj.w*6+9)//10)return d(-4355)
end
zOo[88]=function(c)local aW=pR()local F={}if c.ill then c.ill=nil;E.fx({health=6});F[#F+1]=d(-4360)else E.fx({health=8});F[#F+1]=d(-4361)end
if c.inj and not c.inj.c then c.inj.c,c.inj.w=true,math.max(1,(c.inj.w*6+9)//10);F[#F+1]=d(-4362)end
return a.F(d(-4363),w.name(aW),table.concat(F,', '))end
zOo[89]=function(c)aB.clocks().free=a.st.day
local cz=c.ill
if cz then cz.sev,cz.len=1,cz.days+(cz.sev==2 and 6 or 4)end
E.fx({health=5})return d(-4366)
end
zOo[90]=function(c,b,j,f)local u,v=c.ail[f],eM:get(f)
aA(-cQ(f,u.s),'gov')local gC,ok,gD=aY(f,u.s)if ai(100)<=gD then
aB.kill('table',{'14I','14I'})return''end
if v.op then c.energy=math.max(5,c.energy-40)end
local p,n=ai(100)if p<=gC then
c.ail[f]=nil;n=d(-4371)if f=='ulcer'or f=='back'then a.BodyParts.set(c,a.BodyParts.AIL[f],0,true)end
elseif p<=gC+ok then u.h,u.s=a.st.day+168,math.max(1,u.s-1);n=d(-4372)
else n=d(-4373)end
a.news({'{1}{2}','{1}{2}'},0,v.n,n)return G(v.n)..n
end
zOo[91]=function()a.st.min=a.DAY-120;E.fx({health=3,energy=30,mood=10});return d(-4378)end
zOo[92]=function(c)local o=aB.clocks()local cH=a.st.day-(o.guest or-9)<6
o.guest=a.st.day
if cH then return d(-4382)end
E.fx({food=25,mood=-3})return d(-4383)
end
zOo[93]=function(f)local c=a.st and a.st.hero;return c and c.tm and c.tm.have[f]end
zOo[94]=function(f)local ds,v=aB.temper().have,aH:get(f)ds[f]=a.year()if v.op then ds[v.op]=nil end
a.news({'14W','14W'},0,v.n)end
zOo[95]=function(bK)local k=0
for f in pairs(aB.temper().have)do k=k+(aH:get(f).p[bK]or 0)end
local cV=BR[bK]if cV then k=k+a.clamp(a.Self.trail(cV[1]),-3,3)*cV[2]//2 end
return k
end
zOo[96]=function(ci)return G(eM:get('rank')[ci>=90 and 5 or ci>=70 and 4 or ci>=45 and 3 or ci>=20 and 2 or 1])end
zOo[97]=function(z,ao)local c=W()c.crafts=c.crafts or{}c.crafts[z]=math.min(10000,(c.crafts[z]or 0)+ao)end
zOo[98]=function(c)local o=c.course
o.done=o.done+1
if o.done<o.need then return ag(d(-4401),o.done,o.need)end
c.edu,c.learnt,c.course=o.lv,0,nil
c.stats[4]=math.min(10,c.stats[4]+1)cE({'14o','14o'},eM:get('course')[o.kind],c.stats[4])
return aB.stop
end
zOo[99]=function(c,b,j,h)local M=gK(b,c.edu+1)a.pay(h and dH(c)or'hero',{b.id,'gov'},li[M],'study')c.course={lv=c.edu+1,kind=M,town=b.id,need=math.max(4,pd[M]-math.max(0,E.q(4))),done=0,miss=0}if h then c.bond={w=8,fee=li[M],town=b.id,plot=c.job.plot}end
return d(-4407)end
zOo[100]=function()aB.gain(13,500);aB.gain(14,300);return d(-4410)end
zOo[101]=function(al)local c,O=W(),a.Money
local dy=al-c.cash
if dy<=0 then return''end
local F=''local e=math.min(dy,c.bank)if e>0 then a.pay('bank','hero',e,'deposit');dy=dy-e;F=ag(d(-4436),a.money(e))end
if dy>0 and O and O.medical then
O.medical(dy)F=F..ag(d(-4437),a.money(dy))end
return F
end
zOo[102]=function()local c=W()
local xD,iJ=c.health,c.hurt
u3()if c.health==0 and xD>0 and c.hurt.age==100 then c.health,c.hurt=xD,iJ end
end
end
do
local G,Q,a,aH,ag,aq,bR,bw,d,dH,jI,mX,rI,w=Sim.coldEnv[6689]()
zOo[103]=function(c,S,ns)local fe=jI(c,S,ns)return fe//6+((S.wn or 0)%6<fe%6 and 1 or 0)end
zOo[104]=function(k)a.Self.fame(a.st.hero.town,k)end
zOo[105]=function(u)local c,F=a.st.hero,{}local cS,aA=dH()local o=(u.cash or 0)*Q+(u.pay or 0)*(aA or 420)//100
if o~=0 then
o=bR(cS or{c.town,'biz'},o,'bonus')if o~=0 then F[1]=(o>0 and'+'or'-')..aq(o>0 and o or-o)end
end
a.Self.apply(u,{as={en='energy',st='stress',hp='health',cash='_',pay='_',skill='_',raise='_'},why='work',parts=F})
local n=a.Self.words(F)if u.skill then n=n..mX((u.skill+1)//2)end
local S=c.job
if u.raise and S and(S.raises or 0)<6 then
S.plus,S.raises=(S.plus or 0)+u.raise*Q,(S.raises or 0)+1
n=n..' '..ag(d(-4924),aq(jI(c,S)))
end
return(n:gsub('^ ',''))end
zOo[106]=function(b,lw,em,b2)local k=-bR({b.id,'gov'},-em*Q,'fine')
bw(-6)a.news({'1Cz','1Cz'},b.id,lw,aq(k))return ag(d(-4926),aq(k))end
zOo[107]=function(n,i)if n:find('$',1,true)and a.Story then n=a.Story.sums(n)end
if n:find('<',1,true)then
local ea=i.f
if ea==nil then ea=a.st.hero.sex==2 end
n=n:gsub('<(.-)|(.-)>',ea and'%2'or'%1')end
if n:find('{',1,true)then
local C,aA,C,f=dH()aA=aA or 420
n=n:gsub('{(%w)}',function(o)if o=='c'then return w.name(a.st.towns[i.c])
elseif o=='e'then return f and G(f.name)or''elseif o=='w'then return G(aH:get(i.kd)[1])elseif o=='m'then return type(i.m)=='number'and aq(i.m)or i.m or''elseif o=='q'or o=='h'then return G(rI:get(i.kd)[o=='q'and 2 or 3])elseif o=='1'then return aq(aA*16//100)elseif o=='2'then return aq(aA*8//100)elseif o=='3'then return aq(aA*12//100)end
return tostring(i[o]or'')end)end
return n
end
end
Sim.ov=zOo error('',0)
