return{function()
do
local a=Sim
local d,s,E,w,J,af,T,am,_=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local as=s.screens
local V,N,L=a.clamp,math.max,math.min
local cM={}a.Press=cM
local Q=a.Story and a.Story.RATE or 40
local function G(y)return y and d(y[1],y[2])or''end
local function co(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
local function dn()local q=a.st
local aU=q.press
if not aU then
aU={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=aU
end
return aU
end
local function eG(k)local aU=dn()aU.rng=(aU.rng*16807+11)%100003
return 1+aU.rng//7%k
end
local u0=200
local i3=a.data(278,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function l6(f)return i3:get(f)end
local AV='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function sW(at,h)if not h then return at end
return(at:gsub('{(%a)}',function(o)
local y=h[o]if not y then return nil end
local D={}for j,g in ipairs(y)do D[j]=a.T(g)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local jv,lM,lH={},nil,nil
local function sZ()local q=a.st
if lM~=q then jv,lM={},q end
if not q or#jv==0 then return end
local R=jv
jv={}local v=q.diary
if not v then v={};q.diary=v end
local bQ,ju={},{}for j,g in ipairs(R)do bQ[j]=sW(a.newsText(g[1]),g[1].x)end
local cg=a.ru
for j,g in ipairs(R)do
local dt,dx=cg and bQ[j]or g[1],cg and g[1]or bQ[j]local cL,wT=g[2],nil
if not cL then
cL=g[1][2]~=0 and'town'or'life'for ii,fC,Ey in AV:gmatch('(%a+)=([^=;]+)=?(1?);')do
if bQ[j]:find(fC,1,true)then cL,wT=ii,Ey~=''and 1 or nil;break end
end
end
v[#v+1]={g[1][1],cL,dt,dx,wT}end
if#v>u0 then
local F,zQ,gH={},#v//3,#v-u0+20
for j=1,zQ do if v[j][5]then gH=gH-1 end end
for j=1,#v do
if j<=zQ and v[j][5]then
elseif gH>0 then gH=gH-1
else F[#F+1]=v[j]end
end
q.diary=F
end
end
function cM.line(u,dt)local f=dt and 3 or 4
local y=u[f]if type(y)=='table'then
local ac,n=false,nil
local bo=(a.ru and true or false)==(dt and true or false)if bo or a.bankMode=='line'then
local cg=a.ru
a.ru=dt
ac,n=pcall(function()return sW(a.newsText(y),y.x)end)a.ru=cg
end
y=ac and n or u[7-f]end
return type(y)=='string'and y or''end
a.on('load',function(q)
if q.build==a.ver then return end
for C,u in ipairs(q.diary or{})do
if type(u[3])=='table'then u[3]=type(u[4])=='string'and u[4]or''end
if type(u[4])=='table'then u[4]=u[3]end
end
end)a.on('begin',function()if lM~=a.st then jv,lM,lH={},nil,nil end end)
a.on('load',function()jv,lM,lH={},nil,nil end)a.on('beforeSave',sZ)local EC=a.news
function a.news(bB,aN,...)local q=a.st
if not q then lH=nil;return end
local k=q.news
local av=k and k[1]EC(bB,aN,...)local u=q.news and q.news[1]
if u and u~=av and q.hero then
if lM~=q then jv,lM={},q end
jv[#jv+1]={u,lH or false}if#jv>=40 then pcall(sZ)end
end
lH=nil
end
function cM.note(cL,bB,aN,...)lH=cL
a.news(bB,aN,...)end
local function cE(cL,aN,Gi,a3,h)
local w7,eD={},{}for j,g in ipairs(Gi)do eD[j]=g;w7[j]='{'..j..'}'end
local n=table.concat(w7,' ')if a3 and#a3>0 then
local F={}for C,g in ipairs(a3)do
if type(g)~='table'then F[#F+1]=g
elseif#eD<9 then eD[#eD+1]=g[1];F[#F+1]='{'..#eD..'}'..g[2]end
end
n=n..' ('..table.concat(F,', ')..')'end
local av=a.st.news[1]lH=cL
a.news({n,n},aN,table.unpack(eD))local u=a.st.news[1]if h and u and u~=av then u.x=h end
local il={}for j,i in ipairs(eD)do il[j]=a.T(i)end
return sW(a.F(n,table.unpack(il)),h)
end
cM.tell=cE
local function s3(z)local ar
for C,g in ipairs(a.st.hero.pp)do if g.town==z and(not ar or g.rel>ar.rel)then ar=g end end
return ar
end
local function r5(an,c,a3)if not an then return a3 or{}end
local b=a.st.hero
a3=a.Self.apply(an,{as={satiety='food',craft='_',town='_'},town=c,parts=a3,who=an.trust and s3(c.id)or nil,pay='luck'})
if an.craft and b.skill<40 then b.skill=b.skill+1;a3[#a3+1]={l6('name').skill,' +1'}end
if an.town then for C,g in ipairs(b.pp)do if g.town==c.id then g.rel=V(g.rel+an.town,0,100)end end end
return a3
end
local function mX(f)local er=a.W.NATIONS;return er[(f+a.st.seed)%#er+1]end
local function qx()local b=a.st.hero;return a.W.natOf(a.st.towns[b and b.town or 1])end
local function rK(k,aQ)local f0=a.st.nn or 1
if f0<2 then return l6('far')[k%4+1]end
local f=k%(f0-1)+1
if f>=(aQ or qx())then f=f+1 end
return mX(f)end
local function W()return a.st.hero end
local function xG(z)local B=W().job;return B and B.town==z and B or nil end
local function w_(b)b.ill={sev=1,days=0,len=4+eG(4)}end
local iY=a.data(283,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")cM.KINDS=iY
cM.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local Ao={'grid','motors','air','television','research','influx','revolt','panic'}function cM.wave(M)local u=a.Echo.era()if M=='grid'then return a.year()>=1880 and u.i<=3 end
if M=='motors'then return a.year()>=1900 and u.i<=4 end
if M=='air'then return u.i>=2 and u.i<=5 end
if M=='television'then return a.year()>=1950 end
return true
end
local AS={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local rH={epidemic=10,flood=4}local BH={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local AT={harvest={150,125},war={125,125}}local u7={influx=4,crisis=3,war=4}local function jl(a0,z)if a0.town~=0 then return a0.town==z end
local c=a.st.towns[z]return not a0.nat or not c or a.W.natOf(c)==a0.nat
end
local function jc()local aU=a.st and a.st.press;return aU and aU.ev end
function cM.active(M,z)local P=jc()if not P then return end
for C,a0 in ipairs(P)do if a0.k==M and jl(a0,z)then return a0 end end
end
local function As(a0)return a0.town==0 and mX(a0.nat or qx())or w.pair(a.st.towns[a0.town])end
function cM.spawn(M,z)local aU,f,b=dn(),iY:get(M),W()local a0={k=M,town=f.land and 0 or z,at=z,left=f.weeks,nat=f.land and a.W.natOf(a.st.towns[z])or nil}
aU.ev[#aU.ev+1]=a0
if f.o[1].sk or M=='influx'then
aU.waves=aU.waves or{}aU.waves[M]=a.st.day+(M=='revolt'and 3360 or 672)end
if M=='war'then aU.war=a.st.day end
cM.note('event',{'{1} · {2}.','{1} · {2}.'},0,f.t,As(a0))if b and not b.dead and jl(a0,b.town)then
a.Bio.event(M)local Cv=M=='fair'or M=='building'or M=='harvest'if Cv then
aU.shown=aU.shown or{}if am.waiting()>0 or b.jail or b.army or(aU.shown[M]or 0)>a.st.day then return a0 end
aU.shown[M]=a.st.day+(a.st.detail==1 and 672 or a.st.detail==3 and 56 or 196)
end
am.push('wev'..#f.o,{k=M,town=f.land and b.town or z})end
return a0
end
local function yn(D,b,c)local o=D.fx and D.fx.cash
if D.sp=='site'then
if b.did.site==a.st.day then return d(-468)end
if c.gov<o*Q then return d(-1668)end
o=nil
end
if D.need and b.energy<D.need then return d(-1669)end
if o and o<0 and b.cash<-o*Q then return d(-226)end
end
local function yo(D,b,c,a0)local fB=D.sp
r5(D.fx,c)if D.sk then
local o={s={D.s,8},sk=D.sk,g=D.g,dom='work',d=12}
local l,k,a3=a.Check.roll(o,'wave'..D.sk..c.id)a.Check.learn(D.sk,3,'teacher')a.Rep.add(D.g,l>=0 and 6 or-2,true)if l>=0 then
a.Self.fame(c.id,3)if D.g=='gov'then a.Rep.add('workers',-3,true)elseif D.g=='workers'then a.Rep.add('biz',-2,true)end
if l==0 then a.Mind.change(b,5)end
else a.Mind.change(b,8)end
return a.Check.say(l,k,a3)elseif fB=='drivers'then a.Rep.add('workers',5,true);a.Rep.add('biz',-3,true)elseif fB=='welcome'then
local g=a.Memory.meet(c,20+eG(30))a.Self.mark('kind')if g then a.Memory.remember(g,'help');g.rel=35;return a.People.name(g)end
end
if D.guard and a0 then a0.guard=true end
if D.ill then
if not b.ill and eG(100)<=D.ill then w_(b);return G(D.bad)end
return G(D.out)end
if fB=='site'then b.did.site=a.st.day
elseif fB=='flood'then if a0 then a0.left=N(1,a0.left-3)end
elseif fB=='strike'then
local B=xG(c.id)
if not B then return end
B.due,B.out=0,a.st.day+7
if eG(100)<=60 and(B.plus or 0)<9*Q then
B.plus=(B.plus or 0)+3*Q
return co(d(-1670))end
return d(-1671)
elseif fB=='wait'or fB=='vol'then
if E.age()>50 then return fB=='vol'and d(-1672)or nil end
if am.defs.draft then am.push('draft',{});return end
if fB=='vol'then return d(-1673)end
end
end
do
local function gg(i,k)local f=iY:get(i.k);return f and f.o[k]or{}end
local function aN(i)return a.st.towns[i.town]or E.town()end
local it={}for k=1,3 do
it[k]={function(i)return co(G(gg(i,k)[1]))end,function(i)return yo(gg(i,k),W(),aN(i),cM.active(i.k,i.town))end,
can=function(i)return yn(gg(i,k),W(),aN(i))end}end
local function bP(i)local f,c=iY:get(i.k),a.st.towns[i.town];return G(f.t)..' · '..(f.land and G(mX(a.W.natOf(c or E.town())))or c and w.name(c)or'?')end
local function at(i)local f,c=iY:get(i.k),a.st.towns[i.town];return(G(f.x):gsub('{c}',c and w.name(c)or'?'))..'\n\n'..G(f.e)end
for k=1,3 do
local D={}for p=1,k do D[p]=it[p]end
am.def('wev'..k,{t=bP,x=at,o=D})end
end
local function Fs()local q,aU,b=a.st,dn(),W()local z=b.town
if eG(100)<=30 then z=eG(#q.towns)end
local c=q.towns[z]local d0={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local M=Ao[a.hash(q.seed,q.day,112)%#Ao+1]if cM.wave(M)and(not aU.waves or(aU.waves[M]or 0)<=q.day)then d0[#d0+1]=M;d0[#d0+1]=M end
end
if xG(z)and w.pop(c)>=150 then d0[#d0+1]='strike'end
if J.around(c,'w')>0 then d0[#d0+1]='flood'end
if eG(12)==1 and q.day>=3*336 and not(aU.war and q.day-aU.war<15*336)then d0={'war'}end
if#d0>1 and eG(4)==1 then d0[#d0+1]='crisis';d0[#d0+1]='boom'end
for C=1,4 do
local M=d0[eG(#d0)]
local lm=M==aU.last
for C,a0 in ipairs(aU.ev)do if jl(a0,z)and(a0.k==M or iY:get(M).land and iY:get(a0.k).land)then lm=true end end
if not lm then aU.last=M;cM.spawn(M,z);return end
end
end
local function dA(R,z,mA)local P,y=jc(),100
if not P or not P[1]then return y end
for C,a0 in ipairs(P)do
local A=R[a0.k]if A and jl(a0,z)then y=y*(mA and A[mA]or A)//100 end
end
return y
end
for C,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=T.by[z]local aI=i and i.cost
if i and(type(aI)=='number'and aI>0 or type(aI)=='function')then
local mA=z=='buy_food'and 1 or 2
i.cost=function(c,j)local y=type(aI)=='function'and aI(c,j)or aI
if not jc()or not a.st.press.ev[1]then return y end
if z~='clothes'then y=y*dA(AT,c.id,mA)//100 end
if cM.active('fair',c.id)then y=y*85//100 end
return y
end
end
end
local EH=w.wage
function w.wage(c,aI)local y=EH(c,aI)local P=jc()if P and P[1]then y=y*dA(BH,c.id)//100 end
return y
end
local EI=w.yield
function w.yield(c,j)local m=EI(c,j)if m>0 and jc()and jc()[1]then
local f=w.at(c,j)if f and f.cap>0 and cM.active('influx',c.id)then m=m*11//10
elseif f and f.cap==0 then
if cM.active('panic',c.id)or cM.active('crisis',c.id)or cM.active('revolt',c.id)then m=m*4//5 end
if cM.active('air',c.id)or cM.active('television',c.id)or af.retail(f)and cM.active('motors',c.id)then m=m*11//10 end
end
end
if m>0 and jc()and cM.active('fair',c.id)then
local f=w.at(c,j)if f and f.cap==0 then m=m*13//10 end
end
return m
end
local EG=E.vacancies
function E.vacancies(c)local F=EG(c)local P=jc()if P and P[1]then
local o=w.scan(c)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local lI
for C,a0 in ipairs(P)do if u7[a0.k]and jl(a0,c.id)then lI=L(lI or 9,u7[a0.k])end end
if lI then for k=#F,1,-1 do if k%lI==0 then table.remove(F,k)end end end
end
end
return F
end
if T.by.apply then
local qu=T.by.apply.test
T.by.apply.test=function(b,c,j,h)
if jc()and cM.active('strike',c.id)then return d(-1674)end
return qu and qu(b,c,j,h)end
end
local function GP()
local q,aU,b=a.st,dn(),W()for k=#aU.ev,1,-1 do
local a0=aU.ev[k]a0.left=a0.left-1
local a_,au,E1=(AS[a0.k]or''):match('(%a+) (%a+) (%d)')if a_ then
for z=a0.town==0 and 1 or a0.town,a0.town==0 and#q.towns or a0.town do
local c=q.towns[z]local K=jl(a0,z)and(a_=='world'and c[au]or c[a_])//1000*tonumber(E1)or 0
if K>0 then a.pay(a_=='world'and'world'or{z,a_},au=='world'and'world'or{z,au},K,'event')end
end
end
if a0.left<=0 then
table.remove(aU.ev,k)if jl(a0,b.town)then cM.note('event',{'0QB','0QB'},0,iY:get(a0.k).t)end
end
end
local eU=aU.plan
if eU and q.day>=eU.day then
aU.plan=nil
local jb
for C,a0 in ipairs(aU.ev)do if a0.k==eU.k and jl(a0,eU.town)then jb=true end end
if not jb and q.towns[eU.town]then cM.spawn(eU.k,eU.town)end
elseif q.day>=aU.next then
aU.next=q.day+18+eG(24)
Fs()end
end
local dL=a.data(300,39,39,nil)local rD=a.data(339,44,44,nil)local mq='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local function Az(m)m=tostring(m);for j=1,#mq//4 do if mq:sub(j*4-3,j*4)==m then return j end end end
local rI=6
local function on(k)return a.cap(G(l6('months')[(k-1)%12+1]))..' '..(k-1)//12 end
local function mW(Y)return(a.st.y0+Y//336)*12+Y%336//28+1 end
local function yw(c)return G(l6('papers')[a.hash(a.st.seed,c.id,13)%6+1])end
local BC=a.data(383,52,52,nil)local vp,u6={0,0,18,32},{18,0,14,20}local Bv={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local ny=a.data(435,8,8,nil)local AK={'0TR','0TR'}local function sx(c)local v=a.st.day
local k=mW(v)if w.has(c,'ads')then return k end
if w.has(c,'mail')then return v%28>=(w.pop(c)<150 and 4 or 1)and k or k-1 end
end
local function xD(k)for C,ex in ipairs(dn().iss)do if ex.n==k then return ex end end end
local function x6(c)if a.Civic and a.Civic.mayor then return a.Civic.mayor(c)end
local l=a.hash(a.st.seed,c.id,77)return _.name({f=false,n=l%12+1,s=l//12%16+1})end
local function bE(ii,k,b7,F)local ac,df={},vp[ii]local m=(k-1)//12
for j=1,u6[ii]do
local eh=Bv[df+j]if not eh or m>=eh//10000 and m<=eh%10000 then ac[#ac+1]=j end
end
local cf,tP=a.st.seed,#a.st.towns
for B=1,b7 do
local j=ac[(a.hash(cf,ii*91,17)%#ac+k*3+B)%#ac+1]local i=a.hash(cf,k*11+ii*5+B,3)%tP+1
local e=a.hash(cf,k*13+ii*7+B,9)%tP+1
if e==i then e=e%tP+1 end
F[#F+1]={ii,'T',j,i,e,2+a.hash(cf,k*5+B,ii)%8}
end
end
local function pF(k,c)local q,aU,b=a.st,dn(),W()local i={}local e_=0
for C,a0 in ipairs(aU.ev)do
if e_<2 then i[#i+1]={1,'E',a0.k,a0.town,a0.left,a0.nat};e_=e_+1 end
end
local eU=aU.plan
if eU and eU.day>q.day and e_<2 then i[#i+1]={1,'F',eU.k,eU.town};e_=e_+1 end
local AA=Az((k-1)//12)if AA and e_<3 then i[#i+1]={1,'Y',AA};e_=e_+1 end
bE(1,k,3-e_,i)local x=b.fame and b.fame[c.id]or 0
if x>=40 then i[#i+1]={3,'H',c.id,x}else
local o=w.scan(c)local r,C,B=w.labour(c)i[#i+1]={3,'M',c.id,V(58-(o.shut*2+o.ruins*3)*40//N(1,#c.plots)+(c.gov>0 and 6 or-10)+(B>=r and 6 or-6),15,88)}
end
bE(3,k,2,i)bE(4,k,2,i)if k%4==0 then i[#i+1]={4,'G',a.hash(q.seed,k,5)%4+1,0,0}else i[#i+1]={4,'K',(k*17+q.seed%1000)%rD.n+1}end
return i
end
local function BQ(i,c)local q=a.st
local ft
for C,u in ipairs(E.leads(c,5))do
local p,ar=q.towns[u.id],u.best
i[#i+1]={2,'J',u.id,w.kindOf(p.plots[ar.plot]),ar.tier,a.Work.weekPay(q.hero,{town=p.id,plot=ar.plot,tier=ar.tier}),u.n,0,u.mins,ar.plot}end
for C,l in ipairs(J.roadsOf(c.id))do
local z=l[1]==c.id and l[2]or l[1]local p=q.towns[z]local r,C,B=w.labour(p)
if not ft and r-B>r//10 then ft=z end
end
if ft then i[#i+1]={2,'D',ft}end
local z8,ae=J.nearest(c.id,'study3')if z8 and not w.has(c,'study3')then i[#i+1]={2,'U',z8,ae.mins}end
for C,u in ipairs(i)do
if u[2]=='G'then
local cd,k2,fF=1,1,0
for z,p in ipairs(q.towns)do
local g=w.pop(p)fF=fF+g
if g>w.pop(q.towns[cd])then cd=z end
if g<w.pop(q.towns[k2])then k2=z end
end
if u[3]==1 then u[4],u[5]=cd,w.pop(q.towns[cd])elseif u[3]==2 then u[4],u[5]=k2,w.pop(q.towns[k2])elseif u[3]==3 then u[5]=fF end
end
end
end
for z,cL in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=cL,mins=10,cost=Q,tire=0,from=0,to=a.DAY+1,name=cL=='ads'and{'0TS','0TS'}or{'0TT','0TT'},
test=function(b,c)local k=sx(c)if not k then return d(-1886)end
if xD(k)then
if k<mW(a.st.day)then return d(-1887)end
return d(-1888)
end
end,run=function(b,c)local aU,k=dn(),sx(c)local ex={n=k,a=pF(k,c),ad=(a.hash(a.st.seed,7,3)%ny.n+k)%ny.n+1,c=c.id}BQ(ex.a,c)for C,l in ipairs(a.st.reports or{})do
if mW(l.day)+1==k then table.insert(ex.a,1,{1,'local',l})end
end
aU.iss[#aU.iss+1]=ex
table.sort(aU.iss,function(h,m)return h.n<m.n end)while#aU.iss>rI do table.remove(aU.iss,1)end
cM.view=k
b.paper=a.st.day//7
return d(-1889)
end}T.list[#T.list+1]=i;T.by[z]=i
end
local function jT(u)local q=a.st
local function hz(z)local c=q.towns[z or 0];return c and w.name(c)or'?'end
local M=u[2]if M=='local'then
local l=u[3]return a.Legacy.article(l)elseif M=='T'then
local ex=u[3]<=u6[u[1]]and BC:get(vp[u[1]]+u[3])
if not ex then return'?',''end
local q9,zN=q.towns[u[4]],q.towns[u[5]]local f_,bV=q9 and a.W.natOf(q9)or qx(),zN and a.W.natOf(zN)local oC={a=hz(u[4]),b=hz(u[5]),m=q9 and x6(q9)or'?',n=tostring(u[6]),l=G(mX(f_)),k=G(bV and bV~=f_ and(a.st.nn or 1)>1 and mX(bV)or rK(u[4]+u[6],f_))}
return(G(ex[1]):gsub('{(%a)}',oC)),(G(ex[2]):gsub('{(%a)}',oC))elseif M=='E'or M=='F'then
local f=iY:get(u[3])if not f then return'?',''end
local aN=(u[4]or 0)>0 and u[4]or nil
local c1=aN and hz(aN)or G(mX(u[6]or qx()))if M=='E'then return G(f.t)..' · '..c1,G(f.e)..a.F(d(-1890),u[5]),aN end
return d(-1891)..G(f.t)..' · '..c1,d(-1892)..G(f.e),aN
elseif M=='Y'then
local m=dL:get(u[3])return d(-1893),m and G(m[2])or''
elseif M=='J'then
local f=af.list[u[4]]local bP=u[10]and f and a.Work.postName(f.id,u[10],u[5],a.year())or a.T(af.tier[u[5]].name)return hz(u[3])..' · '..a.money(u[6])..d(-818),(u[9]and a.F(d(-1894),f and a.T(f.name)or'?',bP,u[7],a.span(u[9]))
or a.F(d(-1895),f and a.T(f.name)or'?',bP,u[7],u[8])),u[3]elseif M=='D'then
return hz(u[3])..d(-1896),d(-1897)
elseif M=='U'then
return d(-1898),a.F(d(-1899),hz(u[3]),a.span(u[4])),u[3]elseif M=='M'then
local c=q.towns[u[3]]local n=u[4]
return d(-1900)..(c and x6(c)or'?'),hz(u[3])..d(-1901)..V((n+5)//10,1,9)..d(-1902)..(n>=60 and d(-1903)or n>=45 and d(-1904)or d(-1905))
elseif M=='H'then
return d(-1906),E.name()..d(-1907)..hz(u[3])..d(-1908)
elseif M=='K'then
return d(-1909),G(rD:get(u[3])or rD:get(1))elseif M=='G'then
local p=u[3]local n
if p==1 and u[4]>0 then n=a.F(d(-1910),hz(u[4]),u[5])
elseif p==2 and u[4]>0 then n=a.F(d(-1911),hz(u[4]),u[5])elseif p==3 and u[5]>0 then n=a.F(d(-1912),u[5])
else n=d(-1913)end
return d(-1909),n
end
return'?',''end
local u8=a.data(443,72,72,nil)local o9='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'cM.DAILY,cM.ADS=u8,ny
local ff={'0EN','0EN'}local function DT(b,c,c1,aU)local n={tire=not(b.ill and b.ill.sev>=2)}for k=1,6 do if b.cash>=k*Q then n['c'..k]=true end end
if b.jail or b.prison then n.prison=true;return n end
local A=a.month()n[(A==12 or A<=2)and'winter'or A<=5 and'spring'or A<=8 and'summer'or'autumn']=true
if aU.town and aU.town~=c.id then n.road=true;return n end
n.town=true
local m,bF=a.year(),w.pop(c)if m>=1975 or m>=1955 and w.count(c,'block')>0 then n.modern=true elseif bF<1500 and m<1985 then n.old=true end
if m>=1958 and(n.modern or m>=1975)then n.tv=true end
if m>=1996 then n.net=true end
n[bF>=1500 and'city'or'small']=true
if b.job and b.job.town==c.id and a.weekday()<=5 then n.job=true end
if c1=='home'then n.home=true elseif c1=='street'then n.street=true end
local x=s3(c.id)
if x and x.rel>=35 then n.friend=true end
if b.ill then n.ill=true end
for j=1,#c.plots do
local g=c.plots[j]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then n.firm=true;break end
end
if b.mayor==c.id then n.mayor=true end
if b.cash<5*Q then n.poor=true elseif b.cash>=400*Q then n.rich=true end
return n
end
function cM.happen(c1,De)local aU,b,c=dn(),W(),E.town()local e5=DT(b,c,c1,aU)local j=De
if not j then
local cN,f={},0
for bK in o9:gmatch('([^;]*);')do
f=f+1
local ac,aQ=true,false
for r in bK:gmatch('%w+')do
if not e5[r]then ac=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aQ=true end
end
for C,l in ipairs(aU.recent)do if l==f then ac=false end end
if ac then
cN[#cN+1]=f
if aQ then cN[#cN+1]=f end
end
end
if#cN==0 then return end
j=cN[eG(#cN)]end
local v=u8:get(j)if not v then return end
aU.recent[#aU.recent+1]=j
if#aU.recent>16 then table.remove(aU.recent,1)end
local x,B=s3(c.id),b.job
local xF=B and w.at(a.st.towns[B.town],B.plot)local h={c={w.pair(c)},f=x and{_.pairs(x)}or{{'0V2','0V2'}},w={xF and xF.name or ff}}
return cE('case',b.town,{v[2]},r5(v[3],c),h)end
local function jt(c1)local q,b=a.st,W()if not b or b.dead then return end
local aU=dn()local k=mW(q.day)if k~=aU.mon then
aU.mon=k
if not aU.plan and eG(2)==1 then
local j3={'fair','building','fair','flood','epidemic'}
local z=eG(3)>1 and b.town or eG(#q.towns)local M=j3[eG(#j3)]if M=='flood'and J.around(q.towns[z],'w')==0 then M='fair'end
aU.plan={k=M,town=z,day=q.day+12+eG(14)}end
end
local m=a.year()if not aU.y then aU.y=m
elseif aU.y~=m and a.month()>=3 then
aU.y=m
local j=Az(m)if j then cM.note('world',dL:get(j)[2],0)end
end
if aU.ev[1]and not b.ill then
local aX=0
for C,a0 in ipairs(aU.ev)do
if rH[a0.k]and jl(a0,b.town)then aX=aX+(a0.guard and rH[a0.k]//2 or rH[a0.k])end
end
if aX>0 then
if b.food<30 then aX=aX*2 end
if b.clean<20 then aX=aX*2 end
aX=aX*(8-E.q(6))//8
if eG(1000)<=aX then
w_(b)cM.note('body',{'0V3','0V3'},b.town)
end
end
end
local B=b.job
if B and B.out then if q.day<B.out then B.due=0 else B.out=nil end end
aU.gap=aU.gap-1
if aU.gap<=0 and eG(4)==1 then aU.gap=3;cM.happen(c1)end
aU.town=b.town
end
a.on('night',jt)a.on('week',function()local b=a.st and W()if not b or b.dead then return end
GP()local kP=dn().iss
if kP[1]and kP[#kP].n>=mW(a.st.day)-1 then b.paper=a.st.day//7 end
end)if T.by.paper then
for k=#T.list,1,-1 do if T.list[k].id=='paper'then table.remove(T.list,k)end end
T.by.paper=nil
end
local zJ=s.tabs
local function dW(n)
local cI=s.wrap(n,20,446)return{'img',#cI*26+2,function(t,h,m)for j,P in ipairs(cI)do s.bold(h,m+(j-1)*26,P,20)end end}end
local function ij()return{'img',14,function(t,h,m,r)t:line(h-2,m+6,h+r+2,m+6)end}end
local oi,tl=1,nil
s.journalTabs=s.journalTabs or{}
local function Co(e)local v=a.st.diary or{}if#v==0 then e[#e+1]={'t',d(-1988)};return end
local j4,ad={},1
for j=#v,1,-1 do
local A=v[j][1]//28
if j4[#j4]~=A then j4[#j4+1]=A;if A==tl then ad=#j4 end end
end
local A=j4[ad]e[#e+1]={'img',46,function(t,h,m,r)if j4[ad+1]then
t:rect(h,m,64,38);s.chevron(h+32,m+19,true)s.hit(h,m,64,38,function()tl=j4[ad+1];s.page=1 end)end
s.mid(h,r,m+6,on(mW(A*28)),22,true)if ad>1 then
t:rect(h+r-64,m,64,38);s.chevron(h+r-32,m+19)
s.hit(h+r-64,m,64,38,function()tl=j4[ad-1];s.page=1 end)end
end}local ii=l6('rub')for j=#v,1,-1 do
local u=v[j]if u[1]//28==A then
local Y=u[1]local GT=string.format('%d.%02d.%d',Y%28+1,Y%336//28+1,a.st.y0+Y//336)..' · '..G(ii[u[2]]or ii.life)
local cI=s.wrap(cM.line(u,a.ru),20,446)local f1=24+#cI*26
e[#e+1]={'img',f1+12,function(t,h,m,r)s.text(h,m,GT,16)for f,P in ipairs(cI)do s.text(h,m+22+(f-1)*26,P,20)end
t:line(h-2,m+f1+5,h+r+2,m+f1+5)end}elseif u[1]//28<A then break end
end
end
local function tW(e)local kP=dn().iss
if#kP==0 then e[#e+1]={'t',d(-1989)}end
for j=#kP,1,-1 do
local k=kP[j].n
e[#e+1]={'b',on(k),function()cM.view=k;s.go('press')end}e[#e+1]={'s',(jT(kP[j].a[1]))}e[#e+1]={'gap',6}end
e[#e+1]={'b',d(-1990),function()cM.view=nil;s.go('press')end}end
as.journal=function()
sZ()local cZ,ip={d(-1991),d(-1992)},{Co,tW}for C,u in ipairs(s.journalTabs)do cZ[#cZ+1]=a.T(u[1]);ip[#ip+1]=u[2]end
if oi>#ip then oi=1 end
local e={{'h',d(-771)},zJ(cZ,oi,function(v)oi=v end)}
ip[oi](e)return e
end
as.events=function()local aU,b,c=dn(),W(),E.town()local e={{'h',d(-1993)}}for C,a0 in ipairs(aU.ev)do
local f=iY:get(a0.k)local bo=jl(a0,c.id)e[#e+1]=dW(G(f.t)..' · '..G(As(a0)))e[#e+1]={'t',G(f.e)}
e[#e+1]={'s',a.F(d(-1994),a0.left)..(bo and''or' '..d(-1995))}if a0.k=='building'and bo then
e[#e+1]={'b',co(G(f.o[1][1])),function()yo(f.o[1],b,c);a.note(d(-1996));a.save()end,nil,yn(f.o[1],b,c)}
elseif not bo and a0.town>0 then
e[#e+1]={'b',d(-1997),function()s.go('trip',a0.town)end}end
e[#e+1]=ij()end
if#aU.ev==0 then e[#e+1]={'t',d(-1998)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V9','0V9'},'events',function()local P=jc();return P and P[1]~=nil end}
local lP=1
local fh={}a.on('begin',function()fh={}end);a.on('load',function()fh={}end)as.press=function()local q,aU,b,c=a.st,dn(),W(),E.town()local k=sx(c)local ex=xD(cM.view or k or 0)if not ex then
cM.view=nil
local e={{'h',yw(c)},{'s',d(-1999)}}
if k then
if fh.n~=k or fh.t~=c.id or fh.st~=q or fh.ru~=a.ru then fh={n=k,t=c.id,st=q,ru=a.ru,s=(jT(pF(k,c)[1]))}end
e[#e+1]=dW(on(k))e[#e+1]={'t',d(-2000)..'«'..fh.s..'».'}e[#e+1]={'t',d(-2001)}
local i=T.by[w.has(c,'ads')and'issue'or'issue2']e[#e+1]={'b',co(d(-2002)),function()T.run(i)if b.dead then a.forget();s.home('dead')else lP=1;a.save()end
end,a.span(i.mins),T.can(i)}else
e[#e+1]={'t',d(-2003)}
end
if#aU.iss>0 then
e[#e+1]={'b',d(-2004),function()cM.view=aU.iss[#aU.iss].n;lP=1 end}end
return e
end
local e={{'h',yw(q.towns[ex.c]or c)..' · '..on(ex.n)},zJ({d(-2005),d(-2006),d(-2007),d(-2008)},lP,function(v)lP=v end)}
local dj
for C,u in ipairs(ex.a)do
if u[1]==lP then
local bP,eY,dk=jT(u)dj=true
e[#e+1]=dW(bP)e[#e+1]={'t',eY}if dk and dk~=c.id and q.towns[dk]then e[#e+1]={'b',d(-1997)..': '..w.name(q.towns[dk]),function()s.go('trip',dk)end}end
e[#e+1]=ij()end
end
if lP==4 then
local fs=ny:get(ex.ad)or ny:get(1)e[#e+1]=dW(d(-1548))e[#e+1]={'t',G(fs[1])}if ex.done then e[#e+1]={'s',d(-2009)}elseif ex.n~=k or ex.c~=c.id then e[#e+1]={'s',d(-2010)}
else
e[#e+1]={'b',co(G(fs[2])),function()q.min=q.min+fs[3]b.energy=N(0,b.energy-E.tire(fs[4]))ex.done=true
local x0=not fs[7]or eG(100)<=60
local an=x0 and fs[5]or{cash=(fs[5].cash or 0)<0 and fs[5].cash or nil}a.note(cE('ad',b.town,{fs[1],fs[6]and(x0 and fs[6]or fs[7])or AK},r5(an,c)))
a.save()end,nil,b.energy<E.tire(fs[4])+5 and d(-1669)or(fs[5].cash or 0)<0 and b.cash<-fs[5].cash*Q and d(-226)or q.min+fs[3]>a.DAY and d(-466)or nil}
end
elseif lP==2 and not dj then e[#e+1]={'t',d(-2011)}end
e[#e+1]={'gap',8}local ad=1
for j,h in ipairs(aU.iss)do if h==ex then ad=j end end
local t={'g'}local function au(A,aT)t[#t+1]={aT or on(A),function()cM.view=A;s.page=1 end}end
if ad>1 then au(aU.iss[ad-1].n)end
if ad<#aU.iss then au(aU.iss[ad+1].n)elseif k and ex.n<k then au(k,d(-2012))end
if#t>1 then e[#e+1]=t end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V6','0V6'},'press'}s.spotMore[#s.spotMore+1]=function(e,c,j)
if not w.isOpen(c,j)then return end
local e5=w.at(c,j).tags or''if e5:find('ads',1,true)or e5:find('mail',1,true)then
e[#e+1]={'b',d(-2013),function()cM.view=nil;s.go('press')end}end
end
end
do
local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as=s.screens
local V,N,L=a.clamp,math.max,math.min
local Q=a.Story and a.Story.RATE or 40
local gt={}a.Talk=gt
local function G(y)return d(y[1],y[2])end
local function co(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
local U={}local function jq()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(515,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local AC={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local A_={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local rV={0,18,32,46,60}local vj={work=2,town=3,gossip=4,complain=5,praise=6,life=7}function gt.tier(ie)if ie>=80 then return d(-2493)elseif ie>=55 then return d(-2494)elseif ie>=30 then return d(-2495)elseif ie>=12 then return d(-2496)end
return d(-2497)end
local function nm(g)return g.tr or a.hash(g.n or 1,g.s or 1,(g.f and 1 or 2)+(g.name and#g.name[1]or 0),29)%6+1 end
local function tH(g)local l=a.hash(a.st.seed,a.st.day,(g.n or 1)*31+(g.s or 1),77)%10+1;return l<=3 and 1 or l<=7 and 2 or l<=8 and 3 or 4 end
gt.temper,gt.moodOf=nm,tH
local function w4(g)local i=_.pairs(g);return(G(i):match('^%S+'))or''end
local function lV(g,i)i=i or{};i.pf,i.pn,i.ps,i.nm=g.f and true or false,g.n or 1,g.s or 1,g.name and g.name[2]or nil;return i end
local function d9(i)
for C,p in ipairs(a.st.hero.pp)do
if(p.f and true or false)==i.pf and(p.n or 1)==i.pn and(p.s or 1)==i.ps and(p.name and p.name[2]or nil)==i.nm then return p end
end
end
local function EV(i)return _.pairs(d9(i)or{f=i.pf,n=i.pn,s=i.ps})end
local function iL(i)local g=d9(i);if g then return _.name(g)end;local h,m=EV(i);return G(h)..' '..G(m)end
local function bo(g)if g.town~=a.st.hero.town then return d(-728)end end
local function f5(c,R)for z in R:gmatch('%a+')do if w.count(c,z)>0 then return a.T(af.list[af.by[z]].name)end end
end
local function v0(g)local b,c=a.st.hero,a.st.towns[g.town]local r,C,B=w.labour(c)local A,bF,bg,ie,S,yc=a.month(),w.pop(c),g.age,g.rel,b.job,a.st.min
local h={h=b,t=c,m=A,winter=A==12 or A<=2,summer=A>=6 and A<=8,autumn=A>=9 and A<=11,spring=A>=3 and A<=5,
hot=A==7 or A==8,evening=yc>=720,morning=yc<300,job=S and true,idle=not S,mayor=b.mayor==c.id,ill=b.ill and true,tired=b.energy<30,rich=b.cash>=800*Q,poor=b.cash<12*Q,plant=f5(c,'plant factory mine')and true,small=bF<150,large=bF>=1500,crisis=r-B>r//10,boom=B>r,
old=bg>=50,young=bg<32,friend=ie>=55,new=ie<15,warm=ie>=30,jail=b.traits and b.traits.record,elder=E.age()>=55,modern=a.year()>=1990,past=a.year()<1960,colleague=S and S.town==g.town and S.plot==g.work}h.cold=h.winter
for C,p in ipairs(b.pp)do if p.mate then h.family=true end end
h.alone=not h.family
local x=a.st.fam
h.kids=x and type(x.kids)=='table'and#x.kids>0
for j=1,#c.plots do
local p=c.plots[j]if p&63>0 and w.ownerOf(p)==2 and af.list[p&63].jobs>0 then h.boss=true;break end
end
return h
end
local function ql(c)local y=a.Civic and a.Civic.mayor and a.Civic.mayor(c)
if type(y)=='table'then y=(y.n or y.name)and _.name(y)or G(y)end
if type(y)~='string'or y==''then y=_.name({f=false,n=a.hash(a.st.seed,c.id,5)%12+1,s=a.hash(a.st.seed,c.id,6)%16+1})end
return(y:match('%S+$'))end
local function cY(y,g)local n=type(y)=='table'and co(G(y))or y
local b,c=a.st.hero,a.st.towns[g.town]if n:find('{o}',1,true)then
local R={}for C,p in ipairs(b.pp)do if p~=g and p.town==g.town then R[#R+1]=p end end
local D=R[1]and R[a.hash(a.st.day,#n,g.n or 1)%#R+1]U.other=D
local ah=D and w4(D)or d(-2498)
n=n:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,e)return'{o} '..(D and D.f and e or i)end):gsub('{o}',function()return ah end)end
n=n:gsub('{(%a)}',function(o)if o=='h'then return(E.name():match('^%S+'))elseif o=='n'then return _.name(g)elseif o=='c'then return w.name(c)
elseif o=='m'then return ql(c)elseif o=='r'then return g.work>0 and w.isOpen(c,g.work)and a.T(w.at(c,g.work).name)or d(-919)elseif o=='p'then return f5(c,'plant factory mine')or''elseif o=='w'then
local l=J.roadsOf(c.id)local p=l[1]and l[a.hash(a.st.day,g.s or 1,3)%#l+1]
return p and w.name(a.st.towns[p[1]==c.id and p[2]or p[1]])or d(-2499)end
end)return(n:gsub('{([^{}|]*)|([^{}|]*)}',g.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',b.sex==2 and'%2'or'%1'))end
gt.fill=cY
local function bE(d0,z,g,h,cU)
local bH=z and jq().seen
local cN,dj={},{}for j,p in ipairs(d0)do
local oZ=type(p[1])=='table'local o,j7=oZ and p[2],oZ and p[3]if not(o and not h[o])and not(j7 and j7~=cU)then
local az=false
if bH then for C,n in ipairs(bH)do if n==z*100+j then az=true;break end end end
dj[#dj+1]=j
if not az then cN[#cN+1]=j;if o or j7 then cN[#cN+1]=j end end
end
end
local P=#cN>0 and cN or dj
if#P==0 then return''end
local j=P[bH and a.rnd(#P)or a.hash(a.st.day,g.n or 1,g.s or 1,g.rel)%#P+1]if bH then
bH[#bH+1]=z*100+j
if#bH>60 then table.remove(bH,1)end
end
local p=d0[j]return cY(type(p[1])=='table'and p[1]or p,g)end
local function BS(g,h)local b,c=h.h,h.t
local P={}if b.ill then P[#P+1]=d(-2500)end
if b.mood<40 then P[#P+1]=d(-2501)end
if b.energy<30 then P[#P+1]=d(-2502)end
if not a.Hero.works(b)then P[#P+1]=d(-2503)end
if h.m>=9 and(b.dress or 0)==0 then P[#P+1]=d(-2504)end
if not b.home then P[#P+1]=d(-2505)end
if b.cash>600*Q and not h.boss then P[#P+1]=d(-2506)end
if b.job and not b.hasRec then P[#P+1]=d(-2507)end
local bx=E.rumour(c)if not bx then local l=J.roadsOf(c.id)[1];bx=l and a.st.towns[l[1]==c.id and l[2]or l[1]]end
if bx then
local aA,hx=a.money(E.pay(bx,1)),f5(bx,'plant factory mine sawmill workshop')P[#P+1]=hx and a.F(d(-2508),w.name(bx),aA,a.lower(hx))
or a.F(d(-2509),w.name(bx),aA)end
if#P==0 then return d(-2098)end
return P[a.rnd(#P)]end
local function zO(g)return 35+(g.rel>=55 and 10 or 0)+(nm(g)==2 and 10 or 0)end
local function xg()local t=ak:get('gifts');return t[U.gift or 1]or t[1]end
local function oP(z)return function(b,c,j,g)if not g or not g.rel then return d(-2510)end
local aj=bo(g)if aj then return aj end
if z=='lesson'then
if g.work==0 or not w.isOpen(c,g.work)then return d(-739)end
if g.rel<12 then return d(-736)end
if b.learnDay==a.st.day then return d(-2511)end
if b.skill>=zO(g)then return d(-2512)end
elseif z=='present'and a.st.day-(g.giftDay or-99)<7 then return d(-2513)end
end
end
local function dm(z)return function(b,c,j,g)local Y=a.st.day
if z=='lesson'then
b.learnDay=Y
a.School.lesson(b,g)b.skill=L(zO(g),b.skill+(g.rel>=55 and 2 or 1))if g.last~=Y then g.rel=V(g.rel+5,0,100);g.last=Y end
return a.F(d(-2514),b.skill)..cY(ak:get('lesson')[Y%4+1],g)
elseif z=='present'then
local t,cU=xg(),nm(g)local ey=t[3]:find(tostring(cU),1,true)and 2 or((U.gift or 1)+cU)%5==0 and 0 or 1
local k=ey==0 and-2 or t[ey==2 and 4 or 5]g.giftDay=Y
g.rel=V(g.rel+k,0,100)if g.mate and g.love and k>0 then g.love=V(g.love+k//2,0,100)end
return cY(ak:get('gave')[ey+1],g)..' '..a.F(d(-2515),(k>0 and'+'or'')..k)end
return a.F(d(-731),_.name(g))end
end
local function aD(z,ah,c)c.id,c.cat,c.name,c.test,c.run=z,'people',ah,oP(z),dm(z)
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,a.DAY+1
T.list[#T.list+1]=c;T.by[z]=c
end
aD('chat',{'0dK','0dK'},{mins=30,tire=3})aD('lesson',{'0dL','0dL'},{mins=60,tire=7})aD('present',{'0dM','0dM'},{tag='goods',mins=30,cost=function()return xg()[2]*Q end})
function gt.open(g)U.p,U.ru,U.said,U.note,U.ask,U.mode,U.other=g,a.ru,nil,nil,nil,nil,nil
U.line=bE(ak:get('hello'),nil,g,v0(g))if(g.rel or 0)<40 and not g.kin then
for C,P in ipairs(ak:get('look'))do if a.Self.is(P[1])then U.said=cY(P[2],g);break end end
end
end
local function sM(an,g)local b,c=a.st.hero,a.st.towns[g.town]a.Self.apply(an,{as={satiety='food',craft='_'},why='tired',town=c,who=g,pay='gift'})if an.craft and b.skill<30 then b.skill=b.skill+1 end
end
local function E9(g,h)local bH,P=jq().seen,{}
for j=1,22 do
local o=AC[j]if not o or h[o]then
local az=false
for C,n in ipairs(bH)do az=az or n==2000+j end
if not az then P[#P+1]=j end
end
end
if#P==0 then return end
local j=P[a.rnd(#P)]bH[#bH+1]=2000+j
if#bH>60 then table.remove(bH,1)end
U.ask,U.askText=j,cY(ak:get('ask'..j)[1],g)
end
function gt.say(g,eX)local q=a.st
local c6=g.last~=q.day
local hP=g.rel
local ac,aL=T.run(T.by[c6 and'talk'or'chat'],nil,g)a.said=nil
U.said,U.note,U.ask,U.other=nil,nil,nil,nil
if not ac then U.line=aL;return false end
local bZ=g.rel-hP
g.rel=hP
local cU,jp=nm(g),tH(g)local ey=A_[eX]:byte(cU)-48
if g.topic==eX and ey>0 then ey=ey-1 end
g.topic=eX
if eX=='complain'and jp==4 then ey=3 elseif jp==4 and ey>1 then ey=ey-1 elseif jp==1 and ey==1 then ey=2 end
local aI,db=ey==0 and-2 or 1+ey*3,5
local h=v0(g)if eX=='joke'then
local p2=a.rnd(100)<=50+E.q(5)*6+ey*9
U.said=bE(ak:get('joke'),7,g,h)U.line=bE(ak:get(p2 and'laugh'or'silence'),p2 and 8 or 9,g,h)aI=p2 and 6+ey*2 or(jp==4 or ey==1)and-2 or 1
db=p2 and 10 or-3
elseif eX=='life'then
local k=g.known or 0
if k<5 and hP>=rV[k+1]and(ey>0 or hP>=25)then
local gL=ak:get('life'..k+1)g.known=k+1
U.line=cY(gL[a.hash(g.n or 1,g.s or 1,40+k)%#gL+1],g)aI=9
elseif k>=5 then U.line=d(-2519);aI=4
else U.line=bE(ak:get('bad').life,15,g,h);aI=k==0 and 1 or 2 end
db=4
elseif eX=='advice'then U.line=BS(g,h);db=3
elseif ey==0 then U.line=bE(ak:get('bad')[eX],vj[eX]+8,g,h);db=-1
else
U.line=bE(ak:get(eX),vj[eX],g,h,cU)if eX=='complain'then db=6 end
end
E.fx({mood=c6 and db-4 or db>0 and db//2 or db})if aI<0 then g.rel=V(hP+aI,0,100)elseif c6 then g.rel=V(hP+N(1,(aI+bZ-4)*a.Self.lean()//100),0,100)else U.note=d(-2520)end
if eX=='gossip'and ey>0 and U.other and a.rnd(8)==1 then
local D=U.other
D.rel=N(0,D.rel-3)U.said=a.F(d(-2521),w4(D))end
U.other=nil
if a.rnd(5)<=2 and g.askDay~=q.day then g.askDay=q.day;E9(g,h)end
return true
end
function gt.answer(g,f)local p=U.ask and ak:get('ask'..U.ask)local i=p and p[2][f]if not i then return false end
local b,an=a.st.hero,i[4]if an and(an.cash or 0)<0 and b.cash<-an.cash*Q then U.note=d(-226);return false end
local k,cU=i[2],tostring(nm(g))if i[5]and i[5]:find(cU,1,true)then k=k+3 end
if i[6]and i[6]:find(cU,1,true)then k=k-4 end
g.rel=V(g.rel+k,0,100)if an then sM(an,g)end
U.said,U.note,U.ask=nil,nil,nil
U.line=cY(i[3],g)..' '..a.F(d(-2515),(k>0 and'+'or'')..k)
return true
end
local function jZ(z,g,D1)local ac,at=T.run(T.by[z],nil,g)a.said=nil
U.said,U.note,U.ask=nil,nil,nil
if a.st.hero.dead then a.forget();s.home('dead');return end
U.line=ac and D1 and G(ak:get('lunch')[a.st.day%4+1])or at
if ac and z=='stay'then a.save();a.said=at;s.home('hero')end
return ac
end
local function hR(g)return{'img',142,function(t,h,m)local jp=tH(g)s.round(h-8,m,116,132)if a.Face then a.Face.who(t,h-5,m+7,1.1,g,jp==1 and 1 or jp==4 and 2 or nil)end
local bb,bl=h+118,330
local ah=_.name(g)if s.width(ah,22)<=bl then s.bold(bb,m-2,ah,22)else s.bold(bb,m,s.wrap(ah,18,bl)[1],18)end
s.text(bb,m+28,gt.tier(g.rel),18)local k=g.rel..'/100's.text(bb+bl-s.width(k,17),m+29,k,17)t:rect(bb,m+54,bl,12)if g.rel>0 then s.fill(bb+2,m+56,(bl-4)*V(g.rel,0,100)//100,8)end
local aw=(g.kin==1 and d(-2522)or g.kin==2 and d(-2523)or G(ak:get('trait')[nm(g)]))..a.F(d(-2524),g.age)
s.text(bb,m+72,s.wrap(aw,17,bl)[1],17)s.text(bb,m+95,d(-2525)..G(ak:get('mood')[jp]),17)s.text(bb,m+117,a.F(d(-2526),g.known or 0),16)end}end
local function k4(i)local F={}local al=T.costOf(i,E.town(),0)
if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if i.mins>0 then F[#F+1]=a.span(i.mins)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function gb(g)if type(g)=='table'and g.rel then for C,p in ipairs(a.st.hero.pp)do if p==g then return end end end
return{{'h',d(-986)},{'t',d(-2527)},{'b',d(-772),function()s.back()end}}end
local function yk(e)e[#e+1]={'b',d(-2528),function()U.mode=nil end};return e end
as.people=function()local b,c=a.st.hero,E.town()local e={{'h',d(-986)}}if#b.pp==0 then e[#e+1]={'t',d(-2529)}end
for C,g in ipairs(b.pp)do
e[#e+1]={'b',_.name(g),function()s.go('person',g)end,(g.town~=c.id and w.name(a.st.towns[g.town])..' · 'or'')..gt.tier(g.rel)..' · '..g.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for C,D in ipairs(A.owed)do e[#e+1]={'r',d(-2530),iL(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2531)}return e
end
as.person=function(g)local e=gb(g)if e then return e end
e={hR(g)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',_.about(g)}
a.Pulse.about(e,g)e[#e+1]={'b',d(-2532),function()gt.open(g);s.go('talk',g)end,nil,bo(g)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=T.by[z]local aj,M=T.can(i,nil,g)if not aj or M~='other'then
e[#e+1]={'b',a.T(i.name),function()
local ac=T.run(i,nil,g)if a.st.hero.dead then a.forget();s.home('dead')elseif ac and z=='stay'then a.save();s.home('hero')end
end,k4(i),aj}end
end
for C,a8 in ipairs(s.personMore)do a8(e,g)end
return e
end
as.talk=function(g)local e=gb(g)if e then return e end
if U.p~=g or U.ru~=a.ru then gt.open(g)end
local b=a.st.hero
e={hR(g)}if U.said then e[#e+1]={'s',U.said}end
if U.line and U.line~=''then e[#e+1]={'t',U.line}end
if U.note then e[#e+1]={'s',U.note}end
if U.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',U.askText}for f,i in ipairs(ak:get('ask'..U.ask)[2])do e[#e+1]={'b',co(G(i[1])),function()gt.answer(g,f)end}end
e[#e+1]={'b',d(-2533),function()U.ask,U.note=nil,nil end}return e
end
if U.mode=='gift'then
e[#e+1]={'s',d(-2534)}if not w.has(E.town(),'goods')then
e[#e+1]={'t',d(-2535)}
else
for f,t in ipairs(ak:get('gifts'))do
U.gift=f
e[#e+1]={'b',G(t[1]),function()U.gift=f;if jZ('present',g)then U.mode=nil end end,a.money(t[2]*Q),(T.can(T.by.present,nil,g))}end
end
return yk(e)end
if U.mode=='help'then
e[#e+1]={'s',d(-2536)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=T.by[z]e[#e+1]={'b',a.T(i.name),function()jZ(z,g)end,k4(i),(T.can(i,nil,g))}end
local aj=a.st.day-(g.helpDay or-99)<14 and d(-2537)
or b.hasRec and d(-2538)or nil
e[#e+1]={'b',d(-2539),function()g.helpDay=a.st.day;b.hasRec=true
a.news({'0di','0di'},0,_.pairs(g))
U.said,U.note=nil,nil
U.line=d(-2541)end,nil,aj}return yk(e)end
e[#e+1]={'s',a.F(d(-2542),a.span(T.by[g.last~=a.st.day and'talk'or'chat'].mins))}
local t={'g'}for C,p in ipairs(ak:get('topic'))do t[#t+1]={G(p[2]),function()gt.say(g,p[1])end}end
e[#e+1]=t
local function bO(A)return function()U.mode,U.said,U.note=A,nil,nil end end
t={'g',{d(-2517),function()jZ('lesson',g)end},
{d(-2543),function()jZ('treat',g,true)end},{d(-2544),bO('gift')}}if g.rel>=55 then t[#t+1]={d(-2545),bO('help')}end
e[#e+1]=t
return e
end
local me={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}
local fT={4,-2,8,-3,-4,5}local function iF(i)return i.tpl==1 and N(4*Q,i.amt*4//10)or i.tpl==2 and 10*Q or i.tpl==3 and i.amt+8*Q or i.tpl==6 and 14*Q or 0 end
local function y4(y,i)return(G(y):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(iF(i))end))end
local function h9(g,i,gU,M,b0)local A=jq()A.owed[#A.owed+1]=lV(g,{amt=gU,full=i.amt or gU,due=a.st.day+b0,town=g.town,k=M})end
local function Fk(i,j)local g,b=d9(i),a.st.hero
if not g then return end
local c,k=i.tpl,i.amt
local h,m=_.pairs(g)
if j==3 then
a.Memory.remember(g,'refuse')g.rel=N(0,g.rel-(c==6 and 20 or 18))a.news({'0do','0do'},0,h,m)return
elseif j==2 then
if c==4 then E.fx({energy=-16,mood=-3})elseif c==5 then E.fx({mood=-4})else a.pay('hero',{g.town,'folk'},iF(i),'gift')end
a.Memory.remember(g,'help')g.rel=V(g.rel+fT[c],0,100)return
end
local x=me[c]if c<=2 then
a.pay('hero',{g.town,'folk'},k,'loan')h9(g,i,c==1 and((g.rel>=72 or a.rnd(100)<=75)and k or k//2)or a.rnd(100)<=80 and k or k*6//10,1,14)elseif c<=4 then a.pay('hero',{g.town,'biz'},k,'gift')
elseif c==5 then
if b.job and b.job.due>=k then b.job.due=b.job.due-k else a.pay('hero',{g.town,'biz'},L(b.cash,k),'gift')end
else b.hasRec=nil end
E.fx({energy=x[2],mood=x[3],health=c==3 and-4 or 0},'tired')a.Memory.remember(g,c<=2 and'loan'or'help')a.Self.deed('kind')
g.rel=V(g.rel+x[1],0,100)g.last=a.st.day
local bM=ak:get('req'..c)[4]a.news(bM,0,h,m,a.money(k))return a.F(G(bM),G(h),G(m),a.money(k))end
local function Fj(i,j)local b,k,c=a.st.hero,i.amt,i.tpl
if j==1 then
if not(c<=2 and b.cash>=k or c==3 and b.cash>=k and b.energy>=30 and b.health>25 or c==4 and b.cash>=k and b.energy>=26
or c==5 and b.energy>=24 and(b.cash>=k or b.job and b.job.due>=k)or c==6)then
return d(-2547)end
elseif j==2 and not(c==4 and b.energy>=18 or c==5 or c~=4 and b.cash>=iF(i))then
return d(-2548)end
end
local function tV(y,i)local n=co(G(y))n=n:gsub('{n}',function()return iL(i)end):gsub('{m}',function()return a.money(i.v or 0)end)
return(n:gsub('{([^{}|]*)|([^{}|]*)}',i.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',a.st.hero.sex==2 and'%2'or'%1'))end
local function yh(g,k)g.rel=V(g.rel+(k>0 and g.rel>60 and N(1,k*(105-g.rel)//45)or k),0,100)if k>0 then g.last=a.st.day end
return k>=8 and d(-2549)or k<=-8 and d(-2550)or''end
local function t6(aN,k)k=L(k,N(0,a.st.towns[aN].folk))if k>0 then a.pay({aN,'folk'},'hero',k,'loan')end
return k
end
local function EW(i,j)local g,b=d9(i),a.st.hero
local bc=ak:get('p_'..tostring(i.k))if not g or not bc then return end
local p,aN=bc[j+2],g.town
local y=(i.v or 0)*(p.part or 100)//100
if p.part and y<1 then y=1 end
if(p.pay or p.bet)and b.cash<y then a.note(a.F(d(-256),a.money(y)));return false end
local n,ea,k,ei=p.x,true,0,''if p.poor then n=b.cash<p.poor*Q and p.x or p.y end
if p.pay then
a.pay('hero',{aN,p.pay},y,p.why)if p.owe then h9(g,{amt=y},y,2,250+a.rnd(400))end
end
if p.try then ea=a.rnd(100)<=V(p.try[2]+30+E.q(p.try[1])*8,8,93)
elseif p.chance then ea=a.rnd(100)<=p.chance end
if p.ok then n=ea and p.ok or p.bad end
if p.bet then
a.pay('hero',{aN,'biz'},y,'gift')local l=a.rnd(100)k=l<=30 and y*3 or l<=55 and y or 0
if k>0 then a.pay(a.st.towns[aN].biz>=k and{aN,'biz'}or'world','hero',k,'gift')end
n=l<=30 and p.ok or l<=55 and p.even or p.bad
end
if p.get then k=t6(aN,i.v*p.get//100)end
if p.late then k=t6(aN,i.v*(a.rnd(100)<=55 and 7 or 2)//10)end
if p.fine and not ea then
local em=L(b.cash,V(b.cash//50,20*Q,3000*Q))if em>0 then a.pay('hero',{aN,'gov'},em,'fine');ei=' '..a.F(d(-2551),a.money(em))end
end
if p.energy or p.health then E.fx({energy=p.energy,health=p.health and-L(-p.health,N(0,b.health-10))},'tired')end
if p.stock and ea then b.stock=b.stock+p.stock end
if p.jobless=='any'or p.jobless and not ea then g.work=0 end
if p.badcl and not ea then yh(g,p.badcl)end
local at=a.F(tV(n,i),a.money(k))..ei
if p.die and ea then
a.news({'0BM','0BM'},0,_.pairs(g))local lO=b.pp
for f=#lO,1,-1 do if lO[f]==g then table.remove(lO,f)end end
end
if p.mood then E.fx({mood=(2*p.mood-(p.st or 0))//2})end
return at..(p.cl and yh(g,p.cl)or'')end
local function zR(aT,aF,dk)local D={}for j=1,3 do D[j]={function(i)return aT(i,j)end,function(i)return dk(i,j)end,can=aF and function(i)return aF(i,j)end}end
return D
end
am.def('tk_req',{t={'0du','0du'},who=d9,
x=function(i)local g=d9(i)if not g then return d(-2553)end
local l=ak:get('req'..i.tpl)return gt.tier(g.rel)..', '..g.rel..'/100. '..y4(l[5][i.v or 0]or l[1],i)
end,o=zR(function(i,j)if j==3 then return a.F(d(-2554),i.tpl==6 and 20 or 18)end
return y4(ak:get('req'..i.tpl)[j+1],i)end,Fj,Fk)})am.def('tk_pal',{who=d9,t=function(i)local bc=ak:get('p_'..tostring(i.k));return bc and G(bc[1])or''end,
x=function(i)local bc=ak:get('p_'..tostring(i.k));return bc and tV(bc[2],i)or''end,o=zR(function(i,j)local bc=ak:get('p_'..tostring(i.k));return bc and tV(bc[j+2][1],i)or d(-1056)end,nil,EW)})local function EX(g,A)
local b,aF=a.st.hero,{}local bg=E.age()local function aa(f,k,av)if f~=A.palLast and(A.used[f]or 0)<(av or 2)then for C=1,k do aF[#aF+1]=f end end end
aa('fish',2,3);aa('drink',1);aa('blood',1,1);aa('alibi',bg<50 and 2 or 1,1)if b.home and b.home.town==b.town then aa('home',1,1)end
local yp=false
for C,D in ipairs(A.owed)do if D.k==2 and d9(D)==g then yp=true end end
if not yp then aa('money',3)end
if not g.wed and bg>=22 and bg<50 then aa('wed',3,1)end
if b.cash>=60*Q then aa('bet',2,1)end
if b.cash>=2000*Q or bg>=35 then aa('word',1,3)end
return aF[1]and a.Self.choose(aF,'pal')end
local Bz={money=1215,bet=1540,blood=625}a.on('week',function()local q,b=a.st,a.st.hero
if not b or b.dead or am.waiting()>0 then return end
local A=jq()if q.day-A.reqDay>=(q.detail==1 and 104 or q.detail==3 and 28 or 56)and a.rnd(100)<=22 then
local o={}for C,g in ipairs(b.pp)do
if not g.kin and g.town==b.town and g.rel>=32 and q.day-(g.reqDay or-99)>=56 then o[#o+1]=g end
end
if o[1]then
local g=o[a.rnd(#o)]local d0={1,2,3,4}if b.job then d0[#d0+1]=5 end
if b.hasRec then d0[#d0+1]=6 end
local iU=a.Self.choose(d0,'req')
if iU==A.reqTpl then iU=d0[1]==iU and d0[2]or d0[1]end
local r4=iU==1 and(24+a.rnd(5)*6)*Q or iU==2 and 30*Q or iU==3 and 10*Q or iU==4 and 8*Q
or iU==5 and N(40,E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)//6)or 16*Q
if am.push('tk_req',lV(g,{tpl=iU,amt=r4,v=a.rnd(#ak:get('req'..iU)[5]+1)-1}))then
A.reqDay,A.reqTpl,g.reqDay=q.day,iU,q.day
return
end
end
end
if q.day>=A.palNext then
local o={}for C,g in ipairs(b.pp)do if not g.kin and not g.mate and g.town==b.town and g.rel>=55 then o[#o+1]=g end end
if o[1]then
local g=o[a.rnd(#o)]local f=EX(g,A)local n=f and Bz[f]
if f and am.push('tk_pal',lV(g,{k=f,v=n and N(n%100*Q,L(b.cash//100*(n//100),20000*Q))or nil}))then
A.used[f]=(A.used[f]or 0)+1;A.palLast=f
if f=='wed'then g.wed=a.year()end
A.palNext=q.day+120+a.rnd(200)end
end
end
end)a.on('night',function()
local q,b=a.st,a.st.hero
if not b or b.dead then return end
for C,g in ipairs(b.pp)do
if g.rel>=55 and not g.fr then
g.fr=true
if not g.kin then a.news({'0dx','0dx'},0,_.pairs(g))end
elseif g.fr and g.rel<45 then g.fr=nil end
end
local A=q.talk
if not A then return end
for j=#A.owed,1,-1 do
local D=A.owed[j]if q.day>=D.due then
local g=d9(D)if not g then table.remove(A.owed,j)elseif D.k==2 then
if am.push('tk_pal',lV(g,{k=a.rnd(100)<=61+g.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,j)end
else
local h,m=_.pairs(g)local k=t6(D.town,D.amt)if k<D.full then a.news({'0dy','0dy'},0,h,m,a.money(k),a.money(D.full))else a.news({'0dz','0dz'},0,h,m,a.money(k))end
table.remove(A.owed,j)end
end
end
end)end
do
local a=Sim
local d,E,w,af,am,_=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local V,N,L=a.clamp,math.max,math.min
local Q=a.Story and a.Story.RATE or 40
local jH={}a.Days=jH
local function W()return a.st.hero end
local function dA(k)return a.rnd(100)<=V(k,5,95)end
local nR=a.People.cases
local function aO(y,i)local n=type(y)=='table'and a.T(y)or d(y)if not n:find('[{<$]')then return n end
if n:find('{',1,true)then
local ah=i and(i.n or i.name)and(_.name(i):match('^%S+'))or''local dF,bk=nR(ah,i and i.f)local c=a.st.towns[W().town]
n=n:gsub('{([ngvc])}',function(f)return f=='n'and ah or f=='g'and dF or f=='v'and bk or w.name(c)end)local d8=i and i.f
n=n:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return d8 and m or h end)end
if n:find('<',1,true)then
local d8=W().sex==2
n=n:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return d8 and m or h end)
end
return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
local function bz(i)if not(i.n or i.name)then return end
for C,g in ipairs(W().pp)do
if i.name then if g.name and g.name[2]==i.name[2]then return g end
elseif not g.name and g.n==i.n and g.s==i.s and g.f==i.f then return g end
end
end
local function nT(i)local g=bz(i);if g then g.vq=a.st.day end end
local dE=E.boss
local function pq(y)local cR,aA,c=dE()if not cR then return 0 end
local k=L(N(2*Q,aA*y//100),N(0,c[cR[2]]))if k>0 then a.pay(cR,'hero',k,'bonus')end
return k
end
local function em(y)local cR,aA=dE()if not cR then return 0 end
local k=L(W().cash,N(2*Q,aA*y//100))if k>0 then a.pay('hero',cR,k,'fine')end
return k
end
local v1=false
local function s5(an,i)local b,q=W(),a.st
local F=a.Self.apply(an,{as={satiety='food',tr='trust',raise='_raise'},why=v1 and'work'or'ill',who=an.tr and bz(i)or nil,meds=1})
local ei={}if an.mins then q.min=L(a.DAY,q.min+an.mins);F[#F+1]=a.span(an.mins)end
if an.bonus then
local k=pq(an.bonus)if k>0 then ei[#ei+1]=d(-2558)..a.money(k)..'.'end
end
if an.raise then
local k=pq(an.raise*12)if k>0 then ei[#ei+1]=d(-2559)..a.money(k)..'.'end
end
if an.fine then
local k=em(an.fine)if k>0 then ei[#ei+1]=d(-2560)..a.money(k)..'.'end
end
local zq=an.skl or an.craft and an.craft[2]if zq then
local av=b.job and an.skl and N(b.skill,af.tier[b.job.tier].top)or 100
local k=L(av,b.skill+(zq+1)//2)-b.skill
if k>0 then b.skill=b.skill+k;ei[#ei+1]=d(-2561)..k..'.'end
end
if an.hurt then
E.fx({health=-L(10,N(0,b.health-15))},'work')if not b.ill then b.ill={sev=1,days=0,len=5}end
ei[#ei+1]=d(-2562)
end
if an.cold then nT(i)end
if an.miss and b.job then b.job.miss=b.job.miss+an.miss;ei[#ei+1]=d(-2563)end
if an.sack and b.job then
E.lose({'0e4','0e4'})
ei[#ei+1]=d(-2564)end
local n=a.Self.words(F)if#ei>0 then n=n..(n~=''and' 'or'')..table.concat(ei,' ')end
return n
end
local function cE(an,i,at)local n=s5(an,i)
if not at then return n end
return(at:gsub('^ ',''))..(n~=''and'\n'..n or'')end
local function dw(k)k=k*Q
if W().cash<k then return a.F(d(-256),a.money(k))end
end
local i_=a.data(577,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local BG=a.data(666,10,10,nil)local Bk=a.data(676,7,7,nil)local Bw={function(i)a.pay('hero','world',25*Q,'scene')if dA(42+E.q(4)*8)then
a.pay('world','hero',160*Q,'scene')return aO(d(-3332),i)..'\n'..s5({fame=5},i)
end
return d(-3333)end,function()a.pay('hero','world',2*Q,'scene')local l=a.rnd(1000)local k=l<=2 and 1000 or l<=30 and 60 or l<=180 and 5 or 0
if k>0 then a.pay('world','hero',k*Q,'scene')end
return k==0 and d(-3334)or k>=1000 and d(-3335)..' (+'..a.money(k*Q)..')'or d(-3336)..a.money(k*Q)..'.'
end,function(i)return cE({cash=3+W().skill//5+a.rnd(4),energy=-16,fame=3},i,d(-3337))end,}local function EP(u,i)if u.special then return Bw[u.special](i)end
if u.pick then local o=u[a.rnd(u.pick)];return cE(o[1],i,aO(o[2],i))end
local o=jH.spec(u)if not o then return s5(u,i)end
local cD,k,a3=a.Check.roll(o,(i.id or'?')..(u.try or u.luck or 0))local ac=cD>=0
local an=ac and u[1]or u[2]if cD~=1 then
local kC={}for f,y in pairs(an or{})do kC[f]=y end
an=kC
if cD==2 then an.mood=(an.mood or 0)+6 elseif cD==0 then an.energy=(an.energy or 0)-10;an.mood=(an.mood or 0)-3
else an.health=(an.health or 0)-3 end
end
return cE(an,i,aO(ac and u[3]or u[4],i))..'\n'..a.Check.say(cD,k,a3)end
function jH.spec(u)if u.luck then return{s={6},d=50-u.luck,dom='money'}elseif u.try==0 then return{sk='job',d=-10,dom='work'}elseif u.also then return{s={u.try,u.also},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}
elseif u.try then return{s={u.try},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}end
end
local function qz(z)local o,k=z:byte(1),tonumber(z:match('%d+'))if o==118 and k then
local y=BG:get(k)if not y then return end
local e=z:sub(-1)=='b'return{t=y[1],x=y[e and 4 or 2],o=y[e and 5 or 3]}
elseif o==114 and k then
local u=Bk:get(k)return u and{t={'0qA','0qA'},x=u[1],o={u[2],u[3]}}end
return i_:get(z)end
local function dm(v,D,i)local an=D[2]v1=i.w or false
local ei=an and EP(an,i)or''local cm=D[3]and aO(D[3],i)or''local at=cm..(cm~=''and ei~=''and'\n'or'')..ei
if at==''then at=d(-3339)end
if a.Body and a.Body.busy then return at end
local c,aT=v.t,D[1]if i.n or i.name or a.T(aT):find('[{<$]')then a.news({'{1}.','{1}.'},W().town,{c[1],c[2]})else a.news({'{1}: {2}.','{1}: {2}.'},W().town,{c[1],c[2]},{aT[1],aT[2]})end
return at
end
local function bQ()local p=a.st.scenes;local u=p and p[1];return u and u.a end
local function yu(mI)return setmetatable({t=function(i)local v=qz(mI or i.id);return v and a.T(v.t)or''end,x=function(i)local v=qz(mI or i.id)if not v then return''end
local n=aO(v.x,i)local A=v.more
if A then n=n..'\n'..aO(A[(a.year()+#(mI or i.id))%#A+1],i)end
return n
end,who=function(i)return bz(i)end,},{__index=function(C,f)if f~='o'then return end
local i=bQ()local z=mI or i and i.id
local v=z and qz(z)if not v then return end
local F={}for j,D in ipairs(v.o)do
local bK=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and jH.spec(D[2])F[j]={mark=D.mark,function(h)local P=aO(D[1],h);return o and P..' · '..a.Check.word((a.Check.odds(o)))or P end,function(h)return dm(v,D,mI and{id=mI}or h)end,can=bK and function()return dw(bK)end or nil}
end
return F
end})end
am.def('day',yu())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
am.def(z,yu(z))end
local rS,vv,ry,vh,vC={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local vD={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=rS,plant=rS,sawmill=rS,mine={'d_press','q_find'},market=vv,shop=vv,store={'d_change','d_queue','d_penny'},tavern=ry,cafe=ry,restaurant=ry,bank={'d_penny'},hospital=vh,clinic=vh,
school=vC,college=vC,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local kq={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local mf={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local ff={'d_strike','d_invent'}local vz={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local vi={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
jH.TRADE,jH.STREET,jH.WORK,jH.HOLIDAYS=vD,vz,ff,vi
local pa=10
jH.page=qz
local function sr(q)q=q or a.st
local v=q.days
if not v then
local Y=q.day
v={n=Y+12,v=Y+20,h=Y+30,r=Y+3,last=Y-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
a.on('load',function(q)local b=q.hero
if b and b.houseGap then
local v=sr(q)if b.houseGap>=v.h then v.h,v.hl=b.houseGap,b.houseLast end
b.houseGap,b.houseLast=nil,nil
end
local v=q.days
if v and v.hl then v.hl=v.hl:gsub('^h_','house_')end
for C,u in ipairs(q.scenes or{})do
if u.id=='day'and u.a and u.a.id and u.a.id:sub(1,2)=='h_'then
u.id,u.a='house_'..u.a.id:sub(3),{}end
end
end)local function gz(z,fu,bI)local ad=a.st.seen[z]if ad and a.st.day-ad<=fu then return false end
if bI and(bI<(kq[z]or 1)or bI>(mf[z]or 4))then return false end
if z=='q_frost'or z=='s_night'then return a.winter()end
if z=='q_heat'then local A=a.month();return A>=6 and A<=8 end
return z~='q_film'or a.year()>=1910
end
local function oX(dC)local b,q=W(),a.st
local S,K=b.job,0
if S then
local f=w.at(q.towns[S.town],S.plot)
local P=f and vD[f.id]if P then
for C,z in ipairs(P)do
if gz(z,400,S.tier)then K=K+500;if dC and K>=dC then return z,true end end
end
end
if q.day-S.since>=56 then
for C,z in ipairs(ff)do if gz(z,900)then K=K+100;if dC and K>=dC then return z,true end end end
end
end
for C,z in ipairs(vz)do if gz(z,900)then K=K+a.Self.weight(a.Self.AFF:get(z));if dC and K>=dC then return z end end end
return not dC and K or nil
end
local function aM(z,i,v)i.id=z
if not am.push('day',i)then return false end
a.st.seen[z]=a.st.day
v.last=a.st.day
return true
end
local function m2(v)local b,q=W(),a.st
local k=#b.pp
if k==0 then return end
local eG
for j=1,k do
local g=b.pp[(q.day+j)%k+1]if g.town==b.town and not g.kin then
local z
local n=g.vs or 0
if g.vq then
if q.day-g.vq>=21 then z='v_peace'end
elseif n==0 and g.rel>=30 then
if not g.vi then
local f=a.hash(q.seed,g.n or 1,g.s or 1,707)%pa
for B=0,pa-1 do if v.u>>(f+B)%pa&1==0 then f=(f+B)%pa;break end end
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
local function B0(v)local b,q=W(),a.st
local ab,R=b.home,{}if ab and ab.town==b.town and(ab.own or ab.kin)then
local c=q.towns[ab.town]local f,g=w.at(c,ab.plot)if f and f.cap>0 and w.isOpen(c,ab.plot)then
R[1],R[2]='house_mice','house_wall'if w.condOf(g)<=7 then R[#R+1]='house_leak';R[#R+1]='house_leak'end
local n8=f.garden
if ab.own and a.House then
n8=a.House.has('garden')if w.numOf(g)>0 and a.House.has('rent')then R[#R+1]='house_lodger'end
end
local A=a.month()if n8 and(A==8 or A==9)then R[#R+1]='house_orchard';R[#R+1]='house_orchard'end
end
end
if b.cash>=600*Q then R[#R+1]='house_guests'end
if#R==0 or a.rnd(3)>1 then return end
local z=a.Self.choose(R)if z and z~=v.hl and am.push(z,{})then
v.hl,v.last=z,q.day
v.h=q.day+35+a.rnd(30)return true
end
end
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.health<=0 then return end
local v=sr()local Y=q.day
local A,CG=a.month(),Y%28+1
for Dw,u in ipairs(vi)do
if u[1]==A and u[2]==CG then
local E_=q.detail==1 and 6 or q.detail==3 and 1 or 2
if not(b.jail or b.army)and am.waiting()==0 and(a.year()+Dw)%E_==0 then aM(u[3],{},v)end
return
end
end
if b.ill and b.ill.sev==2 or b.health<20 or b.jail or b.army or am.waiting()>0 or Y-v.last<3 then return end
if Y-b.day0<12 then return end
if Y%7==0 then
if Y>=v.v and m2(v)then return end
if Y>=v.h and B0(v)then return end
end
if Y<v.n or b.inc and Y-(b.inc.day or-10)<3 then return end
local K=oX()if K>0 then
local z,fQ=oX(a.rnd(K))if z then aM(z,{w=fQ or nil},v)end
end
v.n=Y+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local dk=a.A and a.A.by.go
if dk then
local az=dk.run
dk.run=function(b,c,j,h)local at=az(b,c,j,h)local bO=h and h.mode and h.mode.id
if(bO=='foot'or bO=='cart')and not b.dead and not(b.jail or b.army)and am.waiting()==0 then
local v=sr()local Y=a.st.day
if Y>=v.r and Y-v.last>=2 and Y-b.day0>=12 then
local z=bO=='foot'and a.rnd(4)or 4+a.rnd(3)if z==v.rl then z=bO=='foot'and z%4+1 or 5+(z-4)%3 end
if aM('r'..z,{},v)then v.rl=z end
v.r=Y+5+a.rnd(9)end
end
return at
end
end
end
do
local a=Sim
local d,af,w,E,T,s,_,am=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as=s.screens
local V,L,N=a.clamp,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local co=a.Story and a.Story.sums or function(n)return n end
local fr={}a.Family=fr
local function G(y)return d(y[1],y[2])end
local function W()return a.st.hero end
local function ag()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function fL()for C,g in ipairs(W().pp)do if g.mate then return g end end end
local function j2(k)for C,g in ipairs(W().pp)do if g.kin==k then return g end end end
local function fb(f)return(a.st.day-f.b)//336 end
fr.kidAge=fb
local function iG()local b=W();return b.home and b.home.town==b.town end
local function rc(p)local b=W();return p and p.mate>=2 and b.home and b.home.town==p.town or false end
local function c6(g)return _.name(g):match('^%S+')end
local fP={s=1}local function iK(f)fP.f,fP.n=f.f,f.n;return c6(fP)end
local function xI(f)fP.f,fP.n=f.f,f.n;return(_.pairs(fP))end
local function nh(k)return(k>0 and'+'or'')..k end
local function uQ(c,l)local R={}for j=1,#c.plots do if w.isOpen(c,j)and w.at(c,j).jobs>0 then R[#R+1]=j end end
return#R>0 and R[l%#R+1]or 0
end
local function tN(c,fj)local a1=a.Towns
if not(a1 and a1.ntax)then return fj end
return fj-fj*a1.tax(c)//100-(a1.stateAcc(c)and fj*a1.ntax(c)//100 or 0)
end
local function wV(c,bn,fj)if fj<=0 or not w.isOpen(c,bn)then return 0 end
local bk=w.at(c,bn).pub and'gov'or'biz'if c[bk]<fj then return 0 end
a.pay({c.id,bk},'hero',fj,'family')local a1=a.Towns
if a1 and a1.ntax then
a.pay('hero',{c.id,'gov'},fj*a1.tax(c)//100,'tax')
local fA=a1.stateAcc(c)if fA then a.pay('hero',fA,fj*a1.ntax(c)//100,'state')end
end
return tN(c,fj)end
local function tp(b,f)local i=fb(f)if f.away or i<16 or f.sch or(f.edu or 1)>=3 and i<=21 then f.work=nil;return 0 end
local c=a.st.towns[b.home and b.home.town or b.town]
if not(f.work and f.wt==c.id and w.isOpen(c,f.work))then f.work,f.wt=uQ(c,f.b+a.st.day//336),c.id end
if f.work==0 then f.work=nil;return 0 end
return w.wage(c,af.tier[(f.lv or 0)>=50 and 2 or 1].pay)end
local function dw(k)if W().cash<k then return a.F(d(-256),a.money(k))end end
local function gl(k,aN,e0)local aj=dw(k)if aj then a.note(aj);return false end
a.pay('hero',{aN or W().town,e0 and'gov'or'biz'},k,'family')return true
end
local function kJ(k)local c=E.town()a.pay(c.folk>=k and{c.id,'folk'}or'world','hero',k,'family')
end
local function q5(aG)local q=a.st
if q.min+aG>a.DAY then return d(-466)end
end
local function tz(g)if not g.look then g.look=a.Face.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
return g.look
end
local function ok(f)if not f.look then
local b,lc=W(),a.Face
local cf=f.n*131+f.b%9973+(f.f and 7 or 0)local o=lc.parse(lc.random(f.f and 2 or 1,cf))if not f.ad then
local i=lc.parse(b.look or lc.random(b.sex,5+(b.n or 1)))local p=fL()local e=p and lc.parse(tz(p))or lc.parse(lc.random(f.f and 2 or 1,cf+5))
for C,B in ipairs{1,3,4,5,6,7,11}do o[B]=a.hash(cf,60+B)%2==0 and i[B]or e[B]end
end
o[8],o[10]=1,1
f.look=table.concat(o,'.')end
return f.look
end
local function tC(g)local F={}for B=1,6 do F[B]=2+a.hash(g.n or 1,g.s or 1,B,5)%5 end
return F
end
local u4={{'0qC','0qC'},{'0qD','0qD'},{'0qE','0qE'},
{'0qF','0qF'},{'0qG','0qG'},{'0qH','0qH'}}local function cN(f)if not f.st then
local i=W().stats or{}
local p=not f.ad and fL()local e=p and tC(p)local cf=f.n*31+f.b%997
f.st={}for B=1,6 do
local b2=f.ad and 2+a.hash(cf,B,4)%5 or i[B]or 4
local ju=e and e[B]or 2+a.hash(cf,B,3)%5
f.st[B]=V((b2+ju+1)//2+a.hash(cf,B,7)%3-1,1,7)end
f.ch=a.hash(cf,11)%6+1
end
f.up=f.up or{0,0,0,0,0,0}return f
end
local function gD(f,B)cN(f);if f.st[B]<7 and f.up[B]<2 then f.st[B],f.up[B]=f.st[B]+1,f.up[B]+1;return true end end
fr.kidName,fr.age,fr.lift,fr.mate=iK,fb,gD,fL
local function gd(i)local x=a.st.fam;return x and x.kids[i.k or 0]end
local function cO(i,k)local f=gd(i);if f then f.bond=V(f.bond+k,0,100)end end
local function f3(B,aI)return a.rnd(100)<=aI+30+E.q(B)*8 end
local nR=a.People.cases
local function iL(i)if i.who then return c6(i.who)end
if i.k then local f=gd(i);return f and iK(f)or''end
if i.nm then fP.f,fP.n=i.f,i.nm;return c6(fP)end
if i.kin then return i.kin==1 and d(-3346)or d(-2523)end
if i.p then local p=fL();return p and c6(p)or''end
return''end
local function lT(h)return(tostring(h or''):gsub('%%','%%%%'))end
local function aO(y,i)local n=type(y)=='table'and co(G(y))or y
local k=iL(i)local dF,bk=nR(k,i.f)local c=a.st.towns[i.c or W().town]n=n:gsub('{n}',lT(k)):gsub('{g}',lT(dF)):gsub('{v}',lT(bk)):gsub('{c}',c and lT(w.name(c))or'?'):gsub('{m}',lT(i.v and a.money(i.v)or i.m))
if a.ru and i.kin then
for C,f in ipairs{'Отец','Мама','Отца','Маму','Мамы'}do n=n:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(e)return e..a.lower(f)end)end
end
n=n:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(n:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))
end
local function dM(an,i,e3)local b=W()if an.cash and an.cash<0 and not gl(-an.cash*Q,i.c)then return false end
if an.cash and an.cash>0 then kJ(an.cash*Q)end
a.Self.apply(an,{as={cash='_',craft='_'}})if an.love then
local p=fL()if p then p.love=V(p.love+an.love,0,100);e3[#e3+1]=d(-3347)..nh(an.love)..'.'end
end
local f=gd(i)if f then
if an.bond then f.bond=V(f.bond+an.bond,0,100);e3[#e3+1]=iK(f)..d(-3348)..nh(an.bond)..'.'end
if an.kidedu then f.edu=N(f.edu or 1,an.kidedu)end
if an.away then f.away,f.sch,f.tut=true,nil,nil end
end
if an.craft and b.skill<60 then b.skill=L(60,b.skill+an.craft[2])end
return true
end
local function kF(cq,i)local o=cq.cost;if type(o)=='function'then o=o(i)end;return o end
local function pB(c,h,mZ,v)v=v or{}local D={}for j,cq in ipairs(mZ)do
local hW,cm,iD=cq[2],cq[3],cq[4]
if type(cm)=='table'and cm[1]==nil then iD,cm=cm,nil end
if type(hW)=='table'and hW[1]~=nil then cm,hW=hW,nil end
D[j]={function(i)local n=type(cq[1])=='function'and cq[1](i)or aO(cq[1],i)local o=cq.shown and kF(cq,i)return o and n..' · '..a.money(o)or n
end,function(i)local b,e3=W(),{}local o=kF(cq,i)if o and not gl(o,i.c,cq.gov)then return false end
local F
if type(hW)=='function'then
F=hW(b,i,e3)if F==false then return false end
elseif hW and not dM(hW,i,e3)then return false end
if iD then dM(iD,i,e3)end
F=F or cm
local n=F and aO(F,i)or''if#e3>0 then n=n..' '..table.concat(e3,' ')end
if not v.quiet and not G(c):find('{',1,true)then a.news({'{1}.','{1}.'},0,c)end
return n
end,can=function(i)local o=kF(cq,i)or type(hW)=='table'and hW.cash and hW.cash<0 and-hW.cash*Q
return cq.can and cq.can(i)or o and dw(o)or nil
end}end
return{t=function(i)return aO(c,i)end,x=function(i)return aO(h,i)end,o=D,who=v.who}end
local wH,wB
local EU={__index=function(g,I)if wH~=g then wH,wB=g,pB(g[1]())end
return wB[I]end}local function bc(z,D2)am.def('f_'..z,setmetatable({D2},EU))end
local function GH(z,i)for C,u in ipairs(a.st.scenes or{})do if u.id==z and(not i or u.a.k==i.k and u.a.kin==i.kin)then return true end end
end
local function aM(z,i)
z='f_'..z
if GH(z,i)then return false end
return am.push(z,i)end
local function c7()return am.waiting()==0 end
local function uN()return fL()end
local function GU(i)local f,b=gd(i),W()return f and{look=ok(f),age=fb(f),f=f.f,n=f.n,s=b.s or b.fam or 1}
end
local function GV(i)return j2(i.kin)end
local function h4(bB)local q,x,p=a.st,ag(),fL()if not p then return end
a.news(bB,0,_.pairs(p))p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
p.ex=true
p.rel=L(p.rel,25)x.m,x.want=nil,nil
if p.f then x.due=nil end
local cn=q.scenes
if cn then for j=#cn,2,-1 do if cn[j].a.p then table.remove(cn,j)end end end
end
local function wD(g)return 40+g.rel//2+E.q(5)*6-((W().traits or{}).scar and 8 or 0)end
function fr.canCourt(g)local bg=E.age()return not fL()and not(g.kin or g.sibling or g.wed)and g.rel>=45 and bg>=18 and g.age>=17 and math.abs(g.age-bg)<=20
end
local function Cw(g)local q,b=a.st,W()if not fr.canCourt(g)or not gl(4*Q)then return end
q.min=q.min+120
g.last=q.day
if a.rnd(100)>wD(g)then
g.rel=V(g.rel-4,0,100)E.fx({mood=-6})a.note(aO({'0qL','0qL'},{who=g,f=g.f}))
return
end
g.mate,g.love,g.seen=1,35,q.day
if g.rel<50 then g.rel=50 end
tz(g)ag().m=true
a.news({'0qM','0qM'},0,_.pairs(g))aM('love_first',{p=1,f=g.f})a.save()end
s.personMore[#s.personMore+1]=function(e,g)
if g.mate then e[#e+1]={'b',d(-973),s.link('family')};return end
if not fr.canCourt(g)then return end
local b=W()local aj=g.town~=b.town and d(-728)or g.last==a.st.day and d(-730)
or q5(120)or dw(4*Q)local aX=wD(g)e[#e+1]={'s',aX>=85 and d(-3351)or aX>=65 and d(-3352)
or d(-3353)}e[#e+1]={'b',d(-3354),function()Cw(g)end,a.span(120)..' · '..a.money(4*Q),aj or nil}
end
local function s1(d8,a_)local x=ag()for j=0,11 do
local k,fe=(a_+j-1)%12+1,false
for C,f in ipairs(x.kids)do fe=fe or(f.n==k and(f.f and true or false)==(d8 and true or false))end
if not fe then return k end
end
return(a_-1)%12+1
end
local pi
function fr.kid(d8,dq,k)return pi(d8,dq,k)end
pi=function(d8,dq,k,BR)local q,x=a.st,ag()local f={n=k,f=d8 and true or false,b=q.day-dq*336,bond=dq>0 and 35 or 60,done=dq,edu=1,ad=BR or nil}x.kids[#x.kids+1]=f
x.due,x.want=nil,nil
ok(f);cN(f)a.news({'0qR','0qR'},0,xI(f))
return f
end
local function gx(i,ev)local g=j2(i.kin)if g then g.sick=a.rnd(100)>ev or nil end
end
local function yj()if not w.has(E.town(),'medicine')then return d(-461)end
end
local le={who=uN}
bc('love_first',function()return{'0qS','0qS'},{'0qT','0qT'},{
{{'0qU','0qU'},{love=8,mood=14,stress=-10},{'0qV','0qV'}},{{'0qW','0qW'},{love=12,stress=-6},{'0qX','0qX'}},
{{'0qY','0qY'},{love=10,mood=16},{'0qZ','0qZ'}}},le end)local function Aq(C2)return function(b,i,e3)local p=fL()
if not p then return end
p.mate=3
a.Archive.keep(3,p)a.news({'0qa','0qa'},0,_.pairs(p))if C2 then
for C,o in ipairs(b.pp)do if o.town==b.town and o~=p then o.rel=V(o.rel+6,0,100)end end
dM({mood=25,stress=-20,fame=10,love=18},i,e3)
else dM({mood=18,stress=-12,love=14},i,e3)end
end
end
bc('wedding',function()return{'0qb','0qb'},{'0qc','0qc'},{
{{'0qd','0qd'},Aq(true),{'0qe','0qe'},cost=40*Q},
{{'0qf','0qf'},Aq(false),{'0qg','0qg'},cost=5*Q,gov=true},
{{'0qh','0qh'},{love=-8},{'0qi','0qi'}}},{who=uN,quiet=true}end)bc('quarrel_money',function()return{'0qj','0qj'},{'0qk','0qk'},{
{{'0ql','0ql'},{love=7,stress=4,craft={11,1}},{'0qm','0qm'}},{{'0qn','0qn'},{cash=-10,love=10},{'0qo','0qo'}},
{{'0qp','0qp'},{love=-14,stress=-4,mood=-8},{'0qq','0qq'}}},le end)bc('quarrel_time',function()return{'0qr','0qr'},{'0qs','0qs'},{
{{'0qt','0qt'},{love=14,stress=-10,energy=10},{'0qu','0qu'}},{{'0qv','0qv'},{love=2,stress=3},{'0qw','0qw'}},
{{'0qx','0qx'},{love=-12,mood=-5},{'0qy','0qy'}}},le end)bc('partner_ill',function()return{'0qz','0qz'},{'0q+','0q+'},{
{{'0q-','0q-'},{love=12},{'0r0','0r0'},cost=9*Q,gov=true},{{'0r1','0r1'},{energy=-28,stress=8,love=15,craft={12,1}},{'0r2','0r2'}},
{{'0r3','0r3'},{love=-15,mood=-6},{'0r4','0r4'}}},le end)bc('partner_offer',function()return{'0r5','0r5'},{'0r6','0r6'},{
{{'0r7','0r7'},function(b,i,e3)a.pay('world','hero',26*Q,'family');dM({love=4,stress=8},i,e3)end,{'0r8','0r8'}},
{{'0r9','0r9'},{love=8,mood=6},{'0rA','0rA'}},{{'0rB','0rB'},function(b,i,e3)a.pay('world','hero',14*Q,'family');dM({love=-7},i,e3)end,{'0rC','0rC'}}},le end)
bc('partner_day',function()return{'0rD','0rD'},{'0rE','0rE'},{
{{'0rF','0rF'},{cash=-7,love=14,mood=10},{'0rG','0rG'}},{{'0rH','0rH'},{love=5,mood=4},{'0rI','0rI'}},
{{'0rJ','0rJ'},{love=-6,mood=3},{'0rK','0rK'}}},le end)bc('leaving',function()return{'0rL','0rL'},{'0rM','0rM'},{
{{'0rN','0rN'},function(b,i)local p=fL()if p and a.rnd(100)<=60+E.q(5)*8 then p.love=32;p.seen=a.st.day;return{'0rO','0rO'}end
local n=aO({'0rP','0rP'},i)h4({'0rQ','0rQ'});E.fx({mood=-34})
return n
end},{{'0rR','0rR'},function(b,i)h4({'0rS','0rS'});E.fx({mood=-15})return{'0rT','0rT'}
end}},{who=uN,quiet=true}end)bc('expecting',function()return{'0rU','0rU'},{'0rV','0rV'},{
{{'0rW','0rW'},{love=14,mood=22,stress=-8},{'0rX','0rX'}},{{'0rY','0rY'},{love=10,energy=-12,craft={4,4}},{'0rZ','0rZ'}},
{{'0ra','0ra'},{love=12,stress=-6},{'0rb','0rb'}}},le end)local function wc(v)return{function(i)fP.f,fP.n=i.f,s1(i.f,i.i+v);return c6(fP)end,function(b,i)
local f=pi(i.f,0,s1(i.f,i.i+v))E.fx({mood=25})local p=fL()if p then p.love=V(p.love+10,0,100)end
return d(-3430)..iK(f)..d(-3431)
end}end
bc('born',function()return{'0re','0re'},{'0rf','0rf'},
{wc(0),wc(3)},{quiet=true}end)bc('adopt',function()return{'0rg','0rg'},{'0rh','0rh'},{
{{'0ri','0ri'},function(b,i)local n=aO({'0rj','0rj'},i)
pi(i.f,i.m,i.nm,true);E.fx({mood=18})return n
end,cost=25*Q,gov=true},{{'0rk','0rk'},{stress=5},{'0rl','0rl'}}},{quiet=true}end)
local f7={who=GU}bc('k1',function()return{'0rm','0rm'},{'0rn','0rn'},{
{{'0ro','0ro'},{bond=8,mood=12},{'0rp','0rp'}},{{'0rq','0rq'},{bond=5,mood=12},{'0rr','0rr'}}},f7 end)
bc('k3',function()return{'0rs','0rs'},{'0rt','0rt'},{
{{'0ru','0ru'},{bond=8,energy=-14},{'0rv','0rv'},cost=10*Q,gov=true},{{'0rw','0rw'},{bond=8,stress=6},{'0rx','0rx'},cost=25,shown=true,can=yj},
{{'0ry','0ry'},{energy=-30,stress=14,bond=10},{'0rz','0rz'}}},f7 end)
bc('k5',function()return{'0r+','0r+'},{'0r-','0r-'},{
{{'0s0','0s0'},{bond=10,energy=-8,kidedu=1},{'0s1','0s1'}},{{'0s2','0s2'},{bond=9,mood=8},{'0s3','0s3'}},
{{'0s4','0s4'},{bond=-5},{'0s5','0s5'}}},f7 end)bc('k7',function()return{'00m','00m'},{'0s6','0s6'},{
{{'0s7','0s7'},{cash=-8,bond=6,kidedu=2},{'0s8','0s8'}},
{{'0s9','0s9'},{energy=-16,bond=12,kidedu=2},{'0sA','0sA'}},{{'0sB','0sB'},{bond=-4,cash=4},{'0sC','0sC'}}},f7 end)
bc('k9',function()return{'0sD','0sD'},{'0sE','0sE'},{
{{'0sF','0sF'},{bond=14,mood=10,cash=-3},{'0sG','0sG'}},{{'0sH','0sH'},{bond=2,energy=-5},{'0sI','0sI'}},
{{'0sJ','0sJ'},{bond=-14,stress=3},{'0sK','0sK'}}},f7 end)bc('k11',function()return{'0sL','0sL'},{'0sM','0sM'},{
{{'0sN','0sN'},{bond=12,energy=-14,fame=1},{'0sO','0sO'}},{{'0sP','0sP'},{cash=-4,bond=6},{'0sQ','0sQ'}},
{{'0sR','0sR'},{bond=-10,stress=4},{'0sS','0sS'}}},f7 end)bc('k13',function()return{'0sT','0sT'},{'0sU','0sU'},{
{{'0sV','0sV'},{bond=10,mood=8},{'0sW','0sW'}},{{'0sX','0sX'},{bond=4},{'0sY','0sY'}},
{{'0sZ','0sZ'},{bond=-12,craft={4,1}},{'0sa','0sa'}}},f7 end)bc('k15',function()return{'0sb','0sb'},{'0sc','0sc'},{
{{'0sd','0sd'},{cash=-45,bond=10,kidedu=3},{'0se','0se'}},{{'0sf','0sf'},function(b,i,e3)
local f=gd(i)if f then f.lv=N(f.lv or 0,12,b.skill//2)end
dM({bond=12,energy=-8},i,e3)end,{'0sg','0sg'}},{{'0sh','0sh'},{bond=8},{'0si','0si'}}},f7 end)
local function zW(k,an)return function(b,i,e3)local f=gd(i)a.pay('hero','world',k,'family')if f then f.cash=(f.cash or 0)+k end
dM(an,i,e3)end
end
bc('k18',function()return{'0sj','0sj'},{'0sk','0sk'},{
{{'0sl','0sl'},zW(30*Q,{bond=14,away=1,mood=-4}),{'0sm','0sm'},can=function()return dw(30*Q)end},
{{'0sn','0sn'},{bond=8,away=1,mood=-6},{'0so','0so'}},{{'0sp','0sp'},{bond=-2,mood=4},{'0sq','0sq'}}},f7 end)
bc('k_letter',function()return{'0sr','0sr'},{'0ss','0ss'},{
{{'0st','0st'},{bond=8,stress=-8},{'0su','0su'}},{{'0sv','0sv'},zW(10*Q,{bond=7}),{'0sw','0sw'},can=function()return dw(10*Q)end},
{{'0sx','0sx'},{bond=10,mood=14,energy=-5},{'0sy','0sy'}}},f7 end)local function xc(k)return function(b,i,e3)
local f=gd(i)local aQ=f and L(f.cash or 0,k)or 0
if aQ>0 then f.cash=f.cash-aQ end
a.pay('world','hero',k,'family')end
end
bc('k_help',function()return{'0sz','0sz'},{'0s+','0s+'},{
{{'0s-','0s-'},xc(24*Q),{'0t0','0t0'},{bond=4,mood=8}},{{'0t1','0t1'},xc(4*Q),{'0t2','0t2'},{bond=9,mood=10}}},f7 end)
local rJ={who=GV}bc('kin_ill',function()return{'0t3','0t3'},{'0t4','0t4'},{
{{'0t5','0t5'},function(b,i)gx(i,92);E.fx({mood=4})end,{'0t6','0t6'},cost=20*Q,gov=true},
{{'0t7','0t7'},function(b,i)gx(i,80)end,{'0t8','0t8'},cost=25,shown=true,can=yj},{{'0t9','0t9'},function(b,i)gx(i,55);E.fx({mood=-5})end,{'0tA','0tA'}}},rJ end)
bc('kin_parcel',function()return{'0tB','0tB'},{'0tC','0tC'},{
{{'0tD','0tD'},{rations=2,mood=14,stress=-8},{'0tE','0tE'}},{{'0tF','0tF'},{rations=2,cash=-8,mood=16,stress=-10},{'0tG','0tG'}}},rJ end)
bc('kin_help',function()return{'0tH','0tH'},{'0tI','0tI'},{
{{'0tJ','0tJ'},{cash=-12,mood=10},{'0tK','0tK'}},{{'0tL','0tL'},{energy=-5,stress=3},{'0tM','0tM'}}},rJ end)
bc('kin_dead',function()return{'0tN','0tN'},{'0tO','0tO'},{
{{'0tP','0tP'},{cash=-10,stress=6,mood=-14,energy=-10},{'0tQ','0tQ'}},
{{'0tR','0tR'},{mood=-16,stress=4},{'0tS','0tS'}}},{quiet=true}end)bc('kin_house',function()return{'0tT','0tT'},{'0tU','0tU'},{
{{'0tV','0tV'},{},{'0tW','0tW'}},{{'0tX','0tX'},function(b,i)local ab=b.home
if not(ab and ab.own and ab.town==i.c)then return d(-3554)end
local n=T.by.sell_home.run(b,a.st.towns[ab.town])E.fx({mood=-8})return n..' '..d(-3555)
end}},{quiet=true}end)local i0={priv=14*Q,board=24*Q,tut=8*Q}local function cP(i)return i.v end
bc('kn_snob',function()return{'0ta','0ta'},{'0tb','0tb'},{
{{'0tc','0tc'},function(b,i)if f3(5,30)then cO(i,10);gD(gd(i),2);return{'0td','0td'}end
cO(i,-8);return{'0te','0te'}end},{{'0tf','0tf'},function(b,i)cO(i,3);gD(gd(i),5);return{'0tg','0tg'}end,cost=cP},
{{'0th','0th'},function(b,i)cO(i,-6);return{'0ti','0ti'}end,{mood=-6}}},f7 end)
bc('kn_night',function()return{'0tj','0tj'},{'0tk','0tk'},{
{{'0tl','0tl'},function(b,i)local f=gd(i);f.sch=nil;cO(i,18);return{'0tm','0tm'}end,{mood=12}},
{{'0tn','0tn'},function(b,i)cO(i,-5);gD(gd(i),2);return{'0to','0to'}end,{stress=6}}},f7 end)
bc('kn_gift',function()return{'0tp','0tp'},{'0tq','0tq'},{
{{'0tr','0tr'},function(b,i)local f=cN(gd(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gD(f,B);gD(f,B)return{'0ts','0ts'}
end,cost=cP},{{'0tt','0tt'},function(b,i)local f=cN(gd(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gD(f,B);cO(i,6)return{'0tu','0tu'}
end,{energy=-16}},{{'0tv','0tv'},function(b,i)cO(i,3);return{'0tw','0tw'}end}},f7 end)bc('kn_fight',function()return{'0tx','0tx'},{'0ty','0ty'},{
{{'0tz','0tz'},function(b,i)cO(i,12);gD(gd(i),1);return{'0t+','0t+'}end,{mood=10}},
{{'0t-','0t-'},function(b,i)cO(i,-6);gD(gd(i),5);return{'0u0','0u0'}end,{fame=3}}},f7 end)
bc('kn_talk',function()return{'0u1','0u1'},{'0u2','0u2'},{
{{'0u3','0u3'},function(b,i)gD(gd(i),4);cO(i,4);return{'0u4','0u4'}end},
{{'0u5','0u5'},function(b,i)cO(i,8);return{'0u6','0u6'}end,{mood=8}}},f7 end)bc('kn_widow',function()return{'0u7','0u7'},{'0u8','0u8'},{
{{'0u9','0u9'},{'0uA','0uA'},{stress=-10,energy=10}},{{'0uB','0uB'},{'0uC','0uC'},{mood=6}}},{quiet=true}end)
bc('kn_far',function()return{'0uD','0uD'},{'0uE','0uE'},{
{{'0uF','0uF'},{'0uG','0uG'},{mood=14}},{{'0uH','0uH'},{'0uI','0uI'},{mood=6}}},{quiet=true}end)
local function pG(b,x,p)local gQ,e8,ji,v2=0,0,0,false
local np=rc(p)if np then gQ,ji=7,1 end
for C,f in ipairs(x.kids)do
if not f.away then
local i=fb(f)if f.sch~=3 then
ji=ji+1
if i<7 then gQ,e8=gQ+3,e8+20 elseif i<16 then gQ,e8=gQ+5,e8+30 else gQ,e8=gQ+3,e8+10 end
end
if i<3 then v2=true end
if i<=18 then e8=e8+(f.sch==2 and i0.priv or f.sch==3 and i0.board or 0)+(f.tut and i0.tut or 0)end
end
end
local ab=b.home
if ab and ab.rent and ji>0 then
local c=a.st.towns[ab.town]if w.isOpen(c,ab.plot)then e8=e8+w.rentAt(c,ab.plot)*L(ji,4)//5 end
end
local aA=0
if np and not v2 and p.work>0 then
local c=a.st.towns[p.town]if w.isOpen(c,p.work)then aA=w.wage(c,af.tier[tonumber(w.at(c,p.work).tiers:sub(1,1))].pay)end
end
local mS=0
for C,f in ipairs(x.kids)do mS=mS+tp(b,f)end
return gQ,e8,aA,mS
end
fr.costs=pG
local function Dy(b,x,p)local gQ,e8,aA=pG(b,x,p)if aA>0 then wV(a.st.towns[p.town],p.work,aA)end
for C,f in ipairs(x.kids)do if f.work then wV(a.st.towns[f.wt],f.work,tp(b,f))end end
if gQ==0 and e8==0 then x.bad=nil;return end
local lu=L(gQ,N(0,b.stock-2))b.stock=b.stock-lu
local bK=e8+(gQ-lu)*10
local dJ=L(bK,N(0,b.cash))a.pay('hero',{b.town,'biz'},dJ,'family')if dJ>=bK then x.bad=nil;return end
local fv=false
for C,f in ipairs(x.kids)do if not f.away then f.bond=N(0,f.bond-3);fv=true end end
if p then p.love=N(0,p.love-3)end
E.fx({mood=-6})x.bad=(x.bad or 0)+1
if fv then a.news({'0uJ','0uJ'},0)end
if x.bad>=3 then
local dj=false
for C,f in ipairs(x.kids)do if f.sch or f.tut then f.sch,f.tut,dj=nil,nil,true end end
if dj then a.news({'0uK','0uK'},0)end
x.bad=nil
end
end
local i_={1,3,5,7,9,11,13,15,18}local fT={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}
local function gp()local q,b=a.st,W()if not b or b.dead then return end
local x,p=ag(),fL()if x.m and not p then
x.m,x.want=nil,nil
if b.sex~=2 then x.due=nil end
local cn=q.scenes
if cn then for j=#cn,1,-1 do if cn[j].a.p then table.remove(cn,j)end end end
aM('kn_widow',{})
end
for k=1,2 do
local I,g='k'..k,j2(k)if g then x[I]=g.town
elseif x[I]then
aM('kin_dead',{kin=k,f=k==1,c=x[I]})x[I]=nil
if not x.k1 and not x.k2 and x.hk and b.home and b.home.own then aM('kin_house',{c=b.home.town})end
end
end
x.hk=b.home and b.home.kin and true or nil
if not p and#x.kids==0 and not x.k1 and not x.k2 then return end
Dy(b,x,p)if p then
local jm,fU=q.day-(p.seen or 0),p.town~=b.town
if jm>21 or(fU and jm>10)then p.love=N(0,p.love-(fU and 3 or 2))elseif p.mate>=2 and p.love<90 then p.love=p.love+1 end
if p.rel<40 then p.rel=40 end
p.last=q.day
local np=rc(p)if np then p.home=b.home.plot end
local i={p=1,f=p.f}if p.love<=12 and aM('leaving',i)then return end
if p.mate==2 and p.love>=75 and not p.asked and np and aM('wedding',i)then p.asked=q.day;return end
if p.asked and q.day-p.asked>120 then p.asked=nil end
if q.day%28==0 and x.want and not x.due and np and p.love>=50 and p.f~=(b.sex==2)and#x.kids<6
and(p.f and p.age or E.age())<45 and a.rnd(4)==1 then
x.due,x.want=q.day+250+a.rnd(25),nil
aM('expecting',i)end
end
if x.due and q.day>=x.due and(not p or rc(p))and aM('born',{f=a.rnd(2)==1,i=a.rnd(12)})then x.due=nil;return end
for j,f in ipairs(x.kids)do
local i=fb(f)for C,ad in ipairs(i_)do
if i>=ad and f.done<ad and not f.away then
if i>ad+1 then f.done=ad
elseif aM('k'..ad,{k=j,f=f.f})then f.done=ad;return
else break end
end
end
end
if not c7()then return end
if#x.kids>0 and q.day>=(x.kn or 0)and a.rnd(3)==1 then
local aF={}for j,f in ipairs(x.kids)do
local i=fb(f)if not f.away then
if f.sch==2 then aF[#aF+1]={'kn_snob',j,26*Q}elseif f.sch==3 then aF[#aF+1]={'kn_night',j}end
if i>=8 and i<=16 then aF[#aF+1]={'kn_gift',j,20*Q};aF[#aF+1]={'kn_fight',j};aF[#aF+1]={'kn_talk',j}end
end
end
local u=aF[1]and aF[a.rnd(#aF)]if u and u[1]~=x.lastKn and aM(u[1],{k=u[2],f=x.kids[u[2]].f,v=u[3]})then x.lastKn,x.kn=u[1],q.day+70+a.rnd(90);return end
end
if q.day<x.gap then return end
local aF={}if rc(p)then for C,n in ipairs(fT)do aF[#aF+1]={n,{p=1,f=p.f}}end end
for j,f in ipairs(x.kids)do
if f.away and fb(f)>=18 then aF[#aF+1]={(f.bond>=60 and b.cash<40*Q)and'k_help'or'k_letter',{k=j,f=f.f}}end
end
if not(b.home and b.home.kin)then
for k=1,2 do
local g=j2(k)if g and not g.sick then
local l=a.hash(q.seed,q.day,k)%4
aF[#aF+1]={g.age>=62 and l<2 and'kin_ill'or l%2==1 and'kin_parcel'or'kin_help',{kin=k,f=k==1,c=g.town}}end
end
end
if#aF>0 and a.rnd(3)==1 then
local u=aF[a.rnd(#aF)]if u[1]~=x.last then
local B7=u[1]=='kin_ill'and a.Household.bills(j2(u[2].kin))if B7 or aM(u[1],u[2])then x.last,x.gap=u[1],q.day+26+a.rnd(24)end
end
end
end
a.on('week',gp)a.on('year',function()local x=a.st.fam
if not x or W().dead then return end
for C,f in ipairs(x.kids)do
cN(f)local i=fb(f)if i>=6 and i<=18 and not f.away then
local function v(k,B)if a.rnd(100)<=k then gD(f,B)end end
if f.sch==2 then v(48,4);v(40,5)elseif f.sch==3 then v(45,4);v(45,2);f.bond=N(0,f.bond-4)elseif(f.edu or 1)>=2 then v(22,4)end
if f.tut then v(60,4)end
if f.bond>=70 then v(18,a.rnd(6))end
end
if f.sch and i>17 then f.sch=nil end
if f.tut and i>18 then f.tut=nil end
end
end)local uU=_.year
_.year=function()local q=a.st
for C,g in ipairs(q.hero.pp)do
if g.sick and g.kin then g.age=250 end
if g.mate and g.mate>=2 and g.work==0 then g.work=uQ(q.towns[g.town],g.n+q.day)end
end
return uU()end
function fr.heirs()local x,F=ag(),{}for j,f in ipairs(x.kids)do if fb(f)>=1 then F[#F+1]=j end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=fL()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
local function wL()local q=a.st
local l=a.hash(q.seed,q.hero.dead and q.hero.dead.day or q.day,71)local v={f=l%2==0,n=l//2%12+1,age=18+l//24%12,st={}}for B=1,6 do v.st[B]=2+a.hash(l,B,9)%5 end
return v
end
local function Gc(ah,d8)local n=ah:match('%S+$')or''
if a.ru then
local aI=n:gsub('а$','')if aI:match('ов$')or aI:match('ев$')or aI:match('ёв$')or aI:match('ин$')then n=d8 and aI..'а'or aI end
local vU=n:match('^(.*)ский$')or n:match('^(.*)ская$')if vU then n=vU..(d8 and'ская'or'ский')end
end
return n
end
function fr.continueAs(j)local q,az,x=a.st,a.st.hero,ag()if not az.dead then return false end
local p=fL()local f=type(j)=='number'and x.kids[j]or nil
local bx=j=='far'and wL()or nil
if not(f or bx or j=='sp'and p)then return false end
local kg,fd=a.Household.share(j)
local dq=0
if f then cN(f);dq=N(0,16-fb(f));q.day=q.day+dq*336 end
local aw=f or bx or p
local bg=f and fb(f)or aw.age
local d8=aw.f and true or false
local ab=az.home
if ab and not w.isOpen(q.towns[ab.town],ab.plot)then ab=nil end
if ab and ab.kin then ab={town=ab.town,plot=ab.plot,rent=true,owe=0}end
local aN=ab and ab.town or az.town
local b={town=aN,age0=bg,day0=q.day,cash=az.cash,bank=az.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=az.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=az.seen or{},shifts=0,hurt={},
sex=d8 and 2 or 1,n=aw.n,s=az.s or az.fam or 1,fam=az.fam,traits={},home=ab,born=aN,things=az.things,fame=az.fame}b.seen[aN]=true
if az.name then fP.f,fP.n=d8,aw.n;b.name=c6(fP)..' '..Gc(az.name,d8)end
local oH={}if f then
b.look,b.stats=ok(f),f.st
b.edu=V((f.edu or 1)-1,0,3)b.skill=V((f.lv or 5)+N(0,bg-18)*2,5,60)if p and p.mate>=2 and p.age+dq<80 then
p.age,p.kin,p.rel,p.last=p.age+dq,p.f and 1 or 2,80,q.day
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
b.pp[1]=p
end
for B,D in ipairs(x.kids)do
if B~=j then
local g={f=D.f,n=D.n,s=b.s,age=fb(D),town=aN,rel=V(40+D.bond//3,40,80),met=q.day,lent=0,home=ab and ab.plot or 0,work=0,look=ok(D)}g.sibling=true
g.contest=az.testament and(az.testament[B]or 0)<(az.testament[j]or 0)or nil
b.pp[#b.pp+1]=g
if g.age>=16 then oH[#oH+1]=g end
end
end
elseif bx then
b.look,b.stats=a.Face.random(b.sex,bx.n*131+bx.age),bx.st
b.skill=10+(bg-18)*2
else
b.look,b.stats,b.s=tz(p),tC(p),p.s or b.s
b.name=nil
b.skill=V(10+(bg-18),10,50)
for C,g in ipairs(az.pp)do if g~=p and not g.kin then g.rel=N(10,g.rel*8//10);b.pp[#b.pp+1]=g end end
end
a.Legacy.bequeath(az,b,dq)a.Archive.inherit(az,b)q.mil=nil
for C,g in ipairs(b.pp)do g.course,g.grad,g.lessons,g.discuss=nil,nil,nil,nil end
b.accounts,b.booksFrom={},q.day
q.hero=b
a.Bio.init(q)if b.health>E.top()then b.health=E.top()end
local wU=f and 20 or bx and 50 or 10
a.pay('hero',{aN,'gov'},b.cash//100*wU,'estate')a.pay('bank',{aN,'gov'},b.bank//100*wU,'estate')a.Household.split(b,aN,kg,fd)
if f and(f.cash or 0)>0 then a.pay('world','hero',f.cash,'estate')end
q.fam={kids=j=='sp'and x.kids or{},gap=q.day+30,gen=x.gen+(j=='sp'and 0 or 1)}q.scenes={}a.news({'0uL','0uL'},0,bg)
if dq>0 then a.news({'0uM','0uM'},0,dq)end
if a.Story then a.Story.start('legacy',aN)end
if j=='sp'then aM('kn_widow',{})elseif bx then aM('kn_far',{})end
if a.Map then a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
a.fire('begin')a.Pulse.inherit(az,b,f,bx,oH)a.save()s.home('hero')return true
end
local mm={{'0uN','0uN'},{'0uO','0uO'},{'0uP','0uP'}}local AM={{'0uQ','0uQ'},{'0uR','0uR'},{'016','016'},{'017','017'}}
local rE={{'0uS','0uS'},{'015','015'},{'016','016'},{'017','017'}}local function qh(f)if f.sch and fb(f)<=17 and not f.away then return f.sch==2 and d(-3613)or d(-3614)end
return G((f.away or fb(f)>=18)and rE[f.edu or 1]or AM[f.edu or 1])end
local function ms(t,h,m,r,y)t:rect(h,m,r,12)y=(r-4)*V(y,0,100)//100
if y>0 then s.fill(h+2,m+2,y,8)end
end
local function dq(k)return a.F(d(-3615),k)end
local function ro(o)return a.money(o)..d(-818)end
local function Ee(e,b,x,p)local q=a.st
local bo=p.town==b.town
local bx=not bo and _.name(p)..d(-3616)..w.name(q.towns[p.town])..'.'e[#e+1]={'b',d(-3617),function()a.pay('hero',{b.town,'biz'},3*Q,'family')
q.min=q.min+120
p.eve,p.seen,p.last=q.day,q.day,q.day
p.love=V(p.love+5,0,100)E.fx({mood=13})a.note(d(-3618))end,a.span(120)..' · '..a.money(3*Q),bx or p.eve==q.day and d(-3619)or q5(120)or dw(3*Q)or nil}
local c=E.town()e[#e+1]={'b',bo and d(-3620)or d(-3621),function()a.pay('hero',{b.town,'biz'},8*Q,'family')p.gift,p.seen=q.day,q.day
p.love=V(p.love+8,0,100)a.note(d(-3622))
end,a.money(8*Q),(p.gift or-9)>q.day-7 and d(-3623)or not(w.has(c,'goods')or w.has(c,'food'))and d(-461)or dw(8*Q)or nil}
if p.mate==1 then
e[#e+1]={'b',d(-3624),function()p.mate,p.love,p.home=2,V(p.love+6,0,100),b.home.plot
a.news({'0uf','0uf'},0,_.pairs(p))end,nil,not(bo and iG())and d(-3626)or p.love<60 and d(-3627)or nil}
else
if not bo and iG()then
e[#e+1]={'b',d(-3628),function()a.pay('hero',{b.town,'biz'},15*Q,'family')p.town,p.home,p.work=b.town,b.home.plot,uQ(c,p.n+q.day)p.love,p.seen=p.love-5,q.day
a.news({'0uj','0uj'},0,w.pair(c))
end,a.money(15*Q),p.love<50 and d(-3630)or dw(15*Q)or nil}end
if p.f~=(b.sex==2)then
e[#e+1]={'b',x.due and d(-3631)or x.want and d(-3632)or d(-3633),function()
if x.due then a.note(d(-3634)..N(1,(x.due-q.day)//7))else x.want=not x.want or nil end
end}end
end
e[#e+1]={'b',d(-3635),function()s.ask(d(-3636),d(-3637),d(-3635),function()h4({'0us','0us'})end)end}
end
as.family=function()local q,b,x=a.st,W(),ag()local p=fL()local e=as.tree()table.insert(e,2,{'g',{d(-3639),s.link('legacy')},{d(-3640),s.link('testament')}})e[1]={'h',d(-973)..(x.gen>1 and' · '..d(-3641)..x.gen or'')}
if p then
e[#e+1]={'bar',_.name(p)..d(-3642),p.love}Ee(e,b,x,p)else
e[#e+1]={'t',d(-3643)}
e[#e+1]={'b',d(-986),s.link('people')}end
for j=6,#x.kids do
local f=x.kids[j]e[#e+1]={'b',iK(f)..', '..fb(f),function()s.go('kid',j)end,f.away and d(-3644)or d(-3645)}end
local gQ,e8,aA,mS=pG(b,x,p)
if gQ+e8+aA+mS>0 then
e[#e+1]={'s',a.F(d(-3646),a.money(e8),(gQ+1)//2)}if aA+mS>0 then
local a3={}if aA>0 then a3[1]=a.F('{1} — {2}',c6(p),a.money(tN(a.st.towns[p.town],aA)))end
for C,f in ipairs(x.kids)do if f.work then a3[#a3+1]=a.F('{1} — {2}',G(xI(f)),a.money(tN(a.st.towns[f.wt],tp(b,f))))end end
e[#e+1]={'s',d(-3647)
..table.concat(a3,', ')..'.'}end
if x.kids[1]then e[#e+1]={'s',d(-3648)}end
end
local c=E.town()if w.has(c,'heal2')and#x.kids<5 and iG()and(b.home.own or p and p.mate>=2)then
e[#e+1]={'b',d(-3649),function()x.adopt=q.day
local d8=a.rnd(2)==1
aM('adopt',{nm=s1(d8,a.rnd(12)),f=d8,m=3+a.rnd(6)})end,a.money(25*Q),x.adopt and q.day-x.adopt<30 and d(-3650)or nil}
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0FD','0FD'},'family'}as.kid=function(j)local q,b,x=a.st,W(),ag()local f=x.kids[j]if not f then return{{'h',d(-973)}}end
cN(f)local i=fb(f)local e={{'h',iK(f)..', '..i},{'s',(f.f and d(-3651)or d(-3652))..string.format('%02d.%02d.%d',f.b%28+1,f.b%336//28+1,q.y0+f.b//336)},
{'img',134,function(t,h,m)s.round(h,m,116,128)a.Face.draw(t,h+4,m+6,1.08,ok(f),i,f.bond>=60 and 1 or f.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3347)..f.bond..'/100',18)ms(t,h+128,m+28,320,f.bond)local n=i<7 and d(-3653)or d(-3654)..qh(f)..'.'
if f.lv then n=n..' '..d(-3655)..f.lv..'/100.'end
local cI=s.wrap(n,17,318)for k=1,L(#cI,4)do s.text(h+128,m+48+(k-1)*21,cI[k],17)end
end},{'s',d(-3656)..G(u4[f.ch])},{'img',84,function(t,h,m)
for B=1,6 do
local dh,dp=h+(B-1)%2*232,m+(B-1)//2*26
s.text(dh,dp,G(E.STATS[B][1]),16)t:rect(dh+138,dp+5,62,10)s.fill(dh+140,dp+7,58*f.st[B]//7,6)s.bold(dh+206,dp,tostring(f.st[B]),16)end
end}}if not f.away and i<18 then
e[#e+1]={'b',d(-3657),function()s.go('parenting',j)end,a.Household.style(f)}
end
if f.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{b.town,'gov'},3,'family')q.min=q.min+30
f.mail,f.bond=q.day,V(f.bond+4,0,100)a.note(d(-3658))end,a.span(30)..' · '..a.money(3),(f.mail or-9)>q.day-7 and d(-3659)
or not w.has(E.town(),'mail')and d(-461)or q5(30)or dw(3)or nil}if i>=18 then
local K=V(b.cash//10,10*Q,50000*Q)e[#e+1]={'b',d(-3660),function()
a.pay('hero','world',K,'family')f.cash,f.sent,f.bond=(f.cash or 0)+K,q.day,L(100,f.bond+7)a.note(iK(f)..': '..d(-3661)..a.money(K)..d(-3662))
end,a.money(K),(f.sent or-99)>q.day-60 and iK(f)..': '..d(-3663)or dw(K)or nil}e[#e+1]={'r',d(-3664),a.money(f.cash or 0)}end
elseif f.sch~=3 then
local function At(aG,dx,a8)return function()q.min=q.min+aG;f.day=q.day;E.fx({energy=-dx});a8()end,not(iG()or not b.home)and d(-3665)or f.day==q.day and d(-3666)
or b.energy<dx+5 and d(-1448)or q5(aG)or nil
end
local a8,aj=At(60,4,function()f.bond=V(f.bond+4,0,100)E.fx({mood=10})local B=a.rnd(6)local cp=a.rnd(14)==1 and gD(f,B)a.note(d(-3658)..(cp and' '..G(E.STATS[B][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3667)or d(-3668),a8,a.span(60),aj}if i>=8 then
a8,aj=At(120,10,function()f.lv=L(N(5,b.skill*7//10),(f.lv or 0)+1)f.bond=V(f.bond+2,0,100)a.note(d(-976)..': '..f.lv..'/100')
end)e[#e+1]={'b',d(-3669),a8,a.span(120),aj}end
end
if not f.away then e[#e+1]={'b',d(-3670),function()s.go('upbring',j)end}end
e[#e+1]={'s',d(-3671)}
return e
end
as.upbring=function(j)local b,x=W(),ag()local f=x.kids[j]if not f then return{{'h',d(-973)}}end
local i=fb(f)local C,e8=pG(b,x,fL())local ah=iK(f)local function oF(n)return function()local c=b.home and a.st.towns[b.home.town]or E.town()
local al=n==2 and i0.priv or n==3 and i0.board or 0
local aj=(i<7 and d(-3672))or(i>17 and d(-3673))or(n<3 and not w.has(c,'study1')and d(-3674))
if aj then a.note(ah..': '..aj);return end
if al>0 and b.cash<al*4 then a.note(dw(al*4));return end
f.sch,f.edu=n>1 and n or nil,N(f.edu or 1,2)a.note(ah..': '..(n==3 and d(-3675)
or n==2 and d(-3676)or d(-3677)))end
end
local e={{'h',d(-3678)..ah},{'s',d(-3679)..ro(e8)},
{'gap',6},{'t',d(-3680)},{'b',d(-3681),oF(1),d(-3682)},{'b',d(-3683),oF(2),ro(i0.priv)},{'b',d(-3684),oF(3),ro(i0.board)},{'s',a.F(d(-3685),i<7 and d(-3686)or qh(f))..' '..d(-3687)},
{'gap',6},{'t',d(-3688)},{'b',f.tut and d(-3689)or d(-3690),function()if not f.tut and(i<6 or i>18)then a.note(ah..': '..d(-3691));return end
if not f.tut and b.cash<i0.tut*2 then a.note(dw(i0.tut*2));return end
f.tut=not f.tut or nil
a.note(ah..': '..(f.tut and d(-3692)or d(-3693)))
end,ro(i0.tut)}}return e
end
local function du(t,h,m,r,b,i,e,a8)if a8 then s.round(h,m,r,b);s.hit(h,m,r,b,a8)else t:rect(h,m,r,b)end
s.bold(h+5,m+3,i,17)if e then s.text(h+5,m+24,e,15)end
end
as.tree=function()local b,x=W(),ag()local p=fL()local cp={}
for k=1,2 do cp[#cp+1]=j2(k)end
local fv=x.kids
local k=L(5,#fv)local e={{'h',d(-3694)..(x.gen>1 and' · '..d(-3641)..x.gen or'')},{'img',(cp[1]and 80 or 0)+56+(k>0 and 100 or 0),function(t,C,m)local de=118
if cp[1]then
local r=464//#cp
s.text(14,m,d(-3695),16);m=m+22
for j,g in ipairs(cp)do
local h=8+(j-1)*r
du(t,h,m,r-18,46,_.name(g),dq(g.age))if j<#cp then t:line(h+r-18,m+23,h+r,m+23)end
end
de=8+(#cp-1)*r+(r-18)//2
t:line(de,m+46,de,m+58);m=m+58
end
t:line(de,m,118,m);t:line(118,m,118,m+4);m=m+4
du(t,8,m,220,48,E.name(b),dq(E.age())..d(-3696))if p then
du(t,252,m,220,48,_.name(p),dq(p.age)..' · '..(p.mate<3 and G(mm[p.mate])or p.f and d(-3697)or d(-3698)),function()s.go('person',p)end)
t:line(228,m+21,252,m+21);t:line(228,m+27,252,m+27)else s.text(256,m+14,d(-3699),17)end
m=m+48
if k==0 then return end
local r=464//k
local a_=p and 240 or 118
t:line(a_,m,a_,m+12);t:line(8+r//2-4,m+12,8+(k-1)*r+r//2-4,m+12)m=m+12
for j=1,k do
local f,h=fv[j],8+(j-1)*r
local bb=h+r//2-4
t:line(bb,m,bb,m+8)du(t,h,m+8,r-8,k<=3 and 66 or 48,iK(f),dq(fb(f)),function()s.go('kid',j)end)if k<=3 then s.text(h+5,m+52,fb(f)<7 and d(-3645)or qh(f),14)end
end
end}}a.Pulse.tree(e,b)
if#fv>5 then e[#e+1]={'s',d(-3700)..(#fv-5)..d(-3701)}end
if k==0 then
e[#e+1]={'t',p and d(-3702)
or d(-3703)}end
return e
end
s.bare.heir=true
as.heir=function()local q,b,x=a.st,W(),ag()local e={{'h',d(-3704)},
{'t',d(-3705)},{'gap',6}}
if not b.dead then return e end
local p=fL()for C,j in ipairs(fr.heirs())do
local f=type(j)=='number'and x.kids[j]or nil
local bx=j=='far'and wL()or nil
local lX=f and cN(f).st or bx and bx.st or tC(p)local bg=f and fb(f)or bx and bx.age or p.age
local ah
if f then ah=iK(f)elseif bx then fP.f,fP.n=bx.f,bx.n;ah=c6(fP)else ah=_.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if lX[h]==lX[H]then return h<H end return lX[h]>lX[H]end)if b.testament then
local br,fd=a.Household.share(j)
e[#e+1]={'r',d(-3706),br..'/'..fd}end
local function uo(B)return G(E.STATS[B][1])end
e[#e+1]={'img',116,function(t,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()fr.continueAs(j)end)s.bold(h+12,m+7,ah..', '..bg,21)
s.text(h+290,m+10,f and(f.f and d(-3707)or d(-3708))or bx and d(-3709)or p.f and d(-3697)or d(-3698),17)s.text(h+12,m+35,f and(bg<7 and d(-3645)or qh(f))or bx and d(-3710)or d(-3711),17)
s.text(h+12,m+58,uo(D[1])..' '..lX[D[1]]..' · '..uo(D[2])..' '..lX[D[2]]..' · '..d(-3712)..a.lower(uo(D[6]))..' '..lX[D[6]],16)s.text(h+12,m+81,f and G(u4[f.ch])..((f.cash or 0)>0 and d(-3713)..a.money(f.cash)or'')or bx and d(-3714)or d(-3715),16)
s.chevron(h+432,m+46)end}end
return e
end
local nV=as.dead
as.dead=function()local e=nV()if a.st and a.st.hero and a.st.hero.dead then
table.insert(e,#e,{'b',d(-3704),s.link('heir')})end
return e
end
end
do
local a=Sim
local sS={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function DJ(i,e)return tostring(i)<tostring(e)end
local function cC(y,F,i9)if#F>=192 then
i9[#i9+1]=table.concat(F)for j=#F,1,-1 do F[j]=nil end
end
local l_=type(y)
if l_=='number'then F[#F+1]=string.format('%d',y)elseif l_=='boolean'then F[#F+1]=y and'T'or'F'elseif l_=='string'then F[#F+1]='"'..y:gsub('[\\"\n]',sS)..'"'elseif l_=='table'then
F[#F+1]='{'local k=0
while y[k+1]~=nil do k=k+1 end
for j=1,k do cC(y[j],F,i9);F[#F+1]=','end
local e2
for f in pairs(y)do if not(math.type(f)=='integer'and f>=1 and f<=k)then e2=e2 or{};e2[#e2+1]=f end end
if e2 then
table.sort(e2,DJ)for C,f in ipairs(e2)do
if type(f)=='string'then assert(f:match('^[%a_][%w_:]*$'),'invalid save key: '..f)
else assert(math.type(f)=='integer','invalid save index')end
F[#F+1]=type(f)=='number'and'['..f..']='or f..'='cC(y[f],F,i9);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..l_)end
end
function a.dump(y)local F,i9={},{}
cC(y,F,i9)local ei=table.concat(F)if#i9==0 then return ei end
i9[#i9+1]=ei
return table.concat(i9)end
local function dy(n,j)local o=n:sub(j,j)if o=='{'then
local c,k={},0
j=j+1
while true do
o=n:sub(j,j)if o=='}'then return c,j+1 end
local I
if o=='['then
local B=n:find(']',j,true)assert(n:sub(B+1,B+1)=='=');I=assert(math.tointeger(n:sub(j+1,B-1)));j=B+2
else
local i,e=n:find('^[%a_][%w_:]*=',j)if i then I=n:sub(i,e-1);j=e+1
elseif o=='e'and n:sub(j,j+4)=='ec_-='then
I,j='ec_-',j+5
end
end
local y
y,j=dy(n,j)if I then c[I]=y else k=k+1;c[k]=y end
if n:byte(j)~=44 then error('missing comma')end
j=j+1
end
elseif o=='"'then
local B=j+1
while true do
local p=n:find('["\\]',B)if n:sub(p,p)=='"'then
local eY=n:sub(j+1,p-1)if eY:find('\\',1,true)then eY=eY:gsub('\\(.)',function(u)return u=='n'and'\n'or u end)end
return eY,p+1
end
B=p+2
end
elseif o=='T'then return true,j+1
elseif o=='F'then return false,j+1
else
local i,e=n:find('^-?%d+',j)return assert(math.tointeger(n:sub(i,e))),e+1
end
end
function a.parse(n)local c,j=dy(n,1)assert(j==#n+1,'trailing save data')return c
end
local kp,mc,nC='sim.txt','simb.txt','simhead.txt'local oG,jR,hu
local function lU(ah)local ac,n=pcall(ctx.storage.read,ctx.storage,ah)if ac and type(n)=='string'then return n end
end
function a.writeFile(ah,hU)if not hU then return false end
local ac,gI,b8=pcall(ctx.storage.write,ctx.storage,ah,hU)return ac and gI~=false and not(gI==nil and b8)and lU(ah)==hU
end
local function wt(n,k)local y,j=k,1
while j+15<=#n do
local i,e,o,v=string.unpack('<i4i4i4i4',n,j)y=((((y*33+i)*33+e)*33+o)*33+v)&0xffffffff
j=j+16
end
for B=j,#n do y=(y*33+n:byte(B))&0xffffffff end
return(y~(y>>16))&0x7fffffff
end
local function ov(n)if type(n)~='string'or n:sub(1,3)~='S1{'then return end
if n:sub(-1)=='}'then return 0 end
local k=tonumber(n:match('\n#(%d+)$'))if k and math.type(k)=='integer'and k<2147483647 then return k end
end
local function su()local i,e=lU(kp),lU(mc)local h,m=ov(i)or-1,ov(e)or-1
oG=math.max(oG or 0,h,m)if m>h then return e,mc,i,kp end
return i,kp,e,mc
end
local function sB(n)local k=ov(n)if not k then return end
local CZ,K=n:match('()\n!(%d+)\n#%d+$')
local eY=n:sub(3,(CZ or n:find('\n#%d+$')or#n+1)-1)if K and wt(eY,k)~=tonumber(K)then return end
local q=a.parse(eY)local b=type(q)=='table'and q.hero
if type(b)~='table'or q.v~=3 or type(q.towns)~='table'or not q.towns[b.town]or type(q.roads)~='table'or type(q.day)~='number'or type(q.y0)~='number'
or type(b.pp)~='table'or type(b.cash)~='number'or type(q.land)~='string'then return end
if not a.W.sizeOf(q.sz or 3)or type(q.seed)~='number'or type(q.rng)~='number'or type(q.min)~='number'or type(q.world)~='number'or type(b.did)~='table'or type(b.age0)~='number'or type(b.day0)~='number'
or type(b.health)~='number'or type(b.bank)~='number'then return end
for z,c in ipairs(q.towns)do
if c.id~=z or type(c.cells)~='table'or type(c.plots)~='table'then return end
end
for C,bs in ipairs(q.roads)do
if not q.towns[bs[1]]or not q.towns[bs[2]]then return end
end
for C,pR in ipairs(q.diary or{})do if type(pR)~='table'then return end end
a.fire('decode',q)return q,eY
end
function a.saved()if not(ctx and ctx.storage)then return end
if jR then return lU(jR)end
local i=su()if ov(i)then return i end
end
local function uF()
local b=a.st.hero
hu={name=b.name,n=b.n,s=b.s,sex=b.sex,age=a.Hero.age(),year=a.year()}local hU=a.dump(hu)if lU(nC)~=hU and not a.writeFile(nC,hU)then
pcall(ctx.storage.remove,ctx.storage,nC)if a.Log then a.Log.err('save','header write failed')end
end
end
function a.saveTitle()if not(ctx and ctx.storage)then return end
if hu==nil then
local n=lU(nC)local ac,b=pcall(a.parse,n or'')if ac and type(b)=='table'and type(b.age)=='number'and type(b.year)=='number'then hu=b
elseif n and n:sub(1,1)~='{'then hu=n
else hu=a.saved()and''or false end
end
if not hu then return end
if type(hu)=='table'then
local ac,ah=pcall(a.Hero.name,hu)return ac and type(ah)=='string'and ah..', '..hu.age..' · '..hu.year or''end
local dt,dx=hu:match('^([^\n]*)\n?(.*)$')
return not a.ru and dx~=''and dx or dt
end
function a.prepareSave()if jR or not(ctx and ctx.storage)then return end
local i,x,e,t=su()if ov(i)then
local ac,q=pcall(sB,i)if not ac and tostring(q):find('memory',1,true)then error(q,0)end
jR=ac and q and x or t
elseif e then jR=t end
end
local function wy(eY)a.prepareSave()local j_=jR==mc and kp or mc
local k=oG+1
local hU='S1'..eY..'\n!'..wt(eY,k)..'\n#'..k
if not a.writeFile(j_,hU)then return false end
oG,jR=k,j_
return true
end
local function Fx()a.fire('beforeSave')a.st.build=a.ver
local eY=a.dump(a.st)a.collect()return wy(eY)end
local function wZ(b8)a.saveError=true
a.note(a.L('Не удалось сохранить игру. Проверьте свободное место и повторите.','Save failed. Check free space and try again.'))
if a.Log then a.Log.err('save',b8 or'write failed')end
return false
end
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local ac,gI=pcall(Fx)if not ac or not gI then return wZ(gI)end
a.saveError=nil
uF()a.fire('saved')if a.Log then a.Log.keep()end
return true
end
function a.readFile(ah)if not(ctx and ctx.storage)then return end
local ar,pp,zw
for C,x in ipairs({ah,ah..'b'})do
local n=lU(x)if n then
local f=tonumber(n:match('\n#(%d+)$'))or 0
local ea,c=pcall(a.parse,(n:gsub('\n#%d+$','')))if ea and type(c)=='table'and(not pp or f>pp)then ar,pp,zw=c,f,x end
end
end
return ar,pp,zw
end
function a.keepFile(ah,eY)if not(ctx and ctx.storage)then return false end
local C,k,x=a.readFile(ah)
local ac=a.writeFile(x==ah..'b'and ah or ah..'b',eY..'\n#'..((k or 0)+1))if not ac and a.Log then a.Log.err('save',ah..' write failed')end
return ac
end
local function xA(q)a.fire('load',q)if q.build~=a.ver then q.news={}end
a.W.size(q.sz)a.st,a.W.own,a.W.graph,a.Town.cache=q,nil,nil,{}
a.W.riv,a.W.nets=nil,nil
if a.Map then a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
if a.TownArt then a.TownArt.forget()end
a.W.reach(-1)a.saveError,a.recovered=nil,nil
return true
end
function a.restore(n)if not(ctx and ctx.storage)then return false end
local ac,q,eY=pcall(sB,n)if not ac or not q then return false end
if not wy(eY)then return wZ()end
xA(q)uF()return true
end
function a.load()if not(ctx and ctx.storage)then return false end
local i,x,e,t=su()for j=1,2 do
if i then
local ac,q=pcall(sB,i)
if ac and q then
jR=x
xA(q)uF()if j==2 then
a.recovered=a.L('Загружена резервная копия.','Loaded the backup save.')a.note(a.recovered)end
return true
end
if a.Log then a.Log.err('load','invalid '..x)end
end
i,x=e,t
end
return false
end
function a.forget()
if ctx and ctx.storage then
for C,ah in ipairs({kp,mc,nC})do pcall(ctx.storage.remove,ctx.storage,ah)end
end
oG,jR,hu=nil,nil,false
a.fire('forgot')end
end

end}
