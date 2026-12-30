return{function(...)
do
Sim={ver='0.53.0'}local a=Sim
local tG={en={0,'English'},ru={1,'Русский'},zh={2,'中文','中','z'},es={3,'Español','ñ','es',1,'ñáéíóúü'},pl={4,'Polski','ł','pl',1,'ąćęłńóśźż'}}a.TONGUES=tG
function a.tongue(gT)if not tG[gT]then gT='en'end
local fV=tG[gT]a.lang,a.how,a.ru,a.zh,a.tongueNo=gT,fV,gT=='ru',gT=='zh',fV[1]end
a.tongue('ru')function a.within(gT,aZ,...)local cd=a.lang
a.tongue(gT)local W,w=pcall(aZ,...)a.tongue(cd)return W and w or nil
end
function a.clamp(w,i,e)if w<i then return i elseif w>e then return e end return w end
function a.memKB()local W,w=pcall(function()return ctx.gc:count()end)if W and type(w)=='number'then return math.floor(w/1024)end
return collectgarbage and math.floor(collectgarbage('count'))or 0
end
a.spent={}function a.timed(Q,aZ,...)local W,c=pcall(function()return ctx.clock:millis()end)
if not W or type(c)~='number'then return aZ(...)end
local i,e=aZ(...)a.spent[Q]=(a.spent[Q]or 0)+(((math.tointeger(ctx.clock:millis())or 0)-(math.tointeger(c)or 0))&0x7FFFFFFF)return i,e
end
local function I4()if not pcall(function()ctx.gc:collect()end)and collectgarbage then collectgarbage()end
end
function a.collect()a.timed('gc',I4)end
local fL=0
function a.room()if a.FULL and a.memKB()>a.clamp(fL+a.SLACK,a.FULL,a.LAST)then
a.collect()a.coldTrim(a.FULL-a.GAP,true)fL=a.memKB()end
end
local o7,my,ug='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local ru={}for k=1,#o7 do ru[o7:byte(k)]=k-1 end
local function qo(l,k,j)local w=0
for g=k,k+j-1 do w=w*64+ru[l:byte(g)]end
return w
end
local function yc(kq,j)local k=j//8*20+1
local dE=qo(kq,k,4)k=k+4
local c0=k+(j%8)*2
for g=k,c0-1,2 do dE=dE+ru[kq:byte(g)]*64+ru[kq:byte(g+1)]end
return dE,dE+qo(kq,c0,2)end
local function ro(e)if e.rd then pcall(e.rd.close,e.rd)end
e.rd,e.block,e.buf=nil,nil,nil
end
local function x2(ab)a.room()local kq=ctx.package:read(ab..'idx.txt')if type(kq)~='string'then error('no index: '..ab,0)end
local bL={}for k=kq:find('|',1,true)+1,#kq-3,3 do bL[#bL+1]=qo(kq,k,3)*8 end
return{name=ab,idx=kq,cache={},n=0,first=bL}end
local Dv={max_line_bytes=4096}local function H3(im,dE)if im:seek(dE)==false then return end
return im:read_line()
end
local function oB(e,j)local bL,kY=e.first,0
while bL[kY+2]and bL[kY+2]<=j do kY=kY+1 end
local dE,c0=yc(e.idx,j)if e.block~=kY then
ro(e)e.start=yc(e.idx,bL[kY+1])e.file=e.name..kY..'.txt'a.room()
local f=ctx.package
if f.open_text then
local W,im=pcall(f.open_text,f,e.file,Dv)if W and im then e.rd=im end
end
e.block=kY
end
dE,c0=dE-e.start,c0-e.start
if e.rd then
local W,aF=pcall(H3,e.rd,dE)if W and type(aF)=='string'then
aF=aF:gsub('[\r\n]+$','')
if#aF==c0-dE-1 then return aF end
end
ro(e)a.collect()end
if not e.buf then
e.block=nil
a.room()local nU=ctx.package:read(e.file)if type(nU)~='string'or#nU<c0 then error('cannot read '..e.file,0)end
e.buf,e.block=nU,kY
end
if e.buf:byte(c0)~=10 then
ro(e)error('bad record '..j..' in '..e.file,0)end
return e.buf:sub(dE+1,c0-1)end
local function q5(j,p8)local e
if p8 then
if not ug then ug=x2('decks')end
e=ug
else
local ab=a.lang
if not my or my.name~=ab then
if my then ro(my);my=nil;a.collect()end
a.bankMode=ctx.package.open_text and'line'or'whole'my=x2(ab)end
e=my
end
local l=e.cache[j]if l then return l end
l=a.timed('text',oB,e,j)if l:find('\1',1,true)then l=l:gsub('\1','\n')end
if p8 then return l end
if e.n>=(a.POOL and a.POOL>=a.RICH and 256 or 64)then e.cache,e.n={},0 end
e.cache[j],e.n=l,e.n+1
return l
end
local function sj(l,k)local o=l:sub(k,k)if o=='@'then
local dS=l:sub(k+1,k+4)return{dS,dS},k+5
end
if o=='{'then
local c,j={},0
k=k+1
while true do
o=l:sub(k,k)if o=='}'then return c,k+1 end
if o=='='then
local g,w
g,k=sj(l,k+1)
w,k=sj(l,k)c[g]=w
else
local w
w,k=sj(l,k)j=j+1;c[j]=w
end
end
elseif o=='"'then
local C=l:find('"',k+1,true)local w=l:sub(k+1,C-1)if w:find('\2',1,true)then w=w:gsub('\2','"')end
return w,C+1
elseif o=='T'then return true,k+1
elseif o=='F'then return false,k+1
end
local C=l:find(';',k,true)return math.tointeger(tonumber(l:sub(k,C-1))),C+1
end
local vQ,gc,jH={},{},1
local nu={}nu.__index=nu
function nu:index(g)if self.raw then return self.raw[g]~=nil and g or nil end
if type(g)=='number'then return g end
if self.keys and type(g)=='string'and not g:find('[|:]')then
local B,c0=self.keys:find('|'..g..':',1,true)if c0 then return qo(self.keys,c0+1,2)end
end
end
function nu:get(g,Jk)if self.raw then return self.raw[g]end
local k=self:index(g)if not k or k<1 or k>self.total then return nil end
local L=self.base+k-1
local w=vQ[L]if w then return w end
w=sj(q5(L,true),1)if Jk then return w end
if gc[jH]then vQ[gc[jH]]=nil end
gc[jH],vQ[L],jH=L,w,jH%20+1
return w
end
function a.data(aM,j,fO,fX)if type(aM)=='table'then return setmetatable({raw=aM,n=#aM},nu)end
return setmetatable({base=aM,n=j,total=fO,keys=fX},nu)end
function a.common()return q5(0)end
local function EM(cP)return q5(qo(cP,1,3))end
local function Ez(m,i,e)return a.now<tonumber(m)and i or e end
local function Hk(l)
local b=a.st and a.st.hero
return(l:gsub('<([^<>|]*)|([^<>|]*)>',b and b.sex==2 and'%2'or'%1'))end
function a.L(i,e)local l
if a.ru then l=i or e else l=e or i end
if type(l)=='number'then
if l>=0 then return tostring(l)end
l=q5(-l)elseif type(l)~='string'then return l
elseif l:find('\11',1,true)then
if a.zh then l=l:gsub('(\11...) %f[\11]','%1·')end
l=l:gsub('\11(...)',EM)end
if l and l:find('[1',1,true)then
local q=a.st
a.now=q and q.y0 and q.day and q.y0+q.day//336 or 1900
l=l:gsub('%[(1%d%d%d):([^|%]]*)|([^%]]*)%]',Ez)
end
if a.how[5]and l and l:find('<',1,true)then l=Hk(l)end
return l
end
function a.T(f)if type(f)~='table'then return f end
local aE=a.how[4]if aE and f[aE]then return f[aE]end
return a.L(f[1],f[2])end
function a.F(l,...)local i={...}l=l:gsub(a.zh and'·{(%d)}'or' {(%d)}',function(v)if i[tonumber(v)]==''then return''end end)
return(l:gsub('{(%d)}',function(v)return tostring(i[tonumber(v)])end))end
function a.hash(i,e,o,v)local I=0xffffffff
local h=(i or 0)*0x27d4eb2d&I
h=((h~(h>>15))*0x2c1b3c6d+(e or 0))&I
h=((h~(h>>13))*0x297a2d39+(o or 0))&I
h=((h~(h>>16))*0x45d9f3b+(v or 0))&I
h=(h~(h>>15))*0x2c1b3c6d&I
h=(h~(h>>12))*0x297a2d39&I
h=h~(h>>15)return h&0x7fffffff
end
function a.risk(j)local b1=a.st and a.st.level
return b1==1 and j//2 or b1==3 and(j*5+3)//4 or j
end
function a.rnd(j)local q=a.st
local n=(q.rng%127773)*16807-(q.rng//127773)*2836
if n<=0 then n=n+2147483647 end
q.rng=n
return 1+n%j
end
a.DAY=960
local xh={{'001','001'},{'002','002'},{'003','003'},{'004','004'},{'005','005'},{'006','006'},{'007','007'},{'008','008'},{'009','009'},{'00A','00A'},{'00B','00B'},{'00C','00C'}}
local Em={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}function a.year()return a.st.y0+a.st.day//336 end
function a.month()return a.st.day%336//28+1 end
function a.weekday()return a.st.day%7+1 end
function a.weekdayName()return a.T(Em[a.weekday()])end
function a.week()return a.st.day%336//7+1 end
function a.winter()local A=a.month();return A==12 or A<=2 end
function a.dateText()local q=a.st
if a.zh then return a.year()..'年'..a.T(xh[a.month()])..(q.day%28+1)..'日 '..a.weekdayName()end
return a.weekdayName()..' '..(q.day%28+1)..' '..a.T(xh[a.month()])..' '..a.year()
end
function a.dmy(aa,a9)local v,A,m=aa%28+1,aa%336//28+1,(a9 or a.st.y0)+aa//336
return a.zh and string.format('%d.%02d.%02d',m,A,v)or string.format('%02d.%02d.%d',v,A,m)end
function a.clock(M)M=M or a.st.min;return string.format('%d:%02d',6+M//60,M%60)end
function a.span(M)local d=a.L
if M<60 then return M..d(-16554)end
if M%60==0 then return M//60 ..d(-8057)end
return M//60 ..d(-16555)..M%60 ..d(-16554)end
local function BD(w,h)if h==10000 or not w then return w end return w//10000*h+w%10000*h//10000 end
function a.px(w)return BD(w,a.st and a.st.px or 10000)end
function a.wx(w)return BD(w,a.st and a.st.wx or 10000)end
function a.money(o)local AB=o<0
if AB then o=-o end
local l=o>=1000000 and tostring(o//100)or string.format('%d.%02d',o//100,o%100)return(AB and'-$'or'$')..l
end
function a.news(bO,aI,...)local q=a.st
if not q then return end
if aI and aI~=0 and q.hero and aI~=q.hero.town then return end
local j=q.news
table.insert(j,1,{q.day,aI or 0,bO[1],bO[2],...})if#j>40 then j[#j]=nil end
end
function a.newsText(u)local i={}
for g=5,#u do i[g-4]=a.T(u[g])end
return a.F(a.L(u[3],u[4]),table.unpack(i))end
local rS={}function a.on(be,aZ)if be=='clear'then a.on('load',aZ);be='drop'end
rS[be]=rS[be]or{}table.insert(rS[be],aZ)end
function a.fire(be,...)local J=rS[be];if J then for g=1,#J do J[g](...)end end end
function a.note(av)a.said=av end
local function AQ(o)return o>=0x100 and o<=0x17E and(o%2==1)==(o>=0x139 and o<=0x148 or o>=0x179)and 1 or o>=0x100 and o<=0x17E and 2 end
function a.cap(l)local o=utf8.codepoint(l,1)local j=utf8.offset(l,2)or#l+1
if o>=0x430 and o<=0x44F or o>=97 and o<=122 then o=o-32 elseif o==0x451 then o=0x401 elseif o>=0xE0 and o<=0xFE and o~=0xF7 then o=o-32 elseif AQ(o)==2 then o=o-1
elseif(o==0xBF or o==0xA1)and j<=#l then return utf8.char(o)..a.cap(l:sub(j))end
return utf8.char(o)..l:sub(j)end
function a.lower(l)local o=utf8.codepoint(l,1)local j=utf8.offset(l,2)or#l+1
if o>=0x410 and o<=0x42F or o>=65 and o<=90 then o=o+32 elseif o==0x401 then o=0x451 elseif o>=0xC0 and o<=0xDE and o~=0xD7 then o=o+32 elseif AQ(o)==1 then o=o+1 end
return utf8.char(o)..l:sub(j)end
function a.pay(aR,as,O,aP)if O==0 then return end
local q=a.st
local function bz(i,v)if i=='hero'then q.hero.cash=q.hero.cash+v
elseif i=='bank'then q.hero.bank=q.hero.bank+v
elseif i=='world'then
local r=q.world+v
if r>=1000000000 then r=r-1000000000;q.worldBig=q.worldBig+1
elseif r<0 then r=r+1000000000;q.worldBig=q.worldBig-1 end
q.world=r
else local c=q.towns[i[1]];c[i[2]]=c[i[2]]+v end
end
bz(aR,-O);bz(as,O)if a.Funds and(aR=='hero'or aR=='bank'or as=='hero'or as=='bank')then
a.Funds.record(q,aR,as,O,aP)
end
local e=q.book
local fL=aP..'_c'local o=(e[fL]or 0)+O
e[aP]=(e[aP]or 0)+o//100
e[fL]=o%100
end
end
do
local a=Sim
local kC=...a.coldEnv={}local cN,mv={},nil
local bX,uB=0,false
local bL,wy={},false
local W,t2=pcall(string.packsize,'T')a.WIDE=W and t2==8 and 145 or 100
function a.pool(fs)local function V(j)return j*fs//2048*a.WIDE//100 end
a.POOL=fs
a.COLD,a.HARD=V(1280),V(1420)a.FULL,a.GAP=V(1420),150*a.WIDE//100
a.LAST,a.SLACK=V(1520),80*a.WIDE//100
a.ONE=60*a.WIDE//100
if a.U then a.U.TIGHT=V(1470)end
end
a.pool(2048)a.RICH=3600
function a.measure()local DD,xs,vE=4600*a.WIDE//100,48,{}
a.collect()local fs=a.memKB()while fs<DD and pcall(function()vE[#vE+1]=string.rep(' ',xs*1024)end)do fs=fs+xs end
vE=nil
a.collect()a.pool(a.clamp(fs*100//a.WIDE,2048,4600))end
a.coldReads=0
a.hits={}local function k9(cA,fs)while bX>cA and fs>0 do
local aH
for g,c in pairs(cN)do if g~=0 and(not aH or c.at<cN[aH].at)then aH=g end end
cN[aH]=nil
bX,fs=bX-1,fs-a.ONE
end
end
local fL=0
function a.coldTrim(ff,jv)ff=ff or a.COLD
local kX=ff
if not jv and ff>0 then kX=a.clamp(fL+a.SLACK,ff,a.LAST)end
if not mv or bX==0 or uB or a.memKB()<=kX then return end
uB=true
if not jv then a.collect()end
local fs=a.memKB()if fs>ff then k9(ff==0 and 0 or fs>a.HARD and 1 or jv and 2 or 4,fs-ff);a.collect()end
fL=a.memKB()uB=false
end
local function rD(hi)
a.ov=nil
local B,a3=kC(hi)local c=a.ov
a.ov=nil
return c,a3
end
local function f_(hi)if mv==nil then mv=rD(0)~=nil and rD(0)~=nil end
a.coldTrim()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e)end
local c,a3=a.timed('code',rD,hi)
if not c and mv then k9(0,1<<20);a.collect();c,a3=rD(hi)end
if not c then error('cannot read c'..hi..': '..tostring(a3),0)end
a.coldReads=a.coldReads+1
cN[hi],c.at,cN[0]=c,0,a.coldReads
bX=bX+1
if#bL<12 and not wy then bL[#bL+1]=hi end
return c
end
function a.coldAhead(P,H2)while P[1]and rawget(cN,P[1])do table.remove(P,1)end
if not P[1]then return false end
if H2 then
wy=true
local hi=table.remove(P,1)bL[#bL+1]=hi
if not pcall(f_,hi)then while P[1]do table.remove(P)end end
wy=false
end
return true
end
function a.coldFirst()return table.concat(bL,' ')end
setmetatable(cN,{__index=function(B,hi)return f_(hi)end})function a.cold(z)return function(...)local c=cN[z>>8]c.at=cN[0]return c[z&255](...)end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local kM={}a.Fit=kM
local bm zZz.bm0=bm;
local kb=zCc(5682);
kM.start=zCc(5683);
function kM.on(t)return zZz.bm0 and zZz.bm0.on(t)or t end
function kM.close(t)if zZz.bm0 then zZz.bm0.close(t)end end
function kM.layer(r,b)if zZz.bm0 then return zZz.bm0.layer(r,b)end return ctx.layers:create(r,b)end
function kM.font(ah,j,In)return(zZz.bm0 and zZz.bm0.font or ah.size)(ah,j,In)end
function kM.back(j)return zZz.bm0 and zZz.bm0.back(j)or j end
function kM.touch(h,m)if zZz.bm0 then return zZz.bm0.touch(h,m)end return h,m end
kM.name=zCc(5684);

Sim.coldEnv[5634]=function()return kb,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local ag={list={},by={},tag={}}a.K=ag
local uj={__index={cap=0,jobs=0,pop=0,per=0,max=1,from=0,tiers='1'}}local function Q(z,ab,eL,c)c.id,c.name,c.cat=z,ab,eL
setmetatable(c,uj)local j=#ag.list+1
if ag.by[z]then error('duplicate id '..z)end
ag.list[j],ag.by[z]=c,j
for c1 in(c.tags or''):gmatch('%S+')do
ag.tag[c1]=ag.tag[c1]or{}table.insert(ag.tag[c1],j)end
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
local Dx={hut={{{'00K','00K'},100},{{'018','018'},100},{{'019','019'},105},{{'01A','01A'},85},{{'01B','01B'},110}},house={{{'00L','00L'},100},{{'01C','01C'},125},{{'01D','01D'},110},
{{'01E','01E'},95}},rows={{{'01F','01F'},100},{{'01G','01G'},80},{{'01H','01H'},120},{{'01I','01I'},105}},tenement={{{'00N','00N'},100},{{'01J','01J'},115},
{{'01K','01K'},105},{{'01L','01L'},85}},block={{{'00O','00O'},100},{{'01M','01M'},115},{{'01N','01N'},95}},}for z,P in pairs(Dx)do
local aM=ag.list[ag.by[z]]
aM.var={}for w,J in ipairs(P)do
aM.var[w]=setmetatable({name=J[1],pct=J[2],rent=aM.rent*J[2]//100,v=w},{__index=aM})end
end


end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,bj=a.L,a.hash
local K={w=30,h=20,KM=5,TOWNS=24}local mr={{20,13,12},{26,17,18},{30,20,24}}K.size=zCc(5685);
function K.sizeOf(j)return mr[j]end
a.W=K
local lG={{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},{'01X','01X'},
{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},{'01h','01h'},
{'01i','01i'},{'01j','01j'},{'01k','01k'},{'01l','01l'}}K.NAMES=lG
function K.idx(h,m)return m*K.w+h+1 end
function K.xy(k)k=k-1;return k%K.w,k//K.w end
local Dh={{1,0},{0,1},{-1,1},{-1,0},{-1,-1},{0,-1}}local o4={{1,0},{1,1},{0,1},{-1,0},{0,-1},{1,-1}}
function K.side(k,v)local h,m=K.xy(k)local D=(m%2==0 and Dh or o4)[v]local eT,cZ=h+D[1],m+D[2]if eT>=0 and eT<K.w and cZ>=0 and cZ<K.h then return cZ*K.w+eT+1 end
end
K.near=zCc(3843);
function K.dist(i,e)local ce,cf=K.xy(i);local bd,a0=K.xy(e)local EJ,EW=ce-(cf-cf%2)//2,bd-(a0-a0%2)//2
local yQ,yR=EJ-EW,cf-a0
return(math.abs(yQ)+math.abs(yR)+math.abs(yQ+yR))//2
end
local dj={s='w',l='w',p='p',a='p',f='f',h='h',H='h',m='h'}function K.raw(k)return a.st.land:sub(k,k)end
function K.land(k)return dj[a.st.land:sub(k,k)]end
K.free=zCc(3844);
function K.ekey(k,C)if k>C then k,C=C,k end return k*1024+C end
function K.river(k,C)local n=K.riv
if not n then n={};for B,g in ipairs(a.st.riv or{})do n[g]=true end;K.riv=n end
return n[K.ekey(k,C)]end
function K.net()local j=K.nets
if not j then
j={road={},rail={}}for B,n in ipairs(a.st.roads)do
local f=n[5]for g=1,#f-1 do
local L=K.ekey(f[g],f[g+1])j.road[L]=true
if n[4]==1 then j.rail[L]=true end
end
end
K.nets=j
end
return j
end
function K.owner(k)
local D=K.own
if not D then
D={}for z,c in ipairs(a.st.towns)do for B,o in ipairs(c.cells)do D[o]=z end end
K.own=D
end
return D[k]end
function K.around(c,Q)local j,bx=0,{}for B,o in ipairs(c.cells)do
for v=1,6 do
local k=K.side(o,v)if k then
if not bx[k]and K.land(k)==Q and not K.owner(k)then bx[k]=true;j=j+1 end
if Q=='w'and K.river(o,k)then j=j+1 end
end
end
end
return j
end
local fp=zCc(3851);
local GT=zCc(3852);
local uW=zCc(3853);
local mD=zCc(3854);
local GW=zCc(3855);
local DR={4,3,3,3,2,2,2,2,2,2,2,2}
local sH=zCc(3856);
local tD={p=3,a=3,f=4,h=6,H=7,m=15}
local B2=zCc(3845);
local GX=zCc(3857);
local GD=zCc(3858);
local GV=zCc(3859);
K.MODES={{id='foot',name={'01m','01m'},per=15,add=0,fare=0,tire=4},
{id='cart',name={'01n','01n'},per=6,add=20,fare=2,tire=1},{id='bus',name={'01o','01o'},per=2,add=20,fare=3,tire=1,tag='bus',from=1928},{id='train',name={'01p','01p'},per=1,add=30,fare=4,tire=1,tag='train',rail=true},
}K.leg=zCc(5429);
function K.roadsOf(z)local t=K.graph
if not t then
t={}for B,n in ipairs(a.st.roads)do
t[n[1]]=t[n[1]]or{};t[n[2]]=t[n[2]]or{}table.insert(t[n[1]],n);table.insert(t[n[2]],n)end
K.graph=t
end
return t[z]or{}end
K.route=zCc(5430);
local Bm,Bl,df zZz.Bm0=Bm;zZz.Bl1=Bl;zZz.df2=df;
K.reach=zCc(3585);
K.nearest=zCc(3909);
K.NATIONS={{'01q','01q'},{'01S','01S'},{'01r','01r'},{'01s','01s'},{'01t','01t'},{'01u','01u'}}
local GU=zCc(3860);
function K.nat(k)local A=a.st.nat;return A and(A:byte(k)-48)or 1 end
function K.natOf(c)return c.nat or 1 end
function K.natName(g)return a.T(K.NATIONS[(g+a.st.seed)%#K.NATIONS+1])end
K.make=zCc(5686);

Sim.coldEnv[3588]=function()return K,a,zZz end
Sim.coldEnv[3844]=function()return B2,K,a,bj,fp,mD,tD,uW end
Sim.coldEnv[5380]=function()return K,a end
Sim.coldEnv[5636]=function()return B2,DR,GD,GT,GU,GV,GW,GX,K,a,bj,lG,mr,sH,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,bj,ag,K=a.L,a.hash,a.K,a.W
local y={cache={}}a.Town=y
local hc,tb,lH=0,1,2
local function Gy(f)return f&63 end
local function jd(f)return f>>6&3 end
local function i2(f)return f>>8&255 end
local function jn(f)return f>>18&15 end
local function sE(f,o)return f&~(15<<18)|o<<18 end
local function bt(Q,cp,hT,i4,bl)return Q|cp<<6|hT<<8|(i4 or 0)<<16|(bl or 10)<<18 end
y.kindOf,y.stageOf,y.numOf,y.condOf,y.setCond=Gy,jd,i2,jn,sE
function y.ownerOf(f)return f>>16&3 end
function y.wardOf(k)return(k-1)//36+1 end
function y.wardAt(c,dH)for v,o in ipairs(c.cells)do if dH==o then return v end end
end
function y.name(c)return a.T(K.NAMES[c.n])end
function y.pair(c)return K.NAMES[c.n]end
function y.touch(c)y.cache[c.id]=nil end
function y.scan(c)local o=y.cache[c.id]if o then return o end
o={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},up={}}local P,j,cw=ag.list,o.n,o.up
for k=1,#c.plots do
local f=c.plots[k]local Q=f&63
if Q==0 then o.free=o.free+1
else
local cp=f>>6&3
if cp==tb then cw[Q]=(cw[Q]or 0)+1
elseif cp==lH then if f>>18&15==0 then o.ruins=o.ruins+1 else o.shut=o.shut+1 end end
if cp==hc then
local g=P[Q]j[Q]=(j[Q]or 0)+1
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
function y.has(c,c1)local j=y.scan(c).n
for B,Q in ipairs(ag.tag[c1]or{})do if j[Q]then return true end end
return false
end
function y.find(c,c1)local F,dM={},{}for B,Q in ipairs(ag.tag[c1]or{})do dM[Q]=true end
for k=1,#c.plots do
local f=c.plots[k]if dM[f&63]and f>>6&3==hc then F[#F+1]=k end
end
return F
end
function y.at(c,k)local f=c.plots[k]or 0
local g=ag.list[f&63]if g and g.var then g=g.var[a.hash(a.st.seed,c.id*43+k,841)%1000%#g.var+1]end
return g,f
end
function y.isOpen(c,k)local f=c.plots[k];return f and f&63>0 and f>>6&3==hc end
function y.rail(c)for B,n in ipairs(K.roadsOf(c.id))do if n[4]==1 then return true end end
return false
end
function y.class(c)local f=y.pop(c)if c.id==1 then return d(-121)end
return f<150 and d(-122)or f<1500 and d(-123)or d(-124)end
function y.labour(c)local o=y.scan(c)local r=o.res*2//5
return r,r<o.jobs and r or o.jobs,o.jobs
end
y.staff=zCc(5178);
function y.roomAt(c,k)if not y.isOpen(c,k)then return false end
local g,f=y.at(c,k)if g.cap==0 or y.ownerOf(f)==2 then return false end
if i2(f)<g.cap then return true end
return bj(a.st.seed,a.st.day//7,c.id*1000+k,41)%100<g.cap
end
function y.wage(c,aM)local r,B,C=y.labour(c)return aM*(C>r and 110 or r-C>r//10 and 90 or 100)//100
end
function y.rent(c,g,k)local o=y.scan(c)local fh=o.cap-o.res
local bl=k and jn(c.plots[k])or 8
return a.px(g.rent*(fh<o.cap//20 and 130 or fh>o.cap//4 and 85 or 100)//100*(60+bl*5)//100)end
function y.rentAt(c,k)return y.rent(c,y.at(c,k),k)end
function y.rooms(c,ae)local an,r2={}for k=1,#c.plots do
if y.roomAt(c,k)and not(ae and ae.town==c.id and ae.plot==k)then
local z=y.at(c,k).id
local c4=y.rentAt(c,k)if not an[z]or c4<y.rentAt(c,an[z])then an[z]=k end
if not r2 or c4<r2 then r2=c4 end
end
end
return an,r2
end
function y.land(c)return a.px(4000+y.scan(c).res*2)end
function y.spot(c,k)return 100 end
y.price=zCc(5687);
y.fix=zCc(5688);
function y.cost(c,g)return ag.cost(g)end
y.yield=zCc(5689);
local hN=zCc(3846);
local bK=zCc(3847);
local GY=zCc(3861);
y.build=zCc(3862);
y.close=zCc(2305);
y.settle=zCc(3848);
y.leave=zCc(3863);
local function lA(c,g,bM)if g.id=='clinic'and c.projects and(c.projects.clinic or c.projects.gift)then bM=math.max(bM,g.pop)end
if g.cat=='home'or g.cat=='prod'then return nil end
if g.from>a.year()or bM<g.pop then return 0 end
if g.need=='rail'and not y.rail(c)then return 0 end
if g.need=='water'and K.around(c,'w')==0 then return 0 end
local j=1+(g.per>0 and(bM-g.pop)//g.per or 0)return j>g.max and g.max or j
end
local Gj=zCc(3864);
local Bo=zCc(3865);
local B_=zCc(5690);
local function au(c,o,u)
local z,aB=c.id,a.pay
local hj,e8,fA={z,'folk'},{z,'biz'},{z,'gov'}if o.jobs==0 then return end
local bk=a.Towns
local Bb,Ba,wn=o.pub*u//o.jobs,o.prod*u//o.jobs,o.trade*u//o.jobs
local e9=u*500
if e9>c.folk then e9=c.folk>0 and c.folk or 0 end
local FM=(o.n[ag.by.farm]or 0)*ag.list[ag.by.farm].jobs+(o.n[ag.by.fishery]or 0)*ag.list[ag.by.fishery].jobs
local pD=FM*u//o.jobs*1500
local mH=o.res*80
if mH>e9*2//5 then mH=e9*2//5 end
if pD>mH then pD=mH end
aB(hj,e8,pD,'food')
local df=bk and bk.market(c)or 100
aB('world',e8,(Ba*1500-pD)*df//100,'export')aB(e8,hj,(u-Bb)*620,'wages')aB(fA,hj,Bb*620,'wages')local yG=bk and bk.tax(c)or 10
aB(hj,fA,u*620*yG//100,'tax')aB(e8,fA,(Ba*400+wn*200)*yG//100,'tax')
local gd=bk and bk.stateAcc and bk.stateAcc(c)if gd then aB(hj,gd,u*620*bk.ntax(c)//100,'state')end
e9=e9-pD
local ba=e9*13//20
if ba>wn*2000 then ba=wn*2000 end
ba=ba*(bk and bk.trade and bk.trade(c)or 100)//100
aB(hj,e8,ba,'trade')
aB(hj,'world',e9-ba,'import')aB(fA,'world',o.halls*200,'upkeep')aB(e8,'world',o.shops*150,'upkeep')if c.gov<0 then
if gd and bk.canLend(c,-c.gov)then aB(gd,fA,-c.gov,'subsidy')else aB('world',fA,-c.gov,'subsidy')end
end
if c.biz<0 then aB('world',e8,-c.biz,'credit');c.red=(c.red or 0)+1 end
local ak=o.res*2500+100000
if c.gov>ak then aB(fA,gd or'world',c.gov-ak,'remit')end
ak=o.jobs*3000+50000
if c.biz>ak then aB(e8,'world',c.biz-ak,'dividend')end
ak=o.res*1500+10000
if c.folk>ak then aB(hj,'world',c.folk-ak,'savings')end
end
local vV=zCc(5148);
local xQ=zCc(3866);
function y.week(c,dI)local id=false
local gU=y.scan(c).res>0 and not(a.Towns and a.Towns.gone(c))for k=1,#c.plots do
local f=c.plots[k]local cp=f>>6&3
local aE=a.st.self
if cp==tb and not(aE and aE.t==c.id and aE.i==k and y.ownerOf(f)==2)then
local bp=i2(f)-1
if bp<=0 then
c.plots[k]=bt(f&63,hc,0,y.ownerOf(f),10);id=true
if y.ownerOf(f)==2 then a.news(ag.list[f&63].cap>0 and{'01z','01z'}or{'41V','41V'},c.id)
elseif not dI then a.news({'01+','01+'},c.id,y.pair(c),ag.list[f&63].name)end
else c.plots[k]=f-256 end
y.touch(c)elseif cp==lH and f&63>0 then
local j,bl,aE=i2(f)+1,jn(f),y.ownerOf(f)
if bl>0 and j>=12 then
c.plots[k]=bt(f&63,lH,0,aE,bl-1);y.touch(c)elseif bl==0 and j>=250 then
if aE~=2 and gU then c.plots[k]=0;y.touch(c)end
else c.plots[k]=f+256 end
end
end
local o=y.scan(c)local r,u,C=y.labour(c)c.emp=u
if not dI then au(c,o,u)end
if r>C then
local jr=r-C-(dI and 0 or r//20)if jr>0 then y.leave(c,dI and jr*5//2 or jr*5//8+1);id=true end
elseif C>r then
local bY=(C-r)*5//2+1
local fh=o.cap-o.res-(o.cap//12+2)local wr=0
while fh<bY and wr<(dI and 40 or 1)do
wr=wr+1
local ad=xQ(c,o,dI,fh)if not ad then break end
fh=fh+ad
o=y.scan(c)id=true
end
local lS=bY<fh and bY or fh
if lS<0 then lS=0 end
lS=lS*(y.pull and y.pull(c)or 100)//100
if not dI and lS>o.res//40+3 then lS=o.res//40+3 end
if lS>0 and y.settle(c,lS)>0 then id=true end
end
o=y.scan(c)if o.cap-o.res<o.cap//12+2 and xQ(c,o,dI,o.cap-o.res)then id=true end
o=y.scan(c)if not dI and o.cap-o.res>o.cap//4 and(a.st.day//7+c.id)%4==0 then
for Q=1,5 do
local k=(o.n[Q]or 0)>0 and B_(c,Q,true)
if k and o.cap-o.res-ag.list[Q].cap>o.cap//5 then y.close(c,k,'empty');id=true;break end
end
end
if not dI and o.res>0 and not y.has(c,'food')and(o.n[ag.by.farm]or 0)+(o.up[ag.by.farm]or 0)==0 then
if vV(c,ag.by.farm)or y.build(c,ag.by.farm)then id=true end
end
local aR,as=1,#ag.list
if not dI then c.turn=c.turn%#ag.list+1;aR,as=c.turn,c.turn end
for Q=aR,as do
local g=ag.list[Q]local dM=lA(c,g,o.res)if dM then
local cs=o.n[Q]or 0
local ec=cs+(o.up[Q]or 0)if dM>ec then
local ap=y.cost(c,g)
local aA=g.pub and'gov'or'biz'if dI then
if y.build(c,Q,true)then id=true end
elseif vV(c,Q)then
a.pay({c.id,aA},'world',c[aA]>ap//4 and ap//4 or 0,'repair');id=true
elseif g.pub and c.gov>=ap//2 then
if y.build(c,Q)then
a.pay('world',{c.id,'gov'},ap//2,'grant');a.pay({c.id,'gov'},'world',ap,'build');id=true
end
elseif not g.pub and c[aA]>=ap then
if y.build(c,Q)then a.pay({c.id,aA},'world',ap,'build');id=true end
end
elseif cs>0 and lA(c,g,o.res*5//4)<cs then
local k=B_(c,Q)if k then
y.close(c,k,'few')if not dI then a.news({'01-','01-'},c.id,y.pair(c),g.name)end
id=true
end
end
o=y.scan(c)end
end
return id
end
y.year=zCc(5691);
y.found=zCc(3849);

Sim.coldEnv[2309]=function()return a,bt,i2,jn,lH,y end
Sim.coldEnv[3845]=function()return Bo,GY,Gj,K,a,ag,bK,bj,bt,hN,hc,i2,jd,jn,lH,sE,tb,vV,y end
Sim.coldEnv[5125]=function()return bt,hc,jd,jn,lH,y end
Sim.coldEnv[5637]=function()return K,a,ag,bj,hc,i2,jd,jn,lH,sE,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y=a.L,a.K,a.W,a.Town
local E={}a.Hero=E
local Y=a.clamp
E.CAUSE={hunger={'022','022'},cold={'023','023'},ill={'024','024'},age={'025','025'},work={'026','026'},
gloom={'027','027'},tired={'028','028'},}function E.age()local b=a.st.hero;return b.age0+(a.st.day-b.day0)//336 end
function E.top()local i=E.age()local ak=i<=50 and 100 or Y(100-(i-50)*3//2,30,100)if a.BodyParts and a.BodyParts.get(a.st.hero,'lungs')>=1 and ak>90 then ak=90 end
return ak
end
function E.town()return a.st.towns[a.st.hero.town]end
function E.fx(ar,aP)local b=a.st.hero
for g,v in pairs(ar)do
local ak=g=='health'and E.top()or 100
if g=='health'and v<0 and a.st.level==1 and v>-100 then v=-math.max(1,-v*3//4)end
local w=Y(b[g]+v,0,ak)
if g=='health'and w<b.health then
aP=aP or'ill'b.hurt[aP]=(b.hurt[aP]or 0)+b.health-w
if a.Legacy then a.Legacy.loss(b,aP,b.health-w)end
end
b[g]=w
end
end
E.POINTS,E.TOP=24,7
E.STATS={{{'029','029'},{'02A','02A'}},
{{'02B','02B'},{'02C','02C'}},{{'02D','02D'},{'02E','02E'}},{{'02F','02F'},{'02G','02G'}},{{'02H','02H'},{'02I','02I'}},
{{'02J','02J'},{'02K','02K'}},}E.marked=zCc(5661);
function E.q(k)local b=a.st.hero;return(b.stats and b.stats[k]or 4)-4 end
function E.tire(j,hk)if j<=0 then return j end
local v=E.q(2)+(hk and E.q(1)or 0)local b=a.st.hero
if hk and a.BodyParts.works(b,'legs')>=1 and not(b.things and b.things[15])then j=j*3//2 end
return math.max(1,j*(10-v)//10)end
function E.name(b)b=b or a.st.hero
if b.name then return b.name end
if not b.n then return d(-149)end
return a.People.name({f=b.sex==2,n=b.n,s=b.s})end
E.new=zCc(3867);
function E.rumour(c)local an,fh
for B,n in ipairs(K.roadsOf(c.id))do
local p=a.st.towns[n[1]==c.id and n[2]or n[1]]local r,B,C=y.labour(p)local j=C-r+#E.vacancies(p)if j>(fh or 0)then an,fh=p,j end
end
return an
end
local xD={60,25,10,5}local function A1(g,bV)local O=0
for o in g.tiers:gmatch('%d')do O=O+xD[tonumber(o)]end
local j=g.jobs*xD[bV]//O
return j>0 and j or 1
end
function E.pay(c,bV,bt)local j=y.wage(c,ag.tier[bV].pay)
if bt and a.Work and a.Work.payPct then j=j*a.Work.payPct(c,bt,bV)//100 end
return j
end
function E.post(b)local Z=a.st.civ and a.st.civ.of
if Z and a.st.towns[Z.c]then return a.F(d(-150),y.name(a.st.towns[Z.c]))end
local C=b.job
if C then return a.Work.title(a.st.towns[C.town],C.plot,C.tier)end
end
function E.works(b)return b.job~=nil or(a.st.civ and a.st.civ.of)~=nil end
E.leads=zCc(5636);
E.vacancyKey=zCc(5637);
E.nextTier=zCc(5692);
function E.vacancies(c)
local q,F=a.st,{}local o=y.scan(c)if o.vacWeek==q.day//7 then return o.vac end
o.vac,o.vacWeek=F,q.day//7
local r,B,C=y.labour(c)local g7=q.day//7
for k=1,#c.plots do
if y.isOpen(c,k)then
local g=y.at(c,k)if g.jobs>0 then
for o in g.tiers:gmatch('%d')do
local bV=tonumber(o)local eX=bV==4 and 2+A1(g,bV)//2 or 4+A1(g,bV)*(C>r and 6 or 2)if eX>90 then eX=90 end
if a.hash(q.seed,g7,c.id*1000+k,bV)%100<eX then F[#F+1]={plot=k,tier=bV}end
end
end
end
end
return F
end
local D_,D0=8*336,50
E.unfit=zCc(5638);
E.hire=zCc(5693);
E.tax=zCc(5639);
local lj=zCc(5694);
E.employer=zCc(5695);
E.boss=zCc(5696);
E.wage=zCc(5697);
E.settle=zCc(5698);
E.held=zCc(5699);
E.lose=zCc(5700);
E.closed=zCc(2306);
E.illNews={'02R','02R'}E.medicate=zCc(2307);
local function JE(b)local T=b.job
if T then
local es,jR=E.settle(T)if es then
a.news({'02S','02S'},b.town,a.money(es),a.money(jR))
end
if T.miss>=3 then E.lose({'02T','02T'})else T.miss=0 end
end
end
local JH=zCc(2308);
function E.night(b8)local q,b=a.st,a.st.hero
if b.prom and a.Secret then a.Secret.arrival()end
local u_=b8~='street'local Gf=b.health
local ix=a.weekday()if b.job and ix<=6 and b.did.shift~=q.day and not b.ill and b8~='ward'then b.job.miss=b.job.miss+1 end
local vg=0
while vg<2 and b.stock>0 and b.food<=75 do b.stock=b.stock-1;b.food=Y(b.food+35,0,100);vg=vg+1 end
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
local cR=b.ill
if cR then
cR.days=cR.days+1
if cR.sev==1 then
E.fx({health=-2},'ill')if u_ and b.food>0 and cR.days>=cR.len then
b.ill=nil
a.news({'02e','02e'},b.town)
elseif cR.days>cR.len+3 and a.rnd(100)<=15 then
cR.sev=2
a.news({'02f','02f'},b.town)end
else
E.fx({health=-4},'ill')local vR=3
if q.level~=3 and not y.has(E.town(),'heal2')then
vR=vR+(q.level==1 and 3 or 1)+math.max(0,E.q(2))//2
end
if u_ and b.food>=40 and a.rnd(100)<=vR then
cR.sev,cR.len=1,cR.days+5
a.news({'02g','02g'},b.town)
end
end
if b.energy>60 then b.energy=60 end
else
local bc=4
if b.food<30 then bc=bc*2 end
if b8=='street'and a.winter()then bc=bc*4 end
if b.clean<20 then bc=bc*2 end
if E.age()>60 then bc=bc*2 end
bc=bc*(8-E.q(6))//8
if a.BodyParts.get(b,'lungs')>=1 then bc=bc*(a.BodyParts.get(b,'lungs')+1)end
if a.rnd(1000)<=a.risk(bc)then
b.ill={sev=1,days=0,len=4+a.rnd(4)}a.news(E.illNews,b.town)elseif u_ and b.food>=40 then E.fx({health=2})end
end
if b.health>E.top()then b.health=E.top()end
q.day,q.min=q.day+1,0
b.lostDay=Gf-b.health
local aa=q.day
if aa%7==6 then JE(b)end
if aa%7==0 then JH(b)end
for z,c in ipairs(q.towns)do if z%7==aa%7 then y.week(c)end end
if aa%336==0 then E.newYear()end
if a.People then a.People.day()end
if aa%7==0 then a.fire('week')end
a.fire('night',b8)
for g,w in pairs(b.hurt)do b.hurt[g]=w-(w+9)//10 end
if b.health<=0 then E.die()end
end
E.newYear=zCc(5701);
E.die=zCc(5702);

Sim.coldEnv[2310]=function()return E,a,ag,y end
Sim.coldEnv[3846]=function()return E,a end
Sim.coldEnv[5638]=function()return D0,D_,E,K,a,ag,d,lj,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah=a.L,a.F
local E=a.Hero
local cO={}a.BodyParts=cO
local tv={{id='eyes',n={'02i','02i'},lv={{'02j','02j'},{'02k','02k'},{'02l','02l'},{'02m','02m'}},st={{},{},{6,2},{6,3}},aid={2,{'02n','02n'}}},
{id='ears',n={'02o','02o'},lv={{'02p','02p'},{'02q','02q'},{'02r','02r'}},st={{},{},{}},aid={2,{'02s','02s'}}},{id='arms',n={'02t','02t'},lv={{'02u','02u'},{'02v','02v'},{'02w','02w'}},st={{},{3,1},{1,2,3,2}},aid={2,{'02x','02x'}}},
{id='legs',n={'02y','02y'},lv={{'02u','02u'},{'02z','02z'},{'02+','02+'}},st={{},{3,1},{3,2,2,1}},aid={2,{'02-','02-'}}},{id='back',n={'030','030'},lv={{'031','031'},{'032','032'}},st={{},{}}},
{id='lungs',n={'033','033'},lv={{'02u','02u'},{'034','034'},{'035','035'}},st={{},{},{2,1}}},{id='heart',n={'036','036'},lv={{'037','037'},{'038','038'}},st={{},{}}},{id='stomach',n={'039','039'},lv={{'03A','03A'},{'03B','03B'}},st={{},{}}},
{id='appendix',n={'03C','03C'},lv={{'03D','03D'},{'03E','03E'}},st={{},{}}},}local h7={}for k,f in ipairs(tv)do h7[f.id]=f end
cO.PARTS=tv
cO.AIL={heart='heart',tb='lungs',ulcer='stomach',back='back',copd='lungs',sugar='blood',tumor='any'}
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
cO.rec=ac
local function a4(z)return h7[z]end
function cO.get(b,z)return ac(b)[z]or 0 end
function cO.works(b,z)local w=cO.get(b,z)local f=a4(z)if w>0 and f.aid and b.aid and b.aid[z]and w<=f.aid[1]then return 0 end
return w
end
cO.set=zCc(5703);
cO.give=zCc(5704);
function cO.name(z)return a4(z).n end
cO.word=zCc(5705);
local DG={see={'03F','03F'},hear={'03G','03G'},
arm={'03H','03H'},leg={'03I','03I'},back={'03J','03J'},lungs={'03K','03K'},heart={'03L','03L'},
}local function am(g)return a.T(DG[g])end
cO.able=zCc(5640);
function cO.marked(b)ac(b)for B,z in ipairs({'eyes','ears','arms','legs'})do if cO.works(b,z)>=(z=='eyes'and 2 or 1)then return true end end
return false
end
cO.lines=zCc(2601);
local Eo={{'drive',{'03M','03M'}},{'cycle',{'03N','03N'}},{'heavy',{'03O','03O'}},
{'army',{'03P','03P'}},{'fight',{'03Q','03Q'}},{'see',{'03R','03R'}}}function cO.closed(b)local F={}for B,r in ipairs(Eo)do if cO.able(b,r[1])then F[#F+1]=a.T(r[2])end end
return table.concat(F,', ')
end
local function eX(j)return a.rnd(1000)<=j end
local De={mine=true,plant=true,factory=true,sawmill=true}a.on('year',zCc(5706))a.on('week',function()local b=a.st and a.st.hero
if not b or b.dead or b.ill or b.jail or not a.winter()then return end
local i,Ae=E.age(),cO.get(b,'lungs')local bc=3*(Ae+1)*(i>=65 and 4 or i<=5 and 2 or 1)*(b.home and 1 or 3)if a.rnd(10000)>bc then return end
b.ill={sev=2,days=0,len=10,k='pneu'}E.fx({health=-math.min(12,math.max(0,b.health-10))},'ill')a.news({'03V','03V'},0)if Ae==0 and a.rnd(10)==1 then cO.set(b,'lungs',1)end
end)cO.aids=zCc(5204);
cO.PARTS_WORD=zCc(5707);

Sim.coldEnv[2567]=function()return a,cO,tv end
Sim.coldEnv[5127]=function()return a,cO,d end
Sim.coldEnv[5639]=function()return De,E,a,a4,ac,am,cO,eX,h7 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,E,y=a.L,a.F,a.Hero,a.Town
local Y,M,N=a.clamp,math.min,math.max
local aV={}a.Self=aV
local qT={honest='crook',crook='honest',kind='cruel',cruel='kind',brave='coward',coward='brave',generous='greedy',greedy='generous',
diligent='lazy',lazy='diligent',careful='reckless',reckless='careful',loyal='faithless',faithless='loyal',modest='vain',vain='modest'}aV.OPP=qT
aV.mark=zCc(4865);
function aV.good()return aV.trail('kind')+aV.trail('generous')end
local tj=10
aV.far=zCc(5641);
a.on('night',function()local b=a.st and a.st.hero
if b and not b.dead and not(b.arr and b.arr[1]==b.town)then b.arr={b.town,a.st.day}end
end)function aV.trail(g)local c=a.st.hero.trail or{};return(c[g]or 0)-(c[qT[g]]or 0)end
function aV.assets(b)b=b or a.st.hero
local F={{'cash',b.cash},{'bank',b.bank}}for B,c in pairs(a.st.towns)do
if c.plots then
for k=1,#c.plots do
if c.plots[k]>>16&3==2 then
local g=y.at(c,k)local Q=b.home and b.home.own and b.home.town==c.id and b.home.plot==k and'home'or a.Biz and a.Biz.of and a.Biz.of(c,k)and'biz'or g and'house'or'plot'F[#F+1]={Q,y.price(c,k),c.id,k}end
end
end
end
if a.Things and a.Things.worth then local w,j=a.Things.worth();if j>0 then F[#F+1]={'car',w}end end
if a.Money and a.Money.papers then local w=a.Money.papers();if w>0 then F[#F+1]={'paper',w}end end
return F
end
local function jW(b)local r=0
for B,i in ipairs(aV.assets(b))do r=r+i[2]end
local bF=a.st.px or 10000
return r//100*10000//bF
end
aV.wealth=jW
local h5={}function aV.class(b)b=b or a.st.hero
if h5.day~=a.st.day or h5.cash~=b.cash or h5.bank~=b.bank or h5.h~=b then h5.day,h5.cash,h5.bank,h5.h,h5.w=a.st.day,b.cash,b.bank,b,jW(b)end
local r=h5.w
return r<20 and 1 or r<150 and 2 or r<2000 and 3 or r<10000 and 4 or 5
end
local ez={day=-1}function aV.tags(b)b=b or a.st.hero
local q=a.st
if ez.day==q.day and ez.h==b and ez.cash==b.cash then return ez.t end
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
local gj=b.fame and b.fame[b.town]or 0
c.famous,c.unknown,c.notorious=gj>=50,gj<10 and gj>-10,gj<=-30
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
local r3,dQ=false,false
for B,f in ipairs(b.pp or{})do if f.mate then r3=true end end
dQ=q.fam and q.fam.kids and#q.fam.kids>0 or false
c.married,c.parent=r3,dQ
local p=E.q
c.strong,c.weak=p(1)>=2,p(1)<=-2
c.sharp,c.slow=p(4)>=2,p(4)<=-2
c.charming,c.plain=p(5)>=2,p(5)<=-2
c.lucky,c.unlucky=p(6)>=2,p(6)<=-2
c.dirty=(b.clean or 50)<30
c.dressed=(b.dress or 0)>50
for B,g in ipairs({'honest','kind','brave','generous','diligent','careful','loyal','modest'})do
local w=aV.trail(g)c[g],c[qT[g]]=w>=2,w<=-2
end
if a.Perks then for g in pairs(b.perks or{})do c['pk_'..g]=true end end
local jT=b.tm and b.tm.have
if jT then for g in pairs(jT)do c['te_'..g]=true end end
ez.day,ez.h,ez.cash,ez.t=q.day,b,b.cash,c
return c
end
function aV.is(c1)return aV.tags()[c1]and true or false end
function aV.touch()ez.day=-1;h5.day=-1 end
local zi=zCc(3868);
a.on('begin',zi);a.on('clear',zi)aV.regardParts=zCc(5642);
aV.regard=zCc(5643);
function aV.meetWord(n)local k=Y(n,-3,3)+4
return(d(-242)):match(('[^|]*|'):rep(k-1)..'([^|]*)')
end
aV.lean=zCc(4866);
aV.fame=zCc(4867);
local function mi(g,b)if g=='age'then return E.age()elseif g=='regard'then return aV.regard()elseif g=='class'then return aV.class(b)elseif g=='fame'then return b.fame and b.fame[b.town]or 0
elseif g=='edu'then return b.edu or 0 elseif g=='tier'then return b.job and b.job.tier or 0
elseif g=='cash'then aV.class(b);return h5.w
elseif g:sub(1,6)=='trail.'then return aV.trail(g:sub(7))elseif g:sub(1,2)=='n.'then return a.Check.n(g:sub(3))elseif g:sub(1,3)=='sk.'then return a.Check.sk(g:sub(4))elseif g:sub(1,4)=='rep.'then return a.Rep and a.Rep.get(g:sub(5))or 0
elseif g=='yrs'then return b.arr and b.arr[1]==b.town and(a.st.day-b.arr[2])//336 or 0
elseif g=='skill'then return b.skill or 0
elseif g=='kids'then return a.st.fam and a.st.fam.kids and#a.st.fam.kids or 0
elseif g:match('^s%d$')then return b.stats[tonumber(g:sub(2))]or 0 end
return 0
end
local function I9(l,b,c)local g,cE,j=l:match('^([%w%.]+)([<>=]+)(%-?%d+)$')if g then
local w,A=mi(g,b),tonumber(j)if cE=='>='then return w>=A elseif cE=='<='then return w<=A elseif cE=='>'then return w>A elseif cE=='<'then return w<A end
return w==A
end
if l:sub(1,1)=='!'then return not c[l:sub(2)]end
return c[l]and true or false
end
function aV.match(gG)if not gG or gG==''then return true end
local b=a.st.hero
local c=aV.tags(b)for l in gG:gmatch('%S+')do if not I9(l,b,c)then return false end end
return true
end
function aV.weight(gG)if not gG or gG==''then return 100 end
local r=100
for a4 in gG:gmatch('%S+')do
local bl,d5=a4:match('^(.-):(%d+)$')if bl and aV.match((bl:gsub('&',' ')))then r=r*tonumber(d5)//100 end
end
return r
end
local wO=a.data(1,0,88,"|b_dog:01|b_gas:02|b_river:03|b_mush:04|b_roof:05|b_bone:06|house_mice:07|house_wall:08|house_leak:08|house_guests:09|house_lodger:0A|house_orchard:0B|req_1:0C|req_2:0D|req_3:0E|req_4:0F|req_5:0G|req_6:0H|pal_fish:0I|pal_drink:0J|pal_blood:0K|pal_alibi:0L|pal_money:0M|pal_wed:0N|pal_bet:0O|pal_word:0P|pal_home:0Q|wk_e1:0R|wk_e2:0S|wk_e3:0T|wk_e4:0U|wk_e5:0V|wk_e6:0W|wk_e7:0X|wk_e8:0Y|wk_e9:0Z|wk_j1:0a|wk_j2:0b|wk_j3:0c|wk_j4:0d|clash_3:0e|clash_4:0f|clash_5:0g|clash_6:0h|clash_7:0A|clash_8:0i|en_10:0j|en_11:0k|en_12:0l|en_13:0m|en_14:0A|en_15:0n|en_16:0o|en_17:0p|en_18:0q|en_19:0r|en_20:0s|en_21:0t|s_blind:0u|s_lame:0v|s_deaf:0w|s_rich:0x|s_ball:0y|s_bread:0z|s_shoes:0+|s_papers:0-|s_record:10|s_trusted:11|s_fence:12|s_seat:13|s_vet:14|s_scar:15|s_famous:16|s_notor:17|s_letters:18|s_lecture:19|s_woman:1A|s_young:1B|s_kids:1C|s_spouse:1D|s_owed:1E|s_night:1F|d_wallet:1G|d_old:1H|d_class:1I|q_debtor:1J|fk_fire:1K|fk_sign:1L|fk_med:1M|fk_card:1N|fk_door:1O")aV.AFF=wO
aV.choose=zCc(5162);
aV.need=zCc(3376);
aV.deed=zCc(4868);
local xi={health={'03r','03r'},energy={'03s','03s'},food={'03t','03t'},mood={'03u','03u'},fame={'03v','03v'},skill={'03w','03w'},stock={'03x','03x'},trust={'03y','03y'},
cond={'03z','03z'},clean={'03+','03+'},rec={'03-','03-'}}local function oI(j)return(j>0 and' +'or' ')..j end
aV.apply=zCc(2309);
aV.words=zCc(3602);

Sim.coldEnv[2312]=function()return E,M,N,Y,a,aV,d,oI,xi,y end
Sim.coldEnv[3336]=function()return a,aV,ah,d end
Sim.coldEnv[3592]=function()return a end
Sim.coldEnv[3848]=function()return ez,h5 end
Sim.coldEnv[4872]=function()return N,Y,a,aV,qT end
Sim.coldEnv[5128]=function()return a,aV,wO end
Sim.coldEnv[5640]=function()return E,Y,a,aV,d,tj end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,aV=a.L,a.Hero,a.Self
local Y,M,N=a.clamp,math.min,math.max
local bs={}a.Check=bs
bs.cnt=zCc(4869);
function bs.n(g)local o=a.st.hero.cnt;return o and o[g]or 0 end
bs.SK={{'talk',{'042','042'},'market shop store bank offices townhall'},{'trade',{'043','043'},'market shop store inn'},{'lead',{'044','044'},''},{'med',{'045','045'},'clinic hospital pharmacy'},
{'surv',{'046','046'},'farm fishery sawmill'},{'fight',{'047','047'},'police'},{'shoot',{'048','048'},'police'},{'sneak',{'049','049'},''},{'probe',{'04A','04A'},'police court paper'},
{'speech',{'04B','04B'},'theatre club paper court school'},{'money',{'04C','04C'},'bank offices'},{'manage',{'04D','04D'},''},{'build',{'04E','04E'},'workshop sawmill'},{'cook',{'04F','04F'},'tavern cafe restaurant inn'},
{'drive',{'04G','04G'},'depot station port'},{'teach',{'04H','04H'},'school college university library'},{'mind',{'04I','04I'},'hospital church'},{'law',{'04J','04J'},'court townhall police'},{'eng',{'04K','04K'},'factory plant mine workshop fire'},
}bs.SKBY={}for k,l in ipairs(bs.SK)do bs.SKBY[l[1]]=k end
function bs.sk(z)local c=a.st.hero.sk;return c and c[z]or 0 end
bs.cap=zCc(4870);
bs.learn=zCc(4871);
local Dy={{'04L','04L'},{'04M','04M'},{'012','012'},{'04N','04N'},{'04O','04O'},{'04P','04P'}}bs.level=zCc(5169);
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
local gu={tired={'04X','04X'},hurt={'04Y','04Y'},ill={'024','024'},low={'04Z','04Z'},
skill={'03w','03w'},trade={'04a','04a'},years={'04b','04b'},hard={'04c','04c'},easy={'04d','04d'},body={'04e','04e'},feat={'04f','04f'},them={'04g','04g'},friend={'04h','04h'}}
bs.PART=gu
bs.odds=zCc(4873);
bs.word=zCc(4874);
local Gu=zCc(4875);
bs.roll=zCc(4876);
local DS={[2]={'04r','04r'},[1]={'04s','04s'},[0]={'04t','04t'},[-1]={'04u','04u'},[-2]={'04v','04v'}}
bs.say=zCc(4877);

Sim.coldEnv[4617]=function()return E,Y,a,aV,bs end
Sim.coldEnv[4873]=function()return DS,E,Gu,M,N,Y,a,aV,bs,d,gu end
Sim.coldEnv[5129]=function()return Dy,a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aV,bs=a.L,a.Self,a.Check
local j4={}a.Perks=j4
j4.LIST=a.data(89,36,36,nil)j4.has=zCc(4670);
j4.bonus=zCc(4878);
function j4.week()local q=a.st
local b=q.hero
if not b or b.dead then return end
b.perks=b.perks or{}if aV.is('married')then bs.cnt('famweeks')end
for k=1,j4.LIST.n do
local u=j4.LIST:get(k)local cN,zK=b.perks[u[1]],aV.match(u[5])
if not cN and zK then
b.perks[u[1]]=q.day
aV.touch()if a.Press then a.Press.note('life',u[7]and{'06f','06f'}or{'06g','06g'},0,u[2],u[4])end
elseif cN and u[7]and not zK then
b.perks[u[1]]=nil
aV.touch()if a.Press then a.Press.note('life',{'06h','06h'},0,u[2])end
end
end
end
a.on('week',j4.week)local Ih=bs.roll
bs.roll=zCc(4879);
local cd
a.on('week',function()local b=a.st.hero
if not b or b.dead then return end
local gN=aV.class(b)
if cd and cd>=3 and gN==1 then bs.cnt('ruin');bs.cnt('crisis')end
if(b.health or 100)<25 and a.st.day-(b.crisisDay or-999)>336 then b.crisisDay=a.st.day;bs.cnt('crisis')end
cd=gN
end)a.on('begin',function()cd=nil end);a.on('clear',function()cd=nil end)
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead or q.day%28>=7 then return end
local Bz=b.cnt and b.cnt.sh0
if Bz and b.job then
local j=(b.shifts or 0)-Bz
if j>=22 then aV.mark('diligent')elseif j<8 then aV.mark('lazy')end
end
b.cnt=b.cnt or{}b.cnt.sh0=b.shifts or 0
end)
Sim.coldEnv[4618]=function()return a end
Sim.coldEnv[4874]=function()return Ih,a,j4 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aV,y=a.L,a.Self,a.Town
local Y=a.clamp
local eb={}a.Rep=eb
eb.G={'workers','biz','police','crime','gov','intel','army','med','church','press'}eb.NAME={workers={'06i','06i'},biz={'06j','06j'},police={'06k','06k'},crime={'06l','06l'},
gov={'06m','06m'},intel={'06n','06n'},army={'06o','06o'},med={'06p','06p'},church={'06q','06q'},press={'06r','06r'}}eb.GIVES={workers={'06s','06s'},biz={'06t','06t'},
police={'06u','06u'},crime={'06v','06v'},gov={'06w','06w'},intel={'06x','06x'},
army={'06y','06y'},med={'06z','06z'},church={'06+','06+'},press={'06-','06-'}}local j1={farm='workers',fishery='workers',sawmill='workers',mine='workers',workshop='workers',factory='workers',plant='workers',
station='workers',depot='workers',port='workers',fire='workers',bath='workers',park='workers',stadium='workers',market='biz',shop='biz',store='biz',tavern='biz',cafe='biz',restaurant='biz',inn='biz',bank='biz',offices='biz',police='police',court='gov',townhall='gov',post='gov',school='intel',college='intel',university='intel',library='intel',
theatre='intel',cinema='intel',club='intel',clinic='med',hospital='med',pharmacy='med',church='church',paper='press'}function eb.of(Gx)return j1[Gx]end
eb.at=zCc(4104);
function eb.get(t)local n=a.st.hero.rep;return n and n[t]or 0 end
eb.add=zCc(2310);
local Da={honest={'police',1,'crime',-1},crook={'police',-2,'crime',2,'biz',-1},kind={'church',2,'workers',1},cruel={'workers',-2,'church',-2,'crime',1},brave={'army',1,'workers',1},coward={'army',-2},
generous={'church',2,'workers',1},greedy={'workers',-1,'church',-1,'biz',1},diligent={'biz',1,'workers',1},lazy={'biz',-1},loyal={'workers',1},faithless={'workers',-2,'biz',-1},modest={'church',1},vain={'intel',-1}}local GZ=aV.mark
aV.mark=zCc(4880);
a.on('week',zCc(2311))eb.word=zCc(4656);
eb.hire=zCc(5662);

Sim.coldEnv[2315]=function()return Y,a,aV,eb end
Sim.coldEnv[4107]=function()return j1,y end
Sim.coldEnv[4619]=function()return d end
Sim.coldEnv[4875]=function()return Da,GZ,eb end
Sim.coldEnv[5643]=function()return a,eb end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E=a.L,a.K,a.W,a.Town,a.Hero
local X={list={},by={}}a.A=X
local uj={__index={mins=0,cost=0,tire=0,from=0,to=a.DAY+1}}local function aJ(z,eL,ab,c)if X.by[z]then error('duplicate id '..z)end
c.id,c.cat,c.name=z,eL,ab
setmetatable(c,uj)X.list[#X.list+1]=c
X.by[z]=c
return c
end
X.register=aJ
X.CATS={{'food',{'077','077'}},{'rest',{'078','078'}},{'care',{'079','079'}},{'study',{'07A','07A'}},{'deal',{'07B','07B'}}}function X.place(i,k)
local c=E.town()if not i.tag then return 0 end
if k then
if not y.isOpen(c,k)then return end
for c1 in(y.at(c,k).tags or''):gmatch('%S+')do if c1==i.tag then return k end end
return
end
return y.find(c,i.tag)[1]end
a.medCost=zCc(3589);
local function lT(i,c,k)local o=type(i.cost)=='function'and i.cost(c,k)or i.cost
if not o or o<=0 then return o end
o=a.px(o)if i.cat=='care'and i.id~='cure'then return a.medCost(o)end
return o
end
X.costOf=lT
function X.start(i)local A=a.st.min;return A<i.from and i.from or A end
function X.can(i,k,h)local q,b,c=a.st,a.st.hero,E.town()if b.dead then return d(-460),'other'end
local bt=X.place(i,k)if not bt then return d(-461),'place'end
if i.home and not(b.home and b.home.town==c.id and y.isOpen(c,b.home.plot))then return d(-462),'place'end
if i.job and not(b.job and b.job.town==c.id and y.isOpen(c,b.job.plot))then return d(-463),'place'end
if i.week and a.weekday()==7 then return d(-464),'hours'end
local fi=X.start(i)if fi>=i.to and i.late then return a.T(i.late),'hours'end
if fi>=i.to then return a.F(d(-465),a.clock(i.to)),'hours'end
if fi+i.mins>a.DAY then return d(-466),'time'end
local ap=lT(i,c,bt)if b.cash<ap then return a.F(d(-256),a.money(ap)),'cash'end
if b.energy<E.tire(i.tire,i.id=='shift'and b.job and b.job.tier==1)then return d(-467),'tired'end
if i.once and b.did[i.id..(i.tag and bt or'')]==q.day then return d(-468),'other'end
if i.need and a.Self then
local am=a.Self.need(i.need)if am then return am,'other'end
end
if i.test then
local am=i.test(b,c,bt,h)if am then return am,'other'end
end
end
function X.run(i,k,h)local am,Q=X.can(i,k,h)if am then return false,am,Q end
local q,b,c=a.st,a.st.hero,E.town()local bt=X.place(i,k)local ap=lT(i,c,bt)q.min=X.start(i)+i.mins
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
local Dm={market=55,shop=70,store=85}aJ('buy_food','food',{'07M','07M'},{tag='food',mins=30,to=720,cost=function(c,k)local g=k and k>0 and y.at(c,k);return g and Dm[g.id]or 70 end,test=function(b)if b.stock>14 then return d(-471)end end,
run=function(b)b.stock=b.stock+14;return d(-472)end})aJ('meal','food',{'07P','07P'},{tag='meal',mins=40,cost=18,from=120,fx={food=45,mood=3},done={'07Q','07Q'}})
aJ('dine','food',{'07R','07R'},{tag='dine',mins=90,cost=60,from=360,fx={food=60,mood=10},need={rule='!dirty',regard=-2,why={'07S','07S'}},
done={'07T','07T'}})aJ('coffee','food',{'07U','07U'},{tag='coffee',mins=30,cost=8,from=60,fx={energy=8,mood=4},done={'07V','07V'}})aJ('snack','food',{'07W','07W'},{mins=15,
test=zCc(3377),run=zCc(3381)})aJ('drink','rest',{'07a','07a'},{tag='drink',mins=90,cost=15,from=600,fx={mood=12,energy=-5},
done={'07b','07b'},meet=true})aJ('movie','rest',{'07c','07c'},{tag='movie',mins=120,cost=10,from=600,fx={mood=14},done={'07d','07d'}})
aJ('show','rest',{'07e','07e'},{tag='show',mins=180,cost=40,from=720,fx={mood=22},done={'07f','07f'}})aJ('dance','rest',{'07g','07g'},{tag='dance',mins=150,cost=6,tire=10,from=720,fx={mood=12},
done={'07h','07h'},meet=true})aJ('read','rest',{'07i','07i'},{tag='read',mins=90,week=true,to=780,fx={mood=5},run=zCc(5708)})
aJ('sport','rest',{'07k','07k'},{tag='sport',mins=120,cost=4,tire=15,fx={mood=8,health=1},done={'07l','07l'}})aJ('walk','rest',{'07m','07m'},{tag='walk',mins=60,fx={mood=6},done={'07n','07n'}})
aJ('pray','rest',{'07o','07o'},{tag='pray',mins=60,to=720,fx={mood=6},done={'07p','07p'},meet=true})aJ('stroll','rest',{'07q','07q'},{mins=60,fx={mood=3},once=true,done={'07r','07r'}})
aJ('wash','rest',{'07s','07s'},{tag='wash',mins=60,cost=6,from=120,fx={mood=3},run=function(b)b.clean=100;return d(-503)end})aJ('doctor','care',{'07u','07u'},{tag='heal1',mins=60,cost=40,week=true,to=720,
test=zCc(3590),
run=zCc(5709)})aJ('ward','care',{'07z','07z'},{tag='heal2',cost=300,week=true,to=720,test=zCc(3591),
run=zCc(5710)})local G5=zCc(5205);
aJ('medicine','care',{'083','083'},{tag='medicine',mins=20,cost=25,to=720,
test=G5,run=function(b)E.medicate(b,3)return d(-516)end})for cv=1,3 do
aJ('study'..cv,'study',({{'085','085'},{'086','086'},{'087','087'}})[cv],
{tag='study'..cv,once=true})end
aJ('put','deal',{'088','088'},{tag='bank',mins=20,week=true,to=660,test=zCc(3330),
run=zCc(5711)})aJ('take','deal',{'08B','08B'},{tag='bank',mins=20,week=true,to=660,
test=zCc(5712),run=zCc(5713)})
aJ('paper','deal',{'08E','08E'},{tag='ads',mins=20,cost=2,once=true,run=zCc(5714)})
aJ('clothes','deal',{'08G','08G'},{tag='goods',mins=40,cost=250,to=720,test=zCc(5206),run=function(b)b.dress=100;return d(-530)end})
aJ('letter','deal',{'08J','08J'},{tag='mail',mins=30,cost=3,week=true,to=660,test=zCc(5715),run=zCc(5716)})
aJ('shift','work',{'08P','08P'},{job=true,mins=480,tire=45,to=181,once=true,late={'08Q','08Q'},test=zCc(5717),run=zCc(5718)})X.ODD=45
local o5=a.data(125,16,16,nil)local xv={'305 farm 9999','404 port 9999','304 market 9999','508 fishery 9999','607 farm 9999','608 market 9999','609 any 9999','810 farm 9999','810 market 9999','911 farm 9999','1202 port 1935','1102 station 1955','1203 fishery 9999','1103 market 9999','1202 station 9999','0 any 9999'}
X.season=zCc(3887);
aJ('odd','work',{'091','091'},{tag='odd',mins=240,tire=30,to=540,once=true,test=zCc(3888),run=zCc(5889)})local pH=zCc(5890);
local eW=zCc(5891);
local function l4(z,ab,c)c.rich,c.cat=true,'rest';return aJ(z,'rest',ab,c)end
l4('opera',{'097','097'},{tag='show',y0=1860,mins=200,cost=1800,from=720,fx={mood=20},meet=true,
run=zCc(5892)})
l4('races',{'09A','09A'},{tag='sport',y0=1870,mins=240,cost=1600,from=600,fx={mood=10},meet=true,run=zCc(5893)})l4('waters',{'09D','09D'},{tag='wash',y0=1850,mins=300,cost=1200,fx={mood=15,health=4,energy=30},
done={'09E','09E'}})l4('portrait',{'09F','09F'},{mins=180,cost=12000,from=480,to=960,
test=zCc(5894),run=zCc(5895)})
l4('balloon',{'09I','09I'},{tag='walk',y0=1880,y1=1940,mins=180,cost=6000,from=480,to=900,run=zCc(5896)})l4('ball',{'09L','09L'},{home=true,mins=300,cost=20000,from=600,
test=zCc(5897),run=zCc(5898)})l4('fountain',{'09P','09P'},{tag='walk',mins=120,cost=480000,from=480,to=900,test=zCc(5899),
run=zCc(5900)})l4('steamer',{'09T','09T'},{tag='sea',y0=1850,mins=360,cost=3600,from=480,to=600,fx={mood=30,health=3,energy=20},meet=true,run=function()eW();return d(-606)end})
aJ('dacha','rest',{'09V','09V'},{tag='train',rich=true,y0=1860,mins=60,cost=3000,to=960,test=zCc(5901),
run=function(b)b.dacha=a.year();return d(-610)end})X.shown=zCc(3378);
aJ('apply','work',{'09Z','09Z'},{mins=60,week=true,to=660,test=zCc(5644),run=zCc(5663)})aJ('raise','work',{'09h','09h'},{job=true,mins=30,week=true,to=660,test=zCc(5902),run=zCc(5903)})aJ('quit','work',{'09m','09m'},{job=true,sure=true,
run=zCc(5904)})X.flatPrice=zCc(4105);
X.flatFee=zCc(5905);
X.sellFlat=zCc(5906);
aJ('rent','home',{'09o','09o'},{mins=60,cost=function(c,k)return 0 end,test=zCc(4097),
run=zCc(5907)})aJ('buy_home','home',{'09u','09u'},{mins=120,week=true,to=660,test=zCc(5207),run=zCc(5908)})aJ('sell_home','home',{'09+','09+'},{home=true,sure=true,mins=120,week=true,to=660,test=zCc(5909),run=zCc(5910)})aJ('leave_home','home',{'0A1','0A1'},{sure=true,
test=zCc(4098),run=function(b)b.home=nil;return d(-644)end})
X.ownHome=zCc(4099);
aJ('build_home','home',{'0A5','0A5'},{tag='office',test=function()return d(-646)end,run=function()return''end})
aJ('buy','own',{'0A7','0A7'},{mins=120,week=true,to=660,test=zCc(5208),run=zCc(5911)})aJ('sell','own',{'0AF','0AF'},{sure=true,mins=120,week=true,to=660,
test=zCc(5912),run=zCc(5913)})aJ('move_in','home',{'0AJ','0AJ'},{mins=60,
test=zCc(5914),run=zCc(5915)})aJ('sleep_home','sleep',{'0AN','0AN'},{home=true,run=function()E.night('home');return d(-664)end})
aJ('sleep_inn','sleep',{'0AP','0AP'},{tag='bed',cost=20,run=function()E.night('inn');return d(-666)end})
aJ('sleep_out','sleep',{'0AR','0AR'},{run=function()E.night('street');return d(-668)end})aJ('go','road',{'0AT','0AT'},{
test=zCc(5916),run=zCc(5917)})
Sim.coldEnv[3340]=function()return E,a,d,lT end
Sim.coldEnv[3596]=function()return E,a,d end
Sim.coldEnv[3852]=function()return X,a,d,o5,xv,y end
Sim.coldEnv[4108]=function()return a,d,y end
Sim.coldEnv[5132]=function()return a,d,y end
Sim.coldEnv[5644]=function()return E,a,ag,d,y end
Sim.coldEnv[5900]=function()return E,K,X,a,ag,d,eW,pH,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X=a.L,a.K,a.W,a.Town,a.Hero,a.A
local _={}a.People=_
local ts={{'0AZ','0AZ'},{'0Aa','0Aa'},{'0Ab','0Ab'},{'0Ac','0Ac'},{'0Ad','0Ad'},{'0Ae','0Ae'},{'0Af','0Af'},{'0Ag','0Ag'},{'0Ah','0Ah'},{'0Ai','0Ai'},{'0Aj','0Aj'},{'0Ak','0Ak'}}
local tJ={{'0Al','0Al'},{'0Am','0Am'},{'0An','0An'},{'0Ao','0Ao'},{'0Ap','0Ap'},{'0Aq','0Aq'},{'0Ar','0Ar'},{'0As','0As'},{'0At','0At'},{'0Au','0Au'},{'0Av','0Av'},{'0Aw','0Aw'}}local o0={{'0Ax','0Ax'},{'0Ay','0Ay'},{'0Az','0Az'},{'0A+','0A+'},{'0A-','0A-'},{'0B0','0B0'},
{'0B1','0B1'},{'0B2','0B2'},{'0B3','0B3'},{'0B4','0B4'},{'0B5','0B5'},{'0B6','0B6'},{'0B7','0B7'},{'0B8','0B8'},{'0B9','0B9'},{'0BA','0BA'}}_.join=zCc(5918);
_.first=zCc(5919);
_.last=zCc(5920);
function _.name(f)if f.name then return a.T(f.name)end return _.join(a.T((f.f and tJ or ts)[f.n]),a.T(o0[f.s]))end
_.full=zCc(2312);
function _.pairs(f)if f.name then return f.name,{'',''}end return(f.f and tJ or ts)[f.n],o0[f.s]end
function _.MAX()return 12 end
local o4={['Отец']='Отца',['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла'}local HS=zCc(5921);
_.cases=zCc(4881);
local jP=zCc(3869);
_.settle=zCc(5922);
_.add=zCc(4106);
_.chance=zCc(4107);
_.about=zCc(5923);
_.family=zCc(3870);
local HC=zCc(5924);
_.withSister=zCc(5925);
_.closed=zCc(2313);
function _.day()local q=a.st
if q.day%28~=0 then return end
for B,f in ipairs(q.hero.pp)do
if f.rel>10 and(f.last or f.met)<q.day-28 then f.rel=f.rel-2 end
if f.lent>0 and q.day-f.lentDay>56 then f.rel=a.clamp(f.rel-6,0,100)end
end
end
_.year=zCc(5926);
local ba=zCc(4100);
X.CATS[#X.CATS+1]=nil
local aJ=function(z,ab,c)c.id,c.cat,c.name=z,'people',ab
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,c.from or 0,c.to or a.DAY+1
X.list[#X.list+1]=c;X.by[z]=c
end
local s0=zCc(4108);
aJ('talk',{'0BP','0BP'},{mins=45,fx={mood=4},
test=zCc(5927),run=zCc(5928)})
aJ('treat',{'0BS','0BS'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=zCc(5209),run=zCc(5929)})aJ('stay',{'0BU','0BU'},{
test=zCc(4101),run=zCc(4109)})aJ('tip',{'0BY','0BY'},{mins=20,test=zCc(5930),run=zCc(5931)})aJ('borrow',{'0Bc','0Bc'},{mins=20,test=zCc(5932),run=zCc(5933)})aJ('repay',{'0Bh','0Bh'},{mins=20,test=zCc(5934),run=zCc(5935)})
Sim.coldEnv[2317]=function()return _,a,jP,o0,tJ,ts end
Sim.coldEnv[3853]=function()return a,jP,o0,y end
Sim.coldEnv[4109]=function()return E,_,a,ba,d,jP,o0,s0,y end
Sim.coldEnv[4877]=function()return HS,a,o4 end
Sim.coldEnv[5133]=function()return a,ba,d end
Sim.coldEnv[5901]=function()return E,HC,_,a,ba,d,jP,s0,y end
end
do
local a=Sim
local d,X,E,y=a.L,a.A,a.Hero,a.Town
local al={}a.Day=al
local function gJ(z,k,h)return(X.run(X.by[z],k,h))end
function al.one()local q,b=a.st,a.st.hero
local c=E.town()if b.job and b.job.town==c.id and not b.ill and a.weekday()<=6 then gJ('shift')end
if b.dead then return end
if b.stock<3 then gJ('buy_food',a.Plan and a.Plan.market(c))end
if b.food<40 and b.stock==0 then if not gJ('meal')then gJ('snack')end end
if b.clean<30 then gJ('wash')end
if b.dead then return end
if a.Plan and not b.ill then a.Plan.evening(b,c)end
if b.dead then return end
if not gJ('sleep_home')then
local bQ=false
for B,f in ipairs(b.pp)do if not bQ and gJ('stay',nil,f)then bQ=true end end
if not bQ and not gJ('sleep_inn')then gJ('sleep_out')end
end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local a7,M,N,Y=math.floor,math.min,math.max,a.clamp
local function aW(w)return math.floor(w+0.5)end
local d=a.L
local function fg(l,g,j)return a.hash(l,g)%j+1 end
local dm=12345 zZz.dm0=dm;
local aU={oy=0,pause=function()end}aU.rollHero=zCc(3609);
function aU.cut(h,m,r,b)aU.g:rect(aW(h),aW(m),aW(r),aW(b),{fill=true,color=0})end
local dN={}a.Face=dN
dN.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},
{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local gs,P=1,nil
local bv=true zZz.bv1=bv;
local ls,k5=math.sin,math.cos
local function bJ(f,cs)
local j,F=#f/2,{}local function V(k)if cs then k=N(1,M(j,k))else k=(k-1)%j+1 end;return f[k*2-1],f[k*2]end
local g=j>18 and 2 or j>12 and 3 or 4
for k=1,cs and j-1 or j do
local ce,cf=V(k-1);local bd,a0=V(k);local bo,bC=V(k+1);local bZ,b4=V(k+2)for p=0,g-1 do
local c=p/g;local oM,B8=c*c,c*c*c
F[#F+1]=0.5*(2*bd+(bo-ce)*c+(2*ce-5*bd+4*bo-bZ)*oM+(3*bd-ce-3*bo+bZ)*B8)F[#F+1]=0.5*(2*a0+(bC-cf)*c+(2*cf-5*a0+4*bC-b4)*oM+(3*a0-cf-3*bC+b4)*B8)end
end
if cs then F[#F+1],F[#F+2]=f[j*2-1],f[j*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cT(c)if#c>=4 then P[#P+1]=c end end
local function b_(p,eY)for g=0,eY or 1 do
local c={}for k=1,M(#p,120),2 do c[k]=aW(p[k]*gs)+(g==1 and 1 or g==3 and-1 or 0);c[k+1]=aW(p[k+1]*gs)+(g==2 and 1 or 0)end
cT(c)end
end
local function eo(J,eY)for B,f in ipairs(J)do b_(f,eY)end end
local function bP(p,d2,hJ,hz)local ri,gd=k5(hz or 0),ls(hz or 0)local f,a9,az={},1e9,-1e9
for k=1,#p,2 do local h,m=p[k]*gs,p[k+1]*gs;f[k],f[k+1]=h*ri+m*gd,m*ri-h*gd;a9,az=M(a9,f[k+1]),N(az,f[k+1])end
local cs={}local function F(o)if#o.p>(zZz.bv1 and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cT(o.p)end end
local function ad(o,h,m)if hz then h,m=aW(h*ri-m*gd),aW(h*gd+m*ri)end;o.p[#o.p+1]=h;o.p[#o.p+1]=m end
for m=a7(a9),a7(az),d2 do
local w,iA=m+0.5,{}for k=1,#f-3,2 do local e,v=f[k+1],f[k+3];if(e<=w)~=(v<=w)then iA[#iA+1]=f[k]+(w-e)/(v-e)*(f[k+2]-f[k])end end
table.sort(iA)local qq={}for k=1,#iA-1,2 do
local i,e=aW(iA[k]),aW(iA[k+1])-1
if hJ then
local b={}for B,o in ipairs(hJ)do for u=1,#o-3,2 do local A,j=o[u+1]*gs,o[u+3]*gs;if(A<=w)~=(j<=w)then b[#b+1]=aW((o[u]+(w/gs-o[u+1])/(o[u+3]-o[u+1])*(o[u+2]-o[u]))*gs)end end end
table.sort(b)for B,h in ipairs(b)do if h>i and h<e then qq[#qq+1]={i,h-1};i=h+1 end end
end
if e>=i then qq[#qq+1]={i,e}end
end
local bD={}for B,l in ipairs(qq)do
local o
for g,D in ipairs(cs)do if D.a<=l[2]and D.b>=l[1]then o=table.remove(cs,g);break end end
if o and#o.p>108 then local j=#o.p;local c={p={o.p[j-1],o.p[j]},a=o.a,b=o.b,x=o.x};F(o);o=c end
if not o then o={p={},x=l[1]};ad(o,l[1],m)else
local c=Y(o.x,N(o.a,l[1]),M(o.b,l[2]))if d2==1 then if c~=o.x then ad(o,c,m-1)end;ad(o,c,m);o.x=c end
end
local u,x=l[1],l[2];if(o.x-u)>(x-o.x)then u,x=x,u end
if d2>1 or u~=o.x then ad(o,u,m)end;ad(o,x,m)o.a,o.b,o.x=l[1],l[2],x;bD[#bD+1]=o
end
for B,D in ipairs(cs)do F(D)end
cs=bD
end
for B,D in ipairs(cs)do F(D)end
end
local function eh(p,hJ)bP(p,1,hJ)end
local function kk(p,hz,d2)if zZz.bv1 then bP(p,d2 or 3,nil,hz or 0.8)end end
local function fE(p,aR)local a9,az=1e9,-1e9
for k=2,#p,2 do a9,az=M(a9,p[k]),N(az,p[k])end
a9=N(a9,aR or a9)for m=a7(a9*gs),a7(az*gs),3 do
local w,iA=(m+1.5)/gs,{}for k=1,#p-3,2 do local i,e,o,v=p[k],p[k+1],p[k+2],p[k+3];if(e<=w)~=(v<=w)then iA[#iA+1]=i+(w-e)/(v-e)*(o-i)end end
table.sort(iA)for k=1,#iA-1,2 do local i,e=aW(iA[k]*gs),aW(iA[k+1]*gs);if e>i then P[#P+1]={i,m,e-i,w=3}end end
end
end
local function ds(h,m,r,b)P[#P+1]={aW(h*gs),aW(m*gs),N(1,aW(r*gs)),w=N(1,aW(b*gs))}end
local function G8(b)local F,j={},#b;for k=1,j,2 do F[#F+1]=50+b[k];F[#F+1]=b[k+1]end;for k=j-1,1,-2 do if b[k]>0 then F[#F+1]=50-b[k];F[#F+1]=b[k+1]end end;return F end
local cr=zCc(3649);
local function iL(h,m,n,j,oE)local f={};j=j or 12;for g=0,j do local i=g/j*6.2832;f[#f+1]=h+k5(i)*n;f[#f+1]=m+ls(i)*(oE or n)end;return f end
local function jq(h,m,n)eh(iL(h,m,n,8))end
local D1=a.data(141,8,8,nil)local DM={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local w8=a.data(149,16,16,nil)function dN.parse(l)local c={}for j in tostring(l or''):gmatch('%d+')do c[#c+1]=tonumber(j)end
for g,f in ipairs(dN.PARTS)do c[g]=N(1,M(f[2],c[g]or 1))end
return c
end
local w1={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local tl={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}dN.random=zCc(3910);
local bj=zCc(5936);
local DQ={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local kb=zCc(3140);
local ez,gc={},{}function dN.draw(t,h,m,jL,kt,a6,dx)aU.g=t
aU.pause(3)a6=a6 or 30
local lO=a6<15 and 10 or a6>=66 and 66 or a6>=60 and 60 or a6>=58 and 58 or a6>=52 and 52 or a6>=50 and 50 or a6>=40 and 40 or 30
local L=jL..':'..tostring(kt)..':'..lO..':'..(dx or 0)
local J=ez[L]if not J then
gs,P,zZz.bv1=jL,{},jL>=0.7 and not dN.coarse
kb(dN.parse(kt),lO,dx)aU.pause(3)J={}for g,f in ipairs(P)do
if g%60==0 then aU.pause(1)end
local e={f.w or 0}for k=1,#f do e[k+1]=Y(f[k]+40,0,255)end
J[g]=string.pack('>s2',string.char(table.unpack(e)))
end
P=nil
J=table.concat(J)ez[L]=J;gc[#gc+1]=L
if#gc>4 then ez[table.remove(gc,1)]=nil end
end
h,m=aW(h),aW(m)local V=1
while V<=#J do
local j=string.unpack('>I2',J,V)local fi=V+2
V=fi+j
local r=J:byte(fi)if r>0 then local i,e,o=J:byte(fi+1,fi+3);aU.cut(h+i-40,m+e-40,o-40,r)
else
local c,D={J:byte(fi+1,V-1)},m+aU.oy-40
for k=1,#c,2 do c[k],c[k+1]=c[k]+h-40,c[k+1]+D end
aU.g:polyline(c)end
end
end
function dN.forget()ez,gc={},{}end
dN.hash=bj
dN.dice=aU.rollHero
function dN.seed(j)zZz.dm0=j%2147483647+1 end
dN.hero=zCc(3141);
dN.who=zCc(4659);

Sim.coldEnv[3087]=function()return D1,DM,DQ,G8,M,a,bJ,bP,b_,cr,dN,ds,eh,eo,fE,iL,jq,k5,kk,ls,w8,zZz end
Sim.coldEnv[3599]=function()return zZz end
Sim.coldEnv[3855]=function()return aU,fg,tl,w1 end
Sim.coldEnv[4623]=function()return dN end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local K,aX,ch,j5,qN=480,800,16,86,706
local ns=700
local rI={}local BQ=zCc(5937);
local function pC(j)j=BQ(j)local x=rI[j]if not x then
local ah=ctx and ctx.fonts
local W,w=pcall(function()return(a.timed('font',a.Fit.font,ah,j,a.how[3]))end)x=W and w or ah and ah.small
rI[j]=x
end
return x
end
s.font=pC
local tI={[',']='，',['.']='。',[':']='：',[';']='；',['?']='？',['!']='！'}
local tB='([\227-\239][\128-\191][\128-\191])'local oa
oa=zCc(5938);
s.han=oa
local nm=0 zZz.nm0=nm;
s.warm=zCc(5939);
local mr={14,16,17,18,20,22,24}
function s.fontAhead(cs)for B,j in ipairs(mr)do if not rI[BQ(j)]then if cs then pC(j)end return true end end
return false
end
local function d_(l,j)local x=pC(j);return x and x.measure and a.Fit.back(x:measure(oa(l)))or#l*j//2 end
s.width=d_
local t zZz.t1=t;
local function av(h,m,l,j)zZz.t1:text(h,m,oa(l),{font=pC(j)})end
s.text=av
local function ck(h,m,r,b)zZz.t1:rect(h,m,r,b,{fill=true})end
s.fill=ck
function s.round(h,m,r,b,n,qE)zZz.t1:rect(h,m,r+1,b+1,{radius=math.min(n or 8,b//2),line_width=qE or 1})
end
local function ju(h,m,r,b,n)n=n or 8
zZz.t1:polyline({h+n-2,m+b+1,h+r-n+2,m+b+1,h+r-n,m+b+2,h+n,m+b+2})end
function s.paper(h,m,r,b)zZz.t1:rect(h,m,r,b,{fill=true,color=0})end
local oY,np={},0 zZz.oY2=oY;zZz.np3=np;
local v7={} zZz.v74=v7;local xm,xn='，。、：；？！）》」』”’…·—','（《「『“‘'
local AX=zCc(5940);
local V,jX={},{}local bP=zCc(5941);
function s.retongue()rI,zZz.v74,zZz.oY2,zZz.np3={},{},{},0 end
local function iz(l,j,r)local L=j..':'..r..':'..l
local F=zZz.oY2[L]if F then return F end
F={}if a.zh then bP(tostring(l),j,r,F)else for g_ in(l..'\n'):gmatch('(.-)\n')do
local aF=''
for eq in g_:gmatch('%S+')do
if d_(eq,j)>r then
if aF~=''then F[#F+1]=aF end
aF=''for eM in eq:gmatch('[\0-\127\194-\244][\128-\191]*')do
if aF~=''and d_(aF..eM,j)>r then F[#F+1]=aF;aF=eM else aF=aF..eM end
end
else
local gJ=aF==''and eq or aF..' '..eq
if aF~=''and d_(gJ,j)>r then F[#F+1]=aF;aF=eq else aF=gJ end
end
end
F[#F+1]=aF
end end
if zZz.np3>=96 then zZz.oY2,zZz.np3={},0 end
zZz.np3=zZz.np3+1
zZz.oY2[L]=F
return F
end
s.wrap=iz
function s.clip(l,j,r)if d_(l,j)<=r then return l end
if a.zh then return(iz(l,j,r-d_('…',j))[1]or'')..'…'end
local ds=iz(l,j,r-d_('..',j))[1]or''while ds:find('[%s%p]$')and not ds:find('[%)%%]$')do ds=ds:sub(1,-2)end
return ds..(ds:find('%s')and'..'or'.')end
s.big=zCc(5942);
function s.pick(r,j,...)local c={...}for B,l in ipairs(c)do if d_(l,j)<=r then return l end end
return s.clip(c[#c],j,r)end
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
function s.tabs(b2,ci,bK)return{'img',48,function(t,h,m,r)local el=(r-(#b2-1)*4)//#b2
for g,l in ipairs(b2)do s.btn(h+(g-1)*(el+4),m,el,40,l,function()s.page=1;bK(g)end,false,ci==g)end
end}end
local nd=0 zZz.nd5=nd;
s.sum=zCc(5943);
s.screens.sum=zCc(5405)
s.ask=zCc(4110);
function s.go(ab,cK)
local eD=s.stack[#s.stack]if eD then eD.page=s.page end
s.stack[#s.stack+1]={ab,cK};s.page=1;zZz.oY2,zZz.np3={},0;s.lean(ab)end
function s.link(ab)return function()s.go(ab)end
end
s.back=zCc(3625);
function s.home(ab,cK)s.stack={};s.go(ab or'town',cK)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function ef(h,m,r,b,aZ)s.hits[#s.hits+1]={h,m,r,b,aZ}end
s.hit=ef
local gH=zCc(5944);
local function e4(e)local Q=e[1]if Q=='h'then e.lines=iz(e[2],26,K-2*ch);return#e.lines*32+8
elseif Q=='t'then e.lines=iz(e[2],20,K-2*ch);return#e.lines*26+6
elseif Q=='note'then e.lines=iz(e[2],20,K-2*ch-20);return#e.lines*26+22
elseif Q=='s'then e.lines=iz(e[2],16,K-2*ch);return#e.lines*gH()+4
elseif Q=='r'then
e.up=d_(e[2],20)>162
e.lines=iz(tostring(e[3]or''),20,K-2*ch-170)return#e.lines*26+2+(e.up and 26 or 0)elseif Q=='bar'then e.up=d_(e[2],20)>162;return e.up and 56 or 28
elseif Q=='slide'then return 80
elseif Q=='gap'then return e[2]or 10
elseif Q=='b'then
local fv=e[4]and d_(e[4],16)+14 or 0
e.lines=iz(e[2],20,K-2*ch-24-fv)e.why=e[5]and iz(e[5],16,K-2*ch-24)or nil
return#e.lines*26+16+(e.why and#e.why*gH()or 0)+8
elseif Q=='g'then return((#e-1)+1)//2*52
elseif Q=='img'then return e[2]end
return 0
end
local function Fz(e,m)local Q=e[1]if Q=='h'then
for k,aF in ipairs(e.lines)do av(ch,m+(k-1)*32,aF,26)end
elseif Q=='t'then
for k,aF in ipairs(e.lines)do av(ch,m+(k-1)*26,aF,20)end
elseif Q=='note'then
local b=#e.lines*26+12
s.round(ch,m,K-2*ch,b,6);ck(ch+5,m+6,3,b-12)for k,aF in ipairs(e.lines)do av(ch+16,m+6+(k-1)*26,aF,20)end
elseif Q=='s'then
for k,aF in ipairs(e.lines)do av(ch,m+(k-1)*gH(),aF,16)end
elseif Q=='r'then
av(ch,m,e[2],20)if e.up then m=m+26 end
for k,aF in ipairs(e.lines)do av(ch+170,m+(k-1)*26,aF,20)end
elseif Q=='bar'then
local w=a.clamp(e[3],0,100)av(ch,m,e[2],20)if e.up then m=m+28 end
s.round(ch+170,m+5,222,16,5)if w>0 then ck(ch+173,m+8,math.max(2,w*216//100),10)end
av(ch+402,m,tostring(e[4]or e[3]),20)elseif Q=='slide'then
local jc=tostring(e[6]or e[3])av(ch,m,e[2],20)s.bold(K-ch-d_(jc,20),m-1,jc,20)s.scale(ch+12,m+30,K-2*ch-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif Q=='b'then
local b=#e.lines*26+16
local dE=e[5]~=nil
if dE then zZz.t1:line(ch+8,m+b-1,K-ch-8,m+b-1)else s.round(ch,m,K-2*ch,b);ju(ch,m,K-2*ch,b)end
for k,aF in ipairs(e.lines)do av(ch+12,m+8+(k-1)*26,aF,20)end
if e[4]then av(K-ch-10-d_(e[4],16),m+11,e[4],16)end
if e.why then for k,aF in ipairs(e.why)do av(ch+12,m+b+2+(k-1)*gH(),aF,16)end end
if not dE and e[3]then ef(ch,m,K-2*ch,b,e[3])end
elseif Q=='g'then
local br=(K-2*ch-12)//2
for j=2,#e do
local h,bu=ch+(j%2)*(br+12),m+(j-2)//2*52
s.round(h,bu,br,44);ju(h,bu,br,44)
if e[j][3]then s.round(h+3,bu+3,br-6,38,6);ck(h+10,bu+18,8,8)end
local l=e[j][1]local d8=d_(l,20)>br-16 and 16 or 20
local h4=d8==16 and d_(l,16)>br-16 and iz(l,16,br-16)if h4 and#h4==2 then
av(h+(br-d_(h4[1],16))//2,bu+2,h4[1],16);av(h+(br-d_(h4[2],16))//2,bu+22,h4[2],16)
else
if h4 then l=s.clip(l,16,br-16)end
av(h+(br-d_(l,d8))//2,bu+(d8==20 and 10 or 13),l,d8)end
ef(h,bu,br,44,e[j][2])end
elseif Q=='img'then e[3](zZz.t1,ch,m,K-2*ch,e[2])end
end
local function ka(h,m,l,j)av(h,m,l,j);av(h+1,m,l,j)end
s.bold=ka
s.scale=zCc(5679);
local function cu(h,r,m,l,j,hk)local sV=h+(r-d_(l,j))//2;if hk then ka(sV,m,l,j)else av(sV,m,l,j)end end
s.mid=cu
function s.btn(h,m,r,b,aY,aZ,hk,bn)s.round(h,m,r,b,8,hk and 2 or 1)if bn then ck(h+8,m+b-5,r-16,3)elseif not hk then ju(h,m,r,b)end
local d8=d_(aY,20)>r-12 and 16 or 20
if d8==16 and d_(aY,16)>r-6 then
local h4=b>=40 and(a.zh or aY:find(' ',1,true))and iz(aY,16,r-8)
if h4 and#h4==2 and d_(h4[1],16)<=r-6 and d_(h4[2],16)<=r-6 then
cu(h,r,m+b//2-20,h4[1],16,hk or bn);aY,m=h4[2],m+9
else aY=s.clip(aY,16,r-6)end
end
cu(h,r,m+(b-d8)//2-3,aY,d8,hk or bn)if aZ then ef(h,m,r,b,aZ)end
end
s.foot=ju
local function vG(h,m,b)local f,cr={},false
for g=0,b do
local r=(b//2-math.abs(g-b//2))*3//2
local i,e=h,h+r
if cr then i,e=e,i end;cr=not cr
f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g
end
zZz.t1:polyline(f)end
local function rl(h,m,bp)local v=bp and-1 or 1
for p=0,1 do zZz.t1:polyline({h-v*4+p,m-8,h+v*4+p,m,h-v*4+p,m+8})end
end
s.chevron=rl
local nJ={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}s.bare={start=true,new=true,gen=true,dead=true}
s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bB()local q=a.st
local b=q and q.hero
local ak=s.stack[#s.stack]if s.plain[ak[1]]then return end
if not b or s.bare[ak[1]]then
ka(ch,8,'Life17',20)zZz.t1:line(0,38,K,38)if#s.stack>1 then
s.btn(ch,738,140,48,d(-772),function()s.back()end)end
return
end
ka(8,7,a.clock(),20)ka(78,7,a.money(b.cash),20)local h=K-8
local ll,d2=78+d_(a.money(b.cash),20)+8,12
local b2={d(-773),d(-774),d(-775),d(-776)}
local function fj()local j,w=3*d2,{b.mood,b.food,b.energy,b.health};for k,l in ipairs(b2)do j=j+d_(l..' '..w[k],17)end return j end
if fj()>h-ll then
d2=7
if fj()>h-ll then b2=a.zh and{'心','饱','力','健'}or{d(-777),d(-778),d(-779),d(-776)}end
end
local a_=h
for B,w in ipairs{{b2[1],b.mood,25},{b2[2],b.food,25},{b2[3],b.energy,25},{b2[4],b.health,35}}do
local l=w[1]..' '..w[2]local f6=w[2]<w[3]local r=d_(l,17)h=h-r
if f6 then ka(h,9,l,17);zZz.t1:rect(h-4,5,r+8,26)else av(h,9,l,17)end
h=h-d2
end
if s.screens.body and ak[1]~='body'then ef(h,0,a_-h,34,s.link('body'))end
zZz.t1:line(0,34,K,34);zZz.t1:line(0,35,K,35)local pp=#s.stack>1
if pp then
rl(22,57,true)ef(0,36,60,44,function()s.back()end)else
for g=0,2 do ck(14,47+g*9,32,4)end
ef(0,36,60,44,s.link('menu'))
end
ck(60,36,2,44)ka(70,39,a.weekdayName(),17)av(70,58,a.dmy(q.day),16)ck(198,36,2,44)local T=b.job
local ok=a.Hero.post(b)or d(-780)ok=a.cap(ok)local GI=a.Town.name(a.Hero.town())if d_(ok,17)>138 then ok=iz(ok,17,138)[1]end
ka(208,39,ok,17);av(208,58,GI,16)ef(200,36,150,44,function()s.home('deals');s.go('work')end)for k=1,2 do
local bd=352+(k-1)*64
ck(bd,36,2,44)for g=1,k do vG(bd+33-k*7+(g-1)*13,41,14)end
cu(bd,64,59,s.pick(58,16,k==1 and d(-781)or d(-782),k==1 and d(-783)or d(-784)),16,true)
ef(bd,36,64,44,function()a.Day.live(k==1 and 1 or 7)end)end
zZz.t1:line(0,80,K,80);zZz.t1:line(0,81,K,81)zZz.t1:line(0,qN-1,K,qN-1)local me=s.stack[1][1]for k,cm in ipairs(nJ)do
local bd=(k-1)*96
local bn=me==cm[1]if bn then ck(bd+8,qN,80,6)end
cu(bd,96,774,s.clip(a.T(cm[2]),16,94),16,bn)
ef(bd,qN,96,94,function()s.home(cm[1])end)end
if s.pages>1 then
local m,el=656,150
s.round(ch,m,el,42);rl(ch+22,m+21,true);cu(ch+20,el-20,m+10,d(-785),20)ef(ch,m,el,42,function()s.page=(s.page-2)%s.pages+1 end)cu(0,K,m+10,s.page..' / '..s.pages,20)
s.round(K-ch-el,m,el,42);ju(K-ch-el,m,el,42);rl(K-ch-22,m+21);cu(K-ch-el,el-20,m+10,d(-786),20)ef(K-ch-el,m,el,42,function()s.page=s.page%s.pages+1 end)end
end
local function B1(kZ,ju)local hU,a8,dg={{}},1,0
for j,e in ipairs(kZ)do
e.tall=e.tall or e4(e)local eT=kZ[j+1]local bY=e.tall+((e[1]=='h'or e[1]=='s'and eT and eT[1]=='b')and eT and(eT.tall or e4(eT))or 0)if e.keep then
for C=j+1,j+e.keep do
local aO=kZ[C]aO.tall=aO.tall or e4(aO)bY=bY+aO.tall
end
end
if dg>0 and dg+bY>ju-j5 then a8=a8+1;hU[a8]={};dg=0 end
if not(e[1]=='gap'and dg==0)then
hU[a8][#hU[a8]+1]=e
dg=dg+e.tall
end
end
return hU
end
function s.draw(pi)zZz.t1=pi
s.hits={}zZz.t1:clear(0)local ak=s.stack[#s.stack]
if not ak then return end
if a.st and a.st.hero and not s.bare[ak[1]]and not s.plain[ak[1]]then
for k,cm in ipairs(nJ)do a.Map.pic(zZz.t1,cm[1],(k-1)*96+48,743)end
end
if s.busy then bB();cu(0,K,380,s.busy,22,true);s.hits={};return end
local kZ=s.screens[ak[1]](ak[2])or{}
local bw=a.saveError and d(-787)or a.said
if bw and(ak[1]=='start'or ak[1]=='hero'or not(kZ[1]and kZ[1][1]=='img'))then table.insert(kZ,2,{'note',bw})end
local q6=not(a.st and a.st.hero)or s.bare[ak[1]]local hU=B1(kZ,q6 and 730+j5-46 or 700)if#hU>1 and not q6 then hU=B1(kZ,650)end
s.pages=#hU
if s.page>s.pages then s.page=s.pages end
if q6 and s.pages>1 then
local gD=s.page<s.pages and d(-786)or d(-788)
s.btn(K-ch-140,738,140,48,gD,function()s.page=s.page%s.pages+1 end,true)end
bB()local EN=s.hits
s.hits={}local m=q6 and 46 or j5
for B,e in ipairs(hU[s.page])do Fz(e,m);m=m+e.tall end
for B,b in ipairs(EN)do s.hits[#s.hits+1]=b end
end
function s.tap(h,m)
for j=#s.hits,1,-1 do
local b=s.hits[j]if h>=b[1]and h<b[1]+b[3]and m>=b[2]and m<b[2]+b[4]then
a.said=nil
b[5](h,m)return true
end
end
return false
end
function s.swipe(ay,w)local bm=math.abs(ay)+math.abs(w)local ak=s.stack[#s.stack]if bm>30 and ak and ak[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(ay,w);return true end
if bm>90 and s.pages>1 then
local v=(math.abs(ay)>math.abs(w)and ay or w)<0 and 1 or-1
s.page=a.clamp(s.page+v,1,s.pages)return true
end
return false
end
s.key=zCc(5945);

Sim.coldEnv[3600]=function()return a,d,s,zZz end
Sim.coldEnv[4112]=function()return s end
Sim.coldEnv[5392]=function()return a,d,s,zZz end
Sim.coldEnv[5648]=function()return a,av,ck,d_,ef,s,zZz end
Sim.coldEnv[5904]=function()return AX,V,a,d_,jX,oa,pC,s,tB,tI,xm,xn,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d=a.U,a.L
local dG={lines={},peak=0,at=''}a.Log=dG
local lE,tn,DH='simlog.txt',60,40
local eD,hv,wz,B3=nil,0,false,false
local function ak()local c=s.stack[#s.stack];return c and c[1]or'-'end
local function aa()return a.st and a.st.day or 0 end
local function aF(av)local J=dG.lines
J[#J+1]='d'..aa()..' '..ak()..' '..a.memKB()..'KB '..av
if#J>tn then table.remove(J,1)end
end
local d0,vK,DU={},nil,14
local pu
function dG.clock()local W,c=pcall(function()return ctx.clock:millis()end)
return W and math.tointeger(c)or nil
end
function dG.took(ab,ev)local c=ev and dG.clock()if not c then return end
local p_,fs,r=(c-ev)&0x7FFFFFFF,a.memKB(),d0[ab]if not r then r={name=ab,n=0,sum=0,max=0,cmd=0,kb=0};d0[ab]=r end
r.n,r.sum=r.n+1,r.sum+p_
if p_>r.max then
r.max=p_
local l={}for B,g in ipairs{'code','text','font','gc'}do if(a.spent[g]or 0)>9 then l[#l+1]=g..' '..a.spent[g]end end
r.part=#l>0 and' ('..table.concat(l,' ')..')'or''end
a.spent={}if fs>r.kb then r.kb=fs end
return r
end
function dG.counted()
if not pu then return end
local W,f=pcall(function()return ctx.perf:info()end)if W and type(f)=='table'and(f.cmd_count or 0)>pu.cmd then pu.cmd=f.cmd_count end
pu=nil
end
function dG.frame(ab,ev)pu=dG.took('draw '..ab,ev)end
local function IO()
local J,F={},{}for B,r in pairs(d0)do J[#J+1]=r end
table.sort(J,function(i,e)if i.max~=e.max then return i.max>e.max end return i.name<e.name end)for k=1,math.min(#J,DU)do
local r=J[k]F[k]=r.name..': x'..r.n..' avg '..r.sum//r.n..' max '..r.max..'ms'..(r.part or'')..' '..(r.cmd>0 and r.cmd..'cmd 'or'')..r.kb..'KB'
end
return table.concat(F,'\n')end
local function EG()local W,w=pcall(function()return ctx.api.major..'.'..ctx.api.minor end);return W and w or'?'end
local function FY()local W,l=pcall(function()local x=s.font(16)return'screen '..a.Fit.name()..' font '..tostring(x.name)..' '..tostring(x.px)..'/'..tostring(x.line_height)..' '..s.width('Проба',16)..' '..s.width('Проба',20)..' '..s.width('Проба',24)
end)return W and l or'font ?'end
function dG.text()local b=a.st and a.st.hero
local du='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' heap '..a.POOL..'KB mem '..a.memKB()..'KB peak '..dG.peak..'KB ('..dG.at..') api '..EG()..' code reads '..a.coldReads
..(b and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#b.pp)or'')du=du..' first '..a.coldFirst()..'; '..FY()return du..'\n== slowest\n'..IO()..'\n== this session\n'..table.concat(dG.lines,'\n')..(eD and('\n== the session before\n'..eD..(vK and'\n== slowest before\n'..vK or''))or'')..'\n'
end
function dG.keep()if not(B3 and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(lE,dG.text())end)end
local zY,lp=nil,0 zZz.lp0=lp;zZz.zY1=zY;
dG.err=zCc(3348);
function dG.note(av)aF(av)end
local f3
local function F6(u)f3=debug and debug.traceback and debug.traceback(tostring(u),2)or nil;return u end
function dG.call(b8,aZ,...)f3=nil
local ev,V=dG.clock(),b8=='input'and'tap '..ak()or b8
local W,u
if xpcall then W,u=xpcall(aZ,F6,...)else W,u=pcall(aZ,...)end
if b8~='draw'and b8~='prepare'then dG.took(V,ev)end
if not W then dG.err(b8,u,f3)end
return W,u
end
local ga=s.lean
function s.lean(ab)ga(ab)local fs=a.memKB()if fs>dG.peak then dG.peak,dG.at=fs,ab end
aF('> '..ab)hv=hv+1
if fs>=s.TIGHT and not wz then wz=true;aF('MEMORY near the end');dG.keep()
elseif fs<s.TIGHT-200 then wz=false end
if hv%12==0 then dG.keep()end
end
function dG.start()local W,l=pcall(function()return ctx.storage:read(lE)end)if W and type(l)=='string'then
local bD=l:match('== this session\n(.-)\n== the session before')or l:match('== this session\n(.*)$')or''
vK=l:match('\n== slowest\n(.-)\n== this session')local P={}for J in bD:gmatch('[^\n]+')do P[#P+1]=J end
while#P>DH do table.remove(P,1)end
local db=P[#P]or''local du=l:match('^[^\n]*')or''dG.ahead={}if du:find('LifeSim '..a.ver..' ',1,true)then for j in(du:match(' first ([%d ]*);')or''):gmatch('%d+')do dG.ahead[#dG.ahead+1]=math.tointeger(tonumber(j))end end
eD=du..'\n'..table.concat(P,'\n')..(db:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
B3=true
aF('START '..a.ver)dG.keep()end
function dG.leave()aF('LEAVE');dG.keep()end
a.on('begin',function()aF('NEW LIFE year '..a.year())end)a.on('load',function()aF('LOADED')end)s.screens.log=zCc(4394)

Sim.coldEnv[3345]=function()return aF,dG,zZz end
Sim.coldEnv[4369]=function()return d,dG end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aU={}local a7,M,N=math.floor,math.min,math.max
local function aW(w)return a7(w+0.5)end
local aq={out={},lod=0}function aU.pause()if aq.co and coroutine.running()==aq.co then coroutine.yield()end end
a.Iso=aq
local dX,t2=pcall(string.packsize,'j')
local hG,g8=16,30
if dX and t2==8 then hG,g8=8,60 end
local hH={} zZz.hH0=hH;local gV,lJ,gM,lK,kU={},0,0,479,799 zZz.gV1=gV;zZz.lJ2=lJ;zZz.gM3=gM;zZz.lK4=lK;zZz.kU5=kU;
local eQ,jx,dc,dy=40,25,240,190 zZz.eQ6=eQ;zZz.dy7=dy;zZz.dc8=dc;zZz.jx9=jx;
local yg,k_=0,0
local ny=(1<<g8)-1
local ky,uG zZz.uG10=uG;zZz.ky11=ky;
aq.begin=zCc(4120);
aq.canvas=zCc(2817);
function aq.at(ay,w)yg,k_=ay,w end
local function _(ay,w,H)ay,w=ay+yg,w+k_;return zZz.dc8+(ay-w)*zZz.eQ6,zZz.dy7+(ay+w)*zZz.jx9-(H or 0)end
aq.P=_
aq.record=zCc(2818);
local Eu=zCc(2819);
local DK={fill=true,color=0}aq.play=zCc(2820);
local eI=0
local X,aC={},{} zZz.X12=X;zZz.aC13=aC;local aO=zCc(4121);
local function dS(f)if zZz.ky11 then zZz.ky11[#zZz.ky11+1]=f;zZz.uG10[#zZz.ky11]=true;return end
local j=#f
local e1,fe=1e9,-1e9
for g=2,j,2 do local m=f[g];if m<e1 then e1=m end;if m>fe then fe=m end end
local a9,az=N(zZz.gM3,a7(e1+0.5)),M(zZz.kU5,a7(fe+0.5))if a9>az then return end
eI=eI+(az-a9)*3
for m=a9,az do zZz.X12[m],zZz.aC13[m]=1e9,-1e9 end
local bF,bh=f[j-1],f[j]for g=1,j,2 do
local i5,hX=f[g],f[g+1]local er,eV,fx,fF=bF,bh,i5,hX
if eV>fF then er,eV,fx,fF=fx,fF,er,eV end
local aR,as=-(-eV//1)|0,fF//1|0
if aR<a9 then aR=a9 end;if as>az then as=az end
if eV==fF then
if aR==as then
if fx<er then er,fx=fx,er end
if er<zZz.X12[aR]then zZz.X12[aR]=er end;if fx>zZz.aC13[aR]then zZz.aC13[aR]=fx end
end
elseif aR<=as then
local v=(fx-er)/(fF-eV)local h=er+(aR-eV)*v
for m=aR,as do
if h<zZz.X12[m]then zZz.X12[m]=h end;if h>zZz.aC13[m]then zZz.aC13[m]=h end
h=h+v
end
end
bF,bh=i5,hX
end
if a9<e1 then zZz.X12[a9],zZz.aC13[a9]=aO(f,j,e1)end
if az>fe then zZz.X12[az],zZz.aC13[az]=aO(f,j,fe)end
local V=(a9-zZz.gM3)*hG
for m=a9,az do
local i,e=(zZz.X12[m]+0.5)//1|0,(zZz.aC13[m]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local oU,s2=V+i//g8,V+e//g8
local A,u=ny<<(i%g8)&ny,ny>>(g8-1-e%g8)if oU==s2 then zZz.gV1[oU]=zZz.gV1[oU]|(A&u)else
zZz.gV1[oU]=zZz.gV1[oU]|A
for r=oU+1,s2-1 do zZz.gV1[r]=ny end
zZz.gV1[s2]=zZz.gV1[s2]|u
end
end
V=V+hG
end
end
aq.mark=dS
local ci zZz.ci14=ci;
local function ii()local F=aq.out
local j=#F
if j>0 and type(F[j])=='table'then F[j]=aq.pack(F[j])end
F[j+1]=zZz.ci14
end
local function ad(h,m)local j=#zZz.ci14
if j>=112 then local aR=zZz.ci14;zZz.ci14={aR[j-1],aR[j]};j=2;ii()end
zZz.ci14[j+1]=h;zZz.ci14[j+2]=m
end
local eo=0
local function fi(h,m)zZz.ci14={h,m};ii();eo=eo+1;if eo>=150 then eo=0;aU.pause(1)end end
local function c0(h,m)local j=#zZz.ci14;if zZz.ci14[j-1]~=h or zZz.ci14[j]~=m then ad(h,m)end end
local function af(f)if zZz.ky11 then zZz.ky11[#zZz.ky11+1]=f;return end
if eI>2500 then eI=0;aU.pause(8)end
local gV,hH,lJ,gM,lK,kU=zZz.gV1,zZz.hH0,zZz.lJ2,zZz.gM3,zZz.lK4,zZz.kU5
local bn=false
local fx,fF=(f[1]+0.5)//1|0,(f[2]+0.5)//1|0
for g=3,#f-1,2 do
local er,eV=fx,fF
fx,fF=(f[g]+0.5)//1|0,(f[g+1]+0.5)//1|0
local bZ,b4=fx-er,fF-eV
local j,A=bZ<0 and-bZ or bZ,b4<0 and-b4 or b4
if A>j then j=A end
eI=eI+j+2
local sq=g==3 and 0 or 1
if eV<gM and fF<gM or eV>kU and fF>kU or er<lJ and fx<lJ or er>lK and fx>lK then
bn=false
elseif er<lJ or fx<lJ or er>lK or fx>lK or eV<gM or fF<gM or eV>kU or fF>kU then
local dF,dL=j>0 and bZ/j or 0,j>0 and b4/j or 0
local ho,gC=er,eV
for p=sq,j do
local h,m=(er+dF*p+0.5)//1|0,(eV+dL*p+0.5)//1|0
local r,ey=0,0
local dm=h>=lJ and h<=lK and m>=gM and m<=kU
if dm then r=(m-gM)*hG+h//g8;ey=1<<(h%g8);dm=gV[r]&ey==0 end
if dm then
if not bn then fi(h,m);bn=true end
hH[r]=hH[r]|ey
elseif bn then c0(ho,gC);bn=false end
ho,gC=h,m
end
elseif bZ==0 then
local bR=b4<0 and-1 or 1
local ey,ut=1<<(er%g8),bR*hG
local r=(eV+bR*sq-gM)*hG+er//g8
for p=sq,j do
if gV[r]&ey==0 then
if not bn then fi(er,eV+bR*p);bn=true end
hH[r]=hH[r]|ey
elseif bn then c0(er,eV+bR*(p-1));bn=false end
r=r+ut
end
else
local dF,dL=bZ/j,b4/j
local ar,iQ=er+0.5,eV-gM+0.5
for p=sq,j do
local h,m=(ar+dF*p)//1|0,(iQ+dL*p)//1|0
local r,ey=m*hG+h//g8,1<<(h%g8)if gV[r]&ey==0 then
if not bn then fi(h,m+gM);bn=true end
hH[r]=hH[r]|ey
elseif bn then c0((ar+dF*(p-1))//1|0,((iQ+dL*(p-1))//1|0)+gM);bn=false end
end
end
if bn then c0(fx,fF)end
end
end
aq.path=af
local function aF(c)local f={}for g=1,#c,3 do f[#f+1],f[#f+2]=_(c[g],c[g+1],c[g+2])end
af(f)end
aq.line=aF
local function fR(c)local f={}for g=1,#c,3 do f[#f+1],f[#f+2]=_(c[g],c[g+1],c[g+2])end
dS(f)end
aq.cover=fR
local function kk(ce,cf,bd,a0,bo,bC,bZ,b4,bR)if aq.lod>0 then bR=bR+aq.lod end
local dn=N(math.abs(bd-ce),math.abs(a0-cf),math.abs(bo-bZ))
local j=a7(dn/bR)if j<1 then return end
local f,cr={},false
for g=1,j do
local c=g/(j+1)local a_,az,dp,dq=ce+(bd-ce)*c,cf+(a0-cf)*c,bZ+(bo-bZ)*c,b4+(bC-b4)*c
if cr then a_,az,dp,dq=dp,dq,a_,az end
cr=not cr
f[#f+1]=a_;f[#f+1]=az;f[#f+1]=dp;f[#f+1]=dq
end
af(f)end
aq.hatch=kk
local function m5(i,e,o,v,bR)local ce,cf=_(i[1],i[2],i[3]);local bd,a0=_(e[1],e[2],e[3]);local bo,bC=_(o[1],o[2],o[3]);local bZ,b4=_(v[1],v[2],v[3])kk(ce,cf,bd,a0,bo,bC,bZ,b4,bR)end
local JM=zCc(2821);
local dh=zCc(2822);
aq.walls=dh
local jt=zCc(2823);
aq.flat=jt
local iR=zCc(2824);
aq.gable=iR
local gR=zCc(2825);
aq.hip=gR
local Ik=zCc(2826);
aq.round=Ik
local rv=zCc(3075);
aq.disc=rv
local function by(ay,w,l,n5)local h,m=_(ay,w,0)if n5 then
local f,r={},l*0.36
for p=0,3 do
local bu=m-l+l*0.27*p
local i=r*(0.25+p*0.25)f[#f+1]=h+i*0.45;f[#f+1]=bu;f[#f+1]=h-i;f[#f+1]=bu+l*0.2;f[#f+1]=h+i;f[#f+1]=bu+l*0.2
f[#f+1]=h+1;f[#f+1]=bu+l*0.05;f[#f+1]=h+i*0.8;f[#f+1]=bu+l*0.13
end
f[#f+1]=h;f[#f+1]=m-2;f[#f+1]=h;f[#f+1]=m
af(f);dS({h,m-l,h-r,m-2,h+r,m-2})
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
af(f);dS(A);dS({h-1,m,h+1,m,h+1,bC,h-1,bC})end
end
aq.tree=by
aq.flag=zCc(2827);
aq.cross=zCc(2828);
aq.redcross=zCc(2829);
aq.smoke=zCc(3076);
aq.car=zCc(2830);
local JU,IQ,wt=string.byte,string.pack,table.unpack
local nx,cC={},{}function aq.pack(f)local j=#f
local x=nx[j]if not x then x='>'..string.rep('I2',j);nx[j]=x end
for g=1,j do
local w=math.floor(f[g]+0.5)+1024
cC[g]=w<0 and 0 or w>65535 and 65535 or w
end
return IQ(x,wt(cC,1,j))end
local I2,Ji=string.unpack,table.pack
function aq.unpack(l)local j=#l//2
local x=nx[j]if not x then x='>'..string.rep('I2',j);nx[j]=x end
local f=Ji(I2(x,l))f[j+1],f.n=nil,nil
for C=1,j do f[C]=f[C]-1024 end
return f,j
end
function aq.show(t,F)for g=1,#F do
local f,j=F[g],nil
if type(f)=='string'then f,j=aq.unpack(f)else j=#f end
if j>=4 then t:polyline(f)elseif j==2 then t:line(f[1],f[2],f[1],f[2])end
end
end
aq.tidy=zCc(4122);

Sim.coldEnv[2834]=function()return DK,Eu,JM,M,N,_,a7,aF,aW,af,aq,dS,fR,kk,m5,zZz end
Sim.coldEnv[3090]=function()return _,af,dS,zZz end
Sim.coldEnv[4114]=function()return N,aU,aq,g8,hG,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aq,ag,y,bA,bj=a.Iso,a.K,a.Town,a.W,a.hash
local a7,M,N=math.floor,math.min,math.max
local function aW(w)return a7(w+0.5)end
local Y=a.clamp
local dh,jt,iR,gR,fo,by,aF,fR,_=aq.walls,aq.flat,aq.gable,aq.hip,aq.round,aq.tree,aq.line,aq.cover,aq.P
local dl=6
local hD,jg,qK,j5,ns,qL=40,30,240,130,526,165
local cx={cache=nil}a.TownArt=cx
local eN=zCc(2831);
local e3=zCc(2832);
local Fh=zCc(3077);
local qu=zCc(3078);
local mI=zCc(3079);
local nQ=zCc(3080);
local m6=zCc(3081);
local nl=zCc(3082);
local tT=zCc(2833);
local ps=zCc(2834);
local fI=zCc(2835);
local aL={}aL[1]=zCc(2836)
aL[2]=zCc(3083)
aL[3]=zCc(3084)
aL[22]=zCc(3085)
aL[23]=zCc(5946)
aL[4]=zCc(2837)
aL[5]=zCc(3086)
aL[6]=zCc(3087)
aL[7]=zCc(5947)
aL[8]=zCc(5948)
aL[9]=zCc(5949)
aL[10]=zCc(3088)
aL[20]=zCc(3089)
aL[11]=zCc(3090)
aL[12]=zCc(3091)
aL[13]=zCc(3092)
aL[14]=zCc(5950)
aL[15]=zCc(5951)
aL[16]=zCc(5952)
aL[17]=zCc(5953)
aL[18]=zCc(5954)
aL[19]=zCc(3093)
aL[21]=zCc(2838)
aL.hall=zCc(3094)
aL.flat=zCc(5955)
aL.bc=zCc(5956)
aL.sq=zCc(5957)
aL.bank=zCc(3095)
aL.club=zCc(3096)
aL.church=zCc(2839)
aL.park=zCc(3097)
local lB=zCc(2840);
local fp=zCc(5958);
local oD=zCc(2841);
local CO=zCc(2842);
local jf=zCc(5959);
local gL=zCc(3098);
local JP=zCc(3099);
local zF=zCc(5960);
local ct={hut=zCc(3100),house=zCc(3101),rows=zCc(2843),tenement=zCc(2844),block=zCc(5961),farm=zCc(3102),
fishery=zCc(5962),sawmill=zCc(3103),mine=zCc(5963),workshop=JP,factory=function(l,m,o,cF)return aL[13](l,m,o,cF)end,plant=function(l,m,o,cF)return aL[15](l,m,o,cF)end,market=function()return aL[21]()end,shop=function(l)return aL[19](l)end,store=function(l,m)return aL[20](l,m)end,
tavern=zCc(2845),cafe=zCc(3104),
restaurant=function(l)return aL.club(l)end,inn=zCc(3105),bank=function()return aL.bank()end,
bath=zCc(3106),church=function(l)return aL.church(l)end,club=zCc(3107),
cinema=function(l)return aL.club(l)end,theatre=function()return aL[12]()end,library=zCc(3108),stadium=zCc(3109),park=function(l)return aL.park(l)end,school=function(l)return aL[1](l)end,college=zCc(3110),
university=function()return aL[2]()end,clinic=function()return aL[22]()end,hospital=function()return aL[3]()end,pharmacy=zCc(2846),
townhall=function(l)return aL.hall(l)end,post=function()return aL[10]()end,police=function()return aL[4]()end,fire=function()return aL[11]()end,court=zCc(3111),paper=zCc(3112),
station=function()return aL[6]()end,depot=function()return aL[5]()end,port=zCc(5964),}local FJ=zCc(2847);
local FC=zCc(2848);
local function HF(c,v,k,C,oX,s5)local l=bj(a.st.seed,c.id*53+v*400+(k+9)*20+C+9,843)%1000
if oX and C-k>=7 then return jf(l)end
if s5 and l%4==0 and aq.lod==0 then return lB(l,true)end
if l%3==0 then CO(l)end
end
local qQ=ns-j5
local mj,tk=-8,18
local kb=zCc(2849);
local Eb=6
local function ir(c,v)local O=0
for j=(v-1)*36+1,v*36 do local f=c.plots[j];O=(O*31+(f&255)+(f~=0 and f>>18&15==0 and 7 or 0))%1000003 end
return c.id..':'..v..':'..a.st.seed..':'..O..':'..a.ver
end
function cx.stale(c,v)
local o=cx.cache
return not(o and o.key==ir(c,v)and(not o.img or o.img==a.Map.board()))end
local hi=zCc(3113);
local cA=zCc(3114);
local mO=zCc(3115);
local jC zZz.jC0=jC;
local ii=zCc(2850);
local l5 zZz.l51=l5;
cx.step=zCc(2851);
function cx.quick()return a.Map and a.Map.board()~=nil end
function cx.ready(c,v)while not cx.step(c,v)do end
return cx.cache
end
function cx.forget()zZz.l51,zZz.jC0=nil,nil;if cx.cache and not cx.cache.img then cx.cache=nil end end
function cx.draw(t,c,v)local o=cx.ready(c,v)if o.img then t:image(o.img,0,j5,{src={x=0,y=0,w=480,h=qQ+1}})else aq.show(t,o.out)end
return o
end
function cx.spot(j)local k,C=(j-1)%dl,(j-1)//dl;return qK+(k-C)*hD,qL+(k+C+1)*jg end
cx.touch=zCc(3116);
cx.pick=zCc(5965);
function cx.label(t,j,l,aE)local h,m=cx.spot(j)local r=a.U.width(l,16)+(aE and 14 or 10)local ho,gC=Y(h-r//2,2,478-r),m+jg-15
local gz=Y(a.Fit.back(a.U.font(16).line_height or 16)+2,19,22)
if gC+gz>=ns then gC=ns-gz-1 end
t:rect(ho,gC,r,gz,{fill=true,color=0});t:rect(ho,gC,r,gz)if aE then t:rect(ho,gC,4,gz,{fill=true})end
t:text(ho+(aE and 9 or 5),gC,l,{font=a.U.font(16)})end

Sim.coldEnv[2835]=function()return CO,Eb,FC,FJ,HF,M,N,_,a,aF,aq,bA,bj,by,cA,ct,cx,dh,dl,e3,eN,fI,fR,fo,fp,gL,gR,hD,iR,ii,ir,j5,jg,jt,kb,lB,mO,mj,ns,oD,ps,qK,qL,qQ,tT,tk,y,zZz end
Sim.coldEnv[3091]=function()return Fh,M,N,_,a,a7,aF,aq,by,cx,dh,dl,e3,eN,fR,fo,gR,hD,hi,iR,jg,jt,m6,mI,nQ,nl,ps,qu,tT end
Sim.coldEnv[5907]=function()return N,_,a7,aF,aq,by,cx,e3,eN,fo,hD,j5,jg,m6,mI,nQ,nl,zF end
end

end}
