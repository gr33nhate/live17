return{function()
do
local a=Sim
local d,af,J,w,E,T,s,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local as,V,ai,G,ag=s.screens,a.clamp,a.rnd,a.T,a.F
local P=a.Story and a.Story.RATE or 40
local aA={}a.Body=aA
local function W()return a.st.hero end
local iL=a.data(811,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local eG=a.data(842,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aG=a.data(865,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local ri={'heart','tb','ulcer','tumor','sugar','back'}local jE={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local nU=0
local function aM(g,i)local n=G(g):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end)
return(n:gsub('{(%a)}',function(f)return f=='g'and a.money(nU)or f=='m'and i and i.v and a.money(i.v)or nil end))end
local function az(k,aw,aN)local c=W()local b=a.st.towns[c.town]local bi={b.id,aw or(k>0 and'folk'or'biz')}if k>0 then
k=math.max(0,math.min(k,b[bi[2]]))
a.pay(bi,'hero',k,aN or'luck')else
k=-math.max(0,math.min(-k,c.cash))a.pay('hero',bi,-k,aN or'cure')end
return k
end
local dC=E.employer
local function cn(cH)local b=E.town()if not w.has(b,cH or'heal1')then return d(-4344)end
if a.Press and a.Press.active and a.Press.active('epidemic',b.id)and a.hash(a.st.seed,a.st.day,b.id,77)%100<45 then
return d(-4345)end
end
local function cA(bz,...)a.news(bz,0,...);aA.stop=a.newsText(a.st.news[1])end
local function aC(z,ed,ah,b)b.id,b.cat,b.name=z,ed,ah
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,0,b.to or a.DAY+1
T.list[#T.list+1]=b
T.by[z]=b
end
local function b8(z,h,aS,en)local i=T.by[z]local al=T.costOf(i,E.town(),0)
return{'b',aS or G(i.name),function()local ac=T.run(i,nil,h)if W().dead then a.forget();s.home('dead')elseif ac and en then en()end
end,(i.mins>0 and a.span(i.mins)or'')..(al>0 and' · '..a.money(al)or''),(T.can(i,nil,h))}end
local function c6(aS,ah,cs)return{'b',aS,function()s.go(ah,cs)end}end
setmetatable(E.CAUSE,{__index=function(C,f)return eG:get('cause')[f]end})function aA.kill(fy,bd)local c=W()c.health,c.hurt=0,{[fy]=100}E.die()if c.dead then c.dead.note=bd end
end
local function mz(u)return(u.h or 0)>a.st.day end
function aA.catch(f,bE)
local c=W()c.ail=c.ail or{}local u=c.ail[f]or{s=1}c.ail[f]=u
if bE then u.v=true end
local bq=a.BodyParts.AIL[f]if bq=='heart'or bq=='back'or bq=='stomach'then a.BodyParts.set(c,bq,1)end
if bq=='lungs'and a.BodyParts.get(c,'lungs')==0 then a.BodyParts.set(c,'lungs',1)end
return u
end
local function aW(f,n)local m=a.year()if f=='heart'then return 0,m<1950 and 65 or m<1980 and 80 or 93,0
elseif f=='tb'then if m<1946 then return 34-n*6,45,0 end return 96-n*4,4,0
elseif f=='ulcer'then return m<1945 and 80 or 93,10,m<1930 and 6 or m<1945 and 3 or 1
elseif f=='tumor'then return V(50+(m-1930)//2-n*14,8,85),12,(m<1945 and 6 or 2)+n
elseif f=='sugar'then return 0,m<1923 and 35 or 95,0 end
return 10,80,0
end
local function cL(f,n)return a.medCost(eG:get(f).p*P*(7+n*3)//10)end
function aA.hurt(f,aN,fy)local c,v=W(),eG:get(f)if c.inj and c.inj.w>=v.w then return''end
c.inj={k=f,w=v.w,g=v.g}
E.fx({health=-math.min(8*v.g,math.max(0,c.health-8)),energy=-20},fy or'work')a.news({'13w','13w'},0,v.n,aN or'')return G(v.n)..'. '..(aN and G(aN)or'')end
function aA.maim(f,aN)if not(a.Maim and a.Maim.give(f,false,aN))then return''end
return aA.stop
end
function aA.road(aF)if ai(1000000)>aF*(a.year()<1960 and 26 or 20)//10 then return end
if ai(100)<=14 then
return aA.kill('crash',eG:get('cause').crash)or''end
local aN={'13x','13x'}local n=aA.hurt(({'ribs','head','leg','arm'})[ai(4)],aN,'crash')
if ai(100)<=7 then n=aA.maim(({'leg','lame','eye','arm'})[ai(4)],aN)end
return n
end
local function vI()local i=E.age()if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-W().health*10//13)//100
end
local function eZ()local c,bg,K,aN=W(),eG:get('risk'),0,{}
local function r(k,ah)if k>0 then K=K+k;aN[#aN+1]={k,ah}end end
r(vI(),bg.age)for C,f in ipairs(ri)do
local u=c.ail and c.ail[f]if u and(u.v or u.s>=2)and not mz(u)then
local v=eG:get(f)r(u.s==3 and math.min(900,v.d*40)or u.s==2 and v.d*9 or v.d*5//2,v.n)
end
end
if c.job then local C,f=dC(c);r(f and f.risk and c.job.tier<=2 and f.risk*4 or 0,bg.work)end
r(c.health<40 and(40-c.health)*8 or 0,bg.weak)r(c.ill and c.ill.sev==2 and 240 or 0,bg.ill)r(c.food<20 and 150 or 0,bg.hunger)r(c.home and 0 or 40,bg.street)r(6,bg.chance)table.sort(aN,function(h,m)return h[1]>m[1]end)
local n=''for j=1,math.min(4,#aN)do n=n..(j>1 and', 'or'')..a.lower(G(aN[j][2]))end
K=a.risk(K)return G(bg[K<10 and 1 or K<50 and 2 or K<150 and 3 or 4]),n
end
aC('exam','care',{'13y','13y'},{tag='heal1',mins=120,cost=8*P,week=true,to=720,test=function()return cn()end,
run=function(c)local k=0
c.exam=a.st.day
for C,u in pairs(c.ail or{})do if not u.v then k=k+1;u.v=true end end
return k>0 and d(-4349)
or d(-4350)end})aC('cast','care',{'13-','13-'},{tag='heal1',mins=120,cost=12*P,week=true,to=720,
test=function(c)if not c.inj then return d(-4352)end
if c.inj.c then return d(-4353)end
return cn()end,run=function(c)c.inj.c,c.inj.w=true,math.max(1,(c.inj.w*6+9)//10)return d(-4354)
end})local AA=600
local function pz()local u=aA.near('heal1')[1]if u and u[1]<=AA then return a.st.towns[u[2]],u[1]end
end
aC('calldoc','care',{'143','143'},{mins=180,week=true,to=600,cost=function()local C,A=pz();return 40+(A or 0)//6 end,
test=function(c)if w.has(E.town(),'heal1')then return d(-4356)end
if not pz()then return d(-4357)end
if c.ill and c.ill.sev==2 then return d(-4358)end
if not c.ill and not(c.inj and not c.inj.c)and c.health>=E.top()-10 then return d(-506)end
end,run=function(c)local a_=pz()local F={}if c.ill then c.ill=nil;E.fx({health=6});F[#F+1]=d(-4359)else E.fx({health=8});F[#F+1]=d(-4360)end
if c.inj and not c.inj.c then c.inj.c,c.inj.w=true,math.max(1,(c.inj.w*6+9)//10);F[#F+1]=d(-4361)end
return a.F(d(-4362),w.name(a_),table.concat(F,', '))end})aC('queue','care',{'14B','14B'},{tag='heal1',mins=300,week=true,to=480,
test=function(c)if a.st.day-(c.bd and c.bd.free or-9)<7 then return d(-4364)end
if not c.ill and c.health>=E.top()-10 then return d(-506)end
if c.ill and c.ill.sev==2 and not w.has(E.town(),'heal2')then return d(-505)end
return cn()end,run=function(c)aA.clocks().free=a.st.day
local cw=c.ill
if cw then cw.sev,cw.len=1,cw.days+(cw.sev==2 and 6 or 4)end
E.fx({health=5})return d(-4365)
end})aC('cure',nil,{'14E','14E'},{mins=240,week=true,to=720,test=function(c,b,j,f)local u=c.ail and c.ail[f]if not u then return d(-4367)end
if mz(u)then return d(-4368)end
local aj=cn(eG:get(f).op and'heal2'or'heal1')if aj then return aj end
if c.cash<cL(f,u.s)then return ag(d(-256),a.money(cL(f,u.s)))end
end,run=function(c,b,j,f)local u,v=c.ail[f],eG:get(f)
az(-cL(f,u.s),'gov')local gr,n1,gs=aW(f,u.s)if ai(100)<=gs then
aA.kill('table',{'14H','14H'})return''end
if v.op then c.energy=math.max(5,c.energy-40)end
local p,n=ai(100)if p<=gr then
c.ail[f]=nil;n=d(-4370)if f=='ulcer'or f=='back'then a.BodyParts.set(c,a.BodyParts.AIL[f],0,true)end
elseif p<=gr+n1 then u.h,u.s=a.st.day+168,math.max(1,u.s-1);n=d(-4371)
else n=d(-4372)end
a.news({'{1}{2}','{1}{2}'},0,v.n,n)return G(v.n)..n
end})aC('nap','rest',{'14L','14L'},{mins=120,once=true,fx={energy=12},done={'14M','14M'}})
aC('bedday','rest',{'14N','14N'},{home=true,once=true,test=function()if a.st.min>240 then return d(-4376)end end,run=function()a.st.min=a.DAY-120;E.fx({health=3,energy=30,mood=10});return d(-4377)end})
aC('guest','food',{'14Q','14Q'},{mins=120,need={regard=-2,why={'14R','14R'}},test=function(c)
for C,g in ipairs(c.pp)do if g.town==c.town and(g.rel or 0)>=30 then return end end
return d(-4380)end,run=function(c)local o=aA.clocks()local cE=a.st.day-(o.guest or-9)<6
o.guest=a.st.day
if cE then return d(-4381)end
E.fx({food=25,mood=-3})return d(-4382)
end})do
local i=T.by.doctor
local oB=i.test
i.test=function(c,...)return oB(c,...)or cn()end
end
local function g1(o)if type(o)=='number'then return o end
local c,m,ac=W(),a.year(),not cn()if o=='side'then return ac and(m<1945 and 3 or 1)or 12
elseif o=='heart'then return ac and(m<1960 and 8 or 4)or 18
elseif o=='noclinic'then return ac and 0 or 100
elseif o=='river'then return math.max(2,7-E.q(2)-c.energy//20)elseif o=='roof'then return math.max(1,3-E.q(3)//2)elseif o=='gas'then return math.max(1,4-E.q(6)-E.q(4)//2)elseif o=='slip'then return(4-E.q(3))*8 end
return aA.odds(o=='wits'and 4 or 6,o=='wits'and 12 or 8)end
local function an(x,i)local c=W()local a2=a.Self.apply(x,{as={cash='_',gain='_',bet='_',trait='_',ill='_'},floor=5,why='ill'})local o=x.cash and az(a.px(x.cash*P),x.who)or x.bet and az(-i.v,'folk')or 0
if x.gain then nU=az((x.gain[1]+ai(x.gain[2]))*P);o=nU end
if x.bet==3 then nU=az(i.v*3);o=o+nU end
if o~=0 then a2[#a2+1]=(o>0 and'+'or'')..a.money(o)end
local F=#a2>0 and'\n'..a.Self.words(a2)or''if x.hurt then F=F..'\n'..aA.hurt(x.hurt,nil,'ill')end
if x.cut then a.BodyParts.set(c,x.cut,1)end
if x.ill then c.ill={sev=x.ill,days=0,len=6}end
if x.trait then aA.give(i.q)end
if x.shun then aA.temper().no[i.q]=true end
return F
end
local function B1(D,i)local x=D[2]if D.need and not w.has(E.town(),D.need)then return d(-461)end
local o=x.bet and i.v or x.cash and x.cash<0 and not D.soft and a.px(-x.cash*P)if o and W().cash<o then return ag(d(-256),a.money(o))end
end
local function dh(D,i)local gs,jI,x,at=D.die,D.alt,D[2],D[3]
if gs and ai(100)<=a.risk(g1(gs[1]))then aA.kill(gs[2],gs[3]);return G(gs[3])end
if jI and ai(100)<=g1(jI[1])then x,at=jI[2]or x,jI[3]or at end
if x.open then
table.remove(a.st.scenes,1)s.stack[#s.stack]={'care',x.open}a.note(G(at))return false
end
local eb=an(x,i)return aM(at,i)..eb
end
local oZ={__index=function(v,f)local g=iL:get(v.id)if f=='t'then return g.t
elseif f=='x'then return function(i)return aM(g.x,i)end
elseif f=='o'then
local F={}for j,D in ipairs(g.o or iL:get('te_o').o)do
F[j]={function(i)return aM(D[1],i)end,function(i)return dh(D,i)end,can=function(i)return B1(D,i)end}end
return F
end
end}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do am.def(z,setmetatable({id=z},oZ))end
for C,f in ipairs(jE)do am.def('te_'..f,setmetatable({id='te_'..f},oZ))end
function aA.temper()local c=W()c.tm=c.tm or{c={},have={},no={}}return c.tm
end
function aA.lived(f,k)local o=aA.temper().c;o[f]=(o[f]or 0)+(k or 1)end
function aA.has(f)local c=a.st and a.st.hero;return c and c.tm and c.tm.have[f]end
function aA.give(f)local d4,v=aA.temper().have,aG:get(f)d4[f]=a.year()if v.op then d4[v.op]=nil end
a.news({'14V','14V'},0,v.n)end
local Bn={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
function aA.points(bG)local k=0
for f in pairs(aA.temper().have)do k=k+(aG:get(f).p[bG]or 0)end
local cR=Bn[bG]if cR then k=k+a.clamp(a.Self.trail(cR[1]),-3,3)*cR[2]//2 end
return k
end
function aA.odds(j,aH,bG)return V(aH+(E.q(j)+5)*6+(bG and aA.points(bG)or 0),8,93)end
function aA.try(j,aH,bG)return ai(100)<=aA.odds(j,aH,bG)end
local function bv(c)return c.fame and c.fame[c.town]or 0 end
local function b3(c)local n=aA.temper()local r,dq,iG,av,k=n.was,c.jail,c.cash+c.bank,0,0
local function aa(f,lY)if lY then aA.lived(f)end end
aa('poor',iG<15*P);aa('cell',dq);aa('glad',c.mood>=78 and not dq);aa('sad',c.mood<35);aa('sick',c.ill or c.inj)local vJ=not dq
for C,g in ipairs(c.pp)do if g.mate or not g.kin and(g.rel or 0)>=55 then vJ=false end end
aa('alone',vJ);aa('fame',bv(c)>=50)
if r then
aa('toil',c.job and c.shifts-r.s>=6)aa('hurt',c.health<=r.h-14 and c.health<70)aa('swing',r.c>=100*P and(iG>r.c*8//5 or iG<r.c//2))end
for C in pairs(c.seen)do k=k+1 end
for C,y in pairs(c.crafts or{})do if y>av then av=y end end
n.c.towns,n.c.craft=k,av//100
n.was={h=c.health,c=iG,s=c.shifts}end
local function E4(n)local k,O=0,{}for C in pairs(n.have)do k=k+1 end
if k>=5 then return end
for C,f in ipairs(jE)do
local v=aG:get(f)local bW=n.c[v.need[1]]or 0
if not n.have[f]and not n.no[f]and bW>=v.need[2]and not(v.op and n.have[v.op]and bW*10<(n.c[aG:get(v.op).need[1]]or 0)*13)then O[#O+1]=f end
end
return O[1]and O[ai(#O)]end
local function FW(c)local n,Y=aA.temper(),a.st.day
b3(c)for C,f in ipairs(jE)do local r=n.have[f]and aG:get(f).w;if r then E.fx(r,'gloom')end end
if n.have.thrift and ai(4)==1 and c.stock<20 then c.stock=c.stock+1 end
if not c.jail and not c.army then
if n.have.hands then az((2+ai(5))*P,'folk','wages')end
if n.have.work and c.job and c.job.town==c.town then az(E.pay(E.town(),c.job.tier,c.job.plot)*6//100,dC(c)[2],'wages')end
end
if n.have.road then
if n.at==c.town then n.stay=(n.stay or 0)+1;if n.stay>45 then E.fx({mood=-2})end else n.at,n.stay=c.town,0 end
end
if am.waiting()>0 or c.jail or c.army or ai(3)>1 then return end
local f=Y-(n.d or-999)>=120 and E4(n)if f then n.d=Y;am.push('te_'..f,{q=f})elseif n.have.light and not n.u1 and ai(30)==1 then n.u1=true;am.push('te_urge',{})elseif n.have.risk and ai(40)==1 and c.cash>=10*P and Y-(n.u2 or-999)>900 then
n.u2=Y
am.push('te_idle',{v=V(c.cash//10,5*P,2000*P)})end
end
local function w9()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
local function yV(z)if z:find('^hd_')or z:find('^wev_')or z:find('^care_')or z=='tk_req'then return 3 end
if z:find('^[dq]_')or z:find('^r%d')or z:find('^house_')or z=='v_quarrel'or z=='v_peace'then return 2 end
end
local function I(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function lS(y,i)if type(y)=='function'then return y(i)end return G(y)end
local va={'14W','14W'}local function zV(u)return yV(u.id)and not(u.id:find('^care_')and u.i==4)end
local t5=as.scene
as.scene=function()local e=t5()local u=a.st.scenes and a.st.scenes[1]if not u or not am.defs[u.id]then return e end
local aO,f,k=w9(),I(u.id,u.a),0
if u.out then
if u.i and zV(u)and not aO.off and not aO.on[f]then
table.insert(e,#e,{'b',d(-4385),function()
aO.no[f],aO.seen[f],aO.on[f]=nil,nil,{i=u.i,id=u.id,a=u.a}u.out=u.out..'\n'..G(va)end})end
return e
end
for B=1,#e do
local r3=e[B]local a6=r3[1]=='b'and r3[3]if a6 then
k=k+1
local j=k
r3[3]=function()local c=W()local ld,ah=c.cash,bv(c)u.i=j
a6()if c.dead or a.st.scenes[1]==u and not u.out then u.i=nil;return end
local wu,wv=c.cash-ld,bv(c)-ah
if wv>=3 and wu<=0 then aA.lived('good')elseif wv<=-3 and wu>=0 then aA.lived('bad')end
if not zV(u)or aO.off or aO.no[f]or aO.on[f]then return end
local n=aO.seen[f]if n and n[1]==j then n[2]=n[2]+1 else n={j,1};aO.seen[f]=n end
if n[2]>=yV(u.id)then
aO.on[f],aO.seen[f]={i=j,id=u.id,a=u.a},nil
if u.out then u.out=u.out..'\n'..G(va)end
end
end
end
end
return e
end
local EP=am.push
function am.push(z,i)local q=a.st
local aO,v=q and q.habit,am.defs[z]local u=aO and not aO.off and v and q.hero and not q.hero.dead and not aA.busy and aO.on[I(z,i)]
if u then
i=i or{}local D=v.o and v.o[u.i]local aS=D and lS(D[1],i)or''local oL,e4=aS:match('%$(%d+)%.?(%d*)')local K=oL and tonumber(oL)*100+(tonumber(e4)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and K*4<=q.hero.cash then
aA.busy=true
local F=D and D[2]and D[2](i)aA.busy=nil
if F~=false then
a.news({'14Y','14Y'},0,type(v.t)=='table'and v.t or{'14Z','14Z'},D and type(D[1])=='table'and D[1]or{'14a','14a'})return true
end
end
end
return EP(z,i)end
as.habits=function()local aO=w9()local e={{'h',d(-4389)},{'t',d(-4390)}}
local eX={}for f in pairs(aO.on)do eX[#eX+1]=f end
table.sort(eX)for C,f in ipairs(eX)do
local u=aO.on[f]local v=am.defs[u.id]local ac,bM=pcall(lS,v and v.t,u.a)local D=v and v.o and v.o[u.i]local Eh,aS=pcall(lS,D and D[1]or'',u.a)e[#e+1]={'b',ac and bM or u.id,function()aO.on[f]=nil;aO.no[f]=true end,nil}
e[#e+1]={'s',Eh and aS or''}end
if#eX==0 then e[#e+1]={'t',d(-4391)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aO.off and d(-4392)or d(-4393),function()aO.off=not aO.off or nil end}return e
end
function aA.craftName(z)return G(eG:get('craft')[z])end
local function sj(f)return a.Work.craftId(f)end
aA.jobCraft=sj
function aA.craft(z)local o=W().crafts;return(o and o[z]or 0)//100 end
function aA.craftBonus(f,aH)local z=sj(f)return aH*aA.craft(z)*((z>=11 and z<=16 or z==22)and 40 or 25)//10000
end
local function gd(cc)return G(eG:get('rank')[cc>=90 and 5 or cc>=70 and 4 or cc>=45 and 3 or cc>=20 and 2 or 1])end
function aA.gain(z,ao)local c=W()c.crafts=c.crafts or{}c.crafts[z]=math.min(10000,(c.crafts[z]or 0)+ao)end
do
local i=T.by.shift
local qG=i.run
i.run=function(c,b,j,h)local bi,f=dC(c)local S,C8=c.job,c.hurt.work or 0
local at=qG(c,b,j,h)if c.dead or c.job~=S then return at end
local z=sj(f)local cc=aA.craft(z)aA.gain(z,math.max(10,40-cc//3+E.q(3)*4)//(c.mood<30 and 2 or 1))if(c.hurt.work or 0)>C8 then
if ai(100)<=1 then
aA.kill('work',{'14g','14g'})return at
end
local K=math.min(E.pay(b,S.tier,S.plot),b[bi[2]])if K>0 then a.pay(bi,'hero',K,'wages')end
at=aA.hurt(({'arm','cut','burn','leg','ribs'})[ai(5)],nil,'work')..ag(d(-4395),a.money(K))if ai(100)<=(S.tier==1 and 7 or 4)then
local M=c.inj and c.inj.k
at=aA.maim(M=='burn'and'eye'or M=='leg'and'leg'or'arm',{'14i','14i'})end
end
return at
end
local df=T.by.go
local sX=df.run
df.run=function(c,...)local A=a.st.min
local at=sX(c,...)local fl=aA.road(a.st.min-A)return fl and fl~=''and at..' '..fl or at
end
end
as.crafts=function()local c=W()local e={{'h',d(-4397)},{'s',d(-4398)}}
local U=eG:get('craft')for z=1,#U do
local cc=aA.craft(z)if cc>0 then
e[#e+1]={'bar',G(U[z]),cc}e[#e+1]={'s',gd(cc)}end
end
if#e==2 then e[#e+1]={'t',d(-4399)}end
return e
end
local oW,k2={8,12,18,14,20},{18*P,42*P,95*P,46*P,85*P}local function gA(b,cc)if w.has(b,'study'..cc)then return cc end
if cc==2 and a.year()>=1978 and w.has(b,'mail')then return 4 end
if cc==3 and a.year()>=1998 and w.has(b,'mail')and w.has(b,'bank')then return 5 end
end
local function xD(c)local o=c.course
o.done=o.done+1
if o.done<o.need then return ag(d(-4400),o.done,o.need)end
c.edu,c.learnt,c.course=o.lv,0,nil
c.stats[4]=math.min(10,c.stats[4]+1)cA({'14n','14n'},eG:get('course')[o.kind],c.stats[4])
return aA.stop
end
aC('enrol',nil,{'14o','14o'},{mins=60,test=function(c,b,j,h)local M=c.edu<3 and gA(b,c.edu+1)if c.course or not M then return d(-4403)end
if h then
if not(c.job and c.job.town==b.id)then return d(-4404)end
if b[dC(c)[2]]<k2[M]then return d(-4405)end
elseif c.cash<k2[M]then return ag(d(-256),a.money(k2[M]))end
end,run=function(c,b,j,h)local M=gA(b,c.edu+1)a.pay(h and dC(c)or'hero',{b.id,'gov'},k2[M],'study')c.course={lv=c.edu+1,kind=M,town=b.id,need=math.max(4,oW[M]-math.max(0,E.q(4))),done=0,miss=0}if h then c.bond={w=8,fee=k2[M],town=b.id,plot=c.job.plot}end
return d(-4406)end})aC('seminar','study',{'14t','14t'},{tag='study3',mins=180,cost=35*P,tire=16,once=true,week=true,
test=function(c)if c.edu<3 then return d(-4408)end end,run=function()aA.gain(13,500);aA.gain(14,300);return d(-4409)end})
for cc=1,3 do
local i=T.by['study'..cc]i.name,i.mins,i.cost,i.tire,i.from,i.week={'14w','14w'},120,0,16,0,nil
i.test=function(c)local o=c.course
if not o or o.lv~=cc then return d(-4411)end
if o.town~=c.town then return d(-4412)end
end
i.run=xD
end
as.study=function()local c,b,U=W(),E.town(),eG:get('course')local e={{'h',d(-458)},{'r',d(-974),a.cap(G(af.edu[c.edu+1]))..ag(d(-4413),c.edu+1,c.stats[4])}}
local o=c.course
local function aa(h)e[#e+1]=h end
if o then
local p=a.st.towns[o.town]aa({'t',G(U[o.kind])..' · '..w.name(p)})aa({'bar',d(-4414),o.done*100//o.need,o.done..'/'..o.need})if o.town==b.id or o.kind>3 then
aa({'t',ag(d(-4415),o.miss)})
if o.kind<=3 then aa(b8('study'..o.lv,nil,d(-4416)))end
else
aa({'t',ag(d(-4417),o.miss)})
local aj=not gA(b,o.lv)and d(-4403)or c.cash<12*P and ag(d(-256),a.money(12*P))or nil
aa({'b',d(-4418),function()az(-12*P,'gov','study');o.town,o.kind=b.id,gA(b,o.lv)end,a.money(12*P),aj})
aa(c6(d(-4419)..w.name(p),'trip',o.town))end
aa(c6(d(-4420),'ask',{d(-4421),d(-4422),d(-4423),function()c.course=nil end}))
if c.bond then aa({'s',ag(d(-4424),c.bond.w)})end
return e
end
if c.edu>=3 then
aa({'t',d(-4425)})
if w.has(b,'study3')then aa(b8('seminar'))end
return e
end
local cc=c.edu+1
local M=gA(b,cc)if M then
aa({'t',G(U[M])})aa({'s',ag(d(-4426),oW[M])})
aa(b8('enrol',nil,d(-4427)..' · '..a.money(k2[M])))if c.job then aa(b8('enrol',true,d(-4428)))end
else
aa({'t',(cc==3 and d(-4429)or cc==2 and d(-4430)or d(-4431))..d(-4432)})
end
if M~=cc then
local cK=aA.near('study'..cc)if cK[1]then aa({'t',d(-4433)})end
for C,u in ipairs(cK)do aa({'b',w.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,d(-4434)..a.money(k2[cc])})end
end
return e
end
function aA.near(cH)local a_,F=W().town,{}local lj=J.reach(a_)for z,p in ipairs(a.st.towns)do
if z~=a_ and lj[z]and w.has(p,cH)then F[#F+1]={lj[z],z}end
end
table.sort(F,function(h,m)return h[1]<m[1]end)for j=#F,5,-1 do F[j]=nil end
return F
end
do
local ed=as.cat
as.cat=function(o)if o=='study'then return as.study()elseif o=='care'then return as.body()end return ed(o)end
end
local uO={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local function eE()local c,Q=W(),a.Money
return c.bank+(Q and Q.medical and math.max(0,Q.billMax()-Q.bill())or 0)end
function aA.cover(al)local c,Q=W(),a.Money
local dt=al-c.cash
if dt<=0 then return''end
local F=''local e=math.min(dt,c.bank)if e>0 then a.pay('bank','hero',e,'deposit');dt=dt-e;F=ag(d(-4435),a.money(e))end
if dt>0 and Q and Q.medical then
Q.medical(dt)F=F..ag(d(-4436),a.money(dt))end
return F
end
do
local pk,qG=T.can,T.run
T.can=function(i,j,h)
if not uO[i.id]then return pk(i,j,h)end
local c=W()local k=eE()c.cash=c.cash+k
local aj,M=pk(i,j,h)c.cash=c.cash-k
return aj,M
end
T.run=function(i,j,h)if not uO[i.id]or T.can(i,j,h)then return qG(i,j,h)end
local c=W()local al
if i.id=='cure'then local u=c.ail and c.ail[h];al=u and cL(h,u.s)or 0
else al=T.costOf(i,E.town(),T.place(i,j))or 0 end
local ch=aA.cover(al)local ac,at,M=qG(i,j,h)if ac and ch~=''then at=(at or'')..ch;a.note(at)end
return ac,at,M
end
end
local AF={'body','clinic','care'}local function s3(bN)return s.tabs({d(-4437),d(-4438),d(-4439)},bN=='body'and 1 or bN=='clinic'and 2 or 3,
function(j)s.stack[#s.stack]={AF[j]}end)end
as.clinic=function()local c,b=W(),E.town()local cw=c.ill
local e={{'h',d(-457)},s3('clinic'),{'bar',d(-457),c.health},{'t',(cw and(cw.sev==2 and d(-4440)or d(-4441)..ag(d(-4442),math.max(1,cw.len-cw.days)))or d(-4443))},
{'s',w.name(b)..': '..(cn()or d(-4444))}}local function ab()a.save();s.home('hero')end
local vW=a.Money and a.Money.bill and a.Money.bill()or 0
e[#e+1]={'s',(vW>0 and ag(d(-4445),a.money(vW))or'')
..d(-4446)}if w.has(b,'heal1')then
e[#e+1]=b8('doctor',nil,d(-4447))
e[#e+1]=b8('queue')if c.inj and not c.inj.c then e[#e+1]=b8('cast')end
end
if cw and w.has(b,'medicine')then e[#e+1]=b8('medicine')end
if w.has(b,'heal2')then e[#e+1]=b8('ward',nil,nil,ab)end
local wy=not w.has(b,'heal1')and pz()if wy then e[#e+1]=b8('calldoc',nil,ag(d(-4448),w.name(wy)))end
e[#e+1]={'gap',8}e[#e+1]={'t',w.has(b,'heal1')and d(-4449)or d(-4450)}local cK=aA.near('heal1')local Gq=cw and cw.sev==2 or c.health<=35
for C,u in ipairs(cK)do
e[#e+1]={'b',w.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,Gq and d(-4451)or d(-1996)}
end
if not cK[1]then e[#e+1]={'s',d(-4452)}end
return e
end
as.body=function()local c=W()local fZ,aN=eZ()local e={{'h',d(-457)},s3('body'),{'s',ag(d(-4453),E.age(),E.top())},{'bar',d(-457),c.health},
{'t',d(-4454)..fZ..'.'},{'s',d(-4455)..aN..'.'},{'gap',6}}local k=#e
local function aa(h)e[#e+1]=h end
if c.ill then aa(c6((c.ill.sev==2 and d(-4440)or d(-4441))..d(-4456),'clinic'))end
local p=c.inj
if p then
aa({'t',G(eG:get(p.k).n)..ag(d(-4457),p.w)..(p.c and d(-4458)or'')})if not p.c then aa(b8('cast'))end
end
local A5=eG:get('stage')for C,f in ipairs(ri)do
local u=c.ail and c.ail[f]
if u and(u.v or u.s>=2)then
local v=eG:get(f)local ah=G(v.n)aa({'t',ah..' · '..G(A5[u.s])})if mz(u)then aa({'s',ag(d(-4459),u.h-a.st.day)})else
aa({'s',G(v.s)})local aj=T.can(T.by.cure,nil,f)aa({'b',d(-4460),function()
local gr,n1,gs=aW(f,u.s)local ie=eG:get('odds')local function r(y)return G(ie[y>=80 and 1 or y>=50 and 2 or y>=20 and 3 or y>0 and 4 or 5])end
s.go('ask',{ah,a.cap(G(v.c))..', '..a.money(cL(f,u.s))..d(-4461)..r(gr)..d(-4462)..r(math.min(100-gr,n1))
..(gs>0 and d(-4463)..(gs>=5 and d(-4464)or d(-4268))or'')..'.'..(c.cash<cL(f,u.s)and d(-4465)or''),d(-4466),
function()T.run(T.by.cure,nil,f);if c.dead then a.forget();s.home('dead')end end})end,a.money(cL(f,u.s)),aj})end
end
end
if#e==k then aa({'t',d(-4467)})end
aa({'gap',6})local c0=a.BodyParts
aa({'t',d(-4468)})for C,O in ipairs(c0.lines(c))do aa({'r',O[1],O[2]})end
local cn=c0.closed(c)if cn~=''then aa({'s',d(-4469)..cn..'.'})end
if c.exam then aa({'s',ag(d(-4470),a.st.day-c.exam)})end
aa(b8('exam'))return e
end
as.care=function(f)local c,b=W(),E.town()f=f or(c.health<=50 and 1 or c.food<=30 and 3 or c.energy<=30 and 2 or 4)local U=eG:get('care')local y=({c.health,c.energy,c.food,c.mood})[f]local t=s.tabs({G(U[1][1]),G(U[2][1]),G(U[3][1]),G(U[4][1])},f,function(j)s.stack[#s.stack][2]=j end)
local e={{'h',d(-457)},s3('care'),t,{'bar',f==4 and d(-4471)or G(U[f][1]),y},{'s',G(U[f][2])},{'t',d(-4472)}}local function aa(z)local i=T.by[z];if i and(not i.tag or w.has(b,i.tag))then e[#e+1]=b8(z)end end
local c5=({'medicine stroll bedday','nap coffee bedday','snack meal dine guest buy_food','walk drink wash dine stroll bedday'})[f]for z in c5:gmatch('%S+')do aa(z)end
if f==2 then e[#e+1]=c6(d(-4473),'home')end
if f==4 then e[#e+1]=c6(d(-4474),'people')end
return e
end
as.temper=function()local d4=aA.temper().have
local e={{'h',d(-4475)},{'s',d(-4476)}}for C,f in ipairs(jE)do
if d4[f]then
local v=aG:get(f)e[#e+1]={'r',G(v.n),tostring(d4[f])}e[#e+1]={'s',G(v.d)}end
end
table.insert(e,3,{'t',#e>2 and d(-4477)
or d(-4478)})return e
end
s.selfMore=s.selfMore or{}
as.self=function()local k=0
for C in pairs(aA.temper().have)do k=k+1 end
local e={{'h',d(-4479)},{'s',E.name()},c6(ag(d(-4480),k),'temper'),c6(d(-457),'body'),c6(d(-4481),'care'),c6(d(-4397),'crafts'),c6(d(-4389),'habits')}
for C,u in ipairs(s.selfMore)do if not u[3]or u[3]()then e[#e+1]=c6(G(u[1]),u[2])end end
return e
end
table.insert(s.dealsMore,{{'15-','15-'},'self'})table.insert(s.dealsMore,{{'162','162'},'body'})function aA.clocks()local c=W()
c.bd=c.bd or{next=a.st.day+200+ai(300),seen={},care={}}return c.bd
end
local Ea=E.night
function E.night(cZ)local c,hD=W(),a.weekday()local o,zF=c.course,c.energy
if o and hD>=2 and hD<=4 and not c.jail and not c.army then
if cZ~='ward'and(o.kind>3 or c.town==o.town and gA(E.town(),o.lv))and c.energy>=14 and not(c.ill and c.ill.sev==2)then xD(c)
else o.miss=o.miss+1 end
end
Ea(cZ)if c.dead then return end
local cO,Y=aA.clocks(),a.st.day
if c.inj then c.energy=math.max(0,c.energy-5*c.inj.g)end
for C,u in pairs(c.ail or{})do if u.s>=2 and not mz(u)then c.energy=math.max(0,c.energy-(u.s==3 and 10 or 4))end end
if a.winter()and ai(100000)<=a.risk(30*(zF<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aA.stop=aA.hurt(ai(2)==1 and'leg'or'arm',{'163','163'},'cold')end
if ai(1000000)<=a.risk(2)then return aA.kill('luck',eG:get('luck')[ai(4)])end
if c.jail or c.army or am.waiting()>0 or Y-(cO.any or-99)<4 then return end
for C,f in ipairs{1,4,3,2}do
local dO=f==1 and c.health<=35 or f==4 and c.mood<=25 or f==3 and c.food<=25 and c.stock==0 or f==2 and zF<=18
if dO and Y-(cO.care[f]or-99)>=12 and am.push('care_'..f,{})then
cO.care[f],cO.any=Y,Y
return
end
end
end
local function GF(c,f)local i,dO=E.age(),c.mood<35
if f=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-c.mood)//100
elseif f=='tb'then return(a.year()<1950 and 110 or 25)*(c.clean<20 and 16 or 10)//10*(c.home and 1 or 3)*(a.BodyParts.get(c,'lungs')+1)*(c.food<35 and 16 or 10)//10
elseif f=='ulcer'then return 30*(dO and 5 or 2)//2*(c.food<40 and 2 or 1)elseif f=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif f=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(c.job and c.job.tier==1 and 250 or 0)end
a.on('week',function()local c,Y=W(),a.st.day
if c.dead then return end
local cO,p=aA.clocks(),c.inj
if p then
local ay=a.year()<1943
if not p.c and(p.k=='cut'or p.k=='burn')and not(c.ill and c.ill.sev==2)and ai(100)<=(ay and 14 or 6)then
c.ill={sev=2,days=0,len=6}cA({'164','164'})
elseif not p.c and p.k=='cut'and c.ill and c.ill.sev==2 and ai(100)<=(ay and 16 or 5)then
aA.maim(ai(2)==1 and'arm'or'leg',{'165','165'})end
p.w=p.w-1
if p.w<=0 then
c.inj=nil
local k=p.k=='leg'and 2 or p.k=='arm'and 3
if not p.c and k and ai(100)<=30 then
c.stats[k]=math.max(1,c.stats[k]-1)cA({'166','166'},eG:get(p.k).n,E.STATS[k][1])else cA({'167','167'},eG:get(p.k).n)end
end
end
if ai(48000)<=a.risk(vI())then
local ay=E.age()>=65
return aA.kill(ay and'age'or'heart',ay and{'168','168'}or{'169','169'})
end
for C,f in ipairs(ri)do
local u=c.ail and c.ail[f]if not u then
local eZ=GF(c,f)if c.pred==f and((c.stress or 0)>=60 or c.food<30)then eZ=eZ+eZ//2 end
if ai(480000)<=a.risk(eZ)then aA.catch(f)end
elseif mz(u)then
elseif u.s==3 then
local v=eG:get(f)
E.fx({health=-1},f)if ai(1000)<=a.risk(v.d)then return aA.kill(f,{'16A','16A'})end
elseif ai(1000)<=(f=='tumor'and 40 or 13)then
local v=eG:get(f)u.s,u.v=u.s+1,true
cA({'{1}: {2}. {3}','{1}: {2}. {3}'},v.n,v.s,u.s==3 and{'16B','16B'}or{'16C','16C'})
end
end
if Y>=cO.next and not c.jail and not c.army then
local pU=c.ail and c.ail.heart
local O={}for z in('b_side b_gas b_river b_mush b_dog b_roof b_bone'):gmatch('%S+')do
local ad=cO.seen[z]if z=='b_side'and a.BodyParts.get(c,'appendix')==0 and ai(80)==1 or z~='b_side'and(not ad or Y-ad>6720)then O[#O+1]=z end
end
local z=pU and pU.s>=2 and not mz(pU)and ai(3)==1 and'b_heart'or not pU and E.age()>=48 and ai(9)==1 and'b_heart'or O[1]and a.Self.choose(O)if not z then cO.next=Y+60 elseif am.push(z,{})then cO.seen[z],cO.next=Y,Y+900+ai(900)end
end
FW(c)local fw=c.bond
if fw then
local S,b=c.job,a.st.towns[fw.town]if S and S.town==fw.town and S.plot==fw.plot then
fw.w=fw.w-1
if fw.w<=0 then c.bond=nil end
else
c.bond=nil
if w.isOpen(b,fw.plot)then
local K=math.min(c.cash,fw.fee*fw.w//8)
a.pay('hero',{b.id,w.at(b,fw.plot).pub and'gov'or'biz'},K,'study')a.news({'16D','16D'},0,a.money(K))end
end
end
end)local uG=E.newYear
function E.newYear()local c=W()
local xf,it=c.health,c.hurt
uG()if c.health==0 and xf>0 and c.hurt.age==100 then c.health,c.hurt=xf,it end
end
local ak=a.Day
local ev=ak.one
function ak.one()if not aA.stop and am.waiting()==0 then ev()end end
end
do
local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as,V,N,L,ag,G,ap=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local P=40
local Q={}a.Work=Q
local cz,dH,pT,b_=nil,0,nil,1
local rH=a.data(881,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")function Q.craftId(f)local l=f and rH:get(f.id)return l and l[1]or 10
end
local uP=a.data(918,8,8,nil)
local rt=a.data(926,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local u0=a.data(942,16,16,nil)local u_={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aG=a.data(958,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local rh=a.data(963,21,21,nil)local ii=a.data(984,0,29,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|r1:0E|r2:0F|r3:0G|r4:0H|r5:0I|r6:0J|r7:0K|r8:0L|tof:0M|te1:0N|te2:0O|te3:0P|te4:0Q|hc:0R|ht:0S|hcl:0T")local function bI()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local function rL(y)if type(y)=='string'then return d(y,y)end return G(y)end
function Q.resetTab()b_=1 end
local function iB(b,bl)local f=w.at(b,bl);return f and rH:get(f.id),f end
local AG={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}function Q.payPct(b,bl,bF)local l,f=iB(b,bl)if not f then return 100 end
local k=100+(AG[f.id]or 0)+(l and l[2]==3 and 5 or 0)local O=l and l[5+bF]return k+(O and l.rate and l.rate[bF*10+bl%#O+1]or 0)
end
function Q.title(b,bl,bF)local f=w.at(b,bl)return Q.postName(f and f.id,bl,bF,a.year())end
function Q.postName(z,bl,bF,cU)local l=z and rH:get(z)local O=l and l[5+bF]if not O then return a.cap(G(af.tier[bF].name))end
if l.was and bF==2 and cU<1912 then return rL(l.was)end
return rL(O[bl%#O+1])end
local function gp(l)return l and a.Body.craftName(l[1])or d(-975)end
local dC=E.boss
local function bO(cN,k,aN)if k>0 then
if cN~='world'then k=L(k,N(0,a.st.towns[cN[1]][cN[2]]))end
if k>0 then a.pay(cN,'hero',k,aN)end
elseif k<0 then
k=-L(-k,N(0,a.st.hero.cash))if k<0 then a.pay('hero',cN,-k,aN)end
end
return k
end
local function yp(c,bF)return V((c.skill-af.tier[bF].skill)//3,0,25)end
local function ju(c,S,na)local b=a.st.towns[S.town]local aH=E.pay(b,S.tier,S.plot)
if S.tier>=2 and b.scarcity then aH=aH+aH*b.scarcity//100 end
local q7=aH+a.Body.craftBonus(w.at(b,S.plot),aH)na=na or(a.st.wk and a.st.wk.tempo)or 2
local ip=na==3 and q7*15//100 or na==1 and-(q7//10)or 0
if a.Career.spec(c,S)then ip=ip+aH*5//100 end
return N(0,q7+q7*yp(c,S.tier)//100+ip+(S.plus or 0))end
function Q.shiftPay(c,S,na)local e9=ju(c,S,na)return e9//6+((S.wn or 0)%6<e9%6 and 1 or 0)end
Q.weekPay=ju
Q.week=bI
local function mG(k)local c=a.st.hero
k=L(100,c.skill+k)-c.skill
if k<=0 then return''end
c.skill=c.skill+k
return' '..gp(c.job and iB(a.st.towns[c.job.town],c.job.plot))..' +'..k..'.'end
local function bv(k)a.Self.fame(a.st.hero.town,k)end
local function im()if a.st.hero.dead then a.forget();s.home('dead');return true end end
local function an(u)local c,F=a.st.hero,{}local cN,az=dC()local o=(u.cash or 0)*P+(u.pay or 0)*(az or 420)//100
if o~=0 then
o=bO(cN or{c.town,'biz'},o,'bonus')if o~=0 then F[1]=(o>0 and'+'or'-')..ap(o>0 and o or-o)end
end
a.Self.apply(u,{as={en='energy',st='stress',hp='health',cash='_',pay='_',skill='_',raise='_'},why='work',parts=F})
local n=a.Self.words(F)if u.skill then n=n..mG((u.skill+1)//2)end
local S=c.job
if u.raise and S and(S.raises or 0)<6 then
S.plus,S.raises=(S.plus or 0)+u.raise*P,(S.raises or 0)+1
n=n..' '..ag(d(-4923),ap(ju(c,S)))
end
return(n:gsub('^ ',''))end
local function fi(bs)return bs<35 and 0 or bs<60 and 1 or bs<85 and 2 or 3 end
local Bh='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local function fd(z,ez,bJ)
local hg=a.Games
if hg and hg[z]then return hg[z](ez,bJ)end
local c=a.st.hero
bJ(V(20+c.skill*2//5+E.q(tonumber(Bh:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
function Q.caught(b,lf,eg,bY)local k=-bO({b.id,'gov'},-eg*P,'fine')
bv(-6)a.news({'1Cy','1Cy'},b.id,lf,ap(k))return ag(d(-4925),ap(k))end
local function qM(n,M,at,bM)cz={s=n,k=M,g=at,t=bM}s.go('work_done')end
local function cV(n,i)if n:find('$',1,true)and a.Story then n=a.Story.sums(n)end
if n:find('<',1,true)then
local d1=i.f
if d1==nil then d1=a.st.hero.sex==2 end
n=n:gsub('<(.-)|(.-)>',d1 and'%2'or'%1')end
if n:find('{',1,true)then
local C,az,C,f=dC()az=az or 420
n=n:gsub('{(%w)}',function(o)if o=='c'then return w.name(a.st.towns[i.c])
elseif o=='e'then return f and G(f.name)or''elseif o=='w'then return G(aG:get(i.kd)[1])elseif o=='m'then return type(i.m)=='number'and ap(i.m)or i.m or''elseif o=='q'or o=='h'then return G(rt:get(i.kd)[o=='q'and 2 or 3])elseif o=='1'then return ap(az*16//100)elseif o=='2'then return ap(az*8//100)elseif o=='3'then return ap(az*12//100)end
return tostring(i[o]or'')end)end
return n
end
local zj
local function gb(j)return{function(i)return cV(G(ii:get(i.id).o[j][1]),i)end,function(i)local D=ii:get(i.id).o[j]local c=a.st.hero
local u,at,yu=D[2],D[3],''if D.need and c.cash<D.need*P then a.note(ag(d(-256),ap(D.need*P)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then u,at=D.bad,D.bt end
if D.act then yu=zj(D.act,i)end
local n=u and an(u)or''at=yu..(at and cV(G(at),i)or'')return at..(n~=''and(at~=''and'\n'or'')..n or'')end}
end
local ie={gb(1),gb(2),gb(3)}for k=1,3 do
local D={}for j=1,k do D[j]=ie[j]end
am.def('wk'..k,{t=function(i)local v=ii:get(i.id);return G(i.t2 and v.t2 or v.t)end,x=function(i)return cV(G(ii:get(i.id).x),i)end,o=D})end
local y7=T.by.shift
local En=y7.run
y7.run=function(c,b,j,h)local S,eh=c.job,c.health
local cd=S.due
local n=En(c,b,j,h)if c.dead or c.job~=S then return n end
local r,q=bI(),a.st
if r.tempo==3 then c.energy=N(0,c.energy-8);E.fx({mood=-2})elseif r.tempo==1 and c.skill<af.tier[S.tier].top and a.rnd(10)==1 then c.skill=c.skill+1 end
S.wn=(S.wn or 0)+1
c.workDay=q.day
a.Career.shift(c,b)local l,f=iB(b,S.plot)if l and(l[1]==15 or l[1]==16)and a.weekday()==6 then bv(1)end
if S.due>cd and c.health>=eh then n=ag(d(-544),ap(S.due))end
if a.weekday()==3 and q.day-r.ev>=(q.detail==1 and 75 or q.detail==3 and 20 or 40)and am.waiting()==0 and a.rnd(100)<=40 and not(c.jail or c.army)then
local O={}for k=1,9 do if k~=r.ei then O[#O+1]=k end end
local bC=a.Self.choose(O,'wk')if am.push('wk3',{id='e'..bC,t2=l and l[2]==1 or nil})then r.ev,r.ei=q.day,bC end
end
return n
end
local tF=E.unfit
function E.unfit(bF,b,bl)local aj=tF(bF,b,bl)local l=b and bl and iB(b,bl)local h=l and l[5]if not aj and bF==2 and(h=='lorry'or h=='bus'or h=='train')then
aj=a.BodyParts.able(a.st.hero,h=='train'and'see'or'drive')
if aj then return aj end
end
if aj or bF<3 then return aj end
local bT=bF==4 and 208 or 40
local y3=a.st.hero.shifts//6+N(0,E.age()-22)*26
if y3<bT then return ag(d(-4926),bT-y3)end
end
local dL=T.by.apply
local qi,Ei=dL.test,dL.run
dL.test=function(c,b,j,h)if c.mayor then return d(-4927)end
if c.jail then return d(-4928)end
local f=w.at(b,h.plot)if f and c.traits and c.traits.record and(f.id=='court'or f.id=='bank'or f.id=='police'or f.id=='townhall')and a.st.day-(c.freed or c.day0)<1008 then
return d(-4929)
end
return qi(c,b,j,h)end
dL.run=function(c,b,j,h)local n=Ei(c,b,j,h)local S=c.job
if S and S.since==a.st.day and S.plot==h.plot and S.tier==h.tier and S.due==0 then
return ag(d(-4930),Q.title(b,h.plot,h.tier),G(w.at(b,h.plot).name),ap(ju(c,S)))
elseif c.tried[E.vacancyKey(b,h)]then
local uk=not c.hasRec and d(-4931)or c.shifts<72 and d(-4932)or d(-4933)if(c.dress or 0)<=50 then uk=uk..d(-4934)end
return n..' '..uk..'.'end
return n
end
local yF=T.by.raise
local Em=yF.run
yF.run=function(c,b)local bF=c.job.tier
local n=Em(c,b)local S=c.job
if S.tier~=bF then a.Bio.post(c);return ag(d(-4935),Q.title(b,S.plot,S.tier),ap(ju(c,S)))end
return n
end
local El=E.night
function E.night(cZ)local q,c=a.st,a.st.hero
local S,r=c.job,q.wk
local cd=S and S.due or 0
if S and((S.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then c.did.shift=q.day end
El(cZ)if cd>0 and q.day%7==6 then dH=dH+cd end
end
local function xb()local q,c,r=a.st,a.st.hero,bI()local S=c.job
if not(S and S.town==c.town and iB(q.towns[S.town],S.plot))then return d(-463)end
if q.day-r.hl<7 and not r.hc then return ag(d(-4936),N(1,7-(q.day-r.hl)))end
if c.energy<20 then return d(-4937)end
end
function Q.hard()local aj=xb()if aj then return a.note(aj)end
local q,c,r=a.st,a.st.hero,bI()local M=r.hc or iB(q.towns[c.job.town],c.job.plot)[3]
c.energy=c.energy-8
r.hc,r.hl,r.hn=nil,q.day,N(r.hn,q.day+14+a.rnd(14))fd(M,{lv=c.skill<30 and 1 or c.skill<60 and 2 or 3,hard=true},function(bs)local n=fi(bs)if#r.log<4 and(n==3 and a.rnd(2)==1 or n==0 and a.rnd(3)==1)then r.log[#r.log+1]={k=M,s=n,d=q.day+15+a.rnd(40)}end
r.hk=r.hk+1
local at=''local cN,az=dC()if cN then
local k=n>0 and bO(cN,N(P,az*({4,9,16})[n]//100),'bonus')or 0
if k>0 then at=ag(d(-4938),ap(k))end
at=at..mG(({1,1,2,4})[n+1])if n==0 then E.fx({mood=-8});at=at..d(-4939)end
if n==3 then
E.fx({mood=8});bv(2);r.h3=r.h3+1
at=at..d(-4940)if r.h3%5==0 then c.hasRec=true;at=at..d(-4941)end
end
end
qM(n,M,at)
end)end
local function tD(b)local F,fa,gz,Y={},{},a.month(),a.st.day
for f=1,24 do
local j=a.hash(a.st.seed,Y,b.id*37+f,981)%#u_+1
if not fa[j]then
fa[j]=true
local n=u_[j]local A,bT=tonumber(n:match('^%d+'))or 0,n:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and gz>=i and gz<=e or i>e and(gz>=i or gz<=e))and(n:sub(1,1)=='d')==(#F==3)and(not bT or w.count(b,bT)>0)then
F[#F+1]=j
if#F==4 then break end
end
end
end
return F
end
local function w4(b,B)return N(2*P,E.pay(b,1)//6*B[6]//10)end
local function bE(b,aH)return aH+(w.count(b,'police')>0 and 8 or 0)-E.q(6)*2-E.q(3)*2 end
local function w3(j,gB)local q,c,b,r=a.st,a.st.hero,E.town(),bI()local B=u0:get(j)if r.gig==q.day then return a.note(d(-4942))end
if c.energy<B[5]+6 then return a.note(d(-4943))end
if q.min+B[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,c.energy=q.day,q.min+B[4],c.energy-B[5]
E.fx({food=-5})local function bJ(bs)local n=gB and 1 or fi(bs)local v=B[8]local k=bO({b.id,'biz'},w4(b,B)*({25,75,100,135})[n+1]//100,'gig')local at=k>0 and ag(d(-4944),ap(k))or d(-4945)
at=at..(n>0 and mG(n)or'')if n==3 then
E.fx({mood=6})if not v then bv(2);at=at..d(-4940)end
end
if v then
if a.rnd(100)<=bE(b,v[2]+(n==0 and 14 or n==3 and-8 or 0))then at=at..d(-4946)..(Q.caught(b,v[1],v[3],v[4])or'')
else at=at..d(-4947)end
end
a.news({'1DK','1DK'},b.id,B[1])qM(n,B[3],gB and d(-4949)..' '..at or at,G(B[1]))
end
if gB then return bJ(0)end
fd(B[3],{lv=c.skill>=45 and 3 or c.skill>=15 and 2 or 1,dark=B[8]and true or nil},bJ)end
as.gigs=function()local q,c,b,r=a.st,a.st.hero,E.town(),bI()local e={{'h',d(-4950)},{'s',w.name(b)..d(-4951)},
{'t',r.gig==q.day and d(-4952)or d(-4953)}}
for C,j in ipairs(tD(b))do
local B=u0:get(j)local v=B[8]local eZ=v and bE(b,v[2])e[#e+1]={'s',G(B[2])..' '..a.span(B[4])..d(-4954)..B[5]..' · '..G(rt:get(B[3])[4])..(v and d(-4955)..(eZ<12 and d(-4956)or eZ<22 and d(-4957)or d(-4958))or'')}
e[#e+1]={'b',G(B[1]),function()w3(j)end,d(-4959)..ap(w4(b,B)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-4960),function()w3(j,true)end}end
end
local x5=w.find(b,'odd')
if#x5>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-4961)}for C,j in ipairs(x5)do
local aj,r=T.can(T.by.odd,j),T.season(b,j)e[#e+1]={'b',G(r[3]),function()T.run(T.by.odd,j);im()end,G(w.at(b,j).name)..' · '..ap(T.ODD*r[5]//100)..((r[9]or 0)>0 and d(-4962)or''),aj}
end
end
return e
end
local function hv(au)local c,r=a.st.hero,bI()if c.town==au then return true end
local br,ar,mj,c9
for C,l in ipairs(J.roadsOf(c.town))do if l[1]==au or l[2]==au then br=l end end
if not br then return false,d(-670)end
for C,A in ipairs(J.MODES)do
local aF,x=J.leg(br,A)if aF and(not ar or aF<ar)then ar,mj,c9=aF,A,x end
end
local cN=dC()or'world'local vH=bO(cN,c9,'fare')local ac,aN=T.run(T.by.go,nil,{to=au,mode=mj})if not ac or c.town~=au then
if vH>0 then a.pay('hero',cN,L(vH,c.cash),'fare')end
return false,aN
end
if mj.tag and a.st.day>=r.road and am.waiting()==0 and a.rnd(100)<=55 and not c.dead then
local f=a.rnd(8)if f==r.rl then f=f%8+1 end
if am.push(f==5 and'wk2'or'wk3',{id='r'..f,c=au})then r.rl,r.road=f,a.st.day+6 end
end
return true
end
local function q2(o)
local c=a.st.hero
if not o.on and c.town==o.c then
o.on,o.e=true,a.st.day+o.days
bO(dC()or'world',o.m,'trip')end
end
local function zO(i)local r,c=bI(),a.st.hero
r.tno=0
local o={c=i.c,h=c.town,k=i.kd,s=a.st.day,e=a.st.day+i.n+3,days=i.n,p=0,n=5+i.n//2,d=-1,u={},m=i.m}
r.trip=o
local ac=hv(i.c)q2(o)return G(aG:get(i.kd)[2])..' '..(o.on and d(-4963)or d(-4964))
end
zj=function(aC,i)local r,c=bI(),a.st.hero
if aC=='go'then return zO(i)elseif aC=='more'then
if a.rnd(100)<=51+E.q(5)*10 then i.m=i.m+N(P,i.m*6//10)else E.fx({mood=-4})end
return ag(d(-4965),ap(i.m))..zO(i)..' '
elseif aC=='no'then
r.tno=r.tno+1;r.tn=a.st.day+45*r.tno
return r.tno>1 and d(-4966)or''end
r.hc=i.kd
return''end
local function w6(o)local p=o.p*10//o.n;return p<6 and 1 or p<10 and 2 or p<15 and 3 or 4 end
local function Gc()local r,c,q=bI(),a.st.hero,a.st
local o,S=r.trip,c.job
local t=w6(o)r.trip,r.tc=nil,(r.tc or 0)+1
local n=''if o.g then
for C,g in ipairs(c.pp)do if g.town==o.h then g.rel=V(g.rel+3,0,100)end end
E.fx({mood=4})n=d(-4967)
end
if S then
local cN,az=dC()local k=bO(cN,az*({0,10,25,45})[t]//100,'bonus')if k>0 then n=n..ag(d(-4968),ap(k))end
local cB=({0,1,3,6})[t]+(o.k=='study'and t>1 and 3 or 0)if cB>0 then n=n..mG(cB)end
if t==4 or t==3 and o.k=='study'then n=n..' '..an({rec=1,raise=t==4 and 3 or 2})
elseif t==1 then E.fx({mood=-10});r.tn=q.day+90 end
end
a.news(t==1 and{'1Df','1Df'}or t==2 and{'1Dg','1Dg'}or t==3 and{'1Dh','1Dh'}or{'1Di','1Di'},c.town)
am.push('wk1',{id='te'..t,c=o.c,m=n})end
local function Gb(j)local r,c,q=bI(),a.st.hero,a.st
local o,i=r.trip,rh:get(j)if q.day>o.e then return a.note(d(-4973))end
if c.energy<i[3]+4 then return a.note(d(-4974))end
if q.min+i[2]*60>a.DAY then return a.note(d(-466))end
local u,at,ao=i[6],i[7],i[4]if u.gift and c.cash<4*P then return a.note(ag(d(-256),ap(4*P)))end
q.min,c.energy,o.u[j]=q.min+i[2]*60,c.energy-i[3],1
if i[5]>0 and a.rnd(100)>57+E.q(i[5])*10 then u,at,ao=i[8]or{},i[9],0 end
local n=G(at)local b=q.towns[o.c]if u.pal then
local aw=_.chance(b,w.find(b,'bed')[1]or 1,100)if aw then n=n..ag(d(-4975),_.name(aw))end
elseif u.bribe then
local k=bO({b.id,'biz'},(8+a.rnd(10))*P,'bribe')E.fx({mood=-8});n=n..' +'..ap(k)..'.'if a.rnd(100)<=25 then n=n..d(-4976)..(Q.caught(b,{'1Dn','1Dn'},90,14)or'')end
elseif u.gift then bO({b.id,'biz'},-4*P,'gift');o.g=1
else
local l=an(u)if l~=''then n=n..' '..l end
ao=u.p or ao
end
if ao~=0 then
o.p=N(0,o.p+ao)if ao>0 then o.d=q.day end
n=n..ag(d(-4978),(ao>0 and'+'or'')..ao)end
a.note(n)end
as.mission=function()local q,c,r=a.st,a.st.hero,bI()local o=r.trip
local e={{'h',d(-4979)}}if not o then e[2]={'t',d(-4980)};return e end
q2(o)local hm=q.towns[o.c]
e[2]={'s',w.name(hm)..', '..G(aG:get(o.k)[1])..d(-4981)..N(0,o.e-q.day)}e[3]={'img',30,function(t,h,m,hD)s.bold(h,m,d(-4982),19)local bj=280//o.n
for f=1,o.n do
local a8=h+104+(f-1)*bj
if f<=o.p then s.fill(a8,m+4,bj-5,14)else t:rect(a8,m+4,bj-5,14)end
end
s.bold(h+hD-50,m,o.p..'/'..o.n,19)end}local ab=function()local ac,aN=hv(o.h)if im()then return end
if ac then Gc();s.back()elseif aN then a.note(aN)end
end
if not o.on then
e[4]={'t',ag(d(-4983),w.name(hm))}
e[5]={'b',d(-669),function()local ac,aN=hv(o.c);if im()then return end;q2(o);if not ac and aN then a.note(aN)end end}e[6]={'b',d(-2303),function()r.trip=nil;s.back()end}return e
end
if c.town==o.c then
e[4]={'t',G(aG:get(o.k)[2])..d(-4984)}
for j=1,rh.n do
local i=rh:get(j)if not i[10]or i[10]==o.k then
local fa=o.u[j]e[#e+1]={'s',fa and d(-4985)or i[2]..d(-4986)..i[3]..(i[4]~=0 and d(-4987)..(i[4]>0 and'+'or'')..i[4]or'')..(i[5]>0 and d(-4988)or'')}
e[#e+1]={'b',cV(G(i[1]),o),function()Gb(j)end,nil,fa and''or nil}end
end
else e[4]={'t',c.town==o.h and d(-4989)or d(-4990)}end
local t=w6(o)e[#e+1]={'b',d(-4991)..(t==1 and d(-4992)or t==2 and d(-4993)or t==3 and d(-4994)or d(-4995)),ab,nil,nil}if t<3 and q.day<o.e then e[#e+1]={'s',d(-4996)}end
return e
end
local nr={lorry=3,bus=2,train=1}function Q.mode()local c=a.st.hero
local S=c.job
if not S or S.tier<2 then return end
local l=iB(a.st.towns[S.town],S.plot)local h=l and l[5]if not h then return end
if nr[h]then return S.tier==2 and not(l.was and a.year()<1912)and h or nil end
return'call',h
end
local function Fc(b,bL)local R={}for C,l in ipairs(J.roadsOf(b.id))do if bL~='train'or l[4]==1 then R[#R+1]=l end end
table.sort(R,function(i,e)if i[3]~=e[3]then return i[3]<e[3]end return i[1]+i[2]<e[1]+e[2]end)local k=#R
if k>3 then R={R[1],R[(k+1)//2],R[k]}end
if bI().rn<6 and#R>2 then R[3]=nil end
return R
end
local function t4(aF,gN)local q,c=a.st,a.st.hero
if c.ill then return d(-540)end
if c.energy<30 then return d(-4997)end
if q.min>600 or q.min+aF>a.DAY then return d(-4998)end
if not gN and(c.did.shift==q.day or a.weekday()==7)then return d(-468)end
end
local function sk()local q,c=a.st,a.st.hero
local S=c.job
if S and c.did.shift~=q.day and a.weekday()<=6 then
c.did.shift,c.shifts,c.workDay=q.day,c.shifts+1,q.day
a.Career.shift(c,q.towns[S.town])a.Story.shift(c.town)S.due,S.wn=S.due+Q.shiftPay(c,S),(S.wn or 0)+1
end
end
local function yW(au,bP,bL,gN)local q,c,r=a.st,a.st.hero,bI()local aF=bP*nr[bL]+20
local aj=t4(aF,gN)if aj then return a.note(aj)end
local a_=c.town
fd('run',{m=bL,km=bP},function(bs)local cE,fQ,dG=N(0,70-bs)*aF//100,V(50+bs//2+a.rnd(12),0,100),''
q.min=q.min+aF
c.energy=N(5,c.energy-E.tire(15+aF//30))E.fx({food=-aF//40})if bs<18 and a.rnd(100)<=35 then
fQ,cE=N(0,fQ-35),cE+50
if a.rnd(100)<=5 then
c.health,c.hurt,r.run=0,{work=100},nil
a.news({'1E7','1E7'},0)
E.die()return im()end
E.fx({health=-L(20,N(0,c.health-10))},'work')dG=d(-5000)end
c.town,c.seen[au]=au,true
sk()local o=r.run
if not gN then
local C,az=dC()r.run={h=a_,to=au,m=bL,km=bP,late=cE,load=fQ,day=q.day,pay=N(3*P,(az or 420)*(10+aF*16//600)//100)}
bO(dC()or'world',40,'trip')return a.note(dG..ag(d(-5001),w.name(q.towns[au]))..(cE>5 and ag(d(-5002),cE)or d(-5003))..'.')end
cE,fQ=cE+o.late,(fQ+o.load)//2
local t=3-(cE>10 and 1 or 0)-(cE>45 and 1 or 0)-(cE>120 and 1 or 0)-(fQ<75 and 1 or 0)-(fQ<45 and 1 or 0)if t<0 then t=0 end
local k=bO(dC()or{au,'biz'},o.pay*({20,60,100,135})[t+1]//100,'wages')r.run,r.rn=nil,r.rn+1
local n=dG..(t==0 and d(-5004)or t==1 and d(-5005)or t==2 and d(-5006)or d(-5007))
..' '..(cE>5 and ag(d(-5008),cE)or d(-5009))..'. '..(bL=='lorry'and d(-5010)or bL=='bus'and d(-5011)or d(-5012))..': '..fQ..'%. '
..ag(d(-5013),ap(k))..mG((2+t)//2)if r.rn%6==0 and r.rn<=18 then n=n..d(-5014)end
a.news({'1EN','1EN'},au,w.pair(q.towns[o.to]),ap(k))
qM(t,'run',n)if a.Echo and a.rnd(100)<=30 then a.Echo.push('rn_'..(bL=='train'and 5+a.rnd(2)or a.rnd(5)),{})end
end)end
local function jN()local q,c,r=a.st,a.st.hero,bI()if c.energy<15 then return a.note(d(-5016))end
if q.min+240>a.DAY then return a.note(d(-466))end
local C,az,b=dC()local M=iB(b,c.job.plot)[3]q.min,r.rest=q.min+240,q.day+10
c.energy=N(5,c.energy-E.tire(20))fd(M,{lv=c.skill<30 and 1 or c.skill<60 and 2 or 3,call=true},function(bs)
local n=fi(bs)local k=bO(dC()or'world',N(3*P,az*6//100)*({20,60,100,135})[n+1]//100,'wages')if n>1 then bv(n-1)end
qM(n,M,ag(d(-5013),ap(k))..mG((2+n)//2))end)end
as.run=function()local q,c,r=a.st,a.st.hero,bI()
local o=r.run
if o and c.town~=o.to then r.run=nil;o=nil end
if o then
local bP,bL=o.km,o.m
return{{'h',w.name(q.towns[o.h])..' — '..w.name(q.towns[o.to])},{'t',ag(d(-5017),w.name(q.towns[o.to]))},
{'b',d(-5018),function()yW(o.h,bP,bL,true)end,a.span(bP*nr[bL]+20),t4(bP*nr[bL]+20,true)},{'b',d(-5019),function()s.home('place')end}}end
local bL,bG=Q.mode()local e={{'h',bL=='call'and d(-5020)or d(-5021)}}
local S=c.job
if not bL or S.town~=c.town then e[2]={'t',d(-463)};return e end
local b=q.towns[S.town]if bL=='call'then
if q.day<r.rest then e[2]={'t',ag(d(-5022),r.rest-q.day)}
else
e[2]={'t',a.cap(rL(bG))..'.'}e[3]={'b',d(-5023),jN,a.span(240)}end
e[#e+1]={'s',d(-5024)}
return e
end
e[2]={'s',d(-5025)..r.rn}local R=Fc(b,bL)local C,az=dC()for C,l in ipairs(R)do
local au=l[1]==b.id and l[2]or l[1]local aF=l[3]*nr[bL]+20
e[#e+1]={'s',l[3]..d(-5026)..a.span(aF)..' · '..(bL=='lorry'and d(-5027)..G(uP:get(a.hash(q.day,au,5)%uP.n+1))
or bL=='train'and d(-5028)or d(-5029))}e[#e+1]={'b',w.name(q.towns[au]),function()yW(au,l[3],bL)end,ap(N(3*P,az*(10+aF*16//600)//100)),t4(aF)}
end
e[#e+1]=#R==0 and{'t',d(-5030)}or{'s',d(-5031)}
return e
end
local uM={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local function Fg(t,h,m,r)local l=cz
local n,a9,bo=l.s,h+r//2,m+78
local function ad(j,qx)return a9+uM[j%16+1]*qx//64,bo+uM[(j+12)%16+1]*qx//64 end
local function d8(qx)local g={}
for j=0,16 do g[#g+1],g[#g+2]=ad(j,qx)end
t:polyline(g)end
if l.t then s.mid(h,r,m,l.t,17)end
if n==0 then
for u=-1,1,2 do
local i,j,D=a9+u*40,a9+u*9,a9+u*78
for f=0,4 do t:line(i-24,bo-40+f*18+u*3,i+24,bo-40+f*18+u*3)end
t:polyline({D,bo-60+u*4,j+u*4,bo-60-u*4,j-4,bo-40,j+5,bo-22,j-5,bo-4,j+6,bo+14,j-4,bo+32,j+3,bo+54,D,bo+58+u*4,D,bo-60+u*4})
end
else
for p=0,4 do t:polyline({a9-19,bo-8+p,a9-6,bo+8+p,a9+22,bo-22+p})end
d8(33);d8(37)if n==3 then d8(42)end
for j=0,15 do
if j~=4 and j~=12 then
if n>=2 then
local b0,cb=ad(j,52)local a8,a5=ad(j+(j>4 and j<12 and 1 or-1),60)local ce,ck=(a5-cb)//4,(b0-a8)//4
t:polyline({b0,cb,(b0+a8)//2+ce,(cb+a5)//2+ck,a8,a5,(b0+a8)//2-ce,(cb+a5)//2-ck,b0,cb})
end
if n==3 and(j>6 and j<15 or j<2)then local b0,cb=ad(j,68);local a8,a5=ad(j,76);t:line(b0,cb,a8,a5)end
end
end
for u=-1,1,2 do t:polyline({a9+u*4,bo+36,a9+u*22,bo+32,a9+u*34,bo+70,a9+u*23,bo+64,a9+u*17,bo+74,a9+u*4,bo+36})end
end
s.mid(h,r,m+160,l.k=='run'and''or n==0 and d(-5032)or n==1 and d(-5033)or n==2 and d(-5034)or d(-5035),26,true)
end
as.work_done=function()local l=cz
local e={}if l then e[1]={'img',196,Fg};e[2]={'t',l.g}else e[1]={'h',d(-919)}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-1055),function()cz=nil;s.back()end}return e
end
local function eB(z,j,h,aS,eR)
local i=T.by[z]return{'b',aS or G(i.name),function()T.run(i,j,h);im()end,eR,(T.can(i,j,h))}end
local function ia()return s.tabs({d(-5036),d(-5037),d(-5038),d(-5039)},b_,function(j)b_=j end)end
local function xB(e,b,fS)local q=a.st
local R=E.leads(b,fS)for C,u in ipairs(R)do
local p,ar=q.towns[u.id],u.best
e[#e+1]={'s',w.name(p)..d(-5040)..a.span(u.mins)..' · '..G(w.at(p,ar.plot).name)..d(-5041)..u.n}
e[#e+1]={'b',Q.title(p,ar.plot,ar.tier),function()s.go('trip',u.id)end,ap(ju(a.st.hero,{town=p.id,plot=ar.plot,tier=ar.tier}))..d(-818)}end
if#R==0 then e[#e+1]={'t',d(-5042)}end
return e
end
as.work=function()local q,c,b,r=a.st,a.st.hero,E.town(),bI()local e={{'h',d(-919)},ia()}if b_==4 then
e[3]={'t',d(-5043)}if c.paper~=q.day//7 then
e[4]={'s',d(-5044)}e[5]=T.by.paper and eB('paper')or{'b',d(-5045),s.link('press')}return e
end
return xB(e,b,15)end
local S=c.job
if S then
local hR=q.towns[S.town]
local l,f=iB(hR,S.plot)local dx=yp(c,S.tier)e[#e+1]={'t',Q.title(hR,S.plot,S.tier)..' · '..(S.tier==4 and d(-5046)or S.tier==3 and d(-5047)or S.tier==2 and d(-5048)or d(-5049))}
e[#e+1]={'s',G(f.name)..(hR~=b and', '..w.name(hR)or'')..' · '..ap(ju(c,S))..d(-818)..(dx>0 and' (+'..dx..'%)'or'')}e[#e+1]={'s',gp(l)..': '..c.skill..'/100 · '..ag(d(-5050),S.wn or 0,ap(S.due),S.miss)}
e[#e+1]=eB('shift')e[#e+1]={'g',{d(-5051),s.link('career')},{d(-5052),s.link('team')}}e[#e+1]={'b',d(-5053),s.link('trade_skill')}if r.run or Q.mode()then e[#e+1]={'b',r.run and d(-5054)or Q.mode()=='call'and d(-5055)or d(-5021),s.link('run')}end
if l and hR==b then e[#e+1]={'b',(q.day-r.hl>=7 or r.hc)and d(-4907)or d(-5056),Q.hard,nil,xb()}end
local dV=E.nextTier(f,S.tier)if dV and hR==b then e[#e+1]=eB('raise',nil,nil,d(-5057)..Q.title(hR,S.plot,dV),ap(ju(c,{town=hR.id,plot=S.plot,tier=dV,plus=S.plus}))..d(-818))end
if r.trip then e[#e+1]={'b',d(-4979),s.link('mission')}end
e[#e+1]={'g',{d(-5058),s.link('week_plan')},{d(-5059),function()s.ask(d(-5060),d(-5061),d(-5062),function()return(select(2,T.run(T.by.quit)))end)end}}
elseif q.civ and q.civ.of and q.towns[q.civ.of.c]then
local X=q.civ.of
e[#e+1]={'t',E.post(c)..d(-5063)}e[#e+1]={'s',ag(d(-5064),ap(a.Civic.salary(q.towns[X.c])),X.left)}
e[#e+1]={'b',d(-5065),s.link('office')}return e
else
e[#e+1]={'t',ag(d(-5066),G(af.edu[c.edu+1]),c.skill)}end
e[#e+1]={'gap',6}local oH,h7=E.vacancies(b),0
for C,y in ipairs(oH)do
local l,f=iB(b,y.plot)local fQ=y.tier>=3 and 1 or l and l[2]or 2
if(f.cat=='civic'and f.pub and 3 or(y.tier>=3 or fQ==1)and 2 or 1)==b_ then
h7=h7+1
e[#e+1]={'s',G(f.name)..' · '..(fQ==3 and d(-5067)or fQ==2 and d(-5068)or d(-5069))
..d(-5070)..G(af.edu[af.tier[y.tier].edu+1])..' · '..gp(l)}e[#e+1]=eB('apply',nil,y,Q.title(b,y.plot,y.tier),ap(ju(c,{town=b.id,plot=y.plot,tier=y.tier}))..d(-818))end
end
if h7<=1 then
e[#e+1]={'t',h7==0 and d(-5071)
or d(-5072)}xB(e,b,2)end
e[#e+1]={'b',d(-5073),s.link('gigs')}return e
end
local qh=s.go
function s.go(ah,cs)
local q=a.st
local c=q and q.hero
local S=c and c.job
if ah=='trip'and S and type(cs)=='number'and S.town==c.town and cs~=c.town and(S.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not c.dead then ah='job_leave'end
return qh(ah,cs)
end
as.job_leave=function(au)local q,c=a.st,a.st.hero
local S=c.job
local hm=q.towns[au]local e={{'h',d(-5074)}}local function hT()s.back();qh('trip',au)end
if not hm then e[2]={'b',d(-772),s.back};return e end
if not S then e[2]={'b',d(-1055),hT};return e end
local hR=q.towns[S.town]e[2]={'t',Q.title(hR,S.plot,S.tier)..' ('..G(w.at(hR,S.plot).name)..')'}e[3]={'t',ag(d(-5075),ap(ju(c,S)),w.name(hm))}
e[4]={'b',ag(d(-5076),ap(a.Funds.net(hR,S.due))),function()E.lose({'09n','09n'});hT()end}local aE=(S.wks or 0)>=1 or S.tier>=2 or c.hasRec
e[5]={'b',d(-5077),function()S.leave=q.day+7;hT()end,nil,not aE and d(-5078)or nil}e[6]={'b',d(-5079),function()s.back()end}
return e
end
local ak=a.Day
local function wf()cz,dH,pT,b_=nil,0,nil,1;a.Plan.running=nil end
a.on('load',wf)a.on('begin',function()wf()a.st.wk=nil
end)local function hl(l,db)local c,r=a.st.hero,bI()if c.dead then a.forget();s.home('dead');return end
r.rem=l.want-l.n
l.stop,l.paid,l.ru=db,dH,a.ru
l.balance,l.diff=c.cash,c.cash+c.bank-l.cash
l.done,l.skill,l.after=c.shifts-l.sh,c.skill,{c.health,c.energy,c.food,c.mood}l.tasks=(a.Plan.get().count or 0)-l.tasks0
l.press=c.stress or 0
r.pending=nil
if l.want>1 then
local i=c.reviews or{}c.reviews=i
if i[1]and i[1][1]==l.day then table.remove(i,1)end
table.insert(i,1,{l.day,l.n,l.diff,c.health-l.hl,c.mood-l.md,c.skill-l.sk,l.press-(l.stress or 0)})i[7]=nil
end
r.report=l
a.save()if l.want==1 then
if not a.saveError then a.note((db and db..' 'or'')..a.dateText()..' · '..a.Funds.signed(l.diff)
..(l.done>0 and d(-5080)or''))end
elseif s.stack[#s.stack][1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function nx(q,l)if q~=a.st then return end
local c,r,aA=q.hero,bI(),a.Body
local db
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
for C=1,L(l.want-l.n,7)do
if am.waiting()>0 or q.story and q.story.pend and not q.story.off then
db=d(-5081);break
end
local Y,cw,S,ab=q.day,c.ill,c.job,c.home
if l.want>1 then
local g=a.Plan.get()
if g.auto and cw then
local i=T.by.doctor
if cw.sev==2 or c.army or c.jail or q.way or T.can(i)or c.cash-T.costOf(i,E.town(),T.place(i))<g.floor or not T.run(i)or c.ill then
db=d(-5082);break
end
l.visits=(l.visits or 0)+1
if am.waiting()>0 or c.dead then break end
end
if g.quiet then a.Plan.running=l end
end
if a.Plan.running then
local ac,dm=pcall(ak.one)a.Plan.running=nil
if not ac then error(dm)end
else ak.one()end
l.n=l.n+q.day-Y
db=c.dead and''or q.day==Y and d(-5083)
or c.ill and(not cw and(l.want==1 or not a.Plan.get().auto)or c.ill.sev==2 and l.want>1)and d(-5084)or S and not c.job and d(-5085)or ab and not c.home and d(-5086)
or c.food<=0 and d(-5087)or pT or aA.stop~=''and aA.stop or(l.want>1 and a.Plan.stop(c))or nil
if not db and not E.works(c)and c.cash<20*P and q.day>=(r.pd or 0)and not(c.jail or c.army)then
r.pd=q.day+14
db=d(-5088)
end
if db or am.waiting()>0 or c.army or q.way then break end
end
aA.stop=nil
if db or l.n>=l.want or am.waiting()>0 or c.army or q.way then return hl(l,db)end
l.paid=dH
r.rem,r.report=l.want-l.n,nil
if not a.save()then return end
local function jo()if s.busyGo~=jo then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local ac,dm=a.Log.call('plan',nx,q,l)if not ac then a.err=dm;a.note(tostring(dm))end
if not s.busy and not c.dead then a.Story.tick();am.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5089)..' '..l.n,jo
if ctx.after then
local ac,y,dm=pcall(ctx.after,ctx,30,jo)if ac and y~=false and not dm then return end
end
jo()end
function ak.live(k,jo)local q,c=a.st,a.st.hero
if not c or c.dead or s.busy or k<=0 then return end
dH,pT,a.Body.stop=0,nil,nil
local r=bI()
local l=jo and(r.pending or r.report)if l and l.want-l.n==k and l.day+l.n==q.day then
dH=l.paid or 0
l.inflow=(l.inflow or 0)+(l.pauseinflow or 0)l.outflow=(l.outflow or 0)+(l.pauseoutflow or 0)l.pauseinflow,l.pauseoutflow=nil,nil
else
l={stress=c.stress or 0,want=L(28,k),n=0,cash=c.cash+c.bank,hl=c.health,en=c.energy,fd=c.food,
md=c.mood,sk=c.skill,sh=c.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=l,nil
nx(q,l)end
local function mN(t,h,m,hD)local r=bI()local bj=(hD-12)//3
for j=1,3 do
s.btn(h+(j-1)*(bj+6),m,bj,42,j==1 and d(-5090)or j==2 and d(-5091)or d(-5092),function()r.tempo=j end,nil,r.tempo==j)
end
end
as.week_plan=function()local q,c,b,r=a.st,a.st.hero,E.town(),bI()local S,ab=c.job,c.home
local x=a.Funds.forecast()local e={{'h',d(-5058)},{'b',d(-5093),s.link('budget'),a.Funds.signed(x.net)},
{'s',a.F(d(-5094),ap(x.pay),ap(x.rent),ap(x.food))},{'s',a.F(d(-5095),x.shifts)}}
if x.living>0 then e[#e+1]={'b',d(-5096),s.link('living'),ap(x.living)}end
if x.short then e[#e+1]={'s',d(-5097)}end
if S then
e[#e+1]={'img',50,mN}
e[#e+1]={'s',r.tempo==1 and d(-5098)or r.tempo==3 and d(-5099)or d(-5100)}local kB=ab and ab.town==b.id and 100 or a.winter()and 40 or 60
local al=E.tire(45,S.tier==1)+(r.tempo==3 and 8 or 0)e[#e+1]={'s',a.F(d(-5101),al,kB)}else e[#e+1]={'g',{d(-5102),s.link('work')},{d(-4950),s.link('gigs')}}end
a.Plan.rows(e)if r.rem>0 then e[#e+1]={'b',d(-5103)..r.rem,function()ak.live(r.rem,true)end}end
e[#e+1]={'g',{d(-5104),function()ak.live(7)end},{d(-5105),function()ak.live(28)end}}
if r.report then e[#e+1]={'b',d(-5106),s.link('week_report')}end
return e
end
as.week_report=function()local c,r=a.st.hero,bI()local l=r.report
local e={{'h',l and ag(d(-5107),l.n)or d(-5108)}}if l then
if l.stop and l.stop~=''then e[#e+1]={'note',l.ru==a.ru and l.stop or d(-5109)}end
e[#e+1]={'b',d(-5110),s.link('budget'),a.Funds.signed(l.diff)}e[#e+1]={'s',a.F(d(-5111),l.done,ap(l.paid),l.tasks)}
if l.inflow or l.outflow then e[#e+1]={'s',ag(d(-5112),ap(l.inflow or 0),ap(l.outflow or 0))}end
if l.visits or l.minor then e[#e+1]={'s',ag(d(-5113),l.visits or 0,l.minor or 0)}end
if l.press then e[#e+1]={'s',d(-301)..' '..(l.stress or 0)..' → '..l.press}end
if l.skill>l.sk then e[#e+1]={'s',d(-2560)..(l.skill-l.sk)}end
local function bT(aS,bx,ca)e[#e+1]={'bar',aS..(bx~=ca and(bx>ca and' +'or' ')..bx-ca or''),bx}end
bT(d(-457),l.after[1],l.hl);bT(d(-4271),l.after[2],l.en)bT(d(-4273),l.after[3],l.fd);bT(d(-5114),l.after[4],l.md)if c.ill then
e[#e+1]={'t',d(-5115)}
e[#e+1]={'b',d(-4447),s.link('clinic')}elseif not E.works(c)then e[#e+1]={'b',d(-919),s.link('work')}elseif c.food<35 then e[#e+1]={'b',d(-455),function()s.go('cat','food')end}end
if r.rem>0 then e[#e+1]={'b',d(-5116)..r.rem,function()ak.live(r.rem,true)end}end
end
e[#e+1]={'b',d(-5117),function()s.back()end}return e
end
a.on('week',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local r,Y,S=bI(),q.day,c.job
local l,b
if S then
b=q.towns[S.town]l=iB(b,S.plot)if(S.wn or 0)>=3 then
local k=(S.wks or 0)+1
S.wks=k
if k%4==0 then c.hasRec=true end
if k==4 and c.town==b.id then
local aw=_.chance(b,S.plot,100)if aw then aw.rel=aw.rel+10;a.news({'1F+','1F+'},b.id,_.full(aw))end
end
if k%96==0 and c.stats then
local f=l and(l[2]==3 and 1 or l[2]==2 and 2 or 4)or 2
if c.stats[f]<6 then c.stats[f]=c.stats[f]+1 end
end
end
S.wn=0
end
if c.jail or c.army then return end
for f=#r.log,1,-1 do
local u=r.log[f]if Y>=u.d and am.waiting()==0 and(u.s==3 or S)then table.remove(r.log,f);am.push('wk2',{id=u.s==3 and'ht'or'hcl',kd=u.k});break end
end
if S and c.town==b.id and not r.trip and not r.run and not c.ill then
local uA=S.wks or 0
if Y>=r.tn and uA>=3 and not c.mayor and l and l[4]~=''and(S.tier>=2 or a.rnd(4)==1)then
local jU,R={},{}for f in l[4]:gmatch('%a+')do jU[#jU+1]=f end
for C,br in ipairs(J.roadsOf(b.id))do
local p=q.towns[br[1]==b.id and br[2]or br[1]]if J.natOf(p)==J.natOf(b)and w.has(p,'bed')then R[#R+1]=p.id end
end
if R[1]then
local d5=jU[a.rnd(#jU)]r.tn=Y+75+a.rnd(60)if am.push('wk3',{id='tof',c=R[a.rnd(#R)],kd=d5,n=aG:get(d5)[3]+a.rnd(3),m=40+E.pay(b,S.tier,S.plot)*6//100})then return end
end
end
if Y>=r.tw and am.waiting()==0 and uA>=2 and a.rnd(3)==1 then
local f=a.Self.choose({1,2,3,4},'wj')if f~=r.tl and am.push('wk3',{id='j'..f,f=a.rnd(2)==1})then r.tl,r.tw=f,Y+(q.detail==1 and 140 or q.detail==3 and 40 or 70)+a.rnd(30)end
elseif l and Y>=r.hn and Y-r.hl>=7 and uA>=1 and am.waiting()==0 and rt:get(l[3])[2]then
if am.push('wk2',{id='hc',kd=l[3]})then r.hn=Y+(28+a.rnd(21))*L(3,1+r.hk//15)end
end
end
if not S and c.cash<6*P and c.health>15 then
local k=bO({c.town,'biz'},E.pay(E.town(),1)*(30+E.q(1)*2)//100,'wages')c.energy=N(10,c.energy-12)
if k>0 and Y>=(r.poor or 0)then
r.poor=Y+28
a.news({'1F-','1F-'},c.town,ap(k))end
end
end)a.on('night',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local Y=q.day
if Y%7==0 then E.fx({mood=4})end
local r=q.wk
if not r then return end
local o,l=r.trip,r.run
if o then
q2(o)if not o.on then
if Y>o.s+3 then r.trip=nil end
elseif c.town==o.c and Y-1<=o.e then
bO(dC()or'world',o.m,'trip')if Y%7~=0 then
local S=c.job
if S then
S.due,S.wn=S.due+Q.shiftPay(c,S),(S.wn or 0)+1
c.workDay=Y-1
a.Career.shift(c,q.towns[S.town],Y-1)end
if o.d~=Y-1 then o.p=o.p+1 end
end
if Y==o.e then pT=d(-5120)end
elseif Y>o.e+4 then
r.trip=nil
a.news({'1G1','1G1'},0)end
end
if l then
if c.town~=l.to or Y>l.day+5 then r.run=nil else bO(dC()or'world',40,'trip')end
end
end)local fR=s.dealsMore
fR[#fR+1]={{'1DM','1DM'},'gigs'}fR[#fR+1]={{'1F2','1F2'},'week_plan'}fR[#fR+1]={{'1Dp','1Dp'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}
end
do
local a=Sim
local d,G,ag,af,J,w,E,T,s,_,am=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as,a4,V,ap,az=s.screens,a.hash,a.clamp,a.money,a.pay
local L,N=math.min,math.max
local P=40
local Q={}a.Money=Q
local function dg()
local n=a.st
local A=n.mon
if not A then A={ln={},own={},ipo={},o={},j={},g={}};n.mon=A end
return A
end
local function W()return a.st.hero end
local function bv(z,k)if k and k~=0 then return a.Self.fame(z,k)end local c=W();return c.fame and c.fame[z]or 0 end
local function cj(n)return a.Story.sums(n)end
local function gh(aF)local q=a.st
if q.min+aF>a.DAY then a.note(d(-466));return false end
q.min=q.min+aF
return true
end
local function aW(k)return k>=70 and d(-5122)or k>=50 and d(-5123)or k>=30 and d(-306)
or k>=15 and d(-307)or d(-5124)end
a.moneyOdds=aW
local function dE(k)return a.rnd(100)<=k end
local function go(bM,at,aS,a6)s.ask(bM,at,aS,a6)end
local function Bx(z,h,aS,eR,en)local i=T.by[z]
return{'b',aS or G(i.name),function()local ac=T.run(i,nil,h)if W().dead then a.forget();s.home('dead')elseif ac and en then en()end
end,eR,T.can(i,nil,h)}end
local function by(I,lL)local l=a4(a.st.seed,I,lL)return{f=l%5<2,n=l//5%12+1,s=l//60%16+1,age=30+l//960%41,tm=l//39360%4+1}
end
local function wM(z)local k=bv(z)return k>=50 and d(-5125)or k>=15 and d(-5126)or k>-15 and d(-5127)or k>-50 and d(-5128)or d(-5129)
end
local function wJ(e,p,te,p3,xv)e[#e+1]={'img',104,function(t,h,m)a.Face.who(t,h,m,0.85,p)s.bold(h+104,m+6,ag(d(-5130),p.age),19);s.text(h+104,m+34,te,17)if p3 then s.text(h+104,m+58,p3,16)end
if xv then s.text(h+104,m+80,xv,16)end
end}end
local iO=a.data(1013,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aG={g={'1He','1He'},s={'1Hf','1Hf'},b={'1Hg','1Hg'},h={'1Hh','1Hh'},m={'1Hi','1Hi'}}local function tl(f)for C,O in ipairs(dg().ln)do if O.k==f then return O end end end
local function hQ(c)return c.job and a.Work.weekPay(c,c.job)or a.st.civ and a.st.civ.of and a.wx(1240)or 0 end
function Q.limit()local c,b=W(),E.town()if(c.insolvent or 0)>a.st.day then return 0 end
local dn,aP=c.job and a.Work.weekPay(c,c.job)*8 or a.st.civ and a.st.civ.of and a.wx(1240)*8 or 0,false
for j=1,#b.plots do if b.plots[j]>>16&3==2 then aP=true;dn=dn+w.price(b,j)//4 end end
for C,O in ipairs(dg().ln)do if O.k~='s'then dn=dn-O.p end end
if c.traits and c.traits.record then dn=dn//2 end
if aP and dn<1000*P then dn=1000*P end
if dn>0 then dn=dn//100*a.Self.lean(b)end
if(c.auditUntil or 0)>a.st.day then dn=dn+dn//5 end
if a.Press.active("panic",b.id)then dn=dn//2 end
return V(dn,0,4000000)//1000*1000
end
local function BT(f,K,mV,bI,ad)local A=dg()az('world','hero',K,'loan')A.ln[#A.ln+1]={k=f,p=K,r=mV,w=bI,s=0,t=W().town,at=ad}
end
function Q.owed()local k=0;for C,O in ipairs(dg().ln)do k=k+O.p end return k end
function Q.papers()local A,k=dg(),0;for j,D in pairs(A.own)do local p=A.a[j];if p then k=k+D.n*p.p end end return k end
function Q.billMax()return a.px(400*P)end
function Q.bill()for C,O in ipairs(dg().ln)do if O.k=='m'then return O.p end end return 0 end
function Q.medical(K)local A=dg()az('world','hero',K,'loan')for C,O in ipairs(A.ln)do if O.k=='m'then O.p=O.p+K;O.w=N(O.w,O.p//20);return end end
A.ln[#A.ln+1]={k='m',p=K,r=0,w=N(2*P,K//20),s=0,t=W().town}end
local function gP(A,k)
table.remove(A.ln,k)a.news({'1Hj','1Hj'},0)end
local function EY(k,K)local A,c=dg(),W()local O=A.ln[k]K=L(K,O.p)if c.cash<K then return a.note(a.F(d(-3978),ap(K)))end
az('hero','world',K,'loan')O.p=O.p-K
if O.p<=0 then gP(A,k)end
end
local function jq(c,A,O)for j in pairs(A.own)do Q.sell(j,false,true)end
if c.cash<O.p then
local pg,r2,jM
for C,b in ipairs(a.st.towns)do
for j=1,#b.plots do
if b.plots[j]>>16&3==2 and b.plots[j]&63>0 and not(c.home and c.home.town==b.id and c.home.plot==j)then
local y=b.id*1000+j==O.at and 2000000000 or w.price(b,j)if y>(jM or 0)then pg,r2,jM=b,j,y end
end
end
end
if pg then
local ah=w.at(pg,r2).name
T.by.sell.run(c,pg,nil,r2)a.news({'1Hk','1Hk'},0,ah)
end
end
local h=L(c.cash,O.p)if h>0 then az('hero','world',h,'loan');O.p=O.p-h end
end
local function xm(g,l)return g//48000*l+g%48000*l//48000 end
function Q.service(dJ)local K,cE=0,0
local A=a.st.mon
if A then for C,O in ipairs(A.ln)do
local g=O.p
cE=N(cE,O.s)
for j=1,dJ do
g=g+xm(g,O.r)local cd=L(O.w,g)K,g=K+cd,g-cd
end
end end
return K,cE
end
local function DE(c,A)for k=#A.ln,1,-1 do
local O=A.ln[k]local pY=xm(O.p,O.r)local cd=L(O.w,O.p+pY)if c.cash<cd and c.cash+c.bank>=cd then az('bank','hero',cd-c.cash,'deposit')end
O.p=O.p+pY
if c.cash>=cd then
az('hero',{O.t,'biz'},L(pY,cd),'interest');az('hero','world',cd-L(pY,cd),'loan')O.p,O.s=O.p-cd,0
else
O.s=L(5,O.s+1)if O.s==1 then a.news({'1Hl','1Hl'},0,ap(cd))
elseif O.s==3 then a.news({'1Hm','1Hm'},0)elseif O.s==4 then a.news({'1Hn','1Hn'},0)end
if O.s>=4 then jq(c,A,O)elseif O.s==3 then
local h=L(c.cash,O.p)if h>0 then az('hero','world',h,'loan');O.p=O.p-h end
end
if O.s==5 and O.p>0 then
if not c.insolvent then
c.insolvent=a.st.day+336
c.defaulted=true
for C,p in ipairs(A.ln)do
p.r,p.w,p.s=0,N(1,p.w//2),0
end
a.news({'1Ho','1Ho'},0)
end
bv(O.t,-3);E.fx({mood=-6})end
end
if O.p<=0 then gP(A,k)end
end
end
local function dx(l)return l//10 ..d(-5235)..l%10 ..'%'end
as.bank=function()local c,A,b=W(),dg(),E.town()local bn=w.has(b,'bank')local e={{'h',d(-5236)},{'r',d(-5237),ap(c.bank)..d(-5238)}}
local g9=Q.service(1)if g9>0 then
e[#e+1]={'r',d(-5239),ap(g9)}e[#e+1]={'r',d(-5240),ap(hQ(c)*2//5)}end
if(c.insolvent or 0)>a.st.day then e[#e+1]={'s',d(-5241)..' '..(c.insolvent-a.st.day)}end
if bn then
e[#e+1]=s.moneyRow('put')e[#e+1]=s.moneyRow('take')else e[#e+1]={'s',d(-5242)}end
if c.debt then
e[#e+1]={'r',d(-1333),ap(c.debt)}e[#e+1]={'b',d(-5243)..ap(L(c.debt,10*P)),function()a.Story.repay()end}
end
for k,O in ipairs(A.ln)do
e[#e+1]={'r',G(aG[O.k]),ap(O.p)}e[#e+1]={'s',dx(O.r)..d(-5244)..ap(O.w)..d(-5245)..G(iO:get('stage')[L(4,O.s)+1])}e[#e+1]={'b',d(-5246),function()
s.sum(G(aG[O.k]),d(-5247)..ap(O.p)..d(-5248)..ap(c.cash),L(O.p,c.cash),d(-5249),function(y)EY(k,y)end)end,nil,c.cash<=0 and d(-790)or nil}end
if#A.ln==0 and not c.debt then e[#e+1]={'s',d(-5250)}end
if not bn then return e end
local dn=Q.limit()e[#e+1]={'t',dn>0 and ag(d(-5251),ap(dn))or d(-5252)}
if tl('g')then e[#e+1]={'s',d(-5253)}elseif dn>0 then
e[#e+1]={'b',d(-5254),function()s.sum(d(-5255),d(-5256),dn,d(-5257),function(rS)
s.go('loan',{k='g',c=rS,fn=function()return true end,d=1,y=2})end)end,d(-4959)..ap(dn)}end
local yg=c.job
for C,g in ipairs(c.pp)do if g.rel>=60 then yg=true end end
e[#e+1]={'b',cj(d(-5258)),function()go(d(-5259),cj(d(-5260)),d(-5261),function()BT('s',120*P,75,8*P)end)end,nil,
(c.insolvent or 0)>a.st.day and d(-5262)or tl('s')and d(-5253)or not yg and d(-5263)or nil}
return e
end
local function tJ()local A,q=dg(),a.st
local i=A.a
if not i then
i={{k=1,p=1000,v=1000,h={}}}A.a=i
for z,b in ipairs(q.towns)do
local aB=w.count(b,'plant')>0 and af.by.plant or w.count(b,'factory')>0 and af.by.factory or w.count(b,'mine')>0 and af.by.mine
if aB and#i<7 and a4(q.seed,z,901)%4>0 then
local y=320+a4(q.seed,z,902)%40*40
i[#i+1]={k=2,c=z,u=aB,b=(#i+q.seed)%12+1,p=y*(70+a4(q.seed,z,903)%70)//100,v=y,o=y,h={}}end
end
if i[3]then i[3].x=q.day+60+a.rnd(490)end
end
local m,cf=a.year(),{}
for C,p in ipairs(i)do cf[p.k]=true end
if m>=1971 and not cf[3]then
for o=1,L(4,q.nn or 1)do
local y=500+a4(q.seed,o,905)%30*120
if o~=J.natOf(q.towns[1])then i[#i+1]={k=3,c=o,p=y,v=y,h={}}end
end
end
if m>=1976 and not cf[4]then i[#i+1]={k=4,p=2000,v=2000,h={}}end
if m>=2010 and not cf[5]then i[#i+1]={k=5,p=360,v=360,h={}}end
return i
end
local function pf(p)return iO:get('brand')[p.b]end
local function ix(p)if p.k==2 then return'«'..G(pf(p))..'»'end
if p.k==3 then return G(iO:get('coin')[(p.c-1)%8+1])..' · '..J.natName(p.c)end
return p.k==1 and d(-5264)or p.k==4 and d(-5265)or d(-5266)end
local function nv(p)if p.k==2 then return G(af.list[p.u].name)..', '..w.name(a.st.towns[p.c])end
return p.k==3 and d(-5267)or p.k==1 and d(-5268)or p.k==4 and d(-5269)
or d(-5270)end
local function e6()local b=E.town()if a.year()>=1998 then return 3 end
if w.has(b,'bank')then return w.pop(b)>=1500 and 10 or 25 end
if a.year()>=1905 and w.has(b,'mail')then return 25 end
end
local function uD(p,k)return k*p.p//1000*1000+k*p.p%1000 end
function Q.buy(j,ld)local A,c,x=dg(),W(),e6()local p=A.a[j]if not x or p.dead then return a.note(d(-5271))end
local D=A.own[j]or{n=0,b=0}
local zT=p.p*(1000+x)local k=L(L(ld,c.cash,400000)*1000//zT,320000//p.p-D.n)if k<1 then return a.note(d(-5272))end
local o=(k*zT+999)//1000
az('hero','world',o,'stock')D.n,D.b=D.n+k,D.b+o
A.own[j]=D
a.note(ag(d(-5273),k,ap(o)))end
function Q.sell(j,ir,CW)local A,x=dg(),e6()local p,D=A.a[j],A.own[j]if CW then x=x or 25 end
if not x or not D then return a.note(d(-5274))end
local k=ir and N(1,D.n//2)or D.n
local y=k*p.p
local bW=y//1000*(1000-x)+y%1000*(1000-x)//1000
local aH=k==D.n and D.b or D.b//2
az('world','hero',bW,'stock')D.n,D.b=D.n-k,D.b-aH
if D.n<1 then A.own[j]=nil end
a.note(ag(bW>=aH and d(-5275)or d(-5276),ap(bW),ap(math.abs(bW-aH))))
end
local function bE(p)if not p.s or a.st.day-p.s>120 then return d(-5277)end
if p.r==0 then return d(-5278)end
return p.r>=115 and d(-5279)or p.r<=87 and d(-5280)
or d(-5281)end
local function i_(A,j,p)p.p,p.v,p.x,p.dead=4,4,nil,true
A.nw={a.st.day,j,9}end
local function bO(bi,K)if K<=0 or a.st.towns[bi[1]][bi[2]]<K then return 0 end
az(bi,'hero',K,'dividend')return K
end
local function DV(A)local i,q=A.a,a.st
local bI=q.day//7
local function v(j,n,k)return a4(q.seed,bI,j*8+n)%k+1 end
local wp=v(0,0,420)==1
local K,eU=0,0
for j,p in ipairs(i)do
local ca,f=p.p,p.k
if f==2 and not p.dead then
local b=q.towns[p.c]local o=w.scan(b)local lQ=p.o*((o.n[p.u]or 0)==0 and 50 or 70+(o.jobs>0 and(b.emp or 0)*30//o.jobs or 0))//100
p.v=N(24,p.v+(lQ-p.v)//40+p.v*(v(j,1,41)-21)//2000)if v(j,2,60)==1 then
local cB=v(j,3,2)==1
p.v,p.p=p.v*(cB and 115 or 85)//100,p.p*(cB and 108 or 92)//100
A.nw={q.day,j,cB and v(j,4,4)or 4+v(j,4,4)}if next(A.own)then a.news({'«{1}»: {2}','"{1}": {2}'},0,pf(p),iO:get(cB and'good'or'bad')[A.nw[3]-(cB and 0 or 4)])end
end
if p.x then
p.p=p.p*126//125+1
if q.day>p.x then
i_(A,j,p)if next(A.own)then a.news({'1IY','1IY'},0,pf(p))end
end
else p.p=p.p+(p.v-p.p)//20 end
if not p.dead then p.p=N(4,p.p*(975+v(j,5,49))//1000);K=K+p.p*1000//p.o;eU=eU+1 end
elseif f==3 then
p.v=V((p.v*(995+v(j,1,9))+500)//1000,100,40000)if v(j,2,220)==1 then p.v=p.v*3//5;A.nw={q.day,j,10}end
p.p=N(50,p.p+(p.v-p.p)*3//10+v(j,3,21)-11)
elseif f==5 then p.p=V(p.p*(856+v(j,1,287))//1000,20,900000)end
if wp and(f==2 and not p.dead or f>=4)then p.p=N(4,p.p*62//100)end
local ho=p.h
ho[#ho+1]=ca
if#ho>24 then table.remove(ho,1)end
end
for C,p in ipairs(i)do if p.k==4 and eU>0 and A.mean then p.p=N(50,p.p*V(K//eU*1000//A.mean,500,1500)//1000)end end
A.mean=eU>0 and K//eU or nil
if wp then
A.nw={q.day,0,11}if next(A.own)then a.news({'1IZ','1IZ'},0)end
end
A.q=(A.q or 0)+1
if A.q>=12 then
A.q=0
local bW,bK=0,1
for z,b in ipairs(q.towns)do if b.cap and b.nat==J.natOf(E.town())then bK=z end end
for j,D in pairs(A.own)do
local p=i[j]if p.k==1 then bW=bW+bO({bK,'gov'},D.n*10)elseif p.k==2 and not p.dead and not p.x then bW=bW+bO({p.c,'biz'},D.n*p.v*9//1000)
elseif p.k==4 and i[2]then bW=bW+bO({i[2+bI%eU].c,'biz'},D.n*p.p*7//1000)end
end
if bW>0 then a.news({'1Ia','1Ia'},0,ap(bW))end
end
end
local function Ed(A)local u=A.nw
local p=u and A.a[u[2]]if not u or a.st.day-u[1]>=14 then return end
if u[3]==11 then return d(-5283)end
if u[3]==10 then return ix(p)..d(-5285)end
if u[3]==9 then return ix(p)..d(-5286)end
return ix(p)..': '..G(iO:get(u[3]>4 and'bad'or'good')[(u[3]-1)%4+1])end
local function wd(t,p,h,m,r,c)local ho,d6,eD=p.h,p.p,p.p
for C,y in ipairs(ho)do d6,eD=L(d6,y),N(eD,y)end
if(eD-d6)*16<p.p then d6,eD=d6-p.p//20-1,eD+p.p//20+1 end
local k,ao=#ho+1,{}for f=1,k do
local y=ho[f]or p.p
ao[#ao+1]=h+(f-1)*r//N(1,k-1);ao[#ao+1]=m+c-(y-d6)*c//(eD-d6)end
if k>1 then t:polyline(ao)end
end
local function wc(p)local D=p.h[N(1,#p.h-3)]or p.p
local k=(p.p-D)*100//N(1,D)return(k>0 and'+'or'')..k..'%'end
local function bZ(b,j)local c=W();return b.plots[j]>>16&3==2 and b.plots[j]&63>0 and not(c.home and c.home.town==b.id and c.home.plot==j)end
local b_=1
as.stock=function()local A,b=dg(),E.town()local i=tJ()local K=0
for j,D in pairs(A.own)do K=K+uD(i[j],D.n)end
local e={{'h',d(-5287)},{'s',d(-5288)},{'t',d(-5289)..ap(K)},s.tabs({d(-5290),d(-5291),d(-5292)},b_,function(f)b_=f end)}
if b_==3 then
local de
for j=1,#b.plots do
if bZ(b,j)then
local I,r=b.id*1000+j,w.price(b,j)local p=A.ipo[I]de=true
e[#e+1]={'r',G(w.at(b,j).name),d(-5293)..ap(r)..(p and ag(d(-5294),p.s)or'')}if p then e[#e+1]={'bar',d(-5295),p.m,p.m>=50 and d(-5296)or p.m>=15 and d(-5297)or d(-5298)}end
local t={'g'}for C,n in ipairs{10,25,40}do
t[#t+1]={n..'%',function()if r<5000*P then return a.note(ag(d(-5299),ap(5000*P),ap(r)))end
if(p and p.s or 0)+n>80 then return a.note(d(-5300))end
local bW=r//100*n*92//100
go(ag(d(-5301),n),ag(d(-5302),ap(bW)),d(-5303),function()
az('world','hero',bW,'issue')local u=A.ipo[I]or{s=0,m=60}u.s=u.s+n
A.ipo[I]=u
a.news({'1Iu','1Iu'},0,w.at(b,j).name,u.s)end)end}end
if p then
local o=r//100*p.s*11//10
t[#t+1]={d(-5305),function()
go(d(-5306),ap(o)..'.',d(-5307),function()if W().cash<o then return a.note(ag(d(-3978),ap(o)))end
az('hero','world',o,'issue');A.ipo[I]=nil
end)end}end
e[#e+1]=t
end
end
if not de then e[#e+1]={'t',d(-5308)}end
return e
end
local de
for j,p in ipairs(i)do
local D=A.own[j]if b_==1 or D then
de=true
e[#e+1]={'img',64,function(t,h,m,r)s.round(h-8,m,r+16,58)s.bold(h+2,m+6,ix(p),18);s.text(h+2,m+32,D and d(-5309)..D.n..' · '..ap(uD(p,D.n))or nv(p),15)
wd(t,p,h+270,m+10,70,38)s.bold(h+352,m+6,ap(p.p),17);s.text(h+352,m+32,p.dead and d(-5310)or wc(p),16)s.hit(h-8,m,r+16,58,function()s.go('paper',j)end)end}end
end
if not de then e[#e+1]={'t',d(-5311)}end
local n=Ed(A)if n then e[#e+1]={'s',n}end
return e
end
as.paper=function(j)local A,c,x=dg(),W(),e6()local p=A.a and A.a[j or 0]if not p then return{{'h',d(-5287)}}end
local D=A.own[j]local e={{'h',ix(p)},{'s',nv(p)},{'img',150,function(t,h,m,r)
s.bold(h,m,ap(p.p),26);s.text(h+200,m+8,d(-5312)..wc(p),18)s.round(h-2,m+40,r+4,104);wd(t,p,h+4,m+48,r-8,88)end},{'t',D and ag(d(-5313),D.n,ap(uD(p,D.n)),ap(D.b))or d(-5314)},
{'s',x and d(-5315)..dx(x)or d(-5316)}}if p.k==2 and not p.dead then
e[#e+1]={'t',bE(p)}e[#e+1]={'b',d(-5317),function()
if not gh(120)then return end
p.s,p.r=a.st.day,p.x and 0 or p.v*100//p.p
E.fx({energy=-8})end,nil,c.town~=p.c and d(-5318)..w.name(a.st.towns[p.c])..'.'or nil}if p.x and p.r==0 and p.s and a.st.day-p.s<=120 then
e[#e+1]={'b',d(-5319),function()
i_(A,j,p)local b=E.town()az(b.biz>=60*P and{b.id,'biz'}or'world','hero',60*P,'story')bv(b.id,10)a.note(cj(d(-5320)))
a.news({'1J9','1J9'},0,pf(p))end}end
end
if x and not p.dead then
e[#e+1]={'b',d(-4041),function()s.sum(d(-5322),d(-5323),c.cash,d(-5324),function(y)Q.buy(j,y)end)
end,nil,c.cash<=0 and d(-790)or nil}end
if D then e[#e+1]={'g',{d(-5325),function()Q.sell(j,true)end},{d(-5326),function()Q.sell(j)end}}end
return e
end
local Fj=T.by.sell.run
T.by.sell.run=function(c,b,j,h)local A=dg()local I=b.id*1000+h
local p=A.ipo[I]local cd=p and w.price(b,h)//100*p.s
local F=Fj(c,b,j,h)if p then az('hero','world',L(c.cash,cd),'issue');A.ipo[I]=nil end
A.o[I]=nil
return F
end
local function Dd(c,A)
for I,p in pairs(A.ipo)do
local b,j=a.st.towns[I//1000],I%1000
if not bZ(b,j)then A.ipo[I]=nil
else
local m=w.yield(b,j)az('hero','world',L(c.cash,m*p.s//100),'issue')p.m=V(p.m+(m>0 and 1 or-3),0,100)if p.s>50 and p.m<15 then
a.news({'1JF','1JF'},0,w.at(b,j).name)
T.by.sell.run(c,b,nil,j)elseif a4(a.st.seed,a.st.day,I,7)%40==0 and b.id==c.town and am.waiting()==0 then am.push('sx_meet',{key=I})end
end
end
end
local function c7(i,k)local p=dg().ipo[i.key];if p then p.m=V(p.m+k,0,100)end end
am.def('sx_meet',{t={'1JG','1JG'},
x=function(i)return G(w.at(a.st.towns[i.key//1000],i.key%1000).name)..d(-5329)end,
o={{function()return cj(d(-5330))end,function(i)if W().cash<10*P then a.note(cj(d(-5331)));return false end
az('hero',{W().town,'biz'},10*P,'issue');c7(i,12)return d(-5332)end},
{{'1JL','1JL'},function(i)c7(i,dE(50)and 10 or-4);E.fx({mood=-2});return d(-5334)end},
{{'1JN','1JN'},function(i)c7(i,16);E.fx({mood=-5});return d(-5336)end}}})am.def('sx_tip',{t={'1JP','1JP'},
x=function(i)return ag(d(-5338),ix(dg().a[i.i]))end,o={{function()return cj(d(-5339))end,function(i)
local p=dg().a[i.i]if W().cash<30*P or not e6()or p.dead then a.note(cj(d(-5340)));return false end
p.p=p.p*(dE(45)and 125 or 80)//100
Q.buy(i.i,30*P)return d(-5341)end},
{{'1JU','1JU'},function()E.fx({mood=1});return d(-5343)end}}})local oi=w.price
local function fk(b,j,g)local f=af.list[g&63]
return g>>6&3==2 or f.cap>0 and f.cap<=8 and g>>8&255==0 or a4(a.st.seed,b.id*1000+j,954+a.st.day//56)%5==0
end
local function hZ(b,j)local f,g=w.at(b,j)if not f or g>>16&3~=0 or g>>6&3==1 or g>>18&15==0 then return end
local I=b.id*1000+j
local p=by(I,951)
p.key,p.d,p.i,p.t,p.k,p.ad=I,dg().o[I]or{},j,b,f,fk(b,j,g)return p
end
function w.price(b,j)local y=oi(b,j)local A=a.st.mon
local v=A and A.o[b.id*1000+j]if v then
local aP=(b.plots[j]or 0)>>16&3
if v.a and aP==0 then return v.a end
if v.paid and aP==2 and(v.f or a.st.day-v.u<336)and v.paid*5//4<y then return v.paid*5//4 end
end
return y
end
local function ti(p)local v=p.d
local ta=(p.ad and 100 or({135,180,110,115})[p.tm])*(100-E.q(5)*3)//100*(600-V(bv(p.t.id),-60,60))//600*(100-(v.m or 0))//100
if v.f then ta=ta*3//4 end
return oi(p.t,p.i)//100*N(ta,v.f and 54 or 72)
end
local function co(p)p.d.u=a.st.day;dg().o[p.key]=p.d;return p.d end
local function cn(p)local aj=(p.d.no or 0)-a.st.day
if aj>0 then a.note(d(-5344)..aj..'.');return true end
end
local function wi(p)return V(({35,18,55,45})[p.tm]+E.q(5)*8+bv(p.t.id)//5+a.Self.regard(p.t)*4,5,90)end
local function yw(p)return V(22+({0,-18,5,30})[p.tm]+E.q(1)*6-bv(p.t.id)//4+(a.Self.is('cruel')and 8 or 0),5,85)end
local function iR(p,k)if cn(p)then return end
if W().cash<k then return a.note(d(-5345))end
if not gh(20)then return end
local v=co(p)local l=k*100//N(1,ti(p)//100)//100
if l>=100 then
v.a,v.no,v.t=k,nil,nil
a.note(l>=160 and d(-5346)or ag(d(-5347),ap(k)))
return true
end
v.t=(v.t or 0)+(l<40 and 2 or 1)local bh=(E.q(5)>=2 and 4 or 3)-v.t
local n=l<40 and d(-5348)or l<75 and d(-5349)
or d(-5350)if bh<=0 then v.t,v.no=nil,a.st.day+10;n=n..d(-5351)
else n=n..d(-5352)..bh..'.'end
a.note(n)return bh<=0
end
local function Ca(p)local v=p.d
if cn(p)then return end
if v.day==a.st.day then return a.note(d(-5353))end
if(v.m or 0)>=15 then return a.note(d(-5354))end
if not gh(60)then return end
co(p).day=a.st.day
if dE(wi(p))then
v.m=(v.m or 0)+5
a.note(d(-5355))
else
a.note(G(iO:get('coax')[p.tm]))if dE(25)then v.no=a.st.day+5 end
end
end
local function oh(p)local v,c,z=p.d,W(),p.t.id
if cn(p)then return end
if v.f then return a.note(d(-5356))end
if not gh(60)then return end
co(p)if dE(yw(p))then
v.a,v.f=nil,1
bv(z,-5)return a.note(d(-5357))
end
v.no=a.st.day+30
local n=bv(z)>=25 and d(-5358)or p.tm==2 and d(-5359)or d(-5360)
bv(z,-3)if dE(26+(c.fame[z]<0 and 10 or 0))then
local eg=L(c.cash,60*P)if eg>0 then az('hero',{z,'gov'},eg,'fine')end
E.fx({mood=-20})a.news({'1Jn','1Jn'},0,{'1Jo','1Jo'},ap(eg))
n=n..d(-5363)end
a.note(n)end
for C,z in ipairs{'buy','buy_home'}do
local i=T.by[z]local oB,dh=i.test,i.run
i.test=function(c,b,j,h)local p=z=='buy'and h and hZ(b,h)if p and not(p.d.a or p.ad)then return d(-5364)end
return oB(c,b,j,h)end
i.run=function(c,b,j,h)local A,I=dg(),b.id*1000+h
local v=A.o[I]local y=v and v.a and oi(b,h)local F=dh(c,b,j,h)A.o[I]=y and v.a<y*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local lZ={h={20,30,50},b={40,50,60},g={0}}
local me={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local function mV(M,v,m)if M=='g'then return 104+(m-1)*4 end
return(M=='h'and 60 or 80)+(v==1 and 10 or v==3 and-5 or 0)+(m-1)*5
end
local function Aa(k,l,dk)local el=dk*48
return k//el+(k//100)*l//480*(el+1)//(2*el)+1
end
function Q.own(M,al)return al*lZ[M][1]//100 end
local function v5(M,c,r,al)if(c.insolvent or 0)>a.st.day then return d(-5262)end
local i9=hQ(c)+(M=='b'and al//150 or 0)
if r>0 and Q.service(1)+r>i9*2//5 then
return d(-5365)end
end
local function yP(M,c,b,r,al)local yN=v5(M,c,r,al)if yN then return yN end
if not w.has(b,'bank')then return d(-5366)end
if tl(M)then return M=='h'and d(-5367)or d(-5368)end
if M=='g'then if al>Q.limit()then return ag(d(-5369),ap(N(0,Q.limit())))end return end
if c.traits and c.traits.record then return d(-5370)end
local i9=hQ(c)+(M=='b'and al//150 or 0)if M=='h'and i9==0 then return d(-5371)end
end
function Q.credit(M,al,a6,I,v,m)local c=W()v,m=v or 2,m or 2
local k=al-al*lZ[M][v]//100
local l=mV(M,v,m)local r=Aa(k,l,me[M][m])if v5(M,c,r,al)then return false end
local hG=c.cash
az('world','hero',k,'loan')
local ac=a6()if ac==false or M~='g'and c.cash>hG+k-al//2 then az('hero','world',L(k,c.cash),'loan');return false end
local A=dg()A.ln[#A.ln+1]={k=M,p=k,r=l,w=r,s=0,t=c.town,at=I}a.news({'1Jy','1Jy'},0,aG[M],ap(k),ap(r))
return true
end
function Q.creditRow(M,al,a6,I,en)local c=W()local ds=yP(M,c,E.town(),0,al)return{'b',M=='h'and d(-5373)or d(-5374),function()s.go('loan',{k=M,c=al,fn=a6,key=I,after=en,d=2,y=2})end,
ag(d(-5375),ap(al*lZ[M][1]//100)),ds}end
as.loan=function(i)local c,b=W(),E.town()local M,al=i.k,i.c
local aP=al*lZ[M][i.d]//100
local k,l,dk=al-aP,mV(M,i.d,i.y),me[M][i.y]local r=Aa(k,l,dk)
local gB=#lZ[M]==1
local e={{'h',G(aG[M])},{'r',gB and d(-5376)or d(-939),ap(al)}}if not gB then
e[#e+1]={'t',d(-5377)}local t={'g'}for v,y in ipairs(lZ[M])do t[#t+1]={y..'%',function()i.d=v end,i.d==v}end
e[#e+1]=t
end
e[#e+1]={'t',d(-5378)}local t={'g'}for m,y in ipairs(me[M])do t[#t+1]={ag(d(-5379),y),function()i.y=m end,i.y==m}end
e[#e+1]=t
if not gB then e[#e+1]={'r',d(-5380),ap(aP)}end
e[#e+1]={'r',d(-5381),ap(k)}
e[#e+1]={'r',d(-5382),dx(l)..d(-5383)}e[#e+1]={'r',d(-5384),ap(r)..d(-818)}e[#e+1]={'r',d(-5385),ap(aP+r*dk*48)}local aj=yP(M,c,b,r,al)e[#e+1]={'t',aj and d(-5386)..aj or d(-5387)}
e[#e+1]={'s',d(-5388)}
e[#e+1]={'b',d(-5389),function()if Q.credit(M,al,i.fn,i.key,i.d,i.y)then s.back();if i.after then i.after()end;a.note(ag(d(-5390),ap(r)))end
end,nil,aj or c.cash<aP and ag(d(-5391),ap(aP))or nil}return e
end
local function lp(p)local c=W()local u=44-c.edu*8-E.q(4)*4
if u>44 then return d(-5392)end
u=N(6,u)local da=ti(p)//100*(100+a4(a.st.seed,p.key,977)%(u+1)-u//2)//100
return ag(d(-5393),ap(da*(100-u//2)),ap(da*(100+u//2)))end
local K=0
as.owner=function(j)local b,c=E.town(),W()local p=j and hZ(b,j)if not p then return{{'h',d(-5394)},{'t',d(-5395)}}end
local v,z=p.d,b.id
local e={{'h',_.name(p)}}
wJ(e,p,d(-5396)..a.lower(G(p.k.name)),G(iO:get('temper')[p.tm]),wM(z))e[#e+1]={'t',G(iO:get('hi')[p.tm])}e[#e+1]={'t',v.a and d(-5397)..ap(v.a)or p.ad and d(-5398)..ap(w.price(b,j))
or v.f and d(-5399)or(v.m or 0)>0 and d(-5400)or d(-5401)}if not v.a then
e[#e+1]={'s',d(-5402)..aW(wi(p))..d(-5403)..aW(yw(p))..'.'}
e[#e+1]={'s',lp(p)}end
if v.a or p.ad then
local aC=p.k.cap>0 and p.k.cap<=8 and w.numOf(b.plots[j])==0 and w.isOpen(b,j)and'buy_home'or'buy'local al=w.price(b,j)e[#e+1]=Bx(aC,j,d(-5404),ap(al),s.back)
local aK=Q.creditRow(aC=='buy_home'and'h'or'b',al,function()return T.run(T.by[aC],nil,j)and true or false end,p.key,s.back)aK[5]=aK[5]or T.can(T.by[aC],nil,j)and d(-5405)or nil
e[#e+1]=aK
end
if not v.a then
e[#e+1]={'b',d(-5406),function()K=L(c.cash,ti(p)*4//5)//100;s.go('bid',j)end}e[#e+1]={'b',d(-5407),function()Ca(p)end}end
e[#e+1]={'b',d(-5408),function()
if cn(p)or not gh(30)then return end
E.fx({mood=2})local aw=_.chance(b,j,30)a.note(d(-5409)..(aw and' '..ag(d(-469),_.name(aw))or''))
end}if not v.a then e[#e+1]={'b',d(-5410),function()oh(p)end}end
return e
end
as.bid=function(j)local b,c=E.town(),W()local p=j and hZ(b,j)if not p or p.d.a then return{{'h',d(-5411)},{'b',d(-1055),function()s.back()end}}end
local e={{'h',d(-5412)..a.lower(G(p.k.name))},{'t',d(-5413)},{'s',lp(p)}}
s.pad(e,c.cash//100,function()return K end,function(y)K=y end)e[#e+1]={'b',ag(d(-5414),ap(K*100)),function()if iR(p,K*100)then s.back()end end,nil,K<1 and d(-766)or nil}
return e
end
as.ads=function()local b=E.town()local e={{'h',d(-5415)},{'s',w.name(b)..d(-5416)}}local c3=0
for j=1,#b.plots do
local g=b.plots[j]if g==0 then
c3=c3+1
if c3<=3 then e[#e+1]={'b',d(-5417),function()s.go('spot',j)end,ap(w.land(b))}end
elseif g>>16&3==0 and g>>6&3~=1 and g>>18&15>0 and fk(b,j,g)then
e[#e+1]={'b',G(w.at(b,j).name)..(g>>6&3==2 and d(-5418)or''),function()s.go('spot',j)end,ap(w.price(b,j))}end
end
if#e==2 then e[#e+1]={'t',d(-5419)}end
return e
end
local function EZ(b)if not w.has(b,'ads')then return end
local B=dg().j[b.id]or{r=0}local p=by(b.id*1000,3000)p.j,p.honest=B,p.tm==2 or p.tm==3
return p
end
local function jJ(b,B,d3)local f=a.rnd(4)local bz=iO:get(d3 and'pro'or'con')[f]
bv(b.id,d3 and 4 or-4)B.last={a.st.day,f,d3}a.news({'1Ki','1Ki'},b.id,ag(G(bz),E.name()),d3 and'+4'or'-4')return ag(G(bz),E.name())end
as.press_man=function()local b,c=E.town(),W()
local p=EZ(b)if not p then return{{'h',d(-5421)},{'t',d(-5422)}}end
local B,Y=p.j,a.st.day
local e={{'h',_.name(p)}}wJ(e,p,d(-5423),p.honest and d(-5424)or d(-5425),wM(b.id))
e[#e+1]={'t',B.r>=25 and d(-5426)or B.r<=-25 and d(-5427)
or d(-5428)}e[#e+1]={'s',(B.hush or 0)>Y and d(-5429)or(B.paid or 0)>Y and d(-5430)or B.r>=25 and d(-5431)
or B.r<=-25 and d(-5432)or d(-5433)}if B.last and Y-B.last[1]<7 then e[#e+1]={'s',d(-5434)..ag(G(iO:get(B.last[3]and'pro'or'con')[B.last[2]]),E.name())}end
local al=(25+(w.pop(b)>=3000 and 60 or 40))*P
local function aC(aS,aF,a6,eR,ds)e[#e+1]={'b',aS,function()if B.day==Y then return a.note(d(-5435))end
if not gh(aF)then return end
B.day=Y
dg().j[b.id]=B
a.note(a6())end,eR,ds}end
aC(d(-5436),60,function()B.r=L(100,B.r+5+a.rnd(5));return d(-5437)end)
aC(d(-5438),90,function()B.int=Y;return d(-5439)..jJ(b,B,B.r>-25)end,nil,Y-(B.int or-99)<28 and d(-5440)or nil)aC(d(-5441),60,function()
if p.honest then B.r=N(-100,B.r-35);return d(-5442)..jJ(b,B,false)end
az('hero',{b.id,'folk'},al,'bribe')B.paid,B.r=Y+120,N(B.r,20)return d(-5443)
end,ap(al),c.cash<al and d(-226)or nil)aC(d(-5444),60,function()if dE(V(20+(p.tm==4 and 30 or 0)+E.q(1)*6,5,85))then B.hush,B.r=Y+180,L(B.r,-20);return d(-5445)end
B.r=N(-100,B.r-40)return d(-5446)..jJ(b,B,false)end)return e
end
a.on('week',function()local q=a.st
local c,A=q.hero,q.mon
if not A or not c or c.dead then return end
local Y,b=q.day,E.town()if A.ln[1]then DE(c,A)end
if A.a then
DV(A)if next(A.own)and e6()and am.waiting()==0 and a4(q.seed,Y,5,71)%30==0 then
local j=2+a4(q.seed,Y,6,71)%(#A.a-1)if A.a[j].k==2 and not A.a[j].dead then am.push('sx_tip',{i=j})end
end
end
if next(A.ipo)then Dd(c,A)end
for I,v in pairs(A.o)do
local be=Y-(v.u or 0)if v.paid then if not v.f and be>=336 then A.o[I]=nil end
elseif be>56 then A.o[I]=nil end
end
local B=A.j[b.id]if B and B.r~=0 and(B.hush or 0)<Y and w.has(b,'ads')and a.rnd(6)==1 then
if(B.paid or 0)>Y or B.r>=25 then jJ(b,B,true)elseif B.r<=-25 then jJ(b,B,false)end
end
end)local function aa(bz,ah,h7)s.dealsMore[#s.dealsMore+1]={bz,ah,h7}end
aa({'1Hq','1Hq'},'bank')aa({'1Id','1Id'},'stock')
aa({'1Kd','1Kd'},'ads')aa({'1L7','1L7'},'press_man',function()return w.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=function(e,b,j)local p=hZ(b,j)if p then e[#e+1]={'b',d(-5448).._.name(p),function()s.go('owner',j)end,(p.d.a or p.ad)and d(-5449)or nil}end
local f=w.at(b,j)local n=f and w.isOpen(b,j)and f.tags or''if n:find('bank',1,true)then
e[#e+1]={'b',d(-5450),s.link('bank')}e[#e+1]={'b',d(-5451),s.link('stock')}
elseif n:find('ads',1,true)then e[#e+1]={'b',d(-5452),s.link('press_man')}end
end
end

end}
