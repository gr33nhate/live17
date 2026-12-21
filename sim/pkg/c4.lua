return{function()
do
local a=Sim
local d,s,E,w,J,af,T,am,_=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local as=s.screens
local V,N,L=a.clamp,math.max,math.min
local cL={}a.Press=cL
local Q=a.Story and a.Story.RATE or 40
local function G(x)return x and d(x[1],x[2])or''end
local function cn(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
local function dm()local q=a.st
local aU=q.press
if not aU then
aU={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=aU
end
return aU
end
local function eG(k)local aU=dm()aU.rng=(aU.rng*16807+11)%100003
return 1+aU.rng//7%k
end
local u_=200
local i2=a.data(278,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function l5(f)return i2:get(f)end
local AV='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function sV(at,h)if not h then return at end
return(at:gsub('{(%a)}',function(o)
local x=h[o]if not x then return nil end
local D={}for j,g in ipairs(x)do D[j]=a.T(g)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local jv,lO,lJ={},nil,nil
local function sY()local q=a.st
if lO~=q then jv,lO={},q end
if not q or#jv==0 then return end
local R=jv
jv={}local v=q.diary
if not v then v={};q.diary=v end
local bQ,ju={},{}for j,g in ipairs(R)do bQ[j]=sV(a.newsText(g[1]),g[1].x)end
local cf=a.ru
for j,g in ipairs(R)do
local ds,dw=cf and bQ[j]or g[1],cf and g[1]or bQ[j]local cK,wS=g[2],nil
if not cK then
cK=g[1][2]~=0 and'town'or'life'for ig,fB,Ey in AV:gmatch('(%a+)=([^=;]+)=?(1?);')do
if bQ[j]:find(fB,1,true)then cK,wS=ig,Ey~=''and 1 or nil;break end
end
end
v[#v+1]={g[1][1],cK,ds,dw,wS}end
if#v>u_ then
local F,zQ,gH={},#v//3,#v-u_+20
for j=1,zQ do if v[j][5]then gH=gH-1 end end
for j=1,#v do
if j<=zQ and v[j][5]then
elseif gH>0 then gH=gH-1
else F[#F+1]=v[j]end
end
q.diary=F
end
end
function cL.line(u,ds)local f=ds and 3 or 4
local x=u[f]if type(x)=='table'then
local ac,n=false,nil
local bo=(a.ru and true or false)==(ds and true or false)if bo or a.bankMode=='line'then
local cf=a.ru
a.ru=ds
ac,n=pcall(function()return sV(a.newsText(x),x.x)end)a.ru=cf
end
x=ac and n or u[7-f]end
return type(x)=='string'and x or''end
a.on('load',function(q)
if q.build==a.ver then return end
for C,u in ipairs(q.diary or{})do
if type(u[3])=='table'then u[3]=type(u[4])=='string'and u[4]or''end
if type(u[4])=='table'then u[4]=u[3]end
end
end)a.on('begin',function()if lO~=a.st then jv,lO,lJ={},nil,nil end end)
a.on('load',function()jv,lO,lJ={},nil,nil end)a.on('beforeSave',sY)local EC=a.news
function a.news(bB,aN,...)local q=a.st
if not q then lJ=nil;return end
local k=q.news
local av=k and k[1]EC(bB,aN,...)local u=q.news and q.news[1]
if u and u~=av and q.hero then
if lO~=q then jv,lO={},q end
jv[#jv+1]={u,lJ or false}if#jv>=40 then pcall(sY)end
end
lJ=nil
end
function cL.note(cK,bB,aN,...)lJ=cK
a.news(bB,aN,...)end
local function cD(cK,aN,Gi,a3,h)
local w6,eD={},{}for j,g in ipairs(Gi)do eD[j]=g;w6[j]='{'..j..'}'end
local n=table.concat(w6,' ')if a3 and#a3>0 then
local F={}for C,g in ipairs(a3)do
if type(g)~='table'then F[#F+1]=g
elseif#eD<9 then eD[#eD+1]=g[1];F[#F+1]='{'..#eD..'}'..g[2]end
end
n=n..' ('..table.concat(F,', ')..')'end
local av=a.st.news[1]lJ=cK
a.news({n,n},aN,table.unpack(eD))local u=a.st.news[1]if h and u and u~=av then u.x=h end
local ij={}for j,i in ipairs(eD)do ij[j]=a.T(i)end
return sV(a.F(n,table.unpack(ij)),h)
end
cL.tell=cD
local function s2(z)local ar
for C,g in ipairs(a.st.hero.pp)do if g.town==z and(not ar or g.rel>ar.rel)then ar=g end end
return ar
end
local function r3(an,c,a3)if not an then return a3 or{}end
local b=a.st.hero
a3=a.Self.apply(an,{as={satiety='food',craft='_',town='_'},town=c,parts=a3,who=an.trust and s2(c.id)or nil,pay='luck'})
if an.craft and b.skill<40 then b.skill=b.skill+1;a3[#a3+1]={l5('name').skill,' +1'}end
if an.town then for C,g in ipairs(b.pp)do if g.town==c.id then g.rel=V(g.rel+an.town,0,100)end end end
return a3
end
local function mV(f)local er=a.W.NATIONS;return er[(f+a.st.seed)%#er+1]end
local function qv()local b=a.st.hero;return a.W.natOf(a.st.towns[b and b.town or 1])end
local function rI(k,aQ)local f_=a.st.nn or 1
if f_<2 then return l5('far')[k%4+1]end
local f=k%(f_-1)+1
if f>=(aQ or qv())then f=f+1 end
return mV(f)end
local function W()return a.st.hero end
local function xF(z)local B=W().job;return B and B.town==z and B or nil end
local function wZ(b)b.ill={sev=1,days=0,len=4+eG(4)}end
local iX=a.data(283,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")cL.KINDS=iX
cL.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local Ao={'grid','motors','air','television','research','influx','revolt','panic'}function cL.wave(M)local u=a.Echo.era()if M=='grid'then return a.year()>=1880 and u.i<=3 end
if M=='motors'then return a.year()>=1900 and u.i<=4 end
if M=='air'then return u.i>=2 and u.i<=5 end
if M=='television'then return a.year()>=1950 end
return true
end
local AS={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local rF={epidemic=10,flood=4}local BH={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local AT={harvest={150,125},war={125,125}}local u6={influx=4,crisis=3,war=4}local function jk(a_,z)if a_.town~=0 then return a_.town==z end
local c=a.st.towns[z]return not a_.nat or not c or a.W.natOf(c)==a_.nat
end
local function jb()local aU=a.st and a.st.press;return aU and aU.ev end
function cL.active(M,z)local O=jb()if not O then return end
for C,a_ in ipairs(O)do if a_.k==M and jk(a_,z)then return a_ end end
end
local function As(a_)return a_.town==0 and mV(a_.nat or qv())or w.pair(a.st.towns[a_.town])end
function cL.spawn(M,z)local aU,f,b=dm(),iX:get(M),W()local a_={k=M,town=f.land and 0 or z,at=z,left=f.weeks,nat=f.land and a.W.natOf(a.st.towns[z])or nil}
aU.ev[#aU.ev+1]=a_
if f.o[1].sk or M=='influx'then
aU.waves=aU.waves or{}aU.waves[M]=a.st.day+(M=='revolt'and 3360 or 672)end
if M=='war'then aU.war=a.st.day end
cL.note('event',{'{1} · {2}.','{1} · {2}.'},0,f.t,As(a_))if b and not b.dead and jk(a_,b.town)then
a.Bio.event(M)local Cv=M=='fair'or M=='building'or M=='harvest'if Cv then
aU.shown=aU.shown or{}if am.waiting()>0 or b.jail or b.army or(aU.shown[M]or 0)>a.st.day then return a_ end
aU.shown[M]=a.st.day+(a.st.detail==1 and 672 or a.st.detail==3 and 56 or 196)
end
am.push('wev'..#f.o,{k=M,town=f.land and b.town or z})end
return a_
end
local function ym(D,b,c)local o=D.fx and D.fx.cash
if D.sp=='site'then
if b.did.site==a.st.day then return d(-468)end
if c.gov<o*Q then return d(-1667)end
o=nil
end
if D.need and b.energy<D.need then return d(-1668)end
if o and o<0 and b.cash<-o*Q then return d(-226)end
end
local function yn(D,b,c,a_)local fA=D.sp
r3(D.fx,c)if D.sk then
local o={s={D.s,8},sk=D.sk,g=D.g,dom='work',d=12}
local l,k,a3=a.Check.roll(o,'wave'..D.sk..c.id)a.Check.learn(D.sk,3,'teacher')a.Rep.add(D.g,l>=0 and 6 or-2,true)if l>=0 then
a.Self.fame(c.id,3)if D.g=='gov'then a.Rep.add('workers',-3,true)elseif D.g=='workers'then a.Rep.add('biz',-2,true)end
if l==0 then a.Mind.change(b,5)end
else a.Mind.change(b,8)end
return a.Check.say(l,k,a3)elseif fA=='drivers'then a.Rep.add('workers',5,true);a.Rep.add('biz',-3,true)elseif fA=='welcome'then
local g=a.Memory.meet(c,20+eG(30))a.Self.mark('kind')if g then a.Memory.remember(g,'help');g.rel=35;return a.People.name(g)end
end
if D.guard and a_ then a_.guard=true end
if D.ill then
if not b.ill and eG(100)<=D.ill then wZ(b);return G(D.bad)end
return G(D.out)end
if fA=='site'then b.did.site=a.st.day
elseif fA=='flood'then if a_ then a_.left=N(1,a_.left-3)end
elseif fA=='strike'then
local B=xF(c.id)
if not B then return end
B.due,B.out=0,a.st.day+7
if eG(100)<=60 and(B.plus or 0)<9*Q then
B.plus=(B.plus or 0)+3*Q
return cn(d(-1669))end
return d(-1670)
elseif fA=='wait'or fA=='vol'then
if E.age()>50 then return fA=='vol'and d(-1671)or nil end
if am.defs.draft then am.push('draft',{});return end
if fA=='vol'then return d(-1672)end
end
end
do
local function gg(i,k)local f=iX:get(i.k);return f and f.o[k]or{}end
local function aN(i)return a.st.towns[i.town]or E.town()end
local ir={}for k=1,3 do
ir[k]={function(i)return cn(G(gg(i,k)[1]))end,function(i)return yn(gg(i,k),W(),aN(i),cL.active(i.k,i.town))end,
can=function(i)return ym(gg(i,k),W(),aN(i))end}end
local function bP(i)local f,c=iX:get(i.k),a.st.towns[i.town];return G(f.t)..' · '..(f.land and G(mV(a.W.natOf(c or E.town())))or c and w.name(c)or'?')end
local function at(i)local f,c=iX:get(i.k),a.st.towns[i.town];return(G(f.x):gsub('{c}',c and w.name(c)or'?'))..'\n\n'..G(f.e)end
for k=1,3 do
local D={}for p=1,k do D[p]=ir[p]end
am.def('wev'..k,{t=bP,x=at,o=D})end
end
local function Fs()local q,aU,b=a.st,dm(),W()local z=b.town
if eG(100)<=30 then z=eG(#q.towns)end
local c=q.towns[z]local d_={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local M=Ao[a.hash(q.seed,q.day,112)%#Ao+1]if cL.wave(M)and(not aU.waves or(aU.waves[M]or 0)<=q.day)then d_[#d_+1]=M;d_[#d_+1]=M end
end
if xF(z)and w.pop(c)>=150 then d_[#d_+1]='strike'end
if J.around(c,'w')>0 then d_[#d_+1]='flood'end
if eG(12)==1 and q.day>=3*336 and not(aU.war and q.day-aU.war<15*336)then d_={'war'}end
if#d_>1 and eG(4)==1 then d_[#d_+1]='crisis';d_[#d_+1]='boom'end
for C=1,4 do
local M=d_[eG(#d_)]
local lo=M==aU.last
for C,a_ in ipairs(aU.ev)do if jk(a_,z)and(a_.k==M or iX:get(M).land and iX:get(a_.k).land)then lo=true end end
if not lo then aU.last=M;cL.spawn(M,z);return end
end
end
local function dz(R,z,mz)local O,x=jb(),100
if not O or not O[1]then return x end
for C,a_ in ipairs(O)do
local A=R[a_.k]if A and jk(a_,z)then x=x*(mz and A[mz]or A)//100 end
end
return x
end
for C,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=T.by[z]local aI=i and i.cost
if i and(type(aI)=='number'and aI>0 or type(aI)=='function')then
local mz=z=='buy_food'and 1 or 2
i.cost=function(c,j)local x=type(aI)=='function'and aI(c,j)or aI
if not jb()or not a.st.press.ev[1]then return x end
if z~='clothes'then x=x*dz(AT,c.id,mz)//100 end
if cL.active('fair',c.id)then x=x*85//100 end
return x
end
end
end
local EH=w.wage
function w.wage(c,aI)local x=EH(c,aI)local O=jb()if O and O[1]then x=x*dz(BH,c.id)//100 end
return x
end
local EI=w.yield
function w.yield(c,j)local m=EI(c,j)if m>0 and jb()and jb()[1]then
local f=w.at(c,j)if f and f.cap>0 and cL.active('influx',c.id)then m=m*11//10
elseif f and f.cap==0 then
if cL.active('panic',c.id)or cL.active('crisis',c.id)or cL.active('revolt',c.id)then m=m*4//5 end
if cL.active('air',c.id)or cL.active('television',c.id)or af.retail(f)and cL.active('motors',c.id)then m=m*11//10 end
end
end
if m>0 and jb()and cL.active('fair',c.id)then
local f=w.at(c,j)if f and f.cap==0 then m=m*13//10 end
end
return m
end
local EG=E.vacancies
function E.vacancies(c)local F=EG(c)local O=jb()if O and O[1]then
local o=w.scan(c)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local lK
for C,a_ in ipairs(O)do if u6[a_.k]and jk(a_,c.id)then lK=L(lK or 9,u6[a_.k])end end
if lK then for k=#F,1,-1 do if k%lK==0 then table.remove(F,k)end end end
end
end
return F
end
if T.by.apply then
local qs=T.by.apply.test
T.by.apply.test=function(b,c,j,h)
if jb()and cL.active('strike',c.id)then return d(-1673)end
return qs and qs(b,c,j,h)end
end
local function GP()
local q,aU,b=a.st,dm(),W()for k=#aU.ev,1,-1 do
local a_=aU.ev[k]a_.left=a_.left-1
local a0,au,E1=(AS[a_.k]or''):match('(%a+) (%a+) (%d)')if a0 then
for z=a_.town==0 and 1 or a_.town,a_.town==0 and#q.towns or a_.town do
local c=q.towns[z]local K=jk(a_,z)and(a0=='world'and c[au]or c[a0])//1000*tonumber(E1)or 0
if K>0 then a.pay(a0=='world'and'world'or{z,a0},au=='world'and'world'or{z,au},K,'event')end
end
end
if a_.left<=0 then
table.remove(aU.ev,k)if jk(a_,b.town)then cL.note('event',{'0QA','0QA'},0,iX:get(a_.k).t)end
end
end
local eU=aU.plan
if eU and q.day>=eU.day then
aU.plan=nil
local ja
for C,a_ in ipairs(aU.ev)do if a_.k==eU.k and jk(a_,eU.town)then ja=true end end
if not ja and q.towns[eU.town]then cL.spawn(eU.k,eU.town)end
elseif q.day>=aU.next then
aU.next=q.day+18+eG(24)
Fs()end
end
local dL=a.data(300,39,39,nil)local rB=a.data(339,44,44,nil)local mp='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local function Az(m)m=tostring(m);for j=1,#mp//4 do if mp:sub(j*4-3,j*4)==m then return j end end end
local rG=6
local function ok(k)return a.cap(G(l5('months')[(k-1)%12+1]))..' '..(k-1)//12 end
local function mU(Y)return(a.st.y0+Y//336)*12+Y%336//28+1 end
local function yv(c)return G(l5('papers')[a.hash(a.st.seed,c.id,13)%6+1])end
local BC=a.data(383,52,52,nil)local vo,u5={0,0,18,32},{18,0,14,20}local Bv={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local nv=a.data(435,8,8,nil)local AK={'0TQ','0TQ'}local function sw(c)local v=a.st.day
local k=mU(v)if w.has(c,'ads')then return k end
if w.has(c,'mail')then return v%28>=(w.pop(c)<150 and 4 or 1)and k or k-1 end
end
local function xC(k)for C,ex in ipairs(dm().iss)do if ex.n==k then return ex end end end
local function x5(c)if a.Civic and a.Civic.mayor then return a.Civic.mayor(c)end
local l=a.hash(a.st.seed,c.id,77)return _.name({f=false,n=l%12+1,s=l//12%16+1})end
local function bE(ig,k,b7,F)local ac,de={},vo[ig]local m=(k-1)//12
for j=1,u5[ig]do
local eg=Bv[de+j]if not eg or m>=eg//10000 and m<=eg%10000 then ac[#ac+1]=j end
end
local ce,tO=a.st.seed,#a.st.towns
for B=1,b7 do
local j=ac[(a.hash(ce,ig*91,17)%#ac+k*3+B)%#ac+1]local i=a.hash(ce,k*11+ig*5+B,3)%tO+1
local e=a.hash(ce,k*13+ig*7+B,9)%tO+1
if e==i then e=e%tO+1 end
F[#F+1]={ig,'T',j,i,e,2+a.hash(ce,k*5+B,ig)%8}
end
end
local function pD(k,c)local q,aU,b=a.st,dm(),W()local i={}local e_=0
for C,a_ in ipairs(aU.ev)do
if e_<2 then i[#i+1]={1,'E',a_.k,a_.town,a_.left,a_.nat};e_=e_+1 end
end
local eU=aU.plan
if eU and eU.day>q.day and e_<2 then i[#i+1]={1,'F',eU.k,eU.town};e_=e_+1 end
local AA=Az((k-1)//12)if AA and e_<3 then i[#i+1]={1,'Y',AA};e_=e_+1 end
bE(1,k,3-e_,i)local y=b.fame and b.fame[c.id]or 0
if y>=40 then i[#i+1]={3,'H',c.id,y}else
local o=w.scan(c)local r,C,B=w.labour(c)i[#i+1]={3,'M',c.id,V(58-(o.shut*2+o.ruins*3)*40//N(1,#c.plots)+(c.gov>0 and 6 or-10)+(B>=r and 6 or-6),15,88)}
end
bE(3,k,2,i)bE(4,k,2,i)if k%4==0 then i[#i+1]={4,'G',a.hash(q.seed,k,5)%4+1,0,0}else i[#i+1]={4,'K',(k*17+q.seed%1000)%rB.n+1}end
return i
end
local function BQ(i,c)local q=a.st
local fs
for C,u in ipairs(E.leads(c,5))do
local p,ar=q.towns[u.id],u.best
i[#i+1]={2,'J',u.id,w.kindOf(p.plots[ar.plot]),ar.tier,a.Work.weekPay(q.hero,{town=p.id,plot=ar.plot,tier=ar.tier}),u.n,0,u.mins,ar.plot}end
for C,l in ipairs(J.roadsOf(c.id))do
local z=l[1]==c.id and l[2]or l[1]local p=q.towns[z]local r,C,B=w.labour(p)
if not fs and r-B>r//10 then fs=z end
end
if fs then i[#i+1]={2,'D',fs}end
local z8,ae=J.nearest(c.id,'study3')if z8 and not w.has(c,'study3')then i[#i+1]={2,'U',z8,ae.mins}end
for C,u in ipairs(i)do
if u[2]=='G'then
local cc,k4,fE=1,1,0
for z,p in ipairs(q.towns)do
local g=w.pop(p)fE=fE+g
if g>w.pop(q.towns[cc])then cc=z end
if g<w.pop(q.towns[k4])then k4=z end
end
if u[3]==1 then u[4],u[5]=cc,w.pop(q.towns[cc])elseif u[3]==2 then u[4],u[5]=k4,w.pop(q.towns[k4])elseif u[3]==3 then u[5]=fE end
end
end
end
for z,cK in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=cK,mins=10,cost=Q,tire=0,from=0,to=a.DAY+1,name=cK=='ads'and{'0TR','0TR'}or{'0TS','0TS'},
test=function(b,c)local k=sw(c)if not k then return d(-1885)end
if xC(k)then
if k<mU(a.st.day)then return d(-1886)end
return d(-1887)
end
end,run=function(b,c)local aU,k=dm(),sw(c)local ex={n=k,a=pD(k,c),ad=(a.hash(a.st.seed,7,3)%nv.n+k)%nv.n+1,c=c.id}BQ(ex.a,c)for C,l in ipairs(a.st.reports or{})do
if mU(l.day)+1==k then table.insert(ex.a,1,{1,'local',l})end
end
aU.iss[#aU.iss+1]=ex
table.sort(aU.iss,function(h,m)return h.n<m.n end)while#aU.iss>rG do table.remove(aU.iss,1)end
cL.view=k
b.paper=a.st.day//7
return d(-1888)
end}T.list[#T.list+1]=i;T.by[z]=i
end
local function jU(u)local q=a.st
local function hz(z)local c=q.towns[z or 0];return c and w.name(c)or'?'end
local M=u[2]if M=='local'then
local l=u[3]return a.Legacy.article(l)elseif M=='T'then
local ex=u[3]<=u5[u[1]]and BC:get(vo[u[1]]+u[3])
if not ex then return'?',''end
local q7,zN=q.towns[u[4]],q.towns[u[5]]local fZ,bV=q7 and a.W.natOf(q7)or qv(),zN and a.W.natOf(zN)local oz={a=hz(u[4]),b=hz(u[5]),m=q7 and x5(q7)or'?',n=tostring(u[6]),l=G(mV(fZ)),k=G(bV and bV~=fZ and(a.st.nn or 1)>1 and mV(bV)or rI(u[4]+u[6],fZ))}
return(G(ex[1]):gsub('{(%a)}',oz)),(G(ex[2]):gsub('{(%a)}',oz))elseif M=='E'or M=='F'then
local f=iX:get(u[3])if not f then return'?',''end
local aN=(u[4]or 0)>0 and u[4]or nil
local c0=aN and hz(aN)or G(mV(u[6]or qv()))if M=='E'then return G(f.t)..' · '..c0,G(f.e)..a.F(d(-1889),u[5]),aN end
return d(-1890)..G(f.t)..' · '..c0,d(-1891)..G(f.e),aN
elseif M=='Y'then
local m=dL:get(u[3])return d(-1892),m and G(m[2])or''
elseif M=='J'then
local f=af.list[u[4]]local bP=u[10]and f and a.Work.postName(f.id,u[10],u[5],a.year())or a.T(af.tier[u[5]].name)return hz(u[3])..' · '..a.money(u[6])..d(-818),(u[9]and a.F(d(-1893),f and a.T(f.name)or'?',bP,u[7],a.span(u[9]))
or a.F(d(-1894),f and a.T(f.name)or'?',bP,u[7],u[8])),u[3]elseif M=='D'then
return hz(u[3])..d(-1895),d(-1896)
elseif M=='U'then
return d(-1897),a.F(d(-1898),hz(u[3]),a.span(u[4])),u[3]elseif M=='M'then
local c=q.towns[u[3]]local n=u[4]
return d(-1899)..(c and x5(c)or'?'),hz(u[3])..d(-1900)..V((n+5)//10,1,9)..d(-1901)..(n>=60 and d(-1902)or n>=45 and d(-1903)or d(-1904))
elseif M=='H'then
return d(-1905),E.name()..d(-1906)..hz(u[3])..d(-1907)
elseif M=='K'then
return d(-1908),G(rB:get(u[3])or rB:get(1))elseif M=='G'then
local p=u[3]local n
if p==1 and u[4]>0 then n=a.F(d(-1909),hz(u[4]),u[5])
elseif p==2 and u[4]>0 then n=a.F(d(-1910),hz(u[4]),u[5])elseif p==3 and u[5]>0 then n=a.F(d(-1911),u[5])
else n=d(-1912)end
return d(-1908),n
end
return'?',''end
local u7=a.data(443,72,72,nil)local o7='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'cL.DAILY,cL.ADS=u7,nv
local ff={'0EN','0EN'}local function DT(b,c,c0,aU)local n={tire=not(b.ill and b.ill.sev>=2)}for k=1,6 do if b.cash>=k*Q then n['c'..k]=true end end
if b.jail or b.prison then n.prison=true;return n end
local A=a.month()n[(A==12 or A<=2)and'winter'or A<=5 and'spring'or A<=8 and'summer'or'autumn']=true
if aU.town and aU.town~=c.id then n.road=true;return n end
n.town=true
local m,bF=a.year(),w.pop(c)if m>=1975 or m>=1955 and w.count(c,'block')>0 then n.modern=true elseif bF<1500 and m<1985 then n.old=true end
if m>=1958 and(n.modern or m>=1975)then n.tv=true end
if m>=1996 then n.net=true end
n[bF>=1500 and'city'or'small']=true
if b.job and b.job.town==c.id and a.weekday()<=5 then n.job=true end
if c0=='home'then n.home=true elseif c0=='street'then n.street=true end
local y=s2(c.id)
if y and y.rel>=35 then n.friend=true end
if b.ill then n.ill=true end
for j=1,#c.plots do
local g=c.plots[j]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then n.firm=true;break end
end
if b.mayor==c.id then n.mayor=true end
if b.cash<5*Q then n.poor=true elseif b.cash>=400*Q then n.rich=true end
return n
end
function cL.happen(c0,De)local aU,b,c=dm(),W(),E.town()local e5=DT(b,c,c0,aU)local j=De
if not j then
local cM,f={},0
for bK in o7:gmatch('([^;]*);')do
f=f+1
local ac,aQ=true,false
for r in bK:gmatch('%w+')do
if not e5[r]then ac=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aQ=true end
end
for C,l in ipairs(aU.recent)do if l==f then ac=false end end
if ac then
cM[#cM+1]=f
if aQ then cM[#cM+1]=f end
end
end
if#cM==0 then return end
j=cM[eG(#cM)]end
local v=u7:get(j)if not v then return end
aU.recent[#aU.recent+1]=j
if#aU.recent>16 then table.remove(aU.recent,1)end
local y,B=s2(c.id),b.job
local xE=B and w.at(a.st.towns[B.town],B.plot)local h={c={w.pair(c)},f=y and{_.pairs(y)}or{{'0V1','0V1'}},w={xE and xE.name or ff}}
return cD('case',b.town,{v[2]},r3(v[3],c),h)end
local function jt(c0)local q,b=a.st,W()if not b or b.dead then return end
local aU=dm()local k=mU(q.day)if k~=aU.mon then
aU.mon=k
if not aU.plan and eG(2)==1 then
local j4={'fair','building','fair','flood','epidemic'}
local z=eG(3)>1 and b.town or eG(#q.towns)local M=j4[eG(#j4)]if M=='flood'and J.around(q.towns[z],'w')==0 then M='fair'end
aU.plan={k=M,town=z,day=q.day+12+eG(14)}end
end
local m=a.year()if not aU.y then aU.y=m
elseif aU.y~=m and a.month()>=3 then
aU.y=m
local j=Az(m)if j then cL.note('world',dL:get(j)[2],0)end
end
if aU.ev[1]and not b.ill then
local aX=0
for C,a_ in ipairs(aU.ev)do
if rF[a_.k]and jk(a_,b.town)then aX=aX+(a_.guard and rF[a_.k]//2 or rF[a_.k])end
end
if aX>0 then
if b.food<30 then aX=aX*2 end
if b.clean<20 then aX=aX*2 end
aX=aX*(8-E.q(6))//8
if eG(1000)<=aX then
wZ(b)cL.note('body',{'0V2','0V2'},b.town)
end
end
end
local B=b.job
if B and B.out then if q.day<B.out then B.due=0 else B.out=nil end end
aU.gap=aU.gap-1
if aU.gap<=0 and eG(4)==1 then aU.gap=3;cL.happen(c0)end
aU.town=b.town
end
a.on('night',jt)a.on('week',function()local b=a.st and W()if not b or b.dead then return end
GP()local kR=dm().iss
if kR[1]and kR[#kR].n>=mU(a.st.day)-1 then b.paper=a.st.day//7 end
end)if T.by.paper then
for k=#T.list,1,-1 do if T.list[k].id=='paper'then table.remove(T.list,k)end end
T.by.paper=nil
end
local zJ=s.tabs
local function dV(n)
local cH=s.wrap(n,20,446)return{'img',#cH*26+2,function(t,h,m)for j,O in ipairs(cH)do s.bold(h,m+(j-1)*26,O,20)end end}end
local function ih()return{'img',14,function(t,h,m,r)t:line(h-2,m+6,h+r+2,m+6)end}end
local oe,tk=1,nil
s.journalTabs=s.journalTabs or{}
local function Co(e)local v=a.st.diary or{}if#v==0 then e[#e+1]={'t',d(-1987)};return end
local j5,ad={},1
for j=#v,1,-1 do
local A=v[j][1]//28
if j5[#j5]~=A then j5[#j5+1]=A;if A==tk then ad=#j5 end end
end
local A=j5[ad]e[#e+1]={'img',46,function(t,h,m,r)if j5[ad+1]then
t:rect(h,m,64,38);s.chevron(h+32,m+19,true)s.hit(h,m,64,38,function()tk=j5[ad+1];s.page=1 end)end
s.mid(h,r,m+6,ok(mU(A*28)),22,true)if ad>1 then
t:rect(h+r-64,m,64,38);s.chevron(h+r-32,m+19)
s.hit(h+r-64,m,64,38,function()tk=j5[ad-1];s.page=1 end)end
end}local ig=l5('rub')for j=#v,1,-1 do
local u=v[j]if u[1]//28==A then
local Y=u[1]local GT=string.format('%d.%02d.%d',Y%28+1,Y%336//28+1,a.st.y0+Y//336)..' · '..G(ig[u[2]]or ig.life)
local cH=s.wrap(cL.line(u,a.ru),20,446)local f0=24+#cH*26
e[#e+1]={'img',f0+12,function(t,h,m,r)s.text(h,m,GT,16)for f,O in ipairs(cH)do s.text(h,m+22+(f-1)*26,O,20)end
t:line(h-2,m+f0+5,h+r+2,m+f0+5)end}elseif u[1]//28<A then break end
end
end
local function tV(e)local kR=dm().iss
if#kR==0 then e[#e+1]={'t',d(-1988)}end
for j=#kR,1,-1 do
local k=kR[j].n
e[#e+1]={'b',ok(k),function()cL.view=k;s.go('press')end}e[#e+1]={'s',(jU(kR[j].a[1]))}e[#e+1]={'gap',6}end
e[#e+1]={'b',d(-1989),function()cL.view=nil;s.go('press')end}end
as.journal=function()
sY()local cY,il={d(-1990),d(-1991)},{Co,tV}for C,u in ipairs(s.journalTabs)do cY[#cY+1]=a.T(u[1]);il[#il+1]=u[2]end
if oe>#il then oe=1 end
local e={{'h',d(-771)},zJ(cY,oe,function(v)oe=v end)}
il[oe](e)return e
end
as.events=function()local aU,b,c=dm(),W(),E.town()local e={{'h',d(-1992)}}for C,a_ in ipairs(aU.ev)do
local f=iX:get(a_.k)local bo=jk(a_,c.id)e[#e+1]=dV(G(f.t)..' · '..G(As(a_)))e[#e+1]={'t',G(f.e)}
e[#e+1]={'s',a.F(d(-1993),a_.left)..(bo and''or' '..d(-1994))}if a_.k=='building'and bo then
e[#e+1]={'b',cn(G(f.o[1][1])),function()yn(f.o[1],b,c);a.note(d(-1995));a.save()end,nil,ym(f.o[1],b,c)}
elseif not bo and a_.town>0 then
e[#e+1]={'b',d(-1996),function()s.go('trip',a_.town)end}end
e[#e+1]=ih()end
if#aU.ev==0 then e[#e+1]={'t',d(-1997)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V8','0V8'},'events',function()local O=jb();return O and O[1]~=nil end}
local lQ=1
local fg={}a.on('begin',function()fg={}end);a.on('load',function()fg={}end)as.press=function()local q,aU,b,c=a.st,dm(),W(),E.town()local k=sw(c)local ex=xC(cL.view or k or 0)if not ex then
cL.view=nil
local e={{'h',yv(c)},{'s',d(-1998)}}
if k then
if fg.n~=k or fg.t~=c.id or fg.st~=q or fg.ru~=a.ru then fg={n=k,t=c.id,st=q,ru=a.ru,s=(jU(pD(k,c)[1]))}end
e[#e+1]=dV(ok(k))e[#e+1]={'t',d(-1999)..'«'..fg.s..'».'}e[#e+1]={'t',d(-2000)}
local i=T.by[w.has(c,'ads')and'issue'or'issue2']e[#e+1]={'b',cn(d(-2001)),function()T.run(i)if b.dead then a.forget();s.home('dead')else lQ=1;a.save()end
end,a.span(i.mins),T.can(i)}else
e[#e+1]={'t',d(-2002)}
end
if#aU.iss>0 then
e[#e+1]={'b',d(-2003),function()cL.view=aU.iss[#aU.iss].n;lQ=1 end}end
return e
end
local e={{'h',yv(q.towns[ex.c]or c)..' · '..ok(ex.n)},zJ({d(-2004),d(-2005),d(-2006),d(-2007)},lQ,function(v)lQ=v end)}
local di
for C,u in ipairs(ex.a)do
if u[1]==lQ then
local bP,eY,dj=jU(u)di=true
e[#e+1]=dV(bP)e[#e+1]={'t',eY}if dj and dj~=c.id and q.towns[dj]then e[#e+1]={'b',d(-1996)..': '..w.name(q.towns[dj]),function()s.go('trip',dj)end}end
e[#e+1]=ih()end
end
if lQ==4 then
local fr=nv:get(ex.ad)or nv:get(1)e[#e+1]=dV(d(-1547))e[#e+1]={'t',G(fr[1])}if ex.done then e[#e+1]={'s',d(-2008)}elseif ex.n~=k or ex.c~=c.id then e[#e+1]={'s',d(-2009)}
else
e[#e+1]={'b',cn(G(fr[2])),function()q.min=q.min+fr[3]b.energy=N(0,b.energy-E.tire(fr[4]))ex.done=true
local x_=not fr[7]or eG(100)<=60
local an=x_ and fr[5]or{cash=(fr[5].cash or 0)<0 and fr[5].cash or nil}a.note(cD('ad',b.town,{fr[1],fr[6]and(x_ and fr[6]or fr[7])or AK},r3(an,c)))
a.save()end,nil,b.energy<E.tire(fr[4])+5 and d(-1668)or(fr[5].cash or 0)<0 and b.cash<-fr[5].cash*Q and d(-226)or q.min+fr[3]>a.DAY and d(-466)or nil}
end
elseif lQ==2 and not di then e[#e+1]={'t',d(-2010)}end
e[#e+1]={'gap',8}local ad=1
for j,h in ipairs(aU.iss)do if h==ex then ad=j end end
local t={'g'}local function au(A,aT)t[#t+1]={aT or ok(A),function()cL.view=A;s.page=1 end}end
if ad>1 then au(aU.iss[ad-1].n)end
if ad<#aU.iss then au(aU.iss[ad+1].n)elseif k and ex.n<k then au(k,d(-2011))end
if#t>1 then e[#e+1]=t end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V5','0V5'},'press'}s.spotMore[#s.spotMore+1]=function(e,c,j)
if not w.isOpen(c,j)then return end
local e5=w.at(c,j).tags or''if e5:find('ads',1,true)or e5:find('mail',1,true)then
e[#e+1]={'b',d(-2012),function()cL.view=nil;s.go('press')end}end
end
end
do
local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as=s.screens
local V,N,L=a.clamp,math.max,math.min
local Q=a.Story and a.Story.RATE or 40
local gt={}a.Talk=gt
local function G(x)return d(x[1],x[2])end
local function cn(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
local U={}local function jq()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(515,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local AC={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local A_={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local rT={0,18,32,46,60}local vi={work=2,town=3,gossip=4,complain=5,praise=6,life=7}function gt.tier(ic)if ic>=80 then return d(-2492)elseif ic>=55 then return d(-2493)elseif ic>=30 then return d(-2494)elseif ic>=12 then return d(-2495)end
return d(-2496)end
local function nj(g)return g.tr or a.hash(g.n or 1,g.s or 1,(g.f and 1 or 2)+(g.name and#g.name[1]or 0),29)%6+1 end
local function tG(g)local l=a.hash(a.st.seed,a.st.day,(g.n or 1)*31+(g.s or 1),77)%10+1;return l<=3 and 1 or l<=7 and 2 or l<=8 and 3 or 4 end
gt.temper,gt.moodOf=nj,tG
local function w3(g)local i=_.pairs(g);return(G(i):match('^%S+'))or''end
local function lV(g,i)i=i or{};i.pf,i.pn,i.ps,i.nm=g.f and true or false,g.n or 1,g.s or 1,g.name and g.name[2]or nil;return i end
local function d8(i)
for C,p in ipairs(a.st.hero.pp)do
if(p.f and true or false)==i.pf and(p.n or 1)==i.pn and(p.s or 1)==i.ps and(p.name and p.name[2]or nil)==i.nm then return p end
end
end
local function EV(i)return _.pairs(d8(i)or{f=i.pf,n=i.pn,s=i.ps})end
local function iJ(i)local g=d8(i);if g then return _.name(g)end;local h,m=EV(i);return G(h)..' '..G(m)end
local function bo(g)if g.town~=a.st.hero.town then return d(-728)end end
local function f4(c,R)for z in R:gmatch('%a+')do if w.count(c,z)>0 then return a.T(af.list[af.by[z]].name)end end
end
local function v_(g)local b,c=a.st.hero,a.st.towns[g.town]local r,C,B=w.labour(c)local A,bF,bg,ic,S,yb=a.month(),w.pop(c),g.age,g.rel,b.job,a.st.min
local h={h=b,t=c,m=A,winter=A==12 or A<=2,summer=A>=6 and A<=8,autumn=A>=9 and A<=11,spring=A>=3 and A<=5,
hot=A==7 or A==8,evening=yb>=720,morning=yb<300,job=S and true,idle=not S,mayor=b.mayor==c.id,ill=b.ill and true,tired=b.energy<30,rich=b.cash>=800*Q,poor=b.cash<12*Q,plant=f4(c,'plant factory mine')and true,small=bF<150,large=bF>=1500,crisis=r-B>r//10,boom=B>r,
old=bg>=50,young=bg<32,friend=ic>=55,new=ic<15,warm=ic>=30,jail=b.traits and b.traits.record,elder=E.age()>=55,modern=a.year()>=1990,past=a.year()<1960,colleague=S and S.town==g.town and S.plot==g.work}h.cold=h.winter
for C,p in ipairs(b.pp)do if p.mate then h.family=true end end
h.alone=not h.family
local y=a.st.fam
h.kids=y and type(y.kids)=='table'and#y.kids>0
for j=1,#c.plots do
local p=c.plots[j]if p&63>0 and w.ownerOf(p)==2 and af.list[p&63].jobs>0 then h.boss=true;break end
end
return h
end
local function qj(c)local x=a.Civic and a.Civic.mayor and a.Civic.mayor(c)
if type(x)=='table'then x=(x.n or x.name)and _.name(x)or G(x)end
if type(x)~='string'or x==''then x=_.name({f=false,n=a.hash(a.st.seed,c.id,5)%12+1,s=a.hash(a.st.seed,c.id,6)%16+1})end
return(x:match('%S+$'))end
local function cX(x,g)local n=type(x)=='table'and cn(G(x))or x
local b,c=a.st.hero,a.st.towns[g.town]if n:find('{o}',1,true)then
local R={}for C,p in ipairs(b.pp)do if p~=g and p.town==g.town then R[#R+1]=p end end
local D=R[1]and R[a.hash(a.st.day,#n,g.n or 1)%#R+1]U.other=D
local ah=D and w3(D)or d(-2497)
n=n:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,e)return'{o} '..(D and D.f and e or i)end):gsub('{o}',function()return ah end)end
n=n:gsub('{(%a)}',function(o)if o=='h'then return(E.name():match('^%S+'))elseif o=='n'then return _.name(g)elseif o=='c'then return w.name(c)
elseif o=='m'then return qj(c)elseif o=='r'then return g.work>0 and w.isOpen(c,g.work)and a.T(w.at(c,g.work).name)or d(-919)elseif o=='p'then return f4(c,'plant factory mine')or''elseif o=='w'then
local l=J.roadsOf(c.id)local p=l[1]and l[a.hash(a.st.day,g.s or 1,3)%#l+1]
return p and w.name(a.st.towns[p[1]==c.id and p[2]or p[1]])or d(-2498)end
end)return(n:gsub('{([^{}|]*)|([^{}|]*)}',g.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',b.sex==2 and'%2'or'%1'))end
gt.fill=cX
local function bE(d_,z,g,h,cT)
local bH=z and jq().seen
local cM,di={},{}for j,p in ipairs(d_)do
local oX=type(p[1])=='table'local o,j8=oX and p[2],oX and p[3]if not(o and not h[o])and not(j8 and j8~=cT)then
local az=false
if bH then for C,n in ipairs(bH)do if n==z*100+j then az=true;break end end end
di[#di+1]=j
if not az then cM[#cM+1]=j;if o or j8 then cM[#cM+1]=j end end
end
end
local O=#cM>0 and cM or di
if#O==0 then return''end
local j=O[bH and a.rnd(#O)or a.hash(a.st.day,g.n or 1,g.s or 1,g.rel)%#O+1]if bH then
bH[#bH+1]=z*100+j
if#bH>60 then table.remove(bH,1)end
end
local p=d_[j]return cX(type(p[1])=='table'and p[1]or p,g)end
local function BS(g,h)local b,c=h.h,h.t
local O={}if b.ill then O[#O+1]=d(-2499)end
if b.mood<40 then O[#O+1]=d(-2500)end
if b.energy<30 then O[#O+1]=d(-2501)end
if not a.Hero.works(b)then O[#O+1]=d(-2502)end
if h.m>=9 and(b.dress or 0)==0 then O[#O+1]=d(-2503)end
if not b.home then O[#O+1]=d(-2504)end
if b.cash>600*Q and not h.boss then O[#O+1]=d(-2505)end
if b.job and not b.hasRec then O[#O+1]=d(-2506)end
local bx=E.rumour(c)if not bx then local l=J.roadsOf(c.id)[1];bx=l and a.st.towns[l[1]==c.id and l[2]or l[1]]end
if bx then
local aA,hx=a.money(E.pay(bx,1)),f4(bx,'plant factory mine sawmill workshop')O[#O+1]=hx and a.F(d(-2507),w.name(bx),aA,a.lower(hx))
or a.F(d(-2508),w.name(bx),aA)end
if#O==0 then return d(-2097)end
return O[a.rnd(#O)]end
local function zO(g)return 35+(g.rel>=55 and 10 or 0)+(nj(g)==2 and 10 or 0)end
local function xf()local t=ak:get('gifts');return t[U.gift or 1]or t[1]end
local function oM(z)return function(b,c,j,g)if not g or not g.rel then return d(-2509)end
local aj=bo(g)if aj then return aj end
if z=='lesson'then
if g.work==0 or not w.isOpen(c,g.work)then return d(-739)end
if g.rel<12 then return d(-736)end
if b.learnDay==a.st.day then return d(-2510)end
if b.skill>=zO(g)then return d(-2511)end
elseif z=='present'and a.st.day-(g.giftDay or-99)<7 then return d(-2512)end
end
end
local function dl(z)return function(b,c,j,g)local Y=a.st.day
if z=='lesson'then
b.learnDay=Y
a.School.lesson(b,g)b.skill=L(zO(g),b.skill+(g.rel>=55 and 2 or 1))if g.last~=Y then g.rel=V(g.rel+5,0,100);g.last=Y end
return a.F(d(-2513),b.skill)..cX(ak:get('lesson')[Y%4+1],g)
elseif z=='present'then
local t,cT=xf(),nj(g)local ey=t[3]:find(tostring(cT),1,true)and 2 or((U.gift or 1)+cT)%5==0 and 0 or 1
local k=ey==0 and-2 or t[ey==2 and 4 or 5]g.giftDay=Y
g.rel=V(g.rel+k,0,100)if g.mate and g.love and k>0 then g.love=V(g.love+k//2,0,100)end
return cX(ak:get('gave')[ey+1],g)..' '..a.F(d(-2514),(k>0 and'+'or'')..k)end
return a.F(d(-731),_.name(g))end
end
local function aD(z,ah,c)c.id,c.cat,c.name,c.test,c.run=z,'people',ah,oM(z),dl(z)
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,a.DAY+1
T.list[#T.list+1]=c;T.by[z]=c
end
aD('chat',{'0dJ','0dJ'},{mins=30,tire=3})aD('lesson',{'0dK','0dK'},{mins=60,tire=7})aD('present',{'0dL','0dL'},{tag='goods',mins=30,cost=function()return xf()[2]*Q end})
function gt.open(g)U.p,U.ru,U.said,U.note,U.ask,U.mode,U.other=g,a.ru,nil,nil,nil,nil,nil
U.line=bE(ak:get('hello'),nil,g,v_(g))if(g.rel or 0)<40 and not g.kin then
for C,O in ipairs(ak:get('look'))do if a.Self.is(O[1])then U.said=cX(O[2],g);break end end
end
end
local function sL(an,g)local b,c=a.st.hero,a.st.towns[g.town]a.Self.apply(an,{as={satiety='food',craft='_'},why='tired',town=c,who=g,pay='gift'})if an.craft and b.skill<30 then b.skill=b.skill+1 end
end
local function E9(g,h)local bH,O=jq().seen,{}
for j=1,22 do
local o=AC[j]if not o or h[o]then
local az=false
for C,n in ipairs(bH)do az=az or n==2000+j end
if not az then O[#O+1]=j end
end
end
if#O==0 then return end
local j=O[a.rnd(#O)]bH[#bH+1]=2000+j
if#bH>60 then table.remove(bH,1)end
U.ask,U.askText=j,cX(ak:get('ask'..j)[1],g)
end
function gt.say(g,eX)local q=a.st
local c5=g.last~=q.day
local hP=g.rel
local ac,aL=T.run(T.by[c5 and'talk'or'chat'],nil,g)a.said=nil
U.said,U.note,U.ask,U.other=nil,nil,nil,nil
if not ac then U.line=aL;return false end
local bY=g.rel-hP
g.rel=hP
local cT,jp=nj(g),tG(g)local ey=A_[eX]:byte(cT)-48
if g.topic==eX and ey>0 then ey=ey-1 end
g.topic=eX
if eX=='complain'and jp==4 then ey=3 elseif jp==4 and ey>1 then ey=ey-1 elseif jp==1 and ey==1 then ey=2 end
local aI,da=ey==0 and-2 or 1+ey*3,5
local h=v_(g)if eX=='joke'then
local p0=a.rnd(100)<=50+E.q(5)*6+ey*9
U.said=bE(ak:get('joke'),7,g,h)U.line=bE(ak:get(p0 and'laugh'or'silence'),p0 and 8 or 9,g,h)aI=p0 and 6+ey*2 or(jp==4 or ey==1)and-2 or 1
da=p0 and 10 or-3
elseif eX=='life'then
local k=g.known or 0
if k<5 and hP>=rT[k+1]and(ey>0 or hP>=25)then
local gL=ak:get('life'..k+1)g.known=k+1
U.line=cX(gL[a.hash(g.n or 1,g.s or 1,40+k)%#gL+1],g)aI=9
elseif k>=5 then U.line=d(-2518);aI=4
else U.line=bE(ak:get('bad').life,15,g,h);aI=k==0 and 1 or 2 end
da=4
elseif eX=='advice'then U.line=BS(g,h);da=3
elseif ey==0 then U.line=bE(ak:get('bad')[eX],vi[eX]+8,g,h);da=-1
else
U.line=bE(ak:get(eX),vi[eX],g,h,cT)if eX=='complain'then da=6 end
end
E.fx({mood=c5 and da-4 or da>0 and da//2 or da})if aI<0 then g.rel=V(hP+aI,0,100)elseif c5 then g.rel=V(hP+N(1,(aI+bY-4)*a.Self.lean()//100),0,100)else U.note=d(-2519)end
if eX=='gossip'and ey>0 and U.other and a.rnd(8)==1 then
local D=U.other
D.rel=N(0,D.rel-3)U.said=a.F(d(-2520),w3(D))end
U.other=nil
if a.rnd(5)<=2 and g.askDay~=q.day then g.askDay=q.day;E9(g,h)end
return true
end
function gt.answer(g,f)local p=U.ask and ak:get('ask'..U.ask)local i=p and p[2][f]if not i then return false end
local b,an=a.st.hero,i[4]if an and(an.cash or 0)<0 and b.cash<-an.cash*Q then U.note=d(-226);return false end
local k,cT=i[2],tostring(nj(g))if i[5]and i[5]:find(cT,1,true)then k=k+3 end
if i[6]and i[6]:find(cT,1,true)then k=k-4 end
g.rel=V(g.rel+k,0,100)if an then sL(an,g)end
U.said,U.note,U.ask=nil,nil,nil
U.line=cX(i[3],g)..' '..a.F(d(-2514),(k>0 and'+'or'')..k)
return true
end
local function j_(z,g,D1)local ac,at=T.run(T.by[z],nil,g)a.said=nil
U.said,U.note,U.ask=nil,nil,nil
if a.st.hero.dead then a.forget();s.home('dead');return end
U.line=ac and D1 and G(ak:get('lunch')[a.st.day%4+1])or at
if ac and z=='stay'then a.save();a.said=at;s.home('hero')end
return ac
end
local function hR(g)return{'img',142,function(t,h,m)local jp=tG(g)s.round(h-8,m,116,132)if a.Face then a.Face.who(t,h-5,m+7,1.1,g,jp==1 and 1 or jp==4 and 2 or nil)end
local bb,bl=h+118,330
local ah=_.name(g)if s.width(ah,22)<=bl then s.bold(bb,m-2,ah,22)else s.bold(bb,m,s.wrap(ah,18,bl)[1],18)end
s.text(bb,m+28,gt.tier(g.rel),18)local k=g.rel..'/100's.text(bb+bl-s.width(k,17),m+29,k,17)t:rect(bb,m+54,bl,12)if g.rel>0 then s.fill(bb+2,m+56,(bl-4)*V(g.rel,0,100)//100,8)end
local aw=(g.kin==1 and d(-2521)or g.kin==2 and d(-2522)or G(ak:get('trait')[nj(g)]))..a.F(d(-2523),g.age)
s.text(bb,m+72,s.wrap(aw,17,bl)[1],17)s.text(bb,m+95,d(-2524)..G(ak:get('mood')[jp]),17)s.text(bb,m+117,a.F(d(-2525),g.known or 0),16)end}end
local function k6(i)local F={}local al=T.costOf(i,E.town(),0)
if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if i.mins>0 then F[#F+1]=a.span(i.mins)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function gb(g)if type(g)=='table'and g.rel then for C,p in ipairs(a.st.hero.pp)do if p==g then return end end end
return{{'h',d(-985)},{'t',d(-2526)},{'b',d(-772),function()s.back()end}}end
local function yj(e)e[#e+1]={'b',d(-2527),function()U.mode=nil end};return e end
as.people=function()local b,c=a.st.hero,E.town()local e={{'h',d(-985)}}if#b.pp==0 then e[#e+1]={'t',d(-2528)}end
for C,g in ipairs(b.pp)do
e[#e+1]={'b',_.name(g),function()s.go('person',g)end,(g.town~=c.id and w.name(a.st.towns[g.town])..' · 'or'')..gt.tier(g.rel)..' · '..g.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for C,D in ipairs(A.owed)do e[#e+1]={'r',d(-2529),iJ(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2530)}return e
end
as.person=function(g)local e=gb(g)if e then return e end
e={hR(g)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',_.about(g)}
a.Pulse.about(e,g)e[#e+1]={'b',d(-2531),function()gt.open(g);s.go('talk',g)end,nil,bo(g)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=T.by[z]local aj,M=T.can(i,nil,g)if not aj or M~='other'then
e[#e+1]={'b',a.T(i.name),function()
local ac=T.run(i,nil,g)if a.st.hero.dead then a.forget();s.home('dead')elseif ac and z=='stay'then a.save();s.home('hero')end
end,k6(i),aj}end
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
e[#e+1]={'gap',6}e[#e+1]={'t',U.askText}for f,i in ipairs(ak:get('ask'..U.ask)[2])do e[#e+1]={'b',cn(G(i[1])),function()gt.answer(g,f)end}end
e[#e+1]={'b',d(-2532),function()U.ask,U.note=nil,nil end}return e
end
if U.mode=='gift'then
e[#e+1]={'s',d(-2533)}if not w.has(E.town(),'goods')then
e[#e+1]={'t',d(-2534)}
else
for f,t in ipairs(ak:get('gifts'))do
U.gift=f
e[#e+1]={'b',G(t[1]),function()U.gift=f;if j_('present',g)then U.mode=nil end end,a.money(t[2]*Q),(T.can(T.by.present,nil,g))}end
end
return yj(e)end
if U.mode=='help'then
e[#e+1]={'s',d(-2535)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=T.by[z]e[#e+1]={'b',a.T(i.name),function()j_(z,g)end,k6(i),(T.can(i,nil,g))}end
local aj=a.st.day-(g.helpDay or-99)<14 and d(-2536)
or b.hasRec and d(-2537)or nil
e[#e+1]={'b',d(-2538),function()g.helpDay=a.st.day;b.hasRec=true
a.news({'0dh','0dh'},0,_.pairs(g))
U.said,U.note=nil,nil
U.line=d(-2540)end,nil,aj}return yj(e)end
e[#e+1]={'s',a.F(d(-2541),a.span(T.by[g.last~=a.st.day and'talk'or'chat'].mins))}
local t={'g'}for C,p in ipairs(ak:get('topic'))do t[#t+1]={G(p[2]),function()gt.say(g,p[1])end}end
e[#e+1]=t
local function bO(A)return function()U.mode,U.said,U.note=A,nil,nil end end
t={'g',{d(-2516),function()j_('lesson',g)end},
{d(-2542),function()j_('treat',g,true)end},{d(-2543),bO('gift')}}if g.rel>=55 then t[#t+1]={d(-2544),bO('help')}end
e[#e+1]=t
return e
end
local md={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}
local fS={4,-2,8,-3,-4,5}local function iD(i)return i.tpl==1 and N(4*Q,i.amt*4//10)or i.tpl==2 and 10*Q or i.tpl==3 and i.amt+8*Q or i.tpl==6 and 14*Q or 0 end
local function y4(x,i)return(G(x):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(iD(i))end))end
local function h8(g,i,gU,M,b_)local A=jq()A.owed[#A.owed+1]=lV(g,{amt=gU,full=i.amt or gU,due=a.st.day+b_,town=g.town,k=M})end
local function Fk(i,j)local g,b=d8(i),a.st.hero
if not g then return end
local c,k=i.tpl,i.amt
local h,m=_.pairs(g)
if j==3 then
a.Memory.remember(g,'refuse')g.rel=N(0,g.rel-(c==6 and 20 or 18))a.news({'0dn','0dn'},0,h,m)return
elseif j==2 then
if c==4 then E.fx({energy=-16,mood=-3})elseif c==5 then E.fx({mood=-4})else a.pay('hero',{g.town,'folk'},iD(i),'gift')end
a.Memory.remember(g,'help')g.rel=V(g.rel+fS[c],0,100)return
end
local y=md[c]if c<=2 then
a.pay('hero',{g.town,'folk'},k,'loan')h8(g,i,c==1 and((g.rel>=72 or a.rnd(100)<=75)and k or k//2)or a.rnd(100)<=80 and k or k*6//10,1,14)elseif c<=4 then a.pay('hero',{g.town,'biz'},k,'gift')
elseif c==5 then
if b.job and b.job.due>=k then b.job.due=b.job.due-k else a.pay('hero',{g.town,'biz'},L(b.cash,k),'gift')end
else b.hasRec=nil end
E.fx({energy=y[2],mood=y[3],health=c==3 and-4 or 0},'tired')a.Memory.remember(g,c<=2 and'loan'or'help')a.Self.deed('kind')
g.rel=V(g.rel+y[1],0,100)g.last=a.st.day
local bM=ak:get('req'..c)[4]a.news(bM,0,h,m,a.money(k))return a.F(G(bM),G(h),G(m),a.money(k))end
local function Fj(i,j)local b,k,c=a.st.hero,i.amt,i.tpl
if j==1 then
if not(c<=2 and b.cash>=k or c==3 and b.cash>=k and b.energy>=30 and b.health>25 or c==4 and b.cash>=k and b.energy>=26
or c==5 and b.energy>=24 and(b.cash>=k or b.job and b.job.due>=k)or c==6)then
return d(-2546)end
elseif j==2 and not(c==4 and b.energy>=18 or c==5 or c~=4 and b.cash>=iD(i))then
return d(-2547)end
end
local function tU(x,i)local n=cn(G(x))n=n:gsub('{n}',function()return iJ(i)end):gsub('{m}',function()return a.money(i.v or 0)end)
return(n:gsub('{([^{}|]*)|([^{}|]*)}',i.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',a.st.hero.sex==2 and'%2'or'%1'))end
local function yg(g,k)g.rel=V(g.rel+(k>0 and g.rel>60 and N(1,k*(105-g.rel)//45)or k),0,100)if k>0 then g.last=a.st.day end
return k>=8 and d(-2548)or k<=-8 and d(-2549)or''end
local function t6(aN,k)k=L(k,N(0,a.st.towns[aN].folk))if k>0 then a.pay({aN,'folk'},'hero',k,'loan')end
return k
end
local function EW(i,j)local g,b=d8(i),a.st.hero
local bc=ak:get('p_'..tostring(i.k))if not g or not bc then return end
local p,aN=bc[j+2],g.town
local x=(i.v or 0)*(p.part or 100)//100
if p.part and x<1 then x=1 end
if(p.pay or p.bet)and b.cash<x then a.note(a.F(d(-256),a.money(x)));return false end
local n,d9,k,ei=p.x,true,0,''if p.poor then n=b.cash<p.poor*Q and p.x or p.y end
if p.pay then
a.pay('hero',{aN,p.pay},x,p.why)if p.owe then h8(g,{amt=x},x,2,250+a.rnd(400))end
end
if p.try then d9=a.rnd(100)<=V(p.try[2]+30+E.q(p.try[1])*8,8,93)
elseif p.chance then d9=a.rnd(100)<=p.chance end
if p.ok then n=d9 and p.ok or p.bad end
if p.bet then
a.pay('hero',{aN,'biz'},x,'gift')local l=a.rnd(100)k=l<=30 and x*3 or l<=55 and x or 0
if k>0 then a.pay(a.st.towns[aN].biz>=k and{aN,'biz'}or'world','hero',k,'gift')end
n=l<=30 and p.ok or l<=55 and p.even or p.bad
end
if p.get then k=t6(aN,i.v*p.get//100)end
if p.late then k=t6(aN,i.v*(a.rnd(100)<=55 and 7 or 2)//10)end
if p.fine and not d9 then
local em=L(b.cash,V(b.cash//50,20*Q,3000*Q))if em>0 then a.pay('hero',{aN,'gov'},em,'fine');ei=' '..a.F(d(-2550),a.money(em))end
end
if p.energy or p.health then E.fx({energy=p.energy,health=p.health and-L(-p.health,N(0,b.health-10))},'tired')end
if p.stock and d9 then b.stock=b.stock+p.stock end
if p.jobless=='any'or p.jobless and not d9 then g.work=0 end
if p.badcl and not d9 then yg(g,p.badcl)end
local at=a.F(tU(n,i),a.money(k))..ei
if p.die and d9 then
a.news({'0BM','0BM'},0,_.pairs(g))local lP=b.pp
for f=#lP,1,-1 do if lP[f]==g then table.remove(lP,f)end end
end
if p.mood then E.fx({mood=(2*p.mood-(p.st or 0))//2})end
return at..(p.cl and yg(g,p.cl)or'')end
local function zR(aT,aF,dj)local D={}for j=1,3 do D[j]={function(i)return aT(i,j)end,function(i)return dj(i,j)end,can=aF and function(i)return aF(i,j)end}end
return D
end
am.def('tk_req',{t={'0dt','0dt'},who=d8,
x=function(i)local g=d8(i)if not g then return d(-2552)end
local l=ak:get('req'..i.tpl)return gt.tier(g.rel)..', '..g.rel..'/100. '..y4(l[5][i.v or 0]or l[1],i)
end,o=zR(function(i,j)if j==3 then return a.F(d(-2553),i.tpl==6 and 20 or 18)end
return y4(ak:get('req'..i.tpl)[j+1],i)end,Fj,Fk)})am.def('tk_pal',{who=d8,t=function(i)local bc=ak:get('p_'..tostring(i.k));return bc and G(bc[1])or''end,
x=function(i)local bc=ak:get('p_'..tostring(i.k));return bc and tU(bc[2],i)or''end,o=zR(function(i,j)local bc=ak:get('p_'..tostring(i.k));return bc and tU(bc[j+2][1],i)or d(-1055)end,nil,EW)})local function EX(g,A)
local b,aF=a.st.hero,{}local bg=E.age()local function aa(f,k,av)if f~=A.palLast and(A.used[f]or 0)<(av or 2)then for C=1,k do aF[#aF+1]=f end end end
aa('fish',2,3);aa('drink',1);aa('blood',1,1);aa('alibi',bg<50 and 2 or 1,1)if b.home and b.home.town==b.town then aa('home',1,1)end
local yo=false
for C,D in ipairs(A.owed)do if D.k==2 and d8(D)==g then yo=true end end
if not yo then aa('money',3)end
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
local g=o[a.rnd(#o)]local d_={1,2,3,4}if b.job then d_[#d_+1]=5 end
if b.hasRec then d_[#d_+1]=6 end
local iT=a.Self.choose(d_,'req')
if iT==A.reqTpl then iT=d_[1]==iT and d_[2]or d_[1]end
local r2=iT==1 and(24+a.rnd(5)*6)*Q or iT==2 and 30*Q or iT==3 and 10*Q or iT==4 and 8*Q
or iT==5 and N(40,E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)//6)or 16*Q
if am.push('tk_req',lV(g,{tpl=iT,amt=r2,v=a.rnd(#ak:get('req'..iT)[5]+1)-1}))then
A.reqDay,A.reqTpl,g.reqDay=q.day,iT,q.day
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
if not g.kin then a.news({'0dw','0dw'},0,_.pairs(g))end
elseif g.fr and g.rel<45 then g.fr=nil end
end
local A=q.talk
if not A then return end
for j=#A.owed,1,-1 do
local D=A.owed[j]if q.day>=D.due then
local g=d8(D)if not g then table.remove(A.owed,j)elseif D.k==2 then
if am.push('tk_pal',lV(g,{k=a.rnd(100)<=61+g.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,j)end
else
local h,m=_.pairs(g)local k=t6(D.town,D.amt)if k<D.full then a.news({'0dx','0dx'},0,h,m,a.money(k),a.money(D.full))else a.news({'0dy','0dy'},0,h,m,a.money(k))end
table.remove(A.owed,j)end
end
end
end)end
do
local a=Sim
local d,E,w,af,am,_=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local V,N,L=a.clamp,math.max,math.min
local Q=a.Story and a.Story.RATE or 40
local jI={}a.Days=jI
local function W()return a.st.hero end
local function dz(k)return a.rnd(100)<=V(k,5,95)end
local nN=a.People.cases
local function aO(x,i)local n=type(x)=='table'and a.T(x)or d(x)if not n:find('[{<$]')then return n end
if n:find('{',1,true)then
local ah=i and(i.n or i.name)and(_.name(i):match('^%S+'))or''local dE,bk=nN(ah,i and i.f)local c=a.st.towns[W().town]
n=n:gsub('{([ngvc])}',function(f)return f=='n'and ah or f=='g'and dE or f=='v'and bk or w.name(c)end)local d7=i and i.f
n=n:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return d7 and m or h end)end
if n:find('<',1,true)then
local d7=W().sex==2
n=n:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return d7 and m or h end)
end
return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
local function bz(i)if not(i.n or i.name)then return end
for C,g in ipairs(W().pp)do
if i.name then if g.name and g.name[2]==i.name[2]then return g end
elseif not g.name and g.n==i.n and g.s==i.s and g.f==i.f then return g end
end
end
local function nP(i)local g=bz(i);if g then g.vq=a.st.day end end
local dD=E.boss
local function po(x)local cQ,aA,c=dD()if not cQ then return 0 end
local k=L(N(2*Q,aA*x//100),N(0,c[cQ[2]]))if k>0 then a.pay(cQ,'hero',k,'bonus')end
return k
end
local function em(x)local cQ,aA=dD()if not cQ then return 0 end
local k=L(W().cash,N(2*Q,aA*x//100))if k>0 then a.pay('hero',cQ,k,'fine')end
return k
end
local v0=false
local function s4(an,i)local b,q=W(),a.st
local F=a.Self.apply(an,{as={satiety='food',tr='trust',raise='_raise'},why=v0 and'work'or'ill',who=an.tr and bz(i)or nil,meds=1})
local ei={}if an.mins then q.min=L(a.DAY,q.min+an.mins);F[#F+1]=a.span(an.mins)end
if an.bonus then
local k=po(an.bonus)if k>0 then ei[#ei+1]=d(-2557)..a.money(k)..'.'end
end
if an.raise then
local k=po(an.raise*12)if k>0 then ei[#ei+1]=d(-2558)..a.money(k)..'.'end
end
if an.fine then
local k=em(an.fine)if k>0 then ei[#ei+1]=d(-2559)..a.money(k)..'.'end
end
local zq=an.skl or an.craft and an.craft[2]if zq then
local av=b.job and an.skl and N(b.skill,af.tier[b.job.tier].top)or 100
local k=L(av,b.skill+(zq+1)//2)-b.skill
if k>0 then b.skill=b.skill+k;ei[#ei+1]=d(-2560)..k..'.'end
end
if an.hurt then
E.fx({health=-L(10,N(0,b.health-15))},'work')if not b.ill then b.ill={sev=1,days=0,len=5}end
ei[#ei+1]=d(-2561)
end
if an.cold then nP(i)end
if an.miss and b.job then b.job.miss=b.job.miss+an.miss;ei[#ei+1]=d(-2562)end
if an.sack and b.job then
E.lose({'0e3','0e3'})
ei[#ei+1]=d(-2563)end
local n=a.Self.words(F)if#ei>0 then n=n..(n~=''and' 'or'')..table.concat(ei,' ')end
return n
end
local function cD(an,i,at)local n=s4(an,i)
if not at then return n end
return(at:gsub('^ ',''))..(n~=''and'\n'..n or'')end
local function dv(k)k=k*Q
if W().cash<k then return a.F(d(-256),a.money(k))end
end
local iZ=a.data(577,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local BG=a.data(666,10,10,nil)local Bk=a.data(676,7,7,nil)local Bw={function(i)a.pay('hero','world',25*Q,'scene')if dz(42+E.q(4)*8)then
a.pay('world','hero',160*Q,'scene')return aO(d(-3331),i)..'\n'..s4({fame=5},i)
end
return d(-3332)end,function()a.pay('hero','world',2*Q,'scene')local l=a.rnd(1000)local k=l<=2 and 1000 or l<=30 and 60 or l<=180 and 5 or 0
if k>0 then a.pay('world','hero',k*Q,'scene')end
return k==0 and d(-3333)or k>=1000 and d(-3334)..' (+'..a.money(k*Q)..')'or d(-3335)..a.money(k*Q)..'.'
end,function(i)return cD({cash=3+W().skill//5+a.rnd(4),energy=-16,fame=3},i,d(-3336))end,}local function EP(u,i)if u.special then return Bw[u.special](i)end
if u.pick then local o=u[a.rnd(u.pick)];return cD(o[1],i,aO(o[2],i))end
local o=jI.spec(u)if not o then return s4(u,i)end
local cC,k,a3=a.Check.roll(o,(i.id or'?')..(u.try or u.luck or 0))local ac=cC>=0
local an=ac and u[1]or u[2]if cC~=1 then
local kE={}for f,x in pairs(an or{})do kE[f]=x end
an=kE
if cC==2 then an.mood=(an.mood or 0)+6 elseif cC==0 then an.energy=(an.energy or 0)-10;an.mood=(an.mood or 0)-3
else an.health=(an.health or 0)-3 end
end
return cD(an,i,aO(ac and u[3]or u[4],i))..'\n'..a.Check.say(cC,k,a3)end
function jI.spec(u)if u.luck then return{s={6},d=50-u.luck,dom='money'}elseif u.try==0 then return{sk='job',d=-10,dom='work'}elseif u.also then return{s={u.try,u.also},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}
elseif u.try then return{s={u.try},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}end
end
local function qx(z)local o,k=z:byte(1),tonumber(z:match('%d+'))if o==118 and k then
local x=BG:get(k)if not x then return end
local e=z:sub(-1)=='b'return{t=x[1],x=x[e and 4 or 2],o=x[e and 5 or 3]}
elseif o==114 and k then
local u=Bk:get(k)return u and{t={'0q9','0q9'},x=u[1],o={u[2],u[3]}}end
return iZ:get(z)end
local function dl(v,D,i)local an=D[2]v0=i.w or false
local ei=an and EP(an,i)or''local cl=D[3]and aO(D[3],i)or''local at=cl..(cl~=''and ei~=''and'\n'or'')..ei
if at==''then at=d(-3338)end
if a.Body and a.Body.busy then return at end
local c,aT=v.t,D[1]if i.n or i.name or a.T(aT):find('[{<$]')then a.news({'{1}.','{1}.'},W().town,{c[1],c[2]})else a.news({'{1}: {2}.','{1}: {2}.'},W().town,{c[1],c[2]},{aT[1],aT[2]})end
return at
end
local function bQ()local p=a.st.scenes;local u=p and p[1];return u and u.a end
local function yt(mH)return setmetatable({t=function(i)local v=qx(mH or i.id);return v and a.T(v.t)or''end,x=function(i)local v=qx(mH or i.id)if not v then return''end
local n=aO(v.x,i)local A=v.more
if A then n=n..'\n'..aO(A[(a.year()+#(mH or i.id))%#A+1],i)end
return n
end,who=function(i)return bz(i)end,},{__index=function(C,f)if f~='o'then return end
local i=bQ()local z=mH or i and i.id
local v=z and qx(z)if not v then return end
local F={}for j,D in ipairs(v.o)do
local bK=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and jI.spec(D[2])F[j]={mark=D.mark,function(h)local O=aO(D[1],h);return o and O..' · '..a.Check.word((a.Check.odds(o)))or O end,function(h)return dl(v,D,mH and{id=mH}or h)end,can=bK and function()return dv(bK)end or nil}
end
return F
end})end
am.def('day',yt())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
am.def(z,yt(z))end
local rQ,vu,rw,vg,vB={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local vC={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=rQ,plant=rQ,sawmill=rQ,mine={'d_press','q_find'},market=vu,shop=vu,store={'d_change','d_queue','d_penny'},tavern=rw,cafe=rw,restaurant=rw,bank={'d_penny'},hospital=vg,clinic=vg,
school=vB,college=vB,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local ks={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local me={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local ff={'d_strike','d_invent'}local vy={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local vh={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
jI.TRADE,jI.STREET,jI.WORK,jI.HOLIDAYS=vC,vy,ff,vh
local o8=10
jI.page=qx
local function sq(q)q=q or a.st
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
local v=sq(q)if b.houseGap>=v.h then v.h,v.hl=b.houseGap,b.houseLast end
b.houseGap,b.houseLast=nil,nil
end
local v=q.days
if v and v.hl then v.hl=v.hl:gsub('^h_','house_')end
for C,u in ipairs(q.scenes or{})do
if u.id=='day'and u.a and u.a.id and u.a.id:sub(1,2)=='h_'then
u.id,u.a='house_'..u.a.id:sub(3),{}end
end
end)local function gz(z,ft,bI)local ad=a.st.seen[z]if ad and a.st.day-ad<=ft then return false end
if bI and(bI<(ks[z]or 1)or bI>(me[z]or 4))then return false end
if z=='q_frost'or z=='s_night'then return a.winter()end
if z=='q_heat'then local A=a.month();return A>=6 and A<=8 end
return z~='q_film'or a.year()>=1910
end
local function oV(dB)local b,q=W(),a.st
local S,K=b.job,0
if S then
local f=w.at(q.towns[S.town],S.plot)
local O=f and vC[f.id]if O then
for C,z in ipairs(O)do
if gz(z,400,S.tier)then K=K+500;if dB and K>=dB then return z,true end end
end
end
if q.day-S.since>=56 then
for C,z in ipairs(ff)do if gz(z,900)then K=K+100;if dB and K>=dB then return z,true end end end
end
end
for C,z in ipairs(vy)do if gz(z,900)then K=K+a.Self.weight(a.Self.AFF:get(z));if dB and K>=dB then return z end end end
return not dB and K or nil
end
local function aM(z,i,v)i.id=z
if not am.push('day',i)then return false end
a.st.seen[z]=a.st.day
v.last=a.st.day
return true
end
local function m_(v)local b,q=W(),a.st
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
local f=a.hash(q.seed,g.n or 1,g.s or 1,707)%o8
for B=0,o8-1 do if v.u>>(f+B)%o8&1==0 then f=(f+B)%o8;break end end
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
local n4=f.garden
if ab.own and a.House then
n4=a.House.has('garden')if w.numOf(g)>0 and a.House.has('rent')then R[#R+1]='house_lodger'end
end
local A=a.month()if n4 and(A==8 or A==9)then R[#R+1]='house_orchard';R[#R+1]='house_orchard'end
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
local v=sq()local Y=q.day
local A,CG=a.month(),Y%28+1
for Dw,u in ipairs(vh)do
if u[1]==A and u[2]==CG then
local E_=q.detail==1 and 6 or q.detail==3 and 1 or 2
if not(b.jail or b.army)and am.waiting()==0 and(a.year()+Dw)%E_==0 then aM(u[3],{},v)end
return
end
end
if b.ill and b.ill.sev==2 or b.health<20 or b.jail or b.army or am.waiting()>0 or Y-v.last<3 then return end
if Y-b.day0<12 then return end
if Y%7==0 then
if Y>=v.v and m_(v)then return end
if Y>=v.h and B0(v)then return end
end
if Y<v.n or b.inc and Y-(b.inc.day or-10)<3 then return end
local K=oV()if K>0 then
local z,fP=oV(a.rnd(K))if z then aM(z,{w=fP or nil},v)end
end
v.n=Y+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local dj=a.A and a.A.by.go
if dj then
local az=dj.run
dj.run=function(b,c,j,h)local at=az(b,c,j,h)local bO=h and h.mode and h.mode.id
if(bO=='foot'or bO=='cart')and not b.dead and not(b.jail or b.army)and am.waiting()==0 then
local v=sq()local Y=a.st.day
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
local cn=a.Story and a.Story.sums or function(n)return n end
local fq={}a.Family=fq
local function G(x)return d(x[1],x[2])end
local function W()return a.st.hero end
local function ag()local q=a.st
local y=q.fam
if not y then y={kids={},gap=q.day+20,gen=1};q.fam=y end
return y
end
local function fK()for C,g in ipairs(W().pp)do if g.mate then return g end end end
local function j3(k)for C,g in ipairs(W().pp)do if g.kin==k then return g end end end
local function fb(f)return(a.st.day-f.b)//336 end
fq.kidAge=fb
local function iE()local b=W();return b.home and b.home.town==b.town end
local function ra(p)local b=W();return p and p.mate>=2 and b.home and b.home.town==p.town or false end
local function c5(g)return _.name(g):match('^%S+')end
local fO={s=1}local function iI(f)fO.f,fO.n=f.f,f.n;return c5(fO)end
local function xH(f)fO.f,fO.n=f.f,f.n;return(_.pairs(fO))end
local function ne(k)return(k>0 and'+'or'')..k end
local function uP(c,l)local R={}for j=1,#c.plots do if w.isOpen(c,j)and w.at(c,j).jobs>0 then R[#R+1]=j end end
return#R>0 and R[l%#R+1]or 0
end
local function tM(c,fi)local a1=a.Towns
if not(a1 and a1.ntax)then return fi end
return fi-fi*a1.tax(c)//100-(a1.stateAcc(c)and fi*a1.ntax(c)//100 or 0)
end
local function wU(c,bn,fi)if fi<=0 or not w.isOpen(c,bn)then return 0 end
local bk=w.at(c,bn).pub and'gov'or'biz'if c[bk]<fi then return 0 end
a.pay({c.id,bk},'hero',fi,'family')local a1=a.Towns
if a1 and a1.ntax then
a.pay('hero',{c.id,'gov'},fi*a1.tax(c)//100,'tax')
local fz=a1.stateAcc(c)if fz then a.pay('hero',fz,fi*a1.ntax(c)//100,'state')end
end
return tM(c,fi)end
local function to(b,f)local i=fb(f)if f.away or i<16 or f.sch or(f.edu or 1)>=3 and i<=21 then f.work=nil;return 0 end
local c=a.st.towns[b.home and b.home.town or b.town]
if not(f.work and f.wt==c.id and w.isOpen(c,f.work))then f.work,f.wt=uP(c,f.b+a.st.day//336),c.id end
if f.work==0 then f.work=nil;return 0 end
return w.wage(c,af.tier[(f.lv or 0)>=50 and 2 or 1].pay)end
local function dv(k)if W().cash<k then return a.F(d(-256),a.money(k))end end
local function gl(k,aN,e0)local aj=dv(k)if aj then a.note(aj);return false end
a.pay('hero',{aN or W().town,e0 and'gov'or'biz'},k,'family')return true
end
local function kL(k)local c=E.town()a.pay(c.folk>=k and{c.id,'folk'}or'world','hero',k,'family')
end
local function q3(aG)local q=a.st
if q.min+aG>a.DAY then return d(-466)end
end
local function ty(g)if not g.look then g.look=a.Face.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
return g.look
end
local function oh(f)if not f.look then
local b,le=W(),a.Face
local ce=f.n*131+f.b%9973+(f.f and 7 or 0)local o=le.parse(le.random(f.f and 2 or 1,ce))if not f.ad then
local i=le.parse(b.look or le.random(b.sex,5+(b.n or 1)))local p=fK()local e=p and le.parse(ty(p))or le.parse(le.random(f.f and 2 or 1,ce+5))
for C,B in ipairs{1,3,4,5,6,7,11}do o[B]=a.hash(ce,60+B)%2==0 and i[B]or e[B]end
end
o[8],o[10]=1,1
f.look=table.concat(o,'.')end
return f.look
end
local function tB(g)local F={}for B=1,6 do F[B]=2+a.hash(g.n or 1,g.s or 1,B,5)%5 end
return F
end
local u3={{'0qB','0qB'},{'0qC','0qC'},{'0qD','0qD'},
{'0qE','0qE'},{'0qF','0qF'},{'0qG','0qG'}}local function cM(f)if not f.st then
local i=W().stats or{}
local p=not f.ad and fK()local e=p and tB(p)local ce=f.n*31+f.b%997
f.st={}for B=1,6 do
local b1=f.ad and 2+a.hash(ce,B,4)%5 or i[B]or 4
local ju=e and e[B]or 2+a.hash(ce,B,3)%5
f.st[B]=V((b1+ju+1)//2+a.hash(ce,B,7)%3-1,1,7)end
f.ch=a.hash(ce,11)%6+1
end
f.up=f.up or{0,0,0,0,0,0}return f
end
local function gD(f,B)cM(f);if f.st[B]<7 and f.up[B]<2 then f.st[B],f.up[B]=f.st[B]+1,f.up[B]+1;return true end end
fq.kidName,fq.age,fq.lift,fq.mate=iI,fb,gD,fK
local function gd(i)local y=a.st.fam;return y and y.kids[i.k or 0]end
local function cN(i,k)local f=gd(i);if f then f.bond=V(f.bond+k,0,100)end end
local function f2(B,aI)return a.rnd(100)<=aI+30+E.q(B)*8 end
local nN=a.People.cases
local function iJ(i)if i.who then return c5(i.who)end
if i.k then local f=gd(i);return f and iI(f)or''end
if i.nm then fO.f,fO.n=i.f,i.nm;return c5(fO)end
if i.kin then return i.kin==1 and d(-3345)or d(-2522)end
if i.p then local p=fK();return p and c5(p)or''end
return''end
local function lT(h)return(tostring(h or''):gsub('%%','%%%%'))end
local function aO(x,i)local n=type(x)=='table'and cn(G(x))or x
local k=iJ(i)local dE,bk=nN(k,i.f)local c=a.st.towns[i.c or W().town]n=n:gsub('{n}',lT(k)):gsub('{g}',lT(dE)):gsub('{v}',lT(bk)):gsub('{c}',c and lT(w.name(c))or'?'):gsub('{m}',lT(i.v and a.money(i.v)or i.m))
if a.ru and i.kin then
for C,f in ipairs{'Отец','Мама','Отца','Маму','Мамы'}do n=n:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(e)return e..a.lower(f)end)end
end
n=n:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(n:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))
end
local function dM(an,i,e3)local b=W()if an.cash and an.cash<0 and not gl(-an.cash*Q,i.c)then return false end
if an.cash and an.cash>0 then kL(an.cash*Q)end
a.Self.apply(an,{as={cash='_',craft='_'}})if an.love then
local p=fK()if p then p.love=V(p.love+an.love,0,100);e3[#e3+1]=d(-3346)..ne(an.love)..'.'end
end
local f=gd(i)if f then
if an.bond then f.bond=V(f.bond+an.bond,0,100);e3[#e3+1]=iI(f)..d(-3347)..ne(an.bond)..'.'end
if an.kidedu then f.edu=N(f.edu or 1,an.kidedu)end
if an.away then f.away,f.sch,f.tut=true,nil,nil end
end
if an.craft and b.skill<60 then b.skill=L(60,b.skill+an.craft[2])end
return true
end
local function kH(cp,i)local o=cp.cost;if type(o)=='function'then o=o(i)end;return o end
local function pz(c,h,mX,v)v=v or{}local D={}for j,cp in ipairs(mX)do
local hW,cl,iB=cp[2],cp[3],cp[4]
if type(cl)=='table'and cl[1]==nil then iB,cl=cl,nil end
if type(hW)=='table'and hW[1]~=nil then cl,hW=hW,nil end
D[j]={function(i)local n=type(cp[1])=='function'and cp[1](i)or aO(cp[1],i)local o=cp.shown and kH(cp,i)return o and n..' · '..a.money(o)or n
end,function(i)local b,e3=W(),{}local o=kH(cp,i)if o and not gl(o,i.c,cp.gov)then return false end
local F
if type(hW)=='function'then
F=hW(b,i,e3)if F==false then return false end
elseif hW and not dM(hW,i,e3)then return false end
if iB then dM(iB,i,e3)end
F=F or cl
local n=F and aO(F,i)or''if#e3>0 then n=n..' '..table.concat(e3,' ')end
if not v.quiet and not G(c):find('{',1,true)then a.news({'{1}.','{1}.'},0,c)end
return n
end,can=function(i)local o=kH(cp,i)or type(hW)=='table'and hW.cash and hW.cash<0 and-hW.cash*Q
return cp.can and cp.can(i)or o and dv(o)or nil
end}end
return{t=function(i)return aO(c,i)end,x=function(i)return aO(h,i)end,o=D,who=v.who}end
local wG,wA
local EU={__index=function(g,I)if wG~=g then wG,wA=g,pz(g[1]())end
return wA[I]end}local function bc(z,D2)am.def('f_'..z,setmetatable({D2},EU))end
local function GH(z,i)for C,u in ipairs(a.st.scenes or{})do if u.id==z and(not i or u.a.k==i.k and u.a.kin==i.kin)then return true end end
end
local function aM(z,i)
z='f_'..z
if GH(z,i)then return false end
return am.push(z,i)end
local function c6()return am.waiting()==0 end
local function uM()return fK()end
local function GU(i)local f,b=gd(i),W()return f and{look=oh(f),age=fb(f),f=f.f,n=f.n,s=b.s or b.fam or 1}
end
local function GV(i)return j3(i.kin)end
local function h3(bB)local q,y,p=a.st,ag(),fK()if not p then return end
a.news(bB,0,_.pairs(p))p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
p.ex=true
p.rel=L(p.rel,25)y.m,y.want=nil,nil
if p.f then y.due=nil end
local cm=q.scenes
if cm then for j=#cm,2,-1 do if cm[j].a.p then table.remove(cm,j)end end end
end
local function wC(g)return 40+g.rel//2+E.q(5)*6-((W().traits or{}).scar and 8 or 0)end
function fq.canCourt(g)local bg=E.age()return not fK()and not(g.kin or g.sibling or g.wed)and g.rel>=45 and bg>=18 and g.age>=17 and math.abs(g.age-bg)<=20
end
local function Cw(g)local q,b=a.st,W()if not fq.canCourt(g)or not gl(4*Q)then return end
q.min=q.min+120
g.last=q.day
if a.rnd(100)>wC(g)then
g.rel=V(g.rel-4,0,100)E.fx({mood=-6})a.note(aO({'0qK','0qK'},{who=g,f=g.f}))
return
end
g.mate,g.love,g.seen=1,35,q.day
if g.rel<50 then g.rel=50 end
ty(g)ag().m=true
a.news({'0qL','0qL'},0,_.pairs(g))aM('love_first',{p=1,f=g.f})a.save()end
s.personMore[#s.personMore+1]=function(e,g)
if g.mate then e[#e+1]={'b',d(-972),s.link('family')};return end
if not fq.canCourt(g)then return end
local b=W()local aj=g.town~=b.town and d(-728)or g.last==a.st.day and d(-730)
or q3(120)or dv(4*Q)local aX=wC(g)e[#e+1]={'s',aX>=85 and d(-3350)or aX>=65 and d(-3351)
or d(-3352)}e[#e+1]={'b',d(-3353),function()Cw(g)end,a.span(120)..' · '..a.money(4*Q),aj or nil}
end
local function s0(d7,a0)local y=ag()for j=0,11 do
local k,fe=(a0+j-1)%12+1,false
for C,f in ipairs(y.kids)do fe=fe or(f.n==k and(f.f and true or false)==(d7 and true or false))end
if not fe then return k end
end
return(a0-1)%12+1
end
local pg
function fq.kid(d7,dp,k)return pg(d7,dp,k)end
pg=function(d7,dp,k,BR)local q,y=a.st,ag()local f={n=k,f=d7 and true or false,b=q.day-dp*336,bond=dp>0 and 35 or 60,done=dp,edu=1,ad=BR or nil}y.kids[#y.kids+1]=f
y.due,y.want=nil,nil
oh(f);cM(f)a.news({'0qQ','0qQ'},0,xH(f))
return f
end
local function gx(i,ev)local g=j3(i.kin)if g then g.sick=a.rnd(100)>ev or nil end
end
local function yi()if not w.has(E.town(),'medicine')then return d(-461)end
end
local lg={who=uM}
bc('love_first',function()return{'0qR','0qR'},{'0qS','0qS'},{
{{'0qT','0qT'},{love=8,mood=14,stress=-10},{'0qU','0qU'}},{{'0qV','0qV'},{love=12,stress=-6},{'0qW','0qW'}},
{{'0qX','0qX'},{love=10,mood=16},{'0qY','0qY'}}},lg end)local function Aq(C2)return function(b,i,e3)local p=fK()
if not p then return end
p.mate=3
a.Archive.keep(3,p)a.news({'0qZ','0qZ'},0,_.pairs(p))if C2 then
for C,o in ipairs(b.pp)do if o.town==b.town and o~=p then o.rel=V(o.rel+6,0,100)end end
dM({mood=25,stress=-20,fame=10,love=18},i,e3)
else dM({mood=18,stress=-12,love=14},i,e3)end
end
end
bc('wedding',function()return{'0qa','0qa'},{'0qb','0qb'},{
{{'0qc','0qc'},Aq(true),{'0qd','0qd'},cost=40*Q},
{{'0qe','0qe'},Aq(false),{'0qf','0qf'},cost=5*Q,gov=true},
{{'0qg','0qg'},{love=-8},{'0qh','0qh'}}},{who=uM,quiet=true}end)bc('quarrel_money',function()return{'0qi','0qi'},{'0qj','0qj'},{
{{'0qk','0qk'},{love=7,stress=4,craft={11,1}},{'0ql','0ql'}},{{'0qm','0qm'},{cash=-10,love=10},{'0qn','0qn'}},
{{'0qo','0qo'},{love=-14,stress=-4,mood=-8},{'0qp','0qp'}}},lg end)bc('quarrel_time',function()return{'0qq','0qq'},{'0qr','0qr'},{
{{'0qs','0qs'},{love=14,stress=-10,energy=10},{'0qt','0qt'}},{{'0qu','0qu'},{love=2,stress=3},{'0qv','0qv'}},
{{'0qw','0qw'},{love=-12,mood=-5},{'0qx','0qx'}}},lg end)bc('partner_ill',function()return{'0qy','0qy'},{'0qz','0qz'},{
{{'0q+','0q+'},{love=12},{'0q-','0q-'},cost=9*Q,gov=true},{{'0r0','0r0'},{energy=-28,stress=8,love=15,craft={12,1}},{'0r1','0r1'}},
{{'0r2','0r2'},{love=-15,mood=-6},{'0r3','0r3'}}},lg end)bc('partner_offer',function()return{'0r4','0r4'},{'0r5','0r5'},{
{{'0r6','0r6'},function(b,i,e3)a.pay('world','hero',26*Q,'family');dM({love=4,stress=8},i,e3)end,{'0r7','0r7'}},
{{'0r8','0r8'},{love=8,mood=6},{'0r9','0r9'}},{{'0rA','0rA'},function(b,i,e3)a.pay('world','hero',14*Q,'family');dM({love=-7},i,e3)end,{'0rB','0rB'}}},lg end)
bc('partner_day',function()return{'0rC','0rC'},{'0rD','0rD'},{
{{'0rE','0rE'},{cash=-7,love=14,mood=10},{'0rF','0rF'}},{{'0rG','0rG'},{love=5,mood=4},{'0rH','0rH'}},
{{'0rI','0rI'},{love=-6,mood=3},{'0rJ','0rJ'}}},lg end)bc('leaving',function()return{'0rK','0rK'},{'0rL','0rL'},{
{{'0rM','0rM'},function(b,i)local p=fK()if p and a.rnd(100)<=60+E.q(5)*8 then p.love=32;p.seen=a.st.day;return{'0rN','0rN'}end
local n=aO({'0rO','0rO'},i)h3({'0rP','0rP'});E.fx({mood=-34})
return n
end},{{'0rQ','0rQ'},function(b,i)h3({'0rR','0rR'});E.fx({mood=-15})return{'0rS','0rS'}
end}},{who=uM,quiet=true}end)bc('expecting',function()return{'0rT','0rT'},{'0rU','0rU'},{
{{'0rV','0rV'},{love=14,mood=22,stress=-8},{'0rW','0rW'}},{{'0rX','0rX'},{love=10,energy=-12,craft={4,4}},{'0rY','0rY'}},
{{'0rZ','0rZ'},{love=12,stress=-6},{'0ra','0ra'}}},lg end)local function wb(v)return{function(i)fO.f,fO.n=i.f,s0(i.f,i.i+v);return c5(fO)end,function(b,i)
local f=pg(i.f,0,s0(i.f,i.i+v))E.fx({mood=25})local p=fK()if p then p.love=V(p.love+10,0,100)end
return d(-3429)..iI(f)..d(-3430)
end}end
bc('born',function()return{'0rd','0rd'},{'0re','0re'},
{wb(0),wb(3)},{quiet=true}end)bc('adopt',function()return{'0rf','0rf'},{'0rg','0rg'},{
{{'0rh','0rh'},function(b,i)local n=aO({'0ri','0ri'},i)
pg(i.f,i.m,i.nm,true);E.fx({mood=18})return n
end,cost=25*Q,gov=true},{{'0rj','0rj'},{stress=5},{'0rk','0rk'}}},{quiet=true}end)
local f6={who=GU}bc('k1',function()return{'0rl','0rl'},{'0rm','0rm'},{
{{'0rn','0rn'},{bond=8,mood=12},{'0ro','0ro'}},{{'0rp','0rp'},{bond=5,mood=12},{'0rq','0rq'}}},f6 end)
bc('k3',function()return{'0rr','0rr'},{'0rs','0rs'},{
{{'0rt','0rt'},{bond=8,energy=-14},{'0ru','0ru'},cost=10*Q,gov=true},{{'0rv','0rv'},{bond=8,stress=6},{'0rw','0rw'},cost=25,shown=true,can=yi},
{{'0rx','0rx'},{energy=-30,stress=14,bond=10},{'0ry','0ry'}}},f6 end)
bc('k5',function()return{'0rz','0rz'},{'0r+','0r+'},{
{{'0r-','0r-'},{bond=10,energy=-8,kidedu=1},{'0s0','0s0'}},{{'0s1','0s1'},{bond=9,mood=8},{'0s2','0s2'}},
{{'0s3','0s3'},{bond=-5},{'0s4','0s4'}}},f6 end)bc('k7',function()return{'00m','00m'},{'0s5','0s5'},{
{{'0s6','0s6'},{cash=-8,bond=6,kidedu=2},{'0s7','0s7'}},
{{'0s8','0s8'},{energy=-16,bond=12,kidedu=2},{'0s9','0s9'}},{{'0sA','0sA'},{bond=-4,cash=4},{'0sB','0sB'}}},f6 end)
bc('k9',function()return{'0sC','0sC'},{'0sD','0sD'},{
{{'0sE','0sE'},{bond=14,mood=10,cash=-3},{'0sF','0sF'}},{{'0sG','0sG'},{bond=2,energy=-5},{'0sH','0sH'}},
{{'0sI','0sI'},{bond=-14,stress=3},{'0sJ','0sJ'}}},f6 end)bc('k11',function()return{'0sK','0sK'},{'0sL','0sL'},{
{{'0sM','0sM'},{bond=12,energy=-14,fame=1},{'0sN','0sN'}},{{'0sO','0sO'},{cash=-4,bond=6},{'0sP','0sP'}},
{{'0sQ','0sQ'},{bond=-10,stress=4},{'0sR','0sR'}}},f6 end)bc('k13',function()return{'0sS','0sS'},{'0sT','0sT'},{
{{'0sU','0sU'},{bond=10,mood=8},{'0sV','0sV'}},{{'0sW','0sW'},{bond=4},{'0sX','0sX'}},
{{'0sY','0sY'},{bond=-12,craft={4,1}},{'0sZ','0sZ'}}},f6 end)bc('k15',function()return{'0sa','0sa'},{'0sb','0sb'},{
{{'0sc','0sc'},{cash=-45,bond=10,kidedu=3},{'0sd','0sd'}},{{'0se','0se'},function(b,i,e3)
local f=gd(i)if f then f.lv=N(f.lv or 0,12,b.skill//2)end
dM({bond=12,energy=-8},i,e3)end,{'0sf','0sf'}},{{'0sg','0sg'},{bond=8},{'0sh','0sh'}}},f6 end)
local function zW(k,an)return function(b,i,e3)local f=gd(i)a.pay('hero','world',k,'family')if f then f.cash=(f.cash or 0)+k end
dM(an,i,e3)end
end
bc('k18',function()return{'0si','0si'},{'0sj','0sj'},{
{{'0sk','0sk'},zW(30*Q,{bond=14,away=1,mood=-4}),{'0sl','0sl'},can=function()return dv(30*Q)end},
{{'0sm','0sm'},{bond=8,away=1,mood=-6},{'0sn','0sn'}},{{'0so','0so'},{bond=-2,mood=4},{'0sp','0sp'}}},f6 end)
bc('k_letter',function()return{'0sq','0sq'},{'0sr','0sr'},{
{{'0ss','0ss'},{bond=8,stress=-8},{'0st','0st'}},{{'0su','0su'},zW(10*Q,{bond=7}),{'0sv','0sv'},can=function()return dv(10*Q)end},
{{'0sw','0sw'},{bond=10,mood=14,energy=-5},{'0sx','0sx'}}},f6 end)local function xb(k)return function(b,i,e3)
local f=gd(i)local aQ=f and L(f.cash or 0,k)or 0
if aQ>0 then f.cash=f.cash-aQ end
a.pay('world','hero',k,'family')end
end
bc('k_help',function()return{'0sy','0sy'},{'0sz','0sz'},{
{{'0s+','0s+'},xb(24*Q),{'0s-','0s-'},{bond=4,mood=8}},{{'0t0','0t0'},xb(4*Q),{'0t1','0t1'},{bond=9,mood=10}}},f6 end)
local rH={who=GV}bc('kin_ill',function()return{'0t2','0t2'},{'0t3','0t3'},{
{{'0t4','0t4'},function(b,i)gx(i,92);E.fx({mood=4})end,{'0t5','0t5'},cost=20*Q,gov=true},
{{'0t6','0t6'},function(b,i)gx(i,80)end,{'0t7','0t7'},cost=25,shown=true,can=yi},{{'0t8','0t8'},function(b,i)gx(i,55);E.fx({mood=-5})end,{'0t9','0t9'}}},rH end)
bc('kin_parcel',function()return{'0tA','0tA'},{'0tB','0tB'},{
{{'0tC','0tC'},{rations=2,mood=14,stress=-8},{'0tD','0tD'}},{{'0tE','0tE'},{rations=2,cash=-8,mood=16,stress=-10},{'0tF','0tF'}}},rH end)
bc('kin_help',function()return{'0tG','0tG'},{'0tH','0tH'},{
{{'0tI','0tI'},{cash=-12,mood=10},{'0tJ','0tJ'}},{{'0tK','0tK'},{energy=-5,stress=3},{'0tL','0tL'}}},rH end)
bc('kin_dead',function()return{'0tM','0tM'},{'0tN','0tN'},{
{{'0tO','0tO'},{cash=-10,stress=6,mood=-14,energy=-10},{'0tP','0tP'}},
{{'0tQ','0tQ'},{mood=-16,stress=4},{'0tR','0tR'}}},{quiet=true}end)bc('kin_house',function()return{'0tS','0tS'},{'0tT','0tT'},{
{{'0tU','0tU'},{},{'0tV','0tV'}},{{'0tW','0tW'},function(b,i)local ab=b.home
if not(ab and ab.own and ab.town==i.c)then return d(-3553)end
local n=T.by.sell_home.run(b,a.st.towns[ab.town])E.fx({mood=-8})return n..' '..d(-3554)
end}},{quiet=true}end)local i_={priv=14*Q,board=24*Q,tut=8*Q}local function cO(i)return i.v end
bc('kn_snob',function()return{'0tZ','0tZ'},{'0ta','0ta'},{
{{'0tb','0tb'},function(b,i)if f2(5,30)then cN(i,10);gD(gd(i),2);return{'0tc','0tc'}end
cN(i,-8);return{'0td','0td'}end},{{'0te','0te'},function(b,i)cN(i,3);gD(gd(i),5);return{'0tf','0tf'}end,cost=cO},
{{'0tg','0tg'},function(b,i)cN(i,-6);return{'0th','0th'}end,{mood=-6}}},f6 end)
bc('kn_night',function()return{'0ti','0ti'},{'0tj','0tj'},{
{{'0tk','0tk'},function(b,i)local f=gd(i);f.sch=nil;cN(i,18);return{'0tl','0tl'}end,{mood=12}},
{{'0tm','0tm'},function(b,i)cN(i,-5);gD(gd(i),2);return{'0tn','0tn'}end,{stress=6}}},f6 end)
bc('kn_gift',function()return{'0to','0to'},{'0tp','0tp'},{
{{'0tq','0tq'},function(b,i)local f=cM(gd(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gD(f,B);gD(f,B)return{'0tr','0tr'}
end,cost=cO},{{'0ts','0ts'},function(b,i)local f=cM(gd(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gD(f,B);cN(i,6)return{'0tt','0tt'}
end,{energy=-16}},{{'0tu','0tu'},function(b,i)cN(i,3);return{'0tv','0tv'}end}},f6 end)bc('kn_fight',function()return{'0tw','0tw'},{'0tx','0tx'},{
{{'0ty','0ty'},function(b,i)cN(i,12);gD(gd(i),1);return{'0tz','0tz'}end,{mood=10}},
{{'0t+','0t+'},function(b,i)cN(i,-6);gD(gd(i),5);return{'0t-','0t-'}end,{fame=3}}},f6 end)
bc('kn_talk',function()return{'0u0','0u0'},{'0u1','0u1'},{
{{'0u2','0u2'},function(b,i)gD(gd(i),4);cN(i,4);return{'0u3','0u3'}end},
{{'0u4','0u4'},function(b,i)cN(i,8);return{'0u5','0u5'}end,{mood=8}}},f6 end)bc('kn_widow',function()return{'0u6','0u6'},{'0u7','0u7'},{
{{'0u8','0u8'},{'0u9','0u9'},{stress=-10,energy=10}},{{'0uA','0uA'},{'0uB','0uB'},{mood=6}}},{quiet=true}end)
bc('kn_far',function()return{'0uC','0uC'},{'0uD','0uD'},{
{{'0uE','0uE'},{'0uF','0uF'},{mood=14}},{{'0uG','0uG'},{'0uH','0uH'},{mood=6}}},{quiet=true}end)
local function pE(b,y,p)local gQ,e8,jh,v1=0,0,0,false
local nm=ra(p)if nm then gQ,jh=7,1 end
for C,f in ipairs(y.kids)do
if not f.away then
local i=fb(f)if f.sch~=3 then
jh=jh+1
if i<7 then gQ,e8=gQ+3,e8+20 elseif i<16 then gQ,e8=gQ+5,e8+30 else gQ,e8=gQ+3,e8+10 end
end
if i<3 then v1=true end
if i<=18 then e8=e8+(f.sch==2 and i_.priv or f.sch==3 and i_.board or 0)+(f.tut and i_.tut or 0)end
end
end
local ab=b.home
if ab and ab.rent and jh>0 then
local c=a.st.towns[ab.town]if w.isOpen(c,ab.plot)then e8=e8+w.rentAt(c,ab.plot)*L(jh,4)//5 end
end
local aA=0
if nm and not v1 and p.work>0 then
local c=a.st.towns[p.town]if w.isOpen(c,p.work)then aA=w.wage(c,af.tier[tonumber(w.at(c,p.work).tiers:sub(1,1))].pay)end
end
local mQ=0
for C,f in ipairs(y.kids)do mQ=mQ+to(b,f)end
return gQ,e8,aA,mQ
end
fq.costs=pE
local function Dy(b,y,p)local gQ,e8,aA=pE(b,y,p)if aA>0 then wU(a.st.towns[p.town],p.work,aA)end
for C,f in ipairs(y.kids)do if f.work then wU(a.st.towns[f.wt],f.work,to(b,f))end end
if gQ==0 and e8==0 then y.bad=nil;return end
local lw=L(gQ,N(0,b.stock-2))b.stock=b.stock-lw
local bK=e8+(gQ-lw)*10
local dI=L(bK,N(0,b.cash))a.pay('hero',{b.town,'biz'},dI,'family')if dI>=bK then y.bad=nil;return end
local fu=false
for C,f in ipairs(y.kids)do if not f.away then f.bond=N(0,f.bond-3);fu=true end end
if p then p.love=N(0,p.love-3)end
E.fx({mood=-6})y.bad=(y.bad or 0)+1
if fu then a.news({'0uI','0uI'},0)end
if y.bad>=3 then
local di=false
for C,f in ipairs(y.kids)do if f.sch or f.tut then f.sch,f.tut,di=nil,nil,true end end
if di then a.news({'0uJ','0uJ'},0)end
y.bad=nil
end
end
local iZ={1,3,5,7,9,11,13,15,18}local fS={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}
local function gp()local q,b=a.st,W()if not b or b.dead then return end
local y,p=ag(),fK()if y.m and not p then
y.m,y.want=nil,nil
if b.sex~=2 then y.due=nil end
local cm=q.scenes
if cm then for j=#cm,1,-1 do if cm[j].a.p then table.remove(cm,j)end end end
aM('kn_widow',{})
end
for k=1,2 do
local I,g='k'..k,j3(k)if g then y[I]=g.town
elseif y[I]then
aM('kin_dead',{kin=k,f=k==1,c=y[I]})y[I]=nil
if not y.k1 and not y.k2 and y.hk and b.home and b.home.own then aM('kin_house',{c=b.home.town})end
end
end
y.hk=b.home and b.home.kin and true or nil
if not p and#y.kids==0 and not y.k1 and not y.k2 then return end
Dy(b,y,p)if p then
local jl,fT=q.day-(p.seen or 0),p.town~=b.town
if jl>21 or(fT and jl>10)then p.love=N(0,p.love-(fT and 3 or 2))elseif p.mate>=2 and p.love<90 then p.love=p.love+1 end
if p.rel<40 then p.rel=40 end
p.last=q.day
local nm=ra(p)if nm then p.home=b.home.plot end
local i={p=1,f=p.f}if p.love<=12 and aM('leaving',i)then return end
if p.mate==2 and p.love>=75 and not p.asked and nm and aM('wedding',i)then p.asked=q.day;return end
if p.asked and q.day-p.asked>120 then p.asked=nil end
if q.day%28==0 and y.want and not y.due and nm and p.love>=50 and p.f~=(b.sex==2)and#y.kids<6
and(p.f and p.age or E.age())<45 and a.rnd(4)==1 then
y.due,y.want=q.day+250+a.rnd(25),nil
aM('expecting',i)end
end
if y.due and q.day>=y.due and(not p or ra(p))and aM('born',{f=a.rnd(2)==1,i=a.rnd(12)})then y.due=nil;return end
for j,f in ipairs(y.kids)do
local i=fb(f)for C,ad in ipairs(iZ)do
if i>=ad and f.done<ad and not f.away then
if i>ad+1 then f.done=ad
elseif aM('k'..ad,{k=j,f=f.f})then f.done=ad;return
else break end
end
end
end
if not c6()then return end
if#y.kids>0 and q.day>=(y.kn or 0)and a.rnd(3)==1 then
local aF={}for j,f in ipairs(y.kids)do
local i=fb(f)if not f.away then
if f.sch==2 then aF[#aF+1]={'kn_snob',j,26*Q}elseif f.sch==3 then aF[#aF+1]={'kn_night',j}end
if i>=8 and i<=16 then aF[#aF+1]={'kn_gift',j,20*Q};aF[#aF+1]={'kn_fight',j};aF[#aF+1]={'kn_talk',j}end
end
end
local u=aF[1]and aF[a.rnd(#aF)]if u and u[1]~=y.lastKn and aM(u[1],{k=u[2],f=y.kids[u[2]].f,v=u[3]})then y.lastKn,y.kn=u[1],q.day+70+a.rnd(90);return end
end
if q.day<y.gap then return end
local aF={}if ra(p)then for C,n in ipairs(fS)do aF[#aF+1]={n,{p=1,f=p.f}}end end
for j,f in ipairs(y.kids)do
if f.away and fb(f)>=18 then aF[#aF+1]={(f.bond>=60 and b.cash<40*Q)and'k_help'or'k_letter',{k=j,f=f.f}}end
end
if not(b.home and b.home.kin)then
for k=1,2 do
local g=j3(k)if g and not g.sick then
local l=a.hash(q.seed,q.day,k)%4
aF[#aF+1]={g.age>=62 and l<2 and'kin_ill'or l%2==1 and'kin_parcel'or'kin_help',{kin=k,f=k==1,c=g.town}}end
end
end
if#aF>0 and a.rnd(3)==1 then
local u=aF[a.rnd(#aF)]if u[1]~=y.last then
local B7=u[1]=='kin_ill'and a.Household.bills(j3(u[2].kin))if B7 or aM(u[1],u[2])then y.last,y.gap=u[1],q.day+26+a.rnd(24)end
end
end
end
a.on('week',gp)a.on('year',function()local y=a.st.fam
if not y or W().dead then return end
for C,f in ipairs(y.kids)do
cM(f)local i=fb(f)if i>=6 and i<=18 and not f.away then
local function v(k,B)if a.rnd(100)<=k then gD(f,B)end end
if f.sch==2 then v(48,4);v(40,5)elseif f.sch==3 then v(45,4);v(45,2);f.bond=N(0,f.bond-4)elseif(f.edu or 1)>=2 then v(22,4)end
if f.tut then v(60,4)end
if f.bond>=70 then v(18,a.rnd(6))end
end
if f.sch and i>17 then f.sch=nil end
if f.tut and i>18 then f.tut=nil end
end
end)local uT=_.year
_.year=function()local q=a.st
for C,g in ipairs(q.hero.pp)do
if g.sick and g.kin then g.age=250 end
if g.mate and g.mate>=2 and g.work==0 then g.work=uP(q.towns[g.town],g.n+q.day)end
end
return uT()end
function fq.heirs()local y,F=ag(),{}for j,f in ipairs(y.kids)do if fb(f)>=1 then F[#F+1]=j end end
table.sort(F,function(i,e)return y.kids[i].b<y.kids[e].b end)local p=fK()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
local function wK()local q=a.st
local l=a.hash(q.seed,q.hero.dead and q.hero.dead.day or q.day,71)local v={f=l%2==0,n=l//2%12+1,age=18+l//24%12,st={}}for B=1,6 do v.st[B]=2+a.hash(l,B,9)%5 end
return v
end
local function Gc(ah,d7)local n=ah:match('%S+$')or''
if a.ru then
local aI=n:gsub('а$','')if aI:match('ов$')or aI:match('ев$')or aI:match('ёв$')or aI:match('ин$')then n=d7 and aI..'а'or aI end
local vT=n:match('^(.*)ский$')or n:match('^(.*)ская$')if vT then n=vT..(d7 and'ская'or'ский')end
end
return n
end
function fq.continueAs(j)local q,az,y=a.st,a.st.hero,ag()if not az.dead then return false end
local p=fK()local f=type(j)=='number'and y.kids[j]or nil
local bx=j=='far'and wK()or nil
if not(f or bx or j=='sp'and p)then return false end
local ki,fd=a.Household.share(j)
local dp=0
if f then cM(f);dp=N(0,16-fb(f));q.day=q.day+dp*336 end
local aw=f or bx or p
local bg=f and fb(f)or aw.age
local d7=aw.f and true or false
local ab=az.home
if ab and not w.isOpen(q.towns[ab.town],ab.plot)then ab=nil end
if ab and ab.kin then ab={town=ab.town,plot=ab.plot,rent=true,owe=0}end
local aN=ab and ab.town or az.town
local b={town=aN,age0=bg,day0=q.day,cash=az.cash,bank=az.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=az.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=az.seen or{},shifts=0,hurt={},
sex=d7 and 2 or 1,n=aw.n,s=az.s or az.fam or 1,fam=az.fam,traits={},home=ab,born=aN,things=az.things,fame=az.fame}b.seen[aN]=true
if az.name then fO.f,fO.n=d7,aw.n;b.name=c5(fO)..' '..Gc(az.name,d7)end
local oE={}if f then
b.look,b.stats=oh(f),f.st
b.edu=V((f.edu or 1)-1,0,3)b.skill=V((f.lv or 5)+N(0,bg-18)*2,5,60)if p and p.mate>=2 and p.age+dp<80 then
p.age,p.kin,p.rel,p.last=p.age+dp,p.f and 1 or 2,80,q.day
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
b.pp[1]=p
end
for B,D in ipairs(y.kids)do
if B~=j then
local g={f=D.f,n=D.n,s=b.s,age=fb(D),town=aN,rel=V(40+D.bond//3,40,80),met=q.day,lent=0,home=ab and ab.plot or 0,work=0,look=oh(D)}g.sibling=true
g.contest=az.testament and(az.testament[B]or 0)<(az.testament[j]or 0)or nil
b.pp[#b.pp+1]=g
if g.age>=16 then oE[#oE+1]=g end
end
end
elseif bx then
b.look,b.stats=a.Face.random(b.sex,bx.n*131+bx.age),bx.st
b.skill=10+(bg-18)*2
else
b.look,b.stats,b.s=ty(p),tB(p),p.s or b.s
b.name=nil
b.skill=V(10+(bg-18),10,50)
for C,g in ipairs(az.pp)do if g~=p and not g.kin then g.rel=N(10,g.rel*8//10);b.pp[#b.pp+1]=g end end
end
a.Legacy.bequeath(az,b,dp)a.Archive.inherit(az,b)q.mil=nil
for C,g in ipairs(b.pp)do g.course,g.grad,g.lessons,g.discuss=nil,nil,nil,nil end
b.accounts,b.booksFrom={},q.day
q.hero=b
a.Bio.init(q)if b.health>E.top()then b.health=E.top()end
local wT=f and 20 or bx and 50 or 10
a.pay('hero',{aN,'gov'},b.cash//100*wT,'estate')a.pay('bank',{aN,'gov'},b.bank//100*wT,'estate')a.Household.split(b,aN,ki,fd)
if f and(f.cash or 0)>0 then a.pay('world','hero',f.cash,'estate')end
q.fam={kids=j=='sp'and y.kids or{},gap=q.day+30,gen=y.gen+(j=='sp'and 0 or 1)}q.scenes={}a.news({'0uK','0uK'},0,bg)
if dp>0 then a.news({'0uL','0uL'},0,dp)end
if a.Story then a.Story.start('legacy',aN)end
if j=='sp'then aM('kn_widow',{})elseif bx then aM('kn_far',{})end
if a.Map then a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
a.fire('begin')a.Pulse.inherit(az,b,f,bx,oE)a.save()s.home('hero')return true
end
local ml={{'0uM','0uM'},{'0uN','0uN'},{'0uO','0uO'}}local AM={{'0uP','0uP'},{'0uQ','0uQ'},{'016','016'},{'017','017'}}
local rC={{'0uR','0uR'},{'015','015'},{'016','016'},{'017','017'}}local function qf(f)if f.sch and fb(f)<=17 and not f.away then return f.sch==2 and d(-3612)or d(-3613)end
return G((f.away or fb(f)>=18)and rC[f.edu or 1]or AM[f.edu or 1])end
local function mr(t,h,m,r,x)t:rect(h,m,r,12)x=(r-4)*V(x,0,100)//100
if x>0 then s.fill(h+2,m+2,x,8)end
end
local function dp(k)return a.F(d(-3614),k)end
local function rm(o)return a.money(o)..d(-818)end
local function Ee(e,b,y,p)local q=a.st
local bo=p.town==b.town
local bx=not bo and _.name(p)..d(-3615)..w.name(q.towns[p.town])..'.'e[#e+1]={'b',d(-3616),function()a.pay('hero',{b.town,'biz'},3*Q,'family')
q.min=q.min+120
p.eve,p.seen,p.last=q.day,q.day,q.day
p.love=V(p.love+5,0,100)E.fx({mood=13})a.note(d(-3617))end,a.span(120)..' · '..a.money(3*Q),bx or p.eve==q.day and d(-3618)or q3(120)or dv(3*Q)or nil}
local c=E.town()e[#e+1]={'b',bo and d(-3619)or d(-3620),function()a.pay('hero',{b.town,'biz'},8*Q,'family')p.gift,p.seen=q.day,q.day
p.love=V(p.love+8,0,100)a.note(d(-3621))
end,a.money(8*Q),(p.gift or-9)>q.day-7 and d(-3622)or not(w.has(c,'goods')or w.has(c,'food'))and d(-461)or dv(8*Q)or nil}
if p.mate==1 then
e[#e+1]={'b',d(-3623),function()p.mate,p.love,p.home=2,V(p.love+6,0,100),b.home.plot
a.news({'0ue','0ue'},0,_.pairs(p))end,nil,not(bo and iE())and d(-3625)or p.love<60 and d(-3626)or nil}
else
if not bo and iE()then
e[#e+1]={'b',d(-3627),function()a.pay('hero',{b.town,'biz'},15*Q,'family')p.town,p.home,p.work=b.town,b.home.plot,uP(c,p.n+q.day)p.love,p.seen=p.love-5,q.day
a.news({'0ui','0ui'},0,w.pair(c))
end,a.money(15*Q),p.love<50 and d(-3629)or dv(15*Q)or nil}end
if p.f~=(b.sex==2)then
e[#e+1]={'b',y.due and d(-3630)or y.want and d(-3631)or d(-3632),function()
if y.due then a.note(d(-3633)..N(1,(y.due-q.day)//7))else y.want=not y.want or nil end
end}end
end
e[#e+1]={'b',d(-3634),function()s.ask(d(-3635),d(-3636),d(-3634),function()h3({'0ur','0ur'})end)end}
end
as.family=function()local q,b,y=a.st,W(),ag()local p=fK()local e=as.tree()table.insert(e,2,{'g',{d(-3638),s.link('legacy')},{d(-3639),s.link('testament')}})e[1]={'h',d(-972)..(y.gen>1 and' · '..d(-3640)..y.gen or'')}
if p then
e[#e+1]={'bar',_.name(p)..d(-3641),p.love}Ee(e,b,y,p)else
e[#e+1]={'t',d(-3642)}
e[#e+1]={'b',d(-985),s.link('people')}end
for j=6,#y.kids do
local f=y.kids[j]e[#e+1]={'b',iI(f)..', '..fb(f),function()s.go('kid',j)end,f.away and d(-3643)or d(-3644)}end
local gQ,e8,aA,mQ=pE(b,y,p)
if gQ+e8+aA+mQ>0 then
e[#e+1]={'s',a.F(d(-3645),a.money(e8),(gQ+1)//2)}if aA+mQ>0 then
local a3={}if aA>0 then a3[1]=a.F('{1} — {2}',c5(p),a.money(tM(a.st.towns[p.town],aA)))end
for C,f in ipairs(y.kids)do if f.work then a3[#a3+1]=a.F('{1} — {2}',G(xH(f)),a.money(tM(a.st.towns[f.wt],to(b,f))))end end
e[#e+1]={'s',d(-3646)
..table.concat(a3,', ')..'.'}end
if y.kids[1]then e[#e+1]={'s',d(-3647)}end
end
local c=E.town()if w.has(c,'heal2')and#y.kids<5 and iE()and(b.home.own or p and p.mate>=2)then
e[#e+1]={'b',d(-3648),function()y.adopt=q.day
local d7=a.rnd(2)==1
aM('adopt',{nm=s0(d7,a.rnd(12)),f=d7,m=3+a.rnd(6)})end,a.money(25*Q),y.adopt and q.day-y.adopt<30 and d(-3649)or nil}
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0FC','0FC'},'family'}as.kid=function(j)local q,b,y=a.st,W(),ag()local f=y.kids[j]if not f then return{{'h',d(-972)}}end
cM(f)local i=fb(f)local e={{'h',iI(f)..', '..i},{'s',(f.f and d(-3650)or d(-3651))..string.format('%02d.%02d.%d',f.b%28+1,f.b%336//28+1,q.y0+f.b//336)},
{'img',134,function(t,h,m)s.round(h,m,116,128)a.Face.draw(t,h+4,m+6,1.08,oh(f),i,f.bond>=60 and 1 or f.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3346)..f.bond..'/100',18)mr(t,h+128,m+28,320,f.bond)local n=i<7 and d(-3652)or d(-3653)..qf(f)..'.'
if f.lv then n=n..' '..d(-3654)..f.lv..'/100.'end
local cH=s.wrap(n,17,318)for k=1,L(#cH,4)do s.text(h+128,m+48+(k-1)*21,cH[k],17)end
end},{'s',d(-3655)..G(u3[f.ch])},{'img',84,function(t,h,m)
for B=1,6 do
local dg,dn=h+(B-1)%2*232,m+(B-1)//2*26
s.text(dg,dn,G(E.STATS[B][1]),16)t:rect(dg+138,dn+5,62,10)s.fill(dg+140,dn+7,58*f.st[B]//7,6)s.bold(dg+206,dn,tostring(f.st[B]),16)end
end}}if not f.away and i<18 then
e[#e+1]={'b',d(-3656),function()s.go('parenting',j)end,a.Household.style(f)}
end
if f.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{b.town,'gov'},3,'family')q.min=q.min+30
f.mail,f.bond=q.day,V(f.bond+4,0,100)a.note(d(-3657))end,a.span(30)..' · '..a.money(3),(f.mail or-9)>q.day-7 and d(-3658)
or not w.has(E.town(),'mail')and d(-461)or q3(30)or dv(3)or nil}if i>=18 then
local K=V(b.cash//10,10*Q,50000*Q)e[#e+1]={'b',d(-3659),function()
a.pay('hero','world',K,'family')f.cash,f.sent,f.bond=(f.cash or 0)+K,q.day,L(100,f.bond+7)a.note(iI(f)..': '..d(-3660)..a.money(K)..d(-3661))
end,a.money(K),(f.sent or-99)>q.day-60 and iI(f)..': '..d(-3662)or dv(K)or nil}e[#e+1]={'r',d(-3663),a.money(f.cash or 0)}end
elseif f.sch~=3 then
local function At(aG,dw,a8)return function()q.min=q.min+aG;f.day=q.day;E.fx({energy=-dw});a8()end,not(iE()or not b.home)and d(-3664)or f.day==q.day and d(-3665)
or b.energy<dw+5 and d(-1447)or q3(aG)or nil
end
local a8,aj=At(60,4,function()f.bond=V(f.bond+4,0,100)E.fx({mood=10})local B=a.rnd(6)local co=a.rnd(14)==1 and gD(f,B)a.note(d(-3657)..(co and' '..G(E.STATS[B][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3666)or d(-3667),a8,a.span(60),aj}if i>=8 then
a8,aj=At(120,10,function()f.lv=L(N(5,b.skill*7//10),(f.lv or 0)+1)f.bond=V(f.bond+2,0,100)a.note(d(-975)..': '..f.lv..'/100')
end)e[#e+1]={'b',d(-3668),a8,a.span(120),aj}end
end
if not f.away then e[#e+1]={'b',d(-3669),function()s.go('upbring',j)end}end
e[#e+1]={'s',d(-3670)}
return e
end
as.upbring=function(j)local b,y=W(),ag()local f=y.kids[j]if not f then return{{'h',d(-972)}}end
local i=fb(f)local C,e8=pE(b,y,fK())local ah=iI(f)local function oC(n)return function()local c=b.home and a.st.towns[b.home.town]or E.town()
local al=n==2 and i_.priv or n==3 and i_.board or 0
local aj=(i<7 and d(-3671))or(i>17 and d(-3672))or(n<3 and not w.has(c,'study1')and d(-3673))
if aj then a.note(ah..': '..aj);return end
if al>0 and b.cash<al*4 then a.note(dv(al*4));return end
f.sch,f.edu=n>1 and n or nil,N(f.edu or 1,2)a.note(ah..': '..(n==3 and d(-3674)
or n==2 and d(-3675)or d(-3676)))end
end
local e={{'h',d(-3677)..ah},{'s',d(-3678)..rm(e8)},
{'gap',6},{'t',d(-3679)},{'b',d(-3680),oC(1),d(-3681)},{'b',d(-3682),oC(2),rm(i_.priv)},{'b',d(-3683),oC(3),rm(i_.board)},{'s',a.F(d(-3684),i<7 and d(-3685)or qf(f))..' '..d(-3686)},
{'gap',6},{'t',d(-3687)},{'b',f.tut and d(-3688)or d(-3689),function()if not f.tut and(i<6 or i>18)then a.note(ah..': '..d(-3690));return end
if not f.tut and b.cash<i_.tut*2 then a.note(dv(i_.tut*2));return end
f.tut=not f.tut or nil
a.note(ah..': '..(f.tut and d(-3691)or d(-3692)))
end,rm(i_.tut)}}return e
end
local function dt(t,h,m,r,b,i,e,a8)if a8 then s.round(h,m,r,b);s.hit(h,m,r,b,a8)else t:rect(h,m,r,b)end
s.bold(h+5,m+3,i,17)if e then s.text(h+5,m+24,e,15)end
end
as.tree=function()local b,y=W(),ag()local p=fK()local co={}
for k=1,2 do co[#co+1]=j3(k)end
local fu=y.kids
local k=L(5,#fu)local e={{'h',d(-3693)..(y.gen>1 and' · '..d(-3640)..y.gen or'')},{'img',(co[1]and 80 or 0)+56+(k>0 and 100 or 0),function(t,C,m)local dd=118
if co[1]then
local r=464//#co
s.text(14,m,d(-3694),16);m=m+22
for j,g in ipairs(co)do
local h=8+(j-1)*r
dt(t,h,m,r-18,46,_.name(g),dp(g.age))if j<#co then t:line(h+r-18,m+23,h+r,m+23)end
end
dd=8+(#co-1)*r+(r-18)//2
t:line(dd,m+46,dd,m+58);m=m+58
end
t:line(dd,m,118,m);t:line(118,m,118,m+4);m=m+4
dt(t,8,m,220,48,E.name(b),dp(E.age())..d(-3695))if p then
dt(t,252,m,220,48,_.name(p),dp(p.age)..' · '..(p.mate<3 and G(ml[p.mate])or p.f and d(-3696)or d(-3697)),function()s.go('person',p)end)
t:line(228,m+21,252,m+21);t:line(228,m+27,252,m+27)else s.text(256,m+14,d(-3698),17)end
m=m+48
if k==0 then return end
local r=464//k
local a0=p and 240 or 118
t:line(a0,m,a0,m+12);t:line(8+r//2-4,m+12,8+(k-1)*r+r//2-4,m+12)m=m+12
for j=1,k do
local f,h=fu[j],8+(j-1)*r
local bb=h+r//2-4
t:line(bb,m,bb,m+8)dt(t,h,m+8,r-8,k<=3 and 66 or 48,iI(f),dp(fb(f)),function()s.go('kid',j)end)if k<=3 then s.text(h+5,m+52,fb(f)<7 and d(-3644)or qf(f),14)end
end
end}}a.Pulse.tree(e,b)
if#fu>5 then e[#e+1]={'s',d(-3699)..(#fu-5)..d(-3700)}end
if k==0 then
e[#e+1]={'t',p and d(-3701)
or d(-3702)}end
return e
end
s.bare.heir=true
as.heir=function()local q,b,y=a.st,W(),ag()local e={{'h',d(-3703)},
{'t',d(-3704)},{'gap',6}}
if not b.dead then return e end
local p=fK()for C,j in ipairs(fq.heirs())do
local f=type(j)=='number'and y.kids[j]or nil
local bx=j=='far'and wK()or nil
local lX=f and cM(f).st or bx and bx.st or tB(p)local bg=f and fb(f)or bx and bx.age or p.age
local ah
if f then ah=iI(f)elseif bx then fO.f,fO.n=bx.f,bx.n;ah=c5(fO)else ah=_.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if lX[h]==lX[H]then return h<H end return lX[h]>lX[H]end)if b.testament then
local br,fd=a.Household.share(j)
e[#e+1]={'r',d(-3705),br..'/'..fd}end
local function un(B)return G(E.STATS[B][1])end
e[#e+1]={'img',116,function(t,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()fq.continueAs(j)end)s.bold(h+12,m+7,ah..', '..bg,21)
s.text(h+290,m+10,f and(f.f and d(-3706)or d(-3707))or bx and d(-3708)or p.f and d(-3696)or d(-3697),17)s.text(h+12,m+35,f and(bg<7 and d(-3644)or qf(f))or bx and d(-3709)or d(-3710),17)
s.text(h+12,m+58,un(D[1])..' '..lX[D[1]]..' · '..un(D[2])..' '..lX[D[2]]..' · '..d(-3711)..a.lower(un(D[6]))..' '..lX[D[6]],16)s.text(h+12,m+81,f and G(u3[f.ch])..((f.cash or 0)>0 and d(-3712)..a.money(f.cash)or'')or bx and d(-3713)or d(-3714),16)
s.chevron(h+432,m+46)end}end
return e
end
local nR=as.dead
as.dead=function()local e=nR()if a.st and a.st.hero and a.st.hero.dead then
table.insert(e,#e,{'b',d(-3703),s.link('heir')})end
return e
end
end
do
local a=Sim
local sR={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function DJ(i,e)return tostring(i)<tostring(e)end
local function cB(x,F,i8)if#F>=192 then
i8[#i8+1]=table.concat(F)for j=#F,1,-1 do F[j]=nil end
end
local l_=type(x)
if l_=='number'then F[#F+1]=string.format('%d',x)elseif l_=='boolean'then F[#F+1]=x and'T'or'F'elseif l_=='string'then F[#F+1]='"'..x:gsub('[\\"\n]',sR)..'"'elseif l_=='table'then
F[#F+1]='{'local k=0
while x[k+1]~=nil do k=k+1 end
for j=1,k do cB(x[j],F,i8);F[#F+1]=','end
local e2
for f in pairs(x)do if not(math.type(f)=='integer'and f>=1 and f<=k)then e2=e2 or{};e2[#e2+1]=f end end
if e2 then
table.sort(e2,DJ)for C,f in ipairs(e2)do
if type(f)=='string'then assert(f:match('^[%a_][%w_:]*$'),'invalid save key: '..f)
else assert(math.type(f)=='integer','invalid save index')end
F[#F+1]=type(f)=='number'and'['..f..']='or f..'='cB(x[f],F,i8);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..l_)end
end
function a.dump(x)local F,i8={},{}
cB(x,F,i8)local ei=table.concat(F)if#i8==0 then return ei end
i8[#i8+1]=ei
return table.concat(i8)end
local function dx(n,j)local o=n:sub(j,j)if o=='{'then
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
local x
x,j=dx(n,j)if I then c[I]=x else k=k+1;c[k]=x end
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
function a.parse(n)local c,j=dx(n,1)assert(j==#n+1,'trailing save data')return c
end
local kr,mb,nz='sim.txt','simb.txt','simhead.txt'local oD,jS,hu
local function lU(ah)local ac,n=pcall(ctx.storage.read,ctx.storage,ah)if ac and type(n)=='string'then return n end
end
function a.writeFile(ah,hU)if not hU then return false end
local ac,gI,b8=pcall(ctx.storage.write,ctx.storage,ah,hU)return ac and gI~=false and not(gI==nil and b8)and lU(ah)==hU
end
local function ws(n,k)local x,j=k,1
while j+15<=#n do
local i,e,o,v=string.unpack('<i4i4i4i4',n,j)x=((((x*33+i)*33+e)*33+o)*33+v)&0xffffffff
j=j+16
end
for B=j,#n do x=(x*33+n:byte(B))&0xffffffff end
return(x~(x>>16))&0x7fffffff
end
local function oq(n)if type(n)~='string'or n:sub(1,3)~='S1{'then return end
if n:sub(-1)=='}'then return 0 end
local k=tonumber(n:match('\n#(%d+)$'))if k and math.type(k)=='integer'and k<2147483647 then return k end
end
local function st()local i,e=lU(kr),lU(mb)local h,m=oq(i)or-1,oq(e)or-1
oD=math.max(oD or 0,h,m)if m>h then return e,mb,i,kr end
return i,kr,e,mb
end
local function sA(n)local k=oq(n)if not k then return end
local CZ,K=n:match('()\n!(%d+)\n#%d+$')
local eY=n:sub(3,(CZ or n:find('\n#%d+$')or#n+1)-1)if K and ws(eY,k)~=tonumber(K)then return end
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
for C,pP in ipairs(q.diary or{})do if type(pP)~='table'then return end end
a.fire('decode',q)return q,eY
end
function a.saved()if not(ctx and ctx.storage)then return end
if jS then return lU(jS)end
local i=st()if oq(i)then return i end
end
local function uE()
local b=a.st.hero
hu={name=b.name,n=b.n,s=b.s,sex=b.sex,age=a.Hero.age(),year=a.year()}local hU=a.dump(hu)if lU(nz)~=hU and not a.writeFile(nz,hU)then
pcall(ctx.storage.remove,ctx.storage,nz)if a.Log then a.Log.err('save','header write failed')end
end
end
function a.saveTitle()if not(ctx and ctx.storage)then return end
if hu==nil then
local n=lU(nz)local ac,b=pcall(a.parse,n or'')if ac and type(b)=='table'and type(b.age)=='number'and type(b.year)=='number'then hu=b
elseif n and n:sub(1,1)~='{'then hu=n
else hu=a.saved()and''or false end
end
if not hu then return end
if type(hu)=='table'then
local ac,ah=pcall(a.Hero.name,hu)return ac and type(ah)=='string'and ah..', '..hu.age..' · '..hu.year or''end
local ds,dw=hu:match('^([^\n]*)\n?(.*)$')
return not a.ru and dw~=''and dw or ds
end
function a.prepareSave()if jS or not(ctx and ctx.storage)then return end
local i,y,e,t=st()if oq(i)then
local ac,q=pcall(sA,i)if not ac and tostring(q):find('memory',1,true)then error(q,0)end
jS=ac and q and y or t
elseif e then jS=t end
end
local function wx(eY)a.prepareSave()local j0=jS==mb and kr or mb
local k=oD+1
local hU='S1'..eY..'\n!'..ws(eY,k)..'\n#'..k
if not a.writeFile(j0,hU)then return false end
oD,jS=k,j0
return true
end
local function Fx()a.fire('beforeSave')a.st.build=a.ver
local eY=a.dump(a.st)a.collect()return wx(eY)end
local function wY(b8)a.saveError=true
a.note(a.L('Не удалось сохранить игру. Проверьте свободное место и повторите.','Save failed. Check free space and try again.'))
if a.Log then a.Log.err('save',b8 or'write failed')end
return false
end
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local ac,gI=pcall(Fx)if not ac or not gI then return wY(gI)end
a.saveError=nil
uE()a.fire('saved')if a.Log then a.Log.keep()end
return true
end
function a.readFile(ah)if not(ctx and ctx.storage)then return end
local ar,pn,zw
for C,y in ipairs({ah,ah..'b'})do
local n=lU(y)if n then
local f=tonumber(n:match('\n#(%d+)$'))or 0
local d9,c=pcall(a.parse,(n:gsub('\n#%d+$','')))if d9 and type(c)=='table'and(not pn or f>pn)then ar,pn,zw=c,f,y end
end
end
return ar,pn,zw
end
function a.keepFile(ah,eY)if not(ctx and ctx.storage)then return false end
local C,k,y=a.readFile(ah)
local ac=a.writeFile(y==ah..'b'and ah or ah..'b',eY..'\n#'..((k or 0)+1))if not ac and a.Log then a.Log.err('save',ah..' write failed')end
return ac
end
local function xz(q)a.fire('load',q)if q.build~=a.ver then q.news={}end
a.W.size(q.sz)a.st,a.W.own,a.W.graph,a.Town.cache=q,nil,nil,{}
a.W.riv,a.W.nets=nil,nil
if a.Map then a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
if a.TownArt then a.TownArt.forget()end
a.W.reach(-1)a.saveError,a.recovered=nil,nil
return true
end
function a.restore(n)if not(ctx and ctx.storage)then return false end
local ac,q,eY=pcall(sA,n)if not ac or not q then return false end
if not wx(eY)then return wY()end
xz(q)uE()return true
end
function a.load()if not(ctx and ctx.storage)then return false end
local i,y,e,t=st()for j=1,2 do
if i then
local ac,q=pcall(sA,i)
if ac and q then
jS=y
xz(q)uE()if j==2 then
a.recovered=a.L('Загружена резервная копия.','Loaded the backup save.')a.note(a.recovered)end
return true
end
if a.Log then a.Log.err('load','invalid '..y)end
end
i,y=e,t
end
return false
end
function a.forget()
if ctx and ctx.storage then
for C,ah in ipairs({kr,mb,nz})do pcall(ctx.storage.remove,ctx.storage,ah)end
end
oD,jS,hu=nil,nil,false
a.fire('forgot')end
end

end}
