return{function(...)
do
Sim={ver='0.37.0',ru=true}local a=Sim
function a.clamp(y,i,e)if y<i then return i elseif y>e then return e end return y end
function a.memKB()local aa,y=pcall(function()return ctx.gc:count()end)if aa and type(y)=='number'then return math.floor(y/1024)end
return collectgarbage and math.floor(collectgarbage('count'))or 0
end
function a.collect()if not pcall(function()ctx.gc:collect()end)and collectgarbage then collectgarbage()end
end
local fq=0
function a.room()if a.FULL and a.memKB()>a.clamp(fq+a.SLACK,a.FULL,a.LAST)then
a.collect()a.coldTrim(a.FULL-a.GAP,true)fq=a.memKB()
end
end
local vH,lr,sG='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local pP={}for j=1,#vH do pP[vH:byte(j)]=j-1 end
local function q1(n,j,k)local y=0
for f=j,j+k-1 do y=y*64+pP[n:byte(f)]end
return y
end
local function wp(lI,k)
local j=k//8*20+1
local df=q1(lI,j,4)j=j+4
local dg=j+(k%8)*2
for f=j,dg-1,2 do df=df+pP[lI:byte(f)]*64+pP[lI:byte(f+1)]end
return df,df+q1(lI,dg,2)end
local function pJ(e)if e.rd then pcall(e.rd.close,e.rd)end
e.rd,e.block,e.buf=nil,nil,nil
end
local function wf(ah)a.room()local lI=ctx.package:read(ah..'idx.txt')if type(lI)~='string'then error('no index: '..ah,0)end
return{name=ah,idx=lI,cache={},n=0}end
local function Fq(hC,df)if hC:seek(df)==false then return end
return hC:read_line()
end
local function nd(e,k)local nT=k//512
local df,dg=wp(e.idx,k)if e.block~=nT then
pJ(e)e.start=wp(e.idx,nT*512)e.file=e.name..nT..'.txt'a.room()local g=ctx.package
if g.open_text then
local aa,hC=pcall(g.open_text,g,e.file)
if aa and hC then e.rd=hC end
end
e.block=nT
end
df,dg=df-e.start,dg-e.start
if e.rd then
local aa,az=pcall(Fq,e.rd,df)if aa and type(az)=='string'then
az=az:gsub('[\r\n]+$','')if#az==dg-df-1 then return az end
end
pJ(e)a.collect()
end
if not e.buf then
e.block=nil
a.room()local sp=ctx.package:read(e.file)if type(sp)~='string'or#sp<dg then error('cannot read '..e.file,0)end
e.buf,e.block=sp,nT
end
if e.buf:byte(dg)~=10 then
pJ(e)error('bad record '..k..' in '..e.file,0)
end
return e.buf:sub(df+1,dg-1)end
local function sg(k,oA)local e
if oA then
if not sG then sG=wf('decks')end
e=sG
else
local ah=a.ru and'ru'or'en'if not lr or lr.name~=ah then
if lr then pJ(lr);lr=nil;a.collect()end
a.bankMode=ctx.package.open_text and'line'or'whole'
lr=wf(ah)end
e=lr
end
local n=e.cache[k]if n then return n end
n=nd(e,k)if n:find('\1',1,true)then n=n:gsub('\1','\n')end
if oA then return n end
if e.n>=64 then e.cache,e.n={},0 end
e.cache[k],e.n=n,e.n+1
return n
end
local function qF(n,j)local o=n:sub(j,j)
if o=='@'then
local d0=n:sub(j+1,j+4)return{d0,d0},j+5
end
if o=='{'then
local b,k={},0
j=j+1
while true do
o=n:sub(j,j)if o=='}'then return b,j+1 end
if o=='='then
local f,y
f,j=qF(n,j+1)y,j=qF(n,j)b[f]=y
else
local y
y,j=qF(n,j)k=k+1;b[k]=y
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
local ug,fD,iR={},{},1
local mg={}mg.__index=mg
function mg:index(f)if self.raw then return self.raw[f]~=nil and f or nil end
if type(f)=='number'then return f end
if self.keys and type(f)=='string'and not f:find('[|:]')then
local C,dg=self.keys:find('|'..f..':',1,true)
if dg then return q1(self.keys,dg+1,2)end
end
end
function mg:get(f,GE)if self.raw then return self.raw[f]end
local j=self:index(f)if not j or j<1 or j>self.total then return nil end
local I=self.base+j-1
local y=ug[I]if y then return y end
y=qF(sg(I,true),1)
if GE then return y end
if fD[iR]then ug[fD[iR]]=nil end
fD[iR],ug[I],iR=I,y,iR%20+1
return y
end
function a.data(aI,k,fe,e3)if type(aI)=='table'then return setmetatable({raw=aI,n=#aI},mg)end
return setmetatable({base=aI,n=k,total=fe,keys=e3},mg)
end
local function Cf(cy)return sg(q1(cy,1,3))end
function a.L(i,e)local n
if a.ru then n=i or e else n=e or i end
if type(n)=='number'then return n<0 and sg(-n)or tostring(n)end
if type(n)=='string'and n:find('\11',1,true)then return(n:gsub('\11(...)',Cf))end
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
function a.risk(k)local bP=a.st and a.st.level
return bP==1 and k//2 or bP==3 and(k*5+3)//4 or k
end
function a.rnd(k)local q=a.st
local l=(q.rng%127773)*16807-(q.rng//127773)*2836
if l<=0 then l=l+2147483647 end
q.rng=l
return 1+l%k
end
a.DAY=960
local Bk={{'001','001'},{'002','002'},{'003','003'},{'004','004'},{'005','005'},{'006','006'},
{'007','007'},{'008','008'},{'009','009'},{'00A','00A'},{'00B','00B'},{'00C','00C'}}local BW={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}function a.year()return a.st.y0+a.st.day//336 end
function a.month()return a.st.day%336//28+1 end
function a.weekday()return a.st.day%7+1 end
function a.weekdayName()return a.T(BW[a.weekday()])end
function a.week()return a.st.day%336//7+1 end
function a.winter()local A=a.month();return A==12 or A<=2 end
function a.dateText()
local q=a.st
return a.weekdayName()..' '..(q.day%28+1)..' '..a.T(Bk[a.month()])..' '..a.year()end
function a.clock(L)L=L or a.st.min;return string.format('%d:%02d',6+L//60,L%60)end
function a.span(L)if L<60 then return L..a.L(' мин',' min')end
if L%60==0 then return L//60 ..a.L(' ч',' h')end
return L//60 ..a.L(' ч ',' h ')..L%60 ..a.L(' мин',' min')end
local function zr(y,h)if h==10000 or not y then return y end return y//10000*h+y%10000*h//10000 end
function a.px(y)return zr(y,a.st and a.st.px or 10000)end
function a.wx(y)return zr(y,a.st and a.st.wx or 10000)end
function a.money(o)local ys=o<0
if ys then o=-o end
local n=o>=1000000 and tostring(o//100)or string.format('%d.%02d',o//100,o%100)return(ys and'-$'or'$')..n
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
local qd={}function a.on(a0,a3)if a0=='clear'then a.on('load',a3);a0='drop'end
qd[a0]=qd[a0]or{}table.insert(qd[a0],a3)end
function a.fire(a0,...)local P=qd[a0];if P then for f=1,#P do P[f](...)end end end
function a.note(au)a.said=au end
function a.cap(n)local o=utf8.codepoint(n,1)local k=utf8.offset(n,2)or#n+1
if o>=0x430 and o<=0x44F or o>=97 and o<=122 then o=o-32 elseif o==0x451 then o=0x401 end
return utf8.char(o)..n:sub(k)end
function a.lower(n)local o=utf8.codepoint(n,1)local k=utf8.offset(n,2)or#n+1
if o>=0x410 and o<=0x42F or o>=65 and o<=90 then o=o+32 elseif o==0x401 then o=0x451 end
return utf8.char(o)..n:sub(k)end
function a.pay(aW,at,K,aL)if K==0 then return end
local q=a.st
local function bk(i,v)if i=='hero'then q.hero.cash=q.hero.cash+v
elseif i=='bank'then q.hero.bank=q.hero.bank+v
elseif i=='world'then
local r=q.world+v
if r>=1000000000 then r=r-1000000000;q.worldBig=q.worldBig+1
elseif r<0 then r=r+1000000000;q.worldBig=q.worldBig-1 end
q.world=r
else local b=q.towns[i[1]];b[i[2]]=b[i[2]]+v end
end
bk(aW,-K);bk(at,K)if a.Funds and(aW=='hero'or aW=='bank'or at=='hero'or at=='bank')then
a.Funds.record(q,aW,at,K,aL)end
local e=q.book
local fq=aL..'_c'local o=(e[fq]or 0)+K
e[aL]=(e[aL]or 0)+o//100
e[fq]=o%100
end
end
do
local a=Sim
local jB=...a.coldEnv={}local ds,pn={},nil
local bV,s_=0,false
local aa,sq=pcall(string.packsize,'T')a.WIDE=aa and sq==8 and 145 or 100
function a.pool(fo)local function ad(k)return k*fo//2048*a.WIDE//100 end
a.POOL=fo
a.COLD,a.HARD=ad(1280),ad(1420)
a.FULL,a.GAP=ad(1420),150*a.WIDE//100
a.LAST,a.SLACK=ad(1520),80*a.WIDE//100
a.ONE=60*a.WIDE//100
if a.U then a.U.TIGHT=ad(1470)end
end
a.pool(2048)function a.measure()local Bl,vC,t6=4600*a.WIDE//100,48,{}a.collect()local fo=a.memKB()while fo<Bl and pcall(function()t6[#t6+1]=string.rep(' ',vC*1024)end)do fo=fo+vC end
t6=nil
a.collect()a.pool(a.clamp(fo*100//a.WIDE,2048,4600))end
a.coldReads=0
a.hits={}local function j5(cl,fo)while bV>cl and fo>0 do
local ax
for f,b in pairs(ds)do if not ax or b.at<ds[ax].at then ax=f end end
ds[ax]=nil
bV,fo=bV-1,fo-a.ONE
end
end
local fq=0
function a.coldTrim(eJ,kQ)eJ=eJ or a.COLD
local jX=eJ
if not kQ and eJ>0 then jX=a.clamp(fq+a.SLACK,eJ,a.LAST)end
if not pn or bV==0 or s_ or a.memKB()<=jX then return end
s_=true
if not kQ then a.collect()end
local fo=a.memKB()if fo>eJ then j5(eJ==0 and 0 or fo>a.HARD and 1 or kQ and 2 or 4,fo-eJ);a.collect()end
fq=a.memKB()s_=false
end
local function p_(j7)a.ov=nil
local C,bH=jB(j7)local b=a.ov
a.ov=nil
return b,bH
end
local function fA(j7)
if pn==nil then pn=p_(0)~=nil and p_(0)~=nil end
a.coldTrim()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e,4000)end
local b,bH=p_(j7)if not b and pn then j5(0,1<<20);a.collect();b,bH=p_(j7)end
if not b then error('cannot read c'..j7..': '..tostring(bH),0)end
a.coldReads=a.coldReads+1
ds[j7],b.at=b,0
bV=bV+1
return b
end
function a.cold(z)return function(...)local b=ds[z>>8]or fA(z>>8)b.at=a.coldReads
return b[z&255](...)end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local af={list={},by={},tag={}}a.K=af
local sJ={__index={cap=0,jobs=0,pop=0,per=0,max=1,from=0,tiers='1'}}local function M(z,ah,ej,b)b.id,b.name,b.cat=z,ah,ej
setmetatable(b,sJ)local k=#af.list+1
if af.by[z]then error('duplicate id '..z)end
af.list[k],af.by[z]=b,k
for cL in(b.tags or''):gmatch('%S+')do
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
af.weeks=zCc(4414);
local Be={hut={{{'00K','00K'},100},{{'018','018'},100},{{'019','019'},105},{{'01A','01A'},85},{{'01B','01B'},110}},house={{{'00L','00L'},100},{{'01C','01C'},125},{{'01D','01D'},110},
{{'01E','01E'},95}},rows={{{'01F','01F'},100},{{'01G','01G'},80},{{'01H','01H'},120},{{'01I','01I'},105}},tenement={{{'00N','00N'},100},{{'01J','01J'},115},
{{'01K','01K'},105},{{'01L','01L'},85}},block={{{'00O','00O'},100},{{'01M','01M'},115},{{'01N','01N'},95}},}for z,R in pairs(Be)do
local aI=af.list[af.by[z]]
aI.var={}for y,P in ipairs(R)do
aI.var[y]=setmetatable({name=P[1],pct=P[2],rent=aI.rent*P[2]//100,v=y},{__index=aI})end
end


end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,a6=a.L,a.hash
local J={w=30,h=20,KM=5,TOWNS=24}local nL={{20,13,12},{26,17,18},{30,20,24}}J.size=zCc(5922);
function J.sizeOf(k)return nL[k]end
a.W=J
local ky={{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},{'01X','01X'},
{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},{'01h','01h'},
{'01i','01i'},{'01j','01j'},{'01k','01k'},{'01l','01l'}}J.NAMES=ky
function J.idx(h,m)return m*J.w+h+1 end
function J.xy(j)j=j-1;return j%J.w,j//J.w end
local A_={{1,0},{0,1},{-1,1},{-1,0},{-1,-1},{0,-1}}local nI={{1,0},{1,1},{0,1},{-1,0},{0,-1},{1,-1}}
function J.side(j,v)local h,m=J.xy(j)local D=(m%2==0 and A_ or nI)[v]local ep,cK=h+D[1],m+D[2]if ep>=0 and ep<J.w and cK>=0 and cK<J.h then return cK*J.w+ep+1 end
end
J.near=zCc(3857);
function J.dist(i,e)local b6,ch=J.xy(i);local ba,a8=J.xy(e)local Cc,Co=b6-(ch-ch%2)//2,ba-(a8-a8%2)//2
local wY,wZ=Cc-Co,ch-a8
return(math.abs(wY)+math.abs(wZ)+math.abs(wY+wZ))//2
end
local c3={s='w',l='w',p='p',a='p',f='f',h='h',H='h',m='h'}function J.raw(j)return a.st.land:sub(j,j)end
function J.land(j)return c3[a.st.land:sub(j,j)]end
J.free=zCc(3858);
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
function J.around(b,M)local k,bI=0,{}for C,o in ipairs(b.cells)do
for v=1,6 do
local j=J.side(o,v)if j then
if not bI[j]and J.land(j)==M and not J.owner(j)then bI[j]=true;k=k+1 end
if M=='w'and J.river(o,j)then k=k+1 end
end
end
end
return k
end
local eU=zCc(3865);
local Eg=zCc(3866);
local tk=zCc(3867);
local wM=zCc(3868);
local Ej=zCc(3869);
local Bv={4,3,3,3,2,2,2,2,2,2,2,2}
local q2=zCc(3870);
local rY={p=3,a=3,f=4,h=6,H=7,m=15}
local zM=zCc(3859);
local Ek=zCc(3871);
local D1=zCc(3872);
local Ei=zCc(3873);
J.MODES={{id='foot',name={'01m','01m'},per=15,add=0,fare=0,tire=4},
{id='cart',name={'01n','01n'},per=6,add=20,fare=2,tire=1},{id='bus',name={'01o','01o'},per=2,add=20,fare=3,tire=1,tag='bus',from=1928},{id='train',name={'01p','01p'},per=1,add=30,fare=4,tire=1,tag='train',rail=true},
}function J.leg(bs,bP)local G=a.st.towns
if bP.from and a.year()<bP.from then return end
if bP.rail and bs[4]~=1 then return end
if bP.tag and not(a.Town.has(G[bs[1]],bP.tag)and a.Town.has(G[bs[2]],bP.tag))then return end
local bS=bs[3]local c6=bP.rail and a.Trade and a.Trade.pass(bs[1],bs[2])
return bS*bP.per+bP.add,c6 and 0 or bS*bP.fare,bS*bP.tire//10
end
function J.roadsOf(z)local t=J.graph
if not t then
t={}for C,l in ipairs(a.st.roads)do
t[l[1]]=t[l[1]]or{};t[l[2]]=t[l[2]]or{}table.insert(t[l[1]],l);table.insert(t[l[2]],l)end
J.graph=t
end
return t[z]or{}end
J.route=zCc(5674);
local zb,za,c0 zZz.za0=za;zZz.c01=c0;zZz.zb2=zb;
J.reach=zCc(3594);
J.nearest=zCc(4104);
J.NATIONS={{'01q','01q'},{'01S','01S'},{'01r','01r'},{'01s','01s'},{'01t','01t'},{'01u','01u'}}
local Eh=zCc(3874);
function J.nat(j)local A=a.st.nat;return A and(A:byte(j)-48)or 1 end
function J.natOf(b)return b.nat or 1 end
function J.natName(f)return a.T(J.NATIONS[(f+a.st.seed)%#J.NATIONS+1])end
J.make=zCc(5923);

Sim.coldEnv[3587]=function()return J,a,zZz end
Sim.coldEnv[3843]=function()return J,a,a6,eU,rY,tk,wM,zM end
Sim.coldEnv[4099]=function()return J,a end
Sim.coldEnv[5635]=function()return J,a end
Sim.coldEnv[5891]=function()return Bv,D1,Eg,Eh,Ei,Ej,Ek,J,a,a6,ky,nL,q2,zM,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,a6,af,J=a.L,a.hash,a.K,a.W
local w={cache={}}a.Town=w
local gx,ry,kz=0,1,2
local function DY(g)return g&63 end
local function ip(g)return g>>6&3 end
local function h9(g)return g>>8&255 end
local function iC(g)return g>>18&15 end
local function qZ(g,o)return g&~(15<<18)|o<<18 end
local function bn(M,cb,hb,ib,a2)return M|cb<<6|hb<<8|(ib or 0)<<16|(a2 or 10)<<18 end
w.kindOf,w.stageOf,w.numOf,w.condOf,w.setCond=DY,ip,h9,iC,qZ
function w.ownerOf(g)return g>>16&3 end
function w.wardOf(j)return(j-1)//36+1 end
function w.wardAt(b,dv)for v,o in ipairs(b.cells)do if dv==o then return v end end
end
function w.name(b)return a.T(J.NAMES[b.n])end
function w.pair(b)return J.NAMES[b.n]end
function w.touch(b)w.cache[b.id]=nil end
function w.scan(b)local o=w.cache[b.id]if o then return o end
o={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},up={}}local R,k,cq=af.list,o.n,o.up
for j=1,#b.plots do
local g=b.plots[j]local M=g&63
if M==0 then o.free=o.free+1
else
local cb=g>>6&3
if cb==ry then cq[M]=(cq[M]or 0)+1
elseif cb==kz then if g>>18&15==0 then o.ruins=o.ruins+1 else o.shut=o.shut+1 end end
if cb==gx then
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
function w.has(b,cL)local k=w.scan(b).n
for C,M in ipairs(af.tag[cL]or{})do if k[M]then return true end end
return false
end
function w.find(b,cL)local F,dF={},{}for C,M in ipairs(af.tag[cL]or{})do dF[M]=true end
for j=1,#b.plots do
local g=b.plots[j]if dF[g&63]and g>>6&3==gx then F[#F+1]=j end
end
return F
end
function w.at(b,j)local g=b.plots[j]or 0
local f=af.list[g&63]if f and f.var then f=f.var[a.hash(a.st.seed,b.id*43+j,841)%1000%#f.var+1]end
return f,g
end
function w.isOpen(b,j)local g=b.plots[j];return g and g&63>0 and g>>6&3==gx end
function w.rail(b)for C,l in ipairs(J.roadsOf(b.id))do if l[4]==1 then return true end end
return false
end
function w.class(b)local g=w.pop(b)if b.id==1 then return d(-121)end
return g<150 and d(-122)or g<1500 and d(-123)or d(-124)end
function w.labour(b)local o=w.scan(b)local r=o.res*2//5
return r,r<o.jobs and r or o.jobs,o.jobs
end
w.staff=zCc(5407);
function w.roomAt(b,j)if not w.isOpen(b,j)then return false end
local f,g=w.at(b,j)if f.cap==0 or w.ownerOf(g)==2 then return false end
if h9(g)<f.cap then return true end
return a6(a.st.seed,a.st.day//7,b.id*1000+j,41)%100<f.cap
end
function w.wage(b,aI)local r,C,B=w.labour(b)return aI*(B>r and 110 or r-B>r//10 and 90 or 100)//100
end
function w.rent(b,f,j)local o=w.scan(b)local eK=o.cap-o.res
local a2=j and iC(b.plots[j])or 8
return a.px(f.rent*(eK<o.cap//20 and 130 or eK>o.cap//4 and 85 or 100)//100*(60+a2*5)//100)end
function w.rentAt(b,j)return w.rent(b,w.at(b,j),j)end
function w.rooms(b,ac)local ar,qn={}for j=1,#b.plots do
if w.roomAt(b,j)and not(ac and ac.town==b.id and ac.plot==j)then
local z=w.at(b,j).id
local cQ=w.rentAt(b,j)if not ar[z]or cQ<w.rentAt(b,ar[z])then ar[z]=j end
if not qn or cQ<qn then qn=cQ end
end
end
return ar,qn
end
function w.land(b)return a.px(4000+w.scan(b).res*2)end
function w.spot(b,j)return 100 end
w.price=zCc(5924);
w.fix=zCc(5925);
function w.cost(b,f)return af.cost(f)end
w.yield=zCc(5926);
local g3=zCc(3860);
local bD=zCc(3861);
local El=zCc(3875);
function w.build(b,M,by,ib,ad)local f=af.list[M]local j=ad or bD(b,f)or f.cat~='home'and ib~=2 and El(b)
if not j then return end
b.plots[j]=by and bn(M,gx,0,ib or(f.pub and 1 or 0),4+a6(a.st.seed,b.id,j,61)%7)or bn(M,ry,af.weeks(f),ib or(f.pub and 1 or 0))w.touch(b)return j
end
w.close=zCc(2305);
w.settle=zCc(3862);
w.leave=zCc(3876);
local function kr(b,f,bE)if f.id=='clinic'and b.projects and(b.projects.clinic or b.projects.gift)then bE=math.max(bE,f.pop)end
if f.cat=='home'or f.cat=='prod'then return nil end
if f.from>a.year()or bE<f.pop then return 0 end
if f.need=='rail'and not w.rail(b)then return 0 end
if f.need=='water'and J.around(b,'w')==0 then return 0 end
local k=1+(f.per>0 and(bE-f.pop)//f.per or 0)return k>f.max and f.max or k
end
local function DJ(b,bE)local av=bE<150 and 1 or bE<600 and 2 or bE<2000 and 3 or 4
if bE>=2500 and a.year()>=af.list[af.by.block].from then av=5 end
local l=a6(a.st.seed,b.id,w.scan(b).cap,33)%10
local M=l<5 and av or l<8 and av-1 or av-2
return M<1 and 1 or M,av
end
local zd=zCc(3877);
local zJ=zCc(5927);
local function aq(b,o,u)
local z,aA=b.id,a.pay
local gF,eE,e1={z,'folk'},{z,'biz'},{z,'gov'}if o.jobs==0 then return end
local a1=a.Towns
local y0,y_,uI=o.pub*u//o.jobs,o.prod*u//o.jobs,o.trade*u//o.jobs
local eQ=u*500
if eQ>b.folk then eQ=b.folk>0 and b.folk or 0 end
local Dd=(o.n[af.by.farm]or 0)*af.list[af.by.farm].jobs+(o.n[af.by.fishery]or 0)*af.list[af.by.fishery].jobs
local oa=Dd*u//o.jobs*1500
local lB=o.res*80
if lB>eQ*2//5 then lB=eQ*2//5 end
if oa>lB then oa=lB end
aA(gF,eE,oa,'food')
local c0=a1 and a1.market(b)or 100
aA('world',eE,(y_*1500-oa)*c0//100,'export')aA(eE,gF,(u-y0)*620,'wages')aA(e1,gF,y0*620,'wages')local wQ=a1 and a1.tax(b)or 10
aA(gF,e1,u*620*wQ//100,'tax')aA(eE,e1,(y_*400+uI*200)*wQ//100,'tax')
local fF=a1 and a1.stateAcc and a1.stateAcc(b)if fF then aA(gF,fF,u*620*a1.ntax(b)//100,'state')end
eQ=eQ-oa
local bo=eQ*13//20
if bo>uI*2000 then bo=uI*2000 end
bo=bo*(a1 and a1.trade and a1.trade(b)or 100)//100
aA(gF,eE,bo,'trade')
aA(gF,'world',eQ-bo,'import')aA(e1,'world',o.halls*200,'upkeep')aA(eE,'world',o.shops*150,'upkeep')if b.gov<0 then
if fF and a1.canLend(b,-b.gov)then aA(fF,e1,-b.gov,'subsidy')else aA('world',e1,-b.gov,'subsidy')end
end
if b.biz<0 then aA('world',eE,-b.biz,'credit');b.red=(b.red or 0)+1 end
local av=o.res*2500+100000
if b.gov>av then aA(e1,fF or'world',b.gov-av,'remit')end
av=o.jobs*3000+50000
if b.biz>av then aA(eE,'world',b.biz-av,'dividend')end
av=o.res*1500+10000
if b.folk>av then aA(gF,'world',b.folk-av,'savings')end
end
local ul=zCc(5192);
local function v2(b,o,dI,eK)local M,av=DJ(b,o.res+eK)
if not dI then
for dT=av,1,-1 do if ul(b,dT)then return af.list[dT].cap end end
if(o.up[M]or 0)>0 then return end
end
local al=w.cost(b,af.list[M])*3//5
if not dI and b.folk<al then return end
local ax,ab=o.cap,0
local l5=o.free<=#b.plots//10 and#b.cells>=(b.id==1 and 4 or 2)
if l5 and zd(b,av)then ab=w.scan(b).cap-ax
elseif not w.build(b,M,dI)then
if not zd(b,av)then return end
ab=w.scan(b).cap-ax
elseif dI then ab=af.list[M].cap end
if not dI then a.pay({b.id,'folk'},'world',al,'build')end
return ab
end
function w.week(b,dI)local hs=false
local D6=w.scan(b).res>0 and not(a.Towns and a.Towns.gone(b))for j=1,#b.plots do
local g=b.plots[j]local cb=g>>6&3
local aQ=a.st.self
if cb==ry and not(aQ and aQ.t==b.id and aQ.i==j and w.ownerOf(g)==2)then
local bi=h9(g)-1
if bi<=0 then
b.plots[j]=bn(g&63,gx,0,w.ownerOf(g),10);hs=true
if w.ownerOf(g)==2 then a.news({'01z','01z'},b.id)elseif not dI then a.news({'01+','01+'},b.id,w.pair(b),af.list[g&63].name)end
else b.plots[j]=g-256 end
w.touch(b)elseif cb==kz and g&63>0 then
local k,a2,aQ=h9(g)+1,iC(g),w.ownerOf(g)if a2>0 and k>=12 then
b.plots[j]=bn(g&63,kz,0,aQ,a2-1);w.touch(b)elseif a2==0 and k>=250 then
if aQ~=2 and D6 then b.plots[j]=0;w.touch(b)end
else b.plots[j]=g+256 end
end
end
local o=w.scan(b)local r,u,B=w.labour(b)b.emp=u
if not dI then aq(b,o,u)end
if r>B then
local iF=r-B-(dI and 0 or r//20)if iF>0 then w.leave(b,dI and iF*5//2 or iF*5//8+1);hs=true end
elseif B>r then
local bL=(B-r)*5//2+1
local eK=o.cap-o.res-(o.cap//12+2)local uL=0
while eK<bL and uL<(dI and 40 or 1)do
uL=uL+1
local ab=v2(b,o,dI,eK)if not ab then break end
eK=eK+ab
o=w.scan(b)hs=true
end
local kL=bL<eK and bL or eK
if kL<0 then kL=0 end
kL=kL*(w.pull and w.pull(b)or 100)//100
if not dI and kL>o.res//40+3 then kL=o.res//40+3 end
if kL>0 and w.settle(b,kL)>0 then hs=true end
end
o=w.scan(b)if o.cap-o.res<o.cap//12+2 and v2(b,o,dI,o.cap-o.res)then hs=true end
o=w.scan(b)
if not dI and o.cap-o.res>o.cap//4 and(a.st.day//7+b.id)%4==0 then
for M=1,5 do
local j=(o.n[M]or 0)>0 and zJ(b,M,true)if j and o.cap-o.res-af.list[M].cap>o.cap//5 then w.close(b,j,'empty');hs=true;break end
end
end
if not dI and o.res>0 and not w.has(b,'food')and(o.n[af.by.farm]or 0)+(o.up[af.by.farm]or 0)==0 then
if ul(b,af.by.farm)or w.build(b,af.by.farm)then hs=true end
end
local aW,at=1,#af.list
if not dI then b.turn=b.turn%#af.list+1;aW,at=b.turn,b.turn end
for M=aW,at do
local f=af.list[M]local dF=kr(b,f,o.res)if dF then
local cs=o.n[M]or 0
local fK=cs+(o.up[M]or 0)if dF>fK then
local al=w.cost(b,f)local aw=f.pub and'gov'or'biz'if dI then
if w.build(b,M,true)then hs=true end
elseif ul(b,M)then
a.pay({b.id,aw},'world',b[aw]>al//4 and al//4 or 0,'repair');hs=true
elseif f.pub and b.gov>=al//2 then
if w.build(b,M)then
a.pay('world',{b.id,'gov'},al//2,'grant');a.pay({b.id,'gov'},'world',al,'build');hs=true
end
elseif not f.pub and b[aw]>=al then
if w.build(b,M)then a.pay({b.id,aw},'world',al,'build');hs=true end
end
elseif cs>0 and kr(b,f,o.res*5//4)<cs then
local j=zJ(b,M)if j then
w.close(b,j,'few')if not dI then a.news({'01-','01-'},b.id,w.pair(b),f.name)end
hs=true
end
end
o=w.scan(b)end
end
return hs
end
w.year=zCc(5928);
w.found=zCc(3863);

Sim.coldEnv[2308]=function()return a,bn,h9,iC,kz,w end
Sim.coldEnv[3844]=function()return J,a,a6,af,bn,g3,gx,h9,iC,ip,kz,qZ,w end
Sim.coldEnv[5124]=function()return bn,gx,iC,ip,kz,w end
Sim.coldEnv[5380]=function()return w end
Sim.coldEnv[5892]=function()return J,a,a6,af,gx,h9,iC,ip,kz,qZ,w end
end
do local zCc,zZz=Sim.cold,{}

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
function E.fx(an,aL)local c=a.st.hero
for f,v in pairs(an)do
local av=f=='health'and E.top()or 100
if f=='health'and v<0 and a.st.level==1 and v>-100 then v=-math.max(1,-v*3//4)end
local y=V(c[f]+v,0,av)
if f=='health'and y<c.health then
aL=aL or'ill'c.hurt[aL]=(c.hurt[aL]or 0)+c.health-y
if a.Legacy then a.Legacy.loss(c,aL,c.health-y)end
end
c[f]=y
end
end
E.POINTS,E.TOP=24,7
E.STATS={{{'029','029'},{'02A','02A'}},
{{'02B','02B'},{'02C','02C'}},{{'02D','02D'},{'02E','02E'}},{{'02F','02F'},{'02G','02G'}},{{'02H','02H'},{'02I','02I'}},
{{'02J','02J'},{'02K','02K'}},}E.marked=zCc(5902);
function E.q(j)local c=a.st.hero;return(c.stats and c.stats[j]or 4)-4 end
function E.tire(k,g5)if k<=0 then return k end
local v=E.q(2)+(g5 and E.q(1)or 0)local c=a.st.hero
if g5 and a.BodyParts.works(c,'legs')>=1 and not(c.things and c.things[15])then k=k*3//2 end
return math.max(1,k*(10-v)//10)end
function E.name(c)c=c or a.st.hero
if c.name then return c.name end
if not c.n then return d(-149)end
return a.People.name({f=c.sex==2,n=c.n,s=c.s})end
E.new=zCc(3878);
function E.rumour(b)local ar,eK
for C,l in ipairs(J.roadsOf(b.id))do
local p=a.st.towns[l[1]==b.id and l[2]or l[1]]local r,C,B=w.labour(p)local k=B-r+#E.vacancies(p)if k>(eK or 0)then ar,eK=p,k end
end
return ar
end
local vP={60,25,10,5}local function yR(f,bJ)local K=0
for o in f.tiers:gmatch('%d')do K=K+vP[tonumber(o)]end
local k=f.jobs*vP[bJ]//K
return k>0 and k or 1
end
function E.pay(b,bJ,bn)local k=w.wage(b,af.tier[bJ].pay)
if bn and a.Work and a.Work.payPct then k=k*a.Work.payPct(b,bn,bJ)//100 end
return k
end
function E.post(c)local X=a.st.civ and a.st.civ.of
if X and a.st.towns[X.c]then return a.F(d(-150),w.name(a.st.towns[X.c]))end
local B=c.job
if B then return a.Work.title(a.st.towns[B.town],B.plot,B.tier)end
end
function E.works(c)return c.job~=nil or(a.st.civ and a.st.civ.of)~=nil end
E.leads=zCc(5889);
E.vacancyKey=zCc(5890);
a.on('load',zCc(5929))E.nextTier=zCc(5930);
function E.vacancies(b)local q,F=a.st,{}local o=w.scan(b)if o.vacWeek==q.day//7 then return o.vac end
o.vac,o.vacWeek=F,q.day//7
local r,C,B=w.labour(b)local gt=q.day//7
for j=1,#b.plots do
if w.isOpen(b,j)then
local f=w.at(b,j)if f.jobs>0 then
for o in f.tiers:gmatch('%d')do
local bJ=tonumber(o)local ev=bJ==4 and 2+yR(f,bJ)//2 or 4+yR(f,bJ)*(B>r and 6 or 2)if ev>90 then ev=90 end
if a.hash(q.seed,gt,b.id*1000+j,bJ)%100<ev then F[#F+1]={plot=j,tier=bJ}end
end
end
end
end
return F
end
local BD,BE=8*336,50
function E.unfit(bJ,b,bn)local c,p=a.st.hero,af.tier[bJ]if c.edu<p.edu then
local S=c.job
local aQ=b and S and S.town==b.id and S.plot==bn
if not(aQ and p.edu==c.edu+1 and a.st.day-S.since>=BD and c.skill>=BE)then
return a.F(aQ and p.edu==c.edu+1 and d(-151)
or d(-152),a.T(af.edu[p.edu+1]))end
end
if c.skill<p.skill then return a.F(d(-153),p.skill,c.skill)end
end
E.hire=zCc(5931);
function E.tax(b,cj)local a1=a.Towns
if not(a1 and a1.ntax)then return 0,0 end
local fF=a1.stateAcc(b)return cj*a1.tax(b)//100,fF and cj*a1.ntax(b)//100 or 0,fF
end
local kh=zCc(5932);
E.employer=zCc(5933);
E.boss=zCc(5934);
E.wage=zCc(5935);
E.settle=zCc(5936);
E.lose=zCc(5937);
E.closed=zCc(2306);
E.illNews={'02R','02R'}E.medicate=zCc(2307);
local function GZ(c)local S=c.job
if S then
local fB,iW=E.settle(S)if fB then
a.news({'02S','02S'},c.town,a.money(fB),a.money(iW))
end
if S.miss>=3 then E.lose({'02T','02T'})else S.miss=0 end
end
end
local G1=zCc(2308);
function E.night(cM)local q,c=a.st,a.st.hero
if c.prom and a.Secret then a.Secret.arrival()end
local tp=cM~='street'local DE=c.health
local hM=a.weekday()if c.job and hM<=6 and c.did.shift~=q.day and not c.ill then c.job.miss=c.job.miss+1 end
local tL=0
while tL<2 and c.stock>0 and c.food<=75 do c.stock=c.stock-1;c.food=V(c.food+35,0,100);tL=tL+1 end
E.fx({food=-40,mood=-2,clean=-10})if cM=='home'and c.clean<60 then c.clean=60 end
c.energy=cM=='street'and(a.winter()and 40 or 60)or cM=='friend'and 90 or 100
if c.food<=0 then
E.fx({health=-5,mood=-5},'hunger')a.news({'02a','02a'},c.town)elseif c.food<30 then
a.news({'02b','02b'},c.town)
end
if cM=='street'then
E.fx({health=a.winter()and-6 or-2,mood=-6},'cold')a.news(a.winter()and{'02c','02c'}or{'02d','02d'},c.town)
end
if c.traits and c.traits.shell then E.fx({mood=-1})end
if c.mood<15 then E.fx({health=-1},'gloom')end
local cz=c.ill
if cz then
cz.days=cz.days+1
if cz.sev==1 then
E.fx({health=-2},'ill')if tp and c.food>0 and cz.days>=cz.len then
c.ill=nil
a.news({'02e','02e'},c.town)
elseif cz.days>cz.len+3 and a.rnd(100)<=15 then
cz.sev=2
a.news({'02f','02f'},c.town)end
else
E.fx({health=-4},'ill')local uh=3
if q.level~=3 and not w.has(E.town(),'heal2')then
uh=uh+(q.level==1 and 3 or 1)+math.max(0,E.q(2))//2
end
if tp and c.food>=40 and a.rnd(100)<=uh then
cz.sev,cz.len=1,cz.days+5
a.news({'02g','02g'},c.town)
end
end
if c.energy>60 then c.energy=60 end
else
local aY=4
if c.food<30 then aY=aY*2 end
if cM=='street'and a.winter()then aY=aY*4 end
if c.clean<20 then aY=aY*2 end
if E.age()>60 then aY=aY*2 end
aY=aY*(8-E.q(6))//8
if a.BodyParts.get(c,'lungs')>=1 then aY=aY*(a.BodyParts.get(c,'lungs')+1)end
if a.rnd(1000)<=a.risk(aY)then
c.ill={sev=1,days=0,len=4+a.rnd(4)}a.news(E.illNews,c.town)elseif tp and c.food>=40 then E.fx({health=2})end
end
if c.health>E.top()then c.health=E.top()end
q.day,q.min=q.day+1,0
c.lostDay=DE-c.health
local Y=q.day
if Y%7==6 then GZ(c)end
if Y%7==0 then G1(c)end
for z,b in ipairs(q.towns)do if z%7==Y%7 then w.week(b)end end
if Y%336==0 then E.newYear()end
if a.People then a.People.day()end
if Y%7==0 then a.fire('week')end
a.fire('night',cM)
for f,y in pairs(c.hurt)do c.hurt[f]=y-(y+9)//10 end
if c.health<=0 then E.die()end
end
E.newYear=zCc(5938);
E.die=zCc(5939);

Sim.coldEnv[2309]=function()return E,a,af,w end
Sim.coldEnv[3845]=function()return E,a end
Sim.coldEnv[5893]=function()return E,J,a,kh,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag=a.L,a.F
local E=a.Hero
local cx={}a.BodyParts=cx
local rT={{id='eyes',n={'02i','02i'},lv={{'02j','02j'},{'02k','02k'},{'02l','02l'},{'02m','02m'}},st={{},{},{6,2},{6,3}},aid={2,{'02n','02n'}}},
{id='ears',n={'02o','02o'},lv={{'02p','02p'},{'02q','02q'},{'02r','02r'}},st={{},{},{}},aid={2,{'02s','02s'}}},{id='arms',n={'02t','02t'},lv={{'02u','02u'},{'02v','02v'},{'02w','02w'}},st={{},{3,1},{1,2,3,2}},aid={2,{'02x','02x'}}},
{id='legs',n={'02y','02y'},lv={{'02u','02u'},{'02z','02z'},{'02+','02+'}},st={{},{3,1},{3,2,2,1}},aid={2,{'02-','02-'}}},{id='back',n={'030','030'},lv={{'031','031'},{'032','032'}},st={{},{}}},
{id='lungs',n={'033','033'},lv={{'02u','02u'},{'034','034'},{'035','035'}},st={{},{},{2,1}}},{id='heart',n={'036','036'},lv={{'037','037'},{'038','038'}},st={{},{}}},{id='stomach',n={'039','039'},lv={{'03A','03A'},{'03B','03B'}},st={{},{}}},
{id='appendix',n={'03C','03C'},lv={{'03D','03D'},{'03E','03E'}},st={{},{}}},}local hn={}for j,g in ipairs(rT)do hn[g.id]=g end
cx.PARTS=rT
cx.AIL={heart='heart',tb='lungs',ulcer='stomach',back='back',copd='lungs',sugar='blood',tumor='any'}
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
cx.rec=Z
local function br(z)return hn[z]end
function cx.get(c,z)return Z(c)[z]or 0 end
function cx.works(c,z)local y=cx.get(c,z)local g=br(z)if y>0 and g.aid and c.aid and c.aid[z]and y<=g.aid[1]then return 0 end
return y
end
cx.set=zCc(5940);
cx.give=zCc(5941);
function cx.name(z)return br(z).n end
cx.word=zCc(5942);
local Bn={see={'03F','03F'},hear={'03G','03G'},
arm={'03H','03H'},leg={'03I','03I'},back={'03J','03J'},lungs={'03K','03K'},heart={'03L','03L'},
}local function aj(f)return a.T(Bn[f])end
function cx.able(c,bK)c=c or a.st.hero
local n6,w5,pp,f_=cx.works(c,'eyes'),cx.works(c,'ears'),cx.works(c,'arms'),cx.works(c,'legs')if bK=='see'then return n6>=3 and aj('see')or nil
elseif bK=='hear'then return w5>=2 and aj('hear')or nil
elseif bK=='drive'then
if n6==1 or n6>=3 then return aj('see')end
if pp>=2 then return aj('arm')end
if f_>=2 then return aj('leg')end
elseif bK=='cycle'then
if n6>=3 then return aj('see')end
if f_>=1 then return aj('leg')end
elseif bK=='heavy'then
if n6>=3 then return aj('see')end
if pp>=2 then return aj('arm')end
if f_>=2 then return aj('leg')end
elseif bK=='stand'then return f_>=2 and aj('leg')or nil
elseif bK=='army'then
if cx.get(c,'eyes')>=2 then return aj('see')end
if w5>=2 then return aj('hear')end
if pp>=1 then return aj('arm')end
if f_>=1 then return aj('leg')end
if cx.get(c,'lungs')>=2 then return aj('lungs')end
if cx.get(c,'heart')>=1 then return aj('heart')end
elseif bK=='fight'then
if cx.get(c,'eyes')>=2 then return aj('see')end
if pp>=1 then return aj('arm')end
if f_>=1 then return aj('leg')end
if cx.get(c,'heart')>=1 then return aj('heart')end
end
end
function cx.marked(c)Z(c)for C,z in ipairs({'eyes','ears','arms','legs'})do if cx.works(c,z)>=(z=='eyes'and 2 or 1)then return true end end
return false
end
function cx.lines(c)local F={}for C,g in ipairs(rT)do
local z=g.id
local y=cx.get(c,z)local r=a.T(g.lv[y+1])if y>0 and g.aid and c.aid and c.aid[z]then r=r..' ('..a.T(g.aid[2])..')'end
F[#F+1]={a.T(g.n),r,y>0}end
return F
end
local BY={{'drive',{'03M','03M'}},{'cycle',{'03N','03N'}},{'heavy',{'03O','03O'}},
{'army',{'03P','03P'}},{'fight',{'03Q','03Q'}},{'see',{'03R','03R'}}}function cx.closed(c)local F={}for C,r in ipairs(BY)do if cx.able(c,r[1])then F[#F+1]=a.T(r[2])end end
return table.concat(F,', ')
end
local function ev(k)return a.rnd(1000)<=k end
local AX={mine=true,plant=true,factory=true,sawmill=true}a.on('year',zCc(5943))a.on('week',function()local c=a.st and a.st.hero
if not c or c.dead or c.ill or c.jail or not a.winter()then return end
local i,ya=E.age(),cx.get(c,'lungs')local aY=3*(ya+1)*(i>=65 and 4 or i<=5 and 2 or 1)*(c.home and 1 or 3)if a.rnd(10000)>aY then return end
c.ill={sev=2,days=0,len=10,k='pneu'}E.fx({health=-math.min(12,math.max(0,c.health-10))},'ill')a.news({'03V','03V'},0)if ya==0 and a.rnd(10)==1 then cx.set(c,'lungs',1)end
end)cx.aids=zCc(5434);
cx.PARTS_WORD=zCc(5944);

Sim.coldEnv[5382]=function()return a,cx,d end
Sim.coldEnv[5894]=function()return AX,E,Z,a,br,cx,ev,hn end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,E,w=a.L,a.F,a.Hero,a.Town
local V,L,N=a.clamp,math.min,math.max
local aR={}a.Self=aR
local pf={honest='crook',crook='honest',kind='cruel',cruel='kind',brave='coward',coward='brave',generous='greedy',greedy='generous',
diligent='lazy',lazy='diligent',careful='reckless',reckless='careful',loyal='faithless',faithless='loyal',modest='vain',vain='modest'}aR.OPP=pf
aR.mark=zCc(4903);
function aR.good()return aR.trail('kind')+aR.trail('generous')end
local A0=10
function aR.far(aN)local c=a.st.hero
local D=c.shame and a.st.towns[c.shame]
if not(D and aN)then return c.shame~=nil end
if a.W.natOf(D)~=a.W.natOf(aN)then return true end
return a.W.dist(D.cells[1],aN.cells[1])>=A0
end
a.on('night',function()local c=a.st and a.st.hero
if c and not c.dead and not(c.arr and c.arr[1]==c.town)then c.arr={c.town,a.st.day}end
end)function aR.trail(f)local b=a.st.hero.trail or{};return(b[f]or 0)-(b[pf[f]]or 0)end
function aR.assets(c)c=c or a.st.hero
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
local function iY(c)local r=0
for C,i in ipairs(aR.assets(c))do r=r+i[2]end
local cC=a.st.px or 10000
return r//100*10000//cC
end
aR.wealth=iY
local hl={}function aR.class(c)c=c or a.st.hero
if hl.day~=a.st.day or hl.cash~=c.cash or hl.bank~=c.bank or hl.h~=c then hl.day,hl.cash,hl.bank,hl.h,hl.w=a.st.day,c.cash,c.bank,c,iY(c)end
local r=hl.w
return r<20 and 1 or r<150 and 2 or r<2000 and 3 or r<10000 and 4 or 5
end
local d6={day=-1}function aR.tags(c)c=c or a.st.hero
local q=a.st
if d6.day==q.day and d6.h==c and d6.cash==c.cash then return d6.t end
local b,c4={},a.BodyParts
local gd=aR.class(c)b.destitute,b.poor,b.rich,b.wealthy=gd==1,gd<=2,gd==5,gd>=4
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
local fN=c.fame and c.fame[c.town]or 0
b.famous,b.unknown,b.notorious=fN>=50,fN<10 and fN>-10,fN<=-30
local cV=c.traits or{}b.record,b.foreign,b.veteran,b.scarred,b.shell=cV.record and true or false,cV.foreign and true or false,(q.mil and q.mil.vet)and true or false,cV.scar and true or false,cV.shell and true or false
if c4 then
b.lame=c4.works(c,'legs')>=1
b.blind=c4.get(c,'eyes')>=3
b.deaf=c4.works(c,'ears')>=2
b.maimed=c4.marked(c)end
b.sick=c.ill~=nil or c.inj~=nil
b.indebted=a.Money and a.Money.owed and a.Money.owed()>0 or false
local i=E.age()b.young,b.old=i<25,i>=60
b.woman=c.sex==2
local ye,fy=false,false
for C,g in ipairs(c.pp or{})do if g.mate then ye=true end end
fy=q.fam and q.fam.kids and#q.fam.kids>0 or false
b.married,b.parent=ye,fy
local p=E.q
b.strong,b.weak=p(1)>=2,p(1)<=-2
b.sharp,b.slow=p(4)>=2,p(4)<=-2
b.charming,b.plain=p(5)>=2,p(5)<=-2
b.lucky,b.unlucky=p(6)>=2,p(6)<=-2
b.dirty=(c.clean or 50)<30
b.dressed=(c.dress or 0)>50
for C,f in ipairs({'honest','kind','brave','generous','diligent','careful','loyal','modest'})do
local y=aR.trail(f)b[f],b[pf[f]]=y>=2,y<=-2
end
if a.Perks then for f in pairs(c.perks or{})do b['pk_'..f]=true end end
local z6=c.tm and c.tm.have
if z6 then for f in pairs(z6)do b['te_'..f]=true end end
d6.day,d6.h,d6.cash,d6.t=q.day,c,c.cash,b
return b
end
function aR.is(cL)return aR.tags()[cL]and true or false end
function aR.touch()d6.day=-1;hl.day=-1 end
local xj=zCc(3879);
a.on('begin',xj);a.on('clear',xj)function aR.regardParts(aN)local c=a.st.hero
local b=aR.tags(c)local F={}
local function ab(k,r)if k~=0 then F[#F+1]={k,r}end end
local gd=aR.class(c)local u4=E.age()<25
ab(gd==1 and(u4 and-1 or-2)or gd==2 and(u4 and 0 or-1)or gd==4 and 1 or gd==5 and 2 or 0,d(-229))ab(b.mayor and 2 or b.boss and 1 or b.worker and-1 or(b.jobless and not u4 and gd<=2)and-1 or 0,d(-230))
ab((c.edu or 0)>=3 and 1 or 0,d(-231))local fN=aN and c.fame and c.fame[aN.id]or 0
ab(fN>=80 and 2 or fN>=50 and 1 or fN<=-30 and-2 or fN<=-10 and-1 or 0,d(-232))local bx,ec=aR.far(aN),aR.good()local ax=(c.traits or{}).recDay and a.st.day-c.traits.recDay>=5*336 and ec>=3
ab(b.record and((bx or ax)and-1 or-2)or 0,(bx or ax)and d(-233)or d(-234))ab(b.foreign and-1 or 0,d(-235))ab((b.dirty and-1 or 0)+(b.dressed and 1 or 0)+(b.scarred and-1 or 0),d(-236))
ab(b.charming and 1 or b.plain and-1 or 0,d(-237))ab((b.blind or b.maimed)and gd<=3 and-1 or 0,d(-238))ab(b.honest and 1 or b.crook and not bx and-1 or 0,d(-239))ab(aN and c.arr and c.arr[1]==aN.id and a.st.day-c.arr[2]>=10*336 and 1 or 0,d(-240))
ab(ec>=6 and 1 or 0,d(-241))return F
end
function aR.regard(aN)local k=0
for C,g in ipairs(aR.regardParts(aN or E.town()))do k=k+g[1]end
return V(k,-3,3)end
function aR.meetWord(l)local j=V(l,-3,3)+4
return(d(-242)):match(('[^|]*|'):rep(j-1)..'([^|]*)')
end
aR.lean=zCc(4904);
aR.fame=zCc(4905);
local function lf(f,c)if f=='age'then return E.age()elseif f=='regard'then return aR.regard()elseif f=='class'then return aR.class(c)elseif f=='fame'then return c.fame and c.fame[c.town]or 0
elseif f=='edu'then return c.edu or 0 elseif f=='tier'then return c.job and c.job.tier or 0
elseif f=='cash'then aR.class(c);return hl.w
elseif f:sub(1,6)=='trail.'then return aR.trail(f:sub(7))elseif f:sub(1,2)=='n.'then return a.Check.n(f:sub(3))elseif f:sub(1,3)=='sk.'then return a.Check.sk(f:sub(4))elseif f:sub(1,4)=='rep.'then return a.Rep and a.Rep.get(f:sub(5))or 0
elseif f=='yrs'then return c.arr and c.arr[1]==c.town and(a.st.day-c.arr[2])//336 or 0
elseif f=='skill'then return c.skill or 0
elseif f=='kids'then return a.st.fam and a.st.fam.kids and#a.st.fam.kids or 0
elseif f:match('^s%d$')then return c.stats[tonumber(f:sub(2))]or 0 end
return 0
end
local function Gs(n,c,b)local f,cr,k=n:match('^([%w%.]+)([<>=]+)(%-?%d+)$')if f then
local y,A=lf(f,c),tonumber(k)if cr=='>='then return y>=A elseif cr=='<='then return y<=A elseif cr=='>'then return y>A elseif cr=='<'then return y<A end
return y==A
end
if n:sub(1,1)=='!'then return not b[n:sub(2)]end
return b[n]and true or false
end
function aR.match(ik)if not ik or ik==''then return true end
local c=a.st.hero
local b=aR.tags(c)for n in ik:gmatch('%S+')do if not Gs(n,c,b)then return false end end
return true
end
function aR.weight(ik)if not ik or ik==''then return 100 end
local r=100
for br in ik:gmatch('%S+')do
local a2,dC=br:match('^(.-):(%d+)$')if a2 and aR.match((a2:gsub('&',' ')))then r=r*tonumber(dC)//100 end
end
return r
end
local u6=a.data(1,0,88,"|b_dog:01|b_gas:02|b_river:03|b_mush:04|b_roof:05|b_bone:06|house_mice:07|house_wall:08|house_leak:08|house_guests:09|house_lodger:0A|house_orchard:0B|req_1:0C|req_2:0D|req_3:0E|req_4:0F|req_5:0G|req_6:0H|pal_fish:0I|pal_drink:0J|pal_blood:0K|pal_alibi:0L|pal_money:0M|pal_wed:0N|pal_bet:0O|pal_word:0P|pal_home:0Q|wk_1:0R|wk_2:0S|wk_3:0T|wk_4:0U|wk_5:0V|wk_6:0W|wk_7:0X|wk_8:0Y|wk_9:0Z|wj_1:0a|wj_2:0b|wj_3:0c|wj_4:0d|clash_3:0e|clash_4:0f|clash_5:0g|clash_6:0h|clash_7:0A|clash_8:0i|en_10:0j|en_11:0k|en_12:0l|en_13:0m|en_14:0A|en_15:0n|en_16:0o|en_17:0p|en_18:0q|en_19:0r|en_20:0s|en_21:0t|s_blind:0u|s_lame:0v|s_deaf:0w|s_rich:0x|s_ball:0y|s_bread:0z|s_shoes:0+|s_papers:0-|s_record:10|s_trusted:11|s_fence:12|s_seat:13|s_vet:14|s_scar:15|s_famous:16|s_notor:17|s_letters:18|s_lecture:19|s_woman:1A|s_young:1B|s_kids:1C|s_spouse:1D|s_owed:1E|s_night:1F|d_wallet:1G|d_old:1H|d_class:1I|q_debtor:1J|fk_fire:1K|fk_sign:1L|fk_med:1M|fk_card:1N|fk_door:1O")aR.AFF=u6
aR.choose=zCc(5390);
aR.need=zCc(3377);
aR.deed=zCc(4906);
local vx={health={'03r','03r'},energy={'03s','03s'},food={'03t','03t'},mood={'03u','03u'},fame={'03v','03v'},skill={'03w','03w'},stock={'03x','03x'},trust={'03y','03y'},
cond={'03z','03z'},clean={'03+','03+'},rec={'03-','03-'}}local function nm(k)return(k>0 and' +'or' ')..k end
aR.apply=zCc(2309);
aR.words=zCc(3611);

Sim.coldEnv[2311]=function()return E,L,N,V,a,aR,d,nm,vx,w end
Sim.coldEnv[3335]=function()return a,aR,ag,d end
Sim.coldEnv[3591]=function()return a end
Sim.coldEnv[3847]=function()return d6,hl end
Sim.coldEnv[4871]=function()return N,V,a,aR,pf end
Sim.coldEnv[5383]=function()return a,aR,u6 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,aR=a.L,a.Hero,a.Self
local V,L,N=a.clamp,math.min,math.max
local bd={}a.Check=bd
bd.cnt=zCc(4907);
function bd.n(f)local o=a.st.hero.cnt;return o and o[f]or 0 end
bd.SK={{'talk',{'042','042'},'market shop store bank offices townhall'},{'trade',{'043','043'},'market shop store inn'},{'lead',{'044','044'},''},{'med',{'045','045'},'clinic hospital pharmacy'},
{'surv',{'046','046'},'farm fishery sawmill'},{'fight',{'047','047'},'police'},{'shoot',{'048','048'},'police'},{'sneak',{'049','049'},''},{'probe',{'04A','04A'},'police court paper'},
{'speech',{'04B','04B'},'theatre club paper court school'},{'money',{'04C','04C'},'bank offices'},{'manage',{'04D','04D'},''},{'build',{'04E','04E'},'workshop sawmill'},{'cook',{'04F','04F'},'tavern cafe restaurant inn'},
{'drive',{'04G','04G'},'depot station port'},{'teach',{'04H','04H'},'school college university library'},{'mind',{'04I','04I'},'hospital church'},{'law',{'04J','04J'},'court townhall police'},{'eng',{'04K','04K'},'factory plant mine workshop fire'},
}bd.SKBY={}for j,n in ipairs(bd.SK)do bd.SKBY[n[1]]=j end
function bd.sk(z)local b=a.st.hero.sk;return b and b[z]or 0 end
bd.cap=zCc(4908);
bd.learn=zCc(4909);
local Bf={{'04L','04L'},{'04M','04M'},{'012','012'},{'04N','04N'},{'04O','04O'},{'04P','04P'}}bd.level=zCc(5397);
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead or q.day%28>=7 then return end
local B=c.job
local b=B and q.towns[B.town]local f=b and a.Town.at(b,B.plot)if f then
for C,n in ipairs(bd.SK)do if(' '..n[3]..' '):find(' '..f.id..' ',1,true)then bd.learn(n[1],2)end end
if B.tier>=3 then bd.learn('lead',2);bd.learn('manage',2)end
end
if not c.home then bd.learn('surv',2);bd.cnt('street')end
if c.car or c.cars then bd.learn('drive',1)end
end)bd.SEC={{'04Q','04Q'},{'04R','04R'},{'04S','04S'},{'04T','04T'},
{'04U','04U'},{'04V','04V'},{'04W','04W'},}bd.q=zCc(4889);
bd.qName=zCc(4910);
local fY={tired={'04X','04X'},hurt={'04Y','04Y'},ill={'024','024'},low={'04Z','04Z'},
skill={'03w','03w'},trade={'04a','04a'},years={'04b','04b'},hard={'04c','04c'},easy={'04d','04d'},body={'04e','04e'},feat={'04f','04f'},them={'04g','04g'},friend={'04h','04h'}}
bd.PART=fY
bd.odds=zCc(4911);
bd.word=zCc(4912);
local DU=zCc(4913);
bd.roll=zCc(4914);
local Bw={[2]={'04r','04r'},[1]={'04s','04s'},[0]={'04t','04t'},[-1]={'04u','04u'},[-2]={'04v','04v'}}
bd.say=zCc(4915);

Sim.coldEnv[4872]=function()return Bw,DU,E,L,N,V,a,aR,bd,d,fY end
Sim.coldEnv[5384]=function()return Bf,a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aR,bd=a.L,a.Self,a.Check
local i4={}a.Perks=i4
i4.LIST=a.data(89,36,36,nil)i4.has=zCc(4890);
i4.bonus=zCc(4916);
function i4.week()local q=a.st
local c=q.hero
if not c or c.dead then return end
c.perks=c.perks or{}if aR.is('married')then bd.cnt('famweeks')end
for j=1,i4.LIST.n do
local u=i4.LIST:get(j)local ds,xI=c.perks[u[1]],aR.match(u[5])
if not ds and xI then
c.perks[u[1]]=q.day
aR.touch()if a.Press then a.Press.note('life',u[7]and{'06f','06f'}or{'06g','06g'},0,u[2],u[4])end
elseif ds and u[7]and not xI then
c.perks[u[1]]=nil
aR.touch()if a.Press then a.Press.note('life',{'06h','06h'},0,u[2])end
end
end
end
a.on('week',i4.week)local FD=bd.roll
bd.roll=zCc(4917);
local cg
a.on('week',function()local c=a.st.hero
if not c or c.dead then return end
local gd=aR.class(c)
if cg and cg>=3 and gd==1 then bd.cnt('ruin');bd.cnt('crisis')end
if(c.health or 100)<25 and a.st.day-(c.crisisDay or-999)>336 then c.crisisDay=a.st.day;bd.cnt('crisis')end
cg=gd
end)a.on('begin',function()cg=nil end);a.on('clear',function()cg=nil end)
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead or q.day%28>=7 then return end
local zn=c.cnt and c.cnt.sh0
if zn and c.job then
local k=(c.shifts or 0)-zn
if k>=22 then aR.mark('diligent')elseif k<8 then aR.mark('lazy')end
end
c.cnt=c.cnt or{}c.cnt.sh0=c.shifts or 0
end)
Sim.coldEnv[4873]=function()return FD,a,i4 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aR,w=a.L,a.Self,a.Town
local V=a.clamp
local dG={}a.Rep=dG
dG.G={'workers','biz','police','crime','gov','intel','army','med','church','press'}dG.NAME={workers={'06i','06i'},biz={'06j','06j'},police={'06k','06k'},crime={'06l','06l'},
gov={'06m','06m'},intel={'06n','06n'},army={'06o','06o'},med={'06p','06p'},church={'06q','06q'},press={'06r','06r'}}dG.GIVES={workers={'06s','06s'},biz={'06t','06t'},
police={'06u','06u'},crime={'06v','06v'},gov={'06w','06w'},intel={'06x','06x'},
army={'06y','06y'},med={'06z','06z'},church={'06+','06+'},press={'06-','06-'}}local i1={farm='workers',fishery='workers',sawmill='workers',mine='workers',workshop='workers',factory='workers',plant='workers',
station='workers',depot='workers',port='workers',fire='workers',bath='workers',park='workers',stadium='workers',market='biz',shop='biz',store='biz',tavern='biz',cafe='biz',restaurant='biz',inn='biz',bank='biz',offices='biz',police='police',court='gov',townhall='gov',post='gov',school='intel',college='intel',university='intel',library='intel',
theatre='intel',cinema='intel',club='intel',clinic='med',hospital='med',pharmacy='med',church='church',paper='press'}function dG.of(DX)return i1[DX]end
dG.at=zCc(4123);
function dG.get(t)local l=a.st.hero.rep;return l and l[t]or 0 end
dG.add=zCc(2310);
local AT={honest={'police',1,'crime',-1},crook={'police',-2,'crime',2,'biz',-1},kind={'church',2,'workers',1},cruel={'workers',-2,'church',-2,'crime',1},brave={'army',1,'workers',1},coward={'army',-2},
generous={'church',2,'workers',1},greedy={'workers',-1,'church',-1,'biz',1},diligent={'biz',1,'workers',1},lazy={'biz',-1},loyal={'workers',1},faithless={'workers',-2,'biz',-1},modest={'church',1},vain={'intel',-1}}local Em=aR.mark
aR.mark=zCc(4918);
a.on('week',zCc(2311))dG.word=zCc(4876);
dG.hire=zCc(5903);

Sim.coldEnv[2314]=function()return V,a,aR,dG end
Sim.coldEnv[4106]=function()return i1,w end
Sim.coldEnv[4874]=function()return AT,Em,d,dG end
Sim.coldEnv[5898]=function()return a,dG end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,J,w,E=a.L,a.K,a.W,a.Town,a.Hero
local T={list={},by={}}a.A=T
local sJ={__index={mins=0,cost=0,tire=0,from=0,to=a.DAY+1}}local function aD(z,ej,ah,b)if T.by[z]then error('duplicate id '..z)end
b.id,b.cat,b.name=z,ej,ah
setmetatable(b,sJ)T.list[#T.list+1]=b
T.by[z]=b
return b
end
T.register=aD
T.CATS={{'food',{'077','077'}},{'rest',{'078','078'}},{'care',{'079','079'}},{'study',{'07A','07A'}},{'deal',{'07B','07B'}}}function T.place(i,j)
local b=E.town()if not i.tag then return 0 end
if j then
if not w.isOpen(b,j)then return end
for cL in(w.at(b,j).tags or''):gmatch('%S+')do if cL==i.tag then return j end end
return
end
return w.find(b,i.tag)[1]end
a.medCost=zCc(3598);
local function kM(i,b,j)local o=type(i.cost)=='function'and i.cost(b,j)or i.cost
if not o or o<=0 then return o end
o=a.px(o)if i.cat=='care'and i.id~='cure'then return a.medCost(o)end
return o
end
T.costOf=kM
function T.start(i)local A=a.st.min;return A<i.from and i.from or A end
function T.can(i,j,h)local q,c,b=a.st,a.st.hero,E.town()if c.dead then return d(-460),'other'end
local bn=T.place(i,j)if not bn then return d(-461),'place'end
if i.home and not(c.home and c.home.town==b.id and w.isOpen(b,c.home.plot))then return d(-462),'place'end
if i.job and not(c.job and c.job.town==b.id and w.isOpen(b,c.job.plot))then return d(-463),'place'end
if i.week and a.weekday()==7 then return d(-464),'hours'end
local eL=T.start(i)if eL>=i.to and i.late then return a.T(i.late),'hours'end
if eL>=i.to then return a.F(d(-465),a.clock(i.to)),'hours'end
if eL+i.mins>a.DAY then return d(-466),'time'end
local al=kM(i,b,bn)if c.cash<al then return a.F(d(-256),a.money(al)),'cash'end
if c.energy<E.tire(i.tire,i.id=='shift'and c.job and c.job.tier==1)then return d(-467),'tired'end
if i.once and c.did[i.id..(i.tag and bn or'')]==q.day then return d(-468),'other'end
if i.need and a.Self then
local aj=a.Self.need(i.need)if aj then return aj,'other'end
end
if i.test then
local aj=i.test(c,b,bn,h)if aj then return aj,'other'end
end
end
function T.run(i,j,h)local aj,M=T.can(i,j,h)if aj then return false,aj,M end
local q,c,b=a.st,a.st.hero,E.town()local bn=T.place(i,j)local al=kM(i,b,bn)q.min=T.start(i)+i.mins
if al>0 then
local f=bn>0 and w.at(b,bn)a.pay('hero',{b.id,f and f.pub and'gov'or'biz'},al,i.id)
end
if i.tire>0 then c.energy=c.energy-E.tire(i.tire,i.id=='shift'and c.job and c.job.tier==1)end
if i.fx then a.Self.apply(i.fx,{floor=0})end
if i.once then c.did[i.id..(i.tag and bn or'')]=q.day end
local au=i.run and i.run(c,b,bn,h)or i.done and a.T(i.done)or a.T(i.name)
if a.People and not c.dead and(i.meet or i.id=='shift')and bn then
local aw=a.People.chance(b,i.job and c.job and c.job.plot or bn,i.meet and 30 or 8)if aw then au=au..' '..a.F(d(-469),a.People.name(aw))end
end
a.note(au)
return true,au
end
local A5={market=55,shop=70,store=85}aD('buy_food','food',{'07M','07M'},{tag='food',mins=30,to=720,cost=function(b,j)local f=j and j>0 and w.at(b,j);return f and A5[f.id]or 70 end,test=function(c)if c.stock>14 then return d(-471)end end,
run=function(c)c.stock=c.stock+14;return d(-472)end})aD('meal','food',{'07P','07P'},{tag='meal',mins=40,cost=18,from=120,fx={food=45,mood=3},done={'07Q','07Q'}})
aD('dine','food',{'07R','07R'},{tag='dine',mins=90,cost=60,from=360,fx={food=60,mood=10},need={rule='!dirty',regard=-2,why={'07S','07S'}},
done={'07T','07T'}})aD('coffee','food',{'07U','07U'},{tag='coffee',mins=30,cost=8,from=60,fx={energy=8,mood=4},done={'07V','07V'}})aD('snack','food',{'07W','07W'},{mins=15,
test=zCc(3378),run=zCc(3382)})aD('drink','rest',{'07a','07a'},{tag='drink',mins=90,cost=15,from=600,fx={mood=12,energy=-5},
done={'07b','07b'},meet=true})aD('movie','rest',{'07c','07c'},{tag='movie',mins=120,cost=10,from=600,fx={mood=14},done={'07d','07d'}})aD('show','rest',{'07e','07e'},{tag='show',mins=180,cost=40,from=720,fx={mood=22},
done={'07f','07f'}})aD('dance','rest',{'07g','07g'},{tag='dance',mins=150,cost=6,tire=10,from=720,fx={mood=12},done={'07h','07h'},meet=true})aD('read','rest',{'07i','07i'},{tag='read',mins=90,week=true,to=780,fx={mood=5},
run=zCc(5945)})aD('sport','rest',{'07k','07k'},{tag='sport',mins=120,cost=4,tire=15,fx={mood=8,health=1},
done={'07l','07l'}})aD('walk','rest',{'07m','07m'},{tag='walk',mins=60,fx={mood=6},done={'07n','07n'}})aD('pray','rest',{'07o','07o'},{tag='pray',mins=60,to=720,fx={mood=6},done={'07p','07p'},meet=true})
aD('stroll','rest',{'07q','07q'},{mins=60,fx={mood=3},once=true,done={'07r','07r'}})aD('wash','rest',{'07s','07s'},{tag='wash',mins=60,cost=6,from=120,fx={mood=3},
run=function(c)c.clean=100;return d(-503)end})aD('doctor','care',{'07u','07u'},{tag='heal1',mins=60,cost=40,week=true,to=720,test=zCc(3599),run=zCc(5946)})aD('ward','care',{'07z','07z'},{tag='heal2',cost=300,week=true,to=720,test=zCc(3600),
run=zCc(5947)})local Es=zCc(5435);
aD('medicine','care',{'083','083'},{tag='medicine',mins=20,cost=25,to=720,
test=Es,run=function(c)E.medicate(c,3)return d(-516)end})for ci=1,3 do
aD('study'..ci,'study',({{'085','085'},{'086','086'},{'087','087'}})[ci],
{tag='study'..ci,once=true})end
aD('put','deal',{'088','088'},{tag='bank',mins=20,week=true,to=660,test=zCc(3331),
run=zCc(5948)})aD('take','deal',{'08B','08B'},{tag='bank',mins=20,week=true,to=660,
test=zCc(5949),run=zCc(5950)})
aD('paper','deal',{'08E','08E'},{tag='ads',mins=20,cost=2,once=true,run=zCc(5951)})
aD('clothes','deal',{'08G','08G'},{tag='goods',mins=40,cost=250,to=720,test=zCc(5436),run=function(c)c.dress=100;return d(-530)end})
aD('letter','deal',{'08J','08J'},{tag='mail',mins=30,cost=3,week=true,to=660,test=zCc(5952),run=zCc(5953)})
aD('shift','work',{'08P','08P'},{job=true,mins=480,tire=45,to=181,once=true,late={'08Q','08Q'},test=zCc(5954),run=zCc(5955)})T.ODD=45
local nK=a.data(125,16,16,nil)local vF={'305 farm 9999','404 port 9999','304 market 9999','508 fishery 9999','607 farm 9999','608 market 9999','609 any 9999','810 farm 9999','810 market 9999','911 farm 9999','1202 port 1935','1102 station 1955','1203 fishery 9999','1103 market 9999','1202 station 9999','0 any 9999'}
T.season=zCc(3897);
aD('odd','work',{'091','091'},{tag='odd',mins=240,tire=30,to=540,once=true,test=zCc(3898),run=zCc(5956)})local oe=zCc(5957);
local et=zCc(5958);
local function kY(z,ah,b)b.rich,b.cat=true,'rest';return aD(z,'rest',ah,b)end
kY('opera',{'097','097'},{tag='show',y0=1860,mins=200,cost=1800,from=720,fx={mood=20},meet=true,run=zCc(5959)})
kY('races',{'09A','09A'},{tag='sport',y0=1870,mins=240,cost=1600,from=600,fx={mood=10},meet=true,run=zCc(5960)})kY('waters',{'09D','09D'},{tag='wash',y0=1850,mins=300,cost=1200,fx={mood=15,health=4,energy=30},
done={'09E','09E'}})kY('portrait',{'09F','09F'},{mins=180,cost=12000,from=480,to=960,
test=zCc(5961),run=zCc(5962)})
kY('balloon',{'09I','09I'},{tag='walk',y0=1880,y1=1940,mins=180,cost=6000,from=480,to=900,run=zCc(5963)})kY('ball',{'09L','09L'},{home=true,mins=300,cost=20000,from=600,
test=zCc(5964),run=zCc(5965)})kY('fountain',{'09P','09P'},{tag='walk',mins=120,cost=480000,from=480,to=900,test=zCc(5966),
run=zCc(5967)})kY('steamer',{'09T','09T'},{tag='sea',y0=1850,mins=360,cost=3600,from=480,to=600,fx={mood=30,health=3,energy=20},meet=true,run=function()et();return d(-606)end})
aD('dacha','rest',{'09V','09V'},{tag='train',rich=true,y0=1860,mins=60,cost=3000,to=960,test=zCc(5968),
run=function(c)c.dacha=a.year();return d(-610)end})T.shown=zCc(3379);
aD('apply','work',{'09Z','09Z'},{mins=60,week=true,to=660,test=zCc(5891),run=zCc(5904)})aD('raise','work',{'09h','09h'},{job=true,mins=30,week=true,to=660,test=zCc(5969),run=zCc(5970)})aD('quit','work',{'09m','09m'},{job=true,sure=true,
run=zCc(5971)})T.flatPrice=zCc(4124);
T.flatFee=zCc(5972);
T.sellFlat=zCc(5973);
aD('rent','home',{'09o','09o'},{mins=60,cost=function(b,j)return 0 end,test=zCc(4116),
run=zCc(5974)})aD('buy_home','home',{'09u','09u'},{mins=120,week=true,to=660,test=zCc(5437),run=zCc(5975)})aD('sell_home','home',{'09+','09+'},{home=true,sure=true,mins=120,week=true,to=660,test=zCc(5976),run=zCc(5977)})aD('leave_home','home',{'0A1','0A1'},{sure=true,
test=zCc(4117),run=function(c)c.home=nil;return d(-644)end})
T.ownHome=zCc(4118);
aD('build_home','home',{'0A5','0A5'},{tag='office',test=function()return d(-646)end,run=function()return''end})
aD('buy','own',{'0A7','0A7'},{mins=120,week=true,to=660,test=zCc(5438),run=zCc(5978)})aD('sell','own',{'0AF','0AF'},{sure=true,mins=120,week=true,to=660,
test=zCc(5979),run=zCc(5980)})aD('move_in','home',{'0AJ','0AJ'},{mins=60,
test=zCc(5981),run=zCc(5982)})aD('sleep_home','sleep',{'0AN','0AN'},{home=true,run=function()E.night('home');return d(-664)end})aD('sleep_inn','sleep',{'0AP','0AP'},{tag='bed',cost=20,run=function()E.night('inn');return d(-666)end})
aD('sleep_out','sleep',{'0AR','0AR'},{run=function()E.night('street');return d(-668)end})aD('go','road',{'0AT','0AT'},{
test=zCc(5983),run=zCc(5984)})
Sim.coldEnv[3339]=function()return E,a,d,kM end
Sim.coldEnv[3595]=function()return E,a,d end
Sim.coldEnv[3851]=function()return T,a,d,nK,vF,w end
Sim.coldEnv[4107]=function()return a,d,w end
Sim.coldEnv[5387]=function()return a,d,w end
Sim.coldEnv[5899]=function()return E,J,T,a,af,d,et,oe,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,J,w,E,T=a.L,a.K,a.W,a.Town,a.Hero,a.A
local _={}a.People=_
local rR={{'0AZ','0AZ'},{'0Aa','0Aa'},{'0Ab','0Ab'},{'0Ac','0Ac'},{'0Ad','0Ad'},{'0Ae','0Ae'},{'0Af','0Af'},{'0Ag','0Ag'},{'0Ah','0Ah'},{'0Ai','0Ai'},{'0Aj','0Aj'},{'0Ak','0Ak'}}
local r1={{'0Al','0Al'},{'0Am','0Am'},{'0An','0An'},{'0Ao','0Ao'},{'0Ap','0Ap'},{'0Aq','0Aq'},{'0Ar','0Ar'},{'0As','0As'},{'0At','0At'},{'0Au','0Au'},{'0Av','0Av'},{'0Aw','0Aw'}}local nG={{'0Ax','0Ax'},{'0Ay','0Ay'},{'0Az','0Az'},{'0A+','0A+'},{'0A-','0A-'},{'0B0','0B0'},
{'0B1','0B1'},{'0B2','0B2'},{'0B3','0B3'},{'0B4','0B4'},{'0B5','0B5'},{'0B6','0B6'},{'0B7','0B7'},{'0B8','0B8'},{'0B9','0B9'},{'0BA','0BA'}}function _.name(g)if g.name then return a.T(g.name)end return a.T((g.f and r1 or rR)[g.n])..' '..a.T(nG[g.s])end
_.full=zCc(2312);
function _.pairs(g)if g.name then return g.name,{'',''}end return(g.f and r1 or rR)[g.n],nG[g.s]end
function _.MAX()return 12 end
local nI={['Отец']='Отца',['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла'}_.cases=zCc(4919);
local jF=zCc(3880);
_.add=zCc(4125);
_.chance=zCc(4126);
_.about=zCc(5985);
_.family=zCc(3881);
local E_=zCc(5986);
_.closed=zCc(2313);
function _.day()local q=a.st
if q.day%28~=0 then return end
for C,g in ipairs(q.hero.pp)do
if g.rel>10 and(g.last or g.met)<q.day-28 then g.rel=g.rel-2 end
if g.lent>0 and q.day-g.lentDay>56 then g.rel=a.clamp(g.rel-6,0,100)end
end
end
_.year=zCc(5987);
local bo=zCc(4119);
T.CATS[#T.CATS+1]=nil
local aD=function(z,ah,b)b.id,b.cat,b.name=z,'people',ah
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,b.from or 0,b.to or a.DAY+1
T.list[#T.list+1]=b;T.by[z]=b
end
local ro=zCc(4127);
aD('talk',{'0BP','0BP'},{mins=45,fx={mood=4},
test=zCc(5988),run=zCc(5989)})
aD('treat',{'0BS','0BS'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=zCc(5439),run=zCc(5990)})aD('stay',{'0BU','0BU'},{test=zCc(4120),run=zCc(4128)})aD('tip',{'0BY','0BY'},{mins=20,
test=zCc(5991),run=zCc(6145)})aD('borrow',{'0Bc','0Bc'},{mins=20,test=zCc(6146),run=zCc(6147)})aD('repay',{'0Bh','0Bh'},{mins=20,test=zCc(6148),run=zCc(6149)})
Sim.coldEnv[2316]=function()return _,a,jF,nG,r1,rR end
Sim.coldEnv[3852]=function()return a,jF,nG,w end
Sim.coldEnv[4108]=function()return E,_,a,bo,d,jF,nG,ro,w end
Sim.coldEnv[4876]=function()return a,nI end
Sim.coldEnv[5388]=function()return a,bo,d end
Sim.coldEnv[5900]=function()return E_,_,a,bo,d,jF,ro,w end
Sim.coldEnv[6156]=function()return E,_,a,bo,d,ro,w end
end
do
local a=Sim
local d,T,E,w=a.L,a.A,a.Hero,a.Town
local ak={}a.Day=ak
local function f7(z,j,h)return(T.run(T.by[z],j,h))end
function ak.one()local q,c=a.st,a.st.hero
local b=E.town()if c.job and c.job.town==b.id and not c.ill and a.weekday()<=6 then f7('shift')end
if c.dead then return end
if c.stock<3 then f7('buy_food',a.Plan and a.Plan.market(b))end
if c.food<40 and c.stock==0 then if not f7('meal')then f7('snack')end end
if c.clean<30 then f7('wash')end
if c.dead then return end
if a.Plan and not c.ill then a.Plan.evening(c,b)end
if c.dead then return end
if not f7('sleep_home')then
local bN=false
for C,g in ipairs(c.pp)do if not bN and f7('stay',nil,g)then bN=true end end
if not bN and not f7('sleep_inn')then f7('sleep_out')end
end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aV,L,N,V=math.floor,math.min,math.max,a.clamp
local function aS(y)return math.floor(y+0.5)end
local d=a.L
local function fd(n,f,k)return a.hash(n,f)%k+1 end
local c6=12345 zZz.c60=c6;
local db={oy=0,pause=function()end}db.rollHero=zCc(3618);
function db.cut(h,m,r,c)db.g:rect(aS(h),aS(m),aS(r),aS(c),{fill=true,color=0})end
local dr={}a.Face=dr
dr.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},
{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local fX,R=1,nil
local cd=true zZz.cd1=cd;
local kn,j1=math.sin,math.cos
local function bu(g,cs)
local k,F=#g/2,{}local function ad(j)if cs then j=N(1,L(k,j))else j=(j-1)%k+1 end;return g[j*2-1],g[j*2]end
local f=k>18 and 2 or k>12 and 3 or 4
for j=1,cs and k-1 or k do
local b6,ch=ad(j-1);local ba,a8=ad(j);local bb,bp=ad(j+1);local b3,b7=ad(j+2)for p=0,f-1 do
local b=p/f;local zS,zT=b*b,b*b*b
F[#F+1]=0.5*(2*ba+(bb-b6)*b+(2*b6-5*ba+4*bb-b3)*zS+(3*ba-b6-3*bb+b3)*zT)F[#F+1]=0.5*(2*a8+(bp-ch)*b+(2*ch-5*a8+4*bp-b7)*zS+(3*a8-ch-3*bp+b7)*zT)end
end
if cs then F[#F+1],F[#F+2]=g[k*2-1],g[k*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cB(b)if#b>=4 then R[#R+1]=b end end
local function bY(p,ew)for f=0,ew or 1 do
local b={}for j=1,L(#p,120),2 do b[j]=aS(p[j]*fX)+(f==1 and 1 or f==3 and-1 or 0);b[j+1]=aS(p[j+1]*fX)+(f==2 and 1 or 0)end
cB(b)end
end
local function dW(P,ew)for C,g in ipairs(P)do bY(g,ew)end end
local function ca(p,fx,ht,is)local pC,fF=j1(is or 0),kn(is or 0)local g,bG,aE={},1e9,-1e9
for j=1,#p,2 do local h,m=p[j]*fX,p[j+1]*fX;g[j],g[j+1]=h*pC+m*fF,m*pC-h*fF;bG,aE=L(bG,g[j+1]),N(aE,g[j+1])end
local cs={}local function F(o)if#o.p>(zZz.cd1 and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cB(o.p)end end
local function ab(o,h,m)if is then h,m=aS(h*pC-m*fF),aS(h*fF+m*pC)end;o.p[#o.p+1]=h;o.p[#o.p+1]=m end
for m=aV(bG),aV(aE),fx do
local y,hN=m+0.5,{}for j=1,#g-3,2 do local e,v=g[j+1],g[j+3];if(e<=y)~=(v<=y)then hN[#hN+1]=g[j]+(y-e)/(v-e)*(g[j+2]-g[j])end end
table.sort(hN)local oO={}for j=1,#hN-1,2 do
local i,e=aS(hN[j]),aS(hN[j+1])-1
if ht then
local c={}for C,o in ipairs(ht)do for u=1,#o-3,2 do local A,k=o[u+1]*fX,o[u+3]*fX;if(A<=y)~=(k<=y)then c[#c+1]=aS((o[u]+(y/fX-o[u+1])/(o[u+3]-o[u+1])*(o[u+2]-o[u]))*fX)end end end
table.sort(c)for C,h in ipairs(c)do if h>i and h<e then oO[#oO+1]={i,h-1};i=h+1 end end
end
if e>=i then oO[#oO+1]={i,e}end
end
local by={}for C,n in ipairs(oO)do
local o
for f,D in ipairs(cs)do if D.a<=n[2]and D.b>=n[1]then o=table.remove(cs,f);break end end
if o and#o.p>108 then local k=#o.p;local b={p={o.p[k-1],o.p[k]},a=o.a,b=o.b,x=o.x};F(o);o=b end
if not o then o={p={},x=n[1]};ab(o,n[1],m)else
local b=V(o.x,N(o.a,n[1]),L(o.b,n[2]))if fx==1 then if b~=o.x then ab(o,b,m-1)end;ab(o,b,m);o.x=b end
end
local u,x=n[1],n[2];if(o.x-u)>(x-o.x)then u,x=x,u end
if fx>1 or u~=o.x then ab(o,u,m)end;ab(o,x,m)o.a,o.b,o.x=n[1],n[2],x;by[#by+1]=o
end
for C,D in ipairs(cs)do F(D)end
cs=by
end
for C,D in ipairs(cs)do F(D)end
end
local function dK(p,ht)ca(p,1,ht)end
local function jj(p,is,fx)if zZz.cd1 then ca(p,fx or 3,nil,is or 0.8)end end
local function e7(p,aW)local bG,aE=1e9,-1e9
for j=2,#p,2 do bG,aE=L(bG,p[j]),N(aE,p[j])end
bG=N(bG,aW or bG)for m=aV(bG*fX),aV(aE*fX),3 do
local y,hN=(m+1.5)/fX,{}for j=1,#p-3,2 do local i,e,o,v=p[j],p[j+1],p[j+2],p[j+3];if(e<=y)~=(v<=y)then hN[#hN+1]=i+(y-e)/(v-e)*(o-i)end end
table.sort(hN)for j=1,#hN-1,2 do local i,e=aS(hN[j]*fX),aS(hN[j+1]*fX);if e>i then R[#R+1]={i,m,e-i,w=3}end end
end
end
local function dR(h,m,r,c)R[#R+1]={aS(h*fX),aS(m*fX),N(1,aS(r*fX)),w=N(1,aS(c*fX))}end
local function Ev(c)local F,k={},#c;for j=1,k,2 do F[#F+1]=50+c[j];F[#F+1]=c[j+1]end;for j=k-1,1,-2 do if c[j]>0 then F[#F+1]=50-c[j];F[#F+1]=c[j+1]end end;return F end
local b9=zCc(3845);
local function hU(h,m,l,k,ni)local g={};k=k or 12;for f=0,k do local i=f/k*6.2832;g[#g+1]=h+j1(i)*l;g[#g+1]=m+kn(i)*(ni or l)end;return g end
local function iE(h,m,l)dK(hU(h,m,l,8))end
local BF=a.data(141,8,8,nil)local Br={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local vq=a.data(149,16,16,nil)function dr.parse(n)local b={}for k in tostring(n or''):gmatch('%d+')do b[#b+1]=tonumber(k)end
for f,g in ipairs(dr.PARTS)do b[f]=N(1,L(g[2],b[f]or 1))end
return b
end
local vk={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local rJ={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}dr.random=zCc(4105);
local a6=zCc(6150);
local Bu={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local ls=zCc(3131);
local d6,fD={},{}function dr.draw(t,h,m,iT,x6,bg,da)db.g=t
db.pause(3)bg=bg or 30
local kH=bg<15 and 10 or bg>=66 and 66 or bg>=60 and 60 or bg>=58 and 58 or bg>=52 and 52 or bg>=50 and 50 or bg>=40 and 40 or 30
local I=iT..':'..tostring(x6)..':'..kH..':'..(da or 0)
local P=d6[I]if not P then
fX,R,zZz.cd1=iT,{},iT>=0.7 and not dr.coarse
ls(dr.parse(x6),kH,da)db.pause(3)P={}for f,g in ipairs(R)do
if f%60==0 then db.pause(1)end
local e={g.w or 0}for j=1,#g do e[j+1]=V(g[j]+40,0,255)end
P[f]=string.pack('>s2',string.char(table.unpack(e)))
end
R=nil
P=table.concat(P)d6[I]=P;fD[#fD+1]=I
if#fD>4 then d6[table.remove(fD,1)]=nil end
end
h,m=aS(h),aS(m)local ad=1
while ad<=#P do
local k=string.unpack('>I2',P,ad)local eL=ad+2
ad=eL+k
local r=P:byte(eL)if r>0 then local i,e,o=P:byte(eL+1,eL+3);db.cut(h+i-40,m+e-40,o-40,r)
else
local b,D={P:byte(eL+1,ad-1)},m+db.oy-40
for j=1,#b,2 do b[j],b[j+1]=b[j]+h-40,b[j+1]+D end
db.g:polyline(b)end
end
end
function dr.forget()d6,fD={},{}end
dr.hash=a6
dr.dice=db.rollHero
function dr.seed(k)zZz.c60=k%2147483647+1 end
dr.hero=zCc(3132);
dr.who=zCc(4879);

Sim.coldEnv[3086]=function()return BF,Br,Bu,Ev,L,a,b9,bY,bu,ca,dK,dR,dW,dr,e7,hU,iE,j1,jj,kn,vq,zZz end
Sim.coldEnv[3598]=function()return zZz end
Sim.coldEnv[4110]=function()return db,fd,rJ,vk end
Sim.coldEnv[4878]=function()return dr end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local J,aP,b1,ln,pa=480,800,16,86,706
local nF=700
local xi={}local function s7(k)local x=xi[k]if not x then
local ag=ctx and ctx.fonts
local aa,y=pcall(function()return ag:size(k)end)
x=aa and y or ag and ag.small
xi[k]=x
end
return x
end
s.font=s7
local function gu(n,k)local x=s7(k);return x and x.measure and x:measure(n)or#n*k//2 end
s.width=gu
local t zZz.t0=t;
local function au(h,m,n,k)zZz.t0:text(h,m,n,{font=s7(k)})end
s.text=au
local function cZ(h,m,r,c)zZz.t0:rect(h,m,r,c,{fill=true})end
s.fill=cZ
function s.round(h,m,r,c,l,o1)zZz.t0:rect(h,m,r+1,c+1,{radius=math.min(l or 8,c//2),line_width=o1 or 1})end
local function lD(h,m,r,c,l)l=l or 8
zZz.t0:polyline({h+l-2,m+c+1,h+r-l+2,m+c+1,h+r-l,m+c+2,h+l,m+c+2})end
function s.paper(h,m,r,c)zZz.t0:rect(h,m,r,c,{fill=true,color=0})end
local o5,nB={},0 zZz.nB1=nB;zZz.o52=o5;
local function ku(n,k,r)local I=k..':'..r..':'..n
local F=zZz.o52[I]if F then return F end
F={}for k3 in(n..'\n'):gmatch('(.-)\n')do
local az=''for fH in k3:gmatch('%S+')do
if gu(fH,k)>r then
if az~=''then F[#F+1]=az end
az=''for e_ in fH:gmatch('[\0-\127\194-\244][\128-\191]*')do
if az~=''and gu(az..e_,k)>r then F[#F+1]=az;az=e_ else az=az..e_ end
end
else
local f7=az==''and fH or az..' '..fH
if az~=''and gu(f7,k)>r then F[#F+1]=az;az=fH else az=f7 end
end
end
F[#F+1]=az
end
if zZz.nB1>=96 then zZz.o52,zZz.nB1={},0 end
zZz.nB1=zZz.nB1+1
zZz.o52[I]=F
return F
end
s.wrap=ku
a.on('begin',function()s.hits={}end);a.on('clear',function()s.hits={}end)s.TIGHT=a.FULL
function s.lean(ah)if ah=='map'and a.TownArt then a.TownArt.forget()elseif ah=='place'and a.Map then a.Map.forget()end
if ah~='house'and ah~='repair'and a.House then a.House.forget()end
if a.memKB()<s.TIGHT then return end
a.collect()if a.coldTrim then a.coldTrim(s.TIGHT-150)end
if a.memKB()<s.TIGHT-150 then return end
if ah~='map'and a.Map then a.Map.forget()end
if ah~='place'and a.TownArt then a.TownArt.forget()end
a.collect()end
s.pad=zCc(3624);
function s.tabs(c_,bW,bD)return{'img',48,function(t,h,m,r)local dY=(r-(#c_-1)*4)//#c_
for f,n in ipairs(c_)do s.btn(h+(f-1)*(dY+4),m,dY,40,n,function()s.page=1;bD(f)end,false,bW==f)end
end}end
local l4=0 zZz.l43=l4;
s.sum=zCc(6151);
s.screens.sum=zCc(5653)
s.ask=zCc(4129);
function s.go(ah,cw)
local ef=s.stack[#s.stack]if ef then ef.page=s.page end
s.stack[#s.stack+1]={ah,cw};s.page=1;zZz.o52,zZz.nB1={},0;s.lean(ah)end
function s.link(ah)return function()s.go(ah)end
end
s.back=zCc(3634);
function s.home(ah,cw)s.stack={};s.go(ah or'town',cw)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function dJ(h,m,r,c,a3)s.hits[#s.hits+1]={h,m,r,c,a3}end
s.hit=dJ
local function f5(e)local M=e[1]
if M=='h'then e.lines=ku(e[2],26,J-2*b1);return#e.lines*32+8
elseif M=='t'then e.lines=ku(e[2],20,J-2*b1);return#e.lines*26+6
elseif M=='note'then e.lines=ku(e[2],20,J-2*b1-20);return#e.lines*26+22
elseif M=='s'then e.lines=ku(e[2],16,J-2*b1);return#e.lines*21+4
elseif M=='r'then
e.up=gu(e[2],20)>162
e.lines=ku(tostring(e[3]or''),20,J-2*b1-170)return#e.lines*26+2+(e.up and 26 or 0)elseif M=='bar'then e.up=gu(e[2],20)>162;return e.up and 56 or 28
elseif M=='slide'then return 80
elseif M=='gap'then return e[2]or 10
elseif M=='b'then
local eY=e[4]and gu(e[4],16)+14 or 0
e.lines=ku(e[2],20,J-2*b1-24-eY)e.why=e[5]and ku(e[5],16,J-2*b1-24)or nil
return#e.lines*26+16+(e.why and#e.why*21 or 0)+8
elseif M=='g'then return((#e-1)+1)//2*52
elseif M=='img'then return e[2]end
return 0
end
local function CY(e,m)local M=e[1]if M=='h'then
for j,az in ipairs(e.lines)do au(b1,m+(j-1)*32,az,26)end
elseif M=='t'then
for j,az in ipairs(e.lines)do au(b1,m+(j-1)*26,az,20)end
elseif M=='note'then
local c=#e.lines*26+12
s.round(b1,m,J-2*b1,c,6);cZ(b1+5,m+6,3,c-12)for j,az in ipairs(e.lines)do au(b1+16,m+6+(j-1)*26,az,20)end
elseif M=='s'then
for j,az in ipairs(e.lines)do au(b1,m+(j-1)*21,az,16)end
elseif M=='r'then
au(b1,m,e[2],20)if e.up then m=m+26 end
for j,az in ipairs(e.lines)do au(b1+170,m+(j-1)*26,az,20)end
elseif M=='bar'then
local y=a.clamp(e[3],0,100)au(b1,m,e[2],20)if e.up then m=m+28 end
s.round(b1+170,m+5,222,16,5)if y>0 then cZ(b1+173,m+8,math.max(2,y*216//100),10)end
au(b1+402,m,tostring(e[4]or e[3]),20)
elseif M=='slide'then
local im=tostring(e[6]or e[3])au(b1,m,e[2],20)s.bold(J-b1-gu(im,20),m-1,im,20)s.scale(b1+12,m+30,J-2*b1-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif M=='b'then
local c=#e.lines*26+16
local df=e[5]~=nil
if df then zZz.t0:line(b1+8,m+c-1,J-b1-8,m+c-1)else s.round(b1,m,J-2*b1,c);lD(b1,m,J-2*b1,c)end
for j,az in ipairs(e.lines)do au(b1+12,m+8+(j-1)*26,az,20)end
if e[4]then au(J-b1-10-gu(e[4],16),m+11,e[4],16)end
if e.why then for j,az in ipairs(e.why)do au(b1+12,m+c+2+(j-1)*21,az,16)end end
if not df and e[3]then dJ(b1,m,J-2*b1,c,e[3])end
elseif M=='g'then
local bl=(J-2*b1-12)//2
for k=2,#e do
local h,bf=b1+(k%2)*(bl+12),m+(k-2)//2*52
s.round(h,bf,bl,44);lD(h,bf,bl,44)if e[k][3]then s.round(h+3,bf+3,bl-6,38,6);cZ(h+10,bf+18,8,8)end
local n=e[k][1]local dV=gu(n,20)>bl-16 and 16 or 20
au(h+(bl-gu(n,dV))//2,bf+(dV==20 and 10 or 13),n,dV)dJ(h,bf,bl,44,e[k][2])end
elseif M=='img'then e[3](zZz.t0,b1,m,J-2*b1,e[2])end
end
local function ja(h,m,n,k)au(h,m,n,k);au(h+1,m,n,k)end
s.bold=ja
s.scale=zCc(5919);
local function de(h,r,m,n,k,g5)local ri=h+(r-gu(n,k))//2;if g5 then ja(ri,m,n,k)else au(ri,m,n,k)end end
s.mid=de
function s.btn(h,m,r,c,aU,a3,g5,bv)s.round(h,m,r,c,8,g5 and 2 or 1)if bv then cZ(h+8,m+c-5,r-16,3)elseif not g5 then lD(h,m,r,c)end
local dV=gu(aU,20)>r-12 and 16 or 20
de(h,r,m+(c-dV)//2-3,aU,dV,g5 or bv)if a3 then dJ(h,m,r,c,a3)end
end
s.foot=lD
local function t8(h,m,c)local g,b9={},false
for f=0,c do
local r=(c//2-math.abs(f-c//2))*3//2
local i,e=h,h+r
if b9 then i,e=e,i end;b9=not b9
g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f
end
zZz.t0:polyline(g)end
local function pF(h,m,bi)local v=bi and-1 or 1
for p=0,1 do zZz.t0:polyline({h-v*4+p,m-8,h+v*4+p,m,h-v*4+p,m+8})end
end
s.chevron=pF
local mt={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}
s.bare={start=true,new=true,gen=true,dead=true}s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bm()local q=a.st
local c=q and q.hero
local av=s.stack[#s.stack]if s.plain[av[1]]then return end
if not c or s.bare[av[1]]then
ja(b1,8,'Life17',20)
zZz.t0:line(0,38,J,38)if#s.stack>1 then
s.btn(b1,738,140,48,d(-772),function()s.back()end)end
return
end
ja(8,7,a.clock(),20)ja(78,7,a.money(c.cash),20)local h=J-8
local bj=h
for C,y in ipairs{{d(-773),c.mood,25},{d(-774),c.food,25},{d(-775),c.energy,25},{d(-776),c.health,35}}do
local n=y[1]..' '..y[2]local fw=y[2]<y[3]local r=gu(n,17)h=h-r
if fw then ja(h,9,n,17);zZz.t0:rect(h-4,5,r+8,26)else au(h,9,n,17)end
h=h-12
end
if s.screens.body and av[1]~='body'then dJ(h,0,bj-h,34,s.link('body'))end
zZz.t0:line(0,34,J,34);zZz.t0:line(0,35,J,35)
local n0=#s.stack>1
if n0 then
pF(22,57,true)dJ(0,36,60,44,function()s.back()end)else
for f=0,2 do cZ(14,47+f*9,32,4)end
dJ(0,36,60,44,s.link('menu'))end
cZ(60,36,2,44)ja(70,39,a.weekdayName(),17)au(70,58,string.format('%02d.%02d.%d',q.day%28+1,a.month(),a.year()),16)
cZ(198,36,2,44)local S=c.job
local mY=a.Hero.post(c)or d(-777)mY=a.cap(mY)local D5=a.Town.name(a.Hero.town())if gu(mY,17)>138 then mY=ku(mY,17,138)[1]end
ja(208,39,mY,17);au(208,58,D5,16)dJ(200,36,150,44,function()s.home('deals');s.go('work')end)
for j=1,2 do
local ba=352+(j-1)*64
cZ(ba,36,2,44)for f=1,j do t8(ba+33-j*7+(f-1)*13,41,14)end
de(ba,64,59,j==1 and d(-778)or d(-779),16,true)dJ(ba,36,64,44,function()a.Day.live(j==1 and 1 or 7)end)end
zZz.t0:line(0,80,J,80);zZz.t0:line(0,81,J,81)
zZz.t0:line(0,pa-1,J,pa-1)local k8=s.stack[1][1]for j,b5 in ipairs(mt)do
local ba=(j-1)*96
local bv=k8==b5[1]if bv then cZ(ba+8,pa,80,6)end
de(ba,96,774,a.T(b5[2]),16,bv)dJ(ba,pa,96,94,function()s.home(b5[1])end)end
if s.pages>1 then
local m,dY=656,150
s.round(b1,m,dY,42);pF(b1+22,m+21,true);de(b1+20,dY-20,m+10,d(-780),20)dJ(b1,m,dY,42,function()s.page=(s.page-2)%s.pages+1 end)de(0,J,m+10,s.page..' / '..s.pages,20)s.round(J-b1-dY,m,dY,42);lD(J-b1-dY,m,dY,42);pF(J-b1-22,m+21);de(J-b1-dY,dY-20,m+10,d(-781),20)
dJ(J-b1-dY,m,dY,42,function()s.page=s.page%s.pages+1 end)end
end
local function zL(jY,lD)local hc,bc,ff={{}},1,0
for k,e in ipairs(jY)do
e.tall=e.tall or f5(e)local ep=jY[k+1]local bL=e.tall+((e[1]=='h'or e[1]=='s'and ep and ep[1]=='b')and ep and(ep.tall or f5(ep))or 0)
if e.keep then
for B=k+1,k+e.keep do
local aJ=jY[B]aJ.tall=aJ.tall or f5(aJ)bL=bL+aJ.tall
end
end
if ff>0 and ff+bL>lD-ln then bc=bc+1;hc[bc]={};ff=0 end
if not(e[1]=='gap'and ff==0)then
hc[bc][#hc[bc]+1]=e
ff=ff+e.tall
end
end
return hc
end
function s.draw(nV)zZz.t0=nV
s.hits={}zZz.t0:clear(0)local av=s.stack[#s.stack]if not av then return end
if a.st and a.st.hero and not s.bare[av[1]]and not s.plain[av[1]]then
for j,b5 in ipairs(mt)do a.Map.pic(zZz.t0,b5[1],(j-1)*96+48,743)end
end
if s.busy then bm();de(0,J,380,s.busy,22,true);s.hits={};return end
local jY=s.screens[av[1]](av[2])or{}local be=a.saveError and d(-782)or a.said
if be and(av[1]=='start'or av[1]=='hero'or not(jY[1]and jY[1][1]=='img'))then table.insert(jY,2,{'note',be})end
local pr=not(a.st and a.st.hero)or s.bare[av[1]]local hc=zL(jY,pr and 730+ln-46 or 700)if#hc>1 and not pr then hc=zL(jY,650)end
s.pages=#hc
if s.page>s.pages then s.page=s.pages end
if pr and s.pages>1 then
local f1=s.page<s.pages and d(-781)or d(-783)
s.btn(J-b1-140,738,140,48,f1,function()s.page=s.page%s.pages+1 end,true)end
bm()local Cg=s.hits
s.hits={}local m=pr and 46 or ln
for C,e in ipairs(hc[s.page])do CY(e,m);m=m+e.tall end
for C,c in ipairs(Cg)do s.hits[#s.hits+1]=c end
end
function s.tap(h,m)
for k=#s.hits,1,-1 do
local c=s.hits[k]if h>=c[1]and h<c[1]+c[3]and m>=c[2]and m<c[2]+c[4]then
a.said=nil
c[5](h,m)return true
end
end
return false
end
function s.swipe(aC,y)local bx=math.abs(aC)+math.abs(y)local av=s.stack[#s.stack]if bx>30 and av and av[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(aC,y);return true end
if bx>90 and s.pages>1 then
local v=(math.abs(aC)>math.abs(y)and aC or y)<0 and 1 or-1
s.page=a.clamp(s.page+v,1,s.pages)return true
end
return false
end
s.key=zCc(6152);

Sim.coldEnv[3599]=function()return a,d,s,zZz end
Sim.coldEnv[4111]=function()return s end
Sim.coldEnv[5647]=function()return a,d,s,zZz end
Sim.coldEnv[5903]=function()return a,au,cZ,dJ,gu,s,zZz end
Sim.coldEnv[6159]=function()return a,s,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d=a.U,a.L
local eO={lines={},peak=0,at=''}a.Log=eO
local kw,rL,Bo='simlog.txt',60,40
local ef,gP,uT,zN=nil,0,false,false
local function av()local b=s.stack[#s.stack];return b and b[1]or'-'end
local function Y()return a.st and a.st.day or 0 end
local function az(au)local P=eO.lines
P[#P+1]='d'..Y()..' '..av()..' '..a.memKB()..'KB '..au
if#P>rL then table.remove(P,1)end
end
function eO.text()local c=a.st and a.st.hero
local dx='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' heap '..a.POOL..'KB mem '..a.memKB()..'KB peak '..eO.peak..'KB ('..eO.at..')'
..(c and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#c.pp)or'')return dx..'\n== this session\n'..table.concat(eO.lines,'\n')..(ef and('\n== the session before\n'..ef)or'')..'\n'end
function eO.keep()if not(zN and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(kw,eO.text())end)end
local xW,kk=nil,0 zZz.kk0=kk;zZz.xW1=xW;
eO.err=zCc(3349);
function eO.note(au)az(au)end
local ir
local function Dw(u)ir=debug and debug.traceback and debug.traceback(tostring(u),2)or nil;return u end
function eO.call(cM,a3,...)ir=nil
local aa,u
if xpcall then aa,u=xpcall(a3,Dw,...)else aa,u=pcall(a3,...)end
if not aa then eO.err(cM,u,ir)end
return aa,u
end
local fz=s.lean
function s.lean(ah)fz(ah)local fo=a.memKB()if fo>eO.peak then eO.peak,eO.at=fo,ah end
az('> '..ah)gP=gP+1
if fo>=s.TIGHT and not uT then uT=true;az('MEMORY near the end');eO.keep()elseif fo<s.TIGHT-200 then uT=false end
if gP%12==0 then eO.keep()end
end
function eO.start()local aa,n=pcall(function()return ctx.storage:read(kw)end)
if aa and type(n)=='string'then
local by=n:match('== this session\n(.-)\n== the session before')or n:match('== this session\n(.*)$')or''local R={}for P in by:gmatch('[^\n]+')do R[#R+1]=P end
while#R>Bo do table.remove(R,1)end
local eI=R[#R]or''
local dx=n:match('^[^\n]*')or''ef=dx..'\n'..table.concat(R,'\n')..(eI:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
zN=true
az('START '..a.ver)eO.keep()end
function eO.leave()az('LEAVE');eO.keep()end
a.on('begin',function()az('NEW LIFE year '..a.year())end)a.on('load',function()az('LOADED')end)s.screens.log=zCc(4611)

Sim.coldEnv[3344]=function()return az,eO,zZz end
Sim.coldEnv[4624]=function()return d,eO end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local db={pause=function()end}local aV,L,N=math.floor,math.min,math.max
local function aS(y)return aV(y+0.5)end
local ap={out={},lod=0}a.Iso=ap
local ks,sq=pcall(string.packsize,'j')local iy,gv=16,30
if ks and sq==8 then iy,gv=8,60 end
local gX={} zZz.gX0=gX;local gi,kD,gc,kE,jT={},0,0,479,799 zZz.gi1=gi;zZz.kD2=kD;zZz.gc3=gc;zZz.kE4=kE;zZz.jT5=jT;
local e2,kW,ke,kf=40,25,240,190 zZz.e26=e2;zZz.kW7=kW;zZz.ke8=ke;zZz.kf9=kf;
local wt,jZ=0,0
local mk=(1<<gv)-1
ap.begin=zCc(4139);
function ap.at(aC,y)wt,jZ=aC,y end
local function _(aC,y,H)aC,y=aC+wt,y+jZ;return zZz.ke8+(aC-y)*zZz.e26,zZz.kf9+(aC+y)*zZz.kW7-(H or 0)end
ap.P=_
local fI=0 zZz.fI10=fI;
local T,aB={},{} zZz.T11=T;zZz.aB12=aB;local aJ=zCc(4140);
local d0=zCc(4141);
ap.mark=d0
local bW zZz.bW13=bW;
local function iN()local F=ap.out
local k=#F
if k>0 and type(F[k])=='table'then F[k]=ap.pack(F[k])end
F[k+1]=zZz.bW13
end
local function ab(h,m)
local k=#zZz.bW13
if k>=112 then local aW=zZz.bW13;zZz.bW13={aW[k-1],aW[k]};k=2;iN()end
zZz.bW13[k+1]=h;zZz.bW13[k+2]=m
end
local dW=0
local function eL(h,m)zZz.bW13={h,m};iN();dW=dW+1;if dW>=150 then dW=0;db.pause(1)end end
local function dg(h,m)local k=#zZz.bW13;if zZz.bW13[k-1]~=h or zZz.bW13[k]~=m then ab(h,m)end end
local ae=zCc(4142);
ap.path=ae
local function az(b)local g={}for f=1,#b,3 do g[#g+1],g[#g+2]=_(b[f],b[f+1],b[f+2])end
ae(g)end
ap.line=az
local function fj(b)local g={}for f=1,#b,3 do g[#g+1],g[#g+2]=_(b[f],b[f+1],b[f+2])end
d0(g)end
ap.cover=fj
local jj=zCc(4143);
ap.hatch=jj
local function lY(i,e,o,v,b_)local b6,ch=_(i[1],i[2],i[3]);local ba,a8=_(e[1],e[2],e[3]);local bb,bp=_(o[1],o[2],o[3]);local b3,b7=_(v[1],v[2],v[3])jj(b6,ch,ba,a8,bb,bp,b3,b7,b_)end
local G6=zCc(2831);
local c1=zCc(2832);
ap.walls=c1
local iG=zCc(2833);
ap.flat=iG
local h0=zCc(2834);
ap.gable=h0
local gg=zCc(2835);
ap.hip=gg
local FG=zCc(2836);
ap.round=FG
local pQ=zCc(2837);
ap.disc=pQ
local bh=zCc(4144);
ap.tree=bh
ap.flag=zCc(2838);
ap.cross=zCc(2839);
ap.redcross=zCc(2840);
ap.smoke=zCc(2841);
ap.car=zCc(2842);
local Hc,Ga,uO=string.byte,string.pack,table.unpack
local mj,co={},{}function ap.pack(g)local k=#g
local x=mj[k]if not x then x='>'..string.rep('I2',k);mj[k]=x end
for f=1,k do
local y=math.floor(g[f]+0.5)+1024
co[f]=y<0 and 0 or y>65535 and 65535 or y
end
return Ga(x,uO(co,1,k))end
local Gm,GC=string.unpack,table.pack
function ap.unpack(n)local k=#n//2
local x=mj[k]if not x then x='>'..string.rep('I2',k);mj[k]=x end
local g=GC(Gm(x,n))g[k+1],g.n=nil,nil
for B=1,k do g[B]=g[B]-1024 end
return g,k
end
function ap.show(t,F)for f=1,#F do
local g,k=F[f],nil
if type(g)=='string'then g,k=ap.unpack(g)else k=#g end
if k>=4 then t:polyline(g)elseif k==2 then t:line(g[1],g[2],g[1],g[2])end
end
end
ap.tidy=zCc(4145);

Sim.coldEnv[2833]=function()return G6,L,N,_,aV,ae,ap,az,d0,fj,jj,lY,zZz end
Sim.coldEnv[4113]=function()return L,N,_,aJ,aV,ae,ap,d0,db,dg,eL,gv,iy,mk,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local ap,af,w,bZ,a6=a.Iso,a.K,a.Town,a.W,a.hash
local aV,L,N=math.floor,math.min,math.max
local function aS(y)return aV(y+0.5)end
local V=a.clamp
local c1,iG,h0,gg,eT,bh,az,fj,_=ap.walls,ap.flat,ap.gable,ap.hip,ap.round,ap.tree,ap.line,ap.cover,ap.P
local er=6
local hp,i_,rC,ln,nF,rD=40,30,240,130,526,165
local di={cache=nil}a.TownArt=di
local ek=zCc(2843);
local eA=zCc(2844);
local CG=zCc(2845);
local oS=zCc(2846);
local lC=zCc(2847);
local my=zCc(2848);
local lZ=zCc(2849);
local ma=zCc(2850);
local sd=zCc(2851);
local n3=zCc(2852);
local gY=zCc(2853);
local aH={}aH[1]=zCc(2854)
aH[2]=zCc(2855)
aH[3]=zCc(2856)
aH[22]=zCc(2857)
aH[23]=zCc(6153)
aH[4]=zCc(2858)
aH[5]=zCc(2859)
aH[6]=zCc(2860)
aH[7]=zCc(6154)
aH[8]=zCc(6155)
aH[9]=zCc(6156)
aH[10]=zCc(2861)
aH[20]=zCc(3073)
aH[11]=zCc(3074)
aH[12]=zCc(3075)
aH[13]=zCc(3076)
aH[14]=zCc(6157)
aH[15]=zCc(6158)
aH[16]=zCc(6159)
aH[17]=zCc(6160)
aH[18]=zCc(6161)
aH[19]=zCc(3077)
aH[21]=zCc(3078)
aH.hall=zCc(3079)
aH.flat=zCc(6162)
aH.bc=zCc(6163)
aH.sq=zCc(6164)
aH.bank=zCc(3080)
aH.club=zCc(3081)
aH.church=zCc(3082)
aH.park=zCc(3083)
local kt=zCc(3084);
local eU=zCc(6165);
local nh=zCc(3085);
local Ax=zCc(3086);
local lg=zCc(6166);
local f9=zCc(3087);
local G8=zCc(3088);
local xE=zCc(6167);
local cc={hut=zCc(3089),house=zCc(3090),rows=zCc(3091),tenement=zCc(3092),block=zCc(6168),farm=zCc(3093),
fishery=zCc(6169),sawmill=zCc(3094),mine=zCc(6170),workshop=G8,factory=function(n,m,o,ct)return aH[13](n,m,o,ct)end,plant=function(n,m,o,ct)return aH[15](n,m,o,ct)end,market=function()return aH[21]()end,shop=function(n)return aH[19](n)end,store=function(n,m)return aH[20](n,m)end,
tavern=zCc(3095),cafe=zCc(3096),
restaurant=function(n)return aH.club(n)end,inn=zCc(3097),bank=function()return aH.bank()end,
bath=zCc(3098),church=function(n)return aH.church(n)end,club=zCc(3099),
cinema=function(n)return aH.club(n)end,theatre=function()return aH[12]()end,library=zCc(3100),stadium=zCc(3101),park=function(n)return aH.park(n)end,school=function(n)return aH[1](n)end,college=zCc(3102),
university=function()return aH[2]()end,clinic=function()return aH[22]()end,hospital=function()return aH[3]()end,pharmacy=zCc(3103),
townhall=function(n)return aH.hall(n)end,post=function()return aH[10]()end,police=function()return aH[4]()end,fire=function()return aH[11]()end,court=zCc(3104),paper=zCc(3105),
station=function()return aH[6]()end,depot=function()return aH[5]()end,port=zCc(6171),}local Da=zCc(3106);
local C3=zCc(3107);
local function E2(b,v,j,B,nA,rt)local n=a6(a.st.seed,b.id*53+v*400+(j+9)*20+B+9,843)%1000
if nA and B-j>=7 then return lg(n)end
if rt and n%4==0 and ap.lod==0 then return kt(n,true)end
if n%3==0 then Ax(n)end
end
local ls=zCc(3108);
local function oP(b,v)local K=0
for k=(v-1)*36+1,v*36 do local g=b.plots[k];K=(K*31+(g&255)+(g~=0 and g>>18&15==0 and 7 or 0))%1000003 end
return b.id..':'..v..':'..a.st.seed..':'..K..':'..a.ver
end
function di.stale(b,v)return not(di.cache and di.cache.key==oP(b,v))end
local function j7(b,v)return'art'..b.id..'_'..v..'.txt'end
local cl=zCc(3109);
local function lK(b,v,I)if not(ctx and ctx.storage)then return end
a.room()local aa,n=pcall(function()return ctx.storage:read(j7(b,v))end)if not aa or type(n)~='string'or n:sub(1,#I+1)~=I..'\n'then return end
local o,k={key=I,out={},tall={}},0
for aJ in n:gmatch('[^\n]+',#I+2)do
k=k+1
local g=k==1 and o.tall or{}local f=0
for y in aJ:gmatch('-?%d+')do f=f+1;g[f]=math.tointeger(tonumber(y))end
if k>1 then o.out[k-1]=ap.pack(g)end
end
if#o.out>0 then return o end
end
function di.ready(b,v)local o=di.cache
local I=oP(b,v)if o and o.key==I then return o end
di.cache=nil
o=lK(b,v,I)
if not o then
local F,f5
for Eb=0,3 do ap.lod=Eb;F,f5=ls(b,v);if#F<=800 then break end end
ap.lod=0
ap.out={}for k=1,36 do f5[k]=(f5[k]or 10)//1 end
o={key=I,out=F,tall=f5}cl(b,v,o)end
di.cache=o
return o
end
function di.forget()di.cache=nil end
function di.draw(t,b,v)local o=di.ready(b,v)ap.show(t,o.out)return o
end
function di.spot(k)local j,B=(k-1)%er,(k-1)//er;return rC+(j-B)*hp,rD+(j+B+1)*i_ end
di.touch=zCc(3110);
di.pick=zCc(6172);
function di.label(t,k,n,aQ)local h,m=di.spot(k)local r=a.U.width(n,16)+(aQ and 14 or 10)
local h7,g9=V(h-r//2,2,478-r),m+i_-15
if g9+20>nF then g9=nF-20 end
t:rect(h7,g9,r,19,{fill=true,color=0});t:rect(h7,g9,r,19)if aQ then t:rect(h7,g9,4,19,{fill=true})end
t:text(h7+(aQ and 9 or 5),g9,n,{font=a.U.font(16)})end

Sim.coldEnv[2834]=function()return CG,L,_,ap,az,bh,c1,eA,eT,fj,gg,h0,iG,lZ,ma,n3,oS end
Sim.coldEnv[3090]=function()return Ax,C3,Da,E2,L,N,_,a,a6,aV,ap,az,bZ,bh,c1,cc,di,eA,eT,eU,ek,er,f9,fj,gY,gg,h0,hp,iG,i_,j7,kt,lC,ln,my,n3,nF,nh,oS,rC,rD,sd,w end
Sim.coldEnv[6162]=function()return N,_,aV,ap,az,bh,di,eA,eT,ek,hp,i_,lC,lZ,ln,ma,my,xE end
end

end}
