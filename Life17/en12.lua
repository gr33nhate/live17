local B=L17
do
local a=B.V
local R,P,I,C,N=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,_=a.L,a.roll
local v,cH,X,Q,aq,cG,b9=a.World,a.Know,a.Hero,a.Scene,a.Week,a.Jobs,a.Transit
local w=Q.dice
local function E(F)return b(F[1],F[2])end
local function D()return a.elapsed or 0 end
local ao=25
local l
local function ak()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
l=ak()local n={}a.Band=n
function n.get()return l end
local aS={{{false,'Folk songs'},0,2100},{{false,'Waltzes and romances'},0,1950},{{false,'Brass band'},1850,2100},{{false,'Jazz'},1917,2100},{{false,'Tango'},1905,2100},{{false,'Rock and roll'},1955,2100},{{false,'Songs with a guitar'},1955,2100},{{false,'Electronic music'},1980,2100},
}local bx={{false,'violin'},{false,'drums'},{false,'bass'},{false,'trumpet'},{false,'accordion'},{false,'piano'},{false,'voice'}}local ag={{false,'fast'},{false,'slow'},{false,'funny'}}local by={{false,'Three Suitcases'},{false,'The Late Tram'},{false,'North Wind'},{false,'The Copper Kettle'},{false,'The Downstairs Neighbours'},{false,'Moon Carpenters'},{false,'Second Wind'},{false,'Emergency Exit'},{false,'The Ginger Cat'},{false,'A Full Carriage'}}
local b7={{false,'The last'},{false,'The wet'},{false,'The neighbour\'s'},{false,'The night'},{false,'The paper'},{false,'The old'},{false,'The loving'},{false,'Another\'s'},{false,'The blue'},{false,'The tipsy'}}
local b8={{false,'tram'},{false,'umbrella'},{false,'platform'},{false,'snow'},{false,'postman'},{false,'waltz'},{false,'lighthouse'},{false,'suitcase'},{false,'lantern'},{false,'rain'},{false,'address'},{false,'drum'}}
local am={{{false,'In the street, by the fountain'},40,0,30,1,0},{{false,'A café'},70,3,90,1,0},{{false,'A club'},220,18,75,2,18},{{false,'The theatre'},700,80,50,3,40},{{false,'The stadium'},4000,350,25,3,70},}n.HALL=am
function n.fame()local q,t=0,0
for c,y in ipairs(v.Cities())do if not y.ghost then q=q+(l.pop[c]or 0)*y.class;t=t+100*y.class end end
return t>0 and C(q/t*100)or 0
end
function n.rank(r)r=r or n.fame()return r>=60 and b(false,'a legend')or r>=35 and b(false,'stars')or r>=15 and b(false,'known in the region')or r>=4 and b(false,'local favourites')or b(false,'nobody knows you yet')
end
local function aM(d,m)return N(C(d),0,m or 100)end
local function aJ(i,m)if not i or not v.Cities()[i]then return end
l.pop[i]=aM((l.pop[i]or 0)+m)if l.pop[i]==0 then l.pop[i]=nil end
end
n.addPop=aJ
local function dd(i,m)local j,e=v.xy(v.cityHex(i))
for c,y in ipairs(v.Cities())do if c~=i and not y.ghost then
local q,t=v.xy(v.cityHex(c))local cd=(q-j)^2+(t-e)^2>(a.year>=1925 and 144 or 64)if not cd or a.Great and a.Great.mast()then aJ(c,m*(cd and 0.15 or 0.3))end
end end
end
local function aZ(m)for O,h in ipairs(l.m)do h.h=aM(h.h+m)end end
local function aE()return X.craftLevel(a.person,ao)end
local function aY()local o=aE()*0.5;local m=0
for O,h in ipairs(l.m)do m=m+h.s end
if#l.m>0 then o=o+m/#l.m*0.3+l.tie*0.2 else o=o+aE()*0.15 end
if a.Goods and a.Goods.has('music')then o=o+4 end
return N(o/10,0,10)end
n.level=aY
local function bl()local t;for O,o in ipairs(l.songs)do if not t or o.q*10+o.h>t.q*10+t.h then t=o end end;return t end
n.hit=bl
local function a4(m)local d=a.person;if d.energy<m+5 then a.err=b(false,'No strength left. Rest first.');return true end end
function n.start(V,aQ)return B.tx(function()l.on=true;l.name=V;l.st=aQ;l.day=D()if aE()<8 then X.gainCraft(a.person,ao,8)end
a.log(b(false,'Music'),b(false,'You go on stage as '..V..'.'))
if a.Past then a.Past.add(b(false,'On stage for the first time: '..V..'.'))end
return true
end)end
function n.rehearse()if l.reh==D()then a.err=b(false,'Enough for today: the neighbours are knocking.');return false end
if a4(14)then return false end
if not aq.spend(120)then return false end
return B.tx(function()local d=a.person
l.reh=D();d.energy=d.energy-14
X.gainCraft(d,ao,aE()<50 and 2 or 1)l.tie=aM(l.tie+5+w(4));aZ(1)for O,h in ipairs(l.m)do if w(3)==1 then h.s=aM(h.s+1)end end
a.err=#l.m==0 and b(false,'You played for two hours. The cat stayed to the end.')or b(false,'Harmony ')..l.tie..'.'return true
end)end
function n.compose(c)if a4(18)then return false end
if l.wr and D()-l.wr<6 then a.err=b(false,'No words come. A new song in days: ').. 6-(D()-l.wr)..'.';return false end
if not aq.spend(180)then return false end
return B.tx(function()local d=a.person
d.energy=d.energy-18;l.wr=D()local y=E(b7[w(#b7)])..' '..E(b8[w(#b8)])local dc=math.abs((d.mood or 60)-55)/15+(d.stress or 0)/40
local u=N(C(1+aE()/16+(d.stats[4]+d.stats[6])/6+dc+w(4)-3),1,10)
if#l.songs>=8 then local J=1;for A,o in ipairs(l.songs)do if o.q<l.songs[J].q then J=A end end;table.remove(l.songs,J)end
l.songs[#l.songs+1]={t=y,k=c,q=u,h=0}X.gainCraft(d,ao,1)a.err='«'..y..'»: '..(u>=9 and b(false,'everyone fell silent, then asked to hear it again.')or u>=6 and b(false,'a good song.')or u>=4 and b(false,'it can be sung.')or b(false,'only mother will understand it.'))
a.log(b(false,'Music'),b(false,'A new song ')..'«'..y..'».')return true
end)end
function n.people(i)local W,ae={},a.year*12+a.current()for c=1,3 do
local o=i*71+c*13
local r=_(o,ae,2)==1
local m=E((r and{{false,'Olga'},{false,'Nina'},{false,'Rita'},{false,'Vera'}}or{{false,'Gleb'},{false,'Anton'},{false,'Mark'},{false,'Boris'}})[_(o,ae+3,4)])..' '..E(({{false,'Strauss'},{false,'Grom'},{false,'Lind'},{false,'Volt'},{false,'Bach'},{false,'Sokolik'}})[_(o,ae+4,6)])
local aN;for O,h in ipairs(l.m)do if h.n==m then aN=true end end
if not aN then W[#W+1]={n=m,f=r,i=_(o,ae+1,#bx),s=15+_(o,ae+2,60),h=70,c=i}end
end
return W
end
function n.hire(h)if#l.m>=4 then a.err=b(false,'There are five of you. A sixth will not fit on the poster.');return false end
if h.s>35+n.fame()and h.s>aE()+25 then a.err=b(false,'"With you? Some day. When people have heard of you."');return false end
return B.tx(function()l.m[#l.m+1]=h;l.tie=I(5,l.tie-12);a.err=h.n..b(false,' is with you now.');a.log(b(false,'Music'),a.err);return true end)
end
local function bP(c,aH)local h=table.remove(l.m,c);l.tie=I(5,l.tie-10);a.log(b(false,'Music'),h.n..': '..aH);return h end
function n.fire(c)return B.tx(function()bP(c,b(false,'you parted.'));aZ(-6);return true end)end
local ax={
{{false,'They are dancing in the aisle. Somebody took off his boots.'},1},{{false,'They stamp to the beat and the chandelier counts with them.'},1},{{false,'Couples moved closer. An old man in the third row took off his hat.'},2},
{{false,'The hall is quiet, rain can be heard on the roof.'},2},{{false,'Somebody looks at his watch. His neighbour looks at it too.'},3},{{false,'The public studies the ceiling. It is a good ceiling, but still.'},3},
{{false,'A shout from the gallery: "Where did you learn to play like that?" Laughter.'},4},{{false,'The lights went out. The hall hums and waits for a word from you.'},4},
{{false,'They want that one song. Nobody recalls its name, but they sing it.'},5},{{false,'The front row brought a banner with a line from your song.'},5},
}local b_={{false,'A fast one, and louder'},{false,'A slow one, under the breath'},{false,'A solo'},{false,'Talk to the hall'},{false,'The big song'}}local cF={{false,'The floor heaves. The barmaid dances with a fire extinguisher.'},{false,'Nobody claps at the last note: they fear to scare it off.'},{false,'The watch is forgotten. So is the ceiling.'},{false,'Laughter, then silence, then they are yours.'},{false,'Everyone sings. You merely hold on.'}}
local cC={{false,'The fast one was faster than the hall.'},{false,'Slow. Too slow. Somebody yawned in key.'},{false,'The solo pleased the one who played it.'},{false,'The joke reached the fifth row and stayed there.'},{false,'The big song was spent at the wrong time.'}}
function n.halls(i)local y=v.Cities()[i];local W={}for c,f in ipairs(am)do if y.class>=f[5]then W[#W+1]=c end end
return W
end
function n.crowd(i,c)local f,d=am[c],l.pop[i]or 0
local bW=c==1 and 0.5 or N(0.3+d/100*0.8-(c-2)*0.07,0.06,1)if l.last[i]and D()-l.last[i]<28 then bW=bW*0.45 end
local y=v.Cities()[i]return I(3,P(f[2],C(f[2]*bW),C((y.live or y.pop)*0.25)))end
function n.play(c)local d,i=a.person,v.S(a.hero)if not i or v.Cities()[i].ghost then return false end
local f=am[c]if#l.songs<2 then a.err=b(false,'You need at least two songs of your own.');return false end
if l.last[i]and D()-l.last[i]<3 then a.err=b(false,'The posters are still wet. Give the town a couple of days or go to another.');return false end
if(l.pop[i]or 0)<f[6]then a.err=b(false,'This hall wants a name people know: you need ')..f[6]..b(false,', you have ')..(l.pop[i]or 0)..'.';return false end
if d.cash<f[3]then a.err=b(false,'The rent is ')..a.dollars(f[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b(false,'Too late: the public is asleep.');return false end
if a4(26)then return false end
return B.tx(function()
d.cash=d.cash-f[3]local u={};for A=1,5 do u[A]=w(#ax);for K=1,A-1 do if u[K]==u[A]then u[A]=u[A]%#ax+1 end end end
l.gig={c=i,k=c,i=1,q=u,p=0,n=n.crowd(i,c),hall=12+C(aY()),air=70}a.screen='gig';return true
end)end
function n.effect(q)local p,d=l.gig,a.person
if not p.hall then p.hall,p.air=N(20+p.p*5,5,70),60 end
local aF=ax[p.q[p.i]][2]==q
local f=({22,14,10+C(aY()),9+C(d.stats[5]*0.7),p.hall>=60 and 34 or 20})[q]local at=({-28,16,-14,8,-26})[q]if not aF then f=C(f/3)-2 end
if q==1 and p.prev==2 then f=f+9 end
if q==p.prev then f=C(f/2)-2 end
if p.air+at<0 then f=-8 end
return f,at,aF
end
function n.number(q)local p,d=l.gig,a.person
if not p or p.done then return end
B.tx(function()if q==5 then if p.big then a.err=b(false,'The big song has been played tonight.');return false end;p.big=true end
local f,at,aF=n.effect(q)if p.air+at<0 then p.say=b(false,'No strength left: you lost it halfway and finished on your feet.')elseif aF then p.say=E(cF[q])elseif f>4 then p.say=b(false,'Polite applause.')else p.say=E(cC[q])end
f=f+w(5)-3
p.hall=N(p.hall+f,0,100);p.air=N(p.air+at,0,100);p.prev=q;p.p=p.p+(aF and 3 or 0)p.i=p.i+1
if p.i>5 then
local f=am[p.k]local av=N(p.hall/100,0,1)local c9=l.last[p.c]and D()-l.last[p.c]<28
local c_=C(p.n*f[4]/100*(p.k==1 and av*1.6 or 1))
local ai=C(c_/(1+#l.m*0.2))local ab=C(av*(6+p.k*4)*(c9 and 0.3 or 1)*(1-(l.pop[p.c]or 0)/160)-(av<0.3 and 4 or 0))d.cash=d.cash+ai;d.energy=I(3,d.energy-26);d.mood=N((d.mood or 60)+C(av*16-4),0,100);d.stress=N((d.stress or 0)+C(6-av*14),0,100)
aJ(p.c,ab);if ab>0 then dd(p.c,ab)end
l.last[p.c]=D();l.n=l.n+1;l.best=I(l.best,p.n);aZ(av>0.5 and 6 or-4)X.gainCraft(d,ao,2);for O,o in ipairs(l.songs)do o.h=aM(o.h+C(o.q*av*f[2]^0.3/2))end
if a.Politics and ab>2 then a.Politics.addFame(p.c,R(ab/3))end
p.done,p.got,p.up,p.gr=true,ai,ab,av
l.tour[p.c]=D()local m=0;for s,M in pairs(l.tour)do if D()-M>70 then l.tour[s]=nil else m=m+1 end end
if m>=5 then
l.tour={};l.tours=(l.tours or 0)+1
local cr=20+n.fame()*4;d.cash=d.cash+cr;p.tour=cr
for s in pairs(l.pop)do aJ(s,5)end
if a.Past then a.Past.add(b(false,'A tour: five towns in one go.'))end
end
a.log(b(false,'Concert'),v.title(v.Cities()[p.c])..', '..a.lower(E(f[1]))..b(false,': public ')..p.n..', +'..a.dollars(ai)..'.')
aq.spend(180)end
return true
end)end
function n.record()local o,d=bl(),a.person
if a.year<1900 then a.err=b(false,'Records are not invented yet. But songs are sung in the streets.');return false end
if#l.songs<4 then a.err=b(false,'A record needs four songs.');return false end
if l.rd and D()-l.rd<120 then a.err=b(false,'The last record is still warm. Days to the next: ').. 120-(D()-l.rd)..'.';return false end
if d.cash<60 then a.err=b(false,'The studio costs $60.');return false end
if v.city(a.hero).class<2 then a.err=b(false,'Only towns have a studio.');return false end
return B.tx(function()d.cash=d.cash-60;l.rd=D()local u=0;for O,j in ipairs(l.songs)do u=u+j.q end;u=u/#l.songs*0.5+aY()*0.5
l.recs[#l.recs+1]={t=o.t,q=C(u*10),w=40}
if#l.recs>4 then table.remove(l.recs,1)end
a.err=b(false,'The record ')..o.t..b(false,' is out. It pays every week while people remember it.')a.log(b(false,'Music'),a.err);return true
end)
end
local function aw()return l.m[1]and l.m[w(#l.m)]end
Q.ext.pop=function(O,F)local s=v.S(a.hero);for c in pairs(l.pop)do aJ(c,F)end;if s then aJ(s,F)end;return b(false,'The group\'s fame ')..(F>0 and'+'or'')..F..'.'end
Q.ext.band=function(O,F)aZ(F);l.tie=aM(l.tie+R(F/2));return b(false,'The group\'s spirits ')..(F>0 and'+'or'')..F..'.'end
Q.add({bd_fight={group=true,t={false,'A quarrel about the name'},x={false,'{n} thinks the names on the poster should go by the alphabet. The name of {n}, naturally, starts with the right letter.'},o={
{{false,'By the alphabet then'},{band=10,mood=-3},{false,'The poster got longer and the group got closer.'}},{{false,'Only the group\'s name'},{band=-8,pop=2},{false,'Everyone was equally hurt. That is unity too.'}}}},
bd_fan={t={false,'An admirer'},x={false,'He has followed you through three towns, knows every word and corrects you when you slip.'},o={{{false,'Let him carry the instruments'},{pop=3,energy=8},{false,'He carries them with care and tells every station about you.'}},
{{false,'Sign a photograph'},{pop=1,mood=8},{false,'He asked you to write: "The words of line two are correct."'}}}},bd_crit={t={false,'The critic'},x={false,'The paper says: "The musicians bravely did without talent." The signature cannot be read.'},o={
{{false,'Print it on the poster'},{pop=4,mood=10},{false,'People came to check in person.'}},{{false,'Rehearse out of spite'},{energy=-18,stress=5,muz=4},{false,'The critic came again and forgot his pencil.'}}}},
bd_lost={t={false,'The lost case'},x={false,'An instrument went off in the wrong luggage van. A telegram came: "Plays well, will return tomorrow."'},o={
{{false,'Play what is at hand'},{pop=3,energy=-12},{false,'The saucepan sounded honest. They asked for an encore with the saucepan.'}},{{false,'Hire another · $9'},{cash=-9,stress=-3},{false,'Somebody had scratched on it: "Cheer up."'}}}},
bd_radio={year=1924,t={false,'The radio calls'},x={false,'They give you six minutes live, between the weather and the price of grain.'},o={{{false,'Play something new'},function(d)local aj=w(10)<=aY()+2;return Q.fx(d,aj and{pop=9,mood=10}or{pop=1,stress=6})..' '..(aj and b(false,'You were heard in every kitchen.')or b(false,'The grain was liked better.'))end},
{{false,'Play the sure thing'},{pop=5},{false,'The speaker forgot the prices and nobody noticed.'}}}},bd_twin={big=true,t={false,'The doubles'},x={false,'In the next town a group performs under your name. Out of tune, they say, but with soul.'},o={
{{false,'Come and join them on stage'},{pop=7,energy=-15,mood=12},{false,'The public guessed who was real and got it wrong. But it was fun.'}},{{false,'Go to court · $20'},{cash=-12,pop=2},{false,'The judge asked for a song. You won by ear.'}}}},
bd_offer={group=true,big=true,t={false,'Poached'},x={false,'{n} has an offer from a famous orchestra: a salary, tails and a personal hat peg.'},o={
{{false,'Pay $30 and put up a peg'},{cash=-30,band=14},{false,'It was the peg that settled it.'}},{{false,'Let the bird fly'},function(O,q)for c,h in ipairs(l.m)do if h.n==q.n then bP(c,b(false,'left for the big orchestra.'));break end end;return b(false,'You played a farewell duet. Then a place on the stage stood empty.')end}}},
bd_yard={t={false,'A song in the yard'},x={false,'Children are singing your song. Their words are different, about a goat, and it must be said: better.'},o={
{{false,'Take the goat verse'},{pop=4,mood=10},{false,'The authors were paid in ice cream. The next day there were twenty of them.'}},{{false,'Sing it the right way'},{mood=6,pop=1},{false,'They heard you out. "The goat is better."'}}}},
})Q.ext.muz=function(d,F)X.gainCraft(d,ao,F);return X.craftName(ao)..' +'..F..'.'end
local function aG(d)if not l.on or not d.alive then return end
for s,F in pairs(l.pop)do local m=F>5 and F*0.985 or F-0.2;l.pop[s]=m>0.5 and m or nil end
local r,af=n.fame(),0
for c=#l.recs,1,-1 do local x=l.recs[c];af=af+x.q/100*(2+r*0.9)*x.w/40;x.w=x.w-1;if x.w<=0 then table.remove(l.recs,c)end end
af=C(af);l.roy=af;if af>0 then d.cash=d.cash+af end
for O,o in ipairs(l.songs)do o.h=I(0,o.h-1)end
if#l.m>0 and D()-(l.gigDay or 0)>0 then
local bL=999;for O,M in pairs(l.last)do bL=P(bL,D()-M)end
if bL>35 then aZ(-4)end
for c=#l.m,1,-1 do if l.m[c].h<=10 then local h=bP(c,b(false,'bored without concerts, left the group.'));a.err=h.n..b(false,' is no longer with you: no concerts for too long.')end end
end
if l.n>0 and D()>=l.next and not a.noEvents and not Q.q[1]and not(a.jailed and a.jailed())and v.S(a.hero)then
local Y={}for c,M in pairs(Q.defs)do if c:sub(1,3)=='bd_'and(not M.group or#l.m>0)and(not M.big or r>=8)and(not M.year or a.year>=M.year)and c~=l.sc then Y[#Y+1]=c end end
table.sort(Y)local c=Y[w(#Y)];local h=aw()if c and Q.push(c,Q.defs[c].group and{n=h.n,f=h.f,c=h.c}or{})then l.sc=c end
l.next=D()+21+w(21)end
end
a.Rules.add('gig',{false,'A concert'},{false,'Warm up the hall in five numbers: the bar "Hall" should come to its end.'},
{false,'The hall shows what it wants, and that number is marked by a black square. Please it and it warms three times as much. Fast songs take strength, slow ones and talking give it back. A fast one right after a slow one hits harder, a repeat is dull. Save the big song: when the hall is past 60 it thunders.'},
{false,'The warmer the hall at the end, the more money and fame. Without strength a number falls apart.'})local function c1(A)local k=a.Pen
return function(G,H,c)
if A==1 then k.limb(G(4),H(70),0.8*c,G(30),H(78),0.8*c,1);k.ball(G(6),H(70),6*c,4,4*c);k.path({G(0),H(84),G(28),H(62)})elseif A==2 then k.ball(G(-20),H(52),10*c,2,2.5*c);k.ball(G(20),H(56),12*c,2,2*c);k.ball(G(0),H(26),17*c,3);k.box(G(-30),H(52),20*c,22*c);k.path({G(20),H(56),G(20),H(4)})
elseif A==3 then k.limb(G(14),H(96),1.4*c,G(14),H(54),1.6*c,1);k.shape({G(4),H(58),G(24),H(58),G(22),H(42),G(30),H(22),G(22),H(4),G(6),H(4),G(-2),H(22),G(6),H(42)},3,2)elseif A==4 then k.shape({G(8),H(84),G(30),H(84),G(38),H(90),G(38),H(76),G(30),H(81),G(8),H(81)},1);k.box(G(14),H(82),10*c,6*c)
elseif A==5 then for u=-3,3 do k.path({G(u*3),H(72),G(u*3),H(50)})end;k.box(G(-12),H(73),24*c,24*c);k.box(G(-18),H(75),6*c,28*c);k.box(G(12),H(75),6*c,28*c)elseif A==6 then k.box(G(-26),H(44),52*c,5*c);for u=0,8 do k.path({G(-24+u*6),H(44),G(-24+u*6),H(39)})end;k.shape({G(-28),H(39),G(28),H(39),G(28),H(4),G(-28),H(4)},4)
elseif A==7 then k.ball(G(12),H(80),2.6*c,1);k.path({G(12),H(79),G(12),H(2)});k.path({G(13),H(79),G(13),H(2)});k.path({G(4),H(1),G(20),H(1)})else k.limb(G(6),H(54),1.2*c,G(34),H(72),1.2*c,1);k.ball(G(4),H(53),4*c,1);k.ball(G(-3),H(50),9*c,3);k.ball(G(8),H(56),7*c,3)end
end
end
local function cy(e,p)local k=a.Pen
local m=1+#l.m;local cn=p and R((p.hall or 0)/25)or 1
e=e+a.oy
local be=N(C((p and p.n or 8)^0.5*1.3),4,17)k.show('stage'..m..cn..be..(p and p.i or 0),8,e,471,e+200,function()for a0=0,1 do for c=1,be-a0 do
local j=240+(c-(be-a0+1)/2)*448/be;local S=e+186-a0*13
if c*7%5<cn then local z=c%2==0 and 1 or-1;k.limb(j+z*8,S+12,3,j+z*13,S-17,2.5,1);k.ball(j+z*13,S-20,3,2)end
local bI=(c*5+a0)%4
if bI==0 then k.shape({j-14,S-3,j+14,S-3,j+14,S-5,j+8,S-5,j+7,S-12,j-7,S-12,j-8,S-5,j-14,S-5},1)elseif bI==1 then k.ball(j,S-9,4,1)end
k.ball(j,S,8,bI==3 and 2 or 1);k.shape({j-14,S+26,j-13,S+13,j-5,S+8,j+5,S+8,j+13,S+13,j+14,S+26},a0==0 and 1 or 4)end end
k.lines(34,e+148,412,12,3);k.box(34,e+146,412,16);k.solid(30,e+143,420,4)for c=0,8 do local j=60+c*45;k.ball(j,e+141,6,2,4)end
for c=1,m do
local j=240+(c-(m+1)/2)*P(86,330/m);local h=l.m[c-(c>(m+1)/2 and 1 or 0)];local aW=c==R((m+1)/2)local y=aW and a.person or h or l.m[1];if aW then h=nil else h=l.m[c<R((m+1)/2)and c or c-1]end
k.man(j,e+141,92,{coat=aW and 1 or c%2==0 and 3 or 2,legs=1,fem=aW and a.person.female or h and h.f,hat=aW and'bowler'or nil,arms=h and h.i==6 and{12,46,-14,46}or h and h.i==4 and{16,80,10,80}or{17,62,-4,54},hold=c1(h and h.i or 8),step=c%2==1})
end
for c=0,10 do k.path({90+c*30,e+122,46+c*39,e+143})end;k.path({80,e+122,400,e+122});k.mark({80,e+122,400,e+122,450,e+143,30,e+143})for z=-1,1 do for u=0,1 do k.ball(240+z*30,e+32+u+(z==0 and 5 or 0),4,2,6)end end
k.shape({196,e+40,284,e+40,264,e+50,216,e+50},3);for c=0,6 do k.path({208+c*11,e+50,208+c*11,e+56})end;k.path({240,e+20,240,e+40});k.path({200,e+40,240,e+20,280,e+40})
for z=-1,1,2 do local j=240+z*232
local d={j,e+6,j-z*96,e+6,j-z*88,e+50,j-z*62,e+92,j-z*34,e+108,j-z*52,e+143,j,e+143}for c=1,8 do k.path({j-z*c*11,e+20,j-z*c*9,e+56,j-z*c*4.4,e+106});k.path({j-z*c*4.4,e+110,j-z*c*6,e+143})end
k.shape({j,e+103,j-z*37,e+104,j-z*35,e+111,j,e+110},1);k.shape(d,2)
end
for c=0,7 do local j=8+c*58;k.shape({j,e+5,j+58,e+5,j+50,e+18,j+29,e+25,j+8,e+18},3,1)end
k.solid(8,e,464,5)k.path({120,e+122,120,e+90,170,e+78,210,e+92,262,e+72,310,e+90,360,e+80,360,e+122})k.ball(318,e+66,12,4);k.box(8,e,463,200)end)
end
local function cP()local p=l.gig
if not p then a.screen='band';return end
if not p.done and a.Rules.gate('gig')then return end
if not p.done then n.effect(1)end
a.header(v.title(v.Cities()[p.c])..', '..a.lower(E(am[p.k][1])),b(false,'public ')..p.n..(p.done and''or b(false,' · number ')..p.i..b(false,' of 5')))
cy(70,p)if a.dry then return end
if p.done then
a.bold(16,290,p.gr>0.75 and b(false,'They would not let you go')or p.gr>0.5 and b(false,'A good night')or p.gr>0.3 and b(false,'It went off')or b(false,'A flop'),448,28,true)local e=a.wrap((p.say or'')..' '..b(false,'Your share is ')..a.dollars(p.got)..b(false,'. Fame in town ')..(p.up>=0 and'+'or'')..p.up..b(false,', now ')..C(l.pop[p.c]or 0)..'.',340,444,28)
if p.tour then a.wrap(b(false,'Five towns in one go: the tour is a success. A bonus of ')..a.dollars(p.tour)..b(false,', people talk of you everywhere.'),e+8,444,28)end
a.btn(8,600,464,70,b(false,'Backstage'),function()B.tx(function()l.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b(false,'Hall'),p.hall,100);a.bar(304,b(false,'Strength'),p.air,100)a.Rules.mark('gig',440,332)a.wrap(p.say or b(false,'The curtain is up. Five numbers, all yours.'),332,414,20,2)
a.wrap(E(ax[p.q[p.i]][1]),378,444,23,2)local cx=p.i<5 and ax[p.q[p.i+1]][2]if cx then a.text(16,428,b(false,'After that they seem to want: ')..a.lower(E(b_[cx]))..'.',448,16)end
for c,M in ipairs(b_)do
local c3=c==5 and bl()and'«'..bl().t..'»'or E(M);local e=452+(c-1)*46
local f,at,aF=n.effect(c)a.card(8,e,464,43,function()n.number(c)end)if aF then a.ink(16,e+15,12,12)end
a.bold(36,e+10,c3,236,18)a.text(272,e+11,c==5 and p.big and b(false,'already played')or b(false,'hall ')..(f>=0 and'+'or'')..f..b(false,', strength ')..(at>0 and'+'or'')..at,190,16)
end
end
local function de()a.header(b(false,'Music'),b(false,'your name on the poster'))l.pick=l.pick or{n=1,s=1}cy(72)local e=a.wrap(b(false,'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.'),278,444,24)+8
local aQ=aS[l.pick.s]a.btn(8,e,464,60,b(false,'Name: ')..E(by[l.pick.n])..' ›',function()l.pick.n=l.pick.n%#by+1 end)a.btn(8,e+68,464,60,b(false,'Play: ')..a.lower(E(aQ[1]))..' ›',function()repeat l.pick.s=l.pick.s%#aS+1 until a.year>=aS[l.pick.s][2]and a.year<=aS[l.pick.s][3]end)
a.btn(8,e+136,464,70,b(false,'Face the public'),function()n.start(E(by[l.pick.n]),l.pick.s);l.pick=nil end)a.bottom(a.back)end
local function cw(i)local Y={}for c,y in ipairs(v.Cities())do if c~=i and not y.ghost then
local t;for O,bX in ipairs(b9.listTickets(i,c))do if bX.seats>0 and(not t or bX.fare<t.fare)then t=bX end end
if t then
local cZ=not l.last[c]or D()-l.last[c]>=28
local bm=1;for O,f in ipairs(n.halls(c))do if(l.pop[c]or 0)>=am[f][6]then bm=f end end
Y[#Y+1]={c=c,tk=t,cost=C(t.fare*(1+#l.m*0.2)),fresh=cZ,gain=C(n.crowd(c,bm)*am[bm][4]/100/(1+#l.m*0.2))-am[bm][3]}
end
end end
table.sort(Y,function(q,t)if q.fresh~=t.fresh then return q.fresh end;local j,e=q.gain-q.cost,t.gain-t.cost;if j~=e then return j>e end;return q.c<t.c end)return Y
end
n.routes=cw
function n.go(x)local d=a.person
if d.cash<x.cost then a.err=b(false,'The tickets cost ')..a.dollars(x.cost)..'.';return false end
cG.guardLeaveTown(v.cityHex(x.c),function()local aj,h=B.tx(function()d.cash=d.cash-(x.cost-x.tk.fare);return true end)aj,h=b9.buyTicket(x.tk)if aj then if a.person.alive and v.S(a.hero)==x.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=h or a.err end
end)end
local function az()if not l.on then return de()end
if l.gig then a.screen='gig';return end
local i,d=v.S(a.hero),a.person
if i and v.Cities()[i].ghost then i=nil end
a.header('«'..l.name..'»',n.rank()..b(false,' · concerts ')..l.n)
a.text(16,78,E(aS[l.st][1])..b(false,' · mastery ')..aE()..(#l.m>0 and b(false,' · harmony ')..l.tie or''),448,18)a.bar(106,b(false,'Fame'),n.fame(),100)a.text(16,132,(l.roy or 0)>0 and b(false,'Records bring ')..a.dollars(l.roy)..b(false,' a week')or b(false,'A tour: five different towns in 70 days'),448,17)
a.tabs({b(false,'Concert'),b(false,'The road'),b(false,'Songs'),b(false,'Group')})if a.filter==1 then
if not i then a.wrap(b(false,'Only birds sing here. Get to a town.'),220,444,26)else
local e=a.wrap(b(false,'In this town you are known at ')..C(l.pop[i]or 0)..b(false,' of 100. ')..(l.last[i]and D()-l.last[i]<28 and b(false,'You have just played here: few will come.')or b(false,'You have not been heard here for a while.')),214,444,24,3)+8
for O,c in ipairs(n.halls(i))do local f=am[c]a.btn(8,e,464,62,E(f[1])..((l.pop[i]or 0)<f[6]and b(false,' · fame needed ')..f[6]or b(false,' · public ')..n.crowd(i,c)..(f[3]>0 and b(false,' · rent ')..a.dollars(f[3])or'')),function()n.play(c)end);e=e+69 end
a.btn(8,620,464,60,b(false,'Rehearsal · 2 h'),n.rehearse)end
elseif a.filter==2 then
local Y=i and cw(i)or{}if#Y==0 then a.wrap(b(false,'No tickets from here. You can walk by the map or catch a lift.'),220,444,26)end
local q,t=a.pager(618,#Y,5)for c=q,t do local x=Y[c];local e=208+(c-q)*80
a.card(8,e,464,74,function()n.go(x)end)a.bold(20,e+11,v.title(v.Cities()[x.c]),250,20)a.text(20,e+42,b(false,'fame ')..C(l.pop[x.c]or 0)..(x.fresh and b(false,' · takings about ')..a.dollars(I(1,x.gain))or b(false,' · played lately')),300,17)
a.bold(330,e+25,b(false,'Go · ')..a.dollars(x.cost),130,18)end
elseif a.filter==3 then
for c,o in ipairs(l.songs)do local e=206+(c-1)*37
a.text(16,e+6,'«'..o.t..'», '..E(ag[o.k]),290,18)for u=1,10 do if u<=o.q then a.ink(316+u*14,e+9,10,12)else a.box(316+u*14,e+9,10,12)end end end
if#l.songs==0 then a.wrap(b(false,'No songs yet. They come best in great joy and in great sorrow.'),220,444,26)end
for c=1,3 do a.btn(8+(c-1)*157,512,150,60,b(false,'New ')..a.lower(E(ag[c])),function()n.compose(c)end)end
a.btn(8,582,464,60,b(false,'Make a record · $60'),n.record)a.text(16,650,b(false,'A song takes 3 hours. Nobody keeps more than eight in mind.'),448,17)else
local e=206
for c,h in ipairs(l.m)do
a.card(8,e,464,66);a.Face.who(13,e+3,0.54,{name=h.n,cid=h.c or 1,fem=h.f,craftId=ao},h.h>70 and 1 or h.h<30 and 2 or nil)a.bold(80,e+8,h.n,240,19);a.text(80,e+36,E(bx[h.i])..' '..h.s..b(false,' · spirits ')..h.h,260,17)a.btn(352,e+10,112,46,b(false,'Part'),function()a.confirm(b(false,'Part ways?'),h.n..b(false,' will leave and the others will not like it.'),function()n.fire(c)end)end)
e=e+71
end
if i and#l.m<4 then
local Y=n.people(i)a.bold(16,e+2,#Y>0 and b(false,'Ready to play in this town:')or b(false,'No more musicians here until next month.'),448,18);e=e+28
for O,h in ipairs(Y)do if e<620 then
a.card(8,e,464,60);a.Face.who(13,e+2,0.48,{name=h.n,cid=h.c,fem=h.f,craftId=ao})a.bold(80,e+7,h.n,240,19);a.text(80,e+33,E(bx[h.i])..b(false,', plays at ')..h.s..b(false,' of 100'),260,17)a.btn(352,e+8,112,44,b(false,'Invite'),function()n.hire(h)end);e=e+65 end end
elseif not i then a.text(16,e+8,b(false,'Musicians are found in towns.'),448,18)end
end
a.bottom(a.back)end
B.reg('band',{reset=function()l=ak()end,week_end=aG,extra=function()return l end,setExtra=function(j)l=ak();for c,F in pairs(j)do l[c]=F end end,
deal_cards=function(al)al[#al+1]={l.on and'«'..l.name..'»: '..n.rank()or b(false,'Music: form a group and tour'),function()a.open('band',1)end}end,screens={band=az,gig=cP},})
end
do
local a=B.V
local R,P,I,C,N=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,_=a.L,a.roll
local v,cH,X,Q,aq,aI,bv=a.World,a.Know,a.Hero,a.Scene,a.Week,a.EduLaw,a.Civic
local w=Q.dice
local function E(F)return b(F[1],F[2])end
local function D()return a.elapsed or 0 end
local g
local function ak()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
g=ak()local n={}a.Street=n
function n.get()return g end
local function bO(i)local y=v.Cities()[i or 0];return y and y.country or v.C(a.hero)end
local function aO(i)return g.heat[bO(i)]or 0 end
n.heat=aO
local function ac(i,m)local s=bO(i);g.heat[s]=N(aO(i)+(g.cop[i]and m>0 and C(m/2)or m),0,100)end
local function V(m)g.rep=N(g.rep+m,0,100);if m>0 then a.Odds.xp(P(12,m*2))end end
n.name=V
local function aC(d)return a.Odds.s(1)*2+a.Odds.s(2)+a.Odds.s(3)+(d.inj and-12 or 0)+R(X.craftLevel(d,24)/4)+R(g.rep/8)end
local function aK()return a.Goods and a.Goods.has('safe')and 8 or 0 end
local function bd()local m=0;for O,h in ipairs(g.gang)do m=m+h.s end;return m end
local function c2()local m=0;for O,F in pairs(g.turf)do if F>=100 then m=m+1 end end;return m end
function n.title()local c=c2()return c>=3 and b(false,'king of the streets')or c>0 and b(false,'boss of a town')or g.rep>=50 and b(false,'people step aside')or g.rep>=20 and b(false,'a known name')or g.rep>0 and b(false,'small fry')or b(false,'clean hands')
end
function n.boss(i)local y=v.Cities()[i]local m=(g.dead[i]or 0)local cX=E(({{false,'Sava'},{false,'Foma'},{false,'Arkady'},{false,'Miron'},{false,'Luka'},{false,'Klim'}})[_(i*7,731+m,6)])local c7=E(({{false,'the Tailor'},{false,'Crosseye'},{false,'the Bookkeeper'},{false,'the Quiet'},{false,'the Butcher'},{false,'the Fiddler'},{false,'the Nail'}})[_(i*11,733+m,7)])
return cX..' '..c7,12+y.class*14+(10-(y.d and y.d.safe or 5))*3+_(i,735+m,15)end
local function ad(i,cM,cW,cO,cK)local s=a.Odds.caught(i,14+(cK or 0))if w(100)>s then return false end
aI.openCase(i,cM,cW,cO,3);a.Politics.addFame(i,-5);return true
end
local function aL(z,c5)local d=a.person
if a.jailed and a.jailed()then return false end
if d.energy<z+8 then a.err=b(false,'No strength for such a job.');return false end
if g.last==D()then a.err=b(false,'Enough for today. The greedy are caught first.');return false end
return aq.spend(c5)end
local function aR(d,m)d.cash=d.cash+m;g.got=(g.got or 0)+m end
local function cm(T,m)return I(1,C(m*({0,0.7,1,1.5})[T+1]))end
function n.pocket()local i,d=v.S(a.hero),a.person
if not aL(8,60)then return false end
return B.tx(function()
g.last=D();g.jobs=g.jobs+1;d.energy=d.energy-8;ac(i,3)return a.Hands.gig('purse',{id='purse',c=i,lv=P(3,v.Cities()[i].class),dark=1,back='street'})end)end
function n.shoplift()local i,d=v.S(a.hero),a.person
if not aL(10,60)then return false end
return B.tx(function()g.last=D();g.jobs=g.jobs+1;d.energy=d.energy-10;ac(i,4)return a.Hands.gig('shelf',{id='shelf',c=i,lv=1,dark=1,back='street'})end)end
local function cS()local a5,a9=a.Gigs.ENDS,a.Gigs.NAMES
a9.purse,a9.shelf,a9.burgle,a9.big={false,'Picking pockets'},{false,'Shoplifting'},{false,'The back door'},{false,'The strongroom'}
a5.purse=function(s,T,p)if T>0 then local m=cm(T,3+w(5)+v.Cities()[p.c].class*4);aR(a.person,m);V(1);return b(false,'The purse held ')..a.dollars(m)..b(false,' and a stranger\'s comb.')end
if s.quit then return b(false,'At least your conscience will sleep.')end
return ad(p.c,b(false,'Pickpocketing'),12,7,22)and b(false,'You were taken to the station, there will be a trial.')or b(false,'You broke free and did not look back for two blocks.')
end
a5.shelf=function(s,T,p)if T>0 then
local m=cm(T,5+w(5)+v.Cities()[p.c].class*5);aR(a.person,m);V(1);a.person.rations=(a.person.rations or 0)+1
return b(false,'The things went for ')..a.dollars(m)..b(false,', and the sausage stayed with you.')..(T==1 and ad(p.c,b(false,'Shoplifting'),16,8,-6)and b(false,' The owner remembered your face. There will be a trial.')or'')
end
if s.quit then return b(false,'The change was right.')end
return ad(p.c,b(false,'Shoplifting'),16,8,24)and b(false,'The station is across the road. There will be a trial.')or b(false,'You were chased out with a broom. A new one, from the same shop.')
end
a5.burgle=function(s,T,p)if T>0 then n.enter(p.k,p.c,T);p.back='burgle';return b(false,'The door opened. The house sleeps.')end
if s.quit then return''end
return ad(p.c,b(false,'Attempted burglary'),25,9,4)and b(false,'A neighbour with a lantern heard the creak. There will be a trial.')or b(false,'The dog behind the fence kept a tactful silence.')
end
a5.big=function(s,T,p)return n.raid(p.k,p.p,T,s)end
end
function n.mug()local i,d=v.S(a.hero),a.person
if not aL(16,90)then return false end
g.last=D();g.jobs=g.jobs+1;d.energy=d.energy-16
local o=w(5)g.mark={k=o,n=6+w(8)+v.Cities()[i].class*5+(o==2 and 14 or 0)}
Q.push('st_mug'..o,{m=g.mark.n});a.screen='scene'return true
end
local a8={{{false,'A clerk with a case. He holds it like a child.'},20,'bowler'},{{false,'A gentleman in a good coat, tipsy. He sings and greets the lamps.'},10,'top'},
{{false,'A docker after his shift. His shoulders do not fit the lane.'},45,'cap'},{{false,'An old woman with a bundle. She looks straight at you: "Whose boy are you?"'},15,'scarf'},
{{false,'A retired soldier, marching in step with himself.'},60,'helm'},}for c,h in ipairs(a8)do
Q.add({['st_mug'..c]={must=true,t={false,'The lane'},x=h[1],o={{{false,'Block the way'},function()n.meet(c);return b(false,'You stepped out of the shadow.')end,{'',''}},
c==4 and{{false,'Carry the bundle home for her'},{mood=14,honor=2,satiety=25},{false,'She fed you at home and hid her purse before your eyes, without shame.'}}or{{false,'Let him pass'},{stress=-2},{false,'He never learned what kind of evening it was.'}}}}})
end
a.Rules.add('mug',{false,'A robbery'},{false,'Fill the stranger\'s fear before his anger.'},{false,'Watch what he does and answer it. His hands shake: demand. He looks around: block the way. He clenches his fists: lower your tone. He reaches into his coat: hold the arm. The right answer does not always work: the odds depend on your strength and name.'},
{false,'Anger boils over: he strikes, and it may be you who loses the purse. Out of moves: the patrol comes.'})local ax={{{false,'His hands are shaking.'},{false,'He swallowed and stepped back.'}},
{{false,'He looks around for somebody to call.'},{false,'He glances at the lit street.'}},{{false,'He clenched his fists.'},{false,'He took a step towards you.'}},
{{false,'He slowly reaches into his coat.'},{false,'His hand disappeared in a pocket.'}},}local cA={{false,'Demand the purse'},{false,'Block the way'},{false,'Lower your tone'},{false,'Hold his arm'}}
function n.meet(c)g.mark=g.mark or{k=c,n=15};g.mark.k=c
g.m={k=c,n=g.mark.n,fear=0,rage=a8[c][2]//4,left=7,cue=w(4),v=w(2)}a.screen='mug'end
local ay={{'ему','ей'},{'У него','У неё'},{'Его рука','Её рука'},{'Держать его','Держать её'},{'его часы','её часы'},{'с ним%.','с ней.'},{'Упал и больше не встал','Упала и больше не встала'},{'не разозлился','не разозлилась'},{'разозлился','разозлилась'},{'бросился','бросилась'},{'попятился','попятилась'},{'оказался сильнее','оказалась сильнее'},{' сам%.',' сама.'},{'побежал на','побежала на'}}
for J in('сглотнул сжал шагнул заговорил понял оттолкнул отдал принял разжал нашёл'):gmatch('%S+')do ay[#ay+1]={J..'([ %.])',(J=='нашёл'and'нашла'or J..'а')..'%1'}end
ay[#ay+1]={'Он ','Она '};ay[#ay+1]={' он ',' она '}local function bk(o)if a.ru and g.m and g.m.k==4 then for O,d in ipairs(ay)do o=o:gsub(d[1],d[2])end elseif g.m and g.m.k==4 then o=o:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return o end
function n.mugOdds()local h=g.m;return N(62+C(aC(a.person)/2)+aK()-a8[h.k][2],15,92)end
local function a_(h,as,bq)bq=bk(bq);h.over,h.win,h.say=true,as,bq;a.log(b(false,'Night'),bq);return true end
function n.answer(q)
local h,d,i=g.m,a.person,v.S(a.hero)or 1
if not h or h.over then return false end
return B.tx(function()local bt=a8[h.k][2]h.left=h.left-1
if q==5 then h.knife=true;h.fear=h.fear+45;h.rage=h.rage+8+bt//6;h.say=b(false,'The blade caught the light of the lamp.')
elseif q==h.cue then
if w(100)<=n.mugOdds()then h.fear=h.fear+30;h.say=({b(false,'He began to speak more quietly.'),b(false,'There is no way out, and he knows it.'),b(false,'He opened his fists.'),b(false,'It was a whistle. Now you have it.')})[q]
else h.fear=h.fear+10;h.rage=h.rage+10;h.say=b(false,'You read him right, but it came out shaky.')end
else h.rage=h.rage+22+bt//5;h.say=({b(false,'Shouting only made him angry.'),b(false,'You stood in the wrong place and he pushed you away.'),b(false,'He took politeness for weakness.'),b(false,'You grabbed the air.')})[q]end
h.fear,h.rage=P(100,h.fear),P(100,h.rage)local aV=h.knife and 2 or 1
if h.rage>=100 then
ac(i,8+aV*6)if h.knife and w(100)<=22 then
g.kills=g.kills+1;V(8);aR(d,h.n);ac(i,30);d.stress=N(d.stress+35,0,100);d.mood=N((d.mood or 60)-30,0,100);g.ghost=D()+10+w(20)
local s=ad(i,b(false,'Murder'),200,90,25)if a.Past then a.Past.add(b(false,'A night after which you no longer sleep well.'),true)end
return a_(h,true,b(false,'He threw himself at the knife, fell and did not get up. You have ')..a.dollars(h.n)..b(false,' and his watch. It is still ticking.')..(s and b(false,' You were seen.')or''))
end
V(-1)if w(100)<=N(40+bt-aC(d)-aK(),10,90)then
local bS=P(d.cash,C(d.cash*0.15)+w(6));d.cash=d.cash-bS;d.health=I(6,d.health-12-R(bt/4));d.stress=N(d.stress+12,0,100)local s=ad(i,b(false,'Attempted robbery'),30,7,10)
return a_(h,false,b(false,'He was the stronger one. You lie in a puddle')..(bS>0 and b(false,', and your ')..a.dollars(bS)..b(false,' walk away with him.')or'.')..(s and b(false,' Then came the police station.')or''))
end
d.health=I(6,d.health-5)return a_(h,false,b(false,'He pushed you against the wall and ran for the light. The purse ran with him.')..(ad(i,b(false,'Attempted robbery'),30,7,0)and b(false,' A block away he found a policeman.')or''))
elseif h.fear>=100 then
ac(i,8+aV*8);aR(d,h.n);V(2+aV);d.stress=N(d.stress+6+aV*5,0,100)local s=ad(i,b(false,'Robbery'),40+h.n,10+aV*9)return a_(h,true,b(false,'He handed the purse over himself. You took ')..a.dollars(h.n)..'. '..(s and b(false,'A policeman stood at the corner.')or b(false,'The steps died away.')))
elseif h.left<=0 then
ac(i,8);local a2=w(100)<=a.Odds.run(60)local s=not a2 and ad(i,b(false,'Attempted robbery'),30,7,40)return a_(h,false,b(false,'A patrol with lanterns turned the corner. ')..(s and b(false,'You did not get away. A trial follows.')or b(false,'You left through the yards, empty-handed.')))
end
h.cue,h.v=w(4),w(2)return true
end)end
local function cq(k,j,e,z)k.lines(j-15,e+34,30,22,3);k.box(j-15,e+34,30,22)k.path({j-z*9,e+4,j-z*2,e+14,j-z*3,e+26});k.path({j+z*12,e+6,j+z*2,e+10})k.limb(j+z*12,e+16,6,j+z*26,e-6,5,2)
k.shape(k.soft({j-18,e-4,j+18,e-4,j+15,e+36,j-15,e+36},2),2)for c=0,3 do local q=j-13+c*9;k.limb(q,e+2,4.6,q+(c-1.5)*2.4,e-28-({2,7,8,1})[z>0 and c+1 or 4-c],4,2)end
end
local function bH(k,j,e,o)k.path({j+4*o,e+5*o,j+9*o,e+9*o});k.limb(j-18*o,e+13*o,7*o,j+8*o,e+8*o,6*o,2)
for c=0,3 do k.path({j+(-19+c*12)*o,e-2*o,j+(-14+c*12)*o,e-2*o});k.shape(k.soft({j+(-25+c*12)*o,e-(20+(c%3>0 and 4 or 0))*o,j+(-13+c*12)*o,e-(20+(c%3>0 and 4 or 0))*o,j+(-13+c*12)*o,e+8*o,j+(-25+c*12)*o,e+8*o}),2)end
k.lines(j-16*o,e+24*o,34*o,26*o,3);k.box(j-17*o,e+24*o,35*o,26*o)
k.shape(k.soft({j-27*o,e-20*o,j+25*o,e-20*o,j+25*o,e+18*o,j+14*o,e+27*o,j-14*o,e+27*o,j-27*o,e+18*o},2),2)end
function n.hands(k,s,cp)if cp and s==1 then
k.ball(393,262,4);k.ball(401,262,4);k.solid(378,268,38,4);k.shape(k.soft({380,272,414,272,426,306,368,306},2),4)
for c=0,3 do k.limb(352+c*4,318-c*4,6,420+c*6,316-c*5,5,2)end
k.shape(k.soft({340,312,430,310,440,322,412,342,366,344},2),3);k.lines(356,344,44,22,3);k.box(354,344,48,22)elseif cp then bH(k,392,300,1.25);for c=0,9 do local q=c*0.6283;k.path({396+math.cos(q)*50,292+math.sin(q)*46,396+math.cos(q)*(60+c%2*8),292+math.sin(q)*(56+c%2*8)})end
elseif s==1 then cq(k,366,296,1);cq(k,428,302,-1)for z=0,1 do for c=0,2 do local q,t=340+z*114,276+c*16;k.path({q,t,q+(z==0 and-5 or 5),t+4,q,t+8})end end
elseif s==2 then
k.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});k.lamp(396,350,104)
for c=0,8 do local q=c*0.7;k.path({396+math.cos(q)*18,254+math.sin(q)*16,396+math.cos(q)*27,254+math.sin(q)*24})end
for x=0,8 do k.path({330,236+x*15,366,246+x*12})end;for x=0,8 do k.path({336+x%2*14,238+x*15,336+x%2*14,252+x*14})end;k.path({366,232,366,352})
for x=0,2 do for c=0,4 do k.path({336+c*27+x%2*12,354+x*6,350+c*27+x%2*12,354+x*6})end end
elseif s==3 then bH(k,364,292,0.98);bH(k,430,298,0.98)else
k.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for c=0,2 do k.path({386+c*5,296+c*6,396+c*3,290+c*7})end
k.limb(352,352,17,398,304,13,3);k.ball(404,344,4);k.ball(404,360,4)k.path({396,232,392,366});k.lines(332,234,62,132,4);k.slope(396,236,66,128,7)end
end
local function cR()local h,k=g.m,a.Pen
if not h then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(b(false,'The lane'),h.over and(h.win and b(false,'it worked')or b(false,'it failed'))or b(false,'moves until the patrol: ')..h.left)local s=h.over and(h.win and 1 or 3)or h.cue
k.show('lane',8,92,471,372,function()
k.mark(k.oval(198,264,82,108,24));k.mark({92,376,112,342,160,328,236,328,286,342,304,376})k.lamp(62,346,214)k.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for z=-1,1,2 do local j=240+z*232
for x=0,12 do local q,t=92+x*20,150+x*12;k.path({j,q,j-z*150,t});for u=0,3 do local y=(u+(x%2)*0.5)/4;if y<1 then k.path({j-z*150*y,q+(t-q)*y,j-z*150*y,q+20+(t+12-q-20)*y})end end end
k.mark({j,92,j-z*150,150,j-z*150,300,j,352})end
for c=0,2 do k.house(206+c*36,300,26+c%2*6,true)end
for x=0,5 do local e=306+x*x*2.6;for c=0,11 do local o=20+x*9;local j=240+(c-5.5+x%2*0.5)*o;k.path({j-o*0.4,e+2,j-o*0.2,e,j+o*0.2,e,j+o*0.4,e+2})end end
end)a.rest()local c8=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..h.k..h.n,fem=h.k==4,age=({34,52,41,74,61})[h.k],craftId=({11,16,21,12,14})[h.k]},(s==3 or h.rage>h.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
k.show('hands'..s..(h.over and'x'or''),330,232,464,366,function()a.pause(3);n.hands(k,s,h.over)end)a.oy=c8
if a.dry then return end
if h.over then
a.wrap(h.say,372,444,28,8)a.btn(8,610,464,68,b(false,'Leave'),function()B.tx(function()g.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,b(false,'Fear'),h.fear,100);a.bar(388,b(false,'Anger'),h.rage,100)local e=a.wrap(h.say and bk(h.say)or'',420,404,21,2)a.bold(16,464,bk(E(ax[h.cue][h.v])),448,21)for c,M in ipairs(cA)do a.btn(8+(c-1)%2*236,498+R((c-1)/2)*60,228,55,bk(E(M)),function()n.answer(c)end)end
a.btn(8,620,228,54,h.knife and b(false,'The knife is out')or b(false,'Draw a knife'),function()if h.knife then a.err=b(false,'You have no second knife.')else n.answer(5)end end)a.btn(244,620,228,54,b(false,'Step back'),function()B.tx(function()g.m=nil;return true end);a.err=b(false,'You apologised and asked the time.');a.screen='street'end)
a.Rules.mark('mug',440,420)end
local bA={{false,'Hall'},{false,'Kitchen'},{false,'Parlour'},{false,'Bedroom'},{false,'Study'},{false,'Attic'}}local b3={{{false,'an umbrella and change in a coat'},3},{{false,'silver spoons, one bent'},8},{{false,'a mantel clock'},12},
{{false,'a box of rings'},24},{{false,'an envelope under the bills'},30},{{false,'a box of old letters, coins beneath'},9},}local b0={{false,'a cottage on the outskirts'},{false,'a flat above a shop'},{false,'the doctor\'s house'},{false,'the factory owner\'s mansion'}}
function n.burgle(c)local i,d=v.S(a.hero),a.person
if c>v.Cities()[i].class+1 then a.err=b(false,'There are no such houses here.');return false end
if not aL(20,150)then return false end
return B.tx(function()g.last=D();g.jobs=g.jobs+1;d.energy=d.energy-20
return a.Hands.gig('lock',{id='burgle',c=i,k=c,lv=c>=3 and 2 or 1,dark=1,back='street'})end)end
a.Rules.add('burgle',{false,'A stranger\'s house'},{false,'Go through the rooms, take what is dear and leave by the hall before dawn.'},
{false,'Tap a neighbouring room to go there: doors and stairs join the rooms. A quiet search takes two moves, a quick one takes one but is three times as loud. Keep still and the noise settles. The best things are in the bedroom and the study, and the owner sleeps in the bedroom.'},
{false,'Noise wakes the owner, who walks towards the sound with a lamp. Meet in one room and you must run, hide or fight. At dawn the whole house wakes.'})
local b5={{2,4},{1,3},{2},{1,5},{4,6},{5}}local function cj(q,t)for O,c in ipairs(b5[q])do if c==t then return true end end end
local function bV(q,t)if q==t then return q end
local bj,u={[q]=q},{q}for O,x in ipairs(u)do for O,c in ipairs(b5[x])do if not bj[c]then bj[c]=x;u[#u+1]=c end end end
while bj[t]~=q do t=bj[t]end
return t
end
n.onward=bV
function n.enter(c,i,T)return B.tx(function()g.h={k=c,c=i,at=1,own=4,up=0,noise=0,wake=52-c*5+(T or 1)*7,left=18,got=0,n=0,seen={},dog=c>=3 and w(2)==1 and 2+w(2)-1 or nil,note=b(false,'The lock gave way. You are in the hall. A clock ticks and somebody breathes upstairs.')}
a.screen='burgle';return true
end)end
local function aA(f,aH)local d=a.person
f.over=true;ac(f.c,aH and 14 or 7);aR(d,f.got)if f.got>0 then V(aH and 1 or 3)end
f.case=ad(f.c,b(false,'Burglary'),40+f.got,12+f.k*4,aH and 35 or-12)
a.log(b(false,'Night'),b(false,'A stranger\'s house. Taken: ')..a.dollars(f.got)..'.')end
local function br(f,ar)local d=a.person
f.left,f.n=f.left-1,f.n+1
if ar>0 then f.noise=P(100,f.noise+ar)else f.noise=I(0,f.noise-14)end
if f.up<2 then
if f.noise>=f.wake then f.up=2;f.calm=0;f.goal=f.at;f.say=b(false,'A light came on upstairs. The owner is coming to the sound.')else f.up=f.noise>=f.wake*0.6 and 1 or 0 end
else
if ar>=6 then f.goal=f.at;f.calm=0 end
if f.own~=f.goal then f.own=bV(f.own,f.goal)else f.calm=f.calm+1;if f.calm>=2 then f.goal=4;if f.own==4 then f.up=0;f.noise=P(f.noise,12);f.say=b(false,'The owner went back to bed. The springs sighed and all was quiet.')end end end
end
if f.up==2 and f.own==f.at then f.met=true;f.say=b(false,'The door opened and the lamp lit you both.')elseif f.left<=0 then f.met=true;f.own=f.at;f.up=2;f.say=b(false,'It is dawn. The owner came out to make coffee, and here you are.')end
end
local function ct()return C(a.Odds.s(3)*0.8+X.craftLevel(a.person,24)/16+(a.Odds.has('soft')and 4 or 0))end
function n.step(A)local f=g.h
if not f or f.over or f.met or not cj(f.at,A)then return false end
return B.tx(function()local ar=I(2,9+w(5)-ct()+((f.at==1 and A==4 or f.at==4 and A==1 or A==6 or f.at==6)and 4 or 0))
f.note,f.say=b(false,'You moved to: ')..a.lower(E(bA[A]))..'.',nil;f.at=A
if f.dog==A then
f.dog=nil;local d=a.person
if(d.rations or 0)>0 then d.rations=d.rations-1;f.note=b(false,'Two eyes opened in the dark. The dog took your food and turned away.')
else ar=ar+22;f.note=b(false,'Two eyes opened in the dark. The dog barked. You had no food for it.')end
end
br(f,ar);return true
end)end
function n.search(bh)local f=g.h
if not f or f.over or f.met then return false end
if f.seen[f.at]then a.err=b(false,'You have searched this room.');return false end
return B.tx(function()local A=f.at;f.seen[A]=true;f.say=nil
local F=C(b3[A][2]*(0.5+f.k*0.55)*(40+w(80))/100*(bh and 0.8 or 1))
if w(7)==1 then f.note=b(false,'Nothing here, only a floorboard sighed.')else f.got=f.got+F;f.note=b(false,'Found: ')..E(b3[A][1])..', '..a.dollars(F)..'.'end
local ar=I(bh and 14 or 4,(bh and 30 or 11)+(A==f.own and 6 or 0)+w(5)-ct())
br(f,ar);if not bh and not f.met then br(f,1)end
return true
end)end
function n.still()local f=g.h;if not f or f.over or f.met then return false end;return B.tx(function()f.note,f.say=b(false,'You keep still and count someone\'s breaths.'),nil;br(f,0);return true end)end
function n.out()local f=g.h;if not f or f.over or f.met then return false end
if f.at~=1 then a.err=b(false,'The way out is through the hall. Go back there first.');return false end
return B.tx(function()aA(f);f.note,f.say=b(false,'You closed the door behind you. Good manners.'),nil;return true end)
end
function n.awake(q)local f,d=g.h,a.person
B.tx(function()local x=w(100);f.say=nil
if q==1 then
if x<=a.Odds.run(f.at<=3 and 72 or 52)then f.note=b(false,'A fence, a garden, somebody\'s washing on your shoulders. Away.');aA(f,w(2)==1)
else f.got=R(f.got/2);d.health=I(5,d.health-12);f.note=b(false,'A bad jump from the window, half of the loot stayed in the flower bed.');aA(f,true)end
elseif q==2 then
if x<=a.Odds.sneak(52)and f.left>0 then f.met,f.calm,f.goal,f.noise=nil,2,4,I(0,f.noise-30);f.own=bV(f.at,f.at==4 and 5 or 4);f.note=b(false,'The owner stood two steps away with a lamp, yawned and went back.')
else f.note=b(false,'Your boots showed under the curtain. The owner politely asked them to come out.');f.got=0;aA(f,true)end
else
ac(f.c,15)if x<=8+f.k*2 then
g.kills=g.kills+1;g.ghost=D()+10+w(20);V(6);d.stress=N(d.stress+35,0,100);d.mood=N((d.mood or 60)-30,0,100);ac(f.c,25)
f.note=b(false,'The lamp fell and went out. The owner lay still. A child began to cry.');aA(f,true)aI.openCase(f.c,b(false,'Murder'),150,60,5);f.case=true
elseif x<=50+aC(d)+aK()then f.note=b(false,'A short struggle in the dark. You are stronger, the door is nearer.');aA(f,true)
else d.health=I(5,d.health-20);f.got=0;f.note=b(false,'The owner had a gun and steady hands. Only salt, but well aimed.');aA(f,true)end
end
return true
end)end
local b6={{34,402,118,92,'empty'},{152,402,132,92,'kitchen'},{284,402,162,92,'living'},{34,310,210,92,'bed'},{244,310,202,92,'books'},{146,218,190,60,'empty'}}
local function cQ()local f,k=g.h,a.Pen
if not f then a.screen='street';return end
if not f.left then local c,s=f.k,f.c;n.enter(c,s,1);f=g.h end
if a.Rules.gate('burgle')then return end
a.header(b(false,'A stranger\'s house'),E(b0[f.k])..(f.over and''or b(false,' · moves until dawn ')..f.left))
local c4=f.up==2 and not f.over and f.own
k.show('house'..f.k..':'..f.at..f.own..f.up..(f.over and 1 or 0),4,88,475,424,function()local cD=a.House.DRAW
local aU=f.over and 0 or 1
for A,x in ipairs(b6)do
local j,p,J,u=x[1],x[2],x[3],x[4];local y=p-u
if A==f.at and not f.over then k.man(j+J/2-(A==f.own and 22 or 0),p-3,50,{coat=1,hat='cap',arms={16,48,-15,40},hold=f.got>0 and function(G,H)k.ball(G(-18),H(44),7,3)end or nil})end
if A==f.own and f.up==2 then k.man(j+J/2+20,p-3,52,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(G,H)for c=0,7 do local q=c*0.785;k.path({G(26)+math.cos(q)*8,H(60)+math.sin(q)*8,G(26)+math.cos(q)*17,H(60)+math.sin(q)*17})end;k.ball(G(26),H(60),5,2)end})end
if A==4 and f.up<2 and not f.over then k.ball(j+18,p-24,4,2);if f.up==1 then for c=0,2 do k.path({j+30+c*8,p-34-c*3,j+34+c*8,p-38-c*3,j+38+c*8,p-34-c*3})end else for c=0,2 do local q,t=j+34+c*11,p-36-c*9;k.path({q,t,q+6,t,q,t+7,q+6,t+7})end end end
if f.dog==A then k.shape({j+J-34,p-3,j+J-34,p-12,j+J-16,p-13,j+J-14,p-20,j+J-6,p-18,j+J-6,p-12,j+J-11,p-10,j+J-11,p-3},1)end
if A==1 then k.box(j+4,p-58,24,55);k.ball(j+23,p-30,1.5);for c=0,4 do k.path({j+62+c*10,p-3-c*17,j+72+c*10,p-3-c*17,j+72+c*10,p-20-c*17})end
elseif A==6 then for c=0,2 do k.box(j+22+c*48,p-22-c%2*8,30,19+c%2*8);k.path({j+22+c*48,p-12,j+52+c*48,p-12})end
else cD[x[5]](j+5,J-9,y+4,p-4,f.k*3+A,a.year>=1950)end
if A==2 or A==3 or A==5 then k.shape({j-3,p-48,j+3,p-48,j+3,p-3,j-3,p-3},2)end
if aU==1 and A~=c4 and A~=f.at then k.slope(j+2,y+2,J-4,u-4,9)end
if A<6 then k.solid(j-2,y,4,u);k.solid(j+J-2,y,4,u)end
k.solid(j-2,p-3,J+4,4);if A==4 or A==5 then k.solid(j-2,y-2,J+4,4)end
k.mark({j,y,j+J,y,j+J,p,j,p})end
for c=0,5 do local e=206-c*17;local z=(218-e)*1.95;for u=0,10 do local q=18+z+u*((444-2*z)/11);k.path({q,e+10,q,e,q+(444-2*z)/11,e})end end
k.path({18,218,240,104,462,218});k.path({18,220,240,106,462,220});k.mark({18,218,240,104,462,218})
k.box(364,112,22,60);k.solid(360,108,30,5)k.tree(462,403,120,true);k.tree(14,403,90)k.shape({72,106,86,110,92,124,84,138,70,142,80,126,80,114},2,1);for c=0,6 do local q,t=120+c*53%230,98+c*31%50;k.path({q-3,t,q+3,t});k.path({q,t-3,q,t+3})end
k.solid(4,403,471,3);a.Iso.hatch(4,408,475,408,466,420,-5,420,9)end)if a.dry then return end
if not f.over and not f.met then for A,x in ipairs(b6)do
if cj(f.at,A)then
local j,e=x[1],x[2]-x[4]-18;a.cut(j+x[3]/2-50,e+8,100,24);a.box(j+x[3]/2-50,e+8,100,24);a.text(j+x[3]/2-48,e+10,E(bA[A]),96,17,true)
a.hit(j,e,x[3],x[4],function()n.step(A)end,E(bA[A]))end
end end
a.bar(408,f.up==2 and b(false,'Owner is up')or f.up==1 and b(false,'He stirs')or b(false,'Noise'),P(100,C(f.noise/f.wake*100)),100)a.bold(16,438,b(false,'In the bag: ')..a.dollars(f.got),400,20)
if not f.over then a.Rules.mark('burgle',440,438)end
local e=a.wrap((f.say and f.say..' 'or'')..f.note,468,444,22,3)+4
if f.over then
a.wrap(f.case and b(false,'You were recognised. Court in three days.')or b(false,'In the morning the paper will say "persons unknown". That is you.'),e,444,22)
a.btn(8,610,464,68,b(false,'Into the night'),function()B.tx(function()g.h=nil end);a.screen='street'end)elseif f.met then
for c,M in ipairs({{false,'Run'},{false,'Hide'},{false,'Fight'}})do a.btn(8+(c-1)*156,556,152,72,E(M),function()n.awake(c)end)end
else
a.btn(8,546,228,60,b(false,'Search quietly'),function()n.search()end)a.btn(244,546,228,60,b(false,'Search quickly'),function()n.search(true)end)a.btn(8,614,228,60,b(false,'Keep still'),n.still)a.btn(244,614,228,60,f.at==1 and b(false,'Leave with the loot')or b(false,'Way out: the hall'),n.out)
end
end
local b1={{false,'Awl'},{false,'Beard'},{false,'Student'},{false,'Red Rose'},{false,'Sailor'},{false,'Vixen'},{false,'Brick'},{false,'Mute'},{false,'Countess'},{false,'Baker'}}function n.recruits(i)local W,ae={},a.year*12+a.current()
for c=1,3 do local A=_(i*19+c,ae,#b1);local m=E(b1[A]);local aN
for O,h in ipairs(g.gang)do if h.n==m then aN=true end end;for O,h in ipairs(W)do if h.n==m then aN=true end end
if not aN then W[#W+1]={n=m,f=A==4 or A==6 or A==9,s=8+_(i+c*5,ae+1,22),l=60,c=i}end end
return W
end
function n.hire(h)local d=a.person;local bE=h.s*2
if#g.gang>=5 then a.err=b(false,'Five is plenty: the table is full.');return false end
if g.rep<5 then a.err=b(false,'"And who are you?" First make a name by deeds.');return false end
if d.cash<bE then a.err=b(false,'An advance: ')..a.dollars(bE)..'.';return false end
return B.tx(function()d.cash=d.cash-bE;g.gang[#g.gang+1]=h;a.err=h.n..b(false,' is with you now.');return true end)end
local bu={{{false,'The jeweller'},1,90,25},{{false,'The mail car'},2,220,45},{{false,'The bank'},3,520,70}}
local bz={{{false,'At night, by the roof'},-10,0.8},{{false,'By day, masked and fast'},12,1.15},{{false,'Dressed as cash guards'},0,1}}function n.big(c,bo)local i,d=v.S(a.hero),a.person
local t,u=bu[c],bz[bo]
if#g.gang<c then a.err=b(false,'People needed: ')..c..'.';return false end
if g.bigDay and D()-g.bigDay<30 then a.err=b(false,'After the last job wait days: ').. 30-(D()-g.bigDay)..'.';return false end
if not aL(35,240)then return false end
return B.tx(function()g.last,g.bigDay=D(),D();g.jobs=g.jobs+1;d.energy=d.energy-35;g.pick=nil
return a.Hands.gig('safe',{id='big',c=i,k=c,p=bo,lv=c,dark=1,back='street'})end)end
function n.raid(c,bo,T,s)local i,d=v.S(a.hero)or 1,a.person
local t,u=bu[c],bz[bo]local ca=s and s.bags or 3
return B.tx(function()if s and not s.alarm and ca==0 then ac(i,6);return s.quit and b(false,'You left one by one, as you came.')or ad(i,b(false,'An attempted raid'),60,20,10)and b(false,'The watchman remembered your faces. A trial follows.')or b(false,'You left by the roof with nothing.')end
local aj=w(100)<=N(58+bd()-t[4]+aC(d)/2-u[2]-R(aO(i)/4)-(s and s.alarm and 34 or 0)+(a.Odds.s(4)-5)*3,6,94)ac(i,25+c*10)local o=E(t[1])..'. 'if aj then
local m=C(t[3]*u[3]*(0.35+ca*0.25)*(80+w(40))/100);local ai=C(m/(1+#g.gang*0.5));aR(d,ai);V(6+c*4)
for O,h in ipairs(g.gang)do h.l=P(100,h.l+10);h.s=P(60,h.s+2)end
o=o..b(false,'Clean. In all ')..a.dollars(m)..b(false,', your share ')..a.dollars(ai)..'.'else
d.health=I(5,d.health-10-w(15));local h=g.gang[w(#g.gang)]
o=o..b(false,'The bell rang. It was a fight to the corner. ')if h and w(2)==1 then for A,j in ipairs(g.gang)do if j==h then table.remove(g.gang,A);break end end;o=o..h.n..b(false,' did not come back.')end
end
if ad(i,b(false,'Armed raid'),150,45,aj and 0 or 30)then o=o..b(false,' You were identified, a trial follows.')end
a.log(b(false,'Raid'),o)return o
end)end
function n.fight(bY)local i,d=v.S(a.hero),a.person
local au,bp=n.boss(i)if#g.gang<1 and bY~=3 then a.err=b(false,'Nobody takes the streets alone. Gather people.');return false end
if not aL(28,180)then return false end
return B.tx(function()g.last=D();d.energy=d.energy-28
local co=bd()+aC(d)/2+aK()+(g.turf[i]or 0)/4
local o
if bY==2 then
if w(100)<=a.Odds.calc(34+R(g.rep/3),{{k=5,w=5},{k=4,w=2}})then local m=12+w(10);g.turf[i]=P(90,(g.turf[i]or 0)+m);o=au..b(false,' gave up the market. The tea was strong and all hands were on the table.')
else V(-2);o=au..b(false,' listened, laughed and poured your tea into the ficus.')end
elseif bY==1 then
ac(i,12)if w(100)<=N(50+co-bp,8,92)then local m=18+w(14);g.turf[i]=P(100,(g.turf[i]or 0)+m);V(4);o=b(false,'Two streets are yours. The lamps there are lit at your word now.')
else d.health=I(5,d.health-10-w(12));g.turf[i]=I(0,(g.turf[i]or 0)-10);for O,h in ipairs(g.gang)do h.l=h.l-8 end;o=b(false,'You fell back through the yards. ')..au..b(false,' did not even leave his house.')end
else
ac(i,35)if w(100)<=N(22+co-bp/2,5,80)then
g.kills=g.kills+1;g.dead[i]=(g.dead[i]or 0)+1;g.turf[i]=P(100,(g.turf[i]or 0)+45);V(14);d.stress=N(d.stress+30,0,100);g.ghost=D()+8+w(20)o=au..b(false,' no longer rules these streets. There were many flowers at the funeral and everyone watched you.')
if a.Past then a.Past.add(v.title(v.Cities()[i])..b(false,': the old street boss is gone.'),true)end
if ad(i,b(false,'Murder'),200,100,15)then o=o..b(false,' So did the police.')end
elseif w(100)<=22 then d.health,d.alive,d.deathCause=0,false,'violence';d.deathNote=au..b(false,' was waiting. The chair opposite had been drawn back.');aI.checkDeathBio();return true
else d.health=I(4,d.health-35);V(-3);g.vend=D()+5+w(12);o=au..b(false,' survived and remembers. You had to be stitched up too.')end
end
if(g.turf[i]or 0)>=100 and not g.crown then g.crown=true;if a.Past then a.Past.add(b(false,'The streets of ')..v.title(v.Cities()[i])..b(false,' are yours now.'))end end
a.log(b(false,'Street'),o);a.err=o
return true
end)end
function n.bribe()a.Power.go({k='chief',back='street'})end
function n.income(i)local y=v.Cities()[i];local F=g.turf[i]or 0;return C(F/100*(6+y.class*11)*(F>=100 and 1.4 or 1))end
local function cY(d,q)if a.Odds.hit((a.Odds.run(62)))then return b(false,'You ran until the town ended. Then you came back.')end;d.cash=I(0,d.cash-q.m);d.health=I(6,d.health-12);return b(false,'They caught you at the second corner. You lost ')..a.dollars(q.m)..'.'end
local function cL(d,q)if w(100)<=22+aC(d)+aK()then V(2);local m=w(9);d.cash=d.cash+m;return b(false,'Two are down, the third apologises. They had ')..a.dollars(m)..'.'end
if w(100)<=4 then a.Body.die('crime',b(false,'The wallet should have been given up. It held ')..a.dollars(q.m)..'.');return''end
d.cash=I(0,d.cash-q.m);return a.Body.hurt(d,w(2)==1 and'ribs'or'head',b(false,'There were three. They took ')..a.dollars(q.m)..'.')or b(false,'There were three.')end
Q.add({st_hit={t={false,'A lane without lamps'},x={false,'Three men left the wall. "Good evening. What have you in your pockets?" They ask as if they knew the answer.'},o={
{{false,'Give them the wallet'},function(d,q)d.cash=I(0,d.cash-q.m);d.stress=N(d.stress+10,0,100);return b(false,'They took ')..a.dollars(q.m)..b(false,'. One wished you a good evening and seemed to mean it.')end},
{{false,'Run'},cY},{{false,'Fight'},cL},{{false,'Talk them out of it'},function(d,q)if a.Odds.hit((a.Odds.talk(v.S(a.hero)or 1,30)))then a.Odds.xp(5);return b(false,'In ten minutes they were complaining to you about their boss. One asked for advice on marriage.')end;d.cash=I(0,d.cash-q.m);d.stress=N(d.stress+6,0,100);return b(false,'"Speaks well. A pity he is rich." They took ')..a.dollars(q.m)..'.'end},
{{false,'Say your name'},function(d,q)if g.rep>=20 then V(1);return b(false,'Silence. Then they walked you home and carried your bag.')end;d.cash=I(0,d.cash-q.m);return b(false,'The name told them nothing. The wallet told more: ')..a.dollars(q.m)..'.'end}}},
st_home={t={false,'Strange footprints'},x={false,'The door is open, drawers on the floor. The thief finished your soup and washed the plate.'},o={{{false,'Tell the police'},function(d,q)d.cash=I(0,d.cash-q.m);if w(4)==1 then d.cash=d.cash+q.m;return b(false,'Found in a day: the thief came back for the recipe.')end;return b(false,'Stolen: ')..a.dollars(q.m)..b(false,'. The station wrote it down and sighed.')end},
{{false,'Fit a good lock · $6'},function(d,q)d.cash=I(0,d.cash-q.m-6);g.lock=D()+360;return b(false,'Stolen: ')..a.dollars(q.m)..b(false,'. The new lock will guard what is left for a year.')end},
{{false,'Ask in the street'},function(d,q)if g.rep>=15 then return b(false,'By evening it all lay at the door with a note: "wrong address".')end;d.cash=I(0,d.cash-q.m);return b(false,'The street shrugged.')end}}},
st_ghost={t={false,'No sleep'},x={false,'For the third night you hear a stranger\'s watch ticking. You sold it a week ago.'},o={{{false,'Take money to the family'},function(d)local m=P(d.cash,40);d.cash=d.cash-m;d.mood=N((d.mood or 60)+12,0,100);d.stress=N(d.stress-15,0,100);return b(false,'You left ')..a.dollars(m)..b(false,' at the door. The ticking grew softer.')end},
{{false,'Drink and forget'},{health=-6,mood=4,cash=-4},{false,'You forgot all but that.'}},{{false,'Give yourself up'},function(d)aI.openCase(v.S(a.hero)or 1,b(false,'Confession'),20,40,2);d.stress=N(d.stress-40,0,100);return b(false,'The detective poured tea. You slept at last, on a chair.')end}}},
st_vend={t={false,'A return visit'},x={false,'At night a stone came through the window, wrapped in a map of the town. Your house is circled.'},o={{{false,'Strike first'},function(d)if w(100)<=35+bd()then V(6);return b(false,'By morning the map had been redrawn.')end;d.health=I(5,d.health-22);return b(false,'They were waiting for just that.')end},
{{false,'Pay for peace · $40'},{cash=-40,stress=-6},{false,'They sent you a new pane. With a letter cut into it.'}},{{false,'Leave for a while'},{stress=6},{false,'A suitcase under the bed was always a good idea.'}}}},
st_kid={t={false,'An apprentice'},x={false,'A boy of twelve wants to join the gang. He says he has stolen a tram. The tram was returned.'},o={{{false,'Lead him to school by the ear'},{mood=10,honor=3},{false,'The teacher asked if you had studied here. You had.'}},
{{false,'Let him carry notes'},function()V(2);return b(false,'He read the notes and corrected the spelling.')end}}},})local function bG(d)if not d.alive or a.noEvents or Q.q[1]or a.jailed and a.jailed()then return end
local i,y=v.S(a.hero),v.city(a.hero)if g.ghost and D()>=g.ghost then g.ghost=nil;Q.push('st_ghost',{});return end
if g.vend and D()>=g.vend then g.vend=nil;if i then Q.push('st_vend',{})end;return end
if not i or y.ghost or not y.d or D()<(g.hit or 12)then return end
local bC=7-y.d.safe
if bC<=0 then return end
if d.cash>=4 and w(1000)<=C(bC*1.5*((g.turf[i]or 0)>=60 and 0.2 or 1)*(a.Goods and a.Goods.has('safe')and 0.6 or 1)*a.Odds.prey()/100)then
g.hit=D()+25;Q.push('st_hit',{m=P(120,I(3,C(d.cash*(15+w(20))/100)))})
elseif(d.housing=='own'or d.housing=='rent')and d.cash>=10 and D()>(g.lock or 0)and w(1000)<=bC then
g.hit=D()+25;Q.push('st_home',{m=P(90,I(3,C(d.cash*0.2)))})end
end
local function aG(d,bQ)for s,F in pairs(g.heat)do local m=F-(bO(v.S(a.hero))==s and 3 or 8);g.heat[s]=m>0 and m or nil end
if not d.alive then return end
local af=0
local bM=a.jailed and a.jailed()for i,F in pairs(g.turf)do
af=af+n.income(i)if bM or#g.gang==0 or v.S(a.hero)~=i then F=F-(#g.gang>0 and D()%14<7 and 0 or 1)elseif F>=100 then F=101 end
g.turf[i]=F>0 and P(100,F)or nil
end
for i in pairs(g.cop)do local s=a.Power.chiefFee(i);if d.cash>=s then d.cash=d.cash-s else g.cop[i]=nil end end
local aP=0;for O,h in ipairs(g.gang)do aP=aP+3+R(h.s/8)end
if bM then aP=0;for O,h in ipairs(g.gang)do h.l=h.l-1 end end
g.inc=af-aP
if d.cash+af>=aP then d.cash=d.cash+af-aP else d.cash=0;for O,h in ipairs(g.gang)do h.l=h.l-20 end end
for c=#g.gang,1,-1 do local h=g.gang[c];h.l=P(100,h.l+(g.inc>0 and 1 or-2))if h.l<=15 then table.remove(g.gang,c);local cu=w(3)==1;if cu then aI.openCase(v.S(a.hero)or h.c,b(false,'A tip from a former partner'),60,30,5)end
a.log(b(false,'Gang'),h.n..(cu and b(false,' went to the detective and told everything.')or b(false,' left without a word.')))end end
local i=v.S(a.hero)if i and not bM and not a.noEvents and aO(i)>=55 and w(100)<=aO(i)-45 then
aI.openCase(i,b(false,'Robbery and extortion'),80,25,3);ac(i,-30)local o=b(false,'A raid. You were dragged out of bed and given three days until the trial.');a.log(b(false,'Police'),o);if bQ then bQ.stopReason=o end
elseif g.rep>=10 and i and w(18)==1 and not Q.q[1]then Q.push('st_kid',{})end
end
local function az()local d,i=a.person,v.S(a.hero)local y=i and v.Cities()[i];if y and y.ghost then i=nil end
a.header(b(false,'The street'),n.title()..(g.kills>0 and b(false,' · on your conscience ')..g.kills or''))
a.bar(80,b(false,'Street name'),g.rep,100);a.bar(108,b(false,'Police attention'),aO(i),100)a.text(16,134,b(false,'Abroad you are wanted less: every country searches for itself.'),448,16)
a.tabs({b(false,'Jobs'),b(false,'Gang'),b(false,'Districts')})if not i then a.wrap(b(false,'Nobody to rob in the woods. Squirrels are poor.'),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,b(false,'Pockets'),n.pocket)
a.btn(164,206,152,50,b(false,'A shop'),n.shoplift)a.btn(320,206,152,50,b(false,'A lane'),n.mug)local db,aH=a.Odds.caught(i,14)a.text(16,259,b(false,'Caught: ')..db..b(false,' of 100 · ')..a.Odds.why(aH,2),448,15)a.bold(16,277,b(false,'Break into a house · 2.5 h'),448,17)
for c,M in ipairs(b0)do local o=E(M);a.btn(8+(c-1)%2*236,298+R((c-1)/2)*60,228,54,(a.ru and(o:gsub('^д','Д'):gsub('^к','К'):gsub('^о','О'))or o),function()n.burgle(c)end)end
a.bold(16,424,b(false,'A big job with the gang'),448,18)
if g.pick then
for c,u in ipairs(bz)do a.btn(8,450+(c-1)*58,464,52,E(u[1]),function()n.big(g.pick,c)end)end
a.btn(8,626,464,52,b(false,'Change your mind'),function()g.pick=nil end)else
for c,t in ipairs(bu)do a.btn(8,450+(c-1)*58,464,52,E(t[1])..b(false,' · people ')..c..b(false,' · up to ')..a.dollars(C(t[3]*1.4)),function()g.pick=c end)end
a.text(16,634,b(false,'Murder costs up to a hundred days, and the dreams last longer.'),448,16)end
elseif a.filter==2 then
local e=206
for c,h in ipairs(g.gang)do
a.card(8,e,464,58);a.Face.who(13,e+2,0.46,{name=h.n,cid=h.c or 1,fem=h.f,craftId=1},h.l<35 and 2 or nil)
a.bold(72,e+6,h.n,200,19);a.text(72,e+32,b(false,'strength ')..h.s..b(false,' · loyalty ')..h.l,270,17)a.btn(352,e+7,112,44,b(false,'Dismiss'),function()B.tx(function()table.remove(g.gang,c)end)end);e=e+63
end
a.text(16,e+2,b(false,'A week gives: ')..a.dollars(g.inc or 0)..b(false,' after shares'),448,17);e=e+28
if#g.gang<5 then
for O,h in ipairs(n.recruits(i))do if e<620 then
a.card(8,e,464,58);a.Face.who(13,e+2,0.46,{name=h.n,cid=h.c,fem=h.f,craftId=1})a.bold(72,e+6,h.n,200,19);a.text(72,e+32,b(false,'strength ')..h.s..b(false,' · waits in the pub'),270,17)
a.btn(332,e+7,132,44,b(false,'Take · ')..a.dollars(h.s*2),function()n.hire(h)end);e=e+63 end end
end
else
local au,bp=n.boss(i);local F=g.turf[i]or 0
a.bar(214,v.title(y),F,100)local e=a.wrap(F>=100 and b(false,'The town is yours. While you are here with your people nobody argues.')or b(false,'The street boss: ')..au..b(false,'. His strength ')..bp..b(false,', yours ')..C(bd()+aC(d)/2+aK())..'.',246,444,25,3)+8
if F<100 then
a.btn(8,e,464,56,b(false,'Push his people out'),function()n.fight(1)end)a.btn(8,e+62,464,56,b(false,'Agree on a division'),function()n.fight(2)end)a.btn(8,e+124,464,56,b(false,'Remove the boss...'),function()a.confirm(b(false,'Go for a killing?'),b(false,'You may die yourself. The police will search, and at night there will be dreams.'),function()n.fight(3)end,b(false,'Go'))end)
end
e=e+(F<100 and 190 or 6)a.btn(8,e,464,56,b(false,'Police chief: ')..(g.cop[i]and b(false,'on your side')or a.Power.knownChief(i)==false and b(false,'honest')or b(false,'have a talk')),n.bribe)e=e+70
for s,u in pairs(g.turf)do if e<650 then a.text(16,e,v.title(v.Cities()[s])..': '..u..b(false,' of 100 · income ')..a.dollars(n.income(s)),448,18);e=e+25 end end
if e<640 then a.wrap(b(false,'Three towns, and they will call you king of the streets.'),e+4,444,22)end
end
a.bottom(a.back)end
B.reg('street',{wire=cS,reset=function()g=ak()end,day_step=bG,week_end=aG,
extra=function()return g end,setExtra=function(j)g=ak();for c,F in pairs(j)do g[c]=F end end,deal_cards=function(al)al[#al+1]={b(false,'The street: ')..n.title(),function()if g.h then a.screen='burgle'else a.open('street',1)end end}end,screens={street=az,burgle=cQ,mug=cR},
})
end
do
local a=B.V
local R,P,I,C,N,dg=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp,B.math.abs
local b,_=a.L,a.roll
local v,bv,X,Q,aq,L,ap=a.World,a.Civic,a.Hero,a.Scene,a.Week,a.Odds,a.Hands
local a6,bB,bi,w=ap.G,ap.act,ap.finish,Q.dice
local function E(F)return b(F[1],F[2])end
local function D()return a.elapsed or 0 end
local n={}a.Gigs=n
local g={day=-1,n=0}function n.get()return g end
local function cT(m)return L.has('eye')or L.s(6)>=m end
local b2={{false,'reads the paper'},{false,'looks at the tram'},{false,'adjusts the hat'},{false,'looks at you'}}
a6.purse={name={false,'Someone else\'s pocket'}}function a6.purse.new(s,aB)local m=3+(aB>=2 and 1 or 0)+(aB>=3 and w(2)-1 or 0)s.p={};for c=1,m do s.p[c]=w(3)end;s.p[w(m)]=4;if m>=5 then local c=w(m);s.p[c]=4 end
s.need,s.got,s.al,s.i,s.left,s.h,s.who=3+(aB>=2 and 1 or 0),0,0,w(m),12+(L.has('pick')and 2 or 0),{},w(9999)
s.h[1]=s.p[s.i]end
local function cf(s)s.i=s.i%#s.p+1;s.left=s.left-1;s.h[#s.h+1]=s.p[s.i];if#s.h>8 then table.remove(s.h,1)end
if s.left<=0 and s.got<s.need then s.quit=1;bi(0,b(false,'The tram came and took the purse away together with its owner.'))end end
function a6.purse.draw(s,e)local cg=s.p[s.i]a.card(8,e,180,196);a.Face.who(16,e+10,1.55,{name='m'..s.who,cid=1,fem=false,age=25+s.who%45},s.al>=50 and 2 or nil)local Z,an,ab=250,e+92,C(54*s.got/s.need)for c=0,2 do a.box(Z+40+c,an-ab-16+c,100-c*2,80-c*2)end
a.ink(Z+82,an-ab-4,16,10);a.cut(Z+86,an-ab-1,8,4)a.cut(Z,an,190,100);for c=0,1 do a.box(Z+c,an+c,188-c*2,100-c*2)end
for c=0,15 do a.ink(Z+8+c*11,an+8,6,2)end;for c=0,7 do a.ink(Z+8,an+14+c*11,2,6);a.ink(Z+178,an+14+c*11,2,6)end
for c=0,8 do a.line(Z+24+c*16,an+92,Z+34+c*16,an+78)end
e=e+208
a.bold(16,e,b(false,'Now he ')..E(b2[cg]),448,23)local y={};for c=1,#s.h do y[c]=E(({{false,'paper'},{false,'tram'},{false,'hat'},{false,'YOU'}})[s.h[c]])end
a.wrap(b(false,'So far: ')..table.concat(y,', ')..'.',e+32,444,22,2)
if cT(7)then a.text(16,e+80,b(false,'Your eye tells you: next he ')..E(b2[s.p[s.i%#s.p+1]])..'.',448,17)end
a.bar(e+106,b(false,'Suspicion'),s.al,100)a.text(16,e+134,b(false,'Moves until the tram: ')..s.left..b(false,' · pulled out ')..s.got..'/'..s.need,448,18)
e=e+168
a.btn(8,e,228,70,b(false,'Pull'),bB(function()if cg==4 then s.al=s.al+I(18,62-L.s(3)*4-(L.has('soft')and 10 or 0))else s.al=s.al+3 end
s.got=s.got+1
if s.al>=100 then bi(0,b(false,'A hand covered yours. "Can I help you?" It became very quiet around.'));return end
if s.got>=s.need then bi(s.al<15 and 3 or s.al<55 and 2 or 1,b(false,'The purse changed its owner. The passer-by thanked you for making room.'));return end
cf(s)end))a.btn(244,e,228,70,b(false,'Watch'),bB(function()s.al=I(0,s.al-8);cf(s)end))
a.btn(8,e+76,464,56,b(false,'Walk away empty-handed'),bB(function()s.quit=1;bi(0,b(false,'You changed your mind. That is a craft too.'))end))end
a6.load={name={false,'Loading'}}local a7={
{'fair_till',{false,'Behind a stall at the fair'},{false,'The stallholder left you the till for an hour. A long hour.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{false,'Put up tents at the fair'},{false,'Poles, ropes and an elephant that helps the wrong way.'},'load',180,22,1,21,{5,10}},
{'till',{false,'Stand in for the cashier'},{false,'The cashier is having a baby. His wife is, but he cannot work either.'},'till',180,12,0.9,9},{'cart',{false,'Load a cart'},{false,'The merchant is in a hurry, the horse is not.'},'load',150,22,0.9,21},
{'feast',{false,'Wait at a wedding'},{false,'Forty guests, three waiters and a toastmaster who takes you for a nephew.'},'order',210,16,1,20},{'books',{false,'Check a shopkeeper\'s books'},{false,'The shopkeeper suspects the cat of cheating him. The cat is calm.'},'ledger',120,8,1,11},
{'key',{false,'Open a lock for a widow'},{false,'Her husband\'s chest. The key went with him.'},'lock',90,8,0.9,3},{'lost',{false,'Find a lost thing'},{false,'A wedding ring is somewhere in the garden. So was the groom, but he has been found.'},'seek',120,14,0.8,8},
{'mow',{false,'Mow a meadow'},{false,'The meadow is large, the dew is short.'},'field',180,22,0.9,8,{6,9}},{'fence',{false,'Settle a quarrel'},{false,'Four people tell different stories about a goose. The goose is silent.'},'truth',120,8,0.8,14},
{'pipe',{false,'Mend pipes in a cellar'},{false,'The cellar is ankle-deep. The owner has begun to fish there.'},'pipes',150,16,1.1,18},{'snow',{false,'Deliver firewood'},{false,'The stoves are hungry, the sledge is narrow.'},'load',180,22,1,10,{11,3}},
{'cheat',{false,'A till with a secret'},{false,'"Count fast, give change slowly, we split the difference." The owner winks with both eyes.'},'till',150,12,2.2,9,nil,{{false,'Cheating customers'},16,14,7}},
{'cook',{false,'Correct someone\'s books'},{false,'The book must show less than there was. The tax inspector comes tomorrow.'},'ledger',120,8,2.6,11,nil,{{false,'Forging papers'},18,30,10}},
{'safe',{false,'Open an office safe'},{false,'"The safe is mine. Almost. So is the office."'},'lock',120,12,3,3,nil,{{false,'Breaking in'},22,40,14}},{'night',{false,'Night loading without papers'},{false,'The crates are warm and they tick. "Clocks," says the man in the cap.'},'load',180,24,2.4,19,nil,{{false,'Smuggling'},18,30,12}},
}local function bD(bn)for O,K in ipairs(a7)do if K[1]==bn then return K end end end
function n.pay(i,K)return I(2,C((bv.meanWeeklyWage(v.Cities()[i])or 20)/5*K[7]))end
function n.offers(i)local W,cz,ae={},{},a.current()for c=1,12 do
local A=_(i*37+c,981+D(),#a7);local K=a7[A];local h=K[9]
local aU=#W==3
if not cz[A]and(not h or h[1]<=h[2]and ae>=h[1]and ae<=h[2]or h[1]>h[2]and(ae>=h[1]or ae<=h[2]))and(K[10]~=nil)==aU then cz[A]=true;W[#W+1]=K;if#W==4 then break end end
end
if#W<4 then for O,K in ipairs(a7)do if K[10]and _(i+D(),985,4)==1 then W[#W+1]=K;break end end end
return W
end
function n.take(bn)local d,i,K=a.person,v.S(a.hero),bD(bn)if not i or not K then return false end
if g.day==D()then a.err=b(false,'One odd job a day. Tomorrow the board is new.');return false end
if d.energy<K[6]+6 then a.err=b(false,'Not enough energy. Get some sleep.');return false end
if ap.cur and not ap.cur.stars then a.screen='hands';return false end
if not aq.spend(K[5])then return false end
return B.tx(function()g.day=D();d.energy=d.energy-K[6];d.satiety=I(0,d.satiety-5)
local aB=X.craftLevel(d,K[8])>=45 and 3 or X.craftLevel(d,K[8])>=15 and 2 or 1
return ap.gig(K[4],{id=bn,c=i,lv=aB,dark=K[10]and 1 or nil,back='gigs'})end)end
n.ENDS,n.NAMES={},{}B.mods.street.wire()function n.title(s)local K=bD(s.gig.id);return K and E(K[2])or n.NAMES[s.gig.id]and E(n.NAMES[s.gig.id])or nil end
function n.done(s,T)local p,d=s.gig,a.person
if n.ENDS[p.id]then return n.ENDS[p.id](s,T,p)or''end
local K=bD(p.id);if not K then return''end
g.n=g.n+1
local m=C(n.pay(p.c,K)*({0.25,0.75,1,1.35})[T+1]*(L.has('deft')and 1.25 or 1))if s.quit then m=0 end
d.cash=d.cash+m
local o=m>0 and b(false,'Paid ')..a.dollars(m)..'. 'or b(false,'Not paid. ')local ab=({0,1,2,3})[T+1];if ab>0 then X.gainCraft(d,K[8],ab);o=o..X.craftName(K[8])..' +'..ab..'. 'end
if T==3 then d.mood=P(100,(d.mood or 60)+6);if not K[10]then a.Politics.addFame(p.c,2);o=o..b(false,'People talk of you. ')end end
if K[10]then
local M=K[10];a.Street.name(1)local c6=L.caught(p.c,M[2]+(T==0 and 14 or T==3 and-8 or 0))if L.hit(c6)then a.EduLaw.openCase(p.c,E(M[1]),M[3],M[4],4);a.Politics.addFame(p.c,-6);o=o..b(false,'In the evening a policeman came. There will be a trial.')else o=o..b(false,'Nobody saw a thing.')end
end
a.log(b(false,'Odd job'),E(K[2])..(m>0 and': '..a.dollars(m)or'')..'.')return o
end
function n.leave(p)a.screen=p.back or(v.S(a.hero)and'place'or'map');if a.screen=='street'then a.filter=1 end end
local cE={till={false,'change'},load={false,'loading'},order={false,'memory'},ledger={false,'mistakes in papers'},lock={false,'a lock'},seek={false,'a search'},field={false,'a path without repeats'},truth={false,'who lies'},pipes={false,'pipes'}}
local function az()local i=v.S(a.hero);local y=i and v.Cities()[i]if not y or y.ghost then a.screen='map';return end
a.header(b(false,'Odd jobs'),v.title(y)..b(false,' · the board changes every day'))local e=a.wrap(g.day==D()and b(false,'You have done your share today. New papers tomorrow.')or b(false,'The better you play, the better the pay. One job a day.'),72,444,22,2)+8
for O,K in ipairs(n.offers(i))do
a.card(8,e,464,114,function()n.take(K[1])end)a.bold(20,e+8,E(K[2]),330,20);a.bold(352,e+8,b(false,'up to ')..a.dollars(C(n.pay(i,K)*1.35)),112,19)a.wrapAt(E(K[3]),20,e+36,436,21,2)local f=K[5]/60;a.text(20,e+88,(f%1==0 and R(f)or R(f)..(a.ru and',5'or'.5'))..b(false,' h · energy -')..K[6]..' · '..E(cE[K[4]])..(K[10]and b(false,' · caught: ')..L.caught(i,K[10][2])..'%'or''),440,16)
e=e+119
end
a.btn(8,622,464,56,b(false,'Seasonal work'),a.go('season_work'))a.bottom(a.go('go_walk'))end
local function bG()local s=ap.cur;if s and s.gig and not s.stars and D()>=(s.day or 0)+1 then s.quit=1;ap.finish(0,b(false,'Time ran out and the job fell apart by itself.'));ap.cur=nil end end
local function aG(d,bQ)local i=v.S(a.hero);local y=i and v.Cities()[i]if not d.alive or not y or y.ghost or a.jailed and a.jailed()or a.noEvents then return end
if not a.Jobs.current and d.cash<6 and d.health>15 then
local m=I(5,C((bv.meanWeeklyWage(y)or 20)*(0.3+L.s(1)*0.02)))
d.cash=d.cash+m;d.energy=I(10,d.energy-12)if D()>=(g.poor or 0)then g.poor=D()+28;a.log(b(false,'Day labour'),b(false,'No money left. You unloaded wagons for ')..a.dollars(m)..b(false,' a week. Enough for bread, not for dreams.'))end
end
if d.cash<12 and d.health<45 and D()>=(g.bed or 0)then
g.bed=D()+35;d.illness=I(0,(d.illness or 0)-2);X.heal(d,22)a.log(b(false,'The charity ward'),b(false,'The neighbours took you to the free ward. They cure with hot water and strictness.'))
end
end
B.reg('gigs',{week_end=aG,reset=function()g={day=-1,n=0}end,day_step=bG,extra=function()return g end,setExtra=function(j)g={day=-1,n=0};for c,F in pairs(j or{})do g[c]=F end end,deal_cards=function(al)local i=v.S(a.hero);if i and not v.Cities()[i].ghost then al[#al+1]={b(false,'Odd jobs: today\'s board'),a.go('gigs')}end end,
screens={gigs=az},})
end
do
local a=B.V
local R,P,I,C,N=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,_=a.L,a.roll
local v,X,Q,aq,L=a.World,a.Hero,a.Scene,a.Week,a.Odds
local w=Q.dice
local function E(F)return b(F[1],F[2])end
local function D()return a.elapsed or 0 end
local n={}a.Ring=n
local g
local function ak()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
g=ak()function n.get()return g end
local ag={{{false,'Boxing'},{false,'Gloves, a referee and a gong. The quick do well.'},{0.9,0.9,1.2},2,0.7,1},
{{false,'Wrestling'},{false,'A mat, holds and fair rules. The strong do well.'},{1.4,1,0.6},1,0.5,0.8},{{false,'Cellar fights'},{false,'No rules and no doctor. Triple pay, police behind the door.'},{1.1,1,0.9},1,1.3,3},
}n.KIND=ag
local bw={{{false,'A student in glasses'},{false,'took off his glasses and cannot see you'}},{{false,'Savva the Baker'},{false,'kneads whatever comes to hand'}},{{false,'Lynx the Postman'},{false,'every dog of the district cheers for him'}},
{{false,'Tikhon the Docker'},{false,'silent, because he counts the blows'}},{{false,'Millstone the Miller'},{false,'deaf in both ears, cannot hear the gong'}},{{false,'Anchor the Sailor'},{false,'sways even on dry land'}},
{{false,'Gromov the Smith'},{false,'shakes hands so that fingers are found later'}},{{false,'Boulder the Butcher'},{false,'apologises before the fight'}},{{false,'Iron Mark the Champion'},{false,'lost once, to a clock'}},
}local b4={{{false,'Quick blow'},{false,'Heavy blow'},{false,'Cover'},{false,'Dodge'}},{{false,'Hold'},{false,'Throw'},{false,'Stand firm'},{false,'Twist out'}}}local cJ={{false,'leans forward on his toes'},{false,'draws his shoulder far back'},{false,'tucks in his elbows and his head'},{false,'sways and watches your hands'}}
local function bU(r)return r.k==2 and b4[2]or b4[1]end
function n.foe(ah)local m=P(9,g.r[ah]+1);return m,bw[m],2+m*1.05+(ah==3 and 0.5 or 0)end
function n.prize(i,ah)local m=n.foe(ah);local df=a.Civic.meanWeeklyWage(v.Cities()[i])or 20;return I(3,C(df/5*(0.8+m*0.45)*ag[ah][6]*(0.8+L.s(5)*0.04)))end
function n.can(ah)local d,i=a.person,v.S(a.hero);local y=i and v.Cities()[i]if not y or y.ghost then return false,b(false,'There is nobody to fight here.')end
if y.class<ag[ah][4]then return false,b(false,'This town has no ring.')end
if D()-g.last<5 then return false,b(false,'The bruises are still there. Days to the next fight: ').. 5-(D()-g.last)..'.'end
if d.inj then return false,b(false,'They will not let you in with an injury.')end
if d.health<45 then return false,b(false,'The doctor at the door shakes his head: health below 45.')end
if d.energy<35 then return false,b(false,'You need at least 35 energy.')end
return true
end
function n.start(ah,a3)local aj,h=n.can(ah);local d,i=a.person,v.S(a.hero)if not aj then a.err=h;return false end
a3=a3 or 0
if d.cash<a3 then a.err=b(false,'Not enough for the stake.');return false end
if not aq.spend(120)then return false end
return B.tx(function()local m,aw,bT=n.foe(ah)local cN=X.craftLevel(d,24)d.cash=d.cash-a3;d.energy=d.energy-22;g.last=D()g.f={k=ah,c=i,n=m,lv=bT,st=a3,pay=n.prize(i,ah),rd=1,ex=1,hp=60+L.s(2)*5+L.s(1)*2,br=50+L.s(2)*6,ehp=C(60+bT*7),ebr=C(50+bT*6),pt=0,ept=0,cr=cN,
say=E(aw[1])..b(false,': ')..E(aw[2])..'.'}g.f.mh,g.f.mb,g.f.meh,g.f.meb=g.f.hp,g.f.br,g.f.ehp,g.f.ebr
n.think();a.screen='fight';return true
end)end
function n.think()local r=g.f
local a4=r.ebr<25
r.m=a4 and({3,3,1,4})[w(4)]or({1,1,2,2,2,3,4,r.ehp<r.meh*0.4 and 3 or 1})[w(8)]
r.tl=w(100)<=N(44+L.s(6)*5+(L.has('eye')and 12 or 0)-r.n*2,40,96)and r.m or w(4)end
local cI={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local bZ={7,13,-9,5}function n.act(h)local r,d=g.f,a.person
if not r or r.over then return false end
return B.tx(function()local J=ag[r.k][3]local c=cI[h][r.m]local q,t=c[1],c[2]if h==4 and L.has('duck')and r.m~=4 then t=t*0.4;q=q+0.15 end
local ai=(L.s(1)*J[1]+L.s(3)*J[3]+L.s(2)*0.3*J[2])*0.95+r.cr/14+3
local bJ=r.lv*2.15+4
if r.br<15 then ai=ai*0.6 end;if r.ebr<15 then bJ=bJ*0.6 end
if L.has('fist')then ai=ai*1.25 end
q,t=C(q*ai*(80+w(40))/100),C(t*bJ*(80+w(40))/100*(1-(L.s(3)-5)*0.03))r.ehp,r.hp=I(0,r.ehp-q),I(0,r.hp-t);r.pt,r.ept=r.pt+q,r.ept+t
r.br=N(r.br-bZ[h],0,r.mb);r.ebr=N(r.ebr-bZ[r.m],0,r.meb)local c0=a.lower(E(bU(r)[r.m]))r.say=b(false,'You: ')..a.lower(E(bU(r)[h]))..b(false,'. He: ')..c0..'. '..(q>0 and t>0 and b(false,'Both got it: he lost ')..q..b(false,', you ')..t..'.'or q>0 and b(false,'A hit! He lost ')..q..'.'or t>0 and b(false,'You took ')..t..'.'or b(false,'The public wants its money back.'))
if r.ehp<=0 then return n.over(true,true)elseif r.hp<=0 then return n.over(false,true)end
r.ex=r.ex+1
if r.ex>5 then r.ex=1;r.rd=r.rd+1;r.br=P(r.mb,r.br+18+L.s(2)*2);r.ebr=P(r.meb,r.ebr+24);r.hp=P(r.mh,r.hp+L.s(2))if r.rd>3 then return n.over(r.pt>r.ept,false)end
r.say=r.say..b(false,' The gong. Round ')..r.rd..'.'end
n.think();return true
end)end
function n.yield()if not g.f or g.f.over then return false end;return B.tx(function()return n.over(false,false)end)end
function n.over(as,bN)local r,d=g.f,a.person
local o
r.over,r.win=true,as
a.Politics.addFame(r.c,r.k<3 and(as and 3 or 1)or 0)X.gainCraft(d,24,as and 3 or 1);L.grow(r.k==2 and 1 or 3,8);L.grow(2,6);L.xp(as and 8+r.n*4 or 5)local bK=C((1-r.hp/r.mh)*26*ag[r.k][5]*(L.has('nine')and 0.7 or 1))d.health=I(6,d.health-bK)
if as then
g.w=g.w+1;g.r[r.k]=P(9,g.r[r.k]+1);local m=r.pay+r.st*2;d.cash=d.cash+m;g.won=g.won+m
d.mood=P(100,(d.mood or 60)+12)o=(bN and b(false,'He lies there counting the lamps. ')or b(false,'The referee raised your hand. '))..b(false,'Yours: ')..a.dollars(m)..'.'
if r.n==9 and not g.ch[r.k]then g.ch[r.k]=true;if a.Past then a.Past.add((r.k==3 and b(false,'First in the cellars of the land: ')or b(false,'Champion of the country: '))..a.lower(E(ag[r.k][1]))..'.',true)end;o=o..b(false,' You are the champion!')end
else
g.l=g.l+1;if g.r[r.k]>0 and w(2)==1 then g.r[r.k]=g.r[r.k]-1 end
local m=r.k<3 and C(r.pay*0.3)or 0;d.cash=d.cash+m
o=(bN and b(false,'The ceiling was closer than you thought. ')or b(false,'The referee raised the other hand. '))..(m>0 and b(false,'For courage ')..a.dollars(m)..'.'or'')
if bN and w(100)<=20+r.n*3+(r.k==3 and 20 or 0)-(L.has('nine')and 15 or 0)and a.Body then local h=a.Body.hurt(d,({'ribs','head','arm'})[w(3)],b(false,'The fight ended before the blow did.'));if h then o=o..' '..h end end
end
if bK>0 then o=o..b(false,' Health -')..bK..'.'end
if r.k==3 then
if a.Street then a.Street.name(as and 2 or 1)end
if L.hit(R(L.caught(r.c,8)/2))then a.EduLaw.openCase(r.c,b(false,'Illegal fights'),C(20+r.pay),8,5);o=o..b(false,' A raid! Everyone was written down, there will be a trial.')end
end
a.log(E(ag[r.k][1]),E(bw[r.n][1])..': '..(as and b(false,'a win')or b(false,'a loss'))..'.')r.say=o
return true
end
Q.add({ring_fix={t={false,'An offer before the fight'},x={false,'He smells of cigars and other people\'s money. "On Saturday you go down in the second round. Here is {n}. If you do not, you go down on Sunday."'},o={
{{false,'Take it and go down'},function(d,q)d.cash=d.cash+q.m;g.l=g.l+1;g.last=D();for c=1,3 do g.r[c]=I(0,g.r[c]-1)end;a.Politics.addFame(v.S(a.hero),-6);d.mood=I(0,(d.mood or 60)-12);return b(false,'You fell beautifully. A boy in the gallery cried; he had bet a nickel on you.')end},
{{false,'Refuse'},function(d)a.Politics.addFame(v.S(a.hero),4);if L.hit(L.prey()/3)then d.health=I(8,d.health-16);return b(false,'On Sunday three of them met you. But on Saturday you won.')end;return b(false,'He shrugged and put his money on you.')end},
{{false,'Take the money and win'},function(d,q)if L.hit((L.fight(38)))then d.cash=d.cash+q.m*2;g.w=g.w+1;g.last=D();if a.Street then a.Street.get().vend=D()+4+w(8)end;return b(false,'You won and were paid twice. At night somebody was silent under your windows for a long time.')end;d.health=I(8,d.health-18);g.l=g.l+1;g.last=D();return b(false,'You were beaten fairly, which hurts the most.')end}}}})
local function aG(d)if not d.alive or a.noEvents or Q.q[1]or g.w<3 or D()-g.last>40 or not v.S(a.hero)then return end
if w(9)==1 then local m=15+g.w*4;Q.push('ring_fix',{n=a.dollars(m),m=m})end
end
local cB={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local bg={}local function cV(j,e,M,aD,bc,cs)local a={ink=function(q,t,J,f)cs(q,t,J,f,1)end,cut=function(q,t,J,f)cs(q,t,J,f,0)end}local z=aD==4 and-16 or aD==2 and 10 or aD==3 and-4 or 0
local U=cB[aD]local function aa(bR,bs,cc,da,ch)
local a2={}local function ce(u)if ch==1 then a.ink(u[1],e+u[3],u[2],u[4])else a.cut(u[1],e+u[3],u[2],u[4])end end
local cl,cv={},{}for c=1,#bR do
local u=bR[c];local q,t={},{};cl[c],cv[c]=q,t
for m=0,8 do
local y=m/8;local bF=u[2]+(u[5]-u[2])*y;local a1=u[3]+(u[6]-u[3])*y+da;local bf=u[1]+(u[4]-u[1])*y
if a1>0 then
for x=I(bs,bs+2*R((bF-a1-bs)/2)),P(cc,R(bF+a1)),2 do
local f=x-bF;local J=a1*a1-f*f
if J>0 then J=J^0.5;if not q[x]or bf-J<q[x]then q[x]=bf-J end;if not t[x]or bf+J>t[x]then t[x]=bf+J end end
end
end
end
end
B.V.pause(12)for x=bs,cc,2 do
local o={}
for c=1,#bR do local q=cl[c][x];if q then
local m=#o+1;while m>1 and o[m-1][1]>q do o[m]=o[m-1];m=m-1 end
o[m]={q,cv[c][x]}end end
local m,A=1,0
while m<=#o do
local q,t=o[m][1],o[m][2]while o[m+1]and o[m+1][1]<=t do m=m+1;t=I(t,o[m][2])end
m=m+1
local Z,J=C(M>0 and j+q or j-t),I(1,C(t-q))
A=A+1
if ch<3 then
local u=a2[A]if u and u[3]+u[4]==x and math.abs(u[1]-Z)<=1 and math.abs(u[2]-J)<=2 and u[4]<8 then u[4]=u[4]+2
else if u then ce(u)end;a2[A]={Z,J,x,2}end
elseif x%6==0 then local S=I(2,C(J*0.42));a.ink(M>0 and Z or Z+J-S,e+x,S,1)end
end
end
for O,u in pairs(a2)do ce(u)end
end
local aX={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,z*0.5,30,15},{z*0.5,30,15,z,6,18},{z-8,2,9,z+12,2,9},{z+2,-6,8,z*1.2+6,-20,7},{z*1.3+7,-32,15,z*1.3+11,-22,10},{z*1.3+21,-27,3,z*1.3+24,-24,3}}
local ba={{U[7]+z,U[8],9,U[9]+z-4,U[10],7},{U[9]+z,U[10],11,U[9]+z+4,U[10],11}}local aT={{U[1]+z,U[2],10,U[3]+z,U[4],7},{U[3]+z,U[4],7,U[5],U[6],6},{U[5],U[6],12,U[5]+5,U[6],11}}if bc then
aa(ba,-20,30,2,2);aa(ba,-20,30,0,1)aa(aX,-50,144,2,2);aa(aX,-50,144,0,1)
aa(aT,-36,32,3,2);aa(aT,-36,32,0,1)for c=0,5 do a.cut(j+(z*0.6-14+c)*M-(M<0 and 10 or 0),e+12+c*5,10,1)end
a.cut(j-16,e+48,32,3);a.cut(j+14*M-1,e+54,3,18);for c=0,3 do a.cut(j+17*M-(M<0 and 6 or 0),e+74+c*5,6,1)end
a.cut(j+C(z*1.3+15)*M-2,e-32,4,2)
for c=0,3 do a.cut(C(j+(U[5]+2)*M)-4,C(e+U[6]-7+c*2),7-c,1)end
else
aa(ba,-20,30,2,1);aa(ba,-20,30,0,2)aa(aX,-50,144,2,1);aa(aX,-50,144,0,2);aa(aX,-14,138,-1,3)a.ink(j-15,e+50,30,22)a.ink(j+C(z*1.3+15)*M-2,e-33,4,3)
local ci=j+C(z*1.3+4)*M;for c=0,11 do local J=R((225-(14-c*2)^2)^0.5);local S=c<4 and J*2-c*2 or 12-c;a.ink(M>0 and ci+2-J or ci-2+J-S,e-46+c*2,S,2)end
aa(aT,-36,32,2,1);aa(aT,-36,32,0,2);aa(aT,-36,32,-1,3)end
end
local function cb(j,e,M,aD,bc)
local ck=aD+(bc and 10 or 0)+(M>0 and 100 or 0)local d=bg[ck]if not d then
d={};local m=0
cV(j,e,M,aD,bc,function(q,t,J,f,s)d[m+1],d[m+2],d[m+3],d[m+4],d[m+5]=q,t,J,f,s;m=m+5 end)bg[ck]=d
end
if a.dry then return end
for c=1,#d,5 do if d[c+4]==1 then a.ink(d[c],d[c+1],d[c+2],d[c+3])else a.cut(d[c],d[c+1],d[c+2],d[c+3])end end
end
local function cU()local r=g.f
if not r then a.screen='ring';return end
if not r.over and a.Rules.gate('fight')then return end
local aw=bw[r.n]a.header(E(ag[r.k][1]),r.over and(r.win and b(false,'a win')or b(false,'a loss'))or b(false,'round ')..r.rd..b(false,' of 3 · exchange ')..r.ex..b(false,' of 5'))
a.bold(16,66,a.person.name:match('^%S+'),220,18);a.bold(244,66,E(aw[1]),224,18)local function bb(j,e,F,h,aU)a.box(j,e,220,14);local m=C(216*F/I(1,h));if aU then a.ink(j+2,e+2,m,10)else for u=0,m-2,4 do a.ink(j+2+u,e+2,2,10)end end end
bb(16,90,r.hp,r.mh,true);bb(244,90,r.ehp,r.meh,true);bb(16,108,r.br,r.mb);bb(244,108,r.ebr,r.meb)
a.text(16,124,b(false,'strength ')..r.hp..b(false,' · breath ')..r.br,220,15);a.text(244,124,b(false,'strength ')..r.ehp..b(false,' · breath ')..r.ebr,224,15)a.Pen.hall(r.k)cb(162,248,1,r.pose or 3,true);cb(318,248,-1,r.over and 3 or r.tl,false)
if a.dry then return end
if r.over then
a.wrap(r.say,424,444,27,6)a.btn(8,610,464,70,b(false,'Leave the hall'),function()B.tx(function()g.f=nil end);a.screen='ring'end);a.backFn=function()B.tx(function()g.f=nil end);a.screen='ring'end;return
end
local e=a.wrap(r.say,418,416,22,3);a.Rules.mark('fight',440,456)a.bold(16,486,b(false,'He ')..E(cJ[r.tl])..'.',448,18)for c,m in ipairs(bU(r))do a.btn(8+(c-1)%2*236,514+R((c-1)/2)*60,228,54,E(m),function()r.pose=c;n.act(c)end)end
a.btn(8,638,464,48,b(false,'Give up'),n.yield)
a.bottom(function()a.err=b(false,'One leaves the ring after the gong.')end)end
local function az()if g.f then a.screen='fight';return end
if next(bg)then bg={}end
local i=v.S(a.hero);local y=i and v.Cities()[i]if not y or y.ghost then a.screen='map';return end
a.header(b(false,'Fights'),b(false,'wins ')..g.w..b(false,' · losses ')..g.l..(g.won>0 and b(false,' · earned ')..a.dollars(g.won)or''))a.text(16,68,b(false,'Strength ')..L.s(1)..b(false,' · endurance ')..L.s(2)..b(false,' · dexterity ')..L.s(3)..b(false,' · drill ')..X.craftLevel(a.person,24),448,17)
local e=94
for c,u in ipairs(ag)do
local m,aw,aB=n.foe(c);local aj,h=n.can(c)a.card(8,e,464,172);a.Face.who(14,e+8,0.72,{name='foe'..m..c,cid=1,fem=false,age=22+m*2,craftId=3})a.bold(104,e+8,E(u[1])..(g.ch[c]and b(false,' · champion')or b(false,' · rung ')..m..b(false,' of 9')),360,19)
a.wrapAt(E(u[2]),104,e+34,356,19,2)a.text(104,e+76,E(aw[1])..b(false,', power ')..C(aB)..b(false,' · prize ')..a.dollars(n.prize(i,c)),360,16)if aj then
a.btn(14,e+106,222,58,b(false,'Step in'),function()n.start(c,0)end)local aQ=I(2,R(P(a.person.cash,n.prize(i,c)*2)))
if a.person.cash>=2 then a.btn(244,e+106,222,58,b(false,'With a stake ')..a.dollars(aQ),function()n.start(c,aQ)end)end
else a.wrapAt(h,20,e+112,436,22,2)end
e=e+180
end
a.text(16,e+4,b(false,'Guess the move: a shoulder drawn back means a heavy blow.'),448,15)
a.bottom(a.back)end
B.reg('ring',{reset=function()g=ak()end,week_end=aG,extra=function()return g end,setExtra=function(j)g=ak();for c,F in pairs(j or{})do g[c]=F end;for c=1,3 do g.r[c]=g.r[c]or 0 end end,deal_cards=function(al)local i=v.S(a.hero);if i and not v.Cities()[i].ghost then al[#al+1]={b(false,'Boxing, wrestling, cellar fights'),a.go('ring')}end end,
screens={ring=az,fight=cU},})
end
