return{function(...)
do
Sim={ver='1.1.0'}local a=Sim
local tH={en={0,'English'},ru={1,'Русский'},zh={2,'中文','中','z'},es={3,'Español','ñ','es',1,'ñáéíóúü'},pl={4,'Polski','ł','pl',1,'ąćęłńóśźż'},vi={5,'Tiếng Việt','ệ','vi',1,'ăâđêôơư'}}a.TONGUES=tH
function a.tongue(gV)
if not tH[gV]then gV='en'end
local fZ=tH[gV]a.lang,a.how,a.ru,a.zh,a.tongueNo=gV,fZ,gV=='ru',gV=='zh',fZ[1]end
a.tongue('ru')function a.within(gV,aZ,...)local cf=a.lang
a.tongue(gV)local W,w=pcall(aZ,...)a.tongue(cf)return W and w or nil
end
function a.clamp(w,i,e)if w<i then return i elseif w>e then return e end return w end
function a.memKB()local W,w=pcall(function()return ctx.gc:count()end)if W and type(w)=='number'then return math.floor(w/1024)end
return collectgarbage and math.floor(collectgarbage('count'))or 0
end
a.spent={}function a.timed(Q,aZ,...)local W,c=pcall(function()return ctx.clock:millis()end)if not W or type(c)~='number'then return aZ(...)end
local i,e=aZ(...)a.spent[Q]=(a.spent[Q]or 0)+(((math.tointeger(ctx.clock:millis())or 0)-(math.tointeger(c)or 0))&0x7FFFFFFF)
return i,e
end
local function Ja()if not pcall(function()ctx.gc:collect()end)and collectgarbage then collectgarbage()end
end
function a.collect()a.timed('gc',Ja)end
local fP=0
function a.room()if a.FULL and a.memKB()>a.clamp(fP+a.SLACK,a.FULL,a.LAST)then
a.collect()a.coldTrim(a.FULL-a.GAP,true)fP=a.memKB()end
end
local pd,mC,uh='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local rx={}for k=1,#pd do rx[pd:byte(k)]=k-1 end
local function kH(l,k,j)local w=0
for g=k,k+j-1 do w=w*64+rx[l:byte(g)]end
return w
end
local function yi(kr,j)local k=j//8*20+1
local dF=kH(kr,k,4)k=k+4
local c1=k+(j%8)*2
for g=k,c1-1,2 do dF=dF+rx[kr:byte(g)]*64+rx[kr:byte(g+1)]end
return dF,dF+kH(kr,c1,2)
end
local function rr(e)if e.rd then pcall(e.rd.close,e.rd)end
e.rd,e.block,e.buf=nil,nil,nil
end
local function x8(ab)a.room()local kr=ctx.package:read(ab..'idx.txt')if type(kr)~='string'then error('no index: '..ab,0)end
local bM={}
for k=kr:find('|',1,true)+1,#kr-3,3 do bM[#bM+1]=kH(kr,k,3)*8 end
return{name=ab,idx=kr,cache={},n=0,first=bM}end
local DE={max_line_bytes=4096}local function H9(iq,dF)if iq:seek(dF)==false then return end
return iq:read_line()end
local function oG(e,j)local bM,kZ=e.first,0
while bM[kZ+2]and bM[kZ+2]<=j do kZ=kZ+1 end
local dF,c1=yi(e.idx,j)if e.block~=kZ then
rr(e)e.start=yi(e.idx,bM[kZ+1])e.file=e.name..kZ..'.txt'a.room()
local f=ctx.package
if f.open_text then
local W,iq=pcall(f.open_text,f,e.file,DE)if W and iq then e.rd=iq end
end
e.block=kZ
end
dF,c1=dF-e.start,c1-e.start
if e.rd then
local W,aF=pcall(H9,e.rd,dF)if W and type(aF)=='string'then
aF=aF:gsub('[\r\n]+$','')
if#aF==c1-dF-1 then return aF end
end
rr(e)a.collect()end
if not e.buf then
e.block=nil
a.room()local nZ=ctx.package:read(e.file)if type(nZ)~='string'or#nZ<c1 then error('cannot read '..e.file,0)end
e.buf,e.block=nZ,kZ
end
if e.buf:byte(c1)~=10 then
rr(e)error('bad record '..j..' in '..e.file,0)end
return e.buf:sub(dF+1,c1-1)end
local function q9(j,qd)local e
if qd then
if not uh then uh=x8('decks')end
e=uh
else
local ab=a.lang
if not mC or mC.name~=ab then
if mC then rr(mC);mC=nil;a.collect()end
a.bankMode=ctx.package.open_text and'line'or'whole'mC=x8(ab)end
e=mC
end
local l=e.cache[j]if l then return l end
l=a.timed('text',oG,e,j)if l:find('\1',1,true)then l=l:gsub('\1','\n')end
if qd then return l end
if e.n>=(a.POOL and a.POOL>=a.RICH and 256 or 64)then e.cache,e.n={},0 end
e.cache[j],e.n=l,e.n+1
return l
end
local function sk(l,k)local o=l:sub(k,k)if o=='@'then
local dT=l:sub(k+1,k+4)return{dT,dT},k+5
end
if o=='{'then
local c,j={},0
k=k+1
while true do
o=l:sub(k,k)if o=='}'then return c,k+1 end
if o=='='then
local g,w
g,k=sk(l,k+1)
w,k=sk(l,k)c[g]=w
else
local w
w,k=sk(l,k)j=j+1;c[j]=w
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
local vV,gg,jI={},{},1
local nz={}nz.__index=nz
function nz:index(g)if self.raw then return self.raw[g]~=nil and g or nil end
if type(g)=='number'then return g end
if self.keys and type(g)=='string'and not g:find('[|:]')then
local B,c1=self.keys:find('|'..g..':',1,true)if c1 then return kH(self.keys,c1+1,2)end
end
end
function nz:get(g,Jq)if self.raw then return self.raw[g]end
local k=self:index(g)if not k or k<1 or k>self.total then return nil end
local L=self.base+k-1
local w=vV[L]if w then return w end
w=sk(q9(L,true),1)if Jq then return w end
if gg[jI]then vV[gg[jI]]=nil end
gg[jI],vV[L],jI=L,w,jI%20+1
return w
end
function a.data(aN,j,fS,f0)if type(aN)=='table'then return setmetatable({raw=aN,n=#aN},nz)end
return setmetatable({base=aN,n=j,total=fS,keys=f0},nz)end
function a.common()return q9(0)end
local function EU(cP)return q9(kH(cP,1,3))end
local function EH(m,i,e)return a.now<tonumber(m)and i or e end
local function Hq(l)
local b=a.st and a.st.hero
return(l:gsub('<([^<>|]*)|([^<>|]*)>',b and b.sex==2 and'%2'or'%1'))end
function a.L(i,e)local l
if a.ru then l=i or e else l=e or i end
if type(l)=='number'then
if l>=0 then return tostring(l)end
l=q9(-l)elseif type(l)~='string'then return l
elseif l:find('\11',1,true)then
if a.zh then l=l:gsub('(\11...) %f[\11]','%1·')end
l=l:gsub('\11(...)',EU)end
if l and l:find('[1',1,true)then
local q=a.st
a.now=q and q.y0 and q.day and q.y0+q.day//336 or 1900
l=l:gsub('%[(1%d%d%d):([^|%]]*)|([^%]]*)%]',EH)
end
if a.how[5]and l and l:find('<',1,true)then l=Hq(l)end
return l
end
function a.T(f)if type(f)~='table'then return f end
local aD=a.how[4]if aD and f[aD]then return f[aD]end
return a.L(f[1],f[2])end
function a.F(l,...)local i={...}l=l:gsub(a.zh and'·{(%d)}'or' {(%d)}',function(v)if i[tonumber(v)]==''then return''end end)
return(l:gsub('{(%d)}(%.?)',function(v,hM)local w=tostring(i[tonumber(v)])return w..(hM~=''and w:find('[^.]%.$')and''or hM)end))end
function a.dot(l)if a.zh then return l..'。'end return l:find('[^.]%.$')and l or l..'.'end
function a.hash(i,e,o,v)local I=0xffffffff
local h=(i or 0)*0x27d4eb2d&I
h=((h~(h>>15))*0x2c1b3c6d+(e or 0))&I
h=((h~(h>>13))*0x297a2d39+(o or 0))&I
h=((h~(h>>16))*0x45d9f3b+(v or 0))&I
h=(h~(h>>15))*0x2c1b3c6d&I
h=(h~(h>>12))*0x297a2d39&I
h=h~(h>>15)return h&0x7fffffff
end
function a.risk(j)local b2=a.st and a.st.level
return b2==1 and j//2 or b2==3 and(j*5+3)//4 or j
end
function a.rnd(j)local q=a.st
local n=(q.rng%127773)*16807-(q.rng//127773)*2836
if n<=0 then n=n+2147483647 end
q.rng=n
return 1+n%j
end
a.DAY=960
local xl={{'001','001'},{'002','002'},{'003','003'},{'004','004'},{'005','005'},{'006','006'},
{'007','007'},{'008','008'},{'009','009'},{'00A','00A'},{'00B','00B'},{'00C','00C'}}local Ev={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}function a.year()return a.st.y0+a.st.day//336 end
function a.month()return a.st.day%336//28+1 end
function a.weekday()return a.st.day%7+1 end
function a.weekdayName()return a.T(Ev[a.weekday()])end
function a.week()return a.st.day%336//7+1 end
function a.winter()local A=a.month();return A==12 or A<=2 end
function a.dateText()
local q=a.st
if a.zh then return a.year()..'年'..a.T(xl[a.month()])..(q.day%28+1)..'日 '..a.weekdayName()end
return a.weekdayName()..' '..(q.day%28+1)..' '..a.T(xl[a.month()])..' '..a.year()end
function a.dmy(aa,a9)local v,A,m=aa%28+1,aa%336//28+1,(a9 or a.st.y0)+aa//336
return a.zh and string.format('%d.%02d.%02d',m,A,v)or string.format('%02d.%02d.%d',v,A,m)end
function a.clock(M)M=M or a.st.min;return string.format('%d:%02d',6+M//60,M%60)end
function a.span(M)local d=a.L
if M<60 then return M..d(-16554)end
if M%60==0 then return M//60 ..d(-8057)end
return M//60 ..d(-16555)..M%60 ..d(-16554)end
local function BM(w,h)if h==10000 or not w then return w end return w//10000*h+w%10000*h//10000 end
function a.px(w)return BM(w,a.st and a.st.px or 10000)end
function a.wx(w)return BM(w,a.st and a.st.wx or 10000)end
function a.money(o)local AK=o<0
if AK then o=-o end
local l=o>=1000000 and tostring(o//100)or string.format('%d.%02d',o//100,o%100)return(AK and'-$'or'$')..l
end
function a.news(bQ,aI,...)local q=a.st
if not q then return end
if aI and aI~=0 and q.hero and aI~=q.hero.town then return end
local j=q.news
table.insert(j,1,{q.day,aI or 0,bQ[1],bQ[2],...})if#j>40 then j[#j]=nil end
end
function a.newsText(u)local i={}for g=5,#u do
local w=a.T(u[g])i[g-4]=type(w)=='string'and w:gsub('{%a+}.*','…')or w
end
return a.F(a.L(u[3],u[4]),table.unpack(i))end
local rU={}function a.on(be,aZ)if be=='clear'then a.on('load',aZ);be='drop'end
rU[be]=rU[be]or{}table.insert(rU[be],aZ)end
function a.fire(be,...)local J=rU[be];if J then for g=1,#J do J[g](...)end end end
function a.note(av)a.said=av end
local function AZ(o)if o==0x1A0 or o==0x1AF then return 1 elseif o==0x1A1 or o==0x1B0 then return 2 end
if o>=0x1EA0 and o<=0x1EF9 then return o%2+1 end
return o>=0x100 and o<=0x17E and(o%2==1)==(o>=0x139 and o<=0x148 or o>=0x179)and 1 or o>=0x100 and o<=0x17E and 2
end
function a.cap(l)local o=utf8.codepoint(l,1)local j=utf8.offset(l,2)or#l+1
if o>=0x430 and o<=0x44F or o>=97 and o<=122 then o=o-32 elseif o==0x451 then o=0x401 elseif o>=0xE0 and o<=0xFE and o~=0xF7 then o=o-32 elseif AZ(o)==2 then o=o-1
elseif(o==0xBF or o==0xA1)and j<=#l then return utf8.char(o)..a.cap(l:sub(j))end
return utf8.char(o)..l:sub(j)end
function a.lower(l)local o=utf8.codepoint(l,1)local j=utf8.offset(l,2)or#l+1
if o>=0x410 and o<=0x42F or o>=65 and o<=90 then o=o+32 elseif o==0x401 then o=0x451 elseif o>=0xC0 and o<=0xDE and o~=0xD7 then o=o+32 elseif AZ(o)==1 then o=o+1 end
return utf8.char(o)..l:sub(j)end
function a.pay(aR,aq,O,aP)if O==0 then return end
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
bz(aR,-O);bz(aq,O)if a.Funds and(aR=='hero'or aR=='bank'or aq=='hero'or aq=='bank')then
a.Funds.record(q,aR,aq,O,aP)
end
local e=q.book
local fP=aP..'_c'local o=(e[fP]or 0)+O
e[aP]=(e[aP]or 0)+o//100
e[fP]=o%100
end
end
do
local a=Sim
local kD=...a.coldEnv={}local cz,mz={},nil
local bP,uC=0,false
local bM,wC={},false
local W,t3=pcall(string.packsize,'T')a.WIDE=W and t3==8 and 145 or 100
function a.pool(fw)local function V(j)return j*fw//2048*a.WIDE//100 end
a.POOL=fw
a.COLD,a.HARD=V(1280),V(1420)a.FULL,a.GAP=V(1420),150*a.WIDE//100
a.LAST,a.SLACK=V(1520),80*a.WIDE//100
a.ONE=60*a.WIDE//100
if a.U then a.U.TIGHT=V(1470)end
end
a.pool(2048)a.RICH=3600
function a.measure()local DM,xw,vJ=4600*a.WIDE//100,48,{}
a.collect()local fw=a.memKB()while fw<DM and pcall(function()vJ[#vJ+1]=string.rep(' ',xw*1024)end)do fw=fw+xw end
vJ=nil
a.collect()a.pool(a.clamp(fw*100//a.WIDE,2048,4600))end
a.coldReads=0
a.hits={}local function la(cA,fw)while bP>cA and fw>0 do
local aH
for g,c in pairs(cz)do if g~=0 and(not aH or c.at<cz[aH].at)then aH=g end end
cz[aH]=nil
bP,fw=bP-1,fw-a.ONE
end
end
local fP=0
function a.coldTrim(fm,jw)fm=fm or a.COLD
local kY=fm
if not jw and fm>0 then kY=a.clamp(fP+a.SLACK,fm,a.LAST)end
if not mz or bP==0 or uC or a.memKB()<=kY then return end
uC=true
if not jw then a.collect()end
local fw=a.memKB()if fw>fm then la(fm==0 and 0 or fw>a.HARD and 1 or jw and 2 or 4,fw-fm);a.collect()end
fP=a.memKB()uC=false
end
local function rG(hk)
a.ov=nil
local B,a3=kD(hk)local c=a.ov
a.ov=nil
return c,a3
end
local function f3(hk)if mz==nil then mz=rG(0)~=nil and rG(0)~=nil end
a.coldTrim()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e)end
local c,a3=a.timed('code',rG,hk)
if not c and mz then la(0,1<<20);a.collect();c,a3=rG(hk)end
if not c then error('cannot read c'..hk..': '..tostring(a3),0)end
a.coldReads=a.coldReads+1
cz[hk],c.at,cz[0]=c,0,a.coldReads
bP=bP+1
if#bM<12 and not wC then bM[#bM+1]=hk end
return c
end
function a.coldAhead(P,H8)while P[1]and rawget(cz,P[1])do table.remove(P,1)end
if not P[1]then return false end
if H8 then
wC=true
local hk=table.remove(P,1)bM[#bM+1]=hk
if not pcall(f3,hk)then while P[1]do table.remove(P)end end
wC=false
end
return true
end
function a.coldFirst()return table.concat(bM,' ')end
setmetatable(cz,{__index=function(B,hk)return f3(hk)end})function a.cold(z)return function(...)local c=cz[z>>8]c.at=cz[0]return c[z&255](...)end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local kO={}a.Fit=kO
local bm zZz.bm0=bm;
local kc=zCc(5682);
kO.start=zCc(5683);
function kO.on(t)return zZz.bm0 and zZz.bm0.on(t)or t end
function kO.close(t)if zZz.bm0 then zZz.bm0.close(t)end end
function kO.layer(r,b)if zZz.bm0 then return zZz.bm0.layer(r,b)end return ctx.layers:create(r,b)end
function kO.font(ah,j,It)return(zZz.bm0 and zZz.bm0.font or ah.size)(ah,j,It)end
function kO.back(j)return zZz.bm0 and zZz.bm0.back(j)or j end
function kO.touch(h,m)if zZz.bm0 then return zZz.bm0.touch(h,m)end return h,m end
kO.name=zCc(5684);

Sim.coldEnv[5634]=function()return kc,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local ag={list={},by={},tag={}}a.K=ag
local uk={__index={cap=0,jobs=0,pop=0,per=0,max=1,from=0,tiers='1'}}local function Q(z,ab,eO,c)c.id,c.name,c.cat=z,ab,eO
setmetatable(c,uk)local j=#ag.list+1
if ag.by[z]then error('duplicate id '..z)end
ag.list[j],ag.by[z]=c,j
for c2 in(c.tags or''):gmatch('%S+')do
ag.tag[c2]=ag.tag[c2]or{}table.insert(ag.tag[c2],j)end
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
local DG={hut={{{'00K','00K'},100},{{'018','018'},100},{{'019','019'},105},{{'01A','01A'},85},{{'01B','01B'},110}},house={{{'00L','00L'},100},{{'01C','01C'},125},{{'01D','01D'},110},
{{'01E','01E'},95}},rows={{{'01F','01F'},100},{{'01G','01G'},80},{{'01H','01H'},120},{{'01I','01I'},105}},tenement={{{'00N','00N'},100},{{'01J','01J'},115},
{{'01K','01K'},105},{{'01L','01L'},85}},block={{{'00O','00O'},100},{{'01M','01M'},115},{{'01N','01N'},95}},}for z,P in pairs(DG)do
local aN=ag.list[ag.by[z]]
aN.var={}for w,J in ipairs(P)do
aN.var[w]=setmetatable({name=J[1],pct=J[2],rent=aN.rent*J[2]//100,v=w},{__index=aN})end
end


end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,bj=a.L,a.hash
local K={w=30,h=20,KM=5,TOWNS=24}local mv={{20,13,12},{26,17,18},{30,20,24}}K.size=zCc(5685);
function K.sizeOf(j)return mv[j]end
a.W=K
local lH={{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},{'01X','01X'},
{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},{'01h','01h'},
{'01i','01i'},{'01j','01j'},{'01k','01k'},{'01l','01l'}}K.NAMES=lH
function K.idx(h,m)return m*K.w+h+1 end
function K.xy(k)k=k-1;return k%K.w,k//K.w end
local Dq={{1,0},{0,1},{-1,1},{-1,0},{-1,-1},{0,-1}}local pa={{1,0},{1,1},{0,1},{-1,0},{0,-1},{1,-1}}
function K.side(k,v)local h,m=K.xy(k)local D=(m%2==0 and Dq or pa)[v]local eW,c_=h+D[1],m+D[2]if eW>=0 and eW<K.w and c_>=0 and c_<K.h then return c_*K.w+eW+1 end
end
K.near=zCc(3843);
function K.dist(i,e)local cg,ch=K.xy(i);local bd,a_=K.xy(e)local ER,E3=cg-(ch-ch%2)//2,bd-(a_-a_%2)//2
local yW,yX=ER-E3,ch-a_
return(math.abs(yW)+math.abs(yX)+math.abs(yW+yX))//2
end
local dk={s='w',l='w',p='p',a='p',f='f',h='h',H='h',m='h'}function K.raw(k)return a.st.land:sub(k,k)end
function K.land(k)return dk[a.st.land:sub(k,k)]end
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
local ft=zCc(3851);
local GZ=zCc(3852);
local uX=zCc(3853);
local mI=zCc(3854);
local G1=zCc(3855);
local D_={4,3,3,3,2,2,2,2,2,2,2,2}
local sI=zCc(3856);
local tE={p=3,a=3,f=4,h=6,H=7,m=15}
local Cb=zCc(3845);
local G2=zCc(3857);
local GK=zCc(3858);
local G0=zCc(3859);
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
local Bv,Bu,dg zZz.Bv0=Bv;zZz.Bu1=Bu;zZz.dg2=dg;
K.reach=zCc(3585);
K.nearest=zCc(3909);
K.NATIONS={{'01q','01q'},{'01S','01S'},{'01r','01r'},{'01s','01s'},{'01t','01t'},{'01u','01u'}}
local G_=zCc(3860);
function K.nat(k)local A=a.st.nat;return A and(A:byte(k)-48)or 1 end
function K.natOf(c)return c.nat or 1 end
function K.natName(g)return a.T(K.NATIONS[(g+a.st.seed)%#K.NATIONS+1])end
K.make=zCc(5686);

Sim.coldEnv[3588]=function()return K,a,zZz end
Sim.coldEnv[3844]=function()return Cb,K,a,bj,ft,mI,tE,uX end
Sim.coldEnv[5380]=function()return K,a end
Sim.coldEnv[5636]=function()return Cb,D_,G0,G1,G2,GK,GZ,G_,K,a,bj,lH,mv,sI,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,bj,ag,K=a.L,a.hash,a.K,a.W
local y={cache={}}a.Town=y
local he,tc,lI=0,1,2
local function GF(f)return f&63 end
local function je(f)return f>>6&3 end
local function i4(f)return f>>8&255 end
local function jp(f)return f>>18&15 end
local function sF(f,o)return f&~(15<<18)|o<<18 end
local function bt(Q,cp,hV,i6,bl)return Q|cp<<6|hV<<8|(i6 or 0)<<16|(bl or 10)<<18 end
y.kindOf,y.stageOf,y.numOf,y.condOf,y.setCond=GF,je,i4,jp,sF
function y.ownerOf(f)return f>>16&3 end
function y.wardOf(k)return(k-1)//36+1 end
function y.wardAt(c,dI)for v,o in ipairs(c.cells)do if dI==o then return v end end
end
function y.name(c)return a.T(K.NAMES[c.n])end
function y.pair(c)return K.NAMES[c.n]end
function y.touch(c)y.cache[c.id]=nil end
function y.scan(c)local o=y.cache[c.id]if o then return o end
o={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},up={}}local P,j,cK=ag.list,o.n,o.up
for k=1,#c.plots do
local f=c.plots[k]local Q=f&63
if Q==0 then o.free=o.free+1
else
local cp=f>>6&3
if cp==tc then cK[Q]=(cK[Q]or 0)+1
elseif cp==lI then if f>>18&15==0 then o.ruins=o.ruins+1 else o.shut=o.shut+1 end end
if cp==he then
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
function y.has(c,c2)local j=y.scan(c).n
for B,Q in ipairs(ag.tag[c2]or{})do if j[Q]then return true end end
return false
end
function y.find(c,c2)local F,dN={},{}for B,Q in ipairs(ag.tag[c2]or{})do dN[Q]=true end
for k=1,#c.plots do
local f=c.plots[k]if dN[f&63]and f>>6&3==he then F[#F+1]=k end
end
return F
end
function y.at(c,k)local f=c.plots[k]or 0
local g=ag.list[f&63]if g and g.var then g=g.var[a.hash(a.st.seed,c.id*43+k,841)%1000%#g.var+1]end
return g,f
end
function y.isOpen(c,k)local f=c.plots[k];return f and f&63>0 and f>>6&3==he end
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
if i4(f)<g.cap then return true end
return bj(a.st.seed,a.st.day//7,c.id*1000+k,41)%100<g.cap
end
function y.wage(c,aN)local r,B,C=y.labour(c)return aN*(C>r and 110 or r-C>r//10 and 90 or 100)//100
end
function y.rent(c,g,k)local o=y.scan(c)local eX=o.cap-o.res
local bl=k and jp(c.plots[k])or 8
return a.px(g.rent*(eX<o.cap//20 and 130 or eX>o.cap//4 and 85 or 100)//100*(60+bl*5)//100)end
function y.rentAt(c,k)return y.rent(c,y.at(c,k),k)end
function y.rooms(c,ae)local an,r4={}for k=1,#c.plots do
if y.roomAt(c,k)and not(ae and ae.town==c.id and ae.plot==k)then
local z=y.at(c,k).id
local c5=y.rentAt(c,k)if not an[z]or c5<y.rentAt(c,an[z])then an[z]=k end
if not r4 or c5<r4 then r4=c5 end
end
end
return an,r4
end
function y.land(c)return a.px(4000+y.scan(c).res*2)end
function y.spot(c,k)return 100 end
y.price=zCc(5687);
y.fix=zCc(5688);
function y.cost(c,g)return ag.cost(g)end
y.yield=zCc(5689);
local hP=zCc(3846);
local bK=zCc(3847);
local G3=zCc(3861);
y.build=zCc(3862);
y.close=zCc(2305);
y.settle=zCc(3848);
y.leave=zCc(3863);
local function lB(c,g,bL)if g.id=='clinic'and c.projects and(c.projects.clinic or c.projects.gift)then bL=math.max(bL,g.pop)end
if g.cat=='home'or g.cat=='prod'then return nil end
if g.from>a.year()or bL<g.pop then return 0 end
if g.need=='rail'and not y.rail(c)then return 0 end
if g.need=='water'and K.around(c,'w')==0 then return 0 end
local j=1+(g.per>0 and(bL-g.pop)//g.per or 0)return j>g.max and g.max or j
end
local Gr=zCc(3864);
local Bx=zCc(3865);
local B8=zCc(5690);
local function au(c,o,u)
local z,aB=c.id,a.pay
local hl,fe,fF={z,'folk'},{z,'biz'},{z,'gov'}if o.jobs==0 then return end
local bk=a.Towns
local Bk,Bj,wr=o.pub*u//o.jobs,o.prod*u//o.jobs,o.trade*u//o.jobs
local ff=u*500
if ff>c.folk then ff=c.folk>0 and c.folk or 0 end
local FU=(o.n[ag.by.farm]or 0)*ag.list[ag.by.farm].jobs+(o.n[ag.by.fishery]or 0)*ag.list[ag.by.fishery].jobs
local pI=FU*u//o.jobs*1500
local mM=o.res*80
if mM>ff*2//5 then mM=ff*2//5 end
if pI>mM then pI=mM end
aB(hl,fe,pI,'food')
local dg=bk and bk.market(c)or 100
aB('world',fe,(Bj*1500-pI)*dg//100,'export')aB(fe,hl,(u-Bk)*620,'wages')aB(fF,hl,Bk*620,'wages')local yM=bk and bk.tax(c)or 10
aB(hl,fF,u*620*yM//100,'tax')aB(fe,fF,(Bj*400+wr*200)*yM//100,'tax')
local gh=bk and bk.stateAcc and bk.stateAcc(c)if gh then aB(hl,gh,u*620*bk.ntax(c)//100,'state')end
ff=ff-pI
local ba=ff*13//20
if ba>wr*2000 then ba=wr*2000 end
ba=ba*(bk and bk.trade and bk.trade(c)or 100)//100
aB(hl,fe,ba,'trade')
aB(hl,'world',ff-ba,'import')aB(fF,'world',o.halls*200,'upkeep')aB(fe,'world',o.shops*150,'upkeep')if c.gov<0 then
if gh and bk.canLend(c,-c.gov)then aB(gh,fF,-c.gov,'subsidy')else aB('world',fF,-c.gov,'subsidy')end
end
if c.biz<0 then aB('world',fe,-c.biz,'credit');c.red=(c.red or 0)+1 end
local ai=o.res*2500+100000
if c.gov>ai then aB(fF,gh or'world',c.gov-ai,'remit')end
ai=o.jobs*3000+50000
if c.biz>ai then aB(fe,'world',c.biz-ai,'dividend')end
ai=o.res*1500+10000
if c.folk>ai then aB(hl,'world',c.folk-ai,'savings')end
end
local v_=zCc(5148);
local xW=zCc(3866);
function y.week(c,dJ)local ig=false
local gW=y.scan(c).res>0 and not(a.Towns and a.Towns.gone(c))for k=1,#c.plots do
local f=c.plots[k]local cp=f>>6&3
local aD=a.st.self
if cp==tc and not(aD and aD.t==c.id and aD.i==k and y.ownerOf(f)==2)then
local bp=i4(f)-1
if bp<=0 then
c.plots[k]=bt(f&63,he,0,y.ownerOf(f),10);ig=true
if y.ownerOf(f)==2 then a.news(ag.list[f&63].cap>0 and{'01z','01z'}or{'41V','41V'},c.id)
elseif not dJ then a.news({'01+','01+'},c.id,y.pair(c),ag.list[f&63].name)end
else c.plots[k]=f-256 end
y.touch(c)elseif cp==lI and f&63>0 then
local j,bl,aD=i4(f)+1,jp(f),y.ownerOf(f)
if bl>0 and j>=12 then
c.plots[k]=bt(f&63,lI,0,aD,bl-1);y.touch(c)elseif bl==0 and j>=250 then
if aD~=2 and gW then c.plots[k]=0;y.touch(c)end
else c.plots[k]=f+256 end
end
end
local o=y.scan(c)local r,u,C=y.labour(c)c.emp=u
if not dJ then au(c,o,u)end
if r>C then
local js=r-C-(dJ and 0 or r//20)if js>0 then y.leave(c,dJ and js*5//2 or js*5//8+1);ig=true end
elseif C>r then
local bZ=(C-r)*5//2+1
local eX=o.cap-o.res-(o.cap//12+2)local wv=0
while eX<bZ and wv<(dJ and 40 or 1)do
wv=wv+1
local ad=xW(c,o,dJ,eX)if not ad then break end
eX=eX+ad
o=y.scan(c)ig=true
end
local lU=bZ<eX and bZ or eX
if lU<0 then lU=0 end
lU=lU*(y.pull and y.pull(c)or 100)//100
if not dJ and lU>o.res//40+3 then lU=o.res//40+3 end
if lU>0 and y.settle(c,lU)>0 then ig=true end
end
o=y.scan(c)if o.cap-o.res<o.cap//12+2 and xW(c,o,dJ,o.cap-o.res)then ig=true end
o=y.scan(c)if not dJ and o.cap-o.res>o.cap//4 and(a.st.day//7+c.id)%4==0 then
for Q=1,5 do
local k=(o.n[Q]or 0)>0 and B8(c,Q,true)
if k and o.cap-o.res-ag.list[Q].cap>o.cap//5 then y.close(c,k,'empty');ig=true;break end
end
end
if not dJ and o.res>0 and not y.has(c,'food')and(o.n[ag.by.farm]or 0)+(o.up[ag.by.farm]or 0)==0 then
if v_(c,ag.by.farm)or y.build(c,ag.by.farm)then ig=true end
end
local aR,aq=1,#ag.list
if not dJ then c.turn=c.turn%#ag.list+1;aR,aq=c.turn,c.turn end
for Q=aR,aq do
local g=ag.list[Q]local dN=lB(c,g,o.res)if dN then
local cs=o.n[Q]or 0
local ec=cs+(o.up[Q]or 0)if dN>ec then
local ap=y.cost(c,g)
local az=g.pub and'gov'or'biz'if dJ then
if y.build(c,Q,true)then ig=true end
elseif v_(c,Q)then
a.pay({c.id,az},'world',c[az]>ap//4 and ap//4 or 0,'repair');ig=true
elseif g.pub and c.gov>=ap//2 then
if y.build(c,Q)then
a.pay('world',{c.id,'gov'},ap//2,'grant');a.pay({c.id,'gov'},'world',ap,'build');ig=true
end
elseif not g.pub and c[az]>=ap then
if y.build(c,Q)then a.pay({c.id,az},'world',ap,'build');ig=true end
end
elseif cs>0 and lB(c,g,o.res*5//4)<cs then
local k=B8(c,Q)if k then
y.close(c,k,'few')if not dJ then a.news({'01-','01-'},c.id,y.pair(c),g.name)end
ig=true
end
end
o=y.scan(c)end
end
return ig
end
y.year=zCc(5691);
y.found=zCc(3849);

Sim.coldEnv[2309]=function()return a,bt,i4,jp,lI,y end
Sim.coldEnv[3845]=function()return Bx,G3,Gr,K,a,ag,bK,bj,bt,hP,he,i4,je,jp,lI,sF,tc,v_,y end
Sim.coldEnv[5125]=function()return bt,he,je,jp,lI,y end
Sim.coldEnv[5637]=function()return K,a,ag,bj,he,i4,je,jp,lI,sF,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y=a.L,a.K,a.W,a.Town
local E={}a.Hero=E
local Z=a.clamp
E.CAUSE={hunger={'022','022'},cold={'023','023'},ill={'024','024'},age={'025','025'},work={'026','026'},
gloom={'027','027'},tired={'028','028'},}function E.age()local b=a.st.hero;return b.age0+(a.st.day-b.day0)//336 end
function E.top()local i=E.age()local ai=i<=50 and 100 or Z(100-(i-50)*3//2,30,100)if a.BodyParts and a.BodyParts.get(a.st.hero,'lungs')>=1 and ai>90 then ai=90 end
return ai
end
function E.town()return a.st.towns[a.st.hero.town]end
function E.fx(as,aP)local b=a.st.hero
for g,v in pairs(as)do
local ai=g=='health'and E.top()or 100
if g=='health'and v<0 and a.st.level==1 and v>-100 then v=-math.max(1,-v*3//4)end
local w=Z(b[g]+v,0,ai)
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
function E.tire(j,hm)if j<=0 then return j end
local v=E.q(2)+(hm and E.q(1)or 0)local b=a.st.hero
if hm and a.BodyParts.works(b,'legs')>=1 and not(b.things and b.things[15])then j=j*3//2 end
return math.max(1,j*(10-v)//10)end
function E.name(b)b=b or a.st.hero
if b.name then return b.name end
if not b.n then return d(-149)end
return a.People.name({f=b.sex==2,n=b.n,s=b.s})end
E.new=zCc(3867);
function E.rumour(c)local an,eX
for B,n in ipairs(K.roadsOf(c.id))do
local p=a.st.towns[n[1]==c.id and n[2]or n[1]]local r,B,C=y.labour(p)local j=C-r+#E.vacancies(p)if j>(eX or 0)then an,eX=p,j end
end
return an
end
local xI={60,25,10,5}local function Ba(g,bT)local O=0
for o in g.tiers:gmatch('%d')do O=O+xI[tonumber(o)]end
local j=g.jobs*xI[bT]//O
return j>0 and j or 1
end
function E.pay(c,bT,bt)local j=y.wage(c,ag.tier[bT].pay)
if bt and a.Work and a.Work.payPct then j=j*a.Work.payPct(c,bt,bT)//100 end
return j
end
function E.post(b)local Y=a.st.civ and a.st.civ.of
if Y and a.st.towns[Y.c]then return a.F(d(-150),y.name(a.st.towns[Y.c]))end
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
local r,B,C=y.labour(c)local g9=q.day//7
for k=1,#c.plots do
if y.isOpen(c,k)then
local g=y.at(c,k)if g.jobs>0 then
for o in g.tiers:gmatch('%d')do
local bT=tonumber(o)local e0=bT==4 and 2+Ba(g,bT)//2 or 4+Ba(g,bT)*(C>r and 6 or 2)if e0>90 then e0=90 end
if a.hash(q.seed,g9,c.id*1000+k,bT)%100<e0 then F[#F+1]={plot=k,tier=bT}end
end
end
end
end
return F
end
local D9,Ea=8*336,50
E.unfit=zCc(5638);
E.hire=zCc(5693);
E.tax=zCc(5639);
local ll=zCc(5694);
E.employer=zCc(5695);
E.boss=zCc(5696);
E.wage=zCc(5697);
E.settle=zCc(5698);
E.held=zCc(5699);
E.lose=zCc(5700);
E.closed=zCc(2306);
E.illNews={'02R','02R'}E.medicate=zCc(2307);
local function JK(b)local T=b.job
if T then
local es,jS=E.settle(T)if es then
a.news({'02S','02S'},b.town,a.money(es),a.money(jS))
end
if T.miss>=3 then E.lose({'02T','02T'})else T.miss=0 end
end
end
local JN=zCc(2308);
function E.night(b8)local q,b=a.st,a.st.hero
if b.prom and a.Secret then a.Secret.arrival()end
local u0=b8~='street'local Gn=b.health
local iz=a.weekday()if b.job and iz<=6 and b.did.shift~=q.day and not b.ill and b8~='ward'then b.job.miss=b.job.miss+1 end
local vj=0
while vj<2 and b.stock>0 and b.food<=75 do b.stock=b.stock-1;b.food=Z(b.food+35,0,100);vj=vj+1 end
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
E.fx({health=-2},'ill')if u0 and b.food>0 and cR.days>=cR.len then
b.ill=nil
a.news({'02e','02e'},b.town)
elseif cR.days>cR.len+3 and a.rnd(100)<=15 then
cR.sev=2
a.news({'02f','02f'},b.town)end
else
E.fx({health=-4},'ill')local vW=3
if q.level~=3 and not y.has(E.town(),'heal2')then
vW=vW+(q.level==1 and 3 or 1)+math.max(0,E.q(2))//2
end
if u0 and b.food>=40 and a.rnd(100)<=vW then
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
b.ill={sev=1,days=0,len=4+a.rnd(4)}a.news(E.illNews,b.town)elseif u0 and b.food>=40 then E.fx({health=2})end
end
if b.health>E.top()then b.health=E.top()end
q.day,q.min=q.day+1,0
b.lostDay=Gn-b.health
if b.health>E.top()then b.health=E.top()end
local aa=q.day
if aa%7==6 then JK(b)end
if aa%7==0 then JN(b)end
for z,c in ipairs(q.towns)do if z%7==aa%7 then y.week(c)end end
if aa%336==0 then E.newYear()end
if a.People then a.People.day()end
if aa%7==0 then a.fire('week')end
a.fire('night',b8)for g,w in pairs(b.hurt)do b.hurt[g]=w-(w+9)//10 end
if b.health<=0 then E.die()end
end
E.newYear=zCc(5701);
E.die=zCc(5702);

Sim.coldEnv[2310]=function()return E,a,ag,y end
Sim.coldEnv[3846]=function()return E,a end
Sim.coldEnv[5638]=function()return D9,E,Ea,K,a,ag,d,ll,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah=a.L,a.F
local E=a.Hero
local cO={}a.BodyParts=cO
local tw={{id='eyes',n={'02i','02i'},lv={{'02j','02j'},{'02k','02k'},{'02l','02l'},{'02m','02m'}},st={{},{},{6,2},{6,3}},aid={2,{'02n','02n'}}},
{id='ears',n={'02o','02o'},lv={{'02p','02p'},{'02q','02q'},{'02r','02r'}},st={{},{},{}},aid={2,{'02s','02s'}}},{id='arms',n={'02t','02t'},lv={{'02u','02u'},{'02v','02v'},{'02w','02w'}},st={{},{3,1},{1,2,3,2}},aid={2,{'02x','02x'}}},
{id='legs',n={'02y','02y'},lv={{'02u','02u'},{'02z','02z'},{'02+','02+'}},st={{},{3,1},{3,2,2,1}},aid={2,{'02-','02-'}}},{id='back',n={'030','030'},lv={{'031','031'},{'032','032'}},st={{},{}}},
{id='lungs',n={'033','033'},lv={{'02u','02u'},{'034','034'},{'035','035'}},st={{},{},{2,1}}},{id='heart',n={'036','036'},lv={{'037','037'},{'038','038'}},st={{},{}}},{id='stomach',n={'039','039'},lv={{'03A','03A'},{'03B','03B'}},st={{},{}}},
{id='appendix',n={'03C','03C'},lv={{'03D','03D'},{'03E','03E'}},st={{},{}}},}local h9={}for k,f in ipairs(tw)do h9[f.id]=f end
cO.PARTS=tw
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
local function a4(z)return h9[z]end
function cO.get(b,z)return ac(b)[z]or 0 end
function cO.works(b,z)local w=cO.get(b,z)local f=a4(z)if w>0 and f.aid and b.aid and b.aid[z]and w<=f.aid[1]then return 0 end
return w
end
cO.set=zCc(5703);
cO.give=zCc(5704);
function cO.name(z)return a4(z).n end
cO.word=zCc(5705);
local DP={see={'03F','03F'},hear={'03G','03G'},
arm={'03H','03H'},leg={'03I','03I'},back={'03J','03J'},lungs={'03K','03K'},heart={'03L','03L'},
}local function am(g)return a.T(DP[g])end
cO.able=zCc(5640);
function cO.marked(b)ac(b)for B,z in ipairs({'eyes','ears','arms','legs'})do if cO.works(b,z)>=(z=='eyes'and 2 or 1)then return true end end
return false
end
cO.lines=zCc(2601);
local Ex={{'drive',{'03M','03M'}},{'cycle',{'03N','03N'}},{'heavy',{'03O','03O'}},
{'army',{'03P','03P'}},{'fight',{'03Q','03Q'}},{'see',{'03R','03R'}}}function cO.closed(b)local F={}for B,r in ipairs(Ex)do if cO.able(b,r[1])then F[#F+1]=a.T(r[2])end end
return table.concat(F,', ')
end
local function e0(j)return a.rnd(1000)<=j end
local Dn={mine=true,plant=true,factory=true,sawmill=true}a.on('year',zCc(5706))a.on('week',function()local b=a.st and a.st.hero
if not b or b.dead or b.ill or b.jail or not a.winter()then return end
local i,Am=E.age(),cO.get(b,'lungs')local bc=3*(Am+1)*(i>=65 and 4 or i<=5 and 2 or 1)*(b.home and 1 or 3)if a.rnd(10000)>bc then return end
b.ill={sev=2,days=0,len=10,k='pneu'}E.fx({health=-math.min(12,math.max(0,b.health-10))},'ill')a.news({'03V','03V'},0)if Am==0 and a.rnd(10)==1 then cO.set(b,'lungs',1)end
end)cO.aids=zCc(5204);
cO.PARTS_WORD=zCc(5707);

Sim.coldEnv[2567]=function()return a,cO,tw end
Sim.coldEnv[5127]=function()return a,cO,d end
Sim.coldEnv[5639]=function()return Dn,E,a,a4,ac,am,cO,e0,h9 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,E,y=a.L,a.F,a.Hero,a.Town
local Z,M,N=a.clamp,math.min,math.max
local aV={}a.Self=aV
local qX={honest='crook',crook='honest',kind='cruel',cruel='kind',brave='coward',coward='brave',generous='greedy',greedy='generous',
diligent='lazy',lazy='diligent',careful='reckless',reckless='careful',loyal='faithless',faithless='loyal',modest='vain',vain='modest'}aV.OPP=qX
aV.mark=zCc(4865);
function aV.good()return aV.trail('kind')+aV.trail('generous')end
local tk=10
aV.far=zCc(5641);
a.on('night',function()local b=a.st and a.st.hero
if b and not b.dead and not(b.arr and b.arr[1]==b.town)then b.arr={b.town,a.st.day}end
end)function aV.trail(g)local c=a.st.hero.trail or{};return(c[g]or 0)-(c[qX[g]]or 0)end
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
local function jX(b)local r=0
for B,i in ipairs(aV.assets(b))do r=r+i[2]end
local bF=a.st.px or 10000
return r//100*10000//bF
end
aV.wealth=jX
local h7={}function aV.class(b)b=b or a.st.hero
if h7.day~=a.st.day or h7.cash~=b.cash or h7.bank~=b.bank or h7.h~=b then h7.day,h7.cash,h7.bank,h7.h,h7.w=a.st.day,b.cash,b.bank,b,jX(b)end
local r=h7.w
return r<20 and 1 or r<150 and 2 or r<2000 and 3 or r<10000 and 4 or 5
end
local eA={day=-1}function aV.tags(b)b=b or a.st.hero
local q=a.st
if eA.day==q.day and eA.h==b and eA.cash==b.cash then return eA.t end
local c,dl={},a.BodyParts
local gP=aV.class(b)c.destitute,c.poor,c.rich,c.wealthy=gP==1,gP<=2,gP==5,gP>=4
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
local gm=b.fame and b.fame[b.town]or 0
c.famous,c.unknown,c.notorious=gm>=50,gm<10 and gm>-10,gm<=-30
local cH=b.traits or{}c.record,c.foreign,c.veteran,c.scarred,c.shell=cH.record and true or false,cH.foreign and true or false,(q.mil and q.mil.vet)and true or false,cH.scar and true or false,cH.shell and true or false
if dl then
c.lame=dl.works(b,'legs')>=1
c.blind=dl.get(b,'eyes')>=3
c.deaf=dl.works(b,'ears')>=2
c.maimed=dl.marked(b)end
c.sick=b.ill~=nil or b.inj~=nil
c.indebted=a.Money and a.Money.owed and a.Money.owed()>0 or false
local i=E.age()c.young,c.old=i<25,i>=60
c.woman=b.sex==2
local r5,dR=false,false
for B,f in ipairs(b.pp or{})do if f.mate then r5=true end end
dR=q.fam and q.fam.kids and#q.fam.kids>0 or false
c.married,c.parent=r5,dR
local p=E.q
c.strong,c.weak=p(1)>=2,p(1)<=-2
c.sharp,c.slow=p(4)>=2,p(4)<=-2
c.charming,c.plain=p(5)>=2,p(5)<=-2
c.lucky,c.unlucky=p(6)>=2,p(6)<=-2
c.dirty=(b.clean or 50)<30
c.dressed=(b.dress or 0)>50
for B,g in ipairs({'honest','kind','brave','generous','diligent','careful','loyal','modest'})do
local w=aV.trail(g)c[g],c[qX[g]]=w>=2,w<=-2
end
if a.Perks then for g in pairs(b.perks or{})do c['pk_'..g]=true end end
local jU=b.tm and b.tm.have
if jU then for g in pairs(jU)do c['te_'..g]=true end end
eA.day,eA.h,eA.cash,eA.t=q.day,b,b.cash,c
return c
end
function aV.is(c2)return aV.tags()[c2]and true or false end
function aV.touch()eA.day=-1;h7.day=-1 end
local zo=zCc(3868);
a.on('begin',zo);a.on('clear',zo)aV.regardParts=zCc(5642);
aV.regard=zCc(5643);
function aV.meetWord(n)local k=Z(n,-3,3)+4
return(d(-242)):match(('[^|]*|'):rep(k-1)..'([^|]*)')
end
aV.lean=zCc(4866);
aV.fame=zCc(4867);
local function ml(g,b)if g=='age'then return E.age()elseif g=='regard'then return aV.regard()elseif g=='class'then return aV.class(b)elseif g=='fame'then return b.fame and b.fame[b.town]or 0
elseif g=='edu'then return b.edu or 0 elseif g=='tier'then return b.job and b.job.tier or 0
elseif g=='cash'then aV.class(b);return h7.w
elseif g:sub(1,6)=='trail.'then return aV.trail(g:sub(7))elseif g:sub(1,2)=='n.'then return a.Check.n(g:sub(3))elseif g:sub(1,3)=='sk.'then return a.Check.sk(g:sub(4))elseif g:sub(1,4)=='rep.'then return a.Rep and a.Rep.get(g:sub(5))or 0
elseif g=='yrs'then return b.arr and b.arr[1]==b.town and(a.st.day-b.arr[2])//336 or 0
elseif g=='skill'then return b.skill or 0
elseif g=='kids'then return a.st.fam and a.st.fam.kids and#a.st.fam.kids or 0
elseif g:match('^s%d$')then return b.stats[tonumber(g:sub(2))]or 0 end
return 0
end
local function Jf(l,b,c)local g,cE,j=l:match('^([%w%.]+)([<>=]+)(%-?%d+)$')if g then
local w,A=ml(g,b),tonumber(j)if cE=='>='then return w>=A elseif cE=='<='then return w<=A elseif cE=='>'then return w>A elseif cE=='<'then return w<A end
return w==A
end
if l:sub(1,1)=='!'then return not c[l:sub(2)]end
return c[l]and true or false
end
function aV.match(gH)if not gH or gH==''then return true end
local b=a.st.hero
local c=aV.tags(b)for l in gH:gmatch('%S+')do if not Jf(l,b,c)then return false end end
return true
end
function aV.weight(gH)if not gH or gH==''then return 100 end
local r=100
for a4 in gH:gmatch('%S+')do
local bl,d5=a4:match('^(.-):(%d+)$')if bl and aV.match((bl:gsub('&',' ')))then r=r*tonumber(d5)//100 end
end
return r
end
local wS=a.data(1,0,88,"|b_dog:01|b_gas:02|b_river:03|b_mush:04|b_roof:05|b_bone:06|house_mice:07|house_wall:08|house_leak:08|house_guests:09|house_lodger:0A|house_orchard:0B|req_1:0C|req_2:0D|req_3:0E|req_4:0F|req_5:0G|req_6:0H|pal_fish:0I|pal_drink:0J|pal_blood:0K|pal_alibi:0L|pal_money:0M|pal_wed:0N|pal_bet:0O|pal_word:0P|pal_home:0Q|wk_e1:0R|wk_e2:0S|wk_e3:0T|wk_e4:0U|wk_e5:0V|wk_e6:0W|wk_e7:0X|wk_e8:0Y|wk_e9:0Z|wk_j1:0a|wk_j2:0b|wk_j3:0c|wk_j4:0d|clash_3:0e|clash_4:0f|clash_5:0g|clash_6:0h|clash_7:0A|clash_8:0i|en_10:0j|en_11:0k|en_12:0l|en_13:0m|en_14:0A|en_15:0n|en_16:0o|en_17:0p|en_18:0q|en_19:0r|en_20:0s|en_21:0t|s_blind:0u|s_lame:0v|s_deaf:0w|s_rich:0x|s_ball:0y|s_bread:0z|s_shoes:0+|s_papers:0-|s_record:10|s_trusted:11|s_fence:12|s_seat:13|s_vet:14|s_scar:15|s_famous:16|s_notor:17|s_letters:18|s_lecture:19|s_woman:1A|s_young:1B|s_kids:1C|s_spouse:1D|s_owed:1E|s_night:1F|d_wallet:1G|d_old:1H|d_class:1I|q_debtor:1J|fk_fire:1K|fk_sign:1L|fk_med:1M|fk_card:1N|fk_door:1O")aV.AFF=wS
aV.choose=zCc(5162);
aV.need=zCc(3376);
aV.deed=zCc(4868);
local xm={health={'03r','03r'},energy={'03s','03s'},food={'03t','03t'},mood={'03u','03u'},fame={'03v','03v'},skill={'03w','03w'},stock={'03x','03x'},trust={'03y','03y'},
cond={'03z','03z'},clean={'03+','03+'},rec={'03-','03-'}}local function oN(j)return(j>0 and' +'or' ')..j end
aV.apply=zCc(2309);
aV.words=zCc(3602);

Sim.coldEnv[2312]=function()return E,M,N,Z,a,aV,d,oN,xm,y end
Sim.coldEnv[3336]=function()return a,aV,ah,d end
Sim.coldEnv[3592]=function()return a end
Sim.coldEnv[3848]=function()return eA,h7 end
Sim.coldEnv[4872]=function()return N,Z,a,aV,qX end
Sim.coldEnv[5128]=function()return a,aV,wS end
Sim.coldEnv[5640]=function()return E,Z,a,aV,d,tk end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,E,aV=a.L,a.Hero,a.Self
local Z,M,N=a.clamp,math.min,math.max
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
local DH={{'04L','04L'},{'04M','04M'},{'012','012'},{'04N','04N'},{'04O','04O'},{'04P','04P'}}bs.level=zCc(5169);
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
local gy={tired={'04X','04X'},hurt={'04Y','04Y'},ill={'024','024'},low={'04Z','04Z'},
skill={'03w','03w'},trade={'04a','04a'},years={'04b','04b'},hard={'04c','04c'},easy={'04d','04d'},body={'04e','04e'},feat={'04f','04f'},them={'04g','04g'},friend={'04h','04h'}}
bs.PART=gy
bs.odds=zCc(4873);
bs.word=zCc(4874);
local GB=zCc(4875);
bs.roll=zCc(4876);
local D0={[2]={'04r','04r'},[1]={'04s','04s'},[0]={'04t','04t'},[-1]={'04u','04u'},[-2]={'04v','04v'}}
bs.say=zCc(4877);

Sim.coldEnv[4617]=function()return E,Z,a,aV,bs end
Sim.coldEnv[4873]=function()return D0,E,GB,M,N,Z,a,aV,bs,d,gy end
Sim.coldEnv[5129]=function()return DH,a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aV,bs=a.L,a.Self,a.Check
local j6={}a.Perks=j6
j6.LIST=a.data(89,36,36,nil)j6.has=zCc(4670);
j6.bonus=zCc(4878);
function j6.week()local q=a.st
local b=q.hero
if not b or b.dead then return end
b.perks=b.perks or{}if aV.is('married')then bs.cnt('famweeks')end
for k=1,j6.LIST.n do
local u=j6.LIST:get(k)local cz,zQ=b.perks[u[1]],aV.match(u[5])
if not cz and zQ then
b.perks[u[1]]=q.day
aV.touch()if a.Press then a.Press.note('life',u[7]and{'06f','06f'}or{'06g','06g'},0,u[2],u[4])end
elseif cz and u[7]and not zQ then
b.perks[u[1]]=nil
aV.touch()if a.Press then a.Press.note('life',{'06h','06h'},0,u[2])end
end
end
end
a.on('week',j6.week)local In=bs.roll
bs.roll=zCc(4879);
local cf
a.on('week',function()local b=a.st.hero
if not b or b.dead then return end
local gP=aV.class(b)
if cf and cf>=3 and gP==1 then bs.cnt('ruin');bs.cnt('crisis')end
if(b.health or 100)<25 and a.st.day-(b.crisisDay or-999)>336 then b.crisisDay=a.st.day;bs.cnt('crisis')end
cf=gP
end)a.on('begin',function()cf=nil end);a.on('clear',function()cf=nil end)
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead or q.day%28>=7 then return end
local BI=b.cnt and b.cnt.sh0
if BI and b.job then
local j=(b.shifts or 0)-BI
if j>=22 then aV.mark('diligent')elseif j<8 then aV.mark('lazy')end
end
b.cnt=b.cnt or{}b.cnt.sh0=b.shifts or 0
end)
Sim.coldEnv[4618]=function()return a end
Sim.coldEnv[4874]=function()return In,a,j6 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,aV,y=a.L,a.Self,a.Town
local Z=a.clamp
local eb={}a.Rep=eb
eb.G={'workers','biz','police','crime','gov','intel','army','med','church','press'}eb.NAME={workers={'06i','06i'},biz={'06j','06j'},police={'06k','06k'},crime={'06l','06l'},
gov={'06m','06m'},intel={'06n','06n'},army={'06o','06o'},med={'06p','06p'},church={'06q','06q'},press={'06r','06r'}}eb.GIVES={workers={'06s','06s'},biz={'06t','06t'},
police={'06u','06u'},crime={'06v','06v'},gov={'06w','06w'},intel={'06x','06x'},
army={'06y','06y'},med={'06z','06z'},church={'06+','06+'},press={'06-','06-'}}local j3={farm='workers',fishery='workers',sawmill='workers',mine='workers',workshop='workers',factory='workers',plant='workers',
station='workers',depot='workers',port='workers',fire='workers',bath='workers',park='workers',stadium='workers',market='biz',shop='biz',store='biz',tavern='biz',cafe='biz',restaurant='biz',inn='biz',bank='biz',offices='biz',police='police',court='gov',townhall='gov',post='gov',school='intel',college='intel',university='intel',library='intel',
theatre='intel',cinema='intel',club='intel',clinic='med',hospital='med',pharmacy='med',church='church',paper='press'}function eb.of(GE)return j3[GE]end
eb.at=zCc(4104);
function eb.get(t)local n=a.st.hero.rep;return n and n[t]or 0 end
eb.add=zCc(2310);
local Dj={honest={'police',1,'crime',-1},crook={'police',-2,'crime',2,'biz',-1},kind={'church',2,'workers',1},cruel={'workers',-2,'church',-2,'crime',1},brave={'army',1,'workers',1},coward={'army',-2},
generous={'church',2,'workers',1},greedy={'workers',-1,'church',-1,'biz',1},diligent={'biz',1,'workers',1},lazy={'biz',-1},loyal={'workers',1},faithless={'workers',-2,'biz',-1},modest={'church',1},vain={'intel',-1}}local G4=aV.mark
aV.mark=zCc(4880);
a.on('week',zCc(2311))eb.word=zCc(4656);
eb.hire=zCc(5662);

Sim.coldEnv[2315]=function()return Z,a,aV,eb end
Sim.coldEnv[4107]=function()return j3,y end
Sim.coldEnv[4619]=function()return d end
Sim.coldEnv[4875]=function()return Dj,G4,eb end
Sim.coldEnv[5643]=function()return a,eb end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E=a.L,a.K,a.W,a.Town,a.Hero
local X={list={},by={}}a.A=X
local uk={__index={mins=0,cost=0,tire=0,from=0,to=a.DAY+1}}local function aJ(z,eO,ab,c)if X.by[z]then error('duplicate id '..z)end
c.id,c.cat,c.name=z,eO,ab
setmetatable(c,uk)X.list[#X.list+1]=c
X.by[z]=c
return c
end
X.register=aJ
X.CATS={{'food',{'077','077'}},{'rest',{'078','078'}},{'care',{'079','079'}},{'study',{'07A','07A'}},{'deal',{'07B','07B'}}}function X.place(i,k)
local c=E.town()if not i.tag then return 0 end
if k then
if not y.isOpen(c,k)then return end
for c2 in(y.at(c,k).tags or''):gmatch('%S+')do if c2==i.tag then return k end end
return
end
return y.find(c,i.tag)[1]end
a.medCost=zCc(3589);
local function lV(i,c,k)local o=type(i.cost)=='function'and i.cost(c,k)or i.cost
if not o or o<=0 then return o end
o=a.px(o)if i.cat=='care'and i.id~='cure'then return a.medCost(o)end
return o
end
X.costOf=lV
function X.start(i)local A=a.st.min;return A<i.from and i.from or A end
function X.can(i,k,h)local q,b,c=a.st,a.st.hero,E.town()if b.dead then return d(-460),'other'end
local bt=X.place(i,k)if not bt then return d(-461),'place'end
if i.home and not(b.home and b.home.town==c.id and y.isOpen(c,b.home.plot))then return d(-462),'place'end
if i.job and not(b.job and b.job.town==c.id and y.isOpen(c,b.job.plot))then return d(-463),'place'end
if i.week and a.weekday()==7 then return d(-464),'hours'end
local fo=X.start(i)if fo>=i.to and i.late then return a.T(i.late),'hours'end
if fo>=i.to then return a.F(d(-465),a.clock(i.to)),'hours'end
if fo+i.mins>a.DAY then return d(-466),'time'end
local ap=lV(i,c,bt)if b.cash<ap then return a.F(d(-256),a.money(ap)),'cash'end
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
local q,b,c=a.st,a.st.hero,E.town()local bt=X.place(i,k)local ap=lV(i,c,bt)q.min=X.start(i)+i.mins
if ap>0 then
local g=bt>0 and y.at(c,bt)a.pay('hero',{c.id,g and g.pub and'gov'or'biz'},ap,i.id)
end
if i.tire>0 then b.energy=b.energy-E.tire(i.tire,i.id=='shift'and b.job and b.job.tier==1)end
if i.fx then a.Self.apply(i.fx,{floor=0})end
if i.once then b.did[i.id..(i.tag and bt or'')]=q.day end
local av=i.run and i.run(b,c,bt,h)or i.done and a.T(i.done)or a.T(i.name)
if a.People and not b.dead and(i.meet or i.id=='shift')and bt then
local az=a.People.chance(c,i.job and b.job and b.job.plot or bt,i.meet and 30 or 8)if az then av=av..' '..a.F(d(-469),a.People.name(az))end
end
a.note(av)
return true,av
end
local Dv={market=55,shop=70,store=85}aJ('buy_food','food',{'07M','07M'},{tag='food',mins=30,to=720,cost=function(c,k)local g=k and k>0 and y.at(c,k);return g and Dv[g.id]or 70 end,test=function(b)if b.stock>14 then return d(-471)end end,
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
run=zCc(5710)})local Hb=zCc(5205);
aJ('medicine','care',{'083','083'},{tag='medicine',mins=20,cost=25,to=720,
test=Hb,run=function(b)E.medicate(b,3)return d(-516)end})for cv=1,3 do
aJ('study'..cv,'study',({{'085','085'},{'086','086'},{'087','087'}})[cv],
{tag='study'..cv,once=true})end
aJ('put','deal',{'088','088'},{tag='bank',mins=20,week=true,to=660,test=zCc(3330),
run=zCc(5711)})aJ('take','deal',{'08B','08B'},{tag='bank',mins=20,week=true,to=660,
test=zCc(5712),run=zCc(5713)})
aJ('paper','deal',{'08E','08E'},{tag='ads',mins=20,cost=2,once=true,run=zCc(5714)})
aJ('clothes','deal',{'08G','08G'},{tag='goods',mins=40,cost=250,to=720,test=zCc(5206),run=function(b)b.dress=100;return d(-530)end})
aJ('letter','deal',{'08J','08J'},{tag='mail',mins=30,cost=3,week=true,to=660,test=zCc(5715),run=zCc(5716)})
aJ('shift','work',{'08P','08P'},{job=true,mins=480,tire=45,to=181,once=true,late={'08Q','08Q'},test=zCc(5717),run=zCc(5718)})X.ODD=45
local pb=a.data(125,16,16,nil)local xz={'305 farm 9999','404 port 9999','304 market 9999','508 fishery 9999','607 farm 9999','608 market 9999','609 any 9999','810 farm 9999','810 market 9999','911 farm 9999','1202 port 1935','1102 station 1955','1203 fishery 9999','1103 market 9999','1202 station 9999','0 any 9999'}
X.season=zCc(3887);
aJ('odd','work',{'091','091'},{tag='odd',mins=240,tire=30,to=540,once=true,test=zCc(3888),run=zCc(5889)})local pM=zCc(5890);
local e_=zCc(5891);
local function l7(z,ab,c)c.rich,c.cat=true,'rest';return aJ(z,'rest',ab,c)end
l7('opera',{'097','097'},{tag='show',y0=1860,mins=200,cost=1800,from=720,fx={mood=20},meet=true,
run=zCc(5892)})
l7('races',{'09A','09A'},{tag='sport',y0=1870,mins=240,cost=1600,from=600,fx={mood=10},meet=true,run=zCc(5893)})l7('waters',{'09D','09D'},{tag='wash',y0=1850,mins=300,cost=1200,fx={mood=15,health=4,energy=30},
done={'09E','09E'}})l7('portrait',{'09F','09F'},{mins=180,cost=12000,from=480,to=960,
test=zCc(5894),run=zCc(5895)})
l7('balloon',{'09I','09I'},{tag='walk',y0=1880,y1=1940,mins=180,cost=6000,from=480,to=900,run=zCc(5896)})l7('ball',{'09L','09L'},{home=true,mins=300,cost=20000,from=600,
test=zCc(5897),run=zCc(5898)})l7('fountain',{'09P','09P'},{tag='walk',mins=120,cost=480000,from=480,to=900,test=zCc(5899),
run=zCc(5900)})l7('steamer',{'09T','09T'},{tag='sea',y0=1850,mins=360,cost=3600,from=480,to=600,fx={mood=30,health=3,energy=20},meet=true,run=function()e_();return d(-606)end})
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
Sim.coldEnv[3340]=function()return E,a,d,lV end
Sim.coldEnv[3596]=function()return E,a,d end
Sim.coldEnv[3852]=function()return X,a,d,pb,xz,y end
Sim.coldEnv[4108]=function()return a,d,y end
Sim.coldEnv[5132]=function()return a,d,y end
Sim.coldEnv[5644]=function()return E,a,ag,d,y end
Sim.coldEnv[5900]=function()return E,K,X,a,ag,d,e_,pM,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X=a.L,a.K,a.W,a.Town,a.Hero,a.A
local _={}a.People=_
local tt={{'0AZ','0AZ'},{'0Aa','0Aa'},{'0Ab','0Ab'},{'0Ac','0Ac'},{'0Ad','0Ad'},{'0Ae','0Ae'},{'0Af','0Af'},{'0Ag','0Ag'},{'0Ah','0Ah'},{'0Ai','0Ai'},{'0Aj','0Aj'},{'0Ak','0Ak'}}
local tK={{'0Al','0Al'},{'0Am','0Am'},{'0An','0An'},{'0Ao','0Ao'},{'0Ap','0Ap'},{'0Aq','0Aq'},{'0Ar','0Ar'},{'0As','0As'},{'0At','0At'},{'0Au','0Au'},{'0Av','0Av'},{'0Aw','0Aw'}}local o6={{'0Ax','0Ax'},{'0Ay','0Ay'},{'0Az','0Az'},{'0A+','0A+'},{'0A-','0A-'},{'0B0','0B0'},
{'0B1','0B1'},{'0B2','0B2'},{'0B3','0B3'},{'0B4','0B4'},{'0B5','0B5'},{'0B6','0B6'},{'0B7','0B7'},{'0B8','0B8'},{'0B9','0B9'},{'0BA','0BA'}}_.join=zCc(5918);
_.first=zCc(5919);
_.last=zCc(5920);
function _.name(f)if f.name then return a.T(f.name)end return _.join(a.T((f.f and tK or tt)[f.n]),a.T(o6[f.s]))end
_.full=zCc(2312);
function _.pairs(f)if f.name then return f.name,{'',''}end return(f.f and tK or tt)[f.n],o6[f.s]end
function _.MAX()return 12 end
local pa={['Отец']='Отца',['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла'}local HY=zCc(5921);
_.cases=zCc(4881);
local jQ=zCc(3869);
_.settle=zCc(5922);
_.add=zCc(4106);
_.chance=zCc(4107);
_.about=zCc(5923);
_.family=zCc(3870);
local HI=zCc(5924);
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
local s1=zCc(4108);
aJ('talk',{'0BP','0BP'},{mins=45,fx={mood=4},
test=zCc(5927),run=zCc(5928)})
aJ('treat',{'0BS','0BS'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=zCc(5209),run=zCc(5929)})aJ('stay',{'0BU','0BU'},{
test=zCc(4101),run=zCc(4109)})aJ('tip',{'0BY','0BY'},{mins=20,test=zCc(5930),run=zCc(5931)})aJ('borrow',{'0Bc','0Bc'},{mins=20,test=zCc(5932),run=zCc(5933)})aJ('repay',{'0Bh','0Bh'},{mins=20,test=zCc(5934),run=zCc(5935)})
Sim.coldEnv[2317]=function()return _,a,jQ,o6,tK,tt end
Sim.coldEnv[3853]=function()return a,jQ,o6,y end
Sim.coldEnv[4109]=function()return E,_,a,ba,d,jQ,o6,s1,y end
Sim.coldEnv[4877]=function()return HY,a,pa end
Sim.coldEnv[5133]=function()return a,ba,d end
Sim.coldEnv[5901]=function()return E,HI,_,a,ba,d,jQ,s1,y end
end
do
local a=Sim
local d,X,E,y=a.L,a.A,a.Hero,a.Town
local al={}a.Day=al
local function gK(z,k,h)return(X.run(X.by[z],k,h))end
function al.one()local q,b=a.st,a.st.hero
local c=E.town()if b.job and b.job.town==c.id and not b.ill and a.weekday()<=6 then gK('shift')end
if b.dead then return end
if b.stock<3 then gK('buy_food',a.Plan and a.Plan.market(c))end
if b.food<40 and b.stock==0 then if not gK('meal')then gK('snack')end end
if b.clean<30 then gK('wash')end
if b.dead then return end
if a.Plan and not b.ill then a.Plan.evening(b,c)end
if b.dead then return end
if not gK('sleep_home')then
local bS=false
for B,f in ipairs(b.pp)do if not bS and gK('stay',nil,f)then bS=true end end
if not bS and not gK('sleep_inn')then gK('sleep_out')end
end
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local a7,M,N,Z=math.floor,math.min,math.max,a.clamp
local function aX(w)return math.floor(w+0.5)end
local d=a.L
local function fn(l,g,j)return a.hash(l,g)%j+1 end
local cY=12345 zZz.cY0=cY;
local aU={oy=0,pause=function()end}aU.rollHero=zCc(3609);
function aU.cut(h,m,r,b)aU.g:rect(aX(h),aX(m),aX(r),aX(b),{fill=true,color=0})end
local dP={}a.Face=dP
dP.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},
{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local gw,P=1,nil
local bv=true zZz.bv1=bv;
local lt,k6=math.sin,math.cos
local function bJ(f,cs)
local j,F=#f/2,{}local function V(k)if cs then k=N(1,M(j,k))else k=(k-1)%j+1 end;return f[k*2-1],f[k*2]end
local g=j>18 and 2 or j>12 and 3 or 4
for k=1,cs and j-1 or j do
local cg,ch=V(k-1);local bd,a_=V(k);local bo,bC=V(k+1);local b_,b5=V(k+2)for p=0,g-1 do
local c=p/g;local oS,Ch=c*c,c*c*c
F[#F+1]=0.5*(2*bd+(bo-cg)*c+(2*cg-5*bd+4*bo-b_)*oS+(3*bd-cg-3*bo+b_)*Ch)F[#F+1]=0.5*(2*a_+(bC-ch)*c+(2*ch-5*a_+4*bC-b5)*oS+(3*a_-ch-3*bC+b5)*Ch)end
end
if cs then F[#F+1],F[#F+2]=f[j*2-1],f[j*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cT(c)if#c>=4 then P[#P+1]=c end end
local function b0(p,e1)for g=0,e1 or 1 do
local c={}for k=1,M(#p,120),2 do c[k]=aX(p[k]*gw)+(g==1 and 1 or g==3 and-1 or 0);c[k+1]=aX(p[k+1]*gw)+(g==2 and 1 or 0)end
cT(c)end
end
local function eo(J,e1)for B,f in ipairs(J)do b0(f,e1)end end
local function bR(p,d2,hK,hA)local rl,gh=k6(hA or 0),lt(hA or 0)local f,a9,aA={},1e9,-1e9
for k=1,#p,2 do local h,m=p[k]*gw,p[k+1]*gw;f[k],f[k+1]=h*rl+m*gh,m*rl-h*gh;a9,aA=M(a9,f[k+1]),N(aA,f[k+1])end
local cs={}local function F(o)if#o.p>(zZz.bv1 and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cT(o.p)end end
local function ad(o,h,m)if hA then h,m=aX(h*rl-m*gh),aX(h*gh+m*rl)end;o.p[#o.p+1]=h;o.p[#o.p+1]=m end
for m=a7(a9),a7(aA),d2 do
local w,iC=m+0.5,{}for k=1,#f-3,2 do local e,v=f[k+1],f[k+3];if(e<=w)~=(v<=w)then iC[#iC+1]=f[k]+(w-e)/(v-e)*(f[k+2]-f[k])end end
table.sort(iC)local qu={}for k=1,#iC-1,2 do
local i,e=aX(iC[k]),aX(iC[k+1])-1
if hK then
local b={}for B,o in ipairs(hK)do for u=1,#o-3,2 do local A,j=o[u+1]*gw,o[u+3]*gw;if(A<=w)~=(j<=w)then b[#b+1]=aX((o[u]+(w/gw-o[u+1])/(o[u+3]-o[u+1])*(o[u+2]-o[u]))*gw)end end end
table.sort(b)for B,h in ipairs(b)do if h>i and h<e then qu[#qu+1]={i,h-1};i=h+1 end end
end
if e>=i then qu[#qu+1]={i,e}end
end
local bD={}for B,l in ipairs(qu)do
local o
for g,D in ipairs(cs)do if D.a<=l[2]and D.b>=l[1]then o=table.remove(cs,g);break end end
if o and#o.p>108 then local j=#o.p;local c={p={o.p[j-1],o.p[j]},a=o.a,b=o.b,x=o.x};F(o);o=c end
if not o then o={p={},x=l[1]};ad(o,l[1],m)else
local c=Z(o.x,N(o.a,l[1]),M(o.b,l[2]))if d2==1 then if c~=o.x then ad(o,c,m-1)end;ad(o,c,m);o.x=c end
end
local u,x=l[1],l[2];if(o.x-u)>(x-o.x)then u,x=x,u end
if d2>1 or u~=o.x then ad(o,u,m)end;ad(o,x,m)o.a,o.b,o.x=l[1],l[2],x;bD[#bD+1]=o
end
for B,D in ipairs(cs)do F(D)end
cs=bD
end
for B,D in ipairs(cs)do F(D)end
end
local function eh(p,hK)bR(p,1,hK)end
local function kl(p,hA,d2)if zZz.bv1 then bR(p,d2 or 3,nil,hA or 0.8)end end
local function fJ(p,aR)local a9,aA=1e9,-1e9
for k=2,#p,2 do a9,aA=M(a9,p[k]),N(aA,p[k])end
a9=N(a9,aR or a9)for m=a7(a9*gw),a7(aA*gw),3 do
local w,iC=(m+1.5)/gw,{}for k=1,#p-3,2 do local i,e,o,v=p[k],p[k+1],p[k+2],p[k+3];if(e<=w)~=(v<=w)then iC[#iC+1]=i+(w-e)/(v-e)*(o-i)end end
table.sort(iC)for k=1,#iC-1,2 do local i,e=aX(iC[k]*gw),aX(iC[k+1]*gw);if e>i then P[#P+1]={i,m,e-i,w=3}end end
end
end
local function dt(h,m,r,b)P[#P+1]={aX(h*gw),aX(m*gw),N(1,aX(r*gw)),w=N(1,aX(b*gw))}end
local function He(b)local F,j={},#b;for k=1,j,2 do F[#F+1]=50+b[k];F[#F+1]=b[k+1]end;for k=j-1,1,-2 do if b[k]>0 then F[#F+1]=50-b[k];F[#F+1]=b[k+1]end end;return F end
local cr=zCc(3649);
local function iN(h,m,n,j,oJ)local f={};j=j or 12;for g=0,j do local i=g/j*6.2832;f[#f+1]=h+k6(i)*n;f[#f+1]=m+lt(i)*(oJ or n)end;return f end
local function hM(h,m,n)eh(iN(h,m,n,8))end
local Eb=a.data(141,8,8,nil)local DV={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local xc=a.data(149,16,16,nil)function dP.parse(l)local c={}for j in tostring(l or''):gmatch('%d+')do c[#c+1]=tonumber(j)end
for g,f in ipairs(dP.PARTS)do c[g]=N(1,M(f[2],c[g]or 1))end
return c
end
local w5={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local tm={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}dP.random=zCc(3910);
local bj=zCc(5936);
local DZ={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local kc=zCc(3140);
local eA,gg={},{}function dP.draw(t,h,m,jM,ku,a6,dy)aU.g=t
aU.pause(3)a6=a6 or 30
local lQ=a6<15 and 10 or a6>=66 and 66 or a6>=60 and 60 or a6>=58 and 58 or a6>=52 and 52 or a6>=50 and 50 or a6>=40 and 40 or 30
local L=jM..':'..tostring(ku)..':'..lQ..':'..(dy or 0)
local J=eA[L]if not J then
gw,P,zZz.bv1=jM,{},jM>=0.7 and not dP.coarse
kc(dP.parse(ku),lQ,dy)aU.pause(3)J={}for g,f in ipairs(P)do
if g%60==0 then aU.pause(1)end
local e={f.w or 0}for k=1,#f do e[k+1]=Z(f[k]+40,0,255)end
J[g]=string.pack('>s2',string.char(table.unpack(e)))
end
P=nil
J=table.concat(J)eA[L]=J;gg[#gg+1]=L
if#gg>4 then eA[table.remove(gg,1)]=nil end
end
h,m=aX(h),aX(m)local V=1
while V<=#J do
local j=string.unpack('>I2',J,V)local fo=V+2
V=fo+j
local r=J:byte(fo)if r>0 then local i,e,o=J:byte(fo+1,fo+3);aU.cut(h+i-40,m+e-40,o-40,r)
else
local c,D={J:byte(fo+1,V-1)},m+aU.oy-40
for k=1,#c,2 do c[k],c[k+1]=c[k]+h-40,c[k+1]+D end
aU.g:polyline(c)end
end
end
function dP.forget()eA,gg={},{}end
dP.hash=bj
dP.dice=aU.rollHero
function dP.seed(j)zZz.cY0=j%2147483647+1 end
dP.hero=zCc(3141);
dP.who=zCc(4659);

Sim.coldEnv[3087]=function()return DV,DZ,Eb,He,M,a,b0,bJ,bR,cr,dP,dt,eh,eo,fJ,hM,iN,k6,kl,lt,xc,zZz end
Sim.coldEnv[3599]=function()return zZz end
Sim.coldEnv[3855]=function()return aU,fn,tm,w5 end
Sim.coldEnv[4623]=function()return dP end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local K,aY,ci,jm,qR=480,800,16,86,706
local mn=700
local rL={}local BZ=zCc(5937);
local function pH(j)j=BZ(j)local x=rL[j]if not x then
local ah=ctx and ctx.fonts
local W,w=pcall(function()return(a.timed('font',a.Fit.font,ah,j,a.how[3]))end)x=W and w or ah and ah.small
rL[j]=x
end
return x
end
s.font=pH
local tJ={[',']='，',['.']='。',[':']='：',[';']='；',['?']='？',['!']='！'}
local tC='([\227-\239][\128-\191][\128-\191])'local of
of=zCc(5938);
s.han=of
local ns=0 zZz.ns0=ns;
s.warm=zCc(5939);
local mv={14,16,17,18,20,22,24}
function s.fontAhead(cs)for B,j in ipairs(mv)do if not rL[BZ(j)]then if cs then pH(j)end return true end end
return false
end
local function dO(l,j)local x=pH(j);return x and x.measure and a.Fit.back(x:measure(of(l)))or#l*j//2 end
s.width=dO
local t zZz.t1=t;
local function av(h,m,l,j)zZz.t1:text(h,m,of(l),{font=pH(j)})end
s.text=av
local function cl(h,m,r,b)zZz.t1:rect(h,m,r,b,{fill=true})end
s.fill=cl
function s.round(h,m,r,b,n,qI)zZz.t1:rect(h,m,r+1,b+1,{radius=math.min(n or 8,b//2),line_width=qI or 1})
end
local function jv(h,m,r,b,n)n=n or 8
zZz.t1:polyline({h+n-2,m+b+1,h+r-n+2,m+b+1,h+r-n,m+b+2,h+n,m+b+2})end
function s.paper(h,m,r,b)zZz.t1:rect(h,m,r,b,{fill=true,color=0})end
local o3,nv={},0 zZz.nv2=nv;zZz.o33=o3;
local wc={} zZz.wc4=wc;local xq,xr='，。、：；？！）》」』”’…·—','（《「『“‘'
local A5=zCc(5940);
local V,jY={},{}local bR=zCc(5941);
function s.retongue()rL,zZz.wc4,zZz.o33,zZz.nv2={},{},{},0 end
local function iB(l,j,r)local L=j..':'..r..':'..l
local F=zZz.o33[L]if F then return F end
F={}if a.zh then bR(tostring(l),j,r,F)else for g0 in(l..'\n'):gmatch('(.-)\n')do
local aF=''
for eq in g0:gmatch('%S+')do
if dO(eq,j)>r then
if aF~=''then F[#F+1]=aF end
aF=''for eP in eq:gmatch('[\0-\127\194-\244][\128-\191]*')do
if aF~=''and dO(aF..eP,j)>r then F[#F+1]=aF;aF=eP else aF=aF..eP end
end
else
local gK=aF==''and eq or aF..' '..eq
if aF~=''and dO(gK,j)>r then F[#F+1]=aF;aF=eq else aF=gK end
end
end
F[#F+1]=aF
end end
if zZz.nv2>=96 then zZz.o33,zZz.nv2={},0 end
zZz.nv2=zZz.nv2+1
zZz.o33[L]=F
return F
end
s.wrap=iB
function s.clip(l,j,r)if dO(l,j)<=r then return l end
if a.zh then return(iB(l,j,r-dO('…',j))[1]or'')..'…'end
local dt=iB(l,j,r-dO('..',j))[1]or''while dt:find('[%s%p]$')and not dt:find('[%)%%]$')do dt=dt:sub(1,-2)end
return dt..(dt:find('%s')and'..'or'.')end
s.big=zCc(5942);
function s.pick(r,j,...)local c={...}for B,l in ipairs(c)do if dO(l,j)<=r then return l end end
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
function s.tabs(b3,cj,bK)return{'img',48,function(t,h,m,r)local el=(r-(#b3-1)*4)//#b3
for g,l in ipairs(b3)do s.btn(h+(g-1)*(el+4),m,el,40,l,function()s.page=1;bK(g)end,false,cj==g)end
end}end
local nj=0 zZz.nj5=nj;
s.sum=zCc(5943);
s.screens.sum=zCc(5405)
s.ask=zCc(4110);
function s.go(ab,cL)
local eF=s.stack[#s.stack]if eF then eF.page=s.page end
s.stack[#s.stack+1]={ab,cL};s.page=1;zZz.o33,zZz.nv2={},0;s.lean(ab)end
function s.link(ab)return function()s.go(ab)end
end
s.back=zCc(3625);
function s.home(ab,cL)s.stack={};s.go(ab or'town',cL)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function ef(h,m,r,b,aZ)s.hits[#s.hits+1]={h,m,r,b,aZ}end
s.hit=ef
local gI=zCc(5944);
s.step=zCc(5945);
local function e9(e)local Q=e[1]if Q=='h'then e.lines=iB(e[2],26,K-2*ci);return#e.lines*32+8
elseif Q=='t'then e.lines=iB(e[2],20,K-2*ci);return#e.lines*26+6
elseif Q=='note'then e.lines=iB(e[2],20,K-2*ci-20);return#e.lines*26+22
elseif Q=='s'then e.lines=iB(e[2],16,K-2*ci);return#e.lines*gI()+4
elseif Q=='r'then
e.up=dO(e[2],20)>162
e.lines=iB(tostring(e[3]or''),20,K-2*ci-170)return#e.lines*26+2+(e.up and 26 or 0)
elseif Q=='bar'then e.up=dO(e[2],20)>162;return e.up and 56 or 28
elseif Q=='slide'then return 80
elseif Q=='gap'then return e[2]or 10
elseif Q=='b'then
local ev=e[4]and dO(e[4],16)+14 or 0
e.lines=iB(e[2],20,K-2*ci-24-ev)e.why=e[5]and iB(e[5],16,K-2*ci-24)or nil
return#e.lines*26+16+(e.why and#e.why*gI()or 0)+8
elseif Q=='g'then return((#e-1)+1)//2*52
elseif Q=='img'then return e[2]end
return 0
end
local function FH(e,m)local Q=e[1]if Q=='h'then
for k,aF in ipairs(e.lines)do av(ci,m+(k-1)*32,aF,26)end
elseif Q=='t'then
for k,aF in ipairs(e.lines)do av(ci,m+(k-1)*26,aF,20)end
elseif Q=='note'then
local b=#e.lines*26+12
s.round(ci,m,K-2*ci,b,6);cl(ci+5,m+6,3,b-12)for k,aF in ipairs(e.lines)do av(ci+16,m+6+(k-1)*26,aF,20)end
elseif Q=='s'then
for k,aF in ipairs(e.lines)do av(ci,m+(k-1)*gI(),aF,16)end
elseif Q=='r'then
av(ci,m,e[2],20)if e.up then m=m+26 end
for k,aF in ipairs(e.lines)do av(ci+170,m+(k-1)*26,aF,20)end
elseif Q=='bar'then
local w=a.clamp(e[3],0,100)av(ci,m,e[2],20)
if e.up then m=m+28 end
s.round(ci+170,m+5,222,16,5)if w>0 then cl(ci+173,m+8,math.max(2,w*216//100),10)end
av(ci+402,m,tostring(e[4]or e[3]),20)elseif Q=='slide'then
local jd=tostring(e[6]or e[3])av(ci,m,e[2],20)s.bold(K-ci-dO(jd,20),m-1,jd,20)
s.scale(ci+12,m+30,K-2*ci-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif Q=='b'then
local b=#e.lines*26+16
local dF=e[5]~=nil
if dF then zZz.t1:line(ci+8,m+b-1,K-ci-8,m+b-1)else s.round(ci,m,K-2*ci,b);jv(ci,m,K-2*ci,b)end
for k,aF in ipairs(e.lines)do av(ci+12,m+8+(k-1)*26,aF,20)end
if e[4]then av(K-ci-10-dO(e[4],16),m+11,e[4],16)end
if e.why then for k,aF in ipairs(e.why)do av(ci+12,m+b+2+(k-1)*gI(),aF,16)end end
if not dF and e[3]then ef(ci,m,K-2*ci,b,e[3])end
elseif Q=='g'then
local br=(K-2*ci-12)//2
for j=2,#e do
local h,bu=ci+(j%2)*(br+12),m+(j-2)//2*52
s.round(h,bu,br,44);jv(h,bu,br,44)if e[j][3]then s.round(h+3,bu+3,br-6,38,6);cl(h+10,bu+18,8,8)end
local l=e[j][1]local d8=dO(l,20)>br-16 and 16 or 20
local h6=d8==16 and dO(l,16)>br-16 and iB(l,16,br-16)if h6 and#h6==2 then
av(h+(br-dO(h6[1],16))//2,bu+2,h6[1],16);av(h+(br-dO(h6[2],16))//2,bu+22,h6[2],16)
else
if h6 then l=s.clip(l,16,br-16)end
av(h+(br-dO(l,d8))//2,bu+(d8==20 and 10 or 13),l,d8)end
ef(h,bu,br,44,e[j][2])end
elseif Q=='img'then e[3](zZz.t1,ci,m,K-2*ci,e[2])end
end
local function kb(h,m,l,j)av(h,m,l,j);av(h+1,m,l,j)end
s.bold=kb
s.scale=zCc(5679);
local function cu(h,r,m,l,j,hm)local sW=h+(r-dO(l,j))//2;if hm then kb(sW,m,l,j)else av(sW,m,l,j)end end
s.mid=cu
function s.btn(h,m,r,b,aW,aZ,hm,bn)s.round(h,m,r,b,8,hm and 2 or 1)if bn then cl(h+8,m+b-5,r-16,3)elseif not hm then jv(h,m,r,b)end
local d8=dO(aW,20)>r-12 and 16 or 20
if d8==16 and dO(aW,16)>r-6 then
local h6=b>=40 and(a.zh or aW:find(' ',1,true))and iB(aW,16,r-8)
if h6 and#h6==2 and dO(h6[1],16)<=r-6 and dO(h6[2],16)<=r-6 then
cu(h,r,m+b//2-20,h6[1],16,hm or bn);aW,m=h6[2],m+9
else aW=s.clip(aW,16,r-6)end
end
cu(h,r,m+(b-d8)//2-3,aW,d8,hm or bn)if aZ then ef(h,m,r,b,aZ)end
end
s.foot=jv
local function vL(h,m,b)local f,cr={},false
for g=0,b do
local r=(b//2-math.abs(g-b//2))*3//2
local i,e=h,h+r
if cr then i,e=e,i end;cr=not cr
f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g
end
zZz.t1:polyline(f)end
local function ro(h,m,bp)local v=bp and-1 or 1
for p=0,1 do zZz.t1:polyline({h-v*4+p,m-8,h+v*4+p,m,h-v*4+p,m+8})end
end
s.chevron=ro
local nO={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}s.bare={start=true,new=true,gen=true,dead=true}
s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bB()local q=a.st
local b=q and q.hero
local ai=s.stack[#s.stack]if s.plain[ai[1]]then return end
if not b or s.bare[ai[1]]then
kb(ci,8,'Life17',20)zZz.t1:line(0,38,K,38)if#s.stack>1 then
s.btn(ci,738,140,48,d(-772),function()s.back()end)end
return
end
kb(8,7,a.clock(),20)kb(78,7,a.money(b.cash),20)local h=K-8
local lm,d2=78+dO(a.money(b.cash),20)+8,12
local b3={d(-773),d(-774),d(-775),d(-776)}
local function eK()local j,w=3*d2,{b.mood,b.food,b.energy,b.health};for k,l in ipairs(b3)do j=j+dO(l..' '..w[k],17)end return j end
if eK()>h-lm then
d2=7
if eK()>h-lm then b3=a.zh and{'心','饱','力','健'}or a.lang=='vi'and{'Tm','No','Sc','SK'}or{d(-777),d(-778),d(-779),d(-776)}end
end
local a0=h
for B,w in ipairs{{b3[1],b.mood,25},{b3[2],b.food,25},{b3[3],b.energy,25},{b3[4],b.health,35}}do
local l=w[1]..' '..w[2]local ga=w[2]<w[3]local r=dO(l,17)h=h-r
if ga then kb(h,9,l,17);zZz.t1:rect(h-4,5,r+8,26)else av(h,9,l,17)end
h=h-d2
end
if s.screens.body and ai[1]~='body'then ef(h,0,a0-h,34,s.link('body'))end
zZz.t1:line(0,34,K,34);zZz.t1:line(0,35,K,35)local pu=#s.stack>1
if pu then
ro(22,57,true)ef(0,36,60,44,function()s.back()end)else
for g=0,2 do cl(14,47+g*9,32,4)end
ef(0,36,60,44,s.link('menu'))
end
cl(60,36,2,44)kb(70,39,a.weekdayName(),17)av(70,58,a.dmy(q.day),16)cl(198,36,2,44)local T=b.job
local le=a.Hero.post(b)or d(-780)le=a.cap(le)local Ah=a.Town.name(a.Hero.town())local vp,m0=dO(le,17)>138 and 15 or 17,dO(Ah,16)>138 and 14 or 16
if dO(le,vp)>138 then
le=iB(le,vp,138)[1]while not a.zh and a.lang~='vi'do
local i,e=le:match('^(.+)%s(%S+)$')if e and utf8.len(e)<=2 then le=i else break end
end
end
kb(208,39,le,vp);av(208,58,s.clip(Ah,m0,138),m0)ef(200,36,150,44,function()s.home('deals');s.go('work')end)
for k=1,2 do
local bd=352+(k-1)*64
cl(bd,36,2,44)for g=1,k do vL(bd+33-k*7+(g-1)*13,41,14)end
cu(bd,64,59,s.pick(58,16,k==1 and d(-781)or d(-782),k==1 and d(-783)or d(-784)),16,true)ef(bd,36,64,44,function()a.Day.live(k==1 and 1 or 7)end)
end
zZz.t1:line(0,80,K,80);zZz.t1:line(0,81,K,81)zZz.t1:line(0,qR-1,K,qR-1)local mh=s.stack[1][1]for k,cm in ipairs(nO)do
local bd=(k-1)*96
local bn=mh==cm[1]if bn then cl(bd+8,qR,80,6)end
cu(bd,96,774,s.clip(a.T(cm[2]),16,94),16,bn)ef(bd,qR,96,94,function()s.home(cm[1])end)
end
if s.pages>1 then
local m,el=656,150
s.round(ci,m,el,42);ro(ci+22,m+21,true);cu(ci+20,el-20,m+10,d(-785),20)ef(ci,m,el,42,function()s.page=(s.page-2)%s.pages+1 end)cu(0,K,m+10,s.page..' / '..s.pages,20)s.round(K-ci-el,m,el,42);jv(K-ci-el,m,el,42);ro(K-ci-22,m+21);cu(K-ci-el,el-20,m+10,d(-786),20)
ef(K-ci-el,m,el,42,function()s.page=s.page%s.pages+1 end)end
end
local function Ca(k_,jv)local hW,a8,dh={{}},1,0
for j,e in ipairs(k_)do
e.tall=e.tall or e9(e)local eW=k_[j+1]local bZ=e.tall+((e[1]=='h'or e[1]=='s'and eW and eW[1]=='b')and eW and(eW.tall or e9(eW))or 0)
if e.keep then
for C=j+1,j+e.keep do
local aL=k_[C]aL.tall=aL.tall or e9(aL)bZ=bZ+aL.tall
end
end
if dh>0 and dh+bZ>jv-jm then a8=a8+1;hW[a8]={};dh=0 end
if not(e[1]=='gap'and dh==0)then
hW[a8][#hW[a8]+1]=e
dh=dh+e.tall
end
end
return hW
end
function s.draw(pn)zZz.t1=pn
s.hits={}zZz.t1:clear(0)local ai=s.stack[#s.stack]if not ai then return end
if a.st and a.st.hero and not s.bare[ai[1]]and not s.plain[ai[1]]then
for k,cm in ipairs(nO)do a.Map.pic(zZz.t1,cm[1],(k-1)*96+48,743)end
end
if s.busy then bB();cu(0,K,380,s.busy,22,true);s.hits={};return end
local k_=s.screens[ai[1]](ai[2])or{}local bw=a.saveError and d(-787)or a.said
if bw and(ai[1]=='start'or ai[1]=='hero'or not(k_[1]and k_[1][1]=='img'))then table.insert(k_,2,{'note',bw})end
local mD=not(a.st and a.st.hero)or s.bare[ai[1]]local hW=Ca(k_,mD and 730+jm-46 or 700)if#hW>1 and not mD then hW=Ca(k_,650)end
s.pages=#hW
if s.page>s.pages then s.page=s.pages end
if mD and s.pages>1 then
local eE=s.page<s.pages and d(-786)or d(-788)
s.btn(K-ci-140,738,140,48,eE,function()s.page=s.page%s.pages+1 end,true)end
bB()local EV=s.hits
s.hits={}local m=mD and 46 or jm
for B,e in ipairs(hW[s.page])do FH(e,m);m=m+e.tall end
for B,b in ipairs(EV)do s.hits[#s.hits+1]=b end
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
function s.swipe(ay,w)local bm=math.abs(ay)+math.abs(w)local ai=s.stack[#s.stack]if bm>30 and ai and ai[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(ay,w);return true end
if bm>90 and s.pages>1 then
local v=(math.abs(ay)>math.abs(w)and ay or w)<0 and 1 or-1
s.page=a.clamp(s.page+v,1,s.pages)return true
end
return false
end
s.key=zCc(5946);

Sim.coldEnv[3600]=function()return a,d,s,zZz end
Sim.coldEnv[4112]=function()return s end
Sim.coldEnv[5392]=function()return a,d,s,zZz end
Sim.coldEnv[5648]=function()return a,av,cl,dO,ef,s,zZz end
Sim.coldEnv[5904]=function()return A5,V,a,dO,gI,jY,of,pH,s,tC,tJ,xq,xr,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d=a.U,a.L
local dH={lines={},peak=0,at=''}a.Log=dH
local lF,to,DQ='simlog.txt',60,40
local eF,hw,wD,Cc=nil,0,false,false
local function ai()local c=s.stack[#s.stack];return c and c[1]or'-'end
local function aa()return a.st and a.st.day or 0 end
local function aF(av)local J=dH.lines
J[#J+1]='d'..aa()..' '..ai()..' '..a.memKB()..'KB '..av
if#J>to then table.remove(J,1)end
end
local d0,vP,D2={},nil,14
local pz
function dH.clock()local W,c=pcall(function()return ctx.clock:millis()end)
return W and math.tointeger(c)or nil
end
function dH.took(ab,ew)local c=ew and dH.clock()if not c then return end
local p4,fw,r=(c-ew)&0x7FFFFFFF,a.memKB(),d0[ab]if not r then r={name=ab,n=0,sum=0,max=0,cmd=0,kb=0};d0[ab]=r end
r.n,r.sum=r.n+1,r.sum+p4
if p4>r.max then
r.max=p4
local l={}for B,g in ipairs{'code','text','font','gc'}do if(a.spent[g]or 0)>9 then l[#l+1]=g..' '..a.spent[g]end end
r.part=#l>0 and' ('..table.concat(l,' ')..')'or''end
a.spent={}if fw>r.kb then r.kb=fw end
return r
end
function dH.counted()
if not pz then return end
local W,f=pcall(function()return ctx.perf:info()end)if W and type(f)=='table'and(f.cmd_count or 0)>pz.cmd then pz.cmd=f.cmd_count end
pz=nil
end
function dH.frame(ab,ew)pz=dH.took('draw '..ab,ew)end
local function IU()
local J,F={},{}for B,r in pairs(d0)do J[#J+1]=r end
table.sort(J,function(i,e)if i.max~=e.max then return i.max>e.max end return i.name<e.name end)for k=1,math.min(#J,D2)do
local r=J[k]F[k]=r.name..': x'..r.n..' avg '..r.sum//r.n..' max '..r.max..'ms'..(r.part or'')..' '..(r.cmd>0 and r.cmd..'cmd 'or'')..r.kb..'KB'
end
return table.concat(F,'\n')end
local function EO()local W,w=pcall(function()return ctx.api.major..'.'..ctx.api.minor end);return W and w or'?'end
local function F5()local W,l=pcall(function()local x=s.font(16)return'screen '..a.Fit.name()..' font '..tostring(x.name)..' '..tostring(x.px)..'/'..tostring(x.line_height)..' '..s.width('Проба',16)..' '..s.width('Проба',20)..' '..s.width('Проба',24)
end)return W and l or'font ?'end
function dH.text()local b=a.st and a.st.hero
local dv='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' heap '..a.POOL..'KB mem '..a.memKB()..'KB peak '..dH.peak..'KB ('..dH.at..') api '..EO()..' code reads '..a.coldReads
..(b and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#b.pp)or'')dv=dv..' first '..a.coldFirst()..'; '..F5()return dv..'\n== slowest\n'..IU()..'\n== this session\n'..table.concat(dH.lines,'\n')..(eF and('\n== the session before\n'..eF..(vP and'\n== slowest before\n'..vP or''))or'')..'\n'
end
function dH.keep()if not(Cc and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(lF,dH.text())end)end
local z4,lq=nil,0 zZz.lq0=lq;zZz.z41=z4;
dH.err=zCc(3348);
function dH.note(av)aF(av)end
local f7
local function Ge(u)f7=debug and debug.traceback and debug.traceback(tostring(u),2)or nil;return u end
function dH.call(b8,aZ,...)f7=nil
local ew,V=dH.clock(),b8=='input'and'tap '..ai()or b8
local W,u
if xpcall then W,u=xpcall(aZ,Ge,...)else W,u=pcall(aZ,...)end
if b8~='draw'and b8~='prepare'then dH.took(V,ew)end
if not W then dH.err(b8,u,f7)end
return W,u
end
local ge=s.lean
function s.lean(ab)ge(ab)local fw=a.memKB()if fw>dH.peak then dH.peak,dH.at=fw,ab end
aF('> '..ab)hw=hw+1
if fw>=s.TIGHT and not wD then wD=true;aF('MEMORY near the end');dH.keep()
elseif fw<s.TIGHT-200 then wD=false end
if hw%12==0 then dH.keep()end
end
function dH.start()local W,l=pcall(function()return ctx.storage:read(lF)end)if W and type(l)=='string'then
local bD=l:match('== this session\n(.-)\n== the session before')or l:match('== this session\n(.*)$')or''
vP=l:match('\n== slowest\n(.-)\n== this session')local P={}for J in bD:gmatch('[^\n]+')do P[#P+1]=J end
while#P>DQ do table.remove(P,1)end
local dc=P[#P]or''local dv=l:match('^[^\n]*')or''dH.ahead={}if dv:find('LifeSim '..a.ver..' ',1,true)then for j in(dv:match(' first ([%d ]*);')or''):gmatch('%d+')do dH.ahead[#dH.ahead+1]=math.tointeger(tonumber(j))end end
eF=dv..'\n'..table.concat(P,'\n')..(dc:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
Cc=true
aF('START '..a.ver)dH.keep()end
function dH.leave()aF('LEAVE');dH.keep()end
a.on('begin',function()aF('NEW LIFE year '..a.year())end)a.on('load',function()aF('LOADED')end)s.screens.log=zCc(4394)

Sim.coldEnv[3345]=function()return aF,dH,zZz end
Sim.coldEnv[4369]=function()return d,dH end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local aU={}local a7,M,N=math.floor,math.min,math.max
local function aX(w)return a7(w+0.5)end
local ar={out={},lod=0}function aU.pause()if ar.co and coroutine.running()==ar.co then coroutine.yield()end end
a.Iso=ar
local dY,t3=pcall(string.packsize,'j')
local hH,ha=16,30
if dY and t3==8 then hH,ha=8,60 end
local hI={} zZz.hI0=hI;local gX,lK,gN,lL,kV={},0,0,479,799 zZz.gX1=gX;zZz.lK2=lK;zZz.gN3=gN;zZz.lL4=lL;zZz.kV5=kV;
local eT,jy,dd,dz=40,25,240,190 zZz.eT6=eT;zZz.dz7=dz;zZz.dd8=dd;zZz.jy9=jy;
local ym,k0=0,0
local nD=(1<<ha)-1
local kz,uH zZz.uH10=uH;zZz.kz11=kz;
ar.begin=zCc(4120);
ar.canvas=zCc(2817);
function ar.at(ay,w)ym,k0=ay,w end
local function _(ay,w,H)ay,w=ay+ym,w+k0;return zZz.dd8+(ay-w)*zZz.eT6,zZz.dz7+(ay+w)*zZz.jy9-(H or 0)end
ar.P=_
ar.record=zCc(2818);
local EC=zCc(2819);
local DT={fill=true,color=0}ar.play=zCc(2820);
local eL=0
local X,aC={},{} zZz.X12=X;zZz.aC13=aC;local aL=zCc(4121);
local function dT(f)if zZz.kz11 then zZz.kz11[#zZz.kz11+1]=f;zZz.uH10[#zZz.kz11]=true;return end
local j=#f
local e5,fk=1e9,-1e9
for g=2,j,2 do local m=f[g];if m<e5 then e5=m end;if m>fk then fk=m end end
local a9,aA=N(zZz.gN3,a7(e5+0.5)),M(zZz.kV5,a7(fk+0.5))if a9>aA then return end
eL=eL+(aA-a9)*3
for m=a9,aA do zZz.X12[m],zZz.aC13[m]=1e9,-1e9 end
local bF,bh=f[j-1],f[j]for g=1,j,2 do
local i7,hZ=f[g],f[g+1]local er,eZ,fB,fK=bF,bh,i7,hZ
if eZ>fK then er,eZ,fB,fK=fB,fK,er,eZ end
local aR,aq=-(-eZ//1)|0,fK//1|0
if aR<a9 then aR=a9 end;if aq>aA then aq=aA end
if eZ==fK then
if aR==aq then
if fB<er then er,fB=fB,er end
if er<zZz.X12[aR]then zZz.X12[aR]=er end;if fB>zZz.aC13[aR]then zZz.aC13[aR]=fB end
end
elseif aR<=aq then
local v=(fB-er)/(fK-eZ)local h=er+(aR-eZ)*v
for m=aR,aq do
if h<zZz.X12[m]then zZz.X12[m]=h end;if h>zZz.aC13[m]then zZz.aC13[m]=h end
h=h+v
end
end
bF,bh=i7,hZ
end
if a9<e5 then zZz.X12[a9],zZz.aC13[a9]=aL(f,j,e5)end
if aA>fk then zZz.X12[aA],zZz.aC13[aA]=aL(f,j,fk)end
local V=(a9-zZz.gN3)*hH
for m=a9,aA do
local i,e=(zZz.X12[m]+0.5)//1|0,(zZz.aC13[m]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local o_,s3=V+i//ha,V+e//ha
local A,u=nD<<(i%ha)&nD,nD>>(ha-1-e%ha)if o_==s3 then zZz.gX1[o_]=zZz.gX1[o_]|(A&u)else
zZz.gX1[o_]=zZz.gX1[o_]|A
for r=o_+1,s3-1 do zZz.gX1[r]=nD end
zZz.gX1[s3]=zZz.gX1[s3]|u
end
end
V=V+hH
end
end
ar.mark=dT
local cj zZz.cj14=cj;
local function ik()local F=ar.out
local j=#F
if j>0 and type(F[j])=='table'then F[j]=ar.pack(F[j])end
F[j+1]=zZz.cj14
end
local function ad(h,m)local j=#zZz.cj14
if j>=112 then local aR=zZz.cj14;zZz.cj14={aR[j-1],aR[j]};j=2;ik()end
zZz.cj14[j+1]=h;zZz.cj14[j+2]=m
end
local eo=0
local function fo(h,m)zZz.cj14={h,m};ik();eo=eo+1;if eo>=150 then eo=0;aU.pause(1)end end
local function c1(h,m)local j=#zZz.cj14;if zZz.cj14[j-1]~=h or zZz.cj14[j]~=m then ad(h,m)end end
local function af(f)if zZz.kz11 then zZz.kz11[#zZz.kz11+1]=f;return end
if eL>2500 then eL=0;aU.pause(8)end
local gX,hI,lK,gN,lL,kV=zZz.gX1,zZz.hI0,zZz.lK2,zZz.gN3,zZz.lL4,zZz.kV5
local bn=false
local fB,fK=(f[1]+0.5)//1|0,(f[2]+0.5)//1|0
for g=3,#f-1,2 do
local er,eZ=fB,fK
fB,fK=(f[g]+0.5)//1|0,(f[g+1]+0.5)//1|0
local b_,b5=fB-er,fK-eZ
local j,A=b_<0 and-b_ or b_,b5<0 and-b5 or b5
if A>j then j=A end
eL=eL+j+2
local sr=g==3 and 0 or 1
if eZ<gN and fK<gN or eZ>kV and fK>kV or er<lK and fB<lK or er>lL and fB>lL then
bn=false
elseif er<lK or fB<lK or er>lL or fB>lL or eZ<gN or fK<gN or eZ>kV or fK>kV then
local dG,dM=j>0 and b_/j or 0,j>0 and b5/j or 0
local go,e6=er,eZ
for p=sr,j do
local h,m=(er+dG*p+0.5)//1|0,(eZ+dM*p+0.5)//1|0
local r,ez=0,0
local cY=h>=lK and h<=lL and m>=gN and m<=kV
if cY then r=(m-gN)*hH+h//ha;ez=1<<(h%ha);cY=gX[r]&ez==0 end
if cY then
if not bn then fo(h,m);bn=true end
hI[r]=hI[r]|ez
elseif bn then c1(go,e6);bn=false end
go,e6=h,m
end
elseif b_==0 then
local bN=b5<0 and-1 or 1
local ez,uu=1<<(er%ha),bN*hH
local r=(eZ+bN*sr-gN)*hH+er//ha
for p=sr,j do
if gX[r]&ez==0 then
if not bn then fo(er,eZ+bN*p);bn=true end
hI[r]=hI[r]|ez
elseif bn then c1(er,eZ+bN*(p-1));bn=false end
r=r+uu
end
else
local dG,dM=b_/j,b5/j
local as,iS=er+0.5,eZ-gN+0.5
for p=sr,j do
local h,m=(as+dG*p)//1|0,(iS+dM*p)//1|0
local r,ez=m*hH+h//ha,1<<(h%ha)if gX[r]&ez==0 then
if not bn then fo(h,m+gN);bn=true end
hI[r]=hI[r]|ez
elseif bn then c1((as+dG*(p-1))//1|0,((iS+dM*(p-1))//1|0)+gN);bn=false end
end
end
if bn then c1(fB,fK)end
end
end
ar.path=af
local function aF(c)local f={}for g=1,#c,3 do f[#f+1],f[#f+2]=_(c[g],c[g+1],c[g+2])end
af(f)end
ar.line=aF
local function fV(c)local f={}for g=1,#c,3 do f[#f+1],f[#f+2]=_(c[g],c[g+1],c[g+2])end
dT(f)end
ar.cover=fV
local function kl(cg,ch,bd,a_,bo,bC,b_,b5,bN)if ar.lod>0 then bN=bN+ar.lod end
local dp=N(math.abs(bd-cg),math.abs(a_-ch),math.abs(bo-b_))
local j=a7(dp/bN)if j<1 then return end
local f,cr={},false
for g=1,j do
local c=g/(j+1)local a0,aA,dq,dr=cg+(bd-cg)*c,ch+(a_-ch)*c,b_+(bo-b_)*c,b5+(bC-b5)*c
if cr then a0,aA,dq,dr=dq,dr,a0,aA end
cr=not cr
f[#f+1]=a0;f[#f+1]=aA;f[#f+1]=dq;f[#f+1]=dr
end
af(f)end
ar.hatch=kl
local function nb(i,e,o,v,bN)local cg,ch=_(i[1],i[2],i[3]);local bd,a_=_(e[1],e[2],e[3]);local bo,bC=_(o[1],o[2],o[3]);local b_,b5=_(v[1],v[2],v[3])kl(cg,ch,bd,a_,bo,bC,b_,b5,bN)end
local JS=zCc(2821);
local di=zCc(2822);
ar.walls=di
local ju=zCc(2823);
ar.flat=ju
local iT=zCc(2824);
ar.gable=iT
local gT=zCc(2825);
ar.hip=gT
local Iq=zCc(2826);
ar.round=Iq
local ry=zCc(3075);
ar.disc=ry
local function by(ay,w,l,oa)local h,m=_(ay,w,0)if oa then
local f,r={},l*0.36
for p=0,3 do
local bu=m-l+l*0.27*p
local i=r*(0.25+p*0.25)f[#f+1]=h+i*0.45;f[#f+1]=bu;f[#f+1]=h-i;f[#f+1]=bu+l*0.2;f[#f+1]=h+i;f[#f+1]=bu+l*0.2
f[#f+1]=h+1;f[#f+1]=bu+l*0.05;f[#f+1]=h+i*0.8;f[#f+1]=bu+l*0.13
end
f[#f+1]=h;f[#f+1]=m-2;f[#f+1]=h;f[#f+1]=m
af(f);dT({h,m-l,h-r,m-2,h+r,m-2})
else
local n=l*0.36
local bC=m-l*0.62
local f,A={h,m,h,bC+n},{}for p=0,9 do
local i=math.pi/2+p*math.pi*2/9
local C=n*(0.92+(p*7+a7(h))%3*0.1)f[#f+1]=h+C*math.cos(i);f[#f+1]=bC+C*math.sin(i);A[#A+1]=f[#f-1];A[#A+1]=f[#f]end
local p=1
while p<n*1.5 do
local bu=bC+n*0.75-p
local gd=N(0,n*n-(bu-bC)*(bu-bC))^0.5
local i,e=h+gd*0.1,h+gd*0.9
if a7(p/2)%2==1 then i,e=e,i end
f[#f+1]=i;f[#f+1]=bu;f[#f+1]=e;f[#f+1]=bu
p=p+2+ar.lod
end
af(f);dT(A);dT({h-1,m,h+1,m,h+1,bC,h-1,bC})end
end
ar.tree=by
ar.flag=zCc(2827);
ar.cross=zCc(2828);
ar.redcross=zCc(2829);
ar.smoke=zCc(3076);
ar.car=zCc(2830);
local J_,IW,wx=string.byte,string.pack,table.unpack
local nC,cC={},{}function ar.pack(f)local j=#f
local x=nC[j]if not x then x='>'..string.rep('I2',j);nC[j]=x end
for g=1,j do
local w=math.floor(f[g]+0.5)+1024
cC[g]=w<0 and 0 or w>65535 and 65535 or w
end
return IW(x,wx(cC,1,j))end
local I8,Jo=string.unpack,table.pack
function ar.unpack(l)local j=#l//2
local x=nC[j]if not x then x='>'..string.rep('I2',j);nC[j]=x end
local f=Jo(I8(x,l))f[j+1],f.n=nil,nil
for C=1,j do f[C]=f[C]-1024 end
return f,j
end
function ar.show(t,F)for g=1,#F do
local f,j=F[g],nil
if type(f)=='string'then f,j=ar.unpack(f)else j=#f end
if j>=4 then t:polyline(f)elseif j==2 then t:line(f[1],f[2],f[1],f[2])end
end
end
ar.tidy=zCc(4122);

Sim.coldEnv[2834]=function()return DT,EC,JS,M,N,_,a7,aF,aX,af,ar,dT,fV,kl,nb,zZz end
Sim.coldEnv[3090]=function()return _,af,dT,zZz end
Sim.coldEnv[4114]=function()return N,aU,ar,hH,ha,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local ar,ag,y,bA,bj=a.Iso,a.K,a.Town,a.W,a.hash
local a7,M,N=math.floor,math.min,math.max
local function aX(w)return a7(w+0.5)end
local Z=a.clamp
local di,ju,iT,gT,fs,by,aF,fV,_=ar.walls,ar.flat,ar.gable,ar.hip,ar.round,ar.tree,ar.line,ar.cover,ar.P
local dm=6
local hE,jh,qO,jm,mn,qP=40,30,240,130,526,165
local cw={cache=nil}a.TownArt=cw
local eQ=zCc(2831);
local e8=zCc(2832);
local Fp=zCc(3077);
local qy=zCc(3078);
local mN=zCc(3079);
local nV=zCc(3080);
local nc=zCc(3081);
local nr=zCc(3082);
local tU=zCc(2833);
local px=zCc(2834);
local fE=zCc(2835);
local aM={}aM[1]=zCc(2836)
aM[2]=zCc(3083)
aM[3]=zCc(3084)
aM[22]=zCc(3085)
aM[23]=zCc(5947)
aM[4]=zCc(2837)
aM[5]=zCc(3086)
aM[6]=zCc(3087)
aM[7]=zCc(5948)
aM[8]=zCc(5949)
aM[9]=zCc(5950)
aM[10]=zCc(3088)
aM[20]=zCc(3089)
aM[11]=zCc(3090)
aM[12]=zCc(3091)
aM[13]=zCc(3092)
aM[14]=zCc(5951)
aM[15]=zCc(5952)
aM[16]=zCc(5953)
aM[17]=zCc(5954)
aM[18]=zCc(5955)
aM[19]=zCc(3093)
aM[21]=zCc(2838)
aM.hall=zCc(3094)
aM.flat=zCc(5956)
aM.bc=zCc(5957)
aM.sq=zCc(5958)
aM.bank=zCc(3095)
aM.club=zCc(3096)
aM.church=zCc(2839)
aM.park=zCc(3097)
local lC=zCc(2840);
local ft=zCc(5959);
local oI=zCc(2841);
local CX=zCc(2842);
local jg=zCc(5960);
local gM=zCc(3098);
local JV=zCc(3099);
local zL=zCc(5961);
local ct={hut=zCc(3100),house=zCc(3101),rows=zCc(2843),tenement=zCc(2844),block=zCc(5962),farm=zCc(3102),
fishery=zCc(5963),sawmill=zCc(3103),mine=zCc(5964),workshop=JV,factory=function(l,m,o,cF)return aM[13](l,m,o,cF)end,plant=function(l,m,o,cF)return aM[15](l,m,o,cF)end,market=function()return aM[21]()end,shop=function(l)return aM[19](l)end,store=function(l,m)return aM[20](l,m)end,
tavern=zCc(2845),cafe=zCc(3104),
restaurant=function(l)return aM.club(l)end,inn=zCc(3105),bank=function()return aM.bank()end,
bath=zCc(3106),church=function(l)return aM.church(l)end,club=zCc(3107),
cinema=function(l)return aM.club(l)end,theatre=function()return aM[12]()end,library=zCc(3108),stadium=zCc(3109),park=function(l)return aM.park(l)end,school=function(l)return aM[1](l)end,college=zCc(3110),
university=function()return aM[2]()end,clinic=function()return aM[22]()end,hospital=function()return aM[3]()end,pharmacy=zCc(2846),
townhall=function(l)return aM.hall(l)end,post=function()return aM[10]()end,police=function()return aM[4]()end,fire=function()return aM[11]()end,court=zCc(3111),paper=zCc(3112),
station=function()return aM[6]()end,depot=function()return aM[5]()end,port=zCc(5965),}local FR=zCc(2847);
local FK=zCc(2848);
local function HL(c,v,k,C,o2,s6)local l=bj(a.st.seed,c.id*53+v*400+(k+9)*20+C+9,843)%1000
if o2 and C-k>=7 then return jg(l)end
if s6 and l%4==0 and ar.lod==0 then return lC(l,true)end
if l%3==0 then CX(l)end
end
local qU=mn-jm
local mm,tl=-8,18
local kc=zCc(2849);
local Ek=6
local function it(c,v)local O=0
for j=(v-1)*36+1,v*36 do local f=c.plots[j];O=(O*31+(f&255)+(f~=0 and f>>18&15==0 and 7 or 0))%1000003 end
return c.id..':'..v..':'..a.st.seed..':'..O..':'..a.ver
end
function cw.stale(c,v)
local o=cw.cache
return not(o and o.key==it(c,v)and(not o.img or o.img==a.Map.board()))end
local hk=zCc(3113);
local cA=zCc(3114);
local mT=zCc(3115);
local jD zZz.jD0=jD;
local ik=zCc(2850);
local l8 zZz.l81=l8;
cw.step=zCc(2851);
function cw.quick()return a.Map and a.Map.board()~=nil end
function cw.ready(c,v)while not cw.step(c,v)do end
return cw.cache
end
function cw.forget()zZz.l81,zZz.jD0=nil,nil;if cw.cache and not cw.cache.img then cw.cache=nil end end
local kH={}function cw.draw(t,c,v)kH={}local o=cw.ready(c,v)if o.img then t:image(o.img,0,jm,{src={x=0,y=0,w=480,h=qU+1}})else ar.show(t,o.out)end
return o
end
function cw.spot(j)local k,C=(j-1)%dm,(j-1)//dm;return qO+(k-C)*hE,qP+(k+C+1)*jh end
cw.touch=zCc(3116);
cw.pick=zCc(5966);
function cw.label(t,j,l,aD)local h,m=cw.spot(j)local r=a.U.width(l,16)+(aD and 14 or 10)local go,e6=Z(h-r//2,2,478-r),m+jh-15
local fl=Z(a.Fit.back(a.U.font(16).line_height or 16)+2,19,22)
if e6+fl>=mn then e6=mn-fl-1 end
local function cY(i)for B,p in ipairs(kH)do if go<p[1]+p[3]and p[1]<go+r and i<p[2]+fl and p[2]<i+fl then return end end
return i>=jm and i+fl<mn
end
if not cY(e6)then
local i=cY(e6-fl-1)and e6-fl-1 or cY(e6+fl+1)and e6+fl+1
if not i and not aD then return end
e6=i or e6
end
kH[#kH+1]={go,e6,r}t:rect(go,e6,r,fl,{fill=true,color=0});t:rect(go,e6,r,fl)if aD then t:rect(go,e6,4,fl,{fill=true})end
t:text(go+(aD and 9 or 5),e6,l,{font=a.U.font(16)})end

Sim.coldEnv[2835]=function()return CX,Ek,FK,FR,HL,M,N,_,a,aF,ar,bA,bj,by,cA,ct,cw,di,dm,e8,eQ,fE,fV,fs,ft,gM,gT,hE,iT,ik,it,jh,jm,ju,kc,lC,mT,mm,mn,oI,px,qO,qP,qU,tU,tl,y,zZz end
Sim.coldEnv[3091]=function()return Fp,M,N,_,a,a7,aF,ar,by,cw,di,dm,e8,eQ,fV,fs,gT,hE,hk,iT,jh,ju,mN,nV,nc,nr,px,qy,tU end
Sim.coldEnv[5907]=function()return N,_,a7,aF,ar,by,cw,e8,eQ,fs,hE,jh,jm,mN,nV,nc,nr,zL end
end

end}
