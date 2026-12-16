local B=L17
do
local a=B.V
local J,F,v,z,ab=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b=a.L
local l,ay,cN,P,S,W,X,Q=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function H(T)return b(T[1],T[2])end
local function C()return a.elapsed or 0 end
local function x(g)return P.dice(g)end
local n={}a.Purse=n
local q
local function aV()return{g={},t=0}end
q=aV()n.short=a.money
local bO={care={{{false,'Doctors'},0.42,2.2},{{false,'Nurses, orderlies'},0.30,0.9},{{false,'Medicines, bandages'},0.16},{{false,'Repairs, heating, food'},0.12}},
edu={{{false,'Teachers'},0.62,1.3},{{false,'Caretakers'},0.12,0.6},{{false,'Books, heating, repairs'},0.26}},safe={{{false,'Policemen'},0.48,1.1},{{false,'Firemen'},0.26,1},{{false,'Cars, uniforms, radios'},0.26}},
clean={{{false,'Fitters, engineers'},0.28,1.1},{{false,'Sweepers, dustmen'},0.34,0.65},{{false,'Pipes, pumps, lorries'},0.38}},road={{{false,'Road workers'},0.46,0.9},{{false,'Gravel, asphalt, rollers'},0.54}},
social={{{false,'People on benefit'},0.72,0.25},{{false,'Carers, tutors'},0.16,0.8},{{false,'Food, coal for shelters'},0.12}},}n.STAFF=bO
local function bB(R)for E,ao in ipairs(X.LINES)do if ao[1]==R then return ao end end end
function n.staff(c,R,j)local ac,ad=bO[R][j],X.cost(c,bB(R))local ah=ad*ac[2]if not ac[3]then return nil,nil,z(ah)end
local aI=v(1,z(S.flow(c).wage*ac[3]))return ah>0 and v(1,z(ah/aI))or 0,aI,z(ah)end
function n.doctors(c)
local s=l.Cities()[c]if(s.d and s.d.doctors or 0)<=0 then return 0 end
return(n.staff(c,'care',1))end
n.sum=0
local function b4(e,bn)n.sum=ab(n.sum,0,v(0,bn))a.box(8,e,464,56);a.bold(16,e+12,a.dollars(n.sum),448,30,true)local function R(A,I,i,c4,bk)a.btn(8+A*93,e+62+I*54,i,50,c4,bk)end
local function aS(o)return function()n.sum=F(bn,n.sum*(o=='00'and 100 or 10)+(tonumber(o)or 0))end end
for I=0,2 do for A=0,2 do local o=tostring(I*3+A+1);R(A,I,89,o,aS(o))end end
R(0,3,89,'0',aS('0'));R(1,3,89,'00',aS('00'));R(2,3,89,b(false,'Erase'),function()n.sum=J(n.sum/10)end)
R(3,0,182,b(false,'Everything'),function()n.sum=bn end)R(3,1,182,b(false,'Half'),function()n.sum=J(bn/2)end)R(3,2,182,b(false,'One tenth'),function()n.sum=J(bn/10)end)R(3,3,182,b(false,'Clear'),function()n.sum=0 end)
return e+62+4*54+4
end
function n.noise(an,g)return ab(6+z(120*(g/v(1,an))^0.7),7,100)end
function n.steal(c,g)local d=a.person
local E,an=S.ensureCityGov(c)g=J(g)if S.mayorCid~=c or g<1 then return false,b(false,'Name the sum.')end
if g>an then return false,b(false,'The treasury does not hold that much.')end
return B.tx(function()local ar=g/v(1,an)S.treasury[c]=an-g;d.cash=d.cash+g
X.took=X.took+g;X.susp=F(100,X.susp+n.noise(an,g))
d.stress=F(100,(d.stress or 0)+4+J(ar*14))if ar>=0.3 then S.changeApproval(c,-J(ar*20))end
a.err=ar>=0.8 and b(false,'A paper clip is left in the safe. The accountant looks at it in silence. The audit is days away.')
or ar>=0.3 and b(false,'The suitcase barely shut. Teachers will be paid late and will ask why.')or ar>=0.05 and b(false,'Entered as "fountain repairs". The town has no fountain.')
or b(false,'Nobody noticed. It seems.')a.log(b(false,'Treasury'),b(false,'Taken for yourself: ')..a.dollars(g)..'.')return true
end)end
function n.term(c,at)return a.Code.term(c,at)end
function n.owed()return q.back and q.back[2]or 0 end
function n.clear()q.back=nil end
function n.owe(c,g)if g>0 then q.back={c,g}end end
function n.seize()local N,d=q.back,a.person
if not N then return 0 end
q.back=nil
local g=F(v(0,d.cash),N[2])if g<1 then return 0 end
d.cash=d.cash-g
if l.Cities()[N[1]]then local E,dt=S.ensureCityGov(N[1]);S.treasury[N[1]]=dt+g end
a.log(b(false,'Court'),b(false,'What was stolen went back to the treasury: ')..a.dollars(g)..'.')return g
end
local bP={{{false,'A night train, a false passport'},66,{false,'The passport belongs to a man with a moustache. You will have to grow one.'}},
{{false,'A smugglers\' boat'},84,{false,'Reliable, but they take a sixth of all you carry.'}},{{false,'An official visit'},78,{false,'Free and with a band. If nobody suspects you yet.'}},
}n.WAY=bP
function n.fare(j,c)if j==1 then return(S.flow(c).wage)*6 elseif j==2 then return v(50,J(a.person.cash/6))end
return 0
end
function n.chance(j)return ab(z((a.Odds.sneak(bP[j][2]))-X.susp*(j==3 and 0.75 or j==1 and 0.35 or 0.2)),5,95)
end
function n.havens(c)local bZ,y,e=l.Cities()[c].country,l.xy(l.cityHex(c))local aU={}for j,s in ipairs(l.Cities())do
if s.country~=bZ and not s.ghost then
local f,N=l.xy(l.cityHex(j));local w=(f-y)^2+(N-e)^2
local o=aU[s.country]if not o or w<o[2]then aU[s.country]={j,w}end
end
end
local aD={}for E,o in pairs(aU)do aD[#aD+1]=o end
table.sort(aD,function(f,N)return f[2]<N[2]or f[2]==N[2]and f[1]<N[1]end)for j=1,#aD do aD[j]=aD[j][1]end
while#aD>3 do aD[#aD]=nil end
return aD
end
local function dd(aA)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=l.cityHex(aA);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();l.updateRoutes()cN.onArrive(aA);if a.Store.swapActiveTown then a.Store.swapActiveTown(aA)end
end
function n.flee(c,j,aA)local d=a.person
if S.mayorCid~=c or l.S(a.hero)~=c then return false,b(false,'You must flee from your own town.')end
if not l.Cities()[aA or 0]then return false,b(false,'There is nowhere to flee: there are no other countries.')end
local a7,df,at=n.fare(j,c),n.chance(j),X.took
if d.cash<a7 then return false,b(false,'You need ')..a.dollars(a7)..'.'end
if not a.Week.spend(240)then return false,a.err end
return B.tx(function()d.cash=d.cash-a7;d.stress=F(100,(d.stress or 0)+15)local aN=at>0 and b(false,'Embezzlement')or b(false,'Desertion of office')local bj,ae=120+J(F(at,4000000)/4),at>0 and n.term(c,at)or 14
local bZ=l.Cities()[c].country
if a.Odds.hit(df)then
n.owe(c,at)dd(aA)local p=Q.openCase(c,aN,bj,ae,7);if a.Code.grand(c,at)then p.grand=1 end
X.fall(b(false,'The mayor left and did not return. Keys and half a cup of tea remain on the desk.'))
S.addFame(c,-60)if at>0 then q.hunt={bZ,at,C()+25+x(40)}end
if a.Past then a.Past.add(b(false,'Fled abroad with the treasury: ')..l.title(l.Cities()[aA])..', '..a.dollars(at)..'.',true)end
a.err=b(false,'The border is behind you. ')..l.title(l.Cities()[aA])..b(false,': a new town, an old suitcase. You cannot go home now: a court is waiting.')
a.log(b(false,'Flight'),a.err)a.screen='place'else
n.owe(c,at);n.seize()local p=Q.openCase(c,aN,bj,ae,3);if a.Code.grand(c,at)then p.grand=1 end
X.fall(b(false,'The mayor was taken off at the border together with the suitcase.'))
S.addFame(c,-40)a.err=j==1 and b(false,'The guard looked at the passport, at you, and asked where the moustache was. The money is taken, the trial is in three days.')
or j==2 and b(false,'The boat ran aground under a searchlight. The money is taken, the trial is in three days.')or b(false,'The band played while the suitcase was opened. The money is taken, the trial is in three days.')
a.log(b(false,'Flight'),a.err)a.screen='place'end
return true
end)end
P.add({p_hunt={t={false,'The man in a grey coat'},x={false,'He sits down opposite and puts your photograph on the table. "The town wants {m} back. I want less."'},
o={{{false,'Buy him off with a fifth'},function(d,f)local g=F(v(0,d.cash),J((tonumber(f.s)or 0)/5));d.cash=d.cash-g;if g>=J((tonumber(f.s)or 0)/10)then q.hunt=nil end
if q.hunt then q.hunt[3]=C()+30 end
return a.dollars(g)..(q.hunt and b(false,'. He counted it and winced: "I will be back."')or b(false,'. He tore the photograph up. He took the scraps with him.'))end},
{{false,'Leave through the kitchen'},function(d)d.energy=v(0,d.energy-15)if a.Odds.hit((a.Odds.sneak(62)))then if q.hunt then q.hunt[3]=C()+60+x(60)end;return b(false,'The cook showed you the back door and asked for the recipe of success. In a couple of months they will find you again.')end
local g=n.seize();q.hunt=nil;d.stress=F(100,(d.stress or 0)+25)return b(false,'A second one was waiting at the back door. They took all they found: ')..a.dollars(g)..'.'end},{{false,'Give back all that is left'},function(d)
local g=n.seize();q.hunt=nil;Q.legalCase=nil;d.stress=v(0,(d.stress or 0)-20)return b(false,'You gave back ')..a.dollars(g)..b(false,'. The case is closed. Sleep is easier, life is dearer.')end}}},
})local cM={0.8,1,1.3,1.7,2,2.5}local function cG(c,g)return 7*math.log(1+g/(2*S.flow(c).wage))/(cM[l.Cities()[c].class or 1]or 1)end
local cQ={{50,{false,'your name on a plaque'}},{500,{false,'an honorary citizen'}},{5000,{false,'a street named after you'}}}
function n.given(c)return q.g[c]or 0 end
function n.rank(c,g)local I
for E,o in ipairs(cQ)do if(g or n.given(c))>=o[1]*S.flow(c).wage then I=o end end
return I
end
function n.note(c,g)local aK=n.given(c)local ax=v(g>=20 and 1 or 0,z(cG(c,aK+g))-z(cG(c,aK)))
if aK>0 and g<20 then ax=0 end
local dm=n.rank(c,aK)q.g[c]=aK+g
S.addFame(c,ax)if S.mayorCid==c then S.changeApproval(c,F(15,z(ax/2)))end
local I=n.rank(c)if I and I~=dm then
a.log(b(false,'Gratitude'),l.title(l.Cities()[c])..': '..H(I[2])..'.')
if a.Past then a.Past.add(b(false,'Patron of ')..l.title(l.Cities()[c])..': '..H(I[2])..'.')end
return ax,I
end
return ax
end
local bK={{'town',{false,'Treasury'},{false,'The town decides what to spend it on. The roads will show.'}},
{'care',{false,'Hospital'},{false,'Medicines, doctors, beds. Health care improves while the money lasts.'}},{'edu',{false,'Schools'},{false,'Books, stoves, teachers. Schools stay open while the money lasts.'}},
{'clean',{false,'Parks'},{false,'Trees, sweepers, clean water. The town is cleaner while the money lasts.'}},{'poor',{false,'The poor'},{false,'A soup kitchen and coal for winter. Not all say thanks, but all remember.'}},
}n.GIFT=bK
function n.weeks(c,R,g)local ao=bB(R);if not ao then return 0 end
local A=v(1,S.base(c)*0.92*ao[3]*0.1)return F(104,J(g/A))end
function n.give(c,aj,g)local d=a.person
g=J(g)if g<1 then return false,b(false,'Name the sum.')end
if g>d.cash then return false,b(false,'Not enough money.')end
local E,an=S.ensureCityGov(c)return B.tx(function()d.cash=d.cash-g
local G
if aj=='town'then
S.treasury[c]=an+g
if S.mayorCid==c and X.took>0 then
local N=F(g,X.took);X.susp=v(0,X.susp-z(40*N/X.took));X.took=X.took-N
G=b(false,'The money is back in the safe. The accountant breathed out and went for tea.')else G=b(false,'The treasury received ')..a.dollars(g)..'.'end
elseif aj=='poor'then
if a.Power then a.Power.honor=a.Power.honor+F(5,1+J(g/200))end
d.mood=F(100,(d.mood or 60)+F(15,3+J(g/100)));d.stress=v(0,(d.stress or 0)-F(12,2+J(g/100)))local c9=J(g/v(0.2,S.flow(c).wage/60))G=b(false,'Enough for meals: ')..a.num(c9)..b(false,'. The queue is polite, the soup is thick.')
else
local i=n.weeks(c,aj,g)if i>=1 then
local f=S.acts[c]or{};S.acts[c]=f
local k=f[aj]f[aj]={v(k and k[1]or 0,i>=26 and 2 or 1),F(104,(k and k[1]>0 and k[2]or 0)+i)}ay.refresh();W.touch()G=b(false,'It will last, weeks: ')..f[aj][2]..'.'
else G=({care=b(false,'They bought bandages and a thermometer. Your name is on the thermometer.'),edu=b(false,'They bought a globe. They are looking for where you come from.'),clean=b(false,'They planted a lime tree. The first dog has approved it.')})[aj]end
end
local ax,I=n.note(c,g)a.err=G..(ax>0 and b(false,' Fame +')..ax..'.'or'')..(I and b(false,' You now have: ')..H(I[2])..'.'or'')a.log(b(false,'Patron'),l.title(l.Cities()[c])..': '..a.dollars(g)..'. '..G)n.sum=0
return true
end)end
function n.go(db,f)n.mode,n.arg,n.sum,n.way,n.to,n.from=db,f,0,1,1,a.screen
n.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function b_()local N=n.back or{'politics'};a.screen=N[1];a.filter=N[2]end
local function aR(bk)return function()local ag,V=bk();if not ag then a.err=V or b(false,'Not now.')end end end
local function ap(e,f,N,A)a.text(16,e,f,292,18);if N then a.bold(312,e,N,152,19,true)end;if A then a.text(16,e+24,A,448,16)end end
local function bq(g)local G=string.format('%.1f',g):gsub('%.0$','');return b(false,G)..'%'end
local aO={}function aO.flow(c,s)
local t=S.flow(c)local cE,an=S.ensureCityGov(c)local cC,bI,cz=S.cityBudgetNumbers(c)local av=W.revenue(c)local _=cC-v(0,av)local aT=t.people+t.firms+t.land
a.header(b(false,'The town\'s money'),l.title(s)..b(false,' · treasury ')..n.short(an))
local e=78
a.bold(16,e,b(false,'Comes in a week ')..n.short(cC),448,21);e=e+32
ap(e,b(false,'From wages, ')..bq(cE*0.6),n.short(_*t.people/aT),a.num(t.work)..b(false,' people earn on average ')..a.dollars(t.wage));e=e+50
ap(e,b(false,'From firms, ')..bq(cE*0.25),n.short(_*t.firms/aT),b(false,'firms ')..a.num(s.firms or 0)..b(false,', they sell for ')..n.short(t.sales));e=e+50
ap(e,b(false,'From land and houses'),n.short(_*t.land/aT));e=e+28
if av>0 then ap(e,b(false,'Town buildings'),n.short(av));e=e+28 end
a.line(16,e+2,464,e+2);e=e+12
a.bold(16,e,b(false,'Goes out a week ')..n.short(bI),448,21);e=e+32
for E,ao in ipairs(X.LINES)do
a.card(8,e-4,464,38,function()n.mode,n.arg,n.up='line',ao[1],'flow'end)
a.text(18,e+4,H(ao[2]),270,18);a.bold(300,e+4,n.short(X.cost(c,ao)),130,19,true);a.bold(448,e+2,'›',20,22)e=e+42
end
if av<0 then ap(e,b(false,'Town buildings'),n.short(-av));e=e+28 end
if X.debt>0 and S.mayorCid==c then ap(e,b(false,'The loan'),n.short(X.debtWk or 0));e=e+28 end
a.bold(16,e+4,b(false,'Result of the week ')..(cz>=0 and'+'or'')..n.short(cz),448,20)end
function aO.line(c,s)local ao=bB(n.arg)or X.LINES[1]local R=ao[1]a.header(H(ao[2]),l.title(s)..b(false,' · money ')..X.level(c,R)..'%')
a.bold(16,80,b(false,'A week ')..a.dollars(X.cost(c,ao)),448,24)local e=124
if X.cost(c,ao)==0 then e=a.wrap(b(false,'The town pays nothing for this now: there are no such places or the money is stopped.'),e,444,24)
else for j,ac in ipairs(bO[R])do
local g,aI,ah=n.staff(c,R,j)a.card(8,e,464,74)a.bold(18,e+9,H(ac[1]),300,20);a.bold(322,e+9,n.short(ah),140,20,true)a.text(18,e+42,g and(a.num(g)..b(false,' people · ')..a.dollars(aI)..b(false,' a week each'))or b(false,'things, not people'),440,18)
e=e+82
end end
a.wrap(b(false,'The average wage in town is ')..a.dollars(S.flow(c).wage)..b(false,' a week. Cut the money and there will be fewer people.'),e+8,444,24)end
function aO.steal(c,s)
local E,an=S.ensureCityGov(c)an=v(0,an)a.header(b(false,'Take from the treasury'),b(false,'in the treasury ')..a.dollars(an))local e=a.wrap(X.took>0 and b(false,'You have already taken ')..a.dollars(X.took)..'. '..b(false,'How much more?')or b(false,'How much? The bigger the part of the treasury, the sooner it is missed.'),80,444,25,3)+8
e=b4(e,an)local g=n.sum
local ar=g/v(1,an)a.bold(16,e+6,g<1 and' 'or ar>=0.5 and b(false,'Noticed almost at once. Have you a place to flee?')or ar>=0.15 and b(false,'It will be noticed soon')or ar>=0.03 and b(false,'It may be noticed')or b(false,'It will be lost in the papers'),448,19)
a.btn(8,e+38,464,64,g>0 and b(false,'Take ')..a.dollars(g)or b(false,'Enter the sum'),function()if g<1 then a.err=b(false,'Enter the sum.');return end
a.confirm(b(false,'Take ')..a.dollars(g)..'?',b(false,'The money is yours until the audit. Then a trial, up to ')..a.Code.threat(c,X.took+g)..b(false,', and what was stolen is taken back.'),aR(function()local ag,V=n.steal(c,g);if ag then n.sum=0 end;return ag,V end),b(false,'Take'))
end)end
function aO.gift(c,s)local d=a.person
local I=n.rank(c)a.header(b(false,'A gift to the town'),b(false,'you have ')..a.dollars(d.cash)..(n.given(c)>0 and b(false,' · given so far ')..n.short(n.given(c))or''))
if I then a.text(16,112,b(false,'The town remembers: ')..H(I[2]),448,19)else a.text(16,112,b(false,'A hundred or ten thousand: you name the sum.'),448,19)end
local cy={}for j,O in ipairs(bK)do cy[j]=H(O[2])end
a.tabs(cy)local O=bK[a.filter]local e=a.wrap(H(O[3]),210,444,24,2)+8
e=b4(e,v(0,d.cash))local i=n.weeks(c,O[1],n.sum)if bB(O[1])and n.sum>0 then a.text(16,e+2,i>=1 and b(false,'Enough for weeks: ')..i or b(false,'A trifle for such a town, but they will say thanks.'),448,18)end
a.btn(8,e+30,464,62,n.sum>0 and b(false,'Give ')..a.dollars(n.sum)or b(false,'Enter the sum'),aR(function()return n.give(c,O[1],n.sum)end))end
function aO.great(c,s)local i,d=n.arg,a.person
if not i or i.e then b_();return end
a.header(a.Great.name(i),b(false,'you have ')..a.dollars(d.cash))local e=a.wrap(b(false,'The whole work costs ')..a.dollars(a.Great.total(i.c,i.k))..b(false,'. Your money speeds it up and your name goes into the book of donors.'),80,444,25,3)+8
e=b4(e,v(0,d.cash))a.btn(8,e+20,464,64,n.sum>0 and b(false,'Give ')..a.dollars(n.sum)or b(false,'Enter the sum'),function()if n.sum<1 then a.err=b(false,'Enter the sum.')elseif a.Great.give(i,n.sum)then b_()end
end)end
function aO.flee(c,s)
local d=a.person
a.header(b(false,'Flee abroad'),b(false,'you carry ')..a.dollars(d.cash)..b(false,' · from the treasury ')..n.short(X.took))local e=78
local am=n.havens(c)if#am==0 then a.wrap(b(false,'No other countries are left in this world. There is nowhere to flee.'),e,444,26);return end
n.to=ab(n.to or 1,1,#am)a.bold(16,e,b(false,'Where to'),448,20);e=e+30
for j,A in ipairs(am)do
a.card(8,e,464,54,function()n.to=j end)if n.to==j then a.ink(8,e,8,54)end
a.bold(26,e+5,l.title(l.Cities()[A]),430,19);a.text(26,e+29,l.title(l.Countries()[l.Cities()[A].country]),430,16)
e=e+60
end
a.bold(16,e+4,b(false,'How'),448,20);e=e+34
for j,o in ipairs(bP)do
a.card(8,e,464,92,function()n.way=j end)if n.way==j then a.ink(8,e,8,92)end
local a7=n.fare(j,c)a.bold(26,e+6,H(o[1]),430,19)a.wrapAt(H(o[3]),26,e+29,430,19,2)a.text(26,e+69,b(false,'chance ')..n.chance(j)..'% · '..(a7>0 and a.dollars(a7)or b(false,'free')),430,16)
e=e+98
end
a.btn(8,e+2,464,56,b(false,'Flee'),function()local aA=am[n.to]a.confirm(b(false,'Flee?'),l.title(l.Cities()[aA])..'. '..b(false,'Chance ')..n.chance(n.way)..b(false,'%. You will not be able to come home: a court waits there. If you are caught, the money is taken.'),aR(function()return n.flee(c,n.way,aA)end),b(false,'Flee'))
end)end
local function aX()local c=n.mode=='great'and n.arg and n.arg.c or(n.mode=='flow'or n.mode=='line')and(S.mayorCid>0 and S.mayorCid or W.cid)or l.S(a.hero)if n.mode=='flow'and n.back and n.back[1]=='town_sum'then c=W.cid or c end
local s=c and l.Cities()[c]
if not s or s.ghost or not aO[n.mode or'']or(n.mode=='steal'or n.mode=='flee')and S.mayorCid~=c then a.screen=a.hero and l.S(a.hero)and'place'or'map';return end
aO[n.mode](c,s)if a.screen~='purse'then return end
a.bottom(function()if n.mode=='line'and n.up then n.mode,n.up=n.up,nil else b_()end end)
end
local function bu(d)if q.back and not q.hunt and not Q.legalCase and not a.jailed()then q.back=nil end
local K=q.hunt
if K and not a.noEvents and not a.jailed()and C()>=K[3]and l.S(a.hero)and l.Cities()[l.S(a.hero)].country~=K[1]then
if P.push('p_hunt',{c=l.S(a.hero),m=a.dollars(K[2]),s=K[2]})then K[3]=C()+45 end
end
end
B.reg('purse',{reset=function()q=aV();n.mode,n.sum,n.up,n.back=nil,0,nil,nil end,week_end=bu,extra=function()return q end,setExtra=function(y)q=aV();for j,T in pairs(y)do q[j]=T end;local O={};for j,T in pairs(q.g or{})do O[tonumber(j)or j]=T end;q.g=O end,
screens={purse=aX},})
end
do
local a=B.V
local J,F,v,z,ab=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b=a.L
local l,Q,r,P,aF,S=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local x=P.dice
local function H(T)return b(T[1],T[2])end
local function C()return a.elapsed or 0 end
local u={};a.Code=u
local M,be=365,99999
u.YEAR,u.EVER=M,be
function u.law(aG)aG=aG or 1
local function I(o,g)return a.roll(aG*131+17,870+o,g)end
local G=I(1,10)local aC=G<=3 and 1 or G<=7 and 2 or 3
local ac=I(2,10)
local a8=ac<=2 and 1868+I(3,50)or ac<=8 and 1920+I(3,75)or 9999
if aC==3 then a8=a8+25 elseif aC==1 then a8=a8-15 end
local c5=not(aC==1 and a.year>=1975)return{harsh=aC,death=a.year<a8,gone=a8,life=c5,top=aC==1 and 21 or aC==2 and 25 or 30,
k=aC==1 and 0.7 or aC==2 and 1 or 1.4,board=aC==1 and 12 or aC==2 and 18 or 25}end
local function dv(g,f,N,A)local V,j=g%10,g%100;return g..' '..(V==1 and j~=11 and f or V>=2 and V<=4 and(j<12 or j>14)and N or A)end
function u.span(w)if w>=90000 then return b(false,'for life')end
if w<60 then return w..b(false,' days')end
local e=J(w/M);local V=J((w-e*M)/30.5)local G=e>0 and(a.ru and dv(e,'год','года','лет')or e..(e==1 and' year'or' years'))or''if V>0 and e<10 then G=G..(G~=''and' 'or'')..(a.ru and V..' мес.'or V..(V==1 and' month'or' months'))end
return G
end
local aM={{{false,'Murder'},15*M,1},{{false,'Violent felony'},15*M,1},{{false,'Armed raid'},6*M},{{false,'Assault & raid'},2*M},{{false,'An attempted raid'},300},{{false,'Robbery'},500},{{false,'Attempted robbery'},120},{{false,'Robbery and extortion'},4*M},
{{false,'Extortion'},300},{{false,'Threats and extortion'},240},{{false,'Burglary'},270},{{false,'Illegal enterprise'},300},{{false,'Attempted bribery'},60},{{false,'Bribery'},150},{{false,'Corruption'},2*M},
{{false,'Desertion'},2*M,2},{{false,'Carrying stolen goods'},60},{{false,'Keeping stolen goods'},90},{{false,'Confession'},200},{{false,'A tip from a former partner'},M},
}local function aH(G)for E,j in ipairs(aM)do if H(j[1])==G then return j end end end
function u.theft(c,g)local s=l.Cities()[c]local aI=v(500,(a.Civic.meanWeeklyWage(s)or 40)*52)return z(1.2*M*(v(0,g)/aI)^0.5)end
function u.term(c,g)return ab(u.theft(c,g),45,30*M)end
function u.grand(c,g)return g>=S.base(c)*2 end
function u.threat(c,g)local L=u.law(l.Cities()[c].country)if u.grand(c,g)and L.harsh==3 and L.death then return b(false,'the death penalty')end
local w=u.term(c,g)*L.k*1.25
if L.life and w>L.top*M then return b(false,'prison for life')end
w=F(z(w),L.top*M)if not a.ru then return u.span(w)end
local e=J(w/M+0.5)return e>=1 and e..(e%10==1 and e%100~=11 and' года тюрьмы'or' лет тюрьмы')or J(w/30)..' мес. тюрьмы'end
function Q.openCase(c,aN,bj,ae,by)local j=aH(aN)
if j then ae=v(ae,j[2])end
local d=a.person
ae=z(ae*(1+0.25*F(4,r.terms)))if d and(d.probation or 0)>C()then ae=ae+v(10,J(ae/4));d.probation=nil end
if a.Mayor then a.Mayor.onCase(aN,ae)end
local s=l.Cities()[c]local aG=s and s.country or 1
local p=Q.legalCase
if p and p.country==aG then
if not p.charge:find(aN,1,true)then p.charge=p.charge..', '..a.lower(aN)end
p.fine=p.fine+bj
p.prisonDays=v(p.prisonDays,ae)+J(F(p.prisonDays,ae)/2)else
p={country=aG,cid=c,charge=aN,dueDay=C()+(by or 3),fine=bj,prisonDays=ae,hasLawyer=false}
Q.legalCase=p
end
if j and j[3]==1 then p.kills=(p.kills or 0)+1 end
if j and j[3]==2 and a.Army and a.Army.war()then p.war=1 end
return p
end
function u.capital(p,L)L=L or u.law(p.country)return L.death and((p.kills or 0)>=2 or L.harsh>=2 and(p.kills or 0)>=1 or p.war==1 or L.harsh==3 and p.grand==1)or false
end
function u.range(p)local L=u.law(p.country)local w=p.prisonDays*L.k*u.soft(p)local f,N=z(w*0.75),z(w*1.25)local dj=N>L.top*M or(p.kills or 0)>=1
return F(f,L.top*M),F(N,L.top*M),u.capital(p,L)and'death'or dj and L.life and(N>L.top*M or(p.kills or 0)>=2 or L.harsh>=2)and'life'or nil
end
function u.soft(p)local j=1
if p.hasLawyer then j=j*(p.star and 0.6 or 0.78)end
if p.speech then j=j*(p.speech>=26 and 0.6 or p.speech>=16 and 0.75 or p.speech>0 and 0.88 or 1.1)end
if p.plea=='guilty'then j=j*0.7 elseif p.plea=='back'then j=j*0.55 end
return j
end
function u.fee(p,az)return z((35+F(p.prisonDays,25*M)*0.25)/5)*5*(az and 4 or 1)end
local da=Q.mercy
function Q.mercy(p)local g,du=da(p)local O=p.prisonDays>10*M and 0.45 or p.prisonDays>2*M and 0.65 or p.prisonDays>200 and 0.85 or 1
if p.plea then O=0 end
return z((g+(p.star and 10 or 0))*O),du
end
local function aw(Y,G)a.log(b(false,'Court'),G);if Y then Y.stopReason=G end;a.err=G end
local function bA(d,ae,aH,p)Q.prisonDays=ae;Q.servedDays=0
d.traits=d.traits or{};d.traits.record=true
Q.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
r.enter(ae)r.kind,r.kills,r.crime,r.co,r.day=aH,p.kills,p.charge,p.country,C()r.kill=aH=='death'and C()+90+x(60)or nil
r.app,r.beg=nil,nil
P.push('law_said',{m=p.charge,s=aH or u.span(ae),d=ae})
if#P.q>1 then table.insert(P.q,1,table.remove(P.q))end
end
u.jail=bA
local function c6(p,L)local g=p.kills or 0;return g>=2 and 50 or g==1 and(L.harsh==3 and 35 or L.harsh==2 and 14)or 0 end
function u.verdict(d,Y)local p=Q.legalCase
local L=u.law(p.country)
if aF.hit((Q.mercy(p)))then
Q.legalCase=nil;aF.xp(6)if a.Purse then a.Purse.clear()end
return aw(Y,b(false,'The court acquitted you: ')..p.charge..b(false,'. The judge asked you to keep out of his sight.'))
end
local w=z(p.prisonDays*L.k*u.soft(p)*(0.75+x(50)/100))local cS=u.capital(p,L)local c2=not d.probation and r.terms==0 and not(d.traits and d.traits.record)if cS and x(100)<=(L.harsh==3 and 60 or 35)*u.soft(p)+((p.kills or 0)>=2 and 20 or 0)then bA(d,be,'death',p);return aw(Y,b(false,'The court sentenced you to death. There is time for an appeal and a petition.'))end
if L.life and(w>L.top*M or x(100)<=c6(p,L)*u.soft(p))then bA(d,be,'life',p);return aw(Y,b(false,'The sentence: prison for life.'))end
w=F(w,L.top*M)if c2 and w<=90 and d.cash<p.fine then
Q.legalCase=nil;d.probation=C()+180
return aw(Y,b(false,'First offence: a suspended sentence. Keep clean for half a year or it will be added.'))elseif d.cash>=p.fine and w<=21 or p.hasLawyer and w<=120 and a.roll(p.cid,C(),10)<=Q.countryLaw(p.country).courtIndep then
local g=F(d.cash,w<=21 and p.fine or p.fine+w*4)d.cash=d.cash-g;Q.legalCase=nil
return aw(Y,b(false,'The court was content with a fine: ')..a.dollars(g)..'.')end
bA(d,v(1,w),nil,p)aw(Y,b(false,'The sentence: ')..u.span(w)..b(false,' in prison.'))
end
function Q.hearing(d,Y)local p=Q.legalCase
if not p or Q.prisonDays>0 then return end
if l.C(a.hero)~=p.country then
if not p.absent and C()>=p.dueDay+30 then
p.absent=C();p.prisonDays=z(p.prisonDays*1.15)+7;p.fine=J(p.fine*1.5)if Y then Y.stopReason=b(false,'Tried in absence: a harsher sentence waits if you return.')end
elseif p.absent and not p.kills and C()>(tonumber(p.absent)or p.dueDay)+u.limit(p)then
Q.legalCase=nil
aw(Y,b(false,'The case is too old now: nobody at home is looking for you. The detective even sent a postcard.'))
end
return
end
if C()<p.dueDay then return end
if p.prisonDays>60 and not p.asked and not a.noEvents then
p.asked=1
if P.push('law_day',{c=p.cid,m=p.charge})then return end
end
u.verdict(d,Y)end
function u.limit(p)return ab(p.prisonDays,3*M,15*M)end
P.add({law_day={must=true,t={false,'The day of the trial'},x={false,'The room is full and somebody brought sandwiches. The clerk reads: {m}. The judge looks up: "What does the accused say?" By morning the court will decide.'},
o=function(d)local p=Q.legalCase or{prisonDays=1,cid=1,country=1}local k={{{false,'Not guilty. Let the defence speak'},function()if p.speech or p.hasLawyer then return b(false,'They spoke for a long time. One juror wept, another counted flies.')end
p.speech=aF.hit((aF.calc(25,{{k=5,w=5},{k=4,w=3}})))and 8 or-6
return p.speech>0 and b(false,'With no lawyer you spoke yourself. It came out short and human.')or b(false,'With no lawyer you spoke yourself. The judge looked at the clock twice.')end},
{{false,'I am guilty and I am sorry'},function()p.plea='guilty';return b(false,'The room went quiet. There will be no acquittal, but the term will be shorter.')end}}
local bE=a.Purse and a.Purse.owed()or 0
if bE>0 and d.cash>=bE*0.5 then k[3]={{'Вернуть деньги: '..a.dollars(F(d.cash,bE)),'Give the money back: '..a.dollars(F(d.cash,bE))},function()a.Purse.seize();p.plea='back';p.grand=nil;return b(false,'The suitcase went back to the treasury. The judge smiled for the first time that day.')end}end
return k
end},law_said={must=true,jail=true,quiet=true,t={false,'The sentence'},x={false,'{m}. All rose, even those asleep. The judge read evenly, without commas.'},o=function(E,f)
local G=f.s=='death'and b(false,'Death. In three or four months it will be carried out. Before that you may appeal and ask for a pardon. Or leave earlier.')
or f.s=='life'and b(false,'Prison for life. The board will hear you for the first time in many years. You may appeal.')or b(false,'The term: ')..tostring(f.s)..b(false,'. You may appeal within a month.')
return{{{false,'Hear it standing'},function()return G end},{{false,'Ask to hear it again'},function()return G..b(false,' They repeated it. It was the same.')end}}end},law_eve={must=true,jail=true,quiet=true,t={false,'The last evening'},x={false,'The guard brought tea in a glass instead of a mug and stayed a while. Tomorrow morning. Outside somebody is learning the accordion.'},
o={{{false,'Write home'},{stress=-20,mood=10},{false,'The letter came out long. There is not a word in it about tomorrow.'}},{{false,'Listen to the accordion'},{stress=-15},{false,'By night the tune came right.'}}}},
})local function aW(g,G)r.kind,r.kill=nil,nil
r.total=r.served+g;Q.prisonDays=v(1,g)a.log(b(false,'Court'),G);a.err=G
end
function u.appeal(az)local d=a.person
if r.app then return false,b(false,'The appeal has been heard.')end
if not r.kind and C()-(r.day or-99)>31 then return false,b(false,'The month for an appeal has passed.')end
local ad=u.appealFee(az)if d.cash<ad then return false,b(false,'You need ')..a.dollars(ad)..'.'end
return B.tx(function()
d.cash=d.cash-ad;r.app=1
local g=u.appealOdds(az)if not aF.hit(g)then a.err=b(false,'The appeal was rejected. A handsome paper, with a crest.');a.log(b(false,'Court'),a.err);return true end
local L=u.law(r.co)
if r.kind=='death'and L.life then r.kind,r.kill='life',nil;a.err=b(false,'Death was replaced by prison for life.');a.log(b(false,'Court'),a.err)elseif r.kind then aW(z(L.top*M*0.8),b(false,'The higher court set another term: ')..u.span(z(L.top*M*0.8))..'.')
else local w=v(1,z(Q.prisonDays*(0.45+x(30)/100)));aW(w,b(false,'The higher court cut the term. Left: ')..u.span(w)..'.')end
return true
end)end
function u.appealFee(az)return z((60+F(r.total,25*M)*0.15)/5)*5*(az and 4 or 1)end
function u.appealOdds(az)return ab(14+Q.countryLaw(r.co).courtIndep*3+(az and 22 or 0)+aF.s(4)*2,5,80)end
function u.begOdds()local d,e=a.person,r.served/M
return ab(z(6+e*3+aF.fame(l.S(a.hero))/8+(r.guard-50)/5+(d.vet and 8 or 0)-(r.kills or 0)*8+((d.mood or 50)>60 and 2 or 0)),2,70)
end
function u.beg()if r.beg and C()-r.beg<180 then return false,b(false,'Petitions are read twice a year. Days until the next: ').. 180-(C()-r.beg)..'.'end
return B.tx(function()r.beg=C()if not aF.hit(u.begOdds())then a.err=b(false,'The answer: "Considered." There is nothing else in the letter.');return true end
if r.kind=='death'then r.kind,r.kill='life',nil;a.err=b(false,'A pardon: prison for life instead of death.');a.log(b(false,'Court'),a.err)elseif r.kind=='life'then aW(15*M,b(false,'A pardon: fifteen years left instead of life.'))
else aW(v(1,J(Q.prisonDays/2)),b(false,'A pardon: what was left is cut by half.'))end
return true
end)end
function u.board()if r.kind=='death'then return be end
if r.kind=='life'then return u.law(r.co).board*M end
return z(r.total*(r.total>8*M and 0.66 or 0.5))end
function u.day(d,Y)if r.kind then Q.prisonDays=be end
if r.kill then
if C()>=r.kill-1 and not r.eve and not a.noEvents then r.eve=1;P.push('law_eve',{})end
if C()>=r.kill and not(P.q[1]and P.q[1].k=='law_eve')then
r.kill=nil
if x(100)<=8 then r.kind='life';aw(Y,b(false,'At dawn a courier came, out of breath and without a hat: the execution is off. Now it is for life.'));return end
d.alive=false;d.health=0;d.deathCause='verdict';Q.prisonDays=0
Q.checkDeathBio()return
end
end
if r.served%90==0 and r.served>0 and x(28)==1 and r.kind~='death'then
if r.kind=='life'then aW(20*M,b(false,'An amnesty: life was replaced by twenty years.'))
elseif(r.kills or 0)>0 then aW(v(1,z(Q.prisonDays*0.8)),b(false,'An amnesty: the term is a fifth shorter.'))else aW(Q.prisonDays<M and 1 or z(Q.prisonDays*0.6),b(false,'An amnesty: the country is celebrating and terms are cut.'))end
if Y then Y.stopReason=a.err end
end
end
function u.left()if r.kill then return b(false,'execution in days: ')..v(0,r.kill-C())end
if r.kind=='life'then return b(false,'for life · served ')..u.span(r.served)end
return b(false,'left ')..u.span(Q.prisonDays)..b(false,' of ')..u.span(v(r.total,Q.prisonDays+r.served))
end
local function bT()a.screen=a.jailed()and'prison'or'law'end
local function dl()if not a.jailed()then bT();return end
a.header(b(false,'Appeals and petitions'),u.left())local e=a.wrap(b(false,'Sentence: ')..(r.crime or b(false,'a debt'))..'. '..(r.kind=='death'and b(false,'Death.')or r.kind=='life'and b(false,'Prison for life.')or u.span(r.total)..'.'),76,444,25,3)+10
local function aR(bk)return function()local ag,V=bk();if not ag then a.err=V end end end
a.bold(16,e,b(false,'Appeal'),448,20)local cw=not r.kind and C()-(r.day or-99)>31
e=a.wrap(r.app and b(false,'It has been heard; they do not take a second one.')or cw and b(false,'An appeal is taken in the first month. It has passed.')
or b(false,'One try. If it works: the term is halved, death becomes life, life becomes a term.'),e+28,444,23)+6
if not r.app and not cw then
a.btn(8,e,464,56,b(false,'An ordinary lawyer · ')..a.dollars(u.appealFee())..' · '..u.appealOdds()..'%',aR(function()return u.appeal()end))
a.btn(8,e+62,464,56,b(false,'A famous one · ')..a.dollars(u.appealFee(true))..' · '..u.appealOdds(true)..'%',aR(function()return u.appeal(true)end));e=e+128
end
a.bold(16,e,b(false,'Ask for a pardon'),448,20)e=a.wrap(b(false,'Free, twice a year. Years served, fame, war service and good terms with the guards help.'),e+28,444,23)+6
a.btn(8,e,464,56,b(false,'Write a petition · ')..u.begOdds()..'%',aR(u.beg));e=e+70
a.bold(16,e,b(false,'Parole'),448,20)local N=u.board()-r.served
e=a.wrap(r.kind=='death'and b(false,'The board does not hear those sentenced to death.')or N>0 and b(false,'The board will hear you in: ')..u.span(N)..'.'or b(false,'The board is ready to hear you.'),e+28,444,23)+6
if N<=0 then a.btn(8,e,464,56,b(false,'Ask for parole'),aR(r.parole))end
a.bottom(bT)end
local function cW()local aG=l.C(a.hero)local L=u.law(aG)a.header(b(false,'The criminal code'),l.title(l.Countries()[aG]or{})or'')
local e=a.wrap((L.harsh==1 and b(false,'The laws are mild. ')or L.harsh==2 and b(false,'The laws are ordinary. ')or b(false,'The laws are stern. '))..(L.death and b(false,'There is a death penalty: for murder')..(L.harsh==1 and b(false,' of several people')or'')..b(false,', desertion in war')..(L.harsh==3 and b(false,' and stealing a whole treasury. ')or'. ')or b(false,'There is no death penalty. '))
..(L.life and b(false,'There is prison for life. ')or b(false,'There is no prison for life. '))..b(false,'The longest term: ')..u.span(L.top*M)..'.',74,444,24)+10
local c=l.S(a.hero)or 1
local bc=(a.Civic.meanWeeklyWage(l.Cities()[c])or 40)
local dn={{{false,'Petty theft'},12},{{false,'Burglary'},270},{{false,'Robbery'},500},{{false,'Armed raid'},6*M},{{false,'Murder'},15*M},{{false,'Bribes in office'},2*M},{{false,'Illegal business'},300},{{false,'Desertion'},2*M},
{{'Казна: взять '..a.money(bc*52),'Treasury: taking '..a.money(bc*52)},u.theft(c,bc*52)},{{'Казна: взять '..a.money(bc*5200),'Treasury: taking '..a.money(bc*5200)},u.theft(c,bc*5200)},}for E,I in ipairs(dn)do
a.text(16,e,H(I[1]),270,18);a.bold(290,e,'~ '..u.span(F(L.top*M,v(1,z(I[2]*L.k)))),182,18);a.line(14,e+25,466,e+25);e=e+30
end
a.wrap(b(false,'A second term is a quarter longer. Several cases add up. A confession, a lawyer, a speech and giving the money back shorten it. Abroad a case grows old: in some years it is closed if nobody died.'),e+6,444,22)
a.bottom(bT)end
function u.card(p,e)local d=a.person
local f,N,bb=u.range(p)a.card(8,e,464,118)a.bold(16,e+8,b(false,'Case: ')..p.charge,444,19)a.text(16,e+36,b(false,'Term: ')..(f>=N and u.span(N)or u.span(f)..' – '..u.span(N))..(N<=30 and b(false,' or a fine of ')..a.dollars(p.fine)or''),444,17)
a.text(16,e+60,bb=='death'and b(false,'The death penalty is possible')or bb=='life'and b(false,'Prison for life is possible')or b(false,'No highest measure here'),444,17)local w=p.dueDay-C()
a.text(16,e+86,p.absent and b(false,'convicted in absence, do not go home')or w>0 and b(false,'hearing in ')..w..b(false,' d')or b(false,'the court is waiting'),444,17)e=e+126
if not p.hasLawyer then
local function ct(az)return function()
local g=u.fee(p,az)if d.cash<g then a.err=b(false,'You need ')..a.dollars(g)..'.';return end
B.tx(function()d.cash=d.cash-g;p.hasLawyer=true;p.star=az and 1 or nil end)end end
a.btn(8,e,228,58,b(false,'Lawyer · ')..a.money(u.fee(p)),ct());a.btn(244,e,228,58,b(false,'Famous · ')..a.money(u.fee(p,true)),ct(true))
else a.text(16,e+16,p.star and b(false,'The famous lawyer is sharpening a pen.')or b(false,'Your lawyer is preparing.'),448,18)end
e=e+64
if Q.defend and not p.speech then a.btn(8,e,464,58,b(false,'Prepare your own speech · 2 h'),Q.defend);e=e+66 end
local c8,de=Q.mercy(p);a.text(16,e,b(false,'Acquittal: ')..c8..b(false,' of 100 · ')..aF.why(de,2),448,15)return e+24
end
B.reg('code',{extra=function()return{k=r.kind,n=r.kills,c=r.crime,o=r.co,d=r.day,x=r.kill,a=r.app,b=r.beg,e=r.eve}end,
setExtra=function(y)r.kind,r.kills,r.crime,r.co,r.day,r.kill,r.app,r.beg,r.eve=y.k,y.n,y.c,y.o,y.d,y.x,y.a,y.b,y.e end,reset=function()r.kind,r.kills,r.crime,r.co,r.day,r.kill,r.app,r.beg,r.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=dl,law_code=cW},})
end
do
local a=B.V
local J,F,v,z,ab=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,a0=a.L,a.roll
local l,ay,bg,P,a3,bf,au,bQ,aq=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local x=P.dice
local function H(T)return b(T[1],T[2])end
local function C()return a.elapsed or 0 end
local function as(c)return l.title(l.Cities()[c])end
local function aJ(d,bp,ds)d.mood=ab((d.mood or 60)+bp,0,100);d.stress=ab((d.stress or 0)+ds,0,100)end
local function aY(c,g)if a.Politics then a.Politics.addFame(c,g)end end
local aa
local function bV()return{hits={},plan=nil,met={}}end
aa=bV()local aL={}a.Doom=aL
function aL.hits()return aa.hits end
local function a_(cs,ag,I)local a1,o={[cs]=0},{cs};local j=1
while o[j]do local m=o[j];j=j+1
if ag(m)then return m end
if a1[m]<(I or 1)then for w=1,6 do local af=l.near(m,w);if af and not a1[af]then a1[af]=a1[m]+1;o[#o+1]=af end end end
end
end
local aM={tsunami={{false,'Tsunami'},{false,'First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'},150,0.55,45,function(K)return a_(K,function(m)return l.W(m)==0 end)end},
quake={{false,'Earthquake'},{false,'Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'},130,0.62,40,function(K)return a_(K,function(m)return l.T(m)==3 end,2)end},
volcano={{false,'An eruption'},{false,'The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'},170,0.5,35,function(K)return a_(K,function(m)return l.T(m)==3 end)end},
storm={{false,'Hurricane'},{false,'The wind took the roofs off {c} and put them down in the next field, almost in order.'},60,0.85,25,function()return true end},blaze={{false,'The great fire'},{false,'It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'},100,0.75,30,function(E,s)return s.class>=2 end},
dam={{false,'A burst dam'},{false,'The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'},110,0.7,35,function(K)return a_(K,function(m)return l.W(m)and l.W(m)~=0 or l.T(m)==2 end)end},
stone={{false,'A meteorite'},{false,'At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'},80,0.8,20,function(K)return a0(K,771,4)==1 end},
}local cO={'tsunami','quake','volcano','storm','blaze','dam','stone'}aL.KIND=aM
local function bI(d,g)if d.energy<g+4 then a.err=b(false,'No strength left.');return false end;d.energy=d.energy-g;return true end
local cP={{{false,'Pull people out of the rubble (30 energy)'},function(d,co)
if not bI(d,30)then return false end
local g=1+x(4);aY(co.cid,14);aJ(d,12,8);bg.gainCraft(d,12,3)if aq then aq.add(b(false,'Disaster in ')..as(co.cid)..b(false,'. People you pulled from the rubble: ')..g..'.')end
a.err=b(false,'People you pulled out: ')..g..b(false,'. One asked if the table was laid.')end},{{false,'Save your own things'},function(d)aa.keep=C();aJ(d,-6,4);a.err=b(false,'You carried out a suitcase, a cat and somebody\'s samovar.')end},
{{false,'Leave with the refugees'},function(d)d.satiety=v(10,(d.satiety or 50)-15);aJ(d,-8,6);a.err=b(false,'The road is full of carts. Choose on the map where to go.')end},
}for j,w in pairs(aM)do bf.KINDS[j]={weeks=4,care=-1,econ=-4,t=w[1],x=w[2],e={false,'The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.'},o=cP}end
function aL.strike(aH,c)local w,s,d=aM[aH],l.Cities()[c],a.person
if not w or not s or s.ghost then return false end
local cr=l.S(a.hero)==c and not(a.jailed and a.jailed())for m=#a3.mods,1,-1 do local V=a3.mods[m];if V.cid==c and V.ruin then table.remove(a3.mods,m)end end
aa.hits[c]={k=aH,d=C(),y=a.year,n=s.live or s.pop}a3.mods[#a3.mods+1]={cid=c,clean=-5,care=-5,safe=-3,econ=-26,left=w[3],total=w[3],ruin=1}s.basePop=s.basePop or s.pop;s.live=v(40,J((s.live or s.pop)*w[4]));s.pop=s.live;s.children,s.seniors=nil,nil
local av=au.ownedHome[c];local bC
if av then av.cond=v(1,(av.cond or 5)-3-x(4));av.tenant=false;bC=b(false,'Your house is damaged.')end
for E,t in ipairs(a.Biz.firms)do if t.cid==c then t.cond=v(1,t.cond-4);t.stock=J(t.stock/3);t.idle=2;bC=b(false,'Your business has suffered.')end end
for E,A in ipairs(a.Know.contacts)do if A.cid==c then A.trust=ab((A.trust or 20)+(cr and 8 or 0),0,100)end end
bf.spawn(aH,c)a.layerKey=nil
if bC then a.log(b(false,'Losses'),as(c)..': '..bC)end
if cr then
if au.lease and au.lease.cid==c and x(2)==1 then au.lease=nil;au.syncHousing()end
local dq=a.Goods and a.Goods.has('safe')and 8 or 0
if x(100)<=w[5]-dq then d.health=v(4,d.health-14-x(16));a.Body.hurt(d,({'ribs','arm','leg','head'})[x(4)],H(w[1])..'.')end
if d.alive and x(100)<=2 then a.Body.die('luck',H(w[1])..b(false,'. The town had taken two hundred years to build.'));return true end
if aq then aq.add(H(w[1])..': '..as(c)..b(false,'. You were there.'),true)end
end
return true
end
function aL.text(c)local K=aa.hits[c]if not K or aq.ruinLevel(c)<=0 then return nil end
return H(aM[K.k][1])..', '..K.y,P.say(aM[K.k][2],{c=c})..b(false,' Before that ')..a.num(K.n)..b(false,' people lived here.')
end
local di=aq.ruinText
function aq.ruinText(c)local f,N=aL.text(c);if f then return f,N end;return di(c)end
P.add({dm_omen={thing=true,t={false,'The dogs are leaving'},x={false,'{c}, early morning. The dogs walk away down the road in silence, the cats behind them. No birds since yesterday. The old people watch and pack.'},o={
{{false,'Put money and things in a safe place'},function(d)aa.keep=C();aJ(d,0,6);return b(false,'The neighbours laughed. One asked if his china could go there too.')end},
{{false,'Go away for a week'},{stress=-2},{false,'Tickets are at the station, the path is on the map. Be quick.'}},{{false,'Warn the town hall'},function(d)if x(10)<=d.stats[5]then aa.warn=true;aY(l.S(a.hero)or 1,8);return b(false,'They listened and opened the cellars. Just in case.')end;return b(false,'The clerk wrote down: "Dogs. Noted."')end}}},
dm_come={t={false,'The town that is not there'},x={false,'You had read about it, but the paper had no smell. {c}: a street begins and has no houses. A queue stands at the well. "Are you here to help or to look?"'},o={
{{false,'Clear the rubble · 25 energy'},function(d)if not bI(d,25)then return false end;local A=l.S(a.hero);aY(A,10);aJ(d,10,0);for E,V in ipairs(a3.mods)do if V.cid==A and V.ruin then V.left=v(1,V.left-6)end end;return b(false,'By evening a whole street was clear. Under it lay a sign: "Open".')end},
{{false,'Give money for bread · $20'},{cash=-20,fame=12,mood=10,honor=3},{false,'The bread was gone in an hour. You got a piece too.'}},{{false,'Look for things without owners'},function(d)local g=6+x(24);d.cash=d.cash+g;aJ(d,-14,10);if a.Street then local G=a.Street.get();G.rep=F(100,G.rep+2)end;if x(4)==1 then a.EduLaw.openCase(l.S(a.hero),b(false,'Looting'),60,30,3);return b(false,'Found ')..a.dollars(g)..b(false,'. Then a patrol found you.')end;return b(false,'Found ')..a.dollars(g)..b(false,' in a child\'s money box.')end},
{{false,'Only walk the streets'},{mood=-8},{false,'Chalk on a wall: "We are at aunt\'s. The key is where it was."'}}}},})local dh=au.onHexEnter
function au.onHexEnter(K)dh(K)
local A=l.S(K);local o=A and aa.hits[A]if o and aq.ruinLevel(A)>25 and aa.met[A]~=o.d and o.d<C()then aa.met[A]=o.d;if P.push('dm_come',{c=A})then aa.door=true end end
end
function aL.door()if aa.door then aa.door=nil;return P.q[1]~=nil end end
local function cZ(d)
local ac=aa.plan
if ac then
if C()<ac.d then return end
aa.plan=nil
if ac.c==l.S(a.hero)and aa.warn then aa.warn=nil;aY(ac.c,15)end
local cT=d.cash
aL.strike(ac.k,ac.c)if d.alive and ac.c==l.S(a.hero)and not(aa.keep and C()-aa.keep<15)then local g=F(J(cT*0.2),150);if g>0 then d.cash=d.cash-g;a.log(b(false,'Losses'),b(false,'Left under the rubble: ')..a.dollars(g))end end
return
end
if C()<60 or x(64)>1 or bf.pending then return end
local ai=l.Cities()local c=x(7)==1 and l.S(a.hero)or x(#ai)local s=ai[c]if s.ghost or aq.ruinLevel(c)>0 then return end
local ag={}for E,j in ipairs(cO)do if aM[j][6](s.cells[1],s)then ag[#ag+1]=j end end
if#ag==0 then return end
aa.plan={k=ag[x(#ag)],c=c,d=C()+7+x(7)}if c==l.S(a.hero)and x(3)>1 then P.push('dm_omen',{c=c})end
end
local U={list={},next=90}local h={}a.Great=h
local ak={rail={{false,'A railway'},90,{false,'trains to the very town'},1840},
road={{false,'A highway'},70,{false,'a highway: faster and cheaper travel'},1900},dam={{false,'A dam with a power station'},110,{false,'work and light for the land'},1890},
light={{false,'A lighthouse'},40,{false,'a safe shore and trade'},0},mast={{false,'A radio tower'},60,{false,'fame travels further'},1922},air={{false,'An airport'},100,{false,'planes to the wide world'},1925},
stat={{false,'A monument'},35,{false,'pride and visitors with cameras'},0},park={{false,'A nature reserve'},45,{false,'clean air and silence'},1880},star={{false,'An observatory'},55,{false,'scholars, schools and clear nights'},0},
}local bN={'rail','road','dam','light','mast','air','stat','park','star'}h.WORK=ak
local cK={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function h.mast()for E,i in ipairs(U.list)do if i.k=='mast'and i.e then return true end end end
local function bx(c,j)for E,i in ipairs(U.list)do if i.c==c and(not j or i.k==j)then return i end end end
h.of=bx
local function b7(c,j)local K=l.cityHex(c)if j=='rail'or j=='road'then return K end
local cD={};for E,i in ipairs(U.list)do cD[i.h]=true end
local function bl(m)if l.S(m)or l.W(m)~=nil or cD[m]then return false end;for w=1,6 do local af=l.near(m,w);if af and l.road(m,af)then return false end end;return true end
local cF={light=function(m)return a_(m,function(af)return l.W(af)==0 end)end,star=function(m)return l.T(m)>=2 end,dam=function(m)return l.T(m)>=2 or a_(m,function(af)return l.W(af)end)end,park=function(m)return l.B(m)==1 or l.T(m)==3 end,air=function(m)return l.T(m)==1 end}
return a_(K,function(m)return bl(m)and(not cF[j]or cF[j](m))end,2)end
local function bF(c,j)return l.roadPath(l.cityHex(c),j=='rail'and function(m)local A=l.S(m);return A and A~=c and l.Cities()[A].station end or function(m)local A=l.S(m);return A and A~=c and l.Cities()[A].class>=F(3,l.Cities()[c].class+1)end)end
function h.fits(c,j)local s,i=l.Cities()[c],ak[j]if s.ghost or a.year<i[4]or bx(c,j)then return false end
if j=='rail'then return not s.station and bF(c,j)~=nil end
if j=='air'then return not s.air and s.class>=2 and b7(c,j)~=nil end
if j=='road'then return bF(c,j)~=nil end
return b7(c,j)~=nil
end
local function bD(i)return ak[i.k][2]end
function h.start(c,j,bo)local i={k=j,c=c,h=b7(c,j),p=0,y=a.year,me=0,st=0,my=bo or nil}U.list[#U.list+1]=i;a.layerKey=nil
a.log(b(false,'Great works'),H(ak[j][1])..': '..as(c)..b(false,'. The work has begun.'))
bf.news=H(ak[j][1])..': '..as(c)return i
end
local function ci(i)local s=l.Cities()[i.c]if i.k=='rail'then local o=bF(i.c,'rail');if i.r then o=i.r elseif o then i.r=o end;if o then l.layRail(o)end
elseif i.k=='air'then s.air,s.futureAir=true,nil
elseif i.k=='road'and not i.r then i.r=bF(i.c,'road');if i.r then l.paveRoad(i.r,4)end end
end
function h.name(i)return H(ak[i.k][1])..(i.nm and' «'..i.nm..'»'or'')end
local function c1(i)i.e=a.year;ci(i)if i.me>=25 then i.nm=a.person.name;aY(i.c,25);aJ(a.person,20,-15);if aq then aq.add(b(false,'Completed: ')..H(ak[i.k][1])..', '..as(i.c)..b(false,'. Your name is on the plaque.'))end end
a.log(b(false,'Great works'),h.name(i)..', '..as(i.c)..b(false,': open. Now there is ')..H(ak[i.k][3])..'.')bf.news=h.name(i)..': '..as(i.c);a.layerKey=nil;ay.refresh()if l.S(a.hero)==i.c then P.push('gw_open',{n=H(ak[i.k][1]),c=i.c})end
end
local function br(i,g)i.p=i.p+g;if i.p>=bD(i)and not i.e then c1(i)end end
function h.give(i,g)local d=a.person
if d.cash<g then a.err=b(false,'Not enough money.');return false end
return B.tx(function()d.cash=d.cash-g;i.me=i.me+J(g/40);a.Purse.note(i.c,g);a.err=b(false,'The money went into concrete. You are in the book of donors.');br(i,g/h.point(i.c));return true end)
end
function h.point(c)return a.Politics.big(c,100)end
function h.total(c,j)return ak[j][2]*h.point(c)end
function h.work(i)local d=a.person
if l.S(a.hero)~=i.c then a.err=b(false,'The site is in ')..as(i.c)..'.';return false end
if i.day==C()then a.err=b(false,'You have worked your shift.');return false end
if d.energy<30 then a.err=b(false,'You need 30 energy.');return false end
if not bQ.spend(300)then return false end
return B.tx(function()i.day=C();d.energy=d.energy-26;local aI=6+l.Cities()[i.c].class;d.cash=d.cash+aI;i.me=i.me+1;bg.gainCraft(d,4,1)
a.err=b(false,'A shift on the site: +')..a.dollars(aI)..'. '..H(({{false,'You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'},{false,'The foreman drew a sun instead of a signature.'},{false,'From the scaffold you can see the next town. It waves its washing.'}})[x(3)])
br(i,1.5);if x(5)==1 then P.push('gw_'..({'find','risk','song'})[x(3)],{c=i.c,n=H(ak[i.k][1])})end
return true
end)end
h.COST=600
function h.propose(c,j)local d=a.person
local c7=a.Politics and a.Politics.mayorCid==c
if#U.list>0 then for E,i in ipairs(U.list)do if i.c==c and not i.e then a.err=b(false,'The town is already building. It cannot carry two great works at once.');return false end end end
if not c7 and a.Politics and a.Politics.getFame(c)<25 then a.err=b(false,'They will listen when they know you: fame 25 is needed.');return false end
if d.cash<h.COST then a.err=b(false,'The project and the first payment: ')..a.dollars(h.COST)..'.';return false end
return B.tx(function()d.cash=d.cash-h.COST;local i=h.start(c,j,true);i.me=15;br(i,12);aY(c,8);a.err=b(false,'The plan is accepted. You drove in the first peg.');return true end)end
local function cX()for E,i in ipairs(U.list)do if i.c==l.S(a.hero)and not i.e then return i end end end
local function bd(g)return function()local i=cX();if i then br(i,g)end end end
P.add({gw_open={t={false,'The opening'},x={false,'A band, a ribbon, a speech of forty minutes. {n}: done. The scissors are blunt, so a goat bit through the ribbon.'},o={
{{false,'Stand in the front row'},{mood=12,fame=3},{false,'In the photograph you stand next to the goat. The goat is recognised more often.'}},{{false,'Come at night when nobody is there'},{mood=10,stress=-14},{false,'The watchman said: "I like it quiet too."'}}}},
gw_find={t={false,'Under the foundation'},x={false,'The bucket lifted a small chest. Inside is a clay bird, a thousand years old, and it whistles.'},o={{{false,'Give it to the museum'},function(d)bd(-3)();aY(l.S(a.hero)or 1,8);aJ(d,10,0);return b(false,'Work stopped for a week. The bird whistles under glass if asked.')end},{{false,'Sell it to a dealer'},{cash=35,honor=-3},{false,'The dealer whistled and left faster than usual.'}},{{false,'Wall it in again, for luck'},function()bd(4)();return b(false,'Not one accident since. On windy nights the wall sings.')end}}},
gw_risk={t={false,'The deadline'},x={false,'The foreman whispers: it can be ready for the holiday if nobody waits for the concrete to set.'},o={{{false,'Wait as long as it takes'},function()bd(1)();return b(false,'The concrete set. So did the foreman\'s face, but it softened later.')end},{{false,'Be ready for the holiday'},function(d)if x(2)==1 then bd(10)();return b(false,'It held. You walked round that corner for a long time.')end;bd(-12)();d.health=v(5,d.health-10);return b(false,'The corner sank at night. Luckily at night.')end}}},
gw_song={t={false,'Lunch on the scaffold'},x={false,'Forty people sit on a beam eating onions. Somebody began to sing and the crane stopped to listen.'},o={
{{false,'Join in'},function(d)aJ(d,12,-12);bd(2)();return b(false,'After lunch the work went to the beat.')end},{{false,'Tell them about the town below'},{fame=4,mood=6},{false,'They listened and pointed: "There is my house."'}}}},
})local cf={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local cg={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local ca={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local cR={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function h.sign(j,y,e,a2)for E,o in ipairs(cf[j]or ca)do a2(y,e,o)end
for E,o in ipairs(cg[j]or cg.crane)do a.ink(y+o[1],e+o[2],o[3],o[4])end
end
function h.busy(m)for E,i in ipairs(U.list)do if i.h==m then return true end end end
local function dk(y,e,o)for j=1,#o-3,2 do a.line(y+o[j],e+o[j+1],y+o[j+2],e+o[j+3])end end
function h.mark(m,y,e,a2)for E,i in ipairs(U.list)do if i.h==m then
local G=not i.e and ca or cf[i.k]if G then
local cm,cn=0,0
if i.k=='rail'or i.k=='road'then cm,cn=-30,12 else a.cut(y-24,e-20,48,38)end
h.sign(not i.e and'crane'or i.k,y+cm,e+cn,a2)end
end end
local A=l.S(m)if A and aq.ruinLevel(A)>10 then
for E,o in ipairs(cR)do a2(y,e,o)end
a.cut(y+4,e-14,13,15);a2(y,e,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});a2(y,e,{6,2,15,-9});a2(y,e,{8,-8,14,2})end
end
function h.note(m)for E,i in ipairs(U.list)do if i.h==m and not l.S(m)then return h.name(i)..', '..as(i.c)..'. '..(i.e and b(false,'Opened in ')..i.e..b(false,'. Gives: ')..H(ak[i.k][3])or b(false,'Under construction, ready: ')..F(99,J(i.p/bD(i)*100))..'%')..'.'end end
end
local function bu(d)if not a.noEvents and d.alive then cZ(d)end
for E,i in ipairs(U.list)do if not i.e then br(i,(0.5+l.Cities()[i.c].class*0.22)*(aq.ruinLevel(i.c)>30 and 0.3 or 1))end end
if a.noEvents or C()<U.next then return end
U.next=C()+420+x(420)
local b3=0;for E,i in ipairs(U.list)do if not i.e then b3=b3+1 end end
if b3>=3 or#U.list>=24 then return end
for E=1,12 do
local c=x(5)<=2 and l.S(a.hero)or x(#l.Cities());local j=bN[x(#bN)]if h.fits(c,j)and not(bx(c)and not bx(c).e)then h.start(c,j);return end
end
end
local function cV(s)for E,i in ipairs(U.list)do if i.c==s.id then
local O=i.e and cK[i.k]or{econ=7}s.econMod=(s.econMod or 0)+O.econ
for E,y in ipairs({'clean','care','safe'})do if O[y]and s.d[y]then s.d[y]=ab(s.d[y]+O[y],1,10)end end
end end
end
local function aX()
local c,d=l.S(a.hero),a.person
if c and l.Cities()[c].ghost then c=nil end
a.header(b(false,'Great works'),b(false,'what stays on the map'))for j,i in ipairs({'dam','light','crane','mast','star','stat','park'})do h.sign(i,42+(j-1)*66,122,dk)end
a.ink(8,140,464,2)a.tabs({b(false,'Built and building'),b(false,'Propose')})if h.sel and U.list[h.sel]then
local i=U.list[h.sel]a.bold(16,212,h.name(i),448,22);a.text(16,242,as(i.c)..(i.e and b(false,' · opened in ')..i.e or b(false,' · begun in ')..i.y),448,18)
a.bar(272,b(false,'Ready'),i.e and 100 or F(99,J(i.p/bD(i)*100)),100)local e=a.wrap(b(false,'Gives: ')..H(ak[i.k][3])..b(false,'. The whole work: ')..a.Purse.short(h.total(i.c,i.k))..b(false,'. Your part: ')..i.me..(i.me>=25 and b(false,'. Your name will be on the plaque.')or b(false,' of 25 to have your name on the plaque.')),306,444,26)+10
if not i.e then
a.btn(8,e,464,60,b(false,'Work a shift · 5 h'),function()h.work(i)end)a.btn(8,e+68,464,60,b(false,'Give money to the works'),function()a.Purse.go('great',i)end)end
a.btn(8,e+136,464,60,b(false,'Show on the map'),function()a.sel,a.center,a.layerKey=i.h,i.h,nil;a.screen='map'end)
a.bottom(function()h.sel=nil end);return
end
if a.filter==1 then
if#U.list==0 then a.wrap(b(false,'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.'),220,444,26)end
local f,N=a.pager(620,#U.list,6)for j=f,N do local i=U.list[#U.list+1-j];local e=208+(j-f)*67
a.card(8,e,464,61,function()h.sel=#U.list+1-j end)a.bold(20,e+7,h.name(i),440,19);a.text(20,e+34,as(i.c)..' · '..(i.e and b(false,'since ')..i.e or b(false,'ready: ')..F(99,J(i.p/bD(i)*100))..'%'),440,17)end
elseif not c then a.wrap(b(false,'You must propose it to a town and there is none here.'),220,444,26)else
local e=a.wrap(as(c)..b(false,'. You pay for the drawings and the papers: $600. The town and the country pay for the work itself, one to three years. Faster if you help.'),210,444,24)+6
h.c=h.c and h.c.d==C()and h.c.i==c and h.c.n==#U.list and h.c or(function()local al={};for E,j in ipairs(bN)do if h.fits(c,j)then al[#al+1]=j end end;return{d=C(),i=c,n=#U.list,l=al}end)()for E,j in ipairs(h.c.l)do if e<650 then a.btn(8,e,464,44,H(ak[j][1]),function()
a.confirm(H(ak[j][1])..'?',b(false,'The town gets: ')..H(ak[j][3])..b(false,'. The whole work costs ')..a.Purse.short(h.total(c,j))..b(false,'. You pay for the drawings ')..a.dollars(h.COST)..'.',function()if h.propose(c,j)then h.sel=#U.list end end,b(false,'Propose'))end);e=e+49 end end
end
a.bottom(a.back)end
B.reg('great',{reset=function()aa=bV();U={list={},next=90};h.sel,h.c=nil,nil end,week_end=bu,city_mod=cV,extra=function()return{q=aa,g=U}end,setExtra=function(y)aa=bV();for j,T in pairs(y.q or{})do aa[j]=T end
U=y.g or{list={},next=C()+90};U.list=U.list or{};h.sel,h.c=nil,nil
if#l.Cities()>0 then for E,i in ipairs(U.list)do if i.e then ci(i)end end end
end,deal_cards=function(bi)bi[#bi+1]={b(false,'Great works of the land'),function()h.sel=nil;a.open('great',1)end}end,screens={great=aX},})
end
do
local a=B.V
local J,F,v,z,ab=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b=a.L
local l,bg,P=a.World,a.Hero,a.Scene
local x=P.dice
local function H(T)return b(T[1],T[2])end
local bJ={{false,'An octopus has three hearts and blue blood.'},
{false,'Honey does not spoil: edible honey was found in ancient tombs.'},{false,'To a botanist a banana is a berry and a strawberry is not.'},
{false,'A day on Venus is longer than its year.'},{false,'Lightning is several times hotter than the surface of the Sun.'},{false,'The Eiffel Tower is taller in summer: iron expands.'},
{false,'The heart of a shrimp is in its head.'},{false,'Wombats leave droppings shaped like cubes.'},{false,'A giraffe has as many neck bones as a human: seven.'},
{false,'Crows recognise human faces and hold grudges for years.'},{false,'Sea otters hold paws in their sleep so as not to drift apart.'},
{false,'There are more trees on Earth than stars in our Galaxy.'},{false,'The shortest war in history lasted under an hour: Zanzibar, 1896.'},
{false,'Oxford University is older than the Aztec Empire.'},{false,'Cleopatra lived closer to the Moon landing than to the building of the Great Pyramid.'},
{false,'The friction match came after the lighter: 1826 against 1823.'},{false,'The tin can is about half a century older than the tin opener.'},
{false,'The first traffic light stood in London in 1868. It ran on gas and exploded.'},{false,'The fingerprints of a koala are hard to tell from human ones.'},
{false,'A bumblebee beats its wings about two hundred times a second.'},{false,'One cloud of middling size weighs hundreds of tons.'},{false,'Hot water sometimes freezes faster than cold. Why is still argued.'},
{false,'Giant pandas eat for about twelve hours a day.'},{false,'Butterflies taste with their feet.'},{false,'A person is a little taller in the morning than in the evening.'},
{false,'There are more possible games of chess than atoms in the visible Universe.'},{false,'Australia once ran a military operation against emus. The emus held out.'},
{false,'The Tower of Pisa began to lean while it was being built.'},{false,'Cats sleep for two thirds of their lives.'},{false,'A snail has thousands of teeth, all on its tongue.'},
{false,'There is gold in sea water, but getting it costs more than it is worth.'},{false,'Paper can be folded in half, but the record is only twelve times.'},
{false,'Whales sing, and their songs change with time like fashion.'},{false,'A tardigrade can survive boiling water and open space.'},{false,'Antarctica has a red waterfall: the water is full of iron.'},
{false,'A sloth can hold its breath longer than a dolphin.'},{false,'The word "salary" is related to salt.'},{false,'Saturn is lighter than water: in a huge bath it would float.'},
{false,'Ants live on every continent but Antarctica.'},{false,'Birch bark burns even when it is wet.'},{false,'Pink flamingos are born grey.'},
{false,'The first novel in the world was written by a woman in Japan a thousand years ago.'},{false,'The Moon moves away from the Earth by almost four centimetres a year.'},
{false,'Smells bring back memories more strongly than pictures do.'},}local M={{1826,'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'},
{1844,'Морзе передал по проводу первую телеграмму между городами.','Morse sent the first telegram between two cities.'},{1846,'Врачи впервые усыпили больного эфиром перед операцией.','Doctors put a patient to sleep with ether before surgery.'},
{1863,'В Лондоне открыли железную дорогу под землёй.','London opened a railway under the ground.'},{1869,'Менделеев разложил элементы по таблице и оставил пустые места. Их заполнят.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
{1876,'Белл запатентовал телефон.','Bell patented the telephone.'},{1879,'Эдисон показал лампу, которая горит ночь напролёт.','Edison showed a lamp that burns all night.'},{1885,'Пастер впервые привил человека от бешенства.','Pasteur gave the first rabies vaccine to a person.'},
{1886,'Бенц получил патент на коляску без лошади.','Benz patented a carriage without a horse.'},{1895,'Рентген увидел кости сквозь кожу. Братья Люмьер показали кино.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
{1901,'Вручили первые Нобелевские премии.','The first Nobel Prizes were awarded.'},{1903,'Братья Райт пролетели двенадцать секунд.','The Wright brothers flew for twelve seconds.'},{1911,'Амундсен дошёл до Южного полюса.','Amundsen reached the South Pole.'},
{1912,'«Титаник» не дошёл до Нью-Йорка.','The Titanic never reached New York.'},{1922,'Инсулин спас первого больного диабетом.','Insulin saved the first patient with diabetes.'},{1927,'Линдберг перелетел океан один. Кино заговорило.','Lindbergh crossed the ocean alone. Films began to talk.'},
{1928,'Флеминг забыл вымыть посуду и открыл пенициллин.','Fleming forgot to wash the dishes and found penicillin.'},{1930,'Нашли Плутон. Имя предложила школьница.','Pluto was found. A schoolgirl suggested the name.'},{1937,'Открыли мост Золотые Ворота. Работавших на нём спасала сетка.','The Golden Gate Bridge opened. A net saved many of its builders.'},
{1938,'В Венгрии запатентовали шариковую ручку.','The ballpoint pen was patented in Hungary.'},{1947,'Изобрели транзистор. Он меньше спички.','The transistor was invented. It is smaller than a match.'},{1953,'Люди поднялись на Эверест и прочли, как свёрнута молекула жизни.','People climbed Everest and learned how the molecule of life is coiled.'},
{1957,'Первый спутник пищит над головой. Его слышно по радио.','The first satellite beeps overhead. The radio picks it up.'},{1961,'Гагарин облетел Землю за 108 минут.','Gagarin went round the Earth in 108 minutes.'},{1967,'В Кейптауне впервые пересадили сердце.','The first heart transplant was done in Cape Town.'},
{1969,'Человек наступил на Луну. Следы останутся на миллионы лет.','A man stepped on the Moon. The prints will last for millions of years.'},{1971,'По сети отправили первое электронное письмо. Текст его забыли.','The first e-mail was sent. Nobody remembers what it said.'},
{1973,'Сделали первый звонок с мобильного телефона. Позвонили конкуренту.','The first mobile phone call was made. It was to a rival.'},{1980,'Оспы на Земле больше нет: объявили врачи всего мира.','Smallpox is gone from the Earth, the doctors of the world declared.'},
{1986,'Комета Галлея вернулась, как обещала.','Halley\'s comet came back as promised.'},{1989,'Стена в Берлине пала за одну ночь.','The wall in Berlin fell in one night.'},{1990,'На орбиту вывели телескоп «Хаббл». Он близорук, ему сделают очки.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
{1991,'Открыли первый сайт. На нём написано, что такое сайт.','The first website opened. It explains what a website is.'},{1997,'Компьютер обыграл чемпиона мира по шахматам.','A computer beat the world chess champion.'},{2001,'Начала работу энциклопедия, которую пишут все.','An encyclopedia that everybody writes has started.'},
{2004,'Два марсохода рассчитаны на девяносто дней. Один проработает четырнадцать лет.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},{2012,'Нашли частицу, которую искали почти полвека.','A particle sought for almost half a century was found.'},
{2015,'Гравитационные волны впервые услышали: две чёрные дыры столкнулись миллиард лет назад.','Gravitational waves were first heard: two black holes met a billion years ago.'},{2019,'Показали первый снимок чёрной дыры. Похоже на бублик.','The first picture of a black hole was shown. It looks like a bagel.'},
}local Z={n=0}local h={}a.Facts=h
local function dg()local al,bh,bt,ai={},nil,nil,0
for j,s in ipairs(l.Cities())do if not s.ghost then al[#al+1]=j;ai=ai+s.pop;if not bh or s.pop>l.Cities()[bh].pop then bh=j end;if not bt or s.pop<l.Cities()[bt].pop then bt=j end end end
local function b2(j)return l.title(l.Cities()[j])end
local o=x(6)if o==1 then return b(false,'The largest place on the map: ')..b2(bh)..', '..a.num(l.Cities()[bh].pop)..b(false,' people.')end
if o==2 then return b2(bt)..b(false,': only ')..a.num(l.Cities()[bt].pop)..b(false,' people live here, and everyone knows whose dog that is.')end
if o==3 then local g=l.country(a.hero);local A=0;for E,j in ipairs(g.ids)do if a.Prison.has(j)then A=A+1 end end;return b(false,'Prisons in your country: ')..A..b(false,'. Other towns send their convicts there.')end
if o==4 then return b(false,'This whole world holds ')..a.num(ai)..b(false,' people. You are one of them.')end
local f=al[x(#al)];local s=l.Cities()[f]if o==5 and s.now>0 then return b2(f)..b(false,' is known for this: ')..a.lower(l.product(s,1))..'.'end
local g=0;for E in pairs(a.Doom.hits())do g=g+1 end
return g>0 and b(false,'Towns that lived through a great disaster in your time: ')..g..'.'or b(false,'Old people say the surest omens are printed in the papers, but a day later.')
end
function h.take()Z.n=Z.n%#bJ+1;return Z.n%4==0 and dg()or H(bJ[(Z.n*17+(a.seed or 1))%#bJ+1])end
function h.line()local i=J((a.elapsed or 0)/7);if Z.w~=i or not Z.s then Z.w,Z.s=i,h.take()end;return Z.s end
local q={{{false,'A fellow traveller'},{false,'A stranger on the bench knows an odd thing: "{n}" He watches whether you believe it.'},true,
{{false,'Tell one of your own'},{mood=8,fame=1},{false,'He wrote it on his cuff.'}},{{false,'Bet $2 on it'},{cash=-2,mood=4},{false,'You went to the library. He was right.'}}},
{{false,'Somebody else\'s umbrella'},{false,'In the morning you took an umbrella in the hall. In the evening you saw it was not yours. A note in the handle: "Return it, it is used to me."'},nil,
{{false,'Return it'},{mood=8,fame=2},{false,'The owner gave you yours. It was used to you too.'}},{{false,'Keep it'},{mood=2,stress=3},{false,'It opens when it likes.'}}},
{{false,'The circus passed'},{false,'An elephant was led down the main street. It stopped at the bakery and stood until they brought a bun.'},nil,
{{false,'Buy it another · $1'},{cash=-1,mood=12},{false,'It put its trunk on your shoulder. The shoulder remembers.'}},{{false,'Go about your business'},{stress=-2},{false,'The elephant was going the same way on business.'}}},
{{false,'A bottle'},{false,'A bottle in a ditch, a map in the bottle: your town, a cross, the words "it was good here".'},nil,{{false,'Find the place'},{mood=12,energy=-10,stress=-8},{false,'A bench, a view of the river, nobody. It was good.'}},{{false,'Dig under the cross'},function(d)if x(3)==1 then d.cash=d.cash+22;return b(false,'A tin and $22. And one more map.')end;d.energy=v(0,d.energy-14);return b(false,'The worms watched with respect.')end}},
{{false,'The post office cat'},{false,'The cat lay down on your letter and will not move. The postmaster says: "He sorts. So it should not be sent."'},nil,
{{false,'Trust the cat'},{mood=7,stress=-6},{false,'A week later you were glad it was not sent.'}},{{false,'Send a telegram · $2'},{cash=-2,mood=3},{false,'The cat lay down on the operator.'}}},
{{false,'A raffle'},{false,'A drum turns in the square. First prize: a live goose. Second prize: two geese.'},nil,{{false,'A ticket for $2'},function(d)if d.cash<2 then a.err=b(false,'You have no $2.');return false end;d.cash=d.cash-2;local I=x(10);if I==1 then d.cash=d.cash+45;return b(false,'You won money, $45. The geese looked relieved.')elseif I<5 then d.rations=(d.rations or 0)+3;return b(false,'A goose. It became three dinners and a long regret.')end;return b(false,'Nothing. The goose winked.')end},{{false,'Just watch'},{mood=5},{false,'Second prize went to the man who had won the first.'}}},
{{false,'The night tuner'},{false,'At two in the night somebody tunes a piano in the empty house opposite. The same note, each time a little truer.'},nil,
{{false,'Go up to the window'},{mood=10,energy=-6},{false,'Nobody there, but the key was still going down.'}},{{false,'Listen and fall asleep'},{energy=12,stress=-10},{false,'In the morning you woke up in tune.'}}},
{{false,'The tower clock'},{false,'The tower clock struck thirteen. The town decided to call that hour a gift.'},nil,{{false,'Spend it asleep'},{energy=15},{false,'The best hour of the month.'}},{{false,'Spend it on a walk'},{mood=12,stress=-6},{false,'Everyone walked and said hello. Tomorrow they will pretend it never was.'}}},
{{false,'A photographer'},{false,'A photographer asks you to stand with a strange family: to make the number even.'},nil,{{false,'Stand with them'},{mood=9,fame=1},{false,'They sent the picture. On the back: "uncle, Peter, we think".'}},{{false,'Decline'},{stress=-1},{false,'They put a chair in your place. It came out best of all.'}}},
{{false,'A duel at chess'},{false,'An old man in the yard has waited for a rival since spring. The board is set, white to move, a nest on the rook.'},nil,
{{false,'Sit down to play'},function(d)if x(12)<=d.stats[4]then d.mood=ab((d.mood or 60)+12,0,100);return b(false,'You won without moving the rook. He shook hands with you and the bird.')end;d.mood=ab((d.mood or 60)+5,0,100);return b(false,'Mate. "Come in autumn, the chicks will be gone."')end},{{false,'Feed the bird'},{mood=6},{false,'The old man counted it as a move.'}}},
{{false,'A case at the station'},{false,'A porter handed you a case and ran off. Inside are forty left gloves.'},nil,{{false,'Take it to lost property'},{mood=5,fame=2},{false,'Forty right ones have lain there for three years.'}},{{false,'Sell them at the market'},{cash=11,stress=2},{false,'A one-armed man bought them without bargaining.'}}},
{{false,'A snowman'},{false,'At night a snowman appeared in the yard in your hat. The hat is on your head. Now there are two.'},'winter',{{false,'Say hello'},{mood=10},{false,'By spring he had lost weight but kept his bearing.'}},{{false,'Swap hats'},{mood=6,health=1},{false,'His hat is warmer.'}}},
{{false,'Falling stars'},{false,'August, the sky is falling. The neighbours sit on the roof and nobody says what they wished.'},'august',{{false,'Wish for money'},function(d)local g=x(12);d.cash=d.cash+g;return b(false,'In the morning an old coat gave up ')..a.dollars(g)..'.'end},{{false,'Wish for peace'},{stress=-20,mood=8},{false,'It came true at once and lasted until morning.'}}},
}for j,w in ipairs(q)do P.add({['fc_'..j]={thing=true,t=w[1],x=w[2],o={w[4],w[5]}}})end
local function bu(d)if not d.alive then return end
if a.noEvents or P.q[1]or not l.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(Z.next or 20)or a.Trip and a.Trip.away()then return end
Z.next=(a.elapsed or 0)+28+x(30)Z.seen=Z.seen or{}for E=1,8 do
local j=x(#q);local i=q[j][3];local V=a.current()if not Z.seen[j]and(i~='winter'or(V==12 or V<=2)and a.heat(a.hero)<=2)and(i~='august'or V==8)then
local g=0;Z.seen[j]=true;for E in pairs(Z.seen)do g=g+1 end;if g>=#q-2 then Z.seen={[j]=true}end
P.push('fc_'..j,{n=i==true and h.take()or nil});return
end
end
end
local function cY()if Z.y==a.year then return end
if not Z.y then Z.y=a.year;return end
if a.current()<3 then return end
Z.y=a.year
for E,e in ipairs(M)do if e[1]==a.year then a.log(b(false,'The world'),b(e[2],e[3]));if a.Events then a.Events.news=b(e[2],e[3])end end end
end
B.reg('facts',{reset=function()Z={n=0}end,week_end=bu,day_step=cY,extra=function()return Z end,setExtra=function(y)Z=y or{};Z.n=Z.n or 0 end})
end
do
local a=B.V
local J,F,v,z,ab=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,a0=a.L,a.roll
local l,ay,bg,P,bQ=a.World,a.Civic,a.Hero,a.Scene,a.Week
local x=P.dice
local function H(T)return b(T[1],T[2])end
local function C()return a.elapsed or 0 end
local q
local function aV()return{own={},ipo={}}end
q=aV()local h={}a.Stock=h
function h.get()return q end
local cJ={{false,'Dawn'},{false,'Progress'},{false,'Titan'},{false,'Lind Brothers'},{false,'North'},{false,'Phoenix'},{false,'Orion'},{false,'Hope'},{false,'Granite'},{false,'Mercury'},{false,'Atlas'},{false,'Sunrise'}}
local cd={{false,'crown'},{false,'lira'},{false,'thaler'},{false,'franc'},{false,'dinar'},{false,'peso'},{false,'ducat'},{false,'mark'}}local function cj(g)return'$'..J(g/100)..'.'..string.format('%02d',g%100)end
function h.name(f)
if f.k=='co'then return'«'..H(cJ[f.b])..'»'end
if f.k=='fx'then return H(cd[(f.c-1)%#cd+1])..' · '..l.title(l.Countries()[f.c])end
return f.k=='bond'and b(false,'State loan')or f.k=='fund'and b(false,'Whole market fund')or b(false,'Digital coin')
end
local function ch(f)if f.k=='co'then return l.product(l.Cities()[f.c],f.u)..', '..l.title(l.Cities()[f.c])end
return f.k=='fx'and b(false,'currency')or f.k=='bond'and b(false,'4% a year, a steady price')or f.k=='fund'and b(false,'a little of every plant')or b(false,'rests on a word of honour')
end
local function bX()if not q.a then
q.a={{k='bond',p=2500,v=2500,h={2500}}}local a1,g={},#l.Cities()for o=1,g do local A=(a0(o,901,g)+o*7)%g+1;local s=l.Cities()[A]if#q.a<11 and not a1[A]and not s.ghost and s.items and s.items[1]then
a1[A]=true;local T=800+a0(A,902,40)*100
q.a[#q.a+1]={k='co',c=A,u=1,b=#q.a,p=z(T*(70+a0(A,903,70))/100),v=T,h={}}end end
if#q.a>4 then q.a[4].x=C()+250+x(300)end
end
local function bY(j)for E,f in ipairs(q.a)do if f.k==j then return true end end end
local function aS(j,A,T)q.a[#q.a+1]={k=j,c=A,p=T,v=T,h={}}end
if a.year>=1971 and not bY('fx')then for A=1,F(6,#l.Countries())do aS('fx',A,40+a0(A,905,30)*12)end end
if a.year>=1976 and not bY('fund')then aS('fund',nil,5000)end
if a.year>=2010 and not bY('coin')then aS('coin',nil,900)end
end
function h.fee()local s=l.city(a.hero)
if a.year>=1998 then return 3 elseif s and not s.ghost and s.class>=3 then return 10 elseif a.year>=1905 and s and not s.ghost then return 25 end end
local cL={{false,'won an order from the navy'},{false,'hired a night shift'},{false,'made a novelty, sold out before noon'},{false,'paid off its debts'}}
local cI={{false,'a fire in the warehouse'},{false,'the director left no address'},{false,'a whole batch was sent back'},{false,'the workers stopped the machines'}}
local function dr(d)bX()local cl=x(420)==1
local ah,a6=0,0
for E,f in ipairs(q.a)do
local aK=f.p
if f.k=='co'then
local s=l.Cities()[f.c];local bm=ay.econState(s).id
f.v=v(60,z(f.v*(10000+({boom=f.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[bm]+x(131)-66)/10000))
if a.Doom and a.Doom.hits()[f.c]and C()-a.Doom.hits()[f.c].d<7 then f.v=z(f.v*0.5);f.p=z(f.p*0.6)end
if x(60)==1 then local ax=x(2)==1;f.v=z(f.v*(ax and 1.2 or 0.8));f.p=z(f.p*(ax and 1.1 or 0.88));q.news={d=C(),s=h.name(f)..': '..H((ax and cL or cI)[x(4)])}end
if f.x then f.p=z(f.p*1.008)+1
if C()>f.x then f.p,f.v,f.x,f.dead=4,60,nil,true;q.news={d=C(),s=h.name(f)..b(false,': there was no plant. Only a gate and a sign.')}end
else f.p=f.p+z((f.v-f.p)*0.05)end
f.p=v(4,z(f.p*(970+x(59))/1000));ah=ah+f.p;a6=a6+1
elseif f.k=='fx'then f.v=ab(z(f.v*(995+x(9))/1000),10,4000);if x(220)==1 then f.v=z(f.v*0.6);q.news={d=C(),s=h.name(f)..b(false,': devalued by decree, on a Friday evening.')}end;f.p=v(5,f.p+z((f.v-f.p)*0.3)+x(5)-3)
elseif f.k=='coin'then f.p=ab(z(f.p*(860+x(287))/1000),20,900000)end
if cl and f.k~='bond'and f.k~='fx'then f.p=v(4,z(f.p*0.62))end
f.h[#f.h+1]=aK;if#f.h>24 then table.remove(f.h,1)end
end
for E,f in ipairs(q.a)do if f.k=='fund'and a6>0 then local V=ah/a6;if q.mean then f.p=v(50,z(f.p*ab(V/q.mean,0.5,1.5)))end end end
q.mean=a6>0 and z(ah/a6)or nil
if cl then q.news={d=C(),s=b(false,'The exchange has crashed. Brokers are counting what a pencil costs.')}end
if q.news and q.news.d==C()and next(q.own)then a.log(b(false,'Exchange'),q.news.s)end
q.q=(q.q or 0)+1
if q.q>=13 then q.q=0;local _=0
for m,k in pairs(q.own)do local f=q.a[m];if f and k.n>0 then if f.k=='bond'then _=_+k.n*25 elseif f.k=='co'and not f.dead and not f.x then _=_+k.n*f.v*0.009 elseif f.k=='fund'then _=_+k.n*f.p*0.007 end end end
_=z(_/100);if _>0 then d.cash=d.cash+_;a.log(b(false,'Exchange'),b(false,'Dividends and interest: ')..a.dollars(_)..'.')end
end
end
function h.buy(m,dc)local f,d,aP=q.a[m],a.person,h.fee()if not aP then a.err=b(false,'No broker can be reached from here.');return false end
local cA=f.p*(1+aP/1000)local k=q.own[m]or{n=0,b=0}local g=F(J(F(dc,d.cash)*100/cA),J(800000/f.p)-k.n)
if g<1 then a.err=b(false,'Not enough for a single one, or no more are sold to you.');return false end
return B.tx(function()local A=F(d.cash,math.ceil(g*cA/100));d.cash=d.cash-A;k.n=k.n+g;k.b=k.b+A;q.own[m]=k
a.err=b(false,'Bought: ')..g..b(false,' for ')..a.dollars(A)..'.';bg.gainCraft(d,11,x(4)==1 and 1 or 0);return true
end)end
function h.sell(m,ar)local f,d,k,aP=q.a[m],a.person,q.own[m],h.fee()if not aP or not k or k.n<1 then a.err=b(false,'Cannot sell now.');return false end
return B.tx(function()local g=ar and v(1,J(k.n*ar))or k.n;local _=J(g*f.p*(1-aP/1000)/100);local aT=z(k.b*g/k.n)d.cash=d.cash+_;k.n=k.n-g;k.b=k.b-aT;if k.n<1 then q.own[m]=nil end
a.err=b(false,'Sold for ')..a.dollars(_)..(_>=aT and b(false,', profit ')or b(false,', loss '))..a.dollars(math.abs(_-aT))..'.';return true
end)end
function h.look(m)local f,d=q.a[m],a.person
if l.S(a.hero)~=f.c then a.err=b(false,'The plant is in ')..l.title(l.Cities()[f.c])..'.';return false end
if not bQ.spend(120)then return false end
return B.tx(function()f.s=C();f.r=f.x and 0 or z(f.v*100/f.p);d.energy=v(0,d.energy-8);return true end)
end
function h.seen(f)if not f.s or C()-f.s>120 then return b(false,'Shares in the paper are one thing, the plant is another. Go and see for yourself.')end
if f.r==0 then return b(false,'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.')end
return f.r>=115 and b(false,'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')or f.r<=87 and b(false,'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
or b(false,'You saw an ordinary plant and ordinary smoke. The price is fair.')end
function h.expose(m)local f,d=q.a[m],a.person
if not(f.x and f.s and C()-f.s<=120)then return false end
return B.tx(function()f.p,f.v,f.x,f.dead=4,60,nil,true;d.cash=d.cash+60;a.Politics.addFame(l.S(a.hero)or f.c,10);a.err=b(false,'The paper printed the photo of the fence. You get $60 and fame +10.');if a.Past then a.Past.add(b(false,'You exposed a plant that never was: ')..h.name(f)..'.')end;return true end)
end
function h.worth(t)return v(0,a.Biz.liquidationValue(t))+v(0,z((q.avg and q.avg[t.id]or t.lastProfit or 0)*45))end
function h.issue(t,bH)local i=h.worth(t)if t.illegal then a.err=b(false,'An illegal workshop is not listed.');return false end
if i<5000 then a.err=b(false,'The exchange lists firms from $5000. Yours makes ')..a.dollars(i)..'.';return false end
local o=q.ipo[t.id]or{s=0,m=60}if o.s+bH>80 then a.err=b(false,'No more than 80% can be sold.');return false end
return B.tx(function()local _=z(i*bH/100*0.92);a.person.cash=a.person.cash+_;o.s=o.s+bH;q.ipo[t.id]=o
a.err=b(false,'The issue is sold. You get ')..a.dollars(_)..'.'a.log(b(false,'Exchange'),t.name..b(false,': shares sold ')..o.s..'%.');if a.Past and o.s==bH then a.Past.add(t.name..b(false,' went public.'),true)end;return true
end)end
function h.buyback(t)local o,d=q.ipo[t.id],a.person;local A=z(h.worth(t)*o.s/100*1.1)if d.cash<A then a.err=b(false,'You need ')..a.dollars(A)..'.';return false end
return B.tx(function()d.cash=d.cash-A;q.ipo[t.id]=nil;return true end)end
local dp=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(cv)local t=a.Biz.firms[cv];local o=t and q.ipo[t.id];local i=o and a.Biz.liquidationValue(t)local ag,_=dp(cv)if ag and o then a.person.cash=v(0,a.person.cash-z(i*o.s/100));q.ipo[t.id]=nil end
return ag,_
end
local function c3(d,Y)q.avg=q.avg or{}for j=#a.Biz.firms,1,-1 do local t=a.Biz.firms[j]q.avg[t.id]=z((q.avg[t.id]or t.lastProfit or 0)*0.85+(t.lastProfit or 0)*0.15)local o=q.ipo[t.id]if o then
local by=z(v(0,t.lastProfit or 0)*o.s/100);local f=F(by,v(0,t.cash));t.cash=t.cash-f;d.cash=v(0,d.cash-(by-f))
o.m=ab(o.m+((t.lastProfit or 0)>0 and 1 or-3),0,100)if o.s>50 and o.m<15 then
local G=t.name..b(false,': the shareholders removed you and paid you your part.');a.Biz.closeAndSellFirm(j);a.log(b(false,'Exchange'),G);if Y then Y.stopReason=G end
elseif not a.noEvents and not P.q[1]and x(40)==1 and l.S(a.hero)then P.push('sx_meet',{f=t.id,n=t.name})end
end
end
end
local function bp(f,g)local o=q.ipo[f.f];if o then o.m=ab(o.m+g,0,100)end end
P.add({sx_meet={t={false,'The shareholders meet'},x={false,'{n}. Forty people with five shares and ten questions each. The first: why are there no sandwiches.'},o={
{{false,'Serve sandwiches · $10'},function(d,f)if d.cash<10 then a.err=b(false,'You need $10.');return false end;d.cash=d.cash-10;bp(f,12);return b(false,'The other questions were dropped unanimously.')end},
{{false,'Show an honest report'},function(d,f)bp(f,x(2)==1 and 10 or-4);d.stress=F(100,d.stress+4);return b(false,'The figures were read aloud. One old lady found an error of one cent.')end},
{{false,'Promise mountains of gold'},function(d,f)bp(f,16);d.stress=F(100,d.stress+10);return b(false,'They applauded standing. Now you must find the mountains.')end}}},
sx_tip={t={false,'A whisper at the desk'},x={false,'The broker leans over: "{n}. Do not ask how I know. Tomorrow everybody will."'},o={{{false,'Buy for $30'},function(d,f)bX();local o=q.a[f.i or 2];if d.cash<30 then a.err=b(false,'You need $30.');return false end;if x(100)<=45 then o.p=z(o.p*1.25)else o.p=z(o.p*0.8)end;d.cash=d.cash-30;local k=q.own[f.i or 2]or{n=0,b=0};local g=v(1,J(3000/o.p));k.n,k.b=k.n+g,k.b+30;q.own[f.i or 2]=k;return b(false,'You bought. So did the broker: from you.')end},
{{false,'Thank him and leave'},{stress=-2},{false,'By evening he was whispering it to the whole hall.'}}}}})local function ck(f,y,e,i,K)local g=#f.h+1;local aZ,a9=f.p,f.p
for E,o in ipairs(f.h)do aZ,a9=F(aZ,o),v(a9,o)end
if a9-aZ<f.p*0.06 then aZ,a9=aZ-f.p*0.05,a9+f.p*0.05 end
local bG,b5
for j=1,g do local o=f.h[j]or f.p;local bR,bS=y+z((j-1)*i/v(1,g-1)),e+K-z((o-aZ)*K/v(1,a9-aZ));if bG then a.line(bG,b5,bR,bS);a.line(bG,b5+1,bR,bS+1)end;bG,b5=bR,bS end
end
local function bq(f)local k=f.h[v(1,#f.h-3)]or f.p;local g=z((f.p-k)*100/v(1,k));return(g>0 and'+'or'')..g..'%'end
local function c_(m)local f,d,aP,k=q.a[m],a.person,h.fee(),q.own[m]a.header(h.name(f),ch(f))a.bold(16,82,cj(f.p),200,28);a.text(230,90,b(false,'in a month ')..bq(f),230,18)a.box(14,124,452,130);ck(f,20,132,440,114)a.text(16,264,k and(b(false,'You hold ')..k.n..b(false,' worth ')..a.dollars(J(k.n*f.p/100))..b(false,', paid ')..a.dollars(k.b))or b(false,'You hold none'),448,18)
a.text(16,290,aP and b(false,'Broker\'s fee ')..aP/10 ..'%'or b(false,'The exchange is in big towns. No trading from here.'),448,17)local e=318
if f.k=='co'then e=a.wrap(h.seen(f),e,444,24,3)+6
a.btn(8,406,228,50,b(false,'See the plant · 2 h'),function()h.look(m)end)if f.x and f.r==0 and f.s and C()-f.s<=120 then a.btn(244,406,228,50,b(false,'Tell the paper'),function()h.expose(m)end)else a.btn(244,406,228,50,b(false,'Where it is'),function()local A=l.cityHex(f.c);a.center,a.sel,a.layerKey=A,A,nil;a.screen='map'end)end
end
for j,V in ipairs({25,100,500})do a.btn(8+(j-1)*156,470,152,54,b(false,'For ')..a.dollars(V),function()h.buy(m,V)end)end
a.btn(8,530,464,50,b(false,'Buy for all: ')..a.dollars(d.cash),function()a.confirm(b(false,'Put in everything?'),b(false,'There will be nothing for food and rent until you sell.'),function()h.buy(m,d.cash)end,b(false,'Buy'))end)
if k then a.btn(8,590,228,54,b(false,'Sell half'),function()h.sell(m,0.5)end);a.btn(244,590,228,54,b(false,'Sell all'),function()h.sell(m)end)end
a.bottom(function()q.i=nil end)end
local function aX()bX()if q.i and q.a[q.i]then return c_(q.i)end
a.header(b(false,'The exchange'),b(false,'shares, loans, currencies'))local ah=0;for m,k in pairs(q.own)do if q.a[m]then ah=ah+J(k.n*q.a[m].p/100)end end
a.bold(16,80,b(false,'Your papers are worth ')..a.dollars(ah),448,20)
a.tabs({b(false,'Market'),b(false,'Mine'),b(false,'My issue')})if a.filter==3 then
local f,N=a.pager(628,#a.Biz.firms,3);local e=204
if#a.Biz.firms==0 then a.wrap(b(false,'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'),220,444,26)end
for j=f,N do local t=a.Biz.firms[j];local o=q.ipo[t.id]a.card(8,e,464,130);a.bold(20,e+8,t.name,440,19)a.text(20,e+36,b(false,'The firm is worth ')..a.dollars(h.worth(t))..(o and b(false,' · sold ')..o.s..b(false,'% · mood ')..o.m or''),440,17)
for af,G in ipairs({10,25,40})do a.btn(16+(af-1)*112,e+70,106,50,G..'%',function()a.confirm(b(false,'Sell shares: ')..G..'%?',b(false,'You get ')..a.dollars(z(h.worth(t)*G/100*0.92))..b(false,'. This part of the profit will go to people every week.'),function()h.issue(t,G)end,b(false,'Issue'))end)end
if o then a.btn(352,e+70,112,50,b(false,'Buy back'),function()a.confirm(b(false,'Buy the shares back?'),a.dollars(z(h.worth(t)*o.s/100*1.1))..'.',function()h.buyback(t)end,b(false,'Buy'))end)end
e=e+138 end
a.bottom(a.back);return
end
local am={}for m,f in ipairs(q.a)do if a.filter==1 or q.own[m]then am[#am+1]=m end end
if#am==0 then a.wrap(b(false,'No papers yet. The calmest is the state loan.'),220,444,26)end
local f,N=a.pager(628,#am,6)
for j=f,N do local m=am[j];local o=q.a[m];local e=200+(j-f)*66
a.card(8,e,464,61,function()q.i=m end)a.bold(18,e+7,h.name(o),250,18);a.text(18,e+34,q.own[m]and b(false,'you hold ')..q.own[m].n..' · '..a.dollars(J(q.own[m].n*o.p/100))or ch(o),262,15)
ck(o,286,e+10,76,40);a.bold(374,e+8,cj(o.p),94,17);a.text(374,e+34,bq(o),90,16)end
if q.news and C()-q.news.d<14 then a.text(16,602,q.news.s,448,16)end
a.bottom(a.back)end
B.reg('stock',{reset=function()q=aV()end,week_end=function(d,Y)
if not d.alive then return end
dr(d);c3(d,Y)if next(q.own)and not a.noEvents and not P.q[1]and x(30)==1 and h.fee()and l.S(a.hero)then local m=1+x(F(9,#q.a-1));if q.a[m].k=='co'and not q.a[m].dead then P.push('sx_tip',{i=m,n=h.name(q.a[m])})end end
end,extra=function()return q end,setExtra=function(y)q=aV();for j,T in pairs(y)do q[j]=T end end,deal_cards=function(bi)bi[#bi+1]={b(false,'The exchange: shares, loans, currencies'),function()q.i=nil;a.open('stock',1)end}end,
screens={stock=aX},})
end
do
local a=B.V
local F,v,ab=B.math.min,B.math.max,B.math.clamp
local b,a0=a.L,a.roll
local l,ay,W,a5,P=a.World,a.Civic,a.Town,a.Works,a.Scene
local x=P.dice
local function H(T)return b(T[1],T[2])end
local function C()return a.elapsed or 0 end
local aE={log={}}local h={}a.Alive=h
local bM={{false,'A monument to the station cat'},{false,'A monument to the unknown street sweeper'},{false,'A bronze rider without a horse'},{false,'A monument to the first tram'},
{false,'A girl with an umbrella'},{false,'A monument to the letter Yo'},{false,'The granite loaf'},{false,'A monument to those who wait'}}function h.monument(g)return H(bM[(g-1)%#bM+1])end
local ce={flat={false,'a block of flats'},bc={false,'a business centre'},['13']={false,'a new plant'},sq={false,'a square'},['9']={false,'a monument'}}local bw={[13]={false,'a plant'},[19]={false,'a shop'},[20]={false,'an office'}}
local function bs(c)local I=W.own[c];if not I then I={};W.own[c]=I end;return I end
local function aQ(c,bz)local ba=W.plan(c);local am={}for m=1,ba.n do if bz(ba[m],m)then am[#am+1]=m end end
if#am>0 then local m=am[x(#am)];return m,ba[m]end
end
local function aw(c,G)table.insert(aE.log,1,{c=c,d=C(),s=G});aE.log[13]=nil
if c==l.S(a.hero)then a.log(b(false,'The town'),G)end
end
local function bW(c,m,R)local b1=R=='9'and x(#bM)or nil
bs(c)[m]={k='m',s=R,w=({['9']=6,sq=5,flat=14,bc=20})[R]or 16,ci=1,mn=b1}
return b1 and h.monument(b1)or H(ce[R])end
local function cq(k)return k.t=='park'or k.t=='own'and k.o.k=='m'and not k.o.w and(k.o.s=='park'or k.o.s=='sq'or k.o.s=='9')or k.t=='obj'and k.k==9 and k.u>1 end
local function bU(k)return k.t=='free'or k.t=='ruin'or k.t=='field'or k.t=='wood'or k.t=='own'and k.o.k=='clear'end
local function cH(c)local A=l.Cities()[c].class
local al={'flat'}if A>=2 then al[2]='13'end
if A>=3 and a.year>=1925 then al[#al+1]='bc';al[#al+1]='bc'end
return al[x(#al)]end
function h.replace(c,m,R)local k=W.plan(c)[m]if not k or not cq(k)then return end
local aK=a.lower(W.nameOf(c,m))a5.drop(c,k);local G=bW(c,m,R)aw(c,b(false,'Pulled down: ')..aK..b(false,'. In its place comes ')..G..'.')W.touch();ay.refresh()end
local aB={}function aB.fix(c)
local m,k=aQ(c,function(k)return k.t=='house'and(k.c or 5)<=6 end);if not m then return end
bs(c)[m]={k='alt',tt='house',cc=F(10,(k.c or 5)+3)}return b(false,'An old house was repaired. The tenants look for their windows.')
end
function aB.new(c)local m=aQ(c,bU);if m then return b(false,'Work began: ')..bW(c,m,cH(c))..'.'end end
function aB.mon(c)local m=aQ(c,bU);if m then return b(false,'Soon to open: ')..bW(c,m,x(2)==1 and'9'or'sq')..'.'end end
function aB.open(c)for j,w in pairs(a5.gone[c]or{})do local g=tonumber(j:match('^(%d+):'))if w~='x'and bw[g]then a5.gone[c][j]=nil;return b(false,'Open again: ')..H(bw[g])..'.'end end
end
function aB.green(c)local m,k=aQ(c,cq);if not m then return end
local R=cH(c)if c==l.S(a.hero)and not a.noEvents and not P.q[1]and not(a.jailed and a.jailed())then P.push('al_green',{c=c,i=m,k=R,m=H(ce[R]),n=W.nameOf(c,m)});return end
h.replace(c,m,R)end
function aB.void(c)local m=aQ(c,function(k)return k.t=='house'and(k.c or 5)<=7 end);if not m then return end
bs(c)[m]={k='alt',tt='ruin'}return b(false,'One more house stands empty. Boards in the windows, a cat on the steps.')end
function aB.worn(c)local m,k=aQ(c,function(k)return k.t=='house'and(k.c or 5)>=4 end);if not m then return end
bs(c)[m]={k='alt',tt='house',cc=v(1,(k.c or 5)-2)}end
function aB.shut(c)local m,k=aQ(c,function(k)return k.t=='obj'and k.open and bw[k.k]and k.u>1 end);if not m then return end
a5.gone[c]=a5.gone[c]or{};a5.gone[c][k.k..':'..k.u]=C()
return b(false,'Abandoned: ')..H(bw[k.k])..b(false,'. The watchman stayed, out of habit.')end
function aB.lose(c)local m,k=aQ(c,function(k)return k.t=='own'and k.o.k=='m'and k.o.ci and not k.o.w and(k.o.s=='9'or k.o.s=='sq')end);if not m then return end
local G=a.lower(W.nameOf(c,m));bs(c)[m]={k='clear'}return b(false,'Taken apart for stone: ')..G..'.'end
local cb,b9={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function h.change(c,aj)
local s=l.Cities()[c]if not s or s.ghost then return end
local bm=ay.econState(s).id
local g=0;for E,k in pairs(W.own[c]or{})do if k.k=='alt'or k.ci then g=g+1 end end
local cp=bm=='boom'or bm=='stable'and x(3)>1 or bm=='stagnant'and x(4)==1
aj=aj or cp and cb[x(#cb)]or not cp and b9[x(#b9)]
if g>=16 and aj~='green'and aj~='lose'and aj~='open'then return end
if aj=='new'or aj=='mon'then
local bl,ba=0,W.plan(c);for m=1,ba.n do if bU(ba[m])then bl=bl+1 end end
if bl<5 then return end
end
local G=aB[aj](c)if G then aw(c,G)end
W.touch();if aj=='shut'or aj=='open'then ay.refresh()end
return G
end
function h.news()local ac=aE.log[1];if ac and C()-ac.d<7 then return l.title(l.Cities()[ac.c])..': '..ac.s end end
function h.last(c)for E,ac in ipairs(aE.log)do if ac.c==c then return ac.s end end end
local function b6(f)h.replace(f.c,f.i,f.k)end
P.add({al_green={t={false,'Pegs in the grass'},x={false,'{n}. Men with a tape measure walk the grass. Instead there will be {m}. An old woman on the bench asks if she may finish sitting.'},o={
{{false,'Collect signatures'},function(d,f)d.energy=v(0,d.energy-16)if x(100)<=35+d.stats[5]*4+F(25,a.Politics.getFame(f.c)/3)then a.Politics.addFame(f.c,5);d.mood=F(100,(d.mood or 60)+10);aw(f.c,b(false,'The works were cancelled: people saved the green.'));return b(false,'Even the man with the tape signed. The pegs were pulled out, the bench was painted.')end
b6(f);return b(false,'The signatures were accepted, filed and built over.')end},{{false,'Sign on with the builders'},function(d,f)b6(f);d.cash=d.cash+14;d.energy=v(0,d.energy-20);return b(false,'Two days of work, $14. The old woman got a chair by the fence.')end},
{{false,'Walk past'},function(E,f)b6(f);return b(false,'In a week you could not recall what had grown there.')end}}}})B.reg('alive',{reset=function()aE={log={}}end,week_end=function(d)
if not d.alive then return end
local c,g=l.S(a.hero),#l.Cities()if c and x(3)==1 then h.change(c)end
for E=1,2 do local A=x(g);if A~=c then h.change(A)end end
end,extra=function()return aE end,setExtra=function(y)aE=y or{};aE.log=aE.log or{}end,})
end
do
local a=B.V
local J,F,v,z=B.math.fl,B.math.min,B.math.max,B.math.round
local b=a.L
local l,ay,W,au=a.World,a.Civic,a.Town,a.Items
local function H(T)return b(T[1],T[2])end
local h={}a.Block=h
local a4={{{false,'Flats'},1,0.9,1,0,1},{{false,'Shop'},1.9,1.2,0.6,0.06,1},{{false,'Restaurant'},1.6,1.1,0.85,0.12,2},{{false,'Café, bakery'},1.7,1.2,0.6,0.03,1},
{{false,'Offices'},1.5,0.9,1.1,0.07,2},{{false,'Workshop'},1.6,1.1,0.4,0.08,1},{{false,'Hotel'},1.2,0.8,1.1,0.1,2},{{false,'Empty'},0,1,1,0,1},}h.USE=a4
local bv=9
local function b8(D)return D==bv and b(false,'Your rooms')or H(a4[D][1])end
local bL={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function ap(D)return{D,D,D}end
local function cB(c)return(au.weeklyRoomRent(l.Cities()[c])or 6)/5 end
function h.fit(c,D)return(l.Cities()[c].class or 1)>=a4[D][6]end
function h.grid(c,m)
local k=W.own[c]and W.own[c][m]if not k or k.w then return nil end
if not k.g then
if k.k=='rent'then k.g={ap(1),ap(1),ap(1)}elseif k.k=='home'then local K=a.Works.homeAt(c,m);local g=K and a.Home.shape and#a.Home.shape(K)or 1;k.g={};for t=1,v(1,F(5,g))do k.g[t]=ap(bv)end
else return nil end
end
return k.g,k
end
function h.made(k)local D=bL[k.k:sub(3)]or 1
k.k='block';k.g={ap(D)}k.g[2]=ap(D==2 and 1 or D==4 and 1 or D==6 and 5 or D)if D==5 or D==7 then k.g[3]=ap(D)end
end
function h.name(k)if k.k~='block'then return b(false,'Building: ')..a.lower(b8(bL[k.k:sub(3)]or 1))end
local g,aU={},8
for E,I in ipairs(k.g)do for E,D in ipairs(I)do D=math.abs(D);g[D]=(g[D]or 0)+1;if D~=8 and g[D]>(g[aU]or 0)then aU=D end end end
return b(false,'Your building: ')..a.lower(b8(aU))end
function h.income(c,k)local g,ah,cx,s={},0,false,l.Cities()[c]
for E,I in ipairs(k.g)do for E,D in ipairs(I)do if D>0 then g[D]=(g[D]or 0)+1;if D==6 then cx=true end end end end
for t,I in ipairs(k.g)do for E,D in ipairs(I)do
local w=a4[D]if w and h.fit(c,D)then ah=ah+w[2]*(t==1 and w[3]or w[4])*(1+F(8,g[D]-1)*w[5])*((cx and(D==1 or D==7))and 0.75 or 1)end
end end
local b0=0;for E,o in pairs(W.own[c]or{})do if o.g and not o.w then b0=b0+1 end end
return z(ah*cB(c)*(ay.econState(s).mult or 1)/(1+v(0,b0-1)*0.12))end
function h.week(d,Y)local ai=0
for c,av in pairs(W.own)do for E,k in pairs(av)do if k.g and not k.w then
ai=ai+h.income(c,k)for E,I in ipairs(k.g)do for j,D in ipairs(I)do if D<0 then I[j]=-D end end end
end end end
ai=z(ai-v(0,ai-250)*0.4);d.cash=d.cash+ai
if Y and ai>0 then Y.earned=(Y.earned or 0)+ai end
end
function h.fitCost(c,D)return v(4,z(cB(c)*(D==8 and 3 or 15)*v(1,a4[D][2])))end
function h.set(c,m,t,j,D,ai)local O,k=h.grid(c,m)if not O or not O[t]then return false end
if not h.fit(c,D)then a.err=b(false,'The town is too small for it.');return false end
if D==6 and t>1 then a.err=b(false,'Machines stand on the ground floor only.');return false end
local g,bo=0,0
for o,I in ipairs(O)do for af,y in ipairs(I)do local cu=o==t and(ai or af==j);if cu and math.abs(y)~=D then g=g+1 end;if y==bv and not cu then bo=bo+1 end end end
if g==0 then return false end
if k.k=='home'and bo==0 then a.err=b(false,'Keep one room: you live here.');return false end
local ad=g*h.fitCost(c,D)if a.person.cash<ad then a.err=b(false,'You need ')..a.dollars(ad)..'.';return false end
return B.tx(function()a.person.cash=a.person.cash-ad
for af=1,3 do if ai or af==j then if math.abs(O[t][af])~=D then O[t][af]=-D end end end
k.c=(k.c or 0)+z(ad/2);W.touch();return true
end)end
function h.floorCost(c,O)return z((au.homePrice(l.Cities()[c])or 400)*(0.2+#O*0.03))end
function h.maxFloors(c)return F(5,2+(l.Cities()[c].class or 1))end
function h.addFloor(c,m)
local O,k=h.grid(c,m);local d=a.person
if#O>=h.maxFloors(c)then a.err=b(false,'Nothing higher is allowed here.');return false end
local ad=h.floorCost(c,O)if d.cash<ad then a.err=b(false,'You need ')..a.dollars(ad)..'.';return false end
return B.tx(function()d.cash=d.cash-ad;O[#O+1]={-8,-8,-8};k.c=(k.c or 0)+z(ad*0.6);W.touch();return true end)end
function h.takeCost(c)return z((au.homePrice(l.Cities()[c])or 400)*0.3)end
function h.take(c,m)local k,d=W.own[c][m],a.person
if k.k~='lot'or k.b~='house'and k.b~='bld'then return false end
local ad=h.takeCost(c)if d.cash<ad then a.err=b(false,'You need ')..a.dollars(ad)..'.';return false end
return B.tx(function()d.cash=d.cash-ad
local O={};for t=1,F(h.maxFloors(c),k.b=='bld'and 3 or 2)do O[t]={-8,-8,-8}end
W.own[c][m]={k='block',g=O,c=(k.c or 0)+ad};W.touch();h.open(c,m);return true
end)end
function h.has(c)for E,k in pairs(W.own[c]or{})do if k.g and k.k~='home'and not k.w then return true end end return false end
function h.open(c,m)h.at={c,m};h.f,h.k,h.all=1,1,true;a.screen='block'end
local function cU(y,e,i,K,D,dw)a.box(y,e,i,K)local f=math.abs(D)if D<0 then for o=1,5 do a.line(y+o*22,e+K,y+o*22+18,e)end;a.cut(y+6,e+K/2-13,i-12,26)elseif f==1 or f==7 or f==bv then for o=0,2 do a.box(y+16+o*42,e+6,22,15);a.line(y+27+o*42,e+6,y+27+o*42,e+21)end
elseif f==5 then a.box(y+8,e+5,i-16,16);for o=1,7 do a.line(y+8+o*16,e+5,y+8+o*16,e+21)end
elseif f==6 then for o=0,3 do a.line(y+10+o*32,e+21,y+10+o*32,e+6);a.line(y+10+o*32,e+6,y+42+o*32,e+21)end
elseif f<8 then for o=0,7 do if o%2==0 then a.ink(y+8+o*16,e+5,16,8)else a.box(y+8+o*16,e+5,17,8)end end;a.line(y+8,e+21,y+i-8,e+21)end
a.text(y+3,e+K-25,b8(f),i-6,16,true)end
local function aX()local c,m=h.at and h.at[1],h.at and h.at[2]local O,k=nil,nil
if c then O,k=h.grid(c,m)end
if not O then a.screen='town';return end
h.f=F(h.f or 1,#O)a.header(k.k=='home'and b(false,'Your house by floors')or k.k=='rent'and b(false,'Tenement')or h.name(k),l.title(l.Cities()[c])..b(false,' · a week ')..a.dollars(h.income(c,k)))
local K=58;local bb=96+(5-#O)*K/2
a.ink(16,bb-8,448,5)for t=#O,1,-1 do local e=bb+(#O-t)*K
for j=1,3 do local y=20+(j-1)*147
cU(y,e,146,K,O[t][j],t==1)if h.f==t and(h.all or h.k==j)then a.box(y+2,e+2,142,K-4);a.box(y+3,e+3,140,K-6)end
a.hit(y,e,146,K,function()if h.f==t and h.k==j then h.all=not h.all end;h.f,h.k=t,j end,b(false,'Floor ')..t)
end
end
a.ink(6,bb+#O*K,468,4)a.text(16,398,(h.all and b(false,'Floor ')..h.f or b(false,'Floor ')..h.f..b(false,', room ')..h.k)..b(false,'. Tap again: whole floor or one room.'),448,16)for D=1,8 do local y,e=8+(D-1)%2*236,424+J((D-1)/2)*50
a.btn(y,e,228,45,H(a4[D][1])..' · '..a.dollars(h.fitCost(c,D)*(h.all and 3 or 1)),function()h.set(c,m,h.f,h.k,D,h.all)end)end
a.btn(8,628,464,50,#O>=h.maxFloors(c)and b(false,'No higher here')or b(false,'Add a floor · ')..a.dollars(h.floorCost(c,O)),function()h.addFloor(c,m)end)
a.bottom(function()a.screen='town'end)end
local cc={{'home',{false,'A house to live in'}},{'rent',{false,'Tenement'}},{'g:shop',{false,'Shop with flats above'}},{'g:rest',{false,'Restaurant on two floors'}},{'g:cafe',{false,'Café or bakery'}},
{'g:office',{false,'Office building'}},{'g:work',{false,'Workshop with an office'}},{'g:hotel',{false,'Hotel'}}}function h.label(R)for E,w in ipairs(cc)do if w[1]==R then return a.lower(H(w[2]))end end return R end
function h.price(c,R)local i=au.homePrice(l.Cities()[c])or 400;return z(i*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[R]or 1.35))end
function h.raise(c,m)h.at={c,m};a.screen='raise'end
local function c0()local c,m=h.at and h.at[1],h.at and h.at[2]
local k=c and W.own[c]and W.own[c][m]if not k or k.k~='lot'then a.screen='town';return end
a.header(b(false,'What to build'),b(false,'every floor can be rebuilt later'))for o,w in ipairs(cc)do local bz=w[1]:sub(1,2)~='g:'or h.fit(c,bL[w[1]:sub(3)])
a.btn(8,76+(o-1)*60,464,54,H(w[2])..(bz and b(false,' · about ')..a.dollars(a.Works.usual(c,a.Works.plan(c,m,'build',w[1],'me')))or b(false,' · small town')),function()if not bz then a.err=b(false,'The town is too small for it.');return end
local ag,V=W.canBuild(c,m,w[1]);if ag then a.Works.tender(a.Works.plan(c,m,'build',w[1],'me'))else a.err=V end end)end
a.btn(8,562,464,54,b(false,'A plant or a stall: a business here'),function()h.want={c,m};a.open('business',2)end)
a.wrap(b(false,'A plant grows with workshops on the next plots.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
B.reg('block',{reset=function()h.at,h.want=nil,nil end,week_end=function(d,Y)if d.alive then h.week(d,Y)end end,screens={block=aX,raise=c0}})
end
