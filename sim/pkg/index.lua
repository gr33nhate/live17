do
Sim={ver='0.5.0',ru=true}local S=Sim
function S.clamp(v,a,b)if v<a then return a elseif v>b then return b end return v end
local SIGNS,bank='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-',nil
local function signs(s,i,n)local v=0
for k=i,i+n-1 do v=v*64+SIGNS:find(s:sub(k,k),1,true)-1 end
return v
end
local function bankWhole(b)if b.rd then pcall(b.rd.close,b.rd);b.rd=nil end
b.all=ctx.package:read(b.name..'.txt')if type(b.all)~='string'then error('no texts: '..b.name,0)end
S.bankMode='whole'end
local function bankOpen(name)local p=ctx.package
local b={name=name,idx=p and p:read(name..'idx.txt'),cache={},n=0}if type(b.idx)~='string'then error('no texts: '..name,0)end
local ok,rd=pcall(p.open_text,p,name..'.txt')if ok and rd then
local good,line=pcall(function()rd:seek(0);return rd:read_line()end)
if good and type(line)=='string'and line:gsub('[\r\n]+$','')=='OK17'then b.rd=rd else pcall(rd.close,rd)end
end
S.bankMode='line'if not b.rd then bankWhole(b)end
if bank and bank.rd then pcall(bank.rd.close,bank.rd)end
bank=b
end
local function bankGet(n,once)local name=S.ru and'ru'or'en'
if not bank or bank.name~=name then bankOpen(name)end
local b=bank
local s=b.cache[n]if s then return s end
local off,nxt=signs(b.idx,n*4+1,4),signs(b.idx,n*4+5,4)if b.rd then
local ok,line=pcall(function()b.rd:seek(off);return b.rd:read_line()end)if ok and type(line)=='string'then
line=line:gsub('[\r\n]+$','')if#line==nxt-off-1 then s=line end
end
if not s then bankWhole(b)end
end
if not s then s=b.all:sub(off+1,nxt-1)end
if s:find('\1',1,true)then s=s:gsub('\1','\n')end
if once then return s end
if b.n>=300 then b.cache,b.n={},0 end
b.cache[n],b.n=s,b.n+1
return s
end
local function parse(s,i)local c=s:sub(i,i)if c=='{'then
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
local j=s:find(';',i,true)return math.tointeger(tonumber(s:sub(i,j-1))),j+1
end
local Deck={}Deck.__index=Deck
function Deck:get(k)local i=k
if type(k)~='number'then i=self.keys and self.keys[k]end
if self.raw then return self.raw[k]end
if not i or i<1 or i>self.total then return nil end
local c=self.c
for j=1,#c,2 do if c[j]==i then return c[j+1]end end
local v=parse(bankGet(self.base+i-1,true),1)if#c>=8 then table.remove(c,1);table.remove(c,1)end
c[#c+1]=i;c[#c+1]=v
if S.ru~=self.ru then self.ru=S.ru;self.c={i,v}end
return v
end
function S.data(base,n,total,keys)if type(base)=='table'then return setmetatable({raw=base,n=#base},Deck)end
return setmetatable({base=base,n=n,total=total,keys=keys,c={},ru=S.ru},Deck)end
local function bankMark(code)return bankGet(signs(code,1,3))end
function S.L(a,b)local s
if S.ru then s=a or b else s=b or a end
if type(s)=='number'then return s<0 and bankGet(-s)or tostring(s)end
if type(s)=='string'and s:find('\11',1,true)then return(s:gsub('\11(...)',bankMark))end
return s
end
function S.T(p)if type(p)~='table'then return p end return S.L(p[1],p[2])end
function S.F(s,...)local a={...}return(s:gsub('{(%d)}',function(d)return tostring(a[tonumber(d)])end))
end
function S.hash(a,b,c,d)local M=0xffffffff
local x=(a or 0)*0x27d4eb2d&M
x=((x~(x>>15))*0x2c1b3c6d+(b or 0))&M
x=((x~(x>>13))*0x297a2d39+(c or 0))&M
x=((x~(x>>16))*0x45d9f3b+(d or 0))&M
x=(x~(x>>15))*0x2c1b3c6d&M
x=(x~(x>>12))*0x297a2d39&M
x=x~(x>>15)return x&0x7fffffff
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
function S.money(c)local neg=c<0
if neg then c=-c end
local s=c>=1000000 and tostring(c//100)or string.format('%d.%02d',c//100,c%100)return(neg and'-$'or'$')..s
end
function S.news(pair,town,...)local st=S.st
if not st then return end
if town and town~=0 and st.hero and town~=st.hero.town then return end
local n=st.news
table.insert(n,1,{st.day,town or 0,pair[1],pair[2],...})if#n>40 then n[#n]=nil end
end
function S.newsText(e)local a={}for k=5,#e do a[k-4]=S.T(e[k])end
return S.F(S.L(e[3],e[4]),table.unpack(a))end
local hooks={}function S.on(ev,fn)hooks[ev]=hooks[ev]or{};table.insert(hooks[ev],fn)end
function S.fire(ev,...)local l=hooks[ev];if l then for k=1,#l do l[k](...)end end end
function S.note(text)S.said=text end
function S.cap(s)local c=utf8.codepoint(s,1)local n=utf8.offset(s,2)or#s+1
if c>=0x430 and c<=0x44F or c>=97 and c<=122 then c=c-32 elseif c==0x451 then c=0x401 end
return utf8.char(c)..s:sub(n)end
function S.lower(s)local c=utf8.codepoint(s,1)local n=utf8.offset(s,2)or#s+1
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
acc(from,-sum);acc(to,sum)local b=st.book
local rest=why..'_c'local c=(b[rest]or 0)+sum
b[why]=(b[why]or 0)+c//100
b[rest]=c%100
end
end
do
local S=Sim
local K={list={},by={},tag={}}S.K=K
local function kind(id,name,cat,t)
t.id,t.name,t.cat=id,name,cat
t.cap,t.jobs,t.pop,t.per,t.max,t.from=t.cap or 0,t.jobs or 0,t.pop or 0,t.per or 0,t.max or 1,t.from or 0
t.tiers=t.tiers or'1'local n=#K.list+1
K.list[n],K.by[id]=t,n
for tag in(t.tags or''):gmatch('%S+')do
K.tag[tag]=K.tag[tag]or{}
table.insert(K.tag[tag],n)end
end
kind('hut',{'00K','00K'},'home',{cap=5,rent=60,garden=true})kind('house',{'00L','00L'},'home',{cap=8,rent=110})kind('rows',{'00M','00M'},'home',{cap=30,rent=95})kind('tenement',{'00N','00N'},'home',{cap=100,rent=80})
kind('block',{'00O','00O'},'home',{cap=220,rent=130,from=1955})kind('farm',{'00P','00P'},'prod',{jobs=6,tags='food odd',season=true})kind('fishery',{'00Q','00Q'},'prod',{jobs=5,need='water',tags='food odd'})
kind('sawmill',{'00R','00R'},'prod',{jobs=10,need='forest',tiers='12'})kind('mine',{'00S','00S'},'prod',{jobs=40,need='hills',tiers='123',risk=3,pop=200})kind('workshop',{'00T','00T'},'prod',{jobs=8,tiers='12',pop=100})
kind('factory',{'00U','00U'},'prod',{jobs=80,tiers='1234',risk=1,pop=900})kind('plant',{'00V','00V'},'prod',{jobs=200,tiers='1234',risk=1,pop=3000,from=1925})kind('market',{'00W','00W'},'trade',{jobs=5,pop=90,per=2500,max=3,tags='food odd'})
kind('shop',{'00X','00X'},'trade',{jobs=3,pop=250,per=500,max=8,tags='food goods',tiers='12'})kind('store',{'00Y','00Y'},'trade',{jobs=20,pop=1500,per=2500,max=2,from=1925,tags='food goods',tiers='123'})kind('tavern',{'00Z','00Z'},'trade',{jobs=4,pop=150,per=900,max=6,tags='meal drink',tiers='12'})
kind('cafe',{'00a','00a'},'trade',{jobs=4,pop=800,per=1500,max=4,from=1920,tags='coffee',tiers='12'})kind('restaurant',{'00b','00b'},'trade',{jobs=10,pop=900,per=1500,max=3,tags='dine',tiers='123'})kind('inn',{'00c','00c'},'trade',{jobs=4,pop=300,per=2500,max=3,tags='bed',tiers='12'})
kind('bank',{'00d','00d'},'trade',{jobs=8,pop=600,per=4000,max=2,tags='bank',tiers='234'})kind('bath',{'00e','00e'},'trade',{jobs=3,pop=300,per=1500,max=3,tags='wash'})kind('church',{'00f','00f'},'fun',{jobs=2,pop=60,per=2500,max=3,tags='pray',tiers='3'})
kind('club',{'00g','00g'},'fun',{jobs=3,pop=350,per=3000,max=2,from=1920,tags='dance',tiers='12',pub=true})kind('cinema',{'00h','00h'},'fun',{jobs=5,pop=700,per=1500,max=3,from=1915,tags='movie',tiers='12'})kind('theatre',{'00i','00i'},'fun',{jobs=25,pop=2500,tags='show',tiers='123'})
kind('library',{'00j','00j'},'fun',{jobs=2,pop=500,per=3000,max=2,tags='read',tiers='3',pub=true})kind('stadium',{'00k','00k'},'fun',{jobs=6,pop=2000,from=1925,tags='sport',tiers='12',pub=true})kind('park',{'00l','00l'},'fun',{jobs=1,pop=600,per=2500,max=2,tags='walk',pub=true})
kind('school',{'00m','00m'},'care',{jobs=6,pop=120,per=1500,max=4,tags='study1',tiers='13',pub=true})kind('college',{'00n','00n'},'care',{jobs=12,pop=900,per=3000,max=2,tags='study2',tiers='134',pub=true})kind('university',{'00o','00o'},'care',{jobs=60,pop=2500,tags='study3',tiers='134',pub=true})
kind('clinic',{'00p','00p'},'care',{jobs=3,pop=220,per=2000,max=3,tags='heal1',tiers='13',pub=true})kind('hospital',{'00q','00q'},'care',{jobs=40,pop=1200,per=4000,max=2,tags='heal1 heal2',tiers='1234',pub=true})kind('pharmacy',{'00r','00r'},'care',{jobs=2,pop=500,per=2000,max=3,tags='medicine',tiers='23'})
kind('townhall',{'00s','00s'},'civic',{jobs=6,pop=200,tags='office',tiers='234',pub=true})kind('post',{'00t','00t'},'civic',{jobs=3,pop=180,per=4000,max=2,tags='mail',tiers='12',pub=true})kind('police',{'00u','00u'},'civic',{jobs=8,pop=400,per=3000,max=3,tiers='234',pub=true})
kind('fire',{'00v','00v'},'civic',{jobs=6,pop=500,per=4000,max=2,tiers='12',pub=true})kind('court',{'00w','00w'},'civic',{jobs=6,pop=1500,tiers='34',pub=true})kind('paper',{'00x','00x'},'civic',{jobs=8,pop=1200,tags='ads',tiers='234'})
kind('station',{'00y','00y'},'civic',{jobs=12,need='rail',pop=1,tags='train odd',tiers='12',pub=true})kind('depot',{'00z','00z'},'civic',{jobs=6,pop=400,from=1928,tags='bus',tiers='12',pub=true})kind('port',{'00+','00+'},'civic',{jobs=12,need='water',pop=700,tags='odd',tiers='12'})
assert(#K.list<64,'a plot keeps the kind in six bits')K.tier={{name={'00-','00-'},pay=420,edu=0,skill=0,top=40},{name={'010','010'},pay=700,edu=1,skill=25,top=60},{name={'011','011'},pay=1100,edu=2,skill=0,top=80},
{name={'012','012'},pay=1900,edu=3,skill=75,top=100},}K.edu={{'013','013'},{'014','014'},{'015','015'},{'016','016'}}function K.cost(k)return(k.cap>0 and 20000+k.cap*4000 or 4000+k.jobs*1500)*(k.pct or 100)//100 end
function K.weeks(k)return 6+(k.jobs+k.cap)//8 end
local LOOKS={hut={{{'00K','00K'},100},{{'017','017'},100},{{'018','018'},105},{{'019','019'},85},{{'01A','01A'},110}},
house={{{'00L','00L'},100},{{'01B','01B'},125},{{'01C','01C'},110},{{'01D','01D'},95}},rows={{{'01E','01E'},100},{{'01F','01F'},80},{{'01G','01G'},120},
{{'01H','01H'},105}},tenement={{{'00N','00N'},100},{{'01I','01I'},115},{{'01J','01J'},105},{{'01K','01K'},85}},
block={{{'00O','00O'},100},{{'01L','01L'},115},{{'01M','01M'},95}},}for id,list in pairs(LOOKS)do
local base=K.list[K.by[id]]base.var={}for v,l in ipairs(list)do
base.var[v]=setmetatable({name=l[1],pct=l[2],rent=base.rent*l[2]//100,v=v},{__index=base})
end
end
end
do
local S=Sim
local L,hash=S.L,S.hash
local W={w=30,h=20,KM=5,TOWNS=24}S.W=W
local NAMES={{'01N','01N'},{'01O','01O'},{'01P','01P'},{'01Q','01Q'},{'01R','01R'},{'01S','01S'},{'01T','01T'},{'01U','01U'},{'01V','01V'},{'01W','01W'},
{'01X','01X'},{'01Y','01Y'},{'01Z','01Z'},{'01a','01a'},{'01b','01b'},{'01c','01c'},{'01d','01d'},{'01e','01e'},{'01f','01f'},{'01g','01g'},
{'01h','01h'},{'01i','01i'},{'01j','01j'},{'01k','01k'}}W.NAMES=NAMES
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
W.MODES={{id='foot',name={'01l','01l'},per=15,add=0,fare=0,tire=4},{id='cart',name={'01m','01m'},per=6,add=20,fare=2,tire=1},
{id='bus',name={'01n','01n'},per=2,add=20,fare=3,tire=1,tag='bus',from=1928},{id='train',name={'01o','01o'},per=1,add=30,fare=4,tire=1,tag='train',rail=true},}function W.leg(road,mode)local T=S.st.towns
if mode.from and S.year()<mode.from then return end
if mode.rail and road[4]~=1 then return end
if mode.tag and not(S.Town.has(T[road[1]],mode.tag)and S.Town.has(T[road[2]],mode.tag))then return end
local km=road[3]return km*mode.per+mode.add,km*mode.fare,km*mode.tire//10
end
function W.roadsOf(id)local g=W.graph
if not g then
g={}for _,r in ipairs(S.st.roads)do
g[r[1]]=g[r[1]]or{};g[r[2]]=g[r[2]]or{}table.insert(g[r[1]],r);table.insert(g[r[2]],r)end
W.graph=g
end
return g[id]or{}end
function W.route(from,to,only)local T=S.st.towns
local best,prev,done={[from]=0},{},{}
while true do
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
W.NATIONS={{'01p','01p'},{'01R','01R'},{'01q','01q'},{'01r','01r'},{'01s','01s'},{'01t','01t'}}local function makeNations(st,far,n)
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
function W.make(seed,year,nations)local st={v=3,seed=seed,y0=year,day=0,min=0,rng=seed%2147483646+1,news={},book={},world=0,worldBig=0,outside=1000000,towns={},born=0,gone=0,riv={},roads={}}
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
c={cap=0,res=0,jobs=0,pub=0,prod=0,trade=0,free=0,shops=0,halls=0,shut=0,ruins=0,n={},all={}}
local list,n,all=K.list,c.n,c.all
for i=1,#t.plots do
local p=t.plots[i]local kind=p&63
if kind==0 then c.free=c.free+1
else
local stage=p>>6&3
if stage~=SHUT then all[kind]=(all[kind]or 0)+1 elseif p>>18&15==0 then c.ruins=c.ruins+1 else c.shut=c.shut+1 end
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
function Town.class(t)local p=Town.pop(t)if t.id==1 then return L(-120)end
return p<150 and L(-121)or p<1500 and L(-122)or L(-123)end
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
return k.rent*(room<c.cap//20 and 130 or room>c.cap//4 and 85 or 100)//100*(60+cond*5)//100
end
function Town.land(t)return 4000+Town.scan(t).res*2 end
function Town.price(t,i)local k,p=Town.at(t,i)if not k then return Town.land(t)end
local cond=condOf(p)if cond==0 then return Town.land(t)*4//5 end
local v=K.cost(k)*(30+cond*7)//100
if stageOf(p)==SHUT then v=v*3//5 end
return v+Town.land(t)end
function Town.fix(t,i)return K.cost((Town.at(t,i)))//25 end
function Town.yield(t,i)local k,p=Town.at(t,i)
if not k or stageOf(p)~=OPEN or condOf(p)<3 then return 0 end
local full=K.cost(k)//500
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
local s=(want==0 and d or want==2 and-d or math.abs(d-7))*4+hash(t.id,i,5)%7+(ruin and 60 or 0)if not bs or s<bs then best,bs=i,s end
end
end
if best then return best end
if not grow(t)then return end
end
end
local function makeRoom(t)local h=S.st.hero
local best
for i=#t.plots,1,-1 do
local p=t.plots[i]local k=K.list[p&63]if k and k.cap>0 and stageOf(p)==OPEN and Town.ownerOf(p)==0 and not(h and h.home and h.home.town==t.id and h.home.plot==i)and(not best or p&63<t.plots[best]&63)then best=i end
end
if not best then return end
S.st.outside=S.st.outside+numOf(t.plots[best])t.plots[best]=0
Town.touch(t)if S.People and h then S.People.closed(t,best)end
return best
end
function Town.build(t,kind,now,owner,at)local k=K.list[kind]local i=at or pick(t,k)or k.cat~='home'and owner~=2 and makeRoom(t)
if not i then return end
t.plots[i]=now and plot(kind,OPEN,0,owner or(k.pub and 1 or 0),4+hash(S.st.seed,t.id,i,61)%7)or plot(kind,BUILD,K.weeks(k),owner or(k.pub and 1 or 0))Town.touch(t)return i
end
function Town.close(t,i,why)local k,p=Town.at(t,i)if k.cap>0 and numOf(p)>0 then S.st.outside=S.st.outside+numOf(p)end
t.plots[i]=plot(p&63,SHUT,0,Town.ownerOf(p),condOf(p))Town.touch(t)if S.Hero and S.st.hero then S.Hero.closed(t,i,why)end
end
function Town.settle(t,n)local left=n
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
local p=t.plots[i]
local k=K.list[p&63]if k and k.cap>0 and stageOf(p)==OPEN then
local out=numOf(p)if out>left then out=left end
if out>0 then t.plots[i]=p-(out<<8);left=left-out end
end
end
S.st.outside=S.st.outside+(n-left)Town.touch(t)end
local function wanted(t,k,pop)if k.cat=='home'or k.cat=='prod'then return nil end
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
local pubE,prodE,tradeE=c.pub*e//c.jobs,c.prod*e//c.jobs,c.trade*e//c.jobs
pay('world',biz,prodE*1500,'export')pay(biz,folk,(e-pubE)*620,'wages')pay(gov,folk,pubE*620,'wages')pay(folk,gov,e*31,'tax')pay(biz,gov,prodE*40+tradeE*20,'tax')
local budget=e*500
if budget>t.folk then budget=t.folk>0 and t.folk or 0 end
local here=budget*13//20
if here>tradeE*2000 then here=tradeE*2000 end
pay(folk,biz,here,'trade')pay(folk,'world',budget-here,'import')pay(gov,'world',c.halls*200,'upkeep')pay(biz,'world',c.shops*150,'upkeep')
if t.gov<0 then pay('world',gov,-t.gov,'subsidy')end
if t.biz<0 then pay('world',biz,-t.biz,'credit')end
local top=c.res*600+30000
if t.gov>top then pay(gov,'world',t.gov-top,'remit')end
top=c.jobs*3000+50000
if t.biz>top then pay(biz,'world',t.biz-top,'dividend')end
top=c.res*1500+10000
if t.folk>top then pay(folk,'world',t.folk-top,'savings')end
end
local function reopen(t,kind)for i=1,#t.plots do
local p=t.plots[i]if p&63==kind and stageOf(p)==SHUT and condOf(p)>=2 and Town.ownerOf(p)~=2 then
t.plots[i]=plot(kind,OPEN,0,Town.ownerOf(p),condOf(p)+1)
Town.touch(t)return i
end
end
end
local function addHome(t,c,gen,room)local kind,top=homeKind(t,c.res+room)if not gen then
for low=top,1,-1 do if reopen(t,low)then return K.list[low].cap end end
if(c.all[kind]or 0)>(c.n[kind]or 0)then return end
end
local cost=K.cost(K.list[kind])*3//5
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
for i=1,#t.plots do
local p=t.plots[i]local stage=p>>6&3
if stage==BUILD then
local left=numOf(p)-1
if left<=0 then
t.plots[i]=plot(p&63,OPEN,0,Town.ownerOf(p),10);changed=true
if Town.ownerOf(p)==2 then S.news({'01y','01y'},t.id)elseif not gen then S.news({'01z','01z'},t.id,Town.pair(t),K.list[p&63].name)end
else t.plots[i]=p-256 end
Town.touch(t)elseif stage==SHUT and p&63>0 then
local n,cond,own=numOf(p)+1,condOf(p),Town.ownerOf(p)if cond>0 and n>=12 then
t.plots[i]=plot(p&63,SHUT,0,own,cond-1);Town.touch(t)elseif cond==0 and n>=250 then
if own~=2 then t.plots[i]=0;Town.touch(t)end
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
if not gen and come>c.res//40+3 then come=c.res//40+3 end
if come>0 and Town.settle(t,come)>0 then changed=true end
end
c=Town.scan(t)if c.cap-c.res<c.cap//12+2 and addHome(t,c,gen,c.cap-c.res)then changed=true end
c=Town.scan(t)if not gen and c.cap-c.res>c.cap//4 and(S.st.day//7+t.id)%4==0 then
for kind=1,5 do
local i=(c.n[kind]or 0)>0 and spare(t,kind,true)if i and c.cap-c.res-K.list[kind].cap>c.cap//5 then Town.close(t,i,'empty');changed=true;break end
end
end
if not gen and c.res>0 and not Town.has(t,'food')and(c.all[K.by.farm]or 0)==0 then
if reopen(t,K.by.farm)or Town.build(t,K.by.farm)then changed=true end
end
local from,to=1,#K.list
if not gen then t.turn=t.turn%#K.list+1;from,to=t.turn,t.turn end
for kind=from,to do
local k=K.list[kind]local want=wanted(t,k,c.res)if want then
local all,open=c.all[kind]or 0,c.n[kind]or 0
if want>all then
local cost=K.cost(k)local who=k.pub and'gov'or'biz'
if gen then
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
Town.close(t,i,'few')if not gen then S.news({'01+','01+'},t.id,Town.pair(t),k.name)end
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
local mine=own==2 or h and(h.home and h.home.town==t.id and h.home.plot==i or h.job and h.job.town==t.id and h.job.plot==i)if r<30 and cond>1 then cond=cond-1
elseif r<6 and cond==1 and not mine and(Town.scan(t).n[p&63]or 0)>1 then Town.close(t,i,'worn');cond=nil end
if cond and own~=2 and cond<=6 then
local who=k.pub and'gov'or k.cap>0 and'folk'or'biz'local step=K.cost(k)//25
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
S.pay({t.id,'biz'},'world',K.cost(K.list[K.by[id]]),'build')S.news({'01-','01-'},t.id,Town.pair(t),K.list[K.by[id]].name)
end
elseif r<18 then
local list={}for i=1,#t.plots do
local p=t.plots[i]local k=K.list[p&63]local feeds=(k and k.tags or''):find('food',1,true)and#Town.find(t,'food')<2
if k and k.cat=='prod'and stageOf(p)==OPEN and Town.ownerOf(p)~=2 and not feeds then list[#list+1]=i end
end
if#list>1 then
local i=list[hash(st.seed,S.year(),t.id,12)%#list+1]local k=Town.at(t,i)S.news({'020','020'},t.id,Town.pair(t),k.name)Town.close(t,i,'bust')
end
end
end
function Town.found(t)local seed=S.st.seed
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
put('farm',h(3)%3);put('workshop',3+h(4)%4);put('factory',3+h(1)%4)
if hill>0 and h(2)%2==0 then put('mine',1)end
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
Hero.CAUSE={hunger={'021','021'},cold={'022','022'},ill={'023','023'},age={'024','024'},work={'025','025'},gloom={'026','026'},tired={'027','027'},
}function Hero.age()local h=S.st.hero;return h.age0+(S.st.day-h.day0)//336 end
function Hero.top()local a=Hero.age()local top=a<=50 and 100 or clamp(100-(a-50)*3//2,30,100)local tr=S.st.hero.traits
if tr and tr.lungs and top>90 then top=90 end
return top
end
function Hero.town()return S.st.towns[S.st.hero.town]end
function Hero.fx(fx,why)local h=S.st.hero
for k,d in pairs(fx)do
local top=k=='health'and Hero.top()or 100
local v=clamp(h[k]+d,0,top)if k=='health'and v<h.health then
why=why or'ill'h.hurt[why]=(h.hurt[why]or 0)+h.health-v
end
h[k]=v
end
end
Hero.POINTS,Hero.TOP=24,7
Hero.STATS={{{'028','028'},{'029','029'}},{{'02A','02A'},{'02B','02B'}},{{'02C','02C'},{'02D','02D'}},{{'02E','02E'},{'02F','02F'}},
{{'02G','02G'},{'02H','02H'}},{{'02I','02I'},{'02J','02J'}},}function Hero.marked()local h=S.st.hero
local tr=h.traits
if not tr or h.shifts>=156 then return 0 end
return((tr.scar and(h.dress or 0)<=50)and 15 or 0)+(tr.record and 15 or 0)+((tr.deaf and not(h.things and h.things[16]))and 10 or 0)end
function Hero.q(i)local h=S.st.hero;return(h.stats and h.stats[i]or 4)-4 end
function Hero.tire(n,heavy)if n<=0 then return n end
local d=Hero.q(2)+(heavy and Hero.q(1)or 0)
local h=S.st.hero
if heavy and h.traits and h.traits.lame and not(h.things and h.things[15])then n=n*3//2 end
return math.max(1,n*(10-d)//10)end
function Hero.name(h)h=h or S.st.hero
if h.name then return h.name end
if not h.n then return L(-148)end
return S.People.name({f=h.sex==2,n=h.n,s=h.s})
end
function Hero.new(town,who)local st=S.st
st.day=84
who=who or{}local h={town=town,age0=who.age or 17,day0=st.day,cash=300,bank=0,health=100,energy=100,food=80,mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[town]=true},
shifts=0,hurt={},sex=who.sex or 1,n=who.n,s=who.s,name=who.name,look=who.look,stats=who.stats or{4,4,4,4,4,4},traits={}}st.hero=h
if h.health>Hero.top()then h.health=Hero.top()end
if S.People then S.People.family(h,st.towns[town])end
return h
end
function Hero.rumour(t)
local best,room
for _,r in ipairs(W.roadsOf(t.id))do
local q=S.st.towns[r[1]==t.id and r[2]or r[1]]local w,_,j=Town.labour(q)local n=j-w+#Hero.vacancies(q)if n>(room or 0)then best,room=q,n end
end
return best
end
local TSHARE={60,25,10,5}local function posts(k,tier)
local sum=0
for c in k.tiers:gmatch('%d')do sum=sum+TSHARE[tonumber(c)]end
local n=k.jobs*TSHARE[tier]//sum
return n>0 and n or 1
end
function Hero.pay(t,tier)return Town.wage(t,K.tier[tier].pay)end
function Hero.vacancies(t)local st,out=S.st,{}local c=Town.scan(t)
if c.vacWeek==st.day//7 then return c.vac end
c.vac,c.vacWeek=out,st.day//7
local w,_,j=Town.labour(t)local week=st.day//7
for i=1,#t.plots do
if Town.isOpen(t,i)then
local k=Town.at(t,i)if k.jobs>0 then
for c in k.tiers:gmatch('%d')do
local tier=tonumber(c)local chance=tier==4 and 2+posts(k,tier)//2 or 4+posts(k,tier)*(j>w and 6 or 2)
if chance>90 then chance=90 end
if S.hash(st.seed,week,t.id*1000+i,tier)%100<chance then out[#out+1]={plot=i,tier=tier}end
end
end
end
end
return out
end
function Hero.unfit(tier)local h,q=S.st.hero,K.tier[tier]if h.edu<q.edu then return S.F(L(-149),S.T(K.edu[q.edu+1]))end
if h.skill<q.skill then return S.F(L(-150),q.skill,h.skill)end
end
function Hero.hire(t,i,tier)local h=S.st.hero
h.job={town=t.id,plot=i,tier=tier,since=S.st.day,due=0,miss=0,asked=0}end
function Hero.lose(pair)
local h=S.st.hero
if h.job and h.job.due>0 then
local t=S.st.towns[h.job.town]S.pay({t.id,select(1,Town.at(t,h.job.plot)).pub and'gov'or'biz'},'hero',h.job.due,'wages')end
h.job=nil
S.news(pair,h.town)S.note(S.T(pair))end
function Hero.closed(t,i,why)local h=S.st.hero
if h.job and h.job.town==t.id and h.job.plot==i then
Hero.lose({'02N','02N'})end
if h.home and h.home.town==t.id and h.home.plot==i then h.home=nil end
if S.People then S.People.closed(t,i)end
end
local function weekEnd(h)local st=S.st
local job=h.job
if job then
local t=st.towns[job.town]if job.due>0 then
S.pay({t.id,select(1,Town.at(t,job.plot)).pub and'gov'or'biz'},'hero',job.due,'wages')S.news({'02O','02O'},h.town,S.money(job.due))
job.due=0
end
if job.miss>=3 then Hero.lose({'02P','02P'})else job.miss=0 end
end
end
local function weekStart(h)local st=S.st
local home=h.home
local sum=0
for _,t in ipairs(st.towns)do
for i=1,#t.plots do
local p=t.plots[i]
if p>>16&3==2 and not(home and home.town==t.id and home.plot==i)then
local y=Town.yield(t,i)local who=K.list[p&63].cap>0 and'folk'or'biz'if y>0 and t[who]>=y then S.pay({t.id,who},'hero',y,'profit');sum=sum+y end
end
end
end
if sum>0 then S.news({'02Q','02Q'},h.town,S.money(sum))end
if home and home.rent then
local t=st.towns[home.town]local rent=Town.rent(t,(Town.at(t,home.plot)),home.plot)if h.cash>=rent then
S.pay('hero',{t.id,'biz'},rent,'rent');home.owe=0
if home.town~=h.town then S.news({'02R','02R'},0,Town.pair(t),S.money(rent))end
else
home.owe=(home.owe or 0)+1
if home.owe>=2 then
h.home=nil
S.news({'02S','02S'},h.town)else
S.news({'02T','02T'},h.town)
end
end
end
h.tried={}home=h.home
if home and home.town==h.town then
local t=st.towns[home.town]local sum=S.winter()and 70 or 40
if h.cash>=sum then S.pay('hero',{t.id,'biz'},sum,'keep')else
Hero.fx({clean=-20,mood=-8})S.news(S.winter()and{'02U','02U'}or{'02V','02V'},h.town)
end
end
if(h.dress or 0)>0 then h.dress=h.dress-1 end
end
function Hero.night(where)local st,h=S.st,S.st.hero
local indoors=where~='street'local health0=h.health
local wd=S.weekday()if h.job and wd<=6 and h.did.shift~=st.day and not h.ill then h.job.miss=h.job.miss+1 end
local meals=0
while meals<2 and h.stock>0 and h.food<=75 do h.stock=h.stock-1;h.food=clamp(h.food+35,0,100);meals=meals+1 end
Hero.fx({food=-40,mood=-2,clean=-10})if where=='home'and h.clean<60 then h.clean=60 end
h.energy=where=='street'and(S.winter()and 40 or 60)or where=='friend'and 90 or 100
if h.food<=0 then
Hero.fx({health=-5,mood=-5},'hunger')S.news({'02W','02W'},h.town)elseif h.food<30 then
S.news({'02X','02X'},h.town)
end
if where=='street'then
Hero.fx({health=S.winter()and-6 or-2,mood=-6},'cold')S.news(S.winter()and{'02Y','02Y'}or{'02Z','02Z'},h.town)
end
if h.traits and h.traits.shell then Hero.fx({mood=-1})end
if h.mood<15 then Hero.fx({health=-1},'gloom')end
local ill=h.ill
if ill then
ill.days=ill.days+1
if ill.sev==1 then
Hero.fx({health=-2},'ill')if indoors and h.food>0 and ill.days>=ill.len then
h.ill=nil
S.news({'02a','02a'},h.town)
elseif ill.days>ill.len+3 and S.rnd(100)<=15 then
ill.sev=2
S.news({'02b','02b'},h.town)end
else
Hero.fx({health=-5},'ill')end
if h.energy>60 then h.energy=60 end
else
local odds=4
if h.food<30 then odds=odds*2 end
if where=='street'and S.winter()then odds=odds*4 end
if h.clean<20 then odds=odds*2 end
if Hero.age()>60 then odds=odds*2 end
odds=odds*(8-Hero.q(6))//8
if h.traits and h.traits.lungs then odds=odds*2 end
if S.rnd(1000)<=odds then
h.ill={sev=1,days=0,len=4+S.rnd(4)}
S.news({'02c','02c'},h.town)elseif indoors and h.food>=40 then Hero.fx({health=2})end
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
if S.rnd(1000)<=odds then h.health=0;h.hurt={age=100}end
end
if S.People then S.People.year()end
S.fire('year')S.news({'02d','02d'},0,S.year(),a)end
function Hero.die()local h=S.st.hero
if h.dead then return end
local cause,most='ill',0
for k,v in pairs(h.hurt)do if v>most then cause,most=k,v end end
h.dead={cause=cause,age=Hero.age(),day=S.st.day,town=h.town}end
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
A.CATS={{'food',{'02e','02e'}},{'rest',{'02f','02f'}},{'care',{'02g','02g'}},{'study',{'02h','02h'}},{'deal',{'02i','02i'}}}
function A.place(a,i)local t=Hero.town()if not a.tag then return 0 end
if i then
if not Town.isOpen(t,i)then return end
for tag in(Town.at(t,i).tags or''):gmatch('%S+')do if tag==a.tag then return i end end
return
end
return Town.find(t,a.tag)[1]end
local function costOf(a,t,i)return type(a.cost)=='function'and a.cost(t,i)or a.cost end
A.costOf=costOf
function A.start(a)local m=S.st.min;return m<a.from and a.from or m end
function A.can(a,i,x)local st,h,t=S.st,S.st.hero,Hero.town()if h.dead then return L(-173),'other'end
local plot=A.place(a,i)if not plot then return L(-174),'place'end
if a.home and not(h.home and h.home.town==t.id and Town.isOpen(t,h.home.plot))then return L(-175),'place'end
if a.job and not(h.job and h.job.town==t.id and Town.isOpen(t,h.job.plot))then return L(-176),'place'end
if a.week and S.weekday()==7 then return L(-177),'hours'end
local start=A.start(a)if start>=a.to and a.late then return S.T(a.late),'hours'end
if start>=a.to then return S.F(L(-178),S.clock(a.to)),'hours'end
if start+a.mins>S.DAY then return L(-179),'time'end
local cost=costOf(a,t,plot)if h.cash<cost then return S.F(L(-180),S.money(cost)),'cash'end
if h.energy<Hero.tire(a.tire,a.id=='shift'and h.job and h.job.tier==1)then return L(-181),'tired'end
if a.once and h.did[a.id..(a.tag and plot or'')]==st.day then return L(-182),'other'end
if a.test then
local no=a.test(h,t,plot,x)if no then return no,'other'end
end
end
function A.run(a,i,x)local no,kind=A.can(a,i,x)if no then return false,no,kind end
local st,h,t=S.st,S.st.hero,Hero.town()local plot=A.place(a,i)local cost=costOf(a,t,plot)st.min=A.start(a)+a.mins
if cost>0 then
local k=plot>0 and Town.at(t,plot)S.pay('hero',{t.id,k and k.pub and'gov'or'biz'},cost,a.id)end
if a.tire>0 then h.energy=h.energy-Hero.tire(a.tire,a.id=='shift'and h.job and h.job.tier==1)end
if a.fx then Hero.fx(a.fx)end
if a.once then h.did[a.id..(a.tag and plot or'')]=st.day end
local text=a.run and a.run(h,t,plot,x)or a.done and S.T(a.done)or S.T(a.name)if S.People and not h.dead and(a.meet or a.id=='shift')and plot then
local who=S.People.chance(t,a.job and h.job and h.job.plot or plot,a.meet and 30 or 8)
if who then text=text..' '..S.F(L(-183),S.People.name(who))end
end
S.note(text)return true,text
end
act('buy_food','food',{'02u','02u'},{tag='food',mins=30,cost=70,to=720,test=function(h)if h.stock>14 then return L(-185)end end,
run=function(h)h.stock=h.stock+7;return L(-186)end})act('meal','food',{'02x','02x'},{tag='meal',mins=40,cost=18,from=120,fx={food=45,mood=3},done={'02y','02y'}})
act('dine','food',{'02z','02z'},{tag='dine',mins=90,cost=60,from=360,fx={food=60,mood=10},done={'02+','02+'}})act('coffee','food',{'02-','02-'},{tag='coffee',mins=30,cost=8,from=60,fx={energy=8,mood=4},
done={'030','030'}})act('snack','food',{'031','031'},{mins=15,test=function(h)if h.stock<1 then return L(-194)end
if h.food>75 then return L(-195)end
end,run=function(h)h.stock=h.stock-1;Hero.fx({food=35});return L(-196)end})act('drink','rest',{'035','035'},{tag='drink',mins=90,cost=15,from=600,fx={mood=12,energy=-5},done={'036','036'},meet=true})
act('movie','rest',{'037','037'},{tag='movie',mins=120,cost=10,from=600,fx={mood=14},done={'038','038'}})act('show','rest',{'039','039'},{tag='show',mins=180,cost=40,from=720,fx={mood=22},
done={'03A','03A'}})act('dance','rest',{'03B','03B'},{tag='dance',mins=150,cost=6,tire=10,from=720,fx={mood=12},done={'03C','03C'},meet=true})act('read','rest',{'03D','03D'},{tag='read',mins=90,week=true,to=780,fx={mood=5},
run=function(h)if h.skill<30 then h.skill=h.skill+1 end;return L(-206)end})act('sport','rest',{'03F','03F'},{tag='sport',mins=120,cost=4,tire=15,fx={mood=8,health=1},
done={'03G','03G'}})act('walk','rest',{'03H','03H'},{tag='walk',mins=60,fx={mood=6},done={'03I','03I'}})act('pray','rest',{'03J','03J'},{tag='pray',mins=60,to=720,fx={mood=6},done={'03K','03K'},meet=true})
act('stroll','rest',{'03L','03L'},{mins=60,fx={mood=3},once=true,done={'03M','03M'}})act('wash','rest',{'03N','03N'},{tag='wash',mins=60,cost=6,from=120,fx={mood=3},
run=function(h)h.clean=100;return L(-216)end})act('doctor','care',{'03P','03P'},{tag='heal1',mins=60,cost=40,week=true,to=720,test=function(h)if h.ill and h.ill.sev==2 then return L(-218)end
if not h.ill and h.health>=Hero.top()-10 then return L(-219)end
end,run=function(h)if h.ill then h.ill=nil;Hero.fx({health=6});return L(-220)end
Hero.fx({health=10});return L(-221)end})act('ward','care',{'03U','03U'},{tag='heal2',cost=300,week=true,to=720,test=function(h)if not h.ill and h.health>=50 then return L(-223)end end,
run=function(h)h.ill=nil
for _=1,5 do
if h.dead then break end
Hero.fx({food=40,health=5});Hero.night('ward')end
return L(-224)end})act('medicine','care',{'03X','03X'},{tag='medicine',mins=20,cost=25,to=720,
test=function(h)if not h.ill then return L(-226)end
if h.ill.sev==2 then return L(-227)end
end,run=function(h)h.ill.len=h.ill.len-3;return L(-228)end})
A.NEED={100,160,240}for lv=1,3 do
act('study'..lv,'study',({{'03b','03b'},{'03c','03c'},{'03d','03d'}})[lv],{tag='study'..lv,mins=180,cost=({0,12,30})[lv],tire=15,week=true,from=660,once=true,
test=function(h)if h.edu>=lv then return L(-232)end
if h.edu<lv-1 then return S.F(L(-233),S.T(K.edu[lv]))end
end,run=function(h)local wits=Hero.q(4)if wits==0 or S.rnd(10)>math.abs(wits)then h.learnt=h.learnt+1 elseif wits>0 then h.learnt=h.learnt+2 end
if h.learnt>=A.NEED[lv]then
h.edu,h.learnt=lv,0
S.news({'03g','03g'},h.town,K.edu[lv+1])return S.F(L(-235),S.T(K.edu[lv+1]))end
return S.F(L(-236),h.learnt,A.NEED[lv])
end})end
act('put','deal',{'03j','03j'},{tag='bank',mins=20,week=true,to=660,test=function(h,t,i,x)if(x or 0)<=0 or h.cash<x then return L(-238)end end,run=function(h,t,i,x)S.pay('hero','bank',x,'deposit');return S.F(L(-239),S.money(h.bank))end})
act('take','deal',{'03m','03m'},{tag='bank',mins=20,week=true,to=660,test=function(h,t,i,x)if(x or 0)<=0 or h.bank<x then return L(-241)end end,run=function(h,t,i,x)S.pay('bank','hero',x,'deposit');return S.F(L(-242),S.money(h.bank))end})
act('paper','deal',{'03p','03p'},{tag='ads',mins=20,cost=2,once=true,run=function(h)h.paper=S.st.day//7;return L(-244)end})
act('clothes','deal',{'03r','03r'},{tag='goods',mins=40,cost=250,to=720,test=function(h)if(h.dress or 0)>60 then return L(-246)end end,run=function(h)h.dress=100;return L(-247)end})
act('letter','deal',{'03u','03u'},{tag='mail',mins=30,cost=3,week=true,to=660,test=function(h,t,i,p)if not p or not p.rel then return L(-249)end
if p.town==t.id then return L(-250)end
if not Town.has(S.st.towns[p.town],'mail')then return L(-251)end
if p.last==S.st.day then return L(-252)end
end,run=function(h,t,i,p)p.rel=S.clamp(p.rel+3,0,100);p.last=S.st.day;return S.F(L(-253),S.People.name(p))end})
act('shift','work',{'03+','03+'},{job=true,mins=480,tire=45,to=181,once=true,late={'03-','03-'},test=function(h)if S.weekday()==7 then return L(-256)end
if h.ill then return L(-257)end
if h.clean<10 then return L(-258)end
end,run=function(h,t)local job=h.job
local k=Town.at(t,job.plot)job.due=job.due+Hero.pay(t,job.tier)//6
h.did.shift=S.st.day
h.shifts=h.shifts+1
if h.skill<K.tier[job.tier].top and h.mood>=15 and h.shifts%((8-Hero.q(3))*job.tier)==0 then h.skill=h.skill+1 end
Hero.fx({food=-10,mood=-2,clean=-5})if k.risk and S.rnd(10000)<=k.risk*2 then
Hero.fx({health=-25},'work')S.news({'043','043'},h.town)return L(-260)
end
return S.F(L(-261),S.money(job.due))end})A.ODD=45
act('odd','work',{'046','046'},{tag='odd',mins=240,tire=30,to=540,once=true,test=function(h,t,i)
local k=Town.at(t,i)if k.season and S.winter()then return L(-263)end
if S.hash(S.st.seed,S.st.day,t.id*1000+i,31)%100>=60 then return L(-264)end
end,run=function(h,t,i)local k=Town.at(t,i)S.pay({t.id,k.pub and'gov'or'biz'},'hero',A.ODD,'wages')Hero.fx({food=-6,clean=-5})return S.F(L(-265),S.money(A.ODD))end})act('apply','work',{'04A','04A'},{mins=60,week=true,to=660,
test=function(h,t,i,x)local open
for _,v in ipairs(Hero.vacancies(t))do if v.plot==x.plot and v.tier==x.tier then open=true end end
if not open then return L(-267)end
if h.job and h.job.town==t.id and h.job.plot==x.plot and h.job.tier==x.tier then return L(-268)end
if h.tried[x.plot*10+x.tier]then return L(-269)end
return Hero.unfit(x.tier)end,run=function(h,t,i,x)local w,_,j=Town.labour(t)local chance=(j>w and 90 or 55)-(x.tier-1)*15+h.skill//3-(h.clean<30 and 30 or 0)+((h.dress or 0)>50 and 15 or 0)+Hero.q(5)*4+Hero.q(6)*2-Hero.marked()+(h.hasRec and 10 or 0)
if S.rnd(100)>chance then
h.tried[x.plot*10+x.tier]=true
return L(-270)end
if h.job then Hero.lose({'04F','04F'})end
Hero.hire(t,x.plot,x.tier)return S.F(L(-272),
S.T(Town.at(t,x.plot).name),S.T(K.tier[x.tier].name),S.money(Hero.pay(t,x.tier)))end})act('raise','work',{'04H','04H'},{job=true,mins=30,week=true,to=660,test=function(h,t)local job=h.job
local k=Town.at(t,job.plot)local nxt
for c in k.tiers:gmatch('%d')do if tonumber(c)>job.tier and not nxt then nxt=tonumber(c)end end
if not nxt then return L(-274)end
if S.st.day-job.asked<28 and job.asked>0 then return L(-275)end
return Hero.unfit(nxt)end,run=function(h,t)local job=h.job
local k=Town.at(t,job.plot)local nxt
for c in k.tiers:gmatch('%d')do if tonumber(c)>job.tier and not nxt then nxt=tonumber(c)end end
job.asked=S.st.day
if S.rnd(100)>25+(h.skill-K.tier[nxt].skill)then return L(-276)end
job.tier=nxt
return S.F(L(-277),S.T(K.tier[nxt].name),S.money(Hero.pay(t,nxt)))end})act('quit','work',{'04M','04M'},{job=true,run=function()Hero.lose({'04N','04N'});return L(-279)end})
act('rent','home',{'04O','04O'},{mins=60,cost=function(t,i)return 0 end,test=function(h,t,i,x)if not(x and Town.isOpen(t,x))then return L(-281)end
local k=Town.at(t,x)if not Town.roomAt(t,x)then return L(-282)end
if h.home and h.home.town==t.id and h.home.plot==x then return L(-283)end
if h.cash<Town.rent(t,k,x)then return S.F(L(-284),S.money(Town.rent(t,k,x)))end
if h.home and h.home.own then return L(-285)end
end,run=function(h,t,i,x)local k=Town.at(t,x)S.pay('hero',{t.id,'biz'},Town.rent(t,k,x),'rent')h.home={town=t.id,plot=x,rent=true,owe=0}return S.F(L(-286),S.T(k.name),S.money(Town.rent(t,k,x)))
end})A.PRICE=function(k)return K.cost(k)//(k.cap>8 and 8 or 1)end
act('buy_home','home',{'04V','04V'},{mins=120,week=true,to=660,test=function(h,t,i,x)if not(x and Town.isOpen(t,x))then return L(-281)end
local k,p=Town.at(t,x)if k.cap==0 or k.cap>8 then return L(-288)end
if Town.numOf(p)>0 then return L(-289)end
if Town.ownerOf(p)==2 then return L(-290)end
if h.cash<Town.price(t,x)then return S.F(L(-291),S.money(Town.price(t,x)))end
end,run=function(h,t,i,x)local k,p=Town.at(t,x)S.pay('hero',{t.id,'biz'},Town.price(t,x),'house')t.plots[x]=p|2<<16
Town.touch(t)h.home={town=t.id,plot=x,own=true}
return S.F(L(-292),S.T(k.name))end})act('sell_home','home',{'04b','04b'},{home=true,mins=120,week=true,to=660,test=function(h)if not h.home.own then return L(-294)end end,
run=function(h,t)local k,p=Town.at(t,h.home.plot)local sum=Town.price(t,h.home.plot)*4//5
S.pay({t.id,'biz'},'hero',sum,'house')t.plots[h.home.plot]=p&~(3<<16)Town.touch(t)h.home=nil
return S.F(L(-295),S.money(sum))
end})act('leave_home','home',{'04e','04e'},{test=function(h)if not h.home then return L(-297)end
if h.home.own then return L(-298)end end,run=function(h)h.home=nil;return L(-299)end})
function A.ownHome(t)local h=S.st.hero
for i=1,#t.plots do
local k,p=Town.at(t,i)if k and k.cap>0 and Town.ownerOf(p)==2 and not(h.home and h.home.town==t.id and h.home.plot==i)then return i,Town.isOpen(t,i)end
end
end
local function site(t,x)local id,at=x,nil
if type(x)=='table'then id,at=x[1],x[2]end
return K.list[K.by[id]or 0],at
end
act('build_home','home',{'04i','04i'},{tag='office',mins=120,week=true,to=660,test=function(h,t,i,x)local k,at=site(t,x)if not k or k.cap==0 or k.cap>8 then return L(-301)end
if h.home and h.home.own or A.ownHome(t)then return L(-302)end
if at then
local p=t.plots[at]if not p or not(p==0 or Town.condOf(p)==0 and Town.ownerOf(p)~=1)then return L(-303)end
elseif Town.scan(t).free==0 then return L(-304)end
local sum=K.cost(k)+Town.land(t)if h.cash<sum then return S.F(L(-305),S.money(sum))end
end,run=function(h,t,i,x)local k,at=site(t,x)S.pay('hero',{t.id,'gov'},Town.land(t),'land')S.pay('hero',{t.id,'biz'},K.cost(k),'build')Town.build(t,K.by[k.id],false,2,at)return S.F(L(-306),K.weeks(k))
end})act('buy','own',{'04p','04p'},{mins=120,week=true,to=660,test=function(h,t,i,x)local k,p=Town.at(t,x or 0)if not k then return L(-308)end
local own=Town.ownerOf(p)if own==2 then return L(-309)end
if own==1 then return L(-310)end
if Town.condOf(p)==0 then return L(-311)end
if Town.stageOf(p)==1 then return L(-312)end
if h.cash<Town.price(t,x)then return S.F(L(-313),S.money(Town.price(t,x)))end
end,run=function(h,t,i,x)local k,p=Town.at(t,x)S.pay('hero',{t.id,k.cap>0 and'folk'or'biz'},Town.price(t,x),'house')t.plots[x]=p|2<<16
Town.touch(t)
return S.F(L(-314),S.T(k.name))end})act('sell','own',{'04x','04x'},{mins=120,week=true,to=660,
test=function(h,t,i,x)local k,p=Town.at(t,x or 0)if not k or Town.ownerOf(p)~=2 then return L(-316)end
if h.home and h.home.town==t.id and h.home.plot==x then return L(-317)end
end,run=function(h,t,i,x)local sum=Town.price(t,x)*4//5
S.pay({t.id,'biz'},'hero',sum,'house')t.plots[x]=t.plots[x]&~(3<<16)Town.touch(t)return S.F(L(-318),S.money(sum))end})act('repair','own',{'04-','04-'},{mins=60,week=true,to=660,
test=function(h,t,i,x)local k,p=Town.at(t,x or 0)if not k or Town.ownerOf(p)~=2 then return L(-320)end
if Town.condOf(p)==0 then return L(-321)end
if Town.condOf(p)>=10 then return L(-322)end
if h.cash<Town.fix(t,x)then return S.F(L(-323),S.money(Town.fix(t,x)))end
end,run=function(h,t,i,x)local k,p=Town.at(t,x)S.pay('hero',{t.id,'biz'},Town.fix(t,x),'repair')
local cond=Town.condOf(p)+1
p=Town.setCond(p,cond)local opened=Town.stageOf(p)==2 and cond>=3
if opened then p=p&~(3<<6)&~(255<<8)end
t.plots[x]=p
Town.touch(t)return S.F(opened and L(-324)or L(-325),cond)
end})act('move_in','home',{'056','056'},{mins=60,test=function(h,t)local i,open=A.ownHome(t)if not i then return L(-327)end
if not open then return L(-328)end
end,run=function(h,t)h.home={town=t.id,plot=(A.ownHome(t)),own=true};return L(-329)end})act('sleep_home','sleep',{'05A','05A'},{home=true,run=function()Hero.night('home');return L(-331)end})
act('sleep_inn','sleep',{'05C','05C'},{tag='bed',cost=20,run=function()Hero.night('inn');return L(-333)end})act('sleep_out','sleep',{'05E','05E'},{run=function()Hero.night('street');return L(-335)end})
act('go','road',{'05G','05G'},{test=function(h,t,i,x)local road
for _,r in ipairs(W.roadsOf(t.id))do if r[1]==x.to or r[2]==x.to then road=r end end
if not road then return L(-337)end
local mins,fare,tire=W.leg(road,x.mode)
if not mins then return L(-338)end
if S.st.min+mins>S.DAY then return L(-339)end
if h.cash<fare then return S.F(L(-180),S.money(fare))end
tire=Hero.tire(tire,not x.mode.tag)if h.energy<tire then return L(-340)end
end,run=function(h,t,i,x)local road
for _,r in ipairs(W.roadsOf(t.id))do if r[1]==x.to or r[2]==x.to then road=r end end
local mins,fare,tire=W.leg(road,x.mode)
S.st.min=S.st.min+mins
if fare>0 then S.pay('hero',x.mode.tag and{t.id,'gov'}or{t.id,'folk'},fare,'fare')end
h.energy=h.energy-Hero.tire(tire,not x.mode.tag)Hero.fx({food=-mins//40})h.town=x.to
h.seen[x.to]=true
return S.F(L(-341),Town.name(S.st.towns[x.to]),S.span(mins))
end})end
do
local S=Sim
local L,K,W,Town,Hero,A=S.L,S.K,S.W,S.Town,S.Hero,S.A
local P={}S.People=P
local MEN={{'05M','05M'},{'05N','05N'},{'05O','05O'},{'05P','05P'},{'05Q','05Q'},{'05R','05R'},{'05S','05S'},{'05T','05T'},{'05U','05U'},{'05V','05V'},{'05W','05W'},{'05X','05X'}}
local WOMEN={{'05Y','05Y'},{'05Z','05Z'},{'05a','05a'},{'05b','05b'},{'05c','05c'},{'05d','05d'},{'05e','05e'},{'05f','05f'},{'05g','05g'},{'05h','05h'},{'05i','05i'},{'05j','05j'}}local FAMILY={{'05k','05k'},{'05l','05l'},{'05m','05m'},{'05n','05n'},{'05o','05o'},{'05p','05p'},
{'05q','05q'},{'05r','05r'},{'05s','05s'},{'05t','05t'},{'05u','05u'},{'05v','05v'},{'05w','05w'},{'05x','05x'},{'05y','05y'},{'05z','05z'}}function P.name(p)if p.name then return S.T(p.name)end return S.T((p.f and WOMEN or MEN)[p.n])..' '..S.T(FAMILY[p.s])end
function P.pairs(p)if p.name then return p.name,{'',''}end return(p.f and WOMEN or MEN)[p.n],FAMILY[p.s]end
function P.MAX()return 12 end
local function somePlot(t,r,home)local list={}for i=1,#t.plots do
if Town.isOpen(t,i)then
local k,p=Town.at(t,i)if home and k.cap>0 and Town.numOf(p)>0 or not home and k.jobs>0 then list[#list+1]=i end
end
end
return#list>0 and list[r%#list+1]or 0
end
function P.chance(t,i,odds)local h=S.st.hero
if S.rnd(100)>odds or not Town.isOpen(t,i)then return end
local k,p=Town.at(t,i)if k.cap>0 and Town.numOf(p)==0 or k.cap==0 and Town.staff(t,i)==0 and k.jobs==0 then return end
local r=S.rnd(100000)local who={f=r%2==0,n=r//2%12+1,s=r//24%#FAMILY+1,age=17+r//400%45,town=t.id,rel=10,met=S.st.day,lent=0}for _,q in ipairs(h.pp)do if q.n==who.n and q.s==who.s and q.f==who.f then return end end
if k.cap>0 then who.home,who.work=i,somePlot(t,r,false)
else who.work,who.home=(k.jobs>0 and Town.staff(t,i)>0)and i or somePlot(t,r,false),somePlot(t,r,true)end
if#h.pp>=P.MAX()then
local low=1
for n,q in ipairs(h.pp)do if q.rel<h.pp[low].rel then low=n end end
if h.pp[low].rel>who.rel or h.pp[low].lent>0 or h.pp[low].kin then return end
table.remove(h.pp,low)end
h.pp[#h.pp+1]=who
return who
end
function P.about(p)local t=S.st.towns[p.town]local out={(p.kin==1 and L(-382)or p.kin==2 and L(-383)or'')..S.F(L(-384),p.age,Town.name(t))}
out[#out+1]=p.work>0 and S.F(L(-385),S.T(Town.at(t,p.work).name))or L(-386)out[#out+1]=p.home>0 and S.F(L(-387),S.T(Town.at(t,p.home).name))or L(-388)
if p.lent>0 then out[#out+1]=S.F(L(-389),S.money(p.lent))end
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
Town.touch(t)S.news({'066','066'},t.id)else
home.rent,home.owe=true,0
S.news({'067','067'},t.id)
end
end
function P.closed(t,i)for _,p in ipairs(S.st.hero.pp)do
if p.town==t.id then
if p.work==i then
p.work=0
S.news({'068','068'},0,P.pairs(p))end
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
S.news({'069','069'},0,P.pairs(p))table.remove(h.pp,n)orphan(h)elseif p.work==0 and p.age<60 and not p.kin then
local w,_,j=Town.labour(t)if j>=w then p.work=somePlot(t,p.n*7+st.day,false)else
local best,room
for id,q in ipairs(st.towns)do
local qw,_,qj=Town.labour(q)if id~=p.town and qj-qw>(room or 0)then best,room=id,qj-qw end
end
if best then
S.news({'06A','06A'},0,Town.pair(st.towns[best]),P.pairs(p))
p.town=best
p.work,p.home=somePlot(st.towns[best],p.n,false),somePlot(st.towns[best],p.s,true)end
end
end
end
end
local function here(h,t,i,p)if not p or p.town~=t.id then return L(-395)end
end
A.CATS[#A.CATS+1]=nil
local act=function(id,name,t)t.id,t.cat,t.name=id,'people',name
t.mins,t.cost,t.tire,t.from,t.to=t.mins or 0,t.cost or 0,t.tire or 0,t.from or 0,t.to or S.DAY+1
A.list[#A.list+1]=t;A.by[id]=t
end
local function warm(p,d)if d>0 then
d=math.max(1,d+Hero.q(5))local h=S.st.hero
local tr=h.traits
if tr and((tr.deaf and not(h.things and h.things[16]))or(tr.foreign and h.shifts<156))then d=math.max(1,d*6//10)end
end
p.rel=S.clamp(p.rel+d,0,100);p.last=S.st.day end
act('talk',{'06C','06C'},{mins=45,fx={mood=4},
test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.last==S.st.day then return L(-397)end
end,run=function(h,t,i,p)warm(p,4);return S.F(L(-398),P.name(p))end})
act('treat',{'06F','06F'},{tag='drink',mins=120,cost=30,from=600,fx={mood=14,energy=-5},test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.last==S.st.day then return L(-397)end
end,run=function(h,t,i,p)warm(p,10);return S.F(L(-400),P.name(p))end})act('stay',{'06H','06H'},{test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.home==0 or not Town.isOpen(t,p.home)then return L(-402)end
if p.rel<40 then return L(-403)end
end,run=function(h,t,i,p)warm(p,-4);Hero.night('friend');return S.F(L(-404),P.name(p))end})act('tip',{'06L','06L'},{mins=20,
test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.work==0 or not Town.isOpen(t,p.work)then return L(-406)end
if p.rel<30 then return L(-403)end
end,run=function(h,t,i,p)local k=Town.at(t,p.work)for _,v in ipairs(Hero.vacancies(t))do
if v.plot==p.work and not Hero.unfit(v.tier)then
h.tried[v.plot*10+v.tier]=nil
return S.F(L(-407),S.T(k.name),S.T(K.tier[v.tier].name))
end
end
return S.F(L(-408),S.T(k.name))end})act('borrow',{'06P','06P'},{mins=20,test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.lent>0 then return L(-410)end
if p.rel<60 then return L(-411)end
if p.work==0 then return L(-412)end
end,run=function(h,t,i,p)S.pay({t.id,'folk'},'hero',200,'loan');p.lent,p.lentDay=200,S.st.day
return S.F(L(-413),P.name(p))end})act('repay',{'06U','06U'},{mins=20,test=function(h,t,i,p)local no=here(h,t,i,p)if no then return no end
if p.lent==0 then return L(-415)end
if h.cash<p.lent then return L(-416)end
end,run=function(h,t,i,p)S.pay('hero',{t.id,'folk'},p.lent,'loan');p.lent=0;warm(p,5)return L(-417)end})end
do
local S=Sim
local L,A,Hero,Town=S.L,S.A,S.Hero,S.Town
local D={}S.Day=D
local function try(id,i,x)return(A.run(A.by[id],i,x))end
function D.one()local st,h=S.st,S.st.hero
local t=Hero.town()if h.job and h.job.town==t.id and not h.ill and S.weekday()<=6 then try('shift')end
if h.stock<3 then try('buy_food')end
if h.food<40 and h.stock==0 then if not try('meal')then try('snack')end end
if h.clean<30 then try('wash')end
if h.dead then return end
if not try('sleep_home')then
local done=false
for _,p in ipairs(h.pp)do if not done and try('stay',nil,p)then done=true end end
if not done and not try('sleep_inn')then try('sleep_out')end
end
end
local function alarm(h,was)
if h.dead then return''end
if h.ill and not was.ill then return L(-418)end
if was.job and not h.job then return L(-419)end
if was.home and not h.home then return L(-420)end
if h.food<=0 then return L(-421)end
if h.health<40 and was.health>=40 then return L(-422)end
end
function D.live(n)local st,h=S.st,S.st.hero
if not h or h.dead then return end
local cash,day=h.cash+h.bank,st.day
local stop
for _=1,n do
local was={ill=h.ill,job=h.job,home=h.home,health=h.health}D.one()stop=alarm(h,was)if stop then break end
end
if h.dead then S.forget();S.U.home('dead');return end
S.save()local diff=h.cash+h.bank-cash
local days=st.day-day
S.note((stop and stop..' 'or'')..S.F(L(-423),days,(diff>=0 and'+'or'')..S.money(diff)))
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
Face.PARTS={{{'06e','06e'},8},{{'06f','06f'},16},{{'06g','06g'},3},{{'06h','06h'},6},{{'06i','06i'},6},
{{'06j','06j'},6},{{'06k','06k'},6},{{'06l','06l'},9},{{'06m','06m'},9},{{'06n','06n'},13},{{'06o','06o'},7},{{'06p','06p'},6},}local S,list=1,nil
local big=true
local sin,cos=math.sin,math.cos
local function smooth(p,open)
local n,out=#p/2,{}local function at(i)if open then i=max(1,min(n,i))else i=(i-1)%n+1 end;return p[i*2-1],p[i*2]end
local k=n>18 and 2 or n>12 and 3 or 4
for i=1,open and n-1 or n do
local ax,ay=at(i-1);local bx,by=at(i);local cx,cy=at(i+1);local dx,dy=at(i+2)for q=0,k-1 do
local t=q/k;local t2,t3=t*t,t*t*t
out[#out+1]=0.5*(2*bx+(cx-ax)*t+(2*ax-5*bx+4*cx-dx)*t2+(3*bx-ax-3*cx+dx)*t3)out[#out+1]=0.5*(2*by+(cy-ay)*t+(2*ay-5*by+4*cy-dy)*t2+(3*by-ay-3*cy+dy)*t3)end
end
if open then out[#out+1],out[#out+2]=p[n*2-1],p[n*2]else out[#out+1],out[#out+2]=out[1],out[2]end
return out
end
local function put(t)if#t>=4 then list[#list+1]=t end end
local function stroke(q,fat)for k=0,fat or 1 do
local t={}for i=1,min(#q,120),2 do t[i]=round(q[i]*S)+(k==1 and 1 or k==3 and-1 or 0);t[i+1]=round(q[i+1]*S)+(k==2 and 1 or 0)end
put(t)end
end
local function strokes(l,fat)for _,p in ipairs(l)do stroke(p,fat)end end
local function rows(q,gap,cuts,turn)local ca,sa=cos(turn or 0),sin(turn or 0)local p,y0,y1={},1e9,-1e9
for i=1,#q,2 do local x,y=q[i]*S,q[i+1]*S;p[i],p[i+1]=x*ca+y*sa,y*ca-x*sa;y0,y1=min(y0,p[i+1]),max(y1,p[i+1])end
local open={}local function out(c)if#c.p>(big and 2 or 4)or#c.p==4 and math.abs(c.p[3]-c.p[1])>2 then put(c.p)end end
local function add(c,x,y)if turn then x,y=round(x*ca-y*sa),round(x*sa+y*ca)end;c.p[#c.p+1]=x;c.p[#c.p+1]=y end
for y=fl(y0),fl(y1),gap do
local v,xs=y+0.5,{}for i=1,#p-3,2 do local b,d=p[i+1],p[i+3];if(b<=v)~=(d<=v)then xs[#xs+1]=p[i]+(v-b)/(d-b)*(p[i+2]-p[i])end end
table.sort(xs)local spans={}for i=1,#xs-1,2 do
local a,b=round(xs[i]),round(xs[i+1])-1
if cuts then
local h={}for _,c in ipairs(cuts)do for e=1,#c-3,2 do local m,n=c[e+1]*S,c[e+3]*S;if(m<=v)~=(n<=v)then h[#h+1]=round((c[e]+(v/S-c[e+1])/(c[e+3]-c[e+1])*(c[e+2]-c[e]))*S)end end end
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
if gap>1 or e~=c.x then add(c,e,y)end;add(c,f,y)c.a,c.b,c.x=s[1],s[2],f;now[#now+1]=c
end
for _,o in ipairs(open)do out(o)end
open=now
end
for _,o in ipairs(open)do out(o)end
end
local function ink(q,cuts)rows(q,1,cuts)end
local function hatch(q,turn,gap)if big then rows(q,gap or 3,nil,turn or 0.8)end end
local function white(q,from)local y0,y1=1e9,-1e9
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
l[k]=string.char(table.unpack(b))
end
list=nil
cache[key]=l;order[#order+1]=key
if#order>8 then cache[table.remove(order,1)]=nil end
end
x,y=round(x),round(y)for _,p in ipairs(l)do
local w=p:byte(1)if w>0 then local a,b,c=p:byte(2,4);V.cut(x+a-40,y+b-40,c-40,w)else
local t,o={p:byte(2,-1)},y+V.oy-40
for i=1,#t,2 do t[i],t[i+1]=t[i]+x-40,t[i+1]+o end
V.g:polyline(t)end
end
end
function Face.forget()cache,order={},{}end
Face.hash=hash
Face.dice=V.rollHero
function Face.seed(n)free=n%2147483647+1 end
function Face.hero(g,x,y,scale,h,mood)h=h or Sim.st.hero
Face.draw(g,x,y,scale,h.look,h.age or Sim.Hero.age(),mood)
end
function Face.who(g,x,y,scale,p,mood)if not p.look then p.look=Face.random(p.f and 2 or 1,(p.n or 1)*977+(p.s or 1)*131+(p.f and 7 or 0))end
Face.draw(g,x,y,scale,p.look,p.age or 30,mood)end
end
do
local S=Sim
local L=S.L
local U={stack={},hits={},page=1,pages=1,screens={},heavy={}}
S.U=U
local W,H,PAD,TOP,DOCK=480,800,16,86,706
local BOT=700
local fonts={}local function font(n)local f=fonts[n]if not f then
local F=ctx and ctx.fonts
local ok,v=pcall(function()return F:size(n)end)f=ok and v or F and F.small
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
local function box(x,y,w,h)g:rect(x,y,w,h)end
local function fill(x,y,w,h)g:rect(x,y,w,h,{fill=true})end
U.fill=fill
function U.round(x,y,w,h,r)r=r or 8
if r*2>h then r=h//2 end
local q=r*3//10
g:polyline({x+r,y,x+w-r,y,x+w-q,y+q,x+w,y+r,x+w,y+h-r,x+w-q,y+h-q,x+w-r,y+h,x+r,y+h,x+q,y+h-q,x,y+h-r,x,y+r,x+q,y+q,x+r,y})end
local function foot(x,y,w,h,r)r=r or 8
g:polyline({x+r-2,y+h+1,x+w-r+2,y+h+1,x+w-r,y+h+2,x+r,y+h+2})end
function U.paper(x,y,w,h)g:rect(x,y,w,h,{fill=true,color=0})end
local wrapped={}local function wrap(s,n,w)local key=n..':'..w..':'..s
local out=wrapped[key]if out then return out end
out={}for para in(s..'\n'):gmatch('(.-)\n')do
local line=''for word in para:gmatch('%S+')do
local try=line==''and word or line..' '..word
if line~=''and width(try,n)>w then out[#out+1]=line;line=word else line=try end
end
out[#out+1]=line
end
wrapped[key]=out
return out
end
U.wrap=wrap
U.TIGHT=3000
function U.lean(name)if collectgarbage('count')<U.TIGHT then return end
collectgarbage()if collectgarbage('count')<U.TIGHT-150 then return end
if name~='map'and S.Map then S.Map.forget()end
if name~='place'and S.TownArt then S.TownArt.forget()end
collectgarbage()end
function U.go(name,arg)U.stack[#U.stack+1]={name,arg};U.page=1;wrapped={};U.lean(name)end
function U.back()if#U.stack>1 then U.stack[#U.stack]=nil;U.page=1;wrapped={};U.lean(U.stack[#U.stack][1]);return true end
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
b.lines=wrap(tostring(b[3]or''),20,W-2*PAD-170)return#b.lines*26+2
elseif kind=='bar'then return 28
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
text(PAD,y,b[2],20)for i,line in ipairs(b.lines)do text(PAD+170,y+(i-1)*26,line,20)end
elseif kind=='bar'then
local v=S.clamp(b[3],0,100)text(PAD,y,b[2],20)U.round(PAD+170,y+5,222,16,5)if v>0 then fill(PAD+173,y+8,math.max(2,v*216//100),10)end
text(PAD+402,y,tostring(b[4]or b[3]),20)elseif kind=='b'then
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
local function mid(x,w,y,s,n,heavy)local tx=x+(w-width(s,n))//2;if heavy then bold(tx,y,s,n)else text(tx,y,s,n)end end
U.mid=mid
function U.btn(x,y,w,h,label,fn,heavy,on)U.round(x,y,w,h)
if on then fill(x+8,y+h-5,w-16,3)else foot(x,y,w,h)end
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
local TABS={{'map',{'06q','06q'}},{'place',{'06r','06r'}},{'hero',{'06s','06s'}},{'deals',{'06t','06t'}},{'journal',{'06u','06u'}}}local WD={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}
U.bare={start=true,new=true,gen=true,dead=true}U.plain={}U.dealsMore,U.spotMore,U.personMore={},{},{}local function frame()local st=S.st
local h=st and st.hero
local top=U.stack[#U.stack]if U.plain[top[1]]then return end
if not h or U.bare[top[1]]then
bold(PAD,8,'Life17',20)
g:line(0,38,W,38)if#U.stack>1 then
U.btn(PAD,738,140,48,L(-441),function()U.back()end)end
return
end
bold(8,7,S.clock(),20)bold(78,7,S.money(h.cash),20)local x=W-8
for _,v in ipairs{{L(-442),h.mood},{L(-443),h.food},{L(-444),h.energy},{L(-445),h.health}}do
local s=v[1]..' '..v[2]x=x-width(s,17)text(x,9,s,17)x=x-12
end
g:line(0,34,W,34);g:line(0,35,W,35)local deep=#U.stack>1
if deep then
chevron(22,57,true)hit(0,36,60,44,function()U.back()end)else
for k=0,2 do fill(14,47+k*9,32,4)end
hit(0,36,60,44,function()U.go('menu')end)
end
fill(60,36,2,44)bold(70,39,S.T(WD[S.weekday()]),17)text(70,58,string.format('%02d.%02d.%d',st.day%28+1,S.month(),S.year()),16)fill(198,36,2,44)local job=h.job
local line1=job and S.T(S.K.tier[job.tier].name)or L(-446)line1=S.cap(line1)
local line2=S.Town.name(S.Hero.town())if width(line1,17)>138 then line1=wrap(line1,17,138)[1]end
bold(208,39,line1,17);text(208,58,line2,16)hit(200,36,150,44,function()U.home('deals');U.go('work')end)for i=1,2 do
local bx=352+(i-1)*64
fill(bx,36,2,44)
for k=1,i do play(bx+33-i*7+(k-1)*13,41,14)end
mid(bx,64,59,i==1 and L(-447)or L(-448),16,true)hit(bx,36,64,44,function()S.Day.live(i==1 and 1 or 7)end)end
g:line(0,80,W,80);g:line(0,81,W,81)g:line(0,DOCK-1,W,DOCK-1)local root=U.stack[1][1]
for i,tab in ipairs(TABS)do
local bx=(i-1)*96
local on=root==tab[1]if on then fill(bx+8,DOCK,80,6)end
S.Map.pic(g,tab[1],bx+48,743)mid(bx,96,774,S.T(tab[2]),16,on)hit(bx,DOCK,96,94,function()U.home(tab[1])end)end
if U.pages>1 then
local y,bw=656,150
U.round(PAD,y,bw,42);chevron(PAD+22,y+21,true);mid(PAD+20,bw-20,y+10,L(-449),20)
hit(PAD,y,bw,42,function()U.page=(U.page-2)%U.pages+1 end)mid(0,W,y+10,U.page..' / '..U.pages,20)U.round(W-PAD-bw,y,bw,42);foot(W-PAD-bw,y,bw,42);chevron(W-PAD-22,y+21);mid(W-PAD-bw,bw-20,y+10,L(-450),20)hit(W-PAD-bw,y,bw,42,function()U.page=U.page%U.pages+1 end)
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
local blocks=U.screens[top[1]](top[2])or{}if S.said and not(blocks[1]and blocks[1][1]=='img')then table.insert(blocks,2,{'note',S.said})end
local bare=not(S.st and S.st.hero)or U.bare[top[1]]local pages=split(blocks,bare and 730 or 700)if#pages>1 and not bare then pages=split(blocks,650)end
U.pages=#pages
if U.page>U.pages then U.page=U.pages end
if bare and U.pages>1 then
local more=U.page<U.pages and L(-450)or L(-451)U.btn(W-PAD-140,738,140,48,more,function()U.page=U.page%U.pages+1 end,true)end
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
function U.swipe(u,v)local far=math.abs(u)+math.abs(v)
local top=U.stack[#U.stack]if far>30 and top and top[1]=='map'and S.Map and not S.Map.big then S.said=nil;S.Map.swipe(u,v);return true end
if far>90 and U.pages>1 then
local d=(math.abs(u)>math.abs(v)and u or v)<0 and 1 or-1
U.page=S.clamp(U.page+d,1,U.pages)return true
end
return false
end
function U.key(k)if k=='back'then return U.back()end
local top=U.stack[#U.stack]if top and top[1]=='map'and S.Map and not S.Map.big then
local d=({left={-1,0},right={1,0},up={0,-1},down={0,1}})[k]if d then S.Map.move(d[1],d[2]);return true end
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
mask={}for k=0,(y1-y0+1)*WORDS do mask[k]=0 end
black={}for k=0,(y1-y0+1)*WORDS do black[k]=0 end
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
function Iso.show(g,out)
for k=1,#out do
local p=out[k]if#p>=4 then g:polyline(p)elseif#p==2 then g:line(p[1],p[2],p[1],p[2])end
end
end
function Iso.tidy(reach)reach=reach or 18
local CELL=13
local src,n={},0
for _,p in ipairs(Iso.out)do
local len=0
for k=1,#p-3,2 do
local a,b=p[k+2]-p[k],p[k+3]-p[k+1]
if a<0 then a=-a end;if b<0 then b=-b end
len=len+(a>b and a or b);if len>=3 then break end
end
if len>=3 then n=n+1;src[n]=p end
end
Iso.out={};mask={}local grid,done={},{}local function put(x,y,v)local key=(y//CELL)*64+x//CELL;local c=grid[key];if not c then c={};grid[key]=c end;c[#c+1]=v end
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
if done[k]then c[j]=c[#c];c[#c]=nil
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
if not done[s]then
cur={};keep[#keep+1]=cur
local v=s
while v do
local k=v<0 and-v or v
local p=src[k]done[k]=true;src[k]=false
if v>0 then
if#cur+#p<=112 then
local n,from=#cur,1
if n>0 and cur[n-1]==p[1]and cur[n]==p[2]then from=3 end
table.move(p,from,#p,n+1,cur)
else for j=1,#p,2 do add(p[j],p[j+1])end end
else for j=#p-1,1,-2 do add(p[j],p[j+1])end end
walked=walked+1;if walked%25==0 then V.pause(8)end
v=nearest(cur[#cur-1],cur[#cur])end
while tight<#keep do tight=tight+1;keep[tight]={table.unpack(keep[tight])}end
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
local function dwelling(s,c,class,year)if class>=3 and year>=1958 and s%5==0 then slab(0.2,0.24,0.8,0.56,54,8,7);tree(0.84,0.8,12);tree(0.5,0.86,13);return 56
elseif class>=3 and s%5<=1 or class==2 and s%6==0 then
slab(0.14,0.2,0.84,0.5,32,4,8);tree(0.3,0.76,13);tree(0.62,0.8,14);Iso.car(0.5,0.95,true);return 36
elseif class>=2 and s%5==2 then
for k=2,0,-1 do cottage(0.12+k*0.25,0.22,0.23,0.4,16,10,'v',2)end
tree(0.36,0.84,10);tree(0.74,0.86,11);return 30
elseif s%5==3 then
tree(0.84,0.72,15);cottage(0.16,0.2,0.5,0.42,13,11,s%2==0 and'u'or'v',3);beds(0.14,0.72,0.56,0.9,7);return 30
elseif s%5==4 then
cottage(0.52,0.5,0.34,0.32,9,9,'u',2);cottage(0.14,0.16,0.34,0.34,10,9,'v',1);tree(0.8,0.26,14);tree(0.24,0.78,12);return 28
end
tree(0.18,0.8,13);cottage(0.28,0.24,0.5,0.4,12,11,'u',3);fence(0.1,0.12,0.92,0.92);return 28
end
local function wood(s,thin)
local list={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for k,c in ipairs(list)do if not(thin and(k+s)%2==0 or Iso.lod>0 and k%3==2)then tree(c[1],c[2],15+(s*7+k*5)%7,(s+k*3)%5<3)end end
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
local function barn()gable(0.1,0.16,0.88,0.7,15,10,'u',4);line({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});walls(0.1,0.16,0.88,0.7,0,15,{});return 30 end
local function heap(u,v,r)local x,y=P(u,v,0)local t={x-r,y,x-r*0.6,y-r*0.5,x-r*0.3,y-r*0.45,x,y-r*0.8,x+r*0.3,y-r*0.55,x+r*0.7,y-r*0.4,x+r,y,x-r,y}Iso.path(t);for k=0,4 do local a=x-r*0.6+k*r*0.3;Iso.path({a,y-2-k%3*2,a+4,y-4-k%2*2,a+3,y-1})end
Iso.mark(t)
end
local DRAW={hut=function(s,_,_,_,v)if v==2 then tree(0.84,0.72,15,true);cottage(0.16,0.2,0.44,0.4,11,10,'v',2);beds(0.14,0.72,0.56,0.9,6);beds(0.66,0.14,0.92,0.5,4);return 28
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
local rows={c.key,table.concat(c.tall,',')}for k=1,#c.out do rows[#rows+1]=table.concat(c.out[k],',')end
pcall(function()ctx.storage:write(file(t,d),table.concat(rows,'\n'))end)end
local function kept(t,d,key)if not(ctx and ctx.storage)then return end
local ok,s=pcall(function()return ctx.storage:read(file(t,d))end)
if not ok or type(s)~='string'or s:sub(1,#key+1)~=key..'\n'then return end
local c,n={key=key,out={},tall={}},0
for row in s:gmatch('[^\n]+',#key+2)do
n=n+1
local p=n==1 and c.tall or{}local k=0
for v in row:gmatch('-?%d+')do k=k+1;p[k]=math.tointeger(tonumber(v))end
if n>1 then c.out[n-1]=p end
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
local V={pause=function()end}function V.cut(x,y,w,h)rec[#rec+1]={x,y,w,h,r=0}end
function V.ink(x,y,w,h)rec[#rec+1]={x,y,w,h,r=1}end
function V.box(x,y,w,h)rec[#rec+1]={x,y,w,h,r=3}end
local function label(x,y,s,size)rec[#rec+1]={x,y,s,size,r=2}end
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
rec[#rec+1]=pts
end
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
local function wave(x,y,half,step,amp)local pts,up={},false
for a=-half,half,step do pts[#pts+1]=x+a;pts[#pts+1]=y+(up and-amp or 0);up=not up end
stroke(pts)end
local function at(x,y,pts)local out={}for k=1,#pts,2 do out[k]=x+pts[k];out[k+1]=y+pts[k+1]end
stroke(out)end
local function hill(x,y,w,h)local pts={}for k=0,8 do
local t=k/8
pts[#pts+1]=x-w+round(2*w*t);pts[#pts+1]=y-round(h*math.sin(3.14*t)*(1.12-0.24*t))
end
for k=7,3,-1 do
local t=k/8
local cx,cy=x-w+2*w*t,y-h*math.sin(3.14*t)*(1.12-0.24*t)local l=h*(0.25+0.09*(k%3)+0.05*k)local n=#pts
pts[n+1],pts[n+2],pts[n+3],pts[n+4],pts[n+5],pts[n+6]=round(cx),round(cy),round(cx+3),round(cy+l),round(cx),round(cy)
end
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
local TOWNS={v1={39,42,'M5M6N6L6M6M;N;L;L<N<N=L=L>K>O>O?K?K@J@JAKAKBIBICQCQBMBMAPAP@M@ 0B0C1C1D/D/E0E0G1G/G/H2H2I3I.I.J.I0I0J1J1K2K/K/L.L3L3M4M+M/M/N0N0O/O/M,M,L ;BDBDCEC:C<C<DFDFEGE<E=E=FHFHG>G>HHH>H>M7MHM;M;N:N:O>O2O2P1P?P?Q@Q3Q3RARAS4S4TBT5T5U5T7T7UCUCV6V6WDW6W6_-_C_-_-V-_1_1^2^ 2^2]1]1[2[2Z1Z1_8_8X8_:_:Z:_<_<X<_>_>]>_@_@Z>Z@Z@X@_B_B^C^C]B]B[C[CZBZBYCYCXBXB_6_6W:W:X:W>W>X>O;O;M7M7G8G8F8G7G7M:M:L;L ;L;K:K:J;J;I:I:M@M@I@MBMBKBMDMDIDMFMFIFMHMHIHM>M>HBHBI ZCeCeDfDYD[D[EgEgFhF[F]F]GiGiH^H^IjI^I^NVNiNcNcObObPgPXPXQWQhQhRiRYRYSjSjTZTZUkU[U[V[U^U^VlVlW]W]XlX]X]`S`l`S`SWS`_`_Y_` _`a`a[a`c`cYc`e`e^e`g`g[e[g[gYg`i`iYi`k`k_l_l^k^k]l]l[k[kZlZlYkYk`]`]XaXaYaXeXeYePcPcNVNVHWHWGWHVHVN`N`J`NbNbMdMdLbLdLdJ dJdNfNfJfNhNhMiMiLhLhKiKiJhJhN^N^IbIbJ kCkDlDlEjEjFkFkGlGlHmHkHlHlImIlIlKkKkLmLmMoMkMkO JEJQPQPPNPNOPOPNNNNMPMPLNLNKPKPJNJNIPIPHNHNGPGPFNFNEPE YJZJZKYKYLZL JTKTKUMUMVNVLVMVMWNWNXOXMXMYOYNYNZMZM[N[L[L]M]H]J]J^K^K_J_J`K`K]J]J[I[ rVtVtWuWsWtWtXuXuYtYtZuZu[s[s]t]o]q]q^r^r_q_q`r` WYXYXZWZW[X[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd','L4+.K:-./@f..Fh.+Lm.-Rq.-Xq.-_n.'},
v2={39,42,'E?G?G@E@EAGAGBEBECHC@C@D?DIDIEJEAEAFKFKGLGBGCGCHLHIHIICICNFN<N<H=H=G=H<H<NENEJENCNCIGIGJGIIIIJVJVKWKJKKKKLWLWMXMLMLNYNYO YOZOMONONQ[QNQNVHVKVKWMWMXLXLYMYMZLZL[M[M]K]K^L^G^I^I_J_J`I`IaJaJ^K^K]L]LVNVNQPQPWOWWWSWSXPXPYQYQZPZP[Q[Q]P]P^Q^Q_P_P`O` O`R`RaOaObRbR`Q`QWRWRTRWTWTRTWVWVVVWPWPQRQRRRQVQVRVQXQXTVTXTXVXQZQZS[S[T[SZSZPPP _BhBhCiC^C`C`DjDjEkE`EaEaFlFlGbGbHmHbHbMZMlMhMhNfNfOhOhPfPfQkQ^Q^R]RlRlSmS_S_TnTnU`U`VoVaVaWaVcVcWpWpXbXbYqYbYbaXapaXaXX XXXa]a]`^`^_]_]^^^^]]]]adadZdafaf]fahahZhajaj_jalal]j]l]lZlananZnapapZpababYfYfZfYjYjZjQhQhMZMZG[G[F[GZGZMdMdIdMfMfKfMhM hMhIhMjMjIjMlMlIlMbMbHfHfI TCTDUDUESESFTFTGUGUHVHSH 0D4D4E5E3E4E4F5F5G4G4H5H5I4I4J5J3J3K4K/K1K1L2L2M1M1N2N ^I_I_J^J^K_K ?J@J@K?K?L@L 3P>P>Q?Q2Q4Q4R@R@SAS4S5S5TATAUBU5U6U6V6U8U8VCVCW7W7XDX7X7`.`C`.`.W.`2`2_3_3^2^2]3]3[2[2`9`9Y9`;`;[;`=`=Y=`?`?Y?`A`AYA`C` C`CYC`7`7X;X;Y FPFU IRKRKSISJSJT 0e4e 9e=e BeFe KeOe TeXe ^ebe geke','E:+.0@d./Fg.1Ld..Rk..Xl.._k.0ed,'},
v3={39,42,'k4k5l5j5j6l6l7i7i8k8k9h9h:g:j:i:i;g;g<f<i<h<h=c=c>f>f?a?a@g@gAaAaBgBgCiC`C`DbDbE_E_FaFaG^G^H]HaHaI]I]J[JaJ^J^K[K[L^L]L]M ]M]J`J`KaKaL`L`P`CdCdDkDkEmEdEdFgFgGdGdHgHgIhIdIdJhJhKdKdLhLhMdMdNhNhOdOdPhPhQiQaQdQdEiEiFoFoGpGkGmGmHpHoHoIoFmFmEkEkDiD iDiCgCg@f@f=h=h>h=d=d< X8X9Z9Z:]:W:X:X;_;_<a<Z<]<]=a=`=`>_> 6@6A7A7B5B5C6C6E7E5E5F8F8G9G4G4H4G6G6H7H7I8I5I5J4J8J8K1K5K5L6L6M5M5K2K2J HCQCQDRDGDIDIESESFTFIFJFJGUGUHKHKIVIKIKNDNUNDNDHEHEGEHDHDNMNMJMNONOLONQNQJQNSNSJSNUNUJUNKNKIOIOJ =E=F>F<F<G=G=I>I<I<J?J>J>K=K=L<L?L?M@M9M9N:N:O9O9P=P1P1Q0Q>Q>R?R2R2S@S@T3T3UAU4U4V4U6U6VBVBW5W5XBX5X5`,`B`,`,W,`0`0_1_1^ 1^0^0]1]1[0[0`7`7Y7`9`9[9`;`;Y;`=`=^=`?`?[=[?[?Y?`A`A_B_B^A^A]B]B[A[AZBZBYAYA`5`5X9X9Y9X=X=Y=P:P:M<M<N=N=M:M:L9L GJHJHKGKGLHL QP^P^Q_QPQRQRR`R`SaSRSSSSTaTaUbUSUTUTVTUVUVVcVcWUWUXdXUXU`L`c`L`L^L`W`WYW`Y`Y[Y`[`[Y[`^`^^^````[^[`[`Y``b`b_c_c^b^b]c]c[ c[b[bZcZcYbYb`U`UXYXYYYX^X^Y mTnTnUpUpVqVoVpVpWqWqXrXpXpYrYqYqZpZp[q[o[o]p]k]m]m^n^n_m_m`n`n]m]m[l[ HWJWJXKXIXJXJYKYKZJZJ[K[K]I]I^J^E^G^G_H_H`G`GaHa PYQYQZPZP[Q[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd','X4<.W:;.5@a.1Fh.0Lb.,Rn.,Xo.,_k.'},
t1={39,42,'V4W4W5V5V6U6X6X7U7U9T9T:U:U;S;Z;Z<S<S=R=[=[>R>R=S=S;W;W:Y:Y9W9W8X8 B>K>K?L?B?C?C@L@LAMADADBNBNCECEDJDEDEJGJGEGJEJEDIDIEICNCND /@8@8A9A/A0A0B9B9C:C1C1D;D;E2E2F5F2F2K,K,E,K2K2F4F4H A@AA@A@B S@SBTBTCSCSD V@Z@ZAXAYAYBZBZCYCYDZDXDXEZEZFXFXGZGZHXHXIZIZJXJXKZKZLXLXMZMZNXNXOZO c@n@nAoAcAdAdBoBoCpCeCeDqDqEfEfFrFqFqGpGqGqIdIeIeJpJpKqKfKfLrLrMsMgMhMhOtOhOhRhOjOjPlPlQjQjRlRkRkSjSjTnTbTbUaUoUoVpVcVcW cWqWqXrXdXeXeYsYfYf[t[f[fc]csc]c]b]cacabbbbaaaa`b`b_a_achch]hcjcj_jclcl]lcncnancpcp_n_p_p]pcrcrbsbsarar`s`s_r_r^s^s]r]rc rcfcf[j[j]j[n[n]nZsZhZh[f[fTjTjOnOnRnOpOpPpOrOrPsPsQrQrRsRpRrRrSsSsTrTrUsUsVrVrNsNjNjOhOhHbHoHcHcGbG .B.C-C-D bBbCaCaD AECECFBF `E`K KFVFVGJGJHIHVHIHIRIHRHRIVISISJRJRKSKSLRLVLVMRMRNVNSNSORORPVPVQRQRRVRVSUSUTVTVUGUHUHVTVTWUWIWIXVXVYJYKYK[U[K[KcCcWcCcCZCc CcMcM]McOcO_OcQcQ]QcScSaScUcU_S_U_UcWcWbWcKcK[O[O]O[S[S]SZUZMZM[K[KUVUVVVUSUSTGTGUUUUOVOVPSPSLULUKVKVJUJ .G0G0H.H/H/I 6GAGAHBH6H7H7IBIBJCJ8J8KDKDLEL9L:L:NFN:N:R:N<N<T<N>N>O>N@N@U=UEU>U>Q>UBUBSBUDUDTETESDSDREREQBQDQDPEPEODODU@U@NBNBOBMEM<M KKLKLLKL NKOKOLNL 2M2Q `N`T 5O7O7P5P5Q7Q7R5R5S9S.S.T-T:T:U;U/U/V<V<W=W0W1W1X>X2X2Z?Z2Z2b)b>b)b)Y*Y*X*Y)Y)b-b-a.a.`-`-_._.^-^-b4b4[4b6b6^6b8b8[8b:b:` :`:b<b<^:^<^<[<b>b>[>b2b2Z6Z6[6Z:Z:[:Y>Y4Y KOLOLPKP NOOOOPNP cPePeQcQdQdR [Z]Z][[[][]]^]^^]^]_Z_Z`]`W`Y`YaZaZbYbYcZc F]H]H^F^G^G_','T4..B:B.,@n.,Fo.2Lk.-Ro.)Xt.)_s.'},
t2={39,42,'G=Q=Q>F>F?E?Q?E?EFE?K?K@Q@N@NAKAKBJBNBNCQCKCKDJDQDQEJEJFGFQFHFHEGEHEHCICGCGBHBHFJFJDKDKCPCPBQBQAPA Y?d?d@e@Y@Z@ZAeAeBfB[B[CgCgD]D]EgE]E]K_KVKVDVK_K_F_K]K]EaEaF 6@?@?A@A6A7A7B@B@CAC8C8DBDBE9E9FCF=F=G=F?F?K@K XAXBWBWC 5B5C4C4D kBqBqCrCjCjDjClClDsDlDlElDnDnEtEtFnFpFpGuGqGqHqGsGsHtHtIsIsJtJtKsKsLtLpLqLqJ .C0C0D1D/D0D0E1E1F0F0H/H;H/H/I+I-I-J.J-J-K-I/I/H1H1I=I<I<J2J3J3K=K=L>L3L4L4M?M5M5O@O5O5V6V-V-N-V5V5O7O7U7O9O9P9O;O;R;O=O =O=P=O?O?R=R?R?N7N XFZFZGXGYGYH GHPHPIGIGJPJ cHnHnIbIbJaJnJaJaRaJjJjKnKkKkLjLjMkMkNjNnNnOjOjPnPkPkQjQjRnRnSjSjTnTnUjUjVnVmVmWjWkWkXlXlRmRmQnQnRkRkNmNmMnMnLmL EKELCLTLTMVMAMBMBNUNBNBPAPEPEQAQARERCRCSASATET:T:U9UFUFVGV;V;WHWHXIX<X=X=YIY>Y>[I[>[>c5cJc5c5Z6Z6Y6Z5Z5c9c9b:b:a9a9`:`:_ :_9_9c@c@]@cBcB_BcDcD]DcFcFaFcHcH_F_H_H]HcJcJ_Jc>c>[B[B]B[F[F]FZIZ@Z@[>[>TATAPBPBNUNUWRWSWSPSWUWUMTMTLRLRK cMdMdNcN fMgMgNfN 0P2P2Q0Q1Q1R HPIPIQHQHRIRISHSHTITIUHUIUIV LPLV OPPPPQOQORPRPSOSOTPTPUOUPUPV cQdQdRcR fQgQgRfR YTeTeUfUXUZUZVgVgWhWZW[W[XiXiYjY]Y^Y^[k[^[^cTcjcTcTZUZUYUZTZTcXcXbYbYaXaX`Y`Y_X_Xc`c`]`cbcb_bcdcd]dcfcfafchch_f_h_h]hcjc jcj]jc^c^[b[b]b[f[f]fZjZ`Z pWtWtXuXsXtXtYuYuZtZt[u[u]t]t^u^s^s_t_o_q_q`r`raqaqbrb OXQXQYRYPYQYQZRZR[Q[Q]R]R^P^P_Q_L_N_N`O`OaNaNbOb 0f4f 9f=f BfFf KfOf TfXf ^fbf gfkf','E:G..@o.+Fs.-Lp.-Rp.5Xi.5_h.0ed,'},
t3={39,42,'v3v4u4u5v5v8u8v8v; V4W4W5V5V6U6X6X7U7U9T9T:U:U;S;Z;Z<S<S=R=[=[>R>R=S=S;W;W:Y:Y9W9W8X8 r5s5r5r7t7p7p8q8p8p9o9p9p;q;q<u<r<r=p=q=q@r@rAqAqBrBrCqCqDrDrEqEqFrFrGqGqHrHrIqIqJrJrKqKqLrLpLpMrMrNnNnOsO_O_U_OjOjPkPkQ kQlQiQiRlRkRkSjSjTnTbTbUaUoUoVpVcVcWqWqXrXdXeXeYsYfYf[t[f[fc]csc]c]b]cacabbbbaaaa`b`b_a_achch]hcjcj_jclcl]lcncnancpcp_n_ n_p_p]pcrcrbsbsarar`s`s_r_r^s^s]r]rcfcf[j[j]j[n[n]nZsZhZh[f[fTjTjOsOsWsOdOdN_N_M`M_M_KaKaLbLbMcMbMbLaLaK_K_J_OfOfNhNgNgM gMfMfKhKhLhKfKfJfOjOjNlNlMjMjLlLlKkKkJlJjJjIlIlHjHjGlGlFjFjElElDjDjClClBjBjAlAl@n@j@n@nAn@l@l?k?k>j>j=k=k<m<m=n=n>o>m>m; m;l;m;m:n: B>K>K?L?B?C?C@L@LAMADADBNBNCECEDJDEDEJGJGEGJEJEDIDIEICNCND /@8@8A9A/A0A0B9B9C:C1C1D;D;E2E2F5F2F2K,K,E,K2K2F4F4H A@AA@A@B S@SBTBTCSCSD V@Z@ZAXAYAYBZBZCYCYDZDXDXEZEZFXFXGZGZHXHXIZIZJXJXKZKZLXLXMZMZNXNXOZO c@h@hAcAdAdBhBhCeCeDhDhEfEfFhFfFfGfFhFhG .B.C-C-D bBbCaCaD AECECFBF KFVFVGJGJHIHVHIHIRIHRHRIVISISJRJRKSKSLRLVLVMRMRNVNSNSORORPVPVQRQRRVRVSUSUTVTVUGUHUHVTVTWUWIWIXVXVYJYKYK[U[K[KcCcWcCcCZCc CcMcM]McOcO_OcQcQ]QcScSaScUcU_S_U_UcWcWbWcKcK[O[O]O[S[S]SZUZMZM[K[KUVUVVVUSUSTGTGUUUUOVOVPSPSLULUKVKVJUJ .G0G0H.H/H/I 6GAGAHBH6H7H7IBIBJCJ8J8KDKDLEL9L:L:NFN:N:R:N<N<T<N>N>O>N@N@U=UEU>U>Q>UBUBSBUDUDTETESDSDREREQBQDQDPEPEODODU@U@NBNBOBMEM<M KKLKLLKL NKOKOLNL 2M2Q 5O7O7P5P5Q7Q7R5R5S9S.S.T-T:T:U;U/U/V<V<W=W0W1W1X>X2X2Z?Z2Z2b)b>b)b)Y*Y*X*Y)Y)b-b-a.a.`-`-_._.^-^-b4b4[4b6b6^6b8b8[8b:b:` :`:b<b<^:^<^<[<b>b>[>b2b2Z6Z6[6Z:Z:[:Y>Y4Y KOLOLPKP NOOOOPNP aRdRaRaS nRqRqSpS [Z]Z][[[][]]^]^^]^]_Z_Z`]`W`Y`YaZaZbYbYcZc F]H]H^F^G^G_','v.).T4J.B:].,@o.,Fo.2Lj.-Ro.)Xt.)_s.'},
c1={39,42,'@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>S>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P2_2_3Y3Y4Z4Z5Y5Y6_6_7Y7Y8]8Z8Z9Y9Y:_:_;Y;Y<]<Z<Z=Y=Y>_>_?Y?Y@_@Z@ZAYAYB_B_CYCYD_DZDZEYEYB]B]A]B_B_A_B _BZBZ>]>]=]>_>_<_>Z>Z:]:]9]:_:_8_:Z:Z6]6]5_5]5]4]5_5_4_6Z6Z1_1Q1S1S0_0_2P2P9L9L>R>R=R>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8 E8E4G4G3I3G3G2G3I3I2 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R5S5S6R6 U5V5V6U6 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 R9S9S:R: U9V9V:U: e9f9f:e: h9i9i:h: >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= U=V=V>U>U? e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA .@/@/A.A 1@2@2A1A UAUBVBUBUC eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU .D.E/E.E.F 1D2D2E1E1F ADBDBEAE UFVFVGUG 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa','>(..<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.'},
c2={39,42,'@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>Q>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P+_+_,Y,Y-Z-Z.Y.Y/_/_0Y0Y1]1Z1Z2Y2Y3_3_4Y4Y5]5Z5Z6Y6Y7_7_8Y8Y9_9Z9Z:Y:Y;_;_<Y<Y=_=Z=Z>Y>Y?Z?Z@Y@_@_AYA YAYBZBZCYCYD_DZDZEYEYD]D]C_C]C]B]C_C_B_DZDZ@]@]?_?]?]>]?_?_>_@Z@Z;];]:];_;_:_;Z;Z7]7]6]7_7_5_7Z7Z3]3]2]3_3_1_3Z3Z/]/]._. _.].]-]._._-_/Z/Z*_*Q*R*R)_)X)X(R(R+P+P9L9L>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3G2G3I3I2 R.S.S/R/ U.V.V/U/ R2S2S3R3 U2V2V3U3 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R6R7S7R7R8 U6V6V7U7U8 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 e9f9f:e: h9i9i:h: R:R;S;R;R< U:U;V;U;U< >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA U?V?V@U@ .@/@/A.A 1@2@2A1A eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU UCVCVDUD .D.E/E.E.F 1D2D2E1E1F ADBDBEAE 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK UGVGVHUH [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa','>(I.<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.'},
c3={39,42,'@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>Q>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P+_+_,Y,Y-Z-Z.Y.Y/_/_0Y0Y1]1Z1Z2Y2Y3_3_4Y4Y5]5Z5Z6Y6Y7_7_8Y8Y9_9Z9Z:Y:Y;_;_<Y<Y=_=Z=Z>Y>Y?Z?Z@Y@_@_AYA YAYBZBZCYCYD_D_EYEYF]FZFZGYGYH_H_IYIYH]H]G]H_H_F_HZHZD]D]C_C]C]B]C_C_B_DZDZ@]@]?_?]?]>]?_?_>_@Z@Z;];]:];_;_:_;Z;Z7]7]6]7 ]7_7_5_7Z7Z3]3]2]3_3_1_3Z3Z/]/]._.].]-]._._-_/Z/Z*_*Q*R*R)_)X)X(R(R+P+P9L9L>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3 G3G2G3I3I2 R.S.S/R/ U.V.V/U/ R2S2S3R3 U2V2V3U3 >3?3?4>4 A3B3B4A4 f4q4q5s5d5d6c6r6c6cIc6l6l7o7n7n8l8l9p9m9m:l:l;k;l;l=m=m>q>q?l?m?mBqBqCmCmDqDoDoEmEmFqFqGmGmHnHnImIsInInJmJmKnKnLmLmMnMnN nNlNlOnOnPjPjQoQZQZSZQoQoRsRsSuSoSoTrTrUpUpVrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pdrdr`rdtdtcucubtbtaua uau`t`t_u_u^t^tdndn]r]r^rSuSuNvNqNqQqNsNsOsMqMvMuMuLqLqKtKtJqJqNuNuSsSsQsRoRoQ`Q`PZPZO[OZOZM]M]N^N^O_O^O^N]N]MZMZLZQbQbP bPdPcPcObObMdMdNdMbMbLbQfQfPhPhOfOfNhNhMgMgLhLfLfKhKhJfJfIhIhHfHfGhGhFfFfEhEhDfDfChChBiBfBfAeAiAgAg@f@f?g?g>i>e>i>i?j?j@ j@k@i@i>f>f=e=e>h>h=i=i<j<i<i>g>gQjQjPlPlNmNmFqFqEqFoFo@oBqBq@qBmBm=l=l6q6q7r7r9v9r9r:q:r:r=r5s5s4v4 R6R7S7R7R8 U6V6V7U7U8 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 e9f9f:e: h9i9i:h: R:R;S;R;R< U:U;V;U;U< >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= >?>@?@>@>A A?A@B@A@AA U?V?V@U@ .@/@/A.A 1@2@2A1A JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU UCVCVDUD .D.E/E.E.F 1D2D2E1E1F ADBDBEAE 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK UGVGVHUH .H.I/I.I.J 1H1I2I1I1J 6L7L7M6M 9L:L:M9M 9P:P:Q9Q gThThUgU jTmTkTkUjU VUbUbVcVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f] f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa','>(I.<.K.,4s.,:o.,@n.,Fq.,Ls.-Rq.)Xv.)_u.'},
c4={39,42,'@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>S>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P2_2_3Y3Y4Z4Z5Y5Y6_6_7Y7Y8]8Z8Z9Y9Y:_:_;Y;Y<]<Z<Z=Y=Y>_>_?Y?Y@_@Z@ZAYAYB_B_CYCYD_DZDZEYEYB]B]A]B_B_A_B _BZBZ>]>]=]>_>_<_>Z>Z:]:]9]:_:_8_:Z:Z6]6]5_5]5]4]5_5_4_6Z6Z1_1Q1S1S0_0U0U+W+W*U*Z*Z)[)U)U(W(W+U+U2P2P9L9L>R>R=R>I>I<G<G; G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3G2G3I3I2 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R5S5S6R6 U5V5V6U6 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 R9S9S:R: U9V9V:U: e9f9f:e: h9i9i:h: >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= U=V=V>U>U? e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA .@/@/A.A 1@2@2A1A UAUBVBUBUC eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU .D.E/E.E.F 1D2D2E1E1F ADBDBEAE UFVFVGUG 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa','>(F.<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.'},
gh={39,42,'I<I=H=H?G?G@F@FAGAFAFS NANBOBMBOBOEPEPFOFPFPHQHQIRIPIPJQJQS .F.Q 3F3G2G2H1H1I TFUFTFTHVHUHUITITJSJTJTR jFjGiGjGjHkHkIlIlJkJlJlQ JHKHKIJIJJKJKKJK bHcHbHbIaIaJ`J`KaK_K_L`L_L_Q 7K9K9M:M:N9N:N:Q 2L3L3M2M2N3N3O2O dMeMeNdNdOeOePdP ?PBPAPAQ@Q 9T9U8U8V9V8V8W7W7X6X6Y7Y6Y6a VTVa fUfa ^V_V_W`W]W]XZXZYZX]X]W`W`XaXaYbYbZcZ AWAXBX?X?Y<Y<Z=Z;Z;[<[<];];^<^<Y?Y?XBXBYCYCZEZE[F[D[E[E]F]Fa ]Z^Z^[][]]^]^^]^ ._1_0_0`/` N`Q`P`PaOa k`n`m`mala 2e5e >eAe JeMe VeYe cefe','G:+.F@3..Fg..Lg.7RW.6XX.._i.2e],'},
mh={5,5,'-(-).),),*+*/*/+0+*+*,),1,1-)-)11110-0-/1/1.-.',''},mt={8,7,'2)3)3*4*1*1+0+5+5,0,0-5-5.0.0/1/10)0)181)1)4*4*5)58584,4,38382,2,5*5*4)4)13130505/4/411110.0./*/+/+.-.,.,-',''},mc={10,9,'2(2,5,/,/-5-/-//2/2050/0/25253/3/55556/6/85859/9/:5:5828272848475758/8/525242545445455/5/222212242415152/2/0404/5/5.4.40 40202. 7/</<07072<2<37375<5<67678<8<9797:<:<8:8:7:8<8<7<87875:5:4:5<5<4<57572:2:1:2<2<1 (1-1-2(2(4-4-5(5(7-7+7+8(8(:-:+:+9+:-:-8-:(:(7+7+6+7-7-6-7(7(4+4+3+4-4-3',''},
}local function townPic(name,x,y)local d=TOWNS[name]local function num(b)return b-(b>92 and 41 or 40)end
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
local PIC={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
place={26,24,'A(A+B+B,@,@-B-B.C.?.?/@/@0?0C0A0A1>1>2A2A3=3=4A4A5=5=6<6A6A7<7<8F8F9G9;9<9<:F:F;<;<<><=<==<=<>=>=?<?<@=@=A<A<B>B>C<CFCFD FD<D<EFE+E+F*FFF>F>G+G+H,H,I+I+J,J,K+K+L,L,M+M+N,N,O+O+P,P,Q+Q+R,R,S+S+T(T[T[U(U(T5T5S8S8R5R5Q8Q8P5P5O8O8N5N5M8M8L5L5K8K 8K8T:T:SFSFR:R:QFQFP:P:OFOFN:N:MFM>M>L:L:K>K>J:J:I>I>H:H:M@M@LBLBK@K@JBJBI@I@HBHBG@G@MEMELFLFKEKEJFJFIEIEHFHFGEGETITISJS JSJRIRIQJQJPIPIOJOJNINIMJMJLILIKJKJJIJIIJIJHIHIGJGJFIFIEJEJDIDICJCJBIBIAJAJ@I@I?J?J>I>I=J=J<I<I;J;J:I:W:W;V;V<W<W=T=T>W> W>W?T?V?V@W@WAVAVBWBTBTCWCWDTDTEWEWFVFVGWGWHTHTIWIWJTJVJVKWKWLVLVMWMTMTNWNWOTOTPWPWQVQVRWRWSVSV9W9I9O9O8Q8Q7O7O6Q6Q5O5O4 O4Q4Q3O3O2Q2Q1O1O:J:JT,T,D-D-C9C9D:D9D9C/C/B.B/B/A7A7B8B7B7A6A6@0@1@1?5?4?4>2>3>3=3A/A/C-C-E<E<CDCDBFBFAEAE@F@F?E?E>F>F= F=E=E<F<D<E<EC>C>B=B=8C8C7F7F6C6C5E5E4C4C3E3D3D2C2C1D1D8A8A0B0B/C/ A=A?B? L=M=M>L>L?M? P=Q=Q>P>P?Q? LBMBMCLCLDMDMELE PBQBQCPCPDQDQEPE LHMHMILILJMJ PHQHQIPIPJQJ .J2J2K.K.L2L2M.M LMMMMNLNLOMOMPLP PMQMQNPNPOQOQPPP .P2P +W/W 2W6W =WAW DWHW OWSW VWZW'},
hero={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,<,<-;-;,B,B-D-D.E.E/D/G/G0H0H1I1E1I1I3J3E3J3J4K4K5F5K5K6L6L7F7L7L9M9M;K;M;M=H=M=M?J? 9.9/6/B/B05051C1C25253C38384445453@3@4C4@4@5959646D6464838D8D9J9191:J:D:D;7;7<4<D<C<C=4=4>B>:>:?4?5?5@:@:A5A5B9B9C;C6C6D 6DFDFE7E8E8FEFEGFG8G8HEHDHDI8I8J7J@J@K7K7L6LAL=L=M5M5N4N8N8O4O4P9P9Q4Q4R:R:S5S8S8TBTBSDS<S<RFR@R@Q;Q;P?P>P>O:O:N>N>RDRDQ DQGQGPEPEOFOEOEN@NANAOCOBOBPAPAMBM?M@M@NENERDRDSBSBT:T:R9R9P8P8D=D=CFCFBHB<B<AHAGAG@<@<?G?F?F>D>E>E=ED;D;C9C98B8B7C7C848 48469695@5@.>. 2131212313140405250506/6/727/7/9.9.;0;.;.=2= .?2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
lady={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,B-D-7-7.6.6/4/G/4/4030312191212313531314040535151323213130404/G/G0H0H1I1@1I1I3J3D3J3J4K4K5E5K5K6L6L7F7L7L9M9G9M9M;G; G;M;M=H=M=M?J?M?M9L9L6K6K4J4J3I3I1H1H0G0G/E/E.D. 93<393947475856566765657675759 >3@3@4=4=5:5:696<6;6;7878878:89899797:6:9:8:8;5;5<8<7<7=5=6=6>7>6>6@5@5A6A6B5B9B9C6C6D9D9E7EFEEEEF8F8GFGEGEH8H8IDI@I@J7J 7J7K@K@LAL6L6M5MBM6M6N4N4O8O8P9P4P4QGQFQFR4R5R5SDSBSBT8T8QCQCPGPFPFO:O:N9NENEQ9Q9P8P8O6O6L7L7J8J8E;E;DFDFC<C<B;BHBHA8A8@ 8@G@G?9?9>B>B=C=9=:=:<D<D;:;;;;:D:D9;9<9<8D8D7=7?7?6C6C5A5A?D?D>F>E>E= 073738/8/9.9393:.:.;3;3</</=3=3>4>0>2>2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
deals={26,24,';,H,H-I-:-:.9.J.;.;/9/90:0:19192:2:39394,4W4W5X5+5,5,626,6,8W8W9,9-9-:V:V;-;-<V<U<U=.=.>U>T>T?/?/@T@=@=A0A2A2B2A5A5B7B7A 7A:A:B=B=C:C:@F@FASAIAIBFBFCICIALALBNBNAQAQBQ818170708484787864648:8:7<7<6:6O6A6A7?7?6D6D7F7F6J6J7O7O6<6<8T8T7U7U6W6Q6T6 T6T8,8,4I4I3J3J2I2I1J1J0I0I/J/H/ *6*:+:+;*;*<+<+=,=*=*>,>,?-?*?*@-@-A.A*A*B/B/C1C*C*D2D2E*E*F2F2G*G*H2H2I*IYIYJ*J*K3K3L*LYLSLSM*M*NYNSNSO*O*P,P,Q*QYQXQXR XR+R,R,SWSWQ:Q:P3P3QIQIPYPYOXOXQ,Q,NXNXMYMYNSNSLJLJK9K9LPLPKSKSLXLXKYKYL3L3I5I5H7H7I:I:H=H=G:G:F=F<F<E:E:IFIFHIHIGFGFFIF IFIEFEFILILHNHNIQIQHYHYGQGQFYFYEQEQDYDYCRCTCTBYBYAUAVAV@Y@Y?V?W?W>Y>Y=W=X=X<Y<Y;X;X:Y:Y6 ?BDB@B@C?C?D@D@E?E?FDFDG?G?FCFCEDEDDCDCCDC 4D8D5D5E4E4F8F8E7E KDODLDLEKEKFOFOENE'},
journal={27,24,'X*X+W+W,X,V,V-U-X-W-W.T.T/S/S0R0R1S1R1R2Q2Q3P3P4Q4O4O5P5P6N6N7O7M7M8N8N9L9L:M:M;K;K<L<L=J=J>K>J>J?I?I@J@I@IBHBHCHBIBI?J? J?J=K=K;L;L9M9M7N7N6O6O4P4P3Q3Q2R2R0S0S/T/T.V.V/ W0W1U1U2T2W2T2T3S3T3T2V2V4U4U5V5R5R6U6U7Q7S7S8T8S8S9P9P:O:S:R:R;O;Q;Q< /3:30304+4+5*5*6+6+7)7)8+8+9)9):+:+;);)<+<+=)=)>+>+?)?)@+@+A)A)B+B+C)C)D+D+E)E)F+F+G)G)H+H+I)I)J+J+K)K)L+L+M)M)N0N.N.O)O )O)P6P6Q>Q)Q)R]R]S)SBSBTCTCUCQDQAQAP?P?O=O=N9N9M:M/M9M9N=N=O?O?PAPAQDQDPFPDPDKEKEJFJDJDIFIDID:DIFIFHHHGHGFHFGFGEGHFHFJEJ EJEKDKDPFPFOHOHNLNLMKMVMVNUN]N]OWOWP]POPOQGQ]Q]MZMZL]L]KZKZJ]J]IZIZH]H]GZGZF]F]EZEZD]D]CZCZB]B]AZAZ@]@]?Z?Z>]>]=Z=Z<]<]; ];Z;Z:]:]9Z9Z8]8]7Z7Z6[6[5Z5Z4X4Z4ZNVNVMLMLNHNHOFOFPDPDR>R>Q6Q6P.P.N+N+4/4/39394=4=5?5?6A6A7D7C7C8B8B7D7D6F6F5H5H4L4L3K3 K3N3 2878 99<9 0<:< N=P=O=O>M>M?L?O?N?N@L@LAMAKAKBLBKBKCJCJD 2?7? 9@<@ 0C:C MCUC 2F7F NFSF 9G<G IGLG 0J:J KJUJ'},
flag={13,13,',)-)-*,*,+5+5,7,,,,-/-/.,.3.3/5/,/,0=0<0<1,1,2<2<3=3,3,4=4=5,5,6.6-6-7,7,8-8-9,9,:-:-;,;,<-<-=,=,>->-?,?,@)@1@-@-55556>6 >6=6=777:7:8:/8/=/=.>.6.6-5->->.=.=0505/3/3././*4*'},layers={14,13,'4*7*7+9+2+2,4,0,0-2-.-..0.,.,/*////0,0?0=0=1.10102;29293234344747/:/1/3/3.8.6.6-5-50<0</A/?/?.;.;-=-9-9,;,7, -3.3.4+4+5-5-6/6/71718383999797:5:598988;8;7:7=7=6<6?6?5@5>5>4=4@4>4>3=3 ,9.9-9-:*:,:,;.;.<0<0=3=3>2>9>7>7?4?4>9>9=;=;<=<=;?;?:>:A:?:?9=9'},
aim={13,13,'5)6)6*4*4+6+6,7,3,3-1-9-9.;././/0/./.0/0.0.1-1-2.2.3,3,4.4*4*5)5.5.6)6,6,7.7.8-8-9.9.:/:/;0;.;/;/<3<3=1=9=7=7>3>5>5?6?6@ 6@5@5A6A5A5B5<;<;;<;:;;;;:<:<9=9=8<8<7>7>6<6A6A5B5<5=5=4>4>3<3<2=2=1<1<0;0;/</:/ 426263733334248485252686767737474868'},
peak={24,22,'8+9+9,:,8,:,:.;.;0<0<1 515343446444453536263637 =2=3:3:494>4>57576>6>78788?8?9@9898:@:@;A;8;8<7<A<A=B=7=7>B>B?C?6?6@C@CADA5A5BFBEBEC5C5DEDEESE6E6FFFFGTG6G6HUHUIVI6I6JVJ VJVKWK6K7K7LWLWM7M7NWNWO7O7P(PWPWQ(Q(M)M)L(L(K*K*J)J)I+I+H*H*G+G+F,F,E+E,E,D-D-C,C-C-B.B.A-A.A.@/@/?.?/?/>/@.@.B-B-D,D,F ,F+F+I*I*K)K)M(M(P7P7GHGHFTFTGFGFEGEGDGEIEIDSDRDRCJCJBRBQBQAKAK@Q@P@P?K?K>J>P>O>O=J=J<I<O<N<N;I;J;J:M:M9J9K9K8L8L7K7KEEE EEEBFBF@ 2?3?2?2@1@'},
pine={22,23,'=*>*>+?+<+<,<+>+>,@,@-=-=.<.A.A/B/;/;0<09091819190;0;1<1<0909/90;0;/?/?0B0B1C1 =2>2>3?3<3<4;4@4;4;5;4=4=5@5@6A6<6<797B79798888979<9;9;:7:79;9;8=8<8<99997?7?8C8C9D9?9@9@:D:D9C9C8B8B7:7:6 H2I2I3J3G3G5K5G5G6E6G6G5J5J6L6K6K4I4 2526361617474828383959 H7I7I8H8H9G9J9G9G:F:G:G9I9I:K:K;L;H;J;J<M<M=K= 2:2;3;1;1<0<4<0<0>1>0>0?.?0?0<2<2=5=5>3>4>4?6? =:>:>;?;<;<<;<@<;<;=:=:?9?9@8@8A7A7B8B6B6C5C:C7C7D5D5C:C:B;B;A<A:A;A;@C@CADA?A@A@BEBECFCACCCCDFDFCECEBDBDACAC@B@B?<?<>A> A>A=== H=I=I>J>G>G?K?K@I@IAHALALBMBJBKBKCNCNDODLD 2?2@3@1@1A0A4A0A0B/B0B0A2A2B4B3B3C =B>B>C?C<C<D;D@D;D;E:E:F9F9G:G9G9H8H8I7I7J8J6J6K7K5K5L4LGLBLBM3M3N3M<M<N?N?LDLDMHMHNINHNHMGMGLFLFK9K:K:JEJDJDI:I;I;HCHCG CG<G<FBFAFAE=E .C.D-D0D/D/E-E HCICIDJDJEKEIEIFHFLFLGMGGGGHFHMHMINIFIGIGJOJLJLKHKIKILIJNJNKPK 2D2E1E1F0F4F0F0G/G/H.H.I-I-J,J,K+K3K+K+L+K1K1L2L2J4J/J0J0I5I5H1H2H2G5G 1P3P3Q1Q =P>P>Q=Q=R>R>SQS*S*TQT HPIPIQHQ'},
sea={24,22,'B)BFSF-F-GSGRGRH.H/H/IRIQIQJ/J0J0KPKOKOL1L2L2MNM @,@.?.?/@/@0>0>1@1@2=2=3@3@5;5;6@6@7:7:89899@9@:8:8;7;@;@<6<6=7=7>5>@>@?4?4@3@@@@A2A2B1B@B@C0C1C1B2B2A3A3@4@4?5?5>@>@=@> @>7>7;8;8:9:99@9@8@9:9:7;7;5<5<4 D0D1E1E2F2D2D3G3G4H4D4D5I5I6J6D6D7E7E8D8D9E9E:D:D;E;E<D<D=E=E>D>D?E?E@D@DAEAEBDBPBPCDCDBNBNAOAO@N@N?O?N?N>M>M=N=M=M<L<L; L;M;K;K:L:J:J9I9L9K9K8H8H7G7J7 )O+O+P.P 5O7O7P:P AOCOCPFP MOOOOPRP -R.R.S3S3R4R 9R:R:S?S?R@R ERFRFSKSKRLR QRRRRSWSWR'},
hut={24,22,'H-L-L.H.H/N/4/4030O0O1212212P2P3131404Q42425/5/6R6R7S7.7.8-80809,9T9T:,:,;-;+;+<*<U<U=V=)=-=->R>.>.?-?-@.@.A-A-B.B.C-C-D -D.D.E-E-F2F.F.G-G-H.H.I-I@I.I.J-J-K.K.L-L-M@M.M.N-N-O(OWOWP(P(OBOBNHNHMBMBLHLHKBKBJHJHIBIBHFHFGHGBGHGHHHFBFBEHEHDBDBCHC HCHBBBBOQOQNRNRMJMQMQLRLRKQKQJRJRIJIQIQHRHRGQGQFRFJFQFQERERDQDQCRCRBQBQARAR@Q@Q?R?RO.O.I2I2H9H3H3G2G2H5H5G6G6F5F5E6E6D5D 5D5C6C6B9B2B2E2B9B9F@F9F9G8G9G9A2A2B5B5I.I.<S<S;U;U<-<-9R9R8S8S90906P6P5R5 *R.R 1R5R >RBR ERIR RRVR'},
lorry={20,12,')+?+?,),)-?-?.).)/?/?0)0)1?1?2)2)3?3?4)4)5?5)5)7-7+7+8)8)9+9*9*:):)5?5?7173738?8?9C939494:C:C8D8A8A7E7E6A6N6N7J7K7K8N8N9 N9L9L:M:M5N5A5A4N4K4K3A3A2B2B1A1A0B0B/A/H/H1I1I2I1H1H/G/G.A. .8080919-9-:.:,:,;-;-<1<1=-=-<1<1;2;2:0: F8I8I9J9E9E:F:F;E;E<J<I<I=F=F<I<I;J;J:I:'},
bus={20,12,'+*I*I+J+*+*,),K,+,+-)-).+.+/)/)0+0+1)1)2N2N3)3)4N4)4)6N6.6.7)7)8-8,8,9)9):,:,63637D7C7C8485859B9B:5:56I6I7N7N8J8K8K9N9N: N:K:K6N6N5N6)6)202011110000/1/1.0.0-1-1262617170606/7/7.6.6-7-72<2<1=1=0<0</=/=.<.<-=-=2B2B1C1C0B0B/C/C.B.B-C-C2H2H1I1I0 I0H0H/I/I.H.H-I-I2M2M1N1M1M/L/L.M.L.L-K- 08181939.9.:/:/;.;.<3<2<2=/=0=0>1>1<2<2;3;3:2: F8G8G9I9D9D:E:E;D;D<I<H<H=E=F=F>G>G<H<H;I;I:H:'},
train={23,13,'1+7+6+6,2,2-6-6.2.2/6/60202101H17172/2/3.37374.4.57576.6.77778.8/8/9797:.:.;-;2;1;1<,<,=+=0=0>*>+>+=,=,<-<-;.;.:6:6;8;7; 7;719192H2H39394R4R59596R6R79798R8:8:99998>8>9B9A9A:@:@;@8G8G9R9K9K:H:I:I;J;J9P9P:R:R;Q;R;R<R3P3P2R2R1P1P0R0R/O/O.R.G.G/ G/I/H/H0G0G-R-R,T,F,F+T+T,R,R4H4H1?1?0;0;/?/?.;.;1B1B0D0D/B/ ;:=:=;>;:;:<;<9<9=:=:>;>9>:>:?>?=?=@;@;?=?=>?>?=>=><?<=< C:F:F;G;B;B<C<C=B=B>C>C?B?G?E?E@D@D?F?F>G>G=F=F<G< L;O;O<P<K<K=L=L>K>L>L?P?N?N@M@M?O?O>P>P=O= 3<5<3<3=2=2>3>3?2?6?5?5@3@3?5?5>6>6=5='},
plane={23,12,'R*T*T+Q+Q,P,T,T-O-O.S.S/N/N0M0S0S1.1212252531314(4Q4)4)5(5(6)6)7(7(8)8)9(9(4,4,5B5B6C6.63637D7D8E8=8?8?9E9E:F:@:B:B;G;G< G<D<D7C7C6B6B4D4D5O5L5L6E6F6F7F4)4)3(3(2)2)1(1(0)0)/(/(4+4+3,3,2-2,2,4747383827274;4;3<3<2;2;4>4>3?3?2>2>4B4B3C3C2B2B4E4 E4E3G3G2F2F4I4I3R3R2S2I2I4545010;0 39494:3:3;4;4<5<2<2=5=4=4>3>'},
call={20,12,'3+A+A,B,2,2-4-3-3.1.1/2/0/0010/0/11112.2H2H3M3+3+4)4M4)4)6N6-6-7)7)8,8,9)9)64647C7B7B85859B9B6J6J7N7N8K8K9N9N6M6M5M6)6)4 )4+4+3.3.2:2:-;-9-:-:2D2D1F1E1E0C0C/D/C/C.B.B-C-A- /8282939.9.:/:/;.;.<3<2<2=/=/<2<2;3;3:2: E8H8H9I9D9D:E:E;D;D<I<H<H=E=E<H<H;I;I:H:'},
}function M.pic(g,name,x,y)local d=PIC[name]if not d then return end
if not d.p then
d.p={}for w in d[3]:gmatch('%S+')do
local t={w:byte(1,-1)}for k=1,#t do t[k]=t[k]-(t[k]>92 and 41 or 40)end
d.p[#d.p+1]=t
end
d[3]=nil
end
x,y=x-d[1],y-d[2]for k=1,#d.p do
local s,t=d.p[k],{}
for q=1,#s,2 do t[q]=s[q]+x;t[q+1]=s[q+1]+y end
g:polyline(t)end
end
local function townName(t,i,core)local pop,r=Town.pop(t),roll(i,77,6)local plant=Town.count(t,'factory')+Town.count(t,'plant')+Town.count(t,'mine')>0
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
local MAN={{-1,1},{-2,2},{-2,2},{-1,1},{-3,3},{-4,4},{-4,-4,-2,2,4,4},{-4,-4,-2,2,4,4},{-2,2},{-2,2},{-2,-1,1,2},{-2,-1,1,2},{-2,-1,1,2}}local function man(x,y,put)local k=1
while k<=#MAN do
local row,n=MAN[k],1
while MAN[k+n]and table.concat(MAN[k+n],',')==table.concat(row,',')do n=n+1 end
for j=1,#row,2 do put(x+row[j],y+k-1,row[j+1]-row[j]+1,n)end
k=k+n
end
end
local function heroPin(x,y,onTown)local py=onTown and(y-22)or y
V.cut(x-13,py-21,27,30)V.ink(x-11,py-19,23,23)
local rows={}for k=0,8 do local w=max(1,11-fl(k*1.3));rows[#rows+1]={-w,w}end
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
local function drawOverview(sel,pin,trace)
local sx,sy=460/Wd.w,452/Wd.h
local coast,river,road,rails,lake=newPen(),newPen(),newPen(),newPen(),newPen()local rc,rr=newRaw(),newRaw()local net=Wd.net()local ex,ey={},{}for d=1,6 do ex[d],ey[d]=VX[d]*sx/80,VY[d]*sy/69 end
local function pos(i)local a,b=Wd.xy(i);return 10.001+(a+0.25+b%2*0.5)*sx,110.001+(b+0.5)*sy end
cells={}for i=1,Wd.w*Wd.h do
local x,y=pos(i)cells[i]={round(x),round(y),i}for d=1,3 do
local j,e=near(i,d),d+1
if j then
local key=ekey(i,j)local shore=(W(i)==nil)~=(W(j)==nil)if shore or Wd.river(i,j)then
local x1,y1,x2,y2=x+ex[d],y+ey[d],x+ex[e],y+ey[e]if shore then rawSeg(rc,x1,y1,x2,y2)else rawSeg(rr,x1,y1,x2,y2)end
end
local na,nb=Wd.nat(i),Wd.nat(j)if na~=nb and na>0 and nb>0 then
local x1,y1,x2,y2=x+ex[d],y+ey[d],x+ex[e],y+ey[e]local ax,ay,bx,by=x1+(x2-x1)/4,y1+(y2-y1)/4,x2-(x2-x1)/4,y2-(y2-y1)/4
seg(coast,ax,ay,bx,by);seg(coast,ax+1,ay,bx+1,by);seg(coast,ax,ay+1,bx,by+1)
end
local qx,qy=x+ex[d]+ex[e],y+ey[d]+ey[e]if net.road[key]then seg(road,x,y,qx,qy);seg(road,x,y,x,y+1);seg(road,x,y+1,qx,qy+1)end
if net.rail[key]then
seg(rails,x+2,y+3,qx+2,qy+3)local mx,my=(x+qx)/2+2,(y+qy)/2+3
seg(rails,mx,my,mx-(qy-y)*0.2,my+(qx-x)*0.2)
end
end
end
if W(i)==1 then seg(lake,x-sx/3,y,x+sx/3,y)end
end
rounded(rc,function(a,b,c,d)seg(coast,a,b,c,d);seg(coast,a,b+1,c,d+1)end,1,3)drawPen(coast);drawPen(road)rounded(rr,function(a,b,c,d)seg(river,a,b,c,d)end,1,3)drawPen(river);drawPen(lake);drawPen(rails)
for id,t in ipairs(S.st.towns)do
local c=cells[t.cells[1]]local pop=Town.pop(t)local big=pop>=1200
ink(c[1]-(big and 3 or 2),c[2]-(big and 3 or 2),big and 7 or 5,big and 7 or 5)if id==1 then spent=spent+1;V.box(c[1]-6,c[2]-6,13,13)end
end
for i=1,#cells do
local c=cells[i]if trace then for d=1,3 do local j=near(i,d);if j and trace[ekey(i,j)]then ink(c[1]-1,c[2]-1,4,4)end end end
if i==sel then spent=spent+1;V.box(c[1]-8,c[2]-8,17,17)end
end
for b=1,Wd.h-1,2 do
local pts={}for a=0,Wd.w do
local i=a<Wd.w and Wd.idx(a,b)if i and W(i)==0 then
local x,y=pos(i)local n=#pts
pts[n+1],pts[n+2],pts[n+3],pts[n+4]=round(x-sx*0.25),round(y+1),round(x+sx*0.25),round(y-1)
else stroke(pts);pts={}end
end
end
local all=Wd.w*Wd.h
for n=1,all do
if spent>=MAP_BUDGET then break end
local i=(n*37)%all+1
if W(i)==nil and not Wd.owner(i)and not(net and false)then
local x,y=cells[i][1],cells[i][2]if T(i)==3 then stroke({x-5,y+4,x-1,y-4,x+5,y+4,x+2,y-1,x+1,y+3,x,y-2})
elseif B(i)==1 then
if i%2==0 then stroke({x-3,y+3,x-3,y-3,x-5,y+1,x-1,y+1,x-3,y-3,x-3,y+3,x+3,y+5,x+3,y-1,x+1,y+3,x+5,y+3,x+3,y-1})end
elseif T(i)==2 then if i%2==0 then stroke({x-5,y+2,x-2,y-2,x+2,y-2,x+5,y+2})end end
end
end
local c=pin and cells[pin]if c then V.cut(c[1]-10,c[2]-27,21,22);V.ink(c[1]-9,c[2]-26,19,18);man(c[1],c[2]-24,V.cut);solid(c[1],c[2]-8,{{-5,5},{-4,4},{-3,3},{-2,2},{-1,1},{0,0}})end
for id,t in ipairs(S.st.towns)do
if Town.pop(t)>=1200 or t.cells[1]==sel or t.cells[1]==pin then
local c2=cells[t.cells[1]]local name=Town.name(t)local w=S.U.width(name,14)+6
local bx,by=clamp(c2[1]-w//2,2,478-w),c2[2]+8
V.cut(bx,by,w,17);label(bx+3,by,name,14)
end
end
end
local keyNow
M.on={true,true,true,true}function M.ready()local st=S.st
if not(st and st.hero)then return end
M.center=M.center or st.towns[st.hero.town].cells[1]M.pin=M.pin or st.towns[st.hero.town].cells[1]local on=0
for k=1,4 do on=on*2+(M.on[k]and 1 or 0)end
local key=table.concat({on,M.big and 1 or 0,M.center,M.sel or 0,M.pin,M.traceId or 0,st.day//28,S.ru and 1 or 0,st.seed},':')if key==keyNow then return end
rec,spent,seed={},0,st.seed
if M.big then drawOverview(M.sel,M.pin,M.trace)else drawLocal(M.center,M.sel,M.pin,M.trace)end
M.rec,M.cells,keyNow=rec,cells,key
rec,cells={},nil
end
function M.forget()keyNow,M.rec,M.cells=nil,nil,nil end
function M.draw(g)M.ready()local f=S.U.font
for k=1,#M.rec do
local p=M.rec[k]local r=p.r
if not r then g:polyline(p)elseif r==0 then g:rect(p[1],p[2],p[3],p[4],{fill=true,color=0})
elseif r==1 then g:rect(p[1],p[2],p[3],p[4],{fill=true})elseif r==3 then g:rect(p[1],p[2],p[3],p[4])else g:text(p[1],p[2],p[3],{font=f(p[4])})end
end
end
function M.hexAt(x,y)local best,bd
for _,c in ipairs(M.cells or{})do
local d=(c[1]-x)^2+(c[2]-y)^2
if not bd or d<bd then best,bd=c[3],d end
end
if best and bd<=(M.big and 20*20 or 48*48)then return best end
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
if A.start(a)>S.st.min then out[#out+1]=L(-452)..S.clock(A.start(a))end
if mins>0 then out[#out+1]=S.span(mins)end
if cost>0 then out[#out+1]=S.money(cost)end
return#out>0 and table.concat(out,' · ')or nil
end
local function button(a,i,x,label,sub,after)
if type(a)=='string'then a=A.by[a]end
local no=A.can(a,i,x)return{'b',label or S.T(a.name),function()local ok=A.run(a,i,x)if S.st.hero.dead then S.forget();U.home('dead')elseif ok then
if a.cat=='sleep'or a.id=='ward'or a.id=='stay'then S.save();U.home('hero')elseif after then after()end
end
end,sub or terms(a,i,x),no}end
local function kindsWith(t,tag)local seen,out={},{}for _,i in ipairs(Town.find(t,tag))do
local kind=Town.kindOf(t.plots[i])if not seen[kind]then seen[kind]=true;out[#out+1]=i end
end
return out
end
scr.start=function()local b={{'h','Life17 · '..L(-453)..' '..S.ver},
{'t',L(-454)},{'gap',12}}
if S.saved()then b[#b+1]={'b',L(-455),function()if S.load()then U.home(S.st.hero.dead and'dead'or'hero')else S.note(L(-456))end end}end
b[#b+1]={'b',L(-457),function()U.go('creator')end}
b[#b+1]={'b',L(-458),function()local C=S.Create
S.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 7)C.reroll();C.code='';C.origin=1+S.Face.dice(#S.Story.ORIGINS)-1
U.go('origin')
end}b[#b+1]={'gap',12}b[#b+1]={'b',S.ru and'English'or'Русский',function()S.setLang(not S.ru)end}return b
end
scr.gen=function(left)return{{'h',L(-459)},{'t',S.F(L(-460),left or'')}}
end
scr.cat=function(cat)local t=Hero.town()local name
for _,c in ipairs(A.CATS)do if c[1]==cat then name=S.T(c[2])end end
local b,none={{'h',name}},{}for _,a in ipairs(A.list)do
if a.cat==cat then
if not a.tag then
if a.id~='letter'then b[#b+1]=button(a)end
elseif a.id=='put'or a.id=='take'then
if Town.has(t,a.tag)then
local h=S.st.hero
local have=a.id=='put'and h.cash or h.bank
for _,sum in ipairs{100,500,2000,have}do
if sum>0 and sum<=have and(sum~=have or(sum~=100 and sum~=500 and sum~=2000))then b[#b+1]=button(a,nil,sum,S.T(a.name)..': '..S.money(sum))end
end
else none[#none+1]=a end
elseif a.id=='letter'then
if not Town.has(t,a.tag)then none[#none+1]=a end
else
local at=kindsWith(t,a.tag)for _,i in ipairs(at)do b[#b+1]=button(a,i,nil,S.T(Town.at(t,i).name)..': '..S.T(a.name))end
if#at==0 then none[#none+1]=a end
end
end
end
if#none>0 then
b[#b+1]={'gap',8}b[#b+1]={'t',L(-461)}for _,a in ipairs(none)do
local id,path=W.nearest(t.id,a.tag)b[#b+1]={'s',S.T(a.name)..' — '..(id and S.F(L(-462),Town.name(S.st.towns[id]),S.span(path.mins))or L(-463))..'.'}
end
b[#b+1]={'b',L(-464),function()U.home('map')end}end
return b
end
scr.work=function()local st,h,t=S.st,S.st.hero,Hero.town()local b={{'h',L(-465)}}local job=h.job
if job then
local jt=st.towns[job.town]b[#b+1]={'t',S.F(L(-466),S.T(Town.at(jt,job.plot).name),S.T(K.tier[job.tier].name),S.money(Hero.pay(jt,job.tier)),S.money(job.due),job.miss)}b[#b+1]={'r',L(-467),h.skill..L(-468)}
b[#b+1]=button('shift')b[#b+1]=button('raise')b[#b+1]={'b',L(-278),function()U.go('sure','quit')end}else
b[#b+1]={'t',S.F(L(-469),S.T(K.edu[h.edu+1]),h.skill)}
end
b[#b+1]={'gap',6}local vac=Hero.vacancies(t)b[#b+1]={'t',#vac>0 and L(-470)or L(-471)}for _,v in ipairs(vac)do
b[#b+1]=button('apply',nil,v,S.T(Town.at(t,v.plot).name)..' — '..S.T(K.tier[v.tier].name),S.money(Hero.pay(t,v.tier))..L(-472))
end
local odd=kindsWith(t,'odd')if#odd>0 then
b[#b+1]={'gap',6}b[#b+1]={'t',S.F(L(-473),S.money(A.ODD))}for _,i in ipairs(Town.find(t,'odd'))do
if not A.can(A.by.odd,i)then b[#b+1]=button('odd',i,nil,S.T(Town.at(t,i).name))end
end
if b[#b][1]=='t'then b[#b+1]={'s',L(-474)}end
end
local far=Hero.rumour(t)if far then b[#b+1]={'s',S.F(L(-475),Town.name(far))}end
if h.paper==st.day//7 then
b[#b+1]={'t',L(-476)}for id,q in ipairs(st.towns)do
if id~=t.id then
local n=#Hero.vacancies(q)if n>2 then b[#b+1]={'s',S.F(L(-477),Town.name(q),n)}end
end
end
end
return b
end
scr.sure=function(id)return{{'h',S.T(A.by[id].name)..'?'},button(id,nil,nil,L(-478),nil,function()U.back()end),{'b',L(-479),function()U.back()end}}end
scr.home=function()local st,h,t=S.st,S.st.hero,Hero.town()local b={{'h',L(-480)}}
local home=h.home
if home then
local ht=st.towns[home.town]local k=Town.at(ht,home.plot)b[#b+1]={'t',S.T(k.name)..', '..Town.name(ht)..'. '..(home.kin and L(-481)
or home.own and L(-482)or S.F(L(-483),S.money(Town.rent(ht,k))))}else b[#b+1]={'t',L(-484)}end
b[#b+1]={'s',L(-485)}
if home and home.town==t.id then b[#b+1]=button('sleep_home')end
if Town.has(t,'bed')then b[#b+1]=button('sleep_inn')end
for _,p in ipairs(h.pp)do if not A.can(A.by.stay,nil,p)and not(home and home.town==t.id)then b[#b+1]=button('stay',nil,p,S.F(L(-486),P.name(p)))end end
if not(home and home.town==t.id)then b[#b+1]=button('sleep_out')end
b[#b+1]={'gap',8}if A.ownHome(t)then b[#b+1]=button('move_in')end
local best={}for i=1,#t.plots do
if Town.roomAt(t,i)then
local k=Town.at(t,i)if not best[k.id]and not(home and home.town==t.id and home.plot==i)then best[k.id]=i end
end
end
local any
for kind=1,5 do
local i=best[K.list[kind].id]if i then
if not any then b[#b+1]={'t',L(-487)};any=true end
b[#b+1]=button('rent',nil,i,S.T(K.list[kind].name),S.money(Town.rent(t,K.list[kind]))..L(-472))
end
end
if not any then b[#b+1]={'t',L(-488)}end
if home and(home.rent or home.kin)then b[#b+1]=button('leave_home',nil,nil,home.town~=t.id and S.F(L(-489),Town.name(st.towns[home.town]))or nil)end
if home and home.town==t.id and home.own then b[#b+1]=button('sell_home',nil,nil,nil,S.money(K.cost((Town.at(t,home.plot)))*4//5))end
if not(home and home.own)then
b[#b+1]={'gap',8}b[#b+1]={'t',L(-490)}for _,id in ipairs{'hut','house'}do
local k=K.list[K.by[id]]b[#b+1]=button('build_home',nil,id,L(-491)..S.T(k.name),S.money(K.cost(k)))end
end
return b
end
scr.people=function()local h,t=S.st.hero,Hero.town()local b={{'h',L(-492)}}if#h.pp==0 then b[#b+1]={'t',L(-493)}end
for _,p in ipairs(h.pp)do
b[#b+1]={'b',P.name(p),function()U.go('person',p)end,(p.town~=t.id and Town.name(S.st.towns[p.town])..' · 'or'')..p.rel}end
b[#b+1]={'s',L(-494)}
return b
end
scr.person=function(p)local b={{'h',P.name(p)},{'t',P.about(p)},{'bar',L(-495),p.rel}}for _,id in ipairs{'talk','treat','tip','stay','borrow','repay','letter'}do
local a=A.by[id]local no,kind=A.can(a,nil,p)if not no or kind~='other'or id=='talk'or id=='tip'then b[#b+1]=button(a,nil,p)end
end
for _,fn in ipairs(U.personMore)do fn(b,p)end
return b
end
local M,Art=S.Map,S.TownArt
local LAND={s={'07m','07m'},l={'07n','07n'},p={'07o','07o'},a={'07p','07p'},f={'07q','07q'},h={'07r','07r'},H={'07s','07s'},m={'07t','07t'}}
local function card(g,y,h)U.round(8,y,464,h,10);U.round(10,y+2,460,h-4,8)end
local function push(g,x,y,w,h,label,fn,heavy)U.btn(x,y,w,h,label,fn,heavy)end
local function arrived(road)local tr={}local p=road[5]for k=1,#p-1 do tr[W.ekey(p[k],p[k+1])]=true end
M.trace,M.traceId=tr,(M.traceId or 0)+1
local cell=Hero.town().cells[1]M.pin,M.center=cell,cell
if M.sel==cell then M.sel=nil end
U.home('map')end
scr.layers=function()local names={L(-504),L(-505),L(-506),L(-507)}
local b={{'h',L(-508)}}for k=1,4 do b[#b+1]={'b',(M.on[k]and'[x]  'or'[  ]  ')..names[k],function()M.on[k]=not M.on[k]end}end
return b
end
scr.spots=function()local st,h=S.st,S.st.hero
local b={{'h',L(-509)}}
local function row(t,text)b[#b+1]={'b',text,function()M.sel=t.cells[1];M.center=M.sel;M.big=false;U.home('map')end}end
row(Hero.town(),L(-510)..Town.name(Hero.town()))if h.home then local t=st.towns[h.home.town];row(t,L(-511)..Town.name(t)..', '..S.T((Town.at(t,h.home.plot)).name))end
if h.job then local t=st.towns[h.job.town];row(t,L(-512)..Town.name(t)..', '..S.T((Town.at(t,h.job.plot)).name))end
for _,t in ipairs(st.towns)do
for i=1,#t.plots do
local k,p=Town.at(t,i)if k and Town.ownerOf(p)==2 and not(h.home and h.home.town==t.id and h.home.plot==i)then
row(t,L(-513)..Town.name(t)..', '..S.T(k.name)..L(-514)..Town.condOf(p)..'/10')end
end
end
return b
end
scr.map=function()local st,h=S.st,S.st.hero
local here=Hero.town()M.pin=here.cells[1]M.center=M.center or M.pin
local function picture(g)M.draw(g)U.hit(0,82,480,494,function(x,y)local i=M.hexAt(x,y)if not i then return end
M.sel=i
if M.big then M.big=false;M.center=i end
end)local side={{function(x,y)M.pic(g,'flag',x,y)end,function()U.go('spots')end},{function(x,y)M.pic(g,'layers',x,y)end,function()U.go('layers')end},
{function(x,y)g:rect(x-10,y-1,21,3,{fill=true});g:rect(x-1,y-10,3,21,{fill=true})end,function()if M.big then M.big=false;M.center=M.sel or M.pin;return end
local id=W.owner(M.sel or M.pin)if id==here.id then U.home('place')elseif id then S.note(L(-515))
else S.note(L(-516))end
end},{function(x,y)g:rect(x-10,y-1,21,3,{fill=true})end,function()M.big=true end},{function(x,y)M.pic(g,'aim',x,y)end,function()M.big=false;M.center=M.pin;M.sel=nil end}}
for k,b in ipairs(side)do
local by=327+49*(k-1)U.paper(422,by,52,45);U.round(422,by,51,44)b[1](448,by+22)U.hit(422,by,51,44,b[2])end
local sel=M.sel or M.pin
local id=W.owner(sel)U.paper(0,577,480,128)card(g,582,118)if S.said then
local lines=U.wrap(S.said,17,440)
for k=1,math.min(#lines,5)do U.text(20,588+(k-1)*21,lines[k],17)end
U.hit(8,582,464,118,function()end)return
end
if id then
local t=st.towns[id]local pop=Town.pop(t)M.pic(g,pop<200 and'hut'or'place',42,640)g:rect(76,592,1,98,{fill=true})U.bold(88,590,Town.name(t),22)
U.text(88,620,S.F(L(-517),Town.class(t),pop),17)if id==here.id then
U.text(88,644,L(-518),17)push(g,316,596,146,90,L(-519),function()U.home('place')end,true)else
local mins=W.reach(here.id)[id]
U.text(88,644,mins and S.F(L(-520),S.span(mins))or L(-521),17)if Town.rail(t)then U.text(88,666,L(-522),16)end
push(g,316,596,146,90,L(-523),function()U.go('trip',id)end,true)
end
else
local c=W.raw(sel)M.pic(g,(c=='s'or c=='l')and'sea'or c=='m'and'peak'or'pine',42,640)g:rect(76,592,1,98,{fill=true})U.bold(88,590,S.T(LAND[c]),22)U.text(88,620,L(-524),17)U.text(88,644,L(-525),16)
end
end
return{{'img',0,picture}}end
scr.trip=function(to)local st,h,t=S.st,S.st.hero,Hero.town()local goal=st.towns[to]local b={{'h',S.F(L(-526),Town.name(goal))}}if to==t.id then b[#b+1]={'t',L(-527)};return b end
local path=W.route(t.id,to)if not path then b[#b+1]={'t',L(-337)};return b end
local via,km,at={},0,t.id
for _,r in ipairs(path.legs)do
at=r[1]==at and r[2]or r[1]km=km+r[3]if at~=to then via[#via+1]=Town.name(st.towns[at])end
end
b[#b+1]={'t',S.F(L(-528),S.cap(Town.class(goal)),Town.pop(goal),km,S.span(path.mins))..(#via>0 and' '..S.F(L(-529),table.concat(via,', '))or'')}
local nextId=path.first
local road=path.legs[1]if#via>0 then b[#b+1]={'t',S.F(L(-530),Town.name(st.towns[nextId]),road[3])}end
for _,mode in ipairs(W.MODES)do
local mins,fare=W.leg(road,mode)if mins then
b[#b+1]=button('go',nil,{to=nextId,mode=mode},S.cap(S.T(mode.name)),S.span(mins)..(fare>0 and' · '..S.money(fare)or''),function()M.sel=goal.cells[1];arrived(road)end)end
end
b[#b+1]={'s',L(-531)}return b
end
local sel,ward=nil,1
local NAMED={townhall=1,station=1,hospital=1,market=1,church=1}local COND={[0]={'08K','08K'},{'08L','08L'},{'08M','08M'},{'08M','08M'},{'08N','08N'},{'08N','08N'},
{'08O','08O'},{'08O','08O'},{'08P','08P'},{'08P','08P'},{'08Q','08Q'}}local WARD={{'08R','08R'},{'08S','08S'},{'08T','08T'},{'08U','08U'}}local function condLine(p)local c=Town.condOf(p);return S.F(L(-543),c,S.T(COND[c]))end
local function plotLine(t,i)local h=S.st.hero
local k,p=Town.at(t,i)if not k then return L(-544),S.F(L(-545),S.money(Town.land(t)))end
local stage,cond=Town.stageOf(p),Town.condOf(p)
if cond==0 then return L(-546)..S.lower(S.T(k.name)),L(-547)end
local s
if stage==1 then s=S.F(L(-548),Town.numOf(p))
elseif stage==2 then s=L(-549)..condLine(p)elseif k.cap>0 then s=S.F(L(-550),Town.numOf(p),k.cap)..condLine(p)else s=S.F(L(-551),Town.staff(t,i),k.jobs)..condLine(p)end
local own=Town.ownerOf(p)if own==2 then s=s..L(-552)elseif own==1 then s=s..L(-553)end
if h.home and h.home.town==t.id and h.home.plot==i then s=s..L(-554)end
if h.job and h.job.town==t.id and h.job.plot==i then s=s..L(-555)end
return S.T(k.name),s
end
scr.place=function()local st,h,t=S.st,S.st.hero,Hero.town()local nd=#t.cells
if ward>nd then ward=1 end
if sel and(sel<(ward-1)*36+1 or sel>ward*36)then sel=nil end
local function picture(g)local names={L(-539),L(-540),L(-541),L(-542)}local n=nd+1
local bw=(464-(n-1)*6)//n
for d=1,n do
local x=8+(d-1)*(bw+6)local label=d<=nd and names[d]or L(-556)
U.btn(x,88,bw,33,label,d<=nd and function()ward=d;sel=nil end or function()U.go('city')end,false,d==ward)end
local c=Art.draw(g,t,ward)U.hit(0,126,480,404,function(x,y)local q=Art.touch(x,y)sel=q and(ward-1)*36+q or nil
end)local seen={}for q=1,36 do
local i=(ward-1)*36+q
local k=Town.at(t,i)if k and Town.isOpen(t,i)then
local mine=h.home and h.home.town==t.id and h.home.plot==i and L(-557)or h.job and h.job.town==t.id and h.job.plot==i and L(-465)if mine then Art.label(g,q,mine,true)elseif NAMED[k.id]and not seen[k.id]and i~=sel then seen[k.id]=true;Art.label(g,q,S.T(k.name))end
end
end
if sel then Art.pick(g,sel-(ward-1)*36)end
U.paper(0,528,480,177)if S.said then
card(g,534,166)local lines=U.wrap(S.said,17,440)for k=1,math.min(#lines,7)do U.text(20,542+(k-1)*21,lines[k],17)end
U.hit(8,534,464,166,function()end)return
end
if sel then
local name,line=plotLine(t,sel)U.bold(16,536,name,22)local lines=U.wrap(line,17,448)for k=1,math.min(#lines,3)do U.text(16,566+(k-1)*21,lines[k],17)end
local k,p=Town.at(t,sel)local open=k and Town.isOpen(t,sel)push(g,12,644,224,52,open and L(-558)or L(-559),function()U.go('spot',sel)end,true)
if open and k.jobs>0 then push(g,244,644,224,52,L(-560),function()U.go('work')end)elseif open and k.cap>0 then push(g,244,644,224,52,L(-561),function()U.go('home')end)elseif not k or Town.condOf(p)==0 then push(g,244,644,224,52,L(-562),function()U.go('spot',sel)end)end
else
U.bold(16,536,Town.name(t)..', '..Town.class(t),22)U.text(16,566,W.natName(W.natOf(t))..(t.cap and L(-563)or'')..S.F(L(-564),Town.pop(t)),17)U.text(16,590,L(-565),16)
push(g,12,644,224,52,L(-480),function()U.go('home')end,true)push(g,244,644,224,52,L(-465),function()U.go('work')end)end
end
return{{'img',0,picture}}end
U.heavy.place=function()local t=Hero.town()if ward>#t.cells then ward=1 end
if Art.stale(t,ward)then return function()Art.ready(t,ward)end,L(-566)end
end
local function deeds(b,t,i)local h=S.st.hero
local k,p=Town.at(t,i)local back=function()end
if not k or Town.condOf(p)==0 then
if not k or Town.ownerOf(p)~=1 then
for _,id in ipairs{'hut','house'}do
local kk=K.list[K.by[id]]b[#b+1]=button('build_home',nil,{id,i},L(-567)..S.lower(S.T(kk.name)),S.money(K.cost(kk)+Town.land(t)))end
end
return
end
local own=Town.ownerOf(p)local live=h.home and h.home.town==t.id and h.home.plot==i
if own==2 then
b[#b+1]={'r',L(-568),live and L(-569)or S.money(Town.yield(t,i))..L(-472)}if Town.condOf(p)<10 then b[#b+1]=button('repair',nil,i,nil,S.money(Town.fix(t,i))..L(-570))end
if not live then b[#b+1]=button('sell',nil,i,nil,S.money(Town.price(t,i)*4//5))end
if k.cap>0 and not live and Town.isOpen(t,i)then b[#b+1]=button('move_in')end
elseif own==0 and Town.stageOf(p)~=1 then
b[#b+1]={'r',L(-571),S.money(Town.price(t,i))}
if k.cap>0 and Town.isOpen(t,i)then
b[#b+1]=button('rent',nil,i,L(-572),S.money(Town.rent(t,k,i))..L(-472))end
if k.cap>0 and k.cap<=8 and Town.numOf(p)==0 and Town.isOpen(t,i)then b[#b+1]=button('buy_home',nil,i,L(-573),S.money(Town.price(t,i)))
else b[#b+1]=button('buy',nil,i,nil,S.money(Town.price(t,i)))end
end
end
scr.spot=function(i)local st,h,t=S.st,S.st.hero,Hero.town()local name,line=plotLine(t,i)local b={{'h',name},{'t',WARD[(i-1)//36+1]and S.T(WARD[(i-1)//36+1])..'. '..line or line}}
local k=Town.at(t,i)local n=#b
if k and Town.isOpen(t,i)then
for _,a in ipairs(A.list)do
if a.tag and A.place(a,i)==i then
if a.id=='put'or a.id=='take'then
local have=a.id=='put'and h.cash or h.bank
for _,sum in ipairs{100,500,2000,have}do
if sum>0 and sum<=have and(sum~=have or(sum~=100 and sum~=500 and sum~=2000))then b[#b+1]=button(a,i,sum,S.T(a.name)..': '..S.money(sum))end
end
elseif a.id=='letter'then b[#b+1]={'b',S.T(a.name),function()U.go('people')end}elseif a.id=='build_home'then b[#b+1]={'b',S.T(a.name),function()U.go('home')end}else b[#b+1]=button(a,i)end
end
end
if h.job and h.job.town==t.id and h.job.plot==i then b[#b+1]=button('shift')end
for _,v in ipairs(Hero.vacancies(t))do
if v.plot==i then b[#b+1]=button('apply',nil,v,L(-574)..S.T(K.tier[v.tier].name),S.money(Hero.pay(t,v.tier))..L(-472))end
end
end
deeds(b,t,i)for _,fn in ipairs(U.spotMore)do fn(b,t,i)end
if#b==n then b[#b+1]={'s',L(-575)}end
b[#b+1]={'b',L(-576),function()ward,sel=(i-1)//36+1,i;U.home('place')end}return b
end
local CATS={{'home',{'08n','08n'}},{'prod',{'091','091'}},{'trade',{'092','092'}},{'fun',{'093','093'}},
{'care',{'094','094'}},{'civic',{'095','095'}},{'idle',{'096','096'}},{'land',{'097','097'}}}local function catOf(t,i)local k,p=Town.at(t,i)if not k then return'land'end
if Town.stageOf(p)==2 then return'idle'end
return k.cat
end
scr.city=function()local st,t=S.st,Hero.town()local c=Town.scan(t)local w,e,j=Town.labour(t)local b={{'h',Town.name(t)..', '..Town.class(t)},{'r',L(-584),S.F(L(-585),c.res,c.cap-c.res)},
{'r',L(-465),S.F(L(-586),j,w)},{'r',L(-587),tostring(w-e)},{'r',L(-588),W.natName(W.natOf(t))..(t.cap and L(-563)or'')},{'r',L(-589),S.money(t.gov)},{'gap',6},{'t',L(-590)}}
local n={}for i=1,#t.plots do local cat=catOf(t,i);n[cat]=(n[cat]or 0)+1 end
for _,cat in ipairs(CATS)do
if n[cat[1]]then b[#b+1]={'b',S.T(cat[2]),function()U.go('list',cat[1])end,tostring(n[cat[1]])}end
end
if Town.rail(t)then b[#b+1]={'s',L(-591)}end
return b
end
scr.list=function(cat)local t=Hero.town()local title
for _,c in ipairs(CATS)do if c[1]==cat then title=S.T(c[2])end end
local b={{'h',title}}local last
for i=1,#t.plots do
if catOf(t,i)==cat then
local k,p=Town.at(t,i)local d=(i-1)//36+1
if d~=last then last=d;b[#b+1]={'gap',6};b[#b+1]={'s',S.T(WARD[d])}end
local sub
if not k then sub=S.money(Town.land(t))else
sub=Town.condOf(p)..'/10'if Town.stageOf(p)==0 then sub=sub..' · '..(k.cap>0 and Town.numOf(p)..'/'..k.cap or Town.staff(t,i)..'/'..k.jobs)end
local own=Town.ownerOf(p)sub=sub..' · '..(own==2 and L(-592)or own==1 and L(-593)or S.money(Town.price(t,i)))
end
b[#b+1]={'b',k and(Town.condOf(p)==0 and L(-546)..S.lower(S.T(k.name))or S.T(k.name))or L(-544),function()U.go('spot',i)end,sub}end
end
return b
end
local heroTab=1
scr.hero=function()local st,h,t=S.st,S.st.hero,Hero.town()
local b={{'img',74,function(g,x,y)U.bold(x,y+2,Hero.name(h)..', '..Hero.age(),24)U.text(x,y+38,S.cap(h.job and S.T(K.tier[h.job.tier].name)or L(-594)),18)if h.look and S.Face then
S.Face.draw(g,404,y-2,0.62,h.look,Hero.age())U.hit(400,y-2,70,74,function()U.go('face')end)
end
end},{'img',50,function(g,x,y)local names={L(-595),L(-596),L(-597),L(-598)}for k=1,4 do
local bx=8+(k-1)*117
U.btn(bx,y,113,40,names[k],function()heroTab=k;U.page=1 end,false,heroTab==k)end
end}}if heroTab==2 then
b[#b+1]={'r',L(-599),S.cap(S.T(K.edu[h.edu+1]))}b[#b+1]={'bar',L(-467),h.skill}b[#b+1]={'gap',8}for i=1,6 do
b[#b+1]={'bar',S.T(Hero.STATS[i][1]),(h.stats and h.stats[i]or 4)*10,h.stats and h.stats[i]or 4}b[#b+1]={'s',S.T(Hero.STATS[i][2])}
end
b[#b+1]={'gap',8}b[#b+1]={'b',L(-600),function()U.go('face')end}return b
elseif heroTab==3 and scr.tree then
local f=scr.tree()for k=2,#f do b[#b+1]=f[k]end
b[#b+1]={'b',L(-601),function()U.go('family')end}
return b
elseif heroTab==4 then
local f=scr.fate()for k=3,#f do b[#b+1]=f[k]end
if#f<3 then b[#b+1]={'t',L(-602)}end
return b
end
local job=h.job
b[#b+1]={'b',L(-512)..(job and S.T(Town.at(st.towns[job.town],job.plot).name)..', '..S.T(K.tier[job.tier].name)
..(job.town~=t.id and' ('..Town.name(st.towns[job.town])..')'or'')or L(-603)),function()U.go('work')end,job and S.money(Hero.pay(st.towns[job.town],job.tier))..L(-472)or nil}local home=h.home
b[#b+1]={'b',L(-604)..(home and S.T(Town.at(st.towns[home.town],home.plot).name)
..(home.kin and L(-605)or home.own and L(-606)or'')..(home.town~=t.id and' ('..Town.name(st.towns[home.town])..')'or'')or L(-603)),function()U.go('home')end}b[#b+1]={'gap',6}b[#b+1]={'bar',L(-170),h.health}
b[#b+1]={'bar',L(-607),h.energy}b[#b+1]={'bar',L(-608),h.food}b[#b+1]={'bar',L(-609),h.mood}b[#b+1]={'bar',L(-610),h.clean}b[#b+1]={'gap',4}b[#b+1]={'r',L(-611),S.money(h.cash)..(h.bank>0 and L(-612)..S.money(h.bank)or'')}
b[#b+1]={'r',L(-613),S.F(L(-614),h.stock//2)}if h.ill then b[#b+1]={'t',h.ill.sev==2 and L(-615)or L(-616)}end
if h.clean<30 then b[#b+1]={'s',L(-617)}end
b[#b+1]={'gap',4}if home and home.town==t.id then b[#b+1]=button('sleep_home')else b[#b+1]={'b',L(-618),function()U.go('home')end}end
return b
end
scr.deals=function()local b={{'h',L(-439)}}local g={'g',{L(-465),function()U.go('work')end}}for _,c in ipairs(A.CATS)do g[#g+1]={S.T(c[2]),function()U.go('cat',c[1])end}end
g[#g+1]={L(-480),function()U.go('home')end}
g[#g+1]={L(-492),function()U.go('people')end}g[#g+1]={L(-581),function()U.go('city')end}for _,e in ipairs(U.dealsMore)do if not e[3]or e[3]()then g[#g+1]={S.T(e[1]),function()U.go(e[2])end}end end
b[#b+1]=g
local h=S.st.hero
local far=Hero.rumour(Hero.town())
if not h.job and far then b[#b+1]={'s',S.F(L(-475),Town.name(far))}end
return b
end
scr.journal=function()local b={{'h',L(-440)}}for _,n in ipairs(S.st.news)do
local d=n[1]b[#b+1]={'s',(d%28+1)..'.'..string.format('%02d',d%336//28+1)..'.'..(S.st.y0+d//336)}b[#b+1]={'t',S.newsText(n)}end
if#S.st.news==0 then b[#b+1]={'t',L(-619)}end
return b
end
scr.menu=function()
local mem=ctx and ctx.gc and ctx.gc.count and ctx.gc:count()or 0
if mem<100000 then mem=mem*1024 end
return{{'h',L(-620)},{'b',S.ru and'English'or'Русский',function()S.setLang(not S.ru)end},{'b',L(-621),function()S.note(S.save()and L(-622)or L(-623))end},
{'b',L(-624),function()U.go('creator')end},{'gap',10},{'r',L(-625),S.ver},{'r',L(-626),string.format('%d',mem//1024)..L(-627)},{'r',L(-628),tostring(S.bankMode or'-')},{'r',L(-629),tostring(Hero.age())}}
end
scr.dead=function()local h=S.st.hero
local d=h.dead
return{{'h',L(-630)},{'t',S.F(L(-631),d.age,S.T(Hero.CAUSE[d.cause]or Hero.CAUSE.ill),Town.name(S.st.towns[d.town]))},
{'r',L(-599),S.T(K.edu[h.edu+1])},{'r',L(-632),tostring(h.shifts)},{'r',L(-633),S.money(h.cash+h.bank)},{'gap',10},{'b',L(-457),function()U.home('start')end}}
end
end
do
local S=Sim
local L,U,Hero,Face,P=S.L,S.U,S.Hero,S.Face,S.People
local scr=U.screens
local clamp=S.clamp
local C={year=1900,place=2,code='',origin=1,nations=3}S.Create=C
for _,n in ipairs{'creator','letter','face','world','code','origin'}do U.bare[n]=true;U.plain[n]=true end
local g
local function head(s)U.bold(16,12,s,24);g:line(0,50,480,50);g:line(0,51,480,51)end
local function btn(x,y,w,h,label,fn,heavy)U.btn(x,y,w-2,h-3,label,fn,heavy)end
local function card(x,y,w,h,fn)U.round(x,y,w,h);if fn then U.hit(x,y,w,h,fn)end end
local function page(fn)return{{'img',10,function(canvas)g=canvas;fn()end}}end
local function turn(x,y,w,h,left,fn)U.round(x,y,w-2,h-3);U.foot(x,y,w-2,h-3);U.chevron(x+w//2,y+h//2-1,left);U.hit(x,y,w,h,fn)end
local function scale(x,y,w,i,n,lo,hi,set)local at=x+(w-1)*(i-1)//(n-1)U.fill(x,y+12,at-x,5);g:rect(x,y+12,w,5)local marks=n>21 and 21 or n
for k=1,marks do local t=x+(w-1)*(k-1)//(marks-1);g:line(t,y+19,t,y+24)end
U.fill(at-9,y,19,29);U.paper(at-7,y+2,15,25)for k=-3,3,3 do g:line(at+k,y+7,at+k,y+21)end
U.text(x-4,y+30,lo,16);U.text(x+w+4-U.width(hi,16),y+30,hi,16)local x0=math.max(0,x-14)
U.hit(x0,y-8,math.min(479,x+w+14)-x0,52,function(px)set(clamp(((px-x)*(n-1)+(w-1)//2)//(w-1)+1,1,n))end)end
local function rollName(p)p.n,p.s,p.name=Face.dice(12),Face.dice(16),nil end
function C.reroll()local p={sex=Face.dice(2),stats={2,2,2,2,2,2}}
p.age=16+math.min(Face.dice(40),Face.dice(40))rollName(p)for _=1,Hero.POINTS-12 do
local k=Face.dice(6)while p.stats[k]>=Hero.TOP do k=k%6+1 end
p.stats[k]=p.stats[k]+1
end
p.look=Face.random(p.sex)C.p=p
return p
end
local function free(p)local s=p.stats;return Hero.POINTS-(s[1]+s[2]+s[3]+s[4]+s[5]+s[6])end
local function years(n)if not S.ru then return n..(n==1 and' year'or' years')end
local d,dd=n%10,n%100
return n..((d==1 and dd~=11)and' год'or(d>=2 and d<=4 and(dd<12 or dd>14))and' года'or' лет')end
S.years=years
scr.creator=function()local p=C.p or C.reroll()return page(function()
local left=free(p)head(L(-438))card(8,66,464,114)Face.draw(g,18,70,0.95,p.look,p.age)U.bold(130,74,Hero.name(p),22)U.text(130,104,(p.sex==1 and L(-634)or L(-635))..' · '..years(p.age),18)btn(130,132,165,44,L(-636),function()C.edit=Hero.name(p);C.lat=not S.ru;C.cap=false;U.go('letter')end)
btn(300,132,164,44,L(-600),function()U.go('face')end)U.hit(12,68,112,108,function()U.go('face')end)btn(8,186,148,48,L(-637),C.reroll)btn(160,186,148,48,L(-638),function()p.sex=3-p.sex;p.look=Face.random(p.sex);if not p.name then rollName(p)end end)
btn(312,186,78,48,L(-639),function()p.age=clamp(p.age-1,17,65)end)btn(394,186,78,48,L(-640),function()p.age=clamp(p.age+1,17,65)end)for i=1,6 do
local y=246+(i-1)*66
U.bold(14,y+6,S.T(Hero.STATS[i][1]),20)U.bold(186,y+5,tostring(p.stats[i]),22)
U.text(14,y+32,S.T(Hero.STATS[i][2]),16)btn(224,y,60,56,'-',function()p.stats[i]=math.max(1,p.stats[i]-1)end)for k=1,Hero.TOP do local x=278+k*15;if k<=p.stats[i]then U.fill(x,y+18,9,20)else g:rect(x,y+18,9,20)end end
btn(410,y,60,56,'+',function()if left<=0 then S.note(L(-641))
elseif p.stats[i]<Hero.TOP then p.stats[i]=p.stats[i]+1
else S.note(L(-642))end
end)end
if S.said then
U.paper(8,644,464,64);g:rect(8,644,464,64);U.fill(8,644,5,64)
for k,line in ipairs(U.wrap(S.said,18,440))do if k<=2 then U.text(22,650+(k-1)*26,line,18)end end
else
U.mid(0,480,650,L(-643)..left,21,true)U.mid(0,480,680,L(-644),16)
end
btn(8,722,148,66,L(-441),function()U.back()end)btn(164,722,308,66,L(-645),function()if left>0 and not p.warned then p.warned=true;S.note(L(-646));return end
U.go('world')end,true)end)end
scr.letter=function()return page(function()head(L(-647))card(10,74,460,66)U.mid(10,460,94,C.edit..'_',24,true)local lo=C.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local up=C.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local alpha=C.cap and up or lo
local step=C.lat and 1 or 2
local function add(ch)local _,len=C.edit:gsub('[^\128-\191]','')if len<24 then C.edit=C.edit..ch;C.cap=(ch==' 'or ch=='-')end
end
for j=1,#alpha//step do
local ch=alpha:sub(1+(j-1)*step,j*step)btn(6+((j-1)%7)*67,156+(j-1)//7*68,66,66,ch,function()add(ch)end)end
btn(8,510,102,60,C.lat and'АБВ'or'ABC',function()C.lat=not C.lat end)btn(114,510,96,60,C.cap and'abc'or'ABC',function()C.cap=not C.cap end)
btn(214,510,168,60,L(-648),function()add(' ')end)btn(386,510,86,60,'-',function()add('-')end)btn(8,576,224,60,L(-649),function()C.edit='';C.cap=true end)btn(238,576,234,60,L(-650),function()C.edit=C.edit:gsub('[^\128-\191][\128-\191]*$','');if C.edit==''then C.cap=true end end)
btn(8,646,168,68,L(-651),function()U.back()end)btn(182,646,290,68,L(-652),function()local s=C.edit:match('^%s*(.-)%s*$')local p=C.who or C.p
if s~=''and p then p.name=s end
C.who=nil
U.back()end,true)end)end
scr.face=function()local live=S.st and S.st.hero and not C.p
local p=live and S.st.hero or C.p
if not p then return{{'t',''}}end
return page(function()local f=Face.parse(p.look)local age=C.old and 70 or p.age or Hero.age()head(L(-653))g:rect(144,62,192,206);Face.draw(g,160,84,1.6,p.look,age)btn(8,84,128,60,L(-637),function()p.look=Face.random(p.sex or 1)end)
btn(344,84,128,60,C.old and L(-595)or L(-654),function()C.old=not C.old end)for k,d in ipairs(Face.PARTS)do
local x,y=8+(k-1)%2*236,278+(k-1)//2*72
local function by(n)f[k]=(f[k]-1+n)%d[2]+1;p.look=table.concat(f,'.')end
U.mid(x,228,y,S.T(d[1]),16)
turn(x,y+20,72,46,true,function()by(-1)end)U.mid(x+72,84,y+33,f[k]..' / '..d[2],18,true)turn(x+156,y+20,72,46,false,function()by(1)end)end
btn(8,724,464,64,L(-652),function()C.old=nil;if live then S.save()end;U.back()end,true)end)end
local ERA={
{1925,{'0AF','0AF'}},{1945,{'0AG','0AG'}},{1970,{'0AH','0AH'}},
{9999,{'0AI','0AI'}},}local LO,HI=1900,1960
local BUMP={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local function sketch(x,y,w,h)g:rect(x,y,w,h);g:rect(x+3,y+3,w-6,h-6)
local cx,cy=x+w//2,y+h//2
local rx,ry=(w//2-14)*0.6,(h//2-12)*0.6
local function rim(a,k)local n=math.floor(a)%20
local r=(BUMP[n+1]+(BUMP[(n+1)%20+1]-BUMP[n+1])*(a-math.floor(a)))/100*k
local t=a*math.pi/10
return math.floor(cx+rx*r*math.cos(t)+0.5),math.floor(cy+ry*r*math.sin(t)+0.5)
end
for e=1,3 do
local pts={}for a=0,20 do local u,v=rim(a,1+(e-1)*4/rx);pts[#pts+1],pts[#pts+2]=u,v end
if e==1 then g:polyline(pts)else for a=e,19,2 do g:line(pts[a*2-1],pts[a*2],pts[a*2+1],pts[a*2+2])end end
end
for t=1,S.W.TOWNS do
local u,v=rim(20*((t*0.618)%1),0.25+0.6*((t*0.414+0.1)%1))
if t==1 then U.fill(u-3,v-3,7,7);U.paper(u-1,v-1,3,3)else U.fill(u-1,v-1,3,3)end
end
end
scr.world=function()return page(function()C.year=clamp(C.year,LO,HI)head(L(-659))sketch(8,68,184,124)local era;for _,e in ipairs(ERA)do if C.year<e[1]then era=S.T(e[2]);break end end
for k,line in ipairs(U.wrap(era,18,264))do if k<=3 then U.text(204,74+(k-1)*24,line,18)end end
U.text(204,150,S.F(L(-660),S.W.TOWNS,S.W.w*S.W.KM,S.W.h*S.W.KM),16)U.text(204,172,L(-661),16)
U.text(14,206,L(-662),19);U.bold(168,205,tostring(C.year),20)scale(92,236,296,C.year-LO+1,HI-LO+1,tostring(LO),tostring(HI),function(k)C.year=LO+k-1 end)btn(8,226,60,50,'-1',function()C.year=math.max(LO,C.year-1)end)btn(412,226,60,50,'+1',function()C.year=math.min(HI,C.year+1)end)
U.text(14,300,L(-663),19);U.bold(168,299,tostring(C.nations),20)scale(26,330,428,C.nations,6,'1','6',function(k)C.nations=k end)U.text(14,388,L(-664),16)
card(8,420,464,62,function()U.go('code')end)U.text(22,309+120,L(-665),19);U.bold(168,428,C.code==''and L(-666)or C.code,20)U.text(22,454,L(-667),16)
U.chevron(452,451)btn(8,722,148,66,L(-441),function()U.back()end)btn(164,722,308,66,L(-668),function()U.go('origin')end,true)end)end
scr.code=function()return page(function()head(L(-665))for k,line in ipairs(U.wrap(L(-669),20,444))do U.text(17,68+(k-1)*26,line,20)end
card(8,190,464,78)U.mid(8,464,212,C.code==''and L(-666)or C.code..(#C.code<6 and'_'or''),30,true)for k=1,12 do
local x,y=8+(k-1)%3*157,292+(k-1)//3*88
if k==12 then turn(x,y,150,80,true,function()C.code=C.code:sub(1,-2)end)else
local s=k==10 and L(-670)or k==11 and'0'or tostring(k)
btn(x,y,150,80,s,function()if k==10 then C.code=''elseif#C.code<6 then C.code=C.code..s end end)end
end
btn(8,722,464,66,L(-652),function()U.back()end,true)end)end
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
local e=q and q[1]local d=e and Scene.defs[e.id]if not d then return{{'h',L(-671)},{'b',L(-672),function()U.back()end}}end
local a=e.a
local b={{'h',val(d.t,a)}}local who=d.who and d.who(a)
if who and S.Face then b[#b+1]={'img',96,function(g,x,y)S.Face.who(g,x,y,0.8,who);U.bold(x+96,y+30,S.People.name(who),20)end}end
if e.out then
b[#b+1]={'t',e.out}b[#b+1]={'gap',10}b[#b+1]={'b',L(-672),done}return b
end
b[#b+1]={'t',val(d.x,a)}
b[#b+1]={'gap',10}for _,o in ipairs(d.o or{{{'0AW','0AW'}}})do
local no=o.can and o.can(a)b[#b+1]={'b',val(o[1],a),function()local out=o[2]and o[2](a)if S.st.hero.dead then S.forget();U.home('dead');return end
if out==false then return end
if type(out)=='string'and out~=''then e.out=out else done()end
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
local OWN={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local p=setmetatable({},{__index=function(_,k)local h=hero()if k=='cash'then return h.cash//RATE
elseif k=='debt'then return(h.debt or 0)//RATE
elseif k=='stress'then return 100-h.mood
elseif k=='weeksExp'then return h.shifts//6
elseif k=='home'or k=='startCid'then return h.born or h.town
elseif k=='edu'then return h.edu+1
elseif k=='rations'then return h.stock//2
elseif OWN[k]then return h[k]end
return h.old and h.old[k]
end,__newindex=function(_,k,v)local h=hero()if k=='cash'then
local d=v*RATE-h.cash//RATE*RATE
if d>0 then S.pay('world','hero',d,'story')elseif d<0 then S.pay('hero','world',min(h.cash,-d),'story')end
elseif k=='debt'then h.debt=v>0 and v*RATE or nil
elseif k=='stress'then h.mood=clamp(100-v,0,100)
elseif k=='energy'or k=='mood'then h[k]=clamp(v,0,100)elseif k=='health'then h.health=clamp(v,1,Hero.top())elseif k=='home'then h.born=v
elseif k=='edu'then h.edu=clamp(max(h.edu,v-1),0,3)elseif k=='rations'then h.stock=v*2
elseif k=='housing'then if v=='none'then Story.homeless(h)end
elseif k=='noKin'then h.noKin=v;if v then Story.alone(h)end
elseif OWN[k]then h[k]=v
else h.old=h.old or{};h.old[k]=v end
end})function Story.alone(h)for i=#h.pp,1,-1 do if h.pp[i].kin then table.remove(h.pp,i)end end
if h.home and h.home.kin then h.home=nil end
end
function Story.homeless(h)if h.home and not h.home.own then h.home=nil end end
local function at(cid)return hero().town==cid end
local function pay(_,n)local h=hero()if h.cash<n*RATE then S.note(S.F(L(-180),S.money(n*RATE)));return false end
S.pay('hero','world',n*RATE,'story')
return true
end
local function giveHome(cid,cond)local h,t=hero(),S.st.towns[cid]local best
for i=1,#t.plots do
local k,q=Town.at(t,i)if k and k.cap>0 and k.cap<=8 and Town.isOpen(t,i)and Town.ownerOf(q)==0 then best=i;break end
end
if not best then return end
local q=t.plots[best]
S.st.outside=S.st.outside+Town.numOf(q)t.plots[best]=Town.setCond((q&~(255<<8))|2<<16,cond)Town.touch(t)h.home={town=cid,plot=best,own=true}end
local function owned(cid)local h=hero()local home=h.home
if home and home.own and home.town==cid then return{cond=Town.condOf(S.st.towns[cid].plots[home.plot])}end
end
local function worked(_,s,weeks)return hero().shifts-(s.wk or 0)>=weeks*6 end
local function calm(_,n)Hero.fx({mood=n})end
local function fame(cid,n)local h=hero();h.fame=h.fame or{};h.fame[cid]=(h.fame[cid]or 0)+n end
local function familyDebt()return(hero().debt or 0)//RATE end
local function addMod(cid,m)fame(cid,5)end
local Civic={refresh=function()end,economy=function()end}local function nearTown(cid,nth,pred)local seen,row,k,found={[cid]=true},{cid},1,{}while row[k]do
local a=row[k];k=k+1
for _,r in ipairs(W.roadsOf(a))do
local b=r[1]==a and r[2]or r[1]
if not seen[b]then
seen[b]=true;row[#row+1]=b
local t=S.st.towns[b]if not pred or pred({class=Town.pop(t)>=400 and 2 or 1})then found[#found+1]=b end
end
end
end
return found[min(nth,#found)]or row[min(nth+1,#row)]or cid
end
local function befriend(ru,en,role,cid,trust)
local h=hero()local fem=ru:find('Анна')or ru:find('Вера')or ru:find('сестра')or ru:find('Марта')or ru:find('тётя')or false
local q={name={ru,en},role=role,f=fem and true or false,n=1,s=1,age=30+S.hash(#ru,cid)%30,town=cid,rel=trust,met=S.st.day,lent=0,home=0,work=0}
h.pp[#h.pp+1]=q
return q
end
local function kinRoom(cid)local h,t=hero(),S.st.towns[cid]h.noKin=nil;h.born=cid
local q=befriend('Сестра','Your sister',L(-673),cid,85)q.f,q.kin=true,3
for i=1,#t.plots do
local k=Town.at(t,i)if k and k.cap>0 and Town.isOpen(t,i)then q.home=i;h.home={town=cid,plot=i,kin=true};break end
end
end
local function say(tag,ru,en)S.news({ru,en},0)end
local THINGS={[4]={'0AY','0AY'},[15]={'0AZ','0AZ'},[16]={'0Aa','0Aa'},[17]={'0Ab','0Ab'}}local Items=setmetatable({def=function(id)local t=THINGS[id];return{id,t[1],t[2]}end,syncHousing=function()end,
bag=setmetatable({},{__newindex=function(_,id,n)local h=hero();h.things=h.things or{};h.things[id]=n end,__index=function(_,id)local h=hero();return h.things and h.things[id]end})},{__index=function(_,k)local h=hero();if k=='lease'then return h.home and h.home.rent and h.home.town==h.town and h.home or nil end end})
local function openCase(cid,title,sum)local h=hero()local fine=min(h.cash,sum*RATE)if fine>0 then S.pay('hero',{cid,'gov'},fine,'fine')end
Hero.fx({mood=-20})S.news({'0Ac','0Ac'},0,title,S.money(fine))end
local V=setmetatable({EduLaw={openCase=openCase},rollHero=function(n)return S.rnd(n)end},
{__index=function(_,k)local h=hero();if k=='elapsed'then return S.st.day elseif k=='hero'then return h.town elseif k=='Jobs'then return{current=h.job}end end,__newindex=function(_,k,v)if k=='err'then S.note(v)end end})local WS={S=function(id)return id end,Cities=function()return S.st.towns end}
local Wold=W
W=setmetatable(WS,{__index=Wold})local HeroOld=Hero
Hero=setmetatable({gainCraft=function(_,craft,n)local h=hero();h.skill=min(100,h.skill+(n+1)//2)end},{__index=HeroOld})local function ranked()local o={};for id,t in ipairs(S.st.towns)do o[#o+1]={id,Town.pop(t)}end;table.sort(o,function(a,b)return a[2]<b[2]end);return o end
local function village()local o=ranked();return o[1+S.rnd(max(1,#o//5))][1]end
local function richTown()return 1 end
local function poorTown()local o=ranked();return o[#o//3+S.rnd(max(1,#o//5))][1]end
local function millTown()local o=ranked();return o[#o-S.rnd(3)][1]end
local ORIGINS={{id='plain',story='letter',t={'0Ad','0Ad'},d={'0Ae','0Ae'}},{id='village',story='road',native=true,pick=village,t={'0Af','0Af'},
d={'0Ag','0Ag'},go=function(p)p.cash,p.bagType,p.rations,p.edu,p.familyTier,p.meds=6,0,4,1,1,0
Hero.gainCraft(p,8,14);p.housing,p.homeCid='relatives',p.home
end},{id='ruins',story='rebuild',native=true,pick=poorTown,t={'0Ah','0Ah'},
d={'0Ai','0Ai'},go=function(p,cid)p.cash,p.rations,p.noKin=16,3,true
addMod(cid,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})giveHome(cid,2)Hero.gainCraft(p,4,8)
end},{id='lame',story='own_way',pick=richTown,t={'0Aj','0Aj'},d={'0Ak','0Ak'},go=function(p)p.cash=110;p.traits.lame=true;Items.bag[15]=1;p.stats[6]=min(10,p.stats[6]+1)end},
{id='face',story='own_way',pick=richTown,t={'0Al','0Al'},d={'0Am','0Am'},go=function(p)p.cash=95;p.traits.scar=true;p.stats[2]=min(10,p.stats[2]+1)end},
{id='lungs',story='own_way',pick=millTown,t={'0An','0An'},d={'0Ao','0Ao'},go=function(p)p.cash=58;p.traits.lungs=true;p.meds=2;p.health=78;p.chronic=1 end},
{id='deaf',story='own_way',native=true,t={'0Ap','0Ap'},d={'0Aq','0Aq'},go=function(p,cid)p.cash=40;p.traits.deaf=true;Hero.gainCraft(p,7,26)befriend('Мастер Аким','Master Akim',L(-693),cid,48)
end},{id='debt',story='debt',native=true,t={'0As','0As'},d={'0At','0At'},go=function(p,cid)p.cash=24;p.familyTier=1
p.debt=180
end},{id='prison',story='second',t={'0Au','0Au'},
d={'0Av','0Av'},go=function(p,cid)p.cash,p.traits.record,p.noKin,p.housing,p.homeCid=11,true,true,'none',0
p.stats[1]=min(10,p.stats[1]+1);p.tent=true;p.rations=3
befriend('Гриша Сиплый','Hoarse Gregory',L(-698),cid,40)
end},{id='heir',story='house',t={'0Ax','0Ax'},d={'0Ay','0Ay'},go=function(p,cid)p.cash,p.noKin=20,true
giveHome(cid,1)end},{id='refugee',story='stranger',foreign=true,t={'0Az','0Az'},
d={'0A+','0A+'},go=function(p)p.cash,p.traits.foreign,p.noKin,p.housing,p.homeCid=9,true,true,'none',0
p.tent,p.rations=true,4;p.stats[2]=min(10,p.stats[2]+1)end},{id='orphan',story='sibling',t={'0A-','0A-'},
d={'0B0','0B0'},go=function(p)p.cash,p.noKin,p.familyTier,p.housing,p.homeCid=19,true,1,'none',0 end},{id='soldier',story='comrade',t={'0B1','0B1'},
d={'0B2','0B2'},go=function(p,cid)p.cash,p.bagType,p.rations,p.chronic,p.stress,p.health=22,3,5,1,38,80
p.stats[1],p.stats[2]=min(10,p.stats[1]+1),min(10,p.stats[2]+1);p.tent=true;p.traits.shell=true
end},{id='sailor',story='shore',t={'0B3','0B3'},d={'0B4','0B4'},go=function(p,cid)p.cash,p.noKin,p.housing,p.homeCid,p.bagType=46,true,'none',0,2
Hero.gainCraft(p,6,16);Hero.gainCraft(p,4,8)befriend('Боцман Рябой','Pockmarked Boatswain',L(-709),cid,42)end},{id='outcast',story='will',native=true,pick=richTown,t={'0B6','0B6'},d={'0B7','0B7'},
go=function(p)p.cash,p.familyTier,p.noKin,p.outcast,p.edu=14,3,true,true,max(3,p.edu or 1);p.housing,p.homeCid='none',0;p.stats[5]=min(10,p.stats[5]+1)end},{id='artist',story='canvas',t={'0B8','0B8'},d={'0B9','0B9'},
go=function(p)p.cash,p.familyTier,p.rations=12,1,1;p.stats[6]=min(10,p.stats[6]+2);p.mood=60;Hero.gainCraft(p,5,18)end},{id='exile',story='exile',foreign=true,t={'0BA','0BA'},d={'0BB','0BB'},
go=function(p)p.cash,p.traits.foreign,p.traits.record,p.noKin,p.housing,p.homeCid=30,true,true,true,'none',0
p.edu=max(3,p.edu or 1);Hero.gainCraft(p,15,20);p.rations=3
end},{id='farmer',story='land',native=true,pick=village,t={'0BC','0BC'},
d={'0BD','0BD'},go=function(p,cid)p.cash,p.rations,p.familyTier,p.noKin=18,6,1,true
Hero.gainCraft(p,8,24)giveHome(cid,5)p.debt=140
end},}Story.ORIGINS=ORIGINS
local TRAITS={lame={{'0BE','0BE'},{'0BF','0BF'}},
scar={{'0BG','0BG'},{'0BH','0BH'}},lungs={{'0An','0An'},{'0BI','0BI'}},
deaf={{'0Ap','0Ap'},{'0BJ','0BJ'}},shell={{'0BK','0BK'},{'0BL','0BL'}},
record={{'0BM','0BM'},{'0BN','0BN'}},foreign={{'0BO','0BO'},{'0BP','0BP'}},
}Story.TRAITS=TRAITS
local NEXT={{{'0AW','0AW'}}}local STORIES={letter={t={'0BQ','0BQ'},{x={'0BR',
'0BR'},o={{{'0BS','0BS'}}},aim={'0BT','0BT'},
start=function(s,cid)s.cid=nearTown(cid,2)end,done=function(p,s)return at(s.cid)end},{x={'0BU','0BU'},
o={{{'0BV','0BV'},function(p)p.cash=p.cash+30 end},{{'0BW','0BW'},function(p,s)befriend('Савва','Savva',L(-737),s.cid,62);p.hasRec=true;calm(p,10);s.n=1 end},{{'0BY','0BY'},function(p,s)befriend('Савва','Savva',L(-737),s.cid,45);Hero.gainCraft(p,9,10);Hero.gainCraft(p,8,6);s.n=2 end}},
aim={'0BZ','0BZ'},done=function(p,s)return V.elapsed-s.day>=60 end},{x={'0Ba',
'0Ba'},o={{{'0Bb','0Bb'},function(p,s)p.cash=p.cash+(s.n==1 and 70 or s.n==2 and 45 or 12);calm(p,15)end}}}},
road={t={'0Bc','0Bc'},{x={'0Bd','0Bd'},
o=NEXT,aim={'0Be','0Be'},start=function(s,cid)s.home=cid;s.cid=nearTown(cid,1,function(t)return t.class>=2 end)end,done=function(p)return p.cash>=25 end},{x={'0Bf',
'0Bf'},o={{{'0Bg','0Bg'},function(p,s)if not pay(p,20)then return false end
addMod(s.home,{clean=3,care=1,left=1,total=0});Civic.refresh();fame(s.home,20);p.energy=max(5,p.energy-20);s.n=1;calm(p,10)say(L(-747),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0Bi','0Bi'}}},
aim={'0Bj','0Bj'},done=function(p,s)return at(s.cid)end},{x={'0Bk',
'0Bk'},o=NEXT,aim={'0Bl','0Bl'},done=function(p,s)return Items.lease~=nil and worked(p,s,4)end},
{x={'0Bm','0Bm'},
o={{{'0Bn','0Bn'},function(p,s)befriend('Земляк Тихон','Tikhon from home',L(-754),s.cid,58);calm(p,12)end},{{'0Bp','0Bp'},function(p,s)if not pay(p,15)then return false end;fame(s.home,15);calm(p,18)end}}}},
rebuild={t={'0Bq','0Bq'},{x={'0Br','0Br'},
o={{{'0Bs','0Bs'},function(p,s)p.energy=max(5,p.energy-25);fame(s.home,8)end}},start=function(s,cid)s.home=cid;s.cid=cid end,aim={'0Bt','0Bt'},
done=function(p,s)local h=owned(s.home);return worked(p,s,3)or(h and h.cond>=4)end},{x={'0Bu','0Bu'},
o={{{'0Bv','0Bv'},function(p,s)if not pay(p,15)then return false end;addMod(s.home,{clean=4,econ=6,left=1,total=0});Civic.refresh();fame(s.home,15)end},{{'0Bw','0Bw'},function(p,s)if not pay(p,15)then return false end;addMod(s.home,{care=4,econ=6,left=1,total=0});Civic.refresh();fame(s.home,15)end},
{{'0Bx','0Bx'},function(p,s)if not pay(p,5)then return false end;addMod(s.home,{safe=4,econ=6,left=1,total=0});Civic.refresh();fame(s.home,12);p.stress=clamp(p.stress+8,0,100)end}},aim={'0By','0By'},done=function(p,s)return V.elapsed-s.day>=150 and at(s.home)end},
{x={'0Bz','0Bz'},
o={{{'0B+','0B+'},function(p,s)fame(s.home,35);p.hasRec=true end},{{'0B-','0B-'},function(p)calm(p,20)end}}}},own_way={t={'0C0','0C0'},
{x={'0C1','0C1'},
o={{{'0C2','0C2'}}},aim={'0BT','0BT'},start=function(s,cid)s.cid=nearTown(cid,1,function(t)return t.class>=2 or(t.now or 0)>0 end)end,done=function(p,s)return at(s.cid)end},{x={'0C3',
'0C3'},o={{{'0C4','0C4'},function(p)Hero.gainCraft(p,7,14);Hero.gainCraft(p,11,10)end},
{{'0C5','0C5'},function(p)if not pay(p,10)then return false end
local id=p.traits.lame and 15 or p.traits.deaf and 16 or p.traits.lungs and 17 or 4
Items.bag[id]=1
say(L(-774),'Вам сделали: '..Items.def(id)[2]..'.','They made you: '..Items.def(id)[3]..'.')
end},{{'0C7','0C7'},function(p,s)befriend('Вера из артели','Vera of the workshop',L(-776),s.cid,64);p.hasRec=true;calm(p,10)end}},aim={'0C9','0C9'},done=function(p,s)return worked(p,s,12)end},
{x={'0CA','0CA'},
o={{{'0CB','0CB'},function(p)local c=W.S(V.hero)or p.startCid;befriend('Ученик Мишка','Misha the pupil',L(-780),c,60);fame(c,12);calm(p,20)end},{{'0CD','0CD'},function(p)calm(p,10)end}}}},
debt={t={'0CE','0CE'},{x={'0CF','0CF'},
o=NEXT,aim={'0CG','0CG'},start=function(s,cid)s.cid=cid end,done=function()return familyDebt()<=90 end},{x={'0CH',
'0CH'},o={{{'0CI','0CI'},function(p,s)p.debt=0
if V.rollHero(100)<=40 then V.EduLaw.openCase(s.cid,L(-787),70,14,3);V.err=L(-788)
else V.err=L(-789)end
end},{{'0CM','0CM'},function(p)calm(p,5);p.hasRec=true end}},aim={'0CN','0CN'},done=function()return familyDebt()<=0 end},
{x={'0CO','0CO'},
o={{{'0CP','0CP'},function(p,s)calm(p,30);befriend('Лазарь','Lazar',L(-794),s.cid,60)end}}}},comrade={t={'0CR','0CR'},{x={'0CS',
'0CS'},o={{{'0CT','0CT'}},{{'0CU','0CU'},function(p,s)s.n=1;p.stress=clamp(p.stress+8,0,100)end}},
start=function(s,cid)s.cid=nearTown(cid,2)end,aim={'0BT','0BT'},done=function(p,s)return at(s.cid)end},{x={'0CV',
'0CV'},o={{{'0CW','0CW'},function(p,s)befriend('Марфа, вдова Андрея','Martha, Andrew\'s widow',L(-801),s.cid,58);calm(p,12);s.n=2 end},
{{'0CY','0CY'},function(p,s)befriend('Марфа, вдова Андрея','Martha, Andrew\'s widow',L(-801),s.cid,48);p.stress=clamp(p.stress+6,0,100)end},{{'0CZ','0CZ'},function(p,s)if not pay(p,15)then return false end;befriend('Марфа, вдова Андрея','Martha, Andrew\'s widow',L(-801),s.cid,52);calm(p,6)end}},
aim={'0Ca','0Ca'},done=function(p,s)return worked(p,s,8)end},{x={'0Cb',
'0Cb'},o={{{'0Cc','0Cc'},function(p)p.traits.shell=nil;p.chronic=0;calm(p,25)end},
{{'0Cd','0Cd'},function(p)if not pay(p,8)then return false end;p.traits.shell=nil;calm(p,22);p.hasRec=true end}}}},shore={t={'0Ce','0Ce'},{x={'0Cf',
'0Cf'},o=NEXT,start=function(s,cid)s.cid=nearTown(cid,2)end,aim={'0Cg','0Cg'},done=function(p,s)return Items.lease~=nil and worked(p,s,4)end},
{x={'0Ch','0Ch'},
o={{{'0Ci','0Ci'}},{{'0Cj','0Cj'},function(p)p.stress=clamp(p.stress+5,0,100)end}},aim={'0BT','0BT'},done=function(p,s)return at(s.cid)end},{x={'0Ck',
'0Ck'},o={{{'0Cl','0Cl'},function(p)p.cash=p.cash+65;calm(p,10)end},
{{'0Cm','0Cm'},function(p,s)befriend('Боцман Рябой','Pockmarked Boatswain',L(-817),s.cid,72);fame(s.cid,25);p.cash=p.cash+20;calm(p,20)end}}}},will={t={'0Co','0Co'},
{x={'0Cp','0Cp'},
o=NEXT,start=function(s,cid)s.cid=cid end,aim={'0Cq','0Cq'},done=function(p,s)return worked(p,s,10)end},{x={'0Cr',
'0Cr'},o={{{'0Cs','0Cs'},function(p,s)s.n=1;calm(p,6)end},{{'03u','03u'},function(p,s)s.n=2 end},{{'0Ct','0Ct'},function(p,s)s.n=3;p.stress=clamp(p.stress+10,0,100)end}},
aim={'0Cu','0Cu'},done=function(p,s)return V.elapsed-s.day>=60 end},{x={'0Cv',
'0Cv'},
o={{{'0Cw','0Cw'},function(p)p.cash=p.cash+150;calm(p,10)end},{{'0Cx','0Cx'},function(p,s)addMod(s.cid,{care=3,left=1,total=0});Civic.refresh();fame(s.cid,35);p.hasRec=true;calm(p,22)end}}}},
canvas={t={'0Cy','0Cy'},{x={'0Cz','0Cz'},
o={{{'0C+','0C+'}}},start=function(s,cid)s.cid=nearTown(cid,2,function(t)return t.class>=2 end)end,aim={'0BT','0BT'},done=function(p,s)return at(s.cid)end},{x={'0C-',
'0C-'},o={{{'0D0','0D0'},function(p,s)p.cash=p.cash+28;p.energy=max(5,p.energy-20);fame(s.cid,8);s.n=1 end},
{{'0D1','0D1'},function(p,s)Hero.gainCraft(p,13,15);p.hasRec=true;s.n=2;calm(p,8)end},{{'0D2','0D2'},function(p,s)if not pay(p,30)then return false end;s.n=3;calm(p,18)end}},
aim={'0D3','0D3'},done=function(p,s)return V.elapsed-s.day>=150 end},{x={'0D4',
'0D4'},o={{{'0D5','0D5'},function(p)p.cash=p.cash+120;fame(W.S(V.hero)or p.startCid,20);calm(p,10)end},
{{'0D6','0D6'},function(p)fame(W.S(V.hero)or p.startCid,35);calm(p,28)end}}}},exile={t={'0D7','0D7'},{x={'0D8',
'0D8'},o={{{'0D9','0D9'}},{{'0DA','0DA'},function(p)calm(p,6)end}},start=function(s,cid)s.cid=cid end,
aim={'0DB','0DB'},done=function(p,s)return worked(p,s,12)end},{x={'0DC',
'0DC'},o={{{'0DD','0DD'},function(p,s)s.n=1;fame(s.cid,25);p.traits.record=nil;Hero.gainCraft(p,15,8)end},
{{'0DE','0DE'},function(p,s)s.n=2;p.traits.record=nil;p.cash=p.cash+25;p.mood=max(0,p.mood-25)end},{{'0DF','0DF'},function(p,s)s.n=3;p.stress=clamp(p.stress+8,0,100)end}},aim={'0DG','0DG'},done=function(p,s)return V.elapsed-s.day>=150 end},
{x={'0DH','0DH'},
o={{{'0DI','0DI'},function(p,s)p.traits.foreign,p.traits.record=nil,nil;p.home=s.cid;befriend('Пристав Ганс','Officer Hans',L(-851),s.cid,60);calm(p,22)end},{{'0DK','0DK'},function(p)p.traits.record=nil;p.cash=p.cash+40;calm(p,10)end}}}},
land={t={'0DL','0DL'},{x={'0DM','0DM'},
o=NEXT,start=function(s,cid)s.home=cid;s.cid=nearTown(cid,1,function(t)return t.class>=2 end)end,aim={'0DN','0DN'},done=function()return familyDebt()<=70 end},{x={'0DO',
'0DO'},o={{{'0DP','0DP'},function(p,s)p.cash=p.cash+60;s.n=1;fame(s.home,-8)end},
{{'0DQ','0DQ'},function(p,s)s.n=2;p.energy=max(5,p.energy-15);fame(s.home,20);p.cash=p.cash+25 end},{{'0DR','0DR'},function(p,s)s.n=3;calm(p,6)end}},aim={'0CN','0CN'},done=function()return familyDebt()<=0 end},
{x={'0DS','0DS'},
o={{{'0DT','0DT'},function(p,s)befriend('Сашка с межи','Sasha from next door',L(-780),s.home,60);Hero.gainCraft(p,8,10);calm(p,22)end},{{'0DU','0DU'},function(p,s)addMod(s.home,{econ=8,care=1,left=1,total=0});Civic.refresh();fame(s.home,30);p.hasRec=true end}}}},
legacy={t={'0DV','0DV'},{x={'0DW','0DW'},
o={{{'0DX','0DX'},function(p)calm(p,8)end},{{'0DY','0DY'},function(p,s)s.n=1 end}},start=function(s,cid)s.cid=cid end,aim={'0DZ','0DZ'},done=function(p,s)return worked(p,s,10)end},
{x={'0Da','0Da'},
o={{{'0Db','0Db'},function(p)p.cash=p.cash+22 end},{{'0Dc','0Dc'},function(p)calm(p,16);p.hasRec=true end}},aim={'0Dd','0Dd'},done=function(p,s)return V.elapsed-s.day>=150 end},
{x={'0De','0De'},
o={{{'0Df','0Df'},function(p,s)fame(s.cid,12);calm(p,25)end},{{'0Dg','0Dg'},function(p)calm(p,14);Hero.gainCraft(p,16,6)end},{{'0Dh','0Dh'},function(p)calm(p,18)end}}}},second={t={'0Di','0Di'},
{x={'0Dj','0Dj'},
o={{{'0Dk','0Dk'}}},start=function(s,cid)s.cid=cid end,aim={'0Dl','0Dl'},done=function(p,s)return worked(p,s,4)end},{x={'0Dm',
'0Dm'},o={{{'0Dn','0Dn'},function(p,s)p.cash=p.cash+30;s.n=1
if V.rollHero(100)<=40 then V.EduLaw.openCase(s.cid,L(-882),60,21,3);V.err=L(-883)end
end},{{'0DR','0DR'},function(p)p.stress=clamp(p.stress+10,0,100)end},{{'0Dq','0Dq'},function(p,s)local c=befriend('Гриша Сиплый','Hoarse Gregory',L(-885),s.cid,70);c.role=L(-885);p.energy=max(5,p.energy-15);s.n=2 end}},
aim={'0Ds','0Ds'},done=function(p)return(p.weeksExp or 0)>=26 end},{x={'0Dt',
'0Dt'},o={{{'0Du','0Du'},function(p,s)p.traits.record=nil;calm(p,s.n==2 and 30 or 20);p.hasRec=true end}}}},
house={t={'0Dv','0Dv'},{x={'0Dw','0Dw'},
o=NEXT,start=function(s,cid)s.home=cid;s.cid=cid end,aim={'0Dx','0Dx'},done=function(p,s)local h=owned(s.home);return not h or h.cond>=4 end},{x={'0Dy',
'0Dy'},o={{{'0Dz','0Dz'},function(p)p.cash=p.cash+35 end},
{{'0D+','0D+'},function(p,s)s.n=1;calm(p,8)end}},aim={'0D-','0D-'},done=function(p,s)local h=owned(s.home);return not h or h.cond>=8 end},{x={'0E0',
'0E0'},o={{{'0E1','0E1'},function(p,s)calm(p,25);if s.n==1 then befriend('Господин Н.','Mr N.',L(-898),s.home,75);p.cash=p.cash+60 else befriend('Господин Н.','Mr N.',L(-898),s.home,45)end end}}}},
stranger={t={'0E3','0E3'},{x={'0E4','0E4'},
o=NEXT,start=function(s,cid)s.cid=cid end,aim={'0E5','0E5'},done=function(p)return Items.lease~=nil and V.Jobs and V.Jobs.current~=nil end},{x={'0E6',
'0E6'},o={{{'0E7','0E7'},function(p,s)if not pay(p,10)then return false end;befriend('Мария с рынка','Maria from the market',L(-904),s.cid,66);calm(p,12)end},
{{'0E9','0E9'},function(p,s)befriend('Мария с рынка','Maria from the market',L(-904),s.cid,35)end},{{'0EA','0EA'},function(p)p.mood=max(0,p.mood-10)end}},aim={'0EB','0EB'},done=function(p)return(p.weeksExp or 0)>=26 end},
{x={'0EC','0EC'},
o={{{'0ED','0ED'},function(p)p.traits.foreign=nil;calm(p,25)end}}}},sibling={t={'0EE','0EE'},{x={'0EF',
'0EF'},o=NEXT,start=function(s,cid)s.cid=nearTown(cid,2);s.cid2=nearTown(s.cid,3)end,aim={'0EG','0EG'},done=function(p,s)return at(s.cid)end},
{x={'0EH','0EH'},o={{{'0EI','0EI'},function(p,s)if not pay(p,10)then return false end;s.cid=s.cid2 end},
{{'0EJ','0EJ'},function(p,s)p.energy=max(5,p.energy-35);Hero.gainCraft(p,11,4);s.cid=s.cid2 end},{{'0EK','0EK'},function(p,s)s.cid=s.cid2
if(p.stats[5]or 5)<6 then p.stress=clamp(p.stress+12,0,100);V.err=L(-917)end
end}},aim={'0EM','0EM'},done=function(p,s)return at(s.cid)end},{x={'0EN',
'0EN'},o={{{'0EO','0EO'},function(p,s)befriend('Сестра Нина','Sister Nina',L(-673),s.cid,90);calm(p,35)
kinRoom(s.cid)V.err=L(-921)end},{{'0EQ','0EQ'},function(p,s)befriend('Сестра Нина','Sister Nina',L(-673),s.cid,85);calm(p,25);p.cash=p.cash+25 end}}}},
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
local o=c.o[k]if o[2]and o[2](p,s)==false then return false end
s.pend=false
s.day,s.wk=S.st.day,hero().shifts
S.news({'{1}: {2}.','{1}: {2}.'},0,Story.def().t,o[1])if not c.done then
s.ended=true
S.news({'0ER','0ER'},0,Story.def().t)end
return true
end
function Story.aimText()
local s,c=S.st.story,Story.chapter()if not s or not c then return nil end
if s.ended then return L(-924)end
if s.pend then return L(-925)end
return c.aim and fill(c.aim)or''end
function Story.traitLines(h)
local out={}for _,k in ipairs({'lame','scar','lungs','deaf','shell','record','foreign'})do
if h.traits and h.traits[k]and TRAITS[k]then out[#out+1]={T(TRAITS[k][1]),T(TRAITS[k][2])}end
end
return out
end
function Story.pickTown(i)local o=ORIGINS[i]or ORIGINS[1]
if o.pick then return o.pick()end
return 1+S.rnd(#S.st.towns-1)end
function Story.begin(i,who)local o=ORIGINS[i]or ORIGINS[1]local cid=Story.pickTown(i)local h=HeroOld.new(cid,who)h.origin,h.born=i,cid
if o.foreign then
h.born=nearTown(cid,99)local here=Wold.natOf(S.st.towns[cid])
for id,t in ipairs(S.st.towns)do if Wold.natOf(t)~=here then h.born=id;break end end
end
if o.go then o.go(p,cid)end
Story.start(o.story,cid)S.news({'0EU','0EU'},0,o.t,Town.pair(S.st.towns[cid]))return h
end
function Story.repay()
local h=hero()local sum=min(h.debt or 0,h.cash,10*RATE)if sum<=0 then return S.note(L(-927))end
S.pay('hero','world',sum,'debt')h.debt=h.debt-sum
if h.debt<=0 then h.debt=nil;S.news({'0EW','0EW'},0)end
end
local C=S.Create
U.bare.origin,U.plain.origin=true,true
scr.origin=function()return{{'img',10,function(g)U.bold(16,12,L(-598),24);g:line(0,50,480,50);g:line(0,51,480,51)U.text(16,62,L(-929),18)
local per=7
local pages=(#ORIGINS+per-1)//per
C.opage=clamp(C.opage or 1,1,pages)local a=(C.opage-1)*per+1
for k=a,min(#ORIGINS,a+per-1)do
local o=ORIGINS[k]local y=92+(k-a)*80
local on=C.origin==k
U.round(8,y,464,74);U.hit(8,y,464,74,function()C.origin=k end)
if on then g:rect(11,y+3,458,68);g:rect(12,y+4,456,66);U.fill(18,y+14,10,10)end
U.bold(on and 36 or 20,y+8,T(o.t),21)U.text(20,y+42,sums(T(o.d)),17)end
U.round(8,662,150,46);U.chevron(30,685,true);U.mid(28,130,674,L(-449),20)U.hit(8,662,150,48,function()C.opage=(C.opage-2)%pages+1 end)
U.mid(0,480,674,C.opage..' / '..pages,20)U.round(322,662,150,46);U.foot(322,662,150,46);U.chevron(450,685);U.mid(322,130,674,L(-450),20)U.hit(322,662,150,48,function()C.opage=C.opage%pages+1 end)U.btn(8,722,146,63,L(-441),function()U.back()end)
U.btn(164,722,306,63,L(-930),function()S.begin(C.year,nil,C.p,C.origin,C.code,C.nations)end,true)end}}end
scr.story=function()local s,c=S.st.story,Story.chapter()if not s or not s.pend or not c then return{{'h',L(-931)},{'t',Story.aimText()or''}}end
local d=Story.def()local b={{'h',T(d.t)},{'s',L(-932)..s.ch..L(-933)..#d},{'gap',6},{'t',fill(c.x)},{'gap',10}}for k,o in ipairs(c.o)do
b[#b+1]={'b',sums(T(o[1])),function()if Story.choose(k)then S.save();U.back()end end}end
b[#b+1]={'gap',10}
if s.ch==1 and not(c.done and#c.o>1)then
b[#b+1]={'b',L(-934),function()s.off=true;s.pend=false;U.back()end}elseif c.done then
b[#b+1]={'b',L(-935),function()s.off=true;U.back()end}
end
return b
end
scr.fate=function()local h=hero()local s,c=S.st.story,Story.chapter()local b={{'h',L(-936)},{'s',Story.originTitle()or''}}if s and c then
b[#b+1]={'gap',6}b[#b+1]={'t',T(Story.def().t)}b[#b+1]={'s',fill(c.x)}
if not s.pend then b[#b+1]={'note',L(-937)..Story.aimText()}end
if s.off then
b[#b+1]={'b',L(-938),function()s.off=false;if s.ch==1 and not s.pend and not s.wk then s.pend=true end;Story.tick()end}elseif not s.ended then
if s.pend then b[#b+1]={'b',L(-939),function()U.go('story')end}end
if s.cid and s.cid~=h.town and c.aim and T(c.aim):find('{c}',1,true)then
b[#b+1]={'b',L(-940),function()local t=S.st.towns[s.cid]
S.Map.center,S.Map.sel=t.cells[1],t.cells[1]U.home('map')end}end
b[#b+1]={'b',L(-941),function()s.off=true end}end
end
if h.debt then
b[#b+1]={'gap',6}b[#b+1]={'r',L(-942),S.money(h.debt)}b[#b+1]={'b',S.F(L(-943),S.money(min(h.debt,10*RATE))),Story.repay,nil,h.cash<=0 and L(-944)or nil}
end
for _,tr in ipairs(Story.traitLines(h))do
b[#b+1]={'gap',6};b[#b+1]={'t',tr[1]};b[#b+1]={'s',sums(tr[2])}end
if h.things then
for id,n in pairs(h.things)do if n and THINGS[id]then b[#b+1]={'r',L(-945),S.cap(T(THINGS[id]))}end end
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
local ROOMS={{'b',{'0Eo','0Eo'},14,{'0Ep','0Ep'}},{'k',{'0Eq','0Eq'},20,{'0Er','0Er'}},
{'l',{'0Es','0Es'},18,{'0Et','0Et'}},{'o',{'00j','00j'},28,{'0Eu','0Eu'}},{'w',{'00T','00T'},48,{'0Ev','0Ev'}},
{'n',{'0Ew','0Ew'},30,{'0Ex','0Ex'}},{'g',{'0Ey','0Ey'},30,{'0Ez','0Ez'}},{'f',{'0E+','0E+'},36,{'0E-','0E-'}},
{'r',{'0F0','0F0'},26,{'0F1','0F1'}},{'d',{'0F2','0F2'},34,{'0F3','0F3'}},
{'s',{'0F4','0F4'},70,{'0F5','0F5'},true},{'p',{'0F6','0F6'},95,{'0F7','0F7'},true},
{'a',{'00e','00e'},36,{'0F8','0F8'},true,nil,true},{'c',{'0F9','0F9'},55,{'0FA','0FA'},true,1905,true},
}local ROOM={}for _,d in ipairs(ROOMS)do ROOM[d[1]]=d end
local UP={{'s',{'0FB','0FB'},24,{'0FC','0FC'},nil,{'0FD','0FD'}},{'g',{'0FE','0FE'},16,{'0FF','0FF'},nil,{'0FG','0FG'}},
{'f',{'0FH','0FH'},22,{'0FI','0FI'},nil,{'0FJ','0FJ'}},{'p',{'0FK','0FK'},40,{'0FL','0FL'},1900,{'0FM','0FM'}},
{'w',{'0FN','0FN'},46,{'0FO','0FO'},1885,{'0FP','0FP'}},}local UPBY={}for _,u in ipairs(UP)do UPBY[u[1]]=u end
local MAX_ROOMS,MAX_ROW,MAX_FLOORS=12,6,4
local PLAN={hut={{'kb'},{'kb',up='g'},{'kbw'},{'b'},{'klb'}},house={{'kl','b'},{'kl','bb',up='s'},{'kl','b','e'},{'kb','kb'}},rows={{'rrrr','rrrr'},{'dddddd'},{'rrrrr','rrrrr',up='s'},{'srrr','rrrr'}},tenement={{'rrrr','rrrr','rrrr'},{'rrr','rrr','rrr','rrr',up='w'},{'rrrr','rrrr','rrrr',up='g'},{'rrr','rrr','rrr','rrr'}},
block={{'rrrr','rrrr','rrrr',up='spw'},{'rr','rr','rr','rr',up='spw'},{'rrrrrr','rrrrrr',up='spw'}},}local function keyOf(t,i)return t.id*1000+i end
local function total(r)local n=0;for f=1,#r do n=n+#r[f]end;return n end
local function count(r,code)local n=0
for f=1,#r do local _,c=r[f]:gsub(code,'');n=n+c end
return n
end
local function lets(r)return count(r,'[rdsp]')end
local function has(rec,code)return rec.up:find(code,1,true)~=nil end
local function priceOf(code)local d=ROOM[code];return d and d[3]*RATE or 0 end
local function famSize(t,i,cap)return min(cap,2+S.hash(S.st.seed,keyOf(t,i),77)%4)end
local function plan(t,i)local k,p=Town.at(t,i)local list=PLAN[k.id]or PLAN.hut
local pl=list[((k.v or 1)-1)%#list+1]or list[1]local rec={k=p&63,r={},up='',inv=0,m=0,w=0,q=famSize(t,i,k.cap)}for f=1,#pl do rec.r[f]=pl[f]end
local year=S.year()for c in(pl.up or''):gmatch('.')do if not UPBY[c][5]or year>=UPBY[c][5]then rec.up=rec.up..c end end
return rec
end
local function get(t,i)local hs=S.st.houses
local rec=hs and hs[keyOf(t,i)]if rec and rec.k==t.plots[i]&63 then return rec end
end
local function view(t,i)return get(t,i)or plan(t,i)end
local function lives(t,i)local home=S.st.hero.home;return home~=nil and home.own==true and home.town==t.id and home.plot==i end
local function ensure(t,i)local rec=get(t,i)if not rec then
local k,p=Town.at(t,i)rec=plan(t,i)if k.cap<=8 and Town.numOf(p)>0 and not lives(t,i)then rec.m,rec.q=1,min(k.cap,Town.numOf(p))end
S.st.houses=S.st.houses or{}S.st.houses[keyOf(t,i)]=rec
end
rec.own=Town.ownerOf(t.plots[i])==2 or nil
return rec
end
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
function Town.price(t,i)local v=price0(t,i)local hs=S.st.houses
local rec=hs and hs[t.id*1000+i]if rec and rec.inv>0 then
local p=t.plots[i]local cond=p>>18&15
if p&63==rec.k and cond>0 then v=v+rec.inv*(30+cond*7)//100*3//4 end
end
return v
end
function Town.fix(t,i)
local rec=get(t,i)return fix0(t,i)+(rec and rec.inv//40 or 0)end
function Town.yield(t,i)local k,p=Town.at(t,i)if not k then return 0 end
if k.cap==0 then
local y=yield0(t,i)if y>0 then local rec,ht=homeRec();if rec and ht==t and count(rec.r,'f')>0 then y=y+y//20 end end
return y
end
if Town.ownerOf(p)~=2 then return yield0(t,i)end
return income(t,i,false)end
function Town.rent(t,k,i)local v=rent0(t,k,i)local rec=i and get(t,i)if rec and rec.inv>0 then v=v+v*#rec.up*3//100 end
return v
end
local function yardOf(k)return k.cap<=30 end
local function ready(t,i,sum)
local h=S.st.hero
if h.town~=t.id then S.note(L(-986));return false end
if Town.ownerOf(t.plots[i])~=2 then S.note(L(-316));return false end
if Town.condOf(t.plots[i])<4 then S.note(L(-987));return false end
if h.cash<sum then S.note(L(-988)..S.money(sum-h.cash)..'.');return false end
return true
end
local function ownRooms(rec)return total(rec.r)-lets(rec.r)end
local function setRoom(t,i,f,c,code)local rec=ensure(t,i)local k=Town.at(t,i)
local row,d=rec.r[f],ROOM[code]local old=row and row:sub(c,c)if not d or not old or old==''or old==code then return false end
if d[7]and not yardOf(k)then S.note(L(-989));return false end
if d[6]and S.year()<d[6]then S.note(L(-990)..d[6]..L(-991));return false end
if d[5]and f>1 then S.note(L(-992));return false end
local let,was=code:find('[rdsp]')~=nil,old:find('[rdsp]')~=nil
if let and not was and lives(t,i)and ownRooms(rec)<=1 then S.note(L(-993));return false end
local sum=d[3]*RATE
if not ready(t,i,sum)then return false end
S.pay('hero',{t.id,'biz'},sum,'build')rec.r[f]=row:sub(1,c-1)..code..row:sub(c+1)rec.inv=max(0,rec.inv+sum-priceOf(old))Hero.fx({mood=3})sync(t,i,rec)return true
end
local function allLet(t,i)local rec=view(t,i)
local n=ownRooms(rec)return n,n*priceOf('r'),function()if not ready(t,i,n*priceOf('r'))then return false end
rec=ensure(t,i)S.pay('hero',{t.id,'biz'},n*priceOf('r'),'build')local back=0
for f=1,#rec.r do
for c in rec.r[f]:gmatch('[^rdsp]')do back=back+priceOf(c)end
rec.r[f]=rec.r[f]:gsub('[^rdsp]','r')end
rec.inv=max(0,rec.inv+n*priceOf('r')-back)return true
end
end
local function canAdd(rec,k,f)local r=rec.r
if not yardOf(k)or total(r)>=MAX_ROOMS then return false end
if f==#r+1 then return f<=MAX_FLOORS end
return r[f]~=nil and#r[f]<(f==1 and MAX_ROW or#r[f-1])
end
local function addCost(k,f)return max(16*RATE,K.cost(k)*(f>1 and 19 or 22)//100//(k.cap>8 and k.cap//8 or 1))end
local function addRoom(t,i,f)local k=Town.at(t,i)local rec=ensure(t,i)local sum=addCost(k,f)if not canAdd(rec,k,f)or not ready(t,i,sum)then return false end
S.pay('hero',{t.id,'biz'},sum,'build')rec.r[f]=(rec.r[f]or'')..'e'rec.inv=rec.inv+sum
S.note((f>1 and L(-994)or L(-995))..total(rec.r)..'.')
return true
end
local function modernTown(t)return Town.pop(t)>=600 end
local function upName(u,t)if u[1]=='s'then return modernTown(t)and S.year()>=1950 and L(-996)or L(-997)end
if u[1]=='g'and modernTown(t)and S.year()>=1950 then return L(-998)end
if u[1]=='p'and S.year()>=1945 then return L(-999)end
return S.T(u[2])end
local function comfort(t,i,code)local u=UPBY[code]local rec=ensure(t,i)if has(rec,code)then return false end
if u[5]and S.year()<u[5]then S.note(L(-990)..u[5]..L(-991));return false end
if not ready(t,i,u[3]*RATE)then return false end
S.pay('hero',{t.id,'biz'},u[3]*RATE,'build')rec.up=rec.up..code
rec.inv=rec.inv+u[3]*RATE
Hero.fx({mood=8})S.note(upName(u,t)..L(-1000))return true
end
local function evening(t,i)local st,h=S.st,S.st.hero
local rec=view(t,i)if not(lives(t,i)and h.town==t.id and count(rec.r,'w')>0)then return false end
if h.did.bench==st.day then S.note(L(-1001));return false end
local tire=Hero.tire(15)
if h.energy<tire+5 then S.note(L(-1002));return false end
if st.min+180>S.DAY then S.note(L(-179));return false end
local sum=16+h.skill//4+S.rnd(8)if t.folk<sum then S.note(L(-1003));return false end
st.min=st.min+180
h.energy=h.energy-tire
h.did.bench=st.day
S.pay({t.id,'folk'},'hero',sum,'wages')h.bench=(h.bench or 0)+1
local grew=h.bench%4==0 and h.skill<60
if grew then h.skill=h.skill+1 end
S.note(L(-1004)..S.money(sum)..(grew and L(-1005)or''))
return true
end
local function useLive(t,i)local h=S.st.hero
if h.town~=t.id then S.note(L(-986));return end
if not Town.isOpen(t,i)then S.note(L(-1006));return end
local rec=ensure(t,i)if lives(t,i)then return end
if ownRooms(rec)==0 then S.note(L(-1007));return end
rec.m=0
h.home={town=t.id,plot=i,own=true}
sync(t,i,rec)S.note(L(-329))end
local function useLet(t,i,mode)local h=S.st.hero
if h.town~=t.id then S.note(L(-986));return end
if Town.condOf(t.plots[i])<3 or not Town.isOpen(t,i)then S.note(L(-1008));return end
local rec=ensure(t,i)local live=lives(t,i)if live then h.home=nil end
rec.m=mode
sync(t,i,rec)S.note(live and L(-1009)or mode==1 and L(-1010)or L(-1011))
end
local function after(id,fn)local a=A.by[id]if not a then return end
local run=a.run
a.run=function(h,t,i,x)local plot=(id=='sell_home'or id=='move_in')and(id=='sell_home'and h.home.plot or(A.ownHome(t)))or x
local out=run(h,t,i,x)fn(t,plot)return out
end
end
local function bought(t,i)local k=Town.at(t,i);if k and k.cap>0 then local rec=ensure(t,i);if lives(t,i)then rec.m=0;sync(t,i,rec)end end end
local function sold(t,i)local rec=get(t,i);if rec then rec.own=nil;if rec.inv==0 then S.st.houses[keyOf(t,i)]=nil end end end
after('buy',bought);after('buy_home',bought);after('move_in',bought)after('sell',sold);after('sell_home',sold)local function mine()
local hs,list=S.st.houses,{}if hs then for key in pairs(hs)do list[#list+1]=key end end
table.sort(list)return list
end
local function fx(e)local st,h=S.st,S.st.hero
local t=st.towns[h.town]for k,v in pairs(e)do
if k=='cash'then
if v>0 then S.pay('world','hero',v*RATE,'story')else S.pay('hero',{t.id,'folk'},min(h.cash,-v*RATE),'story')end
elseif k=='cond'then
local home=h.home
if home and home.own then
local ht=st.towns[home.town]local p=ht.plots[home.plot]ht.plots[home.plot]=Town.setCond(p,clamp(Town.condOf(p)+v,1,10));Town.touch(ht)end
elseif k=='skill'then h.skill=min(100,h.skill+v)elseif k=='stock'then h.stock=min(20,h.stock+v)
elseif k=='fame'then h.fame=h.fame or{};h.fame[t.id]=(h.fame[t.id]or 0)+v
elseif k=='health'then Hero.fx({health=v},'tired')else Hero.fx({[k]=v})end
end
end
local function short(n)return function()if S.st.hero.cash<n*RATE then return S.F(L(-1012),S.money(n*RATE))end end end
if Scene then
Scene.def('house_leak',{t={'0Fr','0Fr'},x={'0Fs','0Fs'},
o={{function()return sums(L(-1015))end,function()fx({cash=-14,cond=1});return L(-1016)end,can=short(14)},
{{'0Fv','0Fv'},function()local ok=S.rnd(100)<=45+S.st.hero.skill//2+Hero.q(3)*5
fx(ok and{energy=-20,skill=1}or{energy=-20,health=-8,cond=-1})return ok and L(-1018)or L(-1019)
end},{{'0Fy','0Fy'},function()fx({cond=-1,mood=-4});return L(-1021)end}}})Scene.def('house_mice',{t={'0F+','0F+'},x={'0F-','0F-'},
o={{{'0G0','0G0'},function()fx({mood=12,cash=-2});return L(-1025)end},{{'0G2','0G2'},function()fx({energy=-12,skill=1});return L(-1027)end}}})
Scene.def('house_wall',{t={'0G4','0G4'},x={'0G5','0G5'},
o={{{'0G6','0G6'},function()local r=S.rnd(3)fx(r==1 and{cash=18,mood=8}or r==2 and{mood=10}or{cond=-1})return r==1 and L(-1031)or r==2 and L(-1032)or L(-1033)
end},{{'0GA','0GA'},function()fx({mood=13});return L(-1035)end}}})
Scene.def('house_lodger',{t={'0GC','0GC'},x={'0GD','0GD'},
o={{{'0GE','0GE'},function()fx({mood=20,fame=2});return L(-1039)end},{function()return sums(L(-1040))end,function()
local t=Hero.town()if t.folk>=6*RATE then S.pay({t.id,'folk'},'hero',6*RATE,'profit')end
fx({mood=4});return L(-1041)end},{{'0GI','0GI'},function()fx({mood=-4});return L(-1043)end}}})
Scene.def('house_orchard',{t={'0GK','0GK'},x={'0GL','0GL'},
o={{{'0GM','0GM'},function()fx({fame=4,mood=8});return L(-1047)end},{{'0GO','0GO'},function()
local t=Hero.town()if t.folk>=11*RATE then S.pay({t.id,'folk'},'hero',11*RATE,'trade')end
fx({energy=-14});return L(-1049)end},{{'0GQ','0GQ'},function()fx({stock=4,energy=-10});return L(-1051)end}}})
Scene.def('house_guests',{t={'0GS','0GS'},x={'0GT','0GT'},
o={{function()return sums(L(-1054))end,function()fx({cash=-25,fame=14,mood=8});return L(-1055)end,can=short(25)},
{function()return sums(L(-1056))end,function()local ok=S.rnd(5)<=2
if ok then S.pay('world','hero',45*RATE,'story')else S.pay('hero','world',min(S.st.hero.cash,30*RATE),'story')end
fx({mood=4})return ok and L(-1057)or L(-1058)
end,can=short(30)},{{'0GZ','0GZ'},function()fx({fame=-4,mood=2});return L(-1060)end}}})end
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
if p&63~=rec.k or Town.condOf(p)==0 or not own and rec.inv==0 then st.houses[key]=nil
elseif not own then rec.own=nil
else
rec.own=true
owned=owned+1
local k=Town.at(t,i)
local live=lives(t,i)if live and rec.m~=0 then rec.m=0 end
local cond=Town.condOf(p)local w=Town.isOpen(t,i)and want(t,i,rec,live,k)if w then
local n=Town.numOf(p)if cond<3 and n>0 then
setNum(t,i,0)S.news({'0Gb','0Gb'},0,Town.pair(t))
elseif n>w then setNum(t,i,w)elseif n<w then
local c=Town.scan(t)local odds=35+cond*5+(has(rec,'f')and 10 or 0)-(c.cap-c.res>c.cap//4 and 20 or 0)if S.hash(st.seed,week,key,78)%100<odds then
setNum(t,i,w)S.news({'0Gc','0Gc'},0,Town.pair(t))
end
end
if rec.m~=1 and Town.numOf(t.plots[i])>0 then
rec.w=(rec.w or 0)+(count(rec.r,'d')>0 and 3 or 2)if rec.w>=288 then
rec.w=0
if cond>1 then
t.plots[i]=Town.setCond(t.plots[i],cond-1);Town.touch(t)S.news({'0Gd','0Gd'},0,Town.pair(t),cond-1)
end
end
end
end
if live then
local y=income(t,i,true)if y>0 and t.folk>=y then
S.pay({t.id,'folk'},'hero',y,'profit')S.news({'0Ge','0Ge'},0,S.money(y))end
end
if week%4==0 and owned>1 then
local tax=min(h.cash,4*RATE)
if tax>0 then S.pay('hero',{t.id,'gov'},tax,'tax')end
end
end
end
local rec,t,i=homeRec()if rec and t.id==h.town then
local m=S.month()local shelves=count(rec.r,'o')if shelves>0 and h.skill<70 then h.skill=min(70,h.skill+min(2,shelves))end
local heal=(count(rec.r,'g')>0 and 1 or 0)+(has(rec,'s')and(m>=11 or m<=3)and 1 or 0)+(has(rec,'w')and 2 or 0)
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
local id=can[S.rnd(#can)]if id~=h.houseLast and Scene.push(id,{})then h.houseLast=id;h.houseGap=st.day+35+S.rnd(30)end
end
end)S.on('night',function(where)local h=S.st.hero
if where~='home'or not h or h.dead then return end
local rec,t=homeRec()if not rec or t.id~=h.town then return end
local r=rec.r
if count(r,'b')==0 and h.energy>85 then h.energy=85 end
local mood=(count(r,'l')>0 and 2 or 0)+(has(rec,'p')and 2 or 0)+(count(r,'g')>0 and 1 or 0)+(count(r,'a')>0 and 3 or 0)-(count(r,'p')>0 and 2 or 0)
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
function DRAW.e(x,w,t,g,s)
path({x+w-14,g,x+w-9,g-34,x+w-8,g-34,x+w-3,g,x+w-8,g-34,x+w-6,g-14,x+w-12,g-14,x+w-10,g-24,x+w-7,g-24,x+w-5,g-6,x+w-13,g-6})frame(x+8,g-8,9,8);path({x+8,g-8,x+12,g-14,x+17,g-8})path({x,t+8,x+8,t,x,t+4,x+4,t,x,t+12,x+12,t})end
local BASE,PT=430,136
local cache
local function layout(r)local wide=0
for f=1,#r do wide=max(wide,#r[f])end
local cw=min(90,330//wide)local rh=min(76,(BASE-PT-62)//#r)return wide,cw,rh,240-wide*cw//2
end
local function roof(x,w,y,cond)local rise=34
local a,b=x-9,x+w+9
local ins=min(fl(w/2)-4,34)
if cond>=3 then local p={};for q=0,3 do local cx,cy,r=x+w-18+q*8,y-rise-14-q*5,2+q;for k=0,5 do p[#p+1]=cx-r*math.cos(k*1.05);p[#p+1]=cy-r*math.sin(k*1.05)end end;path(p)end
frame(x+w-27,y-rise-10,12,4);shade(x+w-21,y-rise-6,5,22,2);frame(x+w-25,y-rise-6,8,24)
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
local power,stove,garden=has(rec,'p'),has(rec,'s'),has(rec,'g')Iso.lod=0
Iso.begin(0,PT-4,479,BASE+20,1,0,0,BASE)
Iso.at(0,0)for f=#r,1,-1 do
local y1=BASE-(f-1)*rh
local y0=y1-rh
local n=#r[f]for c=1,n do
local kd=r[f]:sub(c,c)local x=x0+(c-1)*cw
local s=seed+f*5+c*3
if power and kd~='n'and kd~='s'and kd~='o'then lamp(x+cw//2+(kd=='l'and 24 or kd=='f'and 22 or 0),y0+4,3)end
if cond<5 then local q=x+8+s*7%(cw-24);path({q,y0+4,q+5,y0+12,q+1,y0+18,q+7,y0+27,q+4,y0+34});path({q+5,y0+12,q+11,y0+15})end
DRAW[kd](x+5,cw-9,y0+4,y1-5,s,modern)if stove and kd~='k'and kd~='p'and town and cw>70 then shade(x+cw-17,y1-14,11,8,2);path({x+cw-17,y1-14,x+cw-6,y1-14,x+cw-6,y1-6,x+cw-17,y1-6,x+cw-17,y1-14})end
local p={}for q=0,(cw-8)//7 do local a=x+4+q*7;p[#p+1]=a;p[#p+1]=y1-4;p[#p+1]=a+3;p[#p+1]=y1-1;p[#p+1]=a+3;p[#p+1]=y1-4 end
path(p)solid(x-(c==1 and 2 or 1),y0,c==1 and 5 or 3,rh)if c==n then solid(x+cw-2,y0,5,rh)end
solid(x-2,y1-1,cw+5,3)if f==#r or c>#r[f+1]then solid(x-2,y0-1,cw+5,4)end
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
if k.id=='block'then flatRoof(x0,#r[#r]*cw,topY)else roof(x0,#r[#r]*cw,topY,cond)end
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
local function facade(g,x,y,r)local wide=0
for f=1,#r do wide=max(wide,#r[f])end
local cw,ch=min(20,80//wide),min(18,46//#r)local x0=x+42-wide*cw//2
for f=1,#r do
local n=#r[f]g:rect(x0,y-f*ch,n*cw,ch+1)for c=1,n do
if f==1 and c==1 then U.fill(x0+cw//2-3,y-ch+5,6,ch-5)else U.fill(x0+(c-1)*cw+cw//2-3,y-f*ch+5,6,max(4,ch-10))end
end
local over=r[f+1]and#r[f+1]or 0
if n>over then
local a,b,yy=x0+over*cw-3,x0+n*cw+3,y-f*ch
local p,flip={},false
for q=0,over==0 and 12 or 2 do
local l,e=a+q,b-q
if l>e then break end
if flip then l,e=e,l end;flip=not flip
p[#p+1]=l;p[#p+1]=yy-q;p[#p+1]=e;p[#p+1]=yy-q
end
if#p>=4 then g:polyline(p)end
end
end
g:line(x,y,x+84,y)end
local function condWord(c)return c>=8 and L(-1065)or c>=5 and L(-1066)or c>=3 and L(-1067)or L(-1068)end
local function roomName(code)return code=='e'and L(-1069)or S.T(ROOM[code][2])end
local function status(t,i,rec)local k,p=Town.at(t,i)if Town.stageOf(p)==1 then return L(-1070)end
if Town.stageOf(p)==2 then return L(-1071)end
local live=lives(t,i)local y=income(t,i,live)
if live then return y>0 and L(-1072)..S.money(y)..L(-472)or L(-1073)end
if Town.condOf(p)<3 then return L(-1074)end
if y>0 then return L(-1075)..S.money(y)..L(-1076)end
local w=want(t,i,rec,false,k)if w and w>0 then return L(-1077)end
return L(-1078)end
local function wouldPay(t,i,rec,mode)
local k,p=Town.at(t,i)local cond=Town.condOf(p)if cond<3 then return 0 end
local full=(K.cost(k)+rec.inv)//500
local y
if mode==1 then y=full*(has(rec,'f')and 102 or 85)//100
else
local furn=has(rec,'f')and 120 or 100
local pop=Town.pop(t)local sum=(count(rec.r,'r')*100+count(rec.r,'d')*150)*furn//100
+count(rec.r,'s')*(pop<150 and 70 or pop<1500 and 110 or 140)+count(rec.r,'p')*(has(rec,'p')and 150 or 110)y=full*sum//(total(rec.r)*100)if y>full*5//4 then y=full*5//4 end
end
return y*(70+cond*3)//100
end
scr.estate=function(a)local st,h=S.st,S.st.hero
local t,i=st.towns[a.t],a.i
local k,p=Town.at(t,i)if not k or k.cap==0 or Town.ownerOf(p)~=2 then
return{{'h',L(-1079)},{'t',L(-1080)},{'b',L(-441),function()U.back()end}}end
local rec=view(t,i)local here,live,cond=h.town==t.id,lives(t,i),Town.condOf(p)
local away=not here and L(-986)or nil
local b={{'h',S.T(k.name)}}b[#b+1]={'img',92,function(g,x,y)U.round(x-8,y,464,86)facade(g,x,y+78,rec.r)U.text(x+100,y+6,Town.name(t)..L(-1081)..cond..'/10 · '..condWord(cond),16)
U.text(x+100,y+30,L(-1082)..S.money(Town.price(t,i)*4//5),17)local s=status(t,i,rec)U.bold(x+100,y+56,s,U.width(s,18)>340 and 15 or 18)end}if k.cap<=8 then
b[#b+1]={'t',L(-1083)}local by=wouldPay(t,i,rec,2)
b[#b+1]={'g',{L(-1084),function()useLive(t,i)end,live},{L(-1085),function()useLet(t,i,1)end,not live and rec.m==1},{L(-1086),function()if away then S.note(away);return end
if by>0 then useLet(t,i,2)else U.go('estate_sure',{t=a.t,i=i,what='all'})end
end,not live and rec.m~=1 and lets(rec.r)>0}}b[#b+1]={'s',L(-1087)..S.money(wouldPay(t,i,rec,1))..L(-1088)}b[#b+1]={'s',by>0 and L(-1089)..S.money(by)..L(-1090)..lets(rec.r)..L(-1091)
or L(-1092)}else
b[#b+1]={'s',S.F(L(-1093),Town.numOf(p),k.cap)}
end
b[#b+1]={'b',L(-1094)..': '..total(rec.r),function()U.go('house',{t=a.t,i=i})end}local fix=A.by.repair
if cond<10 then
b[#b+1]={'b',L(-1095)..' (+1)',function()A.run(fix,nil,i)end,S.money(Town.fix(t,i)),away or A.can(fix,nil,i)}
else b[#b+1]={'s',L(-1096)}end
if not has(rec,'f')then
b[#b+1]={'b',sums(L(-1097)),function()comfort(t,i,'f')end,nil,away}
else b[#b+1]={'s',L(-1098)}end
b[#b+1]={'b',L(-1099)..S.money(Town.price(t,i)*4//5),function()U.go('estate_sure',{t=a.t,i=i,what='sell'})end,nil,away}b[#b+1]={'s',sums(L(-1100))}
return b
end
scr.estate_sure=function(a)local st,h=S.st,S.st.hero
local t,i=st.towns[a.t],a.i
local k,p=Town.at(t,i)local no={'b',L(-479),function()U.back()end}if not k or Town.ownerOf(p)~=2 then return{{'h',L(-1080)},no}end
if a.what=='all'then
local n,sum,go=allLet(t,i)return{{'h',L(-1101)},{'t',L(-1102)..n..L(-1103)..S.money(sum)..L(-1104)},
{'b',L(-1105),function()if go()then useLet(t,i,2)end;U.back()end},no}end
local live=lives(t,i)local act=A.by[live and'sell_home'or'sell']local x=not live and i or nil
return{{'h',L(-1106)},{'t',S.T(k.name)..L(-1107)..S.money(Town.price(t,i)*4//5)..L(-1108)},
{'b',L(-1109),function()if A.run(act,nil,x)then U.back();U.back()end end,nil,h.town~=t.id and L(-986)or A.can(act,nil,x)},no}end
local function owned()local st,out,seen=S.st,{},{}for _,key in ipairs(mine())do
local t,i=st.towns[key//1000],key%1000
if t and t.plots[i]and Town.ownerOf(t.plots[i])==2 and st.houses[key].k==t.plots[i]&63 then out[#out+1]={t,i};seen[key]=true end
end
local home=st.hero.home
if home and home.own and not seen[home.town*1000+home.plot]then out[#out+1]={st.towns[home.town],home.plot}end
return out
end
scr.estates=function()local b={{'h',L(-1110)}}local list=owned()for _,e in ipairs(list)do
local t,i=e[1],e[2]local k=Town.at(t,i)if k then
b[#b+1]={'b',S.T(k.name)..', '..Town.name(t),function()if S.st.hero.town==t.id then ensure(t,i)end;U.go('estate',{t=t.id,i=i})end}
b[#b+1]={'s',status(t,i,view(t,i))..'.'}end
end
if#list==0 then b[#b+1]={'t',L(-1111)}end
return b
end
U.dealsMore[#U.dealsMore+1]={{'0HM','0HM'},'estates',function()
local st=S.st
local home=st.hero.home
if home and home.own then return true end
if st.houses then for _,rec in pairs(st.houses)do if rec.own then return true end end end
return false
end}U.spotMore[#U.spotMore+1]=function(b,t,i)local k,p=Town.at(t,i)if not k or k.cap==0 or Town.condOf(p)==0 or Town.stageOf(p)==1 then return end
if Town.ownerOf(p)==2 then
b[#b+1]={'b',L(-1112),function()ensure(t,i);U.go('estate',{t=t.id,i=i})end}else
b[#b+1]={'b',L(-1113),function()U.go('house',{t=t.id,i=i})end}end
end
local ui={}local function cell(g,x,y,w,h,top,sub,fn,on)g:rect(x,y,w,h)if on then g:rect(x+1,y+1,w-2,h-2);g:rect(x+2,y+2,w-4,h-4)end
U.bold(x+5,y+3,top,U.width(top,16)>w-10 and 13 or 16)if sub then U.text(x+5,y+22,sub,14)end
if fn then U.hit(x,y,w,h,fn)end
end
local function lines(s,y,n)for q,line in ipairs(U.wrap(s,17,444))do if q<=n then U.text(16,y+(q-1)*21,line,17)end end
end
local function page(g,a)local st,h=S.st,S.st.hero
local t,i=st.towns[a.t],a.i
local k,p=Town.at(t,i)if not k or k.cap==0 or Town.condOf(p)==0 then
U.bold(16,92,L(-1114),22)U.btn(16,140,200,50,L(-441),function()U.back()end)return
end
local rec=view(t,i)local r=rec.r
local own=Town.ownerOf(p)==2
local can=own and h.town==t.id
local key=keyOf(t,i)if ui.key~=key then ui={key=key,f=1,c=1}end
ui.f=clamp(ui.f,1,#r);ui.c=clamp(ui.c,1,#r[ui.f])local grow=yardOf(k)local cond=Town.condOf(p)U.bold(16,87,S.T(k.name),22)U.text(16,114,Town.name(t)..L(-1081)..cond..L(-1115)..total(r)..(grow and L(-1116)or''),16)
Iso.show(g,drawing(t,i,rec))local wide,cw,rh,x0=layout(r)for f=1,#r do
for c=1,#r[f]do
local x,y=x0+(c-1)*cw,BASE-f*rh
if not ui.up and not ui.add and f==ui.f and c==ui.c then for q=3,5 do g:rect(x+q,y+q,cw-2*q,rh-2*q)end end
U.hit(x,y,cw,rh,function()ui.f,ui.c,ui.up,ui.add,ui.pick=f,c,nil,nil,false end)
end
end
if can and grow then
for f=1,#r+1 do
if canAdd(rec,k,f)then
local n=r[f]and#r[f]or 0
local x,y=x0+n*cw+(f==1 and 8 or cw//2-18),BASE-f*rh+rh//2-18
if f==#r+1 then x,y=x0-46>4 and x0-46 or 6,max(PT,BASE-#r*rh-38)elseif f==1 then x=min(438,x)end
U.paper(x,y,36,36);g:rect(x,y,36,36);g:rect(x+1,y+1,34,34);U.fill(x+9,y+16,18,4);U.fill(x+16,y+9,4,18)
U.hit(x,y,36,36,function()ui.add,ui.up,ui.pick=f,nil,false end)end
end
end
local said=S.said
if ui.pick and can then
local j=0
for _,d in ipairs(ROOMS)do
if grow or not d[7]then
local x,y=8+j%3*156,454+j//3*40
cell(g,x,y,152,38,S.T(d[2]),S.money(d[3]*RATE),function()if setRoom(t,i,ui.f,ui.c,d[1])then ui.pick=false end end,r[ui.f]:sub(ui.c,ui.c)==d[1])
j=j+1
end
end
cell(g,8+j%3*156,454+j//3*40,152,38,L(-651),nil,function()ui.pick=false end)if said then lines(said,656,2)end
return
end
local n=0
for _,u in ipairs(UP)do
if grow or u[1]~='g'or has(rec,'g')then
local x=8+n*93
local got=has(rec,u[1])cell(g,x,454,90,40,S.T(u[6]),not got and S.money(u[3]*RATE)or nil,function()ui.up,ui.add=u[1],nil end,ui.up==u[1])
if got then U.fill(x+6,481,30,4);U.text(x+42,474,L(-1117),14)end
n=n+1
end
end
local y=502
local f=ui.add
if f and can and canAdd(rec,k,f)then
U.bold(16,y,f==#r+1 and L(-1118)or f==1 and L(-1119)or L(-1120)..f,20)
lines(L(-1121),y+27,2)U.btn(8,y+76,464,54,L(-1122)..S.money(addCost(k,f)),function()
if addRoom(t,i,f)then ui.f,ui.c,ui.add=f,#view(t,i).r[f],nil end
end,true)elseif ui.up then
local u=UPBY[ui.up]U.bold(16,y,upName(u,t),20)lines(S.cap(S.T(u[4]))..(u[5]and S.year()<u[5]and L(-1123)..u[5]..L(-1124)or'')..'.',y+27,2)
if has(rec,u[1])then U.text(16,y+90,L(-1125),18)elseif can then U.btn(8,y+76,464,54,L(-1126)..S.money(u[3]*RATE),function()comfort(t,i,u[1])end,true)end
else
local kind=r[ui.f]:sub(ui.c,ui.c)local d=ROOM[kind]
U.bold(16,y,roomName(kind)..(#r>1 and L(-1127)..ui.f or''),20)lines(d and S.cap(S.T(d[4]))..'.'or L(-1128),y+27,2)if can then
local bench=kind=='w'and lives(t,i)U.btn(8,y+76,bench and 228 or 464,54,d and L(-1129)or L(-1130),function()ui.pick=true end,true)if bench then U.btn(244,y+76,228,54,L(-1131),function()evening(t,i)end)end
end
end
if said then lines(said,642,2)elseif not own then U.text(16,646,L(-1132),16)elseif not can then U.text(16,646,L(-1133),16)
else
local inc=income(t,i,lives(t,i))local s=inc>0 and L(-1134)..S.money(inc)..L(-1135)or grow and L(-1136)or L(-1137)
U.text(16,646,s,16)end
end
scr.house=function(a)return{{'img',0,function(g)page(g,a)end}}end
U.heavy.house=function()local a=U.stack[#U.stack][2]local st=S.st
local t=st and a and st.towns[a.t]if not t then return end
local k,p=Town.at(t,a.i)if not k or k.cap==0 or Town.condOf(p)==0 then return end
local rec=view(t,a.i)if cache and cache.key==stamp(t,a.i,rec,Town.condOf(p))then return end
return function()drawing(t,a.i,rec)end,L(-1138)end
S.on('begin',function()cache=nil;ui={}end)end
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
local WORDS=S.data(3091,0,5,{rub=1,name=2,far=3,months=4,papers=5})local function words(k)return WORDS:get(k)end
local GUESS='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'
local function fillX(text,x)if not x then return text end
return(text:gsub('{(%a)}',function(c)local v=x[c]if not v then return nil end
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
S.ru=not was
pcall(function()for i,p in ipairs(list)do other[i]=fillX(S.newsText(p[1]),p[1].x)end end)S.ru=was
for i,p in ipairs(list)do
local ru,en=was and cur[i]or other[i]or cur[i],was and(other[i]or cur[i])or cur[i]local tag,dull=p[2],nil
if not tag then
tag=p[1][2]~=0 and'town'or'life'for rub,word,often in GUESS:gmatch('(%a+)=([^=;]+)=?(1?);')do
if ru:find(word,1,true)then tag,dull=rub,often~=''and 1 or nil;break end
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
local mySave
local function ensure()if S.save and S.save~=mySave then
local old=S.save
mySave=function(...)pcall(flush);return old(...)end
S.save=mySave
end
end
local oldNews=S.news
function S.news(pair,town,...)local st=S.st
if not st then nextTag=nil;return end
local n=st.news
local top=n and n[1]oldNews(pair,town,...)local e=st.news and st.news[1]if e and e~=top and st.hero then
if pendSt~=st then pend,pendSt={},st end
pend[#pend+1]={e,nextTag or false}ensure()end
nextTag=nil
end
function Press.note(tag,pair,town,...)nextTag=tag
S.news(pair,town,...)end
local function tell(tag,town,texts,parts,x)local fmt,args={},{}for i,p in ipairs(texts)do args[i]=p;fmt[i]='{'..i..'}'end
local s=table.concat(fmt,' ')if parts and#parts>0 then
local out={}for _,p in ipairs(parts)do
if type(p)~='table'then out[#out+1]=p
elseif#args<9 then args[#args+1]=p[1];out[#out+1]='{'..#args..'}'..p[2]end
end
s=s..' ('..table.concat(out,', ')..')'end
local top=S.st.news[1]
nextTag=tag
S.news({s,s},town,table.unpack(args))local e=S.st.news[1]if x and e and e~=top then e.x=x end
local shown={}for i,a in ipairs(args)do shown[i]=S.T(a)end
return fillX(S.F(s,table.unpack(shown)),x)end
local function friendHere(id)local best
for _,p in ipairs(S.st.hero.pp)do if p.town==id and(not best or p.rel>best.rel)then best=p end end
return best
end
local function gain(t,sum,from,why)local acc={t.id,from or'folk'}if t[acc[2]]<sum then return 0 end
S.pay(acc,'hero',sum,why or'luck')return sum
end
local function applyFx(fx,t,parts)local h=S.st.hero
parts=parts or{}if not fx then return parts end
local function stat(key,d,floor)
local was=h[key]if key=='health'then
if d<0 then d=-min(-d,max(0,was-15))end
if d~=0 then Hero.fx({health=d},'ill')end
elseif d<0 then h[key]=max(min(was,floor),was+d)else h[key]=min(100,was+d)end
local got=h[key]-was
if got~=0 then parts[#parts+1]={words('name')[key],(got>0 and' +'or' ')..got}end
end
if fx.cash then
local sum=fx.cash*RATE
local got=sum>0 and gain(t,sum,fx.from,fx.why)or-min(-sum,h.cash)if got<0 then S.pay('hero',fx.to=='world'and'world'or{t.id,fx.to or'folk'},-got,fx.why or'luck')end
if got~=0 then parts[#parts+1]=(got>0 and'+'or'')..S.money(got)end
end
if fx.health then stat('health',fx.health,15)end
if fx.energy then stat('energy',fx.energy,0)end
if fx.satiety then stat('food',fx.satiety,15)end
if fx.stress then stat('mood',-fx.stress,0)end
if fx.rations then h.stock=h.stock+fx.rations*2;parts[#parts+1]={words('name').stock,' +'..fx.rations*2}end
if fx.meds and h.ill and h.ill.sev==1 then h.ill.len=h.ill.len-3;parts[#parts+1]={words('name').med,''}end
if fx.craft and h.skill<40 then h.skill=h.skill+1;parts[#parts+1]={words('name').skill,' +1'}end
if fx.trust then
local p=friendHere(t.id)if p then p.rel=clamp(p.rel+fx.trust,0,100);parts[#parts+1]={words('name').trust,(fx.trust>0 and' +'or' ')..fx.trust}end
end
if fx.town then for _,p in ipairs(h.pp)do if p.town==t.id then p.rel=clamp(p.rel+fx.town,0,100)end end end
if fx.fame then h.fame=h.fame or{};h.fame[t.id]=(h.fame[t.id]or 0)+fx.fame;parts[#parts+1]={words('name').fame,' +'..fx.fame}end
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
local KINDS=S.data(3096,0,9,{epidemic=1,harvest=2,strike=3,building=4,fair=5,flood=6,crisis=7,boom=8,war=9})Press.KINDS=KINDS
local FLOW={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',
harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3'}local ILL={epidemic=10,flood=4}local WAGE={crisis=95,boom=105,war=97,building=105}local FOOD={harvest={150,125},war={125,125}}local CUT={crisis=3,war=4}local function hits(ev,id)
if ev.town~=0 then return ev.town==id end
local t=S.st.towns[id]return not ev.nat or not t or S.W.natOf(t)==ev.nat
end
local function events()local pr=S.st and S.st.press;return pr and pr.ev end
function Press.active(kind,id)local l=events()if not l then return end
for _,ev in ipairs(l)do if ev.k==kind and hits(ev,id)then return ev end end
end
local function whereOf(ev)return ev.town==0 and natPair(ev.nat or ownNat())or Town.pair(S.st.towns[ev.town])end
function Press.spawn(kind,id)local pr,k,h=state(),KINDS:get(kind),hero()local ev={k=kind,town=k.land and 0 or id,at=id,left=k.weeks,nat=k.land and S.W.natOf(S.st.towns[id])or nil}
pr.ev[#pr.ev+1]=ev
if kind=='war'then pr.war=S.st.day end
Press.note('event',{'{1} · {2}.','{1} · {2}.'},0,k.t,whereOf(ev))if h and not h.dead and hits(ev,h.town)then Scene.push('wev'..#k.o,{k=kind,town=k.land and h.town or id})end
return ev
end
local function optCan(o,h,t)
local c=o.fx and o.fx.cash
if o.sp=='site'then
if h.did.site==S.st.day then return L(-182)end
if t.gov<c*RATE then return L(-1222)end
c=nil
end
if o.need and h.energy<o.need then return L(-1223)end
if c and c<0 and h.cash<-c*RATE then return L(-416)end
end
local function optRun(o,h,t,ev)local sp=o.sp
applyFx(o.fx,t)if o.guard and ev then ev.guard=true end
if o.ill then
if not h.ill and dice(100)<=o.ill then fallIll(h);return T(o.bad)end
return T(o.out)end
if sp=='site'then h.did.site=S.st.day
elseif sp=='flood'then if ev then ev.left=max(1,ev.left-3)end
elseif sp=='strike'then
local j=jobHere(t.id)if not j then return end
j.due,j.out=0,S.st.day+7
if dice(100)<=60 and(j.plus or 0)<9*RATE then
j.plus=(j.plus or 0)+3*RATE
return sums(L(-1224))end
return L(-1225)elseif sp=='wait'or sp=='vol'then
if Hero.age()>50 then return sp=='vol'and L(-1226)or nil end
if Scene.defs.draft then Scene.push('draft',{});return end
if sp=='vol'then return L(-1227)end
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
if jobHere(id)and Town.pop(t)>=150 then pool[#pool+1]='strike'end
if W.around(t,'w')>0 then pool[#pool+1]='flood'end
if dice(9)==1 and not(pr.war and st.day-pr.war<12*336)then pool={'war'}end
if#pool>1 and dice(4)==1 then pool[#pool+1]='crisis';pool[#pool+1]='boom'end
for _=1,4 do
local kind=pool[dice(#pool)]local busy=kind==pr.last
for _,ev in ipairs(pr.ev)do if hits(ev,id)and(ev.k==kind or KINDS:get(kind).land and KINDS:get(ev.k).land)then busy=true end end
if not busy then pr.last=kind;Press.spawn(kind,id);return end
end
end
local function pct(list,id,col)
local l,v=events(),100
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
function Town.yield(t,i)local y=oldYield(t,i)if y>0 and events()and Press.active('fair',t.id)then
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
A.by.apply.test=function(h,t,i,x)if events()and Press.active('strike',t.id)then return L(-1228)end
return oldTest and oldTest(h,t,i,x)end
end
local function weekEvents()local st,pr,h=S.st,state(),hero()for n=#pr.ev,1,-1 do
local ev=pr.ev[n]ev.left=ev.left-1
local from,to,pm=(FLOW[ev.k]or''):match('(%a+) (%a+) (%d)')if from then
for id=ev.town==0 and 1 or ev.town,ev.town==0 and#st.towns or ev.town do
local t=st.towns[id]local sum=hits(ev,id)and(from=='world'and t[to]or t[from])//1000*tonumber(pm)or 0
if sum>0 then S.pay(from=='world'and'world'or{id,from},to=='world'and'world'or{id,to},sum,'event')end
end
end
if ev.left<=0 then
table.remove(pr.ev,n)if hits(ev,h.town)then Press.note('event',{'0JD','0JD'},0,KINDS:get(ev.k).t)end
end
end
local j=h.job
if j and j.plus and j.plus>0 then
local t=st.towns[j.town]local k=Town.at(t,j.plot)gain(t,j.plus,k and k.pub and'gov'or'biz','wages')end
local pl=pr.plan
if pl and st.day>=pl.day then
pr.plan=nil
local dup
for _,ev in ipairs(pr.ev)do if ev.k==pl.k and hits(ev,pl.town)then dup=true end end
if not dup and st.towns[pl.town]then Press.spawn(pl.k,pl.town)end
elseif st.day>=pr.next then
pr.next=st.day+18+dice(24)rollEvent()end
end
local YEAR=S.data(3105,39,39,nil)local FACT=S.data(3144,44,44,nil)local YEARS='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local function yearNews(y)y=tostring(y);for i=1,#YEARS//4 do if YEARS:sub(i*4-3,i*4)==y then return i end end end
local KEEP=6
local function monthName(n)return S.cap(T(words('months')[(n-1)%12+1]))..' '..(n-1)//12 end
local function monthNo(day)return(S.st.y0+day//336)*12+day%336//28+1 end
local function paperName(t)return T(words('papers')[S.hash(S.st.seed,t.id,13)%6+1])end
local TPL=S.data(3188,52,52,nil)local OFF,CNT={0,0,18,32},{18,0,14,20}local SPAN={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local ADS=S.data(3240,8,8,nil)local DONE={'0MT','0MT'}local function currentNo(t)local d=S.st.day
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
local function addJobs(a,t)local st,cnt=S.st,0
local bad
for _,r in ipairs(W.roadsOf(t.id))do
local id=r[1]==t.id and r[2]or r[1]
local q=st.towns[id]local vac=Hero.vacancies(q)if#vac>0 and cnt<5 then
local best
for _,v in ipairs(vac)do if not Hero.unfit(v.tier)and(not best or v.tier>best.tier)then best=v end end
best=best or vac[1]a[#a+1]={2,'J',id,Town.kindOf(q.plots[best.plot]),best.tier,Hero.pay(q,best.tier),#vac,r[3]}
cnt=cnt+1
end
local w,_,j=Town.labour(q)if not bad and w-j>w//10 then bad=id end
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
if e[3]==1 then e[4],e[5]=big,Town.pop(st.towns[big])elseif e[3]==2 then e[4],e[5]=small,Town.pop(st.towns[small])
elseif e[3]==3 then e[5]=all end
end
end
end
for id,tag in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local a={id=id,cat='press',tag=tag,mins=10,cost=RATE,tire=0,from=0,to=S.DAY+1,name=tag=='ads'and{'0MU','0MU'}or{'0MV','0MV'},
test=function(h,t)local n=currentNo(t)if not n then return L(-1440)end
if issue(n)then
if n<monthNo(S.st.day)then return L(-1441)end
return L(-1442)
end
end,run=function(h,t)local pr,n=state(),currentNo(t)local it={n=n,a=compose(n,t),ad=(S.hash(S.st.seed,7,3)%ADS.n+n)%ADS.n+1,c=t.id}addJobs(it.a,t)pr.iss[#pr.iss+1]=it
table.sort(pr.iss,function(x,y)return x.n<y.n end)while#pr.iss>KEEP do table.remove(pr.iss,1)end
Press.view=n
h.paper=S.st.day//7
return L(-1443)end}A.list[#A.list+1]=a;A.by[id]=a
end
local function article(e)local st=S.st
local function nm(id)local t=st.towns[id or 0];return t and Town.name(t)or'?'end
local kind=e[2]if kind=='T'then
local it=e[3]<=CNT[e[1]]and TPL:get(OFF[e[1]]+e[3])if not it then return'?',''end
local ta,tb=st.towns[e[4]],st.towns[e[5]]local na,nb=ta and S.W.natOf(ta)or ownNat(),tb and S.W.natOf(tb)local rep={a=nm(e[4]),b=nm(e[5]),m=ta and mayorOf(ta)or'?',n=tostring(e[6]),l=T(natPair(na)),
k=T(nb and nb~=na and(S.st.nn or 1)>1 and natPair(nb)or LAND(e[4]+e[6],na))}return(T(it[1]):gsub('{(%a)}',rep)),(T(it[2]):gsub('{(%a)}',rep))elseif kind=='E'or kind=='F'then
local k=KINDS:get(e[3])if not k then return'?',''end
local town=(e[4]or 0)>0 and e[4]or nil
local where=town and nm(town)or T(natPair(e[6]or ownNat()))if kind=='E'then return T(k.t)..' · '..where,T(k.e)..S.F(L(-1444),e[5]),town end
return L(-1445)..T(k.t)..' · '..where,L(-1446)..T(k.e),town
elseif kind=='Y'then
local y=YEAR:get(e[3])return L(-1447),y and T(y[2])or''elseif kind=='J'then
local k=K.list[e[4]]return nm(e[3])..' · '..S.money(e[6])..L(-472),S.F(L(-1448),k and S.T(k.name)or'?',S.T(K.tier[e[5]].name),e[7],e[8]),e[3]
elseif kind=='D'then
return nm(e[3])..L(-1449),L(-1450)elseif kind=='U'then
return L(-1451),S.F(L(-1452),nm(e[3]),S.span(e[4])),e[3]
elseif kind=='M'then
local t=st.towns[e[3]]local s=e[4]return L(-1453)..(t and mayorOf(t)or'?'),nm(e[3])..L(-1454)..clamp((s+5)//10,1,9)..L(-1455)..(s>=60 and L(-1456)or s>=45 and L(-1457)or L(-1458))
elseif kind=='H'then
return L(-1459),Hero.name()..L(-1460)..nm(e[3])..L(-1461)
elseif kind=='K'then
return L(-1462),T(FACT:get(e[3])or FACT:get(1))elseif kind=='G'then
local q=e[3]local s
if q==1 and e[4]>0 then s=S.F(L(-1463),nm(e[4]),e[5])
elseif q==2 and e[4]>0 then s=S.F(L(-1464),nm(e[4]),e[5])elseif q==3 and e[5]>0 then s=S.F(L(-1465),e[5])
else s=L(-1466)end
return L(-1462),s
end
return'?',''end
local DAILY=S.data(3248,72,72,nil)local NEED='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'Press.DAILY,Press.ADS=DAILY,ADS
local WORK={'07H','07H'}local function lifeTags(h,t,where,pr)local s={tire=not(h.ill and h.ill.sev>=2)}for n=1,6 do if h.cash>=n*RATE then s['c'..n]=true end end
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
local jk=j and Town.at(S.st.towns[j.town],j.plot)local x={c={Town.pair(t)},f=f and{P.pairs(f)}or{{'0O3','0O3'}},w={jk and jk.name or WORK}}
return tell('case',h.town,{d[2]},applyFx(d[3],t),x)end
local function night(where)local st,h=S.st,hero()if not h or h.dead then return end
local pr=state()ensure()local n=monthNo(st.day)if n~=pr.mon then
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
fallIll(h)Press.note('body',{'0O4','0O4'},h.town)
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
local function tabRow(names,cur,pick)
return{'img',44,function(g,x,y,w)local n=#names
local bw=(w-(n-1)*6)//n
for d=1,n do
local bx,s=x+(d-1)*(bw+6),names[d]local size=U.width(s,20)<=bw-8 and 20 or U.width(s,16)<=bw-6 and 16 or 13
g:rect(bx,y,bw,34)U.mid(bx,bw,y+(size==20 and 6 or size==16 and 9 or 11),s,size,d==cur)
if d==cur then U.fill(bx,y+31,bw,4)end
U.hit(bx,y,bw,34,function()U.page=1;pick(d)end)end
end}end
local function head(s)local lines=U.wrap(s,20,446)return{'img',#lines*26+2,function(g,x,y)for i,l in ipairs(lines)do U.bold(x,y+(i-1)*26,l,20)end end}end
local function rule()return{'img',14,function(g,x,y,w)g:line(x-2,y+6,x+w+2,y+6)end}end
local jtab,jmon=1,nil
U.journalTabs=U.journalTabs or{}local function chronicle(b)local d=S.st.diary or{}if#d==0 then b[#b+1]={'t',L(-619)};return end
local months,at={},1
for i=#d,1,-1 do
local m=d[i][1]//28
if months[#months]~=m then months[#months+1]=m;if m==jmon then at=#months end end
end
local m=months[at]b[#b+1]={'img',46,function(g,x,y,w)if months[at+1]then
g:rect(x,y,64,38);U.chevron(x+32,y+19,true)U.hit(x,y,64,38,function()jmon=months[at+1];U.page=1 end)
end
U.mid(x,w,y+6,monthName(monthNo(m*28)),22,true)if at>1 then
g:rect(x+w-64,y,64,38);U.chevron(x+w-32,y+19)U.hit(x+w-64,y,64,38,function()jmon=months[at-1];U.page=1 end)end
end}local rub=words('rub')for i=#d,1,-1 do
local e=d[i]if e[1]//28==m then
local day=e[1]
local when=string.format('%d.%02d.%d',day%28+1,day%336//28+1,S.st.y0+day//336)..' · '..T(rub[e[2]]or rub.life)local lines=U.wrap(S.ru and e[3]or e[4],20,446)local tall=24+#lines*26
b[#b+1]={'img',tall+12,function(g,x,y,w)U.text(x,y,when,16)for k,l in ipairs(lines)do U.text(x,y+22+(k-1)*26,l,20)end
g:line(x-2,y+tall+5,x+w+2,y+tall+5)end}elseif e[1]//28<m then break end
end
end
local function papers(b)local iss=state().iss
if#iss==0 then b[#b+1]={'t',L(-1541)}end
for i=#iss,1,-1 do
local n=iss[i].n
b[#b+1]={'b',monthName(n),function()Press.view=n;U.go('press')end}b[#b+1]={'s',(article(iss[i].a[1]))}b[#b+1]={'gap',6}end
b[#b+1]={'b',L(-1542),function()Press.view=nil;U.go('press')end}end
scr.journal=function()
ensure()flush()local names,tabs={L(-1543),L(-1544)},{chronicle,papers}for _,e in ipairs(U.journalTabs)do names[#names+1]=S.T(e[1]);tabs[#tabs+1]=e[2]end
if jtab>#tabs then jtab=1 end
local b={{'h',L(-440)},tabRow(names,jtab,function(d)jtab=d end)}
tabs[jtab](b)return b
end
scr.events=function()local pr,h,t=state(),hero(),Hero.town()local b={{'h',L(-1545)}}for _,ev in ipairs(pr.ev)do
local k=KINDS:get(ev.k)local here=hits(ev,t.id)b[#b+1]=head(T(k.t)..' · '..T(whereOf(ev)))b[#b+1]={'t',T(k.e)}
b[#b+1]={'s',S.F(L(-1546),ev.left)..(here and''or' '..L(-1547))}if ev.k=='building'and here then
b[#b+1]={'b',sums(T(k.o[1][1])),function()optRun(k.o[1],h,t);S.note(L(-1548));S.save()end,nil,optCan(k.o[1],h,t)}
elseif not here and ev.town>0 then
b[#b+1]={'b',L(-1549),function()U.go('trip',ev.town)end}end
b[#b+1]=rule()end
if#pr.ev==0 then b[#b+1]={'t',L(-1550)}end
return b
end
U.dealsMore[#U.dealsMore+1]={{'0O9','0O9'},'events',function()local l=events();return l and l[1]~=nil end}
local ptab=1
local cover={}scr.press=function()local st,pr,h,t=S.st,state(),hero(),Hero.town()local n=currentNo(t)local it=issue(Press.view or n or 0)if not it then
Press.view=nil
local b={{'h',paperName(t)},{'s',L(-1551)}}
if n then
if cover.n~=n or cover.t~=t.id or cover.st~=st then cover={n=n,t=t.id,st=st,s=(article(compose(n,t)[1]))}end
b[#b+1]=head(monthName(n))b[#b+1]={'t',L(-1552)..'«'..cover.s..'».'}b[#b+1]={'t',L(-1553)}
local a=A.by[Town.has(t,'ads')and'issue'or'issue2']b[#b+1]={'b',sums(L(-1554)),function()A.run(a)if h.dead then S.forget();U.home('dead')else ptab=1;S.save()end
end,S.span(a.mins),A.can(a)}else
b[#b+1]={'t',L(-1555)}
end
if#pr.iss>0 then
b[#b+1]={'b',L(-1556),function()Press.view=pr.iss[#pr.iss].n;ptab=1 end}end
return b
end
local b={{'h',paperName(st.towns[it.c]or t)..' · '..monthName(it.n)},tabRow({L(-1557),L(-1558),L(-1559),L(-1560)},ptab,function(d)ptab=d end)}
local any
for _,e in ipairs(it.a)do
if e[1]==ptab then
local title,body,go=article(e)any=true
b[#b+1]=head(title)b[#b+1]={'t',body}if go and go~=t.id and st.towns[go]then b[#b+1]={'b',L(-1549)..': '..Town.name(st.towns[go]),function()U.go('trip',go)end}end
b[#b+1]=rule()end
end
if ptab==4 then
local ad=ADS:get(it.ad)or ADS:get(1)b[#b+1]=head(L(-1142))b[#b+1]={'t',T(ad[1])}if it.done then b[#b+1]={'s',L(-1561)}elseif it.n~=n or it.c~=t.id then b[#b+1]={'s',L(-1562)}
else
b[#b+1]={'b',sums(T(ad[2])),function()st.min=st.min+ad[3]h.energy=max(0,h.energy-Hero.tire(ad[4]))it.done=true
local lucky=not ad[7]or dice(100)<=60
local fx=lucky and ad[5]or{cash=(ad[5].cash or 0)<0 and ad[5].cash or nil}S.note(tell('ad',h.town,{ad[1],ad[6]and(lucky and ad[6]or ad[7])or DONE},applyFx(fx,t)))
S.save()end,nil,h.energy<Hero.tire(ad[4])+5 and L(-1223)or(ad[5].cash or 0)<0 and h.cash<-ad[5].cash*RATE and L(-416)or st.min+ad[3]>S.DAY and L(-179)or nil}
end
elseif ptab==2 and not any then b[#b+1]={'t',L(-1563)}end
b[#b+1]={'gap',8}local at=1
for i,x in ipairs(pr.iss)do if x==it then at=i end end
local g={'g'}local function to(m,label)g[#g+1]={label or monthName(m),function()Press.view=m;U.page=1 end}end
if at>1 then to(pr.iss[at-1].n)end
if at<#pr.iss then to(pr.iss[at+1].n)elseif n and it.n<n then to(n,L(-1564))end
if#g>1 then b[#b+1]=g end
return b
end
U.dealsMore[#U.dealsMore+1]={{'0O6','0O6'},'press'}U.spotMore[#U.spotMore+1]=function(b,t,i)
if not Town.isOpen(t,i)then return end
local tags=Town.at(t,i).tags or''if tags:find('ads',1,true)or tags:find('mail',1,true)then
b[#b+1]={'b',L(-1565),function()Press.view=nil;U.go('press')end}end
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
local D=S.data(3320,0,61,{hello=1,work=2,town=3,gossip=4,complain=5,praise=6,bad=7,joke=8,laugh=9,silence=10,life1=11,life2=12,life3=13,life4=14,life5=15,ask1=16,ask2=17,ask3=18,ask4=19,ask5=20,ask6=21,ask7=22,ask8=23,ask9=24,ask10=25,ask11=26,ask12=27,ask13=28,ask14=29,ask15=30,ask16=31,ask17=32,ask18=33,ask19=34,ask20=35,ask21=36,ask22=37,req1=38,req2=39,req3=40,req4=41,req5=42,req6=43,trait=44,lesson=45,lunch=46,gave=47,gifts=48,topic=49,mood=50,p_money=51,p_home=52,p_alibi=53,p_wed=54,p_drink=55,p_blood=56,p_bet=57,p_fish=58,p_word=59,p_repay=60,p_late=61})local ASKC={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local LIKE={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}local STEP={0,18,32,46,60}local ID={work=2,town=3,gossip=4,complain=5,praise=6,life=7}
function Tk.tier(rel)if rel>=80 then return L(-2035)elseif rel>=55 then return L(-2036)elseif rel>=30 then return L(-2037)elseif rel>=12 then return L(-2038)end
return L(-2039)
end
local function temper(p)return p.tr or S.hash(p.n or 1,p.s or 1,(p.f and 1 or 2)+(p.name and#p.name[1]or 0),29)%6+1 end
local function moodOf(p)local r=S.hash(S.st.seed,S.st.day,(p.n or 1)*31+(p.s or 1),77)%10+1;return r<=3 and 1 or r<=7 and 2 or r<=8 and 3 or 4 end
Tk.temper,Tk.moodOf=temper,moodOf
local function firstName(p)local a=P.pairs(p);return(T(a):match('^%S+'))or''end
local function ref(p,a)a=a or{};a.pf,a.pn,a.ps,a.nm=p.f and true or false,p.n or 1,p.s or 1,p.name and p.name[2]or nil;return a end
local function find(a)for _,q in ipairs(S.st.hero.pp)do
if(q.f and true or false)==a.pf and(q.n or 1)==a.pn and(q.s or 1)==a.ps and(q.name and q.name[2]or nil)==a.nm then return q end
end
end
local function pairsOf(a)return P.pairs(find(a)or{f=a.pf,n=a.pn,s=a.ps})end
local function nameOf(a)local p=find(a);if p then return P.name(p)end;local x,y=pairsOf(a);return T(x)..' '..T(y)end
local function here(p)if p.town~=S.st.hero.town then return L(-395)end end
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
local name=o and firstName(o)or L(-2040)
s=s:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(a,b)return'{o} '..(o and o.f and b or a)end):gsub('{o}',function()return name end)end
s=s:gsub('{(%a)}',function(c)if c=='h'then return(Hero.name():match('^%S+'))elseif c=='n'then return P.name(p)elseif c=='c'then return Town.name(t)
elseif c=='m'then return mayor(t)elseif c=='r'then return p.work>0 and Town.isOpen(t,p.work)and S.T(Town.at(t,p.work).name)or L(-465)elseif c=='p'then return works(t,'plant factory mine')or''elseif c=='w'then
local r=W.roadsOf(t.id)local q=r[1]and r[S.hash(S.st.day,p.s or 1,3)%#r+1]
return q and Town.name(S.st.towns[q[1]==t.id and q[2]or q[1]])or L(-2041)end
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
local l={}if h.ill then l[#l+1]=L(-2042)end
if h.mood<40 then l[#l+1]=L(-2043)end
if h.energy<30 then l[#l+1]=L(-2044)end
if not h.job then l[#l+1]=L(-2045)end
if x.m>=9 and(h.dress or 0)==0 then l[#l+1]=L(-2046)end
if not h.home then l[#l+1]=L(-2047)end
if h.cash>600*RATE and not x.boss then l[#l+1]=L(-2048)end
if h.job and not h.hasRec then l[#l+1]=L(-2049)end
local far=Hero.rumour(t)if not far then local r=W.roadsOf(t.id)[1];far=r and S.st.towns[r[1]==t.id and r[2]or r[1]]end
if far then
local pay,made=S.money(Hero.pay(far,1)),works(far,'plant factory mine sawmill workshop')l[#l+1]=made and S.F(L(-2050),Town.name(far),pay,S.lower(made))
or S.F(L(-2051),Town.name(far),pay)end
if#l==0 then return L(-1650)end
return l[S.rnd(#l)]end
local function teachTop(p)return 35+(p.rel>=55 and 10 or 0)+(temper(p)==2 and 10 or 0)end
local function giftOf()local g=D:get('gifts');return g[C.gift or 1]or g[1]end
local function test(id)return function(h,t,i,p)if not p or not p.rel then return L(-2052)end
local no=here(p)if no then return no end
if id=='lesson'then
if p.work==0 or not Town.isOpen(t,p.work)then return L(-406)end
if p.rel<12 then return L(-403)end
if h.learnDay==S.st.day then return L(-2053)end
if h.skill>=teachTop(p)then return L(-2054)end
elseif id=='present'and S.st.day-(p.giftDay or-99)<7 then return L(-2055)end
end
end
local function run(id)return function(h,t,i,p)local day=S.st.day
if id=='lesson'then
h.learnDay=day
h.skill=min(teachTop(p),h.skill+(p.rel>=55 and 2 or 1))if p.last~=day then p.rel=clamp(p.rel+5,0,100);p.last=day end
return S.F(L(-2056),h.skill)..fill(D:get('lesson')[day%4+1],p)
elseif id=='present'then
local g,tr=giftOf(),temper(p)local like=g[3]:find(tostring(tr),1,true)and 2 or((C.gift or 1)+tr)%5==0 and 0 or 1
local n=like==0 and-2 or g[like==2 and 4 or 5]p.giftDay=day
p.rel=clamp(p.rel+n,0,100)if p.mate and p.love and n>0 then p.love=clamp(p.love+n//2,0,100)end
return fill(D:get('gave')[like+1],p)..' '..S.F(L(-2057),(n>0 and'+'or'')..n)end
return S.F(L(-398),P.name(p))end
end
local function act(id,name,t)t.id,t.cat,t.name,t.test,t.run=id,'people',name,test(id),run(id)
t.mins,t.cost,t.tire,t.from,t.to=t.mins or 0,t.cost or 0,t.tire or 0,0,S.DAY+1
A.list[#A.list+1]=t;A.by[id]=t
end
act('chat',{'0WA','0WA'},{mins=30,tire=3})act('lesson',{'0WB','0WB'},{mins=60,tire=7})act('present',{'0WC','0WC'},{tag='goods',mins=30,cost=function()return giftOf()[2]*RATE end})
function Tk.open(p)C.p,C.ru,C.said,C.note,C.ask,C.mode,C.other=p,S.ru,nil,nil,nil,nil,nil
C.line=pick(D:get('hello'),nil,p,around(p))end
local function effects(fx,p)local h,t=S.st.hero,S.st.towns[p.town]local body={}local mood=(fx.mood or 0)-(fx.stress or 0)
if mood~=0 then body.mood=mood end
body.food,body.energy,body.health=fx.satiety,fx.energy,fx.health
if next(body)then Hero.fx(body,'tired')end
if fx.craft and h.skill<30 then h.skill=h.skill+1 end
if fx.fame then h.fame=h.fame or{};h.fame[t.id]=(h.fame[t.id]or 0)+fx.fame end
local c=(fx.cash or 0)*RATE
if c<0 then S.pay('hero',{t.id,'folk'},min(h.cash,-c),'gift')elseif c>0 and t.folk>=c then S.pay({t.id,'folk'},'hero',c,'gift')end
end
local function question(p,x)local seen,l=mem().seen,{}for i=1,22 do
local c=ASKC[i]if not c or x[c]then
local old=false
for _,s in ipairs(seen)do old=old or s==2000+i end
if not old then l[#l+1]=i end
end
end
if#l==0 then return end
local i=l[S.rnd(#l)]seen[#seen+1]=2000+i
if#seen>60 then table.remove(seen,1)end
C.ask,C.askText=i,fill(D:get('ask'..i)[1],p)end
function Tk.say(p,topic)
local st=S.st
local first=p.last~=st.day
local before=p.rel
local ok,why=A.run(A.by[first and'talk'or'chat'],nil,p)S.said=nil
C.said,C.note,C.ask,C.other=nil,nil,nil,nil
if not ok then C.line=why;return false end
local got=p.rel-before
p.rel=before
local tr,md=temper(p),moodOf(p)
local like=LIKE[topic]:byte(tr)-48
if p.topic==topic and like>0 then like=like-1 end
p.topic=topic
if topic=='complain'and md==4 then like=3 elseif md==4 and like>1 then like=like-1 elseif md==1 and like==1 then like=2 end
local base,mood=like==0 and-2 or 1+like*3,5
local x=around(p)
if topic=='joke'then
local fun=S.rnd(100)<=50+Hero.q(5)*6+like*9
C.said=pick(D:get('joke'),7,p,x)C.line=pick(D:get(fun and'laugh'or'silence'),fun and 8 or 9,p,x)base=fun and 6+like*2 or(md==4 or like==1)and-2 or 1
mood=fun and 10 or-3
elseif topic=='life'then
local n=p.known or 0
if n<5 and before>=STEP[n+1]and(like>0 or before>=25)then
local set=D:get('life'..n+1)p.known=n+1
C.line=fill(set[S.hash(p.n or 1,p.s or 1,40+n)%#set+1],p)base=9
elseif n>=5 then C.line=L(-2061);base=4
else C.line=pick(D:get('bad').life,15,p,x);base=n==0 and 1 or 2 end
mood=4
elseif topic=='advice'then C.line=advice(p,x);mood=3
elseif like==0 then C.line=pick(D:get('bad')[topic],ID[topic]+8,p,x);mood=-1
else
C.line=pick(D:get(topic),ID[topic],p,x,tr)if topic=='complain'then mood=6 end
end
Hero.fx({mood=first and mood-4 or mood>0 and mood//2 or mood})if base<0 then p.rel=clamp(before+base,0,100)elseif first then p.rel=clamp(before+max(1,base+got-4),0,100)else C.note=L(-2062)end
if topic=='gossip'and like>0 and C.other and S.rnd(8)==1 then
local o=C.other
o.rel=max(0,o.rel-3)C.said=S.F(L(-2063),firstName(o))end
C.other=nil
if S.rnd(5)<=2 and p.askDay~=st.day then p.askDay=st.day;question(p,x)end
return true
end
function Tk.answer(p,k)local q=C.ask and D:get('ask'..C.ask)local a=q and q[2][k]if not a then return false end
local h,fx=S.st.hero,a[4]if fx and(fx.cash or 0)<0 and h.cash<-fx.cash*RATE then C.note=L(-416);return false end
local n,tr=a[2],tostring(temper(p))if a[5]and a[5]:find(tr,1,true)then n=n+3 end
if a[6]and a[6]:find(tr,1,true)then n=n-4 end
p.rel=clamp(p.rel+n,0,100)if fx then effects(fx,p)end
C.said,C.note,C.ask=nil,nil,nil
C.line=fill(a[3],p)..' '..S.F(L(-2057),(n>0 and'+'or'')..n)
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
local who=(p.kin==1 and L(-2064)or p.kin==2 and L(-2065)or T(D:get('trait')[temper(p)]))..S.F(L(-2066),p.age)
U.text(cx,y+72,U.wrap(who,17,cw)[1],17)U.text(cx,y+95,L(-2067)..T(D:get('mood')[md]),17)U.text(cx,y+117,S.F(L(-2068),p.known or 0),16)end}end
local function terms(a)local out={}local cost=A.costOf(a,Hero.town(),0)
if A.start(a)>S.st.min then out[#out+1]=L(-452)..S.clock(A.start(a))end
if a.mins>0 then out[#out+1]=S.span(a.mins)end
if cost>0 then out[#out+1]=S.money(cost)end
return#out>0 and table.concat(out,' · ')or nil
end
local function gone(p)if type(p)=='table'and p.rel then for _,q in ipairs(S.st.hero.pp)do if q==p then return end end end
return{{'h',L(-492)},{'t',L(-2069)},{'b',L(-441),function()U.back()end}}end
local function notNow(b)b[#b+1]={'b',L(-2070),function()C.mode=nil end};return b end
scr.people=function()local h,t=S.st.hero,Hero.town()local b={{'h',L(-492)}}if#h.pp==0 then b[#b+1]={'t',L(-493)}end
for _,p in ipairs(h.pp)do
b[#b+1]={'b',P.name(p),function()U.go('person',p)end,(p.town~=t.id and Town.name(S.st.towns[p.town])..' · 'or'')..Tk.tier(p.rel)..' · '..p.rel}end
local m=S.st.talk
if m and#m.owed>0 then
b[#b+1]={'gap',6}for _,o in ipairs(m.owed)do b[#b+1]={'r',L(-2071),nameOf(o)..': '..S.money(o.full)}end
end
b[#b+1]={'s',L(-494)}return b
end
scr.person=function(p)local b=gone(p)if b then return b end
b={card(p)}if S.said then b[#b+1]={'note',S.said}end
b[#b+1]={'t',P.about(p)}
b[#b+1]={'b',L(-2072),function()Tk.open(p);U.go('talk',p)end,nil,here(p)}for id in('treat stay repay letter'):gmatch('%a+')do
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
b[#b+1]={'b',L(-2073),function()C.ask,C.note=nil,nil end}return b
end
if C.mode=='gift'then
b[#b+1]={'s',L(-2074)}if not Town.has(Hero.town(),'goods')then
b[#b+1]={'t',L(-2075)}
else
for k,g in ipairs(D:get('gifts'))do
C.gift=k
b[#b+1]={'b',T(g[1]),function()C.gift=k;if deed('present',p)then C.mode=nil end end,S.money(g[2]*RATE),(A.can(A.by.present,nil,p))}end
end
return notNow(b)end
if C.mode=='help'then
b[#b+1]={'s',L(-2076)}
for id in('tip stay borrow'):gmatch('%a+')do
local a=A.by[id]b[#b+1]={'b',S.T(a.name),function()deed(id,p)end,terms(a),(A.can(a,nil,p))}end
local no=S.st.day-(p.helpDay or-99)<14 and L(-2077)
or h.hasRec and L(-2078)or nil
b[#b+1]={'b',L(-2079),function()p.helpDay=S.st.day;h.hasRec=true
S.news({'0WW','0WW'},0,P.pairs(p))
C.said,C.note=nil,nil
C.line=L(-2081)end,nil,no}return notNow(b)end
b[#b+1]={'s',S.F(L(-2082),S.span(A.by[p.last~=S.st.day and'talk'or'chat'].mins))}
local g={'g'}for _,q in ipairs(D:get('topic'))do g[#g+1]={T(q[2]),function()Tk.say(p,q[1])end}end
b[#b+1]=g
local function mode(m)return function()C.mode,C.said,C.note=m,nil,nil end end
g={'g',{L(-2059),function()deed('lesson',p)end},
{L(-2083),function()deed('treat',p,true)end},{L(-2084),mode('gift')}}if p.rel>=55 then g[#g+1]={L(-2085),mode('help')}end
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
p.rel=max(0,p.rel-(t==6 and 20 or 18))S.news({'0Wc','0Wc'},0,x,y)return
elseif i==2 then
if t==4 then Hero.fx({energy=-16,mood=-3})elseif t==5 then Hero.fx({mood=-4})else S.pay('hero',{p.town,'folk'},half(a),'gift')end
p.rel=clamp(p.rel+PART[t],0,100)return
end
local f=FULL[t]if t<=2 then
S.pay('hero',{p.town,'folk'},n,'loan')owe(p,a,t==1 and((p.rel>=72 or S.rnd(100)<=75)and n or n//2)or S.rnd(100)<=80 and n or n*6//10,1,14)elseif t<=4 then S.pay('hero',{p.town,'biz'},n,'gift')
elseif t==5 then
if h.job and h.job.due>=n then h.job.due=h.job.due-n else S.pay('hero',{p.town,'biz'},min(h.cash,n),'gift')end
else h.hasRec=nil end
Hero.fx({energy=f[2],mood=f[3],health=t==3 and-4 or 0},'tired')p.rel=clamp(p.rel+f[1],0,100)p.last=S.st.day
local done=D:get('req'..t)[4]
S.news(done,0,x,y,S.money(n))return S.F(T(done),T(x),T(y),S.money(n))end
local function reqCan(a,i)local h,n,t=S.st.hero,a.amt,a.tpl
if i==1 then
if not(t<=2 and h.cash>=n or t==3 and h.cash>=n and h.energy>=30 and h.health>25 or t==4 and h.cash>=n and h.energy>=26
or t==5 and h.energy>=24 and(h.cash>=n or h.job and h.job.due>=n)or t==6)then
return L(-2087)end
elseif i==2 and not(t==4 and h.energy>=18 or t==5 or t~=4 and h.cash>=half(a))then
return L(-2088)
end
end
local function palText(v,a)local s=sums(T(v))s=s:gsub('{n}',function()return nameOf(a)end):gsub('{m}',function()return S.money(a.v or 0)end)return(s:gsub('{([^{}|]*)|([^{}|]*)}',a.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',S.st.hero.sex==2 and'%2'or'%1'))
end
local function nearer(p,n)p.rel=clamp(p.rel+(n>0 and p.rel>60 and max(1,n*(105-p.rel)//45)or n),0,100)if n>0 then p.last=S.st.day end
return n>=8 and L(-2089)or n<=-8 and L(-2090)or''
end
local function receive(town,n)n=min(n,max(0,S.st.towns[town].folk))if n>0 then S.pay({town,'folk'},'hero',n,'loan')end
return n
end
local function palDo(a,i)local p,h=find(a),S.st.hero
local page=D:get('p_'..tostring(a.k))if not p or not page then return end
local q,town=page[i+2],p.town
local v=(a.v or 0)*(q.part or 100)//100
if q.part and v<1 then v=1 end
if(q.pay or q.bet)and h.cash<v then S.note(S.F(L(-180),S.money(v)));return false end
local s,good,n,tail=q.x,true,0,''if q.poor then s=h.cash<q.poor*RATE and q.x or q.y end
if q.pay then
S.pay('hero',{town,q.pay},v,q.why)if q.owe then owe(p,{amt=v},v,2,250+S.rnd(400))end
end
if q.try then good=S.rnd(100)<=clamp(q.try[2]+30+Hero.q(q.try[1])*8,8,93)elseif q.chance then good=S.rnd(100)<=q.chance end
if q.ok then s=good and q.ok or q.bad end
if q.bet then
S.pay('hero',{town,'biz'},v,'gift')local r=S.rnd(100)n=r<=30 and v*3 or r<=55 and v or 0
if n>0 then S.pay(S.st.towns[town].biz>=n and{town,'biz'}or'world','hero',n,'gift')end
s=r<=30 and q.ok or r<=55 and q.even or q.bad
end
if q.get then n=receive(town,a.v*q.get//100)end
if q.late then n=receive(town,a.v*(S.rnd(100)<=55 and 7 or 2)//10)end
if q.fine and not good then
local fine=min(h.cash,clamp(h.cash//50,20*RATE,3000*RATE))if fine>0 then S.pay('hero',{town,'gov'},fine,'fine');tail=' '..S.F(L(-2091),S.money(fine))end
end
if q.energy or q.health then Hero.fx({energy=q.energy,health=q.health and-min(-q.health,max(0,h.health-10))},'tired')end
if q.stock and good then h.stock=h.stock+q.stock end
if q.jobless=='any'or q.jobless and not good then p.work=0 end
if q.badcl and not good then nearer(p,q.badcl)end
local text=S.F(palText(s,a),S.money(n))..tail
if q.die and good then
S.news({'069','069'},0,P.pairs(p))local pp=h.pp
for k=#pp,1,-1 do if pp[k]==p then table.remove(pp,k)end end
end
if q.mood then Hero.fx({mood=(2*q.mood-(q.st or 0))//2})end
return text..(q.cl and nearer(p,q.cl)or'')end
local function three(label,can,go)local o={}for i=1,3 do o[i]={function(a)return label(a,i)end,function(a)return go(a,i)end,can=can and function(a)return can(a,i)end}end
return o
end
Scene.def('tk_req',{t={'0Wi','0Wi'},who=find,
x=function(a)local p=find(a)if not p then return L(-2093)end
local r=D:get('req'..a.tpl)return Tk.tier(p.rel)..', '..p.rel..'/100. '..reqText(r[5][a.v or 0]or r[1],a)
end,o=three(function(a,i)if i==3 then return S.F(L(-2094),a.tpl==6 and 20 or 18)end
return reqText(D:get('req'..a.tpl)[i+1],a)end,reqCan,reqDo)})Scene.def('tk_pal',{who=find,t=function(a)local page=D:get('p_'..tostring(a.k));return page and T(page[1])or''end,
x=function(a)local page=D:get('p_'..tostring(a.k));return page and palText(page[2],a)or''end,o=three(function(a,i)local page=D:get('p_'..tostring(a.k));return page and palText(page[i+2][1],a)or L(-672)end,nil,palDo)})local function palPage(p,m)
local h,can=S.st.hero,{}local age=Hero.age()local function add(k,n,top)if k~=m.palLast and(m.used[k]or 0)<(top or 2)then for _=1,n do can[#can+1]=k end end end
add('fish',2,3);add('drink',1);add('blood',1,1);add('alibi',age<50 and 2 or 1,1)if h.home and h.home.town==h.town then add('home',1,1)end
local owes=false
for _,o in ipairs(m.owed)do if o.k==2 and find(o)==p then owes=true end end
if not owes then add('money',3)end
if not p.wed and age>=22 and age<50 then add('wed',3,1)end
if h.cash>=60*RATE then add('bet',2,1)end
if h.cash>=2000*RATE or age>=35 then add('word',1,3)end
return can[1]and can[S.rnd(#can)]end
local SUM={money=1215,bet=1540,blood=625}S.on('week',function()local st,h=S.st,S.st.hero
if not h or h.dead or Scene.waiting()>0 then return end
local m=mem()if st.day-m.reqDay>=28 and S.rnd(100)<=22 then
local c={}for _,p in ipairs(h.pp)do
if not p.kin and p.town==h.town and p.rel>=32 and st.day-(p.reqDay or-99)>=56 then c[#c+1]=p end
end
if c[1]then
local p=c[S.rnd(#c)]local pool={1,2,3,4}if h.job then pool[#pool+1]=5 end
if h.hasRec then pool[#pool+1]=6 end
local tpl=pool[S.rnd(#pool)]if tpl==m.reqTpl then tpl=pool[1]==tpl and pool[2]or pool[1]end
local amt=tpl==1 and(24+S.rnd(5)*6)*RATE or tpl==2 and 30*RATE or tpl==3 and 10*RATE or tpl==4 and 8*RATE
or tpl==5 and max(40,Hero.pay(st.towns[h.job.town],h.job.tier)//6)or 16*RATE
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
if not p.kin then S.news({'0Wl','0Wl'},0,P.pairs(p))end
elseif p.fr and p.rel<45 then p.fr=nil end
end
local m=st.talk
if not m then return end
for i=#m.owed,1,-1 do
local o=m.owed[i]if st.day>=o.due then
local p=find(o)if not p then table.remove(m.owed,i)elseif o.k==2 then
if Scene.push('tk_pal',ref(p,{k=S.rnd(100)<=61+p.rel//5 and'repay'or'late',v=o.amt}))then table.remove(m.owed,i)end
else
local x,y=P.pairs(p)local n=receive(o.town,o.amt)if n<o.full then S.news({'0Wm','0Wm'},0,x,y,S.money(n),S.money(o.full))else S.news({'0Wn','0Wn'},0,x,y,S.money(n))end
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
local function cash(d)local h,c=hero(),d*RATE
local t=S.st.towns[h.town]if c>0 then S.pay(t.folk>=c and{t.id,'folk'}or'world','hero',c,'scene')else
c=-min(h.cash,-c)if c<0 then S.pay('hero',{t.id,'folk'},-c,'scene')end
end
return c
end
local function boss()local job=hero().job
if not job then return end
local t=S.st.towns[job.town]local k=Town.at(t,job.plot)return{t.id,k and k.pub and'gov'or'biz'},Hero.pay(t,job.tier),t
end
local function bonus(v)local acct,pay,t=boss()if not acct then return 0 end
local n=min(max(2*RATE,pay*v//100),max(0,t[acct[2]]))
if n>0 then S.pay(acct,'hero',n,'bonus')end
return n
end
local function fine(v)local acct,pay=boss()if not acct then return 0 end
local n=min(hero().cash,max(2*RATE,pay*v//100))if n>0 then S.pay('hero',acct,n,'fine')end
return n
end
local function signed(v)return(v>0 and'+'or'')..v end
local atWork=false
local BODY={{'health',{'0Hu','0Hu'}},{'energy',{'0Hv','0Hv'}},{'satiety',{'0Hw','0Hw'}},{'mood',{'0Hx','0Hx'}}}local function fxs(fx,a)local h,st=hero(),S.st
local out,tail={},{}if fx.cash then
local c=cash(fx.cash)
if c~=0 then out[#out+1]=(c>0 and'+'or'-')..S.money(c>0 and c or-c)end
end
for _,b in ipairs(BODY)do
local k=b[1]local d=fx[k]if k=='mood'then
d=(fx.mood or 0)-(fx.stress or 0)if fx.mood and fx.stress then d=d*2//3 end
if d==0 then d=nil end
end
if d then
local key=k=='satiety'and'food'or k
local was=h[key]if d<0 and(k=='health'or k=='satiety')then d=-min(-d,max(0,was-15))end
Hero.fx({[key]=d},atWork and'work'or'ill')d=h[key]-was
if d~=0 then out[#out+1]=S.T(b[2])..' '..signed(d)end
end
end
if fx.mins then st.min=min(S.DAY,st.min+fx.mins);out[#out+1]=S.span(fx.mins)end
if fx.rations then h.stock=h.stock+fx.rations*2;out[#out+1]=L(-2098)..fx.rations..L(-2099)end
if fx.bonus then
local n=bonus(fx.bonus)if n>0 then tail[#tail+1]=L(-2100)..S.money(n)..'.'end
end
if fx.raise then
local n=bonus(fx.raise*12)if n>0 then tail[#tail+1]=L(-2101)..S.money(n)..'.'end
end
if fx.fine then
local n=fine(fx.fine)if n>0 then tail[#tail+1]=L(-2102)..S.money(n)..'.'end
end
local skl=fx.skl or fx.craft and fx.craft[2]
if skl then
local top=h.job and fx.skl and max(h.skill,K.tier[h.job.tier].top)or 100
local n=min(top,h.skill+(skl+1)//2)-h.skill
if n>0 then h.skill=h.skill+n;tail[#tail+1]=L(-2103)..n..'.'end
end
if fx.fame then
h.fame=h.fame or{}h.fame[h.town]=(h.fame[h.town]or 0)+fx.fame
tail[#tail+1]=L(-2104)..signed(fx.fame)..'.'end
if fx.rec then h.hasRec=true;tail[#tail+1]=L(-2105)end
local who,d=fx.tr and person(a),fx.tr
if fx.trust then
d=fx.trust
for _,p in ipairs(h.pp)do if p.town==h.town and not p.kin and(not who or p.rel>who.rel)then who=p end end
end
if who then
who.rel=clamp(who.rel+d,0,100)who.last=st.day
tail[#tail+1]=P.name(who)..L(-2106)..signed(d)..'.'end
if fx.meds and h.ill and h.ill.sev==1 then h.ill.len=h.ill.len-1;tail[#tail+1]=L(-2107)end
if fx.cond then
local home=h.home
if home then
local t=st.towns[home.town]local p=t.plots[home.plot]local c=clamp(Town.condOf(p)+fx.cond,1,10)if c~=Town.condOf(p)then
t.plots[home.plot]=Town.setCond(p,c);Town.touch(t)tail[#tail+1]=L(-2108)..signed(fx.cond)..'.'
end
end
end
if fx.hurt then
Hero.fx({health=-min(10,max(0,h.health-15))},'work')if not h.ill then h.ill={sev=1,days=0,len=5}end
tail[#tail+1]=L(-2109)end
if fx.cold then cold(a)end
if fx.miss and h.job then h.job.miss=h.job.miss+fx.miss;tail[#tail+1]=L(-2110)end
if fx.sack and h.job then
Hero.lose({'0W-','0W-'})tail[#tail+1]=L(-2111)end
local s=#out>0 and'('..table.concat(out,', ')..')'or''
if#tail>0 then s=s..(s~=''and' 'or'')..table.concat(tail,' ')end
return s
end
local function tell(fx,a,text)local s=fxs(fx,a)if not text then return s end
return(text:gsub('^ ',''))..(s~=''and'\n'..s or'')end
local function short(n)n=n*RATE
if hero().cash<n then return S.F(L(-180),S.money(n))end
end
local PAGES=S.data(3381,0,66,{d_cow=1,d_hail=2,d_change=3,d_queue=4,d_press=5,d_plan=6,d_night=7,d_hen=8,d_dunce=9,d_mother=10,d_case=11,d_rumor=12,d_penny=13,d_rider=14,d_road=15,d_salt=16,d_wire=17,d_sweep=18,d_cut=19,d_strike=20,d_invent=21,d_cat=22,d_wallet=23,d_lot=24,d_photo=25,d_noise=26,d_old=27,d_class=28,q_circus=29,q_petard=30,q_twin=31,q_flat=32,q_bees=33,q_piano=34,q_chess=35,q_ring=36,q_vote=37,q_ladder=38,q_film=39,q_swap=40,q_frost=41,q_heat=42,q_goat=43,q_ghost=44,q_match=45,q_debtor=46,q_lamp=47,q_lost=48,q_stamp=49,q_guard=50,q_string=51,q_find=52,q_defend=53,hd_newyear=54,hd_thaw=55,hd_labour=56,hd_fires=57,hd_fair=58,hd_memory=59,v_quarrel=60,v_peace=61,h_leak=62,h_mice=63,h_wall=64,h_orchard=65,h_guests=66})local VIL=S.data(3447,10,10,nil)local ROAD=S.data(3457,7,7,nil)local SPECIAL={function(a)S.pay('hero','world',25*RATE,'scene')if pct(42+Hero.q(4)*8)then
S.pay('world','hero',160*RATE,'scene')return say(L(-2709),a)..'\n'..fxs({fame=5},a)
end
return L(-2710)end,function()S.pay('hero','world',2*RATE,'scene')local r=S.rnd(1000)local n=r<=2 and 1000 or r<=30 and 60 or r<=180 and 5 or 0
if n>0 then S.pay('world','hero',n*RATE,'scene')end
return n==0 and L(-2711)or n>=1000 and L(-2712)..' (+'..S.money(n*RATE)..')'or L(-2713)..S.money(n*RATE)..'.'
end,function(a)return tell({cash=3+hero().skill//5+S.rnd(4),energy=-16,fame=3},a,L(-2714))end,}local function outcome(e,a)if e.special then return SPECIAL[e.special](a)end
if e.pick then local c=e[S.rnd(e.pick)];return tell(c[1],a,say(c[2],a))end
local ok
if e.luck then ok=pct(e.luck+Hero.q(6)*4)elseif e.try==0 then ok=pct(36+hero().skill*3//4)elseif e.also then ok=pct(55+(Hero.q(e.try)+Hero.q(e.also))*5)elseif e.try then ok=pct(55+Hero.q(e.try)*10)else return fxs(e,a)end
return tell(ok and e[1]or e[2],a,say(ok and e[3]or e[4],a))
end
local function pageOf(id)local c,n=id:byte(1),tonumber(id:match('%d+'))if c==118 and n then
local v=VIL:get(n)if not v then return end
local b=id:sub(-1)=='b'return{t=v[1],x=v[b and 4 or 2],o=v[b and 5 or 3]}elseif c==114 and n then
local e=ROAD:get(n)return e and{t={'0gR','0gR'},x=e[1],o={e[2],e[3]}}
end
return PAGES:get(id)end
local function run(d,o,a)local fx=o[2]atWork=a.w or false
local tail=fx and outcome(fx,a)or''local said=o[3]and say(o[3],a)or''local text=said..(said~=''and tail~=''and'\n'or'')..tail
if text==''then text=L(-2716)end
local t,label=d.t,o[1]if a.n or a.name or S.T(label):find('[{<$]')then S.news({'{1}.','{1}.'},hero().town,{t[1],t[2]})else S.news({'{1}: {2}.','{1}: {2}.'},hero().town,{t[1],t[2]},{label[1],label[2]})end
return text
end
local function cur()local q=S.st.scenes;local e=q and q[1];return e and e.a end
Scene.def('day',setmetatable({t=function(a)local d=pageOf(a.id);return d and S.T(d.t)or''end,x=function(a)local d=pageOf(a.id)if not d then return''end
local s=say(d.x,a)local m=d.more
if m then s=s..'\n'..say(m[(S.year()+#a.id)%#m+1],a)end
return s
end,who=function(a)return person(a)end,
},{__index=function(_,k)if k~='o'then return end
local a=cur()local d=a and a.id and pageOf(a.id)if not d then return end
local out={}for i,o in ipairs(d.o)do
local need=o.need or(o[2]and not o[2].try and not o[2].luck and(o[2].cash or 0)<0 and-o[2].cash)out[i]={function(x)return say(o[1],x)end,function(x)return run(d,o,x)end,can=need and function()return short(need)end or nil}
end
return out
end}))local PLANT,SELL,COOK,HEAL,TEACH={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}local TRADE={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=PLANT,plant=PLANT,sawmill=PLANT,
mine={'d_press','q_find'},market=SELL,shop=SELL,store={'d_change','d_queue','d_penny'},tavern=COOK,cafe=COOK,restaurant=COOK,bank={'d_penny'},hospital=HEAL,clinic=HEAL,school=TEACH,college=TEACH,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},
townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local LO={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}local HI={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}
local WORK={'d_cut','d_strike','d_invent'}local STREET={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor',
'q_lamp','q_lost'}local HOLIDAYS={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}Days.TRADE,Days.STREET,Days.WORK,Days.HOLIDAYS=TRADE,STREET,WORK,HOLIDAYS
local NVIL=10
function Days.ids()
local out={}for _,l in pairs(TRADE)do for _,id in ipairs(l)do out[id]=true end end
for _,id in ipairs(WORK)do out[id]=true end
for _,id in ipairs(STREET)do out[id]=true end
for _,e in ipairs(HOLIDAYS)do out[e[3]]=true end
for _,id in ipairs{'h_leak','h_mice','h_wall','h_orchard','h_guests','v_quarrel','v_peace'}do out[id]=true end
for i=1,NVIL do out['v'..i..'a'],out['v'..i..'b']=true,true end
for i=1,ROAD.n do out['r'..i]=true end
return out
end
Days.page=pageOf
local function clocks()local st=S.st
local d=st.days
if not d then
local day=st.day
d={n=day+12,v=day+20,h=day+30,r=day+3,last=day-9,u=0}
st.days=d
end
st.seen=st.seen or{}return d
end
local function fits(id,gap,tier)local at=S.st.seen[id]if at and S.st.day-at<=gap then return false end
if tier and(tier<(LO[id]or 1)or tier>(HI[id]or 4))then return false end
if id=='q_frost'then return S.winter()end
if id=='q_heat'then local m=S.month();return m>=6 and m<=8 end
return id~='q_film'or S.year()>=1910
end
local function walk(want)local h,st=hero(),S.st
local job,sum=h.job,0
if job then
local k=Town.at(st.towns[job.town],job.plot)local l=k and TRADE[k.id]if l then
for _,id in ipairs(l)do
if fits(id,400,job.tier)then sum=sum+5;if want and sum>=want then return id,true end end
end
end
if st.day-job.since>=56 then
for _,id in ipairs(WORK)do if fits(id,900)then sum=sum+1;if want and sum>=want then return id,true end end end
end
end
for _,id in ipairs(STREET)do if fits(id,900)then sum=sum+1;if want and sum>=want then return id end end end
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
local p=h.pp[(st.day+i)%n+1]
if p.town==h.town and not p.kin then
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
d.v=st.day+14+S.rnd(14)return true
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
local id=list[S.rnd(#list)]if id~=d.hl and push(id,{},d)then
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
for _,e in ipairs(HOLIDAYS)do
if e[1]==m and e[2]==dm then
if not(h.jail or h.army)then push(e[3],{},d)end
return
end
end
if h.ill and h.ill.sev==2 or h.health<20 or h.jail or h.army or Scene.waiting()>0 or day-d.last<3 then return end
if day-h.day0<12 then return end
if day%7==0 then
if day>=d.v and people(d)then return end
if day>=d.h and atHome(d)then return end
end
if day<d.n then return end
local sum=walk()if sum>0 then
local id,work=walk(S.rnd(sum))if id then push(id,{w=work or nil},d)end
end
d.n=day+9+S.rnd(14)
end)local go=S.A and S.A.by.go
if go then
local old=go.run
go.run=function(h,t,i,x)local text=old(h,t,i,x)local mode=x and x.mode and x.mode.id
if(mode=='foot'or mode=='cart')and not h.dead and not(h.jail or h.army)and Scene.waiting()==0 then
local d=clocks()local day=S.st.day
if day>=d.r and day-d.last>=2 and day-h.day0>=12 then
local id=mode=='foot'and S.rnd(4)or 4+S.rnd(3)if id==d.rl then id=mode=='foot'and id%4+1 or 5+(id-4)%3 end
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
function Fam.together()return together(mate())end
local function first(p)return P.name(p):match('^%S+')end
local tmp={s=1}local function kidName(k)tmp.f,tmp.n=k.f,k.n;return first(tmp)end
local function kidPair(k)tmp.f,tmp.n=k.f,k.n;return(P.pairs(tmp))end
local function signed(n)return(n>0 and'+'or'')..n end
local function workPlot(t,r)local list={}for i=1,#t.plots do if Town.isOpen(t,i)and Town.at(t,i).jobs>0 then list[#list+1]=i end end
return#list>0 and list[r%#list+1]or 0
end
local function short(n)if hero().cash<n then return S.F(L(-180),S.money(n))end end
local function spend(n,town,gov)local no=short(n)if no then S.note(no);return false end
S.pay('hero',{town or hero().town,gov and'gov'or'biz'},n,'family')return true
end
local function gain(n)local t=Hero.town()S.pay(t.folk>=n and{t.id,'folk'}or'world','hero',n,'family')
end
local function spendTime(mins)local st=S.st
if st.min+mins>S.DAY then return L(-179)end
end
local function lookOfPerson(p)if not p.look then p.look=S.Face.random(p.f and 2 or 1,(p.n or 1)*977+(p.s or 1)*131+(p.f and 7 or 0))end
return p.look
end
local function lookOf(k)if not k.look then
local h,Fc=hero(),S.Face
local seed=k.n*131+k.b%9973+(k.f and 7 or 0)local c=Fc.parse(Fc.random(k.f and 2 or 1,seed))if not k.ad then
local a=Fc.parse(h.look or Fc.random(h.sex,5+(h.n or 1)))local q=mate()local b=q and Fc.parse(lookOfPerson(q))or Fc.parse(Fc.random(k.f and 2 or 1,seed+5))
for _,j in ipairs{1,3,4,5,6,7,11}do c[j]=S.hash(seed,60+j)%2==0 and a[j]or b[j]end
end
c[8],c[10]=1,1
k.look=table.concat(c,'.')end
return k.look
end
local function mateStats(p)local out={}for j=1,6 do out[j]=2+S.hash(p.n or 1,p.s or 1,j,5)%5 end
return out
end
local CHS={{'0gT','0gT'},{'0gU','0gU'},{'0gV','0gV'},
{'0gW','0gW'},{'0gX','0gX'},{'0gY','0gY'}}local function fit(k)if not k.st then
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
local function kidOf(a)local f=S.st.fam;return f and f.kids[a.k or 0]end
local function near(a,n)local k=kidOf(a);if k then k.bond=clamp(k.bond+n,0,100)end end
local function try(j,base)return S.rnd(100)<=base+30+Hero.q(j)*8 end
local ODD={['Пётр']='Петра',['Отец']='Отца'}local function cases(n,fem)if not S.ru or ODD[n]then return ODD[n]or n,ODD[n]or n end
local s=n:match('^(.*)а$')if s then
local hard=not(s:match('г$')or s:match('к$')or s:match('х$')or s:match('ж$')or s:match('ш$')or s:match('ч$')or s:match('щ$'))
return s..(hard and'ы'or'и'),s..'у'end
s=n:match('^(.*)ья$')if s then return s..'ьи',s..'ью'end
s=n:match('^(.*)я$')if s then return s..'и',s..'ю'end
if fem then return n,n end
s=n:match('^(.*)й$')or n:match('^(.*)ь$')if s then return s..'я',s..'я'end
return n..'а',n..'а'
end
local function nameOf(a)if a.who then return first(a.who)end
if a.k then local k=kidOf(a);return k and kidName(k)or''end
if a.nm then tmp.f,tmp.n=a.f,a.nm;return first(tmp)end
if a.kin then return a.kin==1 and L(-2723)or L(-2065)end
if a.p then local q=mate();return q and first(q)or''end
return''end
local function raw(x)return(tostring(x or''):gsub('%%','%%%%'))end
local function say(v,a)local s=type(v)=='table'and sums(T(v))or v
local n=nameOf(a)local gen,acc=cases(n,a.f)local t=S.st.towns[a.c or hero().town]s=s:gsub('{n}',raw(n)):gsub('{g}',raw(gen)):gsub('{v}',raw(acc)):gsub('{c}',t and raw(Town.name(t))or'?')
:gsub('{m}',raw(a.v and S.money(a.v)or a.m))if S.ru and a.kin then
for _,k in ipairs{'Отец','Мама','Отца','Маму','Мамы'}do s=s:gsub('([%a\128-\255,] )'..k..'%f[^%w\128-\255]',function(b)return b..S.lower(k)end)end
end
s=s:gsub('{([^{}|]*)|([^{}|]*)}',a.f and'%2'or'%1')
return(s:gsub('<([^<>|]*)|([^<>|]*)>',hero().sex==2 and'%2'or'%1'))end
local function apply(fx,a,notes)local h=hero()if fx.cash and fx.cash<0 and not spend(-fx.cash*RATE,a.c)then return false end
if fx.cash and fx.cash>0 then gain(fx.cash*RATE)end
local e={}local mood=(fx.mood or 0)-(fx.stress or 0)//2
if mood~=0 then e.mood=mood end
if fx.energy then e.energy=fx.energy end
Hero.fx(e)if fx.love then
local q=mate()if q then q.love=clamp(q.love+fx.love,0,100);notes[#notes+1]=L(-2724)..signed(fx.love)..'.'end
end
local k=kidOf(a)if k then
if fx.bond then k.bond=clamp(k.bond+fx.bond,0,100);notes[#notes+1]=kidName(k)..L(-2106)..signed(fx.bond)..'.'end
if fx.kidedu then k.edu=max(k.edu or 1,fx.kidedu)end
if fx.away then k.away,k.sch,k.tut=true,nil,nil end
end
if fx.craft and h.skill<60 then h.skill=min(60,h.skill+fx.craft[2])end
if fx.fame then h.fame=h.fame or{};h.fame[h.town]=(h.fame[h.town]or 0)+fx.fame end
if fx.rations then h.stock=h.stock+fx.rations*2 end
return true
end
local function costOf(op,a)local c=op.cost;if type(c)=='function'then c=c(a)end;return c end
local function page(id,t,x,opts,d)d=d or{}local o={}for i,op in ipairs(opts)do
local eff,said,extra=op[2],op[3],op[4]if type(said)=='table'and said[1]==nil then extra,said=said,nil end
if type(eff)=='table'and eff[1]~=nil then said,eff=eff,nil end
o[i]={function(a)local s=type(op[1])=='function'and op[1](a)or say(op[1],a)local c=op.shown and costOf(op,a)return c and s..' · '..S.money(c)or s
end,function(a)local h,notes=hero(),{}local c=costOf(op,a)
if c and not spend(c,a.c,op.gov)then return false end
local out
if type(eff)=='function'then
out=eff(h,a,notes)if out==false then return false end
elseif eff and not apply(eff,a,notes)then return false end
if extra then apply(extra,a,notes)end
out=out or said
local s=out and say(out,a)or''
if#notes>0 then s=s..' '..table.concat(notes,' ')end
if not d.quiet and not T(t):find('{',1,true)then S.news({'{1}.','{1}.'},0,t)end
return s
end,can=function(a)local c=costOf(op,a)or type(eff)=='table'and eff.cash and eff.cash<0 and-eff.cash*RATE
return op.can and op.can(a)or c and short(c)or nil
end}end
Scene.def('f_'..id,{t=function(a)return say(t,a)end,x=function(a)return say(x,a)end,o=o,who=d.who})end
local function waits(id,a)for _,e in ipairs(S.st.scenes or{})do if e.id==id and(not a or e.a.k==a.k and e.a.kin==a.kin)then return true end end
end
local function push(id,a)
id='f_'..id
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
p.rel=clamp(p.rel-4,0,100)Hero.fx({mood=-6})S.note(say({'0gb','0gb'},{who=p,f=p.f}))
return
end
p.mate,p.love,p.seen=1,35,st.day
if p.rel<50 then p.rel=50 end
lookOfPerson(p)F().m=true
S.news({'0gc','0gc'},0,P.pairs(p))push('love_first',{p=1,f=p.f})S.save()end
U.personMore[#U.personMore+1]=function(b,p)
if p.mate then b[#b+1]={'b',L(-597),function()U.go('family')end};return end
if not Fam.canCourt(p)then return end
local h=hero()local no=p.town~=h.town and L(-395)or p.last==S.st.day and L(-397)
or spendTime(120)or short(4*RATE)local odds=courtOdds(p)b[#b+1]={'s',odds>=85 and L(-2727)or odds>=65 and L(-2728)
or L(-2729)}b[#b+1]={'b',L(-2730),function()court(p)end,S.span(120)..' · '..S.money(4*RATE),no or nil}
end
local function freeName(fem,from)local f=F()for i=0,11 do
local n,used=(from+i-1)%12+1,false
for _,k in ipairs(f.kids)do used=used or(k.n==n and(k.f and true or false)==(fem and true or false))end
if not used then return n end
end
return(from-1)%12+1
end
local function addKid(fem,years,n,adopted)
local st,f=S.st,F()local k={n=n,f=fem and true or false,b=st.day-years*336,bond=years>0 and 35 or 60,done=years,edu=1,ad=adopted or nil}f.kids[#f.kids+1]=k
f.due,f.want=nil,nil
lookOf(k);fit(k)S.news({'0gh','0gh'},0,kidPair(k))
return k
end
local function cure(a,chance)local p=kin(a.kin)if p then p.sick=S.rnd(100)>chance or nil end
end
local function noMeds()if not Town.has(Hero.town(),'medicine')then return L(-174)end
end
local MATE={who=whoMate}
page('love_first',{'0gi','0gi'},{'0gj','0gj'},{
{{'0gk','0gk'},{love=8,mood=14,stress=-10},{'0gl','0gl'}},{{'0gm','0gm'},{love=12,stress=-6},{'0gn','0gn'}},
{{'0go','0go'},{love=10,mood=16},{'0gp','0gp'}}},MATE)local function wed(feast)return function(h,a,notes)local q=mate()
if not q then return end
q.mate=3
S.news({'0gq','0gq'},0,P.pairs(q))if feast then
for _,c in ipairs(h.pp)do if c.town==h.town and c~=q then c.rel=clamp(c.rel+6,0,100)end end
apply({mood=25,stress=-20,fame=10,love=18},a,notes)else apply({mood=18,stress=-12,love=14},a,notes)end
end
end
page('wedding',{'0gr','0gr'},{'0gs','0gs'},{
{{'0gt','0gt'},wed(true),{'0gu','0gu'},cost=40*RATE},
{{'0gv','0gv'},wed(false),{'0gw','0gw'},cost=5*RATE,gov=true},
{{'0gx','0gx'},{love=-8},{'0gy','0gy'}}},{who=whoMate,quiet=true})page('quarrel_money',{'0gz','0gz'},{'0g+','0g+'},{
{{'0g-','0g-'},{love=7,stress=4,craft={11,1}},{'0h0','0h0'}},{{'0h1','0h1'},{cash=-10,love=10},{'0h2','0h2'}},
{{'0h3','0h3'},{love=-14,stress=-4,mood=-8},{'0h4','0h4'}}},MATE)page('quarrel_time',{'0h5','0h5'},{'0h6','0h6'},{
{{'0h7','0h7'},{love=14,stress=-10,energy=10},{'0h8','0h8'}},{{'0h9','0h9'},{love=2,stress=3},{'0hA','0hA'}},
{{'0hB','0hB'},{love=-12,mood=-5},{'0hC','0hC'}}},MATE)page('partner_ill',{'0hD','0hD'},{'0hE','0hE'},{
{{'0hF','0hF'},{love=12},{'0hG','0hG'},cost=9*RATE,gov=true},{{'0hH','0hH'},{energy=-28,stress=8,love=15,craft={12,1}},{'0hI','0hI'}},
{{'0hJ','0hJ'},{love=-15,mood=-6},{'0hK','0hK'}}},MATE)page('partner_offer',{'0hL','0hL'},{'0hM','0hM'},{
{{'0hN','0hN'},function(h,a,notes)S.pay('world','hero',26*RATE,'family');apply({love=4,stress=8},a,notes)end,{'0hO','0hO'}},
{{'0hP','0hP'},{love=8,mood=6},{'0hQ','0hQ'}},{{'0hR','0hR'},function(h,a,notes)S.pay('world','hero',14*RATE,'family');apply({love=-7},a,notes)end,{'0hS','0hS'}}},MATE)
page('partner_day',{'0hT','0hT'},{'0hU','0hU'},{
{{'0hV','0hV'},{cash=-7,love=14,mood=10},{'0hW','0hW'}},{{'0hX','0hX'},{love=5,mood=4},{'0hY','0hY'}},
{{'0hZ','0hZ'},{love=-6,mood=3},{'0ha','0ha'}}},MATE)page('leaving',{'0hb','0hb'},{'0hc','0hc'},{
{{'0hd','0hd'},function(h,a)local q=mate()if q and S.rnd(100)<=60+Hero.q(5)*8 then q.love=32;q.seen=S.st.day;return{'0he','0he'}end
local s=say({'0hf','0hf'},a)leave({'0hg','0hg'});Hero.fx({mood=-34})
return s
end},{{'0hh','0hh'},function(h,a)leave({'0hi','0hi'});Hero.fx({mood=-15})return{'0hj','0hj'}
end}},{who=whoMate,quiet=true})page('expecting',{'0hk','0hk'},{'0hl','0hl'},{
{{'0hm','0hm'},{love=14,mood=22,stress=-8},{'0hn','0hn'}},{{'0ho','0ho'},{love=10,energy=-12,craft={4,4}},{'0hp','0hp'}},
{{'0hq','0hq'},{love=12,stress=-6},{'0hr','0hr'}}},MATE)local function bornAs(d)return{function(a)tmp.f,tmp.n=a.f,freeName(a.f,a.i+d);return first(tmp)end,function(h,a)
local k=addKid(a.f,0,freeName(a.f,a.i+d))Hero.fx({mood=25})local q=mate()if q then q.love=clamp(q.love+10,0,100)end
return L(-2806)..kidName(k)..L(-2807)
end}end
page('born',{'0hu','0hu'},{'0hv','0hv'},
{bornAs(0),bornAs(3)},{quiet=true})page('adopt',{'0hw','0hw'},{'0hx','0hx'},{
{{'0hy','0hy'},function(h,a)local s=say({'0hz','0hz'},a)
addKid(a.f,a.m,a.nm,true);Hero.fx({mood=18})return s
end,cost=25*RATE,gov=true},{{'0h+','0h+'},{stress=5},{'0h-','0h-'}}},{quiet=true})
local KID={who=whoKid}page('k1',{'0i0','0i0'},{'0i1','0i1'},{{{'0i2','0i2'},{bond=8,mood=12},{'0i3','0i3'}},
{{'0i4','0i4'},{bond=5,mood=12},{'0i5','0i5'}}},KID)page('k3',{'0i6','0i6'},{'0i7','0i7'},{
{{'0i8','0i8'},{bond=8,energy=-14},{'0i9','0i9'},cost=10*RATE,gov=true},{{'0iA','0iA'},{bond=8,stress=6},{'0iB','0iB'},cost=25,shown=true,can=noMeds},
{{'0iC','0iC'},{energy=-30,stress=14,bond=10},{'0iD','0iD'}}},KID)
page('k5',{'0iE','0iE'},{'0iF','0iF'},{
{{'0iG','0iG'},{bond=10,energy=-8,kidedu=1},{'0iH','0iH'}},{{'0iI','0iI'},{bond=9,mood=8},{'0iJ','0iJ'}},
{{'0iK','0iK'},{bond=-5},{'0iL','0iL'}}},KID)page('k7',{'00m','00m'},{'0iM','0iM'},{
{{'0iN','0iN'},{cash=-8,bond=6,kidedu=2},{'0iO','0iO'}},
{{'0iP','0iP'},{energy=-16,bond=12,kidedu=2},{'0iQ','0iQ'}},{{'0iR','0iR'},{bond=-4,cash=4},{'0iS','0iS'}}},KID)
page('k9',{'0iT','0iT'},{'0iU','0iU'},{
{{'0iV','0iV'},{bond=14,mood=10,cash=-3},{'0iW','0iW'}},{{'0iX','0iX'},{bond=2,energy=-5},{'0iY','0iY'}},
{{'0iZ','0iZ'},{bond=-14,stress=3},{'0ia','0ia'}}},KID)page('k11',{'0ib','0ib'},{'0ic','0ic'},{
{{'0id','0id'},{bond=12,energy=-14,fame=1},{'0ie','0ie'}},{{'0if','0if'},{cash=-4,bond=6},{'0ig','0ig'}},
{{'0ih','0ih'},{bond=-10,stress=4},{'0ii','0ii'}}},KID)page('k13',{'0ij','0ij'},{'0ik','0ik'},{
{{'0il','0il'},{bond=10,mood=8},{'0im','0im'}},{{'0in','0in'},{bond=4},{'0io','0io'}},
{{'0ip','0ip'},{bond=-12,craft={4,1}},{'0iq','0iq'}}},KID)page('k15',{'0ir','0ir'},{'0is','0is'},{
{{'0it','0it'},{cash=-45,bond=10,kidedu=3},{'0iu','0iu'}},{{'0iv','0iv'},function(h,a,notes)
local k=kidOf(a)if k then k.lv=max(k.lv or 0,12,h.skill//2)end
apply({bond=12,energy=-8},a,notes)end,{'0iw','0iw'}},{{'0ix','0ix'},{bond=8},{'0iy','0iy'}}},KID)
local function toKid(n,fx)return function(h,a,notes)local k=kidOf(a)S.pay('hero','world',n,'family')if k then k.cash=(k.cash or 0)+n end
apply(fx,a,notes)end
end
page('k18',{'0iz','0iz'},{'0i+','0i+'},{
{{'0i-','0i-'},toKid(30*RATE,{bond=14,away=1,mood=-4}),{'0j0','0j0'},can=function()return short(30*RATE)end},
{{'0j1','0j1'},{bond=8,away=1,mood=-6},{'0j2','0j2'}},{{'0j3','0j3'},{bond=-2,mood=4},{'0j4','0j4'}}},KID)
page('k_letter',{'0j5','0j5'},{'0j6','0j6'},{
{{'0j7','0j7'},{bond=8,stress=-8},{'0j8','0j8'}},{{'0j9','0j9'},toKid(10*RATE,{bond=7}),{'0jA','0jA'},can=function()return short(10*RATE)end},
{{'0jB','0jB'},{bond=10,mood=14,energy=-5},{'0jC','0jC'}}},KID)local function fromKid(n)return function(h,a,notes)
local k=kidOf(a)local own=k and min(k.cash or 0,n)or 0
if own>0 then k.cash=k.cash-own end
S.pay('world','hero',n,'family')end
end
page('k_help',{'0jD','0jD'},{'0jE','0jE'},{
{{'0jF','0jF'},fromKid(24*RATE),{'0jG','0jG'},{bond=4,mood=8}},{{'0jH','0jH'},fromKid(4*RATE),{'0jI','0jI'},{bond=9,mood=10}}},KID)
local KIN={who=whoKin}page('kin_ill',{'0jJ','0jJ'},{'0jK','0jK'},{
{{'0jL','0jL'},function(h,a)cure(a,92);Hero.fx({mood=4})end,{'0jM','0jM'},cost=20*RATE,gov=true},
{{'0jN','0jN'},function(h,a)cure(a,80)end,{'0jO','0jO'},cost=25,shown=true,can=noMeds},{{'0jP','0jP'},function(h,a)cure(a,55);Hero.fx({mood=-5})end,{'0jQ','0jQ'}}},KIN)
page('kin_parcel',{'0jR','0jR'},{'0jS','0jS'},{
{{'0jT','0jT'},{rations=2,mood=14,stress=-8},{'0jU','0jU'}},{{'0jV','0jV'},{rations=2,cash=-8,mood=16,stress=-10},{'0jW','0jW'}}},KIN)
page('kin_help',{'0jX','0jX'},{'0jY','0jY'},{
{{'0jZ','0jZ'},{cash=-12,mood=10},{'0ja','0ja'}},{{'0jb','0jb'},{energy=-5,stress=3},{'0jc','0jc'}}},KIN)
page('kin_dead',{'0jd','0jd'},{'0je','0je'},{
{{'0jf','0jf'},{cash=-10,stress=6,mood=-14,energy=-10},{'0jg','0jg'}},
{{'0jh','0jh'},{mood=-16,stress=4},{'0ji','0ji'}}},{quiet=true})page('kin_house',{'0jj','0jj'},{'0jk','0jk'},{
{{'0jl','0jl'},{},{'0jm','0jm'}},{{'0jn','0jn'},function(h,a)local home=h.home
if not(home and home.own and home.town==a.c)then return L(-2930)end
local s=A.by.sell_home.run(h,S.st.towns[home.town])Hero.fx({mood=-8})return s..' '..L(-2931)
end}},{quiet=true})local PRICE={priv=14*RATE,board=24*RATE,tut=8*RATE}local function price(a)return a.v end
page('kn_snob',{'0jq','0jq'},{'0jr','0jr'},{
{{'0js','0js'},function(h,a)if try(5,30)then near(a,10);lift(kidOf(a),2);return{'0jt','0jt'}end
near(a,-8);return{'0ju','0ju'}end},{{'0jv','0jv'},function(h,a)near(a,3);lift(kidOf(a),5);return{'0jw','0jw'}end,cost=price},
{{'0jx','0jx'},function(h,a)near(a,-6);return{'0jy','0jy'}end,{mood=-6}}},KID)
page('kn_night',{'0jz','0jz'},{'0j+','0j+'},{
{{'0j-','0j-'},function(h,a)local k=kidOf(a);k.sch=nil;near(a,18);return{'0k0','0k0'}end,{mood=12}},
{{'0k1','0k1'},function(h,a)near(a,-5);lift(kidOf(a),2);return{'0k2','0k2'}end,{stress=6}}},KID)
page('kn_gift',{'0k3','0k3'},{'0k4','0k4'},{
{{'0k5','0k5'},function(h,a)local k=fit(kidOf(a));local j=1
for i=2,6 do if k.st[i]>k.st[j]then j=i end end
lift(k,j);lift(k,j)return{'0k6','0k6'}
end,cost=price},{{'0k7','0k7'},function(h,a)local k=fit(kidOf(a));local j=1
for i=2,6 do if k.st[i]>k.st[j]then j=i end end
lift(k,j);near(a,6)return{'0k8','0k8'}
end,{energy=-16}},{{'0k9','0k9'},function(h,a)near(a,3);return{'0kA','0kA'}end}},KID)page('kn_fight',{'0kB','0kB'},{'0kC','0kC'},{
{{'0kD','0kD'},function(h,a)near(a,12);lift(kidOf(a),1);return{'0kE','0kE'}end,{mood=10}},
{{'0kF','0kF'},function(h,a)near(a,-6);lift(kidOf(a),5);return{'0kG','0kG'}end,{fame=3}}},KID)
page('kn_talk',{'0kH','0kH'},{'0kI','0kI'},{
{{'0kJ','0kJ'},function(h,a)lift(kidOf(a),4);near(a,4);return{'0kK','0kK'}end},
{{'0kL','0kL'},function(h,a)near(a,8);return{'0kM','0kM'}end,{mood=8}}},KID)page('kn_widow',{'0kN','0kN'},{'0kO','0kO'},{
{{'0kP','0kP'},{'0kQ','0kQ'},{stress=-10,energy=10}},{{'0kR','0kR'},{'0kS','0kS'},{mood=6}}},{quiet=true})
page('kn_far',{'0kT','0kT'},{'0kU','0kU'},{
{{'0kV','0kV'},{'0kW','0kW'},{mood=14}},{{'0kX','0kX'},{'0kY','0kY'},{mood=6}}},{quiet=true})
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
local t=S.st.towns[q.town]if Town.isOpen(t,q.work)then pay=Town.wage(t,K.tier[tonumber(Town.at(t,q.work).tiers:sub(1,1))].pay)//4 end
end
return units,cents,pay
end
Fam.costs=costs
local function household(h,f,q)
local units,cents,pay=costs(h,f,q)if pay>0 then
local t=S.st.towns[q.town]local acc=Town.at(t,q.work).pub and'gov'or'biz'if t[acc]>=pay then S.pay({t.id,acc},'hero',pay,'family')end
end
if units==0 and cents==0 then f.bad=nil;return end
local eat=min(units,max(0,h.stock-2))
h.stock=h.stock-eat
local need=cents+(units-eat)*10
local paid=min(need,max(0,h.cash))S.pay('hero',{h.town,'biz'},paid,'family')if paid>=need then f.bad=nil;return end
local kids=false
for _,k in ipairs(f.kids)do if not k.away then k.bond=max(0,k.bond-3);kids=true end end
if q then q.love=max(0,q.love-3)end
Hero.fx({mood=-6})f.bad=(f.bad or 0)+1
if kids then S.news({'0kZ','0kZ'},0)end
if f.bad>=3 then
local any=false
for _,k in ipairs(f.kids)do if k.sch or k.tut then k.sch,k.tut,any=nil,nil,true end end
if any then S.news({'0ka','0ka'},0)end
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
local e=can[S.rnd(#can)]if e[1]~=f.last and push(e[1],e[2])then f.last,f.gap=e[1],st.day+26+S.rnd(24)end
end
end
S.on('week',week)
S.on('year',function()local f=S.st.fam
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
local years=0
if k then fit(k);years=max(0,16-kidAge(k));st.day=st.day+years*336 end
local who=k or far or q
local age=k and kidAge(k)or who.age
local fem=who.f and true or false
local home=old.home
if home and not Town.isOpen(st.towns[home.town],home.plot)then home=nil end
if home and home.kin then home={town=home.town,plot=home.plot,rent=true,owe=0}end
local town=home and home.town or old.town
local h={town=town,age0=age,day0=st.day,cash=old.cash,bank=old.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=old.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=old.seen or{},shifts=0,hurt={},sex=fem and 2 or 1,n=who.n,s=old.s or old.fam or 1,fam=old.fam,traits={},home=home,born=town,things=old.things,fame=old.fame}
h.seen[town]=true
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
local p={f=o.f,n=o.n,s=h.s,age=kidAge(o),town=town,rel=clamp(40+o.bond//3,40,80),met=st.day,lent=0,home=home and home.plot or 0,work=0,look=lookOf(o)}
h.pp[#h.pp+1]=p
if p.age>=16 then sibs[#sibs+1]=p end
end
end
elseif far then
h.look,h.stats=S.Face.random(h.sex,far.n*131+far.age),far.st
h.skill=10+(age-18)*2
else
h.look,h.stats,h.s=lookOfPerson(q),mateStats(q),q.s or h.s
h.name=nil
h.skill=clamp(10+(age-18),10,50)
for _,p in ipairs(old.pp)do if p~=q and not p.kin then p.rel=max(10,p.rel*8//10);h.pp[#h.pp+1]=p end end
end
st.hero=h
if h.health>Hero.top()then h.health=Hero.top()end
local duty=k and 20 or far and 50 or 10
S.pay('hero',{town,'gov'},h.cash//100*duty,'estate')S.pay('bank',{town,'gov'},h.bank//100*duty,'estate')
if k and(k.cash or 0)>0 then S.pay('world','hero',k.cash,'estate')end
st.fam={kids=i=='sp'and f.kids or{},gap=st.day+30,gen=f.gen+(i=='sp'and 0 or 1)}st.scenes={}S.news({'0kb','0kb'},0,age)
if years>0 then S.news({'0kc','0kc'},0,years)end
if S.Story then S.Story.start('legacy',town)end
if i=='sp'then push('kn_widow',{})elseif far then push('kn_far',{})end
if S.Map then S.Map.center,S.Map.sel,S.Map.trace,S.Map.pin=nil,nil,nil,nil end
S.fire('begin')S.save()U.home('hero')return true
end
local ST={{'0kd','0kd'},{'0ke','0ke'},{'0kf','0kf'}}local EDU={{'0kg','0kg'},{'0kh','0kh'},{'015','015'},{'016','016'}}
local GROWN={{'0ki','0ki'},{'014','014'},{'015','015'},{'016','016'}}local function learning(k)if k.sch and kidAge(k)<=17 and not k.away then return k.sch==2 and L(-2989)or L(-2990)end
return T((k.away or kidAge(k)>=18)and GROWN[k.edu or 1]or EDU[k.edu or 1])end
local function bar(g,x,y,w,v)g:rect(x,y,w,12)v=(w-4)*clamp(v,0,100)//100
if v>0 then U.fill(x+2,y+2,v,8)end
end
local function years(n)return S.F(L(-2991),n)end
local function wkly(c)return S.money(c)..L(-472)end
local function mateButtons(b,h,f,q)local st=S.st
local here=q.town==h.town
local far=not here and P.name(q)..L(-2992)..Town.name(st.towns[q.town])..'.'b[#b+1]={'b',L(-2993),function()S.pay('hero',{h.town,'biz'},3*RATE,'family')
st.min=st.min+120
q.eve,q.seen,q.last=st.day,st.day,st.day
q.love=clamp(q.love+5,0,100)Hero.fx({mood=13})S.note(L(-2994))end,S.span(120)..' · '..S.money(3*RATE),far or q.eve==st.day and L(-2995)or spendTime(120)or short(3*RATE)or nil}
local t=Hero.town()b[#b+1]={'b',here and L(-2996)or L(-2997),function()S.pay('hero',{h.town,'biz'},8*RATE,'family')q.gift,q.seen=st.day,st.day
q.love=clamp(q.love+8,0,100)S.note(L(-2998))
end,S.money(8*RATE),(q.gift or-9)>st.day-7 and L(-2999)or not(Town.has(t,'goods')or Town.has(t,'food'))and L(-174)or short(8*RATE)or nil}
if q.mate==1 then
b[#b+1]={'b',L(-3000),function()q.mate,q.love,q.home=2,clamp(q.love+6,0,100),h.home.plot
S.news({'0kv','0kv'},0,P.pairs(q))end,nil,not(here and homeHere())and L(-3002)or q.love<60 and L(-3003)or nil}
else
if not here and homeHere()then
b[#b+1]={'b',L(-3004),function()S.pay('hero',{h.town,'biz'},15*RATE,'family')q.town,q.home,q.work=h.town,h.home.plot,workPlot(t,q.n+st.day)q.love,q.seen=q.love-5,st.day
S.news({'0kz','0kz'},0,Town.pair(t))
end,S.money(15*RATE),q.love<50 and L(-3006)or short(15*RATE)or nil}end
if q.f~=(h.sex==2)then
b[#b+1]={'b',f.due and L(-3007)or f.want and L(-3008)or L(-3009),function()
if f.due then S.note(L(-3010)..max(1,(f.due-st.day)//7))else f.want=not f.want or nil end
end}end
end
b[#b+1]={'b',L(-3011),function()U.go('famsure')end}end
scr.family=function()local st,h,f=S.st,hero(),F()local q=mate()
local b={{'h',L(-597)..(f.gen>1 and' · '..L(-3012)..f.gen or'')}}if q then
b[#b+1]={'img',100,function(g,x,y)U.round(x,y,88,94)S.Face.who(g,x+3,y+5,0.8,q,q.love>=70 and 1 or q.love<30 and 2 or nil)U.bold(x+100,y+4,P.name(q)..', '..q.age,22)
U.text(x+100,y+34,T(ST[q.mate]),17)U.text(x+100,y+60,L(-2724)..q.love,17)bar(g,x+236,y+64,212,q.love)end}mateButtons(b,h,f,q)else
b[#b+1]={'t',L(-3013)}
b[#b+1]={'b',L(-492),function()U.go('people')end}end
b[#b+1]={'img',10,function(g,x,y)g:line(x,y+4,x+448,y+4)end}for i,k in ipairs(f.kids)do
b[#b+1]={'img',56,function(g,x,y)local a=kidAge(k)U.round(x,y,448,50)U.hit(x,y,448,50,function()U.go('kid',i)end)
S.Face.draw(g,x+4,y+2,0.41,lookOf(k),a)U.bold(x+54,y+13,kidName(k)..', '..a,20)U.text(x+200,y+15,k.away and L(-3014)or k.sch==3 and L(-2990)or L(-3015),16)bar(g,x+326,y+19,90,k.bond)U.chevron(x+434,y+25)
end}end
local par={}for n=1,2 do par[#par+1]=kin(n)end
if#par>0 and#f.kids<=3 then
b[#b+1]={'img',56,function(g,x,y)for n,p in ipairs(par)do
local px=x+(n-1)*228
U.round(px,y,220,50)U.hit(px,y,220,50,function()U.go('person',p)end)S.Face.who(g,px+4,y+2,0.41,p)
U.bold(px+54,y+5,P.name(p),17)U.text(px+54,y+27,(p.kin==1 and L(-3016)or L(-3017))..', '..p.age,16)end
end}elseif#par>0 then
local names={}for _,p in ipairs(par)do names[#names+1]=P.name(p)..' ('..p.age..')'end
b[#b+1]={'t',L(-3018)..table.concat(names,', ')..'.'}
elseif#f.kids==0 then b[#b+1]={'s',L(-3019)}end
local units,cents,pay=costs(h,f,q)if units+cents+pay>0 then
b[#b+1]={'s',S.F(L(-3020),S.money(cents),(units+1)//2)
..(pay>0 and' '..S.F(L(-3021),first(q),S.money(pay))or'')}end
local t=Hero.town()if Town.has(t,'heal2')and#f.kids<5 and homeHere()and(h.home.own or q and q.mate>=2)then
b[#b+1]={'b',L(-3022),function()
f.adopt=st.day
local fem=S.rnd(2)==1
push('adopt',{nm=freeName(fem,S.rnd(12)),f=fem,m=3+S.rnd(6)})end,S.money(25*RATE),f.adopt and st.day-f.adopt<30 and L(-3023)or nil}end
b[#b+1]={'b',L(-3024),function()U.go('tree')end}
return b
end
U.dealsMore[#U.dealsMore+1]={{'09L','09L'},'family'}scr.famsure=function()return{{'h',L(-3025)},{'t',L(-3026)},{'b',L(-3011),function()leave({'0lJ','0lJ'});S.save();U.back()end},
{'b',L(-479),function()U.back()end}}end
scr.kid=function(i)local st,h,f=S.st,hero(),F()local k=f.kids[i]if not k then return{{'h',L(-597)}}end
fit(k)local a=kidAge(k)local b={{'h',kidName(k)..', '..a},{'s',(k.f and L(-3028)or L(-3029))..string.format('%02d.%02d.%d',k.b%28+1,k.b%336//28+1,st.y0+k.b//336)},
{'img',134,function(g,x,y)U.round(x,y,116,128)S.Face.draw(g,x+4,y+6,1.08,lookOf(k),a,k.bond>=60 and 1 or k.bond<25 and 2 or nil)U.text(x+128,y+4,L(-2724)..k.bond..'/100',18)bar(g,x+128,y+28,320,k.bond)local s=a<7 and L(-3030)or L(-3031)..learning(k)..'.'
if k.lv then s=s..' '..L(-3032)..k.lv..'/100.'end
local lines=U.wrap(s,17,318)for n=1,min(#lines,4)do U.text(x+128,y+48+(n-1)*21,lines[n],17)end
end},{'s',L(-3033)..T(CHS[k.ch])},{'img',84,function(g,x,y)
for j=1,6 do
local sx,sy=x+(j-1)%2*232,y+(j-1)//2*26
U.text(sx,sy,T(Hero.STATS[j][1]),16)g:rect(sx+138,sy+5,62,10)U.fill(sx+140,sy+7,58*k.st[j]//7,6)U.bold(sx+206,sy,tostring(k.st[j]),16)end
end}}if k.away then
b[#b+1]={'b',L(-248),function()
S.pay('hero',{h.town,'gov'},3,'family')st.min=st.min+30
k.mail,k.bond=st.day,clamp(k.bond+4,0,100)S.note(L(-3034))end,S.span(30)..' · '..S.money(3),(k.mail or-9)>st.day-7 and L(-3035)
or not Town.has(Hero.town(),'mail')and L(-174)or spendTime(30)or short(3)or nil}if a>=18 then
local sum=clamp(h.cash//10,10*RATE,50000*RATE)b[#b+1]={'b',L(-3036),function()
S.pay('hero','world',sum,'family')k.cash,k.sent,k.bond=(k.cash or 0)+sum,st.day,min(100,k.bond+7)S.note(kidName(k)..': '..L(-3037)..S.money(sum)..L(-3038))
end,S.money(sum),(k.sent or-99)>st.day-60 and kidName(k)..': '..L(-3039)or short(sum)or nil}b[#b+1]={'r',L(-3040),S.money(k.cash or 0)}end
elseif k.sch~=3 then
local function with(mins,en,fn)return function()st.min=st.min+mins;k.day=st.day;Hero.fx({energy=-en});fn()end,not(homeHere()or not h.home)and L(-3041)or k.day==st.day and L(-3042)
or h.energy<en+5 and L(-1002)or spendTime(mins)or nil
end
local fn,no=with(60,4,function()k.bond=clamp(k.bond+4,0,100)Hero.fx({mood=10})local j=S.rnd(6)local up=S.rnd(14)==1 and lift(k,j)S.note(L(-3034)..(up and' '..T(Hero.STATS[j][1])..' +1.'or''))
end)b[#b+1]={'b',a<10 and L(-3043)or L(-3044),fn,S.span(60),no}if a>=8 then
fn,no=with(120,10,function()k.lv=min(max(5,h.skill*7//10),(k.lv or 0)+1)k.bond=clamp(k.bond+2,0,100)S.note(L(-467)..': '..k.lv..'/100')
end)b[#b+1]={'b',L(-3045),fn,S.span(120),no}end
end
if not k.away then b[#b+1]={'b',L(-3046),function()U.go('upbring',i)end}end
b[#b+1]={'s',L(-3047)}
return b
end
scr.upbring=function(i)local h,f=hero(),F()local k=f.kids[i]if not k then return{{'h',L(-597)}}end
local a=kidAge(k)local _,cents=costs(h,f,mate())local name=kidName(k)local function school(s)return function()local t=h.home and S.st.towns[h.home.town]or Hero.town()
local cost=s==2 and PRICE.priv or s==3 and PRICE.board or 0
local no=(a<7 and L(-3048))or(a>17 and L(-3049))or(s<3 and not Town.has(t,'study1')and L(-3050))
if no then S.note(name..': '..no);return end
if cost>0 and h.cash<cost*4 then S.note(short(cost*4));return end
k.sch,k.edu=s>1 and s or nil,max(k.edu or 1,2)S.note(name..': '..(s==3 and L(-3051)
or s==2 and L(-3052)or L(-3053)))end
end
local b={{'h',L(-3054)..name},{'s',L(-3055)..wkly(cents)},
{'gap',6},{'t',L(-3056)},{'b',L(-3057),school(1),L(-3058)},{'b',L(-3059),school(2),wkly(PRICE.priv)},{'b',L(-3060),school(3),wkly(PRICE.board)},{'s',S.F(L(-3061),a<7 and L(-3062)or learning(k))..' '..L(-3063)},
{'gap',6},{'t',L(-3064)},{'b',k.tut and L(-3065)or L(-3066),function()if not k.tut and(a<6 or a>18)then S.note(name..': '..L(-3067));return end
if not k.tut and h.cash<PRICE.tut*2 then S.note(short(PRICE.tut*2));return end
k.tut=not k.tut or nil
S.note(name..': '..(k.tut and L(-3068)or L(-3069)))
end,wkly(PRICE.tut)}}return b
end
local function cell(g,x,y,w,h,a,b,fn)if fn then U.round(x,y,w,h);U.hit(x,y,w,h,fn)else g:rect(x,y,w,h)end
U.bold(x+5,y+3,a,17)if b then U.text(x+5,y+24,b,15)end
end
scr.tree=function()local h,f=hero(),F()local q=mate()local up={}
for n=1,2 do up[#up+1]=kin(n)end
local kids=f.kids
local n=min(5,#kids)local b={{'h',L(-3024)..(f.gen>1 and' · '..L(-3012)..f.gen or'')},{'img',(up[1]and 80 or 0)+56+(n>0 and 100 or 0),function(g,_,y)local mid=118
if up[1]then
local w=464//#up
U.text(14,y,L(-3070),16);y=y+22
for i,p in ipairs(up)do
local x=8+(i-1)*w
cell(g,x,y,w-18,46,P.name(p),years(p.age))if i<#up then g:line(x+w-18,y+23,x+w,y+23)end
end
mid=8+(#up-1)*w+(w-18)//2
g:line(mid,y+46,mid,y+58);y=y+58
end
g:line(mid,y,118,y);g:line(118,y,118,y+4);y=y+4
cell(g,8,y,220,48,Hero.name(h),years(Hero.age())..L(-3071),function()U.back()end)if q then
cell(g,252,y,220,48,P.name(q),years(q.age)..' · '..(q.mate<3 and T(ST[q.mate])or q.f and L(-3072)or L(-3073)),function()U.back()end)
g:line(228,y+21,252,y+21);g:line(228,y+27,252,y+27)else U.text(256,y+14,L(-3074),17)end
y=y+48
if n==0 then return end
local w=464//n
local from=q and 240 or 118
g:line(from,y,from,y+12);g:line(8+w//2-4,y+12,8+(n-1)*w+w//2-4,y+12)y=y+12
for i=1,n do
local k,x=kids[i],8+(i-1)*w
local cx=x+w//2-4
g:line(cx,y,cx,y+8)cell(g,x,y+8,w-8,n<=3 and 66 or 48,kidName(k),years(kidAge(k)),function()U.go('kid',i)end)if n<=3 then U.text(x+5,y+52,kidAge(k)<7 and L(-3015)or learning(k),14)end
end
end}}if#kids>5 then b[#b+1]={'s',L(-3075)..(#kids-5)..L(-3076)}end
if n==0 then
b[#b+1]={'t',q and L(-3077)or L(-3078)}
end
return b
end
U.bare.heir=true
scr.heir=function()local st,h,f=S.st,hero(),F()local b={{'h',L(-3079)},{'t',L(-3080)},{'gap',6}}if not h.dead then return b end
local q=mate()for _,i in ipairs(Fam.heirs())do
local k=type(i)=='number'and f.kids[i]or nil
local far=i=='far'and distant()or nil
local stt=k and fit(k).st or far and far.st or mateStats(q)local age=k and kidAge(k)or far and far.age or q.age
local name
if k then name=kidName(k)elseif far then tmp.f,tmp.n=far.f,far.n;name=first(tmp)else name=P.name(q)end
local o={1,2,3,4,5,6}
table.sort(o,function(x,z)if stt[x]==stt[z]then return x<z end return stt[x]>stt[z]end)local function sn(j)return T(Hero.STATS[j][1])end
b[#b+1]={'img',116,function(g,x,y)U.round(x,y,448,108)U.hit(x,y,448,108,function()Fam.continueAs(i)end)U.bold(x+12,y+7,name..', '..age,21)
U.text(x+290,y+10,k and(k.f and L(-3081)or L(-3082))or far and L(-3083)or q.f and L(-3072)or L(-3073),17)U.text(x+12,y+35,k and(age<7 and L(-3015)or learning(k))or far and L(-3084)or L(-3085),17)
U.text(x+12,y+58,sn(o[1])..' '..stt[o[1]]..' · '..sn(o[2])..' '..stt[o[2]]..' · '..L(-3086)..S.lower(sn(o[6]))..' '..stt[o[6]],16)U.text(x+12,y+81,k and T(CHS[k.ch])..((k.cash or 0)>0 and L(-3087)..S.money(k.cash)or'')or far and L(-3088)or L(-3089),16)
U.chevron(x+432,y+46)end}end
return b
end
local dead0=scr.dead
scr.dead=function()local b=dead0()if S.st and S.st.hero and S.st.hero.dead then
table.insert(b,#b,{'b',L(-3079),function()U.go('heir')end})end
return b
end
end
do
local S=Sim
local function put(v,out)
local tv=type(v)if tv=='number'then out[#out+1]=string.format('%d',v)elseif tv=='boolean'then out[#out+1]=v and'T'or'F'elseif tv=='string'then out[#out+1]='"'..v:gsub('[\\"\n]',{['\\']='\\\\',['"']='\\"',['\n']='\\n'})..'"'elseif tv=='table'then
out[#out+1]='{'
local n=0
while v[n+1]~=nil do n=n+1 end
for i=1,n do put(v[i],out);out[#out+1]=','end
local keys={}for k in pairs(v)do if not(math.type(k)=='integer'and k>=1 and k<=n)then keys[#keys+1]=k end end
table.sort(keys,function(a,b)return tostring(a)<tostring(b)end)for _,k in ipairs(keys)do
out[#out+1]=type(k)=='number'and'['..k..']='or k..'='put(v[k],out);out[#out+1]=','end
out[#out+1]='}'else error('cannot be saved: '..tv)end
end
function S.dump(v)local out={};put(v,out);return table.concat(out)end
local function get(s,i)local c=s:sub(i,i)
if c=='{'then
local t,n={},0
i=i+1
while true do
c=s:sub(i,i)if c=='}'then return t,i+1 end
local key
if c=='['then
local j=s:find(']',i,true)key=tonumber(s:sub(i+1,j-1));i=j+2
else
local a,b=s:find('^[%a_][%w_]*=',i)if a then key=s:sub(a,b-1);i=b+1 end
end
local v
v,i=get(s,i)
if key then t[key]=v else n=n+1;t[n]=v end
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
local a,b=s:find('^-?%d+',i)return math.tointeger(tonumber(s:sub(a,b))),b+1
end
end
function S.parse(s)return(get(s,1))end
local FILE='sim.txt'function S.save()
if not(S.st and S.st.hero)or not(ctx and ctx.storage)then return end
S.st.build=S.ver
local ok=pcall(function()ctx.storage:write(FILE,'S1'..S.dump(S.st))end)return ok
end
function S.saved()if not(ctx and ctx.storage)then return end
local ok,s=pcall(function()return ctx.storage:read(FILE)end)
return ok and type(s)=='string'and s:sub(1,3)=='S1{'and s or nil
end
function S.load()local s=S.saved()if not s then return false end
local ok,st=pcall(S.parse,s:sub(3))if not ok or type(st)~='table'or not st.towns or not st.hero or st.v~=3 then return false end
if st.build~=S.ver then st.news={}end
S.st,S.W.own,S.W.graph,S.Town.cache=st,nil,nil,{}S.W.riv,S.W.nets=nil,nil
if S.Map then S.Map.forget();S.Map.center,S.Map.sel,S.Map.trace,S.Map.pin=nil,nil,nil,nil end
if S.TownArt then S.TownArt.forget()end
S.W.reach(-1)return true
end
function S.forget()if ctx and ctx.storage then pcall(function()ctx.storage:remove(FILE)end)end end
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
local function go()alive(30000)if not U.busy then return end
local ok,err=pcall(work)U.busy,U.busyGo=nil,nil
if not ok then S.err=err;S.note(tostring(err))end
U.redraw()end
U.busy,U.busyGo=word,go
if not later(go)then go()end
end
function S.begin(year,place,who,origin,code,nations)local seed=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+year
if code and code~=''then seed=tonumber(code)+year*1000000 end
local step=W.make(seed,year,nations)
U.home('gen',20)local function finish()local st=S.st
local order={}for id,t in ipairs(st.towns)do order[#order+1]={id,Town.pop(t)}end
table.sort(order,function(a,b)return a[2]<b[2]end)local id=place==3 and 1 or place==2 and order[#order*3//4][1]or order[#order//4][1]
if origin and S.Story then S.Story.begin(origin,who);S.Create.p=nil
else
Hero.new(id,who)S.news({'0mI','0mI'},id,Town.pair(st.towns[id]))end
S.save()S.TownArt.forget();S.Map.forget();S.Map.center,S.Map.sel,S.Map.trace,S.Map.pin=nil,nil,nil,nil
S.fire('begin')U.home('hero')if S.Story then S.Story.tick()end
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
U.home('start')end
function on_draw(a,b)local g=b or a
alive()if not U.busy then pcall(U.prepare)end
local ok,err=pcall(U.draw,g)if not ok then g:clear(0);pcall(function()g:text(8,8,'ERR',{font=U.font(20)});g:text_box(8,40,464,700,tostring(err),{font=U.font(16)})end);S.err=err end
end
local downX,downY
function on_input(c,e)if not e then e=c else ctx=c or ctx end
alive()local done=true
local ok,err=pcall(function()if e.type=='key'then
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
function on_leave()pcall(S.save)end
end