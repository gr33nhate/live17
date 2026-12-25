return{function(...)
do
Sim={ver='0.49.0',ru=true}local a=Sim
function a.clamp(w,i,e)if w<i then return i elseif w>e then return e end return w end
function a.memKB()local Y,w=pcall(function()return ctx.gc:count()end)if Y and type(w)=='number'then return math.floor(w/1024)end
return collectgarbage and math.floor(collectgarbage('count'))or 0
end
a.spent={}function a.timed(Q,a0,...)local Y,c=pcall(function()return ctx.clock:millis()end)if not Y or type(c)~='number'then return a0(...)end
local i,e=a0(...)a.spent[Q]=(a.spent[Q]or 0)+(((math.tointeger(ctx.clock:millis())or 0)-(math.tointeger(c)or 0))&0x7FFFFFFF)
return i,e
end
local function IK()if not pcall(function()ctx.gc:collect()end)and collectgarbage then collectgarbage()end
end
function a.collect()a.timed('gc',IK)end
local fK=0
function a.room()if a.FULL and a.memKB()>a.clamp(fK+a.SLACK,a.FULL,a.LAST)then
a.collect()a.coldTrim(a.FULL-a.GAP,true)fK=a.memKB()end
end
local o_,mq,t6='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local rj={}for j=1,#o_ do rj[o_:byte(j)]=j-1 end
local function sx(l,j,k)local w=0
for g=j,j+k-1 do w=w*64+rj[l:byte(g)]end
return w
end
local function x1(mG,k)local j=k//8*20+1
local dz=sx(mG,j,4)j=j+4
local c_=j+(k%8)*2
for g=j,c_-1,2 do dz=dz+rj[mG:byte(g)]*64+rj[mG:byte(g+1)]end
return dz,dz+sx(mG,c_,2)
end
local function rd(e)if e.rd then pcall(e.rd.close,e.rd)end
e.rd,e.block,e.buf=nil,nil,nil
end
local function xS(ab)a.room()local mG=ctx.package:read(ab..'idx.txt')if type(mG)~='string'then error('no index: '..ab,0)end
return{name=ab,idx=mG,cache={},n=0,per=ab=='decks'and 256 or 512}
end
local function HK(ig,dz)if ig:seek(dz)==false then return end
return ig:read_line()end
local function oq(e,k)local o8=k//e.per
local dz,c_=x1(e.idx,k)if e.block~=o8 then
rd(e)e.start=x1(e.idx,o8*e.per)e.file=e.name..o8..'.txt'
a.room()local f=ctx.package
if f.open_text then
local Y,ig=pcall(f.open_text,f,e.file)if Y and ig then e.rd=ig end
end
e.block=o8
end
dz,c_=dz-e.start,c_-e.start
if e.rd then
local Y,aE=pcall(HK,e.rd,dz)if Y and type(aE)=='string'then
aE=aE:gsub('[\r\n]+$','')
if#aE==c_-dz-1 then return aE end
end
rd(e)a.collect()end
if not e.buf then
e.block=nil
a.room()local nN=ctx.package:read(e.file)if type(nN)~='string'or#nN<c_ then error('cannot read '..e.file,0)end
e.buf,e.block=nN,o8
end
if e.buf:byte(c_)~=10 then
rd(e)error('bad record '..k..' in '..e.file,0)end
return e.buf:sub(dz+1,c_-1)end
local function tL(k,pZ)local e
if pZ then
if not t6 then t6=xS('decks')end
e=t6
else
local ab=a.ru and'ru'or'en'if not mq or mq.name~=ab then
if mq then rd(mq);mq=nil;a.collect()end
a.bankMode=ctx.package.open_text and'line'or'whole'mq=xS(ab)end
e=mq
end
local l=e.cache[k]if l then return l end
l=a.timed('text',oq,e,k)if l:find('\1',1,true)then l=l:gsub('\1','\n')end
if pZ then return l end
if e.n>=(a.POOL and a.POOL>=a.RICH and 256 or 64)then e.cache,e.n={},0 end
e.cache[k],e.n=l,e.n+1
return l
end
local function sa(l,j)local o=l:sub(j,j)if o=='@'then
local dM=l:sub(j+1,j+4)return{dM,dM},j+5
end
if o=='{'then
local c,k={},0
j=j+1
while true do
o=l:sub(j,j)
if o=='}'then return c,j+1 end
if o=='='then
local g,w
g,j=sa(l,j+1)w,j=sa(l,j)c[g]=w
else
local w
w,j=sa(l,j)k=k+1;c[k]=w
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
local vI,gb,jC={},{},1
local nn={}nn.__index=nn
function nn:index(g)if self.raw then return self.raw[g]~=nil and g or nil end
if type(g)=='number'then return g end
if self.keys and type(g)=='string'and not g:find('[|:]')then
local B,c_=self.keys:find('|'..g..':',1,true)if c_ then return sx(self.keys,c_+1,2)end
end
end
function nn:get(g,IZ)if self.raw then return self.raw[g]end
local j=self:index(g)if not j or j<1 or j>self.total then return nil end
local K=self.base+j-1
local w=vI[K]if w then return w end
w=sa(tL(K,true),1)if IZ then return w end
if gb[jC]then vI[gb[jC]]=nil end
gb[jC],vI[K],jC=K,w,jC%20+1
return w
end
function a.data(aL,k,fN,fV)if type(aL)=='table'then return setmetatable({raw=aL,n=#aL},nn)end
return setmetatable({base=aL,n=k,total=fN,keys=fV},nn)end
local function Ev(cN)return tL(sx(cN,1,3))end
local function Ej(m,i,e)return a.now<tonumber(m)and i or e end
function a.L(i,e)local l
if a.ru then l=i or e else l=e or i end
if type(l)=='number'then
if l>=0 then return tostring(l)end
l=tL(-l)elseif type(l)~='string'then return l
elseif l:find('\11',1,true)then l=l:gsub('\11(...)',Ev)end
if l and l:find('[1',1,true)then
local q=a.st
a.now=q and q.y0 and q.day and q.y0+q.day//336 or 1900
l=l:gsub('%[(1%d%d%d):([^|%]]*)|([^%]]*)%]',Ej)end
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
function a.risk(k)local b0=a.st and a.st.level
return b0==1 and k//2 or b0==3 and(k*5+3)//4 or k
end
function a.rnd(k)local q=a.st
local n=(q.rng%127773)*16807-(q.rng//127773)*2836
if n<=0 then n=n+2147483647 end
q.rng=n
return 1+n%k
end
a.DAY=960
local Dm={{'001','001'},{'002','002'},{'003','003'},{'004','004'},{'005','005'},{'006','006'},
{'007','007'},{'008','008'},{'009','009'},{'00A','00A'},{'00B','00B'},{'00C','00C'}}local D6={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}function a.year()return a.st.y0+a.st.day//336 end
function a.month()return a.st.day%336//28+1 end
function a.weekday()return a.st.day%7+1 end
function a.weekdayName()return a.T(D6[a.weekday()])end
function a.week()return a.st.day%336//7+1 end
function a.winter()local A=a.month();return A==12 or A<=2 end
function a.dateText()
local q=a.st
return a.weekdayName()..' '..(q.day%28+1)..' '..a.T(Dm[a.month()])..' '..a.year()end
function a.clock(M)M=M or a.st.min;return string.format('%d:%02d',6+M//60,M%60)end
function a.span(M)if M<60 then return M..a.L(' мин',' min')end
if M%60==0 then return M//60 ..a.L(' ч',' h')end
return M//60 ..a.L(' ч ',' h ')..M%60 ..a.L(' мин',' min')end
local function Bo(w,h)if h==10000 or not w then return w end return w//10000*h+w%10000*h//10000 end
function a.px(w)return Bo(w,a.st and a.st.px or 10000)end
function a.wx(w)return Bo(w,a.st and a.st.wx or 10000)end
function a.money(o)local Ao=o<0
if Ao then o=-o end
local l=o>=1000000 and tostring(o//100)or string.format('%d.%02d',o//100,o%100)return(Ao and'-$'or'$')..l
end
function a.news(bN,aH,...)local q=a.st
if not q then return end
if aH and aH~=0 and q.hero and aH~=q.hero.town then return end
local k=q.news
table.insert(k,1,{q.day,aH or 0,bN[1],bN[2],...})if#k>40 then k[#k]=nil end
end
function a.newsText(u)local i={}for g=5,#u do i[g-4]=a.T(u[g])end
return a.F(a.L(u[3],u[4]),table.unpack(i))
end
local rJ={}function a.on(bb,a0)if bb=='clear'then a.on('load',a0);bb='drop'end
rJ[bb]=rJ[bb]or{}table.insert(rJ[bb],a0)end
function a.fire(bb,...)local L=rJ[bb];if L then for g=1,#L do L[g](...)end end end
function a.note(av)a.said=av end
function a.cap(l)local o=utf8.codepoint(l,1)local k=utf8.offset(l,2)or#l+1
if o>=0x430 and o<=0x44F or o>=97 and o<=122 then o=o-32 elseif o==0x451 then o=0x401 end
return utf8.char(o)..l:sub(k)end
function a.lower(l)local o=utf8.codepoint(l,1)local k=utf8.offset(l,2)or#l+1
if o>=0x410 and o<=0x42F or o>=65 and o<=90 then o=o+32 elseif o==0x401 then o=0x451 end
return utf8.char(o)..l:sub(k)end
function a.pay(aQ,as,N,aR)if N==0 then return end
local q=a.st
local function bx(i,v)if i=='hero'then q.hero.cash=q.hero.cash+v
elseif i=='bank'then q.hero.bank=q.hero.bank+v
elseif i=='world'then
local r=q.world+v
if r>=1000000000 then r=r-1000000000;q.worldBig=q.worldBig+1
elseif r<0 then r=r+1000000000;q.worldBig=q.worldBig-1 end
q.world=r
else local c=q.towns[i[1]];c[i[2]]=c[i[2]]+v end
end
bx(aQ,-N);bx(as,N)if a.Funds and(aQ=='hero'or aQ=='bank'or as=='hero'or as=='bank')then
a.Funds.record(q,aQ,as,N,aR)end
local e=q.book
local fK=aR..'_c'local o=(e[fK]or 0)+N
e[aR]=(e[aR]or 0)+o//100
e[fK]=o%100
end
end
do
local a=Sim
local ku=...a.coldEnv={}local cL,mn={},nil
local bV,ur=0,false
local bY,wo={},false
local Y,tT=pcall(string.packsize,'T')a.WIDE=Y and tT==8 and 145 or 100
function a.pool(fp)local function Z(k)return k*fp//2048*a.WIDE//100 end
a.POOL=fp
a.COLD,a.HARD=Z(1280),Z(1420)a.FULL,a.GAP=Z(1420),150*a.WIDE//100
a.LAST,a.SLACK=Z(1520),80*a.WIDE//100
a.ONE=60*a.WIDE//100
if a.U then a.U.TIGHT=Z(1470)end
end
a.pool(2048)a.RICH=3600
function a.measure()local Dn,xf,vv=4600*a.WIDE//100,48,{}
a.collect()local fp=a.memKB()while fp<Dn and pcall(function()vv[#vv+1]=string.rep(' ',xf*1024)end)do fp=fp+xf end
vv=nil
a.collect()a.pool(a.clamp(fp*100//a.WIDE,2048,4600))end
a.coldReads=0
a.hits={}local function k_(cA,fp)while bV>cA and fp>0 do
local aG
for g,c in pairs(cL)do if g~=0 and(not aG or c.at<cL[aG].at)then aG=g end end
cL[aG]=nil
bV,fp=bV-1,fp-a.ONE
end
end
local fK=0
function a.coldTrim(fc,jq)fc=fc or a.COLD
local kO=fc
if not jq and fc>0 then kO=a.clamp(fK+a.SLACK,fc,a.LAST)end
if not mn or bV==0 or ur or a.memKB()<=kO then return end
ur=true
if not jq then a.collect()end
local fp=a.memKB()if fp>fc then k_(fc==0 and 0 or fp>a.HARD and 1 or jq and 2 or 4,fp-fc);a.collect()end
fK=a.memKB()ur=false
end
local function ru(hc)
a.ov=nil
local B,be=ku(hc)local c=a.ov
a.ov=nil
return c,be
end
local function fY(hc)if mn==nil then mn=ru(0)~=nil and ru(0)~=nil end
a.coldTrim()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e)end
local c,be=a.timed('code',ru,hc)
if not c and mn then k_(0,1<<20);a.collect();c,be=ru(hc)end
if not c then error('cannot read c'..hc..': '..tostring(be),0)end
a.coldReads=a.coldReads+1
cL[hc],c.at,cL[0]=c,0,a.coldReads
bV=bV+1
if#bY<12 and not wo then bY[#bY+1]=hc end
return c
end
function a.coldAhead(O,HJ)while O[1]and rawget(cL,O[1])do table.remove(O,1)end
if not O[1]then return false end
if HJ then
wo=true
local hc=table.remove(O,1)bY[#bY+1]=hc
if not pcall(fY,hc)then while O[1]do table.remove(O)end end
wo=false
end
return true
end
function a.coldFirst()return table.concat(bY,' ')end
setmetatable(cL,{__index=function(B,hc)return fY(hc)end})function a.cold(z)return function(...)local c=cL[z>>8]c.at=cL[0]return c[z&255](...)end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local ag={list={},by={},tag={}}a.K=ag
local t9={__index={cap=0,jobs=0,pop=0,per=0,max=1,from=0,tiers='1'}}local function Q(z,ab,eG,c)c.id,c.name,c.cat=z,ab,eG
setmetatable(c,t9)local k=#ag.list+1
if ag.by[z]then error('duplicate id '..z)end
ag.list[k],ag.by[z]=c,k
for c0 in(c.tags or''):gmatch('%S+')do
ag.tag[c0]=ag.tag[c0]or{}table.insert(ag.tag[c0],k)end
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
local Dg={hut={{{'00K','00K'},100},{{'018','018'},100},{{'019','019'},105},{{'01A','01A'},85},{{'01B','01B'},110}},house={{{'00L','00L'},100},{{'01C','01C'},125},{{'01D','01D'},110},
{{'01E','01E'},95}},rows={{{'01F','01F'},100},{{'01G','01G'},80},{{'01H','01H'},120},{{'01I','01I'},105}},tenement={{{'00N','00N'},100},{{'01J','01J'},115},
{{'01K','01K'},105},{{'01L','01L'},85}},block={{{'00O','00O'},100},{{'01M','01M'},115},{{'01N','01N'},95}},}for z,O in pairs(Dg)do
local aL=ag.list[ag.by[z]]
aL.var={}for w,L in ipairs(O)do
aL.var[w]=setmetatable({name=L[1],pct=L[2],rent=aL.rent*L[2]//100,v=w},{__index=aL})end
end


end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,bg=a.L,a.hash
local J={w=30,h=20,KM=5,TOWNS=24}local mj={{20,13,12},{26,17,18},{30,20,24}}J.size=zCc(5687);
function J.sizeOf(k)return mj[k]end
a.W=J
local lw={{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},{'01X','01X'},
{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},{'01h','01h'},
{'01i','01i'},{'01j','01j'},{'01k','01k'},{'01l','01l'}}J.NAMES=lw
function J.idx(h,m)return m*J.w+h+1 end
function J.xy(j)j=j-1;return j%J.w,j//J.w end
local C0={{1,0},{0,1},{-1,1},{-1,0},{-1,-1},{0,-1}}local oX={{1,0},{1,1},{0,1},{-1,0},{0,-1},{1,-1}}
function J.side(j,v)local h,m=J.xy(j)local D=(m%2==0 and C0 or oX)[v]local eO,cZ=h+D[1],m+D[2]if eO>=0 and eO<J.w and cZ>=0 and cZ<J.h then return cZ*J.w+eO+1 end
end
J.near=zCc(3843);
function J.dist(i,e)local cd,ce=J.xy(i);local ba,a_=J.xy(e)local Es,EF=cd-(ce-ce%2)//2,ba-(a_-a_%2)//2
local yF,yG=Es-EF,ce-a_
return(math.abs(yF)+math.abs(yG)+math.abs(yF+yG))//2
end
local dh={s='w',l='w',p='p',a='p',f='f',h='h',H='h',m='h'}function J.raw(j)return a.st.land:sub(j,j)end
function J.land(j)return dh[a.st.land:sub(j,j)]end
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
function J.around(c,Q)local k,bu=0,{}for B,o in ipairs(c.cells)do
for v=1,6 do
local j=J.side(o,v)if j then
if not bu[j]and J.land(j)==Q and not J.owner(j)then bu[j]=true;k=k+1 end
if Q=='w'and J.river(o,j)then k=k+1 end
end
end
end
return k
end
local fm=zCc(3851);
local GB=zCc(3852);
local uN=zCc(3853);
local mv=zCc(3854);
local GE=zCc(3855);
local DB={4,3,3,3,2,2,2,2,2,2,2,2}
local sz=zCc(3856);
local tu={p=3,a=3,f=4,h=6,H=7,m=15}
local BN=zCc(3845);
local GF=zCc(3857);
local Gl=zCc(3858);
local GD=zCc(3859);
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
local A7,A6,dd zZz.A60=A6;zZz.dd1=dd;zZz.A72=A7;
J.reach=zCc(3585);
J.nearest=zCc(3909);
J.NATIONS={{'01q','01q'},{'01S','01S'},{'01r','01r'},{'01s','01s'},{'01t','01t'},{'01u','01u'}}
local GC=zCc(3860);
function J.nat(j)local A=a.st.nat;return A and(A:byte(j)-48)or 1 end
function J.natOf(c)return c.nat or 1 end
function J.natName(g)return a.T(J.NATIONS[(g+a.st.seed)%#J.NATIONS+1])end
J.make=zCc(5688);

Sim.coldEnv[3587]=function()return J,a,zZz end
Sim.coldEnv[3843]=function()return BN,J,a,bg,fm,mv,tu,uN end
Sim.coldEnv[5379]=function()return J,a end
Sim.coldEnv[5635]=function()return BN,DB,GB,GC,GD,GE,GF,Gl,J,a,bg,lw,mj,sz,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,bg,ag,J=a.L,a.hash,a.K,a.W
local y={cache={}}a.Town=y
local g7,s3,lx=0,1,2
local function Gg(f)return f&63 end
local function i8(f)return f>>6&3 end
local function iX(f)return f>>8&255 end
local function jj(f)return f>>18&15 end
local function sv(f,o)return f&~(15<<18)|o<<18 end
local function bq(Q,co,hO,iZ,bk)return Q|co<<6|hO<<8|(iZ or 0)<<16|(bk or 10)<<18 end
y.kindOf,y.stageOf,y.numOf,y.condOf,y.setCond=Gg,i8,iX,jj,sv
function y.ownerOf(f)return f>>16&3 end
function y.wardOf(j)return(j-1)//36+1 end
function y.wardAt(c,dC)for v,o in ipairs(c.cells)do if dC==o then return v end end
end
function y.name(c)return a.T(J.NAMES[c.n])end
function y.pair(c)return J.NAMES[c.n]end
function y.touch(c)y.cache[c.id]=nil end
function y.scan(c)local o=y.cache[c.id]if o then return o end
o={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},up={}}local O,k,cq=ag.list,o.n,o.up
for j=1,#c.plots do
local f=c.plots[j]local Q=f&63
if Q==0 then o.free=o.free+1
else
local co=f>>6&3
if co==s3 then cq[Q]=(cq[Q]or 0)+1
elseif co==lx then if f>>18&15==0 then o.ruins=o.ruins+1 else o.shut=o.shut+1 end end
if co==g7 then
local g=O[Q]k[Q]=(k[Q]or 0)+1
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
function y.has(c,c0)local k=y.scan(c).n
for B,Q in ipairs(ag.tag[c0]or{})do if k[Q]then return true end end
return false
end
function y.find(c,c0)local F,dG={},{}for B,Q in ipairs(ag.tag[c0]or{})do dG[Q]=true end
for j=1,#c.plots do
local f=c.plots[j]if dG[f&63]and f>>6&3==g7 then F[#F+1]=j end
end
return F
end
function y.at(c,j)local f=c.plots[j]or 0
local g=ag.list[f&63]if g and g.var then g=g.var[a.hash(a.st.seed,c.id*43+j,841)%1000%#g.var+1]end
return g,f
end
function y.isOpen(c,j)local f=c.plots[j];return f and f&63>0 and f>>6&3==g7 end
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
if iX(f)<g.cap then return true end
return bg(a.st.seed,a.st.day//7,c.id*1000+j,41)%100<g.cap
end
function y.wage(c,aL)local r,B,C=y.labour(c)return aL*(C>r and 110 or r-C>r//10 and 90 or 100)//100
end
function y.rent(c,g,j)local o=y.scan(c)local fe=o.cap-o.res
local bk=j and jj(c.plots[j])or 8
return a.px(g.rent*(fe<o.cap//20 and 130 or fe>o.cap//4 and 85 or 100)//100*(60+bk*5)//100)end
function y.rentAt(c,j)return y.rent(c,y.at(c,j),j)end
function y.rooms(c,ae)local al,rU={}for j=1,#c.plots do
if y.roomAt(c,j)and not(ae and ae.town==c.id and ae.plot==j)then
local z=y.at(c,j).id
local c3=y.rentAt(c,j)if not al[z]or c3<y.rentAt(c,al[z])then al[z]=j end
if not rU or c3<rU then rU=c3 end
end
end
return al,rU
end
function y.land(c)return a.px(4000+y.scan(c).res*2)end
function y.spot(c,j)return 100 end
y.price=zCc(5689);
y.fix=zCc(5690);
function y.cost(c,g)return ag.cost(g)end
y.yield=zCc(5691);
local hI=zCc(3846);
local bI=zCc(3847);
local GG=zCc(3861);
y.build=zCc(3862);
y.close=zCc(2305);
y.settle=zCc(3848);
y.leave=zCc(3863);
local function lq(c,g,bK)if g.id=='clinic'and c.projects and(c.projects.clinic or c.projects.gift)then bK=math.max(bK,g.pop)end
if g.cat=='home'or g.cat=='prod'then return nil end
if g.from>a.year()or bK<g.pop then return 0 end
if g.need=='rail'and not y.rail(c)then return 0 end
if g.need=='water'and J.around(c,'w')==0 then return 0 end
local k=1+(g.per>0 and(bK-g.pop)//g.per or 0)return k>g.max and g.max or k
end
local F1=zCc(3864);
local A9=zCc(3865);
local BK=zCc(5692);
local function at(c,o,u)
local z,aB=c.id,a.pay
local hd,e5,fz={z,'folk'},{z,'biz'},{z,'gov'}if o.jobs==0 then return end
local bj=a.Towns
local AX,AW,we=o.pub*u//o.jobs,o.prod*u//o.jobs,o.trade*u//o.jobs
local e6=u*500
if e6>c.folk then e6=c.folk>0 and c.folk or 0 end
local Fu=(o.n[ag.by.farm]or 0)*ag.list[ag.by.farm].jobs+(o.n[ag.by.fishery]or 0)*ag.list[ag.by.fishery].jobs
local pt=Fu*u//o.jobs*1500
local mz=o.res*80
if mz>e6*2//5 then mz=e6*2//5 end
if pt>mz then pt=mz end
aB(hd,e5,pt,'food')
local dd=bj and bj.market(c)or 100
aB('world',e5,(AW*1500-pt)*dd//100,'export')aB(e5,hd,(u-AX)*620,'wages')aB(fz,hd,AX*620,'wages')local yv=bj and bj.tax(c)or 10
aB(hd,fz,u*620*yv//100,'tax')aB(e5,fz,(AW*400+we*200)*yv//100,'tax')
local gc=bj and bj.stateAcc and bj.stateAcc(c)if gc then aB(hd,gc,u*620*bj.ntax(c)//100,'state')end
e6=e6-pt
local bh=e6*13//20
if bh>we*2000 then bh=we*2000 end
bh=bh*(bj and bj.trade and bj.trade(c)or 100)//100
aB(hd,e5,bh,'trade')
aB(hd,'world',e6-bh,'import')aB(fz,'world',o.halls*200,'upkeep')aB(e5,'world',o.shops*150,'upkeep')if c.gov<0 then
if gc and bj.canLend(c,-c.gov)then aB(gc,fz,-c.gov,'subsidy')else aB('world',fz,-c.gov,'subsidy')end
end
if c.biz<0 then aB('world',e5,-c.biz,'credit');c.red=(c.red or 0)+1 end
local an=o.res*2500+100000
if c.gov>an then aB(fz,gc or'world',c.gov-an,'remit')end
an=o.jobs*3000+50000
if c.biz>an then aB(e5,'world',c.biz-an,'dividend')end
an=o.res*1500+10000
if c.folk>an then aB(hd,'world',c.folk-an,'savings')end
end
local vN=zCc(5155);
local xD=zCc(3866);
function y.week(c,dS)local h7=false
local gQ=y.scan(c).res>0 and not(a.Towns and a.Towns.gone(c))for j=1,#c.plots do
local f=c.plots[j]local co=f>>6&3
local aN=a.st.self
if co==s3 and not(aN and aN.t==c.id and aN.i==j and y.ownerOf(f)==2)then
local bm=iX(f)-1
if bm<=0 then
c.plots[j]=bq(f&63,g7,0,y.ownerOf(f),10);h7=true
if y.ownerOf(f)==2 then a.news(ag.list[f&63].cap>0 and{'01z','01z'}or{'41V','41V'},c.id)
elseif not dS then a.news({'01+','01+'},c.id,y.pair(c),ag.list[f&63].name)end
else c.plots[j]=f-256 end
y.touch(c)elseif co==lx and f&63>0 then
local k,bk,aN=iX(f)+1,jj(f),y.ownerOf(f)
if bk>0 and k>=12 then
c.plots[j]=bq(f&63,lx,0,aN,bk-1);y.touch(c)elseif bk==0 and k>=250 then
if aN~=2 and gQ then c.plots[j]=0;y.touch(c)end
else c.plots[j]=f+256 end
end
end
local o=y.scan(c)local r,u,C=y.labour(c)c.emp=u
if not dS then at(c,o,u)end
if r>C then
local jn=r-C-(dS and 0 or r//20)if jn>0 then y.leave(c,dS and jn*5//2 or jn*5//8+1);h7=true end
elseif C>r then
local bW=(C-r)*5//2+1
local fe=o.cap-o.res-(o.cap//12+2)local wh=0
while fe<bW and wh<(dS and 40 or 1)do
wh=wh+1
local ad=xD(c,o,dS,fe)if not ad then break end
fe=fe+ad
o=y.scan(c)h7=true
end
local lJ=bW<fe and bW or fe
if lJ<0 then lJ=0 end
lJ=lJ*(y.pull and y.pull(c)or 100)//100
if not dS and lJ>o.res//40+3 then lJ=o.res//40+3 end
if lJ>0 and y.settle(c,lJ)>0 then h7=true end
end
o=y.scan(c)if o.cap-o.res<o.cap//12+2 and xD(c,o,dS,o.cap-o.res)then h7=true end
o=y.scan(c)if not dS and o.cap-o.res>o.cap//4 and(a.st.day//7+c.id)%4==0 then
for Q=1,5 do
local j=(o.n[Q]or 0)>0 and BK(c,Q,true)
if j and o.cap-o.res-ag.list[Q].cap>o.cap//5 then y.close(c,j,'empty');h7=true;break end
end
end
if not dS and o.res>0 and not y.has(c,'food')and(o.n[ag.by.farm]or 0)+(o.up[ag.by.farm]or 0)==0 then
if vN(c,ag.by.farm)or y.build(c,ag.by.farm)then h7=true end
end
local aQ,as=1,#ag.list
if not dS then c.turn=c.turn%#ag.list+1;aQ,as=c.turn,c.turn end
for Q=aQ,as do
local g=ag.list[Q]local dG=lq(c,g,o.res)if dG then
local cw=o.n[Q]or 0
local e4=cw+(o.up[Q]or 0)if dG>e4 then
local ap=y.cost(c,g)
local aA=g.pub and'gov'or'biz'if dS then
if y.build(c,Q,true)then h7=true end
elseif vN(c,Q)then
a.pay({c.id,aA},'world',c[aA]>ap//4 and ap//4 or 0,'repair');h7=true
elseif g.pub and c.gov>=ap//2 then
if y.build(c,Q)then
a.pay('world',{c.id,'gov'},ap//2,'grant');a.pay({c.id,'gov'},'world',ap,'build');h7=true
end
elseif not g.pub and c[aA]>=ap then
if y.build(c,Q)then a.pay({c.id,aA},'world',ap,'build');h7=true end
end
elseif cw>0 and lq(c,g,o.res*5//4)<cw then
local j=BK(c,Q)if j then
y.close(c,j,'few')if not dS then a.news({'01-','01-'},c.id,y.pair(c),g.name)end
h7=true
end
end
o=y.scan(c)end
end
return h7
end
y.year=zCc(5693);
y.found=zCc(3849);

Sim.coldEnv[2308]=function()return a,bq,iX,jj,lx,y end
Sim.coldEnv[3844]=function()return A9,F1,GG,J,a,ag,bI,bg,bq,g7,hI,i8,iX,jj,lx,s3,sv,vN,y end
Sim.coldEnv[5124]=function()return bq,g7,i8,jj,lx,y end
Sim.coldEnv[5636]=function()return J,a,ag,bg,g7,i8,iX,jj,lx,sv,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y=a.L,a.K,a.W,a.Town
local E={}a.Hero=E
local W=a.clamp
E.CAUSE={hunger={'022','022'},cold={'023','023'},ill={'024','024'},age={'025','025'},work={'026','026'},
gloom={'027','027'},tired={'028','028'},}function E.age()local b=a.st.hero;return b.age0+(a.st.day-b.day0)//336 end
function E.top()local i=E.age()local an=i<=50 and 100 or W(100-(i-50)*3//2,30,100)if a.BodyParts and a.BodyParts.get(a.st.hero,'lungs')>=1 and an>90 then an=90 end
return an
end
function E.town()return a.st.towns[a.st.hero.town]end
function E.fx(ar,aR)local b=a.st.hero
for g,v in pairs(ar)do
local an=g=='health'and E.top()or 100
if g=='health'and v<0 and a.st.level==1 and v>-100 then v=-math.max(1,-v*3//4)end
local w=W(b[g]+v,0,an)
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
function E.tire(k,he)if k<=0 then return k end
local v=E.q(2)+(he and E.q(1)or 0)local b=a.st.hero
if he and a.BodyParts.works(b,'legs')>=1 and not(b.things and b.things[15])then k=k*3//2 end
return math.max(1,k*(10-v)//10)end
function E.name(b)b=b or a.st.hero
if b.name then return b.name end
if not b.n then return d(-149)end
return a.People.name({f=b.sex==2,n=b.n,s=b.s})end
E.new=zCc(3867);
function E.rumour(c)local al,fe
for B,n in ipairs(J.roadsOf(c.id))do
local p=a.st.towns[n[1]==c.id and n[2]or n[1]]local r,B,C=y.labour(p)local k=C-r+#E.vacancies(p)if k>(fe or 0)then al,fe=p,k end
end
return al
end
local xq={60,25,10,5}local function AN(g,bT)local N=0
for o in g.tiers:gmatch('%d')do N=N+xq[tonumber(o)]end
local k=g.jobs*xq[bT]//N
return k>0 and k or 1
end
function E.pay(c,bT,bq)local k=y.wage(c,ag.tier[bT].pay)
if bq and a.Work and a.Work.payPct then k=k*a.Work.payPct(c,bq,bT)//100 end
return k
end
function E.post(b)local X=a.st.civ and a.st.civ.of
if X and a.st.towns[X.c]then return a.F(d(-150),y.name(a.st.towns[X.c]))end
local C=b.job
if C then return a.Work.title(a.st.towns[C.town],C.plot,C.tier)end
end
function E.works(b)return b.job~=nil or(a.st.civ and a.st.civ.of)~=nil end
E.leads=zCc(5641);
E.vacancyKey=zCc(5642);
E.nextTier=zCc(5694);
function E.vacancies(c)
local q,F=a.st,{}local o=y.scan(c)if o.vacWeek==q.day//7 then return o.vac end
o.vac,o.vacWeek=F,q.day//7
local r,B,C=y.labour(c)local g2=q.day//7
for j=1,#c.plots do
if y.isOpen(c,j)then
local g=y.at(c,j)if g.jobs>0 then
for o in g.tiers:gmatch('%d')do
local bT=tonumber(o)local eU=bT==4 and 2+AN(g,bT)//2 or 4+AN(g,bT)*(C>r and 6 or 2)if eU>90 then eU=90 end
if a.hash(q.seed,g2,c.id*1000+j,bT)%100<eU then F[#F+1]={plot=j,tier=bT}end
end
end
end
end
return F
end
local DK,DL=8*336,50
E.unfit=zCc(5643);
E.hire=zCc(5695);
E.tax=zCc(5644);
local k9=zCc(5696);
E.employer=zCc(5697);
E.boss=zCc(5698);
E.wage=zCc(5699);
E.settle=zCc(5700);
E.held=zCc(5701);
E.lose=zCc(5702);
E.closed=zCc(2306);
E.illNews={'02R','02R'}E.medicate=zCc(2307);
local function Ji(b)local T=b.job
if T then
local ek,jL=E.settle(T)if ek then
a.news({'02S','02S'},b.town,a.money(ek),a.money(jL))
end
if T.miss>=3 then E.lose({'02T','02T'})else T.miss=0 end
end
end
local Jl=zCc(2308);
function E.night(b8)local q,b=a.st,a.st.hero
if b.prom and a.Secret then a.Secret.arrival()end
local uR=b8~='street'local FY=b.health
local ir=a.weekday()if b.job and ir<=6 and b.did.shift~=q.day and not b.ill and b8~='ward'then b.job.miss=b.job.miss+1 end
local u7=0
while u7<2 and b.stock>0 and b.food<=75 do b.stock=b.stock-1;b.food=W(b.food+35,0,100);u7=u7+1 end
E.fx({food=-40,mood=-2,clean=-10})if b8=='home'and b.clean<60 then b.clean=60 end
b.energy=b8=='street'and(a.winter()and 40 or 60)or b8=='friend'and 90 or 100
if b.food<=0 then
E.fx({health=-5,mood=-5},'hunger')a.news({'02a','02a'},b.town)elseif b.food<30 then
a.news({'02b','02b'},b.town)
end
if b8=='street'then
E.fx({health=a.winter()and-6 or-2,mood=-6},'cold')a.news(a.winter()and{'02c','02c'}or{'02d','02d'},b.town)
end
if b.traits and b.traits.shell then E.fx({mood=-1})end
if b.mood<15 then E.fx({health=-1},'gloom')end
local cP=b.ill
if cP then
cP.days=cP.days+1
if cP.sev==1 then
E.fx({health=-2},'ill')if uR and b.food>0 and cP.days>=cP.len then
b.ill=nil
a.news({'02e','02e'},b.town)
elseif cP.days>cP.len+3 and a.rnd(100)<=15 then
cP.sev=2
a.news({'02f','02f'},b.town)end
else
E.fx({health=-4},'ill')local vJ=3
if q.level~=3 and not y.has(E.town(),'heal2')then
vJ=vJ+(q.level==1 and 3 or 1)+math.max(0,E.q(2))//2
end
if uR and b.food>=40 and a.rnd(100)<=vJ then
cP.sev,cP.len=1,cP.days+5
a.news({'02g','02g'},b.town)
end
end
if b.energy>60 then b.energy=60 end
else
local a9=4
if b.food<30 then a9=a9*2 end
if b8=='street'and a.winter()then a9=a9*4 end
if b.clean<20 then a9=a9*2 end
if E.age()>60 then a9=a9*2 end
a9=a9*(8-E.q(6))//8
if a.BodyParts.get(b,'lungs')>=1 then a9=a9*(a.BodyParts.get(b,'lungs')+1)end
if a.rnd(1000)<=a.risk(a9)then
b.ill={sev=1,days=0,len=4+a.rnd(4)}a.news(E.illNews,b.town)elseif uR and b.food>=40 then E.fx({health=2})end
end
if b.health>E.top()then b.health=E.top()end
q.day,q.min=q.day+1,0
b.lostDay=FY-b.health
local _=q.day
if _%7==6 then Ji(b)end
if _%7==0 then Jl(b)end
for z,c in ipairs(q.towns)do if z%7==_%7 then y.week(c)end end
if _%336==0 then E.newYear()end
if a.People then a.People.day()end
if _%7==0 then a.fire('week')end
a.fire('night',b8)
for g,w in pairs(b.hurt)do b.hurt[g]=w-(w+9)//10 end
if b.health<=0 then E.die()end
end
E.newYear=zCc(5703);
E.die=zCc(5704);

Sim.coldEnv[2309]=function()return E,a,ag,y end
Sim.coldEnv[3845]=function()return E,a end
Sim.coldEnv[5637]=function()return DK,DL,E,J,a,ag,d,k9,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah=a.L,a.F
local E=a.Hero
local cM={}a.BodyParts=cM
local tn={{id='eyes',n={'02i','02i'},lv={{'02j','02j'},{'02k','02k'},{'02l','02l'},{'02m','02m'}},st={{},{},{6,2},{6,3}},aid={2,{'02n','02n'}}},
{id='ears',n={'02o','02o'},lv={{'02p','02p'},{'02q','02q'},{'02r','02r'}},st={{},{},{}},aid={2,{'02s','02s'}}},{id='arms',n={'02t','02t'},lv={{'02u','02u'},{'02v','02v'},{'02w','02w'}},st={{},{3,1},{1,2,3,2}},aid={2,{'02x','02x'}}},
{id='legs',n={'02y','02y'},lv={{'02u','02u'},{'02z','02z'},{'02+','02+'}},st={{},{3,1},{3,2,2,1}},aid={2,{'02-','02-'}}},{id='back',n={'030','030'},lv={{'031','031'},{'032','032'}},st={{},{}}},
{id='lungs',n={'033','033'},lv={{'02u','02u'},{'034','034'},{'035','035'}},st={{},{},{2,1}}},{id='heart',n={'036','036'},lv={{'037','037'},{'038','038'}},st={{},{}}},{id='stomach',n={'039','039'},lv={{'03A','03A'},{'03B','03B'}},st={{},{}}},
{id='appendix',n={'03C','03C'},lv={{'03D','03D'},{'03E','03E'}},st={{},{}}},}local h2={}for j,f in ipairs(tn)do h2[f.id]=f end
cM.PARTS=tn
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
local function a3(z)return h2[z]end
function cM.get(b,z)return ac(b)[z]or 0 end
function cM.works(b,z)local w=cM.get(b,z)local f=a3(z)if w>0 and f.aid and b.aid and b.aid[z]and w<=f.aid[1]then return 0 end
return w
end
cM.set=zCc(5705);
cM.give=zCc(5706);
function cM.name(z)return a3(z).n end
cM.word=zCc(5707);
local Dq={see={'03F','03F'},hear={'03G','03G'},
arm={'03H','03H'},leg={'03I','03I'},back={'03J','03J'},lungs={'03K','03K'},heart={'03L','03L'},
}local function am(g)return a.T(Dq[g])end
cM.able=zCc(5645);
function cM.marked(b)ac(b)for B,z in ipairs({'eyes','ears','arms','legs'})do if cM.works(b,z)>=(z=='eyes'and 2 or 1)then return true end end
return false
end
cM.lines=zCc(2601);
local D8={{'drive',{'03M','03M'}},{'cycle',{'03N','03N'}},{'heavy',{'03O','03O'}},
{'army',{'03P','03P'}},{'fight',{'03Q','03Q'}},{'see',{'03R','03R'}}}function cM.closed(b)local F={}for B,r in ipairs(D8)do if cM.able(b,r[1])then F[#F+1]=a.T(r[2])end end
return table.concat(F,', ')
end
local function eU(k)return a.rnd(1000)<=k end
local CY={mine=true,plant=true,factory=true,sawmill=true}a.on('year',zCc(5708))a.on('week',function()local b=a.st and a.st.hero
if not b or b.dead or b.ill or b.jail or not a.winter()then return end
local i,z1=E.age(),cM.get(b,'lungs')local a9=3*(z1+1)*(i>=65 and 4 or i<=5 and 2 or 1)*(b.home and 1 or 3)if a.rnd(10000)>a9 then return end
b.ill={sev=2,days=0,len=10,k='pneu'}E.fx({health=-math.min(12,math.max(0,b.health-10))},'ill')a.news({'03V','03V'},0)if z1==0 and a.rnd(10)==1 then cM.set(b,'lungs',1)end
end)cM.aids=zCc(5377);
cM.PARTS_WORD=zCc(5709);

Sim.coldEnv[2566]=function()return a,cM,tn end
Sim.coldEnv[5382]=function()return a,cM,d end
Sim.coldEnv[5638]=function()return CY,E,a,a3,ac,am,cM,eU,h2 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,E,y=a.L,a.F,a.Hero,a.Town
local W,M,P=a.clamp,math.min,math.max
local aV={}a.Self=aV
local qJ={honest='crook',crook='honest',kind='cruel',cruel='kind',brave='coward',coward='brave',generous='greedy',greedy='generous',
diligent='lazy',lazy='diligent',careful='reckless',reckless='careful',loyal='faithless',faithless='loyal',modest='vain',vain='modest'}aV.OPP=qJ
aV.mark=zCc(4865);
function aV.good()return aV.trail('kind')+aV.trail('generous')end
local tb=10
aV.far=zCc(5646);
a.on('night',function()local b=a.st and a.st.hero
if b and not b.dead and not(b.arr and b.arr[1]==b.town)then b.arr={b.town,a.st.day}end
end)function aV.trail(g)local c=a.st.hero.trail or{};return(c[g]or 0)-(c[qJ[g]]or 0)end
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
local function jQ(b)local r=0
for B,i in ipairs(aV.assets(b))do r=r+i[2]end
local cu=a.st.px or 10000
return r//100*10000//cu
end
aV.wealth=jQ
local h0={}function aV.class(b)b=b or a.st.hero
if h0.day~=a.st.day or h0.cash~=b.cash or h0.bank~=b.bank or h0.h~=b then h0.day,h0.cash,h0.bank,h0.h,h0.w=a.st.day,b.cash,b.bank,b,jQ(b)end
local r=h0.w
return r<20 and 1 or r<150 and 2 or r<2000 and 3 or r<10000 and 4 or 5
end
local er={day=-1}function aV.tags(b)b=b or a.st.hero
local q=a.st
if er.day==q.day and er.h==b and er.cash==b.cash then return er.t end
local c,di={},a.BodyParts
local gL=aV.class(b)c.destitute,c.poor,c.rich,c.wealthy=gL==1,gL<=2,gL==5,gL>=4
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
local gh=b.fame and b.fame[b.town]or 0
c.famous,c.unknown,c.notorious=gh>=50,gh<10 and gh>-10,gh<=-30
local cG=b.traits or{}c.record,c.foreign,c.veteran,c.scarred,c.shell=cG.record and true or false,cG.foreign and true or false,(q.mil and q.mil.vet)and true or false,cG.scar and true or false,cG.shell and true or false
if di then
c.lame=di.works(b,'legs')>=1
c.blind=di.get(b,'eyes')>=3
c.deaf=di.works(b,'ears')>=2
c.maimed=di.marked(b)end
c.sick=b.ill~=nil or b.inj~=nil
c.indebted=a.Money and a.Money.owed and a.Money.owed()>0 or false
local i=E.age()c.young,c.old=i<25,i>=60
c.woman=b.sex==2
local rV,dK=false,false
for B,f in ipairs(b.pp or{})do if f.mate then rV=true end end
dK=q.fam and q.fam.kids and#q.fam.kids>0 or false
c.married,c.parent=rV,dK
local p=E.q
c.strong,c.weak=p(1)>=2,p(1)<=-2
c.sharp,c.slow=p(4)>=2,p(4)<=-2
c.charming,c.plain=p(5)>=2,p(5)<=-2
c.lucky,c.unlucky=p(6)>=2,p(6)<=-2
c.dirty=(b.clean or 50)<30
c.dressed=(b.dress or 0)>50
for B,g in ipairs({'honest','kind','brave','generous','diligent','careful','loyal','modest'})do
local w=aV.trail(g)c[g],c[qJ[g]]=w>=2,w<=-2
end
if a.Perks then for g in pairs(b.perks or{})do c['pk_'..g]=true end end
local jN=b.tm and b.tm.have
if jN then for g in pairs(jN)do c['te_'..g]=true end end
er.day,er.h,er.cash,er.t=q.day,b,b.cash,c
return c
end
function aV.is(c0)return aV.tags()[c0]and true or false end
function aV.touch()er.day=-1;h0.day=-1 end
local y7=zCc(3868);
a.on('begin',y7);a.on('clear',y7)aV.regardParts=zCc(5647);
aV.regard=zCc(5648);
function aV.meetWord(n)local j=W(n,-3,3)+4
return(d(-242)):match(('[^|]*|'):rep(j-1)..'([^|]*)')
end
aV.lean=zCc(4866);
aV.fame=zCc(4867);
local function ma(g,b)if g=='age'then return E.age()elseif g=='regard'then return aV.regard()elseif g=='class'then return aV.class(b)elseif g=='fame'then return b.fame and b.fame[b.town]or 0
elseif g=='edu'then return b.edu or 0 elseif g=='tier'then return b.job and b.job.tier or 0
elseif g=='cash'then aV.class(b);return h0.w
elseif g:sub(1,6)=='trail.'then return aV.trail(g:sub(7))elseif g:sub(1,2)=='n.'then return a.Check.n(g:sub(3))elseif g:sub(1,3)=='sk.'then return a.Check.sk(g:sub(4))elseif g:sub(1,4)=='rep.'then return a.Rep and a.Rep.get(g:sub(5))or 0
elseif g=='yrs'then return b.arr and b.arr[1]==b.town and(a.st.day-b.arr[2])//336 or 0
elseif g=='skill'then return b.skill or 0
elseif g=='kids'then return a.st.fam and a.st.fam.kids and#a.st.fam.kids or 0
elseif g:match('^s%d$')then return b.stats[tonumber(g:sub(2))]or 0 end
return 0
end
local function IP(l,b,c)local g,cD,k=l:match('^([%w%.]+)([<>=]+)(%-?%d+)$')if g then
local w,A=ma(g,b),tonumber(k)if cD=='>='then return w>=A elseif cD=='<='then return w<=A elseif cD=='>'then return w>A elseif cD=='<'then return w<A end
return w==A
end
if l:sub(1,1)=='!'then return not c[l:sub(2)]end
return c[l]and true or false
end
function aV.match(gF)if not gF or gF==''then return true end
local b=a.st.hero
local c=aV.tags(b)for l in gF:gmatch('%S+')do if not IP(l,b,c)then return false end end
return true
end
function aV.weight(gF)if not gF or gF==''then return 100 end
local r=100
for a3 in gF:gmatch('%S+')do
local bk,dZ=a3:match('^(.-):(%d+)$')if bk and aV.match((bk:gsub('&',' ')))then r=r*tonumber(dZ)//100 end
end
return r
end
local wE=a.data(1,0,88,"|b_dog:01|b_gas:02|b_river:03|b_mush:04|b_roof:05|b_bone:06|house_mice:07|house_wall:08|house_leak:08|house_guests:09|house_lodger:0A|house_orchard:0B|req_1:0C|req_2:0D|req_3:0E|req_4:0F|req_5:0G|req_6:0H|pal_fish:0I|pal_drink:0J|pal_blood:0K|pal_alibi:0L|pal_money:0M|pal_wed:0N|pal_bet:0O|pal_word:0P|pal_home:0Q|wk_e1:0R|wk_e2:0S|wk_e3:0T|wk_e4:0U|wk_e5:0V|wk_e6:0W|wk_e7:0X|wk_e8:0Y|wk_e9:0Z|wk_j1:0a|wk_j2:0b|wk_j3:0c|wk_j4:0d|clash_3:0e|clash_4:0f|clash_5:0g|clash_6:0h|clash_7:0A|clash_8:0i|en_10:0j|en_11:0k|en_12:0l|en_13:0m|en_14:0A|en_15:0n|en_16:0o|en_17:0p|en_18:0q|en_19:0r|en_20:0s|en_21:0t|s_blind:0u|s_lame:0v|s_deaf:0w|s_rich:0x|s_ball:0y|s_bread:0z|s_shoes:0+|s_papers:0-|s_record:10|s_trusted:11|s_fence:12|s_seat:13|s_vet:14|s_scar:15|s_famous:16|s_notor:17|s_letters:18|s_lecture:19|s_woman:1A|s_young:1B|s_kids:1C|s_spouse:1D|s_owed:1E|s_night:1F|d_wallet:1G|d_old:1H|d_class:1I|q_debtor:1J|fk_fire:1K|fk_sign:1L|fk_med:1M|fk_card:1N|fk_door:1O")aV.AFF=wE
aV.choose=zCc(5169);
aV.need=zCc(3376);
aV.deed=zCc(4868);
local w7={health={'03r','03r'},energy={'03s','03s'},food={'03t','03t'},mood={'03u','03u'},fame={'03v','03v'},skill={'03w','03w'},stock={'03x','03x'},trust={'03y','03y'},
cond={'03z','03z'},clean={'03+','03+'},rec={'03-','03-'}}local function oz(k)return(k>0 and' +'or' ')..k end
aV.apply=zCc(2309);
aV.words=zCc(3602);

Sim.coldEnv[2311]=function()return E,M,P,W,a,aV,d,oz,w7,y end
Sim.coldEnv[3335]=function()return a,aV,ah,d end
Sim.coldEnv[3591]=function()return a end
Sim.coldEnv[3847]=function()return er,h0 end
Sim.coldEnv[4871]=function()return P,W,a,aV,qJ end
Sim.coldEnv[5127]=function()return a,aV,wE end
Sim.coldEnv[5639]=function()return E,W,a,aV,d,tb end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,aV=a.L,a.Hero,a.Self
local W,M,P=a.clamp,math.min,math.max
local bp={}a.Check=bp
bp.cnt=zCc(4869);
function bp.n(g)local o=a.st.hero.cnt;return o and o[g]or 0 end
bp.SK={{'talk',{'042','042'},'market shop store bank offices townhall'},{'trade',{'043','043'},'market shop store inn'},{'lead',{'044','044'},''},{'med',{'045','045'},'clinic hospital pharmacy'},
{'surv',{'046','046'},'farm fishery sawmill'},{'fight',{'047','047'},'police'},{'shoot',{'048','048'},'police'},{'sneak',{'049','049'},''},{'probe',{'04A','04A'},'police court paper'},
{'speech',{'04B','04B'},'theatre club paper court school'},{'money',{'04C','04C'},'bank offices'},{'manage',{'04D','04D'},''},{'build',{'04E','04E'},'workshop sawmill'},{'cook',{'04F','04F'},'tavern cafe restaurant inn'},
{'drive',{'04G','04G'},'depot station port'},{'teach',{'04H','04H'},'school college university library'},{'mind',{'04I','04I'},'hospital church'},{'law',{'04J','04J'},'court townhall police'},{'eng',{'04K','04K'},'factory plant mine workshop fire'},
}bp.SKBY={}for j,l in ipairs(bp.SK)do bp.SKBY[l[1]]=j end
function bp.sk(z)local c=a.st.hero.sk;return c and c[z]or 0 end
bp.cap=zCc(4870);
bp.learn=zCc(4871);
local Dh={{'04L','04L'},{'04M','04M'},{'012','012'},{'04N','04N'},{'04O','04O'},{'04P','04P'}}bp.level=zCc(5176);
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead or q.day%28>=7 then return end
local C=b.job
local c=C and q.towns[C.town]local g=c and a.Town.at(c,C.plot)if g then
for B,l in ipairs(bp.SK)do if(' '..l[3]..' '):find(' '..g.id..' ',1,true)then bp.learn(l[1],2)end end
if C.tier>=3 then bp.learn('lead',2);bp.learn('manage',2)end
end
if not b.home then bp.learn('surv',2);bp.cnt('street')end
if b.car or b.cars then bp.learn('drive',1)end
end)bp.SEC={{'04Q','04Q'},{'04R','04R'},{'04S','04S'},{'04T','04T'},
{'04U','04U'},{'04V','04V'},{'04W','04W'},}bp.q=zCc(4669);
bp.qName=zCc(4872);
local gu={tired={'04X','04X'},hurt={'04Y','04Y'},ill={'024','024'},low={'04Z','04Z'},
skill={'03w','03w'},trade={'04a','04a'},years={'04b','04b'},hard={'04c','04c'},easy={'04d','04d'},body={'04e','04e'},feat={'04f','04f'},them={'04g','04g'},friend={'04h','04h'}}
bp.PART=gu
bp.odds=zCc(4873);
bp.word=zCc(4874);
local Gc=zCc(4875);
bp.roll=zCc(4876);
local DC={[2]={'04r','04r'},[1]={'04s','04s'},[0]={'04t','04t'},[-1]={'04u','04u'},[-2]={'04v','04v'}}
bp.say=zCc(4877);

Sim.coldEnv[4616]=function()return E,W,a,aV,bp end
Sim.coldEnv[4872]=function()return DC,E,Gc,M,P,W,a,aV,bp,d,gu end
Sim.coldEnv[5128]=function()return Dh,a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aV,bp=a.L,a.Self,a.Check
local jY={}a.Perks=jY
jY.LIST=a.data(89,36,36,nil)jY.has=zCc(4670);
jY.bonus=zCc(4878);
function jY.week()local q=a.st
local b=q.hero
if not b or b.dead then return end
b.perks=b.perks or{}if aV.is('married')then bp.cnt('famweeks')end
for j=1,jY.LIST.n do
local u=jY.LIST:get(j)local cL,zy=b.perks[u[1]],aV.match(u[5])
if not cL and zy then
b.perks[u[1]]=q.day
aV.touch()if a.Press then a.Press.note('life',u[7]and{'06f','06f'}or{'06g','06g'},0,u[2],u[4])end
elseif cL and u[7]and not zy then
b.perks[u[1]]=nil
aV.touch()if a.Press then a.Press.note('life',{'06h','06h'},0,u[2])end
end
end
end
a.on('week',jY.week)local HY=bp.roll
bp.roll=zCc(4879);
local b3
a.on('week',function()local b=a.st.hero
if not b or b.dead then return end
local gL=aV.class(b)
if b3 and b3>=3 and gL==1 then bp.cnt('ruin');bp.cnt('crisis')end
if(b.health or 100)<25 and a.st.day-(b.crisisDay or-999)>336 then b.crisisDay=a.st.day;bp.cnt('crisis')end
b3=gL
end)a.on('begin',function()b3=nil end);a.on('clear',function()b3=nil end)
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead or q.day%28>=7 then return end
local Bk=b.cnt and b.cnt.sh0
if Bk and b.job then
local k=(b.shifts or 0)-Bk
if k>=22 then aV.mark('diligent')elseif k<8 then aV.mark('lazy')end
end
b.cnt=b.cnt or{}b.cnt.sh0=b.shifts or 0
end)
Sim.coldEnv[4617]=function()return a end
Sim.coldEnv[4873]=function()return HY,a,jY end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aV,y=a.L,a.Self,a.Town
local W=a.clamp
local d4={}a.Rep=d4
d4.G={'workers','biz','police','crime','gov','intel','army','med','church','press'}d4.NAME={workers={'06i','06i'},biz={'06j','06j'},police={'06k','06k'},crime={'06l','06l'},
gov={'06m','06m'},intel={'06n','06n'},army={'06o','06o'},med={'06p','06p'},church={'06q','06q'},press={'06r','06r'}}d4.GIVES={workers={'06s','06s'},biz={'06t','06t'},
police={'06u','06u'},crime={'06v','06v'},gov={'06w','06w'},intel={'06x','06x'},
army={'06y','06y'},med={'06z','06z'},church={'06+','06+'},press={'06-','06-'}}local jV={farm='workers',fishery='workers',sawmill='workers',mine='workers',workshop='workers',factory='workers',plant='workers',
station='workers',depot='workers',port='workers',fire='workers',bath='workers',park='workers',stadium='workers',market='biz',shop='biz',store='biz',tavern='biz',cafe='biz',restaurant='biz',inn='biz',bank='biz',offices='biz',police='police',court='gov',townhall='gov',post='gov',school='intel',college='intel',university='intel',library='intel',
theatre='intel',cinema='intel',club='intel',clinic='med',hospital='med',pharmacy='med',church='church',paper='press'}function d4.of(Gf)return jV[Gf]end
d4.at=zCc(4104);
function d4.get(t)local n=a.st.hero.rep;return n and n[t]or 0 end
d4.add=zCc(2310);
local CU={honest={'police',1,'crime',-1},crook={'police',-2,'crime',2,'biz',-1},kind={'church',2,'workers',1},cruel={'workers',-2,'church',-2,'crime',1},brave={'army',1,'workers',1},coward={'army',-2},
generous={'church',2,'workers',1},greedy={'workers',-1,'church',-1,'biz',1},diligent={'biz',1,'workers',1},lazy={'biz',-1},loyal={'workers',1},faithless={'workers',-2,'biz',-1},modest={'church',1},vain={'intel',-1}}local GH=aV.mark
aV.mark=zCc(4880);
a.on('week',zCc(2311))d4.word=zCc(4656);
d4.hire=zCc(5667);

Sim.coldEnv[2314]=function()return W,a,aV,d4 end
Sim.coldEnv[4106]=function()return jV,y end
Sim.coldEnv[4618]=function()return d end
Sim.coldEnv[4874]=function()return CU,GH,d4 end
Sim.coldEnv[5642]=function()return a,d4 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E=a.L,a.K,a.W,a.Town,a.Hero
local V={list={},by={}}a.A=V
local t9={__index={mins=0,cost=0,tire=0,from=0,to=a.DAY+1}}local function aI(z,eG,ab,c)if V.by[z]then error('duplicate id '..z)end
c.id,c.cat,c.name=z,eG,ab
setmetatable(c,t9)V.list[#V.list+1]=c
V.by[z]=c
return c
end
V.register=aI
V.CATS={{'food',{'077','077'}},{'rest',{'078','078'}},{'care',{'079','079'}},{'study',{'07A','07A'}},{'deal',{'07B','07B'}}}function V.place(i,j)
local c=E.town()if not i.tag then return 0 end
if j then
if not y.isOpen(c,j)then return end
for c0 in(y.at(c,j).tags or''):gmatch('%S+')do if c0==i.tag then return j end end
return
end
return y.find(c,i.tag)[1]end
a.medCost=zCc(3589);
local function lK(i,c,j)local o=type(i.cost)=='function'and i.cost(c,j)or i.cost
if not o or o<=0 then return o end
o=a.px(o)if i.cat=='care'and i.id~='cure'then return a.medCost(o)end
return o
end
V.costOf=lK
function V.start(i)local A=a.st.min;return A<i.from and i.from or A end
function V.can(i,j,h)local q,b,c=a.st,a.st.hero,E.town()if b.dead then return d(-460),'other'end
local bq=V.place(i,j)if not bq then return d(-461),'place'end
if i.home and not(b.home and b.home.town==c.id and y.isOpen(c,b.home.plot))then return d(-462),'place'end
if i.job and not(b.job and b.job.town==c.id and y.isOpen(c,b.job.plot))then return d(-463),'place'end
if i.week and a.weekday()==7 then return d(-464),'hours'end
local ff=V.start(i)if ff>=i.to and i.late then return a.T(i.late),'hours'end
if ff>=i.to then return a.F(d(-465),a.clock(i.to)),'hours'end
if ff+i.mins>a.DAY then return d(-466),'time'end
local ap=lK(i,c,bq)if b.cash<ap then return a.F(d(-256),a.money(ap)),'cash'end
if b.energy<E.tire(i.tire,i.id=='shift'and b.job and b.job.tier==1)then return d(-467),'tired'end
if i.once and b.did[i.id..(i.tag and bq or'')]==q.day then return d(-468),'other'end
if i.need and a.Self then
local am=a.Self.need(i.need)if am then return am,'other'end
end
if i.test then
local am=i.test(b,c,bq,h)if am then return am,'other'end
end
end
function V.run(i,j,h)local am,Q=V.can(i,j,h)if am then return false,am,Q end
local q,b,c=a.st,a.st.hero,E.town()local bq=V.place(i,j)local ap=lK(i,c,bq)q.min=V.start(i)+i.mins
if ap>0 then
local g=bq>0 and y.at(c,bq)a.pay('hero',{c.id,g and g.pub and'gov'or'biz'},ap,i.id)
end
if i.tire>0 then b.energy=b.energy-E.tire(i.tire,i.id=='shift'and b.job and b.job.tier==1)end
if i.fx then a.Self.apply(i.fx,{floor=0})end
if i.once then b.did[i.id..(i.tag and bq or'')]=q.day end
local av=i.run and i.run(b,c,bq,h)or i.done and a.T(i.done)or a.T(i.name)
if a.People and not b.dead and(i.meet or i.id=='shift')and bq then
local aA=a.People.chance(c,i.job and b.job and b.job.plot or bq,i.meet and 30 or 8)if aA then av=av..' '..a.F(d(-469),a.People.name(aA))end
end
a.note(av)
return true,av
end
local C5={market=55,shop=70,store=85}aI('buy_food','food',{'07M','07M'},{tag='food',mins=30,to=720,cost=function(c,j)local g=j and j>0 and y.at(c,j);return g and C5[g.id]or 70 end,test=function(b)if b.stock>14 then return d(-471)end end,
run=function(b)b.stock=b.stock+14;return d(-472)end})aI('meal','food',{'07P','07P'},{tag='meal',mins=40,cost=18,from=120,fx={food=45,mood=3},done={'07Q','07Q'}})
aI('dine','food',{'07R','07R'},{tag='dine',mins=90,cost=60,from=360,fx={food=60,mood=10},need={rule='!dirty',regard=-2,why={'07S','07S'}},
done={'07T','07T'}})aI('coffee','food',{'07U','07U'},{tag='coffee',mins=30,cost=8,from=60,fx={energy=8,mood=4},done={'07V','07V'}})aI('snack','food',{'07W','07W'},{mins=15,
test=zCc(3377),run=zCc(3381)})aI('drink','rest',{'07a','07a'},{tag='drink',mins=90,cost=15,from=600,fx={mood=12,energy=-5},
done={'07b','07b'},meet=true})aI('movie','rest',{'07c','07c'},{tag='movie',mins=120,cost=10,from=600,fx={mood=14},done={'07d','07d'}})
aI('show','rest',{'07e','07e'},{tag='show',mins=180,cost=40,from=720,fx={mood=22},done={'07f','07f'}})aI('dance','rest',{'07g','07g'},{tag='dance',mins=150,cost=6,tire=10,from=720,fx={mood=12},
done={'07h','07h'},meet=true})aI('read','rest',{'07i','07i'},{tag='read',mins=90,week=true,to=780,fx={mood=5},run=zCc(5710)})
aI('sport','rest',{'07k','07k'},{tag='sport',mins=120,cost=4,tire=15,fx={mood=8,health=1},done={'07l','07l'}})aI('walk','rest',{'07m','07m'},{tag='walk',mins=60,fx={mood=6},done={'07n','07n'}})
aI('pray','rest',{'07o','07o'},{tag='pray',mins=60,to=720,fx={mood=6},done={'07p','07p'},meet=true})aI('stroll','rest',{'07q','07q'},{mins=60,fx={mood=3},once=true,done={'07r','07r'}})
aI('wash','rest',{'07s','07s'},{tag='wash',mins=60,cost=6,from=120,fx={mood=3},run=function(b)b.clean=100;return d(-503)end})aI('doctor','care',{'07u','07u'},{tag='heal1',mins=60,cost=40,week=true,to=720,
test=zCc(3590),
run=zCc(5711)})aI('ward','care',{'07z','07z'},{tag='heal2',cost=300,week=true,to=720,test=zCc(3591),
run=zCc(5712)})local GO=zCc(5378);
aI('medicine','care',{'083','083'},{tag='medicine',mins=20,cost=25,to=720,
test=GO,run=function(b)E.medicate(b,3)return d(-516)end})for cv=1,3 do
aI('study'..cv,'study',({{'085','085'},{'086','086'},{'087','087'}})[cv],
{tag='study'..cv,once=true})end
aI('put','deal',{'088','088'},{tag='bank',mins=20,week=true,to=660,test=zCc(3330),
run=zCc(5713)})aI('take','deal',{'08B','08B'},{tag='bank',mins=20,week=true,to=660,
test=zCc(5714),run=zCc(5715)})
aI('paper','deal',{'08E','08E'},{tag='ads',mins=20,cost=2,once=true,run=zCc(5716)})
aI('clothes','deal',{'08G','08G'},{tag='goods',mins=40,cost=250,to=720,test=zCc(5379),run=function(b)b.dress=100;return d(-530)end})
aI('letter','deal',{'08J','08J'},{tag='mail',mins=30,cost=3,week=true,to=660,test=zCc(5717),run=zCc(5718)})
aI('shift','work',{'08P','08P'},{job=true,mins=480,tire=45,to=181,once=true,late={'08Q','08Q'},test=zCc(5719),run=zCc(5720)})V.ODD=45
local oY=a.data(125,16,16,nil)local xi={'305 farm 9999','404 port 9999','304 market 9999','508 fishery 9999','607 farm 9999','608 market 9999','609 any 9999','810 farm 9999','810 market 9999','911 farm 9999','1202 port 1935','1102 station 1955','1203 fishery 9999','1103 market 9999','1202 station 9999','0 any 9999'}
V.season=zCc(3887);
aI('odd','work',{'091','091'},{tag='odd',mins=240,tire=30,to=540,once=true,test=zCc(3888),run=zCc(5889)})local px=zCc(5890);
local eT=zCc(5891);
local function lW(z,ab,c)c.rich,c.cat=true,'rest';return aI(z,'rest',ab,c)end
lW('opera',{'097','097'},{tag='show',y0=1860,mins=200,cost=1800,from=720,fx={mood=20},meet=true,
run=zCc(5892)})
lW('races',{'09A','09A'},{tag='sport',y0=1870,mins=240,cost=1600,from=600,fx={mood=10},meet=true,run=zCc(5893)})lW('waters',{'09D','09D'},{tag='wash',y0=1850,mins=300,cost=1200,fx={mood=15,health=4,energy=30},
done={'09E','09E'}})lW('portrait',{'09F','09F'},{mins=180,cost=12000,from=480,to=960,
test=zCc(5894),run=zCc(5895)})
lW('balloon',{'09I','09I'},{tag='walk',y0=1880,y1=1940,mins=180,cost=6000,from=480,to=900,run=zCc(5896)})lW('ball',{'09L','09L'},{home=true,mins=300,cost=20000,from=600,
test=zCc(5897),run=zCc(5898)})lW('fountain',{'09P','09P'},{tag='walk',mins=120,cost=480000,from=480,to=900,test=zCc(5899),
run=zCc(5900)})lW('steamer',{'09T','09T'},{tag='sea',y0=1850,mins=360,cost=3600,from=480,to=600,fx={mood=30,health=3,energy=20},meet=true,run=function()eT();return d(-606)end})
aI('dacha','rest',{'09V','09V'},{tag='train',rich=true,y0=1860,mins=60,cost=3000,to=960,test=zCc(5901),
run=function(b)b.dacha=a.year();return d(-610)end})V.shown=zCc(3378);
aI('apply','work',{'09Z','09Z'},{mins=60,week=true,to=660,test=zCc(5649),run=zCc(5668)})aI('raise','work',{'09h','09h'},{job=true,mins=30,week=true,to=660,test=zCc(5902),run=zCc(5903)})aI('quit','work',{'09m','09m'},{job=true,sure=true,
run=zCc(5904)})V.flatPrice=zCc(4105);
V.flatFee=zCc(5905);
V.sellFlat=zCc(5906);
aI('rent','home',{'09o','09o'},{mins=60,cost=function(c,j)return 0 end,test=zCc(4097),
run=zCc(5907)})aI('buy_home','home',{'09u','09u'},{mins=120,week=true,to=660,test=zCc(5380),run=zCc(5908)})aI('sell_home','home',{'09+','09+'},{home=true,sure=true,mins=120,week=true,to=660,test=zCc(5909),run=zCc(5910)})aI('leave_home','home',{'0A1','0A1'},{sure=true,
test=zCc(4098),run=function(b)b.home=nil;return d(-644)end})
V.ownHome=zCc(4099);
aI('build_home','home',{'0A5','0A5'},{tag='office',test=function()return d(-646)end,run=function()return''end})
aI('buy','own',{'0A7','0A7'},{mins=120,week=true,to=660,test=zCc(5381),run=zCc(5911)})aI('sell','own',{'0AF','0AF'},{sure=true,mins=120,week=true,to=660,
test=zCc(5912),run=zCc(5913)})aI('move_in','home',{'0AJ','0AJ'},{mins=60,
test=zCc(5914),run=zCc(5915)})aI('sleep_home','sleep',{'0AN','0AN'},{home=true,run=function()E.night('home');return d(-664)end})
aI('sleep_inn','sleep',{'0AP','0AP'},{tag='bed',cost=20,run=function()E.night('inn');return d(-666)end})
aI('sleep_out','sleep',{'0AR','0AR'},{run=function()E.night('street');return d(-668)end})aI('go','road',{'0AT','0AT'},{
test=zCc(5916),run=zCc(5917)})
Sim.coldEnv[3339]=function()return E,a,d,lK end
Sim.coldEnv[3595]=function()return E,a,d end
Sim.coldEnv[3851]=function()return V,a,d,oY,xi,y end
Sim.coldEnv[4107]=function()return a,d,y end
Sim.coldEnv[5387]=function()return a,d,y end
Sim.coldEnv[5643]=function()return E,a,ag,d,y end
Sim.coldEnv[5899]=function()return E,J,V,a,ag,d,eT,px,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V=a.L,a.K,a.W,a.Town,a.Hero,a.A
local aa={}a.People=aa
local tk={{'0AZ','0AZ'},{'0Aa','0Aa'},{'0Ab','0Ab'},{'0Ac','0Ac'},{'0Ad','0Ad'},{'0Ae','0Ae'},{'0Af','0Af'},{'0Ag','0Ag'},{'0Ah','0Ah'},{'0Ai','0Ai'},{'0Aj','0Aj'},{'0Ak','0Ak'}}
local ty={{'0Al','0Al'},{'0Am','0Am'},{'0An','0An'},{'0Ao','0Ao'},{'0Ap','0Ap'},{'0Aq','0Aq'},{'0Ar','0Ar'},{'0As','0As'},{'0At','0At'},{'0Au','0Au'},{'0Av','0Av'},{'0Aw','0Aw'}}local oT={{'0Ax','0Ax'},{'0Ay','0Ay'},{'0Az','0Az'},{'0A+','0A+'},{'0A-','0A-'},{'0B0','0B0'},
{'0B1','0B1'},{'0B2','0B2'},{'0B3','0B3'},{'0B4','0B4'},{'0B5','0B5'},{'0B6','0B6'},{'0B7','0B7'},{'0B8','0B8'},{'0B9','0B9'},{'0BA','0BA'}}function aa.name(f)if f.name then return a.T(f.name)end return a.T((f.f and ty or tk)[f.n])..' '..a.T(oT[f.s])end
aa.full=zCc(2312);
function aa.pairs(f)if f.name then return f.name,{'',''}end return(f.f and ty or tk)[f.n],oT[f.s]end
function aa.MAX()return 12 end
local oX={['Отец']='Отца',['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла'}aa.cases=zCc(4881);
local jJ=zCc(3869);
aa.settle=zCc(5918);
aa.add=zCc(4106);
aa.chance=zCc(4107);
aa.about=zCc(5919);
aa.family=zCc(3870);
local Hj=zCc(5920);
aa.withSister=zCc(5921);
aa.closed=zCc(2313);
function aa.day()local q=a.st
if q.day%28~=0 then return end
for B,f in ipairs(q.hero.pp)do
if f.rel>10 and(f.last or f.met)<q.day-28 then f.rel=f.rel-2 end
if f.lent>0 and q.day-f.lentDay>56 then f.rel=a.clamp(f.rel-6,0,100)end
end
end
aa.year=zCc(5922);
local bh=zCc(4100);
V.CATS[#V.CATS+1]=nil
local aI=function(z,ab,c)c.id,c.cat,c.name=z,'people',ab
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,c.from or 0,c.to or a.DAY+1
V.list[#V.list+1]=c;V.by[z]=c
end
local sT=zCc(4108);
aI('talk',{'0BP','0BP'},{mins=45,fx={mood=4},
test=zCc(5923),run=zCc(5924)})
aI('treat',{'0BS','0BS'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=zCc(5382),run=zCc(5925)})aI('stay',{'0BU','0BU'},{
test=zCc(4101),run=zCc(4109)})aI('tip',{'0BY','0BY'},{mins=20,test=zCc(5926),run=zCc(5927)})aI('borrow',{'0Bc','0Bc'},{mins=20,test=zCc(5928),run=zCc(5929)})aI('repay',{'0Bh','0Bh'},{mins=20,test=zCc(5930),run=zCc(5931)})
Sim.coldEnv[2316]=function()return a,aa,jJ,oT,tk,ty end
Sim.coldEnv[3852]=function()return a,jJ,oT,y end
Sim.coldEnv[4108]=function()return E,a,aa,bh,d,jJ,oT,sT,y end
Sim.coldEnv[4876]=function()return a,oX end
Sim.coldEnv[5388]=function()return a,bh,d end
Sim.coldEnv[5900]=function()return E,Hj,a,aa,bh,d,jJ,sT,y end
end
do
local a=Sim
local d,V,E,y=a.L,a.A,a.Hero,a.Town
local ak={}a.Day=ak
local function gH(z,j,h)return(V.run(V.by[z],j,h))end
function ak.one()local q,b=a.st,a.st.hero
local c=E.town()if b.job and b.job.town==c.id and not b.ill and a.weekday()<=6 then gH('shift')end
if b.dead then return end
if b.stock<3 then gH('buy_food',a.Plan and a.Plan.market(c))end
if b.food<40 and b.stock==0 then if not gH('meal')then gH('snack')end end
if b.clean<30 then gH('wash')end
if b.dead then return end
if a.Plan and not b.ill then a.Plan.evening(b,c)end
if b.dead then return end
if not gH('sleep_home')then
local bQ=false
for B,f in ipairs(b.pp)do if not bQ and gH('stay',nil,f)then bQ=true end end
if not bQ and not gH('sleep_inn')then gH('sleep_out')end
end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local a6,M,P,W=math.floor,math.min,math.max,a.clamp
local function aW(w)return math.floor(w+0.5)end
local d=a.L
local function fd(l,g,k)return a.hash(l,g)%k+1 end
local dj=12345 zZz.dj0=dj;
local aU={oy=0,pause=function()end}aU.rollHero=zCc(3609);
function aU.cut(h,m,r,b)aU.g:rect(aW(h),aW(m),aW(r),aW(b),{fill=true,color=0})end
local dH={}a.Face=dH
dH.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},
{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local gs,O=1,nil
local bs=true zZz.bs1=bs;
local li,kW=math.sin,math.cos
local function bH(f,cw)
local k,F=#f/2,{}local function Z(j)if cw then j=P(1,M(k,j))else j=(j-1)%k+1 end;return f[j*2-1],f[j*2]end
local g=k>18 and 2 or k>12 and 3 or 4
for j=1,cw and k-1 or k do
local cd,ce=Z(j-1);local ba,a_=Z(j);local bl,bA=Z(j+1);local bX,b4=Z(j+2)for p=0,g-1 do
local c=p/g;local oD,BT=c*c,c*c*c
F[#F+1]=0.5*(2*ba+(bl-cd)*c+(2*cd-5*ba+4*bl-bX)*oD+(3*ba-cd-3*bl+bX)*BT)F[#F+1]=0.5*(2*a_+(bA-ce)*c+(2*ce-5*a_+4*bA-b4)*oD+(3*a_-ce-3*bA+b4)*BT)end
end
if cw then F[#F+1],F[#F+2]=f[k*2-1],f[k*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cR(c)if#c>=4 then O[#O+1]=c end end
local function bZ(p,eV)for g=0,eV or 1 do
local c={}for j=1,M(#p,120),2 do c[j]=aW(p[j]*gs)+(g==1 and 1 or g==3 and-1 or 0);c[j+1]=aW(p[j+1]*gs)+(g==2 and 1 or 0)end
cR(c)end
end
local function ef(L,eV)for B,f in ipairs(L)do bZ(f,eV)end end
local function bO(p,dW,hE,hu)local q7,gc=kW(hu or 0),li(hu or 0)local f,bi,az={},1e9,-1e9
for j=1,#p,2 do local h,m=p[j]*gs,p[j+1]*gs;f[j],f[j+1]=h*q7+m*gc,m*q7-h*gc;bi,az=M(bi,f[j+1]),P(az,f[j+1])end
local cw={}local function F(o)if#o.p>(zZz.bs1 and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cR(o.p)end end
local function ad(o,h,m)if hu then h,m=aW(h*q7-m*gc),aW(h*gc+m*q7)end;o.p[#o.p+1]=h;o.p[#o.p+1]=m end
for m=a6(bi),a6(az),dW do
local w,it=m+0.5,{}for j=1,#f-3,2 do local e,v=f[j+1],f[j+3];if(e<=w)~=(v<=w)then it[#it+1]=f[j]+(w-e)/(v-e)*(f[j+2]-f[j])end end
table.sort(it)local qf={}for j=1,#it-1,2 do
local i,e=aW(it[j]),aW(it[j+1])-1
if hE then
local b={}for B,o in ipairs(hE)do for u=1,#o-3,2 do local A,k=o[u+1]*gs,o[u+3]*gs;if(A<=w)~=(k<=w)then b[#b+1]=aW((o[u]+(w/gs-o[u+1])/(o[u+3]-o[u+1])*(o[u+2]-o[u]))*gs)end end end
table.sort(b)for B,h in ipairs(b)do if h>i and h<e then qf[#qf+1]={i,h-1};i=h+1 end end
end
if e>=i then qf[#qf+1]={i,e}end
end
local bC={}for B,l in ipairs(qf)do
local o
for g,D in ipairs(cw)do if D.a<=l[2]and D.b>=l[1]then o=table.remove(cw,g);break end end
if o and#o.p>108 then local k=#o.p;local c={p={o.p[k-1],o.p[k]},a=o.a,b=o.b,x=o.x};F(o);o=c end
if not o then o={p={},x=l[1]};ad(o,l[1],m)else
local c=W(o.x,P(o.a,l[1]),M(o.b,l[2]))if dW==1 then if c~=o.x then ad(o,c,m-1)end;ad(o,c,m);o.x=c end
end
local u,x=l[1],l[2];if(o.x-u)>(x-o.x)then u,x=x,u end
if dW>1 or u~=o.x then ad(o,u,m)end;ad(o,x,m)o.a,o.b,o.x=l[1],l[2],x;bC[#bC+1]=o
end
for B,D in ipairs(cw)do F(D)end
cw=bC
end
for B,D in ipairs(cw)do F(D)end
end
local function d8(p,hE)bO(p,1,hE)end
local function kd(p,hu,dW)if zZz.bs1 then bO(p,dW or 3,nil,hu or 0.8)end end
local function fD(p,aQ)local bi,az=1e9,-1e9
for j=2,#p,2 do bi,az=M(bi,p[j]),P(az,p[j])end
bi=P(bi,aQ or bi)for m=a6(bi*gs),a6(az*gs),3 do
local w,it=(m+1.5)/gs,{}for j=1,#p-3,2 do local i,e,o,v=p[j],p[j+1],p[j+2],p[j+3];if(e<=w)~=(v<=w)then it[#it+1]=i+(w-e)/(v-e)*(o-i)end end
table.sort(it)for j=1,#it-1,2 do local i,e=aW(it[j]*gs),aW(it[j+1]*gs);if e>i then O[#O+1]={i,m,e-i,w=3}end end
end
end
local function dp(h,m,r,b)O[#O+1]={aW(h*gs),aW(m*gs),P(1,aW(r*gs)),w=P(1,aW(b*gs))}end
local function GR(b)local F,k={},#b;for j=1,k,2 do F[#F+1]=50+b[j];F[#F+1]=b[j+1]end;for j=k-1,1,-2 do if b[j]>0 then F[#F+1]=50-b[j];F[#F+1]=b[j+1]end end;return F end
local cp=zCc(3649);
local function iF(h,m,n,k,ov)local f={};k=k or 12;for g=0,k do local i=g/k*6.2832;f[#f+1]=h+kW(i)*n;f[#f+1]=m+li(i)*(ov or n)end;return f end
local function jm(h,m,n)d8(iF(h,m,n,8))end
local DM=a.data(141,8,8,nil)local Dw={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local wZ=a.data(149,16,16,nil)function dH.parse(l)local c={}for k in tostring(l or''):gmatch('%d+')do c[#c+1]=tonumber(k)end
for g,f in ipairs(dH.PARTS)do c[g]=P(1,M(f[2],c[g]or 1))end
return c
end
local wS={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local td={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}dH.random=zCc(3910);
local bg=zCc(5932);
local DA={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local lF=zCc(3140);
local er,gb={},{}function dH.draw(t,h,m,jG,kl,a5,dt)aU.g=t
aU.pause(3)a5=a5 or 30
local lE=a5<15 and 10 or a5>=66 and 66 or a5>=60 and 60 or a5>=58 and 58 or a5>=52 and 52 or a5>=50 and 50 or a5>=40 and 40 or 30
local K=jG..':'..tostring(kl)..':'..lE..':'..(dt or 0)
local L=er[K]if not L then
gs,O,zZz.bs1=jG,{},jG>=0.7 and not dH.coarse
lF(dH.parse(kl),lE,dt)aU.pause(3)L={}for g,f in ipairs(O)do
if g%60==0 then aU.pause(1)end
local e={f.w or 0}for j=1,#f do e[j+1]=W(f[j]+40,0,255)end
L[g]=string.pack('>s2',string.char(table.unpack(e)))
end
O=nil
L=table.concat(L)er[K]=L;gb[#gb+1]=K
if#gb>4 then er[table.remove(gb,1)]=nil end
end
h,m=aW(h),aW(m)local Z=1
while Z<=#L do
local k=string.unpack('>I2',L,Z)local ff=Z+2
Z=ff+k
local r=L:byte(ff)if r>0 then local i,e,o=L:byte(ff+1,ff+3);aU.cut(h+i-40,m+e-40,o-40,r)
else
local c,D={L:byte(ff+1,Z-1)},m+aU.oy-40
for j=1,#c,2 do c[j],c[j+1]=c[j]+h-40,c[j+1]+D end
aU.g:polyline(c)end
end
end
function dH.forget()er,gb={},{}end
dH.hash=bg
dH.dice=aU.rollHero
function dH.seed(k)zZz.dj0=k%2147483647+1 end
dH.hero=zCc(3141);
dH.who=zCc(4659);

Sim.coldEnv[3086]=function()return DA,DM,Dw,GR,M,a,bH,bO,bZ,cp,d8,dH,dp,ef,fD,iF,jm,kW,kd,li,wZ,zZz end
Sim.coldEnv[3598]=function()return zZz end
Sim.coldEnv[3854]=function()return aU,fd,td,wS end
Sim.coldEnv[4622]=function()return dH end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local J,aZ,cg,jZ,qD=480,800,16,86,706
local nl=700
local uB={}local function rz(k)local x=uB[k]if not x then
local ah=ctx and ctx.fonts
local Y,w=pcall(function()return(a.timed('font',ah.size,ah,k))end)
x=Y and w or ah and ah.small
uB[k]=x
end
return x
end
s.font=rz
local mj={14,16,17,18,20,22,24}function s.fontAhead(cw)for B,k in ipairs(mj)do if not uB[k]then if cw then rz(k)end return true end end
return false
end
local function eh(l,k)local x=rz(k);return x and x.measure and x:measure(l)or#l*k//2 end
s.width=eh
local t zZz.t0=t;
local function av(h,m,l,k)zZz.t0:text(h,m,l,{font=rz(k)})end
s.text=av
local function cj(h,m,r,b)zZz.t0:rect(h,m,r,b,{fill=true})end
s.fill=cj
function s.round(h,m,r,b,n,qt)zZz.t0:rect(h,m,r+1,b+1,{radius=math.min(n or 8,b//2),line_width=qt or 1})
end
local function mC(h,m,r,b,n)n=n or 8
zZz.t0:polyline({h+n-2,m+b+1,h+r-n+2,m+b+1,h+r-n,m+b+2,h+n,m+b+2})end
function s.paper(h,m,r,b)zZz.t0:rect(h,m,r,b,{fill=true,color=0})end
local qw,oP={},0 zZz.oP1=oP;zZz.qw2=qw;
local function jb(l,k,r)local K=k..':'..r..':'..l
local F=zZz.qw2[K]
if F then return F end
F={}for l1 in(l..'\n'):gmatch('(.-)\n')do
local aE=''for eC in l1:gmatch('%S+')do
if eh(eC,k)>r then
if aE~=''then F[#F+1]=aE end
aE=''for eH in eC:gmatch('[\0-\127\194-\244][\128-\191]*')do
if aE~=''and eh(aE..eH,k)>r then F[#F+1]=aE;aE=eH else aE=aE..eH end
end
else
local gH=aE==''and eC or aE..' '..eC
if aE~=''and eh(gH,k)>r then F[#F+1]=aE;aE=eC else aE=gH end
end
end
F[#F+1]=aE
end
if zZz.oP1>=96 then zZz.qw2,zZz.oP1={},0 end
zZz.oP1=zZz.oP1+1
zZz.qw2[K]=F
return F
end
s.wrap=jb
function s.clip(l,k,r)if eh(l,k)<=r then return l end
local dp=jb(l,k,r-eh('..',k))[1]or''while dp:find('[%s%p]$')and not dp:find('[%)%%]$')do dp=dp:sub(1,-2)end
return dp..(dp:find('%s')and'..'or'.')end
function s.big()return eh('Проба',16)>54 end
function s.pick(r,k,...)local c={...}for B,l in ipairs(c)do if eh(l,k)<=r then return l end end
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
function s.tabs(b1,ch,bI)return{'img',48,function(t,h,m,r)local ec=(r-(#b1-1)*4)//#b1
for g,l in ipairs(b1)do s.btn(h+(g-1)*(ec+4),m,ec,40,l,function()s.page=1;bI(g)end,false,ch==g)end
end}end
local m8=0 zZz.m83=m8;
s.sum=zCc(5933);
s.screens.sum=zCc(5420)
s.ask=zCc(4110);
function s.go(ab,cJ)
local ew=s.stack[#s.stack]if ew then ew.page=s.page end
s.stack[#s.stack+1]={ab,cJ};s.page=1;zZz.qw2,zZz.oP1={},0;s.lean(ab)end
function s.link(ab)return function()s.go(ab)end
end
s.back=zCc(3625);
function s.home(ab,cJ)s.stack={};s.go(ab or'town',cJ)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function d7(h,m,r,b,a0)s.hits[#s.hits+1]={h,m,r,b,a0}end
s.hit=d7
local function e0(e)local Q=e[1]
if Q=='h'then e.lines=jb(e[2],26,J-2*cg);return#e.lines*32+8
elseif Q=='t'then e.lines=jb(e[2],20,J-2*cg);return#e.lines*26+6
elseif Q=='note'then e.lines=jb(e[2],20,J-2*cg-20);return#e.lines*26+22
elseif Q=='s'then e.lines=jb(e[2],16,J-2*cg);return#e.lines*21+4
elseif Q=='r'then
e.up=eh(e[2],20)>162
e.lines=jb(tostring(e[3]or''),20,J-2*cg-170)return#e.lines*26+2+(e.up and 26 or 0)elseif Q=='bar'then e.up=eh(e[2],20)>162;return e.up and 56 or 28
elseif Q=='slide'then return 80
elseif Q=='gap'then return e[2]or 10
elseif Q=='b'then
local ft=e[4]and eh(e[4],16)+14 or 0
e.lines=jb(e[2],20,J-2*cg-24-ft)e.why=e[5]and jb(e[5],16,J-2*cg-24)or nil
return#e.lines*26+16+(e.why and#e.why*21 or 0)+8
elseif Q=='g'then return((#e-1)+1)//2*52
elseif Q=='img'then return e[2]end
return 0
end
local function Fh(e,m)local Q=e[1]if Q=='h'then
for j,aE in ipairs(e.lines)do av(cg,m+(j-1)*32,aE,26)end
elseif Q=='t'then
for j,aE in ipairs(e.lines)do av(cg,m+(j-1)*26,aE,20)end
elseif Q=='note'then
local b=#e.lines*26+12
s.round(cg,m,J-2*cg,b,6);cj(cg+5,m+6,3,b-12)for j,aE in ipairs(e.lines)do av(cg+16,m+6+(j-1)*26,aE,20)end
elseif Q=='s'then
for j,aE in ipairs(e.lines)do av(cg,m+(j-1)*21,aE,16)end
elseif Q=='r'then
av(cg,m,e[2],20)if e.up then m=m+26 end
for j,aE in ipairs(e.lines)do av(cg+170,m+(j-1)*26,aE,20)end
elseif Q=='bar'then
local w=a.clamp(e[3],0,100)av(cg,m,e[2],20)if e.up then m=m+28 end
s.round(cg+170,m+5,222,16,5)if w>0 then cj(cg+173,m+8,math.max(2,w*216//100),10)end
av(cg+402,m,tostring(e[4]or e[3]),20)
elseif Q=='slide'then
local i6=tostring(e[6]or e[3])av(cg,m,e[2],20)s.bold(J-cg-eh(i6,20),m-1,i6,20)s.scale(cg+12,m+30,J-2*cg-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif Q=='b'then
local b=#e.lines*26+16
local dz=e[5]~=nil
if dz then zZz.t0:line(cg+8,m+b-1,J-cg-8,m+b-1)else s.round(cg,m,J-2*cg,b);mC(cg,m,J-2*cg,b)end
for j,aE in ipairs(e.lines)do av(cg+12,m+8+(j-1)*26,aE,20)end
if e[4]then av(J-cg-10-eh(e[4],16),m+11,e[4],16)end
if e.why then for j,aE in ipairs(e.why)do av(cg+12,m+b+2+(j-1)*21,aE,16)end end
if not dz and e[3]then d7(cg,m,J-2*cg,b,e[3])end
elseif Q=='g'then
local bo=(J-2*cg-12)//2
for k=2,#e do
local h,br=cg+(k%2)*(bo+12),m+(k-2)//2*52
s.round(h,br,bo,44);mC(h,br,bo,44)if e[k][3]then s.round(h+3,br+3,bo-6,38,6);cj(h+10,br+18,8,8)end
local l=e[k][1]local d1=eh(l,20)>bo-16 and 16 or 20
local h_=d1==16 and eh(l,16)>bo-16 and jb(l,16,bo-16)if h_ and#h_==2 then
av(h+(bo-eh(h_[1],16))//2,br+2,h_[1],16);av(h+(bo-eh(h_[2],16))//2,br+22,h_[2],16)else
if h_ then l=s.clip(l,16,bo-16)end
av(h+(bo-eh(l,d1))//2,br+(d1==20 and 10 or 13),l,d1)end
d7(h,br,bo,44,e[k][2])end
elseif Q=='img'then e[3](zZz.t0,cg,m,J-2*cg,e[2])end
end
local function j4(h,m,l,k)av(h,m,l,k);av(h+1,m,l,k)end
s.bold=j4
s.scale=zCc(5684);
local function ct(h,r,m,l,k,he)local sN=h+(r-eh(l,k))//2;if he then j4(sN,m,l,k)else av(sN,m,l,k)end end
s.mid=ct
function s.btn(h,m,r,b,aX,a0,he,by)s.round(h,m,r,b,8,he and 2 or 1)if by then cj(h+8,m+b-5,r-16,3)elseif not he then mC(h,m,r,b)end
local d1=eh(aX,20)>r-12 and 16 or 20
if d1==16 and eh(aX,16)>r-6 then
local h_=b>=40 and aX:find(' ',1,true)and jb(aX,16,r-8)
if h_ and#h_==2 and eh(h_[1],16)<=r-6 and eh(h_[2],16)<=r-6 then
ct(h,r,m+b//2-20,h_[1],16,he or by);aX,m=h_[2],m+9
else aX=s.clip(aX,16,r-6)end
end
ct(h,r,m+(b-d1)//2-3,aX,d1,he or by)if a0 then d7(h,m,r,b,a0)end
end
s.foot=mC
local function vx(h,m,b)local f,cp={},false
for g=0,b do
local r=(b//2-math.abs(g-b//2))*3//2
local i,e=h,h+r
if cp then i,e=e,i end;cp=not cp
f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g
end
zZz.t0:polyline(f)end
local function ra(h,m,bm)local v=bm and-1 or 1
for p=0,1 do zZz.t0:polyline({h-v*4+p,m-8,h+v*4+p,m,h-v*4+p,m+8})end
end
s.chevron=ra
local nC={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}s.bare={start=true,new=true,gen=true,dead=true}
s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bz()local q=a.st
local b=q and q.hero
local an=s.stack[#s.stack]if s.plain[an[1]]then return end
if not b or s.bare[an[1]]then
j4(cg,8,'Life17',20)zZz.t0:line(0,38,J,38)if#s.stack>1 then
s.btn(cg,738,140,48,d(-772),function()s.back()end)end
return
end
j4(8,7,a.clock(),20)j4(78,7,a.money(b.cash),20)local h=J-8
local lb,dW=78+eh(a.money(b.cash),20)+8,12
local b1={d(-773),d(-774),d(-775),d(-776)}
local function fg()local k=eh(' '..b.mood..' '..b.food..' '..b.energy..' '..b.health,17)+3*dW;for B,l in ipairs(b1)do k=k+eh(l,17)end return k end
if fg()>h-lb then
dW=7
if fg()>h-lb then b1={d(-777),d(-778),d(-779),d(-776)}end
end
local aY=h
for B,w in ipairs{{b1[1],b.mood,25},{b1[2],b.food,25},{b1[3],b.energy,25},{b1[4],b.health,35}}do
local l=w[1]..' '..w[2]local f5=w[2]<w[3]local r=eh(l,17)h=h-r
if f5 then j4(h,9,l,17);zZz.t0:rect(h-4,5,r+8,26)else av(h,9,l,17)end
h=h-dW
end
if s.screens.body and an[1]~='body'then d7(h,0,aY-h,34,s.link('body'))end
zZz.t0:line(0,34,J,34);zZz.t0:line(0,35,J,35)local ph=#s.stack>1
if ph then
ra(22,57,true)d7(0,36,60,44,function()s.back()end)else
for g=0,2 do cj(14,47+g*9,32,4)end
d7(0,36,60,44,s.link('menu'))
end
cj(60,36,2,44)j4(70,39,a.weekdayName(),17)av(70,58,string.format('%02d.%02d.%d',q.day%28+1,a.month(),a.year()),16)cj(198,36,2,44)local T=b.job
local ob=a.Hero.post(b)or d(-780)ob=a.cap(ob)local Gq=a.Town.name(a.Hero.town())
if eh(ob,17)>138 then ob=jb(ob,17,138)[1]end
j4(208,39,ob,17);av(208,58,Gq,16)d7(200,36,150,44,function()s.home('deals');s.go('work')end)for j=1,2 do
local ba=352+(j-1)*64
cj(ba,36,2,44)for g=1,j do vx(ba+33-j*7+(g-1)*13,41,14)end
ct(ba,64,59,s.pick(58,16,j==1 and d(-781)or d(-782),j==1 and d(-783)or d(-784)),16,true)d7(ba,36,64,44,function()a.Day.live(j==1 and 1 or 7)end)end
zZz.t0:line(0,80,J,80);zZz.t0:line(0,81,J,81)zZz.t0:line(0,qD-1,J,qD-1)local l6=s.stack[1][1]
for j,cl in ipairs(nC)do
local ba=(j-1)*96
local by=l6==cl[1]if by then cj(ba+8,qD,80,6)end
ct(ba,96,774,s.clip(a.T(cl[2]),16,94),16,by)d7(ba,qD,96,94,function()s.home(cl[1])end)end
if s.pages>1 then
local m,ec=656,150
s.round(cg,m,ec,42);ra(cg+22,m+21,true);ct(cg+20,ec-20,m+10,d(-785),20)
d7(cg,m,ec,42,function()s.page=(s.page-2)%s.pages+1 end)ct(0,J,m+10,s.page..' / '..s.pages,20)s.round(J-cg-ec,m,ec,42);mC(J-cg-ec,m,ec,42);ra(J-cg-22,m+21);ct(J-cg-ec,ec-20,m+10,d(-786),20)d7(J-cg-ec,m,ec,42,function()s.page=s.page%s.pages+1 end)
end
end
local function BM(kP,mC)local hP,a7,de={{}},1,0
for k,e in ipairs(kP)do
e.tall=e.tall or e0(e)local eO=kP[k+1]local bW=e.tall+((e[1]=='h'or e[1]=='s'and eO and eO[1]=='b')and eO and(eO.tall or e0(eO))or 0)if e.keep then
for C=k+1,k+e.keep do
local aO=kP[C]aO.tall=aO.tall or e0(aO)bW=bW+aO.tall
end
end
if de>0 and de+bW>mC-jZ then a7=a7+1;hP[a7]={};de=0 end
if not(e[1]=='gap'and de==0)then
hP[a7][#hP[a7]+1]=e
de=de+e.tall
end
end
return hP
end
function s.draw(pa)
zZz.t0=pa
s.hits={}zZz.t0:clear(0)local an=s.stack[#s.stack]if not an then return end
if a.st and a.st.hero and not s.bare[an[1]]and not s.plain[an[1]]then
for j,cl in ipairs(nC)do a.Map.pic(zZz.t0,cl[1],(j-1)*96+48,743)end
end
if s.busy then bz();ct(0,J,380,s.busy,22,true);s.hits={};return end
local kP=s.screens[an[1]](an[2])or{}local bt=a.saveError and d(-787)or a.said
if bt and(an[1]=='start'or an[1]=='hero'or not(kP[1]and kP[1][1]=='img'))then table.insert(kP,2,{'note',bt})end
local qW=not(a.st and a.st.hero)or s.bare[an[1]]local hP=BM(kP,qW and 730+jZ-46 or 700)if#hP>1 and not qW then hP=BM(kP,650)end
s.pages=#hP
if s.page>s.pages then s.page=s.pages end
if qW and s.pages>1 then
local gC=s.page<s.pages and d(-786)or d(-788)
s.btn(J-cg-140,738,140,48,gC,function()s.page=s.page%s.pages+1 end,true)end
bz()local Ew=s.hits
s.hits={}local m=qW and 46 or jZ
for B,e in ipairs(hP[s.page])do Fh(e,m);m=m+e.tall end
for B,b in ipairs(Ew)do s.hits[#s.hits+1]=b end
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
function s.swipe(ay,w)local bB=math.abs(ay)+math.abs(w)local an=s.stack[#s.stack]if bB>30 and an and an[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(ay,w);return true end
if bB>90 and s.pages>1 then
local v=(math.abs(ay)>math.abs(w)and ay or w)<0 and 1 or-1
s.page=a.clamp(s.page+v,1,s.pages)return true
end
return false
end
s.key=zCc(5934);

Sim.coldEnv[3599]=function()return a,d,s,zZz end
Sim.coldEnv[4111]=function()return s end
Sim.coldEnv[5391]=function()return a,d,s,zZz end
Sim.coldEnv[5647]=function()return a,av,cj,d7,eh,s,zZz end
Sim.coldEnv[5903]=function()return a,s,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d=a.U,a.L
local dB={lines={},peak=0,at=''}a.Log=dB
local lu,tf,Dr='simlog.txt',60,40
local ew,hq,wp,BO=nil,0,false,false
local function an()local c=s.stack[#s.stack];return c and c[1]or'-'end
local function _()return a.st and a.st.day or 0 end
local function aE(av)local L=dB.lines
L[#L+1]='d'.._()..' '..an()..' '..a.memKB()..'KB '..av
if#L>tf then table.remove(L,1)end
end
local dU,vC,DE={},nil,14
local pl
function dB.clock()local Y,c=pcall(function()return ctx.clock:millis()end)
return Y and math.tointeger(c)or nil
end
function dB.took(ab,en)local c=en and dB.clock()if not c then return end
local pQ,fp,r=(c-en)&0x7FFFFFFF,a.memKB(),dU[ab]if not r then r={name=ab,n=0,sum=0,max=0,cmd=0,kb=0};dU[ab]=r end
r.n,r.sum=r.n+1,r.sum+pQ
if pQ>r.max then
r.max=pQ
local l={}for B,g in ipairs{'code','text','font','gc'}do if(a.spent[g]or 0)>9 then l[#l+1]=g..' '..a.spent[g]end end
r.part=#l>0 and' ('..table.concat(l,' ')..')'or''end
a.spent={}if fp>r.kb then r.kb=fp end
return r
end
function dB.counted()
if not pl then return end
local Y,f=pcall(function()return ctx.perf:info()end)if Y and type(f)=='table'and(f.cmd_count or 0)>pl.cmd then pl.cmd=f.cmd_count end
pl=nil
end
function dB.frame(ab,en)pl=dB.took('draw '..ab,en)end
local function It()
local L,F={},{}for B,r in pairs(dU)do L[#L+1]=r end
table.sort(L,function(i,e)if i.max~=e.max then return i.max>e.max end return i.name<e.name end)for j=1,math.min(#L,DE)do
local r=L[j]F[j]=r.name..': x'..r.n..' avg '..r.sum//r.n..' max '..r.max..'ms'..(r.part or'')..' '..(r.cmd>0 and r.cmd..'cmd 'or'')..r.kb..'KB'
end
return table.concat(F,'\n')end
local function Ep()local Y,w=pcall(function()return ctx.api.major..'.'..ctx.api.minor end);return Y and w or'?'end
local function FG()local Y,l=pcall(function()local x=s.font(16)return'font '..tostring(x.name)..' '..tostring(x.px)..'/'..tostring(x.line_height)..' '..s.width('Проба',16)..' '..s.width('Проба',20)..' '..s.width('Проба',24)
end)return Y and l or'font ?'end
function dB.text()local b=a.st and a.st.hero
local dq='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' heap '..a.POOL..'KB mem '..a.memKB()..'KB peak '..dB.peak..'KB ('..dB.at..') api '..Ep()..' code reads '..a.coldReads
..(b and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#b.pp)or'')dq=dq..' first '..a.coldFirst()..'; '..FG()return dq..'\n== slowest\n'..It()..'\n== this session\n'..table.concat(dB.lines,'\n')..(ew and('\n== the session before\n'..ew..(vC and'\n== slowest before\n'..vC or''))or'')..'\n'
end
function dB.keep()if not(BO and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(lu,dB.text())end)end
local zM,lf=nil,0 zZz.lf0=lf;zZz.zM1=zM;
dB.err=zCc(3348);
function dB.note(av)aE(av)end
local f2
local function FP(u)f2=debug and debug.traceback and debug.traceback(tostring(u),2)or nil;return u end
function dB.call(b8,a0,...)f2=nil
local en,Z=dB.clock(),b8=='input'and'tap '..an()or b8
local Y,u
if xpcall then Y,u=xpcall(a0,FP,...)else Y,u=pcall(a0,...)end
if b8~='draw'and b8~='prepare'then dB.took(Z,en)end
if not Y then dB.err(b8,u,f2)end
return Y,u
end
local f9=s.lean
function s.lean(ab)f9(ab)local fp=a.memKB()if fp>dB.peak then dB.peak,dB.at=fp,ab end
aE('> '..ab)hq=hq+1
if fp>=s.TIGHT and not wp then wp=true;aE('MEMORY near the end');dB.keep()
elseif fp<s.TIGHT-200 then wp=false end
if hq%12==0 then dB.keep()end
end
function dB.start()local Y,l=pcall(function()return ctx.storage:read(lu)end)if Y and type(l)=='string'then
local bC=l:match('== this session\n(.-)\n== the session before')or l:match('== this session\n(.*)$')or''
vC=l:match('\n== slowest\n(.-)\n== this session')local O={}for L in bC:gmatch('[^\n]+')do O[#O+1]=L end
while#O>Dr do table.remove(O,1)end
local da=O[#O]or''local dq=l:match('^[^\n]*')or''dB.ahead={}if dq:find('LifeSim '..a.ver..' ',1,true)then for k in(dq:match(' first ([%d ]*);')or''):gmatch('%d+')do dB.ahead[#dB.ahead+1]=math.tointeger(tonumber(k))end end
ew=dq..'\n'..table.concat(O,'\n')..(da:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
BO=true
aE('START '..a.ver)dB.keep()end
function dB.leave()aE('LEAVE');dB.keep()end
a.on('begin',function()aE('NEW LIFE year '..a.year())end)a.on('load',function()aE('LOADED')end)s.screens.log=zCc(4394)

Sim.coldEnv[3344]=function()return aE,dB,zZz end
Sim.coldEnv[4368]=function()return d,dB end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aU={}local a6,M,P=math.floor,math.min,math.max
local function aW(w)return a6(w+0.5)end
local aq={out={},lod=0}function aU.pause()if aq.co and coroutine.running()==aq.co then coroutine.yield()end end
a.Iso=aq
local eB,tT=pcall(string.packsize,'j')
local hB,g3=16,30
if eB and tT==8 then hB,g3=8,60 end
local hC={} zZz.hC0=hC;local gR,lz,gK,lA,kL={},0,0,479,799 zZz.lz1=lz;zZz.gK2=gK;zZz.lA3=lA;zZz.kL4=kL;zZz.gR5=gR;
local eL,js,fq,f_=40,25,240,190 zZz.fq6=fq;zZz.js7=js;zZz.eL8=eL;zZz.f_9=f_;
local x5,kQ=0,0
local nr=(1<<g3)-1
local kq,uw zZz.uw10=uw;zZz.kq11=kq;
aq.begin=zCc(4120);
aq.canvas=zCc(2817);
function aq.at(ay,w)x5,kQ=ay,w end
local function aa(ay,w,H)ay,w=ay+x5,w+kQ;return zZz.fq6+(ay-w)*zZz.eL8,zZz.f_9+(ay+w)*zZz.js7-(H or 0)end
aq.P=aa
aq.record=zCc(2818);
local Ee=zCc(2819);
local Du={fill=true,color=0}aq.play=zCc(2820);
local eD=0
local V,aC={},{} zZz.V12=V;zZz.aC13=aC;local aO=zCc(4121);
local function dM(f)if zZz.kq11 then zZz.kq11[#zZz.kq11+1]=f;zZz.uw10[#zZz.kq11]=true;return end
local k=#f
local ev,fb=1e9,-1e9
for g=2,k,2 do local m=f[g];if m<ev then ev=m end;if m>fb then fb=m end end
local bi,az=P(zZz.gK2,a6(ev+0.5)),M(zZz.kL4,a6(fb+0.5))if bi>az then return end
eD=eD+(az-bi)*3
for m=bi,az do zZz.V12[m],zZz.aC13[m]=1e9,-1e9 end
local cu,bJ=f[k-1],f[k]for g=1,k,2 do
local i_,hS=f[g],f[g+1]local ei,eQ,fv,fE=cu,bJ,i_,hS
if eQ>fE then ei,eQ,fv,fE=fv,fE,ei,eQ end
local aQ,as=-(-eQ//1)|0,fE//1|0
if aQ<bi then aQ=bi end;if as>az then as=az end
if eQ==fE then
if aQ==as then
if fv<ei then ei,fv=fv,ei end
if ei<zZz.V12[aQ]then zZz.V12[aQ]=ei end;if fv>zZz.aC13[aQ]then zZz.aC13[aQ]=fv end
end
elseif aQ<=as then
local v=(fv-ei)/(fE-eQ)local h=ei+(aQ-eQ)*v
for m=aQ,as do
if h<zZz.V12[m]then zZz.V12[m]=h end;if h>zZz.aC13[m]then zZz.aC13[m]=h end
h=h+v
end
end
cu,bJ=i_,hS
end
if bi<ev then zZz.V12[bi],zZz.aC13[bi]=aO(f,k,ev)end
if az>fb then zZz.V12[az],zZz.aC13[az]=aO(f,k,fb)end
local Z=(bi-zZz.gK2)*hB
for m=bi,az do
local i,e=(zZz.V12[m]+0.5)//1|0,(zZz.aC13[m]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local oL,sV=Z+i//g3,Z+e//g3
local A,u=nr<<(i%g3)&nr,nr>>(g3-1-e%g3)if oL==sV then zZz.gR5[oL]=zZz.gR5[oL]|(A&u)else
zZz.gR5[oL]=zZz.gR5[oL]|A
for r=oL+1,sV-1 do zZz.gR5[r]=nr end
zZz.gR5[sV]=zZz.gR5[sV]|u
end
end
Z=Z+hB
end
end
aq.mark=dM
local ch zZz.ch14=ch;
local function ib()local F=aq.out
local k=#F
if k>0 and type(F[k])=='table'then F[k]=aq.pack(F[k])end
F[k+1]=zZz.ch14
end
local function ad(h,m)local k=#zZz.ch14
if k>=112 then local aQ=zZz.ch14;zZz.ch14={aQ[k-1],aQ[k]};k=2;ib()end
zZz.ch14[k+1]=h;zZz.ch14[k+2]=m
end
local ef=0
local function ff(h,m)zZz.ch14={h,m};ib();ef=ef+1;if ef>=150 then ef=0;aU.pause(1)end end
local function c_(h,m)local k=#zZz.ch14;if zZz.ch14[k-1]~=h or zZz.ch14[k]~=m then ad(h,m)end end
local function af(f)if zZz.kq11 then zZz.kq11[#zZz.kq11+1]=f;return end
if eD>2500 then eD=0;aU.pause(8)end
local gR,hC,lz,gK,lA,kL=zZz.gR5,zZz.hC0,zZz.lz1,zZz.gK2,zZz.lA3,zZz.kL4
local by=false
local fv,fE=(f[1]+0.5)//1|0,(f[2]+0.5)//1|0
for g=3,#f-1,2 do
local ei,eQ=fv,fE
fv,fE=(f[g]+0.5)//1|0,(f[g+1]+0.5)//1|0
local bX,b4=fv-ei,fE-eQ
local k,A=bX<0 and-bX or bX,b4<0 and-b4 or b4
if A>k then k=A end
eD=eD+k+2
local sh=g==3 and 0 or 1
if eQ<gK and fE<gK or eQ>kL and fE>kL or ei<lz and fv<lz or ei>lA and fv>lA then
by=false
elseif ei<lz or fv<lz or ei>lA or fv>lA or eQ<gK or fE<gK or eQ>kL or fE>kL then
local dA,dF=k>0 and bX/k or 0,k>0 and b4/k or 0
local hj,gB=ei,eQ
for p=sh,k do
local h,m=(ei+dA*p+0.5)//1|0,(eQ+dF*p+0.5)//1|0
local r,eq=0,0
local dj=h>=lz and h<=lA and m>=gK and m<=kL
if dj then r=(m-gK)*hB+h//g3;eq=1<<(h%g3);dj=gR[r]&eq==0 end
if dj then
if not by then ff(h,m);by=true end
hC[r]=hC[r]|eq
elseif by then c_(hj,gB);by=false end
hj,gB=h,m
end
elseif bX==0 then
local bL=b4<0 and-1 or 1
local eq,uj=1<<(ei%g3),bL*hB
local r=(eQ+bL*sh-gK)*hB+ei//g3
for p=sh,k do
if gR[r]&eq==0 then
if not by then ff(ei,eQ+bL*p);by=true end
hC[r]=hC[r]|eq
elseif by then c_(ei,eQ+bL*(p-1));by=false end
r=r+uj
end
else
local dA,dF=bX/k,b4/k
local ar,iK=ei+0.5,eQ-gK+0.5
for p=sh,k do
local h,m=(ar+dA*p)//1|0,(iK+dF*p)//1|0
local r,eq=m*hB+h//g3,1<<(h%g3)if gR[r]&eq==0 then
if not by then ff(h,m+gK);by=true end
hC[r]=hC[r]|eq
elseif by then c_((ar+dA*(p-1))//1|0,((iK+dF*(p-1))//1|0)+gK);by=false end
end
end
if by then c_(fv,fE)end
end
end
aq.path=af
local function aE(c)local f={}for g=1,#c,3 do f[#f+1],f[#f+2]=aa(c[g],c[g+1],c[g+2])end
af(f)end
aq.line=aE
local function fQ(c)local f={}for g=1,#c,3 do f[#f+1],f[#f+2]=aa(c[g],c[g+1],c[g+2])end
dM(f)end
aq.cover=fQ
local function kd(cd,ce,ba,a_,bl,bA,bX,b4,bL)if aq.lod>0 then bL=bL+aq.lod end
local ej=P(math.abs(ba-cd),math.abs(a_-ce),math.abs(bl-bX))
local k=a6(ej/bL)if k<1 then return end
local f,cp={},false
for g=1,k do
local c=g/(k+1)local aY,az,dl,dm=cd+(ba-cd)*c,ce+(a_-ce)*c,bX+(bl-bX)*c,b4+(bA-b4)*c
if cp then aY,az,dl,dm=dl,dm,aY,az end
cp=not cp
f[#f+1]=aY;f[#f+1]=az;f[#f+1]=dl;f[#f+1]=dm
end
af(f)end
aq.hatch=kd
local function m0(i,e,o,v,bL)local cd,ce=aa(i[1],i[2],i[3]);local ba,a_=aa(e[1],e[2],e[3]);local bl,bA=aa(o[1],o[2],o[3]);local bX,b4=aa(v[1],v[2],v[3])kd(cd,ce,ba,a_,bl,bA,bX,b4,bL)end
local Jq=zCc(2821);
local df=zCc(2822);
aq.walls=df
local jp=zCc(2823);
aq.flat=jp
local iL=zCc(2824);
aq.gable=iL
local gO=zCc(2825);
aq.hip=gO
local H0=zCc(2826);
aq.round=H0
local rk=zCc(3075);
aq.disc=rk
local function bv(ay,w,l,nY)local h,m=aa(ay,w,0)if nY then
local f,r={},l*0.36
for p=0,3 do
local br=m-l+l*0.27*p
local i=r*(0.25+p*0.25)f[#f+1]=h+i*0.45;f[#f+1]=br;f[#f+1]=h-i;f[#f+1]=br+l*0.2;f[#f+1]=h+i;f[#f+1]=br+l*0.2
f[#f+1]=h+1;f[#f+1]=br+l*0.05;f[#f+1]=h+i*0.8;f[#f+1]=br+l*0.13
end
f[#f+1]=h;f[#f+1]=m-2;f[#f+1]=h;f[#f+1]=m
af(f);dM({h,m-l,h-r,m-2,h+r,m-2})
else
local n=l*0.36
local bA=m-l*0.62
local f,A={h,m,h,bA+n},{}for p=0,9 do
local i=math.pi/2+p*math.pi*2/9
local C=n*(0.92+(p*7+a6(h))%3*0.1)f[#f+1]=h+C*math.cos(i);f[#f+1]=bA+C*math.sin(i);A[#A+1]=f[#f-1];A[#A+1]=f[#f]end
local p=1
while p<n*1.5 do
local br=bA+n*0.75-p
local f8=P(0,n*n-(br-bA)*(br-bA))^0.5
local i,e=h+f8*0.1,h+f8*0.9
if a6(p/2)%2==1 then i,e=e,i end
f[#f+1]=i;f[#f+1]=br;f[#f+1]=e;f[#f+1]=br
p=p+2+aq.lod
end
af(f);dM(A);dM({h-1,m,h+1,m,h+1,bA,h-1,bA})end
end
aq.tree=bv
aq.flag=zCc(2827);
aq.cross=zCc(2828);
aq.redcross=zCc(2829);
aq.smoke=zCc(3076);
aq.car=zCc(2830);
local Jx,Iv,wj=string.byte,string.pack,table.unpack
local nq,cC={},{}function aq.pack(f)local k=#f
local x=nq[k]if not x then x='>'..string.rep('I2',k);nq[k]=x end
for g=1,k do
local w=math.floor(f[g]+0.5)+1024
cC[g]=w<0 and 0 or w>65535 and 65535 or w
end
return Iv(x,wj(cC,1,k))end
local II,IX=string.unpack,table.pack
function aq.unpack(l)local k=#l//2
local x=nq[k]if not x then x='>'..string.rep('I2',k);nq[k]=x end
local f=IX(II(x,l))f[k+1],f.n=nil,nil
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

Sim.coldEnv[2833]=function()return Du,Ee,Jq,M,P,a6,aE,aW,aa,af,aq,dM,fQ,kd,m0,zZz end
Sim.coldEnv[3089]=function()return aa,af,dM,zZz end
Sim.coldEnv[4113]=function()return P,aU,aq,g3,hB,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aq,ag,y,bw,bg=a.Iso,a.K,a.Town,a.W,a.hash
local a6,M,P=math.floor,math.min,math.max
local function aW(w)return a6(w+0.5)end
local W=a.clamp
local df,jp,iL,gO,fl,bv,aE,fQ,aa=aq.walls,aq.flat,aq.gable,aq.hip,aq.round,aq.tree,aq.line,aq.cover,aq.P
local eR=6
local hy,jc,qA,jZ,nl,qB=40,30,240,130,526,165
local cx={cache=nil}a.TownArt=cx
local eI=zCc(2831);
local e_=zCc(2832);
local E_=zCc(3077);
local qj=zCc(3078);
local mA=zCc(3079);
local nJ=zCc(3080);
local m1=zCc(3081);
local ng=zCc(3082);
local tI=zCc(2833);
local pk=zCc(2834);
local fH=zCc(2835);
local aK={}aK[1]=zCc(2836)
aK[2]=zCc(3083)
aK[3]=zCc(3084)
aK[22]=zCc(3085)
aK[23]=zCc(5935)
aK[4]=zCc(2837)
aK[5]=zCc(3086)
aK[6]=zCc(3087)
aK[7]=zCc(5936)
aK[8]=zCc(5937)
aK[9]=zCc(5938)
aK[10]=zCc(3088)
aK[20]=zCc(3089)
aK[11]=zCc(3090)
aK[12]=zCc(3091)
aK[13]=zCc(3092)
aK[14]=zCc(5939)
aK[15]=zCc(5940)
aK[16]=zCc(5941)
aK[17]=zCc(5942)
aK[18]=zCc(5943)
aK[19]=zCc(3093)
aK[21]=zCc(2838)
aK.hall=zCc(3094)
aK.flat=zCc(5944)
aK.bc=zCc(5945)
aK.sq=zCc(5946)
aK.bank=zCc(3095)
aK.club=zCc(3096)
aK.church=zCc(2839)
aK.park=zCc(3097)
local lr=zCc(2840);
local fm=zCc(5947);
local ou=zCc(2841);
local Cy=zCc(2842);
local ja=zCc(5948);
local gJ=zCc(3098);
local Js=zCc(3099);
local zt=zCc(5949);
local cr={hut=zCc(3100),house=zCc(3101),rows=zCc(2843),tenement=zCc(2844),block=zCc(5950),farm=zCc(3102),
fishery=zCc(5951),sawmill=zCc(3103),mine=zCc(5952),workshop=Js,factory=function(l,m,o,cE)return aK[13](l,m,o,cE)end,plant=function(l,m,o,cE)return aK[15](l,m,o,cE)end,market=function()return aK[21]()end,shop=function(l)return aK[19](l)end,store=function(l,m)return aK[20](l,m)end,
tavern=zCc(2845),cafe=zCc(3104),
restaurant=function(l)return aK.club(l)end,inn=zCc(3105),bank=function()return aK.bank()end,
bath=zCc(3106),church=function(l)return aK.church(l)end,club=zCc(3107),
cinema=function(l)return aK.club(l)end,theatre=function()return aK[12]()end,library=zCc(3108),stadium=zCc(3109),park=function(l)return aK.park(l)end,school=function(l)return aK[1](l)end,college=zCc(3110),
university=function()return aK[2]()end,clinic=function()return aK[22]()end,hospital=function()return aK[3]()end,pharmacy=zCc(2846),
townhall=function(l)return aK.hall(l)end,post=function()return aK[10]()end,police=function()return aK[4]()end,fire=function()return aK[11]()end,court=zCc(3111),paper=zCc(3112),
station=function()return aK[6]()end,depot=function()return aK[5]()end,port=zCc(5953),}local Fr=zCc(2847);
local Fk=zCc(2848);
local function Hm(c,v,j,C,oO,sY)local l=bg(a.st.seed,c.id*53+v*400+(j+9)*20+C+9,843)%1000
if oO and C-j>=7 then return ja(l)end
if sY and l%4==0 and aq.lod==0 then return lr(l,true)end
if l%3==0 then Cy(l)end
end
local qG=nl-jZ
local mb,tc=-8,18
local lF=zCc(2849);
local DW=6
local function ij(c,v)local N=0
for k=(v-1)*36+1,v*36 do local f=c.plots[k];N=(N*31+(f&255)+(f~=0 and f>>18&15==0 and 7 or 0))%1000003 end
return c.id..':'..v..':'..a.st.seed..':'..N..':'..a.ver
end
function cx.stale(c,v)
local o=cx.cache
return not(o and o.key==ij(c,v)and(not o.img or o.img==a.Map.board()))end
local hc=zCc(3113);
local cA=zCc(3114);
local mI=zCc(3115);
local jx zZz.jx0=jx;
local ib=zCc(2850);
local lX zZz.lX1=lX;
cx.step=zCc(2851);
function cx.quick()return a.Map and a.Map.board()~=nil end
function cx.ready(c,v)while not cx.step(c,v)do end
return cx.cache
end
function cx.forget()zZz.lX1,zZz.jx0=nil,nil;if cx.cache and not cx.cache.img then cx.cache=nil end end
function cx.draw(t,c,v)local o=cx.ready(c,v)if o.img then t:image(o.img,0,jZ,{src={x=0,y=0,w=480,h=qG+1}})else aq.show(t,o.out)end
return o
end
function cx.spot(k)local j,C=(k-1)%eR,(k-1)//eR;return qA+(j-C)*hy,qB+(j+C+1)*jc end
cx.touch=zCc(3116);
cx.pick=zCc(5954);
function cx.label(t,k,l,aN)local h,m=cx.spot(k)local r=a.U.width(l,16)+(aN and 14 or 10)local hj,gB=W(h-r//2,2,478-r),m+jc-15
local kg=W((a.U.font(16).line_height or 16)+2,19,22)
if gB+kg>=nl then gB=nl-kg-1 end
t:rect(hj,gB,r,kg,{fill=true,color=0});t:rect(hj,gB,r,kg)if aN then t:rect(hj,gB,4,kg,{fill=true})end
t:text(hj+(aN and 9 or 5),gB,l,{font=a.U.font(16)})end

Sim.coldEnv[2834]=function()return Cy,DW,Fk,Fr,Hm,M,P,a,aE,aa,aq,bg,bv,bw,cA,cr,cx,df,eI,eR,e_,fH,fQ,fl,fm,gJ,gO,hy,iL,ib,ij,jZ,jc,jp,lF,lr,mI,mb,nl,ou,pk,qA,qB,qG,tI,tc,y,zZz end
Sim.coldEnv[3090]=function()return E_,M,P,a,a6,aE,aa,aq,bv,cx,df,eI,eR,e_,fQ,fl,gO,hc,hy,iL,jc,jp,m1,mA,nJ,ng,pk,qj,tI end
Sim.coldEnv[5906]=function()return P,a6,aE,aa,aq,bv,cx,eI,e_,fl,hy,jZ,jc,m1,mA,nJ,ng,zt end
end

end}
