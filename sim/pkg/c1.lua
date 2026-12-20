return{function()
do
Sim={ver='0.34.1',ru=true}local a=Sim
function a.clamp(y,i,e)if y<i then return i elseif y>e then return e end return y end
function a.memKB()local ag,y=pcall(function()return ctx.gc:count()end)if ag and type(y)=='number'then return math.floor(y/1024)end
return collectgarbage and math.floor(collectgarbage('count'))or 0
end
function a.collect()if not pcall(function()ctx.gc:collect()end)and collectgarbage then collectgarbage()end
end
local u5,jC,r8='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local pn={}for k=1,#u5 do pn[u5:byte(k)]=k-1 end
local function tV(m,k,j)local y=0
for f=k,k+j-1 do y=y*64+pn[m:byte(f)]end
return y
end
local function By(pO,j)local k=j//8*20+1
local dS=tV(pO,k,4)k=k+4
local es=k+(j%8)*2
for f=k,es-1,2 do dS=dS+pn[pO:byte(f)]*64+pn[pO:byte(f+1)]end
return dS,dS+tV(pO,es,2)end
local function vC(e)if e.rd then pcall(e.rd.close,e.rd);e.rd=nil end
e.all=ctx.package:read(e.name..'.txt')if type(e.all)~='string'then error('no texts: '..e.name,0)end
if e.name~='decks'then a.bankMode,a.bankBytes='whole',#e.all end
end
local function vB(ai)local g=ctx.package
local e={name=ai,idx=g and g:read(ai..'idx.txt'),cache={},n=0}if type(e.idx)~='string'then error('no texts: '..ai,0)end
local ag,g2=pcall(g.open_text,g,ai..'.txt')if ag and g2 then
local dM,aB=pcall(function()g2:seek(0);return g2:read_line()end)
if dM and type(aB)=='string'and aB:gsub('[\r\n]+$','')=='OK17'then e.rd=g2 else pcall(g2.close,g2)end
end
if not e.rd then vC(e)end
return e
end
local function rL(j,n8)local e
if n8 then
if not r8 then r8=vB('decks');a.decksOpen=true end
e=r8
else
local ai=a.ru and'ru'or'en'if not jC or jC.name~=ai then
if jC then
if jC.rd then pcall(jC.rd.close,jC.rd)end
jC=nil;a.collect()end
a.bankMode,a.bankBytes='line',nil
jC=vB(ai)end
e=jC
end
local m=e.cache[j]if m then return m end
local dS,dv=By(e.idx,j)if e.rd then
local ag,aB=pcall(function()e.rd:seek(dS);return e.rd:read_line()end)if ag and type(aB)=='string'then
aB=aB:gsub('[\r\n]+$','')if#aB==dv-dS-1 then m=aB end
end
if not m then vC(e)end
end
if not m then m=e.all:sub(dS+1,dv-1)end
if m:find('\1',1,true)then m=m:gsub('\1','\n')end
if n8 then return m end
if e.n>=100 then e.cache,e.n={},0 end
e.cache[j],e.n=m,e.n+1
return m
end
local function qg(m,k)local o=m:sub(k,k)if o=='@'then
local eo=m:sub(k+1,k+4)return{eo,eo},k+5
end
if o=='{'then
local b,j={},0
k=k+1
while true do
o=m:sub(k,k)if o=='}'then return b,k+1 end
if o=='='then
local f,y
f,k=qg(m,k+1)y,k=qg(m,k)b[f]=y
else
local y
y,k=qg(m,k)j=j+1;b[j]=y
end
end
elseif o=='"'then
local B=m:find('"',k+1,true)local y=m:sub(k+1,B-1)if y:find('\2',1,true)then y=y:gsub('\2','"')end
return y,B+1
elseif o=='T'then return true,k+1
elseif o=='F'then return false,k+1
end
local B=m:find(';',k,true)return math.tointeger(tonumber(m:sub(k,B-1))),B+1
end
local tE,fr,kH={},{},1
local ne={}ne.__index=ne
function ne:get(f,FC)local k=f
if type(f)~='number'then k=self.keys and self.keys[f]end
if self.raw then return self.raw[f]end
if not k or k<1 or k>self.total then return nil end
local I=self.base+k-1
local y=tE[I]if y then return y end
y=qg(rL(I,true),1)if FC then return y end
if fr[kH]then tE[fr[kH]]=nil end
fr[kH],tE[I],kH=I,y,kH%20+1
return y
end
function a.data(aH,j,e1,eV)if type(aH)=='table'then return setmetatable({raw=aH,n=#aH},ne)end
return setmetatable({base=aH,n=j,total=e1,keys=eV},ne)end
local function Bp(cy)return rL(tV(cy,1,3))end
function a.L(i,e)local m
if a.ru then m=i or e else m=e or i end
if type(m)=='number'then return m<0 and rL(-m)or tostring(m)end
if type(m)=='string'and m:find('\11',1,true)then return(m:gsub('\11(...)',Bp))end
return m
end
function a.T(g)if type(g)~='table'then return g end return a.L(g[1],g[2])end
function a.F(m,...)local i={...}return(m:gsub('{(%d)}',function(v)return tostring(i[tonumber(v)])end))end
function a.hash(i,e,o,v)local S=0xffffffff
local h=(i or 0)*0x27d4eb2d&S
h=((h~(h>>15))*0x2c1b3c6d+(e or 0))&S
h=((h~(h>>13))*0x297a2d39+(o or 0))&S
h=((h~(h>>16))*0x45d9f3b+(v or 0))&S
h=(h~(h>>15))*0x2c1b3c6d&S
h=(h~(h>>12))*0x297a2d39&S
h=h~(h>>15)return h&0x7fffffff
end
function a.risk(j)local bM=a.st and a.st.level
return bM==1 and j//2 or bM==3 and(j*5+3)//4 or j
end
function a.rnd(j)local q=a.st
local l=(q.rng%127773)*16807-(q.rng//127773)*2836
if l<=0 then l=l+2147483647 end
q.rng=l
return 1+l%j
end
a.DAY=960
local Aw={{'001','001'},{'002','002'},{'003','003'},{'004','004'},{'005','005'},{'006','006'},{'007','007'},{'008','008'},{'009','009'},{'00A','00A'},{'00B','00B'},{'00C','00C'}}
local A6={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}function a.year()return a.st.y0+a.st.day//336 end
function a.month()return a.st.day%336//28+1 end
function a.weekday()return a.st.day%7+1 end
function a.week()return a.st.day%336//7+1 end
function a.winter()local A=a.month();return A==12 or A<=2 end
function a.dateText()local q=a.st
return a.T(A6[a.weekday()])..' '..(q.day%28+1)..' '..a.T(Aw[a.month()])..' '..a.year()end
function a.clock(L)L=L or a.st.min;return string.format('%d:%02d',6+L//60,L%60)end
function a.span(L)if L<60 then return L..a.L(' мин',' min')end
if L%60==0 then return L//60 ..a.L(' ч',' h')end
return L//60 ..a.L(' ч ',' h ')..L%60 ..a.L(' мин',' min')end
local function yI(y,h)if h==10000 or not y then return y end return y//10000*h+y%10000*h//10000 end
function a.px(y)return yI(y,a.st and a.st.px or 10000)end
function a.wx(y)return yI(y,a.st and a.st.wx or 10000)end
function a.money(o)local xI=o<0
if xI then o=-o end
local m=o>=1000000 and tostring(o//100)or string.format('%d.%02d',o//100,o%100)return(xI and'-$'or'$')..m
end
function a.news(bz,aL,...)local q=a.st
if not q then return end
if aL and aL~=0 and q.hero and aL~=q.hero.town then return end
local j=q.news
table.insert(j,1,{q.day,aL or 0,bz[1],bz[2],...})if#j>40 then j[#j]=nil end
end
function a.newsText(t)local i={}
for f=5,#t do i[f-4]=a.T(t[f])end
return a.F(a.L(t[3],t[4]),table.unpack(i))end
local pM={}function a.on(aY,a5)pM[aY]=pM[aY]or{};table.insert(pM[aY],a5)end
function a.fire(aY,...)local O=pM[aY];if O then for f=1,#O do O[f](...)end end end
function a.note(at)a.said=at end
function a.cap(m)local o=utf8.codepoint(m,1)local j=utf8.offset(m,2)or#m+1
if o>=0x430 and o<=0x44F or o>=97 and o<=122 then o=o-32 elseif o==0x451 then o=0x401 end
return utf8.char(o)..m:sub(j)end
function a.lower(m)local o=utf8.codepoint(m,1)local j=utf8.offset(m,2)or#m+1
if o>=0x410 and o<=0x42F or o>=65 and o<=90 then o=o+32 elseif o==0x401 then o=0x451 end
return utf8.char(o)..m:sub(j)end
function a.pay(aZ,au,K,aN)if K==0 then return end
local q=a.st
local function bg(i,v)if i=='hero'then q.hero.cash=q.hero.cash+v
elseif i=='bank'then q.hero.bank=q.hero.bank+v
elseif i=='world'then
local r=q.world+v
if r>=1000000000 then r=r-1000000000;q.worldBig=q.worldBig+1
elseif r<0 then r=r+1000000000;q.worldBig=q.worldBig-1 end
q.world=r
else local b=q.towns[i[1]];b[i[2]]=b[i[2]]+v end
end
bg(aZ,-K);bg(au,K)if a.Funds and(aZ=='hero'or aZ=='bank'or au=='hero'or au=='bank')then
a.Funds.record(q,aZ,au,K,aN)end
local e=q.book
local g3=aN..'_c'local o=(e[g3]or 0)+K
e[aN]=(e[aN]or 0)+o//100
e[g3]=o%100
end
end
do
local a=Sim
local ae={list={},by={},tag={}}a.K=ae
local function M(z,ai,d9,b)b.id,b.name,b.cat=z,ai,d9
b.cap,b.jobs,b.pop,b.per,b.max,b.from=b.cap or 0,b.jobs or 0,b.pop or 0,b.per or 0,b.max or 1,b.from or 0
b.tiers=b.tiers or'1'local j=#ae.list+1
if ae.by[z]then error('duplicate id '..z)end
ae.list[j],ae.by[z]=b,j
for cK in(b.tags or''):gmatch('%S+')do
ae.tag[cK]=ae.tag[cK]or{}
table.insert(ae.tag[cK],j)end
end
M('hut',{'00K','00K'},'home',{cap=5,rent=60,garden=true})M('house',{'00L','00L'},'home',{cap=8,rent=110})M('rows',{'00M','00M'},'home',{cap=30,rent=95})M('tenement',{'00N','00N'},'home',{cap=100,rent=80})
M('block',{'00O','00O'},'home',{cap=220,rent=130,from=1955})M('farm',{'00P','00P'},'prod',{jobs=6,tags='food odd',season=true})M('fishery',{'00Q','00Q'},'prod',{jobs=5,need='water',tags='food odd'})
M('sawmill',{'00R','00R'},'prod',{jobs=10,need='forest',tiers='12'})M('mine',{'00S','00S'},'prod',{jobs=40,need='hills',tiers='123',risk=3,pop=200})M('workshop',{'00T','00T'},'prod',{jobs=8,tiers='12',pop=100})
M('factory',{'00U','00U'},'prod',{jobs=80,tiers='1234',risk=1,pop=900})M('plant',{'00V','00V'},'prod',{jobs=200,tiers='1234',risk=1,pop=3000,from=1925})M('market',{'00W','00W'},'trade',{open=true,jobs=5,pop=90,per=2500,max=3,tags='food odd'})
M('shop',{'00X','00X'},'trade',{jobs=3,pop=250,per=500,max=8,tags='food goods',tiers='12'})M('store',{'00Y','00Y'},'trade',{jobs=20,pop=1500,per=2500,max=2,from=1925,tags='food goods',tiers='123'})M('tavern',{'00Z','00Z'},'trade',{jobs=4,pop=150,per=900,max=6,tags='meal drink bed',tiers='12'})
M('cafe',{'00a','00a'},'trade',{jobs=4,pop=800,per=1500,max=4,from=1920,tags='coffee',tiers='12'})M('restaurant',{'00b','00b'},'trade',{jobs=10,pop=900,per=1500,max=3,tags='dine',tiers='123'})M('inn',{'00c','00c'},'trade',{jobs=4,pop=300,per=2500,max=3,tags='bed',tiers='12'})
M('bank',{'00d','00d'},'trade',{jobs=8,pop=600,per=4000,max=2,tags='bank',tiers='234'})M('bath',{'00e','00e'},'trade',{jobs=3,pop=300,per=1500,max=3,tags='wash'})M('church',{'00f','00f'},'fun',{jobs=2,pop=60,per=2500,max=3,tags='pray',tiers='3'})
M('club',{'00g','00g'},'fun',{jobs=3,pop=350,per=3000,max=2,from=1920,tags='dance',tiers='12',pub=true})M('cinema',{'00h','00h'},'fun',{jobs=5,pop=700,per=1500,max=3,from=1915,tags='movie',tiers='12'})M('theatre',{'00i','00i'},'fun',{jobs=25,pop=2500,tags='show',tiers='123'})
M('library',{'00j','00j'},'fun',{jobs=2,pop=500,per=3000,max=2,tags='read',tiers='3',pub=true})M('stadium',{'00k','00k'},'fun',{open=true,jobs=6,pop=2000,from=1925,tags='sport',tiers='12',pub=true})M('park',{'00l','00l'},'fun',{open=true,jobs=1,pop=600,per=2500,max=2,tags='walk',pub=true})
M('school',{'00m','00m'},'care',{jobs=6,pop=120,per=1500,max=4,tags='study1',tiers='13',pub=true})M('college',{'00n','00n'},'care',{jobs=12,pop=900,per=3000,max=2,tags='study2',tiers='134',pub=true})M('university',{'00o','00o'},'care',{jobs=60,pop=2500,tags='study3',tiers='134',pub=true})
M('clinic',{'00p','00p'},'care',{jobs=3,pop=220,per=2000,max=3,tags='heal1',tiers='13',pub=true})M('hospital',{'00q','00q'},'care',{jobs=40,pop=1200,per=4000,max=2,tags='heal1 heal2',tiers='1234',pub=true})
M('pharmacy',{'00r','00r'},'care',{jobs=2,pop=500,per=2000,max=3,tags='medicine',tiers='23'})M('townhall',{'00s','00s'},'civic',{jobs=6,pop=200,tags='office',tiers='234',pub=true})M('post',{'00t','00t'},'civic',{jobs=3,pop=180,per=4000,max=2,tags='mail',tiers='12',pub=true})
M('police',{'00u','00u'},'civic',{jobs=8,pop=400,per=3000,max=3,tiers='234',pub=true})M('fire',{'00v','00v'},'civic',{jobs=6,pop=500,per=4000,max=2,tiers='12',pub=true})M('court',{'00w','00w'},'civic',{jobs=6,pop=1500,tiers='34',pub=true})
M('paper',{'00x','00x'},'civic',{jobs=8,pop=1200,tags='ads',tiers='234'})M('station',{'00y','00y'},'civic',{jobs=12,need='rail',pop=1,tags='train odd',tiers='12',pub=true})M('depot',{'00z','00z'},'civic',{jobs=6,pop=400,from=1928,tags='bus',tiers='12',pub=true})
M('port',{'00+','00+'},'civic',{jobs=12,need='water',pop=700,tags='odd sea',tiers='12'})M('offices',{'00-','00-'},'trade',{max=0,from=1870})assert(#ae.list<64,'a plot keeps the kind in six bits')ae.tier={{name={'010','010'},pay=420,edu=0,skill=0,top=40},
{name={'011','011'},pay=700,edu=1,skill=25,top=60},{name={'012','012'},pay=1100,edu=2,skill=0,top=80},{name={'013','013'},pay=1900,edu=3,skill=75,top=100},}ae.edu={{'014','014'},{'015','015'},{'016','016'},{'017','017'}}
function ae.retail(f)return f.cat=='trade'and f.tags and f.tags:find('food',1,true)~=nil end
function ae.cost(f)return(ae.worth and ae.worth(f)or f.cap>0 and 20000+f.cap*4000 or 4000+f.jobs*1500)*(f.pct or 100)//100 end
function ae.weeks(f)return 6+(f.jobs+f.cap)//8 end
local Ar={hut={{{'00K','00K'},100},{{'018','018'},100},{{'019','019'},105},{{'01A','01A'},85},{{'01B','01B'},110}},house={{{'00L','00L'},100},{{'01C','01C'},125},{{'01D','01D'},110},
{{'01E','01E'},95}},rows={{{'01F','01F'},100},{{'01G','01G'},80},{{'01H','01H'},120},{{'01I','01I'},105}},tenement={{{'00N','00N'},100},{{'01J','01J'},115},
{{'01K','01K'},105},{{'01L','01L'},85}},block={{{'00O','00O'},100},{{'01M','01M'},115},{{'01N','01N'},95}},}for z,Q in pairs(Ar)do
local aH=ae.list[ae.by[z]]
aH.var={}for y,O in ipairs(Q)do
aH.var[y]=setmetatable({name=O[1],pct=O[2],rent=aH.rent*O[2]//100,v=y},{__index=aH})end
end
end
do
local a=Sim
local d,a6=a.L,a.hash
local J={w=30,h=20,KM=5,TOWNS=24}local nl={{20,13,12},{26,17,18},{30,20,24}}
function J.size(j)j=nl[j]and j or 3
J.w,J.h,J.TOWNS,J.n=nl[j][1],nl[j][2],nl[j][3],j
return j
end
function J.sizeOf(j)return nl[j]end
a.W=J
local j8={{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},
{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},{'01X','01X'},{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},
{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},{'01h','01h'},{'01i','01i'},{'01j','01j'},{'01k','01k'},{'01l','01l'}}J.NAMES=j8
function J.idx(h,n)return n*J.w+h+1 end
function J.xy(k)k=k-1;return k%J.w,k//J.w end
local Ac={{1,0},{0,1},{-1,1},{-1,0},{-1,-1},{0,-1}}local jt={{1,0},{1,1},{0,1},{-1,0},{0,-1},{1,-1}}function J.side(k,v)local h,n=J.xy(k)local D=(n%2==0 and Ac or jt)[v]local ee,cJ=h+D[1],n+D[2]if ee>=0 and ee<J.w and cJ>=0 and cJ<J.h then return cJ*J.w+ee+1 end
end
function J.near(k)local F={}for v=1,6 do local B=J.side(k,v);if B then F[#F+1]=B end end
return F
end
function J.dist(i,e)local b0,b8=J.xy(i);local a3,a4=J.xy(e)local Bm,Bz=b0-(b8-b8%2)//2,a3-(a4-a4%2)//2
local wg,wh=Bm-Bz,b8-a4
return(math.abs(wg)+math.abs(wh)+math.abs(wg+wh))//2
end
local c_={s='w',l='w',p='p',a='p',f='f',h='h',H='h',m='h'}function J.raw(k)return a.st.land:sub(k,k)end
function J.land(k)return c_[a.st.land:sub(k,k)]end
function J.free(k)local o=a.st.land:sub(k,k);return o~='s'and o~='l'and o~='m'end
function J.ekey(k,B)if k>B then k,B=B,k end return k*1024+B end
function J.river(k,B)local l=J.riv
if not l then l={};for C,f in ipairs(a.st.riv or{})do l[f]=true end;J.riv=l end
return l[J.ekey(k,B)]end
function J.net()local j=J.nets
if not j then
j={road={},rail={}}for C,l in ipairs(a.st.roads)do
local g=l[5]for f=1,#g-1 do
local I=J.ekey(g[f],g[f+1])
j.road[I]=true
if l[4]==1 then j.rail[I]=true end
end
end
J.nets=j
end
return j
end
function J.owner(k)local D=J.own
if not D then
D={}for z,b in ipairs(a.st.towns)do for C,o in ipairs(b.cells)do D[o]=z end end
J.own=D
end
return D[k]end
function J.around(b,M)local j,bH=0,{}
for C,o in ipairs(b.cells)do
for v=1,6 do
local k=J.side(o,v)if k then
if not bH[k]and J.land(k)==M and not J.owner(k)then bH[k]=true;j=j+1 end
if M=='w'and J.river(o,k)then j=j+1 end
end
end
end
return j
end
local function eJ(cb,lF,h,n,j)local kv,kw=h//j,n//j
local an,hK=h%j,n%j
local function y(i,e)return a6(cb,lF,i,e)%256 end
local ax=y(kv,kw)*(j-an)+y(kv+1,kw)*an
local Bx=y(kv,kw+1)*(j-an)+y(kv+1,kw+1)*an
return(ax*(j-hK)+Bx*hK)//(j*j)end
local function Dl(q)local cb,j=q.seed,J.w*J.h
local jL,F={},{}
local tU={}for f=1,4 do tU[f]=a6(cb,31,f)%3==0 and 1 or 0 end
tU[a6(cb,32)%4+1]=2
for k=1,j do
local h,n=J.xy(k)local y=(eJ(cb,1,h,n,4)*2+eJ(cb,5,h,n,2))//3+14
local lf={h,J.w-1-h,n,J.h-1-n}for f=1,4 do if lf[f]<3 then y=y-tU[f]*(3-lf[f])*26 end end
jL[k]=y
end
local h5,mN={},{}for k=1,j do
local h,n=J.xy(k)if jL[k]<92 and(h==0 or n==0 or h==J.w-1 or n==J.h-1)then h5[k]=true;mN[#mN+1]=k end
end
local ac=1
while mN[ac]do
for v=1,6 do local B=J.side(mN[ac],v);if B and not h5[B]and jL[B]<92 then h5[B]=true;mN[#mN+1]=B end end
ac=ac+1
end
for k=1,j do
local h,n=J.xy(k)local y,j3=jL[k],eJ(cb,2,h,n,3)F[k]=h5[k]and's'or y<80 and'l'or y>196 and'm'or y>168 and(j3>130 and'H'or'h')or j3>136 and'f'or'p'if F[k]=='p'and y<92 then F[k]='p'end
end
local br,aq,dO={},0,0
for k=1,j do
if not br[k]and F[k]~='s'and F[k]~='l'then
local p,f={k},1
br[k]=k
while p[f]do
for v=1,6 do local B=J.side(p[f],v);if B and not br[B]and F[B]~='s'and F[B]~='l'then br[B]=k;p[#p+1]=B end end
f=f+1
end
if#p>dO then aq,dO=k,#p end
end
end
q.land=table.concat(F)
return jL,br,aq
end
local function mt(a9,bp)if bp%3~=0 then return end
local n=bp//3
local oD=a9-n%2
if n<0 or n>=J.h or oD%2~=0 then return end
local h=oD//2
if h<0 or h>=J.w then return end
return n*J.w+h+1
end
local function v5(dp,fx)if fx%3==1 then return{mt(dp,fx+2)or 0,mt(dp-1,fx-1)or 0,mt(dp+1,fx-1)or 0},{dp,fx-2,dp-1,fx+1,dp+1,fx+1}end
return{mt(dp,fx-2)or 0,mt(dp-1,fx+1)or 0,mt(dp+1,fx+1)or 0},{dp,fx+2,dp-1,fx-1,dp+1,fx-1}end
local function Do(q,jL)local cb,dR=q.seed,q.land
local function m9(k)local o=dR:sub(k,k);return o=='s'or o=='l'end
local i0={}for k=1,J.w*J.h do
local o=dR:sub(k,k)
if o=='m'or o=='h'or o=='H'then i0[#i0+1]={k,a6(cb,41,k)%1000-(o=='m'and 400 or 0)}end
end
table.sort(i0,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local tM,gF,uk={},{},{}local hp=0
for C,CK in ipairs(i0)do
if hp>=6 then break end
local h,n=J.xy(CK[1])local dp,fx=2*h+n%2,3*n-2
local bH,hH,ag={},{},false
for C=1,70 do
local I=(dp+8)*256+fx+8
bH[I]=true
local fO,b4=v5(dp,fx)if uk[I]and#hH>0 then ag=true;break end
local bJ=false
for f=1,3 do if fO[f]>0 and m9(fO[f])then bJ=true end end
if bJ then ag=#hH>0;break end
local a3,a4,jF,nt
for f=1,5,2 do
local ee,cJ=b4[f],b4[f+1]if not bH[(ee+8)*256+cJ+8]then
local CH=v5(ee,cJ)local K,eQ,i,e=0,0,nil,nil
for p=1,3 do
local k=CH[p]K=K+(k>0 and jL[k]or 300);eQ=eQ+1
if k>0 and(k==fO[1]or k==fO[2]or k==fO[3])then if i then e=k else i=k end end
end
if i and e then
local y=K*4//eQ+a6(cb,43,ee,cJ)%40
if not jF or y<jF then a3,a4,jF,nt=ee,cJ,y,J.ekey(i,e)end
end
end
end
if not a3 then break end
hH[#hH+1]=nt;hH[#hH+1]=I
dp,fx=a3,a4
end
if ag and#hH>=8 then
hp=hp+1
for f=1,#hH,2 do
if not gF[hH[f]]then gF[hH[f]]=true;tM[#tM+1]=hH[f]end
uk[hH[f+1]]=true
end
uk[(dp+8)*256+fx+8]=true
end
end
q.riv=tM
J.riv=nil
end
local AF={4,3,3,3,2,2,2,2,2,2,2,2}local function qz(q,br,s7)local Q,da,df={},0,0
for k=1,J.w*J.h do
if br[k]==s7 and J.free(k)then
local h,n=J.xy(k)local lf=(h==0 or n==0 or h==J.w-1 or n==J.h-1)and 1000000000 or 0
Q[#Q+1]={k,a6(q.seed,7,k)%1000000+lf}da,df=da+h,df+n
end
end
table.sort(Q,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local c9=J.idx(da//#Q,df//#Q)local aq,cQ=Q[1][1],9999
for C,t in ipairs(Q)do
local v=J.dist(t[1],c9)*4+t[2]%4
if v<cQ and t[2]<1000000000 then aq,cQ=t[1],v end
end
local bY={aq}for eS=6,2,-1 do
for C,t in ipairs(Q)do
if#bY>=J.TOWNS then break end
local ag=t[2]<1000000000 or eS==2
for C,u in ipairs(bY)do if J.dist(u,t[1])<eS then ag=false;break end end
if ag then bY[#bY+1]=t[1]end
end
end
return bY
end
local rs={p=3,a=3,f=4,h=6,H=7,m=15}local function y2(q,aZ,au,ln)local dR=q.land
local al,e7,rT,ax={[aZ]=0},{},{[0]={aZ}},0
local y5
if au then
local function ac(k)local h,n=J.xy(k);return h+n%2*0.5,n*0.866 end
local b0,b8=ac(aZ);local a3,a4=ac(au)local d2=((a3-b0)^2+(a4-b8)^2)^0.5
y5=function(k)local h,n=ac(k);local v=math.abs((a3-b0)*(b8-n)-(b0-h)*(a4-b8))/d2;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=ax do
local e=rT[o]if e then
for j=1,#e do
local k=e[j]if al[k]==o then
if k==au then ax=-1;break end
for v=1,6 do
local B=J.side(k,v)local r=B and rs[dR:sub(B,B)]if r then
if ln then
if ln[J.ekey(k,B)]then r=1 else r=r+y5(B)+a6(q.seed,51,k+B)%2+(J.river(k,B)and 3 or 0)end
end
local y=o+r
if not al[B]or y<al[B]then
al[B]=y;e7[B]=k
local p=rT[y];if not p then p={};rT[y]=p end
p[#p+1]=B
if y>ax then ax=y end
end
end
end
end
end
end
if ax<0 then break end
o=o+1
end
return al,e7
end
local function Dp(q,bB)local G,ht,b6=q.towns,{},{}local function c3(i,e)
if i>e then i,e=e,i end
local I=i*100+e
if b6[I]then return end
b6[I]=true
ht[#ht+1]={i,e,bB[i][e],0,{}}end
for i=1,#G do
local ci={}for e=1,#G do if e~=i then ci[#ci+1]={e,bB[i][e]*100+e}end end
table.sort(ci,function(g,p)return g[2]<p[2]end)
c3(i,ci[1][1]);c3(i,ci[2][1])end
local li={}local function kL(i)while li[i]~=i do i=li[i]end return i end
for i=1,#G do li[i]=i end
for C,l in ipairs(ht)do li[kL(l[1])]=kL(l[2])end
while true do
local o_,rM,cQ
for i=1,#G do
for e=i+1,#G do
if kL(i)~=kL(e)then
local v=bB[i][e]if not cQ or v<cQ then o_,rM,cQ=i,e,v end
end
end
end
if not o_ then break end
c3(o_,rM);li[kL(o_)]=kL(rM)end
table.sort(ht,function(g,p)if g[3]~=p[3]then return g[3]<p[3]end if g[1]~=p[1]then return g[1]<p[1]end return g[2]<p[2]end)q.roads=ht
end
local function C8(q,l,ln)local aZ,au=q.towns[l[1]].cells[1],q.towns[l[2]].cells[1]local C,e7=y2(q,aZ,au,ln)local ad,ac={},au
while ac do table.insert(ad,1,ac);ac=e7[ac]end
if ad[1]~=aZ then ad={aZ,au}end
for f=1,#ad-1 do ln[J.ekey(ad[f],ad[f+1])]=true end
l[5]=ad
l[3]=(#ad-1)*J.KM
end
local function Dn(q)J.graph=nil
for z=2,#q.towns do
if q.towns[z].rank>=3 then
local ad=J.route(z,1,'foot')if ad then for f=1,#ad.legs do ad.legs[f][4]=1 end end
end
end
J.graph,J.nets=nil,nil
end
J.MODES={{id='foot',name={'01m','01m'},per=15,add=0,fare=0,tire=4},
{id='cart',name={'01n','01n'},per=6,add=20,fare=2,tire=1},{id='bus',name={'01o','01o'},per=2,add=20,fare=3,tire=1,tag='bus',from=1928},{id='train',name={'01p','01p'},per=1,add=30,fare=4,tire=1,tag='train',rail=true},
}function J.leg(by,bM)local G=a.st.towns
if bM.from and a.year()<bM.from then return end
if bM.rail and by[4]~=1 then return end
if bM.tag and not(a.Town.has(G[by[1]],bM.tag)and a.Town.has(G[by[2]],bM.tag))then return end
local bQ=by[3]local c1=bM.rail and a.Trade and a.Trade.pass(by[1],by[2])
return bQ*bM.per+bM.add,c1 and 0 or bQ*bM.fare,bQ*bM.tire//10
end
function J.roadsOf(z)local u=J.graph
if not u then
u={}for C,l in ipairs(a.st.roads)do
u[l[1]]=u[l[1]]or{};u[l[2]]=u[l[2]]or{}table.insert(u[l[1]],l);table.insert(u[l[2]],l)end
J.graph=u
end
return u[z]or{}end
function J.route(aZ,au,jR)local G=a.st.towns
local aq,e7,bJ={[aZ]=0},{},{}while true do
local ac
for z,v in pairs(aq)do if not bJ[z]and(not ac or v<aq[ac]or v==aq[ac]and z<ac)then ac=z end end
if not ac or ac==au then break end
bJ[ac]=true
for C,l in ipairs(J.roadsOf(ac))do
local b4=l[1]==ac and l[2]or l[1]local A
for C,bM in ipairs(J.MODES)do
if not jR or bM.id==jR then
local aF=J.leg(l,bM)if aF and(not A or aF<A)then A=aF end
end
end
if A and(not aq[b4]or aq[ac]+A<aq[b4])then aq[b4]=aq[ac]+A;e7[b4]={ac,l}end
end
end
if not aq[au]then return end
local fP,ac={},au
while ac~=aZ do table.insert(fP,1,e7[ac][2]);ac=e7[ac][1]end
return{mins=aq[au],legs=fP,first=#fP>0 and(fP[1][1]==aZ and fP[1][2]or fP[1][1])or au}end
local yu,yt,cX
function J.reach(aZ)
if yu==aZ and yt==a.st.day and cX then return cX end
local aq,bJ={[aZ]=0},{}while true do
local ac
for z,v in pairs(aq)do if not bJ[z]and(not ac or v<aq[ac]or v==aq[ac]and z<ac)then ac=z end end
if not ac then break end
bJ[ac]=true
for C,l in ipairs(J.roadsOf(ac))do
local b4=l[1]==ac and l[2]or l[1]local A
for C,bM in ipairs(J.MODES)do
local aF=J.leg(l,bM)if aF and(not A or aF<A)then A=aF end
end
if A and(not aq[b4]or aq[ac]+A<aq[b4])then aq[b4]=aq[ac]+A end
end
end
yu,yt,cX=aZ,a.st.day,aq
return aq
end
function J.nearest(aZ,cK)local ld=J.reach(aZ)local iQ
for z,b in ipairs(a.st.towns)do
if z~=aZ and ld[z]and a.Town.has(b,cK)and(not iQ or ld[z]<ld[iQ])then iQ=z end
end
if iQ then return iQ,{mins=ld[iQ]}end
end
J.NATIONS={{'01q','01q'},{'01S','01S'},{'01r','01r'},{'01s','01s'},{'01t','01t'},{'01u','01u'}}
local function Dm(q,bB,j)local hD={1}while#hD<j do
local aq,fT
for z,b in ipairs(q.towns)do
local ci=1000000
for C,o in ipairs(hD)do if bB[o][z]<ci then ci=bB[o][z]end end
if b.rank>=2 and ci<100000 and ci>(fT or 0)then aq,fT=z,ci end
end
if not aq then break end
hD[#hD+1]=aq
end
for z,b in ipairs(q.towns)do
local a8,ci=1,1000000
for f,o in ipairs(hD)do if bB[o][z]<ci then a8,ci=f,bB[o][z]end end
b.nat=a8
end
for f,o in ipairs(hD)do q.towns[o].cap=true;q.towns[o].nat=f end
local F={}
for k=1,#q.land do
local o=q.land:sub(k,k)local a8=0
if o~='s'then
local ci=1000
for C,b in ipairs(q.towns)do local v=J.dist(k,b.cells[1]);if v<ci then ci,a8=v,b.nat end end
end
F[k]=tostring(a8)end
q.nat,q.nn=table.concat(F),#hD
end
function J.nat(k)local A=a.st.nat;return A and(A:byte(k)-48)or 1 end
function J.natOf(b)return b.nat or 1 end
function J.natName(f)return a.T(J.NATIONS[(f+a.st.seed)%#J.NATIONS+1])end
function J.make(cb,cU,n3)local q={v=3,sz=J.n or 3,seed=cb,y0=cU,day=0,min=0,rng=cb%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
a.st,J.own,J.graph,J.riv,J.nets,cX=q,nil,nil,nil,nil,nil
local dG,z,ln,by,bB=0,0,{},0,{}return function()if dG==0 then
local jL,br,s7=Dl(q)Do(q,jL)local ac=qz(q,br,s7)local dR={}for k=1,#q.land do dR[k]=q.land:sub(k,k)end
for j,dk in ipairs(ac)do
q.towns[j]={id=j,n=(a6(cb,3)+j-1)%#j8+1,rank=AF[j]or 1,cells={dk},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for f=1,36 do q.towns[j].plots[f]=0 end
for v=1,6 do local B=J.side(dk,v);if B and dR[B]=='p'and a6(cb,9,B)%3>0 then dR[B]='a'end end
end
q.land=table.concat(dR)dG=1
elseif dG==1 then
for C=1,4 do
z=z+1
local b=q.towns[z]if not b then z=0;Dm(q,bB,a.clamp(n3 or 3,1,6));Dp(q,bB);bB=nil;dG=2;break end
local al=y2(q,b.cells[1])bB[z]={}for j,p in ipairs(q.towns)do bB[z][j]=al[p.cells[1]]or 100000 end
end
elseif dG==2 then
for C=1,8 do
by=by+1
if q.roads[by]then C8(q,q.roads[by],ln)else Dn(q);dG=3;break end
end
else
z=z+1
if z>#q.towns then return 0 end
a.Town.found(q.towns[z])if z==#q.towns then
for C,b in ipairs(q.towns)do a.Town.week(b,true)end
q.book={}return 0
end
end
return dG<3 and#q.towns+2 or#q.towns-z
end
end
end
do
local a=Sim
local d,a6,ae,J=a.L,a.hash,a.K,a.W
local w={cache={}}a.Town=w
local gn,q4,j9=0,1,2
local function C4(g)return g&63 end
local function h7(g)return g>>6&3 end
local function hU(g)return g>>8&255 end
local function ij(g)return g>>18&15 end
local function qw(g,o)return g&~(15<<18)|o<<18 end
local function bj(M,dG,g_,hW,a0)return M|dG<<6|g_<<8|(hW or 0)<<16|(a0 or 10)<<18 end
w.kindOf,w.stageOf,w.numOf,w.condOf,w.setCond=C4,h7,hU,ij,qw
function w.ownerOf(g)return g>>16&3 end
function w.wardOf(k)return(k-1)//36+1 end
function w.wardAt(b,dk)for v,o in ipairs(b.cells)do if dk==o then return v end end
end
function w.name(b)return a.T(J.NAMES[b.n])end
function w.pair(b)return J.NAMES[b.n]end
function w.touch(b)w.cache[b.id]=nil end
function w.scan(b)local o=w.cache[b.id]if o then return o end
o={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},up={}}local Q,j,cD=ae.list,o.n,o.up
for k=1,#b.plots do
local g=b.plots[k]local M=g&63
if M==0 then o.free=o.free+1
else
local dG=g>>6&3
if dG==q4 then cD[M]=(cD[M]or 0)+1
elseif dG==j9 then if g>>18&15==0 then o.ruins=o.ruins+1 else o.shut=o.shut+1 end end
if dG==gn then
local f=Q[M]j[M]=(j[M]or 0)+1
if f.cap>0 then o.cap=o.cap+f.cap;o.res=o.res+(g>>8&255)else
o.jobs=o.jobs+f.jobs
if f.pub then o.pub=o.pub+f.jobs;o.halls=o.halls+1 else o.shops=o.shops+1 end
if f.cat=='prod'then o.prod=o.prod+f.jobs elseif f.cat=='trade'or f.cat=='fun'then o.trade=o.trade+f.jobs end
end
end
end
end
w.cache[b.id]=o
return o
end
function w.pop(b)return w.scan(b).res end
function w.count(b,z)return w.scan(b).n[ae.by[z]]or 0 end
function w.has(b,cK)local j=w.scan(b).n
for C,M in ipairs(ae.tag[cK]or{})do if j[M]then return true end end
return false
end
function w.find(b,cK)local F,dy={},{}for C,M in ipairs(ae.tag[cK]or{})do dy[M]=true end
for k=1,#b.plots do
local g=b.plots[k]if dy[g&63]and g>>6&3==gn then F[#F+1]=k end
end
return F
end
function w.at(b,k)local g=b.plots[k]or 0
local f=ae.list[g&63]if f and f.var then f=f.var[a.hash(a.st.seed,b.id*43+k,841)%1000%#f.var+1]end
return f,g
end
function w.isOpen(b,k)local g=b.plots[k];return g and g&63>0 and g>>6&3==gn end
function w.rail(b)for C,l in ipairs(J.roadsOf(b.id))do if l[4]==1 then return true end end
return false
end
function w.class(b)local g=w.pop(b)if b.id==1 then return d(-121)end
return g<150 and d(-122)or g<1500 and d(-123)or d(-124)end
function w.labour(b)local o=w.scan(b)local r=o.res*2//5
return r,r<o.jobs and r or o.jobs,o.jobs
end
function w.staff(b,k)local f=w.at(b,k)local C,t,B=w.labour(b)return B>0 and f.jobs*t//B or 0
end
function w.roomAt(b,k)if not w.isOpen(b,k)then return false end
local f,g=w.at(b,k)if f.cap==0 or w.ownerOf(g)==2 then return false end
if hU(g)<f.cap then return true end
return a6(a.st.seed,a.st.day//7,b.id*1000+k,41)%100<f.cap
end
function w.wage(b,aH)local r,C,B=w.labour(b)return aH*(B>r and 110 or r-B>r//10 and 90 or 100)//100
end
function w.rent(b,f,k)local o=w.scan(b)local eB=o.cap-o.res
local a0=k and ij(b.plots[k])or 8
return a.px(f.rent*(eB<o.cap//20 and 130 or eB>o.cap//4 and 85 or 100)//100*(60+a0*5)//100)end
function w.rentAt(b,k)return w.rent(b,w.at(b,k),k)end
function w.rooms(b,ab)local aq,p_={}for k=1,#b.plots do
if w.roomAt(b,k)and not(ab and ab.town==b.id and ab.plot==k)then
local z=w.at(b,k).id
local cN=w.rentAt(b,k)if not aq[z]or cN<w.rentAt(b,aq[z])then aq[z]=k end
if not p_ or cN<p_ then p_=cN end
end
end
return aq,p_
end
function w.land(b)return a.px(4000+w.scan(b).res*2)end
function w.spot(b,k)return 100 end
function w.price(b,k)local f,g=w.at(b,k)if not f then return w.land(b)end
local a0=ij(g)if a0==0 then return w.land(b)*4//5 end
local y=ae.cost(f)*(30+a0*7)//100
if h7(g)==j9 then y=y*3//5 end
return y+w.land(b)end
function w.fix(b,k)return ae.cost((w.at(b,k)))//25 end
function w.cost(b,f)return ae.cost(f)end
function w.yield(b,k)local f,g=w.at(b,k)if not f or h7(g)~=gn or ij(g)<3 then return 0 end
local fp=a.px(ae.cost(f))//500
if f.cap>0 then return fp*hU(g)//f.cap end
local C,t,B=w.labour(b)return B>0 and fp*t//B or 0
end
local function gU(b)if#b.cells>=4 then return false end
local aq,rN
for C,o in ipairs(b.cells)do
for C,k in ipairs(J.near(o))do
if J.free(k)and not J.owner(k)then
local c1=true
for C,B in ipairs(J.near(k))do local D=J.owner(B);if D and D~=b.id then c1=false end end
local c=a6(a.st.seed,b.id,k)%1000
if c1 and(not rN or c<rN)then aq,rN=k,c end
end
end
end
if not aq then return false end
if not b.rank and#b.cells>=2 and not b.wardBase then b.wardBase=#b.cells end
b.cells[#b.cells+1]=aq
for C=1,36 do b.plots[#b.plots+1]=0 end
J.own=nil;w.touch(b)return true
end
local function bD(b,f)local dy=(f.cat=='prod')and 2 or(f.cat=='home')and 1 or 0
for C=1,2 do
local aq,ii
for k=1,#b.plots do
local g=b.plots[k]local mU=g~=0 and ij(g)==0 and w.ownerOf(g)~=2
if g==0 or mU then
local B=(k-1)%36
local v=math.abs(2*(B//6)-5)+math.abs(2*(B%6)-5)+(k-1)//36*6
local m=(dy==0 and v or dy==2 and-v or math.abs(v-7))*4+a6(b.id,k,5)%7+(mU and 60 or 0)if not ii or m<ii then aq,ii=k,m end
end
end
if aq then return aq end
if not gU(b)then return end
end
end
local function Dq(b)local c=a.st.hero
local aq
for k=#b.plots,1,-1 do
local g=b.plots[k]local f=ae.list[g&63]if f and f.cap>0 and h7(g)==gn and w.ownerOf(g)==0 and not(c and c.home and c.home.town==b.id and c.home.plot==k)and(not aq or g&63<b.plots[aq]&63)then aq=k end
end
if not aq then return end
a.st.outside=a.st.outside+hU(b.plots[aq])b.plots[aq]=0
w.touch(b)if a.People and c then a.People.closed(b,aq)end
return aq
end
function w.build(b,M,bw,hW,ac)local f=ae.list[M]local k=ac or bD(b,f)or f.cat~='home'and hW~=2 and Dq(b)
if not k then return end
b.plots[k]=bw and bj(M,gn,0,hW or(f.pub and 1 or 0),4+a6(a.st.seed,b.id,k,61)%7)or bj(M,q4,ae.weeks(f),hW or(f.pub and 1 or 0))w.touch(b)return k
end
function w.close(b,k,aN)local f,g=w.at(b,k)if f.cap>0 and hU(g)>0 then a.st.outside=a.st.outside+hU(g)end
b.plots[k]=bj(g&63,j9,0,w.ownerOf(g),ij(g))w.touch(b)if a.Hero and a.st.hero then a.Hero.closed(b,k,aN)end
end
function w.settle(b,j)local bo=j
for k=1,#b.plots do
if bo==0 then break end
local g=b.plots[k]local f=ae.list[g&63]if f and f.cap>0 and h7(g)==gn and(w.ownerOf(g)~=2 or f.cap>8)then
local aa=f.cap-hU(g)if aa>bo then aa=bo end
if aa>0 then b.plots[k]=g+(aa<<8);bo=bo-aa end
end
end
a.st.outside=a.st.outside-(j-bo)w.touch(b)return j-bo
end
function w.leave(b,j)local bo=j
for k=#b.plots,1,-1 do
if bo==0 then break end
local g=b.plots[k]
local f=ae.list[g&63]if f and f.cap>0 and h7(g)==gn then
local F=hU(g)if F>bo then F=bo end
if F>0 then b.plots[k]=g-(F<<8);bo=bo-F end
end
end
a.st.outside=a.st.outside+(j-bo)w.touch(b)end
local function j2(b,f,bA)if f.id=='clinic'and b.projects and(b.projects.clinic or b.projects.gift)then bA=math.max(bA,f.pop)end
if f.cat=='home'or f.cat=='prod'then return nil end
if f.from>a.year()or bA<f.pop then return 0 end
if f.need=='rail'and not w.rail(b)then return 0 end
if f.need=='water'and J.around(b,'w')==0 then return 0 end
local j=1+(f.per>0 and(bA-f.pop)//f.per or 0)return j>f.max and f.max or j
end
local function CR(b,bA)local ax=bA<150 and 1 or bA<600 and 2 or bA<2000 and 3 or 4
if bA>=2500 and a.year()>=ae.list[ae.by.block].from then ax=5 end
local l=a6(a.st.seed,b.id,w.scan(b).cap,33)%10
local M=l<5 and ax or l<8 and ax-1 or ax-2
return M<1 and 1 or M,ax
end
local function yw(b,M)for dN=1,M-1 do
for k=#b.plots,1,-1 do
local g=b.plots[k]if g&63==dN and h7(g)==gn and w.ownerOf(g)==0 then
b.plots[k]=qw(g-dN+M,a.st.hero and 10 or 4+a6(a.st.seed,b.id,k,61)%7)w.touch(b)return true
end
end
end
end
local function y_(b,M,ab)local c=a.st.hero
for k=#b.plots,1,-1 do
local g=b.plots[k]if g&63==M and h7(g)==gn and w.ownerOf(g)~=2 and(not ab or hU(g)==0)and not(c and c.town==b.id and c.home and c.home.plot==k)then return k end
end
end
local function ao(b,o,t)
local z,aA=b.id,a.pay
local gv,ew,eT={z,'folk'},{z,'biz'},{z,'gov'}if o.jobs==0 then return end
local a_=a.Towns
local yh,yg,t7=o.pub*t//o.jobs,o.prod*t//o.jobs,o.trade*t//o.jobs
local ki=t*500
if ki>b.folk then ki=b.folk>0 and b.folk or 0 end
local Cm=(o.n[ae.by.farm]or 0)*ae.list[ae.by.farm].jobs+(o.n[ae.by.fishery]or 0)*ae.list[ae.by.fishery].jobs
local nL=Cm*t//o.jobs*1500
local le=o.res*80
if le>ki*2//5 then le=ki*2//5 end
if nL>le then nL=le end
aA(gv,ew,nL,'food')
local cX=a_ and a_.market(b)or 100
aA('world',ew,(yg*1500-nL)*cX//100,'export')aA(ew,gv,(t-yh)*620,'wages')aA(eT,gv,yh*620,'wages')local v9=a_ and a_.tax(b)or 10
aA(gv,eT,t*620*v9//100,'tax')aA(ew,eT,(yg*400+t7*200)*v9//100,'tax')
local ft=a_ and a_.stateAcc and a_.stateAcc(b)if ft then aA(gv,ft,t*620*a_.ntax(b)//100,'state')end
ki=ki-nL
local bn=ki*13//20
if bn>t7*2000 then bn=t7*2000 end
bn=bn*(a_ and a_.trade and a_.trade(b)or 100)//100
aA(gv,ew,bn,'trade')
aA(gv,'world',ki-bn,'import')aA(eT,'world',o.halls*200,'upkeep')aA(ew,'world',o.shops*150,'upkeep')if b.gov<0 then
if ft and a_.canLend(b,-b.gov)then aA(ft,eT,-b.gov,'subsidy')else aA('world',eT,-b.gov,'subsidy')end
end
if b.biz<0 then aA('world',ew,-b.biz,'credit');b.red=(b.red or 0)+1 end
local ax=o.res*2500+100000
if b.gov>ax then aA(eT,ft or'world',b.gov-ax,'remit')end
ax=o.jobs*3000+50000
if b.biz>ax then aA(ew,'world',b.biz-ax,'dividend')end
ax=o.res*1500+10000
if b.folk>ax then aA(gv,'world',b.folk-ax,'savings')end
end
local function tJ(b,M)
for k=1,#b.plots do
local g=b.plots[k]if g&63==M and h7(g)==j9 and ij(g)>=2 and w.ownerOf(g)~=2 then
b.plots[k]=bj(M,gn,0,w.ownerOf(g),ij(g)+1)w.touch(b)return k
end
end
end
local function vo(b,o,dB,eB)local M,ax=CR(b,o.res+eB)
if not dB then
for dN=ax,1,-1 do if tJ(b,dN)then return ae.list[dN].cap end end
if(o.up[M]or 0)>0 then return end
end
local al=w.cost(b,ae.list[M])*3//5
if not dB and b.folk<al then return end
local ay,aa=o.cap,0
local lJ=o.free<=#b.plots//10 and#b.cells>=(b.id==1 and 4 or 2)
if lJ and yw(b,ax)then aa=w.scan(b).cap-ay
elseif not w.build(b,M,dB)then
if not yw(b,ax)then return end
aa=w.scan(b).cap-ay
elseif dB then aa=ae.list[M].cap end
if not dB then a.pay({b.id,'folk'},'world',al,'build')end
return aa
end
function w.week(b,dB)local hh=false
local Dd=w.scan(b).res>0 and not(a.Towns and a.Towns.gone(b))for k=1,#b.plots do
local g=b.plots[k]local dG=g>>6&3
local aP=a.st.self
if dG==q4 and not(aP and aP.t==b.id and aP.i==k and w.ownerOf(g)==2)then
local bo=hU(g)-1
if bo<=0 then
b.plots[k]=bj(g&63,gn,0,w.ownerOf(g),10);hh=true
if w.ownerOf(g)==2 then a.news({'01z','01z'},b.id)elseif not dB then a.news({'01+','01+'},b.id,w.pair(b),ae.list[g&63].name)end
else b.plots[k]=g-256 end
w.touch(b)elseif dG==j9 and g&63>0 then
local j,a0,aP=hU(g)+1,ij(g),w.ownerOf(g)if a0>0 and j>=12 then
b.plots[k]=bj(g&63,j9,0,aP,a0-1);w.touch(b)elseif a0==0 and j>=250 then
if aP~=2 and Dd then b.plots[k]=0;w.touch(b)end
else b.plots[k]=g+256 end
end
end
local o=w.scan(b)local r,t,B=w.labour(b)b.emp=t
if not dB then ao(b,o,t)end
if r>B then
local im=r-B-(dB and 0 or r//20)if im>0 then w.leave(b,dB and im*5//2 or im*5//8+1);hh=true end
elseif B>r then
local bT=(B-r)*5//2+1
local eB=o.cap-o.res-(o.cap//12+2)local ua=0
while eB<bT and ua<(dB and 40 or 1)do
ua=ua+1
local aa=vo(b,o,dB,eB)if not aa then break end
eB=eB+aa
o=w.scan(b)hh=true
end
local kn=bT<eB and bT or eB
if kn<0 then kn=0 end
kn=kn*(w.pull and w.pull(b)or 100)//100
if not dB and kn>o.res//40+3 then kn=o.res//40+3 end
if kn>0 and w.settle(b,kn)>0 then hh=true end
end
o=w.scan(b)if o.cap-o.res<o.cap//12+2 and vo(b,o,dB,o.cap-o.res)then hh=true end
o=w.scan(b)
if not dB and o.cap-o.res>o.cap//4 and(a.st.day//7+b.id)%4==0 then
for M=1,5 do
local k=(o.n[M]or 0)>0 and y_(b,M,true)if k and o.cap-o.res-ae.list[M].cap>o.cap//5 then w.close(b,k,'empty');hh=true;break end
end
end
if not dB and o.res>0 and not w.has(b,'food')and(o.n[ae.by.farm]or 0)+(o.up[ae.by.farm]or 0)==0 then
if tJ(b,ae.by.farm)or w.build(b,ae.by.farm)then hh=true end
end
local aZ,au=1,#ae.list
if not dB then b.turn=b.turn%#ae.list+1;aZ,au=b.turn,b.turn end
for M=aZ,au do
local f=ae.list[M]local dy=j2(b,f,o.res)if dy then
local cn=o.n[M]or 0
local fy=cn+(o.up[M]or 0)if dy>fy then
local al=w.cost(b,f)local av=f.pub and'gov'or'biz'if dB then
if w.build(b,M,true)then hh=true end
elseif tJ(b,M)then
a.pay({b.id,av},'world',b[av]>al//4 and al//4 or 0,'repair');hh=true
elseif f.pub and b.gov>=al//2 then
if w.build(b,M)then
a.pay('world',{b.id,'gov'},al//2,'grant');a.pay({b.id,'gov'},'world',al,'build');hh=true
end
elseif not f.pub and b[av]>=al then
if w.build(b,M)then a.pay({b.id,av},'world',al,'build');hh=true end
end
elseif cn>0 and j2(b,f,o.res*5//4)<cn then
local k=y_(b,M)if k then
w.close(b,k,'few')if not dB then a.news({'01-','01-'},b.id,w.pair(b),f.name)end
hh=true
end
end
o=w.scan(b)end
end
return hh
end
function w.year(b)local q=a.st
local c=q.hero
for k=1,#b.plots do
local g=b.plots[k]local f=ae.list[g&63]if f and h7(g)==gn then
local a0,aP=ij(g),w.ownerOf(g)local l=a6(q.seed,a.year(),b.id*1000+k,31)%100
local b2=aP==2 or c and(c.home and c.home.town==b.id and c.home.plot==k or c.job and c.job.town==b.id and c.job.plot==k)local cr=f.pub and a.Civic and a.Civic.keep and a.Civic.keep(b,f)local ui=cr and a.clamp(60-cr*30//100,15,60)or 30
if w.wear then ui=ui*w.wear(b,k)//100 end
if l<ui and a0>1 then a0=a0-1
elseif l<6 and a0==1 and not b2 and(w.scan(b).n[g&63]or 0)>1 then w.close(b,k,'worn');a0=nil end
if a0 and aP~=2 and a0<=6 and not(cr and cr<100)then
local av=f.pub and'gov'or f.cap>0 and'folk'or'biz'local cc=w.fix(b,k)
if b[av]>=cc*6 then a.pay({b.id,av},'world',cc*2,'repair');a0=a0+2 end
end
if a0 and a0~=ij(b.plots[k])then b.plots[k]=qw(b.plots[k],a0);w.touch(b)end
end
end
local l=a6(q.seed,a.year(),b.id,11)%100
local o=w.scan(b)local bA=o.res
if l<12 then
local z=(bA>=3000 and a.year()>=1925)and'plant'or(bA>=900 or bA>=400 and w.rail(b))and'factory'or bA>=100 and'workshop'or'farm'if z=='farm'and J.around(b,'p')==0 then return end
local kj=w.build(b,ae.by[z])if not kj and z~='farm'and z~='workshop'then
local dN=ae.by[z=='plant'and'factory'or'workshop']for k=#b.plots,1,-1 do
local g=b.plots[k]if not kj and g&63==dN and h7(g)==gn and w.ownerOf(g)==0 and not(a.st.hero and a.st.hero.job and a.st.hero.job.town==b.id and a.st.hero.job.plot==k)then
b.plots[k]=qw(g-dN+ae.by[z],10);w.touch(b);kj=true
end
end
end
if kj then
a.pay({b.id,'biz'},'world',w.cost(b,ae.list[ae.by[z]]),'build')a.news({'020','020'},b.id,w.pair(b),ae.list[ae.by[z]].name)end
elseif l<18 then
local Q={}for k=1,#b.plots do
local g=b.plots[k]local f=ae.list[g&63]local Co=(f and f.tags or''):find('food',1,true)and#w.find(b,'food')<2
if f and f.cat=='prod'and h7(g)==gn and w.ownerOf(g)~=2 and not Co then Q[#Q+1]=k end
end
if#Q>1 then
local k=Q[a6(q.seed,a.year(),b.id,12)%#Q+1]local f=w.at(b,k)a.news({'021','021'},b.id,w.pair(b),f.name)w.close(b,k,'bust')end
end
end
function w.found(b)
local cb=a.st.seed
local function c(j)return a6(cb,b.id,j,21)end
local fs,j3,i1,kX=J.around(b,'p'),J.around(b,'f'),J.around(b,'h'),J.around(b,'w')local function cs(z,j)for C=1,j do w.build(b,ae.by[z],true)end end
local l=b.rank
if l==4 then for C=1,3 do gU(b)end elseif l==3 then gU(b)end
if l==1 then
cs('farm',fs>0 and 1+c(1)%5 or 1)if kX>0 and c(2)%2==0 then cs('fishery',1+c(4)%2)end
if j3>0 and c(3)%2==0 then cs('sawmill',1)end
if c(5)%4==0 then cs('workshop',1)end
elseif l==2 then
cs('farm',1+c(3)%3);cs('workshop',2+c(1)%4)if j3>0 then cs('sawmill',1)end
if kX>0 then cs('fishery',1)end
if i1>0 and c(2)%2==0 then cs('mine',1)end
if w.rail(b)then cs('factory',1+c(4)%2)end
elseif l==3 then
cs('farm',c(3)%3);cs('workshop',3+c(4)%4);cs('factory',3+c(1)%4)if i1>0 and c(2)%2==0 then cs('mine',1)end
else
cs('workshop',6);cs('factory',15+c(1)%4)end
for C=1,200 do if not w.week(b,true)then break end end
for k=1,#b.plots do
if b.plots[k]==0 then
local l=a6(cb,b.id,k,62)%100
if l<(#b.plots>72 and 30 or 9)then
local M=l%3==0 and ae.by.workshop or 1+a6(cb,b.id,k,63)%2
b.plots[k]=bj(M,j9,a6(cb,b.id,k,64)%11,0,l<4 and 0 or 1+l%4)end
end
end
w.touch(b)if w.scan(b).free<#b.plots//12 then
for k=1,#b.plots do
local g=b.plots[k]local f=ae.list[g&63]local l=a6(cb,b.id,k,65)%100
if f and f.cap>0 and l<14 then
a.st.outside=a.st.outside+hU(g)
b.plots[k]=l<5 and 0 or bj(g&63,j9,0,0,l<10 and 0 or 1+l%4)end
end
w.touch(b)end
local o=w.scan(b)b.folk,b.biz,b.gov=o.res*300,o.jobs*500,o.res*100
a.st.world=0;a.st.worldBig=-1
b.rank=nil
end
end
do
local a=Sim
local d,ae,J,w=a.L,a.K,a.W,a.Town
local E={}
a.Hero=E
local V=a.clamp
E.CAUSE={hunger={'022','022'},cold={'023','023'},ill={'024','024'},age={'025','025'},work={'026','026'},gloom={'027','027'},tired={'028','028'},
}function E.age()local c=a.st.hero;return c.age0+(a.st.day-c.day0)//336 end
function E.top()local i=E.age()local ax=i<=50 and 100 or V(100-(i-50)*3//2,30,100)if a.BodyParts and a.BodyParts.get(a.st.hero,'lungs')>=1 and ax>90 then ax=90 end
return ax
end
function E.town()return a.st.towns[a.st.hero.town]end
function E.fx(an,aN)local c=a.st.hero
for f,v in pairs(an)do
local ax=f=='health'and E.top()or 100
if f=='health'and v<0 and a.st.level==1 and v>-100 then v=-math.max(1,-v*3//4)end
local y=V(c[f]+v,0,ax)
if f=='health'and y<c.health then
aN=aN or'ill'c.hurt[aN]=(c.hurt[aN]or 0)+c.health-y
if a.Legacy then a.Legacy.loss(c,aN,c.health-y)end
end
c[f]=y
end
end
E.POINTS,E.TOP=24,7
E.STATS={{{'029','029'},{'02A','02A'}},
{{'02B','02B'},{'02C','02C'}},{{'02D','02D'},{'02E','02E'}},{{'02F','02F'},{'02G','02G'}},{{'02H','02H'},{'02I','02I'}},
{{'02J','02J'},{'02K','02K'}},}function E.marked()local c=a.st.hero
local cT=c.traits
if not cT or c.shifts>=156 then return 0 end
return((cT.scar and(c.dress or 0)<=50)and 15 or 0)+(cT.record and 15 or 0)+((a.BodyParts and a.BodyParts.works(c,'ears')>=2 and not(c.things and c.things[16]))and 10 or 0)
end
function E.q(k)local c=a.st.hero;return(c.stats and c.stats[k]or 4)-4 end
function E.tire(j,hl)if j<=0 then return j end
local v=E.q(2)+(hl and E.q(1)or 0)local c=a.st.hero
if hl and a.BodyParts.works(c,'legs')>=1 and not(c.things and c.things[15])then j=j*3//2 end
return math.max(1,j*(10-v)//10)end
function E.name(c)c=c or a.st.hero
if c.name then return c.name end
if not c.n then return d(-149)end
return a.People.name({f=c.sex==2,n=c.n,s=c.s})end
function E.new(aL,av)local q=a.st
q.day=84
av=av or{}local c={town=aL,age0=av.age or 17,day0=q.day,cash=300,bank=0,health=100,energy=100,food=80,
mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[aL]=true},shifts=0,hurt={},sex=av.sex or 1,n=av.n,s=av.s,name=av.name,look=av.look,stats=av.stats or{4,4,4,4,4,4},traits={}}q.hero=c
if c.health>E.top()then c.health=E.top()end
if a.People then a.People.family(c,q.towns[aL])end
return c
end
function E.rumour(b)local aq,eB
for C,l in ipairs(J.roadsOf(b.id))do
local p=a.st.towns[l[1]==b.id and l[2]or l[1]]local r,C,B=w.labour(p)local j=B-r+#E.vacancies(p)if j>(eB or 0)then aq,eB=p,j end
end
return aq
end
local vc={60,25,10,5}local function x8(f,bE)local K=0
for o in f.tiers:gmatch('%d')do K=K+vc[tonumber(o)]end
local j=f.jobs*vc[bE]//K
return j>0 and j or 1
end
function E.pay(b,bE,bj)local j=w.wage(b,ae.tier[bE].pay)
if bj and a.Work and a.Work.payPct then j=j*a.Work.payPct(b,bj,bE)//100 end
return j
end
function E.post(c)local X=a.st.civ and a.st.civ.of
if X and a.st.towns[X.c]then return a.F(d(-150),w.name(a.st.towns[X.c]))end
local B=c.job
if B then return a.Work.title(a.st.towns[B.town],B.plot,B.tier)end
end
function E.works(c)return c.job~=nil or(a.st.civ and a.st.civ.of)~=nil end
function E.leads(b,fT)local q,cX,Q=a.st,J.reach(b.id),{}for z,p in ipairs(q.towns)do
if z~=b.id and cX[z]then
local ox=E.vacancies(p)if#ox>0 then Q[#Q+1]={id=z,n=#ox,mins=cX[z],vac=ox}end
end
end
table.sort(Q,function(i,o)if i.n~=o.n then return i.n>o.n end return i.id<o.id end)for j=#Q,fT+1,-1 do Q[j]=nil end
for C,t in ipairs(Q)do
for C,y in ipairs(t.vac)do if not E.unfit(y.tier,q.towns[t.id],y.plot)and(not t.best or y.tier>t.best.tier)then t.best=y end end
t.best,t.vac=t.best or t.vac[1],nil
end
return Q
end
function E.vacancyKey(b,y)return b.id*10000+y.plot*10+y.tier end
a.on('load',function(q)local c=q.hero
local ay=c and c.tried
if not ay then return end
for f in pairs(ay)do
if f<10000 then
local eV={}for j,y in pairs(ay)do eV[j<10000 and c.town*10000+j or j]=y end
c.tried=eV
break
end
end
end)function E.nextTier(f,bE)for o in f.tiers:gmatch('%d')do if tonumber(o)>bE then return tonumber(o)end end
end
function E.vacancies(b)local q,F=a.st,{}local o=w.scan(b)if o.vacWeek==q.day//7 then return o.vac end
o.vac,o.vacWeek=F,q.day//7
local r,C,B=w.labour(b)local gl=q.day//7
for k=1,#b.plots do
if w.isOpen(b,k)then
local f=w.at(b,k)if f.jobs>0 then
for o in f.tiers:gmatch('%d')do
local bE=tonumber(o)local ek=bE==4 and 2+x8(f,bE)//2 or 4+x8(f,bE)*(B>r and 6 or 2)if ek>90 then ek=90 end
if a.hash(q.seed,gl,b.id*1000+k,bE)%100<ek then F[#F+1]={plot=k,tier=bE}end
end
end
end
end
return F
end
local AN,AO=8*336,50
function E.unfit(bE,b,bj)local c,p=a.st.hero,ae.tier[bE]if c.edu<p.edu then
local R=c.job
local aP=b and R and R.town==b.id and R.plot==bj
if not(aP and p.edu==c.edu+1 and a.st.day-R.since>=AN and c.skill>=AO)then
return a.F(aP and p.edu==c.edu+1 and d(-151)
or d(-152),a.T(ae.edu[p.edu+1]))end
end
if c.skill<p.skill then return a.F(d(-153),p.skill,c.skill)end
end
function E.hire(b,k,bE)local c=a.st.hero
c.job={town=b.id,plot=k,tier=bE,since=a.st.day,due=0,miss=0,asked=0}if a.Bio then a.Bio.post(c)end
end
function E.tax(b,cg)local a_=a.Towns
if not(a_ and a_.ntax)then return 0,0 end
local ft=a_.stateAcc(b)return cg*a_.tax(b)//100,ft and cg*a_.ntax(b)//100 or 0,ft
end
local function jU(b,f)return{b.id,f and f.pub and'gov'or'biz'}end
function E.employer(c)local B=c.job
if not B then return end
local b=a.st.towns[B.town]local f=w.at(b,B.plot)return jU(b,f),f,b
end
function E.boss()local c=a.st.hero
local cP,f,b=E.employer(c)
if cP then return cP,E.pay(b,c.job.tier,c.job.plot),b,f end
end
function E.wage(b,bj,cg)a.pay(jU(b,w.at(b,bj)),'hero',cg,'wages')local o,j,ft=E.tax(b,cg)a.pay('hero',{b.id,'gov'},o,'tax')if ft then a.pay('hero',ft,j,'state')end
return cg-o-j,o+j
end
function E.settle(R)if not R or R.due<=0 then return end
local fh,iD=E.wage(a.st.towns[R.town],R.plot,R.due)R.due=0
return fh,iD
end
function E.lose(bz)local c=a.st.hero
E.settle(c.job)c.job=nil
a.news(bz,c.town)
a.note(a.T(bz))end
function E.closed(b,k,aN)local c=a.st.hero
if c.job and c.job.town==b.id and c.job.plot==k then
E.lose({'02Q','02Q'})if a.Echo then a.Echo.push('tl_shut',{})end
end
if c.home and c.home.town==b.id and c.home.plot==k then c.home=nil end
if a.People then a.People.closed(b,k)end
end
E.illNews={'02R','02R'}function E.medicate(c,b1)
local cz=c.ill
if not cz or cz.sev~=1 or cz.len<=cz.days+1 then return false end
cz.len=math.max(cz.days+1,cz.len-b1)return true
end
local function FY(c)local R=c.job
if R then
local fh,iD=E.settle(R)if fh then
a.news({'02S','02S'},c.town,a.money(fh),a.money(iD))
end
if R.miss>=3 then E.lose({'02T','02T'})else R.miss=0 end
end
end
local function F0(c)local q=a.st
local ab=c.home
local K=0
for C,b in ipairs(q.towns)do
for k=1,#b.plots do
local g=b.plots[k]
if g>>16&3==2 and g&63>0 and not(ab and ab.town==b.id and ab.plot==k)then
local n=w.yield(b,k)local av=ae.list[g&63].cap>0 and'folk'or'biz'if n>0 and b[av]>=n then a.pay({b.id,av},'hero',n,'profit');K=K+n end
end
end
end
if K>0 then a.news({'02U','02U'},c.town,a.money(K))end
if ab and ab.flat then
local b=q.towns[ab.town]if w.at(b,ab.plot)then a.pay('hero',{b.id,'biz'},math.min(c.cash,a.A.flatFee(b,ab.plot,ab.flat)),'rent')else c.home=nil end
end
if ab and ab.rent then
local b=q.towns[ab.town]local gg=w.rentAt(b,ab.plot)
if c.cash>=gg then
a.pay('hero',{b.id,'biz'},gg,'rent');ab.owe=0
if ab.town~=c.town then a.news({'02V','02V'},0,w.pair(b),a.money(gg))end
else
ab.owe=(ab.owe or 0)+1
if ab.owe>=2 then
c.home=nil
a.news({'02W','02W'},c.town)else
a.news({'02X','02X'},c.town)
end
end
end
c.tried={}ab=c.home
if ab and ab.town==c.town then
local b=q.towns[ab.town]local K=a.winter()and 70 or 40
if c.cash>=K then a.pay('hero',{b.id,'biz'},K,'keep')else
E.fx({clean=-20,mood=-8})a.news(a.winter()and{'02Y','02Y'}or{'02Z','02Z'},c.town)
end
end
if(c.dress or 0)>0 then c.dress=c.dress-1 end
end
function E.night(cZ)local q,c=a.st,a.st.hero
if c.prom and a.Secret then a.Secret.arrival()end
local sP=cZ~='street'local CL=c.health
local hA=a.weekday()if c.job and hA<=6 and c.did.shift~=q.day and not c.ill then c.job.miss=c.job.miss+1 end
local s9=0
while s9<2 and c.stock>0 and c.food<=75 do c.stock=c.stock-1;c.food=V(c.food+35,0,100);s9=s9+1 end
E.fx({food=-40,mood=-2,clean=-10})if cZ=='home'and c.clean<60 then c.clean=60 end
c.energy=cZ=='street'and(a.winter()and 40 or 60)or cZ=='friend'and 90 or 100
if c.food<=0 then
E.fx({health=-5,mood=-5},'hunger')a.news({'02a','02a'},c.town)elseif c.food<30 then
a.news({'02b','02b'},c.town)
end
if cZ=='street'then
E.fx({health=a.winter()and-6 or-2,mood=-6},'cold')a.news(a.winter()and{'02c','02c'}or{'02d','02d'},c.town)
end
if c.traits and c.traits.shell then E.fx({mood=-1})end
if c.mood<15 then E.fx({health=-1},'gloom')end
local cz=c.ill
if cz then
cz.days=cz.days+1
if cz.sev==1 then
E.fx({health=-2},'ill')if sP and c.food>0 and cz.days>=cz.len then
c.ill=nil
a.news({'02e','02e'},c.town)
elseif cz.days>cz.len+3 and a.rnd(100)<=15 then
cz.sev=2
a.news({'02f','02f'},c.town)end
else
E.fx({health=-4},'ill')local tF=3
if q.level~=3 and not w.has(E.town(),'heal2')then
tF=tF+(q.level==1 and 3 or 1)+math.max(0,E.q(2))//2
end
if sP and c.food>=40 and a.rnd(100)<=tF then
cz.sev,cz.len=1,cz.days+5
a.news({'02g','02g'},c.town)
end
end
if c.energy>60 then c.energy=60 end
else
local aX=4
if c.food<30 then aX=aX*2 end
if cZ=='street'and a.winter()then aX=aX*4 end
if c.clean<20 then aX=aX*2 end
if E.age()>60 then aX=aX*2 end
aX=aX*(8-E.q(6))//8
if a.BodyParts.get(c,'lungs')>=1 then aX=aX*(a.BodyParts.get(c,'lungs')+1)end
if a.rnd(1000)<=a.risk(aX)then
c.ill={sev=1,days=0,len=4+a.rnd(4)}a.news(E.illNews,c.town)elseif sP and c.food>=40 then E.fx({health=2})end
end
if c.health>E.top()then c.health=E.top()end
q.day,q.min=q.day+1,0
c.lostDay=CL-c.health
local Y=q.day
if Y%7==6 then FY(c)end
if Y%7==0 then F0(c)end
for z,b in ipairs(q.towns)do if z%7==Y%7 then w.week(b)end end
if Y%336==0 then E.newYear()end
if a.People then a.People.day()end
if Y%7==0 then a.fire('week')end
a.fire('night',cZ)
for f,y in pairs(c.hurt)do c.hurt[f]=y-(y+9)//10 end
if c.health<=0 then E.die()end
end
function E.newYear()local q,c=a.st,a.st.hero
for C,b in ipairs(q.towns)do w.year(b)end
if c.bank>0 then
a.pay('world','bank',c.bank//50,'interest')end
local i=E.age()
if i>=60 then
local aX=(i-58)*(i-58)//4
if a.rnd(1000)<=a.risk(aX)then c.health=0;c.hurt={age=100}end
end
if a.People then a.People.year()end
a.fire('year')a.news({'02h','02h'},0,a.year(),i)end
function E.die()
local c=a.st.hero
if c.dead then return end
local fA,fT='ill',0
for f,y in pairs(c.hurt)do if y>fT or y==fT and y>0 and f<fA then fA,fT=f,y end end
c.dead={cause=fA,age=E.age(),day=a.st.day,town=c.town}end
end
do
local a=Sim
local d,af=a.L,a.F
local E=a.Hero
local cx={}a.BodyParts=cx
local ro={{id='eyes',n={'02i','02i'},lv={{'02j','02j'},{'02k','02k'},{'02l','02l'},{'02m','02m'}},st={{},{},{6,2},{6,3}},aid={2,{'02n','02n'}}},{id='ears',n={'02o','02o'},lv={{'02p','02p'},{'02q','02q'},{'02r','02r'}},st={{},{},{}},aid={2,{'02s','02s'}}},
{id='arms',n={'02t','02t'},lv={{'02u','02u'},{'02v','02v'},{'02w','02w'}},st={{},{3,1},{1,2,3,2}},aid={2,{'02x','02x'}}},{id='legs',n={'02y','02y'},lv={{'02u','02u'},{'02z','02z'},{'02+','02+'}},st={{},{3,1},{3,2,2,1}},aid={2,{'02-','02-'}}},
{id='back',n={'030','030'},lv={{'031','031'},{'032','032'}},st={{},{}}},{id='lungs',n={'033','033'},lv={{'02u','02u'},{'034','034'},{'035','035'}},st={{},{},{2,1}}},
{id='heart',n={'036','036'},lv={{'037','037'},{'038','038'}},st={{},{}}},{id='stomach',n={'039','039'},lv={{'03A','03A'},{'03B','03B'}},st={{},{}}},{id='appendix',n={'03C','03C'},lv={{'03D','03D'},{'03E','03E'}},st={{},{}}},
}local hc={}for k,g in ipairs(ro)do hc[g.id]=g end
cx.PARTS=ro
cx.AIL={heart='heart',tb='lungs',ulcer='stomach',back='back',copd='lungs',sugar='blood',tumor='any'}local function Z(c)c=c or a.st.hero
local e=c.body
if not e then e={};c.body=e end
c.aid=c.aid or{}
local b=c.traits
if b and(b.blind or b.eye or b.leg or b.arm or b.lame or b.deaf or b.lungs)then
if b.blind then e.eyes=3 elseif b.eye then e.eyes=math.max(e.eyes or 0,2)end
if b.leg then e.legs=2;if b.leg==2 then c.aid.legs=true end elseif b.lame then e.legs=math.max(e.legs or 0,1)end
if b.arm then e.arms=2;if b.arm==2 then c.aid.arms=true end end
if b.deaf then e.ears=2 end
if b.lungs then e.lungs=math.max(e.lungs or 0,1)end
b.blind,b.eye,b.leg,b.arm,b.lame,b.deaf,b.lungs=nil,nil,nil,nil,nil,nil,nil
end
return e
end
cx.rec=Z
local function br(z)return hc[z]end
function cx.get(c,z)return Z(c)[z]or 0 end
function cx.works(c,z)local y=cx.get(c,z)local g=br(z)if y>0 and g.aid and c.aid and c.aid[z]and y<=g.aid[1]then return 0 end
return y
end
function cx.set(c,z,cd,gs)local e=Z(c)local ay=e[z]or 0
if cd==ay or(cd<ay and not gs)then return false end
local g=br(z)local q=g.st
for C,m in ipairs({{q[ay+1],1},{q[cd+1],-1}})do
local v=m[1]for k=1,#v,2 do c.stats[v[k]]=a.clamp(c.stats[v[k]]+m[2]*v[k+1],1,10)end
end
e[z]=cd>0 and cd or nil
if c.aid and c.aid[z]then
local jT=br(z)if jT.aid and ay>0 and ay<=jT.aid[1]then local v=q[ay+1];for k=1,#v,2 do c.stats[v[k]]=a.clamp(c.stats[v[k]]-v[k+1],1,10)end end
if cd>(jT.aid and jT.aid[1]or 0)or cd<ay then c.aid[z]=nil
else local v=q[cd+1];for k=1,#v,2 do c.stats[v[k]]=a.clamp(c.stats[v[k]]+v[k+1],1,10)end end
end
return true
end
function cx.give(c,z)Z(c)if c.aid[z]then return end
c.aid[z]=true
local g,y=br(z),cx.get(c,z)
if g.aid and y>0 and y<=g.aid[1]then
local v=g.st[y+1]for k=1,#v,2 do c.stats[v[k]]=a.clamp(c.stats[v[k]]+v[k+1],1,10)end
end
end
function cx.name(z)return br(z).n end
function cx.word(c,z)local g=br(z);return g.lv[cx.get(c,z)+1]end
local Ay={see={'03F','03F'},hear={'03G','03G'},
arm={'03H','03H'},leg={'03I','03I'},back={'03J','03J'},lungs={'03K','03K'},heart={'03L','03L'},
}local function aj(f)return a.T(Ay[f])end
function cx.able(c,bF)c=c or a.st.hero
local nH,wo,oZ,fP=cx.works(c,'eyes'),cx.works(c,'ears'),cx.works(c,'arms'),cx.works(c,'legs')if bF=='see'then return nH>=3 and aj('see')or nil
elseif bF=='hear'then return wo>=2 and aj('hear')or nil
elseif bF=='drive'then
if nH==1 or nH>=3 then return aj('see')end
if oZ>=2 then return aj('arm')end
if fP>=2 then return aj('leg')end
elseif bF=='cycle'then
if nH>=3 then return aj('see')end
if fP>=1 then return aj('leg')end
elseif bF=='heavy'then
if nH>=3 then return aj('see')end
if oZ>=2 then return aj('arm')end
if fP>=2 then return aj('leg')end
elseif bF=='stand'then return fP>=2 and aj('leg')or nil
elseif bF=='army'then
if cx.get(c,'eyes')>=2 then return aj('see')end
if wo>=2 then return aj('hear')end
if oZ>=1 then return aj('arm')end
if fP>=1 then return aj('leg')end
if cx.get(c,'lungs')>=2 then return aj('lungs')end
if cx.get(c,'heart')>=1 then return aj('heart')end
elseif bF=='fight'then
if cx.get(c,'eyes')>=2 then return aj('see')end
if oZ>=1 then return aj('arm')end
if fP>=1 then return aj('leg')end
if cx.get(c,'heart')>=1 then return aj('heart')end
end
end
function cx.marked(c)Z(c)for C,z in ipairs({'eyes','ears','arms','legs'})do if cx.works(c,z)>=(z=='eyes'and 2 or 1)then return true end end
return false
end
function cx.lines(c)local F={}for C,g in ipairs(ro)do
local z=g.id
local y=cx.get(c,z)local r=a.T(g.lv[y+1])if y>0 and g.aid and c.aid and c.aid[z]then r=r..' ('..a.T(g.aid[2])..')'end
F[#F+1]={a.T(g.n),r,y>0}end
return F
end
local A8={{'drive',{'03M','03M'}},{'cycle',{'03N','03N'}},{'heavy',{'03O','03O'}},
{'army',{'03P','03P'}},{'fight',{'03Q','03Q'}},{'see',{'03R','03R'}}}function cx.closed(c)local F={}for C,r in ipairs(A8)do if cx.able(c,r[1])then F[#F+1]=a.T(r[2])end end
return table.concat(F,', ')
end
local function ek(j)return a.rnd(1000)<=j end
local z9={mine=true,plant=true,factory=true,sawmill=true}a.on('year',function()local c=a.st and a.st.hero
if not c or c.dead then return end
local i=E.age()local hq=function(g)a.news(g,0)end
if i>=40 and cx.get(c,'eyes')==0 and ek(i>=55 and 120 or 60)then
cx.set(c,'eyes',1);hq({'03S','03S'})end
if i>=60 and cx.get(c,'ears')==0 and ek(i>=72 and 90 or 40)then
cx.set(c,'ears',1);hq({'03T','03T'})end
local R=c.job
local f=R and a.Town.at(a.st.towns[R.town],R.plot)local Cg=f and z9[f.id]
if i>=45 and cx.get(c,'lungs')<2 and ek((Cg and 25 or 4)*(cx.get(c,'lungs')+1))then
cx.set(c,'lungs',2);hq({'03U','03U'})
end
end)a.on('week',function()local c=a.st and a.st.hero
if not c or c.dead or c.ill or c.jail or not a.winter()then return end
local i,xs=E.age(),cx.get(c,'lungs')local aX=3*(xs+1)*(i>=65 and 4 or i<=5 and 2 or 1)*(c.home and 1 or 3)if a.rnd(10000)>aX then return end
c.ill={sev=2,days=0,len=10,k='pneu'}E.fx({health=-math.min(12,math.max(0,c.health-10))},'ill')a.news({'03V','03V'},0)if xs==0 and a.rnd(10)==1 then cx.set(c,'lungs',1)end
end)function cx.aids(e,b)local c=a.st.hero
for C,i in ipairs({{'eyes',1,300,{'03W','03W'}},{'ears',2,400,{'03X','03X'}}})do
local z=i[1]local y=cx.get(c,z)if y>=1 and y<=i[2]and not(c.aid and c.aid[z])then
local K=a.px(i[3])e[#e+1]={'b',a.T(i[4]),function()if c.cash<K then return a.note(d(-226))end
a.pay('hero',{b.id,'biz'},K,'care')cx.give(c,z)a.note(z=='eyes'and d(-227)
or d(-228))end,a.money(K),c.cash<K and d(-226)or nil}end
end
end
function cx.PARTS_WORD(z,cd)
local g=hc[z]return{g.n[1]..': '..g.lv[cd+1][1],g.n[2]..': '..g.lv[cd+1][2]}end
end
do
local a=Sim
local d,af,E,w=a.L,a.F,a.Hero,a.Town
local V,L,N=a.clamp,math.min,math.max
local aQ={}a.Self=aQ
local oN={honest='crook',crook='honest',kind='cruel',cruel='kind',brave='coward',coward='brave',generous='greedy',greedy='generous',
diligent='lazy',lazy='diligent',careful='reckless',reckless='careful',loyal='faithless',faithless='loyal',modest='vain',vain='modest'}aQ.OPP=oN
function aQ.mark(f,j)local c=a.st and a.st.hero
if not c or not oN[f]then return end
c.trail=c.trail or{}c.trail[f]=(c.trail[f]or 0)+(j or 1)
aQ.touch()if a.Legacy then a.Legacy.deed(c,f,j or 1)end
if(f=='crook'or f=='cruel')and(j or 1)>0 then c.shame=c.town end
end
function aQ.good()return aQ.trail('kind')+aQ.trail('generous')end
local Ad=10
function aQ.far(aL)local c=a.st.hero
local D=c.shame and a.st.towns[c.shame]
if not(D and aL)then return c.shame~=nil end
if a.W.natOf(D)~=a.W.natOf(aL)then return true end
return a.W.dist(D.cells[1],aL.cells[1])>=Ad
end
a.on('night',function()local c=a.st and a.st.hero
if c and not c.dead and not(c.arr and c.arr[1]==c.town)then c.arr={c.town,a.st.day}end
end)function aQ.trail(f)local b=a.st.hero.trail or{};return(b[f]or 0)-(b[oN[f]]or 0)end
function aQ.assets(c)c=c or a.st.hero
local F={{'cash',c.cash},{'bank',c.bank}}for C,b in pairs(a.st.towns)do
if b.plots then
for k=1,#b.plots do
if b.plots[k]>>16&3==2 then
local f=w.at(b,k)local M=c.home and c.home.own and c.home.town==b.id and c.home.plot==k and'home'or a.Biz and a.Biz.of and a.Biz.of(b,k)and'biz'or f and'house'or'plot'F[#F+1]={M,w.price(b,k),b.id,k}end
end
end
end
if a.Things and a.Things.worth then local y,j=a.Things.worth();if j>0 then F[#F+1]={'car',y}end end
if a.Money and a.Money.papers then local y=a.Money.papers();if y>0 then F[#F+1]={'paper',y}end end
return F
end
local function iF(c)local r=0
for C,i in ipairs(aQ.assets(c))do r=r+i[2]end
local cu=a.st.px or 10000
return r//100*10000//cu
end
aQ.wealth=iF
local g9={}function aQ.class(c)c=c or a.st.hero
if g9.day~=a.st.day or g9.cash~=c.cash or g9.bank~=c.bank or g9.h~=c then g9.day,g9.cash,g9.bank,g9.h,g9.w=a.st.day,c.cash,c.bank,c,iF(c)end
local r=g9.w
return r<20 and 1 or r<150 and 2 or r<2000 and 3 or r<10000 and 4 or 5
end
local dX={day=-1}function aQ.tags(c)c=c or a.st.hero
local q=a.st
if dX.day==q.day and dX.h==c and dX.cash==c.cash then return dX.t end
local b,c0={},a.BodyParts
local f4=aQ.class(c)b.destitute,b.poor,b.rich,b.wealthy=f4==1,f4<=2,f4==5,f4>=4
local R=c.job
b.jobless=not E.works(c)b.worker=R and R.tier==1 or false
b.clerk=R and R.tier==2 or false
b.boss=R and R.tier>=3 or false
b.mayor=q.civ and q.civ.of~=nil or false
b.owner=c.home and c.home.own or false
b.tenant=c.home and not c.home.own and not c.home.kin or false
b.homeless=not c.home
b.educated=(c.edu or 0)>=2
b.unschooled=(c.edu or 0)==0
local fC=c.fame and c.fame[c.town]or 0
b.famous,b.unknown,b.notorious=fC>=50,fC<10 and fC>-10,fC<=-30
local cT=c.traits or{}b.record,b.foreign,b.veteran,b.scarred,b.shell=cT.record and true or false,cT.foreign and true or false,(q.mil and q.mil.vet)and true or false,cT.scar and true or false,cT.shell and true or false
if c0 then
b.lame=c0.works(c,'legs')>=1
b.blind=c0.get(c,'eyes')>=3
b.deaf=c0.works(c,'ears')>=2
b.maimed=c0.marked(c)end
b.sick=c.ill~=nil or c.inj~=nil
b.indebted=a.Money and a.Money.owed and a.Money.owed()>0 or false
local i=E.age()b.young,b.old=i<25,i>=60
b.woman=c.sex==2
local xv,fq=false,false
for C,g in ipairs(c.pp or{})do if g.mate then xv=true end end
fq=q.fam and q.fam.kids and#q.fam.kids>0 or false
b.married,b.parent=xv,fq
local p=E.q
b.strong,b.weak=p(1)>=2,p(1)<=-2
b.sharp,b.slow=p(4)>=2,p(4)<=-2
b.charming,b.plain=p(5)>=2,p(5)<=-2
b.lucky,b.unlucky=p(6)>=2,p(6)<=-2
b.dirty=(c.clean or 50)<30
b.dressed=(c.dress or 0)>50
for C,f in ipairs({'honest','kind','brave','generous','diligent','careful','loyal','modest'})do
local y=aQ.trail(f)b[f],b[oN[f]]=y>=2,y<=-2
end
if a.Perks then for f in pairs(c.perks or{})do b['pk_'..f]=true end end
local zm=c.tm and c.tm.have
if zm then for f in pairs(zm)do b['te_'..f]=true end end
dX.day,dX.h,dX.cash,dX.t=q.day,c,c.cash,b
return b
end
function aQ.is(cK)return aQ.tags()[cK]and true or false end
function aQ.touch()dX.day=-1;g9.day=-1 end
local function wD()dX.day,dX.h,dX.t=-1,nil,nil;g9.day,g9.h=-1,nil end
a.on('begin',wD);a.on('load',wD)function aQ.regardParts(aL)local c=a.st.hero
local b=aQ.tags(c)local F={}local function aa(j,r)if j~=0 then F[#F+1]={j,r}end end
local f4=aQ.class(c)local ut=E.age()<25
aa(f4==1 and(ut and-1 or-2)or f4==2 and(ut and 0 or-1)or f4==4 and 1 or f4==5 and 2 or 0,d(-229))aa(b.mayor and 2 or b.boss and 1 or b.worker and-1 or(b.jobless and not ut and f4<=2)and-1 or 0,d(-230))
aa((c.edu or 0)>=3 and 1 or 0,d(-231))local fC=aL and c.fame and c.fame[aL.id]or 0
aa(fC>=80 and 2 or fC>=50 and 1 or fC<=-30 and-2 or fC<=-10 and-1 or 0,d(-232))local bB,dM=aQ.far(aL),aQ.good()local ay=(c.traits or{}).recDay and a.st.day-c.traits.recDay>=5*336 and dM>=3
aa(b.record and((bB or ay)and-1 or-2)or 0,(bB or ay)and d(-233)or d(-234))aa(b.foreign and-1 or 0,d(-235))aa((b.dirty and-1 or 0)+(b.dressed and 1 or 0)+(b.scarred and-1 or 0),d(-236))
aa(b.charming and 1 or b.plain and-1 or 0,d(-237))aa((b.blind or b.maimed)and f4<=3 and-1 or 0,d(-238))aa(b.honest and 1 or b.crook and not bB and-1 or 0,d(-239))aa(aL and c.arr and c.arr[1]==aL.id and a.st.day-c.arr[2]>=10*336 and 1 or 0,d(-240))
aa(dM>=6 and 1 or 0,d(-241))return F
end
function aQ.regard(aL)local j=0
for C,g in ipairs(aQ.regardParts(aL or E.town()))do j=j+g[1]end
return V(j,-3,3)end
function aQ.meetWord(l)local k=V(l,-3,3)+4
return(d(-242)):match(('[^|]*|'):rep(k-1)..'([^|]*)')
end
function aQ.lean(aL)return 100+aQ.regard(aL)*15 end
function aQ.fame(z,j)local c=a.st.hero
c.fame=c.fame or{}local b=a.st.towns[z]if j>0 and b then j=N(1,j*aQ.lean(b)//100)end
c.fame[z]=V((c.fame[z]or 0)+j,-100,100)aQ.touch()return c.fame[z]
end
local function kW(f,c)if f=='age'then return E.age()elseif f=='regard'then return aQ.regard()elseif f=='class'then return aQ.class(c)elseif f=='fame'then return c.fame and c.fame[c.town]or 0
elseif f=='edu'then return c.edu or 0 elseif f=='tier'then return c.job and c.job.tier or 0
elseif f=='cash'then aQ.class(c);return g9.w
elseif f:sub(1,6)=='trail.'then return aQ.trail(f:sub(7))elseif f:sub(1,2)=='n.'then return a.Check.n(f:sub(3))elseif f:sub(1,3)=='sk.'then return a.Check.sk(f:sub(4))elseif f:sub(1,4)=='rep.'then return a.Rep and a.Rep.get(f:sub(5))or 0
elseif f=='yrs'then return c.arr and c.arr[1]==c.town and(a.st.day-c.arr[2])//336 or 0
elseif f=='skill'then return c.skill or 0
elseif f=='kids'then return a.st.fam and a.st.fam.kids and#a.st.fam.kids or 0
elseif f:match('^s%d$')then return c.stats[tonumber(f:sub(2))]or 0 end
return 0
end
local function Fs(m,c,b)local f,cm,j=m:match('^([%w%.]+)([<>=]+)(%-?%d+)$')if f then
local y,A=kW(f,c),tonumber(j)if cm=='>='then return y>=A elseif cm=='<='then return y<=A elseif cm=='>'then return y>A elseif cm=='<'then return y<A end
return y==A
end
if m:sub(1,1)=='!'then return not b[m:sub(2)]end
return b[m]and true or false
end
function aQ.match(h3)if not h3 or h3==''then return true end
local c=a.st.hero
local b=aQ.tags(c)for m in h3:gmatch('%S+')do if not Fs(m,c,b)then return false end end
return true
end
function aQ.weight(h3)if not h3 or h3==''then return 100 end
local r=100
for br in h3:gmatch('%S+')do
local a0,dw=br:match('^(.-):(%d+)$')if a0 and aQ.match((a0:gsub('&',' ')))then r=r*tonumber(dw)//100 end
end
return r
end
local uv=a.data(1,0,88,{b_dog=1,b_gas=2,b_river=3,b_mush=4,b_roof=5,b_bone=6,house_mice=7,house_wall=8,house_leak=8,house_guests=9,house_lodger=10,house_orchard=11,req_1=12,req_2=13,req_3=14,req_4=15,req_5=16,req_6=17,pal_fish=18,pal_drink=19,pal_blood=20,pal_alibi=21,pal_money=22,pal_wed=23,pal_bet=24,pal_word=25,pal_home=26,wk_1=27,wk_2=28,wk_3=29,wk_4=30,wk_5=31,wk_6=32,wk_7=33,wk_8=34,wk_9=35,wj_1=36,wj_2=37,wj_3=38,wj_4=39,clash_3=40,clash_4=41,clash_5=42,clash_6=43,clash_7=10,clash_8=44,en_10=45,en_11=46,en_12=47,en_13=48,en_14=10,en_15=49,en_16=50,en_17=51,en_18=52,en_19=53,en_20=54,en_21=55,s_blind=56,s_lame=57,s_deaf=58,s_rich=59,s_ball=60,s_bread=61,s_shoes=62,s_papers=63,s_record=64,s_trusted=65,s_fence=66,s_seat=67,s_vet=68,s_scar=69,s_famous=70,s_notor=71,s_letters=72,s_lecture=73,s_woman=74,s_young=75,s_kids=76,s_spouse=77,s_owed=78,s_night=79,d_wallet=80,d_old=81,d_class=82,q_debtor=83,fk_fire=84,fk_sign=85,fk_med=86,fk_card=87,fk_door=88})aQ.AFF=uv
function aQ.choose(Q,M)if not Q or#Q==0 then return nil end
local K,nb=0,{}for k,z in ipairs(Q)do
local r=aQ.weight(uv:get(M and M..'_'..z or tostring(z)))nb[k]=r;K=K+r
end
if K<=0 then return nil end
local l=a.rnd(K)for k,r in ipairs(nb)do l=l-r;if l<=0 then return Q[k]end end
return Q[#Q]end
function aQ.need(bT)
if not bT then return end
local c=a.st.hero
if bT.body and a.BodyParts then local aj=a.BodyParts.able(c,bT.body);if aj then return aj end end
if bT.edu and(c.edu or 0)<bT.edu then return af(d(-152),a.T(a.K.edu[bT.edu+1]))end
if bT.regard and aQ.regard()<bT.regard then return bT.why and a.T(bT.why)or d(-243)end
if bT.rule and not aQ.match(bT.rule)then return bT.why and a.T(bT.why)or d(-244)end
end
function aQ.deed(eo)if eo then aQ.mark(eo)end
end
local uW={health={'03r','03r'},energy={'03s','03s'},food={'03t','03t'},mood={'03u','03u'},fame={'03v','03v'},skill={'03w','03w'},stock={'03x','03x'},trust={'03y','03y'},
cond={'03z','03z'},clean={'03+','03+'},rec={'03-','03-'}}local function mZ(j)return(j>0 and' +'or' ')..j end
function aQ.apply(an,D)D=D or{}local h=an
if D.as then
h={}for f,y in pairs(an)do
if D.as[f]or h[f]==nil then h[D.as[f]or f]=y end
end
end
local q,c=a.st,a.st.hero
local b=D.town or E.town()local a1=D.parts or{}local bY={}local function aa(f,j)bY[f]=j;if j~=0 then a1[#a1+1]={uW[f],mZ(j)}end end
if h.price and c.cash<h.price then
return nil,a.F(d(-256),a.money(h.price))
end
if h.civicWork then
local aj=a.Civic.project(b,h.civicWork,h.price)if aj then return nil,aj end
end
if h.price then
a.pay('hero',{b.id,'gov'},h.price,'project')bY.cash=-h.price
a1[#a1+1]='-'..a.money(h.price)end
if h.itemId then a.Things.give(h.itemId)end
local o=h.cash
if o and o~=0 then
local j=o*(D.unit or(a.Story and a.Story.RATE or 40))if j>0 then
local fi=h.from or D.from or'folk'local bg=fi~='world'and(b[fi]or 0)>=j and{b.id,fi}or'world'a.pay(bg,'hero',j,h.why or D.pay or'scene')else
j=-L(-j,c.cash)local nF=h.to or D.to or'folk'
if j<0 then a.pay('hero',nF=='world'and'world'or{b.id,nF},-j,h.why or D.pay or'scene')end
end
bY.cash=(bY.cash or 0)+j
if j~=0 then a1[#a1+1]=(j>0 and'+'or'-')..a.money(math.abs(j))end
end
if h.stress and a.Mind then a.Mind.change(c,h.stress)end
local c4=(h.mood or 0)-(h.stress or 0)
for C,f in ipairs({'health','energy','food','mood','clean'})do
local v=f=='mood'and c4 or h[f]if v and v~=0 then
local cp=c[f]if v<0 and(f=='health'or f=='food')then v=-L(-v,N(0,cp-(D.floor or 15)))end
if v~=0 then E.fx({[f]=v},D.why)end
aa(f,c[f]-cp)end
end
if h.skill and h.skill~=0 then
local j=V(c.skill+h.skill,0,N(c.skill,D.top or 100))-c.skill
c.skill=c.skill+j;aa('skill',j)end
local l=(h.stock or 0)+(h.rations or 0)*2
if l~=0 then local j=N(0,c.stock+l)-c.stock;c.stock=c.stock+j;aa('stock',j)end
if h.fame and h.fame~=0 then local cp=c.fame and c.fame[b.id]or 0;aa('fame',aQ.fame(b.id,h.fame)-cp)end
if h.rec then c.hasRec=true;a1[#a1+1]={uW.rec,''}end
if h.trust and h.trust~=0 then
local av=D.who
if not av then for C,g in ipairs(c.pp)do if g.town==b.id and not g.kin and(not av or g.rel>av.rel)then av=g end end end
if av then local cp=av.rel;av.rel=V(cp+h.trust,0,100);av.last=q.day;aa('trust',av.rel-cp)end
end
if h.meds then E.medicate(c,D.meds or 3)end
local nS=h.cond and h.cond~=0 and c.home
if nS and nS.own then
local gw=q.towns[nS.town]local g=gw.plots[nS.plot]local y=V(w.condOf(g)+h.cond,1,10)if y~=w.condOf(g)then gw.plots[nS.plot]=w.setCond(g,y);w.touch(gw);aa('cond',y-w.condOf(g))end
end
local p=h.stats
if p then c.stats=c.stats or{4,4,4,4,4,4};for k=1,#p,2 do c.stats[p[k]]=V(c.stats[p[k]]+p[k+1],1,9)end end
if h.raise and c.job then
local j=E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)*h.raise//100
c.job.plus=(c.job.plus or 0)+j
end
if h.case and a.Law then a.Law.open(b.id,h.case[1],h.case[2]*(a.Story and a.Story.RATE or 40),h.case[3],h.case[4])end
if h.quit and c.job then E.lose(type(h.quit)=='table'and h.quit or{'041','041'})end
if h.mark then if type(h.mark)=='table'then aQ.mark(h.mark[1],h.mark[2])else aQ.mark(h.mark)end end
if h.body and a.BodyParts then a.BodyParts.set(c,h.body[1],h.body[2])end
if h.ail and a.Body and a.Body.catch then a.Body.catch(h.ail,true)end
aQ.touch()return a1,bY
end
function aQ.words(a1)if not a1 or#a1==0 then return''end
local D={}for k,g in ipairs(a1)do D[k]=type(g)=='table'and a.T(g[1])..g[2]or g end
return'('..table.concat(D,', ')..')'end
end
do
local a=Sim
local d,E,aQ=a.L,a.Hero,a.Self
local V,L,N=a.clamp,math.min,math.max
local bb={}a.Check=bb
function bb.cnt(f,j)local c=a.st.hero
c.cnt=c.cnt or{}c.cnt[f]=(c.cnt[f]or 0)+(j or 1)return c.cnt[f]
end
function bb.n(f)local o=a.st.hero.cnt;return o and o[f]or 0 end
bb.SK={{'talk',{'042','042'},'market shop store bank offices townhall'},{'trade',{'043','043'},'market shop store inn'},{'lead',{'044','044'},''},
{'med',{'045','045'},'clinic hospital pharmacy'},{'surv',{'046','046'},'farm fishery sawmill'},{'fight',{'047','047'},'police'},{'shoot',{'048','048'},'police'},{'sneak',{'049','049'},''},
{'probe',{'04A','04A'},'police court paper'},{'speech',{'04B','04B'},'theatre club paper court school'},{'money',{'04C','04C'},'bank offices'},{'manage',{'04D','04D'},''},{'build',{'04E','04E'},'workshop sawmill'},
{'cook',{'04F','04F'},'tavern cafe restaurant inn'},{'drive',{'04G','04G'},'depot station port'},{'teach',{'04H','04H'},'school college university library'},{'mind',{'04I','04I'},'hospital church'},
{'law',{'04J','04J'},'court townhall police'},{'eng',{'04K','04K'},'factory plant mine workshop fire'},}bb.SKBY={}for k,m in ipairs(bb.SK)do bb.SKBY[m[1]]=k end
function bb.sk(z)local b=a.st.hero.sk;return b and b[z]or 0 end
function bb.cap(pN)local c=a.st.hero
local aH=pN=='teacher'and 80 or pN=='book'and 65 or 45
return L(100,aH+(c.edu or 0)*5+E.q(4)*2)end
function bb.learn(z,j,pN)local c=a.st.hero
if not bb.SKBY[z]then return 0 end
c.sk=c.sk or{}local y,bL=c.sk[z]or 0,bb.cap(pN)
if y>=bL then return 0 end
j=N(1,j*(120-y)//120)c.sk[z]=L(bL,y+j)if a.Self then a.Self.touch()end
return c.sk[z]-y
end
local As={{'04L','04L'},{'04M','04M'},{'012','012'},{'04N','04N'},{'04O','04O'},{'04P','04P'}}
function bb.level(y)return a.T(As[y>=95 and 6 or y>=80 and 5 or y>=60 and 4 or y>=40 and 3 or y>=20 and 2 or 1])end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead or q.day%28>=7 then return end
local B=c.job
local b=B and q.towns[B.town]local f=b and a.Town.at(b,B.plot)
if f then
for C,m in ipairs(bb.SK)do if(' '..m[3]..' '):find(' '..f.id..' ',1,true)then bb.learn(m[1],2)end end
if B.tier>=3 then bb.learn('lead',2);bb.learn('manage',2)end
end
if not c.home then bb.learn('surv',2);bb.cnt('street')end
if c.car or c.cars then bb.learn('drive',1)end
end)bb.SEC={{'04Q','04Q'},{'04R','04R'},{'04S','04S'},{'04T','04T'},{'04U','04U'},{'04V','04V'},{'04W','04W'},}function bb.q(k)if k<=6 then return E.q(k)end
local c,p,cT=a.st.hero,E.q,aQ.trail
local be=E.age()local tv=a.Perks and a.Perks.has or function()return false end
local y
if k==7 then y=(p(4)+p(2))//2+cT('brave')//3+cT('diligent')//4
elseif k==8 then y=(p(2)+p(5))//2+(be>=35 and 1 or 0)+(aQ.is('veteran')and 1 or 0)+(tv('iron')and 2 or 0)-((c.mood or 50)<25 and 1 or 0)
elseif k==9 then y=(p(4)+p(6))//2+((c.edu or 0)>=2 and 1 or 0)+bb.sk('probe')//30
elseif k==10 then y=cT('diligent')//3+(aQ.is('veteran')and 1 or 0)+((c.shifts or 0)>=600 and 1 or 0)-(cT('reckless')>2 and 1 or 0)elseif k==11 then
local fC=c.fame and c.fame[c.town]or 0
y=(c.job and c.job.tier>=3 and 1 or 0)+(aQ.is('mayor')and 2 or 0)+fC//40+(be>=40 and 1 or 0)+p(5)//2+bb.sk('lead')//40
elseif k==12 then y=V((be-20)//10,0,4)+bb.n('crisis')//3
else y=p(2)//2+bb.n('crisis')//2+(tv('second')and 1 or 0)+(tv('iron')and 1 or 0)end
return V(y,-3,5)end
function bb.qName(k)return k<=6 and E.STATS[k][1]or bb.SEC[k-6]end
local fM={tired={'04X','04X'},hurt={'04Y','04Y'},ill={'024','024'},low={'04Z','04Z'},
skill={'03w','03w'},trade={'04a','04a'},years={'04b','04b'},hard={'04c','04c'},easy={'04d','04d'},body={'04e','04e'},feat={'04f','04f'},them={'04g','04g'},friend={'04h','04h'}}
bb.PART=fM
function bb.odds(o)local c=a.st.hero
local a1={}local function aa(aR,j)if j~=0 then a1[#a1+1]={aR,j}end end
local m=o.s or{}if m[1]then aa(bb.qName(m[1]),bb.q(m[1])*8)end
if m[2]then aa(bb.qName(m[2]),bb.q(m[2])*4)end
if o.sk=='job'then aa(fM.trade,(c.skill or 0)//5)elseif o.sk then aa(bb.SK[bb.SKBY[o.sk]][2],bb.sk(o.sk)//4)end
if o.history then aa({'04i','04i'},V(aQ.trail(o.history),-6,6))end
if o.dom and a.Perks then aa(fM.feat,a.Perks.bonus(o.dom))end
if o.g and a.Rep then aa(fM.them,a.Rep.get(o.g)//10)end
if o.p then aa(fM.friend,(o.p.rel or 0)//12)end
aa(fM.years,bb.q(12)*2)local v=o.d or 0
if v>0 then aa(fM.hard,-v)elseif v<0 then aa(fM.easy,-v)end
local dq=c.energy or 100
if dq<35 then aa(fM.tired,-L(12,(35-dq)//3))end
if c.inj then aa(fM.hurt,-8)end
if c.ill then aa(fM.ill,-5)end
if(c.mood or 50)<30 then aa(fM.low,-L(8,(30-c.mood)//4))end
if o.body and a.BodyParts then aa(fM.body,-a.BodyParts.works(c,o.body)*10)end
if(c.stress or 0)>=50 then aa({'04j','04j'},-(c.stress//10))end
if o.dom=='work'and(c.burnout or 0)>=60 then aa({'04k','04k'},-10)end
if o.sk and a.Career then aa({'04l','04l'},a.Career.bonus(c,o.sk))end
local j=50
for C,g in ipairs(a1)do j=j+g[2]end
return V(j,5,95),a1
end
function bb.word(j)
return j>=85 and d(-304)or j>=65 and d(-305)or j>=45 and d(-306)or j>=25 and d(-307)or d(-308)end
local function C0(I)local j=0
for k=1,#I do j=(j*31+I:byte(k))&0xffffff end
return j
end
function bb.roll(o,I)local q=a.st
local j,a1=bb.odds(o)local l=a.hash(q.seed or 1,q.day,C0(I or'?'))%100+1
local cB
if l<=j then cB=l<=N(1,j//10)and 2 or l>j-j//5 and 0 or 1
else cB=l>100-N(1,(100-j)//6)and-2 or-1 end
if cB>=1 then bb.cnt('ok')else bb.cnt('fail')end
if cB==2 then bb.cnt('crit')end
if o.dom=='danger'then bb.cnt('danger')end
if j<35 then aQ.mark('reckless')end
if o.sk and o.sk~='job'and cB>=0 and(o.d or 0)+40>=bb.sk(o.sk)then bb.learn(o.sk,cB==2 and 3 or 1)end
return cB,j,a1
end
local AG={[2]={'04r','04r'},[1]={'04s','04s'},[0]={'04t','04t'},[-1]={'04u','04u'},[-2]={'04v','04v'}}
function bb.say(cB,j,a1)local cD,nE={},{}table.sort(a1,function(i,e)return math.abs(i[2])>math.abs(e[2])end)for C,g in ipairs(a1)do
local O=a.T(g[1])if g[2]>0 and#cD<3 then cD[#cD+1]=O..(g[2]>=12 and' ++'or' +')elseif g[2]<0 and#nE<3 then nE[#nE+1]=O..(g[2]<=-12 and' --'or' -')end
end
local m=a.T(AG[cB]):upper()..' · '..d(-314)..bb.word(j)if#cD>0 then m=m..'\n'..d(-315)..table.concat(cD,', ')end
if#nE>0 then m=m..'\n'..d(-316)..table.concat(nE,', ')end
return m
end
end
do
local a=Sim
local d,aQ,bb=a.L,a.Self,a.Check
local iM={}a.Perks=iM
iM.LIST=a.data(89,36,36,nil)function iM.has(z)local g=a.st and a.st.hero and a.st.hero.perks;return g and g[z]~=nil end
function iM.bonus(B4)local c=a.st.hero
if not c.perks then return 0 end
local j=0
for k=1,iM.LIST.n do
local t=iM.LIST:get(k)if c.perks[t[1]]then
local e=t[6]for B=1,#e,2 do if e[B]==B4 then j=j+e[B+1]end end
end
end
return j
end
function iM.week()local q=a.st
local c=q.hero
if not c or c.dead then return end
c.perks=c.perks or{}if aQ.is('married')then bb.cnt('famweeks')end
for k=1,iM.LIST.n do
local t=iM.LIST:get(k)local d0,w0=c.perks[t[1]],aQ.match(t[5])
if not d0 and w0 then
c.perks[t[1]]=q.day
aQ.touch()if a.Press then a.Press.note('life',t[7]and{'06f','06f'}or{'06g','06g'},0,t[2],t[4])end
elseif d0 and t[7]and not w0 then
c.perks[t[1]]=nil
aQ.touch()if a.Press then a.Press.note('life',{'06h','06h'},0,t[2])end
end
end
end
a.on('week',iM.week)local EE=bb.roll
function bb.roll(o,I)
local cB,j,a1=EE(o,I)local c=a.st.hero
c.cnt=c.cnt or{}if cB>=1 then c.cnt.slump=0 elseif cB<=-1 then c.cnt.slump=(c.cnt.slump or 0)+1 end
return cB,j,a1
end
local cp
a.on('week',function()local c=a.st.hero
if not c or c.dead then return end
local f4=aQ.class(c)
if cp and cp>=3 and f4==1 then bb.cnt('ruin');bb.cnt('crisis')end
if(c.health or 100)<25 and a.st.day-(c.crisisDay or-999)>336 then c.crisisDay=a.st.day;bb.cnt('crisis')end
cp=f4
end)a.on('begin',function()cp=nil end);a.on('load',function()cp=nil end)
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead or q.day%28>=7 then return end
local yG=c.cnt and c.cnt.sh0
if yG and c.job then
local j=(c.shifts or 0)-yG
if j>=22 then aQ.mark('diligent')elseif j<8 then aQ.mark('lazy')end
end
c.cnt=c.cnt or{}c.cnt.sh0=c.shifts or 0
end)end
do
local a=Sim
local d,aQ,w=a.L,a.Self,a.Town
local V=a.clamp
local dz={}a.Rep=dz
dz.G={'workers','biz','police','crime','gov','intel','army','med','church','press'}dz.NAME={workers={'06i','06i'},biz={'06j','06j'},police={'06k','06k'},crime={'06l','06l'},
gov={'06m','06m'},intel={'06n','06n'},army={'06o','06o'},med={'06p','06p'},church={'06q','06q'},press={'06r','06r'}}dz.GIVES={workers={'06s','06s'},biz={'06t','06t'},
police={'06u','06u'},crime={'06v','06v'},gov={'06w','06w'},intel={'06x','06x'},
army={'06y','06y'},med={'06z','06z'},church={'06+','06+'},press={'06-','06-'}}local iJ={farm='workers',fishery='workers',sawmill='workers',mine='workers',workshop='workers',factory='workers',plant='workers',
station='workers',depot='workers',port='workers',fire='workers',bath='workers',park='workers',stadium='workers',market='biz',shop='biz',store='biz',tavern='biz',cafe='biz',restaurant='biz',inn='biz',bank='biz',offices='biz',police='police',court='gov',townhall='gov',post='gov',school='intel',college='intel',university='intel',library='intel',
theatre='intel',cinema='intel',club='intel',clinic='med',hospital='med',pharmacy='med',church='church',paper='press'}function dz.of(C3)return iJ[C3]end
function dz.at(b,bj)local f=b and bj and bj>0 and w.at(b,bj);return f and iJ[f.id]end
function dz.get(u)local l=a.st.hero.rep;return l and l[u]or 0 end
function dz.add(u,j,bw)local c=a.st.hero
if not c or j==0 or not dz.NAME[u]then return end
if not bw then
local fC=c.fame and c.fame[c.town]or 0
if fC<50 then c.repq=c.repq or{};table.insert(c.repq,{u,j,a.st.day});if#c.repq>24 then table.remove(c.repq,1)end;return end
end
c.rep=c.rep or{}c.rep[u]=V((c.rep[u]or 0)+j,-100,100)aQ.touch()end
local z6={honest={'police',1,'crime',-1},crook={'police',-2,'crime',2,'biz',-1},kind={'church',2,'workers',1},cruel={'workers',-2,'church',-2,'crime',1},brave={'army',1,'workers',1},coward={'army',-2},
generous={'church',2,'workers',1},greedy={'workers',-1,'church',-1,'biz',1},diligent={'biz',1,'workers',1},lazy={'biz',-1},loyal={'workers',1},faithless={'workers',-2,'biz',-1},modest={'church',1},vain={'intel',-1}}local Dr=aQ.mark
function aQ.mark(f,j)
Dr(f,j)local v=z6[f]j=j or 1
if v and j>0 then for k=1,#v,2 do dz.add(v[k],v[k+1]*j)end end
end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local p=c.repq
if p then
for k=#p,1,-1 do if q.day-p[k][3]>=21 then local t=table.remove(p,k);dz.add(t[1],t[2],true)end end
end
if q.day%28>=7 then return end
local B=c.job
local u=B and dz.at(q.towns[B.town],B.plot)if u and dz.get(u)<40 then dz.add(u,B.tier>=3 and 2 or 1,true)end
if B and B.tier>=3 and dz.get('workers')>-30 then dz.add('workers',-1,true)end
if aQ.is('mayor')and dz.get('gov')<50 then dz.add('gov',2,true)end
local fC=c.fame and c.fame[c.town]or 0
local g=dz.get('press')if g<fC//2 then dz.add('press',2,true)elseif g>fC//2+5 then dz.add('press',-1,true)end
local cT=c.traits or{}if cT.record and not c.repRec then c.repRec=true;dz.add('police',-20,true);dz.add('crime',15,true);dz.add('biz',-5,true)end
if q.mil and q.mil.vet and not c.repVet then c.repVet=true;dz.add('army',20,true);dz.add('gov',5,true)end
end)function dz.word(j)return j>=60 and d(-448)or j>=25 and d(-449)or j>=8 and d(-450)
or j>-8 and d(-451)or j>-25 and d(-452)or j>-60 and d(-453)or d(-454)end
function dz.hire(b,bj)local u=dz.at(b,bj)local j=(u and dz.get(u)//5 or 0)-(a.Bio and a.Bio.penalty(a.st.hero,b)or 0)
if a.Memory and a.Memory.atPlot then j=j+a.Memory.atPlot(b,bj)end
return j
end
end
do
local a=Sim
local d,ae,J,w,E=a.L,a.K,a.W,a.Town,a.Hero
local T={list={},by={}}a.A=T
local function aD(z,d9,ai,b)if T.by[z]then error('duplicate id '..z)end
b.id,b.cat,b.name=z,d9,ai
b.mins,b.cost,b.tire=b.mins or 0,b.cost or 0,b.tire or 0
b.from,b.to=b.from or 0,b.to or a.DAY+1
T.list[#T.list+1]=b
T.by[z]=b
return b
end
T.register=aD
T.CATS={{'food',{'077','077'}},{'rest',{'078','078'}},{'care',{'079','079'}},{'study',{'07A','07A'}},{'deal',{'07B','07B'}}}
function T.place(i,k)local b=E.town()if not i.tag then return 0 end
if k then
if not w.isOpen(b,k)then return end
for cK in(w.at(b,k).tags or''):gmatch('%S+')do if cK==i.tag then return k end end
return
end
return w.find(b,i.tag)[1]end
function a.medCost(o)return a.st.level==1 and o*3//4 or a.st.level==3 and o*3//2 or o
end
local function ko(i,b,k)local o=type(i.cost)=='function'and i.cost(b,k)or i.cost
if not o or o<=0 then return o end
o=a.px(o)if i.cat=='care'and i.id~='cure'then return a.medCost(o)end
return o
end
T.costOf=ko
function T.start(i)local A=a.st.min;return A<i.from and i.from or A end
function T.can(i,k,h)local q,c,b=a.st,a.st.hero,E.town()if c.dead then return d(-460),'other'end
local bj=T.place(i,k)if not bj then return d(-461),'place'end
if i.home and not(c.home and c.home.town==b.id and w.isOpen(b,c.home.plot))then return d(-462),'place'end
if i.job and not(c.job and c.job.town==b.id and w.isOpen(b,c.job.plot))then return d(-463),'place'end
if i.week and a.weekday()==7 then return d(-464),'hours'end
local eC=T.start(i)if eC>=i.to and i.late then return a.T(i.late),'hours'end
if eC>=i.to then return a.F(d(-465),a.clock(i.to)),'hours'end
if eC+i.mins>a.DAY then return d(-466),'time'end
local al=ko(i,b,bj)if c.cash<al then return a.F(d(-256),a.money(al)),'cash'end
if c.energy<E.tire(i.tire,i.id=='shift'and c.job and c.job.tier==1)then return d(-467),'tired'end
if i.once and c.did[i.id..(i.tag and bj or'')]==q.day then return d(-468),'other'end
if i.need and a.Self then
local aj=a.Self.need(i.need)if aj then return aj,'other'end
end
if i.test then
local aj=i.test(c,b,bj,h)if aj then return aj,'other'end
end
end
function T.run(i,k,h)local aj,M=T.can(i,k,h)if aj then return false,aj,M end
local q,c,b=a.st,a.st.hero,E.town()local bj=T.place(i,k)local al=ko(i,b,bj)q.min=T.start(i)+i.mins
if al>0 then
local f=bj>0 and w.at(b,bj)a.pay('hero',{b.id,f and f.pub and'gov'or'biz'},al,i.id)
end
if i.tire>0 then c.energy=c.energy-E.tire(i.tire,i.id=='shift'and c.job and c.job.tier==1)end
if i.fx then a.Self.apply(i.fx,{floor=0})end
if i.once then c.did[i.id..(i.tag and bj or'')]=q.day end
local at=i.run and i.run(c,b,bj,h)or i.done and a.T(i.done)or a.T(i.name)
if a.People and not c.dead and(i.meet or i.id=='shift')and bj then
local av=a.People.chance(b,i.job and c.job and c.job.plot or bj,i.meet and 30 or 8)if av then at=at..' '..a.F(d(-469),a.People.name(av))end
end
a.note(at)
return true,at
end
local Ai={market=55,shop=70,store=85}aD('buy_food','food',{'07M','07M'},{tag='food',mins=30,to=720,cost=function(b,k)local f=k and k>0 and w.at(b,k);return f and Ai[f.id]or 70 end,test=function(c)if c.stock>14 then return d(-471)end end,
run=function(c)c.stock=c.stock+14;return d(-472)end})aD('meal','food',{'07P','07P'},{tag='meal',mins=40,cost=18,from=120,fx={food=45,mood=3},done={'07Q','07Q'}})
aD('dine','food',{'07R','07R'},{tag='dine',mins=90,cost=60,from=360,fx={food=60,mood=10},need={rule='!dirty',regard=-2,why={'07S','07S'}},
done={'07T','07T'}})aD('coffee','food',{'07U','07U'},{tag='coffee',mins=30,cost=8,from=60,fx={energy=8,mood=4},done={'07V','07V'}})aD('snack','food',{'07W','07W'},{mins=15,
test=function(c)if c.stock<1 then return d(-481)end
if c.food>75 then return d(-482)end
end,run=function(c)c.stock=c.stock-1;E.fx({food=35});return d(-483)end})aD('drink','rest',{'07a','07a'},{tag='drink',mins=90,cost=15,from=600,fx={mood=12,energy=-5},
done={'07b','07b'},meet=true})aD('movie','rest',{'07c','07c'},{tag='movie',mins=120,cost=10,from=600,fx={mood=14},done={'07d','07d'}})aD('show','rest',{'07e','07e'},{tag='show',mins=180,cost=40,from=720,fx={mood=22},
done={'07f','07f'}})aD('dance','rest',{'07g','07g'},{tag='dance',mins=150,cost=6,tire=10,from=720,fx={mood=12},done={'07h','07h'},meet=true})aD('read','rest',{'07i','07i'},{tag='read',mins=90,week=true,to=780,fx={mood=5},
run=function(c)if c.skill<30 then c.skill=c.skill+1 end;return d(-493)end})aD('sport','rest',{'07k','07k'},{tag='sport',mins=120,cost=4,tire=15,fx={mood=8,health=1},
done={'07l','07l'}})aD('walk','rest',{'07m','07m'},{tag='walk',mins=60,fx={mood=6},done={'07n','07n'}})aD('pray','rest',{'07o','07o'},{tag='pray',mins=60,to=720,fx={mood=6},done={'07p','07p'},meet=true})
aD('stroll','rest',{'07q','07q'},{mins=60,fx={mood=3},once=true,done={'07r','07r'}})aD('wash','rest',{'07s','07s'},{tag='wash',mins=60,cost=6,from=120,fx={mood=3},
run=function(c)c.clean=100;return d(-503)end})aD('doctor','care',{'07u','07u'},{tag='heal1',mins=60,cost=40,week=true,to=720,test=function(c)if c.ill and c.ill.sev==2 then return d(-505)end
if not c.ill and c.health>=E.top()-10 then return d(-506)end
end,run=function(c)if c.ill then c.ill=nil;E.fx({health=6});return d(-507)end
E.fx({health=10});return d(-508)end})aD('ward','care',{'07z','07z'},{tag='heal2',cost=300,week=true,to=720,test=function(c)if not c.ill and c.health>=50 then return d(-510)end end,
run=function(c)c.ill=nil
for C=1,5 do
if c.dead then break end
E.fx({food=40,health=5});E.night('ward')end
return d(-511)end})local function Dx(c)if not c.ill then return d(-512)end
if c.ill.sev==2 then return d(-513)end
if c.ill.len<=c.ill.days+1 then return d(-514)end
end
aD('medicine','care',{'083','083'},{tag='medicine',mins=20,cost=25,to=720,
test=Dx,run=function(c)E.medicate(c,3)return d(-516)end})for cd=1,3 do
aD('study'..cd,'study',({{'085','085'},{'086','086'},{'087','087'}})[cd],
{tag='study'..cd,once=true})end
aD('put','deal',{'088','088'},{tag='bank',mins=20,week=true,to=660,test=function(c,b,k,h)if(h or 0)<=0 or c.cash<h then return d(-521)end end,
run=function(c,b,k,h)a.pay('hero','bank',h,'deposit');return a.F(d(-522),a.money(c.bank))end})aD('take','deal',{'08B','08B'},{tag='bank',mins=20,week=true,to=660,
test=function(c,b,k,h)if(h or 0)<=0 or c.bank<h then return d(-524)end end,run=function(c,b,k,h)a.pay('bank','hero',h,'deposit');return a.F(d(-525),a.money(c.bank))end})
aD('paper','deal',{'08E','08E'},{tag='ads',mins=20,cost=2,once=true,run=function(c)c.paper=a.st.day//7;return d(-527)end})
aD('clothes','deal',{'08G','08G'},{tag='goods',mins=40,cost=250,to=720,test=function(c)if(c.dress or 0)>60 then return d(-529)end end,run=function(c)c.dress=100;return d(-530)end})
aD('letter','deal',{'08J','08J'},{tag='mail',mins=30,cost=3,week=true,to=660,test=function(c,b,k,g)if not g or not g.rel then return d(-532)end
if g.town==b.id then return d(-533)end
if not w.has(a.st.towns[g.town],'mail')then return d(-534)end
if g.last==a.st.day then return d(-535)end
end,run=function(c,b,k,g)g.rel=a.clamp(g.rel+3,0,100);g.last=a.st.day;return a.F(d(-536),a.People.name(g))end})
aD('shift','work',{'08P','08P'},{job=true,mins=480,tire=45,to=181,once=true,late={'08Q','08Q'},test=function(c)if a.weekday()==7 then return d(-539)end
if c.ill then return d(-540)end
if c.clean<10 then return d(-541)end
end,run=function(c,b)local R=c.job
local f=w.at(b,R.plot)R.due=R.due+(a.Work and a.Work.shiftPay(c,R)or E.pay(b,R.tier,R.plot)//6)c.did.shift=a.st.day
c.shifts=c.shifts+1
if a.Story then a.Story.shift(b.id)end
if c.skill<ae.tier[R.tier].top and c.mood>=15 and c.shifts%((8-E.q(3))*R.tier)==0 then c.skill=c.skill+1 end
E.fx({food=-10,mood=-2,clean=-5})if f.risk and a.rnd(10000)<=a.risk(f.risk*2)then
E.fx({health=-25},'work')a.news({'08U','08U'},c.town)return d(-543)
end
return a.F(d(-544),a.money(R.due))end})T.ODD=45
local nk=a.data(125,16,16,nil)local u3={'305 farm 9999','404 port 9999','304 market 9999','508 fishery 9999','607 farm 9999','608 market 9999','609 any 9999','810 farm 9999','810 market 9999','911 farm 9999','1202 port 1935','1102 station 1955','1203 fishery 9999','1103 market 9999','1202 station 9999','0 any 9999'}
function T.season(b,k)local f,A,n=w.at(b,k),a.month(),a.year()for j=1,#u3-1 do
local xD,r,eA=u3[j]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(xD)//100,tonumber(xD)%100
if(r=='any'or f.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and n<=tonumber(eA)then return nk:get(j),j end
end
return nk:get(nk.n),nk.n
end
aD('odd','work',{'091','091'},{tag='odd',mins=240,tire=30,to=540,once=true,test=function(c,b,k)local f=w.at(b,k)if f.season and a.winter()and select(2,T.season(b,k))==nk.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,b.id*1000+k,31)%100>=60 then return d(-579)end
end,run=function(c,b,k)local f,r=w.at(b,k),T.season(b,k)local j=T.ODD*r[5]//100
a.pay({b.id,f.pub and'gov'or'biz'},'hero',j,'wages')
E.fx({food=r[6]-6,mood=r[7],clean=-5})c.stock=c.stock+r[8]local m=a.T(r[3])..'. '..a.T(r[4])..' '..a.F(d(-580),a.money(j))..(r[8]>0 and a.F(d(-581),r[8])or'')if(r[9]or 0)>0 and a.rnd(100)<=r[9]then E.fx({health=-7},'work');m=m..d(-582)end
return m
end})local function nP(j)a.Self.fame(a.st.hero.town,j)end
local function eh()if a.Echo and a.rnd(100)<=22 then a.Echo.push(({'lx_soup','lx_glove','lx_twin','lx_tip'})[a.rnd(4)],{})end end
local function kA(z,ai,b)b.rich,b.cat=true,'rest';return aD(z,'rest',ai,b)end
kA('opera',{'097','097'},{tag='show',y0=1860,mins=200,cost=1800,from=720,fx={mood=20},meet=true,run=function()nP(3);eh();return a.T(({{'098','098'},{'099','099'}})[a.rnd(2)])end})
kA('races',{'09A','09A'},{tag='sport',y0=1870,mins=240,cost=1600,from=600,fx={mood=10},meet=true,run=function(c)eh()if a.rnd(100)<=13+a.Hero.q(6)*3 then a.pay('world','hero',1600*6,'win');return a.F(d(-587),a.money(9600))end
return d(-588)end})kA('waters',{'09D','09D'},{tag='wash',y0=1850,mins=300,cost=1200,fx={mood=15,health=4,energy=30},
done={'09E','09E'}})kA('portrait',{'09F','09F'},{mins=180,cost=12000,from=480,to=960,
test=function(c)if(c.oilY or-9)>a.year()-5 then return d(-592)end end,run=function(c)c.oilY=a.year();nP(5);E.fx({mood=14});return d(-593)end})
kA('balloon',{'09I','09I'},{tag='walk',y0=1880,y1=1940,mins=180,cost=6000,from=480,to=900,run=function(c)nP(8);eh()if a.rnd(100)<=8 then E.fx({health=-12},'road');return d(-595)end
E.fx({mood=26});return d(-596)end})kA('ball',{'09L','09L'},{home=true,mins=300,cost=20000,from=600,
test=function(c,b)if not c.home.own or c.home.flat then return d(-598)end
if(c.ballD or-99)>a.st.day-60 then return d(-599)end
end,run=function(c,b)c.ballD=a.st.day;nP(15);E.fx({mood=24});eh()for C,g in ipairs(c.pp)do if g.town==b.id then g.rel=math.min(100,g.rel+6)end end
return d(-600)
end})kA('fountain',{'09P','09P'},{tag='walk',mins=120,cost=480000,from=480,to=900,test=function(c,b)if c.font and c.font[b.id]then return d(-602)end end,
run=function(c,b)c.font=c.font or{};c.font[b.id]=a.year();nP(40);E.fx({mood=30})a.news({'09R','09R'},b.id,E.name(c))return d(-604)
end})kA('steamer',{'09T','09T'},{tag='sea',y0=1850,mins=360,cost=3600,from=480,to=600,fx={mood=30,health=3,energy=20},meet=true,run=function()eh();return d(-606)end})
aD('dacha','rest',{'09V','09V'},{tag='train',rich=true,y0=1860,mins=60,cost=3000,to=960,test=function(c)local A=a.month();if A<5 or A>6 then return d(-608)end;if c.dacha==a.year()then return d(-609)end end,
run=function(c)c.dacha=a.year();return d(-610)end})function T.shown(i)
local n=a.year()return not(i.y0 and n<i.y0 or i.y1 and n>i.y1 or i.rich and a.st.hero.cash<ko(i,E.town(),0)//2)end
aD('apply','work',{'09Z','09Z'},{mins=60,week=true,to=660,test=function(c,b,k,h)local cn
for C,y in ipairs(E.vacancies(b))do if y.plot==h.plot and y.tier==h.tier then cn=true end end
if not cn then return d(-612)end
if a.st.civ and a.st.civ.of then return d(-613)end
if c.job and c.job.town==b.id and c.job.plot==h.plot and c.job.tier==h.tier then return d(-614)end
if c.tried[E.vacancyKey(b,h)]then return d(-615)end
return E.unfit(h.tier,b,h.plot)end,run=function(c,b,k,h)local r,C,B=w.labour(b)local ek=a.Self.regard(b)*6+(B>r and 90 or 55)-(h.tier-1)*15+c.skill//3-(c.clean<30 and 30 or 0)+((c.dress or 0)>50 and 15 or 0)+E.q(5)*4+E.q(6)*2-E.marked()+(c.hasRec and 10 or 0)
+a.Rep.hire(b,h.plot)if a.rnd(100)>ek then
c.tried[E.vacancyKey(b,h)]=true
return d(-616)end
if c.job then E.lose({'09f','09f'})end
E.hire(b,h.plot,h.tier)
return a.F(d(-618),a.T(w.at(b,h.plot).name),a.T(ae.tier[h.tier].name),a.money(E.pay(b,h.tier,h.plot)))
end})aD('raise','work',{'09h','09h'},{job=true,mins=30,week=true,to=660,test=function(c,b)local R=c.job
local f=w.at(b,R.plot)local dv=E.nextTier(f,R.tier)if not dv then return d(-620)end
if a.st.day-R.asked<28 and R.asked>0 then return d(-621)end
return E.unfit(dv,b,R.plot)end,run=function(c,b)local R=c.job
local f=w.at(b,R.plot)local dv=E.nextTier(f,R.tier)
R.asked=a.st.day
if a.rnd(100)>25+(c.skill-ae.tier[dv].skill)+a.Self.regard(b)*5+a.Perks.bonus('work')+a.Rep.hire(b,R.plot)//2+a.Check.q(10)*3+(a.Career and a.Career.support(c)or 0)then return d(-622)end
R.tier=dv
a.Check.cnt('promo')return a.F(d(-623),a.T(ae.tier[dv].name),a.money(E.pay(b,dv,R.plot)))end})aD('quit','work',{'09m','09m'},{job=true,sure=true,
run=function()E.lose({'09n','09n'});return d(-625)end})function T.flatPrice(b,k,j)local f=w.at(b,k);return w.price(b,k)*3*j//(2*f.cap)end
function T.flatFee(b,k,j)return w.rentAt(b,k)*j//4 end
function T.sellFlat(c)local ab=c.home
if not(ab and ab.flat)then return 0 end
local b=a.st.towns[ab.town]local K=w.at(b,ab.plot)and T.flatPrice(b,ab.plot,ab.flat)*4//5 or 0
if K>0 then a.pay({b.id,'biz'},'hero',K,'sale')end
c.home=nil
return K
end
aD('rent','home',{'09o','09o'},{mins=60,cost=function(b,k)return 0 end,test=function(c,b,k,h)if not(h and w.isOpen(b,h))then return d(-627)end
if not w.roomAt(b,h)then return d(-628)end
if c.home and c.home.town==b.id and c.home.plot==h then return d(-629)end
if c.cash<w.rentAt(b,h)then return a.F(d(-630),a.money(w.rentAt(b,h)))end
end,
run=function(c,b,k,h)local f=w.at(b,h)a.pay('hero',{b.id,'biz'},w.rentAt(b,h),'rent')T.sellFlat(c)c.home={town=b.id,plot=h,rent=true,owe=0}return a.F(d(-631),a.T(f.name),a.money(w.rentAt(b,h)))
end})aD('buy_home','home',{'09u','09u'},{mins=120,week=true,to=660,test=function(c,b,k,h)if not(h and w.isOpen(b,h))then return d(-627)end
local f,g=w.at(b,h)if f.cap==0 or f.cap>8 then return d(-633)end
if w.numOf(g)>0 then return d(-634)end
if w.ownerOf(g)==2 then return d(-635)end
if c.cash<w.price(b,h)then return a.F(d(-636),a.money(w.price(b,h)))end
end,run=function(c,b,k,h)local f,g=w.at(b,h)a.pay('hero',{b.id,'biz'},w.price(b,h),'house')b.plots[h]=g|2<<16
w.touch(b)T.sellFlat(c)c.home={town=b.id,plot=h,own=true}return a.F(d(-637),a.T(f.name))
end})aD('sell_home','home',{'09+','09+'},{home=true,sure=true,mins=120,week=true,to=660,test=function(c)if not c.home.own then return d(-639)end end,run=function(c,b)local f,g=w.at(b,c.home.plot)
local K=w.price(b,c.home.plot)*4//5
a.pay({b.id,'biz'},'hero',K,'house')b.plots[c.home.plot]=g&~(3<<16)w.touch(b)c.home=nil
return a.F(d(-640),a.money(K))end})aD('leave_home','home',{'0A1','0A1'},{sure=true,
test=function(c)if not c.home then return d(-642)end
if c.home.own then return d(-643)end end,run=function(c)c.home=nil;return d(-644)end})
function T.ownHome(b)local c=a.st.hero
for k=1,#b.plots do
local f,g=w.at(b,k)if f and f.cap>0 and w.ownerOf(g)==2 and not(c.home and c.home.town==b.id and c.home.plot==k)then return k,w.isOpen(b,k)end
end
end
aD('build_home','home',{'0A5','0A5'},{tag='office',test=function()return d(-646)end,run=function()return''end})
aD('buy','own',{'0A7','0A7'},{mins=120,week=true,to=660,test=function(c,b,k,h)local f,g=w.at(b,h or 0)if not f then return d(-648)end
local aP=w.ownerOf(g)if aP==2 then return d(-649)end
if aP==1 then return d(-650)end
if w.condOf(g)==0 then return d(-651)end
if w.stageOf(g)==1 then return d(-652)end
if c.cash<w.price(b,h)then return a.F(d(-653),a.money(w.price(b,h)))end
end,run=function(c,b,k,h)local f,g=w.at(b,h)a.pay('hero',{b.id,f.cap>0 and'folk'or'biz'},w.price(b,h),'house')b.plots[h]=g|2<<16
w.touch(b)
return a.F(d(-654),a.T(f.name))end})aD('sell','own',{'0AF','0AF'},{sure=true,mins=120,week=true,to=660,
test=function(c,b,k,h)local f,g=w.at(b,h or 0)if not f or w.ownerOf(g)~=2 then return d(-656)end
if c.home and c.home.town==b.id and c.home.plot==h then return d(-657)end
end,run=function(c,b,k,h)local K=w.price(b,h)*4//5
a.pay({b.id,'biz'},'hero',K,'house')b.plots[h]=b.plots[h]&~(3<<16)w.touch(b)return a.F(d(-658),a.money(K))end})aD('move_in','home',{'0AJ','0AJ'},{mins=60,
test=function(c,b,k,h)local f,g
if h then f,g=w.at(b,h)end
if not(f and f.cap>0 and w.ownerOf(g)==2)then h=T.ownHome(b)end
if not h then return d(-660)end
if c.home and c.home.town==b.id and c.home.plot==h then return d(-629)end
if not w.isOpen(b,h)then return d(-661)end
end,run=function(c,b,k,h)local f,g
if h then f,g=w.at(b,h)end
if not(f and f.cap>0 and w.ownerOf(g)==2)then h=T.ownHome(b)end
T.sellFlat(c)c.home={town=b.id,plot=h,own=true}
return d(-662)end})aD('sleep_home','sleep',{'0AN','0AN'},{home=true,run=function()E.night('home');return d(-664)end})aD('sleep_inn','sleep',{'0AP','0AP'},{tag='bed',cost=20,run=function()E.night('inn');return d(-666)end})
aD('sleep_out','sleep',{'0AR','0AR'},{run=function()E.night('street');return d(-668)end})aD('go','road',{'0AT','0AT'},{
test=function(c,b,k,h)local by
for C,l in ipairs(J.roadsOf(b.id))do if l[1]==h.to or l[2]==h.to then by=l end end
if not by then return d(-670)end
local aF,c7,gJ=J.leg(by,h.mode)if not aF then return d(-671)end
if a.st.min+aF>a.DAY then return d(-672)end
if c.cash<c7 then return a.F(d(-256),a.money(c7))end
gJ=E.tire(gJ,not h.mode.tag)
if c.energy<gJ then return d(-673)end
end,run=function(c,b,k,h)local by
for C,l in ipairs(J.roadsOf(b.id))do if l[1]==h.to or l[2]==h.to then by=l end end
local aF,c7,gJ=J.leg(by,h.mode)a.st.min=a.st.min+aF
if c7>0 then a.pay('hero',h.mode.tag and{b.id,'gov'}or{b.id,'folk'},c7,'fare')end
c.energy=c.energy-E.tire(gJ,not h.mode.tag)E.fx({food=-aF//40})c.town=h.to
c.seen[h.to]=true
return a.F(d(-674),w.name(a.st.towns[h.to]),a.span(aF))
end})end
do
local a=Sim
local d,ae,J,w,E,T=a.L,a.K,a.W,a.Town,a.Hero,a.A
local _={}a.People=_
local rm={{'0AZ','0AZ'},{'0Aa','0Aa'},{'0Ab','0Ab'},{'0Ac','0Ac'},{'0Ad','0Ad'},{'0Ae','0Ae'},{'0Af','0Af'},{'0Ag','0Ag'},{'0Ah','0Ah'},{'0Ai','0Ai'},{'0Aj','0Aj'},{'0Ak','0Ak'}}
local rw={{'0Al','0Al'},{'0Am','0Am'},{'0An','0An'},{'0Ao','0Ao'},{'0Ap','0Ap'},{'0Aq','0Aq'},{'0Ar','0Ar'},{'0As','0As'},{'0At','0At'},{'0Au','0Au'},{'0Av','0Av'},{'0Aw','0Aw'}}local nf={{'0Ax','0Ax'},{'0Ay','0Ay'},{'0Az','0Az'},{'0A+','0A+'},{'0A-','0A-'},{'0B0','0B0'},
{'0B1','0B1'},{'0B2','0B2'},{'0B3','0B3'},{'0B4','0B4'},{'0B5','0B5'},{'0B6','0B6'},{'0B7','0B7'},{'0B8','0B8'},{'0B9','0B9'},{'0BA','0BA'}}function _.name(g)if g.name then return a.T(g.name)end return a.T((g.f and rw or rm)[g.n])..' '..a.T(nf[g.s])end
function _.full(g)if g.name then return g.name end
local i,e=(g.f and rw or rm)[g.n],nf[g.s]return{i[1]..' '..e[1],i[2]..' '..e[2]}end
function _.pairs(g)if g.name then return g.name,{'',''}end return(g.f and rw or rm)[g.n],nf[g.s]end
function _.MAX()return 12 end
local function jk(b,l,ab)local Q={}for k=1,#b.plots do
if w.isOpen(b,k)then
local f,g=w.at(b,k)if ab and f.cap>0 and w.numOf(g)>0 or not ab and f.jobs>0 then Q[#Q+1]=k end
end
end
return#Q>0 and Q[l%#Q+1]or 0
end
function _.add(av,nV)
local c=a.st.hero
if#c.pp>=_.MAX()then
local dN
for j,p in ipairs(c.pp)do
if(nV or p.rel<=av.rel)and not(p.lt or p.kin or p.sibling or p.mate or(p.lent or 0)>0 or a.Memory and a.Memory.protected(p))and(not dN or p.rel<c.pp[dN].rel)then dN=j end
end
if dN then table.remove(c.pp,dN)
elseif not(av.lt or av.name)then return end
end
c.pp[#c.pp+1]=av
return av
end
function _.chance(b,k,aX,nV)local c=a.st.hero
if a.rnd(100)>aX or not w.isOpen(b,k)then return end
local f,g=w.at(b,k)if f.cap>0 and w.numOf(g)==0 or f.cap==0 and w.staff(b,k)==0 and f.jobs==0 then return end
local l=a.rnd(100000)local av={f=l%2==0,n=l//2%12+1,s=l//24%#nf+1,age=17+l//400%45,town=b.id,rel=10,met=a.st.day,lent=0}for C,p in ipairs(c.pp)do if p.n==av.n and p.s==av.s and p.f==av.f then return end end
if f.cap>0 then av.home,av.work=k,jk(b,l,false)
else av.work,av.home=(f.jobs>0 and w.staff(b,k)>0)and k or jk(b,l,false),jk(b,l,true)end
return _.add(av,nV)end
function _.about(g)local b=a.st.towns[g.town]local F={(g.kin==1 and d(-715)or g.kin==2 and d(-716)or'')..a.F(d(-717),g.age,w.name(b))}
F[#F+1]=g.work>0 and a.F(d(-718),a.T(w.at(b,g.work).name))or d(-719)F[#F+1]=g.home>0 and a.F(d(-720),a.T(w.at(b,g.home).name))or d(-721)
if g.lent>0 then F[#F+1]=a.F(d(-722),a.money(g.lent))end
return table.concat(F,' ')end
function _.family(c,b)local l=a.hash(a.st.seed,b.id,77)local ab=jk(b,l,true)local mm=l//7%#nf+1
c.fam=mm
c.pp[1]={f=true,n=l//3%12+1,s=mm,age=38+l%9,town=b.id,rel=80,met=a.st.day,lent=0,kin=1,home=ab,work=jk(b,l//11,false)}
c.pp[2]={f=false,n=l//5%12+1,s=mm,age=41+l//13%9,town=b.id,rel=80,met=a.st.day,lent=0,kin=2,home=ab,work=jk(b,l//17,false)}if ab>0 then c.home={town=b.id,plot=ab,kin=true}end
end
local function D3(c)for C,g in ipairs(c.pp)do if g.kin then return end end
local ab=c.home
if not(ab and ab.kin)then return end
ab.kin=nil
local b=a.st.towns[ab.town]local f,g=w.at(b,ab.plot)if f.cap<=8 and w.isOpen(b,ab.plot)then
ab.own=true
a.st.outside=a.st.outside+w.numOf(g)b.plots[ab.plot]=(g&~(255<<8))|2<<16
w.touch(b)a.news({'0BJ','0BJ'},b.id)else
ab.rent,ab.owe=true,0
a.news({'0BK','0BK'},b.id)
end
end
function _.closed(b,k)for C,g in ipairs(a.st.hero.pp)do
if g.town==b.id then
if g.work==k then
g.work=0
a.news({'0BL','0BL'},0,_.pairs(g))end
if g.home==k then g.home=jk(b,g.n+g.s,true)end
end
end
end
function _.day()local q=a.st
if q.day%28~=0 then return end
for C,g in ipairs(q.hero.pp)do
if g.rel>10 and(g.last or g.met)<q.day-28 then g.rel=g.rel-2 end
if g.lent>0 and q.day-g.lentDay>56 then g.rel=a.clamp(g.rel-6,0,100)end
end
end
function _.year()local q,c=a.st,a.st.hero
for j=#c.pp,1,-1 do
local g=c.pp[j]g.age=g.age+1
local b=q.towns[g.town]if g.age>62 and a.rnd(1000)<=(g.age-60)*(g.age-60)//4 then
a.news({'0BM','0BM'},0,_.pairs(g))if a.Archive then
if g.kin==2 then a.Archive.keep(2,g)
elseif not g.kin and not g.mate and g.rel>=60 and q.day-(g.met or q.day)>=336 then a.Archive.keep(5,g)end
end
table.remove(c.pp,j)D3(c)elseif g.work==0 and g.age<60 and not g.kin then
local r,C,B=w.labour(b)if B>=r then g.work=jk(b,g.n*7+q.day,false)else
local aq,eB
for z,p in ipairs(q.towns)do
local yk,C,yj=w.labour(p)if z~=g.town and yj-yk>(eB or 0)then aq,eB=z,yj-yk end
end
if aq then
a.news({'0BN','0BN'},0,w.pair(q.towns[aq]),_.pairs(g))
g.town=aq
g.work,g.home=jk(q.towns[aq],g.n,false),jk(q.towns[aq],g.s,true)end
end
end
end
end
local function bn(c,b,k,g)if not g or g.town~=b.id then return d(-728)end
end
T.CATS[#T.CATS+1]=nil
local aD=function(z,ai,b)b.id,b.cat,b.name=z,'people',ai
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,b.from or 0,b.to or a.DAY+1
T.list[#T.list+1]=b;T.by[z]=b
end
local function qV(g,v)if v>0 then
v=math.max(1,v+E.q(5))local c=a.st.hero
local cT=c.traits
if cT and((a.BodyParts.works(c,'ears')>=2 and not(c.things and c.things[16]))or(cT.foreign and c.shifts<156))then v=math.max(1,v*6//10)end
end
g.rel=a.clamp(g.rel+v,0,100);g.last=a.st.day end
aD('talk',{'0BP','0BP'},{mins=45,fx={mood=4},
test=function(c,b,k,g)local aj=bn(c,b,k,g)if aj then return aj end
if g.last==a.st.day then return d(-730)end
end,run=function(c,b,k,g)qV(g,4);return a.F(d(-731),_.name(g))end})
aD('treat',{'0BS','0BS'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=function(c,b,k,g)local aj=bn(c,b,k,g)if aj then return aj end
if g.last==a.st.day then return d(-730)end
end,run=function(c,b,k,g)qV(g,10);return a.F(d(-733),_.name(g))end})aD('stay',{'0BU','0BU'},{test=function(c,b,k,g)local aj=bn(c,b,k,g)if aj then return aj end
if g.home==0 or not w.isOpen(b,g.home)then return d(-735)end
if g.rel<40 then return d(-736)end
end,run=function(c,b,k,g)qV(g,-4);E.night('friend');return a.F(d(-737),_.name(g))end})aD('tip',{'0BY','0BY'},{mins=20,
test=function(c,b,k,g)local aj=bn(c,b,k,g)if aj then return aj end
if g.work==0 or not w.isOpen(b,g.work)then return d(-739)end
if g.rel<30 then return d(-736)end
end,run=function(c,b,k,g)local f=w.at(b,g.work)for C,y in ipairs(E.vacancies(b))do
if y.plot==g.work and not E.unfit(y.tier,b,y.plot)then
c.tried[E.vacancyKey(b,y)]=nil
return a.F(d(-740),a.T(f.name),a.Work.title(b,y.plot,y.tier))
end
end
return a.F(d(-741),a.T(f.name))end})aD('borrow',{'0Bc','0Bc'},{mins=20,test=function(c,b,k,g)local aj=bn(c,b,k,g)if aj then return aj end
if g.lent>0 then return d(-743)end
if g.rel<60 then return d(-744)end
if g.work==0 then return d(-745)end
end,run=function(c,b,k,g)a.pay({b.id,'folk'},'hero',200,'loan');g.lent,g.lentDay=200,a.st.day
return a.F(d(-746),_.name(g))end})aD('repay',{'0Bh','0Bh'},{mins=20,test=function(c,b,k,g)local aj=bn(c,b,k,g)if aj then return aj end
if g.lent==0 then return d(-748)end
if c.cash<g.lent then return d(-226)end
end,run=function(c,b,k,g)a.pay('hero',{b.id,'folk'},g.lent,'loan');g.lent=0;qV(g,5)if a.Memory then a.Memory.remember(g,'paid');a.Self.deed('honest')end
return d(-749)
end})end
do
local a=Sim
local d,T,E,w=a.L,a.A,a.Hero,a.Town
local ak={}a.Day=ak
local function fX(z,k,h)return(T.run(T.by[z],k,h))end
function ak.one()local q,c=a.st,a.st.hero
local b=E.town()if c.job and c.job.town==b.id and not c.ill and a.weekday()<=6 then fX('shift')end
if c.dead then return end
if c.stock<3 then fX('buy_food',a.Plan and a.Plan.market(b))end
if c.food<40 and c.stock==0 then if not fX('meal')then fX('snack')end end
if c.clean<30 then fX('wash')end
if c.dead then return end
if a.Plan and not c.ill then a.Plan.evening(c,b)end
if c.dead then return end
if not fX('sleep_home')then
local bJ=false
for C,g in ipairs(c.pp)do if not bJ and fX('stay',nil,g)then bJ=true end end
if not bJ and not fX('sleep_inn')then fX('sleep_out')end
end
end
end

end}
