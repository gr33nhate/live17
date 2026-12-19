do
Sim={ver='0.33.1',ru=true}local S=Sim
function S.clamp(v,a,b)if v<a then return a elseif v>b then return b end return v end
function S.memKB()local ok,v=pcall(function()return ctx.gc:count()end)if ok and type(v)=='number'then return math.floor(v/1024)end
return collectgarbage and math.floor(collectgarbage('count'))or 0
end
function S.collect()if not pcall(function()ctx.gc:collect()end)and collectgarbage then collectgarbage()end
end
local SIGNS,bank='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local digits={}for i=1,#SIGNS do digits[SIGNS:byte(i)]=i-1 end
local function signs(s,i,n)local v=0
for k=i,i+n-1 do v=v*64+digits[s:byte(k)]end
return v
end
local function bounds(idx,n)local i=n//8*20+1
local off=signs(idx,i,4)i=i+4
local stop=i+(n%8)*2
for k=i,stop-1,2 do off=off+digits[idx:byte(k)]*64+digits[idx:byte(k+1)]end
return off,off+signs(idx,stop,2)end
local function bankWhole(b)if b.rd then pcall(b.rd.close,b.rd);b.rd=nil end
b.all=ctx.package:read(b.name..'.txt')if type(b.all)~='string'then error('no texts: '..b.name,0)end
S.bankMode,S.bankBytes='whole',#b.all
end
local function bankOpen(name)
if bank then if bank.rd then pcall(bank.rd.close,bank.rd)end;bank=nil;S.collect()end
local p=ctx.package
local b={name=name,idx=p and p:read(name..'idx.txt'),cache={},n=0}if type(b.idx)~='string'then error('no texts: '..name,0)end
local ok,rd=pcall(p.open_text,p,name..'.txt')
if ok and rd then
local good,line=pcall(function()rd:seek(0);return rd:read_line()end)if good and type(line)=='string'and line:gsub('[\r\n]+$','')=='OK17'then b.rd=rd else pcall(rd.close,rd)end
end
S.bankMode='line'if not b.rd then bankWhole(b)end
bank=b
end
local function bankGet(n,once)
local name=S.ru and'ru'or'en'if not bank or bank.name~=name then bankOpen(name)end
local b=bank
local s=b.cache[n]if s then return s end
local off,nxt=bounds(b.idx,n)if b.rd then
local ok,line=pcall(function()b.rd:seek(off);return b.rd:read_line()end)if ok and type(line)=='string'then
line=line:gsub('[\r\n]+$','')if#line==nxt-off-1 then s=line end
end
if not s then bankWhole(b)end
end
if not s then s=b.all:sub(off+1,nxt-1)end
if s:find('\1',1,true)then s=s:gsub('\1','\n')end
if once then return s end
if b.n>=100 then b.cache,b.n={},0 end
b.cache[n],b.n=s,b.n+1
return s
end
local function parse(s,i)local c=s:sub(i,i)if c=='@'then
local mark=s:sub(i+1,i+4)return{mark,mark},i+5
end
if c=='{'then
local t,n={},0
i=i+1
while true do
c=s:sub(i,i)if c=='}'then return t,i+1 end
if c=='='then
local k,v
k,i=parse(s,i+1)v,i=parse(s,i)t[k]=v
else
local v
v,i=parse(s,i)n=n+1;t[n]=v
end
end
elseif c=='"'then
local j=s:find('"',i+1,true)local v=s:sub(i+1,j-1)if v:find('\2',1,true)then v=v:gsub('\2','"')end
return v,j+1
elseif c=='T'then return true,i+1
elseif c=='F'then return false,i+1
end
local j=s:find(';',i,true)
return math.tointeger(tonumber(s:sub(i,j-1))),j+1
end
local recent,order,pos={},{},1
local Deck={}Deck.__index=Deck
function Deck:get(k,transient)local i=k
if type(k)~='number'then i=self.keys and self.keys[k]end
if self.raw then return self.raw[k]end
if not i or i<1 or i>self.total then return nil end
local key=self.base+i-1
local v=recent[key]if v then return v end
v=parse(bankGet(key,true),1)if transient then return v end
if order[pos]then recent[order[pos]]=nil end
order[pos],recent[key],pos=key,v,pos%20+1
return v
end
function S.data(base,n,total,keys)if type(base)=='table'then return setmetatable({raw=base,n=#base},Deck)end
return setmetatable({base=base,n=n,total=total,keys=keys},Deck)end
local function bankMark(code)return bankGet(signs(code,1,3))end
function S.L(a,b)local s
if S.ru then s=a or b else s=b or a end
if type(s)=='number'then return s<0 and bankGet(-s)or tostring(s)end
if type(s)=='string'and s:find('\11',1,true)then return(s:gsub('\11(...)',bankMark))end
return s
end
function S.T(p)if type(p)~='table'then return p end return S.L(p[1],p[2])end
function S.F(s,...)local a={...}return(s:gsub('{(%d)}',function(d)return tostring(a[tonumber(d)])end))end
function S.hash(a,b,c,d)local M=0xffffffff
local x=(a or 0)*0x27d4eb2d&M
x=((x~(x>>15))*0x2c1b3c6d+(b or 0))&M
x=((x~(x>>13))*0x297a2d39+(c or 0))&M
x=((x~(x>>16))*0x45d9f3b+(d or 0))&M
x=(x~(x>>15))*0x2c1b3c6d&M
x=(x~(x>>12))*0x297a2d39&M
x=x~(x>>15)return x&0x7fffffff
end
function S.risk(n)local mode=S.st and S.st.level
return mode==1 and n//2 or mode==3 and(n*5+3)//4 or n
end
function S.rnd(n)local st=S.st
local r=(st.rng%127773)*16807-(st.rng//127773)*2836
if r<=0 then r=r+2147483647 end
st.rng=r
return 1+r%n
end
S.DAY=960
local MONTHS={{'001','001'},{'002','002'},{'003','003'},{'004','004'},{'005','005'},{'006','006'},
{'007','007'},{'008','008'},{'009','009'},{'00A','00A'},{'00B','00B'},{'00C','00C'}}local WEEKDAYS={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}function S.year()return S.st.y0+S.st.day//336 end
function S.month()return S.st.day%336//28+1 end
function S.weekday()return S.st.day%7+1 end
function S.week()return S.st.day%336//7+1 end
function S.winter()local m=S.month();return m==12 or m<=2 end
function S.dateText()local st=S.st
return S.T(WEEKDAYS[S.weekday()])..' '..(st.day%28+1)..' '..S.T(MONTHS[S.month()])..' '..S.year()
end
function S.clock(min)min=min or S.st.min;return string.format('%d:%02d',6+min//60,min%60)end
function S.span(min)if min<60 then return min..S.L(' мин',' min')end
if min%60==0 then return min//60 ..S.L(' ч',' h')end
return min//60 ..S.L(' ч ',' h ')..min%60 ..S.L(' мин',' min')
end
local function scaled(v,x)if x==10000 or not v then return v end return v//10000*x+v%10000*x//10000 end
function S.px(v)return scaled(v,S.st and S.st.px or 10000)end
function S.wx(v)return scaled(v,S.st and S.st.wx or 10000)end
function S.money(c)local neg=c<0
if neg then c=-c end
local s=c>=1000000 and tostring(c//100)or string.format('%d.%02d',c//100,c%100)return(neg and'-$'or'$')..s
end
function S.news(pair,town,...)local st=S.st
if not st then return end
if town and town~=0 and st.hero and town~=st.hero.town then return end
local n=st.news
table.insert(n,1,{st.day,town or 0,pair[1],pair[2],...})
if#n>40 then n[#n]=nil end
end
function S.newsText(e)local a={}for k=5,#e do a[k-4]=S.T(e[k])end
return S.F(S.L(e[3],e[4]),table.unpack(a))end
local hooks={}function S.on(ev,fn)hooks[ev]=hooks[ev]or{};table.insert(hooks[ev],fn)end
function S.fire(ev,...)local l=hooks[ev];if l then for k=1,#l do l[k](...)end end end
function S.note(text)S.said=text end
function S.cap(s)local c=utf8.codepoint(s,1)local n=utf8.offset(s,2)or#s+1
if c>=0x430 and c<=0x44F or c>=97 and c<=122 then c=c-32 elseif c==0x451 then c=0x401 end
return utf8.char(c)..s:sub(n)end
function S.lower(s)local c=utf8.codepoint(s,1)
local n=utf8.offset(s,2)or#s+1
if c>=0x410 and c<=0x42F or c>=65 and c<=90 then c=c+32 elseif c==0x401 then c=0x451 end
return utf8.char(c)..s:sub(n)end
function S.pay(from,to,sum,why)if sum==0 then return end
local st=S.st
local function acc(a,d)if a=='hero'then st.hero.cash=st.hero.cash+d
elseif a=='bank'then st.hero.bank=st.hero.bank+d
elseif a=='world'then
local w=st.world+d
if w>=1000000000 then w=w-1000000000;st.worldBig=st.worldBig+1
elseif w<0 then w=w+1000000000;st.worldBig=st.worldBig-1 end
st.world=w
else local t=st.towns[a[1]];t[a[2]]=t[a[2]]+d end
end
acc(from,-sum);acc(to,sum)if S.Funds and(from=='hero'or from=='bank'or to=='hero'or to=='bank')then
S.Funds.record(st,from,to,sum,why)end
local b=st.book
local rest=why..'_c'local c=(b[rest]or 0)+sum
b[why]=(b[why]or 0)+c//100
b[rest]=c%100
end
end
do
local S=Sim
local K={list={},by={},tag={}}S.K=K
local function kind(id,name,cat,t)t.id,t.name,t.cat=id,name,cat
t.cap,t.jobs,t.pop,t.per,t.max,t.from=t.cap or 0,t.jobs or 0,t.pop or 0,t.per or 0,t.max or 1,t.from or 0
t.tiers=t.tiers or'1'local n=#K.list+1
K.list[n],K.by[id]=t,n
for tag in(t.tags or''):gmatch('%S+')do
K.tag[tag]=K.tag[tag]or{}table.insert(K.tag[tag],n)end
end
kind('hut',{'00K','00K'},'home',{cap=5,rent=60,garden=true})kind('house',{'00L','00L'},'home',{cap=8,rent=110})kind('rows',{'00M','00M'},'home',{cap=30,rent=95})
kind('tenement',{'00N','00N'},'home',{cap=100,rent=80})kind('block',{'00O','00O'},'home',{cap=220,rent=130,from=1955})kind('farm',{'00P','00P'},'prod',{jobs=6,tags='food odd',season=true})
kind('fishery',{'00Q','00Q'},'prod',{jobs=5,need='water',tags='food odd'})kind('sawmill',{'00R','00R'},'prod',{jobs=10,need='forest',tiers='12'})kind('mine',{'00S','00S'},'prod',{jobs=40,need='hills',tiers='123',risk=3,pop=200})
kind('workshop',{'00T','00T'},'prod',{jobs=8,tiers='12',pop=100})kind('factory',{'00U','00U'},'prod',{jobs=80,tiers='1234',risk=1,pop=900})kind('plant',{'00V','00V'},'prod',{jobs=200,tiers='1234',risk=1,pop=3000,from=1925})
kind('market',{'00W','00W'},'trade',{open=true,jobs=5,pop=90,per=2500,max=3,tags='food odd'})kind('shop',{'00X','00X'},'trade',{jobs=3,pop=250,per=500,max=8,tags='food goods',tiers='12'})kind('store',{'00Y','00Y'},'trade',{jobs=20,pop=1500,per=2500,max=2,from=1925,tags='food goods',tiers='123'})
kind('tavern',{'00Z','00Z'},'trade',{jobs=4,pop=150,per=900,max=6,tags='meal drink bed',tiers='12'})kind('cafe',{'00a','00a'},'trade',{jobs=4,pop=800,per=1500,max=4,from=1920,tags='coffee',tiers='12'})kind('restaurant',{'00b','00b'},'trade',{jobs=10,pop=900,per=1500,max=3,tags='dine',tiers='123'})
kind('inn',{'00c','00c'},'trade',{jobs=4,pop=300,per=2500,max=3,tags='bed',tiers='12'})kind('bank',{'00d','00d'},'trade',{jobs=8,pop=600,per=4000,max=2,tags='bank',tiers='234'})kind('bath',{'00e','00e'},'trade',{jobs=3,pop=300,per=1500,max=3,tags='wash'})
kind('church',{'00f','00f'},'fun',{jobs=2,pop=60,per=2500,max=3,tags='pray',tiers='3'})kind('club',{'00g','00g'},'fun',{jobs=3,pop=350,per=3000,max=2,from=1920,tags='dance',tiers='12',pub=true})kind('cinema',{'00h','00h'},'fun',{jobs=5,pop=700,per=1500,max=3,from=1915,tags='movie',tiers='12'})
kind('theatre',{'00i','00i'},'fun',{jobs=25,pop=2500,tags='show',tiers='123'})kind('library',{'00j','00j'},'fun',{jobs=2,pop=500,per=3000,max=2,tags='read',tiers='3',pub=true})kind('stadium',{'00k','00k'},'fun',{open=true,jobs=6,pop=2000,from=1925,tags='sport',tiers='12',pub=true})
kind('park',{'00l','00l'},'fun',{open=true,jobs=1,pop=600,per=2500,max=2,tags='walk',pub=true})kind('school',{'00m','00m'},'care',{jobs=6,pop=120,per=1500,max=4,tags='study1',tiers='13',pub=true})kind('college',{'00n','00n'},'care',{jobs=12,pop=900,per=3000,max=2,tags='study2',tiers='134',pub=true})
kind('university',{'00o','00o'},'care',{jobs=60,pop=2500,tags='study3',tiers='134',pub=true})kind('clinic',{'00p','00p'},'care',{jobs=3,pop=220,per=2000,max=3,tags='heal1',tiers='13',pub=true})kind('hospital',{'00q','00q'},'care',{jobs=40,pop=1200,per=4000,max=2,tags='heal1 heal2',tiers='1234',pub=true})
kind('pharmacy',{'00r','00r'},'care',{jobs=2,pop=500,per=2000,max=3,tags='medicine',tiers='23'})kind('townhall',{'00s','00s'},'civic',{jobs=6,pop=200,tags='office',tiers='234',pub=true})kind('post',{'00t','00t'},'civic',{jobs=3,pop=180,per=4000,max=2,tags='mail',tiers='12',pub=true})
kind('police',{'00u','00u'},'civic',{jobs=8,pop=400,per=3000,max=3,tiers='234',pub=true})kind('fire',{'00v','00v'},'civic',{jobs=6,pop=500,per=4000,max=2,tiers='12',pub=true})kind('court',{'00w','00w'},'civic',{jobs=6,pop=1500,tiers='34',pub=true})
kind('paper',{'00x','00x'},'civic',{jobs=8,pop=1200,tags='ads',tiers='234'})kind('station',{'00y','00y'},'civic',{jobs=12,need='rail',pop=1,tags='train odd',tiers='12',pub=true})kind('depot',{'00z','00z'},'civic',{jobs=6,pop=400,from=1928,tags='bus',tiers='12',pub=true})
kind('port',{'00+','00+'},'civic',{jobs=12,need='water',pop=700,tags='odd sea',tiers='12'})kind('offices',{'00-','00-'},'trade',{max=0,from=1870})assert(#K.list<64,'a plot keeps the kind in six bits')K.tier={{name={'010','010'},pay=420,edu=0,skill=0,top=40},
{name={'011','011'},pay=700,edu=1,skill=25,top=60},{name={'012','012'},pay=1100,edu=2,skill=0,top=80},{name={'013','013'},pay=1900,edu=3,skill=75,top=100},}K.edu={{'014','014'},{'015','015'},{'016','016'},{'017','017'}}
function K.cost(k)return(K.worth and K.worth(k)or k.cap>0 and 20000+k.cap*4000 or 4000+k.jobs*1500)*(k.pct or 100)//100 end
function K.weeks(k)return 6+(k.jobs+k.cap)//8 end
local LOOKS={hut={{{'00K','00K'},100},{{'018','018'},100},{{'019','019'},105},
{{'01A','01A'},85},{{'01B','01B'},110}},house={{{'00L','00L'},100},{{'01C','01C'},125},{{'01D','01D'},110},{{'01E','01E'},95}},rows={{{'01F','01F'},100},{{'01G','01G'},80},{{'01H','01H'},120},
{{'01I','01I'},105}},tenement={{{'00N','00N'},100},{{'01J','01J'},115},{{'01K','01K'},105},{{'01L','01L'},85}},
block={{{'00O','00O'},100},{{'01M','01M'},115},{{'01N','01N'},95}},}for id,list in pairs(LOOKS)do
local base=K.list[K.by[id]]base.var={}for v,l in ipairs(list)do
base.var[v]=setmetatable({name=l[1],pct=l[2],rent=base.rent*l[2]//100,v=v},{__index=base})
end
end
end
do
local S=Sim
local L,hash=S.L,S.hash
local W={w=30,h=20,KM=5,TOWNS=24}local SIZES={{20,13,12},{26,17,18},{30,20,24}}function W.size(n)n=SIZES[n]and n or 3
W.w,W.h,W.TOWNS,W.n=SIZES[n][1],SIZES[n][2],SIZES[n][3],n
return n
end
function W.sizeOf(n)return SIZES[n]end
S.W=W
local NAMES={{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},{'01X','01X'},
{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},{'01h','01h'},
{'01i','01i'},{'01j','01j'},{'01k','01k'},{'01l','01l'}}W.NAMES=NAMES
function W.idx(x,y)return y*W.w+x+1 end
function W.xy(i)i=i-1;return i%W.w,i//W.w end
local EVEN={{1,0},{0,1},{-1,1},{-1,0},{-1,-1},{0,-1}}local ODD={{1,0},{1,1},{0,1},{-1,0},{0,-1},{1,-1}}
function W.side(i,d)local x,y=W.xy(i)local o=(y%2==0 and EVEN or ODD)[d]local nx,ny=x+o[1],y+o[2]if nx>=0 and nx<W.w and ny>=0 and ny<W.h then return ny*W.w+nx+1 end
end
function W.near(i)local out={}for d=1,6 do local j=W.side(i,d);if j then out[#out+1]=j end end
return out
end
function W.dist(a,b)local ax,ay=W.xy(a);local bx,by=W.xy(b)local aq,bq=ax-(ay-ay%2)//2,bx-(by-by%2)//2
local dq,dr=aq-bq,ay-by
return(math.abs(dq)+math.abs(dr)+math.abs(dq+dr))//2
end
local BASE={s='w',l='w',p='p',a='p',f='f',h='h',H='h',m='h'}function W.raw(i)return S.st.land:sub(i,i)end
function W.land(i)return BASE[S.st.land:sub(i,i)]end
function W.free(i)local c=S.st.land:sub(i,i);return c~='s'and c~='l'and c~='m'end
function W.ekey(i,j)if i>j then i,j=j,i end return i*1024+j end
function W.river(i,j)local r=W.riv
if not r then r={};for _,k in ipairs(S.st.riv or{})do r[k]=true end;W.riv=r end
return r[W.ekey(i,j)]end
function W.net()local n=W.nets
if not n then
n={road={},rail={}}for _,r in ipairs(S.st.roads)do
local p=r[5]for k=1,#p-1 do
local key=W.ekey(p[k],p[k+1])n.road[key]=true
if r[4]==1 then n.rail[key]=true end
end
end
W.nets=n
end
return n
end
function W.owner(i)
local o=W.own
if not o then
o={}for id,t in ipairs(S.st.towns)do for _,c in ipairs(t.cells)do o[c]=id end end
W.own=o
end
return o[i]end
function W.around(t,kind)local n,seen=0,{}for _,c in ipairs(t.cells)do
for d=1,6 do
local i=W.side(c,d)if i then
if not seen[i]and W.land(i)==kind and not W.owner(i)then seen[i]=true;n=n+1 end
if kind=='w'and W.river(c,i)then n=n+1 end
end
end
end
return n
end
local function field(seed,salt,x,y,n)local gx,gy=x//n,y//n
local fx,fy=x%n,y%n
local function v(a,b)return hash(seed,salt,a,b)%256 end
local top=v(gx,gy)*(n-fx)+v(gx+1,gy)*fx
local bot=v(gx,gy+1)*(n-fx)+v(gx+1,gy+1)*fx
return(top*(n-fy)+bot*fy)//(n*n)end
local function makeLand(st)local seed,n=st.seed,W.w*W.h
local hgt,out={},{}local sides={}for k=1,4 do sides[k]=hash(seed,31,k)%3==0 and 1 or 0 end
sides[hash(seed,32)%4+1]=2
for i=1,n do
local x,y=W.xy(i)local v=(field(seed,1,x,y,4)*2+field(seed,5,x,y,2))//3+14
local edge={x,W.w-1-x,y,W.h-1-y}for k=1,4 do if edge[k]<3 then v=v-sides[k]*(3-edge[k])*26 end end
hgt[i]=v
end
local sea,queue={},{}for i=1,n do
local x,y=W.xy(i)if hgt[i]<92 and(x==0 or y==0 or x==W.w-1 or y==W.h-1)then sea[i]=true;queue[#queue+1]=i end
end
local at=1
while queue[at]do
for d=1,6 do local j=W.side(queue[at],d);if j and not sea[j]and hgt[j]<92 then sea[j]=true;queue[#queue+1]=j end end
at=at+1
end
for i=1,n do
local x,y=W.xy(i)local v,wood=hgt[i],field(seed,2,x,y,3)out[i]=sea[i]and's'or v<80 and'l'or v>196 and'm'or v>168 and(wood>130 and'H'or'h')or wood>136 and'f'or'p'
if out[i]=='p'and v<92 then out[i]='p'end
end
local part,best,size={},0,0
for i=1,n do
if not part[i]and out[i]~='s'and out[i]~='l'then
local q,k={i},1
part[i]=i
while q[k]do
for d=1,6 do local j=W.side(q[k],d);if j and not part[j]and out[j]~='s'and out[j]~='l'then part[j]=i;q[#q+1]=j end end
k=k+1
end
if#q>size then best,size=i,#q end
end
end
st.land=table.concat(out)return hgt,part,best
end
local function hexAt(cx,cy)if cy%3~=0 then return end
local y=cy//3
local xx=cx-y%2
if y<0 or y>=W.h or xx%2~=0 then return end
local x=xx//2
if x<0 or x>=W.w then return end
return y*W.w+x+1
end
local function corner(X,Y)if Y%3==1 then return{hexAt(X,Y+2)or 0,hexAt(X-1,Y-1)or 0,hexAt(X+1,Y-1)or 0},{X,Y-2,X-1,Y+1,X+1,Y+1}end
return{hexAt(X,Y-2)or 0,hexAt(X-1,Y+1)or 0,hexAt(X+1,Y+1)or 0},{X,Y+2,X-1,Y-1,X+1,Y-1}end
local function makeRivers(st,hgt)
local seed,land=st.seed,st.land
local function wet(i)local c=land:sub(i,i);return c=='s'or c=='l'end
local heads={}for i=1,W.w*W.h do
local c=land:sub(i,i)if c=='m'or c=='h'or c=='H'then heads[#heads+1]={i,hash(seed,41,i)%1000-(c=='m'and 400 or 0)}end
end
table.sort(heads,function(a,b)if a[2]~=b[2]then return a[2]<b[2]end return a[1]<b[1]end)
local riv,set,wetCorner={},{},{}local made=0
for _,hd in ipairs(heads)do
if made>=6 then break end
local x,y=W.xy(hd[1])local X,Y=2*x+y%2,3*y-2
local seen,edges,ok={},{},false
for _=1,70 do
local key=(X+8)*256+Y+8
seen[key]=true
local hx,nb=corner(X,Y)if wetCorner[key]and#edges>0 then ok=true;break end
local done=false
for k=1,3 do if hx[k]>0 and wet(hx[k])then done=true end end
if done then ok=#edges>0;break end
local bx,by,bv,bk
for k=1,5,2 do
local nx,ny=nb[k],nb[k+1]if not seen[(nx+8)*256+ny+8]then
local h2=corner(nx,ny)local sum,cnt,a,b=0,0,nil,nil
for q=1,3 do
local i=h2[q]
sum=sum+(i>0 and hgt[i]or 300);cnt=cnt+1
if i>0 and(i==hx[1]or i==hx[2]or i==hx[3])then if a then b=i else a=i end end
end
if a and b then
local v=sum*4//cnt+hash(seed,43,nx,ny)%40
if not bv or v<bv then bx,by,bv,bk=nx,ny,v,W.ekey(a,b)end
end
end
end
if not bx then break end
edges[#edges+1]=bk;edges[#edges+1]=key
X,Y=bx,by
end
if ok and#edges>=8 then
made=made+1
for k=1,#edges,2 do
if not set[edges[k]]then set[edges[k]]=true;riv[#riv+1]=edges[k]end
wetCorner[edges[k+1]]=true
end
wetCorner[(X+8)*256+Y+8]=true
end
end
st.riv=riv
W.riv=nil
end
local RANKS={4,3,3,3,2,2,2,2,2,2,2,2}
local function sites(st,part,main)local list,sx,sy={},0,0
for i=1,W.w*W.h do
if part[i]==main and W.free(i)then
local x,y=W.xy(i)local edge=(x==0 or y==0 or x==W.w-1 or y==W.h-1)and 1000000000 or 0
list[#list+1]={i,hash(st.seed,7,i)%1000000+edge}sx,sy=sx+x,sy+y
end
end
table.sort(list,function(a,b)if a[2]~=b[2]then return a[2]<b[2]end return a[1]<b[1]end)local mid=W.idx(sx//#list,sy//#list)local best,bd=list[1][1],9999
for _,e in ipairs(list)do
local d=W.dist(e[1],mid)*4+e[2]%4
if d<bd and e[2]<1000000000 then best,bd=e[1],d end
end
local got={best}for gap=6,2,-1 do
for _,e in ipairs(list)do
if#got>=W.TOWNS then break end
local ok=e[2]<1000000000 or gap==2
for _,g in ipairs(got)do if W.dist(g,e[1])<gap then ok=false;break end end
if ok then got[#got+1]=e[1]end
end
end
return got
end
local STEP={p=3,a=3,f=4,h=6,H=7,m=15}
local function spread(st,from,to,laid)local land=st.land
local cost,prev,buckets,top={[from]=0},{},{[0]={from}},0
local stray
if to then
local function at(i)local x,y=W.xy(i);return x+y%2*0.5,y*0.866 end
local ax,ay=at(from);local bx,by=at(to)local len=((bx-ax)^2+(by-ay)^2)^0.5
stray=function(i)local x,y=at(i);local d=math.abs((bx-ax)*(ay-y)-(ax-x)*(by-ay))/len;return d>3 and 3 or math.floor(d)end
end
local c=0
while c<=top do
local b=buckets[c]if b then
for n=1,#b do
local i=b[n]if cost[i]==c then
if i==to then top=-1;break end
for d=1,6 do
local j=W.side(i,d)
local w=j and STEP[land:sub(j,j)]if w then
if laid then
if laid[W.ekey(i,j)]then w=1 else w=w+stray(j)+hash(st.seed,51,i+j)%2+(W.river(i,j)and 3 or 0)end
end
local v=c+w
if not cost[j]or v<cost[j]then
cost[j]=v;prev[j]=i
local q=buckets[v];if not q then q={};buckets[v]=q end
q[#q+1]=j
if v>top then top=v end
end
end
end
end
end
end
if top<0 then break end
c=c+1
end
return cost,prev
end
local function makeRoads(st,far)local T,roads,has=st.towns,{},{}local function link(a,b)if a>b then a,b=b,a end
local key=a*100+b
if has[key]then return end
has[key]=true
roads[#roads+1]={a,b,far[a][b],0,{}}end
for a=1,#T do
local near={}for b=1,#T do if b~=a then near[#near+1]={b,far[a][b]*100+b}end end
table.sort(near,function(p,q)return p[2]<q[2]end)link(a,near[1][1]);link(a,near[2][1])end
local group={}local function root(a)while group[a]~=a do a=group[a]end return a end
for a=1,#T do group[a]=a end
for _,r in ipairs(roads)do group[root(r[1])]=root(r[2])end
while true do
local ba,bb,bd
for a=1,#T do
for b=a+1,#T do
if root(a)~=root(b)then
local d=far[a][b]if not bd or d<bd then ba,bb,bd=a,b,d end
end
end
end
if not ba then break end
link(ba,bb);group[root(ba)]=root(bb)
end
table.sort(roads,function(p,q)if p[3]~=q[3]then return p[3]<q[3]end if p[1]~=q[1]then return p[1]<q[1]end return p[2]<q[2]end)st.roads=roads
end
local function layRoad(st,r,laid)local from,to=st.towns[r[1]].cells[1],st.towns[r[2]].cells[1]local _,prev=spread(st,from,to,laid)
local path,at={},to
while at do table.insert(path,1,at);at=prev[at]end
if path[1]~=from then path={from,to}end
for k=1,#path-1 do laid[W.ekey(path[k],path[k+1])]=true end
r[5]=path
r[3]=(#path-1)*W.KM
end
local function makeRails(st)W.graph=nil
for id=2,#st.towns do
if st.towns[id].rank>=3 then
local path=W.route(id,1,'foot')if path then for k=1,#path.legs do path.legs[k][4]=1 end end
end
end
W.graph,W.nets=nil,nil
end
W.MODES={{id='foot',name={'01m','01m'},per=15,add=0,fare=0,tire=4},{id='cart',name={'01n','01n'},per=6,add=20,fare=2,tire=1},
{id='bus',name={'01o','01o'},per=2,add=20,fare=3,tire=1,tag='bus',from=1928},{id='train',name={'01p','01p'},per=1,add=30,fare=4,tire=1,tag='train',rail=true},}function W.leg(road,mode)local T=S.st.towns
if mode.from and S.year()<mode.from then return end
if mode.rail and road[4]~=1 then return end
if mode.tag and not(S.Town.has(T[road[1]],mode.tag)and S.Town.has(T[road[2]],mode.tag))then return end
local km=road[3]local free=mode.rail and S.Trade and S.Trade.pass(road[1],road[2])return km*mode.per+mode.add,free and 0 or km*mode.fare,km*mode.tire//10
end
function W.roadsOf(id)local g=W.graph
if not g then
g={}for _,r in ipairs(S.st.roads)do
g[r[1]]=g[r[1]]or{};g[r[2]]=g[r[2]]or{}table.insert(g[r[1]],r);table.insert(g[r[2]],r)end
W.graph=g
end
return g[id]or{}end
function W.route(from,to,only)local T=S.st.towns
local best,prev,done={[from]=0},{},{}while true do
local at
for id,d in pairs(best)do if not done[id]and(not at or d<best[at])then at=id end end
if not at or at==to then break end
done[at]=true
for _,r in ipairs(W.roadsOf(at))do
local nb=r[1]==at and r[2]or r[1]local m
for _,mode in ipairs(W.MODES)do
if not only or mode.id==only then
local mins=W.leg(r,mode)if mins and(not m or mins<m)then m=mins end
end
end
if m and(not best[nb]or best[at]+m<best[nb])then best[nb]=best[at]+m;prev[nb]={at,r}end
end
end
if not best[to]then return end
local legs,at={},to
while at~=from do table.insert(legs,1,prev[at][2]);at=prev[at][1]end
return{mins=best[to],legs=legs,first=#legs>0 and(legs[1][1]==from and legs[1][2]or legs[1][1])or to}end
local reachOf,reachDay,reach
function W.reach(from)if reachOf==from and reachDay==S.st.day and reach then return reach end
local best,done={[from]=0},{}while true do
local at
for id,d in pairs(best)do if not done[id]and(not at or d<best[at])then at=id end end
if not at then break end
done[at]=true
for _,r in ipairs(W.roadsOf(at))do
local nb=r[1]==at and r[2]or r[1]local m
for _,mode in ipairs(W.MODES)do
local mins=W.leg(r,mode)if mins and(not m or mins<m)then m=mins end
end
if m and(not best[nb]or best[at]+m<best[nb])then best[nb]=best[at]+m end
end
end
reachOf,reachDay,reach=from,S.st.day,best
return best
end
function W.nearest(from,tag)local dist=W.reach(from)local bid
for id,t in ipairs(S.st.towns)do
if id~=from and dist[id]and S.Town.has(t,tag)and(not bid or dist[id]<dist[bid])then bid=id end
end
if bid then return bid,{mins=dist[bid]}end
end
W.NATIONS={{'01q','01q'},{'01S','01S'},{'01r','01r'},{'01s','01s'},{'01t','01t'},{'01u','01u'}}local function makeNations(st,far,n)
local caps={1}while#caps<n do
local best,most
for id,t in ipairs(st.towns)do
local near=1000000
for _,c in ipairs(caps)do if far[c][id]<near then near=far[c][id]end end
if t.rank>=2 and near<100000 and near>(most or 0)then best,most=id,near end
end
if not best then break end
caps[#caps+1]=best
end
for id,t in ipairs(st.towns)do
local nat,near=1,1000000
for k,c in ipairs(caps)do if far[c][id]<near then nat,near=k,far[c][id]end end
t.nat=nat
end
for k,c in ipairs(caps)do st.towns[c].cap=true;st.towns[c].nat=k end
local out={}for i=1,#st.land do
local c=st.land:sub(i,i)
local nat=0
if c~='s'then
local near=1000
for _,t in ipairs(st.towns)do local d=W.dist(i,t.cells[1]);if d<near then near,nat=d,t.nat end end
end
out[i]=tostring(nat)end
st.nat,st.nn=table.concat(out),#caps
end
function W.nat(i)local m=S.st.nat;return m and(m:byte(i)-48)or 1 end
function W.natOf(t)return t.nat or 1 end
function W.natName(k)return S.T(W.NATIONS[(k+S.st.seed)%#W.NATIONS+1])end
function W.make(seed,year,nations)local st={v=3,sz=W.n or 3,seed=seed,y0=year,day=0,min=0,rng=seed%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
S.st,W.own,W.graph,W.riv,W.nets,reach=st,nil,nil,nil,nil,nil
local stage,id,laid,road,far=0,0,{},0,{}return function()if stage==0 then
local hgt,part,main=makeLand(st)makeRivers(st,hgt)local at=sites(st,part,main)local land={}for i=1,#st.land do land[i]=st.land:sub(i,i)end
for n,cell in ipairs(at)do
st.towns[n]={id=n,n=(hash(seed,3)+n-1)%#NAMES+1,rank=RANKS[n]or 1,cells={cell},plots={},folk=0,biz=0,gov=0,emp=0,turn=0}for k=1,36 do st.towns[n].plots[k]=0 end
for d=1,6 do local j=W.side(cell,d);if j and land[j]=='p'and hash(seed,9,j)%3>0 then land[j]='a'end end
end
st.land=table.concat(land)stage=1
elseif stage==1 then
for _=1,4 do
id=id+1
local t=st.towns[id]if not t then id=0;makeNations(st,far,S.clamp(nations or 3,1,6));makeRoads(st,far);far=nil;stage=2;break end
local cost=spread(st,t.cells[1])far[id]={}for n,q in ipairs(st.towns)do far[id][n]=cost[q.cells[1]]or 100000 end
end
elseif stage==2 then
for _=1,8 do
road=road+1
if st.roads[road]then layRoad(st,st.roads[road],laid)else makeRails(st);stage=3;break end
end
else
id=id+1
if id>#st.towns then return 0 end
S.Town.found(st.towns[id])if id==#st.towns then
for _,t in ipairs(st.towns)do S.Town.week(t,true)end
st.book={}return 0
end
end
return stage<3 and#st.towns+2 or#st.towns-id
end
end
end
do
local S=Sim
local L,hash,K,W=S.L,S.hash,S.K,S.W
local Town={cache={}}S.Town=Town
local OPEN,BUILD,SHUT=0,1,2
local function kindOf(p)return p&63 end
local function stageOf(p)return p>>6&3 end
local function numOf(p)return p>>8&255 end
local function condOf(p)return p>>18&15 end
local function setCond(p,c)return p&~(15<<18)|c<<18 end
local function plot(kind,stage,num,owner,cond)return kind|stage<<6|num<<8|(owner or 0)<<16|(cond or 10)<<18 end
Town.kindOf,Town.stageOf,Town.numOf,Town.condOf,Town.setCond=kindOf,stageOf,numOf,condOf,setCond
function Town.ownerOf(p)return p>>16&3 end
function Town.name(t)return S.T(W.NAMES[t.n])end
function Town.pair(t)return W.NAMES[t.n]end
function Town.touch(t)Town.cache[t.id]=nil end
function Town.scan(t)local c=Town.cache[t.id]if c then return c end
c={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},up={}}
local list,n,up=K.list,c.n,c.up
for i=1,#t.plots do
local p=t.plots[i]local kind=p&63
if kind==0 then c.free=c.free+1
else
local stage=p>>6&3
if stage==BUILD then up[kind]=(up[kind]or 0)+1
elseif stage==SHUT then if p>>18&15==0 then c.ruins=c.ruins+1 else c.shut=c.shut+1 end end
if stage==OPEN then
local k=list[kind]n[kind]=(n[kind]or 0)+1
if k.cap>0 then c.cap=c.cap+k.cap;c.res=c.res+(p>>8&255)else
c.jobs=c.jobs+k.jobs
if k.pub then c.pub=c.pub+k.jobs;c.halls=c.halls+1 else c.shops=c.shops+1 end
if k.cat=='prod'then c.prod=c.prod+k.jobs elseif k.cat=='trade'or k.cat=='fun'then c.trade=c.trade+k.jobs end
end
end
end
end
Town.cache[t.id]=c
return c
end
function Town.pop(t)return Town.scan(t).res end
function Town.count(t,id)return Town.scan(t).n[K.by[id]]or 0 end
function Town.has(t,tag)local n=Town.scan(t).n
for _,kind in ipairs(K.tag[tag]or{})do if n[kind]then return true end end
return false
end
function Town.find(t,tag)local out,want={},{}for _,kind in ipairs(K.tag[tag]or{})do want[kind]=true end
for i=1,#t.plots do
local p=t.plots[i]if want[p&63]and p>>6&3==OPEN then out[#out+1]=i end
end
return out
end
function Town.at(t,i)local p=t.plots[i]or 0
local k=K.list[p&63]if k and k.var then k=k.var[S.hash(S.st.seed,t.id*43+i,841)%1000%#k.var+1]end
return k,p
end
function Town.isOpen(t,i)local p=t.plots[i];return p and p&63>0 and p>>6&3==OPEN end
function Town.rail(t)for _,r in ipairs(W.roadsOf(t.id))do if r[4]==1 then return true end end
return false
end
function Town.class(t)local p=Town.pop(t)if t.id==1 then return L(-121)end
return p<150 and L(-122)or p<1500 and L(-123)or L(-124)end
function Town.labour(t)local c=Town.scan(t)local w=c.res*2//5
return w,w<c.jobs and w or c.jobs,c.jobs
end
function Town.staff(t,i)local k=Town.at(t,i)local _,e,j=Town.labour(t)return j>0 and k.jobs*e//j or 0
end
function Town.roomAt(t,i)if not Town.isOpen(t,i)then return false end
local k,p=Town.at(t,i)if k.cap==0 or Town.ownerOf(p)==2 then return false end
if numOf(p)<k.cap then return true end
return hash(S.st.seed,S.st.day//7,t.id*1000+i,41)%100<k.cap
end
function Town.wage(t,base)local w,_,j=Town.labour(t)return base*(j>w and 110 or w-j>w//10 and 90 or 100)//100
end
function Town.rent(t,k,i)local c=Town.scan(t)local room=c.cap-c.res
local cond=i and condOf(t.plots[i])or 8
return S.px(k.rent*(room<c.cap//20 and 130 or room>c.cap//4 and 85 or 100)//100*(60+cond*5)//100)end
function Town.land(t)return S.px(4000+Town.scan(t).res*2)end
function Town.spot(t,i)return 100 end
function Town.price(t,i)
local k,p=Town.at(t,i)if not k then return Town.land(t)end
local cond=condOf(p)if cond==0 then return Town.land(t)*4//5 end
local v=K.cost(k)*(30+cond*7)//100
if stageOf(p)==SHUT then v=v*3//5 end
return v+Town.land(t)end
function Town.fix(t,i)return K.cost((Town.at(t,i)))//25 end
function Town.cost(t,k)return K.cost(k)end
function Town.yield(t,i)local k,p=Town.at(t,i)if not k or stageOf(p)~=OPEN or condOf(p)<3 then return 0 end
local full=S.px(K.cost(k))//500
if k.cap>0 then return full*numOf(p)//k.cap end
local _,e,j=Town.labour(t)return j>0 and full*e//j or 0
end
local function grow(t)if#t.cells>=4 then return false end
local best,bh
for _,c in ipairs(t.cells)do
for _,i in ipairs(W.near(c))do
if W.free(i)and not W.owner(i)then
local free=true
for _,j in ipairs(W.near(i))do local o=W.owner(j);if o and o~=t.id then free=false end end
local h=hash(S.st.seed,t.id,i)%1000
if free and(not bh or h<bh)then best,bh=i,h end
end
end
end
if not best then return false end
t.cells[#t.cells+1]=best
for _=1,36 do t.plots[#t.plots+1]=0 end
W.own=nil;Town.touch(t)return true
end
local function pick(t,k)local want=(k.cat=='prod')and 2 or(k.cat=='home')and 1 or 0
for _=1,2 do
local best,bs
for i=1,#t.plots do
local p=t.plots[i]local ruin=p~=0 and condOf(p)==0 and Town.ownerOf(p)~=2
if p==0 or ruin then
local j=(i-1)%36
local d=math.abs(2*(j//6)-5)+math.abs(2*(j%6)-5)+(i-1)//36*6
local s=(want==0 and d or want==2 and-d or math.abs(d-7))*4+hash(t.id,i,5)%7+(ruin and 60 or 0)
if not bs or s<bs then best,bs=i,s end
end
end
if best then return best end
if not grow(t)then return end
end
end
local function makeRoom(t)local h=S.st.hero
local best
for i=#t.plots,1,-1 do
local p=t.plots[i]local k=K.list[p&63]if k and k.cap>0 and stageOf(p)==OPEN and Town.ownerOf(p)==0 and not(h and h.home and h.home.town==t.id and h.home.plot==i)
and(not best or p&63<t.plots[best]&63)then best=i end
end
if not best then return end
S.st.outside=S.st.outside+numOf(t.plots[best])t.plots[best]=0
Town.touch(t)if S.People and h then S.People.closed(t,best)end
return best
end
function Town.build(t,kind,now,owner,at)
local k=K.list[kind]local i=at or pick(t,k)or k.cat~='home'and owner~=2 and makeRoom(t)if not i then return end
t.plots[i]=now and plot(kind,OPEN,0,owner or(k.pub and 1 or 0),4+hash(S.st.seed,t.id,i,61)%7)or plot(kind,BUILD,K.weeks(k),owner or(k.pub and 1 or 0))Town.touch(t)
return i
end
function Town.close(t,i,why)local k,p=Town.at(t,i)if k.cap>0 and numOf(p)>0 then S.st.outside=S.st.outside+numOf(p)end
t.plots[i]=plot(p&63,SHUT,0,Town.ownerOf(p),condOf(p))Town.touch(t)if S.Hero and S.st.hero then S.Hero.closed(t,i,why)end
end
function Town.settle(t,n)
local left=n
for i=1,#t.plots do
if left==0 then break end
local p=t.plots[i]local k=K.list[p&63]if k and k.cap>0 and stageOf(p)==OPEN and(Town.ownerOf(p)~=2 or k.cap>8)then
local add=k.cap-numOf(p)if add>left then add=left end
if add>0 then t.plots[i]=p+(add<<8);left=left-add end
end
end
S.st.outside=S.st.outside-(n-left)Town.touch(t)return n-left
end
function Town.leave(t,n)local left=n
for i=#t.plots,1,-1 do
if left==0 then break end
local p=t.plots[i]local k=K.list[p&63]if k and k.cap>0 and stageOf(p)==OPEN then
local out=numOf(p)if out>left then out=left end
if out>0 then t.plots[i]=p-(out<<8);left=left-out end
end
end
S.st.outside=S.st.outside+(n-left)Town.touch(t)end
local function wanted(t,k,pop)if k.id=='clinic'and t.projects and(t.projects.clinic or t.projects.gift)then pop=math.max(pop,k.pop)end
if k.cat=='home'or k.cat=='prod'then return nil end
if k.from>S.year()or pop<k.pop then return 0 end
if k.need=='rail'and not Town.rail(t)then return 0 end
if k.need=='water'and W.around(t,'w')==0 then return 0 end
local n=1+(k.per>0 and(pop-k.pop)//k.per or 0)return n>k.max and k.max or n
end
local function homeKind(t,pop)local top=pop<150 and 1 or pop<600 and 2 or pop<2000 and 3 or 4
if pop>=2500 and S.year()>=K.list[K.by.block].from then top=5 end
local r=hash(S.st.seed,t.id,Town.scan(t).cap,33)%10
local kind=r<5 and top or r<8 and top-1 or top-2
return kind<1 and 1 or kind,top
end
local function rebuild(t,kind)for low=1,kind-1 do
for i=#t.plots,1,-1 do
local p=t.plots[i]if p&63==low and stageOf(p)==OPEN and Town.ownerOf(p)==0 then
t.plots[i]=setCond(p-low+kind,S.st.hero and 10 or 4+hash(S.st.seed,t.id,i,61)%7)Town.touch(t)return true
end
end
end
end
local function spare(t,kind,home)local h=S.st.hero
for i=#t.plots,1,-1 do
local p=t.plots[i]if p&63==kind and stageOf(p)==OPEN and Town.ownerOf(p)~=2 and(not home or numOf(p)==0)and not(h and h.town==t.id and h.home and h.home.plot==i)then return i end
end
end
local function money(t,c,e)local id,pay=t.id,S.pay
local folk,biz,gov={id,'folk'},{id,'biz'},{id,'gov'}
if c.jobs==0 then return end
local TL=S.Towns
local pubE,prodE,tradeE=c.pub*e//c.jobs,c.prod*e//c.jobs,c.trade*e//c.jobs
local budget=e*500
if budget>t.folk then budget=t.folk>0 and t.folk or 0 end
local farmJobs=(c.n[K.by.farm]or 0)*K.list[K.by.farm].jobs+(c.n[K.by.fishery]or 0)*K.list[K.by.fishery].jobs
local food=farmJobs*e//c.jobs*1500
local eat=c.res*80
if eat>budget*2//5 then eat=budget*2//5 end
if food>eat then food=eat end
pay(folk,biz,food,'food')local reach=TL and TL.market(t)or 100
pay('world',biz,(prodE*1500-food)*reach//100,'export')pay(biz,folk,(e-pubE)*620,'wages')
pay(gov,folk,pubE*620,'wages')local ct=TL and TL.tax(t)or 10
pay(folk,gov,e*620*ct//100,'tax')pay(biz,gov,(prodE*400+tradeE*200)*ct//100,'tax')local sa=TL and TL.stateAcc and TL.stateAcc(t)if sa then pay(folk,sa,e*620*TL.ntax(t)//100,'state')end
budget=budget-food
local here=budget*13//20
if here>tradeE*2000 then here=tradeE*2000 end
here=here*(TL and TL.trade and TL.trade(t)or 100)//100
pay(folk,biz,here,'trade')pay(folk,'world',budget-here,'import')pay(gov,'world',c.halls*200,'upkeep')pay(biz,'world',c.shops*150,'upkeep')
if t.gov<0 then
if sa and TL.canLend(t,-t.gov)then pay(sa,gov,-t.gov,'subsidy')else pay('world',gov,-t.gov,'subsidy')end
end
if t.biz<0 then pay('world',biz,-t.biz,'credit');t.red=(t.red or 0)+1 end
local top=c.res*2500+100000
if t.gov>top then pay(gov,sa or'world',t.gov-top,'remit')end
top=c.jobs*3000+50000
if t.biz>top then pay(biz,'world',t.biz-top,'dividend')end
top=c.res*1500+10000
if t.folk>top then pay(folk,'world',t.folk-top,'savings')end
end
local function reopen(t,kind)for i=1,#t.plots do
local p=t.plots[i]if p&63==kind and stageOf(p)==SHUT and condOf(p)>=2 and Town.ownerOf(p)~=2 then
t.plots[i]=plot(kind,OPEN,0,Town.ownerOf(p),condOf(p)+1)Town.touch(t)return i
end
end
end
local function addHome(t,c,gen,room)local kind,top=homeKind(t,c.res+room)if not gen then
for low=top,1,-1 do if reopen(t,low)then return K.list[low].cap end end
if(c.up[kind]or 0)>0 then return end
end
local cost=Town.cost(t,K.list[kind])*3//5
if not gen and t.folk<cost then return end
local old,add=c.cap,0
local tight=c.free<=#t.plots//10 and#t.cells>=(t.id==1 and 4 or 2)if tight and rebuild(t,top)then add=Town.scan(t).cap-old
elseif not Town.build(t,kind,gen)then
if not rebuild(t,top)then return end
add=Town.scan(t).cap-old
elseif gen then add=K.list[kind].cap end
if not gen then S.pay({t.id,'folk'},'world',cost,'build')end
return add
end
function Town.week(t,gen)local changed=false
local lived=Town.scan(t).res>0 and not(S.Towns and S.Towns.gone(t))
for i=1,#t.plots do
local p=t.plots[i]local stage=p>>6&3
local own=S.st.self
if stage==BUILD and not(own and own.t==t.id and own.i==i and Town.ownerOf(p)==2)then
local left=numOf(p)-1
if left<=0 then
t.plots[i]=plot(p&63,OPEN,0,Town.ownerOf(p),10);changed=true
if Town.ownerOf(p)==2 then S.news({'01z','01z'},t.id)
elseif not gen then S.news({'01+','01+'},t.id,Town.pair(t),K.list[p&63].name)end
else t.plots[i]=p-256 end
Town.touch(t)elseif stage==SHUT and p&63>0 then
local n,cond,own=numOf(p)+1,condOf(p),Town.ownerOf(p)
if cond>0 and n>=12 then
t.plots[i]=plot(p&63,SHUT,0,own,cond-1);Town.touch(t)elseif cond==0 and n>=250 then
if own~=2 and lived then t.plots[i]=0;Town.touch(t)end
else t.plots[i]=p+256 end
end
end
local c=Town.scan(t)local w,e,j=Town.labour(t)t.emp=e
if not gen then money(t,c,e)end
if w>j then
local extra=w-j-(gen and 0 or w//20)if extra>0 then Town.leave(t,gen and extra*5//2 or extra*5//8+1);changed=true end
elseif j>w then
local need=(j-w)*5//2+1
local room=c.cap-c.res-(c.cap//12+2)local tries=0
while room<need and tries<(gen and 40 or 1)do
tries=tries+1
local add=addHome(t,c,gen,room)if not add then break end
room=room+add
c=Town.scan(t)changed=true
end
local come=need<room and need or room
if come<0 then come=0 end
come=come*(Town.pull and Town.pull(t)or 100)//100
if not gen and come>c.res//40+3 then come=c.res//40+3 end
if come>0 and Town.settle(t,come)>0 then changed=true end
end
c=Town.scan(t)if c.cap-c.res<c.cap//12+2 and addHome(t,c,gen,c.cap-c.res)then changed=true end
c=Town.scan(t)if not gen and c.cap-c.res>c.cap//4 and(S.st.day//7+t.id)%4==0 then
for kind=1,5 do
local i=(c.n[kind]or 0)>0 and spare(t,kind,true)
if i and c.cap-c.res-K.list[kind].cap>c.cap//5 then Town.close(t,i,'empty');changed=true;break end
end
end
if not gen and c.res>0 and not Town.has(t,'food')and(c.n[K.by.farm]or 0)+(c.up[K.by.farm]or 0)==0 then
if reopen(t,K.by.farm)or Town.build(t,K.by.farm)then changed=true end
end
local from,to=1,#K.list
if not gen then t.turn=t.turn%#K.list+1;from,to=t.turn,t.turn end
for kind=from,to do
local k=K.list[kind]local want=wanted(t,k,c.res)if want then
local open=c.n[kind]or 0
local all=open+(c.up[kind]or 0)if want>all then
local cost=Town.cost(t,k)
local who=k.pub and'gov'or'biz'if gen then
if Town.build(t,kind,true)then changed=true end
elseif reopen(t,kind)then
S.pay({t.id,who},'world',t[who]>cost//4 and cost//4 or 0,'repair');changed=true
elseif k.pub and t.gov>=cost//2 then
if Town.build(t,kind)then
S.pay('world',{t.id,'gov'},cost//2,'grant');S.pay({t.id,'gov'},'world',cost,'build');changed=true
end
elseif not k.pub and t[who]>=cost then
if Town.build(t,kind)then S.pay({t.id,who},'world',cost,'build');changed=true end
end
elseif open>0 and wanted(t,k,c.res*5//4)<open then
local i=spare(t,kind)if i then
Town.close(t,i,'few')if not gen then S.news({'01-','01-'},t.id,Town.pair(t),k.name)end
changed=true
end
end
c=Town.scan(t)end
end
return changed
end
function Town.year(t)local st=S.st
local h=st.hero
for i=1,#t.plots do
local p=t.plots[i]local k=K.list[p&63]if k and stageOf(p)==OPEN then
local cond,own=condOf(p),Town.ownerOf(p)local r=hash(st.seed,S.year(),t.id*1000+i,31)%100
local mine=own==2 or h and(h.home and h.home.town==t.id and h.home.plot==i or h.job and h.job.town==t.id and h.job.plot==i)local keep=k.pub and S.Civic and S.Civic.keep and S.Civic.keep(t,k)local wear=keep and S.clamp(60-keep*30//100,15,60)or 30
if Town.wear then wear=wear*Town.wear(t,i)//100 end
if r<wear and cond>1 then cond=cond-1
elseif r<6 and cond==1 and not mine and(Town.scan(t).n[p&63]or 0)>1 then Town.close(t,i,'worn');cond=nil end
if cond and own~=2 and cond<=6 and not(keep and keep<100)then
local who=k.pub and'gov'or k.cap>0 and'folk'or'biz'local step=Town.fix(t,i)
if t[who]>=step*6 then S.pay({t.id,who},'world',step*2,'repair');cond=cond+2 end
end
if cond and cond~=condOf(t.plots[i])then t.plots[i]=setCond(t.plots[i],cond);Town.touch(t)end
end
end
local r=hash(st.seed,S.year(),t.id,11)%100
local c=Town.scan(t)local pop=c.res
if r<12 then
local id=(pop>=3000 and S.year()>=1925)and'plant'or(pop>=900 or pop>=400 and Town.rail(t))and'factory'or pop>=100 and'workshop'or'farm'if id=='farm'and W.around(t,'p')==0 then return end
local built=Town.build(t,K.by[id])if not built and id~='farm'and id~='workshop'then
local low=K.by[id=='plant'and'factory'or'workshop']for i=#t.plots,1,-1 do
local p=t.plots[i]if not built and p&63==low and stageOf(p)==OPEN and Town.ownerOf(p)==0 and not(S.st.hero and S.st.hero.job and S.st.hero.job.town==t.id and S.st.hero.job.plot==i)then
t.plots[i]=setCond(p-low+K.by[id],10);Town.touch(t);built=true
end
end
end
if built then
S.pay({t.id,'biz'},'world',Town.cost(t,K.list[K.by[id]]),'build')S.news({'020','020'},t.id,Town.pair(t),K.list[K.by[id]].name)end
elseif r<18 then
local list={}for i=1,#t.plots do
local p=t.plots[i]local k=K.list[p&63]local feeds=(k and k.tags or''):find('food',1,true)and#Town.find(t,'food')<2
if k and k.cat=='prod'and stageOf(p)==OPEN and Town.ownerOf(p)~=2 and not feeds then list[#list+1]=i end
end
if#list>1 then
local i=list[hash(st.seed,S.year(),t.id,12)%#list+1]local k=Town.at(t,i)S.news({'021','021'},t.id,Town.pair(t),k.name)Town.close(t,i,'bust')end
end
end
function Town.found(t)
local seed=S.st.seed
local function h(n)return hash(seed,t.id,n,21)end
local plain,wood,hill,water=W.around(t,'p'),W.around(t,'f'),W.around(t,'h'),W.around(t,'w')local function put(id,n)for _=1,n do Town.build(t,K.by[id],true)end end
local r=t.rank
if r==4 then for _=1,3 do grow(t)end elseif r==3 then grow(t)end
if r==1 then
put('farm',plain>0 and 1+h(1)%5 or 1)if water>0 and h(2)%2==0 then put('fishery',1+h(4)%2)end
if wood>0 and h(3)%2==0 then put('sawmill',1)end
if h(5)%4==0 then put('workshop',1)end
elseif r==2 then
put('farm',1+h(3)%3);put('workshop',2+h(1)%4)if wood>0 then put('sawmill',1)end
if water>0 then put('fishery',1)end
if hill>0 and h(2)%2==0 then put('mine',1)end
if Town.rail(t)then put('factory',1+h(4)%2)end
elseif r==3 then
put('farm',h(3)%3);put('workshop',3+h(4)%4);put('factory',3+h(1)%4)if hill>0 and h(2)%2==0 then put('mine',1)end
else
put('workshop',6);put('factory',15+h(1)%4)end
for _=1,200 do if not Town.week(t,true)then break end end
for i=1,#t.plots do
if t.plots[i]==0 then
local r=hash(seed,t.id,i,62)%100
if r<(#t.plots>72 and 30 or 9)then
local kind=r%3==0 and K.by.workshop or 1+hash(seed,t.id,i,63)%2
t.plots[i]=plot(kind,SHUT,hash(seed,t.id,i,64)%11,0,r<4 and 0 or 1+r%4)end
end
end
Town.touch(t)if Town.scan(t).free<#t.plots//12 then
for i=1,#t.plots do
local p=t.plots[i]local k=K.list[p&63]local r=hash(seed,t.id,i,65)%100
if k and k.cap>0 and r<14 then
S.st.outside=S.st.outside+numOf(p)
t.plots[i]=r<5 and 0 or plot(p&63,SHUT,0,0,r<10 and 0 or 1+r%4)end
end
Town.touch(t)end
local c=Town.scan(t)t.folk,t.biz,t.gov=c.res*300,c.jobs*500,c.res*100
S.st.world=0;S.st.worldBig=-1
t.rank=nil
end
end
do
local S=Sim
local L,K,W,Town=S.L,S.K,S.W,S.Town
local Hero={}
S.Hero=Hero
local clamp=S.clamp
Hero.CAUSE={hunger={'022','022'},cold={'023','023'},ill={'024','024'},age={'025','025'},work={'026','026'},gloom={'027','027'},tired={'028','028'},
}function Hero.age()local h=S.st.hero;return h.age0+(S.st.day-h.day0)//336 end
function Hero.top()local a=Hero.age()local top=a<=50 and 100 or clamp(100-(a-50)*3//2,30,100)if S.BodyParts and S.BodyParts.get(S.st.hero,'lungs')>=1 and top>90 then top=90 end
return top
end
function Hero.town()return S.st.towns[S.st.hero.town]end
function Hero.fx(fx,why)local h=S.st.hero
for k,d in pairs(fx)do
local top=k=='health'and Hero.top()or 100
if k=='health'and d<0 and S.st.level==1 and d>-100 then d=-math.max(1,-d*3//4)end
local v=clamp(h[k]+d,0,top)
if k=='health'and v<h.health then
why=why or'ill'h.hurt[why]=(h.hurt[why]or 0)+h.health-v
if S.Legacy then S.Legacy.loss(h,why,h.health-v)end
end
h[k]=v
end
end
Hero.POINTS,Hero.TOP=24,7
Hero.STATS={{{'029','029'},{'02A','02A'}},
{{'02B','02B'},{'02C','02C'}},{{'02D','02D'},{'02E','02E'}},{{'02F','02F'},{'02G','02G'}},{{'02H','02H'},{'02I','02I'}},
{{'02J','02J'},{'02K','02K'}},}function Hero.marked()local h=S.st.hero
local tr=h.traits
if not tr or h.shifts>=156 then return 0 end
return((tr.scar and(h.dress or 0)<=50)and 15 or 0)+(tr.record and 15 or 0)+((S.BodyParts and S.BodyParts.works(h,'ears')>=2 and not(h.things and h.things[16]))and 10 or 0)
end
function Hero.q(i)local h=S.st.hero;return(h.stats and h.stats[i]or 4)-4 end
function Hero.tire(n,heavy)if n<=0 then return n end
local d=Hero.q(2)+(heavy and Hero.q(1)or 0)local h=S.st.hero
if heavy and S.BodyParts.works(h,'legs')>=1 and not(h.things and h.things[15])then n=n*3//2 end
return math.max(1,n*(10-d)//10)end
function Hero.name(h)h=h or S.st.hero
if h.name then return h.name end
if not h.n then return L(-149)end
return S.People.name({f=h.sex==2,n=h.n,s=h.s})end
function Hero.new(town,who)local st=S.st
st.day=84
who=who or{}local h={town=town,age0=who.age or 17,day0=st.day,cash=300,bank=0,health=100,energy=100,food=80,
mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[town]=true},shifts=0,hurt={},sex=who.sex or 1,n=who.n,s=who.s,name=who.name,look=who.look,stats=who.stats or{4,4,4,4,4,4},traits={}}st.hero=h
if h.health>Hero.top()then h.health=Hero.top()end
if S.People then S.People.family(h,st.towns[town])end
return h
end
function Hero.rumour(t)local best,room
for _,r in ipairs(W.roadsOf(t.id))do
local q=S.st.towns[r[1]==t.id and r[2]or r[1]]local w,_,j=Town.labour(q)local n=j-w+#Hero.vacancies(q)if n>(room or 0)then best,room=q,n end
end
return best
end
local TSHARE={60,25,10,5}local function posts(k,tier)local sum=0
for c in k.tiers:gmatch('%d')do sum=sum+TSHARE[tonumber(c)]end
local n=k.jobs*TSHARE[tier]//sum
return n>0 and n or 1
end
function Hero.pay(t,tier,plot)local n=Town.wage(t,K.tier[tier].pay)
if plot and S.Work and S.Work.payPct then n=n*S.Work.payPct(t,plot,tier)//100 end
return n
end
function Hero.post(h)local of=S.st.civ and S.st.civ.of
if of and S.st.towns[of.c]then return S.F(L(-150),Town.name(S.st.towns[of.c]))end
return h.job and S.T(K.tier[h.job.tier].name)
end
function Hero.works(h)return h.job~=nil or(S.st.civ and S.st.civ.of)~=nil end
function Hero.leads(t,most)local st,reach,list=S.st,W.reach(t.id),{}for id,q in ipairs(st.towns)do
if id~=t.id and reach[id]then
local vac=Hero.vacancies(q)if#vac>0 then list[#list+1]={id=id,n=#vac,mins=reach[id],vac=vac}end
end
end
table.sort(list,function(a,c)if a.n~=c.n then return a.n>c.n end return a.id<c.id end)for n=#list,most+1,-1 do list[n]=nil end
for _,e in ipairs(list)do
for _,v in ipairs(e.vac)do if not Hero.unfit(v.tier,st.towns[e.id],v.plot)and(not e.best or v.tier>e.best.tier)then e.best=v end end
e.best,e.vac=e.best or e.vac[1],nil
end
return list
end
function Hero.vacancies(t)local st,out=S.st,{}local c=Town.scan(t)if c.vacWeek==st.day//7 then return c.vac end
c.vac,c.vacWeek=out,st.day//7
local w,_,j=Town.labour(t)local week=st.day//7
for i=1,#t.plots do
if Town.isOpen(t,i)then
local k=Town.at(t,i)if k.jobs>0 then
for c in k.tiers:gmatch('%d')do
local tier=tonumber(c)local chance=tier==4 and 2+posts(k,tier)//2 or 4+posts(k,tier)*(j>w and 6 or 2)if chance>90 then chance=90 end
if S.hash(st.seed,week,t.id*1000+i,tier)%100<chance then out[#out+1]={plot=i,tier=tier}end
end
end
end
end
return out
end
local SERVE,SERVE_SKILL=8*336,50
function Hero.unfit(tier,t,plot)local h,q=S.st.hero,K.tier[tier]if h.edu<q.edu then
local job=h.job
local own=t and job and job.town==t.id and job.plot==plot
if not(own and q.edu==h.edu+1 and S.st.day-job.since>=SERVE and h.skill>=SERVE_SKILL)then
return S.F(own and q.edu==h.edu+1 and L(-151)or L(-152),S.T(K.edu[q.edu+1]))
end
end
if h.skill<q.skill then return S.F(L(-153),q.skill,h.skill)end
end
function Hero.hire(t,i,tier)local h=S.st.hero
h.job={town=t.id,plot=i,tier=tier,since=S.st.day,due=0,miss=0,asked=0}if S.Bio then S.Bio.post(h)end
end
function Hero.tax(t,due)local TL=S.Towns
if not(TL and TL.ntax)then return 0,0 end
local sa=TL.stateAcc(t)return due*TL.tax(t)//100,sa and due*TL.ntax(t)//100 or 0,sa
end
function Hero.wage(t,plot,due)S.pay({t.id,select(1,Town.at(t,plot)).pub and'gov'or'biz'},'hero',due,'wages')
local c,n,sa=Hero.tax(t,due)S.pay('hero',{t.id,'gov'},c,'tax')if sa then S.pay('hero',sa,n,'state')end
return due-c-n,c+n
end
function Hero.lose(pair)local h=S.st.hero
if h.job and h.job.due>0 then Hero.wage(S.st.towns[h.job.town],h.job.plot,h.job.due)end
h.job=nil
S.news(pair,h.town)S.note(S.T(pair))end
function Hero.closed(t,i,why)local h=S.st.hero
if h.job and h.job.town==t.id and h.job.plot==i then
Hero.lose({'02Q','02Q'})if S.Echo then S.Echo.push('tl_shut',{})end
end
if h.home and h.home.town==t.id and h.home.plot==i then h.home=nil end
if S.People then S.People.closed(t,i)end
end
local function weekEnd(h)local st=S.st
local job=h.job
if job then
local t=st.towns[job.town]if job.due>0 then
local net,tax=Hero.wage(t,job.plot,job.due)
S.news({'02R','02R'},h.town,S.money(net),S.money(tax))job.due=0
end
if job.miss>=3 then Hero.lose({'02S','02S'})else job.miss=0 end
end
end
local function weekStart(h)local st=S.st
local home=h.home
local sum=0
for _,t in ipairs(st.towns)do
for i=1,#t.plots do
local p=t.plots[i]if p>>16&3==2 and p&63>0 and not(home and home.town==t.id and home.plot==i)then
local y=Town.yield(t,i)local who=K.list[p&63].cap>0 and'folk'or'biz'
if y>0 and t[who]>=y then S.pay({t.id,who},'hero',y,'profit');sum=sum+y end
end
end
end
if sum>0 then S.news({'02T','02T'},h.town,S.money(sum))end
if home and home.flat then
local t=st.towns[home.town]
if Town.at(t,home.plot)then S.pay('hero',{t.id,'biz'},math.min(h.cash,S.A.flatFee(t,home.plot,home.flat)),'rent')else h.home=nil end
end
if home and home.rent then
local t=st.towns[home.town]local rent=Town.rent(t,(Town.at(t,home.plot)),home.plot)if h.cash>=rent then
S.pay('hero',{t.id,'biz'},rent,'rent');home.owe=0
if home.town~=h.town then S.news({'02U','02U'},0,Town.pair(t),S.money(rent))end
else
home.owe=(home.owe or 0)+1
if home.owe>=2 then
h.home=nil
S.news({'02V','02V'},h.town)else
S.news({'02W','02W'},h.town)
end
end
end
h.tried={}home=h.home
if home and home.town==h.town then
local t=st.towns[home.town]local sum=S.winter()and 70 or 40
if h.cash>=sum then S.pay('hero',{t.id,'biz'},sum,'keep')else
Hero.fx({clean=-20,mood=-8})S.news(S.winter()and{'02X','02X'}or{'02Y','02Y'},h.town)
end
end
if(h.dress or 0)>0 then h.dress=h.dress-1 end
end
function Hero.night(where)local st,h=S.st,S.st.hero
if h.prom and S.Secret then S.Secret.arrival()end
local indoors=where~='street'local health0=h.health
local wd=S.weekday()if h.job and wd<=6 and h.did.shift~=st.day and not h.ill then h.job.miss=h.job.miss+1 end
local meals=0
while meals<2 and h.stock>0 and h.food<=75 do h.stock=h.stock-1;h.food=clamp(h.food+35,0,100);meals=meals+1 end
Hero.fx({food=-40,mood=-2,clean=-10})if where=='home'and h.clean<60 then h.clean=60 end
h.energy=where=='street'and(S.winter()and 40 or 60)or where=='friend'and 90 or 100
if h.food<=0 then
Hero.fx({health=-5,mood=-5},'hunger')S.news({'02Z','02Z'},h.town)elseif h.food<30 then
S.news({'02a','02a'},h.town)
end
if where=='street'then
Hero.fx({health=S.winter()and-6 or-2,mood=-6},'cold')S.news(S.winter()and{'02b','02b'}or{'02c','02c'},h.town)
end
if h.traits and h.traits.shell then Hero.fx({mood=-1})end
if h.mood<15 then Hero.fx({health=-1},'gloom')end
local ill=h.ill
if ill then
ill.days=ill.days+1
if ill.sev==1 then
Hero.fx({health=-2},'ill')if indoors and h.food>0 and ill.days>=ill.len then
h.ill=nil
S.news({'02d','02d'},h.town)
elseif ill.days>ill.len+3 and S.rnd(100)<=15 then
ill.sev=2
S.news({'02e','02e'},h.town)end
else
Hero.fx({health=-4},'ill')local recover=3
if st.level~=3 and not Town.has(Hero.town(),'heal2')then
recover=recover+(st.level==1 and 3 or 1)+math.max(0,Hero.q(2))//2
end
if indoors and h.food>=40 and S.rnd(100)<=recover then
ill.sev,ill.len=1,ill.days+5
S.news({'02f','02f'},h.town)
end
end
if h.energy>60 then h.energy=60 end
else
local odds=4
if h.food<30 then odds=odds*2 end
if where=='street'and S.winter()then odds=odds*4 end
if h.clean<20 then odds=odds*2 end
if Hero.age()>60 then odds=odds*2 end
odds=odds*(8-Hero.q(6))//8
if S.BodyParts.get(h,'lungs')>=1 then odds=odds*(S.BodyParts.get(h,'lungs')+1)end
if S.rnd(1000)<=S.risk(odds)then
h.ill={sev=1,days=0,len=4+S.rnd(4)}S.news({'02g','02g'},h.town)elseif indoors and h.food>=40 then Hero.fx({health=2})end
end
if h.health>Hero.top()then h.health=Hero.top()end
st.day,st.min=st.day+1,0
h.lostDay=health0-h.health
local day=st.day
if day%7==6 then weekEnd(h)end
if day%7==0 then weekStart(h)end
for id,t in ipairs(st.towns)do if id%7==day%7 then Town.week(t)end end
if day%336==0 then Hero.newYear()end
if S.People then S.People.day()end
if day%7==0 then S.fire('week')end
S.fire('night',where)for k,v in pairs(h.hurt)do h.hurt[k]=v-(v+9)//10 end
if h.health<=0 then Hero.die()end
end
function Hero.newYear()local st,h=S.st,S.st.hero
for _,t in ipairs(st.towns)do Town.year(t)end
if h.bank>0 then
S.pay('world','bank',h.bank//50,'interest')
end
local a=Hero.age()if a>=60 then
local odds=(a-58)*(a-58)//4
if S.rnd(1000)<=S.risk(odds)then h.health=0;h.hurt={age=100}end
end
if S.People then S.People.year()end
S.fire('year')S.news({'02h','02h'},0,S.year(),a)
end
function Hero.die()local h=S.st.hero
if h.dead then return end
local cause,most='ill',0
for k,v in pairs(h.hurt)do if v>most then cause,most=k,v end end
h.dead={cause=cause,age=Hero.age(),day=S.st.day,town=h.town}end
end
do
local S=Sim
local L,F=S.L,S.F
local Hero=S.Hero
local Body={}S.BodyParts=Body
local PARTS={{id='eyes',n={'02i','02i'},lv={{'02j','02j'},{'02k','02k'},{'02l','02l'},{'02m','02m'}},st={{},{},{6,2},{6,3}},aid={2,{'02n','02n'}}},{id='ears',n={'02o','02o'},lv={{'02p','02p'},{'02q','02q'},{'02r','02r'}},st={{},{},{}},aid={2,{'02s','02s'}}},
{id='arms',n={'02t','02t'},lv={{'02u','02u'},{'02v','02v'},{'02w','02w'}},st={{},{3,1},{1,2,3,2}},aid={2,{'02x','02x'}}},{id='legs',n={'02y','02y'},lv={{'02u','02u'},{'02z','02z'},{'02+','02+'}},st={{},{3,1},{3,2,2,1}},aid={2,{'02-','02-'}}},
{id='back',n={'030','030'},lv={{'031','031'},{'032','032'}},st={{},{}}},{id='lungs',n={'033','033'},lv={{'02u','02u'},{'034','034'},{'035','035'}},st={{},{},{2,1}}},
{id='heart',n={'036','036'},lv={{'037','037'},{'038','038'}},st={{},{}}},{id='stomach',n={'039','039'},lv={{'03A','03A'},{'03B','03B'}},st={{},{}}},{id='appendix',n={'03C','03C'},lv={{'03D','03D'},{'03E','03E'}},st={{},{}}},
}local BY={}for i,p in ipairs(PARTS)do BY[p.id]=p end
Body.PARTS=PARTS
Body.AIL={heart='heart',tb='lungs',ulcer='stomach',back='back',copd='lungs',sugar='blood',tumor='any'}local function rec(h)h=h or S.st.hero
local b=h.body
if not b then b={};h.body=b end
h.aid=h.aid or{}
local t=h.traits
if t and(t.blind or t.eye or t.leg or t.arm or t.lame or t.deaf or t.lungs)then
if t.blind then b.eyes=3 elseif t.eye then b.eyes=math.max(b.eyes or 0,2)end
if t.leg then b.legs=2;if t.leg==2 then h.aid.legs=true end elseif t.lame then b.legs=math.max(b.legs or 0,1)end
if t.arm then b.arms=2;if t.arm==2 then h.aid.arms=true end end
if t.deaf then b.ears=2 end
if t.lungs then b.lungs=math.max(b.lungs or 0,1)end
t.blind,t.eye,t.leg,t.arm,t.lame,t.deaf,t.lungs=nil,nil,nil,nil,nil,nil,nil
end
return b
end
Body.rec=rec
local function part(id)return BY[id]end
function Body.get(h,id)return rec(h)[id]or 0 end
function Body.works(h,id)local v=Body.get(h,id)local p=part(id)if v>0 and p.aid and h.aid and h.aid[id]and v<=p.aid[1]then return 0 end
return v
end
function Body.set(h,id,lv,cure)local b=rec(h)local old=b[id]or 0
if lv==old or(lv<old and not cure)then return false end
local p=part(id)local st=p.st
for _,s in ipairs({{st[old+1],1},{st[lv+1],-1}})do
local d=s[1]for i=1,#d,2 do h.stats[d[i]]=S.clamp(h.stats[d[i]]+s[2]*d[i+1],1,10)end
end
b[id]=lv>0 and lv or nil
if h.aid and h.aid[id]then
local p2=part(id)if p2.aid and old>0 and old<=p2.aid[1]then local d=st[old+1];for i=1,#d,2 do h.stats[d[i]]=S.clamp(h.stats[d[i]]-d[i+1],1,10)end end
if lv>(p2.aid and p2.aid[1]or 0)or lv<old then h.aid[id]=nil
else local d=st[lv+1];for i=1,#d,2 do h.stats[d[i]]=S.clamp(h.stats[d[i]]+d[i+1],1,10)end end
end
return true
end
function Body.give(h,id)rec(h)if h.aid[id]then return end
h.aid[id]=true
local p,v=part(id),Body.get(h,id)
if p.aid and v>0 and v<=p.aid[1]then
local d=p.st[v+1]for i=1,#d,2 do h.stats[d[i]]=S.clamp(h.stats[d[i]]+d[i+1],1,10)end
end
end
function Body.name(id)return part(id).n end
function Body.word(h,id)local p=part(id);return p.lv[Body.get(h,id)+1]end
local NO={see={'03F','03F'},hear={'03G','03G'},
arm={'03H','03H'},leg={'03I','03I'},back={'03J','03J'},lungs={'03K','03K'},heart={'03L','03L'},
}local function no(k)return S.T(NO[k])end
function Body.able(h,what)h=h or S.st.hero
local eyes,ears,arms,legs=Body.works(h,'eyes'),Body.works(h,'ears'),Body.works(h,'arms'),Body.works(h,'legs')if what=='see'then return eyes>=3 and no('see')or nil
elseif what=='hear'then return ears>=2 and no('hear')or nil
elseif what=='drive'then
if eyes==1 or eyes>=3 then return no('see')end
if arms>=2 then return no('arm')end
if legs>=2 then return no('leg')end
elseif what=='cycle'then
if eyes>=3 then return no('see')end
if legs>=1 then return no('leg')end
elseif what=='heavy'then
if eyes>=3 then return no('see')end
if arms>=2 then return no('arm')end
if legs>=2 then return no('leg')end
elseif what=='stand'then return legs>=2 and no('leg')or nil
elseif what=='army'then
if Body.get(h,'eyes')>=2 then return no('see')end
if ears>=2 then return no('hear')end
if arms>=1 then return no('arm')end
if legs>=1 then return no('leg')end
if Body.get(h,'lungs')>=2 then return no('lungs')end
if Body.get(h,'heart')>=1 then return no('heart')end
elseif what=='fight'then
if Body.get(h,'eyes')>=2 then return no('see')end
if arms>=1 then return no('arm')end
if legs>=1 then return no('leg')end
if Body.get(h,'heart')>=1 then return no('heart')end
end
end
function Body.marked(h)rec(h)for _,id in ipairs({'eyes','ears','arms','legs'})do if Body.works(h,id)>=(id=='eyes'and 2 or 1)then return true end end
return false
end
function Body.lines(h)local out={}for _,p in ipairs(PARTS)do
local id=p.id
local v=Body.get(h,id)local w=S.T(p.lv[v+1])if v>0 and p.aid and h.aid and h.aid[id]then w=w..' ('..S.T(p.aid[2])..')'end
out[#out+1]={S.T(p.n),w,v>0}end
return out
end
local WHAT={{'drive',{'03M','03M'}},{'cycle',{'03N','03N'}},{'heavy',{'03O','03O'}},
{'army',{'03P','03P'}},{'fight',{'03Q','03Q'}},{'see',{'03R','03R'}}}function Body.closed(h)local out={}for _,w in ipairs(WHAT)do if Body.able(h,w[1])then out[#out+1]=S.T(w[2])end end
return table.concat(out,', ')
end
local function chance(n)return S.rnd(1000)<=n end
local DUST={mine=true,plant=true,factory=true,sawmill=true}S.on('year',function()local h=S.st and S.st.hero
if not h or h.dead then return end
local a=Hero.age()local news=function(p)S.news(p,0)end
if a>=40 and Body.get(h,'eyes')==0 and chance(a>=55 and 120 or 60)then
Body.set(h,'eyes',1);news({'03S','03S'})end
if a>=60 and Body.get(h,'ears')==0 and chance(a>=72 and 90 or 40)then
Body.set(h,'ears',1);news({'03T','03T'})end
local job=h.job
local k=job and S.Town.at(S.st.towns[job.town],job.plot)local dusty=k and DUST[k.id]
if a>=45 and Body.get(h,'lungs')<2 and chance((dusty and 25 or 4)*(Body.get(h,'lungs')+1))then
Body.set(h,'lungs',2);news({'03U','03U'})
end
end)S.on('week',function()local h=S.st and S.st.hero
if not h or h.dead or h.ill or h.jail or not S.winter()then return end
local a,lungs=Hero.age(),Body.get(h,'lungs')local odds=3*(lungs+1)*(a>=65 and 4 or a<=5 and 2 or 1)*(h.home and 1 or 3)if S.rnd(10000)>odds then return end
h.ill={sev=2,days=0,len=10,k='pneu'}Hero.fx({health=-math.min(12,math.max(0,h.health-10))},'ill')S.news({'03V','03V'},0)if lungs==0 and S.rnd(10)==1 then Body.set(h,'lungs',1)end
end)function Body.aids(b,t)local h=S.st.hero
for _,a in ipairs({{'eyes',1,300,{'03W','03W'}},{'ears',2,400,{'03X','03X'}}})do
local id=a[1]local v=Body.get(h,id)if v>=1 and v<=a[2]and not(h.aid and h.aid[id])then
local sum=S.px(a[3])b[#b+1]={'b',S.T(a[4]),function()if h.cash<sum then return S.note(L(-226))end
S.pay('hero',{t.id,'biz'},sum,'care')Body.give(h,id)S.note(id=='eyes'and L(-227)
or L(-228))end,S.money(sum),h.cash<sum and L(-226)or nil}end
end
end
function Body.PARTS_WORD(id,lv)
local p=BY[id]return{p.n[1]..': '..p.lv[lv+1][1],p.n[2]..': '..p.lv[lv+1][2]}end
end
do
local S=Sim
local L,F,Hero,Town=S.L,S.F,S.Hero,S.Town
local clamp,min,max=S.clamp,math.min,math.max
local Self={}S.Self=Self
local OPP={honest='crook',crook='honest',kind='cruel',cruel='kind',brave='coward',coward='brave',generous='greedy',greedy='generous',
diligent='lazy',lazy='diligent',careful='reckless',reckless='careful',loyal='faithless',faithless='loyal',modest='vain',vain='modest'}Self.OPP=OPP
function Self.mark(k,n)local h=S.st and S.st.hero
if not h or not OPP[k]then return end
h.trail=h.trail or{}h.trail[k]=(h.trail[k]or 0)+(n or 1)
Self.touch()if S.Legacy then S.Legacy.deed(h,k,n or 1)end
if(k=='crook'or k=='cruel')and(n or 1)>0 then h.shame=h.town end
end
function Self.good()return Self.trail('kind')+Self.trail('generous')end
local FAR=10
function Self.far(town)local h=S.st.hero
local o=h.shame and S.st.towns[h.shame]
if not(o and town)then return h.shame~=nil end
if S.W.natOf(o)~=S.W.natOf(town)then return true end
return S.W.dist(o.cells[1],town.cells[1])>=FAR
end
S.on('night',function()local h=S.st and S.st.hero
if h and not h.dead and not(h.arr and h.arr[1]==h.town)then h.arr={h.town,S.st.day}end
end)function Self.trail(k)local t=S.st.hero.trail or{};return(t[k]or 0)-(t[OPP[k]]or 0)end
function Self.assets(h)h=h or S.st.hero
local out={{'cash',h.cash},{'bank',h.bank}}for _,t in pairs(S.st.towns)do
if t.plots then
for i=1,#t.plots do
if t.plots[i]>>16&3==2 then
local k=Town.at(t,i)local kind=h.home and h.home.own and h.home.town==t.id and h.home.plot==i and'home'or S.Biz and S.Biz.of and S.Biz.of(t,i)and'biz'or k and'house'or'plot'out[#out+1]={kind,Town.price(t,i),t.id,i}end
end
end
end
if S.Things and S.Things.worth then local v,n=S.Things.worth();if n>0 then out[#out+1]={'car',v}end end
if S.Money and S.Money.papers then local v=S.Money.papers();if v>0 then out[#out+1]={'paper',v}end end
return out
end
local function wealth(h)local w=0
for _,a in ipairs(Self.assets(h))do w=w+a[2]end
local px=S.st.px or 10000
return w//100*10000//px
end
Self.wealth=wealth
local wc={}function Self.class(h)h=h or S.st.hero
if wc.day~=S.st.day or wc.cash~=h.cash or wc.bank~=h.bank or wc.h~=h then wc.day,wc.cash,wc.bank,wc.h,wc.w=S.st.day,h.cash,h.bank,h,wealth(h)end
local w=wc.w
return w<20 and 1 or w<150 and 2 or w<2000 and 3 or w<10000 and 4 or 5
end
local cache={day=-1}function Self.tags(h)h=h or S.st.hero
local st=S.st
if cache.day==st.day and cache.h==h and cache.cash==h.cash then return cache.t end
local t,BP={},S.BodyParts
local cl=Self.class(h)t.destitute,t.poor,t.rich,t.wealthy=cl==1,cl<=2,cl==5,cl>=4
local job=h.job
t.jobless=not Hero.works(h)t.worker=job and job.tier==1 or false
t.clerk=job and job.tier==2 or false
t.boss=job and job.tier>=3 or false
t.mayor=st.civ and st.civ.of~=nil or false
t.owner=h.home and h.home.own or false
t.tenant=h.home and not h.home.own and not h.home.kin or false
t.homeless=not h.home
t.educated=(h.edu or 0)>=2
t.unschooled=(h.edu or 0)==0
local fm=h.fame and h.fame[h.town]or 0
t.famous,t.unknown,t.notorious=fm>=50,fm<10 and fm>-10,fm<=-30
local tr=h.traits or{}t.record,t.foreign,t.veteran,t.scarred,t.shell=tr.record and true or false,tr.foreign and true or false,(st.mil and st.mil.vet)and true or false,tr.scar and true or false,tr.shell and true or false
if BP then
t.lame=BP.works(h,'legs')>=1
t.blind=BP.get(h,'eyes')>=3
t.deaf=BP.works(h,'ears')>=2
t.maimed=BP.marked(h)end
t.sick=h.ill~=nil or h.inj~=nil
t.indebted=S.Money and S.Money.owed and S.Money.owed()>0 or false
local a=Hero.age()t.young,t.old=a<25,a>=60
t.woman=h.sex==2
local married,kids=false,false
for _,p in ipairs(h.pp or{})do if p.mate then married=true end end
kids=st.fam and st.fam.kids and#st.fam.kids>0 or false
t.married,t.parent=married,kids
local q=Hero.q
t.strong,t.weak=q(1)>=2,q(1)<=-2
t.sharp,t.slow=q(4)>=2,q(4)<=-2
t.charming,t.plain=q(5)>=2,q(5)<=-2
t.lucky,t.unlucky=q(6)>=2,q(6)<=-2
t.dirty=(h.clean or 50)<30
t.dressed=(h.dress or 0)>50
for _,k in ipairs({'honest','kind','brave','generous','diligent','careful','loyal','modest'})do
local v=Self.trail(k)t[k],t[OPP[k]]=v>=2,v<=-2
end
if S.Perks then for k in pairs(h.perks or{})do t['pk_'..k]=true end end
local tm=h.tm and h.tm.have
if tm then for k in pairs(tm)do t['te_'..k]=true end end
cache.day,cache.h,cache.cash,cache.t=st.day,h,h.cash,t
return t
end
function Self.is(tag)return Self.tags()[tag]and true or false end
function Self.touch()cache.day=-1;wc.day=-1 end
local function forget()cache.day,cache.h,cache.t=-1,nil,nil;wc.day,wc.h=-1,nil end
S.on('begin',forget);S.on('load',forget)function Self.regardParts(town)local h=S.st.hero
local t=Self.tags(h)local out={}local function add(n,w)if n~=0 then out[#out+1]={n,w}end end
local cl=Self.class(h)local young=Hero.age()<25
add(cl==1 and(young and-1 or-2)or cl==2 and(young and 0 or-1)or cl==4 and 1 or cl==5 and 2 or 0,L(-229))add(t.mayor and 2 or t.boss and 1 or t.worker and-1 or(t.jobless and not young and cl<=2)and-1 or 0,L(-230))
add((h.edu or 0)>=3 and 1 or 0,L(-231))local fm=town and h.fame and h.fame[town.id]or 0
add(fm>=80 and 2 or fm>=50 and 1 or fm<=-30 and-2 or fm<=-10 and-1 or 0,L(-232))local far,good=Self.far(town),Self.good()local old=(h.traits or{}).recDay and S.st.day-h.traits.recDay>=5*336 and good>=3
add(t.record and((far or old)and-1 or-2)or 0,(far or old)and L(-233)or L(-234))add(t.foreign and-1 or 0,L(-235))add((t.dirty and-1 or 0)+(t.dressed and 1 or 0)+(t.scarred and-1 or 0),L(-236))
add(t.charming and 1 or t.plain and-1 or 0,L(-237))add((t.blind or t.maimed)and cl<=3 and-1 or 0,L(-238))add(t.honest and 1 or t.crook and not far and-1 or 0,L(-239))add(town and h.arr and h.arr[1]==town.id and S.st.day-h.arr[2]>=10*336 and 1 or 0,L(-240))
add(good>=6 and 1 or 0,L(-241))return out
end
function Self.regard(town)local n=0
for _,p in ipairs(Self.regardParts(town or Hero.town()))do n=n+p[1]end
return clamp(n,-3,3)end
function Self.meetWord(r)local i=clamp(r,-3,3)+4
return(L(-242)):match(('[^|]*|'):rep(i-1)..'([^|]*)')
end
function Self.lean(town)return 100+Self.regard(town)*15 end
function Self.fame(id,n)local h=S.st.hero
h.fame=h.fame or{}local t=S.st.towns[id]if n>0 and t then n=max(1,n*Self.lean(t)//100)end
h.fame[id]=clamp((h.fame[id]or 0)+n,-100,100)Self.touch()return h.fame[id]
end
local function value(k,h)if k=='age'then return Hero.age()elseif k=='regard'then return Self.regard()elseif k=='class'then return Self.class(h)elseif k=='fame'then return h.fame and h.fame[h.town]or 0
elseif k=='edu'then return h.edu or 0 elseif k=='tier'then return h.job and h.job.tier or 0
elseif k=='cash'then Self.class(h);return wc.w
elseif k:sub(1,6)=='trail.'then return Self.trail(k:sub(7))elseif k:sub(1,2)=='n.'then return S.Check.n(k:sub(3))elseif k:sub(1,3)=='sk.'then return S.Check.sk(k:sub(4))elseif k:sub(1,4)=='rep.'then return S.Rep and S.Rep.get(k:sub(5))or 0
elseif k=='yrs'then return h.arr and h.arr[1]==h.town and(S.st.day-h.arr[2])//336 or 0
elseif k=='skill'then return h.skill or 0
elseif k=='kids'then return S.st.fam and S.st.fam.kids and#S.st.fam.kids or 0
elseif k:match('^s%d$')then return h.stats[tonumber(k:sub(2))]or 0 end
return 0
end
local function term(s,h,t)local k,op,n=s:match('^([%w%.]+)([<>=]+)(%-?%d+)$')if k then
local v,m=value(k,h),tonumber(n)if op=='>='then return v>=m elseif op=='<='then return v<=m elseif op=='>'then return v>m elseif op=='<'then return v<m end
return v==m
end
if s:sub(1,1)=='!'then return not t[s:sub(2)]end
return t[s]and true or false
end
function Self.match(rule)if not rule or rule==''then return true end
local h=S.st.hero
local t=Self.tags(h)for s in rule:gmatch('%S+')do if not term(s,h,t)then return false end end
return true
end
function Self.weight(rule)if not rule or rule==''then return 100 end
local w=100
for part in rule:gmatch('%S+')do
local cond,pct=part:match('^(.-):(%d+)$')if cond and Self.match((cond:gsub('&',' ')))then w=w*tonumber(pct)//100 end
end
return w
end
local AFF=S.data(12705,0,95,{b_dog=1,b_gas=2,b_river=3,b_mush=4,b_roof=5,b_bone=6,house_mice=7,house_wall=8,house_leak=9,house_guests=10,house_lodger=11,house_orchard=12,h_mice=13,h_wall=14,h_leak=15,h_guests=16,req_1=17,req_2=18,req_3=19,req_4=20,req_5=21,req_6=22,pal_fish=23,pal_drink=24,pal_blood=25,pal_alibi=26,pal_money=27,pal_wed=28,pal_bet=29,pal_word=30,pal_home=31,wk_1=32,wk_2=33,wk_3=34,wk_4=35,wk_5=36,wk_6=37,wk_7=38,wk_8=39,wk_9=40,wj_1=41,wj_2=42,wj_3=43,wj_4=44,clash_3=45,clash_4=46,clash_5=47,clash_6=48,clash_7=49,clash_8=50,en_10=51,en_11=52,en_12=53,en_13=54,en_14=55,en_15=56,en_16=57,en_17=58,en_18=59,en_19=60,en_20=61,en_21=62,s_blind=63,s_lame=64,s_deaf=65,s_rich=66,s_ball=67,s_bread=68,s_shoes=69,s_papers=70,s_record=71,s_trusted=72,s_fence=73,s_seat=74,s_vet=75,s_scar=76,s_famous=77,s_notor=78,s_letters=79,s_lecture=80,s_woman=81,s_young=82,s_kids=83,s_spouse=84,s_owed=85,s_night=86,d_wallet=87,d_old=88,d_class=89,q_debtor=90,fk_fire=91,fk_sign=92,fk_med=93,fk_card=94,fk_door=95})Self.AFF=AFF
function Self.choose(list,kind)if not list or#list==0 then return nil end
local sum,ws=0,{}for i,id in ipairs(list)do
local w=Self.weight(AFF:get(kind and kind..'_'..id or tostring(id)))ws[i]=w;sum=sum+w
end
if sum<=0 then return nil end
local r=S.rnd(sum)
for i,w in ipairs(ws)do r=r-w;if r<=0 then return list[i]end end
return list[#list]end
function Self.need(need)if not need then return end
local h=S.st.hero
if need.body and S.BodyParts then local no=S.BodyParts.able(h,need.body);if no then return no end end
if need.edu and(h.edu or 0)<need.edu then return F(L(-152),S.T(S.K.edu[need.edu+1]))end
if need.regard and Self.regard()<need.regard then return need.why and S.T(need.why)or L(-243)end
if need.rule and not Self.match(need.rule)then return need.why and S.T(need.why)or L(-244)end
end
function Self.deed(mark)if mark then Self.mark(mark)end
end
local NAME={health={'03r','03r'},energy={'03s','03s'},food={'03t','03t'},mood={'03u','03u'},fame={'03v','03v'},skill={'03w','03w'},stock={'03x','03x'},trust={'03y','03y'},
cond={'03z','03z'},clean={'03+','03+'},rec={'03-','03-'}}local function signed(n)return(n>0 and' +'or' ')..n end
function Self.apply(fx,o)o=o or{}local x=fx
if o.as then x={};for k,v in pairs(fx)do x[o.as[k]or k]=v end end
local st,h=S.st,S.st.hero
local t=o.town or Hero.town()local parts=o.parts or{}local got={}local function add(k,n)got[k]=n;if n~=0 then parts[#parts+1]={NAME[k],signed(n)}end end
if x.price and h.cash<x.price then
return nil,S.F(L(-256),S.money(x.price))
end
if x.civicWork then
local no=S.Civic.project(t,x.civicWork,x.price)if no then return nil,no end
end
if x.price then
S.pay('hero',{t.id,'gov'},x.price,'project')got.cash=-x.price
parts[#parts+1]='-'..S.money(x.price)end
if x.itemId then S.Things.give(x.itemId)end
local c=x.cash
if c and c~=0 then
local n=c*(o.unit or(S.Story and S.Story.RATE or 40))if n>0 then
local src=x.from or o.from or'folk'local acc=src~='world'and(t[src]or 0)>=n and{t.id,src}or'world'S.pay(acc,'hero',n,x.why or o.pay or'scene')else
n=-min(-n,h.cash)local dst=x.to or o.to or'folk'
if n<0 then S.pay('hero',dst=='world'and'world'or{t.id,dst},-n,x.why or o.pay or'scene')end
end
got.cash=(got.cash or 0)+n
if n~=0 then parts[#parts+1]=(n>0 and'+'or'-')..S.money(math.abs(n))end
end
if x.stress and S.Mind then S.Mind.change(h,x.stress)end
local mood=(x.mood or 0)-(x.stress or 0)
for _,k in ipairs({'health','energy','food','mood','clean'})do
local d=k=='mood'and mood or x[k]if d and d~=0 then
local was=h[k]if d<0 and(k=='health'or k=='food')then d=-min(-d,max(0,was-(o.floor or 15)))end
if d~=0 then Hero.fx({[k]=d},o.why)end
add(k,h[k]-was)end
end
if x.skill and x.skill~=0 then
local n=clamp(h.skill+x.skill,0,max(h.skill,o.top or 100))-h.skill
h.skill=h.skill+n;add('skill',n)end
local r=(x.stock or 0)+(x.rations or 0)*2
if r~=0 then local n=max(0,h.stock+r)-h.stock;h.stock=h.stock+n;add('stock',n)end
if x.fame and x.fame~=0 then local was=h.fame and h.fame[t.id]or 0;add('fame',Self.fame(t.id,x.fame)-was)end
if x.rec then h.hasRec=true;parts[#parts+1]={NAME.rec,''}end
if x.trust and x.trust~=0 then
local who=o.who
if not who then for _,p in ipairs(h.pp)do if p.town==t.id and not p.kin and(not who or p.rel>who.rel)then who=p end end end
if who then local was=who.rel;who.rel=clamp(was+x.trust,0,100);who.last=st.day;add('trust',who.rel-was)end
end
if x.meds and h.ill and h.ill.sev==1 then h.ill.len=h.ill.len-(o.meds or 3)end
local hm=x.cond and x.cond~=0 and h.home
if hm and hm.own then
local ht=st.towns[hm.town]local p=ht.plots[hm.plot]local v=clamp(Town.condOf(p)+x.cond,1,10)if v~=Town.condOf(p)then ht.plots[hm.plot]=Town.setCond(p,v);Town.touch(ht);add('cond',v-Town.condOf(p))end
end
local q=x.stats
if q then h.stats=h.stats or{4,4,4,4,4,4};for i=1,#q,2 do h.stats[q[i]]=clamp(h.stats[q[i]]+q[i+1],1,9)end end
if x.raise and h.job then
local n=Hero.pay(st.towns[h.job.town],h.job.tier,h.job.plot)*x.raise//100
h.job.plus=(h.job.plus or 0)+n
end
if x.case and S.Law then S.Law.open(t.id,x.case[1],x.case[2]*(S.Story and S.Story.RATE or 40),x.case[3],x.case[4])end
if x.quit and h.job then Hero.lose(type(x.quit)=='table'and x.quit or{'041','041'})end
if x.mark then if type(x.mark)=='table'then Self.mark(x.mark[1],x.mark[2])else Self.mark(x.mark)end end
if x.body and S.BodyParts then S.BodyParts.set(h,x.body[1],x.body[2])end
if x.ail and S.Body and S.Body.catch then S.Body.catch(x.ail,true)end
Self.touch()return parts,got
end
function Self.words(parts)if not parts or#parts==0 then return''end
local o={}for i,p in ipairs(parts)do o[i]=type(p)=='table'and S.T(p[1])..p[2]or p end
return'('..table.concat(o,', ')..')'end
end
do
local S=Sim
local L,Hero,Self=S.L,S.Hero,S.Self
local clamp,min,max=S.clamp,math.min,math.max
local Check={}S.Check=Check
function Check.cnt(k,n)local h=S.st.hero
h.cnt=h.cnt or{}h.cnt[k]=(h.cnt[k]or 0)+(n or 1)return h.cnt[k]
end
function Check.n(k)local c=S.st.hero.cnt;return c and c[k]or 0 end
Check.SK={{'talk',{'042','042'},'market shop store bank offices townhall'},{'trade',{'043','043'},'market shop store inn'},{'lead',{'044','044'},''},
{'med',{'045','045'},'clinic hospital pharmacy'},{'surv',{'046','046'},'farm fishery sawmill'},{'fight',{'047','047'},'police'},{'shoot',{'048','048'},'police'},{'sneak',{'049','049'},''},
{'probe',{'04A','04A'},'police court paper'},{'speech',{'04B','04B'},'theatre club paper court school'},{'money',{'04C','04C'},'bank offices'},{'manage',{'04D','04D'},''},{'build',{'04E','04E'},'workshop sawmill'},
{'cook',{'04F','04F'},'tavern cafe restaurant inn'},{'drive',{'04G','04G'},'depot station port'},{'teach',{'04H','04H'},'school college university library'},{'mind',{'04I','04I'},'hospital church'},
{'law',{'04J','04J'},'court townhall police'},{'eng',{'04K','04K'},'factory plant mine workshop fire'},}Check.SKBY={}for i,s in ipairs(Check.SK)do Check.SKBY[s[1]]=i end
function Check.sk(id)local t=S.st.hero.sk;return t and t[id]or 0 end
function Check.cap(how)local h=S.st.hero
local base=how=='teacher'and 80 or how=='book'and 65 or 45
return min(100,base+(h.edu or 0)*5+Hero.q(4)*2)end
function Check.learn(id,n,how)local h=S.st.hero
if not Check.SKBY[id]then return 0 end
h.sk=h.sk or{}local v,cap=h.sk[id]or 0,Check.cap(how)
if v>=cap then return 0 end
n=max(1,n*(120-v)//120)h.sk[id]=min(cap,v+n)if S.Self then S.Self.touch()end
return h.sk[id]-v
end
local LVL={{'04L','04L'},{'04M','04M'},{'012','012'},{'04N','04N'},{'04O','04O'},{'04P','04P'}}
function Check.level(v)return S.T(LVL[v>=95 and 6 or v>=80 and 5 or v>=60 and 4 or v>=40 and 3 or v>=20 and 2 or 1])end
S.on('week',function()local st=S.st
local h=st.hero
if not h or h.dead or st.day%28>=7 then return end
local j=h.job
local t=j and st.towns[j.town]local k=t and S.Town.at(t,j.plot)
if k then
for _,s in ipairs(Check.SK)do if(' '..s[3]..' '):find(' '..k.id..' ',1,true)then Check.learn(s[1],2)end end
if j.tier>=3 then Check.learn('lead',2);Check.learn('manage',2)end
end
if not h.home then Check.learn('surv',2);Check.cnt('street')end
if h.car or h.cars then Check.learn('drive',1)end
end)Check.SEC={{'04Q','04Q'},{'04R','04R'},{'04S','04S'},{'04T','04T'},{'04U','04U'},{'04V','04V'},{'04W','04W'},}function Check.q(i)if i<=6 then return Hero.q(i)end
local h,q,tr=S.st.hero,Hero.q,Self.trail
local age=Hero.age()local pk=S.Perks and S.Perks.has or function()return false end
local v
if i==7 then v=(q(4)+q(2))//2+tr('brave')//3+tr('diligent')//4
elseif i==8 then v=(q(2)+q(5))//2+(age>=35 and 1 or 0)+(Self.is('veteran')and 1 or 0)+(pk('iron')and 2 or 0)-((h.mood or 50)<25 and 1 or 0)
elseif i==9 then v=(q(4)+q(6))//2+((h.edu or 0)>=2 and 1 or 0)+Check.sk('probe')//30
elseif i==10 then v=tr('diligent')//3+(Self.is('veteran')and 1 or 0)+((h.shifts or 0)>=600 and 1 or 0)-(tr('reckless')>2 and 1 or 0)elseif i==11 then
local fm=h.fame and h.fame[h.town]or 0
v=(h.job and h.job.tier>=3 and 1 or 0)+(Self.is('mayor')and 2 or 0)+fm//40+(age>=40 and 1 or 0)+q(5)//2+Check.sk('lead')//40
elseif i==12 then v=clamp((age-20)//10,0,4)+Check.n('crisis')//3
else v=q(2)//2+Check.n('crisis')//2+(pk('second')and 1 or 0)+(pk('iron')and 1 or 0)end
return clamp(v,-3,5)end
function Check.qName(i)return i<=6 and Hero.STATS[i][1]or Check.SEC[i-6]end
local PART={tired={'04X','04X'},hurt={'04Y','04Y'},ill={'024','024'},low={'04Z','04Z'},
skill={'03w','03w'},trade={'04a','04a'},years={'04b','04b'},hard={'04c','04c'},easy={'04d','04d'},body={'04e','04e'},feat={'04f','04f'},them={'04g','04g'},friend={'04h','04h'}}
Check.PART=PART
function Check.odds(c)local h=S.st.hero
local parts={}local function add(label,n)if n~=0 then parts[#parts+1]={label,n}end end
local s=c.s or{}if s[1]then add(Check.qName(s[1]),Check.q(s[1])*8)end
if s[2]then add(Check.qName(s[2]),Check.q(s[2])*4)end
if c.sk=='job'then add(PART.trade,(h.skill or 0)//5)elseif c.sk then add(Check.SK[Check.SKBY[c.sk]][2],Check.sk(c.sk)//4)end
if c.history then add({'04i','04i'},clamp(Self.trail(c.history),-6,6))end
if c.dom and S.Perks then add(PART.feat,S.Perks.bonus(c.dom))end
if c.g and S.Rep then add(PART.them,S.Rep.get(c.g)//10)end
if c.p then add(PART.friend,(c.p.rel or 0)//12)end
add(PART.years,Check.q(12)*2)local d=c.d or 0
if d>0 then add(PART.hard,-d)elseif d<0 then add(PART.easy,-d)end
local en=h.energy or 100
if en<35 then add(PART.tired,-min(12,(35-en)//3))end
if h.inj then add(PART.hurt,-8)end
if h.ill then add(PART.ill,-5)end
if(h.mood or 50)<30 then add(PART.low,-min(8,(30-h.mood)//4))end
if c.body and S.BodyParts then add(PART.body,-S.BodyParts.works(h,c.body)*10)end
if(h.stress or 0)>=50 then add({'04j','04j'},-(h.stress//10))end
if c.dom=='work'and(h.burnout or 0)>=60 then add({'04k','04k'},-10)end
if c.sk and S.Career then add({'04l','04l'},S.Career.bonus(h,c.sk))end
local n=50
for _,p in ipairs(parts)do n=n+p[2]end
return clamp(n,5,95),parts
end
function Check.word(n)
return n>=85 and L(-304)or n>=65 and L(-305)or n>=45 and L(-306)or n>=25 and L(-307)or L(-308)end
local function keyNum(key)local n=0
for i=1,#key do n=(n*31+key:byte(i))&0xffffff end
return n
end
function Check.roll(c,key)local st=S.st
local n,parts=Check.odds(c)local r=S.hash(st.seed or 1,st.day,keyNum(key or'?'))%100+1
local res
if r<=n then res=r<=max(1,n//10)and 2 or r>n-n//5 and 0 or 1
else res=r>100-max(1,(100-n)//6)and-2 or-1 end
if res>=1 then Check.cnt('ok')else Check.cnt('fail')end
if res==2 then Check.cnt('crit')end
if c.dom=='danger'then Check.cnt('danger')end
if n<35 then Self.mark('reckless')end
if c.sk and c.sk~='job'and res>=0 and(c.d or 0)+40>=Check.sk(c.sk)then Check.learn(c.sk,res==2 and 3 or 1)end
return res,n,parts
end
local RES={[2]={'04r','04r'},[1]={'04s','04s'},[0]={'04t','04t'},[-1]={'04u','04u'},[-2]={'04v','04v'}}
function Check.say(res,n,parts)local up,down={},{}table.sort(parts,function(a,b)return math.abs(a[2])>math.abs(b[2])end)for _,p in ipairs(parts)do
local l=S.T(p[1])if p[2]>0 and#up<3 then up[#up+1]=l..(p[2]>=12 and' ++'or' +')elseif p[2]<0 and#down<3 then down[#down+1]=l..(p[2]<=-12 and' --'or' -')end
end
local s=S.T(RES[res]):upper()..' · '..L(-314)..Check.word(n)if#up>0 then s=s..'\n'..L(-315)..table.concat(up,', ')end
if#down>0 then s=s..'\n'..L(-316)..table.concat(down,', ')end
return s
end
end
do
local S=Sim
local L,Self,Check=S.L,S.Self,S.Check
local Perks={}S.Perks=Perks
Perks.LIST=S.data(12800,36,36,nil)function Perks.has(id)local p=S.st and S.st.hero and S.st.hero.perks;return p and p[id]~=nil end
function Perks.bonus(dom)local h=S.st.hero
if not h.perks then return 0 end
local n=0
for i=1,Perks.LIST.n do
local e=Perks.LIST:get(i)if h.perks[e[1]]then
local b=e[6]for j=1,#b,2 do if b[j]==dom then n=n+b[j+1]end end
end
end
return n
end
function Perks.week()local st=S.st
local h=st.hero
if not h or h.dead then return end
h.perks=h.perks or{}if Self.is('married')then Check.cnt('famweeks')end
for i=1,Perks.LIST.n do
local e=Perks.LIST:get(i)local have,holds=h.perks[e[1]],Self.match(e[5])
if not have and holds then
h.perks[e[1]]=st.day
Self.touch()if S.Press then S.Press.note('life',e[7]and{'06f','06f'}or{'06g','06g'},0,e[2],e[4])end
elseif have and e[7]and not holds then
h.perks[e[1]]=nil
Self.touch()if S.Press then S.Press.note('life',{'06h','06h'},0,e[2])end
end
end
end
S.on('week',Perks.week)local roll0=Check.roll
function Check.roll(c,key)
local res,n,parts=roll0(c,key)local h=S.st.hero
h.cnt=h.cnt or{}if res>=1 then h.cnt.slump=0 elseif res<=-1 then h.cnt.slump=(h.cnt.slump or 0)+1 end
return res,n,parts
end
local was
S.on('week',function()local h=S.st.hero
if not h or h.dead then return end
local cl=Self.class(h)
if was and was>=3 and cl==1 then Check.cnt('ruin');Check.cnt('crisis')end
if(h.health or 100)<25 and S.st.day-(h.crisisDay or-999)>336 then h.crisisDay=S.st.day;Check.cnt('crisis')end
was=cl
end)S.on('begin',function()was=nil end);S.on('load',function()was=nil end)
S.on('week',function()local st=S.st
local h=st.hero
if not h or h.dead or st.day%28>=7 then return end
local s0=h.cnt and h.cnt.sh0
if s0 and h.job then
local n=(h.shifts or 0)-s0
if n>=22 then Self.mark('diligent')elseif n<8 then Self.mark('lazy')end
end
h.cnt=h.cnt or{}h.cnt.sh0=h.shifts or 0
end)end
do
local S=Sim
local L,Self,Town=S.L,S.Self,S.Town
local clamp=S.clamp
local Rep={}S.Rep=Rep
Rep.G={'workers','biz','police','crime','gov','intel','army','med','church','press'}Rep.NAME={workers={'06i','06i'},biz={'06j','06j'},police={'06k','06k'},crime={'06l','06l'},
gov={'06m','06m'},intel={'06n','06n'},army={'06o','06o'},med={'06p','06p'},church={'06q','06q'},press={'06r','06r'}}Rep.GIVES={workers={'06s','06s'},biz={'06t','06t'},
police={'06u','06u'},crime={'06v','06v'},gov={'06w','06w'},intel={'06x','06x'},
army={'06y','06y'},med={'06z','06z'},church={'06+','06+'},press={'06-','06-'}}local OF={farm='workers',fishery='workers',sawmill='workers',mine='workers',workshop='workers',factory='workers',plant='workers',
station='workers',depot='workers',port='workers',fire='workers',bath='workers',park='workers',stadium='workers',market='biz',shop='biz',store='biz',tavern='biz',cafe='biz',restaurant='biz',inn='biz',bank='biz',offices='biz',police='police',court='gov',townhall='gov',post='gov',school='intel',college='intel',university='intel',library='intel',
theatre='intel',cinema='intel',club='intel',clinic='med',hospital='med',pharmacy='med',church='church',paper='press'}function Rep.of(kindId)return OF[kindId]end
function Rep.at(t,plot)local k=t and plot and plot>0 and Town.at(t,plot);return k and OF[k.id]end
function Rep.get(g)local r=S.st.hero.rep;return r and r[g]or 0 end
function Rep.add(g,n,now)local h=S.st.hero
if not h or n==0 or not Rep.NAME[g]then return end
if not now then
local fm=h.fame and h.fame[h.town]or 0
if fm<50 then h.repq=h.repq or{};table.insert(h.repq,{g,n,S.st.day});if#h.repq>24 then table.remove(h.repq,1)end;return end
end
h.rep=h.rep or{}h.rep[g]=clamp((h.rep[g]or 0)+n,-100,100)Self.touch()end
local DEED={honest={'police',1,'crime',-1},crook={'police',-2,'crime',2,'biz',-1},kind={'church',2,'workers',1},cruel={'workers',-2,'church',-2,'crime',1},brave={'army',1,'workers',1},coward={'army',-2},
generous={'church',2,'workers',1},greedy={'workers',-1,'church',-1,'biz',1},diligent={'biz',1,'workers',1},lazy={'biz',-1},loyal={'workers',1},faithless={'workers',-2,'biz',-1},modest={'church',1},vain={'intel',-1}}local mark0=Self.mark
function Self.mark(k,n)
mark0(k,n)local d=DEED[k]n=n or 1
if d and n>0 then for i=1,#d,2 do Rep.add(d[i],d[i+1]*n)end end
end
S.on('week',function()local st=S.st
local h=st.hero
if not h or h.dead then return end
local q=h.repq
if q then
for i=#q,1,-1 do if st.day-q[i][3]>=21 then local e=table.remove(q,i);Rep.add(e[1],e[2],true)end end
end
if st.day%28>=7 then return end
local j=h.job
local g=j and Rep.at(st.towns[j.town],j.plot)if g and Rep.get(g)<40 then Rep.add(g,j.tier>=3 and 2 or 1,true)end
if j and j.tier>=3 and Rep.get('workers')>-30 then Rep.add('workers',-1,true)end
if Self.is('mayor')and Rep.get('gov')<50 then Rep.add('gov',2,true)end
local fm=h.fame and h.fame[h.town]or 0
local p=Rep.get('press')if p<fm//2 then Rep.add('press',2,true)elseif p>fm//2+5 then Rep.add('press',-1,true)end
local tr=h.traits or{}if tr.record and not h.repRec then h.repRec=true;Rep.add('police',-20,true);Rep.add('crime',15,true);Rep.add('biz',-5,true)end
if st.mil and st.mil.vet and not h.repVet then h.repVet=true;Rep.add('army',20,true);Rep.add('gov',5,true)end
end)function Rep.word(n)return n>=60 and L(-448)or n>=25 and L(-449)or n>=8 and L(-450)
or n>-8 and L(-451)or n>-25 and L(-452)or n>-60 and L(-453)or L(-454)end
function Rep.hire(t,plot)local g=Rep.at(t,plot)local n=(g and Rep.get(g)//5 or 0)-(S.Bio and S.Bio.penalty(S.st.hero,t)or 0)
if S.Memory and S.Memory.atPlot then n=n+S.Memory.atPlot(t,plot)end
return n
end
end
do
local S=Sim
local L,K,W,Town,Hero=S.L,S.K,S.W,S.Town,S.Hero
local A={list={},by={}}S.A=A
local function act(id,cat,name,t)t.id,t.cat,t.name=id,cat,name
t.mins,t.cost,t.tire=t.mins or 0,t.cost or 0,t.tire or 0
t.from,t.to=t.from or 0,t.to or S.DAY+1
A.list[#A.list+1]=t
A.by[id]=t
return t
end
A.register=act
A.CATS={{'food',{'077','077'}},{'rest',{'078','078'}},{'care',{'079','079'}},{'study',{'07A','07A'}},{'deal',{'07B','07B'}}}
function A.place(a,i)local t=Hero.town()if not a.tag then return 0 end
if i then
if not Town.isOpen(t,i)then return end
for tag in(Town.at(t,i).tags or''):gmatch('%S+')do if tag==a.tag then return i end end
return
end
return Town.find(t,a.tag)[1]end
function S.medCost(c)return S.st.level==1 and c*3//4 or S.st.level==3 and c*3//2 or c
end
local function costOf(a,t,i)local c=type(a.cost)=='function'and a.cost(t,i)or a.cost
if not c or c<=0 then return c end
c=S.px(c)if a.cat=='care'and a.id~='cure'then return S.medCost(c)end
return c
end
A.costOf=costOf
function A.start(a)local m=S.st.min;return m<a.from and a.from or m end
function A.can(a,i,x)local st,h,t=S.st,S.st.hero,Hero.town()if h.dead then return L(-460),'other'end
local plot=A.place(a,i)if not plot then return L(-461),'place'end
if a.home and not(h.home and h.home.town==t.id and Town.isOpen(t,h.home.plot))then return L(-462),'place'end
if a.job and not(h.job and h.job.town==t.id and Town.isOpen(t,h.job.plot))then return L(-463),'place'end
if a.week and S.weekday()==7 then return L(-464),'hours'end
local start=A.start(a)if start>=a.to and a.late then return S.T(a.late),'hours'end
if start>=a.to then return S.F(L(-465),S.clock(a.to)),'hours'end
if start+a.mins>S.DAY then return L(-466),'time'end
local cost=costOf(a,t,plot)if h.cash<cost then return S.F(L(-256),S.money(cost)),'cash'end
if h.energy<Hero.tire(a.tire,a.id=='shift'and h.job and h.job.tier==1)then return L(-467),'tired'end
if a.once and h.did[a.id..(a.tag and plot or'')]==st.day then return L(-468),'other'end
if a.need and S.Self then
local no=S.Self.need(a.need)if no then return no,'other'end
end
if a.test then
local no=a.test(h,t,plot,x)if no then return no,'other'end
end
end
function A.run(a,i,x)local no,kind=A.can(a,i,x)if no then return false,no,kind end
local st,h,t=S.st,S.st.hero,Hero.town()local plot=A.place(a,i)local cost=costOf(a,t,plot)st.min=A.start(a)+a.mins
if cost>0 then
local k=plot>0 and Town.at(t,plot)S.pay('hero',{t.id,k and k.pub and'gov'or'biz'},cost,a.id)
end
if a.tire>0 then h.energy=h.energy-Hero.tire(a.tire,a.id=='shift'and h.job and h.job.tier==1)end
if a.fx then S.Self.apply(a.fx,{floor=0})end
if a.once then h.did[a.id..(a.tag and plot or'')]=st.day end
local text=a.run and a.run(h,t,plot,x)or a.done and S.T(a.done)or S.T(a.name)
if S.People and not h.dead and(a.meet or a.id=='shift')and plot then
local who=S.People.chance(t,a.job and h.job and h.job.plot or plot,a.meet and 30 or 8)if who then text=text..' '..S.F(L(-469),S.People.name(who))end
end
S.note(text)
return true,text
end
local FOODAT={market=55,shop=70,store=85}act('buy_food','food',{'07M','07M'},{tag='food',mins=30,to=720,cost=function(t,i)local k=i and i>0 and Town.at(t,i);return k and FOODAT[k.id]or 70 end,test=function(h)if h.stock>14 then return L(-471)end end,
run=function(h)h.stock=h.stock+14;return L(-472)end})act('meal','food',{'07P','07P'},{tag='meal',mins=40,cost=18,from=120,fx={food=45,mood=3},done={'07Q','07Q'}})
act('dine','food',{'07R','07R'},{tag='dine',mins=90,cost=60,from=360,fx={food=60,mood=10},need={rule='!dirty',regard=-2,why={'07S','07S'}},
done={'07T','07T'}})act('coffee','food',{'07U','07U'},{tag='coffee',mins=30,cost=8,from=60,fx={energy=8,mood=4},done={'07V','07V'}})act('snack','food',{'07W','07W'},{mins=15,
test=function(h)if h.stock<1 then return L(-481)end
if h.food>75 then return L(-482)end
end,run=function(h)h.stock=h.stock-1;Hero.fx({food=35});return L(-483)end})act('drink','rest',{'07a','07a'},{tag='drink',mins=90,cost=15,from=600,fx={mood=12,energy=-5},
done={'07b','07b'},meet=true})act('movie','rest',{'07c','07c'},{tag='movie',mins=120,cost=10,from=600,fx={mood=14},done={'07d','07d'}})act('show','rest',{'07e','07e'},{tag='show',mins=180,cost=40,from=720,fx={mood=22},
done={'07f','07f'}})act('dance','rest',{'07g','07g'},{tag='dance',mins=150,cost=6,tire=10,from=720,fx={mood=12},done={'07h','07h'},meet=true})act('read','rest',{'07i','07i'},{tag='read',mins=90,week=true,to=780,fx={mood=5},
run=function(h)if h.skill<30 then h.skill=h.skill+1 end;return L(-493)end})act('sport','rest',{'07k','07k'},{tag='sport',mins=120,cost=4,tire=15,fx={mood=8,health=1},
done={'07l','07l'}})act('walk','rest',{'07m','07m'},{tag='walk',mins=60,fx={mood=6},done={'07n','07n'}})act('pray','rest',{'07o','07o'},{tag='pray',mins=60,to=720,fx={mood=6},done={'07p','07p'},meet=true})
act('stroll','rest',{'07q','07q'},{mins=60,fx={mood=3},once=true,done={'07r','07r'}})act('wash','rest',{'07s','07s'},{tag='wash',mins=60,cost=6,from=120,fx={mood=3},
run=function(h)h.clean=100;return L(-503)end})act('doctor','care',{'07u','07u'},{tag='heal1',mins=60,cost=40,week=true,to=720,test=function(h)if h.ill and h.ill.sev==2 then return L(-505)end
if not h.ill and h.health>=Hero.top()-10 then return L(-506)end
end,run=function(h)if h.ill then h.ill=nil;Hero.fx({health=6});return L(-507)end
Hero.fx({health=10});return L(-508)end})act('ward','care',{'07z','07z'},{tag='heal2',cost=300,week=true,to=720,test=function(h)if not h.ill and h.health>=50 then return L(-510)end end,
run=function(h)h.ill=nil
for _=1,5 do
if h.dead then break end
Hero.fx({food=40,health=5});Hero.night('ward')end
return L(-511)end})act('medicine','care',{'080','080'},{tag='medicine',mins=20,cost=25,to=720,
test=function(h)if not h.ill then return L(-513)end
if h.ill.sev==2 then return L(-514)end
end,run=function(h)h.ill.len=h.ill.len-3;return L(-515)end})
for lv=1,3 do
act('study'..lv,'study',({{'084','084'},{'085','085'},{'086','086'}})[lv],{tag='study'..lv,once=true})end
act('put','deal',{'087','087'},{tag='bank',mins=20,week=true,to=660,
test=function(h,t,i,x)if(x or 0)<=0 or h.cash<x then return L(-520)end end,run=function(h,t,i,x)S.pay('hero','bank',x,'deposit');return S.F(L(-521),S.money(h.bank))end})
act('take','deal',{'08A','08A'},{tag='bank',mins=20,week=true,to=660,test=function(h,t,i,x)if(x or 0)<=0 or h.bank<x then return L(-523)end end,run=function(h,t,i,x)S.pay('bank','hero',x,'deposit');return S.F(L(-524),S.money(h.bank))end})
act('paper','deal',{'08D','08D'},{tag='ads',mins=20,cost=2,once=true,run=function(h)h.paper=S.st.day//7;return L(-526)end})
act('clothes','deal',{'08F','08F'},{tag='goods',mins=40,cost=250,to=720,test=function(h)if(h.dress or 0)>60 then return L(-528)end end,run=function(h)h.dress=100;return L(-529)end})
act('letter','deal',{'08I','08I'},{tag='mail',mins=30,cost=3,week=true,to=660,test=function(h,t,i,p)if not p or not p.rel then return L(-531)end
if p.town==t.id then return L(-532)end
if not Town.has(S.st.towns[p.town],'mail')then return L(-533)end
if p.last==S.st.day then return L(-534)end
end,run=function(h,t,i,p)p.rel=S.clamp(p.rel+3,0,100);p.last=S.st.day;return S.F(L(-535),S.People.name(p))end})
act('shift','work',{'08O','08O'},{job=true,mins=480,tire=45,to=181,once=true,late={'08P','08P'},test=function(h)if S.weekday()==7 then return L(-538)end
if h.ill then return L(-539)end
if h.clean<10 then return L(-540)end
end,run=function(h,t)local job=h.job
local k=Town.at(t,job.plot)job.due=job.due+(S.Work and S.Work.shiftPay(h,job)or Hero.pay(t,job.tier,job.plot)//6)h.did.shift=S.st.day
h.shifts=h.shifts+1
if S.Story then S.Story.shift(t.id)end
if h.skill<K.tier[job.tier].top and h.mood>=15 and h.shifts%((8-Hero.q(3))*job.tier)==0 then h.skill=h.skill+1 end
Hero.fx({food=-10,mood=-2,clean=-5})if k.risk and S.rnd(10000)<=S.risk(k.risk*2)then
Hero.fx({health=-25},'work')S.news({'08T','08T'},h.town)return L(-542)
end
return S.F(L(-543),S.money(job.due))end})A.ODD=45
local SEASON=S.data(12836,16,16,nil)local SEASONS={'305 farm 9999','404 port 9999','304 market 9999','508 fishery 9999','607 farm 9999','608 market 9999','609 any 9999','810 farm 9999','810 market 9999','911 farm 9999','1202 port 1935','1102 station 1955','1203 fishery 9999','1103 market 9999','1202 station 9999','0 any 9999'}
function A.season(t,i)local k,m,y=Town.at(t,i),S.month(),S.year()for n=1,#SEASONS-1 do
local mm,w,last=SEASONS[n]:match('(%d+) (%a+) (%d+)')local a,b=tonumber(mm)//100,tonumber(mm)%100
if(w=='any'or k.id==w)and(a<=b and m>=a and m<=b or a>b and(m>=a or m<=b))and y<=tonumber(last)then return SEASON:get(n),n end
end
return SEASON:get(SEASON.n),SEASON.n
end
act('odd','work',{'090','090'},{tag='odd',mins=240,tire=30,to=540,once=true,test=function(h,t,i)local k=Town.at(t,i)if k.season and S.winter()and select(2,A.season(t,i))==SEASON.n then return L(-577)end
if S.hash(S.st.seed,S.st.day,t.id*1000+i,31)%100>=60 then return L(-578)end
end,run=function(h,t,i)local k,w=Town.at(t,i),A.season(t,i)local n=A.ODD*w[5]//100
S.pay({t.id,k.pub and'gov'or'biz'},'hero',n,'wages')
Hero.fx({food=w[6]-6,mood=w[7],clean=-5})h.stock=h.stock+w[8]local s=S.T(w[3])..'. '..S.T(w[4])..' '..S.F(L(-579),S.money(n))..(w[8]>0 and S.F(L(-580),w[8])or'')if(w[9]or 0)>0 and S.rnd(100)<=w[9]then Hero.fx({health=-7},'work');s=s..L(-581)end
return s
end})local function glory(n)S.Self.fame(S.st.hero.town,n)end
local function after()if S.Echo and S.rnd(100)<=22 then S.Echo.push(({'lx_soup','lx_glove','lx_twin','lx_tip'})[S.rnd(4)],{})end end
local function lux(id,name,t)t.rich,t.cat=true,'rest';return act(id,'rest',name,t)end
lux('opera',{'096','096'},{tag='show',y0=1860,mins=200,cost=1800,from=720,fx={mood=20},meet=true,run=function()glory(3);after();return S.T(({{'097','097'},{'098','098'}})[S.rnd(2)])end})
lux('races',{'099','099'},{tag='sport',y0=1870,mins=240,cost=1600,from=600,fx={mood=10},meet=true,run=function(h)after()if S.rnd(100)<=13+S.Hero.q(6)*3 then S.pay('world','hero',1600*6,'win');return S.F(L(-586),S.money(9600))end
return L(-587)end})lux('waters',{'09C','09C'},{tag='wash',y0=1850,mins=300,cost=1200,fx={mood=15,health=4,energy=30},
done={'09D','09D'}})lux('portrait',{'09E','09E'},{mins=180,cost=12000,from=480,to=960,
test=function(h)if(h.oilY or-9)>S.year()-5 then return L(-591)end end,run=function(h)h.oilY=S.year();glory(5);Hero.fx({mood=14});return L(-592)end})
lux('balloon',{'09H','09H'},{tag='walk',y0=1880,y1=1940,mins=180,cost=6000,from=480,to=900,run=function(h)glory(8);after()if S.rnd(100)<=8 then Hero.fx({health=-12},'road');return L(-594)end
Hero.fx({mood=26});return L(-595)end})lux('ball',{'09K','09K'},{home=true,mins=300,cost=20000,from=600,
test=function(h,t)if not h.home.own or h.home.flat then return L(-597)end
if(h.ballD or-99)>S.st.day-60 then return L(-598)end
end,run=function(h,t)h.ballD=S.st.day;glory(15);Hero.fx({mood=24});after()for _,p in ipairs(h.pp)do if p.town==t.id then p.rel=math.min(100,p.rel+6)end end
return L(-599)
end})lux('fountain',{'09O','09O'},{tag='walk',mins=120,cost=480000,from=480,to=900,test=function(h,t)if h.font and h.font[t.id]then return L(-601)end end,
run=function(h,t)h.font=h.font or{};h.font[t.id]=S.year();glory(40);Hero.fx({mood=30})S.news({'09Q','09Q'},t.id,Hero.name(h))return L(-603)
end})lux('steamer',{'09S','09S'},{tag='sea',y0=1850,mins=360,cost=3600,from=480,to=600,fx={mood=30,health=3,energy=20},meet=true,run=function()after();return L(-605)end})
act('dacha','rest',{'09U','09U'},{tag='train',rich=true,y0=1860,mins=60,cost=3000,to=960,test=function(h)local m=S.month();if m<5 or m>6 then return L(-607)end;if h.dacha==S.year()then return L(-608)end end,
run=function(h)h.dacha=S.year();return L(-609)end})function A.shown(a)
local y=S.year()return not(a.y0 and y<a.y0 or a.y1 and y>a.y1 or a.rich and S.st.hero.cash<costOf(a,Hero.town(),0)//2)end
act('apply','work',{'09Y','09Y'},{mins=60,week=true,to=660,test=function(h,t,i,x)local open
for _,v in ipairs(Hero.vacancies(t))do if v.plot==x.plot and v.tier==x.tier then open=true end end
if not open then return L(-611)end
if S.st.civ and S.st.civ.of then return L(-612)end
if h.job and h.job.town==t.id and h.job.plot==x.plot and h.job.tier==x.tier then return L(-613)end
if h.tried[x.plot*10+x.tier]then return L(-614)end
return Hero.unfit(x.tier,t,x.plot)end,run=function(h,t,i,x)local w,_,j=Town.labour(t)local chance=S.Self.regard(t)*6+(j>w and 90 or 55)-(x.tier-1)*15+h.skill//3-(h.clean<30 and 30 or 0)+((h.dress or 0)>50 and 15 or 0)+Hero.q(5)*4+Hero.q(6)*2-Hero.marked()+(h.hasRec and 10 or 0)
+S.Rep.hire(t,x.plot)if S.rnd(100)>chance then
h.tried[x.plot*10+x.tier]=true
return L(-615)end
if h.job then Hero.lose({'09e','09e'})end
Hero.hire(t,x.plot,x.tier)
return S.F(L(-617),S.T(Town.at(t,x.plot).name),S.T(K.tier[x.tier].name),S.money(Hero.pay(t,x.tier,x.plot)))
end})act('raise','work',{'09g','09g'},{job=true,mins=30,week=true,to=660,test=function(h,t)local job=h.job
local k=Town.at(t,job.plot)local nxt
for c in k.tiers:gmatch('%d')do if tonumber(c)>job.tier and not nxt then nxt=tonumber(c)end end
if not nxt then return L(-619)end
if S.st.day-job.asked<28 and job.asked>0 then return L(-620)end
return Hero.unfit(nxt,t,job.plot)
end,run=function(h,t)local job=h.job
local k=Town.at(t,job.plot)local nxt
for c in k.tiers:gmatch('%d')do if tonumber(c)>job.tier and not nxt then nxt=tonumber(c)end end
job.asked=S.st.day
if S.rnd(100)>25+(h.skill-K.tier[nxt].skill)+S.Self.regard(t)*5+S.Perks.bonus('work')+S.Rep.hire(t,job.plot)//2+S.Check.q(10)*3+(S.Career and S.Career.support(h)or 0)then return L(-621)end
job.tier=nxt
S.Check.cnt('promo')return S.F(L(-622),S.T(K.tier[nxt].name),S.money(Hero.pay(t,nxt,job.plot)))end})act('quit','work',{'09l','09l'},{job=true,sure=true,
run=function()Hero.lose({'09m','09m'});return L(-624)end})function A.flatPrice(t,i,n)local k=Town.at(t,i);return Town.price(t,i)*3*n//(2*k.cap)end
function A.flatFee(t,i,n)local k=Town.at(t,i);return Town.rent(t,k,i)*n//4 end
function A.sellFlat(h)local home=h.home
if not(home and home.flat)then return 0 end
local t=S.st.towns[home.town]local sum=Town.at(t,home.plot)and A.flatPrice(t,home.plot,home.flat)*4//5 or 0
if sum>0 then S.pay({t.id,'biz'},'hero',sum,'sale')end
h.home=nil
return sum
end
act('rent','home',{'09n','09n'},{mins=60,cost=function(t,i)return 0 end,test=function(h,t,i,x)if not(x and Town.isOpen(t,x))then return L(-626)end
local k=Town.at(t,x)if not Town.roomAt(t,x)then return L(-627)end
if h.home and h.home.town==t.id and h.home.plot==x then return L(-628)end
if h.cash<Town.rent(t,k,x)then return S.F(L(-629),S.money(Town.rent(t,k,x)))end
end,
run=function(h,t,i,x)local k=Town.at(t,x)S.pay('hero',{t.id,'biz'},Town.rent(t,k,x),'rent')A.sellFlat(h)h.home={town=t.id,plot=x,rent=true,owe=0}return S.F(L(-630),S.T(k.name),S.money(Town.rent(t,k,x)))
end})act('buy_home','home',{'09t','09t'},{mins=120,week=true,to=660,test=function(h,t,i,x)if not(x and Town.isOpen(t,x))then return L(-626)end
local k,p=Town.at(t,x)if k.cap==0 or k.cap>8 then return L(-632)end
if Town.numOf(p)>0 then return L(-633)end
if Town.ownerOf(p)==2 then return L(-634)end
if h.cash<Town.price(t,x)then return S.F(L(-635),S.money(Town.price(t,x)))end
end,run=function(h,t,i,x)local k,p=Town.at(t,x)S.pay('hero',{t.id,'biz'},Town.price(t,x),'house')t.plots[x]=p|2<<16
Town.touch(t)A.sellFlat(h)h.home={town=t.id,plot=x,own=true}return S.F(L(-636),S.T(k.name))
end})act('sell_home','home',{'09z','09z'},{home=true,sure=true,mins=120,week=true,to=660,test=function(h)if not h.home.own then return L(-638)end end,run=function(h,t)local k,p=Town.at(t,h.home.plot)
local sum=Town.price(t,h.home.plot)*4//5
S.pay({t.id,'biz'},'hero',sum,'house')t.plots[h.home.plot]=p&~(3<<16)Town.touch(t)h.home=nil
return S.F(L(-639),S.money(sum))end})act('leave_home','home',{'0A0','0A0'},{sure=true,
test=function(h)if not h.home then return L(-641)end
if h.home.own then return L(-642)end end,run=function(h)h.home=nil;return L(-643)end})
function A.ownHome(t)local h=S.st.hero
for i=1,#t.plots do
local k,p=Town.at(t,i)if k and k.cap>0 and Town.ownerOf(p)==2 and not(h.home and h.home.town==t.id and h.home.plot==i)then return i,Town.isOpen(t,i)end
end
end
act('build_home','home',{'0A4','0A4'},{tag='office',test=function()return L(-645)end,run=function()return''end})
act('buy','own',{'0A6','0A6'},{mins=120,week=true,to=660,test=function(h,t,i,x)local k,p=Town.at(t,x or 0)if not k then return L(-647)end
local own=Town.ownerOf(p)if own==2 then return L(-648)end
if own==1 then return L(-649)end
if Town.condOf(p)==0 then return L(-650)end
if Town.stageOf(p)==1 then return L(-651)end
if h.cash<Town.price(t,x)then return S.F(L(-652),S.money(Town.price(t,x)))end
end,run=function(h,t,i,x)local k,p=Town.at(t,x)S.pay('hero',{t.id,k.cap>0 and'folk'or'biz'},Town.price(t,x),'house')t.plots[x]=p|2<<16
Town.touch(t)
return S.F(L(-653),S.T(k.name))end})act('sell','own',{'0AE','0AE'},{sure=true,mins=120,week=true,to=660,
test=function(h,t,i,x)local k,p=Town.at(t,x or 0)if not k or Town.ownerOf(p)~=2 then return L(-655)end
if h.home and h.home.town==t.id and h.home.plot==x then return L(-656)end
end,run=function(h,t,i,x)local sum=Town.price(t,x)*4//5
S.pay({t.id,'biz'},'hero',sum,'house')t.plots[x]=t.plots[x]&~(3<<16)Town.touch(t)return S.F(L(-657),S.money(sum))end})act('move_in','home',{'0AI','0AI'},{mins=60,
test=function(h,t,i,x)local k,p
if x then k,p=Town.at(t,x)end
if not(k and k.cap>0 and Town.ownerOf(p)==2)then x=A.ownHome(t)end
if not x then return L(-659)end
if h.home and h.home.town==t.id and h.home.plot==x then return L(-628)end
if not Town.isOpen(t,x)then return L(-660)end
end,run=function(h,t,i,x)local k,p
if x then k,p=Town.at(t,x)end
if not(k and k.cap>0 and Town.ownerOf(p)==2)then x=A.ownHome(t)end
A.sellFlat(h)h.home={town=t.id,plot=x,own=true}
return L(-661)end})act('sleep_home','sleep',{'0AM','0AM'},{home=true,run=function()Hero.night('home');return L(-663)end})act('sleep_inn','sleep',{'0AO','0AO'},{tag='bed',cost=20,run=function()Hero.night('inn');return L(-665)end})
act('sleep_out','sleep',{'0AQ','0AQ'},{run=function()Hero.night('street');return L(-667)end})act('go','road',{'0AS','0AS'},{
test=function(h,t,i,x)local road
for _,r in ipairs(W.roadsOf(t.id))do if r[1]==x.to or r[2]==x.to then road=r end end
if not road then return L(-669)end
local mins,fare,tire=W.leg(road,x.mode)if not mins then return L(-670)end
if S.st.min+mins>S.DAY then return L(-671)end
if h.cash<fare then return S.F(L(-256),S.money(fare))end
tire=Hero.tire(tire,not x.mode.tag)
if h.energy<tire then return L(-672)end
end,run=function(h,t,i,x)local road
for _,r in ipairs(W.roadsOf(t.id))do if r[1]==x.to or r[2]==x.to then road=r end end
local mins,fare,tire=W.leg(road,x.mode)S.st.min=S.st.min+mins
if fare>0 then S.pay('hero',x.mode.tag and{t.id,'gov'}or{t.id,'folk'},fare,'fare')end
h.energy=h.energy-Hero.tire(tire,not x.mode.tag)Hero.fx({food=-mins//40})h.town=x.to
h.seen[x.to]=true
return S.F(L(-673),Town.name(S.st.towns[x.to]),S.span(mins))
end})end
do
local S=Sim
local L,K,W,Town,Hero,A=S.L,S.K,S.W,S.Town,S.Hero,S.A
local P={}S.People=P
local MEN={{'0AY','0AY'},{'0AZ','0AZ'},{'0Aa','0Aa'},{'0Ab','0Ab'},{'0Ac','0Ac'},{'0Ad','0Ad'},{'0Ae','0Ae'},{'0Af','0Af'},{'0Ag','0Ag'},{'0Ah','0Ah'},{'0Ai','0Ai'},{'0Aj','0Aj'}}
local WOMEN={{'0Ak','0Ak'},{'0Al','0Al'},{'0Am','0Am'},{'0An','0An'},{'0Ao','0Ao'},{'0Ap','0Ap'},{'0Aq','0Aq'},{'0Ar','0Ar'},{'0As','0As'},{'0At','0At'},{'0Au','0Au'},{'0Av','0Av'}}local FAMILY={{'0Aw','0Aw'},{'0Ax','0Ax'},{'0Ay','0Ay'},{'0Az','0Az'},{'0A+','0A+'},{'0A-','0A-'},
{'0B0','0B0'},{'0B1','0B1'},{'0B2','0B2'},{'0B3','0B3'},{'0B4','0B4'},{'0B5','0B5'},{'0B6','0B6'},{'0B7','0B7'},{'0B8','0B8'},{'0B9','0B9'}}function P.name(p)if p.name then return S.T(p.name)end return S.T((p.f and WOMEN or MEN)[p.n])..' '..S.T(FAMILY[p.s])end
function P.full(p)if p.name then return p.name end
local a,b=(p.f and WOMEN or MEN)[p.n],FAMILY[p.s]return{a[1]..' '..b[1],a[2]..' '..b[2]}end
function P.pairs(p)if p.name then return p.name,{'',''}end return(p.f and WOMEN or MEN)[p.n],FAMILY[p.s]end
function P.MAX()return 12 end
local function somePlot(t,r,home)local list={}for i=1,#t.plots do
if Town.isOpen(t,i)then
local k,p=Town.at(t,i)if home and k.cap>0 and Town.numOf(p)>0 or not home and k.jobs>0 then list[#list+1]=i end
end
end
return#list>0 and list[r%#list+1]or 0
end
function P.add(who,important)
local h=S.st.hero
if#h.pp>=P.MAX()then
local low
for n,q in ipairs(h.pp)do
if(important or q.rel<=who.rel)and not(q.lt or q.kin or q.mate or(q.lent or 0)>0 or S.Memory and S.Memory.protected(q))and(not low or q.rel<h.pp[low].rel)then low=n end
end
if low then table.remove(h.pp,low)
elseif not(who.lt or who.name)then return end
end
h.pp[#h.pp+1]=who
return who
end
function P.chance(t,i,odds,important)local h=S.st.hero
if S.rnd(100)>odds or not Town.isOpen(t,i)then return end
local k,p=Town.at(t,i)if k.cap>0 and Town.numOf(p)==0 or k.cap==0 and Town.staff(t,i)==0 and k.jobs==0 then return end
local r=S.rnd(100000)local who={f=r%2==0,n=r//2%12+1,s=r//24%#FAMILY+1,age=17+r//400%45,town=t.id,rel=10,met=S.st.day,lent=0}for _,q in ipairs(h.pp)do if q.n==who.n and q.s==who.s and q.f==who.f then return end end
if k.cap>0 then who.home,who.work=i,somePlot(t,r,false)
else who.work,who.home=(k.jobs>0 and Town.staff(t,i)>0)and i or somePlot(t,r,false),somePlot(t,r,true)end
return P.add(who,important)end
function P.about(p)local t=S.st.towns[p.town]local out={(p.kin==1 and L(-714)or p.kin==2 and L(-715)or'')..S.F(L(-716),p.age,Town.name(t))}
out[#out+1]=p.work>0 and S.F(L(-717),S.T(Town.at(t,p.work).name))or L(-718)out[#out+1]=p.home>0 and S.F(L(-719),S.T(Town.at(t,p.home).name))or L(-720)
if p.lent>0 then out[#out+1]=S.F(L(-721),S.money(p.lent))end
return table.concat(out,' ')end
function P.family(h,t)local r=S.hash(S.st.seed,t.id,77)local home=somePlot(t,r,true)local fam=r//7%#FAMILY+1
h.fam=fam
h.pp[1]={f=true,n=r//3%12+1,s=fam,age=38+r%9,town=t.id,rel=80,met=S.st.day,lent=0,kin=1,home=home,work=somePlot(t,r//11,false)}
h.pp[2]={f=false,n=r//5%12+1,s=fam,age=41+r//13%9,town=t.id,rel=80,met=S.st.day,lent=0,kin=2,home=home,work=somePlot(t,r//17,false)}if home>0 then h.home={town=t.id,plot=home,kin=true}end
end
local function orphan(h)for _,p in ipairs(h.pp)do if p.kin then return end end
local home=h.home
if not(home and home.kin)then return end
home.kin=nil
local t=S.st.towns[home.town]local k,p=Town.at(t,home.plot)if k.cap<=8 and Town.isOpen(t,home.plot)then
home.own=true
S.st.outside=S.st.outside+Town.numOf(p)t.plots[home.plot]=(p&~(255<<8))|2<<16
Town.touch(t)S.news({'0BI','0BI'},t.id)else
home.rent,home.owe=true,0
S.news({'0BJ','0BJ'},t.id)
end
end
function P.closed(t,i)for _,p in ipairs(S.st.hero.pp)do
if p.town==t.id then
if p.work==i then
p.work=0
S.news({'0BK','0BK'},0,P.pairs(p))end
if p.home==i then p.home=somePlot(t,p.n+p.s,true)end
end
end
end
function P.day()local st=S.st
if st.day%28~=0 then return end
for _,p in ipairs(st.hero.pp)do
if p.rel>10 and(p.last or p.met)<st.day-28 then p.rel=p.rel-2 end
if p.lent>0 and st.day-p.lentDay>56 then p.rel=S.clamp(p.rel-6,0,100)end
end
end
function P.year()local st,h=S.st,S.st.hero
for n=#h.pp,1,-1 do
local p=h.pp[n]p.age=p.age+1
local t=st.towns[p.town]if p.age>62 and S.rnd(1000)<=(p.age-60)*(p.age-60)//4 then
S.news({'0BL','0BL'},0,P.pairs(p))if S.Archive then
if p.kin==2 then S.Archive.keep(2,p)
elseif not p.kin and not p.mate and p.rel>=60 and st.day-(p.met or st.day)>=336 then S.Archive.keep(5,p)end
end
table.remove(h.pp,n)orphan(h)elseif p.work==0 and p.age<60 and not p.kin then
local w,_,j=Town.labour(t)if j>=w then p.work=somePlot(t,p.n*7+st.day,false)else
local best,room
for id,q in ipairs(st.towns)do
local qw,_,qj=Town.labour(q)if id~=p.town and qj-qw>(room or 0)then best,room=id,qj-qw end
end
if best then
S.news({'0BM','0BM'},0,Town.pair(st.towns[best]),P.pairs(p))
p.town=best
p.work,p.home=somePlot(st.towns[best],p.n,false),somePlot(st.towns[best],p.s,true)end
end
end
end
end
local function here(h,t,i,p)if not p or p.town~=t.id then return L(-727)end
end
A.CATS[#A.CATS+1]=nil
local act=function(id,name,t)t.id,t.cat,t.name=id,'people',name
t.mins,t.cost,t.tire,t.from,t.to=t.mins or 0,t.cost or 0,t.tire or 0,t.from or 0,t.to or S.DAY+1
A.list[#A.list+1]=t;A.by[id]=t
end
local function warm(p,d)if d>0 then
d=math.max(1,d+Hero.q(5))local h=S.st.hero
local tr=h.traits
if tr and((S.BodyParts.works(h,'ears')>=2 and not(h.things and h.things[16]))or(tr.foreign and h.shifts<156))then d=math.max(1,d*6//10)end
end
p.rel=S.clamp(p.rel+d,0,100);p.last=S.st.day end
act('talk',{'0BO','0BO'},{mins=45,fx={mood=4},
test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.last==S.st.day then return L(-729)end
end,run=function(h,t,i,p)warm(p,4);return S.F(L(-730),P.name(p))end})
act('treat',{'0BR','0BR'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.last==S.st.day then return L(-729)end
end,run=function(h,t,i,p)warm(p,10);return S.F(L(-732),P.name(p))end})act('stay',{'0BT','0BT'},{test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.home==0 or not Town.isOpen(t,p.home)then return L(-734)end
if p.rel<40 then return L(-735)end
end,run=function(h,t,i,p)warm(p,-4);Hero.night('friend');return S.F(L(-736),P.name(p))end})act('tip',{'0BX','0BX'},{mins=20,
test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.work==0 or not Town.isOpen(t,p.work)then return L(-738)end
if p.rel<30 then return L(-735)end
end,run=function(h,t,i,p)local k=Town.at(t,p.work)for _,v in ipairs(Hero.vacancies(t))do
if v.plot==p.work and not Hero.unfit(v.tier,t,v.plot)then
h.tried[v.plot*10+v.tier]=nil
return S.F(L(-739),S.T(k.name),S.T(K.tier[v.tier].name))
end
end
return S.F(L(-740),S.T(k.name))end})act('borrow',{'0Bb','0Bb'},{mins=20,test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.lent>0 then return L(-742)end
if p.rel<60 then return L(-743)end
if p.work==0 then return L(-744)end
end,run=function(h,t,i,p)S.pay({t.id,'folk'},'hero',200,'loan');p.lent,p.lentDay=200,S.st.day
return S.F(L(-745),P.name(p))end})act('repay',{'0Bg','0Bg'},{mins=20,test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.lent==0 then return L(-747)end
if h.cash<p.lent then return L(-226)end
end,run=function(h,t,i,p)S.pay('hero',{t.id,'folk'},p.lent,'loan');p.lent=0;warm(p,5)if S.Memory then S.Memory.remember(p,'paid');S.Self.deed('honest')end
return L(-748)
end})end
do
local S=Sim
local L,A,Hero,Town=S.L,S.A,S.Hero,S.Town
local D={}S.Day=D
local function try(id,i,x)return(A.run(A.by[id],i,x))end
function D.one()local st,h=S.st,S.st.hero
local t=Hero.town()if h.job and h.job.town==t.id and not h.ill and S.weekday()<=6 then try('shift')end
if h.dead then return end
if h.stock<3 then try('buy_food',S.Plan and S.Plan.market(t))end
if h.food<40 and h.stock==0 then if not try('meal')then try('snack')end end
if h.clean<30 then try('wash')end
if h.dead then return end
if S.Plan and not h.ill then S.Plan.evening(h,t)end
if h.dead then return end
if not try('sleep_home')then
local done=false
for _,p in ipairs(h.pp)do if not done and try('stay',nil,p)then done=true end end
if not done and not try('sleep_inn')then try('sleep_out')end
end
end
end
do
local Sim=Sim
local fl,min,max,clamp=math.floor,math.min,math.max,Sim.clamp
local function round(v)return math.floor(v+0.5)end
local L=Sim.L
local function roll(s,k,n)return Sim.hash(s,k)%n+1 end
local free=12345
local V={oy=0,pause=function()end}function V.rollHero(n)free=(free*16807+11)%2147483647;return 1+free//7%n end
function V.cut(x,y,w,h)V.g:rect(round(x),round(y),round(w),round(h),{fill=true,color=0})end
local Face={}Sim.Face=Face
Face.PARTS={{{'0Bj','0Bj'},8},{{'0Bk','0Bk'},16},{{'0Bl','0Bl'},3},{{'02i','02i'},6},{{'0Bm','0Bm'},6},{{'0Bn','0Bn'},6},{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},9},{{'0Bq','0Bq'},9},{{'0Br','0Br'},13},
{{'0Bs','0Bs'},7},{{'0Bt','0Bt'},6},}local S,list=1,nil
local big=true
local sin,cos=math.sin,math.cos
local function smooth(p,open)local n,out=#p/2,{}local function at(i)if open then i=max(1,min(n,i))else i=(i-1)%n+1 end;return p[i*2-1],p[i*2]end
local k=n>18 and 2 or n>12 and 3 or 4
for i=1,open and n-1 or n do
local ax,ay=at(i-1);local bx,by=at(i);local cx,cy=at(i+1);local dx,dy=at(i+2)for q=0,k-1 do
local t=q/k;local t2,t3=t*t,t*t*t
out[#out+1]=0.5*(2*bx+(cx-ax)*t+(2*ax-5*bx+4*cx-dx)*t2+(3*bx-ax-3*cx+dx)*t3)
out[#out+1]=0.5*(2*by+(cy-ay)*t+(2*ay-5*by+4*cy-dy)*t2+(3*by-ay-3*cy+dy)*t3)end
end
if open then out[#out+1],out[#out+2]=p[n*2-1],p[n*2]else out[#out+1],out[#out+2]=out[1],out[2]end
return out
end
local function put(t)if#t>=4 then list[#list+1]=t end end
local function stroke(q,fat)
for k=0,fat or 1 do
local t={}for i=1,min(#q,120),2 do t[i]=round(q[i]*S)+(k==1 and 1 or k==3 and-1 or 0);t[i+1]=round(q[i+1]*S)+(k==2 and 1 or 0)end
put(t)end
end
local function strokes(l,fat)for _,p in ipairs(l)do stroke(p,fat)end end
local function rows(q,gap,cuts,turn)local ca,sa=cos(turn or 0),sin(turn or 0)
local p,y0,y1={},1e9,-1e9
for i=1,#q,2 do local x,y=q[i]*S,q[i+1]*S;p[i],p[i+1]=x*ca+y*sa,y*ca-x*sa;y0,y1=min(y0,p[i+1]),max(y1,p[i+1])end
local open={}local function out(c)if#c.p>(big and 2 or 4)or#c.p==4 and math.abs(c.p[3]-c.p[1])>2 then put(c.p)end end
local function add(c,x,y)if turn then x,y=round(x*ca-y*sa),round(x*sa+y*ca)end;c.p[#c.p+1]=x;c.p[#c.p+1]=y end
for y=fl(y0),fl(y1),gap do
local v,xs=y+0.5,{}for i=1,#p-3,2 do local b,d=p[i+1],p[i+3];if(b<=v)~=(d<=v)then xs[#xs+1]=p[i]+(v-b)/(d-b)*(p[i+2]-p[i])end end
table.sort(xs)local spans={}for i=1,#xs-1,2 do
local a,b=round(xs[i]),round(xs[i+1])-1
if cuts then
local h={}
for _,c in ipairs(cuts)do for e=1,#c-3,2 do local m,n=c[e+1]*S,c[e+3]*S;if(m<=v)~=(n<=v)then h[#h+1]=round((c[e]+(v/S-c[e+1])/(c[e+3]-c[e+1])*(c[e+2]-c[e]))*S)end end end
table.sort(h)for _,x in ipairs(h)do if x>a and x<b then spans[#spans+1]={a,x-1};a=x+1 end end
end
if b>=a then spans[#spans+1]={a,b}end
end
local now={}for _,s in ipairs(spans)do
local c
for k,o in ipairs(open)do if o.a<=s[2]and o.b>=s[1]then c=table.remove(open,k);break end end
if c and#c.p>108 then local n=#c.p;local t={p={c.p[n-1],c.p[n]},a=c.a,b=c.b,x=c.x};out(c);c=t end
if not c then c={p={},x=s[1]};add(c,s[1],y)else
local t=clamp(c.x,max(c.a,s[1]),min(c.b,s[2]))if gap==1 then if t~=c.x then add(c,t,y-1)end;add(c,t,y);c.x=t end
end
local e,f=s[1],s[2];if(c.x-e)>(f-c.x)then e,f=f,e end
if gap>1 or e~=c.x then add(c,e,y)end;add(c,f,y)
c.a,c.b,c.x=s[1],s[2],f;now[#now+1]=c
end
for _,o in ipairs(open)do out(o)end
open=now
end
for _,o in ipairs(open)do out(o)end
end
local function ink(q,cuts)rows(q,1,cuts)end
local function hatch(q,turn,gap)if big then rows(q,gap or 3,nil,turn or 0.8)end end
local function white(q,from)
local y0,y1=1e9,-1e9
for i=2,#q,2 do y0,y1=min(y0,q[i]),max(y1,q[i])end
y0=max(y0,from or y0)for y=fl(y0*S),fl(y1*S),3 do
local v,xs=(y+1.5)/S,{}for i=1,#q-3,2 do local a,b,c,d=q[i],q[i+1],q[i+2],q[i+3];if(b<=v)~=(d<=v)then xs[#xs+1]=a+(v-b)/(d-b)*(c-a)end end
table.sort(xs)for i=1,#xs-1,2 do local a,b=round(xs[i]*S),round(xs[i+1]*S);if b>a then list[#list+1]={a,y,b-a,w=3}end end
end
end
local function cut(x,y,w,h)list[#list+1]={round(x*S),round(y*S),max(1,round(w*S)),w=max(1,round(h*S))}end
local function mirror(h)local out,n={},#h;for i=1,n,2 do out[#out+1]=50+h[i];out[#out+1]=h[i+1]end;for i=n-1,1,-2 do if h[i]>0 then out[#out+1]=50-h[i];out[#out+1]=h[i+1]end end;return out end
local function flip(p)local o={};for i=1,#p,2 do o[i],o[i+1]=100-p[i],p[i+1]end;return o end
local function circle(x,y,r,n,ry)local p={};n=n or 12;for k=0,n do local a=k/n*6.2832;p[#p+1]=x+cos(a)*r;p[#p+1]=y+sin(a)*(ry or r)end;return p end
local function dot(x,y,r)ink(circle(x,y,r,8))end
local SHAPE={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local PARTED={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local HAIR={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},PARTED,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,PARTED,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,PARTED,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,PARTED,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function Face.parse(s)local t={}for n in tostring(s or''):gmatch('%d+')do t[#t+1]=tonumber(n)end
for k,p in ipairs(Face.PARTS)do t[k]=max(1,min(p[2],t[k]or 1))end
return t
end
local DRESS={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local HAT={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function Face.random(sex,s,craft)local function r(k,n)return s and roll(s,990+k,n)or V.rollHero(n)end
local f=sex==2
local function one(k,t)return t[r(k,#t)]end
local hair=f and one(1,{6,7,8,9,10,14,15,16,7,14})or one(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local cloth=DRESS[craft]and r(13,4)>1 and DRESS[craft]or f and one(10,{1,4,3,6,4})or one(10,{1,2,3,5,6,2})local thing=HAT[craft]and r(14,5)<=(craft==24 and 4 or 2)and not(f and HAT[craft]==4)and HAT[craft]or r(11,3)==1 and(f and one(12,{2,9,6,3,9})or one(12,{2,3,4,5,2,12}))or 1
return table.concat({f and one(2,{1,2,4,5,7,8})or r(2,8),hair,r(3,3),f and one(4,{1,2,4,4,6,5})or one(4,{1,2,3,5,6,1}),f and one(5,{2,5,1,4,2})or r(5,6),f and one(6,{1,2,5,1,4})or r(6,6),f and one(7,{1,2,3,3,4,6})or one(7,{1,2,4,5,1,6}),f and 1 or r(8,2)==1 and 1 or r(9,9),cloth,thing,r(15,7),r(16,2)==1 and 1 or r(17,6)},'.')
end
local function hash(s)local n=7;for i=1,#(s or'')do n=(n*31+s:byte(i))%99991 end;return n end
local PROP={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local function build(f,age,mood)local fat=big and 1 or 0
local shade=(age>=58 and f[3]==1)and 3 or age>=66 and 3 or f[3]local pr=PROP[f[11]]if age<15 then pr={12.6,55,1,1};f[8],f[9],f[10],f[1]=1,f[9]%2==1 and 3 or 1,1,f[1]%2==1 and 2 or 3;if f[4]==3 then f[4]=2 end;if f[5]==3 then f[5]=5 end end
local ew,ey,nose,lip=pr[1],pr[2],64+pr[3],75+pr[4]
local shape=SHAPE[f[1]]local w=shape[7]local ex,b=f[10],f[8]local hair=HAIR[f[2]]or nil
if hair and hair[2]and(ex==4 or ex==5 or ex==10 or ex==11)and not hair[1]and not hair.two then hair=HAIR[2]end
local function mass(p,strands,turn)local st={}for k,q in ipairs(strands or{})do st[k]=smooth(q,true)end
if shade==1 then ink(p,big and st or nil)else white(p);if shade==2 then if big then rows(p,2,st,1.2)else rows(p,2,nil,1.2)end else for _,q in ipairs(st)do stroke(q,0)end end;stroke(p,fat)end
end
if hair and hair[1]then mass(smooth(hair[1]),hair[4])end
local back=hair and hair[1]
if back then white({38,74,62,74,63,100,37,100,38,74})end
strokes({smooth({39,78,38.5,90,34,96},true),smooth({61,78,61.5,90,66,96},true)},fat)rows({40,80,60,80,61,92,54,94,40,87,40,80},big and 2 or 3)local c=f[9]local body=smooth({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local shut={table.unpack(body)};shut[#shut+1],shut[#shut+2]=0,113
if back or c~=2 and c~=6 and c~=7 then white(shut,not back and 96)end
local tie={48,100,52,100,54,113,46,113,48,100}if c==1 then strokes({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},fat);dot(52.5,107,1);hatch({70,96,95,102,100,113,76,113,70,96})
elseif c==2 then ink(shut);white({37,91,50,114,63,91,50,98,37,91});strokes({{37,91,43,103,50,99,57,103,63,91}},0);ink(tie);cut(24,103,8,1);cut(30,96,1,9);cut(69,96,1,9)elseif c==3 then strokes({smooth({36,91,42,98,50,100,58,98,64,91},true),smooth({33,94,40,102,50,104,60,102,67,94},true)},fat);for k=0,5 do local x=8+k*14;stroke({x,111,x+4,105,x+8,111,x+12,105},0)end
elseif c==4 then rows(shut,3,{smooth({34,93,41,106,50,110,59,106,66,93},true)},-0.6);white(smooth({36,90,42,104,50,108,58,104,64,90,50,98}));stroke(smooth({35,92,41,105,50,109,59,105,65,92},true),fat);for k=0,6 do local a=0.5+k*0.357;dot(50+cos(a)*12,91+sin(a)*9,1.3)end
elseif c==5 then rows(shut,2,nil,0.5);white({37,91,50,114,63,91,50,98,37,91});strokes({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},fat)elseif c==6 then ink(shut);ink({37,84,63,84,65,97,35,97,37,84});cut(38,90,24,1);cut(38,94,24,1)
elseif c==7 then ink(shut);white({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for k=0,2 do cut(49,103+k*4,2.4,2.4)end;for _,q in ipairs({8,78})do cut(q,100,14,1);cut(q,103,14,1)end;cut(34,97,1,8);cut(65,97,1,8)elseif c==8 then strokes({{37,92,43,102,50,99,57,102,63,92}},fat);ink({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});cut(33,101,3,3);cut(64,101,3,3);cut(43,109,14,1)
else strokes({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},fat);hatch({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);stroke(smooth({33,94,34,106,42,110,44,107},true),2);stroke(smooth({67,94,68,103,66,108},true),2);dot(66,109,2.4)end
stroke(body,fat)for _,q in ipairs({-1,1})do local e=smooth({50+q*(w-2),46,50+q*(w+3),43,50+q*(w+5.5),48,50+q*(w+3.5),56,50+q*(w-1),61});if back then white(e)end;stroke(e,fat);if big then stroke(smooth({50+q*(w+3),47,50+q*(w+0.5),51,50+q*(w+2.5),55},true),0)end end
local skin=smooth(mirror(shape));white(skin,not back and 74)local sh={50+shape[5]+0.5,shape[6],50+shape[7],shape[8],50+shape[9],shape[10],50+shape[11],shape[12],50+shape[13],shape[14],50+shape[13]-4,shape[14]-2,50+shape[11]-6,shape[12]-3,50+shape[9]-9,shape[10],50+shape[7]-5,shape[8]+3,50+shape[5]-3,shape[6]+2}
hatch(smooth(sh),0.85);stroke(skin,fat)local e=f[4]for _,q in ipairs({-1,1})do
local x=50+q*ew
local function P(...)local t={...};for i=1,#t,2 do t[i]=x+q*t[i];t[i+1]=ey+t[i+1]end;return t end
local h=e==2 and 4.2 or e==3 and 2 or e==5 and 2.6 or 3.3
local up=e==6 and smooth(P(-6.5,1.5,-2,-2.6,3,-h-0.4,7.5,-2.2),true)or e==5 and smooth(P(-6.5,-0.6,-2,-h,3,-h+0.4,7,1.4),true)or smooth(P(-6.5,0.8,-2.5,-h+0.3,2.5,-h,7,-0.2),true)
local low=smooth(P(-6.5,0.8,-2,h*0.75,3,h*0.7,7,e==6 and-2 or e==5 and 1.4 or-0.2),true)local iris=e==2 and 2.7 or 2.4
ink(circle(x,ey-(e==3 and 0.2 or 0.5),iris,10,min(iris,h-0.4)))if big then cut(x-1.3,ey-1.9,1.1,1.1)end
stroke(up,big and 2 or Face.coarse and 0 or 1);if not Face.coarse then stroke(low,0)end
if big and e~=3 then stroke(smooth(P(-5,-h-1.2,1,-h-2.6,7,-h+0.2),true),0)end
if e==4 then strokes({P(6.5,-0.4,10,-3),P(4.5,-2.4,7.5,-5.6),P(2,-3.2,3.6,-6.4)},0)end
if e==5 or age>=50 then stroke(smooth(P(-5,h+1.8,1,h+3.6,6,h+1.4),true),0)end
if big then hatch(P(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),q>0 and 0.9 or 2.2,2)end
local r=f[5]local t=r==3 and 3.6 or r==5 and 1 or r==6 and 3 or 2.2
local a,m,z=-9.5,-10.5,-7.5
if r==2 then a,m,z=-8.5,-12.5,-8 elseif r==4 then a,m,z=-11.5,-10.5,-6 elseif r==6 then a,m,z=-7,-10,-10.5 elseif r==1 then a,m,z=-9.5,-10,-9 end
ink(smooth(P(-8,a,0,m,8.5,z,1,m+t,-7.5,a+t)))
end
local n=f[6]local nw=n==4 and 7 or n==5 and 5 or n==1 and 4.2 or 5.2
local ny=nose+(n==2 and 2 or n==3 and 2.5 or n==1 and-1 or 0)local bx=n==3 and 4.5 or n==6 and 4.5 or 2.6
local ridge=n==5 and smooth({52.5,ny-8,53,ny-5},true)or smooth({53.5,ey-2,50+bx-(n==2 and 0.6 or 0),(ey+ny)/2-1,n==6 and 51 or 52.5,ny-5,54,ny-2},true)
stroke(ridge,n==3 and fat or 0)if n==5 then stroke(circle(50,ny-2.5,4,12,3.6),0)end
stroke(smooth({50-nw,ny-3,50-nw-0.6,ny,50-nw+2,ny+1.2,47.5,ny+0.4,50,ny+2,52.5,ny+0.4,50+nw-2,ny+1.2,50+nw+0.6,ny,50+nw,ny-3},true),0)ink(circle(50-nw*0.52,ny+0.4,1.5,8,0.9));ink(circle(50+nw*0.52,ny+0.4,1.5,8,0.9))
hatch({53,ey+4,56,ny-6,50+nw+2,ny-2,53.5,ny-3,53,ey+4},0.6,2)if big then strokes({{49,ny+4,48.6,lip-4},{51,ny+4,51.4,lip-4}},0)end
local m=mood==1 and(f[7]==6 and 6 or 2)or mood==2 and 5 or f[7]local l,r,mid=-1,-1,0
if m==2 or m==6 then l,r,mid=-2.6,-2.6,1.2 elseif m==4 then l,r=0.6,-3 elseif m==5 then l,r,mid=2,2,-0.6 end
if m==6 then
local o=smooth({39,lip+l,50,lip-0.5,61,lip+r,57,lip+5,50,lip+7,43,lip+5});ink(o);cut(42.5,lip+0.6,15,2)else
local ul=m==3 and 3.6 or 2
ink(smooth({40,lip+l,46,lip-ul,50,lip-ul+1,54,lip-ul,60,lip+r,55,lip+mid+0.7,50,lip+mid+1,45,lip+mid+0.7}))
stroke(smooth({39,lip+l,45,lip+mid+0.6,50,lip+mid+0.8,55,lip+mid+0.6,61,lip+r},true),fat)stroke(smooth({43.5,lip+mid+(m==3 and 4 or 3),50,lip+mid+(m==3 and 6 or 4.6),56.5,lip+mid+(m==3 and 4 or 3)},true),0)end
if big and b~=4 and b~=5 and b~=8 then hatch({45,lip+7,55,lip+7,53,lip+9.5,47,lip+9.5,45,lip+7},0,2)end
if m==2 and big then strokes({smooth({37,lip-5,35,lip-2,36,lip+1},true),smooth({63,lip-5,65,lip-2,64,lip+1},true)},0)end
local jaw=shape[16]-89
if b==5 or b==8 then
local d=b==8 and 14 or 0
local p=smooth({50-w+0.5,50,50-w,66,34,84+jaw+d*0.5,42,94+jaw+d,50,97+jaw+d,58,94+jaw+d,66,84+jaw+d*0.5,50+w,66,50+w-0.5,50,50+w-5,62,61,lip-6,50,lip-5,39,lip-6,50-w+5,62})
mass(p,{{30,70,37,84+jaw,43,93+jaw+d},{42,84,46,92+jaw+d},{57,84,54,93+jaw+d},{70,70,63,84+jaw,58,92+jaw+d}})local o=circle(50,lip+1.5,9.5,12,4.6);white(o);ink(smooth({42,lip+l*0.4,50,lip-1,58,lip+r*0.4,50,lip+1.6}));stroke(smooth({44,lip+3.4,50,lip+4.8,56,lip+3.4},true),0)
elseif b==4 then mass(smooth({43,lip+7,50,lip+5.5,57,lip+7,56,93+jaw,50,99+jaw,44,93+jaw}),{{47,lip+8,48,96+jaw},{53,lip+8,52,96+jaw}})elseif b==6 then for k=0,33 do local a=0.2+k*0.083;local q=w-4-k%3*3;local x,y=50+cos(a)*q,66+sin(a)*(20+jaw-k%2*5);if y>lip+3 or x<38 or x>62 then stroke({x,y,x+0.4,y+1.6},0)end end
elseif b==7 or b==9 then for _,q in ipairs({false,true})do local p={50-w-0.5,42,50-w+4,42,50-w+6,64,50-w+8,72,50-w+2,70,50-w-0.5,42};mass(q and flip(p)or p)end end
if b==2 or b==5 or b==8 then mass(smooth({50,lip-6.5,57,lip-6,64,lip-0.5,56,lip-1.5,50,lip-2.4,44,lip-1.5,36,lip-0.5,43,lip-6}),{{43,lip-2,47,lip-5},{57,lip-2,53,lip-5}})
elseif b==3 or b==9 then mass(smooth({50,lip-6,57,lip-5.6,65,lip-7,70,lip-10,69,lip-4,60,lip-0.6,50,lip-2.2,40,lip-0.6,31,lip-4,30,lip-10,35,lip-7,43,lip-5.6}))end
if age>=40 then strokes({smooth({42.5,ny,37.5,lip-4,37,lip+1},true),smooth({57.5,ny,62.5,lip-4,63,lip+1},true)},0)end
if age>=52 then strokes({smooth({37,33,50,31.5,63,33},true),smooth({40,29,50,27.5,60,29},true)},0)end
if age>=60 then for _,q in ipairs({-1,1})do local x=50+q*(ew+8);strokes({{x,ey-1,x+q*4,ey-4},{x,ey+1,x+q*4.5,ey+1},{x,ey+3,x+q*4,ey+5.5}},0)end;strokes({smooth({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local k=f[12]if k==2 then for q=0,10 do local x=q%2==0 and 34+q*1.1 or 56+q*1.1;dot(x,ny-5+q*7%5,0.45)end
elseif k==3 then dot(62,lip-3,1.3)elseif k==4 then strokes({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif k==5 then strokes({smooth({50,84+jaw,49.4,86+jaw,50,88+jaw},true),smooth({35,71,33.6,74,35,77},true),smooth({65,71,66.4,74,65,77},true)},0)
elseif k==6 then stroke({47.5,ey-9,48.6,ey-5},0);stroke({52.5,ey-9,51.4,ey-5},0)end
if hair and hair[2]then
if hair[2]=='curls'then
local p={}for q=0,14 do local a=3.35+q*0.253;local d=q%2==0 and 38 or 32;p[#p+1]=50+cos(a)*d;p[#p+1]=42+sin(a)*(d+2)end
for q=7,0,-1 do local a=3.4+q*0.5;p[#p+1]=50+cos(a)*25;p[#p+1]=43+sin(a)*(q%2==0 and 17 or 22)end
local st={};for q=0,6 do local a=3.6+q*0.4;local x,y=50+cos(a)*30,41+sin(a)*29;st[#st+1]={x-3,y+2,x-1,y-2,x+3,y-1,x+2,y+3}end
mass(smooth(p),st)else
local p=smooth(hair[2]);mass(p,hair[3]);if hair.two then mass(flip(p))end
end
if hair.bun then mass(circle(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if hair.crown then for q=0,8 do local a=3.5+q*0.348;mass(circle(50+cos(a)*31,36+sin(a)*31,5.6,10,4.4))end end
if hair.braid then for q=0,4 do mass(circle(81-q*0.6,62+q*9,6.4-q*0.5,10,5.4),{{78-q,60+q*9,83-q,65+q*9}})end;ink({76,102,84,102,84,105,76,105,76,102})end
end
if ex==2 then for _,q in ipairs({-1,1})do stroke(circle(50+q*ew,ey,8.6,18),fat);stroke({50+q*(ew+8.6),ey-1,50+q*w,ey-3},fat)end;stroke(smooth({50-ew+8.4,ey-1,50,ey-3,50+ew-8.4,ey-1},true),fat)elseif ex==3 then for _,q in ipairs({-1,1})do local x=50+q*ew;stroke({x-9,ey-6,x+9,ey-6,x+7.5,ey+6,x-7.5,ey+6,x-9,ey-6},3);ink({x-9.5,ey-7,x+9.5,ey-7,x+9,ey-4.5,x-9,ey-4.5,x-9.5,ey-7});stroke({50+q*(ew+9),ey-5,50+q*w,ey-4},2)end;stroke({47,ey-3.5,53,ey-3.5},2)
elseif ex==4 then local p=smooth({14,31,15,14,34,2,66,1,86,13,86,31,50,25});white(p);rows(p,2,{smooth({24,24,34,10,52,6},true),smooth({60,23,68,12,76,12},true)},0.9);stroke(p,fat);ink(smooth({19,31,50,24,81,31,76,37,50,32,24,37}))elseif ex==5 then ink({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{smooth({32,12,36,3,44,1},true)});ink(smooth({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));cut(25,17,50,1);cut(25,20.5,50,1)
elseif ex==6 then
local p=smooth({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});white(p);stroke(p,fat);strokes({smooth({26,30,38,16,58,10},true),smooth({18,60,20,78,34,92},true),smooth({82,60,80,78,66,92},true),smooth({46,94,40,104,36,108},true),smooth({54,94,60,104,66,108},true)},0)
for q=0,10 do local a=3+q*0.33;dot(50+cos(a)*34,46+sin(a)*36,1.6)end
elseif ex==7 then strokes({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif ex==8 then ink(circle(50-ew,ey,8.6,14,7.6));strokes({{50-ew-7,ey-4,50-w,ey-12},{50-ew+6,ey-5,50+w-2,25}},2)
elseif ex==9 then for _,q in ipairs({-1,1})do local x=50+q*(w+3.5);stroke({x,58,x,61},0);dot(x,64,2.6);if big then cut(x-1.2,62.6,1,1)end end
elseif ex==10 then local p=smooth({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});white(p);stroke(p,fat);strokes({smooth({36,18,34,4,30,-2},true),smooth({50,16,50,2},true),smooth({64,18,66,4,70,-2},true)},0);stroke(smooth({23,20,50,16,77,20},true),fat)
elseif ex==11 then ink(smooth({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local p={20,20,50,15,80,20,80,28,50,23,20,28,20,20};white(p);stroke(p,fat);dot(50,10,3);cut(48.5,4,3,10);cut(46,7.5,8,2.4);ink(smooth({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif ex==13 then for _,q in ipairs({-1,1})do ink(circle(50+q*ew,ey,9,14,7.4))end;strokes({{50-ew,ey-3,50+ew,ey-3},{50-ew-8,ey-2,50-w,ey-4},{50+ew+8,ey-2,50+w,ey-4}},1)elseif ex==12 then ink(smooth({58,lip+1,70,lip+6,72,lip+3,82,lip+3,81,lip+14,73,lip+14,71,lip+9,58,lip+3.5}));cut(74,lip+3.4,6,1);strokes({smooth({77,lip,80,lip-6,76,lip-12,80,lip-18},true)},0)end
end
local cache,order={},{}function Face.draw(g,x,y,scale,look,age,mood)V.g=g
V.pause(3)age=age or 30
local band=age<15 and 10 or age>=66 and 66 or age>=60 and 60 or age>=58 and 58 or age>=52 and 52 or age>=50 and 50 or age>=40 and 40 or 30
local key=scale..':'..tostring(look)..':'..band..':'..(mood or 0)
local l=cache[key]if not l then
S,list,big=scale,{},scale>=0.7 and not Face.coarse
build(Face.parse(look),band,mood)V.pause(3)l={}for k,p in ipairs(list)do
if k%60==0 then V.pause(1)end
local b={p.w or 0}for i=1,#p do b[i+1]=clamp(p[i]+40,0,255)end
l[k]=string.pack('>s2',string.char(table.unpack(b)))
end
list=nil
l=table.concat(l)cache[key]=l;order[#order+1]=key
if#order>4 then cache[table.remove(order,1)]=nil end
end
x,y=round(x),round(y)local at=1
while at<=#l do
local n=string.unpack('>I2',l,at)local start=at+2
at=start+n
local w=l:byte(start)if w>0 then local a,b,c=l:byte(start+1,start+3);V.cut(x+a-40,y+b-40,c-40,w)
else
local t,o={l:byte(start+1,at-1)},y+V.oy-40
for i=1,#t,2 do t[i],t[i+1]=t[i]+x-40,t[i+1]+o end
V.g:polyline(t)end
end
end
function Face.forget()cache,order={},{}end
Face.hash=hash
Face.dice=V.rollHero
function Face.seed(n)free=n%2147483647+1 end
function Face.hero(g,x,y,scale,h,mood)
h=h or Sim.st.hero
Face.draw(g,x,y,scale,h.look,h.age or Sim.Hero.age(),mood)end
function Face.who(g,x,y,scale,p,mood)if not p.look then p.look=Face.random(p.f and 2 or 1,(p.n or 1)*977+(p.s or 1)*131+(p.f and 7 or 0))end
Face.draw(g,x,y,scale,p.look,p.age or 30,mood)
end
end
do
local S=Sim
local L=S.L
local U={stack={},hits={},page=1,pages=1,screens={},heavy={}}S.U=U
local W,H,PAD,TOP,DOCK=480,800,16,86,706
local BOT=700
local fonts={}local function font(n)local f=fonts[n]if not f then
local F=ctx and ctx.fonts
local ok,v=pcall(function()return F:size(n)end)
f=ok and v or F and F.small
fonts[n]=f
end
return f
end
U.font=font
local function width(s,n)local f=font(n);return f and f.measure and f:measure(s)or#s*n//2 end
U.width=width
local g
local function text(x,y,s,n)g:text(x,y,s,{font=font(n)})end
U.text=text
local function fill(x,y,w,h)g:rect(x,y,w,h,{fill=true})end
U.fill=fill
function U.round(x,y,w,h,r)r=r or 8
if r*2>h then r=h//2 end
local q=r*3//10
g:polyline({x+r,y,x+w-r,y,x+w-q,y+q,x+w,y+r,x+w,y+h-r,x+w-q,y+h-q,x+w-r,y+h,x+r,y+h,x+q,y+h-q,x,y+h-r,x,y+r,x+q,y+q,x+r,y})end
local function foot(x,y,w,h,r)r=r or 8
g:polyline({x+r-2,y+h+1,x+w-r+2,y+h+1,x+w-r,y+h+2,x+r,y+h+2})
end
function U.paper(x,y,w,h)g:rect(x,y,w,h,{fill=true,color=0})end
local wrapped,wrapCount={},0
local function wrap(s,n,w)local key=n..':'..w..':'..s
local out=wrapped[key]if out then return out end
out={}for para in(s..'\n'):gmatch('(.-)\n')do
local line=''for word in para:gmatch('%S+')do
local try=line==''and word or line..' '..word
if line~=''and width(try,n)>w then out[#out+1]=line;line=word else line=try end
end
out[#out+1]=line
end
if wrapCount>=96 then wrapped,wrapCount={},0 end
wrapCount=wrapCount+1
wrapped[key]=out
return out
end
U.wrap=wrap
S.on('begin',function()U.hits={}end);S.on('load',function()U.hits={}end)
U.TIGHT=3000
function U.lean(name)if name=='map'and S.TownArt then S.TownArt.forget()elseif name=='place'and S.Map then S.Map.forget()end
if name~='house'and name~='repair'and S.House then S.House.forget()end
if S.memKB()<U.TIGHT then return end
S.collect()if S.memKB()<U.TIGHT-150 then return end
if name~='map'and S.Map then S.Map.forget()end
if name~='place'and S.TownArt then S.TownArt.forget()end
S.collect()end
function U.pad(b,limit,get,set)limit=math.max(0,limit)if get()>limit then set(limit)end
b[#b+1]={'img',282,function(g,x,y,w)local sum=get()
U.round(x,y,w,48);U.mid(x,w,y+9,S.money(sum*100),26,true)local function key(c,r,kw,label,fn)U.btn(x+c*90,y+58+r*56,kw,46,label,fn)end
local function add(n,mul)return function()local v=get();set(v>(limit-n)//mul and limit or v*mul+n)end end
for n=1,9 do key((n-1)%3,(n-1)//3,84,tostring(n),add(n,10))end
key(0,3,84,'0',add(0,10));key(1,3,84,'00',add(0,100));key(2,3,84,L(-760),function()set(get()//10)end)key(3,0,178,L(-761),function()set(limit)end);key(3,1,178,L(-762),function()set(limit//2)end)key(3,2,178,L(-763),function()set(limit//10)end);key(3,3,178,L(-764),function()set(0)end)
end}end
function U.tabs(names,cur,pick)return{'img',48,function(g,x,y,w)local bw=(w-(#names-1)*4)//#names
for k,s in ipairs(names)do U.btn(x+(k-1)*(bw+4),y,bw,40,s,function()U.page=1;pick(k)end,false,cur==k)end
end}end
local sumv=0
function U.sum(title,text,limit,label,fn)sumv=0;U.go('sum',{title,text,limit,label,fn})end
U.screens.sum=function(a)if not a then return{{'h',''}}end
local b={{'h',a[1]}}if a[2]then b[2]={'s',a[2]}end
U.pad(b,a[3]//100,function()return sumv end,function(v)sumv=v end)b[#b+1]={'b',a[4]..' '..S.money(sumv*100),function()local n=sumv*100
U.back();sumv=0
local r=a[5](n)if type(r)=='string'then S.note(r)end
S.save()end,nil,sumv<1 and L(-765)or nil}return b
end
function U.ask(title,text,label,fn,arg,ownSave)U.go('ask',{title,text,label,fn,arg,ownSave})end
function U.go(name,arg)
local prev=U.stack[#U.stack]if prev then prev.page=U.page end
U.stack[#U.stack+1]={name,arg};U.page=1;wrapped,wrapCount={},0;U.lean(name)end
function U.link(name)return function()U.go(name)end
end
function U.back()if#U.stack>1 then U.stack[#U.stack]=nil;U.page=U.stack[#U.stack].page or 1;wrapped,wrapCount={},0;U.lean(U.stack[#U.stack][1]);return true end
return false
end
function U.home(name,arg)U.stack={};U.go(name or'town',arg)end
function U.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function hit(x,y,w,h,fn)U.hits[#U.hits+1]={x,y,w,h,fn}end
U.hit=hit
local function tall(b)local kind=b[1]
if kind=='h'then b.lines=wrap(b[2],26,W-2*PAD);return#b.lines*32+8
elseif kind=='t'then b.lines=wrap(b[2],20,W-2*PAD);return#b.lines*26+6
elseif kind=='note'then b.lines=wrap(b[2],20,W-2*PAD-20);return#b.lines*26+22
elseif kind=='s'then b.lines=wrap(b[2],16,W-2*PAD);return#b.lines*21+4
elseif kind=='r'then
b.up=width(b[2],20)>162
b.lines=wrap(tostring(b[3]or''),20,W-2*PAD-170)return#b.lines*26+2+(b.up and 26 or 0)elseif kind=='bar'then b.up=width(b[2],20)>162;return b.up and 56 or 28
elseif kind=='slide'then return 80
elseif kind=='gap'then return b[2]or 10
elseif kind=='b'then
local sub=b[4]and width(b[4],16)+14 or 0
b.lines=wrap(b[2],20,W-2*PAD-24-sub)b.why=b[5]and wrap(b[5],16,W-2*PAD-24)or nil
return#b.lines*26+16+(b.why and#b.why*21 or 0)+8
elseif kind=='g'then return((#b-1)+1)//2*52
elseif kind=='img'then return b[2]end
return 0
end
local function draw(b,y)local kind=b[1]if kind=='h'then
for i,line in ipairs(b.lines)do text(PAD,y+(i-1)*32,line,26)end
elseif kind=='t'then
for i,line in ipairs(b.lines)do text(PAD,y+(i-1)*26,line,20)end
elseif kind=='note'then
local h=#b.lines*26+12
U.round(PAD,y,W-2*PAD,h,6);fill(PAD+5,y+6,3,h-12)for i,line in ipairs(b.lines)do text(PAD+16,y+6+(i-1)*26,line,20)end
elseif kind=='s'then
for i,line in ipairs(b.lines)do text(PAD,y+(i-1)*21,line,16)end
elseif kind=='r'then
text(PAD,y,b[2],20)if b.up then y=y+26 end
for i,line in ipairs(b.lines)do text(PAD+170,y+(i-1)*26,line,20)end
elseif kind=='bar'then
local v=S.clamp(b[3],0,100)text(PAD,y,b[2],20)if b.up then y=y+28 end
U.round(PAD+170,y+5,222,16,5)if v>0 then fill(PAD+173,y+8,math.max(2,v*216//100),10)end
text(PAD+402,y,tostring(b[4]or b[3]),20)
elseif kind=='slide'then
local shown=tostring(b[6]or b[3])text(PAD,y,b[2],20)U.bold(W-PAD-width(shown,20),y-1,shown,20)U.scale(PAD+12,y+30,W-2*PAD-24,b[3],b[4],b[7]or'1',b[8]or tostring(b[4]),b[5])elseif kind=='b'then
local h=#b.lines*26+16
local off=b[5]~=nil
if off then g:line(PAD+8,y+h-1,W-PAD-8,y+h-1)else U.round(PAD,y,W-2*PAD,h);foot(PAD,y,W-2*PAD,h)end
for i,line in ipairs(b.lines)do text(PAD+12,y+8+(i-1)*26,line,20)end
if b[4]then text(W-PAD-10-width(b[4],16),y+11,b[4],16)end
if b.why then for i,line in ipairs(b.why)do text(PAD+12,y+h+2+(i-1)*21,line,16)end end
if not off and b[3]then hit(PAD,y,W-2*PAD,h,b[3])end
elseif kind=='g'then
local cw=(W-2*PAD-12)//2
for n=2,#b do
local x,yy=PAD+(n%2)*(cw+12),y+(n-2)//2*52
U.round(x,yy,cw,44);foot(x,yy,cw,44)if b[n][3]then U.round(x+3,yy+3,cw-6,38,6);fill(x+10,yy+18,8,8)end
local s=b[n][1]local size=width(s,20)>cw-16 and 16 or 20
text(x+(cw-width(s,size))//2,yy+(size==20 and 10 or 13),s,size)hit(x,yy,cw,44,b[n][2])end
elseif kind=='img'then b[3](g,PAD,y,W-2*PAD,b[2])end
end
local function bold(x,y,s,n)text(x,y,s,n);text(x+1,y,s,n)end
U.bold=bold
function U.scale(x,y,w,i,n,lo,hi,set)if n<2 then return end
local at=x+(w-1)*(S.clamp(i,1,n)-1)//(n-1)if at>x then fill(x,y+12,at-x,5)end
g:rect(x,y+12,w,5)local marks=n>21 and 21 or n
for k=1,marks do local t=x+(w-1)*(k-1)//(marks-1);g:line(t,y+19,t,y+24)end
fill(at-9,y,19,29);U.paper(at-7,y+2,15,25)for k=-3,3,3 do g:line(at+k,y+7,at+k,y+21)end
text(x-4,y+30,lo,16);text(x+w+4-width(hi,16),y+30,hi,16)local x0=math.max(0,x-14)hit(x0,y-8,math.min(479,x+w+14)-x0,52,function(px)set(S.clamp(((px-x)*(n-1)+(w-1)//2)//(w-1)+1,1,n))end)
end
local function mid(x,w,y,s,n,heavy)local tx=x+(w-width(s,n))//2;if heavy then bold(tx,y,s,n)else text(tx,y,s,n)end end
U.mid=mid
function U.btn(x,y,w,h,label,fn,heavy,on)U.round(x,y,w,h)if on then fill(x+8,y+h-5,w-16,3)else foot(x,y,w,h)end
if heavy then U.round(x+3,y+3,w-6,h-6,6)end
local size=width(label,20)>w-12 and 16 or 20
mid(x,w,y+(h-size)//2-3,label,size,heavy or on)if fn then hit(x,y,w,h,fn)end
end
U.foot=foot
local function play(x,y,h)local p,flip={},false
for k=0,h do
local w=(h//2-math.abs(k-h//2))*3//2
local a,b=x,x+w
if flip then a,b=b,a end;flip=not flip
p[#p+1]=a;p[#p+1]=y+k;p[#p+1]=b;p[#p+1]=y+k
end
g:polyline(p)end
local function chevron(x,y,left)local d=left and-1 or 1
for q=0,1 do g:polyline({x-d*4+q,y-8,x+d*4+q,y,x-d*4+q,y+8})end
end
U.chevron=chevron
local TABS={{'map',{'0B+','0B+'}},{'place',{'0B-','0B-'}},{'hero',{'0C0','0C0'}},{'deals',{'0C1','0C1'}},{'journal',{'0C2','0C2'}}}
local WD={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}U.bare={start=true,new=true,gen=true,dead=true}U.plain={}U.dealsMore,U.spotMore,U.personMore={},{},{}local function frame()local st=S.st
local h=st and st.hero
local top=U.stack[#U.stack]if U.plain[top[1]]then return end
if not h or U.bare[top[1]]then
bold(PAD,8,'Life17',20)g:line(0,38,W,38)if#U.stack>1 then
U.btn(PAD,738,140,48,L(-771),function()U.back()end)end
return
end
bold(8,7,S.clock(),20)bold(78,7,S.money(h.cash),20)
local x=W-8
local x1=x
for _,v in ipairs{{L(-772),h.mood,25},{L(-773),h.food,25},{L(-774),h.energy,25},{L(-775),h.health,35}}do
local s=v[1]..' '..v[2]local bad=v[2]<v[3]local w=width(s,17)x=x-w
if bad then bold(x,9,s,17);g:rect(x-4,5,w+8,26)else text(x,9,s,17)end
x=x-12
end
if U.screens.body and top[1]~='body'then hit(x,0,x1-x,34,U.link('body'))end
g:line(0,34,W,34);g:line(0,35,W,35)local deep=#U.stack>1
if deep then
chevron(22,57,true)hit(0,36,60,44,function()U.back()end)else
for k=0,2 do fill(14,47+k*9,32,4)end
hit(0,36,60,44,U.link('menu'))
end
fill(60,36,2,44)bold(70,39,S.T(WD[S.weekday()]),17)text(70,58,string.format('%02d.%02d.%d',st.day%28+1,S.month(),S.year()),16)fill(198,36,2,44)local job=h.job
local line1=S.Hero.post(h)or L(-776)line1=S.cap(line1)local line2=S.Town.name(S.Hero.town())
if width(line1,17)>138 then line1=wrap(line1,17,138)[1]end
bold(208,39,line1,17);text(208,58,line2,16)hit(200,36,150,44,function()U.home('deals');U.go('work')end)for i=1,2 do
local bx=352+(i-1)*64
fill(bx,36,2,44)for k=1,i do play(bx+33-i*7+(k-1)*13,41,14)end
mid(bx,64,59,i==1 and L(-777)or L(-778),16,true)hit(bx,36,64,44,function()S.Day.live(i==1 and 1 or 7)end)end
g:line(0,80,W,80);g:line(0,81,W,81)g:line(0,DOCK-1,W,DOCK-1)local root=U.stack[1][1]for i,tab in ipairs(TABS)do
local bx=(i-1)*96
local on=root==tab[1]if on then fill(bx+8,DOCK,80,6)end
S.Map.pic(g,tab[1],bx+48,743)mid(bx,96,774,S.T(tab[2]),16,on)hit(bx,DOCK,96,94,function()U.home(tab[1])end)end
if U.pages>1 then
local y,bw=656,150
U.round(PAD,y,bw,42);chevron(PAD+22,y+21,true);mid(PAD+20,bw-20,y+10,L(-779),20)
hit(PAD,y,bw,42,function()U.page=(U.page-2)%U.pages+1 end)mid(0,W,y+10,U.page..' / '..U.pages,20)U.round(W-PAD-bw,y,bw,42);foot(W-PAD-bw,y,bw,42);chevron(W-PAD-22,y+21);mid(W-PAD-bw,bw-20,y+10,L(-780),20)hit(W-PAD-bw,y,bw,42,function()U.page=U.page%U.pages+1 end)
end
end
local function split(blocks,foot)local pages,page,used={{}},1,0
for n,b in ipairs(blocks)do
b.tall=b.tall or tall(b)local nx=blocks[n+1]local need=b.tall+((b[1]=='h'or b[1]=='s'and nx and nx[1]=='b')and nx and(nx.tall or tall(nx))or 0)if used>0 and used+need>foot-TOP then page=page+1;pages[page]={};used=0 end
if not(b[1]=='gap'and used==0)then
pages[page][#pages[page]+1]=b
used=used+b.tall
end
end
return pages
end
function U.draw(canvas)g=canvas
U.hits={}g:clear(0)local top=U.stack[#U.stack]if not top then return end
if U.busy then frame();mid(0,W,380,U.busy,22,true);U.hits={};return end
local blocks=U.screens[top[1]](top[2])or{}local note=S.saveError and L(-781)or S.said
if note and(top[1]=='start'or top[1]=='hero'or not(blocks[1]and blocks[1][1]=='img'))then table.insert(blocks,2,{'note',note})end
local bare=not(S.st and S.st.hero)or U.bare[top[1]]local pages=split(blocks,bare and 730+TOP-46 or 700)if#pages>1 and not bare then pages=split(blocks,650)end
U.pages=#pages
if U.page>U.pages then U.page=U.pages end
if bare and U.pages>1 then
local more=U.page<U.pages and L(-780)or L(-782)
U.btn(W-PAD-140,738,140,48,more,function()U.page=U.page%U.pages+1 end,true)end
local y=bare and 46 or TOP
for _,b in ipairs(pages[U.page])do draw(b,y);y=y+b.tall end
frame()end
function U.tap(x,y)for n=#U.hits,1,-1 do
local h=U.hits[n]if x>=h[1]and x<h[1]+h[3]and y>=h[2]and y<h[2]+h[4]then
S.said=nil
h[5](x,y)return true
end
end
return false
end
function U.swipe(u,v)local far=math.abs(u)+math.abs(v)local top=U.stack[#U.stack]if far>30 and top and top[1]=='map'and S.Map and not S.Map.big then S.said=nil;S.Map.swipe(u,v);return true end
if far>90 and U.pages>1 then
local d=(math.abs(u)>math.abs(v)and u or v)<0 and 1 or-1
U.page=S.clamp(U.page+d,1,U.pages)return true
end
return false
end
function U.key(k)if k=='back'then return U.back()end
local top=U.stack[#U.stack]if top and top[1]=='map'and S.Map and not S.Map.big then
local d=({left={-1,0},right={1,0},up={0,-1},down={0,1}})[k]
if d then S.Map.move(d[1],d[2]);return true end
end
if U.pages>1 then
if k=='down'or k=='right'then U.page=U.page%U.pages+1
elseif k=='up'or k=='left'then U.page=(U.page-2)%U.pages+1 end
end
return true
end
end
do
local S=Sim
local U,L=S.U,S.L
local Log={lines={},peak=0,at=''}
S.Log=Log
local FILE,KEEP,OLD='simlog.txt',60,40
local prev,steps,warned,started=nil,0,false,false
local function top()local t=U.stack[#U.stack];return t and t[1]or'-'end
local function day()return S.st and S.st.day or 0 end
local function line(text)local l=Log.lines
l[#l+1]='d'..day()..' '..top()..' '..S.memKB()..'KB '..text
if#l>KEEP then table.remove(l,1)end
end
function Log.text()local h=S.st and S.st.hero
local head='LifeSim '..S.ver..' bank '..tostring(S.bankMode)..' mem '..S.memKB()..'KB peak '..Log.peak..'KB ('..Log.at..')'
..(h and(' year '..S.year()..' age '..S.Hero.age()..' towns '..#S.st.towns..' people '..#h.pp)or'')return head..'\n== this session\n'..table.concat(Log.lines,'\n')..(prev and('\n== the session before\n'..prev)or'')..'\n'end
function Log.keep()if not(started and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(FILE,Log.text())end)end
local lastE,same=nil,0
function Log.err(where,e,trace)if tostring(e)==lastE then same=same+1;if same==10 or same==100 then line('  the same again x'..same)end;return end
lastE,same=tostring(e),0
line('ERROR '..where..': '..tostring(e))
if trace then for t in tostring(trace):gmatch('[^\n]+')do if t:find('index.lua:',1,true)then line('  '..t:gsub('^%s+',''):sub(1,120))end end end
Log.keep()end
function Log.note(text)line(text)end
local trace
local function grab(e)trace=debug and debug.traceback and debug.traceback(tostring(e),2)or nil;return e end
function Log.call(where,fn,...)trace=nil
local ok,e
if xpcall then ok,e=xpcall(fn,grab,...)else ok,e=pcall(fn,...)end
if not ok then Log.err(where,e,trace)end
return ok,e
end
local lean=U.lean
function U.lean(name)lean(name)local kb=S.memKB()if kb>Log.peak then Log.peak,Log.at=kb,name end
line('> '..name)steps=steps+1
if kb>=U.TIGHT and not warned then warned=true;line('MEMORY near the end');Log.keep()elseif kb<U.TIGHT-200 then warned=false end
if steps%12==0 then Log.keep()end
end
function Log.start()local ok,s=pcall(function()return ctx.storage:read(FILE)end)
if ok and type(s)=='string'then
local now=s:match('== this session\n(.-)\n== the session before')or s:match('== this session\n(.*)$')or''local list={}for l in now:gmatch('[^\n]+')do list[#list+1]=l end
while#list>OLD do table.remove(list,1)end
local last=list[#list]or''
local head=s:match('^[^\n]*')or''prev=head..'\n'..table.concat(list,'\n')..(last:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
started=true
line('START '..S.ver)Log.keep()end
function Log.leave()line('LEAVE');Log.keep()end
S.on('begin',function()line('NEW LIFE year '..S.year())end)S.on('load',function()line('LOADED')end)U.screens.log=function()local b={{'h',L(-783)},{'t',L(-784)}}
for l in Log.text():gmatch('[^\n]+')do b[#b+1]={'s',l}end
return b
end
end
do
local S=Sim
local V={pause=function()end}local fl,min,max=math.floor,math.min,math.max
local function round(v)return fl(v+0.5)end
local Iso={out={},lod=0}S.Iso=Iso
local WORDS,BITS=16,30
local black={}local mask,X0,Y0,X1,Y1={},0,0,479,799
local hx,hy,ox,oy=40,25,240,190
local bu,bv=0,0
local FULL=(1<<BITS)-1
function Iso.begin(x0,y0,x1,y1,w,h,cx,cy)X0,Y0,X1,Y1=x0,y0,x1,y1
hx,hy,ox,oy=w,h,cx,cy
local n=(y1-y0+1)*WORDS
mask=table.create and table.create(n,1)or{}
black=table.create and table.create(n,1)or{}for k=0,n do mask[k],black[k]=0,0 end
Iso.out={}end
function Iso.at(u,v)bu,bv=u,v end
local function P(u,v,z)u,v=u+bu,v+bv;return ox+(u-v)*hx,oy+(u+v)*hy-(z or 0)end
Iso.P=P
local worked=0
local A,B={},{}local function row(p,n,yy)
local a,b=1e9,-1e9
local px,py=p[n-1],p[n]for k=1,n,2 do
local qx,qy=p[k],p[k+1]if(py<=yy and qy>=yy)or(qy<=yy and py>=yy)then
local x,z=px,qx
if py~=qy then x=px+(yy-py)*(qx-px)/(qy-py);z=x end
if x<a then a=x end;if z<a then a=z end;if x>b then b=x end;if z>b then b=z end
end
px,py=qx,qy
end
return a,b
end
local function mark(p)local n=#p
local lo,hi=1e9,-1e9
for k=2,n,2 do local y=p[k];if y<lo then lo=y end;if y>hi then hi=y end end
local y0,y1=max(Y0,fl(lo+0.5)),min(Y1,fl(hi+0.5))if y0>y1 then return end
worked=worked+(y1-y0)*3
for y=y0,y1 do A[y],B[y]=1e9,-1e9 end
local px,py=p[n-1],p[n]for k=1,n,2 do
local qx,qy=p[k],p[k+1]local xa,ya,xb,yb=px,py,qx,qy
if ya>yb then xa,ya,xb,yb=xb,yb,xa,ya end
local from,to=-(-ya//1)|0,yb//1|0
if from<y0 then from=y0 end;if to>y1 then to=y1 end
if ya==yb then
if from==to then
if xb<xa then xa,xb=xb,xa end
if xa<A[from]then A[from]=xa end;if xb>B[from]then B[from]=xb end
end
elseif from<=to then
local d=(xb-xa)/(yb-ya)local x=xa+(from-ya)*d
for y=from,to do
if x<A[y]then A[y]=x end;if x>B[y]then B[y]=x end
x=x+d
end
end
px,py=qx,qy
end
if y0<lo then A[y0],B[y0]=row(p,n,lo)end
if y1>hi then A[y1],B[y1]=row(p,n,hi)end
local at=(y0-Y0)*WORDS
for y=y0,y1 do
local a,b=(A[y]+0.5)//1|0,(B[y]+0.5)//1|0
if a<0 then a=0 end;if b>479 then b=479 end
if a<=b then
local wa,wb=at+a//BITS,at+b//BITS
local m,e=FULL<<(a%BITS)&FULL,FULL>>(BITS-1-b%BITS)if wa==wb then mask[wa]=mask[wa]|(m&e)
else
mask[wa]=mask[wa]|m
for w=wa+1,wb-1 do mask[w]=FULL end
mask[wb]=mask[wb]|e
end
end
at=at+WORDS
end
end
Iso.mark=mark
local cur
local function add(x,y)local n=#cur
if n>=112 then local from=cur;cur={from[n-1],from[n]};n=2;Iso.out[#Iso.out+1]=cur end
cur[n+1]=x;cur[n+2]=y
end
local strokes=0
local function start(x,y)cur={x,y};Iso.out[#Iso.out+1]=cur;strokes=strokes+1;if strokes>=150 then strokes=0;V.pause(1)end end
local function stop(x,y)local n=#cur;if cur[n-1]~=x or cur[n]~=y then add(x,y)end end
local function path(p)if worked>2500 then worked=0;V.pause(8)end
local mask,black,X0,Y0,X1,Y1=mask,black,X0,Y0,X1,Y1
local on=false
local xb,yb=(p[1]+0.5)//1|0,(p[2]+0.5)//1|0
for k=3,#p-1,2 do
local xa,ya=xb,yb
xb,yb=(p[k]+0.5)//1|0,(p[k+1]+0.5)//1|0
local dx,dy=xb-xa,yb-ya
local n,m=dx<0 and-dx or dx,dy<0 and-dy or dy
if m>n then n=m end
worked=worked+n+2
local q0=k==3 and 0 or 1
if ya<Y0 and yb<Y0 or ya>Y1 and yb>Y1 or xa<X0 and xb<X0 or xa>X1 and xb>X1 then
on=false
elseif xa<X0 or xb<X0 or xa>X1 or xb>X1 or ya<Y0 or yb<Y0 or ya>Y1 or yb>Y1 then
local sx,sy=n>0 and dx/n or 0,n>0 and dy/n or 0
local lx,ly=xa,ya
for q=q0,n do
local x,y=(xa+sx*q+0.5)//1|0,(ya+sy*q+0.5)//1|0
local w,bit=0,0
local free=x>=X0 and x<=X1 and y>=Y0 and y<=Y1
if free then w=(y-Y0)*WORDS+x//BITS;bit=1<<(x%BITS);free=mask[w]&bit==0 end
if free then
if not on then start(x,y);on=true end
black[w]=black[w]|bit
elseif on then stop(lx,ly);on=false end
lx,ly=x,y
end
elseif dx==0 then
local step=dy<0 and-1 or 1
local bit,dw=1<<(xa%BITS),step*WORDS
local w=(ya+step*q0-Y0)*WORDS+xa//BITS
for q=q0,n do
if mask[w]&bit==0 then
if not on then start(xa,ya+step*q);on=true end
black[w]=black[w]|bit
elseif on then stop(xa,ya+step*(q-1));on=false end
w=w+dw
end
else
local sx,sy=dx/n,dy/n
local fx,fy=xa+0.5,ya-Y0+0.5
for q=q0,n do
local x,y=(fx+sx*q)//1|0,(fy+sy*q)//1|0
local w,bit=y*WORDS+x//BITS,1<<(x%BITS)if mask[w]&bit==0 then
if not on then start(x,y+Y0);on=true end
black[w]=black[w]|bit
elseif on then stop((fx+sx*(q-1))//1|0,((fy+sy*(q-1))//1|0)+Y0);on=false end
end
end
if on then stop(xb,yb)end
end
end
Iso.path=path
local function line(t)local p={}for k=1,#t,3 do p[#p+1],p[#p+2]=P(t[k],t[k+1],t[k+2])end
path(p)end
Iso.line=line
local function cover(t)local p={}for k=1,#t,3 do p[#p+1],p[#p+2]=P(t[k],t[k+1],t[k+2])end
mark(p)
end
Iso.cover=cover
local function hatch(ax,ay,bx,by,cx,cy,dx,dy,step)if Iso.lod>0 then step=step+Iso.lod end
local len=max(math.abs(bx-ax),math.abs(by-ay),math.abs(cx-dx))local n=fl(len/step)if n<1 then return end
local p,flip={},false
for k=1,n do
local t=k/(n+1)
local x1,y1,x2,y2=ax+(bx-ax)*t,ay+(by-ay)*t,dx+(cx-dx)*t,dy+(cy-dy)*t
if flip then x1,y1,x2,y2=x2,y2,x1,y1 end
flip=not flip
p[#p+1]=x1;p[#p+1]=y1;p[#p+1]=x2;p[#p+1]=y2
end
path(p)end
Iso.hatch=hatch
local function quad(a,b,c,d,step)local ax,ay=P(a[1],a[2],a[3]);local bx,by=P(b[1],b[2],b[3]);local cx,cy=P(c[1],c[2],c[3]);local dx,dy=P(d[1],d[2],d[3])
hatch(ax,ay,bx,by,cx,cy,dx,dy,step)end
local function windows(ax,ay,bx,by,z,h,n,w)local p={}local len=bx-ax
for k=1,n do
local c=ax+len*k/(n+1)-w/2
for q=0,w-1 do
local x=c+q
local y=ay+(by-ay)*(x-ax)/len-z
local a,b=y,y-h
if q%2==1 then a,b=b,a end
p[#p+1]=x;p[#p+1]=a;p[#p+1]=x;p[#p+1]=b
end
if w%2==1 then local x=c+w-1;p[#p+1]=x;p[#p+1]=ay+(by-ay)*(x-ax)/len-z end
end
if#p>=4 then path(p)end
end
local function walls(u0,v0,u1,v1,z0,z1,o)o=o or{}local lx,ly=P(u0,v1,z0);local mx,my=P(u1,v1,z0);local rx,ry=P(u1,v0,z0)local h=z1-z0
local f=o.fl or 1
local fh=h/f
local wh=max(2,min(o.wh or 5,fl(fh*0.5)))if(o.nl or 0)>0 then for k=0,f-1 do windows(lx,ly,mx,my,k*fh+fh*0.32,wh,o.nl,o.w or 2)end end
if(o.dark or 3)>0 then hatch(mx,my,rx,ry,rx,ry-h,mx,my-h,o.dark or 3)end
line({u0,v1,z0,u1,v1,z0,u1,v0,z0,u1,v0,z1,u1,v1,z1,u1,v1,z0,u1,v1,z1,u0,v1,z1,u0,v1,z0})
cover({u0,v1,z0,u1,v1,z0,u1,v0,z0,u1,v0,z1,u1,v1,z1,u0,v1,z1})end
Iso.walls=walls
local function flat(u0,v0,u1,v1,z,rim)rim=rim or 0.06
line({u0,v1,z,u0,v0,z,u1,v0,z,u1,v1,z,u0,v1,z})if rim>0 then line({u0+rim,v1-rim,z,u0+rim,v0+rim,z,u1-rim,v0+rim,z,u1-rim,v1-rim,z,u0+rim,v1-rim,z})end
cover({u0,v1,z,u0,v0,z,u1,v0,z,u1,v1,z})end
Iso.flat=flat
local function gable(u0,v0,u1,v1,z,r,axis,step)local e=0.035
u0,v0,u1,v1=u0-e,v0-e,u1+e,v1+e
step=step or 3
if axis=='v'then
local m=(u0+u1)/2
quad({u1,v1,z},{u1,v0,z},{m,v0,z+r},{m,v1,z+r},max(2,step-1))
line({u0,v1,z,u1,v1,z,m,v1,z+r,u0,v1,z,m,v1,z+r,m,v0,z+r,u1,v0,z,u1,v1,z})cover({u0,v1,z,u1,v1,z,u1,v0,z,m,v0,z+r,m,v1,z+r})else
local m=(v0+v1)/2
quad({u0,v1,z},{u1,v1,z},{u1,m,z+r},{u0,m,z+r},step+2)quad({u1,v1,z},{u1,v0,z},{u1,m,z+r},{u1,m,z+r},2)
line({u1,v0,z,u1,v1,z,u1,m,z+r,u1,v0,z,u1,v1,z,u0,v1,z,u0,m,z+r,u1,m,z+r})cover({u0,v1,z,u1,v1,z,u1,v0,z,u1,m,z+r,u0,m,z+r})end
end
Iso.gable=gable
local function hip(u0,v0,u1,v1,z,r,step)local e=0.035
u0,v0,u1,v1=u0-e,v0-e,u1+e,v1+e
local du,dv=u1-u0,v1-v0
local a,b,c,d
if du>=dv then a,b,c,d=u0+dv/2,v0+dv/2,u1-dv/2,v0+dv/2 else a,b,c,d=u0+du/2,v1-du/2,u0+du/2,v0+du/2 end
step=step or 3
local p1,p2={a,b,z+r},{c,d,z+r}if du>=dv then
quad({u0,v1,z},{u1,v1,z},p2,p1,step+2);quad({u1,v1,z},{u1,v0,z},p2,p2,2)line({u0,v1,z,u1,v1,z,u1,v0,z,c,d,z+r,u1,v1,z,c,d,z+r,a,b,z+r,u0,v1,z})
cover({u0,v1,z,u1,v1,z,u1,v0,z,c,d,z+r,a,b,z+r})else
quad({u0,v1,z},{u1,v1,z},p1,p1,step+2);quad({u1,v1,z},{u1,v0,z},p2,p1,2)line({u0,v1,z,u1,v1,z,u1,v0,z,c,d,z+r,a,b,z+r,u1,v1,z,a,b,z+r,u0,v1,z})cover({u0,v1,z,u1,v1,z,u1,v0,z,c,d,z+r,a,b,z+r})
end
end
Iso.hip=hip
local function round3(u,v,r,rt,z0,z1,cap,dark)local x,y=P(u,v,0)local k=hy/hx
local p={}local function arc(cx,cy,rr,from,to,n)for q=0,n do local a=from+(to-from)*q/n;p[#p+1]=cx+rr*math.cos(a);p[#p+1]=cy+rr*k*math.sin(a)end end
local n=r>=7 and 8 or 4
if cap=='dome'or cap=='cone'then
local q={}local h=cap=='dome'and rt or rt*2
if cap=='dome'then for j=0,8 do local a=math.pi*(1-j/8);q[#q+1]=x+rt*math.cos(a);q[#q+1]=y-z1-h*math.sin(a)end
else q={x-rt-1,y-z1,x,y-z1-h,x+rt+1,y-z1}end
for j=1,min(4,fl(rt/2))do local a=j/(fl(rt/2)+1);local t=cap=='dome'and(1-a*a)^0.5 or 1-a
q[#q+1]=x+rt*a;q[#q+1]=y-z1+1;q[#q+1]=x+rt*a;q[#q+1]=y-z1-h*t;q[#q+1]=x+rt*a;q[#q+1]=y-z1+1 end
path(q)local m={}if cap=='dome'then for j=0,8 do local a=math.pi*(1-j/8);m[#m+1]=x+rt*math.cos(a);m[#m+1]=y-z1-h*math.sin(a)end else m={x-rt-1,y-z1,x,y-z1-h,x+rt+1,y-z1}end
mark(m)else
arc(x,y-z1,rt,0,2*math.pi,2*n);path(p);mark(p);p={}end
if(dark or 2)>0 and r>=2 then
local q,flip={},false
local a=r*0.25
while a<r do
local t=a/r
local yy=(1-t*t)^0.5*k
local x1,y1,x2,y2=x+a,y-z0+r*yy,x+rt*t,y-z1+rt*yy
if flip then x1,y1,x2,y2=x2,y2,x1,y1 end
flip=not flip
q[#q+1]=x1;q[#q+1]=y1;q[#q+1]=x2;q[#q+1]=y2
a=a+(dark or 2)+Iso.lod
end
if#q>=4 then path(q)end
end
p={x-rt,y-z1}arc(x,y-z0,r,math.pi,0,n)p[#p+1]=x+rt;p[#p+1]=y-z1
path(p);mark(p)end
Iso.round=round3
local function disc(u,v,r,marked)local x,y=P(u,v,0)
local p={}for q=0,12 do local a=math.pi*q/6;p[#p+1]=x+r*math.cos(a);p[#p+1]=y+r*hy/hx*math.sin(a)end
path(p);if marked then mark(p)end
end
Iso.disc=disc
local function tree(u,v,s,fir)local x,y=P(u,v,0)if fir then
local p,w={},s*0.36
for q=0,3 do
local yy=y-s+s*0.27*q
local a=w*(0.25+q*0.25)p[#p+1]=x+a*0.45;p[#p+1]=yy;p[#p+1]=x-a;p[#p+1]=yy+s*0.2;p[#p+1]=x+a;p[#p+1]=yy+s*0.2
p[#p+1]=x+1;p[#p+1]=yy+s*0.05;p[#p+1]=x+a*0.8;p[#p+1]=yy+s*0.13
end
p[#p+1]=x;p[#p+1]=y-2;p[#p+1]=x;p[#p+1]=y
path(p);mark({x,y-s,x-w,y-2,x+w,y-2})
else
local r=s*0.36
local cy=y-s*0.62
local p,m={x,y,x,cy+r},{}for q=0,9 do
local a=math.pi/2+q*math.pi*2/9
local j=r*(0.92+(q*7+fl(x))%3*0.1)p[#p+1]=x+j*math.cos(a);p[#p+1]=cy+j*math.sin(a);m[#m+1]=p[#p-1];m[#m+1]=p[#p]end
local q=1
while q<r*1.5 do
local yy=cy+r*0.75-q
local half=max(0,r*r-(yy-cy)*(yy-cy))^0.5
local a,b=x+half*0.1,x+half*0.9
if fl(q/2)%2==1 then a,b=b,a end
p[#p+1]=a;p[#p+1]=yy;p[#p+1]=b;p[#p+1]=yy
q=q+2+Iso.lod
end
path(p);mark(m);mark({x-1,y,x+1,y,x+1,cy,x-1,cy})end
end
Iso.tree=tree
function Iso.flag(u,v,z,h)
local x,y=P(u,v,z)path({x,y,x,y-h,x+8,y-h+1,x+8,y-h+5,x,y-h+5,x,y-h+2,x+8,y-h+3})end
function Iso.cross(u,v,z,s)local x,y=P(u,v,z)path({x,y,x,y-s,x,y-s*0.65,x-s*0.3,y-s*0.65,x+s*0.3,y-s*0.65})end
function Iso.redcross(u,v,z,s)local x,y=P(u,v,z)local a=s/2
local p={}for q=-1,1 do p[#p+1]=x-a+2;p[#p+1]=y+q;p[#p+1]=x+a-2;p[#p+1]=y+q end
path(p);p={}for q=-1,1 do p[#p+1]=x+q;p[#p+1]=y-a+2;p[#p+1]=x+q;p[#p+1]=y+a-2 end
path(p)p={x-a,y-a,x+a,y-a,x+a,y+a,x-a,y+a,x-a,y-a}path(p);mark(p)end
function Iso.smoke(u,v,z,s)
local x,y=P(u,v,z)local p={}for q=0,3 do
local cx,cy,r=x+3+q*s*0.9,y-3-q*s*0.55,2+q*1.3
for a=0,5 do p[#p+1]=cx-r*math.cos(a*1.05);p[#p+1]=cy-r*math.sin(a*1.05)end
end
path(p)end
function Iso.car(u,v,along)local x,y=P(u,v,0)local k=hy/hx*(along and 1 or-1)local p={}
for q=0,3 do local a,b=-5,5;if q%2==1 then a,b=b,a end;p[#p+1]=x+a;p[#p+1]=y+a*k-q;p[#p+1]=x+b;p[#p+1]=y+b*k-q end
path(p)path({x-3,y-3*k-4,x-2,y-2*k-6,x+2,y+2*k-6,x+3,y+3*k-4})mark({x-5,y-5*k-4,x+5,y+5*k-4,x+5,y+5*k,x-5,y-5*k})end
local byte,spack,unpack=string.byte,string.pack,table.unpack
local FMT,sc={},{}function Iso.pack(p)local n=#p
local f=FMT[n]if not f then f='>'..string.rep('I2',n);FMT[n]=f end
for k=1,n do
local v=math.floor(p[k]+0.5)+1024
sc[k]=v<0 and 0 or v>65535 and 65535 or v
end
return spack(f,unpack(sc,1,n))end
local sunpack,tpack=string.unpack,table.pack
function Iso.unpack(s)local n=#s//2
local f=FMT[n]if not f then f='>'..string.rep('I2',n);FMT[n]=f end
local p=tpack(sunpack(f,s))p[n+1],p.n=nil,nil
for j=1,n do p[j]=p[j]-1024 end
return p,n
end
function Iso.show(g,out)for k=1,#out do
local p,n=out[k],nil
if type(p)=='string'then p,n=Iso.unpack(p)else n=#p end
if n>=4 then g:polyline(p)elseif n==2 then g:line(p[1],p[2],p[1],p[2])end
end
end
function Iso.tidy(reach)reach=reach or 18
local CELL=13
local src,n=Iso.out,0
for _,p in ipairs(src)do
local len=0
for k=1,#p-3,2 do
local a,b=p[k+2]-p[k],p[k+3]-p[k+1]if a<0 then a=-a end;if b<0 then b=-b end
len=len+(a>b and a or b);if len>=3 then break end
end
if len>=3 then n=n+1;src[n]=p end
end
for i=#src,n+1,-1 do src[i]=nil end
Iso.out,mask,A,B,cur={},{},{},{},nil
local grid={}local function put(x,y,v)local key=(y//CELL)*64+x//CELL;local c=grid[key];if not c then c={};grid[key]=c end;c[#c+1]=v end
for k=1,n do local p=src[k];put(p[1],p[2],k);put(p[#p-1],p[#p],-k)end
local function way(xa,ya,xb,yb,d)if d<=2 then return true end
local miss=0
local black=black
local sx,sy=(xb-xa)/d,(yb-ya)/d
local fx,fy=xa+0.5,ya-Y0+0.5
for q=1,d-1 do
local x=(fx+sx*q)//1|0
if black[((fy+sy*q)//1|0)*WORDS+x//BITS]>>x%BITS&1==0 then miss=miss+1;if miss>1 then return false end end
end
return true
end
local function nearest(x,y)local best,bd=nil,reach+1
local cx,cy=x//CELL,y//CELL
for ring=0,2 do
for gy=cy-ring,cy+ring do for gx=cx-ring,cx+ring do
if ring==0 or gy==cy-ring or gy==cy+ring or gx==cx-ring or gx==cx+ring then
local c=grid[gy*64+gx]if c then
for j=#c,1,-1 do
local v=c[j]local k=v<0 and-v or v
if not src[k]then c[j]=c[#c];c[#c]=nil
else
local p=src[k]local px,py=p[1],p[2]if v<0 then px,py=p[#p-1],p[#p]end
local d=max(math.abs(px-x),math.abs(py-y))if d<bd and way(x,y,px,py,d)then best,bd=v,d end
end
end
end
end
end end
if best and bd<=ring*CELL then break end
end
return best
end
local keep,tight={},0
local cur
local walked=0
local function add(x,y)if#cur>=112 then local a,b=cur[#cur-1],cur[#cur];cur={a,b};keep[#keep+1]=cur end
if cur[#cur-1]~=x or cur[#cur]~=y then cur[#cur+1]=x;cur[#cur+1]=y end
end
for s=1,n do
if src[s]then
cur={};keep[#keep+1]=cur
local v=s
while v do
local k=v<0 and-v or v
local p=src[k]src[k]=false
if v>0 then
if#cur+#p<=112 then
local n,from=#cur,1
if n>0 and cur[n-1]==p[1]and cur[n]==p[2]then from=3 end
table.move(p,from,#p,n+1,cur)else for j=1,#p,2 do add(p[j],p[j+1])end end
else for j=#p-1,1,-2 do add(p[j],p[j+1])end end
walked=walked+1;if walked%25==0 then V.pause(8)end
v=nearest(cur[#cur-1],cur[#cur])end
while tight<#keep do
tight=tight+1
keep[tight]=Iso.pack(keep[tight])end
end
end
Iso.out=keep
mask,black={},{}return keep
end
end
do
local S=Sim
local Iso,K,Town,Wd,hash=S.Iso,S.K,S.Town,S.W,S.hash
local fl,min,max=math.floor,math.min,math.max
local function round(v)return fl(v+0.5)end
local clamp=S.clamp
local walls,flat,gable,hip,cyl,tree,line,cover,P=Iso.walls,Iso.flat,Iso.gable,Iso.hip,Iso.round,Iso.tree,Iso.line,Iso.cover,Iso.P
local N=6
local HX,HY,CX,TOP,BOT,CY=40,30,240,130,526,165
local Art={cache=nil}S.TownArt=Art
local function cottage(u,v,w,d,h,r,axis,nl)gable(u,v,u+w,v+d,h,r,axis);walls(u,v,u+w,v+d,0,h,{nl=nl or 2,wh=4})end
local function slab(u0,v0,u1,v1,h,floors,nl,w)flat(u0,v0,u1,v1,h);walls(u0,v0,u1,v1,0,h,{nl=nl,fl=floors,w=w or 2})end
local function columns(u0,v1,u1,z0,z1,n)local t={}for k=0,n-1 do
local u=u0+(u1-u0)*(k+0.5)/n
local x,y=P(u,v1,0)for q=0,2 do local a,b=y-z0,y-z1;if q%2==1 then a,b=b,a end;t[#t+1]=x-1+q;t[#t+1]=a;t[#t+1]=x-1+q;t[#t+1]=b end
if k<n-1 then local x2,y2=P(u0+(u1-u0)*(k+1.5)/n,v1,0);t[#t+1]=x+1;t[#t+1]=y-z1;t[#t+1]=x2-1;t[#t+1]=y2-z1;t[#t+1]=x2-1;t[#t+1]=y2-z0 end
end
Iso.path(t)end
local function temple(u0,v0,u1,v1,h,r,n)gable(u0,v0,u1,v1,h,r,'v',3)columns(u0+0.02,v1,u1-0.02,1,h-1,n)walls(u0,v0,u1,v1,0,h,{})line({u0-0.04,v1+0.05,0,u1+0.04,v1+0.05,0,u1+0.04,v0,0})end
local function fence(u0,v0,u1,v1)local t={}
local function side(a,b,c,d,n)for k=0,n do local q=k/n;local u,v=a+(c-a)*q,b+(d-b)*q;for _,z in ipairs({3,5,0,3})do t[#t+1]=u;t[#t+1]=v;t[#t+1]=z end end end
side(u0,v1,u1,v1,7);side(u1,v1,u1,v0,7)line(t)end
local function beds(u0,v0,u1,v1,n)local t={}for k=0,n do local u=u0+(u1-u0)*k/n;local a,b=v0,v1;if k%2==1 then a,b=b,a end;for _,w in ipairs({u,a,0,u,b,0})do t[#t+1]=w end end
line(t)end
local function rails(v)local t={}for k=0,10 do local u=k/10;for _,w in ipairs({u,v-0.03,0,u,v+0.07,0,u,v+0.04,0,min(1,u+0.1),v+0.04,0,min(1,u+0.1),v,0,u,v,0,u,v-0.03,0})do t[#t+1]=w end end
line(t)end
local function wagon(u0,u1,v,h,win)flat(u0,v-0.05,u1,v+0.05,h,0);walls(u0,v-0.05,u1,v+0.05,1,h,{nl=win,wh=3,dark=2})end
local function awning(u0,u1,v,z)local t={}for k=0,6 do local u=u0+(u1-u0)*k/6;for _,w in ipairs(k%2==0 and{u,v,z,u,v+0.1,z-4}or{u,v+0.1,z-4,u,v,z})do t[#t+1]=w end end
for _,w in ipairs({u1,v+0.1,z-4,u0,v+0.1,z-4,u0,v,z,u1,v,z})do t[#t+1]=w end
line(t);cover({u0,v,z,u1,v,z,u1,v+0.1,z-4,u0,v+0.1,z-4})
end
local function door(u,v,h)local x,y=P(u,v,0)local t={}for q=0,3 do local a,b=y+q*0.6,y+q*0.6-h;if q%2==1 then a,b=b,a end;t[#t+1]=x+q;t[#t+1]=a;t[#t+1]=x+q;t[#t+1]=b end
Iso.path(t)end
local function closed()local a,b={P(0.1,0.9,4)},{P(0.9,0.9,20)}for q=0,1 do Iso.path({a[1],a[2]-q,b[1],b[2]-q});local c,d={P(0.1,0.9,22)},{P(0.9,0.9,2)};Iso.path({c[1],c[2]-q,d[1],d[2]-q})end
end
local KIND={}KIND[1]=function(s)tree(0.86,0.86,13);tree(0.62,0.92,12)Iso.flag(0.5,0.4,24,14);hip(0.14,0.2,0.86,0.58,17,8);door(0.5,0.58,7);walls(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
KIND[2]=function()Iso.flag(0.42,0.42,40,10);cyl(0.42,0.42,9,9,20,29,'dome')
temple(0.3,0.5,0.56,0.8,15,7,4)slab(0.1,0.16,0.88,0.6,18,2,8);tree(0.85,0.85,13);tree(0.1,0.9,12);return 46
end
KIND[3]=function()Iso.redcross(0.42,0.34,46,13)slab(0.52,0.54,0.88,0.84,13,1,3);slab(0.14,0.16,0.74,0.54,36,4,6);Iso.car(0.3,0.8,true);tree(0.12,0.78,11);return 56
end
KIND[22]=function()Iso.redcross(0.4,0.4,30,11);slab(0.16,0.2,0.7,0.62,21,2,5);tree(0.84,0.7,15);tree(0.8,0.88,12);tree(0.4,0.86,10);return 40 end
KIND[23]=function()cottage(0.12,0.18,0.6,0.36,15,10,'u',5);tree(0.84,0.36,15);tree(0.86,0.66,14);line({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});fence(0.08,0.1,0.94,0.92);return 34 end
KIND[4]=function()Iso.car(0.5,0.88,true);Iso.flag(0.36,0.36,24,13)flat(0.16,0.18,0.76,0.66,22);door(0.46,0.66,8)walls(0.16,0.18,0.76,0.66,18,22,{dark=1});walls(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
KIND[5]=function()flat(0.14,0.56,0.86,0.8,11,0);wagon(0.2,0.5,0.7,7,5);wagon(0.55,0.85,0.7,7,5)
line({0.16,0.8,0,0.16,0.8,11});line({0.5,0.8,0,0.5,0.8,11});line({0.84,0.8,0,0.84,0.8,11})slab(0.14,0.16,0.6,0.4,14,1,5,3);tree(0.8,0.28,14);return 24
end
KIND[6]=function()wagon(0.02,0.3,0.84,9,4);wagon(0.34,0.62,0.84,9,4);wagon(0.66,0.9,0.84,10,2);rails(0.84)
local x,y=P(0.5,0.56,33)hip(0.4,0.36,0.6,0.56,40,12);Iso.path({x-6,y-6,x-2,y-5,x-2,y,x-6,y-1,x-6,y-6,x-4,y-3,x-3,y-4});walls(0.4,0.36,0.6,0.56,14,40,{})hip(0.08,0.28,0.92,0.58,14,8);walls(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
KIND[7]=function()wagon(0.3,0.62,0.8,8,0);wagon(0.64,0.86,0.8,12,1);rails(0.8);cottage(0.12,0.14,0.34,0.46,13,8,'v',1);cottage(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
KIND[8]=function()for k=2,0,-1 do slab(0.12+k*0.26,0.7,0.34+k*0.26,0.84,8+(k%2)*8,1+k%2,0)end
line({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});line({0.55,0.6,34,0.55,0.6,18})
cottage(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
KIND[9]=function(s)for k=0,5 do local a=k*1.05+0.5;if math.sin(a)+math.cos(a)>0 then tree(0.5+0.38*math.cos(a),0.5+0.38*math.sin(a),8)end end
if s%2==0 then
local x,y=P(0.5,0.5,34);Iso.path({x,y-13,x-2,y-11,x-2,y-8,x+2,y-8,x+2,y-11,x,y-13,x,y-8,x-4,y-5,x+6,y-9,x-4,y-5,x-2,y,x+2,y,x+3,y-7});cyl(0.5,0.5,3,3,8,34)
else cyl(0.5,0.5,4,1,8,44)end
slab(0.4,0.4,0.6,0.6,8,1,0);Iso.disc(0.5,0.5,17);Iso.disc(0.5,0.5,24)for k=0,5 do local a=k*1.05+0.5;if math.sin(a)+math.cos(a)<=0 then tree(0.5+0.38*math.cos(a),0.5+0.38*math.sin(a),8)end end
return 46
end
KIND[10]=function()
local x,y=P(0.44,0.68,13);Iso.path({x-7,y-4,x+5,y+3,x+5,y-5,x-7,y-12,x-7,y-4,x-7,y-12,x-1,y-3,x+5,y-5})hip(0.16,0.22,0.74,0.66,20,9);walls(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});tree(0.86,0.56,14);tree(0.6,0.88,11);return 36
end
KIND[20]=function(s,year)local h=year>=1950 and 52 or 34;slab(0.24,0.22,0.68,0.64,h,fl(h/7),5);slab(0.16,0.2,0.86,0.8,8,1,7);return h+6 end
KIND[11]=function()hip(0.66,0.24,0.84,0.42,42,9);walls(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})flat(0.12,0.26,0.64,0.68,17);for k=0,2 do local u0,u1=0.16+k*0.16,0.27+k*0.16;line({u0,0.68,0,u0,0.68,11,u1,0.68,11,u1,0.68,0,u0,0.68,4,u1,0.68,4,u1,0.68,8,u0,0.68,8})end
walls(0.12,0.26,0.64,0.68,0,17,{});Iso.car(0.46,0.88,true);return 54
end
KIND[12]=function()temple(0.2,0.14,0.8,0.7,19,12,6);tree(0.12,0.88,11);tree(0.9,0.82,12);return 38 end
KIND[13]=function(s,_,_,shut)if not shut then Iso.smoke(0.2,0.2,60,8);Iso.smoke(0.4,0.2,50,7)end
cyl(0.86,0.72,6,6,0,12,'dome')for k=3,0,-1 do
local u0,u1=0.08+k*0.17,0.25+k*0.17
line({u0,0.84,14,u0,0.84,23,u1,0.84,14,u1,0.38,14,u0,0.38,23,u0,0.84,23})local a,b={P(u0,0.84,23)},{P(u0,0.38,23)};local c,d={P(u1,0.38,14)},{P(u1,0.84,14)}Iso.hatch(a[1],a[2],b[1],b[2],c[1],c[2],d[1],d[2],4);cover({u0,0.84,14,u0,0.84,23,u0,0.38,23,u1,0.38,14,u1,0.84,14})
end
walls(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});cyl(0.2,0.2,4,3,0,60);cyl(0.4,0.2,4,3,0,50);fence(0.04,0.04,0.96,0.95);return 62
end
KIND[14]=function()local x,y=P(0.56,0.7,0)Iso.path({x-20,y-12,x-22,y-20,x-18,y-19,x-13,y-12,x+12,y+3,x+16,y+7,x+10,y+7,x-18,y-9,x-20,y-12})
Iso.path({x-2,y-5,x+12,y-15,x+17,y-14,x+6,y-1});Iso.path({x-5,y-2,x-16,y+8,x-11,y+9,x+4,y+3,x-6,y-2,x-15,y+8})Iso.mark({x-22,y-20,x-18,y-19,x-13,y-12,x+16,y+7,x+10,y+7,x-18,y-9});Iso.mark({x-2,y-5,x+12,y-15,x+17,y-14,x+6,y-1});Iso.mark({x-5,y-2,x-16,y+8,x-11,y+9,x+4,y+3})
line({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for k=0,4 do line({0.05+k*0.2,0.73,0,0.15+k*0.2,0.73,0})end
cottage(0.14,0.1,0.42,0.34,10,10,'v',0);cyl(0.78,0.26,3,3,0,22);return 30
end
KIND[15]=function(_,_,_,shut)if not shut then Iso.smoke(0.74,0.6,38,9)end
cyl(0.74,0.64,14,9,0,36);cyl(0.3,0.72,14,9,0,34)slab(0.16,0.14,0.7,0.4,20,2,6);cyl(0.84,0.2,3,2,0,54);return 56
end
KIND[16]=function()cyl(0.48,0.48,11,13,26,40,'cone')line({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});cyl(0.48,0.48,3,3,0,26)
cottage(0.1,0.16,0.26,0.24,8,6,'u',1);tree(0.84,0.82,12);tree(0.14,0.82,13);return 68
end
KIND[17]=function()for _,c in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local x,y=P(c[1],c[2],5);Iso.path({x-13,y,x+13,y,x,y-8,x,y+8});cyl(c[1],c[2],15,15,0,5)end;cottage(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
KIND[18]=function(s)for _,c in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local x,y=P(c[1],c[2],0);local r=c[3]local t={x-r,y,x-r*0.6,y-r*0.5,x-r*0.3,y-r*0.45,x,y-r*0.8,x+r*0.3,y-r*0.55,x+r*0.7,y-r*0.4,x+r,y,x-r,y}Iso.path(t);for k=0,4 do local a=x-r*0.6+k*r*0.3;Iso.path({a,y-2-k%3*2,a+4,y-4-k%2*2,a+3,y-1})end
Iso.mark(t)end
return 18
end
KIND[19]=function(s)local h=s%3==0 and 24 or 15
awning(0.18,0.68,0.64,11)if h>20 then flat(0.16,0.22,0.7,0.64,h)else hip(0.16,0.22,0.7,0.64,h,8)end
if h>20 then walls(0.16,0.22,0.7,0.64,12,h,{nl=5,wh=5})end
walls(0.16,0.22,0.7,0.64,0,min(h,12),{nl=3,w=5,wh=4});if h<=20 then walls(0.16,0.22,0.7,0.64,12,h,{})end
tree(0.86,0.5,12);tree(0.5,0.9,10);return h+10
end
KIND[21]=function()for _,c in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do gable(c[1],c[2],c[1]+0.32,c[2]+0.24,8,6,'u',2);line({c[1],c[2]+0.24,0,c[1],c[2]+0.24,8});line({c[1]+0.32,c[2]+0.24,0,c[1]+0.32,c[2]+0.24,8});slab(c[1]+0.03,c[2]+0.05,c[1]+0.29,c[2]+0.2,4,1,0)end
return 22
end
KIND.hall=function(s)Iso.flag(0.46,0.5,70,12);hip(0.37,0.42,0.57,0.62,46,24,2)local x,y=P(0.47,0.62,38);Iso.path({x-3,y-3,x+3,y,x+3,y+5,x-3,y+2,x-3,y-3,x,y+1,x+1,y-2})walls(0.37,0.42,0.57,0.62,10,46,{});hip(0.1,0.2,0.88,0.6,20,9)walls(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});tree(0.14,0.86,11);tree(0.86,0.84,12);return 82
end
KIND.flat=function(s)slab(0.18,0.22,0.82,0.54,60,9,7);tree(0.3,0.8,12);tree(0.7,0.82,13);Iso.car(0.5,0.94,s%2==0);return 62 end
KIND.bc=function(s)slab(0.3,0.24,0.66,0.58,76,12,6,3);slab(0.16,0.18,0.86,0.76,9,1,8);line({0.48,0.4,76,0.48,0.4,92});Iso.car(0.5,0.94,s%2==0);return 92 end
KIND.sq=function()for k=0,3 do local a=0.8+k*1.57;tree(0.5+0.36*math.cos(a),0.5+0.36*math.sin(a),12)end;Iso.disc(0.5,0.5,9);Iso.disc(0.5,0.5,19);return 24 end
KIND.bank=function()temple(0.22,0.2,0.78,0.72,22,10,5);Iso.car(0.5,0.92,true);return 40 end
KIND.club=function(s)local a,b={P(0.2,0.62,22)},{P(0.66,0.62,22)}Iso.path({a[1],a[2],b[1],b[2],b[1],b[2]-9,a[1],a[2]-9,a[1],a[2],a[1]+3,a[2]-3,a[1]+6,a[2]-4,b[1]-5,b[2]-7,b[1]-3,b[2]-3});Iso.mark({a[1],a[2],b[1],b[2],b[1],b[2]-9,a[1],a[2]-9})
slab(0.14,0.2,0.74,0.64,18,1,0);door(0.42,0.64,9);tree(0.88,0.7,13);return 34
end
KIND.church=function(s)tree(0.86,0.86,14);tree(0.9,0.5,13)if s%2==0 then Iso.cross(0.3,0.66,56,11);cyl(0.3,0.66,8,8,34,46,'dome')else Iso.cross(0.3,0.66,66,10);hip(0.2,0.56,0.4,0.76,38,28,2)end
walls(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});gable(0.34,0.2,0.7,0.72,17,14,'v',3);walls(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
KIND.park=function(s)for _,c in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do tree(c[1],c[2],c[3])end
local x,y=P(0.52,0.56,0);Iso.path({x-6,y-2,x-1,y-2,x+4,y,x+9,y});Iso.path({x-10,y+2,x-4,y+3})Iso.disc(0.52,0.56,15,true);Iso.disc(0.52,0.56,18)for _,c in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do tree(c[1],c[2],c[3])end
return 26
end
local function wood(s,thin)local list={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for k,c in ipairs(list)do if not(thin and(k+s)%2==0 or Iso.lod>0 and k%3==2)then tree(c[1],c[2],15+(s*7+k*5)%7,(s+k*3)%5<3)end end
return 26
end
local function field(s)local h=s%3
if h==0 then beds(0.1,0.1,0.9,0.9,9)elseif h==1 then local t={};for k=0,9 do local v=0.1+k*0.09;local a,b=0.1,0.9;if k%2==1 then a,b=b,a end;for _,w in ipairs({a,v,0,b,v,0})do t[#t+1]=w end end;line(t)else for k=0,2 do for q=0,2 do if(k+q)%2==0 then cyl(0.22+k*0.28,0.22+q*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function ruin(s)local function wall(u0,v0,u1,v1,n,dark)local t,m={u0,v0,0},{}for k=0,n do local q=k/n;local z=k%2==0 and 15-(s+k)%3*3 or 5+(s+k)%4*2;for _,w in ipairs({u0+(u1-u0)*q,v0+(v1-v0)*q,z})do t[#t+1]=w end end
for _,w in ipairs({u1,v1,0,u0,v0,0})do t[#t+1]=w end
line(t)if dark then local a,b,c,d={P(u0,v0,0)},{P(u1,v1,0)},{P(u1,v1,8)},{P(u0,v0,8)};Iso.hatch(a[1],a[2],b[1],b[2],c[1],c[2],d[1],d[2],3)end
cover(t)end
for k=0,3 do local x,y=P(0.2+k*0.2,0.84+(k%2)*0.06,0);Iso.path({x-4,y,x-1,y-4,x+3,y-3,x+5,y,x-4,y})end
wall(0.2,0.66,0.72,0.66,4);wall(0.72,0.66,0.72,0.2,3,true)line({0.3,0.3,0,0.6,0.5,16});wall(0.2,0.2,0.2,0.62,3);wall(0.2,0.2,0.72,0.2,4)return 24
end
local function waste(s)for k=0,3 do local x,y=P(0.25+(k*37+s*13)%50/100,0.25+(k*23+s*29)%55/100,0);Iso.path({x-4,y-4,x-1,y,x-1,y-6,x,y,x+3,y-5})end;return 6 end
local function water(s)for k=0,2 do local x,y=P(0.3+k*0.2,0.7-k*0.22+(s+k)%3*0.1,0);Iso.path({x-12,y,x-7,y-2,x-2,y,x+3,y-2,x+8,y})end;return 2 end
local function works()line({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});line({0.3,0.3,55,0.3,0.3,34})
walls(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for k=0,4 do line({0.2+k*0.12,0.66,16,0.2+k*0.12,0.66,30})end
line({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});line({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local x,y=P(0.46,0.86,0);Iso.path({x-9,y,x-3,y-5,x+3,y-5,x+9,y,x-9,y});return 60
end
local function workshop()Iso.smoke(0.8,0.3,40,7);cyl(0.8,0.3,3,2,0,40);gable(0.1,0.16,0.4,0.84,13,9,'v');walls(0.1,0.16,0.4,0.84,0,13,{nl=2});gable(0.42,0.4,0.72,0.84,13,9,'v');walls(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44 end
local function heap(u,v,r)
local x,y=P(u,v,0)local t={x-r,y,x-r*0.6,y-r*0.5,x-r*0.3,y-r*0.45,x,y-r*0.8,x+r*0.3,y-r*0.55,x+r*0.7,y-r*0.4,x+r,y,x-r,y}Iso.path(t);for k=0,4 do local a=x-r*0.6+k*r*0.3;Iso.path({a,y-2-k%3*2,a+4,y-4-k%2*2,a+3,y-1})end
Iso.mark(t)end
local DRAW={hut=function(s,_,_,_,v)
if v==2 then tree(0.84,0.72,15,true);cottage(0.16,0.2,0.44,0.4,11,10,'v',2);beds(0.14,0.72,0.56,0.9,6);beds(0.66,0.14,0.92,0.5,4);return 28
elseif v==3 then cottage(0.4,0.3,0.46,0.36,11,10,'u',2);cottage(0.12,0.62,0.22,0.22,7,6,'v',0);tree(0.84,0.84,12);fence(0.08,0.08,0.94,0.94);return 26
elseif v==4 then tree(0.2,0.3,16);tree(0.8,0.8,13,true);cottage(0.4,0.36,0.3,0.3,8,8,s%2==0 and'u'or'v',1);return 24
elseif v==5 then tree(0.84,0.3,14);cottage(0.2,0.2,0.46,0.4,12,10,'v',2);flat(0.2,0.6,0.66,0.8,7);for k=0,3 do line({0.2+k*0.15,0.8,0,0.2+k*0.15,0.8,7})end;line({0.66,0.6,0,0.66,0.6,7});return 28 end
tree(0.18,0.8,13);cottage(0.28,0.24,0.5,0.4,12,11,s%2==0 and'u'or'v',3);fence(0.1,0.12,0.92,0.92);return 28
end,house=function(s,_,_,_,v)if v==2 then
cyl(0.3,0.34,2,2,0,30);hip(0.16,0.2,0.7,0.66,15,9);walls(0.16,0.2,0.7,0.66,0,15,{nl=3,wh=5,dark=2});tree(0.86,0.84,13);fence(0.08,0.08,0.94,0.94);return 30
elseif v==3 then
cottage(0.2,0.22,0.46,0.44,12,18,'v',2);line({0.38,0.66,17,0.38,0.66,23,0.48,0.66,23,0.48,0.66,17,0.38,0.66,17});tree(0.84,0.3,14);beds(0.6,0.72,0.92,0.92,4);return 34
elseif v==4 then cottage(0.52,0.5,0.34,0.32,9,9,'u',2);cottage(0.14,0.16,0.34,0.34,10,9,'v',1);tree(0.8,0.26,14);tree(0.24,0.78,12);return 28 end
tree(0.84,0.72,15);cottage(0.16,0.2,0.5,0.42,13,11,s%2==0 and'u'or'v',3);beds(0.14,0.72,0.56,0.9,7);return 30
end,rows=function(s,_,_,_,v)if v==2 then
gable(0.08,0.3,0.92,0.6,9,7,'u',6);walls(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});line({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif v==3 then slab(0.16,0.24,0.8,0.6,20,2,5);walls(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});tree(0.3,0.84,12);tree(0.7,0.86,11);return 26
elseif v==4 then
gable(0.2,0.22,0.74,0.62,20,10,'v');walls(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})line({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});tree(0.88,0.8,11);return 32 end
for k=2,0,-1 do cottage(0.12+k*0.25,0.22,0.23,0.4,16,10,'v',2)end;tree(0.36,0.84,10);tree(0.74,0.86,11);return 30
end,tenement=function(s,_,_,_,v)if v==2 then slab(0.14,0.2,0.84,0.5,34,4,8);walls(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});cyl(0.3,0.3,2,2,34,42);cyl(0.7,0.3,2,2,34,42);tree(0.5,0.8,13);return 44
elseif v==3 then
slab(0.12,0.14,0.4,0.86,30,4,3);slab(0.4,0.14,0.88,0.4,30,4,6);tree(0.66,0.66,14);tree(0.8,0.84,11);return 34
elseif v==4 then
gable(0.16,0.22,0.82,0.52,30,9,'u',5);walls(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});tree(0.3,0.8,12);return 42 end
slab(0.14,0.2,0.84,0.5,32,4,8);tree(0.3,0.76,13);tree(0.62,0.8,14);return 36
end,block=function(s,_,_,_,v)if v==2 then slab(0.3,0.3,0.7,0.66,78,12,4);tree(0.84,0.8,12);tree(0.16,0.86,13);Iso.car(0.5,0.95,s%2==0);return 80
elseif v==3 then slab(0.06,0.3,0.94,0.54,40,6,11);tree(0.3,0.8,12);tree(0.7,0.84,13);Iso.car(0.5,0.95,true);return 42 end
slab(0.2,0.24,0.8,0.56,54,8,7);tree(0.84,0.8,12);tree(0.5,0.86,13);Iso.car(0.5,0.95,s%2==0);return 56
end,farm=function(s)tree(0.86,0.2,13);beds(0.5,0.5,0.92,0.92,7);cottage(0.1,0.56,0.3,0.3,8,8,'u',1);cottage(0.14,0.14,0.4,0.3,11,9,'v',2);fence(0.06,0.06,0.95,0.95);return 26 end,
fishery=function(s)for k=0,2 do local x,y=P(0.3+k*0.2,0.86-k*0.04,0);Iso.path({x-12,y,x-7,y-2,x-2,y,x+3,y-2,x+8,y})end
local x,y=P(0.7,0.66,0);Iso.path({x-12,y-2,x+12,y-2,x+8,y+4,x-8,y+4,x-12,y-2,x,y-2,x,y-20,x+9,y-5,x,y-5})line({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});line({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
cottage(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end,sawmill=function(s)for k=0,2 do local a,b={P(0.56,0.6+k*0.1,3)},{P(0.92,0.6+k*0.1,3)};Iso.path({a[1],a[2],b[1],b[2],b[1],b[2]-3,a[1],a[2]-3,a[1],a[2]})end
Iso.smoke(0.2,0.2,30,6);cyl(0.2,0.2,3,2,0,30);gable(0.1,0.28,0.76,0.52,12,9,'u',4);walls(0.1,0.28,0.76,0.52,0,12,{nl=0});tree(0.2,0.86,13,true);return 34
end,mine=function(s)heap(0.68,0.72,17);heap(0.3,0.8,12)line({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})line({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})cottage(0.62,0.14,0.28,0.3,14,8,'v',1);cottage(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end,workshop=workshop,factory=function(s,y,c,shut)return KIND[13](s,y,c,shut)end,plant=function(s,y,c,shut)return KIND[15](s,y,c,shut)end,market=function()return KIND[21]()end,shop=function(s)return KIND[19](s)end,store=function(s,y)return KIND[20](s,y)end,
tavern=function(s)awning(0.2,0.62,0.62,10);hip(0.16,0.2,0.7,0.6,14,9);walls(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local x,y=P(0.8,0.8,0);Iso.path({x-6,y,x-6,y-8,x+6,y-8,x+6,y,x-6,y,x-6,y-4,x+6,y-4});tree(0.86,0.36,13);return 26 end,cafe=function(s)awning(0.18,0.7,0.66,10);flat(0.16,0.22,0.72,0.64,14);walls(0.16,0.22,0.72,0.64,0,14,{nl=4,w=4,wh=5});for k=0,2 do Iso.disc(0.3+k*0.2,0.86,4)end;tree(0.88,0.5,12);return 24 end,
restaurant=function(s)return KIND.club(s)end,inn=function(s)cottage(0.56,0.5,0.32,0.34,11,9,'u',2);hip(0.12,0.16,0.6,0.46,22,9);walls(0.12,0.16,0.6,0.46,0,22,{nl=4,fl=2,wh=4});fence(0.08,0.08,0.94,0.94);return 34 end,bank=function()return KIND.bank()end,
bath=function(s)Iso.smoke(0.72,0.3,30,7);cyl(0.72,0.3,3,2,0,30);cottage(0.14,0.24,0.5,0.42,11,9,'u',2);cyl(0.8,0.74,7,7,0,8);tree(0.2,0.86,12);return 34 end,church=function(s)return KIND.church(s)end,club=function(s)Iso.flag(0.4,0.4,22,12);hip(0.14,0.2,0.78,0.62,16,9);door(0.46,0.62,8);walls(0.14,0.2,0.78,0.62,0,16,{nl=6,wh=5});tree(0.88,0.8,13);return 34 end,
cinema=function(s)return KIND.club(s)end,theatre=function()return KIND[12]()end,library=function()temple(0.3,0.5,0.62,0.74,13,6,3);slab(0.16,0.18,0.8,0.52,18,2,6);tree(0.86,0.84,13);tree(0.14,0.86,12);return 30 end,stadium=function()Iso.disc(0.5,0.5,34);Iso.disc(0.5,0.5,26);Iso.disc(0.5,0.5,16)
line({0.5,0.26,0,0.5,0.74,0});Iso.flag(0.14,0.14,0,16);Iso.flag(0.86,0.14,0,16);return 18
end,park=function(s)return KIND.park(s)end,school=function(s)return KIND[1](s)end,college=function(s)Iso.smoke(0.8,0.26,34,6);cyl(0.8,0.26,3,2,0,34);flat(0.12,0.2,0.7,0.6,24);door(0.42,0.6,8);walls(0.12,0.2,0.7,0.6,0,24,{nl=6,fl=3,wh=4});tree(0.84,0.8,13);return 40 end,
university=function()return KIND[2]()end,clinic=function()return KIND[22]()end,hospital=function()return KIND[3]()end,pharmacy=function(s)Iso.redcross(0.44,0.42,22,8);hip(0.2,0.24,0.68,0.6,14,8);walls(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});tree(0.86,0.6,13);tree(0.3,0.88,11);return 32 end,
townhall=function(s)return KIND.hall(s)end,post=function()return KIND[10]()end,police=function()return KIND[4]()end,fire=function()return KIND[11]()end,court=function()Iso.flag(0.5,0.44,30,12);temple(0.16,0.16,0.84,0.72,22,12,7);return 44 end,paper=function(s)local a,b={P(0.2,0.64,26)},{P(0.7,0.64,26)};Iso.path({a[1],a[2],b[1],b[2],b[1],b[2]-8,a[1],a[2]-8,a[1],a[2]});Iso.mark({a[1],a[2],b[1],b[2],b[1],b[2]-8,a[1],a[2]-8});slab(0.16,0.2,0.74,0.64,24,3,6);tree(0.88,0.76,12);return 36 end,
station=function()return KIND[6]()end,depot=function()return KIND[5]()end,port=function(s)for k=0,3 do local x,y=P(0.2+k*0.2,0.92,0);Iso.path({x-10,y,x-5,y-2,x,y,x+5,y-2,x+10,y})end
local x,y=P(0.6,0.78,0);Iso.path({x-20,y-3,x+20,y-3,x+14,y+5,x-14,y+5,x-20,y-3});Iso.path({x-6,y-3,x-6,y-11,x+8,y-11,x+8,y-3});Iso.path({x+2,y-11,x+2,y-20,x+6,y-20,x+6,y-11})
line({0.06,0.66,0,0.94,0.66,0});for k=0,5 do line({0.1+k*0.16,0.66,0,0.1+k*0.16,0.66,-5})end
cottage(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end,}local function empty(t,d,s)local c=Wd.raw(t.cells[d])if c=='f'or c=='H'then if s%3>0 then return wood(s,s%2==0)end
elseif c=='a'then if s%3==0 then return field(s)end
elseif s%5==0 then return wood(s,true)end
return waste(s)end
local function drawTile(t,d,n)local s=hash(S.st.seed,t.id*43+n,841)%1000
local k,p=Town.at(t,n)if not k then return empty(t,d,s)end
local stage=Town.stageOf(p)
if stage==1 then return works()end
if Town.condOf(p)==0 then return ruin(s)end
if stage==2 then closed()end
local f=DRAW[k.id]return f and f(s,S.year(),1,stage==2,k.v)or 20
end
local function outside(t,d,i,j,wet,woody)local s=hash(S.st.seed,t.id*53+d*400+(i+9)*20+j+9,843)%1000
if wet and j-i>=7 then return water(s)end
if woody and s%4==0 and Iso.lod==0 then return wood(s,true)end
if s%3==0 then waste(s)end
end
local function build(t,d)Iso.begin(0,TOP,479,BOT,HX,HY,CX,CY)local tall={}local cell=t.cells[d]local wet,woody=false,false
for q=1,6 do
local nb=Wd.side(cell,q)if nb and(Wd.land(nb)=='w'or Wd.river(cell,nb))then wet=true end
if nb and Wd.land(nb)=='f'then woody=true end
end
for sum=18,-8,-1 do
for i=max(-5,sum-11),min(11,sum+5)do
local j=sum-i
local x,y=CX+(i-j)*HX,CY+(i+j+1)*HY
if x>-HX and x<480+HX and y>TOP-HY and y<BOT+HY+30 then
Iso.at(i,j)if i>=0 and i<N and j>=0 and j<N then
local n=(d-1)*N*N+j*N+i+1
tall[j*N+i+1]=drawTile(t,d,n)or 10
line({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(Iso.lod>1 and(i+j)%2==0)then outside(t,d,i,j,wet,woody)end
end
end
end
Iso.at(0,0)
for k=0,3 do Iso.car(0.6+(t.id*7+k*31)%50/10,({3,1,5,2})[k+1],true)end
for _,a in ipairs({2.96,3.04})do line({a,6,0,a,11,0});line({a,0,0,a,-6,0});line({6,a,0,11,a,0});line({0,a,0,-6,a,0})end
return Iso.tidy(),tall
end
local function stamp(t,d)local sum=0
for n=(d-1)*36+1,d*36 do local p=t.plots[n];sum=(sum*31+(p&255)+(p~=0 and p>>18&15==0 and 7 or 0))%1000003 end
return t.id..':'..d..':'..S.st.seed..':'..sum..':'..S.ver
end
function Art.stale(t,d)return not(Art.cache and Art.cache.key==stamp(t,d))end
local function file(t,d)return'art'..t.id..'_'..d..'.txt'end
local function keep(t,d,c)if not(ctx and ctx.storage)then return end
local rows={c.key,table.concat(c.tall,',')}for k=1,#c.out do rows[#rows+1]=table.concat((Iso.unpack(c.out[k])),',')end
pcall(function()ctx.storage:write(file(t,d),table.concat(rows,'\n'))end)end
local function kept(t,d,key)if not(ctx and ctx.storage)then return end
local ok,s=pcall(function()return ctx.storage:read(file(t,d))end)if not ok or type(s)~='string'or s:sub(1,#key+1)~=key..'\n'then return end
local c,n={key=key,out={},tall={}},0
for row in s:gmatch('[^\n]+',#key+2)do
n=n+1
local p=n==1 and c.tall or{}local k=0
for v in row:gmatch('-?%d+')do k=k+1;p[k]=math.tointeger(tonumber(v))end
if n>1 then c.out[n-1]=Iso.pack(p)end
end
if#c.out>0 then return c end
end
function Art.ready(t,d)local c=Art.cache
local key=stamp(t,d)if c and c.key==key then return c end
Art.cache=nil
c=kept(t,d,key)if not c then
local out,tall
for lod=0,3 do Iso.lod=lod;out,tall=build(t,d);if#out<=800 then break end end
Iso.lod=0
Iso.out={}for n=1,36 do tall[n]=(tall[n]or 10)//1 end
c={key=key,out=out,tall=tall}keep(t,d,c)end
Art.cache=c
return c
end
function Art.forget()Art.cache=nil end
function Art.draw(g,t,d)local c=Art.ready(t,d)Iso.show(g,c.out)return c
end
function Art.spot(n)local i,j=(n-1)%N,(n-1)//N;return CX+(i-j)*HX,CY+(i+j+1)*HY end
function Art.touch(x,y)local tall=Art.cache and Art.cache.tall or{}for sum=2*N-2,0,-1 do
for i=max(0,sum-N+1),min(N-1,sum)do
local n=(sum-i)*N+i+1
local cx,cy=Art.spot(n)local dx=math.abs(x-cx)if dx<=HX and y<=cy+HY*(1-dx/HX)and y>=cy-max((tall[n]or 0)*(dx<HX*0.62 and 1 or 0),HY*(1-dx/HX))then return n end
end
end
end
function Art.pick(g,n)local x,y=Art.spot(n)local h=Art.cache and Art.cache.tall[n]or 20
g:polyline({x-HX+3,y,x,y-HY+3,x+HX-3,y})for q=0,3 do g:polyline({x-HX+1+q,y,x,y+HY-1-q,x+HX-1-q,y})end
local py=max(TOP+24,y-h-4)local p,flip={},false
for k=0,16 do
local w=k<=7 and k or fl((7.5*7.5-(k-9)*(k-9))^0.5+0.5)if k>7 then w=max(0,w)end
local a,b=x-w,x+w
if flip then a,b=b,a end;flip=not flip
p[#p+1]=a;p[#p+1]=py-k;p[#p+1]=b;p[#p+1]=py-k
end
g:rect(x-9,py-18,19,13,{fill=true,color=0});g:polyline(p);g:rect(x-2,py-12,5,5,{fill=true,color=0})
end
function Art.label(g,n,s,own)local x,y=Art.spot(n)local w=S.U.width(s,16)+(own and 14 or 10)local lx,ly=clamp(x-w//2,2,478-w),y+HY-15
if ly+20>BOT then ly=BOT-20 end
g:rect(lx,ly,w,19,{fill=true,color=0});g:rect(lx,ly,w,19)if own then g:rect(lx,ly,4,19,{fill=true})end
g:text(lx+(own and 9 or 5),ly,s,{font=S.U.font(16)})end
end
do
local S=Sim
local Wd,Town,hash=S.W,S.Town,S.hash
local M={big=false}S.Map=M
local fl,max,min,abs=math.floor,math.max,math.min,math.abs
local function round(v)return fl(v+0.5)end
local clamp=S.clamp
local YA,YB,MIDY=80,575,319
local VX,VY={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}local rec,spent,seed={},0,0
local V={pause=function()end}function V.cut(x,y,w,h)rec[#rec+1]={x,y,w,h,0}end
function V.ink(x,y,w,h)rec[#rec+1]={x,y,w,h,1}end
function V.box(x,y,w,h)rec[#rec+1]={x,y,w,h,3}end
local function label(x,y,s,size)rec[#rec+1]={x,y,s,size,2}end
local function roll(i,s,n)return hash(seed,i,s)%n+1 end
local function W(i)local c=Wd.raw(i);if c=='s'then return 0 elseif c=='l'then return 1 end end
local function T(i)local c=Wd.raw(i);return c=='m'and 3 or(c=='h'or c=='H')and 2 or 1 end
local function B(i)local c=Wd.raw(i);return(c=='f'or c=='H')and 1 or c=='a'and 2 or c=='p'and 3 or 5 end
local function Z(i)local _,y=Wd.xy(i);return y<Wd.h//3 and 1 or 2 end
local function ice()return false end
local near,ekey=Wd.side,Wd.ekey
local MAP_BUDGET,MAX_PTS=700,56
local thin=false
local function stroke(pts)if#pts<4 then return end
spent=spent+1
rec[#rec+1]=S.Iso.pack(pts)end
local function ink(x,y,w,h)spent=spent+1;V.ink(x,y,w,h)end
local function clip(x1,y1,x2,y2)if x1>=0 and x2>=0 and x1<=479 and x2<=479 and y1>=YA and y2>=YA and y1<=YB and y2<=YB then
return fl(x1+0.5),fl(y1+0.5),fl(x2+0.5),fl(y2+0.5)end
local t0,t1,dx,dy=0,1,x2-x1,y2-y1
for s=1,4 do
local p=s==1 and-dx or s==2 and dx or s==3 and-dy or dy
local q=s==1 and x1 or s==2 and 479-x1 or s==3 and y1-YA or YB-y1
if p==0 then if q<0 then return nil end
else
local r=q/p
if p<0 then if r>t1 then return nil elseif r>t0 then t0=r end
else if r<t0 then return nil elseif r<t1 then t1=r end end
end
end
return round(x1+t0*dx),round(y1+t0*dy),round(x1+t1*dx),round(y1+t1*dy)end
local function newPen()return{id={},x={},y={},nb={},n=0}end
local function vertex(pen,x,y)local key=x*1024+y
local v=pen.id[key]
if not v then v=pen.n+1;pen.n=v;pen.id[key]=v;pen.x[v],pen.y[v],pen.nb[v]=x,y,{}end
return v
end
local function seg(pen,x1,y1,x2,y2)x1,y1,x2,y2=clip(x1,y1,x2,y2)if not x1 or(x1==x2 and y1==y2)then return end
local a,b=vertex(pen,x1,y1),vertex(pen,x2,y2)local na=pen.nb[a]
for k=1,#na do if na[k]==b then return end end
local nb=pen.nb[b]na[#na+1]=b;nb[#nb+1]=a
end
local function ply(pen,pts)for k=1,#pts-3,2 do seg(pen,pts[k],pts[k+1],pts[k+2],pts[k+3])end end
local function drawPen(pen)local out,nbs={},pen.nb
local function put(v)if#out>=MAX_PTS*2 then
local x,y=out[#out-1],out[#out]stroke(out);out={x,y}end
out[#out+1]=pen.x[v];out[#out+1]=pen.y[v]end
local function take(v)local l=nbs[v]local n=#l
local w=l[n]if not w then return end
l[n]=nil
local b=nbs[w]local m=#b
for k=1,m do if b[k]==v then b[k]=b[m];b[m]=nil;break end end
return w
end
local function walk(s)local st={s}out={};put(s)while#st>0 do
local v=st[#st]local w=take(v)if w then st[#st+1]=w;put(w)else
local k=#st-1
while k>0 and#nbs[st[k]]==0 do k=k-1 end
if k==0 then break end
if#st-k<=24 then for j=#st-1,k,-1 do put(st[j])end
else stroke(out);out={};put(st[k])end
for j=#st,k+1,-1 do st[j]=nil end
end
end
stroke(out);out={}V.pause(1)end
for v=1,pen.n do if#nbs[v]==1 then walk(v)end end
for v=1,pen.n do while#nbs[v]>0 do walk(v)end end
end
local function solid(x,y,rows)local pts,flip={},false
for k=1,#rows do
local a,b=x+rows[k][1],x+rows[k][2]
if flip then a,b=b,a end
flip=not flip
local n=#pts
pts[n+1],pts[n+2],pts[n+3],pts[n+4]=a,y+k-1,b,y+k-1
if#pts>=MAX_PTS*2 then stroke(pts);pts={b,y+k-1}end
end
stroke(pts)end
local function newRaw()return{id={},x={},y={},nb={},n=0}end
local function rawVertex(r,x,y)
x,y=round(x),round(y)local key=(x+2048)*8192+y+2048
local v=r.id[key]if not v then v=r.n+1;r.n=v;r.id[key]=v;r.x[v],r.y[v],r.nb[v]=x,y,{}end
return v
end
local function rawSeg(r,x1,y1,x2,y2)local a,b=rawVertex(r,x1,y1),rawVertex(r,x2,y2)if a==b then return end
local na=r.nb[a]for k=1,#na do if na[k]==b then return end end
na[#na+1]=b;r.nb[b][#r.nb[b]+1]=a
end
local function rounded(r,put,wob,steps)steps=steps or 3
for v=1,r.n do
if v%50==0 then V.pause(2)end
local nb,x,y=r.nb[v],r.x[v],r.y[v]if#nb==2 then
local ax,ay=(x+r.x[nb[1]])/2,(y+r.y[nb[1]])/2
local bx,by=(x+r.x[nb[2]])/2,(y+r.y[nb[2]])/2
local lx,ly=ax,ay
for k=1,steps do
local t=k/steps
local px=(1-t)*(1-t)*ax+2*t*(1-t)*x+t*t*bx
local py=(1-t)*(1-t)*ay+2*t*(1-t)*y+t*t*by
if k<steps and wob>0 then
local h=(x*31+y*17+k*53)%7-3
px,py=px+h*wob/3,py+((h*5)%7-3)*wob/3
end
put(lx,ly,px,py);lx,ly=px,py
end
else
for k=1,#nb do put((x+r.x[nb[k]])/2,(y+r.y[nb[k]])/2,x,y)end
end
end
end
local function firPts(pts,x,y,h)local w=round(h*0.42)local n=#pts
local function p(a,b)pts[n+1],pts[n+2]=a,b;n=n+2 end
p(x-w,y-3);p(x-round(w*0.35),y-3-fl(h/3));p(x-round(w*0.72),y-3-fl(h/3))
p(x-round(w*0.2),y-3-fl(h*0.66));p(x-round(w*0.45),y-3-fl(h*0.66));p(x,y-3-h)local flip=false
for yy=2,h,2 do
local tier=yy<=h/3 and yy/(h/3)*0.45 or yy<=h*0.67 and 0.2+(yy-h/3)/(h/3)*0.52 or 0.35+(yy-h*0.67)/(h/3)*0.65
local a,b=x,x+round(w*tier)if flip then a,b=b,a end
flip=not flip
p(a,y-3-h+yy);p(b,y-3-h+yy)end
p(x,y-3);p(x,y)end
local function oakPts(pts,x,y,s)local n=#pts
local function p(a,b)pts[n+1],pts[n+2]=x+round(a*s),y+round(b*s);n=n+2 end
p(-1,0);p(-1,-5);p(-5,-5);p(-7,-8);p(-5,-11);p(-5,-14);p(-1,-16);p(3,-15);p(6,-12);p(7,-8);p(5,-5);p(1,-5)
p(5,-6);p(6,-8);p(1,-7);p(6,-10);p(5,-12);p(1,-10);p(1,0)end
local function trees(list)local k=1
if thin and#list>4 then for j=#list,1,-1 do if j%3==2 then table.remove(list,j)end end end
while k<=#list do
local t,n=list[k],list[k+1]local pts={}local pair=n and not(t[4]and n[4])and abs(n[1]-t[1])<=24 and abs(n[2]-t[2])<=5
for j=k,pair and k+1 or k do
local u=list[j]if u[4]then oakPts(pts,u[1],u[2],u[3]/15)else firPts(pts,u[1],u[2],u[3])end
end
if#pts<=MAX_PTS*2 then stroke(pts);k=k+(pair and 2 or 1)else
pts={}if t[4]then oakPts(pts,t[1],t[2],t[3]/15)else firPts(pts,t[1],t[2],t[3])end
stroke(pts);k=k+1
end
end
end
local function mountain(i,x,y,r,wl,wr,lim)local function j(k,n)return roll(i,930+k+r,n)-1 end
local pts={x-wl,y+r}for k=3,1,-1 do pts[#pts+1]=x-round(wl*k/4)+j(k,5)-2;pts[#pts+1]=y+round(r*k/4)-j(k+4,4)end
pts[#pts+1]=x;pts[#pts+1]=y
local function edge(yy)return x+(yy-y)*wr/r end
for k=1,4 do
local yy=y+round(r*k/4)-(k<4 and j(k+8,4)or 0)local xx=round(edge(yy))+(k<4 and j(k+12,4)-1 or 0)if lim and xx>lim(yy)then break end
pts[#pts+1]=xx;pts[#pts+1]=yy
end
stroke(pts)pts={}local flip=false
local rx=x
for k=0,r-5,3 do
if k%9==6 then rx=rx-2 elseif k>0 then rx=rx+(k%2==0 and 1 or 2)end
rx=max(x-2,min(rx,edge(y+k)-1))local len=k<r*0.35 and r*0.62 or(r-k)*(0.55+j(k,5)/10)local ex,ey=rx,y+k
while ey-y-k<len and ey<y+r and not(lim and ex+wr/r*2>lim(ey+2))do ey=ey+2;ex=ex+wr/r*1.7 end
local a,b,c,d=rx,y+k,ex,ey
if flip then a,b,c,d=c,d,a,b end
flip=not flip
local n=#pts
pts[n+1],pts[n+2],pts[n+3],pts[n+4]=round(a),round(b),round(c),round(d)end
if#pts>MAX_PTS*2 then for k=#pts,MAX_PTS*2+1,-1 do pts[k]=nil end end
stroke(pts)if r>26 then
local sx,sy=x-round(wl*0.45),y+round(r*0.55)
stroke({x-3,y+round(r*0.2),x-5,y+round(r*0.38),sx+3,sy-2,sx+2,sy+round(r*0.2),sx-3,y+round(r*0.9),sx+2,sy+round(r*0.2),sx+5,y+round(r*0.86),sx+3,sy-2})end
end
local function at(x,y,pts)local out={}for k=1,#pts,2 do out[k]=x+pts[k];out[k+1]=y+pts[k+1]end
stroke(out)end
local function hill(x,y,w,h)local pts={}for k=0,8 do
local t=k/8
pts[#pts+1]=x-w+round(2*w*t);pts[#pts+1]=y-round(h*math.sin(3.14*t)*(1.12-0.24*t))end
for k=7,3,-1 do
local t=k/8
local cx,cy=x-w+2*w*t,y-h*math.sin(3.14*t)*(1.12-0.24*t)local l=h*(0.25+0.09*(k%3)+0.05*k)
local n=#pts
pts[n+1],pts[n+2],pts[n+3],pts[n+4],pts[n+5],pts[n+6]=round(cx),round(cy),round(cx+3),round(cy+l),round(cx),round(cy)end
stroke(pts)end
local Art={}function Art.house(x,y,w,h,r,win)spent=spent+1;V.cut(x,y-h,w,h)local pts,flip={},false
for k=0,r do
local ins=round(k*0.8)local a,b=x-2+ins,x+w+1-ins
if flip then a,b=b,a end
flip=not flip
local n=#pts
pts[n+1],pts[n+2],pts[n+3],pts[n+4]=a,y-h-k,b,y-h-k
end
stroke(pts)local wy=y-fl(h*0.55)stroke({x,y-h,x,y,x+w-1,y,x+w-1,y-h})for k=1,win or 1 do ink(x+round(w*k/((win or 1)+1))-1,wy-1,2,3)end
end
local TOWNS=S.data(12852,0,14,{v1=1,v2=2,v3=3,t1=4,t2=5,t3=6,c1=7,c2=8,c3=9,c4=10,gh=11,mh=12,mt=13,mc=14})local function townPic(name,x,y)local d=TOWNS:get(name,true)local function num(b)return b-(b>92 and 41 or 40)end
for k=1,#d[4],4 do
local p,q,w,h=d[4]:byte(k,k+3)local l=x+num(p)-d[1]local r=min(480,l+num(w));l=max(0,l)if r>l then spent=spent+1;V.cut(l,y+num(q)-d[2],r-l,num(h))end
end
for w in d[3]:gmatch('%S+')do
local t={w:byte(1,-1)}for k=1,#t,2 do t[k],t[k+1]=clamp(num(t[k])-d[1]+x,0,479),num(t[k+1])-d[2]+y end
stroke(t)end
end
local function drawNature(i,x,y,busy)local wi=W(i)local function r(k,n)return roll(i,900+k,n)-1 end
if wi==0 then
local a,b=r(1,24)-12,r(2,16)-8
at(x+a,y-14+b,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});at(x-a,y+12+b,{-8,1,-4,-1,0,1,4,-1,8,1})if roll(i,71,30)==1 then
at(x,y-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})at(x,y-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif wi then
for k=-2,2 do local l=24-math.abs(k)*5+r(k+5,6);at(x+r(k+9,8)-4,y+k*8,{-l,0,l,0})end
if ice(i)then at(x,y,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local relief,biome=T(i),B(i)local cold=Z(i)==1
if busy then
if relief==3 then mountain(i,x-20,y-30,20,13,13);mountain(i,x+21,y+4,19,13,13)elseif biome==1 then
trees({{x-27,y-8,14,not cold and r(1,3)==0},{x-14,y-19,14},{x+14,y-18,15},{x+27,y-8,13,not cold and r(2,3)==0},{x-24,y+22,14},{x+23,y+23,14}})elseif relief==2 then hill(x-18,y-12,13,9);hill(x+18,y+20,13,8)
elseif biome==2 then at(x,y,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});at(x,y,{10,22,26,13,30,16,14,25,10,22})elseif biome==3 then trees({{x-20,y-12,13,true},{x+22,y+22,13,true}})end
return
end
if relief==3 then
local f=r(3,3)if f==0 then
local mx,my=x+18,y-8
mountain(i,x-9,y-38,48,24,25,function(yy)return yy<my and 999 or mx-(yy-my)*15/30 end)mountain(i,mx,my,30,15,17)elseif f==1 then
local mx,my=x-14,y-14
mountain(i,mx,my,36,20,20)mountain(i,x+14,y-34,30,13,18)stroke({x+8,y+4,x+14,y-2,x+20,y+5,x+28,y+14,x+20,y+7,x+23,y+14,x+16,y+3,x+17,y+12})
else
mountain(i,x,y-40,34,18,20)mountain(i,x-19,y-2,26,15,14);mountain(i,x+18,y,25,14,15)end
if biome==1 then trees({{x-6,y+29,12},{x+5,y+33,12},{x+30,y+22,11}})end
elseif biome==1 then
local list={}local rows=relief==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}
if relief==2 then hill(x-12,y-20,18,12);hill(x+17,y-16,15,10)end
for q,rw in ipairs(rows)do
for k=1,rw[2]do
local tx=x+(k-(rw[2]+1)/2)*rw[3]+(q%2==0 and 4 or-4)+r(q*7+k,5)-2
list[#list+1]={round(tx),y+rw[1]+r(q*5+k,5)-2,13+r(q*3+k,4),not cold and r(q*11+k,4)==0}
end
end
trees(list)elseif relief==2 then
hill(x+4,y-12,22,13);hill(x-16,y+8,19,12);hill(x+18,y+12,18,11)if biome==3 then trees({{x-4,y+27,12,true},{x-28,y-8,12,true}})elseif biome==2 then at(x,y,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif biome==2 then
local function parcel(ox,oy,w,h,dir,step)local pts,flip={},false
local function q(u,v)return round(x+ox+u+v*0.45),round(y+oy+v-u*0.22)end
local function p(u,v)local a,b=q(u,v);pts[#pts+1]=a;pts[#pts+1]=b end
p(0,0);p(w,0);p(w,h);p(0,h);p(0,0)for k=step,(dir and w or h)-1,step do
local a,b=dir and k or 0,dir and 0 or k
local c,d=dir and k or w,dir and h or k
if flip then a,b,c,d=c,d,a,b end
flip=not flip
p(a,b);p(c,d)end
stroke(pts)end
local f=r(4,2)==0
parcel(-34,-12,26,17,f,4);parcel(-4,-20,30,18,not f,3);parcel(-24,10,22,17,not f,99);parcel(3,3,25,18,f,5)
if r(5,3)==0 then Art.house(x-18,y+20,10,6,5)else trees({{x-14,y+24,12,true},{x-33,y+8,11,true}})end
elseif biome==3 then
for k=0,4 do at(x+({-24,4,24,-10,15})[k+1]+r(k,7)-3,y+({-10,-20,-6,12,18})[k+1]+r(k+6,6)-3,{-5,-3,-2,2,-2,-5,0,2,2,-5,3,2,6,-3})end
if r(8,3)>0 then trees({{x-18,y+26,13,true},{x+3,y+2,14,true}})end
elseif biome==4 then
for k=0,2 do
local dx,dy=x+({-8,8,-10})[k+1],y+({-16,2,20})[k+1]at(dx,dy,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for k=0,3 do
local dx,dy,s=x+({-18,12,-6,22})[k+1],y+({-6,-14,20,14})[k+1],1+r(k+3,2)*0.3
local pts={}for _,v in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do pts[#pts+1]=round(v*s)end
at(dx,dy,pts)end
end
end
local function hexPaths(list,x,y,town)local out={}if town then
for k=1,#list do local a,b=list[k][1],list[k][2];out[k]={{a,b},{a+(x-a)*0.3,b+(y-b)*0.3}}end
return out
end
local function bend(p,q)local pts={}for k=0,4 do
local t=k/4
pts[k+1]={(1-t)^2*p[1]+2*t*(1-t)*x+t*t*q[1],(1-t)^2*p[2]+2*t*(1-t)*y+t*t*q[2]}
end
return pts
end
if#list==1 then return{{list[1],{x,y}}}end
out[1]=bend(list[1],list[2])local mid=out[1][3]for k=3,#list do out[k-1]={list[k],mid}end
return out
end
local function offset(pts,o)local out={}for k=1,#pts do
local a,b=pts[max(1,k-1)],pts[min(#pts,k+1)]
local ux,uy=b[1]-a[1],b[2]-a[2]local len=max(0.1,(ux*ux+uy*uy)^0.5)out[#out+1]=pts[k][1]-uy/len*o;out[#out+1]=pts[k][2]+ux/len*o
end
return out
end
local function along(pts,gap,fn)local left=gap/2
for k=1,#pts-1 do
local ax,ay,bx,by=pts[k][1],pts[k][2],pts[k+1][1],pts[k+1][2]
local len=((bx-ax)^2+(by-ay)^2)^0.5
local d=left
while d<len do
local t=d/len
fn(ax+(bx-ax)*t,ay+(by-ay)*t,-(by-ay)/len,(bx-ax)/len)d=d+gap
end
left=d-len
end
end
local PIC=S.data(12866,0,18,{map=1,place=2,hero=3,lady=4,deals=5,journal=6,flag=7,layers=8,aim=9,peak=10,pine=11,sea=12,hut=13,lorry=14,bus=15,train=16,plane=17,call=18})function M.pic(g,name,x,y)local d=PIC:get(name)if not d then return end
x,y=x-d[1]-40,y-d[2]-40
for w in d[3]:gmatch('%S+')do
local t={w:byte(1,-1)}for q=1,#t,2 do
local a,b=t[q],t[q+1]t[q],t[q+1]=a-(a>92 and 1 or 0)+x,b-(b>92 and 1 or 0)+y
end
g:polyline(t)end
end
local function townName(t,i,core)
local pop,r=Town.pop(t),roll(i,77,6)local plant=Town.count(t,'factory')+Town.count(t,'plant')+Town.count(t,'mine')>0
if not core then return pop>=1500 and't'..(r%2+1)or'v'..(r%3+1)end
if pop<200 then return'v'..(r%3+1)end
if pop<1200 then return plant and't3'or't'..(r%2+1)end
if t.id==1 then return'c4'end
return plant and r>2 and'c3'or'c'..(r%2+1)end
local function drawTown(i,x,y,t,plain)local core=t.cells[1]==i
if plain then
if core then ink(x-4,y-4,9,9)else ink(x-2,y-2,5,5)end
return
end
townPic(townName(t,i,core),x,y)end
local MAN={{-1,1},{-2,2},{-2,2},{-1,1},{-3,3},{-4,4},{-4,-4,-2,2,4,4},{-4,-4,-2,2,4,4},{-2,2},{-2,2},{-2,-1,1,2},{-2,-1,1,2},{-2,-1,1,2}}
local function man(x,y,put)local k=1
while k<=#MAN do
local row,n=MAN[k],1
while MAN[k+n]and table.concat(MAN[k+n],',')==table.concat(row,',')do n=n+1 end
for j=1,#row,2 do put(x+row[j],y+k-1,row[j+1]-row[j]+1,n)end
k=k+n
end
end
local function heroPin(x,y,onTown)
local py=onTown and(y-22)or y
V.cut(x-13,py-21,27,30)V.ink(x-11,py-19,23,23)local rows={}for k=0,8 do local w=max(1,11-fl(k*1.3));rows[#rows+1]={-w,w}end
solid(x,py+4,rows)man(x,py-15,V.cut)end
local cells
local function drawLocal(center,sel,pin,trace)local grid,river,road,rails,line,water=newPen(),newPen(),newPen(),newPen(),newPen(),newPen()
local rawRiver,rawCoast,sea=newRaw(),newRaw(),{}local seen,busy={},{}local net=Wd.net()local function to(pen)return function(a,b,c,d)seg(pen,a,b,c,d)end end
local cx,cy=Wd.xy(center)local origin=clamp(cx*80+cy%2*40,200,Wd.w*80-240)cy=clamp(cy,3,Wd.h-4)
cells={}for i=1,Wd.w*Wd.h do
local a,b=Wd.xy(i)local x,y=240+a*80+b%2*40-origin,MIDY+(b-cy)*69
if x>=0 and x<480 and y>=107 and y<=530 then cells[#cells+1]={x,y,i}end
end
for k=1,#cells do
local x,y,i=cells[k][1],cells[k][2],cells[k][3]local rd,rl={},{}for d=1,6 do
local j,e=near(i,d),d%6+1
local key=j and ekey(i,j)local x1,y1,x2,y2=x+VX[d],y+VY[d],x+VX[e],y+VY[e]if W(i)~=0 then
local ux,uy=(x2-x1)/46,(y2-y1)/46
seg(grid,x1,y1,x1+ux*4,y1+uy*4);seg(grid,x2,y2,x2-ux*4,y2-uy*4)end
if j and not seen[key]then
seen[key]=true
if Wd.river(i,j)then rawSeg(rawRiver,x1,y1,x2,y2)end
local na,nb=Wd.nat(i),Wd.nat(j)if na~=nb and na>0 and nb>0 then
local ax,ay,bx,by=x1+(x2-x1)/5,y1+(y2-y1)/5,x2-(x2-x1)/5,y2-(y2-y1)/5
seg(line,ax,ay,bx,by);seg(line,ax+1,ay+1,bx+1,by+1);seg(line,ax,ay+2,bx,by+2)
end
if(W(i)==nil)~=(W(j)==nil)then
rawSeg(rawCoast,x1,y1,x2,y2)local wx,wy=x,y
if W(i)==nil then wx,wy=x+VX[d]+VX[e],y+VY[d]+VY[e]end
for q=1,2 do
local px,py=q==1 and x1 or x2,q==1 and y1 or y2
local kk=(px+2048)*8192+py+2048
local s=sea[kk]or{0,0,px,py};sea[kk]=s
s[1],s[2]=s[1]+(wx-px)/46,s[2]+(wy-py)/46
end
sea[#sea+1]={x1,y1,x2,y2}end
end
if j then
local mx,my=(x1+x2)/2,(y1+y2)/2
if net.road[key]then rd[#rd+1]={mx,my}end
if net.rail[key]then rl[#rl+1]={mx,my}end
if net.road[key]then busy[i]=true end
end
end
local town=Wd.owner(i)
if#rd>0 and M.on[2]then
for _,p in ipairs(hexPaths(rd,x,y,town))do ply(road,offset(p,2.5));ply(road,offset(p,-2.5))end
end
if#rl>0 and M.on[3]then
for _,p in ipairs(hexPaths(rl,x,y,town))do
local side,q={},offset(p,8)for h=1,#q,2 do side[#side+1]={q[h],q[h+1]}end
local last=side[1]along(side,6,function(a,b,nx,ny)seg(rails,last[1],last[2],a,b);seg(rails,a,b,a+nx*3,b+ny*3);seg(rails,a,b,a-nx*3,b-ny*3)last={a,b}end)seg(rails,last[1],last[2],side[#side][1],side[#side][2])end
end
end
rounded(rawRiver,function(a,b,c,d)seg(river,a-1,b-1,c-1,d-1);seg(river,a+1,b+1,c+1,d+1)end,3)
rounded(rawCoast,function(a,b,c,d)seg(line,a,b,c,d);seg(line,a,b+1,c,d+1)end,2.5)for q=5,15,5 do
local r=newRaw()for _,s in ipairs(sea)do
local a,b=sea[(s[1]+2048)*8192+s[2]+2048],sea[(s[3]+2048)*8192+s[4]+2048]local la,lb=max(0.3,(a[1]^2+a[2]^2)^0.5),max(0.3,(b[1]^2+b[2]^2)^0.5)
rawSeg(r,a[3]+a[1]/la*q,a[4]+a[2]/la*q,b[3]+b[1]/lb*q,b[4]+b[2]/lb*q)end
rounded(r,q==15 and function(a,b,c,d)if fl(a+b)%3>0 then seg(water,a,b,c,d)end end or to(water),1)end
drawPen(line);drawPen(river);drawPen(road);drawPen(rails);drawPen(grid);drawPen(water)
local towns=0
for k=1,#cells do if Wd.owner(cells[k][3])then towns=towns+1 end end
local plain=towns*30>MAP_BUDGET-spent-120
local hx,hy,hs
for k=1,#cells do
local x,y,i=cells[k][1],cells[k][2],cells[k][3]local id=Wd.owner(i)if id and x>=26 and x<=453 then drawTown(i,x,y,S.st.towns[id],plain and i~=pin)end
if i==sel then
for q=0.94,0.84,-0.05 do
local pts={}for d=1,7 do local e=(d-1)%6+1;pts[#pts+1]=clamp(round(x+VX[e]*q),0,479);pts[#pts+1]=round(y+VY[e]*q)end
stroke(pts)end
end
if i==pin then hx,hy,hs=x,y,id end
if trace then
for d=1,3 do
local j=near(i,d)if j and trace[ekey(i,j)]then
local ux,uy=VX[d]+VX[d%6+1],VY[d]+VY[d%6+1]for h=0,3 do
local px,py=round(x+ux*h/4),round(y+uy*h/4)if px>3 and px<476 and py>YA+3 and py<YB-3 then ink(px-2,py-2,5,5)end
end
end
end
end
end
local n=#cells
thin=(MAP_BUDGET-spent)/max(1,n)<10
local jump=1
for _,q in ipairs({17,19,23})do if n%q~=0 then jump=q;break end end
for m=1,n do
if spent>=MAP_BUDGET then break end
local c=cells[(m*jump)%n+1]local x,y,i=c[1],c[2],c[3]if x>=34 and x<=445 and not Wd.owner(i)and(M.on[4]or W(i)~=nil)then
if MAP_BUDGET-spent<(n-m+1)*3 then
local ox=busy[i]and 20 or 0
if W(i)==0 then if i%3==0 then at(x,y,{-8,1,-4,-1,0,1,4,-1,8,1})end
elseif W(i)then at(x,y,{-14,0,14,0})elseif T(i)==3 then at(x-ox,y-ox/2,{-12,9,-1,-10,11,9,4,-2,1,4,-1,-10})elseif B(i)==1 then trees({{x-ox-6,y+8,13},{x-ox+7,y+9,12}})elseif T(i)==2 then at(x-ox,y+4,{-12,3,-6,-3,1,-4,7,-1,12,3})end
else drawNature(i,x,y,busy[i])end
end
end
if hx and hx>16 and hx<463 then heroPin(hx,hy,hs)end
for k=1,#cells do
local x,y,i=cells[k][1],cells[k][2],cells[k][3]local id=Wd.owner(i)if M.on[1]and id and S.st.towns[id].cells[1]==i and y>=118 and y<=524 then
local name=Town.name(S.st.towns[id])local w=min(150,S.U.width(name,17)+14)
local by=y+18;local bx=clamp(x-w//2,6,(by>298 and 416 or 474)-w)V.cut(bx-1,by-1,w+2,26);V.box(bx,by,w,24);V.box(bx+1,by+1,w-2,22)label(bx+7,by+2,name,17)end
end
V.cut(10,544,78,24);V.box(10,544,78,24)label(22,546,Wd.KM..S.L(' км',' km'),16)end
local function overviewPos(i,sx,sy)
local a,b=Wd.xy(i)return 10.001+(a+0.25+b%2*0.5)*sx,110.001+(b+0.5)*sy
end
local function drawOverview(sel,pin,trace)local sx,sy=460/Wd.w,452/Wd.h
local coast,river,road,rails,lake=newPen(),newPen(),newPen(),newPen(),newPen()local rc,rr=newRaw(),newRaw()
local net=Wd.net()local ex,ey={},{}for d=1,6 do ex[d],ey[d]=VX[d]*sx/80,VY[d]*sy/69 end
local function center(i)local x,y=overviewPos(i,sx,sy)return round(x),round(y)end
for i=1,Wd.w*Wd.h do
local x,y=overviewPos(i,sx,sy)for d=1,3 do
local j,e=near(i,d),d+1
if j then
local key=ekey(i,j)local shore=(W(i)==nil)~=(W(j)==nil)if shore or Wd.river(i,j)then
local x1,y1,x2,y2=x+ex[d],y+ey[d],x+ex[e],y+ey[e]if shore then rawSeg(rc,x1,y1,x2,y2)else rawSeg(rr,x1,y1,x2,y2)end
end
local na,nb=Wd.nat(i),Wd.nat(j)if na~=nb and na>0 and nb>0 then
local x1,y1,x2,y2=x+ex[d],y+ey[d],x+ex[e],y+ey[e]local ax,ay,bx,by=x1+(x2-x1)/4,y1+(y2-y1)/4,x2-(x2-x1)/4,y2-(y2-y1)/4
seg(coast,ax,ay,bx,by);seg(coast,ax+1,ay,bx+1,by);seg(coast,ax,ay+1,bx,by+1)end
local qx,qy=x+ex[d]+ex[e],y+ey[d]+ey[e]if net.road[key]then seg(road,x,y,qx,qy);seg(road,x,y,x,y+1);seg(road,x,y+1,qx,qy+1)end
if net.rail[key]then
seg(rails,x+2,y+3,qx+2,qy+3)local mx,my=(x+qx)/2+2,(y+qy)/2+3
seg(rails,mx,my,mx-(qy-y)*0.2,my+(qx-x)*0.2)end
end
end
if W(i)==1 then seg(lake,x-sx/3,y,x+sx/3,y)end
end
rounded(rc,function(a,b,c,d)seg(coast,a,b,c,d);seg(coast,a,b+1,c,d+1)end,1,3)
drawPen(coast);drawPen(road)rounded(rr,function(a,b,c,d)seg(river,a,b,c,d)end,1,3)drawPen(river);drawPen(lake);drawPen(rails)for id,t in ipairs(S.st.towns)do
local x,y=center(t.cells[1])local pop=Town.pop(t)local big=pop>=1200
ink(x-(big and 3 or 2),y-(big and 3 or 2),big and 7 or 5,big and 7 or 5)
if id==1 then spent=spent+1;V.box(x-6,y-6,13,13)end
end
for i=1,Wd.w*Wd.h do
local x,y=center(i)if trace then for d=1,3 do local j=near(i,d);if j and trace[ekey(i,j)]then ink(x-1,y-1,4,4)end end end
if i==sel then spent=spent+1;V.box(x-8,y-8,17,17)end
end
for b=1,Wd.h-1,2 do
local pts={}for a=0,Wd.w do
local i=a<Wd.w and Wd.idx(a,b)if i and W(i)==0 then
local x,y=overviewPos(i,sx,sy)local n=#pts
pts[n+1],pts[n+2],pts[n+3],pts[n+4]=round(x-sx*0.25),round(y+1),round(x+sx*0.25),round(y-1)else stroke(pts);pts={}end
end
end
local all=Wd.w*Wd.h
for n=1,all do
if spent>=MAP_BUDGET then break end
local i=(n*37)%all+1
if W(i)==nil and not Wd.owner(i)and not(net and false)then
local x,y=center(i)if T(i)==3 then stroke({x-5,y+4,x-1,y-4,x+5,y+4,x+2,y-1,x+1,y+3,x,y-2})elseif B(i)==1 then
if i%2==0 then stroke({x-3,y+3,x-3,y-3,x-5,y+1,x-1,y+1,x-3,y-3,x-3,y+3,x+3,y+5,x+3,y-1,x+1,y+3,x+5,y+3,x+3,y-1})end
elseif T(i)==2 then if i%2==0 then stroke({x-5,y+2,x-2,y-2,x+2,y-2,x+5,y+2})end end
end
end
if pin then local x,y=center(pin);V.cut(x-10,y-27,21,22);V.ink(x-9,y-26,19,18);man(x,y-24,V.cut);solid(x,y-8,{{-5,5},{-4,4},{-3,3},{-2,2},{-1,1},{0,0}})end
for id,t in ipairs(S.st.towns)do
if Town.pop(t)>=1200 or t.cells[1]==sel or t.cells[1]==pin then
local x,y=center(t.cells[1])local name=Town.name(t)local w=S.U.width(name,14)+6
local bx,by=clamp(x-w//2,2,478-w),y+8
V.cut(bx,by,w,17);label(bx+3,by,name,14)end
end
end
local keyNow
M.on={true,true,true,true}
function M.ready()local st=S.st
if not(st and st.hero)then return end
M.center=M.center or st.towns[st.hero.town].cells[1]M.pin=M.pin or st.towns[st.hero.town].cells[1]local on=0
for k=1,4 do on=on*2+(M.on[k]and 1 or 0)end
local key=table.concat({on,M.big and 1 or 0,M.center,M.sel or 0,M.pin,M.traceId or 0,st.day//28,S.ru and 1 or 0,st.seed},':')
if key==keyNow then return end
M.forget()rec,spent,seed={},0,st.seed
local b=ctx and ctx.budget
if b and b.extend then pcall(b.extend,b,20000)end
if M.big then drawOverview(M.sel,M.pin,M.trace)else drawLocal(M.center,M.sel,M.pin,M.trace)end
M.rec,M.cells,keyNow=rec,cells,key
rec,cells={},nil
end
function M.forget()keyNow,M.rec,M.cells=nil,nil,nil end
function M.draw(g)M.ready()local f=S.U.font
for k=1,#M.rec do
local p=M.rec[k]if type(p)=='string'then g:polyline((S.Iso.unpack(p)));goto next end
local r=p[5]if not r then g:polyline(p)
elseif r==0 then g:rect(p[1],p[2],p[3],p[4],{fill=true,color=0})elseif r==1 then g:rect(p[1],p[2],p[3],p[4],{fill=true})elseif r==3 then g:rect(p[1],p[2],p[3],p[4])else g:text(p[1],p[2],p[3],{font=f(p[4])})end::next::end
end
function M.hexAt(x,y)local best,bd
if M.big and keyNow then
local sx,sy=460/Wd.w,452/Wd.h
for i=1,Wd.w*Wd.h do
local px,py=overviewPos(i,sx,sy)local d=(round(px)-x)^2+(round(py)-y)^2
if not bd or d<bd then best,bd=i,d end
end
if bd and bd<=20*20 then return best end
return
end
for _,c in ipairs(M.cells or{})do
local d=(c[1]-x)^2+(c[2]-y)^2
if not bd or d<bd then best,bd=c[3],d end
end
if best and bd<=48*48 then return best end
end
function M.swipe(u,v)if M.big then return end
if math.abs(u)>=math.abs(v)and math.abs(u)<40 then u=u<0 and-80 or 80 end
M.move(-round(u/80),-round(v/69))end
function M.move(dx,dy)local x,y=Wd.xy(M.center)
M.center=Wd.idx(clamp(x+dx,2,Wd.w-3),clamp(y+dy,3,Wd.h-4))end
end
do
local S=Sim
local L,K,W,Town,Hero,A,U,P=S.L,S.K,S.W,S.Town,S.Hero,S.A,S.U,S.People
local scr=U.screens
local function terms(a,i,x,mins,cost)local out={}mins=mins or a.mins
cost=cost or A.costOf(a,Hero.town(),i or 0)
if A.start(a)>S.st.min then out[#out+1]=L(-785)..S.clock(A.start(a))end
if mins>0 then out[#out+1]=S.span(mins)end
if cost>0 then out[#out+1]=S.money(cost)end
return#out>0 and table.concat(out,' · ')or nil
end
local function button(a,i,x,label,sub,after)
if type(a)=='string'then a=A.by[a]end
local no=A.can(a,i,x)local function run()local ok=A.run(a,i,x)if S.st.hero.dead then S.forget();U.home('dead')elseif ok then
if a.cat=='sleep'or a.id=='ward'or a.id=='stay'then S.save();U.home('hero')elseif after then after()end
end
end
local go=a.sure and function()U.ask(S.T(a.name)..'?',sub or terms(a,i,x)or'',L(-786),run)end or run
return{'b',label or S.T(a.name),go,sub or terms(a,i,x),no}end
U.action=button
function U.moneyRow(a,i)if type(a)=='string'then a=A.by[a]end
local h=S.st.hero
local have=a.id=='put'and h.cash or h.bank
return{'b',S.T(a.name),function()U.sum(S.T(a.name),(a.id=='put'and L(-787)or L(-788))..S.money(have),have,S.T(a.name),function(n)local ok,no=A.run(a,i,n)return not ok and no or nil
end)end,S.money(have),have<=0 and(a.id=='put'and L(-789)or L(-790))or A.can(a,i,1)}end
local function onCredit(b,kind,cost,id,x,key)if not S.Money then return end
local h=S.st.hero
local n=cost-S.Money.own(kind,cost)
h.cash=h.cash+n
local no=A.can(A.by[id],nil,x)h.cash=h.cash-n
if not no then b[#b+1]=S.Money.creditRow(kind,cost,function()return A.run(A.by[id],nil,x)and true or false end,key)end
end
local function kindsWith(t,tag)local seen,out={},{}for _,i in ipairs(Town.find(t,tag))do
local kind=Town.kindOf(t.plots[i])if not seen[kind]then seen[kind]=true;out[#out+1]=i end
end
return out
end
local function picture(g,ox,oy,s)local function P(list)local out={}for k=1,#list,2 do out[k]=ox+list[k]*s//100;out[k+1]=oy+list[k+1]*s//100 end
return out
end
local function poly(list,white)g:polygon(P(list),{fill=true,color=white and 0 or nil})end
local function disc(x,y,r,white)g:circle(ox+x*s//100,oy+y*s//100,r*s//100,{fill=true,color=white and 0 or nil})end
disc(374,72,32)poly({240,150,440,250,240,350,40,250})
g:polygon(P({40,257,240,357,240,388,40,288}),{})for k=1,2 do local d=k*10;g:line(ox+40*s//100,oy+(257+d)*s//100,ox+240*s//100,oy+(357+d)*s//100)end
poly({240,357,440,257,440,288,240,388})local function mount(px,py,l,lb,r,rb,snow)poly({px,py-7,r+8,rb+3,l-8,lb+3},true)
poly({px,py,r,rb,l,lb})local sy=py+snow
local function on(x0,y0,t)return x0+(px-x0)*(100-t)//100,y0+(py-y0)*(100-t)//100 end
local ax,ay=on(l,lb,snow*100//(lb-py))local bx,by=on(r,rb,snow*100//(rb-py))local w=bx-ax
poly({px,py+6,bx-5,by,ax+w*78//100,sy+9,ax+w*60//100,sy-4,ax+w*42//100,sy+12,ax+w*24//100,sy-2,ax+5,ay},true)
end
mount(210,56,96,228,326,222,56)mount(126,128,60,254,198,244,34)mount(320,112,246,240,412,250,40)local R={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}for k=1,#R-5,3 do
local x0,y0,w0,x1,y1,w1=R[k],R[k+1],R[k+2],R[k+3],R[k+4],R[k+5]local dx,dy=x1-x0,y1-y0
local n=math.max(1,math.floor(math.sqrt(dx*dx+dy*dy)))local px,py=-dy*100//n,dx*100//n
poly({x0+px*w0//200,y0+py*w0//200,x1+px*w1//200,y1+py*w1//200,x1-px*w1//200,y1-py*w1//200,x0-px*w0//200,y0-py*w0//200},true)disc(x1,y1,w1//2,true)end
local function fir(cx,base,h)
local function shape(e)local t=h//3
local pts={cx,base-h-e}local side={}for i=1,3 do
local y=base-h+i*t-t//5
local half=h*(4+i*5)//40
side[#side+1]={half+e,y+e}if i<3 then side[#side+1]={half*5//10+e,y-t//6+e}end
end
for _,q in ipairs(side)do pts[#pts+1]=cx+q[1];pts[#pts+1]=q[2]end
for i=#side,1,-1 do pts[#pts+1]=cx-side[i][1];pts[#pts+1]=side[i][2]end
return pts
end
poly(shape(5),true)poly({cx-7,base-8,cx+7,base-8,cx+7,base+12,cx-7,base+12},true)poly(shape(0))poly({cx-3,base-8,cx+3,base-8,cx+3,base+8,cx-3,base+8})end
fir(118,266,78);fir(170,298,52);fir(362,264,70);fir(318,302,44)
end
scr.start=function()local b={{'img',424,function(g,x,y,w)picture(g,240-240*98//100,y-36,98)U.mid(0,480,y+358,'LIFE 17',44,true)U.mid(0,480,y+401,L(-791),20)U.text(12,y-2,S.ver,14)end}}
local w=S.saveTitle()if w then
if w==''then w=nil end
b[#b+1]={'b',w and L(-792)..w or L(-793),function()if S.load()then U.home(S.st.hero.dead and'dead'or'hero')else S.note(L(-794))end end}
end
b[#b+1]={'g',{L(-795),U.link('creator')},{L(-796),function()local C=S.Create
S.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 7)C.reroll();C.code='';C.origin=1+S.Face.dice(#S.Story.ORIGINS)-1
U.go('origin')end}}return b
end
scr.gen=function(left)return{{'h',L(-797)},{'t',S.F(L(-798),left or'')}}end
scr.cat=function(cat)local t=Hero.town()local name
for _,c in ipairs(A.CATS)do if c[1]==cat then name=S.T(c[2])end end
local b,none={{'h',name}},{}for _,a in ipairs(A.list)do
if a.cat==cat and A.shown(a)then
if not a.tag then
if a.id~='letter'then b[#b+1]=button(a)end
elseif a.id=='put'or a.id=='take'then
if Town.has(t,a.tag)then
local h=S.st.hero
b[#b+1]=U.moneyRow(a,nil)else none[#none+1]=a end
elseif a.id=='letter'then
if not Town.has(t,a.tag)then none[#none+1]=a end
else
local at=kindsWith(t,a.tag)for _,i in ipairs(at)do b[#b+1]=button(a,i,nil,S.T(Town.at(t,i).name)..': '..S.T(a.name))end
if#at==0 then none[#none+1]=a end
end
end
end
if#none>0 then
b[#b+1]={'gap',8}
b[#b+1]={'t',L(-799)}for _,a in ipairs(none)do
local id,path=W.nearest(t.id,a.tag)b[#b+1]={'s',S.T(a.name)..' — '..(id and S.F(L(-800),Town.name(S.st.towns[id]),S.span(path.mins))or L(-801))..'.'}
end
b[#b+1]={'b',L(-802),function()U.home('map')end}end
return b
end
scr.ask=function(a)if not a then return{{'h',''}}end
return{{'h',a[1]},{'t',a[2]or''},{'gap',8},{'b',a[3],function()U.back();local s=a[4](a[5]);if type(s)=='string'then S.note(s)end;if not a[6]then S.save()end end},
{'b',L(-803),function()U.back()end}}end
scr.home=function()local st,h,t=S.st,S.st.hero,Hero.town()local b={{'h',L(-804)}}local home=h.home
if home then
local ht=st.towns[home.town]local k=Town.at(ht,home.plot)b[#b+1]={'t',S.T(k.name)..', '..Town.name(ht)..'. '..(home.kin and L(-805)
or home.own and L(-806)or home.flat and S.F(L(-807),home.flat,S.money(A.flatFee(ht,home.plot,home.flat)))or S.F(L(-808),S.money(Town.rent(ht,k,home.plot))))}
else b[#b+1]={'t',L(-809)}end
S.Archive.rows(b)S.Bio.rows(b,h)if home and home.own then b[#b+1]={'b',L(-810),function()if S.House and S.st.hero.town==home.town then S.House.ensure(st.towns[home.town],home.plot)end;U.go('house',{t=home.town,i=home.plot,own=true})end}end
if scr.estates then b[#b+1]={'b',L(-811),U.link('estates')}end
b[#b+1]={'s',L(-812)}
if home and home.town==t.id then b[#b+1]=button('sleep_home')end
if Town.has(t,'bed')then b[#b+1]=button('sleep_inn',nil,nil,nil,S.T(Town.at(t,Town.find(t,'bed')[1]).name))else b[#b+1]={'s',L(-813)}end
for _,p in ipairs(h.pp)do if not A.can(A.by.stay,nil,p)then b[#b+1]=button('stay',nil,p,S.F(L(-814),P.name(p)))end end
b[#b+1]=button('sleep_out')b[#b+1]={'gap',8}for i=1,#t.plots do
local k,p=Town.at(t,i)if k and k.cap>0 and Town.ownerOf(p)==2 and Town.isOpen(t,i)and not(home and home.town==t.id and home.plot==i)then
b[#b+1]=button('move_in',nil,i,S.F(L(-815),S.lower(S.T(k.name))))end
end
local best={}for i=1,#t.plots do
if Town.roomAt(t,i)then
local k=Town.at(t,i)local j=best[k.id]if not(home and home.town==t.id and home.plot==i)and(not j or Town.rent(t,k,i)<Town.rent(t,k,j))then best[k.id]=i end
end
end
local any
for kind=1,5 do
local i=best[K.list[kind].id]if i then
if not any then b[#b+1]={'t',L(-816)};any=true end
b[#b+1]=button('rent',nil,i,S.T(K.list[kind].name),S.money(Town.rent(t,K.list[kind],i))..L(-817))
end
end
for kind=1,5 do
local i=best[K.list[kind].id]if i and K.list[kind].cap>8 then
if any~=2 then b[#b+1]={'t',L(-818)};any=2 end
local row={'g'}for n=2,4 do row[#row+1]={S.F(L(-819),n,S.money(A.flatPrice(t,i,n))),function()U.go('flat',{t=t.id,i=i,n=n})end}end
b[#b+1]={'s',S.T(K.list[kind].name)}b[#b+1]=row
end
end
if home and home.flat and home.town==t.id then
b[#b+1]={'b',L(-820),function()U.ask(L(-821),S.money(A.flatPrice(t,home.plot,home.flat)*4//5),L(-822),function()return S.F(L(-823),S.money(A.sellFlat(h)))end)end,S.money(A.flatPrice(t,home.plot,home.flat)*4//5)}
end
if not any then b[#b+1]={'t',L(-824)}end
if home and(home.rent or home.kin)then b[#b+1]=button('leave_home',nil,nil,home.town~=t.id and S.F(L(-825),Town.name(st.towns[home.town]))or nil)end
if home and home.town==t.id and home.own then b[#b+1]=button('sell_home',nil,nil,nil,S.money(S.px(K.cost((Town.at(t,home.plot))))*4//5))end
do
b[#b+1]={'gap',8}b[#b+1]={'t',(A.ownHome(t)or home and home.own)and L(-826)or L(-827)}
local k=K.list[K.by.hut]b[#b+1]={'b',L(-828),function()U.go('project',{t=t.id,home=true,who='hero'})end,L(-829)..S.money(Town.cost(t,k)*45//100+Town.land(t)),Town.scan(t).free==0 and L(-830)or nil}
end
return b
end
local M,Art=S.Map,S.TownArt
local LAND={s={'0C-','0C-'},l={'0D0','0D0'},p={'0D1','0D1'},a={'0D2','0D2'},f={'0D3','0D3'},h={'0D4','0D4'},H={'0D5','0D5'},m={'0D6','0D6'}}local function card(g,y,h)U.round(8,y,464,h,10);U.round(10,y+2,460,h-4,8)end
local function push(g,x,y,w,h,label,fn,heavy)U.btn(x,y,w,h,label,fn,heavy)end
scr.layers=function()local names={L(-839),L(-840),L(-841),L(-842)}local b={{'h',L(-843)}}
b[#b+1]={'b',L(-844),U.link('compare')}for k=1,4 do b[#b+1]={'b',(M.on[k]and'[x]  'or'[  ]  ')..names[k],function()M.on[k]=not M.on[k]end}end
return b
end
scr.spots=function()local st,h=S.st,S.st.hero
local b={{'h',L(-845)}}
local function row(t,text)b[#b+1]={'b',text,function()M.sel=t.cells[1];M.center=M.sel;M.big=false;U.home('map')end}end
b[#b+1]={'b',L(-844),U.link('compare')}row(Hero.town(),L(-846)..Town.name(Hero.town()))
if h.home then local t=st.towns[h.home.town];row(t,L(-847)..Town.name(t)..', '..S.T((Town.at(t,h.home.plot)).name))end
if h.job then local t=st.towns[h.job.town];row(t,L(-848)..Town.name(t)..', '..S.T((Town.at(t,h.job.plot)).name))end
if scr.estates then b[#b+1]={'b',L(-849),U.link('estates')}end
return b
end
scr.map=function()local st,h=S.st,S.st.hero
local here=Hero.town()M.pin=here.cells[1]M.center=M.center or M.pin
local function picture(g)M.draw(g)U.hit(0,82,480,494,function(x,y)
local i=M.hexAt(x,y)if not i then return end
M.sel=i
if M.big then M.big=false;M.center=i end
end)local side={{function(x,y)M.pic(g,'flag',x,y)end,U.link('spots')},{function(x,y)M.pic(g,'layers',x,y)end,U.link('layers')},{function(x,y)g:rect(x-10,y-1,21,3,{fill=true});g:rect(x-1,y-10,3,21,{fill=true})end,function()
if M.big then M.big=false;M.center=M.sel or M.pin;return end
local id=W.owner(M.sel or M.pin)if id==here.id then U.home('place')elseif id then S.note(L(-850))
else S.note(L(-851))end
end},{function(x,y)g:rect(x-10,y-1,21,3,{fill=true})end,function()M.big=true end},{function(x,y)M.pic(g,'aim',x,y)end,function()M.big=false;M.center=M.pin;M.sel=nil end}}
for k,b in ipairs(side)do
local by=327+49*(k-1)U.paper(422,by,52,45);U.round(422,by,51,44)b[1](448,by+22)U.hit(422,by,51,44,b[2])end
U.paper(420,277,56,47)U.round(422,278,51,44)for i=1,3 do U.fill(427+i*9,313-i*8,6,i*8)end
U.hit(420,277,56,47,U.link('compare'))
local sel=M.sel or M.pin
local id=W.owner(sel)U.paper(0,577,480,128)card(g,582,118)if S.said then
local lines=U.wrap(S.said,17,440)for k=1,math.min(#lines,5)do U.text(20,588+(k-1)*21,lines[k],17)end
U.hit(8,582,464,118,function()end)return
end
if id then
local t=st.towns[id]
local pop=Town.pop(t)M.pic(g,pop<200 and'hut'or'place',42,640)g:rect(76,592,1,98,{fill=true})U.bold(88,590,Town.name(t),22)U.text(88,620,S.F(L(-852),Town.class(t),pop),17)if id==here.id then
U.text(88,644,L(-853),17)
push(g,316,596,146,90,L(-854),function()U.home('place')end,true)else
local mins=W.reach(here.id)[id]U.text(88,644,mins and S.F(L(-855),S.span(mins))or L(-856),17)if Town.rail(t)then U.text(88,666,L(-857),16)end
push(g,316,596,146,90,L(-858),function()U.go('trip',id)end,true)end
else
local c=W.raw(sel)M.pic(g,(c=='s'or c=='l')and'sea'or c=='m'and'peak'or'pine',42,640)g:rect(76,592,1,98,{fill=true})U.bold(88,590,S.T(LAND[c]),22)U.text(88,620,L(-859),17)
U.text(88,644,L(-860),16)end
end
return{{'img',0,picture}}end
local sel,ward=nil,1
local NAMED={townhall=1,station=1,hospital=1,market=1,church=1}local COND={[0]={'0DT','0DT'},{'0DU','0DU'},{'0DV','0DV'},{'0DV','0DV'},{'0DW','0DW'},{'0DW','0DW'},
{'0DX','0DX'},{'0DX','0DX'},{'0DY','0DY'},{'0DY','0DY'},{'0DZ','0DZ'}}local WARD={{'0Da','0Da'},{'0Db','0Db'},{'0Dc','0Dc'},{'0Dd','0Dd'}}local function condLine(p)local c=Town.condOf(p);return S.F(L(-872),c,S.T(COND[c]))end
local RUIN=S.data(12884,0,7,{home=1,prod=2,trade=3,other=4,fall=5,biz=6,left=7})local function ruinTale(t,i,k)local h=S.hash(t.id,i,77,S.st.seed or 0)local y0=S.st.y0
local built=y0-15-h%50
local fell=built+4+h//7%math.max(1,y0-built-5)
local who={n=1+h//13%12,s=1+h//31%16}local n,f=P.pairs(who)local args={built,S.T(n),S.T(f),S.lower(S.T(k.name)),fell}local function one(key,salt)local list=RUIN:get(key);return S.F(S.T(list[1+h//salt%#list]),table.unpack(args))end
local cat=(k.cat=='home'or k.cat=='prod'or k.cat=='trade')and k.cat or'other'
local s=one(cat,3)..' '..one((cat=='prod'or cat=='trade')and h%3==0 and'biz'or'fall',5)local a=S.Civic and S.Civic.ruin and S.Civic.ruin(t)if a and h%2==0 then s=one(cat,3)..' '..S.F(L(-904),a)end
return s..' '..one('left',11)end
local function plotLine(t,i)local h=S.st.hero
local k,p=Town.at(t,i)if not k and p~=0 then return L(-905),L(-906)end
if not k then return L(-907),S.F(L(-908),S.money(Town.land(t)))end
local stage,cond=Town.stageOf(p),Town.condOf(p)if cond==0 then return L(-909)..S.lower(S.T(k.name)),L(-910)end
local s
if stage==1 and S.Hall and S.Hall.selfSite(t,i)then s=L(-911)elseif stage==1 then s=S.F(L(-912),Town.numOf(p))elseif stage==2 then s=L(-913)..condLine(p)
elseif k.cap>0 then s=S.F(L(-914),Town.numOf(p),k.cap)..condLine(p)else s=S.F(L(-915),Town.staff(t,i),k.jobs)..condLine(p)end
local own=Town.ownerOf(p)if own==2 then s=s..L(-916)elseif own==1 then s=s..L(-917)end
if h.home and h.home.town==t.id and h.home.plot==i then s=s..L(-918)end
if h.job and h.job.town==t.id and h.job.plot==i then s=s..L(-919)end
return S.T(k.name),s
end
scr.place=function()local st,h,t=S.st,S.st.hero,Hero.town()
local nd=#t.cells
if ward>nd then ward=1 end
if sel and(sel<(ward-1)*36+1 or sel>ward*36)then sel=nil end
local function picture(g)local names={L(-868),L(-869),L(-870),L(-871)}local n=nd+1
local bw=(464-(n-1)*6)//n
for d=1,n do
local x=8+(d-1)*(bw+6)local label=d<=nd and names[d]or L(-920)U.btn(x,88,bw,33,label,d<=nd and function()ward=d;sel=nil end or U.link('city'),false,d==ward)end
local c=Art.draw(g,t,ward)U.hit(0,126,480,404,function(x,y)local q=Art.touch(x,y)
sel=q and(ward-1)*36+q or nil
end)local seen={}for q=1,36 do
local i=(ward-1)*36+q
local k=Town.at(t,i)if k and Town.isOpen(t,i)then
local mine=h.home and h.home.town==t.id and h.home.plot==i and L(-921)or h.job and h.job.town==t.id and h.job.plot==i and L(-922)
if mine then Art.label(g,q,mine,true)elseif NAMED[k.id]and not seen[k.id]and i~=sel then seen[k.id]=true;Art.label(g,q,S.T(k.name))end
end
end
if sel then Art.pick(g,sel-(ward-1)*36)end
U.paper(0,528,480,177)if S.said then
card(g,534,166)local lines=U.wrap(S.said,17,440)
for k=1,math.min(#lines,7)do U.text(20,542+(k-1)*21,lines[k],17)end
U.hit(8,534,464,166,function()end)return
end
if sel then
local name,line=plotLine(t,sel)U.bold(16,536,name,22)local lines=U.wrap(line,17,448)for k=1,math.min(#lines,3)do U.text(16,566+(k-1)*21,lines[k],17)end
local k,p=Town.at(t,sel)local at=sel
local open=k and Town.isOpen(t,sel)push(g,12,644,224,52,open and L(-923)or L(-924),function()U.go('spot',at)end,true)if open and k.jobs>0 then push(g,244,644,224,52,L(-925),U.link('work'))
elseif open and k.cap>0 then push(g,244,644,224,52,L(-926),U.link('home'))elseif not k or Town.condOf(p)==0 then push(g,244,644,224,52,L(-927),function()U.go('spot',at)end)end
else
U.bold(16,536,Town.name(t)..', '..Town.class(t),22)
U.text(16,566,W.natName(W.natOf(t))..(t.cap and L(-928)or'')..S.F(L(-929),Town.pop(t)),17)U.text(16,590,L(-930),16)push(g,12,644,224,52,L(-804),U.link('home'),true)
push(g,244,644,224,52,L(-922),U.link('work'))end
end
return{{'img',0,picture}}end
U.heavy.place=function()local t=Hero.town()if ward>#t.cells then ward=1 end
if Art.stale(t,ward)then return function()Art.ready(t,ward)end,L(-931)end
end
local function deeds(b,t,i)local h=S.st.hero
local k,p=Town.at(t,i)local back=function()end
if not k or Town.condOf(p)==0 or Town.stageOf(p)==2 and Town.ownerOf(p)~=2 then
do
local kk=K.list[K.by.hut]b[#b+1]={'b',L(-932),function()U.go('project',{t=t.id,at=i,home=true,who='hero'})end,
L(-829)..S.money(Town.cost(t,kk)*45//100+(Town.ownerOf(p)==2 and 0 or Town.land(t))+(k and S.Hall.razeCost(t,k)or 0)),h.town~=t.id and L(-933)or nil}if k then b[#b+1]={'s',S.F(L(-934),S.money(S.Hall.razeCost(t,k)))}end
end
if not k and Town.ownerOf(p)==2 then
local sum=Town.land(t)*4//5
b[#b+1]={'b',L(-935),function()U.go('biz_open',{at=i})end}b[#b+1]={'b',L(-936),function()U.ask(L(-937),S.money(sum),L(-822),function()
if t.gov<sum then return L(-938)end
S.pay({t.id,'gov'},'hero',sum,'sale');t.plots[i]=0;Town.touch(t);U.back()return S.F(L(-939),S.money(sum))
end)end,S.money(sum),h.town~=t.id and L(-933)or nil}end
return
end
local own=Town.ownerOf(p)local live=h.home and h.home.town==t.id and h.home.plot==i
if own==2 then
b[#b+1]={'r',L(-940),live and L(-941)or S.money(Town.yield(t,i))..L(-817)}
if not live then b[#b+1]=button('sell',nil,i,nil,S.money(Town.price(t,i)*4//5))end
if k.cap>0 and not live and Town.isOpen(t,i)then b[#b+1]=button('move_in',nil,i)end
elseif own==0 and Town.stageOf(p)~=1 then
b[#b+1]={'r',L(-942),S.money(Town.price(t,i))}
local why=S.Life and S.Life.why(t,i)if why and#why>0 then b[#b+1]={'s',S.F(L(-943),table.concat(why,', '))}end
if k.cap>0 and Town.isOpen(t,i)then
b[#b+1]=button('rent',nil,i,L(-944),S.money(Town.rent(t,k,i))..L(-817))
end
if k.cap>0 and k.cap<=8 and Town.numOf(p)==0 and Town.isOpen(t,i)then b[#b+1]=button('buy_home',nil,i,L(-945),S.money(Town.price(t,i)))onCredit(b,'h',Town.price(t,i),'buy_home',i,t.id*1000+i)else b[#b+1]=button('buy',nil,i,nil,S.money(Town.price(t,i)));onCredit(b,'b',Town.price(t,i),'buy',i,t.id*1000+i)end
end
end
scr.spot=function(i)local st,h,t=S.st,S.st.hero,Hero.town()local name,line=plotLine(t,i)local b={{'h',name},{'t',WARD[(i-1)//36+1]and S.T(WARD[(i-1)//36+1])..'. '..line or line}}local k,p=Town.at(t,i)if k and Town.condOf(p)==0 then b[#b+1]={'note',ruinTale(t,i,k)}end
local n=#b
if k and Town.isOpen(t,i)then
for _,a in ipairs(A.list)do
if a.tag and A.place(a,i)==i and A.shown(a)then
if a.id=='put'or a.id=='take'then
b[#b+1]=U.moneyRow(a,i)elseif a.id=='letter'then b[#b+1]={'b',S.T(a.name),U.link('people')}elseif a.id=='build_home'then b[#b+1]={'b',S.T(a.name),U.link('home')}
else b[#b+1]=button(a,i)end
end
end
if h.job and h.job.town==t.id and h.job.plot==i then b[#b+1]=button('shift')end
for _,v in ipairs(Hero.vacancies(t))do
if v.plot==i then b[#b+1]=button('apply',nil,v,L(-946)..S.T(K.tier[v.tier].name),S.money(S.Work.weekPay(h,{town=t.id,plot=i,tier=v.tier}))..L(-817))end
end
end
deeds(b,t,i)for _,fn in ipairs(U.spotMore)do fn(b,t,i)end
if#b==n then b[#b+1]={'s',L(-947)}end
b[#b+1]={'b',L(-948),function()ward,sel=(i-1)//36+1,i;U.home('place')end}
return b
end
local CATS={{'home',{'0EU','0EU'}},{'prod',{'0Er','0Er'}},{'trade',{'043','043'}},{'fun',{'0Es','0Es'}},{'care',{'0Et','0Et'}},{'civic',{'0Eu','0Eu'}},{'idle',{'0Ev','0Ev'}},{'land',{'0Ew','0Ew'}}}
local function catOf(t,i)local k,p=Town.at(t,i)if not k then return'land'end
if Town.stageOf(p)==2 then return'idle'end
return k.cat
end
scr.city=function()local st,t=S.st,Hero.town()local c=Town.scan(t)local w,e,j=Town.labour(t)local b={{'h',Town.name(t)..', '..Town.class(t)},
{'r',L(-955),S.F(L(-956),c.res,c.cap-c.res)},{'r',L(-922),S.F(L(-957),j,w)},{'r',L(-958),tostring(w-e)},
{'r',L(-959),W.natName(W.natOf(t))..(t.cap and L(-928)or'')},{'r',L(-960),S.money(t.gov)},{'gap',6},{'t',L(-961)}}
table.insert(b,7,{'b',L(-962),function()U.go('local_history',t.id)end})local n={}for i=1,#t.plots do local cat=catOf(t,i);n[cat]=(n[cat]or 0)+1 end
for _,cat in ipairs(CATS)do
if n[cat[1]]then b[#b+1]={'b',S.T(cat[2]),function()U.go('list',cat[1])end,tostring(n[cat[1]])}end
end
if Town.rail(t)then b[#b+1]={'s',L(-963)}end
return b
end
scr.list=function(cat)local t=Hero.town()local title
for _,c in ipairs(CATS)do if c[1]==cat then title=S.T(c[2])end end
local b={{'h',title}}
local last
for i=1,#t.plots do
if catOf(t,i)==cat then
local k,p=Town.at(t,i)local d=(i-1)//36+1
if d~=last then last=d;b[#b+1]={'gap',6};b[#b+1]={'s',S.T(WARD[d])}end
local sub
if not k then sub=S.money(Town.land(t))else
sub=Town.condOf(p)..'/10'if Town.stageOf(p)==0 then sub=sub..' · '..(k.cap>0 and Town.numOf(p)..'/'..k.cap or Town.staff(t,i)..'/'..k.jobs)end
local own=Town.ownerOf(p)sub=sub..' · '..(own==2 and L(-964)or own==1 and L(-965)or S.money(Town.price(t,i)))end
b[#b+1]={'b',k and(Town.condOf(p)==0 and L(-909)..S.lower(S.T(k.name))or S.T(k.name))or L(-907),function()U.go('spot',i)end,sub}
end
end
return b
end
local heroTab=1
S.on('begin',function()heroTab=1 end)S.on('load',function()heroTab=1 end)scr.hero=function()local st,h,t=S.st,S.st.hero,Hero.town()local b={{'img',74,function(g,x,y)U.bold(x,y+2,Hero.name(h)..', '..Hero.age(),24)local subtitle=not h.home and L(-966)or h.home.town~=h.town and L(-967)
or h.home.own and L(-968)or h.home.kin and L(-969)or h.home.flat and L(-970)or L(-971)if h.job then subtitle=subtitle..' · '..S.money(S.Work.weekPay(h,h.job))..L(-972)
elseif h.mayor and st.civ and st.civ.of then subtitle=subtitle..' · '..S.money(S.Civic.salary(st.towns[st.civ.of.c]))..L(-972)end
U.text(x,y+38,U.wrap(subtitle,18,380)[1]or'',18)if h.look and S.Face then
S.Face.draw(g,404,y-2,0.62,h.look,Hero.age())
U.hit(400,y-2,70,74,U.link('face'))end
end},{'img',50,function(g,x,y)local names={L(-973),L(-974),L(-975),L(-976)}for k=1,4 do
local bx=8+(k-1)*117
U.btn(bx,y,113,40,names[k],function()heroTab=k;U.page=1 end,false,heroTab==k)
end
end}}if heroTab==2 then
b[#b+1]={'r',L(-977),S.cap(S.T(K.edu[h.edu+1]))}b[#b+1]={'bar',L(-978),h.skill}b[#b+1]={'gap',8}for i=1,6 do
b[#b+1]={'bar',S.T(Hero.STATS[i][1]),(h.stats and h.stats[i]or 4)*10,h.stats and h.stats[i]or 4}
b[#b+1]={'s',S.T(Hero.STATS[i][2])}end
b[#b+1]={'gap',8}b[#b+1]={'b',L(-979),U.link('rpg')}b[#b+1]={'b',L(-980),U.link('face')}return b
elseif heroTab==3 and scr.family then
local f=scr.family()for k=2,#f do b[#b+1]=f[k]end
return b
elseif heroTab==4 then
local f=scr.fate()b[#b+1]={'b',L(-981),U.link('deeds')}for k=3,#f do b[#b+1]=f[k]end
if#f<3 then b[#b+1]={'t',L(-982)}end
return b
end
S.Dashboard.rows(b,h,t)return b
end
local DEAL_GROUP={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local DEAL_HEAD={{'0FN','0FN'},{'0FO','0FO'},{'0FP','0FP'},{'0FQ','0FQ'},{'0FR','0FR'}}
scr.deals=function(arg)local b={{'h',L(-769)}}local gs={{'g',{L(-922),U.link('work')}},{'g',{L(-804),U.link('home')},{L(-988),U.link('people')}},{'g'},{'g',{L(-952),U.link('city')}},{'g'}}
for _,c in ipairs(A.CATS)do local g=gs[1];g[#g+1]={S.T(c[2]),function()U.go('cat',c[1])end}end
for _,e in ipairs(U.dealsMore)do
if not e[3]or e[3]()then local g=gs[DEAL_GROUP[e[2]]or 4];g[#g+1]={S.T(e[1]),function()U.go(e[2])end}end
end
local open=type(arg)=='number'and gs[arg]
if open then b[1]={'h',S.T(DEAL_HEAD[arg])};b[#b+1]=open
else
b[#b+1]={'s',S.T(DEAL_HEAD[1])};b[#b+1]=gs[1]local row={'g'}for n=2,#gs do if#gs[n]>1 then row[#row+1]={S.T(DEAL_HEAD[n]),function()U.go('deals',n)end}end end
b[#b+1]={'s',L(-989)};b[#b+1]=row
end
local h=S.st.hero
local far=Hero.rumour(Hero.town())if not arg and not Hero.post(h)and far then b[#b+1]={'s',S.F(L(-990),Town.name(far))}end
return b
end
scr.dead=function()
local h=S.st.hero
local d=h.dead
return{{'h',L(-991)},{'t',S.F(L(-992),d.age,S.T(Hero.CAUSE[d.cause]or Hero.CAUSE.ill),Town.name(S.st.towns[d.town]))},
{'r',L(-977),S.T(K.edu[h.edu+1])},{'r',L(-993),tostring(h.shifts)},{'r',L(-994),S.money(h.cash+h.bank)},{'gap',10},{'b',L(-795),function()U.home('start')end}}
end
scr.flat=function(a)local st,h=S.st,S.st.hero
local t=a and st.towns[a.t]local k=t and Town.at(t,a.i)if not k or not Town.roomAt(t,a.i)then return{{'h',L(-995)},{'t',L(-996)}}end
local sum=A.flatPrice(t,a.i,a.n)local function buy()if h.cash<sum then S.note(L(-997));return false end
A.sellFlat(h)S.pay('hero',{t.id,'biz'},sum,'build')h.home={town=t.id,plot=a.i,flat=a.n}S.note(L(-998))
U.back()return true
end
local b={{'h',S.F(L(-999),a.n)},{'t',S.T(k.name)..', '..Town.name(t)..S.F(L(-1000),Town.condOf(t.plots[a.i]))},{'r',L(-942),S.money(sum)},
{'r',L(-1001),S.money(A.flatFee(t,a.i,a.n))..L(-817)},{'s',L(-1002)}}
local row={'g'}for n=2,4 do row[#row+1]={S.F(L(-1003),n),function()a.n=n end,a.n==n}end
b[#b+1]=row
local off=h.town~=t.id and L(-933)or h.home and h.home.own and L(-1004)or nil
b[#b+1]={'b',S.F(L(-1005),S.money(sum)),buy,nil,off or h.cash<sum and L(-997)or nil}if S.Money and not off then b[#b+1]=S.Money.creditRow('h',sum,buy)end
return b
end
end
do
local S=Sim
local L,U,Hero,Face,P=S.L,S.U,S.Hero,S.Face,S.People
local scr=U.screens
local clamp=S.clamp
local C={year=1900,place=2,code='',origin=1,nations=3,size=3}S.Create=C
for _,n in ipairs{'creator','letter','face','world','code','origin'}do U.bare[n]=true;U.plain[n]=true end
local g
local function head(s)U.bold(16,12,s,24);g:line(0,50,480,50);g:line(0,51,480,51)end
local function btn(x,y,w,h,label,fn,heavy)U.btn(x,y,w-2,h-3,label,fn,heavy)end
local function card(x,y,w,h,fn)U.round(x,y,w,h);if fn then U.hit(x,y,w,h,fn)end end
local function page(fn)return{{'img',10,function(canvas)g=canvas;fn()end}}end
local function turn(x,y,w,h,left,fn)U.round(x,y,w-2,h-3);U.foot(x,y,w-2,h-3);U.chevron(x+w//2,y+h//2-1,left);U.hit(x,y,w,h,fn)end
local function scale(...)U.scale(...)end
local function rollName(p)p.n,p.s,p.name=Face.dice(12),Face.dice(16),nil end
function C.reroll()
local p={sex=Face.dice(2),stats={2,2,2,2,2,2}}p.age=16+math.min(Face.dice(40),Face.dice(40))rollName(p)for _=1,Hero.POINTS-12 do
local k=Face.dice(6)while p.stats[k]>=Hero.TOP do k=k%6+1 end
p.stats[k]=p.stats[k]+1
end
p.look=Face.random(p.sex)C.p=p
return p
end
local function free(p)local s=p.stats;return Hero.POINTS-(s[1]+s[2]+s[3]+s[4]+s[5]+s[6])end
local function years(n)if not S.ru then return n..(n==1 and' year'or' years')end
local d,dd=n%10,n%100
return n..((d==1 and dd~=11)and' год'or(d>=2 and d<=4 and(dd<12 or dd>14))and' года'or' лет')
end
S.years=years
scr.creator=function()local p=C.p or C.reroll()return page(function()local left=free(p)head(L(-768))card(8,66,464,114)Face.draw(g,18,70,0.95,p.look,p.age)U.bold(130,74,Hero.name(p),22)U.text(130,104,(p.sex==1 and L(-1006)or L(-1007))..' · '..years(p.age),18)
btn(130,132,165,44,L(-1008),function()C.edit=Hero.name(p);C.lat=not S.ru;C.cap=false;U.go('letter')end)btn(300,132,164,44,L(-980),U.link('face'))U.hit(12,68,112,108,U.link('face'))btn(8,186,148,48,L(-1009),C.reroll)
btn(160,186,148,48,L(-1010),function()p.sex=3-p.sex;p.look=Face.random(p.sex);if not p.name then rollName(p)end end)btn(312,186,78,48,L(-1011),function()p.age=clamp(p.age-1,17,65)end)btn(394,186,78,48,L(-1012),function()p.age=clamp(p.age+1,17,65)end)
for i=1,6 do
local y=246+(i-1)*66
U.bold(14,y+6,S.T(Hero.STATS[i][1]),20)U.bold(186,y+5,tostring(p.stats[i]),22)U.text(14,y+32,S.T(Hero.STATS[i][2]),16)btn(224,y,60,56,'-',function()p.stats[i]=math.max(1,p.stats[i]-1)end)for k=1,Hero.TOP do local x=278+k*15;if k<=p.stats[i]then U.fill(x,y+18,9,20)else g:rect(x,y+18,9,20)end end
btn(410,y,60,56,'+',function()if left<=0 then S.note(L(-1013))elseif p.stats[i]<Hero.TOP then p.stats[i]=p.stats[i]+1
else S.note(L(-1014))end
end)end
if S.said then
U.paper(8,644,464,64);g:rect(8,644,464,64);U.fill(8,644,5,64)for k,line in ipairs(U.wrap(S.said,18,440))do if k<=2 then U.text(22,650+(k-1)*26,line,18)end end
else
U.mid(0,480,650,L(-1015)..left,21,true)
U.mid(0,480,680,L(-1016),16)end
btn(8,722,148,66,L(-771),function()U.back()end)btn(164,722,308,66,L(-1017),function()if left>0 and not p.warned then p.warned=true;S.note(L(-1018));return end
U.go('world')end,true)end)end
scr.letter=function()return page(function()head(L(-1019))card(10,74,460,66)U.mid(10,460,94,C.edit..'_',24,true)local lo=C.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local up=C.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local alpha=C.cap and up or lo
local step=C.lat and 1 or 2
local function add(ch)local _,len=C.edit:gsub('[^\128-\191]','')if len<24 then C.edit=C.edit..ch;C.cap=(ch==' 'or ch=='-')end
end
for j=1,#alpha//step do
local ch=alpha:sub(1+(j-1)*step,j*step)btn(6+((j-1)%7)*67,156+(j-1)//7*68,66,66,ch,function()add(ch)end)end
btn(8,510,102,60,C.lat and'АБВ'or'ABC',function()C.lat=not C.lat end)btn(114,510,96,60,C.cap and'abc'or'ABC',function()C.cap=not C.cap end)
btn(214,510,168,60,L(-1020),function()add(' ')end)btn(386,510,86,60,'-',function()add('-')end)btn(8,576,224,60,L(-1021),function()C.edit='';C.cap=true end)btn(238,576,234,60,L(-1022),function()C.edit=C.edit:gsub('[^\128-\191][\128-\191]*$','');if C.edit==''then C.cap=true end end)
btn(8,646,168,68,L(-1023),function()U.back()end)btn(182,646,290,68,L(-1024),function()local s=C.edit:match('^%s*(.-)%s*$')local p=C.who or C.p
if s~=''and p then p.name=s end
C.who=nil
U.back()end,true)end)end
scr.face=function()local live=S.st and S.st.hero and not C.p
local p=live and S.st.hero or C.p
if not p then return{{'t',''}}end
return page(function()local f=Face.parse(p.look)local age=C.old and 70 or p.age or Hero.age()head(L(-1025))g:rect(144,62,192,206);Face.draw(g,160,84,1.6,p.look,age)btn(8,84,128,60,L(-1009),function()p.look=Face.random(p.sex or 1)end)
btn(344,84,128,60,C.old and L(-973)or L(-1026),function()C.old=not C.old end)for k,d in ipairs(Face.PARTS)do
local x,y=8+(k-1)%2*236,278+(k-1)//2*72
local function by(n)f[k]=(f[k]-1+n)%d[2]+1;p.look=table.concat(f,'.')end
U.mid(x,228,y,S.T(d[1]),16)
turn(x,y+20,72,46,true,function()by(-1)end)U.mid(x+72,84,y+33,f[k]..' / '..d[2],18,true)turn(x+156,y+20,72,46,false,function()by(1)end)end
btn(8,724,464,64,L(-1024),function()C.old=nil;if live then S.save()end;U.back()end,true)end)end
local ERA={
{1925,{'0G3','0G3'}},{1945,{'0G4','0G4'}},{1970,{'0G5','0G5'}},
{9999,{'0G6','0G6'}},}local LO,HI=1900,1960
local BUMP={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local function sketch(x,y,w,h)g:rect(x,y,w,h);g:rect(x+3,y+3,w-6,h-6)
local z,nn=S.W.sizeOf(C.size),C.nations
local k=({0.55,0.75,0.95})[C.size]local cx,cy=x+w//2,y+h//2-6
local rx,ry=(w//2-14)*k,(h//2-18)*k
local function rim(a,r0)local n=math.floor(a)%20
local r=(BUMP[n+1]+(BUMP[(n+1)%20+1]-BUMP[n+1])*(a-math.floor(a)))/100*r0
local t=a*math.pi/10
return math.floor(cx+rx*r*math.cos(t)+0.5),math.floor(cy+ry*r*math.sin(t)+0.5)end
for e=1,3 do
local pts={}for a=0,20 do local u,v=rim(a,1+(e-1)*4/rx);pts[#pts+1],pts[#pts+2]=u,v end
if e==1 then g:polyline(pts)else for a=e,19,2 do g:line(pts[a*2-1],pts[a*2],pts[a*2+1],pts[a*2+2])end end
end
if nn>1 then
for j=1,nn do
local a=(j-0.5)*20/nn
for q=1,9,2 do
local u1,v1=rim(a,0.1+q*0.09);local u2,v2=rim(a,0.1+(q+1)*0.09)g:line(u1,v1,u2,v2)end
end
end
for t=1,z[3]do
local c=(t-1)%nn
local f=((t-1)//nn*0.618+0.21)%1
local u,v=rim((c-0.5+0.15+f*0.7)*20/nn,0.3+0.55*((t*0.414+0.1)%1))
if t<=nn then U.fill(u-3,v-3,7,7);U.paper(u-1,v-1,3,3)else U.fill(u-1,v-1,3,3)end
end
local km=z[1]*S.W.KM
local bar=math.floor(50*rx*2/km+0.5)U.fill(x+10,y+h-14,bar,3);g:line(x+10,y+h-18,x+10,y+h-11);g:line(x+10+bar,y+h-18,x+10+bar,y+h-11)U.text(x+16+bar,y+h-24,L(-1031),14)
end
scr.world=function()return page(function()C.year=clamp(C.year,LO,HI)head(L(-1032))sketch(8,68,184,124)local era;for _,e in ipairs(ERA)do if C.year<e[1]then era=S.T(e[2]);break end end
for k,line in ipairs(U.wrap(era,18,264))do if k<=3 then U.text(204,74+(k-1)*24,line,18)end end
local z=S.W.sizeOf(C.size)U.text(204,150,S.F(L(-1033),z[3],z[1]*S.W.KM,z[2]*S.W.KM),16)U.text(204,172,({L(-1034),L(-1035),L(-1036)})[C.size],16)
U.text(14,206,L(-1037),19);U.bold(168,205,tostring(C.year),20)scale(92,236,296,C.year-LO+1,HI-LO+1,tostring(LO),tostring(HI),function(k)C.year=LO+k-1 end)btn(8,226,60,50,'-1',function()C.year=math.max(LO,C.year-1)end)btn(412,226,60,50,'+1',function()C.year=math.min(HI,C.year+1)end)
U.text(14,300,L(-1038),19);U.bold(168,299,tostring(C.nations),20)scale(26,330,428,C.nations,6,'1','6',function(k)C.nations=k end)U.text(14,388,L(-1039),16)
card(8,420,464,62,U.link('code'))U.text(22,309+120,L(-1040),19);U.bold(168,428,C.code==''and L(-1041)or C.code,20)U.text(22,454,L(-1042),16)
U.chevron(452,451)local SZ={L(-1043),L(-1044),L(-1045)}U.text(14,500,L(-1046),19);U.bold(168,499,SZ[C.size],20)scale(26,530,428,C.size,3,SZ[1],SZ[3],function(k)C.size=k end)btn(8,722,148,66,L(-771),function()U.back()end)
local levels={L(-1047),L(-1048),L(-1049)}local level=C.level or 2
U.bold(14,590,L(-1050),19)for i=1,3 do
U.btn(8+(i-1)*156,618,150,48,levels[i],function()C.level=i end,false,level==i)end
U.text(14,679,level==1 and L(-1051)or level==3 and L(-1052)or L(-1053),16)
btn(164,722,308,66,L(-1054),U.link('origin'),true)end)end
scr.code=function()return page(function()head(L(-1040))for k,line in ipairs(U.wrap(L(-1055),20,444))do U.text(17,68+(k-1)*26,line,20)end
card(8,190,464,78)U.mid(8,464,212,C.code==''and L(-1041)or C.code..(#C.code<6 and'_'or''),30,true)for k=1,12 do
local x,y=8+(k-1)%3*157,292+(k-1)//3*88
if k==12 then turn(x,y,150,80,true,function()C.code=C.code:sub(1,-2)end)else
local s=k==10 and L(-1056)or k==11 and'0'or tostring(k)
btn(x,y,150,80,s,function()if k==10 then C.code=''elseif#C.code<6 then C.code=C.code..s end end)end
end
btn(8,722,464,66,L(-1024),function()U.back()end,true)end)end
end
do
local S=Sim
local L,U=S.L,S.U
local scr=U.screens
local Scene={defs={}}S.Scene=Scene
function Scene.def(id,d)Scene.defs[id]=d end
local function val(v,a)if type(v)=='function'then return v(a)end return S.T(v)end
function Scene.push(id,a)local st=S.st
if not Scene.defs[id]or not st or not st.hero or st.hero.dead then return false end
st.scenes=st.scenes or{}
if#st.scenes>=6 then return false end
st.scenes[#st.scenes+1]={id=id,a=a or{}}return true
end
function Scene.waiting()local q=S.st and S.st.scenes;return q and#q or 0 end
function Scene.tick()local st=S.st
local q=st and st.scenes
if not q or not q[1]or not st.hero or st.hero.dead then return end
while q[1]and not Scene.defs[q[1].id]do table.remove(q,1)end
local top=U.stack[#U.stack]if q[1]and top and not U.bare[top[1]]and top[1]~='scene'and top[1]~='story'then U.go('scene')end
end
local function done()table.remove(S.st.scenes,1)S.save()U.back()end
scr.scene=function()
local q=S.st.scenes
local e=q and q[1]local d=e and Scene.defs[e.id]if not d then return{{'h',L(-1057)},{'b',L(-1058),function()U.back()end}}end
local a=e.a
local b={{'h',val(d.t,a)}}local who=d.who and d.who(a)
if who and S.Face then b[#b+1]={'img',96,function(g,x,y)S.Face.who(g,x,y,0.8,who);U.bold(x+96,y+30,S.People.name(who),20)end}end
if e.out then
if e.ol==(S.ru and 1 or 0)then b[#b+1]={'t',e.out}end
b[#b+1]={'gap',10}b[#b+1]={'b',L(-1058),done}return b
end
b[#b+1]={'t',val(d.x,a)}b[#b+1]={'gap',10}for _,o in ipairs(d.o or{{{'0GY','0GY'}}})do
local no=o.can and o.can(a)local label=val(o[1],a)b[#b+1]={'b',label,function()if e.out or q[1]~=e or(o.can and o.can(a))then return end
local out=o[2]and o[2](a)if S.st.hero.dead then S.forget();U.home('dead');return end
if out==false then return end
if S.Self then S.Self.deed(o.mark)end
if type(out)=='string'and out~=''then e.out,e.ol=out,S.ru and 1 or 0 else done()end
end,nil,no}end
return b
end
end
do
local S=Sim
local L,U,Hero,Town,W,K=S.L,S.U,S.Hero,S.Town,S.W,S.K
local scr=U.screens
local max,min,clamp=math.max,math.min,S.clamp
local Story={}S.Story=Story
local RATE=40
Story.RATE=RATE
local function T(v)return v and L(v[1],v[2])or''end
local function hero()return S.st.hero end
local function effect(fx,cid)local parts,why=S.Self.apply(fx,{town=S.st.towns[cid or hero().town],unit=RATE,from='world',to='world',pay='story'})
if not parts then S.note(why);return false end
return true
end
local function invest(cid,id,cost,fame)return effect({civicWork=id,price=cost and cost*RATE,fame=fame,mark='generous'},cid)end
local OWN={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}
local p=setmetatable({},{__index=function(_,k)local h=hero()if k=='cash'then return h.cash//RATE
elseif k=='debt'then return(h.debt or 0)//RATE
elseif k=='stress'then return 100-h.mood
elseif k=='weeksExp'then return h.shifts//6
elseif k=='home'or k=='startCid'then return h.born or h.town
elseif k=='edu'then return h.edu+1
elseif k=='rations'then return h.stock//2
elseif OWN[k]then return h[k]end
end,__newindex=function(_,k,v)local h=hero()if k=='cash'then
effect({cash=v-h.cash//RATE})elseif k=='debt'then h.debt=v>0 and v*RATE or nil
elseif k=='stress'then effect({mood=100-v-h.mood})
elseif k=='energy'or k=='mood'then effect({[k]=v-h[k]})elseif k=='health'then effect({health=v-h.health})elseif k=='home'then h.born=v
elseif k=='edu'then h.edu=clamp(max(h.edu,v-1),0,3)elseif k=='rations'then effect({stock=v*2-h.stock})elseif k=='hasRec'then effect({rec=v})
elseif k=='tent'and v then effect({itemId=7})elseif k=='bagType'and v>0 then S.Things.pack(v)elseif k=='meds'then for _=1,v do effect({itemId=2})end
elseif k=='housing'then if v=='none'then Story.homeless(h)end
elseif k=='noKin'then h.noKin=v;if v then Story.alone(h)end
elseif OWN[k]then h[k]=v
else error('unknown story effect: '..k)end
end})function Story.alone(h)for i=#h.pp,1,-1 do if h.pp[i].kin then table.remove(h.pp,i)end end
if h.home and h.home.kin then h.home=nil end
end
function Story.homeless(h)if h.home and not h.home.own then h.home=nil end end
local function at(cid)return hero().town==cid end
local function pay(_,n)local h=hero()if h.cash<n*RATE then S.note(S.F(L(-256),S.money(n*RATE)));return false end
effect({cash=-n})return true
end
local function giveHome(cid,cond)
local h,t=hero(),S.st.towns[cid]local best
for i=1,#t.plots do
local k,q=Town.at(t,i)if k and k.cap>0 and k.cap<=8 and Town.isOpen(t,i)and Town.ownerOf(q)==0 then best=i;break end
end
if not best then best=Town.build(t,K.by.house,true,2)end
if not best then return end
local q=t.plots[best]
S.st.outside=S.st.outside+Town.numOf(q)t.plots[best]=Town.setCond((q&~(255<<8))|2<<16,cond)Town.touch(t)h.home={town=cid,plot=best,own=true}end
local function owned(cid)local h=hero()local home=h.home
if home and home.own and home.town==cid then return{cond=Town.condOf(S.st.towns[cid].plots[home.plot])}end
end
local function shifts(s)if s.id=='rebuild'then return s.localSh or 0 end
return math.max(0,hero().shifts-(s.wk or 0))end
local function worked(_,s,weeks)return shifts(s)>=weeks*6 end
function Story.shift(town)local s=S.st.story
if s and s.id=='rebuild'and s.ch==1 and not s.pend and s.home==town then s.localSh=(s.localSh or 0)+1 end
end
function Story.court()local s=S.st.story
if s and s.id=='exile'and s.ch==1 and not s.pend then
s.wk=hero().shifts
S.news({'0GZ','0GZ'},0)end
end
S.on('night',function()
local s=S.st.story
if s and s.ch==2 and not s.pend and(s.id=='rebuild'or s.id=='exile')and at(s.home or s.cid)and not S.st.way then
s.localDays=(s.localDays or 0)+1
end
end)local function calm(_,n)effect({mood=n})end
local function fame(cid,n)effect({fame=n},cid)end
local function familyDebt()return((hero().debt or 0)+RATE-1)//RATE end
local function disaster(cid)local t,home=S.st.towns[cid],hero().home
local homes=0
for i,p in ipairs(t.plots)do
if Town.isOpen(t,i)and Town.ownerOf(p)~=2 and not(home and home.plot==i)then
local k=Town.at(t,i)if k.cap>0 then homes=homes+1 end
if k.id=='clinic'or k.id=='hospital'or k.cap>0 and homes%2==0 then
Town.close(t,i,'disaster')t.plots[i]=Town.setCond(t.plots[i],0)end
end
end
t.projects={untilDay=S.st.day+5*336}Town.touch(t)end
local function nearTown(cid,nth,pred)local seen,row,k,found={[cid]=true},{cid},1,{}while row[k]do
local a=row[k];k=k+1
for _,r in ipairs(W.roadsOf(a))do
local b=r[1]==a and r[2]or r[1]if not seen[b]then
seen[b]=true;row[#row+1]=b
local t=S.st.towns[b]if not pred or pred(t)then found[#found+1]=b end
end
end
end
return found[min(nth,#found)]or row[min(nth+1,#row)]or cid
end
local function befriend(ru,en,role,cid,trust)
local h=hero()local fem=ru:find('Анна')or ru:find('Вера')or ru:find('сестра')or ru:find('Марта')or ru:find('тётя')or false
local q={name={ru,en},role=role,f=fem and true or false,n=1,s=1,age=30+S.hash(#ru,cid)%30,town=cid,rel=trust,met=S.st.day,lent=0,home=0,work=0}
return S.People.add(q,true)end
local function kinRoom(cid,q)local h,t=hero(),S.st.towns[cid]h.noKin=nil;h.born=cid
q.f,q.kin=true,3
for i=1,#t.plots do
local k=Town.at(t,i)if k and k.cap>0 and Town.isOpen(t,i)then q.home=i;h.home={town=cid,plot=i,kin=true};break end
end
end
local function say(tag,ru,en)S.news({ru,en},0)end
local function renting()local h=hero()return h.home and h.home.rent and h.home.town==h.town
end
local function train(n)effect({skill=(n+1)//2})end
local function ranked()local o={};for id,t in ipairs(S.st.towns)do o[#o+1]={id,Town.pop(t)}end;table.sort(o,function(a,b)return a[2]<b[2]end);return o end
local function village()local o=ranked()for _,a in ipairs(o)do
local t=S.st.towns[a[1]]if a[2]>0 and not Town.has(t,'heal1')and#Hero.vacancies(t)==0 then return t.id end
end
return o[1][1]end
local function richTown()return 1 end
local function poorTown()local o=ranked();return o[#o//3+S.rnd(max(1,#o//5))][1]end
local function millTown()local best=1
for _,t in ipairs(S.st.towns)do if Town.scan(t).prod>Town.scan(S.st.towns[best]).prod then best=t.id end end
return best
end
local ORIGINS={{id='plain',story='letter',t={'0Ga','0Ga'},d={'0Gb','0Gb'}},
{id='village',story='road',native=true,pick=village,t={'0Gc','0Gc'},d={'0Gd','0Gd'},go=function(p)p.cash,p.rations,p.edu=6,4,1
train(14)end},{id='ruins',story='rebuild',native=true,pick=poorTown,t={'0Ge','0Ge'},
d={'0Gf','0Gf'},go=function(p,cid)p.cash,p.rations,p.noKin=16,3,true
giveHome(cid,2)disaster(cid)train(8)end},{id='lame',story='own_way',pick=richTown,t={'0Gg','0Gg'},
d={'0Gh','0Gh'},go=function(p)p.cash=110;effect({body={'legs',1},itemId=15});p.stats[6]=min(10,p.stats[6]+1)end},{id='face',story='own_way',pick=richTown,t={'0Gi','0Gi'},
d={'0Gj','0Gj'},go=function(p)p.cash=95;p.traits.scar=true;p.stats[2]=min(10,p.stats[2]+1)end},{id='lungs',story='own_way',pick=millTown,t={'0Gk','0Gk'},
d={'0Gl','0Gl'},go=function(p)p.cash=58;effect({body={'lungs',1}});p.meds=2;p.health=78 end},{id='deaf',story='own_way',native=true,t={'0Gm','0Gm'},d={'0Gn','0Gn'},
go=function(p,cid)p.cash=40;effect({body={'ears',2}});train(26)befriend('Мастер Аким','Master Akim',L(-1074),cid,48)end},{id='debt',story='debt',native=true,t={'0Gp','0Gp'},d={'0Gq','0Gq'},
go=function(p,cid)p.cash=24
p.debt=180
end},{id='prison',story='second',t={'0Gr','0Gr'},d={'0Gs','0Gs'},go=function(p,cid)p.cash,p.traits.record,p.noKin,p.housing=11,true,true,'none'
p.stats[1]=min(10,p.stats[1]+1);p.tent=true;p.rations=3
befriend('Гриша Сиплый','Hoarse Gregory',L(-1079),cid,40)end},{id='heir',story='house',t={'0Gu','0Gu'},d={'0Gv','0Gv'},
go=function(p,cid)p.cash,p.noKin=20,true
giveHome(cid,1)end},{id='refugee',story='stranger',foreign=true,t={'0Gw','0Gw'},d={'0Gx','0Gx'},go=function(p)p.cash,p.traits.foreign,p.noKin,p.housing=9,true,true,'none'
p.tent,p.rations=true,4;p.stats[2]=min(10,p.stats[2]+1)end},{id='orphan',story='sibling',t={'0Gy','0Gy'},d={'0Gz','0Gz'},go=function(p)p.cash,p.noKin,p.housing=19,true,'none'end},
{id='soldier',story='comrade',t={'0G+','0G+'},d={'0G-','0G-'},go=function(p,cid)p.cash,p.bagType,p.rations,p.stress,p.health=22,3,5,38,80
p.stats[1],p.stats[2]=min(10,p.stats[1]+1),min(10,p.stats[2]+1);p.tent=true;p.traits.shell=true
end},{id='sailor',story='shore',t={'0H0','0H0'},d={'0H1','0H1'},
go=function(p,cid)p.cash,p.noKin,p.housing,p.bagType=46,true,'none',2
train(16);train(8)befriend('Боцман Рябой','Pockmarked Boatswain',L(-1090),cid,42)end},{id='outcast',story='will',native=true,pick=richTown,t={'0H3','0H3'},
d={'0H4','0H4'},go=function(p)p.cash,p.noKin,p.outcast,p.edu=14,true,true,max(3,p.edu or 1);p.housing='none';p.stats[5]=min(10,p.stats[5]+1);effect({itemId=4})end},{id='artist',story='canvas',t={'0H5','0H5'},
d={'0H6','0H6'},go=function(p)p.cash,p.rations=12,1;p.stats[6]=min(10,p.stats[6]+2);p.mood=60;train(18)end},{id='exile',story='exile',foreign=true,t={'0H7','0H7'},
d={'0H8','0H8'},go=function(p)p.cash,p.traits.foreign,p.traits.record,p.noKin,p.housing=30,true,true,true,'none'p.edu=max(3,p.edu or 1);train(20);p.rations=3
end},
{id='farmer',story='land',native=true,pick=village,t={'0H9','0H9'},d={'0HA','0HA'},go=function(p,cid)p.cash,p.rations,p.noKin=18,6,true
train(24)giveHome(cid,5)
p.debt=140
end},}Story.ORIGINS=ORIGINS
local TRAITS={lame={{'0HB','0HB'},{'0HC','0HC'}},
scar={{'0HD','0HD'},{'0HE','0HE'}},lungs={{'0Gk','0Gk'},{'0HF','0HF'}},
deaf={{'0Gm','0Gm'},{'0HG','0HG'}},shell={{'0HH','0HH'},{'0HI','0HI'}},
record={{'0HJ','0HJ'},{'0HK','0HK'}},foreign={{'0HL','0HL'},{'0HM','0HM'}},
}Story.TRAITS=TRAITS
local NEXT={{{'0GY','0GY'}}}local STORIES={letter={t={'0HN','0HN'},{x={'0HO',
'0HO'},o={{{'0HP','0HP'}}},aim={'0HQ','0HQ'},
start=function(s,cid)s.cid=nearTown(cid,2)end,done=function(p,s)return at(s.cid)end},{x={'0HR','0HR'},
o={{mark='greedy',{'0HS','0HS'},function(p)p.cash=p.cash+30 end},{mark='generous',{'0HT','0HT'},function(p,s)befriend('Савва','Savva',L(-1118),s.cid,62);p.hasRec=true;calm(p,10);s.n=1 end},
{{'0HV','0HV'},function(p,s)befriend('Савва','Savva',L(-1118),s.cid,45);train(10);train(6);s.n=2 end}},aim={'0HW','0HW'},days=56,done=function(p,s)return S.st.day-s.day>=56 end},
{x={'0HX','0HX'},
o={{{'0HY','0HY'},function(p,s)p.cash=p.cash+(s.n==1 and 70 or s.n==2 and 45 or 12);calm(p,15)end}}}},road={t={'0HZ','0HZ'},{x={'0Ha',
'0Ha'},o=NEXT,aim={'0Hb','0Hb'},
start=function(s,cid)s.home=cid;s.cid=nearTown(cid,1,function(t)return Town.pop(t)>=400 end)end,done=function(p)return p.cash>=25 end},{x={'0Hc',
'0Hc'},o={{{'0Hd','0Hd'},function(p,s)if not invest(s.home,'well',20,20)then return false end
p.energy=max(5,p.energy-20);s.n=1;calm(p,10)say(L(-1128),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0Hf','0Hf'}}},aim={'0Hg','0Hg'},done=function(p,s)return at(s.cid)end},
{x={'0Hh','0Hh'},
o=NEXT,aim={'0Hi','0Hi'},weeks=4,done=function(p,s)return renting()and worked(p,s,4)end},{x={'0Hj',
'0Hj'},o={{{'0Hk','0Hk'},function(p,s)befriend('Земляк Тихон','Tikhon from home',L(-1135),s.cid,58);calm(p,12)end},
{{'0Hm','0Hm'},function(p,s)if not pay(p,15)then return false end;fame(s.home,15);calm(p,18)end}}}},rebuild={t={'0Hn','0Hn'},{x={'0Ho',
'0Ho'},o={{mark='kind',{'0Hp','0Hp'},function(p,s)p.energy=max(5,p.energy-25);fame(s.home,8)end}},
start=function(s,cid)s.home=cid;s.cid=cid end,aim={'0Hq','0Hq'},weeks=3,done=function(p,s)local h=owned(s.home);return at(s.home)and worked(p,s,3)or(h and h.cond>=4)end},
{x={'0Hr','0Hr'},
o={{{'0Hs','0Hs'},function(p,s)if not invest(s.home,'water',15,15)then return false end end},{{'0Ht','0Ht'},function(p,s)if not invest(s.home,'clinic',15,15)then return false end end},
{{'0Hu','0Hu'},function(p,s)if not invest(s.home,'patrol',5,12)then return false end;p.stress=clamp(p.stress+8,0,100)end}},aim={'0Hv','0Hv'},days=168,here=true,done=function(p,s)return(s.localDays or 0)>=168 and at(s.home)end},
{x={'0Hw','0Hw'},
o={{{'0Hx','0Hx'},function(p,s)fame(s.home,35);p.hasRec=true end},{{'0Hy','0Hy'},function(p)calm(p,20)end}}}},own_way={t={'0Hz','0Hz'},
{x={'0H+','0H+'},
o={{{'0H-','0H-'}}},aim={'0HQ','0HQ'},start=function(s,cid)s.cid=nearTown(cid,1,function(t)return Town.count(t,'workshop')>0 end)end,done=function(p,s)return at(s.cid)end},{x={'0I0',
'0I0'},o={{{'0I1','0I1'},function(p)train(14);train(10)end},
{{'0I2','0I2'},function(p)if not pay(p,10)then return false end
local BP,h=S.BodyParts,hero()local id=BP.get(h,'legs')>=1 and 15 or BP.get(h,'ears')>=1 and 16 or BP.get(h,'lungs')>=1 and 17 or 4
effect({itemId=id})S.news({'0I3','0I3'},0,S.Things.name(id))
end},{{'0I4','0I4'},function(p,s)befriend('Вера из артели','Vera of the workshop',L(-1157),s.cid,64);p.hasRec=true;calm(p,10)end}},aim={'0I6','0I6'},weeks=12,done=function(p,s)return worked(p,s,12)end},
{x={'0I7','0I7'},
o={{{'0I8','0I8'},function(p)local c=hero().town;befriend('Ученик Мишка','Misha the pupil',L(-1161),c,60);fame(c,12);calm(p,20)end},{{'0IA','0IA'},function(p)calm(p,10)end}}}},
debt={t={'0IB','0IB'},{x={'0IC','0IC'},
o=NEXT,aim={'0ID','0ID'},start=function(s,cid)s.cid=cid end,done=function()return familyDebt()<=90 end},{x={'0IE',
'0IE'},o={{mark='crook',{'0IF','0IF'},function(p,s)
p.debt=0
if S.rnd(100)<=40 then effect({case={'carry',70,14,3}},s.cid);S.note(L(-1168))else S.note(L(-1169))end
end},{{'0II','0II'},function(p)calm(p,5);p.hasRec=true end}},aim={'0IJ','0IJ'},done=function()return familyDebt()<=0 end},{x={'0IK',
'0IK'},o={{{'0IL','0IL'},function(p,s)calm(p,30);befriend('Лазарь','Lazar',L(-1174),s.cid,60)end}}}},
comrade={t={'0IN','0IN'},{x={'0IO','0IO'},
o={{{'0IP','0IP'}},{{'0IQ','0IQ'},function(p,s)s.n=1;p.stress=clamp(p.stress+8,0,100)end}},start=function(s,cid)s.cid=nearTown(cid,2)end,aim={'0HQ','0HQ'},done=function(p,s)return at(s.cid)end},
{x={'0IR','0IR'},
o={{mark='honest',{'0IS','0IS'},function(p,s)befriend('Марфа, вдова Андрея','Martha, Andrew\'s widow',L(-1181),s.cid,58);calm(p,12);s.n=2 end},{{'0IU','0IU'},function(p,s)befriend('Марфа, вдова Андрея','Martha, Andrew\'s widow',L(-1181),s.cid,48);p.stress=clamp(p.stress+6,0,100)end},
{{'0IV','0IV'},function(p,s)if not pay(p,15)then return false end;befriend('Марфа, вдова Андрея','Martha, Andrew\'s widow',L(-1181),s.cid,52);calm(p,6)end}},aim={'0IW','0IW'},weeks=8,done=function(p,s)return worked(p,s,8)end},
{x={'0IX','0IX'},
o={{{'0IY','0IY'},function(p)p.traits.shell=nil;calm(p,25)end},{{'0IZ','0IZ'},function(p)if not pay(p,8)then return false end;p.traits.shell=nil;calm(p,22);p.hasRec=true end}}}},
shore={t={'0Ia','0Ia'},{x={'0Ib','0Ib'},
o=NEXT,start=function(s,cid)s.cid=nearTown(cid,2)end,aim={'0Ic','0Ic'},weeks=4,done=function(p,s)return renting()and worked(p,s,4)end},{x={'0Id',
'0Id'},o={{{'0Ie','0Ie'}},{{'0If','0If'},function(p)p.stress=clamp(p.stress+5,0,100)end}},aim={'0HQ','0HQ'},done=function(p,s)return at(s.cid)end},
{x={'0Ig','0Ig'},
o={{{'0Ih','0Ih'},function(p)p.cash=p.cash+65;calm(p,10)end},{{'0Ii','0Ii'},function(p,s)befriend('Боцман Рябой','Pockmarked Boatswain',L(-1197),s.cid,72);fame(s.cid,25);p.cash=p.cash+20;calm(p,20)end}}}},
will={t={'0Ik','0Ik'},{x={'0Il',
'0Il'},o=NEXT,start=function(s,cid)s.cid=cid end,aim={'0Im','0Im'},weeks=10,done=function(p,s)return worked(p,s,10)end},
{x={'0In','0In'},
o={{{'0Io','0Io'},function(p,s)s.n=1;calm(p,6)end},{{'08I','08I'},function(p,s)s.n=2 end},{{'0Ip','0Ip'},function(p,s)s.n=3;p.stress=clamp(p.stress+10,0,100)end}},aim={'0Iq','0Iq'},days=56,done=function(p,s)return S.st.day-s.day>=56 end},
{x={'0Ir','0Ir'},
o={{{'0Is','0Is'},function(p)p.cash=p.cash+150;calm(p,10)end},{{'0It','0It'},function(p,s)if not invest(s.cid,'gift',nil,35)then return false end;p.hasRec=true;calm(p,22)end}}}},
canvas={t={'0Iu','0Iu'},{x={'0Iv','0Iv'},
o={{{'0Iw','0Iw'}}},start=function(s,cid)s.cid=nearTown(cid,2,function(t)return Town.pop(t)>=400 end)end,aim={'0HQ','0HQ'},done=function(p,s)return at(s.cid)end},{x={'0Ix',
'0Ix'},o={{{'0Iy','0Iy'},function(p,s)p.cash=p.cash+28;p.energy=max(5,p.energy-20);fame(s.cid,8);s.n=1 end},
{{'0Iz','0Iz'},function(p,s)train(15);p.hasRec=true;s.n=2;calm(p,8)end},{{'0I+','0I+'},function(p,s)if not pay(p,30)then return false end;s.n=3;calm(p,18)end}},aim={'0I-','0I-'},days=168,done=function(p,s)return S.st.day-s.day>=168 end},
{x={'0J0','0J0'},
o={{{'0J1','0J1'},function(p)p.cash=p.cash+120;fame(hero().town,20);calm(p,10)end},{{'0J2','0J2'},function(p)fame(hero().town,35);calm(p,28)end}}}},exile={t={'0J3','0J3'},
{x={'0J4','0J4'},
o={{{'0J5','0J5'}},{{'0J6','0J6'},function(p)calm(p,6)end}},start=function(s,cid)s.cid=cid end,aim={'0J7','0J7'},weeks=12,done=function(p,s)return worked(p,s,12)and not(S.st.law and S.st.law.cs[1])end},
{x={'0J8','0J8'},
o={{mark='honest',{'0J9','0J9'},function(p,s)s.n=1;fame(s.cid,25);p.traits.record=nil;train(8)end},{{'0JA','0JA'},function(p,s)s.n=2;p.traits.record=nil;p.cash=p.cash+25;p.mood=max(0,p.mood-25)end},
{{'0JB','0JB'},function(p,s)s.n=3;p.stress=clamp(p.stress+8,0,100)end}},aim={'0JC','0JC'},days=168,here=true,done=function(p,s)return(s.localDays or 0)>=168 and at(s.cid)end},{x={'0JD',
'0JD'},o={{{'0JE','0JE'},function(p,s)p.traits.foreign,p.traits.record=nil,nil;p.home=s.cid;befriend('Пристав Ганс','Officer Hans',L(-1231),s.cid,60);calm(p,22)end},
{{'0JG','0JG'},function(p)p.traits.record=nil;p.cash=p.cash+40;calm(p,10)end}}}},land={t={'0JH','0JH'},{x={'0JI',
'0JI'},o=NEXT,start=function(s,cid)s.home=cid;s.cid=nearTown(cid,1,function(t)return Town.pop(t)>=400 end)end,
aim={'0JJ','0JJ'},done=function()return familyDebt()<=70 end},{x={'0JK',
'0JK'},o={{{'0JL','0JL'},function(p,s)p.cash=p.cash+60;s.n=1;fame(s.home,-8)end},
{{'0JM','0JM'},function(p,s)s.n=2;p.energy=max(5,p.energy-15);fame(s.home,20);p.cash=p.cash+25 end},{mark='greedy',{'0JN','0JN'},function(p,s)s.n=3;calm(p,6)end}},aim={'0IJ','0IJ'},done=function()return familyDebt()<=0 end},
{x={'0JO','0JO'},
o={{{'0JP','0JP'},function(p,s)befriend('Сашка с межи','Sasha from next door',L(-1161),s.home,60);train(10);calm(p,22)end},{{'0JQ','0JQ'},function(p,s)if not invest(s.home,'coop',nil,30)then return false end;p.hasRec=true end}}}},
legacy={t={'0JR','0JR'},{x={'0JS','0JS'},
o={{{'0JT','0JT'},function(p)calm(p,8)end},{{'0JU','0JU'},function(p,s)s.n=1 end}},start=function(s,cid)s.cid=cid end,aim={'0JV','0JV'},weeks=10,done=function(p,s)return worked(p,s,10)end},
{x={'0JW','0JW'},
o={{{'0JX','0JX'},function(p)p.cash=p.cash+22 end},{{'0JY','0JY'},function(p)calm(p,16);p.hasRec=true end}},aim={'0JZ','0JZ'},days=168,done=function(p,s)return S.st.day-s.day>=168 end},
{x={'0Ja','0Ja'},
o={{{'0Jb','0Jb'},function(p,s)fame(s.cid,12);calm(p,25)end},{{'0Jc','0Jc'},function(p)calm(p,14);train(6)end},{{'0Jd','0Jd'},function(p)calm(p,18)end}}}},second={t={'0Je','0Je'},
{x={'0Jf','0Jf'},
o={{{'0Jg','0Jg'}}},start=function(s,cid)s.cid=cid end,aim={'0Jh','0Jh'},weeks=4,done=function(p,s)return worked(p,s,4)end},{x={'0Ji',
'0Ji'},o={{mark='crook',{'0Jj','0Jj'},function(p,s)p.cash=p.cash+30;s.n=1
if S.rnd(100)<=40 then effect({case={'keep',60,21,3}},s.cid);S.note(L(-1262))end
end},{mark='greedy',{'0JN','0JN'},function(p)p.stress=clamp(p.stress+10,0,100)end},{mark='kind',{'0Jl','0Jl'},function(p,s)local c=befriend('Гриша Сиплый','Hoarse Gregory',L(-1264),s.cid,70);c.role=L(-1264);p.energy=max(5,p.energy-15);s.n=2 end}},
aim={'0Jn','0Jn'},done=function(p)return(p.weeksExp or 0)>=26 end},{x={'0Jo',
'0Jo'},o={{{'0Jp','0Jp'},function(p,s)p.traits.record=nil;calm(p,s.n==2 and 30 or 20);p.hasRec=true end}}}},
house={t={'0Jq','0Jq'},{x={'0Jr','0Jr'},
o=NEXT,start=function(s,cid)s.home=cid;s.cid=cid end,aim={'0Js','0Js'},done=function(p,s)local h=owned(s.home);return not h or h.cond>=4 end},{x={'0Jt',
'0Jt'},o={{{'0Ju','0Ju'},function(p)p.cash=p.cash+35 end},
{{'0Jv','0Jv'},function(p,s)s.n=1;calm(p,8)end}},aim={'0Jw','0Jw'},done=function(p,s)local h=owned(s.home);return not h or h.cond>=8 end},{x={'0Jx',
'0Jx'},o={{{'0Jy','0Jy'},function(p,s)calm(p,25);if s.n==1 then befriend('Господин Н.','Mr N.',L(-1277),s.home,75);p.cash=p.cash+60 else befriend('Господин Н.','Mr N.',L(-1277),s.home,45)end end}}}},
stranger={t={'0J+','0J+'},{x={'0J-','0J-'},
o=NEXT,start=function(s,cid)s.cid=cid end,aim={'0K0','0K0'},done=function(p)return renting()and hero().job~=nil end},{x={'0K1',
'0K1'},o={{{'0K2','0K2'},function(p,s)if not pay(p,10)then return false end;befriend('Мария с рынка','Maria from the market',L(-1283),s.cid,66);calm(p,12)end},
{{'0K4','0K4'},function(p,s)befriend('Мария с рынка','Maria from the market',L(-1283),s.cid,35)end},{{'0K5','0K5'},function(p)p.mood=max(0,p.mood-10)end}},aim={'0K6','0K6'},done=function(p)return(p.weeksExp or 0)>=26 end},
{x={'0K7','0K7'},
o={{{'0K8','0K8'},function(p)p.traits.foreign=nil;calm(p,25)end}}}},sibling={t={'0K9','0K9'},{x={'0KA',
'0KA'},o=NEXT,start=function(s,cid)s.cid=nearTown(cid,2);s.cid2=nearTown(s.cid,3)end,aim={'0KB','0KB'},done=function(p,s)return at(s.cid)end},
{x={'0KC','0KC'},o={{{'0KD','0KD'},function(p,s)if not pay(p,10)then return false end;s.cid=s.cid2 end},
{{'0KE','0KE'},function(p,s)p.energy=max(5,p.energy-35);train(4);s.cid=s.cid2 end},{{'0KF','0KF'},function(p,s)s.cid=s.cid2
if(p.stats[5]or 5)<6 then p.stress=clamp(p.stress+12,0,100);S.note(L(-1296))end
end}},aim={'0KH','0KH'},done=function(p,s)return at(s.cid)end},{x={'0KI',
'0KI'},o={{{'0KJ','0KJ'},function(p,s)local sister=befriend('Сестра Нина','Sister Nina',L(-1300),s.cid,90);calm(p,35)
kinRoom(s.cid,sister)S.note(L(-1301))end},{{'0KM','0KM'},function(p,s)befriend('Сестра Нина','Sister Nina',L(-1300),s.cid,85);calm(p,25);p.cash=p.cash+25 end}}}},
}Story.STORIES=STORIES
local function sums(s)return(s:gsub('%$(%d+)',function(n)return S.money(tonumber(n)*RATE)end))end
Story.sums=sums
local function fill(v)local s=S.st.story or{}local t=S.st.towns[s.cid or 0]local out=T(v):gsub('{c}',t and Town.name(t)or'?'):gsub('{n}',tostring(s.n or''))
out=out:gsub('<([^<>|]*)|([^<>|]*)>',hero().sex==2 and'%2'or'%1')return sums(out)end
function Story.def()local s=S.st.story;return s and STORIES[s.id]end
function Story.chapter()local d=Story.def();return d and d[S.st.story.ch]end
function Story.originTitle()local o=ORIGINS[S.st.hero.origin or 0];return o and T(o.t)end
function Story.start(id,cid)if not STORIES[id]then S.st.story=nil;return end
local s={id=id,ch=1,day=S.st.day,wk=0,pend=true}S.st.story=s
if STORIES[id][1].start then STORIES[id][1].start(s,cid)end
end
function Story.check()local s,h=S.st and S.st.story,S.st and S.st.hero
if not s or not h or h.dead or s.ended or s.off or s.pend then return false end
local c=Story.chapter()if not c or not c.done or not c.done(p,s)then return false end
s.ch=s.ch+1;s.pend=true
return true
end
function Story.tick()local s=S.st and S.st.story
if not s or not S.st.hero or S.st.hero.dead then return end
Story.check()local top=U.stack[#U.stack]if s.pend and not s.off and top and not U.bare[top[1]]and top[1]~='story'then U.go('story')end
end
function Story.choose(k)local s,c=S.st.story,Story.chapter()if not s or not s.pend or not c then return end
local o=c.o[k]if not o then return false end
if o[2]and o[2](p,s)==false then return false end
S.Self.touch()s.pend=false
s.day,s.wk,s.localSh,s.localDays=S.st.day,hero().shifts,0,0
if o.mark then S.Self.deed(o.mark)end
S.news({'{1}: {2}.','{1}: {2}.'},0,Story.def().t,o[1])if not c.done then
s.ended=true
S.news({'0KN','0KN'},0,Story.def().t)end
return true
end
function Story.aimText()local s,c=S.st.story,Story.chapter()if not s or not c then return nil end
if s.ended then return L(-1304)end
if s.pend then return L(-1305)end
local a=c.aim and fill(c.aim)or''if c.weeks then a=a..' · '..shifts(s)..'/'..c.weeks*6 ..L(-1306)end
if c.days then a=a..' · '..(c.here and(s.localDays or 0)or S.st.day-s.day)..'/'..c.days..L(-1307)end
return a
end
function Story.traitLines(h)local out={}for _,k in ipairs({'scar','shell','record','foreign'})do
if h.traits and h.traits[k]and TRAITS[k]then out[#out+1]={T(TRAITS[k][1]),T(TRAITS[k][2])}end
end
local BP=S.BodyParts
if BP and h.body then
for _,l in ipairs(BP.lines(h))do if l[3]then out[#out+1]={l[1],l[2]}end end
local shut=BP.closed(h)if shut~=''then out[#out+1]={L(-1308),shut}end
end
local Self=S.Self
if Self and S.st.hero==h then
local t=S.Hero.town()local parts={}for _,p in ipairs(Self.regardParts(t))do parts[#parts+1]=p[2]..(p[1]>0 and' +'or' ')..p[1]end
out[#out+1]={S.F(L(-1309),Self.meetWord(Self.regard(t))),#parts>0 and L(-1310)..table.concat(parts,', ')..'.'or L(-1311)}local sum,n=0,{}
for _,a in ipairs(Self.assets(h))do sum=sum+a[2];n[a[1]]=(n[a[1]]or 0)+1 end
local what,i={},0
for word in L(-1312):gmatch('[^|]+')do
i=i+1
local c=n[({'home','house','plot','biz','car','paper'})[i]]
if c then what[#what+1]=c>1 and word..' '..c or word end
end
out[#out+1]={S.F(L(-1313),S.money(sum)),(#what>0 and S.cap(table.concat(what,', '))..'. 'or'')..L(-1314)}
local say={}local tg=Self.tags(h)local w,i=L(-1315),0
for word in w:gmatch('[^|]+')do
i=i+1
if tg[({'honest','crook','kind','cruel','brave','coward','generous','greedy'})[i]]then say[#say+1]=word end
end
if#say>0 then out[#out+1]={L(-1316),S.cap(table.concat(say,', '))..'.'}end
end
return out
end
function Story.pickTown(i)local o=ORIGINS[i]or ORIGINS[1]if o.pick then return o.pick()end
return 1+S.rnd(#S.st.towns-1)end
function Story.begin(i,who)local o=ORIGINS[i]or ORIGINS[1]local cid=Story.pickTown(i)local h=Hero.new(cid,who)h.origin,h.born=i,cid
if o.foreign then
h.born=nearTown(cid,99)local here=W.natOf(S.st.towns[cid])for id,t in ipairs(S.st.towns)do if W.natOf(t)~=here then h.born=id;break end end
end
if o.go then
if h.cash%RATE>0 then S.pay('hero','world',h.cash%RATE,'story')end
o.go(p,cid)end
S.Self.touch()Story.start(o.story,cid)S.news({'0Kb','0Kb'},0,o.t,Town.pair(S.st.towns[cid]))return h
end
function Story.repay()
local h=hero()local sum=min(h.debt or 0,h.cash,10*RATE)if sum<=0 then return S.note(L(-1318))end
S.pay('hero','world',sum,'debt')h.debt=h.debt-sum
if h.debt<=0 then h.debt=nil;S.news({'0Kd','0Kd'},0)end
end
local C=S.Create
U.bare.origin,U.plain.origin=true,true
scr.origin=function()return{{'img',10,function(g)U.bold(16,12,L(-976),24);g:line(0,50,480,50);g:line(0,51,480,51)U.text(16,62,L(-1320),18)
local per=7
local pages=(#ORIGINS+per-1)//per
C.opage=clamp(C.opage or 1,1,pages)local a=(C.opage-1)*per+1
for k=a,min(#ORIGINS,a+per-1)do
local o=ORIGINS[k]local y=92+(k-a)*80
local on=C.origin==k
U.round(8,y,464,74);U.hit(8,y,464,74,function()C.origin=k end)
if on then g:rect(11,y+3,458,68);g:rect(12,y+4,456,66);U.fill(18,y+14,10,10)end
U.bold(on and 36 or 20,y+8,T(o.t),21)U.text(20,y+42,sums(T(o.d)),17)end
U.round(8,662,150,46);U.chevron(30,685,true);U.mid(28,130,674,L(-779),20)U.hit(8,662,150,48,function()C.opage=(C.opage-2)%pages+1 end)
U.mid(0,480,674,C.opage..' / '..pages,20)U.round(322,662,150,46);U.foot(322,662,150,46);U.chevron(450,685);U.mid(322,130,674,L(-780),20)U.hit(322,662,150,48,function()C.opage=C.opage%pages+1 end)U.btn(8,722,146,63,L(-771),function()U.back()end)
U.btn(164,722,306,63,L(-1321),function()S.begin(C.year,nil,C.p,C.origin,C.code,C.nations)end,true)end}}end
scr.story=function()local s,c=S.st.story,Story.chapter()if not s or not s.pend or not c then return{{'h',L(-1322)},{'t',Story.aimText()or''}}end
local d=Story.def()local b={{'h',T(d.t)},{'s',L(-1323)..s.ch..L(-1324)..#d},{'gap',6},{'t',fill(c.x)},{'gap',10}}if s.id=='rebuild'and s.ch==2 then
local d=S.Civic.scales(S.st.towns[s.home])b[#b+1]={'s',S.F(L(-1325),d.clean,d.care,d.safe)}
end
for k,o in ipairs(c.o)do
local hint
if s.id=='rebuild'and s.ch==2 then
local left=hero().cash-(k==3 and 5 or 15)*RATE
hint=left>=0 and L(-1326)..' '..S.money(left)or L(-1327)..' '..S.money(-left)local t=S.st.towns[s.home]local key=({'clean','care','safe'})[k]
local now,nextValue=S.Civic.scales(t)[key],S.Civic.scales(t,({'water','clinic','patrol'})[k])[key]hint=now..' → '..nextValue..' · '..hint
end
b[#b+1]={'b',sums(T(o[1])),function()if Story.choose(k)then
S.save();U.back()if s.id=='rebuild'and s.ch==2 then U.go('local_history',s.home)end
end
end,hint}end
b[#b+1]={'gap',10}if s.ch==1 and not(c.done and#c.o>1)then
b[#b+1]={'b',L(-1328),function()s.off=true;s.pend=false;U.back()end}elseif c.done then
b[#b+1]={'b',L(-1329),function()s.off=true;U.back()end}
end
return b
end
scr.fate=function()local h=hero()local s,c=S.st.story,Story.chapter()local b={{'h',L(-1330)},{'s',Story.originTitle()or''}}if s and c then
b[#b+1]={'gap',6}b[#b+1]={'t',T(Story.def().t)}b[#b+1]={'s',fill(c.x)}
if not s.pend then b[#b+1]={'note',L(-1331)..Story.aimText()}end
if s.off then
b[#b+1]={'b',L(-1332),function()s.off=false;if s.ch==1 and not s.pend and not s.wk then s.pend=true end;Story.tick()end}elseif not s.ended then
if s.pend then b[#b+1]={'b',L(-1333),U.link('story')}end
if s.cid and s.cid~=h.town and c.aim and T(c.aim):find('{c}',1,true)then
b[#b+1]={'b',L(-1334),function()local t=S.st.towns[s.cid]S.Map.center,S.Map.sel=t.cells[1],t.cells[1]
U.home('map')end}end
b[#b+1]={'b',L(-1335),function()s.off=true end}end
end
if h.debt then
b[#b+1]={'gap',6}b[#b+1]={'r',L(-1336),S.money(h.debt)}b[#b+1]={'b',S.F(L(-1337),S.money(min(h.debt,10*RATE))),Story.repay,nil,h.cash<=0 and L(-1338)or nil}
end
for _,tr in ipairs(Story.traitLines(h))do
b[#b+1]={'gap',6};b[#b+1]={'t',tr[1]};b[#b+1]={'s',sums(tr[2])}end
if h.things then
for id,n in pairs(h.things)do if n and id<=17 then b[#b+1]={'r',L(-1339),S.cap(S.Things.name(id))}end end
end
return b
end
end
do
local S=Sim
local L,K,Town,Hero,A,U,Iso,Scene=S.L,S.K,S.Town,S.Hero,S.A,S.U,S.Iso,S.Scene
local scr=U.screens
local fl,min,max,clamp=math.floor,math.min,math.max,S.clamp
local RATE=40
local H={}S.House=H
local function sums(s)return(s:gsub('%$(%d+)',function(n)return S.money(tonumber(n)*RATE)end))end
local ROOMS={{'b',{'0Ky','0Ky'},14,{'0Kz','0Kz'}},{'k',{'0K+','0K+'},20,{'0K-','0K-'}},
{'l',{'0L0','0L0'},18,{'0L1','0L1'}},{'o',{'00j','00j'},28,{'0L2','0L2'}},{'w',{'00T','00T'},48,{'0L3','0L3'}},
{'n',{'0L4','0L4'},30,{'0L5','0L5'}},{'g',{'0L6','0L6'},30,{'0L7','0L7'}},{'f',{'0L8','0L8'},36,{'0L9','0L9'}},
{'r',{'0LA','0LA'},26,{'0LB','0LB'}},{'d',{'0LC','0LC'},34,{'0LD','0LD'}},
{'s',{'0LE','0LE'},70,{'0LF','0LF'},true},{'p',{'0LG','0LG'},95,{'0LH','0LH'},true},
{'a',{'00e','00e'},36,{'0LI','0LI'},true,nil,true},{'c',{'0LJ','0LJ'},55,{'0LK','0LK'},true,1905,true},
}local ROOM={}for _,d in ipairs(ROOMS)do ROOM[d[1]]=d end
local UP={{'s',{'0LL','0LL'},24,{'0LM','0LM'},nil,{'0LN','0LN'}},{'o',{'0LO','0LO'},30,{'0LP','0LP'},nil,{'0LQ','0LQ'}},
{'f',{'0LR','0LR'},22,{'0LS','0LS'},nil,{'0LT','0LT'}},{'y',{'0LU','0LU'},18,{'0LV','0LV'},1925,{'0LW','0LW'}},
}local QUAL={{'0LX','0LX'},{'0LY','0LY'},{'0LZ','0LZ'}}local QCOST={0,60,210}local UPBY={}for _,u in ipairs(UP)do UPBY[u[1]]=u end
local MAX_ROOMS,MAX_ROW,MAX_FLOORS=12,5,5
local PLAN={hut={{'kb'},{'kb',up='g'},{'kbw'},{'b'},{'klb'}},house={{'kl','b'},{'kl','bb',up='s'},{'kl','b','e'},{'kb','kb'}},
rows={{'rrrr','rrrr'},{'ddddd'},{'rrrrr','rrrrr',up='s'},{'srrr','rrrr'}},tenement={{'rrrr','rrrr','rrrr'},{'rrr','rrr','rrr','rrr',up='w'},{'rrrr','rrrr','rrrr',up='g'},{'rrr','rrr','rrr','rrr'}},block={{'rrrrr','rrrrr','rrrrr',up='spw'},{'rrr','rrr','rrr','rrr','rrr',up='spw'},{'rrrr','rrrr','rrrr','rrrr',up='spw'}},
farm={{'WWF'}},fishery={{'FWN'}},sawmill={{'ppF'}},mine={{'BMF','f'}},workshop={{'pF','f'}},factory={{'MYYF','fNB'}},plant={{'MMYYF','MYYYB','ffNff'}},market={{'CCCCG'}},offices={{'fff','fff'}},shop={{'sF'}},store={{'sssN','sssF','ff'}},tavern={{'AAkF','rr'}},cafe={{'AAk'}},restaurant={{'AAAk','ff'}},
inn={{'AkN','rrr'}},bank={{'NNO','ff'}},bath={{'aaB'}},church={{'AAAT','U'}},club={{'AAVk'}},cinema={{'AAAV','fN'}},theatre={{'AAAV','fff'}},library={{'ooo','of'}},stadium={{'DPPPD'}},park={{'GLQSE'}},school={{'JJJk','JJf'}},college={{'JJJZ','AAf'}},university={{'AAAZ','ooof','ffff'}},
clinic={{'NH'}},hospital={{'NHIXB','HHHRZ','HHHHf'}},pharmacy={{'sF','Z'}},townhall={{'NAAf','ffff'}},post={{'NFF','f'}},police={{'NKKK','ff'}},fire={{'cccB','rrU'}},court={{'NAAf','ff'}},paper={{'ppf','ff'}},station={{'AANA','kf'}},depot={{'ccAN'}},port={{'FFFN','f'}},
}local XROOM=S.data(12891,0,26,{A=1,T=2,U=3,J=4,H=5,I=6,K=7,N=8,F=9,O=10,V=11,Z=12,B=13,W=14,M=15,Y=16,R=17,X=18,G=19,Q=20,S=21,E=22,L=23,C=24,D=25,P=26})local WALL=S.data(12917,4,4,nil)local function keyOf(t,i)return t.id*1000+i end
local function total(r)local n=0;for f=1,#r do n=n+#r[f]end;return n end
local function count(r,code)local n=0
for f=1,#r do local _,c=r[f]:gsub(code,'');n=n+c end
return n
end
local function lets(r)return count(r,'[rdsp]')end
local function has(rec,code)if code=='p'then return S.year()>=1912 end
if code=='w'then return S.year()>=1925 end
if code=='g'then local k=K.list[rec.k or 0];return k~=nil and k.garden==true end
return rec.up:find(code,1,true)~=nil
end
local function qOf(rec,f,c)return tonumber((rec.ql and rec.ql[f]or''):sub(c,c))or 1 end
local function fineness(rec)local n=0;for f=1,#rec.r do for c=1,#rec.r[f]do n=n+qOf(rec,f,c)-1 end end;return n end
local function priceOf(code)local d=ROOM[code];return d and d[3]*RATE or 0 end
local CELL,GROUND=14000,140
local CLASS={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local function fitting(code,k)if ROOM[code]then return priceOf(code)end
local x=code:find('%u')and XROOM:get(code)if x then return x[3]*100 end
return S.Biz and S.Biz.fitting(code,k)or 0
end
local function cells(rows,k,cls)
local v=0
cls=cls or k.open and 35 or CLASS[k.id]or 100
for f=1,#rows do
for c in rows[f]:gmatch('.')do v=v+CELL*(f==1 and GROUND or 100)//100*cls//100+fitting(c,k)end
end
return v
end
local function comforts(up)local v=0;for c in(up or''):gmatch('.')do v=v+(UPBY[c]and UPBY[c][3]or 0)*RATE end;return v end
local WORTH={}function K.worth(k)local v=WORTH[k.id]if not v then local list=PLAN[k.id];v=list and cells(list[1],k)+comforts(list[1].up)or false;WORTH[k.id]=v end
return v or nil
end
local LOC=setmetatable({},{__mode="k"})function Town.loc(t)local day=S.st and S.st.day or 0
local c=LOC[t]if not c or c[1]~=day then c={day,S.px(clamp(70+Town.pop(t)//60,70,170)*100)//100};LOC[t]=c end
return c[2]end
local function byLoc(v,t)local l=Town.loc(t);return v//100*l+v%100*l//100 end
H.byLoc=byLoc
function Town.cost(t,k)return byLoc(K.cost(k),t)end
local function famSize(t,i,cap)return min(cap,2+S.hash(S.st.seed,keyOf(t,i),77)%4)end
function H.drawn(k)return PLAN[k.id]~=nil end
local function plan(t,i)local k,p=Town.at(t,i)local list=PLAN[k.id]or PLAN.hut
local pl=list[((k.v or 1)-1)%#list+1]or list[1]local rec={k=p&63,r={},up='',inv=0,m=0,w=0,q=famSize(t,i,k.cap)}
for f=1,#pl do rec.r[f]=pl[f]end
local own=S.st.plans and S.st.plans[keyOf(t,i)]if own and own.k==rec.k then rec.r={};for f=1,#own.r do rec.r[f]=own.r[f]end end
local year=S.year()for c in(pl.up or''):gmatch('.')do if UPBY[c]and(not UPBY[c][5]or year>=UPBY[c][5])then rec.up=rec.up..c end end
return rec
end
local function get(t,i)local hs=S.st.houses
local rec=hs and hs[keyOf(t,i)]if rec and rec.k==t.plots[i]&63 then return rec end
end
local function view(t,i)return get(t,i)or plan(t,i)end
local function lives(t,i)local home=S.st.hero.home;return home~=nil and home.own==true and home.town==t.id and home.plot==i end
local function ensure(t,i)local rec=get(t,i)if not rec then
local k,p=Town.at(t,i)rec=plan(t,i)if S.st.plans then S.st.plans[keyOf(t,i)]=nil end
local more=k.cap==0 and S.Biz and S.Biz.cells(t,i)or''for c in more:gmatch('.')do
local top=rec.r[#rec.r]if#top<MAX_ROW and(#rec.r==1 or#top<#rec.r[#rec.r-1])then rec.r[#rec.r]=top..c
elseif#rec.r<MAX_FLOORS then rec.r[#rec.r+1]=c end
end
if k.cap<=8 and Town.numOf(p)>0 and not lives(t,i)then rec.m,rec.q=1,min(k.cap,Town.numOf(p))end
S.st.houses=S.st.houses or{}S.st.houses[keyOf(t,i)]=rec
end
rec.own=Town.ownerOf(t.plots[i])==2 or nil
return rec
end
H.ensure=ensure
local function setNum(t,i,n)local p=t.plots[i]local old=Town.numOf(p)if n==old then return end
S.st.outside=S.st.outside+old-n
t.plots[i]=p&~(255<<8)|n<<8
Town.touch(t)end
local function want(t,i,rec,live,k)if k.cap>8 then return nil end
if Town.condOf(t.plots[i])<3 then return 0 end
if rec.m==1 and not live then return min(k.cap,rec.q or 3)end
return min(k.cap-(live and 1 or 0),count(rec.r,'r')+4*count(rec.r,'d'))end
local function sync(t,i,rec,grow)if not Town.isOpen(t,i)then return end
local k,p=Town.at(t,i)local w=want(t,i,rec,lives(t,i),k)if not w then return end
local n=Town.numOf(p)if n>w or grow and n<w then setNum(t,i,w)end
end
local function income(t,i,live)local k,p=Town.at(t,i)if not k or k.cap==0 or Town.stageOf(p)~=0 then return 0 end
local cond=Town.condOf(p)if cond<3 then return 0 end
local rec=get(t,i)local full=(K.cost(k)+(rec and rec.inv or 0))//500
local sound=70+cond*3
local num=Town.numOf(p)if k.cap>8 then
local y=full*num//k.cap*sound//100
if live then local n=total((rec or plan(t,i)).r);y=y*(n-1)//n end
return y
end
rec=rec or plan(t,i)local w=want(t,i,rec,live,k)local y
if rec.m==1 and not live then
y=full*(has(rec,'f')and 102 or 85)//100
else
local furn=has(rec,'f')and 120 or 100
local pop=Town.pop(t)local sum=(count(rec.r,'r')*100+count(rec.r,'d')*150)*furn//100+count(rec.r,'s')*(pop<150 and 70 or pop<1500 and 110 or 140)+count(rec.r,'p')*(has(rec,'p')and 150 or 110)if sum==0 then return 0 end
y=full*sum//(total(rec.r)*100)
if y>full*5//4 then y=full*5//4 end
end
if w>0 then y=y*min(num,w)//w end
return y*sound//100
end
H.income=income
local function homeRec()local st=S.st
local home=st and st.hero and st.hero.home
if not(home and home.own)then return end
local t=st.towns[home.town]if not Town.isOpen(t,home.plot)then return end
local k=Town.at(t,home.plot)if not k or k.cap==0 then return end
return view(t,home.plot),t,home.plot
end
local NAMES={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}
local UPS={stove='s',garden='g',furn='f',power='p',pipes='w'}function H.has(name)local rec=homeRec()if not rec then return false end
if UPS[name]then return has(rec,UPS[name])end
return NAMES[name]~=nil and count(rec.r,NAMES[name])>0
end
local price0,fix0,yield0,rent0=Town.price,Town.fix,Town.yield,Town.rent
local function wallOf(t,i)local v=S.st.wall and S.st.wall[keyOf(t,i)]return v and v//8==t.plots[i]&63 and v%8 or nil
end
H.wallOf=wallOf
function H.walls()return WALL end
function H.setWall(t,i,w)S.st.wall=S.st.wall or{};S.st.wall[keyOf(t,i)]=(t.plots[i]&63)*8+w end
function Town.wear(t,i)local w=wallOf(t,i);return w and WALL:get(w)[3]or 100 end
function H.cost(t,k,rows,w)return byLoc(cells(rows,k,w and WALL:get(w)[2])+(k.cap>0 and comforts(((PLAN[k.id]or PLAN.hut)[1]).up)or 0),t)end
function H.plan(k)return(PLAN[k.id]or PLAN.hut)[1]end
local function worth(t,i)local k=Town.at(t,i)local rec=get(t,i)local w=wallOf(t,i)return byLoc(rec and cells(rec.r,k,w and WALL:get(w)[2])+comforts(rec.up)or K.cost(k),t)end
function Town.price(t,i)local k,p=Town.at(t,i)local v
if not k or Town.condOf(p)==0 then v=price0(t,i)
else
v=worth(t,i)//100*(30+Town.condOf(p)*7)if Town.stageOf(p)==2 then v=v//5*3 end
v=v+Town.land(t)end
local sp=Town.spot(t,i)return v//100*sp+v%100*sp//100
end
function Town.fix(t,i)return Town.at(t,i)and worth(t,i)//25 or 0 end
function Town.yield(t,i)local k,p=Town.at(t,i)
if not k then return 0 end
if k.id=='offices'then
if Town.stageOf(p)~=0 or Town.condOf(p)<3 then return 0 end
local pop=Town.pop(t)return Town.price(t,i)//500*(pop<600 and 80 or pop<3000 and 100 or 125)//100
end
if k.cap==0 then
local y=yield0(t,i)if y>0 then local rec,ht=homeRec();if rec and ht==t and count(rec.r,'f')>0 then y=y+y//20 end end
return y
end
if Town.ownerOf(p)~=2 then return yield0(t,i)end
return income(t,i,false)end
function Town.rent(t,k,i)local v=rent0(t,k,i)local rec=i and get(t,i)if rec and rec.inv>0 then v=v+v*#rec.up*3//100 end
return v
end
local function yardOf(k)return k.cap>0 and k.cap<=30 end
local function ready(t,i,sum)local h=S.st.hero
if h.town~=t.id then S.note(L(-933));return false end
if Town.ownerOf(t.plots[i])~=2 then S.note(L(-655));return false end
if Town.condOf(t.plots[i])<4 then S.note(L(-1436));return false end
if h.cash<sum then S.note(L(-1437)..S.money(sum-h.cash)..'.');return false end
return true
end
local function ownRooms(rec)return total(rec.r)-lets(rec.r)end
local function setRoom(t,i,f,c,code)local rec=ensure(t,i)local k=Town.at(t,i)
local row,d=rec.r[f],ROOM[code]local old=row and row:sub(c,c)if not d or not old or old==''or old==code then return false end
if d[7]and not yardOf(k)then S.note(L(-1438));return false end
if d[6]and S.year()<d[6]then S.note(L(-1439)..d[6]..L(-1440));return false end
if d[5]and f>1 then S.note(L(-1441));return false end
local let,was=code:find('[rdsp]')~=nil,old:find('[rdsp]')~=nil
if let and not was and lives(t,i)and ownRooms(rec)<=1 then S.note(L(-1442));return false end
local sum=d[3]*RATE
if not ready(t,i,sum)then return false end
S.pay('hero',{t.id,'biz'},sum,'build')rec.r[f]=row:sub(1,c-1)..code..row:sub(c+1)rec.inv=max(0,rec.inv+sum-priceOf(old))Hero.fx({mood=3})sync(t,i,rec)return true
end
local function canAdd(rec,k,f,biz)local r=rec.r
if not(yardOf(k)and total(r)<MAX_ROOMS or biz and total(r)<MAX_ROW*MAX_FLOORS)then return false end
if f==#r+1 then return f<=MAX_FLOORS end
return r[f]~=nil and#r[f]<(f==1 and MAX_ROW or#r[f-1])end
local function addCost(t,k,f)return CELL*(f==1 and GROUND or 100)//100*(CLASS[k.id]or 100)//100*Town.loc(t)//100 end
local function addRoom(t,i,f)local k=Town.at(t,i)local rec=ensure(t,i)local sum=addCost(t,k,f)if not canAdd(rec,k,f,k.cap==0 and S.Biz and S.Biz.of(t,i))or not ready(t,i,sum)then return false end
S.pay('hero',{t.id,'biz'},sum,'build')rec.r[f]=(rec.r[f]or'')..'e'
rec.inv=rec.inv+sum
S.note((f>1 and L(-1443)or L(-1444))..total(rec.r)..'.')return true
end
local function modernTown(t)return Town.pop(t)>=600 end
local function upName(u,t)if u[1]=='s'then return not modernTown(t)and L(-1445)or S.year()>=1950 and L(-1446)or S.T(u[2])end
return S.T(u[2])end
local function setQ(t,i,f,c,q)local rec=ensure(t,i)local k=Town.at(t,i)
local d=ROOM[rec.r[f]:sub(c,c)]local now=qOf(rec,f,c)if not d or q<=now then return false end
if q==3 and(k.id=='hut'or H.wallOf(t,i)==1)then S.note(L(-1447));return false end
local sum=d[3]*RATE*(QCOST[q]-QCOST[now])//100
if not ready(t,i,sum)then return false end
S.pay('hero',{t.id,'biz'},sum,'build')rec.ql=rec.ql or{}local row=rec.ql[f]or''while#row<#rec.r[f]do row=row..'1'end
rec.ql[f]=row:sub(1,c-1)..q..row:sub(c+1)rec.inv=rec.inv+sum
Hero.fx({mood=3})return true
end
local function comfort(t,i,code)
local u=UPBY[code]local rec=ensure(t,i)if has(rec,code)then return false end
if u[5]and S.year()<u[5]then S.note(L(-1439)..u[5]..L(-1440));return false end
if not ready(t,i,u[3]*RATE)then return false end
S.pay('hero',{t.id,'biz'},u[3]*RATE,'build')rec.up=rec.up..code
rec.inv=rec.inv+u[3]*RATE
Hero.fx({mood=8})S.note(upName(u,t)..L(-1448))return true
end
local function evening(t,i)local st,h=S.st,S.st.hero
local rec=view(t,i)if not(lives(t,i)and h.town==t.id and count(rec.r,'w')>0)then return false end
if h.did.bench==st.day then S.note(L(-1449));return false end
local tire=Hero.tire(15)if h.energy<tire+5 then S.note(L(-1450));return false end
if st.min+180>S.DAY then S.note(L(-466));return false end
local sum=16+h.skill//4+S.rnd(8)if t.folk<sum then S.note(L(-1451));return false end
st.min=st.min+180
h.energy=h.energy-tire
h.did.bench=st.day
S.pay({t.id,'folk'},'hero',sum,'wages')h.bench=(h.bench or 0)+1
local grew=h.bench%4==0 and h.skill<60
if grew then h.skill=h.skill+1 end
S.note(L(-1452)..S.money(sum)..(grew and L(-1453)or''))
return true
end
local function useLive(t,i)local h=S.st.hero
if h.town~=t.id then S.note(L(-933));return end
if not Town.isOpen(t,i)then S.note(L(-1454));return end
local rec=ensure(t,i)if lives(t,i)then return end
if ownRooms(rec)==0 then S.note(L(-1455));return end
rec.m=0
h.home={town=t.id,plot=i,own=true}
sync(t,i,rec)S.note(L(-661))end
local function useLet(t,i,mode)local h=S.st.hero
if h.town~=t.id then S.note(L(-933));return end
if Town.condOf(t.plots[i])<3 or not Town.isOpen(t,i)then S.note(L(-1456));return end
local rec=ensure(t,i)local live=lives(t,i)if live then h.home=nil end
rec.m=mode
sync(t,i,rec)S.note(live and L(-1457)or mode==1 and L(-1458)or L(-1459))
end
local function after(id,fn)local a=A.by[id]if not a then return end
local run=a.run
a.run=function(h,t,i,x)local plot=(id=='sell_home'or id=='move_in')and(id=='sell_home'and h.home.plot or x or(A.ownHome(t)))or x
local out=run(h,t,i,x)fn(t,plot)return out
end
end
local function bought(t,i)local k=Town.at(t,i);if k and k.cap>0 then local rec=ensure(t,i);if lives(t,i)then rec.m=0;sync(t,i,rec)end end end
local function sold(t,i)local rec=get(t,i);if rec then rec.own=nil;if rec.inv==0 then S.st.houses[keyOf(t,i)]=nil end end end
after('buy',bought);after('buy_home',bought);after('move_in',bought)after('sell',sold);after('sell_home',sold)local function mine()local hs,list=S.st.houses,{}if hs then for key in pairs(hs)do list[#list+1]=key end end
table.sort(list)return list
end
local function fx(e)S.Self.apply(e,{why='tired',from='world'})end
local function short(n)return function()if S.st.hero.cash<n*RATE then return S.F(L(-1460),S.money(n*RATE))end end end
if Scene then
Scene.def('house_leak',{t={'0Mr','0Mr'},x={'0Ms','0Ms'},
o={{function()return sums(L(-1463))end,function()fx({cash=-14,cond=1});return L(-1464)end,can=short(14)},
{{'0Mv','0Mv'},function()local ok=S.rnd(100)<=45+S.st.hero.skill//2+Hero.q(3)*5
fx(ok and{energy=-20,skill=1}or{energy=-20,health=-8,cond=-1})return ok and L(-1466)or L(-1467)
end},{{'0My','0My'},function()fx({cond=-1,mood=-4});return L(-1469)end}}})Scene.def('house_mice',{t={'0M+','0M+'},x={'0M-','0M-'},
o={{{'0N0','0N0'},function()fx({mood=12,cash=-2});return L(-1473)end},{{'0N2','0N2'},function()fx({energy=-12,skill=1});return L(-1475)end}}})
Scene.def('house_wall',{t={'0N4','0N4'},x={'0N5','0N5'},
o={{{'0N6','0N6'},function()local r=S.rnd(3)fx(r==1 and{cash=18,mood=8}or r==2 and{mood=10}or{cond=-1})return r==1 and L(-1479)or r==2 and L(-1480)or L(-1481)
end},{{'0NA','0NA'},function()fx({mood=13});return L(-1483)end}}})
Scene.def('house_lodger',{t={'0NC','0NC'},x={'0ND','0ND'},
o={{{'0NE','0NE'},function()fx({mood=20,fame=2});return L(-1487)end},{function()return sums(L(-1488))end,function()
local t=Hero.town()if t.folk>=6*RATE then S.pay({t.id,'folk'},'hero',6*RATE,'profit')end
fx({mood=4});return L(-1489)end},{{'0NI','0NI'},function()fx({mood=-4});return L(-1491)end}}})
Scene.def('house_orchard',{t={'0NK','0NK'},x={'0NL','0NL'},
o={{{'0NM','0NM'},function()fx({fame=4,mood=8});return L(-1495)end},{{'0NO','0NO'},function()
local t=Hero.town()if t.folk>=11*RATE then S.pay({t.id,'folk'},'hero',11*RATE,'trade')end
fx({energy=-14});return L(-1497)end},{{'0NQ','0NQ'},function()fx({stock=4,energy=-10});return L(-1499)end}}})
Scene.def('house_guests',{t={'0NS','0NS'},x={'0NT','0NT'},
o={{function()return sums(L(-1502))end,function()fx({cash=-25,fame=14,mood=8});return L(-1503)end,can=short(25)},
{function()return sums(L(-1504))end,function()local ok=S.rnd(5)<=2
if ok then S.pay('world','hero',45*RATE,'story')else S.pay('hero','world',min(S.st.hero.cash,30*RATE),'story')end
fx({mood=4})return ok and L(-1505)or L(-1506)
end,can=short(30)},{{'0NZ','0NZ'},function()fx({fame=-4,mood=2});return L(-1508)end}}})end
S.on('week',function()local st,h=S.st,S.st.hero
if not h or h.dead then return end
local week=st.day//7
local ht=st.towns[h.town]for i=1,#ht.plots do
local p=ht.plots[i]if p>>16&3==2 and p>>6&3==0 and K.list[p&63]and K.list[p&63].cap>0 and not get(ht,i)then ensure(ht,i)end
end
local owned=0
for _,key in ipairs(mine())do
local rec=st.houses[key]local t,i=st.towns[key//1000],key%1000
local p=t and t.plots[i]or 0
local own=p>>16&3==2
local kk=K.list[p&63]if p&63~=rec.k or Town.condOf(p)==0 or not own and rec.inv==0 or not own and kk and kk.cap==0 then st.houses[key]=nil
elseif kk and kk.cap==0 then
elseif not own then rec.own=nil
else
rec.own=true
owned=owned+1
local k=Town.at(t,i)local live=lives(t,i)if live and rec.m~=0 then rec.m=0 end
local cond=Town.condOf(p)local w=Town.isOpen(t,i)and want(t,i,rec,live,k)if w then
local n=Town.numOf(p)if cond<3 and n>0 then
setNum(t,i,0)S.news({'0Nb','0Nb'},0,Town.pair(t))elseif n>w then setNum(t,i,w)elseif n<w then
local c=Town.scan(t)local odds=35+cond*5+(has(rec,'f')and 10 or 0)-(c.cap-c.res>c.cap//4 and 20 or 0)
if S.hash(st.seed,week,key,78)%100<odds then
setNum(t,i,w)S.news({'0Nc','0Nc'},0,Town.pair(t))end
end
if rec.m~=1 and Town.numOf(t.plots[i])>0 then
rec.w=(rec.w or 0)+(count(rec.r,'d')>0 and 3 or 2)
if rec.w>=288 then
rec.w=0
if cond>1 then
t.plots[i]=Town.setCond(t.plots[i],cond-1);Town.touch(t)S.news({'0Nd','0Nd'},0,Town.pair(t),cond-1)
end
end
end
end
if live then
local y=income(t,i,true)if y>0 and t.folk>=y then
S.pay({t.id,'folk'},'hero',y,'profit')S.news({'0Ne','0Ne'},0,S.money(y))end
end
if week%4==0 and owned>1 then
local tax=min(h.cash,4*RATE)
if tax>0 then S.pay('hero',{t.id,'gov'},tax,'tax')end
end
end
end
local rec,t,i=homeRec()if rec and t.id==h.town then
local m=S.month()local shelves=count(rec.r,'o')if shelves>0 and h.skill<70 then h.skill=min(70,h.skill+min(2,shelves))end
local heal=(count(rec.r,'g')>0 and 1 or 0)+(has(rec,'s')and(m>=11 or m<=3)and 1 or 0)+(has(rec,'w')and 2 or 0)+(has(rec,'y')and 1 or 0)
if heal>0 then Hero.fx({health=heal})end
if has(rec,'g')and m>=5 and m<=10 and h.stock<12 then h.stock=h.stock+2 end
end
if not Scene then return end
if not h.houseGap then h.houseGap=st.day+30 end
if st.day<h.houseGap then return end
local can={}if rec and t.id==h.town then
can={'house_mice','house_wall'}
if Town.condOf(t.plots[i])<=7 then can[#can+1]='house_leak';can[#can+1]='house_leak'end
if count(rec.r,'r')>0 and Town.numOf(t.plots[i])>0 then can[#can+1]='house_lodger'end
if has(rec,'g')and(S.month()==9 or S.month()==8)then can[#can+1]='house_orchard';can[#can+1]='house_orchard'end
end
if h.cash>=600*RATE then can[#can+1]='house_guests'end
if#can>0 and S.rnd(3)==1 then
local id=S.Self.choose(can)if id~=h.houseLast and Scene.push(id,{})then h.houseLast=id;h.houseGap=st.day+35+S.rnd(30)end
end
end)S.on('night',function(where)local h=S.st.hero
if where~='home'or not h or h.dead then return end
local rec,t=homeRec()if not rec or t.id~=h.town then return end
local r=rec.r
if count(r,'b')==0 and h.energy>85 then h.energy=85 end
local mood=(count(r,'l')>0 and 2 or 0)+(has(rec,'p')and 2 or 0)+(has(rec,'o')and 1 or 0)+math.min(3,fineness(rec)//2)+(count(r,'g')>0 and 1 or 0)+(count(r,'a')>0 and 3 or 0)-(count(r,'p')>0 and 2 or 0)
if mood~=0 then Hero.fx({mood=mood})end
if count(r,'k')>0 then Hero.fx({food=5})end
if count(r,'a')>0 or has(rec,'w')then h.clean=100 end
end)local path,mark=Iso.path,Iso.mark
local function frame(x,y,w,h)path({x,y,x+w,y,x+w,y+h,x,y+h,x,y});mark({x,y,x+w,y,x+w,y+h,x,y+h})end
local function solid(x,y,w,h)local p,flip={},false
if w>=h then for k=0,h-1 do local a,b=x,x+w-1;if flip then a,b=b,a end;flip=not flip;p[#p+1]=a;p[#p+1]=y+k;p[#p+1]=b;p[#p+1]=y+k end
else for k=0,w-1 do local a,b=y,y+h-1;if flip then a,b=b,a end;flip=not flip;p[#p+1]=x+k;p[#p+1]=a;p[#p+1]=x+k;p[#p+1]=b end end
path(p);mark({x,y,x+w-1,y,x+w-1,y+h-1,x,y+h-1})end
local function shade(x,y,w,h,step)Iso.hatch(x,y,x+w,y,x+w,y+h,x,y+h,step or 3)end
local function rows(x,y,w,h,step)Iso.hatch(x,y,x,y+h,x+w,y+h,x+w,y,step or 3)end
local function ball(x,y,r)local p,flip={},false
for k=-r,r do local q=fl((r*r-k*k)^0.5+0.5);local a,b=x-q,x+q;if flip then a,b=b,a end;flip=not flip;p[#p+1]=a;p[#p+1]=y+k;p[#p+1]=b;p[#p+1]=y+k end
path(p);mark({x-r,y-r,x+r,y-r,x+r,y+r,x-r,y+r})end
local function ring(x,y,r)local p={};for k=0,10 do local a=k*math.pi/5;p[#p+1]=x+r*math.cos(a);p[#p+1]=y+r*math.sin(a)end;path(p)end
local function person(x,g,sit)ball(x,g-(sit and 15 or 20),2)if sit then solid(x-2,g-12,5,7);path({x+2,g-6,x+7,g-6,x+7,g,x+8,g,x+8,g-7,x+2,g-7})else solid(x-2,g-17,5,9);path({x-2,g-8,x-2,g,x-1,g,x-1,g-8,x+2,g-8,x+2,g,x+1,g,x+1,g-8})end
end
local function picture(x,y,w,h)path({x+2,y+h-3,x+w*0.4,y+4,x+w*0.6,y+h-5,x+w*0.75,y+5,x+w-2,y+h-3});frame(x,y,w,h)end
local function window(x,y,w,h)path({x+w/2,y,x+w/2,y+h,x+w/2,y+h*0.4,x,y+h*0.4,x+w,y+h*0.4})path({x+1,y,x+4,y+h*0.5,x+1,y+h,x+2,y,x+1,y+h});path({x+w-1,y,x+w-4,y+h*0.5,x+w-1,y+h,x+w-2,y,x+w-1,y+h})frame(x,y,w,h);path({x-2,y+h+1,x+w+2,y+h+1})end
local function lamp(x,y,n)path({x,y,x,y+n,x-5,y+n+5,x+5,y+n+5,x,y+n,x-3,y+n+4,x+3,y+n+4})end
local year=1900
local DRAW={}function DRAW.b(x,w,t,g,s)local b=min(w-4,46)solid(x+2,g-20,3,20);frame(x+5,g-15,9,5);shade(x+15,g-14,b-18,8,3);frame(x+5,g-14,b-6,9);solid(x+b-2,g-12,2,12);path({x+5,g-4,x+b-2,g-4})
if w>58 then frame(x+w-12,g-11,10,11);path({x+w-7,g-11,x+w-7,g-16,x+w-11,g-16,x+w-9,g-22,x+w-5,g-22,x+w-3,g-16,x+w-7,g-16})end
window(x+fl(w/2)-7,t+6,15,17)end
function DRAW.k(x,w,t,g,s,modern)path({x+9,g-27,x+7,g-31,x+10,g-34,x+8,g-38})solid(x+6,g-25,9,4);frame(x+2,g-20,17,20);solid(x+6,g-12,9,7);path({x+4,g-16,x+17,g-16})
if modern and w>50 then frame(x+21,g-33,13,33);path({x+21,g-22,x+34,g-22});solid(x+23,g-19,2,6);x,w=x+14,w-14 end
local q=x+24
if w>44 then path({q,g,q,g-13,q-2,g-13,x+w-3,g-13,x+w-3,g-14,q-2,g-14,q-2,g-13});path({x+w-6,g-13,x+w-6,g});ring(q+7,g-17,2);frame(q+13,g-19,4,5)end
local y=t+15
for k=0,2 do frame(x+w-8-k*7,y-6-k%2*2,4,6+k%2*2)end
path({x+w-26,y,x+w-2,y,x+w-2,y+1,x+w-26,y+1})end
function DRAW.l(x,w,t,g,s)if w>60 then
if year>=1955 then frame(x+w-17,g-20,15,12);frame(x+w-15,g-18,9,8);path({x+w-10,g-20,x+w-14,g-28,x+w-10,g-20,x+w-5,g-27})else frame(x+w-16,g-20,14,12);rows(x+w-14,g-18,10,8,2)end
path({x+w-15,g-8,x+w-15,g,x+w-15,g-8,x+w-4,g-8,x+w-4,g})end
person(x+16,g-2,true)local b=min(w-8,42)frame(x+2,g-14,5,12);frame(x+b-2,g-14,5,12);frame(x+7,g-9,b-9,6);shade(x+8,g-19,b-11,9,5);frame(x+7,g-20,b-9,12)path({x+4,g-2,x+4,g});path({x+b,g-2,x+b,g})
picture(x+fl(w/2)-10,t+8,20,13)end
function DRAW.o(x,w,t,g,s)local b=w>52 and w-22 or w-4
if w>52 then person(x+w-11,g-1,true);frame(x+w-17,g-10,12,9);path({x+w-18,g-10,x+w-18,g-22,x+w-15,g-22,x+w-15,g-10})end
local n=max(3,fl((g-t-10)/13))for k=0,n-1 do
local y=g-2-k*13
local p,flip,q={},false,x+4
while q<x+b-2 do
local h=7+(q*7+k*5+s)%4
if(q+k)%11~=0 then for j=0,1 do local a,e=y,y-h;if flip then a,e=e,a end;flip=not flip;p[#p+1]=q+j;p[#p+1]=a;p[#p+1]=q+j;p[#p+1]=e end end
q=q+3
end
if#p>=4 then path(p)end
path({x+2,y+1,x+b,y+1})end
path({x+2,g,x+2,g-n*13,x+b,g-n*13,x+b,g,x+b-1,g,x+b-1,g-n*13})end
function DRAW.w(x,w,t,g,s)local b=min(w-4,48)solid(x+8,g-22,10,5);path({x+13,g-22,x+13,g-27,x+9,g-27,x+17,g-27});frame(x+b-16,g-23,11,6)solid(x+2,g-17,b,3);solid(x+5,g-14,3,14);solid(x+b-4,g-14,3,14);path({x+8,g-5,x+b-4,g-5})
local y=t+10
path({x+6,y,x+20,y+4,x+20,y+9,x+18,y+7,x+16,y+8,x+14,y+6,x+12,y+7,x+10,y+5,x+8,y+5,x+6,y})solid(x+25,y,8,4);path({x+28,y+4,x+28,y+14,x+29,y+14,x+29,y+4});path({x+38,y,x+38,y+8,x+36,y+13,x+40,y+13,x+39,y+8,x+39,y})end
function DRAW.n(x,w,t,g,s)
local b=min(w-16,36)for k=0,5 do local q=x+3+k*b/5;path({q,g-4,q,g-20})end
path({x+2,g-20,x+3+b,g-20,x+3+b,g,x+3+b,g-4,x+2,g-4,x+2,g,x+2,g-20});solid(x+5,g-9,b-4,4)frame(x+w-9,g-7,7,7);frame(x+w-8,g-14,6,6);ball(x+w-14,g-3,3)local c=x+fl(b/2)path({c,t,c,t+8,c-12,t+10,c-12,t+15,c-14,t+18,c-10,t+18,c-12,t+15,c-12,t+10,c,t+8,c,t+17,c-2,t+20,c+2,t+20,c,t+17,c,t+8,c+12,t+10,c+12,t+15,c+10,t+18,c+14,t+18,c+12,t+15})
end
function DRAW.g(x,w,t,g,s)local c=x+13
path({c,t,c,t+12});frame(c-6,t+12,12,26);shade(c,t+13,6,24,2);person(x+29,g)if w>46 then local q=x+w-13;solid(q-2,g-6,3,6);solid(q+8,g-6,3,6);path({q,g-3,q+9,g-3})end
path({x+w-12,t+8,x+w-12,g-12,x+w-4,g-12,x+w-4,t+8,x+w-4,t+14,x+w-12,t+14,x+w-12,t+20,x+w-4,t+20,x+w-4,t+26,x+w-12,t+26})
end
function DRAW.f(x,w,t,g,s)local b=min(w-6,44)person(x+12,g-1,true);frame(x+23,g-22,12,6);path({x+25,g-22,x+25,g-28,x+33,g-28,x+33,g-22})solid(x+16,g-16,b-14,3);frame(x+b-10,g-13,11,12);path({x+b-10,g-7,x+b+1,g-7});path({x+18,g-13,x+18,g})picture(x+fl(w/2)-13,t+7,26,15)
end
function DRAW.r(x,w,t,g,s)local b=min(w-14,36)solid(x+2,g-16,2,16);frame(x+4,g-13,7,4);frame(x+4,g-11,b-4,6);shade(x+12,g-11,b-13,5,4);path({x+b,g-5,x+b,g})frame(x+w-11,g-9,10,9);path({x+w-8,g-9,x+w-8,g-12,x+w-4,g-12,x+w-4,g-9})if s%2==0 then person(x+w-6,g-10)end
window(x+fl(w/2)-8,t+6,15,16)end
function DRAW.d(x,w,t,g,s)local n=w>62 and 2 or 1
local b=n==2 and fl((w-8)/2)or min(w-4,46)for k=0,n-1 do
local q=x+2+k*(b+4)for j=0,1 do
local y=g-6-j*20
frame(q+3,y-7,7,4);frame(q+2,y-4,b-4,5)if(s+k+j)%3~=0 then ball(q+8,y-8,2);shade(q+12,y-9,b-17,6,2);path({q+11,y-4,q+12,y-9,q+b-5,y-8,q+b-3,y-4})end
end
solid(q,g-36,2,36);solid(q+b-2,g-36,2,36)end
end
function DRAW.s(x,w,t,g,s)local b=min(w-6,40)person(x+b-8,g-10);frame(x+8,g-24,10,3);path({x+13,g-21,x+13,g-17})solid(x+3,g-17,b,2);rows(x+4,g-14,b-2,14,5);frame(x+4,g-15,b-2,15)for k=0,1 do
local y=t+13+k*12
for q=0,fl((w-8)/8)-1 do local h=4+(q*3+k+s)%4;if(q+k)%3==0 then solid(x+4+q*8,y-h,5,h)else frame(x+4+q*8,y-h,5,h)end end
path({x+2,y,x+w-3,y,x+w-3,y+1,x+2,y+1})end
end
function DRAW.p(x,w,t,g,s)local c=x+16
ring(c,g-22,10);ring(c,g-22,4);for k=0,3 do local a=k*math.pi/4;path({c-10*math.cos(a),g-22-10*math.sin(a),c+10*math.cos(a),g-22+10*math.sin(a)})end
path({c-4,g-32,x+w-14,t+9,x+w-12,t+13,c+8,g-14});ring(x+w-12,t+10,4)frame(x+4,g-12,24,12);shade(x+5,g-11,22,10,3)if w>42 then person(x+w-12,g)end
if w>60 then frame(x+w-32,g-8,9,8);frame(x+w-30,g-15,8,7)end
end
function DRAW.a(x,w,t,g,s)path({x+9,g-25,x+9,t});path({x+11,g-25,x+11,t})
for k=0,2 do ball(x+6+k*4,g-24-k%2*2,2)end
solid(x+5,g-11,9,6);frame(x+2,g-21,16,21)for k=0,2 do local q=x+22+k*7;path({q,g-32,q+3,g-36,q,g-40,q+3,g-44,q,g-48})end
local b=min(w-24,44)local q=x+w-b
person(q+b-12,g-23,true)solid(q+fl(b/2),g-23,b-fl(b/2),3);solid(q,g-11,b,3)
path({q+b-2,g-20,q+b-2,g});path({q+fl(b/2)+1,g-20,q+fl(b/2)+1,g-11});path({q+2,g-8,q+2,g})if w>52 then frame(q+5,g-18,9,7);path({q+5,g-15,q+14,g-15});path({q+9,g-18,q+6,g-25,q+9,g-18,q+9,g-27,q+9,g-18,q+13,g-25})end
end
function DRAW.c(x,w,t,g,s)local b=min(w-4,66)
local a=x+2
ball(a+fl(b*0.22),g-5,5);ball(a+fl(b*0.78),g-5,5)path({a+b*0.34,g-17,a+b*0.4,g-25,a+b*0.68,g-25,a+b*0.76,g-17});path({a+b*0.54,g-25,a+b*0.54,g-8})solid(a+b-3,g-14,3,3);path({a+b*0.46,g-13,a+b*0.5,g-13})path({a,g-7,a,g-15,a+4,g-17,a+b*0.3,g-18,a+b*0.38,g-27,a+b*0.7,g-27,a+b*0.8,g-18,a+b,g-16,a+b,g-7,a,g-7})
mark({a,g-7,a,g-16,a+b*0.3,g-18,a+b*0.38,g-27,a+b*0.7,g-27,a+b*0.8,g-18,a+b,g-16,a+b,g-7})ring(x+8,t+11,6);ring(x+8,t+11,3)local y=t+16
for k=0,2 do frame(x+w-9-k*8,y-8,6,8)end
path({x+w-28,y,x+w-2,y,x+w-2,y+1,x+w-28,y+1})end
function DRAW.A(x,w,t,g,s)
lamp(x+fl(w/2),t,6)local b=fl(w/2)-6
for k=0,1 do
local q=x+3+k*(b+4)frame(q,g-9,b,4);path({q+1,g-5,q+1,g,q+1,g-5,q+b-1,g-5,q+b-1,g})if(s+k)%2==0 then person(q+8,g-4,true)end
end
if w>60 then window(x+4,t+6,12,18)end
end
function DRAW.T(x,w,t,g,s)local c=x+fl(w/2)
frame(c-14,g-14,28,14);shade(c-13,g-13,26,4,2)path({c,g-16,c,g-36,c,g-30,c-6,g-30,c+6,g-30})for k=-1,1,2 do local q=c+k*11;solid(q-1,g-22,3,8);path({q,g-23,q,g-27})end
path({c-8,t+26,c-8,t+10,c-4,t+5,c+4,t+5,c+8,t+10,c+8,t+26,c-8,t+26})end
function DRAW.U(x,w,t,g,s)
local c=x+fl(w/2)path({c,t,c,t+6})path({c-11,t+26,c-8,t+12,c-4,t+6,c+4,t+6,c+8,t+12,c+11,t+26,c-11,t+26});ball(c,t+29,2)path({c+7,t+26,c+7,g-3,c+5,g,c+9,g})end
function DRAW.J(x,w,t,g,s)frame(x+4,t+6,min(38,w-10),18);path({x+8,t+11,x+20,t+11,x+8,t+16,x+26,t+16})
for k=0,1 do
local q=x+6+k*26
if q+20<x+w then solid(q,g-12,18,3);path({q+2,g-9,q+2,g,q+2,g-9,q+16,g-9,q+16,g});person(q+9,g-1,true)end
end
end
function DRAW.H(x,w,t,g,s)for k=0,w>66 and 1 or 0 do
local q=x+2+k*34
solid(q,g-16,2,16);frame(q+2,g-11,28,5);path({q+29,g-6,q+29,g})
if(s+k)%2==0 then ball(q+7,g-14,2);shade(q+10,g-15,18,4,2)end
end
path({x+w-8,t+6,x+w-8,t+18,x+w-8,t+11,x+w-13,t+11,x+w-3,t+11})end
function DRAW.I(x,w,t,g,s)frame(x+4,g-14,32,4);path({x+8,g-10,x+8,g,x+8,g-10,x+32,g-10,x+32,g});shade(x+8,g-18,22,4,2)
lamp(x+20,t,9);if w>48 then person(x+w-10,g)end
end
function DRAW.K(x,w,t,g,s)frame(x+3,g-9,24,5);if s%2==0 then person(x+12,g-4,true)end
for q=x+w-30,x+w-4,5 do path({q,t+2,q,g})end
path({x+w-32,t+18,x+w-2,t+18})end
function DRAW.N(x,w,t,g,s)person(x+14,g-12)
solid(x+2,g-16,w-4,3);frame(x+2,g-13,w-4,13)for q=x+6,x+26,5 do path({q,g-16,q,g-34})end
path({x+4,g-34,x+28,g-34})if w>50 then person(x+w-12,g)end
end
function DRAW.F(x,w,t,g,s)for k=0,max(1,fl((w-6)/14))-1 do
for j=0,(s+k)%3 do local a,b=x+3+k*14,g-12-j*12;frame(a,b,12,12);path({a,b,a+12,b+12})end
end
end
function DRAW.O(x,w,t,g,s)local c=x+fl(w/2)frame(c-16,g-34,32,34);frame(c-13,g-31,26,28);ring(c,g-17,7);path({c-7,g-17,c+7,g-17,c,g-17,c,g-24,c,g-10})end
function DRAW.V(x,w,t,g,s)solid(x,t,w,4);solid(x,g-8,w,3)path({x+2,t+4,x+12,g-11,x+2,g-11});path({x+w-2,t+4,x+w-12,g-11,x+w-2,g-11})
person(x+fl(w/2),g-8)end
function DRAW.Z(x,w,t,g,s)solid(x+3,g-15,w-8,3);path({x+5,g-12,x+5,g,x+5,g-12,x+w-7,g-12,x+w-7,g})for k=0,2 do local q=x+9+k*10;path({q,g-15,q-4,g-20,q-1,g-24,q-1,g-29,q+1,g-29,q+1,g-24,q+4,g-20,q,g-15})end
for k=0,3 do frame(x+6+k*8,t+8,5,7)end
path({x+4,t+15,x+40,t+15})end
function DRAW.B(x,w,t,g,s)frame(x+4,g-28,26,28);ring(x+17,g-19,4);solid(x+8,g-8,18,5)path({x+24,g-28,x+24,t+6,x+w-4,t+6})if w>46 then person(x+w-10,g)end
end
function DRAW.W(x,w,t,g,s)for k=0,1 do local a=x+3+k*14;frame(a,g-10,12,10);path({a+2,g-7,a+10,g-7})end
frame(x+10,g-20,12,10)if w>54 then local q=x+w-28;frame(q,g-16,20,9);path({q+2,g-7,q+2,g,q+2,g-7,q+17,g-7,q+17,g});frame(q+18,g-20,7,6)end
end
function DRAW.M(x,w,t,g,s)frame(x+4,g-30,24,30);shade(x+9,g-16,14,8,2);path({x+8,g-30,x+12,t+4,x+20,t+4,x+24,g-30})
path({x+w-18,t,x+w-18,g-26});path({x+w-26,g-26,x+w-10,g-26,x+w-13,g-18,x+w-23,g-18,x+w-26,g-26})if w>50 then person(x+36,g)end
end
function DRAW.Y(x,w,t,g,s)solid(x+3,g-14,w-8,3);for q=x+6,x+w-8,9 do ring(q,g-9,3)end
for q=x+8,x+w-12,14 do frame(q,g-21,7,7)end
person(x+w-10,g-14);path({x+4,t+8,x+w-4,t+8});lamp(x+fl(w/2),t+8,4)end
function DRAW.R(x,w,t,g,s)for q=x+4,x+w-18,14 do frame(q,g-12,11,7);path({q+1,g-5,q+1,g,q+10,g-5,q+10,g});ball(q+5,g-14,2)end
person(x+w-8,g);window(x+fl(w/2)-7,t+6,14,15)end
function DRAW.X(x,w,t,g,s)
frame(x+4,g-10,26,4);path({x+8,g-6,x+8,g,x+26,g-6,x+26,g})path({x+17,g-10,x+17,t+6,x+10,t+6});frame(x+6,t+6,9,12)solid(x+w-18,g-30,3,30);frame(x+w-15,g-30,12,26);person(x+w-8,g)end
function DRAW.G(x,w,t,g,s)for q=0,(w-8)//10 do
local a,hh=x+5+q*10,20+(s+q)%3*6
path({a,g,a,g-hh});ring(a,g-hh-4,4);path({a,g-hh//2,a+4,g-hh//2-4})end
frame(x+1,g-4,w-2,4)end
function DRAW.Q(x,w,t,g,s)local m=x+w//2
frame(m-28,g-14,56,14);frame(m-31,g-17,62,3);solid(m-3,g-46,7,32);frame(m-14,g-51,28,5)for q=-1,1,2 do path({m,g-54,m+q*10,g-64,m+q*18,g-58,m+q*24,g-18})end
path({m,g-54,m,g-68})end
function DRAW.S(x,w,t,g,s)local m=x+w//2
frame(m-14,g-28,28,28);frame(m-18,g-32,36,4)solid(m-4,g-58,9,24);ball(m,g-64,5);path({m+4,g-54,m+16,g-70});path({m-4,g-54,m-12,g-42})path({m-3,g-34,m-3,g-38});path({m+3,g-34,m+3,g-38})
end
function DRAW.E(x,w,t,g,s)shade(x+2,g-34,w-4,34,3)local p={x+2,g-34}for q=0,(w-4)//12 do p[#p+1]=x+8+q*12;p[#p+1]=g-42;p[#p+1]=x+14+q*12;p[#p+1]=g-34 end
path(p)end
function DRAW.L(x,w,t,g,s)Iso.tree(x+14,0,64,true)path({x+w-12,g,x+w-12,g-60});path({x+w-12,g-60,x+w-18,g-60});ring(x+w-19,g-56,4)
local m=x+w//2+4
solid(m-16,g-14,32,4);path({m-14,g-10,m-14,g});path({m+14,g-10,m+14,g})path({m-16,g-14,m-16,g-26,m+16,g-26});person(m-4,g-10,true)end
function DRAW.C(x,w,t,g,s)local a,b=x+2,x+w-2
local p={a,g-46}for q=0,(b-a)//10 do p[#p+1]=a+q*10+5;p[#p+1]=g-40;p[#p+1]=math.min(b,a+q*10+10);p[#p+1]=g-46 end
path(p);path({a,g-46,a+8,g-60,b-8,g-60,b,g-46});path({a+2,g-46,a+2,g});path({b-2,g-46,b-2,g})frame(a+5,g-18,b-a-10,18)for q=0,3 do ball(a+12+q*9,g-22,4)end
person(b-12,g-18)end
function DRAW.D(x,w,t,g,s)local p={x+2,g}for q=0,4 do p[#p+1]=x+2+q*(w-4)//5;p[#p+1]=g-10-q*11;p[#p+1]=x+2+(q+1)*(w-4)//5;p[#p+1]=g-10-q*11 end
p[#p+1]=x+w-2;p[#p+1]=g
path(p)for q=0,4 do ball(x+7+q*(w-4)//5,g-16-q*11,3)end
end
function DRAW.P(x,w,t,g,s)path({x+2,g-2,x+w-2,g-2});path({x+w//2,g,x+w//2,g-6})if s%2==0 then frame(x+4,g-30,12,28);path({x+4,g-30,x+10,g-24,x+10,g-2})end
ball(x+w//2+s%7*2,g-7,4);person(x+w//2-14+s%5*3,g-2)
end
function DRAW.e(x,w,t,g,s)path({x+w-14,g,x+w-9,g-34,x+w-8,g-34,x+w-3,g,x+w-8,g-34,x+w-6,g-14,x+w-12,g-14,x+w-10,g-24,x+w-7,g-24,x+w-5,g-6,x+w-13,g-6})frame(x+8,g-8,9,8);path({x+8,g-8,x+12,g-14,x+17,g-8})path({x,t+8,x+8,t,x,t+4,x+4,t,x,t+12,x+12,t})
end
local BASE,PT=430,136
local cache
local function layout(r)local wide=0
for f=1,#r do wide=max(wide,#r[f])end
local cw=min(90,330//wide)local rh=min(76,(BASE-PT-62)//#r)return wide,cw,rh,240-wide*cw//2
end
local function roof(x,w,y,cond,home)local rise=34
local a,b=x-9,x+w+9
local ins=min(fl(w/2)-4,34)if home and cond>=3 then local p={};for q=0,3 do local cx,cy,r=x+w-18+q*8,y-rise-14-q*5,2+q;for k=0,5 do p[#p+1]=cx-r*math.cos(k*1.05);p[#p+1]=cy-r*math.sin(k*1.05)end end;path(p)end
if home then frame(x+w-27,y-rise-10,12,4);shade(x+w-21,y-rise-6,5,22,2);frame(x+w-25,y-rise-6,8,24)end
ring(x+fl(w/2),y-15,6);path({x+fl(w/2)-6,y-15,x+fl(w/2)+6,y-15,x+fl(w/2),y-15,x+fl(w/2),y-21,x+fl(w/2),y-9});mark({x+fl(w/2)-7,y-22,x+fl(w/2)+7,y-22,x+fl(w/2)+7,y-8,x+fl(w/2)-7,y-8})for k=0,4 do
local yy=y-3-k*7
local l,rr=a+ins*(y-yy)/rise,b-ins*(y-yy)/rise
local p,q={l,yy},l+(k%2)*5
while q<rr-4 do p[#p+1]=q;p[#p+1]=yy;p[#p+1]=q;p[#p+1]=yy-4;p[#p+1]=q;p[#p+1]=yy;q=q+9 end
p[#p+1]=rr;p[#p+1]=yy
path(p)end
solid(a-2,y-2,b-a+5,3)path({a,y,a+ins,y-rise,b-ins,y-rise,b,y});path({a+ins,y-rise-1,b-ins,y-rise-1})
mark({a,y,a+ins,y-rise,b-ins,y-rise,b,y})end
local function flatRoof(x,w,y)solid(x-4,y-5,w+9,4)frame(x+w-30,y-22,18,17);path({x+w-26,y-5,x+w-26,y-16,x+w-18,y-16,x+w-18,y-5})path({x+16,y-5,x+16,y-34,x+8,y-30,x+24,y-30,x+16,y-30,x+16,y-25,x+10,y-25,x+22,y-25})
end
local function build(rec,k,cond,t,seed)local r=rec.r
local wide,cw,rh,x0=layout(r)year=S.year()local town=modernTown(t)local modern=town and year>=1950
local power,stove,garden=has(rec,'p'),has(rec,'s'),has(rec,'g')local open=k.open
Iso.lod=0
Iso.begin(0,PT-4,479,BASE+20,1,0,0,BASE)
Iso.at(0,0)for f=#r,1,-1 do
local y1=BASE-(f-1)*rh
local y0=y1-rh
local n=#r[f]for c=1,n do
local kd=r[f]:sub(c,c)local x=x0+(c-1)*cw
local s=seed+f*5+c*3
if open then;(DRAW[kd]or DRAW.e)(x+5,cw-9,y0+4,y1,s,modern)if c==1 then path({x-4,y1,x-4,y1-16,x-1,y1-16,x-1,y1});path({x-16,y1-10,x-4,y1-10})end
if c==n then path({x+cw+1,y1,x+cw+1,y1-16,x+cw+4,y1-16,x+cw+4,y1});path({x+cw+4,y1-10,x+cw+16,y1-10})end
elseif power and kd~='n'and kd~='s'and kd~='o'then lamp(x+cw//2+(kd=='l'and 24 or kd=='f'and 22 or 0),y0+4,3)end
if not open then
if cond<5 then local q=x+8+s*7%(cw-24);path({q,y0+4,q+5,y0+12,q+1,y0+18,q+7,y0+27,q+4,y0+34});path({q+5,y0+12,q+11,y0+15})end
;(DRAW[kd]or DRAW[S.Biz and S.Biz.alias(kd)or'e']or DRAW.e)(x+5,cw-9,y0+4,y1-5,s,modern)if stove and kd~='k'and kd~='p'and town and cw>70 then shade(x+cw-17,y1-14,11,8,2);path({x+cw-17,y1-14,x+cw-6,y1-14,x+cw-6,y1-6,x+cw-17,y1-6,x+cw-17,y1-14})end
local p={}
for q=0,(cw-8)//7 do local a=x+4+q*7;p[#p+1]=a;p[#p+1]=y1-4;p[#p+1]=a+3;p[#p+1]=y1-1;p[#p+1]=a+3;p[#p+1]=y1-4 end
path(p)solid(x-(c==1 and 2 or 1),y0,c==1 and 5 or 3,rh)if c==n then solid(x+cw-2,y0,5,rh)end
solid(x-2,y1-1,cw+5,3)if f==#r or c>#r[f+1]then solid(x-2,y0-1,cw+5,4)end
end
mark({x,y0,x+cw,y0,x+cw,y1,x,y1})end
local over=r[f+1]and#r[f+1]or 0
if f<#r and n>over then
local a,b=x0+over*cw+4,x0+n*cw
local p={}for q=0,(b-a)//8 do
local v=a+q*8
local e=min(b,v+8)p[#p+1]=v;p[#p+1]=y0-2;p[#p+1]=v;p[#p+1]=y0-13;p[#p+1]=e;p[#p+1]=y0-13;p[#p+1]=v;p[#p+1]=y0-13
p[#p+1]=v;p[#p+1]=y0-11;p[#p+1]=e;p[#p+1]=y0-11;p[#p+1]=v;p[#p+1]=y0-11;p[#p+1]=v;p[#p+1]=y0-2
end
path(p)end
end
local topY=BASE-#r*rh
if open then elseif k.id=='block'then flatRoof(x0,#r[#r]*cw,topY)else roof(x0,#r[#r]*cw,topY,cond,k.cap>0)end
if garden then for q=0,11 do local x=70+q*31;path({x,BASE+14,x,BASE+9,x-4,BASE+6,x,BASE+9,x+4,BASE+6,x,BASE+9,x,BASE+5})end;path({60,BASE+15,420,BASE+15})end
if garden then Iso.tree(60,0,46);Iso.tree(24,0,58)else Iso.tree(30,0,60);Iso.tree(54,0,40,true)end
Iso.tree(452,0,64,true);Iso.tree(430,0,44,true)if power then path({400,BASE,400,BASE-150,402,BASE-150,402,BASE,402,BASE-142,390,BASE-142,413,BASE-142});path({413,BASE-142,440,BASE-132,479,BASE-136})end
local sky=PT+40
path({30,sky,36,sky-8,46,sky-7,52,sky-14,64,sky-12,70,sky-6,80,sky-6,84,sky,30,sky});path({396,sky-20,401,sky-24,406,sky-20,411,sky-24,416,sky-20});path({424,sky-10,428,sky-13,432,sky-10,436,sky-13,440,sky-10})path({0,BASE+1,479,BASE+1});path({0,BASE+2,479,BASE+2})
Iso.hatch(0,BASE+4,479,BASE+4,470,BASE+18,-9,BASE+18,9)local out=Iso.tidy(16)Iso.out={}return out
end
local function stamp(t,i,rec,cond)return table.concat({t.id,i,rec.k,cond<3 and 0 or cond<5 and 1 or 2,S.year(),rec.up,table.concat(rec.r,','),modernTown(t)and 1 or 0},';')
end
local function drawing(t,i,rec)local k,p=Town.at(t,i)local cond=Town.condOf(p)local key=stamp(t,i,rec,cond)if not(cache and cache.key==key)then
cache=nil
cache={key=key,out=build(rec,k,cond,t,S.hash(S.st.seed,keyOf(t,i),79)%97)}end
return cache.out
end
function H.forget()cache=nil end
local function about(code)if code=='e'then return L(-1513),L(-1514)end
if ROOM[code]then return S.T(ROOM[code][2]),S.cap(S.T(ROOM[code][4]))..'.'end
local x=code:find('%u')and XROOM:get(code)if x then return S.T(x[1]),S.T(x[2])end
local b=S.Biz and S.Biz.room(code)if b then return b[1],b[2]end
return'?',''end
local function roomName(code)return(about(code))end
local function status(t,i,rec)local k,p=Town.at(t,i)
if Town.stageOf(p)==1 then return L(-1515)end
if Town.stageOf(p)==2 then return L(-1516)end
local live=lives(t,i)local y=income(t,i,live)if live then return y>0 and L(-1517)..S.money(y)..L(-817)or L(-1518)end
if Town.condOf(p)<3 then return L(-1519)end
if y>0 then return L(-1520)..S.money(y)..L(-1521)end
local w=want(t,i,rec,false,k)if w and w>0 then return L(-1522)end
return L(-1523)end
local function wouldPay(t,i,rec,mode)local k,p=Town.at(t,i)local cond=Town.condOf(p)if cond<3 then return 0 end
local full=(K.cost(k)+rec.inv)//500
local y
if mode==1 then y=full*(has(rec,'f')and 102 or 85)//100
else
local furn=has(rec,'f')and 120 or 100
local pop=Town.pop(t)local sum=(count(rec.r,'r')*100+count(rec.r,'d')*150)*furn//100+count(rec.r,'s')*(pop<150 and 70 or pop<1500 and 110 or 140)+count(rec.r,'p')*(has(rec,'p')and 150 or 110)y=full*sum//(total(rec.r)*100)if y>full*5//4 then y=full*5//4 end
end
return y*(70+cond*3)//100
end
local function holdings()local st,by,towns=S.st,{},{}for _,t in ipairs(st.towns)do
for i=1,#t.plots do
if Town.ownerOf(t.plots[i])==2 then
if not by[t.id]then by[t.id]={};towns[#towns+1]=t end
local l=by[t.id];l[#l+1]=i
end
end
end
local home=st.hero.home
if home and home.flat and not by[home.town]then by[home.town]={};towns[#towns+1]=st.towns[home.town]end
return by,towns
end
H.holdings=holdings
scr.estates=function(a)local st,h=S.st,S.st.hero
local by,towns=holdings()local b={{'h',L(-849)}}
if#towns==0 then b[#b+1]={'t',L(-1524)};return b end
if not a and#towns>1 then
for _,t in ipairs(towns)do b[#b+1]={'b',Town.name(t),function()U.go('estates',t.id)end,S.F(L(-1525),#by[t.id]+(h.home and h.home.flat and h.home.town==t.id and 1 or 0))}end
return b
end
local t=st.towns[a or towns[1].id]b[#b+1]={'s',Town.name(t)}local home=h.home
if home and home.flat and home.town==t.id then
b[#b+1]={'b',S.F(L(-999),home.flat),U.link('home')}end
for _,i in ipairs(by[t.id]or{})do
local k,p=Town.at(t,i)local here=h.town==t.id
if not k then
b[#b+1]={'b',L(-907),function()if here then U.go('spot',i)else S.note(L(-1526))end end}else
local open=Town.condOf(p)>0 and PLAN[k.id]
b[#b+1]={'g',{S.T(k.name),function()if open then if here then ensure(t,i)end;U.go('house',{t=t.id,i=i,own=true})elseif here then U.go('spot',i)else S.note(L(-1527))end
end},{L(-1528),function()
local M=S.Map
if M then M.sel=t.cells[1];M.center=M.sel;M.big=false end
U.home('map')end}}local key=S.Biz and S.Biz.of and S.Biz.of(t,i)if key then b[#b][4]={L(-1529),function()U.go('biz_one',key)end}end
b[#b+1]={'s',k.cap>0 and Town.condOf(p)>0 and status(t,i,view(t,i))..'.'or Town.condOf(p)==0 and L(-1530)
or S.F(L(-1531),Town.condOf(p))}end
end
return b
end
U.dealsMore[#U.dealsMore+1]={{'0Ny','0Ny'},'estates',function()local _,towns=holdings();return#towns>0 end}U.spotMore[#U.spotMore+1]=function(b,t,i)
local k,p=Town.at(t,i)if not k or k.cap==0 or Town.condOf(p)==0 or Town.stageOf(p)==1 then return end
if Town.ownerOf(p)==2 then
b[#b+1]={'b',L(-1533),function()ensure(t,i);U.go('house',{t=t.id,i=i,own=true})end}
else
b[#b+1]={'b',L(-1534),function()U.go('house',{t=t.id,i=i})end}end
end
local ui={}local function cell(g,x,y,w,h,top,sub,fn,on)g:rect(x,y,w,h)if on then g:rect(x+1,y+1,w-2,h-2);g:rect(x+2,y+2,w-4,h-4)end
U.bold(x+5,y+3,top,U.width(top,16)>w-10 and 13 or 16)
if sub then U.text(x+5,y+22,sub,14)end
if fn then U.hit(x,y,w,h,fn)end
end
local function lines(s,y,n)for q,line in ipairs(U.wrap(s,17,444))do if q<=n then U.text(16,y+(q-1)*21,line,17)end end
end
local function page(g,a)local st,h=S.st,S.st.hero
local t,i=st.towns[a.t],a.i
local k,p=Town.at(t,i)if not k or not PLAN[k.id]or Town.condOf(p)==0 then
U.bold(16,92,L(-1535),22)U.btn(16,140,200,50,L(-771),function()U.back()end)return
end
local rec=view(t,i)local r=rec.r
local own=Town.ownerOf(p)==2
local biz=k.cap==0 and S.Biz and S.Biz.of(t,i)local can=own and h.town==t.id and(k.cap>0 or biz)local key=keyOf(t,i)if ui.key~=key then ui={key=key,f=1,c=1,up=a.own and own and'own'or nil}end
ui.f=clamp(ui.f,1,#r);ui.c=clamp(ui.c,1,#r[ui.f])local grow=yardOf(k)or biz
local cond=Town.condOf(p)U.bold(16,87,S.T(k.name),22)U.text(16,114,Town.name(t)..L(-1536)..cond..(k.open and L(-1537)or L(-1538))..total(r)..(grow and(biz and L(-1539)or L(-1540))or''),16)
Iso.show(g,drawing(t,i,rec))local wide,cw,rh,x0=layout(r)for f=1,#r do
for c=1,#r[f]do
local x,y=x0+(c-1)*cw,BASE-f*rh
if not ui.up and not ui.add and f==ui.f and c==ui.c then for q=3,5 do g:rect(x+q,y+q,cw-2*q,rh-2*q)end end
U.hit(x,y,cw,rh,function()ui.f,ui.c,ui.up,ui.add,ui.pick=f,c,nil,nil,false end)
end
end
if can and grow then
for f=1,#r+1 do
if canAdd(rec,k,f,biz)then
local n=r[f]and#r[f]or 0
local x,y=x0+n*cw+(f==1 and 8 or cw//2-18),BASE-f*rh+rh//2-18
if f==#r+1 then x,y=x0-46>4 and x0-46 or 6,max(PT,BASE-#r*rh-38)elseif f==1 then x=min(438,x)end
U.paper(x,y,36,36);g:rect(x,y,36,36);g:rect(x+1,y+1,34,34);U.fill(x+9,y+16,18,4);U.fill(x+16,y+9,4,18)
U.hit(x,y,36,36,function()ui.add,ui.up,ui.pick=f,nil,false end)end
end
end
local said=S.said
if k.cap==0 then
local f=ui.add
if f and can and canAdd(rec,k,f,biz)then
U.bold(16,454,f==#r+1 and L(-1541)or f==1 and L(-1542)or L(-1543)..f,20)
lines(L(-1544),481,2)U.btn(8,530,464,54,L(-1545)..S.money(addCost(t,k,f)),function()
if addRoom(t,i,f)then ui.f,ui.c,ui.add=f,#view(t,i).r[f],nil end
end,true)elseif ui.pick and can then
local j=0
for _,o in ipairs(S.Biz.rooms(t,i)or{})do
local x,y=8+j%3*156,454+j//3*40
if y<650 then
cell(g,x,y,152,38,o[2],o[3],function()if o[4]()then
local rc=ensure(t,i)
rc.r[ui.f]=rc.r[ui.f]:sub(1,ui.c-1)..o[1]..rc.r[ui.f]:sub(ui.c+1)H.forget();ui.pick=false
end
end)j=j+1
end
end
cell(g,8+j%3*156,454+j//3*40,152,38,L(-1023),nil,function()ui.pick=false end)else
local code=r[ui.f]:sub(ui.c,ui.c)local name,text=about(code)
U.bold(16,454,name..(#r>1 and L(-1546)..ui.f or''),20)lines(text,481,2)if code=='e'and can then U.btn(8,530,464,54,L(-1547),function()ui.pick=true end,true)elseif S.Hall then S.Hall.panel(t,i,k,p,530)end
end
if said then lines(said,656,2)end
return
end
if ui.pick and can then
local j=0
for _,d in ipairs(ROOMS)do
if grow or not d[7]then
local x,y=8+j%3*156,454+j//3*40
cell(g,x,y,152,38,S.T(d[2]),S.money(d[3]*RATE),function()if setRoom(t,i,ui.f,ui.c,d[1])then ui.pick=false end end,r[ui.f]:sub(ui.c,ui.c)==d[1])
j=j+1
end
end
cell(g,8+j%3*156,454+j//3*40,152,38,L(-1023),nil,function()ui.pick=false end)if said then lines(said,656,2)end
return
end
local list={}for _,u in ipairs(UP)do
local got=has(rec,u[1])if got or own and not(u[5]and S.year()<u[5])then list[#list+1]=u end
end
local step=own and 464//(#list+1)or 93
for n,u in ipairs(list)do
local x=8+(n-1)*step
local got=has(rec,u[1])cell(g,x,454,step-3,40,S.T(u[6]),not got and S.money(u[3]*RATE)or nil,function()ui.up,ui.add,ui.sell=u[1],nil,nil end,ui.up==u[1])if got then U.fill(x+6,481,30,4);U.text(x+42,474,L(-1548),14)end
end
if own then cell(g,8+#list*step,454,step-3,40,L(-1549),nil,function()ui.up,ui.add,ui.sell='own',nil,nil end,ui.up=='own')end
local y=502
local f=ui.add
if f and can and canAdd(rec,k,f)then
U.bold(16,y,f==#r+1 and L(-1541)or f==1 and L(-1542)or L(-1550)..f,20)
lines(L(-1551),y+27,2)U.btn(8,y+76,464,54,L(-1552)..S.money(addCost(t,k,f)),function()
if addRoom(t,i,f)then ui.f,ui.c,ui.add=f,#view(t,i).r[f],nil end
end,true)elseif ui.up=='own'and own then
local live,away=lives(t,i),not can and L(-933)or nil
U.bold(16,y,status(t,i,rec),18)if k.cap<=8 then
local by=wouldPay(t,i,rec,2)
local function use(fn)return function()if away then S.note(away)else fn()end end end
cell(g,8,y+24,152,40,L(-1553),nil,use(function()useLive(t,i)end),live)cell(g,164,y+24,152,40,L(-1554),S.money(wouldPay(t,i,rec,1))..L(-1555),use(function()useLet(t,i,1)end),not live and rec.m==1)
cell(g,320,y+24,152,40,L(-1556),by>0 and S.money(by)..L(-1555)or L(-1557),use(function()if by>0 then useLet(t,i,2)else S.note(L(-1558))end
end),not live and rec.m~=1 and lets(rec.r)>0)else lines(S.F(L(-1559),Town.numOf(p),k.cap),y+24,2)end
if live then
local h=S.st.hero
h.staff=h.staff or{}for n,w in ipairs{{'c',L(-1560),60},{'m',L(-1561),50}}do
local pay=Hero.pay(t,1)*w[3]//100
cell(g,8+(n-1)*232,y+70,228,42,w[2],h.staff[w[1]]and L(-1562)..S.money(pay)..L(-1555)or L(-1563)..S.money(pay)..L(-1555),function()h.staff[w[1]]=not h.staff[w[1]]or nil;S.note(h.staff[w[1]]and L(-1564)or L(-1565))end,h.staff[w[1]])
end
end
local sum=Town.price(t,i)*4//5
if S.Hall.razing(t,i)then lines(S.F(L(-1566),t.rz[i][1]),y+116,2);return end
U.btn(8,y+118,112,48,L(-1567),function()if cond<10 then U.go('repair',{t=a.t,i=i})else S.note(L(-1568))end end)
U.btn(124,y+118,112,48,L(-1569),function()if S.Hall.canRaze(t,k,p,i)then U.go('hall_raze',{t=a.t,i=i})else S.note(L(-1570))end
end)U.btn(240,y+118,232,48,L(-1571)..S.money(sum),function()
if away then S.note(away);return end
U.ask(L(-1572),S.money(sum),L(-822),function()local ok,no=A.run(A.by[live and'sell_home'or'sell'],nil,not live and i or nil)if ok then ui={};U.back()end
return not ok and no or nil
end)end)
elseif ui.up then
local u=UPBY[ui.up]U.bold(16,y,upName(u,t),20)lines(S.cap(S.T(u[4]))..(u[5]and S.year()<u[5]and L(-1573)..u[5]..L(-1574)or'')..'.',y+27,2)if has(rec,u[1])then U.text(16,y+90,L(-1575),18)
elseif can then U.btn(8,y+76,464,54,L(-1576)..S.money(u[3]*RATE),function()comfort(t,i,u[1])end,true)end
else
local kind=r[ui.f]:sub(ui.c,ui.c)local d=ROOM[kind]local q=qOf(rec,ui.f,ui.c)U.bold(16,y,roomName(kind)..(d and', '..S.T(QUAL[q])or'')..(#r>1 and L(-1546)..ui.f or''),20)
if d and can then
for n=1,3 do
cell(g,8+(n-1)*156,y+24,152,36,S.cap(S.T(QUAL[n])),n>q and S.money(d[3]*RATE*(QCOST[n]-QCOST[q])//100)or nil,function()setQ(t,i,ui.f,ui.c,n)end,n==q)end
lines(S.cap(S.T(d[4]))..'.',y+62,1)y=y+10
else lines(d and S.cap(S.T(d[4]))..'.'or L(-1514),y+27,2)end
if can then
local bench=kind=='w'and lives(t,i)U.btn(8,y+76,bench and 228 or 464,54,d and L(-1577)or L(-1547),function()ui.pick=true end,true)if bench then U.btn(244,y+76,228,54,L(-1578),function()evening(t,i)end)end
end
end
local fy=ui.up=='own'and own and 676 or 646
if said then lines(said,fy-4,2)elseif not own then U.text(16,fy,L(-1579),16)elseif not can then U.text(16,fy,L(-1580),16)
else
local inc=income(t,i,lives(t,i))local s=inc>0 and L(-1581)..S.money(inc)..L(-1582)or grow and L(-1583)or L(-1584)
U.text(16,fy,s,16)end
end
scr.house=function(a)return{{'img',0,function(g)page(g,a)end}}end
U.heavy.house=function()local a=U.stack[#U.stack][2]local st=S.st
local t=st and a and st.towns[a.t]if not t then return end
local k,p=Town.at(t,a.i)if not k or not PLAN[k.id]or Town.condOf(p)==0 then return end
local rec=view(t,a.i)if cache and cache.key==stamp(t,a.i,rec,Town.condOf(p))then return end
return function()drawing(t,a.i,rec)end,L(-1585)end
S.on('begin',function()cache=nil;ui={}end)S.on('week',function()local st=S.st
local h=st and st.hero
if not h or h.dead then return end
local m=S.month()if h.dacha==S.year()and m>=6 and m<=8 then Hero.fx({mood=5,health=1})end
local f=h.staff
if not(f and(f.c or f.m))then return end
local home=h.home
local t=home and st.towns[home.town]if not t or not home.own then h.staff=nil;return S.note(L(-1586))end
for k,w in pairs{c=60,m=50}do
if f[k]then
local pay=Hero.pay(t,1)*w//100
if h.cash<pay then f[k]=nil;S.note(L(-1587))else S.pay('hero',{t.id,'folk'},pay,'staff')end
end
end
end)S.on('night',function()
local h=S.st and S.st.hero
local f=h and h.staff
if not f or h.dead or not h.home or h.town~=h.home.town then return end
if f.c and h.food<75 then Hero.fx({food=75-h.food,mood=1})end
if f.m then Hero.fx({clean=100-h.clean,energy=5})end
end)end
do
local S=Sim
local L,U,Hero,Town,W,K,A,Scene,P=S.L,S.U,S.Hero,S.Town,S.W,S.K,S.A,S.Scene,S.People
local scr=U.screens
local clamp,max,min=S.clamp,math.max,math.min
local Press={}S.Press=Press
local RATE=S.Story and S.Story.RATE or 40
local function T(v)return v and L(v[1],v[2])or''end
local function sums(s)return(s:gsub('%$(%d+)',function(n)return S.money(tonumber(n)*RATE)end))end
local function state()local st=S.st
local pr=st.press
if not pr then
pr={rng=(st.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=st.day+25,iss={}}st.press=pr
end
return pr
end
local function dice(n)local pr=state()pr.rng=(pr.rng*16807+11)%100003
return 1+pr.rng//7%n
end
local CAP=200
local WORDS=S.data(12921,0,5,{rub=1,name=2,far=3,months=4,papers=5})local function words(k)return WORDS:get(k)end
local GUESS='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function fillX(text,x)if not x then return text end
return(text:gsub('{(%a)}',function(c)
local v=x[c]if not v then return nil end
local o={}for i,p in ipairs(v)do o[i]=S.T(p)end
return(table.concat(o,' '):gsub('%s+$',''))end))end
local pend,pendSt,nextTag={},nil,nil
local function flush()local st=S.st
if pendSt~=st then pend,pendSt={},st end
if not st or#pend==0 then return end
local list=pend
pend={}local d=st.diary
if not d then d={};st.diary=d end
local cur,other={},{}for i,p in ipairs(list)do cur[i]=fillX(S.newsText(p[1]),p[1].x)end
local was=S.ru
for i,p in ipairs(list)do
local ru,en=was and cur[i]or p[1],was and p[1]or cur[i]local tag,dull=p[2],nil
if not tag then
tag=p[1][2]~=0 and'town'or'life'for rub,word,often in GUESS:gmatch('(%a+)=([^=;]+)=?(1?);')do
if cur[i]:find(word,1,true)then tag,dull=rub,often~=''and 1 or nil;break end
end
end
d[#d+1]={p[1][1],tag,ru,en,dull}end
if#d>CAP then
local out,third,plain={},#d//3,#d-CAP+20
for i=1,third do if d[i][5]then plain=plain-1 end end
for i=1,#d do
if i<=third and d[i][5]then
elseif plain>0 then plain=plain-1
else out[#out+1]=d[i]end
end
st.diary=out
end
end
function Press.line(e,ru)local k=ru and 3 or 4
local v=e[k]if type(v)=='table'then
local ok,s=false,nil
local here=(S.ru and true or false)==(ru and true or false)if here or S.bankMode=='line'then
local was=S.ru
S.ru=ru
ok,s=pcall(function()return fillX(S.newsText(v),v.x)end)S.ru=was
end
v=ok and s or e[7-k]end
return type(v)=='string'and v or''end
S.on('load',function(st)
if st.build==S.ver then return end
for _,e in ipairs(st.diary or{})do
if type(e[3])=='table'then e[3]=type(e[4])=='string'and e[4]or''end
if type(e[4])=='table'then e[4]=e[3]end
end
end)S.on('begin',function()if pendSt~=S.st then pend,pendSt,nextTag={},nil,nil end end)
S.on('load',function()pend,pendSt,nextTag={},nil,nil end)S.on('beforeSave',flush)local oldNews=S.news
function S.news(pair,town,...)local st=S.st
if not st then nextTag=nil;return end
local n=st.news
local top=n and n[1]oldNews(pair,town,...)local e=st.news and st.news[1]
if e and e~=top and st.hero then
if pendSt~=st then pend,pendSt={},st end
pend[#pend+1]={e,nextTag or false}if#pend>=40 then pcall(flush)end
end
nextTag=nil
end
function Press.note(tag,pair,town,...)nextTag=tag
S.news(pair,town,...)end
local function tell(tag,town,texts,parts,x)
local fmt,args={},{}for i,p in ipairs(texts)do args[i]=p;fmt[i]='{'..i..'}'end
local s=table.concat(fmt,' ')if parts and#parts>0 then
local out={}for _,p in ipairs(parts)do
if type(p)~='table'then out[#out+1]=p
elseif#args<9 then args[#args+1]=p[1];out[#out+1]='{'..#args..'}'..p[2]end
end
s=s..' ('..table.concat(out,', ')..')'end
local top=S.st.news[1]nextTag=tag
S.news({s,s},town,table.unpack(args))local e=S.st.news[1]if x and e and e~=top then e.x=x end
local shown={}for i,a in ipairs(args)do shown[i]=S.T(a)end
return fillX(S.F(s,table.unpack(shown)),x)
end
Press.tell=tell
local function friendHere(id)local best
for _,p in ipairs(S.st.hero.pp)do if p.town==id and(not best or p.rel>best.rel)then best=p end end
return best
end
local function applyFx(fx,t,parts)if not fx then return parts or{}end
local h=S.st.hero
parts=S.Self.apply(fx,{as={satiety='food',craft='_',town='_'},town=t,parts=parts,who=fx.trust and friendHere(t.id)or nil,pay='luck'})
if fx.craft and h.skill<40 then h.skill=h.skill+1;parts[#parts+1]={words('name').skill,' +1'}end
if fx.town then for _,p in ipairs(h.pp)do if p.town==t.id then p.rel=clamp(p.rel+fx.town,0,100)end end end
return parts
end
local function natPair(k)local N=S.W.NATIONS;return N[(k+S.st.seed)%#N+1]end
local function ownNat()local h=S.st.hero;return S.W.natOf(S.st.towns[h and h.town or 1])end
local function LAND(n,own)local nn=S.st.nn or 1
if nn<2 then return words('far')[n%4+1]end
local k=n%(nn-1)+1
if k>=(own or ownNat())then k=k+1 end
return natPair(k)end
local function hero()return S.st.hero end
local function jobHere(id)local j=hero().job;return j and j.town==id and j or nil end
local function fallIll(h)h.ill={sev=1,days=0,len=4+dice(4)}end
local KINDS=S.data(12926,0,17,{panic=1,grid=2,motors=3,air=4,television=5,research=6,influx=7,revolt=8,epidemic=9,harvest=10,strike=11,building=12,fair=13,flood=14,crisis=15,boom=16,war=17})Press.KINDS=KINDS
Press.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local waves={'grid','motors','air','television','research','influx','revolt','panic'}function Press.wave(kind)local e=S.Echo.era()if kind=='grid'then return S.year()>=1880 and e.i<=3 end
if kind=='motors'then return S.year()>=1900 and e.i<=4 end
if kind=='air'then return e.i>=2 and e.i<=5 end
if kind=='television'then return S.year()>=1950 end
return true
end
local FLOW={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local ILL={epidemic=10,flood=4}local WAGE={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local FOOD={harvest={150,125},war={125,125}}local CUT={influx=4,crisis=3,war=4}local function hits(ev,id)if ev.town~=0 then return ev.town==id end
local t=S.st.towns[id]return not ev.nat or not t or S.W.natOf(t)==ev.nat
end
local function events()local pr=S.st and S.st.press;return pr and pr.ev end
function Press.active(kind,id)local l=events()if not l then return end
for _,ev in ipairs(l)do if ev.k==kind and hits(ev,id)then return ev end end
end
local function whereOf(ev)return ev.town==0 and natPair(ev.nat or ownNat())or Town.pair(S.st.towns[ev.town])end
function Press.spawn(kind,id)local pr,k,h=state(),KINDS:get(kind),hero()local ev={k=kind,town=k.land and 0 or id,at=id,left=k.weeks,nat=k.land and S.W.natOf(S.st.towns[id])or nil}
pr.ev[#pr.ev+1]=ev
if k.o[1].sk or kind=='influx'then
pr.waves=pr.waves or{}pr.waves[kind]=S.st.day+(kind=='revolt'and 3360 or 672)end
if kind=='war'then pr.war=S.st.day end
Press.note('event',{'{1} · {2}.','{1} · {2}.'},0,k.t,whereOf(ev))if h and not h.dead and hits(ev,h.town)then
S.Bio.event(kind)local common=kind=='fair'or kind=='building'or kind=='harvest'if common then
pr.shown=pr.shown or{}if Scene.waiting()>0 or h.jail or h.army or(pr.shown[kind]or 0)>S.st.day then return ev end
pr.shown[kind]=S.st.day+(S.st.detail==1 and 672 or S.st.detail==3 and 56 or 196)
end
Scene.push('wev'..#k.o,{k=kind,town=k.land and h.town or id})end
return ev
end
local function optCan(o,h,t)local c=o.fx and o.fx.cash
if o.sp=='site'then
if h.did.site==S.st.day then return L(-468)end
if t.gov<c*RATE then return L(-1711)end
c=nil
end
if o.need and h.energy<o.need then return L(-1712)end
if c and c<0 and h.cash<-c*RATE then return L(-226)end
end
local function optRun(o,h,t,ev)local sp=o.sp
applyFx(o.fx,t)if o.sk then
local c={s={o.s,8},sk=o.sk,g=o.g,dom='work',d=12}
local r,n,parts=S.Check.roll(c,'wave'..o.sk..t.id)S.Check.learn(o.sk,3,'teacher')S.Rep.add(o.g,r>=0 and 6 or-2,true)if r>=0 then
S.Self.fame(t.id,3)if o.g=='gov'then S.Rep.add('workers',-3,true)elseif o.g=='workers'then S.Rep.add('biz',-2,true)end
if r==0 then S.Mind.change(h,5)end
else S.Mind.change(h,8)end
return S.Check.say(r,n,parts)elseif sp=='drivers'then S.Rep.add('workers',5,true);S.Rep.add('biz',-3,true)elseif sp=='welcome'then
local p=S.Memory.meet(t,20+dice(30))S.Self.mark('kind')if p then S.Memory.remember(p,'help');p.rel=35;return S.People.name(p)end
end
if o.guard and ev then ev.guard=true end
if o.ill then
if not h.ill and dice(100)<=o.ill then fallIll(h);return T(o.bad)end
return T(o.out)end
if sp=='site'then h.did.site=S.st.day
elseif sp=='flood'then if ev then ev.left=max(1,ev.left-3)end
elseif sp=='strike'then
local j=jobHere(t.id)
if not j then return end
j.due,j.out=0,S.st.day+7
if dice(100)<=60 and(j.plus or 0)<9*RATE then
j.plus=(j.plus or 0)+3*RATE
return sums(L(-1713))end
return L(-1714)
elseif sp=='wait'or sp=='vol'then
if Hero.age()>50 then return sp=='vol'and L(-1715)or nil end
if Scene.defs.draft then Scene.push('draft',{});return end
if sp=='vol'then return L(-1716)end
end
end
do
local function opt(a,n)local k=KINDS:get(a.k);return k and k.o[n]or{}end
local function town(a)return S.st.towns[a.town]or Hero.town()end
local O={}for n=1,3 do
O[n]={function(a)return sums(T(opt(a,n)[1]))end,function(a)return optRun(opt(a,n),hero(),town(a),Press.active(a.k,a.town))end,
can=function(a)return optCan(opt(a,n),hero(),town(a))end}end
local function title(a)local k,t=KINDS:get(a.k),S.st.towns[a.town];return T(k.t)..' · '..(k.land and T(natPair(S.W.natOf(t or Hero.town())))or t and Town.name(t)or'?')end
local function text(a)local k,t=KINDS:get(a.k),S.st.towns[a.town];return(T(k.x):gsub('{c}',t and Town.name(t)or'?'))..'\n\n'..T(k.e)end
for n=1,3 do
local o={}for q=1,n do o[q]=O[q]end
Scene.def('wev'..n,{t=title,x=text,o=o})end
end
local function rollEvent()local st,pr,h=S.st,state(),hero()local id=h.town
if dice(100)<=30 then id=dice(#st.towns)end
local t=st.towns[id]local pool={'epidemic','building','fair','fair','harvest'}
if S.hash(st.seed,st.day,id)%3==0 then
local kind=waves[S.hash(st.seed,st.day,112)%#waves+1]if Press.wave(kind)and(not pr.waves or(pr.waves[kind]or 0)<=st.day)then pool[#pool+1]=kind;pool[#pool+1]=kind end
end
if jobHere(id)and Town.pop(t)>=150 then pool[#pool+1]='strike'end
if W.around(t,'w')>0 then pool[#pool+1]='flood'end
if dice(12)==1 and st.day>=3*336 and not(pr.war and st.day-pr.war<15*336)then pool={'war'}end
if#pool>1 and dice(4)==1 then pool[#pool+1]='crisis';pool[#pool+1]='boom'end
for _=1,4 do
local kind=pool[dice(#pool)]
local busy=kind==pr.last
for _,ev in ipairs(pr.ev)do if hits(ev,id)and(ev.k==kind or KINDS:get(kind).land and KINDS:get(ev.k).land)then busy=true end end
if not busy then pr.last=kind;Press.spawn(kind,id);return end
end
end
local function pct(list,id,col)local l,v=events(),100
if not l or not l[1]then return v end
for _,ev in ipairs(l)do
local m=list[ev.k]if m and hits(ev,id)then v=v*(col and m[col]or m)//100 end
end
return v
end
for _,id in ipairs{'buy_food','meal','dine','clothes'}do
local a=A.by[id]local base=a and a.cost
if a and(type(base)=='number'and base>0 or type(base)=='function')then
local col=id=='buy_food'and 1 or 2
a.cost=function(t,i)local v=type(base)=='function'and base(t,i)or base
if not events()or not S.st.press.ev[1]then return v end
if id~='clothes'then v=v*pct(FOOD,t.id,col)//100 end
if Press.active('fair',t.id)then v=v*85//100 end
return v
end
end
end
local oldWage=Town.wage
function Town.wage(t,base)local v=oldWage(t,base)local l=events()if l and l[1]then v=v*pct(WAGE,t.id)//100 end
return v
end
local oldYield=Town.yield
function Town.yield(t,i)local y=oldYield(t,i)if y>0 and events()and events()[1]then
local k=Town.at(t,i)if k and k.cap>0 and Press.active('influx',t.id)then y=y*11//10
elseif k and k.cap==0 then
if Press.active('panic',t.id)or Press.active('crisis',t.id)or Press.active('revolt',t.id)then y=y*4//5 end
if Press.active('air',t.id)or Press.active('television',t.id)or k.cat=='shop'and Press.active('motors',t.id)then y=y*11//10 end
end
end
if y>0 and events()and Press.active('fair',t.id)then
local k=Town.at(t,i)if k and k.cap==0 then y=y*13//10 end
end
return y
end
local oldVac=Hero.vacancies
function Hero.vacancies(t)local out=oldVac(t)local l=events()if l and l[1]then
local c=Town.scan(t)if c.cutWeek~=c.vacWeek then
c.cutWeek=c.vacWeek
local nth
for _,ev in ipairs(l)do if CUT[ev.k]and hits(ev,t.id)then nth=min(nth or 9,CUT[ev.k])end end
if nth then for n=#out,1,-1 do if n%nth==0 then table.remove(out,n)end end end
end
end
return out
end
if A.by.apply then
local oldTest=A.by.apply.test
A.by.apply.test=function(h,t,i,x)
if events()and Press.active('strike',t.id)then return L(-1717)end
return oldTest and oldTest(h,t,i,x)end
end
local function weekEvents()
local st,pr,h=S.st,state(),hero()for n=#pr.ev,1,-1 do
local ev=pr.ev[n]ev.left=ev.left-1
local from,to,pm=(FLOW[ev.k]or''):match('(%a+) (%a+) (%d)')if from then
for id=ev.town==0 and 1 or ev.town,ev.town==0 and#st.towns or ev.town do
local t=st.towns[id]local sum=hits(ev,id)and(from=='world'and t[to]or t[from])//1000*tonumber(pm)or 0
if sum>0 then S.pay(from=='world'and'world'or{id,from},to=='world'and'world'or{id,to},sum,'event')end
end
end
if ev.left<=0 then
table.remove(pr.ev,n)if hits(ev,h.town)then Press.note('event',{'0Qs','0Qs'},0,KINDS:get(ev.k).t)end
end
end
local pl=pr.plan
if pl and st.day>=pl.day then
pr.plan=nil
local dup
for _,ev in ipairs(pr.ev)do if ev.k==pl.k and hits(ev,pl.town)then dup=true end end
if not dup and st.towns[pl.town]then Press.spawn(pl.k,pl.town)end
elseif st.day>=pr.next then
pr.next=st.day+18+dice(24)
rollEvent()end
end
local YEAR=S.data(12943,39,39,nil)local FACT=S.data(12982,44,44,nil)local YEARS='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local function yearNews(y)y=tostring(y);for i=1,#YEARS//4 do if YEARS:sub(i*4-3,i*4)==y then return i end end end
local KEEP=6
local function monthName(n)return S.cap(T(words('months')[(n-1)%12+1]))..' '..(n-1)//12 end
local function monthNo(day)return(S.st.y0+day//336)*12+day%336//28+1 end
local function paperName(t)return T(words('papers')[S.hash(S.st.seed,t.id,13)%6+1])end
local TPL=S.data(13026,52,52,nil)local OFF,CNT={0,0,18,32},{18,0,14,20}local SPAN={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local ADS=S.data(13078,8,8,nil)local DONE={'0U6','0U6'}local function currentNo(t)local d=S.st.day
local n=monthNo(d)if Town.has(t,'ads')then return n end
if Town.has(t,'mail')then return d%28>=(Town.pop(t)<150 and 4 or 1)and n or n-1 end
end
local function issue(n)for _,it in ipairs(state().iss)do if it.n==n then return it end end end
local function mayorOf(t)if S.Civic and S.Civic.mayor then return S.Civic.mayor(t)end
local r=S.hash(S.st.seed,t.id,77)return P.name({f=false,n=r%12+1,s=r//12%16+1})end
local function pick(rub,n,count,out)local ok,off={},OFF[rub]local y=(n-1)//12
for i=1,CNT[rub]do
local span=SPAN[off+i]if not span or y>=span//10000 and y<=span%10000 then ok[#ok+1]=i end
end
local seed,nt=S.st.seed,#S.st.towns
for j=1,count do
local i=ok[(S.hash(seed,rub*91,17)%#ok+n*3+j)%#ok+1]local a=S.hash(seed,n*11+rub*5+j,3)%nt+1
local b=S.hash(seed,n*13+rub*7+j,9)%nt+1
if b==a then b=b%nt+1 end
out[#out+1]={rub,'T',i,a,b,2+S.hash(seed,n*5+j,rub)%8}
end
end
local function compose(n,t)local st,pr,h=S.st,state(),hero()local a={}local cnt=0
for _,ev in ipairs(pr.ev)do
if cnt<2 then a[#a+1]={1,'E',ev.k,ev.town,ev.left,ev.nat};cnt=cnt+1 end
end
local pl=pr.plan
if pl and pl.day>st.day and cnt<2 then a[#a+1]={1,'F',pl.k,pl.town};cnt=cnt+1 end
local yn=yearNews((n-1)//12)if yn and cnt<3 then a[#a+1]={1,'Y',yn};cnt=cnt+1 end
pick(1,n,3-cnt,a)local f=h.fame and h.fame[t.id]or 0
if f>=40 then a[#a+1]={3,'H',t.id,f}else
local c=Town.scan(t)local w,_,j=Town.labour(t)a[#a+1]={3,'M',t.id,clamp(58-(c.shut*2+c.ruins*3)*40//max(1,#t.plots)+(t.gov>0 and 6 or-10)+(j>=w and 6 or-6),15,88)}
end
pick(3,n,2,a)pick(4,n,2,a)if n%4==0 then a[#a+1]={4,'G',S.hash(st.seed,n,5)%4+1,0,0}else a[#a+1]={4,'K',(n*17+st.seed%1000)%FACT.n+1}end
return a
end
local function addJobs(a,t)local st=S.st
local bad
for _,e in ipairs(Hero.leads(t,5))do
local q,best=st.towns[e.id],e.best
a[#a+1]={2,'J',e.id,Town.kindOf(q.plots[best.plot]),best.tier,S.Work.weekPay(st.hero,{town=q.id,plot=best.plot,tier=best.tier}),e.n,0,e.mins}end
for _,r in ipairs(W.roadsOf(t.id))do
local id=r[1]==t.id and r[2]or r[1]local q=st.towns[id]local w,_,j=Town.labour(q)
if not bad and w-j>w//10 then bad=id end
end
if bad then a[#a+1]={2,'D',bad}end
local uni,path=W.nearest(t.id,'study3')if uni and not Town.has(t,'study3')then a[#a+1]={2,'U',uni,path.mins}end
for _,e in ipairs(a)do
if e[2]=='G'then
local big,small,all=1,1,0
for id,q in ipairs(st.towns)do
local p=Town.pop(q)all=all+p
if p>Town.pop(st.towns[big])then big=id end
if p<Town.pop(st.towns[small])then small=id end
end
if e[3]==1 then e[4],e[5]=big,Town.pop(st.towns[big])elseif e[3]==2 then e[4],e[5]=small,Town.pop(st.towns[small])elseif e[3]==3 then e[5]=all end
end
end
end
for id,tag in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local a={id=id,cat='press',tag=tag,mins=10,cost=RATE,tire=0,from=0,to=S.DAY+1,name=tag=='ads'and{'0U7','0U7'}or{'0U8','0U8'},
test=function(h,t)local n=currentNo(t)if not n then return L(-1929)end
if issue(n)then
if n<monthNo(S.st.day)then return L(-1930)end
return L(-1931)
end
end,run=function(h,t)local pr,n=state(),currentNo(t)local it={n=n,a=compose(n,t),ad=(S.hash(S.st.seed,7,3)%ADS.n+n)%ADS.n+1,c=t.id}addJobs(it.a,t)for _,r in ipairs(S.st.reports or{})do
if monthNo(r.day)+1==n then table.insert(it.a,1,{1,'local',r})end
end
pr.iss[#pr.iss+1]=it
table.sort(pr.iss,function(x,y)return x.n<y.n end)while#pr.iss>KEEP do table.remove(pr.iss,1)end
Press.view=n
h.paper=S.st.day//7
return L(-1932)
end}A.list[#A.list+1]=a;A.by[id]=a
end
local function article(e)local st=S.st
local function nm(id)local t=st.towns[id or 0];return t and Town.name(t)or'?'end
local kind=e[2]if kind=='local'then
local r=e[3]return S.Legacy.article(r)elseif kind=='T'then
local it=e[3]<=CNT[e[1]]and TPL:get(OFF[e[1]]+e[3])
if not it then return'?',''end
local ta,tb=st.towns[e[4]],st.towns[e[5]]local na,nb=ta and S.W.natOf(ta)or ownNat(),tb and S.W.natOf(tb)local rep={a=nm(e[4]),b=nm(e[5]),m=ta and mayorOf(ta)or'?',n=tostring(e[6]),l=T(natPair(na)),k=T(nb and nb~=na and(S.st.nn or 1)>1 and natPair(nb)or LAND(e[4]+e[6],na))}
return(T(it[1]):gsub('{(%a)}',rep)),(T(it[2]):gsub('{(%a)}',rep))elseif kind=='E'or kind=='F'then
local k=KINDS:get(e[3])if not k then return'?',''end
local town=(e[4]or 0)>0 and e[4]or nil
local where=town and nm(town)or T(natPair(e[6]or ownNat()))if kind=='E'then return T(k.t)..' · '..where,T(k.e)..S.F(L(-1933),e[5]),town end
return L(-1934)..T(k.t)..' · '..where,L(-1935)..T(k.e),town
elseif kind=='Y'then
local y=YEAR:get(e[3])return L(-1936),y and T(y[2])or''
elseif kind=='J'then
local k=K.list[e[4]]return nm(e[3])..' · '..S.money(e[6])..L(-817),(e[9]and S.F(L(-1937),k and S.T(k.name)or'?',S.T(K.tier[e[5]].name),e[7],S.span(e[9]))
or S.F(L(-1938),k and S.T(k.name)or'?',S.T(K.tier[e[5]].name),e[7],e[8])),e[3]elseif kind=='D'then
return nm(e[3])..L(-1939),L(-1940)
elseif kind=='U'then
return L(-1941),S.F(L(-1942),nm(e[3]),S.span(e[4])),e[3]elseif kind=='M'then
local t=st.towns[e[3]]local s=e[4]
return L(-1943)..(t and mayorOf(t)or'?'),nm(e[3])..L(-1944)..clamp((s+5)//10,1,9)..L(-1945)..(s>=60 and L(-1946)or s>=45 and L(-1947)or L(-1948))
elseif kind=='H'then
return L(-1949),Hero.name()..L(-1950)..nm(e[3])..L(-1951)
elseif kind=='K'then
return L(-1952),T(FACT:get(e[3])or FACT:get(1))elseif kind=='G'then
local q=e[3]local s
if q==1 and e[4]>0 then s=S.F(L(-1953),nm(e[4]),e[5])
elseif q==2 and e[4]>0 then s=S.F(L(-1954),nm(e[4]),e[5])elseif q==3 and e[5]>0 then s=S.F(L(-1955),e[5])
else s=L(-1956)end
return L(-1952),s
end
return'?',''end
local DAILY=S.data(13086,72,72,nil)local NEED='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'Press.DAILY,Press.ADS=DAILY,ADS
local WORK={'0EQ','0EQ'}local function lifeTags(h,t,where,pr)local s={tire=not(h.ill and h.ill.sev>=2)}for n=1,6 do if h.cash>=n*RATE then s['c'..n]=true end end
if h.jail or h.prison then s.prison=true;return s end
local m=S.month()s[(m==12 or m<=2)and'winter'or m<=5 and'spring'or m<=8 and'summer'or'autumn']=true
if pr.town and pr.town~=t.id then s.road=true;return s end
s.town=true
local y,pop=S.year(),Town.pop(t)if y>=1975 or y>=1955 and Town.count(t,'block')>0 then s.modern=true elseif pop<1500 and y<1985 then s.old=true end
if y>=1958 and(s.modern or y>=1975)then s.tv=true end
if y>=1996 then s.net=true end
s[pop>=1500 and'city'or'small']=true
if h.job and h.job.town==t.id and S.weekday()<=5 then s.job=true end
if where=='home'then s.home=true elseif where=='street'then s.street=true end
local f=friendHere(t.id)
if f and f.rel>=35 then s.friend=true end
if h.ill then s.ill=true end
for i=1,#t.plots do
local p=t.plots[i]if p>>16&3==2 and p&63>0 and K.list[p&63].cap==0 then s.firm=true;break end
end
if h.mayor==t.id then s.mayor=true end
if h.cash<5*RATE then s.poor=true elseif h.cash>=400*RATE then s.rich=true end
return s
end
function Press.happen(where,forced)local pr,h,t=state(),hero(),Hero.town()local tags=lifeTags(h,t,where,pr)local i=forced
if not i then
local fit,k={},0
for need in NEED:gmatch('([^;]*);')do
k=k+1
local ok,own=true,false
for w in need:gmatch('%w+')do
if not tags[w]then ok=false end
if w~='town'and w~='tire'and not w:find('^c%d')then own=true end
end
for _,r in ipairs(pr.recent)do if r==k then ok=false end end
if ok then
fit[#fit+1]=k
if own then fit[#fit+1]=k end
end
end
if#fit==0 then return end
i=fit[dice(#fit)]end
local d=DAILY:get(i)if not d then return end
pr.recent[#pr.recent+1]=i
if#pr.recent>16 then table.remove(pr.recent,1)end
local f,j=friendHere(t.id),h.job
local jk=j and Town.at(S.st.towns[j.town],j.plot)local x={c={Town.pair(t)},f=f and{P.pairs(f)}or{{'0Vj','0Vj'}},w={jk and jk.name or WORK}}
return tell('case',h.town,{d[2]},applyFx(d[3],t),x)end
local function night(where)local st,h=S.st,hero()if not h or h.dead then return end
local pr=state()local n=monthNo(st.day)if n~=pr.mon then
pr.mon=n
if not pr.plan and dice(2)==1 then
local kinds={'fair','building','fair','flood','epidemic'}
local id=dice(3)>1 and h.town or dice(#st.towns)local kind=kinds[dice(#kinds)]if kind=='flood'and W.around(st.towns[id],'w')==0 then kind='fair'end
pr.plan={k=kind,town=id,day=st.day+12+dice(14)}end
end
local y=S.year()if not pr.y then pr.y=y
elseif pr.y~=y and S.month()>=3 then
pr.y=y
local i=yearNews(y)if i then Press.note('world',YEAR:get(i)[2],0)end
end
if pr.ev[1]and not h.ill then
local odds=0
for _,ev in ipairs(pr.ev)do
if ILL[ev.k]and hits(ev,h.town)then odds=odds+(ev.guard and ILL[ev.k]//2 or ILL[ev.k])end
end
if odds>0 then
if h.food<30 then odds=odds*2 end
if h.clean<20 then odds=odds*2 end
odds=odds*(8-Hero.q(6))//8
if dice(1000)<=odds then
fallIll(h)Press.note('body',{'0Vk','0Vk'},h.town)
end
end
end
local j=h.job
if j and j.out then if st.day<j.out then j.due=0 else j.out=nil end end
pr.gap=pr.gap-1
if pr.gap<=0 and dice(4)==1 then pr.gap=3;Press.happen(where)end
pr.town=h.town
end
S.on('night',night)S.on('week',function()local h=S.st and hero()if not h or h.dead then return end
weekEvents()local iss=state().iss
if iss[1]and iss[#iss].n>=monthNo(S.st.day)-1 then h.paper=S.st.day//7 end
end)if A.by.paper then
for n=#A.list,1,-1 do if A.list[n].id=='paper'then table.remove(A.list,n)end end
A.by.paper=nil
end
local tabRow=U.tabs
local function head(s)
local lines=U.wrap(s,20,446)return{'img',#lines*26+2,function(g,x,y)for i,l in ipairs(lines)do U.bold(x,y+(i-1)*26,l,20)end end}end
local function rule()return{'img',14,function(g,x,y,w)g:line(x-2,y+6,x+w+2,y+6)end}end
local jtab,jmon=1,nil
U.journalTabs=U.journalTabs or{}
local function chronicle(b)local d=S.st.diary or{}if#d==0 then b[#b+1]={'t',L(-2031)};return end
local months,at={},1
for i=#d,1,-1 do
local m=d[i][1]//28
if months[#months]~=m then months[#months+1]=m;if m==jmon then at=#months end end
end
local m=months[at]b[#b+1]={'img',46,function(g,x,y,w)if months[at+1]then
g:rect(x,y,64,38);U.chevron(x+32,y+19,true)U.hit(x,y,64,38,function()jmon=months[at+1];U.page=1 end)end
U.mid(x,w,y+6,monthName(monthNo(m*28)),22,true)if at>1 then
g:rect(x+w-64,y,64,38);U.chevron(x+w-32,y+19)
U.hit(x+w-64,y,64,38,function()jmon=months[at-1];U.page=1 end)end
end}local rub=words('rub')for i=#d,1,-1 do
local e=d[i]if e[1]//28==m then
local day=e[1]local when=string.format('%d.%02d.%d',day%28+1,day%336//28+1,S.st.y0+day//336)..' · '..T(rub[e[2]]or rub.life)
local lines=U.wrap(Press.line(e,S.ru),20,446)local tall=24+#lines*26
b[#b+1]={'img',tall+12,function(g,x,y,w)U.text(x,y,when,16)for k,l in ipairs(lines)do U.text(x,y+22+(k-1)*26,l,20)end
g:line(x-2,y+tall+5,x+w+2,y+tall+5)end}elseif e[1]//28<m then break end
end
end
local function papers(b)local iss=state().iss
if#iss==0 then b[#b+1]={'t',L(-2032)}end
for i=#iss,1,-1 do
local n=iss[i].n
b[#b+1]={'b',monthName(n),function()Press.view=n;U.go('press')end}b[#b+1]={'s',(article(iss[i].a[1]))}b[#b+1]={'gap',6}end
b[#b+1]={'b',L(-2033),function()Press.view=nil;U.go('press')end}end
scr.journal=function()
flush()local names,tabs={L(-2034),L(-2035)},{chronicle,papers}for _,e in ipairs(U.journalTabs)do names[#names+1]=S.T(e[1]);tabs[#tabs+1]=e[2]end
if jtab>#tabs then jtab=1 end
local b={{'h',L(-770)},tabRow(names,jtab,function(d)jtab=d end)}
tabs[jtab](b)return b
end
scr.events=function()local pr,h,t=state(),hero(),Hero.town()local b={{'h',L(-2036)}}for _,ev in ipairs(pr.ev)do
local k=KINDS:get(ev.k)local here=hits(ev,t.id)b[#b+1]=head(T(k.t)..' · '..T(whereOf(ev)))b[#b+1]={'t',T(k.e)}
b[#b+1]={'s',S.F(L(-2037),ev.left)..(here and''or' '..L(-2038))}if ev.k=='building'and here then
b[#b+1]={'b',sums(T(k.o[1][1])),function()optRun(k.o[1],h,t);S.note(L(-2039));S.save()end,nil,optCan(k.o[1],h,t)}
elseif not here and ev.town>0 then
b[#b+1]={'b',L(-2040),function()U.go('trip',ev.town)end}end
b[#b+1]=rule()end
if#pr.ev==0 then b[#b+1]={'t',L(-2041)}end
return b
end
U.dealsMore[#U.dealsMore+1]={{'0Vq','0Vq'},'events',function()local l=events();return l and l[1]~=nil end}
local ptab=1
local cover={}S.on('begin',function()cover={}end);S.on('load',function()cover={}end)scr.press=function()local st,pr,h,t=S.st,state(),hero(),Hero.town()local n=currentNo(t)local it=issue(Press.view or n or 0)if not it then
Press.view=nil
local b={{'h',paperName(t)},{'s',L(-2042)}}
if n then
if cover.n~=n or cover.t~=t.id or cover.st~=st or cover.ru~=S.ru then cover={n=n,t=t.id,st=st,ru=S.ru,s=(article(compose(n,t)[1]))}end
b[#b+1]=head(monthName(n))b[#b+1]={'t',L(-2043)..'«'..cover.s..'».'}b[#b+1]={'t',L(-2044)}
local a=A.by[Town.has(t,'ads')and'issue'or'issue2']b[#b+1]={'b',sums(L(-2045)),function()A.run(a)if h.dead then S.forget();U.home('dead')else ptab=1;S.save()end
end,S.span(a.mins),A.can(a)}else
b[#b+1]={'t',L(-2046)}
end
if#pr.iss>0 then
b[#b+1]={'b',L(-2047),function()Press.view=pr.iss[#pr.iss].n;ptab=1 end}end
return b
end
local b={{'h',paperName(st.towns[it.c]or t)..' · '..monthName(it.n)},tabRow({L(-2048),L(-2049),L(-2050),L(-2051)},ptab,function(d)ptab=d end)}
local any
for _,e in ipairs(it.a)do
if e[1]==ptab then
local title,body,go=article(e)any=true
b[#b+1]=head(title)b[#b+1]={'t',body}if go and go~=t.id and st.towns[go]then b[#b+1]={'b',L(-2040)..': '..Town.name(st.towns[go]),function()U.go('trip',go)end}end
b[#b+1]=rule()end
end
if ptab==4 then
local ad=ADS:get(it.ad)or ADS:get(1)b[#b+1]=head(L(-1591))b[#b+1]={'t',T(ad[1])}if it.done then b[#b+1]={'s',L(-2052)}elseif it.n~=n or it.c~=t.id then b[#b+1]={'s',L(-2053)}
else
b[#b+1]={'b',sums(T(ad[2])),function()st.min=st.min+ad[3]h.energy=max(0,h.energy-Hero.tire(ad[4]))it.done=true
local lucky=not ad[7]or dice(100)<=60
local fx=lucky and ad[5]or{cash=(ad[5].cash or 0)<0 and ad[5].cash or nil}S.note(tell('ad',h.town,{ad[1],ad[6]and(lucky and ad[6]or ad[7])or DONE},applyFx(fx,t)))
S.save()end,nil,h.energy<Hero.tire(ad[4])+5 and L(-1712)or(ad[5].cash or 0)<0 and h.cash<-ad[5].cash*RATE and L(-226)or st.min+ad[3]>S.DAY and L(-466)or nil}
end
elseif ptab==2 and not any then b[#b+1]={'t',L(-2054)}end
b[#b+1]={'gap',8}local at=1
for i,x in ipairs(pr.iss)do if x==it then at=i end end
local g={'g'}local function to(m,label)g[#g+1]={label or monthName(m),function()Press.view=m;U.page=1 end}end
if at>1 then to(pr.iss[at-1].n)end
if at<#pr.iss then to(pr.iss[at+1].n)elseif n and it.n<n then to(n,L(-2055))end
if#g>1 then b[#b+1]=g end
return b
end
U.dealsMore[#U.dealsMore+1]={{'0Vn','0Vn'},'press'}U.spotMore[#U.spotMore+1]=function(b,t,i)
if not Town.isOpen(t,i)then return end
local tags=Town.at(t,i).tags or''if tags:find('ads',1,true)or tags:find('mail',1,true)then
b[#b+1]={'b',L(-2056),function()Press.view=nil;U.go('press')end}end
end
end
do
local S=Sim
local L,K,W,Town,Hero,A,U,P,Scene=S.L,S.K,S.W,S.Town,S.Hero,S.A,S.U,S.People,S.Scene
local scr=U.screens
local clamp,max,min=S.clamp,math.max,math.min
local RATE=S.Story and S.Story.RATE or 40
local Tk={}S.Talk=Tk
local function T(v)return L(v[1],v[2])end
local function sums(s)return(s:gsub('%$(%d+)',function(n)return S.money(tonumber(n)*RATE)end))end
local C={}local function mem()local st=S.st
if not st.talk then st.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=st.day+90}end
return st.talk
end
local D=S.data(13158,0,62,{hello=1,work=2,town=3,gossip=4,complain=5,praise=6,bad=7,joke=8,laugh=9,silence=10,life1=11,life2=12,life3=13,life4=14,life5=15,ask1=16,ask2=17,ask3=18,ask4=19,ask5=20,ask6=21,ask7=22,ask8=23,ask9=24,ask10=25,ask11=26,ask12=27,ask13=28,ask14=29,ask15=30,ask16=31,ask17=32,ask18=33,ask19=34,ask20=35,ask21=36,ask22=37,req1=38,req2=39,req3=40,req4=41,req5=42,req6=43,trait=44,lesson=45,lunch=46,gave=47,gifts=48,topic=49,mood=50,p_money=51,p_home=52,p_alibi=53,p_wed=54,p_drink=55,p_blood=56,p_bet=57,p_fish=58,p_word=59,p_repay=60,p_late=61,look=62})local ASKC={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local LIKE={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local STEP={0,18,32,46,60}local ID={work=2,town=3,gossip=4,complain=5,praise=6,life=7}function Tk.tier(rel)if rel>=80 then return L(-2536)elseif rel>=55 then return L(-2537)elseif rel>=30 then return L(-2538)elseif rel>=12 then return L(-2539)end
return L(-2540)end
local function temper(p)return p.tr or S.hash(p.n or 1,p.s or 1,(p.f and 1 or 2)+(p.name and#p.name[1]or 0),29)%6+1 end
local function moodOf(p)local r=S.hash(S.st.seed,S.st.day,(p.n or 1)*31+(p.s or 1),77)%10+1;return r<=3 and 1 or r<=7 and 2 or r<=8 and 3 or 4 end
Tk.temper,Tk.moodOf=temper,moodOf
local function firstName(p)local a=P.pairs(p);return(T(a):match('^%S+'))or''end
local function ref(p,a)a=a or{};a.pf,a.pn,a.ps,a.nm=p.f and true or false,p.n or 1,p.s or 1,p.name and p.name[2]or nil;return a end
local function find(a)
for _,q in ipairs(S.st.hero.pp)do
if(q.f and true or false)==a.pf and(q.n or 1)==a.pn and(q.s or 1)==a.ps and(q.name and q.name[2]or nil)==a.nm then return q end
end
end
local function pairsOf(a)return P.pairs(find(a)or{f=a.pf,n=a.pn,s=a.ps})end
local function nameOf(a)local p=find(a);if p then return P.name(p)end;local x,y=pairsOf(a);return T(x)..' '..T(y)end
local function here(p)if p.town~=S.st.hero.town then return L(-727)end end
local function works(t,list)for id in list:gmatch('%a+')do if Town.count(t,id)>0 then return S.T(K.list[K.by[id]].name)end end
end
local function around(p)local h,t=S.st.hero,S.st.towns[p.town]local w,_,j=Town.labour(t)local m,pop,age,rel,job,min0=S.month(),Town.pop(t),p.age,p.rel,h.job,S.st.min
local x={h=h,t=t,m=m,winter=m==12 or m<=2,summer=m>=6 and m<=8,autumn=m>=9 and m<=11,spring=m>=3 and m<=5,
hot=m==7 or m==8,evening=min0>=720,morning=min0<300,job=job and true,idle=not job,mayor=h.mayor==t.id,ill=h.ill and true,tired=h.energy<30,rich=h.cash>=800*RATE,poor=h.cash<12*RATE,plant=works(t,'plant factory mine')and true,small=pop<150,large=pop>=1500,crisis=w-j>w//10,boom=j>w,
old=age>=50,young=age<32,friend=rel>=55,new=rel<15,warm=rel>=30,jail=h.traits and h.traits.record,elder=Hero.age()>=55,modern=S.year()>=1990,past=S.year()<1960,colleague=job and job.town==p.town and job.plot==p.work}x.cold=x.winter
for _,q in ipairs(h.pp)do if q.mate then x.family=true end end
x.alone=not x.family
local f=S.st.fam
x.kids=f and type(f.kids)=='table'and#f.kids>0
for i=1,#t.plots do
local q=t.plots[i]if q&63>0 and Town.ownerOf(q)==2 and K.list[q&63].jobs>0 then x.boss=true;break end
end
return x
end
local function mayor(t)local v=S.Civic and S.Civic.mayor and S.Civic.mayor(t)
if type(v)=='table'then v=(v.n or v.name)and P.name(v)or T(v)end
if type(v)~='string'or v==''then v=P.name({f=false,n=S.hash(S.st.seed,t.id,5)%12+1,s=S.hash(S.st.seed,t.id,6)%16+1})end
return(v:match('%S+$'))end
local function fill(v,p)local s=type(v)=='table'and sums(T(v))or v
local h,t=S.st.hero,S.st.towns[p.town]if s:find('{o}',1,true)then
local list={}for _,q in ipairs(h.pp)do if q~=p and q.town==p.town then list[#list+1]=q end end
local o=list[1]and list[S.hash(S.st.day,#s,p.n or 1)%#list+1]C.other=o
local name=o and firstName(o)or L(-2541)
s=s:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(a,b)return'{o} '..(o and o.f and b or a)end):gsub('{o}',function()return name end)end
s=s:gsub('{(%a)}',function(c)if c=='h'then return(Hero.name():match('^%S+'))elseif c=='n'then return P.name(p)elseif c=='c'then return Town.name(t)
elseif c=='m'then return mayor(t)elseif c=='r'then return p.work>0 and Town.isOpen(t,p.work)and S.T(Town.at(t,p.work).name)or L(-922)elseif c=='p'then return works(t,'plant factory mine')or''elseif c=='w'then
local r=W.roadsOf(t.id)local q=r[1]and r[S.hash(S.st.day,p.s or 1,3)%#r+1]
return q and Town.name(S.st.towns[q[1]==t.id and q[2]or q[1]])or L(-2542)end
end)return(s:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',h.sex==2 and'%2'or'%1'))end
Tk.fill=fill
local function pick(pool,id,p,x,tr)
local seen=id and mem().seen
local fit,any={},{}for i,q in ipairs(pool)do
local whole=type(q[1])=='table'local c,only=whole and q[2],whole and q[3]if not(c and not x[c])and not(only and only~=tr)then
local old=false
if seen then for _,s in ipairs(seen)do if s==id*100+i then old=true;break end end end
any[#any+1]=i
if not old then fit[#fit+1]=i;if c or only then fit[#fit+1]=i end end
end
end
local l=#fit>0 and fit or any
if#l==0 then return''end
local i=l[seen and S.rnd(#l)or S.hash(S.st.day,p.n or 1,p.s or 1,p.rel)%#l+1]if seen then
seen[#seen+1]=id*100+i
if#seen>60 then table.remove(seen,1)end
end
local q=pool[i]return fill(type(q[1])=='table'and q[1]or q,p)end
local function advice(p,x)local h,t=x.h,x.t
local l={}if h.ill then l[#l+1]=L(-2543)end
if h.mood<40 then l[#l+1]=L(-2544)end
if h.energy<30 then l[#l+1]=L(-2545)end
if not S.Hero.works(h)then l[#l+1]=L(-2546)end
if x.m>=9 and(h.dress or 0)==0 then l[#l+1]=L(-2547)end
if not h.home then l[#l+1]=L(-2548)end
if h.cash>600*RATE and not x.boss then l[#l+1]=L(-2549)end
if h.job and not h.hasRec then l[#l+1]=L(-2550)end
local far=Hero.rumour(t)if not far then local r=W.roadsOf(t.id)[1];far=r and S.st.towns[r[1]==t.id and r[2]or r[1]]end
if far then
local pay,made=S.money(Hero.pay(far,1)),works(far,'plant factory mine sawmill workshop')l[#l+1]=made and S.F(L(-2551),Town.name(far),pay,S.lower(made))
or S.F(L(-2552),Town.name(far),pay)end
if#l==0 then return L(-2141)end
return l[S.rnd(#l)]end
local function teachTop(p)return 35+(p.rel>=55 and 10 or 0)+(temper(p)==2 and 10 or 0)end
local function giftOf()local g=D:get('gifts');return g[C.gift or 1]or g[1]end
local function test(id)return function(h,t,i,p)if not p or not p.rel then return L(-2553)end
local no=here(p)if no then return no end
if id=='lesson'then
if p.work==0 or not Town.isOpen(t,p.work)then return L(-738)end
if p.rel<12 then return L(-735)end
if h.learnDay==S.st.day then return L(-2554)end
if h.skill>=teachTop(p)then return L(-2555)end
elseif id=='present'and S.st.day-(p.giftDay or-99)<7 then return L(-2556)end
end
end
local function run(id)return function(h,t,i,p)local day=S.st.day
if id=='lesson'then
h.learnDay=day
S.School.lesson(h,p)h.skill=min(teachTop(p),h.skill+(p.rel>=55 and 2 or 1))if p.last~=day then p.rel=clamp(p.rel+5,0,100);p.last=day end
return S.F(L(-2557),h.skill)..fill(D:get('lesson')[day%4+1],p)
elseif id=='present'then
local g,tr=giftOf(),temper(p)local like=g[3]:find(tostring(tr),1,true)and 2 or((C.gift or 1)+tr)%5==0 and 0 or 1
local n=like==0 and-2 or g[like==2 and 4 or 5]p.giftDay=day
p.rel=clamp(p.rel+n,0,100)if p.mate and p.love and n>0 then p.love=clamp(p.love+n//2,0,100)end
return fill(D:get('gave')[like+1],p)..' '..S.F(L(-2558),(n>0 and'+'or'')..n)end
return S.F(L(-730),P.name(p))end
end
local function act(id,name,t)t.id,t.cat,t.name,t.test,t.run=id,'people',name,test(id),run(id)
t.mins,t.cost,t.tire,t.from,t.to=t.mins or 0,t.cost or 0,t.tire or 0,0,S.DAY+1
A.list[#A.list+1]=t;A.by[id]=t
end
act('chat',{'0d-','0d-'},{mins=30,tire=3})act('lesson',{'0e0','0e0'},{mins=60,tire=7})act('present',{'0e1','0e1'},{tag='goods',mins=30,cost=function()return giftOf()[2]*RATE end})
function Tk.open(p)C.p,C.ru,C.said,C.note,C.ask,C.mode,C.other=p,S.ru,nil,nil,nil,nil,nil
C.line=pick(D:get('hello'),nil,p,around(p))if(p.rel or 0)<40 and not p.kin then
for _,l in ipairs(D:get('look'))do if S.Self.is(l[1])then C.said=fill(l[2],p);break end end
end
end
local function effects(fx,p)local h,t=S.st.hero,S.st.towns[p.town]S.Self.apply(fx,{as={satiety='food',craft='_'},why='tired',town=t,who=p,pay='gift'})if fx.craft and h.skill<30 then h.skill=h.skill+1 end
end
local function question(p,x)local seen,l=mem().seen,{}
for i=1,22 do
local c=ASKC[i]if not c or x[c]then
local old=false
for _,s in ipairs(seen)do old=old or s==2000+i end
if not old then l[#l+1]=i end
end
end
if#l==0 then return end
local i=l[S.rnd(#l)]seen[#seen+1]=2000+i
if#seen>60 then table.remove(seen,1)end
C.ask,C.askText=i,fill(D:get('ask'..i)[1],p)
end
function Tk.say(p,topic)local st=S.st
local first=p.last~=st.day
local before=p.rel
local ok,why=A.run(A.by[first and'talk'or'chat'],nil,p)S.said=nil
C.said,C.note,C.ask,C.other=nil,nil,nil,nil
if not ok then C.line=why;return false end
local got=p.rel-before
p.rel=before
local tr,md=temper(p),moodOf(p)local like=LIKE[topic]:byte(tr)-48
if p.topic==topic and like>0 then like=like-1 end
p.topic=topic
if topic=='complain'and md==4 then like=3 elseif md==4 and like>1 then like=like-1 elseif md==1 and like==1 then like=2 end
local base,mood=like==0 and-2 or 1+like*3,5
local x=around(p)if topic=='joke'then
local fun=S.rnd(100)<=50+Hero.q(5)*6+like*9
C.said=pick(D:get('joke'),7,p,x)C.line=pick(D:get(fun and'laugh'or'silence'),fun and 8 or 9,p,x)base=fun and 6+like*2 or(md==4 or like==1)and-2 or 1
mood=fun and 10 or-3
elseif topic=='life'then
local n=p.known or 0
if n<5 and before>=STEP[n+1]and(like>0 or before>=25)then
local set=D:get('life'..n+1)p.known=n+1
C.line=fill(set[S.hash(p.n or 1,p.s or 1,40+n)%#set+1],p)base=9
elseif n>=5 then C.line=L(-2562);base=4
else C.line=pick(D:get('bad').life,15,p,x);base=n==0 and 1 or 2 end
mood=4
elseif topic=='advice'then C.line=advice(p,x);mood=3
elseif like==0 then C.line=pick(D:get('bad')[topic],ID[topic]+8,p,x);mood=-1
else
C.line=pick(D:get(topic),ID[topic],p,x,tr)if topic=='complain'then mood=6 end
end
Hero.fx({mood=first and mood-4 or mood>0 and mood//2 or mood})if base<0 then p.rel=clamp(before+base,0,100)elseif first then p.rel=clamp(before+max(1,(base+got-4)*S.Self.lean()//100),0,100)else C.note=L(-2563)end
if topic=='gossip'and like>0 and C.other and S.rnd(8)==1 then
local o=C.other
o.rel=max(0,o.rel-3)C.said=S.F(L(-2564),firstName(o))end
C.other=nil
if S.rnd(5)<=2 and p.askDay~=st.day then p.askDay=st.day;question(p,x)end
return true
end
function Tk.answer(p,k)local q=C.ask and D:get('ask'..C.ask)local a=q and q[2][k]if not a then return false end
local h,fx=S.st.hero,a[4]if fx and(fx.cash or 0)<0 and h.cash<-fx.cash*RATE then C.note=L(-226);return false end
local n,tr=a[2],tostring(temper(p))if a[5]and a[5]:find(tr,1,true)then n=n+3 end
if a[6]and a[6]:find(tr,1,true)then n=n-4 end
p.rel=clamp(p.rel+n,0,100)if fx then effects(fx,p)end
C.said,C.note,C.ask=nil,nil,nil
C.line=fill(a[3],p)..' '..S.F(L(-2558),(n>0 and'+'or'')..n)
return true
end
local function deed(id,p,lunch)local ok,text=A.run(A.by[id],nil,p)S.said=nil
C.said,C.note,C.ask=nil,nil,nil
if S.st.hero.dead then S.forget();U.home('dead');return end
C.line=ok and lunch and T(D:get('lunch')[S.st.day%4+1])or text
if ok and id=='stay'then S.save();S.said=text;U.home('hero')end
return ok
end
local function card(p)return{'img',142,function(g,x,y)local md=moodOf(p)U.round(x-8,y,116,132)if S.Face then S.Face.who(g,x-5,y+7,1.1,p,md==1 and 1 or md==4 and 2 or nil)end
local cx,cw=x+118,330
local name=P.name(p)if U.width(name,22)<=cw then U.bold(cx,y-2,name,22)else U.bold(cx,y,U.wrap(name,18,cw)[1],18)end
U.text(cx,y+28,Tk.tier(p.rel),18)local n=p.rel..'/100'U.text(cx+cw-U.width(n,17),y+29,n,17)g:rect(cx,y+54,cw,12)if p.rel>0 then U.fill(cx+2,y+56,(cw-4)*clamp(p.rel,0,100)//100,8)end
local who=(p.kin==1 and L(-2565)or p.kin==2 and L(-2566)or T(D:get('trait')[temper(p)]))..S.F(L(-2567),p.age)
U.text(cx,y+72,U.wrap(who,17,cw)[1],17)U.text(cx,y+95,L(-2568)..T(D:get('mood')[md]),17)U.text(cx,y+117,S.F(L(-2569),p.known or 0),16)end}end
local function terms(a)local out={}local cost=A.costOf(a,Hero.town(),0)
if A.start(a)>S.st.min then out[#out+1]=L(-785)..S.clock(A.start(a))end
if a.mins>0 then out[#out+1]=S.span(a.mins)end
if cost>0 then out[#out+1]=S.money(cost)end
return#out>0 and table.concat(out,' · ')or nil
end
local function gone(p)if type(p)=='table'and p.rel then for _,q in ipairs(S.st.hero.pp)do if q==p then return end end end
return{{'h',L(-988)},{'t',L(-2570)},{'b',L(-771),function()U.back()end}}end
local function notNow(b)b[#b+1]={'b',L(-2571),function()C.mode=nil end};return b end
scr.people=function()local h,t=S.st.hero,Hero.town()local b={{'h',L(-988)}}if#h.pp==0 then b[#b+1]={'t',L(-2572)}end
for _,p in ipairs(h.pp)do
b[#b+1]={'b',P.name(p),function()U.go('person',p)end,(p.town~=t.id and Town.name(S.st.towns[p.town])..' · 'or'')..Tk.tier(p.rel)..' · '..p.rel}end
local m=S.st.talk
if m and#m.owed>0 then
b[#b+1]={'gap',6}for _,o in ipairs(m.owed)do b[#b+1]={'r',L(-2573),nameOf(o)..': '..S.money(o.full)}end
end
b[#b+1]={'s',L(-2574)}return b
end
scr.person=function(p)local b=gone(p)if b then return b end
b={card(p)}if S.said then b[#b+1]={'note',S.said}end
b[#b+1]={'t',P.about(p)}
b[#b+1]={'b',L(-2575),function()Tk.open(p);U.go('talk',p)end,nil,here(p)}for id in('treat stay repay letter'):gmatch('%a+')do
local a=A.by[id]local no,kind=A.can(a,nil,p)if not no or kind~='other'then
b[#b+1]={'b',S.T(a.name),function()
local ok=A.run(a,nil,p)if S.st.hero.dead then S.forget();U.home('dead')elseif ok and id=='stay'then S.save();U.home('hero')end
end,terms(a),no}end
end
for _,fn in ipairs(U.personMore)do fn(b,p)end
return b
end
scr.talk=function(p)local b=gone(p)if b then return b end
if C.p~=p or C.ru~=S.ru then Tk.open(p)end
local h=S.st.hero
b={card(p)}if C.said then b[#b+1]={'s',C.said}end
if C.line and C.line~=''then b[#b+1]={'t',C.line}end
if C.note then b[#b+1]={'s',C.note}end
if C.ask then
b[#b+1]={'gap',6}b[#b+1]={'t',C.askText}for k,a in ipairs(D:get('ask'..C.ask)[2])do b[#b+1]={'b',sums(T(a[1])),function()Tk.answer(p,k)end}end
b[#b+1]={'b',L(-2576),function()C.ask,C.note=nil,nil end}return b
end
if C.mode=='gift'then
b[#b+1]={'s',L(-2577)}if not Town.has(Hero.town(),'goods')then
b[#b+1]={'t',L(-2578)}
else
for k,g in ipairs(D:get('gifts'))do
C.gift=k
b[#b+1]={'b',T(g[1]),function()C.gift=k;if deed('present',p)then C.mode=nil end end,S.money(g[2]*RATE),(A.can(A.by.present,nil,p))}end
end
return notNow(b)end
if C.mode=='help'then
b[#b+1]={'s',L(-2579)}
for id in('tip stay borrow'):gmatch('%a+')do
local a=A.by[id]b[#b+1]={'b',S.T(a.name),function()deed(id,p)end,terms(a),(A.can(a,nil,p))}end
local no=S.st.day-(p.helpDay or-99)<14 and L(-2580)
or h.hasRec and L(-2581)or nil
b[#b+1]={'b',L(-2582),function()p.helpDay=S.st.day;h.hasRec=true
S.news({'0eN','0eN'},0,P.pairs(p))
C.said,C.note=nil,nil
C.line=L(-2584)end,nil,no}return notNow(b)end
b[#b+1]={'s',S.F(L(-2585),S.span(A.by[p.last~=S.st.day and'talk'or'chat'].mins))}
local g={'g'}for _,q in ipairs(D:get('topic'))do g[#g+1]={T(q[2]),function()Tk.say(p,q[1])end}end
b[#b+1]=g
local function mode(m)return function()C.mode,C.said,C.note=m,nil,nil end end
g={'g',{L(-2560),function()deed('lesson',p)end},
{L(-2586),function()deed('treat',p,true)end},{L(-2587),mode('gift')}}if p.rel>=55 then g[#g+1]={L(-2588),mode('help')}end
b[#b+1]=g
return b
end
local FULL={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}
local PART={4,-2,8,-3,-4,5}local function half(a)return a.tpl==1 and max(4*RATE,a.amt*4//10)or a.tpl==2 and 10*RATE or a.tpl==3 and a.amt+8*RATE or a.tpl==6 and 14*RATE or 0 end
local function reqText(v,a)return(T(v):gsub('{h}',function()return(Hero.name():match('^%S+'))end):gsub('{a}',function()return S.money(a.amt)end):gsub('{b}',function()return S.money(half(a))end))end
local function owe(p,a,back,kind,days)local m=mem()m.owed[#m.owed+1]=ref(p,{amt=back,full=a.amt or back,due=S.st.day+days,town=p.town,k=kind})end
local function reqDo(a,i)local p,h=find(a),S.st.hero
if not p then return end
local t,n=a.tpl,a.amt
local x,y=P.pairs(p)
if i==3 then
S.Memory.remember(p,'refuse')p.rel=max(0,p.rel-(t==6 and 20 or 18))S.news({'0eT','0eT'},0,x,y)return
elseif i==2 then
if t==4 then Hero.fx({energy=-16,mood=-3})elseif t==5 then Hero.fx({mood=-4})else S.pay('hero',{p.town,'folk'},half(a),'gift')end
S.Memory.remember(p,'help')p.rel=clamp(p.rel+PART[t],0,100)return
end
local f=FULL[t]if t<=2 then
S.pay('hero',{p.town,'folk'},n,'loan')owe(p,a,t==1 and((p.rel>=72 or S.rnd(100)<=75)and n or n//2)or S.rnd(100)<=80 and n or n*6//10,1,14)elseif t<=4 then S.pay('hero',{p.town,'biz'},n,'gift')
elseif t==5 then
if h.job and h.job.due>=n then h.job.due=h.job.due-n else S.pay('hero',{p.town,'biz'},min(h.cash,n),'gift')end
else h.hasRec=nil end
Hero.fx({energy=f[2],mood=f[3],health=t==3 and-4 or 0},'tired')S.Memory.remember(p,t<=2 and'loan'or'help')S.Self.deed('kind')
p.rel=clamp(p.rel+f[1],0,100)p.last=S.st.day
local done=D:get('req'..t)[4]S.news(done,0,x,y,S.money(n))return S.F(T(done),T(x),T(y),S.money(n))end
local function reqCan(a,i)local h,n,t=S.st.hero,a.amt,a.tpl
if i==1 then
if not(t<=2 and h.cash>=n or t==3 and h.cash>=n and h.energy>=30 and h.health>25 or t==4 and h.cash>=n and h.energy>=26
or t==5 and h.energy>=24 and(h.cash>=n or h.job and h.job.due>=n)or t==6)then
return L(-2590)end
elseif i==2 and not(t==4 and h.energy>=18 or t==5 or t~=4 and h.cash>=half(a))then
return L(-2591)end
end
local function palText(v,a)local s=sums(T(v))s=s:gsub('{n}',function()return nameOf(a)end):gsub('{m}',function()return S.money(a.v or 0)end)
return(s:gsub('{([^{}|]*)|([^{}|]*)}',a.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',S.st.hero.sex==2 and'%2'or'%1'))end
local function nearer(p,n)p.rel=clamp(p.rel+(n>0 and p.rel>60 and max(1,n*(105-p.rel)//45)or n),0,100)if n>0 then p.last=S.st.day end
return n>=8 and L(-2592)or n<=-8 and L(-2593)or''end
local function receive(town,n)n=min(n,max(0,S.st.towns[town].folk))if n>0 then S.pay({town,'folk'},'hero',n,'loan')end
return n
end
local function palDo(a,i)local p,h=find(a),S.st.hero
local page=D:get('p_'..tostring(a.k))if not p or not page then return end
local q,town=page[i+2],p.town
local v=(a.v or 0)*(q.part or 100)//100
if q.part and v<1 then v=1 end
if(q.pay or q.bet)and h.cash<v then S.note(S.F(L(-256),S.money(v)));return false end
local s,good,n,tail=q.x,true,0,''if q.poor then s=h.cash<q.poor*RATE and q.x or q.y end
if q.pay then
S.pay('hero',{town,q.pay},v,q.why)if q.owe then owe(p,{amt=v},v,2,250+S.rnd(400))end
end
if q.try then good=S.rnd(100)<=clamp(q.try[2]+30+Hero.q(q.try[1])*8,8,93)
elseif q.chance then good=S.rnd(100)<=q.chance end
if q.ok then s=good and q.ok or q.bad end
if q.bet then
S.pay('hero',{town,'biz'},v,'gift')local r=S.rnd(100)n=r<=30 and v*3 or r<=55 and v or 0
if n>0 then S.pay(S.st.towns[town].biz>=n and{town,'biz'}or'world','hero',n,'gift')end
s=r<=30 and q.ok or r<=55 and q.even or q.bad
end
if q.get then n=receive(town,a.v*q.get//100)end
if q.late then n=receive(town,a.v*(S.rnd(100)<=55 and 7 or 2)//10)end
if q.fine and not good then
local fine=min(h.cash,clamp(h.cash//50,20*RATE,3000*RATE))if fine>0 then S.pay('hero',{town,'gov'},fine,'fine');tail=' '..S.F(L(-2594),S.money(fine))end
end
if q.energy or q.health then Hero.fx({energy=q.energy,health=q.health and-min(-q.health,max(0,h.health-10))},'tired')end
if q.stock and good then h.stock=h.stock+q.stock end
if q.jobless=='any'or q.jobless and not good then p.work=0 end
if q.badcl and not good then nearer(p,q.badcl)end
local text=S.F(palText(s,a),S.money(n))..tail
if q.die and good then
S.news({'0BL','0BL'},0,P.pairs(p))local pp=h.pp
for k=#pp,1,-1 do if pp[k]==p then table.remove(pp,k)end end
end
if q.mood then Hero.fx({mood=(2*q.mood-(q.st or 0))//2})end
return text..(q.cl and nearer(p,q.cl)or'')end
local function three(label,can,go)local o={}for i=1,3 do o[i]={function(a)return label(a,i)end,function(a)return go(a,i)end,can=can and function(a)return can(a,i)end}end
return o
end
Scene.def('tk_req',{t={'0eZ','0eZ'},who=find,
x=function(a)local p=find(a)if not p then return L(-2596)end
local r=D:get('req'..a.tpl)return Tk.tier(p.rel)..', '..p.rel..'/100. '..reqText(r[5][a.v or 0]or r[1],a)
end,o=three(function(a,i)if i==3 then return S.F(L(-2597),a.tpl==6 and 20 or 18)end
return reqText(D:get('req'..a.tpl)[i+1],a)end,reqCan,reqDo)})Scene.def('tk_pal',{who=find,t=function(a)local page=D:get('p_'..tostring(a.k));return page and T(page[1])or''end,
x=function(a)local page=D:get('p_'..tostring(a.k));return page and palText(page[2],a)or''end,o=three(function(a,i)local page=D:get('p_'..tostring(a.k));return page and palText(page[i+2][1],a)or L(-1058)end,nil,palDo)})local function palPage(p,m)
local h,can=S.st.hero,{}local age=Hero.age()local function add(k,n,top)if k~=m.palLast and(m.used[k]or 0)<(top or 2)then for _=1,n do can[#can+1]=k end end end
add('fish',2,3);add('drink',1);add('blood',1,1);add('alibi',age<50 and 2 or 1,1)if h.home and h.home.town==h.town then add('home',1,1)end
local owes=false
for _,o in ipairs(m.owed)do if o.k==2 and find(o)==p then owes=true end end
if not owes then add('money',3)end
if not p.wed and age>=22 and age<50 then add('wed',3,1)end
if h.cash>=60*RATE then add('bet',2,1)end
if h.cash>=2000*RATE or age>=35 then add('word',1,3)end
return can[1]and S.Self.choose(can,'pal')end
local SUM={money=1215,bet=1540,blood=625}S.on('week',function()local st,h=S.st,S.st.hero
if not h or h.dead or Scene.waiting()>0 then return end
local m=mem()if st.day-m.reqDay>=(st.detail==1 and 104 or st.detail==3 and 28 or 56)and S.rnd(100)<=22 then
local c={}for _,p in ipairs(h.pp)do
if not p.kin and p.town==h.town and p.rel>=32 and st.day-(p.reqDay or-99)>=56 then c[#c+1]=p end
end
if c[1]then
local p=c[S.rnd(#c)]local pool={1,2,3,4}if h.job then pool[#pool+1]=5 end
if h.hasRec then pool[#pool+1]=6 end
local tpl=S.Self.choose(pool,'req')
if tpl==m.reqTpl then tpl=pool[1]==tpl and pool[2]or pool[1]end
local amt=tpl==1 and(24+S.rnd(5)*6)*RATE or tpl==2 and 30*RATE or tpl==3 and 10*RATE or tpl==4 and 8*RATE
or tpl==5 and max(40,Hero.pay(st.towns[h.job.town],h.job.tier,h.job.plot)//6)or 16*RATE
if Scene.push('tk_req',ref(p,{tpl=tpl,amt=amt,v=S.rnd(#D:get('req'..tpl)[5]+1)-1}))then
m.reqDay,m.reqTpl,p.reqDay=st.day,tpl,st.day
return
end
end
end
if st.day>=m.palNext then
local c={}for _,p in ipairs(h.pp)do if not p.kin and not p.mate and p.town==h.town and p.rel>=55 then c[#c+1]=p end end
if c[1]then
local p=c[S.rnd(#c)]local k=palPage(p,m)local s=k and SUM[k]
if k and Scene.push('tk_pal',ref(p,{k=k,v=s and max(s%100*RATE,min(h.cash//100*(s//100),20000*RATE))or nil}))then
m.used[k]=(m.used[k]or 0)+1;m.palLast=k
if k=='wed'then p.wed=S.year()end
m.palNext=st.day+120+S.rnd(200)end
end
end
end)S.on('night',function()
local st,h=S.st,S.st.hero
if not h or h.dead then return end
for _,p in ipairs(h.pp)do
if p.rel>=55 and not p.fr then
p.fr=true
if not p.kin then S.news({'0ec','0ec'},0,P.pairs(p))end
elseif p.fr and p.rel<45 then p.fr=nil end
end
local m=st.talk
if not m then return end
for i=#m.owed,1,-1 do
local o=m.owed[i]if st.day>=o.due then
local p=find(o)if not p then table.remove(m.owed,i)elseif o.k==2 then
if Scene.push('tk_pal',ref(p,{k=S.rnd(100)<=61+p.rel//5 and'repay'or'late',v=o.amt}))then table.remove(m.owed,i)end
else
local x,y=P.pairs(p)local n=receive(o.town,o.amt)if n<o.full then S.news({'0ed','0ed'},0,x,y,S.money(n),S.money(o.full))else S.news({'0ee','0ee'},0,x,y,S.money(n))end
table.remove(m.owed,i)end
end
end
end)end
do
local S=Sim
local L,Hero,Town,K,Scene,P=S.L,S.Hero,S.Town,S.K,S.Scene,S.People
local clamp,max,min=S.clamp,math.max,math.min
local RATE=S.Story and S.Story.RATE or 40
local Days={}S.Days=Days
local function hero()return S.st.hero end
local function pct(n)return S.rnd(100)<=clamp(n,5,95)end
local ODD={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла'}local function cases(n,fem)if not S.ru or ODD[n]then return ODD[n]or n,ODD[n]or n end
local s=n:match('^(.*)а$')if s then
local hard=not(s:match('г$')or s:match('к$')or s:match('х$')or s:match('ж$')or s:match('ш$')or s:match('ч$')or s:match('щ$'))
return s..(hard and'ы'or'и'),s..'у'end
s=n:match('^(.*)я$')if s then return s..'и',s..'ю'end
if fem then return n,n end
s=n:match('^(.*)й$')or n:match('^(.*)ь$')if s then return s..'я',s..'я'end
return n..'а',n..'а'end
local function say(v,a)local s=type(v)=='table'and S.T(v)or L(v)
if not s:find('[{<$]')then return s end
if s:find('{',1,true)then
local name=a and(a.n or a.name)and(P.name(a):match('^%S+'))or''local gen,acc=cases(name,a and a.f)local t=S.st.towns[hero().town]s=s:gsub('{([ngvc])}',function(k)return k=='n'and name or k=='g'and gen or k=='v'and acc or Town.name(t)end)
local fem=a and a.f
s=s:gsub('{([^{}|]*)|([^{}|]*)}',function(x,y)return fem and y or x end)end
if s:find('<',1,true)then
local fem=hero().sex==2
s=s:gsub('<([^<>|]*)|([^<>|]*)>',function(x,y)return fem and y or x end)end
return(s:gsub('%$(%d+)',function(n)return S.money(tonumber(n)*RATE)end))
end
local function person(a)if not(a.n or a.name)then return end
for _,p in ipairs(hero().pp)do
if a.name then if p.name and p.name[2]==a.name[2]then return p end
elseif not p.name and p.n==a.n and p.s==a.s and p.f==a.f then return p end
end
end
local function cold(a)local p=person(a);if p then p.vq=S.st.day end end
local function boss()local job=hero().job
if not job then return end
local t=S.st.towns[job.town]local k=Town.at(t,job.plot)return{t.id,k and k.pub and'gov'or'biz'},Hero.pay(t,job.tier,job.plot),t
end
local function bonus(v)local acct,pay,t=boss()if not acct then return 0 end
local n=min(max(2*RATE,pay*v//100),max(0,t[acct[2]]))if n>0 then S.pay(acct,'hero',n,'bonus')end
return n
end
local function fine(v)local acct,pay=boss()if not acct then return 0 end
local n=min(hero().cash,max(2*RATE,pay*v//100))if n>0 then S.pay('hero',acct,n,'fine')end
return n
end
local atWork=false
local function fxs(fx,a)local h,st=hero(),S.st
local out=S.Self.apply(fx,{as={satiety='food',tr='trust',raise='_raise'},why=atWork and'work'or'ill',who=fx.tr and person(a)or nil,meds=1})local tail={}if fx.mins then st.min=min(S.DAY,st.min+fx.mins);out[#out+1]=S.span(fx.mins)end
if fx.bonus then
local n=bonus(fx.bonus)if n>0 then tail[#tail+1]=L(-2601)..S.money(n)..'.'end
end
if fx.raise then
local n=bonus(fx.raise*12)if n>0 then tail[#tail+1]=L(-2602)..S.money(n)..'.'end
end
if fx.fine then
local n=fine(fx.fine)if n>0 then tail[#tail+1]=L(-2603)..S.money(n)..'.'end
end
local skl=fx.skl or fx.craft and fx.craft[2]if skl then
local top=h.job and fx.skl and max(h.skill,K.tier[h.job.tier].top)or 100
local n=min(top,h.skill+(skl+1)//2)-h.skill
if n>0 then h.skill=h.skill+n;tail[#tail+1]=L(-2604)..n..'.'end
end
if fx.hurt then
Hero.fx({health=-min(10,max(0,h.health-15))},'work')if not h.ill then h.ill={sev=1,days=0,len=5}end
tail[#tail+1]=L(-2605)
end
if fx.cold then cold(a)end
if fx.miss and h.job then h.job.miss=h.job.miss+fx.miss;tail[#tail+1]=L(-2606)end
if fx.sack and h.job then
Hero.lose({'0el','0el'})
tail[#tail+1]=L(-2607)end
local s=S.Self.words(out)if#tail>0 then s=s..(s~=''and' 'or'')..table.concat(tail,' ')end
return s
end
local function tell(fx,a,text)local s=fxs(fx,a)
if not text then return s end
return(text:gsub('^ ',''))..(s~=''and'\n'..s or'')end
local function short(n)n=n*RATE
if hero().cash<n then return S.F(L(-256),S.money(n))end
end
local PAGES=S.data(13220,0,89,{d_cow=1,d_hail=2,d_change=3,d_queue=4,d_press=5,d_plan=6,d_night=7,d_hen=8,d_dunce=9,d_mother=10,d_case=11,d_rumor=12,d_penny=13,d_rider=14,d_road=15,d_salt=16,d_wire=17,d_sweep=18,d_strike=19,d_invent=20,d_cat=21,d_wallet=22,d_lot=23,d_photo=24,d_noise=25,d_old=26,d_class=27,q_circus=28,q_petard=29,q_twin=30,q_flat=31,q_bees=32,q_piano=33,q_chess=34,q_ring=35,q_vote=36,q_ladder=37,q_film=38,q_swap=39,q_frost=40,q_heat=41,q_goat=42,q_ghost=43,q_match=44,q_debtor=45,q_lamp=46,q_lost=47,q_stamp=48,q_guard=49,q_string=50,q_find=51,q_defend=52,hd_newyear=53,hd_thaw=54,hd_labour=55,hd_fires=56,hd_fair=57,hd_memory=58,v_quarrel=59,v_peace=60,h_leak=61,h_mice=62,h_wall=63,h_orchard=64,h_guests=65,s_blind=66,s_lame=67,s_deaf=68,s_rich=69,s_ball=70,s_bread=71,s_shoes=72,s_papers=73,s_record=74,s_trusted=75,s_fence=76,s_seat=77,s_vet=78,s_scar=79,s_famous=80,s_notor=81,s_letters=82,s_lecture=83,s_woman=84,s_young=85,s_kids=86,s_spouse=87,s_owed=88,s_night=89})local VIL=S.data(13309,10,10,nil)local ROAD=S.data(13319,7,7,nil)local SPECIAL={function(a)S.pay('hero','world',25*RATE,'scene')if pct(42+Hero.q(4)*8)then
S.pay('world','hero',160*RATE,'scene')return say(L(-3342),a)..'\n'..fxs({fame=5},a)
end
return L(-3343)end,function()S.pay('hero','world',2*RATE,'scene')local r=S.rnd(1000)local n=r<=2 and 1000 or r<=30 and 60 or r<=180 and 5 or 0
if n>0 then S.pay('world','hero',n*RATE,'scene')end
return n==0 and L(-3344)or n>=1000 and L(-3345)..' (+'..S.money(n*RATE)..')'or L(-3346)..S.money(n*RATE)..'.'
end,function(a)return tell({cash=3+hero().skill//5+S.rnd(4),energy=-16,fame=3},a,L(-3347))end,}local function outcome(e,a)if e.special then return SPECIAL[e.special](a)end
if e.pick then local c=e[S.rnd(e.pick)];return tell(c[1],a,say(c[2],a))end
local c=Days.spec(e)if not c then return fxs(e,a)end
local res,n,parts=S.Check.roll(c,(a.id or'?')..(e.try or e.luck or 0))local ok=res>=0
local fx=ok and e[1]or e[2]if res~=1 then
local c2={}for k,v in pairs(fx or{})do c2[k]=v end
fx=c2
if res==2 then fx.mood=(fx.mood or 0)+6 elseif res==0 then fx.energy=(fx.energy or 0)-10;fx.mood=(fx.mood or 0)-3
else fx.health=(fx.health or 0)-3 end
end
return tell(fx,a,say(ok and e[3]or e[4],a))..'\n'..S.Check.say(res,n,parts)end
function Days.spec(e)if e.luck then return{s={6},d=50-e.luck,dom='money'}elseif e.try==0 then return{sk='job',d=-10,dom='work'}elseif e.also then return{s={e.try,e.also},d=-5,dom=e.try==1 and'phys'or e.try==5 and'social'or'mind'}
elseif e.try then return{s={e.try},d=-5,dom=e.try==1 and'phys'or e.try==5 and'social'or'mind'}end
end
local function pageOf(id)local c,n=id:byte(1),tonumber(id:match('%d+'))if c==118 and n then
local v=VIL:get(n)if not v then return end
local b=id:sub(-1)=='b'return{t=v[1],x=v[b and 4 or 2],o=v[b and 5 or 3]}
elseif c==114 and n then
local e=ROAD:get(n)return e and{t={'0qK','0qK'},x=e[1],o={e[2],e[3]}}end
return PAGES:get(id)end
local function run(d,o,a)local fx=o[2]atWork=a.w or false
local tail=fx and outcome(fx,a)or''local said=o[3]and say(o[3],a)or''local text=said..(said~=''and tail~=''and'\n'or'')..tail
if text==''then text=L(-3349)end
local t,label=d.t,o[1]if a.n or a.name or S.T(label):find('[{<$]')then S.news({'{1}.','{1}.'},hero().town,{t[1],t[2]})else S.news({'{1}: {2}.','{1}: {2}.'},hero().town,{t[1],t[2]},{label[1],label[2]})end
return text
end
local function cur()local q=S.st.scenes;local e=q and q[1];return e and e.a end
Scene.def('day',setmetatable({t=function(a)local d=pageOf(a.id);return d and S.T(d.t)or''end,x=function(a)local d=pageOf(a.id)if not d then return''end
local s=say(d.x,a)
local m=d.more
if m then s=s..'\n'..say(m[(S.year()+#a.id)%#m+1],a)end
return s
end,who=function(a)return person(a)end,},{__index=function(_,k)if k~='o'then return end
local a=cur()local d=a and a.id and pageOf(a.id)if not d then return end
local out={}for i,o in ipairs(d.o)do
local need=o.need or(o[2]and not o[2].try and not o[2].luck and(o[2].cash or 0)<0 and-o[2].cash)local c=o[2]and Days.spec(o[2])out[i]={mark=o.mark,function(x)local l=say(o[1],x);return c and l..' · '..S.Check.word((S.Check.odds(c)))or l end,function(x)return run(d,o,x)end,can=need and function()return short(need)end or nil}
end
return out
end}))local PLANT,SELL,COOK,HEAL,TEACH={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}local TRADE={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=PLANT,plant=PLANT,sawmill=PLANT,
mine={'d_press','q_find'},market=SELL,shop=SELL,store={'d_change','d_queue','d_penny'},tavern=COOK,cafe=COOK,restaurant=COOK,bank={'d_penny'},hospital=HEAL,clinic=HEAL,school=TEACH,college=TEACH,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},
townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local LO={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}local HI={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}
local WORK={'d_strike','d_invent'}local STREET={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor',
'q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat','s_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}
local HOLIDAYS={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}Days.TRADE,Days.STREET,Days.WORK,Days.HOLIDAYS=TRADE,STREET,WORK,HOLIDAYS
local NVIL=10
Days.page=pageOf
local function clocks()
local st=S.st
local d=st.days
if not d then
local day=st.day
d={n=day+12,v=day+20,h=day+30,r=day+3,last=day-9,u=0}st.days=d
end
st.seen=st.seen or{}return d
end
local function fits(id,gap,tier)local at=S.st.seen[id]if at and S.st.day-at<=gap then return false end
if tier and(tier<(LO[id]or 1)or tier>(HI[id]or 4))then return false end
if id=='q_frost'or id=='s_night'then return S.winter()end
if id=='q_heat'then local m=S.month();return m>=6 and m<=8 end
return id~='q_film'or S.year()>=1910
end
local function walk(want)local h,st=hero(),S.st
local job,sum=h.job,0
if job then
local k=Town.at(st.towns[job.town],job.plot)
local l=k and TRADE[k.id]if l then
for _,id in ipairs(l)do
if fits(id,400,job.tier)then sum=sum+500;if want and sum>=want then return id,true end end
end
end
if st.day-job.since>=56 then
for _,id in ipairs(WORK)do if fits(id,900)then sum=sum+100;if want and sum>=want then return id,true end end end
end
end
for _,id in ipairs(STREET)do if fits(id,900)then sum=sum+S.Self.weight(S.Self.AFF:get(id));if want and sum>=want then return id end end end
return not want and sum or nil
end
local function push(id,a,d)a.id=id
if not Scene.push('day',a)then return false end
S.st.seen[id]=S.st.day
d.last=S.st.day
return true
end
local function people(d)local h,st=hero(),S.st
local n=#h.pp
if n==0 then return end
local dice
for i=1,n do
local p=h.pp[(st.day+i)%n+1]if p.town==h.town and not p.kin then
local id
local s=p.vs or 0
if p.vq then
if st.day-p.vq>=21 then id='v_peace'end
elseif s==0 and p.rel>=30 then
if not p.vi then
local k=S.hash(st.seed,p.n or 1,p.s or 1,707)%NVIL
for j=0,NVIL-1 do if d.u>>(k+j)%NVIL&1==0 then k=(k+j)%NVIL;break end end
p.vi=k+1
end
id='v'..p.vi..'a'elseif s==1 and p.rel>=60 then id='v'..p.vi..'b'elseif s>=1 and p.rel>=45 then
dice=dice or S.rnd(60)if dice==1 then id,dice='v_quarrel',2 end
end
if id and push(id,{f=p.f,n=p.n,s=p.s,name=p.name},d)then
if id=='v_peace'then p.vq=nil
elseif id~='v_quarrel'then p.vs=s+1;d.u=d.u|1<<p.vi-1 end
d.v=st.day+(st.detail==1 and 56 or st.detail==3 and 14 or 28)+S.rnd(14)
return true
end
end
end
end
local function atHome(d)local h,st=hero(),S.st
local home=h.home
local list={}if home and home.own and S.House then return end
if home and home.town==h.town and(home.own or home.kin)then
local t=st.towns[home.town]local k,p=Town.at(t,home.plot)
list[1],list[2]='h_mice','h_wall'if Town.condOf(p)<=7 then list[#list+1]='h_leak';list[#list+1]='h_leak'end
local m=S.month()if k and k.garden and(m==8 or m==9)then list[#list+1]='h_orchard';list[#list+1]='h_orchard'end
end
if h.cash>=600*RATE then list[#list+1]='h_guests'end
if#list==0 or S.rnd(3)>1 then return end
local id=S.Self.choose(list)if id and id~=d.hl and push(id,{},d)then
d.hl=id
d.h=st.day+35+S.rnd(30)return true
end
end
S.on('night',function()local st=S.st
local h=st and st.hero
if not h or h.dead or h.health<=0 then return end
local d=clocks()
local day=st.day
local m,dm=S.month(),day%28+1
for holiday,e in ipairs(HOLIDAYS)do
if e[1]==m and e[2]==dm then
local period=st.detail==1 and 6 or st.detail==3 and 1 or 2
if not(h.jail or h.army)and Scene.waiting()==0 and(S.year()+holiday)%period==0 then push(e[3],{},d)end
return
end
end
if h.ill and h.ill.sev==2 or h.health<20 or h.jail or h.army or Scene.waiting()>0 or day-d.last<3 then return end
if day-h.day0<12 then return end
if day%7==0 then
if day>=d.v and people(d)then return end
if day>=d.h and atHome(d)then return end
end
if day<d.n or h.inc and day-(h.inc.day or-10)<3 then return end
local sum=walk()if sum>0 then
local id,work=walk(S.rnd(sum))if id then push(id,{w=work or nil},d)end
end
d.n=day+(st.detail==1 and 46 or st.detail==3 and 10 or 32)+S.rnd(14)end)local go=S.A and S.A.by.go
if go then
local old=go.run
go.run=function(h,t,i,x)local text=old(h,t,i,x)
local mode=x and x.mode and x.mode.id
if(mode=='foot'or mode=='cart')and not h.dead and not(h.jail or h.army)and Scene.waiting()==0 then
local d=clocks()local day=S.st.day
if day>=d.r and day-d.last>=2 and day-h.day0>=12 then
local id=mode=='foot'and S.rnd(4)or 4+S.rnd(3)
if id==d.rl then id=mode=='foot'and id%4+1 or 5+(id-4)%3 end
if push('r'..id,{},d)then d.rl=id end
d.r=day+5+S.rnd(9)end
end
return text
end
end
end
do
local S=Sim
local L,K,Town,Hero,A,U,P,Scene=S.L,S.K,S.Town,S.Hero,S.A,S.U,S.People,S.Scene
local scr=U.screens
local clamp,min,max=S.clamp,math.min,math.max
local RATE=S.Story and S.Story.RATE or 40
local sums=S.Story and S.Story.sums or function(s)return s end
local Fam={}S.Family=Fam
local function T(v)return L(v[1],v[2])end
local function hero()return S.st.hero end
local function F()local st=S.st
local f=st.fam
if not f then f={kids={},gap=st.day+20,gen=1};st.fam=f end
return f
end
local function mate()for _,p in ipairs(hero().pp)do if p.mate then return p end end end
local function kin(n)for _,p in ipairs(hero().pp)do if p.kin==n then return p end end end
local function kidAge(k)return(S.st.day-k.b)//336 end
Fam.kidAge=kidAge
local function homeHere()local h=hero();return h.home and h.home.town==h.town end
local function together(q)local h=hero();return q and q.mate>=2 and h.home and h.home.town==q.town or false end
local function first(p)return P.name(p):match('^%S+')end
local tmp={s=1}local function kidName(k)tmp.f,tmp.n=k.f,k.n;return first(tmp)end
local function kidPair(k)tmp.f,tmp.n=k.f,k.n;return(P.pairs(tmp))end
local function signed(n)return(n>0 and'+'or'')..n end
local function workPlot(t,r)local list={}for i=1,#t.plots do if Town.isOpen(t,i)and Town.at(t,i).jobs>0 then list[#list+1]=i end end
return#list>0 and list[r%#list+1]or 0
end
local function netOf(t,gross)local TL=S.Towns
if not(TL and TL.ntax)then return gross end
return gross-gross*TL.tax(t)//100-(TL.stateAcc(t)and gross*TL.ntax(t)//100 or 0)end
local function earn(t,plot,gross)if gross<=0 or not Town.isOpen(t,plot)then return 0 end
local acc=Town.at(t,plot).pub and'gov'or'biz'if t[acc]<gross then return 0 end
S.pay({t.id,acc},'hero',gross,'family')local TL=S.Towns
if TL and TL.ntax then
S.pay('hero',{t.id,'gov'},gross*TL.tax(t)//100,'tax')local sa=TL.stateAcc(t)if sa then S.pay('hero',sa,gross*TL.ntax(t)//100,'state')end
end
return netOf(t,gross)end
local function kidWork(h,k)
local a=kidAge(k)if k.away or a<16 or k.sch or(k.edu or 1)>=3 and a<=21 then k.work=nil;return 0 end
local t=S.st.towns[h.home and h.home.town or h.town]if not(k.work and k.wt==t.id and Town.isOpen(t,k.work))then k.work,k.wt=workPlot(t,k.b+S.st.day//336),t.id end
if k.work==0 then k.work=nil;return 0 end
return Town.wage(t,K.tier[(k.lv or 0)>=50 and 2 or 1].pay)end
local function short(n)if hero().cash<n then return S.F(L(-256),S.money(n))end end
local function spend(n,town,gov)local no=short(n)if no then S.note(no);return false end
S.pay('hero',{town or hero().town,gov and'gov'or'biz'},n,'family')return true
end
local function gain(n)local t=Hero.town()S.pay(t.folk>=n and{t.id,'folk'}or'world','hero',n,'family')end
local function spendTime(mins)local st=S.st
if st.min+mins>S.DAY then return L(-466)end
end
local function lookOfPerson(p)if not p.look then p.look=S.Face.random(p.f and 2 or 1,(p.n or 1)*977+(p.s or 1)*131+(p.f and 7 or 0))end
return p.look
end
local function lookOf(k)if not k.look then
local h,Fc=hero(),S.Face
local seed=k.n*131+k.b%9973+(k.f and 7 or 0)local c=Fc.parse(Fc.random(k.f and 2 or 1,seed))
if not k.ad then
local a=Fc.parse(h.look or Fc.random(h.sex,5+(h.n or 1)))local q=mate()local b=q and Fc.parse(lookOfPerson(q))or Fc.parse(Fc.random(k.f and 2 or 1,seed+5))for _,j in ipairs{1,3,4,5,6,7,11}do c[j]=S.hash(seed,60+j)%2==0 and a[j]or b[j]end
end
c[8],c[10]=1,1
k.look=table.concat(c,'.')end
return k.look
end
local function mateStats(p)local out={}for j=1,6 do out[j]=2+S.hash(p.n or 1,p.s or 1,j,5)%5 end
return out
end
local CHS={{'0qM','0qM'},{'0qN','0qN'},{'0qO','0qO'},
{'0qP','0qP'},{'0qQ','0qQ'},{'0qR','0qR'}}local function fit(k)if not k.st then
local a=hero().stats or{}
local q=not k.ad and mate()local b=q and mateStats(q)local seed=k.n*31+k.b%997
k.st={}for j=1,6 do
local mine=k.ad and 2+S.hash(seed,j,4)%5 or a[j]or 4
local other=b and b[j]or 2+S.hash(seed,j,3)%5
k.st[j]=clamp((mine+other+1)//2+S.hash(seed,j,7)%3-1,1,7)end
k.ch=S.hash(seed,11)%6+1
end
k.up=k.up or{0,0,0,0,0,0}return k
end
local function lift(k,j)fit(k);if k.st[j]<7 and k.up[j]<2 then k.st[j],k.up[j]=k.st[j]+1,k.up[j]+1;return true end end
Fam.kidName,Fam.age,Fam.lift,Fam.mate=kidName,kidAge,lift,mate
local function kidOf(a)local f=S.st.fam;return f and f.kids[a.k or 0]end
local function near(a,n)local k=kidOf(a);if k then k.bond=clamp(k.bond+n,0,100)end end
local function try(j,base)return S.rnd(100)<=base+30+Hero.q(j)*8 end
local ODD={['Пётр']='Петра',['Отец']='Отца'}local function cases(n,fem)if not S.ru or ODD[n]then return ODD[n]or n,ODD[n]or n end
local s=n:match('^(.*)а$')if s then
local hard=not(s:match('г$')or s:match('к$')or s:match('х$')or s:match('ж$')or s:match('ш$')or s:match('ч$')or s:match('щ$'))return s..(hard and'ы'or'и'),s..'у'end
s=n:match('^(.*)ья$')if s then return s..'ьи',s..'ью'end
s=n:match('^(.*)я$')
if s then return s..'и',s..'ю'end
if fem then return n,n end
s=n:match('^(.*)й$')or n:match('^(.*)ь$')if s then return s..'я',s..'я'end
return n..'а',n..'а'end
local function nameOf(a)if a.who then return first(a.who)end
if a.k then local k=kidOf(a);return k and kidName(k)or''end
if a.nm then tmp.f,tmp.n=a.f,a.nm;return first(tmp)end
if a.kin then return a.kin==1 and L(-3356)or L(-2566)end
if a.p then local q=mate();return q and first(q)or''end
return''end
local function raw(x)return(tostring(x or''):gsub('%%','%%%%'))end
local function say(v,a)local s=type(v)=='table'and sums(T(v))or v
local n=nameOf(a)local gen,acc=cases(n,a.f)local t=S.st.towns[a.c or hero().town]s=s:gsub('{n}',raw(n)):gsub('{g}',raw(gen)):gsub('{v}',raw(acc)):gsub('{c}',t and raw(Town.name(t))or'?'):gsub('{m}',raw(a.v and S.money(a.v)or a.m))
if S.ru and a.kin then
for _,k in ipairs{'Отец','Мама','Отца','Маму','Мамы'}do s=s:gsub('([%a\128-\255,] )'..k..'%f[^%w\128-\255]',function(b)return b..S.lower(k)end)end
end
s=s:gsub('{([^{}|]*)|([^{}|]*)}',a.f and'%2'or'%1')return(s:gsub('<([^<>|]*)|([^<>|]*)>',hero().sex==2 and'%2'or'%1'))
end
local function apply(fx,a,notes)local h=hero()if fx.cash and fx.cash<0 and not spend(-fx.cash*RATE,a.c)then return false end
if fx.cash and fx.cash>0 then gain(fx.cash*RATE)end
S.Self.apply(fx,{as={cash='_',craft='_'}})if fx.love then
local q=mate()if q then q.love=clamp(q.love+fx.love,0,100);notes[#notes+1]=L(-3357)..signed(fx.love)..'.'end
end
local k=kidOf(a)if k then
if fx.bond then k.bond=clamp(k.bond+fx.bond,0,100);notes[#notes+1]=kidName(k)..L(-3358)..signed(fx.bond)..'.'end
if fx.kidedu then k.edu=max(k.edu or 1,fx.kidedu)end
if fx.away then k.away,k.sch,k.tut=true,nil,nil end
end
if fx.craft and h.skill<60 then h.skill=min(60,h.skill+fx.craft[2])end
return true
end
local function costOf(op,a)local c=op.cost;if type(c)=='function'then c=c(a)end;return c end
local function page(id,t,x,opts,d)d=d or{}local o={}for i,op in ipairs(opts)do
local eff,said,extra=op[2],op[3],op[4]
if type(said)=='table'and said[1]==nil then extra,said=said,nil end
if type(eff)=='table'and eff[1]~=nil then said,eff=eff,nil end
o[i]={function(a)local s=type(op[1])=='function'and op[1](a)or say(op[1],a)local c=op.shown and costOf(op,a)return c and s..' · '..S.money(c)or s
end,function(a)local h,notes=hero(),{}local c=costOf(op,a)if c and not spend(c,a.c,op.gov)then return false end
local out
if type(eff)=='function'then
out=eff(h,a,notes)if out==false then return false end
elseif eff and not apply(eff,a,notes)then return false end
if extra then apply(extra,a,notes)end
out=out or said
local s=out and say(out,a)or''if#notes>0 then s=s..' '..table.concat(notes,' ')end
if not d.quiet and not T(t):find('{',1,true)then S.news({'{1}.','{1}.'},0,t)end
return s
end,can=function(a)local c=costOf(op,a)or type(eff)=='table'and eff.cash and eff.cash<0 and-eff.cash*RATE
return op.can and op.can(a)or c and short(c)or nil
end}end
Scene.def('f_'..id,{t=function(a)return say(t,a)end,x=function(a)return say(x,a)end,o=o,who=d.who})end
local function waits(id,a)for _,e in ipairs(S.st.scenes or{})do if e.id==id and(not a or e.a.k==a.k and e.a.kin==a.kin)then return true end end
end
local function push(id,a)id='f_'..id
if waits(id,a)then return false end
return Scene.push(id,a)end
local function free()return Scene.waiting()==0 end
local function whoMate()return mate()end
local function whoKid(a)local k,h=kidOf(a),hero()return k and{look=lookOf(k),age=kidAge(k),f=k.f,n=k.n,s=h.s or h.fam or 1}
end
local function whoKin(a)return kin(a.kin)end
local function leave(pair)local st,f,q=S.st,F(),mate()if not q then return end
S.news(pair,0,P.pairs(q))q.mate,q.love,q.seen,q.eve,q.gift,q.asked=nil,nil,nil,nil,nil,nil
q.rel=min(q.rel,25)f.m,f.want=nil,nil
if q.f then f.due=nil end
local sc=st.scenes
if sc then for i=#sc,2,-1 do if sc[i].a.p then table.remove(sc,i)end end end
end
local function courtOdds(p)return 40+p.rel//2+Hero.q(5)*6-((hero().traits or{}).scar and 8 or 0)end
function Fam.canCourt(p)local age=Hero.age()return not mate()and not p.kin and p.rel>=45 and age>=18 and p.age>=17 and math.abs(p.age-age)<=20
end
local function court(p)local st,h=S.st,hero()if not Fam.canCourt(p)or not spend(4*RATE)then return end
st.min=st.min+120
p.last=st.day
if S.rnd(100)>courtOdds(p)then
p.rel=clamp(p.rel-4,0,100)Hero.fx({mood=-6})S.note(say({'0qV','0qV'},{who=p,f=p.f}))
return
end
p.mate,p.love,p.seen=1,35,st.day
if p.rel<50 then p.rel=50 end
lookOfPerson(p)F().m=true
S.news({'0qW','0qW'},0,P.pairs(p))push('love_first',{p=1,f=p.f})S.save()end
U.personMore[#U.personMore+1]=function(b,p)
if p.mate then b[#b+1]={'b',L(-975),U.link('family')};return end
if not Fam.canCourt(p)then return end
local h=hero()local no=p.town~=h.town and L(-727)or p.last==S.st.day and L(-729)
or spendTime(120)or short(4*RATE)local odds=courtOdds(p)b[#b+1]={'s',odds>=85 and L(-3361)or odds>=65 and L(-3362)
or L(-3363)}b[#b+1]={'b',L(-3364),function()court(p)end,S.span(120)..' · '..S.money(4*RATE),no or nil}
end
local function freeName(fem,from)local f=F()for i=0,11 do
local n,used=(from+i-1)%12+1,false
for _,k in ipairs(f.kids)do used=used or(k.n==n and(k.f and true or false)==(fem and true or false))end
if not used then return n end
end
return(from-1)%12+1
end
local addKid
function Fam.kid(fem,years,n)return addKid(fem,years,n)end
addKid=function(fem,years,n,adopted)local st,f=S.st,F()local k={n=n,f=fem and true or false,b=st.day-years*336,bond=years>0 and 35 or 60,done=years,edu=1,ad=adopted or nil}f.kids[#f.kids+1]=k
f.due,f.want=nil,nil
lookOf(k);fit(k)S.news({'0qb','0qb'},0,kidPair(k))
return k
end
local function cure(a,chance)local p=kin(a.kin)if p then p.sick=S.rnd(100)>chance or nil end
end
local function noMeds()if not Town.has(Hero.town(),'medicine')then return L(-461)end
end
local MATE={who=whoMate}
page('love_first',{'0qc','0qc'},{'0qd','0qd'},{
{{'0qe','0qe'},{love=8,mood=14,stress=-10},{'0qf','0qf'}},{{'0qg','0qg'},{love=12,stress=-6},{'0qh','0qh'}},
{{'0qi','0qi'},{love=10,mood=16},{'0qj','0qj'}}},MATE)local function wed(feast)return function(h,a,notes)local q=mate()
if not q then return end
q.mate=3
S.Archive.keep(3,q)S.news({'0qk','0qk'},0,P.pairs(q))if feast then
for _,c in ipairs(h.pp)do if c.town==h.town and c~=q then c.rel=clamp(c.rel+6,0,100)end end
apply({mood=25,stress=-20,fame=10,love=18},a,notes)
else apply({mood=18,stress=-12,love=14},a,notes)end
end
end
page('wedding',{'0ql','0ql'},{'0qm','0qm'},{
{{'0qn','0qn'},wed(true),{'0qo','0qo'},cost=40*RATE},
{{'0qp','0qp'},wed(false),{'0qq','0qq'},cost=5*RATE,gov=true},
{{'0qr','0qr'},{love=-8},{'0qs','0qs'}}},{who=whoMate,quiet=true})page('quarrel_money',{'0qt','0qt'},{'0qu','0qu'},{
{{'0qv','0qv'},{love=7,stress=4,craft={11,1}},{'0qw','0qw'}},{{'0qx','0qx'},{cash=-10,love=10},{'0qy','0qy'}},
{{'0qz','0qz'},{love=-14,stress=-4,mood=-8},{'0q+','0q+'}}},MATE)page('quarrel_time',{'0q-','0q-'},{'0r0','0r0'},{
{{'0r1','0r1'},{love=14,stress=-10,energy=10},{'0r2','0r2'}},{{'0r3','0r3'},{love=2,stress=3},{'0r4','0r4'}},
{{'0r5','0r5'},{love=-12,mood=-5},{'0r6','0r6'}}},MATE)page('partner_ill',{'0r7','0r7'},{'0r8','0r8'},{
{{'0r9','0r9'},{love=12},{'0rA','0rA'},cost=9*RATE,gov=true},{{'0rB','0rB'},{energy=-28,stress=8,love=15,craft={12,1}},{'0rC','0rC'}},
{{'0rD','0rD'},{love=-15,mood=-6},{'0rE','0rE'}}},MATE)page('partner_offer',{'0rF','0rF'},{'0rG','0rG'},{
{{'0rH','0rH'},function(h,a,notes)S.pay('world','hero',26*RATE,'family');apply({love=4,stress=8},a,notes)end,{'0rI','0rI'}},
{{'0rJ','0rJ'},{love=8,mood=6},{'0rK','0rK'}},{{'0rL','0rL'},function(h,a,notes)S.pay('world','hero',14*RATE,'family');apply({love=-7},a,notes)end,{'0rM','0rM'}}},MATE)
page('partner_day',{'0rN','0rN'},{'0rO','0rO'},{
{{'0rP','0rP'},{cash=-7,love=14,mood=10},{'0rQ','0rQ'}},{{'0rR','0rR'},{love=5,mood=4},{'0rS','0rS'}},
{{'0rT','0rT'},{love=-6,mood=3},{'0rU','0rU'}}},MATE)page('leaving',{'0rV','0rV'},{'0rW','0rW'},{
{{'0rX','0rX'},function(h,a)local q=mate()if q and S.rnd(100)<=60+Hero.q(5)*8 then q.love=32;q.seen=S.st.day;return{'0rY','0rY'}end
local s=say({'0rZ','0rZ'},a)leave({'0ra','0ra'});Hero.fx({mood=-34})
return s
end},{{'0rb','0rb'},function(h,a)leave({'0rc','0rc'});Hero.fx({mood=-15})return{'0rd','0rd'}
end}},{who=whoMate,quiet=true})page('expecting',{'0re','0re'},{'0rf','0rf'},{
{{'0rg','0rg'},{love=14,mood=22,stress=-8},{'0rh','0rh'}},{{'0ri','0ri'},{love=10,energy=-12,craft={4,4}},{'0rj','0rj'}},
{{'0rk','0rk'},{love=12,stress=-6},{'0rl','0rl'}}},MATE)local function bornAs(d)return{function(a)tmp.f,tmp.n=a.f,freeName(a.f,a.i+d);return first(tmp)end,function(h,a)
local k=addKid(a.f,0,freeName(a.f,a.i+d))Hero.fx({mood=25})local q=mate()if q then q.love=clamp(q.love+10,0,100)end
return L(-3440)..kidName(k)..L(-3441)
end}end
page('born',{'0ro','0ro'},{'0rp','0rp'},
{bornAs(0),bornAs(3)},{quiet=true})page('adopt',{'0rq','0rq'},{'0rr','0rr'},{
{{'0rs','0rs'},function(h,a)local s=say({'0rt','0rt'},a)
addKid(a.f,a.m,a.nm,true);Hero.fx({mood=18})return s
end,cost=25*RATE,gov=true},{{'0ru','0ru'},{stress=5},{'0rv','0rv'}}},{quiet=true})
local KID={who=whoKid}page('k1',{'0rw','0rw'},{'0rx','0rx'},{{{'0ry','0ry'},{bond=8,mood=12},{'0rz','0rz'}},
{{'0r+','0r+'},{bond=5,mood=12},{'0r-','0r-'}}},KID)page('k3',{'0s0','0s0'},{'0s1','0s1'},{
{{'0s2','0s2'},{bond=8,energy=-14},{'0s3','0s3'},cost=10*RATE,gov=true},{{'0s4','0s4'},{bond=8,stress=6},{'0s5','0s5'},cost=25,shown=true,can=noMeds},
{{'0s6','0s6'},{energy=-30,stress=14,bond=10},{'0s7','0s7'}}},KID)
page('k5',{'0s8','0s8'},{'0s9','0s9'},{
{{'0sA','0sA'},{bond=10,energy=-8,kidedu=1},{'0sB','0sB'}},{{'0sC','0sC'},{bond=9,mood=8},{'0sD','0sD'}},
{{'0sE','0sE'},{bond=-5},{'0sF','0sF'}}},KID)page('k7',{'00m','00m'},{'0sG','0sG'},{
{{'0sH','0sH'},{cash=-8,bond=6,kidedu=2},{'0sI','0sI'}},
{{'0sJ','0sJ'},{energy=-16,bond=12,kidedu=2},{'0sK','0sK'}},{{'0sL','0sL'},{bond=-4,cash=4},{'0sM','0sM'}}},KID)
page('k9',{'0sN','0sN'},{'0sO','0sO'},{
{{'0sP','0sP'},{bond=14,mood=10,cash=-3},{'0sQ','0sQ'}},{{'0sR','0sR'},{bond=2,energy=-5},{'0sS','0sS'}},
{{'0sT','0sT'},{bond=-14,stress=3},{'0sU','0sU'}}},KID)page('k11',{'0sV','0sV'},{'0sW','0sW'},{
{{'0sX','0sX'},{bond=12,energy=-14,fame=1},{'0sY','0sY'}},{{'0sZ','0sZ'},{cash=-4,bond=6},{'0sa','0sa'}},
{{'0sb','0sb'},{bond=-10,stress=4},{'0sc','0sc'}}},KID)page('k13',{'0sd','0sd'},{'0se','0se'},{
{{'0sf','0sf'},{bond=10,mood=8},{'0sg','0sg'}},{{'0sh','0sh'},{bond=4},{'0si','0si'}},
{{'0sj','0sj'},{bond=-12,craft={4,1}},{'0sk','0sk'}}},KID)page('k15',{'0sl','0sl'},{'0sm','0sm'},{
{{'0sn','0sn'},{cash=-45,bond=10,kidedu=3},{'0so','0so'}},{{'0sp','0sp'},function(h,a,notes)
local k=kidOf(a)if k then k.lv=max(k.lv or 0,12,h.skill//2)end
apply({bond=12,energy=-8},a,notes)end,{'0sq','0sq'}},{{'0sr','0sr'},{bond=8},{'0ss','0ss'}}},KID)
local function toKid(n,fx)return function(h,a,notes)local k=kidOf(a)S.pay('hero','world',n,'family')if k then k.cash=(k.cash or 0)+n end
apply(fx,a,notes)end
end
page('k18',{'0st','0st'},{'0su','0su'},{
{{'0sv','0sv'},toKid(30*RATE,{bond=14,away=1,mood=-4}),{'0sw','0sw'},can=function()return short(30*RATE)end},
{{'0sx','0sx'},{bond=8,away=1,mood=-6},{'0sy','0sy'}},{{'0sz','0sz'},{bond=-2,mood=4},{'0s+','0s+'}}},KID)
page('k_letter',{'0s-','0s-'},{'0t0','0t0'},{
{{'0t1','0t1'},{bond=8,stress=-8},{'0t2','0t2'}},{{'0t3','0t3'},toKid(10*RATE,{bond=7}),{'0t4','0t4'},can=function()return short(10*RATE)end},
{{'0t5','0t5'},{bond=10,mood=14,energy=-5},{'0t6','0t6'}}},KID)local function fromKid(n)return function(h,a,notes)
local k=kidOf(a)local own=k and min(k.cash or 0,n)or 0
if own>0 then k.cash=k.cash-own end
S.pay('world','hero',n,'family')end
end
page('k_help',{'0t7','0t7'},{'0t8','0t8'},{
{{'0t9','0t9'},fromKid(24*RATE),{'0tA','0tA'},{bond=4,mood=8}},{{'0tB','0tB'},fromKid(4*RATE),{'0tC','0tC'},{bond=9,mood=10}}},KID)
local KIN={who=whoKin}page('kin_ill',{'0tD','0tD'},{'0tE','0tE'},{
{{'0tF','0tF'},function(h,a)cure(a,92);Hero.fx({mood=4})end,{'0tG','0tG'},cost=20*RATE,gov=true},
{{'0tH','0tH'},function(h,a)cure(a,80)end,{'0tI','0tI'},cost=25,shown=true,can=noMeds},{{'0tJ','0tJ'},function(h,a)cure(a,55);Hero.fx({mood=-5})end,{'0tK','0tK'}}},KIN)
page('kin_parcel',{'0tL','0tL'},{'0tM','0tM'},{
{{'0tN','0tN'},{rations=2,mood=14,stress=-8},{'0tO','0tO'}},{{'0tP','0tP'},{rations=2,cash=-8,mood=16,stress=-10},{'0tQ','0tQ'}}},KIN)
page('kin_help',{'0tR','0tR'},{'0tS','0tS'},{
{{'0tT','0tT'},{cash=-12,mood=10},{'0tU','0tU'}},{{'0tV','0tV'},{energy=-5,stress=3},{'0tW','0tW'}}},KIN)
page('kin_dead',{'0tX','0tX'},{'0tY','0tY'},{
{{'0tZ','0tZ'},{cash=-10,stress=6,mood=-14,energy=-10},{'0ta','0ta'}},
{{'0tb','0tb'},{mood=-16,stress=4},{'0tc','0tc'}}},{quiet=true})page('kin_house',{'0td','0td'},{'0te','0te'},{
{{'0tf','0tf'},{},{'0tg','0tg'}},{{'0th','0th'},function(h,a)local home=h.home
if not(home and home.own and home.town==a.c)then return L(-3564)end
local s=A.by.sell_home.run(h,S.st.towns[home.town])Hero.fx({mood=-8})return s..' '..L(-3565)
end}},{quiet=true})local PRICE={priv=14*RATE,board=24*RATE,tut=8*RATE}local function price(a)return a.v end
page('kn_snob',{'0tk','0tk'},{'0tl','0tl'},{
{{'0tm','0tm'},function(h,a)if try(5,30)then near(a,10);lift(kidOf(a),2);return{'0tn','0tn'}end
near(a,-8);return{'0to','0to'}end},{{'0tp','0tp'},function(h,a)near(a,3);lift(kidOf(a),5);return{'0tq','0tq'}end,cost=price},
{{'0tr','0tr'},function(h,a)near(a,-6);return{'0ts','0ts'}end,{mood=-6}}},KID)
page('kn_night',{'0tt','0tt'},{'0tu','0tu'},{
{{'0tv','0tv'},function(h,a)local k=kidOf(a);k.sch=nil;near(a,18);return{'0tw','0tw'}end,{mood=12}},
{{'0tx','0tx'},function(h,a)near(a,-5);lift(kidOf(a),2);return{'0ty','0ty'}end,{stress=6}}},KID)
page('kn_gift',{'0tz','0tz'},{'0t+','0t+'},{
{{'0t-','0t-'},function(h,a)local k=fit(kidOf(a));local j=1
for i=2,6 do if k.st[i]>k.st[j]then j=i end end
lift(k,j);lift(k,j)return{'0u0','0u0'}
end,cost=price},{{'0u1','0u1'},function(h,a)local k=fit(kidOf(a));local j=1
for i=2,6 do if k.st[i]>k.st[j]then j=i end end
lift(k,j);near(a,6)return{'0u2','0u2'}
end,{energy=-16}},{{'0u3','0u3'},function(h,a)near(a,3);return{'0u4','0u4'}end}},KID)page('kn_fight',{'0u5','0u5'},{'0u6','0u6'},{
{{'0u7','0u7'},function(h,a)near(a,12);lift(kidOf(a),1);return{'0u8','0u8'}end,{mood=10}},
{{'0u9','0u9'},function(h,a)near(a,-6);lift(kidOf(a),5);return{'0uA','0uA'}end,{fame=3}}},KID)
page('kn_talk',{'0uB','0uB'},{'0uC','0uC'},{
{{'0uD','0uD'},function(h,a)lift(kidOf(a),4);near(a,4);return{'0uE','0uE'}end},
{{'0uF','0uF'},function(h,a)near(a,8);return{'0uG','0uG'}end,{mood=8}}},KID)page('kn_widow',{'0uH','0uH'},{'0uI','0uI'},{
{{'0uJ','0uJ'},{'0uK','0uK'},{stress=-10,energy=10}},{{'0uL','0uL'},{'0uM','0uM'},{mood=6}}},{quiet=true})
page('kn_far',{'0uN','0uN'},{'0uO','0uO'},{
{{'0uP','0uP'},{'0uQ','0uQ'},{mood=14}},{{'0uR','0uR'},{'0uS','0uS'},{mood=6}}},{quiet=true})
local function costs(h,f,q)local units,cents,heads,baby=0,0,0,false
local tog=together(q)if tog then units,heads=7,1 end
for _,k in ipairs(f.kids)do
if not k.away then
local a=kidAge(k)if k.sch~=3 then
heads=heads+1
if a<7 then units,cents=units+3,cents+20 elseif a<16 then units,cents=units+5,cents+30 else units,cents=units+3,cents+10 end
end
if a<3 then baby=true end
if a<=18 then cents=cents+(k.sch==2 and PRICE.priv or k.sch==3 and PRICE.board or 0)+(k.tut and PRICE.tut or 0)end
end
end
local home=h.home
if home and home.rent and heads>0 then
local t=S.st.towns[home.town]if Town.isOpen(t,home.plot)then cents=cents+Town.rent(t,(Town.at(t,home.plot)),home.plot)*min(heads,4)//5 end
end
local pay=0
if tog and not baby and q.work>0 then
local t=S.st.towns[q.town]if Town.isOpen(t,q.work)then pay=Town.wage(t,K.tier[tonumber(Town.at(t,q.work).tiers:sub(1,1))].pay)end
end
local kp=0
for _,k in ipairs(f.kids)do kp=kp+kidWork(h,k)end
return units,cents,pay,kp
end
Fam.costs=costs
local function household(h,f,q)local units,cents,pay=costs(h,f,q)if pay>0 then earn(S.st.towns[q.town],q.work,pay)end
for _,k in ipairs(f.kids)do if k.work then earn(S.st.towns[k.wt],k.work,kidWork(h,k))end end
if units==0 and cents==0 then f.bad=nil;return end
local eat=min(units,max(0,h.stock-2))h.stock=h.stock-eat
local need=cents+(units-eat)*10
local paid=min(need,max(0,h.cash))S.pay('hero',{h.town,'biz'},paid,'family')if paid>=need then f.bad=nil;return end
local kids=false
for _,k in ipairs(f.kids)do if not k.away then k.bond=max(0,k.bond-3);kids=true end end
if q then q.love=max(0,q.love-3)end
Hero.fx({mood=-6})f.bad=(f.bad or 0)+1
if kids then S.news({'0uT','0uT'},0)end
if f.bad>=3 then
local any=false
for _,k in ipairs(f.kids)do if k.sch or k.tut then k.sch,k.tut,any=nil,nil,true end end
if any then S.news({'0uU','0uU'},0)end
f.bad=nil
end
end
local PAGES={1,3,5,7,9,11,13,15,18}local PART={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}
local function week()local st,h=S.st,hero()if not h or h.dead then return end
local f,q=F(),mate()if f.m and not q then
f.m,f.want=nil,nil
if h.sex~=2 then f.due=nil end
local sc=st.scenes
if sc then for i=#sc,1,-1 do if sc[i].a.p then table.remove(sc,i)end end end
push('kn_widow',{})
end
for n=1,2 do
local key,p='k'..n,kin(n)if p then f[key]=p.town
elseif f[key]then
push('kin_dead',{kin=n,f=n==1,c=f[key]})f[key]=nil
if not f.k1 and not f.k2 and f.hk and h.home and h.home.own then push('kin_house',{c=h.home.town})end
end
end
f.hk=h.home and h.home.kin and true or nil
if not q and#f.kids==0 and not f.k1 and not f.k2 then return end
household(h,f,q)if q then
local idle,away=st.day-(q.seen or 0),q.town~=h.town
if idle>21 or(away and idle>10)then q.love=max(0,q.love-(away and 3 or 2))elseif q.mate>=2 and q.love<90 then q.love=q.love+1 end
if q.rel<40 then q.rel=40 end
q.last=st.day
local tog=together(q)if tog then q.home=h.home.plot end
local a={p=1,f=q.f}if q.love<=12 and push('leaving',a)then return end
if q.mate==2 and q.love>=75 and not q.asked and tog and push('wedding',a)then q.asked=st.day;return end
if q.asked and st.day-q.asked>120 then q.asked=nil end
if st.day%28==0 and f.want and not f.due and tog and q.love>=50 and q.f~=(h.sex==2)and#f.kids<6
and(q.f and q.age or Hero.age())<45 and S.rnd(4)==1 then
f.due,f.want=st.day+250+S.rnd(25),nil
push('expecting',a)end
end
if f.due and st.day>=f.due and(not q or together(q))and push('born',{f=S.rnd(2)==1,i=S.rnd(12)})then f.due=nil;return end
for i,k in ipairs(f.kids)do
local a=kidAge(k)for _,at in ipairs(PAGES)do
if a>=at and k.done<at and not k.away then
if a>at+1 then k.done=at
elseif push('k'..at,{k=i,f=k.f})then k.done=at;return
else break end
end
end
end
if not free()then return end
if#f.kids>0 and st.day>=(f.kn or 0)and S.rnd(3)==1 then
local can={}for i,k in ipairs(f.kids)do
local a=kidAge(k)if not k.away then
if k.sch==2 then can[#can+1]={'kn_snob',i,26*RATE}elseif k.sch==3 then can[#can+1]={'kn_night',i}end
if a>=8 and a<=16 then can[#can+1]={'kn_gift',i,20*RATE};can[#can+1]={'kn_fight',i};can[#can+1]={'kn_talk',i}end
end
end
local e=can[1]and can[S.rnd(#can)]if e and e[1]~=f.lastKn and push(e[1],{k=e[2],f=f.kids[e[2]].f,v=e[3]})then f.lastKn,f.kn=e[1],st.day+70+S.rnd(90);return end
end
if st.day<f.gap then return end
local can={}if together(q)then for _,s in ipairs(PART)do can[#can+1]={s,{p=1,f=q.f}}end end
for i,k in ipairs(f.kids)do
if k.away and kidAge(k)>=18 then can[#can+1]={(k.bond>=60 and h.cash<40*RATE)and'k_help'or'k_letter',{k=i,f=k.f}}end
end
if not(h.home and h.home.kin)then
for n=1,2 do
local p=kin(n)if p and not p.sick then
local r=S.hash(st.seed,st.day,n)%4
can[#can+1]={p.age>=62 and r<2 and'kin_ill'or r%2==1 and'kin_parcel'or'kin_help',{kin=n,f=n==1,c=p.town}}end
end
end
if#can>0 and S.rnd(3)==1 then
local e=can[S.rnd(#can)]if e[1]~=f.last then
local bills=e[1]=='kin_ill'and S.Household.bills(kin(e[2].kin))if bills or push(e[1],e[2])then f.last,f.gap=e[1],st.day+26+S.rnd(24)end
end
end
end
S.on('week',week)S.on('year',function()local f=S.st.fam
if not f or hero().dead then return end
for _,k in ipairs(f.kids)do
fit(k)local a=kidAge(k)if a>=6 and a<=18 and not k.away then
local function d(n,j)if S.rnd(100)<=n then lift(k,j)end end
if k.sch==2 then d(48,4);d(40,5)elseif k.sch==3 then d(45,4);d(45,2);k.bond=max(0,k.bond-4)elseif(k.edu or 1)>=2 then d(22,4)end
if k.tut then d(60,4)end
if k.bond>=70 then d(18,S.rnd(6))end
end
if k.sch and a>17 then k.sch=nil end
if k.tut and a>18 then k.tut=nil end
end
end)local year0=P.year
P.year=function()local st=S.st
for _,p in ipairs(st.hero.pp)do
if p.sick and p.kin then p.age=250 end
if p.mate and p.mate>=2 and p.work==0 then p.work=workPlot(st.towns[p.town],p.n+st.day)end
end
return year0()end
function Fam.heirs()local f,out=F(),{}for i,k in ipairs(f.kids)do if kidAge(k)>=1 then out[#out+1]=i end end
table.sort(out,function(a,b)return f.kids[a].b<f.kids[b].b end)local q=mate()if q and q.mate>=2 and q.age<82 then out[#out+1]='sp'end
if#out==0 then out[1]='far'end
return out
end
local function distant()local st=S.st
local r=S.hash(st.seed,st.hero.dead and st.hero.dead.day or st.day,71)local d={f=r%2==0,n=r//2%12+1,age=18+r//24%12,st={}}for j=1,6 do d.st[j]=2+S.hash(r,j,9)%5 end
return d
end
local function surname(name,fem)local s=name:match('%S+$')or''
if S.ru then
local base=s:gsub('а$','')if base:match('ов$')or base:match('ев$')or base:match('ёв$')or base:match('ин$')then s=fem and base..'а'or base end
local adj=s:match('^(.*)ский$')or s:match('^(.*)ская$')if adj then s=adj..(fem and'ская'or'ский')end
end
return s
end
function Fam.continueAs(i)local st,old,f=S.st,S.st.hero,F()if not old.dead then return false end
local q=mate()local k=type(i)=='number'and f.kids[i]or nil
local far=i=='far'and distant()or nil
if not(k or far or i=='sp'and q)then return false end
local share,total=S.Household.share(i)
local years=0
if k then fit(k);years=max(0,16-kidAge(k));st.day=st.day+years*336 end
local who=k or far or q
local age=k and kidAge(k)or who.age
local fem=who.f and true or false
local home=old.home
if home and not Town.isOpen(st.towns[home.town],home.plot)then home=nil end
if home and home.kin then home={town=home.town,plot=home.plot,rent=true,owe=0}end
local town=home and home.town or old.town
local h={town=town,age0=age,day0=st.day,cash=old.cash,bank=old.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=old.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=old.seen or{},shifts=0,hurt={},
sex=fem and 2 or 1,n=who.n,s=old.s or old.fam or 1,fam=old.fam,traits={},home=home,born=town,things=old.things,fame=old.fame}h.seen[town]=true
if old.name then tmp.f,tmp.n=fem,who.n;h.name=first(tmp)..' '..surname(old.name,fem)end
local sibs={}if k then
h.look,h.stats=lookOf(k),k.st
h.edu=clamp((k.edu or 1)-1,0,3)h.skill=clamp((k.lv or 5)+max(0,age-18)*2,5,60)if q and q.mate>=2 and q.age+years<80 then
q.age,q.kin,q.rel,q.last=q.age+years,q.f and 1 or 2,80,st.day
q.mate,q.love,q.seen,q.eve,q.gift,q.asked=nil,nil,nil,nil,nil,nil
h.pp[1]=q
end
for j,o in ipairs(f.kids)do
if j~=i then
local p={f=o.f,n=o.n,s=h.s,age=kidAge(o),town=town,rel=clamp(40+o.bond//3,40,80),met=st.day,lent=0,home=home and home.plot or 0,work=0,look=lookOf(o)}h.pp[#h.pp+1]=p
if p.age>=16 then sibs[#sibs+1]=p end
end
end
elseif far then
h.look,h.stats=S.Face.random(h.sex,far.n*131+far.age),far.st
h.skill=10+(age-18)*2
else
h.look,h.stats,h.s=lookOfPerson(q),mateStats(q),q.s or h.s
h.name=nil
h.skill=clamp(10+(age-18),10,50)for _,p in ipairs(old.pp)do if p~=q and not p.kin then p.rel=max(10,p.rel*8//10);h.pp[#h.pp+1]=p end end
end
S.Legacy.bequeath(old,h,years)S.Archive.inherit(old,h)st.mil=nil
for _,p in ipairs(h.pp)do p.course,p.grad,p.lessons,p.discuss=nil,nil,nil,nil end
h.accounts,h.booksFrom={},st.day
st.hero=h
S.Bio.init(st)if h.health>Hero.top()then h.health=Hero.top()end
local duty=k and 20 or far and 50 or 10
S.pay('hero',{town,'gov'},h.cash//100*duty,'estate')S.pay('bank',{town,'gov'},h.bank//100*duty,'estate')S.Household.split(h,town,share,total)if k and(k.cash or 0)>0 then S.pay('world','hero',k.cash,'estate')end
st.fam={kids=i=='sp'and f.kids or{},gap=st.day+30,gen=f.gen+(i=='sp'and 0 or 1)}
st.scenes={}S.news({'0uV','0uV'},0,age)if years>0 then S.news({'0uW','0uW'},0,years)end
if S.Story then S.Story.start('legacy',town)end
if i=='sp'then push('kn_widow',{})elseif far then push('kn_far',{})end
if S.Map then S.Map.center,S.Map.sel,S.Map.trace,S.Map.pin=nil,nil,nil,nil end
S.fire('begin')S.save()U.home('hero')return true
end
local ST={{'0uX','0uX'},{'0uY','0uY'},{'0uZ','0uZ'}}local EDU={{'0ua','0ua'},{'0ub','0ub'},{'016','016'},{'017','017'}}
local GROWN={{'0uc','0uc'},{'015','015'},{'016','016'},{'017','017'}}local function learning(k)if k.sch and kidAge(k)<=17 and not k.away then return k.sch==2 and L(-3623)or L(-3624)end
return T((k.away or kidAge(k)>=18)and GROWN[k.edu or 1]or EDU[k.edu or 1])end
local function bar(g,x,y,w,v)g:rect(x,y,w,12)v=(w-4)*clamp(v,0,100)//100
if v>0 then U.fill(x+2,y+2,v,8)end
end
local function years(n)return S.F(L(-3625),n)end
local function wkly(c)return S.money(c)..L(-817)end
local function mateButtons(b,h,f,q)local st=S.st
local here=q.town==h.town
local far=not here and P.name(q)..L(-3626)..Town.name(st.towns[q.town])..'.'b[#b+1]={'b',L(-3627),function()S.pay('hero',{h.town,'biz'},3*RATE,'family')
st.min=st.min+120
q.eve,q.seen,q.last=st.day,st.day,st.day
q.love=clamp(q.love+5,0,100)Hero.fx({mood=13})S.note(L(-3628))end,S.span(120)..' · '..S.money(3*RATE),far or q.eve==st.day and L(-3629)or spendTime(120)or short(3*RATE)or nil}
local t=Hero.town()b[#b+1]={'b',here and L(-3630)or L(-3631),function()S.pay('hero',{h.town,'biz'},8*RATE,'family')q.gift,q.seen=st.day,st.day
q.love=clamp(q.love+8,0,100)S.note(L(-3632))
end,S.money(8*RATE),(q.gift or-9)>st.day-7 and L(-3633)or not(Town.has(t,'goods')or Town.has(t,'food'))and L(-461)or short(8*RATE)or nil}
if q.mate==1 then
b[#b+1]={'b',L(-3634),function()q.mate,q.love,q.home=2,clamp(q.love+6,0,100),h.home.plot
S.news({'0up','0up'},0,P.pairs(q))end,nil,not(here and homeHere())and L(-3636)or q.love<60 and L(-3637)or nil}
else
if not here and homeHere()then
b[#b+1]={'b',L(-3638),function()S.pay('hero',{h.town,'biz'},15*RATE,'family')q.town,q.home,q.work=h.town,h.home.plot,workPlot(t,q.n+st.day)q.love,q.seen=q.love-5,st.day
S.news({'0ut','0ut'},0,Town.pair(t))
end,S.money(15*RATE),q.love<50 and L(-3640)or short(15*RATE)or nil}end
if q.f~=(h.sex==2)then
b[#b+1]={'b',f.due and L(-3641)or f.want and L(-3642)or L(-3643),function()
if f.due then S.note(L(-3644)..max(1,(f.due-st.day)//7))else f.want=not f.want or nil end
end}end
end
b[#b+1]={'b',L(-3645),function()U.ask(L(-3646),L(-3647),L(-3645),function()leave({'0v0','0v0'})end)end}
end
scr.family=function()local st,h,f=S.st,hero(),F()local q=mate()local b=scr.tree()table.insert(b,2,{'g',{L(-3649),U.link('legacy')},{L(-3650),U.link('testament')}})b[1]={'h',L(-975)..(f.gen>1 and' · '..L(-3651)..f.gen or'')}
if q then
b[#b+1]={'bar',P.name(q)..L(-3652),q.love}mateButtons(b,h,f,q)else
b[#b+1]={'t',L(-3653)}
b[#b+1]={'b',L(-988),U.link('people')}end
for i=6,#f.kids do
local k=f.kids[i]b[#b+1]={'b',kidName(k)..', '..kidAge(k),function()U.go('kid',i)end,k.away and L(-3654)or L(-3655)}end
local units,cents,pay,kp=costs(h,f,q)
if units+cents+pay+kp>0 then
b[#b+1]={'s',S.F(L(-3656),S.money(cents),(units+1)//2)}if pay+kp>0 then
local parts={}if pay>0 then parts[1]=S.F('{1} — {2}',first(q),S.money(netOf(S.st.towns[q.town],pay)))end
for _,k in ipairs(f.kids)do if k.work then parts[#parts+1]=S.F('{1} — {2}',T(kidPair(k)),S.money(netOf(S.st.towns[k.wt],kidWork(h,k))))end end
b[#b+1]={'s',L(-3657)
..table.concat(parts,', ')..'.'}end
if f.kids[1]then b[#b+1]={'s',L(-3658)}end
end
local t=Hero.town()if Town.has(t,'heal2')and#f.kids<5 and homeHere()and(h.home.own or q and q.mate>=2)then
b[#b+1]={'b',L(-3659),function()f.adopt=st.day
local fem=S.rnd(2)==1
push('adopt',{nm=freeName(fem,S.rnd(12)),f=fem,m=3+S.rnd(6)})end,S.money(25*RATE),f.adopt and st.day-f.adopt<30 and L(-3660)or nil}
end
return b
end
U.dealsMore[#U.dealsMore+1]={{'0FF','0FF'},'family'}scr.kid=function(i)local st,h,f=S.st,hero(),F()local k=f.kids[i]if not k then return{{'h',L(-975)}}end
fit(k)local a=kidAge(k)local b={{'h',kidName(k)..', '..a},{'s',(k.f and L(-3661)or L(-3662))..string.format('%02d.%02d.%d',k.b%28+1,k.b%336//28+1,st.y0+k.b//336)},
{'img',134,function(g,x,y)U.round(x,y,116,128)S.Face.draw(g,x+4,y+6,1.08,lookOf(k),a,k.bond>=60 and 1 or k.bond<25 and 2 or nil)U.text(x+128,y+4,L(-3357)..k.bond..'/100',18)bar(g,x+128,y+28,320,k.bond)local s=a<7 and L(-3663)or L(-3664)..learning(k)..'.'
if k.lv then s=s..' '..L(-3665)..k.lv..'/100.'end
local lines=U.wrap(s,17,318)for n=1,min(#lines,4)do U.text(x+128,y+48+(n-1)*21,lines[n],17)end
end},{'s',L(-3666)..T(CHS[k.ch])},{'img',84,function(g,x,y)
for j=1,6 do
local sx,sy=x+(j-1)%2*232,y+(j-1)//2*26
U.text(sx,sy,T(Hero.STATS[j][1]),16)g:rect(sx+138,sy+5,62,10)U.fill(sx+140,sy+7,58*k.st[j]//7,6)U.bold(sx+206,sy,tostring(k.st[j]),16)end
end}}if not k.away and a<18 then
b[#b+1]={'b',L(-3667),function()U.go('parenting',i)end,S.Household.style(k)}
end
if k.away then
b[#b+1]={'b',L(-530),function()S.pay('hero',{h.town,'gov'},3,'family')st.min=st.min+30
k.mail,k.bond=st.day,clamp(k.bond+4,0,100)S.note(L(-3668))end,S.span(30)..' · '..S.money(3),(k.mail or-9)>st.day-7 and L(-3669)
or not Town.has(Hero.town(),'mail')and L(-461)or spendTime(30)or short(3)or nil}if a>=18 then
local sum=clamp(h.cash//10,10*RATE,50000*RATE)b[#b+1]={'b',L(-3670),function()
S.pay('hero','world',sum,'family')k.cash,k.sent,k.bond=(k.cash or 0)+sum,st.day,min(100,k.bond+7)S.note(kidName(k)..': '..L(-3671)..S.money(sum)..L(-3672))
end,S.money(sum),(k.sent or-99)>st.day-60 and kidName(k)..': '..L(-3673)or short(sum)or nil}b[#b+1]={'r',L(-3674),S.money(k.cash or 0)}end
elseif k.sch~=3 then
local function with(mins,en,fn)return function()st.min=st.min+mins;k.day=st.day;Hero.fx({energy=-en});fn()end,not(homeHere()or not h.home)and L(-3675)or k.day==st.day and L(-3676)
or h.energy<en+5 and L(-1450)or spendTime(mins)or nil
end
local fn,no=with(60,4,function()k.bond=clamp(k.bond+4,0,100)Hero.fx({mood=10})local j=S.rnd(6)local up=S.rnd(14)==1 and lift(k,j)S.note(L(-3668)..(up and' '..T(Hero.STATS[j][1])..' +1.'or''))
end)b[#b+1]={'b',a<10 and L(-3677)or L(-3678),fn,S.span(60),no}if a>=8 then
fn,no=with(120,10,function()k.lv=min(max(5,h.skill*7//10),(k.lv or 0)+1)k.bond=clamp(k.bond+2,0,100)S.note(L(-978)..': '..k.lv..'/100')
end)b[#b+1]={'b',L(-3679),fn,S.span(120),no}end
end
if not k.away then b[#b+1]={'b',L(-3680),function()U.go('upbring',i)end}end
b[#b+1]={'s',L(-3681)}
return b
end
scr.upbring=function(i)local h,f=hero(),F()local k=f.kids[i]if not k then return{{'h',L(-975)}}end
local a=kidAge(k)local _,cents=costs(h,f,mate())local name=kidName(k)local function school(s)return function()local t=h.home and S.st.towns[h.home.town]or Hero.town()
local cost=s==2 and PRICE.priv or s==3 and PRICE.board or 0
local no=(a<7 and L(-3682))or(a>17 and L(-3683))or(s<3 and not Town.has(t,'study1')and L(-3684))
if no then S.note(name..': '..no);return end
if cost>0 and h.cash<cost*4 then S.note(short(cost*4));return end
k.sch,k.edu=s>1 and s or nil,max(k.edu or 1,2)S.note(name..': '..(s==3 and L(-3685)
or s==2 and L(-3686)or L(-3687)))end
end
local b={{'h',L(-3688)..name},{'s',L(-3689)..wkly(cents)},
{'gap',6},{'t',L(-3690)},{'b',L(-3691),school(1),L(-3692)},{'b',L(-3693),school(2),wkly(PRICE.priv)},{'b',L(-3694),school(3),wkly(PRICE.board)},{'s',S.F(L(-3695),a<7 and L(-3696)or learning(k))..' '..L(-3697)},
{'gap',6},{'t',L(-3698)},{'b',k.tut and L(-3699)or L(-3700),function()if not k.tut and(a<6 or a>18)then S.note(name..': '..L(-3701));return end
if not k.tut and h.cash<PRICE.tut*2 then S.note(short(PRICE.tut*2));return end
k.tut=not k.tut or nil
S.note(name..': '..(k.tut and L(-3702)or L(-3703)))
end,wkly(PRICE.tut)}}return b
end
local function cell(g,x,y,w,h,a,b,fn)if fn then U.round(x,y,w,h);U.hit(x,y,w,h,fn)else g:rect(x,y,w,h)end
U.bold(x+5,y+3,a,17)if b then U.text(x+5,y+24,b,15)end
end
scr.tree=function()local h,f=hero(),F()local q=mate()local up={}
for n=1,2 do up[#up+1]=kin(n)end
local kids=f.kids
local n=min(5,#kids)local b={{'h',L(-3704)..(f.gen>1 and' · '..L(-3651)..f.gen or'')},{'img',(up[1]and 80 or 0)+56+(n>0 and 100 or 0),function(g,_,y)local mid=118
if up[1]then
local w=464//#up
U.text(14,y,L(-3705),16);y=y+22
for i,p in ipairs(up)do
local x=8+(i-1)*w
cell(g,x,y,w-18,46,P.name(p),years(p.age))if i<#up then g:line(x+w-18,y+23,x+w,y+23)end
end
mid=8+(#up-1)*w+(w-18)//2
g:line(mid,y+46,mid,y+58);y=y+58
end
g:line(mid,y,118,y);g:line(118,y,118,y+4);y=y+4
cell(g,8,y,220,48,Hero.name(h),years(Hero.age())..L(-3706))if q then
cell(g,252,y,220,48,P.name(q),years(q.age)..' · '..(q.mate<3 and T(ST[q.mate])or q.f and L(-3707)or L(-3708)),function()U.go('person',q)end)
g:line(228,y+21,252,y+21);g:line(228,y+27,252,y+27)else U.text(256,y+14,L(-3709),17)end
y=y+48
if n==0 then return end
local w=464//n
local from=q and 240 or 118
g:line(from,y,from,y+12);g:line(8+w//2-4,y+12,8+(n-1)*w+w//2-4,y+12)y=y+12
for i=1,n do
local k,x=kids[i],8+(i-1)*w
local cx=x+w//2-4
g:line(cx,y,cx,y+8)cell(g,x,y+8,w-8,n<=3 and 66 or 48,kidName(k),years(kidAge(k)),function()U.go('kid',i)end)if n<=3 then U.text(x+5,y+52,kidAge(k)<7 and L(-3655)or learning(k),14)end
end
end}}if#kids>5 then b[#b+1]={'s',L(-3710)..(#kids-5)..L(-3711)}end
if n==0 then
b[#b+1]={'t',q and L(-3712)or L(-3713)}
end
return b
end
U.bare.heir=true
scr.heir=function()local st,h,f=S.st,hero(),F()local b={{'h',L(-3714)},{'t',L(-3715)},{'gap',6}}if not h.dead then return b end
local q=mate()for _,i in ipairs(Fam.heirs())do
local k=type(i)=='number'and f.kids[i]or nil
local far=i=='far'and distant()or nil
local stt=k and fit(k).st or far and far.st or mateStats(q)local age=k and kidAge(k)or far and far.age or q.age
local name
if k then name=kidName(k)elseif far then tmp.f,tmp.n=far.f,far.n;name=first(tmp)else name=P.name(q)end
local o={1,2,3,4,5,6}
table.sort(o,function(x,z)if stt[x]==stt[z]then return x<z end return stt[x]>stt[z]end)if h.testament then
local part,total=S.Household.share(i)b[#b+1]={'r',L(-3716),part..'/'..total}end
local function sn(j)return T(Hero.STATS[j][1])end
b[#b+1]={'img',116,function(g,x,y)U.round(x,y,448,108)U.hit(x,y,448,108,function()Fam.continueAs(i)end)U.bold(x+12,y+7,name..', '..age,21)U.text(x+290,y+10,k and(k.f and L(-3717)or L(-3718))or far and L(-3719)or q.f and L(-3707)or L(-3708),17)
U.text(x+12,y+35,k and(age<7 and L(-3655)or learning(k))or far and L(-3720)or L(-3721),17)U.text(x+12,y+58,sn(o[1])..' '..stt[o[1]]..' · '..sn(o[2])..' '..stt[o[2]]..' · '..L(-3722)..S.lower(sn(o[6]))..' '..stt[o[6]],16)
U.text(x+12,y+81,k and T(CHS[k.ch])..((k.cash or 0)>0 and L(-3723)..S.money(k.cash)or'')or far and L(-3724)or L(-3725),16)U.chevron(x+432,y+46)
end}end
return b
end
local dead0=scr.dead
scr.dead=function()local b=dead0()if S.st and S.st.hero and S.st.hero.dead then
table.insert(b,#b,{'b',L(-3714),U.link('heir')})end
return b
end
end
do
local S=Sim
local escape={['\\']='\\\\',['"']='\\"',['\n']='\\n'}
local function keyOrder(a,b)return tostring(a)<tostring(b)end
local function put(v,out,chunks)if#out>=192 then
chunks[#chunks+1]=table.concat(out)for i=#out,1,-1 do out[i]=nil end
end
local tv=type(v)if tv=='number'then out[#out+1]=string.format('%d',v)elseif tv=='boolean'then out[#out+1]=v and'T'or'F'
elseif tv=='string'then out[#out+1]='"'..v:gsub('[\\"\n]',escape)..'"'elseif tv=='table'then
out[#out+1]='{'local n=0
while v[n+1]~=nil do n=n+1 end
for i=1,n do put(v[i],out,chunks);out[#out+1]=','end
local keys
for k in pairs(v)do if not(math.type(k)=='integer'and k>=1 and k<=n)then keys=keys or{};keys[#keys+1]=k end end
if keys then
table.sort(keys,keyOrder)for _,k in ipairs(keys)do
if type(k)=='string'then assert(k:match('^[%a_][%w_:]*$'),'invalid save key: '..k)else assert(math.type(k)=='integer','invalid save index')end
out[#out+1]=type(k)=='number'and'['..k..']='or k..'='
put(v[k],out,chunks);out[#out+1]=','end
end
out[#out+1]='}'else error('cannot be saved: '..tv)end
end
function S.dump(v)local out,chunks={},{}put(v,out,chunks)local tail=table.concat(out)if#chunks==0 then return tail end
chunks[#chunks+1]=tail
return table.concat(chunks)
end
local function get(s,i)local c=s:sub(i,i)if c=='{'then
local t,n={},0
i=i+1
while true do
c=s:sub(i,i)if c=='}'then return t,i+1 end
local key
if c=='['then
local j=s:find(']',i,true)assert(s:sub(j+1,j+1)=='=');key=assert(math.tointeger(s:sub(i+1,j-1)));i=j+2
else
local a,b=s:find('^[%a_][%w_:]*=',i)if a then key=s:sub(a,b-1);i=b+1
elseif c=='e'and s:sub(i,i+4)=='ec_-='then
key,i='ec_-',i+5
end
end
local v
v,i=get(s,i)if key then t[key]=v else n=n+1;t[n]=v end
if s:byte(i)~=44 then error('missing comma')end
i=i+1
end
elseif c=='"'then
local j=i+1
while true do
local q=s:find('["\\]',j)if s:sub(q,q)=='"'then
local body=s:sub(i+1,q-1)if body:find('\\',1,true)then body=body:gsub('\\(.)',function(e)return e=='n'and'\n'or e end)end
return body,q+1
end
j=q+2
end
elseif c=='T'then return true,i+1
elseif c=='F'then return false,i+1
else
local a,b=s:find('^-?%d+',i)return assert(math.tointeger(s:sub(a,b))),b+1
end
end
function S.parse(s)local t,i=get(s,1)assert(i==#s+1,'trailing save data')return t
end
local FILE,FILE2,HEAD='sim.txt','simb.txt','simhead.txt'local seq,active,header
local function read(name)
local ok,s=pcall(ctx.storage.read,ctx.storage,name)if ok and type(s)=='string'then return s end
end
function S.writeFile(name,data)if not data then return false end
local ok,result,err=pcall(ctx.storage.write,ctx.storage,name,data)return ok and result~=false and not(result==nil and err)and read(name)==data
end
local function checksum(s,n)local v,i=n,1
while i+15<=#s do
local a,b,c,d=string.unpack('<i4i4i4i4',s,i)v=((((v*33+a)*33+b)*33+c)*33+d)&0xffffffff
i=i+16
end
for j=i,#s do v=(v*33+s:byte(j))&0xffffffff end
return(v~(v>>16))&0x7fffffff
end
local function number(s)
if type(s)~='string'or s:sub(1,3)~='S1{'then return end
if s:sub(-1)=='}'then return 0 end
local n=tonumber(s:match('\n#(%d+)$'))if n and math.type(n)=='integer'and n<2147483647 then return n end
end
local function copies()local a,b=read(FILE),read(FILE2)local x,y=number(a)or-1,number(b)or-1
seq=math.max(seq or 0,x,y)if y>x then return b,FILE2,a,FILE end
return a,FILE,b,FILE2
end
local function decode(s)local n=number(s)if not n then return end
local endAt,sum=s:match('()\n!(%d+)\n#%d+$')local body=s:sub(3,(endAt or s:find('\n#%d+$')or#s+1)-1)if sum and checksum(body,n)~=tonumber(sum)then return end
local st=S.parse(body)local h=type(st)=='table'and st.hero
if type(h)~='table'or st.v~=3 or type(st.towns)~='table'or not st.towns[h.town]or type(st.roads)~='table'or type(st.day)~='number'or type(st.y0)~='number'or type(h.pp)~='table'or type(h.cash)~='number'or type(st.land)~='string'then return end
if not S.W.sizeOf(st.sz or 3)or type(st.seed)~='number'or type(st.rng)~='number'or type(st.min)~='number'or type(st.world)~='number'or type(h.did)~='table'or type(h.age0)~='number'or type(h.day0)~='number'or type(h.health)~='number'or type(h.bank)~='number'then return end
for id,t in ipairs(st.towns)do
if t.id~=id or type(t.cells)~='table'or type(t.plots)~='table'then return end
end
for _,road in ipairs(st.roads)do
if not st.towns[road[1]]or not st.towns[road[2]]then return end
end
for _,entry in ipairs(st.diary or{})do if type(entry)~='table'then return end end
S.fire('decode',st)return st,body
end
function S.saved()if not(ctx and ctx.storage)then return end
if active then return read(active)end
local a=copies()if number(a)then return a end
end
local function updateHead()local h=S.st.hero
header={name=h.name,n=h.n,s=h.s,sex=h.sex,age=S.Hero.age(),year=S.year()}
local data=S.dump(header)if read(HEAD)~=data and not S.writeFile(HEAD,data)then
pcall(ctx.storage.remove,ctx.storage,HEAD)if S.Log then S.Log.err('save','header write failed')end
end
end
function S.saveTitle()if not(ctx and ctx.storage)then return end
if header==nil then
local s=read(HEAD)local ok,h=pcall(S.parse,s or'')if ok and type(h)=='table'and type(h.age)=='number'and type(h.year)=='number'then header=h
elseif s and s:sub(1,1)~='{'then header=s
else header=S.saved()and''or false end
end
if not header then return end
if type(header)=='table'then
local ok,name=pcall(S.Hero.name,header)return ok and type(name)=='string'and name..', '..header.age..' · '..header.year or''end
local ru,en=header:match('^([^\n]*)\n?(.*)$')return not S.ru and en~=''and en or ru
end
local function commit(body)if not active then
local a,f,b,g=copies()
if number(a)then
local ok,st=pcall(decode,a)active=ok and st and f or g
elseif b then active=g end
end
local dest=active==FILE2 and FILE or FILE2
local n=seq+1
local data='S1'..body..'\n!'..checksum(body,n)..'\n#'..n
if not S.writeFile(dest,data)then return false end
seq,active=n,dest
return true
end
local function save()S.fire('beforeSave')S.st.build=S.ver
local body=S.dump(S.st)S.collect()return commit(body)end
local function failed(err)S.saveError=true
S.note(S.L('Не удалось сохранить игру. Проверьте свободное место и повторите.','Save failed. Check free space and try again.'))
if S.Log then S.Log.err('save',err or'write failed')end
return false
end
function S.save()if not(S.st and S.st.hero)or S.st.hero.dead or not(ctx and ctx.storage)then return false end
local ok,result=pcall(save)if not ok or not result then return failed(result)end
S.saveError=nil
updateHead()S.fire('saved')if S.Log then S.Log.keep()end
return true
end
function S.readFile(name)if not(ctx and ctx.storage)then return end
local best,bn,source
for _,f in ipairs({name,name..'b'})do
local s=read(f)if s then
local k=tonumber(s:match('\n#(%d+)$'))or 0
local good,t=pcall(S.parse,(s:gsub('\n#%d+$','')))if good and type(t)=='table'and(not bn or k>bn)then best,bn,source=t,k,f end
end
end
return best,bn,source
end
function S.keepFile(name,body)if not(ctx and ctx.storage)then return false end
local _,n,f=S.readFile(name)
local ok=S.writeFile(f==name..'b'and name or name..'b',body..'\n#'..((n or 0)+1))if not ok and S.Log then S.Log.err('save',name..' write failed')end
return ok
end
local function install(st)S.fire('load',st)if st.build~=S.ver then st.news={}end
S.W.size(st.sz)S.st,S.W.own,S.W.graph,S.Town.cache=st,nil,nil,{}
S.W.riv,S.W.nets=nil,nil
if S.Map then S.Map.forget();S.Map.center,S.Map.sel,S.Map.trace,S.Map.pin=nil,nil,nil,nil end
if S.TownArt then S.TownArt.forget()end
S.W.reach(-1)S.saveError,S.recovered=nil,nil
return true
end
function S.restore(s)if not(ctx and ctx.storage)then return false end
local ok,st,body=pcall(decode,s)if not ok or not st then return false end
if not commit(body)then return failed()end
install(st)updateHead()return true
end
function S.load()if not(ctx and ctx.storage)then return false end
local a,f,b,g=copies()for i=1,2 do
if a then
local ok,st=pcall(decode,a)
if ok and st then
active=f
install(st)updateHead()if i==2 then
S.recovered=S.L('Загружена резервная копия.','Loaded the backup save.')S.note(S.recovered)end
return true
end
if S.Log then S.Log.err('load','invalid '..f)end
end
a,f=b,g
end
return false
end
function S.forget()
if ctx and ctx.storage then
for _,name in ipairs({FILE,FILE2,HEAD})do pcall(ctx.storage.remove,ctx.storage,name)end
end
seq,active,header=nil,nil,false
S.fire('forgot')end
end
do
local S=Sim
local L,K,W,Town,Hero,A,U,Scene=S.L,S.K,S.W,S.Town,S.Hero,S.A,S.U,S.Scene
local scr=U.screens
local min,max,clamp=math.min,math.max,S.clamp
local Th={}S.Things=Th
local IDX={'1 1 100 1850 9999 24 5 7 0 x','5 2 100 1850 9999 30 1 2 0 x','2 1 100 1850 9999 440 12 25 0 xo1','2 2 100 1850 9999 1120 14 30 0 xo1','3 1 100 1850 9999 720 25 30 0 x','4 2 100 1850 9999 360 8 10 0 x','6 2 100 1850 9999 960 28 60 0 x','6 3 100 1925 9999 2200 65 120 0 x',
'6 2 100 1910 9999 880 32 40 0 x','3 3 100 2000 9999 2600 2 3 0 x','6 1 100 1850 9999 320 4 0 0 xb1','6 2 100 1910 9999 640 8 0 0 xb2','6 2 100 1920 9999 1360 16 0 0 xb3','6 3 100 1955 9999 2480 26 0 0 xb4','5 1 100 1850 9999 240 7 10 0 xo3','5 3 100 1930 9999 1920 4 4 0 xo4',
'2 1 100 1850 9999 880 18 35 0 xo2','1 1 95 0 9999 40 4 5 0 n','1 1 55 0 9999 80 7 8 0 nE','1 2 45 1870 9999 160 10 14 0 ngS','1 2 70 0 9999 120 2 3 0 ng','1 1 70 0 9999 80 1 2 0 ng','1 2 75 1860 9999 160 4 8 0 ng','1 1 50 0 9999 160 9 7 0 ng',
'1 2 65 0 9999 200 12 10 0 ng','1 1 70 0 9999 120 8 7 0 ng','1 1 80 0 9999 120 2 3 0 ng','2 1 70 0 9999 560 16 30 45 kMo5','2 1 60 0 9999 240 5 12 30 kMo6','2 2 55 0 9999 360 3 40 40 kgMo7','2 2 45 0 9999 320 1 2 50 kgMo8','2 1 75 0 9999 160 6 15 50 k',
'2 1 55 0 9999 120 1 8 24 kZo7','2 2 60 1860 9999 280 2 2 10 kg','2 1 65 0 9999 200 3 4 35 k','3 2 45 0 9999 640 18 80 200 kM','3 2 45 1898 1965 1360 70 200 250 kH','3 1 55 1926 9999 1200 50 140 250 kHM','3 2 60 1951 9999 3400 140 600 300 kH','3 1 50 1870 9999 1520 90 250 260 kHM',
'3 1 55 0 9999 240 8 15 150 kgM','3 2 40 1895 9999 1280 11 16 180 k','3 1 65 1893 1975 320 20 50 120 kHM','3 1 55 0 9999 160 30 100 120 kgH','3 1 40 0 9999 80 32 90 500 kg','3 2 50 1905 9999 960 1 1 220 kgMo0','3 1 65 0 9999 200 10 30 70 k','4 1 70 0 9999 200 15 20 3 kgM',
'4 1 60 0 9999 120 3 3 12 kgM','4 1 55 0 9999 280 6 8 12 kM','4 1 55 0 9999 320 9 10 12 kM','4 2 45 0 9999 480 14 15 14 kM','4 1 60 0 9999 200 7 9 14 kg','4 2 45 1895 9999 360 8 10 12 kM','4 1 65 1850 9999 120 3 4 0 n','5 1 70 0 1962 160 3 3 0 n',
'5 1 70 1936 9999 240 1 1 6 k','5 1 65 1840 9999 120 4 4 5 kE','5 1 70 1860 9999 200 1 1 0 n','5 2 45 1890 9999 240 1 1 0 n','5 1 80 1865 9999 160 3 6 0 nM','6 1 80 0 9999 80 2 3 12 ko9','6 1 60 1900 9999 240 4 4 60 kM','6 1 60 1907 9999 280 8 13 80 kM',
'7 1 70 0 9999 80 3 20 1 fgW','7 1 60 0 9999 160 5 12 0 ngM','7 2 45 0 9999 280 3 6 150 fgM','7 2 40 0 9999 1200 1 1 400 kgMoa','7 1 80 1860 9999 80 0 0 0 n','7 1 100 0 9999 120 5 6 0 ngh0','7 1 100 0 9999 80 2 3 200 fgh1','7 1 100 0 9999 200 15 16 0 ngh2',
'7 1 100 0 9999 360 1 2 60 kgh3o8','7 1 100 0 9999 320 6 10 300 fgh4','7 1 100 0 9999 240 4 4 0 ngh5','7 1 100 0 9999 400 5 12 80 kgh6o8','7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}
local GOODS=S.data(13326,79,79,nil)local CARS=S.data(13405,18,18,nil)local LINES=S.data(13423,20,20,nil)local DEP={{'077','077'},{'0Bq','0Bq'},{'0EP','0EP'},{'0zk','0zk'},{'0zl','0zl'},{'0zm','0zm'},{'0zn','0zn'},{'0zo','0zo'}}
local ILL={'02g','02g'}local WARM={'0zp','0zp'}local LIT={[0]=0,8,18,40,65}local N=#IDX
local dep=1
local function gear()local st=S.st
local g=st.gear
if not g then g={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};st.gear=g end
return g
end
local function bagOf()local h=S.st.hero;local b=h.things;if not b then b={};h.things=b end;return b end
local function line(i)return S.T(LINES:get(i))end
local function ix(id)local d,c,s,y,z,p,kg,l,n,f=IDX[id]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(d),tonumber(c),tonumber(s),tonumber(y),tonumber(z),tonumber(p),tonumber(kg),tonumber(l),tonumber(n),f
end
local function flag(id,f)return IDX[id]:find(f,-9)~=nil end
local function slotOf(id)return IDX[id]and IDX[id]:match('o(%w)')end
local function name(id)return S.T(GOODS:get(id)[1])end
local function dec(n)return n%10==0 and tostring(n//10)or n//10 ..'.'..n%10 end
local function own(id)local n=S.st.hero.things;n=n and n[id];return type(n)=='number'and n or 0 end
local function worn(id)local b,g,s=bagOf(),gear(),slotOf(id)if not s or own(id)<=0 or g.off[id]then return false end
for k in pairs(b)do if k<id and own(k)>0 and not g.off[k]and slotOf(k)==s then return false end end
return true
end
local function load()local kg,l=0,0
for id in pairs(bagOf())do
local n=own(id)if IDX[id]and n>0 then
local _,_,_,_,_,_,w,v=ix(id)if worn(id)then n=n-1 end
kg,l=kg+w*n,l+v*n
end
end
return kg,l
end
local function carNow()local g,h=gear(),S.st.hero;local v=g.cars[g.car or 0];if v and v.t==h.town then return v end end
local function room()
local h,g=S.st.hero,gear()local kg=80+20*(h.stats and h.stats[1]or 4)-(h.body and S.BodyParts.works(h,'legs')>=1 and 40 or 0)local l=40+LIT[g.bag]*10
local v=carNow()if v then local c=CARS:get(v.m);kg,l=kg+c.kg*10,l+c.l*10 end
return kg,l
end
local function full(id)
local s=slotOf(id)if s and own(id)==0 then
local free=true
for k in pairs(bagOf())do if worn(k)and slotOf(k)==s then free=false end end
if free then return end
end
local _,_,_,_,_,_,w,v=ix(id)local kg,l=load()local mk,ml=room()if kg+w>mk then return L(-3956)end
if l+v>ml then return L(-3957)end
end
local function give(id,weeks)local b,g=bagOf(),gear()local n=own(id)b[id]=n+1
if n==0 then
local _,_,_,_,_,_,_,_,life=ix(id)if life>0 then g.w[id]=weeks or life end
if id==4 then S.st.hero.dress=100 end
end
end
local function take(id)local b,g=bagOf(),gear()local n=own(id)if n<=0 then return false end
local _,_,_,_,_,_,_,_,life=ix(id)b[id]=n>1 and n-1 or nil
g.w[id]=n>1 and life>0 and life or nil
if n==1 then g.off[id]=nil end
return true
end
local function homeHere(t)local home=S.st.hero.home;return home~=nil and home.town==t.id end
local function note(pair,a)S.news(pair,0,a)end
local F0
local function facts(t)local st=S.st
if F0 and F0.t==t.id and F0.day==st.day and F0.seed==st.seed then return F0 end
local pop=Town.pop(t)local _,y=W.xy(t.cells[1])local works=Town.count(t,'factory')+Town.count(t,'plant')+Town.count(t,'workshop')>0
F0={t=t.id,day=st.day,seed=st.seed,cls=pop<150 and 1 or pop<1500 and 2 or 3,food=Town.has(t,'food'),goods=Town.has(t,'goods'),med=Town.has(t,'medicine')or Town.has(t,'heal1'),z=min(3,y*3//W.h+1),sea=Town.count(t,'fishery')+Town.count(t,'port')>0,made=works,mart=Town.count(t,'market')>0 or Town.has(t,'ads'),pay=Town.wage(t,100)}
return F0
end
local function month()return S.year()*12+S.month()end
local function makes(t,id,F)return F.made and flag(id,'M')and S.hash(t.id,id,7)%3==0 end
local function stock(t,id,F,mon)local d,cls,seen,from,to,_,_,_,_,fl=ix(id)local y=S.year()if y<from or y>to then return 0 end
if d==1 then if not F.food then return 0 end elseif d==5 then if not F.med then return 0 end elseif not F.goods then return 0 end
if id<18 then return F.cls>=cls and 3+(t.id+id)%6 or 0 end
local here=fl:match('h(%d)')if here then return t.id%10==tonumber(here)and 4 or 0 end
if makes(t,id,F)then return 6+t.id%4 end
if F.cls<cls or F.cls==1 and d==4 then return 0 end
local ch=seen-(F.cls==1 and 22 or F.cls==2 and 6 or 0)if fl:find('S',1,true)then ch=ch+(F.z==3 and 45 or F.z==1 and-22 or 0)end
if fl:find('Z',1,true)and F.z~=3 then ch=ch-40 end
if fl:find('E',1,true)then ch=ch+(F.sea and 45 or-35)end
if fl:find('W',1,true)then local m=S.month();ch=ch+(m>=4 and m<=9 and 25 or-35)end
if(S.hash(t.id*97+id*13,5)%100+S.hash(t.id*89+id*7,mon)%100)//2>=ch then return 0 end
return 2+S.hash(t.id+id,mon+9)%4+(F.cls>=3 and 2 or 0)end
local function left(t,id)local F,g=facts(t),gear()
local q=F.q
if not q then
q={}local mon=month()for k=1,N do q[k]=stock(t,k,F,mon)end
F.q=q
end
return q[id]-(g.b[t.id*100+id]or 0)end
local function price(t,id)local F=facts(t)local _,_,_,_,_,p,_,_,_,fl=ix(id)local m=100
if id>=18 then
local here=fl:match('h(%d)')if here then m=t.id%10==tonumber(here)and 80 or 145
else
local made=makes(t,id,F)m=made and 65 or 85+S.hash(t.id*53+id,8)%31
if F.cls==1 and not made then m=m*112//100 end
if fl:find('S',1,true)then m=m*(F.z==3 and 60 or F.z==1 and 160 or 100)//100 end
end
end
return max(1,S.px(p*m//100*F.pay//100)),p
end
local function payout(t,id)
local p=price(t,id)local _,_,_,_,_,_,_,_,life,fl=ix(id)if id<18 then return max(1,p*55//100)end
if fl:find('h%d')then return max(1,p*8//10)end
if id==68 then return p*3//4 end
local w=gear().w[id]return max(1,p*(life>0 and w and clamp(w*100//life,20,100)or 100)//200)
end
local function shut()local h=S.st.hero
if h.jail or h.army or h.dead then return L(-3958)end
if S.st.min>=720 then return S.F(L(-465),S.clock(720))end
end
local function has(id)
if id==1 then return S.st.hero.stock>=2 end
local tier=IDX[id]:match('b(%d)')if tier then return gear().bag==tonumber(tier)end
return own(id)>0
end
local function buy(t,id,away)local h,g=S.st.hero,gear()local no=shut()if no then return no end
if left(t,id)<=0 then return L(-3959)end
local p=price(t,id)if h.cash<p then return L(-3960)end
local tier=IDX[id]:match('b(%d)')if tier then
if tonumber(tier)<=g.bag then return L(-3961)end
elseif id==1 then
if h.stock>18 then return L(-471)end
elseif not away then
if id==7 and own(7)>0 then return L(-3962)end
no=full(id)if no then return no end
end
local put=not away and slotOf(id)and own(id)==0
S.pay('hero',{t.id,'biz'},p,'goods')g.b[t.id*100+id]=(g.b[t.id*100+id]or 0)+1
if tier then g.bag=tonumber(tier)elseif id==1 then h.stock=h.stock+2
elseif away then g.loc[t.id*100+id]=(g.loc[t.id*100+id]or 0)+1;return L(-3963)else
local first=own(id)==0
give(id)
local e=GOODS:get(id)if first and e.start then Th.fx(e.start,t)end
if put and worn(id)then return S.T(e[1])..L(-3964)end
end
end
local function sell(t,id)local h,g=S.st.hero,gear()
local no=shut()if no then return no end
if not has(id)or IDX[id]:find('b%d')then return L(-3965)end
local pay=payout(t,id)if t.biz<pay then return L(-3966)end
if id==1 then h.stock=h.stock-2 else take(id)end
S.pay({t.id,'biz'},'hero',pay,'goods')g.b[t.id*100+id]=(g.b[t.id*100+id]or 0)-1
end
local function used(t)local g,out,F=gear(),{},facts(t)if Town.count(t,'market')==0 then return out end
local mon,y=month(),S.year()for k=1,F.cls+1 do
local id=18+S.hash(t.id*41+k*17,mon+3)%(N-17)
for _=18,N do
local _,_,_,from,to,p,_,_,life,fl=ix(id)if fl:sub(1,1)=='k'and life>=30 and not fl:find('h%d')and p>=200 and y>=from and y<=to+25 then break end
id=id>=N and 18 or id+1
end
local dup=g.used[t.id*100+id]for _,o in ipairs(out)do dup=dup or o==id end
if not dup then out[#out+1]=id end
end
return out
end
local function usedPrice(t,id)local _,_,_,_,_,p=ix(id);return max(1,p*(30+S.hash(id+t.id,month())%20)//100)end
local function buyUsed(t,id)local h,g=S.st.hero,gear()local no=shut()if no then return no end
local p=usedPrice(t,id)if h.cash<p then return L(-3960)end
if own(id)>0 then return L(-3967)end
local home=flag(id,'H')and homeHere(t)if not home and full(id)then return L(-3968)end
local dud=S.hash(id*3+t.id,month()+1)%100<22
S.pay('hero',{t.id,'folk'},p,'goods')g.used[t.id*100+id]=true
if dud then return L(-3969)end
if home then g.loc[t.id*100+id]=(g.loc[t.id*100+id]or 0)+1;return L(-3963)end
local _,_,_,_,_,_,_,_,life=ix(id)give(id,max(4,life//2))return L(-3970)end
function Th.fx(fx,t)S.Self.apply(fx,{why='ill',town=t,unit=1,to='biz',pay='goods'})end
local function use(id)local h,t=S.st.hero,Hero.town()
if own(id)<=0 then return end
local e=GOODS:get(id)local text=S.T(e[1])..'. 'if id==2 then
if not h.ill then return L(-513)end
if h.ill.sev==2 then return L(-514)end
h.ill.len=h.ill.len-3
take(id)return L(-515)end
if not flag(id,'n')then return end
local fx=e.fx or{}if fx.food and h.food>=96 and not fx.mood then return L(-3971)end
take(id)
if e.lottery then
local r=S.rnd(1000)local win=(r<=2 and 250 or r<=12 and 40 or r<=50 and 10 or r<=143 and 3 or 0)*40
if win==0 then Hero.fx({mood=-1});return text..line(12+S.rnd(3))end
S.pay('world','hero',win,'lottery')Hero.fx({mood=win>=400 and 12 or 5})return text..S.money(win)..L(-3972)
end
Th.fx(fx,t)text=text..S.T(e[2])..'.'if e.risk and S.rnd(100)<=e.risk[1]then Th.fx(e.risk[2],t);text=text..' '..S.T(e.risk[3])end
local kids=e.kids and S.st.fam and S.st.fam.kids
if kids and kids[1]then
for _,k in ipairs(kids)do if k.bond then k.bond=clamp(k.bond+e.kids,0,100)end end
text=text..L(-3973)end
if e.guide then
local far,a,b=W.reach(h.town)for id,d in pairs(far)do
if id~=h.town and not h.seen[id]then
if not a or d<far[a]then a,b=id,a elseif not b or d<far[b]then b=id end
end
end
for k=1,2 do
local c=S.st.towns[k==1 and a or b or 0]
if c then
local s=S.F(L(-3974),Town.name(c),S.money(Hero.pay(c,1)),S.money(Town.rent(c,K.list[K.by.house])))note({'0+7','0+7'},s)
text=text..(k==1 and L(-3976)or'; ')..s
end
end
end
return text
end
local function dress(id)local g,s=gear(),slotOf(id)if not s or own(id)<=0 then return end
if worn(id)then
g.off[id]=true
local kg,l=load()local mk,ml=room()if kg>mk or l>ml then g.off[id]=nil;return L(-3977)end
else
g.off[id]=nil
for k in pairs(bagOf())do if k~=id and slotOf(k)==s then g.off[k]=true end end
if id==4 then S.st.hero.dress=100 end
end
end
function Th.pack(tier)gear().bag=max(gear().bag,tier)end
function Th.has(id)return own(id)>0 end
Th.worn,Th.give,Th.take,Th.name=worn,give,take,name
function Th.bonus(kind)local n=0
for id in pairs(bagOf())do
if id>=18 and own(id)>0 then local v=GOODS:get(id)[kind];n=n+(v==true and 1 or v or 0)end
end
return min(n,30)end
function Th.mech()return gear().mech end
S.on('week',function()local st=S.st
local h=st.hero
if not h or h.dead then return end
local g,b,t=gear(),bagOf(),Hero.town()local mon=month()if g.mon~=mon then g.mon,g.b,g.used=mon,{},{}end
if g.cb~=st.day//14 then g.cb,g.cs=st.day//14,{}end
local F,home=facts(t),homeHere(t)local sum={mood=0,stress=0,health=0,energy=0,cash=0,food=0}local craft,m=0,S.month()
local function work(id,carried)local e=GOODS:get(id)local on=not(e.hot and(m<6 or m>8))and not(e.cold and not S.winter())and not(e.hands and not(h.job and h.job.tier==1))and not(e.water and not(F.sea or W.around(t,'w')>0))and not(flag(id,'H')and not home)if on then
for k,v in pairs(e.wk or sum)do if e.wk then sum[k]=sum[k]+v end end
if e.craft and(st.day//7)%e.craft==0 then craft=craft+1 end
if e.bad and S.rnd(100)<=e.bad[1]then Th.fx(e.bad[2],t);note(e.bad[3])end
end
if not carried then return end
local lose=e.lose
if lose and S.rnd(100)<=lose[1]and not(lose[3]and F.cls<lose[3])and not h.jail then take(id);note(lose[2]);return end
local _,d,_,_,_,_,_,_,life=ix(id)local w=(g.w[id]or(life>0 and life or 50))-1
g.w[id]=w
if w<=0 then
take(id)note(d==4 and{'0+A','0+A'}or id==65 and{'0+B','0+B'}or d==5 and{'0+C','0+C'}or{'0+D','0+D'},{e[1][1],e[1][2]})
end
end
local ids={}for id in pairs(b)do if id>=18 and own(id)>0 and not flag(id,'n')then ids[#ids+1]=id end end
table.sort(ids)for _,id in ipairs(ids)do work(id,true)end
if home then
ids={}for key,n in pairs(g.loc)do if key//100==t.id and n>0 and key%100>=18 and flag(key%100,'H')and own(key%100)==0 then ids[#ids+1]=key%100 end end
table.sort(ids)for _,id in ipairs(ids)do work(id)end
end
Th.fx({mood=clamp(sum.mood,-5,7),stress=clamp(sum.stress,-7,5),health=sum.health>0 and min(2,sum.health)or nil,energy=clamp(sum.energy,-8,8),food=clamp(sum.food,0,14),cash=sum.cash~=0 and sum.cash or nil},t)
if craft>0 and h.skill<45 then h.skill=h.skill+min(2,craft)end
if worn(4)then h.dress=100 end
for _,v in ipairs(g.cars)do
if not(h.home and h.home.town==v.t and S.House and S.House.has('garage'))then
v.w=v.w+1
if v.w>=20 then v.w=0;v.c=max(1,v.c-1)end
end
end
end)S.on('night',function(where)
local st=S.st
local h=st.hero
if not h or h.dead then return end
if where=='street'and own(7)>0 then Hero.fx({health=S.winter()and 3 or 1,mood=3,energy=15})end
local ill=h.ill
if ill and ill.days==0 and ill.sev==1 and S.winter()and(worn(17)or own(29)>0 or own(76)>0)and S.rnd(100)<=40 then
h.ill=nil
local n=st.news[1]if n and n[3]==ILL[1]then n[3],n[4]=WARM[1],WARM[2]end
end
end)local shift0=A.by.shift.run
A.by.shift.run=function(h,t,i,x)local out=shift0(h,t,i,x)local job=h.job
if job and job.tier==1 and worn(3)then h.energy=min(100,h.energy+4)end
if job and own(5)>0 and h.shifts%12==0 and h.skill<K.tier[job.tier].top then h.skill=h.skill+1 end
if own(6)>0 and h.shifts%3==0 then local g=gear();if g.mech<45 then g.mech=g.mech+1 end end
return out
end
local apply0=A.by.apply.run
A.by.apply.run=function(h,t,i,x)local out=apply0(h,t,i,x)
if h.tried[x.plot*10+x.tier]and S.rnd(100)<=Th.bonus('job')*3 then
h.tried[x.plot*10+x.tier]=nil
out=out..' '..L(-3982)end
return out
end
local function fixCost(v)return max(160,CARS:get(v.m).cost*45//1000//((homeHere(Hero.town())and S.House and S.House.has('garage'))and 2 or 1))end
local function value(v)return max(120,CARS:get(v.m).cost*(100+55*v.c)//1000)end
function Th.worth()local n,c=0,0;for _,v in ipairs(gear().cars)do n,c=n+value(v),c+1 end return n,c end
local function sharp()return gear().mech>=20 end
local function game(id,args,done)
if S.Games and S.Games[id]then return S.Games[id](args,done)end
done(clamp(10+gear().mech+Hero.q(3)*8+Hero.q(4)*4+S.rnd(50),0,100))end
local function stars(score)return score<30 and 0 or score<55 and 1 or score<80 and 2 or 3 end
local function pass(n)local st=S.st;st.min=min(S.DAY,st.min+n)end
local offer
local function offers(t)local b,g=S.st.day//14,gear()if not(offer and offer.t==t.id and offer.b==b and offer.seed==S.st.seed)then
local F,y,can,seen=facts(t),S.year(),{},{}offer={t=t.id,b=b,seed=S.st.seed}for m=1,CARS.n do
local c=CARS:get(m)if y>=c.from and y<=c.to+22 and(c.k~='boat'or F.sea or W.around(t,'w')>0)then can[#can+1]=m end
end
for k=1,F.mart and#can>0 and 3+F.cls or 0 do
local m=can[S.hash(t.id*71+k,b+91)%#can+1]if not seen[m]then
seen[m]=true
local c=CARS:get(m)local new=y<=c.to and S.hash(t.id*73+k,b+92)%3==0 and(c.k~='car'or F.cls>=2)local cond=new and 10 or 2+S.hash(t.id*79+k,b+93)%8
local said=new and 10 or min(9,cond+S.hash(t.id*83+k,b+94)%3)offer[#offer+1]={m=m,new=new,cond=cond,said=said,who=S.hash(t.id+k*7,b+96)%8+1,price=max(160,c.cost*(new and 1000 or 160+65*said)//1000*(y>c.to and 80 or 100)//100*(89+S.hash(t.id*89+k,b+95)%27)//100)}
end
end
end
local out={}for _,o in ipairs(offer)do if g.cs[t.id*100+o.m]~=2 then out[#out+1]=o end end
return out
end
local function buyCar(t,o)local h,g=S.st.hero,gear()if h.cash<o.price then return S.F(L(-3983),S.money(o.price-h.cash))end
if#g.cars>=4 then return L(-3984)end
S.pay('hero',{t.id,o.new and'biz'or'folk'},o.price,'vehicle')g.cs[t.id*100+o.m]=2
g.cars[#g.cars+1]={m=o.m,c=o.cond,t=t.id,w=0}
g.car=#g.cars
note({'0+H','0+H'},S.T(CARS:get(o.m)[1])..', '..S.money(o.price))if o.said>o.cond then return S.F(L(-3986),o.said,o.cond)end
end
local function sellCar(i)local g,t=gear(),Hero.town()local v=g.cars[i]if not v or v.t~=t.id then return end
local got=value(v)local who=t.biz>=got and'biz'or t.folk>=got and'folk'if not who then return L(-3987)end
S.pay({t.id,who},'hero',got,'vehicle')table.remove(g.cars,i)g.car=g.cars[1]and 1 or nil
return S.F(L(-657),S.money(got))end
local function service(v)local h,t=S.st.hero,Hero.town()local n=fixCost(v)if v.c>=9 then return L(-1568)end
if h.cash<n then return S.F(L(-1460),S.money(n))end
S.pay('hero',{t.id,'biz'},n,'repair')v.c=min(10,v.c+4)return L(-3988)end
local function selfFix(v)
local st,h,g=S.st,S.st.hero,gear()if v.c>=9 then return L(-1568)end
if g.fix==st.day then return L(-3989)end
if h.energy<22 then return L(-3990)end
if st.min+120>S.DAY then return L(-466)end
g.fix=st.day
pass(120)h.energy=h.energy-12
game(CARS:get(v.m).k=='car'and S.rnd(3)>1 and'motor'or'wheel',{id='fix_home',lv=g.mech},function(score)local n=stars(score)
v.c=clamp(v.c+({-1,2,4,6})[n+1],1,10)g.mech=min(100,g.mech+n)S.note(n==0 and L(-3991)or S.F(L(-3992),n,v.c))
end)end
function Th.unable(c)if not c then local v=carNow();c=v and CARS:get(v.m)end
if not c then return end
local BP,h=S.BodyParts,S.st.hero
if c.k=='car'then return BP.able(h,'drive')end
if c.k=='cart'and c.kg<=10 then return BP.able(h,'cycle')end
return BP.able(h,'see')
end
function Th.ride(road)local g,v=gear(),carNow()if not v then return end
local c=CARS:get(v.m)if Th.unable(c)then return end
if c.k=='boat'and road then
for k=1,2 do local q=S.st.towns[road[k]];if Town.count(q,'fishery')+Town.count(q,'port')==0 and W.around(q,'w')==0 then return end end
end
return{id='own',name=c[1],per=c.per,add=10,fare=c.fare,tire=c.tire,own=g.car}end
local VIEW={cond='c',fuel='fuel',town='t'}function Th.vehicle()local v=carNow()if not v then return end
local c=CARS:get(v.m)return setmetatable({},{__index=function(_,k)
if k=='cond'then return v.c elseif k=='town'then return v.t elseif k=='kind'then return c.k elseif k=='name'then return c[1]elseif k=='tank'then return c.k=='car'and 20 or nil elseif k=='fuel'then return c.k=='car'and(v.fuel or 20)or nil end
end,__newindex=function(_,k,x)if VIEW[k]then v[VIEW[k]]=x end end})
end
local function rideBtn(b,road,to,label,at)local m=Th.ride(road)if not m then return end
local mins,fare=W.leg(road,m)if S.Road and CARS:get(carNow().m).k~='boat'then
table.insert(b,at or#b+1,{'b',label..S.T(m.name),function()S.Road.start('ride',to)end,S.span(mins)})
return
end
local a,x=A.by.go,{to=to,mode=m}table.insert(b,at or#b+1,{'b',label..S.T(m.name),function()local ok=A.run(a,nil,x)if S.st.hero.dead then S.forget();U.home('dead')elseif ok then
local c=Hero.town().cells[1]if S.Map then S.Map.pin,S.Map.center=c,c end
U.home('map')end
end,S.span(mins)..(fare>0 and' · '..S.money(fare)or''),A.can(a,nil,x)})end
function Th.fixCost()local v=carNow();return v and fixCost(v)end
local go0=A.by.go.run
A.by.go.run=function(h,t,i,x)local e0=h.energy
local out=go0(h,t,i,x)local m=x.mode
if m.id=='foot'and own(28)>0 then h.energy=h.energy+(e0-h.energy)*15//100 end
local v=m.own and gear().cars[m.own]if v then
v.t,v.w=h.town,v.w+1
local c=CARS:get(v.m)local cart=c.brk==0 and c.k=='cart'if S.rnd(100)<=(cart and 12-v.c or c.brk*(13-v.c)//10)then Scene.push('th_break',{s=S.rnd(cart and 2 or 4),p=fixCost(v)})end
end
return out
end
Scene.def('th_break',{t={'0+P','0+P'},x=function(a)return line(8+a.s)..(a.tried and' '..L(-3994)or'')end,o={{function(a)return a.s<=2 and L(-3995)or L(-3996)end,
function(a)local g=gear()game(a.s<=2 and'wheel'or'motor',{id='fix_way',lv=g.mech},function(score)local n=stars(score)local text
if n==0 and a.s>2 and take(9)then n=1;text=L(-3997)end
local mins=({40,35,25,15})[n+1]pass(mins)Hero.fx({energy=-5})if n>0 then
g.mech=min(100,g.mech+n)text=(text or'')..S.F(L(-3998),n,mins)else
text=L(-3999)
Scene.push('th_break',{s=a.s,p=a.p,tried=true})end
local e=S.st.scenes and S.st.scenes[1]if e and e.id=='th_break'then e.out=text else S.note(text)end
end)return false
end,can=function(a)if a.tried then return L(-3994)end end},
{function(a)return S.F(L(-4000),S.money(a.p))end,function(a)S.pay('hero',{S.st.hero.town,'biz'},a.p,'repair')pass(50)return L(-4001)
end,can=function(a)if S.st.hero.cash<a.p then return S.F(L(-4002),S.money(a.p))end end},{{'0+Z','0+Z'},function()
pass(150)return L(-4004)
end}}})local function said(text)if text then S.note(text)end end
local function plate(y,h)U.round(8,y,464,h,10)end
local function right(y,s,n,heavy)local x=464-U.width(s,n);if heavy then U.bold(x,y,s,n)else U.text(x,y,s,n)end end
local function small(x,y,s,w)U.text(x,y,s,U.width(s,16)>w and 14 or 16)end
local function shelfCard(t,id,y,closed)local e=GOODS:get(id)local pr,base=price(t,id)local _,_,_,_,_,_,kg,l,life,fl=ix(id)local qty,mine=left(t,id),has(id)local now,tier=fl:sub(1,1)=='n',fl:find('b%d')plate(y,88)U.bold(16,y+5,S.T(e[1]),20)right(y+7,dec(kg)..L(-4005)..dec(l)..L(-4006)..(id>=18 and(pr*5<=base*4 and L(-4007)or pr*4>=base*5 and L(-4008))or''),16)
if e[2]then small(16,y+30,S.T(e[2]),446)end
local w=mine and life>0 and gear().w[id]U.text(16,y+58,(qty>0 and qty..L(-4009)or'')..(w and L(-4010)..w or mine and(worn(id)and L(-4011)or L(-4012))or''),16)if mine and(now or id==2)then U.btn(138,y+44,100,40,L(-4013),function()said(use(id))end)
elseif qty>0 and not tier and not now and id>1 and not closed and homeHere(t)then U.btn(138,y+44,100,40,L(-4014),function()said(buy(t,id,true))end)end
if closed then return end
if mine and not tier then U.btn(241,y+44,114,40,L(-4015)..S.money(payout(t,id)),function()said(sell(t,id))end)end
if qty>0 then U.btn(358,y+44,112,40,L(-4016)..S.money(pr),function()said(buy(t,id))end,true)end
end
local function usedCard(t,id,y,closed)local e=GOODS:get(id)plate(y,88)U.bold(16,y+5,S.T(e[1]),20)right(y+7,L(-4017)..S.money((price(t,id))),16)
small(16,y+30,S.T(e[2]),446)U.text(16,y+58,L(-4018),16)if not closed then U.btn(344,y+44,126,40,L(-4016)..S.money(usedPrice(t,id)),function()said(buyUsed(t,id))end,true)end
end
scr.shop=function()
local t=Hero.town()local F,g=facts(t),gear()local list,n={},{0,0,0,0,0,0,0,0}for id=1,N do
if left(t,id)>0 or has(id)then
local d=IDX[id]:byte(1)-48
n[d]=n[d]+1
if d==dep then list[#list+1]=id end
end
end
local second=used(t)n[8]=#second
if dep==8 then list=second end
local kg,l=load()local mk,ml=room()local closed=shut()local b={{'h',F.goods and L(-4019)or L(-4020)},{'s',L(-4021)..dec(kg)..'/'..dec(mk)..L(-4022)..dec(l)..'/'..dec(ml)..L(-4023)..S.money(t.biz)},
{'img',94,function(_,_,y)for k=1,8 do U.btn(8+(k-1)%4*117,y+(k-1)//4*45,113,41,S.T(DEP[k])..' '..n[k],function()dep=k;U.page=1 end,nil,k==dep)end
end}}if closed then b[#b+1]={'s',closed}end
if#list==0 then
b[#b+1]={'t',L(-4024)}
end
for _,id in ipairs(list)do
b[#b+1]={'img',93,function(_,_,y)if dep==8 then usedCard(t,id,y,closed)else shelfCard(t,id,y,closed)end end}end
return b
end
scr.bag=function()local t=Hero.town()local g,things,F=gear(),bagOf(),facts(t)local kg,l=load()local mk,ml=room()
local b={{'h',line(16+g.bag)},{'bar',L(-4025)..dec(mk)..L(-4026),kg*100//mk,dec(kg)},{'bar',L(-4027)..dec(ml)..L(-4028),l*100//ml,dec(l)},{'gap',6}}S.Archive.rows(b)local ids={}for id in pairs(things)do if IDX[id]and own(id)>0 then ids[#ids+1]=id end end
table.sort(ids,function(x,y)local p,q=worn(x),worn(y);if p~=q then return p end;return x<y end)if#ids==0 then b[#b+1]={'t',L(-4029)}end
for _,id in ipairs(ids)do
b[#b+1]={'img',72,function(_,_,y)
local e,on,q=GOODS:get(id),worn(id),own(id)local w=g.w[id]local act=(flag(id,'n')or id==2)and L(-4013)or slotOf(id)and(on and L(-4030)or L(-4031))plate(y,66)U.bold(18,y+6,(on and L(-4032)or'')..S.T(e[1])..(q>1 and' x'..q or''),20)
local s=(w and L(-4033)..w..(e[2]and' · 'or'')or'')..(e[2]and S.T(e[2])or'')for k,row in ipairs(U.wrap(s,14,act and 312 or 440))do if k<=2 then U.text(18,y+14+k*16,row,14)end end
if act then U.btn(338,y+9,128,48,act,function()if slotOf(id)then said(dress(id))else said(use(id))end end)end
end}end
b[#b+1]={'gap',6}if F.food or F.goods then b[#b+1]={'b',F.goods and L(-4019)or L(-4020),U.link('shop')}end
b[#b+1]={'b',L(-4034),U.link('th_store'),nil,not homeHere(t)and L(-462)or nil}
b[#b+1]={'b',L(-4035),U.link('garage')}return b
end
scr.th_store=function()local t=Hero.town()local g,things=gear(),bagOf()local b={{'h',L(-4034)}}if not homeHere(t)then b[#b+1]={'t',L(-462)};return b end
local ids={}for key,n in pairs(g.loc)do if key//100==t.id and n>0 then ids[#ids+1]=key%100 end end
table.sort(ids)for _,id in ipairs(ids)do
local key=t.id*100+id
b[#b+1]={'b',L(-4036)..name(id)..' x'..g.loc[key],function()if id==7 and own(7)>0 then return said(L(-3962))end
if full(id)then return said(L(-3968))end
g.loc[key]=g.loc[key]>1 and g.loc[key]-1 or nil
give(id)end}end
ids={}for id in pairs(things)do if IDX[id]and own(id)>(worn(id)and 1 or 0)then ids[#ids+1]=id end end
table.sort(ids)
if#ids>0 then b[#b+1]={'gap',8}end
for _,id in ipairs(ids)do
b[#b+1]={'b',L(-4037)..name(id),function()local w=g.w[id]if take(id)then g.loc[t.id*100+id]=(g.loc[t.id*100+id]or 0)+1;if own(id)==0 then g.w[id]=nil elseif w then g.w[id]=w end end
end}end
if#b==1 then b[#b+1]={'t',L(-4029)}end
return b
end
local function icon(gr,c,x,y)local w,i=c.w,c.i
for k=1,#w,2 do
local cx,r=x+w[k],w[k+1]local q=r*7//10
gr:polyline({cx-r,y,cx-q,y-q,cx,y-r,cx+q,y-q,cx+r,y,cx+q,y+q,cx,y+r,cx-q,y+q,cx-r,y})
U.fill(cx-1,y-1,3,3)end
for _,s in ipairs(c.s)do
local p={}for k=1,#s,2 do p[k],p[k+1]=x+s[k],y+s[k+1]end
gr:polyline(p)end
for k=1,#i,4 do U.fill(x+i[k],y+i[k+1],i[k+2],i[k+3])end
end
scr.cars=function()local t,h=Hero.town(),S.st.hero
local g,list=gear(),offers(t)
local b={{'h',L(-4038)},{'s',L(-4039)}}if#list==0 then b[#b+1]={'t',L(-4040)}end
for _,o in ipairs(list)do
b[#b+1]={'img',138,function(gr,_,y)local c=CARS:get(o.m)local key=t.id*100+o.m
local known=o.new or sharp()or g.cs[key]==1
plate(y,132)icon(gr,c,20,y+56)U.bold(108,y+8,S.T(c[1]),20)right(y+8,S.money(o.price),20,true)U.text(108,y+34,o.new and L(-4041)or known and L(-4042)..o.cond..'/10'or L(-4043)..o.said..'/10',17)
small(108,y+56,S.T(c[2])..(o.new and''or' · '..line(o.who)),356)U.text(18,y+80,L(-4044)..c.kg..L(-4026),16)U.text(18,y+102,L(-4045).. 60//c.per..L(-4046),16)if not known then
U.btn(236,y+80,112,46,L(-4047)..S.money(120),function()
if h.cash<120 then return said(S.F(L(-1460),S.money(120)))end
S.pay('hero',{t.id,'biz'},120,'repair')g.cs[key]=1
said(o.cond<o.said and S.F(L(-4048),o.cond)or L(-4049))
end)end
U.btn(352,y+80,112,46,L(-4050),function()U.ask(table.unpack({L(-4051)..S.T(c[1])..'?',S.F(L(-4052),S.money(o.price),known and o.cond or o.said,known and''or L(-4053),S.money(h.cash)),
L(-4050),function()local no=buyCar(t,o);if g.cs[key]==2 then U.go('garage')end;return no end}))end,true)end}end
return b
end
scr.garage=function()local t,h=Hero.town(),S.st.hero
local g,F=gear(),facts(t)local b={{'h',L(-4035)}}if g.mech>0 then b[#b+1]={'r',L(-4054),g.mech}end
local here
for i,v in ipairs(g.cars)do
local at=v.t==t.id
here=here or at
b[#b+1]={'img',at and 168 or 70,function(_,_,y)local c=CARS:get(v.m)plate(y,at and 162 or 64)U.bold(16,y+7,S.T(c[1])..(i==g.car and L(-4055)or''),20)U.text(16,y+33,L(-4056)..v.c..'/10'..L(-4057)..c.kg..L(-4026)..(at and''or' · '..Town.name(S.st.towns[v.t])),17)
if not at then return end
local x,yy=14,y+56
local function btn(label,fn)U.btn(x,yy,148,46,label,fn);x=x+152;if x>400 then x,yy=14,yy+52 end end
if v.c<9 then
if F.made then btn(L(-4058)..S.money(fixCost(v)),function()said(service(v))end)end
if c.k~='boat'then btn(L(-4059),function()said(selfFix(v))end)
elseif own(9)>0 then btn(L(-4060),function()take(9);v.c=min(10,v.c+3)end)end
end
if i~=g.car then btn(L(-4061),function()g.car=i end)end
btn(L(-4015)..S.money(value(v)),function()U.ask(table.unpack({L(-4062)..S.T(c[1])..'?',S.F(L(-4063),S.money(value(v))),L(-822),function()return sellCar(i)end}))
end)end}end
if not here then b[#b+1]={'t',L(-4064)}end
if here then
for _,r in ipairs(W.roadsOf(t.id))do
local to=r[1]==t.id and r[2]or r[1]
rideBtn(b,r,to,Town.name(S.st.towns[to])..': ')end
end
b[#b+1]={'b',L(-4038),U.link('cars'),nil,not F.mart and L(-461)or nil}return b
end
U.dealsMore[#U.dealsMore+1]={{'0-X','0-X'},'bag'}
U.dealsMore[#U.dealsMore+1]={{'0+p','0+p'},'shop',function()local F=facts(Hero.town());return F.food or F.goods end}U.spotMore[#U.spotMore+1]=function(b,t,i)local k=Town.at(t,i)if not k or not Town.isOpen(t,i)or t.id~=S.st.hero.town then return end
local tags=k.tags or''
local d=tags:find('goods',1,true)and 2 or tags:find('food',1,true)and 1 or(tags:find('medicine',1,true)or tags:find('heal1',1,true))and 5
if d then b[#b+1]={'b',S.T(DEP[d])..L(-4066),function()dep=d;U.go('shop')end}end
if k.id=='market'or k.id=='paper'then b[#b+1]={'b',L(-4038),U.link('cars')}end
if k.id=='workshop'and gear().cars[1]then b[#b+1]={'b',L(-4035),U.link('garage')}end
end
U.personMore[#U.personMore+1]=function(b,p)local h=S.st.hero
if not p.rel or p.town~=h.town or h.things==nil then return end
local n=0
for id in pairs(h.things)do
if n<4 and IDX[id]and own(id)>(worn(id)and 1 or 0)and flag(id,'g')then
n=n+1
b[#b+1]={'b',L(-4067)..name(id),function()local e=GOODS:get(id)local tr=p.tr or S.Talk and S.Talk.temper(p)or 1
local _,_,_,_,_,cost=ix(id)local like=e.like and e.like:find(tostring(tr),1,true)and 2 or(id+tr)%5==0 and 0 or 1
local d=like==0 and-2 or(like==2 and 10 or 5)+min(like*3,cost//80)take(id)p.giftDay=S.st.day
p.rel=clamp(p.rel+d,0,100)if p.mate and p.love and d>0 then p.love=clamp(p.love+d//2,0,100)end
said(S.F(L(-4068),S.T(e[1]),(d>0 and'+'or'')..d))
end,nil,S.st.day-(p.giftDay or-99)<7 and L(-2556)or nil}end
end
end
end
do
local S=Sim
local L,K,W,Town,Hero,A,U,Scene=S.L,S.K,S.W,S.Town,S.Hero,S.A,S.U,S.Scene
local scr,clamp,rnd,T,F=U.screens,S.clamp,S.rnd,S.T,S.F
local RATE=S.Story and S.Story.RATE or 40
local B={}S.Body=B
local function hero()return S.st.hero end
local PAGES=S.data(13443,0,31,{b_side=1,b_heart=2,b_gas=3,b_river=4,b_mush=5,b_dog=6,b_roof=7,b_bone=8,care_4=9,care_3=10,care_2=11,care_1=12,te_o=13,te_thrift=14,te_brave=15,te_kind=16,te_hard=17,te_jail=18,te_road=19,te_wary=20,te_merry=21,te_grump=22,te_hands=23,te_work=24,te_lone=25,te_light=26,te_ill=27,te_star=28,te_risk=29,te_urge=30,te_idle=31})local DATA=S.data(13474,0,23,{heart=1,tb=2,ulcer=3,tumor=4,sugar=5,back=6,leg=7,arm=8,head=9,burn=10,cut=11,ribs=12,stage=13,maim=14,cause=15,luck=16,names=17,risk=18,odds=19,care=20,course=21,rank=22,craft=23})local KIND=S.data(13497,0,16,{thrift=1,brave=2,kind=3,hard=4,jail=5,road=6,wary=7,merry=8,grump=9,hands=10,work=11,lone=12,light=13,ill=14,star=15,risk=16})local AILS={'heart','tb','ulcer','tumor','sugar','back'}local TRAITS={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local TRADES=' farm=8 fishery=26 sawmill=4 mine=26 workshop=3 factory=6 plant=6 market=9 shop=9 store=9 tavern=20 cafe=20 restaurant=20 bank=11 club=25 cinema=23 theatre=25 library=13 school=13 college=13 university=13 clinic=12 hospital=12 pharmacy=12 townhall=16 post=17 police=14 court=14 paper=15 station=19 depot=19 port=26 '
local gained=0
local function say(p,a)local s=T(p):gsub('%$(%d+)',function(n)return S.money(tonumber(n)*RATE)end)return(s:gsub('{(%a)}',function(k)return k=='g'and S.money(gained)or k=='m'and a and a.v and S.money(a.v)or nil end))end
local function pay(n,who,why)
local h=hero()local t=S.st.towns[h.town]local acc={t.id,who or(n>0 and'folk'or'biz')}if n>0 then
n=math.max(0,math.min(n,t[acc[2]]))S.pay(acc,'hero',n,why or'luck')else
n=-math.max(0,math.min(-n,h.cash))S.pay('hero',acc,-n,why or'cure')end
return n
end
local function boss(h)
local job=h.job
local t=S.st.towns[job.town]local k=Town.at(t,job.plot)return{t.id,k and k.pub and'gov'or'biz'},k,t
end
local function shut(tag)local t=Hero.town()if not Town.has(t,tag or'heal1')then return L(-4353)end
if S.Press and S.Press.active and S.Press.active('epidemic',t.id)and S.hash(S.st.seed,S.st.day,t.id,77)%100<45 then
return L(-4354)end
end
local function tell(pair,...)S.news(pair,0,...);B.stop=S.newsText(S.st.news[1])end
local function act(id,cat,name,t)t.id,t.cat,t.name=id,cat,name
t.mins,t.cost,t.tire,t.from,t.to=t.mins or 0,t.cost or 0,t.tire or 0,0,t.to or S.DAY+1
A.list[#A.list+1]=t
A.by[id]=t
end
local function btn(id,x,label,after)local a=A.by[id]local cost=A.costOf(a,Hero.town(),0)return{'b',label or T(a.name),function()local ok=A.run(a,nil,x)if hero().dead then S.forget();U.home('dead')elseif ok and after then after()end
end,(a.mins>0 and S.span(a.mins)or'')..(cost>0 and' · '..S.money(cost)or''),(A.can(a,nil,x))}end
local function link(label,name,arg)return{'b',label,function()U.go(name,arg)end}end
setmetatable(Hero.CAUSE,{__index=function(_,k)return DATA:get('cause')[k]end})
function B.kill(cause,note)local h=hero()h.health,h.hurt=0,{[cause]=100}Hero.die()if h.dead then h.dead.note=note end
end
local function held(e)return(e.h or 0)>S.st.day end
function B.catch(k,seen)local h=hero()h.ail=h.ail or{}local e=h.ail[k]or{s=1}h.ail[k]=e
if seen then e.v=true end
local part=S.BodyParts.AIL[k]if part=='heart'or part=='back'or part=='stomach'then S.BodyParts.set(h,part,1)end
if part=='lungs'and S.BodyParts.get(h,'lungs')==0 then S.BodyParts.set(h,'lungs',1)end
return e
end
local function odds(k,s)
local y=S.year()if k=='heart'then return 0,y<1950 and 65 or y<1980 and 80 or 93,0
elseif k=='tb'then if y<1946 then return 34-s*6,45,0 end return 96-s*4,4,0
elseif k=='ulcer'then return y<1945 and 80 or 93,10,y<1930 and 6 or y<1945 and 3 or 1
elseif k=='tumor'then return clamp(50+(y-1930)//2-s*14,8,85),12,(y<1945 and 6 or 2)+s
elseif k=='sugar'then return 0,y<1923 and 35 or 95,0 end
return 10,80,0
end
local function price(k,s)return S.medCost(DATA:get(k).p*RATE*(7+s*3)//10)end
function B.hurt(k,why,cause)local h,d=hero(),DATA:get(k)if h.inj and h.inj.w>=d.w then return''end
h.inj={k=k,w=d.w,g=d.g}
Hero.fx({health=-math.min(8*d.g,math.max(0,h.health-8)),energy=-20},cause or'work')S.news({'143','143'},0,d.n,why or'')return T(d.n)..'. '..(why and T(why)or'')end
function B.maim(k,why)if not(S.Maim and S.Maim.give(k,false,why))then return''end
return B.stop
end
function B.road(mins)if rnd(1000000)>mins*(S.year()<1960 and 26 or 20)//10 then return end
if rnd(100)<=14 then
return B.kill('crash',DATA:get('cause').crash)or''end
local why={'144','144'}local s=B.hurt(({'ribs','head','leg','arm'})[rnd(4)],why,'crash')
if rnd(100)<=7 then s=B.maim(({'leg','lame','eye','arm'})[rnd(4)],why)end
return s
end
local function ageRisk()local a=Hero.age()if a<50 then return 0 end
return((a>=60 and(a-58)*(a-58)//4 or 0)+(a-48)//2)*(170-hero().health*10//13)//100
end
local function risk()local h,R,sum,why=hero(),DATA:get('risk'),0,{}
local function w(n,name)if n>0 then sum=sum+n;why[#why+1]={n,name}end end
w(ageRisk(),R.age)for _,k in ipairs(AILS)do
local e=h.ail and h.ail[k]if e and(e.v or e.s>=2)and not held(e)then
local d=DATA:get(k)w(e.s==3 and math.min(900,d.d*40)or e.s==2 and d.d*9 or d.d*5//2,d.n)
end
end
if h.job then local _,k=boss(h);w(k and k.risk and h.job.tier<=2 and k.risk*4 or 0,R.work)end
w(h.health<40 and(40-h.health)*8 or 0,R.weak)w(h.ill and h.ill.sev==2 and 240 or 0,R.ill)w(h.food<20 and 150 or 0,R.hunger)w(h.home and 0 or 40,R.street)w(6,R.chance)table.sort(why,function(x,y)return x[1]>y[1]end)
local s=''for i=1,math.min(4,#why)do s=s..(i>1 and', 'or'')..S.lower(T(why[i][2]))end
sum=S.risk(sum)return T(R[sum<10 and 1 or sum<50 and 2 or sum<150 and 3 or 4]),s
end
act('exam','care',{'145','145'},{tag='heal1',mins=120,cost=8*RATE,week=true,to=720,test=function()return shut()end,
run=function(h)local n=0
h.exam=S.st.day
for _,e in pairs(h.ail or{})do if not e.v then n=n+1;e.v=true end end
return n>0 and L(-4358)
or L(-4359)end})act('cast','care',{'148','148'},{tag='heal1',mins=120,cost=12*RATE,week=true,to=720,
test=function(h)if not h.inj then return L(-4361)end
if h.inj.c then return L(-4362)end
return shut()end,run=function(h)h.inj.c,h.inj.w=true,math.max(1,(h.inj.w*6+9)//10)return L(-4363)
end})local FETCH=600
local function doctorFrom()local e=B.near('heal1')[1]if e and e[1]<=FETCH then return S.st.towns[e[2]],e[1]end
end
act('calldoc','care',{'14C','14C'},{mins=180,week=true,to=600,cost=function()local _,m=doctorFrom();return 40+(m or 0)//6 end,
test=function(h)if Town.has(Hero.town(),'heal1')then return L(-4365)end
if not doctorFrom()then return L(-4366)end
if h.ill and h.ill.sev==2 then return L(-4367)end
if not h.ill and not(h.inj and not h.inj.c)and h.health>=Hero.top()-10 then return L(-506)end
end,run=function(h)local from=doctorFrom()local out={}if h.ill then h.ill=nil;Hero.fx({health=6});out[#out+1]=L(-4368)else Hero.fx({health=8});out[#out+1]=L(-4369)end
if h.inj and not h.inj.c then h.inj.c,h.inj.w=true,math.max(1,(h.inj.w*6+9)//10);out[#out+1]=L(-4370)end
return S.F(L(-4371),Town.name(from),table.concat(out,', '))end})act('queue','care',{'14K','14K'},{tag='heal1',mins=300,week=true,to=480,
test=function(h)if S.st.day-(h.bd and h.bd.free or-9)<7 then return L(-4373)end
if not h.ill and h.health>=Hero.top()-10 then return L(-506)end
if h.ill and h.ill.sev==2 and not Town.has(Hero.town(),'heal2')then return L(-505)end
return shut()end,run=function(h)B.clocks().free=S.st.day
local ill=h.ill
if ill then ill.sev,ill.len=1,ill.days+(ill.sev==2 and 6 or 4)end
Hero.fx({health=5})return L(-4374)
end})act('cure',nil,{'14N','14N'},{mins=240,week=true,to=720,test=function(h,t,i,k)local e=h.ail and h.ail[k]if not e then return L(-4376)end
if held(e)then return L(-4377)end
local no=shut(DATA:get(k).op and'heal2'or'heal1')if no then return no end
if h.cash<price(k,e.s)then return F(L(-256),S.money(price(k,e.s)))end
end,run=function(h,t,i,k)local e,d=h.ail[k],DATA:get(k)
pay(-price(k,e.s),'gov')local cure,hold,die=odds(k,e.s)if rnd(100)<=die then
B.kill('table',{'14Q','14Q'})return''end
if d.op then h.energy=math.max(5,h.energy-40)end
local q,s=rnd(100)if q<=cure then
h.ail[k]=nil;s=L(-4379)if k=='ulcer'or k=='back'then S.BodyParts.set(h,S.BodyParts.AIL[k],0,true)end
elseif q<=cure+hold then e.h,e.s=S.st.day+168,math.max(1,e.s-1);s=L(-4380)
else s=L(-4381)end
S.news({'{1}{2}','{1}{2}'},0,d.n,s)return T(d.n)..s
end})act('nap','rest',{'14U','14U'},{mins=120,once=true,fx={energy=12},done={'14V','14V'}})
act('bedday','rest',{'14W','14W'},{home=true,once=true,test=function()if S.st.min>240 then return L(-4385)end end,run=function()S.st.min=S.DAY-120;Hero.fx({health=3,energy=30,mood=10});return L(-4386)end})
act('guest','food',{'14Z','14Z'},{mins=120,need={regard=-2,why={'14a','14a'}},test=function(h)
for _,p in ipairs(h.pp)do if p.town==h.town and(p.rel or 0)>=30 then return end end
return L(-4389)end,run=function(h)local c=B.clocks()local late=S.st.day-(c.guest or-9)<6
c.guest=S.st.day
if late then return L(-4390)end
Hero.fx({food=25,mood=-3})return L(-4391)
end})do
local a=A.by.doctor
local test=a.test
a.test=function(h,...)return test(h,...)or shut()end
end
local function num(c)if type(c)=='number'then return c end
local h,y,ok=hero(),S.year(),not shut()if c=='side'then return ok and(y<1945 and 3 or 1)or 12
elseif c=='heart'then return ok and(y<1960 and 8 or 4)or 18
elseif c=='noclinic'then return ok and 0 or 100
elseif c=='river'then return math.max(2,7-Hero.q(2)-h.energy//20)elseif c=='roof'then return math.max(1,3-Hero.q(3)//2)elseif c=='gas'then return math.max(1,4-Hero.q(6)-Hero.q(4)//2)elseif c=='slip'then return(4-Hero.q(3))*8 end
return B.odds(c=='wits'and 4 or 6,c=='wits'and 12 or 8)end
local function fx(f,a)local h=hero()local parts=S.Self.apply(f,{as={cash='_',gain='_',bet='_',trait='_',ill='_'},floor=5,why='ill'})local c=f.cash and pay(S.px(f.cash*RATE),f.who)or f.bet and pay(-a.v,'folk')or 0
if f.gain then gained=pay((f.gain[1]+rnd(f.gain[2]))*RATE);c=gained end
if f.bet==3 then gained=pay(a.v*3);c=c+gained end
if c~=0 then parts[#parts+1]=(c>0 and'+'or'')..S.money(c)end
local out=#parts>0 and'\n'..S.Self.words(parts)or''if f.hurt then out=out..'\n'..B.hurt(f.hurt,nil,'ill')end
if f.cut then S.BodyParts.set(h,f.cut,1)end
if f.ill then h.ill={sev=f.ill,days=0,len=6}end
if f.trait then B.give(a.q)end
if f.shun then B.temper().no[a.q]=true end
return out
end
local function cannot(o,a)local f=o[2]if o.need and not Town.has(Hero.town(),o.need)then return L(-461)end
local c=f.bet and a.v or f.cash and f.cash<0 and not o.soft and S.px(-f.cash*RATE)if c and hero().cash<c then return F(L(-256),S.money(c))end
end
local function run(o,a)local die,alt,f,text=o.die,o.alt,o[2],o[3]
if die and rnd(100)<=S.risk(num(die[1]))then B.kill(die[2],die[3]);return T(die[3])end
if alt and rnd(100)<=num(alt[1])then f,text=alt[2]or f,alt[3]or text end
if f.open then
table.remove(S.st.scenes,1)U.stack[#U.stack]={'care',f.open}S.note(T(text))return false
end
local tail=fx(f,a)return say(text,a)..tail
end
local PAGE={__index=function(d,k)local p=PAGES:get(d.id)if k=='t'then return p.t
elseif k=='x'then return function(a)return say(p.x,a)end
elseif k=='o'then
local out={}for i,o in ipairs(p.o or PAGES:get('te_o').o)do
out[i]={function(a)return say(o[1],a)end,function(a)return run(o,a)end,can=function(a)return cannot(o,a)end}end
return out
end
end}for id in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do Scene.def(id,setmetatable({id=id},PAGE))end
for _,k in ipairs(TRAITS)do Scene.def('te_'..k,setmetatable({id='te_'..k},PAGE))end
function B.temper()local h=hero()h.tm=h.tm or{c={},have={},no={}}return h.tm
end
function B.lived(k,n)local c=B.temper().c;c[k]=(c[k]or 0)+(n or 1)end
function B.has(k)local h=S.st and S.st.hero;return h and h.tm and h.tm.have[k]end
function B.give(k)local have,d=B.temper().have,KIND:get(k)have[k]=S.year()if d.op then have[d.op]=nil end
S.news({'14e','14e'},0,d.n)end
local TRAIL={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
function B.points(what)local n=0
for k in pairs(B.temper().have)do n=n+(KIND:get(k).p[what]or 0)end
local tr=TRAIL[what]if tr then n=n+S.clamp(S.Self.trail(tr[1]),-3,3)*tr[2]//2 end
return n
end
function B.odds(i,base,what)return clamp(base+(Hero.q(i)+5)*6+(what and B.points(what)or 0),8,93)end
function B.try(i,base,what)return rnd(100)<=B.odds(i,base,what)end
local function fame(h)return h.fame and h.fame[h.town]or 0 end
local function count(h)local s=B.temper()local w,cell,wealth,top,n=s.was,h.jail,h.cash+h.bank,0,0
local function add(k,yes)if yes then B.lived(k)end end
add('poor',wealth<15*RATE);add('cell',cell);add('glad',h.mood>=78 and not cell);add('sad',h.mood<35);add('sick',h.ill or h.inj)local alone=not cell
for _,p in ipairs(h.pp)do if p.mate or not p.kin and(p.rel or 0)>=55 then alone=false end end
add('alone',alone);add('fame',fame(h)>=50)
if w then
add('toil',h.job and h.shifts-w.s>=6)add('hurt',h.health<=w.h-14 and h.health<70)add('swing',w.c>=100*RATE and(wealth>w.c*8//5 or wealth<w.c//2))end
for _ in pairs(h.seen)do n=n+1 end
for _,v in pairs(h.crafts or{})do if v>top then top=v end end
s.c.towns,s.c.craft=n,top//100
s.was={h=h.health,c=wealth,s=h.shifts}end
local function ripe(s)local n,l=0,{}for _ in pairs(s.have)do n=n+1 end
if n>=5 then return end
for _,k in ipairs(TRAITS)do
local d=KIND:get(k)local got=s.c[d.need[1]]or 0
if not s.have[k]and not s.no[k]and got>=d.need[2]and not(d.op and s.have[d.op]and got*10<(s.c[KIND:get(d.op).need[1]]or 0)*13)then l[#l+1]=k end
end
return l[1]and l[rnd(#l)]end
local function temperWeek(h)local s,day=B.temper(),S.st.day
count(h)for k in pairs(s.have)do local w=KIND:get(k).w;if w then Hero.fx(w,'gloom')end end
if s.have.thrift and rnd(4)==1 and h.stock<20 then h.stock=h.stock+1 end
if not h.jail and not h.army then
if s.have.hands then pay((2+rnd(5))*RATE,'folk','wages')end
if s.have.work and h.job and h.job.town==h.town then pay(Hero.pay(Hero.town(),h.job.tier,h.job.plot)*6//100,boss(h)[2],'wages')end
end
if s.have.road then
if s.at==h.town then s.stay=(s.stay or 0)+1;if s.stay>45 then Hero.fx({mood=-2})end else s.at,s.stay=h.town,0 end
end
if Scene.waiting()>0 or h.jail or h.army or rnd(3)>1 then return end
local k=day-(s.d or-999)>=120 and ripe(s)if k then s.d=day;Scene.push('te_'..k,{q=k})elseif s.have.light and not s.u1 and rnd(30)==1 then s.u1=true;Scene.push('te_urge',{})elseif s.have.risk and rnd(40)==1 and h.cash>=10*RATE and day-(s.u2 or-999)>900 then
s.u2=day
Scene.push('te_idle',{v=clamp(h.cash//10,5*RATE,2000*RATE)})end
end
local function habits()local st=S.st
st.habit=st.habit or{on={},seen={},no={}}return st.habit
end
local function routine(id)if id:find('^hd_')or id:find('^wev_')or id:find('^care_')or id=='tk_req'then return 3 end
if id:find('^[dq]_')or id:find('^r%d')or id:find('^house_')or id=='v_quarrel'or id=='v_peace'then return 2 end
end
local function key(id,a)return id=='tk_req'and a and a.tpl and id..':'..a.tpl or id end
local function val(v,a)if type(v)=='function'then return v(a)end return T(v)end
local NOTE={'14f','14f'}local function usable(e)return routine(e.id)and not(e.id:find('^care_')and e.i==4)end
local scene0=scr.scene
scr.scene=function()local b=scene0()local e=S.st.scenes and S.st.scenes[1]if not e or not Scene.defs[e.id]then return b end
local H,k,n=habits(),key(e.id,e.a),0
if e.out then
if e.i and usable(e)and not H.off and not H.on[k]then
table.insert(b,#b,{'b',L(-4394),function()
H.no[k],H.seen[k],H.on[k]=nil,nil,{i=e.i,id=e.id,a=e.a}e.out=e.out..'\n'..T(NOTE)end})end
return b
end
for j=1,#b do
local blk=b[j]local fn=blk[1]=='b'and blk[3]if fn then
n=n+1
local i=n
blk[3]=function()local h=hero()local cash,name=h.cash,fame(h)e.i=i
fn()if h.dead or S.st.scenes[1]==e and not e.out then e.i=nil;return end
local dc,df=h.cash-cash,fame(h)-name
if df>=3 and dc<=0 then B.lived('good')elseif df<=-3 and dc>=0 then B.lived('bad')end
if not usable(e)or H.off or H.no[k]or H.on[k]then return end
local s=H.seen[k]if s and s[1]==i then s[2]=s[2]+1 else s={i,1};H.seen[k]=s end
if s[2]>=routine(e.id)then
H.on[k],H.seen[k]={i=i,id=e.id,a=e.a},nil
if e.out then e.out=e.out..'\n'..T(NOTE)end
end
end
end
end
return b
end
local push0=Scene.push
function Scene.push(id,a)local st=S.st
local H,d=st and st.habit,Scene.defs[id]local e=H and not H.off and d and st.hero and not st.hero.dead and not B.busy and H.on[key(id,a)]
if e then
a=a or{}local o=d.o and d.o[e.i]local label=o and val(o[1],a)or''local whole,cents=label:match('%$(%d+)%.?(%d*)')local sum=whole and tonumber(whole)*100+(tonumber(cents)or 0)or 0
if(o or not d.o)and not(o and o.can and o.can(a))and sum*4<=st.hero.cash then
B.busy=true
local out=o and o[2]and o[2](a)B.busy=nil
if out~=false then
S.news({'14h','14h'},0,type(d.t)=='table'and d.t or{'14i','14i'},o and type(o[1])=='table'and o[1]or{'14j','14j'})return true
end
end
end
return push0(id,a)end
scr.habits=function()local H=habits()local b={{'h',L(-4398)},{'t',L(-4399)}}
local keys={}for k in pairs(H.on)do keys[#keys+1]=k end
table.sort(keys)for _,k in ipairs(keys)do
local e=H.on[k]local d=Scene.defs[e.id]local ok,title=pcall(val,d and d.t,e.a)local o=d and d.o and d.o[e.i]local ok2,label=pcall(val,o and o[1]or'',e.a)b[#b+1]={'b',ok and title or e.id,function()H.on[k]=nil;H.no[k]=true end,nil}
b[#b+1]={'s',ok2 and label or''}end
if#keys==0 then b[#b+1]={'t',L(-4400)}end
b[#b+1]={'gap',8}b[#b+1]={'b',H.off and L(-4401)or L(-4402),function()H.off=not H.off or nil end}return b
end
local function craftOf(k)return tonumber(TRADES:match(' '..(k and k.id or'')..'=(%d+)'))or 10 end
B.jobCraft=craftOf
function B.craft(id)local c=hero().crafts;return(c and c[id]or 0)//100 end
function B.craftBonus(k,base)local id=craftOf(k)return base*B.craft(id)*((id>=11 and id<=16 or id==22)and 40 or 25)//10000
end
local function rank(lv)return T(DATA:get('rank')[lv>=90 and 5 or lv>=70 and 4 or lv>=45 and 3 or lv>=20 and 2 or 1])end
function B.gain(id,pts)local h=hero()h.crafts=h.crafts or{}h.crafts[id]=math.min(10000,(h.crafts[id]or 0)+pts)end
do
local a=A.by.shift
local run0=a.run
a.run=function(h,t,i,x)local acc,k=boss(h)local job,harm=h.job,h.hurt.work or 0
local text=run0(h,t,i,x)
if h.dead or h.job~=job then return text end
local id=craftOf(k)local lv=B.craft(id)B.gain(id,math.max(10,40-lv//3+Hero.q(3)*4)//(h.mood<30 and 2 or 1))if(h.hurt.work or 0)>harm then
if rnd(100)<=1 then
B.kill('work',{'14p','14p'})
return text
end
local sum=math.min(Hero.pay(t,job.tier,job.plot),t[acc[2]])if sum>0 then S.pay(acc,'hero',sum,'wages')end
text=B.hurt(({'arm','cut','burn','leg','ribs'})[rnd(5)],nil,'work')..F(L(-4404),S.money(sum))
if rnd(100)<=(job.tier==1 and 7 or 4)then
local kind=h.inj and h.inj.k
text=B.maim(kind=='burn'and'eye'or kind=='leg'and'leg'or'arm',{'14r','14r'})end
end
return text
end
local go=A.by.go
local go0=go.run
go.run=function(h,...)local m=S.st.min
local text=go0(h,...)local bad=B.road(S.st.min-m)return bad and bad~=''and text..' '..bad or text
end
end
scr.crafts=function()local h=hero()local b={{'h',L(-4406)},{'s',L(-4407)}}
local C=DATA:get('craft')for id=1,#C do
local lv=B.craft(id)if lv>0 then
b[#b+1]={'bar',T(C[id]),lv}b[#b+1]={'s',rank(lv)}end
end
if#b==2 then b[#b+1]={'t',L(-4408)}end
return b
end
local NEED,FEE={8,12,18,14,20},{18*RATE,42*RATE,95*RATE,46*RATE,85*RATE}local function offer(t,lv)if Town.has(t,'study'..lv)then return lv end
if lv==2 and S.year()>=1978 and Town.has(t,'mail')then return 4 end
if lv==3 and S.year()>=1998 and Town.has(t,'mail')and Town.has(t,'bank')then return 5 end
end
local function lesson(h)local c=h.course
c.done=c.done+1
if c.done<c.need then return F(L(-4409),c.done,c.need)end
h.edu,h.learnt,h.course=c.lv,0,nil
h.stats[4]=math.min(10,h.stats[4]+1)tell({'14w','14w'},DATA:get('course')[c.kind],h.stats[4])
return B.stop
end
act('enrol',nil,{'14x','14x'},{mins=60,test=function(h,t,i,x)local kind=h.edu<3 and offer(t,h.edu+1)if h.course or not kind then return L(-4412)end
if x then
if not(h.job and h.job.town==t.id)then return L(-4413)end
if t[boss(h)[2]]<FEE[kind]then return L(-4414)end
elseif h.cash<FEE[kind]then return F(L(-256),S.money(FEE[kind]))end
end,run=function(h,t,i,x)local kind=offer(t,h.edu+1)S.pay(x and boss(h)or'hero',{t.id,'gov'},FEE[kind],'study')h.course={lv=h.edu+1,kind=kind,town=t.id,need=math.max(4,NEED[kind]-math.max(0,Hero.q(4))),done=0,miss=0}if x then h.bond={w=8,fee=FEE[kind],town=t.id,plot=h.job.plot}end
return L(-4415)end})act('seminar','study',{'150','150'},{tag='study3',mins=180,cost=35*RATE,tire=16,once=true,week=true,
test=function(h)if h.edu<3 then return L(-4417)end end,run=function()B.gain(13,500);B.gain(14,300);return L(-4418)end})
for lv=1,3 do
local a=A.by['study'..lv]a.name,a.mins,a.cost,a.tire,a.from,a.week={'153','153'},120,0,16,0,nil
a.test=function(h)local c=h.course
if not c or c.lv~=lv then return L(-4420)end
if c.town~=h.town then return L(-4421)end
end
a.run=lesson
end
scr.study=function()local h,t,C=hero(),Hero.town(),DATA:get('course')local b={{'h',L(-458)},{'r',L(-977),S.cap(T(K.edu[h.edu+1]))..F(L(-4422),h.edu+1,h.stats[4])}}
local c=h.course
local function add(x)b[#b+1]=x end
if c then
local q=S.st.towns[c.town]add({'t',T(C[c.kind])..' · '..Town.name(q)})add({'bar',L(-4423),c.done*100//c.need,c.done..'/'..c.need})if c.town==t.id or c.kind>3 then
add({'t',F(L(-4424),c.miss)})
if c.kind<=3 then add(btn('study'..c.lv,nil,L(-4425)))end
else
add({'t',F(L(-4426),c.miss)})
local no=not offer(t,c.lv)and L(-4412)or h.cash<12*RATE and F(L(-256),S.money(12*RATE))or nil
add({'b',L(-4427),function()pay(-12*RATE,'gov','study');c.town,c.kind=t.id,offer(t,c.lv)end,S.money(12*RATE),no})
add(link(L(-4428)..Town.name(q),'trip',c.town))end
add(link(L(-4429),'ask',{L(-4430),L(-4431),L(-4432),function()h.course=nil end}))
if h.bond then add({'s',F(L(-4433),h.bond.w)})end
return b
end
if h.edu>=3 then
add({'t',L(-4434)})
if Town.has(t,'study3')then add(btn('seminar'))end
return b
end
local lv=h.edu+1
local kind=offer(t,lv)if kind then
add({'t',T(C[kind])})add({'s',F(L(-4435),NEED[kind])})
add(btn('enrol',nil,L(-4436)..' · '..S.money(FEE[kind])))if h.job then add(btn('enrol',true,L(-4437)))end
else
add({'t',(lv==3 and L(-4438)or lv==2 and L(-4439)or L(-4440))..L(-4441)})
end
if kind~=lv then
local near=B.near('study'..lv)if near[1]then add({'t',L(-4442)})end
for _,e in ipairs(near)do add({'b',Town.name(S.st.towns[e[2]])..' · '..S.span(e[1]),function()U.go('trip',e[2])end,L(-4443)..S.money(FEE[lv])})end
end
return b
end
function B.near(tag)local from,out=hero().town,{}local dist=W.reach(from)for id,q in ipairs(S.st.towns)do
if id~=from and dist[id]and Town.has(q,tag)then out[#out+1]={dist[id],id}end
end
table.sort(out,function(x,y)return x[1]<y[1]end)for i=#out,5,-1 do out[i]=nil end
return out
end
do
local cat=scr.cat
scr.cat=function(c)if c=='study'then return scr.study()elseif c=='care'then return scr.body()end return cat(c)end
end
local CARE={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local function room()local h,M=hero(),S.Money
return h.bank+(M and M.medical and math.max(0,M.billMax()-M.bill())or 0)end
function B.cover(cost)local h,M=hero(),S.Money
local short=cost-h.cash
if short<=0 then return''end
local out=''local b=math.min(short,h.bank)if b>0 then S.pay('bank','hero',b,'deposit');short=short-b;out=F(L(-4444),S.money(b))end
if short>0 and M and M.medical then
M.medical(short)out=out..F(L(-4445),S.money(short))end
return out
end
do
local can0,run0=A.can,A.run
A.can=function(a,i,x)
if not CARE[a.id]then return can0(a,i,x)end
local h=hero()local n=room()h.cash=h.cash+n
local no,kind=can0(a,i,x)h.cash=h.cash-n
return no,kind
end
A.run=function(a,i,x)if not CARE[a.id]or A.can(a,i,x)then return run0(a,i,x)end
local h=hero()local cost
if a.id=='cure'then local e=h.ail and h.ail[x];cost=e and price(x,e.s)or 0
else cost=A.costOf(a,Hero.town(),A.place(a,i))or 0 end
local said=B.cover(cost)local ok,text,kind=run0(a,i,x)if ok and said~=''then text=(text or'')..said;S.note(text)end
return ok,text,kind
end
end
local HT={'body','clinic','care'}local function htabs(cur)return U.tabs({L(-4446),L(-4447),L(-4448)},cur=='body'and 1 or cur=='clinic'and 2 or 3,
function(i)U.stack[#U.stack]={HT[i]}end)end
scr.clinic=function()local h,t=hero(),Hero.town()local ill=h.ill
local b={{'h',L(-457)},htabs('clinic'),{'bar',L(-457),h.health},{'t',(ill and(ill.sev==2 and L(-4449)or L(-4450)..F(L(-4451),math.max(1,ill.len-ill.days)))or L(-4452))},
{'s',Town.name(t)..': '..(shut()or L(-4453))}}local function home()S.save();U.home('hero')end
local bill=S.Money and S.Money.bill and S.Money.bill()or 0
b[#b+1]={'s',(bill>0 and F(L(-4454),S.money(bill))or'')
..L(-4455)}if Town.has(t,'heal1')then
b[#b+1]=btn('doctor',nil,L(-4456))
b[#b+1]=btn('queue')if h.inj and not h.inj.c then b[#b+1]=btn('cast')end
end
if ill and Town.has(t,'medicine')then b[#b+1]=btn('medicine')end
if Town.has(t,'heal2')then b[#b+1]=btn('ward',nil,nil,home)end
local doc=not Town.has(t,'heal1')and doctorFrom()if doc then b[#b+1]=btn('calldoc',nil,F(L(-4457),Town.name(doc)))end
b[#b+1]={'gap',8}b[#b+1]={'t',Town.has(t,'heal1')and L(-4458)or L(-4459)}local near=B.near('heal1')local weak=ill and ill.sev==2 or h.health<=35
for _,e in ipairs(near)do
b[#b+1]={'b',Town.name(S.st.towns[e[2]])..' · '..S.span(e[1]),function()U.go('trip',e[2])end,weak and L(-4460)or L(-2040)}
end
if not near[1]then b[#b+1]={'s',L(-4461)}end
return b
end
scr.body=function()local h=hero()local word,why=risk()local b={{'h',L(-457)},htabs('body'),{'s',F(L(-4462),Hero.age(),Hero.top())},{'bar',L(-457),h.health},
{'t',L(-4463)..word..'.'},{'s',L(-4464)..why..'.'},{'gap',6}}local n=#b
local function add(x)b[#b+1]=x end
if h.ill then add(link((h.ill.sev==2 and L(-4449)or L(-4450))..L(-4465),'clinic'))end
local q=h.inj
if q then
add({'t',T(DATA:get(q.k).n)..F(L(-4466),q.w)..(q.c and L(-4467)or'')})if not q.c then add(btn('cast'))end
end
local S3=DATA:get('stage')for _,k in ipairs(AILS)do
local e=h.ail and h.ail[k]
if e and(e.v or e.s>=2)then
local d=DATA:get(k)local name=T(d.n)add({'t',name..' · '..T(S3[e.s])})if held(e)then add({'s',F(L(-4468),e.h-S.st.day)})else
add({'s',T(d.s)})local no=A.can(A.by.cure,nil,k)add({'b',L(-4469),function()
local cure,hold,die=odds(k,e.s)local O=DATA:get('odds')local function w(v)return T(O[v>=80 and 1 or v>=50 and 2 or v>=20 and 3 or v>0 and 4 or 5])end
U.go('ask',{name,S.cap(T(d.c))..', '..S.money(price(k,e.s))..L(-4470)..w(cure)..L(-4471)..w(math.min(100-cure,hold))
..(die>0 and L(-4472)..(die>=5 and L(-4473)or L(-4277))or'')..'.'..(h.cash<price(k,e.s)and L(-4474)or''),L(-4475),
function()A.run(A.by.cure,nil,k);if h.dead then S.forget();U.home('dead')end end})end,S.money(price(k,e.s)),no})end
end
end
if#b==n then add({'t',L(-4476)})end
add({'gap',6})local BP=S.BodyParts
add({'t',L(-4477)})for _,l in ipairs(BP.lines(h))do add({'r',l[1],l[2]})end
local shut=BP.closed(h)if shut~=''then add({'s',L(-4478)..shut..'.'})end
if h.exam then add({'s',F(L(-4479),S.st.day-h.exam)})end
add(btn('exam'))return b
end
scr.care=function(k)local h,t=hero(),Hero.town()k=k or(h.health<=50 and 1 or h.food<=30 and 3 or h.energy<=30 and 2 or 4)local C=DATA:get('care')local v=({h.health,h.energy,h.food,h.mood})[k]local g=U.tabs({T(C[1][1]),T(C[2][1]),T(C[3][1]),T(C[4][1])},k,function(i)U.stack[#U.stack][2]=i end)
local b={{'h',L(-457)},htabs('care'),g,{'bar',k==4 and L(-4480)or T(C[k][1]),v},{'s',T(C[k][2])},{'t',L(-4481)}}local function add(id)local a=A.by[id];if a and(not a.tag or Town.has(t,a.tag))then b[#b+1]=btn(id)end end
local ids=({'medicine stroll bedday','nap coffee bedday','snack meal dine guest buy_food','walk drink wash dine stroll bedday'})[k]for id in ids:gmatch('%S+')do add(id)end
if k==2 then b[#b+1]=link(L(-4482),'home')end
if k==4 then b[#b+1]=link(L(-4483),'people')end
return b
end
scr.temper=function()local have=B.temper().have
local b={{'h',L(-4484)},{'s',L(-4485)}}for _,k in ipairs(TRAITS)do
if have[k]then
local d=KIND:get(k)b[#b+1]={'r',T(d.n),tostring(have[k])}b[#b+1]={'s',T(d.d)}end
end
table.insert(b,3,{'t',#b>2 and L(-4486)
or L(-4487)})return b
end
U.selfMore=U.selfMore or{}
scr.self=function()local n=0
for _ in pairs(B.temper().have)do n=n+1 end
local b={{'h',L(-4488)},{'s',Hero.name()},link(F(L(-4489),n),'temper'),link(L(-457),'body'),link(L(-4490),'care'),link(L(-4406),'crafts'),link(L(-4398),'habits')}
for _,e in ipairs(U.selfMore)do if not e[3]or e[3]()then b[#b+1]=link(T(e[1]),e[2])end end
return b
end
table.insert(U.dealsMore,{{'168','168'},'self'})table.insert(U.dealsMore,{{'16B','16B'},'body'})function B.clocks()local h=hero()
h.bd=h.bd or{next=S.st.day+200+rnd(300),seen={},care={}}return h.bd
end
local night0=Hero.night
function Hero.night(where)local h,wd=hero(),S.weekday()local c,tired=h.course,h.energy
if c and wd>=2 and wd<=4 and not h.jail and not h.army then
if where~='ward'and(c.kind>3 or h.town==c.town and offer(Hero.town(),c.lv))and h.energy>=14 and not(h.ill and h.ill.sev==2)then lesson(h)
else c.miss=c.miss+1 end
end
night0(where)if h.dead then return end
local bd,day=B.clocks(),S.st.day
if h.inj then h.energy=math.max(0,h.energy-5*h.inj.g)end
for _,e in pairs(h.ail or{})do if e.s>=2 and not held(e)then h.energy=math.max(0,h.energy-(e.s==3 and 10 or 4))end end
if S.winter()and rnd(100000)<=S.risk(30*(tired<30 and 16 or 10)//10*(Hero.age()>60 and 5 or 2)//2)then
B.stop=B.hurt(rnd(2)==1 and'leg'or'arm',{'16C','16C'},'cold')end
if rnd(1000000)<=S.risk(2)then return B.kill('luck',DATA:get('luck')[rnd(4)])end
if h.jail or h.army or Scene.waiting()>0 or day-(bd.any or-99)<4 then return end
for _,k in ipairs{1,4,3,2}do
local low=k==1 and h.health<=35 or k==4 and h.mood<=25 or k==3 and h.food<=25 and h.stock==0 or k==2 and tired<=18
if low and day-(bd.care[k]or-99)>=12 and Scene.push('care_'..k,{})then
bd.care[k],bd.any=day,day
return
end
end
end
local function yearly(h,k)local a,low=Hero.age(),h.mood<35
if k=='heart'then return(a<40 and 10 or a<55 and 90 or a<70 and 280 or 500)*(200-h.mood)//100
elseif k=='tb'then return(S.year()<1950 and 110 or 25)*(h.clean<20 and 16 or 10)//10*(h.home and 1 or 3)*(S.BodyParts.get(h,'lungs')+1)*(h.food<35 and 16 or 10)//10
elseif k=='ulcer'then return 30*(low and 5 or 2)//2*(h.food<40 and 2 or 1)elseif k=='tumor'then return a<40 and 4 or a<60 and 90 or 260
elseif k=='sugar'then return a<40 and 12 or 110 end
return(a>=50 and 300 or 40)+(h.job and h.job.tier==1 and 250 or 0)end
S.on('week',function()local h,day=hero(),S.st.day
if h.dead then return end
local bd,q=B.clocks(),h.inj
if q then
local old=S.year()<1943
if not q.c and(q.k=='cut'or q.k=='burn')and not(h.ill and h.ill.sev==2)and rnd(100)<=(old and 14 or 6)then
h.ill={sev=2,days=0,len=6}tell({'16D','16D'})
elseif not q.c and q.k=='cut'and h.ill and h.ill.sev==2 and rnd(100)<=(old and 16 or 5)then
B.maim(rnd(2)==1 and'arm'or'leg',{'16E','16E'})end
q.w=q.w-1
if q.w<=0 then
h.inj=nil
local n=q.k=='leg'and 2 or q.k=='arm'and 3
if not q.c and n and rnd(100)<=30 then
h.stats[n]=math.max(1,h.stats[n]-1)tell({'16F','16F'},DATA:get(q.k).n,Hero.STATS[n][1])else tell({'16G','16G'},DATA:get(q.k).n)end
end
end
if rnd(48000)<=S.risk(ageRisk())then
local old=Hero.age()>=65
return B.kill(old and'age'or'heart',old and{'16H','16H'}or{'16I','16I'})
end
for _,k in ipairs(AILS)do
local e=h.ail and h.ail[k]if not e then
if rnd(480000)<=S.risk(yearly(h,k))then B.catch(k)end
elseif held(e)then
elseif e.s==3 then
local d=DATA:get(k)Hero.fx({health=-1},k)if rnd(1000)<=S.risk(d.d)then return B.kill(k,{'16J','16J'})end
elseif rnd(1000)<=(k=='tumor'and 40 or 13)then
local d=DATA:get(k)e.s,e.v=e.s+1,true
tell({'{1}: {2}. {3}','{1}: {2}. {3}'},d.n,d.s,e.s==3 and{'16K','16K'}or{'16L','16L'})
end
end
if day>=bd.next and not h.jail and not h.army then
local heart=h.ail and h.ail.heart
local l={}for id in('b_side b_gas b_river b_mush b_dog b_roof b_bone'):gmatch('%S+')do
local at=bd.seen[id]if id=='b_side'and S.BodyParts.get(h,'appendix')==0 and rnd(80)==1 or id~='b_side'and(not at or day-at>6720)then l[#l+1]=id end
end
local id=heart and heart.s>=2 and not held(heart)and rnd(3)==1 and'b_heart'or not heart and Hero.age()>=48 and rnd(9)==1 and'b_heart'or l[1]and S.Self.choose(l)if not id then bd.next=day+60 elseif Scene.push(id,{})then bd.seen[id],bd.next=day,day+900+rnd(900)end
end
temperWeek(h)local bond=h.bond
if bond then
local job,t=h.job,S.st.towns[bond.town]if job and job.town==bond.town and job.plot==bond.plot then
bond.w=bond.w-1
if bond.w<=0 then h.bond=nil end
else
h.bond=nil
if Town.isOpen(t,bond.plot)then
local sum=math.min(h.cash,bond.fee*bond.w//8)
S.pay('hero',{t.id,Town.at(t,bond.plot).pub and'gov'or'biz'},sum,'study')S.news({'16M','16M'},0,S.money(sum))end
end
end
end)local year0=Hero.newYear
function Hero.newYear()local h=hero()
local health,hurt=h.health,h.hurt
year0()if h.health==0 and health>0 and h.hurt.age==100 then h.health,h.hurt=health,hurt end
end
local D=S.Day
local one=D.one
function D.one()if not B.stop and Scene.waiting()==0 then one()end end
end
do
local S=Sim
local L,K,W,Town,Hero,A,U,P,Scene=S.L,S.K,S.W,S.Town,S.Hero,S.A,S.U,S.People,S.Scene
local scr,clamp,max,min,F,T,money=U.screens,S.clamp,math.max,math.min,S.F,S.T,S.money
local RATE=40
local M={}S.Work=M
local res,paid,halt,tab=nil,0,nil,1
local ROLES=S.data(13513,0,37,{farm=1,fishery=2,sawmill=3,mine=4,workshop=5,factory=6,plant=7,market=8,shop=9,store=10,tavern=11,cafe=12,restaurant=13,inn=14,bank=15,bath=16,club=17,cinema=18,theatre=19,library=20,stadium=21,park=22,school=23,college=24,university=25,clinic=26,hospital=27,pharmacy=28,townhall=29,post=30,police=31,fire=32,court=33,paper=34,station=35,depot=36,port=37})local CRAFT=S.data(13550,26,26,nil)
local CARGO=S.data(13576,8,8,nil)local HAND=S.data(13584,0,16,{tune=1,quiz=2,seek=3,cut=4,dx=5,scale=6,pipes=7,lathe=8,till=9,ledger=10,order=11,truth=12,field=13,load=14,lock=15,run=16})local GIGS=S.data(13600,16,16,nil)local GI={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local KIND=S.data(13616,0,5,{work=1,study=2,fair=3,audit=4,aid=5})local ACTS=S.data(13621,21,21,nil)local SC=S.data(13642,0,29,{e1=1,e2=2,e3=3,e4=4,e5=5,e6=6,e7=7,e8=8,e9=9,j1=10,j2=11,j3=12,j4=13,r1=14,r2=15,r3=16,r4=17,r5=18,r6=19,r7=20,r8=21,tof=22,te1=23,te2=24,te3=25,te4=26,hc=27,ht=28,hcl=29})local function wk()local st=S.st
local w=st.wk
if not w then
w={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=st.day+10,hk=0,h3=0,log={},tn=st.day+21,tno=0,tw=st.day+14,rn=0,rest=0,rem=0,road=0}st.wk=w
end
return w
end
local function TT(v)if type(v)=='string'then return L(v,v)end return T(v)end
function M.resetTab()tab=1 end
local function roleAt(t,plot)local k=Town.at(t,plot);return k and ROLES:get(k.id),k end
local KPAY={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}function M.payPct(t,plot,tier)local r,k=roleAt(t,plot)if not k then return 100 end
local n=100+(KPAY[k.id]or 0)+(r and r[2]==3 and 5 or 0)local l=r and r[5+tier]return n+(l and r.rate and r.rate[tier*10+plot%#l+1]or 0)
end
function M.title(t,plot,tier)local k=Town.at(t,plot)return M.postName(k and k.id,plot,tier,S.year())end
function M.postName(id,plot,tier,year)local r=id and ROLES:get(id)local l=r and r[5+tier]if not l then return S.cap(T(K.tier[tier].name))end
if r.was and tier==2 and year<1912 then return TT(r.was)end
return TT(l[plot%#l+1])end
local function craft(r)return r and T(CRAFT:get(r[1]))or L(-978)end
local function boss()local job=S.st.hero.job
if not job then return end
local t=S.st.towns[job.town]local k=Town.at(t,job.plot)return{t.id,k and k.pub and'gov'or'biz'},Hero.pay(t,job.tier,job.plot),t,k
end
local function give(acct,n,why)if n>0 then
if acct~='world'then n=min(n,max(0,S.st.towns[acct[1]][acct[2]]))end
if n>0 then S.pay(acct,'hero',n,why)end
elseif n<0 then
n=-min(-n,max(0,S.st.hero.cash))if n<0 then S.pay('hero',acct,-n,why)end
end
return n
end
local function plusPct(h,tier)return clamp((h.skill-K.tier[tier].skill)//3,0,25)end
local function weekPay(h,job,tempo)local t=S.st.towns[job.town]local base=Hero.pay(t,job.tier,job.plot)local wage=base+S.Body.craftBonus(Town.at(t,job.plot),base)tempo=tempo or(S.st.wk and S.st.wk.tempo)or 2
local extra=tempo==3 and wage*15//100 or tempo==1 and-(wage//10)or 0
if S.Career.spec(h,job)then extra=extra+base*5//100 end
return max(0,wage+wage*plusPct(h,job.tier)//100+extra+(job.plus or 0))end
function M.shiftPay(h,job,tempo)local total=weekPay(h,job,tempo)return total//6+((job.wn or 0)%6<total%6 and 1 or 0)end
M.weekPay=weekPay
M.week=wk
local function learn(n)local h=S.st.hero
n=min(100,h.skill+n)-h.skill
if n<=0 then return''end
h.skill=h.skill+n
return' '..craft(h.job and roleAt(S.st.towns[h.job.town],h.job.plot))..' +'..n..'.'end
local function fame(n)S.Self.fame(S.st.hero.town,n)end
local function dead()if S.st.hero.dead then S.forget();U.home('dead');return true end end
local function fx(e)local h,out=S.st.hero,{}local acct,pay=boss()local c=(e.cash or 0)*RATE+(e.pay or 0)*(pay or 420)//100
if c~=0 then
c=give(acct or{h.town,'biz'},c,'bonus')if c~=0 then out[1]=(c>0 and'+'or'-')..money(c>0 and c or-c)end
end
S.Self.apply(e,{as={en='energy',st='stress',hp='health',cash='_',pay='_',skill='_',raise='_'},why='work',parts=out})local s=S.Self.words(out)if e.skill then s=s..learn((e.skill+1)//2)end
local job=h.job
if e.raise and job and(job.raises or 0)<6 then
job.plus,job.raises=(job.plus or 0)+e.raise*RATE,(job.raises or 0)+1
s=s..' '..F(L(-4932),money(weekPay(h,job)))end
return(s:gsub('^ ',''))end
local function stars(score)return score<35 and 0 or score<60 and 1 or score<85 and 2 or 3 end
local STAT='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'
local function game(id,args,done)local G=S.Games
if G and G[id]then return G[id](args,done)end
local h=S.st.hero
done(clamp(20+h.skill*2//5+Hero.q(tonumber(STAT:match(id..'(%d)'))or 3)*7+S.rnd(46),0,100))end
function M.caught(t,charge,fine,days)local n=-give({t.id,'gov'},-fine*RATE,'fine')
fame(-6)S.news({'1D5','1D5'},t.id,charge,money(n))return F(L(-4934),money(n))end
local function show(s,kind,text,title)res={s=s,k=kind,g=text,t=title}U.go('work_done')end
local function fill(s,a)if s:find('$',1,true)and S.Story then s=S.Story.sums(s)end
if s:find('<',1,true)then
local fem=a.f
if fem==nil then fem=S.st.hero.sex==2 end
s=s:gsub('<(.-)|(.-)>',fem and'%2'or'%1')end
if s:find('{',1,true)then
local _,pay,_,k=boss()pay=pay or 420
s=s:gsub('{(%w)}',function(c)if c=='c'then return Town.name(S.st.towns[a.c])
elseif c=='e'then return k and T(k.name)or''elseif c=='w'then return T(KIND:get(a.kd)[1])elseif c=='m'then return type(a.m)=='number'and money(a.m)or a.m or''elseif c=='q'or c=='h'then return T(HAND:get(a.kd)[c=='q'and 2 or 3])elseif c=='1'then return money(pay*16//100)elseif c=='2'then return money(pay*8//100)elseif c=='3'then return money(pay*12//100)end
return tostring(a[c]or'')end)end
return s
end
local special
local function opt(i)return{function(a)return fill(T(SC:get(a.id).o[i][1]),a)end,function(a)local o=SC:get(a.id).o[i]local h=S.st.hero
local e,text,pre=o[2],o[3],''if o.need and h.cash<o.need*RATE then S.note(F(L(-256),money(o.need*RATE)));return false end
if o.q and S.rnd(100)>45+Hero.q(o.q)*10+o.add*6 or o.odds and S.rnd(100)<=o.odds then e,text=o.bad,o.bt end
if o.act then pre=special(o.act,a)end
local s=e and fx(e)or''text=pre..(text and fill(T(text),a)or'')return text..(s~=''and(text~=''and'\n'or'')..s or'')end}
end
local O={opt(1),opt(2),opt(3)}for n=1,3 do
local o={}for i=1,n do o[i]=O[i]end
Scene.def('wk'..n,{t=function(a)local d=SC:get(a.id);return T(a.t2 and d.t2 or d.t)end,x=function(a)return fill(T(SC:get(a.id).x),a)end,o=o})end
local shift=A.by.shift
local oldShift=shift.run
shift.run=function(h,t,i,x)local job,hl=h.job,h.health
local due=job.due
local s=oldShift(h,t,i,x)if h.dead or h.job~=job then return s end
local w,st=wk(),S.st
if w.tempo==3 then h.energy=max(0,h.energy-8);Hero.fx({mood=-2})elseif w.tempo==1 and h.skill<K.tier[job.tier].top and S.rnd(10)==1 then h.skill=h.skill+1 end
job.wn=(job.wn or 0)+1
h.workDay=st.day
S.Career.shift(h,t)local r,k=roleAt(t,job.plot)if r and(r[1]==15 or r[1]==16)and S.weekday()==6 then fame(1)end
if job.due>due and h.health>=hl then s=F(L(-543),money(job.due))end
if S.weekday()==3 and st.day-w.ev>=(st.detail==1 and 75 or st.detail==3 and 20 or 40)and Scene.waiting()==0 and S.rnd(100)<=40 and not(h.jail or h.army)then
local l={}for n=1,9 do if n~=w.ei then l[#l+1]=n end end
local pick=S.Self.choose(l,'wk')if Scene.push('wk3',{id='e'..pick,t2=r and r[2]==1 or nil})then w.ev,w.ei=st.day,pick end
end
return s
end
local oldUnfit=Hero.unfit
function Hero.unfit(tier,t,plot)local no=oldUnfit(tier,t,plot)local r=t and plot and roleAt(t,plot)local x=r and r[5]if not no and tier==2 and(x=='lorry'or x=='bus'or x=='train')then
no=S.BodyParts.able(S.st.hero,x=='train'and'see'or'drive')
if no then return no end
end
if no or tier<3 then return no end
local need=tier==4 and 208 or 40
local served=S.st.hero.shifts//6+max(0,Hero.age()-22)*26
if served<need then return F(L(-4935),need-served)end
end
local apply=A.by.apply
local oldTest,oldApply=apply.test,apply.run
apply.test=function(h,t,i,x)if h.mayor then return L(-4936)end
if h.jail then return L(-4937)end
local k=Town.at(t,x.plot)if k and h.traits and h.traits.record and(k.id=='court'or k.id=='bank'or k.id=='police'or k.id=='townhall')and S.st.day-(h.freed or h.day0)<1008 then
return L(-4938)
end
return oldTest(h,t,i,x)end
apply.run=function(h,t,i,x)local s=oldApply(h,t,i,x)local job=h.job
if job and job.since==S.st.day and job.plot==x.plot and job.tier==x.tier and job.due==0 then
return F(L(-4939),M.title(t,x.plot,x.tier),T(Town.at(t,x.plot).name),money(weekPay(h,job)))
elseif h.tried[x.plot*10+x.tier]then
local tip=not h.hasRec and L(-4940)or h.shifts<72 and L(-4941)or L(-4942)if(h.dress or 0)<=50 then tip=tip..L(-4943)end
return s..' '..tip..'.'end
return s
end
local raise=A.by.raise
local oldRaise=raise.run
raise.run=function(h,t)local tier=h.job.tier
local s=oldRaise(h,t)local job=h.job
if job.tier~=tier then S.Bio.post(h);return F(L(-4944),M.title(t,job.plot,job.tier),money(weekPay(h,job)))end
return s
end
local oldNight=Hero.night
function Hero.night(where)local st,h=S.st,S.st.hero
local job,w=h.job,st.wk
local due=job and job.due or 0
if job and((job.leave or 0)>=st.day or w and(w.run or w.trip and w.trip.on))then h.did.shift=st.day end
oldNight(where)if due>0 and st.day%7==6 then paid=paid+due end
end
local function hardWhy()local st,h,w=S.st,S.st.hero,wk()local job=h.job
if not(job and job.town==h.town and roleAt(st.towns[job.town],job.plot))then return L(-463)end
if st.day-w.hl<7 and not w.hc then return F(L(-4945),max(1,7-(st.day-w.hl)))end
if h.energy<20 then return L(-4946)end
end
function M.hard()local no=hardWhy()if no then return S.note(no)end
local st,h,w=S.st,S.st.hero,wk()local kind=w.hc or roleAt(st.towns[h.job.town],h.job.plot)[3]
h.energy=h.energy-8
w.hc,w.hl,w.hn=nil,st.day,max(w.hn,st.day+14+S.rnd(14))game(kind,{lv=h.skill<30 and 1 or h.skill<60 and 2 or 3,hard=true},function(score)local s=stars(score)if#w.log<4 and(s==3 and S.rnd(2)==1 or s==0 and S.rnd(3)==1)then w.log[#w.log+1]={k=kind,s=s,d=st.day+15+S.rnd(40)}end
w.hk=w.hk+1
local text=''local acct,pay=boss()if acct then
local n=s>0 and give(acct,max(RATE,pay*({4,9,16})[s]//100),'bonus')or 0
if n>0 then text=F(L(-4947),money(n))end
text=text..learn(({1,1,2,4})[s+1])if s==0 then Hero.fx({mood=-8});text=text..L(-4948)end
if s==3 then
Hero.fx({mood=8});fame(2);w.h3=w.h3+1
text=text..L(-4949)if w.h3%5==0 then h.hasRec=true;text=text..L(-4950)end
end
end
show(s,kind,text)
end)end
local function offers(t)local out,used,mo,day={},{},S.month(),S.st.day
for k=1,24 do
local i=S.hash(S.st.seed,day,t.id*37+k,981)%#GI+1
if not used[i]then
used[i]=true
local s=GI[i]local m,need=tonumber(s:match('^%d+'))or 0,s:match(' (%a+)$')local a,b=m//100,m%100
if(m==0 or a<=b and mo>=a and mo<=b or a>b and(mo>=a or mo<=b))and(s:sub(1,1)=='d')==(#out==3)and(not need or Town.count(t,need)>0)then
out[#out+1]=i
if#out==4 then break end
end
end
end
return out
end
local function gigPay(t,j)return max(2*RATE,Hero.pay(t,1)//6*j[6]//10)end
local function seen(t,base)return base+(Town.count(t,'police')>0 and 8 or 0)-Hero.q(6)*2-Hero.q(3)*2 end
local function gig(i,plain)local st,h,t,w=S.st,S.st.hero,Hero.town(),wk()local j=GIGS:get(i)if w.gig==st.day then return S.note(L(-4951))end
if h.energy<j[5]+6 then return S.note(L(-4952))end
if st.min+j[4]>S.DAY then return S.note(L(-466))end
w.gig,st.min,h.energy=st.day,st.min+j[4],h.energy-j[5]
Hero.fx({food=-5})local function done(score)local s=plain and 1 or stars(score)local d=j[8]local n=give({t.id,'biz'},gigPay(t,j)*({25,75,100,135})[s+1]//100,'gig')local text=n>0 and F(L(-4953),money(n))or L(-4954)
text=text..(s>0 and learn(s)or'')if s==3 then
Hero.fx({mood=6})if not d then fame(2);text=text..L(-4949)end
end
if d then
if S.rnd(100)<=seen(t,d[2]+(s==0 and 14 or s==3 and-8 or 0))then text=text..L(-4955)..(M.caught(t,d[1],d[3],d[4])or'')
else text=text..L(-4956)end
end
S.news({'1DT','1DT'},t.id,j[1])show(s,j[3],plain and L(-4958)..' '..text or text,T(j[1]))
end
if plain then return done(0)end
game(j[3],{lv=h.skill>=45 and 3 or h.skill>=15 and 2 or 1,dark=j[8]and true or nil},done)end
scr.gigs=function()local st,h,t,w=S.st,S.st.hero,Hero.town(),wk()local b={{'h',L(-4959)},{'s',Town.name(t)..L(-4960)},
{'t',w.gig==st.day and L(-4961)or L(-4962)}}
for _,i in ipairs(offers(t))do
local j=GIGS:get(i)local d=j[8]local risk=d and seen(t,d[2])b[#b+1]={'s',T(j[2])..' '..S.span(j[4])..L(-4963)..j[5]..' · '..T(HAND:get(j[3])[4])..(d and L(-4964)..(risk<12 and L(-4965)or risk<22 and L(-4966)or L(-4967))or'')}
b[#b+1]={'b',T(j[1]),function()gig(i)end,L(-4968)..money(gigPay(t,j)*135//100)}if not d and w.gig~=st.day then b[#b+1]={'b',L(-4969),function()gig(i,true)end}end
end
local odd=Town.find(t,'odd')
if#odd>0 then
b[#b+1]={'gap',6}b[#b+1]={'t',L(-4970)}for _,i in ipairs(odd)do
local no,w=A.can(A.by.odd,i),A.season(t,i)b[#b+1]={'b',T(w[3]),function()A.run(A.by.odd,i);dead()end,T(Town.at(t,i).name)..' · '..money(A.ODD*w[5]//100)..((w[9]or 0)>0 and L(-4971)or''),no}
end
end
return b
end
local function ride(to)local h,w=S.st.hero,wk()if h.town==to then return true end
local road,best,bm,fare
for _,r in ipairs(W.roadsOf(h.town))do if r[1]==to or r[2]==to then road=r end end
if not road then return false,L(-669)end
for _,m in ipairs(W.MODES)do
local mins,f=W.leg(road,m)if mins and(not best or mins<best)then best,bm,fare=mins,m,f end
end
local acct=boss()or'world'local adv=give(acct,fare,'fare')local ok,why=A.run(A.by.go,nil,{to=to,mode=bm})if not ok or h.town~=to then
if adv>0 then S.pay('hero',acct,min(adv,h.cash),'fare')end
return false,why
end
if bm.tag and S.st.day>=w.road and Scene.waiting()==0 and S.rnd(100)<=55 and not h.dead then
local k=S.rnd(8)if k==w.rl then k=k%8+1 end
if Scene.push(k==5 and'wk2'or'wk3',{id='r'..k,c=to})then w.rl,w.road=k,S.st.day+6 end
end
return true
end
local function tripSync(c)
local h=S.st.hero
if not c.on and h.town==c.c then
c.on,c.e=true,S.st.day+c.days
give(boss()or'world',c.m,'trip')end
end
local function tripStart(a)local w,h=wk(),S.st.hero
w.tno=0
local c={c=a.c,h=h.town,k=a.kd,s=S.st.day,e=S.st.day+a.n+3,days=a.n,p=0,n=5+a.n//2,d=-1,u={},m=a.m}
w.trip=c
local ok=ride(a.c)tripSync(c)return T(KIND:get(a.kd)[2])..' '..(c.on and L(-4972)or L(-4973))
end
special=function(act,a)local w,h=wk(),S.st.hero
if act=='go'then return tripStart(a)elseif act=='more'then
if S.rnd(100)<=51+Hero.q(5)*10 then a.m=a.m+max(RATE,a.m*6//10)else Hero.fx({mood=-4})end
return F(L(-4974),money(a.m))..tripStart(a)..' '
elseif act=='no'then
w.tno=w.tno+1;w.tn=S.st.day+45*w.tno
return w.tno>1 and L(-4975)or''end
w.hc=a.kd
return''end
local function grade(c)local q=c.p*10//c.n;return q<6 and 1 or q<10 and 2 or q<15 and 3 or 4 end
local function tripEnd()local w,h,st=wk(),S.st.hero,S.st
local c,job=w.trip,h.job
local g=grade(c)w.trip,w.tc=nil,(w.tc or 0)+1
local s=''if c.g then
for _,p in ipairs(h.pp)do if p.town==c.h then p.rel=clamp(p.rel+3,0,100)end end
Hero.fx({mood=4})s=L(-4976)
end
if job then
local acct,pay=boss()local n=give(acct,pay*({0,10,25,45})[g]//100,'bonus')if n>0 then s=s..F(L(-4977),money(n))end
local up=({0,1,3,6})[g]+(c.k=='study'and g>1 and 3 or 0)if up>0 then s=s..learn(up)end
if g==4 or g==3 and c.k=='study'then s=s..' '..fx({rec=1,raise=g==4 and 3 or 2})
elseif g==1 then Hero.fx({mood=-10});w.tn=st.day+90 end
end
S.news(g==1 and{'1Do','1Do'}or g==2 and{'1Dp','1Dp'}or g==3 and{'1Dq','1Dq'}or{'1Dr','1Dr'},h.town)
Scene.push('wk1',{id='te'..g,c=c.c,m=s})end
local function tripAct(i)local w,h,st=wk(),S.st.hero,S.st
local c,a=w.trip,ACTS:get(i)if st.day>c.e then return S.note(L(-4982))end
if h.energy<a[3]+4 then return S.note(L(-4983))end
if st.min+a[2]*60>S.DAY then return S.note(L(-466))end
local e,text,pts=a[6],a[7],a[4]if e.gift and h.cash<4*RATE then return S.note(F(L(-256),money(4*RATE)))end
st.min,h.energy,c.u[i]=st.min+a[2]*60,h.energy-a[3],1
if a[5]>0 and S.rnd(100)>57+Hero.q(a[5])*10 then e,text,pts=a[8]or{},a[9],0 end
local s=T(text)local t=st.towns[c.c]if e.pal then
local who=P.chance(t,Town.find(t,'bed')[1]or 1,100)if who then s=s..F(L(-4984),P.name(who))end
elseif e.bribe then
local n=give({t.id,'biz'},(8+S.rnd(10))*RATE,'bribe')Hero.fx({mood=-8});s=s..' +'..money(n)..'.'if S.rnd(100)<=25 then s=s..L(-4985)..(M.caught(t,{'1Dw','1Dw'},90,14)or'')end
elseif e.gift then give({t.id,'biz'},-4*RATE,'gift');c.g=1
else
local r=fx(e)if r~=''then s=s..' '..r end
pts=e.p or pts
end
if pts~=0 then
c.p=max(0,c.p+pts)if pts>0 then c.d=st.day end
s=s..F(L(-4987),(pts>0 and'+'or'')..pts)end
S.note(s)end
scr.mission=function()local st,h,w=S.st,S.st.hero,wk()local c=w.trip
local b={{'h',L(-4988)}}if not c then b[2]={'t',L(-4989)};return b end
tripSync(c)local goal=st.towns[c.c]
b[2]={'s',Town.name(goal)..', '..T(KIND:get(c.k)[1])..L(-4990)..max(0,c.e-st.day)}b[3]={'img',30,function(g,x,y,wd)U.bold(x,y,L(-4991),19)local cw=280//c.n
for k=1,c.n do
local bx=x+104+(k-1)*cw
if k<=c.p then U.fill(bx,y+4,cw-5,14)else g:rect(bx,y+4,cw-5,14)end
end
U.bold(x+wd-50,y,c.p..'/'..c.n,19)end}local home=function()local ok,why=ride(c.h)if dead()then return end
if ok then tripEnd();U.back()elseif why then S.note(why)end
end
if not c.on then
b[4]={'t',F(L(-4992),Town.name(goal))}
b[5]={'b',L(-668),function()local ok,why=ride(c.c);if dead()then return end;tripSync(c);if not ok and why then S.note(why)end end}b[6]={'b',L(-2347),function()w.trip=nil;U.back()end}return b
end
if h.town==c.c then
b[4]={'t',T(KIND:get(c.k)[2])..L(-4993)}
for i=1,ACTS.n do
local a=ACTS:get(i)if not a[10]or a[10]==c.k then
local used=c.u[i]b[#b+1]={'s',used and L(-4994)or a[2]..L(-4995)..a[3]..(a[4]~=0 and L(-4996)..(a[4]>0 and'+'or'')..a[4]or'')..(a[5]>0 and L(-4997)or'')}
b[#b+1]={'b',fill(T(a[1]),c),function()tripAct(i)end,nil,used and''or nil}end
end
else b[4]={'t',h.town==c.h and L(-4998)or L(-4999)}end
local g=grade(c)b[#b+1]={'b',L(-5000)..(g==1 and L(-5001)or g==2 and L(-5002)or g==3 and L(-5003)or L(-5004)),home,nil,nil}if g<3 and st.day<c.e then b[#b+1]={'s',L(-5005)}end
return b
end
local PER={lorry=3,bus=2,train=1}function M.mode()local h=S.st.hero
local job=h.job
if not job or job.tier<2 then return end
local r=roleAt(S.st.towns[job.town],job.plot)local x=r and r[5]if not x then return end
if PER[x]then return job.tier==2 and not(r.was and S.year()<1912)and x or nil end
return'call',x
end
local function runs(t,mode)local list={}for _,r in ipairs(W.roadsOf(t.id))do if mode~='train'or r[4]==1 then list[#list+1]=r end end
table.sort(list,function(a,b)if a[3]~=b[3]then return a[3]<b[3]end return a[1]+a[2]<b[1]+b[2]end)local n=#list
if n>3 then list={list[1],list[(n+1)//2],list[n]}end
if wk().rn<6 and#list>2 then list[3]=nil end
return list
end
local function runWhy(mins,back)local st,h=S.st,S.st.hero
if h.ill then return L(-539)end
if h.energy<30 then return L(-5006)end
if st.min>600 or st.min+mins>S.DAY then return L(-5007)end
if not back and(h.did.shift==st.day or S.weekday()==7)then return L(-468)end
end
local function credit()local st,h=S.st,S.st.hero
local job=h.job
if job and h.did.shift~=st.day and S.weekday()<=6 then
h.did.shift,h.shifts,h.workDay=st.day,h.shifts+1,st.day
S.Career.shift(h,st.towns[job.town])S.Story.shift(h.town)job.due,job.wn=job.due+M.shiftPay(h,job),(job.wn or 0)+1
end
end
local function runGo(to,km,mode,back)local st,h,w=S.st,S.st.hero,wk()local mins=km*PER[mode]+20
local no=runWhy(mins,back)if no then return S.note(no)end
local from=h.town
game('run',{m=mode,km=km},function(score)local late,load,msg=max(0,70-score)*mins//100,clamp(50+score//2+S.rnd(12),0,100),''
st.min=st.min+mins
h.energy=max(5,h.energy-Hero.tire(15+mins//30))Hero.fx({food=-mins//40})if score<18 and S.rnd(100)<=35 then
load,late=max(0,load-35),late+50
if S.rnd(100)<=5 then
h.health,h.hurt,w.run=0,{work=100},nil
S.news({'1EG','1EG'},0)
Hero.die()return dead()end
Hero.fx({health=-min(20,max(0,h.health-10))},'work')msg=L(-5009)end
h.town,h.seen[to]=to,true
credit()local c=w.run
if not back then
local _,pay=boss()w.run={h=from,to=to,m=mode,km=km,late=late,load=load,day=st.day,pay=max(3*RATE,(pay or 420)*(10+mins*16//600)//100)}
give(boss()or'world',40,'trip')return S.note(msg..F(L(-5010),Town.name(st.towns[to]))..(late>5 and F(L(-5011),late)or L(-5012))..'.')end
late,load=late+c.late,(load+c.load)//2
local g=3-(late>10 and 1 or 0)-(late>45 and 1 or 0)-(late>120 and 1 or 0)-(load<75 and 1 or 0)-(load<45 and 1 or 0)if g<0 then g=0 end
local n=give(boss()or{to,'biz'},c.pay*({20,60,100,135})[g+1]//100,'wages')w.run,w.rn=nil,w.rn+1
local s=msg..(g==0 and L(-5013)or g==1 and L(-5014)or g==2 and L(-5015)or L(-5016))
..' '..(late>5 and F(L(-5017),late)or L(-5018))..'. '..(mode=='lorry'and L(-5019)or mode=='bus'and L(-5020)or L(-5021))..': '..load..'%. '
..F(L(-5022),money(n))..learn((2+g)//2)if w.rn%6==0 and w.rn<=18 then s=s..L(-5023)end
S.news({'1EW','1EW'},to,Town.pair(st.towns[c.to]),money(n))
show(g,'run',s)if S.Echo and S.rnd(100)<=30 then S.Echo.push('rn_'..(mode=='train'and 5+S.rnd(2)or S.rnd(5)),{})end
end)end
local function call()local st,h,w=S.st,S.st.hero,wk()if h.energy<15 then return S.note(L(-5025))end
if st.min+240>S.DAY then return S.note(L(-466))end
local _,pay,t=boss()local kind=roleAt(t,h.job.plot)[3]st.min,w.rest=st.min+240,st.day+10
h.energy=max(5,h.energy-Hero.tire(20))game(kind,{lv=h.skill<30 and 1 or h.skill<60 and 2 or 3,call=true},function(score)
local s=stars(score)local n=give(boss()or'world',max(3*RATE,pay*6//100)*({20,60,100,135})[s+1]//100,'wages')if s>1 then fame(s-1)end
show(s,kind,F(L(-5022),money(n))..learn((2+s)//2))end)end
scr.run=function()local st,h,w=S.st,S.st.hero,wk()
local c=w.run
if c and h.town~=c.to then w.run=nil;c=nil end
if c then
local km,mode=c.km,c.m
return{{'h',Town.name(st.towns[c.h])..' — '..Town.name(st.towns[c.to])},{'t',F(L(-5026),Town.name(st.towns[c.to]))},
{'b',L(-5027),function()runGo(c.h,km,mode,true)end,S.span(km*PER[mode]+20),runWhy(km*PER[mode]+20,true)},{'b',L(-5028),function()U.home('place')end}}end
local mode,what=M.mode()local b={{'h',mode=='call'and L(-5029)or L(-5030)}}
local job=h.job
if not mode or job.town~=h.town then b[2]={'t',L(-463)};return b end
local t=st.towns[job.town]if mode=='call'then
if st.day<w.rest then b[2]={'t',F(L(-5031),w.rest-st.day)}
else
b[2]={'t',S.cap(TT(what))..'.'}b[3]={'b',L(-5032),call,S.span(240)}end
b[#b+1]={'s',L(-5033)}
return b
end
b[2]={'s',L(-5034)..w.rn}local list=runs(t,mode)local _,pay=boss()for _,r in ipairs(list)do
local to=r[1]==t.id and r[2]or r[1]local mins=r[3]*PER[mode]+20
b[#b+1]={'s',r[3]..L(-5035)..S.span(mins)..' · '..(mode=='lorry'and L(-5036)..T(CARGO:get(S.hash(st.day,to,5)%CARGO.n+1))
or mode=='train'and L(-5037)or L(-5038))}b[#b+1]={'b',Town.name(st.towns[to]),function()runGo(to,r[3],mode)end,money(max(3*RATE,pay*(10+mins*16//600)//100)),runWhy(mins)}
end
b[#b+1]=#list==0 and{'t',L(-5039)}or{'s',L(-5040)}
return b
end
local C16={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local function seal(g,x,y,w)local r=res
local s,cx,cy=r.s,x+w//2,y+78
local function at(i,rad)return cx+C16[i%16+1]*rad//64,cy+C16[(i+12)%16+1]*rad//64 end
local function ring(rad)local p={}
for i=0,16 do p[#p+1],p[#p+2]=at(i,rad)end
g:polyline(p)end
if r.t then U.mid(x,w,y,r.t,17)end
if s==0 then
for e=-1,1,2 do
local a,i,o=cx+e*40,cx+e*9,cx+e*78
for k=0,4 do g:line(a-24,cy-40+k*18+e*3,a+24,cy-40+k*18+e*3)end
g:polyline({o,cy-60+e*4,i+e*4,cy-60-e*4,i-4,cy-40,i+5,cy-22,i-5,cy-4,i+6,cy+14,i-4,cy+32,i+3,cy+54,o,cy+58+e*4,o,cy-60+e*4})
end
else
for q=0,4 do g:polyline({cx-19,cy-8+q,cx-6,cy+8+q,cx+22,cy-22+q})end
ring(33);ring(37)if s==3 then ring(42)end
for i=0,15 do
if i~=4 and i~=12 then
if s>=2 then
local ax,ay=at(i,52)local bx,by=at(i+(i>4 and i<12 and 1 or-1),60)local dx,dy=(by-ay)//4,(ax-bx)//4
g:polyline({ax,ay,(ax+bx)//2+dx,(ay+by)//2+dy,bx,by,(ax+bx)//2-dx,(ay+by)//2-dy,ax,ay})
end
if s==3 and(i>6 and i<15 or i<2)then local ax,ay=at(i,68);local bx,by=at(i,76);g:line(ax,ay,bx,by)end
end
end
for e=-1,1,2 do g:polyline({cx+e*4,cy+36,cx+e*22,cy+32,cx+e*34,cy+70,cx+e*23,cy+64,cx+e*17,cy+74,cx+e*4,cy+36})end
end
U.mid(x,w,y+160,r.k=='run'and''or s==0 and L(-5041)or s==1 and L(-5042)or s==2 and L(-5043)or L(-5044),26,true)
end
scr.work_done=function()local r=res
local b={}if r then b[1]={'img',196,seal};b[2]={'t',r.g}else b[1]={'h',L(-922)}end
b[#b+1]={'gap',8}b[#b+1]={'b',L(-1058),function()res=nil;U.back()end}return b
end
local function button(id,i,x,label,sub)
local a=A.by[id]return{'b',label or T(a.name),function()A.run(a,i,x);dead()end,sub,(A.can(a,i,x))}end
local function tabs()return U.tabs({L(-5045),L(-5046),L(-5047),L(-5048)},tab,function(i)tab=i end)end
local function leads(b,t,most)local st=S.st
local list=Hero.leads(t,most)for _,e in ipairs(list)do
local q,best=st.towns[e.id],e.best
b[#b+1]={'s',Town.name(q)..L(-5049)..S.span(e.mins)..' · '..T(Town.at(q,best.plot).name)..L(-5050)..e.n}
b[#b+1]={'b',M.title(q,best.plot,best.tier),function()U.go('trip',e.id)end,money(weekPay(S.st.hero,{town=q.id,plot=best.plot,tier=best.tier}))..L(-817)}end
if#list==0 then b[#b+1]={'t',L(-5051)}end
return b
end
scr.work=function()local st,h,t,w=S.st,S.st.hero,Hero.town(),wk()local b={{'h',L(-922)},tabs()}if tab==4 then
b[3]={'t',L(-5052)}if h.paper~=st.day//7 then
b[4]={'s',L(-5053)}b[5]=A.by.paper and button('paper')or{'b',L(-5054),U.link('press')}return b
end
return leads(b,t,15)end
local job=h.job
if job then
local jt=st.towns[job.town]
local r,k=roleAt(jt,job.plot)local pct=plusPct(h,job.tier)b[#b+1]={'t',M.title(jt,job.plot,job.tier)..' · '..(job.tier==4 and L(-5055)or job.tier==3 and L(-5056)or job.tier==2 and L(-5057)or L(-5058))}
b[#b+1]={'s',T(k.name)..(jt~=t and', '..Town.name(jt)or'')..' · '..money(weekPay(h,job))..L(-817)..(pct>0 and' (+'..pct..'%)'or'')}b[#b+1]={'s',craft(r)..': '..h.skill..'/100 · '..F(L(-5059),job.wn or 0,money(job.due),job.miss)}
b[#b+1]=button('shift')b[#b+1]={'g',{L(-5060),U.link('career')},{L(-5061),U.link('team')}}b[#b+1]={'b',L(-5062),U.link('trade_skill')}if w.run or M.mode()then b[#b+1]={'b',w.run and L(-5063)or M.mode()=='call'and L(-5064)or L(-5030),U.link('run')}end
if r and jt==t then b[#b+1]={'b',(st.day-w.hl>=7 or w.hc)and L(-4916)or L(-5065),M.hard,nil,hardWhy()}end
local nxt
for c in k.tiers:gmatch('%d')do if tonumber(c)>job.tier and not nxt then nxt=tonumber(c)end end
if nxt and jt==t then b[#b+1]=button('raise',nil,nil,L(-5066)..M.title(jt,job.plot,nxt),money(weekPay(h,{town=jt.id,plot=job.plot,tier=nxt}))..L(-817))end
if w.trip then b[#b+1]={'b',L(-4988),U.link('mission')}end
b[#b+1]={'g',{L(-5067),U.link('week_plan')},{L(-5068),function()U.ask(L(-5069),L(-5070),L(-5071),function()return(select(2,A.run(A.by.quit)))end)end}}
elseif st.civ and st.civ.of and st.towns[st.civ.of.c]then
local of=st.civ.of
b[#b+1]={'t',Hero.post(h)..L(-5072)}b[#b+1]={'s',F(L(-5073),money(S.Civic.salary(st.towns[of.c])),of.left)}
b[#b+1]={'b',L(-5074),U.link('office')}return b
else
b[#b+1]={'t',F(L(-5075),T(K.edu[h.edu+1]),h.skill)}end
b[#b+1]={'gap',6}local vac,shown=Hero.vacancies(t),0
for _,v in ipairs(vac)do
local r,k=roleAt(t,v.plot)local load=v.tier>=3 and 1 or r and r[2]or 2
if(k.cat=='civic'and k.pub and 3 or(v.tier>=3 or load==1)and 2 or 1)==tab then
shown=shown+1
b[#b+1]={'s',T(k.name)..' · '..(load==3 and L(-5076)or load==2 and L(-5077)or L(-5078))
..L(-5079)..T(K.edu[K.tier[v.tier].edu+1])..' · '..craft(r)}b[#b+1]=button('apply',nil,v,M.title(t,v.plot,v.tier),money(weekPay(h,{town=t.id,plot=v.plot,tier=v.tier}))..L(-817))end
end
if shown<=1 then
b[#b+1]={'t',shown==0 and L(-5080)
or L(-5081)}leads(b,t,2)end
b[#b+1]={'b',L(-5082),U.link('gigs')}return b
end
local oldGo=U.go
function U.go(name,arg)
local st=S.st
local h=st and st.hero
local job=h and h.job
if name=='trip'and job and type(arg)=='number'and job.town==h.town and arg~=h.town and(job.leave or 0)<st.day and not(st.wk and(st.wk.trip or st.wk.run))and not h.dead then name='job_leave'end
return oldGo(name,arg)
end
scr.job_leave=function(to)local st,h=S.st,S.st.hero
local job=h.job
local goal=st.towns[to]local b={{'h',L(-5083)}}local function leave()U.back();oldGo('trip',to)end
if not goal then b[2]={'b',L(-771),U.back};return b end
if not job then b[2]={'b',L(-1058),leave};return b end
local jt=st.towns[job.town]b[2]={'t',M.title(jt,job.plot,job.tier)..' ('..T(Town.at(jt,job.plot).name)..')'}b[3]={'t',F(L(-5084),money(weekPay(h,job)),Town.name(goal))}
b[4]={'b',F(L(-5085),money(job.due)),function()Hero.lose({'09m','09m'});leave()end}local can=(job.wks or 0)>=1 or job.tier>=2 or h.hasRec
b[5]={'b',L(-5086),function()job.leave=st.day+7;leave()end,nil,not can and L(-5087)or nil}b[6]={'b',L(-5088),function()U.back()end}
return b
end
local D=S.Day
local function clearWork()res,paid,halt,tab=nil,0,nil,1 end
S.on('load',clearWork)S.on('begin',function()clearWork()S.st.wk=nil
end)local function finish(r,stop)local h,w=S.st.hero,wk()if h.dead then S.forget();U.home('dead');return end
w.rem=r.want-r.n
r.stop,r.paid,r.ru=stop,paid,S.ru
r.balance,r.diff=h.cash,h.cash+h.bank-r.cash
r.done,r.skill,r.after=h.shifts-r.sh,h.skill,{h.health,h.energy,h.food,h.mood}r.tasks=(S.Plan.get().count or 0)-r.tasks0
w.report=r
S.save()if r.want==1 then
if not S.saveError then S.note((stop and stop..' 'or'')..S.dateText()..' · '..S.Funds.signed(r.diff)..(r.done>0 and L(-5089)or''))end
elseif U.stack[#U.stack][1]~='week_report'then U.go('week_report')else U.page=1 end
end
local function advance(st,r)
if st~=S.st then return end
local h,w,B=st.hero,wk(),S.Body
local stop
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
for _=1,min(r.want-r.n,7)do
if Scene.waiting()>0 or st.story and st.story.pend and not st.story.off then
stop=L(-5090);break
end
local day,ill,job,home=st.day,h.ill,h.job,h.home
D.one()r.n=r.n+st.day-day
stop=h.dead and''or st.day==day and L(-5091)or h.ill and(not ill or h.ill.sev==2 and r.want>1)and L(-5092)
or job and not h.job and L(-5093)or home and not h.home and L(-5094)or h.food<=0 and L(-5095)or halt or B.stop~=''and B.stop or(r.want>1 and S.Plan.stop(h))or nil
if not stop and not Hero.works(h)and h.cash<20*RATE and st.day>=(w.pd or 0)and not(h.jail or h.army)then
w.pd=st.day+14
stop=L(-5096)end
if stop or Scene.waiting()>0 or h.army or st.way then break end
end
B.stop=nil
if stop or r.n>=r.want or Scene.waiting()>0 or h.army or st.way then return finish(r,stop)end
w.rem,w.report=r.want-r.n,nil
if not S.save()then return end
local function resume()if U.busyGo~=resume then return end
U.busy,U.busyGo=nil,nil
if S.st~=st then return end
local ok,err=S.Log.call('plan',advance,st,r)if not ok then S.err=err;S.note(tostring(err))end
if not U.busy and not h.dead then S.Story.tick();Scene.tick()end
U.redraw()end
U.busy,U.busyGo=L(-5097)..' '..r.n,resume
if ctx.after then
local ok,v,err=pcall(ctx.after,ctx,30,resume)
if ok and v~=false and not err then return end
end
resume()end
function D.live(n)local st,h=S.st,S.st.hero
if not h or h.dead or U.busy or n<=0 then return end
paid,halt,S.Body.stop=0,nil,nil
advance(st,{want=min(28,n),n=0,cash=h.cash+h.bank,hl=h.health,en=h.energy,fd=h.food,
md=h.mood,sk=h.skill,sh=h.shifts,day=st.day,tasks0=S.Plan.get().count or 0})end
local function pace(g,x,y,wd)local w=wk()local cw=(wd-12)//3
for i=1,3 do
U.btn(x+(i-1)*(cw+6),y,cw,42,i==1 and L(-5098)or i==2 and L(-5099)or L(-5100),function()w.tempo=i end,nil,w.tempo==i)
end
end
scr.week_plan=function()local st,h,t,w=S.st,S.st.hero,Hero.town(),wk()local job,home=h.job,h.home
local f=S.Funds.forecast()local b={{'h',L(-5067)},{'b',L(-5101),U.link('budget'),S.Funds.signed(f.net)},
{'s',S.F(L(-5102),money(f.pay),money(f.rent),money(f.food))},{'s',S.F(L(-5103),f.shifts)}}
if f.living>0 then b[#b+1]={'b',L(-5104),U.link('living'),money(f.living)}end
if f.short then b[#b+1]={'s',L(-5105)}end
if job then
b[#b+1]={'img',50,pace}
b[#b+1]={'s',w.tempo==1 and L(-5106)or w.tempo==3 and L(-5107)or L(-5108)}local gain=home and home.town==t.id and 100 or S.winter()and 40 or 60
local cost=Hero.tire(45,job.tier==1)+(w.tempo==3 and 8 or 0)b[#b+1]={'s',S.F(L(-5109),cost,gain)}else b[#b+1]={'g',{L(-5110),U.link('work')},{L(-4959),U.link('gigs')}}end
S.Plan.rows(b)if w.rem>0 then b[#b+1]={'b',L(-5111)..w.rem,function()D.live(w.rem)end}end
b[#b+1]={'g',{L(-5112),function()D.live(7)end},{L(-5113),function()U.ask(L(-5114),L(-5115),L(-5116),function()D.live(28)end)end}}
if w.report then b[#b+1]={'b',L(-5117),U.link('week_report')}end
return b
end
scr.week_report=function()local h,w=S.st.hero,wk()local r=w.report
local b={{'h',r and F(L(-5118),r.n)or L(-5119)}}if r then
if r.stop and r.stop~=''then b[#b+1]={'note',r.ru==S.ru and r.stop or L(-5120)}end
b[#b+1]={'b',L(-5121),U.link('budget'),S.Funds.signed(r.diff)}b[#b+1]={'s',S.F(L(-5122),r.done,money(r.paid),r.tasks)}
if r.skill>r.sk then b[#b+1]={'s',L(-2604)..(r.skill-r.sk)}end
local function need(label,now,was)b[#b+1]={'bar',label..(now~=was and(now>was and' +'or' ')..now-was or''),now}end
need(L(-457),r.after[1],r.hl);need(L(-4280),r.after[2],r.en)
need(L(-4282),r.after[3],r.fd);need(L(-5123),r.after[4],r.md)if h.ill then
b[#b+1]={'t',L(-5124)}
b[#b+1]={'b',L(-4456),U.link('clinic')}elseif not Hero.works(h)then b[#b+1]={'b',L(-922),U.link('work')}elseif h.food<35 then b[#b+1]={'b',L(-455),function()U.go('cat','food')end}end
if w.rem>0 then b[#b+1]={'b',L(-5125)..w.rem,function()D.live(w.rem)end}end
end
b[#b+1]={'b',L(-5126),function()U.back()end}return b
end
S.on('week',function()local st,h=S.st,S.st.hero
if not h or h.dead then return end
local w,day,job=wk(),st.day,h.job
local r,t
if job then
t=st.towns[job.town]r=roleAt(t,job.plot)if(job.wn or 0)>=3 then
local n=(job.wks or 0)+1
job.wks=n
if n%4==0 then h.hasRec=true end
if n==4 and h.town==t.id then
local who=P.chance(t,job.plot,100)if who then who.rel=who.rel+10;S.news({'1G7','1G7'},t.id,P.full(who))end
end
if n%96==0 and h.stats then
local k=r and(r[2]==3 and 1 or r[2]==2 and 2 or 4)or 2
if h.stats[k]<6 then h.stats[k]=h.stats[k]+1 end
end
end
job.wn=0
end
if h.jail or h.army then return end
for k=#w.log,1,-1 do
local e=w.log[k]if day>=e.d and Scene.waiting()==0 and(e.s==3 or job)then table.remove(w.log,k);Scene.push('wk2',{id=e.s==3 and'ht'or'hcl',kd=e.k});break end
end
if job and h.town==t.id and not w.trip and not w.run and not h.ill then
local wks=job.wks or 0
if day>=w.tn and wks>=3 and not h.mayor and r and r[4]~=''and(job.tier>=2 or S.rnd(4)==1)then
local kinds,list={},{}for k in r[4]:gmatch('%a+')do kinds[#kinds+1]=k end
for _,road in ipairs(W.roadsOf(t.id))do
local q=st.towns[road[1]==t.id and road[2]or road[1]]if W.natOf(q)==W.natOf(t)and Town.has(q,'bed')then list[#list+1]=q.id end
end
if list[1]then
local kd=kinds[S.rnd(#kinds)]w.tn=day+75+S.rnd(60)if Scene.push('wk3',{id='tof',c=list[S.rnd(#list)],kd=kd,n=KIND:get(kd)[3]+S.rnd(3),m=40+Hero.pay(t,job.tier,job.plot)*6//100})then return end
end
end
if day>=w.tw and Scene.waiting()==0 and wks>=2 and S.rnd(3)==1 then
local k=S.Self.choose({1,2,3,4},'wj')if k~=w.tl and Scene.push('wk3',{id='j'..k,f=S.rnd(2)==1})then w.tl,w.tw=k,day+(st.detail==1 and 140 or st.detail==3 and 40 or 70)+S.rnd(30)end
elseif r and day>=w.hn and day-w.hl>=7 and wks>=1 and Scene.waiting()==0 and HAND:get(r[3])[2]then
if Scene.push('wk2',{id='hc',kd=r[3]})then w.hn=day+(28+S.rnd(21))*min(3,1+w.hk//15)end
end
end
if not job and h.cash<6*RATE and h.health>15 then
local n=give({h.town,'biz'},Hero.pay(Hero.town(),1)*(30+Hero.q(1)*2)//100,'wages')h.energy=max(10,h.energy-12)
if n>0 and day>=(w.poor or 0)then
w.poor=day+28
S.news({'1G8','1G8'},h.town,money(n))end
end
end)S.on('night',function()local st,h=S.st,S.st.hero
if not h or h.dead then return end
local day=st.day
if day%7==0 then Hero.fx({mood=4})end
local w=st.wk
if not w then return end
local c,r=w.trip,w.run
if c then
tripSync(c)if not c.on then
if day>c.s+3 then w.trip=nil end
elseif h.town==c.c and day-1<=c.e then
give(boss()or'world',c.m,'trip')if day%7~=0 then
local job=h.job
if job then
job.due,job.wn=job.due+M.shiftPay(h,job),(job.wn or 0)+1
h.workDay=day-1
S.Career.shift(h,st.towns[job.town],day-1)end
if c.d~=day-1 then c.p=c.p+1 end
end
if day==c.e then halt=L(-5129)end
elseif day>c.e+4 then
w.trip=nil
S.news({'1GA','1GA'},0)end
end
if r then
if h.town~=r.to or day>r.day+5 then w.run=nil else give(boss()or'world',40,'trip')end
end
end)local more=U.dealsMore
more[#more+1]={{'1DV','1DV'},'gigs'}more[#more+1]={{'1FB','1FB'},'week_plan'}more[#more+1]={{'1Dy','1Dy'},'mission',function()return S.st.wk and S.st.wk.trip~=nil end}
end
do
local S=Sim
local L,T,F,K,W,Town,Hero,A,U,P,Scene=S.L,S.T,S.F,S.K,S.W,S.Town,S.Hero,S.A,S.U,S.People,S.Scene
local scr,hash,clamp,money,pay=U.screens,S.hash,S.clamp,S.money,S.pay
local min,max=math.min,math.max
local RATE=40
local M={}S.Money=M
local function mon()
local s=S.st
local m=s.mon
if not m then m={ln={},own={},ipo={},o={},j={},g={}};s.mon=m end
return m
end
local function hero()return S.st.hero end
local function fame(id,n)if n and n~=0 then return S.Self.fame(id,n)end local h=hero();return h.fame and h.fame[id]or 0 end
local function sums(s)return S.Story.sums(s)end
local function spend(mins)local st=S.st
if st.min+mins>S.DAY then S.note(L(-466));return false end
st.min=st.min+mins
return true
end
local function odds(n)return n>=70 and L(-5131)or n>=50 and L(-5132)or n>=30 and L(-306)
or n>=15 and L(-307)or L(-5133)end
local function hit(n)return S.rnd(100)<=n end
local function ask(title,text,label,fn)U.ask(title,text,label,fn)end
local function ab(id,x,label,sub,after)local a=A.by[id]return{'b',label or T(a.name),function()
local ok=A.run(a,nil,x)if hero().dead then S.forget();U.home('dead')elseif ok and after then after()end
end,sub,A.can(a,nil,x)}end
local function person(key,salt)local r=hash(S.st.seed,key,salt)return{f=r%5<2,n=r//5%12+1,s=r//60%16+1,age=30+r//960%41,tm=r//39360%4+1}
end
local function fameWord(id)local n=fame(id)return n>=50 and L(-5134)or n>=15 and L(-5135)or n>-15 and L(-5136)or n>-50 and L(-5137)or L(-5138)
end
local function face(b,q,l1,l2,l3)b[#b+1]={'img',104,function(g,x,y)S.Face.who(g,x,y,0.85,q)U.bold(x+104,y+6,F(L(-5139),q.age),19);U.text(x+104,y+34,l1,17)if l2 then U.text(x+104,y+58,l2,16)end
if l3 then U.text(x+104,y+80,l3,16)end
end}end
local TX=S.data(13671,0,18,{stage=1,brand=2,coin=3,good=4,bad=5,temper=6,hi=7,coax=8,pro=9,con=10,serv=11,care=12,edu=13,safe=14,clean=15,gift=16,rank=17,way=18})local KIND={g={'1Hn','1Hn'},s={'1Ho','1Ho'},b={'1Hp','1Hp'},h={'1Hq','1Hq'},m={'1Hr','1Hr'}}local function loanOf(k)for _,l in ipairs(mon().ln)do if l.k==k then return l end end end
function M.limit()local h,t=hero(),Hero.town()local lim,own=h.job and S.Work.weekPay(h,h.job)*8 or S.st.civ and S.st.civ.of and S.wx(1240)*8 or 0,false
for i=1,#t.plots do if t.plots[i]>>16&3==2 then own=true;lim=lim+Town.price(t,i)//4 end end
for _,l in ipairs(mon().ln)do if l.k~='s'then lim=lim-l.p end end
if h.traits and h.traits.record then lim=lim//2 end
if own and lim<1000*RATE then lim=1000*RATE end
if lim>0 then lim=lim//100*S.Self.lean(t)end
if(h.auditUntil or 0)>S.st.day then lim=lim+lim//5 end
if S.Press.active("panic",t.id)then lim=lim//2 end
return clamp(lim,0,4000000)//1000*1000
end
local function borrow(k,sum,rate,wk,at)local m=mon()pay('world','hero',sum,'loan')m.ln[#m.ln+1]={k=k,p=sum,r=rate,w=wk,s=0,t=hero().town,at=at}end
function M.owed()local n=0;for _,l in ipairs(mon().ln)do n=n+l.p end return n end
function M.papers()local m,n=mon(),0;for i,o in pairs(m.own)do local q=m.a[i];if q then n=n+o.n*q.p end end return n end
function M.billMax()return S.px(400*RATE)end
function M.bill()for _,l in ipairs(mon().ln)do if l.k=='m'then return l.p end end return 0 end
function M.medical(sum)local m=mon()pay('world','hero',sum,'loan')for _,l in ipairs(m.ln)do if l.k=='m'then l.p=l.p+sum;l.w=max(l.w,l.p//20);return end end
m.ln[#m.ln+1]={k='m',p=sum,r=0,w=max(2*RATE,sum//20),s=0,t=hero().town}end
local function closed(m,n)table.remove(m.ln,n)S.news({'1Hs','1Hs'},0)end
local function repay(n,sum)local m,h=mon(),hero()local l=m.ln[n]
sum=min(sum,l.p)if h.cash<sum then return S.note(S.F(L(-1460),money(sum)))end
pay('hero','world',sum,'loan')l.p=l.p-sum
if l.p<=0 then closed(m,n)end
end
local function seize(h,m,l)for i in pairs(m.own)do M.sell(i,false,true)end
if h.cash<l.p then
local bt,bi,bv
for _,t in ipairs(S.st.towns)do
for i=1,#t.plots do
if t.plots[i]>>16&3==2 and t.plots[i]&63>0 and not(h.home and h.home.town==t.id and h.home.plot==i)then
local v=t.id*1000+i==l.at and 2000000000 or Town.price(t,i)if v>(bv or 0)then bt,bi,bv=t,i,v end
end
end
end
if bt then
local name=Town.at(bt,bi).name
A.by.sell.run(h,bt,nil,bi)S.news({'1Ht','1Ht'},0,name)end
end
local x=min(h.cash,l.p)if x>0 then pay('hero','world',x,'loan');l.p=l.p-x end
end
local function loans(h,m)for n=#m.ln,1,-1 do
local l=m.ln[n]local int=l.p*l.r//48000
local due=min(l.w,l.p+int)if h.cash<due and h.cash+h.bank>=due then pay('bank','hero',due-h.cash,'deposit')end
l.p=l.p+int
if h.cash>=due then
pay('hero',{l.t,'biz'},min(int,due),'interest');pay('hero','world',due-min(int,due),'loan')
l.p,l.s=l.p-due,0
else
l.s=min(5,l.s+1)if l.s==1 then S.news({'1Hu','1Hu'},0,money(due))elseif l.s==3 then S.news({'1Hv','1Hv'},0)
elseif l.s==4 then S.news({'1Hw','1Hw'},0)end
if l.s>=4 then seize(h,m,l)elseif l.s==3 then
local x=min(h.cash,l.p)if x>0 then pay('hero','world',x,'loan');l.p=l.p-x end
end
if l.s==5 then fame(l.t,-3);Hero.fx({mood=-6})end
end
if l.p<=0 then closed(m,n)end
end
end
local function pct(r)return r//10 ..L(-5243)..r%10 ..'%'end
scr.bank=function()local h,m,t=hero(),mon(),Hero.town()local here=Town.has(t,'bank')local b={{'h',L(-5244)},{'r',L(-5245),money(h.bank)..L(-5246)}}
if here then
b[#b+1]=U.moneyRow('put')b[#b+1]=U.moneyRow('take')else b[#b+1]={'s',L(-5247)}end
if h.debt then
b[#b+1]={'r',L(-1336),money(h.debt)}b[#b+1]={'b',L(-5248)..money(min(h.debt,10*RATE)),function()S.Story.repay()end}
end
for n,l in ipairs(m.ln)do
b[#b+1]={'r',T(KIND[l.k]),money(l.p)}b[#b+1]={'s',pct(l.r)..L(-5249)..money(l.w)..L(-5250)..T(TX:get('stage')[min(4,l.s)+1])}b[#b+1]={'b',L(-5251),function()
U.sum(T(KIND[l.k]),L(-5252)..money(l.p)..L(-5253)..money(h.cash),min(l.p,h.cash),L(-5254),function(v)repay(n,v)end)end,nil,h.cash<=0 and L(-789)or nil}end
if#m.ln==0 and not h.debt then b[#b+1]={'s',L(-5255)}end
if not here then return b end
local lim=M.limit()b[#b+1]={'t',lim>0 and F(L(-5256),money(lim))or L(-5257)}
if loanOf('g')then b[#b+1]={'s',L(-5258)}elseif lim>0 then
b[#b+1]={'b',L(-5259),function()U.sum(L(-5260),L(-5261),lim,L(-5262),function(amt)
U.go('loan',{k='g',c=amt,fn=function()return true end,d=1,y=2})end)end,L(-4968)..money(lim)}end
local pal=h.job
for _,p in ipairs(h.pp)do if p.rel>=60 then pal=true end end
b[#b+1]={'b',sums(L(-5263)),function()ask(L(-5264),sums(L(-5265)),L(-5266),function()borrow('s',120*RATE,75,8*RATE)end)end,nil,
loanOf('s')and L(-5258)or not pal and L(-5267)or nil}
return b
end
local function papers()local m,st=mon(),S.st
local a=m.a
if not a then
a={{k=1,p=1000,v=1000,h={}}}m.a=a
for id,t in ipairs(st.towns)do
local u=Town.count(t,'plant')>0 and K.by.plant or Town.count(t,'factory')>0 and K.by.factory or Town.count(t,'mine')>0 and K.by.mine
if u and#a<7 and hash(st.seed,id,901)%4>0 then
local v=320+hash(st.seed,id,902)%40*40
a[#a+1]={k=2,c=id,u=u,b=(#a+st.seed)%12+1,p=v*(70+hash(st.seed,id,903)%70)//100,v=v,o=v,h={}}end
end
if a[3]then a[3].x=st.day+60+S.rnd(490)end
end
local y,has=S.year(),{}
for _,q in ipairs(a)do has[q.k]=true end
if y>=1971 and not has[3]then
for c=1,min(4,st.nn or 1)do
local v=500+hash(st.seed,c,905)%30*120
if c~=W.natOf(st.towns[1])then a[#a+1]={k=3,c=c,p=v,v=v,h={}}end
end
end
if y>=1976 and not has[4]then a[#a+1]={k=4,p=2000,v=2000,h={}}end
if y>=2010 and not has[5]then a[#a+1]={k=5,p=360,v=360,h={}}end
return a
end
local function brand(q)return TX:get('brand')[q.b]end
local function nameOf(q)if q.k==2 then return'«'..T(brand(q))..'»'end
if q.k==3 then return T(TX:get('coin')[(q.c-1)%8+1])..' · '..W.natName(q.c)end
return q.k==1 and L(-5268)or q.k==4 and L(-5269)or L(-5270)end
local function about(q)if q.k==2 then return T(K.list[q.u].name)..', '..Town.name(S.st.towns[q.c])end
return q.k==3 and L(-5271)or q.k==1 and L(-5272)or q.k==4 and L(-5273)
or L(-5274)end
local function fee()local t=Hero.town()if S.year()>=1998 then return 3 end
if Town.has(t,'bank')then return Town.pop(t)>=1500 and 10 or 25 end
if S.year()>=1905 and Town.has(t,'mail')then return 25 end
end
local function worthOf(q,n)return n*q.p//1000*1000+n*q.p%1000 end
function M.buy(i,cash)local m,h,f=mon(),hero(),fee()local q=m.a[i]if not f or q.dead then return S.note(L(-5275))end
local o=m.own[i]or{n=0,b=0}
local unit=q.p*(1000+f)local n=min(min(cash,h.cash,400000)*1000//unit,320000//q.p-o.n)if n<1 then return S.note(L(-5276))end
local c=(n*unit+999)//1000
pay('hero','world',c,'stock')o.n,o.b=o.n+n,o.b+c
m.own[i]=o
S.note(F(L(-5277),n,money(c)))end
function M.sell(i,half,force)local m,f=mon(),fee()local q,o=m.a[i],m.own[i]if force then f=f or 25 end
if not f or not o then return S.note(L(-5278))end
local n=half and max(1,o.n//2)or o.n
local v=n*q.p
local got=v//1000*(1000-f)+v%1000*(1000-f)//1000
local base=n==o.n and o.b or o.b//2
pay('world','hero',got,'stock')o.n,o.b=o.n-n,o.b-base
if o.n<1 then m.own[i]=nil end
S.note(F(got>=base and L(-5279)or L(-5280),money(got),money(math.abs(got-base))))
end
local function seen(q)if not q.s or S.st.day-q.s>120 then return L(-5281)end
if q.r==0 then return L(-5282)end
return q.r>=115 and L(-5283)or q.r<=87 and L(-5284)
or L(-5285)end
local function fall(m,i,q)q.p,q.v,q.x,q.dead=4,4,nil,true
m.nw={S.st.day,i,9}end
local function give(acc,sum)if sum<=0 or S.st.towns[acc[1]][acc[2]]<sum then return 0 end
pay(acc,'hero',sum,'dividend')return sum
end
local function market(m)local a,st=m.a,S.st
local wk=st.day//7
local function d(i,s,n)return hash(st.seed,wk,i*8+s)%n+1 end
local crash=d(0,0,420)==1
local sum,cnt=0,0
for i,q in ipairs(a)do
local was,k=q.p,q.k
if k==2 and not q.dead then
local t=st.towns[q.c]local c=Town.scan(t)local tv=q.o*((c.n[q.u]or 0)==0 and 50 or 70+(c.jobs>0 and(t.emp or 0)*30//c.jobs or 0))//100
q.v=max(24,q.v+(tv-q.v)//40+q.v*(d(i,1,41)-21)//2000)if d(i,2,60)==1 then
local up=d(i,3,2)==1
q.v,q.p=q.v*(up and 115 or 85)//100,q.p*(up and 108 or 92)//100
m.nw={st.day,i,up and d(i,4,4)or 4+d(i,4,4)}if next(m.own)then S.news({'«{1}»: {2}','"{1}": {2}'},0,brand(q),TX:get(up and'good'or'bad')[m.nw[3]-(up and 0 or 4)])end
end
if q.x then
q.p=q.p*126//125+1
if st.day>q.x then
fall(m,i,q)if next(m.own)then S.news({'1Ic','1Ic'},0,brand(q))end
end
else q.p=q.p+(q.v-q.p)//20 end
if not q.dead then q.p=max(4,q.p*(975+d(i,5,49))//1000);sum=sum+q.p*1000//q.o;cnt=cnt+1 end
elseif k==3 then
q.v=clamp((q.v*(995+d(i,1,9))+500)//1000,100,40000)if d(i,2,220)==1 then q.v=q.v*3//5;m.nw={st.day,i,10}end
q.p=max(50,q.p+(q.v-q.p)*3//10+d(i,3,21)-11)
elseif k==5 then q.p=clamp(q.p*(856+d(i,1,287))//1000,20,900000)end
if crash and(k==2 and not q.dead or k>=4)then q.p=max(4,q.p*62//100)end
local hh=q.h
hh[#hh+1]=was
if#hh>24 then table.remove(hh,1)end
end
for _,q in ipairs(a)do if q.k==4 and cnt>0 and m.mean then q.p=max(50,q.p*clamp(sum//cnt*1000//m.mean,500,1500)//1000)end end
m.mean=cnt>0 and sum//cnt or nil
if crash then
m.nw={st.day,0,11}if next(m.own)then S.news({'1Id','1Id'},0)end
end
m.q=(m.q or 0)+1
if m.q>=12 then
m.q=0
local got,cap=0,1
for id,t in ipairs(st.towns)do if t.cap and t.nat==W.natOf(Hero.town())then cap=id end end
for i,o in pairs(m.own)do
local q=a[i]if q.k==1 then got=got+give({cap,'gov'},o.n*10)elseif q.k==2 and not q.dead and not q.x then got=got+give({q.c,'biz'},o.n*q.v*9//1000)
elseif q.k==4 and a[2]then got=got+give({a[2+wk%cnt].c,'biz'},o.n*q.p*7//1000)end
end
if got>0 then S.news({'1Ie','1Ie'},0,money(got))end
end
end
local function nwLine(m)local e=m.nw
local q=e and m.a[e[2]]if not e or S.st.day-e[1]>=14 then return end
if e[3]==11 then return L(-5287)end
if e[3]==10 then return nameOf(q)..L(-5289)end
if e[3]==9 then return nameOf(q)..L(-5290)end
return nameOf(q)..': '..T(TX:get(e[3]>4 and'bad'or'good')[(e[3]-1)%4+1])end
local function chart(g,q,x,y,w,h)local hh,lo,hi=q.h,q.p,q.p
for _,v in ipairs(hh)do lo,hi=min(lo,v),max(hi,v)end
if(hi-lo)*16<q.p then lo,hi=lo-q.p//20-1,hi+q.p//20+1 end
local n,pts=#hh+1,{}for k=1,n do
local v=hh[k]or q.p
pts[#pts+1]=x+(k-1)*w//max(1,n-1);pts[#pts+1]=y+h-(v-lo)*h//(hi-lo)end
if n>1 then g:polyline(pts)end
end
local function change(q)local o=q.h[max(1,#q.h-3)]or q.p
local n=(q.p-o)*100//max(1,o)return(n>0 and'+'or'')..n..'%'end
local function mine(t,i)local h=hero();return t.plots[i]>>16&3==2 and t.plots[i]&63>0 and not(h.home and h.home.town==t.id and h.home.plot==i)end
local tab=1
scr.stock=function()local m,t=mon(),Hero.town()local a=papers()local sum=0
for i,o in pairs(m.own)do sum=sum+worthOf(a[i],o.n)end
local b={{'h',L(-5291)},{'s',L(-5292)},{'t',L(-5293)..money(sum)},U.tabs({L(-5294),L(-5295),L(-5296)},tab,function(k)tab=k end)}
if tab==3 then
local any
for i=1,#t.plots do
if mine(t,i)then
local key,w=t.id*1000+i,Town.price(t,i)local q=m.ipo[key]any=true
b[#b+1]={'r',T(Town.at(t,i).name),L(-5297)..money(w)..(q and F(L(-5298),q.s)or'')}if q then b[#b+1]={'bar',L(-5299),q.m,q.m>=50 and L(-5300)or q.m>=15 and L(-5301)or L(-5302)}end
local g={'g'}for _,s in ipairs{10,25,40}do
g[#g+1]={s..'%',function()if w<5000*RATE then return S.note(F(L(-5303),money(5000*RATE),money(w)))end
if(q and q.s or 0)+s>80 then return S.note(L(-5304))end
local got=w//100*s*92//100
ask(F(L(-5305),s),F(L(-5306),money(got)),L(-5307),function()
pay('world','hero',got,'issue')local e=m.ipo[key]or{s=0,m=60}e.s=e.s+s
m.ipo[key]=e
S.news({'1Iy','1Iy'},0,Town.at(t,i).name,e.s)end)end}end
if q then
local c=w//100*q.s*11//10
g[#g+1]={L(-5309),function()
ask(L(-5310),money(c)..'.',L(-5311),function()if hero().cash<c then return S.note(F(L(-1460),money(c)))end
pay('hero','world',c,'issue');m.ipo[key]=nil
end)end}end
b[#b+1]=g
end
end
if not any then b[#b+1]={'t',L(-5312)}end
return b
end
local any
for i,q in ipairs(a)do
local o=m.own[i]if tab==1 or o then
any=true
b[#b+1]={'img',64,function(g,x,y,w)U.round(x-8,y,w+16,58)U.bold(x+2,y+6,nameOf(q),18);U.text(x+2,y+32,o and L(-5313)..o.n..' · '..money(worthOf(q,o.n))or about(q),15)
chart(g,q,x+270,y+10,70,38)U.bold(x+352,y+6,money(q.p),17);U.text(x+352,y+32,q.dead and L(-5314)or change(q),16)U.hit(x-8,y,w+16,58,function()U.go('paper',i)end)end}end
end
if not any then b[#b+1]={'t',L(-5315)}end
local s=nwLine(m)if s then b[#b+1]={'s',s}end
return b
end
scr.paper=function(i)local m,h,f=mon(),hero(),fee()local q=m.a and m.a[i or 0]if not q then return{{'h',L(-5291)}}end
local o=m.own[i]local b={{'h',nameOf(q)},{'s',about(q)},{'img',150,function(g,x,y,w)
U.bold(x,y,money(q.p),26);U.text(x+200,y+8,L(-5316)..change(q),18)U.round(x-2,y+40,w+4,104);chart(g,q,x+4,y+48,w-8,88)end},{'t',o and F(L(-5317),o.n,money(worthOf(q,o.n)),money(o.b))or L(-5318)},
{'s',f and L(-5319)..pct(f)or L(-5320)}}if q.k==2 and not q.dead then
b[#b+1]={'t',seen(q)}b[#b+1]={'b',L(-5321),function()
if not spend(120)then return end
q.s,q.r=S.st.day,q.x and 0 or q.v*100//q.p
Hero.fx({energy=-8})end,nil,h.town~=q.c and L(-5322)..Town.name(S.st.towns[q.c])..'.'or nil}if q.x and q.r==0 and q.s and S.st.day-q.s<=120 then
b[#b+1]={'b',L(-5323),function()
fall(m,i,q)local t=Hero.town()pay(t.biz>=60*RATE and{t.id,'biz'}or'world','hero',60*RATE,'story')fame(t.id,10)S.note(sums(L(-5324)))
S.news({'1JD','1JD'},0,brand(q))end}end
end
if f and not q.dead then
b[#b+1]={'b',L(-4050),function()U.sum(L(-5326),L(-5327),h.cash,L(-5328),function(v)M.buy(i,v)end)
end,nil,h.cash<=0 and L(-789)or nil}end
if o then b[#b+1]={'g',{L(-5329),function()M.sell(i,true)end},{L(-5330),function()M.sell(i)end}}end
return b
end
local sell0=A.by.sell.run
A.by.sell.run=function(h,t,i,x)local m=mon()local key=t.id*1000+x
local q=m.ipo[key]local due=q and Town.price(t,x)//100*q.s
local out=sell0(h,t,i,x)if q then pay('hero','world',min(h.cash,due),'issue');m.ipo[key]=nil end
m.o[key]=nil
return out
end
local function holders(h,m)
for key,q in pairs(m.ipo)do
local t,i=S.st.towns[key//1000],key%1000
if not mine(t,i)then m.ipo[key]=nil
else
local y=Town.yield(t,i)pay('hero','world',min(h.cash,y*q.s//100),'issue')q.m=clamp(q.m+(y>0 and 1 or-3),0,100)if q.s>50 and q.m<15 then
S.news({'1JJ','1JJ'},0,Town.at(t,i).name)
A.by.sell.run(h,t,nil,i)elseif hash(S.st.seed,S.st.day,key,7)%40==0 and t.id==h.town and Scene.waiting()==0 then Scene.push('sx_meet',{key=key})end
end
end
end
local function mood(a,n)local q=mon().ipo[a.key];if q then q.m=clamp(q.m+n,0,100)end end
Scene.def('sx_meet',{t={'1JK','1JK'},
x=function(a)return T(Town.at(S.st.towns[a.key//1000],a.key%1000).name)..L(-5333)end,
o={{function()return sums(L(-5334))end,function(a)if hero().cash<10*RATE then S.note(sums(L(-5335)));return false end
pay('hero',{hero().town,'biz'},10*RATE,'issue');mood(a,12)return L(-5336)end},
{{'1JP','1JP'},function(a)mood(a,hit(50)and 10 or-4);Hero.fx({mood=-2});return L(-5338)end},
{{'1JR','1JR'},function(a)mood(a,16);Hero.fx({mood=-5});return L(-5340)end}}})Scene.def('sx_tip',{t={'1JT','1JT'},
x=function(a)return F(L(-5342),nameOf(mon().a[a.i]))end,o={{function()return sums(L(-5343))end,function(a)
local q=mon().a[a.i]if hero().cash<30*RATE or not fee()or q.dead then S.note(sums(L(-5344)));return false end
q.p=q.p*(hit(45)and 125 or 80)//100
M.buy(a.i,30*RATE)return L(-5345)end},
{{'1JY','1JY'},function()Hero.fx({mood=1});return L(-5347)end}}})local price0=Town.price
local function ad(t,i,p)local k=K.list[p&63]
return p>>6&3==2 or k.cap>0 and k.cap<=8 and p>>8&255==0 or hash(S.st.seed,t.id*1000+i,954+S.st.day//56)%5==0
end
local function owner(t,i)local k,p=Town.at(t,i)if not k or p>>16&3~=0 or p>>6&3==1 or p>>18&15==0 then return end
local key=t.id*1000+i
local q=person(key,951)
q.key,q.d,q.i,q.t,q.k,q.ad=key,mon().o[key]or{},i,t,k,ad(t,i,p)return q
end
function Town.price(t,i)local v=price0(t,i)local m=S.st.mon
local d=m and m.o[t.id*1000+i]if d then
local own=(t.plots[i]or 0)>>16&3
if d.a and own==0 then return d.a end
if d.paid and own==2 and(d.f or S.st.day-d.u<336)and d.paid*5//4<v then return d.paid*5//4 end
end
return v
end
local function least(q)local d=q.d
local kf=(q.ad and 100 or({135,180,110,115})[q.tm])*(100-Hero.q(5)*3)//100*(600-clamp(fame(q.t.id),-60,60))//600*(100-(d.m or 0))//100
if d.f then kf=kf*3//4 end
return price0(q.t,q.i)//100*max(kf,d.f and 54 or 72)
end
local function keep(q)q.d.u=S.st.day;mon().o[q.key]=q.d;return q.d end
local function shut(q)local no=(q.d.no or 0)-S.st.day
if no>0 then S.note(L(-5348)..no..'.');return true end
end
local function coaxOdds(q)return clamp(({35,18,55,45})[q.tm]+Hero.q(5)*8+fame(q.t.id)//5+S.Self.regard(q.t)*4,5,90)end
local function pressOdds(q)return clamp(22+({0,-18,5,30})[q.tm]+Hero.q(1)*6-fame(q.t.id)//4+(S.Self.is('cruel')and 8 or 0),5,85)end
local function bid(q,n)if shut(q)then return end
if hero().cash<n then return S.note(L(-5349))end
if not spend(20)then return end
local d=keep(q)local r=n*100//max(1,least(q)//100)//100
if r>=100 then
d.a,d.no,d.t=n,nil,nil
S.note(r>=160 and L(-5350)or F(L(-5351),money(n)))
return true
end
d.t=(d.t or 0)+(r<40 and 2 or 1)local left=(Hero.q(5)>=2 and 4 or 3)-d.t
local s=r<40 and L(-5352)or r<75 and L(-5353)
or L(-5354)if left<=0 then d.t,d.no=nil,S.st.day+10;s=s..L(-5355)
else s=s..L(-5356)..left..'.'end
S.note(s)return left<=0
end
local function coax(q)local d=q.d
if shut(q)then return end
if d.day==S.st.day then return S.note(L(-5357))end
if(d.m or 0)>=15 then return S.note(L(-5358))end
if not spend(60)then return end
keep(q).day=S.st.day
if hit(coaxOdds(q))then
d.m=(d.m or 0)+5
S.note(L(-5359))
else
S.note(T(TX:get('coax')[q.tm]))if hit(25)then d.no=S.st.day+5 end
end
end
local function press(q)local d,h,id=q.d,hero(),q.t.id
if shut(q)then return end
if d.f then return S.note(L(-5360))end
if not spend(60)then return end
keep(q)if hit(pressOdds(q))then
d.a,d.f=nil,1
fame(id,-5)return S.note(L(-5361))
end
d.no=S.st.day+30
local s=fame(id)>=25 and L(-5362)or q.tm==2 and L(-5363)or L(-5364)
fame(id,-3)if hit(26+(h.fame[id]<0 and 10 or 0))then
local fine=min(h.cash,60*RATE)if fine>0 then pay('hero',{id,'gov'},fine,'fine')end
Hero.fx({mood=-20})S.news({'1Jr','1Jr'},0,{'1Js','1Js'},money(fine))
s=s..L(-5367)end
S.note(s)end
for _,id in ipairs{'buy','buy_home'}do
local a=A.by[id]local test,run=a.test,a.run
a.test=function(h,t,i,x)local q=id=='buy'and x and owner(t,x)if q and not(q.d.a or q.ad)then return L(-5368)end
return test(h,t,i,x)end
a.run=function(h,t,i,x)local m,key=mon(),t.id*1000+x
local d=m.o[key]local v=d and d.a and price0(t,x)local out=run(h,t,i,x)m.o[key]=v and d.a<v*4//5 and{paid=d.a,u=S.st.day,f=d.f}or nil
return out
end
end
local DOWN={h={20,30,50},b={40,50,60},g={0}}
local YEARS={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local function rate(kind,d,y)if kind=='g'then return 104+(y-1)*4 end
return(kind=='h'and 60 or 80)+(d==1 and 10 or d==3 and-5 or 0)+(y-1)*5
end
local function weekly(n,r,years)local N=years*48
return n//N+(n//100)*r//480*(N+1)//(2*N)+1
end
function M.own(kind,cost)return cost*DOWN[kind][1]//100 end
local function income(h)return h.job and S.Work.weekPay(h,h.job)or S.st.civ and S.st.civ.of and S.wx(1240)or 0 end
local function refuse(kind,h,t,w,cost)if not Town.has(t,'bank')then return L(-5369)end
if loanOf(kind)then return kind=='h'and L(-5370)or L(-5371)end
if kind=='g'then if cost>M.limit()then return F(L(-5372),money(max(0,M.limit())))end return end
if h.traits and h.traits.record then return L(-5373)end
local inc=income(h)+(kind=='b'and cost//150 or 0)if kind=='h'and inc==0 then return L(-5374)end
if w*100>inc*40 then return F(L(-5375),money(inc))end
end
function M.credit(kind,cost,fn,key,d,y)
local h=hero()d,y=d or 2,y or 2
local n=cost-cost*DOWN[kind][d]//100
local r=rate(kind,d,y)local w=weekly(n,r,YEARS[kind][y])local before=h.cash
pay('world','hero',n,'loan')local ok=fn()if ok==false or kind~='g'and h.cash>before+n-cost//2 then pay('hero','world',min(n,h.cash),'loan');return false end
local m=mon()m.ln[#m.ln+1]={k=kind,p=n,r=r,w=w,s=0,t=h.town,at=key}S.news({'1K0','1K0'},0,KIND[kind],money(n),money(w))return true
end
function M.creditRow(kind,cost,fn,key,after)local h=hero()
local off=refuse(kind,h,Hero.town(),0,cost)return{'b',kind=='h'and L(-5377)or L(-5378),function()U.go('loan',{k=kind,c=cost,fn=fn,key=key,after=after,d=2,y=2})end,F(L(-5379),money(cost*DOWN[kind][1]//100)),off}
end
scr.loan=function(a)local h,t=hero(),Hero.town()local kind,cost=a.k,a.c
local own=cost*DOWN[kind][a.d]//100
local n,r,years=cost-own,rate(kind,a.d,a.y),YEARS[kind][a.y]local w=weekly(n,r,years)local plain=#DOWN[kind]==1
local b={{'h',T(KIND[kind])},{'r',plain and L(-5380)or L(-942),money(cost)}}
if not plain then
b[#b+1]={'t',L(-5381)}local g={'g'}for d,v in ipairs(DOWN[kind])do g[#g+1]={v..'%',function()a.d=d end,a.d==d}end
b[#b+1]=g
end
b[#b+1]={'t',L(-5382)}local g={'g'}for y,v in ipairs(YEARS[kind])do g[#g+1]={F(L(-5383),v),function()a.y=y end,a.y==y}end
b[#b+1]=g
if not plain then b[#b+1]={'r',L(-5384),money(own)}end
b[#b+1]={'r',L(-5385),money(n)}b[#b+1]={'r',L(-5386),pct(r)..L(-5387)}b[#b+1]={'r',L(-5388),money(w)..L(-817)}
b[#b+1]={'r',L(-5389),money(own+w*years*48)}local no=refuse(kind,h,t,w,cost)b[#b+1]={'t',no and L(-5390)..no or L(-5391)}b[#b+1]={'s',L(-5392)}
b[#b+1]={'b',L(-5393),function()if M.credit(kind,cost,a.fn,a.key,a.d,a.y)then U.back();if a.after then a.after()end;S.note(F(L(-5394),money(w)))end
end,nil,no or h.cash<own and F(L(-5395),money(own))or nil}return b
end
local function hint(q)local h=hero()local e=44-h.edu*8-Hero.q(4)*4
if e>44 then return L(-5396)end
e=max(6,e)local mid=least(q)//100*(100+hash(S.st.seed,q.key,977)%(e+1)-e//2)//100
return F(L(-5397),money(mid*(100-e//2)),money(mid*(100+e//2)))end
local sum=0
scr.owner=function(i)local t,h=Hero.town(),hero()local q=i and owner(t,i)if not q then return{{'h',L(-5398)},{'t',L(-5399)}}end
local d,id=q.d,t.id
local b={{'h',P.name(q)}}
face(b,q,L(-5400)..S.lower(T(q.k.name)),T(TX:get('temper')[q.tm]),fameWord(id))b[#b+1]={'t',T(TX:get('hi')[q.tm])}b[#b+1]={'t',d.a and L(-5401)..money(d.a)or q.ad and L(-5402)..money(Town.price(t,i))
or d.f and L(-5403)or(d.m or 0)>0 and L(-5404)or L(-5405)}if not d.a then
b[#b+1]={'s',L(-5406)..odds(coaxOdds(q))..L(-5407)..odds(pressOdds(q))..'.'}
b[#b+1]={'s',hint(q)}end
if d.a or q.ad then
local act=q.k.cap>0 and q.k.cap<=8 and Town.numOf(t.plots[i])==0 and Town.isOpen(t,i)and'buy_home'or'buy'local cost=Town.price(t,i)b[#b+1]=ab(act,i,L(-5408),money(cost),U.back)
local row=M.creditRow(act=='buy_home'and'h'or'b',cost,function()return A.run(A.by[act],nil,i)and true or false end,q.key,U.back)row[5]=row[5]or A.can(A.by[act],nil,i)and L(-5409)or nil
b[#b+1]=row
end
if not d.a then
b[#b+1]={'b',L(-5410),function()sum=min(h.cash,least(q)*4//5)//100;U.go('bid',i)end}b[#b+1]={'b',L(-5411),function()coax(q)end}end
b[#b+1]={'b',L(-5412),function()
if shut(q)or not spend(30)then return end
Hero.fx({mood=2})local who=P.chance(t,i,30)S.note(L(-5413)..(who and' '..F(L(-469),P.name(who))or''))
end}if not d.a then b[#b+1]={'b',L(-5414),function()press(q)end}end
return b
end
scr.bid=function(i)local t,h=Hero.town(),hero()local q=i and owner(t,i)if not q or q.d.a then return{{'h',L(-5415)},{'b',L(-1058),function()U.back()end}}end
local b={{'h',L(-5416)..S.lower(T(q.k.name))},{'t',L(-5417)},{'s',hint(q)}}
U.pad(b,h.cash//100,function()return sum end,function(v)sum=v end)b[#b+1]={'b',F(L(-5418),money(sum*100)),function()if bid(q,sum*100)then U.back()end end,nil,sum<1 and L(-765)or nil}
return b
end
scr.ads=function()local t=Hero.town()local b={{'h',L(-5419)},{'s',Town.name(t)..L(-5420)}}local free=0
for i=1,#t.plots do
local p=t.plots[i]if p==0 then
free=free+1
if free<=3 then b[#b+1]={'b',L(-5421),function()U.go('spot',i)end,money(Town.land(t))}end
elseif p>>16&3==0 and p>>6&3~=1 and p>>18&15>0 and ad(t,i,p)then
b[#b+1]={'b',T(Town.at(t,i).name)..(p>>6&3==2 and L(-5422)or''),function()U.go('spot',i)end,money(Town.price(t,i))}end
end
if#b==2 then b[#b+1]={'t',L(-5423)}end
return b
end
local function reporter(t)if not Town.has(t,'ads')then return end
local j=mon().j[t.id]or{r=0}local q=person(t.id*1000,3000)q.j,q.honest=j,q.tm==2 or q.tm==3
return q
end
local function article(t,j,good)local k=S.rnd(4)local pair=TX:get(good and'pro'or'con')[k]
fame(t.id,good and 4 or-4)j.last={S.st.day,k,good}S.news({'1Km','1Km'},t.id,F(T(pair),Hero.name()),good and'+4'or'-4')return F(T(pair),Hero.name())end
scr.press_man=function()local t,h=Hero.town(),hero()
local q=reporter(t)if not q then return{{'h',L(-5425)},{'t',L(-5426)}}end
local j,day=q.j,S.st.day
local b={{'h',P.name(q)}}face(b,q,L(-5427),q.honest and L(-5428)or L(-5429),fameWord(t.id))
b[#b+1]={'t',j.r>=25 and L(-5430)or j.r<=-25 and L(-5431)
or L(-5432)}b[#b+1]={'s',(j.hush or 0)>day and L(-5433)or(j.paid or 0)>day and L(-5434)or j.r>=25 and L(-5435)
or j.r<=-25 and L(-5436)or L(-5437)}if j.last and day-j.last[1]<7 then b[#b+1]={'s',L(-5438)..F(T(TX:get(j.last[3]and'pro'or'con')[j.last[2]]),Hero.name())}end
local cost=(25+(Town.pop(t)>=3000 and 60 or 40))*RATE
local function act(label,mins,fn,sub,off)b[#b+1]={'b',label,function()if j.day==day then return S.note(L(-5439))end
if not spend(mins)then return end
j.day=day
mon().j[t.id]=j
S.note(fn())end,sub,off}end
act(L(-5440),60,function()j.r=min(100,j.r+5+S.rnd(5));return L(-5441)end)
act(L(-5442),90,function()j.int=day;return L(-5443)..article(t,j,j.r>-25)end,nil,day-(j.int or-99)<28 and L(-5444)or nil)act(L(-5445),60,function()
if q.honest then j.r=max(-100,j.r-35);return L(-5446)..article(t,j,false)end
pay('hero',{t.id,'folk'},cost,'bribe')j.paid,j.r=day+120,max(j.r,20)return L(-5447)
end,money(cost),h.cash<cost and L(-226)or nil)act(L(-5448),60,function()if hit(clamp(20+(q.tm==4 and 30 or 0)+Hero.q(1)*6,5,85))then j.hush,j.r=day+180,min(j.r,-20);return L(-5449)end
j.r=max(-100,j.r-40)return L(-5450)..article(t,j,false)end)return b
end
S.on('week',function()local st=S.st
local h,m=st.hero,st.mon
if not m or not h or h.dead then return end
local day,t=st.day,Hero.town()if m.ln[1]then loans(h,m)end
if m.a then
market(m)if next(m.own)and fee()and Scene.waiting()==0 and hash(st.seed,day,5,71)%30==0 then
local i=2+hash(st.seed,day,6,71)%(#m.a-1)if m.a[i].k==2 and not m.a[i].dead then Scene.push('sx_tip',{i=i})end
end
end
if next(m.ipo)then holders(h,m)end
for key,d in pairs(m.o)do
local age=day-(d.u or 0)if d.paid then if not d.f and age>=336 then m.o[key]=nil end
elseif age>56 then m.o[key]=nil end
end
local j=m.j[t.id]if j and j.r~=0 and(j.hush or 0)<day and Town.has(t,'ads')and S.rnd(6)==1 then
if(j.paid or 0)>day or j.r>=25 then article(t,j,true)elseif j.r<=-25 then article(t,j,false)end
end
end)local function add(pair,name,shown)U.dealsMore[#U.dealsMore+1]={pair,name,shown}end
add({'1Hy','1Hy'},'bank')add({'1Ih','1Ih'},'stock')
add({'1Kh','1Kh'},'ads')add({'1LB','1LB'},'press_man',function()return Town.has(Hero.town(),'ads')end)U.spotMore[#U.spotMore+1]=function(b,t,i)local q=owner(t,i)if q then b[#b+1]={'b',L(-5452)..P.name(q),function()U.go('owner',i)end,(q.d.a or q.ad)and L(-5453)or nil}end
local k=Town.at(t,i)local s=k and Town.isOpen(t,i)and k.tags or''if s:find('bank',1,true)then
b[#b+1]={'b',L(-5454),U.link('bank')}b[#b+1]={'b',L(-5455),U.link('stock')}
elseif s:find('ads',1,true)then b[#b+1]={'b',L(-5456),U.link('press_man')}end
end
end
do
local S=Sim
local L,K,W,Town,Hero,U,P,Scene,A=S.L,S.K,S.W,S.Town,S.Hero,S.U,S.People,S.Scene,S.A
local scr,clamp,T,F,money,hash,pay=U.screens,S.clamp,S.T,S.F,S.money,S.hash,S.pay
local min,max=math.min,math.max
local B={}S.Biz=B
local D=S.data(13689,63,63,nil)local function st()local s=S.st.biz
if not s then s={f={},sk={},nx=0,id=1};S.st.biz=s end
return s
end
local function hero()return S.st.hero end
local function today()return S.st.day end
local function townOf(key)return S.st.towns[key//1000],key%1000 end
local function mine(t,i)
local p=t and t.plots[i]local k=p and p>>16&3==2 and K.list[p&63]if k and k.cap==0 then return k end
end
local function at(key)local t,i=townOf(key)local k=mine(t,i)return t,i,k,k and st().f[key]end
local function is(k,list)return list:find(' '..k.id..' ',1,true)end
local MAKE,OF=' workshop factory plant ',{}
for n,id in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do OF[id]=37+n end
local RAW={'mine','farm','sawmill','fishery','factory'}local function fame(id,n)S.Self.fame(id,n)end
local function branchFor(t)for b=1,5 do if Town.count(t,RAW[b])>0 then return b end end
return hash(S.st.seed,t.id,85)%5+1
end
local function rec(key)local s=st()local f=s.f[key]if f then return f end
local t,i=townOf(key)local k=mine(t,i)if not k then return end
f={k=t.plots[i]&63,m=0,pm=2,lv=1,g=1,rm='',o=1,r=40,ag=0}if is(k,MAKE)then f.b=B.br or branchFor(t)end
if k.id=='bank'then f.bl,f.tr,f.dp=2,50,0 end
if k.id=='paper'then f.tn,f.r,f.cc=1,50,Town.pop(t)//8+50 end
s.f[key]=f
return f
end
local function person(key,salt)local r=hash(S.st.seed,key,salt,85)return{f=r%5<2,n=r//5%12+1,s=r//60%16+1,age=30+r//960%41}end
local function odds(n)return n>=70 and L(-5131)or n>=50 and L(-5132)or n>=30 and L(-306)or n>=15 and L(-307)or L(-5133)end
local function late(mins)
if S.st.min+mins>S.DAY then S.note(L(-466));return true end
end
local function short(n)if hero().cash<n then S.note(L(-5996)..money(n)..'.');return true end
end
local function give(acc,n)
local have=S.st.towns[acc[1]][acc[2]]n=min(n,max(0,have))if n>0 then pay(acc,'hero',n,'biz')end
return n
end
local function paid(n,acc,must)if must and short(n)then return end
n=min(n,max(0,hero().cash))if n>0 then pay('hero',acc,n,'biz')end
return n
end
local function keys()
local out={}for key in pairs(st().f)do out[#out+1]=key end
table.sort(out)return out
end
local function title(key)local t,i=townOf(key)local f=st().f[key]return T(Town.at(t,i).name)..(f and f.b and' · '..T(D:get(49)[f.b][1])or'')end
local function find(l,id)for n,x in ipairs(l)do if x.id==id then return x,n end end end
local function firstWith(field)for _,key in ipairs(keys())do if st().f[key][field]then return st().f[key],key end end end
local function hereOnly(t)if hero().town~=t.id then S.note(L(-933))else return true end end
local function cb(fn,a,b)return function()fn(a,b)end end
local function sure(head,text,yes,fn,a,b)return function()U.ask(head,text,yes,cb(fn,a,b))end end
local function month()return S.year()*12+S.month()end
local function taste(t,k,o)return(hash(t.id*13+k*7,month(),861)%4+o*(t.id%2==0 and 1 or 3))%4 end
local function most(f)return(f.m==3 and 5 or f.m+1)+select(2,f.rm:gsub('o',''))end
local ROOM={s=4,p=5,l=8,d=5,w=5}local function vaultPct(f)return f.bl==1 and 50 or f.bl==2 and 26 or 12 end
function B.pct(t,i,f,k)local h,v,r=hero(),100,f.rv
local function x(n)v=v*n//100 end
if f.m==0 and(h.town~=t.id or h.jail or h.army)then v=40 end
x(f.m==2 and 108 or f.m==3 and 122 or 100)
if(f.inspected or 0)>S.st.day then x(108)end
x(100+(f.lv-1)*35)if k.cat=='prod'and f.lv>most(f)then x(62)end
local add=(f.g-1)*15
for c in f.rm:gmatch('.')do add=add+(ROOM[c]or c:find('%u')and 6 or 0)end
x(100+add)x(f.pm==1 and 92 or f.pm==3 and 110 or 100)x(60+Town.condOf(t.plots[i])*4)
if r then if r.m=='gone'then x(106)else x(60+r.sh*4//5);x(r.m=='war'and 88 or r.m=='pact'and 110 or 100)end end
if OF[k.id]then
local fit=taste(t,f.k,f.o)x((fit==0 and 60 or fit==1 and 90 or fit==2 and 115 or 140)-min(5,f.sm or 0)*7)end
if OF[k.id]or f.tn then x(70+f.r*3//5)end
if f.bl then x(f.bl==1 and 80 or f.bl==3 and 125 or 100);x(70+f.tr*3//5)end
if f.tn then x(f.tn==2 and 110 or f.tn==1 and 97 or 100)end
if f.b then
x(Town.count(t,RAW[f.b])>0 and 106 or 94)end
if f.bo then x(120)end
if f.dl then x(130)end
if f.id then v=0 end
local luck=hash(S.st.seed,today()//7,t.id*1000+i,77)%100
x(luck<15 and 75 or luck>=85 and 120 or 100)return clamp(v,0,300)end
local yield0=Town.yield
function Town.yield(t,i)local y=yield0(t,i)local s=S.st.biz
local f=y>0 and s and s.f[t.id*1000+i]local k=f and mine(t,i)return k and y*B.pct(t,i,f,k)//100 or y
end
local function base(t,i)return max(100,yield0(t,i)*4)end
local function mpay(t,i,tier)return max(5,yield0(t,i)*tier//20)end
local function who(a)return a.fr or a.p and person(a.b or 0,a.p)end
local function fill(s,a,sum)local q=who(a)s=S.Story.sums(s:gsub('{([^{}|]*)|([^{}|]*)}',q and q.f and'%2'or'%1'))return(s:gsub('{(%a)}',function(c)
if c=='n'then return q and P.name(q)or''end
if c=='m'then return money(a.v or 0)end
if c=='b'then return a.b and title(a.b)or''end
if c=='w'then return a.x and T(D:get(59)[a.x][1])or''end
if c=='h'then return a.h and T(D:get(61)[a.h])or''end
return money(c=='s'and sum or c=='c'and a.c or 0)
end))end
local function ctx(a)local c={}if a.b then
local t,i,k,f=at(a.b)c.t,c.i,c.f=t,i,f
c.r=f and f.rv
if a.rb then c.r=st().f[a.rb]and st().f[a.rb].rv end
end
if a.i then c.q=find(st().sk,a.i);c.t=c.q and S.st.towns[c.q.town]end
c.t=c.t or Hero.town()return c
end
local function baseOf(of,a,c)
return of=='a'and(a.v or 0)or of=='c'and c.i and Town.price(c.t,c.i)or c.i and base(c.t,c.i)or 100
end
local function chance(x,c)local q,r=Hero.q(x[1]),c.r
local n=(x[3]or 0)>0 and c.f and x[2]+c.f.r*x[3]//100+q*4 or x[2]+30+q*8
if x[4]and r then n=n-5+(r.k or 0)*8+(r.t==3 and 18 or r.t==4 and-20 or 0)end
return clamp(n,8,92)end
local function cond(on,c)local r,f,n=c.r,c.f,S.rnd(100)if type(on)=='number'then return c.i and Town.condOf(c.t.plots[c.i])>=on end
if on=='sh'then return n<=clamp((r and r.sh or 50)+Hero.q(4)*3+5,10,90)end
if on=='t1'then return r and r.t==1 or n<=chance({5,10},c)end
if on=='back'then return not r or r.t~=2 or S.rnd(3)==1 end
if on=='paper'then return firstWith('tn')~=nil end
return n<=clamp(33+(f and f.r or 50)//2+Hero.q(4)*3,10,90)end
local LAW={[5]='bribe',[34]='extortion',[32]='bribe'}local push
local function payout(c,n,out)
local f,t=c.f,c.t
local lack=n-f.dp*vaultPct(f)//100
if lack>0 and not paid(lack,{t.id,'folk'},true)then
paid(hero().cash,{t.id,'folk'})fame(t.id,-35)t.plots[c.i]=t.plots[c.i]&~(3<<16)Town.touch(t)st().f[t.id*1000+c.i]=nil
out[#out+1]=T(D:get(63)[2])return
end
f.dp,f.tr=max(0,f.dp-n),min(95,f.tr+14)out[#out+1]=fill(T(D:get(63)[1]),{},n)end
local function friend(fr)for _,p in ipairs(hero().pp)do if fr and p.n==fr.n and p.s==fr.s and p.f==fr.f then return p end end
end
local function apply(x,a,c,out,deep)local h,f,r,q,day=hero(),c.f,c.r,c.q,today()
local acc,s={c.t.id,'biz'},st()local n=x.pay or x.get
if n then
n=n*baseOf(x.of,a,c)//100
if x.pay then n=paid(n,acc,not deep);if not n then return end else n=give(acc,n)end
c.sum=n
end
n=x.capa and x.capa*(a.v or 0)//100 or x.capd and c.i and x.capd*Town.price(c.t,c.i)//100
if n then
local g={c.t.id,x.capa and'gov'or'folk'}if n<0 then n=paid(-n,g,not deep);if not n then return end else n=give(x.capa and g or acc,n)end
c.sum=n
end
if x.cash then if x.cash>0 then give(acc,x.cash*40)elseif not paid(-x.cash*40,acc,not deep)then return end end
if x.buy or x.addm then
n=(a.v or 0)*(x.buy or 100)//100
if x.buy and#s.sk>=4 then S.note(L(-5997));return end
if not paid(n,acc,true)then return end
if x.buy then
s.sk[#s.sk+1]={id=s.id,fr=a.fr,x=a.x,p=n,v=n,pc=x.buy==100 and 50 or 25,q=clamp((a.q or 50)+(x.qa or 0),5,95),t=day+168,dv=0,d=day,town=c.t.id}
s.id=s.id+1
elseif q then q.p,q.v,q.q=q.p+n,q.v+n*19//20,min(80,q.q+5)end
end
if x.sellq and q then c.sum=give(acc,(a.v or 0)*x.sellq//100);table.remove(s.sk,select(2,find(s.sk,q.id)));q=nil end
if q then
q.v=q.v*(x.qv or 100)//100
q.q=clamp(q.q+(x.qq or 0),5,95)q.pc=x.pct or q.pc
end
if x.read then s.ask={fr=a.fr,v=a.v,x=a.x,q=a.q,h=S.rnd(100)<=chance({4,25},c)and((a.q or 50)>=62 and 1 or(a.q or 50)>=38 and 2 or 3)or 4,d=day+1}end
local p=friend(a.fr)if p and(x.rel or x.buy)then p.rel=clamp(p.rel+(x.rel or 10),0,100)end
if r then
r.sh=clamp(r.sh+(x.sh or 0),5,95)
r.s=clamp(x.stto or r.s+(x.st or 0),5,95)r.k=(r.k or 0)+(x.k or 0)if x.mode then r.m,r.u,r.mine=x.mode,day+x.w*7,x.mine end
if x.bonus then r.b,r.bw=x.bonus[1],x.bonus[2]end
if x.owe then r.owe,r.due=(c.sum or 0)*6//5,day+180 end
if x.back then c.sum=give(acc,r.owe or 0)end
if x.back~=nil then r.owe,r.due=nil,nil end
if x.gone then r.m,r.u,r.sh,r.owe='gone',day+x.gone*7,80,nil end
end
if f then
if x.mgr then f.m,f.mp=max(f.m,x.mgr),r and r.p end
f.dl,f.bo,f.id=x.deal or f.dl,x.boost or f.bo,x.idle or f.id
f.r=clamp(f.r+(x.nm or 0),3,100)if f.tr then f.tr=clamp(f.tr+(x.tr or 0),2,95)end
if f.dp then f.dp=f.dp*(100+(x.depd or 0))//100 end
f.tn=x.tone or f.tn
end
if x.cond and c.i then p=c.t.plots[c.i];c.t.plots[c.i]=Town.setCond(p,clamp(Town.condOf(p)+x.cond,1,10));Town.touch(c.t)end
if x.btr then local b=firstWith('bl');if b then b.tr=clamp(b.tr+x.btr,2,95)end end
S.Self.apply({fame=x.fame,mood=x.mood,energy=x.energy,food=x.food,skill=x.skill},{town=c.t})if x.law and S.Law then S.Law.open(c.t.id,LAW[a.k]or'illegal',max(400,baseOf(nil,a,c)*x.law//100),nil,3)end
if x.sell and c.i then
c.sum=give(acc,a.v or 0)c.t.plots[c.i]=c.t.plots[c.i]&~(3<<16);Town.touch(c.t)
s.f[a.b]=nil
end
if x.yes then out[#out+1]=fill(T(D:get(60)[S.rnd(2)]),a)end
if x.s then out[#out+1]=fill(T(x.s),a,c.sum)end
if x.run and f then payout(c,(a.v or 0)*x.run//100,out)end
if x.suit then push(33,{b=a.b,p=S.rnd(900),v=baseOf(nil,a,c)*3},true)end
local ok
if x.try then ok=S.rnd(100)<=chance(x.try,c)elseif x.pc then ok=S.rnd(100)<=x.pc elseif x.on then ok=cond(x.on,c)end
local y=ok~=nil and(ok and x.ok or x.bad)return not y or apply(y,a,c,out,true)end
B.apply=apply
local function choose(a,n)local c=ctx(a)if a.b and not c.f or a.i and not c.q or a.k<=10 and not c.r then
return L(-5998)end
local out={}return apply(D:get(a.k).o[n][2],a,c,out)and table.concat(out,' ')end
local function lawful(x)return type(x)~='table'or not x.law and lawful(x.ok)and lawful(x.bad)end
local function label(a,n)local o=D:get(a.k).o[n]if o[2].pay then a.c=o[2].pay*baseOf(o[2].of,a,ctx(a))//100 end
local s=fill(T(o[1]),a)if not lawful(o[2])and not s:find(L(-5999),1,true)then s=s..L(-6000)end
return s
end
local OPT={}
for n=1,4 do OPT[n]={function(a)return label(a,n)end,function(a)return choose(a,n)end}end
Scene.def('bz',{t=function(a)return T(D:get(a.k).t)end,x=function(a)return fill(T(D:get(a.k).x),a)end,who=who,o=setmetatable({},{__index=function(_,n)local e=S.st.scenes and S.st.scenes[1]
return e and e.id=='bz'and D:get(e.a.k).o[n]and OPT[n]or nil
end})})push=function(k,a,urgent)local s=st()if not urgent and(today()<s.nx or Scene.waiting()>0)then return end
a.k=k
if Scene.push('bz',a)then s.nx=today()+21;return true end
end
local function word(r)return r.s>=75 and L(-6001)or r.s>=50 and L(-6002)or r.s>=28 and L(-6003)or L(-6004)end
local function pull(f,r,t,i)local a=44+(54-r.s)*3//5+(Town.condOf(t.plots[i])-8)*3+(f.m==0 and 4 or f.m==1 and 0 or f.m==2 and 5 or 10)+(f.pm==1 and 14 or f.pm==3 and-14 or 0)+(r.bw and r.b or 0)+select(2,f.rm:gsub('[dw]',''))*5
if r.m=='war'then a=a+(r.mine and 20 or-14)end
return clamp(a,5,95)end
local function ready(r)local l={}if r.owe and today()>=r.due then return 10 end
if r.s<=12 then return 9 end
if r.m~='war'then l[1]=2;if r.t==4 then l[2]=2 end end
l[#l+1]=3;l[#l+1]=5
if(r.k or 0)<2 and r.t~=1 then l[#l+1]=6 end
if not r.m and r.t~=4 then l[#l+1]=4 end
if r.s>=60 and r.sh<45 then l[#l+1]=7 end
if S.rnd(4)==1 then l[#l+1]=8 end
for n=#l,1,-1 do if l[n]==r.last then table.remove(l,n)end end
return l[S.rnd(#l)]end
local function say(n,key,r)local s,q=D:get(62)[n],person(key,r.p)local function one(v)return(v:gsub('{([^{}|]*)|([^{}|]*)}',q.f and'%2'or'%1'):gsub('{b}','{1}'):gsub('{n}','{2} {3}'))end
S.news({one(s[1]),one(s[2])},0,Town.pair((townOf(key))),P.pairs(q))end
local function rivalWeek(key,f,t,i)local r,day=f.rv,today()if not r or r.m=='gone'and day>=r.u then
if f.ag<8 then return end
local gen=r and(r.old or 0)+1 or 0
r={p=500+gen*7+S.rnd(400),t=S.rnd(4),s=clamp(26+S.rnd(30)+gen*8,20,85),sh=50,l=day,d=-99,old=gen}
f.rv=r
return push(1,{b=key,p=r.p},true)end
if r.m=='gone'then return end
if r.bw then r.bw=r.bw>1 and r.bw-1 or nil end
r.sh=clamp(r.sh+clamp((pull(f,r,t,i)-r.sh)*12//100,-4,4)+S.rnd(5)-3,5,95)if f.ag%2==0 then r.s=clamp(r.s+(50-r.sh)//40+(r.m=='war'and-2 or 0)+(r.s<45 and 1 or r.s>78 and-1 or 0),5,95)end
local n
if r.m=='war'and day>=r.u then n=1 end
if r.m=='pact'then
if S.rnd(1000)<=11 then
n,r.sh=2,clamp(r.sh-4,5,95)if S.Law then S.Law.open(t.id,'illegal',base(t,i)*9//10,nil,3)end
elseif r.t==2 and S.rnd(100)<=2 then n,r.sh=3,clamp(r.sh-12,5,95)elseif day>=r.u then n=4 end
end
if n then r.m,r.mine=nil,nil;say(n,key,r)end
if day-(r.l or 0)>(r.s<=12 and 14 or 84)and S.rnd(5)==1 then
local k=ready(r)if k and push(k,{b=key,p=r.p,v=k==7 and Town.price(t,i)*(80+r.s//2)//100 or r.owe})then r.l,r.last=day,k end
end
end
local function bizWeek(key,f,t,i,k)
local h,day,s=hero(),today(),st()f.ag=f.ag+1
f.w=Town.yield(t,i)for _,n in ipairs{'bo','dl','id'}do if f[n]then f[n]=f[n]>1 and f[n]-1 or nil end end
if Town.stageOf(t.plots[i])~=0 then return end
if f.m>0 then
local n=mpay(t,i,f.m)if h.cash>=n then pay('hero',{t.id,'folk'},n,'wages')
else f.m,f.mp=0,nil;S.news({'1Tr','1Tr'},0,Town.pair(t))end
end
if OF[k.id]then
local fit=taste(t,f.k,f.o)f.sm=f.was==f.o and min(5,(f.sm or 0)+1)or 0;f.was=f.o
f.r=clamp(f.r+(fit==0 and-2 or fit-1),5,(h.town==t.id or f.m>0)and 100 or max(45,f.r-2))if h.town==t.id and S.rnd(4)==1 then push(15+S.rnd(7),{b=key})end
end
local cap,pg=Town.price(t,i)if f.bl then
local to=min(cap*(60+f.tr*85//100)//100,max(0,t.folk)*2)f.dp=max(0,f.dp+(to-f.dp)*(to>f.dp and 6 or 14)//100)
if f.ag%4==0 then f.tr=clamp(f.tr+1+(2-f.bl)+(60-f.tr)//16,2,95)end
if f.dp>cap//2 and S.rnd(10000)<=(f.bl==1 and 2 or f.bl==2 and 6 or 7)*(f.tr<35 and 60 or 20)then push(23,{b=key,v=f.dp*(30+S.rnd(30))//100},true)end
pg=23
end
if f.tn then
local to=(Town.pop(t)*2//5+100)*(f.tn==1 and 25+f.r*9//10 or f.tn==2 and 45+f.r*3//4 or 40+f.r//2)//100
f.cc=max(50,f.cc+(to-f.cc)//12)local goal=f.tn==1 and 82 or f.tn==2 and 22 or 34
if f.ag%2==0 then f.r=f.r+(goal>f.r and 1 or goal<f.r and-1 or 0)end
if f.ag%8==0 then fame(t.id,f.r>=60 and 2 or f.r<25 and-1 or 1)end
if S.rnd(1000)<=(f.tn==2 and 14 or f.tn==1 and 4 or 2)then push(33,{b=key,p=S.rnd(900),v=base(t,i)*3})end
pg=33
end
if k.cat=='prod'and S.rnd(10000)<=(f.m==0 and 300 or f.m==1 and 255 or f.m==2 and 150 or 75)*(f.rm:find('n',1,true)and 7 or 10)//10 then push(12+S.rnd(3),{b=key})end
if k.id~='bank'and k.id~='paper'then rivalWeek(key,f,t,i)end
if pg and day-(s.mg or-99)>=70 and S.rnd(5)==1 and push(pg+S.rnd(3),{b=key,p=S.rnd(900),v=cap*12//100})then s.mg=day end
end
local function shareWeek(s,h,day)for n,q in ipairs(s.sk)do
if day>=q.t then
q.t=q.t+168
local w,r=D:get(59)[q.x][1],S.rnd(100)+(q.q-50)*12//100
if S.rnd(1000)<=clamp(28-(q.q-50)*7//10,8,60)then
table.remove(s.sk,n)S.news({'1Ts','1Ts'},0,w,money(q.p))
return push(54,{fr=q.fr,x=q.x,v=q.p},true)end
if r<=38 then q.v=max(1,q.v*93//100);return end
local d=give({q.town,'biz'},q.v*(r<=85 and 4 or 6)//100)q.dv=q.dv+d
if d>0 then S.news({'1Tt','1Tt'},0,w,money(d))end
q.v=min(50000000,q.v*(r<=85 and 103 or r<=97 and 120 or 180)//100)return r>97 and push(55,{fr=q.fr,x=q.x,i=q.id,v=q.v},true)end
end
local a=s.ask
if a and day>=a.d then s.ask=nil;a.k=nil;return push(53,a,true)end
if day<(s.snx or 90)or S.rnd(3)>1 then return end
local q,k,v=s.sk[S.rnd(max(1,#s.sk))]
if q and S.rnd(2)==1 then
if day-q.d<100 then return end
k=55+S.rnd(3)q=push(k,{fr=q.fr,x=q.x,i=q.id,v=k==56 and max(200,q.v*3//10)or q.v*(105+S.rnd(35))//100})elseif#s.sk<4 and h.cash>=2400 then
local l={}for _,p in ipairs(h.pp)do if(p.rel or 0)>=36 and not p.dead and p.n~=s.lastn then l[#l+1]=p end end
local p,w=l[1]and l[S.rnd(#l)],11
if not p then return end
for _=1,40 do
local x=S.rnd(16)local it=D:get(59)[x]if x>1 and S.year()>=it[2]and S.year()<=it[3]then w=x;break end
end
q=push(52,{fr={f=p.f,n=p.n,s=p.s,name=p.name},x=w,v=clamp(h.cash//5,1200,1600000),q=22+S.rnd(52)+p.rel//10})
if q then s.lastn=p.n end
end
if q then s.snx=day+100+S.rnd(90)end
end
local function sync(only)local s=st()for _,t in ipairs(only and{only}or S.st.towns)do
for i,p in ipairs(t.plots)do
local key=t.id*1000+i
if s.f[key]and(s.f[key].k~=p&63 or not mine(t,i))then s.f[key]=nil end
if mine(t,i)then rec(key)end
end
end
end
S.on('week',function()local h,s=S.st.hero,st()if not h or h.dead then return end
sync()for _,key in ipairs(keys())do
local t,i,k,f=at(key)if f and Town.stageOf(t.plots[i])~=1 then bizWeek(key,f,t,i,k)end
end
shareWeek(s,h,today())
end)local function build(t,kind)local k=K.list[kind]local land,cost=Town.land(t),Town.cost(t,k)if short(cost+land)then return end
local i=Town.build(t,kind,false,2)if not i then return S.note(L(-830))end
pay('hero',{t.id,'gov'},land,'land');pay('hero',{t.id,'biz'},cost,'build')rec(t.id*1000+i)S.Legacy.site(t,i,k)S.note(F(L(-6008),
T(D:get(50)[cost<30000 and 1 or cost<150000 and 2 or 3][hash(t.id,i,86)%5+1]),K.weeks(k)))end
B.build=build
function B.start(t,i)rec(t.id*1000+i)end
local function plan(t,kind,at)return function()U.go('project',{t=t.id,at=at,kinds={K.list[kind].id},who='hero',biz=true})end end
local function why(t,k)local n=k.need
return Town.pop(t)<k.pop and L(-6009)or(n=='rail'and not Town.rail(t)or n=='water'and W.around(t,'w')==0 or n=='forest'and W.around(t,'f')==0 or n=='hills'and W.around(t,'h')==0)
and L(-6010)or S.Towns and S.Towns.dry(t,k.id)and L(-6011)or nil
end
local function grow(key,what)
local t,i,k,f=at(key)if not f or not hereOnly(t)then return end
local rm=type(what)=='number'and D:get(48)[what]if not paid(rm and S.px(K.cost(k))*rm[4]//100 or S.px(K.cost(k))*(what=='lv'and 30 or 15)//100*f[what],{t.id,'biz'},true)then return end
if rm then f.rm=f.rm..rm[1]else f[what]=f[what]+1 end
local p=t.plots[i];t.plots[i]=Town.setCond(p,min(10,Town.condOf(p)+1));Town.touch(t)S.note(L(-6012))return true
end
local CH='0123456789!#&/:;<=>@_{|}~,'local LOOK={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local BYCH={}for n=1,#CH do BYCH[CH:sub(n,n)]=n end
function B.of(t,i)local key=t.id*1000+i;return mine(t,i)and st().f[key]and key end
function B.alias(c)local n=BYCH[c];local rm=n and D:get(48)[n];return rm and(LOOK[rm[1]]or's')end
function B.room(c)local n=BYCH[c];local rm=n and D:get(48)[n];return rm and{T(rm[2]),rm[3]and S.cap(T(rm[3]))..'.'or L(-6013)}end
function B.fitting(c,k)local n=BYCH[c];local rm=n and D:get(48)[n];return rm and S.px(K.cost(k))*rm[4]//100 or 0 end
function B.cells(t,i)local key=B.of(t,i)if not key then return''end
local f,out=st().f[key],{}for c in f.rm:gmatch('.')do for n,rm in ipairs(D:get(48))do if rm[1]==c then out[#out+1]=CH:sub(n,n);break end end end
return string.rep(mine(t,i).cat=='prod'and'Y'or'A',(f.lv or 1)-1)..table.concat(out)end
function B.rooms(t,i)local key=B.of(t,i)if not key then return end
local _,_,k,f=at(key)local works,cost,out=k.cat=='prod',S.px(K.cost(k)),{}if f.lv<(works and 3 or 4)then out[1]={works and'Y'or'A',works and L(-6014)or L(-6015),money(cost*3//10*f.lv),function()return grow(key,'lv')end}end
for n,rm in ipairs(D:get(48))do
local have=select(2,f.rm:gsub(rm[1],''))if(rm[5]==3 or rm[5]==(works and 1 or 2))and Town.pop(t)>=(rm[7]or 0)and S.year()>=(rm[8]or 0)and have<rm[6]and#f.rm<2+k.jobs//10 then
out[#out+1]={CH:sub(n,n),T(rm[2]),money(cost*rm[4]//100),function()return grow(key,n)end}
end
end
return out
end
local function shut(key,on)local t,i,k=at(key)if not k or not hereOnly(t)then return end
local p=t.plots[i]if not on and(Town.condOf(p)<2 and not S.note(L(-6016))or not paid(S.px(K.cost(k))//20,{t.id,'biz'},true))then return end
t.plots[i]=p&~(255<<8|3<<6)|(on and 2<<6 or 0)Town.touch(t)S.note(on and L(-6017)or L(-6018))end
local function stand(key)local t,_,k,f=at(key)local h=hero()if not f or not hereOnly(t)or late(120)then return end
if f.sd==today()or h.energy<20 then return S.note(L(-6019))end
S.st.min=S.st.min+120
f.sd=today();h.energy=h.energy-12;f.r=min(100,f.r+3)local b=1
for o=2,4 do if taste(t,f.k,o)>taste(t,f.k,b)then b=o end end
f.hm,f.ho=month(),b
S.note(L(-6020)..S.lower(T(D:get(OF[k.id])[b]))..'.')end
local function deed(key,n,camp)local t,i,_,f=at(key)local rk=key
if camp then rk=select(2,firstWith('rv'))end
local r=rk and st().f[rk].rv
if not f or late(camp and 120 or 90)or not camp and(not r or not hereOnly(t))then return end
local x,out=D:get(camp and 37 or 11)[n],{}if not apply(x[2],{b=key,rb=rk,p=r and r.p},{t=t,i=i,f=f,r=r},out)then return end
S.st.min=S.st.min+(camp and 120 or 90)if camp then f.cd=today()else r.d=today()end
S.note(T(x[1])..'. '..table.concat(out,' '))end
local function bid(key,n)local t,i,_,f=at(key)local r=f and f.rv
if not r or not hereOnly(t)or short(n)or late(60)then return end
S.st.min=S.st.min+60
r.d=today()local q,a,said=n*100//max(1,base(t,i)*(25+r.s)//10*(r.t==2 and 125 or r.t==3 and 95 or r.t==4 and 120 or 100)//100*max(70,100-6*(r.k or 0))//100),{b=key,p=r.p},D:get(12)if q>=100 then
pay('hero',{t.id,'biz'},n,'biz')r.m,r.u,r.sh,r.owe='gone',today()+(130+S.rnd(80))*7,80,nil
fame(t.id,4)return S.note(fill(T(said[2]),a))end
if q<40 then r.k=(r.k or 0)-1 end
S.note(fill(T(r.t==4 and said[1]or q>=75 and said[3]or q>=40 and said[4]or said[5]),a))end
local function sellOff(list,id)local x,n=find(list,id)if not x then return end
S.note(L(-6021)..money(give({x.town,'biz'},x.v*85//100))..'.')
table.remove(list,n)end
local function sellBiz(key)local t,i=townOf(key)local ok,no=A.run(A.by.sell,nil,i)if not ok then return S.note(no)end
st().f[key]=nil
U.back()end
local function grid(b,list,f,key,add)local g={'g'}for n,p in ipairs(list)do local v=n+(add or 0);g[n+1]={T(p),function()f[key]=v end,f[key]==v}end
b[#b+1]=g
end
local function gone()return{{'h',L(-6022)},{'t',L(-6023)}}end
local function bigRow(b,field,name,text,id)local f,key=firstWith(field)if key then return b,key,f end
local t=Hero.town()
local k=K.list[K.by[id]]local cost=Town.cost(t,k)+Town.land(t)b[#b+1]={'s',text}b[#b+1]={'b',name,plan(t,K.by[id]),money(cost),why(t,k)}end
scr.biz=function()local s=st()sync(Hero.town())local b,w={{'h',L(-6022)}},0
local ks=keys()
if not ks[1]then b[2]={'t',L(-6024)}end
if ks[1]then
local sum=0
for _,key in ipairs(ks)do local t,i=townOf(key);sum=sum+Town.yield(t,i)end
b[#b+1]={'b',L(-6025)..#ks,cb(U.go,'estates'),money(sum)..L(-1555)}end
for _,q in ipairs(s.sk)do w=w+q.v end
b[#b+1]={'b',L(-6026),cb(U.go,'biz_open')}
b[#b+1]={'b',L(-6027),cb(U.go,'biz_stake'),w>0 and money(w)or nil}b[#b+1]={'b',L(-6028),cb(U.go,'biz_big')}return b
end
scr.biz_one=function(key)
local t,i,k,f=at(key)if not f then return gone()end
local p,names=t.plots[i],D:get(51)local stage,of=Town.stageOf(p),OF[k.id]and D:get(OF[k.id])local made,cost=of and T(of[f.o])or'',S.px(K.cost(k))if f.b then made=T(D:get(49)[f.b][3][min(3,f.lv)])end
local b={{'h',title(key)},{'s',Town.name(t)..(made~=''and' · '..made or'')}}
if stage==1 then b[3]={'t',L(-6029)};return b end
b[#b+1]={'r',L(-940),money(Town.yield(t,i))..L(-1555)}
b[#b+1]={'r',L(-6030),money(f.w or 0)}b[#b+1]={'r',L(-6031),Town.condOf(p)..'/10'}if stage==2 then
b[#b+1]={'b',L(-6032),cb(shut,key,false),money(cost//20)}else
b[#b+1]={'s',f.m>0 and P.name(f.mp and person(key,f.mp)or person(key,300+f.m))..', '..money(mpay(t,i,f.m))..L(-6033)..T(names[7][f.m])..'.'
or L(-6034)}grid(b,{{'1UJ','1UJ'},names[1][1],names[1][2],names[1][3]},f,'m',-1)
if not(f.bl or f.tn)then b[#b+1]={'s',L(-6036)};grid(b,names[2],f,'pm')end
if of then
b[#b+1]={'bar',L(-6037),f.r}b[#b+1]={'s',L(-6038)}
for o=1,4 do b[#b+1]={'b',(f.o==o and'[x]  'or'[  ]  ')..T(of[o])..(f.hm==month()and f.ho==o and L(-6039)or''),function()f.o=o end}end
b[#b+1]={'b',L(-6040),cb(stand,key)}end
if f.lv<(k.cat=='prod'and 3 or 4)then
local x=f.b and L(-6041)..T(D:get(49)[f.b][3][f.lv+1])or L(-6042)b[#b+1]={'b',x,function()local t0,i0=townOf(key);U.go('house',{t=t0.id,i=i0})end,money(cost*3//10*f.lv)}b[#b+1]={'s',L(-6043)}
end
b[#b+1]={'b',L(-6044),cb(U.go,'biz_gear',key)}local r=f.rv
if k.id~='bank'and k.id~='paper'then b[#b+1]={'b',r and r.m~='gone'and L(-6045)..r.sh..'%'or L(-6046),cb(U.go,'biz_rival',key)}end
if f.bl then
b[#b+1]={'bar',L(-6047),f.tr}b[#b+1]={'r',L(-6048),money(f.dp)}b[#b+1]={'r',L(-6049),money(f.dp*vaultPct(f)//100)}b[#b+1]={'s',L(-6050)}
grid(b,names[3],f,'bl')end
if f.tn then
b[#b+1]={'r',L(-6051),tostring(f.cc)}b[#b+1]={'bar',L(-6052),f.r}grid(b,names[4],f,'tn')local left=14-(today()-(f.cd or-99))if left>0 then b[#b+1]={'s',L(-6053)..left}
else
for n,x in ipairs(D:get(37))do
local need=x[2].need
b[#b+1]={'b',T(x[1])..'\n'..L(-6054)..odds(chance(x[2].try,{f=f})),function()deed(key,n,true)end,nil,need=='rival'and not firstWith('rv')and L(-6055)or need=='bank'and not firstWith('bl')and L(-6056)or nil}
end
end
end
b[#b+1]={'b',L(-6057),cb(shut,key,true)}end
local sale=Town.price(t,i)*4//5
b[#b+1]={'b',L(-6058),sure(L(-6059),title(key)..'. '..L(-6060)..money(sale)..L(-6061),L(-822),sellBiz,key),
money(sale),hero().town~=t.id and L(-6062)or nil}return b
end
scr.biz_rival=function(key)local t,i,_,f=at(key)local r=f and f.rv
local b={{'h',L(-6063)}}if not r or r.m=='gone'then
b[2]={'t',r and L(-6064)or L(-6065)}
return b
end
local q,c,bs=person(key,r.p),{t=t,i=i,f=f,r=r},base(t,i)local l1,l2=T(D:get(51)[6][r.t])..', '..word(r),r.m=='war'and L(-6066)or r.m=='pact'and L(-6067)or L(-6068)
b[2]={'img',100,function(g,x,y)S.Face.who(g,x,y,0.85,q);U.bold(x+104,y+4,P.name(q),20);U.text(x+104,y+34,l1,17);U.text(x+104,y+60,l2,17)end}b[3]={'bar',L(-6069),r.sh,r.sh..'%'}b[4]={'s',L(-6070)}
local left=14-(today()-r.d)if left>0 then b[5]={'s',L(-6071)..left};return b end
for n,x in ipairs(D:get(11))do
local s=x[2]b[#b+1]={'b',T(x[1])..'\n'..(s.pay and money(s.pay*bs//100)or L(-6072))..' · '..(s.try and odds(chance(s.try,c))or L(-6073))..L(-6074),cb(deed,key,n),nil,
(n==2 and r.m=='war'or n==5 and r.m)and L(-6075)or nil}end
b[#b+1]={'s',L(-6076)}local g={'g'}for n=1,4 do g[n+1]={money(bs*(n*15+5)//10),cb(bid,key,bs*(n*15+5)//10)}end
b[#b+1]=g
return b
end
scr.biz_gear=function(key)local t,_,k,f=at(key)if not f then return gone()end
local works,cost=k.cat=='prod',S.px(K.cost(k))local gear,cap=D:get(49)[works and(f.b or 1)or 6][5],2+k.jobs//10
local b={{'h',L(-6044)},{'r',L(-6077),T(gear[f.g])}}
if gear[f.g+1]then b[3]={'b',L(-4051)..T(gear[f.g+1]),cb(grow,key,'g'),money(cost*15//100*f.g)}end
b[#b+1]={'s',L(-6078)..#f.rm..L(-1324)..cap..(works and f.lv>most(f)and L(-6079)or'')}
for n,rm in ipairs(D:get(48))do
local have=select(2,f.rm:gsub(rm[1],''))if have>0 then b[#b+1]={'s',T(rm[2])..(rm[3]and': '..T(rm[3])or'')..(have>1 and' x'..have or'')}end
end
local _,i=townOf(key)b[#b+1]={'b',L(-6080),function()U.go('house',{t=t.id,i=i})end}
return b
end
local function cycle()B.br=B.br%5+1 end
scr.biz_open=function(a)local t=Hero.town()B.br=B.br or branchFor(t)local br=D:get(49)[B.br]local b={{'h',L(-6081)},{'t',L(-6082)},
{'b',L(-6083)..T(br[1]),cycle},{'s',L(-6084)..T(br[2])..'. '..(Town.count(t,RAW[B.br])>0 and L(-6085)or L(-6086))..L(-6087)}}
for kind,k in ipairs(K.list)do
if k.cap==0 and not k.pub and(k.cat~='civic'or k.id=='paper')and k.id~='church'and k.id~='offices'and(k.from or 0)<=S.year()then
local cost=Town.cost(t,k)+Town.land(t)b[#b+1]={'b',T(k.name),plan(t,kind,a and a.at),money(a and a.at and Town.cost(t,k)or cost),why(t,k)}
end
end
return b
end
scr.biz_big=function()local s=st()sync(Hero.town())local b={{'h',L(-6088)},{'t',L(-6089)}}
local _,key,f=bigRow(b,'bl',L(-6090),L(-6091),'bank')
if key then b[#b+1]={'b',L(-5244)..' · '..Town.name((townOf(key))),cb(U.go,'biz_one',key),money(f.dp)}end
_,key,f=bigRow(b,'tn',L(-6092),L(-6093),'paper')
if key then b[#b+1]={'b',L(-6094)..' · '..Town.name((townOf(key))),cb(U.go,'biz_one',key),L(-6095)..f.cc}end
return b
end
scr.biz_stake=function()local s=st()local b={{'h',L(-6027)}}
if not s.sk[1]then b[2]={'t',L(-6096)}end
for _,q in ipairs(s.sk)do
b[#b+1]={'t',T(D:get(59)[q.x][1])..' · '..q.pc..'%'}b[#b+1]={'s',(q.fr and P.name(q.fr)..' · 'or'')..L(-6097)..money(q.p)..L(-6098)..money(q.v)..L(-6099)..money(q.dv)}b[#b+1]={'b',L(-6100),sure(L(-6101),L(-6102),L(-822),sellOff,s.sk,q.id),money(q.v*85//100)}
end
return b
end
U.dealsMore[#U.dealsMore+1]={{'1U6','1U6'},'biz'}U.spotMore[#U.spotMore+1]=function(b,t,i)if mine(t,i)and Town.stageOf(t.plots[i])~=1 and rec(t.id*1000+i)then
b[#b+1]={'b',L(-6103),cb(U.go,'biz_one',t.id*1000+i)}
end
end
end
do
local S=Sim
local L,U,Town,Hero,W,K,Scene,P=S.L,S.U,S.Town,S.Hero,S.W,S.K,S.Scene,S.People
local scr,clamp,min,max=U.screens,S.clamp,math.min,math.max
local RATE=S.Story and S.Story.RATE or 40
local C={}S.Civic=C
local POWER={townhall=true,court=true,police=true}
Hero.CAUSE.doom={'1VO','1VO'}local SC=S.data(13752,0,31,{debate=1,m1=2,m2=3,m3=4,m4=5,m5=6,m6=7,m7=8,m8=9,m9=10,m10=11,m11=12,m12=13,m13=14,m14=15,m15=16,g1=17,g2=18,g3=19,g4=20,g5=21,g6=22,omen=23,come=24,doom=25,gwo=26,gw1=27,gw2=28,gw3=29,green=30,hunt=31})local KIND=S.data(13783,7,7,nil)local WORK=S.data(13790,0,17,{rail=1,road=2,dam=3,light=4,mast=5,air=6,stat=7,park=8,star=9,bridge=10,canal=11,cathedral=12,opera=13,zoo=14,metro=15,tv=16,crane=17})local LIST=S.data(13807,0,14,{rich=1,poor=2,fair=3,kinds=4,mon=5,econ=6,shift=7,steal=8,way=9,bribe=10,stance=11,alive=12,new=13,why=14})local function hero()return S.st.hero end
local function civ()local st=S.st
local c=st.civ
if not c then c={t={},hits={},gw={},trail={},next=st.day+90,st=2,dirt=0,honor=0};st.civ=c end
return c
end
C.civ=civ
local function rec(id)local c=civ();local r=c.t[id];if not r then r={};c.t[id]=r end;return r end
local function note(pair,town,...)if S.Press then S.Press.note('town',pair,town,...)else S.news(pair,town,...)end end
local function fame(id,n)if n and n~=0 then return S.Self.fame(id,n)end
local h=hero()return h.fame and h.fame[id]or 0
end
local function cls(t)local p=Town.pop(t);return p<150 and 1 or p<600 and 2 or p<2000 and 3 or p<6000 and 4 or 5 end
local function rev(t)return clamp((t.emp or 0)*35,2000,2000000)end
local function big(t,n)local v,s=(n<0 and-n or n)*rev(t)//100,1
while v//s>=100 do s=s*10 end
return(v+s//2)//s*s*(n<0 and-1 or 1)end
local function gain(t,n,why)S.pay(t.biz>=n and{t.id,'biz'}or'world','hero',n,why or'gift')end
local function lose(t,n,why,who)n=min(n,max(0,hero().cash));S.pay('hero',{t.id,who or'folk'},n,why or'gift');return n end
local function odds(p)return p>=80 and L(-5131)or p>=60 and L(-5132)or p>=40 and L(-306)or p>=20 and L(-6464)or L(-6465)end
local function game(id,args,done)
if S.Games and S.Games[id]then return S.Games[id](args,done)end
done(clamp(35+Hero.q(args and args.q or 5)*10+S.rnd(30),0,100))end
local function crime(kind,id,sum,pair)if S.Law and S.Law.crime then return S.Law.crime(kind,id,sum)end
local n=lose(S.st.towns[id],sum,'fine','gov')
Hero.fx({mood=-20})S.news({'1Jr','1Jr'},0,pair,S.money(n))end
local function spendNo(mins,en,cash)local h=hero()if S.st.min+mins>S.DAY then return L(-466)end
if en and h.energy<en then return L(-467)end
if cash and h.cash<cash then return S.F(L(-256),S.money(cash))end
end
local function spend(mins,en)S.st.min=S.st.min+mins;if en then hero().energy=hero().energy-en end end
function C.mayor(t)local st=S.st
local h=st.hero
if h and h.mayor==t.id then return Hero.name(h)end
local r=st.civ and st.civ.t[t.id]r=S.hash(st.seed,t.id+(r and r.e or 0)*977,77)local p={f=false,n=r%12+1,s=r//12%16+1,age=52}return P.name(p),p
end
local function unseat(t)local r=rec(t.id);r.e=(r.e or 0)+1;r.kv,r.no=nil,nil end
local function law(t)return S.hash(S.st.seed,W.natOf(t),971)%10+1 end
local PROJECTS={well={{'0He','0He'},clean=3,care=1},water={{'1b2','1b2'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1b3','1b3'},safe=4,econ=6},gift={{'1b4','1b4'},care=3,build='clinic'},coop={{'1b5','1b5'},econ=8,care=1,build='workshop'},}function C.projectName(id)return S.T(PROJECTS[id][1])end
function C.project(t,id,cost)
local spec=PROJECTS[id]if not spec or t.projects and t.projects[id]then return L(-6470)end
local before=C.scales(t)if spec.build and not(id=='gift'and Town.has(t,'heal1'))then
local at
for i,p in ipairs(t.plots)do
if p==0 or Town.ownerOf(p)~=2 and Town.stageOf(p)==2 and Town.condOf(p)==0 then at=i;break end
end
if not at or not Town.build(t,K.by[spec.build],true,id=='coop'and 0 or 1,at)then
return L(-6471)end
t.plots[at]=Town.setCond(t.plots[at],10)if S.TownArt then S.TownArt.forget()end
end
t.projects=t.projects or{}t.projects[id]=true
Town.touch(t)S.Legacy.project(t,id,before,cost)S.news({'1b8','1b8'},0,Town.pair(t),spec[1])end
function C.localBonus(t,key)local n=0
for id in pairs(t.projects)do
local spec=PROJECTS[id]if spec then n=n+(spec[key]or 0)end
end
local days=(t.projects.untilDay or 0)-S.st.day
if days>0 then n=n-(key=='econ'and 40 or 3)*days//(5*336)end
return n
end
local function scales(t,preview)local c=Town.scan(t)local week=S.st.day//7
if not preview and c.cvw==week then return c.cv end
local n,pop=c.n,max(c.res,1)local function has(id)return(n[K.by[id]]or 0)+(preview and PROJECTS[preview].build==id and 1 or 0)end
local function r(k)return S.hash(S.st.seed,t.id,k,3020)%3 end
local w,e=Town.labour(t)
local un=w>0 and(w-e)*10//w or 0
local d={care=1+min(6,(has('clinic')*3+has('hospital')*40)*400//pop)+min(1,has('pharmacy'))+min(1,has('hospital'))+r(1)//2,clean=6+min(1,has('bath'))+min(1,has('park'))-min(3,c.prod*5//max(c.jobs,1))-(pop>3000 and 1 or 0)+r(2)-1,
safe=3+min(4,has('police')*8*500//pop)+min(1,has('fire'))+(pop<300 and 2 or 0)-un//2+r(3),road=3+(Town.rail(t)and 2 or 0)+min(1,has('depot'))+#t.cells//2+r(4)}local lean=S.Towns and S.Towns.lean(t)or 0
d.safe,d.care=d.safe-lean,d.care-lean//2
if S.Rules then S.Rules.scales(t,d)end
local cv=S.st.civ
if cv then
local of=cv.of
if of and of.c==t.id then
for k,lvl in pairs(of.b)do if d[k]then d[k]=d[k]+(lvl-100)//34 end end
for k,a in pairs(of.acts or{})do if d[k]then d[k]=d[k]+a[1]end end
end
if cv.hits[t.id]then d.care,d.clean,d.safe=d.care-4,d.clean-4,d.safe-3 end
for _,g in ipairs(cv.gw)do if g.c==t.id and g.e and(g.q or 10)>=4 then local wk=WORK:get(g.k);if wk[7]then d[wk[7]]=d[wk[7]]+wk[8]end end end
end
if t.projects then
for _,k in ipairs({'care','clean','safe'})do d[k]=d[k]+C.localBonus(t,k)end
end
for k,v in pairs(d)do
local service=t.service and(t.service[k]or 0)>week and 1 or 0
d[k]=clamp(v+service+(preview and PROJECTS[preview][k]or 0),1,10)end
d.un=un
if not preview then c.cv,c.cvw=d,week end
return d
end
C.scales=scales
local function econ(t)local c=Town.scan(t)local week=S.st.day//7
if c.ecw==week then return c.ec end
if S.Towns and S.Towns.gone(t)then c.ec,c.ecw=4,week;return 4 end
local w,e=Town.labour(t)local s=44+(w>0 and e*16//w or 16)+(Town.rail(t)and 4 or 0)+(c.res>=1500 and 4 or 0)+(S.st.seed+t.id*37+S.year()//2*13)%41-20
local cv=S.st.civ
if cv then
if cv.hits and cv.hits[t.id]then s=s-26 end
for _,g in ipairs(cv.gw or{})do if g.c==t.id and(g.q or 10)>=4 then s=s+(g.e and WORK:get(g.k)[6]or 7)end end
end
if t.projects then s=s+C.localBonus(t,'econ')end
c.ec,c.ecw=s>=66 and 1 or s>=51 and 2 or s>=39 and 3 or 4,week
return c.ec
end
C.econ=econ
local wage0=Town.wage
function Town.wage(t,base)local e=econ(t);return wage0(t,base)*(e==1 and 118 or e==3 and 88 or e==4 and 75 or 100)//100 end
local function takes(t)local lw,safe=law(t),scales(t).safe
if lw>=8 or safe>=9 or hero().mayor==t.id then return false end
local r=S.st.civ and S.st.civ.t[t.id]return S.hash(S.st.seed,t.id*61+(r and r.e or 0),972)%60+(8-lw)*5+(8-safe)*3>=44
end
local function wardRank(t,d)
local n,s=#t.cells,S.st.seed
if n<2 then return 0 end
local r=S.hash(s,t.id,981)%100<45 and 1 or 2+S.hash(s,t.id,982)%(n-1)local p=(r+S.hash(s,t.id,983)%(n-1))%n+1
return d==r and 1 or d==p and-1 or 0
end
function C.ward(t,d)if#t.cells<2 then return L(-6473)end
if d==1 then return L(-868)end
local r=wardRank(t,d)return S.T(LIST:get(r>0 and'rich'or r<0 and'poor'or'fair')[(S.hash(S.st.seed,t.id,984)%6+d)%6+1])end
local function wardInfo(t,d)local sum,n,ruins,smoke,green,police,services=0,0,0,0,0,0,0
for i=(d-1)*36+1,min(#t.plots,d*36)do
local p=t.plots[i]local k=K.list[p&63]if k then
local cond=Town.condOf(p)if cond==0 then ruins=ruins+1 else sum,n=sum+cond,n+1 end
if Town.stageOf(p)==0 then
if k.cat=='shop'or k.id=='school'or k.id=='hospital'or k.id=='clinic'or k.id=='bank'or k.id=='post'then services=services+1 end
if k.cat=='prod'and k.jobs>=8 then smoke=smoke+1 elseif k.id=='park'then green=1 elseif k.id=='police'then police=1 end
end
end
end
local sc=scales(t)local wealth=clamp(3+cls(t)+min(3,t.folk//max(Town.pop(t),1)//400)-sc.un//3+wardRank(t,d)*3+green-(smoke>=3 and 1 or 0)-(ruins>=8 and 2 or ruins>=4 and 1 or 0),1,10)
local clean=clamp(sc.clean+green*2-smoke-ruins//3,1,10)return{clean=clean,services=services,prestige=clamp((wealth+clean+sc.safe+min(10,services*2))//4,1,10),wealth=wealth,cond=clamp(n>0 and sum//n or 1,1,10),safe=clamp(sc.safe+(wealth-5)//2+police,1,10)}
end
C.wardInfo=wardInfo
scr.wards=function()local t=Hero.town()local b={{'h',S.F(L(-6474),Town.name(t))}}for d=1,#t.cells do
local m=wardInfo(t,d)b[#b+1]={'img',30,function(g,x,y)U.bold(x,y,C.ward(t,d)..(#t.cells>1 and d>1 and' · '..S.T(LIST:get('kinds')[d])or''),20)end}
b[#b+1]={'bar',L(-6475),m.wealth*10,m.wealth}b[#b+1]={'bar',L(-6476),m.cond*10,m.cond}b[#b+1]={'bar',L(-6477),m.safe*10,m.safe}b[#b+1]={'bar',L(-6478),m.clean*10,m.clean}b[#b+1]={'bar',L(-6479),m.prestige*10,m.prestige}
b[#b+1]={'r',L(-6480),tostring(m.services)}b[#b+1]={'gap',8}end
b[#b+1]={'s',L(-6481)}
b[#b+1]={'b',L(-6482),function()U.home('place')end}return b
end
local function office()local c=S.st.civ;return c and c.of end
local function clerk()local j=hero().job
local k=j and Town.at(S.st.towns[j.town],j.plot)return k and k.id=='townhall'and j or nil
end
local function addDirt(v)local of,c=office(),civ();if of then of.susp=clamp(of.susp+v,0,100)else c.dirt=clamp(c.dirt+v,0,100)end end
local function workOf(id)for _,g in ipairs(civ().gw)do if g.c==id and not g.e then return g end end end
local finish
local function push(g,n)
g.p=max(0,g.p+n)if g.p>=WORK:get(g.k)[2]*10 and not g.e then finish(g)end
end
local function seize()local c=civ()local hu=c.hunt
if not hu then return 0 end
c.hunt=nil
return lose(S.st.towns[hu[4]],hu[2],'seized','gov')end
local raze
local ACT={keep=function()civ().keep=S.st.day end,
warn=function()civ().warn=true end,clear=function(a)local q=civ().hits[a.c];if q then q.left=max(1,q.left-6)end end,loot=function(a,t)local n=min((6+S.rnd(24))*RATE,max(0,t.folk))S.pay({t.id,'folk'},'hero',n,'loot')if S.rnd(4)==1 then crime('loot',t.id,60*RATE,{'1bJ','1bJ'});return S.F(L(-6484),S.money(n))end
return S.F(L(-6485),S.money(n))end,folder=function(a,t)if takes(t)and S.rnd(2)==1 then
unseat(t);fame(t.id,4)return L(-6486)
end
end,save=function(a,t)note({'1bN','1bN'},t.id)end,raze=function(a,t)raze(t,a.i,a.k)end,hpay=function(a)local c=civ()local hu=c.hunt
if not hu then return end
local n=min(max(0,hero().cash),hu[2]//5)
S.pay('hero','world',n,'bribe')if n>=hu[2]//10 then c.hunt=nil;return S.money(n)..L(-6488)end
hu[3]=S.st.day+30
return S.money(n)..L(-6489)
end,hgive=function()local n=seize();return S.F(L(-6490),S.money(n))end,}local function page()local q=S.st.scenes;local e=q and q[1];return e and SC:get(e.id),e and e.a end
local function townOf(a)return S.st.towns[a and a.c or hero().town]end
local function say(v,a)local s=S.T(v)if not s:find('[{$]')then return s end
local t=townOf(a)s=s:gsub('{?%$%d+}?',function(m)local n=tonumber(m:match('%d+'));return S.money(m:sub(1,1)=='{'and big(t,n)or n*RATE)end)return(s:gsub('{(%a)}',function(k)if k=='c'then return Town.name(t)end
if k=='m'then return a.s and S.money(a.s)or S.T(LIST:get('new')[a.k or 1])end
return a.w and S.T(WORK:get(a.w)[1])or S.T(K.list[K.by.park].name)end))end
local function apply(fx,a)local h,c,t=hero(),civ(),townOf(a)local of,out=c.of,{}local function line(pair,v)out[#out+1]=S.T(pair)..' '..(type(v)=='number'and(v>0 and'+'or'')..v or v)..'.'end
S.Self.apply(fx,{as={cash='_',pay='_'},why='work',town=t})for k,v in pairs(fx)do
if k=='cash'then if v>0 then gain(t,v*RATE)else lose(t,-v*RATE)end
elseif k=='treas'then
v=big(t,v)if v>0 then S.pay('world',{t.id,'gov'},v,'grant')else v=-min(-v,max(0,t.gov));S.pay({t.id,'gov'},{t.id,'folk'},-v,'works')end
line({'0F0','0F0'},(v>0 and'+'or'-')..S.money(v>0 and v or-v))elseif k=='kick'then v=big(t,v);gain(t,v,'bribe');if of then of.took=of.took+v end
elseif k=='appr'then if of then of.appr=clamp(of.appr+v,0,100);line({'1bR','1bR'},v)end
elseif k=='susp'or k=='dirt'then addDirt(v);if v>0 then out[#out+1]=L(-6492)end
elseif k=='votes'then if c.camp then c.camp.pts=c.camp.pts+v;line({'1bT','1bT'},v)end
elseif k=='honor'then c.honor=max(0,c.honor+v)elseif k=='pay'then local j=clerk();if j then j.plus=(j.plus or 0)+Hero.pay(t,j.tier,j.plot)*v//100 end
elseif k=='work'then local g=workOf(t.id);if g then push(g,v*10)end
elseif k=='e'then h.energy=max(0,h.energy-v)end
end
local s=fx.act and ACT[fx.act](a,t)if s then out[#out+1]=s end
return table.concat(out,' ')end
local function option(i)return{function(a)local d=page();return say(d.o[i][1],a)end,function(a)local d=page()local o=d.o[i]
local fx,text=o[2],o[3]local bad=fx.q and S.rnd(100)>clamp(fx.q[2]+Hero.q(fx.q[1])*8,5,95)or fx.w=='susp'and(office()and office().susp or 0)>20
or fx.w=='novet'and not(hero().vet or hero().army)if bad then local h=hero();if fx.e then h.energy=max(0,h.energy-fx.e)end;fx,text=o[4],o[5]end
local s=apply(fx,a)return(s..' '..(text and say(text,a)or'')):gsub('^ ','')end,can=function(a)local d=page()local fx,h=d and d.o[i]and d.o[i][2],hero()if not fx then return end
if fx.e and h.energy<fx.e+4 then return L(-467)end
if fx.c and h.cash<fx.c*RATE then return S.F(L(-256),S.money(fx.c*RATE))end
end}end
local OPTS={option(1),option(2),option(3),option(4)}local DEF={t=function(a)local d=page();return S.T(d.t or KIND:get(a.k)[1])end,x=function(a)local d=page();return say(d.x or KIND:get(a.k)[2],a)end,o=setmetatable({},{__index=function(_,i)local d=page();return d and d.o[i]and OPTS[i]or nil end})}
for id in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do Scene.def(id,DEF)end
local pad=0
local function padRows(b,limit)U.pad(b,limit//100,function()return pad//100 end,function(v)pad=v*100 end)end
local function sure(title,text,label,fn)U.ask(title,text,label,fn)end
local function deposit(t)return(50+cls(t)*35)*RATE end
local function wantedIn(t)return S.Law and S.Law.wanted and S.Law.wanted(W.natOf(t))or false end
local function checks(t)local h=hero()local need=(h.vet or h.army)and 35 or 45
return{{L(-6494),h.edu>=1},{S.F(L(-6495),fame(t.id),need),fame(t.id)>=need},{L(-6496),h.shifts>=156},{L(-6497),h.home~=nil and h.home.town==t.id},
{L(-6498),not(h.traits and h.traits.record)},{L(-6499),not wantedIn(t)},{S.F(L(-6500),S.money(deposit(t))),h.cash>=deposit(t)}}end
local function poll(t)local h,c=hero(),civ()local friends=0
for _,p in ipairs(h.pp)do if p.town==t.id and p.rel>=50 and friends<5 then friends=friends+1 end end
local score=clamp(fame(t.id)*2//5+h.edu*5+(Hero.q(5)+5)*2+h.skill//12+friends*3-((h.traits and h.traits.record)and 14 or 0)+(c.camp and c.camp.pts or 0),5,96)local r=c.t[t.id]
return score*100//(score+42+S.hash(S.st.seed,t.id+(r and r.e or 0),78)%33)end
local function fall(pair)local c,h=civ(),hero()c.camp=nil
local of=c.of
if not of then return end
c.of,h.mayor,c.run=nil,nil,S.st.day
unseat(S.st.towns[of.c])note(pair,0)S.note(S.T(pair))
end
local function vote(c,cp)local h,t=hero(),S.st.towns[cp.c]c.camp,c.run=nil,S.st.day
if h.town~=cp.c then note({'1bb','1bb'},0);return end
c.camp=cp
local share=clamp(poll(t)+S.rnd(11)-6,8,94)
c.camp=nil
if share<51 then
fame(t.id,5)note({'1bc','1bc'},0,share)return
end
if h.job then Hero.lose({'1bd','1bd'})end
unseat(t)h.mayor=t.id
c.of={c=t.id,left=48,appr=clamp(share+5,45,80),susp=0,took=0,terms=0,next=S.st.day+10,tax=10,b={},away=0,acc=0,debt=0}note({'1be','1be'},0,share,Town.pair(t))end
scr.hall=function()
local st,h,c=S.st,hero(),civ()local t=Hero.town()if h.mayor==t.id then return scr.office()end
local b={{'h',L(-5047)..' · '..Town.name(t)}}if not Town.has(t,'office')then
local id=W.nearest(t.id,'office')b[2]={'t',L(-6505)
..(id and' '..Town.name(st.towns[id])..'.'or'')}return b
end
local name,who=C.mayor(t)local f=fame(t.id)b[#b+1]={'img',100,function(g,x,y)S.Face.who(g,x,y,0.8,who)U.bold(x+100,y+12,L(-1943)..name,20)U.text(x+100,y+44,L(-6506),16);U.text(x+100,y+64,L(-6507),16)
end}b[#b+1]={'bar',f<0 and L(-404)or L(-6508),f<0 and-f or f}b[#b+1]={'bar',L(-6509),poll(t)}b[#b+1]={'b',L(-6510),function()spend(120,10);c.sp=st.day
game('speech',{town=t.id,q=5},function(score)if h.skill<60 then h.skill=h.skill+1 end
S.note(S.F(L(-6511),fame(t.id,2+score//12)))end)end,L(-6512),c.sp==st.day and L(-6513)or spendNo(120,10)}
local ads=(18+cls(t)*8)*RATE
b[#b+1]={'b',L(-6514),function()c.ad=st.day;lose(t,ads,'ads','biz')S.note(S.F(L(-6515),fame(t.id,12)))
end,S.money(ads),c.ad and st.day-c.ad<3 and L(-6516)or spendNo(0,nil,ads)}local cp=c.camp
if cp and cp.c==t.id then
b[#b+1]={'t',S.F(L(-6517),max(0,cp.day-st.day))}
else
local list=checks(t)local no=cp and L(-6518)or h.mayor and L(-6519)or c.run and st.day-c.run<168 and S.F(L(-6520),168-st.day+c.run)
for _,k in ipairs(list)do if not no and not k[2]then no=L(-6521)..k[1]..'.'end end
b[#b+1]={'b',L(-6522),function()sure(L(-6523),S.F(L(-6524),poll(t)),L(-6525),function()lose(t,deposit(t),'deposit','gov')c.run,c.camp=st.day,{c=t.id,day=st.day+28,pts=0,deb=st.day+12}
note({'1b+','1b+'},0,P.pairs(who))end)end,L(-6527)..S.money(deposit(t)),no or nil}b[#b+1]={'s',L(-6528)}
for _,k in ipairs(list)do b[#b+1]={'s',(k[2]and'+ 'or'- ')..k[1]}end
end
local g={'g',{L(-6529),U.link('work')},{L(-6530),function()pad=0;U.go('cvsum','gift')end},{L(-6531),U.link('great')}}
if clerk()then g[#g+1]={L(-6532),U.link('stance')}end
b[#b+1]=g
return b
end
local LINES={{'care',{'1H9','1H9'},24,3,'clinic hospital'},{'edu',{'1HA','1HA'},20,2,'school college university'},{'safe',{'1HB','1HB'},18,2,'police fire'},{'clean',{'1HC','1HC'},16,2},
{'road',{'0D8','0D8'},10,1},{'social',{'1c5','1c5'},12,3},{'keep',{'1c6','1c6'},8,1,'townhall post court club library stadium park station depot'}}local function exists(t,ln)if not ln[5]then return true end
for id in ln[5]:gmatch('%S+')do if Town.count(t,id)>0 then return true end end
return false
end
function C.keep(t,k)local of=S.st.civ and S.st.civ.of
if not(of and of.c==t.id)then return end
for _,ln in ipairs(LINES)do
if ln[5]and(' '..ln[5]..' '):find(' '..k.id..' ',1,true)then return of.b[ln[1]]or 100,S.T(ln[2])end
end
end
local function lineCost(t,of,ln)return exists(t,ln)and rev(t)*92//100*ln[3]//100*(of.b[ln[1]]or 100)//100 or 0 end
local function budgetMood(t,of)local n=0
for _,ln in ipairs(LINES)do
if exists(t,ln)then n=n+ln[4]*((of.b[ln[1]]or 100)-100)//10 elseif ln[1]=='care'or ln[1]=='edu'then n=n-5 end
end
return n
end
local function salary(t)return S.wx(wage0(t,1240))end
C.salary=salary
local tab,tabKey,TABS=1,'office',{office=1,great=1}local function useTab(key)tabKey,tab=key,TABS[key]or 1 end
function C.tab(n,key)TABS[key or'great']=n end
local function tabs(names)return U.tabs(names,tab,function(k)tab=k;TABS[tabKey]=k end)end
local function scaleRows(b,t)local d=scales(t)b[#b+1]={'bar',L(-6535),d.care*10,d.care}b[#b+1]={'bar',L(-6478),d.clean*10,d.clean}b[#b+1]={'bar',L(-6536),d.safe*10,d.safe}b[#b+1]={'bar',L(-840),d.road*10,d.road}
end
local function census(b,t)local c,sc=Town.scan(t),scales(t)local pop=c.res
local function r(k,n)return S.hash(S.st.seed,t.id,k,3021)%n end
local means=clamp(t.folk//max(pop,1)//15-sc.un*3,0,100)local poor=pop*clamp(52-means*9//20+sc.un*4,4,82)//100
local rich=min(pop-poor,pop*(15+means*3//2)//1000)
local kids,old=pop*(140+r(1,82)+means*2//5)//1000,pop*(105+r(2,85))//1000
b[#b+1]={'r',L(-6537),kids..' / '..old}b[#b+1]={'r',L(-6538),S.F(L(-6539),poor,pop-poor-rich,rich)}
b[#b+1]={'r',L(-6540),S.F(L(-6541),(pop-kids-old)*(8+means//10+sc.care*2//5)//1000,pop*(4+(10-sc.care)*4//5+(10-sc.clean)*2//5)//1000)}local was=S.st.civ and S.st.civ.pop and S.st.civ.pop[t.id]
if was and was~=pop then b[#b+1]={'r',L(-6542),(pop>was and L(-6543)or L(-6544))..(pop>was and pop-was or was-pop)}end
end
local DECREE={{'care',{'1cH','1cH'},220},{'clean',{'1cI','1cI'},190},{'safe',{'1cJ','1cJ'},190}}
scr.office=function()useTab('office')local st,h,c=S.st,hero(),civ()local of=c.of
local t=of and st.towns[of.c]if not of or h.town~=of.c then return{{'h',L(-6548)},{'t',L(-6549)}}end
local b={{'h',L(-6550)..Town.name(t)},{'s',S.F(L(-6551),S.money(t.gov),of.appr)},tabs({L(-6552),L(-6553),L(-769),L(-952)})}
if tab==1 then
local sum=0
for _,ln in ipairs(LINES)do
local lvl,cost=of.b[ln[1]]or 100,lineCost(t,of,ln)sum=sum+cost
if exists(t,ln)then
b[#b+1]={'slide',S.T(ln[2])..' · '..S.money(cost),lvl//5+1,31,function(v)v=(v-1)*5
if v==lvl then return end
of.b[ln[1]]=v
if v<lvl then of.appr=max(0,of.appr-((lvl-v)*2+24)//25)end
Town.touch(t)end,lvl..'%','0%','150%'}else b[#b+1]={'r',S.T(ln[2]),L(-6554)}end
end
b[#b+1]={'slide',L(-6555),of.tax-3,17,function(v)v=v+3
if v==of.tax then return end
if of.tday==st.day then S.note(L(-6556));return end
local d=v-of.tax
of.tax,of.tday=v,st.day
of.appr=clamp(of.appr-(d>0 and d*2 or d),0,100)S.note(S.F(L(-6557),v,of.appr))end,of.tax..'%','4%','20%'}if S.Towns and S.Towns.ntax then b[#b+1]={'s',S.F(L(-6558),S.Towns.ntax(t))}end
local taxes=S.Towns and S.Towns.taxes and S.Towns.taxes(t,of.tax)or rev(t)*of.tax//10
b[#b+1]={'s',S.F(L(-6559),S.money(taxes),S.money(sum),S.money(taxes-sum))}
if S.Towns then S.Towns.ledger(b,t)end
local md=budgetMood(t,of)b[#b+1]={'s',S.F(L(-6560),md)}
elseif tab==2 then
for kind,k in ipairs(K.list)do
if k.pub and k.from<=S.year()and k.pop<=Town.pop(t)*2 and k.need==nil then
local have,cost=Town.count(t,k.id),Town.cost(t,k)b[#b+1]={'b',S.T(k.name),function()U.go('project',{t=t.id,kinds={k.id},who='gov'})end,(have>0 and L(-6561)..have..' · 'or'')..S.money(cost),t.gov<cost and L(-6562)or nil}
end
end
local free,sale=0,{}for i,p in ipairs(t.plots)do
if p&63==0 then free=free+1
elseif Town.ownerOf(p)==0 and Town.stageOf(p)~=1 and(Town.condOf(p)==0 or Town.stageOf(p)==2)and not(S.Hall and S.Hall.razing(t,i))then sale[#sale+1]=i end
end
b[#b+1]={'h',L(-6563)}
b[#b+1]={'s',S.F(L(-6564),free)}
for _,i in ipairs(sale)do
local k,p=Town.at(t,i)local sum=Town.price(t,i)b[#b+1]={'b',S.T(k.name)..(Town.condOf(p)==0 and L(-6565)or L(-6566)),function()U.ask(L(-6567),S.T(k.name)..' · '..S.money(sum)..L(-6568),L(-5311),function()
if t.gov<sum then return L(-6569)end
S.pay({t.id,'gov'},{t.id,'folk'},sum,'land')t.plots[i]=t.plots[i]&~(3<<16)|1<<16
Town.touch(t)return L(-6570)
end)end,S.money(sum),t.gov<sum and L(-6569)or nil}end
b[#b+1]={'s',L(-6571)}
for _,d in ipairs(DECREE)do
local cost=big(t,d[3])local a=of.acts and of.acts[d[1]]b[#b+1]={'b',S.T(d[2]),function()of.acts=of.acts or{}of.acts[d[1]]={min(4,(a and a[1]or 0)+2),24}S.pay({t.id,'gov'},{t.id,'folk'},cost,'works')of.appr=clamp(of.appr+(d[1]=='safe'and-2 or 4),0,100)
Town.touch(t)S.note(S.T(d[2])..' '..scales(t)[d[1]]..'/10 · -'..S.money(cost)..L(-6572))end,S.money(cost),t.gov<cost and L(-6562)or a and a[2]>22 and L(-6573)or nil}
end
b[#b+1]={'g',{L(-6482),function()U.home('place')end},{L(-6574),U.link('city')}}elseif tab==3 then
b[#b+1]={'bar',L(-6491),of.appr}b[#b+1]={'s',S.F(L(-6575),of.left,S.money(salary(t)),of.terms+1)}
b[#b+1]={'b',L(-6576),function()spend(180);of.meet=st.day;of.appr=min(100,of.appr+4);Hero.fx({mood=-2})S.note(L(-6577))
end,L(-6578),of.meet and st.day-of.meet<7 and L(-6579)or spendNo(180)}b[#b+1]={'b',L(-6580),function()spend(120);of.grant=st.day
if S.rnd(100)>45+Hero.q(5)*6 then S.note(L(-6581));return end
local n=big(t,120+cls(t)*110)S.pay('world',{t.id,'gov'},n,'grant')S.note(S.F(L(-6582),S.money(n)))
end,L(-6583),of.grant and st.day-of.grant<84 and S.F(L(-6584),84-st.day+of.grant)or spendNo(120)}b[#b+1]={'b',of.debt>0 and L(-6585)..S.money(of.debt)or L(-6586)..S.money(big(t,600)),function()
of.debt,of.dw=big(t,690),big(t,24)S.pay('world',{t.id,'gov'},big(t,600),'loan')S.note(S.F(L(-6587),S.money(of.dw)))end,nil,of.debt>0 and S.F(L(-6588),S.money(of.dw or 0))or nil}
b[#b+1]={'g',{L(-6589),function()pad=0;U.go('cvsum','steal')end},{L(-6590),U.link('flee')},{L(-6530),function()pad=0;U.go('cvsum','gift')end},{L(-6532),U.link('stance')},
{L(-6591),function()sure(L(-6592),L(-6593),L(-6594),function()fall({'1d3','1d3'});U.home('hero')end)end},
{L(-6531),U.link('great')}}b[#b+1]={'s',L(-6596)}else
scaleRows(b,t)
local w,e=Town.labour(t)b[#b+1]={'r',L(-955),tostring(Town.pop(t))}b[#b+1]={'r',L(-6597),tostring(w-e)}b[#b+1]={'r',L(-6598),tostring(Town.scan(t).shops)}census(b,t)b[#b+1]={'g',{L(-6482),function()U.home('place')end},{L(-6599),U.link('city')}}
end
return b
end
local function steal(t,of,n)local part=n*100//max(1,t.gov)S.pay({t.id,'gov'},'hero',n,'theft')of.took=of.took+n
of.susp=min(100,of.susp+clamp(6+part*3//2,7,100))Hero.fx({mood=-2-part//14})if part>=30 then of.appr=max(0,of.appr-part//5)end
note({'1d8','1d8'},0,S.money(n))return S.T(LIST:get('steal')[part>=80 and 4 or part>=30 and 3 or part>=5 and 2 or 1])end
local giftTo
scr.cvsum=function(m)local st,h,c=S.st,hero(),civ()local t=Hero.town()local of=c.of
local b
if m=='steal'then
if not of or of.c~=t.id then return{{'h',L(-6601)},{'t',L(-6602)}}end
local treas=max(0,t.gov)b={{'h',L(-6601)},{'s',L(-6603)..S.money(treas)},
{'t',of.took>0 and S.F(L(-6604),S.money(of.took))or L(-6605)}}
padRows(b,treas)local part=pad*100//max(1,treas)b[#b+1]={'s',pad<1 and' 'or part>=50 and L(-6606)or part>=15 and L(-6607)or part>=3 and L(-6608)or L(-6609)}
b[#b+1]={'b',L(-6610)..S.money(pad),function()local n=pad
sure(L(-6610)..S.money(n)..'?',L(-6611),
L(-5266),function()pad=0;return steal(t,of,min(n,max(0,t.gov)))end)end,nil,pad<1 and L(-765)or nil}else
local g=m=='great'and giftTo
b={{'h',g and S.T(WORK:get(g.k)[1])or L(-6612)},{'s',L(-6613)..S.money(h.cash)},
{'t',g and L(-6614)or L(-6615)}}
padRows(b,max(0,h.cash))b[#b+1]={'b',L(-6616)..S.money(pad),function()local n=pad
pad=0
if g then
S.pay('hero',{g.c,'biz'},n,'works')g.me=g.me+n//(40*RATE)push(g,n*10//big(st.towns[g.c],100))S.note(L(-6617))
else
S.pay('hero',{t.id,'gov'},n,'gift')local r=rec(t.id)r.g=min(1000000000,(r.g or 0)+n)fame(t.id,clamp(n*12//rev(t),1,20))if of and of.c==t.id then of.appr=min(100,of.appr+clamp(n*4//rev(t),0,6))end
S.note(n*2>=rev(t)and L(-6618)or L(-6619))
end
U.back()end,nil,pad<1 and L(-765)or nil}end
return b
end
local function havens(t)local best={}for id,q in ipairs(S.st.towns)do
if q.nat~=t.nat then
local d=W.dist(t.cells[1],q.cells[1])local o=best[q.nat or 1]if not o or d<o[2]then best[q.nat or 1]={id,d}end
end
end
local out={}for _,o in pairs(best)do out[#out+1]=o end
table.sort(out,function(a,b)return a[2]<b[2]or a[2]==b[2]and a[1]<b[1]end)for k=4,#out do out[k]=nil end
return out
end
local fleeTo,fleeWay=1,1
local function fleeOdds(of,k)return clamp(({66,84,78})[k]+(Hero.q(3)+Hero.q(6))*3-of.susp*({35,20,75})[k]//100,5,95)end
local function fare(t,k)return k==1 and salary(t)*3 or k==2 and max(50*RATE,hero().cash//6)or 0 end
local function flee(t,of,to,k)local h,c=hero(),civ()local took=of.took
local q=S.st.towns[to]spend(min(240,S.DAY-S.st.min))S.pay('hero','world',min(h.cash,fare(t,k)),'fare')
Hero.fx({mood=-8})local ok=S.rnd(100)<=fleeOdds(of,k)if ok then
fall({'1dS','1dS'})fame(t.id,-60)if h.home and not h.home.own then h.home=nil end
h.town,h.seen[to]=to,true
if took>0 then c.hunt={W.natOf(t),took,S.st.day+25+S.rnd(40),t.id}end
if S.Map then S.Map.center,S.Map.sel=nil,nil end
else
c.hunt={W.natOf(t),took,0,t.id}seize()fall({'1dT','1dT'})
fame(t.id,-40)end
crime(took>0 and'embezzle'or'flight',t.id,ok and took or 0,took>0 and{'1dU','1dU'}or{'1dV','1dV'})U.home('place')if not ok then return S.T(LIST:get('way')[k][3])end
return S.F(L(-6624),Town.name(q),W.natName(W.natOf(q)))end
scr.flee=function()local h,of=hero(),office()
local t=Hero.town()local b={{'h',L(-6590)}}if not of or of.c~=t.id then b[2]={'t',L(-6625)};return b end
b[2]={'s',S.F(L(-6626),S.money(h.cash),S.money(of.took))}
local list=havens(t)if#list==0 then b[3]={'t',L(-6627)};return b end
if fleeTo>#list then fleeTo=1 end
b[#b+1]={'t',L(-6628)}
local g={'g'}for k,o in ipairs(list)do local q=S.st.towns[o[1]];g[#g+1]={Town.name(q)..', '..W.natName(W.natOf(q)),function()fleeTo=k end,fleeTo==k}end
b[#b+1]=g
b[#b+1]={'t',L(-6629)}local ways=LIST:get('way')for k=1,3 do
local f=fare(t,k)b[#b+1]={'b',(fleeWay==k and'[x] 'or'[  ] ')..S.T(ways[k][1]),function()fleeWay=k end,f>0 and S.money(f)or L(-3692)}
b[#b+1]={'s',S.T(ways[k][2])..' '..L(-6630)..odds(fleeOdds(of,k))..'.'}end
local to,k=list[fleeTo][1],fleeWay
b[#b+1]={'b',L(-6631),function()sure(L(-6632),Town.name(S.st.towns[to])..'. '..S.F(L(-6633),odds(fleeOdds(of,k))),
L(-6631),function()return flee(t,of,to,k)end)end,nil,h.cash<fare(t,k)and S.F(L(-256),S.money(fare(t,k)))or nil}return b
end
scr.stance=function()local c,t=civ(),Hero.town()local of,j=c.of,clerk()
local b={{'h',L(-6532)}}if not of and not j then b[2]={'t',L(-6634)};return b end
local list=LIST:get('stance')local inc=of and(20+cls(t)*15)*RATE or(4+cls(t)*3+(j and j.tier or 1)*4)*RATE
for k=1,3 do
b[#b+1]={'b',(c.st==k and'[x] 'or'[  ] ')..S.T(list[k][1]),function()c.st=k end,k==3 and'+'..S.money(inc)..L(-817)or nil}b[#b+1]={'s',S.T(list[k][2])}end
b[#b+1]={'bar',L(-6635),of and of.susp or c.dirt}local lw=law(t)
b[#b+1]={'s',(c.st==1 and j and S.F(L(-6636),max(1,12-c.honor))or'')..L(-6637)..(lw<=3 and L(-6638)or lw<=7 and L(-5002)or L(-6639))..L(-6640)}
return b
end
local function service(c,h)local of,j=c.of,clerk()if not of and not j then c.dirt,c.honor=max(0,c.dirt-1),0;return end
local t=S.st.towns[of and of.c or j.town]if c.st==3 then
local n=of and(20+cls(t)*15)*RATE or(4+cls(t)*3+j.tier*4)*RATE
n=min(n,max(0,t.biz))
S.pay({t.id,'biz'},'hero',n,'bribe')c.honor=0
if of then of.susp,of.took=min(100,of.susp+3),of.took+n else c.dirt=min(100,c.dirt+3)end
elseif c.st==1 then
c.honor=c.honor+1
if of then of.susp=max(0,of.susp-1);if c.honor%2==0 then of.appr=min(100,of.appr+1)end
else
c.dirt=max(0,c.dirt-2)if c.honor>=12 then
c.honor=0
j.plus=(j.plus or 0)+Hero.pay(t,j.tier,j.plot)*6//100
fame(t.id,4)note({'1dn','1dn'},0)end
end
else c.dirt=max(0,c.dirt-1)end
if j and c.dirt>8 and S.rnd(1000)<=c.dirt*(11+law(t)*2)//10 then
local sum=(60+c.dirt*2)*RATE
c.dirt=0
Hero.lose({'1do','1do'})crime('corrupt',t.id,sum,{'1dp','1dp'})
return
end
if S.st.day>=(c.gnext or 0)and h.town==t.id then
local d=of and of.susp or c.dirt
local k=d>=22 and S.rnd(2)==1 and'g5'or c.st==1 and S.rnd(4)==1 and'g6'or'g'..S.rnd(4)if k~=c.glast and Scene.push(k,{c=t.id})then c.glast,c.gnext=k,S.st.day+18+S.rnd(16)end
end
end
local function mayorWeek(c,of,h)local st=S.st
local t=st.towns[of.c]local gov,folk={t.id,'gov'},{t.id,'folk'}for k,a in pairs(of.acts or{})do a[2]=a[2]-1;if a[2]<=0 then of.acts[k]=nil;Town.touch(t)end end
local d=0
for _,ln in ipairs(LINES)do d=d-(lineCost(t,of,ln)-lineCost(t,{b={}},ln))end
if d>0 then S.pay(folk,gov,min(d,max(0,t.folk)),'tax')elseif d<0 then S.pay(gov,folk,min(-d,max(0,t.gov)),'services')end
if of.debt>0 then
local n=min(of.dw,of.debt,max(0,t.gov))S.pay(gov,'world',n,'loan');of.debt=of.debt-(n>0 and n or of.dw)if of.debt<0 then of.debt=0 end
end
local a=of.tax>=16 and-5 or of.tax>=13 and-2 or of.tax<=6 and 2 or 0
of.acc=of.acc+budgetMood(t,of)a=a+of.acc//10;of.acc=of.acc%10
if of.appr>65 then a=a-1 end
if h.town~=of.c then of.away=of.away+1;if of.away>=2 then a=a-4 end else of.away=0 end
of.susp=max(0,of.susp-1)
if of.susp>8 and S.rnd(100)<=of.susp//3+min(10,of.took*20//rev(t))then
local took=of.took
if h.town==of.c or W.natOf(Hero.town())==W.natOf(t)then
c.hunt={W.natOf(t),took,0,t.id}if not S.Law then seize()end
elseif took>0 then c.hunt={W.natOf(t),took,st.day+25+S.rnd(40),t.id}end
fall({'1dq','1dq'})crime(took>0 and'embezzle'or'corrupt',t.id,took,took>0 and{'1dU','1dU'}or{'1dp','1dp'})return
end
if st.day>=of.next and h.town==of.c then
local k='m'..S.rnd(15)if k~=of.last and Scene.push(k,{c=of.c})then of.last,of.next=k,st.day+12+S.rnd(12)end
end
if t.gov<rev(t)//4 then
a=a-6
note({'1dr','1dr'},0,S.money(t.gov))
else
local ev=S.rnd(100)if ev<=8 then a=a-4;note({'1ds','1ds'},0)elseif ev>=92 then
local n=big(t,130)S.pay('world',gov,n,'fair');a=a+3
note({'1dt','1dt'},0,S.money(n))
end
end
of.appr=clamp(of.appr+a,0,100)if of.appr<22 then fall({'1du','1du'});return end
S.pay(gov,'hero',min(salary(t),max(0,t.gov)),'wages')of.left=of.left-1
if of.left>0 then return end
local share=clamp(of.appr*82//100+8-of.susp//4+S.rnd(9)-5,5,92)of.terms=of.terms+1
if of.terms>=3 then fall({'1dv','1dv'})
elseif share>=51 then of.left=48;note({'1dw','1dw'},0,share)else fall({'1dx','1dx'})end
end
local function npcFlight(c,h)local st=S.st
local t=st.towns[S.rnd(3)==1 and h.town or S.rnd(#st.towns)]if h.mayor==t.id or not Town.has(t,'office')or t.gov<rev(t)*2 or not takes(t)then return end
local to=havens(t)[1]if not to then return end
local q=st.towns[to[1]]local _,who=C.mayor(t)local a,b=P.pairs(who)
local n=t.gov//3+S.rnd(max(1,t.gov//3))S.pay({t.id,'gov'},{q.id,'folk'},n,'theft')unseat(t)local _,new=C.mayor(t)local x,y=P.pairs(new)c.fled={n=who.n,s=who.s,c=t.id,to=q.id,sum=n,day=st.day}note({'1dy',
'1dy'},0,Town.pair(t),a,b,S.money(n),Town.pair(q),x,y)end
local function fitsLand(t,w)if w=='big'then return Town.pop(t)>=600 end
if w=='rare'then return S.hash(S.st.seed,t.id,771)%4==0 end
if w=='rail'then return not Town.rail(t)end
return w==''or W.around(t,w)>0
end
local function strike(c,h,e)local st=S.st
local t=st.towns[e.c]local d=KIND:get(e.k)local here=h.town==t.id and not h.jail
local pop=Town.pop(t)
c.hits[t.id]={k=e.k,y=S.year(),n=pop,left=d[3]}Town.leave(t,pop*(100-d[4])//100)local hurt=false
for i=1,#t.plots do
local p=t.plots[i]local k=K.list[p&63]if k and Town.stageOf(p)==0 then
local r=S.hash(st.seed,st.day,t.id*1000+i,772)%100
local mine=Town.ownerOf(p)==2 or h.home and h.home.town==t.id and h.home.plot==i or h.job and h.job.town==t.id and h.job.plot==i
if mine then hurt=Town.ownerOf(p)==2 or hurt;t.plots[i]=Town.setCond(p,max(1,Town.condOf(p)-3-r%4))elseif r<25 and k.id~='townhall'and(Town.scan(t).n[p&63]or 0)>1 then
Town.close(t,i,'doom')if r<9 then t.plots[i]=Town.setCond(t.plots[i],0)end
else t.plots[i]=Town.setCond(p,max(1,Town.condOf(p)-1-r%3))end
end
end
Town.touch(t)note({'1dz','1dz'},0,d[1],Town.pair(t))
if hurt then note({'1d+','1d+'},0,Town.pair(t))end
if not here then return end
if c.warn then c.warn=nil;fame(t.id,15)end
if not(c.keep and st.day-c.keep<15)then
local n=min(h.cash//5,150*RATE)
if n>0 then S.pay('hero',{t.id,'folk'},n,'lost');note({'1d-','1d-'},0,S.money(n))end
end
if S.rnd(100)<=d[5]then Hero.fx({health=-min(h.health-4,14+S.rnd(16))},'doom')end
if S.rnd(100)<=2 then h.health=0;h.hurt={doom=100};return end
Scene.push('doom',{c=t.id,k=e.k})end
local function doom(c,h)local st=S.st
for id,q in pairs(c.hits)do q.left=q.left-1;if q.left<=0 then c.hits[id]=nil;Town.touch(st.towns[id])end end
local q=c.hits[h.town]if q and not q.met and q.left>20 and q.day~=st.day then q.met=true;Scene.push('come',{c=h.town})end
if c.plan or st.day<140 or S.rnd(64)>1 then return end
local id=S.rnd(7)==1 and h.town or S.rnd(#st.towns)local t=st.towns[id]if c.hits[id]or Town.pop(t)<40 then return end
local k=S.rnd(KIND.n)if not fitsLand(t,KIND:get(k)[6])then return end
c.plan={k=k,c=id,d=st.day+7+S.rnd(7)}
if id==h.town and S.rnd(3)>1 then Scene.push('omen',{c=id})end
end
function C.ruin(t)local q=S.st.civ and S.st.civ.hits[t.id]if not q then return end
local d=KIND:get(q.k)return S.T(d[1])..', '..q.y,say(d[2],{c=t.id})..S.F(L(-6656),q.n)
end
local ORDER='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local function fits(t,k)local w=WORK:get(k)if S.year()<w[4]or not fitsLand(t,w[5])then return false end
for _,g in ipairs(civ().gw)do if g.c==t.id and(g.k==k or not g.e)then return false end end
if k=='rail'then for _,r in ipairs(W.roadsOf(t.id))do if Town.rail(S.st.towns[r[1]==t.id and r[2]or r[1]])then return true end end return false end
return true
end
local function start(t,k)local c=civ()local g={k=k,c=t.id,p=0,y=S.year(),me=0}c.gw[#c.gw+1]=g
note({'1e1','1e1'},0,WORK:get(k)[1],Town.pair(t))
return g
end
finish=function(g)local st,h=S.st,hero()local t=st.towns[g.c]local w=WORK:get(g.k)g.e=S.year()if g.k=='rail'then
for _,r in ipairs(W.roadsOf(t.id))do
if r[4]~=1 and Town.rail(st.towns[r[1]==t.id and r[2]or r[1]])then r[4]=1;break end
end
W.nets=nil;W.reach(-1)
if S.Map and S.Map.forget then S.Map.forget()end
end
Town.touch(t)if g.me>=25 then
g.nm=true
fame(t.id,25);Hero.fx({mood=20})note({'1e2','1e2'},0,w[1],Town.pair(t))end
note({'1e3','1e3'},0,w[1],Town.pair(t),w[3])
if h.town==t.id then Scene.push('gwo',{c=t.id,w=g.k})end
end
local function keepOf(g)return WORK:get(g.k)[2]*big(S.st.towns[g.c],100)//1500 end
C.keepWork=keepOf
local function keepUp(c)local st=S.st
local wk=st.day//7
for _,g in ipairs(c.gw)do
if g.e then
local t=st.towns[g.c]
local fee,acc=keepOf(g),S.Towns.stateAcc and S.Towns.stateAcc(t)local paid=acc and st.towns[acc[1]].state>=fee and acc or t.gov>=fee and{t.id,'gov'}g.q=g.q or 10
if paid then
S.pay(paid,{t.id,'folk'},fee,'upkeep')if g.q<10 and wk%4==0 then g.q=g.q+1 end
elseif wk%6==0 and g.q>0 then
g.q=g.q-1
if g.q==3 then note({'1e4','1e4'},0,WORK:get(g.k)[1],Town.pair(t))end
end
end
end
end
local function works(c,h)local st=S.st
keepUp(c)for _,g in ipairs(c.gw)do
if not g.e then
local t=st.towns[g.c]local acc=S.Towns.stateAcc and S.Towns.stateAcc(t)local part=big(t,100)//20
if acc and S.st.towns[acc[1]].state>=part then S.pay(acc,'world',part,'works')
elseif t.gov>0 then S.pay({t.id,'gov'},'world',t.gov//20,'works')end
push(g,(5+cls(t)*2)*(c.hits[g.c]and 3 or 10)//10)end
end
if st.day<c.next then return end
c.next=st.day+420+S.rnd(420)local open=0
for _,g in ipairs(c.gw)do if not g.e then open=open+1 end end
if open>=3 or#c.gw>=24 then return end
for _=1,6 do
local t=st.towns[S.rnd(5)<=2 and h.town or S.rnd(#st.towns)]local n,k=S.rnd(16),nil
for id in ORDER:gmatch('%S+')do n=n-1;if n==0 then k=id end end
if fits(t,k)then start(t,k);return end
end
end
local function sign(g,k,x,y)local w=WORK:get(k)for _,q in ipairs(w.sign)do
local p={}for i=1,#q,2 do p[i],p[i+1]=x+q[i],y+q[i+1]end
g:polyline(p)end
for _,q in ipairs(w.solid)do U.fill(x+q[1],y+q[2],q[3],q[4])end
end
local SCALE={care={'1e5','1e5'},clean={'03+','03+'},safe={'1e6','1e6'},road={'1e7','1e7'}}
local function gives(k)local w=WORK:get(k)local s=S.T(w[3])..'. '..S.F(L(-6664),'+'..w[6])if w[7]then s=s..' '..S.F(L(-6665),S.T(SCALE[w[7]]),(w[8]>0 and'+'or'')..w[8])end
if k=='rail'then s=s..' '..L(-6666)end
return s
end
local gsel
scr.great=function()
useTab('great')local st,h,c=S.st,hero(),civ()local t=Hero.town()local b={{'h',L(-6531)},{'s',L(-6667)},{'img',66,function(g,x,y,w)local k=0
for id in('dam light crane mast star stat park'):gmatch('%S+')do sign(g,id,x+34+k*64,y+36);k=k+1 end
U.fill(x,y+60,w,2)end}}local g=gsel and c.gw[gsel]if g then
local w=WORK:get(g.k)local gt=st.towns[g.c]b[#b+1]={'t',S.T(w[1])..(g.nm and' «'..Hero.name()..'»'or'')..' · '..Town.name(gt)..(g.e and L(-6668)..g.e or L(-6669)..g.y)}
b[#b+1]={'bar',L(-6670),g.e and 100 or min(99,g.p*10//w[2])}b[#b+1]={'t',L(-6671)..gives(g.k)}b[#b+1]={'r',L(-6672),S.money(w[2]*big(gt,100))}if g.e then
b[#b+1]={'r',L(-6673),S.money(keepOf(g))..L(-817)}
b[#b+1]={'bar',L(-6031),(g.q or 10)*10,g.q or 10}if(g.q or 10)<4 then b[#b+1]={'s',L(-6674)}end
end
b[#b+1]={'r',L(-6675),g.me..L(-1539)}
b[#b+1]={'s',g.me>=25 and L(-6676)or S.F(L(-6677),S.money(40*RATE))}
if not g.e then
local pay=(6+cls(gt))*RATE
b[#b+1]={'b',L(-536),function()spend(300,26);g.day=st.day;g.me=g.me+1
S.pay({gt.id,'gov'},'hero',min(pay,max(0,gt.gov)),'wages')if h.skill<40 then h.skill=h.skill+1 end
S.note(S.F(L(-6678),S.money(pay))..S.T(LIST:get('shift')[S.rnd(3)]))
push(g,15)if not g.e and S.rnd(5)==1 then Scene.push('gw'..S.rnd(3),{c=g.c,w=g.k})end
end,L(-6679),h.town~=g.c and L(-6680)..Town.name(gt)..'.'or g.day==st.day and L(-6681)or spendNo(300,30)}
b[#b+1]={'b',L(-6682),function()pad,giftTo=0,g;U.go('cvsum','great')end}end
b[#b+1]={'b',L(-6683),function()gsel=nil end}return b
end
b[#b+1]=tabs({L(-6684),L(-6685),L(-6686)})
if tab>3 then tab=1 end
if tab==3 then
local w=scr.works and scr.works()or{}for k=2,#w do b[#b+1]=w[k]end
return b
end
if tab==1 then
b[#b+1]={'s',L(-6687)}
if#c.gw==0 then b[#b+1]={'t',L(-6688)}end
for k=#c.gw,1,-1 do
local q=c.gw[k]local w=WORK:get(q.k)b[#b+1]={'b',S.T(w[1])..' · '..Town.name(st.towns[q.c]),function()gsel=k end,q.e and L(-6689)..q.e or min(99,q.p*10//w[2])..'%'}end
else
local cost=600*RATE
b[#b+1]={'t',Town.name(t)..S.F(L(-6690),S.money(cost))}
local no=workOf(t.id)and L(-6691)or h.mayor~=t.id and fame(t.id)<25 and L(-6692)or spendNo(0,nil,cost)
for k in ORDER:gmatch('%S+')do
if fits(t,k)then
local w=WORK:get(k)b[#b+1]={'b',S.T(w[1]),function()sure(S.T(w[1])..'?',S.F(L(-6693),gives(k),S.money(w[2]*big(t,100)),S.money(cost)),L(-6685),function()
lose(t,cost,'plans','biz')local q=start(t,k)q.me=15;push(q,120);fame(t.id,8)gsel=#c.gw
return L(-6694)end)end,nil,no or nil}end
end
end
return b
end
raze=function(t,i,key)
local p=t.plots[i]if not p or p&63~=K.by.park then return end
local kind=key==2 and K.by.workshop or K.by.rows
t.plots[i]=0
Town.touch(t)Town.build(t,kind,false,nil,i)S.pay({t.id,'biz'},'world',min(Town.cost(t,K.list[kind]),max(0,t.biz)),'build')note({'1ed','1ed'},t.id,Town.pair(t),LIST:get('new')[key])
end
local function alive(c,h)local st=S.st
local t=st.towns[S.rnd(3)==1 and h.town or S.rnd(#st.towns)]local good=econ(t)<=2 and S.rnd(3)>1
local r,pl=rec(t.id),S.rnd(#t.plots)local p=t.plots[pl]local k=K.list[p&63]local what=S.rnd(4)if what==1 then
if good and not r.mon and Town.pop(t)>=300 and t.gov>big(t,60)then
r.mon=S.rnd(8)S.pay({t.id,'gov'},'world',big(t,60),'build')note({'1ee','1ee'},t.id,Town.pair(t),LIST:get('mon')[r.mon])elseif not good and r.mon and S.rnd(4)==1 then
note({'1ef','1ef'},t.id,Town.pair(t),LIST:get('mon')[r.mon])
r.mon=nil
end
elseif what==2 and k and k.cap>0 and Town.stageOf(p)==0 and Town.ownerOf(p)==0 then
local cond,step=Town.condOf(p),Town.fix(t,pl)if good and cond<=6 and t.folk>=step*6 then
S.pay({t.id,'folk'},'world',step*3,'repair')t.plots[pl]=Town.setCond(p,cond+3);Town.touch(t)
note({'{1}: {2}','{1}: {2}'},t.id,Town.pair(t),LIST:get('alive')[1])elseif not good and cond>=4 then
t.plots[pl]=Town.setCond(p,cond-2);Town.touch(t)if Town.numOf(p)==0 and not(h.home and h.home.town==t.id and h.home.plot==pl)then
Town.close(t,pl,'empty')
note({'{1}: {2}','{1}: {2}'},t.id,Town.pair(t),LIST:get('alive')[2])end
end
elseif what==3 and good and t.id==h.town and Town.pop(t)>=600 and Scene.waiting()==0 then
local parks=Town.find(t,'walk')if#parks>1 then Scene.push('green',{c=t.id,i=parks[#parks],k=S.rnd(cls(t)>=3 and 2 or 1)})end
end
end
S.on('night',function()local c=S.st.civ
local h=hero()if not c or h.dead then return end
local day,cp=S.st.day,c.camp
if cp then
if day>=cp.deb and not cp.done and h.town==cp.c then cp.done=true;Scene.push('debate',{c=cp.c})end
if day>=cp.day then vote(c,cp)end
end
local e=c.plan
if e and day>=e.d then c.plan=nil;strike(c,h,e)end
end)S.on('week',function()local h=hero()if h.dead then return end
local c=civ()local st=S.st
if c.of then mayorWeek(c,c.of,h)end
service(c,h)for k=#c.trail,1,-1 do
local b=c.trail[k]b.w=b.w-1
if S.rnd(1200)<=b.r*10 then
table.remove(c.trail,k)local t=st.towns[b.c]unseat(t)note({'1eg','1eg'},0,Town.pair(t))crime('bribe',b.c,b.s,{'1eh','1eh'})
elseif b.w<=0 then table.remove(c.trail,k)end
end
doom(c,h)works(c,h)alive(c,h)if S.rnd(50)==1 then npcFlight(c,h)end
local hu=c.hunt
if hu and hu[2]>0 and not h.jail then
local nat=W.natOf(Hero.town())if nat~=hu[1]then
if st.day>=hu[3]and Scene.push('hunt',{c=h.town,s=hu[2]})then hu[3]=st.day+45 end
elseif not S.Law then
local n=seize()note({'1ei','1ei'},0,S.money(n))end
end
end)S.on('year',function()local c=civ()c.pop={}for id,t in ipairs(S.st.towns)do c.pop[id]=Town.pop(t)end
end)S.on('begin',function()local c=S.st and S.st.civ
if not c then return end
if c.of then unseat(S.st.towns[c.of.c])end
c.of,c.camp,c.app,c.hunt,c.trail,c.dirt,c.honor=nil,nil,nil,nil,{},0,0
end)local city0=scr.city
scr.city=function()local b=city0()local t=Hero.town()local c=S.st.civ
local add={{'r',L(-6701),(C.mayor(t))}}local e=LIST:get('econ')[econ(t)]add[#add+1]={'r',L(-6702),S.T(e[1])}add[#add+1]={'s',S.T(e[2])}
scaleRows(add,t)if t.projects then
if(t.projects.untilDay or 0)>S.st.day then add[#add+1]={'s',L(-6703)}end
for id,spec in pairs(PROJECTS)do
if t.projects[id]then add[#add+1]={'r',L(-6704),S.T(spec[1])}end
end
end
census(add,t)local r=c and c.t[t.id]if r and r.mon then add[#add+1]={'r',L(-6705),S.T(LIST:get('mon')[r.mon])}end
local a,x=C.ruin(t)if a then add[#add+1]={'note',a..'. '..x}end
add[#add+1]={'g',{L(-5047),U.link('hall')},{L(-6706),U.link('wards')},{L(-6531),U.link('great')}}
for k,v in ipairs(add)do table.insert(b,6+k,v)end
return b
end
U.dealsMore[#U.dealsMore+1]={{'1Et','1Et'},'hall',function()local h=S.st.hero;return h.mayor==h.town or Town.has(Hero.town(),'office')end}U.dealsMore[#U.dealsMore+1]={{'1c3','1c3'},'great'}
U.spotMore[#U.spotMore+1]=function(b,t,i)local k,p=Town.at(t,i)if not k then return end
if k.id=='townhall'and Town.isOpen(t,i)then b[#b+1]={'b',L(-5047),U.link('hall')}end
if Town.ownerOf(p)==1 and Town.isOpen(t,i)and hero().mayor~=t.id and Town.has(t,'office')and not POWER[k.id]then
b[#b+1]={'b',L(-6707),function()U.go('tbuy',i)end}end
end
local function greed(t)local r=rec(t.id);local g=S.hash(S.st.seed,t.id*59+(r.e or 0),974)%100;return g<45 and 1 or g<80 and 2 or 3 end
scr.tbuy=function(i)local t,c,h=Hero.town(),civ(),hero()
local k,p=Town.at(t,i or 0)if not k or Town.ownerOf(p)~=1 then return{{'h',L(-6708)},{'t',L(-6709)}}end
local worth=Town.price(t,i)local open,kick=worth*70//100,worth*30//100
local g=greed(t)local b={{'h',S.F(L(-6710),S.T(k.name))},
{'t',L(-6711)},
{'r',L(-6712),S.money(open)},{'r',L(-6713),S.money(kick)},{'s',({L(-6714),L(-6715),
L(-6716)})[g]}}local wk=S.st.day//7
c.tb=c.tb or{}local off=c.tb[t.id]==wk and L(-6717)or h.cash<worth and S.F(L(-1460),S.money(worth))or nil
b[#b+1]={'b',L(-6718),function()c.tb[t.id]=wk
if g==3 or g==2 and fame(t.id)<20 then
if g==3 then
fame(t.id,-6)if law(t)>=6 then crime('bribe',t.id,kick,{'1eh','1eh'});S.note(L(-6719));return end
S.note(L(-6720));return
end
S.note(L(-6721));return
end
S.pay('hero',{t.id,'gov'},open,'sale');S.pay('hero','world',kick,'bribe')t.plots[i]=p&~(3<<16)|2<<16
Town.touch(t)note({'1f2','1f2'},t.id,k.name)S.note(S.F(L(-6723),S.T(k.name)))
U.back()end,nil,off}return b
end
end
do
local S=Sim
local L,U,Hero,Town,W,K,Scene,A=S.L,S.U,S.Hero,S.Town,S.W,S.K,S.Scene,S.A
local scr,clamp,min,max,F=U.screens,S.clamp,math.min,math.max,S.F
local Law={}S.Law=Law
local YEAR,EVER,RATE=336,99999,40
local sums=S.Story and S.Story.sums or function(s)return s end
local function T(p)if type(p)~='table'then return p end return L(p[1],p[2])end
local KIND=S.data(13821,0,26,{resist=1,arson=2,murder=3,felony=4,armed=5,raid=6,raid_try=7,robbery=8,robbery_try=9,banditry=10,extortion=11,threats=12,burglary=13,illegal=14,bribe_try=15,bribe=16,graft=17,desertion=18,carry=19,keep=20,confess=21,tip=22,theft=23,escape=24,treasury=25,debt=26})local JAIL=S.data(13847,20,24,{first=21,back=22,eve=23,acts=24})local CASES=S.data(13871,6,14,{fine=7,soft=8,hard=9,calm=10,sweat=11,obj=12,plead=13,judge=14})Law.CASES=CASES
local function hero()return S.st.hero end
local q=Hero.q
local function state()local st=S.st
if not st.law then st.law={cs={},terms=0,lore=0}end
return st.law
end
local function natHere()return W.natOf(Hero.town())end
local function fameAt(id)local f=hero().fame;return f and f[id]or 0 end
Hero.CAUSE.verdict={'1kY','1kY'}local function say(pair,a,b)if S.Press then S.Press.note('law',pair,0,a,b)else S.news(pair,0,a,b)end
S.note(F(T(pair),T(a),T(b)))end
local function game(id,a,done)local G=S.Games and S.Games[id]
if G then return G(a,done)end
done(clamp(45+q(a.q or 4)*9+q(a.q2 or 6)*5+(a.plus or 0)+S.rnd(41)-21,0,100))end
local function odds(n)return n<8 and L(-7075)or n<20 and L(-7076)or n<40 and L(-7077)
or n<60 and L(-7078)or L(-7079)end
function Law.code(nat)local st=S.st
local function r(k,n)return S.hash(st.seed,nat*131+17,870+k)%n+1 end
local s,e,y,x=r(1,10),r(2,10),S.year(),S.hash(st.seed,nat,97)
local harsh=s<=3 and 1 or s<=7 and 2 or 3
local gone=(e<=2 and 1868+r(3,50)or e<=8 and 1920+r(3,75)or 9999)+(harsh==3 and 25 or harsh==1 and-15 or 0)return{harsh=harsh,death=y<gone,life=not(harsh==1 and y>=1975),top=(harsh==1 and 21 or harsh==2 and 25 or 30)*YEAR,k=harsh==1 and 7 or harsh==2 and 10 or 14,
board=(harsh==1 and 12 or harsh==2 and 18 or 25)*YEAR,bet=x%3,debt=x%4==0,indep=clamp(4+x//8%6+(y>=1970 and 1 or 0),2,10)}end
local function span(d)if d>=90000 then return L(-7080)end
if d<60 then return d..L(-7081)end
local y,s=d//YEAR,''local m,a,b=(d-y*YEAR)//28,y%10,y%100
if y>0 then
s=y..(y==1 and L(-7082)or a==1 and b~=11 and L(-7083)or a>=2 and a<=4 and(b<12 or b>14)and L(-7084)or L(-7085))end
if m>0 and y<10 then s=s..(s~=''and' 'or'')..m..(m==1 and L(-7086)or L(-7087))end
return s
end
Law.span=span
local function theft(t,n)local x=min(n,20000000)*100//max(20000,Town.wage(t,420)*48)local r=min(x,40000)while r*r>x do r=(r+x//r)//2 end
return clamp(403*r//10,45,30*YEAR)end
local function charge(ch)local s=''for i,id in ipairs(ch)do local n=T(KIND:get(id)[1]);s=i==1 and n or s..', '..S.lower(n)end
return s
end
local function seat(nat,here,kind)local best,cap,bd
for _,t in ipairs(S.st.towns)do
if W.natOf(t)==nat then
if t.cap then cap=t end
if K.by[kind]and Town.count(t,kind)>0 then
local d=W.dist(t.cells[1],here.cells[1])if not bd or d<bd then best,bd=t,d end
end
end
end
return best or cap or here
end
function Law.open(town,kind,fine,days,due,sum)S.Story.court()local accused=S.st.hero;accused.cases=(accused.cases or 0)+1
S.Self.mark('crook',days and days>=30 and 2 or 1)local st,lw=S.st,state()local k=KIND:get(kind)if not k then kind='theft';k=KIND:get(kind)end
local t=st.towns[town]or Hero.town()days=max(days or 0,k[2])*(4+min(4,lw.terms))//4
if(lw.prob or 0)>st.day then days=days+max(10,days//4);lw.prob=nil end
local nat,lc=W.natOf(t),nil
for _,c in ipairs(lw.cs)do if c.nat==nat then lc=c end end
if lc then
local seen
for _,id in ipairs(lc.ch)do seen=seen or id==kind end
if not seen then lc.ch[#lc.ch+1]=kind end
lc.fine=min(1000000000,lc.fine+fine)lc.days=min(60000,max(lc.days,days)+min(lc.days,days)//2)else
lc={nat=nat,town=t.id,court=seat(nat,t,'court').id,ch={kind},due=st.day+(due or 3),fine=fine,days=days,sum=0}lw.cs[#lw.cs+1]=lc
end
lc.sum=min(500000000,lc.sum+(sum or 0))if k[3]==1 then lc.kills=(lc.kills or 0)+1 end
if k[3]==2 and S.Army and S.Army.war and S.Army.war()then lc.war=1 end
return lc
end
local function watch(t)local f=fameAt(t.id)return clamp(18+min(Town.count(t,'police'),3)*14+(t.cap and 10 or 0)+(f<0 and 10 or-min(10,f//5))-q(4)*5-q(6)*4-q(3)*4,5,95)
end
function Law.risk(t)local n=watch(t or Hero.town())return n<25 and L(-7088)or n<45 and L(-7089)or n<65 and L(-7090)or L(-7091)
end
function Law.crime(kind,town,sum,sure)local st=S.st
local h=st and st.hero
if not h or h.dead then return false end
local t=st.towns[town]or Hero.town()sum=min(sum or 0,500000000)if not sure and S.rnd(100)>watch(t)then return false end
local lc=Law.open(t.id,kind,sum>0 and sum*2 or 60*RATE,kind=='treasury'and theft(t,sum)or 0,3,kind=='treasury'and sum or 0)
if kind=='treasury'and sum//2>=t.gov//3+sum//3 then lc.grand=1 end
for _,p in ipairs(h.pp)do if p.town==t.id and p.rel then p.rel=max(0,p.rel-18)end end
say({'1kq','1kq'},(KIND:get(kind)or KIND:get('theft'))[1])
return true
end
function Law.case(nat)local lw=S.st and S.st.law
if lw then for _,c in ipairs(lw.cs)do if c.nat==nat then return c end end end
end
function Law.wanted(nat)return Law.case(nat)~=nil end
local function soft(lc)local k,sp=100,lc.speech
if lc.lawyer then k=lc.lawyer==2 and 60 or 78 end
if sp then k=k*(sp>=26 and 60 or sp>=16 and 75 or sp>0 and 88 or 110)//100 end
if lc.plea then k=k*(lc.plea=='back'and 55 or 70)//100 end
k=k*(100-S.Self.regard(S.st.towns[lc.town])*7)//100
k=k*(100-S.clamp((S.Rep.get('police')+S.Rep.get('gov'))//8,-15,15))//100
return k
end
local function capital(lc,law)local n=lc.kills or 0
return law.death and(n>=2 or law.harsh>=2 and(n>=1 or lc.war==1)or law.harsh==3 and lc.grand==1)or false
end
local function range(lc)local law=Law.code(lc.nat)local d,n=lc.days*law.k//10*soft(lc)//100,lc.kills or 0
local b=d*5//4
return min(d*3//4,law.top),min(b,law.top),capital(lc,law)and'death'or(b>law.top or n>=1)and law.life and(b>law.top or n>=2 or law.harsh>=2)and'life'or nil
end
local function fee(days,base,per,star)return(base+min(days,25*YEAR)*per//100+2)//5*5*RATE*(star and 4 or 1)end
local function mercy(lc)local lw=state()local n=clamp(6+q(4)*6+q(5)*6+fameAt(lc.town)//5+(lc.lawyer and 22 or 0)+(lc.speech or 0)+(lw.lore>=50 and 15 or 0)-7*min(4,lw.terms),2,75)if lc.plea then return 0 end
return(n+(lc.lawyer==2 and 10 or 0))*(lc.days>10*YEAR and 45 or lc.days>2*YEAR and 65 or lc.days>200 and 85 or 100)//100
end
local function left(j)if j.kill then return L(-7093)..max(0,j.kill-S.st.day)end
if j.kind=='life'then return L(-7094)..span(j.served)end
return L(-7095)..span(j.left)..L(-1324)..span(max(j.total,j.left+j.served))
end
local function jail(lc,days,kind)local st,h,lw=S.st,hero(),state()local here,day=Hero.town(),S.st.day
h.traits=h.traits or{}h.traits.record,h.traits.recDay,h.shame=true,day,here.id
if h.job then Hero.lose({'1ku','1ku'})end
local j={left=days,total=days,served=0,kind=kind,kills=lc.kills,ch=lc.ch,nat=lc.nat,day=day,act=1,resp=15,guard=50,dig=0,asked=-99,next=day+8+S.rnd(4),kill=kind=='death'and day+90+S.rnd(60)or nil}if days>7 then
local to=seat(lc.nat,here,'prison')if to~=here then
j.from,h.town,h.seen[to.id]=here.id,to.id,true
say({'1kv','1kv'},Town.pair(to))end
if h.fame then for id,f in pairs(h.fame)do if f>0 then h.fame[id]=f*45//100 end end end
for _,p in ipairs(h.pp)do if p.rel then p.rel=max(5,p.rel*3//4)end end
if h.mayor then
if S.Mayor and S.Mayor.fall then S.Mayor.fall()end
h.mayor=nil
S.news({'1kw','1kw'},0)end
if h.home and h.home.rent then h.home=nil end
end
lw.terms=lw.terms+1
st.scenes={}h.jail=j
Scene.push('lawsaid',{s=kind or days})if lw.terms<=2 then Scene.push('jail',{k=lw.terms==2 and'back'or'first'})else j.next=day+3 end
end
function Law.jail(kind,days)jail({nat=natHere(),ch={KIND:get(kind)and kind or'debt'}},days)end
local function cut(j,n,pair,a)j.kind,j.kill=nil,nil
j.total,j.left=j.served+n,max(1,n)say(pair,a)end
local function board(j)if j.kind=='death'then return EVER end
if j.kind=='life'then return Law.code(j.nat).board end
return j.total*(j.total>8*YEAR and 66 or 50)//100
end
local function paroleOdds(j)return clamp(j.guard-10+q(5)*4+state().lore//6-state().terms*8-(j.kills or 0)*12+S.Self.trail('honest')*2+S.Self.regard()*2,3,92)end
local function appealOdds(j,star)return clamp(14+Law.code(j.nat).indep*3+(star and 22 or 0)+q(4)*4,5,80)end
local function begOdds(j)local h=hero()return clamp(6+j.served*3//YEAR+fameAt(h.town)//8+(j.guard-50)//5+(h.vet and 8 or 0)-(j.kills or 0)*8+(h.mood>60 and 2 or 0)+S.Self.regard()*3,2,70)end
local function parole()local j,day=hero().jail,S.st.day
local wait=board(j)-j.served
if wait>0 then return S.note(j.kind=='death'and L(-7099)or L(-7100)..span(wait)..'.')end
if day-j.asked<14 then return S.note(L(-7101))end
j.asked=day
if S.rnd(100)<=paroleOdds(j)then
j.left,j.kind,j.kill=1,nil,nil
S.note(L(-7102))else S.note(L(-7103))end
end
local function appeal(j,star)local law=Law.code(j.nat)S.pay('hero',{seat(j.nat,Hero.town(),'court').id,'biz'},fee(j.total,60,15,star),'lawyer')j.app=1
if S.rnd(100)>appealOdds(j,star)then return say({'1l0','1l0'})end
if j.kind=='death'and law.life then
j.kind,j.kill='life',nil
say({'1l1','1l1'})elseif j.kind then cut(j,law.top*4//5,{'1l2','1l2'},span(law.top*4//5))
else
local d=max(1,j.left*(45+S.rnd(30))//100)cut(j,d,{'1l3','1l3'},span(d))end
end
local function beg(j)j.beg=S.st.day
if S.rnd(100)>begOdds(j)then return S.note(L(-7108))end
if j.kind=='death'then
j.kind,j.kill='life',nil
say({'1l5','1l5'})elseif j.kind=='life'then cut(j,15*YEAR,{'1l6','1l6'})
else cut(j,max(1,j.left//2),{'1l7','1l7'})end
end
local function escape()local h=hero()local j=h.jail
game('escape',{q=3,q2=6,plus=j.resp//10},function(score)if score>=50 then
local rest=j.kind and 25*YEAR or j.left
h.jail=nil
Law.open(h.town,'escape',200*RATE,min(25*YEAR,rest)+40+min(YEAR,rest//4),10).kills=j.kills
say({'1l8','1l8'})U.home('place')else
local add=max(25,min(j.total,9000)//10)
j.dig,j.guard=20,max(0,j.guard-30)if not j.kind then j.left,j.total=j.left+add,j.total+add end
h.health=max(8,h.health-10)say({'1l9','1l9'},span(add))U.back()end
end)end
local function verdict(lc)local st,h,lw=S.st,hero(),state()
local law,s=Law.code(lc.nat),soft(lc)if S.rnd(100)<=mercy(lc)then
return say({'1lA','1lA'},charge(lc.ch))
end
local d,n=lc.days*law.k//10*s//100*(75+S.rnd(50))//100,lc.kills or 0
if capital(lc,law)and S.rnd(100)<=(law.harsh==3 and 60 or 35)*s//100+(n>=2 and 20 or 0)then
jail(lc,EVER,'death')return say({'1lB','1lB'})
end
if law.life and(d>law.top or S.rnd(100)<=(n>=2 and 50 or n==1 and(law.harsh==3 and 35 or law.harsh==2 and 14 or 0)or 0)*s//100)then
jail(lc,EVER,'life')return say({'1lC','1lC'})end
d=min(d,law.top)if not lw.prob and lw.terms==0 and not(h.traits and h.traits.record)and d<=90 and h.cash<lc.fine then
lw.prob=st.day+YEAR//2
return say({'1lD','1lD'})elseif h.cash>=lc.fine and d<=21 or lc.lawyer and d<=120 and S.hash(st.seed,lc.town,st.day)%10<law.indep then
local sum=min(h.cash,d<=21 and lc.fine or lc.fine+d*4*RATE)S.pay('hero',{lc.town,'gov'},sum,'fine')return say({'1lE','1lE'},S.money(sum))end
jail(lc,max(1,d))say({'1lF','1lF'},span(d))
end
local function hearing(lw,i)local lc,day=lw.cs[i],S.st.day
if natHere()~=lc.nat then
if not lc.absent and day>=lc.due+30 then
lc.absent,lc.days,lc.fine=day,min(60000,lc.days*115//100+7),lc.fine//2*3
say({'1lG','1lG'})
elseif lc.absent and not lc.kills and day>lc.absent+clamp(lc.days,3*YEAR,15*YEAR)then
table.remove(lw.cs,i)say({'1lH','1lH'})
end
return
end
if day<lc.due then return end
if lc.days>60 and not lc.asked then
lc.asked=1
if Scene.push('lawday',{n=lc.nat})then return end
end
table.remove(lw.cs,i)verdict(lc)end
local TAGS={'resp',{'1lI','1lI'},'guard',{'1lJ','1lJ'},'days',{'1lK','1lK'}}
local function apply(fx)local h,lw,out=hero(),state(),''local j=h.jail
for k,v in pairs(fx)do
if k=='resp'or k=='guard'or k=='dig'then if j then j[k]=clamp(j[k]+v,0,100)end
elseif k=='days'then if j and not j.kind then j.left,j.total=max(1,j.left+v),max(1,j.total+v)end
elseif k=='cash'then S.pay('world','hero',v,'prison')elseif k=='lore'then lw.lore=min(100,lw.lore+v)end
end
S.Self.apply(fx,{as={cash='_',resp='_',guard='_',dig='_',days='_'},floor=8})if h.health<8 then h.health=8 end
for i=1,5,2 do
local v=fx[TAGS[i]]if v and j then out=out..T(TAGS[i+1])..(v>0 and'+'or'')..v..'.'end
end
return out
end
local function choices(fn)return setmetatable({},{__index=function(_,i)local e=S.st.scenes and S.st.scenes[1]return e and fn(e.a)[i]end})end
Scene.def('jail',{t=function(a)return T(JAIL:get(a.k).t)end,x=function(a)return T(JAIL:get(a.k).x)end,
o=choices(function(a)local out={}for i,o in ipairs(JAIL:get(a.k).o)do
out[i]={o[1],function()local r,t=o[2],o.test
if t and S.rnd(100)>t[1]+q(t[2])*t[3]+(t[4]and q(t[4])*t[5]or 0)then r=o[3]end
return T(r[2])..apply(r[1])end}end
return out
end)})Scene.def('lawday',{t={'1lL','1lL'},
x=function(a)local lc=Law.case(a.n)return(F(L(-7126),
lc and charge(lc.ch)or''):gsub('{([^{}|]*)|([^{}|]*)}',hero().sex==2 and'%2'or'%1'))end,o=choices(function(a)local h,lc=hero(),Law.case(a.n)or{}local o={{{'1lN','1lN'},function()if lc.speech or lc.lawyer then return L(-7128)end
lc.speech=S.rnd(100)<=25+q(5)*10+q(4)*6 and 8 or-6
return lc.speech>0 and L(-7129)or L(-7130)
end},{{'1lR','1lR'},function()lc.plea='guilty'return L(-7132)
end}}local owe=lc.sum or 0
if owe>0 and h.cash*2>=owe then
o[3]={function()return L(-7133)..S.money(min(h.cash,owe))end,function()S.pay('hero',{lc.town,'gov'},min(h.cash,owe),'fine')lc.plea,lc.grand,lc.sum='back',nil,0
return L(-7134)end}end
return o
end)})local function said(a,more)local s=a.s=='death'and L(-7135)
or a.s=='life'and L(-7136)or L(-7137)..span(a.s)..L(-7138)
return more and s..L(-7139)or s
end
Scene.def('lawsaid',{t={'1la','1la'},x=function()local j=hero().jail;return F(L(-7141),j and charge(j.ch)or'')end,
o={{{'1lc','1lc'},said},{{'1ld','1ld'},function(a)return said(a,true)end}}})local function jailDay()local h=hero()if h.food<85 then h.food=85 end
if h.clean<50 then h.clean=50 end
if h.ill and h.ill.sev==2 then h.ill.sev,h.ill.len=1,h.ill.days+5 end
Hero.night('jail')end
local one=S.Day.one
S.Day.one=function()if hero().jail then jailDay()else one()end end
local can=A.can
A.can=function(a,i,x)if hero().jail then return L(-7144),'other'end
return can(a,i,x)end
local home=U.home
U.home=function(name,arg)local h=S.st and S.st.hero
if h and h.jail and not h.dead and(not name or name=='town'or name=='place'or name=='map'or name=='deals')then name='prison'end
home(name,arg)end
local function pass(n)local h=hero()local function chunk()local b=ctx and ctx.budget
if b and b.extend then pcall(b.extend,b,30000)end
for _=1,min(n,14)do
if not h.jail or h.dead or Scene.waiting()>0 then n=0 break end
jailDay()n=n-1
end
U.busy,U.busyGo=nil,nil
if h.dead then S.forget();home('dead')elseif n>0 and h.jail and Scene.waiting()==0 and ctx and ctx.after and pcall(ctx.after,ctx,30,chunk)then U.busy,U.busyGo=L(-7145),chunk
else S.save()end
U.redraw()end
chunk()end
S.on('night',function()local st=S.st
local h,lw,day=st.hero,st.law,st.day
if not h or h.dead or not lw then return end
local j=h.jail
if not j then
for i=#lw.cs,1,-1 do if not h.jail then hearing(lw,i)end end
return
end
if j.kill then
local e=st.scenes and st.scenes[1]
if day>=j.kill-1 and not j.eve then j.eve=1;Scene.push('jail',{k='eve'})end
if day>=j.kill and not(e and e.a.k=='eve')then
j.kill=nil
if S.rnd(100)>8 then h.health,h.hurt=0,{verdict=1000}return end
j.kind='life'say({'1lg','1lg'})
end
end
if j.served%84==0 and j.served>0 and j.kind~='death'and S.rnd(28)==1 then
if j.kind=='life'then cut(j,20*YEAR,{'1lh','1lh'})elseif(j.kills or 0)>0 then cut(j,max(1,j.left*4//5),{'1li','1li'})
else cut(j,j.left<YEAR and 1 or j.left*3//5,{'1lj','1lj'})end
end
j.served=j.served+1
if not j.kind then j.left=j.left-1 end
local a,n,t=j.act,j.served,Hero.town()
if a==1 then Hero.fx({mood=3});if n%3==0 then j.guard=min(100,j.guard+1)end
elseif a==2 then
if t.gov>=RATE then S.pay({t.id,'gov'},'hero',RATE,'prison')end
j.guard=min(100,j.guard+1)if n%4==0 then h.skill=min(100,h.skill+1)end
elseif a==3 then Hero.fx({mood=2});if n%3==0 then lw.lore=min(100,lw.lore+1)end
elseif a==4 then Hero.fx({mood=1,health=1})elseif a==5 then j.resp=min(100,j.resp+1);if n%2==0 then j.guard=max(0,j.guard-1)end
else
j.dig=min(100,j.dig+5+q(1))if S.rnd(100)<=(j.guard<35 and 5 or 3)then
local add=max(20,min(j.total,9000)//10)if not j.kind then j.left,j.total=j.left+add,j.total+add end
j.dig,j.guard,j.act=0,max(0,j.guard-25),1
say({'1lk','1lk'},span(add))end
end
if j.resp<12 and S.rnd(12)==1 then
h.health=max(8,h.health-6)Hero.fx({mood=-6})S.news({'1ll','1ll'},0)
end
if not j.kind and j.left<=0 then
h.jail=nil
if j.from then
S.pay(t.gov>=8*RATE and{t.id,'gov'}or'world','hero',8*RATE,'prison')say({'1lm','1lm'},Town.pair(t),S.money(8*RATE))
else say({'1ln','1ln'})end
elseif day>=j.next and(j.kind or j.left>2)and Scene.waiting()==0 then
local told,rest=j.told or 0,{}if told==(1<<JAIL.n)-1 then told=0 end
for i=1,JAIL.n do if told>>(i-1)&1==0 then rest[#rest+1]=i end end
local i=rest[S.rnd(#rest)]if Scene.push('jail',{k=i})then j.told,j.next=told|1<<(i-1),day+7+S.rnd(6)+min(j.total,9000)//60 end
end
end)local function title(b,s)b[#b+1]={'img',30,function(_,x,y)U.bold(x,y+4,s,20)end}end
local function card(b,lc,here)local st,h=S.st,hero()
local lo,hi,top=range(lc)local d=lc.due-st.day
local function add(v)b[#b+1]=v end
add({'gap',8})add({'note',L(-7154)..charge(lc.ch)..' · '..W.natName(lc.nat)})add({'r',L(-7155),(lo>=hi and span(hi)or span(lo)..' — '..span(hi))..(hi<=30 and L(-7156)..S.money(lc.fine)or'')})
add({'r',L(-58),Town.name(st.towns[lc.court])})add({'t',(top=='death'and L(-7157)or top=='life'and L(-7158)or L(-7159))..' · '
..(lc.absent and L(-7160)or not here and L(-7161)or d>0 and L(-7162)..d..L(-1307)or L(-7163))})
if not lc.lawyer then
for star=1,2 do
local n=fee(lc.days,35,25,star==2)add({'b',star==2 and L(-7164)or L(-7165),function()S.pay('hero',{lc.court,'biz'},n,'lawyer')lc.lawyer=star
end,S.money(n),h.cash<n and L(-7166)..S.money(n)..'.'or nil})
end
else add({'t',lc.lawyer==2 and L(-7167)or L(-7168)})end
if not lc.speech then
add({'b',L(-7169),function()
st.min,h.energy=st.min+120,h.energy-10
game('plead',{id='own_case',lv=lc.days>1500 and 3 or lc.days>120 and 2 or 1,q=5,q2=4,plus=state().lore//10},function(score)lc.speech=score>=85 and 26 or score>=60 and 16 or score>=35 and 6 or-6
S.note(lc.speech<0 and L(-7170)or L(-7171))
end)end,nil,h.energy<20 and L(-7172)or st.min+120>S.DAY and L(-466)or nil})end
add({'s',L(-7173)..odds(mercy(lc))..(lc.lawyer and L(-7174)or'')..((lc.speech or 0)>0 and L(-7175)or'')
..(fameAt(lc.town)>=10 and L(-7176)or'')..(state().lore>=50 and L(-7177)or'')..(state().terms>0 and L(-7178)or'')})end
scr.law=function()local st,h,lw=S.st,hero(),state()
local nat=natHere()local law=Law.code(nat)local b={{'h',L(-7179)},{'s',W.natName(nat)..' · '..Law.risk()},{'t',(law.bet==0 and L(-7180)or law.bet==1 and L(-7181)or L(-7182))
..(law.debt and L(-7183)or L(-7184))..(law.indep>=7 and L(-7185)or L(-7186))},
{'b',L(-7187),U.link('lawcode')}}if h.jail then b[#b+1]={'b',L(-7045),function()U.home('prison')end}end
if(lw.prob or 0)>st.day then b[#b+1]={'s',L(-7188)..lw.prob-st.day}end
for _,lc in ipairs(lw.cs)do card(b,lc,lc.nat==nat)end
if scr.street and not h.jail then b[#b+1]={'gap',8};b[#b+1]={'b',L(-7189),U.link('street')}end
return b
end
scr.lawcode=function()local nat,t=natHere(),Hero.town()local law,wk=Law.code(nat),Town.wage(t,420)*48
local rows={{{'1mM','1mM'},12},{{'1fF','1fF'},270},{{'1fB','1fB'},500},{{'1f8','1f8'},6*YEAR},{{'1f6','1f6'},15*YEAR},{{'1mN','1mN'},2*YEAR},{{'1mO','1mO'},300},{{'1fI','1fI'},2*YEAR},
{L(-7193)..S.money(wk),theft(t,wk)},{L(-7193)..S.money(wk*100),theft(t,wk*100)}}return{{'h',L(-7194)},{'s',W.natName(nat)},{'t',(law.harsh==1 and L(-7195)or law.harsh==2 and L(-7196)or L(-7197))
..(law.death and L(-7198)..(law.harsh==1 and L(-7199)or'')..L(-7200)..(law.harsh==3 and L(-7201)or'. ')or L(-7202))
..(law.life and L(-7203)or L(-7204))..L(-7205)..span(law.top)..'.'},{'img',#rows*30+4,function(g,x,y,w)for i,r in ipairs(rows)do
local yy=y+i*30-26
U.text(x,yy,T(r[1]),18)U.bold(x+280,yy,'~ '..span(min(law.top,max(1,r[2]*law.k//10))),18)g:line(x,yy+25,x+w,yy+25)end
end},{'s',L(-7206)}}
end
scr.plea=function()local h,day=hero(),S.st.day
local j=h.jail
if not j then return{{'h',L(-7207)}}end
local late=not j.kind and day-j.day>28
local b={{'h',L(-7208)},{'s',left(j)},{'t',L(-7209)..charge(j.ch)..'. '..(j.kind=='death'and L(-7210)or j.kind=='life'and L(-7211)or span(j.total)..'.')}}
title(b,L(-7212))b[#b+1]={'s',j.app and L(-7213)or late and L(-7214)
or L(-7215)}if not j.app and not late then
for star=1,2 do
local n=fee(j.total,60,15,star==2)
b[#b+1]={'b',(star==2 and L(-7216)or L(-7217))..odds(appealOdds(j,star==2)),function()appeal(j,star==2)end,S.money(n),h.cash<n and L(-7166)..S.money(n)..'.'or nil}end
end
title(b,L(-7218))local wait=j.beg and 168-(day-j.beg)or 0
b[#b+1]={'s',L(-7219)}
b[#b+1]={'b',L(-7220)..odds(begOdds(j)),function()beg(j)end,nil,wait>0 and L(-7221)..wait..'.'or nil}
title(b,L(-7222))wait=board(j)-j.served
b[#b+1]={'s',j.kind=='death'and L(-7099)or wait>0 and L(-7223)..span(wait)..'.'
or L(-7224)}if wait<=0 then b[#b+1]={'b',L(-7225)..odds(paroleOdds(j)),parole}end
return b
end
scr.breakout=function()return{{'h',L(-7226)},
{'t',L(-7227)},{'b',L(-7228),escape,nil,not hero().jail and''or nil}}
end
scr.prison=function()local h=hero()local j=h.jail
if not j then return{{'h',L(-7207)},{'b',L(-7229),function()U.home('place')end}}end
local acts,terms=JAIL:get('acts'),state().terms
return{{'h',L(-7230)..Town.name(Hero.town())},{'s',left(j)..(terms>1 and L(-7231)..terms or'')},
{'bar',L(-457),h.health},{'bar',L(-7232),100-h.mood},{'bar',L(-7233),j.resp},{'bar',L(-7234),j.guard},{'img',28+#acts*46,function(_,x,y,w)U.bold(x,y+2,L(-7235),19)
for i,a in ipairs(acts)do
local yy,on=y+28+(i-1)*46,j.act==i
U.round(x,yy,w,42)if on then U.round(x+3,yy+3,w-6,36,6);U.fill(x+10,yy+9,8,8)end
U.bold(x+(on and 26 or 12),yy+2,T(a[1])..(i==6 and j.dig>0 and' · '..j.dig..'%'or''),18)U.text(x+12,yy+22,sums(T(a[2])),15)
U.hit(x,yy,w,42,function()j.act=i end)end
end},{'g',{L(-7236),function()pass(28)end},{(j.kind or j.left>=YEAR)and L(-7237)or L(-7238),function()pass(min(YEAR,j.kind and YEAR or j.left))end},j.dig>=100 and{L(-7239),U.link('breakout')}or{L(-7240),parole},{L(-7241),U.link('plea')}}}
end
U.dealsMore[#U.dealsMore+1]={{'1mB','1mB'},'law'}U.spotMore[#U.spotMore+1]=function(b,t,i)local k=Town.at(t,i)if not k or k.id~='court'and k.id~='police'or not Town.isOpen(t,i)then return end
local st,h=S.st,hero()b[#b+1]={'b',L(-7179),U.link('law')}
if k.id~='court'then return end
b[#b+1]={'s',L(-7242)}b[#b+1]={'b',L(-7243),function()
local n=S.rnd(CASES.n)local c=CASES:get(n)st.min,h.energy,h.did.jury=st.min+180,max(0,h.energy-8),st.day//7
game('judge',{id='jury',lv=1,n=n,q=4,q2=5},function(score)local sum=min(t.gov,8*RATE*max(score,25)//100)S.pay({t.id,'gov'},'hero',sum,'jury')
S.note(T(c[1])..': '..sums(T(c[5]))..' '..(score>=50 and L(-7244)or L(-7245))..' +'..S.money(sum))
end)end,'3'..L(-7246),h.jail and L(-7144)or h.traits and h.traits.record and L(-7247)or h.did.jury==st.day//7 and L(-7248)or st.min+180>S.DAY and L(-466)or nil}
end
end
do
local S=Sim
local L,K,W,Town,Hero,A,U=S.L,S.K,S.W,S.Town,S.Hero,S.A,S.U
local clamp,min,max,hash=S.clamp,math.min,math.max,S.hash
local TL={}S.Towns=TL
Hero.CAUSE.ruin={'1nH','1nH'}local DECK=S.data(13885,0,12,{res=1,left=2,sick=3,folk=4,find=5,caught=6,night=7,raze=8,revive=9,gone=10,back=11,theft=12})local function rec(t)local st=S.st
st.tl=st.tl or{}local r=st.tl[t.id]if not r then r={};st.tl[t.id]=r end
return r
end
local function news(pair,t,...)if S.Press and S.Press.note then S.Press.note('town',pair,t.id,...)else S.news(pair,t.id,...)end
end
local function scales(t)return S.Civic and S.Civic.scales and S.Civic.scales(t)end
local function stock(t,key)local r=rec(t)if r[key]==nil then
local h=hash(S.st.seed,t.id,key=='m'and 1 or key=='w'and 2 or 3,8801)r[key]=key=='m'and 12+h%50 or key=='w'and 25+h%40 or 30+h%30
end
return r[key]end
local KEY={mine='m',sawmill='w',fishery='f'}function TL.dry(t,id)local key=KEY[id];return key and stock(t,key)<=0 end
function TL.left(t,id)local key=KEY[id]if not key then return end
local n,open=stock(t,key),max(1,Town.count(t,id))local y=n//open
return S.T(DECK:get('left')[y<=0 and 1 or y<=3 and 2 or y<=7 and 3 or y<=14 and 4 or 5])end
local build0=Town.build
function Town.build(t,kind,...)
local k=K.list[kind]if k and KEY[k.id]and S.st and S.st.tl and TL.dry(t,k.id)then return end
local owner=select(2,...)if owner~=2 and not TL.allow and TL.gone(t)then return end
return build0(t,kind,...)end
local function mine(t)local h=S.st.hero;return S.Echo and h and not h.dead and h.town==t.id end
local function drain(t,r)local res=DECK:get('res')for _,key in ipairs{'m','w','f'}do
local d=res[key]local id=d[1]local open=Town.count(t,id)local n=stock(t,key)if open==0 then
if key=='w'and n<60 and S.year()%2==0 then r[key]=n+1 elseif key=='f'and n<60 then r[key]=n+1 end
elseif n>0 then
n=max(0,n-open+(key=='f'and 1 or 0))r[key]=n
if n<=0 then
news(d[3],t,Town.pair(t))for i=1,#t.plots do
local kk,p=Town.at(t,i)if kk and kk.id==id and Town.stageOf(p)~=2 then Town.close(t,i,'dry')end
end
elseif n//open<=2 and r.warn~=key then
r.warn=key
news(d[4],t,Town.pair(t))
if mine(t)then S.Echo.push('tl_warn',{})end
end
end
end
end
local function sickYear(t,r)local y=S.year()if r.sick or y-(r.sy or-99)<4 or Town.pop(t)<30 then return end
local sc=scales(t)local care,clean=sc and sc.care or 4,sc and sc.clean or 5
local base=y<1900 and 60 or y<1930 and 40 or y<1950 and 22 or 8
if y>=1918 and y<=1920 then base=300 end
local odds=base*clamp(22-care-clean,2,20)//12*(S.Rules and S.Rules.pct(t,'sick')or 100)//100
if hash(S.st.seed,t.id,y,8802)%1000>=odds then return end
local list,pick=DECK:get('sick'),{}for k,e in ipairs(list)do if y>=e[4]and y<=e[5]then pick[#pick+1]=k end end
if#pick==0 then return end
TL.outbreak(t,(y>=1918 and y<=1920)and 4 or pick[hash(S.st.seed,t.id,y,8803)%#pick+1])end
function TL.outbreak(t,k,from)local r,y=rec(t),S.year()local sc=scales(t)local care=sc and sc.care or 4
local list=DECK:get('sick')local e=list[k]
r.sick,r.sk,r.sy=4+hash(S.st.seed,t.id,y,8804)%7,k,y
local dead=Town.pop(t)*e[3]*(14-care)//10000
if dead>0 then Town.leave(t,dead);S.st.outside=max(0,S.st.outside-dead)end
if from then news({'1oD','1oD'},t,Town.pair(t),e[1],Town.pair(from))
else news(e[2],t,Town.pair(t))end
if mine(t)then S.Echo.push('tl_sick',{})end
end
function TL.sick(t)local r=S.st.tl and S.st.tl[t.id];return r and r.sick and r.sk or nil end
local function sickWeek(t,r,h)if not r.sick then return end
r.sick=r.sick-1
if r.sick<=0 then r.sick=nil;return end
if h and h.town==t.id and not h.ill and not h.dead and not h.jail and S.rnd(100)<=clamp(16-h.health//10,3,14)then
h.ill={sev=2,days=0,len=10}S.news({'1oE','1oE'},t.id,DECK:get('sick')[r.sk][1])
if S.Body then S.Body.stop=S.T(DECK:get('sick')[r.sk][1])end
end
end
function TL.tax(t)local of=S.st.civ and S.st.civ.of
if of and of.c==t.id and of.tax then return of.tax end
return t.tax or 10
end
function Town.pull(t)return clamp(100-(TL.tax(t)-10)*8,40,140)end
function TL.lean(t)
local e=S.Civic and S.Civic.econ and S.Civic.econ(t)return e==4 and 2 or e==3 and 1 or 0
end
local function taxYear(t)local of=S.st.civ and S.st.civ.of
if of and of.c==t.id then return end
local tax,lean=t.tax or 10,TL.lean(t)local d=lean==2 and 1 or lean==0 and(tax>10 and-1 or tax<10 and 1)or 0
if hash(S.st.seed,t.id,S.year(),8805)%4==0 then d=d+hash(S.st.seed,t.id,S.year(),8806)%3-1 end
t.tax=clamp(tax+d,6,16)if t.tax>tax and mine(t)then S.Echo.push('tl_tax',{})end
end
local function crimeWeek(t,h)if not h or h.dead or h.jail or h.army or h.town~=t.id or h.cash<500 then return end
local sc=scales(t)local safe=sc and sc.safe or 5
local odds=safe>=8 and 2 or(9-safe)*(9-safe)*2
if h.traits and h.traits.wary then odds=odds//2 end
odds=odds*(S.Rules and S.Rules.pct(t,'crime')or 100)//100
if S.rnd(1000)>odds then return end
local list=DECK:get('theft')
local k=h.home and h.home.town==t.id and S.rnd(3)or(S.rnd(2)==1 and 1 or 3)local sum=min(h.cash,max(500,h.cash*(5+S.rnd(15))//100))S.pay('hero',{t.id,'folk'},sum,'theft')S.news(list[k],t.id,S.money(sum))if S.Body then S.Body.stop=S.F(S.T(list[k]),S.money(sum));if S.Body.lived then S.Body.lived('robbed')end end
end
local function keepOf(t,r)return max(0,hash(S.st.seed,t.id,8810)%4-(r.died or 0))end
local function idle(c)return c.prod+c.trade==0 end
local function goneWeek(t,r)local c=Town.scan(t)if not r.gone and idle(c)and c.res<=3 and#t.plots>0 and(c.shut+c.ruins)>0 then
r.gone,r.razed=S.year(),nil
local a,b=hash(S.st.seed,t.id,8811)%6+1,hash(S.st.seed,t.id,8812)%6+1
r.who=c.res>0 and(a==b and tostring(a)or a..','..b)or(hash(S.st.seed,t.id,8813)%2==0 and'5'or nil)news(DECK:get('gone'),t,Town.pair(t))if mine(t)then S.Echo.push('tl_empty',{})end
elseif r.gone and not(idle(c)and c.res<=3)then
r.gone,r.who,r.razed=nil,nil,nil
news(DECK:get('back'),t,Town.pair(t))end
end
function TL.gone(t)local r=S.st and S.st.tl and S.st.tl[t.id];return r and r.gone end
local leave0=Town.leave
function Town.leave(t,n)local r=S.st and S.st.tl and S.st.tl[t.id]
local c=Town.scan(t)if r and not TL.forced and idle(c)then
local can=c.res-keepOf(t,r)if can<=0 then return end
if n>can then n=can end
end
return leave0(t,n)end
local function goneYear(t,r)local y,c=S.year(),Town.scan(t)if c.res>0 and hash(S.st.seed,t.id,y,8814)%7==0 then
r.died=(r.died or 0)+1
TL.forced=true;Town.leave(t,1);TL.forced=nil
S.st.outside=max(0,S.st.outside-1)end
local years=y-r.gone
local roll=hash(S.st.seed,t.id,y,8815)%100
local kind
if W.around(t,'f')>0 and stock(t,'w')>=20 then kind='sawmill'elseif W.around(t,'w')>0 and stock(t,'f')>=20 then kind='fishery'
elseif W.around(t,'p')>0 then kind='farm'else kind='workshop'end
local odds=2+(kind~='farm'and kind~='workshop'and 4 or 0)+(Town.rail(t)and 3 or 0)if years>=5 and roll<odds then
TL.allow=true
local i=Town.build(t,K.by[kind],true)for _=1,2 do Town.build(t,K.by.hut,true)end
TL.allow=nil
if i then
Town.settle(t,8+hash(S.st.seed,t.id,y,8816)%6)r.gone,r.who,r.razed=nil,nil,nil
news(DECK:get('revive'),t,Town.pair(t),S.lower(S.T(K.list[K.by[kind]].name)))end
return
end
if years>=20 and y>=1920 and not r.razed and roll>=95 then
local h=S.st.hero
for i=1,#t.plots do
local p=t.plots[i]if p>0 and Town.stageOf(p)==2 and Town.ownerOf(p)~=2 then t.plots[i]=0 end
end
Town.touch(t)r.razed=y
news(DECK:get('raze'),t,Town.pair(t))end
end
local caps,capsOf={},nil
local function dropCaps()caps,capsOf={},nil end
S.on('begin',dropCaps);S.on('load',dropCaps)
function TL.capital(t)if capsOf~=S.st then caps,capsOf={},S.st end
local nat=t.nat or 1
local c=caps[nat]if c==nil then
c=false
for _,x in ipairs(S.st.towns)do if x.cap and(x.nat or 1)==nat then c=x end end
caps[nat]=c
end
return c or nil
end
function TL.people(t)local r=rec(t)
if not r.np or r.npy~=S.year()then
local n,nat=0,t.nat or 1
for _,x in ipairs(S.st.towns)do if(x.nat or 1)==nat then n=n+Town.pop(x)end end
r.np,r.npy=n,S.year()end
return r.np
end
function TL.market(t)local r=rec(t)local m=S.st.day//28
if r.mm==m then return r.mr,r.mk and S.st.towns[r.mk],r.mkm,r.mrl end
local pop,best,bkm,brail=Town.pop(t),nil,0,false
for _,road in ipairs(W.roadsOf(t.id))do
local o=S.st.towns[road[1]==t.id and road[2]or road[1]]local op=Town.pop(o)if op>pop and(not best or op*100//(road[3]+20)>Town.pop(best)*100//(bkm+20))then best,bkm,brail=o,road[3],road[4]==1 end
end
local reach
if not best then
reach=#W.roadsOf(t.id)==0 and 40 or(Town.rail(t)or t.cap)and 100 or 94
elseif brail then reach=96
else
reach=clamp(92-bkm//4+(S.year()>=1928 and 4 or 0),50,92)local mo=S.month()if mo==3 or mo==4 then reach=reach-15 end
end
r.mm,r.mr,r.mk,r.mkm,r.mrl=m,reach,best and best.id or nil,bkm,brail
return reach,best,bkm,brail
end
local LG,LGst={},nil
S.on('begin',function()LG,LGst={},nil end);S.on('load',function()LG,LGst={},nil end)local function watched(id)local st=S.st
if LGst~=st then LG,LGst={},st end
local h=st and st.hero
local of=st and st.civ and st.civ.of
return h and(h.town==id or of and of.c==id)end
local pay0=S.pay
function S.pay(from,to,sum,why)pay0(from,to,sum,why)if not S.st then return end
for side=1,2 do
local a=side==1 and from or to
if type(a)=='table'and a[2]=='gov'and watched(a[1])then
local r=LG[a[1]]if not r then r={};LG[a[1]]=r end
do
local lg=r.lg
if not lg then lg={};r.lg=lg end
local key=(side==1 and'-'or'+')..why
local c=(lg[key..'_c']or 0)+sum
lg[key]=(lg[key]or 0)+c//100
lg[key..'_c']=c%100
end
end
end
end
local week0=Town.week
function Town.week(t,gen)if not gen then
if watched(t.id)then local r=LG[t.id]or{};LG[t.id]=r;r.lw,r.lg=r.lg,{}else LG[t.id]=nil end
end
return week0(t,gen)end
local WHY=S.data(13897,0,14,{project=1,tax=2,wages=3,upkeep=4,state=5,subsidy=6,remit=7,services=8,land=9,fine=10,build=11,repair=12,loan=13,rules=14})
function TL.ledger(b,t)watched(t.id)local r=LG[t.id]local lw=r and r.lw
if not lw then b[#b+1]={'s',L(-7325)};return end
b[#b+1]={'h',L(-7326)}
local inn,out=0,0
for _,sign in ipairs{'+','-'}do
for key,v in pairs(lw)do
if key:sub(1,1)==sign and not key:find('_c',1,true)and v>0 then
local w=WHY:get(key:sub(2))b[#b+1]={'r',(sign=='+'and'+ 'or'- ')..(w and S.T(w)or key:sub(2)),S.money(v*100)}if sign=='+'then inn=inn+v else out=out+v end
end
end
end
b[#b+1]={'r',L(-5119),(inn>=out and'+'or'-')..S.money((inn>=out and inn-out or out-inn)*100)}end
S.on('week',function()local st=S.st
if not st or not st.towns then return end
local h=st.hero
for _,t in ipairs(st.towns)do
local r=rec(t)sickWeek(t,r,h)
goneWeek(t,r)end
local t=st.towns[h and h.town or 0]if t then crimeWeek(t,h)end
end)S.on('year',function()local st=S.st
if not st or not st.towns then return end
for _,t in ipairs(st.towns)do
local r=rec(t)drain(t,r)if r.gone then goneYear(t,r)end
if(t.red or 0)>=26 then
local pick
for i=#t.plots,1,-1 do
local k,p=Town.at(t,i)if not pick and k and k.cat=='prod'and Town.stageOf(p)==0 and Town.ownerOf(p)~=2 and not((k.tags or''):find('food',1,true)and#Town.find(t,'food')<2)then pick=i end
end
if pick then
local _,mk=TL.market(t)news({'1oV','1oV'},t,Town.pair(t),Town.at(t,pick).name,
mk and S.F(L(-7328),Town.name(mk))or'')Town.close(t,pick,'bust')end
end
t.red=0
sickYear(t,r)taxYear(t)end
end)local function season(t)local m=S.month()local pc=S.winter()and 125 or(m>=8 and m<=10)and 85 or 100
local r=S.st.tl and S.st.tl[t.id]if r and r.sick then pc=pc+20 end
return pc
end
for _,id in ipairs{'buy_food','meal'}do
local a=A.by[id]if a then
local base=a.cost
a.cost=function(t,i)local c=type(base)=='function'and base(t,i)or base;return c*season(t or Hero.town())//100 end
end
end
local function deserted(t,i)local p=t.plots[i]return p and p>0 and Town.stageOf(p)==2 and Town.ownerOf(p)~=2
end
local function caught(t,i,night)if TL.gone(t)then return false end
local h=S.st.hero
local sc=scales(t)local safe=sc and sc.safe or 5
if S.rnd(100)>clamp(safe*5+(night and-10 or 0),4,45)then return false end
local fine=min(h.cash,300+safe*120)local own=Town.ownerOf(t.plots[i])
if fine>0 then S.pay('hero',{t.id,own==1 and'gov'or'biz'},fine,'fine')end
return S.F(S.T(DECK:get('caught')[own==1 and 1 or 2]),S.money(fine))end
local function act(id,name,def)def.id,def.cat,def.name=id,'ruin',name
def.mins,def.cost,def.tire=def.mins or 0,0,def.tire or 0
def.from,def.to=def.from or 0,def.to or S.DAY+1
A.by[id]=def
return def
end
local function where(t,i)return S.lower(S.T(Town.at(t,i).name))end
act('ruin_look',{'1oX','1oX'},{mins=120,tire=15,from=60,to=780,
test=function(h,t,_,i)if not deserted(t,i)then return L(-7330)end
if h.did['ruin'..t.id..':'..i]==S.st.day then return L(-7331)end
end,run=function(h,t,_,i)
h.did['ruin'..t.id..':'..i]=S.st.day
local no=caught(t,i)if no then return no end
local r=rec(t)local seen=(r.ex or''):find(','..i..',',1,true)if not seen then r.ex=(r.ex or',')..i..',';if#r.ex>200 then r.ex=','..i..','end end
local gone,ruin=TL.gone(t),Town.condOf(t.plots[i])==0
local list,sum=DECK:get('find'),0
local w={}for k,e in ipairs(list)do
local n=gone and e[2]or e[3]if seen and(e[1]=='coin'or e[1]=='tins'or e[1]=='letters')then n=0 end
if ruin and e[1]=='hurt'then n=n*2 end
w[k]=n;sum=sum+n
end
local roll,k=S.rnd(sum),1
while roll>w[k]do roll=roll-w[k];k=k+1 end
local e,arg=list[k],''local what=e[1]if what=='coin'then
local n=(gone and 400 or 150)+S.rnd(gone and 1600 or 500)S.pay('world','hero',n,'find');arg=S.money(n)elseif what=='tins'then h.stock=min(21,h.stock+3)elseif what=='letters'then Hero.fx({mood=5});arg=(r.gone or S.year())-5-S.rnd(30)
elseif what=='photo'then Hero.fx({mood=2})elseif what=='hurt'then Hero.fx({health=k==8 and-8 or-14,mood=-3},'ruin')elseif what=='tramp'then Hero.fx({mood=-1})end
return S.F(S.T(e[4]),Town.at(t,i).name and S.T(Town.at(t,i).name)or'',arg)end})act('ruin_sleep',{'1oa','1oa'},{
test=function(h,t,_,i)if not deserted(t,i)then return L(-7330)end end,run=function(h,t,_,i)local no=caught(t,i,true)if no then Hero.night('street');return no..' '..L(-7333)end
local name=where(t,i)Hero.night('ruin')h.energy=min(h.energy,S.winter()and 55 or 75)Hero.fx({mood=-3,health=S.winter()and-2 or 0},'cold')return S.F(S.T(DECK:get('night')[S.winter()and 2 or 1]),name)end})act('ruin_folk',{'1oc','1oc'},{mins=90,from=180,to=780,
test=function(h,t)local r=S.st.tl and S.st.tl[t.id]if not(r and r.gone and r.who)then return L(-7335)end
if(r.vis or-99)>S.st.day-7 then return L(-7336)end
end,run=function(h,t)local r=rec(t)r.vis=S.st.day
local ids={}for n in r.who:gmatch('%d+')do ids[#ids+1]=tonumber(n)end
local k=ids[S.st.day//7%#ids+1]Hero.fx({mood=6})if k==4 or k==2 then h.stock=min(21,h.stock+1)end
return S.T(DECK:get('folk')[k][2])end})
local function press(a,i,after)local no=A.can(a,nil,i)return{'b',S.T(a.name),function()local ok=A.run(a,nil,i)if S.st.hero.dead then S.forget();U.home('dead')elseif ok and a.id=='ruin_sleep'then S.save();U.home('hero')end
end,nil,no}end
local function lines(b,t)
local r=S.st.tl and S.st.tl[t.id]if r and r.gone then
b[#b+1]={'note',S.F(L(-7337),r.gone)..(r.razed and L(-7338)or'')}
if r.who then
local names={}for n in r.who:gmatch('%d+')do names[#names+1]=S.T(DECK:get('folk')[tonumber(n)][1])end
b[#b+1]={'s',L(-7339)..table.concat(names,L(-7340))..'.'}b[#b+1]=press(A.by.ruin_folk)end
b[#b+1]={'s',L(-7341)}
end
if r and r.sick then b[#b+1]={'note',S.F(L(-7342),S.lower(S.T(DECK:get('sick')[r.sk][1])))}end
b[#b+1]={'r',L(-7343),TL.tax(t)..'%'}
local cap=TL.capital(t)if cap and TL.ntax then b[#b+1]={'r',L(-7344),TL.ntax(t)..'%'}end
if Town.scan(t).prod>0 then
local reach,mk,km,rail=TL.market(t)b[#b+1]={'s',not mk and(reach<50 and L(-7345)or L(-7346))
or S.F(rail and L(-7347)or reach>=75 and L(-7348)
or L(-7349),Town.name(mk),km)}if S.month()==3 or S.month()==4 then if mk and not rail and not(S.State and S.State.has(t,'mud'))then b[#b+1]={'s',L(-7350)}end end
end
local p=Town.pull(t)b[#b+1]={'s',p>=110 and L(-7351)or p<=80 and L(-7352)or L(-7353)}
if TL.lean(t)>=1 then b[#b+1]={'s',TL.lean(t)==2 and L(-7354)or L(-7355)}end
for _,id in ipairs{'mine','sawmill','fishery'}do
if Town.count(t,id)>0 or S.st.tl and S.st.tl[t.id]and S.st.tl[t.id][KEY[id]]and TL.dry(t,id)then
local d=DECK:get('res')[KEY[id]]b[#b+1]={'r',S.T(d[2]),TL.left(t,id)}end
end
local pc=season(t)if pc~=100 then b[#b+1]={'s',pc>100 and L(-7356)or L(-7357)}end
end
local city0=U.screens.city
U.screens.city=function()local b=city0()lines(b,Hero.town())TL.ledger(b,Hero.town())return b
end
U.spotMore[#U.spotMore+1]=function(b,t,i)local k=Town.at(t,i)if deserted(t,i)then
b[#b+1]={'s',TL.gone(t)and L(-7358)
or Town.ownerOf(t.plots[i])==1 and L(-7359)or L(-7360)}
b[#b+1]=press(A.by.ruin_look,i)b[#b+1]=press(A.by.ruin_sleep,i)end
local left=k and TL.left(t,k.id)if left then b[#b+1]={'r',S.T(DECK:get('res')[KEY[k.id]][2]),left}end
end
local PAST=S.data(13911,0,8,{why=1,w=2,s=3,c=4,h=5,f=6,t=7,n=8})local function nations()local n,seen={},{}for _,t in ipairs(S.st.towns)do local k=W.natOf(t);if not seen[k]then seen[k]=true;n[#n+1]=k end end
if#n<2 then n[#n+1]=n[1]%#W.NATIONS+1 end
return n
end
local function makePast()local st=S.st
if not st or st.past then return end
local seed,y0,nat,out=st.seed,st.y0,nations(),{}local y=y0-50
while y<y0-1 do
local r=hash(seed,y,7101)local kind=({'w','s','c','h','f','w','s'})[r%7+1]local a,b=nat[r//7%#nat+1],nat[r//70%#nat+1]if a==b then b=nat[(r//70+1)%#nat+1]end
local sick,why=DECK:get('sick'),r//700%5+1
if kind=='s'then
why=nil
for k,e in ipairs(sick)do if e[4]<=y and y<=e[5]and(not why or r%2==0)then why=k end end
if not why then kind='h'end
end
if kind=='f'then b=hash(seed,y,7102)%#st.towns+1 end
out[#out+1]=y..' '..kind..' '..a..' '..b..' '..(why or 1)..' '..(2+r//3500%4)
y=y+4+r//5%9
end
st.past=out
end
S.on('begin',makePast)U.journalTabs=U.journalTabs or{}U.journalTabs[#U.journalTabs+1]={{'1pD','1pD'},function(b)local st=S.st
makePast()b[#b+1]={'note',S.T(PAST:get('n'))}for i=#(st.past or{}),1,-1 do
local y,k,a,c,why,len=st.past[i]:match('(%d+) (%a) (%d+) (%d+) (%d+) (%d+)')
a,c,why=tonumber(a),tonumber(c),tonumber(why)local s
if k=='w'then s=S.F(S.T(PAST:get('w')),W.natName(a),W.natName(c),S.T(PAST:get('why')[why]),len)elseif k=='s'then s=S.F(S.T(PAST:get('s')),S.T(DECK:get('sick')[why][1]),W.natName(a))elseif k=='f'then s=S.F(S.T(PAST:get('f')),Town.name(st.towns[c]or st.towns[1]))
else s=S.F(S.T(PAST:get(k)),W.natName(a))end
b[#b+1]={'s',y..'. '..s}end
end}end
do
local S=Sim
local L,U,Hero,Town,W,Scene=S.L,S.U,S.Hero,S.Town,S.W,S.Scene
local T,F,clamp,max,min,rnd=S.T,S.F,S.clamp,math.max,math.min,S.rnd
local RATE=S.Story and S.Story.RATE or 40
local scr=U.screens
local function hero()return S.st.hero end
local function pct(n)return rnd(100)<=n end
local q=Hero.q
local D=S.data(13919,0,30,{rank=1,part=2,med=3,ends=4,maim=5,kind=6,foe=7,style=8,inst=9,songk=10,names=11,ta=12,tb=13,hall=14,good=15,bad=16,maimed=17,pension_first=18,army_call=19,draft=20,patrol=21,ring_fix=22,bd_fight=23,bd_fan=24,bd_crit=25,bd_lost=26,bd_radio=27,bd_twin=28,bd_offer=29,bd_yard=30})local function my()local st=S.st
local m=st.mil
if not m then m={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};st.mil=m end
return m
end
local function front()local st=S.st
local m=st and st.mil
local f=m and m.f
return f and f.war and st.hero and not st.hero.dead and f or nil
end
local function fame(id,n)S.Self.fame(id,n)end
local function tell(pair,...)if S.Press then S.Press.note('life',pair,0,...)else S.news(pair,0,...)end end
local function give(acct,sum,why)if acct~='world'then sum=min(sum,max(0,S.st.towns[acct[1]][acct[2]]))end
if sum>0 then S.pay(acct,'hero',sum,why)end
return sum
end
local function take(acct,sum,why)sum=min(sum,max(0,hero().cash))if sum>0 then S.pay('hero',acct,sum,why)end
return sum
end
local function gov(nat)nat=nat or W.natOf(Hero.town())for id,t in ipairs(S.st.towns)do if t.cap and(t.nat or 1)==nat then return{id,'gov'}end end
return{1,'gov'}end
local function crime(kind)if S.Law then S.Law.crime(kind,hero().town,0);return true end end
local function cant(mins,energy)if S.st.min+mins>S.DAY then return L(-466)end
if energy and hero().energy<energy+5 then return L(-7577)end
end
local function use(mins,energy)S.st.min=S.st.min+mins
if energy then Hero.fx({energy=-energy})end
end
local function game(id,a,done)local G=S.Games and S.Games[id]if G then return G(a,done)end
done(clamp(a.base+rnd(41)-21,0,100))end
local function odds(base)return base>=66 and L(-7578)or base>=52 and L(-7579)or base>=40 and L(-4276)or L(-4965)
end
local function oval(g,x,y,a,b)local c=a*2//3
g:polyline({x-a,y,x-c,y-b,x+c,y-b,x+a,y,x+c,y+b,x-c,y+b,x-a,y})end
local function addPop(b,id,n)local v=clamp((b.pop[id]or 0)+n,0,1000)b.pop[id]=v>0 and v or nil
end
local function moods(b,n)for _,m in ipairs(b.m)do m.h=clamp(m.h+n,0,100)end end
local function fx(t)local h=hero()local id=h.town
S.Self.apply(t,{as={cash='_',pop='_',band='_',muz='_'}})if t.cash then
if t.cash>0 then give({id,'folk'},t.cash*RATE,'scene')else take({id,'biz'},-t.cash*RATE,'scene')end
end
local b=S.st.band
if b then
if t.pop then for k in pairs(b.pop)do addPop(b,k,t.pop*10)end;addPop(b,id,t.pop*10)end
if t.band then moods(b,t.band);b.tie=clamp(b.tie+t.band//2,0,100)end
if t.muz then b.sk=min(100,b.sk+t.muz)end
end
end
local Maim={}S.Maim=Maim
local BP=S.BodyParts
local KIND={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local function trPair(k)local m=KIND[k]or k=='eye'and{'eyes',2}if m then return BP.PARTS_WORD(m[1],m[2])end
local d=D:get('maim')[k]return d and d[1]or S.Story and S.Story.TRAITS[k]and S.Story.TRAITS[k][1]or{k,k}end
local function has(k)local h=hero()if k=='eye'then return BP.get(h,'eyes')==2 and 1 or nil end
local m=KIND[k]if not m then local t=h.traits;return t and t[k]or nil end
if BP.get(h,m[1])~=m[2]then return nil end
return h.aid and h.aid[m[1]]and 2 or 1
end
Maim.has=has
function Maim.any()return BP.marked(hero())end
function Maim.unfit(tier)local h=hero()if tier<3 then local no=BP.able(h,'see');if no then return no end end
if tier==1 then local no=BP.able(h,'heavy');if no then return no end end
end
local push
function Maim.give(k,war,why)local h,m=hero(),my()local t=h.traits
if not t then t={};h.traits=t end
local done
if k=='eye'then
local e=BP.get(h,'eyes')if e>=3 then return end
done=BP.set(h,'eyes',e>=2 and 3 or 2)
if e>=2 then k='blind'end
elseif KIND[k]then done=BP.set(h,KIND[k][1],KIND[k][2])elseif not t[k]then t[k]=true;done=true end
if not done then return end
Hero.fx({health=-min(15,max(0,h.health-8)),mood=-25},war and'war'or'ill')if war then m.pen=max(m.pen or 0,Town.wage(Hero.town(),420)*35//100)end
local part=KIND[k]and KIND[k][1]or k=='eye'and'eyes'if part then tell({'1sS','1sS'},BP.name(part),BP.word(h,part),why and(T(why)..' ')or'')else tell({'1sT','1sT'},S.Story and S.Story.TRAITS[k]and S.Story.TRAITS[k][1]or{k,k})end
if h.job and Hero.unfit(h.job.tier,S.st.towns[h.job.town],h.job.plot)then Hero.lose({'1sU','1sU'})end
if war and not front()then push('maimed',{tr=k})end
return k
end
local function hurt(kind,n)if S.Body and S.Body.hurt then return S.Body.hurt(kind)end
Hero.fx({health=-min(n,max(0,hero().health-6))},'war')end
local oldUnfit=Hero.unfit
function Hero.unfit(tier,t,plot)return Maim.unfit(tier)or oldUnfit(tier,t,plot)end
Hero.CAUSE.war={'1sV','1sV'}local function aid(t,k)local h,m=hero(),my()local price=Town.wage(t,420)*(k=='blind'and 16 or 8)//5
local free=k~='blind'and m.vet
local label=(k=='arm'and L(-7584)or k=='leg'and L(-7585)or L(-7586))..(free and L(-7587)or S.money(price))
local no=cant(k=='blind'and 300 or 180)or not free and h.cash<price and F(L(-1460),S.money(price))return{'b',label,function()use(k=='blind'and 300 or 180)if free then local a=gov();price=min(price,max(0,S.st.towns[a[1]].gov));if a[1]~=t.id then S.pay(a,{t.id,'gov'},price,'care')end
else S.pay('hero',{t.id,'gov'},price,'care')end
if k=='blind'then
if pct(S.year()>=1970 and 93 or 75)then
m.cat=nil
BP.set(h,'eyes',1,true)tell({'1sa','1sa'})S.note(L(-7589))
else S.note(L(-7590))end
return
end
BP.give(h,KIND[k][1])S.note(k=='arm'and L(-7591)
or L(-7592))end,nil,no or nil}end
local PAY={420,560,900,1400,1900}local function rank(r)return D:get('rank')[r]end
local function war()
local st,m=S.st,my()local ev=S.Press and S.Press.active('war',st.hero.town)if not ev then return end
local w=m.w
if not w or w.at~=ev.at or w.d0~=ev.left+st.day//7 then
local nn=st.nn or 1
local a=W.natOf(st.towns[ev.at]or Hero.town())w={at=ev.at,d0=ev.left+st.day//7,a=a,b=nn>1 and(a+S.hash(st.seed,ev.at,st.day,89)%(nn-1))%nn+1 or 0,tilt=0}
m.w=w
end
return w
end
local function atWar(nat)local w=war()return w and(w.b==0 or w.a==nat or w.b==nat)and w or nil
end
local function enlist(toWar)local h,m=hero(),my()local w=toWar and war()if w then w.called=true end
if m.f then
if toWar and not m.f.war then m.f.war,m.f.n,m.f.sum,m.f.q,m.f.at,m.f.pro=true,1,0,rnd(3),S.st.day+21,true end
return L(-7593)end
if h.mayor then return L(-7594)end
if h.jail then return L(-7595)end
local age=Hero.age()if age<18 then if w then w.called=nil end;return L(-7596)end
if age>50 then return L(-1715)end
if BP.able(h,'army')then
return L(-7597)..L(-7598)..L(-7599)end
local j=h.job
if j then
local t=S.st.towns[j.town]
if j.due>0 then S.pay({t.id,Town.at(t,j.plot).pub and'gov'or'biz'},'hero',j.due,'wages');j.due=0 end
h.job=nil
end
m.f={r=m.mil or h.edu>=3 and 3 or 1,n=1,sum=0,q=rnd(3),at=S.st.day+21,job=toWar and j or nil,nat=W.natOf(Hero.town()),town=h.town,war=toWar or nil}
h.army=true
tell(toWar and{'1sm','1sm'}or{'1sn','1sn'})if toWar then U.home('front')end
return L(-7593)
end
local function leave()my().f=nil;hero().army=nil end
local function die()local h=hero()h.health,h.hurt=0,{war=100}Hero.die()S.forget();U.home('dead')end
local function fought(score)local h,m=hero(),my()local f=m.f
if not f then return end
local cmd=f.r>=4
local stars=score>=78 and 3 or score>=52 and 2 or score>=28 and 1 or 0
local hit=cmd and 0 or stars==0 and 3 or stars==1 and rnd(2)or stars==2 and rnd(2)-1 or 0
local out={T(D:get('ends')[(cmd and 5 or 1)+stars])}f.sum,f.n,f.q,f.at=f.sum+stars,f.n+1,rnd(3),S.st.day+21
m.dr=min(100,m.dr+5+stars*2)Hero.fx({mood=-8})if not cmd then
Hero.fx({health=-min(hit*14,max(0,h.health-12))},'war')
if hit>=3 and pct(S.year()<1943 and 14 or 9)then
tell({'1so','1so'})return die()end
if pct(hit>=3 and 55 or hit==2 and 14 or hit==1 and 3 or 0)then
local k=Maim.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[rnd(10)],true)
if k then out[#out+1]=L(-7603)..' '..T(trPair(k))..L(-7604);f.home=true end
elseif hit>=3 then
out[#out+1]=L(-7605)
hurt(rnd(2)==1 and'cut'or'ribs',0)end
if stars>0 and hit<2 and pct(20)then f.med=max(f.med or 0,2)end
if hit>=3 and not f.home and rnd(2)==1 then f.home=true end
elseif stars==0 and pct(5)then
tell({'1ss','1ss'})return die()
end
if stars==3 then f.med=max(f.med or 0,cmd and 3 or 1)end
if stars>=2 and f.r~=3 and f.r~=5 and pct(stars==3 and 75 or 35)then
f.r=f.r+1
out[#out+1]=L(-7607)..T(rank(f.r))..'.'elseif stars==3 and f.r==3 and h.edu>=2 and rnd(3)==1 then
f.r=4
out[#out+1]=L(-7608)end
if f.n>3 or f.home then f.over=true end
local w=m.w
if w then w.tilt=clamp(w.tilt+(stars*2-3)*(cmd and 6 or 2)*(f.nat==w.a and 1 or-1),-60,60)end
S.save()S.note(table.concat(out,' '))
end
local function battle()local m=my()local f=m.f
local cmd=f.r>=4
local lv=clamp(f.n-(m.dr>=45 and 1 or 0),1,3)game(cmd and'command'or'soldier',{id='front',lv=lv,hard=true,base=56+(cmd and q(4)*8 or q(3)*5+q(6)*4+q(2)*2)+m.dr//5-lv*6},fought)end
local function home()
local h,m=hero(),my()local f=m.f
m.mil=max(m.mil or 0,f.r)give(gov(f.nat),(30+f.r*15)*RATE,'army')m.vet={y=S.year(),m=f.med or m.vet and m.vet.m or 0}if f.med then
m.dr=min(100,m.dr+4)fame(h.town,f.med*5)tell({'1sv','1sv'},rank(f.r),D:get('med')[f.med])
else tell({'1sw','1sw'},rank(f.r))end
local j=f.job
local t=j and S.st.towns[j.town]local note
if f.pro and not f.home and not Maim.any()then
f.war,f.over,f.med=nil,nil,nil
note=L(-7611)
else
leave()if f.pro then note=L(-7612)end
if j and j.town==h.town and Town.isOpen(t,j.plot)and not Hero.unfit(j.tier,t,j.plot)then
j.miss=0;h.job=j
note=L(-7613)end
end
if m.w then m.w.called=true end
if m.pen and not m.seen1 then
for _,k in ipairs{'blind','leg','arm','eye'}do if has(k)then m.seen1=true;push('maimed',{tr=k});break end end
end
S.save()U.home('hero')
if note then S.note(note)end
end
local function desert()local h,m=hero(),my()local war=m.f.war
leave()m.mil=nil
tell({'1s+','1s+'})U.home('hero')if not war then
fame(h.town,-4)return S.note(L(-7508))
end
if pct(48+q(3)*6+q(6)*4)then
fame(h.town,-10)S.note(L(-7615))
else
if not crime('desert')then fame(h.town,-20);h.traits=h.traits or{};h.traits.record=true end
S.note(L(-7616))end
end
local function drilled(score)local m=my()local f=m.f
m.dr=min(100,m.dr+1+score//34)
local s=score>=70 and L(-7617)or score>=35 and L(-7618)
or L(-7619)if f and score>=60 and f.r<3 and m.dr>=f.r*30 and pct(15)then
f.r=f.r+1
s=s..' '..L(-7607)..T(rank(f.r))..'.'
end
S.note(s..' '..L(-7620)..m.dr..'.')end
local function trench(g,x,y,w,h)local z=y+h-28
g:polyline({x,y+62,x+82,y+48,x+172,y+56,x+272,y+44,x+372,y+54,x+w,y+46})for k=0,2 do for e=0,3 do oval(g,x+316+k*44+e*5,y+38-e*9-k*3,5+e*2,4+e)end end
g:polyline({x+112,y+22,x+120,y+14,x+128,y+20,x+136,y+14,x+144,y+22})
for k=0,3 do
local a=x+246+k*52
g:line(a,z-52,a+20,z-92);g:line(a+20,z-52,a,z-92);g:line(a-8,z-66,a+52,z-76);g:line(a-8,z-80,a+52,z-64)end
for r=0,2 do for k=0,6 do oval(g,x+240+k*30+r%2*14,z-9-r*17,15,8)end end
g:polyline({x+10,z-48,x+56,z-84,x+102,z-48});g:rect(x+30,z-48,52,48);U.fill(x+52,z-78,8,78)
for k=0,1 do
local a,b=x+136+k*52,z-22-k*4
g:polyline({a-14,b,a-12,b-10,a-5,b-16,a+5,b-16,a+12,b-10,a+14,b,a-14,b})g:rect(a-7,b,15,10);g:polyline({a-16,z,a-14,b+14,a-7,b+10,a+8,b+10,a+15,b+14,a+17,z})end
for e=0,2 do g:line(x,z+e,x+w,z+e)end
for k=1,22 do g:line(x+k*20,z+5,x+k*20-12,z+26)end
end
scr.front=function(ask)local h,m=hero(),my()local f=m.f
if not f then return{{'h',L(-7621)},{'t',L(-7622)}}end
if ask then
return{{'h',f.war and L(-7623)or L(-7624)},
{'t',f.war and L(-7625)
or L(-7626)},{'b',f.war and L(-7627)or L(-7628),desert},{'b',L(-1288),function()U.back()end}}end
local b={{'h',f.war and L(-7629)or L(-7621)},
{'s',L(-7630)..T(rank(f.r))..(f.war and L(-7631)..f.n-1 ..L(-7632)or L(-7633)..S.money(Town.wage(Hero.town(),PAY[f.r]))..L(-817))},{'img',190,trench}}if not f.war then
b[#b+1]={'t',L(-7634)}b[#b+1]={'s',L(-7635)..h.health..L(-7636)..m.dr}
b[#b+1]={'b',L(-7637),function()use(180,20);h.did.drill=S.st.day
game('drill',{base=45+q(1)*5+q(2)*5+m.dr//4},drilled)end,nil,h.did.drill==S.st.day and L(-468)or h.town~=f.town and L(-7638)or cant(180,20)or nil}
b[#b+1]={'b',L(-7507),function()U.go('front',true)end}return b
end
if f.over then
b[#b+1]={'t',f.home and L(-7639)
or L(-7640)}if f.med then b[#b+1]={'t',L(-7641)..T(D:get('med')[f.med])..'.'}end
b[#b+1]={'b',L(-7642),home}return b
end
local left=f.at-S.st.day
b[#b+1]={'t',T(D:get('part')[(f.n-1)*3+f.q])}b[#b+1]={'t',f.r>=4 and L(-7643)or L(-7644)}
b[#b+1]={'s',L(-7635)..h.health..L(-7636)..m.dr}b[#b+1]={'b',L(-7645),battle,nil,left>0 and F(L(-7646),left)or nil}
b[#b+1]={'b',L(-7647),function()U.go('front',true)end}return b
end
local oldGo=U.go
function U.go(name,arg)if front()and name~='front'and name~='scene'and name~='menu'and not U.bare[name]then
local top=U.stack[#U.stack]
if top and top[1]=='front'then return end
name,arg='front',nil
end
return oldGo(name,arg)end
local oldLive=S.Day.live
function S.Day.live(n)local f=front()if not f then
oldLive(n)if front()then U.home('front')end
return
end
local st,h=S.st,S.st.hero
local d0=st.day
for _=1,n do
if st.day>=f.at or f.over or h.dead then break end
h.food,h.ill=100,nil
if h.health<45 then h.health=45 end
Hero.night('ward')end
if h.dead then S.forget();U.home('dead');return end
S.save()S.note(F(L(-7648),st.day-d0))end
local RK={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}
local function hallOf(t,k)for tag in RK[k][1]:gmatch('%S+')do if Town.has(t,tag)then return tag end end
end
local function prize(t,k,n)return max(3*RATE,Town.wage(t,420)//5*(80+n*45)//100*RK[k][3]//100*(100+q(5)*4)//100)end
local function ringBase(k,n)local r=RK[k]
return 58+q(1)*r[4]+q(2)*r[5]//2+q(3)*r[6]+my().dr//5-n*7-(k==3 and 3 or 0)end
local function ringCant(t,k)local h,m=hero(),my()if not hallOf(t,k)then return L(-7649)end
local d=5-(S.st.day-m.rlast)if d>0 then return L(-7650)..d..'.'end
if BP.able(hero(),'fight')then return L(-7651)end
if h.ill then return L(-7652)end
if h.health<45 then return L(-7653)end
if h.energy<35 then return L(-7654)end
return cant(120)
end
local function fight(t,k,stake)local h,m=hero(),my()local n=min(9,m.rr[k]+1)local pay,tag=prize(t,k,n),hallOf(t,k)game('fight',{kind=k,n=n,lv=2+n,base=ringBase(k,n)},function(score)local win,ko=score>=50,score>=82 or score<18
local folk={t.id,'folk'}
local s
use(120,22);m.rlast=S.st.day
if k<3 then fame(t.id,win and 3 or 1)end
m.dr=min(100,m.dr+(win and 3 or 1))local lost=min((100-score)*26//100*RK[k][2]//100,max(0,h.health-6))Hero.fx({health=-lost},'work')if win then
m.rw=m.rw+1;m.rr[k]=min(9,m.rr[k]+1)local got=give(k==3 and folk or{t.id,tag=='drink'and'biz'or'gov'},pay,'prize')+give(folk,stake,'bet')
m.rwon=m.rwon+got
Hero.fx({mood=12})s=(ko and L(-7655)or L(-7656))..L(-7657)..S.money(got)..'.'if n==9 and not m.rch[k]then
m.rch[k]=true
tell(k==3 and{'1tg','1tg'}or{'1th','1th'},D:get('kind')[k][1])s=s..L(-7660)end
else
m.rl=m.rl+1
if m.rr[k]>0 and rnd(2)==1 then m.rr[k]=m.rr[k]-1 end
take(folk,stake,'bet')local got=k<3 and give({t.id,tag=='drink'and'biz'or'gov'},pay*3//10,'prize')or 0
s=(ko and L(-7661)or L(-7662))..(got>0 and L(-7663)..S.money(got)..'.'or'')
if ko and pct(20+n*3+(k==3 and 20 or 0))then
hurt(({'ribs','head','arm'})[rnd(3)],8)s=s..' '..L(-7664)end
end
if lost>0 then s=s..L(-7665)..lost..'.'end
if k==3 and pct(10-q(6)*2)then
if not crime('fights')then take({t.id,'gov'},20*RATE,'fine')end
s=s..L(-7666)end
tell({'{1}, {2}: {3}.','{1}, {2}: {3}.'},D:get('kind')[k][1],D:get('foe')[n][1],win and{'1tp','1tp'}or{'1tq','1tq'})
S.save()S.note(s)end)end
local foes={}scr.ring=function()local h,m,t=hero(),my(),Hero.town()local b={{'h',L(-7669)},{'s',L(-7670)..m.rw..L(-7671)..m.rl..(m.rwon>0 and L(-7672)..S.money(m.rwon)or'')..L(-7636)..m.dr}}
for k=1,3 do
local n=min(9,m.rr[k]+1)local kd,foe,pay=D:get('kind')[k],D:get('foe')[n],prize(t,k,n)local who=foes[n*4+k]if not who then who={n=n,s=k+3,age=22+n*2};foes[n*4+k]=who end
b[#b+1]={'img',96,function(g,x,y)S.Face.who(g,x,y,0.72,who)U.bold(x+88,y+2,T(kd[1])..(m.rch[k]and L(-7673)or L(-7674)..n..L(-7675)),20)
for i,line in ipairs(U.wrap(T(kd[2]),16,356))do if i<3 then U.text(x+88,y+8+i*20,line,16)end end
U.text(x+88,y+70,T(foe[1])..L(-7676).. 2+n..L(-7677)..S.money(pay),16)end}local no=ringCant(t,k)if no then b[#b+1]={'s',no}else
b[#b+1]={'s',S.cap(T(foe[2]))..'. '..L(-7678)..odds(ringBase(k,n))..'.'}local row={'g',{L(-7679),function()fight(t,k,0)end}}local stake=min(h.cash,pay*2)if stake>=2*RATE then row[3]={L(-7680)..S.money(stake),function()fight(t,k,stake)end}end
b[#b+1]=row
end
end
b[#b+1]={'s',L(-7681)}return b
end
local tab,pick,ask=1,nil,nil
local function band()return S.st.band end
local function level(b)local s,n=b.sk*50,0
for _,m in ipairs(b.m)do n=n+m.sk end
if#b.m>0 then s=s+n*30//#b.m+b.tie*20 else s=s+b.sk*15 end
return clamp(s//1000,0,10)end
local function count(b)local a,all=0,0
for id,t in ipairs(S.st.towns)do
local p=Town.pop(t)local w=p<150 and 1 or p<1500 and 2 or 3
a,all=a+(b.pop[id]or 0)*w,all+w
end
b.f=all>0 and a//(all*10)or 0
return b.f
end
local function rankOf(f)return f>=60 and L(-7682)or f>=35 and L(-7683)or f>=15 and L(-7684)or f>=4 and L(-7685)or L(-7686)
end
local function title(s)return'«'..T(D:get('ta')[s.a])..' '..T(D:get('tb')[s.b])..'»'end
local function best(b)local top
for _,s in ipairs(b.songs)do if not top or s.q*10+s.h>top.q*10+top.h then top=s end end
return top
end
local function hallAt(t,hl)if hl[5]==''then return 0 end
for tag in hl[5]:gmatch('%S+')do if Town.has(t,tag)then return Town.find(t,tag)[1]end end
end
local function crowd(b,t,k,hl)local p=b.pop[t.id]or 0
local n=k==1 and hl[2]//2 or hl[2]*clamp(300+p*8//10-(k-2)*70,60,1000)//1000
if b.last[t.id]and S.st.day-b.last[t.id]<28 then n=n*45//100 end
return max(3,min(n,Town.pop(t)//4))end
local function playCant(b,t,k,hl)local h=hero()if#b.songs<2 then return L(-7687)end
if b.last[t.id]and S.st.day-b.last[t.id]<3 then return L(-7688)end
if(b.pop[t.id]or 0)<hl[6]*10 then return L(-7689)..hl[6]..L(-7690)..(b.pop[t.id]or 0)//10 ..'.'end
if h.cash<hl[3]*RATE then return L(-7691)..S.money(hl[3]*RATE)..'.'end
if S.st.min>780 then return L(-7692)end
return cant(180,26)end
local function play(b,t,k)local h=hero()local hl=D:get('hall')[k]local n,lv=crowd(b,t,k,hl),level(b)local top=best(b)game('gig',{hall=k,crowd=n,level=lv,base=34+lv*5+q(5)*3+(top and top.q or 0)},function(score)
local day,id=S.st.day,t.id
local old=b.last[id]and day-b.last[id]<28
take({id,hl[8]},hl[3]*RATE,'rent')local got=n*hl[4]*RATE//100*(k==1 and score*16//10 or 40+score*8//10)//100
local mine=give({id,'folk'},got*10//(10+#b.m*2),'concert')local up=score*(6+k*4)//10*(old and 3 or 10)//10*(1600-(b.pop[id]or 0))//1600-(score<30 and 40 or 0)
use(180,26)Hero.fx({mood=score*22//100-10})addPop(b,id,up)if up>0 then
for _,r in ipairs(W.roadsOf(id))do addPop(b,r[1]==id and r[2]or r[1],up*3//10)end
end
b.last[id],b.n,b.best=day,b.n+1,max(b.best,n)moods(b,score>50 and 6 or-4)b.sk=min(100,b.sk+2)for _,s in ipairs(b.songs)do s.h=min(100,s.h+s.q*score//100*hl[7]//2)end
if up>20 then fame(id,up//30)end
local s=(score>75 and L(-7693)or score>50 and L(-7694)or score>30 and L(-7695)or L(-7696))..'. '..T(D:get(score>50 and'good'or'bad')[rnd(5)])..' '..L(-7697)..n..L(-7698)..S.money(mine)..L(-7699)..(up>=0 and'+'or'')..up//10 ..L(-7700)..(b.pop[id]or 0)//10 ..'.'
b.tour[id]=day
local towns=0
for c,d in pairs(b.tour)do if day-d>70 then b.tour[c]=nil else towns=towns+1 end end
if towns>=5 then
b.tour={}local bonus=give('world',(20+count(b)*4)*RATE,'concert')for c in pairs(b.pop)do addPop(b,c,50)end
tell({'1uL','1uL'})
s=s..' '..L(-7702)..S.money(bonus)..L(-7703)end
count(b)tell({'1uO','1uO'},hl[1],n,'+'..S.money(mine))
S.save()S.note(s)end)end
local function rehearse(b)use(120,14);b.reh=S.st.day
b.sk=min(100,b.sk+(b.sk<50 and 2 or 1))b.tie=clamp(b.tie+5+rnd(4),0,100);moods(b,1)for _,m in ipairs(b.m)do if rnd(3)==1 then m.sk=min(100,m.sk+1)end end
S.note(#b.m==0 and L(-7705)or L(-7706)..b.tie..'.')
end
local function compose(b,k)local h=hero()use(180,18);b.wr=S.st.day
local s={a=rnd(10),b=rnd(12),k=k,h=0,q=clamp(3+b.sk//16+(q(4)+q(6))//2+math.abs(h.mood-55)//15+rnd(4)-3,1,10)}if#b.songs>=8 then
local w=1
for i,o in ipairs(b.songs)do if o.q<b.songs[w].q then w=i end end
table.remove(b.songs,w)end
b.songs[#b.songs+1]=s
b.sk=min(100,b.sk+1)S.note(title(s)..': '..(s.q>=9 and L(-7707)or s.q>=6 and L(-7708)or s.q>=4 and L(-7709)or L(-7710)))
end
local function recordCant(b,t)if S.year()<1900 then return L(-7711)end
if#b.songs<4 then return L(-7712)end
local d=120-(S.st.day-(b.rd or-200))if d>0 then return L(-7713)..d..'.'end
if hero().cash<60*RATE then return F(L(-7714),S.money(60*RATE))end
if Town.pop(t)<1500 then return L(-7715)end
end
local function record(b,t)local s,sum=best(b),0
S.pay('hero',{t.id,'biz'},60*RATE,'record');b.rd=S.st.day
for _,x in ipairs(b.songs)do sum=sum+x.q end
b.recs[#b.recs+1]={a=s.a,b=s.b,q=sum*5//#b.songs+level(b)*5,w=40}
if#b.recs>4 then table.remove(b.recs,1)end
tell({'1ua','1ua'})S.note(L(-7717)..title(s)..L(-7718))
end
local function people(b,t)local out,mo={},S.st.day//28
for k=1,3 do
local r=S.hash(S.st.seed,t.id*71+k*13,mo,31)local m={f=r%2==1,n=r//2%12+1,s=r//24%16+1,i=r//400%7+1,sk=15+r//2800%60,h=70,age=20+r//170000%30}local have
for _,o in ipairs(b.m)do if o.n==m.n and o.s==m.s and o.f==m.f then have=true end end
if not have then out[#out+1]=m end
end
return out
end
local function part(b,k)table.remove(b.m,k);b.tie=max(5,b.tie-10)end
local function stage(g,x,y,w,h)local b=band()local mid=x+w//2
g:rect(x,y,w,h);U.fill(x,y,w,4)for e=-1,1,2 do
local c=mid+e*(w//2)g:polyline({c,y+4,c-e*92,y+4,c-e*84,y+44,c-e*60,y+82,c-e*34,y+96,c-e*50,y+126,c,y+126})
for k=1,6 do g:polyline({c-e*k*13,y+16,c-e*k*10,y+50,c-e*k*5,y+94})end
end
for k=0,7 do
local a=x+k*w//8
g:polyline({a,y+4,a+7,y+16,a+w//16,y+23,a+w//8-7,y+16,a+w//8,y+4})end
g:line(x+76,y+110,x+w-76,y+110)for k=0,10 do g:line(x+86+k*28,y+110,x+44+k*36,y+126)end
g:rect(x+26,y+126,w-52,12)local n=1+(b and#b.m or 0)for k=1,n do
local px=mid+(2*k-n-1)*34-27
if k==(n+1)//2 then S.Face.hero(g,px,y+44,0.54)else S.Face.who(g,px,y+44,0.54,b.m[k>(n+1)//2 and k-1 or k])end
end
for k=0,12 do
local a=x+20+k*34
oval(g,a,y+h-16,9,8);g:polyline({a-14,y+h,a-12,y+h-5,a+12,y+h-5,a+14,y+h})
end
end
local function styleOk(i)local s=D:get('style')[i];return S.year()>=s[2]and S.year()<=s[3]end
scr.band=function()local h,b,t=hero(),band(),Hero.town()local day=S.st.day
if not b then
pick=pick or{n=1,s=1}return{{'h',L(-7719)},{'s',L(-7720)},{'img',176,stage},
{'t',L(-7721)},
{'b',L(-7722)..T(D:get('names')[pick.n]),function()pick.n=pick.n%10+1 end},{'b',L(-7723)..S.lower(T(D:get('style')[pick.s][1])),function()repeat pick.s=pick.s%8+1 until styleOk(pick.s)end},{'b',L(-7724),function()
S.st.band={nm=pick.n,st=pick.s,sk=8,m={},songs={},recs={},pop={},last={},tour={},tie=20,n=0,next=day+20,reh=-1,best=0,f=0}tell({'1uj','1uj'},D:get('names')[pick.n])pick=nil
end}}end
local here=b.pop[t.id]or 0
local out={{'h','«'..T(D:get('names')[b.nm])..'»'},{'s',rankOf(b.f)..L(-7726)..b.n},{'s',T(D:get('style')[b.st][1])..L(-7727)..b.sk..(#b.m>0 and L(-7728)..b.tie or'')},{'bar',L(-7729),b.f},
{'s',(b.roy or 0)>0 and L(-7730)..S.money(b.roy)..L(-1521)or L(-7731)}}out[#out+1]=U.tabs({L(-7732),L(-7733),L(-7734),L(-7735)},tab,function(k)tab,ask=k,nil end)
local function add(x)out[#out+1]=x end
if tab==1 then
add({'img',176,stage})add({'t',L(-7736)..here//10 ..L(-7737)..(b.last[t.id]and day-b.last[t.id]<28 and L(-7738)or L(-7739))})
for k=1,5 do
local hl=D:get('hall')[k]if hallAt(t,hl)then
local no=playCant(b,t,k,hl)add({'b',T(hl[1]),function()play(b,t,k)end,L(-7740)..crowd(b,t,k,hl)..(hl[3]>0 and L(-7741)..S.money(hl[3]*RATE)or''),no or nil})end
end
add({'b',L(-7742),function()rehearse(b)end,nil,b.reh==day and L(-7743)or cant(120,14)or nil})elseif tab==2 then
local roads=W.roadsOf(t.id)
if#roads==0 then add({'t',L(-7744)})end
for n,r in ipairs(roads)do
if n<=8 then
local id=r[1]==t.id and r[2]or r[1]local fresh=not b.last[id]or day-b.last[id]>=28
add({'b',Town.name(S.st.towns[id]),function()U.go('trip',id)end,L(-7745)..(b.pop[id]or 0)//10 ..(fresh and''or L(-7746))})end
end
elseif tab==3 then
if#b.songs==0 then add({'t',L(-7747)})
else
add({'img',#b.songs*30,function(g,x,y)local kinds=D:get('songk')for k,s in ipairs(b.songs)do
local yy=y+(k-1)*30
U.text(x,yy+2,title(s)..', '..T(kinds[s.k]),16)for i=1,10 do if i<=s.q then U.fill(x+316+i*13,yy+4,9,12)else g:rect(x+316+i*13,yy+4,9,12)end end
end
end})end
local wait=b.wr and 6-(day-b.wr)or 0
local no=wait>0 and L(-7748)..wait..'.'or cant(180,18)if no then add({'s',no})else
local row={'g'}for k=1,3 do row[k+1]={L(-7749)..T(D:get('songk')[k]),function()compose(b,k)end}end
add(row)end
add({'b',F(L(-7750),S.money(60*RATE)),function()record(b,t)end,nil,recordCant(b,t)})add({'s',L(-7751)})
else
local inst=D:get('inst')local function row(m,label,fn)add({'img',64,function(g,x,y)S.Face.who(g,x,y,0.5,m)U.bold(x+66,y+6,S.People.name(m),20)U.text(x+66,y+32,T(inst[m.i])..' '..m.sk..L(-7752)..(fn and''or L(-7753)..m.h),16)
end})add({'b',label,fn})end
for k,m in ipairs(b.m)do
add({'img',64,function(g,x,y)S.Face.who(g,x,y,0.5,m)U.bold(x+66,y+6,S.People.name(m),20)U.text(x+66,y+32,T(inst[m.i])..' '..m.sk..L(-7753)..m.h,16)U.btn(x+336,y+8,112,44,L(-7754),function()
U.ask(L(-7755),S.People.name(m)..L(-7756),L(-7754),function()part(b,k);moods(b,-6)end)end)end})end
if#b.m<4 then
local l=people(b,t)
add({'s',#l>0 and L(-7757)or L(-7758)})for _,m in ipairs(l)do
add({'img',64,function(g,x,y)S.Face.who(g,x,y,0.5,m)
U.bold(x+66,y+6,S.People.name(m),20)U.text(x+66,y+32,T(inst[m.i])..L(-7759)..m.sk..L(-7752),16)U.btn(x+336,y+8,112,44,L(-7760),function()if m.sk>35+b.f and m.sk>b.sk+25 then return S.note(L(-7761))end
b.m[#b.m+1]=m;b.tie=max(5,b.tie-12)S.note(S.People.name(m)..L(-7762))end)end})end
else add({'s',L(-7763)})end
end
return out
end
local BD={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local function page(a)return D:get(a.k or'draft')end
local function say(v,a)local s=T(v)if s:find('[{$]')then
local who=a.m
local n=who and S.People.name(who)or a.tr and S.cap(T(trPair(a.tr)))..L(-7604)or a.c and S.money(a.c)or''
s=s:gsub('{n}',n):gsub('{([^{}|]*)|([^{}|]*)}',function(x,y)return who and who.f and y or x end)s=s:gsub('%$(%d+)',function(d)return S.money(tonumber(d)*RATE)end)end
return s
end
local SP={go=function()return enlist(true)end,quit=function()leave();my().mil=nil end,
hide=function()local w=my().w
if w then w.called=true end
if pct(45+q(6)*8+q(3)*4)then return end
crime('dodge')return T(D:get('draft').o[2].alt)..' '..enlist(true)end,run=function()local w=war();if w then w.called,w.run,w.side=true,S.st.day+10,W.natOf(Hero.town())end end,
fixtake=function(a)local m=my()give({hero().town,'folk'},a.c,'bet')m.rl,m.rlast=m.rl+1,S.st.day
for k=1,3 do m.rr[k]=max(0,m.rr[k]-1)end
end,fixno=function()return not pct(33-q(6)*5)end,fixwin=function(a)local m=my()m.rlast=S.st.day
if pct(38+q(1)*6+q(3)*4)then give({hero().town,'folk'},a.c*2,'bet');m.rw=m.rw+1;return end
m.rl=m.rl+1
return false
end,radio=function()local b=band();return b~=nil and rnd(10)<=level(b)+2 end,letgo=function(a)local b=band()for k,m in ipairs(b and b.m or{})do if m.n==a.m.n and m.s==a.m.s and m.f==a.m.f then part(b,k);break end end
end,}local function answer(a,i)
local o=page(a).o[i]S.Self.deed(o.mark)local r=o.sp and SP[o.sp](a)if type(r)=='string'then return r end
if r==false then
if o.fx2 then fx(o.fx2)end
return say(o.alt,a)end
if o[2]then fx(o[2])end
return o[3]and say(o[3],a)or nil
end
local function option(i)return{function(a)return say(page(a).o[i][1],a)end,function(a)return answer(a,i)end,can=function(a)
local o=page(a).o[i]if o[2]and o[2].cash and hero().cash<-o[2].cash*RATE then return L(-226)end
if o.sp=='run'and(S.st.nn or 1)<2 then return L(-7764)end
end}end
local OPT={option(1),option(2),option(3)}local function def(id,n)Scene.def(id,{t=function(a)return T(page(a).t)end,x=function(a)return say(page(a).x,a)end,o={table.unpack(OPT,1,n)}})end
def('draft',3);def('army1',1);def('army2',2);def('army3',3)
push=function(k,a)a=a or{}a.k=k
return Scene.push('army'..#D:get(k).o,a)end
local function weekBand(h,b)local day=S.st.day
for c,v in pairs(b.pop)do
local n=v>50 and v*985//1000 or v-2
b.pop[c]=n>5 and n or nil
end
local f,sum=count(b),0
for k=#b.recs,1,-1 do
local r=b.recs[k]
sum=sum+r.q*(20+f*9)*r.w//400*RATE//100
r.w=r.w-1
if r.w<=0 then table.remove(b.recs,k)end
end
b.roy=sum
if sum>0 then give('world',sum,'record')end
for _,s in ipairs(b.songs)do s.h=max(0,s.h-1)end
if#b.m>0 then
local idle=999
for _,d in pairs(b.last)do idle=min(idle,day-d)end
if idle>35 then moods(b,-4)end
for k=#b.m,1,-1 do
if b.m[k].h<=10 then
tell({'1vL','1vL'},S.People.pairs(b.m[k]))part(b,k)end
end
end
if b.n>0 and day>=b.next and not h.army and not h.jail and Scene.waiting()==0 then
b.next=day+21+rnd(21)local e=BD[rnd(#BD)]local k,flags=e:match('^([%w_]+):?(%a*)$')if k~=b.sc and(#b.m>0 or not flags:find('g'))and(f>=8 or not flags:find('b'))and(S.year()>=1924 or flags~='r')then
b.sc=k
local m=b.m[1]and b.m[rnd(#b.m)]push(k,flags:find('g')and{m={f=m.f,n=m.n,s=m.s}}or{})
end
end
end
S.on('week',function()local st=S.st
local h=st.hero
if not h or h.dead then return end
local m=my()local day=st.day
local nat=W.natOf(Hero.town())if m.pen then
give(gov(),m.pen,'pension')if not m.pen1 then m.pen1=true;push('pension_first')end
end
if Hero.age()>=65 and not has('blind')and rnd(4000)==1 then
m.cat=true
S.news({'1vM','1vM'},0)Maim.give('blind')end
local f=m.f
if f then
give(gov(f.nat),Town.wage(st.towns[f.town]or Hero.town(),PAY[f.r]),'army')
if not f.war and h.town~=f.town and W.natOf(Hero.town())~=f.nat then
leave()S.news({'1vN','1vN'},0)end
end
local w=atWar(f and f.nat or nat)if w then
if f then
if not f.war and not f.call and Scene.waiting()==0 then f.call=true;push('army_call')end
elseif w.run then
if day>=w.run then
w.run=nil
if nat~=w.side then
w.gone=true
S.news({'1vO','1vO'},0)
else crime('dodge');push('patrol')end
end
elseif w.gone then
if nat==w.side and rnd(3)==1 then w.gone=nil;crime('dodge');push('patrol')end
elseif not w.called and h.sex~=2 and not h.jail and not h.mayor and Hero.age()>=18 and Hero.age()<=40 and Scene.waiting()==0 and rnd(8)==1 then
Scene.push('draft',{})end
elseif m.w and not war()then
w,m.w=m.w,nil
local tilt=w.tilt+S.hash(st.seed,w.at,w.d0,7)%41-20
local win,lose=tilt>=0 and w.a or w.b,tilt>=0 and w.b or w.a
if w.b>0 then
local a,b=gov(lose),gov(win)local sum=max(0,st.towns[a[1]].gov)//20
if sum>0 and a[1]~=b[1]then S.pay(a,b,sum,'war')end
tell({'1vP','1vP'},W.NATIONS[(win+st.seed)%#W.NATIONS+1])end
if f and f.war then f.over=true end
end
if m.rw>=3 and day-m.rlast<=40 and not h.army and not h.jail and Scene.waiting()==0 and rnd(9)==1 then
local sum=min((15+m.rw*4)*RATE,max(0,Hero.town().folk//4))if sum>0 then push('ring_fix',{c=sum})end
end
local b=st.band
if b then weekBand(h,b)end
end)S.on('begin',function()S.st.mil,S.st.band=nil,nil;tab,pick,ask=1,nil,nil end)U.dealsMore[#U.dealsMore+1]={{'1t5','1t5'},'front',function()return S.st.mil and S.st.mil.f~=nil end}
U.dealsMore[#U.dealsMore+1]={{'1tr','1tr'},'ring'}U.dealsMore[#U.dealsMore+1]={{'1ud','1ud'},'band'}U.spotMore[#U.spotMore+1]=function(b,t,i)if not Town.isOpen(t,i)then return end
local tags=' '..(Town.at(t,i).tags or'')..' 'local h=hero()if tags:find(' heal1 ',1,true)or tags:find(' heal2 ',1,true)then BP.aids(b,t)end
if tags:find(' heal2 ',1,true)then
for _,k in ipairs{'arm','leg'}do if has(k)==1 then b[#b+1]=aid(t,k)end end
end
if tags:find(' sport ',1,true)or tags:find(' dance ',1,true)or tags:find(' drink ',1,true)then
b[#b+1]={'b',L(-7770),U.link('ring')}
end
if tags:find(' dance ',1,true)or tags:find(' show ',1,true)or tags:find(' drink ',1,true)or tags:find(' coffee ',1,true)or tags:find(' sport ',1,true)then
local bd=band()b[#b+1]={'b',bd and'«'..T(D:get('names')[bd.nm])..'»: '..rankOf(bd.f)or L(-7771),function()tab=1;U.go('band')end}
end
if t.cap and tags:find(' office ',1,true)and not h.army then
local w=atWar(W.natOf(t))b[#b+1]={'b',w and L(-7772)or L(-7773),function()
S.note(enlist(w and true or false))end,w and''or S.money(Town.wage(t,PAY[my().mil or 1]))..L(-817)}end
end
S.Army={front=front,war=atWar}end
do
local S=Sim
local L,Town,Hero,U,A=S.L,S.Town,S.Hero,S.U,S.A
local clamp,max,hash=S.clamp,math.max,S.hash
local R={}S.Rules=R
local LIST={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},
{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local BY={}
for k,e in ipairs(LIST)do BY[e[1]]=k end
local DECK=S.data(13949,0,12,{drink=1,smoke=2,dry=3,curfew=4,sunday=5,vacc=6,lamps=7,meals=8,casino=9,vendors=10,dogs=11,quiet=12})local function on(t,id)return t.rul and t.rul[id]end
local function fits(e)local y=S.year();return y>=e[2]and(e[3]==0 or y<=e[3])end
function R.on(t,id)return on(t,id)~=nil end
function R.scales(t,d)if not t.rul then return end
for id in pairs(t.rul)do
local e=LIST[BY[id]]
if e then d.care,d.clean,d.safe=d.care+e[4],d.clean+e[5],d.safe+e[6]end
end
end
local COL={trade=7,sick=11,crime=12}function R.pct(t,what)local n,col=100,COL[what]if what=='trade'and t.projects then n=n+S.Civic.localBonus(t,'econ')end
if not t.rul then return n end
for id in pairs(t.rul)do local e=LIST[BY[id]];if e then n=n+e[col]end end
return max(10,n)end
local trade0=S.Towns.trade
S.Towns.trade=function(t)return R.pct(t,'trade')*(trade0 and trade0(t)or 100)//100 end
local can0=A.can
function A.can(a,i,x)if a.tag=='drink'and S.st and S.st.hero and on(Hero.town(),'dry')then return L(-7834),'other'end
return can0(a,i,x)end
local function bring(t,id,quiet)t.rul=t.rul or{}t.rul[id]=S.st.day
Town.touch(t)if not quiet then
local w=DECK:get(id)if S.Press and S.Press.note then S.Press.note('town',w[5],t.id,Town.pair(t))else S.news(w[5],t.id,Town.pair(t))end
end
end
local function drop(t,id)if t.rul then t.rul[id]=nil;if not next(t.rul)then t.rul=nil end end
Town.touch(t)end
S.on('week',function()local st=S.st
if not st or not st.towns then return end
local of=st.civ and st.civ.of
for _,t in ipairs(st.towns)do
if t.rul then
local cost,mood=0,0
for id,day in pairs(t.rul)do
local e=LIST[BY[id]]if e then
cost=cost+e[10]local weeks=(st.day-day)//7
mood=mood+(weeks<12 and e[8]or weeks<52 and e[8]//2 or 0)end
end
local sum=Town.pop(t)*(cost<0 and-cost or cost)//100
if sum>0 then
if cost>0 then S.pay({t.id,'gov'},{t.id,'folk'},math.min(sum,max(0,t.gov)),'rules')
else S.pay({t.id,'biz'},{t.id,'gov'},math.min(sum,max(0,t.biz)),'rules')end
end
if of and of.c==t.id and mood~=0 then of.acc=(of.acc or 0)+mood end
end
end
end)S.on('year',function()local st=S.st
if not st or not st.towns then return end
local y=S.year()local of=st.civ and st.civ.of
for _,t in ipairs(st.towns)do
if not(of and of.c==t.id)and Town.pop(t)>=60 then
local dry=y>=1919 and y<=1933 and hash(st.seed,t.nat or 1,9001)%3==0
if dry and not on(t,'dry')then bring(t,'dry',not t.cap)elseif not dry and on(t,'dry')then drop(t,'dry')end
local r=hash(st.seed,t.id,y,9002)%100
local e=LIST[hash(st.seed,t.id,y,9003)%#LIST+1]if r<8 and e[1]~='dry'and fits(e)and not on(t,e[1])then bring(t,e[1],true)elseif r>=95 and t.rul then
for id in pairs(t.rul)do if id~='dry'then drop(t,id);break end end
end
end
end
end)local function names(t)local out={}for _,e in ipairs(LIST)do if on(t,e[1])then out[#out+1]=S.lower(S.T(DECK:get(e[1])[1]))end end
return out
end
U.screens.rules=function()local st,h=S.st,S.st.hero
local of=st.civ and st.civ.of
local t=of and st.towns[of.c]local b={{'h',L(-7835)}}if not t or h.town~=t.id then b[2]={'t',L(-7836)};return b end
b[#b+1]={'t',L(-7837)}b[#b+1]={'s',S.F(L(-7838),of.appr,S.money(t.gov))}
for _,e in ipairs(LIST)do
if fits(e)then
local id,w=e[1],DECK:get(e[1])local day=on(t,id)b[#b+1]={'h',S.T(w[1])}b[#b+1]={'s',S.T(w[2])}b[#b+1]={'s',L(-7839)..S.T(w[3])}b[#b+1]={'s',L(-7840)..S.T(w[4])}local cost=Town.pop(t)*e[10]//100
if cost~=0 then b[#b+1]={'r',cost>0 and L(-7841)or L(-7842),S.money(cost<0 and-cost or cost)..L(-1521)}end
local wait=day and st.day-day<28 and L(-7843)
or of.rday==st.day and L(-7844)or nil
b[#b+1]={'b',day and L(-7845)or L(-7846),function()of.rday=st.day
if day then
drop(t,id)of.appr=clamp(of.appr+(e[9]>0 and-e[9]or-e[9]//2),0,100)
S.note(S.F(L(-7847),of.appr))else
bring(t,id)of.appr=clamp(of.appr+e[9],0,100)S.note(S.F(L(-7848),of.appr))
end
end,day and L(-7849)or nil,wait}end
end
return b
end
local office0=U.screens.office
U.screens.office=function()local b=office0()local of=S.st.civ and S.st.civ.of
if of and S.st.hero.town==of.c then table.insert(b,4,{'b',L(-7850),U.link('rules')})end
return b
end
local city0=U.screens.city
U.screens.city=function()local b=city0()local t=Hero.town()local n=names(t)if n[1]then b[#b+1]={'s',L(-7851)..table.concat(n,', ')..'.'}end
return b
end
end
do
local S=Sim
local L,W,Town,Hero,A,U,M,hash,clamp=S.L,S.W,S.Town,S.Hero,S.A,S.U,S.Map,S.hash,S.clamp
local scr,min,max=U.screens,math.min,math.max
local RATE=S.Story and S.Story.RATE or 40
local R={}S.Road=R
local film,tab=nil,1
Hero.CAUSE.road={'1wi','1wi'}local function T(v)if type(v)=='table'then return L(v[1],v[2])end return L(v)end
local function sums(s)return(s:gsub('%$(%d+)',function(n)return S.money(tonumber(n)*RATE)end))end
local function say(s)S.note(s);return false end
local function on()local st=S.st
if film and film.st~=st then film=nil end
local h=st and st.hero
if not h or h.dead then return end
if st.way and(h.jail or h.army)then st.way=nil end
return film or st.way
end
local function game(id,args,done)
local G=S.Games
if G and G[id]then return G[id](args,done)end
done(clamp(45+Hero.q(3)*9+Hero.q(6)*5+S.rnd(40)-20,0,100))end
function R.wheels()local h=S.st.hero
local v=S.Things and S.Things.vehicle and S.Things.vehicle()or h.ride
if type(v)=='table'and(v.town==nil or v.town==h.town)then return v end
end
local ride=R.wheels
local function vname(v)return v.name and T(v.name)or v.kind=='car'and L(-7853)or v.kind=='cart'and L(-7854)or L(-7855)end
local function wanted(nat)local Lw=S.Law;return Lw and Lw.wanted and Lw.wanted(nat)end
local EV=S.data(13961,18,18,nil)local PARCEL={{'1yM','1yM'},{'1yN','1yN'},{'1yO','1yO'},{'1yP','1yP'},{'1yQ','1yQ'}}
local function apply(w,x)local st,h=S.st,S.st.hero
local s=''if x.t then st.min=clamp(st.min+x.t,0,S.DAY-1);w.road=w.road+x.t end
S.Self.apply(x,{as={e='energy',h='health',s='food',m='mood',st='stress',c='cash',r='stock',t='_',k='_'},why='road',from='world',pay='road',floor=3})
if x.rob then
local n=min(h.cash,h.cash*x.rob//100+RATE)if n>0 then S.pay('hero',{h.town,'folk'},n,'road');s=' '..L(-7963)..S.money(n)..'.'end
end
local v=w.m=='ride'and ride()if v and x.k then v.cond=max(0,v.cond+x.k)end
if v and x.fix then st.min=min(S.DAY-1,st.min+25)end
if x.hurt then Hero.fx({health=-4},'road');s=s..' '..L(-7964)end
if h.health<3 then h.health=3 end
return s
end
local function tally(x)local s={}local function w(v,ru,en)if v and v~=0 then s[#s+1]=L(ru,en)..' '..(v>0 and'+'or'')..v end end
w(x.t,'минут','minutes');w(x.e,'бодрость','energy');w(x.h,'здоровье','health');w(x.s,'сытость','food')if x.c then s[#s+1]=(x.c>0 and'+'or'')..S.money(x.c*RATE)end
w(x.r,'еда в запасе','food in store');w(x.k,'состояние машины','vehicle')return s[1]and' ('..table.concat(s,', ')..')'or''
end
local function leg(w)return S.st.roads[w.r]end
local function cell(w)return leg(w)[5][w.i]end
local function last(w)return w.d==1 and#leg(w)[5]or 1 end
local function inTown(w)return W.owner(cell(w))==S.st.hero.town end
local function left(w)return math.abs(last(w)-w.i)+w.rest end
local function setLeg(w)local h=S.st.hero
local path=W.route(h.town,w.to,'foot')local r=path and path.legs[1]if not r then return false end
for k,q in ipairs(S.st.roads)do if q==r then w.r=k end end
w.d=r[1]==h.town and 1 or-1
w.i=w.d==1 and 1 or#r[5]local km=0
for _,q in ipairs(path.legs)do km=km+q[3]end
w.rest=(km-r[3])//W.KM
return true
end
local ZERO={per=0,add=0,fare=0,tire=0}local function arrive(to,id)local h=S.st.hero
ZERO.id=id
for _,r in ipairs(W.roadsOf(h.town))do
if r[1]==to or r[2]==to then A.by.go.run(h,Hero.town(),nil,{to=to,mode=ZERO});return end
end
h.town=to;h.seen[to]=true
end
local function lookAt()M.center,M.sel,M.big=Hero.town().cells[1],nil,false
M.pin=M.center
end
local WX={{'1yT','1yT'},{'1qo','1qo'},{'1yU','1yU'},{'1qi','1qi'},{'1yV','1yV'}}local SLOW,ADD,FAST={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local function wx(w,i)local r=hash(S.st.seed,S.st.day,w.r,(i or w.i)//3)%10
if r<6 then return 1 end
if S.winter()then return r<8 and 4 or r==8 and 5 or 3 end
return r<9 and 2 or 3
end
local function ahead(w)local i,e=w.i+w.d,last(w)local k,n=wx(w,i),0
while(e-i)*w.d>=0 and wx(w,i)==k do n=n+1;i=i+w.d end
return T(WX[k])..L(-7968)..max(1,n)..((e-i)*w.d>=0 and L(-7969)..T(WX[wx(w,i)])or L(-7970))end
local function plan(w,k)local nxt=leg(w)[5][w.i+w.d]local sky=wx(w,w.i+w.d)local c=W.raw(nxt)
local hilly=c=='h'or c=='H'or c=='m'local v=w.m=='ride'and ride()if not v then
local mins=(hilly and 100 or c=='f'and 85 or 75)*SLOW[sky]//100
local e=Hero.tire(sky==4 and 3 or 2,true)if k==2 then return mins*7//10,max(1,e*3//2),3+(hilly and 4 or 0)+ADD[sky],0 end
return mins,e,sky==5 and 3 or 0,0
end
local car=v.kind=='car'local mins=(v.mins or car and 12 or 30)*(k==2 and 75 or k==3 and 130 or 100)//100*SLOW[sky]//100
local risk=2+ADD[sky]//2
risk=(k==2 and risk*(80+FAST[sky])//100 or k==3 and risk*4//10 or risk)+(v.cond<4 and 4 or 0)return mins,k==2 and 2 or 1,risk,car and(k==2 and 2 or 1)or 0
end
local function finish(w,why)local st,h=S.st,S.st.hero
st.way=nil
local j=w.job
if j and h.town==j[5]then
local late=w.road-j[2]local n=late<=0 and j[1]or late<=60 and j[1]//2 or 0
n=clamp(n,0,max(0,st.towns[j[4]].folk))if n>0 then S.pay({j[4],'folk'},'hero',n,'parcel')end
why=(why and why..' 'or'')..(n==0 and L(-7971)or late>0 and L(-7972)..S.money(n)..'.'or L(-7973)..S.money(n)..'.')
end
lookAt()S.save()U.home('place')if why then S.note(why)end
end
local function seize(nat,town)local st,h=S.st,S.st.hero
st.way,film=nil,nil
if h.town~=town then arrive(town,'law')end
lookAt()U.home('place')S.note(L(-7974))
local Lw=S.Law
local f=Lw and(Lw.border or Lw.arrest)if f then f(nat,town)else
local fine=min(h.cash,50*RATE)if fine>0 then S.pay('hero',{town,'gov'},fine,'fine')end
Hero.fx({mood=-20})st.min=S.DAY-1
S.news({'1yd','1yd'},0,W.natName(nat),S.money(fine))
end
S.save()end
function R.start(m,to)local st,h=S.st,S.st.hero
if on()or to==h.town then return false end
local v
if m=='ride'then
v=ride()if not v or v.cond<=0 then return say(L(-7976))end
if v.kind=='boat'then return say(L(-7977))end
local no=S.Things and S.Things.unable and S.Things.unable()if no then return say(no)end
end
local w={m=m,to=to,q=0,sp=1,road=0}if not setLeg(w)then return say(L(-7978))end
st.way=w
local n=left(w)if n>=4 then w.ask={n*10+S.rnd(2)*RATE,n*(v and(v.mins or v.kind=='car'and 12 or 30)or 80)*104//100+10,S.rnd(5),h.town,to}end
U.home('way')return true
end
local function turnBack(w)w.d,w.to,w.rest,w.ask,w.ev=-w.d,S.st.hero.town,0,nil,nil
S.note(L(-7979))end
function R.stop()local w=S.st.way
if not w or w.ev then return end
local v=w.m=='ride'and ride()
if inTown(w)then finish(w)elseif w.m=='ride'and not(v and v.cond>0 and(v.kind~='car'or(v.fuel or 0)>0))then w.m='foot';S.note(L(-7980))else turnBack(w)end
end
function R.go(k)local st,h,w=S.st,S.st.hero,S.st.way
if not w or w.ev then return false end
local v
if w.m=='ride'then
v=ride()if not v or v.cond<=0 then return say(L(-7981))end
if v.kind=='car'and(v.fuel or 0)<=0 then return say(L(-7982))end
end
local nxt=leg(w)[5][w.i+w.d]local na,nb=W.nat(cell(w)),W.nat(nxt)if na~=nb and na>0 and nb>0 and w.pass~=nxt then w.ev='b';return true end
local mins,e,risk,fuel=plan(w,k)if st.min+mins>S.DAY then return say(L(-7983))end
if h.energy-e<5 then return say(L(-7984))end
w.sp,w.ask=k,nil
w.road=w.road+mins;st.min=st.min+mins
h.energy=h.energy-e
Hero.fx({food=-(mins//40)})w.i=w.i+w.d
if v and fuel>0 then v.fuel=max(0,(v.fuel or 0)-fuel)end
local msg
if risk>0 and S.rnd(100)<=risk then
if v then
game('drive',{v=v,pace=k},function(score)if score>=50 then return end
v.cond=max(0,v.cond-2)S.note(v.cond==0 and L(-7981)
or v.kind=='car'and L(-7985)or L(-7986))end)else Hero.fx({health=-3},'road');if h.health<3 then h.health=3 end;msg=L(-7987)end
end
if w.i==last(w)then
local r=leg(w)local town=w.d==1 and r[2]or r[1]if town~=h.town then arrive(town,v and v.kind or'foot')end
if v and v.town then v.town=h.town end
if h.town==w.to or not setLeg(w)then finish(w,msg);return true end
msg=(msg and msg..' 'or'')..L(-7988)..Town.name(Hero.town())..'.'
else
w.q=w.q+1
if S.rnd(100)<=w.q*9+(st.min>=840 and 8 or 0)then
local n=v and 10+S.rnd(8)or S.rnd(10)if n==w.last then n=v and 11+(n-10)%8 or n%10+1 end
w.ev,w.last,w.q=n,n,0
end
end
if msg then S.note(msg)end
return true
end
local function sneak(w)local c=W.raw(leg(w)[5][w.i+w.d])
local n=clamp(50+Hero.q(3)*8+Hero.q(6)*5+((c=='f'or c=='H')and 12 or 0)-(S.winter()and 10 or 0),10,90)return n,n>=65 and L(-7989)or n>=42 and L(-7990)
or L(-7991)end
local function border(w,k)local st,h=S.st,S.st.hero
local r=leg(w)local nxt=r[5][w.i+w.d]local nat,far=W.nat(nxt),w.d==1 and r[2]or r[1]
if k==3 then return turnBack(w)end
w.ev=nil
if k==1 then
st.min=min(S.DAY-1,st.min+15)if wanted(nat)then return seize(nat,far)end
w.pass=nxt
return S.note(S.F(L(-7992),W.natName(nat)))
end
st.min=min(S.DAY-1,st.min+100);w.road=w.road+100
Hero.fx({energy=-8})if S.rnd(100)<=sneak(w)then
w.pass=nxt
return S.note(L(-7993))
end
if wanted(nat)then return seize(nat,far)end
local fine=min(h.cash,5*RATE)if fine>0 then S.pay('hero',{far,'gov'},fine,'fine')end
w.pass=nxt
S.note(S.F(L(-7994),S.money(fine)))
end
function R.answer(k)local w,h=S.st.way,S.st.hero
if not w or not w.ev then return end
if w.ev=='b'then return border(w,k)end
local o=EV:get(w.ev)[k+1]local x=o[2]if(x.c or 0)<0 and h.cash<-x.c*RATE then return say(L(-7995))end
if(x.r or 0)<0 and h.stock<1 then return say(L(-7996))end
local good=not o[4]or S.rnd(100)<=clamp(o[4][2]+Hero.q(o[4][1])*8,8,95)if not good then x=o[5]end
w.ev=nil
S.note(T(good and o[3]or o[6])..apply(w,x)..tally(x))
end
function R.rest()local st,h,w=S.st,S.st.hero,S.st.way
if not w or w.ev then return end
if st.min>=900 then return say(L(-7997))end
if h.energy>=96 and h.food>60 then return say(L(-7998))end
local ate=h.food<70 and h.stock>0
if ate then h.stock=h.stock-1 end
st.min=st.min+60
Hero.fx({energy=9,food=ate and 40 or 0,mood=1})S.note(ate and L(-7999)or L(-8000))
end
function R.night()local st,h,w=S.st,S.st.hero,S.st.way
if not w or w.ev then return end
local v=w.m=='ride'and ride()local s
if inTown(w)and A.run(A.by.sleep_inn)then s=L(-8001)elseif v and v.kind=='car'then Hero.night('friend');s=L(-8002)
elseif h.things and h.things[7]then Hero.night('friend');s=L(-8003)else Hero.night('street');s=L(-8004)end
if h.dead then S.forget();U.home('dead');return end
w.q=min(w.q+2,6)if h.ill and h.ill.sev>=2 then s=L(-8005)end
S.save()S.note(s)end
function R.service()
local h,v,t=S.st.hero,ride(),Hero.town()if not v then return end
local w=S.st.way
local town=not w or inTown(w)local tank=v.tank or 20
if v.kind=='car'and(v.fuel or 0)<tank then
if not town then return say(L(-8006))end
if h.cash<5*RATE then return say(sums(L(-8007)))end
S.pay('hero',{t.id,'biz'},5*RATE,'fuel');v.fuel=tank
elseif v.cond>=9 then return say(L(-8008))elseif h.things and(h.things[9]or 0)>0 then h.things[9]=h.things[9]>1 and h.things[9]-1 or nil;v.cond=min(10,v.cond+4)
elseif not town then return say(L(-8009))else
local n=S.Things and S.Things.fixCost and S.Things.fixCost()or 14*RATE
if h.cash<n then return say(L(-8010)..S.money(n))end
S.pay('hero',{t.id,'biz'},n,'repair');v.cond=min(10,v.cond+4)end
S.note(L(-8011))end
function R.onward()local w=S.st.way
if not w then return end
for _=1,40 do
if not R.go(w.sp)or S.st.way~=w or w.ev or S.said or inTown(w)or wx(w,w.i+w.d)~=wx(w)then break end
end
end
local RC={}S.on('begin',function()RC={}end);S.on('load',function()RC={}end)local function reach(rail)local st=S.st
local from=st.hero.town
local c=RC[rail and 2 or 1]if c and c.from==from and c.st==st then return c end
c={from=from,st=st,km={[from]=0},prev={}}
local km,done=c.km,{}while true do
local at
for id=1,#st.towns do if km[id]and not done[id]and(not at or km[id]<km[at])then at=id end end
if not at then break end
done[at]=true
for _,r in ipairs(W.roadsOf(at))do
if not rail or r[4]==1 then
local nb=r[1]==at and r[2]or r[1]local d=km[at]+r[3]
if not km[nb]or d<km[nb]then km[nb]=d;c.prev[nb]=r end
end
end
end
RC[rail and 2 or 1]=c
return c
end
local function legsTo(c,to)local out,at={},to
while at~=c.from do local r=c.prev[at];table.insert(out,1,r);at=r[1]==at and r[2]or r[1]end
return out
end
local TK={{'bus','depot',{'1zC','1zC'},'bus',{'1zD','1zD'}},
{'train','station',{'1zE','1zE'},'train',{'1zF','1zF'}},{'ship','port',{'1zG','1zG'},'sea',{'1zH','1zH'}},{'air',nil,{'1zI','1zI'},'plane',{'1zJ','1zJ'}}}
local function ticket(k,to)local st=S.st
local a,b=Hero.town(),st.towns[to]local km,mins,fare,seats
if k==1 then
if S.year()<1928 or not(Town.has(a,'bus')and Town.has(b,'bus'))then return end
km=reach().km[to]if not km then return end
mins,fare,seats=km*2+20,km*3,6
elseif k==2 then
km=reach(true).km[to]if not km then return end
if not(Town.has(a,'train')and Town.has(b,'train'))then return 0,0,-1 end
mins,fare,seats=km+30,km*4,8
elseif k==3 then
if Town.count(a,'port')==0 or Town.count(b,'port')==0 then return end
km=W.dist(a.cells[1],b.cells[1])*W.KM
mins,fare,seats=km*3+40,km*2,6
else
km=W.dist(a.cells[1],b.cells[1])*W.KM
if S.year()<1938 or km<40 or Town.pop(a)<1500 or Town.pop(b)<1500 then return end
mins,fare,seats=km//4+45,max(18*RATE,km*8),5
end
local n=hash(st.seed,st.day,a.id*32+to,k)%seats
local free=k==2 and S.Trade.pass(a.id,to)
return free and 0 or S.Living.fare(S.px(max(3*RATE,fare))),mins,k==2 and n+1 or n
end
R.ticket=ticket
local function seller(t,kind)local want=kind and S.K.by[kind]for i=1,#t.plots do
local p=t.plots[i]if want and Town.kindOf(p)==want and Town.isOpen(t,i)then
local o=Town.ownerOf(p)
return o==2 and'hero'or{t.id,o==1 and'gov'or'biz'}end
end
return{t.id,'gov'}end
local function travel(to,mins,tire,id,pic,legs)local st,h=S.st,S.st.hero
local from,m0=h.town,st.min
local nat,stop,n=W.natOf(Hero.town()),nil,1
if legs then
for _,r in ipairs(legs)do
local nb=r[1]==h.town and r[2]or r[1]local n2=W.natOf(st.towns[nb])arrive(nb,id)n=n+#r[5]-1
if n2~=nat and wanted(n2)then stop=n2;break end
nat=n2
end
else
h.town=to;h.seen[to]=true
n=W.dist(st.towns[from].cells[1],st.towns[to].cells[1])+1
if W.natOf(st.towns[to])~=nat and wanted(W.natOf(st.towns[to]))then stop=W.natOf(st.towns[to])end
end
h.energy=max(0,h.energy-tire)Hero.fx({food=-(mins//40)})if m0+mins>S.DAY then
Hero.night('inn')if h.dead then S.forget();U.home('dead');return end
st.min=clamp(m0+mins-S.DAY,0,S.DAY-60)else st.min=m0+mins end
if stop then return seize(stop,h.town)end
lookAt()
if n>=3 then film={st=st,m=pic,legs=legs,from=from,to=h.town,n=n,at=1,step=(n+13)//14,t0=m0,t1=m0+mins,nat=W.natOf(st.towns[from])}end
S.save()U.home('place')if h.prom then S.Secret.arrival()end
S.note(S.F(L(-673),Town.name(Hero.town()),S.span(mins)))
end
function R.travel(to,mins,tire,pic)if on()or not reach().km[to]or to==S.st.hero.town then return false end
travel(to,mins,tire or 0,pic or'bus',pic or'bus',legsTo(reach(),to))return true
end
function R.buy(k,to)local st,h=S.st,S.st.hero
if on()then return end
local fare,mins,seats=ticket(k,to)
if not fare or seats<=0 then return say(L(-8020))end
local night=st.min+mins>S.DAY
if night and(k==4 or mins>S.DAY)then return say(L(-671))end
if night then fare=fare+4*RATE end
if h.cash<fare then return say(L(-8021))end
local tire=Hero.tire(clamp(mins//60,2,16))if h.energy<tire then return say(L(-672))end
if k==4 and S.rnd(100)<=10 then
st.min=min(S.DAY-1,st.min+60)return say(L(-8022))end
local acc=seller(Hero.town(),TK[k][2])if acc~='hero'then S.pay('hero',acc,fare,'fare')end
travel(to,mins,tire,TK[k][1],TK[k][4],k<=2 and legsTo(reach(k==2),to)or nil)end
local function lift(to)local st,t=S.st,Hero.town()local roads=W.roadsOf(t.id)if#roads==0 then return false,L(-8023)end
if st.min>=900 then return false,L(-8024)end
local y=S.year()local chance=clamp((y<1925 and 18 or y<1950 and 34 or y<1990 and 52 or 36)+min(3,#roads)*10+Hero.q(5)*6,5,85)local r=hash(st.seed,st.day*16+st.min//60,t.id,911)
if r%100>=chance then return false,L(-8025),nil,chance end
local path=to and to~=t.id and W.route(t.id,to,'foot')local road=path and path.legs[1]or roads[r//100%#roads+1]
local dest=road[1]==t.id and road[2]or road[1]return true,L(-8026)..Town.name(st.towns[dest]),road,chance
end
function R.lift(to)local st,h=S.st,S.st.hero
if on()then return end
local ok,_,road=lift(to)if not ok then return end
local mins=road[3]*(S.year()<1925 and 6 or 2)+10
if st.min+mins>S.DAY then return say(L(-671))end
travel(road[1]==h.town and road[2]or road[1],mins,Hero.tire(max(1,road[3]//10)),'cart','lorry',{road})
end
local function filmCell(f,k)local st=S.st
if f.legs then
local at,n=f.from,k-1
for _,r in ipairs(f.legs)do
local p=r[5]local fwd=r[1]==at
if n<=#p-1 then return fwd and p[1+n]or p[#p-n]end
n=n-(#p-1);at=fwd and r[2]or r[1]end
return st.towns[f.to].cells[1]end
local x1,y1=W.xy(st.towns[f.from].cells[1])
local x2,y2=W.xy(st.towns[f.to].cells[1])local d=f.n-1
return W.idx((x1*(d-k+1)+x2*(k-1)+d//2)//d,(y1*(d-k+1)+y2*(k-1)+d//2)//d)end
local function land()film=nil
lookAt()U.home('place')end
function R.tick()local f=film
if not f then return end
f.at=f.at+f.step
if f.at>=f.n then land()end
end
local function turn(f)if f.wait or f.hand then return end
local ok,r,e=pcall(function()return ctx:after(450,function()f.wait=nil
local top=U.stack[#U.stack]if film~=f or not top or top[1]~='way'then return end
R.tick();U.redraw()end)end)
if ok and r~=false and not e then f.wait=true else f.hand=true end
end
local function paint(g,k)local row=0
for y=100,410,k==3 and 22 or 40 do
row=row+1
for x=14+row*23%46,466,(k==3 or k==4)and 116 or 58 do
if k==2 then g:line(x,y,x-6,y+13)elseif k==3 then g:line(x,y,min(474,x+70),y)
elseif k==4 then g:line(x-4,y,x+4,y);g:line(x,y-4,x,y+4)else g:polyline({x-5,y+3,x,y-4,x+5,y+3,x-5,y+3})end
end
end
end
local function lines(out,s,most)for _,l in ipairs(U.wrap(s,16,448))do if#out<most then out[#out+1]=l end end
end
local SEE={{'1zR','1zR'},{'1zS','1zS'},{'1zT','1zT'},{'1zU','1zU'},
{'1zV','1zV'},{'1zW','1zW'},{'1zX','1zX'},
{'1zY','1zY'},{'1zZ','1zZ'},{'1za','1za'}}
local function picture(g)local st,h,w,f=S.st,S.st.hero,S.st.way,film
local c=f and filmCell(f,min(f.at,f.n))or cell(w)M.big,M.center,M.pin=false,c,c
M.draw(g)local v=not f and w.m=='ride'and ride()local pic=f and f.m or v and(v.kind=='car'and'call'or'lorry')if pic then
for _,q in ipairs(M.cells or{})do
if q[3]==c then
local x,y,top=clamp(q[1],34,446),q[2],W.owner(c)and 46 or 22
U.paper(x-30,y-top,60,top+16);g:rect(x-30,y-top,60,top+16);g:rect(x-29,y-top+1,58,top+14)M.pic(g,pic,x,y-2)end
end
end
if w and not f and wx(w)>1 then paint(g,wx(w))end
U.paper(0,428,480,277);U.fill(0,428,480,3)if f then
local part=(min(f.at,f.n)-1)*100//(f.n-1)local hr=(f.t0+(f.t1-f.t0)*part//100)//60%16+6
U.bold(16,436,Town.name(st.towns[f.from])..' - '..Town.name(st.towns[f.to]),20)U.text(16,462,L(-8037)..string.format('%02d:00',hr),16)
g:rect(16,486,448,16)if part>0 then U.fill(19,489,442*part//100,10)end
local k=f.m=='plane'and 5 or f.m=='sea'and 8 or 1
local s=T(SEE[k+part*(k==1 and 4 or 3)//101])local nat=W.nat(c)if nat>0 and nat~=f.nat then s=S.F(L(-8038),W.natName(nat))end
local out={}lines(out,s,3)for n=1,#out do U.text(16,512+(n-1)*22,out[n],16)end
if f.hand then U.btn(8,600,464,44,L(-8039),R.tick)else turn(f)end
U.btn(8,652,464,44,L(-8040),land)return
end
local car=v and v.kind=='car'
local n=left(w)U.bold(16,434,(v and vname(v)..': 'or L(-8041))..Town.name(st.towns[w.to]),17)local s=L(-8042)..n..' · '..n*W.KM..L(-8043)U.text(464-U.width(s,15),436,s,15)U.text(16,455,v and(car and L(-8044)..' '..(v.fuel or 0)..'/'..(v.tank or 20)..' · 'or'')..L(-6031)..' '..v.cond..'/10'
or L(-8045)..h.stock..' · '..(h.things and h.things[7]and L(-8046)or L(-8047)),15)g:line(14,474,466,474)local out={}if w.ev then
local e=w.ev~='b'and EV:get(w.ev)local opt={}if e then
s=T(e[1])
for k=1,2 do opt[k]={sums(T(e[k+1][1])),k}end
else
local nat=W.nat(leg(w)[5][w.i+w.d])local _,words=sneak(w)s=S.F(L(-8048),W.natName(nat))
..(wanted(nat)and' '..L(-8049)or'')..(v and''or' '..words)opt[1]={L(-8050),1}if not v then opt[2]={L(-8051),2}end
opt[#opt+1]={L(-8052),3}end
lines(out,s,#opt==2 and 6 or 4)for k=1,#out do U.text(16,479+(k-1)*20,out[k],16)end
for k,o in ipairs(opt)do U.btn(8,700-(#opt-k+1)*48,464,42,o[1],function()R.answer(o[2])end)end
return
end
if S.said then lines(out,S.said,4)end
local nxt=leg(w)[5][w.i+w.d]if#out<3 then
lines(out,L(-8053)..ahead(w)..'.',4)local a={}local c2=W.raw(nxt)if c2=='m'then a[#a+1]=L(-8054)elseif c2=='h'or c2=='H'then a[#a+1]=L(-8055)end
if c2=='f'or c2=='H'then a[#a+1]=L(-8056)end
if W.river(c,nxt)then a[#a+1]=L(-8057)end
a[#a+1]=L(-8058)if W.nat(nxt)~=W.nat(c)and w.pass~=nxt then a[#a+1]=L(-8059)end
if st.min>=840 then a[#a+1]=L(-8060)end
if W.owner(nxt)then a[#a+1]=Town.name(st.towns[W.owner(nxt)])end
lines(out,L(-8061)..table.concat(a,', ')..'.',4)end
local j=w.job
if j then
local m=j[2]-w.road
lines(out,m>=0 and L(-8062)..S.span(m)..L(-8063)or L(-8064)..-m,4)
elseif w.ask then lines(out,L(-8065)..T(PARCEL[w.ask[3]])..'.',4)end
for k=1,#out do U.text(16,477+(k-1)*18,out[k],16)end
local order=v and{3,1,2}or{1,2}local cw=v and 152 or 230
for q,k in ipairs(order)do
local x=8+(q-1)*(cw+4)local mins,e,risk=plan(w,k)
U.round(x,552,cw,54);U.foot(x,552,cw,54)U.mid(x,cw,554,k==2 and L(-8066)or k==3 and L(-8067)or v and L(-8068)or L(-8069),17,true)U.mid(x,cw,573,S.span(mins)..L(-8070)..e,15)U.mid(x,cw,589,risk==0 and L(-8071)or risk<=4 and L(-8072)or risk<=10 and L(-8073)or L(-8074),15)
U.hit(x,552,cw,54,function()R.go(k)end)end
local B={{L(-8075),R.rest},{L(-8076),R.night}}if v then B[3]={car and(v.fuel or 0)<(v.tank or 20)and L(-8077)or L(-1567),R.service}end
B[#B+1]={v and L(-8078)or L(-8079),R.onward}
local bw=(468-#B*4)//#B
for k,b in ipairs(B)do U.btn(8+(k-1)*(bw+4),614,bw,38,b[1],b[2])end
local dead=w.m=='ride'and not(v and v.cond>0 and(not car or(v.fuel or 0)>0))local mw=w.ask and 206 or 416
U.btn(8,658,mw,40,inTown(w)and L(-8080)..Town.name(Hero.town())or dead and L(-8081)or L(-8052),R.stop)
if w.ask then U.btn(218,658,206,40,L(-8082)..S.money(w.ask[1]),function()w.job,w.ask=w.ask,nil end)end
U.btn(428,658,44,40,'?',U.link('roadrules'))end
scr.way=function()if on()then return{{'img',0,picture}}end
return{{'h',L(-7733)},{'b',L(-1058),function()U.home('place')end}}
end
scr.roadrules=function()return{{'h',L(-7733)},{'t',L(-8083)},{'t',L(-8084)},
{'t',L(-8085)},{'t',L(-8086)}}
end
scr.trip=function(to)local st,h,t=S.st,S.st.hero,Hero.town()local goal=st.towns[to]local b={{'h',S.F(L(-8087),Town.name(goal))}}if on()then b[2]={'t',L(-8088)};return b end
if to==t.id then b[2]={'t',L(-8089)};return b end
local path=W.route(t.id,to,'foot')local via,km,at={},0,t.id
for _,r in ipairs(path and path.legs or{})do
at=r[1]==at and r[2]or r[1]km=km+r[3]if at~=to then via[#via+1]=Town.name(st.towns[at])end
end
local nat=W.natOf(goal)b[#b+1]={'t',S.F(L(-8090),S.cap(Town.class(goal)),Town.pop(goal),W.natName(nat),km)
..(#via>0 and' '..S.F(L(-8091),table.concat(via,', '))or'')..(nat~=W.natOf(t)and' '..L(-8092)..(wanted(nat)and' '..L(-8093)or'')or'')}
b[#b+1]={'b',L(-8094),function()R.start('foot',to)end,S.span(km*15),not path and L(-669)or nil}local v=ride()if v then b[#b+1]={'b',L(-8095)..vname(v),function()R.start('ride',to)end,nil,not path and L(-669)or nil}end
b[#b+1]=U.tabs({L(-8096),L(-8097),L(-8098)},tab,function(k)tab=k end)if tab==1 then
local any
for k=1,4 do
local fare,mins,seats=ticket(k,to)if fare then
any=true
if seats<0 then b[#b+1]={'b',L(-8099),nil,nil,L(-8100)}
else
local night=st.min+mins>S.DAY
b[#b+1]={'b',T(TK[k][3])..' · '..(night and L(-8101)or T(TK[k][5])),function()R.buy(k,to)end,S.money(fare+(night and 4*RATE or 0)),seats==0 and L(-8102)or nil}b[#b+1]={'s',L(-8103)..S.span(mins)..(night and L(-8104)or'')..(seats>0 and' · '..L(-8105)..seats or'')}
end
end
end
if not any then b[#b+1]={'t',L(-8106)}end
b[#b+1]={'s',L(-8107)}
b[#b+1]={'b',L(-8108),U.link('tickets')}elseif tab==2 then
if v then
local car=v.kind=='car'b[#b+1]={'t',vname(v)..': '..L(-4056)..v.cond..'/10'..(car and L(-8109)..(v.fuel or 0)..'/'..(v.tank or 20)or'')}
if car and(v.fuel or 0)<(v.tank or 20)then b[#b+1]={'b',sums(L(-8110)),R.service}elseif v.cond<9 then b[#b+1]={'b',L(-4058)..S.money(S.Things and S.Things.fixCost and S.Things.fixCost()or 14*RATE),R.service}end
else b[#b+1]={'t',L(-4064)}end
if scr.cars then b[#b+1]={'b',L(-8111),U.link('cars')}end
else
local ok,msg,road,chance=lift(to)b[#b+1]={'t',msg}if chance then b[#b+1]={'s',chance>=55 and L(-8112)or chance>=35 and L(-8113)or L(-8114)}end
if ok then b[#b+1]={'b',L(-8115)..Town.name(st.towns[road[1]==t.id and road[2]or road[1]]),function()R.lift(to)end,S.span(road[3]*(S.year()<1925 and 6 or 2)+10)}end
b[#b+1]={'b',L(-8116),function()
if st.min+60>=S.DAY then return say(L(-8024))end
st.min=st.min+60;h.energy=max(0,h.energy-3)end}end
return b
end
scr.tickets=function()local st,t=S.st,Hero.town()
local b={{'h',L(-8117)}}local rows={}for id=1,#st.towns do
if id~=t.id then
local best,bk,bm
for k=1,4 do
local fare,mins,seats=ticket(k,id)if fare and seats>=0 and(not best or fare<best)then best,bk,bm=fare,k,mins end
end
if best then rows[#rows+1]={id,best,bk,bm}end
end
end
table.sort(rows,function(x,y)if x[2]~=y[2]then return x[2]<y[2]end return x[1]<y[1]end)if#rows==0 then b[2]={'t',L(-8118)}end
for _,r in ipairs(rows)do
local q=st.towns[r[1]]b[#b+1]={'b',Town.name(q),function()tab=1
U.back()local top=U.stack[#U.stack]if top[1]=='trip'then top[2]=r[1]else U.go('trip',r[1])end
end,L(-829)..S.money(r[2])}b[#b+1]={'s',T(TK[r[3]][3])..' · ~'..S.span(r[4])..' · '..W.natName(W.natOf(q))}
end
return b
end
local home=U.home
function U.home(name,arg)if on()and not U.bare[name or'town']then name,arg='way',nil end
return home(name,arg)end
local live=S.Day.live
function S.Day.live(n)if film then if film.st==S.st then return land()end film=nil end
if on()then return R.night()end
return live(n)end
S.on('begin',function()film=nil;if S.st then S.st.way=nil end end)end
do
local S=Sim
local L,U,Town,Hero,K,P,Scene,W=S.L,S.U,S.Town,S.Hero,S.K,S.People,S.Scene,S.W
local scr,clamp,min,max=U.screens,S.clamp,math.min,math.max
local RATE=S.Story and S.Story.RATE or 40
local Ties={}S.Ties=Ties
local function T(v)if type(v)=='table'then return L(v[1],v[2])end return v end
local function rnd(n)return S.rnd(n)end
local function hero()return S.st.hero end
local function day()return S.st.day end
local D=S.data(13979,48,48,nil)local function ties()
local st=S.st
local t=st.ties
if not t then t={d0=st.hero.day0,en=st.day+90+rnd(160),fn=st.day+20+rnd(70)};st.ties=t end
return t
end
local function tied(k)for _,p in ipairs(hero().pp)do if p.lt==k then return p end end end
local function alive(x)return x and not x.st and x end
local function ageOf(x)return S.year()-x.by end
local function title(x)return D:get(1)[x.p or x.k][x.r]end
local function tell(pair,p,x)local a,b=P.pairs(p);S.Press.note('life',pair,0,a,b,x)end
local function note(x,pair)local hs=x.hist;hs[#hs+1]={S.year(),pair[1],pair[2]};if#hs>6 then table.remove(hs,1)end end
local function spot(t,want)local r,n,pick=rnd(100000),0,0
for i=1,#t.plots do
if Town.isOpen(t,i)then
local k,p=Town.at(t,i)if want=='home'and k.cap>0 and Town.numOf(p)>0 or want=='work'and k.jobs>0 or want:find(' '..k.id..' ',1,true)then
n=n+1
if S.hash(r,n)%n==0 then pick=i end
end
end
end
return pick
end
local function job(p,call)local w=spot(S.st.towns[p.town],D:get(48)[call]or'work');if w>0 then p.work=w end end
local function mk(a,rel,lt,call)local t=Hero.town()local p={f=a.f,n=a.n,s=a.s,age=a.age or 30,town=t.id,rel=rel,met=day(),last=day(),lent=0,home=spot(t,'home'),work=spot(t,'work'),lt=lt}
job(p,call)return P.add(p,true)end
local function drop(p)local pp=hero().pp;for i=#pp,1,-1 do if pp[i]==p then table.remove(pp,i)end end end
local function biz()local t=Hero.town()for i=1,#t.plots do
local p=t.plots[i]if p>>16&3==2 and p&63>0 and K.list[p&63].cap==0 then return i,K.list[p&63]end
end
end
local function ownHome()local h=hero();return h.home and h.home.own and h.home.town==h.town and h.home.plot end
local function boss()local j=hero().job
if not j then return end
local t=S.st.towns[j.town]return{t.id,Town.at(t,j.plot).pub and'gov'or'biz'},Hero.pay(t,j.tier,j.plot)
end
local function bite(pct,low)return max(low,min(hero().cash//RATE*pct//100,50000))*RATE end
local function cases(n,fem)if not S.ru then return n,n end
local s=n:match('^(.*)а$')if s then return s..(('гкхжшчщ'):find(s:sub(-2),1,true)and'и'or'ы'),s..'у'end
s=n:match('^(.*)я$')
if s then return s..'и',s..'ю'end
if n=='Пётр'then return'Петра','Петра'end
if fem then return n,n end
s=n:match('^(.*)й$')or n:match('^(.*)ь$')if s then return s..'я',s..'я'end
return n..'а',n..'а'end
local function say(v,a,s,k)local str=T(v)if str:find('{',1,true)then
local name=P.name(a)local g,acc=cases(name:match('^%S+'),a.f)local m=a.m
m=type(m)=='number'and S.money(m)or T(m)or''str=str:gsub('{(%a)}',{n=name,g=g,v=acc,m=m,s=S.money(s or 0),k=tostring(k or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',a.f and'%2'or'%1')end
return S.Story.sums((str:gsub('<([^<>|]*)|([^<>|]*)>',hero().sex==2 and'%2'or'%1')))
end
local function odds(q,e)local n=q[1]+((q[2]or 0)>0 and(Hero.q(q[2])+5)*q[3]or 0)+((q[4]or 0)>0 and(Hero.q(q[4])+5)*q[5]or 0)if e then n=n-((q[6]or 0)>0 and e.h//q[6]or 0)+((q[7]or 0)>0 and e.d//q[7]or 0)-(q[8]or 0)*e.r end
return clamp(n,5,92)end
local function acct(name,a)
local h=hero()return name=='world'and'world'or name=='boss'and boss()or{name=='pal'and a.c or h.town,name=='pal'and'folk'or name=='boss'and'biz'or name}end
local function give(acc,n)if acc~='world'and S.st.towns[acc[1]][acc[2]]<n then if acc[2]=='folk'then acc='world'else n=max(0,S.st.towns[acc[1]][acc[2]])end end
if n>0 then S.pay(acc,'hero',n,'tie')end
return n
end
local function sumOf(o,a)if o.n then return o.n*RATE end
if o.b then return bite(o.b[1],o.b[2])end
if o.wk then local _,pay=boss();return(pay or 400)*o.wk//100 end
return(a.v or 0)*(o.k or 100)//100
end
local function short(n)return S.F(L(-256),S.money(n))end
local function fame(n)S.Self.fame(hero().town,n)end
local function hate(e,n)e.h=clamp(e.h+n,0,100);return n<0 and L(-8565)or L(-8566)end
local function near(p,n)p.rel=clamp(p.rel+(n>0 and p.rel>60 and max(1,n*(105-p.rel)//45)or n),0,100)
if n>0 then p.last=day()end
return n>=8 and L(-8567)or n<=-8 and L(-8568)or nil
end
local bind,peace,endE,endF
local function apply(o,a,fo)local h,t,st=hero(),ties(),S.st
local e,f,m,c,w=alive(t.e),t.f,st.mon,st.civ,o.w
local s=sumOf(o,a)if o.pay and h.cash<s then S.note(short(s));return false end
local x=(not o.q or rnd(100)<=odds(o.q,e))and(not o.ch or rnd(100)<=o.ch)and(not o.dn or e and e.d>=o.dn)and(not w or w=='dirty'and(h.traits and h.traits.record and rnd(3)==1 or st.law and st.law.cs[1])
or w=='sound'and biz()and Town.condOf(Hero.town().plots[biz()])>=7
or w=='took'and(m and(m.took or 0)>0 or c and c.of and(c.of.took or 0)>0)or w=='afford'and h.cash>=s)and o or o.no or{}if x~=o then s=sumOf(x,a)end
local out,k,p,j={},nil,a.lt and tied(a.lt),h.job
local function add(v)if v then out[#out+1]=v end end
if x.act then
local r,why=Ties.act(x.act,x,a,s,e,f,p)if r==false then S.note(why);return false end
if math.type(r)=='integer'then s=r else add(r)end
end
if x.pay then S.pay('hero',acct(x.pay,a),s,'tie')end
if x.lose then s=min(s,h.cash);if s>0 then S.pay('hero',acct(x.lose,a),s,'tie')end end
if x.get then s=give(acct(x.get,a),s)end
S.Self.apply(x,{as={hp='health',st='stress',en='energy',cash='_',case='_',raise='_',cond='_',trust='_',stats='_'},floor=8})if x.cut and j then local _,pay=boss();j.plus=(j.plus or 0)-pay*x.cut//100 end
if x.deal and biz()then t.deal={h.town,x.deal[1],day()+x.deal[2]*7}end
local i=x.burn and(biz()or ownHome())if i then local tw=Hero.town();tw.plots[i]=Town.setCond(tw.plots[i],max(1,Town.condOf(tw.plots[i])-3));Town.touch(tw)end
i=x.case
if i then S.Law.open(h.town,i[1],i[2]*RATE,i[3],i[4])end
i=x.hurt
if i then S.Body.hurt(i[1]=='any'and({'ribs','arm','head'})[rnd(3)]or i[1],i[2])end
if x.votes and c and c.camp then c.camp.pts=c.camp.pts+x.votes end
c=c and c.of
if c then c.appr=clamp(c.appr+(x.appr or 0),0,100)end
c=m and(m.took or 0)>0 and m or c
if x.susp and c then c.susp=min(100,(c.susp or 0)+x.susp)end
i=x.kid and st.fam and st.fam.kids[a.k or 1]if i then i.bond=clamp((i.bond or 50)+x.kid,0,100)end
for _,q in ipairs(x.mate and h.pp or{})do if q.mate then q.love=clamp((q.love or 50)+x.mate,0,100)end end
if x.jail and h.jail then h.jail.left=max(2,h.jail.left*(100-x.jail)//100)end
if e and x.dirt then k=x.dirt+(x.dr and rnd(x.dr)or 0);e.d=clamp(e.d+k,0,100)end
if e and x.rank then e.r=clamp(e.r+x.rank,1,4)end
if x.up and f and f.r<4 then f.r=f.r+1;a.m=title(f);note(f,a.m)end
if x.later then t.fn=day()+x.later+rnd(200)end
if x.wait then t.en=day()+x.wait+rnd(150)end
local v=x.xs and x.xs[rnd(#x.xs)]or x.x
if v then table.insert(out,1,say(v,a,s,k))end
add(x.make and bind('e',a,x.make))
add(x.met and bind('f',a,x.met))if x.pal then
t.en=day()+300+rnd(200)local q=mk(a,35)if q then add(S.F(L(-8569),P.name(q)))end
end
v=x.hate and e and hate(e,x.hate)add(fo and v)add(x.cl and p and a.lt=='f'and near(p,x.cl))
return out[1]and table.concat(out,' ')or L(-3349)end
local function argsOf(x,p)return{f=x.f,n=x.n,s=x.s,age=ageOf(x),c=p and p.town or hero().town,lt=x.p and'e'or'f'}end
function bind(k,a,m,rank)local t,old,foe,d=ties(),tied(k),k=='e',day()
if old then old.lt=nil end
local age=foe and a.lt=='f'and clamp(Hero.age()-4+rnd(9),17,60)or a.age
local call=foe and m[2+rnd(#m-2)]or({'doc','bar','sea','stage'})[rnd(4)]local x={f=a.f,n=a.n,s=a.s,by=S.year()-age,r=rank or 1,b=d,hist={},used={}}t[k]=x
if foe then x.p,x.h,x.d,x.why,x.nx=call,m[1],0,m[2],d+150+rnd(120)
else x.k,t.fn=call,d+170+rnd(150);note(x,{'25w','25w'})end
local p=mk({f=a.f,n=a.n,s=a.s,age=age},foe and 15 or m,k,call)a.lt,a.c=k,p.town
tell(foe and{'25x','25x'}or{'25y','25y'},p)
return foe and L(-8573)or L(-8574)end
function peace(kin,p)
local t=ties()local e=t.e
e.h=0;endE(kin and'kin'or'peace');t.ea=day()+200
Hero.fx({mood=20})if p then
p.rel,p.last=max(p.rel,50),day()tell(kin and{'25-','25-'}or{'260','260'},p)
end
return L(-8577)end
function endE(st)local t=ties()t.e.st,t.en=st,day()+1500+rnd(1200)if st=='dead'or st=='shot'then t.e.over=S.year();local p=tied('e');if p then drop(p)end end
end
function endF()local t=ties()local f,p=t.f,tied('f')f.st,f.over,t.fn='dead',S.year(),day()+1100+rnd(700)note(f,{'262','262'})if p then tell({'263','263'},p);drop(p)end
end
function Ties.act(act,x,a,s,e,f,p)
local h,t=hero(),ties()local d,cs=day(),S.st.law and S.st.law.cs[1]if act=='nephew'then a.f,a.n,a.s,a.age,a.lt=false,rnd(12),a.s%16+1,clamp(Hero.age()-2+rnd(6),18,50),nil
elseif act=='peace'or act=='kin'then return e and peace(act=='kin',p)or nil
elseif act=='ally'then
local x0=t.e
if x0.p=='law'and cs then cs.days,cs.fine=max(3,cs.days//2),cs.fine//2;return T(x.t1)end
if x0.p=='trade'and biz()then t.deal={h.town,130,d+84};return T(x.t2)end
if x0.p=='power'then fame(14);h.hasRec=true;return T(x.t3)end
return say(x.t4,a,give(acct('folk',a),(15*x0.r+rnd(20))*RATE))
elseif act=='shoot'and e then
if rnd(100)<=clamp(odds({30,3,3,6,3}),20,80)then
if p then tell({'264','264'},p)end
endE('shot')if rnd(100)<=45 then S.Law.open(h.town,'murder',300*RATE,90,14);return T(x.t1)end
return T(x.t2)end
if rnd(100)<=35 then S.Body.kill('luck',x.t3);return L(-8581)end
S.Body.hurt('ribs',x.t5)return T(x.t4)..' '..hate(e,-60)elseif(act=='jail4'or act=='jail3')and e then
local four=act=='jail4'e.d,e.r,e.away=0,four and 1 or max(1,e.r-2),d+(four and 1344 or 1008)
if p then tell(four and{'266','266'}or{'267','267'},p);p.work=0 end
elseif act=='quiet'and e then e.quiet=d+672
elseif act=='heir'then t.eh={t.e.p,d+500+rnd(900),t.e.s}
elseif act=='me'then f.me,f.md=(f.me or 0)+s,d+540
elseif act=='paid'then f.me,f.md=nil,nil
elseif act=='year'then f.md=d+336
elseif act=='back'or act=='come'then
f.st,f.did,t.fn=nil,nil,d+120
if p then
p.rel=act=='come'and 58 or 40
if act=='come'then p.town,p.home=h.town,spot(Hero.town(),'home');job(p,f.k)end
end
elseif act=='gone'then endF()elseif act=='near'then mk(a,60)elseif act=='loan'then
if f.me then return false,L(-8584)end
if p.rel<30 then return false,L(-8585)end
local n=give(acct('pal',a),({40,120,350,900})[f.r]*RATE)f.me,f.md=n,d+336
return n
elseif act=='fav'then
if p.rel<40 then return false,L(-8586)end
if d-(f.fav or-999)<180 then return false,L(-8587)end
local fv,r,k=D:get(46)[f.k],f.r,f.k
local fm=h.fame and h.fame[h.town]or 0
local no=k=='doc'and h.health>=90 and 3 or k=='bar'and(not cs and 3 or cs.helped and 4)or k=='stage'and fm>=75 and 3
if no then return false,T(fv[no])end
f.fav=d
if k=='doc'then Hero.fx({health=8+r*5});if r>=3 then h.inj=nil end
elseif k=='bar'then cs.helped,cs.fine,cs.days=1,cs.fine*(9-r)//10,max(1,cs.days*(9-r)//10)elseif k=='sea'then return say(fv[2],a,give(acct('folk',a),12*r*r*(50+rnd(100)*10//7)//100*RATE))else fame(2+r*2)end
return T(fv[2])end
end
local function page(a)return D:get(a.key)end
local o,fo={},nil
for i=1,3 do
o[i]={function(a)local q=page(a).o[i]local s=say(q[1],a)if(q.act=='shoot'or q.case or type(q.no)=='table'and q.no.case)and not s:find(L(-5999),1,true)then s=s..L(-6000)end
return s
end,function(a)fo=a.key<28;local r=apply(page(a).o[i],a,fo);local x=r and ties()[fo and'e'or'f'];if x and x.hist then x.last=a.key end;return r end,
can=function(a)local q=page(a).o[i];local s=q.pay and sumOf(q,a);if s and hero().cash<s then return short(s)end end}end
local def={t=function(a)return T(page(a).t)end,x=function(a)return say(page(a).x,a)end,o=o,who=function(a)local p=a.lt and tied(a.lt);return p and p.n==a.n and p.s==a.s and p or a end}
Scene.def('tie3',def)Scene.def('tie2',setmetatable({o={o[1],o[2]}},{__index=def}))local function push(key,a)a.key=key;return Scene.push('tie'..#D:get(key).o,a)end
Ties.push=push
local function add(can,x,id,n,top)if id~=x.last and(x.used[id]or 0)<top then for _=1,n do can[#can+1]=id end end end
local function optionsE(e,h)local can,i,k={},biz()add(can,e,10,1,3)if h.mayor then add(can,e,19,3,3)elseif h.job then add(can,e,11,1,3)end
local home=i or ownHome()if e.p=='law'then add(can,e,13,2,3);if e.r>=2 then add(can,e,12,3,3)end
elseif e.p=='trade'then if i then if k.cat=='trade'then add(can,e,14,3,3)end;add(can,e,15,2,3)elseif h.job and not h.mayor and e.r>=3 then add(can,e,16,3,3)end
elseif e.p=='power'then if home then add(can,e,17,3,3)end
else add(can,e,20,3,3);if home and e.h>=55 then add(can,e,21,2,3)end end
return can
end
local function weekE(t,h)local e,p,d=t.e,tied('e'),day()if t.eh and d>=t.eh[2]and not alive(e)then
local x=t.eh
local a={f=false,n=rnd(12),s=x[3],age=26,c=h.town}
t.eh=nil
bind('e',a,{45,'blood',x[1]},2)a.m=title(t.e)return push(9,a)end
if not alive(e)then
if e and e.st~='dead'and e.st~='shot'and p and d>=(t.ea or 0)and rnd(4)==1 then t.ea=d+700+rnd(500);return push(25,argsOf(e,p))end
local age=Hero.age()if d<t.en or age<18 or age>=68 then return end
local can={4,5,6}if h.job and(h.job.wn or 0)>=6 then can[4],can[5]=3,3 end
if biz()then can[#can+1]=7;can[#can+1]=7 end
for _,q in ipairs(h.pp)do if q.mate then can[#can+1]=8 end end
if push(S.Self.choose(can,'clash'),{f=rnd(3)==1,n=rnd(12),s=rnd(16),age=clamp(age-4+rnd(9),17,60),c=h.town})then t.en=d+260+rnd(200)end
return
end
if not p then p=mk(e,15,'e',e.p);p.age=ageOf(e)end
if(e.away or 0)>d or(e.quiet or 0)>d then return end
local a=argsOf(e,p)local cp=S.st.civ and S.st.civ.camp
if cp and cp.c==h.town and e.p=='power'and e.voted~=cp.day then e.voted=cp.day;return push(18,a)end
if e.news then e.news=nil;a.m=title(e);return push(9,a)end
if d<e.nx or W.natOf(S.st.towns[p.town])~=W.natOf(Hero.town())then return end
e.nx=d+280+rnd(220)-e.h
local fam=S.st.fam
for i,kd in ipairs(fam and not e.kin and fam.kids or{})do
if S.Family.kidAge(kd)>=19 and not kd.away and rnd(3)==1 then e.kin=1;a.m,a.k=(P.pairs({f=kd.f,n=kd.n,s=1})),i;return push(24,a)end
end
if e.h<=18 then return push(23,a)end
if e.r==4 and e.h>=60 and d-e.b>=4000 and not e.fin then e.fin=1;e.used={};return push(26,a)end
if e.weak then e.weak=nil;a.v=bite(8,12);a.m=a.v;return push(22,a)end
local can=optionsE(e,h)if not can[1]then e.used={};e.nx=d+700+rnd(400);return push(e.h>=50 and 26 or 23,a)end
local k=S.Self.choose(can,'en')e.used[k]=(e.used[k]or 0)+1
note(e,D:get(k).t)a.v=(k==13 or k==17)and bite(3,8)or k==15 and bite(5,20)or nil
a.m=a.v
return push(k,a)end
local function weekF(t,h)local f,p,d=t.f,tied('f'),day()if t.fl then local a=t.fl;t.fl=nil;return push(44,a)end
if f and not f.st and not p then endF()end
if not f or f.st=='dead'then
local age=Hero.age()if d>=t.fn and age>=17 and age<(f and 45 or 62)and push(({29,30,31})[rnd(3)],{f=rnd(2)==1,n=rnd(12),s=rnd(16),age=clamp(age-3+rnd(5),16,70),c=h.town})then t.fn=d+200 end
return
end
if not p then return end
f.cl=p.rel
local a,key=argsOf(f,p),nil
if f.st then
if d>=t.fn and(f.far or 0)<3 then f.far,t.fn,a.v,a.m=(f.far or 0)+1,d+1500,20*RATE,20*RATE;return push(40,a)end
return
end
if p.rel>=35 and d-(f.aid or-999)>420 then
if h.cash<8*RATE and not f.me then key=36;a.v=(10+10*f.r)*RATE;a.m=a.v
elseif h.health<35 and p.town==h.town then key=37 end
if key then f.aid=d;note(f,D:get(key).t);return push(key,a)end
end
if f.me and d>=(f.md or 0)then f.md,a.v,a.m=d+200,f.me,f.me;return push(39,a)end
if d<t.fn or p.town~=h.town then return end
f.told=(f.told or 0)+1
t.fn=d+200+rnd(240)+min(f.told,18)*24
local can={}if f.r<4 then add(can,f,32,3,2)end
for _,q in ipairs(h.pp)do if(q.mate or 0)>=2 and d-f.b>1400 then add(can,f,33,1,1)end end
for i,kd in ipairs(S.st.fam and S.st.fam.kids or{})do if S.Family.kidAge(kd)<12 then add(can,f,34,4,1);a.k=a.k or i end end
if alive(t.e)and t.e.h>=30 then add(can,f,38,3,1)end
if Hero.age()>=58 then add(can,f,41,4,2)end
key=can[1]and can[rnd(#can)]if key and push(key,a)then f.used[key]=(f.used[key]or 0)+1;note(f,D:get(key).t)end
end
S.on('week',function()local st=S.st
local h=st and st.hero
if not h or h.dead or h.army or st.way or Scene.waiting()>0 then return end
local t=ties()t.pf,t.pn,t.pm=h.sex==2,h.n,h.name
local f,p=alive(t.f),tied('f')if not h.jail then if not weekE(t,h)then weekF(t,h)end
elseif f and p and p.rel>=25 and(f.jail or-999)<st.day-300 and rnd(3)==1 then f.jail=st.day;note(f,D:get(35).t);push(35,argsOf(f,p))end
end)S.on('year',function()local st=S.st
local h,t=st.hero,st.ties
if not h or h.dead or not t then return end
for _,k in ipairs{'e','f'}do
local x,p=t[k],tied(k)if x and x.st~='dead'and x.st~='shot'then
local a,foe=ageOf(x),k=='e'if p then p.age=a end
local args=argsOf(x,p)
if not p and(foe or not x.st)or a>57 and rnd(1000)<=(a-56)*(foe and 13 or 11)then
if foe then
local feud=not x.st
if p then tell({'26C','26C'},p)end
endE('dead')if feud then args.m=title(x);push(27,args)end
elseif not x.st and p and p.town==h.town and p.rel>=45 and not h.jail and push(42,args)then
else
local was=x.st
endF()if not was then push(43,args)end
end
elseif not x.st and(x.away or 0)<=st.day then
if x.r<4 and rnd(100)<=(foe and 30 or 16)then
x.r=x.r+1
if foe and x.r>(x.top or 1)then x.top,x.news=x.r,1 end
note(x,title(x))if p then job(p,x.p or x.k);tell({'26D','26D'},p,title(x))end
elseif x.r>1 and rnd(100)<=(foe and 12 or 7)then x.r=x.r-1;if foe then x.weak=1 else note(x,{'26E','26E'})end end
if foe then x.h=max(0,x.h-1)elseif p then
if p.rel>12 and p.rel<28 then tell({'26F','26F'},p)end
if p.rel<=12 then
x.st,t.fn='lost',st.day+1000+rnd(1200)note(x,{'26G','26G'})tell({'26H','26H'},p)end
end
end
end
end
end)S.on('begin',function()local st=S.st
local t,h=st and st.ties,st and st.hero
if not t or not h or t.d0==h.day0 then return end
local f,fp,ep=alive(t.f),tied('f'),tied('e')if fp then fp.lt=nil end
if ep then ep.lt=nil end
if f and(f.cl or 0)>=35 then t.fl={f=f.f,n=f.n,s=f.s,age=ageOf(f),c=h.town,m=t.pm and t.pm:match('^%S+')or(P.pairs({f=t.pf,n=t.pn or 1,s=1})),v=bite(5,60)}end
t.d0,t.f,t.e,t.eh,t.fn,t.en=h.day0,nil,nil,nil,st.day+120+rnd(200),st.day+200+rnd(300)end)local yield0=Town.yield
function Town.yield(t,i)local y=yield0(t,i)local st=S.st
local d=st and st.ties and st.ties.deal
if d and y>0 and d[1]==t.id and st.day<d[3]and t.plots[i]>>16&3==2 and K.list[t.plots[i]&63].cap==0 then y=y*d[2]//100 end
return y
end
local open0=S.Law.open
function S.Law.open(...)local lc=open0(...)local t=S.st.ties
local e,f=t and alive(t.e),t and alive(t.f)local ep,fp=e and tied('e'),f and tied('f')local n=(ep and e.p=='law'and e.r>=3 and 125 or 100)*(fp and f.k=='bar'and f.r>=2 and fp.rel>=35 and 96-f.r*3 or 100)//100
if n~=100 and not lc.tie then
lc.tie,lc.days,lc.fine=1,lc.days*n//100,lc.fine*n//100
tell(n>100 and{'26I','26I'}or{'26J','26J'},n>100 and ep or fp)
end
return lc
end
local function mood(x,p)local c,d=p and p.rel or 0,day()local h=x.h or 0
return T(D:get(47).mood[x.p and(x.st=='dead'and 1 or x.st=='shot'and 2 or x.st=='kin'and 3 or x.st and 4 or(x.away or 0)>d and 5 or(x.quiet or 0)>d and 6
or h>=75 and 7 or h>=45 and 8 or h>=20 and 9 or 10)or x.st=='dead'and 11 or x.st and 12 or c>=80 and 13 or c>=55 and 14 or c>=30 and 15 or 16])
end
local function deed(k,i,a,cost)local h,st=hero(),S.st
local x=st.ties[k]local o=D:get(k=='e'and 28 or 45)[i]if cost>0 then S.pay('hero',{h.town,'folk'},cost,'tie')end
local r=apply(o,a,k=='e')if not r then return end
st.min,x.did=st.min+120,st.day
S.note(r)S.Press.note('life',k=='e'and{'26K','26K'}or{'26L','26L'},0,o[1]or D:get(46)[x.k][1])
if h.dead then S.forget();U.home('dead')end
end
local function page2(k)local foe,t,h,d=k=='e',S.st.ties,hero(),day()local x=t and t[k]local b={{'h',foe and L(-8598)or L(-2537)}}if not x then b[2]={'t',foe and L(-8599)or L(-8600)};return b end
local p=tied(k)local q,a,c=p or argsOf(x),argsOf(x,p),nil
b[2]={'img',104,function(g,bx,by)S.Face.who(g,bx,by,0.85,q)U.bold(bx+104,by+6,P.name(q),20)U.text(bx+104,by+34,S.cap(T(title(x)))..', '..(x.over or S.year())-x.by..L(-8601),17)U.text(bx+104,by+58,mood(x,p),16)
end}if foe then
if not x.st then b[3]={'bar',L(-8602),x.h};b[4]={'bar',L(-8603),x.d}end
b[#b+1]={'t',say(D:get(2)[x.why],a)}elseif p then
c=Town.name(S.st.towns[p.town])b[3]={'s',L(-8604)..c..(p.wed and L(-8605)..p.wed or'')}
b[4]={'bar',L(-8606),p.rel}end
for n=#x.hist,max(1,#x.hist-2),-1 do local r=x.hist[n];b[#b+1]={'s',r[1]..'  '..L(r[2],r[3])}end
if x.st or not p then
if not foe then b[#b+1]={'t',x.st=='dead'and L(-8607)
or L(-8608)}end
return b
end
if(x.away or 0)>d then b[#b+1]={'t',S.F(L(-8609),S.year()+(x.away-d)//336)};return b end
b[#b+1]={'s',foe and L(-8610)or x.me and L(-8611)..S.money(x.me)or''}local wait=(foe and 28 or 14)-d+(x.did or-99)local no=wait>0 and S.F(L(-8612),wait)
or h.jail and L(-8613)or(h.army or S.st.way)and L(-8614)or S.st.min+120>S.DAY and L(-466)or nil
a.v=x.me
for i,o in ipairs(D:get(foe and 28 or 45))do
if foe or i<6 or x.me then
local cost=foe and(o.cost and bite(2,12)*x.r or 0)or sumOf(o,a)local n=o.q and odds(o.q,x)or 100
local away=o.here and p.town~=h.town and S.F(L(-8615),c)
b[#b+1]={'b',T(o[1]or D:get(46)[x.k][1]),function()deed(k,i,a,foe and cost or 0)end,foe and(cost>0 and S.money(cost)..' · 'or'')..T(D:get(47).odds[n>=100 and 1 or n>=70 and 2 or n>=50 and 3 or n>=30 and 4 or n>=15 and 5 or 6])or away and L(-8616)or i==4 and L(-8617)..S.money(({40,120,350,900})[x.r]*RATE)..L(-8618)
or o.pay and S.money(cost)or L(-8619),foe and x.d<(o.need or 0)and S.F(L(-8620),o.need)or away or no or(foe or o.pay)and cost>h.cash and short(cost)or nil}end
end
return b
end
scr.foe=function()return page2('e')end
scr.friend=function()return page2('f')end
U.dealsMore[#U.dealsMore+1]={{'0df','0df'},'friend',function()return S.st.ties and S.st.ties.f end}U.dealsMore[#U.dealsMore+1]={{'26M','26M'},'foe',function()return S.st.ties and S.st.ties.e end}U.personMore[#U.personMore+1]=function(b,p)
local t=S.st.ties
local x=p.lt and t and t[p.lt]if not x then return end
b[#b+1]={'s',S.cap(T(title(x)))..' · '..mood(x,p)}b[#b+1]={'b',p.lt=='e'and L(-8621)or L(-8622),function()U.go(p.lt=='e'and'foe'or'friend')end}
end
function Ties.words()local st=S.st
local t=st and st.ties
if not t then return nil end
local list,ru,f,e,fp,ep={},S.ru,alive(t.f),t.e,tied('f'),tied('e')local w={f and fp and fp.rel>=55 and{'26l','26l'},
e and ep and(e.st and{'26m','26m'}or{'26n','26n'})}
for i=1,2 do
if w[i]then
local pair={}pair[1]=say(w[i],i==1 and fp or ep);pair[2]=pair[1]list[#list+1]=pair
end
end
return list[1]and list or nil
end
end
do
local S=Sim
local L,U,Hero,Town,W,Scene,P,T=S.L,S.U,S.Hero,S.Town,S.W,S.Scene,S.People,S.T
local scr=U.screens
local clamp,min,max=S.clamp,math.min,math.max
local RATE=40
local function sums(s)return(s:gsub('%$(%d+)',function(n)return S.money(n*RATE)end))end
local E={left={}}S.End=E
local function hero()return S.st.hero end
local function go(name,arg)return function()U.go(name,arg)end end
local function note(pair,...)if S.Press then S.Press.note('life',pair,0,...)else S.news(pair,0,...)end end
local function Z()local st=S.st
local z=st.fin
if not z then z={m={},heads={},hon=0,used={},al={},ad={}};st.fin=z end
return z
end
local D=S.data(14027,49,49,nil)local function rd(name)return S.readFile(name)end
local keep
local function K()if not keep then
keep=rd('simkeep.txt')or{}for _,key in ipairs({'stars','slots','worlds'})do
if type(keep[key])~='table'then keep[key]={}end
end
end
return keep
end
local function keepSave()return S.keepFile('simkeep.txt',S.dump(K()))end
local function hall()return rd('simhall.txt')or{}end
local function nameP(h)if h.name or not h.n then return h.name or{'02L','02L'}end
local a,b=P.pairs({f=h.sex==2,n=h.n,s=h.s})return{a[1]..' '..b[1],a[2]..' '..b[2]}end
local function natP(t)return(S.st.nn or 1)>1 and W.NATIONS[(W.natOf(t)+S.st.seed)%#W.NATIONS+1]end
local function dateOf(s)return string.format('%02d.%02d.%d',s.day%28+1,s.day%336//28+1,s.y0+s.day//336)end
local function meta()local st,h=S.st,hero()return{seed=st.seed,n=nameP(h),c=Town.pair(Hero.town()),cash=h.cash+h.bank,day=st.day,y0=st.y0}end
function E.mark(k,v)Z().m[k]=v end
local function count(t)local n=0;for _ in pairs(t)do n=n+1 end return n end
local function fit(s,size,w)return U.wrap(s,size,w)[1]or''end
local function para(s,x,y,w,size,top)for i,l in ipairs(U.wrap(s,size,w))do if i<=top then U.text(x,y,l,size);y=y+size+4 end end
return y
end
local STAR={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}local function star(g,x,y,r,full)for f=full and 1 or 4,4 do
local p={}for i=1,22 do p[i]=(i%2==1 and x or y)+STAR[i]*r*f//400 end
g:polyline(p)end
end
local function ask(title,text,label,fn,arg)return function()U.ask(title,text,label,fn,arg,true)end end
local function plate(title,line,fn,st)return{'img',62,function(g,x,y,w)U.round(x,y,w,56)if fn then U.foot(x,y,w,56);U.hit(x,y,w,56,fn);U.chevron(x+w-14,y+28)end
if st~=nil then star(g,x+22,y+28,13,st);x,w=x+36,w-36 end
U.bold(x+10,y+5,fit(title,18,w-36),18)
U.text(x+10,y+30,fit(line,15,w-36),15)end}end
for k in('end_ask slots roster bio help obit '):gmatch('%S+')do U.bare[k]=true end
local function fameTop(h)local b=0;for _,v in pairs(h.fame or{})do b=max(b,v)end return b end
local function kind()local h=hero()local m=Z().m
return m.mayor and 1 or m.opus and 2 or(m.top or 0)>=50000*RATE and 3 or(m.cell or 0)>=52 and 4
or(m.fame or 0)>=60 and 5 or h.cash+h.bank<40*RATE and not(h.home and h.home.own)and 6 or 7
end
local function score()local st,h,z=S.st,hero(),Z()local m=z.m
local top,n=max(1,max(m.top or 0,h.cash+h.bank)//RATE),0
while top>1 do top=top//2;n=n+1 end
n=min(20,h.dead.age//4)+min(15,n*9//10)+min(12,max(m.fame or 0,fameTop(h))//8)+(m.opus and 10 or 0)+(m.mayor and 8 or 0)+min(9,(st.fam and#st.fam.kids or 0)*3)+(z.ds==2 and 6 or 0)+count(z.ad)*2-min(15,(m.cell or 0)//26)top=0
for _,p in ipairs(h.pp)do
if p.mate and p.mate>=2 then n=n+5 elseif not p.kin and p.rel>=70 then top=6 end
end
return clamp(n+top,1,100)end
local function verdict(n)return n>=85 and L(-8945)or n>=65 and L(-8946)
or n>=45 and L(-8947)or n>=25 and L(-8948)or L(-8949)end
local function epi(cause,town,nat,age)return S.cap(T(Hero.CAUSE[cause]or Hero.CAUSE.ill))..', '..T(town)..(nat and' ('..T(nat)..')'or'')..', '..S.years(age)
end
local function marks(top)local d,out=S.st.diary or{},{}for i=#d,1,-1 do
local e=d[i]local ru,en=S.Press.line(e,true),S.Press.line(e,false)if ru==en and type(e[3])~=type(e[4])then if S.ru then en=''else ru=''end end
if#out<top and e[2]=='life'and not e[5]and#ru<170 and not ru:find('^Новый год')and not en:find('^New year')then table.insert(out,1,{S.st.y0+e[1]//336,ru,en})end
end
return out
end
local function bury()local st,h,z=S.st,hero(),Z()local d=h.dead
if not d or d.rec then return end
d.rec,z.k0,d.sc,d.came=true,kind(),score(),1+(st.fam and#st.fam.kids or 0)+max(0,h.fame and h.fame[d.town]or 0)*4
for _,p in ipairs(h.pp)do if p.rel>=30 then d.came=d.came+1 end end
if z.dk and not z.ds then z.ds=1 end
local t,year,l=st.towns[d.town],st.y0+d.day//336,hall()l[#l+1]={n=nameP(h),f=h.sex==2,b=year-d.age,d=year,a=d.age,k=z.k0,ca=d.cause,sc=d.sc,c=Town.pair(t),l=natP(t),w=z.m.opus,x=marks(3)}if#l>24 then table.remove(l,1)end
S.keepFile('simhall.txt',S.dump(l))end
local die0=Hero.die
function Hero.die()die0();pcall(bury)end
local function measure(k,h,days)if k=='days'then return days elseif k=='mayor'then return h.mayor and 1 or 0 elseif k=='cash'then return h.cash
elseif k=='money'then return h.cash+h.bank elseif k=='seen'then return count(h.seen)
elseif k=='kids'or k=='grown'then
days=0
for _,c in ipairs(S.st.fam and S.st.fam.kids or{})do if k=='kids'or S.st.day-c.b>=18*336 then days=days+1 end end
return days
elseif k=='skill'then return h.skill elseif k=='edu'then return h.edu elseif k=='tier'then return h.mayor and 4 or h.job and h.job.tier or 0
elseif k=='fame'then return fameTop(h)elseif k=='home'then return h.home and h.home.own and 1 or 0 end
return Hero.age()end
local function dareOpen(z)local h=hero();return not z.dk and not h.dead and S.st.day-h.day0<=90 and#z.heads==0 end
local function dareNow(z,h)local d=D:get(22)[z.dk]
local k,days,lim=d[1],S.st.day-z.dd,d[6]or 0
if k=='pure'and h.jail or k=='home'and h.town~=z.dc or k=='free'and h.job then return false end
if measure(d[4],h,days)>=(k=='road'and z.dn or d[5])then return true end
if lim<0 and days>-lim or lim>0 and Hero.age()>=lim then return false end
end
local function dareTake(i)local st,h,z=S.st,hero(),Z()if not dareOpen(z)then return end
z.dk,z.dd,z.dc,z.dn=i,st.day,h.town,min(12,max(3,#st.towns-1))local d=D:get(22)[i]if i==1 then
S.pay('hero',{h.town,'folk'},h.cash,'gift');S.pay('bank',{h.town,'folk'},h.bank,'gift')
end
note({'2Bs','2Bs'},d[2],{sums(d[3][1]),sums(d[3][2])})S.save()end
scr.dares=function()local z,st,list=Z(),K().stars,D:get(22)local open,s=dareOpen(z),list[z.dk]local b={{'h',L(-8951)},{'s',L(-8952)..count(st)..L(-1324)..#list},
{'t',s and(z.ds==2 and L(-8953)or z.ds==1 and L(-8954)or L(-8955))..T(s[2])..'. '..sums(T(s[3]))or open and L(-8956)
or L(-8957)}}for i,d in ipairs(list)do
local name,what=T(d[2]),sums(T(d[3]))b[#b+1]=plate(name,what,open and ask(name..'?',what,L(-8958),dareTake,i),st[d[1]]and true or false)
end
return b
end
local function aimPair(a)local x=a[1]=='cap'and S.money(a[6])..'.'or'';return{a[3][1]..x,a[3][2]..x}end
local function gift(a)return'+1 '..S.lower(T(Hero.STATS[a[4]][1]))end
local function aimOf(id)for _,a in ipairs(D:get(23))do if a[1]==id then return a end end end
local function aimNow(a,z,h)return not(a[1]=='clean'and z.dirty)and min(100,measure(a[5],h)*100//a[6])or 0 end
local function aimTake(a)local z=Z()if#z.al>=3 or hero().dead then return end
if aimNow(a,z,hero())>=100 then S.note(L(-8959));return end
z.al[#z.al+1]=a[1]note({'2C0','2C0'},a[2],aimPair(a))S.save()end
scr.aims=function()local z,h=Z(),hero()local b,was={{'h',L(-8961)},{'s',L(-8962)..#z.al..L(-7632)}},{}
for _,id in ipairs(z.al)do
local a,d=aimOf(id),z.ad[id]was[id]=true
b[#b+1]={'s',T(a[2])..': '..T(aimPair(a))..' '..gift(a)}local v=aimNow(a,z,h)b[#b+1]={'bar',d and L(-8963)..d or'',d and 100 or v,d and''or a[1]=='clean'and z.dirty and L(-8964)or v..'%'}
end
if#z.al>=3 or h.dead then
b[#b+1]={'t',L(-8965)}
return b
end
b[#b+1]={'t',L(-8966)..(3-#z.al)..L(-8967)}for _,a in ipairs(D:get(23))do
if not was[a[1]]then
local name,what=T(a[2]),T(aimPair(a))
b[#b+1]=plate(name..' · '..gift(a),what,ask(name..'?',what..L(-8968),L(-5266),aimTake,a))end
end
return b
end
scr.obit=function()local st=S.st
local h=st and st.hero
local d=h and h.dead
if not d then return{}end
return{{'img',684,function(g,_,y)local z,Ti=Z(),S.Ties
local o,t,year,n=D:get(23+(z.k0 or 7)),st.towns[d.town],st.y0+d.day//336,d.sc or 1
U.mid(0,480,y,L(-8969),28,true)g:line(10,y+36,470,y+36);g:line(10,y+39,470,y+39);g:line(10,y+65,470,y+65);g:line(10,y+572,470,y+572)
U.mid(0,480,y+43,Town.name(t)..' · '..year..L(-8970),16)local s=T(o[(year+d.age)%2+1])U.mid(0,480,y+74,s,U.width(s,26)<=440 and 26 or 20,true)local py=y+114
g:rect(14,py,152,166);g:rect(17,py+3,146,160)S.Face.hero(g,20,py+5,1.38)
U.bold(180,py,fit(Hero.name(),22,284),22)U.text(180,py+30,(year-d.age)..' — '..year,19)para(epi(d.cause,Town.pair(t),natP(t),d.age)..'.',180,py+58,284,18,3)U.text(180,py+134,L(-8971)..(d.came or 1)..L(-8972),18)
py=para(T(o[3]),16,py+176,448,18,3)+4
local ok,a,b=pcall(Ti and Ti.words)if not(ok and type(a)=='table')then
for _,p in ipairs(h.pp)do if not p.kin and not p.mate and p.rel>=60 and(not b or p.rel>b.rel)then b=p end end
a=b and L(-8973)..P.name(b)..'.'
b=nil
end
for _,q in ipairs(type(a)=='table'and type(a[1])=='table'and a or{a,b})do py=para(T(q),16,py,448,18,3)+4 end
for _,e in ipairs(marks(4))do
if py<y+500 then U.bold(16,py,e[1]..'',16);py=para(S.L(e[2],e[3]),74,py,390,16,2)+3 end
end
local u,owe={},0
for _,p in ipairs(h.pp)do owe=owe+(p.lent or 0)end
if owe>0 then u[1]=L(-8974)..S.money(owe)end
for _,fn in ipairs(E.left)do u[#u+1]=fn()end
if u[1]and py<y+520 then para(L(-8975)..table.concat(u,', ')..'.',16,py+2,448,17,2)end
U.bold(16,y+582,fit(verdict(n),20,350),20);U.bold(376,y+578,n..'/100',28)
for i=0,4 do star(g,34+i*40,y+636,15,n>=10+i*18)end
if z.dk then U.text(230,y+626,fit(T(D:get(22)[z.dk][2])..(z.ds==2 and L(-8976)or L(-8977)),17,236),17)end
end}}end
local rtab=2
local function library(tab)return function()rtab,U.page=tab,1;if U.stack[#U.stack][1]~='roster'then U.go('roster')end end end
local dead0=scr.dead
scr.dead=function()local st=S.st
local h=st and st.hero
local old=dead0()local d=h and h.dead
if not d then return old end
local t,year=st.towns[d.town],st.y0+d.day//336
local b={{'h',L(-991)},{'h',Hero.name()},{'t',(year-d.age)..' — '..year..'. '..epi(d.cause,Town.pair(t),natP(t),d.age)..'.'},
{'t',L(-8978)..S.money(h.cash+h.bank)..'.'},{'gap',8}}b[#b+1]={'b',L(-8979),go('mortality')}for i=1,#old-1 do if old[i][1]=='b'then b[#b+1]=old[i]end end
b[#b+1]={'g',{L(-8980),go('obit')},{L(-8981),library(2)},
{L(-8982),function()U.home('start');U.go('creator')end},{L(-8983),function()U.home('start')end}}return b
end
local function part(e)return clamp(hero().cash//1000*e[2],e[3]*RATE,e[4]*RATE)end
local function say(v,a,g)return(T(v):gsub('{([nmg])}',function(k)if k=='n'then return T(a.n)elseif k=='g'then return g or''end
return a.w and T(a.w)or a.sr and L(-8984)or S.money(a.v or 0)end):gsub('{([^{}|]*)|([^{}|]*)}',a.f and'%2'or'%1'))
end
local function fx(e,a)local h,z,m=hero(),Z(),e.m
S.Self.apply(e,{as={st='_',m='_',cash='_'},why='ill',floor=12})z.hon=clamp(z.hon+(e.hon or 0),-100,100)z.relic=e.relic or z.relic
if e.st then h.stats=h.stats or{4,4,4,4,4,4};h.stats[e.st]=h.stats[e.st]+1 end
if e.will then z.will={k=e.will,n=e.will=='rich'and a.v or 50,by=S.year()+10}end
if not m then return end
local k=m[1]local n=k=='g'and(m[2]+S.rnd(m[3]))*RATE or k=='v'and a.v or part(m)if k=='f'and h.cash<n then return end
if k=='l'or k=='f'then
n=min(n,h.cash)S.pay('hero',{h.town,'folk'},n,'legacy')
else S.pay('world','hero',n,'legacy')end
return S.money(n)end
local function choose(a,o)local h=hero()if o.pay then
if h.cash<a.v then S.note(S.F(L(-256),S.money(a.v)));return false end
S.pay('hero',{h.town,'biz'},a.v,'legacy')
end
local r=o.try and(S.rnd(100)<=clamp(o.try[2]+(h.stats and h.stats[o.try[1]]or 4)*6,8,93)and o.ok or o.no)or o.luck and(S.rnd(100)<=o.luck and o.ok or o.no)or o
local g=fx(o,a)if r~=o then g=fx(r,a)or g end
return say(r.x,a,g)end
local PAGES='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local PAGE=setmetatable({t=function(a)return say(D:get(a.i).t,a)end,x=function(a)return say(D:get(a.i).x,a)end},{__index=function(_,k)local a=k=='o'and S.st.scenes[1].a
local o={}for i,q in ipairs(a and D:get(a.i).o or o)do o[i]={function()return say(q.l,a)end,function()return choose(a,q)end}end
return a and o
end})for id in PAGES:gmatch('%S+')do Scene.def(id,PAGE)end
local function push(id,a)a.i=31+#PAGES:sub(1,PAGES:find(id,1,true)):gsub('%S+','')return Scene.push(id,a)end
local TRACE={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local function clanWeek(z,h)local st=S.st
local day,y,f=st.day,S.year(),z.heads[#z.heads]if h.jail and z.will then z.will.bad=true end
if h.jail or h.army or Scene.waiting()>0 then return end
local a,w,id=f and{n=f.n,f=f.f},z.will,nil
if not f then
elseif z.due and day>=z.due then
local n=h.cash//RATE*3
local s=n>=100000 and 10000 or n>=10000 and 1000 or 100
a.v=max(2000,min(1000000,(n+s//2)//s*s))*RATE
if push('dy_will',a)then z.due=nil end
return
elseif z.r2 and day>=z.r2 then if push('dy_relic',a)then z.r2=nil end return
elseif w and(w.k=='rich'and h.cash+h.bank>=w.n or w.k=='fame'and(h.fame and h.fame[h.town]or 0)>=w.n or w.k=='pure'and not w.bad and y>=w.by)then
if push('dy_done',a)then z.will=nil;note({'2CP','2CP'})end
return
elseif w and(w.bad or y>w.by)then if push('dy_fail',a)then z.will=nil end return end
if day-h.day0<150 or S.hash(st.seed,day,93)%6>0 then return end
local out={}
if f and day-(z.fd or-999)>500 then
for k in('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+')do if not z.used[k]then out[#out+1]=k end end
end
if out[1]then
id=out[S.rnd(#out)]a.v=part({0,30,12,2500})if id=='dy_cousin'or id=='dy_rumble'then
local r=S.rnd(384)
a.f,a.n=r%2==0,nameP({sex=r%2+1,n=r%12+1,s=r//12%16+1})end
if push(id,a)then z.fd,z.used[id]=day,1 end
return
end
if day-(z.wd or-999)<=420 then return end
for i,e in ipairs(z.tr or{})do
if(z.used['t'..i]or 0)<2 then
for k in(y<e.b and'wo_seer'or y<e.d and''or TRACE[e.k]..(y-e.d<55 and y-e.d>=3 and'wo_old 'or'')..'wo_ghost'):gmatch('%S+')do
if not z.used[k]and(k~='wo_work'or e.w)then out[#out+1]=k;out[#out+1]=i end
end
end
end
if not out[1]then return end
local r=S.rnd(#out//2)*2
id,r=out[r-1],out[r]local e=z.tr[r]if push(id,{n=e.n,f=e.f,v=id=='wo_chest'and(90+S.rnd(200))*RATE or part({0,20,6,300}),w=id=='wo_work'and e.w or nil,sr=id=='wo_seer'or nil})then
z.wd,z.used[id],z.used['t'..r]=day,1,(z.used['t'..r]or 0)+1
note({'2CQ','2CQ'},e.n)end
end
S.on('week',function()local st=S.st
local h=st and st.hero
if not h or h.dead then return end
local z=Z()local m=z.m
m.top,m.fame,m.cell,m.mayor=max(m.top or 0,h.cash+h.bank),max(m.fame or 0,fameTop(h)),(m.cell or 0)+(h.jail and 1 or 0),m.mayor or h.mayor and true
z.dirty=z.dirty or h.jail and true
local r=z.dk and not z.ds and dareNow(z,h)if r or r==false and not z.ds then
local d,s=D:get(22)[z.dk],K().stars
z.ds=r and 2 or 1
if r then
s[d[1]]=(s[d[1]]or 0)+1
keepSave()S.Self.fame(h.town,8)note({'2CR','2CR'},d[2])
end
S.note(r and L(-8988)..T(d[2])..L(-8989)or L(-8990)..'. '..T(d[2])..L(-8991))
end
for _,id in ipairs(z.al)do
local a=not z.ad[id]and aimOf(id)if a and aimNow(a,z,h)>=100 then
z.ad[id]=S.year()note({'2CW','2CW'},a[2],Hero.STATS[a[4]][1])
end
end
clanWeek(z,h)end)local heirNow
S.on('begin',function()local st=S.st
local h=st and st.hero
if not h then return end
local z,l,k=Z(),hall(),K()z.tr={}for j=1,min(4,#l)do
local e=l[S.hash(st.seed,st.day,j)%#l+1]local dup=T(e.n)==T(nameP(h))for _,q in ipairs(z.tr)do dup=dup or q.n==e.n end
if not dup then z.tr[#z.tr+1]={n=e.n,f=e.f,b=e.b,d=e.d,k=e.k,w=e.w}end
end
if heirNow then return end
for i=#k.worlds,1,-1 do if k.worlds[i].seed==st.seed or i<#k.worlds-6 then table.remove(k.worlds,i)end end
k.worlds[#k.worlds+1]={seed=st.seed,y0=st.y0,nn=st.nn or 1,sz=st.sz,n=Town.pair(st.towns[1])}
keepSave()end)local make0=W.make
function W.make(seed,year,nn)local w=E.world
E.world=nil
local same=w and w.y0==year and w.nn==nn
if same then W.size(w.sz)end
return make0(same and w.seed or seed,year,nn)end
local WEIGHT={14,16,8,-18,8,0,3}local Fam=S.Family
local on=Fam and Fam.continueAs
if on then function Fam.continueAs(i)local st=S.st
local old=st.hero
local d=old.dead
heirNow=true
local r=on(i)heirNow=nil
if not(r and d)then return r end
local z,h=Z(),hero()local year,k=st.y0+d.day//336,z.k0 or 7
z.heads[#z.heads+1]={n=nameP(old),f=old.sex==2,b=year-d.age,d=year,age=min(70,d.age),look=old.look,k=k,w=z.m.opus}
if#z.heads>8 then table.remove(z.heads,1)end
z.hon=clamp(z.hon+WEIGHT[k],-100,100)S.Self.fame(h.town,z.hon//4)h.stats=h.stats or{4,4,4,4,4,4}if z.hon>=50 or z.hon<=-50 then h.stats[z.hon>0 and 5 or 1]=min(10,h.stats[z.hon>0 and 5 or 1]+1)end
for _,id in ipairs(z.al)do
local a=z.ad[id]and aimOf(id)if a then
h.stats[a[4]]=min(10,h.stats[a[4]]+1)note({'2CX','2CX'},Hero.STATS[a[4]][1],a[2])end
end
z.m,z.will,z.k0,z.al,z.ad,z.dirty,z.dk,z.ds,z.due,z.r2={},nil,nil,{},{},nil,nil,nil,st.day+5,st.day+60
S.save()return true
end end
scr.clan=function()local z=Z()local r,w,hon=z.relic,z.will,z.hon
local b={{'h',L(-8994)..Hero.name():match('%S+$')},{'s',L(-3651)..#z.heads+1},{'bar',L(-8995),(hon+100)//2,hon..''}}
if r then
b[4]={'s',L(-8996)..(r=='watch'and L(-8997)or r=='ring'and L(-8998)or L(-8999))}end
if w then
b[#b+1]={'t',(w.k=='rich'and L(-9000)..S.money(w.n)or w.k=='fame'and L(-9001)
or L(-9002))..L(-9003)..w.by..L(-9004)}end
b[#b+1]={'b',L(-9005),go('legacy')}for i=#z.heads,1,-1 do
local q=z.heads[i]
b[#b+1]={'img',120,function(g,x,y,wd)U.round(x,y,wd,112)g:rect(x+8,y+6,92,100)S.Face.who(g,x+10,y+8,0.8,q)U.bold(x+114,y+10,fit(T(q.n),20,wd-122),20)U.text(x+114,y+38,fit(q.b..' — '..q.d..' · '..T(D:get(23+q.k)[4]),18,wd-122),18)if q.w then para('«'..T(q.w)..'»',x+114,y+64,wd-124,16,2)end
end}end
return b
end
local function slotDo(a)local i,c,k=a[2],ctx.storage,K()local f='sim'..i..'.txt'local old=k.slots[i]local other=old and old.alt
if a[1]==1 then
local alt=old and not other or nil
if not(S.save()and S.writeFile(alt and f..'b'or f,S.saved()))then
S.note(L(-9006));return
end
local entry=meta()entry.alt=alt
k.slots[i]=entry
if not keepSave()then
k.slots[i]=old
S.note(L(-9007));return
end
S.note(L(-9008)..i..'.')return
elseif a[1]==2 then
if i==0 then S.forget()else pcall(c.remove,c,f);pcall(c.remove,c,f..'b')end
k.slots[i]=nil
else
local ok,s=pcall(c.read,c,other and f..'b'or f)if not(i>0 and ok and S.restore(s)or i==0 and S.load())then
S.note(L(-9009))
return
end
k.slots[0]=meta()U.home(hero().dead and'dead'or'hero')end
if not keepSave()then S.note(L(-9007))end
end
local function now(a)return function()slotDo(a)end end
scr.slots=function()local sl=K().slots
local h=S.st and S.st.hero
local live=h and not h.dead
local b={{'h',L(-9010)}}for i=0,5 do
local s=i==0 and live and meta()or sl[i]local what,g=s and T(s.n)..', '..dateOf(s),{'g'}b[#b+1]={'s',(i==0 and L(-9011)or L(-9012)..i)..': '..(s and what..' · '..T(s.c)..' · '..S.money(s.cash)or L(-9013))}
if s and not(i==0 and live)then
g[2]={L(-9014),ask(L(-9015)..i..'?',L(-9016),L(-9014),slotDo,{0,i})}
end
if live and i>0 then
g[#g+1]={L(-9017),s and ask(L(-9018)..i..'?',what..L(-9019),L(-9020),slotDo,{1,i})or now({1,i})}end
if s and(i>0 or not live)then
g[#g+1]={L(-9021),ask(L(-9022),what..L(-9023),L(-9021),slotDo,{2,i})}end
if g[2]then b[#b+1]=g end
end
return b
end
S.on('saved',function()
local st=S.st
local m=K().slots[0]if not m or m.day//28~=st.day//28 or m.y0~=st.y0 or m.seed~=st.seed then
keep.slots[0]=meta()keepSave()end
end)S.on('forgot',function()K().slots[0]=nil
keepSave()end)local function lifeLine(e)return epi(e.ca,e.c,e.l,e.a)end
local function useWorld(e)
local C=S.Create
E.world,C.year,C.nations,C.code=e,e.y0,e.nn,''U.home('start');U.go('creator')end
scr.roster=function()local list=rtab==1 and K().worlds or hall()local b={{'h',L(-9024)},U.tabs({L(-9025),L(-9026)},rtab,function(k)library(k)()end)}
if not list[1]then
b[3]={'t',rtab==1 and L(-9027)or L(-9028)}end
for i=#list,1,-1 do
local e=list[i]local s=rtab==1 and L(-9029)..e.nn..' · #'..e.seed or lifeLine(e)
b[#b+1]=rtab==1 and plate(T(e.n)..'  ·  '..e.y0,s,ask(T(e.n)..'?',s,L(-9030),useWorld,e))or plate(T(e.n)..' ('..e.b..' — '..e.d..')',s,go('bio',i))end
return b
end
scr.bio=function(i)local e=hall()[i]if not e then return{{'h',L(-9031)}}end
local b={{'h',L(-9032)},{'t',T(e.n)..' ('..e.b..' — '..e.d..'), '..T(D:get(23+e.k)[4])..'. '..lifeLine(e)..'.'},{'t',verdict(e.sc)..': '..e.sc..'/100.'},{'t',e.w and'«'..T(e.w)..'»'or''}}for _,m in ipairs(e.x)do local s=S.L(m[2],m[3]);if s~=''then b[#b+1]={'s',m[1]..' · '..s}end end
return b
end
local function stepDone(k,h)local n=0
for _,p in ipairs(h.pp)do if p.mate then n=9 elseif not p.kin then n=n+1 end end
return({h.home,h.job or h.mayor,h.shifts>=6,h.cash+h.bank>=50*RATE,h.edu>=2 or h.learnt>0,n>=2,n>=9 or#Z().al>=3 or h.home and h.home.own})[k]
end
local function topic(n)return function()U.stack[#U.stack][2]=n;U.page=1 end end
scr.help=function(k)local list=D:get(21)if not k then
return{{'h',L(-9033)},{'img',560,function(_,x,y,w)local cw=(w-8)//2
for i,d in ipairs(list)do
local bx,by=x+(i-1)%2*(cw+8),y+(i-1)//2*56
U.round(bx,by,cw,50);U.foot(bx,by,cw,50)U.bold(bx+8,by+3,fit(T(d[1]),17,cw-14),17)U.text(bx+8,by+27,fit(T(d[2]),14,cw-14),14)U.hit(bx,by,cw,50,topic(i))end
end}}end
local b,h={{'h',T(list[k][1])}},S.st and S.st.hero
local live,told=h and not h.dead,0
for i,s in ipairs(D:get(k))do
if k>1 then b[#b+1]={'t',sums(T(s))};b[#b+1]={'gap',8}else
local done=live and stepDone(i,h)b[#b+1]={'img',30,function(g,x,y)g:rect(x,y+2,20,20)if done then U.fill(x+4,y+6,12,12)end
U.bold(x+32,y,sums(T(s[1])),20)end}if not done and told<4 then b[#b+1]={'s',sums(T(s[2]))}end
if not done then told=told+1 end
end
end
b[#b+1]={'g',{L(-9034),topic(nil)},{L(-9035),topic(k%#list+1)}}return b
end
scr.menu=function()local st=S.st
local live=st and st.hero and not st.hero.dead
return{{'h',L(-9036)},{'b',L(-9010),go('slots')},
{'b',L(-9037),library(1)},{'b',L(-9033),go('help')},{'b',L(-9038),function()S.setLang(not S.ru)end},{'b',L(-783),go('log')},
{'b',L(-9039),go('creator')},{'b',L(-9040),function()if not live or S.save()then U.home('start')end end},{'b',L(-9041),function()if live and not S.save()then return end
S.note(L(-9042))
pcall(ctx.quit,ctx)end},{'s','Life17 '..S.ver..(st and L(-9043)..st.seed or'')..' · '..S.memKB()..' KB'}}end
local start0=scr.start
scr.start=function()local b=start0()table.insert(b,{'g',{L(-9010),go('slots')},{L(-9024),library(2)},
{L(-9033),go('help')},{S.ru and'English'or'Русский',function()S.setLang(not S.ru)end},{L(-9044),function()if S.st and S.st.hero and not S.st.hero.dead and not S.save()then return end;S.note(L(-9042));pcall(ctx.quit,ctx)end}})
return b
end
local n=#U.dealsMore
U.dealsMore[n+1]={{'2C1','2C1'},'aims'}U.dealsMore[n+2]={{'2Bt','2Bt'},'dares'}U.dealsMore[n+3]={{'2DL','2DL'},'clan'}end
do
local S=Sim
local L,U,Hero,Town,P,Scene,W,rnd=S.L,S.U,S.Hero,S.Town,S.People,S.Scene,S.W,S.rnd
local clamp,min,max,T=S.clamp,math.min,math.max,S.T
local function hero()return S.st.hero end
local function day()return S.st.day end
local D=S.data(14076,76,76,nil)local function Z()local st=S.st
local z=st.dr
if not z then z={d0=st.hero.day0,past={},o={},z={w=st.day+40+rnd(120)}};st.dr=z end
return z
end
local function note(i,t)local p=D:get(76)[i];S.Press.note('life',{p[1],p[2]},0,{t[1],t[2]})end
local function say(v,a,s)
local str=T(v)if str:find('{',1,true)then
local i,c,m=(a.f and 12 or 0)+(a.n or 1),D:get(75),a.m
m=type(m)=='number'and S.money(m)or T(m)or''str=str:gsub('{(%a)}',{n=a.n and P.name(a)or'',g=c[1][i],v=c[2][i],m=m,s=S.money(s or a.v or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',a.f and'%2'or'%1')
end
return(str:gsub('<([^<>|]*)|([^<>|]*)>',hero().sex==2 and'%2'or'%1'))end
local function try(i,base)return rnd(100)<=(i>0 and clamp(base+(Hero.q(i)+5)*6,8,92)or base)end
local function part(pct,lo,top)return max(lo*40,min(hero().cash//100*pct,top*40))end
local function person(f)return{f=f,n=rnd(12),s=rnd(16),age=max(18,Hero.age()+rnd(21)-9)}end
local function befriend(a,tid,rel,lbl)local t=S.st.towns[tid]local p={f=a.f,n=a.n,s=a.s,age=a.age or 30,town=tid,rel=rel,met=day(),last=day(),lent=0,home=0,work=0,dr={lbl[1],lbl[2]}}
local n,m=0,0
for i=1,#t.plots do
if Town.isOpen(t,i)then
local k=Town.at(t,i)if k.cap>0 then n=n+1;if rnd(n)==1 then p.home=i end end
if k.jobs>0 then m=m+1;if rnd(m)==1 then p.work=i end end
end
end
if P.add(p,true)then return P.name(p)end
end
local function skill(w)return max(S.Body.craft(w.c[1]),S.Body.craft(w.c[2])*8//10)end
local function odds(d)return clamp(28+(Hero.q(D:get(d.k).b[2])+5)*6,10,90)end
local push,act
local function fx(e,a,kind)if not e then return''end
local h,z,out=hero(),Z(),{}local d,o,x=z.d,z.o,z.z
local s=e.gain==1 and(a.v or 0)or e.gain and(e.gain[1]+rnd(e.gain[2])*100)*40 or 0
local c=e.cost and min(h.cash,e.cost>1 and e.cost*40 or a.v or 0)or e.part and min(h.cash,part(10,5,3000))or 0
if c>0 then S.pay('hero',e.part and'world'or{h.town,'folk'},c,'dream')end
if s>0 then S.pay(S.st.towns[h.town].folk<s and'world'or{h.town,'folk'},'hero',s,'dream')end
S.Self.apply(e,{as={satiety='food',gain='_',cost='_',part='_',q='_',cash='_',fund='_'},floor=8})out[1]=e.x and say(e.x,a,s)c=e.fund and d and e.fund*40
if c then
if c<0 then c=-min(d.fund,-c);if c<0 then S.pay('world',{d.home,'folk'},-c,'dream')end end
d.fund=d.fund+c
if c~=0 then out[#out+1]=(c>0 and'+'or'-')..S.money(math.abs(c))..L(-9600)end
end
c=e.fame
if c then out[#out+1]=L(-9601)..(c>0 and'+'or'')..c..'.'end
c=e.q
if c and kind==1 then
o.q=clamp(o.q+c,0,100)out[#out+1]=c>0 and L(-9602)or c<0 and L(-9603)or nil
elseif c and kind==2 then
x.q=clamp(x.q+c,0,100)if c>0 then out[#out+1]=L(-9604)end
elseif c and d then d.q=clamp(d.q+c,0,100)end
if e.dust and d then d.pr,d.since=min(100,d.pr+e.dust),day()end
o.pr,x.fin=e.pr or o.pr,e.fin or x.fin
if e.kin then
local name=befriend(a,h.town,e.rel,e.kin)if name then out[#out+1]=S.F(L(-8569),name)end
end
c=e.finish
if c then
local w=D:get(42+o.k)local q=o.q+rnd(17)-9
local f=q>=80 and 3 or q>=48 and 2 or 1
local big,nat=({4,18,40})[f],W.natOf(Hero.town())
o.fin,o.turn=f,nil
for _,t in ipairs(S.st.towns)do
if W.natOf(t)==nat then S.Self.fame(t.id,c==2 and big//4 or t.id==h.town and big or big//2)end
end
o.inc,o.left=(({1,10,35})[f]+skill(w)//8*f)*40,({40,250,700})[f]Hero.fx({mood=({-8,15,35})[f]})if f>=2 then S.End.mark('opus',{w.t[1],w.t[2]})end
note(4-f,w.t)out[#out+1]=T(w.r[f])..(c==2 and L(-9605)or'')end
return table.concat(out,' ')end
local O={}for i=1,3 do
O[i]={function(a)return say(D:get(a.key).o[i][1],a)end,function(a)
local o,z=D:get(a.key).o[i],Z()local r,d=o[2],z.d
if r then
if not d or d.st then return''end
local ok=r[1]==0 or try(r[1],r[2])d.q=clamp(d.q+(ok and r[3]or r[4]),0,100)r=fx(ok and r[5]or r[6],a)return say((ok or not o[4])and o[3]or o[4],a)..(r~=''and' '..r or'')..' '..act(12)
end
r=o.c
r=fx((not r or try(r[1],r[2])and(not r[3]or z.z.q>=55))and o.y or o.n or o.y,a,a.key>=59 and 2 or a.key>=49 and 1)if not o.y.ask then return r end
table.remove(S.st.scenes,1)U.back();U.go('dream')S.note(r)return false
end}end
local DEF={o=O,who=function(a)return a.n and a end,
t=function(a)return T(a.g and D:get(37).t[a.g]or D:get(a.key).t)end,x=function(a)return say(a.g and D:get(30+a.id)[a.g]or D:get(a.key).x,a)end}Scene.def('dr3',DEF)Scene.def('dr2',setmetatable({o={O[1],O[2]}},{__index=DEF}))function push(key,a)a.key=key;return Scene.push('dr'..#D:get(key).o,a)end
local function conds(d)local out,all,h,cl={},true,hero(),D:get(42)for _,c in ipairs(D:get(d.k).ch[d.ch][3])do
local k,n,v,town=c[1],c[2],0,nil
if k=='fund'then v,n=d.fund,n*40
elseif k=='fame'then town=d.home;v=max(0,h.fame and h.fame[town]or 0)elseif k=='pals'then for _,p in ipairs(h.pp)do if not p.kin and(p.rel or 0)>=35 then v=v+1 end end
elseif k=='craft'then for _,q in pairs(h.crafts or{})do v=max(v,q//100)end
elseif k=='fight'then v=S.Body.craft(24)elseif k=='wins'then v=S.st.mil and S.st.mil.rw or 0
elseif k=='seen'then
for _ in pairs(h.seen)do v=v+1 end
n=min(n,max(2,#S.st.towns*n//18))elseif k=='fit'then v=h.health
elseif k=='days'then v=min(n,day()-d.since)else town=k=='here'and d.c or d.home;v=h.town==town and not S.st.way and 1 or 0 end
out[#out+1]={T(cl[k])..(town and Town.name(S.st.towns[town])or''),v,n,k=='fund'}if v<n then all=false end
end
return out,all
end
function act(op,x,y)
local z,h,now,st=Z(),hero(),day(),S.st
local d,o,s=z.d,z.o,z.z
local mins=not y and(op==4 and x*60+60 or op==11 and 240-x*60)if mins and(h.jail or h.army or st.way)then return L(-8614)end
if mins and st.min+mins>S.DAY then return L(-466)end
if d and d.st then d=nil end
local w=d and D:get(d.k)if op==1 then
if z.d then return end
z.d={k=x,ch=1,pr=0,fund=0,q=50,p=person(x~=2 and rnd(2)==1),home=h.town,c=h.town,since=now,rest=0,did=-99}if x==2 then act(15)end
note(4,D:get(x).t)elseif op==2 and d then
if d.fund>0 then S.pay('world','hero',d.fund,'dream')end
Hero.fx({mood=-10})note(5,w.t)z.d,z.free=nil,now+336
elseif op==3 and d then
x=min(x,h.cash)if x<=0 then return L(-9606)end
S.pay('hero','world',x,'dream')d.fund=d.fund+x
elseif op==4 and d and now>=d.rest and now-d.did>=10 and d.pr<100 then
local e=x*8+2
if h.energy<e+6 then return L(-1450)end
st.min,d.did=st.min+(mins or 0),now
Hero.fx({energy=-e})if x==1 then d.pr=min(100,d.pr+12);return L(-9607)end
if rnd(100)<=odds(d)then d.pr=min(100,d.pr+30);d.q=min(100,d.q+1);return L(-9608)end
d.pr=max(0,d.pr-4)Hero.fx({mood=-6})return L(-9609)elseif op==5 and d and d.pr>=100 and now>=d.rest and Scene.waiting()==0 and select(2,conds(d))then
local p=d.p
d.need=0
for _,c in ipairs(w.ch[d.ch][3])do if c[1]=='fund'then d.need=c[2]*40 end end
if push(2+d.k*4+d.ch,{f=p.f,n=p.n,s=p.s,age=p.age,c=d.k==2 and d.c or d.home})and x then U.go('scene')end
elseif op==14 then U.go(x,y)elseif op==15 then
local list,nat={},W.natOf(st.towns[d.c])for _,t in ipairs(st.towns)do if t.id~=d.c and W.natOf(t)==nat and not(st.tl and st.tl[t.id]or{}).gone then list[#list+1]=t.id end end
if list[1]then d.c=list[rnd(#list)]end
elseif op==16 then
w=D:get(42+o.k)local top=42+skill(w)*45//100
o.did,o.pr=now,o.pr+x
if y<0 or o.q<top then o.q=clamp(o.q+(y<0 and y or min(y,top-o.q)),0,100)end
S.Body.gain(w.c[1],60)if o.pr>=100 then o.pr,o.turn=100,now+1 end
elseif op==6 then z.past[#z.past+1]={z.d.k,z.d.st};z.d=nil
elseif op==7 then z.o={inc=o.inc,left=o.left}elseif op==8 then x.auto=not x.auto or nil
elseif op==9 then
w=D:get(42+x)if o.k and not o.fin or skill(w)<35 then return end
z.o={k=x,st=1,pr=0,q=38+skill(w)//8,inc=o.inc,left=o.left}
note(6,w.t)elseif op==11 and o.k and not o.fin and not o.turn and now-(o.did or-99)>=7 then
w=D:get(42+o.k)local n,q=part(2,6,400),o.q
if x==3 and h.cash<n then return S.F(L(-256),S.money(n))end
if x<3 and h.energy<20 then return L(-9610)end
st.min=st.min+mins
if x==3 then
S.pay('hero',{h.town,'folk'},n,'dream')o.did,o.q=now,min(100,q+4)return(q>=70 and L(-9611)or q>=48 and L(-9612)
or L(-9613))..L(-9614)..o.q..'/100.'end
Hero.fx({energy=x==1 and-12 or-14})n=skill(w)if x==1 then
q=rnd(100)<=35+n//2+(Hero.q(6)+5)*2
act(16,5+n//34,q and 2 or 0)return q and L(-9615)or L(-9616)
end
q=rnd(100)<=62-n//3
act(16,10+n//25,q and-2 or 0)return q and L(-9617)or L(-9618)elseif op==12 and d then
local paid=min(d.need or 0,d.fund)
if paid>0 then S.pay('world',{d.home,'biz'},paid,'dream')end
d.fund,d.need=d.fund-paid,nil
if d.ch>=4 then act(13);return L(-9619)end
d.ch,d.pr,d.rest,d.since=d.ch+1,0,now+(w.last and 200+rnd(250)or 450+rnd(600)),now
if d.k==2 then act(15)end
return L(-9620)..T(w.ch[d.ch][1])..L(-9621)elseif op==13 and d then
local g,k,f,p=d.q>=75 and 3 or d.q>=42 and 2 or 1,d.k,h.fame or{},d.p
local t=S.st.towns[d.home]d.st,d.e,h.fame=g,now,f
if d.fund>0 then S.pay('world','hero',d.fund,'dream');d.fund=0 end
note(10-g,w.t)if g>1 then
if k~=2 and k~=4 then f[t.id]=(f[t.id]or 0)+(k==3 and 15 or 20)*(g-1)end
if k==3 and g==3 then fx({gain=1},{v=24000})end
if k==2 then befriend(p,d.c,45*(g-1),D:get(76)[10])end
if k==4 and not(h.home and h.home.own and h.home.town==t.id)then
for i=1,#t.plots do
local kd,q=Town.at(t,i)if kd and kd.cap>0 and kd.cap<=8 and Town.isOpen(t,i)and Town.ownerOf(q)==0 then
S.st.outside=S.st.outside+Town.numOf(q)t.plots[i]=Town.setCond((q&~(255<<8))|2<<16,8)Town.touch(t)h.home={town=t.id,plot=i,own=true}
break
end
end
end
end
push(g==1 and 38 or 39,{f=p.f,n=p.n,s=p.s,age=p.age,g=g,id=k})end
end
S.on('week',function()local st=S.st
local h=st and st.hero
if not h or h.dead then return end
local z,now=Z(),st.day
local d,o,x=z.d,z.o,z.z
if(o.left or 0)>0 then o.left=o.left-1;S.pay('world','hero',o.inc,'royalty')end
if h.jail or h.army or st.way then return end
if d and(d.st or 0)>1 then Hero.fx({mood=d.st==3 and 3 or 1})end
if d and d.st then d=nil end
local free=Scene.waiting()==0
if not d then
if free and not z.d and not z.ask and Hero.age()>=17 and now-h.day0>=60 then z.ask=true;push(40,{})end
else
local w=D:get(d.k)if d.auto and h.energy>=40 then act(4,1,true)end
if w.last and Hero.age()>w.last then d.q,d.ch=max(0,d.q-40),4;act(13)elseif now-d.since>1680+(d.ch==1 and 336 or 0)then if free then push(41,{m=w.t})end
else act(5)end
end
if o.k and not o.fin then
local w=D:get(42+o.k)
if o.auto and not o.turn and now-(o.did or-99)>=7 and h.energy>=45 then Hero.fx({energy=-10});act(16,4+skill(w)//40,rnd(3)==1 and 1 or 0)end
if o.turn and now>=o.turn and Scene.waiting()==0 then
local a,p={m=w.t,v=o.st==4 and part(50,250,20000)or part(5,15,1500)},person(rnd(2)==1)
if o.st==3 then a.f,a.n,a.s,a.age=p.f,p.n,p.s,p.age end
if push(48+o.st,a)then
if o.st<5 then o.st,o.pr,o.turn=o.st+1,0,nil else o.turn=now+200 end
end
end
end
if x.none or x.fin or Scene.waiting()>0 then return end
if not x.k then
if now>=(x.w or 0)then
local k=rnd(4)x.k,x.n,x.q,x.p,x.nx=k,0,0,person(k==1 or k==3 and h.sex==2),now+250+rnd(300)
note(11,D:get(53+k).t)end
return
end
if x.n==4 then x.n=3 end
if now>=x.nx then
local v,p=x.k==4 and(x.n>=3 and 900+rnd(12)*100 or 10+rnd(20))*40 or nil,x.p
if push(55+x.k*4+min(x.n,3),{f=p.f,n=p.n,s=p.s,age=p.age,v=v,m=v})then x.n,x.nx=x.n+1,now+420+rnd(500)end
end
end)S.on('begin',function()local st=S.st
local z,h=st and st.dr,st and st.hero
if not z or not h or z.d0==h.day0 then return end
local d=z.d
if d and(d.st or d.k==2)then z.d,z.ask=nil,nil end
if z.d then z.d.did,z.d.since=-99,st.day end
z.d0,z.past,z.free=h.day0,{},nil
z.o={inc=z.o.inc,left=z.o.left}
z.z={none=rnd(2)==1 or nil,w=st.day+500}end)if S.End then table.insert(S.End.left,function()local z=S.st.dr
if not z then return end
local u,d,o,x={},z.d,z.o,z.z
if d and not d.st then u[1]=S.F(L(-9622),T(D:get(d.k).t))end
if o.k and not o.fin then u[#u+1]=S.F(L(-9623),T(D:get(42+o.k).t))end
if x.k and not x.fin then u[#u+1]=S.F(L(-9624),T(D:get(53+x.k).t))end
return u[1]and table.concat(u,', ')or nil
end)end
local function cb(op,x,y)return function()local r=act(op,x,y);if type(r)=='string'and r~=''then S.note(r)end end end
local function box(g,x,y,on,s,bold)U.round(x,y+4,16,16,3)if on then for k=0,1 do g:polyline({x+3,y+12+k,x+7,y+16+k,x+13,y+7+k})end end;(bold and U.bold or U.text)(x+26,y,s,19)end
local function sure(t,x,yes,op,a)return U.screens.ask({t,x,yes,function()act(op,a)end})end
U.screens.dream=function(arg)local z,now=Z(),day()local d=z.d
if arg==0 then return sure(L(-9625),L(-9626),L(-9627),2)end
if arg then
local w=D:get(arg)return sure(T(w.t)..'?',T(w.x)..L(-9628)..S.money(w.cost*40)..'.',L(-9629),1,arg)end
if not d then
local b={{'h',L(-9630)},{'s',L(-9631)},
{'t',L(-9632)}}if(z.free or 0)>now then b[4]={'t',L(-9633)..z.free-now..'.'};return b end
for k=1,6 do
local w,was=D:get(k),nil
for _,q in ipairs(z.past)do was=was or q[1]==k end
b[#b+1]={'b',T(w.t),cb(14,'dream',k),L(-9634)..S.money(w.cost*40),was and L(-9635)or w.last and Hero.age()>w.last-8 and L(-9636)or nil}
b[#b+1]={'s',T(w.x)}end
return b
end
local w=D:get(d.k)if d.st then
local left=336-now+d.e
return{{'h',T(w.t)},{'s',T(D:get(37).t[d.st])},{'t',say(D:get(30+d.k)[d.st],d.p)},left>0 and{'t',L(-9637)..left..'.'}or{'b',L(-9638),cb(6)}}
end
local c,cs,all=w.ch[d.ch],conds(d)local wait=10-now+d.did
local b={{'h',T(w.t)},{'s',L(-1323)..d.ch..L(-9639)},{'h',T(c[1])},{'t',say(c[2],d.p)},now<d.rest and{'note',L(-9640)..d.rest-now..L(-9641)}
or{'bar',L(-4991),d.pr},{'img',#cs*26+4,function(g,x,y)for i,q in ipairs(cs)do
local yy=y+(i-1)*26
box(g,x,yy,q[2]>=q[3],q[1])U.text(x+296,yy,q[3]==1 and(q[2]>=1 and L(-9642)or L(-4278))or q[4]and S.money(q[2])..' / '..S.money(q[3])or q[2]..' / '..q[3],18)
end
end}}if now<d.rest then
elseif d.pr>=100 then b[7]=all and{'b',L(-9643),cb(5,1)}or{'t',L(-9644)}elseif wait>0 then b[7]={'s',L(-9645)..wait}
else
b[7]={'b',T(w.w),cb(4,1)}b[8]={'s',L(-9646)}b[9]={'b',T(w.b[1]),cb(4,2)}b[10]={'s',L(-9647)..T(D:get(42).odds[(100-odds(d))//20+1])..L(-9648)}
end
b[#b+1]={'s',L(-9649)}b[#b+1]={'g',{S.money(400),cb(3,400)},{S.money(4000),cb(3,4000)},{S.money(40000),cb(3,40000)}}b[#b+1]={'b',d.auto and L(-9650)or L(-9651),cb(8,d)}
if d.k==2 and hero().town~=d.c then b[#b+1]={'b',L(-1334),cb(14,'trip',d.c)}end
b[#b+1]={'b',L(-9652),cb(14,'dream',0)}return b
end
U.screens.opus=function(arg)local o=Z().o
if arg then local w=D:get(42+arg);return sure(T(w.t)..'?',T(w.x),L(-9653),9,arg)end
local b={{'h',L(-9654)}}if not o.k then
b[2]={'s',L(-9655)}b[3]={'t',L(-9656)}
for i=1,6 do
local w=D:get(42+i)local n=skill(w)local cn=T(w.cn[1])..L(-9657)..T(w.cn[2])..': '..n..' / 35'b[#b+1]={'b',T(w.t),cb(14,'opus',i),nil,n<35 and cn or nil}b[#b+1]={'s',T(w.x)..(n<35 and''or' ('..cn..')')}end
return b
end
local w=D:get(42+o.k)
local st,fin,wait=o.st,o.fin,7-day()+(o.did or-99)b[2],b[3]={'s',T(w.t)},{'t',T(w.x)}b[4]={'img',144,function(g,x,y)for i=1,5 do box(g,x,y+(i-1)*28,fin or i<st,T(w.s[i]),i==st and not fin)end end}if fin then
b[5]={'t',T(w.r[fin])..((o.left or 0)>0 and L(-9658)..S.money(o.inc)..'.'or'')}
b[6]={'b',L(-9659),cb(7)}return b
end
b[5]={'bar',L(-4991),max(0,o.pr)}if o.turn then b[6]={'t',L(-9660)}elseif wait>0 then b[6]={'s',L(-9661)..wait}
else
b[6]={'b',L(-9662),cb(11,1)}b[7]={'s',L(-9663)}b[8]={'b',L(-9664),cb(11,2)}b[9]={'s',L(-9665)}
b[10]={'b',L(-9666),cb(11,3),S.money(part(2,6,400))}b[11]={'s',L(-9667)}end
b[#b+1]={'b',o.auto and L(-9650)or L(-9651),cb(8,o)}
return b
end
local more=U.dealsMore
more[#more+1]={{'2N4','2N4'},'dream'}more[#more+1]={{'2N5','2N5'},'opus'}U.personMore[#U.personMore+1]=function(b,p)if p.dr then b[#b+1]={'s',S.cap(T(p.dr))}end end
end
do
local S=Sim
local L,U,Hero,Town,Scene,P=S.L,S.U,S.Hero,S.Town,S.Scene,S.People
local scr,clamp,min,max=U.screens,S.clamp,math.min,math.max
local RATE=S.Story and S.Story.RATE or 40
local function T(v)if type(v)=='table'then return L(v[1],v[2])end return v or''end
local function hero()return S.st.hero end
local function rnd(n)return S.rnd(n)end
local NAMES=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 '
local D=S.data(14152,138,138,nil)local function get(k)local i=NAMES:find(' '..k..' ',1,true);return i and D:get(select(2,NAMES:sub(1,i):gsub('%S+',''))+1)end
local ERAS='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local function eraRow(want)local i=0
for r in ERAS:gmatch('[^|]+')do
i=i+1
local e={r:match('^(%a+) (%d+) (%S+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+) (.*)$')}if i==want or e[1]==want then for k=2,9 do e[k]=math.tointeger(tonumber(e[k]))end;e.i=i;return e end
end
end
local cy,ce
local function era()local y=S.st and S.year()or 1900
if y~=cy then cy,ce=y,eraRow(1);for i=2,9 do local e=eraRow(i);if y>=e[2]then ce=e end end end
return ce
end
local BACK=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local YRS=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function Z()local st=S.st
local z=st.ech or{}st.ech=z
if not z.due then z.due,z.sown,z.did,z.done,z.nx,z.last={},{},{},z.done or{},st.day+80+rnd(200),st.day-30 end
return z
end
local function say(v,a,sum)local s=T(v):gsub('%$(%d+)',function(n)return S.money(tonumber(n)*RATE)end)
if s:find('{',1,true)then
local name=a.n and P.name(a)or''s=s:gsub('{([nvmstc])}',function(k)if k=='n'then return name elseif k=='s'then return sum or''elseif k=='c'then return Town.name(Hero.town())elseif k=='v'then
local n=name:match('^%S+')or''local x=n:match('^(.*)а$')
if not S.ru then return n elseif x then return x..((x:find('ж$')or x:find('ш$')or x:find('ч$')or x:find('щ$')or x:find('ц$'))and'ей'or'ой')end
x=n:match('^(.*)я$')if x then return x..'ей'end
x=n:match('^(.*)й$')or n:match('^(.*)ь$')return x and x..'ем'or n..'ом'elseif k=='t'then return T(get('ea_'..(a.e or'net')).t)
elseif a.q then return T(get('ask')[a.q])end
return tostring(a.m or'')end)s=s:gsub('{([^{}|]*)|([^{}|]*)}',a.f and'%2'or'%1')end
return(s:gsub('<([^<>|]*)|([^<>|]*)>',hero().sex==2 and'%2'or'%1'))end
local function part(p)return clamp(hero().cash//100*p[1],p[2]*RATE,(p[3]or 60000)*RATE)end
local function office()local c=S.st.civ;return c and c.of end
local function cost(o,a)local of=o.back and office()return o.p and part(o.p)or(o.pv or o.put and not Z().lend)and a.v or o.pn and o.pn*RATE or of and min(of.took,max(60*RATE,hero().cash//10*4))end
local function case()return S.Law and S.Law.case(S.W.natOf(Hero.town()))end
local function anyone(man)local r=rnd(100000);return{n=r%12+1,s=r//12%16+1,f=not man and r//192%2==1}end
local function signed(v)return(v>0 and'+'or'')..v end
local function apply(f,a,r)local st,h,z=S.st,hero(),Z()local t=Hero.town()local c=f.g and(f.g[1]+rnd(f.g[2]))*RATE or(a.v or 0)*(f.gv or 0)//10+(f.gp and part(f.gp)or 0)
if c>0 then
local k=f.src or'folk'S.pay(k~='world'and t[k]>=c and{t.id,k}or'world','hero',c,'echo');r.m,r.s=r.m+c,S.money(c)end
local of=office()c=min(h.cash,(f.burn or f.lose)and a.v or not f.put and cost(f,a)or 0)if c>0 then
S.pay('hero',f.back and{of.c,'gov'}or f.burn and'world'or{t.id,f.to or'folk'},c,'echo');r.m,r.s=r.m-c,S.money(c)
if f.back then of.took,of.susp=of.took-c,max(0,of.susp-25)end
end
if f.heal then h.ill=nil end
local _,got=S.Self.apply(f,{as={st='stats',mark='_',cash='_',case='_',raise='_',quit='_',food='_',stock='_',cond='_',trust='_'},why='ill'})for _,k in ipairs({'mood','health','energy'})do r[k]=(r[k]or 0)+(got[k]or 0)end
if f.fame then r.fame=(r.fame or 0)+f.fame end
if f.raise and h.job then
local n=Hero.pay(st.towns[h.job.town],h.job.tier,h.job.plot)*f.raise//100
h.job.plus=(h.job.plus or 0)+n
r.t[#r.t+1]=(n>=0 and L(-10607)or L(-10608))..S.money(n>=0 and n or-n)..L(-1582)
end
if f.doc then z.doc,z.dd={a.n,a.s,a.f},st.day+336 end
if f.pal and#h.pp<P.MAX()then
if not a.n then local q=anyone();a.n,a.s,a.f=q.n,q.s,q.f end
local home,work=0,0
for i=1,#t.plots do
local k,p=Town.at(t,i)if k and Town.isOpen(t,i)then if home==0 and k.cap>0 and Town.numOf(p)>0 then home=i elseif work==0 and k.jobs>0 then work=i end end
end
h.pp[#h.pp+1]={f=a.f,n=a.n,s=a.s,age=18+rnd(30),town=t.id,rel=f.pal,met=st.day,last=st.day,lent=0,home=home,work=work}r.t[#r.t+1]=P.name(a)..L(-10609)end
local lc=case()if f.case then S.Law.open(t.id,f.case[1],f.case[2]*RATE,f.case[3],14);r.t[#r.t+1]=L(-10610)end
if lc and f.cut then lc.days,lc.fine=max(3,lc.days*f.cut//100),lc.fine*f.cut//100 end
if f.clear then h.traits.record=nil end
if f.votes and st.civ and st.civ.camp then st.civ.camp.pts=st.civ.camp.pts+f.votes end
if f.susp and of then of.susp=min(100,of.susp+f.susp)end
if f.hard and not S.Body.has('hard')then S.Body.give('hard')end
if f.ec then z.due[#z.due+1]={k=f.ec2 and rnd(2)==1 and f.ec2 or f.ec,d=st.day+f.ey*336+rnd(650),n=a.n,s=a.s,f=a.f}end
if f.quit and h.job then Hero.lose(type(f.quit)=='table'and f.quit or{'2bp','2bp'})end
if f.pens then h.pens=max(h.pens or 0,f.pens*RATE);r.t[#r.t+1]=L(-10612)..S.money(h.pens)end
if f.write or f.rew then
z.w={k=f.write or z.w0 and z.w0.k or'pure',y=S.year()+20}if f.write then r.t[#r.t+1]=T(get('le_write').w)end
end
if f.put then
local fresh=not z.lend
if fresh then
S.pay('hero',{t.id,'biz'},a.v,'echo');r.m=r.m-a.v
z.lend={v=a.v,d=st.day+185+rnd(280),e=a.k:sub(4)}end
r.t[#r.t+1]=T(get('put')[fresh and 1 or 2])end
if f.mark then S.Press.note('life',{f.mark[1],f.mark[2]},0,r.s or'')end
if f.heist then z.he={k=f.heist,won=0,al=0,keep=100}end
local he=z.he
if he then
if f.won then he.won=he.won+1 end
if f.al then he.al=he.al+1 end
if f.keep then he.keep=f.keep end
if f.loot then
local n=({7000,11000,17000,32000})[he.k]*RATE*(40+20*he.won)//100*he.keep//100*f.loot//100
S.pay('world','hero',n,'loot');r.m,r.s=r.m+n,S.money(n)z.he=nil
end
if f.case then z.he=nil end
end
end
local function after(f)local he=Z().he;if f=='?'then return he and(he.al>0 and'he_run'or'he_split')end;if f=='#'then return he and'he_'..({'train','casino','museum','mint'})[he.k]..'1'end;return f end
local function run(o,a)local h,path,f=hero(),{o},o
while f.try or f.luck or f.iff do
local k,ok=f.iff
if f.try then ok=S.Body.try(f.try[1],f.try[2])elseif f.luck then ok=rnd(100)<=f.luck+Hero.q(6)*4
elseif k=='case'then ok=case()elseif k=='rec'then ok=h.traits and h.traits.record
elseif k=='camp'then ok=S.st.civ and S.st.civ.camp
else ok=h.job end
f=ok and f.ok or f.no
path[#path+1]=f
end
local r={m=0,t={}}local nx
for _,q in ipairs(path)do apply(q,a,r);nx=q.nx and after(q.nx)or nx end
if nx then local b=a.n and{n=a.n,s=a.s,f=a.f}or anyone();b.k=nx;S.st.scenes[#S.st.scenes+1]={id='echo',a=b}end
local out,sm={},{}for _,q in ipairs(path)do
for _,x in ipairs{q.x or'',q.y or''}do
if x~=''then out[#out+1]=say(x,a,r.s);if T(x):find('{s}',1,true)then r.m=0 end end
end
end
for _,s in ipairs(r.t)do out[#out+1]=s end
if r.m~=0 then sm[1]=(r.m>0 and'+'or'-')..S.money(r.m>0 and r.m or-r.m)end
for k,n in('mood настроение health здоровье energy бодрость fame известность'):gmatch('(%a+) (%S+)')do
if r[k]and r[k]~=0 then sm[#sm+1]=(S.ru and n or k)..' '..signed(r[k])end
end
if sm[1]then out[#out+1]='('..table.concat(sm,', ')..')'end
local d=get(a.k)S.news(a.n and{'{1}.','{1}.'}or{'{1}: {2}.','{1}: {2}.'},0,{d.t[1],d.t[2]},{(o[1][1]:gsub('[{<$].*','…')),(o[1][2]:gsub('[{<$].*','…'))})
return out[1]and table.concat(out,'\n')or L(-3349)end
Scene.def('echo',setmetatable({t=function(a)return say(get(a.k).t,a)end,x=function(a)return say(get(a.k).x,a)end},{__index=function(_,k)local q=k=='o'and S.st.scenes
local d=q and q[1]and get(q[1].a.k or'')
if not d then return end
local out={}for i=1,#d.o do
out[i]={function(x)return say(get(x.k).o[i][1],x)end,function(x)return run(get(x.k).o[i],x)end,can=function(x)local n=cost(get(x.k).o[i],x)if n and hero().cash<n then return S.F(L(-256),S.money(n))end
end}end
return out
end}))local function push(k,a)a.k=k
if not Scene.push('echo',a)then return false end
Z().last=S.st.day
return true
end
S.on('decode',function(st)local z=st.ech
if z and z.sown then z.sown['ec_-']=nil end
local due=z and z.due or{}for i=#due,1,-1 do if due[i].k=='ec_-'then table.remove(due,i)end end
local q=st.scenes or{}for i=#q,1,-1 do
if q[i].id=='echo'and q[i].a.k=='ec_-'then table.remove(q,i)end
end
end)local scene0=scr.scene
scr.scene=function()local b=scene0()local q=S.st.scenes
local e=q and q[1]if not e or e.out or not Scene.defs[e.id]then return b end
local id,a=e.id,e.a
local key=(id=='day'or id=='echo')and(a.id or a.k)or id:find('^wk%d')and'wk:'..tostring(a.id)or id:find('^army%d')and a.k or id
local at=BACK:find(' '..tostring(key)..'=',1,true)local w=at and BACK:match('=(%S+)',at)local n=0
for j=1,w and#b or 0 do
local fn=b[j][1]=='b'and b[j][3]
if fn then
n=n+1
local i=n
b[j][3]=function()fn()if hero().dead or not(e.out or S.st.scenes[1]~=e)then return end
local c,z=0,Z()for s in w:gmatch('[^/]+')do
c=c+1
local y=s~='-'and tonumber(YRS:match(' '..s..'(%d+)'))local k='ec_'..s
if c==i and y and not z.sown[k]and#z.due<24 then
local lo,hi,man=y//1000,y//10%100,y%10
local p=man==0 and type(a.n)=='number'and type(a.s)=='number'and a or anyone(man>0)for x=#z.due,1,-1 do if z.due[x].k==k then table.remove(z.due,x)end end
z.due[#z.due+1]={k=k,d=S.st.day+(lo+rnd(hi-lo+1)-1)*336+rnd(280),y=S.year(),n=p.n,s=p.s,f=p.f and true or false,j=man==2 or nil}
end
end
end
end
end
return b
end
S.on('week',function()local st=S.st
local h=st and st.hero
if not h or h.dead or h.jail or h.army or Scene.waiting()>0 then return end
local z,day,y,age=Z(),st.day,S.year(),Hero.age()local gap=day-z.last
local e=era()if e[9]~=0 and rnd(2)==1 then Hero.fx({mood=e[9]})end
local l=z.lend
if l and day>=l.d then
local c=eraRow(l.e)or e
local won=rnd(100)<=c[7]local v=won and l.v*c[8]//10 or l.v
if push(won and'er_pay'or'er_lost',{v=v,m=S.money(v),e=l.e})then z.lend=nil end
return
end
if z.e~=e.i then
if z.e or y<=e[2]+2 or day-h.day0>=370 or rnd(6)==1 then
if gap>=7 and push('er_'..e[1],{})then
z.e,z.ed=e.i,day
local t=get('er_'..e[1]).t
S.Press.note('event',{'2br','2br'},0,{t[1],t[2]})end
return
end
elseif not z.done[e[1]]and not l and day-(z.ed or 0)>220 and gap>=28 and rnd(30)==1 then
local n=part({12,15,8000})
if push('ea_'..e[1],{v=n,m=S.money(n)})then z.done[e[1]]=1 end
return
end
local cv=st.civ
local cp=cv and cv.camp
if cp and z.vt~=cp.day and h.town==cp.c then
z.vt=cp.day
local can={}if cv.of and cv.of.took>0 then can[1]='ec_ledger'end
if h.traits and h.traits.record or st.law and st.law.terms>0 then can[#can+1]='ec_theft'end
if can[1]and push(can[rnd(#can)],anyone())then return end
end
for i,x in ipairs(z.due)do
if day>=x.d then
if x.j and not h.job then x.d=day+168;x.w=(x.w or 0)+1;if x.w>12 then table.remove(z.due,i)end;return end
local a,fork={n=x.n,s=x.s,f=x.f,m=x.y},x.k:find('^fk')if fork then a.v=part({5,60,4000});a.m=S.money(a.v)end
if push(x.k,a)then
table.remove(z.due,i);z.sown[x.k]=1
local t=get(x.k).t
if not fork then S.Press.note('life',{'2bs','2bs'},0,{t[1],t[2]},x.y)end
end
return
end
end
if z.doc and day>=(z.dd or 0)then
z.dd=day+336
if h.health<85 or h.ill then
h.ill=nil;Hero.fx({health=20})S.news({'2bt','2bt'},0,P.pairs({n=z.doc[1],s=z.doc[2],f=z.doc[3]}))end
end
if day>=z.nx then
z.nx=day+240+rnd(280)
local can={}for k,lo,hi in('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)')do if not z.sown[k]and age>=tonumber(lo)and age<=tonumber(hi)then can[#can+1]=k end end
local k=can[1]and can[rnd(#can)]if k and push(k,anyone())then z.sown[k]=1;return end
end
if gap<24 then return end
local w=z.w
if not w and not z.wrote and age>=16 and age<=34 and day-h.day0>=56 and rnd(8)==1 then
if push('le_write',{})then z.wrote=1 end
return
end
if w and y>=w.y then
local ok,k=false,w.k
if k=='rich'then ok=h.cash+h.bank>=3000*RATE or h.home and h.home.own and h.cash>=800*RATE
elseif k=='love'then
local f=st.ties and st.ties.f
ok=st.fam and#st.fam.kids>0 or f and not f.st and(f.cl or 0)>=40
for _,p in ipairs(h.pp)do ok=ok or p.mate end
elseif k=='road'then local n=0;for _ in pairs(h.seen or{})do n=n+1 end;ok=n>=8
else ok=not(h.traits and h.traits.record or S.Body.has('hard')or st.law and st.law.terms>0)end
if push(ok and'le_yes'or'le_no',{q=k})then z.w,z.w0=nil,w end
return
end
local n,l=0,{}for _ in pairs(z.did)do n=n+1 end
if n<3 and age>=19 and age<=62 and day-(z.fd or-9999)>=2030 and day-h.day0>=370 and rnd(20)==1 then
for k in('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+')do if not z.did[k]and(h.cash>=60*RATE or k~='fk_fire'and k~='fk_card')then l[#l+1]=k end end
local k=S.Self.choose(l)local a=anyone()a.v=k=='fk_fire'and max(40*RATE,h.cash//10*7)or k=='fk_card'and max(30*RATE,h.cash//10*6)or part(k=='fk_sign'and{60,200,15000}or{15,80,3000})a.m=S.money(a.v)if push(k,a)then z.did[k],z.fd=y,day end
end
end)S.on('begin',function()local z=S.st and S.st.ech;if z then S.st.ech={e=z.e,ed=z.ed,done=z.done}end end)
S.End.left[#S.End.left+1]=function()local z=S.st.ech
return z and(z.lend and L(-10616)..S.money(z.lend.v)or z.w and L(-10617))or nil
end
for id in('buy_food meal dine clothes'):gmatch('%S+')do
local x=S.A.by[id]local base=x and x.cost
if base and(type(base)=='function'or base>0)then
x.cost=function(t,i)local v=type(base)=='function'and base(t,i)or base
return S.st and v*era()[id=='clothes'and 5 or 4]//100 or v
end
end
end
local wage0,yield0,points0=Town.wage,Town.yield,S.Body.points
function Town.wage(t,base)local v=wage0(t,base);return S.st and v*(100+era()[3])//100 or v end
function Town.yield(t,i)local y=yield0(t,i)local b=S.st and era()[6]or 100
if y>0 and b~=100 and Town.at(t,i).cap==0 then y=y*b//100 end
return y
end
function S.Body.points(what)
local m=S.st and what and era()[10]:match(what..' (%-?%d+)')return points0(what)+(m and tonumber(m)or 0)end
scr.era=function()local e=era()local d=get('er_'..e[1])local b={{'h',T(d.t)..' · '..S.year()},{'t',T(d.x)},{'gap',6},{'s',L(-10618)}}
for _,r in ipairs(d.r)do b[#b+1]={'t','— '..T(r)}end
local l=S.st.ech and S.st.ech.lend
if l then b[#b+1]={'note',L(-10619)..S.money(l.v)..L(-10620)}end
local now={}for id in('war epidemic crisis boom flood building fair harvest strike'):gmatch('%a+')do if S.Press.active(id,S.st.hero.town)then now[#now+1]=S.lower(T(S.Press.KINDS:get(id).t))end end
if now[1]then b[#b+1]={'s',L(-1331)..table.concat(now,', ')..'.'}end
b[#b+1]={'img',60,function(g,x,y)local i=0
for yr in('|'..ERAS):gmatch('|%a+ (%d+)')do
i=i+1
local bx=x+4+(i-1)*49
g:rect(bx,y+8,40,22)for j=4,i==e.i and 36 or 0,4 do g:line(bx+j,y+10,bx+j-2,y+28)end
if i<e.i then g:line(bx+4,y+19,bx+36,y+19)end
U.text(bx-2,y+36,yr,14)end
end}if e.i<9 then b[#b+1]={'t',L(-10621)}end
return b
end
U.dealsMore[#U.dealsMore+1]={{'2b+','2b+'},'era'}
S.Echo={era=era,push=push,get=get,state=Z}S.on('week',function()local st=S.st
local h=st and st.hero
if not h or h.dead then return end
if h.pens then S.pay('world','hero',h.pens,'pension')end
local j,z=h.job,Z()if not j or h.jail or h.army or h.mayor or(j.wks or 0)<10 or st.day-(z.ax or 0)<150 or Scene.waiting()>0 then return end
local r,age=rnd(1000),Hero.age()local k=age>=63 and not h.pens and r<=60 and'ax_old'or r<=6 and'ax_rum'or r<=11 and j.tier>=2 and'ax_son'or r<=16 and S.year()>=1880 and j.tier<=2 and'ax_mach'or r<=24 and h.skill>=40 and'ax_poach'or r<=34 and h.skill<12*j.tier and'ax_weak'or r<=40 and'ax_cut'
if k and push(k,{})then z.ax=st.day end
end)S.on('week',function()local st=S.st
local h=st and st.hero
if not h or h.dead or h.jail or h.army or Scene.waiting()>0 or Hero.age()<20 or h.cash<400*RATE then return end
local z=Z()if z.he or st.day-(z.hd or-2000)<1680 or rnd(h.traits and h.traits.record and 12 or 160)>1 then return end
if push('he_call',anyone())then z.hd=st.day end
end)S.on('week',function()local st=S.st
local h=st and st.hero
if not h or h.dead or h.jail or h.army or Scene.waiting()>0 or st.day<90 then return end
local z=Z()if st.day-(z.rd or-999)<336 or rnd(14)>1 then return end
if push('rd_'..({'bell','nose','pies','mill','letters','goat'})[rnd(6)]..'1',anyone())then z.rd=st.day end
end)end
do
local S=Sim
local L,T,F,U,Hero,Scene=S.L,S.T,S.F,S.U,S.Hero,S.Scene
local clamp,min,max,money,pay,hash,rnd=S.clamp,math.min,math.max,S.money,S.pay,S.hash,S.rnd
local RATE,tab,q=40,{1,1},Hero.q
Hero.CAUSE.violence={'2b-','2b-'}local function st()
local s=S.st.sw
if not s then s={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};S.st.sw=s end
return s
end
local NM=S.data(14290,16,16,nil)local MG=S.data(14306,3,3,nil)local SC=S.data(14309,10,10,nil)local function heat(n)local s,k=st(),S.W.natOf(Hero.town())if n then
n=clamp((s.ht[k]or 0)+n,0,100);s.ht[k]=n>0 and n or nil
end
return s.ht[k]or 0
end
local function crew()local n=0;for _,m in ipairs(st().g)do n=n+m.s end;return n end
local function nerve()return q(1)*2+q(2)+q(3)+24+st().r//8-(S.st.hero.health<40 and 12 or 0)end
local function cls(t)local p=S.Town.pop(t);return p>=3000 and 3 or p>=800 and 2 or 1 end
local function take(n,kind,id)local acc='world'if kind then id=id or Hero.town().id;acc={id,kind};n=min(n,max(0,S.st.towns[id][kind]))end
if n<=0 then return 0 end
pay(acc,'hero',n,'crime')
return n
end
local function give(n,kind,id)n=min(n,max(0,S.st.hero.cash))if n<=0 then return 0 end
pay('hero',{id or Hero.town().id,kind or'folk'},n,'crime')return n
end
local function diary(pair,...)S.Press.note('case',pair,0,...)end
local function caught(kind,add,sum)return rnd(100)<=60+(add or 0)and S.Law.crime(kind,Hero.town().id,sum or 0)end
local function hurt(n)local h=S.st.hero;Hero.fx({health=-min(n,max(0,h.health-6))},'violence')end
local function die(pair,...)local h=S.st.hero
if type(pair)=='table'then diary(pair,...)end
h.hurt,h.health={violence=999},0
Hero.die()end
local function can(e,mins,once)
local h,s,sd=S.st.hero,st(),S.st
local no=(h.jail or h.army)and L(-10774)or e>0 and h.energy<e+8 and L(-10775)or once and s.l==sd.day and L(-10776)
or sd.min+mins>S.DAY and L(-466)if no then S.note(no);return end
sd.min,h.energy=sd.min+mins,h.energy-(e>0 and Hero.tire(e)or 0)if once then s.l=sd.day end
return true
end
local TOUGH={20,10,45,15,60}local function run(o,a,x)
local s,id=st(),Hero.town().id
if o.lose then x=give(o.lose=='m'and a.m or o.lose*RATE)end
if o.buy then give(o.buy*RATE,'biz')end
if o.get then x=take(o.get=='m'and x or rnd(o.get)*RATE,'folk')end
if o.gm then x=take(a.m,'folk')end
if o.lp then x=give(S.st.hero.cash*o.lp//100+rnd(6)*RATE)end
if o.gt then x=take((o.gt[1]+rnd(o.gt[2])+a.c*o.gt[3])*RATE,o.gt[4]or'folk')end
if o.stock then S.st.hero.stock=S.st.hero.stock+1 end
if o.rw then x=take(a.ms.r*o.rw//100,'biz',a.ms.t);s.en=s.en+1 end
if o.ms then s.ms=a.ms end
if o.fx then Hero.fx(o.fx)end
if o.hurt then hurt(o.hurt+rnd(o.hr or 1)-1)end
if o.nm then s.r=clamp(s.r+o.nm,0,100)end
if o.ht then heat(o.ht)end
if o.set then s[o.set]=S.st.day+o.days+rnd(o.rd or 1)end
if o.law then S.Law.crime(o.law,id,0,true)end
if o.gl then for _,m in ipairs(s.g)do m.l=m.l+o.gl end end
if o.kl then s.k=s.k+1;if a.bs then s.dd[id]=(s.dd[id]or 0)+1 end end
if o.tf then
local v=clamp((s.tf[id]or 0)+o.tf+rnd(o.tr or 1)-1,0,o.cap or 100)s.tf[id]=v>0 and v or nil
if v>=100 and not s.crown then s.crown=true;diary({'2eP','2eP'},S.Town.pair(Hero.town()))end
end
if o.mug then
local n,w=nerve(),TOUGH[a.w]a.u,a.b,a.pre=n//2-w+(o.mug==2 and(w>=45 and-10 or 15)or 0),w-n,o.mug==2 and T(MG:get(3)[w>=45 and 2 or 1])or''return run(MG:get(o.mug),a)end
if o.die then return die(o.die,money(x or 0),a.bs)end
local y=o.try
if y then
local k=y[2]y=k=='r'and(s.r>=y[1]and 100 or 0)or k=='p'and y[1]or clamp(y[1]+(k=='n'and nerve()or k=='l'and q(6)*6 or k=='c'and q(5)*8 or k=='g'and crew()
or k=='t'and s.r//3+q(5)*5+q(4)*2 or a[k]or 0),5,95)return run(rnd(100)<=y and o.ok or o.bad,a,x)end
y=(a.pre or'')..F(T(a.w==4 and o.sf or o.s),money(x or 0),a.bs)if o.cr and caught(o.cr,o.ca)then return y..T(a.w==4 and o.lf or o.ls)end
return o.lt and y..T(o.lt)or y
end
do
local OPT={}for k=1,5 do OPT[k]={function(a)return S.Story.sums(T(SC:get(a.k).o[k][1]))end,function(a)return run(SC:get(a.k).o[k][2],a)end}end
for _,n in ipairs({2,3,5})do Scene.def('sw'..n,{t=function(a)return T(SC:get(a.k).t)end,x=function(a)return T(SC:get(a.k).x)end,o=table.move(OPT,1,n,1,{})})end
end
local function gname(m)return T(NM:get(3)[m.n])end
local function boss(t)local n,sd=st().dd[t.id]or 0,S.st.seed
return T(NM:get(1)[hash(sd,t.id*7,731+n)%6+1])..' '..T(NM:get(2)[hash(sd,t.id*11,733+n)%7+1]),12+cls(t)*14+(10-S.Civic.scales(t).safe)*3+hash(sd,t.id,735+n)%15
end
local function income(id,v)return v*(6+cls(S.st.towns[id])*11)*(v>=100 and 14 or 10)//1000*RATE end
local act
local function cb(k,a)return function()local r=act(k,a)if S.st.hero.dead then S.forget();U.home('dead')elseif r then S.note(r)end
end end
act=function(k,a)
local s,h,t,d=st(),S.st.hero,Hero.town(),S.st.day
if k==1 then tab[a//10]=a%10
elseif k==2 then s.pk=a
elseif k==3 then
if not can(8+a*2,60,1)then return end
return run(NM:get(8+a),{k=q(3)*9+q(6)*5+s.r//5,c=cls(t)})elseif k==4 then
if not can(16,90,1)then return end
local w=rnd(5)
Scene.push('sw3',{k=w,w=w,m=(6+rnd(8)+cls(t)*5+(w==2 and 14 or 0))*RATE})U.go('scene')elseif k==5 then
local b,p=NM:get(4)[s.pk],NM:get(5)[a]if#s.g<s.pk then return L(-10778)..s.pk..'.'end
if s.bd and d-s.bd<30 then return L(-10779).. 30-d+s.bd..'.'end
if not can(35,240,1)then return end
local v,x=45+q(3)*9+q(6)*5+rnd(41)-21-s.pk*5,T(b[1])..'. 'local bags=clamp((v-20)//15,0,5)s.bd=d
if v>=30 and bags==0 then
heat(6)x=caught('raid_try',10)and L(-10780)or L(-10781)
else
local ok=rnd(100)<=clamp(58+crew()-b[3]+nerve()//2-p[5]-heat()//4-(v<30 and 34 or 0)+q(6)*3,6,94)heat(25+s.pk*10)if ok then
local n=take(b[2]*p[6]//10*(35+bags*25)//100*(80+rnd(40))//100*RATE//10,s.pk~=2 and'biz'or nil)local my=n*2//(2+#s.g)if n>my then pay('hero',{t.id,'folk'},n-my,'crime')end
s.r=min(100,s.r+6+s.pk*4)for _,m in ipairs(s.g)do m.l,m.s=min(100,m.l+10),min(60,m.s+2)end
x=x..F(L(-10782),money(n),money(my))else
hurt(10+rnd(15))x=x..L(-10783)
if rnd(2)==1 then x=x..gname(table.remove(s.g,rnd(#s.g)))..L(-10784)end
end
if caught('armed',ok and 0 or 30)then x=x..L(-10785)end
end
s.pk=nil
diary({'{1}','{1}'},x)
return x
elseif k==6 then
local bs,str=boss(t)if#s.g<1 and a~=3 then return L(-10786)end
if not can(28,180,1)then return end
return run(NM:get(6)[a],{bs=bs,f=crew()+nerve()//2+(s.tf[t.id]or 0)//4-str*(a==3 and 1 or 2)//2})
elseif k==8 then
local c=a.s*2*RATE
if#s.g>=5 then return L(-10787)end
if s.r<5 then return L(-10788)end
if h.cash<c then return L(-10789)..money(c)..'.'end
give(c);s.g[#s.g+1]=a
return gname(a)..L(-7762)elseif k==9 then table.remove(s.g,a)elseif k==10 then
a=a*RATE
if h.cash<a then return L(-10790)end
if not can(0,30)then return end
pay('hero',{t.id,'biz'},a,'bet')local r=rnd(100)if r<=6 then return F(L(-10791),money(take(a,'biz')))end
if r>42 then s.nb=s.nb-a;return F(L(-10792),money(a))end
r=take(a*24//10,'biz')s.nb=s.nb+r-a
return F(L(-10793),money(r),money(r-a))elseif k==11 then
if s.ev==d then return L(-10794)end
if not can(9,180)then return end
s.ev=d
return F(L(-10795),money(take(7*RATE,'biz')))elseif k==12 then s.ban=d+28
elseif k==15 then
if not can(20,240)then return end
s.lm,s.ms=d,{t=t.id,p=d*31+t.id,r=(55+s.rk*15)*RATE,k=1}
elseif k==16 then
local m=s.ms
if not m then return end
if a==4 or a==6 then m.k=a==4 and 2 or 1;return end
s.ms=nil
if a==1 then s.en=max(0,s.en-1);return L(-10796)end
return run(NM:get(7)[a],{ms=m})elseif k==17 then
s.rk,s.oc,s.en=1,t.id,0
for _,p in ipairs(h.pp)do if p.town==t.id and p.rel then p.rel=max(0,p.rel-8)end end
elseif k==18 then s.rk=s.rk+1
elseif k==20 then if can(20,180,true)then S.Echo.push('bg_1',{})end
elseif k==19 then a=NM:get(15)[a];U.ask(T(a[1]),T(a[2]),T(a[3]),cb(a[4],a[5]))end
end
local function B(label,k,a,sub,off)return{'b',label,cb(k,a),sub,off}end
local function put(b,n)for _,x in ipairs(NM:get(n))do b[#b+1]=B(T(x[1]),x[2],x[3],x[4]and S.span(x[4]))end end
S.on('night',function(where)local h,s,d,t=S.st.hero,S.st.sw or{},S.st.day,Hero.town()if h.dead or h.jail or h.army or Scene.waiting()>0 then return end
if s.gh and d>=s.gh then s.gh=nil;return Scene.push('sw3',{k=8})end
if s.vd and d>=s.vd then s.vd=nil;return Scene.push('sw3',{k=9})end
local bad=7-S.Civic.scales(t).safe
if d<(s.hd or 12)or S.Towns.gone(t)or bad<=0 then return end
if h.cash>=4*RATE and rnd(1000)<=bad*(where=='street'and 15 or 3)//2//((s.tf and s.tf[t.id]or 0)>=60 and 5 or 1)then
st().hd=d+25;Scene.push('sw5',{k=6,m=min(120*RATE,max(3*RATE,h.cash*(15+rnd(20))//100))})
elseif h.home and h.home.town==t.id and h.cash>=10*RATE and d>(s.lk or 0)and rnd(1000)<=bad then
st().hd=d+25;Scene.push('sw3',{k=7,m=min(90*RATE,max(3*RATE,h.cash//5))})end
end)S.on('week',function()local s,h,d=S.st.sw,S.st.hero,S.st.day
if not s or h.dead then return end
local t,jail,sum,n,due=Hero.town(),h.jail,0,#s.g,0
for k,v in pairs(s.ht)do v=v-(k==S.W.natOf(t)and 3 or 8);s.ht[k]=v>0 and v or nil end
for id,v in pairs(s.tf)do
sum=sum+take(income(id,v),'biz',id)if jail or n==0 or h.town~=id then v=v-(n>0 and d%14<7 and 0 or 1)elseif v>=100 then v=101 end
s.tf[id]=v>0 and min(100,v)or nil
end
if not jail then for _,m in ipairs(s.g)do due=due+(3+m.s//8)*RATE end end
n=give(due)s.inc=sum-due
for k=#s.g,1,-1 do
local m=s.g[k]m.l=min(100,m.l+(s.inc>0 and 1 or-2)-(jail and 1 or 0)-(n<due and 20 or 0))if m.l<=15 then
table.remove(s.g,k)
local rat=rnd(3)==1
if rat then S.Law.open(m.c or t.id,'tip',60*RATE,0,5)end
diary(rat and{'2ej','2ej'}or{'2ek','2ek'},NM:get(3)[m.n])
end
end
if not jail and heat()>=55 and rnd(100)<=heat()-45 then
S.Law.crime('banditry',t.id,0,true);heat(-30)diary({'2el','2el'})elseif not jail and s.r>=10 and rnd(18)==1 then Scene.push('sw2',{k=10})end
if s.rk>=2 and not jail then take(({12,30,70})[s.rk-1]*RATE,'biz',s.oc)end
end)local function tabs(n,...)return U.tabs({...},tab[n],function(i)cb(1,n*10+i)()end)end
local function row(b,m,line,label,k,a)local fn=cb(k,a)b[#b+1]={'img',62,function(g,x,y,w)S.Face.who(g,x+4,y+4,0.46,{f=m.f,n=m.n,s=m.n+3,age=20+m.s//2});U.bold(x+64,y+6,gname(m),20);U.text(x+64,y+34,line,16)
U.btn(x+w-132,y+9,132,44,label,fn)end}end
U.screens.street=function()local s,t=st(),Hero.town()local k,b=0,{{'h',L(-10800)},false,{'bar',L(-10801),s.r},{'bar',L(-10802),heat()},
{'s',L(-10803)},tabs(1,L(-10804),L(-10805),L(-6706))}for _,v in pairs(s.tf)do if v>=100 then k=k+1 end end
b[2]={'s',T(NM:get(16)[k>=3 and 1 or k>0 and 2 or s.r>=50 and 3 or s.r>=20 and 4 or s.r>0 and 5 or 6])..(s.k>0 and L(-10806)..s.k or'')}
if S.Towns.gone(t)then b[#b+1]={'t',L(-10807)};return b end
if tab[1]==1 then
put(b,11)b[10],b[11]={'s',S.Law.risk(t)},{'s',L(-10808)}
if s.pk then
put(b,5)b[#b+1]=B(L(-10809),2)else
for i,x in ipairs(NM:get(4))do b[#b+1]=B(T(x[1])..L(-10810)..i..L(-10811)..money(x[2]*14//10*RATE),2,i)end
b[#b+1]={'s',L(-10812)}
end
b[#b+1]={'gap',6}b[#b+1]=B(L(-10813),20,nil,S.span(180))elseif tab[1]==2 then
for i,m in ipairs(s.g)do row(b,m,L(-10814)..m.s..L(-10815)..m.l,L(-10816),9,i)end
b[#b+1]={'s',F(L(-10817),money(s.inc or 0))}if#s.g<5 then
local mo,seen=S.year()*12+S.month(),0
for _,m in ipairs(s.g)do seen=seen|1<<m.n end
for i=1,3 do
local n=hash(S.st.seed,t.id*19+i,mo)%10+1
if seen&1<<n==0 then
local m={n=n,f=n==4 or n==6 or n==9,s=8+hash(S.st.seed,t.id+i*5,mo+1)%22,l=60,c=t.id}seen=seen|1<<n
row(b,m,L(-10814)..m.s..L(-10818),L(-10819)..money(m.s*2*RATE),8,m)end
end
end
else
local bs,str=boss(t)
local v=s.tf[t.id]or 0
b[7]={'bar',S.Town.name(t),v}b[8]={'t',v>=100 and L(-10820)or F(L(-10821),bs,(function()
local mine=crew()+nerve()//2+v//4
return mine>=str*3//2 and L(-10822)or mine>=str and L(-10823)or mine*3//2>=str and L(-10824)or L(-10825)
end)())}if v<100 then
put(b,12)b[11]=B(L(-10826),19,1)end
for id,x in pairs(s.tf)do
local hold=x>=100 and L(-10827)or x>=60 and L(-10828)or x>=30 and L(-10829)or L(-10830)
b[#b+1]={'s',S.Town.name(S.st.towns[id])..': '..hold..L(-10831)..money(income(id,x))}end
b[#b+1]={'s',L(-10832)}end
return b
end
U.screens.under=function()local s,t,d=st(),Hero.town(),S.st.day
local sums,m=S.Story.sums,s.ms
if m then tab[2]=2 end
local b,away,ban={{'h',L(-10833)},tabs(2,L(-10834),L(-10835))},S.Towns.gone(t),d<(s.ban or 0)
if tab[2]==1 then
b[3]={'s',L(-10836)..money(s.nb)..(ban and L(-10837)..s.ban-d..L(-1307)or'')}if away then return b end
if not ban then
b[4]={'g',{sums(L(-10838)),cb(10,5)},{sums(L(-10839)),cb(10,20)}}
b[5]={'s',L(-10840)}end
b[#b+1]=B(sums(L(-10841)),11)
if not ban then b[#b+1]=B(L(-10842),12)end
else
b[3]={'t',T(NM:get(10)[s.rk+1])..(s.rk>0 and L(-10843)..s.en or'')}if m then
local r=hash(S.st.seed,m.p,77)
local p={f=r%3==0,n=r//3%12+1,s=r//36%16+1,age=30+r//576%30}b[4]={'img',96,function(g,x,y)S.Face.who(g,x,y,0.8,p);U.bold(x+96,y+30,S.People.name(p),20)end}b[5]={'t',F(L(-10844),S.People.name(p),money(m.r))}
if m.k==2 then
b[6]={'t',L(-10845)}put(b,14)else
put(b,13)end
elseif not away then
local left=7-d+(s.lm or-99)b[4]=left>0 and{'s',F(L(-10846),left)}or B(L(-10847),15)
if s.rk==0 then
b[5]=B(L(-10848),19,2)else
local need,orgs,k=({2,5,9})[s.rk],0,S.W.natOf(t)for _,x in ipairs(S.st.towns)do if S.W.natOf(x)==k and not S.Towns.gone(x)and S.Town.pop(x)>=800 then orgs=orgs+1 end end
b[5]=B(L(-10849),18,nil,nil,not need and L(-10850)
or s.en<need and F(L(-10851),need,s.en)or s.rk==3 and orgs<2 and L(-10852)or nil)end
end
end
return b
end
U.dealsMore[#U.dealsMore+1]={{'2em','2em'},'street'}U.dealsMore[#U.dealsMore+1]={{'2fH','2fH'},'under'}U.dealsMore[#U.dealsMore+1]={{'2fb','2fb'},'under',function()return S.st.sw and S.st.sw.ms~=nil end}
end
do
local S=Sim
local L,T,Town,U,W,K=S.L,S.T,S.Town,S.U,S.W,S.K
local TL=S.Towns
local clamp,max,min,hash=S.clamp,math.max,math.min,S.hash
local ST={}S.State=ST
local NATW={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local TOWNW={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local NBY,TBY={},{}for k,e in ipairs(NATW)do NBY[e[1]]=k end
for k,e in ipairs(TOWNW)do TBY[e[1]]=k end
local DECK=S.data(14319,0,21,{n_rail=1,n_water=2,n_univ=3,n_med=4,n_police=5,n_power=6,n_roads=7,n_air=8,n_housing=9,t_station=10,t_paving=11,t_water=12,t_square=13,t_hospital=14,t_tram=15,t_power=16,t_stadium=17,up=18,down=19,times=20,start=21})local function natOf(t)return t.nat or 1 end
local function era()local y=S.year();return(y>=1914 and 3 or 0)+(y>=1940 and 4 or 0)end
local function rec(n)local st=S.st
st.nt=st.nt or{}local r=st.nt[n]if not r then
r={base=3+hash(st.seed,n,9701)%5,i=0,o=0,d={},e=era()}r.r=r.base+r.e
st.nt[n]=r
end
return r
end
ST.rec=rec
function TL.ntax(t)return rec(natOf(t)).r end
function TL.stateAcc(t)local cap=TL.capital(t)if not cap then return end
if not cap.state then cap.state=0 end
return{cap.id,'state'},cap
end
function TL.canLend(t,sum)local _,cap=TL.stateAcc(t)return cap and cap.state-sum>=-TL.people(cap)*400
end
function TL.taxes(t,rate)local c,e=Town.scan(t),t.emp or 0
if c.jobs==0 then return 0 end
return(e*620+c.prod*e//c.jobs*400+c.trade*e//c.jobs*200)*rate//100
end
local pay0=S.pay
function S.pay(from,to,sum,why)pay0(from,to,sum,why)local tw=S.st and S.st.towns
if type(to)=='table'and to[2]=='state'then local r=rec(natOf(tw[to[1]]));r.i=r.i+sum//100 end
if type(from)=='table'and from[2]=='state'then local r=rec(natOf(tw[from[1]]));r.o=r.o+sum//100 end
end
local function add(e,key)return e and e[key]or 0 end
local function sum(t,key)
local n=0
local r=S.st.nt and S.st.nt[natOf(t)]if r then for id in pairs(r.d)do local e=NATW[NBY[id]];if(r.q and r.q[id]or 10)>=4 then n=n+add(e and e[5],key)end end end
if t.big then for id in pairs(t.big)do local e=TOWNW[TBY[id]];if(t.bq and t.bq[id]or 10)>=4 then n=n+add(e and e[6],key)end end end
return n
end
function ST.has(t,key)return sum(t,key)>0 end
local R=S.Rules
local pct0,scales0=R.pct,R.scales
function R.pct(t,what)return max(10,pct0(t,what)+sum(t,what))end
function R.scales(t,d)scales0(t,d)d.care,d.clean,d.safe=d.care+sum(t,'care'),d.clean+sum(t,'clean'),d.safe+sum(t,'safe')
end
local market0=TL.market
function TL.market(t)local reach,mk,km,rail=market0(t)if mk then
reach=reach+sum(t,'reach')local mo=S.month()if not rail and(mo==3 or mo==4)and sum(t,'mud')>0 then reach=reach+15 end
reach=min(99,reach)end
return reach,mk,km,rail
end
local pull0=Town.pull
function Town.pull(t)return pull0(t)+sum(t,'pull')end
local function people(n)local cap=TL.capital({nat=n});return cap and TL.people(cap)or 0 end
local function railTarget(n)local best
for _,t in ipairs(S.st.towns)do
if natOf(t)==n and not t.cap and Town.pop(t)>=400 and not Town.rail(t)and not(S.Towns.gone and S.Towns.gone(t))and(not best or Town.pop(t)>Town.pop(best))then best=t end
end
if not best then return end
local cap=TL.capital(best)local path=cap and W.route(best.id,cap.id,'foot')if not path then return end
local km=0
for _,leg in ipairs(path.legs)do if leg[4]~=1 then km=km+leg[3]end end
return best,path,km
end
local function natCost(n,e)if e[1]=='rail'then
local t,_,km=railTarget(n)if not t then return end
return max(50000,km*2500)*100,20+km//2,t
end
if e[1]=='univ'then local cap=TL.capital({nat=n});if not cap or Town.count(cap,'university')>0 then return end end
return max(150000,people(n)*e[3])*100,e[4]end
local function natNext(n,r)
local y=S.year()for _,e in ipairs(NATW)do
if y>=e[2]and(e[1]=='rail'or not r.d[e[1]])then
local cost,weeks,t=natCost(n,e)if cost then return e,cost,weeks,t end
end
end
end
function ST.next(n,r)return natNext(n,r)end
local function natDone(n,r)local c=r.c
r.c=nil
local e=NATW[NBY[c[1]]]
local cap=TL.capital({nat=n})local hn=S.st.hero and natOf(S.Hero.town())if c[1]=='rail'then
local t=S.st.towns[c[4]]local path=t and cap and W.route(t.id,cap.id,'foot')if path then for _,leg in ipairs(path.legs)do leg[4]=1 end end
W.graph,W.nets=nil,nil
if S.st.tl then for _,x in pairs(S.st.tl)do x.mm=nil end end
if t and hn==n then S.news(DECK:get('n_rail')[3],S.st.hero.town,Town.pair(t))end
return
end
r.d[c[1]]=S.year()if c[1]=='univ'and cap then Town.build(cap,K.by.university,true,1)end
if hn==n then S.news(DECK:get('n_'..c[1])[3],S.st.hero.town)end
Town.touch(cap or S.st.towns[1])
end
local function townCost(t,e)return(e[3]+Town.scan(t).res*e[4])*100,e[5]end
local function townWhy(t,e)if t.big and t.big[e[1]]then return L(-10908)end
if S.year()<e[2]then return S.F(L(-10909),e[2])end
if Town.scan(t).res<e[7]then return S.F(L(-10910),e[7])end
if e[8]=='rail'and not Town.rail(t)then return L(-10911)end
end
local function townBegin(t,e)local cost,weeks=townCost(t,e)t.bw={e[1],weeks,cost//weeks+1}Town.touch(t)end
local function townDone(t)local id=t.bw[1]t.bw=nil
t.big=t.big or{}t.big[id]=S.year()local e=TOWNW[TBY[id]]if e[9]then Town.build(t,K.by[e[9]],true,1)end
local of=S.st.civ and S.st.civ.of
if of and of.c==t.id then of.appr=clamp(of.appr+6,0,100)end
if S.Press and S.Press.note then S.Press.note('town',DECK:get('t_'..id)[3],t.id,Town.pair(t))else S.news(DECK:get('t_'..id)[3],t.id,Town.pair(t))end
Town.touch(t)end
local function keep(acc,purse,fee,t,q,wk)q=q or 10
if purse>=fee then
S.pay(acc,{t.id,'folk'},fee,'upkeep')if q<10 and wk%4==0 then q=q+1 end
elseif wk%6==0 and q>0 then q=q-1 end
return q
end
S.on('week',function()local st=S.st
if not st or not st.towns then return end
for _,t in ipairs(st.towns)do
local wk=st.day//7
if t.big then
t.bq=t.bq or{}for id in pairs(t.big)do
local e=TOWNW[TBY[id]]if e then t.bq[id]=keep({t.id,'gov'},t.gov,townCost(t,e)//1500,t,t.bq[id],wk)end
end
end
local bw=t.bw
if bw then
if t.gov>=bw[3]then
S.pay({t.id,'gov'},{t.id,'folk'},bw[3],'works')
bw[2]=bw[2]-1
if bw[2]<=0 then townDone(t)end
end
end
if t.cap then
local n=natOf(t)local r=rec(n)local c=r.c
local acc=TL.stateAcc(t)r.q=r.q or{}for id in pairs(r.d)do
local e=NATW[NBY[id]]if e and e[3]>0 then r.q[id]=keep(acc,t.state,people(n)*e[3]*100//1500,t,r.q[id],wk)end
end
if c and t.state>=c[3]then
local at=st.towns[c[4]or t.id]or t
S.pay(acc,{at.id,'folk'},c[3],'works')c[2]=c[2]-1
if c[2]<=0 then natDone(n,r)end
end
local top=TL.people(t)*3000+30000000
if t.state>top then S.pay(acc,'world',t.state-top,'reserve')end
end
end
end)
S.on('year',function()local st=S.st
if not st or not st.towns then return end
local h=st.hero
local hn=h and natOf(S.Hero.town())local of=st.civ and st.civ.of
for _,t in ipairs(st.towns)do
if t.cap then
local n=natOf(t)local r=rec(n)TL.stateAcc(t)r.li,r.lo,r.i,r.o=r.i,r.o,0,0
local was,times=r.r,era()-(r.e or 0)local e,cost,weeks,at=natNext(n,r)if times>0 then r.r,r.e=min(30,r.r+times),era()elseif t.state<0 or r.lo>r.li and t.state<r.li*100 then r.r=min(30,r.r+1)elseif r.r>2 and t.state>r.li*200 and not(e and t.state>=cost)then r.r=r.r-1 end
if r.r~=was and hn==n then
S.news(DECK:get(r.r>was and(times>0 and'times'or'up')or'down'),h.town,W.NATIONS[(n+st.seed)%#W.NATIONS+1],r.r)end
if not r.c and e and t.state>=cost then
r.c={e[1],weeks,cost//weeks+1,at and at.id or t.id}if hn==n then
local name=S.lower(T(DECK:get('n_'..e[1])[1]))..(at and' — '..Town.name(at)or'')
S.news(DECK:get('start'),h.town,W.NATIONS[(n+st.seed)%#W.NATIONS+1],name)end
end
end
if not t.bw and not(of and of.c==t.id)and hash(st.seed,t.id,S.year(),9702)%3==0 then
for _,e in ipairs(TOWNW)do
if not townWhy(t,e)then
local cost=townCost(t,e)if t.gov>=cost*3//2 then townBegin(t,e)end
break
end
end
end
end
end)local function money(c)return S.money(c)end
U.screens.works=function()local st=S.st
local t=S.Hero.town()local n=natOf(t)local r=rec(n)local acc,cap=TL.stateAcc(t)local of=st.civ and st.civ.of
local mayor=of and of.c==t.id and st.hero.town==t.id
local b={{'h',L(-10912)}}b[#b+1]={'t',L(-10913)}b[#b+1]={'r',L(-959),W.natName(n)}
b[#b+1]={'r',L(-7344),r.r..'%'}b[#b+1]={'r',L(-10914),TL.tax(t)..'%'}if cap then
b[#b+1]={'r',L(-10915),cap.state>=0 and money(cap.state)or L(-10916)..money(-cap.state)}
if r.li then b[#b+1]={'s',S.F(L(-10917),money(r.li*100),money(r.lo*100))}end
b[#b+1]={'s',L(-10918)}end
b[#b+1]={'h',L(-10919)}if r.c then
local w=DECK:get('n_'..r.c[1])local at=st.towns[r.c[4]]b[#b+1]={'note',S.F(L(-10920),T(w[1])..(r.c[1]=='rail'and at and' — '..Town.name(at)or''),r.c[2],money(r.c[3]))}
end
for _,e in ipairs(NATW)do
if r.d[e[1]]then
local q=r.q and r.q[e[1]]or 10
b[#b+1]={'s',S.F(L(-10921),T(DECK:get('n_'..e[1])[1]),r.d[e[1]],q,q<4 and L(-10922)or'')}
end
end
local e,cost,_,at=natNext(n,r)if e and not r.c then
local w=DECK:get('n_'..e[1])b[#b+1]={'s',S.F(L(-10923),T(w[1]),S.F(T(w[2]),at and Town.name(at)or''),money(cost))}
end
b[#b+1]={'h',S.F(L(-10924),Town.name(t))}b[#b+1]={'r',L(-10925),money(t.gov)}if t.bw then
b[#b+1]={'note',S.F(L(-10920),T(DECK:get('t_'..t.bw[1])[1]),t.bw[2],money(t.bw[3]))}
end
for _,e in ipairs(TOWNW)do
local w=DECK:get('t_'..e[1])local why=townWhy(t,e)if not(why and S.year()<e[2])then
local cost,weeks=townCost(t,e)b[#b+1]={'h',T(w[1])}b[#b+1]={'s',T(w[2])}if why then
local q=t.big and t.big[e[1]]and(t.bq and t.bq[e[1]]or 10)b[#b+1]={'s',S.cap(why)..(q and S.F(L(-10926),t.big[e[1]],q,money(townCost(t,e)//1500))..(q<4 and L(-10927)or'')or'.')}
else
b[#b+1]={'r',L(-10928),S.F(L(-10929),money(cost),weeks)}if mayor then
local wait=t.bw and L(-10930)or t.gov<cost and L(-10931)or nil
b[#b+1]={'b',L(-10932),function()townBegin(t,e)S.note(S.F(L(-10933),T(w[1])))end,nil,wait}end
end
end
end
if not mayor then b[#b+1]={'s',L(-10934)}end
return b
end
local office0=U.screens.office
U.screens.office=function()local b=office0()local of=S.st.civ and S.st.civ.of
return b
end
local city0=U.screens.city
U.screens.city=function()local b=city0()local t=S.Hero.town()local done={}if t.big then for _,e in ipairs(TOWNW)do if t.big[e[1]]then done[#done+1]=S.lower(T(DECK:get('t_'..e[1])[1]))end end end
if done[1]then b[#b+1]={'s',L(-10935)..table.concat(done,', ')..'.'}end
return b
end
end
do
local S=Sim
local L,T,Town,U,K,Hero=S.L,S.T,S.Town,S.U,S.K,S.Hero
local clamp,max=S.clamp,math.max
local Hall={}S.Hall=Hall
local KIND=S.data(14340,3,3,nil)Hall.KIND=KIND
local SAYS=S.data(14343,3,3,nil)local function crews(t)local st=S.st
st.crews=st.crews or{}local list=st.crews[t.id]if not list then
list={}
for q=1,4 do
local r=S.hash(st.seed,t.id,q,401)local k=q<=2 and 1 or q-1
local d=2+r%9
local hon=r//7%10
list[q]={n=r//11%12+1,s=r//13%12+1,k=k,h=hon,d=d,l=d*(KIND:get(k)[6]+(9-hon)*3)//100,x=d*KIND:get(k)[7]*(10-hon)//1000}end
st.crews[t.id]=list
end
return list
end
Hall.crews=crews
function Hall.crewName(c)return S.People.name(c)..' · '..T(KIND:get(c.k)[1])end
function Hall.fame(c)local bad=(c.l+2*c.x)*10//max(1,c.d)return S.F(L(-10945),c.d,c.l,c.x)
..(c.d<3 and L(-10946)or bad<=2 and L(-10947)or bad<=6 and L(-10948)or L(-10949))end
function Hall.price(c,base,hero)return base*KIND:get(c.k)[3]//100*(100-(hero and c.cut or 0))//100 end
function Hall.done(c,late,skimp)c.d=c.d+1
if late then c.l=c.l+1 end
if skimp then c.x=c.x+1 end
c.cut=nil
end
function Hall.late(c)return S.rnd(100)<=KIND:get(c.k)[6]+(9-c.h)*3 end
function Hall.skimp(c)return S.rnd(1000)<=KIND:get(c.k)[7]*(10-c.h)end
local function mayorHere(t)
local of=S.st.civ and S.st.civ.of
return of and of.c==t.id and S.st.hero.town==t.id and of
end
local function payer(t,k,p)local own=Town.ownerOf(p)if own==2 then return'hero'end
if mayorHere(t)and(own==1 or k.id=='church')then return'gov'end
end
Hall.payer=payer
Hall.mayorHere=mayorHere
local function purse(t,who)return who=='hero'and S.st.hero.cash or t.gov end
Hall.purse=purse
local function acc(t,who)return who=='hero'and'hero'or{t.id,'gov'}end
Hall.acc=acc
local function razeCost(t,k)return max(500,Town.cost(t,k)//10)end
Hall.razeCost=razeCost
function Hall.canRaze(t,k,p,i)if Town.ownerOf(p)==2 then return not(S.Biz and S.Biz.of(t,i))end
return mayorHere(t)and Town.ownerOf(p)==1
end
S.on('week',function()local st=S.st
if not st or not st.towns then return end
for _,t in ipairs(st.towns)do
if t.rp then
for i,r in pairs(t.rp)do
local k,p=Town.at(t,i)local cond=p and Town.condOf(p)or 0
local c=crews(t)[r[3]]or crews(t)[2]local f=KIND:get(c.k)local who=r[4]==1 and'hero'or'gov'if not k or cond==0 or cond>=r[1]or Town.stageOf(p)==1 or who=='hero'and Town.ownerOf(p)~=2 then t.rp[i]=nil
else
local pay=Town.fix(t,i)*f[3]//100*(100-(r[5]or 0))//100//f[4]
if purse(t,who)>=pay then
S.pay(acc(t,who),{t.id,'folk'},pay,'repair')r[2]=r[2]+1
if r[2]==1 and not r[6]and Hall.late(c)then r[2]=0;r[6]=1 end
if r[2]>=f[4]then
r[2]=0
local now=cond+1
if now>=r[1]then
t.rp[i]=nil
local skimp=Hall.skimp(c)local nm=S.People.name(c)
if skimp then now=cond;S.news({'2h6','2h6'},t.id,{nm,nm},k.name,now)else S.news({'2h7','2h7'},t.id,k.name,now)end
Hall.done(c,r[6],skimp)end
local q=Town.setCond(t.plots[i],now)if Town.stageOf(q)==2 and now>=3 then q=q&~(3<<6)&~(255<<8)end
t.plots[i]=q
Town.touch(t)end
end
end
end
if not next(t.rp)then t.rp=nil end
end
end
end)local function razeWeeks(k,c)return max(1,K.weeks(k)//3)*KIND:get(c.k)[5]//100+1 end
local function raze(t,i,k,n)local p=t.plots[i]local who=Town.condOf(p)==0 and Town.ownerOf(p)~=2 and mayorHere(t)and'gov'or payer(t,k,p)if not who then return end
local c=crews(t)[n]or crews(t)[3]local cost=Hall.price(c,razeCost(t,k),who=='hero')if purse(t,who)<cost then S.note(who=='hero'and L(-10952)or L(-10953));return end
if Town.condOf(p)>0 and Town.stageOf(p)~=2 then Town.close(t,i,'razed')end
S.pay(acc(t,who),{t.id,'folk'},cost,'build')if t.rp then t.rp[i]=nil end
local h=S.st.hero
if h.home and h.home.town==t.id and h.home.plot==i then h.home=nil end
local late=Hall.late(c)t.rz=t.rz or{}
t.rz[i]={razeWeeks(k,c)+(late and 1+S.rnd(2)or 0),n,late,Town.ownerOf(p)==2 or nil}local of=mayorHere(t)local dear=k.cat=='care'or k.id=='church'or k.id=='park'if of and Town.ownerOf(p)~=2 then
of.appr=clamp(of.appr-(dear and 6 or 1),0,100)S.news({'2hA','2hA'},t.id,Town.pair(t),k.name)
end
S.note(S.F(L(-10955),S.People.name(c),razeWeeks(k,c)))while U.stack[#U.stack]and(U.stack[#U.stack][1]=='house'or U.stack[#U.stack][1]=='repair')do U.back()end
end
function Hall.razing(t,i)return t.rz and t.rz[i]end
S.on('week',function()local st=S.st
if not st or not st.towns then return end
for _,t in ipairs(st.towns)do
if t.rz then
for i,r in pairs(t.rz)do
r[1]=r[1]-1
if r[1]<=0 then
t.rz[i]=nil
local k=Town.at(t,i)t.plots[i]=r[4]and 2<<16 or 0
Town.touch(t)Hall.done(crews(t)[r[2]]or crews(t)[3],r[3])if k then S.news({'2hC','2hC'},t.id,k.name)end
end
end
if not next(t.rz)then t.rz=nil end
end
end
end)function Hall.panel(t,i,k,p,y)
local keep,line
if k.pub and S.Civic and S.Civic.keep then keep,line=S.Civic.keep(t,k)end
local s
if keep then
s=S.F(L(-10957),line,keep)..' '..(keep<100 and L(-10958)or keep>100 and L(-10959)or'')
elseif Town.ownerOf(p)==2 then s=L(-10960)elseif payer(t,k,p)then s=L(-10961)
elseif k.pub then s=L(-10962)else s=L(-10963)end
local w=S.House.wallOf(t,i)
local rz=Hall.razing(t,i)if rz then for q,ln in ipairs(U.wrap(S.F(L(-10964),rz[1]),16,448))do U.text(16,y+(q-1)*20,ln,16)end;return end
s=S.F(L(-10965),S.money(Town.price(t,i)))..(w and S.F(L(-10966),S.lower(T(S.House.walls():get(w)[1])))or'')..s
for q,ln in ipairs(U.wrap(s,16,448))do if q<=2 then U.text(16,y+(q-1)*20,ln,16)end end
local r=t.rp and t.rp[i]if r then U.text(16,y+42,S.F(L(-10967),r[1]),16)end
if payer(t,k,p)then
local both=Hall.canRaze(t,k,p,i)
U.btn(8,y+64,both and 228 or 464,54,L(-1567),function()U.go('repair',{t=t.id,i=i})end,true)if both then U.btn(244,y+64,228,54,L(-1569),function()U.go('hall_raze',{t=t.id,i=i})end)end
end
end
function Hall.crewRows(b,t,base,sel,onPick,who)
for n,c in ipairs(crews(t))do
b[#b+1]={'b',(sel==n and'[x]  'or'[  ]  ')..Hall.crewName(c),function()onPick(n)end,S.money(Hall.price(c,base,who=='hero'))}b[#b+1]={'s',T(KIND:get(c.k)[2])..' '..Hall.fame(c)..(who=='hero'and c.cut and S.F(L(-10968),c.cut)or'')}
end
local c=crews(t)[sel]if c then b[#b+1]={'b',S.F(L(-10969),S.People.name(c)),function()U.go('crew',{t=t.id,n=sel})end}end
end
U.screens.crew=function(a)local t=a and S.st.towns[a.t]if not t then return{{'h',L(-10970)}}end
local list=crews(t)a.n=clamp(a.n or 1,1,#list)local st,h=S.st,S.st.hero
local c,wk=list[a.n],S.st.day//7
local b={{'h',S.People.name(c)},{'s',S.cap(T(KIND:get(c.k)[1]))..' · '..Town.name(t)}}b[#b+1]={'t',Hall.fame(c)}b[#b+1]={'t',c.met==wk and T(SAYS:get(c.h>=7 and 1 or c.h>=4 and 2 or 3))or L(-10971)}
if c.cut then b[#b+1]={'s',S.F(L(-10972),c.cut)}end
local late=st.min+30>S.DAY and L(-10973)b[#b+1]={'b',L(-10974),function()st.min=st.min+30;c.met=wk end,L(-10975),
c.met==wk and L(-10976)or late or nil}b[#b+1]={'b',L(-10977),function()c.tried=wk
if S.rnd(10)+Hero.q(5)*2+(h.fame and h.fame[t.id]or 0)//20>=6 then
c.cut=4+S.rnd(4)+(9-c.h)//2
S.note(S.F(L(-10978),c.cut))
else S.note(L(-10979))end
end,nil,c.cut and L(-10980)or c.tried==wk and L(-10981)or nil}return b
end
local pick={}
local function gone()return{{'h',L(-10982)}}end
U.screens.repair=function(a)local st=S.st
if not(a and a.t and st.towns[a.t])then return gone()end
local t,i=st.towns[a.t],a.i
local k,p=Town.at(t,i)if not k or Town.condOf(p)==0 or Hall.razing(t,i)then return gone()end
local cond,who=Town.condOf(p),payer(t,k,p)local key=t.id*1000+i
if pick.key~=key then pick={key=key,v=10,f=3}end
pick.v=clamp(pick.v,math.min(cond+1,10),10)local b={{'h',S.F(L(-10983),T(k.name))}}b[#b+1]={'bar',L(-973),cond*10,cond}
if cond<9 then b[#b+1]={'slide',L(-10984),pick.v-cond,10-cond,function(v)pick.v=cond+v end,pick.v..'/10',tostring(cond+1),'10'}end
b[#b+1]={'s',L(-10985)}
local r=t.rp and t.rp[i]if r then b[#b+1]={'note',S.F(L(-10986),r[1],Hall.crewName(crews(t)[r[3]]or crews(t)[2]))}end
if not who then b[#b+1]={'t',L(-10987)};return b end
local steps=pick.v-cond
local c=crews(t)[pick.f]local f=KIND:get(c.k)local sum=Hall.price(c,Town.fix(t,i),who=='hero')//f[4]*f[4]*steps
b[#b+1]={'r',L(-942),S.money(sum)..(who=='hero'and L(-10988)or L(-10989))}
b[#b+1]={'r',L(-10990),S.F(L(-10991),steps*f[4])}local off=steps<=0 and L(-10992)or purse(t,who)<sum and(who=='hero'and L(-10993)or L(-6569))or nil
b[#b+1]={'b',S.F(L(-10994),pick.v),function()t.rp=t.rp or{}t.rp[i]={pick.v,0,pick.f,who=='hero'and 1 or nil,who=='hero'and c.cut or nil}S.note(S.F(L(-10995),S.People.name(c),pick.v,steps*f[4]))
end,nil,off}if r then b[#b+1]={'b',L(-10996),function()t.rp[i]=nil;if not next(t.rp)then t.rp=nil end end}end
b[#b+1]={'h',L(-10997)}Hall.crewRows(b,t,Town.fix(t,i)*max(1,steps),pick.f,function(n)pick.f=n end,who)
return b
end
local rzPick={}U.screens.hall_raze=function(a)if not(a and a.t and S.st.towns[a.t])then return gone()end
local t=S.st.towns[a.t]local k,p=Town.at(t,a.i)if not k then return gone()end
if Hall.razing(t,a.i)then return{{'h',T(k.name)},{'t',S.F(L(-10998),t.rz[a.i][1])}}end
local mine=Town.ownerOf(p)==2
local who=mine and'hero'or'gov'local dear=not mine and Town.condOf(p)>0 and(k.cat=='care'or k.id=='church'or k.id=='park')if rzPick.key~=t.id*1000+a.i then rzPick={key=t.id*1000+a.i,n=3}end
local c=crews(t)[rzPick.n]local b={{'h',S.F(L(-10999),T(k.name))},
{'s',(mine and L(-11000)or L(-11001))
..(dear and L(-11002)or'')},{'h',L(-11003)}}Hall.crewRows(b,t,razeCost(t,k),rzPick.n,function(n)rzPick.n=n end,who)b[#b+1]={'r',L(-10990),S.F(L(-11004),razeWeeks(k,c))}
b[#b+1]={'b',S.F(L(-11005),S.money(Hall.price(c,razeCost(t,k),who=='hero'))),function()U.back();raze(t,a.i,k,rzPick.n)end}return b
end
U.spotMore[#U.spotMore+1]=function(b,t,i)local k,p=Town.at(t,i)if not k then return end
if Town.condOf(p)==0 then
if Town.ownerOf(p)==2 or mayorHere(t)and Town.ownerOf(p)==1 then
b[#b+1]={'b',S.F(L(-11006),S.money(razeCost(t,k))),function()U.go('hall_raze',{t=t.id,i=i})end}end
end
if Town.condOf(p)==0 or Town.stageOf(p)==1 then return end
if k.cap==0 and S.House and S.House.drawn(k)then
b[#b+1]={'b',k.open and L(-11007)or L(-11008),function()U.go('house',{t=t.id,i=i})end}end
if Hall.razing(t,i)then b[#b+1]={'s',S.F(L(-10964),t.rz[i][1])}
elseif payer(t,k,p)then
local row={'g',{L(-1567),function()U.go('repair',{t=t.id,i=i})end}}if Hall.canRaze(t,k,p,i)then row[3]={L(-1569),function()U.go('hall_raze',{t=t.id,i=i})end}end
b[#b+1]=row
end
end
end
do
local S=Sim
local L,F,K,W,Town,Hero,U=S.L,S.F,S.K,S.W,S.Town,S.Hero,S.U
local clamp,min,max,hash=S.clamp,math.min,math.max,S.hash
local Life={}S.Life=Life
local function drivers()local st,h=S.st,S.st.hero
local t=h and st.towns[h.town]local P=S.Press and S.Press.active
local y,out,sum=S.year(),{},5
local function add(v,ru,en)sum=sum+v;out[#out+1]={v,{ru,en}}end
if P and t then
if P('war',t.id)then add(200,'война','the war')end
if P('harvest',t.id)then add(15,'неурожай','the failed harvest')end
if P('crisis',t.id)then add(-30,'кризис','the crisis')end
if P('boom',t.id)then add(5,'хорошие времена','the good times')end
end
if y>=1930 and y<1936 then add(-20,'великая депрессия','the depression')end
if y>=1939 and y<1947 then add(30,'карточки и дефицит','rationing and shortages')end
local cap=t and S.Towns and S.Towns.capital and S.Towns.capital(t)if cap and(cap.state or 0)<0 then add(15,'долги казны страны','the country\'s debts')end
return sum,out
end
Life.drivers=drivers
local function week()local st=S.st
if not st or not st.hero then return end
st.px,st.wx=st.px or 10000,st.wx or 10000
local a=drivers()local d=st.px*a//48000
if d==0 and a>0 and hash(st.seed,st.day,9801)%48000<st.px*a%48000 then d=1 end
st.px=clamp(st.px+d,5000,90000)local gap=st.px-st.wx
st.wx=st.wx+(gap>0 and(gap+11)//12 or gap<0 and gap//24 or 0)end
S.on('week',week)S.on('year',function()local st=S.st
if not st or not st.hero then return end
local lp,lw=st.lpx or 10000,st.lwx or 10000
local p,w=st.px or 10000,st.wx or 10000
st.lpx,st.lwx=p,w
local dp,dw=(p-lp)*1000//lp,(w-lw)*1000//lw
if dp>=30 or dp<=-10 then
S.news({'2i1','2i1'},0,Life.pct(dp),Life.pct(dw))end
end)function Life.pct(v)local a=math.abs(v)return(v>0 and'+'or v<0 and'-'or'')..a//10 ..(a%10>0 and(S.ru and','or'.')..a%10 or'')..' %'
end
local wage0=Town.wage
function Town.wage(t,base)return S.wx(wage0(t,base))end
local WARD_EDGE=4
local SPOT=setmetatable({},{__mode='k'})local function near(t,i)local d,c=(i-1)//36,(i-1)%36
local x,y=c%6,c//6
local v=0
for dy=-1,1 do
for dx=-1,1 do
local nx,ny=x+dx,y+dy
if(dx~=0 or dy~=0)and nx>=0 and nx<6 and ny>=0 and ny<6 then
local k,p=Town.at(t,d*36+ny*6+nx+1)if k then
if Town.condOf(p)==0 or Town.stageOf(p)==2 then v=v-3
elseif k.id=='park'then v=v+8
elseif k.cat=='prod'then v=v-(k.jobs>=40 and 8 or 4)elseif k.cat=='fun'or k.cat=='shop'then v=v+2 end
end
end
end
end
return clamp(v,-24,20)end
local function middle(i)local d,c=(i-1)//36,(i-1)%36
if d>0 then return-WARD_EDGE*d end
local r=math.abs(2*(c//6)-5)+math.abs(2*(c%6)-5)return r<=2 and 15 or r<=4 and 8 or r<=6 and 3 or 0
end
local function townPart(t)local v=0
local e=S.Civic and S.Civic.econ and S.Civic.econ(t)
v=v+(e==1 and 10 or e==3 and-8 or e==4 and-20 or 0)local sc=S.Civic and S.Civic.scales and S.Civic.scales(t)if sc then v=v+((sc.safe or 5)-5)*3 end
if S.Towns and S.Towns.gone and S.Towns.gone(t)then v=v-40 end
if S.Towns and S.Towns.sick and S.Towns.sick(t)then v=v-5 end
return v
end
Life.townPart=townPart
function Town.spot(t,i)if not(S.st and i and t.plots[i])then return 100 end
local wk=S.st.day//7
local c=SPOT[t]if not c or c.w~=wk then c={w=wk,town=townPart(t)};SPOT[t]=c end
local v=c[i]if not v then
local d=1+(i-1)//36
if not c[-d]then c[-d]=(S.Civic.wardInfo(t,d).prestige-5)*2 end
v=clamp(100+middle(i)+near(t,i)+c.town+c[-d],40,165)c[i]=v
end
return v
end
function Life.why(t,i)local out={}local m,n,tp=middle(i),near(t,i),townPart(t)local prestige=S.Civic.wardInfo(t,1+(i-1)//36).prestige
if prestige>=7 then out[#out+1]=L(-11010)
elseif prestige<=3 then out[#out+1]=L(-11011)end
if m>=8 then out[#out+1]=L(-11012)elseif m<0 then out[#out+1]=L(-11013)end
if n>=6 then out[#out+1]=L(-11014)elseif n<=-6 then out[#out+1]=L(-11015)end
if tp>=8 then out[#out+1]=L(-11016)elseif tp<=-8 then out[#out+1]=L(-11017)end
return out
end
local rent0=Town.rent
function Town.rent(t,k,i)
local v=rent0(t,k,i)if not i then return v end
local sp=Town.spot(t,i)return v*sp//100
end
S.on('week',function()local st=S.st
if not(st and st.towns and S.Towns and S.Towns.outbreak)then return end
local y=S.year()for _,a in ipairs(st.towns)do
local r=st.tl and st.tl[a.id]
if r and r.sick and r.sick>=2 then
for _,b in ipairs(st.towns)do
local rb=st.tl and st.tl[b.id]if b~=a and not(rb and(rb.sick or rb.sy==y))and Town.pop(b)>=30 then
local d=W.dist(a.cells[1],b.cells[1])local rail=Town.rail(a)and Town.rail(b)if d*W.KM<=40 or rail and d*W.KM<=120 then
local sc=S.Civic and S.Civic.scales and S.Civic.scales(b)local guard=sc and(sc.care or 4)+(sc.clean or 5)or 9
local odds=clamp(130-guard*6,15,130)//(1+d//(rail and 8 or 4))if hash(st.seed,st.day,a.id*97+b.id,9802)%1000<odds then S.Towns.outbreak(b,r.sk,a)end
end
end
end
end
end
end)S.on('week',function()local st=S.st
local h=st and st.hero
if not h or h.dead or h.jail or h.army or not S.winter()then return end
local hm=h.home
if not(hm and hm.own)then return end
local t=st.towns[hm.town]local k=t and Town.at(t,hm.plot)if not k then return end
local sum=S.px(100+min(k.cap,30)*8)local paid=min(sum,h.cash)if paid>0 then S.pay('hero',{t.id,'biz'},paid,'fuel')end
if paid<sum then h.mood=max(0,h.mood-6);S.news({'2iA','2iA'},0)end
end)local era0=U.screens.era
if era0 then
U.screens.era=function(...)local b=era0(...)local st=S.st
local p,w=st.px or 10000,st.wx or 10000
local _,why=drivers()local list={}for _,e in ipairs(why)do list[#list+1]=S.T(e[2])end
table.insert(b,2,{'r',L(-11019),Life.pct((p-10000)//10)})
table.insert(b,3,{'r',L(-11020),Life.pct((w-10000)//10)})table.insert(b,4,{'s',#list>0 and F(L(-11021),table.concat(list,', '))or L(-11022)})
return b
end
end
end
do
local S=Sim
local L,U,A,H,P,C=S.L,S.U,S.A,S.Hero,S.People,S.Check
local M={}S.Archive=M
local names={{'2iF','2iF'},{'2iG','2iG'},{'2iH','2iH'},{'2iI','2iI'},{'2iJ','2iJ'},{'2iK','2iK'}}
local value={75,350,270,180,20,10}local state={{'2iL','2iL'},{'2iM','2iM'},{'2iN','2iN'},{'2iO','2iO'}}function M.keep(id,p)local h=S.st.hero
h.keeps=h.keeps or{}if h.keeps[id]then return end
h.keeps[id]={day=S.st.day,town=h.town,status=1,gen=0,who=p and{n=p.n,s=p.s,f=p.f,name=p.name}or nil}
S.news({'2iP','2iP'},0,names[id])end
function M.inherit(old,h)h.books=old.books
for i,r in pairs(old.keeps or{})do
if r.status==1 then
h.keeps=h.keeps or{}h.keeps[i]={day=r.day,town=r.town,status=1,gen=r.gen+1,who=r.who}
end
end
end
local function available(h,id)local r=h.keeps and h.keeps[id]return r and r.status==1 and r
end
local function person(h,p)for _,q in ipairs(h.pp)do if p==q and p.town==h.town then return true end end
end
local function price(i)return S.px(value[i])end
A.register('souvenir','archive',{'2iQ','2iQ'},{mins=20,
test=function(h,t,i,x)if not x or not available(h,x.id)then return L(-11035)end
if x.to then
if not person(h,x.to)then return L(-11036)end
elseif t.biz<price(x.id)then return L(-11037)end
end,run=function(h,t,i,x)local r=available(h,x.id)if x.to then
r.status=3
S.Memory.remember(x.to,'help')x.to.rel=math.min(100,x.to.rel+12);S.Self.mark('generous')return L(-11038)end
r.status=2
S.pay({t.id,'biz'},'hero',price(x.id),'sale')
S.Mind.change(h,5)return S.T(names[x.id])..' +'..S.money(price(x.id))end})local function confirm(i,p)local x={id=i,to=p}local label=p and L(-11039)or L(-822)return{'b',p and P.name(p)or label,function()U.ask(label..'?',S.T(names[i])..' · '..(p and P.name(p)or S.money(price(i))),label,function()
local _,msg=A.run(A.by.souvenir,nil,x)return msg
end)end,not p and S.money(price(i))or nil,A.can(A.by.souvenir,nil,x)}end
U.screens.keeps=function()local h=S.st.hero
local b={{'h',L(-11040)},{'s',L(-11041)}}
if not h.keeps then b[#b+1]={'t',L(-11042)}end
for i,label in ipairs(names)do
local r=h.keeps and h.keeps[i]if r then
b[#b+1]={'b',S.T(label),function()U.go('keepsake',i)end,S.T(state[r.status])}
b[#b+1]={'s',S.st.y0+r.day//336 ..' · '..S.Town.name(S.st.towns[r.town])}end
end
return b
end
U.screens.keepsake=function(i)local h=S.st.hero
local r=h.keeps and h.keeps[i]if not r then return U.screens.keeps()end
local b={{'h',S.T(names[i])},{'r',S.Town.name(S.st.towns[r.town]),tostring(S.st.y0+r.day//336)},
{'r',S.T(state[r.status]),S.F(L(-11043),r.gen)}}if r.who then b[#b+1]={'t',P.name(r.who)}end
if available(h,i)then
b[#b+1]=confirm(i)b[#b+1]={'s',L(-11044)}for _,p in ipairs(h.pp)do if p.town==h.town then b[#b+1]=confirm(i,p)end end
end
return b
end
S.Scene.def('bundle',{t={'2ib','2ib'},x=function(a)return S.F(L(-11046),S.T(names[a.i]))end,
o={{{'2id','2id'},function()H.fx({energy=-20});return L(-11048)end,can=function()if S.st.hero.energy<20 then return L(-11049)end end},
{{'2ig','2ig'},function(a)local p=S.Secret.find({uid=a.uid})if p then p.rel=math.max(0,p.rel-4)end
return L(-11051)end,can=function(a)
local p=a.uid and S.Secret.find({uid=a.uid})if not p or p.town~=S.st.hero.town or p.rel<40 then return L(-11052)end
end},{{'2ij','2ij'},function(a)local r=available(S.st.hero,a.i)if r then r.status=4;S.Mind.change(S.st.hero,6)end
return L(-11054)end}}})local topics={'speech','talk','money','med','law','cook','eng','surv'}local function topic(i)return topics[i-47]end
local function shelf(h)return h.home and h.home.town==h.town and S.Town.isOpen(H.town(),h.home.plot)end
A.register('shelve','archive',{'2il','2il'},{home=true,mins=10,test=function(h,t,i,n)if not n or not topic(n)or not S.Things.has(n)or h.books and h.books[n]then return L(-11056)end
end,run=function(h,t,i,n)
S.Things.take(n);h.books=h.books or{};h.books[n]=true
return S.Things.name(n)..L(-11057)end})A.register('studybook','archive',{'2io','2io'},{home=true,mins=90,tire=6,once=true,test=function(h,t,i,n)if not n or not topic(n)or not(h.books and h.books[n])then return L(-11059)end
end,run=function(h,t,i,n)local sk=topic(n)local inc=C.learn(sk,3,'book')h.reading=h.reading or{};h.reading[n]=(h.reading[n]or 0)+1
S.Mind.change(h,-4)return S.T(C.SK[C.SKBY[sk]][2])..' +'..inc..L(-11060)end})local function knows(h,n)return(h.reading and h.reading[n]or 0)>=3 end
A.register('booktalk','archive',{'2ir','2ir'},{mins=45,tire=3,once=true,test=function(h,t,i,x)if not x or not knows(h,x.id)or not person(h,x.p)then return L(-11062)end
if(x.p.discuss or 0)>S.st.day then return L(-11063)end
end,run=function(h,t,i,x)local p,sk=x.p,topic(x.id)local r,n,parts=C.roll({s={4,5},sk=sk,p=p,dom='social'},'book'..x.id)p.discuss=S.st.day+7
if r>=0 then
p.rel=math.min(100,p.rel+6);S.Memory.remember(p,'studyGroup');C.learn(sk,3,'teacher')else S.Mind.change(h,2)end
return C.say(r,n,parts)end})U.screens.shelf=function()local h=S.st.hero
local b={{'h',L(-11064)},{'s',L(-11065)}}
if not shelf(h)then b[#b+1]={'note',L(-11066)}end
local any=false
for n=48,55 do
local sk=topic(n)if h.books and h.books[n]then
any=true
b[#b+1]=U.action('studybook',nil,n,S.Things.name(n),S.T(C.SK[C.SKBY[sk]][2])..' · '..(h.reading and h.reading[n]or 0))
elseif S.Things.has(n)then
any=true;b[#b+1]=U.action('shelve',nil,n,S.Things.name(n),L(-11055))end
end
if not any then b[#b+1]={'t',L(-11067)}end
b[#b+1]={'b',L(-4019),U.link('shop')}
return b
end
U.personMore[#U.personMore+1]=function(b,p)local h=S.st.hero
if not h.reading or p.town~=h.town then return end
for n=48,55 do
if knows(h,n)then b[#b+1]=U.action('booktalk',nil,{id=n,p=p},S.Things.name(n),L(-11068))end
end
end
function M.rows(b)
b[#b+1]={'g',{L(-11040),U.link('keeps')},{L(-45),U.link('shelf')}}end
S.on('week',function()local st,h=S.st,S.st.hero
if h.dead or h.jail or h.army or st.way then return end
if st.mil and st.mil.vet and(st.mil.vet.m or 0)>0 then M.keep(4)end
if st.day%28~=0 or not h.keeps or h.home or S.Scene.waiting()>0 or not S.Town.rail(H.town())then return end
if S.hash(st.seed,st.day,94)%12~=0 then return end
for i=1,#names do
if available(h,i)then
local a={i=i}for _,p in ipairs(h.pp)do if p.rel>=40 and p.town==h.town then a.uid=S.Memory.id(p);break end end
S.Scene.push('bundle',a);break
end
end
end)end
do
local S=Sim
local L,U,H,T,A=S.L,S.U,S.Hero,S.Town,S.A
local M={}S.Bio=M
function M.record(h,debit,sum)local k=debit and'spentLife'or'earnedLife'local v=h[k]or{0,0}local low=v[2]+sum%100000000
v[1],v[2]=v[1]+sum//100000000+low//100000000,low%100000000
h[k]=v
end
local function money(v)if v and v[1]>0 then return'$'..v[1]..string.format('%06d.%02d',v[2]//100,v[2]%100)end
return S.money(v and v[2]or 0)end
function M.post(h)local j=h.job
if not j then return end
h.posts=h.posts or{}local l=h.posts
local prev=l[#l]local k=T.at(S.st.towns[j.town],j.plot)
if not k or prev and prev.k==k.id and prev.tier==j.tier and prev.town==j.town and prev.plot==j.plot then return end
if#l==10 then table.remove(l,1)end
l[#l+1]={town=j.town,k=k.id,plot=j.plot,tier=j.tier,day=S.st.day}end
local function init(st)local h=st.hero
if not h then return end
h.sinceBio=h.sinceBio or st.day
h.startTown=h.startTown or h.town
h.settled=h.settled or(h.home and h.home.town or h.town)end
M.init=init
S.on('load',init)S.on('begin',function()init(S.st);M.post(S.st.hero)end)function M.event(kind)local h=S.st.hero
h.periods=h.periods or{}
h.periods[kind]=(h.periods[kind]or 0)+1
end
local function row(b,ru,en,v)b[#b+1]={'r',L(ru,en),tostring(v)}end
U.screens.biography=function()local st,h=S.st,S.st.hero
local b={{'h',H.name()},{'s',S.Secret.title(h)}}row(b,'Возраст','Age',H.age())row(b,'Происхождение','Origin',S.Story.originTitle()or T.name(st.towns[h.born or h.startTown or h.town]))
row(b,'Образование','Education',h.edu..'/3')row(b,'Смен за жизнь','Shifts worked',h.shifts)row(b,'Построено','Buildings built',h.built or 0)for _,j in ipairs(h.posts or{})do
local t=st.towns[j.town]b[#b+1]={'s',(st.y0+j.day//336)..' · '..T.name(t)..' · '..S.Work.postName(j.k,j.plot,j.tier,st.y0+j.day//336)}
end
b[#b+1]={'s',S.F(L(-11069),st.y0+(h.sinceBio or st.day)//336)}row(b,'Получено','Received',money(h.earnedLife))row(b,'Потрачено','Spent',money(h.spentLife))
row(b,'Деньги и вклад','Cash and savings',S.money(h.cash+h.bank))row(b,'Дети','Children',#(st.fam and st.fam.kids or{}))row(b,'Знакомые','Contacts',#h.pp)local best
for _,p in ipairs(h.pp)do if not best or p.rel>best.rel then best=p end end
if best then
row(b,'Самый близкий','Closest contact',S.People.name(best))
if h.dead and best.rel>=60 then b[#b+1]={'s',S.F(L(-11070),S.People.name(best))}end
end
row(b,'Спасено жизней','Lives saved',S.Check.n('saved'))row(b,'Выпущено учеников','Pupils taught',S.Check.n('taught'))
row(b,'Сдержано обещаний','Promises kept',S.Check.n('kept'))row(b,'Судебные дела','Legal cases',h.cases or 0)for _,id in ipairs(S.Press.history)do
local n=h.periods and h.periods[id]if n then b[#b+1]={'r',S.T(S.Press.KINDS:get(id).t),tostring(n)}end
end
if h.dead then row(b,'Причина смерти','Cause of death',S.T(H.CAUSE[h.dead.cause]or H.CAUSE.ill))end
b[#b+1]={'g',{L(-11071),U.link('deeds')},{L(-11072),U.link('chapters')},{L(-11073),U.link('perks')},{L(-11074),U.link('rep')}}return b
end
local function district(h)if h.home and h.home.town==h.town then return S.Civic.wardInfo(H.town(),1+(h.home.plot-1)//36)end
end
function M.speed(h)local n,family=0,false
for _,p in ipairs(h.pp)do
if p.town==h.town then n=n+1;family=family or p.kin or p.mate end
end
return 1+math.min(2,n)+(family and 2 or 0)+(h.job and h.job.town==h.town and 1 or 0)+((h.fame and h.fame[h.town]or 0)>=20 and 1 or 0)+(h.cash+h.bank>=1000 and 1 or 0)
end
function M.adjust()local h,st=S.st.hero,S.st
if not h or h.dead or h.jail or h.army or st.way then return end
if not h.home or h.home.town~=h.town or h.homeDay==st.day then return end
h.homeDay=st.day
if h.settled~=h.town then
h.settled,h.adjust=h.town,56
S.news({'2j3','2j3'},0,T.pair(H.town()))
end
if(h.adjust or 0)>0 then
h.adjust=math.max(0,h.adjust-M.speed(h))if h.adjust==0 then
S.Mind.change(h,-10);S.Self.fame(h.town,2)S.news({'2j4','2j4'},0,T.pair(H.town()))elseif st.day%7==0 then S.Mind.change(h,5)end
end
if st.day%28~=0 then return end
local q=district(h)if q.clean<=3 then H.fx({clean=-6})elseif q.clean>=8 then H.fx({clean=5})end
if q.safe<=3 then S.Mind.change(h,4)end
if q.prestige>=7 and#h.pp<S.People.MAX()then S.People.chance(H.town(),h.home.plot,35)end
end
S.on('night',M.adjust)function M.penalty(h,t)return h.settled==t.id and(h.adjust or 0)>0 and((h.adjust+9)//10)or 0
end
A.register('neighbours','relocate',{'2j5','2j5'},{home=true,once=true,mins=60,tire=6,run=function(h,t)
local q=district(h)if h.settled==h.town and(h.adjust or 0)>0 then h.adjust=math.max(1,h.adjust-5)end
local p=S.People.chance(t,h.home.plot,math.min(90,35+q.services*4+q.prestige*2))if p then p.rel=math.min(100,p.rel+6);return S.People.name(p)end
S.Mind.change(h,-2)
return L(-11078)end})function M.rows(b,h)if h.settled==h.town and(h.adjust or 0)>0 then
b[#b+1]={'bar',L(-11079),(56-h.adjust)*100//56}b[#b+1]={'s',S.F(L(-11080),(h.adjust+M.speed(h)-1)//M.speed(h))}
end
b[#b+1]={'b',L(-8743),U.link('wards')}if h.home and h.home.town==h.town then b[#b+1]=U.action('neighbours')end
end
end
do
local S=Sim
local U,W,Hero,Town,L=S.U,S.W,S.Hero,S.Town,S.L
local LANG='simlang.txt'function S.setLang(ru)S.ru=ru
if ctx and ctx.storage then pcall(function()ctx.storage:write(LANG,ru and'ru'or'en')end)end
U.page=1
end
local function alive(ms)local b=ctx and ctx.budget;if b and b.extend then pcall(b.extend,b,ms or 4000)end end
local function later(fn)if not(ctx and ctx.after)then return false end
local ok,r,e=pcall(function()return ctx:after(30,fn)end)return ok and r~=false and not e
end
function U.prepare()local top=U.stack[#U.stack]local need=top and U.heavy[top[1]]if not need or U.busy then return end
local work,word=need()if not work then return end
local function go()
alive(30000)if not U.busy then return end
local ok,err=S.Log.call('timer '..tostring(word),work)U.busy,U.busyGo=nil,nil
if not ok then S.err=err;S.note(tostring(err))end
U.redraw()end
U.busy,U.busyGo=word,go
if not later(go)then go()end
end
function S.begin(year,place,who,origin,code,nations)
local seed=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+year
if code and code~=''then seed=tonumber(code)+year*1000000 end
W.size(S.Create and S.Create.size)local step=W.make(seed,year,nations)U.home('gen',20)
local function finish()local st=S.st
st.level=S.Create.level or 2
local order={}for id,t in ipairs(st.towns)do order[#order+1]={id,Town.pop(t)}end
table.sort(order,function(a,b)return a[2]<b[2]end)local id=place==3 and 1 or place==2 and order[#order*3//4][1]or order[#order//4][1]
if origin and S.Story then S.Story.begin(origin,who);S.Create.p=nil
else
Hero.new(id,who)S.news({'2j9','2j9'},id,Town.pair(st.towns[id]))end
S.TownArt.forget();S.Map.forget();S.Map.center,S.Map.sel,S.Map.trace,S.Map.pin=nil,nil,nil,nil
S.fire('begin')S.save()U.home('hero')if S.Story then S.Story.tick()end
end
local waiting=false
local go
local function tick()if waiting then waiting=false;go()end end
go=function()while step do
alive(20000)local left=step()if left==0 then step=nil;S.genTap=nil;finish();break end
U.stack[1][2]=left
waiting=later(tick)if waiting then break end
end
U.redraw()end
S.genTap=tick
waiting=later(tick)if not waiting then go()end
end
function on_load(c)ctx=c or ctx
local ok,s=pcall(function()return ctx.storage:read(LANG)end)S.ru=not(ok and type(s)=='string'and s:match('^en'))
S.Log.start()U.home('start')end
function on_draw(a,b)local g=b or a
alive()if not U.busy then pcall(U.prepare)end
local ok,err=S.Log.call('draw',U.draw,g)if not ok then g:clear(0);pcall(function()g:text(8,8,'ERR',{font=U.font(20)});g:text_box(8,40,464,700,tostring(err),{font=U.font(16)})end);S.err=err end
end
local downX,downY
function on_input(c,e)if not e then e=c else ctx=c or ctx end
alive()local done=true
local ok,err=S.Log.call('input',function()if e.type=='key'then
if e.phase and e.phase~='down'then return end
done=U.key(e.key)elseif e.type=='pointer'and e.phase=='down'then downX,downY=e.x or 0,e.y or 0;return
elseif e.type=='pointer'and e.phase=='up'or e.type=='touch'then
local x,y=e.x or 0,e.y or 0
local u,v=x-(downX or e.down_x or x),y-(downY or e.down_y or y)downX,downY=nil,nil
if S.genTap then S.genTap()elseif U.busy then U.busyGo()elseif not U.swipe(u,v)then U.tap(x,y)end
else return end
if S.Story and S.st and S.st.hero then S.Story.tick();if S.Scene then S.Scene.tick()end end
U.prepare()U.redraw()end)if not ok then S.err=err;S.note(tostring(err));U.redraw()end
return done
end
function on_tick()end
function on_resume()U.redraw()end
function on_leave()
local ok=not(S.st and S.st.hero)or S.st.hero.dead or S.save()S.Log.leave()return ok
end
end
do
local S=Sim
local L,T,Town,U,K,Hero=S.L,S.T,S.Town,S.U,S.K,S.Hero
local clamp,max,min=S.clamp,math.max,math.min
local Hall,H=S.Hall,S.House
local job={}local function town(a)return a and S.st.towns[a.t]end
local USE={{'2jA','2jA'},{'2jB','2jB'},{'2jC','2jC'},{'2jD','2jD'}}local TALL={2,4,2,5}local function woodOk(k)return k.cap>0 or k.id=='farm'or k.id=='fishery'or k.id=='sawmill'end
local function cur()if not job.home then return K.list[K.by[job.kinds[job.n]]]end
return K.list[K.by[job.p==4 and'offices'or job.p==1 and(job.w==1 and'hut'or'house')or job.fl<=3 and'rows'or'tenement']]end
local function most()return math.min(TALL[job.w],job.p==1 and 2 or 5)end
local function rowsFor(k)if not(job.home and job.fl)then return H.plan(k)end
local base,r=H.plan(k),{}for f=1,job.fl do
local q=''for c=1,job.rm do
local x=job.p==1 and(base[f]and base[f]:sub(c,c)or'')or job.p==4 and'f'or job.p==3 and f==1 and(c%2==1 and's'or'p')or'r'
q=q..(x~=''and x or'e')end
r[f]=q
end
return r
end
local function base(t,k)return H.cost(t,k,rowsFor(k),job.w)end
local function needLand(t)return not(job.at and Town.ownerOf(t.plots[job.at])==2)end
local function start(t,k,sum)local st,h=S.st,S.st.hero
local who,c=job.who,job.c>0 and Hall.crews(t)[job.c]
local land=who=='hero'and needLand(t)and Town.land(t)or 0
local old=job.at and t.plots[job.at]~=0 and Town.at(t,job.at)local clear=old and Hall.razeCost(t,old)or 0
sum=sum+clear
if Hall.purse(t,who)<sum+land then S.note(who=='hero'and L(-997)or L(-6569));return false end
if old and Town.condOf(t.plots[job.at])>0 then Town.close(t,job.at,'razed')end
if old and t.rp then t.rp[job.at]=nil end
local i=Town.build(t,K.by[k.id],false,who=='hero'and 2 or nil,job.at)if not i then S.note(L(-11086));return false end
if land>0 then S.pay('hero',{t.id,'gov'},land,'land')end
S.pay(Hall.acc(t,who),who=='hero'and{t.id,'biz'}or{t.id,'folk'},sum,'build')local weeks=c and K.weeks(k)*Hall.KIND:get(c.k)[5]//100 or 255
local late=c and Hall.late(c)if late then weeks=weeks+2+S.rnd(3)end
t.plots[i]=t.plots[i]&~(255<<8)|clamp(weeks,1,255)<<8
H.setWall(t,i,job.w)if k.cap>0 or k.id=='offices'then st.plans=st.plans or{};st.plans[t.id*1000+i]={k=K.by[k.id],r=rowsFor(k)}end
if c then Hall.done(c,late)else st.self={t=t.id,i=i,left=K.weeks(k)*10}end
if who=='hero'then S.Legacy.site(t,i,k)end
if job.biz and S.Biz.start then S.Biz.start(t,i)end
local of=who=='gov'and Hall.mayorHere(t)if of then of.appr=min(100,of.appr+3)end
Town.touch(t)S.note(c and S.F(L(-11087),S.People.name(c),K.weeks(k)*Hall.KIND:get(c.k)[5]//100)
or S.F(L(-11088),st.self.left))U.back();U.back()return true
end
U.screens.project=function(a)
local t=town(a)if not t then return{{'h',L(-11089)}}end
if job.a~=a then
job={a=a,who=a.who or'hero',at=a.at,biz=a.biz,kinds=a.kinds or{},home=a.home,n=1,c=3,p=1,fl=1,rm=2}local k=cur()job.w=(job.home or not woodOk(k))and 2 or 1
end
local b={{},{'s',Town.name(t)..L(-11090)}}
if job.home then
b[#b+1]={'t',L(-11091)}for n,u in ipairs(USE)do b[#b+1]={'b',(job.p==n and'[x]  'or'[  ]  ')..T(u),function()job.p=n;if n>1 and job.rm<3 then job.fl,job.rm=2,4 end
end}end
elseif#job.kinds>1 then
local row={'g'}for n,id in ipairs(job.kinds)do row[#row+1]={T(K.list[K.by[id]].name),function()job.n=n end,job.n==n}end
b[#b+1]=row
end
local k=cur()if not k.open then
b[#b+1]={'t',L(-9054)}local row,year={'g'},S.year()for w=1,H.walls().n do
local x=H.walls():get(w)if year>=x[4]and(w~=1 or woodOk(k))then row[#row+1]={T(x[1])..(job.home and S.F(L(-11092),TALL[w])or''),function()job.w=w end,job.w==w}end
end
b[#b+1]=row
if not woodOk(k)then b[#b+1]={'s',L(-11093)}end
end
if job.w==1 and not woodOk(k)then job.w=2 end
k=cur()local wl=H.walls():get(job.w)if job.home then
local top=most()job.fl,job.rm=clamp(job.fl,1,top),clamp(job.rm,1,5)
k=cur()if top>1 then b[#b+1]={'slide',L(-11094),job.fl,top,function(v)job.fl=v end}else b[#b+1]={'r',L(-11094),'1'}end
b[#b+1]={'slide',L(-11095),job.rm,5,function(v)job.rm=v end}b[#b+1]={'s',L(-11096)}
else
local n=0
for _,r in ipairs(rowsFor(k))do n=n+#r end
b[#b+1]={'s',S.F(L(-11097),n)}end
b[1]={'h',S.F(L(-11098),T(k.name))..(k.open and''or', '..S.lower(T(wl[1])))}
local sum=base(t,k)b[#b+1]={'r',L(-6708),S.money(sum)}if job.who=='hero'and needLand(t)then b[#b+1]={'r',L(-11099),S.money(Town.land(t))}end
if not k.open then b[#b+1]={'s',S.F(L(-11100),S.lower(T(wl[1])),wl[2])}end
b[#b+1]={'b',L(-11101),function()U.go('tender',a)end}return b
end
U.screens.tender=function(a)local t=town(a)if not t or job.a~=a then return{{'h',L(-11089)}}end
local k=cur()local sum0=base(t,k)
local b={{'h',S.F(L(-11102),T(k.name))},{'s',Town.name(t)..L(-11103)}}local mine=job.who=='hero'and k.cap>0 and k.cap<=8 and job.w==1 and not S.st.self
if not mine and job.c==0 then job.c=3 end
local c=job.c>0 and Hall.crews(t)[job.c]local sum=c and Hall.price(c,sum0,job.who=='hero')or sum0*45//100
local land=job.who=='hero'and needLand(t)and Town.land(t)or 0
local old=job.at and t.plots[job.at]~=0 and Town.at(t,job.at)
if old then land=land+Hall.razeCost(t,old)end
b[#b+1]={'h',L(-11104)}if mine then
b[#b+1]={'b',(job.c==0 and'[x]  'or'[  ]  ')..L(-11105),function()job.c=0 end,S.money(sum0*45//100)}
b[#b+1]={'s',L(-11106)}
end
Hall.crewRows(b,t,sum0,job.c,function(n)job.c=n end,job.who)b[#b+1]={'h',L(-11107)}b[#b+1]={'r',L(-942),S.money(sum+land)..(land>0 and L(-11108)or'')}b[#b+1]={'r',L(-10990),c and S.F(L(-11004),K.weeks(k)*Hall.KIND:get(c.k)[5]//100)or S.F(L(-11109),K.weeks(k)*10)}
local short=Hall.purse(t,job.who)<sum+land and(job.who=='hero'and L(-10993)or L(-6569))or nil
b[#b+1]={'b',job.who=='hero'and S.F(L(-11110),S.money(sum+land))or S.F(L(-11111),S.money(sum)),
function()start(t,k,sum)end,nil,short}if job.who=='hero'and S.Money then b[#b+1]=S.Money.creditRow(k.cap>0 and'h'or'b',sum+land,function()return start(t,k,sum)end)end
return b
end
local function mySite(t,i)local s=S.st.self
if s and s.t==t.id and s.i==i then
if Town.ownerOf(t.plots[i])~=2 or Town.stageOf(t.plots[i])~=1 then S.st.self=nil;return end
return s
end
end
function Hall.selfSite(t,i)return mySite(t,i)~=nil end
local function work(t,i)local st,h=S.st,S.st.hero
local s=mySite(t,i)if not s then return end
s.left=s.left-1
s.day=st.day
st.min=st.min+210
Hero.fx({energy=-Hero.tire(22,true),food=-12})if s.left%3==0 then Hero.fx({health=-1},'tired')end
if s.left<=0 then
st.self=nil
t.plots[i]=t.plots[i]&~(255<<8)|1<<8
S.note(L(-11112))else S.note(S.F(L(-11113),s.left))end
end
U.spotMore[#U.spotMore+1]=function(b,t,i)local s=mySite(t,i)if not s then return end
local st,h=S.st,S.st.hero
local off=h.town~=t.id and L(-11114)or st.min+210>S.DAY and L(-10973)
or h.job and s.day==st.day and L(-11115)or h.energy<25 and L(-467)or nil
b[#b+1]={'b',L(-11116),function()work(t,i)end,L(-11117),off}
b[#b+1]={'s',S.F(L(-11118),s.left)}end
end
do
local S=Sim
local U,L,T,A,C,P=S.U,S.L,S.Town,S.A,S.Check,S.People
local R={}S.Career=R
local branch={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,
plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local fields={{{{'2jl','2jl'},'med'},{{'2jm','2jm'},'mind'},{{'2jn','2jn'},'surv'},{{'2jo','2jo'},'probe'},{{'2jp','2jp'},'manage'}},
{{{'2jq','2jq'},'probe'},{{'2jr','2jr'},'fight'},{{'2js','2js'},'law'}},{{{'2jt','2jt'},'teach'},{{'2ju','2ju'},'speech'},{{'04I','04I'},'mind'}},{{{'0-M','0-M'},'eng'},{{'2jv','2jv'},'build'},{{'2jw','2jw'},'lead'}},
{{{'2jx','2jx'},'probe'},{{'2jy','2jy'},'speech'}},{{{'2jz','2jz'},'drive'},{{'2j+','2j+'},'manage'}},{{{'2j-','2j-'},'money'},{{'2k0','2k0'},'probe'}},{{{'2k1','2k1'},'law'},{{'2k2','2k2'},'talk'}},
{{{'2k3','2k3'},'trade'},{{'2k4','2k4'},'talk'}},{{{'0K+','0K+'},'cook'},{{'2k5','2k5'},'talk'}},{{{'2k6','2k6'},'surv'},{{'2k7','2k7'},'eng'}},{{{'2k8','2k8'},'lead'},{{'2k9','2k9'},'talk'}}}
local function field(j)if not j then return end
local t=S.st.towns[j.town]local k=t and T.at(t,j.plot)if k then return branch[k.id]or 12 end
end
R.field=field
function R.spec(h,j)local f=h.trades and field(j or h.job)local r=f and h.trades[f]return r and fields[f][r.pick]end
function R.bonus(h,sk)local e=R.spec(h)return e and e[2]==sk and 8 or 0
end
function R.member(h,i)local j=h.job
local id=j and j.team and j.team[i]if id then
for _,p in ipairs(h.pp)do
if p.uid==id and p.work==j.plot and p.town==j.town then return p end
end
end
end
function R.support(h)
local points=(h.burnout or 0)>=60 and-10 or 0
for i=1,3 do
local p=R.member(h,i)if p then
local f=p.rs
points=points+S.clamp((p.rel+(f and f.tr-f.rs or 0)-20)//12,-6,6)end
end
return points+S.School.support(h)end
function R.shift(h,t,day)day=day or S.st.day
local j=h.job
local f=field(j)if not f or j.town~=t.id or j.trained==day then return end
j.trained=day
if not h.firstShift then h.firstShift=day;S.Archive.keep(1)end
h.trades=h.trades or{}local r=h.trades[f]or{days=0}h.trades[f]=r;r.days=r.days+1
local e=fields[f][r.pick]if e and r.days%6==0 then C.learn(e[2],2,'teacher')end
if h.town~=t.id then return end
j.team=j.team or{}if j.intro and j.intro>S.st.day then return end
local used={}for i=1,3 do local p=R.member(h,i);if p then used[p]=true end end
for i=1,3 do
if not R.member(h,i)then
local person
for _,p in ipairs(h.pp)do
if p.work==j.plot and p.town==t.id and p.age>=16 and not used[p]and not p.kin and not p.mate then person=p;break end
end
if not person and#h.pp<P.MAX()then person=P.chance(t,j.plot,100)end
if person and person.work==j.plot then
j.team[i]=S.Memory.id(person)if i==3 then local feelings=S.Memory.feel(person);feelings.rs=math.min(100,feelings.rs+15)end
end
j.intro=S.st.day+2
return
end
end
j.intro=S.st.day+28
end
local function need(h,t,i,n)local j=h.job
local f=field(j)if not f or t.id~=j.town or not fields[f][n]then return L(-11146)end
local r=h.trades and h.trades[f]if not r or r.days<12 then return L(-11147)end
if r.pick==n then return L(-11148)end
if r.next and r.next>S.st.day then return S.F(L(-11149),r.next-S.st.day)end
end
A.register('specialize','career',{'2kE','2kE'},{mins=120,tire=8,test=need,run=function(h,t,i,n)
local f=field(h.job)local r=h.trades[f]r.pick,r.next=n,S.st.day+84
return S.T(fields[f][n][1])..L(-11151)end})local roles={{'2kG','2kG'},{'2kH','2kH'},{'2kI','2kI'}}local acts={{'2kJ','2kJ'},{'2kK','2kK'},{'2kL','2kL'},{'2kM','2kM'}}
A.register('teamwork','career',{'1F5','1F5'},{mins=60,tire=8,test=function(h,t,i,n)if not n or not R.member(h,math.min(3,n))or h.job.town~=t.id then return L(-11159)end
if(h.teamNext or 0)>S.st.day then return L(-11160)end
end,run=function(h,t,i,n)local p=R.member(h,math.min(3,n))h.teamNext=S.st.day+7
local m=S.Memory
if n==4 then
m.remember(p,'betray');p.rel=math.max(0,p.rel-20)S.Secret.add('betray',t.id,p);S.Self.mark('faithless')S.Mind.change(h,-8);h.hasRec=true
return L(-11161)
end
if n==2 then
m.remember(p,'stood');p.rel=math.min(100,p.rel+10);S.Self.mark('loyal');S.Mind.change(h,4)return L(-11162)end
local r,odds,parts=C.roll({s={5,10},sk=n==1 and'teach'or'talk',p=p,dom='work',d=m.feel(p).rs//3},'team'..n)
if r>=0 then
p.rel=math.min(100,p.rel+8);local feel=m.feel(p);feel.tr=math.min(100,feel.tr+8)if n==1 then local e=R.spec(h);C.learn(e and e[2]or'lead',4,'teacher')else feel.rs=math.max(0,feel.rs-25)end
else S.Mind.change(h,4)end
return(r<0 and L(-11163)or n==1 and L(-11164)or L(-11165))..'\n'..C.say(r,odds,parts)
end})U.screens.career=function()local h=S.st.hero
local b={{'h',L(-5060)}}local f=field(h.job)if not f then return b end
local r=h.trades and h.trades[f]b[#b+1]={'r',L(-11166),tostring(r and r.days or 0)}
b[#b+1]={'t',L(-11167)}
for i,e in ipairs(fields[f])do
b[#b+1]=U.action('specialize',nil,i,S.T(e[1]),S.T(C.SK[C.SKBY[e[2]]][2]))end
return b
end
U.screens.team=function()local h=S.st.hero
local b={{'h',L(-5061)},{'s',L(-11168)}}
b[#b+1]={'b',L(-11169),U.link('schoolmates')}for i,role in ipairs(roles)do
local p=R.member(h,i)b[#b+1]={'r',S.T(role),p and P.name(p)or L(-11170)}if p then
b[#b+1]={'bar',L(-11171),p.rel,p.rel}
b[#b+1]=U.action('teamwork',nil,i,S.T(acts[i]))if i==3 then b[#b+1]=U.action('teamwork',nil,4,S.T(acts[4]))end
end
end
return b
end
end
do
local S=Sim
local U,L,T,C,Scene=S.U,S.L,S.Town,S.Check,S.Scene
local M={}S.Chains=M
M.list=S.data(14346,15,15,nil)local function person(uid)if uid then for _,p in ipairs(S.st.hero.pp)do if p.uid==uid then return p end end end
end
local function workplace(h)
local j=h.job
if j and j.town==h.town and T.isOpen(S.Hero.town(),j.plot)then return j.plot end
end
local function trigger(k,h)local t=S.Hero.town()local kids=S.st.fam and S.st.fam.kids or{}if k=='mill'then
local i=workplace(h)local id=i and T.at(t,i).id
if id=='plant'or id=='workshop'or id=='factory'then return true,nil,i end
elseif k=='family'or k=='kids'then
local count=0
for _,child in ipairs(kids)do if not child.away and S.Family.age(child)>=5 then count=count+1 end end
return k=='kids'and count>=2 or k=='family'and count>0 and h.job~=nil
elseif k=='bank'then return h.bank>0
elseif k=='estate'then return S.st.fam and S.st.fam.gen>1
elseif k=='charge'then return workplace(h)and(S.Self.is('record')or#(h.sec or{})>0 or S.Rep.get('workers')<0)elseif k=='graft'then return S.Self.is('mayor')or C.sk('law')>=10 or S.Self.trail('honest')>=2
elseif k=='lost'then return true
elseif k=='firm'then
for i,p in ipairs(t.plots)do if T.ownerOf(p)==2 and T.isOpen(t,i)and T.at(t,i).jobs>0 then return true,nil,i end end
elseif k=='fever'then return h.ill or C.sk('med')>0 or S.st.day>=336
elseif k=='vet'then return S.Self.is('veteran')elseif k=='pupil'then return workplace(h)and(h.skill>=20 or h.job.tier>=2)elseif k=='vote'then return S.Self.is('mayor')or(h.fame and h.fame[h.town]or 0)>=12 or C.sk('speech')>=10
elseif k=='name'then return S.Self.is('notorious')or S.Rep.get('police')<0 or S.Self.trail('crook')>=2
elseif k=='enemy'then
for _,p in ipairs(h.pp)do if p.town==h.town and p.rs and p.rs.rs>=25 then return true,p end end
end
end
local function valid(a)local t=S.st.towns[a.town]
if a.uid and not person(a.uid)then return false end
if a.plot then
if not T.isOpen(t,a.plot)or T.at(t,a.plot).id~=a.kind then return false end
if a.firm then return T.ownerOf(t.plots[a.plot])==2 end
return workplace(S.st.hero)==a.plot and a.town==S.st.hero.town
end
return true
end
local function finish(h,a,n)h.chapters=h.chapters or{}h.chapters[a.id]={day=S.st.day,result=n,town=a.town}h.arc=nil
h.nextArc=S.st.day+336+S.hash(S.st.seed,S.st.day,a.id)%337
end
function M.tick()local h,d=S.st.hero,S.st.day
if not h or h.dead or h.jail or h.army or S.st.way or Scene.waiting()>0 then return end
local a=h.arc
if not a then
if d<(h.nextArc or(h.day0 or 0)+84)then return end
local start=S.hash(S.st.seed,d,311)%M.list.n
for step=1,M.list.n do
local i=(start+step-1)%M.list.n+1
if not(h.chapters and h.chapters[i])then
local e=M.list:get(i)local yes,p,plot=trigger(e[1],h)
if yes then
a={id=i,stage=1,score=0,due=d,town=h.town,uid=p and S.Memory.id(p),plot=plot,kind=plot and T.at(S.Hero.town(),plot).id,firm=e[1]=='firm'}h.arc=a
break
end
end
end
if not a then h.nextArc=d+84;return end
end
if d<a.due then return end
if d>a.due+84 or not valid(a)then finish(h,a,4);return end
if a.town==h.town then Scene.push('chapter',{id=a.id,stage=a.stage,score=a.score,uid=a.uid,route=a.route})end
end
S.on('week',M.tick)local function check(a,route)local e=M.list:get(a.id)local social=route==2
return{s={social and 5 or e[4],social and 11 or 7},sk=social and'talk'or e[2],g=e[3],p=person(a.uid),
dom=social and'social'or'work',d=5+a.stage*3-a.score*4+(a.route==route and-3 or 0)}end
local function effects(a,e,n)local h,t=S.st.hero,S.st.towns[a.town]local k,delta=e[1],({1,0,-1})[n]S.Rep.add(e[3],delta*8,true);S.Self.fame(t.id,delta*5)S.Mind.change(h,-delta*10)
if a.plot then
local p=t.plots[a.plot]t.plots[a.plot]=T.setCond(p,S.clamp(T.condOf(p)+delta*2,1,10));T.touch(t)end
if k=='kids'or k=='family'then
for _,child in ipairs(S.st.fam.kids)do
if not child.away then
child.bond=S.clamp(child.bond+delta*10,0,100)if n==1 and k=='kids'then child.lv=math.min(60,(child.lv or 5)+3)end
end
end
elseif k=='enemy'then
local p=person(a.uid)if p then
S.Memory.remember(p,n==1 and'kept'or n==2 and'refuse'or'wronged')p.rel=S.clamp(p.rel+delta*20,0,100)if n==1 then S.Memory.feel(p).rs=0 end
end
elseif k=='pupil'and n==1 then
local p=S.Memory.meet(t,18)if p then S.Memory.remember(p,'taught');p.rel=60 end
C.cnt('taught')elseif k=='fever'and n==3 then S.Hero.fx({health=-math.min(6,math.max(0,h.health-1))})elseif k=='charge'then S.Rep.add('workers',delta*6,true)elseif k=='graft'and n==1 then S.pay({t.id,'biz'},{t.id,'gov'},math.min(500,math.max(0,t.biz)),'town')
elseif n==1 and(k=='bank'or k=='estate'or k=='firm')then
local src=k=='estate'and'folk'or'biz'local sum=math.max(0,math.min(t[src],S.px(350)))S.pay({t.id,src},'hero',sum,'bonus')return' +'..S.money(sum)end
return''end
function M.answer(page,route)local h=S.st.hero
local a=h.arc
if not a or page.id~=a.id or page.stage~=a.stage then return L(-11322)end
if route==3 or not valid(a)then finish(h,a,4);return L(-11323)end
local e=M.list:get(a.id)
local c=check(page,route)local r,odds,parts=C.roll(c,'chapter'..a.id..'_'..a.stage..'_'..route)C.learn(c.sk,2)a.score=a.score+(r>=0 and 1 or-1)a.route=route
if r<=0 then S.Mind.change(h,r==0 and 3 or 6)end
local msg=C.say(r,odds,parts)if a.stage<3 then
a.stage,a.due=a.stage+1,S.st.day+(route==1 and 14 or 21)
return msg..'\n'..S.F(L(-11324),a.due-S.st.day)end
local n=a.score>=3 and 1 or a.score>=1 and 2 or 3
local note=S.T(e[11+n])..effects(a,e,n)finish(h,a,n)S.Press.note('life',{'{1}. {2}','{1}. {2}'},0,e[5],e[11+n])
return note..'\n'..msg
end
local function option(route)return{function(a)local e=M.list:get(a.id)local label=route==1 and S.T(e[5+a.stage*2])or L(-11325)return label..' · '..C.word((C.odds(check(a,route))))end,function(a)return M.answer(a,route)end}
end
Scene.def('chapter',{t=function(a)return S.T(M.list:get(a.id)[5])..' · '..a.stage..'/3'end,who=function(a)return person(a.uid)end,x=function(a)local text=S.T(M.list:get(a.id)[4+a.stage*2])if a.stage>1 then text=text..' '..(a.score>0 and L(-11326)or a.score<0 and L(-11327)or L(-11328))end
return text
end,o={option(1),option(2),{{'2n1','2n1'},function(a)return M.answer(a,3)end}}})U.screens.chapters=function()local h=S.st.hero
local b={{'h',L(-11072)}}local a=h.arc
if a then
b[#b+1]={'r',S.T(M.list:get(a.id)[5]),a.stage..'/3'}
b[#b+1]={'t',S.F(L(-11330),T.name(S.st.towns[a.town]),math.max(0,a.due-S.st.day))}else b[#b+1]={'s',L(-11331)}end
for i=1,M.list.n do
local past=h.chapters and h.chapters[i]if past then
local e=M.list:get(i)b[#b+1]={'r',S.T(e[5]),tostring(S.st.y0+past.day//336)}b[#b+1]={'s',past.result==4 and L(-11332)or S.T(e[11+past.result])}end
end
return b
end
U.dealsMore[#U.dealsMore+1]={{'2j0','2j0'},'chapters'}end
do
local S=Sim
local U,L,H,T,A=S.U,S.L,S.Hero,S.Town,S.A
local D={}S.Dashboard=D
local function link(label,screen,arg)return{label,function()U.go(screen,arg)end}end
function D.rows(b,h,t)
local st,home,story=S.st,h.home,S.st.story
local here=home and home.town==t.id
local cond=here and home.own and T.condOf(t.plots[home.plot])local p=S.Plan.get()if story and not story.off and not story.ended and S.Story.def()then
local aim,title=S.Story.aimText(),S.T(S.Story.def().t)
if story.id=='rebuild'and story.ch==1 and not story.pend then
local n=home and home.own and home.town==story.home and T.condOf(st.towns[story.home].plots[home.plot])or 0
title=L(-11333)aim=S.F(L(-11334),story.localSh or 0,n)
end
if story.id=='rebuild'and story.ch==1 and not story.pend then
b[#b+1]={'b',title,U.link('fate'),aim}else
b[#b+1]={'b',aim and aim~=''and aim or title,function()U.go(story.pend and'story'or'fate')end}end
elseif p.target>0 then
b[#b+1]={'b',L(-11335),U.link('budget'),S.money(h.cash+h.bank)..' / '..S.money(p.target)}
else
b[#b+1]={'b',L(-11336),U.link('legacy'),L(-11337)}end
local work={h.job and L(-922)or L(-5110),function()S.Work.resetTab();U.go('work')end}local roof=link(here and L(-11338)or L(-11339),'home')
local first,second=work,roof
if h.ill or h.inj or h.health<40 then first=link(L(-4375),'clinic')elseif S.Law.case(S.W.natOf(t))then first=link(L(-11340),'law')elseif h.cash<20 and(not h.job or A.can(A.by.shift))then first=link(L(-11341),'gigs')
elseif not here then first,second=roof,work
elseif h.job and not A.can(A.by.shift)then first={L(-11342),U.action('shift')[3]}elseif h.stock<3 then first=link(L(-11343),'cat','food')elseif h.clean<20 then first=link(L(-11344),'cat','rest')end
if cond and cond>0 and cond<10 then second=link(L(-11345),'repair',{t=t.id,i=home.plot})end
b[#b+1]={'g',first,second}b[#b+1]={'bar',L(-457),h.health}b[#b+1]={'bar',L(-11346),h.energy}b[#b+1]={'bar',L(-11347),h.food}
b[#b+1]={'bar',L(-11348),h.mood}b[#b+1]={'bar',L(-6478),h.clean}b[#b+1]={'t',S.F(L(-11349),h.stock//2,h.stock,S.money(h.bank))}b[#b+1]={'g',link(L(-5067),'week_plan'),link(L(-6552),'budget')}
local sleep=here and not A.can(A.by.sleep_home)and{L(-11350),U.action('sleep_home')[3]}or link(L(-11351),'home')local meal=link(L(-11343),'cat','food')if first[1]==meal[1]then meal=link(L(-457),'body')end
b[#b+1]={'g',meal,sleep}local housing=first==roof or second==roof
local working=first==work or second==work
b[#b+1]={'g',housing and link(L(-3649),'legacy')or link(L(-11338),'home'),working and link(L(-844),'compare')or link(L(-922),'work')}
end
local sorts={{'2nO','2nO'},{'2nP','2nP'},{'00q','00q'},{'2nQ','2nQ'},{'2nR','2nR'},{'2nS','2nS'}}local function metrics(t)local h=S.st.hero
local sc=S.Civic.scales(t)local r={id=t.id,jobs=0,pay=0,same=0,kin=0,care=sc.care,safe=sc.safe,hospital=T.has(t,'heal2')}
local j=h.job
local skill=j and S.Body.jobCraft(T.at(S.st.towns[j.town],j.plot))for _,v in ipairs(H.vacancies(t))do
if not H.unfit(v.tier,t,v.plot)then
r.jobs=r.jobs+1
if skill and skill==S.Body.jobCraft(T.at(t,v.plot))then r.same=r.same+1 end
r.pay=math.max(r.pay,S.Work.weekPay(h,{town=t.id,plot=v.plot,tier=v.tier}))
end
end
r.pay=S.Funds.net(t,r.pay)for i=1,#t.plots do
if T.roomAt(t,i)then
local rent=T.rent(t,T.at(t,i),i)if not r.rent or rent<r.rent then r.rent=rent end
end
end
for _,p in ipairs(h.pp)do if(p.kin or p.mate)and p.town==t.id then r.kin=r.kin+1 end end
r.score={r.pay,-(r.rent or 100000000),(r.hospital and 20 or 0)+r.care,r.kin,skill and r.same or r.jobs,r.safe}
return r
end
function D.compare(sort)if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
local rows={}for _,t in ipairs(S.st.towns)do rows[#rows+1]=metrics(t)end
table.sort(rows,function(a,b)if a.score[sort]==b.score[sort]then return a.id<b.id end
return a.score[sort]>b.score[sort]end)return rows
end
U.screens.compare=function(sort)sort=sorts[sort]and sort or 1
local b={{'h',L(-844)}}for i=1,6,2 do
local pair={'g'}for j=i,i+1 do
pair[#pair+1]={j==5 and not S.st.hero.job and L(-11357)or S.T(sorts[j]),function()U.stack[#U.stack][2]=j;U.page=1 end,sort==j}
end
b[#b+1]=pair
end
b[#b+1]={'s',L(-11358)}for _,r in ipairs(D.compare(sort))do
local title=T.name(S.st.towns[r.id])if sort==4 then title=title..' · '..r.kin elseif sort==5 then title=title..' · '..r.score[5]elseif sort==6 then title=title..' · '..r.safe..'/10'end
local info=r.jobs..' · '..(r.jobs>0 and S.money(r.pay)or'—')..' · '..(r.rent and S.money(r.rent)or'—')..' · '..r.care..'/10'..(r.hospital and' +'or'')b[#b+1]={'b',title,function()U.go('city_card',r.id)end,info}end
return b
end
U.screens.city_card=function(id)
local t=S.st.towns[id]or H.town()local r,h=metrics(t),S.st.hero
local mins=S.W.reach(h.town)[t.id]local b={{'h',T.name(t)},{'r',L(-11359),tostring(r.jobs)},{'r',L(-11360),h.job and tostring(r.same)or'—'},
{'r',L(-11361),S.money(r.pay)},{'r',L(-11362),r.rent and S.money(r.rent)or'—'},{'r',L(-11363),r.care..'/10'..(r.hospital and L(-11364)or'')},{'r',L(-11356),r.safe..'/10'},{'r',L(-11354),tostring(r.kin)},
{'b',L(-962),function()U.go('local_history',t.id)end},{'b',L(-11365),function()local m=S.Map;m.sel,m.center,m.big=t.cells[1],t.cells[1],false;U.home('map')end}}if t.id==h.town then b[#b+1]={'b',L(-922),function()S.Work.resetTab();U.go('work')end}
elseif mins then b[#b+1]={'b',L(-11366),function()U.go('trip',t.id)end,S.span(mins)}end
return b
end
U.dealsMore[#U.dealsMore+1]={{'0DC','0DC'},'compare'}end
do
local S=Sim
local U,L,A,H,T,money=S.U,S.L,S.A,S.Hero,S.Town,S.money
local F={}S.Funds=F
local names={{'2nd','2nd'},{'2ne','2ne'},{'2nf','2nf'},{'077','077'},{'2ng','2ng'},{'2nh','2nh'},{'2ni','2ni'},{'2nj','2nj'},{'2nk','2nk'},{'2nl','2nl'},{'2nm','2nm'},{'1DV','1DV'},{'2nn','2nn'},{'2no','2no'},{'2np','2np'},{'2nq','2nq'}
}local group={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function F.record(st,src,dst,sum,why)local debit,credit=src=='hero'or src=='bank',dst=='hero'or dst=='bank'local h=st.hero
if not h or debit==credit or not h.accounts then return end
if S.Bio and why~='estate'then S.Bio.record(h,debit,sum)end
local i=st.day%28+1
local row=h.accounts[i]
if not row or row[1]~=st.day then row={st.day};h.accounts[i]=row end
local k=debit and(group[why]or 11)or why=='gig'and 12 or(why=='wages'or why=='bonus'or why=='salary')and 1
or(why=='profit'or why=='biz'or why=='dividend')and 2 or 3
row[k+1]=(row[k+1]or 0)+(debit and-sum or sum)
end
local function init(st)local h=st.hero
if not h.accounts then h.accounts,h.booksFrom={},st.day end
st.level=st.level or 2
end
S.on('begin',function()init(S.st)end)S.on('load',init)function F.total()local st,rows,net=S.st,{},0
for _,r in pairs(st.hero.accounts or{})do
if r[1]>st.day-28 and r[1]<=st.day then
for i=1,#names do
local v=r[i+1]or 0
rows[i],net=(rows[i]or 0)+v,net+v
end
end
end
return net,rows
end
function F.signed(n)return(n>0 and'+'or'')..money(n)end
function F.net(t,gross)local localTax,stateTax=H.tax(t,gross)return gross-localTax-stateTax
end
function F.forecast()local h,st,town=S.st.hero,S.st,H.town()local j,home=h.job,h.home
local rent,keep,meal,gross,shifts=0,0,0,0,0
if home then
local t=st.towns[home.town]local k=T.at(t,home.plot)if k then
if home.rent then rent=T.rent(t,k,home.plot)end
if home.flat then rent=rent+A.flatFee(t,home.plot,home.flat)end
if t==town then keep=S.winter()and 70 or 40 end
if home.own and S.winter()then keep=keep+S.px(100+math.min(k.cap,30)*8)end
end
end
local store=S.Plan.market(town)local stock,hunger=h.stock,h.food
local payIn=(5-st.day%7)%7
local pending=j and{town=j.town,plot=j.plot,tier=j.tier,plus=j.plus,wn=j.wn or 0}
if j then gross=j.due end
for d=0,6 do
if j and j.town==town.id and not h.ill and(st.day+d)%7<6 and(d>0 or not A.can(A.by.shift))then
if d<=payIn then
gross=gross+S.Work.shiftPay(h,pending)pending.wn=pending.wn+1
end
shifts=shifts+1
hunger=math.max(0,hunger-10)end
if stock<3 and store then meal=meal+A.costOf(A.by.buy_food,town,store);stock=stock+14 end
for _=1,2 do if hunger<=75 and stock>0 then hunger=math.min(100,hunger+35);stock=stock-1 end end
hunger=math.max(0,hunger-40)end
local pay=j and F.net(st.towns[j.town],gross)or 0
if not j and h.mayor and st.civ and st.civ.of then
local c=st.towns[st.civ.of.c]gross=math.min(S.Civic.salary(c),math.max(0,c.gov))
pay=gross
end
local living=S.Living.quote()return{living=living,pay=pay,shifts=shifts,rent=rent+keep,food=meal,net=pay-rent-keep-meal-living,short=not store and stock<3,tax=gross-pay}end
U.screens.budget=function()local st,h=S.st,S.st.hero
local n=math.min(28,st.day-(h.booksFrom or st.day)+1)
local net,rows=F.total()local b={{'h',L(-11381)},{'r',L(-11382),money(h.cash)},{'r',L(-11383),money(h.bank)},{'r',L(-11384),money((h.debt or 0)+S.Money.owed())},{'t',S.F(L(-11385),n,F.signed(net))}}
b[#b+1]={'b',L(-5104),U.link('living'),money(S.Living.quote())}for i,name in ipairs(names)do
if rows[i]and rows[i]~=0 then b[#b+1]={'r',S.T(name),F.signed(rows[i])}end
end
b[#b+1]={'s',L(-11386)}local p=S.Plan.get()if p.target>0 then
local left=math.max(0,p.target-h.cash-h.bank)b[#b+1]={'r',L(-11387),money(left)}if left>0 and net>0 and n>=7 then
local days=math.ceil(left/net*n)b[#b+1]={'s',S.F(L(-11388),days)}end
end
b[#b+1]={'g',{L(-11389),S.Plan.target},{L(-5067),U.link('week_plan')}}
b[#b+1]={'g',{L(-39),U.link('bank')},{L(-11390),U.link('estates')}}return b
end
U.dealsMore[#U.dealsMore+1]={{'2nr','2nr'},'budget'}end
do
local S=Sim
local U,L,F=S.U,S.L,S.Family
local M={}S.Household=M
local styles={{{'2n-','2n-'},2,-3,2,{'2o0','2o0'}},{{'2o1','2o1'},5,6,0,{'2o2','2o2'}},{{'2o3','2o3'},3,2,1,{'2o4','2o4'}},
{{'2o5','2o5'},4,-5,3,{'2o6','2o6'}},{{'2o7','2o7'},1,-6,0,{'2o8','2o8'}}}function M.style(k)return k.style and S.T(styles[k.style][1])or L(-11401)
end
function M.grow(k)local e=styles[k.style]if not e or k.away or F.age(k)>=18 or(k.review or 0)>S.st.day then return end
k.review=S.st.day+336
k.bond=S.clamp(k.bond+e[3],0,100)k.lv=math.min(60,(k.lv or 5)+e[4])if F.age(k)>=4 then F.lift(k,e[2])end
S.Mind.change(S.st.hero,k.style==2 and 6 or k.style==5 and-6 or 0)
end
S.on('week',function()local st=S.st
if st.fam and not st.hero.dead then for _,k in ipairs(st.fam.kids)do M.grow(k)end end
end)U.screens.parenting=function(i)local k=S.st.fam and S.st.fam.kids[i]local b={{'h',L(-3667)}}if not k or k.away or F.age(k)>=18 then return b end
b[#b+1]={'r',F.kidName(k),M.style(k)}b[#b+1]={'s',L(-11402)}if k.review then b[#b+1]={'r',L(-11403),tostring(math.max(0,(k.review-S.st.day+6)//7))}end
for n,e in ipairs(styles)do
b[#b+1]={'b',S.T(e[1]),function()if k.style~=n then k.style,k.review=n,S.st.day+336 end
S.save();U.back()end,S.T(e[5])}end
b[#b+1]={'b',L(-11404),function()k.style,k.review=nil,nil;S.save();U.back()end}
return b
end
local function weight(w,i,q)if not w then return 0 end
if i=='sp'and(not q or not q.uid or q.uid~=w.partner)then return 0 end
return w[i]or 0
end
function M.share(i)local w,q=S.st.hero.testament,F.mate()local total=0
if w then for _,id in ipairs(F.heirs())do total=total+weight(w,id,q)end end
if total==0 then return 1,1 end
return weight(w,i,q),total
end
function M.split(h,town,n,d)if n==d then return end
local function other(v)return v-(v//d*n+(v%d)*n//d)end
S.pay('hero',{town,'folk'},other(h.cash),'estate')S.pay('bank',{town,'folk'},other(h.bank),'estate')
end
U.screens.testament=function()local h,q=S.st.hero,F.mate()local list=F.heirs()local b={{'h',L(-3650)},{'t',L(-11405)}}if list[1]=='far'then b[#b+1]={'s',L(-11406)};return b end
b[#b+1]={'s',L(-11407)}for _,id in ipairs(list)do
local label=id=='sp'and S.People.name(q)or F.kidName(S.st.fam.kids[id])..' · '..F.age(S.st.fam.kids[id])local w=weight(h.testament,id,q)
local n,d=M.share(id)b[#b+1]={'b',label,function()if h.dead then return end
h.testament=h.testament or{}if id=='sp'then h.testament.partner=S.Memory.id(q)end
h.testament[id]=(w+1)%5
end,L(-11408)..' '..w..(w==0 and n==1 and d==1 and''or' · '..n..'/'..d)}
end
b[#b+1]={'b',L(-11409),function()if h.dead then return end
local w={}for _,id in ipairs(list)do w[id]=1;if id=='sp'then w.partner=S.Memory.id(q)end end
h.testament=w
end}b[#b+1]={'b',L(-11410),function()if not h.dead then h.testament=nil end end}
b[#b+1]={'b',L(-1024),function()S.save();U.back()end}return b
end
U.dealsMore[#U.dealsMore+1]={{'0v2','0v2'},'testament'}end
do
local S=Sim
local U,L,H,T=S.U,S.L,S.Hero,S.Town
local M={}S.Legacy=M
local function append(st,key,item,limit)
local list=st[key]or{}st[key]=list
if#list>=limit then table.remove(list,1)end
list[#list+1]=item
end
local marks={honest={'2oJ','2oJ'},crook={'2oK','2oK'},kind={'2oL','2oL'},cruel={'2oM','2oM'},brave={'2oN','2oN'},coward={'2oO','2oO'},generous={'2oP','2oP'},greedy={'2oQ','2oQ'},
diligent={'2oR','2oR'},lazy={'2oS','2oS'},careful={'2oT','2oT'},reckless={'2oU','2oU'},loyal={'2oV','2oV'},faithless={'2oW','2oW'},modest={'2oX','2oX'},vain={'2oY','2oY'}}
function M.deed(h,k,n)append(h,'acts',{day=S.st.day,town=h.town,k=k,n=n},12)end
U.screens.deeds=function()local h=S.st.hero
local b={{'h',L(-11071)},{'s',L(-11427)}}for _,k in ipairs({'honest','crook','kind','cruel','brave','coward','generous','greedy','diligent','lazy','careful','reckless','loyal','faithless','modest','vain'})do
local n=S.Self.trail(k)if n>0 then b[#b+1]={'r',S.T(marks[k]),'+'..n}end
end
local acts=h.acts or{}for i=#acts,1,-1 do
local a=acts[i]b[#b+1]={'s',(S.st.y0+a.day//336)..' · '..T.name(S.st.towns[a.town])..' · '..S.T(marks[a.k])..' '..((a.n>0 and'+'or'')..a.n)}
end
return b
end
local function cause(k)return S.T(H.CAUSE[k]or H.CAUSE.ill)end
function M.loss(h,k,n)h.damage=h.damage or{}h.damage[k]=(h.damage[k]or 0)+n
end
local function count(h,k)h.exposure=h.exposure or{}h.exposure[k]=(h.exposure[k]or 0)+1
end
S.on('night',function(where)
local h=S.st.hero
if where=='street'then count(h,'street')end
if h.food==0 then count(h,'hungry')end
if h.ill then count(h,'ill')end
if h.mood<15 then count(h,'low')end
end)local levels={{'0GN','0GN'},{'0GO','0GO'},{'0GP','0GP'}}U.bare.mortality=true
U.screens.mortality=function()local h=S.st.hero
local d,e=h.dead,h.exposure or{}local b={{'h',H.name(h)},{'r',L(-1050),S.T(levels[S.st.level or 2])},{'r',L(-11428),tostring(d and d.age or H.age())},{'r',L(-11429),tostring(h.shifts)}}
if d then
b[#b+1]={'t',L(-11430)..' '..cause(d.cause)}if d.note then b[#b+1]={'s',S.T(d.note)}end
for k,a in pairs(h.ail or{})do
b[#b+1]={'r',S.cap(cause(k)),L(-11431)..' '..a.s}end
end
b[#b+1]={'s',L(-11432)}for i,k in ipairs({'ill','street','hungry','low'})do
b[#b+1]={'r',S.T(({{'2of','2of'},{'2og','2og'},{'2oh','2oh'},{'2oi','2oi'}})[i]),tostring(e[k]or 0)}
end
local list={}for k,n in pairs(h.damage or{})do list[#list+1]={k,n}end
table.sort(list,function(a,b)return a[2]>b[2]end)for _,r in ipairs(list)do b[#b+1]={'r',S.cap(cause(r[1])),'-'..r[2]}end
b[#b+1]={'b',L(-771),U.back}return b
end
local function snapshot(d)return{d.clean,d.care,d.safe}end
local function record(t)return{day=S.st.day,who=H.name(),town=t.id}end
function M.project(t,id,before,cost)local r=record(t)r.id,r.cost,r.base,r.after,r.pop=id,cost,snapshot(before),snapshot(S.Civic.scales(t)),T.pop(t)append(t,'chron',r,8)append(S.st,'sites',{town=t.id,who=r.who,day=r.day,id=id},32)
end
function M.site(t,i,k)local h=S.st.hero;h.built=(h.built or 0)+1
local r=record(t)r.kind,r.plot=k.id,i
append(S.st,'sites',r,32)end
function M.dispatch(r)append(S.st,'reports',r,12)end
function M.article(r)local town=T.name(S.st.towns[r.town])if r.id then
return town..' · '..S.Civic.projectName(r.id),S.F(L(-11437),
r.who,r.elapsed,r.pop,r.people,table.concat(r.after,' / '),table.concat(r.follow,' / ')),r.town
end
return town..L(-11438),S.F(L(-11439),S.money(r.cash),r.w-r.e,r.w,r.who),r.town
end
function M.anniversary()local st=S.st
for _,t in ipairs(st.towns)do
if t.chron then
for _,r in ipairs(t.chron)do
if not r.follow and st.day-r.day>=336 then
r.follow,r.people,r.elapsed=snapshot(S.Civic.scales(t)),T.pop(t),st.day-r.day
M.dispatch({day=st.day,town=t.id,id=r.id,who=r.who,elapsed=r.elapsed,pop=r.pop,people=r.people,after=r.after,follow=r.follow})
S.Press.note('life',{'2om','2om'},
0,T.pair(t),S.Civic.projectName(r.id),r.who,r.elapsed,r.pop,r.people,table.concat(r.follow,' / '))end
end
end
end
end
S.on('week',M.anniversary)local function year(r)return S.st.y0+r.day//336 end
U.screens.local_history=function(id)local t=S.st.towns[id]or H.town()
local b={{'h',T.name(t)},{'s',L(-11441)},{'r',L(-11442),table.concat(snapshot(S.Civic.scales(t)),' / ')},{'r',L(-11443),tostring(T.pop(t))}}
local list=t.chron or{}for i=#list,1,-1 do
local r=list[i]b[#b+1]={'t',year(r)..' · '..S.Civic.projectName(r.id)..' · '..r.who}if r.cost then b[#b+1]={'r',L(-11444),S.money(r.cost)}end
b[#b+1]={'r',L(-11445),table.concat(r.base,' / ')}
b[#b+1]={'r',L(-11446),table.concat(r.after,' / ')}if r.follow then
b[#b+1]={'r',r.elapsed..L(-11447),table.concat(r.follow,' / ')}b[#b+1]={'r',L(-11443),r.pop..' → '..r.people}end
end
for _,r in ipairs(S.st.sites or{})do
if r.town==t.id and r.kind then b[#b+1]={'t',year(r)..' · '..r.who..' · '..S.T(S.K.list[S.K.by[r.kind]].name)..' №'..r.plot}end
end
if#b==4 then b[#b+1]={'s',L(-11448)}end
b[#b+1]={'b',L(-844),U.link('compare')}
return b
end
function M.bequeath(old,h,years)local d=old.dead
append(S.st,'heritage',{who=H.name(old),person=not old.name and old.n and{n=old.n,s=old.s,f=old.sex==2}or nil,day=d.day,age=d.age,town=d.town,cause=d.cause,cash=old.cash+old.bank,shifts=old.shifts,rank=S.Self.class(old),debt=old.debt},16)
h.debt=old.debt
local n=0
for _,p in ipairs(old.pp)do
if p.memory and not p.kin and not p.mate and p.age+years<80 and n<3 and#h.pp<S.People.MAX()then
local known=false
for _,q in ipairs(h.pp)do if q==p then known=true end end
if not known then
p.age,p.rel,p.last=p.age+years,p.memory.kind=='refuse'and 8 or 40,S.st.day
p.memory.family=true
h.pp[#h.pp+1]=p
n=n+1
end
end
end
end
local ranks={{'2ov','2ov'},{'2ow','2ow'},{'2ox','2ox'},{'2oy','2oy'},{'2oz','2oz'}}U.screens.legacy=function()local st,h,t=S.st,S.st.hero,H.town()
local b={{'h',L(-9005)},{'r',H.name(),S.T(ranks[S.Self.class(h)])},{'g',{L(-11454),U.link('clan')},{L(-11390),U.link('estates')}},{'g',{L(-828),function()U.go('project',{t=t.id,home=true,who='hero'})end},
{L(-11455),S.Plan.target}}}b[#b+1]={'b',L(-981),U.link('deeds')}if(h.debt or 0)>0 then b[#b+1]={'b',L(-11456),U.link('fate'),S.money(h.debt)}end
local hist=st.heritage or{}for i=#hist,1,-1 do
local r=hist[i]b[#b+1]={'t',(r.person and S.People.name(r.person)or r.who)..' · '..year(r)..' · '..S.years(r.age)..' · '..cause(r.cause)}b[#b+1]={'r',S.T(ranks[r.rank]),S.money(r.cash)..' · '..r.shifts..L(-1306)}end
b[#b+1]={'b',L(-962),function()U.go('local_history',t.id)end,T.name(t)}
local sites=st.sites or{}for i=#sites,1,-1 do
local r=sites[i]local item=r.id and S.Civic.projectName(r.id)or S.T(S.K.list[S.K.by[r.kind]].name)..' №'..r.plot
b[#b+1]={'b',year(r)..' · '..item,function()U.go('local_history',r.town)end,T.name(st.towns[r.town])}
end
return b
end
U.dealsMore[#U.dealsMore+1]={{'2Cj','2Cj'},'legacy'}end
do
local S=Sim
local L,U,H=S.L,S.U,S.Hero
local V={}S.Living=V
local items={{{'2p1','2p1'},35,{'2p2','2p2'}},{{'2p3','2p3'},20,{'2p4','2p4'}},
{{'2p5','2p5'},30,{'2p6','2p6'}},{{'2p7','2p7'},42,{'2p8','2p8'}},{{'2p9','2p9'},24,{'2pA','2pA'}},{{'2pB','2pB'},48,{'2pC','2pC'}},
{{'2pD','2pD'},25,{'2pE','2pE'}},{{'2pF','2pF'},65,{'2pG','2pG'}}}local function eligible(h,i)if i==6 then
for _,k in ipairs(S.st.fam and S.st.fam.kids or{})do
if not k.away and S.st.day-k.b>=6*336 and S.st.day-k.b<18*336 then return true end
end
return false
end
return i~=3 and i~=8 or h.home and h.home.town==h.town
end
local function price(i,n)return S.px(items[i][2]*(n==2 and 3 or n))end
function V.quote()local h,sum=S.st.hero,0
if h.living and not(h.jail or h.army or S.st.way)then
for i in ipairs(items)do if eligible(h,i)then sum=sum+price(i,h.living[i]or 0)end end
end
return sum
end
function V.fare(n)local h=S.st.hero
if S.Press.active('motors',h.town)then n=n*9//10 end
return n-((h.passEnd or 0)>S.st.day and n*(h.discount or 0)//10 or 0)
end
function V.week()local h,d=S.st.hero,S.st.day
if not h or h.dead or h.jail or h.army or S.st.way or not h.living or h.billed==d then return end
h.billed,h.skipped,h.spent,h.unpaidLiving=d,0,0,nil
for i in ipairs(items)do
local n=h.living[i]or 0
if n>0 and eligible(h,i)then
local sum=price(i,n)if h.cash-sum<(h.plan and h.plan.floor or 0)then
h.skipped=h.skipped+1;h.unpaidLiving=true
else
S.pay('hero',{h.town,'biz'},sum,'living')h.spent=h.spent+sum
if i==1 then h.stock=h.stock+2*n;H.fx({mood=2*n})elseif i==2 then h.dress=math.min(100,(h.dress or 0)+12*n)
elseif i==3 then H.fx({clean=15*n});S.Mind.change(h,-4*n)elseif i==4 then H.fx({health=2*n})elseif i==5 then H.fx({mood=5*n});S.Mind.change(h,-9*n)elseif i==6 then
for _,k in ipairs(S.st.fam.kids)do
if not k.away and d-k.b>=6*336 and d-k.b<18*336 then
k.lessons=(k.lessons or 0)+n
if k.lessons>=4 then k.lessons=k.lessons-4;k.lv=math.min(60,(k.lv or 5)+1)end
end
end
elseif i==7 then h.discount,h.passEnd=n,d+7
else H.fx({energy=10*n});S.Mind.change(h,-4*n,-5*n)end
end
end
end
end
S.on('week',V.week)U.screens.living=function()local h=S.st.hero
local b={{'h',L(-5104)},{'r',L(-11473),S.money(V.quote())},{'s',L(-11474)}}
if h.billed then b[#b+1]={'s',S.F(L(-11475),S.money(h.spent),h.skipped)}end
for i,e in ipairs(items)do
local n=h.living and h.living[i]or 0
local label=n==0 and L(-11476)or(n==1 and'+'or'++')..' '..S.money(price(i,n))
b[#b+1]={'b',S.T(e[1])..' · '..label,function()h.living=h.living or{};h.living[i]=(n+1)%3
end,S.T(e[3]),n==0 and not eligible(h,i)and(i==6 and L(-11477)or L(-11478))or nil}
end
b[#b+1]={'b',L(-11479),function()h.living=nil;h.unpaidLiving=nil;S.save()end}b[#b+1]={'b',L(-1024),function()S.save();U.back()end}return b
end
U.dealsMore[#U.dealsMore+1]={{'1Fm','1Fm'},'living'}
end
do
local S=Sim
local U,L,P,A,T=S.U,S.L,S.People,S.A,S.Town
local clamp,min,max=S.clamp,math.min,math.max
local M={}S.Memory=M
local KIND={assisted={{'2pO','2pO'},38,{gr=4,tr=3}},studyGroup={{'2pP','2pP'},40,{tr=6,rp=6}},
guide={{'2pQ','2pQ'},65,{tr=8,rp=5}},partners={{'2pR','2pR'},80,{tr=15,rp=10}},help={{'2pS','2pS'},60,{gr=20,tr=5}},loan={{'2pT','2pT'},50,{gr=10}},paid={{'2pU','2pU'},40,{tr=15}},refuse={{'2pV','2pV'},50,{rs=15,tr=-5}},
doctor={{'14N','14N'},70,{gr=15,rp=5}},saved={{'2pW','2pW'},95,{gr=40,rp=20,tr=10}},betray={{'2oW','2oW'},90,{rs=40,tr=-30}},threat={{'2pX','2pX'},70,{fe=30,rs=15}},study={{'2pY','2pY'},90,{gr=35,rp=10,tr=10}},taught={{'2pZ','2pZ'},80,{gr=20,rp=20}},
witness={{'2pa','2pa'},90,{rp=-20,fe=10}},wronged={{'2pb','2pb'},70,{rs=25}},stood={{'2pc','2pc'},75,{gr=20,rp=15,tr=10}},rescue={{'2pd','2pd'},70,{gr=20,rp=10}},
kept={{'2pe','2pe'},60,{tr=15,gr=5}},broke={{'2pf','2pf'},70,{tr=-25,rs=20}},}M.KIND=KIND
local labels={}for k,v in pairs(KIND)do labels[k]=v[1]end
function M.feel(p)if not p.rs then p.rs={tr=(p.rel or 10)//2,rp=20,fe=0,gr=0,rs=0}end
return p.rs
end
function M.remember(p,kind,w)local e=KIND[kind]p.memory={kind=kind,day=S.st.day}p.mem=p.mem or{}local m={k=kind,d=S.st.day,w=w or(e and e[2])or 50}if#p.mem>=5 then
local low=1
for i,x in ipairs(p.mem)do if x.w<p.mem[low].w then low=i end end
table.remove(p.mem,low)
end
p.mem[#p.mem+1]=m
local f=M.feel(p)for k,n in pairs(e and e[3]or{})do f[k]=clamp((f[k]or 0)+n,0,100)end
return m
end
local function known(h,p)for _,q in ipairs(h.pp)do if p==q then return true end end
end
A.register('help_friend','people',{'2pg','2pg'},{
mins=30,test=function(h,t,i,p)if not known(h,p)or p.town~=t.id then return L(-11499)end
if(p.helpDay or-336)+336>S.st.day then return L(-11500)end
if h.cash<200 then return L(-11501)end
end,run=function(h,t,i,p)S.pay('hero',{t.id,'folk'},200,'gift')p.rel,p.last,p.helpDay=math.min(100,p.rel+12),S.st.day,S.st.day
M.remember(p,'help')S.Self.deed('generous');S.Self.mark('loyal')return P.name(p)..L(-11502)
end})A.register('pay_school','people',{'2pl','2pl'},{mins=30,test=function(h,t,i,p)if not known(h,p)or p.town~=t.id then return L(-11499)end
if p.age>17 or p.kin then return L(-11504)end
if p.edu then return L(-11505)end
if h.cash<4000 then return L(-11506)end
end,run=function(h,t,i,p)S.pay('hero',{t.id,'gov'},4000,'gift')p.edu,p.rel,p.last=1,min(100,p.rel+20),S.st.day
M.remember(p,'study')S.Self.deed('generous');S.Rep.add('intel',5,true);S.Rep.add('church',3)return P.name(p)..L(-11507)end})function M.atPlot(t,plot)local n=0
for _,p in ipairs(S.st.hero.pp)do
if p.town==t.id and p.work==plot and not p.kin then
local f=M.feel(p)if f.rs>=30 and f.rs>f.gr then n=n-25 elseif f.gr>=30 or f.tr>=50 then n=n+15 end
end
end
return n
end
local function note(...)S.Press.note('life',...)end
local function needy(h)return S.Self.class(h)<=2 end
function M.week()local st,h=S.st,S.st.hero
for _,p in ipairs(h.pp)do
local m=p.memory
if m and not m.used and st.day-m.day>=28 then
if m.kind=='refuse'then
if p.rel>=50 then m.used=true;p.rel=math.min(100,p.rel+5)elseif not m.cold then m.cold=true;p.rel=math.max(0,p.rel-8)end
elseif KIND[m.kind]and KIND[m.kind][3].gr and not h.job and not h.hasRec and not h.mayor and not h.jail and not h.army and p.work>0
and p.rel>=10 and T.isOpen(st.towns[p.town],p.work)then
h.hasRec,m.used=true,true
p.rel=math.min(100,p.rel+6)note({'2pq',
'2pq'},0,P.full(p),st.y0+m.day//336,T.pair(st.towns[p.town]))end
end
end
if st.day%28>=7 then return end
for _,p in ipairs(h.pp)do
local f=p.rs
for _,m in ipairs(p.mem or{})do
if not m.u and st.day-m.d>=56 and f then
local t=st.towns[p.town]if f.gr>=35 and f.gr>f.rs and p.age>=18 then
if not h.job and not h.jail and not h.army and p.work>0 and T.isOpen(t,p.work)then
m.u=true;h.hasRec=true
note({'2pr','2pr'},0,P.full(p),p.f and'а'or'',labels[m.k],T.at(t,p.work).name)
elseif needy(h)and m.w>=60 then
m.u=true
local n=min(2000,(t.folk or 0)//50)if n>0 then S.pay({t.id,'folk'},'hero',n,'gift');note({'2ps','2ps'},0,P.full(p),S.money(n))end
elseif h.ill and p.work>0 and S.Rep.at(t,p.work)=='med'then
m.u=true;h.ill.len=max(1,h.ill.len-5)note({'2pt','2pt'},0,P.full(p))end
elseif f.rs>=40 and f.rs>f.gr and m.w>=60 and(m.k=='betray'or m.k=='wronged'or m.k=='threat'or m.k=='refuse')then
m.u=true
S.Self.fame(p.town,-4)local g=S.Rep.at(t,p.work)if g then S.Rep.add(g,-6,true)end
note({'2pu','2pu'},0,P.full(p),T.pair(t))end
end
end
end
end
S.on('week',M.week)local GROWN={'hospital','clinic','school','university','offices','paper','court'}S.on('year',function()local st,h=S.st,S.st.hero
if not h or h.dead then return end
for _,p in ipairs(h.pp)do
local l=p.mem
if l then
for i=#l,1,-1 do
local m=l[i]
if m.w<90 then m.w=m.w-5 end
if m.w<60 and st.day-m.d>3*336 or m.w<=0 then table.remove(l,i)end
end
end
local f=p.rs
if f then f.fe=max(0,f.fe-3);f.rs=max(0,f.rs-2)end
local t=st.towns[p.town]if p.edu==1 and p.age>=21 and t then
p.edu=2
for _,id in ipairs(GROWN)do
local plot
for i=1,#t.plots do local k=T.isOpen(t,i)and T.at(t,i);if k and k.id==id then plot=i;break end end
if plot then
p.work=plot
note({'2pv','2pv'},0,P.full(p),T.at(t,plot).name,T.pair(t))break
end
end
end
end
end)local chance0=P.chance
function P.chance(t,i,odds)
local p=chance0(t,i,odds)local g=p and S.Rep.at(t,p.work)if g then p.rel=clamp(p.rel+S.Rep.get(g)//10,0,100)end
return p
end
function M.meet(t,age)local list={}for i=1,#t.plots do
local k=T.isOpen(t,i)and T.at(t,i)if k and k.cap>0 then list[#list+1]=i end
end
if#list==0 then return end
local p
for retry=1,6 do
p=chance0(t,list[S.rnd(#list)],100,true)if p then break end
end
if p and age then p.age=age;if age<18 then p.work=0 end end
return p
end
local DIM={{'tr',{'1UV','1UV'}},{'rp',{'1n1','1n1'}},{'gr',{'2pw','2pw'}},{'fe',{'2px','2px'}},{'rs',{'2py','2py'}}}
local function much(n)return n>=70 and L(-11517)or n>=40 and L(-11518)or n>=15 and L(-11519)or L(-11520)end
U.personMore[#U.personMore+1]=function(b,p)if p.rs then
for _,d in ipairs(DIM)do
local n=p.rs[d[1]]or 0
if n>=15 then b[#b+1]={'r',S.T(d[2]),much(n)}end
end
end
if p.mem and#p.mem>0 then
b[#b+1]={'s',L(-11521)}for _,m in ipairs(p.mem)do b[#b+1]={'t',(S.st.y0+m.d//336)..' · '..S.T(labels[m.k]or{'?','?'})..(m.u and L(-11522)or'')}end
else
local m=p.memory
if m then b[#b+1]={'t',L(-11523)..' '..(S.st.y0+m.day//336)..' · '..S.T(labels[m.kind]or{'?','?'})}end
end
local m=p.memory
if m then
if m.family then b[#b+1]={'s',L(-11524)}end
if m.kind=='refuse'then
b[#b+1]={'s',m.used and L(-11525)or L(-11526)}elseif m.used then b[#b+1]={'s',L(-11527)}end
end
if p.town==S.st.hero.town then
b[#b+1]=U.action('help_friend',nil,p,nil,L(-11528))if p.age<=17 and not p.kin and not p.edu then b[#b+1]=U.action('pay_school',nil,p,nil,L(-11529))end
end
end
function M.id(p)local st=S.st
if not p.uid then st.personId=(st.personId or 0)+1;p.uid=st.personId end
return p.uid
end
function M.protected(p)local h=S.st.hero
if p.uid and h.inc then
for _,a in ipairs(h.inc.wait)do if a.uid==p.uid then return true end end
end
if p.uid and(p.uid==h.pupil or p.uid==h.mentor or p.grad and not p.grad.result)then return true end
for _,m in ipairs(p.mem or{})do if m.w>=80 then return true end end
for _,o in ipairs(h.prom or{})do if S.Secret.find(o.w)==p then return true end end
for _,o in ipairs(h.sec or{})do if not o.pub and S.Secret.find(o.w)==p then return true end end
for _,uid in pairs(h.job and h.job.team or{})do if uid==p.uid then return true end end
return h.arc and h.arc.uid and h.arc.uid==p.uid
end
end
do
local S=Sim
local U,L,A,H,C=S.U,S.L,S.A,S.Hero,S.Check
local M={}S.Mind=M
function M.change(h,s,b)local a,z=h.stress or 0,h.burnout or 0
h.stress,h.burnout=S.clamp(a+s,0,100),S.clamp(z+(b or 0),0,100)if a<80 and h.stress>=80 or z<60 and h.burnout>=60 then h.strain=true end
if h.stress<80 and h.burnout<60 then h.strain=nil end
end
function M.night(where)local st,h=S.st,S.st.hero
if not h or h.dead or h.mindDay==st.day then return end
h.mindDay=st.day
local worked=h.workDay==st.day-1
local pace=st.wk and st.wk.tempo or 2
local d=worked and(pace==3 and 7 or pace==1 and-2 or 1)or-8
if h.ill then d=d+3 end
if h.food<25 then d=d+3 end
if where=='street'then d=d+4 end
if h.jail then d=d+6 end
if d>1 then d=math.max(1,d-S.clamp(C.q(13),-2,2))end
local high=(h.stress or 0)>=65
M.change(h,d,not worked and-5 or high and 3 or-1)if h.burnout>=60 then h.energy=math.max(0,h.energy-8)end
if h.stress>=80 then H.fx({mood=-2})end
end
S.on('night',M.night)A.register('quiet','leisure',{'2qA','2qA'},{mins=120,once=true,run=function(h)M.change(h,-16,-5);H.fx({mood=5,energy=10})return L(-11531)
end})local list={{{'0cz','0cz'},'surv',2,9,9},{{'2qC','2qC'},'shoot',9,6,3},{{'2qD','2qD'},'mind',0,6,4},{{'2qE','2qE'},'fight',0,7,2},{{'1ud','1ud'},'speech',4,10,5},{{'2qF','2qF'},'probe',6,10,9},{{'2qG','2qG'},'probe',8,8,3},{{'2qH','2qH'},'trade',10,7,6},
{{'2qI','2qI'},'surv',3,9,2},{{'2qJ','2qJ'},'speech',1,8,4},{{'2qK','2qK'},'drive',0,10,9}}M.list=list
local function cost(e)return S.px(e[3])end
local function can(h,t,i,n)local e=list[n]if not e then return L(-11541)end
if n==11 and(h.town==(h.startTown or h.born)or h.visited and h.visited[h.town])then
return L(-11542)end
if n==1 and S.W.around(t,'w')==0 then return L(-11543)end
if n==2 and S.W.around(t,'f')==0 then return L(-11544)end
if n==7 and S.year()<1888 then return L(-11545)end
if n==9 and not(h.home and h.home.town==t.id)then return L(-11546)end
if h.cash<cost(e)then return L(-11547)end
end
A.register('hobby','leisure',{'2qS','2qS'},{mins=60,tire=5,once=true,test=can,run=function(h,t,i,n)local e=list[n]if cost(e)>0 then S.pay('hero',{t.id,'biz'},cost(e),'hobby')end
h.hobbies=h.hobbies or{}local count=(h.hobbies[n]or 0)+1
h.hobbies[n]=count
if n==11 then
h.visited=h.visited or{};h.visited[t.id]=true
S.Archive.keep(6)local p=S.Memory.meet(t,20+S.rnd(35))if p then p.rel=math.max(20,p.rel)end
end
M.change(h,-e[4],-1)H.fx({mood=4})
local gain=C.learn(e[2],2)local msg=S.T(e[1])..' · '..S.T(C.SK[C.SKBY[e[2]]][2])..' +'..gain
if count%5==0 then
local r,odds,parts=C.roll({s={e[5],6},sk=e[2],d=5},'hobby'..n)if r>=0 then
if n==1 or n==2 or n==9 then
h.stock=h.stock+3;msg=msg..L(-11549)
elseif n==4 then H.fx({health=3});msg=msg..L(-11550)elseif n==3 or n==8 then
local p=S.Memory.meet(t,18+S.rnd(40))if p then p.rel=25;msg=msg..' · '..S.People.name(p)end
else
S.Self.fame(t.id,2);S.Rep.add(n==7 and'press'or'intel',2,true)
msg=msg..L(-11551)end
end
msg=msg..'\n'..C.say(r,odds,parts)end
return msg
end})function M.rows(b,h)b[#b+1]={'bar',L(-301),h.stress or 0,h.stress or 0}b[#b+1]={'bar',L(-302),h.burnout or 0,h.burnout or 0}
end
U.screens.leisure=function()local h=S.st.hero
local b={{'h',L(-11552)}}M.rows(b,h)b[#b+1]={'s',L(-11553)}
b[#b+1]=U.action('quiet')for i,e in ipairs(list)do
b[#b+1]={'b',S.T(e[1])..(h.favorite==i and' *'or''),function()U.go('pastime',i)end,S.T(C.SK[C.SKBY[e[2]]][2])..' · '..(h.hobbies and h.hobbies[i]or 0)}end
return b
end
U.screens.pastime=function(n)n=list[n]and n or 1
local h,e=S.st.hero,list[n]local b={{'h',S.T(e[1])},{'r',L(-11554),S.money(cost(e))},{'r',L(-301),'-'..e[4]},{'r',S.T(C.SK[C.SKBY[e[2]]][2]),tostring(C.sk(e[2]))},{'t',L(-11555)},
U.action('hobby',nil,n),{'b',h.favorite==n and L(-11556)or L(-11557),function()h.favorite=n;S.save()end},{'b',L(-11558),U.link('schedule')}}return b
end
U.dealsMore[#U.dealsMore+1]={{'2nq','2nq'},'leisure'}
end
do
local S=Sim
local U,L,A,Hero,Town=S.U,S.L,S.A,S.Hero,S.Town
local P={}S.Plan=P
local modes={{{'1Fh','1Fh'},{'2qd','2qd'}},{{'2qe','2qe'},{'2qf','2qf'}},
{{'2n7','2n7'},{'2qg','2qg'}},{{'0FF','0FF'},{'2qh','2qh'}},
{{'079','079'},{'2qi','2qi'}},{{'07A','07A'},{'2qj','2qj'}},{{'2qk','2qk'},{'2ql','2ql'}},
{{'2qm','2qm'},{'2qn','2qn'}},{{'2nq','2nq'},{'2qo','2qo'}},}function P.get()
local h=S.st.hero
h.plan=h.plan or{mode=1,days={},floor=0,health=40,target=0,family=true}return h.plan
end
local function mode(p)return p.mode==8 and(p.days[S.weekday()]or 1)or p.mode
end
function P.market(t)local list=Town.find(t,'food')local first=list[1]local p=S.st.hero.plan
if not p or mode(p)~=3 then return first end
for _,i in ipairs(list)do
if A.costOf(A.by.buy_food,t,i)<A.costOf(A.by.buy_food,t,first)then first=i end
end
return first
end
local function freeTime(h,mins)if h.energy<15 or S.st.min+mins>S.DAY then return false end
h.energy,S.st.min=h.energy-6,S.st.min+mins
return true
end
function P.evening(h,t)if not h.plan or h.jail or h.army or S.st.way or S.Scene.waiting()>0 then return end
local p,day=h.plan,S.st.day
if p.done==day then return end
local m=mode(p)if m==1 then return end
local ok
if m==2 then
if h.job and h.job.town==t.id and freeTime(h,60)then
local k=Town.at(t,h.job.plot)S.Body.gain(S.Body.jobCraft(k),45)if day%4==0 then h.skill=math.min(100,h.skill+1)end
ok=true
else ok=A.run(A.by.read)end
elseif m==3 then
if S.weekday()==6 then
local sum=(h.cash-math.max(500,p.floor))//2
if sum>0 then ok=A.run(A.by.put,nil,sum)end
end
elseif m==4 then
local f,child=S.st.fam
for _,k in ipairs(f and f.kids or{})do
if not k.away and(not child or k.bond<child.bond)then child=k end
end
if child and h.home and h.home.town==h.town and freeTime(h,75)then
child.bond=math.min(100,child.bond+3)Hero.fx({mood=4});ok=true
else
for _,q in ipairs(h.pp)do
if(q.kin or q.mate)and A.run(A.by.talk,nil,q)then ok=true;break end
end
end
elseif m==5 then
ok=A.run(A.by.walk)or A.run(A.by.stroll)if ok and h.food>=40 and h.home and h.home.town==h.town then Hero.fx({health=1})end
elseif m==6 then
ok=h.course and A.run(A.by['study'..h.course.lv])or A.run(A.by.read)
elseif m==7 then
local f=S.st.biz and S.st.biz.f
for i=1,#t.plots do
local shop=f and f[t.id*1000+i]if shop and Town.isOpen(t,i)and Town.ownerOf(t.plots[i])==2 and(shop.inspected or-1)<=day and freeTime(h,90)then
shop.inspected=day+7;ok=true;break
end
end
end
if m==9 then
local e=S.Mind.list[h.favorite]if e and h.cash-S.px(e[3])>=p.floor then ok=A.run(A.by.hobby,nil,h.favorite)end
if not ok then ok=A.run(A.by.quiet)end
elseif ok and(m==4 or m==5)then S.Mind.change(h,-6,-1)end
if ok then p.done,p.count=day,(p.count or 0)+1 end
end
function P.stop(h)
local p=P.get()if h.strain then h.strain=nil;return L(-11571)end
if h.unpaidLiving then h.unpaidLiving=nil;return L(-11572)end
if p.health>0 and h.health<p.health then return L(-11573)end
if h.cash<p.floor then return L(-11574)end
if p.food and h.stock<=2 then return L(-11575)end
if p.target>0 and h.cash+h.bank>=p.target and not p.met then
p.met=true
return L(-11576)end
if p.family then
for _,q in ipairs(h.pp)do
if(q.kin or q.mate)and q.sick and not q.told then
q.told=true
return S.People.name(q)..L(-11577)
elseif not q.sick then q.told=nil end
end
end
if(p.job or p.mode==2 or mode(p)==2)and(p.search or-1)<=S.st.day then
local t=Hero.town()for _,v in ipairs(Hero.vacancies(t))do
if(not h.job or v.tier>h.job.tier)and not Hero.unfit(v.tier,t,v.plot)and not h.tried[v.plot*10+v.tier]then
p.search=S.st.day+7
return L(-11578)end
end
end
if S.Story.check()then return L(-11579)end
end
local function setTarget(n)local p=P.get()p.target,p.met=n,nil
end
function P.target()U.sum(L(-11389),L(-11580),100000000,L(-11455),setTarget)end
local function name(i)return S.T(modes[i][1])end
local function nextValue(k,list)
local p=P.get()for i,n in ipairs(list)do if n==p[k]then p[k]=list[i%#list+1];break end end
end
local function toggle(k,label)local p=P.get()return{'b',label,function()p[k]=not p[k]end,p[k]and L(-11581)or L(-4278)}end
U.screens.stops=function()local p=P.get()
local b={{'h',L(-11582)},{'s',L(-11583)},
{'b',L(-11584),function()nextValue('health',{40,50,65,80,0})end,tostring(p.health)},{'b',L(-11585),function()nextValue('floor',{0,100,500,1000,2500,5000})end,S.money(p.floor)},toggle('food',L(-11586)),toggle('job',L(-11587)),
toggle('family',L(-11588)),{'b',L(-11589),P.target,S.money(p.target)}}if p.target>0 then b[#b+1]={'b',L(-11590),function()setTarget(0)end}end
b[#b+1]={'b',L(-1024),function()S.save();U.back()end}
return b
end
local days={{'2r7','2r7'},{'2r8','2r8'},{'2r9','2r9'},{'2rA','2rA'},{'2rB','2rB'},{'2rC','2rC'},{'11U','11U'}}U.screens.schedule=function()local p=P.get()local b={{'h',L(-11558)}}
for i=1,8,2 do
local g={'g'}for j=i,i+1 do
g[#g+1]={name(j),function()p.mode=j;U.page=1 end,p.mode==j}end
b[#b+1]=g
end
b[#b+1]={'g',{name(9),function()p.mode=9 end,p.mode==9},{L(-11597),U.link('leisure')}}b[#b+1]={'note',S.T(modes[p.mode][2])}
if p.mode==8 then
for i=1,7 do
b[#b+1]={'b',S.T(days[i]),function()local v=p.days[i]or 1;p.days[i]=v==7 and 9 or v==9 and 1 or v+1 end,name(p.days[i]or 1)}end
end
b[#b+1]={'b',L(-1024),function()S.save();U.back()end}return b
end
function P.rows(b)b[#b+1]={'g',{L(-11598)..' · '..name(P.get().mode),U.link('schedule')},
{L(-11599),U.link('stops')}}end
end
do
local S=Sim
local L,U,Hero,Self,Check,Scene=S.L,S.U,S.Hero,S.Self,S.Check,S.Scene
local scr=U.screens
local RPG={}S.RPG=RPG
RPG.LIST=S.data(14361,18,18,nil)local BY
local function ev(a)if not BY then BY={};for i=1,RPG.LIST.n do BY[RPG.LIST:get(i)[1]]=i end end
local i=a and BY[a.k]return i and RPG.LIST:get(i)end
local function jobKind()local j=S.st.hero.job
local k=j and S.Town.at(S.st.towns[j.town],j.plot)return k and k.id
end
local function grant(x,ok,person)if not x then return''end
local h,t=S.st.hero,Hero.town()local mk=ok and x.mark or x.bmark or x.mark
if mk then Self.mark(mk)end
local sk=ok and x.sec and not x.secw and x.sec
if not ok and x.sec and not x.bsec then sk=nil end
if sk and S.Secret then S.Secret.add(sk,t.id)end
local r=ok and x.rep or not ok and x.brep
if r then for i=1,#r,2 do S.Rep.add(r[i],r[i+1])end end
if ok and x.cnt then Check.cnt(x.cnt)end
local who,mem=ok and x.who or not ok and x.bwho,ok and x.mem or not ok and x.bmem
if who and mem and S.Memory then
local p=person or S.Memory.meet(t,who=='child'and 7+S.rnd(8)or 18+S.rnd(35))
if p then
S.Memory.remember(p,mem)if x.move then for id,q in ipairs(S.st.towns)do if id~=t.id and S.W.natOf(q)==S.W.natOf(t)then p.town,p.work,p.home=id,0,0;break end end end
if ok and x.prom and S.Secret then S.Secret.promise(p,x.prom[1],x.prom[2],x.prom[3])end
if(ok and x.sec and x.secw or not ok and x.bsec)and S.Secret then S.Secret.add(ok and x.sec or x.bsec,t.id,p)end
if not(mem=='betray'or mem=='wronged'or mem=='witness')then p.rel=S.clamp(p.rel+20,0,100)end
return'\n'..S.F(L(-11748),S.People.name(p),p.f and'а'or'')end
end
return''end
local function options(a)local e=ev(a)if not e then return end
local out={}for i,o in ipairs(e[6])do
local c,x=o[2]~=0 and o[2]or nil,o[7]or{}local no
if x.prom and#(S.st.hero.prom or{})>=6 then no=L(-11749)end
if x.job and jobKind()~=x.job then no=L(-11750)end
out[i]={function()local l=S.T(o[1])return c and l..' · '..Check.word((Check.odds(c)))or l
end,function(aa)local res,n,parts=1,nil,nil
if c then res,n,parts=Check.roll(c,'rpg'..a.k..i)end
local ok=res>=0
local fx,text=ok and o[3]or o[5]or o[3],ok and o[4]or o[6]or o[4]
local f={}for k,v in pairs(fx or{})do f[k]=v end
if res==2 then f.fame=(f.fame or 0)+3;f.mood=(f.mood or 0)+5
elseif res==0 then f.health=(f.health or 0)-4;f.energy=(f.energy or 0)-8
elseif res==-2 then f.health=(f.health or 0)-6 end
local person
if ok and x.prom then
if#(S.st.hero.prom or{})>=6 then return L(-11751)end
person=S.Memory.meet(Hero.town(),18+S.rnd(35))if not person then return L(-11752)end
end
local parts2=Self.apply(f,{why='ill'})local s=S.T(text)..grant(x,ok,person)local w=Self.words(parts2)
if w~=''then s=s..'\n'..w end
if c then s=s..'\n'..Check.say(res,n,parts)end
S.news({'{1}.','{1}.'},S.st.hero.town,e[4])return s
end,can=no and function()return no end or nil}end
return out
end
Scene.def('rpg',setmetatable({t=function(a)local e=ev(a);return e and S.T(e[4])or''end,
x=function(a)local e=ev(a);return e and S.T(e[5])or''end,},{__index=function(_,k)if k~='o'then return end
local q=S.st.scenes
return options(q and q[1]and q[1].a)end}))function RPG.pick()local st=S.st
st.rpg=st.rpg or{next=st.day+20,seen={}}local list,ws,sum={},{},0
for i=1,RPG.LIST.n do
local e=RPG.LIST:get(i)local at=st.rpg.seen[e[1]]if not(at and st.day-at<1344)and Self.match(e[2])then
local w=Self.weight(e[3])if w>0 then list[#list+1]=e[1];ws[#ws+1]=w;sum=sum+w end
end
end
if sum<=0 then return end
local r=S.rnd(sum)for i,w in ipairs(ws)do r=r-w;if r<=0 then return list[i]end end
end
S.on('night',function()local st=S.st
local h=st and st.hero
if not h or h.dead or h.jail or h.army or h.health<25 or Scene.waiting()>0 then return end
st.rpg=st.rpg or{next=st.day+20,seen={}}if st.day<st.rpg.next or st.day-h.day0<20 then return end
st.rpg.next=st.day+50+S.rnd(50)
local k=RPG.pick()if k and Scene.push('rpg',{k=k})then st.rpg.seen[k]=st.day end
end)local LEAN={{'honest','Честность','Honesty','Лживость','Dishonesty'},{'kind','Доброта','Kindness','Жестокость','Cruelty'},{'brave','Смелость','Courage','Трусость','Cowardice'},{'generous','Щедрость','Generosity','Жадность','Greed'},
{'diligent','Трудолюбие','Diligence','Лень','Idleness'},{'careful','Осторожность','Caution','Безрассудство','Recklessness'},{'loyal','Верность','Loyalty','Ненадёжность','Unreliability'},{'modest','Скромность','Modesty','Тщеславие','Vanity'}}
local function q10(v)return(v+4)*10 end
scr.rpg=function()local h=S.st.hero
local b={{'h',L(-11753)},{'s',L(-11754)}}S.Mind.rows(b,h)b[#b+1]={'g',{L(-11755),U.link('biography')},{L(-11756),U.link('schoolmates')}}
b[#b+1]={'b',L(-11552),U.link('leisure')}for i=1,6 do b[#b+1]={'bar',S.T(Hero.STATS[i][1]),q10(Check.q(i)),Check.q(i)+4}end
b[#b+1]={'s',L(-11757)}for i=7,13 do b[#b+1]={'bar',S.T(Check.SEC[i-6]),q10(Check.q(i)),Check.q(i)+4}end
b[#b+1]={'s',L(-11758)}local any
for _,l in ipairs(LEAN)do
local v=Self.trail(l[1])if math.abs(v)>=2 then
any=true
local name=v>0 and L(l[2],l[3])or L(l[4],l[5])b[#b+1]={'r',name,math.abs(v)>=6 and L(-11759)or L(-11760)}
end
end
if not any then b[#b+1]={'t',L(-11761)}end
b[#b+1]={'b',L(-11762),U.link('perks')}b[#b+1]={'b',L(-11763),U.link('skills')}
b[#b+1]={'b',L(-11764),U.link('rep')}b[#b+1]={'b',L(-11071),U.link('deeds')}return b
end
scr.perks=function()local h=S.st.hero
local b={{'h',L(-11762)},{'t',L(-11765)}}
local mine,rest={},{}for i=1,S.Perks.LIST.n do
local e=S.Perks.LIST:get(i)if h.perks and h.perks[e[1]]then mine[#mine+1]=e else rest[#rest+1]=e end
end
if#mine==0 then b[#b+1]={'s',L(-11766)}end
for _,e in ipairs(mine)do b[#b+1]={'r',S.T(e[2]),e[7]and L(-11767)or''};b[#b+1]={'s',S.T(e[4])}end
b[#b+1]={'s',L(-11768)}for _,e in ipairs(rest)do if not e[7]then b[#b+1]={'t',S.T(e[2])..': '..S.T(e[3])..'.'}end end
return b
end
scr.skills=function()local b={{'h',L(-11763)},{'t',L(-11769)}}
local any
for _,s in ipairs(Check.SK)do
local v=Check.sk(s[1])if v>0 then any=true;b[#b+1]={'bar',S.T(s[2]),v};b[#b+1]={'s',Check.level(v)}end
end
if not any then b[#b+1]={'s',L(-11770)}end
return b
end
scr.rep=function()local b={{'h',L(-11074)},{'t',L(-11771)}}for _,g in ipairs(S.Rep.G)do
b[#b+1]={'r',S.T(S.Rep.NAME[g]),S.Rep.word(S.Rep.get(g))}b[#b+1]={'s',S.T(S.Rep.GIVES[g])}end
return b
end
end
do
local S=Sim
local U,L,A,P,C,T=S.U,S.L,S.A,S.People,S.Check,S.Town
local M={}S.School=M
local function localPerson(h,p)if p and p.town==h.town then for _,q in ipairs(h.pp)do if p==q then return true end end end
end
local function field(p)local t=S.st.towns[p.town]if not p.work or p.work<=0 or not T.isOpen(t,p.work)then return end
local k=T.at(t,p.work).id
for _,e in ipairs(C.SK)do
if(' '..e[3]..' '):find(' '..k..' ',1,true)then return e[1]end
end
return'lead'end
function M.lesson(h,p)
local sk=field(p)if not sk or p.course then return end
p.lessons=(p.lessons or 0)+1
if p.lessons==3 then
h.mentor=S.Memory.id(p);S.Memory.remember(p,'guide')S.news({'2ty','2ty'},0,P.full(p))
end
if p.uid and h.mentor==p.uid then C.learn(sk,2,'teacher')end
end
local function skill(h)local e=S.Career.spec(h)if e then return e[2]end
local best
for _,s in ipairs(C.SK)do if not best or C.sk(s[1])>C.sk(best)then best=s[1]end end
if h.job and C.sk(best)<20 then return field({town=h.job.town,work=h.job.plot})or best end
return best
end
local function student(h)return h.pupil and S.Secret.find({uid=h.pupil})end
local function ready(h,p)if not localPerson(h,p)or p.age<16 or p.mate or p.kin then return L(-11773)end
if p.uid and h.mentor==p.uid then return L(-11774)end
if p.grad then return L(-11775)end
local q=student(h)if q and q~=p then return L(-11776)end
if p.rel<20 then return L(-11777)end
if not p.course and C.sk(skill(h))<20 and h.skill<35 then return L(-11778)end
if(h.teachNext or 0)>S.st.day then return L(-11779)end
end
A.register('trainPupil','people',{'2u4','2u4'},{mins=90,tire=10,
test=function(h,t,i,p)return ready(h,p)end,run=function(h,t,i,p)h.pupil=S.Memory.id(p);h.teachNext=S.st.day+7
local a=p.course or{n=0,sk=skill(h)}p.course=a;a.n=a.n+1
C.learn('teach',2)p.rel=math.min(100,p.rel+3)if a.n==5 then
p.grad={sk=a.sk,level=math.max(10,math.max(C.sk(a.sk),h.skill)//2),due=S.st.day+84}
p.course=nil;h.pupil=nil;C.cnt('taught');S.Memory.remember(p,'taught')return L(-11781)end
return S.T(C.SK[C.SKBY[a.sk]][2])..' · '..a.n..'/5'
end})local function graduate(a)local p=S.Secret.find({uid=a.uid})if p and p.grad and not p.grad.result then return p end
end
local function settle(a,n)local p=graduate(a)if not p then return L(-11782)end
local g=p.grad
local r,odds,parts
if n==1 then r,odds,parts=C.roll({s={11,5},sk='talk',p=p,dom='work',d=(p.rs and p.rs.rs or 0)//2},'pupil'..a.uid)end
if n==1 and r>=0 then
g.result=1
S.Memory.remember(p,'partners');S.Rep.add('biz',5,true)return L(-11783)..'\n'..C.say(r,odds,parts)
elseif n==2 then
g.result=2
C.learn(g.sk,6,'teacher');S.Self.mark('modest');p.rel=math.min(100,p.rel+8)return L(-11784)end
g.result=3;S.Memory.remember(p,'wronged')p.rel=math.max(0,p.rel-15)
return L(-11785)..(n==1 and'\n'..C.say(r,odds,parts)or'')end
S.Scene.def('graduate',{t={'2uA','2uA'},who=graduate,
x=function(a)local p=graduate(a)if not p then return L(-11787)end
local g=p.grad
return S.T(C.SK[C.SKBY[g.sk]][2])..' · '..g.level..'. '..(g.level>C.sk(g.sk)and
L(-11788)or
L(-11789))end,o={{{'2uE','2uE'},function(a)return settle(a,1)end},{{'2uF','2uF'},function(a)return settle(a,2)end},
{{'2uG','2uG'},function(a)return settle(a,3)end}}})function M.tick()local st,h=S.st,S.st.hero
if h.dead or h.army or h.jail or st.way or S.Scene.waiting()>0 then return end
for _,p in ipairs(h.pp)do
local g=p.grad
if g and not g.result and p.town==h.town and st.day>=g.due then
if not g.exam then
g.level=math.min(100,g.level+5+S.hash(st.seed,g.due,p.uid)%24+C.sk('teach')//6)g.exam=true
end
S.Scene.push('graduate',{uid=p.uid});return
end
end
end
S.on('week',M.tick)function M.support(h)local n=0
for _,p in ipairs(h.pp)do
if p.town==h.town and p.grad then
if p.grad.result==1 then n=n+5 elseif p.grad.result==3 and(p.rs and p.rs.rs or 0)>0 then n=n-5 end
end
end
return S.clamp(n,-10,10)end
local outcomes={{'2uH','2uH'},{'2uI','2uI'},{'2uJ','2uJ'}}function M.rows(b,h)local mentor=h.mentor and S.Secret.find({uid=h.mentor})
if mentor then b[#b+1]={'b',P.name(mentor),function()U.go('person',mentor)end,L(-335)}end
local q=student(h)if q then
b[#b+1]={'b',P.name(q),function()U.go('person',q)end,L(-4291)..' · '..q.course.n..'/5'}b[#b+1]={'b',L(-11796),function()
U.ask(L(-11797),P.name(q),L(-11798),function()if student(h)==q then q.course=nil;h.pupil=nil;S.Memory.remember(q,'refuse')end
end)end}end
for _,p in ipairs(h.pp)do
if p.grad then b[#b+1]={'b',P.name(p),function()U.go('person',p)end,
p.grad.result and S.T(outcomes[p.grad.result])or L(-11799)}end
end
end
U.screens.schoolmates=function()local b={{'h',L(-11169)},{'t',L(-11800)}}M.rows(b,S.st.hero)return b
end
U.personMore[#U.personMore+1]=function(b,p)local h=S.st.hero
if p.uid and h.mentor==p.uid then b[#b+1]={'s',L(-11801)}
elseif p.grad then b[#b+1]={'r',S.T(C.SK[C.SKBY[p.grad.sk]][2]),tostring(p.grad.level)}elseif not(p.kin or p.mate)and p.age>=16 then
b[#b+1]=U.action('trainPupil',nil,p,nil,p.course and p.course.n..'/5'or nil)end
end
end
do
local S=Sim
local L,U,Hero,Self,Check,Scene,P,Town=S.L,S.U,S.Hero,S.Self,S.Check,S.Scene,S.People,S.Town
local scr,clamp,max,min=U.screens,S.clamp,math.max,math.min
local RATE=40
local Sec={}S.Secret=Sec
local function ref(p)return p and{uid=S.Memory.id(p),f=p.f and true or false,n=p.n or 1,s=p.s or 1}end
local function find(r)if not r then return end
for _,q in ipairs(S.st.hero.pp)do if r.uid and r.uid==q.uid or not r.uid and(q.f and true or false)==r.f and(q.n or 1)==r.n and(q.s or 1)==r.s then return q end end
end
Sec.find=find
local KIND={deal={{'2uQ','2uQ'},nil,'police'},theft={{'2uR','2uR'},'theft','police'},bribe={{'2uS','2uS'},'bribe','police'},betray={{'2uT','2uT'},nil,'workers'},illegal={{'2uU','2uU'},'illegal','police'}}
function Sec.add(k,town,witness,pub)local h=S.st.hero
h.sec=h.sec or{}if#h.sec>=8 then table.remove(h.sec,1)end
table.insert(h.sec,{k=k,d=S.st.day,t=town,w=ref(witness),pub=pub or nil})end
local function leak(s,why)s.pub=true
local e=KIND[s.k]or KIND.theft
Self.fame(s.t,-6)S.Rep.add(e[3],-8,true)S.Press.note('life',{'2uV','2uV'},0,Town.pair(S.st.towns[s.t]),e[1],why or'')end
local function demand(s)return max(10,min(60,S.st.hero.cash//RATE//5))end
Scene.def('secret',{t={'2uW','2uW'},who=function(a)local s=S.st.hero.sec and S.st.hero.sec[a.i];return s and find(s.w)end,x=function(a)local s=S.st.hero.sec and S.st.hero.sec[a.i]local p=s and find(s.w)if not p then return L(-11809)end
return S.F(L(-11810),P.name(p),S.T((KIND[s.k]or KIND.theft)[1]),S.money(demand(s)*RATE))end,o={
{{'2Wq','2Wq'},function(a)local s=S.st.hero.sec[a.i]local n=min(S.st.hero.cash,demand(s)*RATE)if n>0 then S.pay('hero',{s.t,'folk'},n,'gift')end
s.paid=(s.paid or 0)+1
return L(-11811)
end,can=function(a)local s=S.st.hero.sec[a.i]if S.st.hero.cash<demand(s)*RATE then return L(-11547)end
end},{{'2ua','2ua'},function(a)local s=S.st.hero.sec[a.i]local p=find(s.w)local res,n,parts=Check.roll({s={5,8},sk='talk',dom='social',p=p,d=10},'sec'..a.i)
if res>=0 and p then S.Memory.feel(p).tr=min(100,S.Memory.feel(p).tr+20);s.w=nil;return L(-11813)..'\n'..Check.say(res,n,parts)end
leak(s,L(-11814))
return L(-11815)..'\n'..Check.say(res,n,parts)end},{{'2ue','2ue'},function(a)local s=S.st.hero.sec[a.i]local p=find(s.w)local res,n,parts=Check.roll({s={1,11},sk='fight',dom='phys',d=15},'secT'..a.i)
Self.mark('cruel')if res>=0 and p then S.Memory.remember(p,'threat');s.w=nil;return L(-11817)..'\n'..Check.say(res,n,parts)end
leak(s,L(-11818))
local e=KIND[s.k]if e and e[2]and S.Law then S.Law.open(s.t,e[2],20*RATE,0)end
return L(-11818)..'\n'..Check.say(res,n,parts)end},{{'2uh','2uh'},function(a)local s=S.st.hero.sec[a.i]
Self.mark('honest',2)s.pub,s.w=true,nil
Self.fame(s.t,-3)S.Rep.add('police',4,true);S.Rep.add('church',3,true)return L(-11820)
end,mark='brave'},}})function Sec.promise(p,k,days,sum)local h=S.st.hero
h.prom=h.prom or{}if#h.prom>=6 then return end
h.promiseId=(h.promiseId or 0)+1
table.insert(h.prom,{uid=h.promiseId,k=k,w=ref(p),due=S.st.day+days,sum=sum})end
local function kept(i,p)
local h=S.st.hero
table.remove(h.prom,i)Check.cnt('kept')Self.mark('loyal')if p then S.Memory.remember(p,'kept');p.rel=min(100,p.rel+10)end
end
local function broke(i,o,p)local h=S.st.hero
table.remove(h.prom,i)Self.mark('faithless')if p then S.Memory.remember(p,'broke');p.rel=max(0,p.rel-15)end
if o.k=='money'and p and S.Law then S.Law.open(p.town,'debt',o.sum*RATE,0)end
S.Press.note('life',{'2uj','2uj'},0,p and P.full(p)or'?')end
local function pending(a)local list=S.st.hero.prom or{}if not a.uid then return list[a.i]end
for _,o in ipairs(list)do if o.uid==a.uid then return o end end
end
Scene.def('remind',{t={'2uk','2uk'},who=function(a)local o=pending(a);return o and find(o.w)end,x=function(a)local o=pending(a)local p=o and find(o.w)if not p then return L(-11823)end
local t=S.st.towns[p.town]return o.k=='money'and S.F(L(-11824),P.name(p),S.money(o.sum*RATE))or S.F(L(-11825),P.name(p),Town.name(t))
end})S.A.register('repay_promise','people',{'2uo','2uo'},{mins=20,test=function(h,t,i,p)local o
for _,q in ipairs(h.prom or{})do if q.k=='money'and find(q.w)==p then o=q;break end end
if not o then return L(-747)end
if h.cash<o.sum*RATE then return S.F(L(-1460),S.money(o.sum*RATE))end
end,run=function(h,t,i,p)for n,q in ipairs(h.prom or{})do
if q.k=='money'and find(q.w)==p then
S.pay('hero',{p.town,'folk'},q.sum*RATE,'loan')kept(n,p)return P.name(p)..L(-11827)
end
end
end})U.personMore[#U.personMore+1]=function(b,p)for _,q in ipairs(S.st.hero.prom or{})do
if q.k=='money'and find(q.w)==p then b[#b+1]=U.action('repay_promise',nil,p,nil,S.money(q.sum*RATE));break end
end
end
local function promises(visitsOnly)local st=S.st
local h=st.hero
if not h or h.dead then return end
local pr=h.prom or{}for i=#pr,1,-1 do
local o=pr[i]local p=find(o.w)if not p then table.remove(pr,i)elseif st.day>o.due then broke(i,o,p)elseif o.k=='visit'and not(st.way or h.jail or h.army)and h.town==p.town then kept(i,p);S.Press.note('life',{'2uq','2uq'},0,P.full(p),p.f and'а'or'')
elseif not visitsOnly and not o.told and o.due-st.day<=7 then
if not o.uid then h.promiseId=(h.promiseId or 0)+1;o.uid=h.promiseId end
o.told=Scene.push('remind',{uid=o.uid})or nil
end
end
end
Sec.arrival=function()promises(true)end
S.on('night',function()promises()end)
function Sec.week()promises()local st,h=S.st,S.st.hero
if not h or h.dead then return end
if st.day%28>=7 then return end
local sec=h.sec or{}for i=#sec,1,-1 do
local s=sec[i]if not s.pub then
local p=find(s.w)if s.w and not p then s.w=nil end
if p then
local f=S.Memory.feel(p)if(f.rs>=30 or f.tr<20)and f.fe<40 and S.rnd(6)==1 and Scene.waiting()==0 then Scene.push('secret',{i=i});break end
else
local odds=80
for _,q in ipairs(h.pp)do if q.town==s.t and q.rs and q.rs.rs>=40 then odds=40 end end
if S.rnd(odds)==1 then leak(s)elseif st.day-s.d>3360 then table.remove(sec,i)end
end
end
end
end
S.on('week',Sec.week)scr.duties=function()local st,h=S.st,S.st.hero
local b={{'h',L(-11829)}}local list={}for _,o in ipairs(h.prom or{})do
local p=find(o.w)if p then list[#list+1]={o.due,(o.k=='money'and L(-11830)..S.money(o.sum*RATE)or L(-11831)..Town.name(st.towns[p.town]))..' · '..P.name(p)}end
end
for _,o in ipairs(st.talk and st.talk.owed or{})do
if o.due then list[#list+1]={o.due,L(-11832)..S.money(o.full or o.amt or 0)}end
end
table.sort(list,function(a,c)return a[1]<c[1]end)if#list==0 then b[#b+1]={'t',L(-11833)}end
for _,e in ipairs(list)do b[#b+1]={'r',e[2],S.F(L(-11834),max(0,e[1]-st.day))}end
if h.inc and#h.inc.wait>0 then
b[#b+1]={'h',L(-11835)}local pending={}for i,a in ipairs(h.inc.wait)do pending[i]=a end
table.sort(pending,function(a,c)return a.due<c.due end)for _,a in ipairs(pending)do
b[#b+1]={'t',S.F(L(-11836),max(0,a.due-st.day),S.T(S.Incidents.deck:get(a.id)[3]))}end
end
local n=0
for _,s in ipairs(h.sec or{})do if not s.pub then n=n+1 end end
if n>0 then b[#b+1]={'s',S.F(L(-11837),n)}end
return b
end
U.dealsMore[#U.dealsMore+1]={{'2ur','2ur'},'duties'}local bequeath0=S.Legacy and S.Legacy.bequeath
if bequeath0 then
S.Legacy.bequeath=function(old,h,years)bequeath0(old,h,years)h.rep={}for g,v in pairs(old.rep or{})do if v//2~=0 then h.rep[g]=v//2 end end
end
end
function Sec.title(h)local t,n,rep=Self.tags(h),Check.n,S.Rep.get
return n('saved')>=2 and L(-11838)
or rep('crime')>=60 and Self.trail('honest')<=-6 and L(-11839)or t.mayor and L(-11840)or Self.class(h)==5 and L(-11841)
or Check.sk('med')>=60 and L(-11842)or(n('taught')>=3 or Check.sk('teach')>=60)and L(-11843)or rep('workers')>=60 and L(-11844)or(S.st.fam and S.st.fam.kids and#S.st.fam.kids>=4)and L(-11845)
or n('ruin')>=1 and Self.class(h)==1 and L(-11846)or(h.fame and h.fame[h.town]or 0)>=80 and L(-5599)or Self.trail('honest')>=6 and L(-11847)or Self.trail('kind')>=6 and L(-11848)
or Self.trail('crook')>=6 and L(-11849)or L(-11850)end
local dead0=scr.dead
scr.dead=function()local b=dead0()local h=S.st and S.st.hero
if h and h.dead then
table.insert(b,3,{'b',L(-11755),U.link('biography')})
local ok,t=pcall(Sec.title,h)if ok then table.insert(b,3,{'s','«'..t..'»'})end
end
return b
end
end
do
local S=Sim
local U,L,A,T,H=S.U,S.L,S.A,S.Town,S.Hero
local M={}S.Trade=M
local roles={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,
plant=4,workshop=4,factory=4,sawmill=4,paper=5,station=6,bank=7}local jobs={{{'2vB','2vB'},{'2vC','2vC'}},
{{'2vD','2vD'},{'2vE','2vE'}},{{'2vF','2vF'},{'2vG','2vG'}},
{{'2vH','2vH'},{'2vI','2vI'}},{{'2vJ','2vJ'},{'2vK','2vK'}},
{{'2vL','2vL'},{'2vM','2vM'}},{{'2vN','2vN'},{'2vO','2vO'}},
{{'2vP','2vP'},{'2vQ','2vQ'}}}local function role(h)local j=h.job
local k=j and T.at(S.st.towns[j.town],j.plot)local r=k and roles[k.id]or 8
if r==1 and j.tier<2 or r==3 and j.tier<3 then r=8 end
return r,k
end
function M.pass(a,b)local h=S.st and S.st.hero
return h and h.job and h.job.town==h.railTown and(h.railUntil or 0)>S.st.day
and(a==h.railTown or b==h.railTown)and role(h)==6
end
local function service(t,key)t.service=t.service or{}t.service[key]=S.st.day//7+1
T.touch(t)end
local task=A.register('trade_task','trade',{'2vR','2vR'},{job=true,mins=120,tire=12,test=function(h,t)if h.army or h.jail or h.ill or S.st.way then return L(-11868)end
if(h.taskUntil or 0)>S.st.day then return S.F(L(-11869),h.taskUntil-S.st.day)end
if role(h)==4 then
local v=h.home
if not v or not v.own or v.town~=t.id or not T.isOpen(t,v.plot)or T.condOf(t.plots[v.plot])>=10 then
return L(-11870)end
end
end,run=function(h,t)local r,k=role(h)
h.taskUntil=S.st.day+7
S.Body.gain(S.Body.jobCraft(k),100)if r==1 then
service(t,'care')for _,p in ipairs(h.pp)do
if p.sick and p.town==t.id then
p.sick,p.told,p.rel=nil,nil,math.min(100,p.rel+12)S.Memory.remember(p,'doctor')S.Self.deed('kind')return S.People.name(p)..L(-11871)
end
end
elseif r==2 then
service(t,'safe');S.Self.fame(t.id,2);S.Self.deed('honest')elseif r==3 then
for _,q in ipairs(S.st.fam and S.st.fam.kids or{})do
if not q.away and S.st.day-q.b<18*336 then
q.lv=math.min(100,(q.lv or 5)+2);q.bond=math.min(100,q.bond+4);break
end
end
h.pupils=h.pupils or S.st.day+336
elseif r==4 then
local i=h.home.plot
t.plots[i]=T.setCond(t.plots[i],T.condOf(t.plots[i])+1)T.touch(t);S.TownArt.forget()return L(-11872)..' '..T.condOf(t.plots[i])..'/10'elseif r==5 then
local w,e=T.labour(t)S.Legacy.dispatch({day=S.st.day,town=t.id,who=H.name(),cash=t.gov,w=w,e=e})S.Press.note('life',{'2vX','2vX'},t.id,T.pair(t),S.money(t.gov),w-e,w,H.name())
S.Self.fame(t.id,4)elseif r==6 then h.railTown,h.railUntil=t.id,S.st.day+7
elseif r==7 then h.auditUntil=S.st.day+7
else S.Self.fame(t.id,1)end
return S.T(jobs[r][1])..L(-11874)end})S.on('night',function()local h=S.st.hero
if h.pupils and h.pupils<=S.st.day then
h.hasRec,h.pupils=true,nil
S.Press.note('life',{'2vZ','2vZ'},0)end
end)U.screens.trade_skill=function()local h=S.st.hero
local r=role(h)
local b={{'h',H.post(h)or L(-11876)},{'t',S.T(jobs[r][2])},U.action(task,nil,nil,S.T(jobs[r][1]),L(-11877))}if r==7 then b[#b+1]={'r',L(-11878),S.money(S.Money.limit())}end
if r==6 and M.pass(h.town,h.job.town)then b[#b+1]={'s',L(-11879)..' '..h.railUntil-S.st.day}end
return b
end
end
do
local S=Sim
local L,F,Scene=S.L,S.Family,S.Scene
local function family(a)local p=S.Secret.find({uid=a.uid})local k=S.st.fam and S.st.fam.kids[a.child]if p and p.kin and p.sick and k and not k.away and F.age(k)<18 then return p,k end
end
local function school(k)
k.bond=math.min(100,k.bond+8)k.lv=math.min(60,(k.lv or 5)+3)F.lift(k,4)end
local function cure(p)p.sick,p.told=nil,nil
S.Memory.remember(p,'doctor')p.rel=math.min(100,p.rel+8)end
local function option(n,label)local function can(a)local h=S.st.hero
if n==4 then return end
if not family(a)then return L(-11880)end
if h.cash<a.cost then return L(-226)end
if n==3 and S.Check.sk('med')<15 and not(h.reading and(h.reading[51]or 0)>=3)then
return L(-11881)
end
end
return{label,function(a)local p,k=family(a)local h=S.st.hero
if not p or can(a)then return L(-11882)end
if n==4 then
for _,q in ipairs(h.pp)do
if q~=p and q.town==h.town and q.rs and q.rs.gr>=35 then
q.rs.gr=q.rs.gr-35;cure(p)return L(-11883)
end
end
S.Mind.change(h,8)return L(-11884)end
S.pay('hero',{n==1 and p.town or h.town,'biz'},a.cost,n==1 and'doctor'or'study')if n==1 then
cure(p);k.bond=math.max(0,k.bond-3)return L(-11885)
end
school(k)if n==2 then
S.Mind.change(h,6)return L(-11886)end
local r,odds,parts=S.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')S.Mind.change(h,10)
if r>=0 then cure(p)end
return(r>=0 and L(-11887)or L(-11888))..'\n'..S.Check.say(r,odds,parts)end,can=can}end
Scene.def('twoBills',{t={'2vn','2vn'},who=function(a)return family(a)end,
x=function(a)local p,k=family(a)if not p then return L(-11890)end
return S.F(L(-11891),S.money(a.cost),F.kidName(k))
end,o={option(1,{'2vq','2vq'}),option(2,{'2vr','2vr'}),option(3,{'2vs','2vs'}),option(4,{'2vt','2vt'})}})function S.Household.bills(telegram)
local h,st=S.st.hero,S.st
if not st.fam or h.dead or h.army or h.jail or st.way or Scene.waiting()>0 or(h.nextBills or 0)>st.day then return end
local cost=S.px(450)if h.cash<cost or h.cash>=2*cost then return end
for _,p in ipairs(h.pp)do
if(p.kin==1 or p.kin==2)and(telegram==p or not telegram and p.sick)and p.town==h.town then
for i,k in ipairs(st.fam.kids)do
if not k.away and F.age(k)>=7 and F.age(k)<18 then
if Scene.push('twoBills',{uid=S.Memory.id(p),child=i,cost=cost})then
p.sick=true;h.nextBills=st.day+336;return true
end
return
end
end
end
end
end
S.on('week',function()S.Household.bills()end)
end
do
local S=Sim
S.Incidents={deck=S.data(14379,350,350,nil)}end
do
local S=Sim
local M,C,H,U,L=S.Incidents,S.Check,S.Hero,S.U,S.L
local labels={{'364','364'},{'365','365'},{'0FF','0FF'},{'366','366'},{'367','367'},{'368','368'},{'369','369'},{'36A','36A'}}
local ends={60,140,190,240,270,295,325,350}function M.category(id)for i,last in ipairs(ends)do if id<=last then return i end end
end
local function person(a)if a.uid then return S.Secret.find(a)end
end
local function child(a)local k=a.kid and S.st.fam and S.st.fam.kids[a.kid]
if k and k.b==a.born then return k end
end
local function home(h)return h.home and h.home.town==h.town and S.Town.isOpen(H.town(),h.home.plot)end
local function fee(id)if M.category(id)==7 then return S.px(500+(id%4)*150)end
return 0
end
local function fits(id,h,a)if(id==30 or id==106)and not S.winter()then return end
if(id==24 or id==43 or id==329)and(S.month()<7 or S.month()>10)then return end
if id==44 and S.winter()then return end
if id<=30 then return home(h)end
if id<=60 then return true end
if id<=140 then
local j=h.job
if not j or j.town~=h.town or not S.Town.isOpen(H.town(),j.plot)then return end
local field=id>=137 and 11 or 1+(id-61)//8
if S.Career.field(j)~=field then return end
if field==1 then return j.tier>=3 and h.edu>=2 end
if field==3 then return j.tier>=2 and h.edu>=2 end
return true
end
if id<=160 then
for i,k in ipairs(S.st.fam and S.st.fam.kids or{})do
if not k.away and S.Family.age(k)>=7 and S.Family.age(k)<18 and(not a or child(a)==k)then return i end
end
return
end
if id<=220 then
for _,p in ipairs(h.pp)do
if p.town==h.town and(not a or a.uid and a.uid==p.uid)then
if id<=175 and p.mate or id>=176 and id<=190 and p.kin or
id>=191 and not p.kin and not p.mate and p.rel>=20 and p.age>=18 then return p end
end
end
return
end
if id<=255 then return true end
if id<=270 then return S.Self.is('record')or S.Self.trail('crook')>0 or S.Rep.get('crime')>=8 or S.Self.class(h)<=2 end
if id<=290 then return H.age()>=18 end
if id<=295 then return h.mayor==h.town end
if id<=325 then return S.Self.class(h)>=4 and h.cash>=fee(id)end
if id<=340 then return S.Self.class(h)<=2 end
return not h.home and S.Self.class(h)<=2
end
M.fits=fits
local function state(h)if not h.inc then h.inc={seen={},wait={},last={}}end
return h.inc
end
local spacing={56,42,35,56,112,84,84,35}local function candidate(g,h,v,day)local start=(ends[g-1]or 0)+1
local count=ends[g]-start+1
local offset=S.hash(S.st.seed,day,g,33)%count
for n=0,count-1 do
local id=start+(offset+17*n)%count
if n==0 and g==6 and h.mayor==h.town and offset%2==0 then
local office=291+offset%5
if not v.seen[office]or day-v.seen[office]>=672 then return office end
end
local last=v.seen[id]
if(not last or day-last>=672)and fits(id,h)and(#v.wait<8 or not M.deck:get(id)[5])then return id end
end
end
function M.pick(h,day)local v=state(h)local best,top=nil,0
for g,days in ipairs(spacing)do
local age=day-(v.last[g]or(h.day0-days))if age>=days then
local score=math.min(300,age*100//days)+S.hash(S.st.seed,day,g)%80
if g==3 and(h.stress or 0)>50 or g==5 and S.Self.trail('crook')>=3 or g==6 and h.mayor then score=score+60 end
if score>top then
local id=candidate(g,h,v,day)if id then best,top=id,score end
end
end
end
return best
end
function M.offer(id)local h,st=S.st.hero,S.st
if not id or id<1 or id>M.deck.n or h.dead or h.army or h.jail or st.way or S.Scene.waiting()>0 then return end
local target=fits(id,h)if not target then return end
local v=state(h)if#v.wait>=8 and M.deck:get(id)[5]then return end
local a={id=id,town=h.town}if type(target)=='table'then a.uid=S.Memory.id(target)elseif id>=141 and id<=160 then a.kid,a.born=target,st.fam.kids[target].b end
if not S.Scene.push('incident',a)then return end
v.seen[id],v.last[M.category(id)]=st.day,st.day
return true
end
local stat={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}
local deeds={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}local function check(a,e)local g=M.category(a.id)local sk,k=e[1],child(a)return{s={stat[sk],g==2 and 10 or 6},sk=sk,p=person(a)or(k and{rel=k.bond}),history=e[2]=='dirty'and'crook'or deeds[g],g=S.Rep.NAME[e[2]]and e[2]or nil,
dom=sk=='med'and'med'or g==2 and'work'or g==5 and'danger'or'social',d=g==7 and 12 or g==5 and 8 or 0,body=(sk=='build'or sk=='eng'or sk=='fight')and'arms'or nil}end
local function unable(a)local h=S.st.hero
if h.cash<fee(a.id)then return L(-12683)end
if h.town~=a.town or not fits(a.id,h,a)then return L(-11880)end
if h.energy<6 then return L(-12684)end
end
local function relate(a,n)local p,k=person(a),child(a)if p then p.rel=S.clamp(p.rel+n,0,100)
elseif k then k.bond=S.clamp(k.bond+n,0,100)end
end
local function effect(a,key,delayed)local h=S.st.hero
local fx={}local size=delayed and 2 or 1
local label
if S.Rep.NAME[key]then
local old=S.Rep.get(key)S.Rep.add(key,3*size,true)label={S.Rep.NAME[key],' +'..(S.Rep.get(key)-old)}
elseif key=='earn'then fx.cash=S.px((M.category(a.id)==7 and 650 or 60)*size);fx.from='biz'elseif key=='dirty'then
fx.cash=S.px(200);fx.mark='crook'S.Secret.add('deal',a.town)S.Rep.add('crime',3,true)label=L(-12685)elseif key=='risk'then S.Rep.add('police',-8,true);fx.stress=6;label={S.Rep.NAME.police,' -8'}
elseif key=='shame'then fx.fame=-6
elseif key=='debt'then fx.cash=-S.px(120);fx.stress=3
elseif key=='meal'then fx.stock=2*size
elseif key=='skill'then fx.skill=size
elseif key=='repair'then fx.cond=1;fx.clean=5
elseif key=='joy'then fx.mood=6*size
elseif key=='health'then fx.health=3*size
elseif key=='rest'then fx.stress=-4*size;fx.energy=5
elseif key=='clean'then fx.clean=12*size
elseif key=='rec'then fx.rec=true
elseif key=='fame'then fx.fame=2*size
elseif key=='bond'then relate(a,5*size);fx.mood=4;label={{'36E','36E'},' +'..5*size}
else error('incident effect '..key)end
if delayed and key=='repair'and(not h.home or h.home.town~=a.town)then fx.cond=nil end
local parts=S.Self.apply(fx,{unit=1,town=S.st.towns[a.town]})if label then parts[#parts+1]=label end
if delayed then return parts end
if#parts==0 then return L(-12687)end
return S.Self.words(parts)end
local function act(a)local no=unable(a)if no then return no end
local e,h=M.deck:get(a.id),S.st.hero
local v=state(h)local n=fee(a.id)local roll=check(a,e)if n>0 then S.pay('hero',{a.town,'biz'},n,'scene')end
local r,odds,parts=C.roll(roll,'incident'..a.id)
H.fx({energy=-6})local result
if r<0 then
result=S.Self.words(S.Self.apply({stress=r==-2 and 5 or 2}))if e[2]=='dirty'then
S.Rep.add('police',-5,true);S.Self.mark('crook')result=result..L(-12688)end
else
result=effect(a,e[2])if e[2]~='bond'then relate(a,2)end
local p=person(a)if p and a.uid and(not p.memory or p.memory.kind~='assisted')then S.Memory.remember(p,'assisted')end
if r==0 then S.Mind.change(h,3);result=result..L(-12689)elseif r==2 then C.learn(e[1],2,'teacher')end
if e[5]then
v.wait[#v.wait+1]={id=a.id,town=a.town,uid=a.uid,kid=a.kid,born=a.born,due=S.st.day+7*e[5]}
result=result..'\n'..S.F(L(-12690),e[5])end
end
return S.T(e[4])..' · '..result..'\n'..C.say(r,odds,parts)end
local alt={{'36J','36J'},{'36K','36K'},
{'36L','36L'},{'36M','36M'},{'36N','36N'},{'36O','36O'},{'36P','36P'},{'36Q','36Q'}}
local function other(a)local g=M.category(a.id)if g==3 or g==4 then
relate(a,2)return S.Self.words(S.Self.apply({mood=2}))elseif g==5 then
S.Rep.add('crime',-3,true);S.Self.mark('honest')return effect(a,'police')elseif g==6 then return effect(a,'press')elseif g==7 then C.learn('money',1);return effect(a,'rest')
elseif g==8 then S.Self.mark('modest');return effect(a,'meal')elseif g==2 then S.Mind.change(S.st.hero,-2);return L(-12699)end
return S.Self.words(S.Self.apply({mood=2,trust=1}))end
S.Scene.def('incident',{t=function(a)return S.T(labels[M.category(a.id)])end,
who=person,x=function(a)local e=M.deck:get(a.id)local k=child(a)return(k and S.Family.kidName(k)..' · 'or'')..S.T(e[3])..'\n'..S.T(C.SK[C.SKBY[e[1]]][2])..' · '..C.word(C.odds(check(a,e)))end,o={{function(a)local price=fee(a.id)return S.T(M.deck:get(a.id)[4])..L(-12700)..(price>0 and' · '..S.money(price)or'')
end,act,can=unable},{function(a)return S.T(alt[M.category(a.id)])end,other,can=function(a)if a.town~=S.st.hero.town or not fits(a.id,S.st.hero,a)then return L(-12701)end
end},{{'0pF','0pF'},function()end}}})
function M.resolve()local h,day=S.st.hero,S.st.day
if not h.inc or h.dead then return end
local wait=h.inc.wait
for i=#wait,1,-1 do
local a=wait[i]if day>=a.due then
table.remove(wait,i)if(not a.uid or person(a))and(not a.kid or child(a))then
local e=M.deck:get(a.id)local changes=effect(a,e[7],true)
S.Press.tell('life',0,{e[3],e[6]},changes)C.cnt('followed')end
end
end
end
local pace={{'36U','36U'},{'1Fh','1Fh'},{'36V','36V'}}function M.tick()local st,h=S.st,S.st.hero
if not h or h.dead then return end
M.resolve()if h.army or h.jail or st.way or h.health<25 or h.ill and h.ill.sev==2 or S.Scene.waiting()>0
or st.story and st.story.pend and not st.story.off or st.day-h.day0<10 then return end
local v=state(h)if st.day<(v.next or 0)or st.days and st.day-(st.days.last or-10)<3 then return end
local id=M.pick(h,st.day)if M.offer(id)then
v.day=st.day
v.next=st.day+({36,19,8})[st.detail or 2]+S.hash(st.seed,st.day,id)%5
else v.next=st.day+5 end
end
S.on('night',M.tick)local menu=U.screens.menu
U.screens.menu=function()local b,st=menu(),S.st
if st and st.hero and not st.hero.dead then
table.insert(b,4,{'b',L(-12704),function()st.detail=(st.detail or 2)%3+1;S.save();U.redraw()
end,S.T(pace[st.detail or 2])})end
return b
end
end