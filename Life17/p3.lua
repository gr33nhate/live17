return{[1]=function(c,bi,aR,s,bA)
return function(ar,aR,bs)
local G,k,bP,F,aq=c.screen,c.center,c.sel,c.hero,c.hitCount
local S=ar[aR]c.screen,c.center,c.sel,c.hero='map',S,S,S
c.follow={path=bs and{}or ar,at=aR,key=(bs and'p'or'r')..aR..'.'..ar[#ar]}local T,L=pcall(function()bi.prepare();if not c.dry then bi.showmap(false)end end)
c.screen,c.center,c.sel,c.hero,c.follow,c.hitCount=G,k,bP,F,nil,aq
if not T then error(L,0)end
if c.dry then error('ready',0)end
local bI,N=bA(S)local bX=s(bI*80+N%2*40,200,c.cols*80-240)N=s(N,3,c.rows-4)return function(p)local l,E=bA(p);return 240+l*80+E%2*40-bX,319+(E-N)*69 end
end
end,
[2]=function(aG,ak,P,bN,ao,r,aa,b7)
return function(t,v,i,j,O,ah,H)H=H or{}local bS,bT=aG(t,j,O);local a8,a9=aG(i,j,O);local bu,bv=aG(i,v,O)local F=ah-O
local al=H.fl or 1
local a4=F/al
local b6=r(2,aa(H.wh or 5,P(a4*0.5)))if(H.nl or 0)>0 then for p=0,al-1 do b7(bS,bT,a8,a9,p*a4+a4*0.32,b6,H.nl,H.w or 2)end end
if(H.dark or 3)>0 then bN(a8,a9,bu,bv,bu,bv-F,a8,a9-F,H.dark or 3)end
ao({t,j,O,i,j,O,i,v,O,i,v,ah,i,j,ah,i,j,O,i,j,ah,t,j,ah,t,j,O})
ak({t,j,O,i,j,O,i,v,O,i,v,ah,i,j,ah,t,j,ah})end
end,
[3]=function(ak,ao,r,ae)
return function(t,v,i,j,g,n,bD,V)local L=0.035
t,v,i,j=t-L,v-L,i+L,j+L
V=V or 3
if bD=='v'then
local A=(t+i)/2
ae({i,j,g},{i,v,g},{A,v,g+n},{A,j,g+n},r(2,V-1))
ao({t,j,g,i,j,g,A,j,g+n,t,j,g,A,j,g+n,A,v,g+n,i,v,g,i,j,g})ak({t,j,g,i,j,g,i,v,g,A,v,g+n,A,j,g+n})else
local A=(v+j)/2
ae({t,j,g},{i,j,g},{i,A,g+n},{t,A,g+n},V+2)ae({i,j,g},{i,v,g},{i,A,g+n},{i,A,g+n},2)
ao({i,v,g,i,j,g,i,A,g+n,i,v,g,i,j,g,t,j,g,t,A,g+n,i,A,g+n})ak({t,j,g,i,j,g,i,v,g,i,A,g+n,t,A,g+n})end
end
end,
[4]=function(ak,ao,ae)
return function(t,v,i,j,g,n,V)local L=0.035
t,v,i,j=t-L,v-L,i+L,j+L
local aw,ax=i-t,j-v
local l,E,k,d
if aw>=ax then l,E,k,d=t+ax/2,v+ax/2,i-ax/2,v+ax/2 else l,E,k,d=t+aw/2,j-aw/2,t+aw/2,v+aw/2 end
V=V or 3
local aA,aB={l,E,g+n},{k,d,g+n}if aw>=ax then
ae({t,j,g},{i,j,g},aB,aA,V+2);ae({i,j,g},{i,v,g},aB,aB,2)ao({t,j,g,i,j,g,i,v,g,k,d,g+n,i,j,g,k,d,g+n,l,E,g+n,t,j,g})
ak({t,j,g,i,j,g,i,v,g,k,d,g+n,l,E,g+n})else
ae({t,j,g},{i,j,g},aA,aA,V+2);ae({i,j,g},{i,v,g},aB,aA,2)ao({t,j,g,i,j,g,i,v,g,k,d,g+n,l,E,g+n,i,j,g,l,E,g+n,t,j,g})ak({t,j,g,i,j,g,i,v,g,k,d,g+n,l,E,g+n})
end
end
end,
[5]=function(bC,aG,P,a7,r,ar)
return function(b5,at,G,bM)local x,h=aG(b5,at,0)if bM then
local b,bg={},G*0.36
for M=0,3 do
local I=h-G+G*0.27*M
local l=bg*(0.25+M*0.25)b[#b+1]=x+l*0.45;b[#b+1]=I;b[#b+1]=x-l;b[#b+1]=I+G*0.2;b[#b+1]=x+l;b[#b+1]=I+G*0.2
b[#b+1]=x+1;b[#b+1]=I+G*0.05;b[#b+1]=x+l*0.8;b[#b+1]=I+G*0.13
end
b[#b+1]=x;b[#b+1]=h-2;b[#b+1]=x;b[#b+1]=h
ar(b);a7({x,h-G,x-bg,h-2,x+bg,h-2})
else
local n=G*0.36
local N=h-G*0.62
local b,A={x,h,x,N+n},{}for M=0,9 do
local l=math.pi/2+M*math.pi*2/9
local aJ=n*(0.92+(M*7+P(x))%3*0.1)b[#b+1]=x+aJ*math.cos(l);b[#b+1]=N+aJ*math.sin(l);A[#A+1]=b[#b-1];A[#A+1]=b[#b]end
local M=1
while M<n*1.5 do
local I=N+n*0.75-M
local bn=r(0,n*n-(I-N)*(I-N))^0.5
local l,E=x+bn*0.1,x+bn*0.9
if P(M/2)%2==1 then l,E=E,l end
b[#b+1]=l;b[#b+1]=I;b[#b+1]=E;b[#b+1]=I
M=M+2+bC.lod
end
ar(b);a7(A);a7({x-1,h,x+1,h,x+1,N,x-1,N})end
end
end,
[6]=function(ai,a,c,D)
return function(f,p)local bh=D.Countries()if p==15 then
if(f.startFall or c.year+1)-1<1885 then return a(-26)end
if ai.nuclear(f)then return a(-27)end
for aQ,S in ipairs(f.cells)do
for d=1,6 do local aJ=D.near(S,d);if aJ and D.stream(S,aJ)then return a(-28)end end
end
return(c.year<1950 or bh[f.country].fuel)and a(-29)or a(-30)end
if p==16 then return a(-31)end
if p==17 then return a(-32)end
if p==18 then return(c.year>=1900 and bh[f.country].high>135 and f.class>2)and a(-33)or a(-34)end
return ai.placeName(p)end
end,
[7]=function(a,B)
return function(f)if not f then return{}end
if f.ghost then
local ap=a(-86)return{{a(-87),ap},{a(-88),a(-89)},
{a(-90),a(-91)},{a(-92),a(-93)},}end
local d=f.d
local bG=d.clean>=8 and a(-94)
or d.clean>=5 and a(-95)or a(-96)
local b2=(f.risk or 50)>=58 and a(-97)or a(-98)local bJ=not f.services[3]and a(-99)
or f.services[3].open==0 and a(-100)or d.care>=7 and a(-101)or a(-102)
local bj=B((d.clean+d.care+d.safe)/3)local bH=bj>=7 and a(-103)or bj>=5 and a(-104)or a(-105)
local bY=(f.power or 0)>=65 and a(-106)or a(-107)local bp=f.services[4]and f.services[4].open>0
local aY
if d.safe>=8 then
aY=bp and a(-108)
or a(-109)elseif d.crimes>0 then
aY=(bp and a(-110)or a(-111))..a(-112)
else
aY=a(-113)end
return{{a(-87),bG},{a(-88),b2..bJ},{a(-90),bH..bY},
{a(-92),aY},}end
end,
[8]=function(a,c,D,s,aa,B)
return function(f)if not f or f.ghost or not f.d then return{}end
local ai,d,bd=c.Civic,f.d,f.services or{}local function ad(p)return bd[p]~=nil and bd[p].open>0 end
local function aO(aq,l,E,k,L)return aq>=8 and l or aq>=6 and E or aq>=4 and k or L end
local ay=ai.econState(f)local aM=c.Items and c.Items.weeklyRoomRent and c.Items.weeklyRoomRent(f)or 8
local aN=B((ai.meanWeeklyWage(f)or 25)*(ay.mult or 1))local bb={}local function X(...)local n={...}if c.Story and c.Story.whyTown then n[5]=n[5]..c.Story.whyTown(f.id or D.S(f.cells[1]),n[1])end
bb[#bb+1]=n
end
X('clean',a(-87),s(d.clean,1,10),aO(d.clean,a(-114),a(-115),a(-116),a(-117)),
a(-118)..B(f.water or 0)..a(-119)..B(f.sewer or 0)..a(-120)..B(f.waste or 0)..'%.'..((f.now or 0)>=2 and a(-121)or''),d.clean<=3 and a(-122)or a(-123),
{{a(-124),'housing'},{a(-125),'politics'}})local a0=ad(3)and s(d.care,1,10)or aa(3,s(d.care,1,10))X('care',a(-126),a0,not bd[3]and a(-127)or not ad(3)and a(-128)
or aO(a0,a(-129),a(-130),a(-131),a(-132)),ad(3)and(a(-133)..(d.doctors or 0)..'.')or a(-134),
a0<=3 and a(-135)or a(-136),{{a(-137),'clinic'},{a(-138),'shop'}})
X('safe',a(-92),s(d.safe,1,10),aO(d.safe,a(-139),a(-140),a(-141),a(-142)),
(ad(4)and a(-143)or a(-144))..a(-145)..c.num(d.crimes or 0)..'.',d.safe>=7 and a(-146)or a(-147),
{{a(-148),'law',1},{a(-125),'politics'}})local an=ay.id=='boom'and 9 or ay.id=='stable'and 7 or ay.id=='stagnant'and 4 or 2
if aN>=40 then an=an+1 elseif aN<22 then an=an-1 end
an=s(an,1,10)X('work',a(-149),an,c.lower(ay.tag)..a(-150)..aN..a(-151),
ay.desc,(f.now or 0)>0 and(a(-152)..D.product(f,1)..'.')or a(-153),{{a(-154),'jobs',1},{a(-155),'business',2}})
local bw=aN>0 and(aM+14)/aN or 1
local K=s(B(11-bw*12),1,10)X('price',a(-156),K,aO(K,a(-157),a(-158),a(-159),a(-160))..a(-161)..aM,
a(-162)..s(B(bw*100),5,200)..a(-163),a(-164),
{{a(-124),'housing'},{a(-165),'shop'}})local a3=ad(2)and 10 or(f.class or 1)>=2 and 6 or ad(1)and 4 or 1
X('edu',a(-166),a3,ad(2)and a(-167)or a3==6 and a(-168)or a3==4 and a(-169)or a(-170),
a(-171),ad(2)and a(-172)or a(-173),
{{a(-174),'edu_law',1},{a(-175),'press'}})local bq=not f.roadNet or f.roadNet==D.mainNet
local by=s(1+(bq and 3 or 0)+(f.station and 3 or 0)+(f.air and 2 or 0)+((d.road or 5)>=7 and 1 or 0),1,10)X('way',a(-176),by,(f.air and a(-177))or(f.station and a(-178))or(bq and a(-179))or a(-180),
a(-181)..(d.road or 5)..'/10.',by<=4 and a(-182)or a(-183),
{{a(-184),'transit',1},{a(-185),'transit',3}})local bk=s(B((d.clean+d.care+d.safe)/3*0.7+(f.power or 50)/100*3),1,10)X('comf',a(-186),bk,aO(bk,a(-187),a(-188),a(-189),a(-190)),
(f.power or 0)>=65 and a(-106)or a(-191),a(-192),
{{a(-193),'go_walk'},{a(-194),'place',3}})return bb
end
end,
[9]=function(bB,C,aF,a,W,c,s,r,B)
return function(as)
local z=W.pendingReq;local b=c.person
if not z or not b then c.screen='place';return end
local k=aF.contacts[z.idx]local a1=k and k.trust or 40
local af=z.tpl or 1
local m=z.amt or 24
local aU=r(4,B(m*0.4))if not as then c.header(a(-222),z.name..' · '..W.friendTier(a1)..' '..a1..'/100')end
local R,ag,_,Z,Y,ac,ab
if af==1 then
R=a('03V'..m..'03W','03X'..m..'03Y')
Z=b.cash>=m
Y=b.cash>=aU
ag=a('03Z'..m..'03a','Lend $'..m..'03b')_=a('03c'..aU..'03d','Give $'..aU..'03e')ac=function()
b.cash=b.cash-m
local b_=(a1>=72)or(c.rollHero(100)<=75)W.owedReturns[#W.owedReturns+1]={name=z.name,amt=b_ and m or B(m*0.5),fullAmt=m,dueDay=(c.elapsed or 0)+14}if k then k.trust=s(k.trust+14,0,100)end
c.log(a(-200),a('03f'..z.name..' $'..m..'03g','Lent $'..m..' to '..z.name))
end
ab=function()b.cash=b.cash-aU
if k then k.trust=s(k.trust+4,0,100)end
end
elseif af==2 then
R=a('03h'..m..'03i','03j'..m..'03k')
Z=b.cash>=m
Y=b.cash>=10
ag=a('03l'..m..'03m','Post $'..m..'03n')_=a(-242)ac=function()
b.cash=b.cash-m;b.stress=s((b.stress or 0)+10,0,100)local bE=(c.rollHero(100)<=80)and m or B(m*0.6)W.owedReturns[#W.owedReturns+1]={name=z.name,amt=bE,fullAmt=m,dueDay=(c.elapsed or 0)+14}if k then k.trust=s(k.trust+15,0,100)end
c.log(a(-200),a('03p'..m..'03q'..z.name..'.','Backed '..z.name..' with $'..m))end
ab=function()b.cash=b.cash-10;if k then k.trust=r(0,k.trust-2)end
end
elseif af==3 then
R=a('03r'..m..'03s',
'03t'..m..'03u')Z=b.cash>=m and b.energy>=30 and b.health>25
Y=b.cash>=(m+8)ag=a('03v'..m..'03w','03x'..m..'03y')
_=a('03z'..(m+8)..'03+','03-'..(m+8)..'040')ac=function()b.cash=b.cash-m;b.energy=r(0,b.energy-34)b.stress=s((b.stress or 0)+18,0,100);b.health=r(1,b.health-4)if k then k.trust=s(k.trust+14,0,100)end
c.log(a(-200),a('041'..z.name..' (-$'..m..'042','043'..z.name))end
ab=function()b.cash=b.cash-(m+8);if k then k.trust=s(k.trust+8,0,100)end
end
elseif af==4 then
R=a('044'..m..'045',
'046'..m..'047')Z=b.cash>=m and b.energy>=26
Y=b.energy>=18
ag=a('048'..m..'049','04A'..m..'04B')
_=a(-268)ac=function()b.cash=b.cash-m;b.energy=r(0,b.energy-28);b.stress=s((b.stress or 0)+14,0,100)if c.EduLaw and c.EduLaw.course then c.EduLaw.course.missed=(c.EduLaw.course.missed or 0)+1 end
if k then k.trust=s(k.trust+12,0,100)end
c.log(a(-200),a('04D'..z.name..'.','Helped '..z.name..'04E'))end
ab=function()b.energy=r(0,b.energy-16);b.stress=s((b.stress or 0)+6,0,100)
if k then k.trust=r(0,k.trust-3)end
end
elseif af==5 then
R=a('04F'..m..')?»','04G'..m..')?"')
Z=(b.cash>=m or(c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1))and b.energy>=24
Y=true
ag=a('04H'..m..'04I','04J'..m..'04K')_=a(-277)
ac=function()if c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1 then
c.Jobs.current.shiftsDone=c.Jobs.current.shiftsDone-1
else
b.cash=r(0,b.cash-m)end
b.energy=r(0,b.energy-24);b.stress=s((b.stress or 0)+15,0,100)if k then k.trust=s(k.trust+15,0,100)end
c.log(a(-200),a('04M'..z.name..'04N','04O'..z.name))end
ab=function()b.stress=s((b.stress or 0)+8,0,100);if k then k.trust=r(0,k.trust-4)end
end
else
local a6=c.Politics and c.Politics.mayorCid==z.cid
R=a6
and a(-281)
or a(-282)Z=true
Y=b.cash>=14
ag=a6 and a(-283)
or a(-284)_=a(-285)ac=function()if a6 and c.Politics and c.Politics.changeApproval then
c.Politics.changeApproval(z.cid,-8)else
b.hasRec=false;b.stress=s((b.stress or 0)+12,0,100)end
if k then k.trust=s(k.trust+14,0,100)end
c.log(a(-200),a('04U'..z.name..'.','04V'..z.name))
end
ab=function()b.cash=b.cash-14;if k then k.trust=s(k.trust+5,0,100)end
end
end
local av=(af==6)and 20 or 18
if as then
if as~=3 and not(as==1 and Z and b.cash>=m*4 or as==2 and Y and b.cash>=m*2)then return false end
if as==1 then ac()elseif as==2 then ab()elseif k then k.trust=r(0,k.trust-av)end
W.pendingReq=nil;return true
end
if c.Talk then R=c.Talk.request(z,R)end
c.card(8,68,116,124);c.Face.who(13,74,1.06,{name=z.name,cid=z.cid,role=z.role},2)local h=r(250,c.wrapAt(R,136,76,332,27)+20)local function a5()W.pendingReq=nil
if c.Week and c.Week.lastReport and not c.Week.lastReport.seen then
c.screen='week_report'else
c.screen='place'end
end
local function a2(S,bQ)if c.Habit and bB[af]then c.Habit.friend(af,S,bQ)end end
c.btn(8,h,464,70,ag,function()if not Z then
c.err=a(-288)
return
end
C.tx(function()ac();a2(1,ag);a5()end)end)c.btn(8,h+80,464,70,_,function()if not Y then
c.err=a(-289)
return
end
C.tx(function()ab();a2(2,_);a5()end)end)c.btn(8,h+160,464,70,a('04Y'..av..'04Z','04a'..av..' trust)'),function()C.tx(function()if k then k.trust=r(0,k.trust-av)end
c.log(a(-200),a('04b'..z.name..'04c'..av..').','04d'..z.name..' (-'..av..'04e'))
a2(3,a(-297));a5()end)end)end
end,
[10]=function(C,w,c,s,r)
return function(b,bO)local bK=b.stats and b.stats[2]or 5
local bR=s(w.curWeight(b)/r(1,w.maxWeight(b)),0,1.5)local aK=(1.25-0.05*bK)*(1+0.4*bR)if w.trait(b,'lame')then aK=aK*(C.mods.items_housing and c.Items.hasItem(15)and 1.2 or 1.5)end
if c.Maim then aK=aK*c.Maim.step(b)end
local a_=math.ceil(bO*aK)if(b.illness or 0)==1 then return math.ceil(a_*1.25)elseif(b.illness or 0)>=2 then return a_*2 end
return a_
end
end,
[11]=function(w,c,s)
return function(bL,b9)local ba,bU,bF=(bL or''):match('^|([^|]+)|([%d,]+)|(.*)$')local l={}for at in(bU or''):gmatch('%d+')do l[#l+1]=tonumber(at)end
local b=w.reroll()if ba and#l==10 then
b.name,b.sex,b.age=ba,l[1],l[2]
b.stats={5,s(l[3],1,10),5,5,5,s(l[4],1,10)}b.m,b.day,b.home,b.start,b.travel=l[6],l[7],l[8],l[9],l[10]b.skills={work=10,nav=l[4]*8,drive=l[5]*8,count=20}end
c.person=w.spawn(b)if ba and#l==10 then c.hero=l[9];c.sel=l[9];c.center=l[9]end
c.logbook={}for d in(bF or''):gmatch('[^;]+')do c.logbook[#c.logbook+1]=d end
end
end,
[12]=function(au,w,a,c,P)
return function()local b=c.candidate or c.person
if not b then c.screen='start';return end
local al=au.parse(au.of(b))c.header(a(-338))local bx=280
if c.frameOn then
bx=238
c.box(160,70,160,164);au.draw(175,84,1.3,b.look,b.age2 or w.age(b))else
c.box(144,66,192,206);au.draw(160,88,1.6,b.look,b.age2 or b.age)
end
c.btn(8,84,128,60,a(-339),function()b.look=au.random(b.sex);c.dirty=true end)c.btn(344,84,128,60,b.age2 and a(-340)or a(-341),function()b.age2=not b.age2 and 70 or nil end)for p,d in ipairs(au.PARTS)do
local x,h=8+(p-1)%2*236,bx+P((p-1)/2)*72
local function bz(aq)al[p]=(al[p]-1+aq)%d[2]+1;b.look=table.concat(al,'.');c.dirty=true end
c.text(x,h,a(d[1][1],d[1][2]),228,16,true)c.btn(x,h+20,72,46,'‹',function()bz(-1)end)c.bold(x+74,h+33,al[p]..' / '..d[2],80,18,true)c.btn(x+156,h+20,72,46,'›',function()bz(1)end)
end
if not c.frameOn then c.btn(8,724,464,64,a(-342),function()b.age2=nil;if c.candidate then c.screen='creator'else c.dirty=true;c.screen='hero'end end)end
end
end,
[13]=function(e)
return function()local aP=e.SLOT
for p,o in pairs(e.on)do if(e.bag[o]or 0)<=0 then e.on[p]=nil end end
for o in pairs(e.off)do if(e.bag[o]or 0)<=0 then e.off[o]=nil end end
local am
for o,M in pairs(e.bag)do if M>0 and aP[o]and not e.on[aP[o]]and not e.off[o]then am=am or{};am[#am+1]=o end end
if am then table.sort(am);for aQ,o in ipairs(am)do if not e.on[aP[o]]then e.on[aP[o]]=o end end end
end
end,
[14]=function(C,w,e,a,c)
return function(o)local G,b=e.SLOT[o],c.person
if not G or(e.bag[o]or 0)<=0 then return false end
local aD,bV=e.on[G],e.off[o]return C.tx(function()if aD==o then e.on[G]=nil;for p in pairs(e.bag)do if e.SLOT[p]==G then e.off[p]=1 end end
else e.on[G]=o;e.off[o]=nil;if aD then e.off[aD]=1 end end
if w.curWeight(b)>w.maxWeight(b)or w.curVolume(b)>w.maxVolume(b)then
e.on[G],e.off[o]=aD,bV;if aD then e.off[aD]=nil end
c.err=a(-356);return false
end
return true
end)end
end,
[15]=function(e)
return function(u,bZ)local q=e.initTownState(u)local bl,aA,aB=(bZ or''):match('^(%d+)|([^|]*)|(.*)$')if not bl then return q end
q.cash=tonumber(bl)or 100;q.stock={};q.locker={}for bf in aA:gmatch('[^,]+')do local p,at=bf:match('^(%d+):(%d+)$');if p then q.stock[tonumber(p)]=tonumber(at)end end
for bf in aB:gmatch('[^,]+')do local p,at=bf:match('^(%d+):(%d+)$');if p then q.locker[tonumber(p)]=tonumber(at)end end
return q
end
end,
[16]=function(C,w,Q,e,aF,a,aj,c,D,r,b3)
return function(u,y,be)local b=c.person;local d=Q[y]local f=D.Cities()[u]if not b or not d or not f or f.ghost or c.year<d[7]then return false,a(-357)end
local q=aj.swapActiveTown(u)if(q.stock[y]or 0)<=0 or not b3(f,y)then return false,a(-358)end
local K=e.localPrice(f,d)if b.cash<K then return false,a(-359)end
if d[9]and d[9]<=(b.bagType or 0)then return false,a(-360)end
if y==7 and b.tent and not be then return false,a(-361)end
if not be and not d[9]and not e.canWear(y)then
if w.curWeight(b)+d[4]>w.maxWeight(b)then return false,a(-362)end
if w.curVolume(b)+d[5]>w.maxVolume(b)then return false,a(-363)end
end
return C.tx(function()b.cash=b.cash-K
q.stock[y]=q.stock[y]-1
q.cash=q.cash+K
q.dirty=true
if be then
q.locker[y]=(q.locker[y]or 0)+1
elseif d[9]then
b.bagType=r(b.bagType or 0,d[9])elseif y==1 then b.rations=(b.rations or 0)+1
elseif y==2 then b.meds=(b.meds or 0)+1
elseif y==7 then b.tent=true
else e.bag[y]=(e.bag[y]or 0)+1 end
aF.record(u,'item_'..y,'$'..K,a(-364),true)return true
end)end
end,
[17]=function(C,Q,e,a,aj,c,D,P,r)
return function(u,y)local b=c.person;local d=Q[y];local f=D.Cities()[u]
if not b or not d or not f or f.ghost or not e.hasItem(y)then return false end
local q=aj.swapActiveTown(u)local bc=r(1,P(e.localPrice(f,d)*0.55))if(q.cash or 0)<bc then return false,a(-365)end
return C.tx(function()
if y==1 then b.rations=b.rations-1
elseif y==2 then b.meds=b.meds-1
elseif y==7 then b.tent=false
else
e.bag[y]=e.bag[y]-1
if e.bag[y]<=0 then e.bag[y]=nil end
end
b.cash=b.cash+bc
q.cash=q.cash-bc
q.stock[y]=(q.stock[y]or 0)+1
q.dirty=true
return true
end)end
end,
[18]=function(C,e,aF,a,c,D,r,B)
return function(u,aV)local b=c.person;local f=D.Cities()[u]if not b or not f or f.ghost then return false end
local aW=b.rentDebt or 0
if aW>0 and b.cash>=aW then C.tx(function()b.cash=b.cash-aW;b.rentDebt=0;c.lastMsg=a(-366)..c.dollars(aW);c.err=c.lastMsg;return true end)end
if(b.rentDebt or 0)>0 then return false,a(-367)..c.dollars(b.rentDebt)end
local aS=e.weeklyRoomRent(f)if not aS then return false end
local aZ=aV=='dorm'and r(3,B(aS*0.65))or aV=='apt'and B(aS*1.65)or aS
local aT=aV=='dorm'and 0 or aZ
if b.cash<aT then return false,a(-368)..c.dollars(aT)end
return C.tx(function()if e.lease then e.terminateLease()end
b.cash=b.cash-aT
e.lease={cid=u,kind=aV or'room',weekly=aZ,monthly=aZ*4,startDay=c.elapsed or 0,unpaidExact=0.0,deposit=aT,nightsLived=0}b.housing='rent';b.homeCid=u
aF.record(u,'rent','$'..aZ..a(-369),a(-370),true)return true
end)end
end,
[19]=function(e,c,r,aa,B)
return function()local J=e.lease;local b=c.person
if not J or not b then return 0 end
local aI=B(J.unpaidExact-1e-9)if aI<=0 then return 0 end
J.unpaidExact=r(0.0,J.unpaidExact-aI)local br=aa(b.cash,aI)b.cash=b.cash-br
local aC=aI-br
if aC>0 then
local bm=aa(J.deposit or 0,aC)J.deposit=(J.deposit or 0)-bm
aC=aC-bm
if aC>0 then b.rentDebt=(b.rentDebt or 0)+aC end
end
return aI
end
end,
[20]=function(C,ai,e,a,c,D,r,B)
return function(u)local b=c.person;local f=D.Cities()[u]if not b or not f or f.ghost or e.ownedHome[u]then return false end
local K=e.homePrice(f)if not K then return false,a(-372)end
if b.cash<K then return false,a(-373)..c.dollars(K)end
return C.tx(function()if e.lease and e.lease.cid==u then e.terminateLease()end
b.cash=b.cash-K
local aM=ai.monthlyRoomRent(f)or 40
e.ownedHome[u]={cond=8,upkeep=r(4,B(aM*0.18)),tenant=false,rentRate=aM}e.syncHousing()
c.log(a(-374),a('05t'..D.title(f)..' за '..c.dollars(K)..'.','05u'..D.title(f)..' for '..c.dollars(K)..'.'))return true
end)end
end,
[21]=function(C,w,Q,e,a,c)
return function(q,o)local b,d=c.person,Q[o]if(o==7 and b.tent)then c.err=a(-361);return end
if not e.canWear(o)and(w.curWeight(b)+d[4]>w.maxWeight(b)or w.curVolume(b)+d[5]>w.maxVolume(b))then
c.err=a(-383);return
end
C.tx(function()q.locker[o]=(q.locker[o]or 1)-1;q.dirty=true
if q.locker[o]<=0 then q.locker[o]=nil end
if o==1 then b.rations=(b.rations or 0)+1
elseif o==2 then b.meds=(b.meds or 0)+1
elseif o==7 then b.tent=true
else e.bag[o]=(e.bag[o]or 0)+1 end
end)end
end,
[22]=function(w,Q,e,a,aj,c,D,P,r)
return function()local u=D.S(c.hero);local f=D.city(c.hero);local b=c.person
if not u or not f then c.screen='place';return end
local q=aj.swapActiveTown(u)c.header(a(-165),a(-384)..w.curWeight(b)..'/'..w.maxWeight(b)..a(-385)..w.curVolume(b)..'/'..w.maxVolume(b)..a(-386)..(q.cash or 0))
local aH={}for aQ,d in ipairs(Q)do
if c.year>=d[7]and((q.stock[d[1]]or 0)>0 and e.sold(f,d[1])or e.hasItem(d[1]))then aH[#aH+1]=d end
end
if#aH==0 then c.wrap(a(-387),120,444,26)end
local l,E=c.pager(630,#aH,6)for p=l,E do
local d=aH[p]local h=72+(p-l)*92
local bt=e.localPrice(f,d)local aX=q.stock[d[1]]or 0
local bo=e.hasItem(d[1])c.card(8,h,464,86)c.bold(16,h+5,a(d[2],d[3]),300,19)c.text(318,h+7,d[4]..a(-388)..d[5]..a(-389),146,16,true)
c.text(16,h+27,e.note(d[1]),440,16)c.text(16,h+56,aX..a(-390)..(bo and a(-391)or''),124,16)if bo and not d[9]then
c.btn(144,h+44,114,40,a(-392)..r(1,P(bt*0.55)),function()local T,ap=e.sell(u,d[1]);c.err=not T and(ap or a(-393))or nil
end)end
if aX>0 then
c.btn(260,h+44,98,40,a(-394),function()local T,ap=e.buy(u,d[1],true);c.err=T and a(-395)or ap
end)c.btn(360,h+44,110,40,a(-396)..bt,function()
local T,ap=e.buy(u,d[1],false);c.err=not T and ap or nil
end)end
end
c.bottom(c.go('place'))end
end,
[23]=function(C,Q,e,a,aj,c,D,r,aa,B,b4)
return function()local u=D.S(c.hero);local f=D.city(c.hero);local b=c.person
if not u or not f then c.screen='place';return end
e.syncHousing()
local aE=e.weeklyRoomRent(f)or 8
local q=aj.swapActiveTown(u)local aQ,b1,b0=c.Week.shelterInfo(b)c.header(a(-124),a(-397)..b1..'  ·  +'..b0..a(-398))local aL=e.props(u)
c.tabs({a(-399),a(-400)..(#aL>0 and' · '..#aL or''),a(-401)})local J=e.lease
local U=e.ownedHome[u]local h=208
if c.filter==1 then
if(b.rentDebt or 0)>0 then
c.btn(8,h,464,54,a(-402)..b.rentDebt,function()
if b.cash<=0 then c.err=a(-403);return end
C.tx(function()local x=aa(b.cash,b.rentDebt);b.cash=b.cash-x;b.rentDebt=b.rentDebt-x end)end)h=h+62
end
if J and J.cid==u then
local b8=J.weekly or aE
c.card(8,h,464,62)c.bold(16,h+6,(J.kind=='dorm'and a(-404)or J.kind=='apt'and a(-405)or a(-406))..' · $'..b8..a(-369),444,19)
c.text(16,h+34,a(-407)..math.ceil(J.unpaidExact-1e-6)..a(-408)..(J.deposit or 0),444,17)h=h+70
c.btn(8,h,464,54,a(-409),function()c.confirm(a(-410),a(-411)..((U or u==b.home and not b.noKin)and''or a(-412)),function()C.tx(e.terminateLease)end,a(-413))
end)h=h+66
if U then c.wrap(a(-414),h,444,23)end
else
if U and not U.tenant then
c.card(8,h,464,62,function()c.estate=U;c.screen='estate'end)
c.bold(16,h+6,a(-415)..c.Market.homeName(U),420,19)c.text(16,h+34,a(-416)..U.cond..a(-417),420,17)c.bold(446,h+18,'›',22,26)h=h+70
elseif b.housing=='relatives'then h=c.wrap(a(-418),h,444,23)+8
elseif U then h=c.wrap(a(-419),h,444,23)+8 end
local bW={{'dorm',a(-404),r(3,B(aE*0.65)),0,'+60'},
{'room',a(-406),aE,aE,'+75'},{'apt',a(-420),B(aE*1.65),B(aE*1.65),a(-421)},}for aQ,H in ipairs(bW)do
c.card(8,h,464,62)c.bold(16,h+6,H[2]..' · $'..H[3]..a(-369),320,19)
c.text(16,h+34,a(-422)..H[5]..(H[4]>0 and a(-423)..H[4]or a(-424)),320,16)c.btn(350,h+6,116,50,a(-425),function()local T,A=e.startLease(u,H[1]);c.err=not T and A or nil
end)h=h+68
end
end
if e.homePrice(f)and C.screens.homes then c.btn(8,700,464,60,a(-426),c.go('homes'))end
elseif c.filter==2 then
if#aL==0 then c.wrap(a(-427),212,444,26)end
local l,E=c.pager(640,#aL,5)for p=l,E do
local F=aL[p]local I=208+(p-l)*84
c.card(8,I,464,78,function()c.estate=F;c.screen='estate'end)c.bold(18,I+8,c.Market.homeName(F),300,20)c.bold(322,I+8,a(-428)..F.cond..'/10',120,18,true)
c.text(18,I+42,F.tenant and F.cond>=3 and(((F.mode=='beds'or F.mode=='rooms')and a(-429)or a(-430))..e.rentIncome(F,f)..a(-369))or F==U and b.housing=='own'and(a(-431)..(c.Home.roomIncome(F,f)>0 and a(-432)..c.Home.roomIncome(F,f)or''))or c.Home.roomIncome(F,f)>0 and a(-433)..c.Home.roomIncome(F,f)or a(-434),420,18)
c.bold(446,I+26,'›',22,26)end
if e.homePrice(f)and C.screens.homes then c.btn(8,700,464,60,a(-435),c.go('homes'))end
else
c.bold(16,h,a(-436),448,18)h=h+30
local az={}for o,aX in pairs(q.locker or{})do if aX>0 then az[#az+1]=o end end
table.sort(az)if#az==0 then c.wrap(a(-437),h,448,24)end
local l,E=c.pager(716,#az,8)for p=l,E do
local o=az[p];local d=Q[o]c.btn(8,h+(p-l)*58,464,52,a(-438)..a(d[2],d[3])..' x'..q.locker[o],function()b4(q,o)end)
end
end
c.bottom(c.go('place'))end
end}