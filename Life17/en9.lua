local B=L17
do
local a=B.V
local Y,L,C,Q,U=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b=a.L
local n,aY,S,y,W=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local z=y.dice
local function M(p)return b(p[1],p[2])end
local h={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=h
local function t()return a.elapsed or 0 end
function a.jailed()return(W.prisonDays or 0)>0 end
local bF={{'quiet',{false,'Keep quiet'},{false,'stress -4 a day, the guards are pleased'}},
{'work',{false,'Work in the shop'},{false,'$1 a day, guards +, metalwork'}},{'books',{false,'The library'},{false,'law and science grow, stress -3 a day'}},
{'gym',{false,'The yard and weights'},{false,'strength and fighting, health'}},{'gang',{false,'Stay with the gang'},{false,'respect +, guards -, useful contacts'}},
{'dig',{false,'Prepare an escape'},{false,'the tunnel grows, but if caught: +20 days'}},}y.ext.resp=function(J,p)h.resp=U(h.resp+p,0,100);return b(false,'Respect ')..(p>0 and'+'or'')..p..'.'end
y.ext.guard=function(J,p)h.guard=U(h.guard+p,0,100);return b(false,'Guards ')..(p>0 and'+'or'')..p..'.'end
y.ext.days=function(J,p)if not a.jailed()then return end;W.prisonDays=C(1,W.prisonDays+p);return(p>0 and b(false,'Term +')or b(false,'Term '))..p..b(false,' days.')end
local function a9(d,l,bc,a0)local F=z(100)<=30+d.stats[1]*4+S.craftLevel(d,24)/2
return y.fx(d,F and bc or a0,l)..(F and b(false,' You held your ground.')or b(false,' It went badly.'))end
y.add({jail_first={jail=true,t={false,'The cell'},x={false,'The door shut as if for good. Six bunks, five pairs of eyes. The eldest, with an anchor tattoo, nods at the place by the door: "The new one sleeps in the draught. Or have you something to say?"'},
o={{{false,'Take the place by the door'},{guard=4,health=-3,resp=2},{false,'For a week you studied the draught. It came at three sharp.'}},{{false,'Tell a story'},{resp=10,mood=6},{false,'They listened till dawn. You got the place by the window, for the sequel.'}},{{false,'"Yes: move over"'},function(d,l)return a9(d,l,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={false,'The ration'},x={false,'A big man from the next cell took your bread and waits to see what happens. The whole table waits too. Spoons have stopped.'},
o={{{false,'Take it back'},function(d,l)return a9(d,l,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{false,'Give him the other half too'},{satiety=-14,resp=6},{false,'He was taken aback. The next day he brought sugar.'}},{{false,'Call the guards'},{guard=10,resp=-16},{false,'The bread was returned. The talk at the table stopped for a long time.'}}}},
jail_letter={jail=true,t={false,'A letter'},x={false,'The envelope was opened and glued crookedly. The hand is familiar, two lines are blacked out, but the rest is all yours: it rains at home, the neighbour has a goose, they are waiting.'},
o={{{false,'Reread it and answer'},{stress=-14,mood=12},{false,'The answer took three evenings. The part about the goose came out best.'}},{{false,'Read it aloud to the cell'},{resp=8,stress=-8},{false,'Everyone worried about the goose. His name was put to a vote.'}}}},
jail_shiv={jail=true,t={false,'The search'},x={false,'At night they turned the whole cell over. Under your mattress is a shiv. You see it for the first time, and the man with the anchor is for some reason studying the ceiling.'},
o={{{false,'Take the blame'},{days=7,resp=22,guard=-14},{false,'The punishment cell, cold, hot water twice a day. But your back is now covered.'}},{{false,'"It is not mine"'},{guard=-4,resp=2,stress=8},{false,'They did not believe you, but could not prove it.'}},{{false,'Point at your neighbour'},{guard=14,resp=-26,health=-8},{false,'You were moved to another cell. The rumour got there first.'}}}},
jail_chess={jail=true,t={false,'A game with the governor'},x={false,'The prison governor wants a chess partner. Everyone refused: winning is dangerous, losing is a shame. The board is set.'},
o={{{false,'Play fair'},function(d,l)local F=z(12)<=d.stats[4];return y.fx(d,F and{guard=16,resp=8}or{guard=8,mood=4},l)..(F and b(false,' Mate in thirty. He was silent for a minute, then asked for a rematch.')or b(false,' You lost beautifully. He appreciated it.'))end},{{false,'Let him win'},{guard=10,mood=-4},{false,'He noticed. But he was pleased.'}},{{false,'Refuse'},{resp=5},{false,'The cell approved. The board stood empty until evening.'}}}},
jail_card={jail=true,t={false,'Cards made of bread'},x={false,'The pack is moulded from bread and coloured with beet. At stake are sugar, socks and a place in the shower queue.'},
o={{{false,'Sit down to play'},function(d,l)local F=z(2)==1;return y.fx(d,F and{resp=8,satiety=12}or{satiety=-8,stress=4},l)..(F and b(false,' You won the queen of spades and ate her.')or b(false,' The socks are gone. They were good socks.'))end},{{false,'Be the judge'},{resp=6,stress=-4},{false,'The judge sleeps best of all.'}}}},
jail_riot={jail=true,t={false,'The riot'},x={false,'Bowls are flying out of the canteen. Someone set fire to a mattress, someone opened a door. The guards fell back to the gate and are forming up.'},
o={{{false,'Pull a wounded guard out'},{guard=30,days=-10,resp=-8,health=-4},{false,'He shook your hand through the bars. The papers went upstairs.'}},{{false,'Lock yourself in and wait'},{stress=8},{false,'By morning it smelled of smoke and porridge.'}},{{false,'Be in front'},{resp=28,guard=-30,days=14,health=-10},{false,'You held out one night. It will be told about for longer.'}}}},
jail_teach={jail=true,t={false,'Letters'},x={false,'The old man on the next bunk confessed in a whisper: he cannot read. For forty years others read to him, and he suspects they lied.'},
o={{{false,'Teach him in the evenings'},{craft={13,6},resp=10,mood=10},{false,'The first thing he read was his own sentence. "Nicely put," he said.'}},{{false,'Read to him yourself'},{resp=5,stress=-6},{false,'You read honestly. Even the dull parts.'}}}},
jail_deal={jail=true,t={false,'An offer'},x={false,'A man in a good coat came to visit, though you do not know him. "When you get out, you will carry a suitcase. Once. Until then nobody here will touch you."'},
o={{{false,'Agree'},{cash=18,resp=20,guard=-8,stress=6},{false,'You were handed cigarettes and somebody else\'s surname.'}},{{false,'Refuse'},{stress=4,mood=4},{false,'He was not offended. He made a note.'}}}},
})y.add({jail_back={jail=true,t={false,'Here again'},x={false,'The eldest with the anchor was not even surprised. "We kept your bunk. The pillow we lost at cards." Your notches are still on the wall.'},
o={{{false,'Embrace the old hands'},{resp=12,mood=4},{false,'They poured you tea as black as a sentence.'}},{{false,'Win the pillow back'},function(d,l)local F=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return y.fx(d,F and{resp=14,stress=-6}or{resp=2,satiety=-6},l)..(F and b(false,' The pillow came back, and a blanket with it.')or b(false,' Now the blanket is not yours either.'))end},{{false,'Lie facing the wall'},{stress=-4,guard=4},{false,'The notches had to go on.'}}}},
jail_rat={jail=true,t={false,'Matilda the rat'},x={false,'A rat comes every evening, sits by the door and listens. The cell argues whether she informs or is just bored.'},
o={{{false,'Share a crust'},{satiety=-5,mood=12},{false,'On the third evening she brought a button. The governor\'s.'}},{{false,'Teach her to carry notes'},function(d,l)local F=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return y.fx(d,F and{resp=16,mood=6}or{mood=2},l)..(F and b(false,' The post is running. She charges cheese.')or b(false,' She ate the note. Apparently after reading it.'))end}}},
jail_tooth={jail=true,t={false,'A tooth'},x={false,'Your neighbour\'s cheek is swollen. The doctor comes on Thursday; today is Friday. There are a thread, a door and six advisers.'},
o={{{false,'Do it yourself'},{craft={12,4},resp=12,stress=4},{false,'The tooth flew into the corridor. The guards raised the alarm.'}},{{false,'Demand a doctor'},{guard=-6,resp=8},{false,'The whole cell banged. The doctor came in slippers.'}}}},
jail_choir={jail=true,t={false,'The choir'},x={false,'The priest is gathering a choir. There are no tenors, only two burglars and one very loud swindler.'},
o={{{false,'Sing'},{craft={25,4},guard=8,mood=8},{false,'A pane cracked on the high note. The bars, sadly, did not.'}},{{false,'Turn the pages'},{guard=5,stress=-4},{false,'You turned two at once. Nobody noticed.'}}}},
jail_wall={jail=true,t={false,'Knocking in the wall'},x={false,'Someone taps letters behind the wall. The same word for three nights.'},o={{{false,'Work the word out'},function(d,l)local F=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if F then h.dig=L(100,h.dig+12)end;return F and b(false,'"Third brick from the left." The brick is indeed loose.')or b(false,'It says "porridge". Perhaps he is simply hungry.')end},{{false,'Knock back'},{mood=10,stress=-4},{false,'You traded a joke. Both laughed, through a metre of brick.'}},{{false,'Tell the guards'},{guard=14,resp=-18},{false,'The knocking stopped. The silence was worse.'}}}},
jail_cook={jail=true,t={false,'The cook is ill'},x={false,'The cook fell ill after tasting his own. In the kitchen: three hundred bowls, a sack of groats and half an onion.'},
o={{{false,'Take the cauldron'},{craft={20,6},resp=12,satiety=18,guard=6},{false,'Even the watchtower asked for seconds.'}},{{false,'Carry off the onion'},{resp=6,satiety=6},{false,'It was divided with a thread, into eight.'}}}},
jail_tailor={jail=true,t={false,'The governor\'s uniform'},x={false,'The governor has grown stout and the parade is tomorrow. He stands in the corridor holding his trousers.'},
o={{{false,'Let out the seams'},{craft={2,5},guard=16},{false,'At the parade he breathed. For the first time in a year.'}},{{false,'Sew a complaint into the lining'},{resp=18,guard=-6,mood=10},{false,'The inspector found it while hanging the coat up. They began to salt the porridge.'}}}},
jail_snow={jail=true,t={false,'The yard'},x={false,'Shovels were handed out at exercise. The yard is small, the sky is large, and the guard is colder than you.'},
o={{{false,'Work with a will'},{health=4,guard=6,stress=-8},{false,'Your hands remembered they were hands.'}},{{false,'Build the governor'},{resp=12,guard=-4,mood=8},{false,'A good likeness, the belly above all. He came to see it himself.'}}}},
jail_judge={jail=true,t={false,'The judge next door'},x={false,'The new neighbour used to be a judge. He says he jailed people for less, and asks for the upper bunk.'},
o={{{false,'Give it up for law lessons'},{craft={14,8},resp=-2},{false,'He went through your case for two evenings and found three mistakes. Two of them yours.'}},{{false,'Put him on trial'},{resp=14,mood=8},{false,'He was sentenced to mop the floor. He did not appeal.'}}}},
jail_boots={jail=true,t={false,'Boots'},x={false,'A man is leaving and his boots stay. Good ones, with hardly any history. Everyone is looking at them.'},
o={{{false,'Wrestle for them'},function(d,l)return a9(d,l,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{false,'Propose drawing lots'},{resp=8},{false,'The man with the wooden leg won. He took one.'}}}},
jail_doctor={jail=true,t={false,'The sick ward'},x={false,'The doctor is tired and kind. "Any complaints?" There are clean sheets there and a window on the river.'},
o={{{false,'Cough convincingly'},function(d,l)local F=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return y.fx(d,F and{health=10,stress=-12}or{guard=-5,stress=3},l)..(F and b(false,' A week by the river. The steamers hooted for you personally.')or b(false,' "A stage cough, fifth row," the doctor wrote.'))end},{{false,'Help him with the sick'},{craft={12,6},guard=10},{false,'He taught you to bandage and to keep quiet.'}}}},
jail_paint={jail=true,t={false,'The portrait'},x={false,'A guard asks you to draw his bride from a description. The description is: "beautiful".'},o={{{false,'Draw her'},{guard=12,mood=6},{false,'The bride said it was like her. The wedding was not called off.'}},{{false,'Take payment in bread first'},{satiety=16,resp=6},{false,'Four of you drew it. The nose was a joint effort.'}}}},
jail_bird={jail=true,t={false,'A bird in the corridor'},x={false,'A jackdaw flew into the block and cannot find the way out. The whole prison is silently on her side.'},
o={{{false,'Let her out by the laundry window'},{mood=14,resp=6},{false,'She flew. Nobody swore that evening.'}},{{false,'Remember where the window is'},function(d,l)h.dig=L(100,h.dig+10);return y.fx(d,{mood=4},l)..b(false,' The bird showed the way. All that remains is to be thinner.')end}}},
})local a_={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function h.has(c)local r=n.Cities()[c]return r and not r.ghost and(n.Countries()[r.country].cap==c or r.class>=3 and a.roll(c,611,3)==1)or false
end
function h.town(c)if not c or h.has(c)then return c end
local q,k=n.xy(n.cityHex(c));local bp,a1
for j,r in ipairs(n.Cities())do if r.country==n.Cities()[c].country and h.has(j)then local l,D=n.xy(n.cityHex(j));local w=(l-q)^2+(D-k)^2;if not a1 or w<a1 then bp,a1=j,w end end end
return bp or c
end
function h.enter(aQ)local c=n.S(a.hero)local az=aQ>7 and h.town(c)or c
h.from=nil
if az and az~=c then
h.from=c
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=n.cityHex(az);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();n.updateRoutes()aY.onArrive(az);if a.Store.swapActiveTown then a.Store.swapActiveTown(az)end
a.log(b(false,'Court'),b(false,'Your town has no prison. A barred railway car took you to ')..n.title(n.Cities()[az])..'.')end
h.act,h.resp,h.guard,h.dig,h.total,h.served='quiet',15+L(25,(a.Under and a.Under.rank or 0)*10),50,0,aQ,0
h.terms,h.asked,h.next=h.terms+1,-99,t()+8+z(4)y.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local e=a.Politics
if e then
for c,E in pairs(e.fame)do e.fame[c]=E<0 and E or Y(E*0.45)end
if a.Mayor then a.Mayor.fall(b(false,'The sentence is in force: you are no longer mayor.'))end
end
for J,s in ipairs(aY.contacts)do s.trust=C(5,Y((s.trust or 14)*0.75))end
if h.terms<=2 then y.push(h.terms==2 and'jail_back'or'jail_first',{})else h.next=t()+3 end
end
function h.parole()local d=a.person
if h.served*2<h.total then return false,b(false,'You may ask after half of the term.')end
if t()-h.asked<14 then return false,b(false,'The board meets every two weeks.')end
return B.tx(function()h.asked=t()local bR=U(h.guard-10+d.stats[5]*2+Y(S.craftLevel(d,14)/3)-h.terms*8,3,92)if z(100)<=bR then
W.prisonDays=1
a.err=b(false,'The board agreed: you are free tomorrow.')else a.err=b(false,'The board refused. Work and good terms with the guards help.')end
return true
end)end
function h.escape()return B.tx(function()h.e=a.Escape.new();a.screen='escape';return true end)end
function h.escaped(F)local d=a.person
return B.tx(function()h.e=nil
if F then
local ao=W.prisonDays
W.prisonDays=0
local c=n.S(a.hero)or 1
W.openCase(c,b(false,'Escape'),200,L(120,ao+40),10)if a.Past then a.Past.add(b(false,'Escaped from prison. This country is now looking for you.'),true)end
a.err=b(false,'You are out. Better cross the border within ten days.')
a.screen=n.S(a.hero)and'place'or'map'else
h.dig=20;h.guard=C(0,h.guard-30)W.prisonDays=L(160,W.prisonDays+25);h.total=h.total+25;d.health=C(8,d.health-10)a.err=b(false,'Caught in the yard. Term +25 days.');a.screen='prison'
end
return true
end)end
local function as(d)if not a.jailed()then
if h.from and h.total>0 then local i=8;d.cash=d.cash+i;a.err=b(false,'You are free. This is ')..n.title(n.city(a.hero))..b(false,'; you were given $8 for the way home.');a.log(b(false,'Prison'),a.err);h.from=nil end
return
end
h.served=h.served+1
local l=h.act
local function ay(i)d.stress=U((d.stress or 0)+i,0,100)end
if l=='quiet'then ay(-4);if h.served%3==0 then h.guard=L(100,h.guard+1)end
elseif l=='work'then d.cash=d.cash+1;ay(-1);h.guard=L(100,h.guard+1);if h.served%4==0 then S.gainCraft(d,3,1)end
elseif l=='books'then ay(-3);if h.served%3==0 then S.gainCraft(d,h.served%2==0 and 14 or 13,1)end
elseif l=='gym'then ay(-2);S.heal(d,1);if h.served%4==0 then S.gainCraft(d,24,1)end;a.Odds.grow(1,3)elseif l=='gang'then
h.resp=L(100,h.resp+1);if h.served%2==0 then h.guard=C(0,h.guard-1)end
if h.served%5==0 then S.gainCraft(d,24,1)end
elseif l=='dig'then
h.dig=L(100,h.dig+4+Y(d.stats[1]/4));ay(1)if z(100)<=(h.guard<35 and 5 or 3)then
W.prisonDays=L(160,W.prisonDays+20);h.total=h.total+20;h.dig,h.guard,h.act=0,C(0,h.guard-25),'quiet'
a.log(b(false,'Prison'),b(false,'The tunnel was found. Term +20 days.'))end
end
if h.resp<12 and z(12)==1 then d.health=C(8,d.health-6);ay(6);a.log(b(false,'Prison'),b(false,'At night they took your blanket and parcel.'))end
if t()>=h.next and W.prisonDays>2 and not y.q[1]then
h.told=h.told or{}local ao={};for I,f in ipairs(a_)do if not h.told[I]then ao[#ao+1]=I end end
if#ao==0 then h.told={};for I=1,#a_ do ao[I]=I end end
local I=ao[z(#ao)];local j=a_[I]
if y.push(j,{})then h.told[I]=1;h.last=j;h.next=t()+7+z(6)end
end
end
local function a5()local d=a.person
if not a.jailed()then a.screen=n.S(a.hero)and'place'or'map';return end
if h.e then a.screen='escape';return end
local w=W.prisonDays
a.header(b(false,'Prison of ')..n.title(n.city(a.hero)),b(false,'left ')..w..b(false,' days of ')..C(h.total,w+h.served)..(h.terms>1 and b(false,' · sentence number ')..h.terms or''))
a.bar(70,b(false,'Health'),d.health,100)a.bar(102,b(false,'Stress'),d.stress or 0,100)a.bar(134,b(false,'Respect'),h.resp,100)a.bar(166,b(false,'Guards'),h.guard,100)a.bold(16,202,b(false,'How the days are spent'),448,19)
for I,l in ipairs(bF)do
local k=230+(I-1)*60
local bx=h.act==l[1]a.card(8,k,464,55,function()B.tx(function()h.act=l[1]end)end)if bx then a.box(11,k+3,458,49);a.box(12,k+4,456,47)end
a.bold(20,k+5,(bx and'● 'or'')..M(l[2])..(l[1]=='dig'and h.dig>0 and' · '..h.dig..'%'or''),440,19)
a.text(20,k+30,M(l[3]),440,16)end
a.btn(8,598,228,56,b(false,'One day'),function()a.Week.advanceTurn(1)end)a.btn(244,598,228,56,w>7 and b(false,'A week')or b(false,'Serve the rest'),function()a.Week.advanceTurn(L(7,w))end)
if h.dig>=100 then a.btn(8,660,228,56,b(false,'Escape!'),function()a.confirm(b(false,'Escape tonight?'),b(false,'If caught, 25 more days. If you get away, this country will be looking for you.'),h.escape,b(false,'Run'))end)
else a.btn(8,660,228,56,b(false,'Ask for parole'),function()local F,X=h.parole();if not F then a.err=X end end)end
a.btn(244,660,228,56,b(false,'Menu'),a.go('menu'))a.text(16,728,b(false,'Life goes on outside. A record closes the town hall'),448,17)
a.text(16,750,b(false,'and public service for three years.'),448,17)end
local function am()h.from,h.e=nil,nil;h.act,h.resp,h.guard,h.dig,h.total,h.served,h.terms,h.asked,h.next,h.last='quiet',15,50,0,0,0,0,-99,0,nil end
B.reg('prison',{reset=am,day_step=as,extra=function()return{a=h.act,r=h.resp,g=h.guard,d=h.dig,t=h.total,s=h.served,n=h.terms,k=h.asked,x=h.next,l=h.last,f=h.from,e=h.e}end,setExtra=function(q)am();h.from,h.e=q.f,q.e;h.act,h.resp,h.guard,h.dig,h.total,h.served,h.terms,h.asked,h.next,h.last=q.a or'quiet',q.r or 15,q.g or 50,q.d or 0,q.t or 0,q.s or 0,q.n or 0,q.k or-99,q.x or 0,q.l end,
screens={prison=a5},})
end
do
local a=B.V
local Y,L,C,Q,U=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,an=a.L,a.roll
local n,ah,aY,S,y,v=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local z=y.dice
local function M(p)return b(p[1],p[2])end
local function t()return a.elapsed or 0 end
local g={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=g
local aB={{'care',{false,'Hospitals'},0.24,{3,22},3,'care'},{'edu',{false,'Schools'},0.20,{1,2},2,nil},
{'safe',{false,'Police and fire'},0.18,{4,11},2,'safe'},{'clean',{false,'Water and streets'},0.16,{16,17,18},2,'clean'},{'road',{false,'Roads'},0.10,nil,1,'road'},{'social',{false,'Benefits and shelters'},0.12,{23},3,nil},
}g.LINES=aB
function g.level(c,aG)local D=g.budget[c];return D and D[aG]or 100 end
local function a7(r,N)if not N[4]or N[1]=='social'then return true end
for J,j in ipairs(N[4])do local af=r.services[j];if af and af.count>0 then return true end end
return false
end
function g.cost(c,N,aa)local r=n.Cities()[c]if not a7(r,N)then return 0 end
local ab,i=0,0
for J,j in ipairs(N[4]or{})do if r.services[j]then i=i+1;ab=ab+a.Works.loss(c,j)end end
return Q(v.potential(c)*0.92*N[3]*(aa or g.level(c,N[1]))/100*(i>0 and 1-0.8*ab/i or 1))
end
function g.spending(c)local i=0;for J,N in ipairs(aB)do i=i+g.cost(c,N)end;return i+(g.debt>0 and v.mayorCid==c and 24 or 0)end
function g.change(c,aG,w)if v.mayorCid~=c then return false end
local bE=g.level(c,aG)local aa=U(bE+w,0,150)
if aa==bE then return false end
return B.tx(function()g.budget[c]=g.budget[c]or{}g.budget[c][aG]=aa~=100 and aa or nil
if w<0 then v.changeApproval(c,-2)end
ah.refresh();a.Town.touch()if aa==0 then a.log(b(false,'Mayor'),b(false,'Funding stopped: ')..aG..'.')end
return true
end)end
function g.mood(c)local i,r=0,n.Cities()[c]for J,N in ipairs(aB)do
if a7(r,N)then i=i+N[5]*(g.level(c,N[1])-100)/100
elseif N[1]=='care'or N[1]=='edu'then i=i-0.5 end
end
return i+a.Works.mood(c)end
local function bS(r,w)
local D=g.budget[r.id or 0]if not D or r.ghost then return end
for J,N in ipairs(aB)do
local aa=D[N[1]]if aa then
local E=N[6]if E then w[E]=U((w[E]or 5)+Q((aa-100)/25*(E=='care'and 0.9 or 0.7)),0,10)end
if aa<50 and N[4]then for J,j in ipairs(N[4])do local af=r.services[j];if af then ah.setOpen(r,j,aa==0 and 0 or math.ceil(af.open/2))end end end
end
end
end
function g.deposit(c)return 50+(n.Cities()[c].class or 1)*35 end
function g.checks(c)local d=a.person
local be=a.Past and a.Past.hero(d)or 0
local av=be>0 and 35 or 45
local bT=not(d.traits and d.traits.record)or t()-(a.Past and a.Past.freed or 0)>=1095
return{{b(false,'school certificate'),(d.edu or 1)>=2},{b(false,'fame ')..v.getFame(c)..b(false,' of ')..av,v.getFame(c)>=av},{b(false,'half a year of work')..(be>0 and b(false,' (not for a war hero)')or''),be>0 or(d.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b(false,'you live in this town'),d.housing~='none'and d.homeCid==c},{b(false,'no record in the last 3 years'),bT},{b(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(false,'deposit ')..a.dollars(g.deposit(c)),d.cash>=g.deposit(c)},}end
function g.nominate(c)for J,s in ipairs(g.checks(c))do if not s[2]then return false,b(false,'Condition not met: ')..s[1]..'.'end end
if v.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if t()-v.lastRunDay<182 then return false,b(false,'Next election in ')..(182-t()+v.lastRunDay)..b(false,' days')end
return B.tx(function()local d=a.person
d.cash=d.cash-g.deposit(c)v.lastRunDay=t()g.camp={cid=c,day=t()+28,pts=0,deb=t()+12}
a.log(b(false,'Election'),b(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..ah.mayor(n.Cities()[c])..'.')return true
end)end
y.ext.appr=function(J,p)local s=v.mayorCid;if s>0 then v.changeApproval(s,p);return b(false,'Approval ')..(p>0 and'+'or'')..p..'%.'end end
y.ext.treas=function(J,p)local s=v.mayorCid;if s>0 then v.ensureCityGov(s);v.treasury[s]=v.treasury[s]+p;return b(false,'Treasury ')..(p>0 and'+$'or'-$')..math.abs(p)..'.'end end
y.ext.susp=function(J,p)g.susp=U(g.susp+p,0,100);return p>0 and b(false,'People may find out.')or nil end
y.ext.votes=function(J,p)if g.camp then g.camp.pts=g.camp.pts+p;return b(false,'Votes ')..(p>0 and'+'or'')..p..'.'end end
y.add({debate={t={false,'The debate'},x={false,'The hall is full, knitters in the front row. Your rival smiles: "And what exactly have you done for the town?" The hall turns to you.'},
o={{{false,'Quote the figures'},function(d,l)local F=z(12)<=d.stats[4];return y.fx(d,{votes=F and 8 or-3,stress=5},l)..(F and b(false,' The knitters put down their needles.')or b(false,' At the third figure somebody yawned.'))end},
{{false,'Make a joke'},function(d,l)local F=z(12)<=d.stats[5];return y.fx(d,{votes=F and 9 or-4},l)..(F and b(false,' Even your rival laughed. Then regretted it.')or b(false,' The joke was taken literally.'))end},
{{false,'Dig up his past'},{votes=4,fame=-3,stress=8},{false,'He dug up yours in reply. The hall was pleased with both.'}},{{false,'Speak of the war'},function(d,l)local al=a.Past and a.Past.hero(d)or 0;return y.fx(d,{votes=al>0 and 11 or d.vet and-5 or-6},l)..(al>0 and b(false,' The hall stood up.')or d.vet and b(false,' Nobody wants to hear about a lost war.')or b(false,' They asked where you served. It was awkward.'))end}}},
m_bribe={t={false,'An envelope'},x={false,'A contractor praises the view and forgets an envelope on the desk. Inside are $120 and an estimate for a bridge priced as two.'},
o={{{false,'Take it'},{cash=120,susp=28,treas=-70},{false,'The bridge will be built. One. Probably.'}},{{false,'Return it before witnesses'},{appr=7,stress=4},{false,'The contractor said it was photographs. The witnesses wrote that down.'}},{{false,'Hand it to the treasury'},{treas=120,appr=3,susp=4},{false,'The accountant searched for a name for it. He chose "other".'}}}},
m_nurse={t={false,'White coats'},x={false,'The nurses came to your windows without shouting, with thermos flasks. That is worse than shouting. They want a raise and a new steriliser.'},
o={{{false,'Give $60 from the treasury'},{treas=-60,appr=8},{false,'They left you a flask. The tea was excellent.'}},{{false,'Promise by spring'},{appr=-3,stress=4},{false,'They wrote your promise down. With the date.'}},{{false,'Dismiss the leaders'},{appr=-12,treas=15},{false,'A week later there was nobody to give injections.'}}}},
m_smoke={t={false,'Black snow'},x={false,'Laundry dries grey in the riverside quarter. The plant gives a third of the taxes and half of the smoke. Its director is already in the waiting room, looking at his watch.'},
o={{{false,'Make them fit filters'},{appr=9,treas=-30},{false,'The snow turned white. So did the director.'}},{{false,'Take $80 for the treasury'},{treas=80,appr=-5},{false,'It is now called an "ecology fee".'}},{{false,'Buy everyone soap'},{treas=-12,appr=-1,mood=4},{false,'The soap ran out sooner than the smoke.'}}}},
m_dogs={t={false,'The dog question'},x={false,'A pack has taken over the market. Half the town demands its removal, the other half feeds it and has named every dog.'},
o={{{false,'Build a shelter · $40'},{treas=-40,appr=6},{false,'The woman who knows them all by name was made director.'}},{{false,'Give them to households'},{appr=4,energy=-8},{false,'You took one yourself. Temporarily. She disagrees.'}},{{false,'Do nothing'},{appr=-4},{false,'The leader of the pack now greets you at the hall as an equal.'}}}},
m_press={t={false,'The journalist'},x={false,'A young reporter asks how much the new fountain cost and why it looks like your father-in-law. The pencil is ready.'},
o={{{false,'Show him all the bills'},function(d,l)return y.fx(d,g.susp>20 and{appr=-10,susp=12}or{appr=8},l)..(g.susp>20 and b(false,' He found something extra in them.')or b(false,' The article was dull and honest. People believed you.'))end},{{false,'Throw him out'},{appr=-6,stress=4},{false,'The next day the fountain was on the front page.'}},{{false,'Offer him a post'},{susp=8,treas=-15},{false,'He accepted. And began to write noticeably worse.'}}}},
m_evict={t={false,'A house to be pulled down'},x={false,'A house where an old woman lives with her geraniums must go for a new street. The plan is signed, the tractor is warming up.'},
o={{{false,'Bend the street around it'},{treas=-35,appr=8},{false,'The street came out crooked and the prettiest in town.'}},{{false,'Move her somewhere better'},{treas=-20,appr=4},{false,'The geraniums rode in the front seat.'}},{{false,'Pull it down'},{appr=-10,treas=20},{false,'The street is straight. For some reason people walk it fast.'}}}},
m_party={t={false,'A guest from the capital'},x={false,'A minister is dropping in for an hour. They say he decides who gets money. They also say he loves fishing and hates speeches.'},
o={{{false,'Take him fishing'},{treas=90,energy=-10,mood=8},{false,'He caught a boot and was happy. The money came on Friday.'}},{{false,'Show him the hospital and the potholes'},{treas=50,appr=6},{false,'He honestly fell into a pothole. It helped.'}},{{false,'A parade and speeches'},{treas=-20,appr=2},{false,'He slept with his eyes open. A man of experience.'}}}},
})local aC={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function g.fall(ap)g.camp=nil
if v.mayorCid<=0 then return end
v.mayorCid=0;v.lastRunDay=t()a.person.jobTitle=nil
v.lastActionMsg=ap
g.susp,g.took,g.terms,g.debt=0,0,0,0
a.log(b(false,'Dismissed'),ap)end
function g.onCase(bq,aQ)if g.camp then
g.camp=nil
a.log(b(false,'Election'),b(false,'You were struck off the ballot because of the criminal case.'))end
local c=v.mayorCid
if c<=0 then return end
v.changeApproval(c,-25)a.log(b(false,'Scandal'),b(false,'The papers: a case against the mayor, ')..a.lower(bq)..b(false,'. Approval -25%.'))if aQ>=21 or v.approval[c]<35 then g.fall(b(false,'The council dismissed you pending trial: ')..a.lower(bq)..'.')end
end
function g.reelect(d,c)local J,J,aM=v.ensureCityGov(c)local ab=U(Q(aM*0.82+8-g.susp/4)+z(9)-5,5,92)g.terms=g.terms+1
if g.terms>=3 then g.fall(b(false,'Three terms are the legal limit. The town thanks you.'));return end
if ab>=51 then
v.termWeeksLeft=52
a.log(b(false,'Election'),b(false,'Re-elected with ')..ab..'%.')if a.Past then a.Past.add(b(false,'Re-elected mayor: ')..ab..'%.')end
else g.fall(b(false,'The term is over and the election lost: ')..ab..'%.')end
end
local function as(d,K)local s=g.camp
if not s then return end
if t()>=s.deb and not s.done and n.S(a.hero)==s.cid then s.done=1;y.push('debate',{c=s.cid})end
if t()>=s.day then
g.camp=nil
v.campPts=s.pts
if n.S(a.hero)~=s.cid then v.lastActionMsg=b(false,'You were not in town on election day and lost.');a.log(b(false,'Election'),v.lastActionMsg)
else v.runForMayor(s.cid,true)end
v.campPts=nil
if K then K.stopReason=v.lastActionMsg end
end
end
function g.week(d,c,K)local i=g.mood(c)if v.approval[c]>65 then i=i-1 end
if n.S(a.hero)~=c then g.away=g.away+1;if g.away>=2 then i=i-4 end else g.away=0 end
if g.debt>0 then g.debt=C(0,g.debt-21)end
g.susp=C(0,g.susp-1)if g.susp>8 and z(100)<=g.susp/4 then
a.EduLaw.openCase(c,b(false,'Bribery'),120+g.took*2,45,7)if K then K.stopReason=b(false,'Auditors found traces of bribes. A trial is set.')end
g.susp=0
return 0
end
if t()>=g.next and n.S(a.hero)==c and v.mayorCid==c then
local j=aC[z(#aC)]if j~=g.last and y.push(j,{c=c})then g.last=j;g.next=t()+12+z(12)end
end
return i
end
local function bY()local c=v.mayorCid
local d=a.person
if c<=0 or n.S(a.hero)~=c then a.screen='politics';return end
local r=n.Cities()[c]local cl,aK,aM=v.ensureCityGov(c)local cg,ci,aU=v.cityBudgetNumbers(c)local function H(ak)return function()local F,X=ak();if not F then a.err=X or b(false,'Not now.')end end end
a.header(b(false,'Town Hall: ')..n.title(r),b(false,'treasury ')..a.dollars(aK)..(aU>=0 and' +'or' ')..aU..b(false,'/wk · approval ')..aM..'%')a.tabs({b(false,'Budget'),b(false,'Works'),b(false,'Affairs'),b(false,'The town')})
if a.filter==1 then
local k=206
for J,N in ipairs(aB)do
local aa,b0=g.level(c,N[1]),a7(r,N)a.bold(14,k+4,M(N[2]),226,19)if b0 then
for j=1,6 do local q=14+(j-1)*26;if aa>=j*25 then a.ink(q,k+33,22,12)else a.box(q,k+33,22,12)end end
a.text(176,k+29,aa..'%',64,18)
a.bold(240,k+16,'$'..g.cost(c,N),74,20,true)a.btn(318,k+4,74,48,'-',H(function()return g.change(c,N[1],-25)end))a.btn(398,k+4,74,48,'+',H(function()return g.change(c,N[1],25)end))else
a.text(14,k+30,b(false,'none in town, people travel'),296,16)
a.btn(318,k+4,154,48,b(false,'Build'),function()a.filter=2 end)end
a.line(14,k+57,466,k+57)k=k+61
end
a.bold(14,k+12,b(false,'Tax ')..cl..'%',226,20)a.btn(244,k+4,110,48,'-2%',H(function()return v.adjustTax(c,-2)end))a.btn(362,k+4,110,48,'+2%',H(function()return v.adjustTax(c,2)end))
k=k+60
a.text(14,k,b(false,'taxes $')..cg..b(false,' · spending $')..ci..b(false,' · result ')..(aU>=0 and'+'or'')..aU..b(false,' a week'),452,18)local bg=g.mood(c)a.wrap(b(false,'Mood from the budget: ')..(bg==0 and'0'or(bg>0 and'+'or'')..string.format('%.1f',bg))..b(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),k+26,444,22,3)
elseif a.filter==2 then
local k=206
local au,l,D=a.Town.menu(c,0,7,606)local bA=a.Town.site(c)for f=l,D do
local X=au[f]local o=X[1]local af=type(o)=='number'and(r.services[o]or r.business[o])local aO,aX=0,nil
for J,A in pairs(a.Town.own[c]or{})do if A.k=='m'and A.s==tostring(o)then if A.w then aX=L(aX or 99,A.w)else aO=aO+1 end end end
local bu=o=='park'and aO+((r.class or 1)>=2 and not(a.Works.gone[c]or{})['park:1']and 1 or 0)or C(af and af.open or 0,aO)a.bold(14,k+3,M(X[2]),300,19)a.text(14,k+28,(aX and(b(false,'building, weeks: ')..aX)or(bu>0 and b(false,'have: ')..bu or b(false,'none')))..' · '..M(X[5]),316,16)
local aR=bA and a.Works.plan(c,bA,'build',tostring(o),'city')a.btn(336,k+2,136,48,aR and a.dollars(a.Works.usual(c,aR))or b(false,'no land'),function()if aR then a.Works.tender(aR)else a.err=b(false,'There is no free land left: something must go.')end
end)a.line(14,k+53,466,k+53)k=k+56
end
a.btn(8,664,228,56,b(false,'Plan: raze, repair'),function()a.Town.show(c)end)a.btn(244,664,228,56,b(false,'All buildings'),function()a.Town.cid=c;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b(false,'Approval'),aM,100)a.text(16,246,b(false,'Weeks to the election: ')..v.termWeeksLeft..b(false,' · salary $')..v.mayorSalary()..b(false,'/wk · term ')..(g.terms+1)..b(false,' of 3'),448,17)
local k=276
local function D(b8,ak)a.btn(8,k,464,54,b8,ak);k=k+60 end
D(b(false,'Receive citizens · 3 h · approval +4'),H(function()if t()-g.meet<7 then return false,b(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return B.tx(function()g.meet=t();v.changeApproval(c,4);S.gainCraft(d,16,2);d.stress=L(100,(d.stress or 0)+5);a.err=b(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))D(b(false,'Ask the capital for money · 2 h'),H(function()if t()-g.grant<90 then return false,b(false,'Once in three months. Wait ')..(90-t()+g.grant)..b(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return B.tx(function()g.grant=t()local F=z(100)<=35+Y(S.craftLevel(d,16)/2)+d.stats[5]*2
local i=120+(r.class or 1)*110
if F then v.treasury[c]=aK+i;a.err=b(false,'The capital gave ')..a.dollars(i)..'.'else a.err=b(false,'The capital replied: "Hold on."')end
return true
end)end))D(g.debt>0 and b(false,'Town loan: left ')..a.dollars(g.debt)or b(false,'Take a town loan of $600'),H(function()if g.debt>0 then return false,b(false,'Repaid at $24 a week.')end
return B.tx(function()g.debt=690;v.treasury[c]=aK+600;a.err=b(false,'The treasury is refilled. Repay $24 a week.');return true end)end))D(b(false,'Take $60 from the treasury for yourself'),function()
a.confirm(b(false,'Dip into the treasury?'),b(false,'The money is yours, but auditors may find the trail. Then a trial, dismissal and up to a month and a half in jail.'),H(function()
if aK<60 then return false,b(false,'The treasury is empty.')end
return B.tx(function()v.treasury[c]=aK-60;d.cash=d.cash+60;g.took=g.took+60;g.susp=L(100,g.susp+22);a.err=b(false,'Nobody noticed. It seems.');return true end)
end),b(false,'Take'))end)D(b(false,'Resign'),function()a.confirm(b(false,'Resign as mayor?'),b(false,'No election for half a year.'),function()B.tx(function()g.fall(b(false,'You resigned of your own accord.'))end);a.screen='politics'end,b(false,'Resign'))
end)if v.lastActionMsg then k=a.wrap(v.lastActionMsg,k+6,444,22,3)end
a.wrap(b(false,'Below 22% approval or -$300 the council removes you. Two weeks out of town cost votes too.'),C(k+6,660),444,21,3)
else
local w=r.d
local k=212
local function aW(i,p)a.bold(16,k,i,170,19);for j=1,10 do local q=190+(j-1)*22;if j<=p then a.ink(q,k+4,18,14)else a.box(q,k+4,18,14)end end;a.bold(416,k,tostring(p),50,20,true);k=k+36 end
aW(b(false,'Health care'),w.care);aW(b(false,'Cleanliness'),w.clean);aW(b(false,'Safety'),w.safe);aW(b(false,'Roads'),w.road)
k=k+6
local function aI(l,D)a.text(16,k,l,270,18);a.bold(280,k,tostring(D),186,19,true);k=k+30 end
aI(b(false,'People'),a.num(w.pop));aI(b(false,'Looking for work'),a.num(w.seek));aI(b(false,'Poor'),a.num(w.poor));aI(b(false,'Firms'),a.num(r.firms))
aI(b(false,'Born and died a year'),a.num(w.births)..' / '..a.num(w.deaths))local G,R=a.Past.ruinText(c)if G then k=a.wrap(b(false,'The town is recovering: ')..G..'.',k+4,444,22,2)end
a.btn(8,648,228,60,b(false,'Town plan'),function()a.Town.show(c)end)
a.btn(244,648,228,60,b(false,'All figures'),function()a.Town.cid=c;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function am()g.budget,g.camp,g.susp,g.took,g.terms,g.next,g.meet,g.grant,g.debt,g.away,g.last={},nil,0,0,0,0,-99,-99,0,0,nil end
B.reg('mayor',{reset=am,day_step=as,city_mod=bS,extra=function()return{b=g.budget,c=g.camp,s=g.susp,t=g.took,n=g.terms,x=g.next,m=g.meet,g=g.grant,d=g.debt,a=g.away,l=g.last}end,setExtra=function(q)am()g.budget,g.camp,g.susp,g.took,g.terms,g.next,g.meet,g.grant,g.debt,g.away,g.last=q.b or{},q.c,q.s or 0,q.t or 0,q.n or 0,q.x or 0,q.m or-99,q.g or-99,q.d or 0,q.a or 0,q.l
if next(g.budget)and#n.Cities()>0 then ah.refresh()end
end,deal_cards=function(ai)if g.camp then ai[#ai+1]={b(false,'Mayoral election in ')..C(0,g.camp.day-t())..b(false,' days · for you ')..v.pollSupport(g.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=bY},})
end
do
local a=B.V
local Y,L,C,Q,U=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,an=a.L,a.roll
local n,ah,bH,P,aw,v,g,ad,y=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function M(p)return b(p[1],p[2])end
local function t()return a.elapsed or 0 end
local z=y.dice
local e={}a.Power=e
local function am()e.st,e.dirt,e.honor,e.next,e.know,e.fell,e.no,e.app,e.perm,e.deny,e.trail,e.deal,e.pick,e.ch,e.sack,e.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
am()function e.epoch(c)return c and e.fell[c]or 0 end
function e.law(c)return an(n.Cities()[c].country or 1,971,10)end
function e.takes(c)local r=n.Cities()[c]if not r or r.ghost or v.mayorCid==c then return false end
local aH,aJ=e.law(c),r.d and r.d.safe or 5
if aH>=8 or aJ>=9 then return false end
return an(c*61+e.epoch(c),972,60)+(8-aH)*5+(8-aJ)*3>=44
end
local bI={{false,'weak'},{false,'so-so'},{false,'strict'}}function e.lawWord(c)local i=e.law(c);return M(bI[i<=3 and 1 or i<=7 and 2 or 3])end
local function by(c,bO)local i=5+e.law(c)*3+(n.Cities()[c].d.safe or 5);return U(bO and Y(i/2)or i,3,45)end
e.risk=by
local function ce(c,I)local cb=aw.razeMan(P.plan(c)[I])return Q((n.Cities()[c].class or 1)*18+cb*2*aw.wage(c)*0.35+aw.anger(c,I)*7)
end
function e.price(c,f)local r=n.Cities()[c]local s=r.class or 1
local i=f.k=='chief'and 30+s*25 or f.k=='roof'and 40+s*40 or f.k=='plot'and ce(c,f.i)or f.k=='case'and Q(a.EduLaw.legalCase.fine*0.8+a.EduLaw.legalCase.prisonDays*6+40)or(30+(r.class or 1)*30)*(f.f==4 and 2 or 1)+C(0,60-e.chance(c,f.f,f.b,f.d))*2
return C(20,Q(i/5)*5)end
function e.take(c,I,cc)local A=P.plan(c)[I]local G={k='lot',c=cc}if A.t=='obj'then G.b,G.bk='bld',A.k
elseif A.t=='park'or A.t=='church'or A.t=='bank'or A.t=='club'then G.b,G.bk='bld',A.t
elseif A.t=='own'and A.o.k=='m'then G.b,G.bk='bld',tonumber(A.o.s)or A.o.s
elseif A.t=='own'and A.o.k=='clear'then G.b=nil
elseif A.t=='free'then G.b=nil
elseif P.LAND[A.t]then G.b=A.t
else return false end
aw.drop(c,A)P.own[c]=P.own[c]or{}P.own[c][I]=G
P.touch();ah.refresh()return true
end
function e.forSale(A)
return A.t=='obj'and ah.private(A.k)end
function e.unseat(c)e.fell[c]=(e.fell[c]or 0)+1;e.no[c]=nil;if e.app and e.app.c==c then e.app=nil end end
function e.canAsk(c,I)local A=P.plan(c)[I]if v.mayorCid==c then return false end
return A.t=='obj'and not(A.k>=5 and A.k<=8 or A.k==14)or A.t=='park'or A.t=='church'or A.t=='own'and A.o.k=='m'and not A.o.w
end
function e.buyPrice(c,I)local A=P.plan(c)[I]local r=n.Cities()[c]local b9=(bH.homePrice(r)or 400)*0.06*a.Ward.land(c,I)local af,bU=P.grade(c,A.k,A.u)local bP=(A.k==13 and 1500 or A.k==21 and 4200 or 420)*(bU and 0.4 or 0.6+af*0.05)
return Q((b9+bP)/5)*5
end
function e.buy(c,I)local A,d=P.plan(c)[I],a.person
if not e.forSale(A)then return false,b(false,'This building is not for sale.')end
local i=e.buyPrice(c,I)if d.cash<i then return false,b(false,'You are short of ')..a.dollars(i-d.cash)..'.'end
return B.tx(function()d.cash=d.cash-i
a.log(b(false,'Land'),b(false,'Bought together with the plot: ')..ah.placeName(A.k)..', '..a.dollars(i)..'.')return e.take(c,I,i)end)end
function e.shut(c,I)local A=P.plan(c)[I]
local f=A.t=='own'and A.o
if not f or f.k~='firm'then return false end
local E,i=aw.firm(f.f)if not E then return false end
return B.tx(function()if(E.acqK or 0)>0 then aw.drop(c,{t='obj',k=E.acqK,u=E.acqU})end
local ch=ad.retail(E)ad.closeAndSellFirm(i)
P.own[c][I]={k='lot',b='bld',bk=ch and 19 or 13,c=P.landPrice(c,I)or 20}for u,x in pairs(P.own[c])do if x.f==E.id and x.k~='lot'then P.own[c][u]={k='lot',b='bld',bk=13,c=20}end end
P.touch()return true
end)end
local function bd(i)return i<=50 and 1 or i<=80 and 1.8 or 4 end
function e.chiefEra(c)return Y((a.year+an(c,975,4))/4)*100+e.epoch(c)*10+(e.sack[c]or 0)%10 end
function e.chief(c)return ah.mayor({originId=c*23+e.chiefEra(c)%9973})end
function e.chiefTakes(c)local r=n.Cities()[c]if not r or r.ghost then return false end
local aH,aJ=e.law(c),r.d and r.d.safe or 5
if aH>=9 or aJ>=10 then return false end
return an(c*67+e.chiefEra(c),976,60)+(8-aH)*4+(8-aJ)*3>=36
end
function e.knownChief(c)local s=e.ch[c];if s and s.e==e.chiefEra(c)and s.k then return s.k==1 end end
function e.chiefFee(c)return Q((4+(n.Cities()[c].class or 1)*4)*bd(an(c*71+e.chiefEra(c),977,100)))end
function e.paid(c)return a.Street and a.Street.get().cop[c]and true or false end
function e.roofed(c)local G=e.roof[c];if G and G.e==e.epoch(c)and G.t>t()then return G.t-t()end end
local function V(f)return f.k=='chief'end
local function bB(c,f)if V(f)then return e.chiefTakes(c)end;return e.takes(c)end
local function b7(c,f)if V(f)then return e.knownChief(c)end;return e.known(c)end
local function aS(c,f,p)
if V(f)then e.ch[c]={e=e.chiefEra(c),k=p,no=e.ch[c]and e.ch[c].no}else e.know[c]={e.epoch(c),p}end
end
local function ax(c,f)if V(f)then return e.chief(c)end;return ah.mayor(n.Cities()[c])end
local function bW(c,f)if V(f)then local s=e.ch[c];return s and s.e==e.chiefEra(c)and s.no or-999 end;return e.no[c]or-999 end
local function bz(c,f)if V(f)then local s=e.ch[c]or{};e.ch[c]={e=e.chiefEra(c),k=s.e==e.chiefEra(c)and s.k or nil,no=t()}else e.no[c]=t()end
end
function e.need(c,f)local af=V(f)and bd(an(c*71+e.chiefEra(c),977,100))or bd(an(c*59+e.epoch(c),974,100))
return C(20,Q(e.price(c,f)*af/5)*5)end
local function b1(c,f,i)return U(Q(by(c)*e.need(c,f)/C(1,i)),3,45)end
function e.offer(c,f,i)local d=a.person
if d.cash<i then return false,b(false,'You are short of ')..a.dollars(i-d.cash)..'.'end
if t()-bW(c,f)<60 then return false,b(false,'You have been shown the door. Wait a couple of months.')end
if(f.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return B.tx(function()local aq,av=ax(c,f),e.need(c,f)
f.n=(f.n or 0)+1
if not bB(c,f)then
aS(c,f,0);bz(c,f)v.addFame(c,-5)if z(100)<=20+e.law(c)*5 then
a.EduLaw.openCase(c,b(false,'Attempted bribery'),Q(L(i,400)/2),15,7)e.msg=V(f)and aq..b(false,' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
or aq..b(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else e.msg=aq..b(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
a.log(V(f)and b(false,'Police')or b(false,'Town Hall'),b(false,'The bribe was refused.'))return true
end
if i<av then
aS(c,f,1)if f.n>=4 or i<av*0.2 and f.n>=2 then
bz(c,f)e.msg=aq..b(false,' stands up: "We are wasting public time." Better stay away for a couple of months.')
else
f.say=i<av*0.35 and b(false,'"Is this for tea? I do not drink tea." The sum offended him.')or i<av*0.7 and b(false,'"I am hard of hearing. Speak louder, much louder."')
or b(false,'"I almost heard you. Just a little louder."')end
return true
end
d.cash=d.cash-i
aS(c,f,1)if f.k=='plot'then e.take(c,f.i,i)elseif f.k=='permit'then e.perm[e.key(c,f.f,f.b)]={t=t()+180,d=f.d};if e.app and e.app.c==c then e.app=nil end
elseif f.k=='case'then a.EduLaw.legalCase=nil
elseif f.k=='roof'then e.roof[c]={e=e.epoch(c),t=t()+180}elseif V(f)then local ac=a.Street.get();ac.cop[c]=e.chiefEra(c);local bv=n.Cities()[c].country;ac.heat[bv]=C(0,(ac.heat[bv]or 0)-20)end
e.trail[#e.trail+1]={c=c,s=i,r=b1(c,f,i),w=12,h=V(f)and 1 or nil}e.msg=aq..(f.k=='plot'and b(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or f.k=='permit'and b(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or f.k=='roof'and b(false,' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
or V(f)and b(false,' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ')..a.dollars(e.chiefFee(c))..'.'
or b(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))a.log(V(f)and b(false,'Police')or b(false,'Town Hall'),(V(f)and b(false,'You came to terms with the police chief: ')or b(false,'You came to terms with the mayor: '))..a.dollars(i)..'.')
return true
end)end
function e.ask(c,f)local d=a.person
if d.cash<5 then return false,b(false,'You need $5 for drinks.')end
if not a.Week.spend(120)then return false,a.err end
return B.tx(function()d.cash=d.cash-5
aS(c,f or{},bB(c,f or{})and 1 or 0)
return true
end)end
function e.known(c)local j=e.know[c];if j and j[1]==e.epoch(c)then return j[2]==1 end end
function e.go(f)e.deal=f;e.msg=nil;a.screen='bribe'end
local function bX()local c,f,d=n.S(a.hero),e.deal,a.person
if not c or not f or v.mayorCid==c and not V(f)or f.k=='case'and not a.EduLaw.legalCase and not e.msg then a.screen=c and'place'or'map';return end
local r=n.Cities()[c]local aN=f.back or f.k=='plot'and'town'or f.k=='permit'and'permit'or'place'a.header(b(false,'A talk without witnesses'),n.title(r))local aq,j=ax(c,f),b7(c,f)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=aq,cid=c,craftId=V(f)and 24 or 16,slot=V(f)and 71 or 70},nil)
a.bold(136,78,(V(f)and b(false,'Police chief ')or b(false,'Mayor '))..aq,334,20)a.text(136,108,j==nil and b(false,'Takes money or not: unknown')or j and b(false,'They say: takes. And is building a villa')or b(false,'They say: honest. A pity'),334,17)
a.text(136,134,b(false,'Order in the country: ')..e.lawWord(c),334,17)a.text(136,160,b(false,'In the town ')..r.d.safe..'/10 · '..b(false,'you have ')..a.dollars(d.cash),334,17)if e.msg then
local k=a.wrap(e.msg,216,444,27)
a.btn(8,C(380,k+24),464,68,b(false,'Go on'),function()e.msg,e.deal=nil,nil;a.screen=f.k=='permit'and not f.back and'business'or aN end)a.bottom(function()e.msg,e.deal=nil,nil;a.screen=aN end)return
end
if V(f)and e.paid(c)then
a.wrap(b(false,'"All quiet, the town is asleep. And you go along." Every week it costs ')..a.dollars(e.chiefFee(c))..'.',216,444,27)
a.btn(8,400,464,62,b(false,'Stop paying'),function()B.tx(function()a.Street.get().cop[c]=nil;return true end)end)a.bottom(a.go(aN));return
end
local bk=f.k=='plot'and b(false,'You need the whole plot, to be cleared: ')..P.nameOf(c,f.i)or f.k=='case'and b(false,'You need the case closed: ')..a.lower(a.EduLaw.legalCase.charge)
or f.k=='permit'and b(false,'You need a permit: ')..e.title(f.f,f.b)or f.k=='roof'and(e.roofed(c)and b(false,'Already covers you, days left: ')..e.roofed(c)..b(false,'. You may extend it')or b(false,'Let him not notice your illegal business for half a year'))
or b(false,'Let the police look the other way: fewer raids, less searching')local k=a.wrap(f.say or bk..'.',208,444,24,3)local l,D=a.Odds.guess(e.need(c,f),c*83+(V(f)and 1 or 2))
k=a.wrap(l and j~=false and b(false,'You would say such a person wants ')..a.dollars(l)..b(false,' to ')..a.dollars(D)..'.'or b(false,'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'),C(k+4,262),444,21,2)
local function H(ak)return function()local F,X=ak();if not F then a.err=X or b(false,'Not now.')end end end
k=C(k+6,312)if j==nil then a.btn(8,k,464,52,b(false,'Ask around first · 2 h, $5'),H(function()return e.ask(c,f)end))end
f.sum=U(f.sum or 50,5,C(5,d.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(f.sum),448,30,true)local cm=d.cash>=15000 and 100 or d.cash>=1500 and 10 or 5
for u=0,2 do local i=cm*({1,5,20})[u+1]a.btn(8+u*156,428,152,50,'+'..i,function()f.sum=f.sum+i end)
a.btn(8+u*156,482,152,50,'-'..i,function()f.sum=C(5,f.sum-i)end)end
a.btn(8,540,464,64,b(false,'Put into the envelope ')..a.dollars(f.sum),function()if(f.n or 0)>0 then H(function()return e.offer(c,f,f.sum)end)();return end
a.confirm(b(false,'Offer a bribe?'),a.dollars(f.sum)..b(false,'. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'),H(function()return e.offer(c,f,f.sum)end),b(false,'Offer'))
end)a.wrap(b(false,'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'),612,444,21,4)
a.bottom(a.go(aN))end
local bK={3,1,1,1,2}function e.key(c,E,D)return c..':'..E..':'..D end
function e.needs(E)return E==3 or E==4 or E==5 end
function e.title(E,D)return a.lower(b(ad.FORMATS[E][2],ad.FORMATS[E][3]))..', '..a.lower(ad.branchName(D))end
function e.granted(c,E,D)local q=e.perm[e.key(c,E,D)];return q and q.t>t()and q or nil end
function e.chance(c,E,D,w,a3)local r=n.Cities()[c]local s,i=r.class or 1,P.districts(r)local aD,bt=w==1 and i>1,w==i and i>1 or i==1
local aE=r.d or{}local cf=(aE.poor or 0)/C(1,aE.pop or 1)
local b6=(aE.seek or 0)/C(1,(aE.seek or 0)+(aE.work or 0))local R={}local function T(p,bj,a6)p=Q(p);if p~=0 then R[#R+1]={p,bj,a6}end;return p end
local o=62
o=o+T(-bK[D]*(E==3 and 6 or 11)*(aD and 1.7 or bt and 0.6 or 1)*(a3 and 0.4 or 1),'дым и грохот','smoke and noise')
o=o+T(-(s-1)*(aD and 13 or bt and 2 or 6),aD and'центр богатого города'or'город небедный',aD and'the centre of a rich town'or'the town is not poor')o=o+T(L(26,cf*45),'городу нужны деньги','the town needs money')o=o+T(L(24,b6*170),'людям нужна работа','people need jobs')
local bi=a.Ward.info(c,w).wealth
if i>1 then o=o+T((5-bi)*2,bi>5 and'район богатый'or'район бедный',bi>5 and'a rich district'or'a poor district')end
if aD and s>=2 then o=o+T(-10,'жители центра напишут жалобу','the centre will complain')end
o=o+T(L(8,v.getFame(c)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then o=o+T(-12,'у вас судимость','you have a record')end
table.sort(R,function(q,k)return math.abs(q[1])>math.abs(k[1])end)return U(o,2,97),R
end
function e.fee(c)return 8+(n.Cities()[c].class or 1)*8 end
function e.filterCost(E)return Q(ad.FORMATS[E][4]*0.22)end
function e.file(c,E,D,w,a3)local d,i=a.person,e.fee(c)if e.app then return false,b(false,'One paper is already being considered.')end
local j=e.key(c,E,D)if(e.deny[j..':'..w]or 0)>t()then return false,b(false,'Refused here. Again in ')..(e.deny[j..':'..w]-t())..b(false,' days, or another district.')end
if d.cash<i then return false,b(false,'You need ')..a.dollars(i)..'.'end
if not a.Week.spend(60)then return false,a.err end
return B.tx(function()d.cash=d.cash-i
e.app={c=c,f=E,b=D,d=w,k=a3 and 1 or nil,t=t()+6+z(9)}a.log(b(false,'Papers'),b(false,'Application filed: ')..e.title(E,D)..'.')return true
end)end
function e.answer()local l=e.app
if not l then return end
e.app=nil
local j=e.key(l.c,l.f,l.b)local s,R=e.chance(l.c,l.f,l.b,l.d,l.k)local o
if z(100)<=s then e.perm[j]={t=t()+180,d=l.d,k=l.k};o=b(false,'Permit granted: ')..e.title(l.f,l.b)..b(false,'. Valid for half a year.')
else
e.deny[j..':'..l.d]=t()+60
local G;for J,q in ipairs(R)do if q[1]<0 then G=b(q[2],q[3]);break end end
o=b(false,'Refused: ')..e.title(l.f,l.b)..(G and b(false,'. Reason: ')..G or'')..'.'end
a.log(b(false,'Papers'),o)return o
end
function e.sign(c,E,D,w)
local s=e.chance(c,E,D,w)return B.tx(function()e.perm[e.key(c,E,D)]={t=t()+180,d=w}local i=4+Y(C(0,70-s)/6)v.changeApproval(c,-i);g.susp=L(100,g.susp+12)a.err=b(false,'Signed. The town noticed: approval -')..i..'%.'
return true
end)end
function e.settle(E,q)local r=n.Cities()[E.cid]local w=U(q and q.d or 1,1,P.districts(r))local cd=P.plan(E.cid)local o=an(E.cid*7+E.id,973,36)for J,bk in ipairs({'free','field','wood','ruin','house'})do
for u=0,35 do
local I=(w-1)*36+(o+u-1)%36+1
if cd[I].t==bk then P.own[E.cid]=P.own[E.cid]or{};P.own[E.cid][I]={k='firm',f=E.id};P.touch();return I end
end
end
end
function e.open(c,E,D)local q=e.granted(c,E,D)if not q then return false,b(false,'A town permit is needed.')end
local a8=q.k and e.filterCost(E)or 0
if a.person.cash<ad.FORMATS[E][4]+80+a8 then return false,b(false,'You need ')..a.dollars(ad.FORMATS[E][4]+80+a8)..'.'end
local F,x=ad.openNew(c,E,80,nil,false,D)if not F then return false,x end
a.person.cash=a.person.cash-a8
e.perm[e.key(c,E,D)]=nil
e.settle(ad.firms[#ad.firms],q)return true
end
local function bZ()local c,f=n.S(a.hero),e.pick
local r=c and n.Cities()[c]if not r or r.ghost or not f then a.screen='business';return end
local i=P.districts(r)f.d=U(f.d or i,1,i)
local ar=ad.chosenBranch or 1
a.header(b(false,'A permit for production'),e.title(f.f,ar))local l=e.app
if l then
a.wrap(b(false,'The committee is considering: ')..e.title(l.f,l.b)..', '..n.title(n.Cities()[l.c])..b(false,'. The answer in days: ')..C(1,l.t-t())..'.',90,444,28)
if l.c==c and v.mayorCid~=c then a.btn(8,230,464,62,b(false,'Talk to the mayor'),function()e.go({k='permit',f=l.f,b=l.b,d=l.d})end)end
a.btn(8,304,464,62,b(false,'Withdraw the application'),function()B.tx(function()e.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local q=e.granted(c,f.f,ar)if q then
a.wrap(b(false,'The permit is here: ')..a.Ward.name(c,q.d or 1)..b(false,', days left ')..q.t-t()..b(false,'. The business will open in this district, the plot is set aside.')..(q.k and b(false,' The paper demands filters: another ')..a.dollars(e.filterCost(f.f))..'.'or''),90,444,27)
a.btn(8,260,464,70,b(false,'Open · ')..a.dollars(ad.FORMATS[f.f][4]+80+(q.k and e.filterCost(f.f)or 0)),function()local F,X=e.open(c,f.f,ar)if F then a.screen='business';a.filter=1;a.navFilter=true else a.err=X end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b(false,'Where to put it'),448,20)local T=Y(464/i)for j=1,i do
a.btn(8+(j-1)*T,102,T-4,54,i==1 and b(false,'By the village')or a.Ward.name(c,j),function()f.d=j end)if j==f.d then a.ink(14+(j-1)*T,148,T-16,5)end
end
a.btn(8,166,464,54,(f.k and'● 'or'○ ')..b(false,'Fit filters · ')..a.dollars(e.filterCost(f.f)),function()f.k=not f.k end)
local s,R=e.chance(c,f.f,ar,f.d,f.k)a.bar(236,b(false,'Chance'),s,100)local k=280
for j=1,L(5,#R)do a.bold(16,k,(R[j][1]>0 and'+'or'')..R[j][1],60,19);a.text(80,k,b(R[j][2],R[j][3]),384,19);k=k+28 end
k=432
local function H(ak)return function()local F,X=ak();if not F then a.err=X or b(false,'Not now.')end end end
a.btn(8,k,464,62,b(false,'File the application · 1 h, ')..a.dollars(e.fee(c)),H(function()return e.file(c,f.f,ar,f.d,f.k)end))if v.mayorCid==c then
a.btn(8,k+72,464,62,b(false,'Sign it yourself'),function()
a.confirm(b(false,'Sign it yourself?'),b(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()e.sign(c,f.f,ar,f.d)end,b(false,'Sign'))
end)else a.btn(8,k+72,464,62,b(false,'Talk to the mayor'),function()e.go({k='permit',f=f.f,b=ar,d=f.d})end)end
a.wrap(b(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),k+148,444,23,4)
a.bottom(a.go('business'))end
function e.clerk()local u=a.Jobs and a.Jobs.current;return u and u.craftId==16 and u or nil end
function e.office()return v.mayorCid>0 and'mayor'or e.clerk()and'clerk'or nil end
function e.dirty()return e.st=='take'end
local function bo(p)if v.mayorCid>0 then g.susp=U(g.susp+p,0,100)else e.dirt=U(e.dirt+p,0,100)end end
y.ext.dirt=function(J,p)bo(p);return p>0 and b(false,'People may find out.')or nil end
y.ext.honor=function(J,p)e.honor=e.honor+p end
y.ext.pay=function(J,p)local u=e.clerk();if u then u.weeklyPay=Q(u.weeklyPay*(1+p/100));return b(false,'Pay +')..p..'%.'end end
y.add({g_permit={t={false,'A queue in the corridor'},x={false,'A sawmill owner has waited three weeks for a paper. Today he brought a cake. The cake is heavy and rustles.'},
o={{{false,'Take the cake'},{cash=45,dirt=14,honor=-3},{false,'The paper was found at once. There was no cream in the cake at all.'}},{{false,'Give him the paper, no cake'},{fame=3,honor=2,energy=-5},{false,'He was so confused that he ate the cake himself, on the stairs.'}},
{{false,'Let him wait like everybody'},{honor=1,stress=2},{false,'The paper came out in a week. By then the cake had gone to another department.'}}}},g_land={t={false,'The red folder'},x={false,'A developer asks you to call a garden waste ground. One dot on the map will do. There are $90 in the folder.'},
o={{{false,'Put the dot'},{cash=90,dirt=24,fame=-3,honor=-4},{false,'In spring the benches were taken away. The old man with the newspaper now stands.'}},{{false,'Put it before a public meeting'},{fame=6,honor=3,stress=6},{false,'Everybody came, even the pigeons. The garden stayed a garden.'}}}},
g_nephew={t={false,'The nephew'},x={false,'Your superior asks you to hire his nephew. The nephew can whistle and hides nothing else.'},o={{{false,'Hire him'},{dirt=6,pay=4,stress=3},{false,'He whistles in the archive. The acoustics are splendid, he says.'}},
{{false,'Hold a fair exam'},{honor=2,fame=2,stress=5},{false,'A girl from Riverside won. The nephew whistled after her, but with respect.'}}}},g_folder={t={false,'Somebody else\'s desk'},x={false,'Looking for paper clips you found a list in your colleague\'s desk: names, sums, dates. Yours is there too, marked "does not take yet".'},
o={{{false,'Take it to the prosecutor'},function(d,l)e.honor=e.honor+4;local s=l.c or n.S(a.hero);if s and v.mayorCid~=s and e.takes(s)and z(2)==1 then e.ousted(s);return b(false,'They pulled a thread and out came the mayor. The town has a new one. ')..y.fx(d,{fame=10,stress=10},l)end;return y.fx(d,{fame=6,stress=10},l)end,{false,'Your colleague now sits in another room. It has bars.'}},
{{false,'Ask for a share'},{cash=70,dirt=20,honor=-4},{false,'The mark against your name was corrected. Lovely handwriting.'}},{{false,'Put it back'},{stress=7},{false,'You never found the paper clips.'}}}},
g_black={t={false,'A letter without a signature'},x={false,'"We know all about your money. $80 in the hollow tree by the pond, or others will know too." The typewriter has no letter Y.'},
o={{{false,'Put the money in the tree'},{cash=-80,stress=6},{false,'The next day there was a receipt in the hollow. Decent people.'}},{{false,'Do not pay'},{dirt=15,stress=10},{false,'The letter went higher. They are still reading it.'}},
{{false,'Confess and return some of it'},function(d,l)if d.cash<120 then a.err=b(false,'You need $120.');return false end;bo(-60);e.honor=0;return y.fx(d,{cash=-120,fame=-6,stress=-8},l)end,{false,'You were scolded before everybody and forgiven. Sleep came easier.'}}}},
g_pie={t={false,'A pie on the windowsill'},x={false,'Somebody left a pie with a note: "You are the first who did not take." The whole street signed it.'},
o={{{false,'Share it with the office'},{mood=12,stress=-8,fame=4},{false,'Cabbage pie. The office fell silent for the first time in a year.'}},{{false,'Return it: gifts are forbidden'},{honor=3,fame=2,mood=-4},{false,'The street was offended, then respected you even more.'}}}},
})local aC={'g_permit','g_land','g_nephew','g_folder'}function e.ousted(c)e.fell[c]=e.epoch(c)+1
a.log(b(false,'Scandal'),b(false,'The mayor was dismissed for bribery: ')..n.title(n.Cities()[c])..b(false,'. The new mayor: ')..ah.mayor(n.Cities()[c])..'.')
end
local bm={{'honest',{false,'Honestly'},{false,'No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'}},
{'mid',{false,'As it goes'},{false,'You do not ask, but decide every time anew.'}},{'take',{false,'I take'},{false,'Money comes in every week, but so does the risk of audit, trial and dismissal. A mayor may even seize a private building.'}},
}function e.income(c)local s,u=n.Cities()[c].class or 1,e.clerk();return v.mayorCid==c and 20+s*15 or 4+s*3+(u and u.tier or 1)*4 end
local function b_()local A=e.office()if not A then a.screen='deals';return end
local c=A=='mayor'and v.mayorCid or e.clerk().cid
a.header(b(false,'How you serve'),A=='mayor'and b(false,'you are the mayor')or e.clerk().posTitle)local k=78
for J,o in ipairs(bm)do
a.card(8,k,464,124,function()B.tx(function()e.st=o[1];return true end)end)if e.st==o[1]then a.box(11,k+3,458,118)end
a.bold(20,k+10,(e.st==o[1]and'● 'or'○ ')..M(o[2])..(o[1]=='take'and' · +'..a.dollars(e.income(c))..b(false,'/wk')or''),430,21)a.wrap(M(o[3]),k+42,432,23,3)k=k+134
end
local w=A=='mayor'and g.susp or e.dirt
a.bar(k+6,b(false,'Traces'),w,100)a.wrap((e.st=='honest'and A=='clerk'and b(false,'Weeks to the rise: ')..C(1,12-e.honor)..'. 'or'')
..b(false,'Order in the country: ')..e.lawWord(c)..b(false,'. The stricter it is, the sooner traces are found.'),k+46,444,24,3)a.bottom(a.go('deals'))end
local function aL(d,K)local function _(o)if K and not K.stopReason then K.stopReason=o end end
for j=#e.trail,1,-1 do
local D=e.trail[j]D.w=D.w-1
if z(1000)<=D.r*10/12 then
table.remove(e.trail,j)if D.h then e.sack[D.c]=(e.sack[D.c]or 0)+1;a.Street.get().cop[D.c]=nil;a.log(b(false,'Scandal'),b(false,'The police chief was dismissed for bribery: ')..n.title(n.Cities()[D.c])..'.')
elseif v.mayorCid~=D.c then e.ousted(D.c)end
a.EduLaw.openCase(D.c,b(false,'Bribery'),D.s,20,7)_(D.h and b(false,'The bribe came to light: the police chief is out and you face a trial.')or b(false,'The bribe came to light: the mayor is out and you face a trial.'))
elseif D.w<=0 then table.remove(e.trail,j)end
end
local a4=a.Street.get().cop
for s,x in pairs(a4)do
local bw=e.chiefEra(s)if x==true then a4[s]=bw elseif x~=bw then a4[s]=nil;a.log(b(false,'Police'),n.title(n.Cities()[s])..b(false,': a new police chief, ')..e.chief(s)..b(false,', who knows nothing of the old envelopes.'))end
end
for s,G in pairs(e.roof)do if G.t<=t()or G.e~=e.epoch(s)then e.roof[s]=nil end end
for j,q in pairs(e.perm)do if q.t<=t()then e.perm[j]=nil end end
for j,w in pairs(e.deny)do if w<=t()then e.deny[j]=nil end end
local A=e.office()if not A then e.dirt=C(0,e.dirt-1);e.honor=0;return end
local c=A=='mayor'and v.mayorCid or e.clerk().cid
local ck=0.5+e.law(c)/10
if e.st=='take'then
local i=e.income(c)d.cash=d.cash+i;if K then K.earned=(K.earned or 0)+i end
e.honor=0
if A=='mayor'then g.susp,g.took=L(100,g.susp+3),g.took+i else e.dirt=L(100,e.dirt+3)end
elseif e.st=='honest'then
e.honor=e.honor+1
if A=='mayor'then g.susp=C(0,g.susp-1);if e.honor%2==0 then v.changeApproval(c,1)end
else
e.dirt=C(0,e.dirt-2)if e.honor>=12 then
e.honor=0;local u=e.clerk();u.weeklyPay=Q(u.weeklyPay*1.06);v.addFame(c,4)
a.log(b(false,'Service'),b(false,'A rise for honest service: ')..a.dollars(u.weeklyPay)..b(false,' a week.'))end
end
else e.dirt=C(0,e.dirt-1)end
if A=='clerk'and e.dirt>8 and z(1000)<=e.dirt*2.2*ck then
a.EduLaw.openCase(c,b(false,'Bribery'),60+e.dirt*2,30,7)a.Jobs.quit();e.dirt=0
_(b(false,'An inspection found traces of bribes: you are dismissed and face a trial.'))return
end
if t()>=e.next and n.S(a.hero)==c then
local w=A=='mayor'and g.susp or e.dirt
local j=w>=22 and z(2)==1 and'g_black'or e.st=='honest'and z(4)==1 and'g_pie'or aC[z(#aC)]if j~=e.last and y.push(j,{c=c})then e.last=j;e.next=t()+18+z(16)end
end
end
local function as(d,K)if e.app and t()>=e.app.t then local o=e.answer();if K and o and not K.stopReason then K.stopReason=o end end
end
local bl={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}B.reg('power',{reset=function()am();e.last=nil end,week_end=aL,day_step=as,extra=function()local q={};for J,j in ipairs(bl)do q[j]=e[j]end;return q end,
setExtra=function(q)am();for J,j in ipairs(bl)do if q[j]~=nil then e[j]=q[j]end end end,deal_cards=function(ai)if e.app then ai[#ai+1]={b(false,'Permit: an answer in days: ')..C(1,e.app.t-t()),function()e.pick={f=e.app.f,d=e.app.d};a.screen='permit'end}end
local A=e.office()if A then local o;for J,x in ipairs(bm)do if x[1]==e.st then o=M(x[2])end end;ai[#ai+1]={b(false,'Service: ')..a.lower(o),a.go('stance')}end
local bf=a.EduLaw.legalCase
if bf and n.S(a.hero)==bf.cid and v.mayorCid~=bf.cid then ai[#ai+1]={b(false,'Hush up the case through the mayor'),function()e.go({k='case'})end}end
end,screens={bribe=bX,permit=bZ,stance=b_},})
end
do
local a=B.V
local Y,L,C,Q,U=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b=a.L
local n,S,y,W=a.World,a.Hero,a.Scene,a.EduLaw
local function M(p)return b(p[1],p[2])end
local function t()return a.elapsed or 0 end
local z=y.dice
local Z=12345
local function ag(ab)Z=Z%44488*48271-Z//44488*3399;if Z<=0 then Z=Z+2147483647 end;Z=Z-(a.hr or 1)%100003;if Z<=0 then Z=Z+2147483646 end;return Z/2147483647*100<ab end
local m={next=40,seen={},msg=nil}
a.Body=m
m.lot=ag
function m.die(a2,aV)local d=a.person
if not d or not d.alive then return end
d.alive,d.health,d.deathCause,d.deathNote=false,0,a2,aV
W.checkDeathBio()end
local ae={heart={{false,'A weak heart'},{false,'short breath, a heavy chest'},1.2,25,nil,{false,'drops and rest'}},
tb={{false,'Tuberculosis'},{false,'a cough, fever in the evenings'},2,40,nil,{false,'treatment of the lungs'}},ulcer={{false,'A stomach ulcer'},{false,'pain on an empty stomach'},1.6,45,true,{false,'an operation'}},
tumor={{false,'A tumour'},{false,'losing weight for no reason'},4,80,true,{false,'an operation'}},sugar={{false,'Diabetes'},{false,'thirst and weakness'},2.6,22,nil,{false,'injections and a diet'}},
back={{false,'A bad back'},{false,'hard to straighten up in the morning'},0,15,nil,{false,'massage and mud baths'}},}m.AIL=ae
local bJ={'heart','tb','ulcer','tumor','sugar','back'}local bL={{false,'early'},{false,'middle'},{false,'severe'}}
function m.yearly(d,j)local l,r=S.age(d),n.city(a.hero)local w=r and r.d or{}local ac,u=d.stress or 0,a.Jobs and a.Jobs.current
if j=='heart'then return(l<40 and 0.1 or l<55 and 0.9 or l<70 and 2.8 or 5)*(1+ac/60)elseif j=='tb'then return(a.year<1950 and 1.1 or 0.25)*((w.clean or 5)<=4 and 1.6 or 1)*(d.housing=='none'and 3 or 1)*(S.trait(d,'lungs')and 2 or 1)*((d.satiety or 60)<35 and 1.6 or 1)
elseif j=='ulcer'then return 0.9*(ac>50 and 2.5 or 1)*((d.satiety or 60)<40 and 2 or 1)elseif j=='tumor'then return(l<40 and 0.1 or l<60 and 0.9 or 2.6)*((w.clean or 5)<=3 and 1.5 or 1)elseif j=='sugar'then return l<40 and 0.12 or 1.1
else return(l>=50 and 3 or 0.4)+(u and u.load==3 and 2.5 or 0)end
end
function m.odds(j,o)local k=a.year
if j=='heart'then return 0,k<1950 and 65 or k<1980 and 80 or 93,0
elseif j=='tb'then if k<1946 then return 34-o*6,45,0 end;return 96-o*4,4,0
elseif j=='ulcer'then return k<1945 and 80 or 93,10,k<1930 and 6 or k<1945 and 3 or 1
elseif j=='tumor'then return U(Q(50+(k-1930)*0.5-o*14),8,85),12,(k<1945 and 6 or 2)+o
elseif j=='sugar'then return 0,k<1923 and 35 or 95,0
else return 10,80,0 end
end
function m.find(d,j)for I,x in ipairs(d.ail or{})do if x.k==j then return x,I end end end
local function at(x)return(x.h or 0)>t()end
function m.catch(d,j)d.ail=d.ail or{};if not m.find(d,j)then d.ail[#d.ail+1]={k=j,s=1};a.dirty=true end end
function m.treat(j)local d,c=a.person,n.S(a.hero)local x,I=m.find(d,j)if not x or not c then return false end
if at(x)then return false,b(false,'The treatment still holds.')end
local ac,ap=W.localClinicState(c)if ac~='open'then return false,ap end
local i=m.price(j,x.s)if d.cash<i then return false,b(false,'You need ')..a.dollars(i)..'.'end
if not a.Week.spend(240)then return false,a.err end
return B.tx(function()d.cash=d.cash-i
local br,b4,bV=m.odds(j,x.s)local G=z(100)if G<=bV then m.die(j,b(false,'The operation took three hours. The surgeon did all he could.'));return true end
if ae[j][5]then d.energy=C(5,d.energy-40)end
local f=z(100)if f<=br then table.remove(d.ail,I);m.msg=M(ae[j][1])..b(false,': cured.')elseif f<=br+b4 then x.h=t()+182;x.s=C(1,x.s-1);m.msg=M(ae[j][1])..b(false,': it has gone quiet. Repeat the treatment in half a year.')
else x.f=t();m.msg=M(ae[j][1])..b(false,': it did not help. You may try again.')end
a.log(b(false,'Hospital'),m.msg)return true
end)end
function m.price(j,o)return Q(ae[j][4]*(0.7+o*0.3))end
function m.exam()
local d,c=a.person,n.S(a.hero)if not c then return false,b(false,'Doctors are found in towns.')end
local ac,ap=W.localClinicState(c)if ac~='open'then return false,ap end
if d.cash<8 then return false,b(false,'The check-up costs $8.')end
if not a.Week.spend(120)then return false,a.err end
return B.tx(function()d.cash=d.cash-8;d.exam=t()local i=0
for J,x in ipairs(d.ail or{})do if not x.v then i=i+1;x.v=1 end end
m.msg=i>0 and b(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or b(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
local aA={leg={{false,'A broken leg'},7,2},arm={{false,'A broken arm'},6,2},head={{false,'Concussion'},2,2},burn={{false,'A burn'},3,1},cut={{false,'A deep wound'},3,1},ribs={{false,'Broken ribs'},4,1},
}function m.hurt(d,j,R)local w=aA[j]if d.inj and d.inj.w>=w[2]then return end
d.inj={k=j,w=w[2]}d.health=C(8,d.health-8*w[3]);d.energy=C(5,d.energy-20)a.log(b(false,'Injury'),M(w[1])..'. '..(R or''))return M(w[1])..'. '..(R or'')end
function m.heal()
local d,c=a.person,n.S(a.hero)local f=d.inj
if not f or f.c then return false,b(false,'The injury is being treated.')end
if not c then return false,b(false,'Doctors are found in towns.')end
local ac,ap=W.localClinicState(c)
if ac~='open'then return false,ap end
if d.cash<12 then return false,b(false,'You need $12.')end
if not a.Week.spend(120)then return false,a.err end
return B.tx(function()d.cash=d.cash-12;f.c=1;f.w=C(1,math.ceil(f.w*0.6));m.msg=b(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
local function bN(d,K)local _
local aT=K and K.loadToday
local bD=(d.energy or 50)<30 and 1.6 or 1
local u=a.Jobs and a.Jobs.current
if aT and aT>=2 and u and ag((aT==3 and 0.1 or 0.035)*bD*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if z(100)<=4 then return m.die('work',b(false,'The machine was not stopped in time. The shift was sent home.'))end
_=m.hurt(d,({'arm','cut','burn','leg','ribs'})[z(5)],b(false,'It happened at work. The shop collected ')..a.dollars(u.weeklyPay)..'.')
d.cash=d.cash+u.weeklyPay
if a.Maim and z(100)<=(aT==3 and 7 or 4)then _=a.Maim.give(d,d.inj and d.inj.k=='burn'and'eye'or d.inj and d.inj.k=='leg'and'leg'or'arm',b(false,'The machine was stopped a second too late.'))or _ end
end
local X,r=a.current(),n.city(a.hero)if(X==12 or X<=2)and a.heat(a.hero)<=2 and ag(0.03*bD*(S.age(d)>60 and 2.5 or 1))then
_=m.hurt(d,z(2)==1 and'leg'or'arm',b(false,'Ice, a porch, three steps.'))end
if not a.Street and r and not r.ghost and r.d and r.d.safe<=4 and ag(0.02*(5-r.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if z(100)<=3 then return m.die('crime',b(false,'A dark lane, two strangers. The witnesses saw nothing.'))end
local i=L(d.cash,10+Y(d.cash*0.15));if i>120 then i=120 end
d.cash=d.cash-i
_=m.hurt(d,z(2)==1 and'ribs'or'head',b(false,'You were beaten and robbed of ')..a.dollars(i)..'.')
end
if ag(0.0006)then
local o=({{false,'Lightning struck a tree. You were under it.'},{false,'A piece of ice fell off a roof. March.'},{false,'An iron, a gown, a wire. The neighbours checked theirs afterwards.'},{false,'The stove was shut too early, the fumes came in your sleep.'}})[z(4)]
return m.die('luck',M(o))end
return _
end
function m.road(b5)local d=a.person
if not d or not d.alive or a.noEvents then return end
if ag(b5*0.012*(a.year<1960 and 1.3 or 1))then
if z(100)<=14 then m.die('crash',b(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
a.err=m.hurt(d,({'ribs','head','leg','arm'})[z(4)],b(false,'An accident on the way.'))if a.Maim and z(100)<=7 then a.err=a.Maim.give(d,({'leg','lame','eye','arm'})[z(4)],b(false,'An accident on the way.'))or a.err end
end
end
function m.ageRisk(d)local l=S.age(d)return l<50 and 0 or L(60,1.5*1.1^(l-55)*(1.7-(d.health or 80)/130))end
function m.risk(d)local R,o={},0
local function T(i,bj,a6)if i>=0.1 then o=o+i;R[#R+1]={i,b(bj,a6)}end end
T(m.ageRisk(d),'возраст','age')
for J,x in ipairs(d.ail or{})do
if x.v or x.s>=2 then local w=ae[x.k];if w[3]>0 and not at(x)then T(x.s==3 and L(90,w[3]*40)or x.s==2 and w[3]*9 or w[3]*2.5,a.lower(M(w[1])),a.lower(M(w[1])))end end
end
local u,r=a.Jobs and a.Jobs.current,n.city(a.hero)if u and(u.load or 1)>=2 then T((u.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(d.health or 80)<40 then T((40-d.health)*0.8,'слабое здоровье','poor health')end
if(d.illness or 0)>=2 then T(d.illness*12,'тяжёлая болезнь','a serious illness')end
if(d.satiety or 60)<20 then T(15,'голод','hunger')end
if d.housing=='none'and not d.tent then T(4,'ночёвки на улице','nights in the open')end
if r and r.d and r.d.safe and r.d.safe<=4 then T((5-r.d.safe)*0.22,'опасный город','a dangerous town')end
T(0.6,'случай','chance')table.sort(R,function(q,k)return q[1]>k[1]end)return L(99,o),R
end
local function as(d,K)if not d.alive then return end
if d.inj then d.energy=C(0,d.energy-5*aA[d.inj.k][3])end
for J,x in ipairs(d.ail or{})do if x.s>=2 and not at(x)then d.energy=C(0,d.energy-(x.s==3 and 10 or 4))end end
if a.noEvents then return end
local o=bN(d,K)if o and K and not K.stopReason then K.stopReason=o end
end
local bG={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function aL(d,K)if not d.alive then return end
local function _(o)a.log(b(false,'Health'),o);if K and not K.stopReason then K.stopReason=o end end
local f=d.inj
if f then
if not f.c and(f.k=='cut'or f.k=='burn')and ag(a.year<1943 and 14 or 6)and(d.illness or 0)<2 then d.illness=2;_(b(false,'The wound is infected. You need a doctor.'))
elseif a.Maim and not f.c and f.k=='cut'and(d.illness or 0)>=2 and ag(a.year<1943 and 16 or 5)then _(a.Maim.give(d,z(2)==1 and'arm'or'leg',b(false,'The wound was neglected. The surgeon chose life.'))or'')end
f.w=f.w-1
if f.w<=0 then
d.inj=nil
if not f.c and(f.k=='leg'or f.k=='arm')and z(100)<=30 then
local i=f.k=='leg'and 2 or 3;d.stats[i]=C(1,d.stats[i]-1)_(M(aA[f.k][1])..b(false,': it healed badly. ')..S.statNames()[i]..' -1.')else _(M(aA[f.k][1])..b(false,': healed.'))end
end
end
if a.noEvents then return end
if ag(m.ageRisk(d)/52)then
return m.die(S.age(d)>=65 and'age'or'heart',S.age(d)>=65 and b(false,'In your sleep, in your own bed. A cup of tea was left unfinished.')or b(false,'The heart stopped in the middle of an ordinary day.'))
end
for J,j in ipairs(bJ)do if not m.find(d,j)and ag(m.yearly(d,j)/52)then m.catch(d,j)end end
for J,x in ipairs(d.ail or{})do
local w=ae[x.k]if at(x)then
elseif x.s==3 then
d.health=C(5,d.health-1)if w[3]>0 and ag(w[3])then return m.die(x.k,b(false,'The illness outlived you, but not by much.'))end
elseif ag(x.k=='tumor'and 4 or 1.3)then
x.s=x.s+1;x.v=1
_(M(w[1])..': '..M(w[2])..'. '..(x.s==3 and b(false,'This is now dangerous.')or b(false,'You should see a doctor.')))end
end
if t()>=m.next and n.S(a.hero)then
local al=m.find(d,'heart')local aF={}for J,j in ipairs(bG)do if j=='b_side'and not m.seen[j]and z(4)==1 or j~='b_side'and(not m.seen[j]or t()-m.seen[j]>900)then aF[#aF+1]=j end end
local j=al and al.s>=2 and not at(al)and z(3)==1 and'b_heart'or aF[1]and aF[z(#aF)]
if j=='b_heart'and not al and(S.age(d)<48 or z(3)>1)then j=nil end
if not j then m.next=t()+60 elseif y.push(j,{c=n.S(a.hero)})then m.seen[j]=t();m.next=t()+80+z(110)end
end
end
local function aP(l)local ac=l.c and W.localClinicState(l.c);return ac=='open'end
local function aj(bh,a2,aV,bb,bC)return function(d,l)local i=type(bh)=='function'and bh(d,l)or bh
if z(100)<=i then m.die(a2,M(aV));return M(aV)end
return y.fx(d,type(bb)=='function'and bb(d,l)or bb,l)..(bC and' '..M(bC)or'')end
end
local function co(j)return function(d)return m.hurt(d,j)or''end end
y.ext.hurt=function(d,p)return m.hurt(d,p)end
y.add({b_side={t={false,'A stitch in the side'},x={false,'You woke at night: low on the right it feels like a nail. By morning the nail is bigger.'},
o={{{false,'To hospital at once · $30'},function(d,l)if d.cash<30 and aP(l)then d.cash=0 elseif d.cash>=30 then d.cash=d.cash-30 end
local i=aP(l)and(a.year<1945 and 3 or 1)or 12
if z(100)<=i then m.die('side',b(false,'The operation was an hour too late.'));return''end
d.energy=20;return y.fx(d,{health=-6,stress=6},l)..(aP(l)and b(false,' Appendicitis. The surgeon showed it in a jar and offered it to you.')or b(false,' With no hospital near, a medic cut on a kitchen table. You were lucky.'))end},
{{false,'A hot-water bottle and patience'},aj(30,'side',{false,'A hot-water bottle is no cure for appendicitis. Everybody who tried it knows, except those who tried.'},{health=-20,stress=8},{false,'It let go. Doctors later called it a miracle and asked you not to repeat it.'})}}},
b_heart={t={false,'A weight on the chest'},x={false,'On the stairs there is suddenly no air. Your left arm is not yours, the rail is sinking.'},o={{{false,'Sit down and call for help · $20'},function(d,l)d.cash=C(0,d.cash-20);if z(100)<=(aP(l)and(a.year<1960 and 8 or 4)or 18)then m.die('heart',b(false,'Help was running up the stairs. One floor short.'));return''end;m.catch(d,'heart');local x=m.find(d,'heart');x.v=1;return y.fx(d,{health=-18,stress=5},l)..b(false,' They brought you round. The heart now needs care and treatment.')end},
{{false,'Walk on to your room'},aj(28,'heart',{false,'They found the key in the lock, already turned.'},function(d)m.catch(d,'heart');m.find(d,'heart').v=1;return{health=-25}end,{false,'You got there and lay down. In the morning everything was grey, but it was there.'})}}},
b_gas={t={false,'A strange smell'},x={false,'The kitchen smells of gas, or of the neighbour\'s soup. It is dark, the matches are at hand.'},o={{{false,'Strike a match'},aj(14,'fire',{false,'It was not the soup.'},{hurt='burn',stress=8},{false,'It was not quite soup. No eyebrows for now.'})},
{{false,'Open the window and leave'},{stress=3,fame=2},{false,'It was soup. The neighbour took offence, but better so.'}}}},b_river={t={false,'A cry from the river'},x={false,'A boy has fallen through the jetty. People stand about and advise. The water is cold.'},
o={{{false,'Jump in'},aj(function(d)return C(2,12-d.stats[2]-Y(d.energy/20))end,'river',{false,'You pushed the boy onto the jetty but did not get out. Later his son was given your name.'},{fame=15,mood=14,energy=-25,health=-5},{false,'For a week the boy\'s mother brought you pies.'})},
{{false,'Throw a rope'},{fame=5,mood=5,energy=-8},{false,'The rope reached him at the third throw. It was enough.'}},{{false,'Call for grown-ups'},{fame=-3,mood=-8},{false,'You are the grown-up. A fisherman pulled him out.'}}}},
b_mush={t={false,'White and firm'},x={false,'A neighbour brought a basket of mushrooms. One is suspiciously pretty. "I have eaten these all my life," says the neighbour, aged twenty.'},
o={{{false,'Fry them all'},aj(7,'food',{false,'The neighbour was saved: the pretty one was not his.'},function(d)if z(3)==1 then d.illness=C(d.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{false,'With potatoes it was splendid. Nearly all of it.'})},
{{false,'Throw the pretty one away'},{satiety=22,mood=5},{false,'The neighbour respectfully tapped his temple.'}}}},b_dog={t={false,'A strange dog'},x={false,'A dog with foam on its muzzle bit your leg and went about its business. The wound is small.'},
o={{{false,'The injections · $15'},function(d,l)if d.cash<15 then a.err=b(false,'You need $15.');return false end;return y.fx(d,{cash=-15,energy=-10,stress=5},l)end,{false,'Forty injections. Now you spot that dog from afar and cross the road first.'}},
{{false,'Wash it and forget'},aj(9,'rabies',{false,'A month later a glass of water frightened you. It was too late.'},{hurt='cut'},{false,'The dog had simply been eating soap. It happens.'})}}},
b_roof={t={false,'The roof leaks'},x={false,'It drips right on the pillow. There is a ladder, the rain goes on, the roofer comes on Thursday.'},o={{{false,'Climb up yourself'},aj(function(d)return C(1,5-Y(d.stats[3]/2))end,'fall',{false,'You fixed the roof. The way down was shorter than the way up.'},function(d)return z(12)>d.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{false,'Put a basin under it'},{mood=-3},{false,'By morning the basin had played two symphonies.'}}}},b_bone={t={false,'A fish bone'},x={false,'Lunch, pike, and suddenly no breath and no words. The others go on arguing about the weather.'},
o={{{false,'Bang on the table'},aj(1,'bone',{false,'They argued about the weather for another minute. Then they noticed.'},{health=-5,stress=6},{false,'The cook hugged you from behind so hard that the bone flew into the jug.'})},
{{false,'Swallow some bread'},aj(5,'bone',{false,'The bread helped neither the bone nor you.'},{health=-9,satiety=5},{false,'It went down. You have had no respect for pike since.'})}}},
})local function a5()local d=a.person
local G,R=m.risk(d)a.header(b(false,'Health'),a.years(S.age(d))..b(false,' · the most health ')..S.healthCap(d))a.bar(76,b(false,'Health'),d.health,100)a.bold(16,108,b(false,'Risk to die within a year: ')..(G<1 and'<1'or tostring(Q(G)))..'%',448,22)
local o=''for j=1,L(4,#R)do o=o..(j>1 and', 'or'')..R[j][2]..' '..(R[j][1]<1 and'<1'or tostring(Q(R[j][1])))end
local k=a.wrap(b(false,'It is made of: ')..o..'.',138,444,22,2)+6
a.line(14,k,466,k);k=k+8
local function H(ak)return function()local F,X=ak();if not F then a.err=X or b(false,'Not now.')else a.err=m.msg end;m.msg=nil end end
if(d.illness or 0)>0 then
a.card(8,k,464,58,a.go('clinic'));a.bold(18,k+6,S.illName(d.illness),420,19);a.text(18,k+32,b(false,'a chill or fever: a doctor or medicine'),420,16);a.bold(446,k+12,'›',22,26);k=k+64
end
if d.inj then
a.card(8,k,464,58);a.bold(18,k+6,M(aA[d.inj.k][1]),300,19);a.text(18,k+32,b(false,'heals in weeks: ')..d.inj.w..(d.inj.c and b(false,' · treated')or''),310,16)if not d.inj.c then a.btn(344,k+6,122,46,b(false,'Treat · $12'),H(m.heal))end
k=k+64
end
if a.Maim and n.S(a.hero)then local cn=a.Maim.rows(d,k);if m.msg then a.err=m.msg;m.msg=nil end;k=cn end
local ax=0
for J,x in ipairs(d.ail or{})do
if(x.v or x.s>=2)and k<540 then
ax=ax+1
a.card(8,k,464,58);a.bold(18,k+6,M(ae[x.k][1])..' · '..M(bL[x.s]),320,18)
a.text(18,k+32,at(x)and b(false,'quiet, days left: ')..x.h-t()or M(ae[x.k][2]),320,16)if not at(x)then
a.btn(344,k+6,122,46,b(false,'Treat'),function()local s,al,w=m.odds(x.k,x.s)a.confirm(M(ae[x.k][1]),a.upper(M(ae[x.k][6]))..', '..a.dollars(m.price(x.k,x.s))..b(false,'. Cures it: ')..s..b(false,'%, quiet for half a year: ')..L(100-s,al)..'%'..(w>0 and b(false,'. Risk to die on the table: ')..w..'%'or'')..'.',H(function()return m.treat(x.k)end),b(false,'Treat it'))
end)end
k=k+64
end
end
if ax==0 and not d.inj and(d.illness or 0)==0 then k=a.wrap(b(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),k+6,444,24)+8 end
a.btn(8,610,228,62,b(false,'Check-up · 2 h, $8'),H(m.exam))a.btn(244,610,228,62,b(false,'Hospitals'),a.go('clinic'))if d.exam then a.text(16,582,b(false,'Last check-up, days ago: ')..t()-d.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
B.reg('body',{reset=function()m.next,m.seen,m.msg=40,{},nil end,day_step=as,week_end=aL,extra=function()return{n=m.next,l=m.seen,r=Z}end,setExtra=function(q)m.next,m.seen,m.msg=q.n or t()+20,type(q.l)=='table'and q.l or{},nil;Z=q.r or Z end,
screens={body=a5},})
end
do
local a=B.V
local C,L,Q,U=B.math.max,B.math.min,B.math.round,B.math.clamp
local b=a.L
local n,S,y=a.World,a.Hero,a.Scene
local z=y.dice
local function t()return a.elapsed or 0 end
local O={next=12,seen={}}a.Days=O
local function H(i,bc,a0,b3,bQ)
return function(d,l)local u=a.Jobs and a.Jobs.current
local p=i==0 and 3+S.craftLevel(d,u and u.craftId or 3)/12 or d.stats[i]local F=z(11)<=p+1
local r=F and b3 or bQ
return b(r[1],r[2])..' '..y.fx(d,F and bc or a0,l)end
end
y.ext.skl=function(d,p)local u=a.Jobs and a.Jobs.current;if u then S.gainCraft(d,u.craftId or 3,p);return b(false,'Skill +')..p..'.'end end
y.ext.raise=function(d,p)local u=a.Jobs and a.Jobs.current
if u then u.basePay=(u.basePay or u.weeklyPay)+C(1,Q(u.weeklyPay*p/100));u.weeklyPay=a.Jobs.effectivePay(d,u.basePay,u.craftId or 3);return b(false,'Pay is now ')..a.dollars(u.weeklyPay)..b(false,' a week.')end
end
y.ext.fine=function(d,p)local u=a.Jobs and a.Jobs.current;local i=L(d.cash,C(2,Q((u and u.weeklyPay or 20)*p/100)));d.cash=d.cash-i;return b(false,'Docked ')..a.dollars(i)..'.'end
y.ext.bonus=function(d,p)local u=a.Jobs and a.Jobs.current;local i=C(2,Q((u and u.weeklyPay or 20)*p/100));d.cash=d.cash+i;return b(false,'A bonus of ')..a.dollars(i)..'.'end
y.ext.sack=function()if a.Jobs.current then a.Jobs.quit();return b(false,'You are out of work. The days worked were paid.')end end
y.add({d_cow={t={false,'The cow walked out'},x={false,'The gate was left open and Daisy has gone towards the post office. It is not her first attempt.'},
o={{{false,'Catch her and lead her back'},H(3,{skl=3,bonus=10},{energy=-18,mood=-4},{false,'Daisy followed a crust of bread like a banner.'},{false,'Three laps round the post office. Daisy won.'})},
{{false,'Tell the owner'},{stress=5,fame=1},{false,'The owner sighed and showed his key to the post office. They gave it to him long ago.'}}}},d_hail={t={false,'A cloud at the edge'},x={false,'A blue wall rises over the field. The hay is cut and lying. Half an hour to the rain.'},
o={{{false,'Save the hay to the last'},H(2,{bonus=35,energy=-25},{energy=-30,health=-4},{false,'The last cart rolled under the roof together with the first drop.'},{false,'Everybody got wet, including the hay.'})},
{{false,'Cover what is near and run'},{energy=-8,skl=1},{false,'Half was saved. The other half now smells of river.'}}}},d_change={t={false,'Too much change'},x={false,'In the evening the till has $9 too much. Somebody has come home today and is counting.'},
o={{{false,'Put up a notice'},{fame=5,skl=2,stress=-4},{false,'Four people came. The real one was an old lady: she knew the numbers of the notes.'}},{{false,'Keep it'},{cash=9,mood=-5},{false,'You bought an umbrella. You left it on the bus the same day.'}},
{{false,'Give it to the owner'},{rec=1,skl=1},{false,'The owner counted it twice and looked at you more closely.'}}}},d_queue={t={false,'The last pair'},x={false,'There is one pair of boots on the counter and two people hold one each.'},
o={{{false,'Make peace and sell galoshes to the second'},H(5,{bonus=20,skl=3},{stress=8},{false,'Both left happy: one in boots, the other sure that galoshes are better.'},{false,'Now each has one boot and one word about you.'})},
{{false,'Toss a coin'},{skl=1,mood=4},{false,'The coin landed on its edge. It was shown to customers for a week.'}}}},d_press={t={false,'The wrong sound'},x={false,'The machine does not sound like yesterday. The foreman says: "It runs, so be it." The plan is late.'},
o={{{false,'Stop it and look'},H(0,{raise=4,skl=3},{fine=15,stress=5},{false,'A crack in the shaft. One more hour and it would have gone for a walk.'},{false,'Nothing was found. The foreman\'s button was floating in the oil.'})},
{{false,'Work on'},H(6,{bonus=20},{hurt='arm',stress=8},{false,'It passed. By evening the sound was right again, or you got used to it.'},{false,'The shaft did go for a walk.'})}}},
d_plan={t={false,'The night before the deadline'},x={false,'A day to the end of the month, three hundred pieces to the plan. The kettle is already on the machine bed.'},
o={{{false,'Stay till morning'},{bonus=45,energy=-35,stress=8,skl=2},{false,'The three hundred and first piece came at five. Everybody signed it.'}},{{false,'Leave on time'},{mood=5,stress=3},{false,'The plan was met without you, and now the greetings are a little quieter.'}}}},
d_night={t={false,'A night call'},x={false,'A knock at three in the morning: a birth on a farm, snow, one horse and one road.'},o={{{false,'Go'},H(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{false,'A girl, seven pounds. They gave her your name, though it does not quite fit.'},{false,'It was hard and close. The mother said thank you, and you did not believe her.'})},
{{false,'Send the midwife'},{stress=4,fame=-2},{false,'The midwife came back with honey and no longer looks you in the eye.'}}}},d_hen={t={false,'A fee with feathers'},x={false,'The patient is well and poor. Instead of money he puts a live hen on the desk. The hen looks at you with hope.'},
o={{{false,'Take the hen'},{mood=10,satiety=15},{false,'She lives in your kitchen and pays again every morning.'}},{{false,'Let them both go'},{fame=6,stress=-5},{false,'People bow to you in the street. So does the hen.'}}}},
d_dunce={t={false,'The back row'},x={false,'Your worst pupil has solved the problem that took you an evening. Solved it wrong, but more beautifully.'},
o={{{false,'Teach him after classes'},{skl=4,energy=-14,fame=3},{false,'In spring he brought the right solution and asked for a thicker notebook.'}},{{false,'Give him a C and think'},{stress=3},{false,'He was used to C grades. You never got used to this one.'}}}},
d_mother={t={false,'A parent'},x={false,'The mother of a star pupil wants a B changed. She came with a bag, and something clinks in it.'},o={{{false,'Offer a fair retake'},H(5,{skl=3,rec=1},{stress=10},{false,'The girl got an A. It turned out she had simply hated that Thursday.'},{false,'Now you are called to the headmaster together with that bag.'})},
{{false,'Change it and take the bag'},{cash=12,mood=-6},{false,'It was jars of pickles. The girl stopped saying hello.'}}}},d_case={t={false,'An awkward witness'},x={false,'The case is nearly won, but you found a letter that changes everything. Only you and your tea have seen it.'},
o={{{false,'Hand the letter to the court'},{fame=8,skl=3,stress=8},{false,'The case was lost. Next week three people came asking for "the honest one".'}},
{{false,'Spill the tea on it'},{bonus=60,stress=14,mood=-8},{false,'You won. Tea has tasted bitter ever since.'}}}},d_rumor={t={false,'A hot story'},x={false,'A source whispers there is sand in the flour. The issue goes to print in an hour; the miller is having lunch with the editor.'},
o={{{false,'Check it in time and print'},H(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{false,'There was sand. The mill now has a new miller, and the sand sits in a jar.'},{false,'It was sugar. The miller brought you a cake and a lawyer.'})},
{{false,'Put it off'},{stress=4,skl=1},{false,'A week later a rival printed it. With a mistake in the word "sand".'}}}},d_penny={t={false,'It does not add up'},x={false,'The balance is off by eleven cents. The report is tomorrow. Everybody said: "Just put in your own."'},
o={{{false,'Search all night'},H(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{false,'Behind the eleven cents stood four hundred dollars and a deputy director.'},{false,'By morning everything added up except you.'})},
{{false,'Put in your own'},{cash=-1,stress=2},{false,'It added up. A month later it did not again, by the same eleven.'}}}},d_rider={t={false,'A rider without a ticket'},x={false,'An old man is riding his third round, looking out of the window. His ticket is for one.'},
o={{{false,'Let him ride'},{mood=8,stress=-6},{false,'On the fourth round he pointed at the house where he was born. It is your stop now.'}},{{false,'Put him off by the rules'},{skl=1,mood=-5},{false,'He thanked you and walked along your route.'}}}},
d_road={t={false,'A detour'},x={false,'The bridge is closed, the load is due by six. A local boy shows a ford and wants a sweet for it.'},o={{{false,'Take the ford'},H(3,{bonus=35,skl=3},{fine=30,energy=-15},{false,'Water to the hubs, the load dry, the boy fed.'},{false,'Halfway across the boy shouted that the ford was for horses.'})},
{{false,'Thirty miles round'},{energy=-12,skl=1},{false,'You came at nine. The load was in no hurry, unlike its owner.'}}}},d_salt={t={false,'Salt'},x={false,'A banquet for forty, and you have just salted the soup for the second time. The apprentice did it first.'},
o={{{false,'Save the soup'},H(0,{skl=5,bonus=25},{fine=20,stress=6},{false,'Potatoes, cream, a confident look. They asked for the recipe.'},{false,'The guests drank all the water and two jugs of juice. The soup stayed.'})},
{{false,'Call it seaman\'s soup'},H(5,{fame=5,mood=10},{fame=-3,mood=-4},{false,'A sailor at the third table wept and asked for more.'},{false,'A sailor at the third table objected.'})}}},
d_wall={t={false,'The wall has moved'},x={false,'The plumb line says the wall of the second floor is looking at the river. Inspection is tomorrow.'},o={{{false,'Take it down and build again'},{energy=-30,skl=5,rec=1},{false,'By morning the wall stood straight and you did not.'}},
{{false,'Prop a wardrobe against it'},H(5,{bonus=20},{fine=35,fame=-4},{false,'The committee praised the wardrobe.'},{false,'The committee opened the wardrobe.'})}}},d_wire={t={false,'While you are here'},x={false,'You came for five minutes. The lady opens a second door: that does not work either, nor that, nor that over there.'},
o={{{false,'Fix it all'},{energy=-18,skl=4,cash=10,satiety=15},{false,'By evening the house worked, hummed and fed you pies.'}},{{false,'Only what is on the order'},{skl=1,stress=-2},{false,'A week later they called again. The order had nine items and your name.'}}}},
d_bug={t={false,'Friday evening'},x={false,'The program has begun to count wages in degrees. Nobody changed anything, say all those who did.'},
o={{{false,'Stay and find it'},H(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{false,'One comma. You had it framed.'},{false,'By Monday wages were right, but holidays were counted per pound.'})},
{{false,'Restore yesterday\'s version'},{skl=2,stress=2},{false,'It helped. What it was nobody will ever know.'}}}},d_sweep={t={false,'A ring in the leaves'},x={false,'Something clinked under the broom. Gold, with the letters "N. and P., forever".'},
o={{{false,'Look for N. and P.'},H(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{false,'N. was found. So was P., but in another house. N. took the ring.'},{false,'The whole district searched and got acquainted. The ring is still with you.'})},
{{false,'Pawn it'},{cash=30,mood=-7},{false,'The pawnbroker read the letters aloud. He could have done it silently.'}}}},d_cut={t={false,'Layoffs'},x={false,'A list on the board: one person in your department will go. The name will be written in on Friday, in pencil.'},
o={{{false,'Work so that it is not you'},H(0,{energy=-15,skl=3},{sack=1,stress=15},{false,'They wrote in a post that nobody held. The accounts are happy.'},{false,'They wrote you in. A fine hand, a light touch.'})},
{{false,'Go and talk to the boss'},H(5,{raise=3,stress=4},{sack=1,stress=12},{false,'He feared that Friday himself. You tore up the list together.'},{false,'"How good that you came by yourself," he said.'})},
{{false,'Leave yourself, with a payoff'},{bonus=250,sack=1},{false,'You were seen off with a cake. Those who stayed looked at it with envy.'}}}},d_strike={t={false,'A strike'},x={false,'People have walked out into the yard and will not go back. They want ten per cent and hot water. They look at you.'},
o={{{false,'Go out and speak for everybody'},H(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{false,'They gave eight per cent, hot water and a kettle.'},{false,'They gave hot water. No tea with it.'})},
{{false,'Stand with the rest in silence'},{fine=20,mood=4},{false,'A week of standing. Even those who had not spoken for years made friends.'}},{{false,'Go back to work'},{bonus=30,fame=-8,mood=-8},{false,'The shop was empty and echoing. For a long time your soup came without the thick part.'}}}},
d_invent={t={false,'On the back of a receipt'},x={false,'At night you thought of a way to do your job twice as fast. The sketch fitted on an electricity bill.'},
o={{{false,'Patent it · $25'},function(d,l)if d.cash<25 then a.err=b(false,'You need $25.');return false end;d.cash=d.cash-25;if z(12)<=d.stats[4]then d.cash=d.cash+160;return b(false,'A plant abroad bought the patent. $160 and your name misspelt.')..' '..y.fx(d,{fame=5},l)end;return b(false,'It turned out to have been invented in 1871. Also on a bill.')end},
{{false,'Give it to the management'},{raise=5,rec=1},{false,'It was introduced as "the director\'s method". The director sent apples.'}},{{false,'Just work twice as fast'},{energy=15,stress=-10},{false,'Half the day you are free and very busy with your face.'}}}},
d_cat={t={false,'A cat on the stairs'},x={false,'A cat sits by your door and looks as if it were you who is late.'},o={{{false,'Let him in'},{mood=12,stress=-8,cash=-2},{false,'He walked round the room, chose your pillow and stayed till spring.'}},
{{false,'Feed him outside'},{mood=4,cash=-1},{false,'The next day there were three. He had brought witnesses.'}},{{false,'Apologise and walk past'},{stress=1},{false,'He accepted the apology. Not at once.'}}}},
d_wallet={t={false,'A wallet on a bench'},x={false,'It holds $24, a photo of a dog and an address. Nobody around but a pigeon.'},o={{{false,'Take it to the address'},{fame=4,mood=10,cash=5},{false,'The dog opened the door. Then came the owner and shook your hand for a long time.'}},
{{false,'Take the money'},{cash=24,mood=-8,stress=5},{false,'The pigeon saw everything.'}}}},d_lot={t={false,'A lottery ticket'},x={false,'They offer a ticket for your change. "The last one, a lucky one," says the cashier about each of them.'},
o={{{false,'Take it · $2'},function(d)d.cash=C(0,d.cash-2);local G=z(1000);local i=G<=2 and 1000 or G<=30 and 60 or G<=180 and 5 or 0;d.cash=d.cash+i;return i==0 and b(false,'Nothing. The cashier said she had known it.')or i>=1000 and b(false,'A thousand dollars! The cashier sat down.')or b(false,'You won ')..a.dollars(i)..'.'end},
{{false,'A pie instead'},{satiety=15,mood=4},{false,'The pie won at once.'}}}},d_photo={t={false,'The photographer in the square'},x={false,'He hides under the cloth and asks you not to breathe. A card costs $3; everybody looks cleverer on it.'},
o={{{false,'Have it taken'},function(d,l)if a.Past then a.Past.add(b(false,'A photograph in the square.'))end;return y.fx(d,{cash=-3,mood=12},l)end,{false,'You look surprised. The date is on the back, so that you can be surprised again.'}},
{{false,'Watch the others'},{mood=5,stress=-3},{false,'A family of eight held its breath for twenty seconds. The youngest won.'}}}},d_noise={t={false,'The neighbour\'s trumpet'},x={false,'The neighbour is learning a march. The third week, the first six notes. You get up early tomorrow.'},
o={{{false,'Knock and talk'},H(5,{mood=6,stress=-8},{stress=8},{false,'You agreed: he plays while you are at work. Now you miss the seventh note.'},{false,'He decided that you liked it and called a friend with a drum.'})},
{{false,'Knock to the beat'},{mood=10,energy=-8},{false,'By midnight the whole house was playing. The march came out well.'}}}},d_old={t={false,'A heavy bag'},x={false,'An old lady carries a bag bigger than herself. Asked whether she has far to go, she says: "Not any more."'},
o={{{false,'Carry it'},{energy=-8,mood=10,fame=2,satiety=12},{false,'The sixth floor. The bag held books; at home there were four thousand more, and jam.'}},{{false,'Walk past'},{mood=-5},{false,'A boy carried the bag. He did not nod to you.'}}}},
d_class={t={false,'The class reunion'},x={false,'Old classmates are meeting after many years. A note on the invitation: "Come, we will know you by your ears."'},
o={{{false,'Go · $6'},function(d,l)local G=z(3);return y.fx(d,{cash=-6,stress=-12,mood=G==1 and-2 or 14,rec=G==2 and 1 or nil},l)..' '..(G==1 and b(false,'Everybody has become a boss. You said so too.')or G==2 and b(false,'Dull Peters is a director now and remembers who let him copy.')or b(false,'You talked about the physics teacher till morning. He came too.'))end},
{{false,'Write that you are busy'},{mood=-3,energy=5},{false,'They sent a photograph. On the empty chair stands a card with your name.'}}}},})local aZ={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for s=1,7 do aZ[s]={'d_press','d_plan'}end
local bM={'d_cut','d_strike','d_invent'}local bn={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
O.STREET,O.TRADE,O.try=bn,aZ,H
local function ca(d,K)local u=a.Jobs and a.Jobs.current
if not d.alive or a.noEvents or not u or(u.weeksWorked or 0)<8 or a.Trip and a.Trip.away()or(a.EduLaw.prisonDays or 0)>0 then return end
local bs=a.Civic.econState(n.Cities()[u.cid])
local ab=({decline=25,stagnant=12,stable=5,boom=2})[bs.id]or 5
if(u.tier or 1)>=3 then ab=ab*0.6 end
if z(10000)>ab*10 then return end
local i=u.weeklyPay
local o=b(false,'You were laid off: ')..(u.employer or'')..b(false,'. You got a week of pay, ')..a.dollars(i)..'.'
a.Jobs.quit();d.cash=d.cash+i;d.stress=L(100,(d.stress or 0)+10);O.off={u.cid,t()+(({decline=42,stagnant=28})[bs.id]or 14)}o=o..b(false,' Good posts in town are taken; for now there is only simple work.')
a.log(b(false,'Job'),o)if K and not K.stopReason then K.stopReason=o end
end
function O.shut(c)return O.off and O.off[1]==c and t()<O.off[2]and O.off[2]-t()or nil end
local function aL(d,K)ca(d,K)local c=n.S(a.hero)if not d.alive or t()<O.next or not c or(a.EduLaw.prisonDays or 0)>0 or y.q[1]or a.Trip and a.Trip.away()then return end
local u=a.Jobs and a.Jobs.current
local au={}local function ba(cj,i,b2)for J,j in ipairs(cj or{})do if(not O.seen[j]or t()-O.seen[j]>b2)and(not O.fits or O.fits(j))then for J=1,i do au[#au+1]=j end end end end
if u then ba(aZ[u.craftId or 3],5,400);if(u.weeksWorked or 0)>=8 then ba(bM,1,900)end end
ba(bn,1,900)local j=au[1]and au[z(#au)]if j and y.push(j,{c=c})then O.seen[j]=t()end
O.next=t()+9+z(14)end
B.reg('days',{reset=function()O.next,O.seen,O.off=12,{},nil end,week_end=aL,extra=function()return{n=O.next,s=O.seen,o=O.off}end,setExtra=function(q)O.next,O.seen,O.off=q.n or 0,q.s or{},q.o end})
end
