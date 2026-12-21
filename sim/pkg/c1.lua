return{function()
do
Sim={ver='0.35.2',ru=true}local a=Sim
function a.clamp(y,i,e)if y<i then return i elseif y>e then return e end return y end
function a.memKB()local ac,y=pcall(function()return ctx.gc:count()end)if ac and type(y)=='number'then return math.floor(y/1024)end
return collectgarbage and math.floor(collectgarbage('count'))or 0
end
function a.collect()if not pcall(function()ctx.gc:collect()end)and collectgarbage then collectgarbage()end
end
local vj,la,sp='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local px={}for j=1,#vj do px[vj:byte(j)]=j-1 end
local function qN(n,j,k)local y=0
for f=j,j+k-1 do y=y*64+px[n:byte(f)]end
return y
end
local function v0(lr,k)local j=k//8*20+1
local ds=qN(lr,j,4)j=j+4
local db=j+(k%8)*2
for f=j,db-1,2 do ds=ds+px[lr:byte(f)]*64+px[lr:byte(f+1)]end
return ds,ds+qN(lr,db,2)end
local function pq(e)if e.rd then pcall(e.rd.close,e.rd)end
e.rd,e.block,e.buf=nil,nil,nil
end
local function vS(ah)local lr=ctx.package:read(ah..'idx.txt')if type(lr)~='string'then error('no index: '..ah,0)end
return{name=ah,idx=lr,cache={},n=0}end
local function EU(ht,ds)if ht:seek(ds)==false then return end
return ht:read_line()end
local function mW(e,k)local nB=k//512
local ds,db=v0(e.idx,k)if e.block~=nB then
pq(e)e.start=v0(e.idx,nB*512)
e.file=e.name..nB..'.txt'local g=ctx.package
if g.open_text then
local ac,ht=pcall(g.open_text,g,e.file)if ac and ht then e.rd=ht end
end
e.block=nB
end
ds,db=ds-e.start,db-e.start
if e.rd then
local ac,aD=pcall(EU,e.rd,ds)if ac and type(aD)=='string'then
aD=aD:gsub('[\r\n]+$','')if#aD==db-ds-1 then return aD end
end
pq(e)a.collect()end
if not e.buf then
e.block=nil
local r9=ctx.package:read(e.file)if type(r9)~='string'or#r9<db then error('cannot read '..e.file,0)end
e.buf,e.block=r9,nB
end
if e.buf:byte(db)~=10 then
pq(e)error('bad record '..k..' in '..e.file,0)end
return e.buf:sub(ds+1,db-1)end
local function r0(k,og)local e
if og then
if not sp then sp=vS('decks')end
e=sp
else
local ah=a.ru and'ru'or'en'if not la or la.name~=ah then
if la then pq(la);la=nil;a.collect()end
a.bankMode=ctx.package.open_text and'line'or'whole'la=vS(ah)end
e=la
end
local n=e.cache[k]if n then return n end
n=mW(e,k)if n:find('\1',1,true)then n=n:gsub('\1','\n')end
if og then return n end
if e.n>=64 then e.cache,e.n={},0 end
e.cache[k],e.n=n,e.n+1
return n
end
local function qq(n,j)local o=n:sub(j,j)if o=='@'then
local dU=n:sub(j+1,j+4)return{dU,dU},j+5
end
if o=='{'then
local b,k={},0
j=j+1
while true do
o=n:sub(j,j)if o=='}'then return b,j+1 end
if o=='='then
local f,y
f,j=qq(n,j+1)y,j=qq(n,j)b[f]=y
else
local y
y,j=qq(n,j)k=k+1;b[k]=y
end
end
elseif o=='"'then
local B=n:find('"',j+1,true)local y=n:sub(j+1,B-1)if y:find('\2',1,true)then y=y:gsub('\2','"')end
return y,B+1
elseif o=='T'then return true,j+1
elseif o=='F'then return false,j+1
end
local B=n:find(';',j,true)return math.tointeger(tonumber(n:sub(j,B-1))),B+1
end
local tW,fq,iz={},{},1
local l_={}l_.__index=l_
function l_:index(f)if self.raw then return self.raw[f]~=nil and f or nil end
if type(f)=='number'then return f end
if self.keys and type(f)=='string'and not f:find('[|:]')then
local C,db=self.keys:find('|'..f..':',1,true)if db then return qN(self.keys,db+1,2)end
end
end
function l_:get(f,F7)if self.raw then return self.raw[f]end
local j=self:index(f)if not j or j<1 or j>self.total then return nil end
local I=self.base+j-1
local y=tW[I]if y then return y end
y=qq(r0(I,true),1)if F7 then return y end
if fq[iz]then tW[fq[iz]]=nil end
fq[iz],tW[I],iz=I,y,iz%20+1
return y
end
function a.data(aH,k,e9,eX)if type(aH)=='table'then return setmetatable({raw=aH,n=#aH},l_)end
return setmetatable({base=aH,n=k,total=e9,keys=eX},l_)end
local function BL(cv)return r0(qN(cv,1,3))end
function a.L(i,e)local n
if a.ru then n=i or e else n=e or i end
if type(n)=='number'then return n<0 and r0(-n)or tostring(n)end
if type(n)=='string'and n:find('\11',1,true)then return(n:gsub('\11(...)',BL))end
return n
end
function a.T(g)if type(g)~='table'then return g end return a.L(g[1],g[2])end
function a.F(n,...)local i={...}return(n:gsub('{(%d)}',function(v)return tostring(i[tonumber(v)])end))end
function a.hash(i,e,o,v)local Q=0xffffffff
local h=(i or 0)*0x27d4eb2d&Q
h=((h~(h>>15))*0x2c1b3c6d+(e or 0))&Q
h=((h~(h>>13))*0x297a2d39+(o or 0))&Q
h=((h~(h>>16))*0x45d9f3b+(v or 0))&Q
h=(h~(h>>15))*0x2c1b3c6d&Q
h=(h~(h>>12))*0x297a2d39&Q
h=h~(h>>15)return h&0x7fffffff
end
function a.risk(k)local bL=a.st and a.st.level
return bL==1 and k//2 or bL==3 and(k*5+3)//4 or k
end
function a.rnd(k)local q=a.st
local l=(q.rng%127773)*16807-(q.rng//127773)*2836
if l<=0 then l=l+2147483647 end
q.rng=l
return 1+l%k
end
a.DAY=960
local AR={{'001','001'},{'002','002'},{'003','003'},{'004','004'},{'005','005'},{'006','006'},
{'007','007'},{'008','008'},{'009','009'},{'00A','00A'},{'00B','00B'},{'00C','00C'}}local Br={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}function a.year()return a.st.y0+a.st.day//336 end
function a.month()return a.st.day%336//28+1 end
function a.weekday()return a.st.day%7+1 end
function a.weekdayName()return a.T(Br[a.weekday()])end
function a.week()return a.st.day%336//7+1 end
function a.winter()local A=a.month();return A==12 or A<=2 end
function a.dateText()
local q=a.st
return a.weekdayName()..' '..(q.day%28+1)..' '..a.T(AR[a.month()])..' '..a.year()end
function a.clock(L)L=L or a.st.min;return string.format('%d:%02d',6+L//60,L%60)end
function a.span(L)if L<60 then return L..a.L(' мин',' min')end
if L%60==0 then return L//60 ..a.L(' ч',' h')end
return L//60 ..a.L(' ч ',' h ')..L%60 ..a.L(' мин',' min')end
local function y0(y,h)if h==10000 or not y then return y end return y//10000*h+y%10000*h//10000 end
function a.px(y)return y0(y,a.st and a.st.px or 10000)end
function a.wx(y)return y0(y,a.st and a.st.wx or 10000)end
function a.money(o)local x2=o<0
if x2 then o=-o end
local n=o>=1000000 and tostring(o//100)or string.format('%d.%02d',o//100,o%100)return(x2 and'-$'or'$')..n
end
function a.news(bz,aL,...)local q=a.st
if not q then return end
if aL and aL~=0 and q.hero and aL~=q.hero.town then return end
local k=q.news
table.insert(k,1,{q.day,aL or 0,bz[1],bz[2],...})if#k>40 then k[#k]=nil end
end
function a.newsText(u)local i={}for f=5,#u do i[f-4]=a.T(u[f])end
return a.F(a.L(u[3],u[4]),table.unpack(i))
end
local pW={}function a.on(aZ,a6)pW[aZ]=pW[aZ]or{};table.insert(pW[aZ],a6)end
function a.fire(aZ,...)local O=pW[aZ];if O then for f=1,#O do O[f](...)end end end
function a.note(at)a.said=at end
function a.cap(n)local o=utf8.codepoint(n,1)local k=utf8.offset(n,2)or#n+1
if o>=0x430 and o<=0x44F or o>=97 and o<=122 then o=o-32 elseif o==0x451 then o=0x401 end
return utf8.char(o)..n:sub(k)end
function a.lower(n)local o=utf8.codepoint(n,1)local k=utf8.offset(n,2)or#n+1
if o>=0x410 and o<=0x42F or o>=65 and o<=90 then o=o+32 elseif o==0x401 then o=0x451 end
return utf8.char(o)..n:sub(k)end
function a.pay(a_,au,K,aN)if K==0 then return end
local q=a.st
local function bi(i,v)if i=='hero'then q.hero.cash=q.hero.cash+v
elseif i=='bank'then q.hero.bank=q.hero.bank+v
elseif i=='world'then
local r=q.world+v
if r>=1000000000 then r=r-1000000000;q.worldBig=q.worldBig+1
elseif r<0 then r=r+1000000000;q.worldBig=q.worldBig-1 end
q.world=r
else local b=q.towns[i[1]];b[i[2]]=b[i[2]]+v end
end
bi(a_,-K);bi(au,K)if a.Funds and(a_=='hero'or a_=='bank'or au=='hero'or au=='bank')then
a.Funds.record(q,a_,au,K,aN)
end
local e=q.book
local g3=aN..'_c'local o=(e[g3]or 0)+K
e[aN]=(e[aN]or 0)+o//100
e[g3]=o%100
end
end
do
local a=Sim
local af={list={},by={},tag={}}a.K=af
local ss={__index={cap=0,jobs=0,pop=0,per=0,max=1,from=0,tiers='1'}}local function M(z,ah,ed,b)b.id,b.name,b.cat=z,ah,ed
setmetatable(b,ss)local k=#af.list+1
if af.by[z]then error('duplicate id '..z)end
af.list[k],af.by[z]=b,k
for cH in(b.tags or''):gmatch('%S+')do
af.tag[cH]=af.tag[cH]or{}table.insert(af.tag[cH],k)end
end
M('hut',{'00K','00K'},'home',{cap=5,rent=60,garden=true})M('house',{'00L','00L'},'home',{cap=8,rent=110})
M('rows',{'00M','00M'},'home',{cap=30,rent=95})M('tenement',{'00N','00N'},'home',{cap=100,rent=80})M('block',{'00O','00O'},'home',{cap=220,rent=130,from=1955})M('farm',{'00P','00P'},'prod',{jobs=6,tags='food odd',season=true})
M('fishery',{'00Q','00Q'},'prod',{jobs=5,need='water',tags='food odd'})M('sawmill',{'00R','00R'},'prod',{jobs=10,need='forest',tiers='12'})M('mine',{'00S','00S'},'prod',{jobs=40,need='hills',tiers='123',risk=3,pop=200})
M('workshop',{'00T','00T'},'prod',{jobs=8,tiers='12',pop=100})M('factory',{'00U','00U'},'prod',{jobs=80,tiers='1234',risk=1,pop=900})M('plant',{'00V','00V'},'prod',{jobs=200,tiers='1234',risk=1,pop=3000,from=1925})
M('market',{'00W','00W'},'trade',{open=true,jobs=5,pop=90,per=2500,max=3,tags='food odd'})M('shop',{'00X','00X'},'trade',{jobs=3,pop=250,per=500,max=8,tags='food goods',tiers='12'})M('store',{'00Y','00Y'},'trade',{jobs=20,pop=1500,per=2500,max=2,from=1925,tags='food goods',tiers='123'})
M('tavern',{'00Z','00Z'},'trade',{jobs=4,pop=150,per=900,max=6,tags='meal drink bed',tiers='12'})M('cafe',{'00a','00a'},'trade',{jobs=4,pop=800,per=1500,max=4,from=1920,tags='coffee',tiers='12'})M('restaurant',{'00b','00b'},'trade',{jobs=10,pop=900,per=1500,max=3,tags='dine',tiers='123'})
M('inn',{'00c','00c'},'trade',{jobs=4,pop=300,per=2500,max=3,tags='bed',tiers='12'})M('bank',{'00d','00d'},'trade',{jobs=8,pop=600,per=4000,max=2,tags='bank',tiers='234'})M('bath',{'00e','00e'},'trade',{jobs=3,pop=300,per=1500,max=3,tags='wash'})
M('church',{'00f','00f'},'fun',{jobs=2,pop=60,per=2500,max=3,tags='pray',tiers='3'})M('club',{'00g','00g'},'fun',{jobs=3,pop=350,per=3000,max=2,from=1920,tags='dance',tiers='12',pub=true})M('cinema',{'00h','00h'},'fun',{jobs=5,pop=700,per=1500,max=3,from=1915,tags='movie',tiers='12'})
M('theatre',{'00i','00i'},'fun',{jobs=25,pop=2500,tags='show',tiers='123'})M('library',{'00j','00j'},'fun',{jobs=2,pop=500,per=3000,max=2,tags='read',tiers='3',pub=true})M('stadium',{'00k','00k'},'fun',{open=true,jobs=6,pop=2000,from=1925,tags='sport',tiers='12',pub=true})
M('park',{'00l','00l'},'fun',{open=true,jobs=1,pop=600,per=2500,max=2,tags='walk',pub=true})M('school',{'00m','00m'},'care',{jobs=6,pop=120,per=1500,max=4,tags='study1',tiers='13',pub=true})M('college',{'00n','00n'},'care',{jobs=12,pop=900,per=3000,max=2,tags='study2',tiers='134',pub=true})
M('university',{'00o','00o'},'care',{jobs=60,pop=2500,tags='study3',tiers='134',pub=true})M('clinic',{'00p','00p'},'care',{jobs=3,pop=220,per=2000,max=3,tags='heal1',tiers='13',pub=true})M('hospital',{'00q','00q'},'care',{jobs=40,pop=1200,per=4000,max=2,tags='heal1 heal2',tiers='1234',pub=true})
M('pharmacy',{'00r','00r'},'care',{jobs=2,pop=500,per=2000,max=3,tags='medicine',tiers='23'})M('townhall',{'00s','00s'},'civic',{jobs=6,pop=200,tags='office',tiers='234',pub=true})M('post',{'00t','00t'},'civic',{jobs=3,pop=180,per=4000,max=2,tags='mail',tiers='12',pub=true})
M('police',{'00u','00u'},'civic',{jobs=8,pop=400,per=3000,max=3,tiers='234',pub=true})M('fire',{'00v','00v'},'civic',{jobs=6,pop=500,per=4000,max=2,tiers='12',pub=true})M('court',{'00w','00w'},'civic',{jobs=6,pop=1500,tiers='34',pub=true})
M('paper',{'00x','00x'},'civic',{jobs=8,pop=1200,tags='ads',tiers='234'})M('station',{'00y','00y'},'civic',{jobs=12,need='rail',pop=1,tags='train odd',tiers='12',pub=true})M('depot',{'00z','00z'},'civic',{jobs=6,pop=400,from=1928,tags='bus',tiers='12',pub=true})
M('port',{'00+','00+'},'civic',{jobs=12,need='water',pop=700,tags='odd sea',tiers='12'})M('offices',{'00-','00-'},'trade',{max=0,from=1870})assert(#af.list<64,'a plot keeps the kind in six bits')af.tier={{name={'010','010'},pay=420,edu=0,skill=0,top=40},
{name={'011','011'},pay=700,edu=1,skill=25,top=60},{name={'012','012'},pay=1100,edu=2,skill=0,top=80},{name={'013','013'},pay=1900,edu=3,skill=75,top=100},}af.edu={{'014','014'},{'015','015'},{'016','016'},{'017','017'}}
function af.retail(f)return f.cat=='trade'and f.tags and f.tags:find('food',1,true)~=nil end
function af.cost(f)return(af.worth and af.worth(f)or f.cap>0 and 20000+f.cap*4000 or 4000+f.jobs*1500)*(f.pct or 100)//100 end
function af.weeks(f)return 6+(f.jobs+f.cap)//8 end
local AM={hut={{{'00K','00K'},100},{{'018','018'},100},{{'019','019'},105},{{'01A','01A'},85},{{'01B','01B'},110}},house={{{'00L','00L'},100},{{'01C','01C'},125},{{'01D','01D'},110},
{{'01E','01E'},95}},rows={{{'01F','01F'},100},{{'01G','01G'},80},{{'01H','01H'},120},{{'01I','01I'},105}},tenement={{{'00N','00N'},100},{{'01J','01J'},115},
{{'01K','01K'},105},{{'01L','01L'},85}},block={{{'00O','00O'},100},{{'01M','01M'},115},{{'01N','01N'},95}},}for z,R in pairs(AM)do
local aH=af.list[af.by[z]]
aH.var={}for y,O in ipairs(R)do
aH.var[y]=setmetatable({name=O[1],pct=O[2],rent=aH.rent*O[2]//100,v=y},{__index=aH})end
end
end
do
local a=Sim
local d,a4=a.L,a.hash
local J={w=30,h=20,KM=5,TOWNS=24}local nt={{20,13,12},{26,17,18},{30,20,24}}function J.size(k)k=nt[k]and k or 3
J.w,J.h,J.TOWNS,J.n=nt[k][1],nt[k][2],nt[k][3],k
return k
end
function J.sizeOf(k)return nt[k]end
a.W=J
local kf={{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},{'01X','01X'},
{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},{'01h','01h'},
{'01i','01i'},{'01j','01j'},{'01k','01k'},{'01l','01l'}}J.NAMES=kf
function J.idx(h,m)return m*J.w+h+1 end
function J.xy(j)j=j-1;return j%J.w,j//J.w end
local Ax={{1,0},{0,1},{-1,1},{-1,0},{-1,-1},{0,-1}}local nq={{1,0},{1,1},{0,1},{-1,0},{0,-1},{1,-1}}
function J.side(j,v)local h,m=J.xy(j)local D=(m%2==0 and Ax or nq)[v]local ej,cG=h+D[1],m+D[2]if ej>=0 and ej<J.w and cG>=0 and cG<J.h then return cG*J.w+ej+1 end
end
function J.near(j)local F={}for v=1,6 do local B=J.side(j,v);if B then F[#F+1]=B end end
return F
end
function J.dist(i,e)local b0,ca=J.xy(i);local a8,a5=J.xy(e)local BI,BU=b0-(ca-ca%2)//2,a8-(a5-a5%2)//2
local wz,wA=BI-BU,ca-a5
return(math.abs(wz)+math.abs(wA)+math.abs(wz+wA))//2
end
local c_={s='w',l='w',p='p',a='p',f='f',h='h',H='h',m='h'}function J.raw(j)return a.st.land:sub(j,j)end
function J.land(j)return c_[a.st.land:sub(j,j)]end
function J.free(j)local o=a.st.land:sub(j,j);return o~='s'and o~='l'and o~='m'end
function J.ekey(j,B)if j>B then j,B=B,j end return j*1024+B end
function J.river(j,B)local l=J.riv
if not l then l={};for C,f in ipairs(a.st.riv or{})do l[f]=true end;J.riv=l end
return l[J.ekey(j,B)]end
function J.net()local k=J.nets
if not k then
k={road={},rail={}}for C,l in ipairs(a.st.roads)do
local g=l[5]for f=1,#g-1 do
local I=J.ekey(g[f],g[f+1])k.road[I]=true
if l[4]==1 then k.rail[I]=true end
end
end
J.nets=k
end
return k
end
function J.owner(j)
local D=J.own
if not D then
D={}for z,b in ipairs(a.st.towns)do for C,o in ipairs(b.cells)do D[o]=z end end
J.own=D
end
return D[j]end
function J.around(b,M)local k,bE=0,{}for C,o in ipairs(b.cells)do
for v=1,6 do
local j=J.side(o,v)if j then
if not bE[j]and J.land(j)==M and not J.owner(j)then bE[j]=true;k=k+1 end
if M=='w'and J.river(o,j)then k=k+1 end
end
end
end
return k
end
local function eN(b9,lL,h,m,k)local kD,kE=h//k,m//k
local an,hN=h%k,m%k
local function y(i,e)return a4(b9,lL,i,e)%256 end
local av=y(kD,kE)*(k-an)+y(kD+1,kE)*an
local BT=y(kD,kE+1)*(k-an)+y(kD+1,kE+1)*an
return(av*(k-hN)+BT*hN)//(k*k)end
local function DM(q)local b9,k=q.seed,J.w*J.h
local i4,F={},{}local ub,gR={},{}for f=1,4 do ub[f]=a4(b9,31,f)%3==0 and 1 or 0 end
ub[a4(b9,32)%4+1]=2
for j=1,k do
local h,m=J.xy(j)local y=(eN(b9,1,h,m,4)*2+eN(b9,5,h,m,2))//3+14
gR[1],gR[2],gR[3],gR[4]=h,J.w-1-h,m,J.h-1-m
for f=1,4 do if gR[f]<3 then y=y-ub[f]*(3-gR[f])*26 end end
i4[j]=y
end
local gD,mU={},{}for j=1,k do
local h,m=J.xy(j)if i4[j]<92 and(h==0 or m==0 or h==J.w-1 or m==J.h-1)then gD[j]=true;mU[#mU+1]=j end
end
local ad=1
while mU[ad]do
for v=1,6 do local B=J.side(mU[ad],v);if B and not gD[B]and i4[B]<92 then gD[B]=true;mU[#mU+1]=B end end
ad=ad+1
end
for j=1,k do
local h,m=J.xy(j)local y,ka=i4[j],eN(b9,2,h,m,3)F[j]=gD[j]and's'or y<80 and'l'or y>196 and'm'or y>168 and(ka>130 and'H'or'h')or ka>136 and'f'or'p'
end
local bq,ar,dP={},0,0
for j=1,k do
if not bq[j]and F[j]~='s'and F[j]~='l'then
local p,f={j},1
bq[j]=j
while p[f]do
for v=1,6 do local B=J.side(p[f],v);if B and not bq[B]and F[B]~='s'and F[B]~='l'then bq[B]=j;p[#p+1]=B end end
f=f+1
end
if#p>dP then ar,dP=j,#p end
end
end
q.land=table.concat(F)return i4,bq,ar
end
local function s1(a9,bo)if bo%3~=0 then return end
local m=bo//3
local oO=a9-m%2
if m<0 or m>=J.h or oO%2~=0 then return end
local h=oO//2
if h<0 or h>=J.w then return end
return m*J.w+h+1
end
local function wn(em,hE,eW,bS)
local v=hE%3==1 and 1 or-1
eW[1],eW[2],eW[3]=s1(em,hE+2*v)or 0,s1(em-1,hE-v)or 0,s1(em+1,hE-v)or 0
if bS then bS[1],bS[2],bS[3],bS[4],bS[5],bS[6]=em,hE-2*v,em-1,hE+v,em+1,hE+v end
end
local function DP(q,i4)local b9,dS=q.seed,q.land
local function ni(j)local o=dS:sub(j,j);return o=='s'or o=='l'end
local i3={}for j=1,J.w*J.h do
local o=dS:sub(j,j)if o=='m'or o=='h'or o=='H'then i3[#i3+1]={j,a4(b9,41,j)%1000-(o=='m'and 400 or 0)}end
end
table.sort(i3,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local t3,gE,uz={},{},{}
local eW,bS,w8={},{},{}local hq=0
for C,C8 in ipairs(i3)do
if hq>=6 then break end
local h,m=J.xy(C8[1])local em,hE=2*h+m%2,3*m-2
local bE,hK,ac={},{},false
for C=1,70 do
local I=(em+8)*256+hE+8
bE[I]=true
wn(em,hE,eW,bS)if uz[I]and#hK>0 then ac=true;break end
local bJ=false
for f=1,3 do if eW[f]>0 and ni(eW[f])then bJ=true end end
if bJ then ac=#hK>0;break end
local a8,a5,jL,nz
for f=1,5,2 do
local ej,cG=bS[f],bS[f+1]if not bE[(ej+8)*256+cG+8]then
wn(ej,cG,w8)local K,eU,i,e=0,0,nil,nil
for p=1,3 do
local j=w8[p]
K=K+(j>0 and i4[j]or 300);eU=eU+1
if j>0 and(j==eW[1]or j==eW[2]or j==eW[3])then if i then e=j else i=j end end
end
if i and e then
local y=K*4//eU+a4(b9,43,ej,cG)%40
if not jL or y<jL then a8,a5,jL,nz=ej,cG,y,J.ekey(i,e)end
end
end
end
if not a8 then break end
hK[#hK+1]=nz;hK[#hK+1]=I
em,hE=a8,a5
end
if ac and#hK>=8 then
hq=hq+1
for f=1,#hK,2 do
if not gE[hK[f]]then gE[hK[f]]=true;t3[#t3+1]=hK[f]end
uz[hK[f+1]]=true
end
uz[(em+8)*256+hE+8]=true
end
end
q.riv=t3
J.riv=nil
end
local A0={4,3,3,3,2,2,2,2,2,2,2,2}
local function qO(q,bq,tp)local R,dc,dj={},0,0
for j=1,J.w*J.h do
if bq[j]==tp and J.free(j)then
local h,m=J.xy(j)local gR=(h==0 or m==0 or h==J.w-1 or m==J.h-1)and 1000000000 or 0
R[#R+1]={j,a4(q.seed,7,j)%1000000+gR}dc,dj=dc+h,dj+m
end
end
table.sort(R,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local da=J.idx(dc//#R,dj//#R)local ar,cO=R[1][1],9999
for C,u in ipairs(R)do
local v=J.dist(u[1],da)*4+u[2]%4
if v<cO and u[2]<1000000000 then ar,cO=u[1],v end
end
local bW={ar}for fm=6,2,-1 do
for C,u in ipairs(R)do
if#bW>=J.TOWNS then break end
local ac=u[2]<1000000000 or fm==2
for C,t in ipairs(bW)do if J.dist(t,u[1])<fm then ac=false;break end end
if ac then bW[#bW+1]=u[1]end
end
end
return bW
end
local rJ={p=3,a=3,f=4,h=6,H=7,m=15}
local function zl(q,a_,au,kI)local dS=q.land
local al,d7,ph,av={[a_]=0},au and{}or nil,{[0]={a_}},0
local zp
if au then
local function ad(j)local h,m=J.xy(j);return h+m%2*0.5,m*0.866 end
local b0,ca=ad(a_);local a8,a5=ad(au)local dT=((a8-b0)^2+(a5-ca)^2)^0.5
zp=function(j)local h,m=ad(j);local v=math.abs((a8-b0)*(ca-m)-(b0-h)*(a5-ca))/dT;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=av do
local e=ph[o]if e then
ph[o]=nil
for k=1,#e do
local j=e[k]if al[j]==o then
if j==au then av=-1;break end
for v=1,6 do
local B=J.side(j,v)local r=B and rJ[dS:sub(B,B)]if r then
if kI then
if kI[J.ekey(j,B)]then r=1 else r=r+zp(B)+a4(q.seed,51,j+B)%2+(J.river(j,B)and 3 or 0)end
end
local y=o+r
if not al[B]or y<al[B]then
al[B]=y;if d7 then d7[B]=j end
local p=ph[y];if not p then p={};ph[y]=p end
p[#p+1]=B
if y>av then av=y end
end
end
end
end
end
end
if av<0 then break end
o=o+1
end
return al,d7
end
local function DQ(q,bw)local G,hv,ce=q.towns,{},{}local function c6(i,e)if i>e then i,e=e,i end
local I=i*100+e
if ce[I]then return end
ce[I]=true
hv[#hv+1]={i,e,bw[i][e],0,{}}end
for i=1,#G do
local c2,g6
for e=1,#G do
if e~=i then
if not c2 or bw[i][e]<bw[i][c2]then g6,c2=c2,e
elseif not g6 or bw[i][e]<bw[i][g6]then g6=e end
end
end
c6(i,c2);c6(i,g6)end
local ln={}
local function kU(i)while ln[i]~=i do i=ln[i]end return i end
for i=1,#G do ln[i]=i end
for C,l in ipairs(hv)do ln[kU(l[1])]=kU(l[2])end
while true do
local o7,r1,cO
for i=1,#G do
for e=i+1,#G do
if kU(i)~=kU(e)then
local v=bw[i][e]if not cO or v<cO then o7,r1,cO=i,e,v end
end
end
end
if not o7 then break end
c6(o7,r1);ln[kU(o7)]=kU(r1)end
table.sort(hv,function(g,p)if g[3]~=p[3]then return g[3]<p[3]end if g[1]~=p[1]then return g[1]<p[1]end return g[2]<p[2]end)q.roads=hv
end
local function Dx(q,l,kI)local a_,au=q.towns[l[1]].cells[1],q.towns[l[2]].cells[1]
local C,d7=zl(q,a_,au,kI)local ae,ad={},au
while ad do table.insert(ae,1,ad);ad=d7[ad]end
if ae[1]~=a_ then ae={a_,au}end
for f=1,#ae-1 do kI[J.ekey(ae[f],ae[f+1])]=true end
l[5]=ae
l[3]=(#ae-1)*J.KM
end
local function DO(q)
J.graph=nil
for z=2,#q.towns do
if q.towns[z].rank>=3 then
local ae=J.route(z,1,'foot')if ae then for f=1,#ae.legs do ae.legs[f][4]=1 end end
end
end
J.graph,J.nets=nil,nil
end
J.MODES={{id='foot',name={'01m','01m'},per=15,add=0,fare=0,tire=4},
{id='cart',name={'01n','01n'},per=6,add=20,fare=2,tire=1},{id='bus',name={'01o','01o'},per=2,add=20,fare=3,tire=1,tag='bus',from=1928},{id='train',name={'01p','01p'},per=1,add=30,fare=4,tire=1,tag='train',rail=true},
}function J.leg(br,bL)local G=a.st.towns
if bL.from and a.year()<bL.from then return end
if bL.rail and br[4]~=1 then return end
if bL.tag and not(a.Town.has(G[br[1]],bL.tag)and a.Town.has(G[br[2]],bL.tag))then return end
local bP=br[3]local c3=bL.rail and a.Trade and a.Trade.pass(br[1],br[2])
return bP*bL.per+bL.add,c3 and 0 or bP*bL.fare,bP*bL.tire//10
end
function J.roadsOf(z)local t=J.graph
if not t then
t={}for C,l in ipairs(a.st.roads)do
t[l[1]]=t[l[1]]or{};t[l[2]]=t[l[2]]or{}table.insert(t[l[1]],l);table.insert(t[l[2]],l)end
J.graph=t
end
return t[z]or{}end
function J.route(a_,au,jX)local G=a.st.towns
local ar,d7,bJ={[a_]=0},{},{}while true do
local ad
for z,v in pairs(ar)do if not bJ[z]and(not ad or v<ar[ad]or v==ar[ad]and z<ad)then ad=z end end
if not ad or ad==au then break end
bJ[ad]=true
for C,l in ipairs(J.roadsOf(ad))do
local bS=l[1]==ad and l[2]or l[1]local A
for C,bL in ipairs(J.MODES)do
if not jX or bL.id==jX then
local aF=J.leg(l,bL)if aF and(not A or aF<A)then A=aF end
end
end
if A and(not ar[bS]or ar[ad]+A<ar[bS])then ar[bS]=ar[ad]+A;d7[bS]={ad,l}end
end
end
if not ar[au]then return end
local fN,ad={},au
while ad~=a_ do table.insert(fN,1,d7[ad][2]);ad=d7[ad][1]end
return{mins=ar[au],legs=fN,first=#fN>0 and(fN[1][1]==a_ and fN[1][2]or fN[1][1])or au}end
local yM,yL,cX
function J.reach(a_)
if yM==a_ and yL==a.st.day and cX then return cX end
local ar,bJ={[a_]=0},{}while true do
local ad
for z,v in pairs(ar)do if not bJ[z]and(not ad or v<ar[ad]or v==ar[ad]and z<ad)then ad=z end end
if not ad then break end
bJ[ad]=true
for C,l in ipairs(J.roadsOf(ad))do
local bS=l[1]==ad and l[2]or l[1]local A
for C,bL in ipairs(J.MODES)do
local aF=J.leg(l,bL)if aF and(not A or aF<A)then A=aF end
end
if A and(not ar[bS]or ar[ad]+A<ar[bS])then ar[bS]=ar[ad]+A end
end
end
yM,yL,cX=a_,a.st.day,ar
return ar
end
function J.nearest(a_,cH)local lj=J.reach(a_)local iQ
for z,b in ipairs(a.st.towns)do
if z~=a_ and lj[z]and a.Town.has(b,cH)and(not iQ or lj[z]<lj[iQ])then iQ=z end
end
if iQ then return iQ,{mins=lj[iQ]}end
end
J.NATIONS={{'01q','01q'},{'01S','01S'},{'01r','01r'},{'01s','01s'},{'01t','01t'},{'01u','01u'}}
local function DN(q,bw,k)local hG={1}while#hG<k do
local ar,fR
for z,b in ipairs(q.towns)do
local cK=1000000
for C,o in ipairs(hG)do if bw[o][z]<cK then cK=bw[o][z]end end
if b.rank>=2 and cK<100000 and cK>(fR or 0)then ar,fR=z,cK end
end
if not ar then break end
hG[#hG+1]=ar
end
for z,b in ipairs(q.towns)do
local a7,cK=1,1000000
for f,o in ipairs(hG)do if bw[o][z]<cK then a7,cK=f,bw[o][z]end end
b.nat=a7
end
for f,o in ipairs(hG)do q.towns[o].cap=true;q.towns[o].nat=f end
local F={}
for j=1,#q.land do
local o=q.land:sub(j,j)local a7=0
if o~='s'then
local cK=1000
for C,b in ipairs(q.towns)do local v=J.dist(j,b.cells[1]);if v<cK then cK,a7=v,b.nat end end
end
F[j]=tostring(a7)end
q.nat,q.nn=table.concat(F),#hG
end
function J.nat(j)local A=a.st.nat;return A and(A:byte(j)-48)or 1 end
function J.natOf(b)return b.nat or 1 end
function J.natName(f)return a.T(J.NATIONS[(f+a.st.seed)%#J.NATIONS+1])end
function J.make(b9,cU,oc)local q={v=3,sz=J.n or 3,seed=b9,y0=cU,day=0,min=0,rng=b9%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
a.st,J.own,J.graph,J.riv,J.nets,cX=q,nil,nil,nil,nil,nil
local dI,z,kI,br,bw=0,0,{},0,{}return function()if dI==0 then
local i4,bq,tp=DM(q)DP(q,i4)i4=nil
a.collect()local ad=qO(q,bq,tp)local dS={}for j=1,#q.land do dS[j]=q.land:sub(j,j)end
for k,dq in ipairs(ad)do
q.towns[k]={id=k,n=(a4(b9,3)+k-1)%#kf+1,rank=A0[k]or 1,cells={dq},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for f=1,36 do q.towns[k].plots[f]=0 end
for v=1,6 do local B=J.side(dq,v);if B and dS[B]=='p'and a4(b9,9,B)%3>0 then dS[B]='a'end end
end
q.land=table.concat(dS)dI=1
elseif dI==1 then
for C=1,4 do
z=z+1
local b=q.towns[z]if not b then z=0;DN(q,bw,a.clamp(oc or 3,1,6));DQ(q,bw);bw=nil;dI=2;break end
local al=zl(q,b.cells[1])bw[z]={}for k,p in ipairs(q.towns)do bw[z][k]=al[p.cells[1]]or 100000 end
end
elseif dI==2 then
for C=1,8 do
br=br+1
if q.roads[br]then Dx(q,q.roads[br],kI)else DO(q);kI=nil;dI=3;break end
end
else
z=z+1
if z>#q.towns then return 0 end
a.Town.found(q.towns[z])if z==#q.towns then
for C,b in ipairs(q.towns)do a.Town.week(b,true)end
q.book={}return 0
end
end
return dI<3 and#q.towns+2 or#q.towns-z
end
end
end
do
local a=Sim
local d,a4,af,J=a.L,a.hash,a.K,a.W
local w={cache={}}a.Town=w
local gl,rj,kg=0,1,2
local function Dt(g)return g&63 end
local function h8(g)return g>>6&3 end
local function hW(g)return g>>8&255 end
local function ik(g)return g>>18&15 end
local function qK(g,o)return g&~(15<<18)|o<<18 end
local function bl(M,dI,g0,hY,a1)return M|dI<<6|g0<<8|(hY or 0)<<16|(a1 or 10)<<18 end
w.kindOf,w.stageOf,w.numOf,w.condOf,w.setCond=Dt,h8,hW,ik,qK
function w.ownerOf(g)return g>>16&3 end
function w.wardOf(j)return(j-1)//36+1 end
function w.wardAt(b,dq)for v,o in ipairs(b.cells)do if dq==o then return v end end
end
function w.name(b)return a.T(J.NAMES[b.n])end
function w.pair(b)return J.NAMES[b.n]end
function w.touch(b)w.cache[b.id]=nil end
function w.scan(b)local o=w.cache[b.id]if o then return o end
o={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},up={}}local R,k,cB=af.list,o.n,o.up
for j=1,#b.plots do
local g=b.plots[j]local M=g&63
if M==0 then o.free=o.free+1
else
local dI=g>>6&3
if dI==rj then cB[M]=(cB[M]or 0)+1
elseif dI==kg then if g>>18&15==0 then o.ruins=o.ruins+1 else o.shut=o.shut+1 end end
if dI==gl then
local f=R[M]k[M]=(k[M]or 0)+1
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
function w.count(b,z)return w.scan(b).n[af.by[z]]or 0 end
function w.has(b,cH)local k=w.scan(b).n
for C,M in ipairs(af.tag[cH]or{})do if k[M]then return true end end
return false
end
function w.find(b,cH)local F,dA={},{}for C,M in ipairs(af.tag[cH]or{})do dA[M]=true end
for j=1,#b.plots do
local g=b.plots[j]if dA[g&63]and g>>6&3==gl then F[#F+1]=j end
end
return F
end
function w.at(b,j)local g=b.plots[j]or 0
local f=af.list[g&63]if f and f.var then f=f.var[a.hash(a.st.seed,b.id*43+j,841)%1000%#f.var+1]end
return f,g
end
function w.isOpen(b,j)local g=b.plots[j];return g and g&63>0 and g>>6&3==gl end
function w.rail(b)for C,l in ipairs(J.roadsOf(b.id))do if l[4]==1 then return true end end
return false
end
function w.class(b)local g=w.pop(b)if b.id==1 then return d(-121)end
return g<150 and d(-122)or g<1500 and d(-123)or d(-124)end
function w.labour(b)local o=w.scan(b)local r=o.res*2//5
return r,r<o.jobs and r or o.jobs,o.jobs
end
function w.staff(b,j)local f=w.at(b,j)local C,u,B=w.labour(b)return B>0 and f.jobs*u//B or 0
end
function w.roomAt(b,j)if not w.isOpen(b,j)then return false end
local f,g=w.at(b,j)if f.cap==0 or w.ownerOf(g)==2 then return false end
if hW(g)<f.cap then return true end
return a4(a.st.seed,a.st.day//7,b.id*1000+j,41)%100<f.cap
end
function w.wage(b,aH)local r,C,B=w.labour(b)return aH*(B>r and 110 or r-B>r//10 and 90 or 100)//100
end
function w.rent(b,f,j)local o=w.scan(b)local eE=o.cap-o.res
local a1=j and ik(b.plots[j])or 8
return a.px(f.rent*(eE<o.cap//20 and 130 or eE>o.cap//4 and 85 or 100)//100*(60+a1*5)//100)end
function w.rentAt(b,j)return w.rent(b,w.at(b,j),j)end
function w.rooms(b,ab)local ar,p8={}for j=1,#b.plots do
if w.roomAt(b,j)and not(ab and ab.town==b.id and ab.plot==j)then
local z=w.at(b,j).id
local cL=w.rentAt(b,j)if not ar[z]or cL<w.rentAt(b,ar[z])then ar[z]=j end
if not p8 or cL<p8 then p8=cL end
end
end
return ar,p8
end
function w.land(b)return a.px(4000+w.scan(b).res*2)end
function w.spot(b,j)return 100 end
function w.price(b,j)local f,g=w.at(b,j)if not f then return w.land(b)end
local a1=ik(g)if a1==0 then return w.land(b)*4//5 end
local y=af.cost(f)*(30+a1*7)//100
if h8(g)==kg then y=y*3//5 end
return y+w.land(b)end
function w.fix(b,j)return af.cost((w.at(b,j)))//25 end
function w.cost(b,f)return af.cost(f)end
function w.yield(b,j)local f,g=w.at(b,j)if not f or h8(g)~=gl or ik(g)<3 then return 0 end
local fA=a.px(af.cost(f))//500
if f.cap>0 then return fA*hW(g)//f.cap end
local C,u,B=w.labour(b)return B>0 and fA*u//B or 0
end
local function gU(b)if#b.cells>=4 then return false end
local ar,r2
for C,o in ipairs(b.cells)do
for C,j in ipairs(J.near(o))do
if J.free(j)and not J.owner(j)then
local c3=true
for C,B in ipairs(J.near(j))do local D=J.owner(B);if D and D~=b.id then c3=false end end
local c=a4(a.st.seed,b.id,j)%1000
if c3 and(not r2 or c<r2)then ar,r2=j,c end
end
end
end
if not ar then return false end
if not b.rank and#b.cells>=2 and not b.wardBase then b.wardBase=#b.cells end
b.cells[#b.cells+1]=ar
for C=1,36 do b.plots[#b.plots+1]=0 end
J.own=nil;w.touch(b)return true
end
local function bC(b,f)local dA=(f.cat=='prod')and 2 or(f.cat=='home')and 1 or 0
for C=1,2 do
local ar,ij
for j=1,#b.plots do
local g=b.plots[j]local m_=g~=0 and ik(g)==0 and w.ownerOf(g)~=2
if g==0 or m_ then
local B=(j-1)%36
local v=math.abs(2*(B//6)-5)+math.abs(2*(B%6)-5)+(j-1)//36*6
local n=(dA==0 and v or dA==2 and-v or math.abs(v-7))*4+a4(b.id,j,5)%7+(m_ and 60 or 0)if not ij or n<ij then ar,ij=j,n end
end
end
if ar then return ar end
if not gU(b)then return end
end
end
local function DR(b)local c=a.st.hero
local ar
for j=#b.plots,1,-1 do
local g=b.plots[j]local f=af.list[g&63]if f and f.cap>0 and h8(g)==gl and w.ownerOf(g)==0 and not(c and c.home and c.home.town==b.id and c.home.plot==j)and(not ar or g&63<b.plots[ar]&63)then ar=j end
end
if not ar then return end
a.st.outside=a.st.outside+hW(b.plots[ar])b.plots[ar]=0
w.touch(b)if a.People and c then a.People.closed(b,ar)end
return ar
end
function w.build(b,M,bx,hY,ad)local f=af.list[M]local j=ad or bC(b,f)or f.cat~='home'and hY~=2 and DR(b)
if not j then return end
b.plots[j]=bx and bl(M,gl,0,hY or(f.pub and 1 or 0),4+a4(a.st.seed,b.id,j,61)%7)or bl(M,rj,af.weeks(f),hY or(f.pub and 1 or 0))w.touch(b)return j
end
function w.close(b,j,aN)local f,g=w.at(b,j)if f.cap>0 and hW(g)>0 then a.st.outside=a.st.outside+hW(g)end
b.plots[j]=bl(g&63,kg,0,w.ownerOf(g),ik(g))w.touch(b)if a.Hero and a.st.hero then a.Hero.closed(b,j,aN)end
end
function w.settle(b,k)local bh=k
for j=1,#b.plots do
if bh==0 then break end
local g=b.plots[j]local f=af.list[g&63]if f and f.cap>0 and h8(g)==gl and(w.ownerOf(g)~=2 or f.cap>8)then
local aa=f.cap-hW(g)if aa>bh then aa=bh end
if aa>0 then b.plots[j]=g+(aa<<8);bh=bh-aa end
end
end
a.st.outside=a.st.outside-(k-bh)w.touch(b)return k-bh
end
function w.leave(b,k)local bh=k
for j=#b.plots,1,-1 do
if bh==0 then break end
local g=b.plots[j]
local f=af.list[g&63]if f and f.cap>0 and h8(g)==gl then
local F=hW(g)if F>bh then F=bh end
if F>0 then b.plots[j]=g-(F<<8);bh=bh-F end
end
end
a.st.outside=a.st.outside+(k-bh)w.touch(b)end
local function j9(b,f,bD)if f.id=='clinic'and b.projects and(b.projects.clinic or b.projects.gift)then bD=math.max(bD,f.pop)end
if f.cat=='home'or f.cat=='prod'then return nil end
if f.from>a.year()or bD<f.pop then return 0 end
if f.need=='rail'and not w.rail(b)then return 0 end
if f.need=='water'and J.around(b,'w')==0 then return 0 end
local k=1+(f.per>0 and(bD-f.pop)//f.per or 0)return k>f.max and f.max or k
end
local function De(b,bD)local av=bD<150 and 1 or bD<600 and 2 or bD<2000 and 3 or 4
if bD>=2500 and a.year()>=af.list[af.by.block].from then av=5 end
local l=a4(a.st.seed,b.id,w.scan(b).cap,33)%10
local M=l<5 and av or l<8 and av-1 or av-2
return M<1 and 1 or M,av
end
local function yO(b,M)for dO=1,M-1 do
for j=#b.plots,1,-1 do
local g=b.plots[j]if g&63==dO and h8(g)==gl and w.ownerOf(g)==0 then
b.plots[j]=qK(g-dO+M,a.st.hero and 10 or 4+a4(a.st.seed,b.id,j,61)%7)w.touch(b)return true
end
end
end
end
local function zi(b,M,ab)local c=a.st.hero
for j=#b.plots,1,-1 do
local g=b.plots[j]if g&63==M and h8(g)==gl and w.ownerOf(g)~=2 and(not ab or hW(g)==0)and not(c and c.town==b.id and c.home and c.home.plot==j)then return j end
end
end
local function ap(b,o,u)
local z,az=b.id,a.pay
local gt,eA,eV={z,'folk'},{z,'biz'},{z,'gov'}if o.jobs==0 then return end
local a0=a.Towns
local yB,yA,un=o.pub*u//o.jobs,o.prod*u//o.jobs,o.trade*u//o.jobs
local kq=u*500
if kq>b.folk then kq=b.folk>0 and b.folk or 0 end
local CJ=(o.n[af.by.farm]or 0)*af.list[af.by.farm].jobs+(o.n[af.by.fishery]or 0)*af.list[af.by.fishery].jobs
local nS=CJ*u//o.jobs*1500
local lk=o.res*80
if lk>kq*2//5 then lk=kq*2//5 end
if nS>lk then nS=lk end
az(gt,eA,nS,'food')
local cX=a0 and a0.market(b)or 100
az('world',eA,(yA*1500-nS)*cX//100,'export')az(eA,gt,(u-yB)*620,'wages')az(eV,gt,yB*620,'wages')local wr=a0 and a0.tax(b)or 10
az(gt,eV,u*620*wr//100,'tax')az(eA,eV,(yA*400+un*200)*wr//100,'tax')
local fr=a0 and a0.stateAcc and a0.stateAcc(b)if fr then az(gt,fr,u*620*a0.ntax(b)//100,'state')end
kq=kq-nS
local bn=kq*13//20
if bn>un*2000 then bn=un*2000 end
bn=bn*(a0 and a0.trade and a0.trade(b)or 100)//100
az(gt,eA,bn,'trade')
az(gt,'world',kq-bn,'import')az(eV,'world',o.halls*200,'upkeep')az(eA,'world',o.shops*150,'upkeep')if b.gov<0 then
if fr and a0.canLend(b,-b.gov)then az(fr,eV,-b.gov,'subsidy')else az('world',eV,-b.gov,'subsidy')end
end
if b.biz<0 then az('world',eA,-b.biz,'credit');b.red=(b.red or 0)+1 end
local av=o.res*2500+100000
if b.gov>av then az(eV,fr or'world',b.gov-av,'remit')end
av=o.jobs*3000+50000
if b.biz>av then az(eA,'world',b.biz-av,'dividend')end
av=o.res*1500+10000
if b.folk>av then az(gt,'world',b.folk-av,'savings')end
end
local function t0(b,M)
for j=1,#b.plots do
local g=b.plots[j]if g&63==M and h8(g)==kg and ik(g)>=2 and w.ownerOf(g)~=2 then
b.plots[j]=bl(M,gl,0,w.ownerOf(g),ik(g)+1)w.touch(b)return j
end
end
end
local function vF(b,o,dD,eE)local M,av=De(b,o.res+eE)
if not dD then
for dO=av,1,-1 do if t0(b,dO)then return af.list[dO].cap end end
if(o.up[M]or 0)>0 then return end
end
local al=w.cost(b,af.list[M])*3//5
if not dD and b.folk<al then return end
local ay,aa=o.cap,0
local lP=o.free<=#b.plots//10 and#b.cells>=(b.id==1 and 4 or 2)
if lP and yO(b,av)then aa=w.scan(b).cap-ay
elseif not w.build(b,M,dD)then
if not yO(b,av)then return end
aa=w.scan(b).cap-ay
elseif dD then aa=af.list[M].cap end
if not dD then a.pay({b.id,'folk'},'world',al,'build')end
return aa
end
function w.week(b,dD)local hj=false
local DC=w.scan(b).res>0 and not(a.Towns and a.Towns.gone(b))for j=1,#b.plots do
local g=b.plots[j]local dI=g>>6&3
local aP=a.st.self
if dI==rj and not(aP and aP.t==b.id and aP.i==j and w.ownerOf(g)==2)then
local bh=hW(g)-1
if bh<=0 then
b.plots[j]=bl(g&63,gl,0,w.ownerOf(g),10);hj=true
if w.ownerOf(g)==2 then a.news({'01z','01z'},b.id)elseif not dD then a.news({'01+','01+'},b.id,w.pair(b),af.list[g&63].name)end
else b.plots[j]=g-256 end
w.touch(b)elseif dI==kg and g&63>0 then
local k,a1,aP=hW(g)+1,ik(g),w.ownerOf(g)if a1>0 and k>=12 then
b.plots[j]=bl(g&63,kg,0,aP,a1-1);w.touch(b)elseif a1==0 and k>=250 then
if aP~=2 and DC then b.plots[j]=0;w.touch(b)end
else b.plots[j]=g+256 end
end
end
local o=w.scan(b)local r,u,B=w.labour(b)b.emp=u
if not dD then ap(b,o,u)end
if r>B then
local im=r-B-(dD and 0 or r//20)if im>0 then w.leave(b,dD and im*5//2 or im*5//8+1);hj=true end
elseif B>r then
local bT=(B-r)*5//2+1
local eE=o.cap-o.res-(o.cap//12+2)local uq=0
while eE<bT and uq<(dD and 40 or 1)do
uq=uq+1
local aa=vF(b,o,dD,eE)if not aa then break end
eE=eE+aa
o=w.scan(b)hj=true
end
local ku=bT<eE and bT or eE
if ku<0 then ku=0 end
ku=ku*(w.pull and w.pull(b)or 100)//100
if not dD and ku>o.res//40+3 then ku=o.res//40+3 end
if ku>0 and w.settle(b,ku)>0 then hj=true end
end
o=w.scan(b)if o.cap-o.res<o.cap//12+2 and vF(b,o,dD,o.cap-o.res)then hj=true end
o=w.scan(b)
if not dD and o.cap-o.res>o.cap//4 and(a.st.day//7+b.id)%4==0 then
for M=1,5 do
local j=(o.n[M]or 0)>0 and zi(b,M,true)if j and o.cap-o.res-af.list[M].cap>o.cap//5 then w.close(b,j,'empty');hj=true;break end
end
end
if not dD and o.res>0 and not w.has(b,'food')and(o.n[af.by.farm]or 0)+(o.up[af.by.farm]or 0)==0 then
if t0(b,af.by.farm)or w.build(b,af.by.farm)then hj=true end
end
local a_,au=1,#af.list
if not dD then b.turn=b.turn%#af.list+1;a_,au=b.turn,b.turn end
for M=a_,au do
local f=af.list[M]local dA=j9(b,f,o.res)if dA then
local cl=o.n[M]or 0
local fv=cl+(o.up[M]or 0)if dA>fv then
local al=w.cost(b,f)local aw=f.pub and'gov'or'biz'if dD then
if w.build(b,M,true)then hj=true end
elseif t0(b,M)then
a.pay({b.id,aw},'world',b[aw]>al//4 and al//4 or 0,'repair');hj=true
elseif f.pub and b.gov>=al//2 then
if w.build(b,M)then
a.pay('world',{b.id,'gov'},al//2,'grant');a.pay({b.id,'gov'},'world',al,'build');hj=true
end
elseif not f.pub and b[aw]>=al then
if w.build(b,M)then a.pay({b.id,aw},'world',al,'build');hj=true end
end
elseif cl>0 and j9(b,f,o.res*5//4)<cl then
local j=zi(b,M)if j then
w.close(b,j,'few')if not dD then a.news({'01-','01-'},b.id,w.pair(b),f.name)end
hj=true
end
end
o=w.scan(b)end
end
return hj
end
function w.year(b)local q=a.st
local c=q.hero
for j=1,#b.plots do
local g=b.plots[j]local f=af.list[g&63]if f and h8(g)==gl then
local a1,aP=ik(g),w.ownerOf(g)local l=a4(q.seed,a.year(),b.id*1000+j,31)%100
local bZ=aP==2 or c and(c.home and c.home.town==b.id and c.home.plot==j or c.job and c.job.town==b.id and c.job.plot==j)local co=f.pub and a.Civic and a.Civic.keep and a.Civic.keep(b,f)local uy=co and a.clamp(60-co*30//100,15,60)or 30
if w.wear then uy=uy*w.wear(b,j)//100 end
if l<uy and a1>1 then a1=a1-1
elseif l<6 and a1==1 and not bZ and(w.scan(b).n[g&63]or 0)>1 then w.close(b,j,'worn');a1=nil end
if a1 and aP~=2 and a1<=6 and not(co and co<100)then
local aw=f.pub and'gov'or f.cap>0 and'folk'or'biz'local b5=w.fix(b,j)
if b[aw]>=b5*6 then a.pay({b.id,aw},'world',b5*2,'repair');a1=a1+2 end
end
if a1 and a1~=ik(b.plots[j])then b.plots[j]=qK(b.plots[j],a1);w.touch(b)end
end
end
local l=a4(q.seed,a.year(),b.id,11)%100
local o=w.scan(b)local bD=o.res
if l<12 then
local z=(bD>=3000 and a.year()>=1925)and'plant'or(bD>=900 or bD>=400 and w.rail(b))and'factory'or bD>=100 and'workshop'or'farm'if z=='farm'and J.around(b,'p')==0 then return end
local kr=w.build(b,af.by[z])if not kr and z~='farm'and z~='workshop'then
local dO=af.by[z=='plant'and'factory'or'workshop']for j=#b.plots,1,-1 do
local g=b.plots[j]if not kr and g&63==dO and h8(g)==gl and w.ownerOf(g)==0 and not(a.st.hero and a.st.hero.job and a.st.hero.job.town==b.id and a.st.hero.job.plot==j)then
b.plots[j]=qK(g-dO+af.by[z],10);w.touch(b);kr=true
end
end
end
if kr then
a.pay({b.id,'biz'},'world',w.cost(b,af.list[af.by[z]]),'build')a.news({'020','020'},b.id,w.pair(b),af.list[af.by[z]].name)end
elseif l<18 then
local R={}for j=1,#b.plots do
local g=b.plots[j]local f=af.list[g&63]local CL=(f and f.tags or''):find('food',1,true)and#w.find(b,'food')<2
if f and f.cat=='prod'and h8(g)==gl and w.ownerOf(g)~=2 and not CL then R[#R+1]=j end
end
if#R>1 then
local j=R[a4(q.seed,a.year(),b.id,12)%#R+1]local f=w.at(b,j)a.news({'021','021'},b.id,w.pair(b),f.name)w.close(b,j,'bust')end
end
end
function w.found(b)
local b9=a.st.seed
local function c(k)return a4(b9,b.id,k,21)end
local gA,ka,i5,k0=J.around(b,'p'),J.around(b,'f'),J.around(b,'h'),J.around(b,'w')local function cy(z,k)for C=1,k do w.build(b,af.by[z],true)end end
local l=b.rank
if l==4 then for C=1,3 do gU(b)end elseif l==3 then gU(b)end
if l==1 then
cy('farm',gA>0 and 1+c(1)%5 or 1)if k0>0 and c(2)%2==0 then cy('fishery',1+c(4)%2)end
if ka>0 and c(3)%2==0 then cy('sawmill',1)end
if c(5)%4==0 then cy('workshop',1)end
elseif l==2 then
cy('farm',1+c(3)%3);cy('workshop',2+c(1)%4)if ka>0 then cy('sawmill',1)end
if k0>0 then cy('fishery',1)end
if i5>0 and c(2)%2==0 then cy('mine',1)end
if w.rail(b)then cy('factory',1+c(4)%2)end
elseif l==3 then
cy('farm',c(3)%3);cy('workshop',3+c(4)%4);cy('factory',3+c(1)%4)if i5>0 and c(2)%2==0 then cy('mine',1)end
else
cy('workshop',6);cy('factory',15+c(1)%4)end
for C=1,200 do if not w.week(b,true)then break end end
for j=1,#b.plots do
if b.plots[j]==0 then
local l=a4(b9,b.id,j,62)%100
if l<(#b.plots>72 and 30 or 9)then
local M=l%3==0 and af.by.workshop or 1+a4(b9,b.id,j,63)%2
b.plots[j]=bl(M,kg,a4(b9,b.id,j,64)%11,0,l<4 and 0 or 1+l%4)end
end
end
w.touch(b)if w.scan(b).free<#b.plots//12 then
for j=1,#b.plots do
local g=b.plots[j]local f=af.list[g&63]local l=a4(b9,b.id,j,65)%100
if f and f.cap>0 and l<14 then
a.st.outside=a.st.outside+hW(g)
b.plots[j]=l<5 and 0 or bl(g&63,kg,0,0,l<10 and 0 or 1+l%4)end
end
w.touch(b)end
local o=w.scan(b)b.folk,b.biz,b.gov=o.res*300,o.jobs*500,o.res*100
a.st.world=0;a.st.worldBig=-1
b.rank=nil
end
end
do
local a=Sim
local d,af,J,w=a.L,a.K,a.W,a.Town
local E={}a.Hero=E
local V=a.clamp
E.CAUSE={hunger={'022','022'},cold={'023','023'},ill={'024','024'},age={'025','025'},work={'026','026'},
gloom={'027','027'},tired={'028','028'},}function E.age()local c=a.st.hero;return c.age0+(a.st.day-c.day0)//336 end
function E.top()local i=E.age()local av=i<=50 and 100 or V(100-(i-50)*3//2,30,100)if a.BodyParts and a.BodyParts.get(a.st.hero,'lungs')>=1 and av>90 then av=90 end
return av
end
function E.town()return a.st.towns[a.st.hero.town]end
function E.fx(an,aN)local c=a.st.hero
for f,v in pairs(an)do
local av=f=='health'and E.top()or 100
if f=='health'and v<0 and a.st.level==1 and v>-100 then v=-math.max(1,-v*3//4)end
local y=V(c[f]+v,0,av)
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
local cR=c.traits
if not cR or c.shifts>=156 then return 0 end
return((cR.scar and(c.dress or 0)<=50)and 15 or 0)+(cR.record and 15 or 0)+((a.BodyParts and a.BodyParts.works(c,'ears')>=2 and not(c.things and c.things[16]))and 10 or 0)
end
function E.q(j)local c=a.st.hero;return(c.stats and c.stats[j]or 4)-4 end
function E.tire(k,gW)if k<=0 then return k end
local v=E.q(2)+(gW and E.q(1)or 0)local c=a.st.hero
if gW and a.BodyParts.works(c,'legs')>=1 and not(c.things and c.things[15])then k=k*3//2 end
return math.max(1,k*(10-v)//10)end
function E.name(c)c=c or a.st.hero
if c.name then return c.name end
if not c.n then return d(-149)end
return a.People.name({f=c.sex==2,n=c.n,s=c.s})end
function E.new(aL,aw)local q=a.st
q.day=84
aw=aw or{}local c={town=aL,age0=aw.age or 17,day0=q.day,cash=300,bank=0,health=100,energy=100,food=80,
mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[aL]=true},shifts=0,hurt={},sex=aw.sex or 1,n=aw.n,s=aw.s,name=aw.name,look=aw.look,stats=aw.stats or{4,4,4,4,4,4},traits={}}q.hero=c
if c.health>E.top()then c.health=E.top()end
if a.People then a.People.family(c,q.towns[aL])end
return c
end
function E.rumour(b)local ar,eE
for C,l in ipairs(J.roadsOf(b.id))do
local p=a.st.towns[l[1]==b.id and l[2]or l[1]]local r,C,B=w.labour(p)local k=B-r+#E.vacancies(p)if k>(eE or 0)then ar,eE=p,k end
end
return ar
end
local vr={60,25,10,5}local function ys(f,bF)local K=0
for o in f.tiers:gmatch('%d')do K=K+vr[tonumber(o)]end
local k=f.jobs*vr[bF]//K
return k>0 and k or 1
end
function E.pay(b,bF,bl)local k=w.wage(b,af.tier[bF].pay)
if bl and a.Work and a.Work.payPct then k=k*a.Work.payPct(b,bl,bF)//100 end
return k
end
function E.post(c)local X=a.st.civ and a.st.civ.of
if X and a.st.towns[X.c]then return a.F(d(-150),w.name(a.st.towns[X.c]))end
local B=c.job
if B then return a.Work.title(a.st.towns[B.town],B.plot,B.tier)end
end
function E.works(c)return c.job~=nil or(a.st.civ and a.st.civ.of)~=nil end
function E.leads(b,fR)local q,cX,R=a.st,J.reach(b.id),{}for z,p in ipairs(q.towns)do
if z~=b.id and cX[z]then
local oH=E.vacancies(p)if#oH>0 then R[#R+1]={id=z,n=#oH,mins=cX[z],vac=oH}end
end
end
table.sort(R,function(i,o)if i.n~=o.n then return i.n>o.n end return i.id<o.id end)for k=#R,fR+1,-1 do R[k]=nil end
for C,u in ipairs(R)do
for C,y in ipairs(u.vac)do if not E.unfit(y.tier,q.towns[u.id],y.plot)and(not u.best or y.tier>u.best.tier)then u.best=y end end
u.best,u.vac=u.best or u.vac[1],nil
end
return R
end
function E.vacancyKey(b,y)return b.id*10000+y.plot*10+y.tier end
a.on('load',function(q)local c=q.hero
local ay=c and c.tried
if not ay then return end
for f in pairs(ay)do
if f<10000 then
local eX={}for k,y in pairs(ay)do eX[k<10000 and c.town*10000+k or k]=y end
c.tried=eX
break
end
end
end)function E.nextTier(f,bF)for o in f.tiers:gmatch('%d')do if tonumber(o)>bF then return tonumber(o)end end
end
function E.vacancies(b)local q,F=a.st,{}local o=w.scan(b)if o.vacWeek==q.day//7 then return o.vac end
o.vac,o.vacWeek=F,q.day//7
local r,C,B=w.labour(b)local gj=q.day//7
for j=1,#b.plots do
if w.isOpen(b,j)then
local f=w.at(b,j)if f.jobs>0 then
for o in f.tiers:gmatch('%d')do
local bF=tonumber(o)local eq=bF==4 and 2+ys(f,bF)//2 or 4+ys(f,bF)*(B>r and 6 or 2)if eq>90 then eq=90 end
if a.hash(q.seed,gj,b.id*1000+j,bF)%100<eq then F[#F+1]={plot=j,tier=bF}end
end
end
end
end
return F
end
local A8,A9=8*336,50
function E.unfit(bF,b,bl)local c,p=a.st.hero,af.tier[bF]if c.edu<p.edu then
local S=c.job
local aP=b and S and S.town==b.id and S.plot==bl
if not(aP and p.edu==c.edu+1 and a.st.day-S.since>=A8 and c.skill>=A9)then
return a.F(aP and p.edu==c.edu+1 and d(-151)
or d(-152),a.T(af.edu[p.edu+1]))end
end
if c.skill<p.skill then return a.F(d(-153),p.skill,c.skill)end
end
function E.hire(b,j,bF)local c=a.st.hero
c.job={town=b.id,plot=j,tier=bF,since=a.st.day,due=0,miss=0,asked=0}if a.Bio then a.Bio.post(c)end
end
function E.tax(b,cc)local a0=a.Towns
if not(a0 and a0.ntax)then return 0,0 end
local fr=a0.stateAcc(b)return cc*a0.tax(b)//100,fr and cc*a0.ntax(b)//100 or 0,fr
end
local function j0(b,f)return{b.id,f and f.pub and'gov'or'biz'}end
function E.employer(c)local B=c.job
if not B then return end
local b=a.st.towns[B.town]local f=w.at(b,B.plot)return j0(b,f),f,b
end
function E.boss()local c=a.st.hero
local cN,f,b=E.employer(c)
if cN then return cN,E.pay(b,c.job.tier,c.job.plot),b,f end
end
function E.wage(b,bl,cc)a.pay(j0(b,w.at(b,bl)),'hero',cc,'wages')local o,k,fr=E.tax(b,cc)a.pay('hero',{b.id,'gov'},o,'tax')if fr then a.pay('hero',fr,k,'state')end
return cc-o-k,o+k
end
function E.settle(S)if not S or S.due<=0 then return end
local fo,iD=E.wage(a.st.towns[S.town],S.plot,S.due)S.due=0
return fo,iD
end
function E.lose(bz)local c=a.st.hero
E.settle(c.job)c.job=nil
a.news(bz,c.town)
a.note(a.T(bz))end
function E.closed(b,j,aN)local c=a.st.hero
if c.job and c.job.town==b.id and c.job.plot==j then
E.lose({'02Q','02Q'})if a.Echo then a.Echo.push('tl_shut',{})end
end
if c.home and c.home.town==b.id and c.home.plot==j then c.home=nil end
if a.People then a.People.closed(b,j)end
end
E.illNews={'02R','02R'}function E.medicate(c,bY)
local cw=c.ill
if not cw or cw.sev~=1 or cw.len<=cw.days+1 then return false end
cw.len=math.max(cw.days+1,cw.len-bY)return true
end
local function Gt(c)local S=c.job
if S then
local fo,iD=E.settle(S)if fo then
a.news({'02S','02S'},c.town,a.money(fo),a.money(iD))
end
if S.miss>=3 then E.lose({'02T','02T'})else S.miss=0 end
end
end
local function Gw(c)local q=a.st
local ab=c.home
local K=0
for C,b in ipairs(q.towns)do
for j=1,#b.plots do
local g=b.plots[j]
if g>>16&3==2 and g&63>0 and not(ab and ab.town==b.id and ab.plot==j)then
local m=w.yield(b,j)local aw=af.list[g&63].cap>0 and'folk'or'biz'if m>0 and b[aw]>=m then a.pay({b.id,aw},'hero',m,'profit');K=K+m end
end
end
end
if K>0 then a.news({'02U','02U'},c.town,a.money(K))end
if ab and ab.flat then
local b=q.towns[ab.town]if w.at(b,ab.plot)then a.pay('hero',{b.id,'biz'},math.min(c.cash,a.A.flatFee(b,ab.plot,ab.flat)),'rent')else c.home=nil end
end
if ab and ab.rent then
local b=q.towns[ab.town]local gd=w.rentAt(b,ab.plot)
if c.cash>=gd then
a.pay('hero',{b.id,'biz'},gd,'rent');ab.owe=0
if ab.town~=c.town then a.news({'02V','02V'},0,w.pair(b),a.money(gd))end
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
local s5=cZ~='street'local C9=c.health
local hC=a.weekday()if c.job and hC<=6 and c.did.shift~=q.day and not c.ill then c.job.miss=c.job.miss+1 end
local tr=0
while tr<2 and c.stock>0 and c.food<=75 do c.stock=c.stock-1;c.food=V(c.food+35,0,100);tr=tr+1 end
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
local cw=c.ill
if cw then
cw.days=cw.days+1
if cw.sev==1 then
E.fx({health=-2},'ill')if s5 and c.food>0 and cw.days>=cw.len then
c.ill=nil
a.news({'02e','02e'},c.town)
elseif cw.days>cw.len+3 and a.rnd(100)<=15 then
cw.sev=2
a.news({'02f','02f'},c.town)end
else
E.fx({health=-4},'ill')local tX=3
if q.level~=3 and not w.has(E.town(),'heal2')then
tX=tX+(q.level==1 and 3 or 1)+math.max(0,E.q(2))//2
end
if s5 and c.food>=40 and a.rnd(100)<=tX then
cw.sev,cw.len=1,cw.days+5
a.news({'02g','02g'},c.town)
end
end
if c.energy>60 then c.energy=60 end
else
local aW=4
if c.food<30 then aW=aW*2 end
if cZ=='street'and a.winter()then aW=aW*4 end
if c.clean<20 then aW=aW*2 end
if E.age()>60 then aW=aW*2 end
aW=aW*(8-E.q(6))//8
if a.BodyParts.get(c,'lungs')>=1 then aW=aW*(a.BodyParts.get(c,'lungs')+1)end
if a.rnd(1000)<=a.risk(aW)then
c.ill={sev=1,days=0,len=4+a.rnd(4)}a.news(E.illNews,c.town)elseif s5 and c.food>=40 then E.fx({health=2})end
end
if c.health>E.top()then c.health=E.top()end
q.day,q.min=q.day+1,0
c.lostDay=C9-c.health
local Y=q.day
if Y%7==6 then Gt(c)end
if Y%7==0 then Gw(c)end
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
local aW=(i-58)*(i-58)//4
if a.rnd(1000)<=a.risk(aW)then c.health=0;c.hurt={age=100}end
end
if a.People then a.People.year()end
a.fire('year')a.news({'02h','02h'},0,a.year(),i)end
function E.die()
local c=a.st.hero
if c.dead then return end
local fx,fR='ill',0
for f,y in pairs(c.hurt)do if y>fR or y==fR and y>0 and f<fx then fx,fR=f,y end end
c.dead={cause=fx,age=E.age(),day=a.st.day,town=c.town}end
end
do
local a=Sim
local d,ag=a.L,a.F
local E=a.Hero
local cu={}a.BodyParts=cu
local rE={{id='eyes',n={'02i','02i'},lv={{'02j','02j'},{'02k','02k'},{'02l','02l'},{'02m','02m'}},st={{},{},{6,2},{6,3}},aid={2,{'02n','02n'}}},
{id='ears',n={'02o','02o'},lv={{'02p','02p'},{'02q','02q'},{'02r','02r'}},st={{},{},{}},aid={2,{'02s','02s'}}},{id='arms',n={'02t','02t'},lv={{'02u','02u'},{'02v','02v'},{'02w','02w'}},st={{},{3,1},{1,2,3,2}},aid={2,{'02x','02x'}}},
{id='legs',n={'02y','02y'},lv={{'02u','02u'},{'02z','02z'},{'02+','02+'}},st={{},{3,1},{3,2,2,1}},aid={2,{'02-','02-'}}},{id='back',n={'030','030'},lv={{'031','031'},{'032','032'}},st={{},{}}},
{id='lungs',n={'033','033'},lv={{'02u','02u'},{'034','034'},{'035','035'}},st={{},{},{2,1}}},{id='heart',n={'036','036'},lv={{'037','037'},{'038','038'}},st={{},{}}},{id='stomach',n={'039','039'},lv={{'03A','03A'},{'03B','03B'}},st={{},{}}},
{id='appendix',n={'03C','03C'},lv={{'03D','03D'},{'03E','03E'}},st={{},{}}},}local he={}for j,g in ipairs(rE)do he[g.id]=g end
cu.PARTS=rE
cu.AIL={heart='heart',tb='lungs',ulcer='stomach',back='back',copd='lungs',sugar='blood',tumor='any'}
local function Z(c)c=c or a.st.hero
local e=c.body
if not e then e={};c.body=e end
c.aid=c.aid or{}local b=c.traits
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
cu.rec=Z
local function bq(z)return he[z]end
function cu.get(c,z)return Z(c)[z]or 0 end
function cu.works(c,z)local y=cu.get(c,z)local g=bq(z)if y>0 and g.aid and c.aid and c.aid[z]and y<=g.aid[1]then return 0 end
return y
end
function cu.set(c,z,cb,gq)local e=Z(c)local ay=e[z]or 0
if cb==ay or(cb<ay and not gq)then return false end
local g=bq(z)local q=g.st
for C,n in ipairs({{q[ay+1],1},{q[cb+1],-1}})do
local v=n[1]for j=1,#v,2 do c.stats[v[j]]=a.clamp(c.stats[v[j]]+n[2]*v[j+1],1,10)end
end
e[z]=cb>0 and cb or nil
if c.aid and c.aid[z]then
local j_=bq(z)if j_.aid and ay>0 and ay<=j_.aid[1]then local v=q[ay+1];for j=1,#v,2 do c.stats[v[j]]=a.clamp(c.stats[v[j]]-v[j+1],1,10)end end
if cb>(j_.aid and j_.aid[1]or 0)or cb<ay then c.aid[z]=nil
else local v=q[cb+1];for j=1,#v,2 do c.stats[v[j]]=a.clamp(c.stats[v[j]]+v[j+1],1,10)end end
end
return true
end
function cu.give(c,z)Z(c)if c.aid[z]then return end
c.aid[z]=true
local g,y=bq(z),cu.get(c,z)
if g.aid and y>0 and y<=g.aid[1]then
local v=g.st[y+1]for j=1,#v,2 do c.stats[v[j]]=a.clamp(c.stats[v[j]]+v[j+1],1,10)end
end
end
function cu.name(z)return bq(z).n end
function cu.word(c,z)local g=bq(z);return g.lv[cu.get(c,z)+1]end
local AT={see={'03F','03F'},hear={'03G','03G'},
arm={'03H','03H'},leg={'03I','03I'},back={'03J','03J'},lungs={'03K','03K'},heart={'03L','03L'},
}local function aj(f)return a.T(AT[f])end
function cu.able(c,bG)c=c or a.st.hero
local nO,wH,o6,fN=cu.works(c,'eyes'),cu.works(c,'ears'),cu.works(c,'arms'),cu.works(c,'legs')if bG=='see'then return nO>=3 and aj('see')or nil
elseif bG=='hear'then return wH>=2 and aj('hear')or nil
elseif bG=='drive'then
if nO==1 or nO>=3 then return aj('see')end
if o6>=2 then return aj('arm')end
if fN>=2 then return aj('leg')end
elseif bG=='cycle'then
if nO>=3 then return aj('see')end
if fN>=1 then return aj('leg')end
elseif bG=='heavy'then
if nO>=3 then return aj('see')end
if o6>=2 then return aj('arm')end
if fN>=2 then return aj('leg')end
elseif bG=='stand'then return fN>=2 and aj('leg')or nil
elseif bG=='army'then
if cu.get(c,'eyes')>=2 then return aj('see')end
if wH>=2 then return aj('hear')end
if o6>=1 then return aj('arm')end
if fN>=1 then return aj('leg')end
if cu.get(c,'lungs')>=2 then return aj('lungs')end
if cu.get(c,'heart')>=1 then return aj('heart')end
elseif bG=='fight'then
if cu.get(c,'eyes')>=2 then return aj('see')end
if o6>=1 then return aj('arm')end
if fN>=1 then return aj('leg')end
if cu.get(c,'heart')>=1 then return aj('heart')end
end
end
function cu.marked(c)Z(c)for C,z in ipairs({'eyes','ears','arms','legs'})do if cu.works(c,z)>=(z=='eyes'and 2 or 1)then return true end end
return false
end
function cu.lines(c)local F={}for C,g in ipairs(rE)do
local z=g.id
local y=cu.get(c,z)local r=a.T(g.lv[y+1])if y>0 and g.aid and c.aid and c.aid[z]then r=r..' ('..a.T(g.aid[2])..')'end
F[#F+1]={a.T(g.n),r,y>0}end
return F
end
local Bt={{'drive',{'03M','03M'}},{'cycle',{'03N','03N'}},{'heavy',{'03O','03O'}},
{'army',{'03P','03P'}},{'fight',{'03Q','03Q'}},{'see',{'03R','03R'}}}function cu.closed(c)local F={}for C,r in ipairs(Bt)do if cu.able(c,r[1])then F[#F+1]=a.T(r[2])end end
return table.concat(F,', ')
end
local function eq(k)return a.rnd(1000)<=k end
local Au={mine=true,plant=true,factory=true,sawmill=true}a.on('year',function()local c=a.st and a.st.hero
if not c or c.dead then return end
local i=E.age()local hr=function(g)a.news(g,0)end
if i>=40 and cu.get(c,'eyes')==0 and eq(i>=55 and 120 or 60)then
cu.set(c,'eyes',1);hr({'03S','03S'})end
if i>=60 and cu.get(c,'ears')==0 and eq(i>=72 and 90 or 40)then
cu.set(c,'ears',1);hr({'03T','03T'})end
local S=c.job
local f=S and a.Town.at(a.st.towns[S.town],S.plot)local CD=f and Au[f.id]
if i>=45 and cu.get(c,'lungs')<2 and eq((CD and 25 or 4)*(cu.get(c,'lungs')+1))then
cu.set(c,'lungs',2);hr({'03U','03U'})
end
end)a.on('week',function()local c=a.st and a.st.hero
if not c or c.dead or c.ill or c.jail or not a.winter()then return end
local i,xM=E.age(),cu.get(c,'lungs')local aW=3*(xM+1)*(i>=65 and 4 or i<=5 and 2 or 1)*(c.home and 1 or 3)if a.rnd(10000)>aW then return end
c.ill={sev=2,days=0,len=10,k='pneu'}E.fx({health=-math.min(12,math.max(0,c.health-10))},'ill')a.news({'03V','03V'},0)if xM==0 and a.rnd(10)==1 then cu.set(c,'lungs',1)end
end)function cu.aids(e,b)local c=a.st.hero
for C,i in ipairs({{'eyes',1,300,{'03W','03W'}},{'ears',2,400,{'03X','03X'}}})do
local z=i[1]local y=cu.get(c,z)if y>=1 and y<=i[2]and not(c.aid and c.aid[z])then
local K=a.px(i[3])e[#e+1]={'b',a.T(i[4]),function()if c.cash<K then return a.note(d(-226))end
a.pay('hero',{b.id,'biz'},K,'care')cu.give(c,z)a.note(z=='eyes'and d(-227)
or d(-228))end,a.money(K),c.cash<K and d(-226)or nil}end
end
end
function cu.PARTS_WORD(z,cb)
local g=he[z]return{g.n[1]..': '..g.lv[cb+1][1],g.n[2]..': '..g.lv[cb+1][2]}end
end
do
local a=Sim
local d,ag,E,w=a.L,a.F,a.Hero,a.Town
local V,L,N=a.clamp,math.min,math.max
local aQ={}a.Self=aQ
local oY={honest='crook',crook='honest',kind='cruel',cruel='kind',brave='coward',coward='brave',generous='greedy',greedy='generous',
diligent='lazy',lazy='diligent',careful='reckless',reckless='careful',loyal='faithless',faithless='loyal',modest='vain',vain='modest'}aQ.OPP=oY
function aQ.mark(f,k)local c=a.st and a.st.hero
if not c or not oY[f]then return end
c.trail=c.trail or{}c.trail[f]=(c.trail[f]or 0)+(k or 1)
aQ.touch()if a.Legacy then a.Legacy.deed(c,f,k or 1)end
if(f=='crook'or f=='cruel')and(k or 1)>0 then c.shame=c.town end
end
function aQ.good()return aQ.trail('kind')+aQ.trail('generous')end
local Ay=10
function aQ.far(aL)local c=a.st.hero
local D=c.shame and a.st.towns[c.shame]
if not(D and aL)then return c.shame~=nil end
if a.W.natOf(D)~=a.W.natOf(aL)then return true end
return a.W.dist(D.cells[1],aL.cells[1])>=Ay
end
a.on('night',function()local c=a.st and a.st.hero
if c and not c.dead and not(c.arr and c.arr[1]==c.town)then c.arr={c.town,a.st.day}end
end)function aQ.trail(f)local b=a.st.hero.trail or{};return(b[f]or 0)-(b[oY[f]]or 0)end
function aQ.assets(c)c=c or a.st.hero
local F={{'cash',c.cash},{'bank',c.bank}}for C,b in pairs(a.st.towns)do
if b.plots then
for j=1,#b.plots do
if b.plots[j]>>16&3==2 then
local f=w.at(b,j)local M=c.home and c.home.own and c.home.town==b.id and c.home.plot==j and'home'or a.Biz and a.Biz.of and a.Biz.of(b,j)and'biz'or f and'house'or'plot'F[#F+1]={M,w.price(b,j),b.id,j}end
end
end
end
if a.Things and a.Things.worth then local y,k=a.Things.worth();if k>0 then F[#F+1]={'car',y}end end
if a.Money and a.Money.papers then local y=a.Money.papers();if y>0 then F[#F+1]={'paper',y}end end
return F
end
local function iF(c)local r=0
for C,i in ipairs(aQ.assets(c))do r=r+i[2]end
local ct=a.st.px or 10000
return r//100*10000//ct
end
aQ.wealth=iF
local hb={}function aQ.class(c)c=c or a.st.hero
if hb.day~=a.st.day or hb.cash~=c.cash or hb.bank~=c.bank or hb.h~=c then hb.day,hb.cash,hb.bank,hb.h,hb.w=a.st.day,c.cash,c.bank,c,iF(c)end
local r=hb.w
return r<20 and 1 or r<150 and 2 or r<2000 and 3 or r<10000 and 4 or 5
end
local dZ={day=-1}function aQ.tags(c)c=c or a.st.hero
local q=a.st
if dZ.day==q.day and dZ.h==c and dZ.cash==c.cash then return dZ.t end
local b,c0={},a.BodyParts
local f3=aQ.class(c)b.destitute,b.poor,b.rich,b.wealthy=f3==1,f3<=2,f3==5,f3>=4
local S=c.job
b.jobless=not E.works(c)b.worker=S and S.tier==1 or false
b.clerk=S and S.tier==2 or false
b.boss=S and S.tier>=3 or false
b.mayor=q.civ and q.civ.of~=nil or false
b.owner=c.home and c.home.own or false
b.tenant=c.home and not c.home.own and not c.home.kin or false
b.homeless=not c.home
b.educated=(c.edu or 0)>=2
b.unschooled=(c.edu or 0)==0
local fz=c.fame and c.fame[c.town]or 0
b.famous,b.unknown,b.notorious=fz>=50,fz<10 and fz>-10,fz<=-30
local cR=c.traits or{}b.record,b.foreign,b.veteran,b.scarred,b.shell=cR.record and true or false,cR.foreign and true or false,(q.mil and q.mil.vet)and true or false,cR.scar and true or false,cR.shell and true or false
if c0 then
b.lame=c0.works(c,'legs')>=1
b.blind=c0.get(c,'eyes')>=3
b.deaf=c0.works(c,'ears')>=2
b.maimed=c0.marked(c)end
b.sick=c.ill~=nil or c.inj~=nil
b.indebted=a.Money and a.Money.owed and a.Money.owed()>0 or false
local i=E.age()b.young,b.old=i<25,i>=60
b.woman=c.sex==2
local xQ,fn=false,false
for C,g in ipairs(c.pp or{})do if g.mate then xQ=true end end
fn=q.fam and q.fam.kids and#q.fam.kids>0 or false
b.married,b.parent=xQ,fn
local p=E.q
b.strong,b.weak=p(1)>=2,p(1)<=-2
b.sharp,b.slow=p(4)>=2,p(4)<=-2
b.charming,b.plain=p(5)>=2,p(5)<=-2
b.lucky,b.unlucky=p(6)>=2,p(6)<=-2
b.dirty=(c.clean or 50)<30
b.dressed=(c.dress or 0)>50
for C,f in ipairs({'honest','kind','brave','generous','diligent','careful','loyal','modest'})do
local y=aQ.trail(f)b[f],b[oY[f]]=y>=2,y<=-2
end
if a.Perks then for f in pairs(c.perks or{})do b['pk_'..f]=true end end
local zG=c.tm and c.tm.have
if zG then for f in pairs(zG)do b['te_'..f]=true end end
dZ.day,dZ.h,dZ.cash,dZ.t=q.day,c,c.cash,b
return b
end
function aQ.is(cH)return aQ.tags()[cH]and true or false end
function aQ.touch()dZ.day=-1;hb.day=-1 end
local function wW()dZ.day,dZ.h,dZ.t=-1,nil,nil;hb.day,hb.h=-1,nil end
a.on('begin',wW);a.on('load',wW)function aQ.regardParts(aL)local c=a.st.hero
local b=aQ.tags(c)local F={}local function aa(k,r)if k~=0 then F[#F+1]={k,r}end end
local f3=aQ.class(c)local uI=E.age()<25
aa(f3==1 and(uI and-1 or-2)or f3==2 and(uI and 0 or-1)or f3==4 and 1 or f3==5 and 2 or 0,d(-229))aa(b.mayor and 2 or b.boss and 1 or b.worker and-1 or(b.jobless and not uI and f3<=2)and-1 or 0,d(-230))
aa((c.edu or 0)>=3 and 1 or 0,d(-231))local fz=aL and c.fame and c.fame[aL.id]or 0
aa(fz>=80 and 2 or fz>=50 and 1 or fz<=-30 and-2 or fz<=-10 and-1 or 0,d(-232))local bw,d3=aQ.far(aL),aQ.good()local ay=(c.traits or{}).recDay and a.st.day-c.traits.recDay>=5*336 and d3>=3
aa(b.record and((bw or ay)and-1 or-2)or 0,(bw or ay)and d(-233)or d(-234))aa(b.foreign and-1 or 0,d(-235))aa((b.dirty and-1 or 0)+(b.dressed and 1 or 0)+(b.scarred and-1 or 0),d(-236))
aa(b.charming and 1 or b.plain and-1 or 0,d(-237))aa((b.blind or b.maimed)and f3<=3 and-1 or 0,d(-238))aa(b.honest and 1 or b.crook and not bw and-1 or 0,d(-239))aa(aL and c.arr and c.arr[1]==aL.id and a.st.day-c.arr[2]>=10*336 and 1 or 0,d(-240))
aa(d3>=6 and 1 or 0,d(-241))return F
end
function aQ.regard(aL)local k=0
for C,g in ipairs(aQ.regardParts(aL or E.town()))do k=k+g[1]end
return V(k,-3,3)end
function aQ.meetWord(l)local j=V(l,-3,3)+4
return(d(-242)):match(('[^|]*|'):rep(j-1)..'([^|]*)')
end
function aQ.lean(aL)return 100+aQ.regard(aL)*15 end
function aQ.fame(z,k)local c=a.st.hero
c.fame=c.fame or{}local b=a.st.towns[z]if k>0 and b then k=N(1,k*aQ.lean(b)//100)end
c.fame[z]=V((c.fame[z]or 0)+k,-100,100)aQ.touch()return c.fame[z]
end
local function k_(f,c)if f=='age'then return E.age()elseif f=='regard'then return aQ.regard()elseif f=='class'then return aQ.class(c)elseif f=='fame'then return c.fame and c.fame[c.town]or 0
elseif f=='edu'then return c.edu or 0 elseif f=='tier'then return c.job and c.job.tier or 0
elseif f=='cash'then aQ.class(c);return hb.w
elseif f:sub(1,6)=='trail.'then return aQ.trail(f:sub(7))elseif f:sub(1,2)=='n.'then return a.Check.n(f:sub(3))elseif f:sub(1,3)=='sk.'then return a.Check.sk(f:sub(4))elseif f:sub(1,4)=='rep.'then return a.Rep and a.Rep.get(f:sub(5))or 0
elseif f=='yrs'then return c.arr and c.arr[1]==c.town and(a.st.day-c.arr[2])//336 or 0
elseif f=='skill'then return c.skill or 0
elseif f=='kids'then return a.st.fam and a.st.fam.kids and#a.st.fam.kids or 0
elseif f:match('^s%d$')then return c.stats[tonumber(f:sub(2))]or 0 end
return 0
end
local function FW(n,c,b)local f,ck,k=n:match('^([%w%.]+)([<>=]+)(%-?%d+)$')if f then
local y,A=k_(f,c),tonumber(k)if ck=='>='then return y>=A elseif ck=='<='then return y<=A elseif ck=='>'then return y>A elseif ck=='<'then return y<A end
return y==A
end
if n:sub(1,1)=='!'then return not b[n:sub(2)]end
return b[n]and true or false
end
function aQ.match(h4)if not h4 or h4==''then return true end
local c=a.st.hero
local b=aQ.tags(c)for n in h4:gmatch('%S+')do if not FW(n,c,b)then return false end end
return true
end
function aQ.weight(h4)if not h4 or h4==''then return 100 end
local r=100
for bq in h4:gmatch('%S+')do
local a1,dx=bq:match('^(.-):(%d+)$')if a1 and aQ.match((a1:gsub('&',' ')))then r=r*tonumber(dx)//100 end
end
return r
end
local uK=a.data(1,0,88,"|b_dog:01|b_gas:02|b_river:03|b_mush:04|b_roof:05|b_bone:06|house_mice:07|house_wall:08|house_leak:08|house_guests:09|house_lodger:0A|house_orchard:0B|req_1:0C|req_2:0D|req_3:0E|req_4:0F|req_5:0G|req_6:0H|pal_fish:0I|pal_drink:0J|pal_blood:0K|pal_alibi:0L|pal_money:0M|pal_wed:0N|pal_bet:0O|pal_word:0P|pal_home:0Q|wk_1:0R|wk_2:0S|wk_3:0T|wk_4:0U|wk_5:0V|wk_6:0W|wk_7:0X|wk_8:0Y|wk_9:0Z|wj_1:0a|wj_2:0b|wj_3:0c|wj_4:0d|clash_3:0e|clash_4:0f|clash_5:0g|clash_6:0h|clash_7:0A|clash_8:0i|en_10:0j|en_11:0k|en_12:0l|en_13:0m|en_14:0A|en_15:0n|en_16:0o|en_17:0p|en_18:0q|en_19:0r|en_20:0s|en_21:0t|s_blind:0u|s_lame:0v|s_deaf:0w|s_rich:0x|s_ball:0y|s_bread:0z|s_shoes:0+|s_papers:0-|s_record:10|s_trusted:11|s_fence:12|s_seat:13|s_vet:14|s_scar:15|s_famous:16|s_notor:17|s_letters:18|s_lecture:19|s_woman:1A|s_young:1B|s_kids:1C|s_spouse:1D|s_owed:1E|s_night:1F|d_wallet:1G|d_old:1H|d_class:1I|q_debtor:1J|fk_fire:1K|fk_sign:1L|fk_med:1M|fk_card:1N|fk_door:1O")aQ.AFF=uK
function aQ.choose(R,M)if not R or#R==0 then return nil end
local K,nk=0,{}for j,z in ipairs(R)do
local r=aQ.weight(uK:get(M and M..'_'..z or tostring(z)))nk[j]=r;K=K+r
end
if K<=0 then return nil end
local l=a.rnd(K)for j,r in ipairs(nk)do l=l-r;if l<=0 then return R[j]end end
return R[#R]end
function aQ.need(bT)
if not bT then return end
local c=a.st.hero
if bT.body and a.BodyParts then local aj=a.BodyParts.able(c,bT.body);if aj then return aj end end
if bT.edu and(c.edu or 0)<bT.edu then return ag(d(-152),a.T(a.K.edu[bT.edu+1]))end
if bT.regard and aQ.regard()<bT.regard then return bT.why and a.T(bT.why)or d(-243)end
if bT.rule and not aQ.match(bT.rule)then return bT.why and a.T(bT.why)or d(-244)end
end
function aQ.deed(dU)if dU then aQ.mark(dU)end
end
local va={health={'03r','03r'},energy={'03s','03s'},food={'03t','03t'},mood={'03u','03u'},fame={'03v','03v'},skill={'03w','03w'},stock={'03x','03x'},trust={'03y','03y'},
cond={'03z','03z'},clean={'03+','03+'},rec={'03-','03-'}}local function m4(k)return(k>0 and' +'or' ')..k end
function aQ.apply(an,D)D=D or{}local h=an
if D.as then
h={}for f,y in pairs(an)do
if D.as[f]or h[f]==nil then h[D.as[f]or f]=y end
end
end
local q,c=a.st,a.st.hero
local b=D.town or E.town()local a2=D.parts or{}local bW={}local function aa(f,k)bW[f]=k;if k~=0 then a2[#a2+1]={va[f],m4(k)}end end
if h.price and c.cash<h.price then
return nil,a.F(d(-256),a.money(h.price))
end
if h.civicWork then
local aj=a.Civic.project(b,h.civicWork,h.price)if aj then return nil,aj end
end
if h.price then
a.pay('hero',{b.id,'gov'},h.price,'project')bW.cash=-h.price
a2[#a2+1]='-'..a.money(h.price)end
if h.itemId then a.Things.give(h.itemId)end
local o=h.cash
if o and o~=0 then
local k=o*(D.unit or(a.Story and a.Story.RATE or 40))if k>0 then
local fh=h.from or D.from or'folk'local bi=fh~='world'and(b[fh]or 0)>=k and{b.id,fh}or'world'a.pay(bi,'hero',k,h.why or D.pay or'scene')else
k=-L(-k,c.cash)local nM=h.to or D.to or'folk'
if k<0 then a.pay('hero',nM=='world'and'world'or{b.id,nM},-k,h.why or D.pay or'scene')end
end
bW.cash=(bW.cash or 0)+k
if k~=0 then a2[#a2+1]=(k>0 and'+'or'-')..a.money(math.abs(k))end
end
if h.stress and a.Mind then a.Mind.change(c,h.stress)end
local c7=(h.mood or 0)-(h.stress or 0)
for C,f in ipairs({'health','energy','food','mood','clean'})do
local v=f=='mood'and c7 or h[f]if v and v~=0 then
local cn=c[f]if v<0 and(f=='health'or f=='food')then v=-L(-v,N(0,cn-(D.floor or 15)))end
if v~=0 then E.fx({[f]=v},D.why)end
aa(f,c[f]-cn)end
end
if h.skill and h.skill~=0 then
local k=V(c.skill+h.skill,0,N(c.skill,D.top or 100))-c.skill
c.skill=c.skill+k;aa('skill',k)end
local l=(h.stock or 0)+(h.rations or 0)*2
if l~=0 then local k=N(0,c.stock+l)-c.stock;c.stock=c.stock+k;aa('stock',k)end
if h.fame and h.fame~=0 then local cn=c.fame and c.fame[b.id]or 0;aa('fame',aQ.fame(b.id,h.fame)-cn)end
if h.rec then c.hasRec=true;a2[#a2+1]={va.rec,''}end
if h.trust and h.trust~=0 then
local aw=D.who
if not aw then for C,g in ipairs(c.pp)do if g.town==b.id and not g.kin and(not aw or g.rel>aw.rel)then aw=g end end end
if aw then local cn=aw.rel;aw.rel=V(cn+h.trust,0,100);aw.last=q.day;aa('trust',aw.rel-cn)end
end
if h.meds then E.medicate(c,D.meds or 3)end
local n_=h.cond and h.cond~=0 and c.home
if n_ and n_.own then
local gu=q.towns[n_.town]local g=gu.plots[n_.plot]local y=V(w.condOf(g)+h.cond,1,10)if y~=w.condOf(g)then gu.plots[n_.plot]=w.setCond(g,y);w.touch(gu);aa('cond',y-w.condOf(g))end
end
local p=h.stats
if p then c.stats=c.stats or{4,4,4,4,4,4};for j=1,#p,2 do c.stats[p[j]]=V(c.stats[p[j]]+p[j+1],1,9)end end
if h.raise and c.job then
local k=E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)*h.raise//100
c.job.plus=(c.job.plus or 0)+k
end
if h.case and a.Law then a.Law.open(b.id,h.case[1],h.case[2]*(a.Story and a.Story.RATE or 40),h.case[3],h.case[4])end
if h.quit and c.job then E.lose(type(h.quit)=='table'and h.quit or{'041','041'})end
if h.mark then if type(h.mark)=='table'then aQ.mark(h.mark[1],h.mark[2])else aQ.mark(h.mark)end end
if h.body and a.BodyParts then a.BodyParts.set(c,h.body[1],h.body[2])end
if h.ail and a.Body and a.Body.catch then a.Body.catch(h.ail,true)end
aQ.touch()return a2,bW
end
function aQ.words(a2)if not a2 or#a2==0 then return''end
local D={}for j,g in ipairs(a2)do D[j]=type(g)=='table'and a.T(g[1])..g[2]or g end
return'('..table.concat(D,', ')..')'end
end
do
local a=Sim
local d,E,aQ=a.L,a.Hero,a.Self
local V,L,N=a.clamp,math.min,math.max
local bc={}a.Check=bc
function bc.cnt(f,k)local c=a.st.hero
c.cnt=c.cnt or{}c.cnt[f]=(c.cnt[f]or 0)+(k or 1)return c.cnt[f]end
function bc.n(f)local o=a.st.hero.cnt;return o and o[f]or 0 end
bc.SK={{'talk',{'042','042'},'market shop store bank offices townhall'},{'trade',{'043','043'},'market shop store inn'},{'lead',{'044','044'},''},{'med',{'045','045'},'clinic hospital pharmacy'},
{'surv',{'046','046'},'farm fishery sawmill'},{'fight',{'047','047'},'police'},{'shoot',{'048','048'},'police'},{'sneak',{'049','049'},''},{'probe',{'04A','04A'},'police court paper'},
{'speech',{'04B','04B'},'theatre club paper court school'},{'money',{'04C','04C'},'bank offices'},{'manage',{'04D','04D'},''},{'build',{'04E','04E'},'workshop sawmill'},{'cook',{'04F','04F'},'tavern cafe restaurant inn'},
{'drive',{'04G','04G'},'depot station port'},{'teach',{'04H','04H'},'school college university library'},{'mind',{'04I','04I'},'hospital church'},{'law',{'04J','04J'},'court townhall police'},{'eng',{'04K','04K'},'factory plant mine workshop fire'},
}bc.SKBY={}for j,n in ipairs(bc.SK)do bc.SKBY[n[1]]=j end
function bc.sk(z)local b=a.st.hero.sk;return b and b[z]or 0 end
function bc.cap(pX)local c=a.st.hero
local aH=pX=='teacher'and 80 or pX=='book'and 65 or 45
return L(100,aH+(c.edu or 0)*5+E.q(4)*2)
end
function bc.learn(z,k,pX)local c=a.st.hero
if not bc.SKBY[z]then return 0 end
c.sk=c.sk or{}local y,bK=c.sk[z]or 0,bc.cap(pX)if y>=bK then return 0 end
k=N(1,k*(120-y)//120)c.sk[z]=L(bK,y+k)if a.Self then a.Self.touch()end
return c.sk[z]-y
end
local AN={{'04L','04L'},{'04M','04M'},{'012','012'},{'04N','04N'},{'04O','04O'},{'04P','04P'}}function bc.level(y)return a.T(AN[y>=95 and 6 or y>=80 and 5 or y>=60 and 4 or y>=40 and 3 or y>=20 and 2 or 1])end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead or q.day%28>=7 then return end
local B=c.job
local b=B and q.towns[B.town]local f=b and a.Town.at(b,B.plot)if f then
for C,n in ipairs(bc.SK)do if(' '..n[3]..' '):find(' '..f.id..' ',1,true)then bc.learn(n[1],2)end end
if B.tier>=3 then bc.learn('lead',2);bc.learn('manage',2)end
end
if not c.home then bc.learn('surv',2);bc.cnt('street')end
if c.car or c.cars then bc.learn('drive',1)end
end)bc.SEC={{'04Q','04Q'},{'04R','04R'},{'04S','04S'},{'04T','04T'},
{'04U','04U'},{'04V','04V'},{'04W','04W'},}function bc.q(j)if j<=6 then return E.q(j)end
local c,p,cR=a.st.hero,E.q,aQ.trail
local be=E.age()local tN=a.Perks and a.Perks.has or function()return false end
local y
if j==7 then y=(p(4)+p(2))//2+cR('brave')//3+cR('diligent')//4
elseif j==8 then y=(p(2)+p(5))//2+(be>=35 and 1 or 0)+(aQ.is('veteran')and 1 or 0)+(tN('iron')and 2 or 0)-((c.mood or 50)<25 and 1 or 0)elseif j==9 then y=(p(4)+p(6))//2+((c.edu or 0)>=2 and 1 or 0)+bc.sk('probe')//30
elseif j==10 then y=cR('diligent')//3+(aQ.is('veteran')and 1 or 0)+((c.shifts or 0)>=600 and 1 or 0)-(cR('reckless')>2 and 1 or 0)elseif j==11 then
local fz=c.fame and c.fame[c.town]or 0
y=(c.job and c.job.tier>=3 and 1 or 0)+(aQ.is('mayor')and 2 or 0)+fz//40+(be>=40 and 1 or 0)+p(5)//2+bc.sk('lead')//40
elseif j==12 then y=V((be-20)//10,0,4)+bc.n('crisis')//3
else y=p(2)//2+bc.n('crisis')//2+(tN('second')and 1 or 0)+(tN('iron')and 1 or 0)end
return V(y,-3,5)end
function bc.qName(j)return j<=6 and E.STATS[j][1]or bc.SEC[j-6]end
local fL={tired={'04X','04X'},hurt={'04Y','04Y'},ill={'024','024'},low={'04Z','04Z'},
skill={'03w','03w'},trade={'04a','04a'},years={'04b','04b'},hard={'04c','04c'},easy={'04d','04d'},body={'04e','04e'},feat={'04f','04f'},them={'04g','04g'},friend={'04h','04h'}}
bc.PART=fL
function bc.odds(o)local c=a.st.hero
local a2={}local function aa(aS,k)if k~=0 then a2[#a2+1]={aS,k}end end
local n=o.s or{}if n[1]then aa(bc.qName(n[1]),bc.q(n[1])*8)end
if n[2]then aa(bc.qName(n[2]),bc.q(n[2])*4)end
if o.sk=='job'then aa(fL.trade,(c.skill or 0)//5)elseif o.sk then aa(bc.SK[bc.SKBY[o.sk]][2],bc.sk(o.sk)//4)end
if o.history then aa({'04i','04i'},V(aQ.trail(o.history),-6,6))end
if o.dom and a.Perks then aa(fL.feat,a.Perks.bonus(o.dom))end
if o.g and a.Rep then aa(fL.them,a.Rep.get(o.g)//10)end
if o.p then aa(fL.friend,(o.p.rel or 0)//12)end
aa(fL.years,bc.q(12)*2)local v=o.d or 0
if v>0 then aa(fL.hard,-v)elseif v<0 then aa(fL.easy,-v)end
local du=c.energy or 100
if du<35 then aa(fL.tired,-L(12,(35-du)//3))end
if c.inj then aa(fL.hurt,-8)end
if c.ill then aa(fL.ill,-5)end
if(c.mood or 50)<30 then aa(fL.low,-L(8,(30-c.mood)//4))end
if o.body and a.BodyParts then aa(fL.body,-a.BodyParts.works(c,o.body)*10)end
if(c.stress or 0)>=50 then aa({'04j','04j'},-(c.stress//10))end
if o.dom=='work'and(c.burnout or 0)>=60 then aa({'04k','04k'},-10)end
if o.sk and a.Career then aa({'04l','04l'},a.Career.bonus(c,o.sk))end
local k=50
for C,g in ipairs(a2)do k=k+g[2]end
return V(k,5,95),a2
end
function bc.word(k)
return k>=85 and d(-304)or k>=65 and d(-305)or k>=45 and d(-306)or k>=25 and d(-307)or d(-308)end
local function Dp(I)local k=0
for j=1,#I do k=(k*31+I:byte(j))&0xffffff end
return k
end
function bc.roll(o,I)local q=a.st
local k,a2=bc.odds(o)local l=a.hash(q.seed or 1,q.day,Dp(I or'?'))%100+1
local cz
if l<=k then cz=l<=N(1,k//10)and 2 or l>k-k//5 and 0 or 1
else cz=l>100-N(1,(100-k)//6)and-2 or-1 end
if cz>=1 then bc.cnt('ok')else bc.cnt('fail')end
if cz==2 then bc.cnt('crit')end
if o.dom=='danger'then bc.cnt('danger')end
if k<35 then aQ.mark('reckless')end
if o.sk and o.sk~='job'and cz>=0 and(o.d or 0)+40>=bc.sk(o.sk)then bc.learn(o.sk,cz==2 and 3 or 1)end
return cz,k,a2
end
local A1={[2]={'04r','04r'},[1]={'04s','04s'},[0]={'04t','04t'},[-1]={'04u','04u'},[-2]={'04v','04v'}}
function bc.say(cz,k,a2)local cB,nL={},{}table.sort(a2,function(i,e)return math.abs(i[2])>math.abs(e[2])end)for C,g in ipairs(a2)do
local O=a.T(g[1])if g[2]>0 and#cB<3 then cB[#cB+1]=O..(g[2]>=12 and' ++'or' +')elseif g[2]<0 and#nL<3 then nL[#nL+1]=O..(g[2]<=-12 and' --'or' -')end
end
local n=a.T(A1[cz]):upper()..' · '..d(-314)..bc.word(k)if#cB>0 then n=n..'\n'..d(-315)..table.concat(cB,', ')end
if#nL>0 then n=n..'\n'..d(-316)..table.concat(nL,', ')end
return n
end
end
do
local a=Sim
local d,aQ,bc=a.L,a.Self,a.Check
local iM={}a.Perks=iM
iM.LIST=a.data(89,36,36,nil)function iM.has(z)local g=a.st and a.st.hero and a.st.hero.perks;return g and g[z]~=nil end
function iM.bonus(Co)local c=a.st.hero
if not c.perks then return 0 end
local k=0
for j=1,iM.LIST.n do
local u=iM.LIST:get(j)if c.perks[u[1]]then
local e=u[6]for B=1,#e,2 do if e[B]==Co then k=k+e[B+1]end end
end
end
return k
end
function iM.week()local q=a.st
local c=q.hero
if not c or c.dead then return end
c.perks=c.perks or{}if aQ.is('married')then bc.cnt('famweeks')end
for j=1,iM.LIST.n do
local u=iM.LIST:get(j)local d4,xk=c.perks[u[1]],aQ.match(u[5])
if not d4 and xk then
c.perks[u[1]]=q.day
aQ.touch()if a.Press then a.Press.note('life',u[7]and{'06f','06f'}or{'06g','06g'},0,u[2],u[4])end
elseif d4 and u[7]and not xk then
c.perks[u[1]]=nil
aQ.touch()if a.Press then a.Press.note('life',{'06h','06h'},0,u[2])end
end
end
end
a.on('week',iM.week)local E6=bc.roll
function bc.roll(o,I)
local cz,k,a2=E6(o,I)local c=a.st.hero
c.cnt=c.cnt or{}if cz>=1 then c.cnt.slump=0 elseif cz<=-1 then c.cnt.slump=(c.cnt.slump or 0)+1 end
return cz,k,a2
end
local cn
a.on('week',function()local c=a.st.hero
if not c or c.dead then return end
local f3=aQ.class(c)
if cn and cn>=3 and f3==1 then bc.cnt('ruin');bc.cnt('crisis')end
if(c.health or 100)<25 and a.st.day-(c.crisisDay or-999)>336 then c.crisisDay=a.st.day;bc.cnt('crisis')end
cn=f3
end)a.on('begin',function()cn=nil end);a.on('load',function()cn=nil end)
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead or q.day%28>=7 then return end
local yY=c.cnt and c.cnt.sh0
if yY and c.job then
local k=(c.shifts or 0)-yY
if k>=22 then aQ.mark('diligent')elseif k<8 then aQ.mark('lazy')end
end
c.cnt=c.cnt or{}c.cnt.sh0=c.shifts or 0
end)end
do
local a=Sim
local d,aQ,w=a.L,a.Self,a.Town
local V=a.clamp
local dB={}a.Rep=dB
dB.G={'workers','biz','police','crime','gov','intel','army','med','church','press'}dB.NAME={workers={'06i','06i'},biz={'06j','06j'},police={'06k','06k'},crime={'06l','06l'},
gov={'06m','06m'},intel={'06n','06n'},army={'06o','06o'},med={'06p','06p'},church={'06q','06q'},press={'06r','06r'}}dB.GIVES={workers={'06s','06s'},biz={'06t','06t'},
police={'06u','06u'},crime={'06v','06v'},gov={'06w','06w'},intel={'06x','06x'},
army={'06y','06y'},med={'06z','06z'},church={'06+','06+'},press={'06-','06-'}}local iJ={farm='workers',fishery='workers',sawmill='workers',mine='workers',workshop='workers',factory='workers',plant='workers',
station='workers',depot='workers',port='workers',fire='workers',bath='workers',park='workers',stadium='workers',market='biz',shop='biz',store='biz',tavern='biz',cafe='biz',restaurant='biz',inn='biz',bank='biz',offices='biz',police='police',court='gov',townhall='gov',post='gov',school='intel',college='intel',university='intel',library='intel',
theatre='intel',cinema='intel',club='intel',clinic='med',hospital='med',pharmacy='med',church='church',paper='press'}function dB.of(Ds)return iJ[Ds]end
function dB.at(b,bl)local f=b and bl and bl>0 and w.at(b,bl);return f and iJ[f.id]end
function dB.get(t)local l=a.st.hero.rep;return l and l[t]or 0 end
function dB.add(t,k,bx)local c=a.st.hero
if not c or k==0 or not dB.NAME[t]then return end
if not bx then
local fz=c.fame and c.fame[c.town]or 0
if fz<50 then c.repq=c.repq or{};table.insert(c.repq,{t,k,a.st.day});if#c.repq>24 then table.remove(c.repq,1)end;return end
end
c.rep=c.rep or{}c.rep[t]=V((c.rep[t]or 0)+k,-100,100)aQ.touch()end
local Ar={honest={'police',1,'crime',-1},crook={'police',-2,'crime',2,'biz',-1},kind={'church',2,'workers',1},cruel={'workers',-2,'church',-2,'crime',1},brave={'army',1,'workers',1},coward={'army',-2},
generous={'church',2,'workers',1},greedy={'workers',-1,'church',-1,'biz',1},diligent={'biz',1,'workers',1},lazy={'biz',-1},loyal={'workers',1},faithless={'workers',-2,'biz',-1},modest={'church',1},vain={'intel',-1}}local DS=aQ.mark
function aQ.mark(f,k)
DS(f,k)local v=Ar[f]k=k or 1
if v and k>0 then for j=1,#v,2 do dB.add(v[j],v[j+1]*k)end end
end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local p=c.repq
if p then
for j=#p,1,-1 do if q.day-p[j][3]>=21 then local u=table.remove(p,j);dB.add(u[1],u[2],true)end end
end
if q.day%28>=7 then return end
local B=c.job
local t=B and dB.at(q.towns[B.town],B.plot)if t and dB.get(t)<40 then dB.add(t,B.tier>=3 and 2 or 1,true)end
if B and B.tier>=3 and dB.get('workers')>-30 then dB.add('workers',-1,true)end
if aQ.is('mayor')and dB.get('gov')<50 then dB.add('gov',2,true)end
local fz=c.fame and c.fame[c.town]or 0
local g=dB.get('press')if g<fz//2 then dB.add('press',2,true)elseif g>fz//2+5 then dB.add('press',-1,true)end
local cR=c.traits or{}if cR.record and not c.repRec then c.repRec=true;dB.add('police',-20,true);dB.add('crime',15,true);dB.add('biz',-5,true)end
if q.mil and q.mil.vet and not c.repVet then c.repVet=true;dB.add('army',20,true);dB.add('gov',5,true)end
end)function dB.word(k)return k>=60 and d(-448)or k>=25 and d(-449)or k>=8 and d(-450)
or k>-8 and d(-451)or k>-25 and d(-452)or k>-60 and d(-453)or d(-454)end
function dB.hire(b,bl)local t=dB.at(b,bl)local k=(t and dB.get(t)//5 or 0)-(a.Bio and a.Bio.penalty(a.st.hero,b)or 0)
if a.Memory and a.Memory.atPlot then k=k+a.Memory.atPlot(b,bl)end
return k
end
end
do
local a=Sim
local d,af,J,w,E=a.L,a.K,a.W,a.Town,a.Hero
local T={list={},by={}}a.A=T
local ss={__index={mins=0,cost=0,tire=0,from=0,to=a.DAY+1}}local function aC(z,ed,ah,b)if T.by[z]then error('duplicate id '..z)end
b.id,b.cat,b.name=z,ed,ah
setmetatable(b,ss)T.list[#T.list+1]=b
T.by[z]=b
return b
end
T.register=aC
T.CATS={{'food',{'077','077'}},{'rest',{'078','078'}},{'care',{'079','079'}},{'study',{'07A','07A'}},{'deal',{'07B','07B'}}}function T.place(i,j)
local b=E.town()if not i.tag then return 0 end
if j then
if not w.isOpen(b,j)then return end
for cH in(w.at(b,j).tags or''):gmatch('%S+')do if cH==i.tag then return j end end
return
end
return w.find(b,i.tag)[1]end
function a.medCost(o)return a.st.level==1 and o*3//4 or a.st.level==3 and o*3//2 or o
end
local function kv(i,b,j)local o=type(i.cost)=='function'and i.cost(b,j)or i.cost
if not o or o<=0 then return o end
o=a.px(o)if i.cat=='care'and i.id~='cure'then return a.medCost(o)end
return o
end
T.costOf=kv
function T.start(i)local A=a.st.min;return A<i.from and i.from or A end
function T.can(i,j,h)local q,c,b=a.st,a.st.hero,E.town()if c.dead then return d(-460),'other'end
local bl=T.place(i,j)if not bl then return d(-461),'place'end
if i.home and not(c.home and c.home.town==b.id and w.isOpen(b,c.home.plot))then return d(-462),'place'end
if i.job and not(c.job and c.job.town==b.id and w.isOpen(b,c.job.plot))then return d(-463),'place'end
if i.week and a.weekday()==7 then return d(-464),'hours'end
local eF=T.start(i)if eF>=i.to and i.late then return a.T(i.late),'hours'end
if eF>=i.to then return a.F(d(-465),a.clock(i.to)),'hours'end
if eF+i.mins>a.DAY then return d(-466),'time'end
local al=kv(i,b,bl)if c.cash<al then return a.F(d(-256),a.money(al)),'cash'end
if c.energy<E.tire(i.tire,i.id=='shift'and c.job and c.job.tier==1)then return d(-467),'tired'end
if i.once and c.did[i.id..(i.tag and bl or'')]==q.day then return d(-468),'other'end
if i.need and a.Self then
local aj=a.Self.need(i.need)if aj then return aj,'other'end
end
if i.test then
local aj=i.test(c,b,bl,h)if aj then return aj,'other'end
end
end
function T.run(i,j,h)local aj,M=T.can(i,j,h)if aj then return false,aj,M end
local q,c,b=a.st,a.st.hero,E.town()local bl=T.place(i,j)local al=kv(i,b,bl)q.min=T.start(i)+i.mins
if al>0 then
local f=bl>0 and w.at(b,bl)a.pay('hero',{b.id,f and f.pub and'gov'or'biz'},al,i.id)
end
if i.tire>0 then c.energy=c.energy-E.tire(i.tire,i.id=='shift'and c.job and c.job.tier==1)end
if i.fx then a.Self.apply(i.fx,{floor=0})end
if i.once then c.did[i.id..(i.tag and bl or'')]=q.day end
local at=i.run and i.run(c,b,bl,h)or i.done and a.T(i.done)or a.T(i.name)
if a.People and not c.dead and(i.meet or i.id=='shift')and bl then
local aw=a.People.chance(b,i.job and c.job and c.job.plot or bl,i.meet and 30 or 8)if aw then at=at..' '..a.F(d(-469),a.People.name(aw))end
end
a.note(at)
return true,at
end
local AD={market=55,shop=70,store=85}aC('buy_food','food',{'07M','07M'},{tag='food',mins=30,to=720,cost=function(b,j)local f=j and j>0 and w.at(b,j);return f and AD[f.id]or 70 end,test=function(c)if c.stock>14 then return d(-471)end end,
run=function(c)c.stock=c.stock+14;return d(-472)end})aC('meal','food',{'07P','07P'},{tag='meal',mins=40,cost=18,from=120,fx={food=45,mood=3},done={'07Q','07Q'}})
aC('dine','food',{'07R','07R'},{tag='dine',mins=90,cost=60,from=360,fx={food=60,mood=10},need={rule='!dirty',regard=-2,why={'07S','07S'}},
done={'07T','07T'}})aC('coffee','food',{'07U','07U'},{tag='coffee',mins=30,cost=8,from=60,fx={energy=8,mood=4},done={'07V','07V'}})aC('snack','food',{'07W','07W'},{mins=15,
test=function(c)if c.stock<1 then return d(-481)end
if c.food>75 then return d(-482)end
end,run=function(c)c.stock=c.stock-1;E.fx({food=35});return d(-483)end})aC('drink','rest',{'07a','07a'},{tag='drink',mins=90,cost=15,from=600,fx={mood=12,energy=-5},
done={'07b','07b'},meet=true})aC('movie','rest',{'07c','07c'},{tag='movie',mins=120,cost=10,from=600,fx={mood=14},done={'07d','07d'}})aC('show','rest',{'07e','07e'},{tag='show',mins=180,cost=40,from=720,fx={mood=22},
done={'07f','07f'}})aC('dance','rest',{'07g','07g'},{tag='dance',mins=150,cost=6,tire=10,from=720,fx={mood=12},done={'07h','07h'},meet=true})aC('read','rest',{'07i','07i'},{tag='read',mins=90,week=true,to=780,fx={mood=5},
run=function(c)if c.skill<30 then c.skill=c.skill+1 end;return d(-493)end})aC('sport','rest',{'07k','07k'},{tag='sport',mins=120,cost=4,tire=15,fx={mood=8,health=1},
done={'07l','07l'}})aC('walk','rest',{'07m','07m'},{tag='walk',mins=60,fx={mood=6},done={'07n','07n'}})aC('pray','rest',{'07o','07o'},{tag='pray',mins=60,to=720,fx={mood=6},done={'07p','07p'},meet=true})
aC('stroll','rest',{'07q','07q'},{mins=60,fx={mood=3},once=true,done={'07r','07r'}})aC('wash','rest',{'07s','07s'},{tag='wash',mins=60,cost=6,from=120,fx={mood=3},
run=function(c)c.clean=100;return d(-503)end})aC('doctor','care',{'07u','07u'},{tag='heal1',mins=60,cost=40,week=true,to=720,test=function(c)if c.ill and c.ill.sev==2 then return d(-505)end
if not c.ill and c.health>=E.top()-10 then return d(-506)end
end,run=function(c)if c.ill then c.ill=nil;E.fx({health=6});return d(-507)end
E.fx({health=10});return d(-508)end})aC('ward','care',{'07z','07z'},{tag='heal2',cost=300,week=true,to=720,test=function(c)if not c.ill and c.health>=50 then return d(-510)end end,
run=function(c)c.ill=nil
for C=1,5 do
if c.dead then break end
E.fx({food=40,health=5});E.night('ward')end
return d(-511)end})local function DY(c)if not c.ill then return d(-512)end
if c.ill.sev==2 then return d(-513)end
if c.ill.len<=c.ill.days+1 then return d(-514)end
end
aC('medicine','care',{'083','083'},{tag='medicine',mins=20,cost=25,to=720,
test=DY,run=function(c)E.medicate(c,3)return d(-516)end})for cb=1,3 do
aC('study'..cb,'study',({{'085','085'},{'086','086'},{'087','087'}})[cb],
{tag='study'..cb,once=true})end
aC('put','deal',{'088','088'},{tag='bank',mins=20,week=true,to=660,test=function(c,b,j,h)if(h or 0)<=0 or c.cash<h then return d(-521)end end,
run=function(c,b,j,h)a.pay('hero','bank',h,'deposit');return a.F(d(-522),a.money(c.bank))end})aC('take','deal',{'08B','08B'},{tag='bank',mins=20,week=true,to=660,
test=function(c,b,j,h)if(h or 0)<=0 or c.bank<h then return d(-524)end end,run=function(c,b,j,h)a.pay('bank','hero',h,'deposit');return a.F(d(-525),a.money(c.bank))end})
aC('paper','deal',{'08E','08E'},{tag='ads',mins=20,cost=2,once=true,run=function(c)c.paper=a.st.day//7;return d(-527)end})
aC('clothes','deal',{'08G','08G'},{tag='goods',mins=40,cost=250,to=720,test=function(c)if(c.dress or 0)>60 then return d(-529)end end,run=function(c)c.dress=100;return d(-530)end})
aC('letter','deal',{'08J','08J'},{tag='mail',mins=30,cost=3,week=true,to=660,test=function(c,b,j,g)if not g or not g.rel then return d(-532)end
if g.town==b.id then return d(-533)end
if not w.has(a.st.towns[g.town],'mail')then return d(-534)end
if g.last==a.st.day then return d(-535)end
end,run=function(c,b,j,g)g.rel=a.clamp(g.rel+3,0,100);g.last=a.st.day;return a.F(d(-536),a.People.name(g))end})
aC('shift','work',{'08P','08P'},{job=true,mins=480,tire=45,to=181,once=true,late={'08Q','08Q'},test=function(c)if a.weekday()==7 then return d(-539)end
if c.ill then return d(-540)end
if c.clean<10 then return d(-541)end
end,run=function(c,b)local S=c.job
local f=w.at(b,S.plot)S.due=S.due+(a.Work and a.Work.shiftPay(c,S)or E.pay(b,S.tier,S.plot)//6)c.did.shift=a.st.day
c.shifts=c.shifts+1
if a.Story then a.Story.shift(b.id)end
if c.skill<af.tier[S.tier].top and c.mood>=15 and c.shifts%((8-E.q(3))*S.tier)==0 then c.skill=c.skill+1 end
E.fx({food=-10,mood=-2,clean=-5})if f.risk and a.rnd(10000)<=a.risk(f.risk*2)then
E.fx({health=-25},'work')a.news({'08U','08U'},c.town)return d(-543)
end
return a.F(d(-544),a.money(S.due))end})T.ODD=45
local ns=a.data(125,16,16,nil)local vh={'305 farm 9999','404 port 9999','304 market 9999','508 fishery 9999','607 farm 9999','608 market 9999','609 any 9999','810 farm 9999','810 market 9999','911 farm 9999','1202 port 1935','1102 station 1955','1203 fishery 9999','1103 market 9999','1202 station 9999','0 any 9999'}
function T.season(b,j)local f,A,m=w.at(b,j),a.month(),a.year()for k=1,#vh-1 do
local xY,r,fB=vh[k]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(xY)//100,tonumber(xY)%100
if(r=='any'or f.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and m<=tonumber(fB)then return ns:get(k),k end
end
return ns:get(ns.n),ns.n
end
aC('odd','work',{'091','091'},{tag='odd',mins=240,tire=30,to=540,once=true,test=function(c,b,j)local f=w.at(b,j)if f.season and a.winter()and select(2,T.season(b,j))==ns.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,b.id*1000+j,31)%100>=60 then return d(-579)end
end,run=function(c,b,j)local f,r=w.at(b,j),T.season(b,j)local k=T.ODD*r[5]//100
a.pay({b.id,f.pub and'gov'or'biz'},'hero',k,'wages')
E.fx({food=r[6]-6,mood=r[7],clean=-5})c.stock=c.stock+r[8]local n=a.T(r[3])..'. '..a.T(r[4])..' '..a.F(d(-580),a.money(k))..(r[8]>0 and a.F(d(-581),r[8])or'')if(r[9]or 0)>0 and a.rnd(100)<=r[9]then E.fx({health=-7},'work');n=n..d(-582)end
return n
end})local function nW(k)a.Self.fame(a.st.hero.town,k)end
local function en()if a.Echo and a.rnd(100)<=22 then a.Echo.push(({'lx_soup','lx_glove','lx_twin','lx_tip'})[a.rnd(4)],{})end end
local function kJ(z,ah,b)b.rich,b.cat=true,'rest';return aC(z,'rest',ah,b)end
kJ('opera',{'097','097'},{tag='show',y0=1860,mins=200,cost=1800,from=720,fx={mood=20},meet=true,run=function()nW(3);en();return a.T(({{'098','098'},{'099','099'}})[a.rnd(2)])end})
kJ('races',{'09A','09A'},{tag='sport',y0=1870,mins=240,cost=1600,from=600,fx={mood=10},meet=true,run=function(c)en()if a.rnd(100)<=13+a.Hero.q(6)*3 then a.pay('world','hero',1600*6,'win');return a.F(d(-587),a.money(9600))end
return d(-588)end})kJ('waters',{'09D','09D'},{tag='wash',y0=1850,mins=300,cost=1200,fx={mood=15,health=4,energy=30},
done={'09E','09E'}})kJ('portrait',{'09F','09F'},{mins=180,cost=12000,from=480,to=960,
test=function(c)if(c.oilY or-9)>a.year()-5 then return d(-592)end end,run=function(c)c.oilY=a.year();nW(5);E.fx({mood=14});return d(-593)end})
kJ('balloon',{'09I','09I'},{tag='walk',y0=1880,y1=1940,mins=180,cost=6000,from=480,to=900,run=function(c)nW(8);en()if a.rnd(100)<=8 then E.fx({health=-12},'road');return d(-595)end
E.fx({mood=26});return d(-596)end})kJ('ball',{'09L','09L'},{home=true,mins=300,cost=20000,from=600,
test=function(c,b)if not c.home.own or c.home.flat then return d(-598)end
if(c.ballD or-99)>a.st.day-60 then return d(-599)end
end,run=function(c,b)c.ballD=a.st.day;nW(15);E.fx({mood=24});en()for C,g in ipairs(c.pp)do if g.town==b.id then g.rel=math.min(100,g.rel+6)end end
return d(-600)
end})kJ('fountain',{'09P','09P'},{tag='walk',mins=120,cost=480000,from=480,to=900,test=function(c,b)if c.font and c.font[b.id]then return d(-602)end end,
run=function(c,b)c.font=c.font or{};c.font[b.id]=a.year();nW(40);E.fx({mood=30})a.news({'09R','09R'},b.id,E.name(c))return d(-604)
end})kJ('steamer',{'09T','09T'},{tag='sea',y0=1850,mins=360,cost=3600,from=480,to=600,fx={mood=30,health=3,energy=20},meet=true,run=function()en();return d(-606)end})
aC('dacha','rest',{'09V','09V'},{tag='train',rich=true,y0=1860,mins=60,cost=3000,to=960,test=function(c)local A=a.month();if A<5 or A>6 then return d(-608)end;if c.dacha==a.year()then return d(-609)end end,
run=function(c)c.dacha=a.year();return d(-610)end})function T.shown(i)
local m=a.year()return not(i.y0 and m<i.y0 or i.y1 and m>i.y1 or i.rich and a.st.hero.cash<kv(i,E.town(),0)//2)end
aC('apply','work',{'09Z','09Z'},{mins=60,week=true,to=660,test=function(c,b,j,h)local cl
for C,y in ipairs(E.vacancies(b))do if y.plot==h.plot and y.tier==h.tier then cl=true end end
if not cl then return d(-612)end
if a.st.civ and a.st.civ.of then return d(-613)end
if c.job and c.job.town==b.id and c.job.plot==h.plot and c.job.tier==h.tier then return d(-614)end
if c.tried[E.vacancyKey(b,h)]then return d(-615)end
return E.unfit(h.tier,b,h.plot)end,run=function(c,b,j,h)local r,C,B=w.labour(b)local eq=a.Self.regard(b)*6+(B>r and 90 or 55)-(h.tier-1)*15+c.skill//3-(c.clean<30 and 30 or 0)+((c.dress or 0)>50 and 15 or 0)+E.q(5)*4+E.q(6)*2-E.marked()+(c.hasRec and 10 or 0)
+a.Rep.hire(b,h.plot)if a.rnd(100)>eq then
c.tried[E.vacancyKey(b,h)]=true
return d(-616)end
if c.job then E.lose({'09f','09f'})end
E.hire(b,h.plot,h.tier)
return a.F(d(-618),a.T(w.at(b,h.plot).name),a.T(af.tier[h.tier].name),a.money(E.pay(b,h.tier,h.plot)))
end})aC('raise','work',{'09h','09h'},{job=true,mins=30,week=true,to=660,test=function(c,b)local S=c.job
local f=w.at(b,S.plot)local dV=E.nextTier(f,S.tier)if not dV then return d(-620)end
if a.st.day-S.asked<28 and S.asked>0 then return d(-621)end
return E.unfit(dV,b,S.plot)end,run=function(c,b)local S=c.job
local f=w.at(b,S.plot)local dV=E.nextTier(f,S.tier)
S.asked=a.st.day
if a.rnd(100)>25+(c.skill-af.tier[dV].skill)+a.Self.regard(b)*5+a.Perks.bonus('work')+a.Rep.hire(b,S.plot)//2+a.Check.q(10)*3+(a.Career and a.Career.support(c)or 0)then return d(-622)end
S.tier=dV
a.Check.cnt('promo')return a.F(d(-623),a.T(af.tier[dV].name),a.money(E.pay(b,dV,S.plot)))end})aC('quit','work',{'09m','09m'},{job=true,sure=true,
run=function()E.lose({'09n','09n'});return d(-625)end})function T.flatPrice(b,j,k)local f=w.at(b,j);return w.price(b,j)*3*k//(2*f.cap)end
function T.flatFee(b,j,k)return w.rentAt(b,j)*k//4 end
function T.sellFlat(c)local ab=c.home
if not(ab and ab.flat)then return 0 end
local b=a.st.towns[ab.town]local K=w.at(b,ab.plot)and T.flatPrice(b,ab.plot,ab.flat)*4//5 or 0
if K>0 then a.pay({b.id,'biz'},'hero',K,'sale')end
c.home=nil
return K
end
aC('rent','home',{'09o','09o'},{mins=60,cost=function(b,j)return 0 end,test=function(c,b,j,h)if not(h and w.isOpen(b,h))then return d(-627)end
if not w.roomAt(b,h)then return d(-628)end
if c.home and c.home.town==b.id and c.home.plot==h then return d(-629)end
if c.cash<w.rentAt(b,h)then return a.F(d(-630),a.money(w.rentAt(b,h)))end
end,
run=function(c,b,j,h)local f=w.at(b,h)a.pay('hero',{b.id,'biz'},w.rentAt(b,h),'rent')T.sellFlat(c)c.home={town=b.id,plot=h,rent=true,owe=0}return a.F(d(-631),a.T(f.name),a.money(w.rentAt(b,h)))
end})aC('buy_home','home',{'09u','09u'},{mins=120,week=true,to=660,test=function(c,b,j,h)if not(h and w.isOpen(b,h))then return d(-627)end
local f,g=w.at(b,h)if f.cap==0 or f.cap>8 then return d(-633)end
if w.numOf(g)>0 then return d(-634)end
if w.ownerOf(g)==2 then return d(-635)end
if c.cash<w.price(b,h)then return a.F(d(-636),a.money(w.price(b,h)))end
end,run=function(c,b,j,h)local f,g=w.at(b,h)a.pay('hero',{b.id,'biz'},w.price(b,h),'house')b.plots[h]=g|2<<16
w.touch(b)T.sellFlat(c)c.home={town=b.id,plot=h,own=true}return a.F(d(-637),a.T(f.name))
end})aC('sell_home','home',{'09+','09+'},{home=true,sure=true,mins=120,week=true,to=660,test=function(c)if not c.home.own then return d(-639)end end,run=function(c,b)local f,g=w.at(b,c.home.plot)
local K=w.price(b,c.home.plot)*4//5
a.pay({b.id,'biz'},'hero',K,'house')b.plots[c.home.plot]=g&~(3<<16)w.touch(b)c.home=nil
return a.F(d(-640),a.money(K))end})aC('leave_home','home',{'0A1','0A1'},{sure=true,
test=function(c)if not c.home then return d(-642)end
if c.home.own then return d(-643)end end,run=function(c)c.home=nil;return d(-644)end})
function T.ownHome(b)local c=a.st.hero
for j=1,#b.plots do
local f,g=w.at(b,j)if f and f.cap>0 and w.ownerOf(g)==2 and not(c.home and c.home.town==b.id and c.home.plot==j)then return j,w.isOpen(b,j)end
end
end
aC('build_home','home',{'0A5','0A5'},{tag='office',test=function()return d(-646)end,run=function()return''end})
aC('buy','own',{'0A7','0A7'},{mins=120,week=true,to=660,test=function(c,b,j,h)local f,g=w.at(b,h or 0)if not f then return d(-648)end
local aP=w.ownerOf(g)if aP==2 then return d(-649)end
if aP==1 then return d(-650)end
if w.condOf(g)==0 then return d(-651)end
if w.stageOf(g)==1 then return d(-652)end
if c.cash<w.price(b,h)then return a.F(d(-653),a.money(w.price(b,h)))end
end,run=function(c,b,j,h)local f,g=w.at(b,h)a.pay('hero',{b.id,f.cap>0 and'folk'or'biz'},w.price(b,h),'house')b.plots[h]=g|2<<16
w.touch(b)
return a.F(d(-654),a.T(f.name))end})aC('sell','own',{'0AF','0AF'},{sure=true,mins=120,week=true,to=660,
test=function(c,b,j,h)local f,g=w.at(b,h or 0)if not f or w.ownerOf(g)~=2 then return d(-656)end
if c.home and c.home.town==b.id and c.home.plot==h then return d(-657)end
end,run=function(c,b,j,h)local K=w.price(b,h)*4//5
a.pay({b.id,'biz'},'hero',K,'house')b.plots[h]=b.plots[h]&~(3<<16)w.touch(b)return a.F(d(-658),a.money(K))end})aC('move_in','home',{'0AJ','0AJ'},{mins=60,
test=function(c,b,j,h)local f,g
if h then f,g=w.at(b,h)end
if not(f and f.cap>0 and w.ownerOf(g)==2)then h=T.ownHome(b)end
if not h then return d(-660)end
if c.home and c.home.town==b.id and c.home.plot==h then return d(-629)end
if not w.isOpen(b,h)then return d(-661)end
end,run=function(c,b,j,h)local f,g
if h then f,g=w.at(b,h)end
if not(f and f.cap>0 and w.ownerOf(g)==2)then h=T.ownHome(b)end
T.sellFlat(c)c.home={town=b.id,plot=h,own=true}
return d(-662)end})aC('sleep_home','sleep',{'0AN','0AN'},{home=true,run=function()E.night('home');return d(-664)end})aC('sleep_inn','sleep',{'0AP','0AP'},{tag='bed',cost=20,run=function()E.night('inn');return d(-666)end})
aC('sleep_out','sleep',{'0AR','0AR'},{run=function()E.night('street');return d(-668)end})aC('go','road',{'0AT','0AT'},{
test=function(c,b,j,h)local br
for C,l in ipairs(J.roadsOf(b.id))do if l[1]==h.to or l[2]==h.to then br=l end end
if not br then return d(-670)end
local aF,c9,gI=J.leg(br,h.mode)if not aF then return d(-671)end
if a.st.min+aF>a.DAY then return d(-672)end
if c.cash<c9 then return a.F(d(-256),a.money(c9))end
gI=E.tire(gI,not h.mode.tag)
if c.energy<gI then return d(-673)end
end,run=function(c,b,j,h)local br
for C,l in ipairs(J.roadsOf(b.id))do if l[1]==h.to or l[2]==h.to then br=l end end
local aF,c9,gI=J.leg(br,h.mode)a.st.min=a.st.min+aF
if c9>0 then a.pay('hero',h.mode.tag and{b.id,'gov'}or{b.id,'folk'},c9,'fare')end
c.energy=c.energy-E.tire(gI,not h.mode.tag)E.fx({food=-aF//40})c.town=h.to
c.seen[h.to]=true
return a.F(d(-674),w.name(a.st.towns[h.to]),a.span(aF))
end})end
do
local a=Sim
local d,af,J,w,E,T=a.L,a.K,a.W,a.Town,a.Hero,a.A
local _={}a.People=_
local rC={{'0AZ','0AZ'},{'0Aa','0Aa'},{'0Ab','0Ab'},{'0Ac','0Ac'},{'0Ad','0Ad'},{'0Ae','0Ae'},{'0Af','0Af'},{'0Ag','0Ag'},{'0Ah','0Ah'},{'0Ai','0Ai'},{'0Aj','0Aj'},{'0Ak','0Ak'}}
local rN={{'0Al','0Al'},{'0Am','0Am'},{'0An','0An'},{'0Ao','0Ao'},{'0Ap','0Ap'},{'0Aq','0Aq'},{'0Ar','0Ar'},{'0As','0As'},{'0At','0At'},{'0Au','0Au'},{'0Av','0Av'},{'0Aw','0Aw'}}local no={{'0Ax','0Ax'},{'0Ay','0Ay'},{'0Az','0Az'},{'0A+','0A+'},{'0A-','0A-'},{'0B0','0B0'},
{'0B1','0B1'},{'0B2','0B2'},{'0B3','0B3'},{'0B4','0B4'},{'0B5','0B5'},{'0B6','0B6'},{'0B7','0B7'},{'0B8','0B8'},{'0B9','0B9'},{'0BA','0BA'}}function _.name(g)if g.name then return a.T(g.name)end return a.T((g.f and rN or rC)[g.n])..' '..a.T(no[g.s])end
function _.full(g)if g.name then return g.name end
local i,e=(g.f and rN or rC)[g.n],no[g.s]return{i[1]..' '..e[1],i[2]..' '..e[2]}end
function _.pairs(g)if g.name then return g.name,{'',''}end return(g.f and rN or rC)[g.n],no[g.s]end
function _.MAX()return 12 end
local nq={['Отец']='Отца',['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла'}function _.cases(k,d1)if not a.ru then return k,k end
if nq[k]then return nq[k],nq[k]end
local n=k:match('^(.*)а$')if n then
local C6=not(n:match('г$')or n:match('к$')or n:match('х$')or n:match('ж$')or n:match('ш$')or n:match('ч$')or n:match('щ$'))
return n..(C6 and'ы'or'и'),n..'у'end
n=k:match('^(.*)я$')if n then return n..'и',n..'ю'end
if d1 then return k,k end
n=k:match('^(.*)й$')or k:match('^(.*)ь$')if n then return n..'я',n..'я'end
return k..'а',k..'а'end
local function jq(b,l,ab)local R={}for j=1,#b.plots do
if w.isOpen(b,j)then
local f,g=w.at(b,j)if ab and f.cap>0 and w.numOf(g)>0 or not ab and f.jobs>0 then R[#R+1]=j end
end
end
return#R>0 and R[l%#R+1]or 0
end
function _.add(aw,n2)local c=a.st.hero
if#c.pp>=_.MAX()then
local dO
for k,p in ipairs(c.pp)do
if(n2 or p.rel<=aw.rel)and not(p.lt or p.kin or p.sibling or p.mate or(p.lent or 0)>0 or a.Memory and a.Memory.protected(p))and(not dO or p.rel<c.pp[dO].rel)then dO=k end
end
if dO then table.remove(c.pp,dO)elseif not(aw.lt or aw.name)then return end
end
c.pp[#c.pp+1]=aw
return aw
end
function _.chance(b,j,aW,n2)local c=a.st.hero
if a.rnd(100)>aW or not w.isOpen(b,j)then return end
local f,g=w.at(b,j)if f.cap>0 and w.numOf(g)==0 or f.cap==0 and w.staff(b,j)==0 and f.jobs==0 then return end
local l=a.rnd(100000)local aw={f=l%2==0,n=l//2%12+1,s=l//24%#no+1,age=17+l//400%45,town=b.id,rel=10,met=a.st.day,lent=0}
for C,p in ipairs(c.pp)do if p.n==aw.n and p.s==aw.s and p.f==aw.f then return end end
if f.cap>0 then aw.home,aw.work=j,jq(b,l,false)else aw.work,aw.home=(f.jobs>0 and w.staff(b,j)>0)and j or jq(b,l,false),jq(b,l,true)end
return _.add(aw,n2)
end
function _.about(g)local b=a.st.towns[g.town]local F={(g.kin==1 and d(-715)or g.kin==2 and d(-716)or'')..a.F(d(-717),g.age,w.name(b))}F[#F+1]=g.work>0 and a.F(d(-718),a.T(w.at(b,g.work).name))or d(-719)
F[#F+1]=g.home>0 and a.F(d(-720),a.T(w.at(b,g.home).name))or d(-721)if g.lent>0 then F[#F+1]=a.F(d(-722),a.money(g.lent))end
return table.concat(F,' ')end
function _.family(c,b)local l=a.hash(a.st.seed,b.id,77)local ab=jq(b,l,true)local mt=l//7%#no+1
c.fam=mt
c.pp[1]={f=true,n=l//3%12+1,s=mt,age=38+l%9,town=b.id,rel=80,met=a.st.day,lent=0,kin=1,home=ab,work=jq(b,l//11,false)}c.pp[2]={f=false,n=l//5%12+1,s=mt,age=41+l//13%9,town=b.id,rel=80,met=a.st.day,lent=0,kin=2,home=ab,work=jq(b,l//17,false)}
if ab>0 then c.home={town=b.id,plot=ab,kin=true}end
end
local function Ev(c)for C,g in ipairs(c.pp)do if g.kin then return end end
local ab=c.home
if not(ab and ab.kin)then return end
ab.kin=nil
local b=a.st.towns[ab.town]local f,g=w.at(b,ab.plot)
if f.cap<=8 and w.isOpen(b,ab.plot)then
ab.own=true
a.st.outside=a.st.outside+w.numOf(g)b.plots[ab.plot]=(g&~(255<<8))|2<<16
w.touch(b)a.news({'0BJ','0BJ'},b.id)else
ab.rent,ab.owe=true,0
a.news({'0BK','0BK'},b.id)end
end
function _.closed(b,j)for C,g in ipairs(a.st.hero.pp)do
if g.town==b.id then
if g.work==j then
g.work=0
a.news({'0BL','0BL'},0,_.pairs(g))
end
if g.home==j then g.home=jq(b,g.n+g.s,true)end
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
for k=#c.pp,1,-1 do
local g=c.pp[k]g.age=g.age+1
local b=q.towns[g.town]if g.age>62 and a.rnd(1000)<=(g.age-60)*(g.age-60)//4 then
a.news({'0BM','0BM'},0,_.pairs(g))
if a.Archive then
if g.kin==2 then a.Archive.keep(2,g)elseif not g.kin and not g.mate and g.rel>=60 and q.day-(g.met or q.day)>=336 then a.Archive.keep(5,g)end
end
table.remove(c.pp,k)Ev(c)elseif g.work==0 and g.age<60 and not g.kin then
local r,C,B=w.labour(b)if B>=r then g.work=jq(b,g.n*7+q.day,false)
else
local ar,eE
for z,p in ipairs(q.towns)do
local yE,C,yD=w.labour(p)if z~=g.town and yD-yE>(eE or 0)then ar,eE=z,yD-yE end
end
if ar then
a.news({'0BN','0BN'},0,w.pair(q.towns[ar]),_.pairs(g))
g.town=ar
g.work,g.home=jq(q.towns[ar],g.n,false),jq(q.towns[ar],g.s,true)end
end
end
end
end
local function bn(c,b,j,g)if not g or g.town~=b.id then return d(-728)end
end
T.CATS[#T.CATS+1]=nil
local aC=function(z,ah,b)b.id,b.cat,b.name=z,'people',ah
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,b.from or 0,b.to or a.DAY+1
T.list[#T.list+1]=b;T.by[z]=b
end
local function q9(g,v)if v>0 then
v=math.max(1,v+E.q(5))local c=a.st.hero
local cR=c.traits
if cR and((a.BodyParts.works(c,'ears')>=2 and not(c.things and c.things[16]))or(cR.foreign and c.shifts<156))then v=math.max(1,v*6//10)end
end
g.rel=a.clamp(g.rel+v,0,100);g.last=a.st.day end
aC('talk',{'0BP','0BP'},{mins=45,fx={mood=4},
test=function(c,b,j,g)local aj=bn(c,b,j,g)if aj then return aj end
if g.last==a.st.day then return d(-730)end
end,run=function(c,b,j,g)q9(g,4);return a.F(d(-731),_.name(g))end})
aC('treat',{'0BS','0BS'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=function(c,b,j,g)local aj=bn(c,b,j,g)if aj then return aj end
if g.last==a.st.day then return d(-730)end
end,run=function(c,b,j,g)q9(g,10);return a.F(d(-733),_.name(g))end})aC('stay',{'0BU','0BU'},{test=function(c,b,j,g)local aj=bn(c,b,j,g)if aj then return aj end
if g.home==0 or not w.isOpen(b,g.home)then return d(-735)end
if g.rel<40 then return d(-736)end
end,run=function(c,b,j,g)q9(g,-4);E.night('friend');return a.F(d(-737),_.name(g))end})aC('tip',{'0BY','0BY'},{mins=20,
test=function(c,b,j,g)local aj=bn(c,b,j,g)if aj then return aj end
if g.work==0 or not w.isOpen(b,g.work)then return d(-739)end
if g.rel<30 then return d(-736)end
end,run=function(c,b,j,g)local f=w.at(b,g.work)for C,y in ipairs(E.vacancies(b))do
if y.plot==g.work and not E.unfit(y.tier,b,y.plot)then
c.tried[E.vacancyKey(b,y)]=nil
return a.F(d(-740),a.T(f.name),a.Work.title(b,y.plot,y.tier))
end
end
return a.F(d(-741),a.T(f.name))end})aC('borrow',{'0Bc','0Bc'},{mins=20,test=function(c,b,j,g)local aj=bn(c,b,j,g)if aj then return aj end
if g.lent>0 then return d(-743)end
if g.rel<60 then return d(-744)end
if g.work==0 then return d(-745)end
end,run=function(c,b,j,g)a.pay({b.id,'folk'},'hero',200,'loan');g.lent,g.lentDay=200,a.st.day
return a.F(d(-746),_.name(g))end})aC('repay',{'0Bh','0Bh'},{mins=20,test=function(c,b,j,g)local aj=bn(c,b,j,g)if aj then return aj end
if g.lent==0 then return d(-748)end
if c.cash<g.lent then return d(-226)end
end,run=function(c,b,j,g)a.pay('hero',{b.id,'folk'},g.lent,'loan');g.lent=0;q9(g,5)if a.Memory then a.Memory.remember(g,'paid');a.Self.deed('honest')end
return d(-749)
end})end
do
local a=Sim
local d,T,E,w=a.L,a.A,a.Hero,a.Town
local ak={}a.Day=ak
local function fW(z,j,h)return(T.run(T.by[z],j,h))end
function ak.one()local q,c=a.st,a.st.hero
local b=E.town()if c.job and c.job.town==b.id and not c.ill and a.weekday()<=6 then fW('shift')end
if c.dead then return end
if c.stock<3 then fW('buy_food',a.Plan and a.Plan.market(b))end
if c.food<40 and c.stock==0 then if not fW('meal')then fW('snack')end end
if c.clean<30 then fW('wash')end
if c.dead then return end
if a.Plan and not c.ill then a.Plan.evening(c,b)end
if c.dead then return end
if not fW('sleep_home')then
local bJ=false
for C,g in ipairs(c.pp)do if not bJ and fW('stay',nil,g)then bJ=true end end
if not bJ and not fW('sleep_inn')then fW('sleep_out')end
end
end
end

end}
