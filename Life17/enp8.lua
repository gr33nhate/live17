return{[1]=function(av,C,b,a,m,b1)
return function()
local i=C.pick
local z=i and i.id and b1()local Q=m.S(a.hero)local r=z and z.cid or Q
local s=r and m.Cities()[r]if not i or i.id and not z or not s or s.ghost then a.screen='business';return end
local ad=av.FORMATS[z and z.fmt or i.fmt]local bQ=z and C.firm(z)a.header(z and b(false,'The risk of a raid')or b(false,'In which district?'),(z and z.name or b(ad[2],ad[3])..' · '..a.dollars(ad[4]+av.start(ad[1])))..' · '..m.title(s))
local n,c=C.count(r),76
for h=1,n do
local R=C.info(r,h)local b9,aK=C.raid(z or{cid=r,level=1},h)a.card(8,c,464,88,function()if not z then
a.confirm(b(false,'Open an illegal business?'),b(ad[2],ad[3])..', '..C.name(r,h)..'. '..b(false,'Weekly raid risk ')..b9..b(false,'%. Price ')..a.dollars(ad[4]+av.start(ad[1]))..'.',function()
local au,j=C.open(r,i.fmt,h)if au then a.open('business',1)else a.err=j end
end,b(false,'Open'))elseif h==bQ then a.err=b(false,'The business is already here.')elseif Q~=r then a.err=b(false,'You must be in the town to move it.')
else a.confirm(b(false,'Move the business?'),C.name(r,h)..b(false,', raid risk ')..b9..b(false,'% a week. A cart, a night and silence: ')..a.dollars(C.moveCost(z))..'.',function()local au,j=C.move(z,h);if not au then a.err=a.err or j end end,b(false,'Move'))end
end)if h==bQ then a.ink(8,c+6,6,76)end
a.bold(22,c+7,C.name(r,h)..(n>1 and h>1 and' · '..C.kind(h)or'')..(h==bQ and b(false,' · here')or''),330,20)a.bold(360,c+5,b9..'%',102,26,true)a.text(22,c+35,b(false,'Wealth ')..R.wealth..b(false,' · houses ')..R.cond..b(false,' · order ')..R.safe,440,17)
a.text(22,c+60,#aK>0 and a.Odds.why(aK,3)or'',440,16)c=c+94
end
c=c+6
local aa=a.Power
local bj=a.Politics.mayorCid==r
if Q==r then
a.btn(8,c,464,54,b(false,'Police chief: ')..(aa.paid(r)and b(false,'on your side')or aa.knownChief(r)==false and b(false,'honest')or b(false,'have a talk')),function()aa.go({k='chief',back='shady'})end)
if not bj then a.btn(8,c+60,464,54,b(false,'Mayor: ')..(aa.roofed(r)and b(false,'covers you, days left ')..aa.roofed(r)or aa.known(r)==false and b(false,'honest')or b(false,'have a talk')),function()aa.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b(false,'In a rich district people pay more, and complain more. In a poor one nobody has seen anything.'),c,444,22,3)end
a.bottom(function()if z then a.open('business',1)else a.open('business',3)end end)
end
end,
[2]=function(b,ax,a)
return function(r,l,J,aZ)local d
if J.t=='obj'then
if not J.open then d=b(false,'closed')else local S=ax.grade(r,J.k,J.u);d=b(false,'condition ')..ax.word(S)..', '..S..'/10'end
elseif J.t=='house'then d=b(false,'condition ')..ax.word(J.c or 5)..', '..(J.c or 5)..'/10'elseif J.t=='own'then d=J.o.w and b(false,'works, weeks ')..J.o.w or J.o.k=='m'and b(false,'built by the town')or b(false,'yours')
else d=J.t~='hall'and J.t~='park'and J.t~='church'and b(false,'private')or b(false,'of the town')end
if aZ[l]then d=d..b(false,' · for sale')end
local i=J.t~='own'and a.Owner.of(r,l)if i and not i.town then d=d..' · '..i.name end
return d
end
end,
[3]=function(C,b,ax,a,m,dw)
return function()local r=ax.cid or m.S(a.hero)local s=r and m.Cities()[r]if not s then a.screen='map';return end
ax.settle(r)local n=C.count(r)a.header(m.title(s)..b(false,': buildings'),b(false,'by district, tap to see it on the plan'))
local az={}for h=1,n do az[h]=C.name(r,h)end
a.tabs(az)local h=a.filter
ax.d=h
if s.ghost then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
local R=C.info(r,h)a.bold(16,212,b(false,'District: ')..C.word(R.wealth)..(n>1 and', '..C.kind(h)or''),290,19)
a.btn(312,206,160,42,b(false,'Figures ›'),function()a.open('town_sum',1)end)a.bar(246,b(false,'Wealth'),R.wealth);a.bar(272,b(false,'Houses'),R.cond);a.bar(298,b(false,'Order'),R.safe)a.text(16,327,b(false,'Dwellings ')..R.houses..b(false,' · other buildings ')..R.works..b(false,' · empty plots ')..R.land,448,16)
local D=C.list(r,h)local dG,aZ=ax.plan(r),{}if r==m.S(a.hero)then aZ=a.Owner.notice(r)end
local w,p=a.pager(718,#D,6)for k=w,p do
local l=D[k].i
local c=352+(k-w)*60
a.card(8,c,464,55,function()ax.show(r,l);ax.back=nil end)a.bold(18,c+6,ax.nameOf(r,l),420,19)
a.text(18,c+31,dw(r,l,dG[l],aZ),420,16)a.bold(446,c+12,'›',22,26)end
a.bottom(a.go('town'))end
end,
[4]=function(E,ac,a,m,A,I,b7,K,bF)
return function(t,dW)local h,s=ac[t.k],m.Cities()[t.c]local aN=I(1.5,0.55+s.class*0.17+((s.d and s.d.care or 5)-5)*0.03)local dA=a.Civic.econState(s).id
if dA=='decline'then aN=aN*0.7 end
if a.Past and a.Past.ruinLevel(t.c)>20 then aN=aN*0.45 end
local dv=({0.6,0.9,1.15,1.4})[bF(t,t.o)+1]*(1-I(5,t.same or 0)*0.07)local dO=t.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local ak=h[3]*0.85*(0.75+t.v*0.25)*aN*dv*dO*(0.4+t.r/100)*(1+I(4,b7(t))*0.12)*(1+E.craftLevel(a.person,h[7])/400)
if not dW then ak=ak*(80+A(40))/100 end
local al=h[3]*0.7*(0.8+t.v*0.2)+(t.m and 6+h[3]*0.1 or 0)if a.Block.has(t.c)then al=al*0.85 end
return K(ak),K(al)end
end,
[5]=function(v,ac,b,F,o,a,m)
return function(k,ct)local f,r=a.person,ct or m.S(a.hero);local h=ac[k];local s=m.Cities()[r]
if s.class<h[4]then a.err=b(false,'Too few people here. A bigger town is needed.');return false end
for T,t in ipairs(F.l)do if t.c==r and t.k==k then a.err=b(false,'You already have one here.');return false end end
if#F.l>=30 then a.err=b(false,'Thirty houses are an empire already.');return false end
if f.cash<h[2]then a.err=b(false,'You are short of ')..a.dollars(h[2]-f.cash)..'.';return false end
return v.tx(function()f.cash=f.cash-h[2];F.l[#F.l+1]={k=k,c=r,v=1,r=40,o=1,same=0,y=a.year,m=ct and true or nil}
a.log(b(false,'Business'),o(h[1])..', '..m.title(s)..b(false,': the doors are open.'));if a.Past then a.Past.add(o(h[1])..b(false,': your own business in ')..m.title(s)..'.')end
F.i=#F.l;return true
end)end
end,
[6]=function(v,ac,b,o,a,m,bt,I,u,bF)
return function(t)
local f=a.person
if m.S(a.hero)~=t.c then a.err=b(false,'The house is in ')..m.title(m.Cities()[t.c])..'.';return false end
if t.day==u()then a.err=b(false,'You have been here today.');return false end
if f.energy<20 then a.err=b(false,'No strength to smile.');return false end
if not bt.spend(120)then return false end
return v.tx(function()t.day=u();f.energy=f.energy-12;t.r=I(100,t.r+3)local p=1;for J=2,4 do if bF(t,J)>bF(t,p)then p=J end end
t.hint={m=a.year*12+a.current(),o=p}a.err=b(false,'You talked to people. This month they all want one thing: ')..a.lower(o(ac[t.k][6][p]))..'.'
return true
end)end
end,
[7]=function(ac,b,e,F,o,a,m)
return function()local f,aQ=a.person,F.net
a.header(o(ac[aQ][1])..b(false,': the chain'),b(false,'branches all over the country'))
a.btn(8,76,464,50,b(false,'Another kind of house'),function()local n={};for T,q in ipairs(F.l)do n[q.k]=(n[q.k]or 0)+1 end;for N=1,#ac do local k=(aQ+N-1)%#ac+1;if(n[k]or 0)>=2 then F.net=k;a.page=1;return end end end)a.text(16,136,b(false,'A manager runs it from the first day.'),448,17)
local D,ds={},m.C(a.hero)for G,s in ipairs(m.Cities())do if not s.ghost and s.country==ds and s.class>=ac[aQ][4]then local cx;for T,q in ipairs(F.l)do if q.c==G and q.k==aQ then cx=true end end;if not cx then D[#D+1]=G end end end
local w,p=a.pager(628,#D,7)
if#D==0 then a.wrap(b(false,'You are everywhere in this country. Abroad is left.'),180,444,26)end
for i=w,p do local G=D[i];local s=m.Cities()[G];local c=166+(i-w)*64
a.btn(8,c,464,58,m.title(s)..' · '..a.Civic.econState(s).tag..' · '..a.dollars(ac[aQ][2]),function()a.confirm(b(false,'Open a branch?'),o(ac[aQ][1])..', '..m.title(s)..'. '..a.dollars(ac[aQ][2])..'.',function()e.open(aQ,G);F.i=nil end,b(false,'Open'))end)end
a.bottom(function()F.far=nil end)end
end,
[8]=function(v,ac,b,e,F,o,a,m,dj,b7,K)
return function()if F.far and F.net then return dj()end
local f,r=a.person,m.S(a.hero);local s=r and m.Cities()[r]if s and s.ghost then r=nil end
a.header(b(false,'Houses for people'),b(false,'restaurants, shops, cinemas, offices'))
a.bold(16,84,b(false,'A week gives: ')..a.dollars(F.sum or 0),448,20)a.text(16,114,b(false,'Every month the town wants something else. Ask.'),448,18)a.tabs({b(false,'Mine'),b(false,'Open')})
local t=F.i and F.l[F.i]if a.filter==1 and t then
local h=ac[t.k];local w,p=e.week(t,true)a.bold(16,210,o(h[1])..', '..m.title(m.Cities()[t.c]),448,21)a.bar(240,b(false,'Good name'),t.r,100)a.text(16,268,b(false,'Expected this week ')..a.dollars(w)..b(false,', costs ')..a.dollars(p)..(t.last and b(false,', last ')..a.dollars(t.last)or''),448,17)
a.bold(16,298,b(false,'What to offer people:'),448,18)for J=1,4 do local dq=t.hint and t.hint.m==a.year*12+a.current()and t.hint.o==J
a.btn(8,324+(J-1)*52,464,47,(t.o==J and'● 'or'○ ')..o(h[6][J])..(dq and b(false,' · wanted now')or''),function()v.tx(function()t.o=J;return true end)end)end
a.btn(8,536,464,50,b(false,'Spend time with people · 2 h'),function()e.stand(t)end)a.btn(8,591,228,46,t.v>=4 and b(false,'No room to grow')or b(false,'Expand · ')..a.dollars(e.cost(t)),function()if t.v>=4 then return end;if f.cash<e.cost(t)then a.err=b(false,'Not enough money.');return end
v.tx(function()f.cash=f.cash-e.cost(t);t.v=t.v+1;return true end)end)a.btn(244,591,228,46,t.m and b(false,'Dismiss the manager')or b(false,'Hire a manager'),function()v.tx(function()t.m=not t.m or nil;return true end)end)local cc=K(ac[t.k][2]*(0.35+t.v*0.2)*(0.5+t.r/150))
a.btn(8,641,464,42,b(false,'Sell · ')..a.dollars(cc),function()a.confirm(b(false,'Sell the house?'),o(h[1])..'. '..b(false,'They offer ')..a.dollars(cc)..'.',function()v.tx(function()f.cash=f.cash+cc;table.remove(F.l,F.i);F.i=nil;return true end)end,b(false,'Sell'))end)
a.bottom(function()F.i=nil end);return
end
if a.filter==1 then
if#F.l==0 then a.wrap(b(false,'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'),220,444,26)end
local n={};for T,q in ipairs(F.l)do n[q.k]=(n[q.k]or 0)+1;if n[q.k]==2 then F.net=F.net and n[F.net]and n[F.net]>=2 and F.net or q.k end end
local w,p=a.pager(628,#F.l,6)if next(n)and F.net and(n[F.net]or 0)>=2 then a.btn(8,562,464,54,b(false,'Chain: open in another town'),function()F.far=true;a.page=1 end)end
for k=w,p do local q=F.l[k];local c=208+(k-w)*58
a.card(8,c,464,53,function()F.i=k end)a.bold(20,c+5,o(ac[q.k][1])..', '..m.title(m.Cities()[q.c]),440,18);a.text(20,c+29,b(false,'name ')..q.r..b(false,' · week ')..a.dollars(q.last or 0)..(b7(q)>0 and b(false,' · chain')or''),440,16)end
elseif not r then a.wrap(b(false,'Open where there are people.'),220,444,26)else
local c,D=208,{}for k,h in ipairs(ac)do if a.year>=h[5]then D[#D+1]=k end end
local w,p=a.pager(628,#D,6)for i=w,p do local k=D[i];local h=ac[k];do
a.btn(8,c,464,56,o(h[1])..' · '..a.dollars(h[2])..(s.class<h[4]and b(false,' · needs a bigger town')or b(false,' · up to ')..a.dollars(h[3])..b(false,'/wk')),function()if s.class<h[4]then e.open(k);return end
a.confirm(b(false,'Open: ')..o(h[1])..'?',m.title(s)..'. '..b(false,'Price ')..a.dollars(h[2])..b(false,'. Without the owner or a manager the good name melts.'),function()if e.open(k)then a.filter=1 end end,b(false,'Open'))
end);c=c+62 end end
end
a.bottom(a.back)end
end,
[9]=function(ab,aj,b,a,m,B,u)
return function(f,b3)local j=ab.e;if not j then return b(false,'Peace.')end
j.h=0;ab.gone(b3 and'kin'or'peace');ab.ally=u()+200
aj.addContact(j.n,b3 and b(false,'a relative')or ab.title(j),m.S(a.hero)or j.c,50)f.stress=B(0,(f.stress or 0)-20)a.Past.add((b3 and b(false,'An enemy became a relative: ')or b(false,'Reconciled after a long feud: '))..j.n..'.',true)
return b(false,'The feud is over. Now you have someone who owes you and someone to talk to.')end
end,
[10]=function(X,F,a,m,b1)
return function()
local j,f,bT=F(),a.person,{'fo_rumor'}local function Z(k,n)if k~=j.last then for T=1,n or 1 do bT[#bT+1]=k end end end
local N,z,a4=a.Jobs.current,b1(),a.Items.ownedHome[m.S(a.hero)or 0]if X.mayorCid>0 then Z('fo_audit',3)end
if N and X.mayorCid==0 then Z('fo_boss')end
if j.p=='law'then Z('fo_fine',2);if j.r>=2 then Z('fo_search',3)end
elseif j.p=='trade'then if z then if a.Biz.retail(z)then Z('fo_price',3)end;Z('fo_master',2)elseif N and j.r>=3 then Z('fo_owner',3)end
elseif j.p=='power'then if z or a4 then Z('fo_permit',3)end
else Z('fo_night',3);if(z or a4)and j.h>=55 then Z('fo_burn',2)end end
return bT
end
end,
[11]=function(v,ab,b,o,a,m,A,aW,dE,u)
return function(l)local h,j,f=ab.DO[l],ab.e,a.person
if not ab.alive()or not ab.ready()or(j.away or 0)>u()or j.d<(h[5]or 0)then return false end
if not m.S(a.hero)then a.err=b(false,'This is done in a town.');return false end
local n=h[3]and h[3]()or 0
if aW(f,n)or not a.Week.spend(120)then return false end
return v.tx(function()f.cash=f.cash-n;j.did=u()local d=h[4](f,j,A(100)<=h[2](j));a.log(b(false,'Enemy'),o(h[1])..'. '..d);dE(o(h[1]));ab.say=d
return true
end)end
end,
[12]=function(ab,b,L,o,a,ci,dd,x,B,bk,u,K)
return function()local j=ab.e;if not j then a.screen='deals';return end
a.header(b(false,'Enemy'),bk(j))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=j.n,cid=j.c,fem=j.f,age=ab.age(j)})a.bold(136,74,j.n,330,22);a.wrapAt(dd(ab.title(j))..', '..ab.age(j)..b(false,' y'),136,102,330,21,2)
a.text(136,148,b(false,'Feud ')..j.h..'/100',160,18);a.text(300,148,b(false,'Dirt ')..j.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,x(j.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,x(j.d*1.5),12)local c=a.wrap(L.say(ci[j.why]or ci.blood,{f=j.f,n=j.n}),202,444,22,2)+4
if ab.say then c=a.wrap(ab.say,c,444,22,4)+6
else for k=#j.hist,B(1,#j.hist-2),-1 do a.bold(16,c,tostring(j.hist[k][1]),56,17);a.text(78,c,j.hist[k][2],384,17);c=c+23 end end
if j.st then a.bottom(a.go('deals'));return end
c=B(c+6,330)if(j.away or 0)>u()then a.wrap(b(false,'Your enemy is behind bars and will be back in ')..(a.year+x((j.away-u())/365))..b(false,' or a bit later.'),c,444,24);a.bottom(a.go('deals'));return end
if not ab.ready()then a.text(16,c,b(false,'Your next move in days: ').. 28-u()+j.did,448,18);a.bottom(function()ab.say=nil;a.screen='deals'end);return end
a.text(16,c,b(false,'Your move, once in four weeks:'),448,18);c=c+26
for l,h in ipairs(ab.DO)do
local cC=j.d<(h[5]or 0)local d=cC and b(false,'dirt needed ')..h[5]or(h[3]and a.dollars(h[3]())..' · 'or'')..(h[2](j)<100 and b(false,'odds ')..K(h[2](j))..'%'or b(false,'for sure'))if cC then a.card(8,c,464,48)else a.btn(8,c,464,48,'',function()ab.doit(l)end)end
a.bold(18,c+4,o(h[1]),444,18);a.text(18,c+25,d,444,16);c=c+53
end
a.bottom(function()ab.say=nil;a.screen='deals'end)end
end,
[13]=function(E,c2,b,a,m,M,A,B,K)
return function(w,ay)local N,f=c2.current,a.person
if not N then return nil end
local R=w.m
if ay and A(12)<=(f.stats[5]or 5)+1 then R=R+B(1,K(R*0.6))end
local S=A(12)<=((f.stats[4]or 5)+(f.stats[3]or 5))/2+1 and 3 or A(6)==1 and 1 or 2
local n=R*w.n+K(N.weeklyPay*({0,0.1,0.25})[S])
local ba=({0,1,3})[S]+(w.k=='study'and S>1 and 3 or 0)f.cash=f.cash+n;f.energy=B(0,f.energy-12);f.mood=M((f.mood or 60)+S,0,100)if ba>0 then E.gainCraft(f,N.craftId or 3,ba)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b(false,'a trip to ')..m.title(m.Cities()[w.c])..', '..w.n..b(false,' d: ')..'+'..a.dollars(n)..(ba>0 and b(false,', skill +')..ba or'')..(S==1 and b(false,', nothing special')or'')
end
end,
[14]=function(aD,L,a,dL)
return function(j,t)local ad=L.defs[j.k]local J=L.options(j)[t[1]]if not J then return false end
local b2,f=J[2],a.person
if type(b2)=='table'and(b2.cash or 0)<0 and-b2.cash>f.cash*0.25 then return false end
local i,dN,dl,db=L.q,a.screen,a.err,L.after
local de=f.cash
L.q,aD.busy={j},true
local au,g=pcall(L.choose,t[1])local dB=L.q;L.q,aD.busy=i,nil
for T,q in ipairs(dB)do if q~=j then i[#i+1]=q end end
a.screen,a.err,L.after=dN,dl,db
if not au or not g or not j.r then return false end
local h=f.cash-de
dL(L.say(ad.t,j.a)..': '..a.lower(t[3])..(h~=0 and not t[3]:find('$',1,true)and' ('..(h>0 and'+'or'-')..a.dollars(math.abs(h))..')'or''))return true
end
end,
[15]=function(v,aD,b,a,D)
return function()a.header(b(false,'Habits'))
local c=a.wrap(b(false,'These settle themselves, in one line of the weekly report. Tap a line to be asked again.'),74,444,22,3)+8
local a_=D()if not a_[1]then a.wrap(b(false,'Nothing yet. Answer a familiar page the same way three times and it will stop taking the screen.'),c,444,24)end
local w,p=a.pager(528,#a_,6)for l=w,p do
local k,t=a_[l][1],a_[l][2]a.btn(8,c,464,56,'',function()v.tx(function()aD.on[k]=nil;aD.no[k]=1;return true end)end)a.bold(18,c+6,t[2],440,18);a.text(18,c+29,t[3],440,17);c=c+61
end
a.btn(8,600,464,54,aD.off and b(false,'Habits are off: ask about everything')or b(false,'Habits are on'),function()v.tx(function()aD.off=not aD.off or nil;return true end)end)
a.bottom(a.go('deals'))end
end,
[16]=function(C,aj,b,X,F,L,a,ad,u)
return function()local d,f=F(),a.person
local S=d.q>=75 and 3 or d.q>=42 and 2 or 1
d.st=S;d.end_=u();local _=ad(d).id
f.cash=f.cash+d.fund;d.fund=0
a.Past.add((S==3 and b(false,'A dream came true: ')or S==2 and b(false,'A dream almost came true: ')or b(false,'A dream did not come true: '))..C.title()..'.',true)if S>1 then
local V=S-1
if _=='th'or _=='ex'or _=='fo'then X.addFame(d.home,20*V)end
if _=='ch'then X.addFame(d.home,15*V);if S==3 then f.cash=f.cash+600;a.Ring.get().ch[1]=true end end
if _=='br'then aj.addContact(d.n,b(false,'your brother'),d.c,45*V)end
if _=='ho'then local bq=a.Items;if not bq.ownedHome[d.home]then bq.ownedHome[d.home]={cond=6+V*2,upkeep=5,tenant=false,rentRate=25}end;if bq.syncHousing then bq.syncHousing()end end
end
L.push('dr_'.._..'_'..S,{n=d.n,f=d.f,c=d.home})end
end,
[17]=function(v,C,b,a,ad,A,B,I,u)
return function(l,cI)local d,f=C.on(),a.person
if not d or u()<d.rest or u()-d.did<10 or d.pr>=100 then return false end
local j=l==1 and 10 or 18
if f.energy<j+6 then if not cI then a.err=b(false,'Not enough energy.')end;return false end
if not cI and not a.Week.spend(l==1 and 120 or 180)then return false end
return v.tx(function()d.did=u();f.energy=f.energy-j
local h=ad(d)
if l==1 then d.pr=I(100,d.pr+12);C.say=b(false,'It moves on: +12.')elseif A(100)<=C.odds()then d.pr=I(100,d.pr+30);d.q=I(100,d.q+1);C.say=b(false,'It worked! +30.')else d.pr=B(0,d.pr-4);f.stress=I(100,(f.stress or 0)+6);C.say=b(false,'It did not work: -4, stress +6.')end
return true
end)end
end,
[18]=function(v,C,cW,E,b,o,a,u)
return function()a.header(b(false,'The big dream'),b(false,'one at a time'))local c=a.wrap(b(false,'Four chapters and a real ending: a triumph, half of one or a bitter lesson. Tap a line.'),74,444,22,3)+6
if C.free and u()<C.free then a.wrap(b(false,'The old dream still aches. Days until a new one: ')..C.free-u()..'.',c,444,24);a.bottom(a.go('deals'));return end
for k,h in ipairs(cW)do
local cg;for T,i in ipairs(C.past)do if i[1]==k then cg=true end end
local cz=cg or h.last and E.age(a.person)>h.last-8
if cz then a.card(8,c,464,88)else a.btn(8,c,464,88,'',function()a.confirm(o(h.t)..'?',o(h.x)..' '..b(false,'In all it takes about ')..a.dollars(h.cost)..'.',function()v.tx(function()C.start(k);return true end);a.screen='dream'end,b(false,'Yes, this is my dream'))end)end
a.bold(18,c+6,o(h.t)..(cg and b(false,' · lived')or cz and b(false,' · too late')or''),330,19);a.text(350,c+7,b(false,'about ')..a.dollars(h.cost),114,16)a.wrapAt(o(h.x),18,c+28,446,18,3);c=c+93
end
a.bottom(a.go('deals'))end
end,
[19]=function(v,C,cY,c0,b,L,o,a,m,ad,x,B,u,ca)
return function()local d=C.s
if not d then return ca()end
local h=ad(d)a.header(o(h.t),d.st and o(cY[d.st])or b(false,'chapter ')..d.ch..b(false,' of 4'))if d.st then a.wrap(L.say(c0[h.id][d.st],{n=d.n,f=d.f}),84,444,28)local U=365-(u()-(d.end_ or 0))
if U>0 then a.wrap(b(false,'You can choose a new dream in days: ')..U..'.',560,444,22)else a.btn(8,596,464,54,b(false,'Dream on'),function()v.tx(C.another)end)end
a.bottom(a.go('deals'));return end
local G,w=h.ch[d.ch],{n=d.n,f=d.f,c=d.home}a.bold(16,74,o(G[1]),448,22)local c=a.wrap(L.say(G[2],w),104,444,23,4)+6
if u()<d.rest then
a.line(14,c,466,c);a.wrap(b(false,'All quiet: things are ripening. The chapter opens in days: ')..d.rest-u()..b(false,'. You can already put money aside.'),c+10,444,23);c=c+84
else
a.text(16,c,b(false,'Done ')..d.pr..b(false,' of 100'),200,18);a.box(220,c+3,244,15);a.ink(222,c+5,x(240*d.pr/100),11);c=c+28
end
for T,i in ipairs((C.conds()))do
local au=i[2]>=i[3]a.box(16,c+4,14,14);if au then a.ink(19,c+7,8,8)end
a.text(40,c,i[1],290,18);a.text(336,c,i[3]==1 and(au and b(false,'yes')or b(false,'no'))or(i[4]and a.dollars(i[2])..' / '..a.dollars(i[3])or a.num(x(i[2]))..' / '..i[3]),130,18);c=c+26
end
if C.say then c=a.wrap(C.say,c+2,444,22,2)end
c=B(c+4,330)local cb=u()>=d.rest and d.pr<100
if cb then
local U=10-(u()-d.did)if U>0 then a.text(16,c+8,b(false,'The next step in days: ')..U,440,18);c=c+38
else
a.btn(8,c,464,48,'',function()C.work(1)end);a.bold(18,c+4,o(h.w),440,18);a.text(18,c+25,b(false,'2 hours, energy -10 · for sure +12'),440,16);c=c+53
a.btn(8,c,464,48,'',function()C.work(2)end);a.bold(18,c+4,o(h.b[1]),440,18);a.text(18,c+25,b(false,'3 hours, energy -18 · odds ')..C.odds()..b(false,'%: +30, otherwise -4'),440,16);c=c+53
end
elseif d.pr>=100 and u()>=d.rest then
local T,a_=C.conds()if a_ then a.btn(8,c,464,56,b(false,'It is time'),function()if C.ripe()then a.screen='scene'end end);c=c+62 else c=a.wrap(b(false,'The work is done. What is left is unmarked above.'),c,444,22)+6 end
end
a.text(16,c+4,b(false,'Put aside from your wallet:'),440,17);c=c+27
for l,n in ipairs({10,100,1000})do a.btn(8+(l-1)*156,c,150,44,a.dollars(n),function()if not C.save(n)then a.err=b(false,'Your wallet is empty.')end end)end
c=c+50
a.btn(8,c,464,44,d.auto and b(false,'Work on it every week: yes')or b(false,'Work on it every week: no'),function()v.tx(function()d.auto=not d.auto or nil;return true end)end);c=c+50
if c<=610 then
local bR=h.id=='br'and m.S(a.hero)~=d.c
if bR then a.btn(8,c,228,44,b(false,'Show on the map'),function()a.sel=m.cityHex(d.c);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(bR and 244 or 8,c,bR and 228 or 464,44,b(false,'Give up the dream'),function()a.confirm(b(false,'Give up the dream?'),b(false,'The money comes back. No new dream for a year.'),C.drop,b(false,'Give up'))end)
end
a.bottom(function()C.say=nil;a.screen='deals'end)end
end,
[20]=function(A,u)
return function(z,g)local H={}if g.m=='gone'then return end
if g.owe and u()>=g.due then return'rv_back'end
if g.s<=12 then return'rv_fall'end
if g.m~='war'then H[1]='rv_price';if g.t==4 then H[2]='rv_price'end end
H[#H+1]='rv_poach';H[#H+1]='rv_order'if(g.k or 0)<2 and g.t~=1 then H[#H+1]='rv_dirt'end
if not g.m and(g.t~=4)then H[#H+1]='rv_pact'end
if g.s>=60 and g.sh<45 and z.acqK==0 then H[#H+1]='rv_buy'end
if A(4)==1 then H[#H+1]='rv_fire'end
for l=#H,1,-1 do if H[l]==g.last then table.remove(H,l)end end
return H[A(#H)]end
end,
[21]=function(v,av,b,e,L,o,a,A,aW,u,b6)
return function(z,l)
local g,h=e.of(z),e.DO[l]if not g or not h or g.m=='gone'or u()-(g.d or-99)<14 then return false end
local au=h[6]or h[5];if l==2 then au=h[5]end
if(l==2 or l==5)and au and not au(g)then a.err=b(false,'Not possible now.');return false end
local n=h[2](z)
if aW(z,n)or not a.Week.spend(90)then return false end
return v.tx(function()g.d=u();av.payFrom(z,n)local s,ce;if A(100)<=h[3](z,g)then s,ce=h[4](z,g)else s,ce=h[5](z,g)end
e.say=L.say(s,b6(z))..(ce or'');a.log(b(false,'The rival'),o(h[1])..'. '..e.say)
return true
end)end
end,
[22]=function(v,av,b,e,X,F,L,a,A,dp,aW,u,b6)
return function(z,n)local g,f=e.of(z),a.person
if not g or g.m=='gone'or u()-(g.d or-99)<14 then return false end
if n<=0 or aW(z,n)or not a.Week.spend(60)then return false end
return v.tx(function()g.d=u();local i=n/e.ask(z);local w=b6(z)if g.foe then e.say=L.say(F('«Вам? Лучше сожгу», {сказал|сказала} {n} и {достал|достала} спички. Спички отсырели.','"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'),w);return true end
if i>=1 then
av.payFrom(z,n);dp(z,g,130+A(80));X.addFame(z.cid,4)e.say=L.say(F('{n} {поставил|поставила} подпись и {унёс|унесла} кота. Улица ваша: года на три, пока не придёт кто-то новый.','{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'),w)
a.Past.add(b(false,'Bought out a rival: ')..g.n..', '..a.dollars(n)..'.')elseif i>=0.75 then e.say=L.say(F('{n} долго смотрит на цифру. «Ещё немного, и я начну собирать вещи».','{n} looks at the figure for a long time. "A little more and I shall start packing."'),w)
elseif i>=0.4 then e.say=L.say(F('«Это за витрину? Витрина продаётся отдельно».','"Is that for the window? The window is sold separately."'),w)else g.k=(g.k or 0)-1;e.say=L.say(F('{n} смеётся так, что приходит кот посмотреть.','{n} laughs so hard that the cat comes to see.'),w)end
a.log(b(false,'The rival'),a.dollars(n)..'. '..e.say)return true
end)end
end,
[23]=function(av,b,e,o,c7,a,M,x,B,u,K,aR,d4)
return function()local z=av.firms[M(av.selIdx,1,B(1,#av.firms))];local g=e.of(z)if not z then a.screen='business';return end
a.header(b(false,'The rival'),z.name)
if not g or g.m=='gone'then a.wrap(g and b(false,'The street is yours. Prices may stay higher, but an empty place does not stay empty for long.')or b(false,'You are alone here for now. For how long?'),84,444,27);if e.say then a.wrap(e.say,200,444,24,6)end;a.bottom(function()e.say=nil;a.screen='business'end);return end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=g.n,cid=z.cid,fem=g.f})a.bold(136,74,g.n,330,22);a.text(136,102,(g.foe and b(false,'your enemy')or o(c7[g.t]))..', '..d4(g),332,17)a.text(136,128,g.m=='war'and b(false,'A price war is on')or g.m=='pact'and b(false,'A secret price agreement')or b(false,'Trading as usual'),332,17)
a.text(136,152,b(false,'Your share of the market ')..K(g.sh)..'%',332,18)a.box(136,176,330,14);a.ink(138,178,x(326*g.sh/100),10)local di,dH=e.mult(z)local c=a.wrap(e.say or b(false,'Buyers: ')..K(di*100)..b(false,'% of a full house, the price ')..K(dH*100)..b(false,'%. The share follows the state of the place, the price, the manager and the rival\'s strength.'),202,444,22,4)+6
c=B(c,296)local U=14-(u()-(g.d or-99))if U>0 then a.wrap(b(false,'Your next move in days: ')..U,c,444,23);a.bottom(function()e.say=nil;a.screen='business'end);return end
for l,h in ipairs(e.DO)do
local n,J=h[2](z),h[3](z,g)
a.btn(8,c,464,48,'',function()e.act(z,l)end)a.bold(18,c+4,o(h[1]),440,18);a.text(18,c+25,(n>0 and a.dollars(n)or b(false,'no money'))..' · '..(J>=100 and b(false,'for sure')or b(false,'odds ')..J..'%')..b(false,' · 1.5 hours'),440,16);c=c+53
end
e.sum=e.sum or aR(e.turn(z)*2)a.text(16,c+2,b(false,'Buy the rival out. Your price: ')..a.dollars(e.sum),448,17);c=c+26
local O=aR(e.turn(z)*0.5)a.btn(8,c,110,44,'-'..a.money(O),function()e.sum=B(5,e.sum-O)end);a.btn(124,c,110,44,'+'..a.money(O),function()e.sum=e.sum+O end)
a.btn(240,c,232,44,b(false,'Offer'),function()e.bid(z,e.sum)end)a.bottom(function()e.say=nil;a.screen='business'end)end
end,
[24]=function(v,b,e,X,a,m,M,x,ao,am,aI,ai)
return function()local f,r=a.person,m.S(a.hero);local s=r and m.Cities()[r]if not s or s.ghost or(s.class or 1)<3 then a.err=b(false,'A bank needs a big town: in a village money lives in a boot.');return false end
if f.traits and f.traits.record then a.err=b(false,'No charter with a criminal record. Robbing one, they say, is easier.');return false end
if aI(e.BANK)then return false end
return v.tx(function()
am(e.BANK);e.s.b={c=r,cap=e.BANK-e.CHARTER,dep=0,lv=2,tr=M(42+x(X.getFame(r)/4),20,65),own=0,w=0,y=a.year}ao(b(false,'The bank'),ai(r)..b(false,': the doors are open. The first customer brought a coin and asked to see where it would lie.'))
if a.Past then a.Past.add(b(false,'Opened a bank of one\'s own in ')..ai(r)..'.')end
return true
end)end
end,
[25]=function(b,aw,e,X,a,ao,B,I,am,K,aR,ai)
return function(aK)local p,f=e.s.b,a.person;if not p then return 0 end
local b8=K((p.own or 0)+p.dep*0.04);local ak=I(f.cash,b8);am(ak)X.addFame(p.c,-35);if e.s.p then e.s.p.cr=B(5,e.s.p.cr-15)end
if(p.own or 0)>0 or p.lv==3 or ak<b8 then aw.openCase(p.c,b(false,'The fall of a bank'),aR(B(500,(b8-ak)*0.2)),30+((p.own or 0)>p.cap*0.3 and 60 or 0),7)end
if a.Past then a.Past.add(b(false,'The bank failed in ')..ai(p.c)..'.')end
ao(b(false,'The bank'),ai(p.c)..': '..aK);e.s.b=nil
return ak
end
end,
[26]=function(b,bK,e,L,a,M,A,bY,ao,B,K,bn)
return function(p,ae)local j,h=bY(p.c),bK[p.lv]local cB=e.loans(p)local aC=e.depTarget(p);p.dep=B(0,K(p.dep+(aC-p.dep)*(aC>p.dep and 0.06 or 0.14)))
local ak=cB*h[3]/52-p.dep*0.045/52-35-(p.cap+p.dep)*0.011/52
local a0=A(8)==1 and cB*A(9)/1000*h[4]*(j=='decline'and 3 or j=='boom'and 0.5 or 1)or 0
if a0>p.cap*0.02 then ao(b(false,'The bank'),b(false,'A debtor has gone abroad in his slippers. Written off: ')..a.dollars(K(a0))..'.')end
p.w=bn(K(ak-a0));p.cap=K(p.cap+p.w)local cG=(p.own or 0)/B(1,p.cap)p.tr=M(p.tr+(p.w>=0 and 0.25 or-0.5)+({0.15,0,-0.14})[p.lv]-(cG>0.25 and 0.5 or 0)-(j=='decline'and 0.3 or 0)+(60-p.tr)*0.004,2,95)if ae then ae.bizProfit=(ae.bizProfit or 0)+p.w end
if p.cap<B(2000,p.dep*0.03)then e.ruin(b(false,'its own money ran out, and so did the other people\'s.'));if ae then ae.stopReason=b(false,'Your bank has failed')end;return end
local k=h[5]*(j=='decline'and 3 or 1)*(p.tr<35 and 3 or p.tr>70 and 0.6 or 1)*(cG>0.4 and 2.5 or 1)
if p.dep>p.cap and A(10000)<=k and not L.q[1]then
e.run(p);if ae then ae.stopReason=b(false,'There is a queue round the corner at your bank')end
end
end
end,
[27]=function(b,e,a,M,B,am)
return function(p,n)local af=e.vault(p);local bh=B(0,n-af)if bh>a.person.cash then local ak=e.ruin(b(false,'the till was empty on Thursday, by lunch.'));return b(false,'The money lasted until the forty-third in the queue. The forty-fourth fetched the prosecutor. The bank is no more; you paid ')..a.dollars(ak)..'.'end
am(bh);p.cap=p.cap+bh;p.dep=B(0,p.dep-n);p.tr=M(p.tr+14,0,95)return b(false,'Everybody was paid to the last cent. By evening half of them were back with the same money and guilty faces.')..(bh>0 and b(false,' You added of your own ')..a.dollars(bh)..'.'or'')
end
end,
[28]=function(v,b,e,a,I,aI)
return function(n)local p,f=e.s.b,a.person;if not p then return false end
if n>0 then
if n>e.vault(p)*0.7 then a.err=b(false,'The vault does not hold so much: the rest is lent out.');return false end
if(p.own or 0)+n>p.cap then a.err=b(false,'The cashier turned pale and hid the key. He gives no more than your own capital.');return false end
else n=-I(-n,p.own or 0);if n==0 or aI(-n)then return false end end
return v.tx(function()f.cash=f.cash+n;p.own=(p.own or 0)+n;return true end)end
end,
[29]=function(e,a,m,u,dJ,K)
return function()local r=m.S(a.hero);if not r or m.Cities()[r].ghost then return{}end
local G=e.cache;if G and G.c==r and G.d==u()and G.n==#e.s.r then return G.l end
local H,bD={},{[r]=true}for T,g in ipairs(e.s.r)do if g.a==r then bD[g.b]=true elseif g.b==r then bD[g.a]=true end end
for T=1,5 do
local a6=m.roadPath(m.cityHex(r),function(l)local i=m.S(l);return i and not bD[i]and not m.Cities()[i].ghost end)if not a6 then break end
local aC=m.S(a6[1]);bD[aC]=true
local q,c=m.Cities()[r],m.Cities()[aC]local bm=q.railNet and q.railNet==c.railNet and q.station and c.station or false
if#a6<=16 then H[#H+1]={b=aC,path=a6,old=bm,cost=K(dJ(r,aC,a6)*(bm and 1.15 or 1)),full=e.railFull(r,aC,#a6-1)}end
if a.pause then a.pause()end
end
e.cache={c=r,d=u(),n=#e.s.r,l=H}return H
end
end,
[30]=function(v,b,e,a,m,ao,am,K,aI,aR)
return function(i)local d,r=e.s,m.S(a.hero)if#d.r>=4 then a.err=b(false,'Four railways and only one of you. The minister will not sign a fifth.');return false end
local bf=i.old and i.cost or aR(i.cost*0.2);if aI(bf)then return false end
return v.tx(function()am(bf);local g={id=d.n,a=r,b=i.b,path=i.path,cost=i.cost,full=K(i.full),p=i.old and 100 or 0,paid=bf,q=i.old and 7 or 10,fare=0,w=0,y=a.year,weeks=10+4*(#i.path-1)}
d.n=d.n+1;d.r[#d.r+1]=g;e.cache=nil
ao(b(false,'The railway'),e.line(g)..(i.old and b(false,': the line is yours, with the buffet and the whistle.')or b(false,': the first rail lay straight. The second argued a little.')))
if a.Past then a.Past.add((i.old and b(false,'Bought a railway: ')or b(false,'Began a railway: '))..e.line(g)..'.')end
return true
end)end
end,
[31]=function(aX,b,e,X,L,m,A,ao,B,I,u,am,K,bn)
return function(g,f,ae)
if g.p<100 then
if g.stop and g.stop>u()then return end
local n=K(g.cost*0.8/g.weeks)if f.cash<n then if not g.dry then ao(b(false,'The railway'),e.line(g)..b(false,': there is no money for the workers, the building has stopped.'))end;g.dry=true;return end
g.dry=nil;am(n);g.paid=g.paid+n;g.p=I(100,g.p+100/g.weeks)if ae then ae.bizProfit=(ae.bizProfit or 0)-n end
if g.p>=99.5 then g.p=100;m.layRail(g.path);X.addFame(g.a,20);X.addFame(g.b,20);aX.refresh()if not L.push('mg_open',{c=g.b,id=g.id,m=e.line(g)})then ao(b(false,'The railway'),e.line(g)..b(false,': the line is open.'))end
if ae then ae.stopReason=b(false,'Your railway is open')end end
return
end
local ak,al=e.take(g)if g.stop and g.stop>u()then ak=0 else g.stop=nil end
ak=ak*(88+A(24))/100*(g.ex and 1.3 or 1);if g.ex then g.ex=g.ex-1;if g.ex<=0 then g.ex=nil end end
g.w=bn(K(ak-al));if g.w>=0 then f.cash=f.cash+g.w else am(-g.w)end
if ae then ae.bizProfit=(ae.bizProfit or 0)+g.w end
if A(16)==1 then g.q=B(1,g.q-1)end
if g.q<=6 and A(1000)<=(7-g.q)*7 and not L.q[1]then L.push('mg_crash',{c=g.a,id=g.id,m=e.line(g)});g.stop=u()+21;if ae then ae.stopReason=b(false,'A crash on your railway')end end
end
end,
[32]=function(e,X,L,M,A,bY,x,B,u,am,K,bn)
return function(i,f,ae)
i.reach=K(e.readers(i.c))local aC=e.paperTarget(i);i.circ=B(200,K(i.circ+(aC-i.circ)*(aC>i.circ and 0.045 or 0.09)+i.circ*(A(7)-4)/200))i.cr=M(i.cr+(i.tone==1 and(82-i.cr)*0.012 or i.tone==2 and(22-i.cr)*0.016 or(34-i.cr)*0.014),3,97)
local j=bY(i.c);local aZ=j=='decline'and 0.72 or j=='boom'and 1.2 or 1
local ak=i.circ*0.042*aZ*(({0.97,1.1,1})[i.tone])+(i.tone==3 and 70 or 0)i.w=bn(K(ak-185-i.circ*0.0135));if i.w>=0 then f.cash=f.cash+i.w else am(-i.w)end
if ae then ae.bizProfit=(ae.bizProfit or 0)+i.w end
if x(u()/7)%8==0 then local n=i.cr>=60 and 2 or i.cr<25 and-1 or 1;for G in pairs(X.fame)do if n<0 or X.getFame(G)<60 then X.addFame(G,n)end end end
if A(1000)<=(i.tone==2 and 14 or i.tone==1 and 4 or 2)and not L.q[1]then e.suit(i)end
end
end,
[33]=function(v,b,e,a,m,ao,am,K,aI,ai)
return function()local r=m.S(a.hero);local s=r and m.Cities()[r]if not s or s.ghost or(s.class or 1)<2 then a.err=b(false,'Everybody here knows all the news already, and sooner.');return false end
if aI(e.PAPER)then return false end
return v.tx(function()am(e.PAPER);local cJ=K(e.readers(r));e.s.p={c=r,reach=cJ,circ=K(cJ*0.16),cr=50,tone=1,w=0,d=-99,y=a.year}ao(b(false,'The newspaper'),b(false,'The first issue came out with a misprint in its own name. Collectors bought it up.'))
if a.Past then a.Past.add(b(false,'Founded a great newspaper in ')..ai(r)..'.')end;return true
end)end
end,
[34]=function(v,b,e,a,ao)
return function(aJ,_)
local d,f,n=e.s,a.person,0
if aJ=='b'and d.b then n=e.bankValue(d.b)elseif aJ=='p'and d.p then n=e.paperValue(d.p)elseif aJ=='r'then local g=e.find(_);if not g then return false end;n=e.railValue(g)else return false end
return v.tx(function()f.cash=f.cash+n;if aJ=='b'then d.b=nil elseif aJ=='p'then d.p=nil else local g,k=e.find(_);if g.p>=100 then d.old=d.old or{};d.old[#d.old+1]=g.path end;table.remove(d.r,k)end
e.cache=nil;ao(b(false,'Big stakes'),b(false,'Sold for ')..a.dollars(n)..'.');return true
end)end
end,
[35]=function(b,e,a,x,u,ai)
return function()local d,f=e.s,a.person
a.header(b(false,'Big stakes'),b(false,'in your wallet ')..a.money(f.cash))local c=a.wrap(b(false,'Here one may become the first person in the land, or be left with one shoe.'),76,444,23)+8
local function bU(s,q,bg)a.card(8,c,464,74,bg);a.bold(20,c+8,s,430,20);a.text(20,c+40,q,430,17);c=c+80 end
local p,i=d.b,d.p
bU(b(false,'The bank')..(p and' · '..ai(p.c)or''),p and b(false,'capital ')..a.money(p.cap)..b(false,' · deposits ')..a.money(p.dep)..b(false,' · week ')..a.money(p.w)or b(false,'from ')..a.dollars(e.BANK)..b(false,' · other people\'s money and nerves'),function()a.screen='mg_bank'end)
bU(b(false,'The newspaper')..(i and' · '..ai(i.c)or''),i and b(false,'circulation ')..a.num(i.circ)..b(false,' · week ')..a.money(i.w)or a.dollars(e.PAPER)..b(false,' · little money, a lot of power'),function()e.say=nil;a.screen='mg_paper'end)
for T,g in ipairs(d.r)do bU(e.line(g),g.p<100 and b(false,'being built, ready ')..x(g.p)..'%'..(g.dry and b(false,' · no money')or'')or g.stop and g.stop>u()and b(false,'the trains stand still')or b(false,'track ')..g.q..b(false,'/10 · week ')..a.money(g.w),function()e.id=g.id;a.screen='mg_line'end)end
if#d.r<4 then a.btn(8,c+2,464,54,b(false,'Lay or buy a railway'),function()a.screen='mg_rails'end)end
a.bottom(a.go('deals'))end
end,
[36]=function(v,b,bK,e,o,a,ay,be,ai)
return function()local p,f=e.s.b,a.person
a.header(b(false,'The bank'),p and ai(p.c)or b(false,'it takes money and a name'))
if not p then
local c=a.wrap(b(false,'People bring money and you lend it out at a higher price. While they trust you there is no better business. When they stop, they all come on the same day.'),84,444,26)+12
c=a.wrap(b(false,'The more greedily you lend, the bigger the profit and the less is left in the vault.'),c,444,26)+16
a.btn(8,c,464,60,b(false,'Open a bank · ')..a.dollars(e.BANK),ay(b(false,'Open a bank?'),b(false,'Of this ')..a.dollars(e.CHARTER)..b(false,' goes on the building, the seals and the chandelier. The rest becomes the capital.'),e.openBank,b(false,'Open')))
a.bottom(a.go('mogul'));return
end
local c=78
local function Y(w,af)a.text(16,c,w,270,18);a.bold(290,c,af,176,18);c=c+27 end
Y(b(false,'Your capital'),a.dollars(p.cap));Y(b(false,'People\'s deposits'),a.dollars(p.dep));Y(b(false,'Lent out'),a.dollars(e.loans(p)));Y(b(false,'In the vault'),a.dollars(e.vault(p)));Y(b(false,'Profit last week'),a.dollars(p.w))
be(c,b(false,'Trust'),p.tr,100);c=c+32
a.text(16,c,b(false,'How to lend:'),440,18);c=c+26
for k=1,3 do local q=8+(k-1)*157;a.btn(q,c,150,48,o(bK[k][1]),function()v.tx(function()p.lv=k;return true end)end);if p.lv==k then a.box(q+3,c+3,144,42);a.box(q+4,c+4,142,40)end end
c=c+56
local O=p.cap>=400000 and 100000 or p.cap>=150000 and 25000 or 10000
a.btn(8,c,228,48,b(false,'Put in ')..a.money(O),function()e.move(O)end);a.btn(244,c,228,48,b(false,'Take out ')..a.money(O),function()e.move(-O)end);c=c+56
c=a.wrap((p.own or 0)>0 and b(false,'You have taken of other people\'s money ')..a.dollars(p.own)..b(false,'. Only you and the cashier know.')or b(false,'One can also take from the vault without papers. If the bank fails, you answer for all of it.'),c,444,21,2)+6
a.btn(8,c,228,48,b(false,'From the vault ')..a.money(O),function()e.borrow(O)end);a.btn(244,c,228,48,b(false,'Give back'),function()e.borrow(-O)end);c=c+56
if c<=644 then a.btn(8,c,464,48,b(false,'Sell the bank · ')..a.dollars(e.bankValue(p)),ay(b(false,'Sell the bank?'),b(false,'The depositors will sigh with relief. Perhaps you will too.'),function()e.sell('b');a.screen='mogul'end,b(false,'Sell')))end
a.bottom(a.go('mogul'))end
end,
[37]=function(b,e,a,m,ay,B,aR,ai)
return function()local r=m.S(a.hero)a.header(b(false,'The railway'),r and not m.Cities()[r].ghost and b(false,'from ')..ai(r)or'')local H=e.routes()if not H[1]then a.wrap(b(false,'From here the rails have nowhere to go: you need a living town with a road to its neighbours.'),90,444,26);a.bottom(a.go('mogul'));return end
local c=a.wrap(b(false,'The rails follow the road. The work takes weeks and eats money every week. The engineer guesses the income, and he is an optimist.'),78,444,22)+8
for T,i in ipairs(H)do
a.card(8,c,464,84,ay((i.old and b(false,'Buy the line: ')or b(false,'Build a line: '))..ai(i.b)..'?',i.old and b(false,'A working line, track 7 of 10. The whole sum at once: ')..a.dollars(i.cost)..'.'or b(false,'One fifth now, the rest week by week. If the money runs out, the work stops. In all ')..a.dollars(i.cost)..'.',function()if e.lay(i)then a.screen='mogul'end end,i.old and b(false,'Buy')or b(false,'Build')))
a.bold(20,c+8,ai(i.b)..' · '..a.money(i.cost),430,20)local g={a=r,b=i.b,full=i.full,cost=i.cost,q=10,fare=0};local w,J=e.take(g)a.text(20,c+34,(i.old and b(false,'buy a working line')or b(false,'new, weeks ').. 10+4*(#i.path-1))..b(false,' · sections ')..#i.path-1,430,17)
a.text(20,c+57,b(false,'the engineer promises a week ')..a.money(aR(B(0,w-J)*1.12))..b(false,' before tax'),430,17);c=c+90
end
a.bottom(a.go('mogul'))end
end,
[38]=function(v,c_,b,e,o,a,ay,be,x,u,am,K,aI)
return function()local g=e.find(e.id);if not g then a.screen='mogul';return end
a.header(b(false,'The railway'),e.line(g))local c=82
local function Y(w,af)a.text(16,c,w,270,18);a.bold(290,c,af,176,18);c=c+29 end
Y(b(false,'Put in'),a.dollars(g.paid or g.cost))if g.p<100 then
Y(b(false,'Building, a week'),a.dollars(K(g.cost*0.8/g.weeks)));be(c,b(false,'Ready'),g.p,100,x(g.p)..'%');c=c+36
c=a.wrap(g.dry and b(false,'There is no money. The workers sit on the sleepers and play dominoes.')or g.stop and g.stop>u()and b(false,'The work stands still for days: ')..g.stop-u()or b(false,'The rails go on. The money leaves your wallet by itself.'),c,444,25)+12
else
Y(b(false,'Profit last week'),a.dollars(g.w));Y(b(false,'State of the track'),g.q..'/10')if g.stop and g.stop>u()then Y(b(false,'Trains stand still, days'),tostring(g.stop-u()))end
c=a.wrap(g.q<=6 and b(false,'The rails are old. This is how crashes happen.')or b(false,'The track holds. An old track is dangerous: repair it in time.'),c,444,23)+8
a.text(16,c,b(false,'Tickets:'),440,18);c=c+26
for k=-1,1 do local q=8+(k+1)*157;a.btn(q,c,150,48,o(c_[k][1]),function()v.tx(function()g.fare=k;return true end)end);if(g.fare or 0)==k then a.box(q+3,c+3,144,42);a.box(q+4,c+4,142,40)end end
c=c+60
if g.q<10 then a.btn(8,c,464,52,b(false,'Relay the track · ')..a.dollars(e.railFix(g)),function()local n=e.railFix(g);if not aI(n)then v.tx(function()am(n);g.q=10;return true end)end end);c=c+60 end
end
a.btn(8,c,464,52,(g.p<100 and b(false,'Give up and sell · ')or b(false,'Sell the line · '))..a.dollars(e.railValue(g)),ay(b(false,'Sell?'),e.line(g)..b(false,'. You will get ')..a.dollars(e.railValue(g))..'.',function()e.sell('r',g.id);a.screen='mogul'end,b(false,'Sell')))
a.bottom(a.go('mogul'))end
end,
[39]=function(v,b,e,o,c8,a,ay,be,B,u,ai)
return function()local i=e.s.p
a.header(b(false,'The newspaper'),i and ai(i.c)or b(false,'the fourth estate at your expense'))if not i then
local c=a.wrap(b(false,'A great newspaper for the whole country. It brings little money, but it makes mayors, sinks rivals and shields your bank. And any word may land you in court.'),84,444,26)+16
a.btn(8,c,464,60,b(false,'Found a newspaper · ')..a.dollars(e.PAPER),ay(b(false,'Found a newspaper?'),b(false,'Presses, paper and an editor who never sleeps. The first months will lose money.'),e.openPaper,b(false,'Found')))
a.bottom(a.go('mogul'));return
end
a.text(16,76,b(false,'Circulation ')..a.num(i.circ)..b(false,' · last week ')..a.dollars(i.w),448,19)be(104,b(false,'Credit'),i.cr,100)for k=1,3 do local q=8+(k-1)*157;a.btn(q,136,150,46,o(c8[k][1]),function()v.tx(function()i.tone=k;return true end)end);if i.tone==k then a.box(q+3,139,144,40);a.box(q+4,140,142,38)end end
local c=a.wrap(e.say or i.tone==1 and b(false,'An honest paper is trusted more and more, and read too. But not at once.')or i.tone==2 and b(false,'Shouting sells at once, while trust melts. And the court calls more often.')or b(false,'The authorities are pleased and pay a little extra. The reader yawns.'),192,444,22,4)+6
c=B(c,262)local U=14-(u()-(i.d or-99))if U>0 then a.text(16,c,b(false,'The next campaign in days: ')..U,448,19);c=c+36
else for l,h in ipairs(e.DO)do
local d5=not h[5]or h[5]()a.btn(8,c,464,50,'',function()e.act(l)end);a.bold(18,c+5,o(h[1]),440,18);a.text(18,c+27,d5 and b(false,'2 hours · odds ')..h[2](i)..'%'or o(h[6]),440,16);c=c+56
end end
a.btn(8,c+4,464,48,b(false,'Sell the newspaper · ')..a.dollars(e.paperValue(i)),ay(b(false,'Sell the newspaper?'),b(false,'The new owner already knows what to write about the old one.'),function()e.sell('p');a.screen='mogul'end,b(false,'Sell')))
a.bottom(function()e.say=nil;a.screen='mogul'end)end
end,
[40]=function(v,b,aw,aa,a,m,Q,aW,u)
return function(l)local h,j,f=aa.DO[l],aa.e,a.person
if not h or not aa.ready()or l==6 and not j.me then return false end
if(aw.prisonDays or 0)>0 then a.err=b(false,'From here you can only wait for a visit.');return false end
if h[2]and not Q()then a.err=b(false,'You have to be there: ')..m.title(m.Cities()[j.c])..'.';return false end
local n=h[3]and h[3]()or 0
if aW(f,n)then return false end
return v.tx(function()local d,aK=h[4](f,j,n)if not d then a.err=aK;return false end
if not a.Week.spend(120)then return false end
f.cash=f.cash-n;j.did=u();aa.say=d
a.log(b(false,'A friend'),aa.name(l)..'. '..d);return true
end)end
end,
[41]=function(b,aa,a,m,x,Q,du,B,bk,u)
return function()local j=aa.e;if not j then a.screen='deals';return end
a.header(b(false,'Friend'),bk(j))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=j.n,cid=j.c,fem=j.f,age=(j.end_ or a.year)-j.by},j.cl>=70 and 1 or j.cl<25 and 2 or nil)a.bold(136,74,j.n,330,22)
local by=aa.title(j):gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper)a.wrapAt(by..', '..(j.end_ or a.year)-j.by..b(false,' y'),136,102,330,21,1)a.text(136,126,b(false,'Lives in ')..m.title(m.Cities()[j.c])..(j.wed and b(false,' · married in ')..j.wed or''),332,17)
a.text(136,150,b(false,'Friendship ')..j.cl..'/100',190,18);a.box(136,174,314,12);a.ink(136,174,x(j.cl*3.14),12)local c=204
if aa.say then c=a.wrap(aa.say,c,444,23,4)+6
else for k=#j.hist,B(1,#j.hist-3),-1 do a.bold(16,c,tostring(j.hist[k][1]),56,17);a.text(78,c,j.hist[k][2],384,17);c=c+23 end end
c=B(c+6,306)local function bS()aa.say=nil;a.screen='deals'end
if j.st then a.wrap(j.st=='dead'and b(false,'Your friend is gone. The stories remain, and now you are the one to tell them.')or b(false,'You have not met for a long time. Perhaps a postcard will come yet.'),c,444,25);a.bottom(bS);return end
if j.me or j.owe then a.text(16,c,j.me and b(false,'You owe ')..a.dollars(j.me)or b(false,'You are owed ')..a.dollars(j.owe),448,18);c=c+26 end
if not aa.ready()then a.text(16,c,b(false,'You will meet again in days: ').. 14-u()+j.did,448,18);a.bottom(bS);return end
for l,h in ipairs(aa.DO)do if l<6 or j.me then
local d=h[2]and not Q()and b(false,'only in person')or l==4 and b(false,'can give ')..a.dollars(du())..b(false,' for a year')or h[3]and a.dollars(h[3]())or b(false,'2 hours')if h[2]and not Q()then a.card(8,c,464,50)else a.btn(8,c,464,50,'',function()aa.doit(l)end)end
a.bold(18,c+5,aa.name(l),444,18);a.text(18,c+27,d,444,16);c=c+55
end end
a.bottom(bS)end
end,
[42]=function(b,e,a)
return function()a.header(b(false,'Character'),b(false,'what life has made of you'))
local H=e.lines()local c=a.wrap(H[1]and b(false,'Traits come by themselves, out of what you have lived. One person has room for five.')or b(false,'So far you are a blank sheet. Years of poverty, roads, prison, kindness and other people\'s purses will leave their mark.'),84,444,24)+12
for T,i in ipairs(H)do
a.card(8,c,464,92);a.bold(20,c+8,i[1],350,21);a.text(400,c+10,tostring(i[3]),60,17);a.wrapAt(i[2],20,c+38,436,21,2);c=c+98
end
a.bottom(a.go('self'))end
end,
[43]=function(aD,ac,b,c4,o,a,c9,da,x,B,I)
return function()local d,f=aD.s,a.person
local dV=a.Family.surname(f.name,false)a.header(b(false,'The house of ')..dV,b(false,'generation ')..#d.heads+1)a.text(16,78,b(false,'Honour of the name ')..d.hon,230,18);a.box(250,82,214,12);local V=x(da(d.hon)*1.07);a.ink(d.hon>=0 and 357 or 357-V,82,B(1,V),12)
local c=106
if d.relic then a.text(16,c,b(false,'From the drawer: ')..o(c4[d.relic][1]),448,18);c=c+26 end
if d.will then c=a.wrap(o(c9[d.will.k])..(d.will.k=='rich'and a.dollars(d.will.n)or'')..b(false,', by ')..d.will.by..b(false,''),c,444,23,2)+4 end
local H=d.heads
local w,p=a.pager(644,#H,4)for l=w,p do
local i=H[#H+1-l]a.card(8,c,464,112);a.box(16,c+6,92,100);a.Face.who(18,c+8,0.8,{name=i.n,cid=1,fem=i.f,age=I(70,i.d-i.b)})a.bold(122,c+10,i.n,340,20);a.text(122,c+38,i.b..'–'..i.d..' · '..o(ac[i.k]or ac.plain),340,18)
if i.w then a.wrapAt('«'..i.w..'»',122,c+64,336,20,2)end
c=c+120
end
a.bottom(a.go('self'))end
end,
[44]=function(v,bc,b,aw,e,o,a,m,A,I,u)
return function()local d,f=e.s,a.person
if not d.k or d.fin or d.n>=3 or u()-(d.did or-99)<28 then return false end
if(aw.prisonDays or 0)>0 or not m.S(a.hero)then a.err=b(false,'You need to be in a town for this.');return false end
if not a.Week.spend(120)then return false end
return v.tx(function()d.did=u()if bc.try(d.k=='med'and 5 or d.k=='doc'and 4 or 6,10)then d.q=I(100,d.q+8);d.next=I(d.next,u()+10+A(20));e.say=b(false,'You found a thread. Something will come up within days.')else d.next=d.next-40;e.say=o(({{false,'They smiled and said nothing. People smile like that when they know.'},{false,'Half a day of talks; one was useful, and it was about the weather.'},{false,'Nothing. But now they look at you with interest too.'}})[A(3)])end
return true
end)end
end,
[45]=function(cX,b,W,e,L,o,a,x,I,u)
return function()local d=e.s;if not d.k then a.screen='deals';return end
local i=W[d.k]a.header(b(false,'A secret'),o(i[1]))local c=a.wrap(o(i[2]),84,444,27)+14
a.text(16,c,b(false,'Clues found: ')..I(3,d.n)..b(false,' of 3'),448,19);c=c+30
a.text(16,c,b(false,'Understood'),180,19);a.box(200,c+5,264,13);a.ink(202,c+7,x(260*(d.q or 0)/100),9);c=c+40
for l=1,I(3,d.n)do a.ink(18,c+8,7,7);c=a.wrapAt(o(L.defs['sq_'..d.k..l].t),38,c,420,24,1)+6 end
if d.fin then a.wrap(o(cX[d.fin]),c+8,444,26)
else
if e.say then c=a.wrap(e.say,c+8,444,24,4)+8 end
local U=28-(u()-(d.did or-99))if d.n<3 then if U>0 then a.text(16,c+8,b(false,'You can search again in days: ')..U,448,18)else a.btn(8,c+8,464,58,o(i[3])..b(false,' · 2 hours'),function()e.search()end)end
else a.wrap(b(false,'One last step is left. It will come by itself.'),c+8,444,25)end
end
a.bottom(function()e.say=nil;a.screen='self'end)end
end,
[46]=function(a)
return function(V)local f=a.person
if V.k=='rich'then return f.cash>=3000 or#a.Items.allProps()>0 and f.cash>=800 or(a.Mogul and a.Mogul.worth()or 0)>3000
elseif V.k=='love'then return a.Family.p and a.Family.p.st>=2 or#a.Family.kids>0 or a.Pal and a.Pal.alive()and a.Pal.e.cl>=40
elseif V.k=='road'then return#a.Know.visitedCityIds()>=8 end
return not(f.traits and f.traits.record)and not a.Temper.has('hard')and(a.Street and a.Street.get().jobs or 0)<5
end
end,
[47]=function(b,e,X,bM,o,a,m,M,ad,A,x,ar)
return function(cN)local d,h,f=e.s,ad(),a.person;if not h then return''end
local i=d.q+A(17)-9
d.fin=i>=80 and 3 or i>=48 and 2 or 1
local aq=({4,18,40})[d.fin]for G,s in ipairs(m.Cities())do if not s.ghost and s.country==m.C(a.hero)then X.addFame(G,cN==1 and x(aq/4)or G==m.S(a.hero)and aq or x(aq/2))end end
d.inc=({1,10,35})[d.fin]+x(ar(h)/8)*d.fin;d.left=({40,250,700})[d.fin]
f.mood=M((f.mood or 60)+({-8,15,35})[d.fin],0,100);if a.Odds then a.Odds.xp(({20,50,90})[d.fin])end
if a.Clan and d.fin>=2 then a.Clan.s.m.opus=o(h.t)end
a.Past.add((d.fin==3 and b(false,'A life\'s work, a triumph: ')or d.fin==2 and b(false,'A life\'s work completed: ')or b(false,'A life\'s work, a modest one: '))..o(h.t)..'.',true)
return o(bM[h.id][d.fin])..(cN==1 and b(false,' They are still looking for the author. You are looking along with everybody.')or'')end
end,
[48]=function(v,b,W,e,bd,o,a,x,u,ar)
return function(l)local h=W[l];if e.s.k and not e.s.fin then return false end
if ar(h)<bd then a.err=b(false,'Learn the craft first. You need ')..bd..b(false,' of 100, you have ')..ar(h)..'.';return false end
return v.tx(function()local bm=e.s;e.s={k=l,st=1,pr=0,q=38+x(ar(h)/8),since=u(),inc=bm.inc,left=bm.left};a.log(b(false,'A life\'s work'),o(h.t)..'. '..o(h.s[1])..'.');a.Past.add(b(false,'A life\'s work begun: ')..o(h.t)..'.');return true end)
end
end,
[49]=function(v,bc,b,aw,e,a,ad,A,x,I,u,dI,cb,ar,a9)
return function(bw)local d,h,f=e.s,ad(),a.person
if not cb()or(aw.prisonDays or 0)>0 then return false end
if bw==3 then
local n=e.fee();if bc.need(f,n)or not a.Week.spend(60)then return false end
return v.tx(function()f.cash=f.cash-n;d.did=u();local i=d.q;e.say=(i>=70 and b(false,'The expert was silent for five minutes and asked for water. ')or i>=48 and b(false,'The expert said: "It lives." And showed where it hurts. ')or b(false,'The expert praised the weather. Then honestly said the rest. '))..b(false,'You mended what you could. The quality now is ')..I(100,i+4)..'/100.';dI(4);return true end)
end
if f.energy<20 then a.err=b(false,'You need at least 20 energy.');return false end
if not a.Week.spend(bw==1 and 180 or 120)then return false end
return v.tx(function()f.energy=f.energy-(bw==1 and 12 or 14);local bE=ar(h)if bw==1 then local cv=A(100)<=35+x(bE/2)+a.Odds.s(6)*2;a9(5+x(bE/34),cv and 2 or 0);e.say=cv and b(false,'Today everything fell into place by itself. One writes such days down.')or b(false,'Slow. But there will be nothing to redo.')
else local a0=A(100)<=62-x(bE/3);a9(10+x(bE/25),a0 and-2 or 0);e.say=a0 and b(false,'Fast. At one point you closed your eyes.')or b(false,'Fast, and it hardly shows.')end
return true
end)
end
end,
[50]=function(E,b,W,e,bd,o,a,ar)
return function()a.header(b(false,'A life\'s work'),b(false,'one, but your own'))local c=a.wrap(b(false,'Five steps, several years, your own hands. You need 35 of 100 in the craft. The thing will remain when you are gone.'),76,444,22)+8
for l,h in ipairs(W)do
local n=ar(h)if n>=bd then a.btn(8,c,464,84,'',function()a.confirm(o(h.t)..'?',o(h.x),function()e.start(l)end,b(false,'Begin'))end)else a.card(8,c,464,84)end
a.bold(18,c+4,o(h.t),444,19);a.wrapAt(o(h.x),18,c+27,444,17,2);a.text(18,c+63,a.lower(E.craftName(h.c[1]))..b(false,' or ')..a.lower(E.craftName(h.c[2]))..': '..n..' / '..bd,444,15);c=c+90
end
a.bottom(a.go('self'))end
end,
[51]=function(v,b,e,bM,o,a,M,ad,x,B,u,ca)
return function()local d,h=e.s,ad();if not h then return ca()end
a.header(b(false,'A life\'s work'),o(h.t))local c=a.wrap(o(h.x),80,444,25)+8
for l=1,5 do a.box(16,c+4,14,14);if d.fin or l<d.st then a.ink(19,c+7,8,8)end;if l==d.st and not d.fin then a.bold(40,c,o(h.s[l]),420,19)else a.text(40,c,o(h.s[l]),420,19)end;c=c+28 end
c=c+6
if d.fin then
c=a.wrap(o(bM[h.id][d.fin]),c,444,26)+10
if(d.left or 0)>0 then c=a.wrap(b(false,'It brings a week ')..a.dollars(d.inc)..'.',c,444,24)+8 end
a.btn(8,590,464,54,b(false,'Begin another work'),function()e.s={inc=d.inc,left=d.left}end)
a.bottom(a.go('self'));return
end
a.text(16,c,b(false,'Done'),180,18);a.box(216,c+4,180,14);a.ink(218,c+6,x(176*M(d.pr,0,100)/100),10);a.text(404,c,B(0,d.pr)..'%',66,18);c=c+30
if e.say then c=a.wrap(e.say,c,444,23,4)+8 end
local U=7-(u()-(d.did or-99))
if d.turn then c=a.wrap(b(false,'The step is done. Something will happen within days.'),c,444,24)+8
elseif U>0 then a.text(16,c,b(false,'Next time in days: ')..U,448,18);c=c+32
else
for l,i in ipairs({{{false,'Work with care'},{false,'3 hours, energy -12 · slow but good'}},{{false,'Work fast'},{false,'2 hours, energy -14 · twice as fast, sometimes shoddy'}},{{false,'Show it to an expert'}}})do
a.btn(8,c,464,50,'',function()e.work(l)end);a.bold(18,c+5,o(i[1]),444,18);a.text(18,c+27,i[2]and o(i[2])or a.dollars(e.fee())..b(false,' · tells the truth and helps'),444,16);c=c+56
end
end
a.btn(8,c,464,46,d.auto and b(false,'Work on it every week: yes')or b(false,'Work on it every week: no'),function()v.tx(function()d.auto=not d.auto or nil;return true end)end)
a.bottom(function()e.say=nil;a.screen='self'end)end
end,
[52]=function(b,W,e,X,P,o,a,m)
return function(bp)local d=e.s;local h=W[d.k];d.st=bp and 2 or 1
if bp then
local O=e.stars();local dD=not O[h.id];O[h.id]=(O[h.id]or 0)+1;P.keep('dares',O);if dD and a.Odds then a.Odds.xp(60)end
a.Past.add(b(false,'A challenge met: ')..o(h.t)..'.',true);a.log(b(false,'A challenge'),o(h.t)..b(false,': the star is yours, for ever.'));X.addFame(m.S(a.hero)or 1,8)
else a.log(b(false,'A challenge'),o(h.t)..b(false,': it did not work out. Life goes on without an audience.'))end
end
end,
[53]=function(b,W,e,o,a,cd)
return function()local d,O=e.s,e.stars();local n=0;for T,h in ipairs(W)do if O[h.id]then n=n+1 end end
a.header(b(false,'Challenges'),b(false,'stars ')..n..b(false,' of ')..#W)
local c=74
if d.k then local h=W[d.k]c=a.wrap((d.st==2 and b(false,'Met: ')or d.st==1 and b(false,'Lost: ')or b(false,'You have taken: '))..o(h.t)..'. '..o(h.x),c,444,23)+6
else c=a.wrap(e.open()and b(false,'One for a life, to be taken in the first three months. Stars stay for ever.')or b(false,'A challenge is taken in the first three months of a new life.'),c,444,23)+6 end
for l,h in ipairs(W)do
local bu=e.open()if bu then a.btn(8,c,464,52,'',function()a.confirm(o(h.t)..'?',o(h.x),function()e.take(l)end,b(false,'I take it'))end)else a.card(8,c,464,52)end
cd(30,c+26,13,O[h.id]);a.bold(54,c+5,o(h.t),400,18);a.text(54,c+28,o(h.x),408,15);c=c+56
end
a.bottom(a.go(e.open()and'deals'or'self'))end
end,
[54]=function(E,e,a,M,x,B,I)
return function()local f,n=a.person,0
local R=a.Clan and a.Clan.s.m or{}
local function Z(q)n=n+q end
Z(I(20,x(E.age(f)/4)));Z(I(15,x(math.log(B(1,R.top or f.cash))*1.3)));Z(I(12,x((R.fame or 0)/8)));Z(R.opus and 10 or 0);Z(R.mayor and 8 or 0)Z(I(9,#a.Family.kids*3));Z(a.Family.p and a.Family.p.st>=2 and 5 or 0);Z(a.Pal and a.Pal.e and a.Pal.e.cl>=50 and 6 or 0)
local C=a.Dream;for T,i in ipairs(C and C.past or{})do Z((i[2]or 0)*2)end;if C and C.s and C.s.st then Z(C.s.st*2)end
if e.s.st==2 then Z(6)end;if a.Secret and(a.Secret.s.fin or 0)>=2 then Z(4)end
Z(-I(15,x((R.cell or 0)/26)))return M(n,1,100)end
end,
[55]=function(b,o,a)
return function()local al={}if a.Dream and a.Dream.s and not a.Dream.s.st then al[#al+1]=b(false,'the dream "')..a.Dream.title()..b(false,'"')end
if a.Opus and a.Opus.s.k and not a.Opus.s.fin then al[#al+1]=b(false,'"')..o(a.Opus.LIST[a.Opus.s.k].t)..b(false,'", step ')..a.Opus.s.st..b(false,' of 5')end
if a.Secret and a.Secret.s.k and not a.Secret.s.fin then al[#al+1]=b(false,'one secret')end
if a.Pal and a.Pal.e and a.Pal.e.me then al[#al+1]=b(false,'a debt to a friend, ')..a.dollars(a.Pal.e.me)end
if a.Fork and a.Fork.s.w then al[#al+1]=b(false,'an unread letter to oneself')end
return al
end
end,
[56]=function(c1,E,b,W,aw,e,an,c5,o,a,m,x,B,cd,dZ)
return function()local f=a.person;if not f then a.screen='start';return end
local cw=a.Clan and a.Clan.hall()or{};local bi=cw[#cw];local k=bi and bi.n==f.name and bi.k or'plain'local dP=(f.birthY or 1900)*7+a.year
a.bold(16,8,b(false,'THE EVENING SHEET'),448,30,true)
a.line(10,44,470,44);a.line(10,47,470,47)a.text(16,51,m.shortPlace(a.hero)..' · '..a.year..b(false,' · price: one tear'),448,16,true)a.line(10,73,470,73)a.bold(16,84,o(c1[k][dP%2+1]),448,28,true)local c=128
a.box(14,c,152,166);a.box(17,c+3,146,160);E.portrait(20,c+5,f,1.38)
a.bold(180,c,f.name,286,22);a.text(180,c+30,E.birthYear(f)..'–'..a.year,286,19)a.wrapAt((aw.epitaph():gsub('%.$',''))..'.',180,c+58,284,22,3)a.wrapAt(b(false,'Came to say goodbye: ')..an.came()..b(false,'.'),180,c+130,284,22,1)
c=304
c=a.wrap(o(c5[k]),c,448,22,3)+4
local j=a.Pal and a.Pal.alive()and a.Pal.e
if j and j.cl>=40 then c=a.wrap(b(false,'"We met in a silly way and lived in a good one," says the friend, ')..j.n..'.',c,448,22,3)+4 end
local z=a.Foe and a.Foe.e
if z and not z.st and z.h>=30 then c=a.wrap(b(false,'"Whom shall I quarrel with now?" says the enemy, ')..z.n..'.',c,448,22,2)+4 end
local aq={}for l=2,#a.Past.life do local i=a.Past.life[l];if i[4]then aq[#aq+1]=i end end
for l=B(1,#aq-x((506-c)/46)),#aq do if c<520 then a.bold(16,c,tostring(aq[l][2]),54,17);c=a.wrapAt(aq[l][3],74,c,390,20,2)+3 end end
local aF=dZ()if aF[1]and c<530 then c=a.wrap(b(false,'Left undone: ')..table.concat(aF,', ')..'.',c+2,448,21,2)+4 end
local n=an.score()a.line(10,584,470,584);a.bold(16,594,an.verdict(n),350,22);a.bold(376,590,n..'/100',90,28)for l=0,4 do cd(34+l*40,644,15,n>=10+l*18)end
if e.s.k then a.text(230,634,o(W[e.s.k].t)..(e.s.st==2 and b(false,': met')or b(false,': no')),238,17)end
a.bottom(a.go('bio_end'))end
end,
[57]=function(e,an,bN,aE)
return function(as,V)local d,h=e.s,aE();if not h then return 50 end
local i=bN[V];local b5=d.crew[i[2]];local ah={{k=i[3],w=2},{b5 and(b5.s-5)*3 or-18,b5 and{false,'the right person'}or{false,'nobody to do it'}},{(d.sc or 0)/7,{false,'scouting'}},{d.plan[as]==V and 6 or-6,d.plan[as]==V and{false,'as planned'}or{false,'off the cuff'}},
{-(d.al or 0)*9,{false,'alarm'}},{(as*7+V*5+(d.seed or 0))%3*8-8,{false,'the place itself'}}}return an.calc(h.base,ah,8,90)end
end,
[58]=function(b,W,e,an,o,a,m,A,x,I,u,aE)
return function(f,aP,dt)local d=e.s;local n=0;for T in pairs(d.crew)do n=n+1 end
local k={4,3,1,2};local j;for T,g in ipairs(k)do j=j or d.crew[g]end
a.Past.add(b(false,'The great heist: ')..o((aE()or W[1]).t)..'. '..a.dollars(aP)..'.',true)local O=a.Street and a.Street.get();if O then O.jobs=(O.jobs or 0)+3;O.rep=I(100,(O.rep or 0)+20);local aS=m.C(a.hero);if aS then O.heat[aS]=I(100,(O.heat[aS]or 0)+35)end end
f.cash=f.cash+aP;an.xp(60);e.s.n=(d.n or 0)+1;local dc=d.al or 0;e.close(true)e.s.due=j and{k=dt or(dc>=1 and A(2)==1 and'he_cop'or A(2)==1 and'he_back'or'he_loud'),d=u()+60+A(200),n=j.n,f=j.f,v=x(aP*0.12)}or nil
end
end,
[59]=function(v,b,W,aw,e,o,a,m,A,u,aB)
return function(k)local h,G=W[k],m.S(a.hero);if not G or(aw.prisonDays or 0)>0 or not e.able()or e.s.k then return false end
if k>=3 and aB(G)<3 or k==2 and aB(G)<2 then a.err=b(false,'A town this small has none. You need a bigger one.');return false end
return v.tx(function()local d=e.s;d.k,d.cid,d.crew,d.plan,d.sc,d.cut,d.al,d.won,d.seed,d.since=k,G,{},{},0,40,0,0,A(97),u();e.cand=nil;a.log(b(false,'Big work'),o(h.t));return true end)
end
end,
[60]=function(v,b,e,an,br,o,a,M,A,x,Q,u)
return function(g)local d=e.s;if not Q()or d.crew[g]or(d.ask and d.ask[g]and u()-d.ask[g]<3)or not a.Week.spend(60)then if d.ask and d.ask[g]and not a.err then a.err=b(false,'Nobody new yet. Ask in a couple of days.')end;return false end
return v.tx(function()d.ask=d.ask or{};d.ask[g]=u()local n,z=a.Foe.somebody(nil,A(2)==1);local d1=6+A(16);local O=a.Street and a.Street.get().rep or 0
local ar=M(A(7)+x((d.cut or 40)/18)+(O>=40 and 1 or 0),1,10)if(d.cut or 40)/4+an.s(5)<d1 then e.say=n..b(false,': "For a share like that I would rather work honestly." And the door closed.')
else d.crew[g]={n=n,f=z and true or false,s=ar,q=A(#br)};e.say=n..b(false,' is in. ')..(ar>=8 and b(false,'People like that are spoken of in whispers. ')or ar>=5 and b(false,'Knows the trade. ')or b(false,'But is very keen. '))..b(false,'A habit: ')..o(br[d.crew[g].q][1])..'.'end
return true
end)end
end,
[61]=function(v,b,e,an,o,a,m,A,x,Q,B,I,u)
return function()local d=e.s;if not Q()then return false end
if u()-(d.sd or-9)<4 then a.err=b(false,'Do not show yourself there every day. Wait three days or so.');return false end
if not a.Week.spend(120)then return false end
return v.tx(function()d.sd=u()if A(100)<=78+an.s(6)*2-x((d.sc or 0)/5)then d.sc=I(100,(d.sc or 0)+9+an.s(6)+A(6));e.say=o(({{false,'Now you know when the watchman yawns. At 2:10 and at 3:40.'},{false,'You bought a postcard of the place and marked the windows on it.'},{false,'The watchman is called Clem; he has a bad back and a kind wife.'}})[A(3)])
else d.sc=B(0,(d.sc or 0)-6);local O=a.Street and a.Street.get();local aS=m.C(a.hero);if O and aS then O.heat[aS]=I(100,(O.heat[aS]or 0)+5)end;e.say=b(false,'You were noticed. You had to buy a ticket and admire the ceiling.')end
return true
end)end
end,
[62]=function(v,bc,b,e,a,Q,aE)
return function()local d,h,f=e.s,aE(),a.person;if not h or not Q()then return false end
if not e.ready()then a.err=b(false,'You need at least three people and a plan for every step.');return false end
if f.energy<35 then a.err=b(false,'Sleep first: you need 35 energy.');return false end
if bc.need(f,h.gear)or not a.Week.spend(240)then return false end
return v.tx(function()f.cash=f.cash-h.gear;d.act,d.al,d.won,d.keep,d.hero=1,0,0,nil,nil;return e.next('he_'..h.id.. 1)end)end
end,
[63]=function(b,W,e,o,a)
return function()a.header(b(false,'Big work'),b(false,'once in five years, no more often'))local c=a.wrap(e.able()and b(false,'Pick a cross on the map. Then people, scouting and a plan. If you are caught: ')..b(false,'three to eight years in prison.')or b(false,'The town has not cooled down yet. The next job is possible in a few years.'),80,444,24)+10
for l,h in ipairs(W)do
if e.able()then a.btn(8,c,464,118,'',function()if e.start(l)then e.say=nil end end)else a.card(8,c,464,118)end
a.bold(20,c+8,o(h.t),440,22);a.wrapAt(o(h.x),20,c+38,440,22,2);a.text(20,c+90,b(false,'Up to ')..a.dollars(h.loot)..b(false,' · gear ')..a.dollars(h.gear),440,17);c=c+126
end
a.bottom(a.go('deals'))end
end,
[64]=function(b,e,br,aY,o,a,m,bN,df,x,aE)
return function()local d,h=e.s,aE();if not h then return df()end
a.header(o(h.t),m.title(m.Cities()[d.cid]))local c=72
for g=1,4 do
local j=d.crew[g];a.card(8,c,464,62)if j then a.Face.who(12,c+3,0.49,{name=j.n,cid=d.cid,fem=j.f});a.bold(78,c+4,j.n,290,18);a.text(78,c+41,o(br[j.q][1]),290,14);a.text(78,c+24,a.lower(o(aY[g]))..' · '..(j.s>=8 and b(false,'a master')or j.s>=5 and b(false,'capable')or b(false,'a beginner')),290,15);a.btn(374,c+8,90,46,b(false,'Drop'),function()e.fire(g)end)
else a.bold(20,c+7,o(aY[g]),270,19);a.text(20,c+32,b(false,'nobody yet'),270,16);a.btn(300,c+8,164,46,b(false,'Look · 1 h'),function()e.hire(g)end)end
c=c+66
end
a.btn(8,c,60,44,'-5',function()e.cut(-5)end);a.text(76,c+12,b(false,'The crew is promised ')..(d.cut or 40)..'%',328,19,true);a.btn(412,c,60,44,'+5',function()e.cut(5)end);c=c+50
for l=1,3 do
local V=d.plan[l];a.btn(8,c,464,44,'',function()e.way(l)end);a.text(18,c+12,l..'. '..o(h.a[l])..': '..(V and o(bN[V][1])or b(false,'how?')),290,19)if V and(d.sc or 0)>=l*25 then local n=e.chance(l,V);a.text(310,c+13,n>=70 and b(false,'safe')or n>=50 and b(false,'fair')or n>=34 and b(false,'risky')or b(false,'madness'),152,18,true)elseif V then a.text(310,c+13,b(false,'scout it first'),152,16,true)end
c=c+46
end
a.text(16,c+2,b(false,'Scouted'),150,18);a.box(170,c+5,294,13);a.ink(172,c+7,x(290*(d.sc or 0)/100),9);c=c+25
if e.say then a.wrapAt(e.say,16,c,448,20,2)end
c=594
a.btn(8,c,228,46,b(false,'Scout · 2 h'),function()e.scout()end)
a.btn(244,c,228,46,b(false,'Go · ')..a.dollars(h.gear),function()a.confirm(b(false,'Tonight?'),b(false,'There will be no way back. Gear: ')..a.dollars(h.gear)..'.',function()e.say=nil;e.go()end,b(false,'Go'))end)
a.btn(8,642,464,40,'',function()a.confirm(b(false,'Break up the crew?'),b(false,'The people will leave, and the plan will burn in an ashtray.'),function()e.close()end)end);a.text(8,652,b(false,'Give it up'),464,17,true)
a.bottom(function()e.say=nil;a.screen='deals'end)end
end,
[65]=function(bb,cV,b,e,aY,o,a,m,A,u)
return function(k,G)local d=e.s;local H={1,2,3,4,5,6}for l=6,2,-1 do local N=A(l);H[l],H[N]=H[N],H[l]end
d.at={H[1],H[2],H[3],H[4]};d.k,d.c,d.by,d.say=k,G or m.S(a.hero)or 1,u()+21,nil
local az={}for dY=1,200 do
d.who,d.cl,d.g={},{},A(5)
for l=1,5 do d.who[l]={a={A(2)-1,A(2)-1,A(2)-1,A(2)-1}}end
local S=d.who[d.g].a
local J={1,2,3,4};for l=4,2,-1 do local N=A(l);J[l],J[N]=J[N],J[l]end
for l=1,3 do d.cl[l]={J[l],S[J[l]]}end
local bz=A(2);d.cl[3+bz]={J[A(3)],0};d.cl[3+bz][2]=1-S[d.cl[3+bz][1]];d.cl[6-bz]={J[4],S[J[4]]}
local n,aU=0,0
for l=1,5 do if e.fits(l)then n=n+1 end;local cM=true;for N=1,3 do if d.who[l].a[J[N]]~=S[J[N]]then cM=false end end;if cM then aU=aU+1 end end
if n==1 and(aU==2 or dY>120 and aU<=2)then break end
end
for l=1,5 do
local n,z;for T=1,20 do n,z=a.Foe.somebody(nil,A(2)==1);if not az[n:match('%S+$')]then break end end
az[n:match('%S+$')]=1;local i=d.who[l];i.n,i.f,i.r,i.h=n,z and true or false,(k*3+l*2+A(2))%#aY+1,A(#cV)end
e.sel=nil;a.filter=1;a.log(b(false,'A mystery'),o(bb[k].t)..'.')end
end,
[66]=function(v,bb,b,e,an,X,L,o,a,m,A,Q,I,u)
return function(l)local d,f=e.s,a.person;local i=d.k and d.who[l];if not i or not Q()then return false end
return v.tx(function()local aL=bb[d.k];local bp=l==d.g;d.done[aL.id]=bp and 2 or 1;d.last=u()
if bp then
local n=20+m.Cities()[d.c].class*15+A(40);f.cash=f.cash+n;X.addFame(d.c,12);an.xp(30);f.mood=I(100,(f.mood or 60)+15);d.won=(d.won or 0)+1
d.fin=L.say(aL.e,i)..b(false,' They paid you ')..a.dollars(n)..'.';a.Past.add(b(false,'A mystery solved: ')..o(aL.t)..'.')
else
local S=d.who[d.g];X.addFame(d.c,-8);f.stress=I(100,(f.stress or 0)+10)d.fin=L.say({false,'{n} weeps and shows an alibi: playing the tuba all night, the whole house heard it. '},i)..b(false,'A week later the real culprit confessed: ')..S.n..'. '..b(false,'People now ask you the time, and then check it.')
end
d.ft,d.k=aL.t,nil;return true
end)end
end,
[67]=function(bb,b,e,aY,o,a,m,B,u)
return function()local d=e.s
if not d.k then
if not d.fin then a.screen='deals';return end
a.header(b(false,'A mystery'),o(d.ft));a.wrap(d.fin,96,444,30);a.bottom(function()d.fin=nil;a.screen='deals'end);return
end
local aL=bb[d.k]a.header(o(aL.t),m.title(m.Cities()[d.c])..b(false,' · days left ')..B(0,d.by-u()))
a.wrap(o(aL.x),72,448,22,4);a.tabs({b(false,'People'),b(false,'Traces')})local c=210
if a.filter==1 then
for l,i in ipairs(d.who)do
local cE=i.met or 0;a.card(8,c,464,83);a.Face.who(12,c+8,0.62,{name=i.n,cid=d.c,fem=i.f})a.bold(88,c+4,i.n,270,18);a.text(88,c+26,o(aY[i.r]),270,15)
local s={};for N=1,cE*2 do s[#s+1]=e.trait(i,N)end
a.wrapAt(s[1]and table.concat(s,', ')or b(false,'nothing is known yet'),88,c+44,274,18,2)if cE<2 then a.btn(370,c+3,98,38,b(false,'Ask'),function()e.talk(l)end)end
a.btn(370,c+42,98,38,i.no and b(false,'Restore')or b(false,'Rule out'),function()i.no=not i.no or nil end)
if i.no then a.line(88,c+14,360,c+14);a.line(88,c+15,360,c+15)else a.hit(8,c,356,83,function()a.confirm(i.n..'?',b(false,'You may say the name aloud only once. If you are wrong, it will be remembered.'),function()e.accuse(l)end,b(false,'Say it'))end,i.n)end
c=c+86
end
if d.say then a.wrapAt(d.say,14,c+2,452,20,2)else a.wrapAt(b(false,'A talk takes 30 minutes and tells you two things. Tap a person to accuse.'),14,c+2,452,20,2)end
else
for l=1,5 do
local G=d.cl[l];if G[3]then a.card(8,c,464,74)else a.btn(8,c,464,74,'',function()e.look(l)end)end
a.bold(20,c+7,o(aL.p[l]),330,19);a.wrapAt(G[3]and e.clue(l)or b(false,'look into it · 45 minutes'),20,c+32,440,20,2);if l>3 then a.text(330,c+8,b(false,'a witness'),130,16)end;c=c+80
end
a.wrap(b(false,'Traces do not lie. One of the two witnesses is mistaken, but which?'),c+6,444,24)end
a.bottom(a.go('deals'))end
end,
[68]=function(b,W,e,c3,o,a)
return function()local k=e.no();local j=W[k];local i=W[k+1]
a.header(o(j.t),a.year..b(false,''))local c=a.wrap(o(c3[j.id][1]),84,444,26)+16
a.bold(16,c,b(false,'The rules of this time'),448,20);c=c+34
for T,g in ipairs(j.r)do a.ink(18,c+8,7,7);c=a.wrapAt(o(g),38,c,424,25,2)+8 end
local H=e.s.lend;if H then c=a.wrap(b(false,'Put into a wonder: ')..a.dollars(H.v)..b(false,'. No news yet.'),c+10,444,25)+6 end
c=c+12;for l=1,#W do local q=20+(l-1)*49;a.box(q,c,40,22);if l==k then a.ink(q+3,c+3,34,16)end;a.text(q-4,c+26,tostring(W[l].y),50,14)end
if i then a.wrap(b(false,'They say everything will soon change. They always say so.'),c+56,444,25)end
a.bottom(a.go('self'))end
end,
[69]=function(b,P,a)
return function()local at=P.loadIndex()a.header(b(false,'Saves'))local bP=a.playing()for ap=0,5 do
local c=70+ap*100
local d=at.slots[ap]a.card(8,c,464,94)a.bold(18,c+8,ap==0 and b(false,'Auto')or(b(false,'Slot ')..ap),130,18)if d then
a.bold(150,c+8,d.heroName..' · '..a.dollars(d.money),310,18)a.text(18,c+32,d.dateStr..' · '..d.placeName,440,17)
else
a.text(150,c+8,b(false,'empty'),310,18)end
if d then
a.btn(14,c+54,148,36,b(false,'Open'),function()if ap~=0 and at.slots[0]then
a.confirm(b(false,'Open slot ')..ap..'?',b(false,'The current autosaved life will be replaced. If you need it, save it to a free slot first.'),function()P.loadSlot(ap)end,b(false,'Open'))
else P.loadSlot(ap)end
end)end
if bP and ap>0 then
a.btn(d and 166 or 14,c+54,148,36,b(false,'Save'),function()local function bC()if P.saveSlot(ap,true)then a.err=b(false,'Saved to slot ')..ap..'.'end end
if d then a.confirm(b(false,'Overwrite slot ')..ap..'?',d.heroName..', '..d.dateStr..b(false,'. This save will be lost.'),bC,b(false,'Overwrite'))else bC()end
end)end
if d and(ap>0 or not bP)then
a.btn(318,c+54,148,36,b(false,'Delete'),function()a.confirm(b(false,'Delete this save?'),d.heroName..', '..d.dateStr..b(false,'. It cannot be restored.'),function()P.deleteSlot(ap)end,b(false,'Delete'))
end)end
end
a.bottom(a.go(bP and'menu'or'start'))end
end,
[70]=function(b,P,y,a)
return function()local at=P.loadIndex()a.header(b(false,'Library'))a.tabs({b(false,'Heroes'),b(false,'Worlds'),b(false,'Lives')})local D={}if a.filter==1 then for a3=1,at.nextHid do D[#D+1]=at.heroes[a3]end
elseif a.filter==2 then for d3=1,at.nextWid do D[#D+1]=at.worlds[d3]end
else for l=#at.bios,1,-1 do D[#D+1]=at.bios[l]end end
local w,p=a.pager(640,#D,5)if#D==0 then
a.wrap(a.filter==1 and b(false,'Heroes you save in the creator appear here.')
or a.filter==2 and b(false,'Worlds you have lived in appear here.')or b(false,'Finished lives stay here.'),240,444,28)end
for k=w,p do
local j=D[k]local c=212+(k-w)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,j.name..', '..j.age,250,20)a.text(18,c+42,table.concat(j.stats,' · '),250,18)a.btn(276,c+12,92,52,b(false,'Play'),function()a.candidate=P.loadHeroTemplate(j.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),j.name..b(false,' will leave the library. Lives already started are kept.'),function()P.deleteHeroTemplate(j.hid)end,b(false,'Remove'))
end)elseif a.filter==2 then
a.bold(18,c+10,j.label..'  ·  '..j.baseYear,300,20)a.text(18,c+42,b(false,'Countries: ')..j.nations..' · '..b(false,'size ')..j.sizeId,300,18)a.btn(326,c+12,138,52,b(false,'Use'),function()a.draft=tostring(j.seed);a.pending=j.sizeId;a.mode=j.profile
a.nn=j.nations;a.nd=j.density;a.pendingChance=j.chance;a.start=j.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,j.name..' ('..j.years..')',440,20)a.text(18,c+42,j.epitaph,440,18)a.hit(8,c,464,76,function()y.bio=j.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[71]=function(a,x,K)
return function(q,c,V,t,aB,aA,dX)a.box(q,c,V,t);a.box(q+3,c+3,V-6,t-6)local dg,dh=q+V/2,c+t/2
local cL,dK=(V/2-14)*(0.46+aB*0.135),(t/2-12)*(0.46+aB*0.135)local bI={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function bB(w,k)local n=x(w)%20
local g=(bI[n+1]+(bI[(n+1)%20+1]-bI[n+1])*(w-x(w)))/100*k
local s=w*math.pi/10
return dg+cL*g*math.cos(s),dh+dK*g*math.sin(s)end
for j=1,3 do
local aH={}for w=0,20 do local aF,af=bB(w,1+(j-1)*4/cL);aH[#aH+1],aH[#aH+2]=K(aF),K(af+a.oy)end
if j==1 then a.g:polyline(aH)else for w=j,19,2 do a.line(aH[w*2-1],aH[w*2]-a.oy,aH[w*2+1],aH[w*2+2]-a.oy)end end
end
if aA>1 then
for n=0,aA-1 do
local w=20*n/aA+1
for k=1,9,2 do
local aF,af=bB(w+(k%4-1)*0.22,k/10);local i,g=bB(w+(k%4-1)*0.1,(k+1.1)/10)
a.line(aF,af,i,g)end
end
end
for n=0,aA-1 do
local w,dF=20*n/aA+1,20/aA
for s=1,dX do
local aF,af=bB(w+dF*(0.14+0.72*((s*0.618+n*0.21)%1)),0.3+0.56*((s*0.414+0.1+n*0.17)%1))if s==1 then a.ink(aF-3,af-3,7,7);a.cut(aF-1,af-1,3,3)else a.ink(aF-1,af-1,3,3)end
end
end
end
end,
[72]=function(v,cZ,E,b,ch,y,a,m,M,x,B,I,dQ,dU)
return function()a.draft=a.draft or''a.mode=a.mode or 1
local aO,bv=v.cfg.minStartYear,v.cfg.maxStartYear
a.start=M(a.start or 1932,aO,bv)a.header(b(false,'The world')..(a.candidate and' · '..a.candidate.name or''))
local aB,aA,bW=a.pending or 1,a.nn or 2,a.nd or 5
local cr=bW+x(bW*0.7)+1
local d6=({{30,20},{40,30},{50,40},{60,50}})[aB]dQ(8,68,184,124,aB,aA,cr)local cs;for T,j in ipairs(cZ)do if a.start<j[1]then cs=b(j[2][1],j[2][2]);break end end
a.wrapAt(cs,204,74,264,24,3)a.text(204,150,b(false,'Up to ')..aA*cr..b(false,' towns and villages'),264,17)a.text(204,172,aB>=3 and b(false,'Takes longer to create')or b(false,'Quick to create'),264,17)
local function Y(c,bl,d_)a.text(14,c,bl,150,19);a.bold(168,c-1,d_,200,20)end
Y(206,b(false,'First year'),tostring(a.start))a.scale(92,236,296,a.start-aO+1,bv-aO+1,aO,bv,function(k)a.start=aO+k-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=B(aO,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=I(bv,a.start+1)end)Y(300,b(false,'Map size'),({b(false,'small'),b(false,'medium'),b(false,'large'),b(false,'huge')})[aB])a.scale(26,330,428,aB,4,b(false,'small, 30 × 20'),b(false,'huge, 60 × 50'),function(k)a.pending=k end)
Y(390,b(false,'Countries'),tostring(aA))a.scale(26,420,182,aA,6,'1','6',function(k)a.nn=k end)local bX=3;for k,af in ipairs(ch)do if af==bW then bX=k end end
a.text(258,390,b(false,'Towns'),84,19);a.bold(346,389,({b(false,'few'),b(false,'some'),b(false,'normal'),b(false,'many'),b(false,'crowded')})[bX],124,20)
a.scale(272,420,182,bX,5,b(false,'few'),b(false,'crowded'),function(k)a.nd=ch[k]end)a.text(14,482,b(false,'Climate'),150,19)for k,R in ipairs({2,3,4,1})do
local q=8+(k-1)*117
a.card(q,508,113,90,function()a.mode=R end)if R==2 then a.pic('pine',q+56,538)elseif R==3 then a.pic('hut',q+56,538)elseif R==4 then dU(q+56,538)else a.pic('peak',q+56,538)end
a.text(q+4,570,m.profiles()[R],105,17,true)if a.mode==R then a.box(q+3,511,107,84);a.box(q+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b(false,'World code'),130,19);a.bold(168,620,a.draft==''and b(false,'random')or a.draft,270,20)
a.text(22,646,b(false,'the same code always gives the same world'),420,16)a.bold(448,628,'›',20,26)a.btn(8,722,148,66,b(false,'Back'),a.go('pick'))a.btn(164,722,308,66,a.Story and b(false,'Next: fate')or b(false,'Start Life'),function()
if not a.candidate then E.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else y.startLife()end
end)end
end,
[73]=function(b,a,x)
return function()a.header(b(false,'World code'))a.wrap(b(false,'Write the code down or give it to a friend: with the same scales the map will be the same. An empty line means a random world.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b(false,'random')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for k=1,12 do
local d=({[10]=b(false,'Clear'),[11]='0',[12]='‹'})[k]or tostring(k)a.btn(8+(k-1)%3*157,292+x((k-1)/3)*88,150,80,d,function()
if k==10 then a.draft=''elseif k==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..d end
end)end
a.btn(8,722,464,66,b(false,'Done'),a.go('new'))end
end,
[74]=function(E,b,P,y,a,M,B)
return function()local f=a.candidate or E.reroll()local U=E.freePoints(f)
a.header(b(false,'Hero'))a.card(8,66,464,114)E.portrait(18,70,f,0.95)a.bold(130,74,f.name,336,22)a.text(130,104,(f.sex==1 and b(false,'Male')or b(false,'Female'))..' · '..a.years(f.age),210,18)a.btn(130,132,165,44,b(false,'Name'),function()y.edit=f.name;y.lat=not a.ru;y.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b(false,'Looks'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b(false,'Random'),E.reroll)a.btn(160,186,148,48,b(false,'Sex'),function()f.sex=3-f.sex;f.look=a.Face.random(f.sex);if not f.custom then E.rollName(f)end end)
a.btn(312,186,78,48,b(false,'-1 y'),function()f.age=M(f.age-1,18,65)end)a.btn(394,186,78,48,b(false,'+1 y'),function()f.age=M(f.age+1,18,65)end)local dR=E.statNames()local aJ=a.ru and{'сколько можно унести','бодрость в пути и на смене','ремесло и вождение','учёба и конторы','люди, торговля, выборы','поиск и удача'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for l=1,6 do
local c=246+(l-1)*66
a.bold(14,c+6,dR[l],172,20)a.bold(186,c+5,tostring(f.stats[l]),34,22)
a.text(14,c+32,aJ[l],208,16)a.btn(224,c,60,56,'-',function()f.stats[l]=B(1,f.stats[l]-1)end)for k=1,9 do local q=278+k*13;if k<=f.stats[l]then a.ink(q,c+18,9,20)else a.box(q,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if U<=0 then a.err=b(false,'No free points: lower something first.')
elseif f.stats[l]<9 then f.stats[l]=f.stats[l]+1 end
end)end
a.bold(12,650,b(false,'Free points: ')..U,456,21,true)a.text(12,680,b(false,'from 1 to 9, 33 points for six abilities'),456,16,true)
a.btn(8,722,148,66,b(false,'Back'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b(false,'Keep the hero'),function()if U>0 and not f.warned then f.warned=true;a.err=b(false,'Free points are left. Press again if you mean it.');return end
local a3=P.saveHeroTemplate(f,a.Face.of(f))if a3 then a.Guide.hid=a3;a.candidate=nil;a.screen='pick'end
end)end
end,
[75]=function(b,y,a,x)
return function()a.header(b(false,'Character Name'))a.card(10,74,460,66)a.bold(18,94,y.edit..'_',444,24,true)local aO=y.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'local ba=y.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
local ck=y.cap and ba or aO
local a9=y.lat and 1 or 2
local function bO(a2)local T,b4=y.edit:gsub('[^\128-\191]','')if b4<24 then y.edit=y.edit..a2;y.cap=(a2==' 'or a2=='-')end
end
for N=1,#ck/a9 do
local a2=ck:sub(1+(N-1)*a9,N*a9)a.btn(6+((N-1)%7)*67,156+x((N-1)/7)*68,66,66,a2,function()bO(a2)end)
end
a.btn(8,510,102,60,y.lat and'АБВ'or'ABC',function()y.lat=not y.lat end)a.btn(114,510,96,60,y.cap and'abc'or'ABC',function()y.cap=not y.cap end)a.btn(214,510,168,60,b(false,'Space'),function()bO(' ')end)a.btn(386,510,86,60,'-',function()bO('-')end)
a.btn(8,576,224,60,b(false,'Clear'),function()y.edit='';y.cap=true end)a.btn(238,576,234,60,b(false,'Del'),function()y.edit=y.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b(false,'Cancel'),a.go('creator'))a.btn(182,646,290,68,b(false,'Done'),function()
local d=y.edit:match('^%s*(.-)%s*$')if d~=''and a.candidate then a.candidate.name=d;a.candidate.custom=true end
a.screen='creator'end)end
end,
[76]=function(aj,y,a,m)
return function(r,c,t)local ah=aj.cityScale(m.Cities()[r])for l,g in ipairs(ah)do
a.bold(14,c+5,g[2],170,19)for k=1,10 do
local q=188+(k-1)*20
if k<=g[3]then a.ink(q,c+8,16,14)else a.box(q,c+8,16,14)end
end
a.bold(394,c+4,tostring(g[3]),40,21,true)a.bold(446,c+12,'›',22,26)a.text(14,c+31,g[4],424,17)a.line(14,c+t-1,466,c+t-1)a.hit(0,c,480,t,function()y.scaleCid,y.scaleIdx=r,l;a.screen='city_item'end,g[2])
c=c+t
end
return c
end
end,
[77]=function(v,aj,b,y,a,m,M,Q,a4,B)
return function()local r=y.scaleCid or Q()or 1
local s=m.Cities()[r]local ah=aj.cityScale(s)local g=ah[M(y.scaleIdx or 1,1,B(1,#ah))]if not g then a4();return end
a.header(g[2],m.title(s))for k=1,10 do
local q=16+(k-1)*37
if k<=g[3]then a.ink(q,84,31,30)else a.box(q,84,31,30)end
end
a.bold(390,84,g[3]..'/10',80,26,true)local c=a.wrap(g[4],134,444,30)+10
a.bold(16,c,b(false,'Why'),448,19)c=a.wrap(g[5],c+28,444,27)+14
a.bold(16,c,b(false,'What it means for you'),448,19)
c=a.wrap(g[6],c+28,444,27)+14
local aP=Q()and s.cells[1]and m.city(a.hero)if aP and Q()~=r and aP.d then
local R=aj.cityScale(aP)[y.scaleIdx]if R then
a.text(16,c,b(false,'For comparison, ')..m.title(aP)..': '..R[3]..'/10',448,19)
c=c+36
end
end
if Q()==r then
for T,w in ipairs(g[7]or{})do
if v.screens[w[2]]then
a.btn(8,c,464,62,w[1],function()a.open(w[2],w[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‹ '..(ah[(y.scaleIdx-2)%#ah+1][2]),function()y.scaleIdx=(y.scaleIdx-2)%#ah+1 end)
a.btn(244,620,228,58,ah[y.scaleIdx%#ah+1][2]..' ›',function()y.scaleIdx=y.scaleIdx%#ah+1 end)a.bottom(function()if Q()==r then a.open('place',2)else a.screen='inspect'end end)end
end,
[78]=function(aj,b,a,m,dM)
return function()local l=a.sel;local s=m.city(l);local r=m.S(l)
a.header(s and m.title(s)or m.name(l),m.title(m.country(l))..' · '..m.temp(l))if s and r then
local a7=aj.publicSummary(r)if s.ghost then
a.wrap(table.concat(a7.lines,' '),84,444,27)elseif a7.lvl>=1 then
dM(r,68,59)a.text(16,546,(a7.lvl>=2 and''or b(false,'From papers and rumours. '))..a7.popStr..' · '..((s.now or 0)>0 and m.product(s,1)or b(false,'shops and farms')),448,17)
else
a.wrap(b(false,'Hardly anything is known: it is far away and the papers do not write about it.'),84,444,28)a.wrap(a7.lines[2]..' '..a7.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b(false,'On foot'),a.go('trip'))a.btn(244,590,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
else
local bo=m.W(l)local c=a.wrap((bo==0 and b(false,'Open sea')or bo and b(false,'A lake')or(m.terrain(l)..', '..m.cover(l)))..'. '..m.climate(l)..'.',84,444,28)+14
local aq=a.Great and a.Great.note(l);if aq then c=a.wrap(aq,c,444,27)+10 end
if bo and m.routeSteps(l)then a.wrap(b(false,'There is a way here: over the ice, a bridge or in your own boat. Ice holds only in hard frost, and nobody sleeps on it: reach the shore by daylight.'),c,444,27)
elseif bo==0 then a.wrap(b(false,'Salt water to the horizon. You can neither walk nor camp here. Cross it by boat, by steamer from a port or by plane, if the town is big enough.'),c,444,27)
elseif bo then a.wrap(b(false,'Fresh water. You cannot walk it: go round by the shore, look for a bridge or a boat. In hard frost the lake freezes and the way gets shorter.'),c,444,27)
else a.wrap(b(false,'Nobody lives here. You can pass through or camp.'),c,444,27)end
if a.sel~=a.hero and m.routeSteps(a.sel)then a.btn(8,590,464,62,m.W(l)and b(false,'Set off here')or b(false,'Walk here'),a.go('trip'))end
end
a.bottom(a.go('map'))end
end,
[79]=function(v,aX,E,aj,b,y,a,m,M,x,Q,a4,B,K)
return function()local f=a.person;local r=Q();local s=m.city(a.hero)if not r or not s or s.ghost then a4();return end
local U=a.Week.minutesLeft()a.header(b(false,'Going out'),m.title(s)..b(false,' · free ')..x(U/60)..b(false,' h ')..U%60 ..b(false,' min'))
a.wrap(y.walkMsg or b(false,'Where to go? Everything takes time: when it runs out, all you can do is sleep.'),76,444,26,4)local function as(dy,bV,b_,bg)return function()
if b_>0 and f.energy<b_+5 then a.err=b(false,'Not enough energy. Get some sleep.');return end
if f.cash<bV then a.err=b(false,'You need ')..a.dollars(bV)..'.';return end
if not a.Week.spend(dy)then return end
v.tx(function()f.cash=f.cash-bV;f.energy=B(0,f.energy-b_);bg()end)
end
end
local function aT(dn,bk,dS)f.satiety=M(f.satiety+dn,0,100);f.mood=M((f.mood or 60)+bk,0,100);f.stress=M((f.stress or 0)+dS,0,100)end
local ah={}local function Y(ai,dT,bg)ah[#ah+1]={ai,dT,bg}end
Y(b(false,'Look around and read signs'),b(false,'1 h · learn rent and job prices'),as(60,0,4,function()
aT(0,3,0)local cK=a.Items and a.Items.weeklyRoomRent(s)or 8
aj.record(r,'rent','$'..cK..b(false,'/wk'),b(false,'street sign'),true)local d0=K((aX.meanWeeklyWage(s)or 20)*(aX.econState(s).mult or 1))local by=(s.now>0 and(m.product(s,1)..', ')or'')..b(false,'about $')..d0..b(false,' a week')
aj.record(r,'jobs',by,b(false,'notice board'),true)y.walkMsg=b(false,'Rooms rent for $')..cK..b(false,' a week. The notice board: ')..by..b(false,'. Noted in your journal.')
end))Y(b(false,'Ask passers-by'),b(false,'30 min · an acquaintance and news'),as(30,0,2,function()local cH=a.Social and a.Social.townPeople(r)or{}local aG=cH[(x((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%B(1,#cH)+1]
local bl=aG and aG.name or aX.mayor({originId=r*7+a.day%5})if aG then a.Social.bond(aG,5)else aj.addContact(bl,b(false,'resident'),r,0)end
local b0=a.Events and a.Events.here(r)[1]local cp=s.services and s.services[3]and s.services[3].open>0 and b(false,'the clinic is open, from $6')or b(false,'no clinic here, people go to other towns')
aj.record(r,'clinic',cp,bl,false)local cF=a.Events and a.Events.news
y.walkMsg=bl..': «'..(b0 and(a.Events.title(b0)..b(false,' for about ')..b0.left..b(false,' weeks. '))or cF and(b(false,'Heard? ')..cF..'. ')or'')..b(false,'Our mayor is ')..aX.mayor(s)..b(false,'; ')..cp..'».'
end))Y(b(false,'Canteen'),b(false,'45 min, $2 · food +42'),as(45,2,0,function()aT(42,5,0);y.walkMsg=b(false,'Hot soup and bread. Warmer now.')end))Y(b(false,'Park or riverside'),b(false,'1 h · stress -10'),as(60,0,0,function()aT(-2,6,-10);y.walkMsg=b(false,'An hour without hurry. Your head is clear.')end))
Y(b(false,'Bar'),b(false,'1 h 30 min, $4 · stress -18, people'),as(90,4,0,function()aT(12,10,-18)local aG=a.Social and a.Social.townPeople(r)[4]if aG then a.Social.bond(aG,4)end
y.walkMsg=aG and(b(false,'You got talking at the bar: ')..aG.name..'.')or b(false,'Noisy and warm, and nobody is in a hurry.')
end))if s.class>=2 then
Y(b(false,'Restaurant'),b(false,'1 h 30 min, $9 · food +65, fame'),as(90,9,0,function()aT(65,16,-14)if a.Politics and f.dineDay~=a.elapsed then a.Politics.addFame(r,2);f.dineDay=a.elapsed end
y.walkMsg=b(false,'White tablecloth, quiet music. People noticed you.')end))end
if not(a.Jobs and a.Jobs.current)then
Y(b(false,'Day labour: load, carry, dig'),b(false,'4 h, energy -24 · $3, once a day'),function()
if f.oddDay==a.elapsed then a.err=b(false,'You have already done odd jobs today.');return end
as(240,0,24,function()f.oddDay=a.elapsed;f.cash=f.cash+3;aT(-12,-2,3);E.gainCraft(f,4,1)y.walkMsg=b(false,'Four hours on your feet. Paid at once: $3.')
end)()end)elseif s.services and s.services[1]and s.services[1].open>0 then
Y(b(false,'Reading room'),b(false,'2 h · stress -6, accounting +1'),as(120,0,4,function()aT(-4,3,-6)if f.readDay~=a.elapsed then f.readDay=a.elapsed;E.gainCraft(f,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
y.walkMsg=b(false,'Silence, a lamp, a thick book.')end))end
if a.Scene then Y(b(false,'Odd jobs'),b(false,'today\'s board, fairs, seasonal work'),a.go('gigs'))end
for k,g in ipairs(ah)do
local c=184+(k-1)*63
a.card(8,c,464,58,g[3])a.bold(18,c+6,g[1],440,20)a.text(18,c+32,g[2],440,17)end
a.bottom(a.go('place'))end
end,
[80]=function(v,E,b,y,a,m,M,x)
return function(f)a.bold(16,88,m.name(a.hero),448,24)local bt=a.Week
a.text(16,122,b(false,'Outside town · ')..m.temp(a.hero),448,18)
local s=m.city(a.hero)if s and s.ghost then a.text(16,148,b(false,'The town is abandoned. No shops, no people.'),448,17)end
a.btn(8,184,464,68,b(false,'Rest: 2 hours, energy +')..(v.cfg.napEnergy or 12),function()
if f.napDay==a.elapsed then a.err=b(false,'A second rest today will not help. Time to sleep.');return end
if not bt.spend(120)then return end
f.napDay=a.elapsed;f.energy=M(f.energy+(v.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,f.tent and b(false,'Sleep in the tent')or b(false,'Sleep in the open'),function()bt.advanceTurn(1)end)a.btn(8,336,464,68,b(false,'Hitch a lift'),function()a.open('transit',3)end)
if(f.rations or 0)>0 then
a.btn(8,412,464,68,b(false,'Eat a ration, left: ')..f.rations,function()y.eatRation()end)end
local g,aK=E.illnessRisk(f,f.tent and'tent'or'open')a.wrap(b(false,'Risk of illness tonight: ')..x(g/10)..','..g%10 ..'%'..(#aK>0 and(' ('..table.concat(aK,', ')..')')or'')..'.',500,444,25)
end
end,
[81]=function(E,b,y,a,m,M,x,Q,B)
return function()y.topBar(false)
local f=a.person
E.portrait(404,80,f,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,f.name..', '..E.age(f),380,24)a.text(16,118,(f.illness or 0)>0 and E.illName(f.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b(false,'Now'),b(false,'Skills'),b(false,'Bag'),b(false,'Fate')})
if a.filter==1 then
local N=a.Jobs and a.Jobs.current
local bj=a.Politics and a.Politics.mayorCid>0
local dC=bj and m.Cities()[a.Politics.mayorCid]local dr=f.housing=='hotel'and b(false,'a hotel, paid for')or f.housing=='relatives'and b(false,'with relatives, free')
or f.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b(false,'dormitory, $')or b(false,'room, $'))..a.Items.lease.weekly..b(false,' a week'))or f.housing=='own'and b(false,'own house')or f.tent and b(false,'a tent')or b(false,'no roof')
a.card(8,208,464,60,bj and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b(false,'Work'),100,17)a.bold(18,238,bj and(b(false,'Mayor, ')..m.title(dC)..', $'..a.Politics.mayorSalary())or N and((N.posTitle or f.jobTitle or'')..', $'..N.weeklyPay..b(false,' a week'))or b(false,'unemployed'),420,19)
a.bold(446,222,'›',22,28)a.card(8,276,464,60,function()if Q()then a.screen='housing'else a.err=b(false,'Housing is found in towns.')end end)a.text(18,284,b(false,'Home'),100,17)a.bold(18,306,dr,420,19)a.bold(446,290,'›',22,28)
a.bar(352,b(false,'Health  ›'),f.health,100)for k=1,4 do a.hit(8,346+(k-1)*34,464,34,function()a.open('care',k)end,'care '..k)end
a.bar(386,b(false,'Energy  ›'),f.energy,100)a.bar(420,b(false,'Food  ›'),f.satiety,100)a.bar(454,b(false,'Stress  ›'),f.stress or 0,100)
a.bar(488,b(false,'Mood'),f.mood or 60,100)local h=a.Week and a.Week.diagnose(f)if h and h.btn then
a.wrap(h.body,524,444,22,4)a.btn(8,622,464,62,h.btn,h.act)else
a.wrap(b(false,'All is well: your bed and food cover the load.'),530,444,25)
a.btn(8,622,464,62,b(false,'Week plan: pace and food'),a.go('week_plan'))end
elseif a.filter==2 then
local aV={}for G=1,E.craftCount()do local af=E.craftLevel(f,G);if af>0 then aV[#aV+1]={G,af}end end
table.sort(aV,function(q,c)if q[2]==c[2]then return q[1]<c[1]end;return q[2]>c[2]end)
local dk=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,b(false,'Education: ')..dk[f.edu or 1]..b(false,' · worked ')..(f.weeksExp or 0)..b(false,' wk'),448,18)
local c=240
if#aV==0 then c=a.wrap(b(false,'No crafts yet. They grow at work, with masters (Place → People) and on courses.'),244,444,26)+6 end
local w,p=a.pager(398,#aV,3)for k=w,p do
local G,af=aV[k][1],aV[k][2]a.bold(16,c,E.craftName(G),250,19)a.text(270,c,E.craftRankTitle(af),110,17)a.bold(384,c,'+'..E.craftWageBonusPct(f,G)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,x(444*M(af,0,100)/100),8)c=c+50
end
local az=E.statNames()
a.line(14,456,466,456)for l=1,6 do
local bG=462+(l-1)*32
a.text(16,bG,az[l],176,19)for k=1,10 do local q=198+(k-1)*20;if k<=f.stats[l]then a.ink(q,bG+4,16,14)else a.box(q,bG+4,16,14)end end
a.bold(404,bG,tostring(f.stats[l]),60,20,true)end
a.btn(8,656,464,44,b(false,'Development: level ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local az=a.ru and{[0]='Карманы','Сумка через плечо','Городской ранец','Походный рюкзак','Экспедиционный рюкзак'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,az[f.bagType or 0],448,21)
a.bar(240,b(false,'Weight of ')..E.maxWeight(f)..b(false,' kg'),E.curWeight(f),B(1,E.maxWeight(f)))a.bar(270,b(false,'Volume of ')..E.maxVolume(f)..b(false,' l'),E.curVolume(f),B(1,E.maxVolume(f)))local D={}if(f.rations or 0)>0 then D[#D+1]={b(false,'Ration × ')..f.rations,b(false,'food +40'),b(false,'Eat'),y.eatRation}end
if(f.meds or 0)>0 then D[#D+1]={b(false,'Medicine × ')..f.meds,b(false,'removes one degree of illness'),b(false,'Take'),y.takeMeds}end
if f.tent then D[#D+1]={b(false,'Tent'),b(false,'sleep on the road +48, not +24')}end
local bx={}for _,i in pairs(a.Items and a.Items.bag or{})do if i>0 and a.Items.def(_)then bx[#bx+1]=_ end end
a.Items.tidy()table.sort(bx,function(w,p)local q,c=a.Items.worn(w),a.Items.worn(p);if q~=c then return q end;return w<p end)for T,_ in ipairs(bx)do
local cT=a.Items.worn(_)
local h,i=a.Items.def(_),a.Items.bag[_]local S,U=a.Goods and a.Goods.G[_],a.Goods and a.Goods.w[_]D[#D+1]={(cT and b(false,'Worn: ')or'')..b(h[2],h[3])..(i>1 and(' × '..i)or'')..(S and S.k~='now'and U and b(false,' · weeks: ')..U or''),a.Items.note(_),S and S.k=='now'and b(false,'Use')or a.Items.SLOT[_]and(cT and b(false,'Take off')or b(false,'Put on'))or nil,function()if a.Items.SLOT[_]then a.Items.dress(_)else a.Goods.use(_)end end}
end
local w,p=a.pager(644,#D,5)if#D==0 then a.text(16,316,b(false,'Empty. Useful things are sold in shops.'),448,19)end
for k=w,p do
local j=D[k];local c=306+(k-w)*66
a.card(8,c,464,60)a.bold(18,c+7,j[1],j[3]and 310 or 440,19)
a.text(18,c+33,j[2],j[3]and 310 or 440,16)if j[3]then a.btn(338,c+6,128,48,j[3],j[4])end
end
else
local bL=a.Past
local c=a.wrap(E.bioLines(f)[1]..'. '..E.bioLines(f)[3]..'.',208,444,22,2)+4
local cS=bL.vetText(f)if cS then a.bold(16,c,cS,448,18);c=c+26 end
for T,cR in ipairs(a.Story.traitLines(f))do
if c<400 then a.bold(16,c,cR[1],448,18);c=a.wrap(cR[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for l=#bL.life,1,-1 do
local j=bL.life[l]if c>500 then break end
a.bold(16,c,tostring(j[2]),56,18)c=a.wrapAt(j[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b(false,'The whole fate and the years before'),function()a.open('life',1)end)a.btn(8,612,228,54,b(false,'Story and goal'),a.go('fate'))a.btn(244,612,228,54,b(false,'Chronicle'),function()a.open('journal',1)end)
end
y.dock()end
end,
[82]=function(v,b,y,a)
return function()y.topBar(false)local f=a.person
a.bold(16,84,b(false,'Affairs'),220,24)a.bold(240,84,a.dollars(f.cash),224,24)local a1={}v.emit('deal_cards',a1)local w,p=a.pager(644,#a1,7)for k=w,p do
local c=124+(k-w)*73
a.card(8,c,464,67,a1[k][2])local T,b4=a1[k][1]:gsub('[^\128-\191]','')if b4>40 then a.wrap(a1[k][1],c+10,416,22,2)else a.text(20,c+21,a1[k][1],416,20)end
a.bold(446,c+18,'›',22,28)end
y.dock()end
end,
[83]=function(aj,b,P,y,a,m,M,dm,x,Q,dx)
return function()
y.topBar(false)a.bold(16,84,b(false,'Journal'),448,24)a.tabs({b(false,'Chronicle'),b(false,'Town notes'),b(false,'Contacts'),b(false,'Papers')})if a.filter==1 then
local cQ=(a.logPages or 0)*P.pageSize+#(a.logbook or{})
local w,p=a.pager(646,cQ,4)if cQ==0 then a.text(16,230,b(false,'Nothing has happened yet.'),448,20)end
for k=w,p do
local c=210+(k-w)*108
local j=dx(k)local d2,aJ=j:match('^(.-) · (.*)$')a.text(16,c,d2 or'',440,16)
a.wrap(aJ or j,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local r=m.S(a.sel)or Q()local cm=r and aj.ensureCity(r)or{}a.bold(16,210,r and m.title(m.Cities()[r])or m.shortPlace(a.sel),448,21)local aM={}for k in pairs(cm)do aM[#aM+1]=tostring(k)end
table.sort(aM)local w,p=a.pager(646,#aM,5)for k=w,p do
local z=cm[aM[k]]local c=242+(k-w)*80
local cj=(a.elapsed or 0)-(z.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,dm(aM[k])..': '..z.val,440,19)a.text(18,c+42,z.src..' · '..(cj<=0 and b(false,'today')or cj..b(false,' d ago'))..(aj.isStale(z,aM[k]=='jobs'and'vacancy'or'price')and b(false,', may have changed')or''),440,17)
end
if#aM==0 then a.wrap(b(false,'No exact facts. Take a walk and read the signs, ask people or buy a newspaper.'),250,444,26)end
elseif a.filter==4 then
local a5=a.Press.issues
if#a5==0 then a.wrap(b(false,'No papers yet. A new issue comes out every month: Place → Newspaper.'),230,444,26)end
for l=#a5,1,-1 do
local c=210+(#a5-l)*72
a.card(8,c,464,66,function()a.Press.view=a5[l].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(a5[l].n),440,19)a.text(18,c+37,a.Press.headline(a5[l]),440,17)end
else
local D={}for T,G in ipairs(aj.contacts)do D[#D+1]=G end
table.sort(D,function(q,c)if q.trust==c.trust then return q.id<c.id end;return q.trust>c.trust end)
local w,p=a.pager(646,#D,5)if#D==0 then a.wrap(b(false,'No contacts yet. See Place → People.'),230,444,26)end
for k=w,p do
local G=D[k];local c=210+(k-w)*86
local s=m.Cities()[G.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,G)a.bold(84,c+8,G.name,240,20)a.text(84,c+34,G.role..' · '..(s and m.title(s)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(G.trust)or'')..' · '..G.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,x(126*M(G.trust,0,100)/100),8)
end
end
y.dock()end
end,
[84]=function(v,E,b,y,a,m,x,Q,B)
return function()local f=a.person
a.header(m.shortPlace(a.hero)..' → '..m.shortPlace(a.sel))local cO,cn=m.routeSteps(a.sel),m.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b(false,'You are already here.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if cO then
local cy=math.ceil(cn/5)local bZ=E.stepEnergy(f,cn)local bu=B(0,f.energy-v.cfg.energyStop)local bA=B(x(B(0,(a.hour or 8)+cy-22)/14+0.99),bZ>bu and 1+x((bZ-bu)/60)or 0)
a.bold(16,c,b(false,'On foot ')..cy..b(false,' h')..(bA>0 and(b(false,' · nights: ')..bA)or''),448,24)a.text(16,c+36,b(false,'Energy needed: ')..bZ..b(false,' of ')..f.energy..b(false,' · rations: ')..(f.rations or 0),448,18)
c=c+70
if bA>0 then
c=a.wrap(f.tent and b(false,'You will sleep in your tent.')or b(false,'You will sleep in the open: cold, and easy to fall ill. A tent or a lift is safer.'),c,444,25)+6
if(f.rations or 0)<bA then c=a.wrap(b(false,'Fewer rations than nights.'),c,444,25)+6 end
end
else
c=a.wrap(b(false,'You cannot walk here: water is in the way. You need a boat, a bridge, a train or a plane.'),c,444,27)+10
end
local bJ=a.Items
if bJ and bJ.lease and m.S(a.sel)~=bJ.lease.cid then
c=a.wrap(b(false,'You will move out: rent for the days lived is settled when you leave.'),c,444,25)+6
end
c=B(c+8,330)if cO then
a.btn(8,c,464,72,b(false,'Walk'),function()local aE=a.sel
local cu=function()y.walkTo(aE)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(aE,cu)else cu()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if v.screens.transit then
if Q()and m.S(a.sel)then a.btn(8,c,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
a.btn(Q()and m.S(a.sel)and 244 or 8,c,Q()and m.S(a.sel)and 228 or 464,62,b(false,'Hitch a lift'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
end,
[85]=function(b,P,a)
return function()a.header(b(false,'What the map shows'))local az=a.ru and{'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Рельеф и лес','Температура','Номера дорог'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for k=1,7 do
a.btn(8,74+(k-1)*68,464,62,(a.on[k]and'●  'or'○  ')..az[k],function()a.on[k]=not a.on[k];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'●  'or'○  ')..b(false,'Plain map (draws faster)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;P.saveIndex()end)
a.bottom(a.go('map'))end
end,
[86]=function(b,y,a,m,x)
return function()a.header(a.debug and b(false,'Calendar (debug)')or b(false,'Weather by month'),m.shortPlace(a.sel)..' · '..a.stamp(0))local co=a.current()local cU=(m.Z(a.sel)==3 and m.O(a.sel)>=55)and 4 or m.Z(a.sel)
for N,dz in ipairs(a.calendar())do
local q=8+(N-1)%3*155;local c=80+x((N-1)/3)*118
local t=a.heat(a.sel)-a.temps[cU][co]+a.temps[cU][N]a.btn(q,c,152,110,nil,a.debug and function()a.date(N);m.updateRoutes();a.screen='map'end or nil)a.text(q+4,c+18,dz,144,19,true)
a.bold(q+4,c+52,(t>0 and'+'or'')..t..'°',144,25,true)if N==co then a.ink(q+16,c+94,120,7)end
end
a.wrap(b(false,'Frost and heat make the road harder and a night outside more dangerous.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b(false,'Live a month'),function()y.live(30)end);a.btn(244,630,228,54,b(false,'Week plan'),a.go('week_plan'))end
a.bottom(a.go('map'))end
end,
[87]=function(v,b,P,a)
return function()a.header(b(false,'Menu'))
local ah={{b(false,'Saves'),a.go('slots')},{b(false,'Worlds and finished lives'),function()a.open('roster',2)end},{b(false,'Side buttons'),a.go('keys')},{b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end},
{b(false,'Settings'),a.go('settings')},{b(false,'New life'),function()a.Guide.newGame()end},{b(false,'Exit to the start screen'),function()if a.playing()then P.saveSlot(0,true)end;a.home()end},{b(false,'Leave the game'),a.quit},
}for l,g in ipairs(ah)do a.btn(8,72+(l-1)*66,464,59,g[1],g[2])end
a.text(16,606,'Life17 '..v.ver..b(false,' · world #')..a.seed,448,18,true)a.bottom(a.go('map'))end
end,
[88]=function(b,P,a)
return function()a.header(b(false,'Settings'))local function bC()P.saveIndex()end
a.btn(8,80,464,70,b(false,'Language: English'),a.otherLang)a.btn(8,160,464,70,b(false,'Side buttons: what they do'),a.go('keys'))a.btn(8,240,464,70,b(false,'Map: ')..(a.mapLite and b(false,'plain, fast')or b(false,'detailed')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bC()end)
a.btn(8,320,464,70,b(false,'World events: ')..(a.noEvents and b(false,'off')or b(false,'on')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b(false,'Program status'),a.go('diagnostics'))a.btn(8,490,464,60,b(false,'Debug: ')..(a.debug and b(false,'on')or b(false,'off')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
end,
[89]=function(v,b,P,a,x)
return function()a.header(b(false,'Program status'))local cD=a.mem()local ah={{'Lua',tostring(_VERSION)},{b(false,'Version'),v.ver},{b(false,'Memory'),cD and(x(cD)..' KB')or'—'},
{b(false,'Memory peak'),a.highGC and(x(a.highGC)..' KB')or'—'},{b(false,'Code packed'),v.lean==nil and'—'or v.lean and b(false,'yes')or b(false,'no')},{b(false,'Reads and writes'),P.ioReads..' / '..P.ioWrites},
{b(false,'Save size'),P.lastSaveBytes..' B'},{b(false,'World'),'#'..a.seed..', '..(a.totalHex or 0)},}for l,g in ipairs(ah)do
local c=78+(l-1)*47
a.text(16,c,g[1],260,20);a.bold(280,c,g[2],184,20)a.line(14,c+36,466,c+36)end
a.btn(8,470,464,62,b(false,'Free memory'),function()
if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
end,
[90]=function(v,ag,b,c6,o,bs,a,x,I)
return function()local s=ag.topic and bs[ag.topic]if not s then
a.header(b(false,'How to play'))local n=#bs
local t=I(68,x(618/x((n+1)/2)))for k,h in ipairs(bs)do
local q,c=8+(k-1)%2*234,72+x((k-1)/2)*t
a.card(q,c,k==n and n%2==1 and 464 or 230,t-4,function()ag.topic=k end)
a.bold(q+12,c+7,o(h[1]),k==n and 440 or 210,19);a.text(q+12,c+t-33,o(h[2]),k==n and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(o(s[1]))local c=80
if s[3]then for T,d in ipairs(s[3])do local cP=#s[3]>=5;c=a.wrap(o(d),c,444,cP and 22 or 26)+(cP and 12 or 16)end
else
local aN=a.playing()and a.person.alive
local u=aN and ag.nextStep()local cf=0
for k,d in ipairs(c6)do
local cq=aN and d[3](a.person)a.box(14,c+2,20,20);if cq then a.ink(18,c+6,12,12)end
a.bold(46,c,o(d[1]),420,20)if not cq and cf<4 then cf=cf+1;c=a.wrapAt(o(d[2]),46,c+27,418,22,3)+8 else c=c+36 end
if k==u and d[4]and v.screens[d[4]]then a.btn(46,c,240,42,b(false,'Go there'),function()ag.topic=nil;if d[4]=='place'then a.open('place',3)else a.open(d[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b(false,'All topics'),function()ag.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b(false,'Next'),function()ag.topic=ag.topic%#bs+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[91]=function(ag,E,b,P,a,x)
return function()
local at=P.loadIndex()a.header(b(false,'Who will you be?'))local D={}for a3=1,at.nextHid do D[#D+1]=at.heroes[a3]end
if#D==0 then a.wrap(b(false,'Your heroes live here. Make the first one: name, face, abilities. The hero is kept and can begin as many lives as you like.'),90,444,28)end
local a8
a.Face.coarse=#D>5
for k,t in ipairs(D)do
if k>8 then break end
local q,c=8+(k-1)%2*234,68+x((k-1)/2)*116
if ag.hid==t.hid then a8=t end
a.card(q,c,230,110,function()ag.hid=t.hid end)if ag.hid==t.hid then a.box(q+3,c+3,224,104);a.box(q+4,c+4,222,102)end
a.Face.draw(q+8,c+18,0.76,t.note and t.note:find('%.')and t.note or a.Face.of(t),t.age)local bf,bi=t.name:match('^(%S+)%s*(.*)$')a.bold(q+92,c+14,bf or t.name,132,19);a.text(q+92,c+38,bi or'',132,18)a.text(q+92,c+64,a.years(t.age),132,17)local cl,n=1,0;for i=1,6 do if t.stats[i]>n then cl,n=i,t.stats[i]end end
a.text(q+92,c+85,E.statNames()[cl]..' '..n,134,15)end
a.Face.coarse=nil
local function cA()a.candidate=P.loadHeroTemplate(a8.hid);return a.candidate end
if a8 then
a.btn(8,540,464,66,b(false,'Play: ')..a8.name,function()cA();a.screen='new'end)
a.btn(8,612,228,52,b(false,'Edit'),function()cA();a.screen='creator'end)a.btn(244,612,228,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),a8.name..b(false,' will leave the list. Lives already started are kept.'),function()P.deleteHeroTemplate(a8.hid);ag.hid=nil end,b(false,'Remove'))
end)elseif#D>0 then a.text(16,560,b(false,'Tap a hero.'),448,20,true)end
a.btn(8,670,228,50,b(false,'Make a hero'),function()if#D>=P.maxHeroes then a.err=b(false,'No room left: remove somebody.');return end
E.reroll();a.screen='creator'end)a.btn(244,670,228,50,b(false,'Somebody at random'),function()E.reroll();a.screen='new'end)a.btn(8,728,464,62,b(false,'Back'),a.go(a.playing()and'menu'or'start'))end
end,
[92]=function(bH,ag,b,P,o,a)
return function()a.header(b(false,'Side buttons'),b(false,'choose a button, then an action'))
ag.key=ag.key or'up'for l,k in ipairs({'up','down'})do
local q=8+(l-1)*236
a.btn(q,74,228,70,'',function()ag.key=k end)a.bold(q+8,82,k=='up'and b(false,'Upper')or b(false,'Lower'),212,19,true)a.text(q+8,110,o(bH[a.keys[k]][2]),212,16,true)if ag.key==k then a.ink(q+8,134,212,5)end
end
local aU=math.ceil(#bH/2)for l,w in ipairs(bH)do
local q,c=8+(l>aU and 236 or 0),154+(l-1)%aU*52
a.btn(q,c,228,46,'',function()a.keys[ag.key]=l;a.sideOff=false;P.saveIndex()end)a.text(q+8,c+14,(a.keys[ag.key]==l and'● 'or'')..o(w[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'● 'or'○ ')..b(false,'Turn pages first, if there are any'),function()a.keys.page=not a.keys.page;P.saveIndex()end)a.wrap(b(false,'In questions the lower one is yes, the upper one no.'),642,444,21,1)
a.bottom(a.go('menu'))end
end}