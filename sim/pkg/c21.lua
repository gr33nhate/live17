local zOo={}
do
local W,a,aM,pe=Sim.coldEnv[5404]()
zOo[1]=function(v)local c,q=W(),a.st
local k=#c.pp
if k==0 then return end
local eG
for j=1,k do
local g=c.pp[(q.day+j)%k+1]if g.town==c.town and not g.kin then
local z
local n=g.vs or 0
if g.vq then
if q.day-g.vq>=21 then z='v_peace'end
elseif n==0 and g.rel>=30 then
if not g.vi then
local f=a.hash(q.seed,g.n or 1,g.s or 1,707)%pe
for B=0,pe-1 do if v.u>>(f+B)%pe&1==0 then f=(f+B)%pe;break end end
g.vi=f+1
end
z='v'..g.vi..'a'elseif n==1 and g.rel>=60 then z='v'..g.vi..'b'elseif n>=1 and g.rel>=45 then
eG=eG or a.rnd(60)if eG==1 then z,eG='v_quarrel',2 end
end
if z and aM(z,{f=g.f,n=g.n,s=g.s,name=g.name},v)then
if z=='v_peace'then g.vq=nil
elseif z~='v_quarrel'then g.vs=n+1;v.u=v.u|1<<g.vi-1 end
v.v=q.day+(q.detail==1 and 56 or q.detail==3 and 14 or 28)+a.rnd(14)
return true
end
end
end
end
end
do
local aH,ai,ct,d,jS=Sim.coldEnv[5408]()
zOo[2]=function(n)local k,P=0,{}for C in pairs(n.have)do k=k+1 end
if k>=5 then return end
for C,f in ipairs(jS)do
local v=aH:get(f)local b0=n.c[v.need[1]]or 0
if not n.have[f]and not n.no[f]and b0>=v.need[2]and not(v.op and n.have[v.op]and b0*10<(n.c[aH:get(v.op).need[1]]or 0)*13)then P[#P+1]=f end
end
return P[1]and P[ai(#P)]end
zOo[66]=function(c)if not c.inj then return d(-4353)end
if c.inj.c then return d(-4354)end
return ct()end
zOo[67]=function(c)if c.edu<3 then return d(-4409)end end
end
do
local E,_,a,bP,d=Sim.coldEnv[5439]()
zOo[3]=function(c)
local g=_.get()if c.defaulted then c.defaulted=nil;return d(-11570)end
if c.strain then c.strain=nil;return d(-11571)end
if c.unpaidLiving then c.unpaidLiving=nil;return d(-11572)end
if g.health>0 and c.health<g.health then return d(-11573)end
if c.cash<g.floor then return d(-11574)end
if g.food and c.stock<=2 then return d(-11575)end
if g.target>0 and c.cash+c.bank>=g.target and not g.met then
g.met=true
return d(-11576)end
if g.family then
for C,p in ipairs(c.pp)do
if(p.kin or p.mate)and p.sick and not p.told then
p.told=true
return a.People.name(p)..d(-11577)elseif not p.sick then p.told=nil end
end
end
if(g.job or g.mode==2 or bP(g)==2)and(g.search or-1)<=a.st.day then
local b=E.town()for C,y in ipairs(E.vacancies(b))do
if(not c.job or y.tier>c.job.tier)and not E.unfit(y.tier,b,y.plot)and not c.tried[E.vacancyKey(b,y)]then
g.search=a.st.day+7
return d(-11578)end
end
end
if a.Story.check()then return d(-11579)end
end
end
do
local a,aR,bd,d,jQ=Sim.coldEnv[5440]()
zOo[4]=function()local q=a.st
q.rpg=q.rpg or{next=q.day+20,seen={}}local R,nC,K={},{},0
for j=1,jQ.LIST.n do
local u=jQ.LIST:get(j)local ad=q.rpg.seen[u[1]]if not(ad and q.day-ad<1344)and aR.match(u[2])then
local r=aR.weight(u[3])if r>0 then R[#R+1]=u[1];nC[#nC+1]=r;K=K+r end
end
end
if K<=0 then return end
local l=a.rnd(K)for j,r in ipairs(nC)do l=l-r;if l<=0 then return R[j]end end
end
zOo[22]=function()local e={{'h',d(-11766)},{'t',d(-11772)}}
local dj
for C,n in ipairs(bd.SK)do
local y=bd.sk(n[1])if y>0 then dj=true;e[#e+1]={'bar',a.T(n[2]),y};e[#e+1]={'s',bd.level(y)}end
end
if not dj then e[#e+1]={'s',d(-11773)}end
return e
end
end
do
local F_,U,a,aP,d,eZ,s=Sim.coldEnv[5426]()
zOo[5]=function(c)return c.home and c.home.town==c.town and a.Town.isOpen(aP.town(),c.home.plot)end
zOo[6]=function()local c=a.st.hero
local e={{'h',d(-11060)},{'s',d(-11061)}}
if not F_(c)then e[#e+1]={'note',d(-11062)}end
local dj=false
for k=48,55 do
local eX=eZ(k)if c.books and c.books[k]then
dj=true
e[#e+1]=s.action('studybook',nil,k,a.Things.name(k),a.T(U.SK[U.SKBY[eX]][2])..' · '..(c.reading and c.reading[k]or 0))
elseif a.Things.has(k)then
dj=true;e[#e+1]=s.action('shelve',nil,k,a.Things.name(k),d(-11051))end
end
if not dj then e[#e+1]={'t',d(-11063)}end
e[#e+1]={'b',d(-4011),s.link('shop')}
return e
end
end
do
local E,F0,FO,GO,N,V,a,aQ,bR,bi,cQ,cU,ck,cn,ct,d,d3,eK,eP,er,fA,fO,ff,gj,hK,hm,hq,hy,iI,j6,jL,jc,jz,k9,ko,nU,oH,qH,s,vj,w,yc,zZz=Sim.coldEnv[5407]()
zOo[7]=function(b,z,ag,dl)local v,eS,bI,aW,at,C,C,C,C,aV=hy(z)local m=a.year()if m<aW or m>at then return 0 end
if v==1 then if not ag.food then return 0 end elseif v==5 then if not ag.med then return 0 end elseif not ag.goods then return 0 end
if z<18 then return ag.cls>=eS and 3+(b.id+z)%6 or 0 end
local bo=aV:match('h(%d)')if bo then return b.id%10==tonumber(bo)and 4 or 0 end
if yc(b,z,ag)then return 6+b.id%4 end
if ag.cls<eS or ag.cls==1 and v==4 then return 0 end
local e_=bI-(ag.cls==1 and 22 or ag.cls==2 and 6 or 0)if aV:find('S',1,true)then e_=e_+(ag.z==3 and 45 or ag.z==1 and-22 or 0)end
if aV:find('Z',1,true)and ag.z~=3 then e_=e_-40 end
if aV:find('E',1,true)then e_=e_+(ag.sea and 45 or-35)end
if aV:find('W',1,true)then local A=a.month();e_=e_+(A>=4 and A<=9 and 25 or-35)end
if(a.hash(b.id*97+z*13,5)%100+a.hash(b.id*89+z*7,dl)%100)//2>=e_ then return 0 end
return 2+a.hash(b.id+z,dl+9)%4+(ag.cls>=3 and 2 or 0)end
zOo[8]=function(b,z)local ag=j6(b)local C,C,C,C,C,g,C,C,C,aV=hy(z)local A=100
if z>=18 then
local bo=aV:match('h(%d)')if bo then A=b.id%10==tonumber(bo)and 80 or 145
else
local hz=yc(b,z,ag)A=hz and 65 or 85+a.hash(b.id*53+z,8)%31
if ag.cls==1 and not hz then A=A*112//100 end
if aV:find('S',1,true)then A=A*(ag.z==3 and 60 or ag.z==1 and 160 or 100)//100 end
end
end
return N(1,a.px(g*A//100*ag.pay//100)),g
end
zOo[9]=function(b,z)
local g=cQ(b,z)local C,C,C,C,C,C,C,C,f0,aV=hy(z)if z<18 then return N(1,g*55//100)end
if aV:find('h%d')then return N(1,g*8//10)end
if z==68 then return g*3//4 end
local r=cU().w[z]return N(1,g*(f0>0 and r and V(r*100//f0,20,100)or 100)//200)
end
zOo[10]=function()local c=a.st.hero
if c.jail or c.army or c.dead then return d(-3948)end
if a.st.min>=720 then return a.F(d(-465),a.clock(720))end
end
zOo[11]=function(b)local t,F,ag=cU(),{},j6(b)if w.count(b,'market')==0 then return F end
local dl,m=gj(),a.year()for f=1,ag.cls+1 do
local z=18+a.hash(b.id*41+f*17,dl+3)%(er-17)
for C=18,er do
local C,C,C,aW,at,g,C,C,f0,aV=hy(z)if aV:sub(1,1)=='k'and f0>=30 and not aV:find('h%d')and g>=200 and m>=aW and m<=at+25 then break end
z=z>=er and 18 or z+1
end
local jd=t.used[b.id*100+z]for C,D in ipairs(F)do jd=jd or D==z end
if not jd then F[#F+1]=z end
end
return F
end
zOo[12]=function(b,z,m,gY)local u=jL:get(z)local aT,aI=cQ(b,z)local C,C,C,C,C,C,fp,P,f0,aV=hy(z)local qL,b4=bi(b,z),ck(z)local by,bJ=aV:sub(1,1)=='n',aV:find('b%d')jz(m,88)s.bold(16,m+5,a.T(u[1]),20)oH(m+7,jc(fp)..d(-3997)..jc(P)..d(-3998)..(z>=18 and(aT*5<=aI*4 and d(-3999)or aT*4>=aI*5 and d(-4000))or''),16)
if u[2]then k9(16,m+27,a.T(u[2]),446)end
local r=b4 and f0>0 and cU().w[z]s.text(16,m+58,(qL>0 and qL..d(-4001)or'')..(r and d(-4002)..r or b4 and(hm(z)and d(-4003)or d(-4004))or''),16)if b4 and(by or z==2)then s.btn(138,m+44,100,40,d(-4005),function()cn(hK(z))end)
elseif qL>0 and not bJ and not by and z>1 and not gY and iI(b)then s.btn(138,m+44,100,40,d(-4006),function()cn(nU(b,z,true))end)end
if gY then return end
if b4 and not bJ then s.btn(241,m+44,114,40,d(-4007)..a.money(qH(b,z)),function()cn(FO(b,z))end)end
if qL>0 then s.btn(358,m+44,112,40,d(-4008)..a.money(aT),function()cn(nU(b,z))end,true)end
end
zOo[13]=function()
local b=E.town()local ag,t=j6(b),cU()local R,k={},{0,0,0,0,0,0,0,0}for z=1,er do
if bi(b,z)>0 or ck(z)then
local v=hq[z]:byte(1)-48
k[v]=k[v]+1
if v==zZz.mG0 then R[#R+1]=z end
end
end
local hg=ff(b)k[8]=#hg
if zZz.mG0==8 then R=hg end
local fp,P=fA()local eo,k0=eK()local gY=ct()local e={{'h',ag.goods and d(-4011)or d(-4012)},{'s',d(-4013)..jc(fp)..'/'..jc(eo)..d(-4014)..jc(P)..'/'..jc(k0)..d(-4015)..a.money(b.biz)},
{'img',94,function(C,C,m)for f=1,8 do s.btn(8+(f-1)%4*117,m+(f-1)//4*45,113,41,a.T(vj[f])..' '..k[f],function()zZz.mG0=f;s.page=1 end,nil,f==zZz.mG0)end
end}}if gY then e[#e+1]={'s',gY}end
if#R==0 then
e[#e+1]={'t',d(-4016)}
end
for C,z in ipairs(R)do
e[#e+1]={'img',93,function(C,C,m)if zZz.mG0==8 then GO(b,z,m,gY)else F0(b,z,m,gY)end end}end
return e
end
zOo[17]=function(b,z,fZ)local c,t=a.st.hero,cU()local aj=ct()if aj then return aj end
if bi(b,z)<=0 then return d(-3949)end
local g=cQ(b,z)if c.cash<g then return d(-3950)end
local bJ=hq[z]:match('b(%d)')if bJ then
if tonumber(bJ)<=t.bag then return d(-3951)end
elseif z==1 then
if c.stock>18 then return d(-471)end
elseif not fZ then
if z==7 and aQ(7)>0 then return d(-3952)end
aj=fO(z)if aj then return aj end
end
local cB=not fZ and ko(z)and aQ(z)==0
a.pay('hero',{b.id,'biz'},g,'goods')t.b[b.id*100+z]=(t.b[b.id*100+z]or 0)+1
if bJ then t.bag=tonumber(bJ)elseif z==1 then c.stock=c.stock+2
elseif fZ then t.loc[b.id*100+z]=(t.loc[b.id*100+z]or 0)+1;return d(-3953)else
local c5=aQ(z)==0
bR(z)
local u=jL:get(z)if c5 and u.start then eP.fx(u.start,b)end
if cB and hm(z)then return a.T(u[1])..d(-3954)end
end
end
zOo[18]=function(b,z)local c,t=a.st.hero,cU()
local aj=ct()if aj then return aj end
if not ck(z)or hq[z]:find('b%d')then return d(-3955)end
local aA=qH(b,z)if b.biz<aA then return d(-3956)end
if z==1 then c.stock=c.stock-2 else d3(z)end
a.pay({b.id,'biz'},'hero',aA,'goods')t.b[b.id*100+z]=(t.b[b.id*100+z]or 0)-1
end
zOo[19]=function(au)if au then a.note(au)end end
zOo[40]=function(e,b,j)local f=w.at(b,j)if not f or not w.isOpen(b,j)or b.id~=a.st.hero.town then return end
local e6=f.tags or''
local v=e6:find('goods',1,true)and 2 or e6:find('food',1,true)and 1 or(e6:find('medicine',1,true)or e6:find('heal1',1,true))and 5
if v then e[#e+1]={'b',a.T(vj[v])..d(-4058),function()zZz.mG0=v;s.go('shop')end}end
if f.id=='market'or f.id=='paper'then e[#e+1]={'b',d(-4030),s.link('cars')}end
if f.id=='workshop'and cU().cars[1]then e[#e+1]={'b',d(-4027),s.link('garage')}end
end
end
do
local a,aR,u6=Sim.coldEnv[5383]()
zOo[14]=function(R,M)if not R or#R==0 then return nil end
local K,nC=0,{}for j,z in ipairs(R)do
local r=aR.weight(u6:get(M and M..'_'..z or tostring(z)))nC[j]=r;K=K+r
end
if K<=0 then return nil end
local l=a.rnd(K)for j,r in ipairs(nC)do l=l-r;if l<=0 then return R[j]end end
return R[#R]end
end
do
local E,Q,U,a,ak,eb=Sim.coldEnv[5403]()
zOo[15]=function(g,i)i=i or{};i.pf,i.pn,i.ps,i.nm=g.f and true or false,g.n or 1,g.s or 1,g.name and g.name[2]or nil;return i end
zOo[16]=function(g,A)
local c,aF=a.st.hero,{}local bg=E.age()local function ab(f,k,av)if f~=A.palLast and(A.used[f]or 0)<(av or 2)then for C=1,k do aF[#aF+1]=f end end end
ab('fish',2,3);ab('drink',1);ab('blood',1,1);ab('alibi',bg<50 and 2 or 1,1)if c.home and c.home.town==c.town then ab('home',1,1)end
local yz=false
for C,D in ipairs(A.owed)do if D.k==2 and eb(D)==g then yz=true end end
if not yz then ab('money',3)end
if not g.wed and bg>=22 and bg<50 then ab('wed',3,1)end
if c.cash>=60*Q then ab('bet',2,1)end
if c.cash>=2000*Q or bg>=35 then ab('word',1,3)end
return aF[1]and a.Self.choose(aF,'pal')end
zOo[65]=function()local t=ak:get('gifts');return t[U.gift or 1]or t[1]end
end
do
local T,a,c8,d,iR,s=Sim.coldEnv[5447]()
zOo[20]=function()local c=a.st.hero
local e={{'h',d(-11343)}}if c.lastActs then
e[#e+1]={'s',d(-12747)}for C,z in ipairs(c.lastActs)do e[#e+1]=s.action(z)end
end
e[#e+1]={'t',d(-12748)}
for z in c8:gmatch('%S+')do
local j=iR(c.favs,z)e[#e+1]={'b',(j and'- 'or'+ ')..a.T(T.by[z].name),function()local R=c.favs or{}if j then table.remove(R,j)elseif#R<2 then R[#R+1]=z end
c.favs=R
end,nil,not j and c.favs and#c.favs>=2 and d(-12749)or nil}
end
return e
end
end
do
local Bf,a=Sim.coldEnv[5384]()
zOo[21]=function(y)return a.T(Bf[y>=95 and 6 or y>=80 and 5 or y>=60 and 4 or y>=40 and 3 or y>=20 and 2 or 1])end
end
do
local CP,E,G,Gc,W,_,a,af,by,d,dk,gz,mU,ow,q4,ql,qq,s,w,zZz=Sim.coldEnv[5419]()
zOo[23]=function(c)if c.name or not c.n then return c.name or{'02L','02L'}end
local i,e=_.pairs({f=c.sex==2,n=c.n,s=c.s})return{i[1]..' '..e[1],i[2]..' '..e[2]}end
zOo[24]=function(n)return string.format('%02d.%02d.%d',n.day%28+1,n.day%336//28+1,n.y0+n.day//336)end
zOo[25]=function()local q,c=a.st,W()return{seed=q.seed,n=ow(c),c=w.pair(E.town()),cash=c.cash+c.bank,day=q.day,y0=q.y0}end
zOo[26]=function(i)return function()q4(i)end end
zOo[27]=function()local F7=af().slots
local c=a.st and a.st.hero
local cA=c and not c.dead
local e={{'h',d(-9006)}}for j=0,5 do
local n=j==0 and cA and qq()or F7[j]local bK,t=n and G(n.n)..', '..CP(n),{'g'}e[#e+1]={'s',(j==0 and d(-9007)or d(-9008)..j)..': '..(n and bK..' · '..G(n.c)..' · '..a.money(n.cash)or d(-9009))}
if n and not(j==0 and cA)then
t[2]={d(-9010),gz(d(-9011)..j..'?',d(-9012),d(-9010),q4,{0,j})}
end
if cA and j>0 then
t[#t+1]={d(-9013),n and gz(d(-9014)..j..'?',bK..d(-9015),d(-9016),q4,{1,j})or by({1,j})}end
if n and(j>0 or not cA)then
t[#t+1]={d(-9017),gz(d(-9018),bK..d(-9019),d(-9017),q4,{2,j})}end
if t[2]then e[#e+1]=t end
end
return e
end
zOo[29]=function()return a.keepFile('simkeep.txt',a.dump(af()))end
zOo[30]=function(i)local j,o,f=i[2],ctx.storage,af()local x='sim'..j..'.txt'local ax=f.slots[j]local jw=ax and ax.alt
if i[1]==1 then
local jV=ax and not jw or nil
if not(a.save()and a.writeFile(jV and x..'b'or x,a.saved()))then
a.note(d(-9002));return
end
local pW=qq()pW.alt=jV
f.slots[j]=pW
if not mU()then
f.slots[j]=ax
a.note(d(-9003));return
end
a.note(d(-9004)..j..'.')return
elseif i[1]==2 then
if j==0 then a.forget()else pcall(o.remove,o,x);pcall(o.remove,o,x..'b')end
f.slots[j]=nil
else
local aa,n=pcall(o.read,o,jw and x..'b'or x)if not(j>0 and aa and a.restore(n)or j==0 and a.load())then
a.note(d(-9005))
return
end
f.slots[0]=qq()s.home(W().dead and'dead'or'hero')end
if not mU()then a.note(d(-9003))end
end
zOo[78]=function(b5)return function()zZz.ng0,s.page=b5,1;if s.stack[#s.stack][1]~='roster'then s.go('roster')end end end
zOo[79]=function()local e=Gc()table.insert(e,{'g',{d(-9006),dk('slots')},{d(-9020),ql(2)},
{d(-9029),dk('help')},{a.ru and'English'or'Русский',function()a.setLang(not a.ru)end},{d(-9040),function()if a.st and a.st.hero and not a.st.hero.dead and not a.save()then return end;a.note(d(-9038));pcall(ctx.quit,ctx)end}})
return e
end
end
do
local a,jB,nH,zZz=Sim.coldEnv[5406]()
zOo[28]=function(ah,fi)if not(ctx and ctx.storage)then return false end
local C,k,x=a.readFile(ah)local aa=a.writeFile(x==ah..'b'and ah or ah..'b',fi..'\n#'..((k or 0)+1))if not aa and a.Log then a.Log.err('save',ah..' write failed')end
return aa
end
zOo[77]=function()if not(ctx and ctx.storage)then return end
if zZz.hw0==nil then
local n=jB(nH)local aa,c=pcall(a.parse,n or'')if aa and type(c)=='table'and type(c.age)=='number'and type(c.year)=='number'then zZz.hw0=c
elseif n and n:sub(1,1)~='{'then zZz.hw0=n
else zZz.hw0=a.saved()and''or false end
end
if not zZz.hw0 then return end
if type(zZz.hw0)=='table'then
local aa,ah=pcall(a.Hero.name,zZz.hw0)return aa and type(ah)=='string'and ah..', '..zZz.hw0.age..' · '..zZz.hw0.year or''end
local du,dz=zZz.hw0:match('^([^\n]*)\n?(.*)$')return not a.ru and dz~=''and dz or du
end
zOo[80]=function(n)if type(n)~='string'or n:sub(1,3)~='S1{'then return end
if n:sub(-1)=='}'then return 0 end
local k=tonumber(n:match('\n#(%d+)$'))if k and math.type(k)=='integer'and k<2147483647 then return k end
end
end
do
local w=Sim.coldEnv[5380]()
zOo[31]=function(b,j)local f=w.at(b,j)local C,u,B=w.labour(b)return B>0 and f.jobs*u//B or 0
end
end
do
local AQ,By,E,FH,T,_,a,af,as,d,eF,ic,s,sI,sz,w,yN,yw=Sim.coldEnv[5397]()
zOo[32]=function(e,M,al,z,h,I)
if not a.Money then return end
local c=a.st.hero
local k=al-a.Money.own(M,al)c.cash=c.cash+k
local aj=T.can(T.by[z],nil,h)c.cash=c.cash-k
if not aj then e[#e+1]=a.Money.creditRow(M,al,function()return T.run(T.by[z],nil,h)and true or false end,I)end
end
zOo[33]=function(g)local o=w.condOf(g);return a.F(d(-869),o,a.T(AQ[o]))end
zOo[34]=function(b,j)local c=a.st.hero
local f,g=w.at(b,j)if not f and g~=0 then return d(-902),d(-903)end
if not f then return d(-904),a.F(d(-905),a.money(w.land(b)))end
local cb,a2=w.stageOf(g),w.condOf(g)if a2==0 then return d(-906)..a.lower(a.T(f.name)),d(-907)end
local n
if cb==1 and a.Hall and a.Hall.selfSite(b,j)then n=d(-908)elseif cb==1 then n=a.F(d(-909),w.numOf(g))elseif cb==2 then n=d(-910)..sz(g)
elseif f.cap>0 then n=a.F(d(-911),w.numOf(g),f.cap)..sz(g)else n=a.F(d(-912),w.staff(b,j),f.jobs)..sz(g)end
local aQ=w.ownerOf(g)if aQ==2 then n=n..d(-913)elseif aQ==1 then n=n..d(-914)end
if c.home and c.home.town==b.id and c.home.plot==j then n=n..d(-915)end
if c.job and c.job.town==b.id and c.job.plot==j then n=n..d(-916)end
return a.T(f.name),n
end
zOo[35]=function(e,b,j)local c=a.st.hero
local f,g=w.at(b,j)local gW=function()end
if not f or w.condOf(g)==0 or w.stageOf(g)==2 and w.ownerOf(g)~=2 then
do
local h4=af.list[af.by.hut]e[#e+1]={'b',d(-930),function()s.go('project',{t=b.id,at=j,home=true,who='hero'})end,d(-830)..a.money(w.cost(b,h4)*45//100+(w.ownerOf(g)==2 and 0 or w.land(b))+(f and a.Hall.razeCost(b,f)or 0)),c.town~=b.id and d(-931)or nil}
if f then e[#e+1]={'s',a.F(d(-932),a.money(a.Hall.razeCost(b,f)))}end
end
if not f and w.ownerOf(g)==2 then
local K=w.land(b)*4//5
e[#e+1]={'b',d(-933),function()s.go('biz_open',{at=j})end}
e[#e+1]={'b',d(-934),function()s.ask(d(-935),a.money(K),d(-823),function()if b.gov<K then return d(-936)end
a.pay({b.id,'gov'},'hero',K,'sale');b.plots[j]=0;w.touch(b);s.back()return a.F(d(-937),a.money(K))end)end,a.money(K),c.town~=b.id and d(-931)or nil}
end
return
end
local aQ=w.ownerOf(g)local cA=c.home and c.home.town==b.id and c.home.plot==j
if aQ==2 then
e[#e+1]={'r',d(-938),cA and d(-939)or a.money(w.yield(b,j))..d(-818)}
if not cA then e[#e+1]=eF('sell',nil,j,nil,a.money(w.price(b,j)*4//5))end
if f.cap>0 and not cA and w.isOpen(b,j)then e[#e+1]=eF('move_in',nil,j)end
elseif aQ==0 and w.stageOf(g)~=1 then
e[#e+1]={'r',d(-940),a.money(w.price(b,j))}
local aL=a.Life and a.Life.why(b,j)if aL and#aL>0 then e[#e+1]={'s',a.F(d(-941),table.concat(aL,', '))}end
if f.cap>0 and w.isOpen(b,j)then
e[#e+1]=eF('rent',nil,j,d(-942),a.money(w.rentAt(b,j))..d(-818))
end
if f.cap>0 and f.cap<=8 and w.numOf(g)==0 and w.isOpen(b,j)then e[#e+1]=eF('buy_home',nil,j,d(-943),a.money(w.price(b,j)))yw(e,'h',w.price(b,j),'buy_home',j,b.id*1000+j)else e[#e+1]=eF('buy',nil,j,nil,a.money(w.price(b,j)));yw(e,'b',w.price(b,j),'buy',j,b.id*1000+j)end
end
end
zOo[36]=function(j)local q,c,b=a.st,a.st.hero,E.town()local ah,az=yN(b,j)local e={{'h',ah},{'t',a.Civic.ward(b,w.wardOf(j))..'. '..az}}local f,g=w.at(b,j)if f and w.condOf(g)==0 then e[#e+1]={'note',FH(b,j,f)}end
local k=#e
if f and w.isOpen(b,j)then
for C,i in ipairs(T.list)do
if i.tag and T.place(i,j)==j and T.shown(i)then
if i.id=='put'or i.id=='take'then
e[#e+1]=s.moneyRow(i,j)elseif i.id=='letter'then e[#e+1]={'b',a.T(i.name),s.link('people')}elseif i.id=='build_home'then e[#e+1]={'b',a.T(i.name),s.link('home')}
else e[#e+1]=eF(i,j)end
end
end
if c.job and c.job.town==b.id and c.job.plot==j then e[#e+1]=eF('shift')end
for C,y in ipairs(E.vacancies(b))do
if y.plot==j then e[#e+1]=eF('apply',nil,y,d(-944)..a.Work.title(b,j,y.tier),a.money(a.Work.weekPay(c,{town=b.id,plot=j,tier=y.tier}))..d(-818))end
end
end
sI(e,b,j)for C,a3 in ipairs(s.spotMore)do a3(e,b,j)end
if#e==k then e[#e+1]={'s',d(-945)}end
e[#e+1]={'b',d(-946),function()s.openWard(w.wardOf(j),j)end}
return e
end
zOo[64]=function(b,j,f)local c=a.hash(b.id,j,77,a.st.seed or 0)local bG=a.st.y0
local kI=bG-15-c%50
local Dg=kI+4+c//7%math.max(1,bG-kI-5)
local aw={n=1+c//13%12,s=1+c//31%16}local k,x=_.pairs(aw)local eD={kI,a.T(k),a.T(x),a.lower(a.T(f.name)),Dg}local function ez(I,l2)local R=By:get(I);return a.F(a.T(R[1+c//l2%#R]),table.unpack(eD))end
local ej=(f.cat=='home'or f.cat=='prod'or f.cat=='trade')and f.cat or'other'
local n=ez(ej,3)..' '..ez((ej=='prod'or ej=='trade')and c%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(b)if i and c%2==0 then n=ez(ej,3)..' '..a.F(d(-901),i)end
return n..' '..ez('left',11)end
zOo[73]=function()local q,c=a.st,a.st.hero
local e={{'h',d(-846)}}local function aJ(b,au,bn)e[#e+1]={'b',au,function()s.mapAt(b,bn)end}end
e[#e+1]={'b',d(-845),s.link('compare')}
aJ(E.town(),d(-847)..w.name(E.town()))if c.home then local b=q.towns[c.home.town];aJ(b,d(-848)..w.name(b)..', '..a.T((w.at(b,c.home.plot)).name),c.home.plot)end
if c.job then local b=q.towns[c.job.town];aJ(b,d(-849)..w.name(b)..', '..a.T((w.at(b,c.job.plot)).name),c.job.plot)end
if as.estates then e[#e+1]={'b',d(-850),s.link('estates')}end
return e
end
zOo[75]=function(t,ke,kf,n)local function _(R)local F={}
for f=1,#R,2 do F[f]=ke+R[f]*n//100;F[f+1]=kf+R[f+1]*n//100 end
return F
end
local function jA(R,e7)t:polygon(_(R),{fill=true,color=e7 and 0 or nil})end
local function pQ(h,m,l,e7)t:circle(ke+h*n//100,kf+m*n//100,l*n//100,{fill=true,color=e7 and 0 or nil})end
pQ(374,72,32)jA({240,150,440,250,240,350,40,250})t:polygon(_({40,257,240,357,240,388,40,288}),{})for f=1,2 do local v=f*10;t:line(ke+40*n//100,kf+(257+v)*n//100,ke+240*n//100,kf+(357+v)*n//100)end
jA({240,357,440,257,440,288,240,388})local function tQ(cC,bF,P,lL,l,k4,uy)
jA({cC,bF-7,l+8,k4+3,P-8,lL+3},true)jA({cC,bF,l,k4,P,lL})local dp=bF+uy
local function bv(bA,bG,b)return bA+(cC-bA)*(100-b)//100,bG+(bF-bG)*(100-b)//100 end
local b6,ch=bv(P,lL,uy*100//(lL-bF))local ba,a8=bv(l,k4,uy*100//(k4-bF))local r=ba-b6
jA({cC,bF+6,ba-5,a8,b6+r*78//100,dp+9,b6+r*60//100,dp-4,b6+r*42//100,dp+12,b6+r*24//100,dp-2,b6+5,ch},true)end
tQ(210,56,96,228,326,222,56)tQ(126,128,60,254,198,244,34)tQ(320,112,246,240,412,250,40)local a7={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for f=1,#a7-5,3 do
local bA,bG,rl,bj,aE,o_=a7[f],a7[f+1],a7[f+2],a7[f+3],a7[f+4],a7[f+5]local b3,b7=bj-bA,aE-bG
local k=math.max(1,math.floor(math.sqrt(b3*b3+b7*b7)))local cC,bF=-b7*100//k,b3*100//k
jA({bA+cC*rl//200,bG+bF*rl//200,bj+cC*o_//200,aE+bF*o_//200,bj-cC*o_//200,aE-bF*o_//200,bA-cC*rl//200,bG-bF*rl//200},true)
pQ(bj,aE,o_//2,true)end
local function mK(bb,aI,c)local function eq(u)local b=c//3
local ao={bb,aI-c-u}local fr={}for j=1,3 do
local m=aI-c+j*b-b//5
local iH=c*(4+j*5)//40
fr[#fr+1]={iH+u,m+u}if j<3 then fr[#fr+1]={iH*5//10+u,m-b//6+u}end
end
for C,p in ipairs(fr)do ao[#ao+1]=bb+p[1];ao[#ao+1]=p[2]end
for j=#fr,1,-1 do ao[#ao+1]=bb-fr[j][1];ao[#ao+1]=fr[j][2]end
return ao
end
jA(eq(5),true)jA({bb-7,aI-8,bb+7,aI-8,bb+7,aI+12,bb-7,aI+12},true)jA(eq(0))jA({bb-3,aI-8,bb+3,aI-8,bb+3,aI+8,bb-3,aI+8})
end
mK(118,266,78);mK(170,298,52);mK(362,264,70);mK(318,302,44)end
zOo[76]=function()local e={{'img',424,function(t,h,m,r)ic(t,240-240*98//100,m-36,98)s.mid(0,480,m+358,'LIFE 17',44,true)s.mid(0,480,m+401,d(-792),20)
s.text(12,m-2,a.ver,14)end}}local r=a.saveTitle()if r then
if r==''then r=nil end
e[#e+1]={'b',r and d(-793)..r or d(-794),function()if a.load()then s.home(a.st.hero.dead and'dead'or'hero')else a.note(a.noRoom or d(-795))end end}
end
e[#e+1]={'g',{d(-796),s.link('creator')},{d(-797),function()local U=a.Create
a.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 7)U.reroll();U.code='';U.origin=1+a.Face.dice(#a.Story.ORIGINS)-1
s.go('origin')end}}return e
end
end
do
local d,hZ,iv,s,w=Sim.coldEnv[5401]()
zOo[37]=function(f)return iv:index(f.id)~=nil end
zOo[38]=function(e,b,j)
local f,g=w.at(b,j)if not f or f.cap==0 or w.condOf(g)==0 or w.stageOf(g)==1 then return end
if w.ownerOf(g)==2 then
e[#e+1]={'b',d(-1490),function()hZ(b,j);s.go('house',{t=b.id,i=j,own=true})end}
else
e[#e+1]={'b',d(-1491),function()s.go('house',{t=b.id,i=j})end}end
end
end
do
local cN,d,s,w=Sim.coldEnv[5402]()
zOo[39]=function(e,b,j)
if not w.isOpen(b,j)then return end
local e6=w.at(b,j).tags or''if e6:find('ads',1,true)or e6:find('mail',1,true)then
e[#e+1]={'b',d(-2013),function()cN.view=nil;s.go('press')end}end
end
end
do
local _,a,a6,bz,d,dl,fv,ib,s,w=Sim.coldEnv[5410]()
zOo[41]=function(I,l2)local l=a6(a.st.seed,I,l2)return{f=l%5<2,n=l//5%12+1,s=l//60%16+1,age=30+l//960%41,tm=l//39360%4+1}
end
zOo[42]=function(b,j)local f,g=w.at(b,j)if not f or g>>16&3~=0 or g>>6&3==1 or g>>18&15==0 then return end
local I=b.id*1000+j
local p=bz(I,951)
p.key,p.d,p.i,p.t,p.k,p.ad=I,dl().o[I]or{},j,b,f,fv(b,j,g)return p
end
zOo[43]=function(e,b,j)local p=ib(b,j)if p then e[#e+1]={'b',d(-5449).._.name(p),function()s.go('owner',j)end,(p.d.a or p.ad)and d(-5450)or nil}end
local f=w.at(b,j)local n=f and w.isOpen(b,j)and f.tags or''if n:find('bank',1,true)then
e[#e+1]={'b',d(-5451),s.link('bank')}e[#e+1]={'b',d(-5452),s.link('stock')}
elseif n:find('ads',1,true)then e[#e+1]={'b',d(-5453),s.link('press_man')}end
end
end
do
local Z,b4,cG,d,s,w=Sim.coldEnv[5411]()
zOo[44]=function(e,b,j)if b4(b,j)and w.stageOf(b.plots[j])~=1 and Z(b.id*1000+j)then
e[#e+1]={'b',d(-6102),cG(s.go,'biz_one',b.id*1000+j)}
end
end
end
do
local Bt,E,N,Q,W,a,cm,d,eC,eR,eS,pI,s,w=Sim.coldEnv[5412]()
zOo[45]=function(e,b,j)local f,g=w.at(b,j)if not f then return end
if f.id=='townhall'and w.isOpen(b,j)then e[#e+1]={'b',d(-5039),s.link('hall')}end
if w.ownerOf(g)==1 and w.isOpen(b,j)and W().mayor~=b.id and w.has(b,'office')and not Bt[f.id]then
e[#e+1]={'b',d(-6703),function()s.go('tbuy',j)end}end
end
zOo[74]=function()local o,b=eR(),E.town()local X,B=o.of,pI()
local e={{'h',d(-6528)}}if not X and not B then e[2]={'t',d(-6630)};return e end
local R=eC:get('stance')local jp=X and(20+eS(b)*15)*Q or(4+eS(b)*3+(B and B.tier or 1)*4)*Q
for f=1,3 do
e[#e+1]={'b',(o.st==f and'[x] 'or'[  ] ')..a.T(R[f][1]),function()o.st=f end,f==3 and'+'..a.money(jp)..d(-818)or nil}e[#e+1]={'s',a.T(R[f][2])}end
e[#e+1]={'bar',d(-6631),X and X.susp or o.dirt}local b8=cm(b)
e[#e+1]={'s',(o.st==1 and B and a.F(d(-6632),N(1,12-o.honor))or'')..d(-6633)..(b8<=3 and d(-6634)or b8<=7 and d(-4994)or d(-6635))..d(-6636)}
return e
end
end
do
local G,L,N,Q,W,a,cp,d,fk,rA,s,w=Sim.coldEnv[5413]()
zOo[46]=function(e,b,j)local f=w.at(b,j)if not f or f.id~='court'and f.id~='police'or not w.isOpen(b,j)then return end
local q,c=a.st,W()e[#e+1]={'b',d(-7175),s.link('law')}
if f.id~='court'then return end
e[#e+1]={'s',d(-7238)}e[#e+1]={'b',d(-7239),function()
local k=a.rnd(rA.n)local o=rA:get(k)q.min,c.energy,c.did.jury=q.min+180,N(0,c.energy-8),q.day//7
fk('judge',{id='jury',lv=1,n=k,q=4,q2=5},function(bt)local K=L(b.gov,8*Q*N(bt,25)//100)a.pay({b.id,'gov'},'hero',K,'jury')
a.note(G(o[1])..': '..cp(G(o[5]))..' '..(bt>=50 and d(-7240)or d(-7241))..' +'..a.money(K))
end)end,'3'..d(-7242),c.jail and d(-7140)or c.traits and c.traits.record and d(-7243)or c.did.jury==q.day//7 and d(-7244)or q.min+180>a.DAY and d(-466)or nil}
end
end
do
local N,T,a,a1,cR,d,gQ,mn,oB,s,sM,w=Sim.coldEnv[5414]()
zOo[47]=function(b,z)local I=mn[z]if not I then return end
local k,cs=gQ(b,I),N(1,w.count(b,z))local m=k//cs
return a.T(cR:get('left')[m<=0 and 1 or m<=3 and 2 or m<=7 and 3 or m<=14 and 4 or 5])end
zOo[48]=function(b,j)local g=b.plots[j]return g and g>0 and w.stageOf(g)==2 and w.ownerOf(g)~=2
end
zOo[49]=function(e,b,j)local f=w.at(b,j)if sM(b,j)then
e[#e+1]={'s',a1.gone(b)and d(-7354)
or w.ownerOf(b.plots[j])==1 and d(-7355)or d(-7356)}
e[#e+1]=oB(T.by.ruin_look,j)e[#e+1]=oB(T.by.ruin_sleep,j)end
local bi=f and a1.left(b,f.id)if bi then e[#e+1]={'r',a.T(cR:get('res')[mn[f.id]][2]),bi}end
end
zOo[68]=function(c,b,C,j)if not sM(b,j)then return d(-7326)end
if c.did['ruin'..b.id..':'..j]==a.st.day then return d(-7327)end
end
zOo[69]=function(c,b,C,j)if not sM(b,j)then return d(-7326)end end
zOo[70]=function(i,j,et)local aj=T.can(i,nil,j)return{'b',a.T(i.name),function()local aa=T.run(i,nil,j)if a.st.hero.dead then a.forget();s.home('dead')elseif aa and i.id=='ruin_sleep'then a.save();s.home('hero')end
end,nil,aj}end
end
do
local B6,G,J,W,a,aH,ak,c4,cJ,ck,d,kH,rU,s,sW,sb,w,y5,zZz=Sim.coldEnv[5415]()
zOo[50]=function(e,b,j)if not w.isOpen(b,j)then return end
local e6=' '..(w.at(b,j).tags or'')..' 'local c=W()if e6:find(' heal1 ',1,true)or e6:find(' heal2 ',1,true)then c4.aids(e,b)end
if e6:find(' heal2 ',1,true)then
for C,f in ipairs{'arm','leg'}do if ck(f)==1 then e[#e+1]=B6(b,f)end end
end
if e6:find(' sport ',1,true)or e6:find(' dance ',1,true)or e6:find(' drink ',1,true)then
e[#e+1]={'b',d(-7766),s.link('ring')}
end
if e6:find(' dance ',1,true)or e6:find(' show ',1,true)or e6:find(' drink ',1,true)or e6:find(' coffee ',1,true)or e6:find(' sport ',1,true)then
local cT=kH()e[#e+1]={'b',cT and'«'..G(ak:get('names')[cT.nm])..'»: '..y5(cT.f)or d(-7767),function()zZz.b50=1;s.go('band')end}
end
if b.cap and e6:find(' office ',1,true)and not c.army then
local r=sb(J.natOf(b))e[#e+1]={'b',r and d(-7768)or d(-7769),function()
a.note(sW(r and true or false))end,r and''or a.money(w.wage(b,rU[cJ().mil or 1]))..d(-818)}end
end
zOo[71]=function(f)local c=W()if f=='eye'then return c4.get(c,'eyes')==2 and 1 or nil end
local A=aH[f]if not A then local b=c.traits;return b and b[f]or nil end
if c4.get(c,A[1])~=A[2]then return nil end
return c.aid and c.aid[A[1]]and 2 or 1
end
end
do
local N,a,bU,d,kh,mZ,oF,s,w=Sim.coldEnv[5424]()
zOo[51]=function(b)
local X=a.st.civ and a.st.civ.of
return X and X.c==b.id and a.st.hero.town==b.id and X
end
zOo[52]=function(b,f,g)local aQ=w.ownerOf(g)if aQ==2 then return'hero'end
if mZ(b)and(aQ==1 or f.id=='church')then return'gov'end
end
zOo[53]=function(b,j)return b.rz and b.rz[j]end
zOo[54]=function(e,b,j)local f,g=w.at(b,j)if not f then return end
if w.condOf(g)==0 then
if w.ownerOf(g)==2 or mZ(b)and w.ownerOf(g)==1 then
e[#e+1]={'b',a.F(d(-11002),a.money(oF(b,f))),function()s.go('hall_raze',{t=b.id,i=j})end}end
end
if w.condOf(g)==0 or w.stageOf(g)==1 then return end
if f.cap==0 and a.House and a.House.drawn(f)then
e[#e+1]={'b',f.open and d(-11003)or d(-11004),function()s.go('house',{t=b.id,i=j})end}end
if bU.razing(b,j)then e[#e+1]={'s',a.F(d(-10960),b.rz[j][1])}
elseif kh(b,f,g)then
local aJ={'g',{d(-1524),function()s.go('repair',{t=b.id,i=j})end}}if bU.canRaze(b,f,g,j)then aJ[3]={d(-1526),function()s.go('hall_raze',{t=b.id,i=j})end}end
e[#e+1]=aJ
end
end
zOo[72]=function(b,f)return N(500,w.cost(b,f)//10)end
end
do
local a,cP,d,uH,w,yk=Sim.coldEnv[5425]()
zOo[55]=function(b,j)local F={}local A,k,Ad=yk(j),cP(b,j),uH(b)local yX=a.Civic.wardInfo(b,w.wardOf(j)).prestige
if yX>=7 then F[#F+1]=d(-11006)elseif yX<=3 then F[#F+1]=d(-11007)end
if A>=8 then F[#F+1]=d(-11008)elseif A<0 then F[#F+1]=d(-11009)end
if k>=6 then F[#F+1]=d(-11010)elseif k<=-6 then F[#F+1]=d(-11011)end
if Ad>=8 then F[#F+1]=d(-11012)elseif Ad<=-8 then F[#F+1]=d(-11013)end
return F
end
end
do
local a,d,fV,tR,w=Sim.coldEnv[5429]()
zOo[56]=function(b,j)local n=a.st.self
if n and n.t==b.id and n.i==j then
if w.ownerOf(b.plots[j])~=2 or w.stageOf(b.plots[j])~=1 then a.st.self=nil;return end
return n
end
end
zOo[57]=function(e,b,j)local n=tR(b,j)if not n then return end
local q,c=a.st,a.st.hero
local df=c.town~=b.id and d(-11110)or q.min+210>a.DAY and d(-10969)
or c.job and n.day==q.day and d(-11111)or c.energy<25 and d(-467)or nil
e[#e+1]={'b',d(-11112),function()fV(b,j)end,d(-11113),df}
e[#e+1]={'s',a.F(d(-11114),n.left)}end
end
do
local a,cx,d=Sim.coldEnv[5382]()
zOo[58]=function(e,b)local c=a.st.hero
for C,i in ipairs({{'eyes',1,300,{'03W','03W'}},{'ears',2,400,{'03X','03X'}}})do
local z=i[1]local y=cx.get(c,z)if y>=1 and y<=i[2]and not(c.aid and c.aid[z])then
local K=a.px(i[3])e[#e+1]={'b',a.T(i[4]),function()if c.cash<K then return a.note(d(-226))end
a.pay('hero',{b.id,'biz'},K,'care')cx.give(c,z)a.note(z=='eyes'and d(-227)
or d(-228))end,a.money(K),c.cash<K and d(-226)or nil}end
end
end
end
do
local a,d,w=Sim.coldEnv[5387]()
zOo[59]=function(c)if not c.ill then return d(-512)end
if c.ill.sev==2 then return d(-513)end
if c.ill.len<=c.ill.days+1 then return d(-514)end
end
zOo[60]=function(c)if(c.dress or 0)>60 then return d(-529)end end
zOo[61]=function(c,b,j,h)if not(h and w.isOpen(b,h))then return d(-627)end
local f,g=w.at(b,h)if f.cap==0 or f.cap>8 then return d(-633)end
if w.numOf(g)>0 then return d(-634)end
if w.ownerOf(g)==2 then return d(-635)end
if c.cash<w.price(b,h)then return a.F(d(-636),a.money(w.price(b,h)))end
end
zOo[62]=function(c,b,j,h)local f,g=w.at(b,h or 0)if not f then return d(-648)end
local aQ=w.ownerOf(g)if aQ==2 then return d(-649)end
if aQ==1 then return d(-650)end
if w.condOf(g)==0 then return d(-651)end
if w.stageOf(g)==1 then return d(-652)end
if c.cash<w.price(b,h)then return a.F(d(-653),a.money(w.price(b,h)))end
end
end
do
local a,bo,d=Sim.coldEnv[5388]()
zOo[63]=function(c,b,j,g)local aj=bo(c,b,j,g)if aj then return aj end
if g.last==a.st.day then return d(-730)end
end
end
Sim.ov=zOo error('',0)
