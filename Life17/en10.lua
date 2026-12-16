local B=L17
do
local a=B.V
local X,J,D,R,S=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b=a.L
local n,aU,P,C,U=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local A=C.dice
local function H(v)return b(v[1],v[2])end
local h={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=h
local function w()return a.elapsed or 0 end
function a.jailed()return(U.prisonDays or 0)>0 end
local bx={{'quiet',{false,'Keep quiet'},{false,'stress -4 a day, the guards are pleased'}},
{'work',{false,'Work in the shop'},{false,'$1 a day, guards +, metalwork'}},{'books',{false,'The library'},{false,'law and science grow, stress -3 a day'}},
{'gym',{false,'The yard and weights'},{false,'strength and fighting, health'}},{'gang',{false,'Stay with the gang'},{false,'respect +, guards -, useful contacts'}},
{'dig',{false,'Prepare an escape'},{false,'the tunnel grows, but if caught: +20 days'}},}C.ext.resp=function(G,v)h.resp=S(h.resp+v,0,100);return b(false,'Respect ')..(v>0 and'+'or'')..v..'.'end
C.ext.guard=function(G,v)h.guard=S(h.guard+v,0,100);return b(false,'Guards ')..(v>0 and'+'or'')..v..'.'end
C.ext.days=function(G,v)if not a.jailed()then return end;U.prisonDays=D(1,U.prisonDays+v);return(v>0 and b(false,'Term +')or b(false,'Term '))..v..b(false,' days.')end
local function a3(e,l,bU,bF)local E=A(100)<=30+e.stats[1]*4+P.craftLevel(e,24)/2
return C.fx(e,E and bU or bF,l)..(E and b(false,' You held your ground.')or b(false,' It went badly.'))end
C.add({jail_first={jail=true,t={false,'The cell'},x={false,'The door shut as if for good. Six bunks, five pairs of eyes. The eldest, with an anchor tattoo, nods at the place by the door: "The new one sleeps in the draught. Or have you something to say?"'},
o={{{false,'Take the place by the door'},{guard=4,health=-3,resp=2},{false,'For a week you studied the draught. It came at three sharp.'}},{{false,'Tell a story'},{resp=10,mood=6},{false,'They listened till dawn. You got the place by the window, for the sequel.'}},{{false,'"Yes: move over"'},function(e,l)return a3(e,l,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={false,'The ration'},x={false,'A big man from the next cell took your bread and waits to see what happens. The whole table waits too. Spoons have stopped.'},
o={{{false,'Take it back'},function(e,l)return a3(e,l,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{false,'Give him the other half too'},{satiety=-14,resp=6},{false,'He was taken aback. The next day he brought sugar.'}},{{false,'Call the guards'},{guard=10,resp=-16},{false,'The bread was returned. The talk at the table stopped for a long time.'}}}},
jail_letter={jail=true,t={false,'A letter'},x={false,'The envelope was opened and glued crookedly. The hand is familiar, two lines are blacked out, but the rest is all yours: it rains at home, the neighbour has a goose, they are waiting.'},
o={{{false,'Reread it and answer'},{stress=-14,mood=12},{false,'The answer took three evenings. The part about the goose came out best.'}},{{false,'Read it aloud to the cell'},{resp=8,stress=-8},{false,'Everyone worried about the goose. His name was put to a vote.'}}}},
jail_shiv={jail=true,t={false,'The search'},x={false,'At night they turned the whole cell over. Under your mattress is a shiv. You see it for the first time, and the man with the anchor is for some reason studying the ceiling.'},
o={{{false,'Take the blame'},{days=7,resp=22,guard=-14},{false,'The punishment cell, cold, hot water twice a day. But your back is now covered.'}},{{false,'"It is not mine"'},{guard=-4,resp=2,stress=8},{false,'They did not believe you, but could not prove it.'}},{{false,'Point at your neighbour'},{guard=14,resp=-26,health=-8},{false,'You were moved to another cell. The rumour got there first.'}}}},
jail_chess={jail=true,t={false,'A game with the governor'},x={false,'The prison governor wants a chess partner. Everyone refused: winning is dangerous, losing is a shame. The board is set.'},
o={{{false,'Play fair'},function(e,l)local E=A(12)<=e.stats[4];return C.fx(e,E and{guard=16,resp=8}or{guard=8,mood=4},l)..(E and b(false,' Mate in thirty. He was silent for a minute, then asked for a rematch.')or b(false,' You lost beautifully. He appreciated it.'))end},{{false,'Let him win'},{guard=10,mood=-4},{false,'He noticed. But he was pleased.'}},{{false,'Refuse'},{resp=5},{false,'The cell approved. The board stood empty until evening.'}}}},
jail_card={jail=true,t={false,'Cards made of bread'},x={false,'The pack is moulded from bread and coloured with beet. At stake are sugar, socks and a place in the shower queue.'},
o={{{false,'Sit down to play'},function(e,l)local E=A(2)==1;return C.fx(e,E and{resp=8,satiety=12}or{satiety=-8,stress=4},l)..(E and b(false,' You won the queen of spades and ate her.')or b(false,' The socks are gone. They were good socks.'))end},{{false,'Be the judge'},{resp=6,stress=-4},{false,'The judge sleeps best of all.'}}}},
jail_riot={jail=true,t={false,'The riot'},x={false,'Bowls are flying out of the canteen. Someone set fire to a mattress, someone opened a door. The guards fell back to the gate and are forming up.'},
o={{{false,'Pull a wounded guard out'},{guard=30,days=-10,resp=-8,health=-4},{false,'He shook your hand through the bars. The papers went upstairs.'}},{{false,'Lock yourself in and wait'},{stress=8},{false,'By morning it smelled of smoke and porridge.'}},{{false,'Be in front'},{resp=28,guard=-30,days=14,health=-10},{false,'You held out one night. It will be told about for longer.'}}}},
jail_teach={jail=true,t={false,'Letters'},x={false,'The old man on the next bunk confessed in a whisper: he cannot read. For forty years others read to him, and he suspects they lied.'},
o={{{false,'Teach him in the evenings'},{craft={13,6},resp=10,mood=10},{false,'The first thing he read was his own sentence. "Nicely put," he said.'}},{{false,'Read to him yourself'},{resp=5,stress=-6},{false,'You read honestly. Even the dull parts.'}}}},
jail_deal={jail=true,t={false,'An offer'},x={false,'A man in a good coat came to visit, though you do not know him. "When you get out, you will carry a suitcase. Once. Until then nobody here will touch you."'},
o={{{false,'Agree'},{cash=18,resp=20,guard=-8,stress=6},{false,'You were handed cigarettes and somebody else\'s surname.'}},{{false,'Refuse'},{stress=4,mood=4},{false,'He was not offended. He made a note.'}}}},
})C.add({jail_back={jail=true,t={false,'Here again'},x={false,'The eldest with the anchor was not even surprised. "We kept your bunk. The pillow we lost at cards." Your notches are still on the wall.'},
o={{{false,'Embrace the old hands'},{resp=12,mood=4},{false,'They poured you tea as black as a sentence.'}},{{false,'Win the pillow back'},function(e,l)local E=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return C.fx(e,E and{resp=14,stress=-6}or{resp=2,satiety=-6},l)..(E and b(false,' The pillow came back, and a blanket with it.')or b(false,' Now the blanket is not yours either.'))end},{{false,'Lie facing the wall'},{stress=-4,guard=4},{false,'The notches had to go on.'}}}},
jail_rat={jail=true,t={false,'Matilda the rat'},x={false,'A rat comes every evening, sits by the door and listens. The cell argues whether she informs or is just bored.'},
o={{{false,'Share a crust'},{satiety=-5,mood=12},{false,'On the third evening she brought a button. The governor\'s.'}},{{false,'Teach her to carry notes'},function(e,l)local E=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return C.fx(e,E and{resp=16,mood=6}or{mood=2},l)..(E and b(false,' The post is running. She charges cheese.')or b(false,' She ate the note. Apparently after reading it.'))end}}},
jail_tooth={jail=true,t={false,'A tooth'},x={false,'Your neighbour\'s cheek is swollen. The doctor comes on Thursday; today is Friday. There are a thread, a door and six advisers.'},
o={{{false,'Do it yourself'},{craft={12,4},resp=12,stress=4},{false,'The tooth flew into the corridor. The guards raised the alarm.'}},{{false,'Demand a doctor'},{guard=-6,resp=8},{false,'The whole cell banged. The doctor came in slippers.'}}}},
jail_choir={jail=true,t={false,'The choir'},x={false,'The priest is gathering a choir. There are no tenors, only two burglars and one very loud swindler.'},
o={{{false,'Sing'},{craft={25,4},guard=8,mood=8},{false,'A pane cracked on the high note. The bars, sadly, did not.'}},{{false,'Turn the pages'},{guard=5,stress=-4},{false,'You turned two at once. Nobody noticed.'}}}},
jail_wall={jail=true,t={false,'Knocking in the wall'},x={false,'Someone taps letters behind the wall. The same word for three nights.'},o={{{false,'Work the word out'},function(e,l)local E=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if E then h.dig=J(100,h.dig+12)end;return E and b(false,'"Third brick from the left." The brick is indeed loose.')or b(false,'It says "porridge". Perhaps he is simply hungry.')end},{{false,'Knock back'},{mood=10,stress=-4},{false,'You traded a joke. Both laughed, through a metre of brick.'}},{{false,'Tell the guards'},{guard=14,resp=-18},{false,'The knocking stopped. The silence was worse.'}}}},
jail_cook={jail=true,t={false,'The cook is ill'},x={false,'The cook fell ill after tasting his own. In the kitchen: three hundred bowls, a sack of groats and half an onion.'},
o={{{false,'Take the cauldron'},{craft={20,6},resp=12,satiety=18,guard=6},{false,'Even the watchtower asked for seconds.'}},{{false,'Carry off the onion'},{resp=6,satiety=6},{false,'It was divided with a thread, into eight.'}}}},
jail_tailor={jail=true,t={false,'The governor\'s uniform'},x={false,'The governor has grown stout and the parade is tomorrow. He stands in the corridor holding his trousers.'},
o={{{false,'Let out the seams'},{craft={2,5},guard=16},{false,'At the parade he breathed. For the first time in a year.'}},{{false,'Sew a complaint into the lining'},{resp=18,guard=-6,mood=10},{false,'The inspector found it while hanging the coat up. They began to salt the porridge.'}}}},
jail_snow={jail=true,t={false,'The yard'},x={false,'Shovels were handed out at exercise. The yard is small, the sky is large, and the guard is colder than you.'},
o={{{false,'Work with a will'},{health=4,guard=6,stress=-8},{false,'Your hands remembered they were hands.'}},{{false,'Build the governor'},{resp=12,guard=-4,mood=8},{false,'A good likeness, the belly above all. He came to see it himself.'}}}},
jail_judge={jail=true,t={false,'The judge next door'},x={false,'The new neighbour used to be a judge. He says he jailed people for less, and asks for the upper bunk.'},
o={{{false,'Give it up for law lessons'},{craft={14,8},resp=-2},{false,'He went through your case for two evenings and found three mistakes. Two of them yours.'}},{{false,'Put him on trial'},{resp=14,mood=8},{false,'He was sentenced to mop the floor. He did not appeal.'}}}},
jail_boots={jail=true,t={false,'Boots'},x={false,'A man is leaving and his boots stay. Good ones, with hardly any history. Everyone is looking at them.'},
o={{{false,'Wrestle for them'},function(e,l)return a3(e,l,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{false,'Propose drawing lots'},{resp=8},{false,'The man with the wooden leg won. He took one.'}}}},
jail_doctor={jail=true,t={false,'The sick ward'},x={false,'The doctor is tired and kind. "Any complaints?" There are clean sheets there and a window on the river.'},
o={{{false,'Cough convincingly'},function(e,l)local E=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return C.fx(e,E and{health=10,stress=-12}or{guard=-5,stress=3},l)..(E and b(false,' A week by the river. The steamers hooted for you personally.')or b(false,' "A stage cough, fifth row," the doctor wrote.'))end},{{false,'Help him with the sick'},{craft={12,6},guard=10},{false,'He taught you to bandage and to keep quiet.'}}}},
jail_paint={jail=true,t={false,'The portrait'},x={false,'A guard asks you to draw his bride from a description. The description is: "beautiful".'},o={{{false,'Draw her'},{guard=12,mood=6},{false,'The bride said it was like her. The wedding was not called off.'}},{{false,'Take payment in bread first'},{satiety=16,resp=6},{false,'Four of you drew it. The nose was a joint effort.'}}}},
jail_bird={jail=true,t={false,'A bird in the corridor'},x={false,'A jackdaw flew into the block and cannot find the way out. The whole prison is silently on her side.'},
o={{{false,'Let her out by the laundry window'},{mood=14,resp=6},{false,'She flew. Nobody swore that evening.'}},{{false,'Remember where the window is'},function(e,l)h.dig=J(100,h.dig+10);return C.fx(e,{mood=4},l)..b(false,' The bird showed the way. All that remains is to be thinner.')end}}},
})local aV={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function h.has(c)local o=n.Cities()[c]return o and not o.ghost and(n.Countries()[o.country].cap==c or o.class>=3 and a.roll(c,611,3)==1)or false
end
function h.town(c)if not c or h.has(c)then return c end
local q,i=n.xy(n.cityHex(c));local bi,aW
for j,o in ipairs(n.Cities())do if o.country==n.Cities()[c].country and h.has(j)then local l,y=n.xy(n.cityHex(j));local t=(l-q)^2+(y-i)^2;if not aW or t<aW then bi,aW=j,t end end end
return bi or c
end
function h.enter(aN)local c=n.S(a.hero)local ax=aN>7 and h.town(c)or c
h.from=nil
if ax and ax~=c then
h.from=c
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=n.cityHex(ax);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();n.updateRoutes()aU.onArrive(ax);if a.Store.swapActiveTown then a.Store.swapActiveTown(ax)end
a.log(b(false,'Court'),b(false,'Your town has no prison. A barred railway car took you to ')..n.title(n.Cities()[ax])..'.')end
h.act,h.resp,h.guard,h.dig,h.total,h.served='quiet',15+J(25,(a.Under and a.Under.rank or 0)*10),50,0,aN,0
h.terms,h.asked,h.next=h.terms+1,-99,w()+8+A(4)C.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local d=a.Politics
if d then
for c,z in pairs(d.fame)do d.fame[c]=z<0 and z or X(z*0.45)end
if a.Mayor then a.Mayor.fall(b(false,'The sentence is in force: you are no longer mayor.'))end
end
for G,r in ipairs(aU.contacts)do r.trust=D(5,X((r.trust or 14)*0.75))end
if h.terms<=2 then C.push(h.terms==2 and'jail_back'or'jail_first',{})else h.next=w()+3 end
end
function h.parole()local e=a.person
if h.served*2<h.total then return false,b(false,'You may ask after half of the term.')end
if w()-h.asked<14 then return false,b(false,'The board meets every two weeks.')end
return B.tx(function()h.asked=w()local bI=S(h.guard-10+e.stats[5]*2+X(P.craftLevel(e,14)/3)-h.terms*8,3,92)if A(100)<=bI then
U.prisonDays=1
a.err=b(false,'The board agreed: you are free tomorrow.')else a.err=b(false,'The board refused. Work and good terms with the guards help.')end
return true
end)end
function h.escape()local e=a.person
return B.tx(function()local E=A(100)<=45+e.stats[2]*3+X(P.craftLevel(e,24)/4)if E then
local an=U.prisonDays
U.prisonDays=0
local c=n.S(a.hero)or 1
U.openCase(c,b(false,'Escape'),200,J(120,an+40),10)
if a.Past then a.Past.add(b(false,'Escaped from prison. This country is now looking for you.'),true)end
a.err=b(false,'You are out. Better cross the border within ten days.')
a.screen=n.S(a.hero)and'place'or'map'else
h.dig=20;h.guard=D(0,h.guard-30)U.prisonDays=J(160,U.prisonDays+25);h.total=h.total+25;e.health=D(8,e.health-10)a.err=b(false,'Caught at the wall. Term +25 days.')
end
return true
end)end
local function ar(e)if not a.jailed()then
if h.from and h.total>0 then local k=8;e.cash=e.cash+k;a.err=b(false,'You are free. This is ')..n.title(n.city(a.hero))..b(false,'; you were given $8 for the way home.');a.log(b(false,'Prison'),a.err);h.from=nil end
return
end
h.served=h.served+1
local l=h.act
local function aw(k)e.stress=S((e.stress or 0)+k,0,100)end
if l=='quiet'then aw(-4);if h.served%3==0 then h.guard=J(100,h.guard+1)end
elseif l=='work'then e.cash=e.cash+1;aw(-1);h.guard=J(100,h.guard+1);if h.served%4==0 then P.gainCraft(e,3,1)end
elseif l=='books'then aw(-3);if h.served%3==0 then P.gainCraft(e,h.served%2==0 and 14 or 13,1)end
elseif l=='gym'then aw(-2);P.heal(e,1);if h.served%4==0 then P.gainCraft(e,24,1)end;a.Odds.grow(1,3)elseif l=='gang'then
h.resp=J(100,h.resp+1);if h.served%2==0 then h.guard=D(0,h.guard-1)end
if h.served%5==0 then P.gainCraft(e,24,1)end
elseif l=='dig'then
h.dig=J(100,h.dig+4+X(e.stats[1]/4));aw(1)if A(100)<=(h.guard<35 and 5 or 3)then
U.prisonDays=J(160,U.prisonDays+20);h.total=h.total+20;h.dig,h.guard,h.act=0,D(0,h.guard-25),'quiet'
a.log(b(false,'Prison'),b(false,'The tunnel was found. Term +20 days.'))end
end
if h.resp<12 and A(12)==1 then e.health=D(8,e.health-6);aw(6);a.log(b(false,'Prison'),b(false,'At night they took your blanket and parcel.'))end
if w()>=h.next and U.prisonDays>2 and not C.q[1]then
h.told=h.told or{}local an={};for F,f in ipairs(aV)do if not h.told[F]then an[#an+1]=F end end
if#an==0 then h.told={};for F=1,#aV do an[F]=F end end
local F=an[A(#an)];local j=aV[F]
if C.push(j,{})then h.told[F]=1;h.last=j;h.next=w()+7+A(6)end
end
end
local function a_()local e=a.person
if not a.jailed()then a.screen=n.S(a.hero)and'place'or'map';return end
local t=U.prisonDays
a.header(b(false,'Prison of ')..n.title(n.city(a.hero)),b(false,'left ')..t..b(false,' days of ')..D(h.total,t+h.served)..(h.terms>1 and b(false,' · sentence number ')..h.terms or''))
a.bar(70,b(false,'Health'),e.health,100)a.bar(102,b(false,'Stress'),e.stress or 0,100)a.bar(134,b(false,'Respect'),h.resp,100)a.bar(166,b(false,'Guards'),h.guard,100)a.bold(16,202,b(false,'How the days are spent'),448,19)
for F,l in ipairs(bx)do
local i=230+(F-1)*60
local bp=h.act==l[1]a.card(8,i,464,55,function()B.tx(function()h.act=l[1]end)end)if bp then a.box(11,i+3,458,49);a.box(12,i+4,456,47)end
a.bold(20,i+5,(bp and'● 'or'')..H(l[2])..(l[1]=='dig'and h.dig>0 and' · '..h.dig..'%'or''),440,19)
a.text(20,i+30,H(l[3]),440,16)end
a.btn(8,598,228,56,b(false,'One day'),function()a.Week.advanceTurn(1)end)a.btn(244,598,228,56,t>7 and b(false,'A week')or b(false,'Serve the rest'),function()a.Week.advanceTurn(J(7,t))end)
if h.dig>=100 then a.btn(8,660,228,56,b(false,'Escape!'),function()a.confirm(b(false,'Escape tonight?'),b(false,'If caught, 25 more days. If you get away, this country will be looking for you.'),h.escape,b(false,'Run'))end)
else a.btn(8,660,228,56,b(false,'Ask for parole'),function()local E,V=h.parole();if not E then a.err=V end end)end
a.btn(244,660,228,56,b(false,'Menu'),a.go('menu'))a.text(16,728,b(false,'Life goes on outside. A record closes the town hall'),448,17)
a.text(16,750,b(false,'and public service for three years.'),448,17)end
local function al()h.from=nil;h.act,h.resp,h.guard,h.dig,h.total,h.served,h.terms,h.asked,h.next,h.last='quiet',15,50,0,0,0,0,-99,0,nil end
B.reg('prison',{
reset=al,day_step=ar,extra=function()return{a=h.act,r=h.resp,g=h.guard,d=h.dig,t=h.total,s=h.served,n=h.terms,k=h.asked,x=h.next,l=h.last,f=h.from}end,setExtra=function(q)al();h.from=q.f;h.act,h.resp,h.guard,h.dig,h.total,h.served,h.terms,h.asked,h.next,h.last=q.a or'quiet',q.r or 15,q.g or 50,q.d or 0,q.t or 0,q.s or 0,q.n or 0,q.k or-99,q.x or 0,q.l end,
screens={prison=a_},})
end
do
local a=B.V
local X,J,D,R,S=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,am=a.L,a.roll
local n,ae,aU,P,C,s=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local A=C.dice
local function H(v)return b(v[1],v[2])end
local function w()return a.elapsed or 0 end
local g={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=g
local az={{'care',{false,'Hospitals'},0.24,{3,22},3,'care'},{'edu',{false,'Schools'},0.20,{1,2},2,nil},
{'safe',{false,'Police and fire'},0.18,{4,11},2,'safe'},{'clean',{false,'Water and streets'},0.16,{16,17,18},2,'clean'},{'road',{false,'Roads'},0.10,nil,1,'road'},{'social',{false,'Benefits and shelters'},0.12,{23},3,nil},
}g.LINES=az
function g.level(c,aE)local y=g.budget[c];return y and y[aE]or 100 end
local function a1(o,M)if not M[4]or M[1]=='social'then return true end
for G,j in ipairs(M[4])do local ac=o.services[j];if ac and ac.count>0 then return true end end
return false
end
function g.cost(c,M,Z)local o=n.Cities()[c]if not a1(o,M)then return 0 end
local ag,k=0,0
for G,j in ipairs(M[4]or{})do if o.services[j]then k=k+1;ag=ag+a.Works.loss(c,j)end end
return R(s.potential(c)*0.92*M[3]*(Z or g.level(c,M[1]))/100*(k>0 and 1-0.8*ag/k or 1))
end
function g.spending(c)local k=0;for G,M in ipairs(az)do k=k+g.cost(c,M)end;return k+(g.debt>0 and s.mayorCid==c and 24 or 0)end
function g.change(c,aE,t)if s.mayorCid~=c then return false end
local bw=g.level(c,aE)local Z=S(bw+t,0,150)
if Z==bw then return false end
return B.tx(function()g.budget[c]=g.budget[c]or{}g.budget[c][aE]=Z~=100 and Z or nil
if t<0 then s.changeApproval(c,-2)end
ae.refresh();a.Town.touch()if Z==0 then a.log(b(false,'Mayor'),b(false,'Funding stopped: ')..aE..'.')end
return true
end)end
function g.mood(c)local k,o=0,n.Cities()[c]for G,M in ipairs(az)do
if a1(o,M)then k=k+M[5]*(g.level(c,M[1])-100)/100
elseif M[1]=='care'or M[1]=='edu'then k=k-0.5 end
end
return k+a.Works.mood(c)end
local function bJ(o,t)
local y=g.budget[o.id or 0]if not y or o.ghost then return end
for G,M in ipairs(az)do
local Z=y[M[1]]if Z then
local z=M[6]if z then t[z]=S((t[z]or 5)+R((Z-100)/25*(z=='care'and 0.9 or 0.7)),0,10)end
if Z<50 and M[4]then for G,j in ipairs(M[4])do local ac=o.services[j];if ac then ae.setOpen(o,j,Z==0 and 0 or math.ceil(ac.open/2))end end end
end
end
end
function g.deposit(c)return 50+(n.Cities()[c].class or 1)*35 end
function g.checks(c)local e=a.person
local a6=a.Past and a.Past.hero(e)or 0
local at=a6>0 and 35 or 45
local bK=not(e.traits and e.traits.record)or w()-(a.Past and a.Past.freed or 0)>=1095
return{{b(false,'school certificate'),(e.edu or 1)>=2},{b(false,'fame ')..s.getFame(c)..b(false,' of ')..at,s.getFame(c)>=at},{b(false,'half a year of work')..(a6>0 and b(false,' (not for a war hero)')or''),a6>0 or(e.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b(false,'you live in this town'),e.housing~='none'and e.homeCid==c},{b(false,'no record in the last 3 years'),bK},{b(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(false,'deposit ')..a.dollars(g.deposit(c)),e.cash>=g.deposit(c)},}end
function g.nominate(c)for G,r in ipairs(g.checks(c))do if not r[2]then return false,b(false,'Condition not met: ')..r[1]..'.'end end
if s.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if w()-s.lastRunDay<182 then return false,b(false,'Next election in ')..(182-w()+s.lastRunDay)..b(false,' days')end
return B.tx(function()local e=a.person
e.cash=e.cash-g.deposit(c)s.lastRunDay=w()g.camp={cid=c,day=w()+28,pts=0,deb=w()+12}
a.log(b(false,'Election'),b(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..ae.mayor(n.Cities()[c])..'.')return true
end)end
C.ext.appr=function(G,v)local r=s.mayorCid;if r>0 then s.changeApproval(r,v);return b(false,'Approval ')..(v>0 and'+'or'')..v..'%.'end end
C.ext.treas=function(G,v)local r=s.mayorCid;if r>0 then s.ensureCityGov(r);s.treasury[r]=s.treasury[r]+v;return b(false,'Treasury ')..(v>0 and'+$'or'-$')..math.abs(v)..'.'end end
C.ext.susp=function(G,v)g.susp=S(g.susp+v,0,100);return v>0 and b(false,'People may find out.')or nil end
C.ext.votes=function(G,v)if g.camp then g.camp.pts=g.camp.pts+v;return b(false,'Votes ')..(v>0 and'+'or'')..v..'.'end end
C.add({debate={t={false,'The debate'},x={false,'The hall is full, knitters in the front row. Your rival smiles: "And what exactly have you done for the town?" The hall turns to you.'},
o={{{false,'Quote the figures'},function(e,l)local E=A(12)<=e.stats[4];return C.fx(e,{votes=E and 8 or-3,stress=5},l)..(E and b(false,' The knitters put down their needles.')or b(false,' At the third figure somebody yawned.'))end},
{{false,'Make a joke'},function(e,l)local E=A(12)<=e.stats[5];return C.fx(e,{votes=E and 9 or-4},l)..(E and b(false,' Even your rival laughed. Then regretted it.')or b(false,' The joke was taken literally.'))end},
{{false,'Dig up his past'},{votes=4,fame=-3,stress=8},{false,'He dug up yours in reply. The hall was pleased with both.'}},{{false,'Speak of the war'},function(e,l)local ak=a.Past and a.Past.hero(e)or 0;return C.fx(e,{votes=ak>0 and 11 or e.vet and-5 or-6},l)..(ak>0 and b(false,' The hall stood up.')or e.vet and b(false,' Nobody wants to hear about a lost war.')or b(false,' They asked where you served. It was awkward.'))end}}},
m_bribe={t={false,'An envelope'},x={false,'A contractor praises the view and forgets an envelope on the desk. Inside are $120 and an estimate for a bridge priced as two.'},
o={{{false,'Take it'},{cash=120,susp=28,treas=-70},{false,'The bridge will be built. One. Probably.'}},{{false,'Return it before witnesses'},{appr=7,stress=4},{false,'The contractor said it was photographs. The witnesses wrote that down.'}},{{false,'Hand it to the treasury'},{treas=120,appr=3,susp=4},{false,'The accountant searched for a name for it. He chose "other".'}}}},
m_nurse={t={false,'White coats'},x={false,'The nurses came to your windows without shouting, with thermos flasks. That is worse than shouting. They want a raise and a new steriliser.'},
o={{{false,'Give $60 from the treasury'},{treas=-60,appr=8},{false,'They left you a flask. The tea was excellent.'}},{{false,'Promise by spring'},{appr=-3,stress=4},{false,'They wrote your promise down. With the date.'}},{{false,'Dismiss the leaders'},{appr=-12,treas=15},{false,'A week later there was nobody to give injections.'}}}},
m_smoke={t={false,'Black snow'},x={false,'Laundry dries grey in the riverside quarter. The plant gives a third of the taxes and half of the smoke. Its director is already in the waiting room, looking at his watch.'},
o={{{false,'Make them fit filters'},{appr=9,treas=-30},{false,'The snow turned white. So did the director.'}},{{false,'Take $80 for the treasury'},{treas=80,appr=-5},{false,'It is now called an "ecology fee".'}},{{false,'Buy everyone soap'},{treas=-12,appr=-1,mood=4},{false,'The soap ran out sooner than the smoke.'}}}},
m_dogs={t={false,'The dog question'},x={false,'A pack has taken over the market. Half the town demands its removal, the other half feeds it and has named every dog.'},
o={{{false,'Build a shelter · $40'},{treas=-40,appr=6},{false,'The woman who knows them all by name was made director.'}},{{false,'Give them to households'},{appr=4,energy=-8},{false,'You took one yourself. Temporarily. She disagrees.'}},{{false,'Do nothing'},{appr=-4},{false,'The leader of the pack now greets you at the hall as an equal.'}}}},
m_press={t={false,'The journalist'},x={false,'A young reporter asks how much the new fountain cost and why it looks like your father-in-law. The pencil is ready.'},
o={{{false,'Show him all the bills'},function(e,l)return C.fx(e,g.susp>20 and{appr=-10,susp=12}or{appr=8},l)..(g.susp>20 and b(false,' He found something extra in them.')or b(false,' The article was dull and honest. People believed you.'))end},{{false,'Throw him out'},{appr=-6,stress=4},{false,'The next day the fountain was on the front page.'}},{{false,'Offer him a post'},{susp=8,treas=-15},{false,'He accepted. And began to write noticeably worse.'}}}},
m_evict={t={false,'A house to be pulled down'},x={false,'A house where an old woman lives with her geraniums must go for a new street. The plan is signed, the tractor is warming up.'},
o={{{false,'Bend the street around it'},{treas=-35,appr=8},{false,'The street came out crooked and the prettiest in town.'}},{{false,'Move her somewhere better'},{treas=-20,appr=4},{false,'The geraniums rode in the front seat.'}},{{false,'Pull it down'},{appr=-10,treas=20},{false,'The street is straight. For some reason people walk it fast.'}}}},
m_party={t={false,'A guest from the capital'},x={false,'A minister is dropping in for an hour. They say he decides who gets money. They also say he loves fishing and hates speeches.'},
o={{{false,'Take him fishing'},{treas=90,energy=-10,mood=8},{false,'He caught a boot and was happy. The money came on Friday.'}},{{false,'Show him the hospital and the potholes'},{treas=50,appr=6},{false,'He honestly fell into a pothole. It helped.'}},{{false,'A parade and speeches'},{treas=-20,appr=2},{false,'He slept with his eyes open. A man of experience.'}}}},
})local aA={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function g.fall(ao)g.camp=nil
if s.mayorCid<=0 then return end
s.mayorCid=0;s.lastRunDay=w()a.person.jobTitle=nil
s.lastActionMsg=ao
g.susp,g.took,g.terms,g.debt=0,0,0,0
a.log(b(false,'Dismissed'),ao)end
function g.onCase(bj,aN)if g.camp then
g.camp=nil
a.log(b(false,'Election'),b(false,'You were struck off the ballot because of the criminal case.'))end
local c=s.mayorCid
if c<=0 then return end
s.changeApproval(c,-25)a.log(b(false,'Scandal'),b(false,'The papers: a case against the mayor, ')..a.lower(bj)..b(false,'. Approval -25%.'))if aN>=21 or s.approval[c]<35 then g.fall(b(false,'The council dismissed you pending trial: ')..a.lower(bj)..'.')end
end
function g.reelect(e,c)local G,G,aJ=s.ensureCityGov(c)local ag=S(R(aJ*0.82+8-g.susp/4)+A(9)-5,5,92)g.terms=g.terms+1
if g.terms>=3 then g.fall(b(false,'Three terms are the legal limit. The town thanks you.'));return end
if ag>=51 then
s.termWeeksLeft=52
a.log(b(false,'Election'),b(false,'Re-elected with ')..ag..'%.')if a.Past then a.Past.add(b(false,'Re-elected mayor: ')..ag..'%.')end
else g.fall(b(false,'The term is over and the election lost: ')..ag..'%.')end
end
local function ar(e,L)local r=g.camp
if not r then return end
if w()>=r.deb and not r.done and n.S(a.hero)==r.cid then r.done=1;C.push('debate',{c=r.cid})end
if w()>=r.day then
g.camp=nil
s.campPts=r.pts
if n.S(a.hero)~=r.cid then s.lastActionMsg=b(false,'You were not in town on election day and lost.');a.log(b(false,'Election'),s.lastActionMsg)
else s.runForMayor(r.cid,true)end
s.campPts=nil
if L then L.stopReason=s.lastActionMsg end
end
end
function g.week(e,c,L)local k=g.mood(c)if s.approval[c]>65 then k=k-1 end
if n.S(a.hero)~=c then g.away=g.away+1;if g.away>=2 then k=k-4 end else g.away=0 end
if g.debt>0 then g.debt=D(0,g.debt-21)end
g.susp=D(0,g.susp-1)if g.susp>8 and A(100)<=g.susp/4 then
a.EduLaw.openCase(c,b(false,'Bribery'),120+g.took*2,45,7)if L then L.stopReason=b(false,'Auditors found traces of bribes. A trial is set.')end
g.susp=0
return 0
end
if w()>=g.next and n.S(a.hero)==c and s.mayorCid==c then
local j=aA[A(#aA)]if j~=g.last and C.push(j,{c=c})then g.last=j;g.next=w()+12+A(12)end
end
return k
end
local function bP()local c=s.mayorCid
local e=a.person
if c<=0 or n.S(a.hero)~=c then a.screen='politics';return end
local o=n.Cities()[c]local ca,aI,aJ=s.ensureCityGov(c)local b6,b8,aQ=s.cityBudgetNumbers(c)local function W(aj)return function()local E,V=aj();if not E then a.err=V or b(false,'Not now.')end end end
a.header(b(false,'Town Hall: ')..n.title(o),b(false,'treasury ')..a.dollars(aI)..(aQ>=0 and' +'or' ')..aQ..b(false,'/wk · approval ')..aJ..'%')a.tabs({b(false,'Budget'),b(false,'Works'),b(false,'Affairs'),b(false,'The town')})
if a.filter==1 then
local i=206
for G,M in ipairs(az)do
local Z,bS=g.level(c,M[1]),a1(o,M)a.bold(14,i+4,H(M[2]),226,19)if bS then
for j=1,6 do local q=14+(j-1)*26;if Z>=j*25 then a.ink(q,i+33,22,12)else a.box(q,i+33,22,12)end end
a.text(176,i+29,Z..'%',64,18)
a.bold(240,i+16,'$'..g.cost(c,M),74,20,true)a.btn(318,i+4,74,48,'-',W(function()return g.change(c,M[1],-25)end))a.btn(398,i+4,74,48,'+',W(function()return g.change(c,M[1],25)end))else
a.text(14,i+30,b(false,'none in town, people travel'),296,16)
a.btn(318,i+4,154,48,b(false,'Build'),function()a.filter=2 end)end
a.line(14,i+57,466,i+57)i=i+61
end
a.bold(14,i+12,b(false,'Tax ')..ca..'%',226,20)a.btn(244,i+4,110,48,'-2%',W(function()return s.adjustTax(c,-2)end))a.btn(362,i+4,110,48,'+2%',W(function()return s.adjustTax(c,2)end))
i=i+60
a.text(14,i,b(false,'taxes $')..b6..b(false,' · spending $')..b8..b(false,' · result ')..(aQ>=0 and'+'or'')..aQ..b(false,' a week'),452,18)local a9=g.mood(c)a.wrap(b(false,'Mood from the budget: ')..(a9==0 and'0'or(a9>0 and'+'or'')..string.format('%.1f',a9))..b(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),i+26,444,22,3)
elseif a.filter==2 then
local i=206
local b0,l,y=a.Town.menu(c,0,7,606)local bs=a.Town.site(c)for f=l,y do
local V=b0[f]local p=V[1]local ac=type(p)=='number'and(o.services[p]or o.business[p])local aL,aT=0,nil
for G,x in pairs(a.Town.own[c]or{})do if x.k=='m'and x.s==tostring(p)then if x.w then aT=J(aT or 99,x.w)else aL=aL+1 end end end
local bm=p=='park'and aL+((o.class or 1)>=2 and not(a.Works.gone[c]or{})['park:1']and 1 or 0)or D(ac and ac.open or 0,aL)a.bold(14,i+3,H(V[2]),300,19)a.text(14,i+28,(aT and(b(false,'building, weeks: ')..aT)or(bm>0 and b(false,'have: ')..bm or b(false,'none')))..' · '..H(V[5]),316,16)
local aO=bs and a.Works.plan(c,bs,'build',tostring(p),'city')a.btn(336,i+2,136,48,aO and a.dollars(a.Works.usual(c,aO))or b(false,'no land'),function()if aO then a.Works.tender(aO)else a.err=b(false,'There is no free land left: something must go.')end
end)a.line(14,i+53,466,i+53)i=i+56
end
a.btn(8,664,228,56,b(false,'Plan: raze, repair'),function()a.Town.show(c)end)a.btn(244,664,228,56,b(false,'All buildings'),function()a.Town.cid=c;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b(false,'Approval'),aJ,100)a.text(16,246,b(false,'Weeks to the election: ')..s.termWeeksLeft..b(false,' · salary $')..s.mayorSalary()..b(false,'/wk · term ')..(g.terms+1)..b(false,' of 3'),448,17)
local i=276
local function y(bZ,aj)a.btn(8,i,464,54,bZ,aj);i=i+60 end
y(b(false,'Receive citizens · 3 h · approval +4'),W(function()if w()-g.meet<7 then return false,b(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return B.tx(function()g.meet=w();s.changeApproval(c,4);P.gainCraft(e,16,2);e.stress=J(100,(e.stress or 0)+5);a.err=b(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))y(b(false,'Ask the capital for money · 2 h'),W(function()if w()-g.grant<90 then return false,b(false,'Once in three months. Wait ')..(90-w()+g.grant)..b(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return B.tx(function()g.grant=w()local E=A(100)<=35+X(P.craftLevel(e,16)/2)+e.stats[5]*2
local k=120+(o.class or 1)*110
if E then s.treasury[c]=aI+k;a.err=b(false,'The capital gave ')..a.dollars(k)..'.'else a.err=b(false,'The capital replied: "Hold on."')end
return true
end)end))y(g.debt>0 and b(false,'Town loan: left ')..a.dollars(g.debt)or b(false,'Take a town loan of $600'),W(function()if g.debt>0 then return false,b(false,'Repaid at $24 a week.')end
return B.tx(function()g.debt=690;s.treasury[c]=aI+600;a.err=b(false,'The treasury is refilled. Repay $24 a week.');return true end)end))y(b(false,'Take $60 from the treasury for yourself'),function()
a.confirm(b(false,'Dip into the treasury?'),b(false,'The money is yours, but auditors may find the trail. Then a trial, dismissal and up to a month and a half in jail.'),W(function()
if aI<60 then return false,b(false,'The treasury is empty.')end
return B.tx(function()s.treasury[c]=aI-60;e.cash=e.cash+60;g.took=g.took+60;g.susp=J(100,g.susp+22);a.err=b(false,'Nobody noticed. It seems.');return true end)
end),b(false,'Take'))end)y(b(false,'Resign'),function()a.confirm(b(false,'Resign as mayor?'),b(false,'No election for half a year.'),function()B.tx(function()g.fall(b(false,'You resigned of your own accord.'))end);a.screen='politics'end,b(false,'Resign'))
end)if s.lastActionMsg then i=a.wrap(s.lastActionMsg,i+6,444,22,3)end
a.wrap(b(false,'Below 22% approval or -$300 the council removes you. Two weeks out of town cost votes too.'),D(i+6,660),444,21,3)
else
local t=o.d
local i=212
local function aS(k,v)a.bold(16,i,k,170,19);for j=1,10 do local q=190+(j-1)*22;if j<=v then a.ink(q,i+4,18,14)else a.box(q,i+4,18,14)end end;a.bold(416,i,tostring(v),50,20,true);i=i+36 end
aS(b(false,'Health care'),t.care);aS(b(false,'Cleanliness'),t.clean);aS(b(false,'Safety'),t.safe);aS(b(false,'Roads'),t.road)
i=i+6
local function aG(l,y)a.text(16,i,l,270,18);a.bold(280,i,tostring(y),186,19,true);i=i+30 end
aG(b(false,'People'),a.num(t.pop));aG(b(false,'Looking for work'),a.num(t.seek));aG(b(false,'Poor'),a.num(t.poor));aG(b(false,'Firms'),a.num(o.firms))
aG(b(false,'Born and died a year'),a.num(t.births)..' / '..a.num(t.deaths))local K,O=a.Past.ruinText(c)if K then i=a.wrap(b(false,'The town is recovering: ')..K..'.',i+4,444,22,2)end
a.btn(8,648,228,60,b(false,'Town plan'),function()a.Town.show(c)end)
a.btn(244,648,228,60,b(false,'All figures'),function()a.Town.cid=c;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function al()g.budget,g.camp,g.susp,g.took,g.terms,g.next,g.meet,g.grant,g.debt,g.away,g.last={},nil,0,0,0,0,-99,-99,0,0,nil end
B.reg('mayor',{reset=al,day_step=ar,city_mod=bJ,extra=function()return{b=g.budget,c=g.camp,s=g.susp,t=g.took,n=g.terms,x=g.next,m=g.meet,g=g.grant,d=g.debt,a=g.away,l=g.last}end,setExtra=function(q)al()g.budget,g.camp,g.susp,g.took,g.terms,g.next,g.meet,g.grant,g.debt,g.away,g.last=q.b or{},q.c,q.s or 0,q.t or 0,q.n or 0,q.x or 0,q.m or-99,q.g or-99,q.d or 0,q.a or 0,q.l
if next(g.budget)and#n.Cities()>0 then ae.refresh()end
end,deal_cards=function(ah)if g.camp then ah[#ah+1]={b(false,'Mayoral election in ')..D(0,g.camp.day-w())..b(false,' days · for you ')..s.pollSupport(g.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=bP},})
end
do
local a=B.V
local X,J,D,R,S=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,am=a.L,a.roll
local n,ae,bz,N,au,s,g,aa,C=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function H(v)return b(v[1],v[2])end
local function w()return a.elapsed or 0 end
local A=C.dice
local d={}a.Power=d
local function al()d.st,d.dirt,d.honor,d.next,d.know,d.fell,d.no,d.app,d.perm,d.deny,d.trail,d.deal,d.pick,d.ch,d.sack,d.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
al()function d.epoch(c)return c and d.fell[c]or 0 end
function d.law(c)return am(n.Cities()[c].country or 1,971,10)end
function d.takes(c)local o=n.Cities()[c]if not o or o.ghost or s.mayorCid==c then return false end
local aF,aH=d.law(c),o.d and o.d.safe or 5
if aF>=8 or aH>=9 then return false end
return am(c*61+d.epoch(c),972,60)+(8-aF)*5+(8-aH)*3>=44
end
local bA={{false,'weak'},{false,'so-so'},{false,'strict'}}function d.lawWord(c)local k=d.law(c);return H(bA[k<=3 and 1 or k<=7 and 2 or 3])end
local function bq(c,bG)local k=5+d.law(c)*3+(n.Cities()[c].d.safe or 5);return S(bG and X(k/2)or k,3,45)end
d.risk=bq
local function b4(c,F)local b1=au.razeMan(N.plan(c)[F])return R((n.Cities()[c].class or 1)*18+b1*2*au.wage(c)*0.35+au.anger(c,F)*7)
end
function d.price(c,f)local o=n.Cities()[c]local r=o.class or 1
local k=f.k=='chief'and 30+r*25 or f.k=='roof'and 40+r*40 or f.k=='plot'and b4(c,f.i)or f.k=='case'and R(a.EduLaw.legalCase.fine*0.8+a.EduLaw.legalCase.prisonDays*6+40)or(30+(o.class or 1)*30)*(f.f==4 and 2 or 1)+D(0,60-d.chance(c,f.f,f.b,f.d))*2
return D(20,R(k/5)*5)end
function d.take(c,F,b2)local x=N.plan(c)[F]local K={k='lot',c=b2}if x.t=='obj'then K.b,K.bk='bld',x.k
elseif x.t=='park'or x.t=='church'or x.t=='bank'or x.t=='club'then K.b,K.bk='bld',x.t
elseif x.t=='own'and x.o.k=='m'then K.b,K.bk='bld',tonumber(x.o.s)or x.o.s
elseif x.t=='own'and x.o.k=='clear'then K.b=nil
elseif x.t=='free'then K.b=nil
elseif N.LAND[x.t]then K.b=x.t
else return false end
au.drop(c,x)N.own[c]=N.own[c]or{}N.own[c][F]=K
N.touch();ae.refresh()return true
end
function d.forSale(x)
return x.t=='obj'and ae.private(x.k)end
function d.unseat(c)d.fell[c]=(d.fell[c]or 0)+1;d.no[c]=nil;if d.app and d.app.c==c then d.app=nil end end
function d.canAsk(c,F)local x=N.plan(c)[F]if s.mayorCid==c then return false end
return x.t=='obj'and not(x.k>=5 and x.k<=8 or x.k==14)or x.t=='park'or x.t=='church'or x.t=='own'and x.o.k=='m'and not x.o.w
end
function d.buyPrice(c,F)local x=N.plan(c)[F]local o=n.Cities()[c]local b_=(bz.homePrice(o)or 400)*0.06*a.Ward.land(c,F)local ac,bL=N.grade(c,x.k,x.u)local bH=(x.k==13 and 1500 or x.k==21 and 4200 or 420)*(bL and 0.4 or 0.6+ac*0.05)
return R((b_+bH)/5)*5
end
function d.buy(c,F)local x,e=N.plan(c)[F],a.person
if not d.forSale(x)then return false,b(false,'This building is not for sale.')end
local k=d.buyPrice(c,F)if e.cash<k then return false,b(false,'You are short of ')..a.dollars(k-e.cash)..'.'end
return B.tx(function()e.cash=e.cash-k
a.log(b(false,'Land'),b(false,'Bought together with the plot: ')..ae.placeName(x.k)..', '..a.dollars(k)..'.')return d.take(c,F,k)end)end
function d.shut(c,F)local x=N.plan(c)[F]
local f=x.t=='own'and x.o
if not f or f.k~='firm'then return false end
local z,k=au.firm(f.f)if not z then return false end
return B.tx(function()if(z.acqK or 0)>0 then au.drop(c,{t='obj',k=z.acqK,u=z.acqU})end
local b7=aa.retail(z)aa.closeAndSellFirm(k)
N.own[c][F]={k='lot',b='bld',bk=b7 and 19 or 13,c=N.landPrice(c,F)or 20}for I,u in pairs(N.own[c])do if u.f==z.id and u.k~='lot'then N.own[c][I]={k='lot',b='bld',bk=13,c=20}end end
N.touch()return true
end)end
local function a5(k)return k<=50 and 1 or k<=80 and 1.8 or 4 end
function d.chiefEra(c)return X((a.year+am(c,975,4))/4)*100+d.epoch(c)*10+(d.sack[c]or 0)%10 end
function d.chief(c)return ae.mayor({originId=c*23+d.chiefEra(c)%9973})end
function d.chiefTakes(c)local o=n.Cities()[c]if not o or o.ghost then return false end
local aF,aH=d.law(c),o.d and o.d.safe or 5
if aF>=9 or aH>=10 then return false end
return am(c*67+d.chiefEra(c),976,60)+(8-aF)*4+(8-aH)*3>=36
end
function d.knownChief(c)local r=d.ch[c];if r and r.e==d.chiefEra(c)and r.k then return r.k==1 end end
function d.chiefFee(c)return R((4+(n.Cities()[c].class or 1)*4)*a5(am(c*71+d.chiefEra(c),977,100)))end
function d.paid(c)return a.Street and a.Street.get().cop[c]and true or false end
function d.roofed(c)local K=d.roof[c];if K and K.e==d.epoch(c)and K.t>w()then return K.t-w()end end
local function T(f)return f.k=='chief'end
local function bt(c,f)if T(f)then return d.chiefTakes(c)end;return d.takes(c)end
local function bY(c,f)if T(f)then return d.knownChief(c)end;return d.known(c)end
local function aP(c,f,v)
if T(f)then d.ch[c]={e=d.chiefEra(c),k=v,no=d.ch[c]and d.ch[c].no}else d.know[c]={d.epoch(c),v}end
end
local function av(c,f)if T(f)then return d.chief(c)end;return ae.mayor(n.Cities()[c])end
local function bN(c,f)if T(f)then local r=d.ch[c];return r and r.e==d.chiefEra(c)and r.no or-999 end;return d.no[c]or-999 end
local function br(c,f)if T(f)then local r=d.ch[c]or{};d.ch[c]={e=d.chiefEra(c),k=r.e==d.chiefEra(c)and r.k or nil,no=w()}else d.no[c]=w()end
end
function d.need(c,f)local ac=T(f)and a5(am(c*71+d.chiefEra(c),977,100))or a5(am(c*59+d.epoch(c),974,100))
return D(20,R(d.price(c,f)*ac/5)*5)end
local function bT(c,f,k)return S(R(bq(c)*d.need(c,f)/D(1,k)),3,45)end
function d.offer(c,f,k)local e=a.person
if e.cash<k then return false,b(false,'You are short of ')..a.dollars(k-e.cash)..'.'end
if w()-bN(c,f)<60 then return false,b(false,'You have been shown the door. Wait a couple of months.')end
if(f.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return B.tx(function()local ap,at=av(c,f),d.need(c,f)
f.n=(f.n or 0)+1
if not bt(c,f)then
aP(c,f,0);br(c,f)s.addFame(c,-5)if A(100)<=20+d.law(c)*5 then
a.EduLaw.openCase(c,b(false,'Attempted bribery'),R(J(k,400)/2),15,7)d.msg=T(f)and ap..b(false,' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
or ap..b(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else d.msg=ap..b(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
a.log(T(f)and b(false,'Police')or b(false,'Town Hall'),b(false,'The bribe was refused.'))return true
end
if k<at then
aP(c,f,1)if f.n>=4 or k<at*0.2 and f.n>=2 then
br(c,f)d.msg=ap..b(false,' stands up: "We are wasting public time." Better stay away for a couple of months.')
else
f.say=k<at*0.35 and b(false,'"Is this for tea? I do not drink tea." The sum offended him.')or k<at*0.7 and b(false,'"I am hard of hearing. Speak louder, much louder."')
or b(false,'"I almost heard you. Just a little louder."')end
return true
end
e.cash=e.cash-k
aP(c,f,1)if f.k=='plot'then d.take(c,f.i,k)elseif f.k=='permit'then d.perm[d.key(c,f.f,f.b)]={t=w()+180,d=f.d};if d.app and d.app.c==c then d.app=nil end
elseif f.k=='case'then a.EduLaw.legalCase=nil
elseif f.k=='roof'then d.roof[c]={e=d.epoch(c),t=w()+180}elseif T(f)then local _=a.Street.get();_.cop[c]=d.chiefEra(c);local bn=n.Cities()[c].country;_.heat[bn]=D(0,(_.heat[bn]or 0)-20)end
d.trail[#d.trail+1]={c=c,s=k,r=bT(c,f,k),w=12,h=T(f)and 1 or nil}d.msg=ap..(f.k=='plot'and b(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or f.k=='permit'and b(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or f.k=='roof'and b(false,' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
or T(f)and b(false,' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ')..a.dollars(d.chiefFee(c))..'.'
or b(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))a.log(T(f)and b(false,'Police')or b(false,'Town Hall'),(T(f)and b(false,'You came to terms with the police chief: ')or b(false,'You came to terms with the mayor: '))..a.dollars(k)..'.')
return true
end)end
function d.ask(c,f)local e=a.person
if e.cash<5 then return false,b(false,'You need $5 for drinks.')end
if not a.Week.spend(120)then return false,a.err end
return B.tx(function()e.cash=e.cash-5
aP(c,f or{},bt(c,f or{})and 1 or 0)
return true
end)end
function d.known(c)local j=d.know[c];if j and j[1]==d.epoch(c)then return j[2]==1 end end
function d.go(f)d.deal=f;d.msg=nil;a.screen='bribe'end
local function bO()local c,f,e=n.S(a.hero),d.deal,a.person
if not c or not f or s.mayorCid==c and not T(f)or f.k=='case'and not a.EduLaw.legalCase and not d.msg then a.screen=c and'place'or'map';return end
local o=n.Cities()[c]local aK=f.back or f.k=='plot'and'town'or f.k=='permit'and'permit'or'place'a.header(b(false,'A talk without witnesses'),n.title(o))local ap,j=av(c,f),bY(c,f)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=ap,cid=c,craftId=T(f)and 24 or 16,slot=T(f)and 71 or 70},nil)
a.bold(136,78,(T(f)and b(false,'Police chief ')or b(false,'Mayor '))..ap,334,20)a.text(136,108,j==nil and b(false,'Takes money or not: unknown')or j and b(false,'They say: takes. And is building a villa')or b(false,'They say: honest. A pity'),334,17)
a.text(136,134,b(false,'Order in the country: ')..d.lawWord(c),334,17)a.text(136,160,b(false,'In the town ')..o.d.safe..'/10 · '..b(false,'you have ')..a.dollars(e.cash),334,17)if d.msg then
local i=a.wrap(d.msg,216,444,27)
a.btn(8,D(380,i+24),464,68,b(false,'Go on'),function()d.msg,d.deal=nil,nil;a.screen=f.k=='permit'and not f.back and'business'or aK end)a.bottom(function()d.msg,d.deal=nil,nil;a.screen=aK end)return
end
if T(f)and d.paid(c)then
a.wrap(b(false,'"All quiet, the town is asleep. And you go along." Every week it costs ')..a.dollars(d.chiefFee(c))..'.',216,444,27)
a.btn(8,400,464,62,b(false,'Stop paying'),function()B.tx(function()a.Street.get().cop[c]=nil;return true end)end)a.bottom(a.go(aK));return
end
local bd=f.k=='plot'and b(false,'You need the whole plot, to be cleared: ')..N.nameOf(c,f.i)or f.k=='case'and b(false,'You need the case closed: ')..a.lower(a.EduLaw.legalCase.charge)
or f.k=='permit'and b(false,'You need a permit: ')..d.title(f.f,f.b)or f.k=='roof'and(d.roofed(c)and b(false,'Already covers you, days left: ')..d.roofed(c)..b(false,'. You may extend it')or b(false,'Let him not notice your illegal business for half a year'))
or b(false,'Let the police look the other way: fewer raids, less searching')local i=a.wrap(f.say or bd..'.',208,444,24,3)local l,y=a.Odds.guess(d.need(c,f),c*83+(T(f)and 1 or 2))
i=a.wrap(l and j~=false and b(false,'You would say such a person wants ')..a.dollars(l)..b(false,' to ')..a.dollars(y)..'.'or b(false,'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'),D(i+4,262),444,21,2)
local function W(aj)return function()local E,V=aj();if not E then a.err=V or b(false,'Not now.')end end end
i=D(i+6,312)if j==nil then a.btn(8,i,464,52,b(false,'Ask around first · 2 h, $5'),W(function()return d.ask(c,f)end))end
f.sum=S(f.sum or 50,5,D(5,e.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(f.sum),448,30,true)local cb=e.cash>=15000 and 100 or e.cash>=1500 and 10 or 5
for I=0,2 do local k=cb*({1,5,20})[I+1]a.btn(8+I*156,428,152,50,'+'..k,function()f.sum=f.sum+k end)
a.btn(8+I*156,482,152,50,'-'..k,function()f.sum=D(5,f.sum-k)end)end
a.btn(8,540,464,64,b(false,'Put into the envelope ')..a.dollars(f.sum),function()if(f.n or 0)>0 then W(function()return d.offer(c,f,f.sum)end)();return end
a.confirm(b(false,'Offer a bribe?'),a.dollars(f.sum)..b(false,'. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'),W(function()return d.offer(c,f,f.sum)end),b(false,'Offer'))
end)a.wrap(b(false,'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'),612,444,21,4)
a.bottom(a.go(aK))end
local bC={3,1,1,1,2}function d.key(c,z,y)return c..':'..z..':'..y end
function d.needs(z)return z==3 or z==4 or z==5 end
function d.title(z,y)return a.lower(b(aa.FORMATS[z][2],aa.FORMATS[z][3]))..', '..a.lower(aa.branchName(y))end
function d.granted(c,z,y)local q=d.perm[d.key(c,z,y)];return q and q.t>w()and q or nil end
function d.chance(c,z,y,t,aY)local o=n.Cities()[c]local r,k=o.class or 1,N.districts(o)local aB,bl=t==1 and k>1,t==k and k>1 or k==1
local aC=o.d or{}local b5=(aC.poor or 0)/D(1,aC.pop or 1)
local bX=(aC.seek or 0)/D(1,(aC.seek or 0)+(aC.work or 0))local O={}local function Q(v,bc,a0)v=R(v);if v~=0 then O[#O+1]={v,bc,a0}end;return v end
local p=62
p=p+Q(-bC[y]*(z==3 and 6 or 11)*(aB and 1.7 or bl and 0.6 or 1)*(aY and 0.4 or 1),'дым и грохот','smoke and noise')
p=p+Q(-(r-1)*(aB and 13 or bl and 2 or 6),aB and'центр богатого города'or'город небедный',aB and'the centre of a rich town'or'the town is not poor')p=p+Q(J(26,b5*45),'городу нужны деньги','the town needs money')p=p+Q(J(24,bX*170),'людям нужна работа','people need jobs')
local bb=a.Ward.info(c,t).wealth
if k>1 then p=p+Q((5-bb)*2,bb>5 and'район богатый'or'район бедный',bb>5 and'a rich district'or'a poor district')end
if aB and r>=2 then p=p+Q(-10,'жители центра напишут жалобу','the centre will complain')end
p=p+Q(J(8,s.getFame(c)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then p=p+Q(-12,'у вас судимость','you have a record')end
table.sort(O,function(q,i)return math.abs(q[1])>math.abs(i[1])end)return S(p,2,97),O
end
function d.fee(c)return 8+(n.Cities()[c].class or 1)*8 end
function d.filterCost(z)return R(aa.FORMATS[z][4]*0.22)end
function d.file(c,z,y,t,aY)local e,k=a.person,d.fee(c)if d.app then return false,b(false,'One paper is already being considered.')end
local j=d.key(c,z,y)if(d.deny[j..':'..t]or 0)>w()then return false,b(false,'Refused here. Again in ')..(d.deny[j..':'..t]-w())..b(false,' days, or another district.')end
if e.cash<k then return false,b(false,'You need ')..a.dollars(k)..'.'end
if not a.Week.spend(60)then return false,a.err end
return B.tx(function()e.cash=e.cash-k
d.app={c=c,f=z,b=y,d=t,k=aY and 1 or nil,t=w()+6+A(9)}a.log(b(false,'Papers'),b(false,'Application filed: ')..d.title(z,y)..'.')return true
end)end
function d.answer()local l=d.app
if not l then return end
d.app=nil
local j=d.key(l.c,l.f,l.b)local r,O=d.chance(l.c,l.f,l.b,l.d,l.k)local p
if A(100)<=r then d.perm[j]={t=w()+180,d=l.d,k=l.k};p=b(false,'Permit granted: ')..d.title(l.f,l.b)..b(false,'. Valid for half a year.')
else
d.deny[j..':'..l.d]=w()+60
local K;for G,q in ipairs(O)do if q[1]<0 then K=b(q[2],q[3]);break end end
p=b(false,'Refused: ')..d.title(l.f,l.b)..(K and b(false,'. Reason: ')..K or'')..'.'end
a.log(b(false,'Papers'),p)return p
end
function d.sign(c,z,y,t)
local r=d.chance(c,z,y,t)return B.tx(function()d.perm[d.key(c,z,y)]={t=w()+180,d=t}local k=4+X(D(0,70-r)/6)s.changeApproval(c,-k);g.susp=J(100,g.susp+12)a.err=b(false,'Signed. The town noticed: approval -')..k..'%.'
return true
end)end
function d.settle(z,q)local o=n.Cities()[z.cid]local t=S(q and q.d or 1,1,N.districts(o))local b3=N.plan(z.cid)local p=am(z.cid*7+z.id,973,36)for G,bd in ipairs({'free','field','wood','ruin','house'})do
for I=0,35 do
local F=(t-1)*36+(p+I-1)%36+1
if b3[F].t==bd then N.own[z.cid]=N.own[z.cid]or{};N.own[z.cid][F]={k='firm',f=z.id};N.touch();return F end
end
end
end
function d.open(c,z,y)local q=d.granted(c,z,y)if not q then return false,b(false,'A town permit is needed.')end
local a2=q.k and d.filterCost(z)or 0
if a.person.cash<aa.FORMATS[z][4]+80+a2 then return false,b(false,'You need ')..a.dollars(aa.FORMATS[z][4]+80+a2)..'.'end
local E,u=aa.openNew(c,z,80,nil,false,y)if not E then return false,u end
a.person.cash=a.person.cash-a2
d.perm[d.key(c,z,y)]=nil
d.settle(aa.firms[#aa.firms],q)return true
end
local function bQ()local c,f=n.S(a.hero),d.pick
local o=c and n.Cities()[c]if not o or o.ghost or not f then a.screen='business';return end
local k=N.districts(o)f.d=S(f.d or k,1,k)
local aq=aa.chosenBranch or 1
a.header(b(false,'A permit for production'),d.title(f.f,aq))local l=d.app
if l then
a.wrap(b(false,'The committee is considering: ')..d.title(l.f,l.b)..', '..n.title(n.Cities()[l.c])..b(false,'. The answer in days: ')..D(1,l.t-w())..'.',90,444,28)
if l.c==c and s.mayorCid~=c then a.btn(8,230,464,62,b(false,'Talk to the mayor'),function()d.go({k='permit',f=l.f,b=l.b,d=l.d})end)end
a.btn(8,304,464,62,b(false,'Withdraw the application'),function()B.tx(function()d.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local q=d.granted(c,f.f,aq)if q then
a.wrap(b(false,'The permit is here: ')..a.Ward.name(c,q.d or 1)..b(false,', days left ')..q.t-w()..b(false,'. The business will open in this district, the plot is set aside.')..(q.k and b(false,' The paper demands filters: another ')..a.dollars(d.filterCost(f.f))..'.'or''),90,444,27)
a.btn(8,260,464,70,b(false,'Open · ')..a.dollars(aa.FORMATS[f.f][4]+80+(q.k and d.filterCost(f.f)or 0)),function()local E,V=d.open(c,f.f,aq)if E then a.screen='business';a.filter=1;a.navFilter=true else a.err=V end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b(false,'Where to put it'),448,20)local Q=X(464/k)for j=1,k do
a.btn(8+(j-1)*Q,102,Q-4,54,k==1 and b(false,'By the village')or a.Ward.name(c,j),function()f.d=j end)if j==f.d then a.ink(14+(j-1)*Q,148,Q-16,5)end
end
a.btn(8,166,464,54,(f.k and'● 'or'○ ')..b(false,'Fit filters · ')..a.dollars(d.filterCost(f.f)),function()f.k=not f.k end)
local r,O=d.chance(c,f.f,aq,f.d,f.k)a.bar(236,b(false,'Chance'),r,100)local i=280
for j=1,J(5,#O)do a.bold(16,i,(O[j][1]>0 and'+'or'')..O[j][1],60,19);a.text(80,i,b(O[j][2],O[j][3]),384,19);i=i+28 end
i=432
local function W(aj)return function()local E,V=aj();if not E then a.err=V or b(false,'Not now.')end end end
a.btn(8,i,464,62,b(false,'File the application · 1 h, ')..a.dollars(d.fee(c)),W(function()return d.file(c,f.f,aq,f.d,f.k)end))if s.mayorCid==c then
a.btn(8,i+72,464,62,b(false,'Sign it yourself'),function()
a.confirm(b(false,'Sign it yourself?'),b(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()d.sign(c,f.f,aq,f.d)end,b(false,'Sign'))
end)else a.btn(8,i+72,464,62,b(false,'Talk to the mayor'),function()d.go({k='permit',f=f.f,b=aq,d=f.d})end)end
a.wrap(b(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),i+148,444,23,4)
a.bottom(a.go('business'))end
function d.clerk()local I=a.Jobs and a.Jobs.current;return I and I.craftId==16 and I or nil end
function d.office()return s.mayorCid>0 and'mayor'or d.clerk()and'clerk'or nil end
function d.dirty()return d.st=='take'end
local function bh(v)if s.mayorCid>0 then g.susp=S(g.susp+v,0,100)else d.dirt=S(d.dirt+v,0,100)end end
C.ext.dirt=function(G,v)bh(v);return v>0 and b(false,'People may find out.')or nil end
C.ext.honor=function(G,v)d.honor=d.honor+v end
C.ext.pay=function(G,v)local I=d.clerk();if I then I.weeklyPay=R(I.weeklyPay*(1+v/100));return b(false,'Pay +')..v..'%.'end end
C.add({g_permit={t={false,'A queue in the corridor'},x={false,'A sawmill owner has waited three weeks for a paper. Today he brought a cake. The cake is heavy and rustles.'},
o={{{false,'Take the cake'},{cash=45,dirt=14,honor=-3},{false,'The paper was found at once. There was no cream in the cake at all.'}},{{false,'Give him the paper, no cake'},{fame=3,honor=2,energy=-5},{false,'He was so confused that he ate the cake himself, on the stairs.'}},
{{false,'Let him wait like everybody'},{honor=1,stress=2},{false,'The paper came out in a week. By then the cake had gone to another department.'}}}},g_land={t={false,'The red folder'},x={false,'A developer asks you to call a garden waste ground. One dot on the map will do. There are $90 in the folder.'},
o={{{false,'Put the dot'},{cash=90,dirt=24,fame=-3,honor=-4},{false,'In spring the benches were taken away. The old man with the newspaper now stands.'}},{{false,'Put it before a public meeting'},{fame=6,honor=3,stress=6},{false,'Everybody came, even the pigeons. The garden stayed a garden.'}}}},
g_nephew={t={false,'The nephew'},x={false,'Your superior asks you to hire his nephew. The nephew can whistle and hides nothing else.'},o={{{false,'Hire him'},{dirt=6,pay=4,stress=3},{false,'He whistles in the archive. The acoustics are splendid, he says.'}},
{{false,'Hold a fair exam'},{honor=2,fame=2,stress=5},{false,'A girl from Riverside won. The nephew whistled after her, but with respect.'}}}},g_folder={t={false,'Somebody else\'s desk'},x={false,'Looking for paper clips you found a list in your colleague\'s desk: names, sums, dates. Yours is there too, marked "does not take yet".'},
o={{{false,'Take it to the prosecutor'},function(e,l)d.honor=d.honor+4;local r=l.c or n.S(a.hero);if r and s.mayorCid~=r and d.takes(r)and A(2)==1 then d.ousted(r);return b(false,'They pulled a thread and out came the mayor. The town has a new one. ')..C.fx(e,{fame=10,stress=10},l)end;return C.fx(e,{fame=6,stress=10},l)end,{false,'Your colleague now sits in another room. It has bars.'}},
{{false,'Ask for a share'},{cash=70,dirt=20,honor=-4},{false,'The mark against your name was corrected. Lovely handwriting.'}},{{false,'Put it back'},{stress=7},{false,'You never found the paper clips.'}}}},
g_black={t={false,'A letter without a signature'},x={false,'"We know all about your money. $80 in the hollow tree by the pond, or others will know too." The typewriter has no letter Y.'},
o={{{false,'Put the money in the tree'},{cash=-80,stress=6},{false,'The next day there was a receipt in the hollow. Decent people.'}},{{false,'Do not pay'},{dirt=15,stress=10},{false,'The letter went higher. They are still reading it.'}},
{{false,'Confess and return some of it'},function(e,l)if e.cash<120 then a.err=b(false,'You need $120.');return false end;bh(-60);d.honor=0;return C.fx(e,{cash=-120,fame=-6,stress=-8},l)end,{false,'You were scolded before everybody and forgiven. Sleep came easier.'}}}},
g_pie={t={false,'A pie on the windowsill'},x={false,'Somebody left a pie with a note: "You are the first who did not take." The whole street signed it.'},
o={{{false,'Share it with the office'},{mood=12,stress=-8,fame=4},{false,'Cabbage pie. The office fell silent for the first time in a year.'}},{{false,'Return it: gifts are forbidden'},{honor=3,fame=2,mood=-4},{false,'The street was offended, then respected you even more.'}}}},
})local aA={'g_permit','g_land','g_nephew','g_folder'}function d.ousted(c)d.fell[c]=d.epoch(c)+1
a.log(b(false,'Scandal'),b(false,'The mayor was dismissed for bribery: ')..n.title(n.Cities()[c])..b(false,'. The new mayor: ')..ae.mayor(n.Cities()[c])..'.')
end
local bg={{'honest',{false,'Honestly'},{false,'No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'}},
{'mid',{false,'As it goes'},{false,'You do not ask, but decide every time anew.'}},{'take',{false,'I take'},{false,'Money comes in every week, but so does the risk of audit, trial and dismissal. A mayor may even seize a private building.'}},
}function d.income(c)local r,I=n.Cities()[c].class or 1,d.clerk();return s.mayorCid==c and 20+r*15 or 4+r*3+(I and I.tier or 1)*4 end
local function bR()local x=d.office()if not x then a.screen='deals';return end
local c=x=='mayor'and s.mayorCid or d.clerk().cid
a.header(b(false,'How you serve'),x=='mayor'and b(false,'you are the mayor')or d.clerk().posTitle)local i=78
for G,p in ipairs(bg)do
a.card(8,i,464,124,function()B.tx(function()d.st=p[1];return true end)end)if d.st==p[1]then a.box(11,i+3,458,118)end
a.bold(20,i+10,(d.st==p[1]and'● 'or'○ ')..H(p[2])..(p[1]=='take'and' · +'..a.dollars(d.income(c))..b(false,'/wk')or''),430,21)a.wrap(H(p[3]),i+42,432,23,3)i=i+134
end
local t=x=='mayor'and g.susp or d.dirt
a.bar(i+6,b(false,'Traces'),t,100)a.wrap((d.st=='honest'and x=='clerk'and b(false,'Weeks to the rise: ')..D(1,12-d.honor)..'. 'or'')
..b(false,'Order in the country: ')..d.lawWord(c)..b(false,'. The stricter it is, the sooner traces are found.'),i+46,444,24,3)a.bottom(a.go('deals'))end
local function be(e,L)local function ad(p)if L and not L.stopReason then L.stopReason=p end end
for j=#d.trail,1,-1 do
local y=d.trail[j]y.w=y.w-1
if A(1000)<=y.r*10/12 then
table.remove(d.trail,j)if y.h then d.sack[y.c]=(d.sack[y.c]or 0)+1;a.Street.get().cop[y.c]=nil;a.log(b(false,'Scandal'),b(false,'The police chief was dismissed for bribery: ')..n.title(n.Cities()[y.c])..'.')
elseif s.mayorCid~=y.c then d.ousted(y.c)end
a.EduLaw.openCase(y.c,b(false,'Bribery'),y.s,20,7)ad(y.h and b(false,'The bribe came to light: the police chief is out and you face a trial.')or b(false,'The bribe came to light: the mayor is out and you face a trial.'))
elseif y.w<=0 then table.remove(d.trail,j)end
end
local aZ=a.Street.get().cop
for r,u in pairs(aZ)do
local bo=d.chiefEra(r)if u==true then aZ[r]=bo elseif u~=bo then aZ[r]=nil;a.log(b(false,'Police'),n.title(n.Cities()[r])..b(false,': a new police chief, ')..d.chief(r)..b(false,', who knows nothing of the old envelopes.'))end
end
for r,K in pairs(d.roof)do if K.t<=w()or K.e~=d.epoch(r)then d.roof[r]=nil end end
for j,q in pairs(d.perm)do if q.t<=w()then d.perm[j]=nil end end
for j,t in pairs(d.deny)do if t<=w()then d.deny[j]=nil end end
local x=d.office()if not x then d.dirt=D(0,d.dirt-1);d.honor=0;return end
local c=x=='mayor'and s.mayorCid or d.clerk().cid
local b9=0.5+d.law(c)/10
if d.st=='take'then
local k=d.income(c)e.cash=e.cash+k;if L then L.earned=(L.earned or 0)+k end
d.honor=0
if x=='mayor'then g.susp,g.took=J(100,g.susp+3),g.took+k else d.dirt=J(100,d.dirt+3)end
elseif d.st=='honest'then
d.honor=d.honor+1
if x=='mayor'then g.susp=D(0,g.susp-1);if d.honor%2==0 then s.changeApproval(c,1)end
else
d.dirt=D(0,d.dirt-2)if d.honor>=12 then
d.honor=0;local I=d.clerk();I.weeklyPay=R(I.weeklyPay*1.06);s.addFame(c,4)
a.log(b(false,'Service'),b(false,'A rise for honest service: ')..a.dollars(I.weeklyPay)..b(false,' a week.'))end
end
else d.dirt=D(0,d.dirt-1)end
if x=='clerk'and d.dirt>8 and A(1000)<=d.dirt*2.2*b9 then
a.EduLaw.openCase(c,b(false,'Bribery'),60+d.dirt*2,30,7)a.Jobs.quit();d.dirt=0
ad(b(false,'An inspection found traces of bribes: you are dismissed and face a trial.'))return
end
if w()>=d.next and n.S(a.hero)==c then
local t=x=='mayor'and g.susp or d.dirt
local j=t>=22 and A(2)==1 and'g_black'or d.st=='honest'and A(4)==1 and'g_pie'or aA[A(#aA)]if j~=d.last and C.push(j,{c=c})then d.last=j;d.next=w()+18+A(16)end
end
end
local function ar(e,L)if d.app and w()>=d.app.t then local p=d.answer();if L and p and not L.stopReason then L.stopReason=p end end
end
local bf={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}B.reg('power',{reset=function()al();d.last=nil end,week_end=be,day_step=ar,extra=function()local q={};for G,j in ipairs(bf)do q[j]=d[j]end;return q end,
setExtra=function(q)al();for G,j in ipairs(bf)do if q[j]~=nil then d[j]=q[j]end end end,deal_cards=function(ah)if d.app then ah[#ah+1]={b(false,'Permit: an answer in days: ')..D(1,d.app.t-w()),function()d.pick={f=d.app.f,d=d.app.d};a.screen='permit'end}end
local x=d.office()if x then local p;for G,u in ipairs(bg)do if u[1]==d.st then p=H(u[2])end end;ah[#ah+1]={b(false,'Service: ')..a.lower(p),a.go('stance')}end
local a7=a.EduLaw.legalCase
if a7 and n.S(a.hero)==a7.cid and s.mayorCid~=a7.cid then ah[#ah+1]={b(false,'Hush up the case through the mayor'),function()d.go({k='case'})end}end
end,screens={bribe=bO,permit=bQ,stance=bR},})
end
do
local a=B.V
local X,J,D,R,S=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b=a.L
local n,P,C,U=a.World,a.Hero,a.Scene,a.EduLaw
local function H(v)return b(v[1],v[2])end
local function w()return a.elapsed or 0 end
local A=C.dice
local Y=12345
local function af(ag)Y=Y%44488*48271-Y//44488*3399;if Y<=0 then Y=Y+2147483647 end;Y=Y-(a.hr or 1)%100003;if Y<=0 then Y=Y+2147483646 end;return Y/2147483647*100<ag end
local m={next=40,seen={},msg=nil}
a.Body=m
function m.die(aX,aR)local e=a.person
if not e or not e.alive then return end
e.alive,e.health,e.deathCause,e.deathNote=false,0,aX,aR
U.checkDeathBio()end
local ab={heart={{false,'A weak heart'},{false,'short breath, a heavy chest'},1.2,25,nil,{false,'drops and rest'}},
tb={{false,'Tuberculosis'},{false,'a cough, fever in the evenings'},2,40,nil,{false,'treatment of the lungs'}},ulcer={{false,'A stomach ulcer'},{false,'pain on an empty stomach'},1.6,45,true,{false,'an operation'}},
tumor={{false,'A tumour'},{false,'losing weight for no reason'},4,80,true,{false,'an operation'}},sugar={{false,'Diabetes'},{false,'thirst and weakness'},2.6,22,nil,{false,'injections and a diet'}},
back={{false,'A bad back'},{false,'hard to straighten up in the morning'},0,15,nil,{false,'massage and mud baths'}},}m.AIL=ab
local bB={'heart','tb','ulcer','tumor','sugar','back'}local bD={{false,'early'},{false,'middle'},{false,'severe'}}
function m.yearly(e,j)local l,o=P.age(e),n.city(a.hero)local t=o and o.d or{}local _,I=e.stress or 0,a.Jobs and a.Jobs.current
if j=='heart'then return(l<40 and 0.1 or l<55 and 0.9 or l<70 and 2.8 or 5)*(1+_/60)elseif j=='tb'then return(a.year<1950 and 1.1 or 0.25)*((t.clean or 5)<=4 and 1.6 or 1)*(e.housing=='none'and 3 or 1)*(P.trait(e,'lungs')and 2 or 1)*((e.satiety or 60)<35 and 1.6 or 1)
elseif j=='ulcer'then return 0.9*(_>50 and 2.5 or 1)*((e.satiety or 60)<40 and 2 or 1)elseif j=='tumor'then return(l<40 and 0.1 or l<60 and 0.9 or 2.6)*((t.clean or 5)<=3 and 1.5 or 1)elseif j=='sugar'then return l<40 and 0.12 or 1.1
else return(l>=50 and 3 or 0.4)+(I and I.load==3 and 2.5 or 0)end
end
function m.odds(j,p)local i=a.year
if j=='heart'then return 0,i<1950 and 65 or i<1980 and 80 or 93,0
elseif j=='tb'then if i<1946 then return 34-p*6,45,0 end;return 96-p*4,4,0
elseif j=='ulcer'then return i<1945 and 80 or 93,10,i<1930 and 6 or i<1945 and 3 or 1
elseif j=='tumor'then return S(R(50+(i-1930)*0.5-p*14),8,85),12,(i<1945 and 6 or 2)+p
elseif j=='sugar'then return 0,i<1923 and 35 or 95,0
else return 10,80,0 end
end
function m.find(e,j)for F,u in ipairs(e.ail or{})do if u.k==j then return u,F end end end
local function as(u)return(u.h or 0)>w()end
function m.catch(e,j)e.ail=e.ail or{};if not m.find(e,j)then e.ail[#e.ail+1]={k=j,s=1};a.dirty=true end end
function m.treat(j)local e,c=a.person,n.S(a.hero)local u,F=m.find(e,j)if not u or not c then return false end
if as(u)then return false,b(false,'The treatment still holds.')end
local _,ao=U.localClinicState(c)if _~='open'then return false,ao end
local k=m.price(j,u.s)if e.cash<k then return false,b(false,'You need ')..a.dollars(k)..'.'end
if not a.Week.spend(240)then return false,a.err end
return B.tx(function()e.cash=e.cash-k
local bk,bV,bM=m.odds(j,u.s)local K=A(100)if K<=bM then m.die(j,b(false,'The operation took three hours. The surgeon did all he could.'));return true end
if ab[j][5]then e.energy=D(5,e.energy-40)end
local f=A(100)if f<=bk then table.remove(e.ail,F);m.msg=H(ab[j][1])..b(false,': cured.')elseif f<=bk+bV then u.h=w()+182;u.s=D(1,u.s-1);m.msg=H(ab[j][1])..b(false,': it has gone quiet. Repeat the treatment in half a year.')
else u.f=w();m.msg=H(ab[j][1])..b(false,': it did not help. You may try again.')end
a.log(b(false,'Hospital'),m.msg)return true
end)end
function m.price(j,p)return R(ab[j][4]*(0.7+p*0.3))end
function m.exam()
local e,c=a.person,n.S(a.hero)if not c then return false,b(false,'Doctors are found in towns.')end
local _,ao=U.localClinicState(c)if _~='open'then return false,ao end
if e.cash<8 then return false,b(false,'The check-up costs $8.')end
if not a.Week.spend(120)then return false,a.err end
return B.tx(function()e.cash=e.cash-8;e.exam=w()local k=0
for G,u in ipairs(e.ail or{})do if not u.v then k=k+1;u.v=1 end end
m.msg=k>0 and b(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or b(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
local ay={leg={{false,'A broken leg'},7,2},arm={{false,'A broken arm'},6,2},head={{false,'Concussion'},2,2},burn={{false,'A burn'},3,1},cut={{false,'A deep wound'},3,1},ribs={{false,'Broken ribs'},4,1},
}function m.hurt(e,j,O)local t=ay[j]if e.inj and e.inj.w>=t[2]then return end
e.inj={k=j,w=t[2]}e.health=D(8,e.health-8*t[3]);e.energy=D(5,e.energy-20)a.log(b(false,'Injury'),H(t[1])..'. '..(O or''))return H(t[1])..'. '..(O or'')end
function m.heal()
local e,c=a.person,n.S(a.hero)local f=e.inj
if not f or f.c then return false,b(false,'The injury is being treated.')end
if not c then return false,b(false,'Doctors are found in towns.')end
local _,ao=U.localClinicState(c)
if _~='open'then return false,ao end
if e.cash<12 then return false,b(false,'You need $12.')end
if not a.Week.spend(120)then return false,a.err end
return B.tx(function()e.cash=e.cash-12;f.c=1;f.w=D(1,math.ceil(f.w*0.6));m.msg=b(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
local function bE(e,L)local ad
local a8=L and L.loadToday
local bv=(e.energy or 50)<30 and 1.6 or 1
local I=a.Jobs and a.Jobs.current
if a8 and a8>=2 and I and af((a8==3 and 0.1 or 0.035)*bv*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if A(100)<=4 then return m.die('work',b(false,'The machine was not stopped in time. The shift was sent home.'))end
ad=m.hurt(e,({'arm','cut','burn','leg','ribs'})[A(5)],b(false,'It happened at work. The shop collected ')..a.dollars(I.weeklyPay)..'.')
e.cash=e.cash+I.weeklyPay
end
local V,o=a.current(),n.city(a.hero)if(V==12 or V<=2)and a.heat(a.hero)<=2 and af(0.03*bv*(P.age(e)>60 and 2.5 or 1))then
ad=m.hurt(e,A(2)==1 and'leg'or'arm',b(false,'Ice, a porch, three steps.'))
end
if not a.Street and o and not o.ghost and o.d and o.d.safe<=4 and af(0.02*(5-o.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if A(100)<=3 then return m.die('crime',b(false,'A dark lane, two strangers. The witnesses saw nothing.'))end
local k=J(e.cash,10+X(e.cash*0.15));if k>120 then k=120 end
e.cash=e.cash-k
ad=m.hurt(e,A(2)==1 and'ribs'or'head',b(false,'You were beaten and robbed of ')..a.dollars(k)..'.')end
if af(0.0006)then
local p=({{false,'Lightning struck a tree. You were under it.'},{false,'A piece of ice fell off a roof. March.'},{false,'An iron, a gown, a wire. The neighbours checked theirs afterwards.'},{false,'The stove was shut too early, the fumes came in your sleep.'}})[A(4)]
return m.die('luck',H(p))end
return ad
end
function m.road(bW)local e=a.person
if not e or not e.alive or a.noEvents then return end
if af(bW*0.012*(a.year<1960 and 1.3 or 1))then
if A(100)<=14 then m.die('crash',b(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
a.err=m.hurt(e,({'ribs','head','leg','arm'})[A(4)],b(false,'An accident on the way.'))end
end
function m.ageRisk(e)local l=P.age(e)return l<50 and 0 or J(60,1.5*1.1^(l-55)*(1.7-(e.health or 80)/130))end
function m.risk(e)local O,p={},0
local function Q(k,bc,a0)if k>=0.1 then p=p+k;O[#O+1]={k,b(bc,a0)}end end
Q(m.ageRisk(e),'возраст','age')for G,u in ipairs(e.ail or{})do
if u.v or u.s>=2 then local t=ab[u.k];if t[3]>0 and not as(u)then Q(u.s==3 and J(90,t[3]*40)or u.s==2 and t[3]*9 or t[3]*2.5,a.lower(H(t[1])),a.lower(H(t[1])))end end
end
local I,o=a.Jobs and a.Jobs.current,n.city(a.hero)if I and(I.load or 1)>=2 then Q((I.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(e.health or 80)<40 then Q((40-e.health)*0.8,'слабое здоровье','poor health')end
if(e.illness or 0)>=2 then Q(e.illness*12,'тяжёлая болезнь','a serious illness')end
if(e.satiety or 60)<20 then Q(15,'голод','hunger')end
if e.housing=='none'and not e.tent then Q(4,'ночёвки на улице','nights in the open')end
if o and o.d and o.d.safe and o.d.safe<=4 then Q((5-o.d.safe)*0.22,'опасный город','a dangerous town')end
Q(0.6,'случай','chance')table.sort(O,function(q,i)return q[1]>i[1]end)return J(99,p),O
end
local function ar(e,L)if not e.alive then return end
if e.inj then e.energy=D(0,e.energy-5*ay[e.inj.k][3])end
for G,u in ipairs(e.ail or{})do if u.s>=2 and not as(u)then e.energy=D(0,e.energy-(u.s==3 and 10 or 4))end end
if a.noEvents then return end
local p=bE(e,L)if p and L and not L.stopReason then L.stopReason=p end
end
local by={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}local function be(e,L)if not e.alive then return end
local function ad(p)a.log(b(false,'Health'),p);if L and not L.stopReason then L.stopReason=p end end
local f=e.inj
if f then
if not f.c and(f.k=='cut'or f.k=='burn')and af(a.year<1943 and 14 or 6)and(e.illness or 0)<2 then e.illness=2;ad(b(false,'The wound is infected. You need a doctor.'))end
f.w=f.w-1
if f.w<=0 then
e.inj=nil
if not f.c and(f.k=='leg'or f.k=='arm')and A(100)<=30 then
local k=f.k=='leg'and 2 or 3;e.stats[k]=D(1,e.stats[k]-1)ad(H(ay[f.k][1])..b(false,': it healed badly. ')..P.statNames()[k]..' -1.')else ad(H(ay[f.k][1])..b(false,': healed.'))end
end
end
if a.noEvents then return end
if af(m.ageRisk(e)/52)then
return m.die(P.age(e)>=65 and'age'or'heart',P.age(e)>=65 and b(false,'In your sleep, in your own bed. A cup of tea was left unfinished.')or b(false,'The heart stopped in the middle of an ordinary day.'))
end
for G,j in ipairs(bB)do if not m.find(e,j)and af(m.yearly(e,j)/52)then m.catch(e,j)end end
for G,u in ipairs(e.ail or{})do
local t=ab[u.k]if as(u)then
elseif u.s==3 then
e.health=D(5,e.health-1)if t[3]>0 and af(t[3])then return m.die(u.k,b(false,'The illness outlived you, but not by much.'))end
elseif af(u.k=='tumor'and 4 or 1.3)then
u.s=u.s+1;u.v=1
ad(H(t[1])..': '..H(t[2])..'. '..(u.s==3 and b(false,'This is now dangerous.')or b(false,'You should see a doctor.')))end
end
if w()>=m.next and n.S(a.hero)then
local ak=m.find(e,'heart')local aD={}for G,j in ipairs(by)do if j=='b_side'and not m.seen[j]and A(4)==1 or j~='b_side'and(not m.seen[j]or w()-m.seen[j]>900)then aD[#aD+1]=j end end
local j=ak and ak.s>=2 and not as(ak)and A(3)==1 and'b_heart'or aD[1]and aD[A(#aD)]
if j=='b_heart'and not ak and(P.age(e)<48 or A(3)>1)then j=nil end
if not j then m.next=w()+60 elseif C.push(j,{c=n.S(a.hero)})then m.seen[j]=w();m.next=w()+80+A(110)end
end
end
local function aM(l)local _=l.c and U.localClinicState(l.c);return _=='open'end
local function ai(ba,aX,aR,a4,bu)return function(e,l)local k=type(ba)=='function'and ba(e,l)or ba
if A(100)<=k then m.die(aX,H(aR));return H(aR)end
return C.fx(e,type(a4)=='function'and a4(e,l)or a4,l)..(bu and' '..H(bu)or'')end
end
local function cc(j)return function(e)return m.hurt(e,j)or''end end
C.ext.hurt=function(e,v)return m.hurt(e,v)end
C.add({b_side={t={false,'A stitch in the side'},x={false,'You woke at night: low on the right it feels like a nail. By morning the nail is bigger.'},
o={{{false,'To hospital at once · $30'},function(e,l)if e.cash<30 and aM(l)then e.cash=0 elseif e.cash>=30 then e.cash=e.cash-30 end
local k=aM(l)and(a.year<1945 and 3 or 1)or 12
if A(100)<=k then m.die('side',b(false,'The operation was an hour too late.'));return''end
e.energy=20;return C.fx(e,{health=-6,stress=6},l)..(aM(l)and b(false,' Appendicitis. The surgeon showed it in a jar and offered it to you.')or b(false,' With no hospital near, a medic cut on a kitchen table. You were lucky.'))end},
{{false,'A hot-water bottle and patience'},ai(30,'side',{false,'A hot-water bottle is no cure for appendicitis. Everybody who tried it knows, except those who tried.'},{health=-20,stress=8},{false,'It let go. Doctors later called it a miracle and asked you not to repeat it.'})}}},
b_heart={t={false,'A weight on the chest'},x={false,'On the stairs there is suddenly no air. Your left arm is not yours, the rail is sinking.'},o={{{false,'Sit down and call for help · $20'},function(e,l)e.cash=D(0,e.cash-20);if A(100)<=(aM(l)and(a.year<1960 and 8 or 4)or 18)then m.die('heart',b(false,'Help was running up the stairs. One floor short.'));return''end;m.catch(e,'heart');local u=m.find(e,'heart');u.v=1;return C.fx(e,{health=-18,stress=5},l)..b(false,' They brought you round. The heart now needs care and treatment.')end},
{{false,'Walk on to your room'},ai(28,'heart',{false,'They found the key in the lock, already turned.'},function(e)m.catch(e,'heart');m.find(e,'heart').v=1;return{health=-25}end,{false,'You got there and lay down. In the morning everything was grey, but it was there.'})}}},
b_gas={t={false,'A strange smell'},x={false,'The kitchen smells of gas, or of the neighbour\'s soup. It is dark, the matches are at hand.'},o={{{false,'Strike a match'},ai(14,'fire',{false,'It was not the soup.'},{hurt='burn',stress=8},{false,'It was not quite soup. No eyebrows for now.'})},
{{false,'Open the window and leave'},{stress=3,fame=2},{false,'It was soup. The neighbour took offence, but better so.'}}}},b_river={t={false,'A cry from the river'},x={false,'A boy has fallen through the jetty. People stand about and advise. The water is cold.'},
o={{{false,'Jump in'},ai(function(e)return D(2,12-e.stats[2]-X(e.energy/20))end,'river',{false,'You pushed the boy onto the jetty but did not get out. Later his son was given your name.'},{fame=15,mood=14,energy=-25,health=-5},{false,'For a week the boy\'s mother brought you pies.'})},
{{false,'Throw a rope'},{fame=5,mood=5,energy=-8},{false,'The rope reached him at the third throw. It was enough.'}},{{false,'Call for grown-ups'},{fame=-3,mood=-8},{false,'You are the grown-up. A fisherman pulled him out.'}}}},
b_mush={t={false,'White and firm'},x={false,'A neighbour brought a basket of mushrooms. One is suspiciously pretty. "I have eaten these all my life," says the neighbour, aged twenty.'},
o={{{false,'Fry them all'},ai(7,'food',{false,'The neighbour was saved: the pretty one was not his.'},function(e)if A(3)==1 then e.illness=D(e.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{false,'With potatoes it was splendid. Nearly all of it.'})},
{{false,'Throw the pretty one away'},{satiety=22,mood=5},{false,'The neighbour respectfully tapped his temple.'}}}},b_dog={t={false,'A strange dog'},x={false,'A dog with foam on its muzzle bit your leg and went about its business. The wound is small.'},
o={{{false,'The injections · $15'},function(e,l)if e.cash<15 then a.err=b(false,'You need $15.');return false end;return C.fx(e,{cash=-15,energy=-10,stress=5},l)end,{false,'Forty injections. Now you spot that dog from afar and cross the road first.'}},
{{false,'Wash it and forget'},ai(9,'rabies',{false,'A month later a glass of water frightened you. It was too late.'},{hurt='cut'},{false,'The dog had simply been eating soap. It happens.'})}}},
b_roof={t={false,'The roof leaks'},x={false,'It drips right on the pillow. There is a ladder, the rain goes on, the roofer comes on Thursday.'},o={{{false,'Climb up yourself'},ai(function(e)return D(1,5-X(e.stats[3]/2))end,'fall',{false,'You fixed the roof. The way down was shorter than the way up.'},function(e)return A(12)>e.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{false,'Put a basin under it'},{mood=-3},{false,'By morning the basin had played two symphonies.'}}}},b_bone={t={false,'A fish bone'},x={false,'Lunch, pike, and suddenly no breath and no words. The others go on arguing about the weather.'},
o={{{false,'Bang on the table'},ai(1,'bone',{false,'They argued about the weather for another minute. Then they noticed.'},{health=-5,stress=6},{false,'The cook hugged you from behind so hard that the bone flew into the jug.'})},
{{false,'Swallow some bread'},ai(5,'bone',{false,'The bread helped neither the bone nor you.'},{health=-9,satiety=5},{false,'It went down. You have had no respect for pike since.'})}}},
})local function a_()local e=a.person
local K,O=m.risk(e)a.header(b(false,'Health'),a.years(P.age(e))..b(false,' · the most health ')..P.healthCap(e))a.bar(76,b(false,'Health'),e.health,100)a.bold(16,108,b(false,'Risk to die within a year: ')..(K<1 and'<1'or tostring(R(K)))..'%',448,22)
local p=''for j=1,J(4,#O)do p=p..(j>1 and', 'or'')..O[j][2]..' '..(O[j][1]<1 and'<1'or tostring(R(O[j][1])))end
local i=a.wrap(b(false,'It is made of: ')..p..'.',138,444,22,2)+6
a.line(14,i,466,i);i=i+8
local function W(aj)return function()local E,V=aj();if not E then a.err=V or b(false,'Not now.')else a.err=m.msg end;m.msg=nil end end
if(e.illness or 0)>0 then
a.card(8,i,464,58,a.go('clinic'));a.bold(18,i+6,P.illName(e.illness),420,19);a.text(18,i+32,b(false,'a chill or fever: a doctor or medicine'),420,16);a.bold(446,i+12,'›',22,26);i=i+64
end
if e.inj then
a.card(8,i,464,58);a.bold(18,i+6,H(ay[e.inj.k][1]),300,19);a.text(18,i+32,b(false,'heals in weeks: ')..e.inj.w..(e.inj.c and b(false,' · treated')or''),310,16)if not e.inj.c then a.btn(344,i+6,122,46,b(false,'Treat · $12'),W(m.heal))end
i=i+64
end
local av=0
for G,u in ipairs(e.ail or{})do
if(u.v or u.s>=2)and i<540 then
av=av+1
a.card(8,i,464,58);a.bold(18,i+6,H(ab[u.k][1])..' · '..H(bD[u.s]),320,18)a.text(18,i+32,as(u)and b(false,'quiet, days left: ')..u.h-w()or H(ab[u.k][2]),320,16)
if not as(u)then
a.btn(344,i+6,122,46,b(false,'Treat'),function()local r,ak,t=m.odds(u.k,u.s)a.confirm(H(ab[u.k][1]),a.upper(H(ab[u.k][6]))..', '..a.dollars(m.price(u.k,u.s))..b(false,'. Cures it: ')..r..b(false,'%, quiet for half a year: ')..J(100-r,ak)..'%'..(t>0 and b(false,'. Risk to die on the table: ')..t..'%'or'')..'.',W(function()return m.treat(u.k)end),b(false,'Treat it'))
end)end
i=i+64
end
end
if av==0 and not e.inj and(e.illness or 0)==0 then i=a.wrap(b(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),i+6,444,24)+8 end
a.btn(8,610,228,62,b(false,'Check-up · 2 h, $8'),W(m.exam))a.btn(244,610,228,62,b(false,'Hospitals'),a.go('clinic'))if e.exam then a.text(16,582,b(false,'Last check-up, days ago: ')..w()-e.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
B.reg('body',{reset=function()m.next,m.seen,m.msg=40,{},nil end,day_step=ar,week_end=be,extra=function()return{n=m.next,l=m.seen,r=Y}end,setExtra=function(q)m.next,m.seen,m.msg=q.n or w()+20,type(q.l)=='table'and q.l or{},nil;Y=q.r or Y end,
screens={body=a_},})
end
