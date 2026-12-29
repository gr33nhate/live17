return{function(...)
do
Sim={ver='0.50.0',ru=true}local a=Sim
function a.clamp(w,i,e)if w<i then return i elseif w>e then return e end return w end
function a.memKB()local W,w=pcall(function()return ctx.gc:count()end)if W and type(w)=='number'then return math.floor(w/1024)end
return collectgarbage and math.floor(collectgarbage('count'))or 0
end
a.spent={}function a.timed(Q,a0,...)local W,c=pcall(function()return ctx.clock:millis()end)if not W or type(c)~='number'then return a0(...)end
local i,e=a0(...)a.spent[Q]=(a.spent[Q]or 0)+(((math.tointeger(ctx.clock:millis())or 0)-(math.tointeger(c)or 0))&0x7FFFFFFF)
return i,e
end
local function IO()if not pcall(function()ctx.gc:collect()end)and collectgarbage then collectgarbage()end
end
function a.collect()a.timed('gc',IO)end
local fM=0
function a.room()if a.FULL and a.memKB()>a.clamp(fM+a.SLACK,a.FULL,a.LAST)then
a.collect()a.coldTrim(a.FULL-a.GAP,true)fM=a.memKB()end
end
local o2,mu,t8='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local rn={}for j=1,#o2 do rn[o2:byte(j)]=j-1 end
local function sz(l,j,k)local w=0
for g=j,j+k-1 do w=w*64+rn[l:byte(g)]end
return w
end
local function x2(mJ,k)local j=k//8*20+1
local dD=sz(mJ,j,4)j=j+4
local c0=j+(k%8)*2
for g=j,c0-1,2 do dD=dD+rn[mJ:byte(g)]*64+rn[mJ:byte(g+1)]end
return dD,dD+sz(mJ,c0,2)
end
local function rh(e)if e.rd then pcall(e.rd.close,e.rd)end
e.rd,e.block,e.buf=nil,nil,nil
end
local function xT(ab)a.room()local mJ=ctx.package:read(ab..'idx.txt')if type(mJ)~='string'then error('no index: '..ab,0)end
return{name=ab,idx=mJ,cache={},n=0,per=ab=='decks'and 256 or 512}
end
local function HO(ik,dD)if ik:seek(dD)==false then return end
return ik:read_line()end
local function ov(e,k)local pb=k//e.per
local dD,c0=x2(e.idx,k)if e.block~=pb then
rh(e)e.start=x2(e.idx,pb*e.per)e.file=e.name..pb..'.txt'
a.room()local f=ctx.package
if f.open_text then
local W,ik=pcall(f.open_text,f,e.file)if W and ik then e.rd=ik end
end
e.block=pb
end
dD,c0=dD-e.start,c0-e.start
if e.rd then
local W,aE=pcall(HO,e.rd,dD)if W and type(aE)=='string'then
aE=aE:gsub('[\r\n]+$','')
if#aE==c0-dD-1 then return aE end
end
rh(e)a.collect()end
if not e.buf then
e.block=nil
a.room()local nP=ctx.package:read(e.file)if type(nP)~='string'or#nP<c0 then error('cannot read '..e.file,0)end
e.buf,e.block=nP,pb
end
if e.buf:byte(c0)~=10 then
rh(e)error('bad record '..k..' in '..e.file,0)end
return e.buf:sub(dD+1,c0-1)end
local function tN(k,p2)local e
if p2 then
if not t8 then t8=xT('decks')end
e=t8
else
local ab=a.ru and'ru'or'en'if not mu or mu.name~=ab then
if mu then rh(mu);mu=nil;a.collect()end
a.bankMode=ctx.package.open_text and'line'or'whole'mu=xT(ab)end
e=mu
end
local l=e.cache[k]if l then return l end
l=a.timed('text',ov,e,k)if l:find('\1',1,true)then l=l:gsub('\1','\n')end
if p2 then return l end
if e.n>=(a.POOL and a.POOL>=a.RICH and 256 or 64)then e.cache,e.n={},0 end
e.cache[k],e.n=l,e.n+1
return l
end
local function sc(l,j)local o=l:sub(j,j)if o=='@'then
local dQ=l:sub(j+1,j+4)return{dQ,dQ},j+5
end
if o=='{'then
local c,k={},0
j=j+1
while true do
o=l:sub(j,j)
if o=='}'then return c,j+1 end
if o=='='then
local g,w
g,j=sc(l,j+1)w,j=sc(l,j)c[g]=w
else
local w
w,j=sc(l,j)k=k+1;c[k]=w
end
end
elseif o=='"'then
local C=l:find('"',j+1,true)local w=l:sub(j+1,C-1)if w:find('\2',1,true)then w=w:gsub('\2','"')end
return w,C+1
elseif o=='T'then return true,j+1
elseif o=='F'then return false,j+1
end
local C=l:find(';',j,true)return math.tointeger(tonumber(l:sub(j,C-1))),C+1
end
local vJ,gc,jG={},{},1
local np={}np.__index=np
function np:index(g)if self.raw then return self.raw[g]~=nil and g or nil end
if type(g)=='number'then return g end
if self.keys and type(g)=='string'and not g:find('[|:]')then
local B,c0=self.keys:find('|'..g..':',1,true)if c0 then return sz(self.keys,c0+1,2)end
end
end
function np:get(g,I2)if self.raw then return self.raw[g]end
local j=self:index(g)if not j or j<1 or j>self.total then return nil end
local K=self.base+j-1
local w=vJ[K]if w then return w end
w=sc(tN(K,true),1)if I2 then return w end
if gc[jG]then vJ[gc[jG]]=nil end
gc[jG],vJ[K],jG=K,w,jG%20+1
return w
end
function a.data(aM,k,fP,fX)if type(aM)=='table'then return setmetatable({raw=aM,n=#aM},np)end
return setmetatable({base=aM,n=k,total=fP,keys=fX},np)end
local function Ey(cN)return tN(sz(cN,1,3))end
local function Em(m,i,e)return a.now<tonumber(m)and i or e end
function a.L(i,e)local l
if a.ru then l=i or e else l=e or i end
if type(l)=='number'then
if l>=0 then return tostring(l)end
l=tN(-l)elseif type(l)~='string'then return l
elseif l:find('\11',1,true)then l=l:gsub('\11(...)',Ey)end
if l and l:find('[1',1,true)then
local q=a.st
a.now=q and q.y0 and q.day and q.y0+q.day//336 or 1900
l=l:gsub('%[(1%d%d%d):([^|%]]*)|([^%]]*)%]',Em)end
return l
end
function a.T(f)if type(f)~='table'then return f end return a.L(f[1],f[2])end
function a.F(l,...)local i={...}return(l:gsub('{(%d)}',function(v)return tostring(i[tonumber(v)])end))
end
function a.hash(i,e,o,v)local I=0xffffffff
local h=(i or 0)*0x27d4eb2d&I
h=((h~(h>>15))*0x2c1b3c6d+(e or 0))&I
h=((h~(h>>13))*0x297a2d39+(o or 0))&I
h=((h~(h>>16))*0x45d9f3b+(v or 0))&I
h=(h~(h>>15))*0x2c1b3c6d&I
h=(h~(h>>12))*0x297a2d39&I
h=h~(h>>15)return h&0x7fffffff
end
function a.risk(k)local b1=a.st and a.st.level
return b1==1 and k//2 or b1==3 and(k*5+3)//4 or k
end
function a.rnd(k)local q=a.st
local n=(q.rng%127773)*16807-(q.rng//127773)*2836
if n<=0 then n=n+2147483647 end
q.rng=n
return 1+n%k
end
a.DAY=960
local Dp={{'001','001'},{'002','002'},{'003','003'},{'004','004'},{'005','005'},{'006','006'},
{'007','007'},{'008','008'},{'009','009'},{'00A','00A'},{'00B','00B'},{'00C','00C'}}local D9={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}function a.year()return a.st.y0+a.st.day//336 end
function a.month()return a.st.day%336//28+1 end
function a.weekday()return a.st.day%7+1 end
function a.weekdayName()return a.T(D9[a.weekday()])end
function a.week()return a.st.day%336//7+1 end
function a.winter()local A=a.month();return A==12 or A<=2 end
function a.dateText()
local q=a.st
return a.weekdayName()..' '..(q.day%28+1)..' '..a.T(Dp[a.month()])..' '..a.year()end
function a.clock(M)M=M or a.st.min;return string.format('%d:%02d',6+M//60,M%60)end
function a.span(M)if M<60 then return M..a.L(' мин',' min')end
if M%60==0 then return M//60 ..a.L(' ч',' h')end
return M//60 ..a.L(' ч ',' h ')..M%60 ..a.L(' мин',' min')end
local function Br(w,h)if h==10000 or not w then return w end return w//10000*h+w%10000*h//10000 end
function a.px(w)return Br(w,a.st and a.st.px or 10000)end
function a.wx(w)return Br(w,a.st and a.st.wx or 10000)end
function a.money(o)local Ar=o<0
if Ar then o=-o end
local l=o>=1000000 and tostring(o//100)or string.format('%d.%02d',o//100,o%100)return(Ar and'-$'or'$')..l
end
function a.news(bO,aH,...)local q=a.st
if not q then return end
if aH and aH~=0 and q.hero and aH~=q.hero.town then return end
local k=q.news
table.insert(k,1,{q.day,aH or 0,bO[1],bO[2],...})if#k>40 then k[#k]=nil end
end
function a.newsText(u)local i={}for g=5,#u do i[g-4]=a.T(u[g])end
return a.F(a.L(u[3],u[4]),table.unpack(i))
end
local rL={}function a.on(bc,a0)if bc=='clear'then a.on('load',a0);bc='drop'end
rL[bc]=rL[bc]or{}table.insert(rL[bc],a0)end
function a.fire(bc,...)local L=rL[bc];if L then for g=1,#L do L[g](...)end end end
function a.note(av)a.said=av end
function a.cap(l)local o=utf8.codepoint(l,1)local k=utf8.offset(l,2)or#l+1
if o>=0x430 and o<=0x44F or o>=97 and o<=122 then o=o-32 elseif o==0x451 then o=0x401 end
return utf8.char(o)..l:sub(k)end
function a.lower(l)local o=utf8.codepoint(l,1)local k=utf8.offset(l,2)or#l+1
if o>=0x410 and o<=0x42F or o>=65 and o<=90 then o=o+32 elseif o==0x401 then o=0x451 end
return utf8.char(o)..l:sub(k)end
function a.pay(aQ,as,O,aR)if O==0 then return end
local q=a.st
local function bA(i,v)if i=='hero'then q.hero.cash=q.hero.cash+v
elseif i=='bank'then q.hero.bank=q.hero.bank+v
elseif i=='world'then
local r=q.world+v
if r>=1000000000 then r=r-1000000000;q.worldBig=q.worldBig+1
elseif r<0 then r=r+1000000000;q.worldBig=q.worldBig-1 end
q.world=r
else local c=q.towns[i[1]];c[i[2]]=c[i[2]]+v end
end
bA(aQ,-O);bA(as,O)if a.Funds and(aQ=='hero'or aQ=='bank'or as=='hero'or as=='bank')then
a.Funds.record(q,aQ,as,O,aR)end
local e=q.book
local fM=aR..'_c'local o=(e[fM]or 0)+O
e[aR]=(e[aR]or 0)+o//100
e[fM]=o%100
end
end
do
local a=Sim
local ky=...a.coldEnv={}local cL,mr={},nil
local bW,ut=0,false
local bZ,wp={},false
local W,tV=pcall(string.packsize,'T')a.WIDE=W and tV==8 and 145 or 100
function a.pool(fs)local function Z(k)return k*fs//2048*a.WIDE//100 end
a.POOL=fs
a.COLD,a.HARD=Z(1280),Z(1420)a.FULL,a.GAP=Z(1420),150*a.WIDE//100
a.LAST,a.SLACK=Z(1520),80*a.WIDE//100
a.ONE=60*a.WIDE//100
if a.U then a.U.TIGHT=Z(1470)end
end
a.pool(2048)a.RICH=3600
function a.measure()local Dq,xg,vx=4600*a.WIDE//100,48,{}
a.collect()local fs=a.memKB()while fs<Dq and pcall(function()vx[#vx+1]=string.rep(' ',xg*1024)end)do fs=fs+xg end
vx=nil
a.collect()a.pool(a.clamp(fs*100//a.WIDE,2048,4600))end
a.coldReads=0
a.hits={}local function k4(cA,fs)while bW>cA and fs>0 do
local aG
for g,c in pairs(cL)do if g~=0 and(not aG or c.at<cL[aG].at)then aG=g end end
cL[aG]=nil
bW,fs=bW-1,fs-a.ONE
end
end
local fM=0
function a.coldTrim(ff,ju)ff=ff or a.COLD
local kT=ff
if not ju and ff>0 then kT=a.clamp(fM+a.SLACK,ff,a.LAST)end
if not mr or bW==0 or ut or a.memKB()<=kT then return end
ut=true
if not ju then a.collect()end
local fs=a.memKB()if fs>ff then k4(ff==0 and 0 or fs>a.HARD and 1 or ju and 2 or 4,fs-ff);a.collect()end
fM=a.memKB()ut=false
end
local function rw(hf)
a.ov=nil
local B,a6=ky(hf)local c=a.ov
a.ov=nil
return c,a6
end
local function f_(hf)if mr==nil then mr=rw(0)~=nil and rw(0)~=nil end
a.coldTrim()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e)end
local c,a6=a.timed('code',rw,hf)
if not c and mr then k4(0,1<<20);a.collect();c,a6=rw(hf)end
if not c then error('cannot read c'..hf..': '..tostring(a6),0)end
a.coldReads=a.coldReads+1
cL[hf],c.at,cL[0]=c,0,a.coldReads
bW=bW+1
if#bZ<12 and not wp then bZ[#bZ+1]=hf end
return c
end
function a.coldAhead(P,HN)while P[1]and rawget(cL,P[1])do table.remove(P,1)end
if not P[1]then return false end
if HN then
wp=true
local hf=table.remove(P,1)bZ[#bZ+1]=hf
if not pcall(f_,hf)then while P[1]do table.remove(P)end end
wp=false
end
return true
end
function a.coldFirst()return table.concat(bZ,' ')end
setmetatable(cL,{__index=function(B,hf)return f_(hf)end})function a.cold(z)return function(...)local c=cL[z>>8]c.at=cL[0]return c[z&255](...)end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local kI={}a.Fit=kI
local bm zZz.bm0=bm;
local j8=zCc(5687);
kI.start=zCc(5688);
function kI.on(t)return zZz.bm0 and zZz.bm0.on(t)or t end
function kI.close(t)if zZz.bm0 then zZz.bm0.close(t)end end
function kI.layer(r,b)if zZz.bm0 then return zZz.bm0.layer(r,b)end return ctx.layers:create(r,b)end
function kI.font(ah,k)return(zZz.bm0 and zZz.bm0.font or ah.size)(ah,k)end
function kI.back(k)return zZz.bm0 and zZz.bm0.back(k)or k end
function kI.touch(h,m)if zZz.bm0 then return zZz.bm0.touch(h,m)end return h,m end
kI.name=zCc(5689);

Sim.coldEnv[5634]=function()return j8,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local ag={list={},by={},tag={}}a.K=ag
local ub={__index={cap=0,jobs=0,pop=0,per=0,max=1,from=0,tiers='1'}}local function Q(z,ab,eL,c)c.id,c.name,c.cat=z,ab,eL
setmetatable(c,ub)local k=#ag.list+1
if ag.by[z]then error('duplicate id '..z)end
ag.list[k],ag.by[z]=c,k
for c1 in(c.tags or''):gmatch('%S+')do
ag.tag[c1]=ag.tag[c1]or{}table.insert(ag.tag[c1],k)end
end
Q('hut',{'00K','00K'},'home',{cap=5,rent=60,garden=true})Q('house',{'00L','00L'},'home',{cap=8,rent=110})
Q('rows',{'00M','00M'},'home',{cap=30,rent=95})Q('tenement',{'00N','00N'},'home',{cap=100,rent=80})Q('block',{'00O','00O'},'home',{cap=220,rent=130,from=1955})Q('farm',{'00P','00P'},'prod',{jobs=6,tags='food odd',season=true})
Q('fishery',{'00Q','00Q'},'prod',{jobs=5,need='water',tags='food odd'})Q('sawmill',{'00R','00R'},'prod',{jobs=10,need='forest',tiers='12'})Q('mine',{'00S','00S'},'prod',{jobs=40,need='hills',tiers='123',risk=3,pop=200})
Q('workshop',{'00T','00T'},'prod',{jobs=8,tiers='12',pop=100})Q('factory',{'00U','00U'},'prod',{jobs=80,tiers='1234',risk=1,pop=900})Q('plant',{'00V','00V'},'prod',{jobs=200,tiers='1234',risk=1,pop=3000,from=1925})
Q('market',{'00W','00W'},'trade',{open=true,jobs=5,pop=90,per=2500,max=3,tags='food odd'})Q('shop',{'00X','00X'},'trade',{jobs=3,pop=250,per=500,max=8,tags='food goods',tiers='12'})Q('store',{'00Y','00Y'},'trade',{jobs=20,pop=1500,per=2500,max=2,from=1925,tags='food goods',tiers='123'})
Q('tavern',{'00Z','00Z'},'trade',{jobs=4,pop=150,per=900,max=6,tags='meal drink bed',tiers='12'})Q('cafe',{'00a','00a'},'trade',{jobs=4,pop=800,per=1500,max=4,from=1920,tags='coffee',tiers='12'})Q('restaurant',{'00b','00b'},'trade',{jobs=10,pop=900,per=1500,max=3,tags='dine',tiers='123'})
Q('inn',{'00c','00c'},'trade',{jobs=4,pop=300,per=2500,max=3,tags='bed',tiers='12'})Q('bank',{'00d','00d'},'trade',{jobs=8,pop=600,per=4000,max=2,tags='bank',tiers='234'})Q('bath',{'00e','00e'},'trade',{jobs=3,pop=300,per=1500,max=3,tags='wash'})
Q('church',{'00f','00f'},'fun',{jobs=2,pop=60,per=2500,max=3,tags='pray',tiers='3'})Q('club',{'00g','00g'},'fun',{jobs=3,pop=350,per=3000,max=2,from=1920,tags='dance',tiers='12',pub=true})Q('cinema',{'00h','00h'},'fun',{jobs=5,pop=700,per=1500,max=3,from=1915,tags='movie',tiers='12'})
Q('theatre',{'00i','00i'},'fun',{jobs=25,pop=2500,tags='show',tiers='123'})Q('library',{'00j','00j'},'fun',{jobs=2,pop=500,per=3000,max=2,tags='read',tiers='3',pub=true})Q('stadium',{'00k','00k'},'fun',{open=true,jobs=6,pop=2000,from=1925,tags='sport',tiers='12',pub=true})
Q('park',{'00l','00l'},'fun',{open=true,jobs=1,pop=600,per=2500,max=2,tags='walk',pub=true})Q('school',{'00m','00m'},'care',{jobs=6,pop=120,per=1500,max=4,tags='study1',tiers='13',pub=true})Q('college',{'00n','00n'},'care',{jobs=12,pop=900,per=3000,max=2,tags='study2',tiers='134',pub=true})
Q('university',{'00o','00o'},'care',{jobs=60,pop=2500,tags='study3',tiers='134',pub=true})Q('clinic',{'00p','00p'},'care',{jobs=3,pop=220,per=2000,max=3,tags='heal1',tiers='13',pub=true})Q('hospital',{'00q','00q'},'care',{jobs=40,pop=1200,per=4000,max=2,tags='heal1 heal2',tiers='1234',pub=true})
Q('pharmacy',{'00r','00r'},'care',{jobs=2,pop=500,per=2000,max=3,tags='medicine',tiers='23'})Q('townhall',{'00s','00s'},'civic',{jobs=6,pop=200,tags='office',tiers='234',pub=true})Q('post',{'00t','00t'},'civic',{jobs=3,pop=180,per=4000,max=2,tags='mail',tiers='12',pub=true})
Q('police',{'00u','00u'},'civic',{jobs=8,pop=400,per=3000,max=3,tiers='234',pub=true})Q('fire',{'00v','00v'},'civic',{jobs=6,pop=500,per=4000,max=2,tiers='12',pub=true})Q('court',{'00w','00w'},'civic',{jobs=6,pop=1500,tiers='34',pub=true})
Q('paper',{'00x','00x'},'civic',{jobs=8,pop=1200,tags='ads',tiers='234'})Q('station',{'00y','00y'},'civic',{jobs=12,need='rail',pop=1,tags='train odd',tiers='12',pub=true})Q('depot',{'00z','00z'},'civic',{jobs=6,pop=400,from=1928,tags='bus',tiers='12',pub=true})
Q('port',{'00+','00+'},'civic',{jobs=12,need='water',pop=700,tags='odd sea',tiers='12'})Q('offices',{'00-','00-'},'trade',{max=0,from=1870})assert(#ag.list<64,'a plot keeps the kind in six bits')ag.tier={{name={'010','010'},pay=420,edu=0,skill=0,top=40},
{name={'011','011'},pay=700,edu=1,skill=25,top=60},{name={'012','012'},pay=1100,edu=2,skill=0,top=80},{name={'013','013'},pay=1900,edu=3,skill=75,top=100},}ag.edu={{'014','014'},{'015','015'},{'016','016'},{'017','017'}}
function ag.retail(g)return g.cat=='trade'and g.tags and g.tags:find('food',1,true)~=nil end
function ag.cost(g)return(ag.worth and ag.worth(g)or g.cap>0 and 20000+g.cap*4000 or 4000+g.jobs*1500)*(g.pct or 100)//100 end
ag.weeks=zCc(4367);
local Dj={hut={{{'00K','00K'},100},{{'018','018'},100},{{'019','019'},105},{{'01A','01A'},85},{{'01B','01B'},110}},house={{{'00L','00L'},100},{{'01C','01C'},125},{{'01D','01D'},110},
{{'01E','01E'},95}},rows={{{'01F','01F'},100},{{'01G','01G'},80},{{'01H','01H'},120},{{'01I','01I'},105}},tenement={{{'00N','00N'},100},{{'01J','01J'},115},
{{'01K','01K'},105},{{'01L','01L'},85}},block={{{'00O','00O'},100},{{'01M','01M'},115},{{'01N','01N'},95}},}for z,P in pairs(Dj)do
local aM=ag.list[ag.by[z]]
aM.var={}for w,L in ipairs(P)do
aM.var[w]=setmetatable({name=L[1],pct=L[2],rent=aM.rent*L[2]//100,v=w},{__index=aM})end
end


end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,bi=a.L,a.hash
local J={w=30,h=20,KM=5,TOWNS=24}local mn={{20,13,12},{26,17,18},{30,20,24}}J.size=zCc(5690);
function J.sizeOf(k)return mn[k]end
a.W=J
local lB={{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},{'01X','01X'},
{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},{'01h','01h'},
{'01i','01i'},{'01j','01j'},{'01k','01k'},{'01l','01l'}}J.NAMES=lB
function J.idx(h,m)return m*J.w+h+1 end
function J.xy(j)j=j-1;return j%J.w,j//J.w end
local C3={{1,0},{0,1},{-1,1},{-1,0},{-1,-1},{0,-1}}local o_={{1,0},{1,1},{0,1},{-1,0},{0,-1},{1,-1}}
function J.side(j,v)local h,m=J.xy(j)local D=(m%2==0 and C3 or o_)[v]local eT,cZ=h+D[1],m+D[2]if eT>=0 and eT<J.w and cZ>=0 and cZ<J.h then return cZ*J.w+eT+1 end
end
J.near=zCc(3843);
function J.dist(i,e)local ce,cf=J.xy(i);local bb,a_=J.xy(e)local Ev,EI=ce-(cf-cf%2)//2,bb-(a_-a_%2)//2
local yG,yH=Ev-EI,cf-a_
return(math.abs(yG)+math.abs(yH)+math.abs(yG+yH))//2
end
local dj={s='w',l='w',p='p',a='p',f='f',h='h',H='h',m='h'}function J.raw(j)return a.st.land:sub(j,j)end
function J.land(j)return dj[a.st.land:sub(j,j)]end
J.free=zCc(3844);
function J.ekey(j,C)if j>C then j,C=C,j end return j*1024+C end
function J.river(j,C)local n=J.riv
if not n then n={};for B,g in ipairs(a.st.riv or{})do n[g]=true end;J.riv=n end
return n[J.ekey(j,C)]end
function J.net()local k=J.nets
if not k then
k={road={},rail={}}for B,n in ipairs(a.st.roads)do
local f=n[5]for g=1,#f-1 do
local K=J.ekey(f[g],f[g+1])k.road[K]=true
if n[4]==1 then k.rail[K]=true end
end
end
J.nets=k
end
return k
end
function J.owner(j)
local D=J.own
if not D then
D={}for z,c in ipairs(a.st.towns)do for B,o in ipairs(c.cells)do D[o]=z end end
J.own=D
end
return D[j]end
function J.around(c,Q)local k,bx=0,{}for B,o in ipairs(c.cells)do
for v=1,6 do
local j=J.side(o,v)if j then
if not bx[j]and J.land(j)==Q and not J.owner(j)then bx[j]=true;k=k+1 end
if Q=='w'and J.river(o,j)then k=k+1 end
end
end
end
return k
end
local fp=zCc(3851);
local GF=zCc(3852);
local uP=zCc(3853);
local mz=zCc(3854);
local GI=zCc(3855);
local DE={4,3,3,3,2,2,2,2,2,2,2,2}
local sB=zCc(3856);
local tw={p=3,a=3,f=4,h=6,H=7,m=15}
local BQ=zCc(3845);
local GJ=zCc(3857);
local Gp=zCc(3858);
local GH=zCc(3859);
J.MODES={{id='foot',name={'01m','01m'},per=15,add=0,fare=0,tire=4},
{id='cart',name={'01n','01n'},per=6,add=20,fare=2,tire=1},{id='bus',name={'01o','01o'},per=2,add=20,fare=3,tire=1,tag='bus',from=1928},{id='train',name={'01p','01p'},per=1,add=30,fare=4,tire=1,tag='train',rail=true},
}J.leg=zCc(5444);
function J.roadsOf(z)local t=J.graph
if not t then
t={}for B,n in ipairs(a.st.roads)do
t[n[1]]=t[n[1]]or{};t[n[2]]=t[n[2]]or{}table.insert(t[n[1]],n);table.insert(t[n[2]],n)end
J.graph=t
end
return t[z]or{}end
J.route=zCc(5445);
local Ba,A9,df zZz.Ba0=Ba;zZz.A91=A9;zZz.df2=df;
J.reach=zCc(3585);
J.nearest=zCc(3909);
J.NATIONS={{'01q','01q'},{'01S','01S'},{'01r','01r'},{'01s','01s'},{'01t','01t'},{'01u','01u'}}
local GG=zCc(3860);
function J.nat(j)local A=a.st.nat;return A and(A:byte(j)-48)or 1 end
function J.natOf(c)return c.nat or 1 end
function J.natName(g)return a.T(J.NATIONS[(g+a.st.seed)%#J.NATIONS+1])end
J.make=zCc(5691);

Sim.coldEnv[3588]=function()return J,a,zZz end
Sim.coldEnv[3844]=function()return BQ,J,a,bi,fp,mz,tw,uP end
Sim.coldEnv[5380]=function()return J,a end
Sim.coldEnv[5636]=function()return BQ,DE,GF,GG,GH,GI,GJ,Gp,J,a,bi,lB,mn,sB,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,bi,ag,J=a.L,a.hash,a.K,a.W
local y={cache={}}a.Town=y
local g9,s5,lC=0,1,2
local function Gk(f)return f&63 end
local function jb(f)return f>>6&3 end
local function i_(f)return f>>8&255 end
local function jm(f)return f>>18&15 end
local function sx(f,o)return f&~(15<<18)|o<<18 end
local function bt(Q,cp,hR,i1,bl)return Q|cp<<6|hR<<8|(i1 or 0)<<16|(bl or 10)<<18 end
y.kindOf,y.stageOf,y.numOf,y.condOf,y.setCond=Gk,jb,i_,jm,sx
function y.ownerOf(f)return f>>16&3 end
function y.wardOf(j)return(j-1)//36+1 end
function y.wardAt(c,dG)for v,o in ipairs(c.cells)do if dG==o then return v end end
end
function y.name(c)return a.T(J.NAMES[c.n])end
function y.pair(c)return J.NAMES[c.n]end
function y.touch(c)y.cache[c.id]=nil end
function y.scan(c)local o=y.cache[c.id]if o then return o end
o={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},up={}}local P,k,cr=ag.list,o.n,o.up
for j=1,#c.plots do
local f=c.plots[j]local Q=f&63
if Q==0 then o.free=o.free+1
else
local cp=f>>6&3
if cp==s5 then cr[Q]=(cr[Q]or 0)+1
elseif cp==lC then if f>>18&15==0 then o.ruins=o.ruins+1 else o.shut=o.shut+1 end end
if cp==g9 then
local g=P[Q]k[Q]=(k[Q]or 0)+1
if g.cap>0 then o.cap=o.cap+g.cap;o.res=o.res+(f>>8&255)else
o.jobs=o.jobs+g.jobs
if g.pub then o.pub=o.pub+g.jobs;o.halls=o.halls+1 else o.shops=o.shops+1 end
if g.cat=='prod'then o.prod=o.prod+g.jobs elseif g.cat=='trade'or g.cat=='fun'then o.trade=o.trade+g.jobs end
end
end
end
end
y.cache[c.id]=o
return o
end
function y.pop(c)return y.scan(c).res end
function y.count(c,z)return y.scan(c).n[ag.by[z]]or 0 end
function y.has(c,c1)local k=y.scan(c).n
for B,Q in ipairs(ag.tag[c1]or{})do if k[Q]then return true end end
return false
end
function y.find(c,c1)local F,dK={},{}for B,Q in ipairs(ag.tag[c1]or{})do dK[Q]=true end
for j=1,#c.plots do
local f=c.plots[j]if dK[f&63]and f>>6&3==g9 then F[#F+1]=j end
end
return F
end
function y.at(c,j)local f=c.plots[j]or 0
local g=ag.list[f&63]if g and g.var then g=g.var[a.hash(a.st.seed,c.id*43+j,841)%1000%#g.var+1]end
return g,f
end
function y.isOpen(c,j)local f=c.plots[j];return f and f&63>0 and f>>6&3==g9 end
function y.rail(c)for B,n in ipairs(J.roadsOf(c.id))do if n[4]==1 then return true end end
return false
end
function y.class(c)local f=y.pop(c)if c.id==1 then return d(-121)end
return f<150 and d(-122)or f<1500 and d(-123)or d(-124)end
function y.labour(c)local o=y.scan(c)local r=o.res*2//5
return r,r<o.jobs and r or o.jobs,o.jobs
end
y.staff=zCc(5186);
function y.roomAt(c,j)if not y.isOpen(c,j)then return false end
local g,f=y.at(c,j)if g.cap==0 or y.ownerOf(f)==2 then return false end
if i_(f)<g.cap then return true end
return bi(a.st.seed,a.st.day//7,c.id*1000+j,41)%100<g.cap
end
function y.wage(c,aM)local r,B,C=y.labour(c)return aM*(C>r and 110 or r-C>r//10 and 90 or 100)//100
end
function y.rent(c,g,j)local o=y.scan(c)local fh=o.cap-o.res
local bl=j and jm(c.plots[j])or 8
return a.px(g.rent*(fh<o.cap//20 and 130 or fh>o.cap//4 and 85 or 100)//100*(60+bl*5)//100)end
function y.rentAt(c,j)return y.rent(c,y.at(c,j),j)end
function y.rooms(c,ae)local am,rW={}for j=1,#c.plots do
if y.roomAt(c,j)and not(ae and ae.town==c.id and ae.plot==j)then
local z=y.at(c,j).id
local c4=y.rentAt(c,j)if not am[z]or c4<y.rentAt(c,am[z])then am[z]=j end
if not rW or c4<rW then rW=c4 end
end
end
return am,rW
end
function y.land(c)return a.px(4000+y.scan(c).res*2)end
function y.spot(c,j)return 100 end
y.price=zCc(5692);
y.fix=zCc(5693);
function y.cost(c,g)return ag.cost(g)end
y.yield=zCc(5694);
local hL=zCc(3846);
local bK=zCc(3847);
local GK=zCc(3861);
y.build=zCc(3862);
y.close=zCc(2305);
y.settle=zCc(3848);
y.leave=zCc(3863);
local function lv(c,g,bL)if g.id=='clinic'and c.projects and(c.projects.clinic or c.projects.gift)then bL=math.max(bL,g.pop)end
if g.cat=='home'or g.cat=='prod'then return nil end
if g.from>a.year()or bL<g.pop then return 0 end
if g.need=='rail'and not y.rail(c)then return 0 end
if g.need=='water'and J.around(c,'w')==0 then return 0 end
local k=1+(g.per>0 and(bL-g.pop)//g.per or 0)return k>g.max and g.max or k
end
local F5=zCc(3864);
local Bc=zCc(3865);
local BN=zCc(5695);
local function at(c,o,u)
local z,aB=c.id,a.pay
local hg,e8,fB={z,'folk'},{z,'biz'},{z,'gov'}if o.jobs==0 then return end
local bk=a.Towns
local A_,AZ,wf=o.pub*u//o.jobs,o.prod*u//o.jobs,o.trade*u//o.jobs
local e9=u*500
if e9>c.folk then e9=c.folk>0 and c.folk or 0 end
local Fy=(o.n[ag.by.farm]or 0)*ag.list[ag.by.farm].jobs+(o.n[ag.by.fishery]or 0)*ag.list[ag.by.fishery].jobs
local px=Fy*u//o.jobs*1500
local mD=o.res*80
if mD>e9*2//5 then mD=e9*2//5 end
if px>mD then px=mD end
aB(hg,e8,px,'food')
local df=bk and bk.market(c)or 100
aB('world',e8,(AZ*1500-px)*df//100,'export')aB(e8,hg,(u-A_)*620,'wages')aB(fB,hg,A_*620,'wages')local yw=bk and bk.tax(c)or 10
aB(hg,fB,u*620*yw//100,'tax')aB(e8,fB,(AZ*400+wf*200)*yw//100,'tax')
local gd=bk and bk.stateAcc and bk.stateAcc(c)if gd then aB(hg,gd,u*620*bk.ntax(c)//100,'state')end
e9=e9-px
local bj=e9*13//20
if bj>wf*2000 then bj=wf*2000 end
bj=bj*(bk and bk.trade and bk.trade(c)or 100)//100
aB(hg,e8,bj,'trade')
aB(hg,'world',e9-bj,'import')aB(fB,'world',o.halls*200,'upkeep')aB(e8,'world',o.shops*150,'upkeep')if c.gov<0 then
if gd and bk.canLend(c,-c.gov)then aB(gd,fB,-c.gov,'subsidy')else aB('world',fB,-c.gov,'subsidy')end
end
if c.biz<0 then aB('world',e8,-c.biz,'credit');c.red=(c.red or 0)+1 end
local al=o.res*2500+100000
if c.gov>al then aB(fB,gd or'world',c.gov-al,'remit')end
al=o.jobs*3000+50000
if c.biz>al then aB(e8,'world',c.biz-al,'dividend')end
al=o.res*1500+10000
if c.folk>al then aB(hg,'world',c.folk-al,'savings')end
end
local vO=zCc(5155);
local xE=zCc(3866);
function y.week(c,dY)local ib=false
local gS=y.scan(c).res>0 and not(a.Towns and a.Towns.gone(c))for j=1,#c.plots do
local f=c.plots[j]local cp=f>>6&3
local aK=a.st.self
if cp==s5 and not(aK and aK.t==c.id and aK.i==j and y.ownerOf(f)==2)then
local bp=i_(f)-1
if bp<=0 then
c.plots[j]=bt(f&63,g9,0,y.ownerOf(f),10);ib=true
if y.ownerOf(f)==2 then a.news(ag.list[f&63].cap>0 and{'01z','01z'}or{'41V','41V'},c.id)
elseif not dY then a.news({'01+','01+'},c.id,y.pair(c),ag.list[f&63].name)end
else c.plots[j]=f-256 end
y.touch(c)elseif cp==lC and f&63>0 then
local k,bl,aK=i_(f)+1,jm(f),y.ownerOf(f)
if bl>0 and k>=12 then
c.plots[j]=bt(f&63,lC,0,aK,bl-1);y.touch(c)elseif bl==0 and k>=250 then
if aK~=2 and gS then c.plots[j]=0;y.touch(c)end
else c.plots[j]=f+256 end
end
end
local o=y.scan(c)local r,u,C=y.labour(c)c.emp=u
if not dY then at(c,o,u)end
if r>C then
local jq=r-C-(dY and 0 or r//20)if jq>0 then y.leave(c,dY and jq*5//2 or jq*5//8+1);ib=true end
elseif C>r then
local bX=(C-r)*5//2+1
local fh=o.cap-o.res-(o.cap//12+2)local wi=0
while fh<bX and wi<(dY and 40 or 1)do
wi=wi+1
local ad=xE(c,o,dY,fh)if not ad then break end
fh=fh+ad
o=y.scan(c)ib=true
end
local lN=bX<fh and bX or fh
if lN<0 then lN=0 end
lN=lN*(y.pull and y.pull(c)or 100)//100
if not dY and lN>o.res//40+3 then lN=o.res//40+3 end
if lN>0 and y.settle(c,lN)>0 then ib=true end
end
o=y.scan(c)if o.cap-o.res<o.cap//12+2 and xE(c,o,dY,o.cap-o.res)then ib=true end
o=y.scan(c)if not dY and o.cap-o.res>o.cap//4 and(a.st.day//7+c.id)%4==0 then
for Q=1,5 do
local j=(o.n[Q]or 0)>0 and BN(c,Q,true)
if j and o.cap-o.res-ag.list[Q].cap>o.cap//5 then y.close(c,j,'empty');ib=true;break end
end
end
if not dY and o.res>0 and not y.has(c,'food')and(o.n[ag.by.farm]or 0)+(o.up[ag.by.farm]or 0)==0 then
if vO(c,ag.by.farm)or y.build(c,ag.by.farm)then ib=true end
end
local aQ,as=1,#ag.list
if not dY then c.turn=c.turn%#ag.list+1;aQ,as=c.turn,c.turn end
for Q=aQ,as do
local g=ag.list[Q]local dK=lv(c,g,o.res)if dK then
local cw=o.n[Q]or 0
local e7=cw+(o.up[Q]or 0)if dK>e7 then
local ap=y.cost(c,g)
local aA=g.pub and'gov'or'biz'if dY then
if y.build(c,Q,true)then ib=true end
elseif vO(c,Q)then
a.pay({c.id,aA},'world',c[aA]>ap//4 and ap//4 or 0,'repair');ib=true
elseif g.pub and c.gov>=ap//2 then
if y.build(c,Q)then
a.pay('world',{c.id,'gov'},ap//2,'grant');a.pay({c.id,'gov'},'world',ap,'build');ib=true
end
elseif not g.pub and c[aA]>=ap then
if y.build(c,Q)then a.pay({c.id,aA},'world',ap,'build');ib=true end
end
elseif cw>0 and lv(c,g,o.res*5//4)<cw then
local j=BN(c,Q)if j then
y.close(c,j,'few')if not dY then a.news({'01-','01-'},c.id,y.pair(c),g.name)end
ib=true
end
end
o=y.scan(c)end
end
return ib
end
y.year=zCc(5696);
y.found=zCc(3849);

Sim.coldEnv[2309]=function()return a,bt,i_,jm,lC,y end
Sim.coldEnv[3845]=function()return Bc,F5,GK,J,a,ag,bK,bi,bt,g9,hL,i_,jb,jm,lC,s5,sx,vO,y end
Sim.coldEnv[5125]=function()return bt,g9,jb,jm,lC,y end
Sim.coldEnv[5637]=function()return J,a,ag,bi,g9,i_,jb,jm,lC,sx,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y=a.L,a.K,a.W,a.Town
local E={}a.Hero=E
local X=a.clamp
E.CAUSE={hunger={'022','022'},cold={'023','023'},ill={'024','024'},age={'025','025'},work={'026','026'},
gloom={'027','027'},tired={'028','028'},}function E.age()local b=a.st.hero;return b.age0+(a.st.day-b.day0)//336 end
function E.top()local i=E.age()local al=i<=50 and 100 or X(100-(i-50)*3//2,30,100)if a.BodyParts and a.BodyParts.get(a.st.hero,'lungs')>=1 and al>90 then al=90 end
return al
end
function E.town()return a.st.towns[a.st.hero.town]end
function E.fx(ar,aR)local b=a.st.hero
for g,v in pairs(ar)do
local al=g=='health'and E.top()or 100
if g=='health'and v<0 and a.st.level==1 and v>-100 then v=-math.max(1,-v*3//4)end
local w=X(b[g]+v,0,al)
if g=='health'and w<b.health then
aR=aR or'ill'b.hurt[aR]=(b.hurt[aR]or 0)+b.health-w
if a.Legacy then a.Legacy.loss(b,aR,b.health-w)end
end
b[g]=w
end
end
E.POINTS,E.TOP=24,7
E.STATS={{{'029','029'},{'02A','02A'}},
{{'02B','02B'},{'02C','02C'}},{{'02D','02D'},{'02E','02E'}},{{'02F','02F'},{'02G','02G'}},{{'02H','02H'},{'02I','02I'}},
{{'02J','02J'},{'02K','02K'}},}E.marked=zCc(5666);
function E.q(j)local b=a.st.hero;return(b.stats and b.stats[j]or 4)-4 end
function E.tire(k,hh)if k<=0 then return k end
local v=E.q(2)+(hh and E.q(1)or 0)local b=a.st.hero
if hh and a.BodyParts.works(b,'legs')>=1 and not(b.things and b.things[15])then k=k*3//2 end
return math.max(1,k*(10-v)//10)end
function E.name(b)b=b or a.st.hero
if b.name then return b.name end
if not b.n then return d(-149)end
return a.People.name({f=b.sex==2,n=b.n,s=b.s})end
E.new=zCc(3867);
function E.rumour(c)local am,fh
for B,n in ipairs(J.roadsOf(c.id))do
local p=a.st.towns[n[1]==c.id and n[2]or n[1]]local r,B,C=y.labour(p)local k=C-r+#E.vacancies(p)if k>(fh or 0)then am,fh=p,k end
end
return am
end
local xr={60,25,10,5}local function AQ(g,bU)local O=0
for o in g.tiers:gmatch('%d')do O=O+xr[tonumber(o)]end
local k=g.jobs*xr[bU]//O
return k>0 and k or 1
end
function E.pay(c,bU,bt)local k=y.wage(c,ag.tier[bU].pay)
if bt and a.Work and a.Work.payPct then k=k*a.Work.payPct(c,bt,bU)//100 end
return k
end
function E.post(b)local Y=a.st.civ and a.st.civ.of
if Y and a.st.towns[Y.c]then return a.F(d(-150),y.name(a.st.towns[Y.c]))end
local C=b.job
if C then return a.Work.title(a.st.towns[C.town],C.plot,C.tier)end
end
function E.works(b)return b.job~=nil or(a.st.civ and a.st.civ.of)~=nil end
E.leads=zCc(5641);
E.vacancyKey=zCc(5642);
E.nextTier=zCc(5697);
function E.vacancies(c)
local q,F=a.st,{}local o=y.scan(c)if o.vacWeek==q.day//7 then return o.vac end
o.vac,o.vacWeek=F,q.day//7
local r,B,C=y.labour(c)local g4=q.day//7
for j=1,#c.plots do
if y.isOpen(c,j)then
local g=y.at(c,j)if g.jobs>0 then
for o in g.tiers:gmatch('%d')do
local bU=tonumber(o)local eX=bU==4 and 2+AQ(g,bU)//2 or 4+AQ(g,bU)*(C>r and 6 or 2)if eX>90 then eX=90 end
if a.hash(q.seed,g4,c.id*1000+j,bU)%100<eX then F[#F+1]={plot=j,tier=bU}end
end
end
end
end
return F
end
local DN,DO=8*336,50
E.unfit=zCc(5643);
E.hire=zCc(5698);
E.tax=zCc(5644);
local le=zCc(5699);
E.employer=zCc(5700);
E.boss=zCc(5701);
E.wage=zCc(5702);
E.settle=zCc(5703);
E.held=zCc(5704);
E.lose=zCc(5705);
E.closed=zCc(2306);
E.illNews={'02R','02R'}E.medicate=zCc(2307);
local function Jm(b)local T=b.job
if T then
local eq,jP=E.settle(T)if eq then
a.news({'02S','02S'},b.town,a.money(eq),a.money(jP))
end
if T.miss>=3 then E.lose({'02T','02T'})else T.miss=0 end
end
end
local Jp=zCc(2308);
function E.night(b9)local q,b=a.st,a.st.hero
if b.prom and a.Secret then a.Secret.arrival()end
local uT=b9~='street'local F1=b.health
local iv=a.weekday()if b.job and iv<=6 and b.did.shift~=q.day and not b.ill and b9~='ward'then b.job.miss=b.job.miss+1 end
local u9=0
while u9<2 and b.stock>0 and b.food<=75 do b.stock=b.stock-1;b.food=X(b.food+35,0,100);u9=u9+1 end
E.fx({food=-40,mood=-2,clean=-10})if b9=='home'and b.clean<60 then b.clean=60 end
b.energy=b9=='street'and(a.winter()and 40 or 60)or b9=='friend'and 90 or 100
if b.food<=0 then
E.fx({health=-5,mood=-5},'hunger')a.news({'02a','02a'},b.town)elseif b.food<30 then
a.news({'02b','02b'},b.town)
end
if b9=='street'then
E.fx({health=a.winter()and-6 or-2,mood=-6},'cold')a.news(a.winter()and{'02c','02c'}or{'02d','02d'},b.town)
end
if b.traits and b.traits.shell then E.fx({mood=-1})end
if b.mood<15 then E.fx({health=-1},'gloom')end
local cP=b.ill
if cP then
cP.days=cP.days+1
if cP.sev==1 then
E.fx({health=-2},'ill')if uT and b.food>0 and cP.days>=cP.len then
b.ill=nil
a.news({'02e','02e'},b.town)
elseif cP.days>cP.len+3 and a.rnd(100)<=15 then
cP.sev=2
a.news({'02f','02f'},b.town)end
else
E.fx({health=-4},'ill')local vK=3
if q.level~=3 and not y.has(E.town(),'heal2')then
vK=vK+(q.level==1 and 3 or 1)+math.max(0,E.q(2))//2
end
if uT and b.food>=40 and a.rnd(100)<=vK then
cP.sev,cP.len=1,cP.days+5
a.news({'02g','02g'},b.town)
end
end
if b.energy>60 then b.energy=60 end
else
local ba=4
if b.food<30 then ba=ba*2 end
if b9=='street'and a.winter()then ba=ba*4 end
if b.clean<20 then ba=ba*2 end
if E.age()>60 then ba=ba*2 end
ba=ba*(8-E.q(6))//8
if a.BodyParts.get(b,'lungs')>=1 then ba=ba*(a.BodyParts.get(b,'lungs')+1)end
if a.rnd(1000)<=a.risk(ba)then
b.ill={sev=1,days=0,len=4+a.rnd(4)}a.news(E.illNews,b.town)elseif uT and b.food>=40 then E.fx({health=2})end
end
if b.health>E.top()then b.health=E.top()end
q.day,q.min=q.day+1,0
b.lostDay=F1-b.health
local _=q.day
if _%7==6 then Jm(b)end
if _%7==0 then Jp(b)end
for z,c in ipairs(q.towns)do if z%7==_%7 then y.week(c)end end
if _%336==0 then E.newYear()end
if a.People then a.People.day()end
if _%7==0 then a.fire('week')end
a.fire('night',b9)
for g,w in pairs(b.hurt)do b.hurt[g]=w-(w+9)//10 end
if b.health<=0 then E.die()end
end
E.newYear=zCc(5706);
E.die=zCc(5707);

Sim.coldEnv[2310]=function()return E,a,ag,y end
Sim.coldEnv[3846]=function()return E,a end
Sim.coldEnv[5638]=function()return DN,DO,E,J,a,ag,d,le,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah=a.L,a.F
local E=a.Hero
local cM={}a.BodyParts=cM
local tp={{id='eyes',n={'02i','02i'},lv={{'02j','02j'},{'02k','02k'},{'02l','02l'},{'02m','02m'}},st={{},{},{6,2},{6,3}},aid={2,{'02n','02n'}}},
{id='ears',n={'02o','02o'},lv={{'02p','02p'},{'02q','02q'},{'02r','02r'}},st={{},{},{}},aid={2,{'02s','02s'}}},{id='arms',n={'02t','02t'},lv={{'02u','02u'},{'02v','02v'},{'02w','02w'}},st={{},{3,1},{1,2,3,2}},aid={2,{'02x','02x'}}},
{id='legs',n={'02y','02y'},lv={{'02u','02u'},{'02z','02z'},{'02+','02+'}},st={{},{3,1},{3,2,2,1}},aid={2,{'02-','02-'}}},{id='back',n={'030','030'},lv={{'031','031'},{'032','032'}},st={{},{}}},
{id='lungs',n={'033','033'},lv={{'02u','02u'},{'034','034'},{'035','035'}},st={{},{},{2,1}}},{id='heart',n={'036','036'},lv={{'037','037'},{'038','038'}},st={{},{}}},{id='stomach',n={'039','039'},lv={{'03A','03A'},{'03B','03B'}},st={{},{}}},
{id='appendix',n={'03C','03C'},lv={{'03D','03D'},{'03E','03E'}},st={{},{}}},}local h5={}for j,f in ipairs(tp)do h5[f.id]=f end
cM.PARTS=tp
cM.AIL={heart='heart',tb='lungs',ulcer='stomach',back='back',copd='lungs',sugar='blood',tumor='any'}
local function ac(b)b=b or a.st.hero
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
cM.rec=ac
local function a3(z)return h5[z]end
function cM.get(b,z)return ac(b)[z]or 0 end
function cM.works(b,z)local w=cM.get(b,z)local f=a3(z)if w>0 and f.aid and b.aid and b.aid[z]and w<=f.aid[1]then return 0 end
return w
end
cM.set=zCc(5889);
cM.give=zCc(5890);
function cM.name(z)return a3(z).n end
cM.word=zCc(5891);
local Dt={see={'03F','03F'},hear={'03G','03G'},
arm={'03H','03H'},leg={'03I','03I'},back={'03J','03J'},lungs={'03K','03K'},heart={'03L','03L'},
}local function an(g)return a.T(Dt[g])end
cM.able=zCc(5645);
function cM.marked(b)ac(b)for B,z in ipairs({'eyes','ears','arms','legs'})do if cM.works(b,z)>=(z=='eyes'and 2 or 1)then return true end end
return false
end
cM.lines=zCc(2601);
local Eb={{'drive',{'03M','03M'}},{'cycle',{'03N','03N'}},{'heavy',{'03O','03O'}},
{'army',{'03P','03P'}},{'fight',{'03Q','03Q'}},{'see',{'03R','03R'}}}function cM.closed(b)local F={}for B,r in ipairs(Eb)do if cM.able(b,r[1])then F[#F+1]=a.T(r[2])end end
return table.concat(F,', ')
end
local function eX(k)return a.rnd(1000)<=k end
local C0={mine=true,plant=true,factory=true,sawmill=true}a.on('year',zCc(5892))a.on('week',function()local b=a.st and a.st.hero
if not b or b.dead or b.ill or b.jail or not a.winter()then return end
local i,z4=E.age(),cM.get(b,'lungs')local ba=3*(z4+1)*(i>=65 and 4 or i<=5 and 2 or 1)*(b.home and 1 or 3)if a.rnd(10000)>ba then return end
b.ill={sev=2,days=0,len=10,k='pneu'}E.fx({health=-math.min(12,math.max(0,b.health-10))},'ill')a.news({'03V','03V'},0)if z4==0 and a.rnd(10)==1 then cM.set(b,'lungs',1)end
end)cM.aids=zCc(5377);
cM.PARTS_WORD=zCc(5893);

Sim.coldEnv[2567]=function()return a,cM,tp end
Sim.coldEnv[5383]=function()return a,cM,d end
Sim.coldEnv[5639]=function()return a,an,cM end
Sim.coldEnv[5895]=function()return C0,E,a,a3,ac,cM,eX,h5 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,E,y=a.L,a.F,a.Hero,a.Town
local X,M,N=a.clamp,math.min,math.max
local aV={}a.Self=aV
local qN={honest='crook',crook='honest',kind='cruel',cruel='kind',brave='coward',coward='brave',generous='greedy',greedy='generous',
diligent='lazy',lazy='diligent',careful='reckless',reckless='careful',loyal='faithless',faithless='loyal',modest='vain',vain='modest'}aV.OPP=qN
aV.mark=zCc(4865);
function aV.good()return aV.trail('kind')+aV.trail('generous')end
local td=10
aV.far=zCc(5646);
a.on('night',function()local b=a.st and a.st.hero
if b and not b.dead and not(b.arr and b.arr[1]==b.town)then b.arr={b.town,a.st.day}end
end)function aV.trail(g)local c=a.st.hero.trail or{};return(c[g]or 0)-(c[qN[g]]or 0)end
function aV.assets(b)b=b or a.st.hero
local F={{'cash',b.cash},{'bank',b.bank}}for B,c in pairs(a.st.towns)do
if c.plots then
for j=1,#c.plots do
if c.plots[j]>>16&3==2 then
local g=y.at(c,j)local Q=b.home and b.home.own and b.home.town==c.id and b.home.plot==j and'home'or a.Biz and a.Biz.of and a.Biz.of(c,j)and'biz'or g and'house'or'plot'F[#F+1]={Q,y.price(c,j),c.id,j}end
end
end
end
if a.Things and a.Things.worth then local w,k=a.Things.worth();if k>0 then F[#F+1]={'car',w}end end
if a.Money and a.Money.papers then local w=a.Money.papers();if w>0 then F[#F+1]={'paper',w}end end
return F
end
local function jU(b)local r=0
for B,i in ipairs(aV.assets(b))do r=r+i[2]end
local bF=a.st.px or 10000
return r//100*10000//bF
end
aV.wealth=jU
local h3={}function aV.class(b)b=b or a.st.hero
if h3.day~=a.st.day or h3.cash~=b.cash or h3.bank~=b.bank or h3.h~=b then h3.day,h3.cash,h3.bank,h3.h,h3.w=a.st.day,b.cash,b.bank,b,jU(b)end
local r=h3.w
return r<20 and 1 or r<150 and 2 or r<2000 and 3 or r<10000 and 4 or 5
end
local ex={day=-1}function aV.tags(b)b=b or a.st.hero
local q=a.st
if ex.day==q.day and ex.h==b and ex.cash==b.cash then return ex.t end
local c,dk={},a.BodyParts
local gN=aV.class(b)c.destitute,c.poor,c.rich,c.wealthy=gN==1,gN<=2,gN==5,gN>=4
local T=b.job
c.jobless=not E.works(b)c.worker=T and T.tier==1 or false
c.clerk=T and T.tier==2 or false
c.boss=T and T.tier>=3 or false
c.mayor=q.civ and q.civ.of~=nil or false
c.owner=b.home and b.home.own or false
c.tenant=b.home and not b.home.own and not b.home.kin or false
c.homeless=not b.home
c.educated=(b.edu or 0)>=2
c.unschooled=(b.edu or 0)==0
local gi=b.fame and b.fame[b.town]or 0
c.famous,c.unknown,c.notorious=gi>=50,gi<10 and gi>-10,gi<=-30
local cH=b.traits or{}c.record,c.foreign,c.veteran,c.scarred,c.shell=cH.record and true or false,cH.foreign and true or false,(q.mil and q.mil.vet)and true or false,cH.scar and true or false,cH.shell and true or false
if dk then
c.lame=dk.works(b,'legs')>=1
c.blind=dk.get(b,'eyes')>=3
c.deaf=dk.works(b,'ears')>=2
c.maimed=dk.marked(b)end
c.sick=b.ill~=nil or b.inj~=nil
c.indebted=a.Money and a.Money.owed and a.Money.owed()>0 or false
local i=E.age()c.young,c.old=i<25,i>=60
c.woman=b.sex==2
local rX,dO=false,false
for B,f in ipairs(b.pp or{})do if f.mate then rX=true end end
dO=q.fam and q.fam.kids and#q.fam.kids>0 or false
c.married,c.parent=rX,dO
local p=E.q
c.strong,c.weak=p(1)>=2,p(1)<=-2
c.sharp,c.slow=p(4)>=2,p(4)<=-2
c.charming,c.plain=p(5)>=2,p(5)<=-2
c.lucky,c.unlucky=p(6)>=2,p(6)<=-2
c.dirty=(b.clean or 50)<30
c.dressed=(b.dress or 0)>50
for B,g in ipairs({'honest','kind','brave','generous','diligent','careful','loyal','modest'})do
local w=aV.trail(g)c[g],c[qN[g]]=w>=2,w<=-2
end
if a.Perks then for g in pairs(b.perks or{})do c['pk_'..g]=true end end
local jR=b.tm and b.tm.have
if jR then for g in pairs(jR)do c['te_'..g]=true end end
ex.day,ex.h,ex.cash,ex.t=q.day,b,b.cash,c
return c
end
function aV.is(c1)return aV.tags()[c1]and true or false end
function aV.touch()ex.day=-1;h3.day=-1 end
local y8=zCc(3868);
a.on('begin',y8);a.on('clear',y8)aV.regardParts=zCc(5647);
aV.regard=zCc(5648);
function aV.meetWord(n)local j=X(n,-3,3)+4
return(d(-242)):match(('[^|]*|'):rep(j-1)..'([^|]*)')
end
aV.lean=zCc(4866);
aV.fame=zCc(4867);
local function me(g,b)if g=='age'then return E.age()elseif g=='regard'then return aV.regard()elseif g=='class'then return aV.class(b)elseif g=='fame'then return b.fame and b.fame[b.town]or 0
elseif g=='edu'then return b.edu or 0 elseif g=='tier'then return b.job and b.job.tier or 0
elseif g=='cash'then aV.class(b);return h3.w
elseif g:sub(1,6)=='trail.'then return aV.trail(g:sub(7))elseif g:sub(1,2)=='n.'then return a.Check.n(g:sub(3))elseif g:sub(1,3)=='sk.'then return a.Check.sk(g:sub(4))elseif g:sub(1,4)=='rep.'then return a.Rep and a.Rep.get(g:sub(5))or 0
elseif g=='yrs'then return b.arr and b.arr[1]==b.town and(a.st.day-b.arr[2])//336 or 0
elseif g=='skill'then return b.skill or 0
elseif g=='kids'then return a.st.fam and a.st.fam.kids and#a.st.fam.kids or 0
elseif g:match('^s%d$')then return b.stats[tonumber(g:sub(2))]or 0 end
return 0
end
local function IT(l,b,c)local g,cE,k=l:match('^([%w%.]+)([<>=]+)(%-?%d+)$')if g then
local w,A=me(g,b),tonumber(k)if cE=='>='then return w>=A elseif cE=='<='then return w<=A elseif cE=='>'then return w>A elseif cE=='<'then return w<A end
return w==A
end
if l:sub(1,1)=='!'then return not c[l:sub(2)]end
return c[l]and true or false
end
function aV.match(gH)if not gH or gH==''then return true end
local b=a.st.hero
local c=aV.tags(b)for l in gH:gmatch('%S+')do if not IT(l,b,c)then return false end end
return true
end
function aV.weight(gH)if not gH or gH==''then return 100 end
local r=100
for a3 in gH:gmatch('%S+')do
local bl,d4=a3:match('^(.-):(%d+)$')if bl and aV.match((bl:gsub('&',' ')))then r=r*tonumber(d4)//100 end
end
return r
end
local wF=a.data(1,0,88,"|b_dog:01|b_gas:02|b_river:03|b_mush:04|b_roof:05|b_bone:06|house_mice:07|house_wall:08|house_leak:08|house_guests:09|house_lodger:0A|house_orchard:0B|req_1:0C|req_2:0D|req_3:0E|req_4:0F|req_5:0G|req_6:0H|pal_fish:0I|pal_drink:0J|pal_blood:0K|pal_alibi:0L|pal_money:0M|pal_wed:0N|pal_bet:0O|pal_word:0P|pal_home:0Q|wk_e1:0R|wk_e2:0S|wk_e3:0T|wk_e4:0U|wk_e5:0V|wk_e6:0W|wk_e7:0X|wk_e8:0Y|wk_e9:0Z|wk_j1:0a|wk_j2:0b|wk_j3:0c|wk_j4:0d|clash_3:0e|clash_4:0f|clash_5:0g|clash_6:0h|clash_7:0A|clash_8:0i|en_10:0j|en_11:0k|en_12:0l|en_13:0m|en_14:0A|en_15:0n|en_16:0o|en_17:0p|en_18:0q|en_19:0r|en_20:0s|en_21:0t|s_blind:0u|s_lame:0v|s_deaf:0w|s_rich:0x|s_ball:0y|s_bread:0z|s_shoes:0+|s_papers:0-|s_record:10|s_trusted:11|s_fence:12|s_seat:13|s_vet:14|s_scar:15|s_famous:16|s_notor:17|s_letters:18|s_lecture:19|s_woman:1A|s_young:1B|s_kids:1C|s_spouse:1D|s_owed:1E|s_night:1F|d_wallet:1G|d_old:1H|d_class:1I|q_debtor:1J|fk_fire:1K|fk_sign:1L|fk_med:1M|fk_card:1N|fk_door:1O")aV.AFF=wF
aV.choose=zCc(5169);
aV.need=zCc(3376);
aV.deed=zCc(4868);
local w8={health={'03r','03r'},energy={'03s','03s'},food={'03t','03t'},mood={'03u','03u'},fame={'03v','03v'},skill={'03w','03w'},stock={'03x','03x'},trust={'03y','03y'},
cond={'03z','03z'},clean={'03+','03+'},rec={'03-','03-'}}local function oC(k)return(k>0 and' +'or' ')..k end
aV.apply=zCc(2309);
aV.words=zCc(3602);

Sim.coldEnv[2312]=function()return E,M,N,X,a,aV,d,oC,w8,y end
Sim.coldEnv[3336]=function()return a,aV,ah,d end
Sim.coldEnv[3592]=function()return a end
Sim.coldEnv[3848]=function()return ex,h3 end
Sim.coldEnv[4872]=function()return N,X,a,aV,qN end
Sim.coldEnv[5128]=function()return a,aV,wF end
Sim.coldEnv[5640]=function()return E,X,a,aV,d,td end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,aV=a.L,a.Hero,a.Self
local X,M,N=a.clamp,math.min,math.max
local bs={}a.Check=bs
bs.cnt=zCc(4869);
function bs.n(g)local o=a.st.hero.cnt;return o and o[g]or 0 end
bs.SK={{'talk',{'042','042'},'market shop store bank offices townhall'},{'trade',{'043','043'},'market shop store inn'},{'lead',{'044','044'},''},{'med',{'045','045'},'clinic hospital pharmacy'},
{'surv',{'046','046'},'farm fishery sawmill'},{'fight',{'047','047'},'police'},{'shoot',{'048','048'},'police'},{'sneak',{'049','049'},''},{'probe',{'04A','04A'},'police court paper'},
{'speech',{'04B','04B'},'theatre club paper court school'},{'money',{'04C','04C'},'bank offices'},{'manage',{'04D','04D'},''},{'build',{'04E','04E'},'workshop sawmill'},{'cook',{'04F','04F'},'tavern cafe restaurant inn'},
{'drive',{'04G','04G'},'depot station port'},{'teach',{'04H','04H'},'school college university library'},{'mind',{'04I','04I'},'hospital church'},{'law',{'04J','04J'},'court townhall police'},{'eng',{'04K','04K'},'factory plant mine workshop fire'},
}bs.SKBY={}for j,l in ipairs(bs.SK)do bs.SKBY[l[1]]=j end
function bs.sk(z)local c=a.st.hero.sk;return c and c[z]or 0 end
bs.cap=zCc(4870);
bs.learn=zCc(4871);
local Dk={{'04L','04L'},{'04M','04M'},{'012','012'},{'04N','04N'},{'04O','04O'},{'04P','04P'}}bs.level=zCc(5176);
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead or q.day%28>=7 then return end
local C=b.job
local c=C and q.towns[C.town]local g=c and a.Town.at(c,C.plot)if g then
for B,l in ipairs(bs.SK)do if(' '..l[3]..' '):find(' '..g.id..' ',1,true)then bs.learn(l[1],2)end end
if C.tier>=3 then bs.learn('lead',2);bs.learn('manage',2)end
end
if not b.home then bs.learn('surv',2);bs.cnt('street')end
if b.car or b.cars then bs.learn('drive',1)end
end)bs.SEC={{'04Q','04Q'},{'04R','04R'},{'04S','04S'},{'04T','04T'},
{'04U','04U'},{'04V','04V'},{'04W','04W'},}bs.q=zCc(4669);
bs.qName=zCc(4872);
local gv={tired={'04X','04X'},hurt={'04Y','04Y'},ill={'024','024'},low={'04Z','04Z'},
skill={'03w','03w'},trade={'04a','04a'},years={'04b','04b'},hard={'04c','04c'},easy={'04d','04d'},body={'04e','04e'},feat={'04f','04f'},them={'04g','04g'},friend={'04h','04h'}}
bs.PART=gv
bs.odds=zCc(4873);
bs.word=zCc(4874);
local Gg=zCc(4875);
bs.roll=zCc(4876);
local DF={[2]={'04r','04r'},[1]={'04s','04s'},[0]={'04t','04t'},[-1]={'04u','04u'},[-2]={'04v','04v'}}
bs.say=zCc(4877);

Sim.coldEnv[4617]=function()return E,X,a,aV,bs end
Sim.coldEnv[4873]=function()return DF,E,Gg,M,N,X,a,aV,bs,d,gv end
Sim.coldEnv[5129]=function()return Dk,a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aV,bs=a.L,a.Self,a.Check
local j1={}a.Perks=j1
j1.LIST=a.data(89,36,36,nil)j1.has=zCc(4670);
j1.bonus=zCc(4878);
function j1.week()local q=a.st
local b=q.hero
if not b or b.dead then return end
b.perks=b.perks or{}if aV.is('married')then bs.cnt('famweeks')end
for j=1,j1.LIST.n do
local u=j1.LIST:get(j)local cL,zA=b.perks[u[1]],aV.match(u[5])
if not cL and zA then
b.perks[u[1]]=q.day
aV.touch()if a.Press then a.Press.note('life',u[7]and{'06f','06f'}or{'06g','06g'},0,u[2],u[4])end
elseif cL and u[7]and not zA then
b.perks[u[1]]=nil
aV.touch()if a.Press then a.Press.note('life',{'06h','06h'},0,u[2])end
end
end
end
a.on('week',j1.week)local H1=bs.roll
bs.roll=zCc(4879);
local b4
a.on('week',function()local b=a.st.hero
if not b or b.dead then return end
local gN=aV.class(b)
if b4 and b4>=3 and gN==1 then bs.cnt('ruin');bs.cnt('crisis')end
if(b.health or 100)<25 and a.st.day-(b.crisisDay or-999)>336 then b.crisisDay=a.st.day;bs.cnt('crisis')end
b4=gN
end)a.on('begin',function()b4=nil end);a.on('clear',function()b4=nil end)
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead or q.day%28>=7 then return end
local Bn=b.cnt and b.cnt.sh0
if Bn and b.job then
local k=(b.shifts or 0)-Bn
if k>=22 then aV.mark('diligent')elseif k<8 then aV.mark('lazy')end
end
b.cnt=b.cnt or{}b.cnt.sh0=b.shifts or 0
end)
Sim.coldEnv[4618]=function()return a end
Sim.coldEnv[4874]=function()return H1,a,j1 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aV,y=a.L,a.Self,a.Town
local X=a.clamp
local ea={}a.Rep=ea
ea.G={'workers','biz','police','crime','gov','intel','army','med','church','press'}ea.NAME={workers={'06i','06i'},biz={'06j','06j'},police={'06k','06k'},crime={'06l','06l'},
gov={'06m','06m'},intel={'06n','06n'},army={'06o','06o'},med={'06p','06p'},church={'06q','06q'},press={'06r','06r'}}ea.GIVES={workers={'06s','06s'},biz={'06t','06t'},
police={'06u','06u'},crime={'06v','06v'},gov={'06w','06w'},intel={'06x','06x'},
army={'06y','06y'},med={'06z','06z'},church={'06+','06+'},press={'06-','06-'}}local jZ={farm='workers',fishery='workers',sawmill='workers',mine='workers',workshop='workers',factory='workers',plant='workers',
station='workers',depot='workers',port='workers',fire='workers',bath='workers',park='workers',stadium='workers',market='biz',shop='biz',store='biz',tavern='biz',cafe='biz',restaurant='biz',inn='biz',bank='biz',offices='biz',police='police',court='gov',townhall='gov',post='gov',school='intel',college='intel',university='intel',library='intel',
theatre='intel',cinema='intel',club='intel',clinic='med',hospital='med',pharmacy='med',church='church',paper='press'}function ea.of(Gj)return jZ[Gj]end
ea.at=zCc(4104);
function ea.get(t)local n=a.st.hero.rep;return n and n[t]or 0 end
ea.add=zCc(2310);
local CX={honest={'police',1,'crime',-1},crook={'police',-2,'crime',2,'biz',-1},kind={'church',2,'workers',1},cruel={'workers',-2,'church',-2,'crime',1},brave={'army',1,'workers',1},coward={'army',-2},
generous={'church',2,'workers',1},greedy={'workers',-1,'church',-1,'biz',1},diligent={'biz',1,'workers',1},lazy={'biz',-1},loyal={'workers',1},faithless={'workers',-2,'biz',-1},modest={'church',1},vain={'intel',-1}}local GL=aV.mark
aV.mark=zCc(4880);
a.on('week',zCc(2311))ea.word=zCc(4656);
ea.hire=zCc(5667);

Sim.coldEnv[2315]=function()return X,a,aV,ea end
Sim.coldEnv[4107]=function()return jZ,y end
Sim.coldEnv[4619]=function()return d end
Sim.coldEnv[4875]=function()return CX,GL,ea end
Sim.coldEnv[5643]=function()return a,ea end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E=a.L,a.K,a.W,a.Town,a.Hero
local V={list={},by={}}a.A=V
local ub={__index={mins=0,cost=0,tire=0,from=0,to=a.DAY+1}}local function aI(z,eL,ab,c)if V.by[z]then error('duplicate id '..z)end
c.id,c.cat,c.name=z,eL,ab
setmetatable(c,ub)V.list[#V.list+1]=c
V.by[z]=c
return c
end
V.register=aI
V.CATS={{'food',{'077','077'}},{'rest',{'078','078'}},{'care',{'079','079'}},{'study',{'07A','07A'}},{'deal',{'07B','07B'}}}function V.place(i,j)
local c=E.town()if not i.tag then return 0 end
if j then
if not y.isOpen(c,j)then return end
for c1 in(y.at(c,j).tags or''):gmatch('%S+')do if c1==i.tag then return j end end
return
end
return y.find(c,i.tag)[1]end
a.medCost=zCc(3589);
local function lO(i,c,j)local o=type(i.cost)=='function'and i.cost(c,j)or i.cost
if not o or o<=0 then return o end
o=a.px(o)if i.cat=='care'and i.id~='cure'then return a.medCost(o)end
return o
end
V.costOf=lO
function V.start(i)local A=a.st.min;return A<i.from and i.from or A end
function V.can(i,j,h)local q,b,c=a.st,a.st.hero,E.town()if b.dead then return d(-460),'other'end
local bt=V.place(i,j)if not bt then return d(-461),'place'end
if i.home and not(b.home and b.home.town==c.id and y.isOpen(c,b.home.plot))then return d(-462),'place'end
if i.job and not(b.job and b.job.town==c.id and y.isOpen(c,b.job.plot))then return d(-463),'place'end
if i.week and a.weekday()==7 then return d(-464),'hours'end
local fi=V.start(i)if fi>=i.to and i.late then return a.T(i.late),'hours'end
if fi>=i.to then return a.F(d(-465),a.clock(i.to)),'hours'end
if fi+i.mins>a.DAY then return d(-466),'time'end
local ap=lO(i,c,bt)if b.cash<ap then return a.F(d(-256),a.money(ap)),'cash'end
if b.energy<E.tire(i.tire,i.id=='shift'and b.job and b.job.tier==1)then return d(-467),'tired'end
if i.once and b.did[i.id..(i.tag and bt or'')]==q.day then return d(-468),'other'end
if i.need and a.Self then
local an=a.Self.need(i.need)if an then return an,'other'end
end
if i.test then
local an=i.test(b,c,bt,h)if an then return an,'other'end
end
end
function V.run(i,j,h)local an,Q=V.can(i,j,h)if an then return false,an,Q end
local q,b,c=a.st,a.st.hero,E.town()local bt=V.place(i,j)local ap=lO(i,c,bt)q.min=V.start(i)+i.mins
if ap>0 then
local g=bt>0 and y.at(c,bt)a.pay('hero',{c.id,g and g.pub and'gov'or'biz'},ap,i.id)
end
if i.tire>0 then b.energy=b.energy-E.tire(i.tire,i.id=='shift'and b.job and b.job.tier==1)end
if i.fx then a.Self.apply(i.fx,{floor=0})end
if i.once then b.did[i.id..(i.tag and bt or'')]=q.day end
local av=i.run and i.run(b,c,bt,h)or i.done and a.T(i.done)or a.T(i.name)
if a.People and not b.dead and(i.meet or i.id=='shift')and bt then
local aA=a.People.chance(c,i.job and b.job and b.job.plot or bt,i.meet and 30 or 8)if aA then av=av..' '..a.F(d(-469),a.People.name(aA))end
end
a.note(av)
return true,av
end
local C8={market=55,shop=70,store=85}aI('buy_food','food',{'07M','07M'},{tag='food',mins=30,to=720,cost=function(c,j)local g=j and j>0 and y.at(c,j);return g and C8[g.id]or 70 end,test=function(b)if b.stock>14 then return d(-471)end end,
run=function(b)b.stock=b.stock+14;return d(-472)end})aI('meal','food',{'07P','07P'},{tag='meal',mins=40,cost=18,from=120,fx={food=45,mood=3},done={'07Q','07Q'}})
aI('dine','food',{'07R','07R'},{tag='dine',mins=90,cost=60,from=360,fx={food=60,mood=10},need={rule='!dirty',regard=-2,why={'07S','07S'}},
done={'07T','07T'}})aI('coffee','food',{'07U','07U'},{tag='coffee',mins=30,cost=8,from=60,fx={energy=8,mood=4},done={'07V','07V'}})aI('snack','food',{'07W','07W'},{mins=15,
test=zCc(3377),run=zCc(3381)})aI('drink','rest',{'07a','07a'},{tag='drink',mins=90,cost=15,from=600,fx={mood=12,energy=-5},
done={'07b','07b'},meet=true})aI('movie','rest',{'07c','07c'},{tag='movie',mins=120,cost=10,from=600,fx={mood=14},done={'07d','07d'}})
aI('show','rest',{'07e','07e'},{tag='show',mins=180,cost=40,from=720,fx={mood=22},done={'07f','07f'}})aI('dance','rest',{'07g','07g'},{tag='dance',mins=150,cost=6,tire=10,from=720,fx={mood=12},
done={'07h','07h'},meet=true})aI('read','rest',{'07i','07i'},{tag='read',mins=90,week=true,to=780,fx={mood=5},run=zCc(5894)})
aI('sport','rest',{'07k','07k'},{tag='sport',mins=120,cost=4,tire=15,fx={mood=8,health=1},done={'07l','07l'}})aI('walk','rest',{'07m','07m'},{tag='walk',mins=60,fx={mood=6},done={'07n','07n'}})
aI('pray','rest',{'07o','07o'},{tag='pray',mins=60,to=720,fx={mood=6},done={'07p','07p'},meet=true})aI('stroll','rest',{'07q','07q'},{mins=60,fx={mood=3},once=true,done={'07r','07r'}})
aI('wash','rest',{'07s','07s'},{tag='wash',mins=60,cost=6,from=120,fx={mood=3},run=function(b)b.clean=100;return d(-503)end})aI('doctor','care',{'07u','07u'},{tag='heal1',mins=60,cost=40,week=true,to=720,
test=zCc(3590),
run=zCc(5895)})aI('ward','care',{'07z','07z'},{tag='heal2',cost=300,week=true,to=720,test=zCc(3591),
run=zCc(5896)})local GS=zCc(5378);
aI('medicine','care',{'083','083'},{tag='medicine',mins=20,cost=25,to=720,
test=GS,run=function(b)E.medicate(b,3)return d(-516)end})for cv=1,3 do
aI('study'..cv,'study',({{'085','085'},{'086','086'},{'087','087'}})[cv],
{tag='study'..cv,once=true})end
aI('put','deal',{'088','088'},{tag='bank',mins=20,week=true,to=660,test=zCc(3330),
run=zCc(5897)})aI('take','deal',{'08B','08B'},{tag='bank',mins=20,week=true,to=660,
test=zCc(5898),run=zCc(5899)})
aI('paper','deal',{'08E','08E'},{tag='ads',mins=20,cost=2,once=true,run=zCc(5900)})
aI('clothes','deal',{'08G','08G'},{tag='goods',mins=40,cost=250,to=720,test=zCc(5379),run=function(b)b.dress=100;return d(-530)end})
aI('letter','deal',{'08J','08J'},{tag='mail',mins=30,cost=3,week=true,to=660,test=zCc(5901),run=zCc(5902)})
aI('shift','work',{'08P','08P'},{job=true,mins=480,tire=45,to=181,once=true,late={'08Q','08Q'},test=zCc(5903),run=zCc(5904)})V.ODD=45
local o0=a.data(125,16,16,nil)local xj={'305 farm 9999','404 port 9999','304 market 9999','508 fishery 9999','607 farm 9999','608 market 9999','609 any 9999','810 farm 9999','810 market 9999','911 farm 9999','1202 port 1935','1102 station 1955','1203 fishery 9999','1103 market 9999','1202 station 9999','0 any 9999'}
V.season=zCc(3887);
aI('odd','work',{'091','091'},{tag='odd',mins=240,tire=30,to=540,once=true,test=zCc(3888),run=zCc(5905)})local pB=zCc(5906);
local eW=zCc(5907);
local function l_(z,ab,c)c.rich,c.cat=true,'rest';return aI(z,'rest',ab,c)end
l_('opera',{'097','097'},{tag='show',y0=1860,mins=200,cost=1800,from=720,fx={mood=20},meet=true,
run=zCc(5908)})
l_('races',{'09A','09A'},{tag='sport',y0=1870,mins=240,cost=1600,from=600,fx={mood=10},meet=true,run=zCc(5909)})l_('waters',{'09D','09D'},{tag='wash',y0=1850,mins=300,cost=1200,fx={mood=15,health=4,energy=30},
done={'09E','09E'}})l_('portrait',{'09F','09F'},{mins=180,cost=12000,from=480,to=960,
test=zCc(5910),run=zCc(5911)})
l_('balloon',{'09I','09I'},{tag='walk',y0=1880,y1=1940,mins=180,cost=6000,from=480,to=900,run=zCc(5912)})l_('ball',{'09L','09L'},{home=true,mins=300,cost=20000,from=600,
test=zCc(5913),run=zCc(5914)})l_('fountain',{'09P','09P'},{tag='walk',mins=120,cost=480000,from=480,to=900,test=zCc(5915),
run=zCc(5916)})l_('steamer',{'09T','09T'},{tag='sea',y0=1850,mins=360,cost=3600,from=480,to=600,fx={mood=30,health=3,energy=20},meet=true,run=function()eW();return d(-606)end})
aI('dacha','rest',{'09V','09V'},{tag='train',rich=true,y0=1860,mins=60,cost=3000,to=960,test=zCc(5917),
run=function(b)b.dacha=a.year();return d(-610)end})V.shown=zCc(3378);
aI('apply','work',{'09Z','09Z'},{mins=60,week=true,to=660,test=zCc(5649),run=zCc(5668)})aI('raise','work',{'09h','09h'},{job=true,mins=30,week=true,to=660,test=zCc(5918),run=zCc(5919)})aI('quit','work',{'09m','09m'},{job=true,sure=true,
run=zCc(5920)})V.flatPrice=zCc(4105);
V.flatFee=zCc(5921);
V.sellFlat=zCc(5922);
aI('rent','home',{'09o','09o'},{mins=60,cost=function(c,j)return 0 end,test=zCc(4097),
run=zCc(5923)})aI('buy_home','home',{'09u','09u'},{mins=120,week=true,to=660,test=zCc(5380),run=zCc(5924)})aI('sell_home','home',{'09+','09+'},{home=true,sure=true,mins=120,week=true,to=660,test=zCc(5925),run=zCc(5926)})aI('leave_home','home',{'0A1','0A1'},{sure=true,
test=zCc(4098),run=function(b)b.home=nil;return d(-644)end})
V.ownHome=zCc(4099);
aI('build_home','home',{'0A5','0A5'},{tag='office',test=function()return d(-646)end,run=function()return''end})
aI('buy','own',{'0A7','0A7'},{mins=120,week=true,to=660,test=zCc(5381),run=zCc(5927)})aI('sell','own',{'0AF','0AF'},{sure=true,mins=120,week=true,to=660,
test=zCc(5928),run=zCc(5929)})aI('move_in','home',{'0AJ','0AJ'},{mins=60,
test=zCc(5930),run=zCc(5931)})aI('sleep_home','sleep',{'0AN','0AN'},{home=true,run=function()E.night('home');return d(-664)end})
aI('sleep_inn','sleep',{'0AP','0AP'},{tag='bed',cost=20,run=function()E.night('inn');return d(-666)end})
aI('sleep_out','sleep',{'0AR','0AR'},{run=function()E.night('street');return d(-668)end})aI('go','road',{'0AT','0AT'},{
test=zCc(5932),run=zCc(5933)})
Sim.coldEnv[3340]=function()return E,a,d,lO end
Sim.coldEnv[3596]=function()return E,a,d end
Sim.coldEnv[3852]=function()return V,a,d,o0,xj,y end
Sim.coldEnv[4108]=function()return a,d,y end
Sim.coldEnv[5388]=function()return a,d,y end
Sim.coldEnv[5644]=function()return E,a,ag,d,y end
Sim.coldEnv[5900]=function()return E,J,V,a,ag,d,eW,pB,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V=a.L,a.K,a.W,a.Town,a.Hero,a.A
local aa={}a.People=aa
local tm={{'0AZ','0AZ'},{'0Aa','0Aa'},{'0Ab','0Ab'},{'0Ac','0Ac'},{'0Ad','0Ad'},{'0Ae','0Ae'},{'0Af','0Af'},{'0Ag','0Ag'},{'0Ah','0Ah'},{'0Ai','0Ai'},{'0Aj','0Aj'},{'0Ak','0Ak'}}
local tA={{'0Al','0Al'},{'0Am','0Am'},{'0An','0An'},{'0Ao','0Ao'},{'0Ap','0Ap'},{'0Aq','0Aq'},{'0Ar','0Ar'},{'0As','0As'},{'0At','0At'},{'0Au','0Au'},{'0Av','0Av'},{'0Aw','0Aw'}}local oW={{'0Ax','0Ax'},{'0Ay','0Ay'},{'0Az','0Az'},{'0A+','0A+'},{'0A-','0A-'},{'0B0','0B0'},
{'0B1','0B1'},{'0B2','0B2'},{'0B3','0B3'},{'0B4','0B4'},{'0B5','0B5'},{'0B6','0B6'},{'0B7','0B7'},{'0B8','0B8'},{'0B9','0B9'},{'0BA','0BA'}}function aa.name(f)if f.name then return a.T(f.name)end return a.T((f.f and tA or tm)[f.n])..' '..a.T(oW[f.s])end
aa.full=zCc(2312);
function aa.pairs(f)if f.name then return f.name,{'',''}end return(f.f and tA or tm)[f.n],oW[f.s]end
function aa.MAX()return 12 end
local o_={['Отец']='Отца',['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла'}aa.cases=zCc(4881);
local jN=zCc(3869);
aa.settle=zCc(5934);
aa.add=zCc(4106);
aa.chance=zCc(4107);
aa.about=zCc(5935);
aa.family=zCc(3870);
local Hn=zCc(5936);
aa.withSister=zCc(5937);
aa.closed=zCc(2313);
function aa.day()local q=a.st
if q.day%28~=0 then return end
for B,f in ipairs(q.hero.pp)do
if f.rel>10 and(f.last or f.met)<q.day-28 then f.rel=f.rel-2 end
if f.lent>0 and q.day-f.lentDay>56 then f.rel=a.clamp(f.rel-6,0,100)end
end
end
aa.year=zCc(5938);
local bj=zCc(4100);
V.CATS[#V.CATS+1]=nil
local aI=function(z,ab,c)c.id,c.cat,c.name=z,'people',ab
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,c.from or 0,c.to or a.DAY+1
V.list[#V.list+1]=c;V.by[z]=c
end
local sV=zCc(4108);
aI('talk',{'0BP','0BP'},{mins=45,fx={mood=4},
test=zCc(5939),run=zCc(5940)})
aI('treat',{'0BS','0BS'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=zCc(5382),run=zCc(5941)})aI('stay',{'0BU','0BU'},{
test=zCc(4101),run=zCc(4109)})aI('tip',{'0BY','0BY'},{mins=20,test=zCc(5942),run=zCc(5943)})aI('borrow',{'0Bc','0Bc'},{mins=20,test=zCc(5944),run=zCc(5945)})aI('repay',{'0Bh','0Bh'},{mins=20,test=zCc(5946),run=zCc(5947)})
Sim.coldEnv[2317]=function()return a,aa,jN,oW,tA,tm end
Sim.coldEnv[3853]=function()return a,jN,oW,y end
Sim.coldEnv[4109]=function()return E,a,aa,bj,d,jN,oW,sV,y end
Sim.coldEnv[4877]=function()return a,o_ end
Sim.coldEnv[5389]=function()return a,bj,d end
Sim.coldEnv[5901]=function()return E,Hn,a,aa,bj,d,jN,sV,y end
end
do
local a=Sim
local d,V,E,y=a.L,a.A,a.Hero,a.Town
local ak={}a.Day=ak
local function gJ(z,j,h)return(V.run(V.by[z],j,h))end
function ak.one()local q,b=a.st,a.st.hero
local c=E.town()if b.job and b.job.town==c.id and not b.ill and a.weekday()<=6 then gJ('shift')end
if b.dead then return end
if b.stock<3 then gJ('buy_food',a.Plan and a.Plan.market(c))end
if b.food<40 and b.stock==0 then if not gJ('meal')then gJ('snack')end end
if b.clean<30 then gJ('wash')end
if b.dead then return end
if a.Plan and not b.ill then a.Plan.evening(b,c)end
if b.dead then return end
if not gJ('sleep_home')then
local bR=false
for B,f in ipairs(b.pp)do if not bR and gJ('stay',nil,f)then bR=true end end
if not bR and not gJ('sleep_inn')then gJ('sleep_out')end
end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local a7,M,N,X=math.floor,math.min,math.max,a.clamp
local function aW(w)return math.floor(w+0.5)end
local d=a.L
local function fg(l,g,k)return a.hash(l,g)%k+1 end
local dm=12345 zZz.dm0=dm;
local aU={oy=0,pause=function()end}aU.rollHero=zCc(3609);
function aU.cut(h,m,r,b)aU.g:rect(aW(h),aW(m),aW(r),aW(b),{fill=true,color=0})end
local dL={}a.Face=dL
dL.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},
{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local gt,P=1,nil
local bv=true zZz.bv1=bv;
local ln,k0=math.sin,math.cos
local function bJ(f,cw)
local k,F=#f/2,{}local function Z(j)if cw then j=N(1,M(k,j))else j=(j-1)%k+1 end;return f[j*2-1],f[j*2]end
local g=k>18 and 2 or k>12 and 3 or 4
for j=1,cw and k-1 or k do
local ce,cf=Z(j-1);local bb,a_=Z(j);local bo,bC=Z(j+1);local bY,b5=Z(j+2)for p=0,g-1 do
local c=p/g;local oG,BW=c*c,c*c*c
F[#F+1]=0.5*(2*bb+(bo-ce)*c+(2*ce-5*bb+4*bo-bY)*oG+(3*bb-ce-3*bo+bY)*BW)F[#F+1]=0.5*(2*a_+(bC-cf)*c+(2*cf-5*a_+4*bC-b5)*oG+(3*a_-cf-3*bC+b5)*BW)end
end
if cw then F[#F+1],F[#F+2]=f[k*2-1],f[k*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cR(c)if#c>=4 then P[#P+1]=c end end
local function b_(p,eY)for g=0,eY or 1 do
local c={}for j=1,M(#p,120),2 do c[j]=aW(p[j]*gt)+(g==1 and 1 or g==3 and-1 or 0);c[j+1]=aW(p[j+1]*gt)+(g==2 and 1 or 0)end
cR(c)end
end
local function em(L,eY)for B,f in ipairs(L)do b_(f,eY)end end
local function bP(p,d1,hH,hx)local rb,gd=k0(hx or 0),ln(hx or 0)local f,bd,az={},1e9,-1e9
for j=1,#p,2 do local h,m=p[j]*gt,p[j+1]*gt;f[j],f[j+1]=h*rb+m*gd,m*rb-h*gd;bd,az=M(bd,f[j+1]),N(az,f[j+1])end
local cw={}local function F(o)if#o.p>(zZz.bv1 and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cR(o.p)end end
local function ad(o,h,m)if hx then h,m=aW(h*rb-m*gd),aW(h*gd+m*rb)end;o.p[#o.p+1]=h;o.p[#o.p+1]=m end
for m=a7(bd),a7(az),d1 do
local w,ix=m+0.5,{}for j=1,#f-3,2 do local e,v=f[j+1],f[j+3];if(e<=w)~=(v<=w)then ix[#ix+1]=f[j]+(w-e)/(v-e)*(f[j+2]-f[j])end end
table.sort(ix)local qj={}for j=1,#ix-1,2 do
local i,e=aW(ix[j]),aW(ix[j+1])-1
if hH then
local b={}for B,o in ipairs(hH)do for u=1,#o-3,2 do local A,k=o[u+1]*gt,o[u+3]*gt;if(A<=w)~=(k<=w)then b[#b+1]=aW((o[u]+(w/gt-o[u+1])/(o[u+3]-o[u+1])*(o[u+2]-o[u]))*gt)end end end
table.sort(b)for B,h in ipairs(b)do if h>i and h<e then qj[#qj+1]={i,h-1};i=h+1 end end
end
if e>=i then qj[#qj+1]={i,e}end
end
local bD={}for B,l in ipairs(qj)do
local o
for g,D in ipairs(cw)do if D.a<=l[2]and D.b>=l[1]then o=table.remove(cw,g);break end end
if o and#o.p>108 then local k=#o.p;local c={p={o.p[k-1],o.p[k]},a=o.a,b=o.b,x=o.x};F(o);o=c end
if not o then o={p={},x=l[1]};ad(o,l[1],m)else
local c=X(o.x,N(o.a,l[1]),M(o.b,l[2]))if d1==1 then if c~=o.x then ad(o,c,m-1)end;ad(o,c,m);o.x=c end
end
local u,x=l[1],l[2];if(o.x-u)>(x-o.x)then u,x=x,u end
if d1>1 or u~=o.x then ad(o,u,m)end;ad(o,x,m)o.a,o.b,o.x=l[1],l[2],x;bD[#bD+1]=o
end
for B,D in ipairs(cw)do F(D)end
cw=bD
end
for B,D in ipairs(cw)do F(D)end
end
local function ef(p,hH)bP(p,1,hH)end
local function kh(p,hx,d1)if zZz.bv1 then bP(p,d1 or 3,nil,hx or 0.8)end end
local function fF(p,aQ)local bd,az=1e9,-1e9
for j=2,#p,2 do bd,az=M(bd,p[j]),N(az,p[j])end
bd=N(bd,aQ or bd)for m=a7(bd*gt),a7(az*gt),3 do
local w,ix=(m+1.5)/gt,{}for j=1,#p-3,2 do local i,e,o,v=p[j],p[j+1],p[j+2],p[j+3];if(e<=w)~=(v<=w)then ix[#ix+1]=i+(w-e)/(v-e)*(o-i)end end
table.sort(ix)for j=1,#ix-1,2 do local i,e=aW(ix[j]*gt),aW(ix[j+1]*gt);if e>i then P[#P+1]={i,m,e-i,w=3}end end
end
end
local function ds(h,m,r,b)P[#P+1]={aW(h*gt),aW(m*gt),N(1,aW(r*gt)),w=N(1,aW(b*gt))}end
local function GV(b)local F,k={},#b;for j=1,k,2 do F[#F+1]=50+b[j];F[#F+1]=b[j+1]end;for j=k-1,1,-2 do if b[j]>0 then F[#F+1]=50-b[j];F[#F+1]=b[j+1]end end;return F end
local cq=zCc(3649);
local function iI(h,m,n,k,oy)local f={};k=k or 12;for g=0,k do local i=g/k*6.2832;f[#f+1]=h+k0(i)*n;f[#f+1]=m+ln(i)*(oy or n)end;return f end
local function jp(h,m,n)ef(iI(h,m,n,8))end
local DP=a.data(141,8,8,nil)local Dz={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local w_=a.data(149,16,16,nil)function dL.parse(l)local c={}for k in tostring(l or''):gmatch('%d+')do c[#c+1]=tonumber(k)end
for g,f in ipairs(dL.PARTS)do c[g]=N(1,M(f[2],c[g]or 1))end
return c
end
local wT={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local tf={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}dL.random=zCc(3910);
local bi=zCc(5948);
local DD={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local j8=zCc(3140);
local ex,gc={},{}function dL.draw(t,h,m,jK,kp,a5,dw)aU.g=t
aU.pause(3)a5=a5 or 30
local lJ=a5<15 and 10 or a5>=66 and 66 or a5>=60 and 60 or a5>=58 and 58 or a5>=52 and 52 or a5>=50 and 50 or a5>=40 and 40 or 30
local K=jK..':'..tostring(kp)..':'..lJ..':'..(dw or 0)
local L=ex[K]if not L then
gt,P,zZz.bv1=jK,{},jK>=0.7 and not dL.coarse
j8(dL.parse(kp),lJ,dw)aU.pause(3)L={}for g,f in ipairs(P)do
if g%60==0 then aU.pause(1)end
local e={f.w or 0}for j=1,#f do e[j+1]=X(f[j]+40,0,255)end
L[g]=string.pack('>s2',string.char(table.unpack(e)))
end
P=nil
L=table.concat(L)ex[K]=L;gc[#gc+1]=K
if#gc>4 then ex[table.remove(gc,1)]=nil end
end
h,m=aW(h),aW(m)local Z=1
while Z<=#L do
local k=string.unpack('>I2',L,Z)local fi=Z+2
Z=fi+k
local r=L:byte(fi)if r>0 then local i,e,o=L:byte(fi+1,fi+3);aU.cut(h+i-40,m+e-40,o-40,r)
else
local c,D={L:byte(fi+1,Z-1)},m+aU.oy-40
for j=1,#c,2 do c[j],c[j+1]=c[j]+h-40,c[j+1]+D end
aU.g:polyline(c)end
end
end
function dL.forget()ex,gc={},{}end
dL.hash=bi
dL.dice=aU.rollHero
function dL.seed(k)zZz.dm0=k%2147483647+1 end
dL.hero=zCc(3141);
dL.who=zCc(4659);

Sim.coldEnv[3087]=function()return DD,DP,Dz,GV,M,a,bJ,bP,b_,cq,dL,ds,ef,em,fF,iI,jp,k0,kh,ln,w_,zZz end
Sim.coldEnv[3599]=function()return zZz end
Sim.coldEnv[3855]=function()return aU,fg,tf,wT end
Sim.coldEnv[4623]=function()return dL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local J,aX,ch,j2,qH=480,800,16,86,706
local nn=700
local uD={}local function rB(k)local x=uD[k]if not x then
local ah=ctx and ctx.fonts
local W,w=pcall(function()return(a.timed('font',a.Fit.font,ah,k))end)
x=W and w or ah and ah.small
uD[k]=x
end
return x
end
s.font=rB
local mn={14,16,17,18,20,22,24}function s.fontAhead(cw)for B,k in ipairs(mn)do if not uD[k]then if cw then rB(k)end return true end end
return false
end
local function eo(l,k)local x=rB(k);return x and x.measure and a.Fit.back(x:measure(l))or#l*k//2 end
s.width=eo
local t zZz.t0=t;
local function av(h,m,l,k)zZz.t0:text(h,m,l,{font=rB(k)})end
s.text=av
local function ck(h,m,r,b)zZz.t0:rect(h,m,r,b,{fill=true})end
s.fill=ck
function s.round(h,m,r,b,n,qx)zZz.t0:rect(h,m,r+1,b+1,{radius=math.min(n or 8,b//2),line_width=qx or 1})
end
local function jt(h,m,r,b,n)n=n or 8
zZz.t0:polyline({h+n-2,m+b+1,h+r-n+2,m+b+1,h+r-n,m+b+2,h+n,m+b+2})end
function s.paper(h,m,r,b)zZz.t0:rect(h,m,r,b,{fill=true,color=0})end
local qA,oS={},0 zZz.oS1=oS;zZz.qA2=qA;
local function je(l,k,r)local K=k..':'..r..':'..l
local F=zZz.qA2[K]
if F then return F end
F={}for l5 in(l..'\n'):gmatch('(.-)\n')do
local aE=''for eH in l5:gmatch('%S+')do
if eo(eH,k)>r then
if aE~=''then F[#F+1]=aE end
aE=''for eM in eH:gmatch('[\0-\127\194-\244][\128-\191]*')do
if aE~=''and eo(aE..eM,k)>r then F[#F+1]=aE;aE=eM else aE=aE..eM end
end
else
local gJ=aE==''and eH or aE..' '..eH
if aE~=''and eo(gJ,k)>r then F[#F+1]=aE;aE=eH else aE=gJ end
end
end
F[#F+1]=aE
end
if zZz.oS1>=96 then zZz.qA2,zZz.oS1={},0 end
zZz.oS1=zZz.oS1+1
zZz.qA2[K]=F
return F
end
s.wrap=je
function s.clip(l,k,r)if eo(l,k)<=r then return l end
local ds=je(l,k,r-eo('..',k))[1]or''while ds:find('[%s%p]$')and not ds:find('[%)%%]$')do ds=ds:sub(1,-2)end
return ds..(ds:find('%s')and'..'or'.')end
function s.big()return eo('Проба',16)>54 end
function s.pick(r,k,...)local c={...}for B,l in ipairs(c)do if eo(l,k)<=r then return l end end
return s.clip(c[#c],k,r)end
a.on('begin',function()s.hits={}end);a.on('clear',function()s.hits={}end)s.TIGHT=a.FULL
function s.lean(ab)if ab=='map'and a.TownArt then a.TownArt.forget()elseif ab=='place'and a.Map then a.Map.leave()end
if ab~='house'and ab~='repair'and a.House then a.House.forget()end
if a.memKB()<s.TIGHT then return end
a.collect()if a.coldTrim then a.coldTrim(s.TIGHT-150)end
if a.memKB()<s.TIGHT-150 then return end
if ab~='map'and a.Map then a.Map.forget()end
if ab~='place'and a.TownArt then a.TownArt.forget()end
a.collect()end
s.pad=zCc(3615);
function s.tabs(b2,ci,bK)return{'img',48,function(t,h,m,r)local ej=(r-(#b2-1)*4)//#b2
for g,l in ipairs(b2)do s.btn(h+(g-1)*(ej+4),m,ej,40,l,function()s.page=1;bK(g)end,false,ci==g)end
end}end
local na=0 zZz.na3=na;
s.sum=zCc(5949);
s.screens.sum=zCc(5420)
s.ask=zCc(4110);
function s.go(ab,cJ)
local eC=s.stack[#s.stack]if eC then eC.page=s.page end
s.stack[#s.stack+1]={ab,cJ};s.page=1;zZz.qA2,zZz.oS1={},0;s.lean(ab)end
function s.link(ab)return function()s.go(ab)end
end
s.back=zCc(3625);
function s.home(ab,cJ)s.stack={};s.go(ab or'town',cJ)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function ed(h,m,r,b,a0)s.hits[#s.hits+1]={h,m,r,b,a0}end
s.hit=ed
local function e3(e)local Q=e[1]
if Q=='h'then e.lines=je(e[2],26,J-2*ch);return#e.lines*32+8
elseif Q=='t'then e.lines=je(e[2],20,J-2*ch);return#e.lines*26+6
elseif Q=='note'then e.lines=je(e[2],20,J-2*ch-20);return#e.lines*26+22
elseif Q=='s'then e.lines=je(e[2],16,J-2*ch);return#e.lines*21+4
elseif Q=='r'then
e.up=eo(e[2],20)>162
e.lines=je(tostring(e[3]or''),20,J-2*ch-170)return#e.lines*26+2+(e.up and 26 or 0)elseif Q=='bar'then e.up=eo(e[2],20)>162;return e.up and 56 or 28
elseif Q=='slide'then return 80
elseif Q=='gap'then return e[2]or 10
elseif Q=='b'then
local fv=e[4]and eo(e[4],16)+14 or 0
e.lines=je(e[2],20,J-2*ch-24-fv)e.why=e[5]and je(e[5],16,J-2*ch-24)or nil
return#e.lines*26+16+(e.why and#e.why*21 or 0)+8
elseif Q=='g'then return((#e-1)+1)//2*52
elseif Q=='img'then return e[2]end
return 0
end
local function Fl(e,m)local Q=e[1]if Q=='h'then
for j,aE in ipairs(e.lines)do av(ch,m+(j-1)*32,aE,26)end
elseif Q=='t'then
for j,aE in ipairs(e.lines)do av(ch,m+(j-1)*26,aE,20)end
elseif Q=='note'then
local b=#e.lines*26+12
s.round(ch,m,J-2*ch,b,6);ck(ch+5,m+6,3,b-12)for j,aE in ipairs(e.lines)do av(ch+16,m+6+(j-1)*26,aE,20)end
elseif Q=='s'then
for j,aE in ipairs(e.lines)do av(ch,m+(j-1)*21,aE,16)end
elseif Q=='r'then
av(ch,m,e[2],20)if e.up then m=m+26 end
for j,aE in ipairs(e.lines)do av(ch+170,m+(j-1)*26,aE,20)end
elseif Q=='bar'then
local w=a.clamp(e[3],0,100)av(ch,m,e[2],20)if e.up then m=m+28 end
s.round(ch+170,m+5,222,16,5)if w>0 then ck(ch+173,m+8,math.max(2,w*216//100),10)end
av(ch+402,m,tostring(e[4]or e[3]),20)
elseif Q=='slide'then
local i9=tostring(e[6]or e[3])av(ch,m,e[2],20)s.bold(J-ch-eo(i9,20),m-1,i9,20)s.scale(ch+12,m+30,J-2*ch-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif Q=='b'then
local b=#e.lines*26+16
local dD=e[5]~=nil
if dD then zZz.t0:line(ch+8,m+b-1,J-ch-8,m+b-1)else s.round(ch,m,J-2*ch,b);jt(ch,m,J-2*ch,b)end
for j,aE in ipairs(e.lines)do av(ch+12,m+8+(j-1)*26,aE,20)end
if e[4]then av(J-ch-10-eo(e[4],16),m+11,e[4],16)end
if e.why then for j,aE in ipairs(e.why)do av(ch+12,m+b+2+(j-1)*21,aE,16)end end
if not dD and e[3]then ed(ch,m,J-2*ch,b,e[3])end
elseif Q=='g'then
local br=(J-2*ch-12)//2
for k=2,#e do
local h,bu=ch+(k%2)*(br+12),m+(k-2)//2*52
s.round(h,bu,br,44);jt(h,bu,br,44)if e[k][3]then s.round(h+3,bu+3,br-6,38,6);ck(h+10,bu+18,8,8)end
local l=e[k][1]local d7=eo(l,20)>br-16 and 16 or 20
local h2=d7==16 and eo(l,16)>br-16 and je(l,16,br-16)if h2 and#h2==2 then
av(h+(br-eo(h2[1],16))//2,bu+2,h2[1],16);av(h+(br-eo(h2[2],16))//2,bu+22,h2[2],16)else
if h2 then l=s.clip(l,16,br-16)end
av(h+(br-eo(l,d7))//2,bu+(d7==20 and 10 or 13),l,d7)end
ed(h,bu,br,44,e[k][2])end
elseif Q=='img'then e[3](zZz.t0,ch,m,J-2*ch,e[2])end
end
local function j7(h,m,l,k)av(h,m,l,k);av(h+1,m,l,k)end
s.bold=j7
s.scale=zCc(5684);
local function cu(h,r,m,l,k,hh)local sP=h+(r-eo(l,k))//2;if hh then j7(sP,m,l,k)else av(sP,m,l,k)end end
s.mid=cu
function s.btn(h,m,r,b,aY,a0,hh,bn)s.round(h,m,r,b,8,hh and 2 or 1)if bn then ck(h+8,m+b-5,r-16,3)elseif not hh then jt(h,m,r,b)end
local d7=eo(aY,20)>r-12 and 16 or 20
if d7==16 and eo(aY,16)>r-6 then
local h2=b>=40 and aY:find(' ',1,true)and je(aY,16,r-8)
if h2 and#h2==2 and eo(h2[1],16)<=r-6 and eo(h2[2],16)<=r-6 then
cu(h,r,m+b//2-20,h2[1],16,hh or bn);aY,m=h2[2],m+9
else aY=s.clip(aY,16,r-6)end
end
cu(h,r,m+(b-d7)//2-3,aY,d7,hh or bn)if a0 then ed(h,m,r,b,a0)end
end
s.foot=jt
local function vz(h,m,b)local f,cq={},false
for g=0,b do
local r=(b//2-math.abs(g-b//2))*3//2
local i,e=h,h+r
if cq then i,e=e,i end;cq=not cq
f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g
end
zZz.t0:polyline(f)end
local function re(h,m,bp)local v=bp and-1 or 1
for p=0,1 do zZz.t0:polyline({h-v*4+p,m-8,h+v*4+p,m,h-v*4+p,m+8})end
end
s.chevron=re
local nE={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}s.bare={start=true,new=true,gen=true,dead=true}
s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bB()local q=a.st
local b=q and q.hero
local al=s.stack[#s.stack]if s.plain[al[1]]then return end
if not b or s.bare[al[1]]then
j7(ch,8,'Life17',20)zZz.t0:line(0,38,J,38)if#s.stack>1 then
s.btn(ch,738,140,48,d(-772),function()s.back()end)end
return
end
j7(8,7,a.clock(),20)j7(78,7,a.money(b.cash),20)local h=J-8
local lg,d1=78+eo(a.money(b.cash),20)+8,12
local b2={d(-773),d(-774),d(-775),d(-776)}
local function fj()local k=eo(' '..b.mood..' '..b.food..' '..b.energy..' '..b.health,17)+3*d1;for B,l in ipairs(b2)do k=k+eo(l,17)end return k end
if fj()>h-lg then
d1=7
if fj()>h-lg then b2={d(-777),d(-778),d(-779),d(-776)}end
end
local aZ=h
for B,w in ipairs{{b2[1],b.mood,25},{b2[2],b.food,25},{b2[3],b.energy,25},{b2[4],b.health,35}}do
local l=w[1]..' '..w[2]local f6=w[2]<w[3]local r=eo(l,17)h=h-r
if f6 then j7(h,9,l,17);zZz.t0:rect(h-4,5,r+8,26)else av(h,9,l,17)end
h=h-d1
end
if s.screens.body and al[1]~='body'then ed(h,0,aZ-h,34,s.link('body'))end
zZz.t0:line(0,34,J,34);zZz.t0:line(0,35,J,35)local pk=#s.stack>1
if pk then
re(22,57,true)ed(0,36,60,44,function()s.back()end)else
for g=0,2 do ck(14,47+g*9,32,4)end
ed(0,36,60,44,s.link('menu'))
end
ck(60,36,2,44)j7(70,39,a.weekdayName(),17)av(70,58,string.format('%02d.%02d.%d',q.day%28+1,a.month(),a.year()),16)ck(198,36,2,44)local T=b.job
local oe=a.Hero.post(b)or d(-780)oe=a.cap(oe)local Gu=a.Town.name(a.Hero.town())
if eo(oe,17)>138 then oe=je(oe,17,138)[1]end
j7(208,39,oe,17);av(208,58,Gu,16)ed(200,36,150,44,function()s.home('deals');s.go('work')end)for j=1,2 do
local bb=352+(j-1)*64
ck(bb,36,2,44)for g=1,j do vz(bb+33-j*7+(g-1)*13,41,14)end
cu(bb,64,59,s.pick(58,16,j==1 and d(-781)or d(-782),j==1 and d(-783)or d(-784)),16,true)ed(bb,36,64,44,function()a.Day.live(j==1 and 1 or 7)end)end
zZz.t0:line(0,80,J,80);zZz.t0:line(0,81,J,81)zZz.t0:line(0,qH-1,J,qH-1)local ma=s.stack[1][1]
for j,cm in ipairs(nE)do
local bb=(j-1)*96
local bn=ma==cm[1]if bn then ck(bb+8,qH,80,6)end
cu(bb,96,774,s.clip(a.T(cm[2]),16,94),16,bn)ed(bb,qH,96,94,function()s.home(cm[1])end)end
if s.pages>1 then
local m,ej=656,150
s.round(ch,m,ej,42);re(ch+22,m+21,true);cu(ch+20,ej-20,m+10,d(-785),20)
ed(ch,m,ej,42,function()s.page=(s.page-2)%s.pages+1 end)cu(0,J,m+10,s.page..' / '..s.pages,20)s.round(J-ch-ej,m,ej,42);jt(J-ch-ej,m,ej,42);re(J-ch-22,m+21);cu(J-ch-ej,ej-20,m+10,d(-786),20)ed(J-ch-ej,m,ej,42,function()s.page=s.page%s.pages+1 end)
end
end
local function BP(kU,jt)local hS,a8,dg={{}},1,0
for k,e in ipairs(kU)do
e.tall=e.tall or e3(e)local eT=kU[k+1]local bX=e.tall+((e[1]=='h'or e[1]=='s'and eT and eT[1]=='b')and eT and(eT.tall or e3(eT))or 0)if e.keep then
for C=k+1,k+e.keep do
local aO=kU[C]aO.tall=aO.tall or e3(aO)bX=bX+aO.tall
end
end
if dg>0 and dg+bX>jt-j2 then a8=a8+1;hS[a8]={};dg=0 end
if not(e[1]=='gap'and dg==0)then
hS[a8][#hS[a8]+1]=e
dg=dg+e.tall
end
end
return hS
end
function s.draw(pd)
zZz.t0=pd
s.hits={}zZz.t0:clear(0)local al=s.stack[#s.stack]if not al then return end
if a.st and a.st.hero and not s.bare[al[1]]and not s.plain[al[1]]then
for j,cm in ipairs(nE)do a.Map.pic(zZz.t0,cm[1],(j-1)*96+48,743)end
end
if s.busy then bB();cu(0,J,380,s.busy,22,true);s.hits={};return end
local kU=s.screens[al[1]](al[2])or{}local bw=a.saveError and d(-787)or a.said
if bw and(al[1]=='start'or al[1]=='hero'or not(kU[1]and kU[1][1]=='img'))then table.insert(kU,2,{'note',bw})end
local q_=not(a.st and a.st.hero)or s.bare[al[1]]local hS=BP(kU,q_ and 730+j2-46 or 700)if#hS>1 and not q_ then hS=BP(kU,650)end
s.pages=#hS
if s.page>s.pages then s.page=s.pages end
if q_ and s.pages>1 then
local gE=s.page<s.pages and d(-786)or d(-788)
s.btn(J-ch-140,738,140,48,gE,function()s.page=s.page%s.pages+1 end,true)end
bB()local Ez=s.hits
s.hits={}local m=q_ and 46 or j2
for B,e in ipairs(hS[s.page])do Fl(e,m);m=m+e.tall end
for B,b in ipairs(Ez)do s.hits[#s.hits+1]=b end
end
function s.tap(h,m)
for k=#s.hits,1,-1 do
local b=s.hits[k]if h>=b[1]and h<b[1]+b[3]and m>=b[2]and m<b[2]+b[4]then
a.said=nil
b[5](h,m)return true
end
end
return false
end
function s.swipe(ay,w)local bm=math.abs(ay)+math.abs(w)local al=s.stack[#s.stack]if bm>30 and al and al[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(ay,w);return true end
if bm>90 and s.pages>1 then
local v=(math.abs(ay)>math.abs(w)and ay or w)<0 and 1 or-1
s.page=a.clamp(s.page+v,1,s.pages)return true
end
return false
end
s.key=zCc(5950);

Sim.coldEnv[3600]=function()return a,d,s,zZz end
Sim.coldEnv[4112]=function()return s end
Sim.coldEnv[5392]=function()return a,d,s,zZz end
Sim.coldEnv[5648]=function()return a,av,ck,ed,eo,s,zZz end
Sim.coldEnv[5904]=function()return a,s,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d=a.U,a.L
local dF={lines={},peak=0,at=''}a.Log=dF
local lz,th,Du='simlog.txt',60,40
local eC,ht,wq,BR=nil,0,false,false
local function al()local c=s.stack[#s.stack];return c and c[1]or'-'end
local function _()return a.st and a.st.day or 0 end
local function aE(av)local L=dF.lines
L[#L+1]='d'.._()..' '..al()..' '..a.memKB()..'KB '..av
if#L>th then table.remove(L,1)end
end
local d_,vD,DH={},nil,14
local pp
function dF.clock()local W,c=pcall(function()return ctx.clock:millis()end)
return W and math.tointeger(c)or nil
end
function dF.took(ab,et)local c=et and dF.clock()if not c then return end
local pU,fs,r=(c-et)&0x7FFFFFFF,a.memKB(),d_[ab]if not r then r={name=ab,n=0,sum=0,max=0,cmd=0,kb=0};d_[ab]=r end
r.n,r.sum=r.n+1,r.sum+pU
if pU>r.max then
r.max=pU
local l={}for B,g in ipairs{'code','text','font','gc'}do if(a.spent[g]or 0)>9 then l[#l+1]=g..' '..a.spent[g]end end
r.part=#l>0 and' ('..table.concat(l,' ')..')'or''end
a.spent={}if fs>r.kb then r.kb=fs end
return r
end
function dF.counted()
if not pp then return end
local W,f=pcall(function()return ctx.perf:info()end)if W and type(f)=='table'and(f.cmd_count or 0)>pp.cmd then pp.cmd=f.cmd_count end
pp=nil
end
function dF.frame(ab,et)pp=dF.took('draw '..ab,et)end
local function Ix()
local L,F={},{}for B,r in pairs(d_)do L[#L+1]=r end
table.sort(L,function(i,e)if i.max~=e.max then return i.max>e.max end return i.name<e.name end)for j=1,math.min(#L,DH)do
local r=L[j]F[j]=r.name..': x'..r.n..' avg '..r.sum//r.n..' max '..r.max..'ms'..(r.part or'')..' '..(r.cmd>0 and r.cmd..'cmd 'or'')..r.kb..'KB'
end
return table.concat(F,'\n')end
local function Es()local W,w=pcall(function()return ctx.api.major..'.'..ctx.api.minor end);return W and w or'?'end
local function FK()local W,l=pcall(function()local x=s.font(16)return'screen '..a.Fit.name()..' font '..tostring(x.name)..' '..tostring(x.px)..'/'..tostring(x.line_height)..' '..s.width('Проба',16)..' '..s.width('Проба',20)..' '..s.width('Проба',24)
end)return W and l or'font ?'end
function dF.text()local b=a.st and a.st.hero
local dt='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' heap '..a.POOL..'KB mem '..a.memKB()..'KB peak '..dF.peak..'KB ('..dF.at..') api '..Es()..' code reads '..a.coldReads
..(b and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#b.pp)or'')dt=dt..' first '..a.coldFirst()..'; '..FK()return dt..'\n== slowest\n'..Ix()..'\n== this session\n'..table.concat(dF.lines,'\n')..(eC and('\n== the session before\n'..eC..(vD and'\n== slowest before\n'..vD or''))or'')..'\n'
end
function dF.keep()if not(BR and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(lz,dF.text())end)end
local zO,lk=nil,0 zZz.lk0=lk;zZz.zO1=zO;
dF.err=zCc(3348);
function dF.note(av)aE(av)end
local f3
local function FT(u)f3=debug and debug.traceback and debug.traceback(tostring(u),2)or nil;return u end
function dF.call(b9,a0,...)f3=nil
local et,Z=dF.clock(),b9=='input'and'tap '..al()or b9
local W,u
if xpcall then W,u=xpcall(a0,FT,...)else W,u=pcall(a0,...)end
if b9~='draw'and b9~='prepare'then dF.took(Z,et)end
if not W then dF.err(b9,u,f3)end
return W,u
end
local ga=s.lean
function s.lean(ab)ga(ab)local fs=a.memKB()if fs>dF.peak then dF.peak,dF.at=fs,ab end
aE('> '..ab)ht=ht+1
if fs>=s.TIGHT and not wq then wq=true;aE('MEMORY near the end');dF.keep()
elseif fs<s.TIGHT-200 then wq=false end
if ht%12==0 then dF.keep()end
end
function dF.start()local W,l=pcall(function()return ctx.storage:read(lz)end)if W and type(l)=='string'then
local bD=l:match('== this session\n(.-)\n== the session before')or l:match('== this session\n(.*)$')or''
vD=l:match('\n== slowest\n(.-)\n== this session')local P={}for L in bD:gmatch('[^\n]+')do P[#P+1]=L end
while#P>Du do table.remove(P,1)end
local db=P[#P]or''local dt=l:match('^[^\n]*')or''dF.ahead={}if dt:find('LifeSim '..a.ver..' ',1,true)then for k in(dt:match(' first ([%d ]*);')or''):gmatch('%d+')do dF.ahead[#dF.ahead+1]=math.tointeger(tonumber(k))end end
eC=dt..'\n'..table.concat(P,'\n')..(db:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
BR=true
aE('START '..a.ver)dF.keep()end
function dF.leave()aE('LEAVE');dF.keep()end
a.on('begin',function()aE('NEW LIFE year '..a.year())end)a.on('load',function()aE('LOADED')end)s.screens.log=zCc(4394)

Sim.coldEnv[3345]=function()return aE,dF,zZz end
Sim.coldEnv[4369]=function()return d,dF end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aU={}local a7,M,N=math.floor,math.min,math.max
local function aW(w)return a7(w+0.5)end
local aq={out={},lod=0}function aU.pause()if aq.co and coroutine.running()==aq.co then coroutine.yield()end end
a.Iso=aq
local dV,tV=pcall(string.packsize,'j')
local hE,g5=16,30
if dV and tV==8 then hE,g5=8,60 end
local hF={} zZz.hF0=hF;local gT,lE,gM,lF,kQ={},0,0,479,799 zZz.lE1=lE;zZz.gM2=gM;zZz.lF3=lF;zZz.kQ4=kQ;zZz.gT5=gT;
local eQ,jw,dc,dx=40,25,240,190 zZz.dc6=dc;zZz.jw7=jw;zZz.eQ8=eQ;zZz.dx9=dx;
local x6,kV=0,0
local nt=(1<<g5)-1
local ku,uy zZz.uy10=uy;zZz.ku11=ku;
aq.begin=zCc(4120);
aq.canvas=zCc(2817);
function aq.at(ay,w)x6,kV=ay,w end
local function aa(ay,w,H)ay,w=ay+x6,w+kV;return zZz.dc6+(ay-w)*zZz.eQ8,zZz.dx9+(ay+w)*zZz.jw7-(H or 0)end
aq.P=aa
aq.record=zCc(2818);
local Eh=zCc(2819);
local Dx={fill=true,color=0}aq.play=zCc(2820);
local eI=0
local V,aC={},{} zZz.aC12=aC;zZz.V13=V;local aO=zCc(4121);
local function dQ(f)if zZz.ku11 then zZz.ku11[#zZz.ku11+1]=f;zZz.uy10[#zZz.ku11]=true;return end
local k=#f
local eB,fe=1e9,-1e9
for g=2,k,2 do local m=f[g];if m<eB then eB=m end;if m>fe then fe=m end end
local bd,az=N(zZz.gM2,a7(eB+0.5)),M(zZz.kQ4,a7(fe+0.5))if bd>az then return end
eI=eI+(az-bd)*3
for m=bd,az do zZz.V13[m],zZz.aC12[m]=1e9,-1e9 end
local bF,bg=f[k-1],f[k]for g=1,k,2 do
local i2,hV=f[g],f[g+1]local ep,eV,fx,fG=bF,bg,i2,hV
if eV>fG then ep,eV,fx,fG=fx,fG,ep,eV end
local aQ,as=-(-eV//1)|0,fG//1|0
if aQ<bd then aQ=bd end;if as>az then as=az end
if eV==fG then
if aQ==as then
if fx<ep then ep,fx=fx,ep end
if ep<zZz.V13[aQ]then zZz.V13[aQ]=ep end;if fx>zZz.aC12[aQ]then zZz.aC12[aQ]=fx end
end
elseif aQ<=as then
local v=(fx-ep)/(fG-eV)local h=ep+(aQ-eV)*v
for m=aQ,as do
if h<zZz.V13[m]then zZz.V13[m]=h end;if h>zZz.aC12[m]then zZz.aC12[m]=h end
h=h+v
end
end
bF,bg=i2,hV
end
if bd<eB then zZz.V13[bd],zZz.aC12[bd]=aO(f,k,eB)end
if az>fe then zZz.V13[az],zZz.aC12[az]=aO(f,k,fe)end
local Z=(bd-zZz.gM2)*hE
for m=bd,az do
local i,e=(zZz.V13[m]+0.5)//1|0,(zZz.aC12[m]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local oO,sX=Z+i//g5,Z+e//g5
local A,u=nt<<(i%g5)&nt,nt>>(g5-1-e%g5)if oO==sX then zZz.gT5[oO]=zZz.gT5[oO]|(A&u)else
zZz.gT5[oO]=zZz.gT5[oO]|A
for r=oO+1,sX-1 do zZz.gT5[r]=nt end
zZz.gT5[sX]=zZz.gT5[sX]|u
end
end
Z=Z+hE
end
end
aq.mark=dQ
local ci zZz.ci14=ci;
local function ig()local F=aq.out
local k=#F
if k>0 and type(F[k])=='table'then F[k]=aq.pack(F[k])end
F[k+1]=zZz.ci14
end
local function ad(h,m)local k=#zZz.ci14
if k>=112 then local aQ=zZz.ci14;zZz.ci14={aQ[k-1],aQ[k]};k=2;ig()end
zZz.ci14[k+1]=h;zZz.ci14[k+2]=m
end
local em=0
local function fi(h,m)zZz.ci14={h,m};ig();em=em+1;if em>=150 then em=0;aU.pause(1)end end
local function c0(h,m)local k=#zZz.ci14;if zZz.ci14[k-1]~=h or zZz.ci14[k]~=m then ad(h,m)end end
local function af(f)if zZz.ku11 then zZz.ku11[#zZz.ku11+1]=f;return end
if eI>2500 then eI=0;aU.pause(8)end
local gT,hF,lE,gM,lF,kQ=zZz.gT5,zZz.hF0,zZz.lE1,zZz.gM2,zZz.lF3,zZz.kQ4
local bn=false
local fx,fG=(f[1]+0.5)//1|0,(f[2]+0.5)//1|0
for g=3,#f-1,2 do
local ep,eV=fx,fG
fx,fG=(f[g]+0.5)//1|0,(f[g+1]+0.5)//1|0
local bY,b5=fx-ep,fG-eV
local k,A=bY<0 and-bY or bY,b5<0 and-b5 or b5
if A>k then k=A end
eI=eI+k+2
local sj=g==3 and 0 or 1
if eV<gM and fG<gM or eV>kQ and fG>kQ or ep<lE and fx<lE or ep>lF and fx>lF then
bn=false
elseif ep<lE or fx<lE or ep>lF or fx>lF or eV<gM or fG<gM or eV>kQ or fG>kQ then
local dE,dJ=k>0 and bY/k or 0,k>0 and b5/k or 0
local hm,gD=ep,eV
for p=sj,k do
local h,m=(ep+dE*p+0.5)//1|0,(eV+dJ*p+0.5)//1|0
local r,ew=0,0
local dm=h>=lE and h<=lF and m>=gM and m<=kQ
if dm then r=(m-gM)*hE+h//g5;ew=1<<(h%g5);dm=gT[r]&ew==0 end
if dm then
if not bn then fi(h,m);bn=true end
hF[r]=hF[r]|ew
elseif bn then c0(hm,gD);bn=false end
hm,gD=h,m
end
elseif bY==0 then
local bM=b5<0 and-1 or 1
local ew,ul=1<<(ep%g5),bM*hE
local r=(eV+bM*sj-gM)*hE+ep//g5
for p=sj,k do
if gT[r]&ew==0 then
if not bn then fi(ep,eV+bM*p);bn=true end
hF[r]=hF[r]|ew
elseif bn then c0(ep,eV+bM*(p-1));bn=false end
r=r+ul
end
else
local dE,dJ=bY/k,b5/k
local ar,iN=ep+0.5,eV-gM+0.5
for p=sj,k do
local h,m=(ar+dE*p)//1|0,(iN+dJ*p)//1|0
local r,ew=m*hE+h//g5,1<<(h%g5)if gT[r]&ew==0 then
if not bn then fi(h,m+gM);bn=true end
hF[r]=hF[r]|ew
elseif bn then c0((ar+dE*(p-1))//1|0,((iN+dJ*(p-1))//1|0)+gM);bn=false end
end
end
if bn then c0(fx,fG)end
end
end
aq.path=af
local function aE(c)local f={}for g=1,#c,3 do f[#f+1],f[#f+2]=aa(c[g],c[g+1],c[g+2])end
af(f)end
aq.line=aE
local function fS(c)local f={}for g=1,#c,3 do f[#f+1],f[#f+2]=aa(c[g],c[g+1],c[g+2])end
dQ(f)end
aq.cover=fS
local function kh(ce,cf,bb,a_,bo,bC,bY,b5,bM)if aq.lod>0 then bM=bM+aq.lod end
local dn=N(math.abs(bb-ce),math.abs(a_-cf),math.abs(bo-bY))
local k=a7(dn/bM)if k<1 then return end
local f,cq={},false
for g=1,k do
local c=g/(k+1)local aZ,az,dp,dq=ce+(bb-ce)*c,cf+(a_-cf)*c,bY+(bo-bY)*c,b5+(bC-b5)*c
if cq then aZ,az,dp,dq=dp,dq,aZ,az end
cq=not cq
f[#f+1]=aZ;f[#f+1]=az;f[#f+1]=dp;f[#f+1]=dq
end
af(f)end
aq.hatch=kh
local function m2(i,e,o,v,bM)local ce,cf=aa(i[1],i[2],i[3]);local bb,a_=aa(e[1],e[2],e[3]);local bo,bC=aa(o[1],o[2],o[3]);local bY,b5=aa(v[1],v[2],v[3])kh(ce,cf,bb,a_,bo,bC,bY,b5,bM)end
local Ju=zCc(2821);
local dh=zCc(2822);
aq.walls=dh
local js=zCc(2823);
aq.flat=js
local iO=zCc(2824);
aq.gable=iO
local gQ=zCc(2825);
aq.hip=gQ
local H4=zCc(2826);
aq.round=H4
local ro=zCc(3075);
aq.disc=ro
local function by(ay,w,l,n0)local h,m=aa(ay,w,0)if n0 then
local f,r={},l*0.36
for p=0,3 do
local bu=m-l+l*0.27*p
local i=r*(0.25+p*0.25)f[#f+1]=h+i*0.45;f[#f+1]=bu;f[#f+1]=h-i;f[#f+1]=bu+l*0.2;f[#f+1]=h+i;f[#f+1]=bu+l*0.2
f[#f+1]=h+1;f[#f+1]=bu+l*0.05;f[#f+1]=h+i*0.8;f[#f+1]=bu+l*0.13
end
f[#f+1]=h;f[#f+1]=m-2;f[#f+1]=h;f[#f+1]=m
af(f);dQ({h,m-l,h-r,m-2,h+r,m-2})
else
local n=l*0.36
local bC=m-l*0.62
local f,A={h,m,h,bC+n},{}for p=0,9 do
local i=math.pi/2+p*math.pi*2/9
local C=n*(0.92+(p*7+a7(h))%3*0.1)f[#f+1]=h+C*math.cos(i);f[#f+1]=bC+C*math.sin(i);A[#A+1]=f[#f-1];A[#A+1]=f[#f]end
local p=1
while p<n*1.5 do
local bu=bC+n*0.75-p
local f9=N(0,n*n-(bu-bC)*(bu-bC))^0.5
local i,e=h+f9*0.1,h+f9*0.9
if a7(p/2)%2==1 then i,e=e,i end
f[#f+1]=i;f[#f+1]=bu;f[#f+1]=e;f[#f+1]=bu
p=p+2+aq.lod
end
af(f);dQ(A);dQ({h-1,m,h+1,m,h+1,bC,h-1,bC})end
end
aq.tree=by
aq.flag=zCc(2827);
aq.cross=zCc(2828);
aq.redcross=zCc(2829);
aq.smoke=zCc(3076);
aq.car=zCc(2830);
local JB,Iz,wk=string.byte,string.pack,table.unpack
local ns,cC={},{}function aq.pack(f)local k=#f
local x=ns[k]if not x then x='>'..string.rep('I2',k);ns[k]=x end
for g=1,k do
local w=math.floor(f[g]+0.5)+1024
cC[g]=w<0 and 0 or w>65535 and 65535 or w
end
return Iz(x,wk(cC,1,k))end
local IM,I0=string.unpack,table.pack
function aq.unpack(l)local k=#l//2
local x=ns[k]if not x then x='>'..string.rep('I2',k);ns[k]=x end
local f=I0(IM(x,l))f[k+1],f.n=nil,nil
for C=1,k do f[C]=f[C]-1024 end
return f,k
end
function aq.show(t,F)for g=1,#F do
local f,k=F[g],nil
if type(f)=='string'then f,k=aq.unpack(f)else k=#f end
if k>=4 then t:polyline(f)elseif k==2 then t:line(f[1],f[2],f[1],f[2])end
end
end
aq.tidy=zCc(4122);

Sim.coldEnv[2834]=function()return Dx,Eh,Ju,M,N,a7,aE,aW,aa,af,aq,dQ,fS,kh,m2,zZz end
Sim.coldEnv[3090]=function()return aa,af,dQ,zZz end
Sim.coldEnv[4114]=function()return N,aU,aq,g5,hE,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aq,ag,y,bz,bi=a.Iso,a.K,a.Town,a.W,a.hash
local a7,M,N=math.floor,math.min,math.max
local function aW(w)return a7(w+0.5)end
local X=a.clamp
local dh,js,iO,gQ,fo,by,aE,fS,aa=aq.walls,aq.flat,aq.gable,aq.hip,aq.round,aq.tree,aq.line,aq.cover,aq.P
local dl=6
local hB,jf,qE,j2,nn,qF=40,30,240,130,526,165
local cx={cache=nil}a.TownArt=cx
local eN=zCc(2831);
local e2=zCc(2832);
local E3=zCc(3077);
local qn=zCc(3078);
local mE=zCc(3079);
local nL=zCc(3080);
local m3=zCc(3081);
local ni=zCc(3082);
local tK=zCc(2833);
local pn=zCc(2834);
local fJ=zCc(2835);
local aL={}aL[1]=zCc(2836)
aL[2]=zCc(3083)
aL[3]=zCc(3084)
aL[22]=zCc(3085)
aL[23]=zCc(5951)
aL[4]=zCc(2837)
aL[5]=zCc(3086)
aL[6]=zCc(3087)
aL[7]=zCc(5952)
aL[8]=zCc(5953)
aL[9]=zCc(5954)
aL[10]=zCc(3088)
aL[20]=zCc(3089)
aL[11]=zCc(3090)
aL[12]=zCc(3091)
aL[13]=zCc(3092)
aL[14]=zCc(5955)
aL[15]=zCc(5956)
aL[16]=zCc(5957)
aL[17]=zCc(5958)
aL[18]=zCc(5959)
aL[19]=zCc(3093)
aL[21]=zCc(2838)
aL.hall=zCc(3094)
aL.flat=zCc(5960)
aL.bc=zCc(5961)
aL.sq=zCc(5962)
aL.bank=zCc(3095)
aL.club=zCc(3096)
aL.church=zCc(2839)
aL.park=zCc(3097)
local lw=zCc(2840);
local fp=zCc(5963);
local ox=zCc(2841);
local CB=zCc(2842);
local jd=zCc(5964);
local gL=zCc(3098);
local Jw=zCc(3099);
local zv=zCc(5965);
local cs={hut=zCc(3100),house=zCc(3101),rows=zCc(2843),tenement=zCc(2844),block=zCc(5966),farm=zCc(3102),
fishery=zCc(5967),sawmill=zCc(3103),mine=zCc(5968),workshop=Jw,factory=function(l,m,o,cF)return aL[13](l,m,o,cF)end,plant=function(l,m,o,cF)return aL[15](l,m,o,cF)end,market=function()return aL[21]()end,shop=function(l)return aL[19](l)end,store=function(l,m)return aL[20](l,m)end,
tavern=zCc(2845),cafe=zCc(3104),
restaurant=function(l)return aL.club(l)end,inn=zCc(3105),bank=function()return aL.bank()end,
bath=zCc(3106),church=function(l)return aL.church(l)end,club=zCc(3107),
cinema=function(l)return aL.club(l)end,theatre=function()return aL[12]()end,library=zCc(3108),stadium=zCc(3109),park=function(l)return aL.park(l)end,school=function(l)return aL[1](l)end,college=zCc(3110),
university=function()return aL[2]()end,clinic=function()return aL[22]()end,hospital=function()return aL[3]()end,pharmacy=zCc(2846),
townhall=function(l)return aL.hall(l)end,post=function()return aL[10]()end,police=function()return aL[4]()end,fire=function()return aL[11]()end,court=zCc(3111),paper=zCc(3112),
station=function()return aL[6]()end,depot=function()return aL[5]()end,port=zCc(5969),}local Fv=zCc(2847);
local Fo=zCc(2848);
local function Hq(c,v,j,C,oR,s_)local l=bi(a.st.seed,c.id*53+v*400+(j+9)*20+C+9,843)%1000
if oR and C-j>=7 then return jd(l)end
if s_ and l%4==0 and aq.lod==0 then return lw(l,true)end
if l%3==0 then CB(l)end
end
local qK=nn-j2
local mf,te=-8,18
local j8=zCc(2849);
local DZ=6
local function ip(c,v)local O=0
for k=(v-1)*36+1,v*36 do local f=c.plots[k];O=(O*31+(f&255)+(f~=0 and f>>18&15==0 and 7 or 0))%1000003 end
return c.id..':'..v..':'..a.st.seed..':'..O..':'..a.ver
end
function cx.stale(c,v)
local o=cx.cache
return not(o and o.key==ip(c,v)and(not o.img or o.img==a.Map.board()))end
local hf=zCc(3113);
local cA=zCc(3114);
local mL=zCc(3115);
local jB zZz.jB0=jB;
local ig=zCc(2850);
local l0 zZz.l01=l0;
cx.step=zCc(2851);
function cx.quick()return a.Map and a.Map.board()~=nil end
function cx.ready(c,v)while not cx.step(c,v)do end
return cx.cache
end
function cx.forget()zZz.l01,zZz.jB0=nil,nil;if cx.cache and not cx.cache.img then cx.cache=nil end end
function cx.draw(t,c,v)local o=cx.ready(c,v)if o.img then t:image(o.img,0,j2,{src={x=0,y=0,w=480,h=qK+1}})else aq.show(t,o.out)end
return o
end
function cx.spot(k)local j,C=(k-1)%dl,(k-1)//dl;return qE+(j-C)*hB,qF+(j+C+1)*jf end
cx.touch=zCc(3116);
cx.pick=zCc(5970);
function cx.label(t,k,l,aK)local h,m=cx.spot(k)local r=a.U.width(l,16)+(aK and 14 or 10)local hm,gD=X(h-r//2,2,478-r),m+jf-15
local gA=X(a.Fit.back(a.U.font(16).line_height or 16)+2,19,22)
if gD+gA>=nn then gD=nn-gA-1 end
t:rect(hm,gD,r,gA,{fill=true,color=0});t:rect(hm,gD,r,gA)if aK then t:rect(hm,gD,4,gA,{fill=true})end
t:text(hm+(aK and 9 or 5),gD,l,{font=a.U.font(16)})end

Sim.coldEnv[2835]=function()return CB,DZ,Fo,Fv,Hq,M,N,a,aE,aa,aq,bi,by,bz,cA,cs,cx,dh,dl,e2,eN,fJ,fS,fo,fp,gL,gQ,hB,iO,ig,ip,j2,j8,jf,js,lw,mL,mf,nn,ox,pn,qE,qF,qK,tK,te,y,zZz end
Sim.coldEnv[3091]=function()return E3,M,N,a,a7,aE,aa,aq,by,cx,dh,dl,e2,eN,fS,fo,gQ,hB,hf,iO,jf,js,m3,mE,nL,ni,pn,qn,tK end
Sim.coldEnv[5907]=function()return N,a7,aE,aa,aq,by,cx,e2,eN,fo,hB,j2,jf,m3,mE,nL,ni,zv end
end

end}
