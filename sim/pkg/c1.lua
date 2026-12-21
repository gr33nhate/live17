return{function()
do
Sim={ver='0.36.1',ru=true}local a=Sim
function a.clamp(y,i,e)if y<i then return i elseif y>e then return e end return y end
function a.memKB()local ac,y=pcall(function()return ctx.gc:count()end)if ac and type(y)=='number'then return math.floor(y/1024)end
return collectgarbage and math.floor(collectgarbage('count'))or 0
end
function a.collect()if not pcall(function()ctx.gc:collect()end)and collectgarbage then collectgarbage()end
end
local vw,lk,sA='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local pK={}for j=1,#vw do pK[vw:byte(j)]=j-1 end
local function qZ(n,j,k)local y=0
for f=j,j+k-1 do y=y*64+pK[n:byte(f)]end
return y
end
local function we(lB,k)local j=k//8*20+1
local df=qZ(lB,j,4)j=j+4
local dg=j+(k%8)*2
for f=j,dg-1,2 do df=df+pK[lB:byte(f)]*64+pK[lB:byte(f+1)]end
return df,df+qZ(lB,dg,2)end
local function pE(e)if e.rd then pcall(e.rd.close,e.rd)end
e.rd,e.block,e.buf=nil,nil,nil
end
local function v4(ah)local lB=ctx.package:read(ah..'idx.txt')if type(lB)~='string'then error('no index: '..ah,0)end
return{name=ah,idx=lB,cache={},n=0}end
local function Fe(hA,df)if hA:seek(df)==false then return end
return hA:read_line()end
local function m8(e,k)local nO=k//512
local df,dg=we(e.idx,k)if e.block~=nO then
pE(e)e.start=we(e.idx,nO*512)
e.file=e.name..nO..'.txt'local g=ctx.package
if g.open_text then
local ac,hA=pcall(g.open_text,g,e.file)if ac and hA then e.rd=hA end
end
e.block=nO
end
df,dg=df-e.start,dg-e.start
if e.rd then
local ac,ay=pcall(Fe,e.rd,df)if ac and type(ay)=='string'then
ay=ay:gsub('[\r\n]+$','')if#ay==dg-df-1 then return ay end
end
pE(e)a.collect()end
if not e.buf then
e.block=nil
local sl=ctx.package:read(e.file)if type(sl)~='string'or#sl<dg then error('cannot read '..e.file,0)end
e.buf,e.block=sl,nO
end
if e.buf:byte(dg)~=10 then
pE(e)error('bad record '..k..' in '..e.file,0)end
return e.buf:sub(df+1,dg-1)end
local function sc(k,ow)local e
if ow then
if not sA then sA=v4('decks')end
e=sA
else
local ah=a.ru and'ru'or'en'if not lk or lk.name~=ah then
if lk then pE(lk);lk=nil;a.collect()end
a.bankMode=ctx.package.open_text and'line'or'whole'lk=v4(ah)end
e=lk
end
local n=e.cache[k]if n then return n end
n=m8(e,k)if n:find('\1',1,true)then n=n:gsub('\1','\n')end
if ow then return n end
if e.n>=64 then e.cache,e.n={},0 end
e.cache[k],e.n=n,e.n+1
return n
end
local function qC(n,j)local o=n:sub(j,j)if o=='@'then
local dZ=n:sub(j+1,j+4)return{dZ,dZ},j+5
end
if o=='{'then
local c,k={},0
j=j+1
while true do
o=n:sub(j,j)if o=='}'then return c,j+1 end
if o=='='then
local f,y
f,j=qC(n,j+1)y,j=qC(n,j)c[f]=y
else
local y
y,j=qC(n,j)k=k+1;c[k]=y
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
local t7,fz,iO={},{},1
local ma={}ma.__index=ma
function ma:index(f)if self.raw then return self.raw[f]~=nil and f or nil end
if type(f)=='number'then return f end
if self.keys and type(f)=='string'and not f:find('[|:]')then
local C,dg=self.keys:find('|'..f..':',1,true)if dg then return qZ(self.keys,dg+1,2)end
end
end
function ma:get(f,Gt)if self.raw then return self.raw[f]end
local j=self:index(f)if not j or j<1 or j>self.total then return nil end
local I=self.base+j-1
local y=t7[I]if y then return y end
y=qC(sc(I,true),1)if Gt then return y end
if fz[iO]then t7[fz[iO]]=nil end
fz[iO],t7[I],iO=I,y,iO%20+1
return y
end
function a.data(aI,k,fd,e2)if type(aI)=='table'then return setmetatable({raw=aI,n=#aI},ma)end
return setmetatable({base=aI,n=k,total=fd,keys=e2},ma)end
local function B2(cz)return sc(qZ(cz,1,3))end
function a.L(i,e)local n
if a.ru then n=i or e else n=e or i end
if type(n)=='number'then return n<0 and sc(-n)or tostring(n)end
if type(n)=='string'and n:find('\11',1,true)then return(n:gsub('\11(...)',B2))end
return n
end
function a.T(g)if type(g)~='table'then return g end return a.L(g[1],g[2])end
function a.F(n,...)local i={...}return(n:gsub('{(%d)}',function(v)return tostring(i[tonumber(v)])end))end
function a.hash(i,e,o,v)local O=0xffffffff
local h=(i or 0)*0x27d4eb2d&O
h=((h~(h>>15))*0x2c1b3c6d+(e or 0))&O
h=((h~(h>>13))*0x297a2d39+(o or 0))&O
h=((h~(h>>16))*0x45d9f3b+(v or 0))&O
h=(h~(h>>15))*0x2c1b3c6d&O
h=(h~(h>>12))*0x297a2d39&O
h=h~(h>>15)return h&0x7fffffff
end
function a.risk(k)local bO=a.st and a.st.level
return bO==1 and k//2 or bO==3 and(k*5+3)//4 or k
end
function a.rnd(k)local q=a.st
local l=(q.rng%127773)*16807-(q.rng//127773)*2836
if l<=0 then l=l+2147483647 end
q.rng=l
return 1+l%k
end
a.DAY=960
local A8={{'001','001'},{'002','002'},{'003','003'},{'004','004'},{'005','005'},{'006','006'},
{'007','007'},{'008','008'},{'009','009'},{'00A','00A'},{'00B','00B'},{'00C','00C'}}local BJ={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}function a.year()return a.st.y0+a.st.day//336 end
function a.month()return a.st.day%336//28+1 end
function a.weekday()return a.st.day%7+1 end
function a.weekdayName()return a.T(BJ[a.weekday()])end
function a.week()return a.st.day%336//7+1 end
function a.winter()local A=a.month();return A==12 or A<=2 end
function a.dateText()
local q=a.st
return a.weekdayName()..' '..(q.day%28+1)..' '..a.T(A8[a.month()])..' '..a.year()end
function a.clock(L)L=L or a.st.min;return string.format('%d:%02d',6+L//60,L%60)end
function a.span(L)if L<60 then return L..a.L(' мин',' min')end
if L%60==0 then return L//60 ..a.L(' ч',' h')end
return L//60 ..a.L(' ч ',' h ')..L%60 ..a.L(' мин',' min')end
local function zf(y,h)if h==10000 or not y then return y end return y//10000*h+y%10000*h//10000 end
function a.px(y)return zf(y,a.st and a.st.px or 10000)end
function a.wx(y)return zf(y,a.st and a.st.wx or 10000)end
function a.money(o)local yi=o<0
if yi then o=-o end
local n=o>=1000000 and tostring(o//100)or string.format('%d.%02d',o//100,o%100)return(yi and'-$'or'$')..n
end
function a.news(bB,aN,...)local q=a.st
if not q then return end
if aN and aN~=0 and q.hero and aN~=q.hero.town then return end
local k=q.news
table.insert(k,1,{q.day,aN or 0,bB[1],bB[2],...})if#k>40 then k[#k]=nil end
end
function a.newsText(u)local i={}for f=5,#u do i[f-4]=a.T(u[f])end
return a.F(a.L(u[3],u[4]),table.unpack(i))
end
local p8={}function a.on(a0,a8)p8[a0]=p8[a0]or{};table.insert(p8[a0],a8)end
function a.fire(a0,...)local P=p8[a0];if P then for f=1,#P do P[f](...)end end end
function a.note(at)a.said=at end
function a.cap(n)local o=utf8.codepoint(n,1)local k=utf8.offset(n,2)or#n+1
if o>=0x430 and o<=0x44F or o>=97 and o<=122 then o=o-32 elseif o==0x451 then o=0x401 end
return utf8.char(o)..n:sub(k)end
function a.lower(n)local o=utf8.codepoint(n,1)local k=utf8.offset(n,2)or#n+1
if o>=0x410 and o<=0x42F or o>=65 and o<=90 then o=o+32 elseif o==0x401 then o=0x451 end
return utf8.char(o)..n:sub(k)end
function a.pay(a_,au,K,aL)if K==0 then return end
local q=a.st
local function bk(i,v)if i=='hero'then q.hero.cash=q.hero.cash+v
elseif i=='bank'then q.hero.bank=q.hero.bank+v
elseif i=='world'then
local r=q.world+v
if r>=1000000000 then r=r-1000000000;q.worldBig=q.worldBig+1
elseif r<0 then r=r+1000000000;q.worldBig=q.worldBig-1 end
q.world=r
else local c=q.towns[i[1]];c[i[2]]=c[i[2]]+v end
end
bk(a_,-K);bk(au,K)if a.Funds and(a_=='hero'or a_=='bank'or au=='hero'or au=='bank')then
a.Funds.record(q,a_,au,K,aL)
end
local e=q.book
local hb=aL..'_c'local o=(e[hb]or 0)+K
e[aL]=(e[aL]or 0)+o//100
e[hb]=o%100
end
end
do
local a=Sim
local af={list={},by={},tag={}}a.K=af
local sD={__index={cap=0,jobs=0,pop=0,per=0,max=1,from=0,tiers='1'}}local function M(z,ah,ej,c)c.id,c.name,c.cat=z,ah,ej
setmetatable(c,sD)local k=#af.list+1
if af.by[z]then error('duplicate id '..z)end
af.list[k],af.by[z]=c,k
for cL in(c.tags or''):gmatch('%S+')do
af.tag[cL]=af.tag[cL]or{}table.insert(af.tag[cL],k)end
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
local A2={hut={{{'00K','00K'},100},{{'018','018'},100},{{'019','019'},105},{{'01A','01A'},85},{{'01B','01B'},110}},house={{{'00L','00L'},100},{{'01C','01C'},125},{{'01D','01D'},110},
{{'01E','01E'},95}},rows={{{'01F','01F'},100},{{'01G','01G'},80},{{'01H','01H'},120},{{'01I','01I'},105}},tenement={{{'00N','00N'},100},{{'01J','01J'},115},
{{'01K','01K'},105},{{'01L','01L'},85}},block={{{'00O','00O'},100},{{'01M','01M'},115},{{'01N','01N'},95}},}for z,R in pairs(A2)do
local aI=af.list[af.by[z]]
aI.var={}for y,P in ipairs(R)do
aI.var[y]=setmetatable({name=P[1],pct=P[2],rent=aI.rent*P[2]//100,v=y},{__index=aI})end
end
end
do
local a=Sim
local d,a5=a.L,a.hash
local J={w=30,h=20,KM=5,TOWNS=24}local nG={{20,13,12},{26,17,18},{30,20,24}}function J.size(k)k=nG[k]and k or 3
J.w,J.h,J.TOWNS,J.n=nG[k][1],nG[k][2],nG[k][3],k
return k
end
function J.sizeOf(k)return nG[k]end
a.W=J
local kr={{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},{'01X','01X'},
{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},{'01h','01h'},
{'01i','01i'},{'01j','01j'},{'01k','01k'},{'01l','01l'}}J.NAMES=kr
function J.idx(h,m)return m*J.w+h+1 end
function J.xy(j)j=j-1;return j%J.w,j//J.w end
local AO={{1,0},{0,1},{-1,1},{-1,0},{-1,-1},{0,-1}}local nD={{1,0},{1,1},{0,1},{-1,0},{0,-1},{1,-1}}
function J.side(j,v)local h,m=J.xy(j)local D=(m%2==0 and AO or nD)[v]local ep,cK=h+D[1],m+D[2]if ep>=0 and ep<J.w and cK>=0 and cK<J.h then return cK*J.w+ep+1 end
end
function J.near(j)local F={}for v=1,6 do local B=J.side(j,v);if B then F[#F+1]=B end end
return F
end
function J.dist(i,e)local b4,ch=J.xy(i);local ba,a7=J.xy(e)local B_,Cb=b4-(ch-ch%2)//2,ba-(a7-a7%2)//2
local wO,wP=B_-Cb,ch-a7
return(math.abs(wO)+math.abs(wP)+math.abs(wO+wP))//2
end
local c3={s='w',l='w',p='p',a='p',f='f',h='h',H='h',m='h'}function J.raw(j)return a.st.land:sub(j,j)end
function J.land(j)return c3[a.st.land:sub(j,j)]end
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
D={}for z,c in ipairs(a.st.towns)do for C,o in ipairs(c.cells)do D[o]=z end end
J.own=D
end
return D[j]end
function J.around(c,M)local k,bH=0,{}for C,o in ipairs(c.cells)do
for v=1,6 do
local j=J.side(o,v)if j then
if not bH[j]and J.land(j)==M and not J.owner(j)then bH[j]=true;k=k+1 end
if M=='w'and J.river(o,j)then k=k+1 end
end
end
end
return k
end
local function eS(cf,lW,h,m,k)local kL,kM=h//k,m//k
local an,hY=h%k,m%k
local function y(i,e)return a5(cf,lW,i,e)%256 end
local av=y(kL,kM)*(k-an)+y(kL+1,kM)*an
local Ca=y(kL,kM+1)*(k-an)+y(kL+1,kM+1)*an
return(av*(k-hY)+Ca*hY)//(k*k)end
local function D4(q)local cf,k=q.seed,J.w*J.h
local jj,F={},{}local un,gZ={},{}for f=1,4 do un[f]=a5(cf,31,f)%3==0 and 1 or 0 end
un[a5(cf,32)%4+1]=2
for j=1,k do
local h,m=J.xy(j)local y=(eS(cf,1,h,m,4)*2+eS(cf,5,h,m,2))//3+14
gZ[1],gZ[2],gZ[3],gZ[4]=h,J.w-1-h,m,J.h-1-m
for f=1,4 do if gZ[f]<3 then y=y-un[f]*(3-gZ[f])*26 end end
jj[j]=y
end
local gK,m6={},{}for j=1,k do
local h,m=J.xy(j)if jj[j]<92 and(h==0 or m==0 or h==J.w-1 or m==J.h-1)then gK[j]=true;m6[#m6+1]=j end
end
local ad=1
while m6[ad]do
for v=1,6 do local B=J.side(m6[ad],v);if B and not gK[B]and jj[B]<92 then gK[B]=true;m6[#m6+1]=B end end
ad=ad+1
end
for j=1,k do
local h,m=J.xy(j)local y,km=jj[j],eS(cf,2,h,m,3)F[j]=gK[j]and's'or y<80 and'l'or y>196 and'm'or y>168 and(km>130 and'H'or'h')or km>136 and'f'or'p'
end
local br,ar,dS={},0,0
for j=1,k do
if not br[j]and F[j]~='s'and F[j]~='l'then
local p,f={j},1
br[j]=j
while p[f]do
for v=1,6 do local B=J.side(p[f],v);if B and not br[B]and F[B]~='s'and F[B]~='l'then br[B]=j;p[#p+1]=B end end
f=f+1
end
if#p>dS then ar,dS=j,#p end
end
end
q.land=table.concat(F)return jj,br,ar
end
local function tc(bb,bp)if bp%3~=0 then return end
local m=bp//3
local o2=bb-m%2
if m<0 or m>=J.h or o2%2~=0 then return end
local h=o2//2
if h<0 or h>=J.w then return end
return m*J.w+h+1
end
local function wC(es,hM,e1,bV)
local v=hM%3==1 and 1 or-1
e1[1],e1[2],e1[3]=tc(es,hM+2*v)or 0,tc(es-1,hM-v)or 0,tc(es+1,hM-v)or 0
if bV then bV[1],bV[2],bV[3],bV[4],bV[5],bV[6]=es,hM-2*v,es-1,hM+v,es+1,hM+v end
end
local function D7(q,jj)local cf,dX=q.seed,q.land
local function nv(j)local o=dX:sub(j,j);return o=='s'or o=='l'end
local ji={}for j=1,J.w*J.h do
local o=dX:sub(j,j)if o=='m'or o=='h'or o=='H'then ji[#ji+1]={j,a5(cf,41,j)%1000-(o=='m'and 400 or 0)}end
end
table.sort(ji,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local uf,gL,uM={},{},{}
local e1,bV,xn={},{},{}local hx=0
for C,Dr in ipairs(ji)do
if hx>=6 then break end
local h,m=J.xy(Dr[1])local es,hM=2*h+m%2,3*m-2
local bH,hV,ac={},{},false
for C=1,70 do
local I=(es+8)*256+hM+8
bH[I]=true
wC(es,hM,e1,bV)if uM[I]and#hV>0 then ac=true;break end
local bM=false
for f=1,3 do if e1[f]>0 and nv(e1[f])then bM=true end end
if bM then ac=#hV>0;break end
local ba,a7,jV,nM
for f=1,5,2 do
local ep,cK=bV[f],bV[f+1]if not bH[(ep+8)*256+cK+8]then
wC(ep,cK,xn)local K,e_,i,e=0,0,nil,nil
for p=1,3 do
local j=xn[p]
K=K+(j>0 and jj[j]or 300);e_=e_+1
if j>0 and(j==e1[1]or j==e1[2]or j==e1[3])then if i then e=j else i=j end end
end
if i and e then
local y=K*4//e_+a5(cf,43,ep,cK)%40
if not jV or y<jV then ba,a7,jV,nM=ep,cK,y,J.ekey(i,e)end
end
end
end
if not ba then break end
hV[#hV+1]=nM;hV[#hV+1]=I
es,hM=ba,a7
end
if ac and#hV>=8 then
hx=hx+1
for f=1,#hV,2 do
if not gL[hV[f]]then gL[hV[f]]=true;uf[#uf+1]=hV[f]end
uM[hV[f+1]]=true
end
uM[(es+8)*256+hM+8]=true
end
end
q.riv=uf
J.riv=nil
end
local Bi={4,3,3,3,2,2,2,2,2,2,2,2}
local function q_(q,br,tB)local R,dh,dp={},0,0
for j=1,J.w*J.h do
if br[j]==tB and J.free(j)then
local h,m=J.xy(j)local gZ=(h==0 or m==0 or h==J.w-1 or m==J.h-1)and 1000000000 or 0
R[#R+1]={j,a5(q.seed,7,j)%1000000+gZ}dh,dp=dh+h,dp+m
end
end
table.sort(R,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local de=J.idx(dh//#R,dp//#R)local ar,cS=R[1][1],9999
for C,u in ipairs(R)do
local v=J.dist(u[1],de)*4+u[2]%4
if v<cS and u[2]<1000000000 then ar,cS=u[1],v end
end
local bZ={ar}for fu=6,2,-1 do
for C,u in ipairs(R)do
if#bZ>=J.TOWNS then break end
local ac=u[2]<1000000000 or fu==2
for C,t in ipairs(bZ)do if J.dist(t,u[1])<fu then ac=false;break end end
if ac then bZ[#bZ+1]=u[1]end
end
end
return bZ
end
local rV={p=3,a=3,f=4,h=6,H=7,m=15}
local function zA(q,a_,au,kQ)local dX=q.land
local al,ee,pv,av={[a_]=0},au and{}or nil,{[0]={a_}},0
local zE
if au then
local function ad(j)local h,m=J.xy(j);return h+m%2*0.5,m*0.866 end
local b4,ch=ad(a_);local ba,a7=ad(au)local dY=((ba-b4)^2+(a7-ch)^2)^0.5
zE=function(j)local h,m=ad(j);local v=math.abs((ba-b4)*(ch-m)-(b4-h)*(a7-ch))/dY;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=av do
local e=pv[o]if e then
pv[o]=nil
for k=1,#e do
local j=e[k]if al[j]==o then
if j==au then av=-1;break end
for v=1,6 do
local B=J.side(j,v)local r=B and rV[dX:sub(B,B)]if r then
if kQ then
if kQ[J.ekey(j,B)]then r=1 else r=r+zE(B)+a5(q.seed,51,j+B)%2+(J.river(j,B)and 3 or 0)end
end
local y=o+r
if not al[B]or y<al[B]then
al[B]=y;if ee then ee[B]=j end
local p=pv[y];if not p then p={};pv[y]=p end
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
return al,ee
end
local function D8(q,bx)local G,hC,ck=q.towns,{},{}local function da(i,e)if i>e then i,e=e,i end
local I=i*100+e
if ck[I]then return end
ck[I]=true
hC[#hC+1]={i,e,bx[i][e],0,{}}end
for i=1,#G do
local c6,he
for e=1,#G do
if e~=i then
if not c6 or bx[i][e]<bx[i][c6]then he,c6=c6,e
elseif not he or bx[i][e]<bx[i][he]then he=e end
end
end
da(i,c6);da(i,he)end
local lx={}
local function k1(i)while lx[i]~=i do i=lx[i]end return i end
for i=1,#G do lx[i]=i end
for C,l in ipairs(hC)do lx[k1(l[1])]=k1(l[2])end
while true do
local pl,sd,cS
for i=1,#G do
for e=i+1,#G do
if k1(i)~=k1(e)then
local v=bx[i][e]if not cS or v<cS then pl,sd,cS=i,e,v end
end
end
end
if not pl then break end
da(pl,sd);lx[k1(pl)]=k1(sd)end
table.sort(hC,function(g,p)if g[3]~=p[3]then return g[3]<p[3]end if g[1]~=p[1]then return g[1]<p[1]end return g[2]<p[2]end)q.roads=hC
end
local function DQ(q,l,kQ)local a_,au=q.towns[l[1]].cells[1],q.towns[l[2]].cells[1]
local C,ee=zA(q,a_,au,kQ)local ae,ad={},au
while ad do table.insert(ae,1,ad);ad=ee[ad]end
if ae[1]~=a_ then ae={a_,au}end
for f=1,#ae-1 do kQ[J.ekey(ae[f],ae[f+1])]=true end
l[5]=ae
l[3]=(#ae-1)*J.KM
end
local function D6(q)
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
}function J.leg(bs,bO)local G=a.st.towns
if bO.from and a.year()<bO.from then return end
if bO.rail and bs[4]~=1 then return end
if bO.tag and not(a.Town.has(G[bs[1]],bO.tag)and a.Town.has(G[bs[2]],bO.tag))then return end
local bS=bs[3]local c7=bO.rail and a.Trade and a.Trade.pass(bs[1],bs[2])
return bS*bO.per+bO.add,c7 and 0 or bS*bO.fare,bS*bO.tire//10
end
function J.roadsOf(z)local t=J.graph
if not t then
t={}for C,l in ipairs(a.st.roads)do
t[l[1]]=t[l[1]]or{};t[l[2]]=t[l[2]]or{}table.insert(t[l[1]],l);table.insert(t[l[2]],l)end
J.graph=t
end
return t[z]or{}end
function J.route(a_,au,j7)local G=a.st.towns
local ar,ee,bM={[a_]=0},{},{}while true do
local ad
for z,v in pairs(ar)do if not bM[z]and(not ad or v<ar[ad]or v==ar[ad]and z<ad)then ad=z end end
if not ad or ad==au then break end
bM[ad]=true
for C,l in ipairs(J.roadsOf(ad))do
local bV=l[1]==ad and l[2]or l[1]local A
for C,bO in ipairs(J.MODES)do
if not j7 or bO.id==j7 then
local aG=J.leg(l,bO)if aG and(not A or aG<A)then A=aG end
end
end
if A and(not ar[bV]or ar[ad]+A<ar[bV])then ar[bV]=ar[ad]+A;ee[bV]={ad,l}end
end
end
if not ar[au]then return end
local fV,ad={},au
while ad~=a_ do table.insert(fV,1,ee[ad][2]);ad=ee[ad][1]end
return{mins=ar[au],legs=fV,first=#fV>0 and(fV[1][1]==a_ and fV[1][2]or fV[1][1])or au}end
local y0,y_,c_
function J.reach(a_)
if y0==a_ and y_==a.st.day and c_ then return c_ end
local ar,bM={[a_]=0},{}while true do
local ad
for z,v in pairs(ar)do if not bM[z]and(not ad or v<ar[ad]or v==ar[ad]and z<ad)then ad=z end end
if not ad then break end
bM[ad]=true
for C,l in ipairs(J.roadsOf(ad))do
local bV=l[1]==ad and l[2]or l[1]local A
for C,bO in ipairs(J.MODES)do
local aG=J.leg(l,bO)if aG and(not A or aG<A)then A=aG end
end
if A and(not ar[bV]or ar[ad]+A<ar[bV])then ar[bV]=ar[ad]+A end
end
end
y0,y_,c_=a_,a.st.day,ar
return ar
end
function J.nearest(a_,cL)local lt=J.reach(a_)local i6
for z,c in ipairs(a.st.towns)do
if z~=a_ and lt[z]and a.Town.has(c,cL)and(not i6 or lt[z]<lt[i6])then i6=z end
end
if i6 then return i6,{mins=lt[i6]}end
end
J.NATIONS={{'01q','01q'},{'01S','01S'},{'01r','01r'},{'01s','01s'},{'01t','01t'},{'01u','01u'}}
local function D5(q,bx,k)local hQ={1}while#hQ<k do
local ar,fZ
for z,c in ipairs(q.towns)do
local cO=1000000
for C,o in ipairs(hQ)do if bx[o][z]<cO then cO=bx[o][z]end end
if c.rank>=2 and cO<100000 and cO>(fZ or 0)then ar,fZ=z,cO end
end
if not ar then break end
hQ[#hQ+1]=ar
end
for z,c in ipairs(q.towns)do
local a9,cO=1,1000000
for f,o in ipairs(hQ)do if bx[o][z]<cO then a9,cO=f,bx[o][z]end end
c.nat=a9
end
for f,o in ipairs(hQ)do q.towns[o].cap=true;q.towns[o].nat=f end
local F={}
for j=1,#q.land do
local o=q.land:sub(j,j)local a9=0
if o~='s'then
local cO=1000
for C,c in ipairs(q.towns)do local v=J.dist(j,c.cells[1]);if v<cO then cO,a9=v,c.nat end end
end
F[j]=tostring(a9)end
q.nat,q.nn=table.concat(F),#hQ
end
function J.nat(j)local A=a.st.nat;return A and(A:byte(j)-48)or 1 end
function J.natOf(c)return c.nat or 1 end
function J.natName(f)return a.T(J.NATIONS[(f+a.st.seed)%#J.NATIONS+1])end
function J.make(cf,cX,oq)local q={v=3,sz=J.n or 3,seed=cf,y0=cX,day=0,min=0,rng=cf%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
a.st,J.own,J.graph,J.riv,J.nets,c_=q,nil,nil,nil,nil,nil
local cb,z,kQ,bs,bx=0,0,{},0,{}return function()if cb==0 then
local jj,br,tB=D4(q)D7(q,jj)jj=nil
a.collect()local ad=q_(q,br,tB)local dX={}for j=1,#q.land do dX[j]=q.land:sub(j,j)end
for k,du in ipairs(ad)do
q.towns[k]={id=k,n=(a5(cf,3)+k-1)%#kr+1,rank=Bi[k]or 1,cells={du},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for f=1,36 do q.towns[k].plots[f]=0 end
for v=1,6 do local B=J.side(du,v);if B and dX[B]=='p'and a5(cf,9,B)%3>0 then dX[B]='a'end end
end
q.land=table.concat(dX)cb=1
elseif cb==1 then
for C=1,4 do
z=z+1
local c=q.towns[z]if not c then z=0;D5(q,bx,a.clamp(oq or 3,1,6));D8(q,bx);bx=nil;cb=2;break end
local al=zA(q,c.cells[1])bx[z]={}for k,p in ipairs(q.towns)do bx[z][k]=al[p.cells[1]]or 100000 end
end
elseif cb==2 then
for C=1,8 do
bs=bs+1
if q.roads[bs]then DQ(q,q.roads[bs],kQ)else D6(q);kQ=nil;cb=3;break end
end
else
z=z+1
if z>#q.towns then return 0 end
a.Town.found(q.towns[z])if z==#q.towns then
for C,c in ipairs(q.towns)do a.Town.week(c,true)end
q.book={}return 0
end
end
return cb<3 and#q.towns+2 or#q.towns-z
end
end
end
do
local a=Sim
local d,a5,af,J=a.L,a.hash,a.K,a.W
local w={cache={}}a.Town=w
local gs,rv,ks=0,1,2
local function DM(g)return g&63 end
local function im(g)return g>>6&3 end
local function h8(g)return g>>8&255 end
local function iA(g)return g>>18&15 end
local function qW(g,o)return g&~(15<<18)|o<<18 end
local function bn(M,cb,g8,ia,a2)return M|cb<<6|g8<<8|(ia or 0)<<16|(a2 or 10)<<18 end
w.kindOf,w.stageOf,w.numOf,w.condOf,w.setCond=DM,im,h8,iA,qW
function w.ownerOf(g)return g>>16&3 end
function w.wardOf(j)return(j-1)//36+1 end
function w.wardAt(c,du)for v,o in ipairs(c.cells)do if du==o then return v end end
end
function w.name(c)return a.T(J.NAMES[c.n])end
function w.pair(c)return J.NAMES[c.n]end
function w.touch(c)w.cache[c.id]=nil end
function w.scan(c)local o=w.cache[c.id]if o then return o end
o={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},up={}}local R,k,cp=af.list,o.n,o.up
for j=1,#c.plots do
local g=c.plots[j]local M=g&63
if M==0 then o.free=o.free+1
else
local cb=g>>6&3
if cb==rv then cp[M]=(cp[M]or 0)+1
elseif cb==ks then if g>>18&15==0 then o.ruins=o.ruins+1 else o.shut=o.shut+1 end end
if cb==gs then
local f=R[M]k[M]=(k[M]or 0)+1
if f.cap>0 then o.cap=o.cap+f.cap;o.res=o.res+(g>>8&255)else
o.jobs=o.jobs+f.jobs
if f.pub then o.pub=o.pub+f.jobs;o.halls=o.halls+1 else o.shops=o.shops+1 end
if f.cat=='prod'then o.prod=o.prod+f.jobs elseif f.cat=='trade'or f.cat=='fun'then o.trade=o.trade+f.jobs end
end
end
end
end
w.cache[c.id]=o
return o
end
function w.pop(c)return w.scan(c).res end
function w.count(c,z)return w.scan(c).n[af.by[z]]or 0 end
function w.has(c,cL)local k=w.scan(c).n
for C,M in ipairs(af.tag[cL]or{})do if k[M]then return true end end
return false
end
function w.find(c,cL)local F,dC={},{}for C,M in ipairs(af.tag[cL]or{})do dC[M]=true end
for j=1,#c.plots do
local g=c.plots[j]if dC[g&63]and g>>6&3==gs then F[#F+1]=j end
end
return F
end
function w.at(c,j)local g=c.plots[j]or 0
local f=af.list[g&63]if f and f.var then f=f.var[a.hash(a.st.seed,c.id*43+j,841)%1000%#f.var+1]end
return f,g
end
function w.isOpen(c,j)local g=c.plots[j];return g and g&63>0 and g>>6&3==gs end
function w.rail(c)for C,l in ipairs(J.roadsOf(c.id))do if l[4]==1 then return true end end
return false
end
function w.class(c)local g=w.pop(c)if c.id==1 then return d(-121)end
return g<150 and d(-122)or g<1500 and d(-123)or d(-124)end
function w.labour(c)local o=w.scan(c)local r=o.res*2//5
return r,r<o.jobs and r or o.jobs,o.jobs
end
function w.staff(c,j)local f=w.at(c,j)local C,u,B=w.labour(c)return B>0 and f.jobs*u//B or 0
end
function w.roomAt(c,j)if not w.isOpen(c,j)then return false end
local f,g=w.at(c,j)if f.cap==0 or w.ownerOf(g)==2 then return false end
if h8(g)<f.cap then return true end
return a5(a.st.seed,a.st.day//7,c.id*1000+j,41)%100<f.cap
end
function w.wage(c,aI)local r,C,B=w.labour(c)return aI*(B>r and 110 or r-B>r//10 and 90 or 100)//100
end
function w.rent(c,f,j)local o=w.scan(c)local eI=o.cap-o.res
local a2=j and iA(c.plots[j])or 8
return a.px(f.rent*(eI<o.cap//20 and 130 or eI>o.cap//4 and 85 or 100)//100*(60+a2*5)//100)end
function w.rentAt(c,j)return w.rent(c,w.at(c,j),j)end
function w.rooms(c,ab)local ar,qk={}for j=1,#c.plots do
if w.roomAt(c,j)and not(ab and ab.town==c.id and ab.plot==j)then
local z=w.at(c,j).id
local cP=w.rentAt(c,j)if not ar[z]or cP<w.rentAt(c,ar[z])then ar[z]=j end
if not qk or cP<qk then qk=cP end
end
end
return ar,qk
end
function w.land(c)return a.px(4000+w.scan(c).res*2)end
function w.spot(c,j)return 100 end
function w.price(c,j)local f,g=w.at(c,j)if not f then return w.land(c)end
local a2=iA(g)if a2==0 then return w.land(c)*4//5 end
local y=af.cost(f)*(30+a2*7)//100
if im(g)==ks then y=y*3//5 end
return y+w.land(c)end
function w.fix(c,j)return af.cost((w.at(c,j)))//25 end
function w.cost(c,f)return af.cost(f)end
function w.yield(c,j)local f,g=w.at(c,j)if not f or im(g)~=gs or iA(g)<3 then return 0 end
local fJ=a.px(af.cost(f))//500
if f.cap>0 then return fJ*h8(g)//f.cap end
local C,u,B=w.labour(c)return B>0 and fJ*u//B or 0
end
local function g1(c)if#c.cells>=4 then return false end
local ar,se
for C,o in ipairs(c.cells)do
for C,j in ipairs(J.near(o))do
if J.free(j)and not J.owner(j)then
local c7=true
for C,B in ipairs(J.near(j))do local D=J.owner(B);if D and D~=c.id then c7=false end end
local b=a5(a.st.seed,c.id,j)%1000
if c7 and(not se or b<se)then ar,se=j,b end
end
end
end
if not ar then return false end
if not c.rank and#c.cells>=2 and not c.wardBase then c.wardBase=#c.cells end
c.cells[#c.cells+1]=ar
for C=1,36 do c.plots[#c.plots+1]=0 end
J.own=nil;w.touch(c)return true
end
local function bE(c,f)local dC=(f.cat=='prod')and 2 or(f.cat=='home')and 1 or 0
for C=1,2 do
local ar,iz
for j=1,#c.plots do
local g=c.plots[j]local nc=g~=0 and iA(g)==0 and w.ownerOf(g)~=2
if g==0 or nc then
local B=(j-1)%36
local v=math.abs(2*(B//6)-5)+math.abs(2*(B%6)-5)+(j-1)//36*6
local n=(dC==0 and v or dC==2 and-v or math.abs(v-7))*4+a5(c.id,j,5)%7+(nc and 60 or 0)if not iz or n<iz then ar,iz=j,n end
end
end
if ar then return ar end
if not g1(c)then return end
end
end
local function D9(c)local b=a.st.hero
local ar
for j=#c.plots,1,-1 do
local g=c.plots[j]local f=af.list[g&63]if f and f.cap>0 and im(g)==gs and w.ownerOf(g)==0 and not(b and b.home and b.home.town==c.id and b.home.plot==j)and(not ar or g&63<c.plots[ar]&63)then ar=j end
end
if not ar then return end
a.st.outside=a.st.outside+h8(c.plots[ar])c.plots[ar]=0
w.touch(c)if a.People and b then a.People.closed(c,ar)end
return ar
end
function w.build(c,M,by,ia,ad)local f=af.list[M]local j=ad or bE(c,f)or f.cat~='home'and ia~=2 and D9(c)
if not j then return end
c.plots[j]=by and bn(M,gs,0,ia or(f.pub and 1 or 0),4+a5(a.st.seed,c.id,j,61)%7)or bn(M,rv,af.weeks(f),ia or(f.pub and 1 or 0))w.touch(c)return j
end
function w.close(c,j,aL)local f,g=w.at(c,j)if f.cap>0 and h8(g)>0 then a.st.outside=a.st.outside+h8(g)end
c.plots[j]=bn(g&63,ks,0,w.ownerOf(g),iA(g))w.touch(c)if a.Hero and a.st.hero then a.Hero.closed(c,j,aL)end
end
function w.settle(c,k)local bi=k
for j=1,#c.plots do
if bi==0 then break end
local g=c.plots[j]local f=af.list[g&63]if f and f.cap>0 and im(g)==gs and(w.ownerOf(g)~=2 or f.cap>8)then
local aa=f.cap-h8(g)if aa>bi then aa=bi end
if aa>0 then c.plots[j]=g+(aa<<8);bi=bi-aa end
end
end
a.st.outside=a.st.outside-(k-bi)w.touch(c)return k-bi
end
function w.leave(c,k)local bi=k
for j=#c.plots,1,-1 do
if bi==0 then break end
local g=c.plots[j]
local f=af.list[g&63]if f and f.cap>0 and im(g)==gs then
local F=h8(g)if F>bi then F=bi end
if F>0 then c.plots[j]=g-(F<<8);bi=bi-F end
end
end
a.st.outside=a.st.outside+(k-bi)w.touch(c)end
local function kl(c,f,bF)if f.id=='clinic'and c.projects and(c.projects.clinic or c.projects.gift)then bF=math.max(bF,f.pop)end
if f.cat=='home'or f.cat=='prod'then return nil end
if f.from>a.year()or bF<f.pop then return 0 end
if f.need=='rail'and not w.rail(c)then return 0 end
if f.need=='water'and J.around(c,'w')==0 then return 0 end
local k=1+(f.per>0 and(bF-f.pop)//f.per or 0)return k>f.max and f.max or k
end
local function Dx(c,bF)local av=bF<150 and 1 or bF<600 and 2 or bF<2000 and 3 or 4
if bF>=2500 and a.year()>=af.list[af.by.block].from then av=5 end
local l=a5(a.st.seed,c.id,w.scan(c).cap,33)%10
local M=l<5 and av or l<8 and av-1 or av-2
return M<1 and 1 or M,av
end
local function y2(c,M)for dQ=1,M-1 do
for j=#c.plots,1,-1 do
local g=c.plots[j]if g&63==dQ and im(g)==gs and w.ownerOf(g)==0 then
c.plots[j]=qW(g-dQ+M,a.st.hero and 10 or 4+a5(a.st.seed,c.id,j,61)%7)w.touch(c)return true
end
end
end
end
local function zx(c,M,ab)local b=a.st.hero
for j=#c.plots,1,-1 do
local g=c.plots[j]if g&63==M and im(g)==gs and w.ownerOf(g)~=2 and(not ab or h8(g)==0)and not(b and b.town==c.id and b.home and b.home.plot==j)then return j end
end
end
local function ap(c,o,u)
local z,aA=c.id,a.pay
local gA,eE,e0={z,'folk'},{z,'biz'},{z,'gov'}if o.jobs==0 then return end
local a1=a.Towns
local yQ,yP,uz=o.pub*u//o.jobs,o.prod*u//o.jobs,o.trade*u//o.jobs
local eO=u*500
if eO>c.folk then eO=c.folk>0 and c.folk or 0 end
local C1=(o.n[af.by.farm]or 0)*af.list[af.by.farm].jobs+(o.n[af.by.fishery]or 0)*af.list[af.by.fishery].jobs
local n5=C1*u//o.jobs*1500
local lu=o.res*80
if lu>eO*2//5 then lu=eO*2//5 end
if n5>lu then n5=lu end
aA(gA,eE,n5,'food')
local c_=a1 and a1.market(c)or 100
aA('world',eE,(yP*1500-n5)*c_//100,'export')aA(eE,gA,(u-yQ)*620,'wages')aA(e0,gA,yQ*620,'wages')local wG=a1 and a1.tax(c)or 10
aA(gA,e0,u*620*wG//100,'tax')aA(eE,e0,(yP*400+uz*200)*wG//100,'tax')
local fA=a1 and a1.stateAcc and a1.stateAcc(c)if fA then aA(gA,fA,u*620*a1.ntax(c)//100,'state')end
eO=eO-n5
local bo=eO*13//20
if bo>uz*2000 then bo=uz*2000 end
bo=bo*(a1 and a1.trade and a1.trade(c)or 100)//100
aA(gA,eE,bo,'trade')
aA(gA,'world',eO-bo,'import')aA(e0,'world',o.halls*200,'upkeep')aA(eE,'world',o.shops*150,'upkeep')if c.gov<0 then
if fA and a1.canLend(c,-c.gov)then aA(fA,e0,-c.gov,'subsidy')else aA('world',e0,-c.gov,'subsidy')end
end
if c.biz<0 then aA('world',eE,-c.biz,'credit');c.red=(c.red or 0)+1 end
local av=o.res*2500+100000
if c.gov>av then aA(e0,fA or'world',c.gov-av,'remit')end
av=o.jobs*3000+50000
if c.biz>av then aA(eE,'world',c.biz-av,'dividend')end
av=o.res*1500+10000
if c.folk>av then aA(gA,'world',c.folk-av,'savings')end
end
local function uc(c,M)
for j=1,#c.plots do
local g=c.plots[j]if g&63==M and im(g)==ks and iA(g)>=2 and w.ownerOf(g)~=2 then
c.plots[j]=bn(M,gs,0,w.ownerOf(g),iA(g)+1)w.touch(c)return j
end
end
end
local function vS(c,o,dF,eI)local M,av=Dx(c,o.res+eI)
if not dF then
for dQ=av,1,-1 do if uc(c,dQ)then return af.list[dQ].cap end end
if(o.up[M]or 0)>0 then return end
end
local al=w.cost(c,af.list[M])*3//5
if not dF and c.folk<al then return end
local az,aa=o.cap,0
local lZ=o.free<=#c.plots//10 and#c.cells>=(c.id==1 and 4 or 2)
if lZ and y2(c,av)then aa=w.scan(c).cap-az
elseif not w.build(c,M,dF)then
if not y2(c,av)then return end
aa=w.scan(c).cap-az
elseif dF then aa=af.list[M].cap end
if not dF then a.pay({c.id,'folk'},'world',al,'build')end
return aa
end
function w.week(c,dF)local hq=false
local DV=w.scan(c).res>0 and not(a.Towns and a.Towns.gone(c))for j=1,#c.plots do
local g=c.plots[j]local cb=g>>6&3
local aQ=a.st.self
if cb==rv and not(aQ and aQ.t==c.id and aQ.i==j and w.ownerOf(g)==2)then
local bi=h8(g)-1
if bi<=0 then
c.plots[j]=bn(g&63,gs,0,w.ownerOf(g),10);hq=true
if w.ownerOf(g)==2 then a.news({'01z','01z'},c.id)elseif not dF then a.news({'01+','01+'},c.id,w.pair(c),af.list[g&63].name)end
else c.plots[j]=g-256 end
w.touch(c)elseif cb==ks and g&63>0 then
local k,a2,aQ=h8(g)+1,iA(g),w.ownerOf(g)if a2>0 and k>=12 then
c.plots[j]=bn(g&63,ks,0,aQ,a2-1);w.touch(c)elseif a2==0 and k>=250 then
if aQ~=2 and DV then c.plots[j]=0;w.touch(c)end
else c.plots[j]=g+256 end
end
end
local o=w.scan(c)local r,u,B=w.labour(c)c.emp=u
if not dF then ap(c,o,u)end
if r>B then
local iD=r-B-(dF and 0 or r//20)if iD>0 then w.leave(c,dF and iD*5//2 or iD*5//8+1);hq=true end
elseif B>r then
local bK=(B-r)*5//2+1
local eI=o.cap-o.res-(o.cap//12+2)local uC=0
while eI<bK and uC<(dF and 40 or 1)do
uC=uC+1
local aa=vS(c,o,dF,eI)if not aa then break end
eI=eI+aa
o=w.scan(c)hq=true
end
local kE=bK<eI and bK or eI
if kE<0 then kE=0 end
kE=kE*(w.pull and w.pull(c)or 100)//100
if not dF and kE>o.res//40+3 then kE=o.res//40+3 end
if kE>0 and w.settle(c,kE)>0 then hq=true end
end
o=w.scan(c)if o.cap-o.res<o.cap//12+2 and vS(c,o,dF,o.cap-o.res)then hq=true end
o=w.scan(c)
if not dF and o.cap-o.res>o.cap//4 and(a.st.day//7+c.id)%4==0 then
for M=1,5 do
local j=(o.n[M]or 0)>0 and zx(c,M,true)if j and o.cap-o.res-af.list[M].cap>o.cap//5 then w.close(c,j,'empty');hq=true;break end
end
end
if not dF and o.res>0 and not w.has(c,'food')and(o.n[af.by.farm]or 0)+(o.up[af.by.farm]or 0)==0 then
if uc(c,af.by.farm)or w.build(c,af.by.farm)then hq=true end
end
local a_,au=1,#af.list
if not dF then c.turn=c.turn%#af.list+1;a_,au=c.turn,c.turn end
for M=a_,au do
local f=af.list[M]local dC=kl(c,f,o.res)if dC then
local cr=o.n[M]or 0
local fF=cr+(o.up[M]or 0)if dC>fF then
local al=w.cost(c,f)local aw=f.pub and'gov'or'biz'if dF then
if w.build(c,M,true)then hq=true end
elseif uc(c,M)then
a.pay({c.id,aw},'world',c[aw]>al//4 and al//4 or 0,'repair');hq=true
elseif f.pub and c.gov>=al//2 then
if w.build(c,M)then
a.pay('world',{c.id,'gov'},al//2,'grant');a.pay({c.id,'gov'},'world',al,'build');hq=true
end
elseif not f.pub and c[aw]>=al then
if w.build(c,M)then a.pay({c.id,aw},'world',al,'build');hq=true end
end
elseif cr>0 and kl(c,f,o.res*5//4)<cr then
local j=zx(c,M)if j then
w.close(c,j,'few')if not dF then a.news({'01-','01-'},c.id,w.pair(c),f.name)end
hq=true
end
end
o=w.scan(c)end
end
return hq
end
function w.year(c)local q=a.st
local b=q.hero
for j=1,#c.plots do
local g=c.plots[j]local f=af.list[g&63]if f and im(g)==gs then
local a2,aQ=iA(g),w.ownerOf(g)local l=a5(q.seed,a.year(),c.id*1000+j,31)%100
local b2=aQ==2 or b and(b.home and b.home.town==c.id and b.home.plot==j or b.job and b.job.town==c.id and b.job.plot==j)local ct=f.pub and a.Civic and a.Civic.keep and a.Civic.keep(c,f)local uL=ct and a.clamp(60-ct*30//100,15,60)or 30
if w.wear then uL=uL*w.wear(c,j)//100 end
if l<uL and a2>1 then a2=a2-1
elseif l<6 and a2==1 and not b2 and(w.scan(c).n[g&63]or 0)>1 then w.close(c,j,'worn');a2=nil end
if a2 and aQ~=2 and a2<=6 and not(ct and ct<100)then
local aw=f.pub and'gov'or f.cap>0 and'folk'or'biz'local bY=w.fix(c,j)
if c[aw]>=bY*6 then a.pay({c.id,aw},'world',bY*2,'repair');a2=a2+2 end
end
if a2 and a2~=iA(c.plots[j])then c.plots[j]=qW(c.plots[j],a2);w.touch(c)end
end
end
local l=a5(q.seed,a.year(),c.id,11)%100
local o=w.scan(c)local bF=o.res
if l<12 then
local z=(bF>=3000 and a.year()>=1925)and'plant'or(bF>=900 or bF>=400 and w.rail(c))and'factory'or bF>=100 and'workshop'or'farm'if z=='farm'and J.around(c,'p')==0 then return end
local kB=w.build(c,af.by[z])if not kB and z~='farm'and z~='workshop'then
local dQ=af.by[z=='plant'and'factory'or'workshop']for j=#c.plots,1,-1 do
local g=c.plots[j]if not kB and g&63==dQ and im(g)==gs and w.ownerOf(g)==0 and not(a.st.hero and a.st.hero.job and a.st.hero.job.town==c.id and a.st.hero.job.plot==j)then
c.plots[j]=qW(g-dQ+af.by[z],10);w.touch(c);kB=true
end
end
end
if kB then
a.pay({c.id,'biz'},'world',w.cost(c,af.list[af.by[z]]),'build')a.news({'020','020'},c.id,w.pair(c),af.list[af.by[z]].name)end
elseif l<18 then
local R={}for j=1,#c.plots do
local g=c.plots[j]local f=af.list[g&63]local C3=(f and f.tags or''):find('food',1,true)and#w.find(c,'food')<2
if f and f.cat=='prod'and im(g)==gs and w.ownerOf(g)~=2 and not C3 then R[#R+1]=j end
end
if#R>1 then
local j=R[a5(q.seed,a.year(),c.id,12)%#R+1]local f=w.at(c,j)a.news({'021','021'},c.id,w.pair(c),f.name)w.close(c,j,'bust')end
end
end
function w.found(c)
local cf=a.st.seed
local function b(k)return a5(cf,c.id,k,21)end
local gH,km,jk,k9=J.around(c,'p'),J.around(c,'f'),J.around(c,'h'),J.around(c,'w')local function cC(z,k)for C=1,k do w.build(c,af.by[z],true)end end
local l=c.rank
if l==4 then for C=1,3 do g1(c)end elseif l==3 then g1(c)end
if l==1 then
cC('farm',gH>0 and 1+b(1)%5 or 1)if k9>0 and b(2)%2==0 then cC('fishery',1+b(4)%2)end
if km>0 and b(3)%2==0 then cC('sawmill',1)end
if b(5)%4==0 then cC('workshop',1)end
elseif l==2 then
cC('farm',1+b(3)%3);cC('workshop',2+b(1)%4)if km>0 then cC('sawmill',1)end
if k9>0 then cC('fishery',1)end
if jk>0 and b(2)%2==0 then cC('mine',1)end
if w.rail(c)then cC('factory',1+b(4)%2)end
elseif l==3 then
cC('farm',b(3)%3);cC('workshop',3+b(4)%4);cC('factory',3+b(1)%4)if jk>0 and b(2)%2==0 then cC('mine',1)end
else
cC('workshop',6);cC('factory',15+b(1)%4)end
for C=1,200 do if not w.week(c,true)then break end end
for j=1,#c.plots do
if c.plots[j]==0 then
local l=a5(cf,c.id,j,62)%100
if l<(#c.plots>72 and 30 or 9)then
local M=l%3==0 and af.by.workshop or 1+a5(cf,c.id,j,63)%2
c.plots[j]=bn(M,ks,a5(cf,c.id,j,64)%11,0,l<4 and 0 or 1+l%4)end
end
end
w.touch(c)if w.scan(c).free<#c.plots//12 then
for j=1,#c.plots do
local g=c.plots[j]local f=af.list[g&63]local l=a5(cf,c.id,j,65)%100
if f and f.cap>0 and l<14 then
a.st.outside=a.st.outside+h8(g)
c.plots[j]=l<5 and 0 or bn(g&63,ks,0,0,l<10 and 0 or 1+l%4)end
end
w.touch(c)end
local o=w.scan(c)c.folk,c.biz,c.gov=o.res*300,o.jobs*500,o.res*100
a.st.world=0;a.st.worldBig=-1
c.rank=nil
end
end
do
local a=Sim
local d,af,J,w=a.L,a.K,a.W,a.Town
local E={}a.Hero=E
local V=a.clamp
E.CAUSE={hunger={'022','022'},cold={'023','023'},ill={'024','024'},age={'025','025'},work={'026','026'},
gloom={'027','027'},tired={'028','028'},}function E.age()local b=a.st.hero;return b.age0+(a.st.day-b.day0)//336 end
function E.top()local i=E.age()local av=i<=50 and 100 or V(100-(i-50)*3//2,30,100)if a.BodyParts and a.BodyParts.get(a.st.hero,'lungs')>=1 and av>90 then av=90 end
return av
end
function E.town()return a.st.towns[a.st.hero.town]end
function E.fx(an,aL)local b=a.st.hero
for f,v in pairs(an)do
local av=f=='health'and E.top()or 100
if f=='health'and v<0 and a.st.level==1 and v>-100 then v=-math.max(1,-v*3//4)end
local y=V(b[f]+v,0,av)
if f=='health'and y<b.health then
aL=aL or'ill'b.hurt[aL]=(b.hurt[aL]or 0)+b.health-y
if a.Legacy then a.Legacy.loss(b,aL,b.health-y)end
end
b[f]=y
end
end
E.POINTS,E.TOP=24,7
E.STATS={{{'029','029'},{'02A','02A'}},
{{'02B','02B'},{'02C','02C'}},{{'02D','02D'},{'02E','02E'}},{{'02F','02F'},{'02G','02G'}},{{'02H','02H'},{'02I','02I'}},
{{'02J','02J'},{'02K','02K'}},}function E.marked()local b=a.st.hero
local cU=b.traits
if not cU or b.shifts>=156 then return 0 end
return((cU.scar and(b.dress or 0)<=50)and 15 or 0)+(cU.record and 15 or 0)+((a.BodyParts and a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))and 10 or 0)
end
function E.q(j)local b=a.st.hero;return(b.stats and b.stats[j]or 4)-4 end
function E.tire(k,g3)if k<=0 then return k end
local v=E.q(2)+(g3 and E.q(1)or 0)local b=a.st.hero
if g3 and a.BodyParts.works(b,'legs')>=1 and not(b.things and b.things[15])then k=k*3//2 end
return math.max(1,k*(10-v)//10)end
function E.name(b)b=b or a.st.hero
if b.name then return b.name end
if not b.n then return d(-149)end
return a.People.name({f=b.sex==2,n=b.n,s=b.s})end
function E.new(aN,aw)local q=a.st
q.day=84
aw=aw or{}local b={town=aN,age0=aw.age or 17,day0=q.day,cash=300,bank=0,health=100,energy=100,food=80,
mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[aN]=true},shifts=0,hurt={},sex=aw.sex or 1,n=aw.n,s=aw.s,name=aw.name,look=aw.look,stats=aw.stats or{4,4,4,4,4,4},traits={}}q.hero=b
if b.health>E.top()then b.health=E.top()end
if a.People then a.People.family(b,q.towns[aN])end
return b
end
function E.rumour(c)local ar,eI
for C,l in ipairs(J.roadsOf(c.id))do
local p=a.st.towns[l[1]==c.id and l[2]or l[1]]local r,C,B=w.labour(p)local k=B-r+#E.vacancies(p)if k>(eI or 0)then ar,eI=p,k end
end
return ar
end
local vE={60,25,10,5}local function yH(f,bI)local K=0
for o in f.tiers:gmatch('%d')do K=K+vE[tonumber(o)]end
local k=f.jobs*vE[bI]//K
return k>0 and k or 1
end
function E.pay(c,bI,bn)local k=w.wage(c,af.tier[bI].pay)
if bn and a.Work and a.Work.payPct then k=k*a.Work.payPct(c,bn,bI)//100 end
return k
end
function E.post(b)local X=a.st.civ and a.st.civ.of
if X and a.st.towns[X.c]then return a.F(d(-150),w.name(a.st.towns[X.c]))end
local B=b.job
if B then return a.Work.title(a.st.towns[B.town],B.plot,B.tier)end
end
function E.works(b)return b.job~=nil or(a.st.civ and a.st.civ.of)~=nil end
function E.leads(c,fZ)local q,c_,R=a.st,J.reach(c.id),{}for z,p in ipairs(q.towns)do
if z~=c.id and c_[z]then
local oV=E.vacancies(p)if#oV>0 then R[#R+1]={id=z,n=#oV,mins=c_[z],vac=oV}end
end
end
table.sort(R,function(i,o)if i.n~=o.n then return i.n>o.n end return i.id<o.id end)for k=#R,fZ+1,-1 do R[k]=nil end
for C,u in ipairs(R)do
for C,y in ipairs(u.vac)do if not E.unfit(y.tier,q.towns[u.id],y.plot)and(not u.best or y.tier>u.best.tier)then u.best=y end end
u.best,u.vac=u.best or u.vac[1],nil
end
return R
end
function E.vacancyKey(c,y)return c.id*10000+y.plot*10+y.tier end
a.on('load',function(q)local b=q.hero
local az=b and b.tried
if not az then return end
for f in pairs(az)do
if f<10000 then
local e2={}for k,y in pairs(az)do e2[k<10000 and b.town*10000+k or k]=y end
b.tried=e2
break
end
end
end)function E.nextTier(f,bI)for o in f.tiers:gmatch('%d')do if tonumber(o)>bI then return tonumber(o)end end
end
function E.vacancies(c)local q,F=a.st,{}local o=w.scan(c)if o.vacWeek==q.day//7 then return o.vac end
o.vac,o.vacWeek=F,q.day//7
local r,C,B=w.labour(c)local gp=q.day//7
for j=1,#c.plots do
if w.isOpen(c,j)then
local f=w.at(c,j)if f.jobs>0 then
for o in f.tiers:gmatch('%d')do
local bI=tonumber(o)local ev=bI==4 and 2+yH(f,bI)//2 or 4+yH(f,bI)*(B>r and 6 or 2)if ev>90 then ev=90 end
if a.hash(q.seed,gp,c.id*1000+j,bI)%100<ev then F[#F+1]={plot=j,tier=bI}end
end
end
end
end
return F
end
local Bq,Br=8*336,50
function E.unfit(bI,c,bn)local b,p=a.st.hero,af.tier[bI]if b.edu<p.edu then
local S=b.job
local aQ=c and S and S.town==c.id and S.plot==bn
if not(aQ and p.edu==b.edu+1 and a.st.day-S.since>=Bq and b.skill>=Br)then
return a.F(aQ and p.edu==b.edu+1 and d(-151)
or d(-152),a.T(af.edu[p.edu+1]))end
end
if b.skill<p.skill then return a.F(d(-153),p.skill,b.skill)end
end
function E.hire(c,j,bI)local b=a.st.hero
b.job={town=c.id,plot=j,tier=bI,since=a.st.day,due=0,miss=0,asked=0}if a.Bio then a.Bio.post(b)end
end
function E.tax(c,cj)local a1=a.Towns
if not(a1 and a1.ntax)then return 0,0 end
local fA=a1.stateAcc(c)return cj*a1.tax(c)//100,fA and cj*a1.ntax(c)//100 or 0,fA
end
local function kb(c,f)return{c.id,f and f.pub and'gov'or'biz'}end
function E.employer(b)local B=b.job
if not B then return end
local c=a.st.towns[B.town]local f=w.at(c,B.plot)return kb(c,f),f,c
end
function E.boss()local b=a.st.hero
local cR,f,c=E.employer(b)
if cR then return cR,E.pay(c,b.job.tier,b.job.plot),c,f end
end
function E.wage(c,bn,cj)a.pay(kb(c,w.at(c,bn)),'hero',cj,'wages')local o,k,fA=E.tax(c,cj)a.pay('hero',{c.id,'gov'},o,'tax')if fA then a.pay('hero',fA,k,'state')end
return cj-o-k,o+k
end
function E.settle(S)if not S or S.due<=0 then return end
local fx,iT=E.wage(a.st.towns[S.town],S.plot,S.due)S.due=0
return fx,iT
end
function E.lose(bB)local b=a.st.hero
E.settle(b.job)b.job=nil
a.news(bB,b.town)
a.note(a.T(bB))end
function E.closed(c,j,aL)local b=a.st.hero
if b.job and b.job.town==c.id and b.job.plot==j then
E.lose({'02Q','02Q'})if a.Echo then a.Echo.push('tl_shut',{})end
end
if b.home and b.home.town==c.id and b.home.plot==j then b.home=nil end
if a.People then a.People.closed(c,j)end
end
E.illNews={'02R','02R'}function E.medicate(b,b0)
local cA=b.ill
if not cA or cA.sev~=1 or cA.len<=cA.days+1 then return false end
cA.len=math.max(cA.days+1,cA.len-b0)return true
end
local function GO(b)local S=b.job
if S then
local fx,iT=E.settle(S)if fx then
a.news({'02S','02S'},b.town,a.money(fx),a.money(iT))
end
if S.miss>=3 then E.lose({'02T','02T'})else S.miss=0 end
end
end
local function GR(b)local q=a.st
local ab=b.home
local K=0
for C,c in ipairs(q.towns)do
for j=1,#c.plots do
local g=c.plots[j]
if g>>16&3==2 and g&63>0 and not(ab and ab.town==c.id and ab.plot==j)then
local m=w.yield(c,j)local aw=af.list[g&63].cap>0 and'folk'or'biz'if m>0 and c[aw]>=m then a.pay({c.id,aw},'hero',m,'profit');K=K+m end
end
end
end
if K>0 then a.news({'02U','02U'},b.town,a.money(K))end
if ab and ab.flat then
local c=q.towns[ab.town]if w.at(c,ab.plot)then a.pay('hero',{c.id,'biz'},math.min(b.cash,a.A.flatFee(c,ab.plot,ab.flat)),'rent')else b.home=nil end
end
if ab and ab.rent then
local c=q.towns[ab.town]local gj=w.rentAt(c,ab.plot)
if b.cash>=gj then
a.pay('hero',{c.id,'biz'},gj,'rent');ab.owe=0
if ab.town~=b.town then a.news({'02V','02V'},0,w.pair(c),a.money(gj))end
else
ab.owe=(ab.owe or 0)+1
if ab.owe>=2 then
b.home=nil
a.news({'02W','02W'},b.town)else
a.news({'02X','02X'},b.town)
end
end
end
b.tried={}ab=b.home
if ab and ab.town==b.town then
local c=q.towns[ab.town]local K=a.winter()and 70 or 40
if b.cash>=K then a.pay('hero',{c.id,'biz'},K,'keep')else
E.fx({clean=-20,mood=-8})a.news(a.winter()and{'02Y','02Y'}or{'02Z','02Z'},b.town)
end
end
if(b.dress or 0)>0 then b.dress=b.dress-1 end
end
function E.night(c1)local q,b=a.st,a.st.hero
if b.prom and a.Secret then a.Secret.arrival()end
local th=c1~='street'local Ds=b.health
local hK=a.weekday()if b.job and hK<=6 and b.did.shift~=q.day and not b.ill then b.job.miss=b.job.miss+1 end
local tD=0
while tD<2 and b.stock>0 and b.food<=75 do b.stock=b.stock-1;b.food=V(b.food+35,0,100);tD=tD+1 end
E.fx({food=-40,mood=-2,clean=-10})if c1=='home'and b.clean<60 then b.clean=60 end
b.energy=c1=='street'and(a.winter()and 40 or 60)or c1=='friend'and 90 or 100
if b.food<=0 then
E.fx({health=-5,mood=-5},'hunger')a.news({'02a','02a'},b.town)elseif b.food<30 then
a.news({'02b','02b'},b.town)
end
if c1=='street'then
E.fx({health=a.winter()and-6 or-2,mood=-6},'cold')a.news(a.winter()and{'02c','02c'}or{'02d','02d'},b.town)
end
if b.traits and b.traits.shell then E.fx({mood=-1})end
if b.mood<15 then E.fx({health=-1},'gloom')end
local cA=b.ill
if cA then
cA.days=cA.days+1
if cA.sev==1 then
E.fx({health=-2},'ill')if th and b.food>0 and cA.days>=cA.len then
b.ill=nil
a.news({'02e','02e'},b.town)
elseif cA.days>cA.len+3 and a.rnd(100)<=15 then
cA.sev=2
a.news({'02f','02f'},b.town)end
else
E.fx({health=-4},'ill')local t8=3
if q.level~=3 and not w.has(E.town(),'heal2')then
t8=t8+(q.level==1 and 3 or 1)+math.max(0,E.q(2))//2
end
if th and b.food>=40 and a.rnd(100)<=t8 then
cA.sev,cA.len=1,cA.days+5
a.news({'02g','02g'},b.town)
end
end
if b.energy>60 then b.energy=60 end
else
local aX=4
if b.food<30 then aX=aX*2 end
if c1=='street'and a.winter()then aX=aX*4 end
if b.clean<20 then aX=aX*2 end
if E.age()>60 then aX=aX*2 end
aX=aX*(8-E.q(6))//8
if a.BodyParts.get(b,'lungs')>=1 then aX=aX*(a.BodyParts.get(b,'lungs')+1)end
if a.rnd(1000)<=a.risk(aX)then
b.ill={sev=1,days=0,len=4+a.rnd(4)}a.news(E.illNews,b.town)elseif th and b.food>=40 then E.fx({health=2})end
end
if b.health>E.top()then b.health=E.top()end
q.day,q.min=q.day+1,0
b.lostDay=Ds-b.health
local Y=q.day
if Y%7==6 then GO(b)end
if Y%7==0 then GR(b)end
for z,c in ipairs(q.towns)do if z%7==Y%7 then w.week(c)end end
if Y%336==0 then E.newYear()end
if a.People then a.People.day()end
if Y%7==0 then a.fire('week')end
a.fire('night',c1)
for f,y in pairs(b.hurt)do b.hurt[f]=y-(y+9)//10 end
if b.health<=0 then E.die()end
end
function E.newYear()local q,b=a.st,a.st.hero
for C,c in ipairs(q.towns)do w.year(c)end
if b.bank>0 then
a.pay('world','bank',b.bank//50,'interest')end
local i=E.age()
if i>=60 then
local aX=(i-58)*(i-58)//4
if a.rnd(1000)<=a.risk(aX)then b.health=0;b.hurt={age=100}end
end
if a.People then a.People.year()end
a.fire('year')a.news({'02h','02h'},0,a.year(),i)end
function E.die()
local b=a.st.hero
if b.dead then return end
local fH,fZ='ill',0
for f,y in pairs(b.hurt)do if y>fZ or y==fZ and y>0 and f<fH then fH,fZ=f,y end end
b.dead={cause=fH,age=E.age(),day=a.st.day,town=b.town}end
end
do
local a=Sim
local d,ag=a.L,a.F
local E=a.Hero
local cy={}a.BodyParts=cy
local rQ={{id='eyes',n={'02i','02i'},lv={{'02j','02j'},{'02k','02k'},{'02l','02l'},{'02m','02m'}},st={{},{},{6,2},{6,3}},aid={2,{'02n','02n'}}},
{id='ears',n={'02o','02o'},lv={{'02p','02p'},{'02q','02q'},{'02r','02r'}},st={{},{},{}},aid={2,{'02s','02s'}}},{id='arms',n={'02t','02t'},lv={{'02u','02u'},{'02v','02v'},{'02w','02w'}},st={{},{3,1},{1,2,3,2}},aid={2,{'02x','02x'}}},
{id='legs',n={'02y','02y'},lv={{'02u','02u'},{'02z','02z'},{'02+','02+'}},st={{},{3,1},{3,2,2,1}},aid={2,{'02-','02-'}}},{id='back',n={'030','030'},lv={{'031','031'},{'032','032'}},st={{},{}}},
{id='lungs',n={'033','033'},lv={{'02u','02u'},{'034','034'},{'035','035'}},st={{},{},{2,1}}},{id='heart',n={'036','036'},lv={{'037','037'},{'038','038'}},st={{},{}}},{id='stomach',n={'039','039'},lv={{'03A','03A'},{'03B','03B'}},st={{},{}}},
{id='appendix',n={'03C','03C'},lv={{'03D','03D'},{'03E','03E'}},st={{},{}}},}local hl={}for j,g in ipairs(rQ)do hl[g.id]=g end
cy.PARTS=rQ
cy.AIL={heart='heart',tb='lungs',ulcer='stomach',back='back',copd='lungs',sugar='blood',tumor='any'}
local function Z(b)b=b or a.st.hero
local e=b.body
if not e then e={};b.body=e end
b.aid=b.aid or{}local c=b.traits
if c and(c.blind or c.eye or c.leg or c.arm or c.lame or c.deaf or c.lungs)then
if c.blind then e.eyes=3 elseif c.eye then e.eyes=math.max(e.eyes or 0,2)end
if c.leg then e.legs=2;if c.leg==2 then b.aid.legs=true end elseif c.lame then e.legs=math.max(e.legs or 0,1)end
if c.arm then e.arms=2;if c.arm==2 then b.aid.arms=true end end
if c.deaf then e.ears=2 end
if c.lungs then e.lungs=math.max(e.lungs or 0,1)end
c.blind,c.eye,c.leg,c.arm,c.lame,c.deaf,c.lungs=nil,nil,nil,nil,nil,nil,nil
end
return e
end
cy.rec=Z
local function br(z)return hl[z]end
function cy.get(b,z)return Z(b)[z]or 0 end
function cy.works(b,z)local y=cy.get(b,z)local g=br(z)if y>0 and g.aid and b.aid and b.aid[z]and y<=g.aid[1]then return 0 end
return y
end
function cy.set(b,z,ci,gx)local e=Z(b)local az=e[z]or 0
if ci==az or(ci<az and not gx)then return false end
local g=br(z)local q=g.st
for C,n in ipairs({{q[az+1],1},{q[ci+1],-1}})do
local v=n[1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+n[2]*v[j+1],1,10)end
end
e[z]=ci>0 and ci or nil
if b.aid and b.aid[z]then
local ka=br(z)if ka.aid and az>0 and az<=ka.aid[1]then local v=q[az+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]-v[j+1],1,10)end end
if ci>(ka.aid and ka.aid[1]or 0)or ci<az then b.aid[z]=nil
else local v=q[ci+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end end
end
return true
end
function cy.give(b,z)Z(b)if b.aid[z]then return end
b.aid[z]=true
local g,y=br(z),cy.get(b,z)
if g.aid and y>0 and y<=g.aid[1]then
local v=g.st[y+1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end
end
end
function cy.name(z)return br(z).n end
function cy.word(b,z)local g=br(z);return g.lv[cy.get(b,z)+1]end
local Ba={see={'03F','03F'},hear={'03G','03G'},
arm={'03H','03H'},leg={'03I','03I'},back={'03J','03J'},lungs={'03K','03K'},heart={'03L','03L'},
}local function aj(f)return a.T(Ba[f])end
function cy.able(b,bJ)b=b or a.st.hero
local n1,wW,pk,fV=cy.works(b,'eyes'),cy.works(b,'ears'),cy.works(b,'arms'),cy.works(b,'legs')if bJ=='see'then return n1>=3 and aj('see')or nil
elseif bJ=='hear'then return wW>=2 and aj('hear')or nil
elseif bJ=='drive'then
if n1==1 or n1>=3 then return aj('see')end
if pk>=2 then return aj('arm')end
if fV>=2 then return aj('leg')end
elseif bJ=='cycle'then
if n1>=3 then return aj('see')end
if fV>=1 then return aj('leg')end
elseif bJ=='heavy'then
if n1>=3 then return aj('see')end
if pk>=2 then return aj('arm')end
if fV>=2 then return aj('leg')end
elseif bJ=='stand'then return fV>=2 and aj('leg')or nil
elseif bJ=='army'then
if cy.get(b,'eyes')>=2 then return aj('see')end
if wW>=2 then return aj('hear')end
if pk>=1 then return aj('arm')end
if fV>=1 then return aj('leg')end
if cy.get(b,'lungs')>=2 then return aj('lungs')end
if cy.get(b,'heart')>=1 then return aj('heart')end
elseif bJ=='fight'then
if cy.get(b,'eyes')>=2 then return aj('see')end
if pk>=1 then return aj('arm')end
if fV>=1 then return aj('leg')end
if cy.get(b,'heart')>=1 then return aj('heart')end
end
end
function cy.marked(b)Z(b)for C,z in ipairs({'eyes','ears','arms','legs'})do if cy.works(b,z)>=(z=='eyes'and 2 or 1)then return true end end
return false
end
function cy.lines(b)local F={}for C,g in ipairs(rQ)do
local z=g.id
local y=cy.get(b,z)local r=a.T(g.lv[y+1])if y>0 and g.aid and b.aid and b.aid[z]then r=r..' ('..a.T(g.aid[2])..')'end
F[#F+1]={a.T(g.n),r,y>0}end
return F
end
local BL={{'drive',{'03M','03M'}},{'cycle',{'03N','03N'}},{'heavy',{'03O','03O'}},
{'army',{'03P','03P'}},{'fight',{'03Q','03Q'}},{'see',{'03R','03R'}}}function cy.closed(b)local F={}for C,r in ipairs(BL)do if cy.able(b,r[1])then F[#F+1]=a.T(r[2])end end
return table.concat(F,', ')
end
local function ev(k)return a.rnd(1000)<=k end
local AL={mine=true,plant=true,factory=true,sawmill=true}a.on('year',function()local b=a.st and a.st.hero
if not b or b.dead then return end
local i=E.age()local hy=function(g)a.news(g,0)end
if i>=40 and cy.get(b,'eyes')==0 and ev(i>=55 and 120 or 60)then
cy.set(b,'eyes',1);hy({'03S','03S'})end
if i>=60 and cy.get(b,'ears')==0 and ev(i>=72 and 90 or 40)then
cy.set(b,'ears',1);hy({'03T','03T'})end
local S=b.job
local f=S and a.Town.at(a.st.towns[S.town],S.plot)local CW=f and AL[f.id]
if i>=45 and cy.get(b,'lungs')<2 and ev((CW and 25 or 4)*(cy.get(b,'lungs')+1))then
cy.set(b,'lungs',2);hy({'03U','03U'})
end
end)a.on('week',function()local b=a.st and a.st.hero
if not b or b.dead or b.ill or b.jail or not a.winter()then return end
local i,x1=E.age(),cy.get(b,'lungs')local aX=3*(x1+1)*(i>=65 and 4 or i<=5 and 2 or 1)*(b.home and 1 or 3)if a.rnd(10000)>aX then return end
b.ill={sev=2,days=0,len=10,k='pneu'}E.fx({health=-math.min(12,math.max(0,b.health-10))},'ill')a.news({'03V','03V'},0)if x1==0 and a.rnd(10)==1 then cy.set(b,'lungs',1)end
end)function cy.aids(e,c)local b=a.st.hero
for C,i in ipairs({{'eyes',1,300,{'03W','03W'}},{'ears',2,400,{'03X','03X'}}})do
local z=i[1]local y=cy.get(b,z)if y>=1 and y<=i[2]and not(b.aid and b.aid[z])then
local K=a.px(i[3])e[#e+1]={'b',a.T(i[4]),function()if b.cash<K then return a.note(d(-226))end
a.pay('hero',{c.id,'biz'},K,'care')cy.give(b,z)a.note(z=='eyes'and d(-227)
or d(-228))end,a.money(K),b.cash<K and d(-226)or nil}end
end
end
function cy.PARTS_WORD(z,ci)
local g=hl[z]return{g.n[1]..': '..g.lv[ci+1][1],g.n[2]..': '..g.lv[ci+1][2]}end
end
do
local a=Sim
local d,ag,E,w=a.L,a.F,a.Hero,a.Town
local V,L,N=a.clamp,math.min,math.max
local aR={}a.Self=aR
local pb={honest='crook',crook='honest',kind='cruel',cruel='kind',brave='coward',coward='brave',generous='greedy',greedy='generous',
diligent='lazy',lazy='diligent',careful='reckless',reckless='careful',loyal='faithless',faithless='loyal',modest='vain',vain='modest'}aR.OPP=pb
function aR.mark(f,k)local b=a.st and a.st.hero
if not b or not pb[f]then return end
b.trail=b.trail or{}b.trail[f]=(b.trail[f]or 0)+(k or 1)
aR.touch()if a.Legacy then a.Legacy.deed(b,f,k or 1)end
if(f=='crook'or f=='cruel')and(k or 1)>0 then b.shame=b.town end
end
function aR.good()return aR.trail('kind')+aR.trail('generous')end
local AP=10
function aR.far(aN)local b=a.st.hero
local D=b.shame and a.st.towns[b.shame]
if not(D and aN)then return b.shame~=nil end
if a.W.natOf(D)~=a.W.natOf(aN)then return true end
return a.W.dist(D.cells[1],aN.cells[1])>=AP
end
a.on('night',function()local b=a.st and a.st.hero
if b and not b.dead and not(b.arr and b.arr[1]==b.town)then b.arr={b.town,a.st.day}end
end)function aR.trail(f)local c=a.st.hero.trail or{};return(c[f]or 0)-(c[pb[f]]or 0)end
function aR.assets(b)b=b or a.st.hero
local F={{'cash',b.cash},{'bank',b.bank}}for C,c in pairs(a.st.towns)do
if c.plots then
for j=1,#c.plots do
if c.plots[j]>>16&3==2 then
local f=w.at(c,j)local M=b.home and b.home.own and b.home.town==c.id and b.home.plot==j and'home'or a.Biz and a.Biz.of and a.Biz.of(c,j)and'biz'or f and'house'or'plot'F[#F+1]={M,w.price(c,j),c.id,j}end
end
end
end
if a.Things and a.Things.worth then local y,k=a.Things.worth();if k>0 then F[#F+1]={'car',y}end end
if a.Money and a.Money.papers then local y=a.Money.papers();if y>0 then F[#F+1]={'paper',y}end end
return F
end
local function iV(b)local r=0
for C,i in ipairs(aR.assets(b))do r=r+i[2]end
local cx=a.st.px or 10000
return r//100*10000//cx
end
aR.wealth=iV
local hj={}function aR.class(b)b=b or a.st.hero
if hj.day~=a.st.day or hj.cash~=b.cash or hj.bank~=b.bank or hj.h~=b then hj.day,hj.cash,hj.bank,hj.h,hj.w=a.st.day,b.cash,b.bank,b,iV(b)end
local r=hj.w
return r<20 and 1 or r<150 and 2 or r<2000 and 3 or r<10000 and 4 or 5
end
local d4={day=-1}function aR.tags(b)b=b or a.st.hero
local q=a.st
if d4.day==q.day and d4.h==b and d4.cash==b.cash then return d4.t end
local c,c4={},a.BodyParts
local f9=aR.class(b)c.destitute,c.poor,c.rich,c.wealthy=f9==1,f9<=2,f9==5,f9>=4
local S=b.job
c.jobless=not E.works(b)c.worker=S and S.tier==1 or false
c.clerk=S and S.tier==2 or false
c.boss=S and S.tier>=3 or false
c.mayor=q.civ and q.civ.of~=nil or false
c.owner=b.home and b.home.own or false
c.tenant=b.home and not b.home.own and not b.home.kin or false
c.homeless=not b.home
c.educated=(b.edu or 0)>=2
c.unschooled=(b.edu or 0)==0
local fI=b.fame and b.fame[b.town]or 0
c.famous,c.unknown,c.notorious=fI>=50,fI<10 and fI>-10,fI<=-30
local cU=b.traits or{}c.record,c.foreign,c.veteran,c.scarred,c.shell=cU.record and true or false,cU.foreign and true or false,(q.mil and q.mil.vet)and true or false,cU.scar and true or false,cU.shell and true or false
if c4 then
c.lame=c4.works(b,'legs')>=1
c.blind=c4.get(b,'eyes')>=3
c.deaf=c4.works(b,'ears')>=2
c.maimed=c4.marked(b)end
c.sick=b.ill~=nil or b.inj~=nil
c.indebted=a.Money and a.Money.owed and a.Money.owed()>0 or false
local i=E.age()c.young,c.old=i<25,i>=60
c.woman=b.sex==2
local x5,fv=false,false
for C,g in ipairs(b.pp or{})do if g.mate then x5=true end end
fv=q.fam and q.fam.kids and#q.fam.kids>0 or false
c.married,c.parent=x5,fv
local p=E.q
c.strong,c.weak=p(1)>=2,p(1)<=-2
c.sharp,c.slow=p(4)>=2,p(4)<=-2
c.charming,c.plain=p(5)>=2,p(5)<=-2
c.lucky,c.unlucky=p(6)>=2,p(6)<=-2
c.dirty=(b.clean or 50)<30
c.dressed=(b.dress or 0)>50
for C,f in ipairs({'honest','kind','brave','generous','diligent','careful','loyal','modest'})do
local y=aR.trail(f)c[f],c[pb[f]]=y>=2,y<=-2
end
if a.Perks then for f in pairs(b.perks or{})do c['pk_'..f]=true end end
local zV=b.tm and b.tm.have
if zV then for f in pairs(zV)do c['te_'..f]=true end end
d4.day,d4.h,d4.cash,d4.t=q.day,b,b.cash,c
return c
end
function aR.is(cL)return aR.tags()[cL]and true or false end
function aR.touch()d4.day=-1;hj.day=-1 end
local function xa()d4.day,d4.h,d4.t=-1,nil,nil;hj.day,hj.h=-1,nil end
a.on('begin',xa);a.on('load',xa)function aR.regardParts(aN)local b=a.st.hero
local c=aR.tags(b)local F={}local function aa(k,r)if k~=0 then F[#F+1]={k,r}end end
local f9=aR.class(b)local uV=E.age()<25
aa(f9==1 and(uV and-1 or-2)or f9==2 and(uV and 0 or-1)or f9==4 and 1 or f9==5 and 2 or 0,d(-229))aa(c.mayor and 2 or c.boss and 1 or c.worker and-1 or(c.jobless and not uV and f9<=2)and-1 or 0,d(-230))
aa((b.edu or 0)>=3 and 1 or 0,d(-231))local fI=aN and b.fame and b.fame[aN.id]or 0
aa(fI>=80 and 2 or fI>=50 and 1 or fI<=-30 and-2 or fI<=-10 and-1 or 0,d(-232))local bx,ea=aR.far(aN),aR.good()local az=(b.traits or{}).recDay and a.st.day-b.traits.recDay>=5*336 and ea>=3
aa(c.record and((bx or az)and-1 or-2)or 0,(bx or az)and d(-233)or d(-234))aa(c.foreign and-1 or 0,d(-235))aa((c.dirty and-1 or 0)+(c.dressed and 1 or 0)+(c.scarred and-1 or 0),d(-236))
aa(c.charming and 1 or c.plain and-1 or 0,d(-237))aa((c.blind or c.maimed)and f9<=3 and-1 or 0,d(-238))aa(c.honest and 1 or c.crook and not bx and-1 or 0,d(-239))aa(aN and b.arr and b.arr[1]==aN.id and a.st.day-b.arr[2]>=10*336 and 1 or 0,d(-240))
aa(ea>=6 and 1 or 0,d(-241))return F
end
function aR.regard(aN)local k=0
for C,g in ipairs(aR.regardParts(aN or E.town()))do k=k+g[1]end
return V(k,-3,3)end
function aR.meetWord(l)local j=V(l,-3,3)+4
return(d(-242)):match(('[^|]*|'):rep(j-1)..'([^|]*)')
end
function aR.lean(aN)return 100+aR.regard(aN)*15 end
function aR.fame(z,k)local b=a.st.hero
b.fame=b.fame or{}local c=a.st.towns[z]if k>0 and c then k=N(1,k*aR.lean(c)//100)end
b.fame[z]=V((b.fame[z]or 0)+k,-100,100)aR.touch()return b.fame[z]
end
local function k8(f,b)if f=='age'then return E.age()elseif f=='regard'then return aR.regard()elseif f=='class'then return aR.class(b)elseif f=='fame'then return b.fame and b.fame[b.town]or 0
elseif f=='edu'then return b.edu or 0 elseif f=='tier'then return b.job and b.job.tier or 0
elseif f=='cash'then aR.class(b);return hj.w
elseif f:sub(1,6)=='trail.'then return aR.trail(f:sub(7))elseif f:sub(1,2)=='n.'then return a.Check.n(f:sub(3))elseif f:sub(1,3)=='sk.'then return a.Check.sk(f:sub(4))elseif f:sub(1,4)=='rep.'then return a.Rep and a.Rep.get(f:sub(5))or 0
elseif f=='yrs'then return b.arr and b.arr[1]==b.town and(a.st.day-b.arr[2])//336 or 0
elseif f=='skill'then return b.skill or 0
elseif f=='kids'then return a.st.fam and a.st.fam.kids and#a.st.fam.kids or 0
elseif f:match('^s%d$')then return b.stats[tonumber(f:sub(2))]or 0 end
return 0
end
local function Gh(n,b,c)local f,cq,k=n:match('^([%w%.]+)([<>=]+)(%-?%d+)$')if f then
local y,A=k8(f,b),tonumber(k)if cq=='>='then return y>=A elseif cq=='<='then return y<=A elseif cq=='>'then return y>A elseif cq=='<'then return y<A end
return y==A
end
if n:sub(1,1)=='!'then return not c[n:sub(2)]end
return c[n]and true or false
end
function aR.match(ij)if not ij or ij==''then return true end
local b=a.st.hero
local c=aR.tags(b)for n in ij:gmatch('%S+')do if not Gh(n,b,c)then return false end end
return true
end
function aR.weight(ij)if not ij or ij==''then return 100 end
local r=100
for br in ij:gmatch('%S+')do
local a2,dA=br:match('^(.-):(%d+)$')if a2 and aR.match((a2:gsub('&',' ')))then r=r*tonumber(dA)//100 end
end
return r
end
local uX=a.data(1,0,88,"|b_dog:01|b_gas:02|b_river:03|b_mush:04|b_roof:05|b_bone:06|house_mice:07|house_wall:08|house_leak:08|house_guests:09|house_lodger:0A|house_orchard:0B|req_1:0C|req_2:0D|req_3:0E|req_4:0F|req_5:0G|req_6:0H|pal_fish:0I|pal_drink:0J|pal_blood:0K|pal_alibi:0L|pal_money:0M|pal_wed:0N|pal_bet:0O|pal_word:0P|pal_home:0Q|wk_1:0R|wk_2:0S|wk_3:0T|wk_4:0U|wk_5:0V|wk_6:0W|wk_7:0X|wk_8:0Y|wk_9:0Z|wj_1:0a|wj_2:0b|wj_3:0c|wj_4:0d|clash_3:0e|clash_4:0f|clash_5:0g|clash_6:0h|clash_7:0A|clash_8:0i|en_10:0j|en_11:0k|en_12:0l|en_13:0m|en_14:0A|en_15:0n|en_16:0o|en_17:0p|en_18:0q|en_19:0r|en_20:0s|en_21:0t|s_blind:0u|s_lame:0v|s_deaf:0w|s_rich:0x|s_ball:0y|s_bread:0z|s_shoes:0+|s_papers:0-|s_record:10|s_trusted:11|s_fence:12|s_seat:13|s_vet:14|s_scar:15|s_famous:16|s_notor:17|s_letters:18|s_lecture:19|s_woman:1A|s_young:1B|s_kids:1C|s_spouse:1D|s_owed:1E|s_night:1F|d_wallet:1G|d_old:1H|d_class:1I|q_debtor:1J|fk_fire:1K|fk_sign:1L|fk_med:1M|fk_card:1N|fk_door:1O")aR.AFF=uX
function aR.choose(R,M)if not R or#R==0 then return nil end
local K,nx=0,{}for j,z in ipairs(R)do
local r=aR.weight(uX:get(M and M..'_'..z or tostring(z)))nx[j]=r;K=K+r
end
if K<=0 then return nil end
local l=a.rnd(K)for j,r in ipairs(nx)do l=l-r;if l<=0 then return R[j]end end
return R[#R]end
function aR.need(bK)
if not bK then return end
local b=a.st.hero
if bK.body and a.BodyParts then local aj=a.BodyParts.able(b,bK.body);if aj then return aj end end
if bK.edu and(b.edu or 0)<bK.edu then return ag(d(-152),a.T(a.K.edu[bK.edu+1]))end
if bK.regard and aR.regard()<bK.regard then return bK.why and a.T(bK.why)or d(-243)end
if bK.rule and not aR.match(bK.rule)then return bK.why and a.T(bK.why)or d(-244)end
end
function aR.deed(dZ)if dZ then aR.mark(dZ)end
end
local vn={health={'03r','03r'},energy={'03s','03s'},food={'03t','03t'},mood={'03u','03u'},fame={'03v','03v'},skill={'03w','03w'},stock={'03x','03x'},trust={'03y','03y'},
cond={'03z','03z'},clean={'03+','03+'},rec={'03-','03-'}}local function nh(k)return(k>0 and' +'or' ')..k end
function aR.apply(an,D)D=D or{}local h=an
if D.as then
h={}for f,y in pairs(an)do
if D.as[f]or h[f]==nil then h[D.as[f]or f]=y end
end
end
local q,b=a.st,a.st.hero
local c=D.town or E.town()local a3=D.parts or{}local bZ={}local function aa(f,k)bZ[f]=k;if k~=0 then a3[#a3+1]={vn[f],nh(k)}end end
if h.price and b.cash<h.price then
return nil,a.F(d(-256),a.money(h.price))
end
if h.civicWork then
local aj=a.Civic.project(c,h.civicWork,h.price)if aj then return nil,aj end
end
if h.price then
a.pay('hero',{c.id,'gov'},h.price,'project')bZ.cash=-h.price
a3[#a3+1]='-'..a.money(h.price)end
if h.itemId then a.Things.give(h.itemId)end
local o=h.cash
if o and o~=0 then
local k=o*(D.unit or(a.Story and a.Story.RATE or 40))if k>0 then
local fp=h.from or D.from or'folk'local bk=fp~='world'and(c[fp]or 0)>=k and{c.id,fp}or'world'a.pay(bk,'hero',k,h.why or D.pay or'scene')else
k=-L(-k,b.cash)local n_=h.to or D.to or'folk'
if k<0 then a.pay('hero',n_=='world'and'world'or{c.id,n_},-k,h.why or D.pay or'scene')end
end
bZ.cash=(bZ.cash or 0)+k
if k~=0 then a3[#a3+1]=(k>0 and'+'or'-')..a.money(math.abs(k))end
end
if h.stress and a.Mind then a.Mind.change(b,h.stress)end
local db=(h.mood or 0)-(h.stress or 0)
for C,f in ipairs({'health','energy','food','mood','clean'})do
local v=f=='mood'and db or h[f]if v and v~=0 then
local cg=b[f]if v<0 and(f=='health'or f=='food')then v=-L(-v,N(0,cg-(D.floor or 15)))end
if v~=0 then E.fx({[f]=v},D.why)end
aa(f,b[f]-cg)end
end
if h.skill and h.skill~=0 then
local k=V(b.skill+h.skill,0,N(b.skill,D.top or 100))-b.skill
b.skill=b.skill+k;aa('skill',k)end
local l=(h.stock or 0)+(h.rations or 0)*2
if l~=0 then local k=N(0,b.stock+l)-b.stock;b.stock=b.stock+k;aa('stock',k)end
if h.fame and h.fame~=0 then local cg=b.fame and b.fame[c.id]or 0;aa('fame',aR.fame(c.id,h.fame)-cg)end
if h.rec then b.hasRec=true;a3[#a3+1]={vn.rec,''}end
if h.trust and h.trust~=0 then
local aw=D.who
if not aw then for C,g in ipairs(b.pp)do if g.town==c.id and not g.kin and(not aw or g.rel>aw.rel)then aw=g end end end
if aw then local cg=aw.rel;aw.rel=V(cg+h.trust,0,100);aw.last=q.day;aa('trust',aw.rel-cg)end
end
if h.meds then E.medicate(b,D.meds or 3)end
local od=h.cond and h.cond~=0 and b.home
if od and od.own then
local gB=q.towns[od.town]local g=gB.plots[od.plot]local y=V(w.condOf(g)+h.cond,1,10)if y~=w.condOf(g)then gB.plots[od.plot]=w.setCond(g,y);w.touch(gB);aa('cond',y-w.condOf(g))end
end
local p=h.stats
if p then b.stats=b.stats or{4,4,4,4,4,4};for j=1,#p,2 do b.stats[p[j]]=V(b.stats[p[j]]+p[j+1],1,9)end end
if h.raise and b.job then
local k=E.pay(q.towns[b.job.town],b.job.tier,b.job.plot)*h.raise//100
b.job.plus=(b.job.plus or 0)+k
end
if h.case and a.Law then a.Law.open(c.id,h.case[1],h.case[2]*(a.Story and a.Story.RATE or 40),h.case[3],h.case[4])end
if h.quit and b.job then E.lose(type(h.quit)=='table'and h.quit or{'041','041'})end
if h.mark then if type(h.mark)=='table'then aR.mark(h.mark[1],h.mark[2])else aR.mark(h.mark)end end
if h.body and a.BodyParts then a.BodyParts.set(b,h.body[1],h.body[2])end
if h.ail and a.Body and a.Body.catch then a.Body.catch(h.ail,true)end
aR.touch()return a3,bZ
end
function aR.words(a3)if not a3 or#a3==0 then return''end
local D={}for j,g in ipairs(a3)do D[j]=type(g)=='table'and a.T(g[1])..g[2]or g end
return'('..table.concat(D,', ')..')'end
end
do
local a=Sim
local d,E,aR=a.L,a.Hero,a.Self
local V,L,N=a.clamp,math.min,math.max
local bd={}a.Check=bd
function bd.cnt(f,k)local b=a.st.hero
b.cnt=b.cnt or{}b.cnt[f]=(b.cnt[f]or 0)+(k or 1)return b.cnt[f]end
function bd.n(f)local o=a.st.hero.cnt;return o and o[f]or 0 end
bd.SK={{'talk',{'042','042'},'market shop store bank offices townhall'},{'trade',{'043','043'},'market shop store inn'},{'lead',{'044','044'},''},{'med',{'045','045'},'clinic hospital pharmacy'},
{'surv',{'046','046'},'farm fishery sawmill'},{'fight',{'047','047'},'police'},{'shoot',{'048','048'},'police'},{'sneak',{'049','049'},''},{'probe',{'04A','04A'},'police court paper'},
{'speech',{'04B','04B'},'theatre club paper court school'},{'money',{'04C','04C'},'bank offices'},{'manage',{'04D','04D'},''},{'build',{'04E','04E'},'workshop sawmill'},{'cook',{'04F','04F'},'tavern cafe restaurant inn'},
{'drive',{'04G','04G'},'depot station port'},{'teach',{'04H','04H'},'school college university library'},{'mind',{'04I','04I'},'hospital church'},{'law',{'04J','04J'},'court townhall police'},{'eng',{'04K','04K'},'factory plant mine workshop fire'},
}bd.SKBY={}for j,n in ipairs(bd.SK)do bd.SKBY[n[1]]=j end
function bd.sk(z)local c=a.st.hero.sk;return c and c[z]or 0 end
function bd.cap(p9)local b=a.st.hero
local aI=p9=='teacher'and 80 or p9=='book'and 65 or 45
return L(100,aI+(b.edu or 0)*5+E.q(4)*2)
end
function bd.learn(z,k,p9)local b=a.st.hero
if not bd.SKBY[z]then return 0 end
b.sk=b.sk or{}local y,bN=b.sk[z]or 0,bd.cap(p9)if y>=bN then return 0 end
k=N(1,k*(120-y)//120)b.sk[z]=L(bN,y+k)if a.Self then a.Self.touch()end
return b.sk[z]-y
end
local A3={{'04L','04L'},{'04M','04M'},{'012','012'},{'04N','04N'},{'04O','04O'},{'04P','04P'}}function bd.level(y)return a.T(A3[y>=95 and 6 or y>=80 and 5 or y>=60 and 4 or y>=40 and 3 or y>=20 and 2 or 1])end
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead or q.day%28>=7 then return end
local B=b.job
local c=B and q.towns[B.town]local f=c and a.Town.at(c,B.plot)if f then
for C,n in ipairs(bd.SK)do if(' '..n[3]..' '):find(' '..f.id..' ',1,true)then bd.learn(n[1],2)end end
if B.tier>=3 then bd.learn('lead',2);bd.learn('manage',2)end
end
if not b.home then bd.learn('surv',2);bd.cnt('street')end
if b.car or b.cars then bd.learn('drive',1)end
end)bd.SEC={{'04Q','04Q'},{'04R','04R'},{'04S','04S'},{'04T','04T'},
{'04U','04U'},{'04V','04V'},{'04W','04W'},}function bd.q(j)if j<=6 then return E.q(j)end
local b,p,cU=a.st.hero,E.q,aR.trail
local bg=E.age()local tZ=a.Perks and a.Perks.has or function()return false end
local y
if j==7 then y=(p(4)+p(2))//2+cU('brave')//3+cU('diligent')//4
elseif j==8 then y=(p(2)+p(5))//2+(bg>=35 and 1 or 0)+(aR.is('veteran')and 1 or 0)+(tZ('iron')and 2 or 0)-((b.mood or 50)<25 and 1 or 0)elseif j==9 then y=(p(4)+p(6))//2+((b.edu or 0)>=2 and 1 or 0)+bd.sk('probe')//30
elseif j==10 then y=cU('diligent')//3+(aR.is('veteran')and 1 or 0)+((b.shifts or 0)>=600 and 1 or 0)-(cU('reckless')>2 and 1 or 0)elseif j==11 then
local fI=b.fame and b.fame[b.town]or 0
y=(b.job and b.job.tier>=3 and 1 or 0)+(aR.is('mayor')and 2 or 0)+fI//40+(bg>=40 and 1 or 0)+p(5)//2+bd.sk('lead')//40
elseif j==12 then y=V((bg-20)//10,0,4)+bd.n('crisis')//3
else y=p(2)//2+bd.n('crisis')//2+(tZ('second')and 1 or 0)+(tZ('iron')and 1 or 0)end
return V(y,-3,5)end
function bd.qName(j)return j<=6 and E.STATS[j][1]or bd.SEC[j-6]end
local fT={tired={'04X','04X'},hurt={'04Y','04Y'},ill={'024','024'},low={'04Z','04Z'},
skill={'03w','03w'},trade={'04a','04a'},years={'04b','04b'},hard={'04c','04c'},easy={'04d','04d'},body={'04e','04e'},feat={'04f','04f'},them={'04g','04g'},friend={'04h','04h'}}
bd.PART=fT
function bd.odds(o)local b=a.st.hero
local a3={}local function aa(aT,k)if k~=0 then a3[#a3+1]={aT,k}end end
local n=o.s or{}if n[1]then aa(bd.qName(n[1]),bd.q(n[1])*8)end
if n[2]then aa(bd.qName(n[2]),bd.q(n[2])*4)end
if o.sk=='job'then aa(fT.trade,(b.skill or 0)//5)elseif o.sk then aa(bd.SK[bd.SKBY[o.sk]][2],bd.sk(o.sk)//4)end
if o.history then aa({'04i','04i'},V(aR.trail(o.history),-6,6))end
if o.dom and a.Perks then aa(fT.feat,a.Perks.bonus(o.dom))end
if o.g and a.Rep then aa(fT.them,a.Rep.get(o.g)//10)end
if o.p then aa(fT.friend,(o.p.rel or 0)//12)end
aa(fT.years,bd.q(12)*2)local v=o.d or 0
if v>0 then aa(fT.hard,-v)elseif v<0 then aa(fT.easy,-v)end
local dx=b.energy or 100
if dx<35 then aa(fT.tired,-L(12,(35-dx)//3))end
if b.inj then aa(fT.hurt,-8)end
if b.ill then aa(fT.ill,-5)end
if(b.mood or 50)<30 then aa(fT.low,-L(8,(30-b.mood)//4))end
if o.body and a.BodyParts then aa(fT.body,-a.BodyParts.works(b,o.body)*10)end
if(b.stress or 0)>=50 then aa({'04j','04j'},-(b.stress//10))end
if o.dom=='work'and(b.burnout or 0)>=60 then aa({'04k','04k'},-10)end
if o.sk and a.Career then aa({'04l','04l'},a.Career.bonus(b,o.sk))end
local k=50
for C,g in ipairs(a3)do k=k+g[2]end
return V(k,5,95),a3
end
function bd.word(k)
return k>=85 and d(-304)or k>=65 and d(-305)or k>=45 and d(-306)or k>=25 and d(-307)or d(-308)end
local function DI(I)local k=0
for j=1,#I do k=(k*31+I:byte(j))&0xffffff end
return k
end
function bd.roll(o,I)local q=a.st
local k,a3=bd.odds(o)local l=a.hash(q.seed or 1,q.day,DI(I or'?'))%100+1
local cD
if l<=k then cD=l<=N(1,k//10)and 2 or l>k-k//5 and 0 or 1
else cD=l>100-N(1,(100-k)//6)and-2 or-1 end
if cD>=1 then bd.cnt('ok')else bd.cnt('fail')end
if cD==2 then bd.cnt('crit')end
if o.dom=='danger'then bd.cnt('danger')end
if k<35 then aR.mark('reckless')end
if o.sk and o.sk~='job'and cD>=0 and(o.d or 0)+40>=bd.sk(o.sk)then bd.learn(o.sk,cD==2 and 3 or 1)end
return cD,k,a3
end
local Bj={[2]={'04r','04r'},[1]={'04s','04s'},[0]={'04t','04t'},[-1]={'04u','04u'},[-2]={'04v','04v'}}
function bd.say(cD,k,a3)local cp,j0={},{}table.sort(a3,function(i,e)return math.abs(i[2])>math.abs(e[2])end)for C,g in ipairs(a3)do
local P=a.T(g[1])if g[2]>0 and#cp<3 then cp[#cp+1]=P..(g[2]>=12 and' ++'or' +')elseif g[2]<0 and#j0<3 then j0[#j0+1]=P..(g[2]<=-12 and' --'or' -')end
end
local n=a.T(Bj[cD]):upper()..' · '..d(-314)..bd.word(k)if#cp>0 then n=n..'\n'..d(-315)..table.concat(cp,', ')end
if#j0>0 then n=n..'\n'..d(-316)..table.concat(j0,', ')end
return n
end
end
do
local a=Sim
local d,aR,bd=a.L,a.Self,a.Check
local i1={}a.Perks=i1
i1.LIST=a.data(89,36,36,nil)function i1.has(z)local g=a.st and a.st.hero and a.st.hero.perks;return g and g[z]~=nil end
function i1.bonus(CH)local b=a.st.hero
if not b.perks then return 0 end
local k=0
for j=1,i1.LIST.n do
local u=i1.LIST:get(j)if b.perks[u[1]]then
local e=u[6]for B=1,#e,2 do if e[B]==CH then k=k+e[B+1]end end
end
end
return k
end
function i1.week()local q=a.st
local b=q.hero
if not b or b.dead then return end
b.perks=b.perks or{}if aR.is('married')then bd.cnt('famweeks')end
for j=1,i1.LIST.n do
local u=i1.LIST:get(j)local eb,xz=b.perks[u[1]],aR.match(u[5])
if not eb and xz then
b.perks[u[1]]=q.day
aR.touch()if a.Press then a.Press.note('life',u[7]and{'06f','06f'}or{'06g','06g'},0,u[2],u[4])end
elseif eb and u[7]and not xz then
b.perks[u[1]]=nil
aR.touch()if a.Press then a.Press.note('life',{'06h','06h'},0,u[2])end
end
end
end
a.on('week',i1.week)local Fr=bd.roll
function bd.roll(o,I)
local cD,k,a3=Fr(o,I)local b=a.st.hero
b.cnt=b.cnt or{}if cD>=1 then b.cnt.slump=0 elseif cD<=-1 then b.cnt.slump=(b.cnt.slump or 0)+1 end
return cD,k,a3
end
local cg
a.on('week',function()local b=a.st.hero
if not b or b.dead then return end
local f9=aR.class(b)
if cg and cg>=3 and f9==1 then bd.cnt('ruin');bd.cnt('crisis')end
if(b.health or 100)<25 and a.st.day-(b.crisisDay or-999)>336 then b.crisisDay=a.st.day;bd.cnt('crisis')end
cg=f9
end)a.on('begin',function()cg=nil end);a.on('load',function()cg=nil end)
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead or q.day%28>=7 then return end
local zc=b.cnt and b.cnt.sh0
if zc and b.job then
local k=(b.shifts or 0)-zc
if k>=22 then aR.mark('diligent')elseif k<8 then aR.mark('lazy')end
end
b.cnt=b.cnt or{}b.cnt.sh0=b.shifts or 0
end)end
do
local a=Sim
local d,aR,w=a.L,a.Self,a.Town
local V=a.clamp
local dD={}a.Rep=dD
dD.G={'workers','biz','police','crime','gov','intel','army','med','church','press'}dD.NAME={workers={'06i','06i'},biz={'06j','06j'},police={'06k','06k'},crime={'06l','06l'},
gov={'06m','06m'},intel={'06n','06n'},army={'06o','06o'},med={'06p','06p'},church={'06q','06q'},press={'06r','06r'}}dD.GIVES={workers={'06s','06s'},biz={'06t','06t'},
police={'06u','06u'},crime={'06v','06v'},gov={'06w','06w'},intel={'06x','06x'},
army={'06y','06y'},med={'06z','06z'},church={'06+','06+'},press={'06-','06-'}}local iZ={farm='workers',fishery='workers',sawmill='workers',mine='workers',workshop='workers',factory='workers',plant='workers',
station='workers',depot='workers',port='workers',fire='workers',bath='workers',park='workers',stadium='workers',market='biz',shop='biz',store='biz',tavern='biz',cafe='biz',restaurant='biz',inn='biz',bank='biz',offices='biz',police='police',court='gov',townhall='gov',post='gov',school='intel',college='intel',university='intel',library='intel',
theatre='intel',cinema='intel',club='intel',clinic='med',hospital='med',pharmacy='med',church='church',paper='press'}function dD.of(DL)return iZ[DL]end
function dD.at(c,bn)local f=c and bn and bn>0 and w.at(c,bn);return f and iZ[f.id]end
function dD.get(t)local l=a.st.hero.rep;return l and l[t]or 0 end
function dD.add(t,k,by)local b=a.st.hero
if not b or k==0 or not dD.NAME[t]then return end
if not by then
local fI=b.fame and b.fame[b.town]or 0
if fI<50 then b.repq=b.repq or{};table.insert(b.repq,{t,k,a.st.day});if#b.repq>24 then table.remove(b.repq,1)end;return end
end
b.rep=b.rep or{}b.rep[t]=V((b.rep[t]or 0)+k,-100,100)aR.touch()end
local AH={honest={'police',1,'crime',-1},crook={'police',-2,'crime',2,'biz',-1},kind={'church',2,'workers',1},cruel={'workers',-2,'church',-2,'crime',1},brave={'army',1,'workers',1},coward={'army',-2},
generous={'church',2,'workers',1},greedy={'workers',-1,'church',-1,'biz',1},diligent={'biz',1,'workers',1},lazy={'biz',-1},loyal={'workers',1},faithless={'workers',-2,'biz',-1},modest={'church',1},vain={'intel',-1}}local Ea=aR.mark
function aR.mark(f,k)
Ea(f,k)local v=AH[f]k=k or 1
if v and k>0 then for j=1,#v,2 do dD.add(v[j],v[j+1]*k)end end
end
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local p=b.repq
if p then
for j=#p,1,-1 do if q.day-p[j][3]>=21 then local u=table.remove(p,j);dD.add(u[1],u[2],true)end end
end
if q.day%28>=7 then return end
local B=b.job
local t=B and dD.at(q.towns[B.town],B.plot)if t and dD.get(t)<40 then dD.add(t,B.tier>=3 and 2 or 1,true)end
if B and B.tier>=3 and dD.get('workers')>-30 then dD.add('workers',-1,true)end
if aR.is('mayor')and dD.get('gov')<50 then dD.add('gov',2,true)end
local fI=b.fame and b.fame[b.town]or 0
local g=dD.get('press')if g<fI//2 then dD.add('press',2,true)elseif g>fI//2+5 then dD.add('press',-1,true)end
local cU=b.traits or{}if cU.record and not b.repRec then b.repRec=true;dD.add('police',-20,true);dD.add('crime',15,true);dD.add('biz',-5,true)end
if q.mil and q.mil.vet and not b.repVet then b.repVet=true;dD.add('army',20,true);dD.add('gov',5,true)end
end)function dD.word(k)return k>=60 and d(-448)or k>=25 and d(-449)or k>=8 and d(-450)
or k>-8 and d(-451)or k>-25 and d(-452)or k>-60 and d(-453)or d(-454)end
function dD.hire(c,bn)local t=dD.at(c,bn)local k=(t and dD.get(t)//5 or 0)-(a.Bio and a.Bio.penalty(a.st.hero,c)or 0)
if a.Memory and a.Memory.atPlot then k=k+a.Memory.atPlot(c,bn)end
return k
end
end
do
local a=Sim
local d,af,J,w,E=a.L,a.K,a.W,a.Town,a.Hero
local T={list={},by={}}a.A=T
local sD={__index={mins=0,cost=0,tire=0,from=0,to=a.DAY+1}}local function aD(z,ej,ah,c)if T.by[z]then error('duplicate id '..z)end
c.id,c.cat,c.name=z,ej,ah
setmetatable(c,sD)T.list[#T.list+1]=c
T.by[z]=c
return c
end
T.register=aD
T.CATS={{'food',{'077','077'}},{'rest',{'078','078'}},{'care',{'079','079'}},{'study',{'07A','07A'}},{'deal',{'07B','07B'}}}function T.place(i,j)
local c=E.town()if not i.tag then return 0 end
if j then
if not w.isOpen(c,j)then return end
for cL in(w.at(c,j).tags or''):gmatch('%S+')do if cL==i.tag then return j end end
return
end
return w.find(c,i.tag)[1]end
function a.medCost(o)return a.st.level==1 and o*3//4 or a.st.level==3 and o*3//2 or o
end
local function kF(i,c,j)local o=type(i.cost)=='function'and i.cost(c,j)or i.cost
if not o or o<=0 then return o end
o=a.px(o)if i.cat=='care'and i.id~='cure'then return a.medCost(o)end
return o
end
T.costOf=kF
function T.start(i)local A=a.st.min;return A<i.from and i.from or A end
function T.can(i,j,h)local q,b,c=a.st,a.st.hero,E.town()if b.dead then return d(-460),'other'end
local bn=T.place(i,j)if not bn then return d(-461),'place'end
if i.home and not(b.home and b.home.town==c.id and w.isOpen(c,b.home.plot))then return d(-462),'place'end
if i.job and not(b.job and b.job.town==c.id and w.isOpen(c,b.job.plot))then return d(-463),'place'end
if i.week and a.weekday()==7 then return d(-464),'hours'end
local eJ=T.start(i)if eJ>=i.to and i.late then return a.T(i.late),'hours'end
if eJ>=i.to then return a.F(d(-465),a.clock(i.to)),'hours'end
if eJ+i.mins>a.DAY then return d(-466),'time'end
local al=kF(i,c,bn)if b.cash<al then return a.F(d(-256),a.money(al)),'cash'end
if b.energy<E.tire(i.tire,i.id=='shift'and b.job and b.job.tier==1)then return d(-467),'tired'end
if i.once and b.did[i.id..(i.tag and bn or'')]==q.day then return d(-468),'other'end
if i.need and a.Self then
local aj=a.Self.need(i.need)if aj then return aj,'other'end
end
if i.test then
local aj=i.test(b,c,bn,h)if aj then return aj,'other'end
end
end
function T.run(i,j,h)local aj,M=T.can(i,j,h)if aj then return false,aj,M end
local q,b,c=a.st,a.st.hero,E.town()local bn=T.place(i,j)local al=kF(i,c,bn)q.min=T.start(i)+i.mins
if al>0 then
local f=bn>0 and w.at(c,bn)a.pay('hero',{c.id,f and f.pub and'gov'or'biz'},al,i.id)
end
if i.tire>0 then b.energy=b.energy-E.tire(i.tire,i.id=='shift'and b.job and b.job.tier==1)end
if i.fx then a.Self.apply(i.fx,{floor=0})end
if i.once then b.did[i.id..(i.tag and bn or'')]=q.day end
local at=i.run and i.run(b,c,bn,h)or i.done and a.T(i.done)or a.T(i.name)
if a.People and not b.dead and(i.meet or i.id=='shift')and bn then
local aw=a.People.chance(c,i.job and b.job and b.job.plot or bn,i.meet and 30 or 8)if aw then at=at..' '..a.F(d(-469),a.People.name(aw))end
end
a.note(at)
return true,at
end
local AU={market=55,shop=70,store=85}aD('buy_food','food',{'07M','07M'},{tag='food',mins=30,to=720,cost=function(c,j)local f=j and j>0 and w.at(c,j);return f and AU[f.id]or 70 end,test=function(b)if b.stock>14 then return d(-471)end end,
run=function(b)b.stock=b.stock+14;return d(-472)end})aD('meal','food',{'07P','07P'},{tag='meal',mins=40,cost=18,from=120,fx={food=45,mood=3},done={'07Q','07Q'}})
aD('dine','food',{'07R','07R'},{tag='dine',mins=90,cost=60,from=360,fx={food=60,mood=10},need={rule='!dirty',regard=-2,why={'07S','07S'}},
done={'07T','07T'}})aD('coffee','food',{'07U','07U'},{tag='coffee',mins=30,cost=8,from=60,fx={energy=8,mood=4},done={'07V','07V'}})aD('snack','food',{'07W','07W'},{mins=15,
test=function(b)if b.stock<1 then return d(-481)end
if b.food>75 then return d(-482)end
end,run=function(b)b.stock=b.stock-1;E.fx({food=35});return d(-483)end})aD('drink','rest',{'07a','07a'},{tag='drink',mins=90,cost=15,from=600,fx={mood=12,energy=-5},
done={'07b','07b'},meet=true})aD('movie','rest',{'07c','07c'},{tag='movie',mins=120,cost=10,from=600,fx={mood=14},done={'07d','07d'}})aD('show','rest',{'07e','07e'},{tag='show',mins=180,cost=40,from=720,fx={mood=22},
done={'07f','07f'}})aD('dance','rest',{'07g','07g'},{tag='dance',mins=150,cost=6,tire=10,from=720,fx={mood=12},done={'07h','07h'},meet=true})aD('read','rest',{'07i','07i'},{tag='read',mins=90,week=true,to=780,fx={mood=5},
run=function(b)if b.skill<30 then b.skill=b.skill+1 end;return d(-493)end})aD('sport','rest',{'07k','07k'},{tag='sport',mins=120,cost=4,tire=15,fx={mood=8,health=1},
done={'07l','07l'}})aD('walk','rest',{'07m','07m'},{tag='walk',mins=60,fx={mood=6},done={'07n','07n'}})aD('pray','rest',{'07o','07o'},{tag='pray',mins=60,to=720,fx={mood=6},done={'07p','07p'},meet=true})
aD('stroll','rest',{'07q','07q'},{mins=60,fx={mood=3},once=true,done={'07r','07r'}})aD('wash','rest',{'07s','07s'},{tag='wash',mins=60,cost=6,from=120,fx={mood=3},
run=function(b)b.clean=100;return d(-503)end})aD('doctor','care',{'07u','07u'},{tag='heal1',mins=60,cost=40,week=true,to=720,test=function(b)if b.ill and b.ill.sev==2 then return d(-505)end
if not b.ill and b.health>=E.top()-10 then return d(-506)end
end,run=function(b)if b.ill then b.ill=nil;E.fx({health=6});return d(-507)end
E.fx({health=10});return d(-508)end})aD('ward','care',{'07z','07z'},{tag='heal2',cost=300,week=true,to=720,test=function(b)if not b.ill and b.health>=50 then return d(-510)end end,
run=function(b)b.ill=nil
for C=1,5 do
if b.dead then break end
E.fx({food=40,health=5});E.night('ward')end
return d(-511)end})local function Eg(b)if not b.ill then return d(-512)end
if b.ill.sev==2 then return d(-513)end
if b.ill.len<=b.ill.days+1 then return d(-514)end
end
aD('medicine','care',{'083','083'},{tag='medicine',mins=20,cost=25,to=720,
test=Eg,run=function(b)E.medicate(b,3)return d(-516)end})for ci=1,3 do
aD('study'..ci,'study',({{'085','085'},{'086','086'},{'087','087'}})[ci],
{tag='study'..ci,once=true})end
aD('put','deal',{'088','088'},{tag='bank',mins=20,week=true,to=660,test=function(b,c,j,h)if(h or 0)<=0 or b.cash<h then return d(-521)end end,
run=function(b,c,j,h)a.pay('hero','bank',h,'deposit');return a.F(d(-522),a.money(b.bank))end})aD('take','deal',{'08B','08B'},{tag='bank',mins=20,week=true,to=660,
test=function(b,c,j,h)if(h or 0)<=0 or b.bank<h then return d(-524)end end,run=function(b,c,j,h)a.pay('bank','hero',h,'deposit');return a.F(d(-525),a.money(b.bank))end})
aD('paper','deal',{'08E','08E'},{tag='ads',mins=20,cost=2,once=true,run=function(b)b.paper=a.st.day//7;return d(-527)end})
aD('clothes','deal',{'08G','08G'},{tag='goods',mins=40,cost=250,to=720,test=function(b)if(b.dress or 0)>60 then return d(-529)end end,run=function(b)b.dress=100;return d(-530)end})
aD('letter','deal',{'08J','08J'},{tag='mail',mins=30,cost=3,week=true,to=660,test=function(b,c,j,g)if not g or not g.rel then return d(-532)end
if g.town==c.id then return d(-533)end
if not w.has(a.st.towns[g.town],'mail')then return d(-534)end
if g.last==a.st.day then return d(-535)end
end,run=function(b,c,j,g)g.rel=a.clamp(g.rel+3,0,100);g.last=a.st.day;return a.F(d(-536),a.People.name(g))end})
aD('shift','work',{'08P','08P'},{job=true,mins=480,tire=45,to=181,once=true,late={'08Q','08Q'},test=function(b)if a.weekday()==7 then return d(-539)end
if b.ill then return d(-540)end
if b.clean<10 then return d(-541)end
end,run=function(b,c)local S=b.job
local f=w.at(c,S.plot)S.due=S.due+(a.Work and a.Work.shiftPay(b,S)or E.pay(c,S.tier,S.plot)//6)b.did.shift=a.st.day
b.shifts=b.shifts+1
if a.Story then a.Story.shift(c.id)end
if b.skill<af.tier[S.tier].top and b.mood>=15 and b.shifts%((8-E.q(3))*S.tier)==0 then b.skill=b.skill+1 end
E.fx({food=-10,mood=-2,clean=-5})if f.risk and a.rnd(10000)<=a.risk(f.risk*2)then
E.fx({health=-25},'work')a.news({'08U','08U'},b.town)return d(-543)
end
return a.F(d(-544),a.money(S.due))end})T.ODD=45
local nF=a.data(125,16,16,nil)local vu={'305 farm 9999','404 port 9999','304 market 9999','508 fishery 9999','607 farm 9999','608 market 9999','609 any 9999','810 farm 9999','810 market 9999','911 farm 9999','1202 port 1935','1102 station 1955','1203 fishery 9999','1103 market 9999','1202 station 9999','0 any 9999'}
function T.season(c,j)local f,A,m=w.at(c,j),a.month(),a.year()for k=1,#vu-1 do
local yd,r,fK=vu[k]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(yd)//100,tonumber(yd)%100
if(r=='any'or f.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and m<=tonumber(fK)then return nF:get(k),k end
end
return nF:get(nF.n),nF.n
end
aD('odd','work',{'091','091'},{tag='odd',mins=240,tire=30,to=540,once=true,test=function(b,c,j)local f=w.at(c,j)if f.season and a.winter()and select(2,T.season(c,j))==nF.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,c.id*1000+j,31)%100>=60 then return d(-579)end
end,run=function(b,c,j)local f,r=w.at(c,j),T.season(c,j)local k=T.ODD*r[5]//100
a.pay({c.id,f.pub and'gov'or'biz'},'hero',k,'wages')
E.fx({food=r[6]-6,mood=r[7],clean=-5})b.stock=b.stock+r[8]local n=a.T(r[3])..'. '..a.T(r[4])..' '..a.F(d(-580),a.money(k))..(r[8]>0 and a.F(d(-581),r[8])or'')if(r[9]or 0)>0 and a.rnd(100)<=r[9]then E.fx({health=-7},'work');n=n..d(-582)end
return n
end})local function n9(k)a.Self.fame(a.st.hero.town,k)end
local function et()if a.Echo and a.rnd(100)<=22 then a.Echo.push(({'lx_soup','lx_glove','lx_twin','lx_tip'})[a.rnd(4)],{})end end
local function kR(z,ah,c)c.rich,c.cat=true,'rest';return aD(z,'rest',ah,c)end
kR('opera',{'097','097'},{tag='show',y0=1860,mins=200,cost=1800,from=720,fx={mood=20},meet=true,run=function()n9(3);et();return a.T(({{'098','098'},{'099','099'}})[a.rnd(2)])end})
kR('races',{'09A','09A'},{tag='sport',y0=1870,mins=240,cost=1600,from=600,fx={mood=10},meet=true,run=function(b)et()if a.rnd(100)<=13+a.Hero.q(6)*3 then a.pay('world','hero',1600*6,'win');return a.F(d(-587),a.money(9600))end
return d(-588)end})kR('waters',{'09D','09D'},{tag='wash',y0=1850,mins=300,cost=1200,fx={mood=15,health=4,energy=30},
done={'09E','09E'}})kR('portrait',{'09F','09F'},{mins=180,cost=12000,from=480,to=960,
test=function(b)if(b.oilY or-9)>a.year()-5 then return d(-592)end end,run=function(b)b.oilY=a.year();n9(5);E.fx({mood=14});return d(-593)end})
kR('balloon',{'09I','09I'},{tag='walk',y0=1880,y1=1940,mins=180,cost=6000,from=480,to=900,run=function(b)n9(8);et()if a.rnd(100)<=8 then E.fx({health=-12},'road');return d(-595)end
E.fx({mood=26});return d(-596)end})kR('ball',{'09L','09L'},{home=true,mins=300,cost=20000,from=600,
test=function(b,c)if not b.home.own or b.home.flat then return d(-598)end
if(b.ballD or-99)>a.st.day-60 then return d(-599)end
end,run=function(b,c)b.ballD=a.st.day;n9(15);E.fx({mood=24});et()for C,g in ipairs(b.pp)do if g.town==c.id then g.rel=math.min(100,g.rel+6)end end
return d(-600)
end})kR('fountain',{'09P','09P'},{tag='walk',mins=120,cost=480000,from=480,to=900,test=function(b,c)if b.font and b.font[c.id]then return d(-602)end end,
run=function(b,c)b.font=b.font or{};b.font[c.id]=a.year();n9(40);E.fx({mood=30})a.news({'09R','09R'},c.id,E.name(b))return d(-604)
end})kR('steamer',{'09T','09T'},{tag='sea',y0=1850,mins=360,cost=3600,from=480,to=600,fx={mood=30,health=3,energy=20},meet=true,run=function()et();return d(-606)end})
aD('dacha','rest',{'09V','09V'},{tag='train',rich=true,y0=1860,mins=60,cost=3000,to=960,test=function(b)local A=a.month();if A<5 or A>6 then return d(-608)end;if b.dacha==a.year()then return d(-609)end end,
run=function(b)b.dacha=a.year();return d(-610)end})function T.shown(i)
local m=a.year()return not(i.y0 and m<i.y0 or i.y1 and m>i.y1 or i.rich and a.st.hero.cash<kF(i,E.town(),0)//2)end
aD('apply','work',{'09Z','09Z'},{mins=60,week=true,to=660,test=function(b,c,j,h)local cr
for C,y in ipairs(E.vacancies(c))do if y.plot==h.plot and y.tier==h.tier then cr=true end end
if not cr then return d(-612)end
if a.st.civ and a.st.civ.of then return d(-613)end
if b.job and b.job.town==c.id and b.job.plot==h.plot and b.job.tier==h.tier then return d(-614)end
if b.tried[E.vacancyKey(c,h)]then return d(-615)end
return E.unfit(h.tier,c,h.plot)end,run=function(b,c,j,h)local r,C,B=w.labour(c)local ev=a.Self.regard(c)*6+(B>r and 90 or 55)-(h.tier-1)*15+b.skill//3-(b.clean<30 and 30 or 0)+((b.dress or 0)>50 and 15 or 0)+E.q(5)*4+E.q(6)*2-E.marked()+(b.hasRec and 10 or 0)
+a.Rep.hire(c,h.plot)if a.rnd(100)>ev then
b.tried[E.vacancyKey(c,h)]=true
return d(-616)end
if b.job then E.lose({'09f','09f'})end
E.hire(c,h.plot,h.tier)
return a.F(d(-618),a.T(w.at(c,h.plot).name),a.T(af.tier[h.tier].name),a.money(E.pay(c,h.tier,h.plot)))
end})aD('raise','work',{'09h','09h'},{job=true,mins=30,week=true,to=660,test=function(b,c)local S=b.job
local f=w.at(c,S.plot)local d_=E.nextTier(f,S.tier)if not d_ then return d(-620)end
if a.st.day-S.asked<28 and S.asked>0 then return d(-621)end
return E.unfit(d_,c,S.plot)end,run=function(b,c)local S=b.job
local f=w.at(c,S.plot)local d_=E.nextTier(f,S.tier)
S.asked=a.st.day
if a.rnd(100)>25+(b.skill-af.tier[d_].skill)+a.Self.regard(c)*5+a.Perks.bonus('work')+a.Rep.hire(c,S.plot)//2+a.Check.q(10)*3+(a.Career and a.Career.support(b)or 0)then return d(-622)end
S.tier=d_
a.Check.cnt('promo')return a.F(d(-623),a.T(af.tier[d_].name),a.money(E.pay(c,d_,S.plot)))end})aD('quit','work',{'09m','09m'},{job=true,sure=true,
run=function()E.lose({'09n','09n'});return d(-625)end})function T.flatPrice(c,j,k)local f=w.at(c,j);return w.price(c,j)*3*k//(2*f.cap)end
function T.flatFee(c,j,k)return w.rentAt(c,j)*k//4 end
function T.sellFlat(b)local ab=b.home
if not(ab and ab.flat)then return 0 end
local c=a.st.towns[ab.town]local K=w.at(c,ab.plot)and T.flatPrice(c,ab.plot,ab.flat)*4//5 or 0
if K>0 then a.pay({c.id,'biz'},'hero',K,'sale')end
b.home=nil
return K
end
aD('rent','home',{'09o','09o'},{mins=60,cost=function(c,j)return 0 end,test=function(b,c,j,h)if not(h and w.isOpen(c,h))then return d(-627)end
if not w.roomAt(c,h)then return d(-628)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-629)end
if b.cash<w.rentAt(c,h)then return a.F(d(-630),a.money(w.rentAt(c,h)))end
end,
run=function(b,c,j,h)local f=w.at(c,h)a.pay('hero',{c.id,'biz'},w.rentAt(c,h),'rent')T.sellFlat(b)b.home={town=c.id,plot=h,rent=true,owe=0}return a.F(d(-631),a.T(f.name),a.money(w.rentAt(c,h)))
end})aD('buy_home','home',{'09u','09u'},{mins=120,week=true,to=660,test=function(b,c,j,h)if not(h and w.isOpen(c,h))then return d(-627)end
local f,g=w.at(c,h)if f.cap==0 or f.cap>8 then return d(-633)end
if w.numOf(g)>0 then return d(-634)end
if w.ownerOf(g)==2 then return d(-635)end
if b.cash<w.price(c,h)then return a.F(d(-636),a.money(w.price(c,h)))end
end,run=function(b,c,j,h)local f,g=w.at(c,h)a.pay('hero',{c.id,'biz'},w.price(c,h),'house')c.plots[h]=g|2<<16
w.touch(c)T.sellFlat(b)b.home={town=c.id,plot=h,own=true}return a.F(d(-637),a.T(f.name))
end})aD('sell_home','home',{'09+','09+'},{home=true,sure=true,mins=120,week=true,to=660,test=function(b)if not b.home.own then return d(-639)end end,run=function(b,c)local f,g=w.at(c,b.home.plot)
local K=w.price(c,b.home.plot)*4//5
a.pay({c.id,'biz'},'hero',K,'house')c.plots[b.home.plot]=g&~(3<<16)w.touch(c)b.home=nil
return a.F(d(-640),a.money(K))end})aD('leave_home','home',{'0A1','0A1'},{sure=true,
test=function(b)if not b.home then return d(-642)end
if b.home.own then return d(-643)end end,run=function(b)b.home=nil;return d(-644)end})
function T.ownHome(c)local b=a.st.hero
for j=1,#c.plots do
local f,g=w.at(c,j)if f and f.cap>0 and w.ownerOf(g)==2 and not(b.home and b.home.town==c.id and b.home.plot==j)then return j,w.isOpen(c,j)end
end
end
aD('build_home','home',{'0A5','0A5'},{tag='office',test=function()return d(-646)end,run=function()return''end})
aD('buy','own',{'0A7','0A7'},{mins=120,week=true,to=660,test=function(b,c,j,h)local f,g=w.at(c,h or 0)if not f then return d(-648)end
local aQ=w.ownerOf(g)if aQ==2 then return d(-649)end
if aQ==1 then return d(-650)end
if w.condOf(g)==0 then return d(-651)end
if w.stageOf(g)==1 then return d(-652)end
if b.cash<w.price(c,h)then return a.F(d(-653),a.money(w.price(c,h)))end
end,run=function(b,c,j,h)local f,g=w.at(c,h)a.pay('hero',{c.id,f.cap>0 and'folk'or'biz'},w.price(c,h),'house')c.plots[h]=g|2<<16
w.touch(c)
return a.F(d(-654),a.T(f.name))end})aD('sell','own',{'0AF','0AF'},{sure=true,mins=120,week=true,to=660,
test=function(b,c,j,h)local f,g=w.at(c,h or 0)if not f or w.ownerOf(g)~=2 then return d(-656)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-657)end
end,run=function(b,c,j,h)local K=w.price(c,h)*4//5
a.pay({c.id,'biz'},'hero',K,'house')c.plots[h]=c.plots[h]&~(3<<16)w.touch(c)return a.F(d(-658),a.money(K))end})aD('move_in','home',{'0AJ','0AJ'},{mins=60,
test=function(b,c,j,h)local f,g
if h then f,g=w.at(c,h)end
if not(f and f.cap>0 and w.ownerOf(g)==2)then h=T.ownHome(c)end
if not h then return d(-660)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-629)end
if not w.isOpen(c,h)then return d(-661)end
end,run=function(b,c,j,h)local f,g
if h then f,g=w.at(c,h)end
if not(f and f.cap>0 and w.ownerOf(g)==2)then h=T.ownHome(c)end
T.sellFlat(b)b.home={town=c.id,plot=h,own=true}
return d(-662)end})aD('sleep_home','sleep',{'0AN','0AN'},{home=true,run=function()E.night('home');return d(-664)end})aD('sleep_inn','sleep',{'0AP','0AP'},{tag='bed',cost=20,run=function()E.night('inn');return d(-666)end})
aD('sleep_out','sleep',{'0AR','0AR'},{run=function()E.night('street');return d(-668)end})aD('go','road',{'0AT','0AT'},{
test=function(b,c,j,h)local bs
for C,l in ipairs(J.roadsOf(c.id))do if l[1]==h.to or l[2]==h.to then bs=l end end
if not bs then return d(-670)end
local aG,dd,gP=J.leg(bs,h.mode)if not aG then return d(-671)end
if a.st.min+aG>a.DAY then return d(-672)end
if b.cash<dd then return a.F(d(-256),a.money(dd))end
gP=E.tire(gP,not h.mode.tag)
if b.energy<gP then return d(-673)end
end,run=function(b,c,j,h)local bs
for C,l in ipairs(J.roadsOf(c.id))do if l[1]==h.to or l[2]==h.to then bs=l end end
local aG,dd,gP=J.leg(bs,h.mode)a.st.min=a.st.min+aG
if dd>0 then a.pay('hero',h.mode.tag and{c.id,'gov'}or{c.id,'folk'},dd,'fare')end
b.energy=b.energy-E.tire(gP,not h.mode.tag)E.fx({food=-aG//40})b.town=h.to
b.seen[h.to]=true
return a.F(d(-674),w.name(a.st.towns[h.to]),a.span(aG))
end})end
do
local a=Sim
local d,af,J,w,E,T=a.L,a.K,a.W,a.Town,a.Hero,a.A
local _={}a.People=_
local rO={{'0AZ','0AZ'},{'0Aa','0Aa'},{'0Ab','0Ab'},{'0Ac','0Ac'},{'0Ad','0Ad'},{'0Ae','0Ae'},{'0Af','0Af'},{'0Ag','0Ag'},{'0Ah','0Ah'},{'0Ai','0Ai'},{'0Aj','0Aj'},{'0Ak','0Ak'}}
local rZ={{'0Al','0Al'},{'0Am','0Am'},{'0An','0An'},{'0Ao','0Ao'},{'0Ap','0Ap'},{'0Aq','0Aq'},{'0Ar','0Ar'},{'0As','0As'},{'0At','0At'},{'0Au','0Au'},{'0Av','0Av'},{'0Aw','0Aw'}}local nB={{'0Ax','0Ax'},{'0Ay','0Ay'},{'0Az','0Az'},{'0A+','0A+'},{'0A-','0A-'},{'0B0','0B0'},
{'0B1','0B1'},{'0B2','0B2'},{'0B3','0B3'},{'0B4','0B4'},{'0B5','0B5'},{'0B6','0B6'},{'0B7','0B7'},{'0B8','0B8'},{'0B9','0B9'},{'0BA','0BA'}}function _.name(g)if g.name then return a.T(g.name)end return a.T((g.f and rZ or rO)[g.n])..' '..a.T(nB[g.s])end
function _.full(g)if g.name then return g.name end
local i,e=(g.f and rZ or rO)[g.n],nB[g.s]return{i[1]..' '..e[1],i[2]..' '..e[2]}end
function _.pairs(g)if g.name then return g.name,{'',''}end return(g.f and rZ or rO)[g.n],nB[g.s]end
function _.MAX()return 12 end
local nD={['Отец']='Отца',['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла'}function _.cases(k,d8)if not a.ru then return k,k end
if nD[k]then return nD[k],nD[k]end
local n=k:match('^(.*)а$')if n then
local Dp=not(n:match('г$')or n:match('к$')or n:match('х$')or n:match('ж$')or n:match('ш$')or n:match('ч$')or n:match('щ$'))
return n..(Dp and'ы'or'и'),n..'у'end
n=k:match('^(.*)я$')if n then return n..'и',n..'ю'end
if d8 then return k,k end
n=k:match('^(.*)й$')or k:match('^(.*)ь$')if n then return n..'я',n..'я'end
return k..'а',k..'а'end
local function jC(c,l,ab)local R={}for j=1,#c.plots do
if w.isOpen(c,j)then
local f,g=w.at(c,j)if ab and f.cap>0 and w.numOf(g)>0 or not ab and f.jobs>0 then R[#R+1]=j end
end
end
return#R>0 and R[l%#R+1]or 0
end
function _.add(aw,og)local b=a.st.hero
if#b.pp>=_.MAX()then
local dQ
for k,p in ipairs(b.pp)do
if(og or p.rel<=aw.rel)and not(p.lt or p.kin or p.sibling or p.mate or(p.lent or 0)>0 or a.Memory and a.Memory.protected(p))and(not dQ or p.rel<b.pp[dQ].rel)then dQ=k end
end
if dQ then table.remove(b.pp,dQ)elseif not(aw.lt or aw.name)then return end
end
b.pp[#b.pp+1]=aw
return aw
end
function _.chance(c,j,aX,og)local b=a.st.hero
if a.rnd(100)>aX or not w.isOpen(c,j)then return end
local f,g=w.at(c,j)if f.cap>0 and w.numOf(g)==0 or f.cap==0 and w.staff(c,j)==0 and f.jobs==0 then return end
local l=a.rnd(100000)local aw={f=l%2==0,n=l//2%12+1,s=l//24%#nB+1,age=17+l//400%45,town=c.id,rel=10,met=a.st.day,lent=0}
for C,p in ipairs(b.pp)do if p.n==aw.n and p.s==aw.s and p.f==aw.f then return end end
if f.cap>0 then aw.home,aw.work=j,jC(c,l,false)else aw.work,aw.home=(f.jobs>0 and w.staff(c,j)>0)and j or jC(c,l,false),jC(c,l,true)end
return _.add(aw,og)
end
function _.about(g)local c=a.st.towns[g.town]local F={(g.kin==1 and d(-715)or g.kin==2 and d(-716)or'')..a.F(d(-717),g.age,w.name(c))}F[#F+1]=g.work>0 and a.F(d(-718),a.T(w.at(c,g.work).name))or d(-719)
F[#F+1]=g.home>0 and a.F(d(-720),a.T(w.at(c,g.home).name))or d(-721)if g.lent>0 then F[#F+1]=a.F(d(-722),a.money(g.lent))end
return table.concat(F,' ')end
function _.family(b,c)local l=a.hash(a.st.seed,c.id,77)local ab=jC(c,l,true)local mF=l//7%#nB+1
b.fam=mF
b.pp[1]={f=true,n=l//3%12+1,s=mF,age=38+l%9,town=c.id,rel=80,met=a.st.day,lent=0,kin=1,home=ab,work=jC(c,l//11,false)}b.pp[2]={f=false,n=l//5%12+1,s=mF,age=41+l//13%9,town=c.id,rel=80,met=a.st.day,lent=0,kin=2,home=ab,work=jC(c,l//17,false)}
if ab>0 then b.home={town=c.id,plot=ab,kin=true}end
end
local function EO(b)for C,g in ipairs(b.pp)do if g.kin then return end end
local ab=b.home
if not(ab and ab.kin)then return end
ab.kin=nil
local c=a.st.towns[ab.town]local f,g=w.at(c,ab.plot)
if f.cap<=8 and w.isOpen(c,ab.plot)then
ab.own=true
a.st.outside=a.st.outside+w.numOf(g)c.plots[ab.plot]=(g&~(255<<8))|2<<16
w.touch(c)a.news({'0BJ','0BJ'},c.id)else
ab.rent,ab.owe=true,0
a.news({'0BK','0BK'},c.id)end
end
function _.closed(c,j)for C,g in ipairs(a.st.hero.pp)do
if g.town==c.id then
if g.work==j then
g.work=0
a.news({'0BL','0BL'},0,_.pairs(g))
end
if g.home==j then g.home=jC(c,g.n+g.s,true)end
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
function _.year()local q,b=a.st,a.st.hero
for k=#b.pp,1,-1 do
local g=b.pp[k]g.age=g.age+1
local c=q.towns[g.town]if g.age>62 and a.rnd(1000)<=(g.age-60)*(g.age-60)//4 then
a.news({'0BM','0BM'},0,_.pairs(g))
if a.Archive then
if g.kin==2 then a.Archive.keep(2,g)elseif not g.kin and not g.mate and g.rel>=60 and q.day-(g.met or q.day)>=336 then a.Archive.keep(5,g)end
end
table.remove(b.pp,k)EO(b)elseif g.work==0 and g.age<60 and not g.kin then
local r,C,B=w.labour(c)if B>=r then g.work=jC(c,g.n*7+q.day,false)
else
local ar,eI
for z,p in ipairs(q.towns)do
local yT,C,yS=w.labour(p)if z~=g.town and yS-yT>(eI or 0)then ar,eI=z,yS-yT end
end
if ar then
a.news({'0BN','0BN'},0,w.pair(q.towns[ar]),_.pairs(g))
g.town=ar
g.work,g.home=jC(q.towns[ar],g.n,false),jC(q.towns[ar],g.s,true)end
end
end
end
end
local function bo(b,c,j,g)if not g or g.town~=c.id then return d(-728)end
end
T.CATS[#T.CATS+1]=nil
local aD=function(z,ah,c)c.id,c.cat,c.name=z,'people',ah
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,c.from or 0,c.to or a.DAY+1
T.list[#T.list+1]=c;T.by[z]=c
end
local function rl(g,v)if v>0 then
v=math.max(1,v+E.q(5))local b=a.st.hero
local cU=b.traits
if cU and((a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))or(cU.foreign and b.shifts<156))then v=math.max(1,v*6//10)end
end
g.rel=a.clamp(g.rel+v,0,100);g.last=a.st.day end
aD('talk',{'0BP','0BP'},{mins=45,fx={mood=4},
test=function(b,c,j,g)local aj=bo(b,c,j,g)if aj then return aj end
if g.last==a.st.day then return d(-730)end
end,run=function(b,c,j,g)rl(g,4);return a.F(d(-731),_.name(g))end})
aD('treat',{'0BS','0BS'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=function(b,c,j,g)local aj=bo(b,c,j,g)if aj then return aj end
if g.last==a.st.day then return d(-730)end
end,run=function(b,c,j,g)rl(g,10);return a.F(d(-733),_.name(g))end})aD('stay',{'0BU','0BU'},{test=function(b,c,j,g)local aj=bo(b,c,j,g)if aj then return aj end
if g.home==0 or not w.isOpen(c,g.home)then return d(-735)end
if g.rel<40 then return d(-736)end
end,run=function(b,c,j,g)rl(g,-4);E.night('friend');return a.F(d(-737),_.name(g))end})aD('tip',{'0BY','0BY'},{mins=20,
test=function(b,c,j,g)local aj=bo(b,c,j,g)if aj then return aj end
if g.work==0 or not w.isOpen(c,g.work)then return d(-739)end
if g.rel<30 then return d(-736)end
end,run=function(b,c,j,g)local f=w.at(c,g.work)for C,y in ipairs(E.vacancies(c))do
if y.plot==g.work and not E.unfit(y.tier,c,y.plot)then
b.tried[E.vacancyKey(c,y)]=nil
return a.F(d(-740),a.T(f.name),a.Work.title(c,y.plot,y.tier))
end
end
return a.F(d(-741),a.T(f.name))end})aD('borrow',{'0Bc','0Bc'},{mins=20,test=function(b,c,j,g)local aj=bo(b,c,j,g)if aj then return aj end
if g.lent>0 then return d(-743)end
if g.rel<60 then return d(-744)end
if g.work==0 then return d(-745)end
end,run=function(b,c,j,g)a.pay({c.id,'folk'},'hero',200,'loan');g.lent,g.lentDay=200,a.st.day
return a.F(d(-746),_.name(g))end})aD('repay',{'0Bh','0Bh'},{mins=20,test=function(b,c,j,g)local aj=bo(b,c,j,g)if aj then return aj end
if g.lent==0 then return d(-748)end
if b.cash<g.lent then return d(-226)end
end,run=function(b,c,j,g)a.pay('hero',{c.id,'folk'},g.lent,'loan');g.lent=0;rl(g,5)if a.Memory then a.Memory.remember(g,'paid');a.Self.deed('honest')end
return d(-749)
end})end
do
local a=Sim
local d,T,E,w=a.L,a.A,a.Hero,a.Town
local ak={}a.Day=ak
local function f3(z,j,h)return(T.run(T.by[z],j,h))end
function ak.one()local q,b=a.st,a.st.hero
local c=E.town()if b.job and b.job.town==c.id and not b.ill and a.weekday()<=6 then f3('shift')end
if b.dead then return end
if b.stock<3 then f3('buy_food',a.Plan and a.Plan.market(c))end
if b.food<40 and b.stock==0 then if not f3('meal')then f3('snack')end end
if b.clean<30 then f3('wash')end
if b.dead then return end
if a.Plan and not b.ill then a.Plan.evening(b,c)end
if b.dead then return end
if not f3('sleep_home')then
local bM=false
for C,g in ipairs(b.pp)do if not bM and f3('stay',nil,g)then bM=true end end
if not bM and not f3('sleep_inn')then f3('sleep_out')end
end
end
end

end}
